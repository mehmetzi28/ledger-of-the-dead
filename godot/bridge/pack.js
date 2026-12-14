#!/usr/bin/env node
// Packs the rules host into one program that needs no Node.js installed: Node's single executable applications.
// The built game (index.html), inside.js, the fake browser (tests/load-game.js) and host.js all go inside a copy of
// this machine's node binary. The Godot client finds it next to itself (or in godot/bridge/bin while developing) and
// starts it instead of `node host.js index.html`; the commands are the same.
//
//   node tools/build.js            # build index.html first
//   node godot/bridge/pack.js      # -> godot/bridge/bin/lotd-rules (lotd-rules.exe on Windows)
//
// It builds for the machine it runs on (copy the result next to an exported game for that platform). It needs
// `postject` from npm, fetched with npx the first time.
'use strict';
const fs=require('fs'), path=require('path'), cp=require('child_process');
const ROOT=path.join(__dirname,'..','..');
const BIN=path.join(__dirname,'bin');
const WIN=process.platform==='win32', MAC=process.platform==='darwin';
const OUT=path.join(BIN,WIN?'lotd-rules.exe':'lotd-rules');
const html=path.join(ROOT,'index.html');
if(!fs.existsSync(html)){ console.error('index.html is missing: run node tools/build.js first'); process.exit(1); }
fs.mkdirSync(BIN,{recursive:true});
fs.writeFileSync(path.join(BIN,'.gdignore'),'');   // Godot leaves the folder alone (no import of a 100 MB program)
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
console.log('packed: '+OUT+' ('+(fs.statSync(OUT).size/1048576).toFixed(0)+' MB)');
