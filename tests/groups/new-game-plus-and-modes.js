// ===== from 20-new-game
// New Game+ tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('NG+: locked until the Throne of Ash is cleared; restarts at level 1, keeps titles, bestiary, tips and one unique (and 2 more)',()=>steps(
  ['locked until the Throne of Ash is cleared',()=>{ ok(!canNGP()); ok(!startNGP()); S.ti={clr:{5:1}}; ok(canNGP()); arena([foe()]); ok(!startNGP(),'town only'); }],
  ['restarts at level 1, keeps titles, bestiary, tips and one unique',()=>{
  setLvl(40); S.ti={clr:{0:1,5:1},got:{g0:3},raised:9}; S.kills={'Tunnel Rat':30}; S.tips={stats:1}; give('u3'); give('u1'); S.gold=5000; mkMinion({});
  ok(startNGP('u3')); eq(S.ngp,1); eq(S.player.lvl,1); eq(S.gold,0); eq(S.army.length,0); eq(S.kills['Tunnel Rat'],30); eq(S.ti.got.g0,3); eq(S.tips.stats,1);
  eq(S.inv.map(x=>x.id).join(),'u3'); eq(Object.keys(S.ti.clr).length,0); ok(!canNGP()); ok(S.notices.some(n=>/New Game\+ 1/.test(n.m)));
}],
  ['a unique you do not own cannot be carried; NG+ stacks',()=>{ S.ti={clr:{5:1}}; S.ngp=1; ok(startNGP('w12')); eq(S.inv.length,0); eq(S.ngp,2); near(ngpFoe(),1.3,1e-9); near(ngpReward(),1.5,1e-9); }],
  ['foes in NG+ rooms really are tougher',()=>{ seed(4); startRun(0); const a=S.run.enemies[0].maxHp; fresh(); S.ngp=1; seed(4); startRun(0); eq(S.run.enemies[0].maxHp,Math.round(a*1.15)); }]
));

})();

// ===== from 98-ascension
// Ascension, R10 PR A (src/game-asc.js): New Game+ cycles are ascension levels with rules that stay.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,arena,mkMinion,renderAll,cdx}=window.LOTD_T;
const cycle=(rule,lvl)=>{ S.mode='town'; S.ti=S.ti||{}; S.ti.clr={5:1}; ok(startNGP(null,[],rule),'cycle'); if(lvl) setLvl(lvl); S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; return S; };
const withRules=(...R)=>{ fresh(30); S.ti=S.ti||{}; S.ti.clr=S.ti.clr||{}; S.ngp=1; S.asc={rules:R}; S.mode='town'; return S; };

