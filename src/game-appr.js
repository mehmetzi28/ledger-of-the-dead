// ===== R24 PR A: apprentices, a school of the Ledger =====
// Lesser necromancers who work on their own. The Library takes one at level 2, two at level 4 and three at 5 once the abbey
// has fallen. Each has a name, a temperament (a strength and a flaw), a level, loyalty (0-100) and a small army of their own:
// minions you give them from the Reserve or the army, and bodies they raise on their tasks. (The spec's Library 3 and 5 came
// at day ~98 for the bots, who rarely build the Library past 2: so 2, 4, and 5 with the abbey.) Each dawn each apprentice does
// the task you set (it stands until you change it): farm a cleared gate 5+ levels under you, study a kind, tend the grave
// garden, hold the walls for tomorrow's siege, or climb the Tower 30 floors under your best. The odds are the raid odds of
// their army plus themselves against the target. A lost fight may cost them minions; loyalty falls with losses and rises
// with success and gifts; at 0 they leave with their army. S.appr = [{n, t, o, lvl, xp, loy, army, task:{k,di?,kind?}, log, gd?}];
// S.apprCand = {n, t, o}: who would join today (a new face each week and after each recruit).
let APPR_ON=true;   // the bots' off-switch ("off":["appr"])
const APPR_TEMPS={
  careful:{name:'Careful',good:'Never loses more than one minion a task.',bad:'Brings back 20% less.'},
  ambitious:{name:'Ambitious',good:'Brings back 25% more.',bad:'One task in ten they keep the trophies and the body for themselves.'},
  devout:{name:'Devout',good:'Each task is a deed for your god.',bad:'Refuses every task while the town is in Terror.'},
  cruel:{name:'Cruel',good:'Raises a body 30% more often.',bad:'Each task adds 2 dread.'},
  bookish:{name:'Bookish',good:'Studies twice as fast.',bad:'15% weaker in a fight.'}
};
const APPR_TEMP_IDS=Object.keys(APPR_TEMPS);
const APPR_NAMES=['Edda','Tamsin','Corvin','Hollis','Maudlin','Isolde','Bram','Wren','Oriel','Silas','Agathe','Fenn','Lisbet','Osric','Petra','Jory','Ysolde','Halvard','Nell','Ambrose'];
const APPR_FROM=['a child of Saint Aldric\'s','a Greyhollow outcast','a drowned novice found at the abbey','a gravedigger\'s orphan','a runaway from Miller\'s Ford','a hedge-witch\'s daughter'];
const APPR_TASKS={farm:'Farm a gate',study:'Study',tend:'Tend the garden',hold:'Hold the walls',climb:'Climb the Tower',bounty:'Work a bounty',crypt:'Hold the crypt',pit:'Train in the Pit',exp:'Lead an expedition'};   /* crypt, pit, exp: R34 (game-spokes.js) */   /* bounty: R32, ordained only (game-board.js) */
const APPR_COST=[1500,6000,15000], APPR_LOY0=50, APPR_ARMY=2, APPR_GAP=5, APPR_CLIMB=30, APPR_PAY=.5, APPR_BODY=.3, APPR_CRUEL=.3,
  APPR_CAREFUL=.8, APPR_AMBIT=1.25, APPR_AMBIT_KEEP=.1, APPR_BOOK=.85, APPR_DREAD=2, APPR_DEV=2, APPR_STUDY=3,
  APPR_WIN=2, APPR_FAIL=3, APPR_FALL=5, APPR_GIVE=5, APPR_TAKE=3, APPR_GIFT=10, APPR_GIFT_G=150, APPR_REFUSE=2, APPR_HOLD=8, APPR_LOG=3;
