// ===== R23 PR A: bloodlines and retirement =====
// Every kind of foe keeps a line, S.lines = {kind: [{n, t, mk, kl, d, dbl}]}: an Elder or older minion that falls (memorialize)
// adds an ancestor to its kind's line; one retired at the Charnel Yard adds one that counts double, with a free headstone.
// A minion raised later (tryRaise, so the Embalmery and the valley's bodies too) inherits from the line as it stands then:
// m.lin = the line's count, read by extraMul (+3% a step up to +15%), a chance to rise with an ancestor's trait instead of
// a random one, a level more from 5, and at 8 its Elder mark taken from an ancestor without a choice.
let LINES_ON=true;   // the bots' off-switch ("off":["lines"])
const LINE_CAP=8, LINE_K=[0,.03,.06,.09,.09,.12,.12,.12,.15], LINE_TR=[0,0,.25,.5,.5,1,1,1,1], LINE_LV_AT=5, LINE_MARK_AT=8, LINE_STAGE=2, RETIRE_YARD=1;
const lineKind=m=>m&&(m.kind||m.name);
const lineOf=k=>(S&&S.lines&&Array.isArray(S.lines[k]))?S.lines[k]:[];
const lineN=k=>Math.min(LINE_CAP,lineOf(k).reduce((a,x)=>a+(x.dbl||godAncDbl(x)?2:1),0));   /* the Choir, rank 5 (game-pantheon.js) */
const lineCan=m=>LINES_ON&&!!m&&!m.thrall&&!m.cons&&!m.knight&&(m.stage||0)>=LINE_STAGE&&!!lineKind(m);
function lineAdd(m,dbl){   // an ancestor joins its kind's line; the oldest single goes first once the line is full
  if(!lineCan(m)) return false; dbl=dbl||mkSaintLine();   /* a Choir Saint (game-marks.js) */ const k=lineKind(m); S.lines=S.lines&&typeof S.lines==='object'?S.lines:{}; const L=S.lines[k]=lineOf(k).slice();
  const best=(m.traits||[]).filter(t=>TRAITS[t]).slice(-1)[0]||null;   /* its latest trait: the one evolution gave it */
  L.push(Object.assign({n:m.nick,d:S.day,st:m.stage|0},best?{t:best}:{},m.marks&&m.marks.length?{mk:m.marks[0]}:{},m.kills?{kl:m.kills}:{},dbl?{dbl:1}:{}));
  while(L.reduce((a,x)=>a+(x.dbl?2:1),0)>LINE_CAP&&L.length>1){ const i=L.findIndex(x=>!x.dbl); L.splice(i<0?0:i,1); }
  tally('ancestors'); if(lineN(k)>=LINE_CAP) tally('dynasty'); deedAt('lines','anc'); if((m.sty||[]).some(e=>e[1]==='rs'&&e[3]==='preserved')) deedAt('lines','pres'); if(lineN(k)>=8) deedAt('lines','line8');   /* the gods watch (game-pantheon.js) */ return true;
}
const lineK=m=>LINES_ON&&m&&m.lin?LINE_K[Math.min(LINE_CAP,m.lin|0)]||0:0;   // extraMul: every stat
function lineRise(m){   // tryRaise: the new minion inherits from its line
  if(!LINES_ON||!m||m.thrall) return null; const k=lineKind(m), n=Math.min(LINE_CAP,lineN(k)+(lineN(k)?wxK('lines','step',0):0)); if(!n) return null; m.lin=n;   /* blood rain: a step more (game-wx.js) */
  const L=lineOf(k).filter(x=>x.t&&TRAITS[x.t]); let t=null;
  if(L.length&&LINE_TR[n]>0&&Math.random()<LINE_TR[n]*godLineTr()){   /* Vesh, rank 5 (game-pantheon.js) */ t=L[Math.floor(Math.random()*L.length)].t; if(!m.traits.includes(t)){ m.traits[0]=t; tally('lineTraits'); } }
  if(n>=LINE_LV_AT) m.lvl=Math.max(m.lvl,Math.min(S.player.lvl+2,m.lvl+1));
  return {n,t};
}
function lineMark(m){   // checkEvolve: a line of 8 gives the Elder mark without a choice
  if(!LINES_ON||!m||(m.lin|0)<LINE_MARK_AT||m.stage!==MARK_AT[0]||typeof markPend!=='function'||!markPend(m)) return;
  const want=lineOf(lineKind(m)).map(x=>x.mk).filter(Boolean), opts=markOpts(m), k=want.find(x=>opts.includes(x))||opts[0]; if(k){ (m.marks=m.marks||[]).push(k); tally('lineMarks'); stAdd(m,'mk',k); }
}
function lineTxt(k){ const n=lineN(k); return n?'Line of '+k+': '+n+' ancestor'+(n>1?'s':'')+', +'+Math.round(LINE_K[n]*100)+'%':''; }
// ----- retirement at the Charnel Yard
const retireCan=m=>!!m&&lineCan(m)&&S.mode==='town'&&bl('yard')>=RETIRE_YARD&&!m.lk&&!m.wall&&S.army.concat(S.reserve||[]).includes(m);
function retire(uid){
  const m=findMinion(uid); if(!retireCan(m)) return false;
  lineAdd(m,true); returnGear(m); S.army=S.army.filter(x=>x!==m); if(S.reserve) S.reserve=S.reserve.filter(x=>x!==m); bondsClean();
  const e=memorialize(m,{ret:1}); if(e) e.hs=Math.max(1,e.hs|0); tally('retired'); deedAt('lines','retire'); syncArmy(); return true;
}
function lineFix(g){   // normalizeSave: only what is there
  if(!('lines' in g)) return; const o={}; if(g.lines&&typeof g.lines==='object') for(const k in g.lines){ const L=Array.isArray(g.lines[k])?g.lines[k]:[];
    const c=L.filter(x=>x&&typeof x==='object'&&typeof x.n==='string').slice(-LINE_CAP).map(x=>Object.assign({n:x.n.slice(0,40),d:x.d|0,st:x.st|0},x.t&&TRAITS[x.t]?{t:x.t}:{},x.mk&&MARK[x.mk]?{mk:x.mk}:{},x.kl>0?{kl:x.kl|0}:{},x.dbl?{dbl:1}:{}));
    if(c.length) o[String(k).slice(0,60)]=c; }
  g.lines=o;
  for(const m of (g.army||[]).concat(g.reserve||[],g.waiting||[])) if(m&&'lin' in m){ const n=Math.floor(+m.lin); if(n>0) m.lin=Math.min(LINE_CAP,n); else delete m.lin; }
}
// ----- titles, tip
[['ln_dynasty','Dynasty','Grow a line of eight ancestors.',()=>T_('dynasty')>=1,{mpow:5},4],
 ['ln_retire','Honorable Discharge','Retire ten minions.',()=>T_('retired')>=10,{hpp:3},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
TIPS.push({id:'lines',t:'Bloodlines',m:'An Elder or older minion that falls adds an ancestor to its kind\'s line. Every minion of that kind raised later inherits from the line: more strength, and in time its ancestors\' traits. With the Charnel Yard you can retire an Elder you have outgrown: it goes to the Memorial with a headstone and counts twice in its line.',when:()=>S.mode==='town'&&LINES_ON&&S.army.concat(S.reserve||[]).some(m=>(m.stage||0)>=LINE_STAGE)});
TIP_META.lines=['sys','army'];
