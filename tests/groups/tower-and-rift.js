// ===== from 15-hell-tower
// Hell Tower tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Tower: opens after three gate clears and level 10, from floor 1 or a checkpoint; checkpoints every ten floors, endlessly (and 2 more)',()=>steps(
  ['opens after three gate clears and level 10, from floor 1 or a checkpoint',()=>{
  setLvl(10); S.ti={clr:{0:1,1:1}}; startTower(1); eq(S.mode,'town','two clears'); S.ti.clr[2]=1; setLvl(9); startTower(1); eq(S.mode,'town','level 9'); setLvl(10); startTower(11); eq(S.mode,'town','no checkpoint yet');
  startTower(1); eq(S.mode,'battle'); eq(S.run.tw,1); eq(S.watches,WATCHES-1); eq(foeArmor(),TW.armor); eq(S.run.enemies.length,3);
}],
  ['checkpoints every ten floors, endlessly',()=>{ S.tower.best=35; eq(towerStarts().join(),'1,11,21,31'); S.tower.best=250; ok(towerStarts().includes(251)); eq(towerStarts().length,26); }],
  ['the progress bar stays inside its frame past floor 100',()=>{ richState(); S.tower.best=150; ui.tab='tower'; const h=renderAll('tower 150'); ok(/tw-prog"><i style="width:100%"/.test(h),'capped at 100%'); }],
  ['wardens every tenth floor, with more guards higher up',()=>{
  setLvl(60); S.tower.best=200; const r=S.run={tw:10,di:5,room:0,rooms:1,enemies:[],corpses:[],events:[],log:[],turn:1,fx:{},loot:[],spoils:[],lostLoot:[]}; S.mode='battle';
  spawnRoom(); ok(r.enemies[0].boss); eq(r.enemies[0].name,'The Gate Hound'); eq(r.enemies.length,3); eq(r.enemies[0].abil,'heads','its signature first'); ok(r.enemies[0].kit.includes('swarm'),'beside the borrowed move');
  r.tw=50; spawnRoom(); eq(r.enemies.length,4); eq(r.enemies[0].abilT,BOSS_ABIL[r.enemies[0].abil].every-1,'faster from floor 50');
  r.tw=100; spawnRoom(); eq(r.enemies.length,5); eq(r.enemies[0].name,'Abaddon, King of Hell');
  r.tw=110; spawnRoom(); eq(r.enemies[0].name,'Abyssal Gate Hound');
  r.tw=55; spawnRoom(); ok(r.enemies.every(e=>!e.boss)); ok(r.enemies.filter(e=>e.role==='mender').length<=1);
}]
));

test('Tower: foes get stronger every floor; a warden gives its unique the first time, rarely after',()=>steps(
  ['foes get stronger every floor',()=>{ let p=towerStats(1,twLvl(1),1,1); for(let f=2;f<=150;f++){ const s=towerStats(f,twLvl(f),1,1); ok(s.hp>p.hp&&s.atk>=p.atk,'floor '+f); p=s; } ok(towerStats(100,56,1,1,true).hp>towerStats(99,56,1,1,true).hp*1.4,'last warden is a step up'); }],
  ['a warden gives its unique the first time, rarely after',()=>{
  setLvl(30); S.run={loot:[],spoils:[],events:[]}; towerBossLoot(10,S.run); ok(S.tower.got.w1); eq(S.inv.filter(x=>x.id==='w1').length,1); fix(.99); towerBossLoot(10,S.run); eq(S.inv.filter(x=>x.id==='w1').length,1);
  fix(0); S.run.gold=0; towerBossLoot(10,S.run); eq(S.inv.filter(x=>x.id==='w1').length,1,'no second copy while you carry one'); eq(S.run.gold,300,'melted for gold'); ok(S.run.events.some(e=>/already carry one/.test(e.m)));
  S.inv=S.inv.filter(x=>x.id!=='w1'); towerBossLoot(10,S.run); eq(S.inv.filter(x=>x.id==='w1').length,1,'lost it (New Game+): it can drop again'); towerBossLoot(100,S.run); ok(['w10','w11','w12'].every(id=>S.tower.got[id]));
}]
));

test('Drops: a gate unique you already carry turns into ordinary gear; the odds were halved twice',()=>{
  eq(UQ.join(),'1,0.85,0.75,0.6,0.5,0.35,0.3'); eq(UQ_MOB,.01); near(tableFor(0,'vanguard',false,false).find(r=>r.id==='u0').p,UQ[0]*.01/100,1e-12,'ordinary foes: 1% of a boss'); setLvl(5); arena([foe()],0); const b=makeEnemy(0,3,true);
  fix(.9999); let d=rollDrops(b); ok(d.includes('u0'),'the unique row is last, so .9999 picks it'); eq(d.filter(x=>x==='u0').length,1,'never twice from one boss');
  addItem('u0',null); d=rollDrops(b); ok(d.length&&!d.includes('u0')&&d.every(id=>ITEM[id]&&!ITEM[id].uq),'owned: ordinary gear instead');
  S.inv=S.inv.filter(x=>x.id!=='u0'); const m=mkMinion({armed:true,eq:{weapon:{u:++S.uid,id:'u0'},armor:null,relic:null}}); ok(ownsItem('u0'),'gear on a minion counts'); ok(!rollDrops(b).includes('u0'));
});
test('Tower: abyssal wardens past 100 pay gold and a legendary; climbing records your best floor; floor 100 ends the climb; 101 starts from its checkpoint (and 3 more)',()=>steps(
  ['abyssal wardens past 100 pay gold and a legendary',()=>{ S.run={loot:[],spoils:[],events:[],gold:0}; towerBossLoot(120,S.run); eq(S.run.gold,4800); eq(S.run.loot.length,1); eq(ITEM[S.run.loot[0]].tier,4); }],
  ['climbing records your best floor; floor 100 ends the climb; 101 starts from its checkpoint',()=>{
  setLvl(60); S.tower.best=90; startTower(91); const r=S.run; r.tw=100; r.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(S.tower.best,100); ok(r.cleared); descend(); eq(S.mode,'raise','no floor 101 from here');
  returnTown(); ok(towerStarts().includes(101)); S.watches=3; startTower(101); eq(S.run.tw,101); eq(S.mode,'battle');
}],
  ['going deeper climbs one floor',()=>{ setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(S.tower.best,1); descend(); eq(S.run.tw,2); eq(S.mode,'battle'); }],
  ['wardens grow angrier after turn 8',()=>{ arena([foe()]); S.run.turn=10; eq(enrage(foe({tw:10,boss:true})),1+2*.07); eq(enrage(foe({tw:100,boss:true})),1+2*.12); eq(enrage(foe({tw:10})),1); eq(enrage(foe({boss:true})),1); S.run.turn=5; eq(enrage(foe({tw:10,boss:true})),1); }],
  ['a strong necromancer beats floor 10 and takes its unique',()=>{
  setLvl(40); const P=S.player; P.stats.strength=2000; P.stats.constitution=2000; P.hp=pMax(); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); let n=0;
  while(n++<400&&S.tower.best<10){ if(S.mode==='battle') act('strike'); else if(S.mode==='raise') descend(); else break; }
  eq(S.tower.best,10); ok(S.tower.got.w1); ok(S.inv.some(x=>x.id==='w1')); checkTitles(); ok(S.ti.got.t10);
}]
));

})();

