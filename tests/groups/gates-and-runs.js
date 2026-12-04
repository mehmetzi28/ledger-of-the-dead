// ===== from 25-events
// Events tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Events: rolled after some gate rooms, never after the last room or in the Tower; the blood shrine trades 20% max HP for 15% more damage this gate (and 1 more)',()=>steps(
  ['rolled after some gate rooms, never after the last room or in the Tower',()=>{
  arena([foe({hp:0,dead:true})]); fix(0); roomWon(); ok(S.run.event,'event after room 1'); ok(EVENTS[S.run.event.id]);
  descend(); eq(S.run.event,null,'gone when you move on'); S.run.room=3; S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(S.run.event,null,'not after the boss');
  fresh(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); S.run.enemies=[foe({hp:0,dead:true})]; fix(0); roomWon(); eq(S.run.event,null,'not in the Tower');
  fresh(); seed(31); let n=0; for(let i=0;i<1000;i++){ S.mode='town'; S.run=null; S.watches=3; startRun(0); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); if(S.run.event) n++; } near(n/1000,EVENT_CHANCE,.04);
}],
  ['the blood shrine trades 20% max HP for 15% more damage this gate',()=>{
  const r=eventScene('shrine'); const P=S.player; P.hp=pMax(); const m=dmgMul(); ok(resolveEvent('bleed')); eq(P.hp,pMax()-Math.round(pMax()*.2)); ok(r.bless); near(dmgMul(),m*1.15,1e-9); ok(r.event.done);
  ok(!resolveEvent('bleed'),'only once'); descend(); near(dmgMul(),m*1.15,1e-9,'lasts all gate'); flee(); eq(foeArmor(),0);
  eventScene('shrine'); S.player.hp=1; ok(!resolveEvent('bleed'),'no blood to spare'); ok(!S.run.bless);
}],
  ['the pedlar sells a potion at half price',()=>{
  eventScene('pedlar'); const ev=S.run.event; S.gold=0; ok(!resolveEvent('buy'),'too poor'); S.gold=100; ok(resolveEvent('buy')); eq(S.belt.hp,1); eq(S.gold,100-ev.price); eq(ev.price,Math.ceil(POTIONS.hp.price()/2));
  eventScene('pedlar'); S.belt.hp=BELT_MAX; S.gold=100; ok(!resolveEvent('buy'),'belt full'); ok(resolveEvent('pass')); eq(S.gold,100);
}]
));

test('Events: a coffer holds gold and gear, or a trap that never kills; a straggler can be raised for free or finished for XP (and 1 more)',()=>steps(
  ['a coffer holds gold and gear, or a trap that never kills',()=>{
  eventScene('coffer'); fix(0); const g=S.gold; ok(resolveEvent('open')); ok(S.gold>g); eq(S.run.spoils.length,1); ok(/Inside/.test(S.run.event.done));
  eventScene('coffer'); fix(.99); S.player.hp=pMax(); ok(resolveEvent('open')); eq(S.player.hp,pMax()-Math.round(pMax()*.25));
  eventScene('coffer'); fix(.99); S.player.hp=3; resolveEvent('open'); eq(S.player.hp,1,'the trap leaves you at 1 HP at worst');
}],
  ['a straggler can be raised for free or finished for XP',()=>{
  eventScene('straggler',3); const n=S.run.corpses.length; fix(.5); ok(resolveEvent('raise')); const c=S.run.corpses[n]; ok(c&&c.free); eq(raiseCost(c),0); eq(raiseChance(c),raiseChance(Object.assign({},c,{free:false}))+STRAGGLER_BONUS);
  S.player.mana=0; fix(0); tryRaise(c.id); eq(S.army.length,1,'raised with no mana');
  eventScene('straggler',3); const xp=S.player.xp, lv=S.player.lvl; ok(resolveEvent('finish')); ok(S.player.xp>xp||S.player.lvl>lv); ok(/XP/.test(S.run.event.done));
}],
  ['only on the raise screen, and unknown choices do nothing',()=>{ const r=eventScene('coffer'); ok(!resolveEvent('dance')); ok(!r.event.done); S.mode='battle'; ok(!resolveEvent('open')); S.mode='raise'; r.event=null; ok(!resolveEvent('pass')); }]
));

})();

// ===== from 26-cursed-gates
// Cursed Gates tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Curses: none until you clear a gate; then one cleared gate is cursed all day; never on a gate you are too low for (and 2 more)',()=>steps(
  ['none until you clear a gate; then one cleared gate is cursed all day',()=>{
  eq(dayMod().gi,-1); eq(gateMod(0),null); S.ti={clr:{0:1}}; eq(dayMod().gi,-1,'already decided for today'); endDay(); const m=dayMod(); eq(m.gi,0); ok(MODS[m.id]); eq(gateMod(0),m.id);
  const again=dayMod(); ok(again===m,'same all day'); setLvl(30); S.ti.clr={0:1,1:1,5:1}; seed(3); const seen=new Set(); for(let d=0;d<60;d++){ S.day++; seen.add(dayMod().gi); } ok([...seen].every(g=>[0,1,5].includes(g))); eq(seen.size,3);
}],
  ['never on a gate you are too low for',()=>{ S.ti={clr:{0:1,3:1}}; setLvl(5); for(let d=0;d<40;d++){ S.day++; ok(dayMod().gi!==3); } }],
  ['Horde adds a foe to every room, Bulwark adds 30% HP, Fury 25% attack',()=>{
  cursedRun('horde'); eq(S.run.enemies.length,3); S.run.room=3; spawnRoom(); eq(S.run.enemies.length,4);
  fresh(); seed(4); startRun(0); const base=S.run.enemies.map(e=>[e.maxHp,e.atk]);
  fresh(); seed(4); S.ti={clr:{0:1}}; S.mod={day:1,gi:0,id:'bulwark'}; startRun(0); S.run.enemies.forEach((e,i)=>{ near(e.maxHp,base[i][0]*1.3*CURSE_FOE,2); near(e.atk,base[i][1]*CURSE_FOE,1); });
  fresh(); seed(4); S.ti={clr:{0:1}}; S.mod={day:1,gi:0,id:'fury'}; startRun(0); S.run.enemies.forEach((e,i)=>{ near(e.maxHp,base[i][0]*CURSE_FOE,1); ok(e.atk>=Math.round(base[i][1]*1.25*CURSE_FOE)-1); });
}],
  ['Drought stops mana coming back at the end of a turn',()=>{ cursedRun('drought'); const t=foe({hp:1e6}); S.run.enemies=[t]; S.run.target=t.id; S.player.mana=0; fix(.5); act('strike'); eq(S.player.mana,3); }]
));

test('Curses: Volatile dead burst on death, soaked by ward, never below 1 HP; cursed runs pay double gold and trophies, more XP and more gear; the Tower is never cursed',()=>steps(
  ['Volatile dead burst on death, soaked by ward, never below 1 HP',()=>{
  cursedRun('volatile'); const a=foe({hp:1,atk:40}), b=foe({hp:1e6}); S.run.enemies=[a,b]; S.run.target=a.id; fix(.5); const P=S.player; P.hp=pMax();
  act('strike'); ok(a.dead); const B=Math.round(Math.min(40*VOLATILE_K,pMax()*VOLATILE_CAP)); eq(P.hp,pMax()-B-1,'the burst (capped by your max HP), and 1 from the other foe');
  const c=foe({hp:1,atk:40}); S.run.enemies.push(c); setTarget(c.id); P.shield=2; P.hp=50; act('strike'); eq(P.hp,50-(B-2)-1); eq(P.shield,0);
  const d=foe({hp:1,atk:400}); S.run.enemies=[d]; S.run.target=d.id; P.hp=3; act('strike'); eq(P.hp,1,'a burst alone never kills'); eq(S.mode,'raise');
}],
  ['cursed runs pay double gold and trophies, more XP and more gear',()=>{
  const r=cursedRun('fury'); const e=foe({lvl:4}); const x=killXp(e); S.run.mod=null; eq(x,Math.round(killXp(e)*MOD_XP)); S.run.mod='fury';
  fix(.5); killLoot(foe({elite:true}),r); eq(r.troph['Tunnel Rat'],4,'elite trophies doubled');
  seed(6); let n=0; for(let i=0;i<4000;i++) n+=rollDrops(foe({base:'Tunnel Rat',role:'striker'})).length; near(n/4000,.28*MOD_DROP,.03);
}],
  ['the Tower is never cursed',()=>{ setLvl(20); S.ti={clr:{0:1}}; S.mod={day:1,gi:5,id:'horde'}; S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); eq(runMod(),null); eq(S.run.enemies.length,3); }]
));

})();

// ===== from 30-doors
// Doors tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Doors: after a gate room you choose from 2-3 doors, the first always a fight; before the boss only the boss (and 2 more)',()=>steps(
  ['after a gate room you choose from 2-3 doors, the first always a fight; before the boss only the boss',()=>{
  seed(12); for(let i=0;i<200;i++){ S.mode='battle'; const r=wonRoom(i%2); ok(r.doors.length>=2&&r.doors.length<=3); eq(r.doors[0],'fight'); eq(new Set(r.doors).size,r.doors.length); r.doors.forEach(k=>ok(DOORS[k])); fresh(); }
  const r=wonRoom(2); eq(r.doors.join(),'boss'); const b=wonRoom(3); ok(b.cleared); eq(b.doors,null,'none after the boss');
  fresh(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(S.run.doors,null,'not in the Tower');
  fix(0); eq(rollDoors({room:0,rooms:4}).length,3,'never loops even with fixed randomness');
}],
  ['descending with no choice takes the first door; a door that is not offered is refused',()=>{
  const r=wonRoom(0); r.doors=['fight','rest']; ok(!descend('treasure')); eq(S.mode,'raise'); ok(descend()); eq(S.mode,'battle'); eq(r.room,1); eq(r.roomKind,'fight');
}],
  ['an elite room has stronger foes and pays more',()=>{
  seed(9); const r=wonRoom(0); r.doors=['fight','elite']; r.pre=null; seed(9); const keep=JSON.stringify(S); descend('fight'); const plain=r.enemies.map(e=>[e.maxHp,e.atk]);
  S=JSON.parse(keep); seed(9); descend('elite'); S.run.enemies.forEach((e,i)=>{ eq(e.maxHp,Math.round(plain[i][0]*ELITE_ROOM)); });
  seed(6); let n=0; for(let i=0;i<4000;i++) n+=rollDrops(foe({base:'Tunnel Rat',role:'striker'})).length; near(n/4000,.28*ELITE_DROP,.03);
  fix(.5); const a={}; killLoot(foe({lvl:10}),a); S.run.roomKind=null; const b={}; killLoot(foe({lvl:10}),b); eq(a.gold,Math.round(b.gold*ELITE_GOLD));
}]
));

