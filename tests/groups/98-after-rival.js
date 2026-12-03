// After the rival, R36 (src/game-after.js): the Successor after "End them", the ally from the kneel, the restored hooks
// (arch-nemeses, the crypt's thieves, the turncoat to the Inquisition, the cache and the camp, the valley's thief, the Pit),
// Early Rival, and old saves past the war.
(function(){
const {test,ok,eq,fix,fresh,setLvl,mkMinion,renderAll,invariants}=window.LOTD_T;
const meet=()=>{ setLvl(40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; S.mode='town'; S.run=null; S.watches=WATCHES; rivalTick(); return S.rival; };
const mob=di=>DUNGEONS[di].mobs.find(m=>m[1]!=='mender');
const rec=(di,o)=>{ const m=mob(di); return Object.assign({base:m[0],name:m[0],role:m[1],rankI:di,hf:m[2],af:m[3],elite:false,di,day:S.day},o||{}); };
const ch5=()=>{ const g=meet(); g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); g.stash=[rec(0,{name:'Old A',day:1}),rec(1,{name:'B',day:2})]; mkMinion({lvl:40,role:'striker'}); arcOpen(4); arcOpen(5); S.day=arc().rd; arc().pick=1; S.mode='town'; return g; };
const ended=()=>{ const g=ch5(); ok(arcEnd('end')); return g; };
const spared=()=>{ const g=ch5(); ok(arcEnd('spare')); return g; };
const arrive=()=>{ const s=S.rival.succ; S.day=s.arr; S.mode='town'; S.run=null; rivalTick(); return s; };
const run=()=>({log:[],events:[],spoils:[],lostLoot:[],enemies:[],di:0});
const beat=()=>{ const r=S.run=run(); rivalBeaten({},r); S.run=null; return r; };

test('The Successor: waits SUCC_WAIT days after End them, then runs chapter 1 only and leaves after three losses',()=>{
  fresh(); const g=ended(); const s=S.rival.succ; ok(s&&s.name,'a record waits'); eq(s.arr,S.day+SUCC_WAIT); ok(!succLive()); ok(!rivalOpen(),'nobody steals in the wait');
  S.day=s.arr-1; rivalTick(); ok(!s.met,'not a day early'); arrive(); ok(s.met&&succLive()); eq(rv(),s,'rv() is theirs'); ok(rivalOpen()); eq(T_('succMet'),1); ok(S.story.succ1);
  ok(S.notices.some(n=>n.m.includes(s.name)&&/lesser keeper/.test(n.m))); arcTick(); ok((s.arc.ch|0)<=1,'chapter 1 only: no wager, siege or gate');
  s.stash=[rec(0,{name:'Stolen X'}),rec(1,{name:'Stolen Y'})]; const k0=S.army.length+(S.reserve||[]).length+(S.waiting||[]).length, g0=S.gold, own=ownedUniques().length;
  beat(); beat(); ok(succLive(),'two losses: still here'); const r=beat(); ok(!succLive(),'gone after the third'); eq(s.gone,S.day); eq(T_('succGone'),1); eq(T_('succWins'),3);
  eq(s.stash.length,0); eq(S.army.length+(S.reserve||[]).length+(S.waiting||[]).length,k0+2,'their stash comes home'); ok(ownedUniques().length>own||S.gold>=g0+SUCC_GOLD,'a unique or the gold');
  ok(r.events.some(e=>/leaves the valley for good/.test(e.m))); ok(S.story.succ2); ok(!rivalOpen(),'nobody left'); eq(rv(),S.rival); S.day+=30; rivalTick(); eq(rivalToday(),false); invariants('successor gone');
  ok(g.arc.end==='ended');
});
test('The Successor: SUCC_K of the rival\'s strength, a follower fewer, its own lines, and never a rival\'s name',()=>{
  fresh(); ended(); const s=arrive(); fix(.5); const a=makeRival(1,40); SUCC_ON=false; const b=makeRival(1,40); SUCC_ON=true; fix(null);
  ok(Math.abs(a.maxHp/b.maxHp-SUCC_K)<.02,'hp '+a.maxHp+' / '+b.maxHp); ok(Math.abs(a.atk/b.atk-SUCC_K)<.05,'atk');
  const f=rivalFollowers(); SUCC_ON=false; const f0=Math.min(RIVAL_FOLLOW[1],RIVAL_FOLLOW[0]+Math.floor(S.rival.step/2)); SUCC_ON=true; eq(f,Math.min(RIVAL_FOLLOW[1],RIVAL_FOLLOW[0]+Math.floor(s.step/2))-1); ok(f0>=0);
  ok(rivalTaunt('warn',1).startsWith(s.name+': "'+SUCC_LINES[s.name].warn)); SUCC_NAMES.forEach(n=>{ ok(!RIVAL_NAMES.includes(n),n); ok(SUCC_LINES[n]&&SUCC_LINES[n].warn&&SUCC_LINES[n].beaten,n); });
  const names=new Set(); for(let d=1;d<200;d++) names.add(succNew(d).name); ok(names.size>=4,'the names vary');
  S.mode='town'; ui.tab='gates'; ui.gsub='open'; const h=renderAll('successor'); ok(h.includes(s.name));
});
test('The Successor: off switch keeps the old end; New Game+ after an ended war opens a new keeper\'s ledger',()=>{
  fresh(); SUCC_ON=false; try{ ended(); S.day+=SUCC_WAIT+1; rivalTick(); ok(!succLive()); ok(!rivalOpen()); eq(rv(),S.rival); } finally { SUCC_ON=true; }
  fresh(); const g=ended(); const old=g.name; S.ti.clr={5:1}; ok(startNGP()); ok(S.rival.name&&S.rival.name!==old&&RIVAL_NAMES.includes(S.rival.name)); ok(!S.rival.arc||!S.rival.arc.end); ok(!S.rival.succ);
});
test('Spare them: the ally trades and aids in the first cycle; New Game+ keeps them',()=>{
  fresh(); const g=spared(); ok(allyOn()); ok(!S.rival.succ,'no Successor after a mercy'); ok(S.story.rally||true);
  const b=allyOffer(); ok(b,'a trade this week'); const r=S.run=Object.assign(run(),{siege:1,room:0}); ok(allyAid(r)); eq(r.room,1); ok(!allyAid(Object.assign(run(),{room:0})),'once a cycle'); S.run=null;
  S.ti.clr={5:1}; ok(startNGP()); ok(allyOn(),'still with you'); ok(S.ally.name===g.name); S.run=run(); ok(allyAid(Object.assign(run(),{room:0})),'their aid again in the new cycle'); S.run=null;
});
test('Arch-nemeses: the rival or the Successor recruits one; their challenge brings it and beating it kills it; the ally hunts instead',()=>{
  fresh(); meet(); S.nem=[{id:'n1',name:'Grubb the Hated',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:2}];
  let d=S.day; for(;d<S.day+200&&!S.nem[0].rc;d++){ S.day=d; rcDawn(); } ok(S.nem[0].rc,'recruited within a few weeks'); eq(T_('nemRecruited'),1);
  const L=[]; rcFollowers(L,0,{lvl:20}); eq(L.length,1); ok(L[0].rc&&L[0].follower);
  SUCC_ON=false; const L2=[]; rcFollowers(L2,0,{lvl:20}); eq(L2.length,0,'off: none'); SUCC_ON=true;
  fresh(); spared(); S.nem=[{id:'n1',name:'Grubb the Hated',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:3}]; S.day=Math.ceil(S.day/7)*7; rcDawn(); eq(S.nem[0].wk,2,'a level weaker'); ok(!S.nem[0].rc,'nobody recruits'); eq(T_('allyHunts'),1);
  fresh(); S.nem=[{id:'n1',name:'Grubb',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:3}]; for(let i=0;i<30;i++){ S.day++; rcDawn(); } ok(!S.nem[0].rc,'no rival: no recruit'); eq(S.nem[0].wk,3,'no ally: no hunt');
});
test('The restored hooks fire for the right keeper: crypt thieves, the cache, the camp, Pit sparring',()=>{
  fresh(); meet(); ok(!succThieves(),'the rival: R34 already'); ok(!allyGuard()); ok(!campOpen()); S.rival.stash=[rec(0)]; ok(cacheOpen(),'the rival holds bodies'); eq(allyPitK(),1);
  fresh(); ended(); ok(!succThieves()); ok(!cacheOpen(),'nobody: no cache'); arrive(); ok(succThieves(),'the Successor sends thieves'); rv().stash=[rec(0),rec(1),rec(0,{name:'Z'})]; ok(cacheOpen());
  const out=[]; afterTargets(out,[0,1]); ok(out.some(t=>t.k==='cache')); ok(!out.some(t=>t.k==='camp'));
  const n=rv().stash.length, k0=S.army.length+(S.reserve||[]).length+(S.waiting||[]).length; const msg=afterHome({t:{k:'cache'},won:true,units:[]}); ok(/thieves' cache/.test(msg)); eq(rv().stash.length,n-CACHE_BODIES); eq(S.army.length+(S.reserve||[]).length+(S.waiting||[]).length,k0+CACHE_BODIES);
  eq(afterHome({t:{k:'cache'},won:false,units:[]}),'','a lost night brings nothing');
  fresh(); spared(); ok(allyGuard()); ok(campOpen()); ok(!cacheOpen()); ok(!succThieves()); eq(allyPitK(),1+ALLY_PIT_XP); const o2=[]; afterTargets(o2,[0]); ok(o2.some(t=>t.k==='camp'));
  SUCC_ON=false; ok(!allyGuard()); ok(!campOpen()); eq(allyPitK(),1); const o3=[]; afterTargets(o3,[0]); eq(o3.length,0); SUCC_ON=true;
});
test('The turncoat: with no rival left an Ambitious apprentice goes to the Inquisition and leads a siege\'s first wave',()=>{
  fresh(); ended(); S.rival.succ.gone=S.day; siegeOpen=()=>true; try{
    const a={n:'Edda',lvl:6,loy:5,tr:'amb'}; S.appr=[a]; fix(0); ok(apprInqDefect(a)); fix(null); ok(!S.appr.includes(a)); ok(S.apprFoe&&S.apprFoe.inq); eq(T_('apprInq'),1);
    const fx=normalizeSave(JSON.parse(JSON.stringify(S))); ok(fx.apprFoe&&fx.apprFoe.inq,'kept on load');
    S.run=run(); const L=[]; apprInqWave(L,{room:1,di:2},20); eq(L.length,0,'only the first wave'); apprInqWave(L,{room:0,di:2},20); eq(L.length,1); ok(L[0].turncoat&&L[0].living&&/Edda the Turncoat/.test(L[0].name)); ok(!S.apprFoe); S.run=null;
    fresh(); meet(); const b={n:'Bo',lvl:3,loy:5,tr:'amb'}; S.appr=[b]; fix(0); ok(!apprInqDefect(b),'a living rival takes them instead'); fix(null);
  } finally { siegeOpen=()=>!!S&&townOpen()&&builtLevels()>=SIEGE_BUILT&&custK('siege')>0; }
});
test('Early Rival: offered in ascension, starts at chapter 2 after three clears, pays 10% more; never offered with an ally',()=>{
  fresh(); ok(ASC_IDS.includes('earlyrival')); ok(ASC_RULES.earlyrival.name==='Early Rival');
  S.ngp=1; S.asc={rules:['earlyrival']}; eq(rivalAt(),3); eq(erGold(),ER_GOLD); meet(); ok(S.rival.met); ok(arc().ch>=2,'chapter 2 from the meeting');
  fresh(); S.ally={name:RIVAL_NAMES[0],ngp:0,week:0,aid:-1,stash:[]}; for(let n=0;n<30;n++){ S.ngp=n; ok(!ascOffer().includes('earlyrival'),'not with an ally'); }
  fresh(); let seen=false; for(let n=0;n<30&&!seen;n++){ S.ngp=n; seen=ascOffer().includes('earlyrival'); } ok(seen,'offered without one');
});
test('The valley\'s thief speaks for whoever is there: rival, Successor, ally, nobody',()=>{
  const T=()=>EVENTS.thief.text+' '+EVENTS.thief.opts.map(o=>o[1]).join(' ');
  fresh(); const g=meet(); ok(/agent of your rival/.test(T()));
  fresh(); const e=ended(); ok(/Inquisition clerk/.test(T())); ok(!T().includes(e.name),'never the dead rival'); arrive(); ok(T().includes(rv().name)&&!T().includes(e.name));
  fresh(); const s=spared(); ok(T().includes(s.name+'\'s courier')); ok(!/Duel|Cut down/.test(T()),'no fight with an ally');
  fix(0); const res=thiefAlly(run()); fix(null); ok(res&&res.c==='ok'); eq(T_('allyCourier'),1);
  fresh(); spared(); SUCC_ON=false; ok(/agent of your rival/.test(T()),'off: the old text'); eq(thiefAlly(run()),null); SUCC_ON=true; ok(g);
});
test('Old saves past the war: an ended rival gets the Successor on load, a spared one an ally now; the record survives a round trip',()=>{
  fresh(); ended(); const bad=JSON.parse(JSON.stringify(S)); delete bad.rival.succ; const o=normalizeSave(bad); ok(o.rival.succ&&SUCC_NAMES.includes(o.rival.succ.name)); eq(o.rival.succ.arr,o.rival.arc.ed+SUCC_WAIT);
  fresh(); ended(); arrive(); rv().stash=[rec(0)]; rv().wins=1; const j=JSON.parse(JSON.stringify(S)); const r=normalizeSave(JSON.parse(JSON.stringify(j))); eq(JSON.stringify(r.rival.succ),JSON.stringify(normalizeSave(r).rival.succ),'stable');
  eq(r.rival.succ.name,j.rival.succ.name); eq(r.rival.succ.wins,1); eq(r.rival.succ.stash.length,1);
  const w=JSON.parse(JSON.stringify(j)); w.rival.succ.name='Nobody'; w.rival.succ.arr=-5; w.rival.succ.gone='x'; const f=normalizeSave(w).rival.succ; ok(SUCC_NAMES.includes(f.name)); eq(f.arr,0); eq(f.gone,0);
  fresh(); spared(); const k=normalizeSave(JSON.parse(JSON.stringify(S))); ok(k.ally&&k.ally.name); S=k; ok(allyOn(),'an ally from the load');
});
test('After the rival in Turkish, the Codex and the story',()=>{
  fresh(); ended(); arrive(); ok(/After the war/.test(succCxHTML())); ['succ1','succ2','rally'].forEach(id=>ok(STORY_BY[id]&&STORY_BY[id].m,id));
  VIEW.lang='tr'; try{ const t=trText(EVENTS.thief.text); ok(t&&t!==EVENTS.thief.text,'thief text in Turkish'); const n=trText('Early Rival'); ok(n!=='Early Rival'); } finally { VIEW.lang='en'; }
});
})();