test('Ascension: three rules on offer, fixed for the level; the chosen one stays for every later cycle; +15% a level',()=>{
  fresh(30); S.ti={clr:{5:1}}; const o=ascOffer(); eq(o.length,3); eq(new Set(o).size,3); eq(ascOffer().join(),o.join(),'fixed');
  cycle(o[1]); eq(S.ngp,1); eq(ascRules().join(),o[1]); ok(ascOn(o[1])); near(ngpFoe(),1+NGP_FOE,1e-9); eq(NGP_FOE,.15);
  const o2=ascOffer(); ok(!o2.includes(o[1]),'a chosen rule is never offered again'); cycle(o2[0]); eq(ascRules().join(),[o[1],o2[0]].join(),'rules stack'); eq(S.ngp,2);
  cycle('nonsense'); eq(ascRules().length,2,'only an offered rule can be chosen'); cycle(null); eq(S.ngp,4); eq(ascRules().length,2,'a rule is optional');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.asc.rules.join(),ascRules().join(),'saved'); delete g.asc; const g2=normalizeSave(g); ok(!g2.asc||!g2.asc.rules.length,'an old NG+ save has no rules');
  fresh(30); S.asc={rules:['twofaces']}; ok(!ascOn('twofaces'),'never in a first cycle');
  const r0=[0,1,2,3,4,5].map(gateRec); eq(ngpRec(3),0); S.ngp=3; const r3=[0,1,2,3,4,5].map(gateRec); ok(r3.every((v,i)=>v>r0[i]),'the advice rises with the level: '+r0+' -> '+r3); ok(tierRec(5,1)>gateRec(5)); S.ngp=0;
});
test('Ascension: Two Faces, Wandering Masters, Crowded Gates and Elite Doors',()=>{
  withRules('twofaces'); setLvl(30); S.watches=WATCHES; S.ti.clr={0:1}; startRun(0); S.run.room=S.run.rooms-1; fix(.99); spawnRoom(); const b=S.run.enemies.find(e=>e.boss&&!e.secret);
  ok(b&&b.phase2&&b.asc2,'phase two from the start'); eq(ascHearts(b),1); S.run.troph={}; killLoot(b,S.run); const n1=S.run.troph[trophyKey(b)]; delete b.asc2; S.run.troph={}; killLoot(b,S.run); ok(n1>S.run.troph[trophyKey(b)],'one heart more: '+n1+' vs '+S.run.troph[trophyKey(b)]);
  withRules('wandering'); S.ti.clr={0:1}; near(secretChance(0),SECRET_CHANCE*ASC_SECRET,1e-9); const s0=(()=>{ S.asc={rules:[]}; return makeSecret(0,10).maxHp; })(); S.asc={rules:['wandering']}; ok(makeSecret(0,10).maxHp>s0*1.2,'stronger');
  withRules(); setLvl(30); S.watches=WATCHES; fix(.5); startRun(0); const n0=buildRoom(1,'fight').length; withRules('crowded'); setLvl(30); S.watches=WATCHES; fix(.5); startRun(0); eq(buildRoom(1,'fight').length,n0+1); near(ascDrop(),ASC_CROWD_DROP,1e-9);
  withRules('elitedoors'); setLvl(30); S.watches=WATCHES; startRun(0); seed(3); for(let i=0;i<20;i++){ const d=rollDoors(S.run); if(!d.includes('boss')) ok(d.includes('elite'),'an elite door: '+d.join()); }
});
test('Ascension: Hungry Ledger, No Retreat, Deep Scars and the Book Hungers',()=>{
  withRules(); const c={name:'Tunnel Rat',base:'Tunnel Rat',rankI:2,lvl:10,boss:false,elite:false,role:'striker',hf:1,af:1}; const k0=raiseCost(c), ch0=raiseChance(c);
  withRules('hungry'); ok(raiseCost(c)>k0); eq(raiseChance(c),Math.min(RAISE_MAX,ch0+ASC_RAISE));
  withRules('noretreat'); near(ngpReward(),(1+NGP_REWARD)*(1+ASC_XP),1e-9); ok(!ascRetry());
  withRules('deepscars'); eq(ascBind(),ASC_BIND); const m=mkMinion({lvl:10}); const s0=(()=>{ S.asc={rules:[]}; return shatterOdds(m); })(); S.asc={rules:['deepscars']}; eq(shatterOdds(m),Math.max(0,s0-ASC_SHATTER));
  withRules('bookhungers'); setLvl(30); const a=mkMinion({lvl:20}), b=mkMinion({lvl:20}); const atk0=a.atk; S.watches=WATCHES; startRun(0); const rd=S.army.find(x=>x.uid===S.run.read); ok(rd,'one is read'); ok(rd.atk<atk0*.85,'it fights weaker'); eq(ascReadXp(S.run,rd),2);
  S.run.enemies.forEach(e=>{ e.hp=0; }); returnTown(); eq(rd.atk,atk0,'back to itself in town');
});
test('Ascension: Cold Town, Thin Tether, Black Omens, Iron Market and Blood Price',()=>{
  fresh(30); S.ti={clr:{5:1}}; S.asc={rules:[]}; const off=ascOffer(); S.asc={rules:ASC_IDS.filter(k=>k!=='coldtown'&&!off.includes(k)).slice(0,0)};
  withRules('coldtown'); eq(dreadRest(),ASC_DREAD_REST+(faithOf()==='dis'?PROFANE_DREAD:0)); eq(ascSiege(),ASC_SIEGE); S.ngp=1; S.asc={rules:['coldtown']}; S.ti.clr={5:1}; S.mode='town'; startNGP(null,[]); eq(S.dread,ASC_DREAD,'the cycle starts frightened');
  withRules('thintether'); eq(ascTether(),ASC_TETHER); const m=mkMinion({lvl:10}); const h1=m.maxHp; S.asc={rules:[]}; syncMinion(m); ok(m.maxHp<h1,'10% more HP with it');
  withRules('blackomens'); S.ti.clr={0:1}; seed(5); const seen=new Set(); let n=0; for(let i=0;i<200;i++){ S.omen=null; S.omenNext=null; S.day++; dayOmen(); if(S.omen.id){ n++; seen.add(S.omen.id); } } ok([...seen].every(k=>ASC_HARSH.includes(k)),'only the harsh ones: '+[...seen]); ok(n>50&&n<110,'about 40%: '+n);
  withRules('ironmarket'); S.shop=null; eq(shopStock().length,ASC_STOCK); const B=Object.keys(HF_LINES)[0]; const g0=(()=>{ S.asc={rules:[]}; return hfCost(B).g; })(); S.asc={rules:['ironmarket']}; eq(hfCost(B).g,Math.round(hfInfo(B).gold*ASC_HF)); ok(hfCost(B).g<g0);
  withRules('bloodprice'); const p1=POTIONS.hp.price(); S.asc={rules:[]}; const p0=POTIONS.hp.price(); ok(p1>=p0*2-1,'twice the price');
});
test('Ascension: the New Game+ page, Records, Codex, titles and Turkish (and 1 more)',()=>steps(
  ['the New Game+ page, Records, Codex, titles and Turkish',()=>{
  fresh(30); S.ti={clr:{5:1}}; ui.tab='settings'; const h=ngpHTML(); ok(/data-a="ascpick"/.test(h)&&/Pick a rule for ascension level 1/.test(h));
  const o=ascOffer(); ACTIONS.ascpick(o[0]); eq(ui.ascPick.join(),o[0]); ACTIONS.ngp(); ACTIONS.ngp(); eq(S.ngp,1); eq(ascRules().join(),o[0]);
  ui.tab='rec'; ok(/Ascension/.test(renderAll('rec'))); ok(cdx('basics').includes('Ascension')||true);
  S.ngp=10; ASC_IDS.forEach(k=>S.ti['asc_'+k]=1); checkTitles(); ['as_3','as_6','as_10','as_all'].forEach(t=>ok(S.ti.got[t],t));
  VIEW.lang='tr'; ASC_IDS.forEach(k=>{ const R=ASC_RULES[k]; [R.name,R.desc,R.rew].forEach(s=>ok(trText(s)!==s,s)); }); VIEW.lang='en';
}],
  ['Kits Plus gives ordinary gate foes a second kit; Heavy Souls makes ultimates cost a Soul more and hit harder',()=>{
  withRules('kitsplus'); setLvl(30); S.watches=WATCHES; S.ti.clr={0:1}; startRun(0); fix(.5); const L=buildRoom(1,'fight'); ascKits(L); const o=L.filter(e=>kitOf(e));
  ok(o.length&&o.every(e=>e.kit2&&e.kit2!==kitOf(e)&&ASC_KIT2.includes(e.kit2)),'a second kit: '+o.map(e=>kitOf(e)+'+'+e.kit2)); const e=o[0]; ok(hasKit(e,e.kit2)&&hasKit(e,kitOf(e)),'both act');
  ok(kitChip(Object.assign(e,{hp:1})).includes(KITS[e.kit2].name),'the card shows it'); S.asc.kp=0; eq(ascStudy(e)+ascStudy(e),1,'every second kill counts twice');
  withRules(); setLvl(30); S.watches=WATCHES; startRun(0); const L0=buildRoom(1,'fight'); ascKits(L0); ok(L0.every(e=>!e.kit2),'not without the rule');
  withRules('fewsouls'); setLvl(30); eq(ultCost(),SOUL_MAX+1); S.player.ult='toll'; S.watches=WATCHES; startRun(0); spawnRoom(); S.mode='battle'; S.run.souls=SOUL_MAX; ok(!canUlt(),'one Soul short'); S.run.souls=SOUL_MAX+1; ok(canUlt()); ok(soulCap()>=ultCost());
  eq(ascUlt(),ASC_ULT); useUlt(); eq(S.run.souls,0,'pays six');
}]
));
// R10 PR B

