// ===== from 01-data
// Data tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Data: every gate has 8 enemies (the abbey 7) with known roles and a reaper boss; enemy names are unique across gates and the Tower (and 3 more)',()=>steps(
  ['every gate has 8 enemies (the abbey 7) with known roles and a reaper boss',()=>{
  eq(DUNGEONS.length,7); eq(GATE_N,6); eq(ABBEY,6);
  DUNGEONS.forEach((D,i)=>{ eq(D.mobs.length,i===ABBEY?7:8,D.name); D.mobs.forEach(m=>{ ok(ROLES[m[1]],m[0]+' role'); ok(m[2]>0&&m[3]>0,m[0]+' factors'); }); eq(D.boss[1],'reaper',D.name+' boss role');
    if(i===ABBEY){ eq(D.mobs.filter(m=>m[1]==='mender').length,1,'the abbey: one mender'); eq(D.mobs.filter(m=>m[1]==='reaper').length,2,'and two reapers'); return; }
    eq(D.mobs.filter(m=>m[1]==='mender').length,2,D.name+' menders'); ok(ARMED.has(D.mobs[6][0]),D.name+' gear-bearer'); });
}],
  ['enemy names are unique across gates and the Tower',()=>{ const a=allNames(); eq(new Set(a).size,a.length); }],
  ['71 items, each with a slot, tier and real stats',()=>{
  eq(Object.keys(ITEM).length,71);
  for(const d of Object.values(ITEM)){ ok(SLOTS[d.slot],d.id+' slot'); ok(d.tier>=0&&d.tier<TIERS.length,d.id+' tier'); ok(d.name&&!BAD_TEXT.test(d.name),d.id+' name');
    for(const k in d.stats){ ok(STATL[k],d.id+' unknown stat '+k); finite(d.stats[k],d.id+'.'+k); ok(d.stats[k]>=0,d.id+'.'+k+' negative'); }
    ok(Object.values(d.stats).some(v=>v>0),d.id+' has no stats'); if(d.flag) ok(FLAGS[d.flag],d.id+' flag text'); }
}],
  ['item stats grow with each gate set',()=>{ for(const k of KINDS) for(let s=1;s<7;s++){ const a=ITEM[(s-1)+'-'+k].stats, b=ITEM[s+'-'+k].stats; const sum=o=>Object.values(o).reduce((x,y)=>x+y,0); ok(sum(b)>sum(a),k+' set '+s); } }],
  ['every gate enemy has a signature item from its own gate',()=>{
  DUNGEONS.forEach((D,i)=>D.mobs.forEach(m=>{ const id=SIG[m[0]]; ok(id&&ITEM[id],m[0]+' has no signature'); eq(ITEM[id].set,i,m[0]+' signature set'); }));
}]
));

