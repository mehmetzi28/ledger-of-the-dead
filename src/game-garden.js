// ===== R23 PR B: the grave garden and grafting =====
// The Embalmery's garden: a kept body is planted in a plot (S.garden = [{c, d, f:{meal, salt, blood, moon}, g?}]) and grows
// by the day: 1-2 days as it was (+10% to raise), 3-4 a level a day past 2 (+20%), 5-7 a stage higher (+30%, two levels),
// from 8 over-ripe (it rises Rotten) unless Grave Salt held it or Vesh's Ice House keeps it. Fertilizers: Bone Meal (bone
// dust: a level), Grave Salt (one salt: a day before it rots, up to three), Blood Soil (3 mender trophies: it rises Warded),
// Moonlit Water (only on a Pale Tide: a stage more). A graft (3 trophies of another kind with a kit) makes it rise with
// that kind's kit as an echo at GRAFT_K (m.graft). Raising a plot is the usual raise in town (tryRaise), like the Embalmery.
let GARDEN_ON=true;   // the bots' off-switch ("off":["garden"])
const GARDEN_ROT=8, GARDEN_SALT_MAX=3, GARDEN_MEAL=50, GARDEN_BLOOD=3, GRAFT_TRO=3, GRAFT_K=.6, GARDEN_CH=[10,20,30];
let GARDEN_RISE=null, GARDEN_RAISING=0;   // set around a garden raise: what the risen minion takes, and the raise bonus
const gardenOpen=()=>GARDEN_ON&&bl('embalm')>=1;
const gardenPlots=()=>gardenOpen()?1+bl('embalm'):0;
const gardenL=()=>Array.isArray(S.garden)?S.garden:[];
const gDays=p=>Math.max(0,S.day-(p.d|0));
const gRotAt=p=>GARDEN_ROT+Math.min(GARDEN_SALT_MAX,(p.f&&p.f.salt)|0);
const gRotten=p=>!iceHouse()&&gDays(p)>=gRotAt(p);
function gGrowth(p){   // what the plot would rise as today: levels, stage, raise bonus
  const d=gDays(p), dg=d+wxGarden(d)+stGardenDay(p)+godGarden(),   /* Ulm, rank 5 (game-pantheon.js) */ f=p.f||{};   /* a strong line ripens sooner (game-story.js) */ let lv=0, st=0, ch=GARDEN_CH[0];   /* Thaw: a day ahead (game-wx.js) */
  if(dg>=5){ lv=2; st=1; ch=GARDEN_CH[2]; } else if(dg>=3){ lv=dg-2; ch=GARDEN_CH[1]; }
  if(f.meal) lv++; if(f.moon) st++;
  return {d,lv,st:Math.min(2,st),ch,rot:gRotten(p)};
}
function plant(i){   // a kept body from the Embalmery into a free plot
  const x=(S.embalm||[])[i]; if(!gardenOpen()||S.mode!=='town'||!x||!x.c||gardenL().length>=gardenPlots()) return false;
  S.embalm.splice(i,1); S.garden=gardenL().concat([{c:x.c,d:S.day,f:{}}]); tally('planted'); return true;
}
const menderTrophies=()=>Object.keys(S.trophies||{}).filter(k=>!k.startsWith('b:')&&(S.trophies[k]|0)>0&&(kindInfo(k.replace(/^t:/,''))||{}).role==='mender');
function fertCan(p,k){
  if(!p||S.mode!=='town'||!gardenOpen()) return false; const f=p.f||{};
  if(k==='meal') return !f.meal&&(S.dust||0)>=GARDEN_MEAL;
  if(k==='salt') return (f.salt|0)<GARDEN_SALT_MAX&&(S.salts||0)>0;
  if(k==='blood') return !f.blood&&menderTrophies().reduce((a,x)=>a+(S.trophies[x]|0),0)>=GARDEN_BLOOD;
  if(k==='moon') return !f.moon&&omen()==='paletide';
  return psFertCan(p,k);   /* essence and grain-salt (game-purse.js) */
}
function fertilize(i,k){
  const p=gardenL()[i]; if(!fertCan(p,k)) return false; p.f=p.f||{};
  if(k==='meal'){ S.dust-=GARDEN_MEAL; p.f.meal=1; }
  if(k==='salt'){ S.salts--; p.f.salt=(p.f.salt|0)+1; }
  if(k==='blood'){ let n=GARDEN_BLOOD; for(const x of menderTrophies().sort((a,b)=>S.trophies[b]-S.trophies[a])){ const t=Math.min(n,S.trophies[x]); S.trophies[x]-=t; n-=t; if(!S.trophies[x]) delete S.trophies[x]; if(!n) break; } p.f.blood=1; }
  if(k==='moon') p.f.moon=1;
  psFert(p,k);
  tally('fertilized'); return true;
}
const graftOpts=p=>!p?[]:Object.keys(S.trophies||{}).filter(k=>!k.startsWith('b:')&&(S.trophies[k]|0)>=GRAFT_TRO).map(k=>k.replace(/^t:/,'')).filter((n,i,a)=>a.indexOf(n)===i&&KIT_OF[n]&&n!==p.c.base&&kindInfo(n));
function graft(i,kind){
  const p=gardenL()[i]; if(!p||p.g||S.mode!=='town'||!gardenOpen()||!graftOpts(p).includes(kind)) return false;
  const key=(kindInfo(kind).tw?'t:':'')+kind; S.trophies[key]-=GRAFT_TRO; if(!S.trophies[key]) delete S.trophies[key]; p.g=kind; tally('grafted'); return true;
}
function gardenRaise(i){   // the usual raise in town, with what the plot grew
  const L=gardenL(), p=L[i]; if(!p||S.mode!=='town'||!gardenOpen()) return null; const G=gGrowth(p);
  const c=Object.assign({id:'gdn'+i,tried:false},p.c); c.lvl=Math.min(S.player.lvl+2,(c.lvl|0)+G.lv); if(G.rot) c.cd='rot';
  const run0=S.run, mode0=S.mode, mana=S.player.mana; let res=null;
  S.run={corpses:[c],events:[],raised:0,di:c.rankI|0,enemies:[],log:[]}; S.mode='raise'; GARDEN_RISE={st:G.st,blood:!!(p.f&&p.f.blood),g:p.g||null,f:['blood','moon','meal','salt'].find(k=>p.f&&p.f[k])||null}; GARDEN_RAISING=G.ch;
  try{ S.player.mana=Math.max(mana,raiseCost(c)); tryRaise(c.id,false,true); if(c.tried) res={ok:c.result==='raised',m:(S.run.events[0]||{}).m||null,minion:c.minion}; } finally{ GARDEN_RISE=null; GARDEN_RAISING=0; S.run=run0; S.mode=mode0; S.player.mana=mana; }
  if(c.tried){ L.splice(i,1); if(res&&res.ok){ tally('gardenRaised'); if(p.g) tally('graftRaised'); if(lineN(c.base||c.name)>=3) deedAt('lines','garden'); vowSpoke('raise'); } } return res;   /* the gods (game-pantheon.js) */
}
function gardenRise(m){   // tryRaise: the stage the plot grew, Blood Soil's ward, the graft
  const R=GARDEN_RISE; if(!R||!m) return;
  for(let s=0;s<R.st&&(m.stage||0)<STAGE_MAX;s++){ m.stage=(m.stage||0)+1; const t=rollTrait(m.traits); if(t) m.traits.push(t); }
  if(m.stage) m.lvl0=m.lvl-EVOLVE_AT[m.stage];
  if(R.blood&&!m.traits.includes('warded')) m.traits.push('warded');
  if(R.g) m.graft=R.g;
}
const graftV=(m,k)=>GARDEN_ON&&m&&m.graft&&KIT_OF[m.graft]===k?GRAFT_K:0;   // echoV
const graftKits=m=>GARDEN_ON&&m&&m.graft&&KIT_OF[m.graft]?[KIT_OF[m.graft]]:[];   // echoKits
function gardenDawn(){   // closeDay0: a plot that turns over-ripe tonight is announced once
  mkHeraldDawn();   /* a Plague Herald (game-marks.js) */
  if(wxK('garden','age')&&gardenL().length){ gardenL().forEach(p=>{ p.d=(p.d|0)-1; }); tally('wxGardenAge'); }   /* heat: every plot ages a day (game-wx.js) */
  for(const p of gardenL()) if(gRotten(p)&&!p.rot){ p.rot=1; tally('overripe'); notify(p.c.name+' has gone over-ripe in the grave garden: it will rise Rotten.','bad'); }
}
function gardenFix(g){   // normalizeSave: only what is there
  if('garden' in g){ g.garden=(Array.isArray(g.garden)?g.garden:[]).filter(p=>p&&typeof p==='object'&&p.c&&typeof p.c==='object'&&typeof p.c.name==='string').slice(0,6).map(p=>{ const f=p.f&&typeof p.f==='object'?p.f:{}, o={c:p.c,d:p.d|0,f:{}};
    if(f.meal) o.f.meal=1; if(f.salt>0) o.f.salt=Math.min(GARDEN_SALT_MAX,f.salt|0); if(f.blood) o.f.blood=1; if(f.moon) o.f.moon=1; if(f.ess) o.f.ess=1;   /* the Soul Essence fertilizer (game-purse.js): once a plot */  if(p.g&&KIT_OF[p.g]) o.g=p.g; if(p.rot) o.rot=1; return o; }); }
  for(const m of (g.army||[]).concat(g.reserve||[],g.waiting||[])) if(m&&'graft' in m&&!KIT_OF[m.graft]) delete m.graft;
}
// ----- titles, tip
[['gd_thumb','Green Thumb','Raise twenty bodies from the grave garden.',()=>T_('gardenRaised')>=20,{xpp:4},3],
 ['gd_ripe','Over-Ripe','Let a body rot in the grave garden.',()=>T_('overripe')>=1,{goldp:2},2],
 ['gd_fruit','Strange Fruit','Raise ten grafted bodies.',()=>T_('graftRaised')>=10,{mpow:4},4]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
TIPS.push({id:'garden',t:'The grave garden',m:'The Embalmery has a garden. Plant a kept body in a plot and let it grow: after three days it rises higher, after five a whole stage higher. Past a week it rots. Fertilizers and grafts change what comes up.',when:()=>S.mode==='town'&&gardenOpen()&&(S.embalm||[]).length>0&&!gardenL().length});
TIP_META.garden=['sys','town'];