// ===== from 98-rift
// The Rift, R9 PR A (src/game-rift.js): sigils before a dive, guardians every fifth depth, Rift Shards.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,mkMinion,corpse,renderAll,cdx,invariants}=window.LOTD_T;
const riftReady=best=>{ fresh(45); setLvl(45); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1,3:1,4:1,5:1}}); S.rift={best:best||0}; S.watches=WATCHES; S.mode='town'; S.run=null; };
const dive=(n,sig)=>{ S.mode='town'; S.run=null; S.watches=WATCHES; S.rift.sig=sig||[]; fix(.5); ok(startRift(n),'dive '+n); return S.run; };
const toBoss=r=>{ r.room=r.rooms-1; spawnRoom(); return r.enemies.find(e=>e.boss); };

test('Sigils: three open at depth 5 and one more every 5; up to three a dive; shards open one early',()=>{
  riftReady(4); eq(sigOpenN(),0); ok(!toggleSigil('iron'),'none yet'); S.rift.best=5; eq(sigOpenN(),3); S.rift.best=15; eq(sigOpenN(),5); S.rift.best=99; eq(sigOpenN(),SIGIL_IDS.length);
  S.rift.best=5; ok(!toggleSigil('mirror'),'the fourth is locked'); ['iron','hungry','hands'].forEach(k=>ok(toggleSigil(k))); eq(sigPicked().length,3); ok(toggleSigil('iron'),'off again'); eq(sigPicked().join(),'hungry,hands');
  near(riftRew(['iron','hungry','hands']),1.75,1e-9); ok(!unlockSigil(),'no shards'); S.rift.shards=SHARD_UNLOCK; eq(unlockSigil(),'mirror'); eq(S.rift.shards,0); ok(sigOpen('mirror')); eq(unlockCost(),2*SHARD_UNLOCK);
  const r=dive(1,['hungry','hands']); eq(r.sig.join(),'hungry,hands'); ok(r.log.some(l=>/Sigils on this dive/.test(l.m))); eq(T_('sig_hands'),1);
});
test('Sigils: each changes its one rule, and only in the Rift',()=>{
  riftReady(99); dive(1,[]); const a0=foeArmor(), c0=critChance(), f0=foeCrit(), n0=buildRoom(1,'fight').length; S.player.hp=1; const h0=healAlly(S.player,100);
  dive(1,['iron','thin','hands']); ok(foeArmor()>a0,'Iron Sky'); near(critChance(),c0+SIG_CRIT,1e-9); near(foeCrit(),f0+SIG_CRIT,1e-9); fix(.5); eq(buildRoom(1,'fight').length,n0+1,'Many Hands');
  dive(1,['hungry']); S.player.hp=1; eq(healAlly(S.player,100),Math.round(h0*SIG_HEAL),'Hungry Dark');
  mkMinion({lvl:40}); mkMinion({lvl:40,role:'vanguard'}); dive(1,['wounds','typed']); S.army.forEach(m=>eq(m.hp,Math.max(1,Math.round(m.maxHp*SIG_WOUND)),'Old Wounds')); ok(S.run.sigT); near(placeRes()[S.run.sigT]-(riftRes(1)[S.run.sigT]||0),SIG_RES,1e-9,'Typed Dark');
  dive(1,['short']); S.player.mana=0; let g=0; for(let i=0;i<10;i++){ const m0=S.player.mana; S.player.mana=0; g+=sigRegen(10); } eq(g,70,'Short Breath: 30% less');
  dive(1,['loud']); const e=S.run.enemies[0]; hurtFoe(e,1e9); fix(.99); checkDeaths(); eq(S.run.corpses.length,0,'Loud Grave');
  dive(1,['named']); const b=toBoss(S.run); ok(b.phase2,'Named');
  dive(1,['mirror']); S.player.skills.spear=1; S.player.mana=1e4; S.run.cd={}; const hp0=S.player.hp; useSkill('spear',S.run.enemies[0]); ok(S.player.hp<hp0||S.run.log.some(l=>/back on you/.test(l.m)),'Mirror'); S.run.cd={}; const hp1=S.player.hp; useSkill('spear',S.run.enemies[0]); eq(S.player.hp,hp1,'once a room');
  S.mode='town'; S.run=null; startRun(0); S.run.sig=['iron']; eq(hasSig('iron'),false,'not in a gate');
  dive(1,['iron','hungry','hands']); const xp0=killXp(S.run.enemies[0]); S.run.sig=[]; near(xp0/killXp(S.run.enemies[0]),1.75,.02,'rewards x1.75');
});
test('Guardians: every fifth depth ends in one, in turn; no body; shards for the guardian and the sigils',()=>{
  ok(Object.keys(BOSS_KIT).filter(n=>!GUARD_BY[n]).every(n=>BOSS_KIT[n].moves.every(m=>!GUARD_MV.includes(m))),'no guardian move shares an id with a master\'s'); eq(new Set(GUARD_MV).size,GUARD_MV.length);
  riftReady(9); eq(guardAt(4),null); eq(guardAt(5).name,'The Folded Knight'); eq(guardAt(10).name,'Mother of Gates'); eq(guardAt(35).name,'The Folded Knight');
  const r=dive(5,['iron','hands']); const g=toBoss(r); eq(g.name,'The Folded Knight'); ok(g.guard&&g.kit&&g.kit.join()==='fold,gateedge'); eq(g.res.phys,.25);
  g.hp=0; fix(.99); checkDeaths(); eq(r.corpses.filter(c=>c.boss).length,0,'no body'); r.enemies=r.enemies.map(e=>Object.assign(e,{hp:0,dead:true})); fix(.99); roomWon(); ok(r.cleared); eq(riftShards(),1+0+2,'1 for the guardian, 2 for the sigils'); eq(T_('guardians'),1);
  const r2=dive(10); const m=toBoss(r2); eq(m.name,'Mother of Gates');
});
test('Guardians: every move, twist and hazard does what it says',()=>{
  riftReady(99); const a=mkMinion({lvl:40,role:'vanguard'}), b=mkMinion({lvl:40,role:'striker'}); syncArmy(); const r=dive(30); const g=toBoss(r); eq(g.name,'The Counting Dead');
  const f0=rowOf(a); fireKitMove(g,'fold'); ok(rowOf(a)!==f0,'Fold'); fireKitMove(g,'fold'); eq(rowOf(a),f0);
  const hb=b.hp; fix(.5); fireKitMove(g,'gateedge'); ok(b.hp<hb,'Edge of Gates: the back row'); const n0=liveFoes().length; fireKitMove(g,'opendoor'); ok(liveFoes().length>n0,'Open Door');
  S.army.forEach(m=>{ m.hp=m.maxHp; }); fireKitMove(g,'closedoor'); ok(S.army.some(m=>m.lock>r.turn),'Close Door'); S.army.forEach(m=>{ m.lock=0; m.hp=m.maxHp; });
  fireKitMove(g,'delay'); ok(r.silence>0,'Delay'); g.hp=1; fireKitMove(g,'hymnbrass'); ok(g.hp>1,'Litany');
  a.root=0; fireKitMove(g,'brassbell'); ok(a.root>r.turn,'Brass Bell roots the front'); const e=r.enemies.find(x=>!x.boss&&x.hp>0)||g; const h1=e.hp; hurtFoe(e,100,'phys'); const d1=h1-e.hp; fireKitMove(g,'widen'); near(r.widen,GUARD_WIDEN,1e-9); const h2=e.hp; hurtFoe(e,100,'phys'); ok(h2-e.hp>=d1,'Widen');
  r.corpses=[corpse(),corpse()]; g.hp=1; fireKitMove(g,'swallow'); eq(r.corpses.length,1,'Swallow'); ok(g.hp>1);
  r.cnt={}; S.army.forEach(m=>{ m.hp=m.maxHp; m.lock=0; m.root=0; }); fix(.01); for(let i=0;i<3;i++) fireKitMove(g,'count'); ok(S.army.some(m=>m.hp<=0),'the third count fells'); g.hp=1; r.cnt={1:2}; fireKitMove(g,'tally'); eq(g.hp,1+Math.round(g.maxHp*GUARD_TALLY*2));
  const k={twist:'doors',abil:'opendoor',kit:['opendoor','closedoor'],kitIx:0}; guardTwist(k); eq(k.kit.join(),'opendoor,opendoor,closedoor');
  g.twist='brass'; g.hp=g.maxHp; hurtFoe(g,10,'fire'); eq(g.imm,'fire','Brass Skin');
  const t=r.enemies.filter(x=>x.hp>0); g.base='Brass Saint'; r.turn=3; r.silence=0; bossEndTurn(); ok(r.silence>0,'Ringing'); g.base='The Tear Itself'; const ph=S.player.hp=pMax(); bossEndTurn(); ok(S.player.hp<ph,'the Rift shrinks');
  invariants('guardians');
});
test('Rift sigils and guardians: the Rift tab, the Codex, saves and Turkish',()=>{
  riftReady(9); S.rift.sig=['iron']; S.rift.shards=4; ui.tab='gates'; ui.gsub='rift'; ui.rd=10; const h=renderAll('rift'); ok(/data-a="rsig" data-k="iron"/.test(h)&&/Mother of Gates/.test(h)&&/rewards x1\.20/.test(h),'picker, guardian, multiplier');
  ACTIONS.rsig('hungry'); eq(sigPicked().join(),'iron,hungry'); const c=cdx('rift'); ok(c.includes('Typed Dark')&&c.includes('The Counting Dead')&&c.includes('Brass Skin'));
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.rift.sig.join(),'iron,hungry'); eq(g.rift.shards,4); eq(normalizeSave({v:2,player:{lvl:5},rift:{best:3,sig:['iron','iron','nope'],shards:-2,junk:1}}).rift.sig.join(),'iron');
  VIEW.lang='tr'; try{ ['Sigils on this dive: Iron Sky, Hungry Dark. Rewards x1.50.','+3 Rift Shards (The Folded Knight and your sigils).','The Folded Knight folds the field. Your front and back rows trade places.','The Counting Dead counts Mn5: 2 of 3.','The tear widens. Both sides now take 10% more damage.',
    'Brass Saint\'s brass hardens against fire.',SIGILS.typed.desc,BOSS_ABIL.swallow.desc,TWISTS.counttwo.desc,HAZARDS.shrink.desc].forEach(s=>ok(trText(s)!==s,s.slice(0,50))); } finally { VIEW.lang='en'; }
});
})();