test('Doors: a rest room heals without a fight, then offers doors again; a vault gives gold and gear without a fight; door buttons render and work through clicks',()=>steps(
  ['a rest room heals without a fight, then offers doors again',()=>{
  const r=wonRoom(1); r.doors=['fight','rest']; const P=S.player; P.hp=10; P.mana=0; const m=mkMinion({}); m.hp=1;
  ok(descend('rest')); eq(S.mode,'raise'); eq(r.room,2); eq(r.quiet,'rest'); eq(P.hp,Math.min(pMax(),10+Math.round(pMax()*DIFF.heal)+Math.round(pMax()*REST_HEAL))); ok(m.hp>1);
  eq(r.doors.join(),'boss','next is the boss'); eq(r.corpses.length,0); ok(/rest/.test(r.events[0].m)); renderAll('rest room'); ok(descend()); eq(S.run.enemies[0].boss,true);
}],
  ['a vault gives gold and gear without a fight',()=>{ const r=wonRoom(0); r.doors=['fight','treasure']; const g=S.gold; ok(descend('treasure')); ok(S.gold>g); eq(r.spoils.length,1); eq(r.quiet,'treasure'); ok(r.goldTot>0); renderAll('vault'); }],
  ['door buttons render and work through clicks',()=>{ const r=wonRoom(0); r.doors=['fight','elite','rest']; const h=renderAll('doors'); ok(/data-a="door" data-k="elite"/.test(h)); ACTIONS.door('rest'); eq(r.quiet,'rest'); }]
));

})();

// ===== from 75-door-knowledge
// The Ledger reads the doors: rooms rolled with the doors (r.pre), what a door shows by how well you know the gate
// (src/game-gate-rules.js preRooms, doorSight, doorBoss; src/game-runs.js buildRoom, spawnRoom; src/ui-screens.js doorLore).
(function(){
const {test,ok,eq,near,seed,fresh,foe,arena,renderAll}=window.LOTD_T;
const kills=(name,n)=>{ S.kills=S.kills||{}; S.kills[name]=n; };
const mobs=di=>DUNGEONS[di].mobs.map(m=>m[0]);
function won(room,doors){ fresh(); arena([foe({hp:0,dead:true})]); S.run.room=room; roomWon(); if(doors){ S.run.doors=doors; preRooms(S.run); } return S.run; }
const doorHtml=k=>{ const h=renderAll('doors'), i=h.indexOf('data-k="'+k+'"'); ok(i>=0,'door '+k+' drawn'); return h.slice(i,h.indexOf('</button>',i)); };
const sig=L=>JSON.stringify(L.map(e=>[e.name,e.base,e.role,e.lvl,e.elite,e.aff||null,e.maxHp,e.atk]));

test('Door knowledge: the room behind a fight or elite door is rolled with the doors and is what spawns; the odds of pre-rolled rooms are unchanged (sample)',()=>steps(
  ['the room behind a fight or elite door is rolled with the doors and is what spawns',()=>{
  for(let s=1;s<=30;s++){ seed(s); const r=won(s%2); ok(r.pre&&r.pre.fight,'a fight door has its room');
    for(const k of r.doors.slice()){ if(k!=='fight'&&k!=='elite'){ ok(!(S.run.pre[k]),'no room behind '+k); continue; }
      const want=sig(S.run.pre[k]), keep=JSON.stringify(S); ok(descend(k)); eq(sig(S.run.enemies),want,'door '+k+' seed '+s); eq(S.run.pre,null,'cleared on entry'); S=JSON.parse(keep); } }
  const b=won(2); eq(b.doors.join(),'boss'); eq(b.pre,null,'nothing pre-rolled for the boss');
  const q=won(1,['fight','rest']); ok(descend('rest')); eq(q.doors.join(),'boss'); eq(q.pre,null,'a rest room rolls doors and rooms again');
}],
  ['the odds of pre-rolled rooms are unchanged (sample)',()=>{
  seed(77); let foes=0, el=0, n2=0, cnt=0;
  for(let i=0;i<400;i++){ const r=won(1,['fight','elite']); const L=r.pre.fight; foes+=L.length; el+=L.filter(e=>e.elite).length; n2+=L.length; cnt++;
    const E=r.pre.elite; ok(E.every(e=>e.lvl===RK[0].lv+1),'room 2 level'); }
  near(n2/cnt,3.5,.12,'room 3 holds 3 or 4 foes'); near(el/foes,eliteChance(),.03,'elite share');
  won(0); seed(8); const a=buildRoom(1,'fight'); seed(8); const b=buildRoom(1,'elite'); a.forEach((e,i)=>eq(b[i].maxHp,Math.round(e.maxHp*ELITE_ROOM),'elite door +25% HP'));
}]
));

test('Door knowledge: unstudied shows only the old text; Studied names foes, elite and affix; Known adds rows and levels',()=>{
  seed(5); const r=won(0,['fight','elite']); const ms=mobs(0); ms.forEach(m=>kills(m,0));
  let h=doorHtml('fight'); ok(!h.includes('class="dl"'),'nothing when unstudied'); ok(h.includes(DOORS.fight.desc));
  kills(ms[0],25); h=doorHtml('fight'); ok(!h.includes('class="dl"'),'one kind is not most'); eq(doorSight(0),0);
  kills(ms[1],30); eq(doorSight(0),1); const e=r.pre.fight[0]; Object.assign(e,{elite:true,name:'Frenzied '+e.base,aff:['shielded']});
  h=doorHtml('fight'); ok(h.includes('Behind it')); r.pre.fight.forEach(x=>ok(h.includes(x.name),'names '+x.name)); ok(h.includes('class="df el"')&&h.includes('Shielded'),'elite and affix');
  ok(!/<small>Lv \d+<\/small>/.test(h)&&!h.includes('<small>Front</small>')&&!h.includes('<small>Back</small>'),'no rows or levels yet');
  ok(doorHtml('elite').includes(r.pre.elite[0].name),'the elite door too');
  kills(ms[0],75); eq(doorSight(0),1,'one Known is not most'); kills(ms[1],75); eq(doorSight(0),2); h=doorHtml('fight');
  r.pre.fight.forEach(x=>ok(h.includes('<small>Lv '+x.lvl+'</small>'),'level')); ok(h.includes('<small>'+(rowOf(e)==='f'?'Front':'Back')+'</small>'),'row'); ok(h.includes('title="Elite &middot; Shielded &middot; '),'tooltip detail');
  won(1,['fight','rest']); ok(!doorHtml('rest').includes('class="dl"'),'rest doors unchanged');
});
test('Door knowledge: the boss door names the signature move and its answer once the master is Ledgered (and 1 more)',()=>steps(
  ['the boss door names the signature move and its answer once the master is Ledgered',()=>{
  const r=won(2); const B=DUNGEONS[0].boss[0]; kills(B,34); ok(!doorHtml('boss').includes('class="dl"'),'Mastered is not enough'); eq(doorBoss(0),null);
  kills(B,35); const h=doorHtml('boss'); ok(h.includes('Call the Swarm')&&h.includes('At most '+SUMMON_CAP+' answer it in one fight'),h);
  kills(DUNGEONS[2].boss[0],35); const c=doorBoss(2); eq(c.name,'Cinder Wave · Burning Ground · Ember Lance'); ok(c.tip.includes('Cinder Wave: Ward or freeze it')&&c.tip.includes('Hazard: Smoke'),c.tip);
  kills(DUNGEONS[3].boss[0],35); ok(doorBoss(3).tip.startsWith('Hymn of Silence: Freeze it or Focus-crit it'));
  BOSS_KITS_ON=false; eq(doorBoss(2).name,'Cinder Wave','the single move with the kits off'); eq(doorBoss(2).tip,'Ward or freeze it'); BOSS_KITS_ON=true;
  for(let di=0;di<DUNGEONS.length;di++){ kills(DUNGEONS[di].boss[0],35); const d=doorBoss(di); ok(d&&d.name&&d.tip,'gate '+di); }
}],
  ['saving with pre-rolled doors works, a load ends the run as before, and a run without them still spawns',()=>{
  seed(11); const r=won(0,['fight','elite']); ok(r.pre.elite.length>0); save(); ok(JSON.parse(localStorage.getItem(SAVE_KEY)).run==null,'a save holds no run'); S=null; loadGame();
  eq(S.mode,'town'); eq(S.run,null,'a load ends the run, as before'); S.watches=WATCHES; startRun(0); eq(S.mode,'battle'); ok(S.run.enemies.length>0);
  const o=won(0); delete o.pre; ok(descend('fight'),'a run without pre-rolled rooms still spawns'); ok(S.run.enemies.length>0);
}]
));

test('Door knowledge: drawing the doors uses no randomness and changes no state; Turkish',()=>{
  seed(4); const r=won(0,['fight','elite','rest']); mobs(0).forEach(m=>kills(m,80)); const keep=JSON.stringify(S), R=Math.random;
  Math.random=()=>{ throw new Error('random while drawing doors'); }; let h; try{ h=doorsHTML(); } finally { Math.random=R; }
  ok(h.includes('Behind it')); eq(JSON.stringify(S),keep,'state untouched');
  won(2); kills(DUNGEONS[0].boss[0],35); const k2=JSON.stringify(S); Math.random=()=>{ throw new Error('random while drawing the boss door'); }; try{ h=doorsHTML(); } finally { Math.random=R; }
  ok(h.includes('Call the Swarm')); eq(JSON.stringify(S),k2,'state untouched at the boss door');
  VIEW.lang='tr'; try{ eq(trText('Behind it'),'Ardında'); for(const x of ['Front','Back','Lv 7','Shielded, Vampiric','Ward or freeze it']) ok(trText(x)!==x,'Turkish: '+x);
    eq(trText('Elite · Shielded · Front row · Lv 7'),'Seçkin · Kalkanlı · Ön sıra · Sv 7');
    for(const s of Object.values(DOOR_TIP)) ok(trText(s)!==s,'Turkish: '+s);
  } finally { VIEW.lang='en'; }
});

})();

