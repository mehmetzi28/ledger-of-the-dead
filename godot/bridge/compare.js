#!/usr/bin/env node
// Checks that a packed rules program plays exactly as `node host.js` does: the same commands with the same seeded dice
// (a day 101 save: every town tab, two gate fights, the Tower, the Rift, a night's rest, Turkish, export), answer for answer. Only the save's timestamp may
// differ.
//
//   node godot/bridge/compare.js [program [args...]]      default: godot/bridge/bin/lotd-rules
'use strict';
const fs=require('fs'), path=require('path'), cp=require('child_process');
const ROOT=path.join(__dirname,'..','..');
const prog=process.argv[2]||path.join(__dirname,'bin',process.platform==='win32'?'lotd-rules.exe':'lotd-rules');
const save=JSON.parse(fs.readFileSync(path.join(ROOT,'tests','fixtures','saves','day101.json'),'utf8'));
const C=[{cmd:'seed',n:42,t:1765000000000},{cmd:'load_json',save},{cmd:'hello'},{cmd:'press',a:'dawnx'}];
for(const t of ['army','market','skills','gear','lore','codex','vmap','town','settings','ledger','gates']) C.push({cmd:'press',a:'tab',k:t});
C.push({cmd:'press',a:'enter',k:'5'});
for(let i=0;i<14;i++) C.push({cmd:'press',a:'act',k:'strike'});
C.push({cmd:'press',a:'town'},{cmd:'press',a:'tower',k:'1'});
for(let i=0;i<8;i++) C.push({cmd:'press',a:'act',k:'strike'});
C.push({cmd:'press',a:'town'},{cmd:'press',a:'rift',k:'1'},{cmd:'press',a:'act',k:'strike'});
C.push({cmd:'press',a:'town'},{cmd:'press',a:'rest'},{cmd:'press',a:'dawnx'},{cmd:'press',a:'enter',k:'0'});
for(let i=0;i<10;i++) C.push({cmd:'press',a:'act',k:'strike'});
C.push({cmd:'lang',v:'tr'},{cmd:'press',a:'tab',k:'army'},{cmd:'press',a:'tab',k:'gear'},{cmd:'svgs',ids:['i0','i1','i2']},{cmd:'export'},{cmd:'quit'});
const input=C.map((c,i)=>JSON.stringify(Object.assign({id:i+1},c))).join('\n')+'\n';
if(process.env.LOTD_CMDS) require('fs').writeFileSync(process.env.LOTD_CMDS,input);   // the script, for split.gd and the like
const run=(cmd,args)=>{ const r=cp.spawnSync(cmd,args,{input,encoding:'utf8',maxBuffer:1<<28}); if(r.error) throw r.error; if(process.env.LOTD_TIME) process.stderr.write((r.stderr||'').split('\n').filter(l=>l.startsWith('TIME')).join('\n')+'\n'); return r.stdout.split('\n').filter(l=>l.startsWith('{')); };   // a Godot program prints its banner first
// GDScript (godot/game) has one null for JavaScript's null and undefined: a key whose value is undefined is written as
// null there and left out by JavaScript. So keys whose value is null are left out of both before comparing.
const dropNull=v=>{ if(Array.isArray(v)) return v.map(dropNull); if(v&&typeof v==='object'){ const o={}; for(const k in v) if(v[k]!==null) o[k]=dropNull(v[k]); return o; } return v; };
const norm=l=>{ const o=JSON.parse(l); if(o.data&&o.data.save){ const s=JSON.parse(o.data.save); delete s.savedAt; o.data.save=s; delete o.data.code; } return JSON.stringify(dropNull(o)); };
const t0=Date.now(); const a=run(process.execPath,[path.join(__dirname,'host.js'),path.join(ROOT,'index.html')]);
const t1=Date.now(); const b=run(prog,process.argv.slice(3));
const t2=Date.now();
let bad=0;
if(a.length!==b.length){ console.error('answers: node '+a.length+', packed '+b.length); bad++; }
for(let i=0;i<Math.min(a.length,b.length);i++) if(norm(a[i])!==norm(b[i])){
  const x=norm(a[i]), y=norm(b[i]); let k=0; while(x[k]===y[k]) k++;
  console.error('answer '+i+' ('+(C[i-1]?JSON.stringify(C[i-1]).slice(0,60):'ready')+') differs at '+k+':\n  node:   '+x.slice(Math.max(0,k-80),k+80)+'\n  packed: '+y.slice(Math.max(0,k-80),k+80));
  if(++bad>3) break; }
console.log((bad?'DIFFERENT':'SAME')+': '+a.length+' answers; node '+(t1-t0)+' ms, packed '+(t2-t1)+' ms');
process.exit(bad?1:0);
