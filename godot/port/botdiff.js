// R52: the balance bot in Node and in Godot on the same options and seed; their results must be identical.
//   node godot/port/botdiff.js ['{"bots":2,"days":20,"modes":["market"]}']      (LOTD_GODOT: the Godot program, default godot)
// The bot plays whole games through the game's own actions (tests/balance-test.js), so this checks far more of the
// GDScript rules than the seeded scripts of compare.js and fuzzdiff.js. Prints the first difference, exit code 1 on one.
const path=require('path'), {execFileSync}=require('child_process');
const ROOT=path.join(__dirname,'..','..');
const opts=process.argv[2]||'{"bots":2,"days":20,"modes":["market"]}';
const t0=Date.now();
const ctx=require(path.join(ROOT,'tests','load-game'))(['balance-test.js']);
const a=ctx.LOTD_BALANCE.run(JSON.parse(opts)); delete a.ms;
const strip=(v,size)=>Array.isArray(v)?v.map(x=>strip(x,size)):v&&typeof v==='object'?Object.fromEntries(Object.entries(v).filter(([k,x])=>x!=null&&!(size&&(k==='kb'||k==='lost'))).map(([k,x])=>[k,strip(x,size)])):v;   // GDScript has one null for undefined and null: a key set to either is left out on both sides. kb and lost (in the results only): the save's size in KB, which differs
// for the same reason (JSON.stringify leaves an unset field out, Godot writes null)
const node=JSON.stringify(strip(JSON.parse(JSON.stringify(a)),true)), t1=Date.now();
const raw=process.env.LOTD_GDOUT&&require('fs').existsSync(process.env.LOTD_GDOUT)?require('fs').readFileSync(process.env.LOTD_GDOUT,'utf8'):execFileSync(process.env.LOTD_GODOT||'godot',['--headless','--path',path.join(ROOT,'godot'),'-s','res://port/bots.gd','--',opts],{encoding:'utf8',maxBuffer:1<<28,stdio:['ignore','pipe','inherit'],timeout:3600e3});
if(process.env.LOTD_GDOUT) require('fs').writeFileSync(process.env.LOTD_GDOUT,raw);   // kept, to look again without running Godot again
const line=raw.split('\n').find(l=>l.startsWith('BOTS '));
if(!line){ console.log('Godot printed no result'); process.exit(1); }
const gd=JSON.stringify(strip(JSON.parse(line.slice(5)),true)), t2=Date.now();
const all=(x,y,p,out)=>{   // every leaf path where two parsed values differ
  if(JSON.stringify(x)===JSON.stringify(y)) return out;
  if(x&&y&&typeof x==='object'&&typeof y==='object'){ for(const k of new Set(Object.keys(x).concat(Object.keys(y)))) all(x[k],y[k],p+'.'+k,out); return out; }
  out.push(p+': node '+String(JSON.stringify(x)).slice(0,300)+' | godot '+String(JSON.stringify(y)).slice(0,300)); return out;
};
const first=(x,y,p)=>{   // the first path where two parsed values differ
  if(JSON.stringify(x)===JSON.stringify(y)) return null;
  if(x&&y&&typeof x==='object'&&typeof y==='object'){ for(const k of new Set(Object.keys(x).concat(Object.keys(y)))){ const d=first(x[k],y[k],p+'.'+k); if(d) return d; } }
  return p+': node '+JSON.stringify(x)+' | godot '+JSON.stringify(y);
};
const sv=raw.split('\n').find(l=>l.startsWith('SAVES '));
if(sv&&ctx.BOT_SAVES){   // "saveAt":[days]: the first day the two bots' saves part
  const G=JSON.parse(sv.slice(6)); for(const d of Object.keys(ctx.BOT_SAVES).map(Number).sort((a,b)=>a-b)){
    const x=strip(JSON.parse(ctx.BOT_SAVES[d])), y=strip(JSON.parse(G[d]||'null')); const f=all(x,y,'S',[]); if(f.length){ console.log('saves part on day '+d+' ('+f.length+' places):\n  '+f.slice(0,+(process.env.LOTD_DIFFS||12)).join('\n  ')); if(process.env.LOTD_DUMP){ require('fs').writeFileSync(process.env.LOTD_DUMP+'.node.json',JSON.stringify(x,null,1)); require('fs').writeFileSync(process.env.LOTD_DUMP+'.godot.json',JSON.stringify(y,null,1)); } break; } } }
console.log('bots '+opts+': node '+(t1-t0)+' ms, godot '+(t2-t1)+' ms');
if(node===gd){ console.log('SAME ('+node.length+' characters of results)'); process.exit(0); }
console.log('DIFFERENT at '+first(JSON.parse(node),JSON.parse(gd),'out')); process.exit(1);
