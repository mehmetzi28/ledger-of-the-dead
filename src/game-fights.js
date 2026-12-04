// ===== R39: fights one action can't skip. At the top of the curve a late army wiped a wave before it acted, and the cure
// was ever bigger multipliers. These are rules instead. The phase gate: a boss with a second phase still to come holds at
// its phase line against one action's damage (overkill is lost) until it has acted once, so its twist always shows; for
// siege bosses from tier 3, the Purge's Grand Inquisitor (two gates, 66% and 33%, the second its Last Rite), gate bosses
// at Brutal and Nightmare, Tower wardens from floor 50 and Rift guardians. Siege waves from tier 3 come in two ranks: the
// front (vanguards, Shieldwalls, the boss) at once and the rest at the start of turn 2, whatever became of the first. A
// Relic Bearer's banner keeps its rank from the first lethal blow. The Purge is three waves of two ranks. A Brutal or
// Nightmare gate boss is joined by one of its court on turn 2. The crypt's posts strike first in vaults, on stairs and
// where they outrank the band. The Pit's bouts can be fought turn by turn (pitSim takes one order a turn).
// Run state only: e.pgate (held), e.pgAt (its line), e.gi/e.lr (the Inquisitor's gates), e.rk/e.bnU (rank, banner used),
// r.rank2 (the rank still to come), r.addT (a court still to come); S.pit.step (a bout fought turn by turn).
let PGATE_ON=true, RANKS_ON=true;   // the bots' "off":["pgate"] and "off":["ranks"]
const PG_TW_FLOOR=50, RANK_TIER=3, GI_GATES=[.66,.33], PURGE_WAVES=3, LAST_RITE_HEAL=.2;
const PURGE_TBL=[['templar*','flag','striker','exor','mender'],['templar','exor','pyre','hound','dog','relic'],['boss','templar','pyre','relic','flag','mender']];
// ----- the phase gate
function pgOn(e){ const r=S.run; if(!PGATE_ON||!r||!e||!e.boss||!e.abil||e.hunger) return false;
  if(r.siege) return (r.tier|0)>=RANK_TIER; if(r.rift) return !!e.guard; if(r.tw) return (r.tw|0)>=PG_TW_FLOOR; return runHeat()>=2; }