const apprL=()=>Array.isArray(S.appr)?S.appr:[];
const apprCap=()=>!APPR_ON||bl('library')<2?0:bl('library')<4?1:bl('library')>=5&&S.ti&&S.ti.clr&&S.ti.clr[ABBEY]?3:2;
const apprOpen=()=>apprCap()>0||apprL().length>0;
const apprArmyMax=a=>Math.min(5,APPR_ARMY+Math.floor((a.lvl|0)/10));
const apprNeed=l=>20+l*10;
const apprMinions=()=>[].concat(...apprL().map(a=>a.army||[]));
const apprCost=()=>APPR_COST[Math.min(APPR_COST.length-1,apprL().length)];
function apprNewCand(){ const used=apprL().map(a=>a.n); const f=APPR_NAMES.filter(n=>!used.includes(n)); S.apprCand={n:pick(f.length?f:APPR_NAMES),t:pick(APPR_TEMP_IDS),o:Math.floor(Math.random()*APPR_FROM.length),day:S.day}; return S.apprCand; }
const apprRecruitWhy=()=>!apprCap()?'The Library takes an apprentice from level 2.':apprL().length>=apprCap()?(apprCap()<3?'The Library takes another at level 4, and a third at level 5 once the abbey has fallen.':'Three apprentices at most.'):S.mode!=='town'?'Only in town.':!S.apprCand?'No one has come to the Library yet. Someone will by tomorrow.':S.gold<apprCost()?'You need '+apprCost()+' gold.':'';
function apprRecruit(){
  if(apprRecruitWhy()) return false; const c=S.apprCand; S.gold-=apprCost();
  const a={n:c.n,t:c.t,o:c.o,lvl:Math.max(1,S.player.lvl-10),xp:0,loy:APPR_LOY0,army:[],task:null,log:[],day:S.day};
  S.appr=apprL().concat([a]); tally('apprRecruited'); if(S.appr.length>=3) tally('apprThree'); notify(a.n+', '+APPR_FROM[a.o]+', comes to study under you.','ok'); apprNewCand(); return true;
}
// ----- their army: minions you give from the Reserve or the army, and back
const apprGiveable=m=>!!m&&!m.cons&&!m.thrall&&!m.knight&&!m.wall&&!m.lk&&!inOrder(m);
function apprGive(i,uid){
  const a=apprL()[i]; if(!a||S.mode!=='town'||(a.army||[]).length>=apprArmyMax(a)) return false; const m=findMinion(uid); if(!apprGiveable(m)) return false;
  returnGear(m); S.army=S.army.filter(x=>x!==m); S.reserve=(S.reserve||[]).filter(x=>x!==m); bondsClean(); benchRest(m); delete m.post; a.army=(a.army||[]).concat([m]); apprLoy(a,APPR_GIVE); stApprGive(a,m); tally('apprGiven'); return true;
}
function apprTake(i,uid){
  const a=apprL()[i]; if(!a||S.mode!=='town'||!(armyRoom()||reserveRoom())) return false; const m=(a.army||[]).find(x=>x.uid===uid); if(!m) return false;
  a.army=a.army.filter(x=>x!==m); placeMinion(m,true); apprLoy(a,-APPR_TAKE); return true;
}
const apprGiftCost=a=>APPR_GIFT_G*Math.max(1,a.lvl|0);
const apprGiftCan=a=>!!a&&S.mode==='town'&&a.gd!==S.day&&a.loy<100&&S.gold>=apprGiftCost(a);
function apprGift(i){ const a=apprL()[i]; if(!apprGiftCan(a)) return false; S.gold-=apprGiftCost(a); a.gd=S.day; apprLoy(a,APPR_GIFT); return true; }
function apprDismiss(i){   // they go their own way; their army comes home where there is room (the gate otherwise)
  const a=apprL()[i]; if(!a||S.mode!=='town') return false; S.appr=apprL().filter(x=>x!==a); (a.army||[]).forEach(m=>placeMinion(m)); notify(a.n+' leaves the Library with your blessing. Their dead come home.',''); return true;
}
function apprLoy(a,n){ a.loy=clamp(Math.round((a.loy|0)+n),0,100); }
// ----- tasks
function apprSelf(a){ const s=mobStats(0,Math.max(1,a.lvl|0),1,1,false,false); return {atk:s.atk,maxHp:s.hp}; }   // the apprentice in a fight: a body of their level
const apprUnits=a=>(a.army||[]).concat([apprSelf(a)]);
const apprFarmGates=()=>raidGates().filter(di=>RK[di].lv+APPR_GAP<=S.player.lvl);
const apprClimbF=()=>S.tower&&S.tower.best>=APPR_CLIMB+10?Math.max(10,Math.floor((S.tower.best-APPR_CLIMB)/10)*10):0;
const apprStudyKinds=()=>Object.keys(S.kills||{}).filter(k=>(S.kills[k]|0)>0&&kindInfo(k)).sort();
function apprTaskWhy(k,o){   // why the task cannot be set ('' when it can)
  o=o||{}; if(!APPR_TASKS[k]) return 'No such task.';
  if(k==='farm') return apprFarmGates().includes(o.di)?'':'A cleared gate '+APPR_GAP+' or more levels under you.';
  if(k==='study') return bl('library')&&apprStudyKinds().includes(o.kind)?'':'A kind you have killed.';
  if(k==='tend') return gardenOpen()?'':'The Embalmery\'s grave garden.';
  if(k==='hold') return siegeOpen()?'':'Sieges come to the necropolis first.';
  if(k==='climb') return apprClimbF()?'':'Tower floor '+(APPR_CLIMB+10)+' reached.';
  if(k==='bounty'){ const b=townOpen()&&S.bounty&&(S.bounty.list||[]).find(x=>x.id===o.id&&!x.claimed); return b&&!bountyDone(b)&&apprFarmGates().length?'':'An open bounty, and a gate to work it in.'; }
  if(k==='crypt'||k==='pit'||k==='exp') return spkApprWhy(k,o);
  return '';
}
function apprSet(i,k,o){ const a=apprL()[i]; if(!a||S.mode!=='town') return false; if(k==='rest'){ a.task=null; return true; } o=o||{}; if(apprTaskWhy(k,o)) return false; if(k==='bounty'&&!a.p) return false;   /* only the ordained take a contract */ if(k==='exp'&&!a.p) return false; if((k==='crypt'||k==='pit'||k==='exp')&&!(a.army||[]).length) return false;   /* an expedition: the ordained; their dead go (game-spokes.js) */
  a.task=Object.assign({k},k==='farm'?{di:o.di}:{},k==='study'?{kind:o.kind}:{},k==='bounty'?{id:o.id}:{},k==='exp'?{di:o.di}:{}); return true; }