// ===== from 50-difficulty-and-secrets
// Gate difficulty and secret boss tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Difficulty: Hard opens after a clear, each level after clearing the one below, never past Nightmare (and 1 more)',()=>steps(
  ['Hard opens after a clear, each level after clearing the one below, never past Nightmare',()=>{
  eq(heatMax(0),0,'not cleared'); ok(!setHeat(0,1)); S.ti=S.ti||{}; S.ti.clr={0:1}; eq(heatMax(0),1); ok(setHeat(0,1)); ok(!setHeat(0,2),'Brutal needs a Hard clear');
  S.heatMax={0:1}; eq(heatMax(0),2); S.heatMax={0:3}; eq(heatMax(0),3,'Nightmare is the top'); ok(setHeat(0,3)); eq(heatOf(0),3); ok(setHeat(0,0)); eq(heatOf(0),0);
  arena([foe()]); ok(!setHeat(0,1),'not mid-run');
}],
  ['foes grow and rewards follow; a cursed day stacks x1.5 on foes and x1.3 on rewards',()=>{
  setLvl(5); S.ti=S.ti||{}; S.ti.clr={0:1}; S.mod={day:S.day,gi:3,id:'fury'}; fix(.5);
  S.watches=3; startRun(0); const base=S.run.enemies.map(e=>[e.maxHp,e.atk]); const x0=killXp(foe({lvl:5})); flee();
  S.heatMax={0:1}; ok(setHeat(0,2)); S.watches=3; fix(.5); startRun(0); eq(S.run.heat,2); S.run.enemies.forEach((e,i)=>{ near(e.maxHp,base[i][0]*HEAT[2].foe,1.5,'foe HP x2'); }); near(killXp(foe({lvl:5})),x0*HEAT[2].xp,1.5,'XP x1.7'); flee();
  S.mod={day:S.day,gi:0,id:'fury'}; S.watches=3; fix(.5); startRun(0); near(heatK('foe'),HEAT[2].foe*DAMNED_FOE,1e-9,'damned'); near(heatK('gold'),HEAT[2].gold*DAMNED,1e-9,'rewards unchanged'); ok(/the curse feeds on it/.test(renderAll('damned battle'))); flee();
  ui.tab='gates'; ok(/Cursed and Brutal: the curse feeds on it/.test(renderAll('card')));
}]
));