test('Data: every enemy has a trophy, and boss hearts are worth more; every enemy, item and the player has an icon (and 3 more)',()=>steps(
  ['every enemy has a trophy, and boss hearts are worth more',()=>{
  DUNGEONS.forEach(D=>{ D.mobs.forEach(m=>ok(TROPHY[m[0]],m[0])); ok(TROPHY['b:'+D.boss[0]],D.boss[0]); ok(TROPHY['b:'+D.boss[0]].value>TROPHY[D.mobs[0][0]].value); });
  TW_MOBS.forEach(m=>ok(TROPHY['t:'+m[0]],m[0])); TW_BOSS.forEach(n=>ok(TROPHY['b:'+n],n));
  for(const k in TROPHY){ ok(TROPHY[k].value>0,k); ok(!BAD_TEXT.test(TROPHY[k].name),k); }
}],
  ['every enemy, item and the player has an icon',()=>{
  const miss=allNames().filter(n=>!IC[n]).concat(Object.values(ITEM).map(iglyph).filter(k=>!IC[k]));
  ['Necromancer','?','_'].forEach(k=>{ if(!IC[k]) miss.push(k); });
  eq(miss.length,0,'missing icons: '+miss.join(', '));
}],
  ['titles, skills, tips and boss moves have unique ids and readable text',()=>{
  const ids=a=>a.map(x=>x.id); const uniq=(a,n)=>eq(new Set(a).size,a.length,n+' ids');
  uniq(ids(TITLES),'title'); uniq(ids(SKILLS),'skill'); uniq(ids(TIPS),'tip');
  eq(SKILLS.length,20); SKILLS.forEach(s=>{ for(let r=1;r<=SK_MAX;r++) ok(!BAD_TEXT.test(s.desc(r)),s.id+' rank '+r); if(s.type==='active') ok(s.cost>0&&s.cd>0,s.id+' cost/cd'); });
  GATE_ABIL.forEach(a=>ok(BOSS_ABIL[a],a)); TITLES.forEach(t=>ok(t.name&&t.req&&!BAD_TEXT.test(t.req),t.id));
}],
  ['tier weights add up to 100',()=>{ TIER_W.forEach((r,i)=>eq(r.reduce((a,b)=>a+b,0),100,'row '+i)); }],
  ['difficulty tables have one entry per gate',()=>{ [DIFF.gate,DIFF.armor,DIFF.foeAtk,SAFE,REC_BASE,REC_AT,TIER_W,UQ,TM,SET_TIER,NAMES,GATE_RES,GATE_HITS,SET_NAMES,SET_BONUS,TROPHY_VAL,SET_PRICE,RANKS,RK].forEach((a,i)=>eq(a.length,7,'table '+i)); DIFF.armor.forEach(a=>ok(a>=0&&a<1)); for(let i=1;i<7;i++) ok(SAFE[i]>SAFE[i-1]&&RK[i].unlock>RK[i-1].unlock); }]
));

})();

// ===== from 02-player-stats
// Player Stats tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Stats: a new game starts at level 1 with 3 points, full HP and mana; spending points raises the right numbers and current HP/mana (and 3 more)',()=>steps(
  ['a new game starts at level 1 with 3 points, full HP and mana',()=>{
  const P=S.player; eq(P.lvl,1); eq(P.pts,3); eq(P.sp,0); eq(P.stats.strength,4); eq(P.stats.constitution,4); eq(P.stats.intelligence,4); eq(P.stats.will,4);
  eq(pMax(),48); eq(P.hp,pMax()); eq(P.mana,pMana()); eq(pAtk(),13); eq(S.watches,WATCHES); eq(S.gold,0); eq(S.day,1);
}],
  ['spending points raises the right numbers and current HP/mana',()=>{
  const P=S.player, h=pMax(), m=pMana(), a=pAtk();
  alloc('constitution'); eq(pMax(),h+CON_HP); eq(P.hp,h+CON_HP); eq(CON_HP,5);
  alloc('intelligence'); eq(pMana(),m+6); eq(P.mana,m+6);
  alloc('strength'); eq(pAtk(),Math.round(a+2.2)); eq(P.pts,0);
  alloc('will'); eq(P.stats.will,4,'no points left');
}],
  ['points cannot be spent in battle',()=>{ S.player.pts=3; arena([foe()]); alloc('strength'); eq(S.player.stats.strength,4); eq(S.player.pts,3); }],
  ['a point never lifts HP or mana above a scaled max (bug found by the fuzzer)',()=>{
  const P=S.player; P.pts=20; P.debuff=true; P.skills.bonearmor=3; P.hp=pMax(); for(let i=0;i<6;i++){ const h=pMax(), hp=P.hp; alloc('constitution'); ok(P.hp<=pMax(),'HP above max'); eq(P.hp,hp+(pMax()-h)); }
  checkTitles(); S.ti.got.t50=1; wearTitle('t50'); P.mana=pMana(); for(let i=0;i<6;i++){ alloc('intelligence'); ok(P.mana<=pMana(),'mana above max'); eq(P.mana,pMana()); }
  const m=mkMinion({lvl:5}), mh=m.maxHp; alloc('will'); alloc('will'); ok(m.maxHp>mh,'Will reaches the army'); alloc('bogus'); eq(P.stats.bogus,undefined);
}],
  ['gear adds to stats, an old saved dawn debuff no longer cuts HP, Bone Armor adds 6% per rank',()=>{
  const base=pMax(); wear('0-aa'); eq(pMax(),base+ITEM['0-aa'].stats.hp); S.equip.armor=null;
  S.player.debuff=true; eq(pMax(),base); delete S.player.debuff;
  S.player.skills.bonearmor=3; eq(pMax(),Math.round(base*1.18));
}]
));

