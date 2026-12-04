// ===== R45: the deep places open outward. The Rift leaks a fold door into a gate after a new weekly best, tears the sky over
// Saint Aldric's and sells Greyhollow Riftstone tools on a deep dive, and pays research points for every sigil it opens. The
// Tower's milestone floors pay a building's upkeep for a week, an apprentice's climbs count toward the abbey's deep key, and
// a deep climber's Tower parts sew at the Throne's tier. A Trial at par pays the nearest village, guides the week's
// expeditions to its gate and sharpens an apprentice's study of its kinds. The abbey writes the crossed-out name into the
// Memorial as Unwritten (its line gains a double ancestor); the Hunger beaten softens the next siege and cheers the valley;
// the full Scribe's Regalia makes study pay more. S.dp holds the state (dropped by New Game+, so the abbey's news is once a cycle).
let DEEP_ON=true;   // the bots' off-switch ("off":["deep"])
const DP_FOLD_DAYS=3, DP_RIFT_VIL=20, DP_RIFT_ALD=-3, DP_RIFT_GREY=3, DP_SIG_RP=3, DP_TW_MILE=[25,50,75,100], DP_UP_DAYS=7, DP_CLIMB_MAX=10,
  DP_TW_G5=75, DP_PAR_STAND=5, DP_PAR_EXP=.05, DP_HUNGER_STAND=10, DP_REG_RP=2;