const pgLine=(e,p)=>Math.max(1,Math.floor(e.maxHp*p));
function fgHold(e,d){   // hurtFoe, before the blow lands: the phase gate, the Last Rite's gate and a relic banner
  if(!(d>0)||!S.run) return d;
  if(pgOn(e)){
    const p=e.pgAt||phaseAt(), L=pgLine(e,p);
    if(e.pgate) return Math.max(0,Math.min(d,e.hp-(e.pgL||L)));
    if(!e.phase2&&e.hp>L&&e.hp-d<L&&!hibernates(e)){ e.pgate=1; e.pgL=L; tally('pgate'); log(e.name+' holds at the edge of its second phase. It will show its twist before it falls further.','bad'); return e.hp-L; }
    if(e.gi&&e.phase2&&!e.lr){ const L2=pgLine(e,GI_GATES[1]); if(e.hp>L2&&e.hp-d<L2){ e.pgate=1; e.pgL=L2; e.lr=1; tally('pgate'); lastRite(e); return e.hp-L2; } }
  }
  if(RANKS_ON&&e.rk&&!e.bnU&&d>=e.hp&&e.hp>1&&S.run.enemies.some(o=>o!==e&&o.hp>0&&o.base==='Relic Bearer'&&o.rk===e.rk)){ e.bnU=1; tally('bannerSave'); log('The Relic Bearer\'s banner holds '+e.name+' up at 1 HP.','bad'); return e.hp-1; }
  return d;
}
function pgLift(e){ if(e&&e.pgate){ delete e.pgate; delete e.pgL; } }   // the foes' turn: a boss that acts lets its line go
function lastRite(e){   // the Grand Inquisitor's second gate: the current rank mends
  let n=0; for(const f of liveFoes()){ const h=Math.min(f.maxHp-f.hp,Math.round(f.maxHp*LAST_RITE_HEAL)); if(h>0&&f!==e){ f.hp+=h; n++; } }
  log(e.name+' speaks the Last Rite: '+n+' of the living mend, and it will not fall further this turn.','bad'); moment('The Last Rite','bad'); sfx('phase');
}
// ----- ranks: siege waves from tier 3, the Purge, a Brutal gate boss's court
const RANK_FRONT=e=>e.boss||e.role==='vanguard'||e.base==='Templar Shieldwall';
function rankSplit(r,list){   // spawnSiege: the front rank now, the rest at the start of turn 2
  delete r.rank2; if(!RANKS_ON||!r.siege||(r.tier|0)<RANK_TIER||list.length<2) return list;
  let a=list.filter(RANK_FRONT), b=list.filter(e=>!RANK_FRONT(e));
  if((r.tier|0)===4) b.sort((x,y)=>(/Hound/.test(y.base)?1:0)-(/Hound/.test(x.base)?1:0));   // the Hound Master's hounds lead the second rank
  if(!b.length) b=[a.splice(a.findIndex(e=>!e.boss)>=0?a.findIndex(e=>!e.boss):a.length-1,1)[0]]; if(!a.length) a=[b.shift()];
  a.forEach(e=>{ e.rk=1; }); b.forEach(e=>{ e.rk=2; }); r.rank2=b; return a;
}
function rankIn(r){   // the second rank (or a boss's court) arrives; true when it did
  if(r.rank2&&r.rank2.length){ const L=r.rank2; delete r.rank2; r.enemies.push(...L); tally('rank2'); log('The second rank comes over the wall: '+L.map(e=>e.name).join(', ')+'.','bad'); fxe('boss',L[0]); return true; }
  if(r.addT){ delete r.addT; const b=liveFoes().find(e=>e.boss); if(b){ const a=summonAdd(b); if(a){ tally('court'); log(b.name+'\'s court answers: '+a.name+' joins the fight.','bad'); return true; } } }
  return false;
}
function rankTurn(r){ if(r.turn>=2&&(r.rank2||r.addT)) rankIn(r); }   // after r.turn++
const rankHeld=r=>!!(r&&r.rank2&&r.rank2.length&&rankIn(r));   // roomWon: a wave isn't over while its second rank waits
function courtSetup(r,boss){   // spawnRoom: a Brutal or Nightmare gate boss gets its court on turn 2
  delete r.addT; if(RANKS_ON&&boss&&!r.tw&&!r.rift&&!r.siege&&!r.trial&&!r.sv&&runHeat()>=2) r.addT=1;
}
function purgeSetup(r){ if(RANKS_ON&&r.purge) r.rooms=PURGE_WAVES; }   // siegeBegin2
const purgeWave=(r,W)=>RANKS_ON&&r.purge?PURGE_TBL:W;   // siegeWaveList
function purgeBoss(e){ if(RANKS_ON&&S.run&&S.run.purge&&e&&e.base==='The Grand Inquisitor'){ e.gi=1; e.pgAt=GI_GATES[0]; } }   // siegeWaveList
function fgWaveDone(r){ if(!r) return; if(r.siege){ tally('sgWaves'); tally('sgWaveT',r.turn|0); } else if(roomBoss(r,r.room)&&runHeat()>=2&&!r.tw&&!r.rift) { tally('bbRooms'); tally('bbT',r.turn|0); } }   // roomWon: turns a wave or a hard boss room took
const fgRankTag=r=>r&&r.rank2&&r.rank2.length?' &middot; <span class="bad">Rank 2 arrives next turn ('+r.rank2.length+')</span>':r&&r.addT?' &middot; <span class="bad">Its court arrives next turn</span>':'';   // the battle's Foes header
// ----- the crypt: initiative
const crInit=(R,posts,party)=>R.t==='vault'||R.t==='stair'||(RANKS_ON&&posts.reduce((a,u)=>a+(u.lvl|0),0)>party.filter(u=>u.hp>0).reduce((a,u)=>a+(u.lvl|0),0));
// ----- the Pit: a bout turn by turn (S.pit.step = {u: fighters, o: the orders so far, b: the bet})
const pitStepSt=()=>{ const P=pitSt(); return P.step&&Array.isArray(P.step.u)&&Array.isArray(P.step.o)?P.step:null; };
function pitStepStart(uids,bet){ if(pitStepSt()||pitWhy(uids)) return false; pitSt().step={u:uids.slice(),o:[],b:Math.max(0,Math.min(pitBetMax(),Math.floor(+bet||0)))}; return true; }
function pitStepView(){   // the bout so far, replayed from the orders (the same dice as the bout at once)
  const st=pitStepSt(); if(!st) return null; const o=pitOpp(); if(!o) return null; const mine=pitMine(st.u), foes=o.k==='nem'?spkPitNemFoes(o):pitChamp(o.i);
  return pitSim(mine,foes,st.o.length?st.o:'none',dayHash(S.day,S.ngp|0,o.i,0x917),st.o.length);
}
function pitStep(order){   // one turn with this order; the bout settles through pitFight when it ends
  const st=pitStepSt(); if(!st||!PIT_TAC[order]) return null; st.o.push(order); const v=pitStepView();
  if(v&&(v.done||st.o.length>=PIT_TURNS)){ const o=st.o.slice(), u=st.u, b=st.b; delete pitSt().step; return pitFight(u,o,b); }
  return v;
}
function pitStepAll(){ const st=pitStepSt(); if(!st) return null; const o=st.o.slice(), u=st.u, b=st.b; delete pitSt().step; return pitFight(u,o.length?o:'none',b); }   // resolve at once: the last order holds to the end
function pitStepFix(p,o){ const s=p.step; if(s&&Array.isArray(s.u)&&Array.isArray(s.o)&&s.o.every(k=>PIT_TAC[k])) o.step={u:s.u.filter(x=>Number.isInteger(x)),o:s.o.slice(0,PIT_TURNS),b:Math.max(0,s.b|0)}; }   // pitFix
function pitStepHTML(){   // the Pit card while a bout is fought turn by turn
  const v=pitStepView(), st=pitStepSt(); if(!v||!st) return ''; const n=st.o.length, bar=u=>'<div class="tt-row"><div><h4>'+u.n+'</h4><div class="u-sub">'+(u.hp>0?Math.round(u.hp)+' / '+u.maxHp+' HP':'Down')+'</div></div></div>';
  const last=v.log.filter(x=>x[0]===n);
  return '<p class="group-h">Turn by turn &middot; turn '+(n+1)+'</p><div class="items">'+v.mine.map(bar).join('')+'</div><p class="group-h">Against</p><div class="items">'+v.foes.map(bar).join('')+'</div>'
    +(last.length?'<div class="pit-log">'+last.map(x=>'<div class="u-sub">'+x[1]+' '+(x[2]==='falls'?'falls':x[2]+' '+x[3]+' for '+x[4])+'</div>').join('')+'</div>':'')
    +'<p class="q-note">This turn\'s order:</p><div class="chips">'+Object.keys(PIT_TAC).map(k=>'<button class="btn small" data-a="pitturn" data-k="'+k+'" title="'+PIT_TAC[k].d+'">'+PIT_TAC[k].name+'</button>').join('')+'</div>'
    +'<div class="btns"><button class="btn small" data-a="pitall">Resolve at once</button></div>';
}
// ----- the Codex
function fgCxHTML(){
  return '<p class="group-h">Fights one action can\'t skip</p>'+cxList([
    cxRow('The phase gate','<span>A boss with its second phase still to come holds at the line against one action: the rest of the blow is lost, and it falls further only after it has acted once.</span> <span>Siege bosses from tier '+RANK_TIER+', gate bosses at Brutal and Nightmare, Tower wardens from floor '+PG_TW_FLOOR+' and Rift guardians.</span>'),
    cxRow('Two ranks','<span>From siege tier '+RANK_TIER+', a wave comes in two ranks: the vanguards, Shieldwalls and the boss at once, the rest at the start of turn 2.</span> <span>A Relic Bearer\'s banner keeps its rank from the first lethal blow, once each, while it stands.</span>'),
    cxRow('The Purge','<span>'+PURGE_WAVES+' waves of two ranks.</span> <span>The Grand Inquisitor holds at 66% and at 33%: Absolution, then the Last Rite.</span>'),
    cxRow('A Brutal court','At Brutal and Nightmare, a gate boss is joined by one of its court on turn 2.'),
    cxRow('The crypt\'s initiative','In a vault, on the stairs, or where your posts outrank the band, your posts strike first.'),
    cxRow('Turn by turn in the Pit','<span>A bout can be fought one turn at a time, with a new order each turn.</span> <span>Resolve at once keeps the last order to the end.</span>')]);
}