test('Stats: army slots grow with Will (one per 2.5) and level (one per 4), capped at 12',()=>{
  eq(slots(),2); S.player.stats.will=9; eq(slots(),4); S.player.lvl=10; eq(slots(),6); S.player.stats.will=99; eq(slots(),ARMY_CAP); eq(ARMY_CAP,10);
});
test('Stats: Strength adds crit and armor piercing, Constitution damage reduction and healing, Intelligence skill damage, each capped; Strength and Intelligence raise minion attack, Constitution minion HP (and 1 more)',()=>steps(
  ['Strength adds crit and armor piercing, Constitution damage reduction and healing, Intelligence skill damage, each capped; Strength and Intelligence raise minion attack, Constitution minion HP',()=>{
  const P=S.player, st=P.stats;
  st.strength=10; near(critChance(),.15,1e-9); eq(strPen(),.05); st.strength=11; eq(strPen(),.05,'one percent per 2 points'); st.strength=200; eq(strCrit(),STR_CRIT_CAP); eq(strPen(),STR_PEN_CAP/100);
  st.constitution=10; near(conDr(),2.5,1e-9); near(conHeal(),15,1e-9); st.constitution=200; eq(conDr(),CON_DR_CAP); eq(conHeal(),CON_HEAL_CAP); eq(pDr(),Math.min(DR_CAP,xb('drp')+CON_DR_CAP));
  st.intelligence=20; near(skMul(),1.4,1e-9); st.intelligence=4; eq(pSiph(),Math.round(6+4*2.8+P.lvl)); eq(pWard(),Math.round(10+12+P.lvl*1.5));
  st.strength=4; st.constitution=0; arena([foe({hp:999})]); const hp0=P.hp; P.hp=10; hurtAlly(P,100); eq(P.hp,0,'no Constitution: full damage'); P.hp=hp0;
  st.constitution=10; P.hp=500; hurtAlly(P,100); eq(P.hp,500-Math.round(100*(1-pDr()/100)),'Constitution cuts damage taken');
  P.hp=1; const h=healAlly(P,20); eq(h,Math.round(20*1.15),'+15% healing received');
  st.strength=10; st.intelligence=10; near(statMinion(),10*STR_MINION+10*INT_MINION,1e-9); const m=mkMinion({lvl:5}), a0=m.atk; st.strength=30; syncMinion(m); ok(m.atk>a0,'Strength reaches the army');
  st.strength=0; st.intelligence=0; syncMinion(m); const a1=m.atk; st.intelligence=50; syncMinion(m); near(m.atk/a1,1+50*INT_MINION/100,.1,'Intelligence: minion attack');
  st.constitution=0; syncMinion(m); const h0=m.maxHp; st.constitution=40; eq(conMinion(),40*CON_MINION); syncMinion(m); near(m.maxHp/h0,1+40*CON_MINION/100,.05,'Constitution: minion max HP'); ok(m.hp<=m.maxHp);
  st.constitution=-5; eq(conMinion(),0,'never below zero');
}],
  ['rank letter follows level',()=>{ [[1,0],[4,1],[8,2],[12,3],[17,4],[23,5],[60,5]].forEach(([l,r])=>{ S.player.lvl=l; eq(pRankI(),r,'level '+l); }); }]
));

})();

// ===== from 03-xp-and-levels
// Xp And Levels tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('XP: the curve rises every level; leveling gives 3 stat points, 1 skill point and refills HP/mana; a big gain rolls over several levels (and 2 more)',()=>steps(
  ['the curve rises every level',()=>{ eq(need(1),64); for(let l=1;l<80;l++) ok(need(l+1)>need(l)); }],
  ['leveling gives 3 stat points, 1 skill point and refills HP/mana',()=>{
  const P=S.player; P.hp=1; P.mana=0; const ups=addXp(need(1)); eq(ups,1); eq(P.lvl,2); eq(P.xp,0); eq(P.pts,6); eq(P.sp,1); eq(P.hp,pMax()); eq(P.mana,pMana());
}],
  ['a big gain rolls over several levels',()=>{ const P=S.player; let t=0; for(let l=1;l<6;l++) t+=need(l); const ups=addXp(t+5); eq(ups,5); eq(P.lvl,6); eq(P.xp,5); eq(P.sp,5); }],
  ['a new skill unlocking is announced',()=>{ addXp(need(1)); ok(S.notices.some(n=>/Bone Spear/.test(n.m)),'level 2 names Bone Spear'); }],
  ['minions level up to your level + 2 and no further',()=>{
  const m=mkMinion({}); minionXp(m,1e7); eq(m.lvl,3); ok(m.xp<mneed(3)); eq(minionXp(m,1e7),0);
}]
));