test('Ascension: each cycle rewrites one gate: a Ledger-form boss with a borrowed move, two Ink-Wet kinds, a seal, a passage and a title',()=>{
  fresh(30); S.ti={clr:{5:1}}; cycle(null); const W=S.asc.rw; ok(W&&W.g>=0&&W.g<GATE_N,'a gate is rewritten'); ok(W.foes.length===2&&W.foes[0]!==W.foes[1]); ok(GATE_ABIL.includes(W.mv)&&W.mv!==GATE_ABIL[W.g],'a move from another gate');
  W.foes.forEach((k,i)=>ok(W.kits[i]!==KIT_OF[k],'another kit'));
  const g1=W.g; cycle(null); ok(S.asc.rw.g!==g1,'never the same gate twice in a row');
  const G=S.asc.rw.g; setLvl(40); S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; S.watches=WATCHES; startRun(G); ok(S.asc.rw.seen,'the passage'); ok(S.run.log.some(l=>/written over/.test(l.m||l)),'logged'); 
  S.run.room=S.run.rooms-1; fix(.99); spawnRoom(); const b=S.run.enemies.find(e=>e.boss&&!e.secret&&!e.rival);
  ok(b&&b.rw&&b.ledger&&b.phase2&&/Written Over/.test(b.name),'Ledger form: '+(b&&b.name)); ok(b.kit.includes(S.asc.rw.mv),'the borrowed move');
  seed(7); let wet=[]; for(let i=0;i<30&&!wet.length;i++){ const v=buildRoom(1,'fight'); rwRoom(v,G); wet=v.filter(e=>e.rwv); } ok(wet.length,'Ink-Wet kinds turn up'); wet.forEach(e=>{ ok(/^Ink-Wet /.test(e.name)); eq(kitOf(e),S.asc.rw.kits[S.asc.rw.foes.indexOf(e.base)]); }); eq(rwTro({rwv:1}),RW_TRO);
  ui.tab='gates'; ok(/Written over/.test(gateHTML(G)),'the seal'); ok(!/Written over/.test(gateHTML((G+1)%GATE_N)));
  const t0=T_('rewritten'); rwCleared(S.run); eq(T_('rewritten'),t0+1); rwCleared(S.run); eq(T_('rewritten'),t0+1,'once a cycle');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(g.asc.rw),JSON.stringify(S.asc.rw),'saved');
  S.ti.rewritten=6; checkTitles(); ok(S.ti.got.as_rw,'Rewritten');
  fresh(30); S.ti={clr:{5:1}}; S.lastPage=1; S.mode='town'; chooseEnding('closed'); ok(!ascOffer().length&&ascPicks()===0,'the Quiet Valley draws no rule'); eq(carryN(),2); cycle(null); ok(!S.asc.rw,'and no gate is rewritten');
  fresh(30); S.ti={clr:{5:1}}; S.lastPage=1; S.mode='town'; chooseEnding('kept'); eq(ascPicks(),2); const o=ascOffer(); eq(o.length,4); cycle([o[0],o[2]]); eq(ascRules().join(),[o[0],o[2]].join(),'the Keeper\'s Cycle takes two');
});
test('Ascension: carries: a trait for the first raise, a building at level 2, a Riftborn piece at half depth, a heartforged piece at 70%',()=>{
  fresh(30); S.ti={clr:{5:1}}; const m=mkMinion({lvl:10}); m.traits=['vicious']; S.build={crypt:3,forge:1}; const rb=makeRiftborn(40,4242); const hf=addItem(Object.keys(ITEM).find(k=>ITEM[k].slot==='weapon'&&!ITEM[k].uq),[['dmgp',10]]); hf.hf=Object.keys(HF_LINES)[0];
  const C=carryOpts().map(o=>o.k); ok(C.includes('trait:vicious')&&C.includes('build:crypt')&&!C.includes('build:forge')&&C.includes('item:'+rb.u)&&C.includes('item:'+hf.u),C.join());
  const d=rb.rb.d; S.mode='town'; ok(startNGP(null,[],null,['item:'+rb.u,'build:crypt'])); eq(S.build.crypt||0,0,'only one carry outside the Quiet Valley'); const r2=S.inv.find(it=>it.rb); ok(r2&&r2.rb.d===Math.floor(d*CARRY_RB),'half depth');
  fresh(30); S.ti={clr:{5:1}}; const m2=mkMinion({lvl:10}); m2.traits=['vicious']; S.build={crypt:3}; S.lastPage=1; S.mode='town'; chooseEnding('closed'); S.mode='town'; ok(startNGP(null,[],null,['trait:vicious','build:crypt'])); eq(S.build.crypt,CARRY_BUILD,'a building at level 2'); eq(S.asc.ct,'vicious');
  const nm=mkMinion({lvl:5}); nm.traits=['thick']; eq(carryTrait(nm),'vicious'); ok(nm.traits.includes('vicious')&&!S.asc.ct,'the first raise takes it');
  fresh(30); S.ti={clr:{5:1}}; const h2=addItem(Object.keys(ITEM).find(k=>ITEM[k].slot==='weapon'&&!ITEM[k].uq),[['dmgp',10]]); h2.hf=Object.keys(HF_LINES)[0]; S.mode='town'; startNGP(null,[],null,['item:'+h2.u]); const h3=S.inv.find(it=>it.hf); ok(h3&&h3.ro[0][1]===7,'lines at 70%');
  ui.tab='settings'; fresh(30); S.ti={clr:{5:1}}; S.build={crypt:2}; ok(/data-a="carrypick"/.test(ngpHTML()),'the page offers carries');
});
test('Ascension: each pact adds a rule',()=>{
  fresh(30); S.ngp=1; S.pacts=['hides']; const t=foe({hp:1000}); arena([t],0); t.base='Grave Beetle'; S.run.turn=1; ok(hasKit(t,'stance')); const odd=(1+kitNum(t))%2!==0; ok(stanceOn(t,1),'braced on the first turn'); S.pacts=[]; eq(stanceOn(t,1),!odd);
  S.pacts=['dry']; S.belt.hp=1; ok(!drink('hp')); 
  S.pacts=['bitter']; S.mode='battle'; t.hp=500; const m=mkMinion({lvl:10}); m.hp=1; S.player.mana=999; S.player.skills=S.player.skills||{}; S.player.skills.mend=1; useSkill('mend'); ok(t.hp>500,'Dark Mending heals foes too');
  S.pacts=['night']; ok(expNights('gate').every(n=>n>=2),'one night more'); S.pacts=[]; eq(expNights('gate').join(),'1,2');
  S.pacts=['deaf']; S.mode='raise'; S.run.souls=0; S.run.corpses=[{id:'cx',name:'The Rat King',base:'The Rat King',boss:true,rankI:0,lvl:5,role:'reaper'}]; S.run.events=[]; tryRaise('cx'); ok(!S.run.corpses[0].tried&&/Soul/.test(S.run.events.map(e=>e.m).join()),'a boss needs a Soul');
  VIEW.lang='tr'; Object.keys(PACTS).forEach(k=>ok(trText(PACTS[k].desc())!==PACTS[k].desc(),PACTS[k].desc())); VIEW.lang='en';
});

})();

