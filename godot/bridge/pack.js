#!/usr/bin/env node
// Packs the rules into one program, so the machine that plays needs no Node.js. Two ways:
//
//   node godot/bridge/pack.js          QuickJS (default): qhost.js, the game's script and inside.js compiled to bytecode
//                                      inside a small JavaScript engine, about 7 MB. Needs curl, tar, make and a C
//                                      compiler the first time (QuickJS is fetched from bellard.org, checked by its
//                                      SHA-256, and built in godot/bridge/.quickjs). On Windows, build under MSYS2/MinGW.
//   node godot/bridge/pack.js --win    QuickJS for Windows from Linux (lotd-rules.exe), with MinGW-w64
//                                      (apt install gcc-mingw-w64-x86-64): QuickJS is built a second time for Windows
//                                      and the compiled rules are linked against it, as a windowless program.
//   node godot/bridge/pack.js --node   Node's single executable applications: host.js, tests/load-game.js, inside.js
//                                      and the built game inside a copy of this node binary, about 120 MB.
//
// Both give godot/bridge/bin/lotd-rules (lotd-rules.exe on Windows), which the client starts instead of
// `node host.js index.html`; the commands are the same, and compare.js checks both play exactly as Node does.
// Build index.html first (node tools/build.js): the rules inside are the ones from when it was packed.
'use strict';
const fs=require('fs'), path=require('path'), cp=require('child_process');
const ROOT=path.join(__dirname,'..','..');
const BIN=path.join(__dirname,'bin');
const WIN=process.platform==='win32', MAC=process.platform==='darwin';
const CROSS=process.argv.includes('--win')&&!WIN;   // Windows rules from Linux
const OUT=path.join(BIN,WIN||CROSS?'lotd-rules.exe':'lotd-rules');
const html=path.join(ROOT,'index.html');
if(!fs.existsSync(html)){ console.error('index.html is missing: run node tools/build.js first'); process.exit(1); }
fs.mkdirSync(BIN,{recursive:true});
fs.writeFileSync(path.join(BIN,'.gdignore'),'');   // Godot leaves the folder alone (no import of a 100 MB program)

if(!process.argv.includes('--node')){ packQuickJS(); process.exit(0); }
const tmp=fs.mkdtempSync(path.join(require('os').tmpdir(),'lotd-sea-'));