test('XP: kill XP grows with level, rank, boss, elite, tower floor and NG+',()=>{
  const e=foe({lvl:5}); const b=killXp(e);
  ok(killXp(foe({lvl:6}))>b); ok(killXp(foe({lvl:5,rankI:2}))>b); eq(killXp(foe({lvl:5,boss:true})),Math.round((4+12.5)*2.5));
  ok(killXp(foe({lvl:5,elite:true}))>b); ok(killXp(foe({lvl:5,tw:12}))>b); S.ngp=1; eq(killXp(e),Math.round(16.5*1.25));
});

})();

// ===== from 04-days-and-quests
// Days And Quests tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Days: ending a day with the quest undone costs nothing, cleared gates or not; an old saved dawn debuff is dropped on load (and 3 more)',()=>steps(
  ['ending a day with the quest undone costs nothing, cleared gates or not',()=>{
  const P=S.player; S.ti={clr:{0:1}}; P.xp=40; endDay(); eq(S.day,2); eq(S.watches,WATCHES); eq(P.xp,40); ok(!P.debuff); eq(P.hp,pMax()); eq(pMax(),48);
}],
  ['an old saved dawn debuff is dropped on load',()=>{ const g=JSON.parse(JSON.stringify(S)); g.player.debuff=true; ok(!('debuff' in normalizeSave(g).player)); }],
  ['a finished quest is claimed once for 1 point and 15% of a level',()=>{
  const P=S.player; S.quest={kills:8,rooms:4,clears:1,claimed:false}; ok(questDone());
  eq(QUEST_PTS,1); eq(QUEST_XP,.15); claimQuest(); eq(P.pts,3+QUEST_PTS); eq(P.xp,Math.round(need(1)*QUEST_XP)); eq(S.ti.claims,1); ok(S.quest.claimed); ok(/\+1 stat point and/.test(S.notices[0].m));
  claimQuest(); eq(P.pts,3+QUEST_PTS,'second claim gives nothing'); eq(S.ti.claims,1);
}],
  ['an unclaimed finished quest is claimed when the day ends',()=>{ S.quest={kills:9,rooms:5,clears:1,claimed:false}; endDay(); eq(S.ti.claims,1); ok(!S.player.debuff); }],
  ['the daily quest counts cleared rooms (gate rooms and Tower floors), and old saves migrate',()=>{
  eq(QUEST.rooms,4); eq(S.quest.rooms,0); wonRoom(0); eq(S.quest.rooms,1); returnTown(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(S.quest.rooms,2,'a Tower floor counts');
  returnTown(); const c=corpse({}); raiseScene([c],20); fix(0); tryRaise(c.id); eq(S.quest.raises,undefined,'raising no longer feeds the quest'); returnTown();
  ok(/Clear rooms/.test(renderAll('quest')));
  const g=normalizeSave({v:2,player:{lvl:3},quest:{kills:5,raises:2,clears:0,claimed:false}}); eq(g.quest.rooms,0); eq('raises' in g.quest,false); eq(g.quest.kills,5);
}]
));

