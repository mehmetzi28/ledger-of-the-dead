#!/usr/bin/env node
// Random seeded play, the GDScript rules against the JavaScript ones: for each seed, Node plays N presses picked at
// random from the buttons its own answers offer (from the day 26 or day 101 save), then the GDScript host gets the same
// commands, and every answer must be the same.
//
//   node godot/port/fuzzdiff.js [first seed] [seeds] [presses]      default: 1 3 40
//   LOTD_GODOT=path/to/godot to pick the engine (default: godot on the PATH)
'use strict';
const fs=require('fs'), path=require('path'), cp=require('child_process');
const ROOT=path.join(__dirname,'..','..');
const first=+(process.argv[2]||1), seeds=+(process.argv[3]||3), presses=+(process.argv[4]||40);
const GODOT=process.env.LOTD_GODOT||'godot';
const saves=['day26','day101'].map(n=>JSON.parse(fs.readFileSync(path.join(ROOT,'tests','fixtures','saves',n+'.json'),'utf8')));
// weights as tests/fuzz.js gives them: fights and gates often, wiping or leaving the game never
const NEVER=new Set(['newgame','copycode','loadfile','loadcode','ngcode','ngp','ngppick','plogclr','slotload','slotdel','dlsave','dlcode','dlplog','quit']);
const HEAVY=new Set(['act','raise','descend','door','enter','tower','town','learn','alloc','equip','event','cmd','target','skmod','rift','dawnx','dawn','rest']);
// GDScript has one null for JavaScript's null and undefined, so a key whose value is undefined is written as null
// there and left out here: keys whose value is null are left out of both before comparing
const dropNull=v=>{ if(Array.isArray(v)) return v.map(dropNull); if(v&&typeof v==='object'){ const o={}; for(const k in v) if(v[k]!==null) o[k]=dropNull(v[k]); return o; } return v; };
const norm=l=>{ const o=JSON.parse(l); if(o.data&&o.data.save){ const s=JSON.parse(o.data.save); delete s.savedAt; o.data.save=s; delete o.data.code; } delete o.id; return JSON.stringify(dropNull(o)); };
function buttons(st){
  const out=[];
  const walk=n=>{ if(!n||typeof n!=='object') return; if(Array.isArray(n)){ n.forEach(walk); return; }
    if(n.t==='btn'&&n.on&&n.a) out.push({a:n.a,k:n.k}); if(n.kids) walk(n.kids); };
  walk(st.page); walk(st.rail);
  for(const b of st.buttons||[]) if(b.on&&b.a) out.push({a:b.a,k:b.k});
  for(const g of st.gates||[]) if(g.can) out.push({a:'enter',k:String(g.i)});
  return out.filter(b=>!NEVER.has(b.a));
}
let bad=0;
for(let sd=first;sd<first+seeds;sd++){
  const ctx=require('../../tests/load-game')([path.relative(path.join(ROOT,'tests'),path.join(ROOT,'godot','bridge','inside.js'))]);
  let x=sd*2654435761>>>0||1; const rand=()=>{ x=(Math.imul(x,1664525)+1013904223)>>>0; return x/4294967296; };
  const C=[{cmd:'seed',n:sd,t:1765000000000},{cmd:'load_json',save:saves[sd%2]}], A=[];
  const ask=c=>{ const r=ctx.__bridge.handle(JSON.parse(JSON.stringify(c))); r.id=C.indexOf(c)+1; const l=JSON.stringify(r); A.push(l); return r; };
  let st=null; for(const c of C) st=ask(c).state;
  for(let i=0;i<presses&&st;i++){
    const B=buttons(st); if(!B.length) break;
    const W=B.map(b=>HEAVY.has(b.a)?6:1); let r=rand()*W.reduce((a,b)=>a+b,0), pick=B[0];
    for(let j=0;j<B.length;j++){ r-=W[j]; if(r<=0){ pick=B[j]; break; } }
    const c={cmd:'press',a:pick.a}; if(pick.k!=null) c.k=pick.k; C.push(c); st=ask(c).state;
  }
  C.push({cmd:'export'}); ask(C[C.length-1]);
  const input=C.map((c,i)=>JSON.stringify(Object.assign({id:i+1},c))).join('\n')+'\n{"cmd":"quit"}\n';
  const t0=Date.now();
  const g=cp.spawnSync(GODOT,['--headless','--path',path.join(ROOT,'godot'),'-s','res://port/host.gd'],{input,encoding:'utf8',maxBuffer:1<<29});
  const B=g.stdout.split('\n').filter(l=>l.startsWith('{')).slice(1).filter(l=>!/^\{"id":(null|\d+),"ok":true\}$/.test(l)||false);
  let diff=null;
  for(let i=0;i<A.length;i++){ const a=norm(A[i]), b=B[i]?norm(B[i]):'(no answer)'; if(a!==b){ let k=0; while(a[k]===b[k]) k++;
    diff='answer '+(i+1)+' ('+JSON.stringify(C[i]).slice(0,80)+') differs at '+k+':\n  node: '+a.slice(Math.max(0,k-100),k+100)+'\n  gd:   '+b.slice(Math.max(0,k-100),k+100); break; } }
  const tail=C.slice(2,-1).map(c=>c.a+(c.k!=null?':'+c.k:'')).join(' ');
  if(diff){ bad++; console.log('seed '+sd+': DIFFERENT\n'+diff+'\n  presses: '+tail.slice(0,600)); }
  else console.log('seed '+sd+': same over '+A.length+' answers ('+((Date.now()-t0)/1000).toFixed(1)+' s)');
}
console.log(bad?bad+' of '+seeds+' seeds differ':'all '+seeds+' seeds the same');
process.exit(bad?1:0);