test('Difficulty: a clear on a level opens the next, and saves keep only sane levels',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clr={0:1}; setHeat(0,1); const r=wonRoom(3); ok(!r.cleared||true); S.run.heat=1; S.run.room=3; S.run.enemies=[foe({hp:0,dead:true})]; S.run.cleared=false; roomWon(); eq(S.heatMax[0],1); eq(heatMax(0),2);
  const g=normalizeSave({v:2,player:{lvl:3},heat:{0:2,9:1,1:'x'},heatMax:{0:7,2:-1}}); eq(JSON.stringify(g.heat),'{"0":2}'); eq(JSON.stringify(g.heatMax),'{"0":3}');
  ui.tab='gates'; S.mode='town'; S.run=null; ok(/data-a="heat" data-k="0\|2"/.test(renderAll('picker')));
});
test('Secrets: a cleared gate very rarely holds its secret master instead of the boss; never before the first clear (and 1 more)',()=>steps(
  ['a cleared gate very rarely holds its secret master instead of the boss; never before the first clear',()=>{
  setLvl(5); S.watches=3; startRun(0); S.run.room=3; fix(0); spawnRoom(); ok(!S.run.enemies[0].secret,'not before a clear'); flee();
  S.ti=S.ti||{}; S.ti.clr={0:1}; S.watches=3; startRun(0); S.run.room=3; fix(.5); spawnRoom(); ok(!S.run.enemies[0].secret,'50% roll: the usual boss'); flee();
  S.watches=3; startRun(0); S.run.room=3; fix(.01); spawnRoom(); const b=S.run.enemies[0]; ok(b.secret); eq(b.name,SECRET[0].name); ok(b.phase2,'second phase from the start');
  ok(S.run.log.some(l=>/not the master you came for/.test(l.m))&&S.run.log.some(l=>/children ate/.test(l.m)));
  const plain=makeEnemy(0,b.lvl,true); ok(b.maxHp>=plain.maxHp*3,'far tougher'); ok(/class="ico r0 boss secret/.test(renderAll('secret')));
}],
  ['slaying one pays four times, leaves two legendaries and a heart, and earns a hidden unique title',()=>{
  setLvl(30); arena([foe()],0); const e=makeSecret(0,5); const x=killXp(e); e.secret=false; const x0=killXp(e); e.secret=true; near(x,x0*SB_REWARD,SB_REWARD,'XP x4');
  fix(.5); const d=rollDrops(e); eq(d.filter(id=>ITEM[id].tier===4).length>=2,true,'two legendaries'); ok(TROPHY['b:'+SECRET[0].name].value>=TROPHY['b:The Rat King'].value*4);
  S.run.enemies=[e]; e.hp=0; checkDeaths(); eq(T_('secret_0'),1); ok(MOMENTS.some(m=>/is slain/.test(m.t))); checkTitles(); ok(S.ti.got.sb0); eq(TITLE.sb0.r,5);
  flee(); S.notices=[]; ui.tab='bes'; ok(renderAll('bestiary').includes(SECRET[0].name),'in the bestiary once met'); S.kills[SECRET[0].name]=0; S.notices=[]; ok(!renderAll('unmet').includes(SECRET[0].name),'hidden before');
}]
));

test('Siphon: pierces a quarter of armor, devours a foe below 30% HP for double, and harvests a Soul (up to five)',()=>{
  const t=foe({hp:10000}); arena([t],3); fix(.5); const P=S.player; P.mana=200; P.stats.constitution=300; P.hp=pMax();
  ok(pierceMul(SIPHON_PIERCE)>dmgMul(),'pierces armor'); act('siphon'); eq(S.run.souls,1);
  t.hp=2000; const before=t.hp, d=Math.round(H(pSiph()*pierceMul(SIPHON_PIERCE))*2*(1-foeRes(t,'shad'))); act('siphon'); eq(before-t.hp,d,'devours'); ok(S.run.log.some(l=>/devours/.test(l.m)));
  for(let i=0;i<6;i++){ P.mana=200; act('siphon'); } eq(S.run.souls,SOUL_MAX,'capped'); const e=foe({elite:true,hp:1}); S.run.souls=0; S.run.enemies.push(e); e.hp=0; checkDeaths(); eq(S.run.souls,1,'an elite gives a Soul');
});
test('Ultimates: open at level 20, chosen in town, cost five Souls and use the turn (and 1 more)',()=>steps(
  ['open at level 20, chosen in town, cost five Souls and use the turn',()=>{
  ok(!chooseUlt('toll'),'too low'); setLvl(20); ok(chooseUlt('toll')); eq(S.player.ult,'toll'); ui.tab='skills'; ok(/Death&#39;s Toll|Death's Toll/.test(renderAll('skills'))&&/data-a="ult" data-k="rise"/.test(renderAll('skills2')));
  const a=foe({hp:1000}), b=foe({hp:1000}); arena([a,b]); ok(!canUlt(),'no Souls'); S.run.souls=SOUL_MAX; ok(canUlt()); ok(/data-a="act" data-k="ult"/.test(renderAll('battle')));
  fix(.5); act('ult'); eq(S.run.souls,0); ok(a.hp<1000&&b.hp<1000,'every foe hit'); eq(S.run.turn,2,'uses the turn'); ok(MOMENTS.some(m=>/Death's Toll/.test(m.t)));
  const g=normalizeSave({v:2,player:{lvl:30,ult:'bogus'}}); eq('ult' in g.player,false); eq(normalizeSave({v:2,player:{lvl:30,ult:'rise'}}).player.ult,'rise');
}],
  ['Death\'s Toll finishes the weak, Resurrection raises the fallen, Soul Prison freezes and curses',()=>{
  setLvl(25); S.mode='town'; chooseUlt('toll'); const w=foe({hp:1000}), bo=foe({hp:1e6,boss:true}); arena([w,bo]); fix(.5); w.hp=Math.round(pSiph()*3*pierceMul(1)*1.1); S.run.souls=SOUL_MAX; useUlt(w); eq(w.hp,0,'finished below 15%'); ok(bo.hp>0,'bosses are spared the execute');
  flee(); chooseUlt('rise'); const m=mkMinion({}), n=mkMinion({}); arena([foe({hp:1e6})]); m.hp=0; n.hp=1; S.run.souls=SOUL_MAX; useUlt(); eq(m.hp,m.maxHp,'risen'); eq(n.hp,n.maxHp); ok(S.run.frenzy>=2&&S.run.frenzyMul>=1.5);
  flee(); chooseUlt('prison'); const f1=foe({hp:1e6}), f2=foe({hp:1e6,boss:true,charging:true,abil:'decree',move:'decree'}); arena([f1,f2]); S.run.souls=SOUL_MAX; useUlt(); eq(f1.stun,2); eq(f2.stun,1); eq(f1.curse.mul,1.3);
}]
));

test('Faith: an oath from level 8, one god at a time; devotion ranks open boons (Morrow: healing, then HP)',()=>{
  ok(!swear('hon'),'too low'); setLvl(8); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); ok(!swear('hon'),'two clears'); S.ti.clr[2]=1; const P=S.player, hp=pMax(); ok(swear('hon')); eq(faithOf(),'hon'); ok(!swear('dis'),'one oath at a time');
  eq(faithRank(),0); eq(pMax(),hp,'rank 0 gives nothing'); S.faith.dev=DEV_STEP; eq(faithRank(),1); eq(faithBuff('hon').healp,15); P.stats.constitution=300; arena([foe()]); P.hp=10; eq(healAlly(P,100),Math.round(100*(1+(15+conHeal())/100)),'heals 15% more (on top of Constitution)'); flee();
  const hp1=pMax(); S.faith.dev=2*DEV_STEP; ok(Math.abs(pMax()-hp1*1.08)<=2,'+8% max HP at rank 2'); S.faith.dev=99*DEV_STEP; eq(faithRank(),DEV_RANKS,'five ranks at most');
  S.gold=0; ok(!renounce(),'costs gold'); S.gold=1e4; ok(renounce()); eq(faithOf(),null); eq(S.gold,1e4-renounceCost());
  ok(swear('dis')); S.faith.dev=4*DEV_STEP; eq(faithB('dmgp'),20); eq(faithB('hpp'),-10); eq(faithB('goldp'),15); P.hp=Math.min(P.hp,pMax()); invariants('faith');
});
test('Faith: the Pantheon on the Town tab, five gods with vows and boons; saves keep only a real oath and old oaths convert',()=>{
  setLvl(8); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); ui.tab='pantheon'; let h=renderAll('shrine'); ok(/The Pantheon/.test(h)); GODS.forEach(k=>ok(new RegExp('data-a="swear" data-k="'+k+'"').test(h),k)); ok(h.includes(FAITH.ulm.vow));
  ACTIONS.swear('dis'); eq(faithOf(),null,'asks first'); ACTIONS.swear('dis'); eq(faithOf(),'dis'); h=renderAll('sworn'); ok(/The Profane/.test(h)&&/rank 0\/5/.test(h)&&/faith-l dis/.test(h));
  eq(buffTxt({drp:-3}),'+3% Damage taken'); eq(buffTxt({drp:3}),'&minus;3% Damage taken'); ok(TIPS.find(t=>t.id==='faith').m.includes('Pantheon'),'tip names the Pantheon');
  const g=normalizeSave({v:2,player:{lvl:9},faith:{id:'nope',day:1}}); eq('faith' in g,false); eq(normalizeSave({v:2,player:{lvl:9},faith:{id:'hon',day:3}}).faith.id,'hon');
  eq(normalizeSave({v:2,day:40,player:{lvl:9},faith:{id:'hon',day:3}}).faith.dev,4*DEV_STEP,'25+ days: rank 4'); eq(normalizeSave({v:2,day:20,player:{lvl:9},faith:{id:'dis',day:3}}).faith.dev,2*DEV_STEP,'10+ days: rank 2');
  eq(normalizeSave({v:2,day:20,player:{lvl:9},faith:{id:'vesh',day:3,dev:150,vb:2}}).faith.dev,150);
});
test('Music and looks: every boss (secret ones too) has its own theme and background, with no blue or purple',()=>{
  const bosses=DUNGEONS.map(D=>D.boss[0]).concat(TW_BOSS,SECRET.map(x=>x.name));
  bosses.forEach(n=>{ ok(BOSS_THEME[n]&&MODES[BOSS_THEME[n][1]],n+' theme'); ok(BOSS_LOOK[n]&&['rays','rings','drip','mist'].includes(BOSS_LOOK[n][2]),n+' look'); });
  eq(new Set(bosses.map(n=>BOSS_THEME[n].join())).size,bosses.length,'no two themes alike');
  const hue=h=>{ const r=parseInt(h.slice(1,3),16)/255,g=parseInt(h.slice(3,5),16)/255,b=parseInt(h.slice(5,7),16)/255,mx=Math.max(r,g,b),mn=Math.min(r,g,b),d=mx-mn; if(d<.08) return -1; let x=mx===r?((g-b)/d)%6:mx===g?(b-r)/d+2:(r-g)/d+4; return (x*60+360)%360; };
  bosses.forEach(n=>BOSS_LOOK[n].slice(0,2).forEach(c=>{ const h=hue(c); ok(h<0||h<190||h>320,n+' colour '+c+' is blue or purple'); }));
  arena([foe()]); eq(musicScene(),'g0'); flee(); const b=bossFight(2); eq(musicScene(),'boss:The Ember Knight'); eq(sceneOf(musicScene()).mode,'hm'); b.hp=0; ok(/^g\d|boss/.test(musicScene()));
  Object.keys(THEMES).forEach(k=>ok(MODES[THEMES[k].mode],k)); MUSIC.on=false; music();
});
test('Gates: a card shows clears by difficulty, the best run, study and rewards, and keeps the boss hidden until met',()=>{
  setLvl(10); S.mode='town'; S.kills={}; S.ti=S.ti||{}; S.ti.clr={}; S.heatMax={}; S.rec={};
  let g=gateHTML(0); ok(/Boss: <b>\?\?\?<\/b>/.test(g)&&!g.includes('gate-mark')&&!g.includes('The Rat King'),'boss unknown: no name, no painting');
  ok(/g-boss unknown/.test(gateDetHTML(0))&&!gateDetHTML(0).includes('The Rat King')); ok(!/Best \d+ turns/.test(g)); eq(gateStars(0).join(),'false,false,false,false');
  S.kills['The Rat King']=1; g=gateHTML(0); ok(g.includes('gate-mark')&&g.includes('Boss: <b>The Rat King</b>'),'met'); ok(gateDetHTML(0).includes('Met, not yet beaten'));
  S.ti.clr={0:1}; S.heatMax={0:2}; S.rec={fast:{0:{t:14,day:3,heat:1}}}; eq(gateStars(0).join(),'true,true,true,false'); g=gateHTML(0);
  eq((g.match(/class="g-star h\d on"/g)||[]).length,3,'three of four stars'); ok(g.includes('Best 14 turns'),'best run'); ok(/Beaten/.test(gateDetHTML(0)));
  ok(gateDetHTML(0).includes('0/'+(DUNGEONS[0].mobs.length+1)+' foes')&&/Tier mix unknown/.test(gateDetHTML(0))); S.kills['Tunnel Rat']=KNOW_AT; ok(gateDetHTML(0).includes('1/'+(DUNGEONS[0].mobs.length+1)+' foes')&&gateDetHTML(0).includes('Common 78%'),'studied foes reveal the tier mix');
  ok(!bossMet(1)&&/Boss: <b>\?\?\?<\/b>/.test(gateHTML(1)),'another gate stays hidden');
  ui.tab='gates'; let h=renderAll('cards'); ok(!/class="g-det"/.test(h)); ACTIONS.gdet('0'); h=renderAll('details'); ok(/class="g-det"/.test(h)&&/data-a="gdet" data-k="0" aria-expanded="true"/.test(h)); ACTIONS.gdet('0'); eq(ui.gdet,null);
  S.mod={day:S.day,gi:0,id:'volatile'}; ok(/class="curse-line" title="Cursed: Volatile dead\. [^"]+"><b class="curse-tag"><i aria-hidden="true">&#9760;<\/i> Volatile dead<\/b> Foes \+15% &middot; gold x2/.test(gateHTML(0)),'curse banner');
  ok(/class="g-head gs-g0" aria-hidden="true">/.test(g)&&/g-por gate-mark/.test(g),'a tile: the painted place and the boss portrait, hidden from screen readers');
  ok(/g-por unknown/.test(gateHTML(1))&&!/g-seal/.test(gateHTML(1)),'an open gate with its boss unmet: the hooded shape'); setLvl(1); ok(/g-seal/.test(gateHTML(5))&&gateHTML(5).includes('Sealed &middot; Lv '+RK[5].unlock)&&/data-a="enter" data-k="5" disabled/.test(gateHTML(5)),'a sealed gate: chains, its level, Enter disabled'); setLvl(10);
  eq((heatHTML(0).match(/<i class="hm h(\d)"/g)||[]).length,HEAT.length,'a skull mark on every difficulty chip'); ok(heatHTML(0).includes('<i class="hm h3" aria-hidden="true">'+HEAT_SKULL.repeat(4)+'</i>'),'four on Nightmare');
  eq(trText('Best 14 turns'),'En iyi 14 tur'); eq(trText('1/4 foes'),'1/4 düşman'); eq(trText('Met, not yet beaten'),'Karşılaşıldı, henüz yenilmedi');
});
test('Difficulty rules: Hard doubles elites (stacking with the Blood Moon); the extra elites carry the unique at ordinary odds (and 1 more)',()=>steps(
  ['Hard doubles elites (stacking with the Blood Moon); the extra elites carry the unique at ordinary odds',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clr={2:1}; S.heatMax={2:3}; arena([foe()],2);
  near(eliteChance(),.1,1e-9); S.run.heat=1; near(eliteChance(),.2,1e-9); S.omen={day:S.day,id:'bloodmoon'}; near(eliteChance(),.4,1e-9); S.omen={day:S.day,id:null};
  fix(.15); let e=makeEnemy(2,20,false); ok(e.elite&&e.hx,'an elite of the rule'); fix(.05); e=makeEnemy(2,20,false); ok(e.elite&&!e.hx,'an elite of the normal roll'); S.run.heat=0; fix(.15); ok(!makeEnemy(2,20,false).elite,'Normal: no elite');
  const uq=t=>t.find(r=>r.id==='u2').p; near(uq(tableFor(2,'striker',false,true,null,true)),uq(tableFor(2,'striker',false,false)),1e-12,'ordinary unique odds'); ok(uq(tableFor(2,'striker',false,true))>uq(tableFor(2,'striker',false,true,null,true)),'a rolled elite keeps elite odds');
}],
  ['Brutal puts an affix on every front-row foe without elite stats and moves the second phase to 65%',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clr={2:1}; S.heatMax={2:3}; ok(setHeat(2,2)); S.watches=3; seed(31); startRun(2);
  S.run.enemies.forEach(e=>{ eq(!!(e.aff&&e.aff.length),e.elite||rowOf(e)==='f',e.name+' ('+e.role+')'); if(!e.elite&&e.aff) eq(e.aff.length,1); });
  const b=bossFight(0); S.run.heat=1; b.hp=b.maxHp*.6; checkPhase(); ok(!b.phase2,'Hard: still 50%'); S.run.heat=2; checkPhase(); ok(b.phase2,'Brutal: 65%, the Rat King too');
}]
));