function apprOdds(a,t){   // the chance their task holds, for the fights (farm, climb, hold)
  t=t||a.task; if(!t) return 0; const U=apprUnits(a), bk=a.t==='bookish'?APPR_BOOK:1;
  let p=t.k==='farm'?raidOdds(U,t.di):t.k==='climb'?expBase(U,{k:'band',f:apprClimbF()}):t.k==='hold'?raidOdds(U,siegeGate()):1;
  const pk=(a.p==='bone'?1.1:1)*(a.p==='frost'&&t.k==='climb'?1.1:1);   /* ordination (PR B) */
  return t.k==='farm'||t.k==='climb'||t.k==='hold'?clamp(p*bk*pk*spkHuntK(a,t.k==='farm'?t.di:t.k==='climb'?5:siegeGate()),RAID_MIN,RAID_MAX):1;   /* hunted by a nemesis (game-spokes.js) */
}
function apprXp(a,n){ a.xp=(a.xp|0)+n; while(a.lvl<S.player.lvl-2&&a.xp>=apprNeed(a.lvl)){ a.xp-=apprNeed(a.lvl); a.lvl++; notify(a.n+' reaches level '+a.lvl+'.','ok'); } if(a.lvl>=S.player.lvl-2) a.xp=Math.min(a.xp,apprNeed(a.lvl)-1); }
function apprLosses(a,di){   // a lost fight: each of their minions may fall; a Careful one loses one at most
  const out=[]; for(const m of (a.army||[]).slice()){ if(a.t==='careful'&&out.length) break; if(!hasTrait(m,'gravebound')&&Math.random()<RAID_LOSS&&!(a.p==='blood'&&Math.random()<.5)){ a.army=a.army.filter(x=>x!==m); memorialize(m,{raid:di,appr:a.n}); out.push(m.nick); spkApprNem(a,m,di); } }   /* a nemesis that hunts them (game-spokes.js) */
  if(out.length){ apprLoy(a,-APPR_FALL*out.length); tally('apprLost',out.length); } return out;
}
function apprBody(a,di){   // a body from the gate: into their army when there is room, else your Embalmery
  const D=DUNGEONS[di], t=pick(D.mobs), lv=Math.max(1,Math.min(S.player.lvl,a.lvl|0));
  if((a.army||[]).length<apprArmyMax(a)){ const m={uid:++S.uid,armed:false,eq:null,nick:freeNick(),name:t[0],kind:t[0],role:t[1],rankI:di,lvl:lv,lvl0:lv,xp:0,boss:false,elite:false,hf:t[2],af:t[3],hp:1,maxHp:null,atk:0,stage:0,traits:[rollTrait([])]};
    stAdd(m,'rs',di); syncMinion(m); m.hp=m.maxHp; a.army=(a.army||[]).concat([m]); tally('apprRaised'); return 'raised '+m.nick+' ('+t[0]+')'; }
  const c={name:t[0],base:t[0],role:t[1],rankI:di,lvl:lv,hf:t[2],af:t[3],boss:false,elite:false}; return embKeep(c,true)?'kept a '+t[0]+' body for your Embalmery':'';
}
function apprPayK(a){ return (a.t==='careful'?APPR_CAREFUL:a.t==='ambitious'?APPR_AMBIT:1)*(a.p?APPR_ORD_PAY:1); }
function apprFight(a,t,di){   // farm and climb: the roll, the pay, the losses
  const ok=Math.random()<apprOdds(a,t); if(!ok){ const lost=apprLosses(a,di); apprLoy(a,-APPR_FAIL); apprXp(a,5); return 'was beaten back'+(lost.length?': '+lost.join(', ')+' fell':'')+'.'; }
  const k=apprPayK(a), g=Math.round((15+S.player.lvl*4)*(1+di)*RAID_GOLD*APPR_PAY*k*ngpReward()*(t.k==='climb'?.6:1)); S.gold+=g;
  const keep=a.t==='ambitious'&&Math.random()<APPR_AMBIT_KEEP, bits=['+'+g+' gold'];
  if(!keep){ const n=Math.max(1,Math.round(2*k)), key=t.k==='climb'?'t:'+pick(TW_MOBS)[0]:pick(DUNGEONS[di].mobs)[0]; if(TROPHY[key]){ S.trophies[key]=(S.trophies[key]||0)+n; bits.push(n+' '+key.replace(/^t:/,'')+' troph'+(n>1?'ies':'y')); }
    if(t.k==='farm'&&Math.random()<APPR_BODY+(a.t==='cruel'?APPR_CRUEL:0)+(a.p==='rot'?.25:0)){ const b=apprBody(a,di); if(b) bits.push(b); } }
  (a.army||[]).forEach(m=>minionXp(m,Math.round(mneed(m.lvl)*RAID_XP*.5))); apprXp(a,10+5*di); apprLoy(a,APPR_WIN); tally('apprWins'); if(t.k==='climb') dpClimb();   /* toward the abbey's key (game-deep.js) */
  return 'came back with '+bits.join(', ')+(keep?' (and kept the trophies and a body for themselves)':'')+'.';
}
function apprDo(a){   // one dawn's task; the line for the report, or null
  const t=a.task; if(!t) return null;
  if(a.t==='devout'&&dreadOn()&&dreadBand().id==='terror'){ apprLoy(a,-APPR_REFUSE); tally('apprRefused'); return 'refuses to work while the town is in Terror.'; }
  if(apprTaskWhy(t.k,t)){ a.task=null; return 'cannot do that any more and waits for a new task.'; }
  let m=null;
  if(t.k==='farm') m=apprFight(a,t,t.di)+'';
  else if(t.k==='climb') m=apprFight(a,t,5);
  else if(t.k==='bounty') m=apprBounty(a,t);
  else if(t.k==='study'){ const n=APPR_STUDY+Math.floor((a.lvl|0)/10), x=Math.round((a.t==='bookish'?2*n:n)*(a.p==='frost'?1.5:1)*dpStudyK(t.kind));   /* the week's Trial gate (game-deep.js) */ studyFoe(t.kind,x-1); apprXp(a,8); rsGain(RS_SRC.appr,'an apprentice\'s study'); m='studied the '+t.kind+' ('+x+' kills\' worth).'; }
  else if(t.k==='tend'){ const L=gardenL(); if(!L.length) return 'tends an empty garden.'; L.forEach(p=>{ p.d=(p.d|0)-1; }); apprXp(a,6); tally('apprTended'); if(wxK('appr','tend')){ apprLoy(a,wxK('appr','tend',0)); tally('wxApprTend'); }   /* Planting Day (game-wx.js) */ m='tended the grave garden: every plot grew a day.'; }
  else if(t.k==='crypt'||t.k==='pit'||t.k==='exp') m=spkApprDo(a,t);   /* game-spokes.js */
  else if(t.k==='hold') return siegeWarned()?'is on the walls, waiting for the living.':'waits on the walls. No siege is coming yet.';
  if(a.t==='cruel'&&t.k!=='hold') dread(APPR_DREAD); if(a.t==='devout'&&faithOf()) deed(faithOf(),APPR_DEV); tally('apprTasks');
  return m;
}
function apprLeave(a,why){ S.appr=apprL().filter(x=>x!==a); tally('apprLeft'); notify(a.n+' leaves the Library '+why+', and takes '+((a.army||[]).length?'their '+a.army.length+' dead':'nothing')+' with them.','bad'); }
function apprDawn(){   // closeDay0: each apprentice's task, the week's new face, and anyone whose loyalty ran out
  if(!APPR_ON) return; if(apprCap()&&(!S.apprCand||S.day-(S.apprCand.day|0)>=7)) apprNewCand();
  mkSaintDay();   /* a Choir Saint (game-marks.js) */
  for(const a of apprL().slice()){ mkApprWeek(a); const m=apprDo(a); if(m){ a.log=[{d:S.day,m}].concat(a.log||[]).slice(0,APPR_LOG); notify(a.n+' '+m,''); }
    apprDevCheck(a); if(apprDefect(a)) continue; if(a.loy<=0) apprLeave(a,'in anger'); }
}
function apprAid(r){   // beginSiege: apprentices on the walls hold the first wave if their fight holds
  if(!APPR_ON||!r||r.room!==0) return false; let held=false;
  for(const a of apprL().filter(x=>x.task&&x.task.k==='hold')){ if(held) break; const ok=Math.random()<apprOdds(a);
    if(ok){ held=true; r.room=1; apprLoy(a,APPR_HOLD); apprXp(a,20); tally('apprHeld'); log(a.n+' and their dead hold the first wave on the walls. The living who reach you are fewer.','ok'); }
    else { const lost=apprLosses(a,r.di); apprLoy(a,-APPR_FAIL); log(a.n+' could not hold the first wave'+(lost.length?': '+lost.join(', ')+' fell':'')+'.','bad'); } }
  return held;
}
// ----- the save: the armies go through the army's repair (normalizeSave tags them like the Reserve), the rest here
function apprIn(g){   // before the army is repaired: tag each apprentice's minions
  if(!('appr' in g)) return; g.appr=(Array.isArray(g.appr)?g.appr:[]).filter(a=>a&&typeof a==='object'&&typeof a.n==='string').slice(0,3);
  g.appr.forEach((a,i)=>{ (Array.isArray(a.army)?a.army:[]).forEach(m=>{ if(m&&typeof m==='object'){ m._raid='ap'+i; g.army.push(m); } }); });
}
function apprOut(g){   // after: split them back out and clean the rest
  if(!('appr' in g)){ delete g.apprCand; return; } const num=(v,d)=>typeof v==='number'&&isFinite(v)?v:d;
  g.appr=g.appr.map((a,i)=>{ const o={n:cleanNick(a.n)||'Nameless',t:APPR_TEMPS[a.t]?a.t:'careful',o:clamp(Math.floor(num(a.o,0)),0,APPR_FROM.length-1),lvl:Math.max(1,Math.floor(num(a.lvl,1))),xp:Math.max(0,Math.floor(num(a.xp,0))),loy:clamp(Math.round(num(a.loy,APPR_LOY0)),0,100),army:g.army.filter(m=>m._raid==='ap'+i).slice(0,5),task:null,log:[],day:Math.floor(num(a.day,0))};
    const t=a.task; if(t&&typeof t==='object'&&APPR_TASKS[t.k]){ o.task={k:t.k}; if(t.k==='farm'){ if(RK[t.di]) o.task.di=t.di; else o.task=null; } if(t.k==='study'){ if(typeof t.kind==='string') o.task.kind=t.kind; else o.task=null; } if(t.k==='bounty'){ if(BOUNTIES[t.id]&&APPR_PATH[a.p]) o.task.id=t.id; else o.task=null; } if(t.k==='exp'){ if(RK[t.di]&&APPR_PATH[a.p]) o.task.di=t.di; else o.task=null; } }
    if(Array.isArray(a.log)) o.log=a.log.filter(x=>x&&typeof x.m==='string').slice(0,APPR_LOG).map(x=>({d:Math.floor(num(x.d,0)),m:cleanText(x.m)}));
    if(a.gd!=null) o.gd=Math.floor(num(a.gd,0)); if(APPR_PATH[a.p]) o.p=a.p; if(a.dv) o.dv=1; if(a.lnG) o.lnG=1;   /* a line's gift, once (game-story.js) */ return keepOrder(a,o); });
  g.army=g.army.filter(m=>!(typeof m._raid==='string'&&m._raid.startsWith('ap'))); g.appr.forEach(a=>a.army.forEach(m=>{ delete m._raid; m.eq=null; m.armed=false; }));
  const c=g.apprCand; if(c&&typeof c==='object'&&typeof c.n==='string'&&APPR_TEMPS[c.t]) g.apprCand={n:cleanNick(c.n)||'Nameless',t:c.t,o:clamp(Math.floor(num(c.o,0)),0,APPR_FROM.length-1),day:Math.floor(num(c.day,0))}; else delete g.apprCand;
}
// ----- titles, tip
[['ap_teacher','Teacher','Take an apprentice.',()=>T_('apprRecruited')>=1,{xpp:2},2],
 ['ap_three','Three Students','Have three apprentices at once.',()=>T_('apprThree')>=1,{goldp:4},4]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
TIPS.push({id:'appr',t:'Apprentices',m:'The Library takes an apprentice now. Each has a temperament, a level and loyalty. Give them a few minions from the Reserve and a task each dawn: farm an old gate, study a kind, tend the garden, hold the walls or climb the Tower.',when:()=>S.mode==='town'&&apprCap()>0&&!apprL().length&&!!S.apprCand});
TIP_META.appr=['sys','town'];
// ===== R24 PR B: ordination, the Devoted, defection, succession =====
// At level 30 (and loyalty 50) an apprentice can be ordained on a path for 5000 gold: their tasks pay 20% more and they
// gain the path's passive at half strength (Bone: +10% to their fights; Blood: a falling minion is saved half the time;
// Frost: studies 50% more and climbs 10% better; Rot: a body 25% more often). At loyalty 100 they become Devoted (kept
// while loyalty stays 50 or more): once a siege they take the blow that would fell you. An Ambitious apprentice at loyalty
// under 20 may go over to the rival (a quarter of dawns while the rival's war runs): they wait in the first room of their
// gate with two of their dead, a fight against your own student. At New Game+ after Keep writing, the Ledger can pass to
// an ordained apprentice (S.heirPick): the new cycle's hero takes their temperament as a perk and three of their dead as
// a Reserve (at level 1), and the old keeper stays on as the Mentor (+5% XP). S.heir = {n,t,p}, S.mentor = {n}.
const APPR_ORD_LV=30, APPR_ORD_LOY=50, APPR_ORD_G=5000, APPR_ORD_PAY=1.2, APPR_DEV_AT=100, APPR_DEV_KEEP=50, APPR_DEV_HP=.5,
  APPR_DEFECT_LOY=20, APPR_DEFECT=.25, APPR_TURN_HP=3, APPR_TURN_ATK=1.4, APPR_HEIR_N=3, APPR_MENTOR_XP=5;
const APPR_PATH={bone:{name:'Bone',d:'+10% to their fights.'},blood:{name:'Blood',d:'A falling minion is saved half the time.'},frost:{name:'Frost',d:'Studies 50% more and climbs 10% better.'},rot:{name:'Rot',d:'Raises a body 25% more often.'}};
const APPR_HEIR={careful:{k:'hpp',v:5,d:'+5% max HP'},ambitious:{k:'goldp',v:5,d:'+5% gold'},devout:{k:'manap',v:5,d:'+5% max mana'},cruel:{k:'dmgp',v:4,d:'+4% damage'},bookish:{k:'xpp',v:4,d:'+4% XP'}};
const apprOrdWhy=a=>!a?'':a.p?'Already ordained.':(a.lvl|0)<APPR_ORD_LV?'Level '+APPR_ORD_LV+' first.':a.loy<APPR_ORD_LOY?'Loyalty '+APPR_ORD_LOY+' first.':S.mode!=='town'?'Only in town.':S.gold<APPR_ORD_G?'You need '+APPR_ORD_G+' gold.':'';
function apprOrdain(i,p){ const a=apprL()[i]; if(!a||!APPR_PATH[p]||apprOrdWhy(a)) return false; S.gold-=APPR_ORD_G; a.p=p; tally('apprOrdained'); notify(a.n+' is ordained on the path of '+APPR_PATH[p].name+'.','ok'); return true; }
const apprDevoted=a=>!!a&&!!a.dv&&a.loy>=APPR_DEV_KEEP;
function apprDevCheck(a){ if(a.loy>=APPR_DEV_AT&&!a.dv){ a.dv=1; tally('apprDevoted'); notify(a.n+' would die for you now: Devoted.','ok'); } }
function apprGuard(){   // playerFalls: in a siege, a Devoted apprentice takes the blow once
  const r=S.run; if(!APPR_ON||!r||!r.siege||r.apGuard) return false; const a=apprL().find(apprDevoted); if(!a) return false;
  r.apGuard=1; S.player.hp=Math.max(1,Math.round(pMax()*APPR_DEV_HP)); apprLoy(a,-10); tally('apprGuarded'); log(a.n+' throws themselves between you and the blow. You stand at '+S.player.hp+' HP.','story'); return true;
}
function apprDefect(a){   // apprDawn: an Ambitious apprentice with little loyalty left may go over to the rival
  if(!APPR_ON||a.t!=='ambitious'||a.loy>=APPR_DEFECT_LOY) return false; if(!rivalOpen()) return apprInqDefect(a);   /* no rival left: the Inquisition (game-after.js) */ if(!(rv().met&&rv().name)) return false; if(Math.random()>=APPR_DEFECT) return false;
  const di=a.task&&a.task.k==='farm'?a.task.di:Math.max(0,...raidGates()), k=(a.army||[]).slice(0,2).map(m=>m.kind).filter(n=>DUNGEONS[di].mobs.some(x=>x[0]===n));
  S.appr=apprL().filter(x=>x!==a); S.apprFoe={n:a.n,lvl:Math.max(1,a.lvl|0),di,k}; tally('apprDefected'); notify(a.n+' has gone over to '+rv().name+', and waits for you in the '+DUNGEONS[di].name+' with their dead.','bad'); return true;
}
function turncoatRoom(list,di,room,lvl){   // buildRoom: the turncoat in the first room of their gate
  const F=S.apprFoe, r=S.run; if(!F||F.di!==di||room!==0||!r||r.trial||r.rift||r.sv||r.rg||r.rk||r.wk||r.tw) return;
  const mob=DUNGEONS[di].mobs.find(x=>x[1]==='striker')||DUNGEONS[di].mobs[0], L=Math.max(lvl,F.lvl), s=mobStats(di,L,mob[2],mob[3],false,true);
  list.unshift({id:'e'+(++S.uid),name:F.n+' the Turncoat',base:mob[0],role:'reaper',rankI:di,lvl:L,hf:mob[2],af:mob[3],boss:false,elite:true,maxHp:Math.round(s.hp*APPR_TURN_HP),hp:Math.round(s.hp*APPR_TURN_HP),atk:Math.max(1,Math.round(s.atk*APPR_TURN_ATK)),dead:false,turncoat:1});
  for(const k of F.k||[]){ const m=DUNGEONS[di].mobs.find(x=>x[0]===k); if(!m) continue; const t=mobStats(di,L,m[2],m[3],false,false); list.push({id:'e'+(++S.uid),name:k,base:k,role:m[1],rankI:di,lvl:L,hf:m[2],af:m[3],boss:false,elite:false,maxHp:t.hp,hp:t.hp,atk:t.atk,dead:false}); }
  delete S.apprFoe; tally('turncoatMet'); r.events=(r.events||[]); log(F.n+' stands in your way with the dead you gave them. "You taught me well enough."','bad');
}
// ----- succession
const apprHeirs=()=>apprL().map((a,i)=>[a,i]).filter(([a])=>a.p).map(([a,i])=>i);
const heirOpen=()=>!!(S&&S.ending&&S.ending.k==='kept'&&apprHeirs().length);
function apprHeirPick(i){ if(i==null||i===''){ delete S.heirPick; return true; } i=+i; if(!heirOpen()||!apprHeirs().includes(i)) return false; S.heirPick=S.heirPick===i?undefined:i; if(S.heirPick==null) delete S.heirPick; return true; }
function heirTake(){   // startNGP, before newGame: who takes the book, if anyone (else the last heir and Mentor stay)
  const i=S.heirPick, a=heirOpen()&&apprHeirs().includes(i)?apprL()[i]:null; delete S.heirPick; if(!a) return S.heir||S.mentor?{heir:S.heir,mentor:S.mentor,army:[],keep:1}:null;
  return {heir:{n:a.n,t:a.t,p:a.p},mentor:{n:'The old keeper'},army:(a.army||[]).slice(0,APPR_HEIR_N).map(m=>JSON.parse(JSON.stringify(m)))};
}
function heirStart(h){   // startNGP, after newGame: the new hero's Reserve and the Mentor
  if(!h) return; if(h.heir) S.heir=h.heir; if(h.mentor) S.mentor=h.mentor; if(h.keep) return; S.reserve=S.reserve||[];
  for(const m of h.army){ m.uid=++S.uid; m.lvl=m.lvl0=1; m.xp=0; m.stage=0; m.eq=null; m.armed=false; delete m.marks; delete m.lin; delete m.graft; m.traits=(m.traits||[]).slice(0,1); syncMinion(m); m.hp=m.maxHp; S.reserve.push(m); }
  tally('bookChanged'); notify('The Ledger changes hands. '+h.heir.n+' writes now; the old keeper stays on as the Mentor.','story');
}
const heirB=k=>(S&&S.heir&&APPR_HEIR[S.heir.t]&&APPR_HEIR[S.heir.t].k===k?APPR_HEIR[S.heir.t].v:0)+(S&&S.mentor&&k==='xpp'?APPR_MENTOR_XP:0);   // xb
function heirFix(g){   // normalizeSave
  if(g.heir&&typeof g.heir==='object'&&typeof g.heir.n==='string'&&APPR_TEMPS[g.heir.t]) g.heir={n:cleanNick(g.heir.n)||'Nameless',t:g.heir.t,p:APPR_PATH[g.heir.p]?g.heir.p:'bone'}; else delete g.heir;
  if(g.mentor&&typeof g.mentor==='object') g.mentor={n:'The old keeper'}; else delete g.mentor;
  if(g.apprFoe&&typeof g.apprFoe==='object'&&typeof g.apprFoe.n==='string'&&g.apprFoe.inq) g.apprFoe={n:cleanNick(g.apprFoe.n)||'Nameless',lvl:Math.max(1,Math.floor(+g.apprFoe.lvl||1)),di:-1,k:[],inq:1};   /* the Inquisition's turncoat (game-after.js) */
  else if(g.apprFoe&&typeof g.apprFoe==='object'&&typeof g.apprFoe.n==='string'&&RK[g.apprFoe.di]) g.apprFoe={n:cleanNick(g.apprFoe.n)||'Nameless',lvl:Math.max(1,Math.floor(+g.apprFoe.lvl||1)),di:g.apprFoe.di,k:Array.isArray(g.apprFoe.k)?g.apprFoe.k.filter(x=>typeof x==='string').slice(0,2):[]}; else delete g.apprFoe;
  if(!Number.isInteger(g.heirPick)) delete g.heirPick;
}
[['ap_ordained','Ordained','Ordain an apprentice.',()=>T_('apprOrdained')>=1,{mpow:3},3],
 ['ap_book','The Book Changes Hands','Pass the Ledger to an apprentice.',()=>T_('bookChanged')>=1,{xpp:4},5],
 ['ap_betrayed','Betrayed','An apprentice goes over to the rival.',()=>T_('apprDefected')>=1,{drp:2},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