test('Days: the quest panel says an unfinished quest simply lapses; finishing still pays; an unfinished quest cannot be claimed (and 3 more)',()=>steps(
  ['the quest panel says an unfinished quest simply lapses; finishing still pays',()=>{
  const P=S.player; P.xp=40; S.ti={clr:{0:1}}; let h=renderAll('quest'); ok(/Unfinished at dawn, it simply lapses./.test(h)); ok(!/Penalty/.test(h));
  endDay(); eq(P.xp,40,'no XP lost'); ok(!S.notices.some(n=>/Penalty/.test(n.m)));
  S.quest={kills:8,rooms:4,clears:1,claimed:false}; endDay(); eq(S.ti.claims,1,'finishing still pays');
}],
  ['an unfinished quest cannot be claimed',()=>{ S.quest={kills:8,rooms:3,clears:1,claimed:false}; claimQuest(); ok(!S.quest.claimed); eq(S.player.pts,3); }],
  ['resting skips to the next day, only from town',()=>{ restDay(); eq(S.day,2); arena([foe()]); restDay(); eq(S.day,2); }],
  ['the third watch ends the day when you walk back into town',()=>{
  for(let i=0;i<WATCHES;i++){ startRun(0); ok(S.mode==='battle','run '+i); flee(); }
  eq(S.day,2); eq(S.watches,WATCHES); eq(S.runs,3);
}],
  ['no runs without a watch left',()=>{ S.watches=0; startRun(0); eq(S.mode,'town'); }]
));

})();

// ===== from 05-enemies-and-rooms
// Enemies And Rooms tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Enemies: stats grow with level and gate; bosses and elites are tougher; rooms hold 2, then 3, then 3-4 foes, and the last room has the boss (and 3 more)',()=>steps(
  ['stats grow with level and gate; bosses and elites are tougher',()=>{
  const a=mobStats(0,1,1,1); ok(mobStats(0,5,1,1).hp>a.hp); ok(mobStats(1,1,1,1).atk>a.atk);
  const b=mobStats(0,1,1,1,true); near(b.hp/a.hp,3.2,.1); const e=mobStats(0,1,1,1,false,true); near(e.hp/a.hp,1.5,.1);
}],
  ['rooms hold 2, then 3, then 3-4 foes, and the last room has the boss',()=>{
  startRun(0); const r=S.run; eq(r.enemies.length,2);
  r.room=1; spawnRoom(); eq(r.enemies.length,3);
  r.room=2; spawnRoom(); ok(r.enemies.length>=3&&r.enemies.length<=4);
  r.room=3; spawnRoom(); ok(r.enemies[0].boss); eq(r.enemies[0].name,'The Rat King'); eq(r.enemies.length,3); eq(r.enemies[0].abil,'swarm');
}],
  ['a room never holds two menders',()=>{
  setLvl(30); for(let di=0;di<6;di++){ S.watches=3; startRun(di); for(let i=0;i<150;i++){ S.run.room=i%4; spawnRoom(); ok(S.run.enemies.filter(e=>e.role==='mender').length<=1,'gate '+di); } S.run=null; S.mode='town'; }
}],
  ['elites get a prefix and every foe gets an id, level and HP',()=>{
  setLvl(30); let elites=0; for(let i=0;i<300;i++){ const e=makeEnemy(i%6,5,false); if(e.elite){ elites++; ok(ELITE.some(p=>e.name.startsWith(p+' '))); } ok(e.id&&e.hp>0&&e.atk>0&&e.hp===e.maxHp); }
  ok(elites>10&&elites<60,'about 10% elites, got '+elites);
}],
  ['foe armor and attack follow the gate tables',()=>{
  eq(foeArmor(),0,'no armor in town'); setLvl(30);
  for(let di=0;di<6;di++){ S.watches=3; startRun(di); eq(foeArmor(),DIFF.armor[di]); near(dmgMul(),1-DIFF.armor[di],1e-9); S.run=null; S.mode='town'; }
}]
));

test('Enemies: New Game+ adds 15% HP and attack per ascension level; gates stay locked below their level',()=>steps(
  ['New Game+ adds 15% HP and attack per ascension level',()=>{
  const a=foe({hp:100,atk:10}); S.ngp=1; foeScale([a],1); eq(a.maxHp,115); eq(a.hp,115); eq(a.atk,Math.round(10*1.15));
  S.ngp=0; const b=foe({hp:100,atk:10}); foeScale([b],2); eq(b.hp,100); eq(b.atk,20);
}],
  ['gates stay locked below their level',()=>{ startRun(1); eq(S.mode,'town'); setLvl(4); startRun(1); eq(S.mode,'battle'); eq(S.run.di,1); }]
));

})();
