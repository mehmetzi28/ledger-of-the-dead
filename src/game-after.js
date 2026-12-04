// ===== R36: after the rival, the hooks a finished war left behind =====
// End them: the Successor (S.rival.succ, the rival's own record under a flag) arrives SUCC_WAIT days later and runs chapter 1
// only (thefts and challenges, at SUCC_K of the rival's strength, a follower fewer) until beaten SUCC_BEAT times, then leaves
// with their stash coming home and a rival unique or gold. rv() returns their record while they are here, so every theft and
// challenge is the rival's code. Spare them: the ally works from the day they kneel. With a living rival or the Successor an
// arch-nemesis may join them; the ally hunts nemeses instead. Expeditions gain the thieves' cache and the ally's camp; Early
// Rival returns to ascension; with no rival left an Ambitious apprentice defects to the Inquisition and leads a siege's first
// wave; the ally's thieves guard the crypt; the Ledger thief of the valley speaks for whoever is there; the ally spars in the Pit.
let SUCC_ON=true;   // the bots' off-switch ("off":["succ"]): no Successor, the ally only in New Game+, the hooks as before
const SUCC_NAMES=['Wren Coldbrook','Oswin Pale','Hesper Lyle','Tobiah Grieve','Maud Ferrow','Ansel Vane'], SUCC_WAIT=10, SUCC_K=.6, SUCC_BEAT=3, SUCC_GOLD=5000,
  RC_CH=7, CACHE_BODIES=2, ALLY_PIT_XP=.25, ER_GOLD=1.1;