test('Difficulty rules: Nightmare puts an elite in every room and starts bosses in their second phase; all of it is shown, in Turkish too',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clr={2:1}; S.heatMax={2:3}; ok(setHeat(2,3)); S.watches=3; fix(.99); startRun(2);
  const L=S.run.enemies.filter(e=>e.elite); eq(L.length,1,'one made elite'); ok(L[0].hx&&L[0].name!==L[0].base);
  S.run.room=S.run.rooms-1; spawnRoom(); ok(S.run.enemies.find(e=>e.boss).phase2,'the boss starts in phase 2'); ok(S.run.enemies.some(e=>e.elite)); flee();
  S.mode='town'; S.run=null; ui.tab='gates'; ui.gdet=2; const h=renderAll('rules'); ok(h.includes('title="'+heatRules(3).join(' ')+'"'),'chip tooltip'); ok(h.includes('class="g-rules"')&&h.includes(HEAT[3].rule),'Details');
  const cx=codexSection('gates'); HEAT.slice(1).forEach(x=>ok(cx.includes(x.rule)));
  HEAT.slice(1).map(x=>x.rule).concat(['Rules',heatRules(3).join(' '),'Each harder difficulty also adds a rule and keeps the rules below it. Elites the rules add drop as elites, but carry the gate\'s unique only at an ordinary foe\'s odds.']).forEach(t=>ok(trText(t)!==t,'untranslated: '+t));
});
test('Difficulty: adds a boss calls in are as strong as the room around them (Hard and up, curses, the Rift)',()=>{
  fresh(10); S.ti={clr:{0:1}}; S.heatMax={0:2}; S.mod={day:S.day,gi:-1,id:null}; setHeat(0,3); S.mode='town'; S.watches=WATCHES; fix(.5); startRun(0);
  const room=S.run.enemies[0], b=makeEnemy(0,room.lvl+2,true); S.run.enemies=[room,b]; const a=summonAdd(b);
  eq(a.base,room.base); eq(a.lvl,room.lvl); eq(a.maxHp,room.maxHp,'Nightmare scales the add like the room');
  const same=(what)=>{ const room=S.run.enemies[0], b=makeEnemy(S.run.di,room.lvl+2,true); if(S.run.rift) riftScale([b]); S.run.enemies=[room,b]; const a=summonAdd(b);
    eq(a.base,room.base,what+': the room\'s own roster'); eq(a.lvl,room.lvl,what); eq(a.maxHp,room.maxHp,what+' scales the add like the room'); eq(a.atk,room.atk,what); };
  fresh(); setLvl(60); S.ti={clr:{0:1,5:1}}; S.mod={day:S.day,gi:0,id:'fury'}; S.watches=WATCHES; fix(.5); startRun(0); eq(S.run.mod,'fury'); ok(curseRise(0)>0); same('a cursed gate');
  fresh(); setLvl(45); S.ti={clr:{5:1}}; S.rift={best:2}; S.watches=WATCHES; fix(.5); ok(startRift(3)); ok(S.run.di<5,'a Rift over a lower gate'); same('the Rift');
});
})();

// ===== from 53-omens-search-hints
// Omen days, Codex search, secret-master hints, new-record flashes and the newest tips.
(function(){
const {test,ok,eq,near,seed,seq,fix,setLvl,foe,arena,renderAll,wonRoom,cdx}=window.LOTD_T;
test('Omens: none before a first clear; a quarter of dawns after; each one does what it says; shown above the gates and in the Codex',()=>steps(
  ['none before a first clear; a quarter of dawns after; each one does what it says',()=>{
  S.omen=undefined; delete S.omen; S.ti=S.ti||{}; S.ti.clr={}; fix(0); eq(omen(),null,'no omens before a clear');
  S.omen=undefined; delete S.omen; S.ti.clr={0:1}; fix(.9); eq(omen(),null); S.day++; fix(.1); ok(OMENS[omen()],'an omen'); const id=omen(); fix(.99); eq(omen(),id,'it lasts the day');
  S.omen={day:S.day,id:'bloodmoon'}; eq(eliteChance(),.2); S.omen.id=null; eq(eliteChance(),.1);
  setLvl(20); const c={rankI:0,lvl:1,boss:false,elite:false}; S.player.stats.will=0; const r0=raiseChance(c); S.omen.id='paletide'; eq(raiseChance(c),Math.min(RAISE_MAX,r0+OMEN_RAISE));
  S.omen.id=null; const b=foe({boss:true,lvl:10}), x0=killXp(b); S.omen.id='ashfall'; ok(Math.abs(killXp(b)-x0*OMEN_BOSS_XP)<=1,'bosses pay more');
  eq(normalizeSave({v:2,player:{lvl:5},omen:{day:3,id:'bogus'}}).omen,undefined); eq(normalizeSave({v:2,player:{lvl:5},omen:{day:3,id:'ashfall'}}).omen.id,'ashfall');
}],
  ['shown above the gates and in the Codex',()=>{
  S.mode='town'; S.ti=S.ti||{}; S.ti.clr={0:1}; S.omen={day:S.day,id:'paletide'}; ui.tab='gates'; ok(/omen-line[\s\S]*Pale Tide/.test(renderAll('gates omen')));
  ui.tab='codex'; ui.cx='omens'; const h=renderAll('cx omens'); ok(h.includes('Blood Moon')&&h.includes('Ashfall')&&/Today/.test(h));
  S.omen.id=null; ui.tab='gates'; ok(!renderAll('no omen').includes('omen-line'));
}]
));

test('Codex search: finds rows and paragraphs on every page, groups them, and clears',()=>{
  S.mode='town'; ui.tab='codex'; ui.cx='basics'; ui.cxq='lifedrain'; let h=renderAll('search');
  ok(/match/.test(h)&&h.includes('Unique powers')&&h.includes('Lifedrain'),'finds the unique power'); ok(!h.includes('cx-nav'),'pages hidden while searching');
  ui.cxq='zzqx'; h=renderAll('none'); ok(/Nothing in the Codex mentions/.test(h)); ui.cxq='a'; ok(renderAll('short').includes('cx-nav'),'one letter is not a search');
  ACTIONS.cxclear(); eq(ui.cxq,''); ui.cxq='<b>"'; ok(!renderAll('escape').includes('value="<b>'),'the box escapes what you type'); ui.cxq='';
});
test('Secret hints: after ten clears of a gate a torn page hints at its master, never naming it, and stops once met',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clrN0=SECRET_HINT-1; S.kills={}; S.watches=3; startRun(0); S.run.room=3; S.run.enemies=[foe({hp:0,dead:true})]; S.notices=[]; roomWon();
  ok(S.notices.some(n=>n.m.includes(SECRET[0].hint)),'torn page'); ok(!S.notices.some(n=>n.m.includes(SECRET[0].name)),'no name'); returnTown();
  S.mode='town'; ui.tab='codex'; ui.cx='gates'; ok(renderAll('hint').includes(SECRET[0].hint)); S.kills[SECRET[0].name]=1; S.notices=[]; ok(!renderAll('met').includes(SECRET[0].hint),'gone once met');
  SECRET.forEach(B=>{ ok(B.hint&&!B.hint.includes(B.name.replace(/^The /,'')),B.name+' hint keeps the secret'); });
});
test('Records: beating a record flashes once a run; a first record stays quiet',()=>{
  setLvl(30); S.rec={}; MOMENTS.length=0; const t=foe({hp:1e7}); arena([t]); hurtFoe(t,100); eq(MOMENTS.length,0,'first record is quiet');
  hurtFoe(t,200); ok(MOMENTS.some(m=>/New record: biggest hit, 200/.test(m.t))); MOMENTS.length=0; hurtFoe(t,300); eq(MOMENTS.length,0,'once per run'); eq(S.rec.hit.v,300); flee();
  S.rec.fast={0:{t:30,day:1}}; MOMENTS.length=0; S.watches=3; startRun(0); S.run.tt=12; S.run.cleared=true; returnTown(); ok(MOMENTS.some(m=>/Rat Warren in 12 turns/.test(m.t)));
});
test('Tips: full devotion, Records, Nightmare and omens',()=>{
  const tip=id=>TIPS.find(t=>t.id===id); S.mode='town';
  ok(tip('bless')&&tip('records')&&tip('nightmare')&&tip('omen'));
  S.runs=9; ok(!tip('records').when()); S.runs=10; ok(tip('records').when());
  S.ti=S.ti||{}; S.ti.clr={0:1}; S.heatMax={}; ok(!tip('nightmare').when()); S.heatMax={0:2}; ok(tip('nightmare').when());
  S.omen={day:S.day,id:null}; ok(!tip('omen').when()); S.omen.id='ashfall'; ok(tip('omen').when());
  setLvl(30); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.gold=1e6; delete S.faith; ok(!tip('bless').when()); swear('dis'); ok(!tip('bless').when()); S.faith.dev=DEV_RANKS*DEV_STEP; ok(tip('bless').when());
});
test('Omens: seven at dawn and three the gods call, the old three kept; new ids load, bogus ones are dropped (and 1 more)',()=>steps(
  ['seven at dawn and three the gods call, the old three kept; new ids load, bogus ones are dropped',()=>{
  ['bloodmoon','paletide','ashfall','eclipse','boneharvest','ironrain','soulstorm'].forEach(k=>ok(OMENS[k]&&OMENS[k].name&&OMENS[k].desc,k)); eq(Object.keys(OMENS).length,13); eq(OMEN_NAT.length,10,'three come only by a call');
  eq(normalizeSave({v:2,player:{lvl:5},omen:{day:3,id:'soulstorm'}}).omen.id,'soulstorm'); eq(normalizeSave({v:2,player:{lvl:5},omen:{day:3,id:'paletide'}}).omen.id,'paletide');
  S.ti=S.ti||{}; S.ti.clr={0:1}; const seen=new Set(); for(let i=0;i<200;i++){ S.day++; seed(i); const o=omen(); if(o) seen.add(o); } eq(seen.size,OMEN_NAT.length,'every dawn omen comes up'); ok(!['longnight','rotbloom','choirnight'].some(k=>seen.has(k)),'never a god\'s own');
  S.omen={day:S.day,id:null}; const h=cdx('omens'); Object.values(OMENS).forEach(O=>{ ok(h.includes(O.name),O.name); ok(trText(O.name)!==O.name&&trText(O.desc)!==O.desc,'Turkish '+O.name); });
}],
  ['Black Eclipse feeds Siphon and shadow, blunts foe crits and makes them miss',()=>{
  const t=foe({hp:1e6}); arena([t]); const P=S.player; P.mana=99; fix(.5); act('siphon'); const d0=1e6-t.hp; S.omen.id='eclipse'; t.hp=1e6; P.mana=99; act('siphon'); near(1e6-t.hp,d0*ECLIPSE_SHADOW,2);
  eq(foeCrit(),.25-ECLIPSE_CRIT); eq(shadowK(),ECLIPSE_SHADOW);
  const e=foe({atk:50,hp:1e6}); arena([e]); P.hp=pMax(); seq([.5,.5,.5,.05],.5); act('strike'); eq(P.hp,pMax(),'the blow misses'); ok(S.run.log.some(l=>/misses you in the dark/.test(l.m)));
  S.omen.id=null; eq(foeCrit(),.25); eq(shadowK(),1);
}]
));

test('Omens: Bone Harvest pays more trophies, elites one more, and bone dust; Iron Rain drops more gear with richer lines, and foes wear heavier armor (and 1 more)',()=>steps(
  ['Bone Harvest pays more trophies, elites one more, and bone dust',()=>{
  arena([foe()]); const r=S.run; S.omen.id='boneharvest'; r.troph={}; r.bdust=0; fix(.7); killLoot(foe({lvl:3}),r); eq(r.troph['Tunnel Rat'],1,'a trophy at 70%'); eq(r.bdust||0,0,'no dust at 70%');
  fix(.1); killLoot(foe({elite:true,lvl:3}),r); eq(r.troph['Tunnel Rat'],1+3,'an elite drops one more'); eq(r.bdust,1);
  const d0=S.dust||0; r.events=[]; bankLoot(r); eq(S.dust,d0+1,'banked with the room'); eq(r.bdust,0); ok(r.events.some(x=>/Bone Harvest: \+1 bone dust/.test(x.m))); eq(trText('Bone Harvest: +1 bone dust.'),'Kemik Hasadı: +1 kemik tozu.');
  S.omen.id=null; r.troph={}; fix(.7); killLoot(foe({lvl:3}),r); eq(r.troph['Tunnel Rat'],undefined);
}],
  ['Iron Rain drops more gear with richer lines, and foes wear heavier armor',()=>{
  arena([foe()],1); const a0=foeArmor(); S.omen.id='ironrain'; near(1-foeArmor(),(1-a0)/IRON_ARMOR,1e-9); ok(foeArmor()<1);
  fix(0); const it=rollItem('1-wa'); eq(it.length,ROLL_LINES[2][0],'an uncommon rolls like a rare'); S.omen.id=null; eq(rollItem('1-wa').length,ROLL_LINES[1][0]);
  fix(.3); S.omen.id='ironrain'; eq(rollDrops(foe({lvl:3})).length,1,'a drop at 30%: only under the rain'); fix(.3); S.omen.id=null; eq(rollDrops(foe({lvl:3})).length,0);
}],
  ['Soul Storm starts each room with a Soul and more mana, and foes hit 25% harder',()=>{
  S.ti=S.ti||{}; S.ti.clr={0:1}; S.omen={day:S.day,id:'soulstorm'}; S.mod={day:S.day,gi:-1,id:null}; setLvl(5); S.watches=3; startRun(0); eq(S.run.souls,1);
  const e=foe({atk:100}); foeRise([e]); eq(e.atk,Math.round(100*STORM_ATK));
  const t=foe({hp:1e6}); arena([t]); const P=S.player; S.run.souls=0; P.mana=0; S.army=[]; fix(.5); let got=0; for(let i=0;i<5;i++){ const m0=P.mana; act('strike'); got+=P.mana-m0-3; } const base=1+G('regen')+sk('soulwell'); eq(got,Math.floor(base*5*(1+STORM_REGEN)+1e-9),'+20% regen, fractions carried');
  S.omen.id=null; flee();
}]
));

})();