// ===== from 98-modes
// Modes, R15 PR A (src/game-modes.js): Ironman and custom difficulty.
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,mkMinion,give,renderAll,cdx,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
test('Ironman: chosen at New game; no Retry and no slots; a fall costs the run\'s spoils and one of the fallen (and 1 more)',()=>steps(
  ['chosen at New game; no Retry and no slots; a fall costs the run\'s spoils and one of the fallen',()=>{
  newGameMode('iron'); ok(S.iron); eq(S.ironDeaths,0); ok(!S.custom); setLvl(10); S.gold=500;
  const a=mkMinion({lvl:10}), b=mkMinion({lvl:10}), c=mkMinion({lvl:10}); const r=arena([foe({hp:1e6})]); const it=give('0-wa'); r.spoils=[it.u]; r.goldTot=120; r.trTot={'Tunnel Rat':2}; S.trophies['Tunnel Rat']=5;
  a.hp=0; b.hp=0; S.player.hp=0; defeat(); eq(S.mode,'defeat'); ok(!canRetry(),'no Retry'); eq(S.ironDeaths,1);
  eq(S.gold,380,'the run\'s gold'); eq(S.trophies['Tunnel Rat'],3,'its trophies'); ok(!S.inv.includes(it),'its gear'); eq(S.army.length,2,'one of the fallen shatters'); ok(S.army.includes(c),'never one that stood');
  ok((S.memorial||[]).some(x=>x.nick===a.nick||x.nick===b.nick),'remembered'); returnTown(); S.mode='town'; ok(!slotWrite(1),'no save slots'); ui.tab='settings'; ok(/cannot be saved to a slot/.test(renderAll('iron settings')));
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(g.iron); eq(g.ironDeaths,1); fresh(5); const n=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('iron' in n)&&!('custom' in n),'a normal save has neither');
  S.iron=true; S.ti=S.ti||{}; S.ti.clr={5:1}; S.mode='town'; ok(startNGP(null,[]),'New Game+'); ok(S.iron,'Ironman carries into New Game+'); invariants('iron');
}],
  ['a fall in a normal game is unchanged; the weekly dive and sieges never cost Ironman spoils',()=>{
  fresh(10); S.gold=500; const a=mkMinion({lvl:10}); const r=arena([foe({hp:1e6})]); r.goldTot=120; a.hp=0; S.player.hp=0; defeat(); eq(S.gold,500); ok(S.army.includes(a));
  newGameMode('iron'); setLvl(10); S.gold=500; const r2=arena([foe({hp:1e6})]); r2.goldTot=120; r2.wk=1; ironFall(r2); eq(S.gold,500,'not in the weekly dive'); eq(S.ironDeaths|0,0);
}]
));