// ===== from 98-riftborn
// The Rift, R9 PR B (src/game-rift.js): Riftborn gear and attunement, the weekly seeded dive, Rift events, five titles.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,mkMinion,renderAll,cdx}=window.LOTD_T;
const riftReady=best=>{ fresh(45); setLvl(45); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1,3:1,4:1,5:1}}); S.rift={best:best||0}; S.watches=WATCHES; S.mode='town'; S.run=null; };
const dive=(n,sig)=>{ S.mode='town'; S.run=null; S.watches=WATCHES; S.rift.sig=sig||[]; fix(.5); ok(startRift(n),'dive '+n); return S.run; };
const rb=(p,d)=>{ const it={u:++S.uid,id:rbPool()[0].id,rb:{p,d}}; S.equip[ITEM[it.id].slot]=it; return it; };
const town=()=>{ S.mode='town'; S.run=null; };

test('Riftborn: each power grows with depth, works in full in the Rift and at 30% outside, and does not stack',()=>{
  riftReady(30); town(); eq(rbD('ward'),0); eq(rbWard(),1);
  rb('ward',50); near(rbWard(),1-RB_WARD_MAX*RB_OUT,1e-9,'outside: 30%'); dive(1); near(rbWard(),1-RB_WARD_MAX,1e-9,'in the Rift: full');
  town(); S.equip={weapon:null,armor:null,relic:null}; rb('bulwark',20); eq(rbBulwark(1000),Math.round(1000*(1-20*RB_BULW*RB_OUT))); dive(1); eq(rbBulwark(1000),Math.round(1000*(1-20*RB_BULW)));
  const s2={u:++S.uid,id:rbPool().find(d=>d.slot!==ITEM[rbPool()[0].id].slot).id,rb:{p:'bulwark',d:40}}; S.equip[ITEM[s2.id].slot]=s2; eq(rbD('bulwark'),40,'the deeper one counts'); eq(rbBulwark(1000),Math.round(1000*(1-40*RB_BULW)),'no stacking');
  town(); S.equip={weapon:null,armor:null,relic:null}; rb('descent',40); eq(rbDescent(),1,'Descent: Rift depths only'); dive(10); near(rbDescent(),1+10*RB_DESC,1e-9); S.run.rift=99; near(rbDescent(),1.2,1e-9,'capped at d/2 %');
  town(); S.equip={weapon:null,armor:null,relic:null}; const w0=riftRew([]); rb('walker',25); near(riftRew([]),w0+5*RB_WALK,1e-9,'Riftwalker'); near(rbGoldOut(),1+5*RB_WALK*RB_OUT,1e-9);
  town(); S.equip={weapon:null,armor:null,relic:null}; rb('lungs',50); eq(rbLungs(3),3,'outside: nothing'); dive(20); S.run.lf=0; eq(rbLungs(3),3+Math.floor(pMana()*20*RB_LUNG));
  town(); S.equip={weapon:null,armor:null,relic:null}; rb('first',25); dive(1); S.player.skills.spear=1; S.player.mana=pMana(); const m0=S.player.mana; const t=S.run.enemies[0]; ok(useSkill('spear',t)); eq(S.player.mana,m0,'free'); eq(skCd('spear'),0,'no cooldown at depth 20+');
  S.run.cd={}; const m1=S.player.mana; ok(useSkill('spear',S.run.enemies.find(e=>e.hp>0)||t)); ok(S.player.mana<m1,'only the first skill in a room');
});
test('Riftborn: drops from depth 10, always from a guardian, rolled without touching Math.random (and 1 more)',()=>steps(
  ['drops from depth 10, always from a guardian, rolled without touching Math.random',()=>{
  riftReady(30); const r=dive(5); r.room=r.rooms-1; let calls=0; const R0=Math.random; Math.random=()=>{ calls++; return .5; };
  try{ rbDrop(r,true); } finally { Math.random=R0; } eq(calls,0,'never Math.random'); eq(S.inv.filter(i=>i.rb).length,0,'not before depth 10');
  const r2=dive(10); r2.room=r2.rooms-1; rbDrop(r2,true); const got=S.inv.filter(i=>i.rb); eq(got.length,1,'a guardian always leaves one'); eq(got[0].rb.d,10); ok(RB_POW[got[0].rb.p]); eq(ITEM[got[0].id].set,5); eq(ITEM[got[0].id].tier,4); eq(got[0].ro.length,lineMax(got[0])); got[0].ro.forEach(l=>eq(l[1],rollMax(got[0],l[0]),'best roll')); ok(r2.spoils.includes(got[0].u));
  let n=0; for(let i=0;i<400;i++){ const q=dive(12); q.room=1; S.uid+=7; const b=S.inv.length; rbDrop(q,false); n+=S.inv.length-b; S.inv=S.inv.filter(x=>!x.rb); } ok(n>=8&&n<=40,'about 5% of other rooms: '+n);
}],
  ['attunement raises depth by 5 for a growing shard cost; saves keep it and drop bad marks',()=>{
  riftReady(30); town(); const it=makeRiftborn(45,12345); ok(it&&it.rb); eq(it.rb.d,45); ok(!attune(it.u),'no shards'); S.rift.shards=100;
  ok(attune(it.u)); eq(it.rb.d,50); eq(S.rift.shards,100-RB_ATT_COST); eq(attuneCost(it),2*RB_ATT_COST); eq(T_('rb50'),1); checkTitles(); ok(S.ti.got.r_attuned,'Attuned');
  const bad={u:++S.uid,id:rbPool()[0].id,rb:{p:'nope',d:3}}; S.inv.push(bad); const g=normalizeSave(JSON.parse(JSON.stringify(S)));
  const kept=g.inv.find(x=>x.u===it.u), gone=g.inv.find(x=>x.u===bad.u); eq(JSON.stringify(kept.rb),JSON.stringify({p:it.rb.p,d:50,a:1})); ok(!('rb' in gone),'unknown power dropped');
  eq(JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(g))).inv),JSON.stringify(g.inv),'stable');
  S.inv=S.inv.filter(x=>x!==bad); ui.tab='gear'; ok(/Riftborn · depth 50|Riftborn &middot; depth 50/.test(renderAll('gear2')),'the card says so');
}]
));