// ===== from 67-defeat
// The fall: the defeat recap (the blow that felled you and the answers you had for it) and Instant Retry
// (src/game-runs.js blowNote, snapRoom, retryRoom; src/ui-screens.js felledHTML, defeatHTML; src/ui-input.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll,bossFight,cdx,NODE,wear,invariants}=window.LOTD_T;
const doomed=()=>{ const P=S.player; P.hp=1; P.shield=0; };

test('Defeat recap: a foe blow names the attacker, and lists Taunt (vanguard standing) and Bone Ward (no ward) (and 1 more)',()=>steps(
  ['a foe blow names the attacker, and lists Taunt (vanguard standing) and Bone Ward (no ward)',()=>{
  fresh(); const a=foe({name:'Grim Biter',hp:1e6,atk:50,role:'striker'}); arena([a]); mkMinion({role:'vanguard'}); fix(.99); doomed(); a.it={k:'atk',t:'p'};
  act('strike'); eq(S.mode,'defeat'); const b=S.run.felled; ok(b,'the blow is kept');
  eq(b.n,'Grim Biter'); eq(b.k,'hit'); eq(String(b.c),'taunt,guard,ward','only answers that apply: '+JSON.stringify(b));
  const h=renderAll('defeat recap'); ok(h.includes('Felled by Grim Biter\'s blow.')&&h.includes('Taunt was not used. Guard was not used. Bone Ward was down.'),'shown on the defeat screen');
}],
  ['Taunt in force or already given, a ward up, or no vanguard: none of them are listed',()=>{
  const run=prep=>{ fresh(); const a=foe({name:'Grim Biter',hp:1e6,atk:500,role:'striker'}); arena([a]); fix(.99); doomed(); a.it={k:'atk',t:'p'}; prep(a); act('strike'); return S.run.felled; };
  ok(!(run(()=>{}).c||[]).includes('taunt'),'no vanguard: no Taunt');
  const v=run(()=>{ mkMinion({role:'vanguard'}).hp=0; }); ok(!(v.c||[]).includes('taunt'),'a downed vanguard cannot take a Taunt');
  const g=run(()=>{ mkMinion({role:'vanguard'}); S.run.cmd={vanguard:true}; }); ok(!(g.c||[]).includes('taunt'),'Taunt already given this room');
  const w=run(()=>{ S.player.shield=1; }); ok(!(w.c||[]).includes('ward'),'a ward was up');
  fresh(); const a=foe({hp:1e6,atk:5,role:'striker'}); arena([a]); S.player.skills.chill=1; fix(.99); doomed(); a.it={k:'atk',t:'p'}; act('strike'); ok(S.run.felled.c.includes('chill'),'Grave Chill learned and ready');
  fresh(); const c=foe({hp:1e6,atk:5,role:'striker'}); arena([c]); S.player.skills.chill=1; S.run.cd={chill:3}; fix(.99); doomed(); c.it={k:'atk',t:'p'}; act('strike'); ok(!S.run.felled.c.includes('chill'),'on cooldown: not listed');
}]
));

test('Defeat recap: a telegraphed boss move says so, and lists Focus with strikers standing; Taunt only for Sundering Blow (and 1 more)',()=>steps(
  ['a telegraphed boss move says so, and lists Focus with strikers standing; Taunt only for Sundering Blow',()=>{
  fresh(); const b=bossFight(5); S.run.enemies.forEach(e=>{ if(e!==b) e.hp=1e6, e.maxHp=1e6, e.stun=5; }); b.hp=b.maxHp=1e7; b.charging=true; b.move='decree'; mkMinion({role:'striker'}); mkMinion({role:'vanguard'}); fix(.99); doomed();
  act('strike'); eq(S.mode,'defeat'); const f=S.run.felled; eq(f.k,'sig'); eq(f.mv,'decree'); eq(f.w,1); eq(String(f.c),'guard,ward,focus','Decree cannot be Taunted, but Guard covers it: '+JSON.stringify(f));
  ok(renderAll('decree').includes('Felled by '+b.name+'\'s Royal Decree, telegraphed 1 turn ahead.'));
  fresh(); const s=bossFight(5); S.run.enemies.forEach(e=>{ if(e!==s) e.hp=1e6, e.maxHp=1e6, e.stun=5; }); s.hp=s.maxHp=1e7; s.charging=true; s.move='sunder'; mkMinion({role:'vanguard'}); fix(.99); doomed();
  act('strike'); ok(S.run.felled.c.includes('taunt'),'a Sundering Blow could have gone to the vanguard');
}],
  ['a wound that ticks you down names the wound and claims no answers',()=>{
  fresh(); const a=foe({hp:1e6,atk:5,stun:3}); arena([a]); fix(.99); doomed(); S.player.dots={bleed:{d:9,t:2}};
  act('strike'); eq(S.mode,'defeat'); eq(S.run.felled.k,'dot'); eq(S.run.felled.dot,'bleed'); ok(!S.run.felled.c);
  const h=renderAll('dot'); ok(h.includes('Felled by bleeding.')&&!h.includes('was not used'));
  returnTown(); const e=S.hist[S.hist.length-1]; eq(e.res,'fell'); eq(e.fb.k,'dot','the History keeps it');
  S.hist.push(Object.assign({},e,{fb:5})); const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('fb' in g.hist[g.hist.length-1]),'a broken fb is dropped'); ok(g.hist[g.hist.length-2].fb,'a good one stays');
}]
));