const dpOn=()=>DEEP_ON&&!!S&&!!S.player;
const dpSt=()=>{ if(!S.dp||typeof S.dp!=='object'||Array.isArray(S.dp)) S.dp={}; return S.dp; };
// ----- the Rift leaks
function dpFoldOpen(d){   // weekEnd: a new weekly best opens a fold door in one cleared gate (the week's hash)
  if(!dpOn()) return null; const gs=[]; for(let i=0;i<GATE_N;i++) if(S.ti&&S.ti.clr&&S.ti.clr[i]) gs.push(i); if(!gs.length) return null;
  const g=gs[dayHash(weekNo(),d|0,0x45f)%gs.length]; dpSt().fold={g,until:S.day+DP_FOLD_DAYS,d:d|0}; tally('dpFolds');
  notify('The Rift leaks: a fold door opens in the '+DUNGEONS[g].name+' until day '+(S.day+DP_FOLD_DAYS)+'. Clear the gate to pass through it.','story'); return g;
}
const dpFold=g=>{ const f=dpOn()&&S.dp&&S.dp.fold; return f&&f.until>=S.day&&(g==null||f.g===g)?f:null; };
function dpFoldClear(r){   // gateCleared: the fold door pays a shard, and a Riftborn piece from a deep enough week
  const f=r&&dpFold(r.di); if(!f||r.tw||r.rift||r.trial||r.siege) return false; delete S.dp.fold; tally('dpFoldWon'); gainShards(1,'a fold door');
  let it=null; if(f.d>=RB_AT){ it=makeRiftborn(f.d,dayHash(S.day,f.d,0x461),'through a fold door'); if(!it) notify('Your bag is full: the fold door\'s Riftborn piece was lost.','bad'); }
  if(r.events) r.events.push({m:'You pass through the fold door in the '+DUNGEONS[r.di].name+': the Rift pays its toll.',c:'ok'}); return true;
}
const dpGateLine=i=>{ const f=dpFold(i); return f?'<div role="note" class="q-note ok">A fold door stands open here until day '+f.until+'. Clear the gate to pass through it.</div>':''; };   // the gate's card
function dpRiftVil(r){   // riftCleared: a deep dive is heard in the valley, once a day
  if(!dpOn()||!r||!(r.rift>DP_RIFT_VIL)||typeof stand!=='function'||!VIL_ON) return; const s=dpSt(); if(s.rv===S.day) return; s.rv=S.day;
  stand('aldric',DP_RIFT_ALD,'the sky tears over them'); stand('grey',DP_RIFT_GREY,'Riftstone tools'); tally('dpRiftVil');
}
function dpSigils(){   // riftCleared, unlockSigil: each sigil that opens pays research points (the first call only counts)
  if(!dpOn()||typeof sigOpenN!=='function') return 0; const s=dpSt(), n=sigOpenN(); if(typeof s.sg!=='number'){ s.sg=n; return 0; }
  if(n<=s.sg) return 0; const k=n-s.sg; s.sg=n; tally('dpSigRP',k); return typeof rsGain==='function'?rsGain(DP_SIG_RP*k,'new sigils'):0;
}
// ----- the Tower reaches the town
function dpTowerMile(f0,f){   // a floor won: a milestone floor reached for the first time pays the costliest building's upkeep for a week
  if(!dpOn()) return; for(const k of DP_TW_MILE) if(f0<k&&f>=k){ dpSt().up=S.day+DP_UP_DAYS; tally('dpMile'); notify('Floor '+k+' of the Hell Tower: the town hears of it and pays your costliest building\'s upkeep for a week.','ok'); }
}
const dpUpKey=()=>{ if(!dpOn()||!S.dp||!(S.dp.up>=S.day)||typeof upkeepOf!=='function') return null; let b=null,c=0; for(const k of Object.keys(BUILD)){ const x=upkeepOf(k); if(x>c){ c=x; b=k; } } return b; };   // upkeepDawn
function dpClimb(){   // apprFight: a climb that held counts a floor of yours toward the abbey's deep key for each ten they climbed
  if(!dpOn()||typeof apprClimbF!=='function') return; const s=dpSt(), c=Math.min(DP_CLIMB_MAX,(s.cl|0)+Math.floor(apprClimbF()/10)); if(c>(s.cl|0)){ s.cl=c; tally('dpClimb'); }
}
const dpClimbF=()=>dpOn()&&S.dp?S.dp.cl|0:0;   // ABBEY_KEYS.deep
const dpTwG=()=>dpOn()&&S.tower&&S.tower.best>=DP_TW_G5?5:4;   // kindInfo: a Tower part sews at the Throne's tier for a deep climber
// ----- Trials teach the valley
const dpParDi=()=>{ if(!dpOn()||typeof trialBestWeek!=='function'||!S.trials) return -1; const e=trialBestWeek(); return e&&e.hp?e.di:-1; };   // this week's par gate
const dpNearVil=di=>{ if(typeof VIL_IDS==='undefined') return null; let b=null,bd=Infinity; for(const v of VIL_IDS){ const d=mapDist(VILLAGES[v].node,gateNode(di)); if(d<bd){ bd=d; b=v; } } return b; };
function dpParVil(r){   // trialCleared, par beaten (once a week): the nearest village heard of the clean work
  if(!dpOn()||!VIL_ON) return; const v=dpNearVil(r.di); if(!v||vilGone(v)) return; stand(v,DP_PAR_STAND,'a clean Trial'); tally('dpParVil');
  if(r.events) r.events.push({m:VILLAGES[v].name+' hears of the clean work: +'+DP_PAR_STAND+' standing.',c:'ok'});
}
const dpExpK=t=>t&&t.di!=null&&t.k!=='band'&&dpParDi()===t.di?DP_PAR_EXP:0;   // expOdds: every step
const dpStudyK=kind=>{ if(!dpOn()||!S.trials||!S.trials.cur) return 1; const c=S.trials.cur; return c.w===trialWeek()&&c.di>=0&&DUNGEONS[c.di]&&DUNGEONS[c.di].mobs.some(m=>m[0]===kind)?2:1; };   // apprDo: study
// ----- the abbey answers
function dpUnwritten(m){   // scriptCross: the crossed-out name is written in the Memorial as Unwritten, and its line gains a double ancestor
  if(!dpOn()||!m) return false; const e=Object.assign({nick:m.nick,kind:m.kind||m.name,name:m.name,rk:m.rankI|0,lvl:m.lvl,st:m.stage||0,tr:(m.traits||[]).slice(),role:m.role,day:S.day},m.kills?{kl:m.kills}:{},{uw:1,hs:1});
  S.memorial=[e].concat(S.memorial||[]); while(S.memorial.length>MEM_MAX){ const j=S.memorial.map(x=>!x.maus&&!x.hs).lastIndexOf(true); S.memorial.splice(j<0?MEM_MAX:j,1); }
  if(typeof lineAdd==='function') lineAdd(m,true); tally('dpUnwritten'); return true;
}
function dpHunger(r){   // gateCleared in the abbey: the Inquisition and the villages hear, once a cycle
  if(!dpOn()||!r||r.di!==ABBEY) return; const s=dpSt(); if(s.hn) return; s.hn=1; s.hs=1; tally('dpHunger');
  if(typeof standAll==='function'&&VIL_ON) standAll(DP_HUNGER_STAND,'the Hunger beaten');
  if(r.events) r.events.push({m:'The valley hears that the Hunger is beaten: every village +'+DP_HUNGER_STAND+' standing, and the next siege comes a tier lower.',c:'ok'});
}
const dpSiegeEase=()=>dpOn()&&S.dp&&S.dp.hs?-1:0;   // siegeTier
function dpSiegeDone(){ if(S&&S.dp&&S.dp.hs) delete S.dp.hs; }   // siegeEnd: the ease is spent
const dpRegRP=()=>dpOn()&&typeof setCount==='function'&&setCount(ABBEY)>=3?DP_REG_RP:0;   // rsStudyRP: the full Scribe's Regalia
// ----- save and Codex
function dpFix(g){   // normalizeSave
  if(!('dp' in g)) return; const o=g.dp, n=v=>typeof v==='number'&&isFinite(v); if(!o||typeof o!=='object'||Array.isArray(o)){ delete g.dp; return; }
  const x={}; const f=o.fold; if(f&&typeof f==='object'&&Number.isInteger(f.g)&&f.g>=0&&f.g<GATE_N&&n(f.until)&&n(f.d)) x.fold={g:f.g,until:Math.floor(f.until),d:Math.max(0,Math.floor(f.d))};
  for(const k of ['rv','up','sg']) if(n(o[k])&&o[k]>=0) x[k]=Math.floor(o[k]); if(n(o.cl)&&o.cl>0) x.cl=Math.min(DP_CLIMB_MAX,Math.floor(o.cl)); if(o.hn) x.hn=1; if(o.hs) x.hs=1;
  g.dp=keepOrder(o,x);
}
function dpCxHTML(){
  return '<p class="group-h">The deep places open outward</p>'+cxList([
    cxRow('Fold doors','A new weekly best in the Rift opens a fold door in one cleared gate for '+DP_FOLD_DAYS+' days. Clear that gate: a shard, and a Riftborn piece from a week deep enough.'),
    cxRow('Deep dives','A Rift depth past '+DP_RIFT_VIL+' cleared: Saint Aldric\'s '+DP_RIFT_ALD+' standing, Greyhollow +'+DP_RIFT_GREY+', once a day. Each sigil that opens pays '+DP_SIG_RP+' research points.'),
    cxRow('The Tower\'s floors','<span>Floors 25, 50, 75 and 100: the town pays your costliest building\'s upkeep for a week.</span> <span>An apprentice\'s climb counts a floor of yours toward the abbey\'s deep key for every ten they climb (at most '+DP_CLIMB_MAX+').</span> <span>From floor '+DP_TW_G5+', Tower parts sew at the Throne\'s tier.</span>'),
    cxRow('Trials','<span>A Trial at par: the nearest village +'+DP_PAR_STAND+' standing.</span> <span>Expeditions to that gate this week are '+Math.round(DP_PAR_EXP*100)+'% likelier on every step.</span> <span>An apprentice studying a kind of the week\'s Trial gate learns twice as much.</span>'),
    cxRow('Vane Abbey','<span>The name you cross out is written in the Memorial as Unwritten, with a headstone, and its line gains an ancestor counting double.</span> <span>The Hunger beaten: every village +'+DP_HUNGER_STAND+' standing and the next siege a tier lower, once a cycle.</span> <span>The full Scribe\'s Regalia: study pays +'+DP_REG_RP+' research points.</span>')]);
}