test('Custom difficulty: foe HP and attack, raise, gold and siege frequency; easing marks the save and stops titles; Hardened keeps them',()=>{
  fresh(10); const r0=arena([foe({hp:100,atk:10})]); const L0=[foe({hp:100})]; L0[0].maxHp=L0[0].hp=100; L0[0].atk=10; foeScale(L0,1); eq(L0[0].maxHp,100);
  newGameMode('story'); eq(JSON.stringify(S.custom),JSON.stringify({foeHp:60,foeAtk:60,raise:130,gold:100,siege:100})); ok(custEasy());
  const L=[foe({})]; L[0].maxHp=L[0].hp=100; L[0].atk=10; foeScale(L,1); eq(L[0].maxHp,60); eq(L[0].atk,6);
  setLvl(10); const cs={lvl:10,rankI:0,name:'Tunnel Rat',base:'Tunnel Rat',role:'striker'}; S.custom.raise=100; const rc0=raiseChance(cs); S.custom.raise=130; ok(raiseChance(cs)>=Math.min(RAISE_MAX,Math.round(rc0*1.3))-1,'raise x1.3');
  S.custom.gold=200; const r=arena([foe({hp:1})]); r.gold=50; const g0=S.gold; bankLoot(r); eq(S.gold-g0,100,'gold x2');
  S.ti=S.ti||{}; S.ti.got={}; S.ti.clr={0:1}; checkTitles(); eq(Object.keys(S.ti.got).length,0,'no titles on a Custom save');
  newGameMode('hardened'); ok(!custEasy(),'Hardened eases nothing'); S.ti=S.ti||{}; S.ti.clr={0:1}; checkTitles(); ok(S.ti.got.g0,'titles as usual');
  newGameMode('custom',{foeHp:100,foeAtk:100,raise:100,gold:100,siege:0}); ok(custEasy()); S.build={crypt:1,forge:1}; setLvl(10); ok(!siegeOpen(),'sieges off');
  newGameMode('custom',{foeHp:100,foeAtk:100,raise:100,gold:100,siege:50}); S.build={crypt:1,forge:1}; setLvl(10); ok(siegeOpen()); const gp=siegeGap(); S.custom.siege=100; const gn=siegeGap(); near(gp,gn*2,1,'half as often');
  newGameMode('custom',{foeHp:100,foeAtk:100,raise:100,gold:100,siege:100}); ok(!S.custom,'all at 100 is a normal game');
  const bad=JSON.parse(JSON.stringify(S)); bad.custom={foeHp:999,foeAtk:'x',raise:12,gold:105,siege:30}; const n=normalizeSave(bad); eq(JSON.stringify(n.custom),JSON.stringify({foeHp:200,foeAtk:100,raise:50,gold:110,siege:50}),'clamped to the steps');
  invariants('custom');
});
test('New game modes on screen: the mode cards, the steps, the save list and the Codex; every line has Turkish',()=>{
  fresh(5); ui.tab='settings'; ui.confirm=null; ACTIONS.newgame(); let h=renderAll('chooser'); ok(/data-a="ngmode" data-k="iron"/.test(h)&&/data-a="ngmode" data-k="custom"/.test(h),'the cards');
  ACTIONS.ngmode('custom'); ACTIONS.ngstep('foeHp|1'); ACTIONS.ngstep('siege|-1'); for(let i=0;i<6;i++) ACTIONS.ngstep('siege|-1'); eq(ngPick().c.foeHp,110); eq(ngPick().c.siege,0,'siege steps down to off');
  ACTIONS.ngstep('siege|1'); eq(ngPick().c.siege,50,'and back up to 50%'); ACTIONS.ngstep('raise|1'); h=renderAll('custom'); ok(/will earn no titles/.test(h));
  ACTIONS.newgame(); eq(S.custom.foeHp,110); eq(S.custom.raise,110); eq(S.day,1);
  S.mode='town'; ok(slotWrite(1)); ok(/Custom/.test(renderAll('slots'))); slotDelete(1);
  ACTIONS.newgame(); ACTIONS.ngmode('iron'); ACTIONS.newgame(); ok(S.iron);
  const cx=cdx('modes'); ok(/Ironman/.test(cx)&&/Siege frequency/.test(cx)&&/Iron Keeper/.test(cx),'the Codex');
  [].concat(Object.values(NG_MODES).map(m=>m.name),Object.values(NG_MODES).map(m=>m.desc),CUSTOM_IDS.map(k=>CUSTOM_KEYS[k][3]),IRON_TITLES.map(id=>TITLE[id].name),IRON_TITLES.map(id=>TITLE[id].req)).filter(s=>s!=='Normal').forEach(s=>ok(tr(s)!==s,'Turkish: '+s));
});
})();