test('Retry: the room starts over as it began, no watch spent, the XP loss stands, nothing rerolled',()=>{
  fresh(10); const a=foe({name:'Gate Brute',hp:1e6,atk:30,role:'striker'}), b=foe({name:'Gate Hag',hp:900,atk:30,role:'mender'}); arena([a,b]);
  const m=mkMinion({role:'vanguard'}); m.hp=Math.round(m.maxHp*.7); const P=S.player; P.hp=80; P.mana=20; S.run.cd={spear:2}; S.player.xp=need(S.player.lvl)/2; snapRoom();
  const w=S.watches, xp0=S.player.xp, mhp=m.hp;
  a.hp=5000; b.hp=10; m.hp=0; S.run.enemies.push(foe({name:'Called Add'})); S.run.turn=7; S.run.corpses.push({id:'cx'}); P.mana=0; P.hp=1; P.shield=0; a.it={k:'atk',t:'p'}; fix(.99);
  act('strike'); eq(S.mode,'defeat'); ok(S.player.xp<xp0,'the XP loss is charged');
  const xp1=S.player.xp; ok(canRetry()); const h=renderAll('retry'); ok(h.includes('data-a="retry"')&&h.includes('Retry the room'));
  ok(retryRoom()); eq(S.mode,'battle'); eq(S.watches,w,'no watch'); eq(S.player.xp,xp1,'the XP loss stands');
  const r=S.run; eq(r.enemies.map(e=>e.name).join(),'Gate Brute,Gate Hag','the same foes, no called adds'); eq(r.enemies[0].id,a.id); eq(r.enemies[0].hp,1e6); eq(r.enemies[1].hp,900);
  eq(r.turn,1); eq(r.corpses.length,0); eq(r.cd.spear,2); eq(P.hp,80); eq(P.mana,20); eq(m.hp,mhp,'the minion stands again at its room-start HP'); eq(r.retries,1); ok(!r.felled);
  ok(!canRetry(),'only from the defeat screen'); act('strike'); eq(S.run.turn,2,'a real fight again');
});
test('Retry: gear taken off on the defeat screen caps the restored HP, mana and minion HP at the new maximums',()=>{
  fresh(10); const a=foe({hp:1e6,atk:1e4,role:'striker'}); arena([a]); const m=mkMinion({role:'vanguard'}), P=S.player;
  const best=(sl,f)=>Object.values(ITEM).filter(d=>d.slot===sl).reduce((b,d)=>{ S.equip[sl]={u:++S.uid,id:d.id}; syncArmy(); const v=f(); S.equip[sl]=null; syncArmy(); return v>b.v?{v,id:d.id}:b; },{v:-1e9}).id;
  const pick={weapon:best('weapon',()=>pMana()),armor:best('armor',()=>pMax()),relic:best('relic',()=>m.maxHp)};
  for(const sl of GEAR_SLOTS) wear(pick[sl]); syncArmy(); P.hp=pMax(); P.mana=pMana(); m.hp=m.maxHp; snapRoom();
  const h0=pMax(), m0=pMana(), mm0=m.maxHp; P.hp=0; defeat(); eq(S.mode,'defeat');
  for(const sl of GEAR_SLOTS) unequip(sl); ok(pMax()<h0&&pMana()<m0&&m.maxHp<mm0,'taking the gear off lowers all three');
  ok(retryRoom()); eq(P.hp,pMax(),'HP capped'); eq(P.mana,pMana(),'mana capped'); eq(m.hp,m.maxHp,'minion HP capped'); invariants('retry after unequip');
});
test('Retry: Tower floors and the Rift can retry; sieges, Trials, rival rooms and a reload cannot',()=>{
  fresh(); setLvl(TW.unlock); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.watches=WATCHES; startTower(1); const a=S.run.enemies[0]; a.it={k:'atk',t:'p'}; a.atk=1e5; S.run.enemies.forEach(e=>{ e.hp=e.maxHp=1e7; }); a.role='striker'; fix(.99); doomed(); act('strike');
  eq(S.mode,'defeat'); ok(canRetry(),'a Tower floor'); const n=S.run.enemies.length; ok(retryRoom()); eq(S.run.tw,1); eq(S.run.enemies.length,n);
  const fall=()=>{ S.mode='defeat'; };
  fresh(); arena([foe()]); S.run.trial=1; snapRoom(); fall(); ok(!canRetry(),'a Trial'); ok(renderAll('trial').includes('A Trial room cannot be retried'));
  fresh(); arena([foe({rival:true})]); snapRoom(); fall(); ok(!canRetry(),'a rival room');
  fresh(); arena([foe()]); S.run.siege=1; snapRoom(); fall(); ok(!canRetry(),'a siege');
  fresh(); arena([foe()]); snapRoom(); S.run=JSON.parse(JSON.stringify(S.run)); fall(); ok(!canRetry(),'after a reload'); ok(!renderAll('reload').includes('data-a="retry"'));
});
test('Retry: R on the defeat screen, the shortcut sheet, the Codex and Turkish; a Stitched minion may rise again and a Warden ward from the fall is gone (and 1 more)',()=>steps(
  ['R on the defeat screen, the shortcut sheet, the Codex and Turkish',()=>{
  if(NODE){ fresh(); const a=foe({hp:1e6,atk:1e4,role:'striker'}); arena([a]); snapRoom(); fix(.99); doomed(); a.it={k:'atk',t:'p'}; act('strike'); eq(S.mode,'defeat');
    window.__listeners.keydown[0]({key:'r',preventDefault(){},target:{}}); eq(S.mode,'battle','R retries'); }
  ok(keysHTML().includes('Retry the room'),'keys sheet'); fresh(); ok(cdx('basics').includes('Retry on the defeat screen'),'codex');
  ok(trText('Felled by Rat King\'s Royal Decree, telegraphed 1 turn ahead.')==="Seni deviren: Rat King, Royal Decree (1 tur önceden belliydi).",'tr move'); ok(trText('Felled by Rat King\'s critical hit.').includes('Rat King'),'tr crit');
  ok(trText('Taunt was not used. Bone Ward was down.').includes('Kışkırt'),'tr counters'); eq(trText('Felled by bleeding.'),'Seni kanama devirdi.');
  for(const s of ['Retry the room','After a fall','You stand at the threshold again. The room waits as it was','A Trial room cannot be retried: its score counts every attempt']) ok(TR_DICT.has(s),s);
}],
  ['a Stitched minion may rise again and a Warden ward from the fall is gone',()=>{
  fresh(10); arena([foe({hp:1e6,atk:30,role:'striker'})]); const m=mkMinion({role:'vanguard',traits:['stitched']}); snapRoom();
  m.sx=1; m.mw=50; S.player.hp=0; defeat(); ok(retryRoom()); ok(!m.sx,'Stitched unused, as the room began'); ok(!m.mw,'no leftover ward');
}],
  ['Grace and armor revives spent in the fall stay spent, like potions',()=>{
  fresh(10); arena([foe({hp:1e6,atk:30,role:'striker'})]); snapRoom(); S.run.grace=true; S.run.revives=1; S.player.hp=0; defeat(); ok(retryRoom());
  eq(S.run.grace,true,'Grace not given back'); eq(S.run.revives,1,'armor revive not given back');
}]
));

})();

// ===== from 64-trials
// Trials (src/game-rival-trials.js): one fixed four-room challenge a week once the Throne of Ash has fallen, scored by turns.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,mkMinion,renderAll,cdx,invariants,canon}=window.LOTD_T;
const open=(lv,day)=>{ setLvl(lv||50); S.ti={clr:{0:1,1:1,2:1,3:1,4:1,5:1},clrN5:1}; S.day=day||1; S.mode='town'; S.run=null; S.watches=WATCHES; return trialPlan(); };
const killRoom=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); };
const sig=()=>S.run.enemies.map(e=>[e.base,e.lvl,e.maxHp,e.atk,e.elite?1:0,(e.aff||[]).join('+')].join(':')).join('|');
const allRooms=()=>{ const out=[]; for(let i=0;i<TRIAL_ROOMS;i++){ out.push(sig()); killRoom(); if(i<TRIAL_ROOMS-1) ok(descend(),'on to room '+(i+2)); } return out; };
const nextDay=()=>{ S.run=null; S.mode='town'; S.day++; S.watches=WATCHES; };

test('Trials: open once the Throne of Ash has fallen (kept through New Game+), with a Gates sub-tab and a tip (and 1 more)',()=>steps(
  ['open once the Throne of Ash has fallen (kept through New Game+), with a Gates sub-tab and a tip',()=>{
  setLvl(50); S.ti={clr:{0:1,1:1,2:1,3:1,4:1}}; ok(!trialOpen()&&!trialPlan(),'not before the Throne'); ui.tab='gates'; ok(!/data-k="trial"/.test(renderAll('gates')));
  const p=open(); ok(trialOpen()&&p,'open'); ok(/data-a="tab" data-k="trial"/.test(renderAll('gates')),'a sub-tab'); ok(TIPS.find(t=>t.id==='trial').when(),'the tip');
  S.ti.clr={}; tri().cur=null; ok(trialOpen(),'a past Throne clear keeps it open'); ok(!trialPlan(),'but a gate must be cleared in this book');
}],
  ['each week (days 1-7, 8-14, ...) picks one cleared gate, a tier and one or two curses from a hash of the week, fixed once picked',()=>{
  eq([1,7,8,14,15].map(d=>{ S.day=d; return trialWeek(); }).join(),'1,1,2,2,3');
  const r=Math.random; Math.random=()=>{ throw new Error('the week must not use Math.random'); }; let plans=[];
  try{ for(let w=1;w<=40;w++){ open(50,(w-1)*7+1); plans.push(trialPlan()); } } finally { Math.random=r; }
  ok(plans.every(p=>S.ti.clr[p.di]&&p.tier>=0&&p.tier<TRIAL_TIERS&&p.mods.length>=1&&p.mods.length<=2&&p.mods.every(k=>MODS[k])&&new Set(p.mods).size===p.mods.length),'valid plans');
  ok(new Set(plans.map(p=>p.di)).size>=4&&new Set(plans.map(p=>p.tier)).size===3&&plans.some(p=>p.mods.length===2)&&plans.some(p=>p.mods.length===1),'variety over 40 weeks');
  fresh(); const a=open(50,8); fresh(); eq(canon(open(50,10)),canon(a),'the same week gives the same Trial');
  const lv=a.lv; setLvl(60); eq(trialPlan().lv,lv,'fixed for the week once picked'); S.day=15; ok(trialPlan().w===3,'a new week picks again');
}]
));

test('Trials: every attempt in a week faces the same rooms and foes, whatever the dice did before; other systems keep their own dice (and 1 more)',()=>steps(
  ['every attempt in a week faces the same rooms and foes, whatever the dice did before; other systems keep their own dice',()=>{
  open(50,2); seed(1); ok(startTrial()); const a=allRooms(); ok(S.run.cleared);
  nextDay(); seed(999); fix(.3); ok(startTrial()); const b=allRooms(); eq(b.join('/'),a.join('/'),'same rooms');
  const seed1=S.run.tseed; nextDay(); S.day=9; seed(5); ok(startTrial()); ok(S.run.tseed!==seed1,'a new week, new rooms');
  fresh(); open(50,3); const f=()=>.42; Math.random=f; startTrial(); ok(Math.random===f,'the game\'s dice are given back after a Trial room');
}],
  ['one watch, at most once a day; four straight rooms with no doors, events, raising, gear or gold; both curses work',()=>{
  const p=open(50,4); const w=S.watches; ok(startTrial()); eq(S.watches,w-1); eq(tri().day,S.day); eq(S.run.rooms,4); eq(S.run.heat,p.tier); eq(S.run.mod,p.mods[0]); eq(S.run.mod2,p.mods[1]||null);
  p.mods.forEach(k=>ok(hasRunMod(k),'curse '+k)); ok(!omen(),'no omen reaches a Trial');
  ui.tab='gates'; ok(/Trial &middot; Room 1\/4 &middot; Turn 1/.test(renderAll('battle')),'battle header');
  const gold=S.gold; killRoom(); const r=S.run; ok(!r.doors&&!r.event,'no doors, no events'); eq(r.corpses.length,0,'no bodies'); eq(r.spoils.length,0,'no gear'); eq(S.gold,gold,'no gold'); invariants('trial raise');
  let h=renderAll('trial raise'); ok(/Trial &middot; /.test(h)&&/No bodies rise in a Trial/.test(h)&&/Leave the Trial/.test(h)&&!/data-a="door"/.test(h));
  S.mode='town'; S.run=null; ok(!startTrial(),'once a day'); S.day++; S.watches=0; ok(!startTrial(),'needs a watch');
  fresh(); open(50,4); S.player.lvl=1; ok(!trialReady(),'the gate must be open to you');
}]
));