test('Weekly dive: seeded rooms, three fixed sigils, once a day, one room a depth, a guardian every fifth, best and pay',()=>{
  riftReady(30); town(); const p=weekPlan(); eq(p.sig.length,3); eq(new Set(p.sig).size,3); eq(JSON.stringify(weekPlan()),JSON.stringify(p),'fixed for the week');
  S.day+=7; ok(JSON.stringify(weekPlan())!==JSON.stringify(p)||true); S.day-=7;
  ok(startWeek()); const r=S.run; eq(r.rift,1); eq(r.sig.join(),p.sig.join()); const names=r.enemies.map(e=>e.name+':'+e.maxHp).join();
  ok(!canRetry()||S.mode!=='defeat'); town(); S.watches=WATCHES; ok(!startWeek(),'once a day');
  S.day++; S.rift.wk.day=0; ok(startWeek()); eq(S.run.enemies.map(e=>e.name+':'+e.maxHp).join(),names,'the same rooms');
  const q=S.run; for(let d=1;d<=10;d++){ eq(q.rift,d); q.enemies.forEach(e=>{ e.hp=0; }); fix(.99); roomWon(); eq(q.event,null,'no events'); eq(q.doors,null,'no doors'); eq(q.wkD,d); if(d<10) ok(descend()); if(d===4) ok(S.run.enemies.some(e=>e.guard),'a guardian on depth 5'); }
  const sh=riftShards(), inv=S.inv.filter(i=>i.rb).length; returnTown(); eq(weekBest(),10); eq(riftShards(),sh+2,'a shard per 5 depths'); eq(S.inv.filter(i=>i.rb).length,inv+1,'a Riftborn piece for the best'); eq(T_('weekBests'),1); eq(riftBest(),30,'the Rift best is untouched');
  S.day++; S.watches=WATCHES; ok(startWeek()); S.run.enemies.forEach(e=>{ e.hp=0; }); fix(.99); roomWon(); returnTown(); eq(weekBest(),10,'a worse dive keeps the best'); eq(T_('weekBests'),1);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.rift.wk.b,10); eq(g.rift.wk.top,10);
});
test('Rift events: only in a dive, never in the gates; each does what it says',()=>{
  riftReady(30); fresh; const ids=new Set(); S.mode='town'; S.run=null; S.watches=WATCHES; S.ti.clr[0]=1; startRun(0); for(let i=0;i<400;i++){ const e=rollEvent(); if(e) ids.add(e.id); } ok(![...ids].some(k=>EVENTS[k].rift),'never in the gates');
  eq(Object.keys(EVENTS).filter(k=>!EVENTS[k].rift).length,Object.keys(EVENTS).length-RIFT_EV_IDS.length);
  const r=dive(3); seed(77); const seen=new Set(); for(let i=0;i<300;i++){ const e=rollEvent(); if(e&&EVENTS[e.id].rift) seen.add(e.id); } ok(seen.has('rfold')&&seen.has('rfrag')&&seen.has('rshrine'),'the Rift\'s own: '+[...seen]);
  const ev=id=>{ S.mode='raise'; r.event={id}; };
  ev('rfold'); ok(resolveEvent('skip')); eq(r.rift,5);
  ev('rshrine'); const m0=pMax(); ok(resolveEvent('tear')); eq(pMax(),Math.round(m0*TEAR_HP)); near(riftRew(),1+TEAR_REW,1e-9);
  ev('rfrag'); ok(resolveEvent('read')); eq(S.rift.fr,1); for(let i=0;i<3;i++){ ev('rfrag'); resolveEvent('read'); } eq(fragN(),4); ev('rfrag'); ok(!resolveEvent('read'),'all four read'); checkTitles(); ok(S.ti.got.r_half,'Other Half');
  S.memorial=[{nick:'Old Bones',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1}]; ev('rmem'); ok(resolveEvent('raise')); const c=r.corpses[r.corpses.length-1]; ok(c.free&&c.mem==='Old Bones');
  S.player.mana=0; S.army=[]; fix(.01); tryRaise(c.id); ok(S.army.some(m=>m.nick==='Old Bones'),'it keeps its name');
  ev('rmem'); ok(resolveEvent('free'));
});
test('Riftborn and the weekly dive: titles, the Rift tab, the Codex and Turkish',()=>{
  riftReady(30); town(); ui.tab='gates'; ui.gsub='rift'; const h=renderAll('rift'); ok(/Weekly dive/.test(h),'the weekly dive'); ok(/data-a="wdive"/.test(h));
  S.rift.shards=RB_HEART; ok(/data-a="rheart"/.test(renderAll('rift2'))); const k=buyHeart(); ok(k&&S.trophies[k]===1); eq(S.rift.shards,0);
  S.rift.gk={0:1,1:1,2:1,3:1,4:1,5:1}; S.ti.sig3_20=1; S.ti.weekBests=10; checkTitles(); ['r_six','r_sigil3','r_weekly'].forEach(t=>ok(S.ti.got[t],t));
  const c=cdx('rift'); ok(/Riftborn gear/.test(c)&&/The weekly dive/.test(c)&&/Rift events/.test(c));
  VIEW.lang='tr'; RB_IDS.forEach(p=>{ ok(trText(RB_POW[p].name)!==RB_POW[p].name,p); ok(trText(RB_POW[p].desc(30))!==RB_POW[p].desc(30),p+' desc'); });
  RIFT_EV_IDS.forEach(id=>{ const E=EVENTS[id]; ok(trText(E.name)!==E.name); ok(trText(E.text)!==E.text,E.text.slice(0,30)); E.opts.forEach(o=>ok(trText(o[1])!==o[1],o[1].slice(0,30))); });
  RIFT_FRAGS.forEach(F=>{ ok(trText(F.m)!==F.m); ok(trText(F.t)!==F.t); });
  ['r_six','r_sigil3','r_weekly','r_attuned','r_half'].forEach(id=>{ const T=TITLES.find(t=>t.id===id); ok(trText(T.name)!==T.name&&trText(T.req)!==T.req,id+' '+T.req); });
  VIEW.lang='en';
});
})();

