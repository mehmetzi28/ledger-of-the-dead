#!/usr/bin/env node
// Makes the game's builds on this machine: one file per platform, with nothing beside it.
//
//   node godot/bridge/export.js                 Linux and Windows (Windows needs MinGW-w64 on Linux: see pack.js)
//   node godot/bridge/export.js --only linux    one of them
//
// It builds index.html, packs the rules for each platform (pack.js, QuickJS), puts them in godot/rules for the export,
// exports with the presets in export_presets.cfg (the fonts, the scripts and that platform's rules all go inside the
// executable), and takes godot/rules away again. Out: build/linux/ledger-of-the-dead.x86_64 and
// build/windows/ledger-of-the-dead.exe. Nothing is uploaded or published: the files stay in build/.
// Needs Godot 4.8 (GODOT, or godot on the PATH) and its export templates.
'use strict';
const fs=require('fs'), path=require('path'), cp=require('child_process');
const ROOT=path.join(__dirname,'..','..'), GD=path.join(ROOT,'godot'), BIN=path.join(__dirname,'bin'), RULES=path.join(GD,'rules');
const arg=(k,d)=>{ const i=process.argv.indexOf('--'+k); return i>0?process.argv[i+1]:d; };
const GODOT=process.env.GODOT||'godot';
const run=(cmd,args,opt)=>{ const r=cp.spawnSync(cmd,args,Object.assign({stdio:'inherit'},opt||{})); if(r.status!==0){ console.error('failed: '+cmd+' '+args.join(' ')); cleanup(); process.exit(1); } };
const has=cmd=>cp.spawnSync(process.platform==='win32'?'where':'which',[cmd]).status===0;
function cleanup(){ fs.rmSync(RULES,{recursive:true,force:true}); }

const want=arg('only','linux,windows').split(',');
const targets=[
  {id:'linux',preset:'Linux',exe:'lotd-rules',out:'build/linux/ledger-of-the-dead.x86_64',pack:[],can:process.platform==='linux'},
  {id:'windows',preset:'Windows',exe:'lotd-rules.exe',out:'build/windows/ledger-of-the-dead.exe',pack:process.platform==='win32'?[]:['--win'],
    can:process.platform==='win32'||has('x86_64-w64-mingw32-gcc')},
].filter(t=>want.includes(t.id));

run(process.execPath,[path.join(ROOT,'tools','build.js')]);
cleanup(); fs.mkdirSync(RULES,{recursive:true});
const made=[];
for(const t of targets){
  if(!t.can){ console.log('skipped '+t.id+': '+(t.id==='windows'?'needs MinGW-w64 (apt install gcc-mingw-w64-x86-64) or a Windows machine':'build it on Linux')); continue; }
  run(process.execPath,[path.join(__dirname,'pack.js')].concat(t.pack));
  fs.copyFileSync(path.join(BIN,t.exe),path.join(RULES,t.exe));
  fs.mkdirSync(path.dirname(path.join(ROOT,t.out)),{recursive:true});
  run(GODOT,['--headless','--path',GD,'--export-release',t.preset,path.join(ROOT,t.out)]);
  // a build holds the rules: check the file is at least the size of the rules program inside it
  const size=fs.statSync(path.join(ROOT,t.out)).size, rules=fs.statSync(path.join(RULES,t.exe)).size;
  if(size<rules){ console.error(t.out+' is smaller than its rules program: they were not packed in'); cleanup(); process.exit(1); }
  made.push(t.out+' ('+(size/1048576).toFixed(0)+' MB)');
}
cleanup();
console.log(made.length?'built:\n  '+made.join('\n  '):'nothing built');