// One script, no relative requires (a single executable can only require Node's own modules): load-game.js and
// host.js are wrapped as they are, with `fs` answering index.html and inside.js from the program's own assets.
const wrap=(src,name)=>'(function(require,module,exports,__dirname,__filename){'+src.replace(/^#!.*\n/,'')+'\n})';
const main=`'use strict';
const sea=require('node:sea'), realFs=require('fs');
const asset={'index.html':sea.getAsset('index.html','utf8'),'inside.js':sea.getAsset('inside.js','utf8')};
const fsShim=Object.assign({},realFs,{readFileSync(p,enc){ const b=String(p).replace(/\\\\/g,'/').split('/').pop(); return asset[b]!=null?asset[b]:realFs.readFileSync(p,enc); }});
const req=n=>n==='fs'?fsShim:n==='../../tests/load-game'?loadGame:require(n);
const lg={exports:{}};
${wrap(fs.readFileSync(path.join(ROOT,'tests','load-game.js'),'utf8'))}(req,lg,lg.exports,'/lotd/tests','/lotd/tests/load-game.js');
const loadGame=lg.exports;
process.argv.length=2; process.argv.push('/lotd/index.html');   // the game built into this program, whatever is on disk
const hm={exports:{}};
${wrap(fs.readFileSync(path.join(__dirname,'host.js'),'utf8'))}(req,hm,hm.exports,'/lotd/godot/bridge','/lotd/godot/bridge/host.js');
`;
fs.writeFileSync(path.join(tmp,'main.js'),main);
fs.writeFileSync(path.join(tmp,'sea.json'),JSON.stringify({main:path.join(tmp,'main.js'),output:path.join(tmp,'sea.blob'),
  disableExperimentalSEAWarning:true,useCodeCache:false,assets:{'index.html':html,'inside.js':path.join(__dirname,'inside.js')}}));
const run=(cmd,args)=>{ const r=cp.spawnSync(cmd,args,{stdio:'inherit',shell:WIN}); if(r.status!==0){ console.error('failed: '+cmd+' '+args.join(' ')); process.exit(1); } };
run(process.execPath,['--experimental-sea-config',path.join(tmp,'sea.json')]);
fs.copyFileSync(process.execPath,OUT);
fs.chmodSync(OUT,0o755);
if(MAC) run('codesign',['--remove-signature',OUT]);
run('npx',['--yes','postject@1.0.0-alpha.6',OUT,'NODE_SEA_BLOB',path.join(tmp,'sea.blob'),'--sentinel-fuse','NODE_SEA_FUSE_fce680ab2cc467b6e072b8b5df1996b2'].concat(MAC?['--macho-segment-name','NODE_SEA']:[]));
if(MAC) run('codesign',['--sign','-',OUT]);
fs.rmSync(tmp,{recursive:true,force:true});
console.log('packed (Node): '+OUT+' ('+(fs.statSync(OUT).size/1048576).toFixed(0)+' MB)');

function packQuickJS(){
  const VER='2025-09-13', SHA='6f1f322aea3bb3a90858db85c9fe717013fde4df7dfcafe2f57e78f5bb4b4a0c';
  const QD=path.join(__dirname,'.quickjs'), SRC=path.join(QD,'quickjs-'+VER);
  const sh=(cmd,args,cwd)=>{ const r=cp.spawnSync(cmd,args,{stdio:'inherit',cwd,shell:WIN}); if(r.status!==0){ console.error('failed: '+cmd+' '+args.join(' ')); process.exit(1); } };
  fs.mkdirSync(QD,{recursive:true}); fs.writeFileSync(path.join(QD,'.gdignore'),'');
  if(!fs.existsSync(path.join(SRC,'libquickjs.a'))||!fs.existsSync(path.join(SRC,WIN?'qjsc.exe':'qjsc'))){
    const tar=path.join(QD,'quickjs-'+VER+'.tar.xz');
    if(!fs.existsSync(tar)) sh('curl',['-sSL','-o',tar,'https://bellard.org/quickjs/quickjs-'+VER+'.tar.xz']);
    const got=require('crypto').createHash('sha256').update(fs.readFileSync(tar)).digest('hex');
    if(got!==SHA){ fs.rmSync(tar); console.error('QuickJS download does not match its SHA-256 ('+got+'): removed, try again'); process.exit(1); }
    sh('tar',['xf',tar],QD);
    sh('make',['-j4','libquickjs.a','qjsc'],SRC);
  }
  // the game's script and inside.js, built in as strings; qhost.js picks them up instead of reading files
  const page=fs.readFileSync(html,'utf8'), m=page.match(/<script>([\s\S]*)<\/script>/);
  if(!m){ console.error('No inline <script> in index.html'); process.exit(1); }
  const tmp=fs.mkdtempSync(path.join(require('os').tmpdir(),'lotd-qjs-'));
  fs.writeFileSync(path.join(tmp,'embed.js'),'globalThis.__LOTD_EMBED='+JSON.stringify({game:m[1],inside:fs.readFileSync(path.join(__dirname,'inside.js'),'utf8'),
    css:(page.match(/<style>([\s\S]*?)<\/style>/)||[])[1]||''})+';\n');
  if(CROSS){
    // QuickJS again, built for Windows; the host's qjsc (the same version) writes the bytecode as C, MinGW links it
    const WD=path.join(QD,'win'), WS=path.join(WD,'quickjs-'+VER);
    if(!fs.existsSync(path.join(WS,'libquickjs.a'))){ fs.mkdirSync(WD,{recursive:true}); sh('tar',['xf',path.join(QD,'quickjs-'+VER+'.tar.xz')],WD); sh('make',['-j4','CONFIG_WIN32=y','libquickjs.a'],WS); }
    sh(path.join(SRC,'qjsc'),['-e','-s','-S','8388608','-o',path.join(tmp,'rules.c'),path.join(tmp,'embed.js'),path.join(__dirname,'qhost.js')],tmp);
    // -mwindows: no console window flashes up when the game starts it; its stdin and stdout are the game's pipes
    sh('x86_64-w64-mingw32-gcc',['-O2','-s','-mwindows','-I'+WS,'-o',OUT,path.join(tmp,'rules.c'),path.join(WS,'libquickjs.a'),'-lm','-static','-lpthread'],tmp);
  } else {
    sh(path.join(SRC,'qjsc'),['-s','-S','8388608','-o',OUT,path.join(tmp,'embed.js'),path.join(__dirname,'qhost.js')],tmp);
    if(!WIN&&!MAC) cp.spawnSync('strip',[OUT]);
  }
  fs.rmSync(tmp,{recursive:true,force:true});
  console.log('packed (QuickJS): '+OUT+' ('+(fs.statSync(OUT).size/1048576).toFixed(1)+' MB)');
}