const SUCC_LINES={
  'Wren Coldbrook':{warn:'I found the pages in the ashes. Some of them have your name.',beaten:'Fine. I will read slower next time.'},
  'Oswin Pale':{warn:'Someone has to keep the margins full. Tomorrow, then.',beaten:'You fight like the one who burned my master\'s book.'},
  'Hesper Lyle':{warn:'I am not them. I am worse at this. I am trying anyway.',beaten:'Every loss is a lesson. I keep a ledger of those too.'},
  'Tobiah Grieve':{warn:'The dead you took were promised to us. I have come to collect.',beaten:'Not yet, then. Not yet.'},
  'Maud Ferrow':{warn:'A book does not die with its keeper. Come and see.',beaten:'You have a hard hand, scribe. I will remember it.'},
  'Ansel Vane':{warn:'I bound what was left. It still remembers how to steal.',beaten:'Your valley. For now. Only for now.'}
};
const succRec=()=>S&&S.rival&&S.rival.succ&&typeof S.rival.succ==='object'?S.rival.succ:null;
const succLive=()=>SUCC_ON&&!!succRec()&&!!succRec().met&&!succRec().gone;   // here, and stealing
const rivalDead=()=>!!(S&&S.rival&&S.rival.arc&&S.rival.arc.end);
function succNew(ed){ return Object.assign(rivalDef(),{name:SUCC_NAMES[dayHash(ed|0,S&&S.ngp||0,0x5cc)%SUCC_NAMES.length],arr:(ed|0)+SUCC_WAIT,gone:0}); }   // arcEnd('end'): the record waits for its day
function succTick(){   // rivalTick, first: the Successor arrives
  const s=succRec(); if(!SUCC_ON||!s||s.met||s.gone||!S.player||S.day<s.arr) return false;
  s.met=S.day; tally('succMet'); notify('Someone has picked up the torn pages. '+s.name+', a lesser keeper, has bound what was left of the rival\'s book. They will steal from your gates and wait for you in one, until you beat them '+SUCC_BEAT+' times.','bad');
  unlockStory('succ1'); return true;
}
const succTaunt=k=>{ const s=succRec(), L=s&&SUCC_LINES[s.name]; return L&&L[k]?s.name+': "'+L[k]+'"':null; };   // rivalTaunt: the Successor's own warning and defeat
function succLeave(r){   // rivalBeaten: the third loss, and they leave the valley for good
  const s=succRec(); if(!s||s.gone||s.wins<SUCC_BEAT) return false; s.gone=S.day; tally('succGone');
  const back=s.stash.map(b=>bodyMinion(b).m.nick); s.stash=[]; s.next=0; s.gi=-1;
  const own=ownedUniques(), id=RIVAL_UQ.find(x=>!own.includes(x)); let got; if(id&&addItem(id,null)) got=ITEM[id].name; else { S.gold+=SUCC_GOLD; got=SUCC_GOLD+' gold'; }
  const m=s.name+' leaves the valley for good. A note on the ruined stall: "Your valley. Keep it." You take '+got+(back.length?', and '+back.length+' stolen bod'+(back.length>1?'ies come':'y comes')+' home Reclaimed':'')+'.';
  if(r&&r.events) r.events.push({m,c:'ok'}); else notify(m,'ok'); unlockStory('succ2',r&&r.events?r:null); return true;
}
const succK=()=>succLive()?SUCC_K:1;   // makeRival
// ----- New Game+ after an ended rival: a new keeper takes the empty name
function rivalNext(o){ const i=RIVAL_NAMES.indexOf(o.name), ally=S&&S.ally?S.ally.name:''; for(let j=1;j<=RIVAL_NAMES.length;j++){ const n=RIVAL_NAMES[(i+j+RIVAL_NAMES.length)%RIVAL_NAMES.length]; if(n!==o.name&&n!==ally) return n; } return ''; }
const rivalNgpSucc=o=>SUCC_ON&&!!o&&!!o.arc&&o.arc.end==='ended'?Object.assign(rivalDef(),{name:rivalNext(o),wins:o.wins|0,losses:o.losses|0,thefts:o.thefts|0}):null;   // rivalNgp
// ----- the ally from the kneel
const allyNow=()=>SUCC_ON;   // allyOn: the spared rival works in the same cycle
// ----- arch-nemeses: recruited by the rival or the Successor, hunted by the ally
function rcDawn(){   // nemDawn
  if(!SUCC_ON||!S||!Array.isArray(S.nem)||!S.nem.length) return;
  if(rivalOpen()&&rv().name&&rv().met){ const n=S.nem.find(x=>x.arch&&!x.rc&&dayHash(S.day,x.id,0x2c1)%RC_CH===0); if(n){ n.rc=1; tally('nemRecruited'); dawnSys('valley'); notify(n.name+' has gone over to '+rv().name+'. It will stand among their dead at the next challenge.','bad'); } return; }
  if(allyOn()&&S.day%7===0){ const L=S.nem.filter(x=>(x.wk|0)>0); L.forEach(x=>{ x.wk--; }); if(L.length){ tally('allyHunts'); notify(S.ally.name+'\'s dead hunt your nemeses: '+L.map(x=>x.name).join(', ')+' '+(L.length>1?'are':'is')+' a level weaker.','ok'); } }
}
function rcFollowers(list,di,riv){ if(!SUCC_ON||!Array.isArray(S.nem)) return; for(const n of S.nem.filter(x=>x.rc)){ const e=nemFoe(n,di,Math.max(1,riv.lvl-2)); e.follower=true; e.rc=1; list.push(e); } }   // rivalFollowersAdd
function rcBeaten(r){ if(!SUCC_ON||!r) return; for(const e of r.enemies.filter(x=>x.rc&&x.nem&&x.hp>0)){ e.hp=0; e.dead=true; nemSlain(e,r); } }   // rivalBeaten: their recruit falls with them
// ----- the crypt
const succThieves=()=>succLive();   // crBandsOpen: the Successor sends the rival's thieves
const allyGuard=()=>SUCC_ON&&allyOn();   // crParty: the ally's thieves guard instead (one robber fewer)
// ----- apprentices with no rival left: the Inquisition
function apprInqDefect(a){   // apprDefect, when no rival is open
  if(!SUCC_ON||rivalOpen()||!rivalDead()||!siegeOpen()) return false; if(Math.random()>=APPR_DEFECT) return false;
  S.appr=apprL().filter(x=>x!==a); S.apprFoe={n:a.n,lvl:Math.max(1,a.lvl|0),di:-1,k:[],inq:1}; tally('apprDefected'); tally('apprInq'); notify(a.n+' has gone over to the Inquisition. They will lead the living at your walls in the next siege.','bad'); return true;
}
function apprInqWave(list,r,lvl){   // siegeWaveList, the first wave: the turncoat leads the living
  const F=S.apprFoe; if(!F||!F.inq||!r||r.room!==0) return; const t=SIEGE_FOES.reaper||Object.values(SIEGE_FOES)[0], s=mobStats(r.di,Math.max(lvl,F.lvl),t[1],t[2],false,true);
  list.unshift({id:'e'+(++S.uid),name:F.n+' the Turncoat',base:t[0],role:'reaper',rankI:r.di,lvl:Math.max(lvl,F.lvl),hf:t[1],af:t[2],boss:false,elite:true,maxHp:Math.round(s.hp*SIEGE_HP*APPR_TURN_HP),hp:0,atk:Math.max(1,Math.round(s.atk*SIEGE_ATK*APPR_TURN_ATK)),dead:false,living:true,turncoat:1});
  delete S.apprFoe; tally('turncoatMet'); log(F.n+' marches at the head of the living, in the Inquisition\'s grey. "You taught me well enough."','bad');
}
// ----- expeditions: the thieves' cache and the ally's camp
const cacheOpen=()=>SUCC_ON&&rivalOpen()&&!!rv().met&&(rv().stash||[]).length>0;
const campOpen=()=>SUCC_ON&&allyOn();
function afterTargets(out,G){ const di=G.length?G[G.length-1]:0; if(cacheOpen()) out.push({k:'cache',di}); if(campOpen()) out.push({k:'camp',di}); }   // expTargets
function afterHome(x){   // expHome: what the two targets bring
  const t=x.t; if(!t||!x.won) return '';
  if(t.k==='cache'){ const g=rv(), n=Math.min(CACHE_BODIES,(g.stash||[]).length); if(!n) return ''; const back=g.stash.splice(-n,n).map(b=>bodyMinion(b).m.nick); tally('cacheBodies',back.length); return ' From the thieves\' cache: '+back.join(' and ')+' come'+(back.length===1?'s':'')+' home Reclaimed.'; }
  if(t.k==='camp'&&S.ally&&S.ally.stash.length){ const m=x.units.slice(1).filter(u=>gateMob(u.kind||u.name)&&!u.boss&&!u.cons).sort((a,b)=>a.lvl-b.lvl)[0]; if(!m) return '';
    const b=S.ally.stash.shift(); x.units=x.units.filter(u=>u!==m); const mb=minionBody(m); rv().stash=rv().stash.filter(y=>y!==mb); delete mb.mine; S.ally.stash.push(mb); S.ally=allyFix(S.ally); const p=bodyMinion(b); tally('campTrades');
    return ' At '+S.ally.name+'\'s camp, '+m.nick+' stays with them and '+p.m.nick+', once '+withArticle(b.base)+', comes home with you.'; }
  return '';
}
// ----- the valley's Ledger thief speaks for whoever is there
function thiefText(){
  if(SUCC_ON&&allyOn()) return S.ally.name+'\'s courier waits beside a body, with a parcel and a page torn from your own Ledger.';
  if(succLive()) return 'A masked agent of '+rv().name+' crouches over a body with a knife and a stolen page.';
  if(SUCC_ON&&rivalDead()) return 'An Inquisition clerk crouches over a body with a knife and a page torn from a dead keeper\'s ledger.';
  return 'A masked agent of your rival crouches over a body with a knife and a stolen page.';
}
const thiefOpts=()=>SUCC_ON&&allyOn()?[['duel','Take the parcel (a trophy of your top gate, or the page)'],['pass','Leave it']]:SUCC_ON&&rivalDead()&&!succLive()?[['duel','Cut down the clerk (lose 20% HP: the page or its price)'],['pass','Let them go']]:[['duel','Duel the agent (lose 20% HP: the page or its price)'],['pass','Let them go']];
function thiefAlly(r){   // the courier's parcel: no fight
  if(!(SUCC_ON&&allyOn())) return null; tally('allyCourier'); if(findPage('statue',r)) return {m:S.ally.name+'\'s courier hands you the page. It is yours again.',c:'ok'};
  const k=DUNGEONS[topGate()].mobs.map(m=>m[0]).find(x=>TROPHY[x]); if(k){ S.trophies[k]=(S.trophies[k]||0)+1; return {m:S.ally.name+'\'s courier leaves you a parcel: a trophy of '+k+'.',c:'ok'}; } return {m:'The courier nods and goes.',c:''};
}
Object.defineProperty(EVENTS.thief,'text',{get:thiefText,enumerable:true,configurable:true});
Object.defineProperty(EVENTS.thief,'opts',{get:thiefOpts,enumerable:true,configurable:true});
// ----- the Pit: the ally's champion spars with your fighters
const allyPitK=()=>SUCC_ON&&allyOn()?1+ALLY_PIT_XP:1;   // pitFight
// ----- ascension: Early Rival
ASC_RULES.earlyrival={name:'Early Rival',desc:'The rival comes after three distinct gate clears and starts at chapter 2.',rew:'The rival drops 10% more gold.'};
if(!ASC_IDS.includes('earlyrival')) ASC_IDS.push('earlyrival');
const erOn=()=>typeof ascOn==='function'&&ascOn('earlyrival');
const rivalAt=()=>erOn()?3:RIVAL_AT;   // rivalOpen
const erGold=()=>erOn()?ER_GOLD:1;   // killLoot
// ----- the save
function succFix(o,g){   // rivalFix: the Successor's record, through the rival's own repair
  if(!o||typeof o!=='object'||Array.isArray(o)) return null; const t={rival:Object.assign({},o,{name:RIVAL_NAMES[0]}),pages:g.pages}; delete t.rival.succ; rivalFix(t);
  const out=t.rival; delete out.succ; out.name=SUCC_NAMES.includes(o.name)?o.name:SUCC_NAMES[0]; if(!o.met) out.met=0; out.arc=arcDef();
  out.arr=Math.max(0,Math.floor(+o.arr||0)); out.gone=Math.max(0,Math.floor(+o.gone||0)); return out;
}
// ----- story, codex
STORY.push(
  {act:5,id:'succ1',t:'Someone else picked up the pages',m:'The book you burned had a spine. Someone has bound what was left: the margins are full again, in a smaller hand that presses too hard. The Ledger has seen this hand before, writing under the rival\'s. It did not think it would see it alone.'},
  {act:5,id:'succ2',t:'The last of the thieves',m:'The stall in the market where the rival\'s agents met is empty. On the counter, weighed down with a stone, a note in the smaller hand: "Your valley. Keep it." The Ledger kept the note. It keeps everything.'},
  {act:5,id:'rally',t:'An uneasy guest',m:'They came to the gate at dawn with their dead behind them and their hands empty. They did not ask to come in. They asked what you needed. The Ledger wrote the answer down, in red, under the mercy.'});