test('Trials: score is turns plus 5 per minion downed; a fall scores nothing; first completion each week pays once',()=>{
  const p=open(50,1); const m=mkMinion({lvl:40}); ok(startTrial());
  for(let i=0;i<3;i++){ killRoom(); descend(); }
  S.run.tt=37; m.hp=0; const gold=S.gold, dust=S.dust||0; killRoom(); const r=S.run;
  ok(r.cleared); eq(r.downs,1); eq(r.trialRes.s,37+TRIAL_DOWN); eq(trialScore(r),42);
  eq(S.gold-gold,clearGold(p.di),'gold like one clear'); eq((S.dust||0)-dust,clearDust(p.di),'bone dust like one clear');
  const h=renderAll('result'); ok(/Turns taken/.test(h)&&/Minions downed/.test(h)&&/<b>42<\/b>/.test(h)&&/First completion this week/.test(h),'the breakdown');
  const T=tri(); eq(T.log.length,1); eq(T.log[0].s,42); eq(T.best.s,42); eq(T.log[0].paid,1); returnTown(); invariants('done');
  S.day++; S.watches=WATCHES; ok(startTrial()); for(let i=0;i<3;i++){ killRoom(); descend(); } S.run.tt=20; const g2=S.gold; killRoom();
  eq(S.gold,g2,'nothing for a repeat'); eq(T.log[0].s,20,'a better score replaces the week\'s best'); eq(T.best.s,20); ok(S.run.trialRes.better||S.run.trialRes.record); returnTown();
  S.day++; S.watches=WATCHES; ok(startTrial()); S.player.hp=0; defeat(); eq(T.log[0].s,20,'a fall scores nothing'); eq(T.log.length,1); returnTown();
  S.day++; S.watches=WATCHES; ok(startTrial()); for(let i=0;i<3;i++){ killRoom(); descend(); } S.run.tt=60; killRoom(); eq(T.log[0].s,20,'a worse score does not replace it'); returnTown();
  ok(S.hist.some(x=>x.trial===1),'the history marks Trial runs'); ui.tab='hist'; ok(/Trial, week 1/.test(renderAll('hist')));
  ok(!(S.rec.fast&&S.rec.fast[p.di]),'a Trial is not a fastest clear');
});

test('Trials: records on the Records page, kept through New Game+; saves repair bad Trial data',()=>{
  const p=open(50,6); const T=tri(); T.log=[{w:1,di:p.di,t:p.tier,s:31,day:6,paid:1}]; T.best={s:31,day:6,w:1,di:p.di,t:p.tier};
  ui.tab='rec'; const h=renderAll('rec'); ok(/<p class="group-h">Trials<\/p>/.test(h)&&/Best ever/.test(h)&&/Week 1/.test(h)&&/<b>31<\/b>/.test(h));
  S.mode='town'; save(); S=null; loadGame(); eq(S.trials.best.s,31); eq(S.trials.log.length,1);
  const bad=normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{trials:{cur:{w:1,di:9},day:'x',log:[{w:1,di:0,t:9,s:3,day:1},5,{w:2,di:1,t:1,s:7,day:9,paid:'yes'}],best:{s:-1}}}));
  eq(bad.trials.cur,null); eq(bad.trials.day,0); eq(bad.trials.log.length,1); eq(bad.trials.log[0].paid,1); eq(bad.trials.best,null);
  const old=JSON.parse(JSON.stringify(S)); delete old.trials; eq(canon(normalizeSave(old).trials),canon(trialDef()));
  S.ti.clr[5]=1; S.mode='town'; ok(startNGP()); eq(S.trials.best.s,31,'kept through New Game+'); eq(S.trials.log.length,1); eq(S.trials.cur,null); eq(S.trials.day,0); invariants('ngp');
});

test('Trials: the Gates card, Codex page, How to play line and Turkish',()=>{
  const p=open(50,3); ui.tab='gates'; ui.gsub='trial'; let h=renderAll('trial card');
  ok(/class="win trial-w"/.test(h)&&/Trial &middot; Week 1/.test(h)&&h.includes(DUNGEONS[p.di].name)&&h.includes(HEAT[p.tier].name)&&p.mods.every(k=>h.includes(MODS[k].name)),'gate, tier and curses');
  ok(/Your best this week/.test(h)&&/Your best ever/.test(h)&&/data-a="trial"/.test(h)&&!/data-a="trial" disabled/.test(h),'records and Enter');
  ACTIONS.trial(); eq(S.mode,'battle'); ok(S.run.trial); S.mode='town'; S.run=null; ui.gsub='trial'; h=renderAll('tried'); ok(/data-a="trial" disabled/.test(h)&&/You have tried the Trial today/.test(h));
  ACTIONS.gsub('trial'); eq(ui.gsub,'trial'); const c=cdx('trials'); ok(/Codex &middot; Trials/.test(c)&&/plus 5 for each minion downed/.test(c)); ok(HELP_LATER().find(x=>x[0]==='Trials')[2]);
  for(const s of ['Trial','Your best this week','Enter the Trial','Trial complete: 33 turns, 2 minions downed','The Trial of week 3 begins in the Rat Warren.','Trial, week 2','Room 2/4 cleared','No bodies rise in a Trial. On to the next room.'])
    ok(trText(s)!==s,'Turkish for: '+s);
});
test('Trials: foes fight at the Throne of Ash\'s strength, at a fair level for the tier; never above the tier your level is advised; curses add no foe multiplier',()=>{
  const a=mobStats(5,1,1,1,false,false), b=mobStats(1,1,1,1,false,false), L=[{maxHp:1000,hp:1000,atk:100}]; trialPow(L,1);
  eq(L[0].maxHp,Math.round(1000*a.hp/b.hp),'HP like the Throne'); eq(L[0].atk,Math.round(100*a.atk/b.atk*DIFF.foeAtk[5]/DIFF.foeAtk[1]),'attack like the Throne'); eq(L[0].hp,L[0].maxHp);
  const T5=[{maxHp:1000,hp:1000,atk:100}]; trialPow(T5,5); eq(T5[0].maxHp,1000,'the Throne itself is unchanged');
  setLvl(50); for(let t=0;t<TRIAL_TIERS;t++) eq(trialLv(0,t),Math.max(RK[0].lv,50-(tierRec(5,t)-RK[5].lv)),'tier '+t); ok(trialLv(2,0)>trialLv(2,2),'a harder tier stands lower');
  setLvl(3); eq(trialLv(3,0),RK[3].lv,'never below the gate\'s own level');
  const p=open(50,1); p.mods=['fury']; p.tier=1; ok(startTrial()); eq(foeArmor(),DIFF.armor[5],'the Throne\'s armor'); eq(foeHeat(),HEAT[1].foe,'the curse adds no multiplier');
  S.mode='town'; S.run=null; S.run={di:1,mod:'fury',heat:1,rooms:4}; near(foeHeat(),HEAT[1].foe*DAMNED_FOE,1e-9,'a cursed gate run still does');
  const tiers=lv=>{ const o=new Set(); for(let w=1;w<=40;w++){ fresh(); o.add(open(lv,(w-1)*7+1).tier); } return o; };
  let o=tiers(tierRec(5,1)-1); eq([...o].join(),'0','below the Throne\'s Hard advice: Normal only');
  o=tiers(tierRec(5,2)-1); ok(o.has(1)&&!o.has(2),'Hard, not yet Brutal');
});

test('Trials: par pays the gate boss\'s hearts once a week (more on harder tiers), shown on the card, the result, the log and the Codex; saves keep it',()=>{
  const p=open(50,1), key=trialHeartKey(p.di), n=trialHearts(p.tier); eq(key,'b:'+DUNGEONS[p.di].boss[0]); eq([0,1,2].map(trialHearts).join(),'1,2,3');
  ui.tab='gates'; ui.gsub='trial'; let h=renderAll('card'); ok(h.includes('Par '+TRIAL_PAR+': the first score at or under it this week also pays '+n+' Heart'),'the card');
  S.trophies={}; ok(startTrial()); for(let i=0;i<3;i++){ killRoom(); descend(); } S.run.tt=TRIAL_PAR+1; killRoom();
  eq(S.trophies[key],undefined,'over par: no hearts'); ok(/Par is \d+\. Beat it/.test(renderAll('over')),'told the par'); returnTown();
  S.day++; S.watches=WATCHES; ok(startTrial()); for(let i=0;i<3;i++){ killRoom(); descend(); } S.run.tt=TRIAL_PAR; killRoom();
  eq(S.trophies[key],n,'at par: the hearts'); eq(tri().log[0].hp,1); eq(S.run.trialRes.h,n); eq(T_('trialHearts'),n,'counted');
  ok(S.run.events.some(e=>e.m==='Par '+TRIAL_PAR+' beaten: +'+n+' Heart'+(n===1?'':'s')+' of '+DUNGEONS[p.di].boss[0]+'.'),'logged'); h=renderAll('par'); ok(h.includes('Par '+TRIAL_PAR+' beaten'),'the result');
  returnTown(); h=renderAll('paid'); ok(/Paid this week/.test(h),'the card says paid');
  S.day++; S.watches=WATCHES; ok(startTrial()); for(let i=0;i<3;i++){ killRoom(); descend(); } S.run.tt=1; killRoom(); eq(S.trophies[key],n,'once a week'); returnTown();
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.trials.log[0].hp,1,'kept by saves');
  S.trials.log[0].hp='x'; eq(normalizeSave(JSON.parse(JSON.stringify(S))).trials.log[0].hp,1,'truthy junk reads as paid'); S.trials.log[0].hp=0; eq(normalizeSave(JSON.parse(JSON.stringify(S))).trials.log[0].hp,0);
  const c=cdx('trials'); ok(c.includes('The first score at or under '+TRIAL_PAR+' each week pays Hearts')&&c.includes('fight as hard as the Throne of Ash'),'Codex');
  ok(trText('Par 8 beaten: +2 Hearts of The Crypt Warden.').startsWith('Hedef puan 8 geçildi'),'Turkish log'); ok(trText('Par 8: the first score at or under it this week also pays 1 Heart of The Rat King (for Awakening).').startsWith('Hedef puan 8:'),'Turkish card');
});
})();