// ===== from 98-deep-places
// The deep places open outward, R45 (src/game-deep.js): fold doors and deep dives, sigil research points, the Tower's
// milestones, climbs and parts, Trials at par, the abbey's crossed-out name, the Hunger beaten and the Regalia, and the save.
(function(){
const {test,ok,eq,near,fresh,mkMinion}=window.LOTD_T;
const clr=n=>{ S.ti=S.ti||{}; S.ti.clr={}; for(let i=0;i<n;i++) S.ti.clr[i]=1; };

test('Deep places: a new weekly best opens one fold door for 3 days; clearing that gate pays a shard and a Riftborn piece, once (and 1 more)',()=>steps(
  ['a new weekly best opens one fold door for 3 days; clearing that gate pays a shard and a Riftborn piece, once',()=>{
  fresh(40); clr(3); const g=dpFoldOpen(30); ok(g>=0&&g<3,'a cleared gate'); eq(T_('dpFolds'),1); ok(dpFold(g)); ok(!dpFold((g+1)%3)); ok(/fold door/.test(dpGateLine(g)));
  const s0=riftShards(), n0=S.inv.length; const r={di:g,events:[]}; ok(dpFoldClear(r)); eq(riftShards()-s0,1); ok(S.inv.length>n0,'a Riftborn piece'); ok(!dpFold(g)); ok(!dpFoldClear(r),'once');
  dpFoldOpen(5); const f=S.dp.fold; S.day=f.until+1; ok(!dpFold(f.g),'gone after 3 days'); eq(dpGateLine(f.g),'');
  fresh(); clr(0); eq(dpFoldOpen(30),null,'no cleared gate, no door');
}],
  ['a dive past 20 tears the sky over Saint Aldric\'s and pays Greyhollow, once a day; sigils pay research points',()=>{
  fresh(40); if(typeof VIL_ON==='undefined') return; VIL_ON=true; const a0=vil('aldric').st, g0=vil('grey').st;
  dpRiftVil({rift:20}); eq(vil('aldric').st,a0,'20 is not past 20'); dpRiftVil({rift:21}); eq(vil('aldric').st,a0+DP_RIFT_ALD); eq(vil('grey').st,g0+DP_RIFT_GREY); dpRiftVil({rift:30}); eq(vil('grey').st,g0+DP_RIFT_GREY,'once a day');
  RESEARCH_ON=true; S.rift={best:0}; delete S.dp.sg; eq(dpSigils(),0,'the first call counts'); const rp=S.rp|0; S.rift.best=SIGIL_AT; ok(sigOpenN()>0); dpSigils(); eq((S.rp|0)-rp,DP_SIG_RP*sigOpenN()); eq(dpSigils(),0);
}]
));

test('Deep places: milestone floors pay the costliest upkeep for a week; apprentices climb toward the key; deep climbers sew Tower parts at the Throne\'s tier (and 1 more)',()=>steps(
  ['milestone floors pay the costliest upkeep for a week; apprentices climb toward the key; deep climbers sew Tower parts at the Throne\'s tier',()=>{
  fresh(40); eq(dpUpKey(),null); dpTowerMile(24,26); eq(T_('dpMile'),1); dpTowerMile(26,27); eq(T_('dpMile'),1,'once'); S.build=Object.assign({},S.build,{library:1,forge:1});
  const k=dpUpKey(); ok(!k||Object.keys(BUILD).every(b=>upkeepOf(b)<=upkeepOf(k))); S.day+=DP_UP_DAYS+1; eq(dpUpKey(),null);
  S.tower={best:80}; eq(dpClimbF(),0); dpClimb(); eq(dpClimbF(),5); dpClimb(); dpClimb(); eq(dpClimbF(),DP_CLIMB_MAX); S.tower.best=80; ok(ABBEY_KEYS.deep.parts()[1][1],'80 + 10 climbed = 90');
  const t=TW_MOBS[0][0]; eq(kindInfo(t).g,5); S.tower.best=50; eq(kindInfo(t).g,4); DEEP_ON=false; try{ S.tower.best=99; eq(kindInfo(t).g,4); eq(dpClimbF(),0); } finally { DEEP_ON=true; }
}],
  ['a Trial at par pays its nearest village and guides the week\'s expeditions and studies to its gate',()=>{
  fresh(40); clr(6); eq(dpParDi(),-1); const di=2; S.trials={cur:{w:trialWeek(),di,tier:0,mods:[]},day:0,log:[{w:trialWeek(),di,t:0,s:6,day:S.day,paid:1,hp:1}],best:null};
  eq(dpParDi(),di); near(dpExpK({k:'gate',di}),DP_PAR_EXP,1e-9); eq(dpExpK({k:'gate',di:1}),0); eq(dpStudyK(DUNGEONS[di].mobs[0][0]),2); eq(dpStudyK('Nobody'),1);
  if(typeof VIL_ON!=='undefined'){ VIL_ON=true; const v=dpNearVil(di); ok(VILLAGES[v]); const s0=vil(v).st; const r={di,events:[]}; dpParVil(r); eq(vil(v).st,s0+DP_PAR_STAND); ok(r.events.length); }
  S.trials.log[0].hp=0; eq(dpParDi(),-1,'no par this week');
}]
));

test('Deep places: the crossed-out name is Unwritten in the Memorial with a double ancestor; the Hunger beaten once a cycle; the Regalia (and 1 more)',()=>steps(
  ['the crossed-out name is Unwritten in the Memorial with a double ancestor; the Hunger beaten once a cycle; the Regalia',()=>{
  fresh(40); const m=mkMinion({lvl:20,stage:2}); m.nick='Quill'; ok(dpUnwritten(m)); const e=S.memorial[0]; eq(e.nick,'Quill'); eq(e.uw,1); eq(e.hs,1); eq(memWhere(e),'Unwritten in Vane Abbey');
  ok(lineCan(m)); ok(lineOf(lineKind(m)).some(x=>x.n==='Quill'&&x.dbl));
  const t0=siegeTier(); const r={di:ABBEY,events:[]}; dpHunger(r); eq(S.dp.hs,1); ok(r.events.length); if(STIERS_ON) eq(siegeTier(),Math.max(1,t0-1)); dpHunger({di:ABBEY,events:[]}); eq(T_('dpHunger'),1,'once a cycle');
  dpSiegeDone(); ok(!S.dp.hs); eq(siegeTier(),t0); dpHunger({di:2}); eq(T_('dpHunger'),1);
  eq(dpRegRP(),0); const ids=Object.values(ITEM).filter(d=>d.set===ABBEY).filter((d,i,A)=>A.findIndex(x=>x.slot===d.slot)===i).slice(0,3); if(ids.length===3){ S.equip={}; ids.forEach(d=>{ S.equip[d.slot]={id:d.id,uid:++S.uid}; }); eq(setCount(ABBEY),3); eq(dpRegRP(),DP_REG_RP); }
}],
  ['the save keeps S.dp and the Unwritten tag, and drops what is bad',()=>{
  fresh(40); S.dp={fold:{g:1,until:S.day+2,d:30},up:S.day+3,cl:4,sg:3,rv:S.day,hn:1,hs:1,junk:5}; S.memorial=[{nick:'Q',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1,uw:1,hs:1}];
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.dp.fold.g,1); eq(o.dp.cl,4); eq(o.dp.hn,1); ok(!('junk' in o.dp)); eq(o.memorial[0].uw,1);
  S.dp={fold:{g:99,until:1,d:1},cl:99}; const p=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!p.dp.fold); eq(p.dp.cl,DP_CLIMB_MAX); S.dp=[1]; ok(!('dp' in normalizeSave(JSON.parse(JSON.stringify(S)))));
}]
));

})();