['succ1','succ2','rally'].forEach(id=>{ STORY_BY[id]=STORY.find(s=>s.id===id); });
function succCxHTML(){
  return '<p class="group-h">After the war</p>'+cxList([cxRow('End them','Ten days later a lesser keeper picks up the torn pages: the Successor. They steal and challenge as the rival did in its first chapter, at '+Math.round(SUCC_K*100)+'% of its strength and a follower fewer, until you beat them '+SUCC_BEAT+' times. Then they leave for good: their stash comes home Reclaimed, with a rival unique you lack (or '+SUCC_GOLD+' gold). In the next cycle a new rival opens a ledger.'),
    cxRow('Spare them','They stand with you from the day they kneel: a weekly body trade on the Gates page, the first wave of one siege a cycle, a camp your expeditions can visit, their thieves guarding your crypt (one robber fewer), their courier on the valley\'s roads, and sparring that gives your Pit fighters 25% more XP. They hunt your nemeses: each loses a level a week.'),
    cxRow('Arch-nemeses','While a rival or the Successor keeps a ledger, an arch-nemesis may go over to them and stand among their dead at the next challenge. Beat the challenge and it falls with them.'),
    cxRow('With no one left','An Ambitious apprentice who would have gone to the rival goes to the Inquisition instead, and leads the living at your walls in the next siege.')]);
}