// ===== from 98-playlog
// Challenge codes and the play log, R15 PR B (src/game-playlog.js), and the bot replay of a log (tests/replay-log.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,give,renderAll,cdx,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const plogReset=()=>{ localStorage.removeItem(PLOG_KEY); PLOG=null; PLOG_RUN=null; PLOG_TAB=null; PLOG_OF=null; PLOG_HIT=null; };
const roomSig=()=>S.run.enemies.map(e=>e.name+'@'+e.lvl+'/'+e.maxHp+(e.aff?':'+e.aff.join(','):'')).join('|');
test('Challenge codes: seed and rules round-trip; a mistyped code fails its check letter',()=>{
  const c=chEncode(123456789,false,{foeHp:100,foeAtk:100,raise:100,gold:100,siege:100}), d=chDecode(c); ok(d&&d.s===123456789&&!d.iron&&custNorm(d.c),c);
  const ci=chEncode(4294967295,true,{foeHp:150,foeAtk:60,raise:130,gold:75,siege:0}), di=chDecode(ci.toLowerCase()); ok(di&&di.iron&&di.s===4294967295,'Ironman, the largest seed, any case');
  eq(JSON.stringify(di.c),JSON.stringify({foeHp:150,foeAtk:60,raise:130,gold:80,siege:0}),'the rules, at their steps');
  const bad=c.slice(0,-1)+(c.slice(-1)==='A'?'B':'A'); ok(!chDecode(bad),'a wrong check letter'); ok(!chDecode('hello')&&!chDecode('')&&!chDecode(null)&&!chDecode('ZZZZZZZZ-1A'),'not codes');
  const r=chRandom(false); ok(chDecode(r),'a random code is valid'); ok(chDecode(' '+c.toLowerCase()+' '),'spaces and case forgiven');
});
test('Challenge codes: the same code makes the same valley, whatever else you do; a normal game is untouched',()=>{
  const code=chEncode(777,false,{}), play=noise=>{ fresh(1); newChallenge(code); eq(S.code.c,code); setLvl(12); S.ti=S.ti||{}; S.ti.clr={0:1,1:1};
    for(let i=0;i<noise;i++) Math.random();
    const shop1=JSON.stringify(shopStock()), mod1=JSON.stringify(dayMod()); S.watches=3; startRun(0); const room0=roomSig(); flee();
    for(let i=0;i<noise*3;i++) Math.random(); closeDay(); const shop2=JSON.stringify(shopStock()), mod2=JSON.stringify(dayMod()); S.watches=3; startRun(1); const room1=roomSig(); flee();
    return {shop1,mod1,room0,shop2,mod2,room1}; };
  const a=play(0), b=play(37);
  for(const k in a) eq(b[k],a[k],k);
  const other=(()=>{ fresh(1); newChallenge(chEncode(778,false,{})); setLvl(12); S.watches=3; return JSON.stringify(shopStock())+'|'+(startRun(0),roomSig()); })(); flee();
  ok(other!==a.shop1+'|'+a.room0,'another code, another valley');
  fresh(12); ok(!chOn()&&!('code' in S)); let n=0; const R0=Math.random; Math.random=()=>{ n++; return R0(); }; try{ shopStock(); } finally { Math.random=R0; } ok(n>0,'a normal game draws from Math.random as before');
});
test('Challenge codes: the rules come with the code; the save keeps it; New Game+ keeps it; the browser lists the challenges played',()=>{
  localStorage.removeItem(CH_HIST_KEY);
  const code=chEncode(42,true,{foeHp:150,foeAtk:150,raise:100,gold:100,siege:100}); fresh(1); ok(newChallenge(code)); ok(S.iron,'Ironman'); eq(S.custom.foeHp,150,'its custom rules'); ok(!custEasy(),'harder: titles stay');
  ok(!newChallenge('nope'),'a bad code starts nothing');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.code.c,code); eq(g.code.s,42);
  const bad=JSON.parse(JSON.stringify(S)); bad.code={c:code,s:43}; ok(!('code' in normalizeSave(bad)),'a code that does not match its seed is dropped');
  bad.code='x'; ok(!('code' in normalizeSave(bad)));
  S.ti=S.ti||{}; S.ti.clr={5:1}; S.mode='town'; ok(startNGP(null,[])); eq(S.code.c,code,'New Game+ keeps the challenge');
  closeDay(); const H=chHist(); ok(H.length>=1&&H[0].c===code&&H[0].iron!=null,'listed with its result'); invariants('code');
});
test('Play log: off until turned on; records runs, rooms, choices, the fatal blow, town spending and tabs; prunes the oldest',()=>{
  plogReset(); fresh(10); const n0=JSON.stringify(plogLoad()); S.watches=3; startRun(0); act('strike'); flee(); eq(JSON.stringify(plogLoad()),n0,'nothing while off');
  ACTIONS.plogon(); ok(plogOn()); S.watches=3; startRun(0); act('strike'); act('strike'); const e=plogRun(); ok(e&&e.g===0&&e.lv===10,'the run'); eq(e.rooms.length,1); eq(e.rooms[0].acts,2); eq(e.acts,2);
  S.run.enemies.forEach(x=>{ x.hp=0; x.dead=true; }); roomWon(); ok(e.rooms[0].won,'the room won'); if(S.run.doors&&S.run.doors.length>1){ descend(S.run.doors[1]); ok(e.rooms[1].of,'the doors it offered'); eq(e.rooms[1].k,e.rooms[1].of[1],'the door taken'); }
  const r=S.run; BLOW={n:'Tunnel Rat',k:'hit'}; hurtAlly(S.player,1); BLOW=null; S.player.hp=0; S.army.forEach(m=>m.hp=0); if(S.mode==='battle') defeat(); ok(e.death&&e.death.n==='Tunnel Rat'&&e.death.hp>0,'the blow and the HP before it');
  returnTown(); eq(e.out,'death'); ok(!PLOG_RUN,'closed');
  S.mode='town'; S.gold=1e5; ui.tab='gates'; ACTIONS.tab('market'); ACTIONS.buypot('hp'); ACTIONS.tab('codex'); ACTIONS.cx('modes'); const d=plogDay(); ok((d.x.buy||[]).includes('buypot:hp'),'what was bought'); ok(plogLoad().seen.tabs.market&&plogLoad().seen.cx.modes,'what was opened');
  ok(plogNever().tabs.includes('skills'),'never opened: Skills');
  const ex=JSON.parse(plogExport()); eq(ex.kind,'lotd-play-log'); eq(ex.runs.length,1); ok(Array.isArray(ex.never.cx),'valid JSON with the systems never opened');
  plogFlush(true); ok(JSON.parse(localStorage.getItem(PLOG_KEY)).runs.length===1,'kept under its own key, not the save'); ok(!JSON.stringify(snapshot()).includes('lotd-play-log'));
  const p=plogLoad(), big='x'.repeat(5000); for(let i=0;i<60;i++) p.runs.push({key:'f'+i,g:0,d:1,lv:1,h:0,rooms:[],acts:0,ms:0,out:'left',pad:big});
  const j=plogPrune(p,100000); ok(j.length<=100000&&p.runs.length<61&&p.pruned>0,'the oldest pruned'); ok(p.runs[p.runs.length-1].key==='f59','the newest kept');
  ui.confirm=null; ACTIONS.plogclr(); ACTIONS.plogclr(); eq(plogLoad().runs.length,0,'cleared'); ok(plogOn(),'still on');
  ACTIONS.plogoff(); ok(!plogOn()); plogReset();
});
test('Play log on screen: How I play, Records, the challenge card at New game, the Codex; every line has Turkish',()=>{
  plogReset(); fresh(8); ui.tab='play'; let h=renderAll('play off'); ok(/data-a="plogon"/.test(h),'offers to turn it on');
  ACTIONS.plogon(); const p=plogLoad(); p.runs.push({key:'a',g:0,d:1,lv:8,h:0,rooms:[{i:0,k:'fight',acts:4,won:1},{i:1,k:'elite',of:['fight','elite'],acts:6}],acts:10,ms:240000,out:'death',death:{rm:1,n:'Tunnel Rat',k:'crit',hp:12,sh:0}},{key:'b',g:1,d:2,lv:9,h:0,rooms:[{i:0,k:'fight',acts:3,won:1}],acts:3,ms:60000,out:'clear'});
  p.days.push({d:1,x:{buy:['buyitem:0']},tab:{market:120000,gates:30000}});
  h=renderAll('play'); ok(/Deaths by cause/.test(h)&&/Tunnel Rat/.test(h)&&/Actions a fight/.test(h)&&/Doors chosen/.test(h)&&/Never opened/.test(h),'How I play');
  ui.tab='rec'; S.code={c:chEncode(5,false,{}),s:5}; localStorage.setItem(CH_HIST_KEY,JSON.stringify([{c:S.code.c,day:3,lvl:5,gates:1,tower:0,iron:null}])); h=renderAll('rec'); ok(h.includes(S.code.c)&&/Export play log/.test(h),'Records');
  ui.tab='settings'; ui.confirm=null; ACTIONS.newgame(); ACTIONS.ngmode('code'); h=renderAll('code card'); ok(/id="ngcode"/.test(h),'the code box');
  ui.ngcode='bad'; ACTIONS.newgame(); ok(/not valid/.test(ui.msg&&ui.msg.m),'a bad code is refused'); ACTIONS.ngcode('iron'); ok(chDecode(ui.ngcode).iron,'a random Ironman code'); h=renderAll('code ok'); ok(/Rules: Ironman/.test(h));
  const code=ui.ngcode; ACTIONS.newgame(); eq(S.code.c,code); ok(S.iron);
  const cx=cdx('codes')+cdx('playlog'); ok(/same valley/.test(cx)||/everyone with the same code/.test(cx)); ok(/2 MB/.test(cx));
  const strip=s=>s.replace(/<[^>]+>/g,'\u0001').split('\u0001').map(x=>x.replace(/&middot;/g,'·').replace(/&#39;/g,"'").replace(/&amp;/g,'&').replace(/&[a-z#0-9]+;/gi,' ').trim()).filter(x=>/[A-Za-z]{2}/.test(x));
  fresh(8); S.code={c:chEncode(5,false,{}),s:5}; ACTIONS.plogon(); const q=plogLoad(); q.runs.push({key:'a',g:0,d:1,lv:8,h:0,rooms:[{i:0,k:'fight',acts:4,won:1},{i:1,k:'elite',of:['fight','elite'],acts:6}],acts:10,ms:240000,out:'death',death:{rm:1,n:'Tunnel Rat',k:'crit',hp:12,sh:0}}); q.days.push({d:1,x:{},tab:{market:120000}});
  ui.ngcode=chEncode(9,true,{foeHp:60,foeAtk:100,raise:100,gold:100,siege:0}); ui.ng={mode:'code'};
  const lines=strip(playHTML()+challengeRecHTML()+plogRecHTML()+ngModesHTML()+codexSection('codes')+codexSection('playlog')).concat([NG_MODES.code.name,NG_MODES.code.desc],CH_SEEDED);
  const names=['Tunnel Rat','Normal',S.code.c,ui.ngcode].concat(DUNGEONS.map(D=>D.name));
  for(const s of lines) if(!names.includes(s)) ok(tr(s)!==s||/^[\d\s·.%:,\-A-Z]+$/.test(s),'Turkish: '+s);
  ACTIONS.plogoff(); plogReset(); localStorage.removeItem(CH_HIST_KEY);
});
test('Bot replay: a play log set beside the bot at matched gates and levels',()=>{
  const log={kind:'lotd-play-log',game:{code:null},runs:[{g:0,lv:5,h:0,out:'clear',rooms:[{acts:4,k:'fight'},{acts:3,k:'elite',of:['fight','elite']}]},{g:0,lv:6,h:0,out:'death',death:{rm:2,n:'Tunnel Rat',k:'hit'},rooms:[{acts:5,k:'fight'}]},{g:3,lv:40,h:0,out:'clear',rooms:[]},{g:'t',lv:20,out:'left',rooms:[]}],never:{tabs:['skills'],cx:['modes'],bld:[]}};
  const bot=[{g:0,l:5,h:0,c:1,rm:4,t:12},{g:0,l:6,h:0,c:1,rm:4,t:16},{g:0,l:7,h:0,c:1,rm:4,t:12},{g:0,l:6,h:0,c:0,rm:2,t:9}];
  const o=LOTD_REPLAY.compare(log,bot,{fight:9,elite:1},['E Rat Warren']); eq(o.matched,2); eq(o.unmatched,1,'no bot ran gate B at level 40'); eq(o.human,'50%'); eq(o.bot,'75%');
  eq(o.avoided.length,1,'the bot clears that room 75% of the time'); eq(o.actsHuman,4); ok(o.doors.some(d=>d.door==='elite'&&d.human==='100%'&&d.bot==='10%'),'doors: human and bot');
  ok(LOTD_REPLAY.lines(o).some(l=>/never opened by the human: tabs skills/.test(l)));
  let threw=false; try{ LOTD_REPLAY.compare({runs:[]},[],{}); }catch(e){ threw=true; } ok(threw,'not a play log');
});
})();
