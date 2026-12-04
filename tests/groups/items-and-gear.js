// ===== from 10-items-and-drops
// Items And Drops tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Items: the bag holds 30, uniques always fit; equipping swaps slots and keeps HP/mana in step (and 3 more)',()=>steps(
  ['the bag holds 30, uniques always fit',()=>{ eq(bagMax(),30); for(let i=0;i<30;i++) ok(addItem('0-wa')); eq(addItem('0-wa'),null); ok(addItem('u0')); eq(S.inv.length,31); }],
  ['equipping swaps slots and keeps HP/mana in step',()=>{
  const a=give('0-aa'), b=give('1-aa'); const P=S.player, h=pMax(); equip(a.u); eq(S.equip.armor.u,a.u); eq(P.hp,h+ITEM['0-aa'].stats.hp);
  equip(b.u); eq(S.equip.armor.u,b.u); ok(S.inv.some(x=>x.u===a.u)); unequip('armor'); eq(S.equip.armor,null); eq(P.hp,pMax()); eq(S.inv.length,2);
  discard(a.u); eq(S.inv.length,1);
}],
  ['unequipping into a full bag is refused, as taking gear off a minion is',()=>{ const a=give('0-aa'); equip(a.u); for(let i=0;i<30;i++) ok(addItem('0-wa')); unequip('armor'); eq(S.equip.armor.u,a.u,'kept on'); eq(S.inv.length,30,'bag not over its limit'); ok(S.notices.some(x=>/bag is full/.test(x.m))); }],
  ['no equipping in battle',()=>{ const a=give('0-aa'); arena([foe()]); equip(a.u); eq(S.equip.armor,null); }],
  ['every drop table adds up to 100% and only lists real items',()=>{
  for(let di=0;di<6;di++) for(const role of Object.keys(ROLES)) for(const boss of [false,true]) for(const el of [false,true]){
    const rows=tableFor(di,role,boss,el); near(rows.reduce((a,r)=>a+r.p,0),1,1e-9,'gate '+di+' '+role); rows.forEach(r=>ok(ITEM[r.id],r.id)); ok(rows.some(r=>r.id==='u'+di)); }
  for(const f of [1,10,25,50,99,100,150]) for(const role of Object.keys(ROLES)){ const rows=towerTable(f,role,f%10===0,false); near(rows.reduce((a,r)=>a+r.p,0),1,1e-9,'floor '+f); }
}]
));

test('Items: ordinary foes drop gear 28% of the time, elites 65%, bosses always; bosses drop their gate unique about as often as the table says (and 1 more)',()=>steps(
  ['ordinary foes drop gear 28% of the time, elites 65%, bosses always',()=>{
  seed(3); let n=0, e=0, b=0; const N=4000;
  for(let i=0;i<N;i++){ n+=rollDrops(foe({base:'Tunnel Rat',role:'striker'})).length; e+=rollDrops(foe({elite:true})).length; const d=rollDrops(foe({boss:true,role:'reaper'})); ok(d.length>=1); b+=d.length; }
  near(n/N,.28,.03); near(e/N,.65,.03); near(b/N,1.6,.04);
}],
  ['bosses drop their gate unique about as often as the table says',()=>{
  seed(9); let u=0; const N=20000; for(let i=0;i<N;i++) for(const id of rollDrops(foe({boss:true,role:'reaper'}))) if(id==='u0') u++; near(u/(N*1.6),UQ[0]/100,.01);
}],
  ['loot that does not fit the bag is listed as lost',()=>{
  arena([foe({hp:0,dead:true})]); while(S.inv.length<bagMax()) give('0-ta'); S.run.loot=['0-wa','u0']; roomWon(); eq(S.run.lostLoot.join(),ITEM['0-wa'].name); ok(S.inv.some(x=>x.id==='u0'));
}]
));

})();

// ===== from 16-unique-item-effects
// Unique Item Effects tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Uniques: Undying revives once at 30%, then you fall; Deathless revives twice at 50%; Echo can strike twice; Execute adds 50% below 35% HP (and 1 more)',()=>steps(
  ['Undying revives once at 30%, then you fall',()=>{
  wear('u2'); arena([foe({atk:1e7})]); fix(.5); const P=S.player; P.hp=1; act('strike'); eq(S.mode,'battle'); eq(S.run.revives,1); ok(P.hp>0);
  act('strike'); eq(S.mode,'defeat');
}],
  ['Deathless revives twice at 50%',()=>{ wear('w12'); const r=arena([foe()]); S.player.hp=0; ok(!playerFalls()); eq(S.player.hp,Math.round(pMax()*.5)); ok(!playerFalls()); ok(playerFalls()); eq(S.mode,'defeat'); eq(r.revives,2); }],
  ['Echo can strike twice',()=>{ wear('u1'); const t=foe({hp:1e7}); arena([t]); seq([.5,.9,.1,.5]); act('strike'); eq(1e7-t.hp,2*H(pAtk()*pierceMul(strPen()))); }],
  ['Execute adds 50% below 35% HP',()=>{ wear('w1'); const a=foe({hp:1e7}), b=foe({hp:3e6,maxHp:1e7}); arena([a,b]); fix(.5); act('strike'); const d=1e7-a.hp; setTarget(b.id); act('strike'); eq(3e6-b.hp,Math.round(d*1.5)); }],
  ['Hellfire scorches every other foe, Cleave one other',()=>{
  wear('w11'); const a=foe({hp:1e7}), b=foe({hp:1e7}), c=foe({hp:1e7}); arena([a,b,c]); fix(.5); act('strike'); const d=1e7-a.hp; eq(1e7-b.hp,Math.round(d*.4)); eq(1e7-c.hp,Math.round(d*.4));
  S.equip.weapon=null; wear('w7'); const x=foe({hp:1e7}), y=foe({hp:1e7}); S.run.enemies=[x,y]; S.run.target=x.id; act('strike'); eq(1e7-y.hp,Math.round((1e7-x.hp)*.6));
}]
));

test('Uniques: Ruin adds 25% to all damage; Lifedrain and Chorus empower Soul Siphon; Thorns hurt attackers, Halo heals each turn (and 2 more)',()=>steps(
  ['Ruin adds 25% to all damage',()=>{ arena([foe()],3); const m=dmgMul(); wear('w10'); near(dmgMul(),m*1.25,1e-9); }],
  ['Lifedrain and Chorus empower Soul Siphon',()=>{
  wear('u3'); S.player.stats.constitution=40; const a=foe({hp:1e7}), b=foe({hp:1e7}); arena([a,b]); fix(.5); const P=S.player; P.mana=50; P.hp=1; act('siphon'); const d=1e7-a.hp; eq(P.hp,1+Math.round(Math.round(d*.8)*(1+conHeal()/100))-2);
  S.equip.weapon=null; wear('w5'); P.mana=50; const a2=a.hp, b2=b.hp; act('siphon'); eq(b2-b.hp,Math.round((a2-a.hp)*.5));
}],
  ['Thorns hurt attackers, Halo heals each turn',()=>{
  wear('w2'); const t=foe({hp:1e6,atk:100}); arena([t]); S.player.hp=pMax(); fix(.5); act('strike'); eq(1e6-t.hp,H(pAtk()*pierceMul(strPen()))+Math.round(100*.2*(1-DIFF.armor[0])));
  S.equip.armor=null; wear('w9'); S.player.hp=10; t.atk=1; act('strike'); eq(S.player.hp,10-1+Math.round(pMax()*.04));
}],
  ['Soul Harvest and Censer restore on kills',()=>{
  wear('u4'); arena([foe({hp:1})]); fix(.5); S.player.mana=0; act('strike'); eq(S.player.mana,9);
  fresh(); wear('w3'); arena([foe({hp:1})]); fix(.5); S.player.mana=0; S.player.hp=10; act('strike'); eq(S.player.mana,13); eq(S.player.hp,10+Math.round(pMax()*.05));
}],
  ['Infernal starts every fight with a ward',()=>{ wear('w8'); setLvl(5); startRun(0); eq(S.player.shield,Math.round(pMax()*.25)); }]
));

test('Uniques: Cheap Dead halves raise cost, Bind Souls raises two levels higher; holding one earns Touched by Legend',()=>steps(
  ['Cheap Dead halves raise cost, Bind Souls raises two levels higher',()=>{
  const c=corpse(); const full=raiseCost(c); wear('u5'); eq(raiseCost(c),Math.ceil(full/2)); S.equip.armor=null;
  wear('w6'); raiseScene([c],5); fix(0); S.player.mana=99; tryRaise(c.id); eq(S.army[0].lvl,3);
}],
  ['holding one earns Touched by Legend',()=>{ give('u0'); checkTitles(); ok(S.ti.got.d_uq); }]
));

})();

// ===== from 24-gear-rolls
// Gear Rolls tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Rolls: rarer tiers roll more bonus lines, uniques never roll; lines use real stats, never repeat a stat, and grow with the gate set (and 2 more)',()=>steps(
  ['rarer tiers roll more bonus lines, uniques never roll',()=>{
  seed(21); const lines=t=>{ let max=0, sum=0; const id=Object.values(ITEM).find(d=>!d.uq&&d.tier===t).id; for(let i=0;i<2000;i++){ const r=rollItem(id); const n=r?r.length:0; max=Math.max(max,n); sum+=n; } return {max,avg:sum/2000}; };
  const c=lines(0), u=lines(1), r=lines(2), e=lines(3), l=lines(4);
  eq(c.max,1); eq(r.max,2); eq(l.max,3); ok(c.avg<u.avg&&u.avg<r.avg&&r.avg<e.avg&&e.avg<l.avg,'average lines rise with tier');
  eq(rollItem('u0'),null); eq(rollItem('w12'),null); eq(rollItem('nope'),null);
}],
  ['lines use real stats, never repeat a stat, and grow with the gate set',()=>{
  seed(5); let lo=0, hi=0;
  for(let i=0;i<500;i++){ const r=rollItem('4-wa',true); ok(r.length>=1); eq(new Set(r.map(x=>x[0])).size,r.length); r.forEach(x=>{ ok(ROLL_KEYS[x[0]]&&STATL[x[0]],x[0]); ok(x[1]>=1&&Number.isInteger(x[1])); }); }
  for(let i=0;i<500;i++){ (rollItem('0-wa',true)||[]).forEach(x=>lo+=x[1]/ROLL_KEYS[x[0]]); (rollItem('5-wa',true)||[]).forEach(x=>hi+=x[1]/ROLL_KEYS[x[0]]); } ok(hi>lo*5,'set 5 rolls far higher than set 0');
}],
  ['bonus lines count for you and for gear-bearers',()=>{
  const it={u:++S.uid,id:'0-wa',ro:[['strength',5],['hp',40]]}; S.equip.weapon=it; eq(A('strength'),9); eq(G('hp'),40); eq(itStat(it,'atk'),ITEM['0-wa'].stats.atk);
  const plain=gearBonus({eq:{weapon:{id:'0-wa'}}}), rolled=gearBonus({eq:{weapon:it}}); eq(rolled.atk,plain.atk+10); eq(rolled.hp,plain.hp+40);
}],
  ['found and forged gear rolls; each line adds a quarter to the sell price',()=>{
  fix(0); const it=addItem('2-wa'); ok(it.ro&&it.ro.length===2,'rolled 2 lines'); eq(sellValue(it),Math.round(sellPrice(ITEM['2-wa'])*1.5)); eq(sellItem(it.u),Math.round(50*1.5));
  const plain=addItem('2-wa',null); eq(plain.ro,undefined); eq(sellValue(plain),50);
}]
));

test('Rolls: the merchant shows the rolls you will get; reforging re-rolls for gold, always leaves a line, only in town and never on uniques (and 2 more)',()=>steps(
  ['the merchant shows the rolls you will get',()=>{
  seed(8); setLvl(30); const st=shopStock(); const s=st.find(x=>x.ro)||st[0]; s.ro=s.ro||[['will',3]]; S.gold=1e6; ok(buyStock(st.indexOf(s))); eq(canon(S.inv[S.inv.length-1].ro),canon(s.ro));
}],
  ['reforging re-rolls for gold, always leaves a line, only in town and never on uniques',()=>{
  const it=give('3-ab'); S.gold=1000; const c=reforgeCost(it); eq(c,Math.round(480*REFORGE_COST)); ok(reforge(it.u)); eq(S.gold,1000-c); ok(it.ro&&it.ro.length>=1); eq(S.ti.reforged,1);
  S.gold=0; ok(!reforge(it.u),'too poor'); S.gold=1e4; const u=give('u0'); ok(!reforge(u.u)); ok(!reforge(999));
  const w={u:++S.uid,id:'3-aa'}; S.equip.armor=w; S.player.hp=pMax(); seq([.1,.1,.1,.1,0,.5,.1,0],.5); ok(reforge(w.u),'equipped gear can be reforged'); ok(S.player.hp<=pMax());
  arena([foe()]); ok(!reforge(it.u),'not in battle');
}],
  ['damaged rolls in a save are cleaned up',()=>{
  const g=normalizeSave({v:2,player:{lvl:3},inv:[{u:1,id:'0-wa',ro:[['atk',3],['fly',9],['hp',-2],['hp','x'],['crit',2.6],['will',1],['mana',4]]},{u:2,id:'u0',ro:[['atk',5]]},{u:3,id:'0-ta',ro:'junk'}],
    shop:{day:1,g:0,stock:[{id:'0-wa',ro:[['bogus',1]]}]}});
  eq(canon(g.inv[0].ro),canon([['atk',3],['crit',3],['will',1]])); eq(g.inv[1].ro,undefined,'uniques never keep rolls'); eq(g.inv[2].ro,undefined); eq(g.shop.stock[0].ro,undefined);
}],
  ['the bag compares each piece with what you wear',()=>{
  S.equip.weapon={u:++S.uid,id:'0-wa'}; const b=give('1-wa'); b.ro=[['will',2]]; const h=cmpHTML(b); ok(/class="up"/.test(h)&&/Will/.test(h)); ok(!/class="down"/.test(h));
  const c=give('0-wb'); ok(/class="down"/.test(cmpHTML(c)),'losing Strike shows in red'); eq(cmpHTML(S.equip.weapon),''); ok(/empty/.test(cmpHTML(give('0-aa'))));
}]
));

})();

// ===== from 29-bag-tools
// Bag Tools tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Bag: sorts best first, by slot, or newest; selling junk sells only Common and Uncommon pieces from the bag, after asking; the gear tab shows tools, rolls and comparisons',()=>steps(
  ['sorts best first, by slot, or newest',()=>{
  const a=give('0-ta'), b=give('3-wa'), c=give('1-aa'); ui.sort='tier'; eq(sortedBag().map(x=>x.u).join(),[b.u,c.u,a.u].join()); ui.sort='slot'; eq(sortedBag().map(x=>x.u).join(),[b.u,c.u,a.u].join());
  ui.sort='new'; eq(sortedBag()[0].u,c.u); ACTIONS.sort('bogus'); eq(ui.sort,'tier');
}],
  ['selling junk sells only Common and Uncommon pieces from the bag, after asking',()=>{
  give('0-wa'); give('1-aa'); const keep=give('2-wa'), u=give('u0'); S.equip.weapon={u:++S.uid,id:'0-wb'};
  ACTIONS.junk(); eq(S.inv.length,4,'asks first'); ACTIONS.junk(); eq(S.inv.map(x=>x.u).sort().join(),[keep.u,u.u].sort().join()); eq(S.gold,sellPrice(ITEM['0-wa'])+sellPrice(ITEM['1-aa'])); ok(S.equip.weapon,'worn gear is safe'); ok(/junk/.test(ui.msg.m));
  arena([foe()]); eq(sellJunk(),null);
}],
  ['the gear tab shows tools, rolls and comparisons',()=>{ const it=give('2-wa'); it.ro=[['will',3]]; give('0-ta'); ui.tab='gear'; const h=renderAll('gear tab'); ok(/data-a="sort"/.test(h)&&/data-a="junk"/.test(h)&&/data-a="reforge"/.test(h)&&/class="roll"/.test(h)&&/class="cmp"/.test(h)); }]
));

test('UI: events, curses and status effects render',()=>{
  richState(); S.ti.clr={0:1}; S.mod={day:S.day,gi:0,id:'volatile'}; ui.tab='gates'; ok(/class="curse-line" title="Cursed: [^"]+"><b class="curse-tag">/.test(renderAll('cursed gate card')));
  S.watches=3; startRun(0); addDot(S.player,'bleed',5,2); addDot(S.run.enemies[0],'poison',4,3); S.run.bless=true; const h=renderAll('battle with effects'); ok(/Bleeding 2/.test(h)&&/5 damage a turn/.test(h)&&/Poisoned 3/.test(h)&&/class="pills"/.test(h)&&/Cursed:/.test(h)&&/Blood-blessed/.test(h));
  S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); fix(.99); roomWon(); for(const id of Object.keys(EVENTS)){ S.run.event=Object.assign({id},id==='pedlar'?{pot:'mp',price:9}:{}); const x=renderAll('event '+id); ok(x.includes(EVENTS[id].name)); }
  ACTIONS.event('pass'); ok(!/event-box/.test(renderAll('after the event')));
});

})();

// ===== from 31-gear-sets
// Gear Sets tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Sets: two and three pieces of one gate set give their bonuses; a gate unique counts toward its set, Tower gear never does (and 2 more)',()=>steps(
  ['two and three pieces of one gate set give their bonuses',()=>{
  const h=pMax(); wear('0-wa'); eq(setCount(0),1); eq(pMax(),h); wear('0-aa'); eq(setCount(0),2); eq(G('hp'),ITEM['0-aa'].stats.hp+15,'2-piece +15 HP');
  wear('0-ta'); eq(setCount(0),3); eq(xb('goldp'),10,'3-piece +10% gold'); S.equip.relic={u:++S.uid,id:'1-ta'}; eq(setCount(0),2); eq(xb('goldp'),0);
}],
  ['a gate unique counts toward its set, Tower gear never does',()=>{
  wear('5-wa'); wear('u5'); eq(setCount(5),2); eq(G('mpow'),ITEM.u5.stats.mpow+8); wear('w10'); eq(setCount(5),2); S.equip.armor={u:++S.uid,id:'w2'}; eq(setCount(5),1);
}],
  ['percent bonuses really apply',()=>{
  arena([foe()],2); const m=dmgMul(); wear('2-wa'); wear('2-aa'); wear('2-tc'); near(dmgMul(),m*1.05,1e-9);
  fresh(); wear('4-wa'); wear('4-aa'); wear('4-tc'); arena([foe()],4); const P=S.player; P.stats.constitution=500; P.hp=pMax(); const hp=P.hp; hurtAlly(P,100); eq(hp-P.hp,95-CON_DR_CAP,'set 5% plus the capped Constitution part');
}],
  ['items show their set and which bonuses are active',()=>{ wear('3-wa'); wear('3-aa'); const it=give('3-ta'); const h=itemCard(it,''); ok(/Choir of Bones set \(2\/3 worn\)/.test(h)); ok(/class="on">2:/.test(h)); ok(!/class="on">3:/.test(h)); { const t=itemCard({u:1,id:'w1'},''); ok(!/set \(/.test(t)&&!/Scavenger|Drowned Vigil/.test(t),'tower uniques join no gate set'); ok(/Unique set: <b>Wardens/.test(t),'but they show their unique set'); } ui.tab='gear'; ok(/Choir of Bones set \(2\/3\)/.test(renderAll('equipment'))); }]
));

})();

// ===== from 41-salvage-and-enchanting
// Salvage And Enchanting tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Salvage: gear breaks into bone dust; uniques and battles refuse; enchanting adds a line where there is room, or re-roll the line you choose, for dust',()=>steps(
  ['gear breaks into bone dust; uniques and battles refuse',()=>{
  const it=give('3-wa'); it.ro=[['hp',5],['atk',3]]; eq(dustValue(it),DUST_TIER[ITEM['3-wa'].tier]+1,'one dust per two lines'); const n=dustValue(it); eq(salvage(it.u),n); eq(S.dust,n); ok(!S.inv.includes(it));
  const uq=give(Object.values(ITEM).find(d=>d.uq).id); eq(salvage(uq.u),0); ok(S.inv.includes(uq));
  give('0-wa'); give('1-wa'); const keep=give('3-wa'); const r=salvageJunk(); eq(r.n,2); eq(r.d,DUST_TIER[0]+DUST_TIER[1]); ok(S.inv.includes(keep));
  arena([foe()]); eq(salvage(keep.u),0);
}],
  ['enchanting adds a line where there is room, or re-roll the line you choose, for dust',()=>{
  const it=give('4-wa'); delete it.ro; const c=enchCost(it); ok(!enchant(it.u,-1),'no dust'); S.dust=1000;
  for(let i=0;i<lineMax(it);i++) ok(enchant(it.u,-1)); eq(it.ro.length,lineMax(it)); ok(!enchant(it.u,-1),'full'); eq(new Set(it.ro.map(r=>r[0])).size,it.ro.length,'no repeated stat');
  eq(S.dust,1000-c*lineMax(it)); const before=it.ro.map(r=>r.join()); ok(enchant(it.u,1)); eq(it.ro[0].join(),before[0]); eq(it.ro[2].join(),before[2]); eq(new Set(it.ro.map(r=>r[0])).size,3);
  ok(!enchant(it.u,7),'no such line'); const uq=give(Object.values(ITEM).find(d=>d.uq).id); ok(!enchant(uq.u,-1));
  it.ro.forEach(r=>{ ok(ROLL_KEYS[r[0]]&&r[1]>=1); }); equip(it.u); ok(enchant(it.u,0),'works on worn gear'); invariants('enchant worn');
  const nm=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(nm.equip.weapon.ro),JSON.stringify(it.ro),'enchanted lines survive a save');
}]
));

test('Salvage: buttons on the Gear tab, dust in the bag header',()=>{
  setLvl(6); const it=give('3-wa'); give('0-ta'); ui.tab='gear'; let h=renderAll('gear'); ok(new RegExp('data-a="salvage" data-k="'+it.u+'"').test(h)&&/data-a="ench"/.test(h)&&/0 dust/.test(h));
  ACTIONS.ench(String(it.u)); h=renderAll('enchant open'); ok(/data-a="enchadd"/.test(h)); ACTIONS.salvage(String(it.u)); ok(S.dust>0); ok(ui.msg&&/Salvaged/.test(ui.msg.m));
  ACTIONS.sjunk(); eq(S.inv.length,1,'asks first'); ACTIONS.sjunk(); eq(S.inv.length,0);
});

})();

// ===== from 62-loadouts
// Loadouts (src/game-phases-town.js): three named setups of worn gear, army and Reserve, and the ultimate; town only, never loses anything.
(function(){
const {test,ok,eq,setLvl,foe,arena,mkMinion,give,renderAll,invariants}=window.LOTD_T;
const bench=o=>{ const m=mkMinion(o); S.army=S.army.filter(x=>x!==m); S.reserve.push(m); return m; };
const allItems=()=>S.inv.concat(Object.values(S.equip).filter(Boolean),...S.army.concat(S.reserve,S.waiting).map(m=>m.eq?Object.values(m.eq).filter(Boolean):[])).map(it=>it.u).sort().join();
const allMinions=()=>S.army.concat(S.reserve,S.waiting).map(m=>m.uid).sort().join();
const setup=()=>{ setLvl(25); S.mode='town'; const w1=give('1-wa'), w2=give('2-wa'), r1=give('0-ta'); equip(w1.u); equip(r1.u); const a=mkMinion({nick:'Ana'}), b=mkMinion({nick:'Bo'}), c=bench({nick:'Cy'}); chooseUlt('toll'); return {w1,w2,r1,a,b,c}; };

test('Loadouts: three empty slots; Save here stores gear, army, Reserve and the ultimate; Use brings it all back',()=>{
  eq(LOADOUT_N,3); eq(S.loadouts.length,3); ok(S.loadouts.every(L=>L.s===null)); eq(loadoutName(1),'Loadout 2');
  const {w1,w2,r1,a,b,c}=setup(); ok(saveLoadout(0)); const s=S.loadouts[0].s;
  eq(s.gear.weapon.join(),w1.u+',1-wa'); eq(s.gear.armor,null); eq(s.army.map(x=>x[0]).join(),[a.uid,b.uid].join()); eq(s.res.map(x=>x[0]).join(),String(c.uid)); eq(s.ult,'toll'); ok(!('skills' in s),'no skills');
  equip(w2.u); unequip('relic'); ok(swapReserve(a.uid,c.uid)); chooseUlt('rise'); const items=allItems(), mins=allMinions();
  const r=useLoadout(0); eq(r.miss.length,0); eq(S.equip.weapon,w1); eq(S.equip.relic,r1); ok(S.inv.includes(w2),'the old piece goes to the bag');
  ok(S.army.includes(a)&&S.army.includes(b)&&!S.army.includes(c)&&S.reserve.includes(c)); eq(S.player.ult,'toll');
  eq(allItems(),items,'no item gained or lost'); eq(allMinions(),mins,'no minion gained or lost'); ok(S.notices[0].m==='Loadout restored: Loadout 1.'); invariants('loadout used');
});

test('Loadouts: a sold item, a fallen minion and gear held by a minion are reported in one notice; nothing else is touched',()=>{
  const {w1,r1,a,b}=setup(); ok(saveLoadout(1)); unequip('weapon'); unequip('relic'); ok(sellItem(w1.u)>0,'sold');
  const g=mkMinion({nick:'Gb',name:'Warren Bandit',kind:'Warren Bandit',armed:true,eq:{weapon:null,armor:null,relic:null}}); giveGear(g.uid,r1.u); eq(g.eq.relic,r1);
  release(a.uid); const items=allItems(), mins=allMinions(), n=S.notices.length;
  const r=useLoadout(1); eq(r.miss.join('; '),'Skeleton Guard Blade (gone); Tunnel Rat Charm (held by a minion); Ana (gone)'.replace('Skeleton Guard Blade',ITEM['1-wa'].name).replace('Tunnel Rat Charm',ITEM['0-ta'].name));
  eq(S.notices.length,n+1,'one notice'); ok(/^Loadout restored: Loadout 2\. Could not restore: .+ \(gone\), .+ \(held by a minion\), Ana \(gone\)\.$/.test(S.notices[0].m),S.notices[0].m); eq(S.notices[0].c,'bad');
  eq(g.eq.relic,r1,'never taken off a minion'); ok(S.army.includes(b)); ok(!S.army.includes(g)&&S.reserve.includes(g),'others step back to the Reserve');
  eq(allItems(),items); eq(allMinions(),mins); invariants('partial');
});

test('Loadouts: the army and Reserve limits hold; a swap needs no free place; no room is reported (and 1 more)',()=>steps(
  ['the army and Reserve limits hold; a swap needs no free place; no room is reported',()=>{
  setLvl(25); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); S.mode='town'; while(S.army.length<slots()) mkMinion({}); const kept=S.army.slice(); ok(saveLoadout(0));
  const x=kept[0]; ok(toReserve(x.uid)); while(S.reserve.length<reserveMax()) bench({}); const y=mkMinion({nick:'Newcomer'}); eq(S.army.length,slots());
  let r=useLoadout(0); eq(r.miss.length,0,'swapped in'); ok(S.army.includes(x)&&S.reserve.includes(y)); eq(S.reserve.length,reserveMax()); eq(S.army.length,slots());
  const z=bench({nick:'Extra'}); S.loadouts[2].s={gear:{weapon:null,armor:null,relic:null},army:kept.map(m=>[m.uid,m.nick]).concat([[z.uid,'Extra']]),res:[],ult:null};
  const mins=allMinions(); r=useLoadout(2); eq(r.miss.join(),'Extra (no room)'); ok(S.reserve.includes(z)); eq(allMinions(),mins); invariants('limits');
}],
  ['refused during a run; Use of an empty slot does nothing; renaming follows the minion rename rules',()=>{
  const {w2}=setup(); ok(!useLoadout(0),'empty slot'); ok(saveLoadout(0)); ok(renameLoadout(0,'  Tower <climb>  ')); eq(loadoutName(0),'Tower climb'); ok(!renameLoadout(0,'<>'));
  equip(w2.u); arena([foe()],0); ok(!saveLoadout(1)); ok(!useLoadout(0)); ok(!renameLoadout(0,'x')); eq(S.equip.weapon,w2,'nothing changed in the run');
}]
));

test('Loadouts: old saves get three empty slots; bad shapes are repaired; stale ids stay until used',()=>{
  const {a}=setup(); ok(saveLoadout(0)); release(a.uid);
  const old=JSON.parse(JSON.stringify(S)); delete old.loadouts; const g=normalizeSave(old); eq(g.loadouts.length,3); ok(g.loadouts.every(L=>L.s===null&&L.n===''));
  const bad=JSON.parse(JSON.stringify(S)); bad.loadouts=[bad.loadouts[0],'junk',{n:'<i>x</i>',s:{gear:{weapon:['a',1]},army:[[1,'A'],'b'],ult:'nope'}},{n:'fourth'}]; const h=normalizeSave(bad);
  eq(h.loadouts.length,3); ok(h.loadouts[0].s.army.some(x=>x[0]===a.uid),'a fallen minion stays listed until the slot is used'); eq(h.loadouts[1].s,null); eq(h.loadouts[2].n,'ixi','cleaned like a nickname');
  eq(h.loadouts[2].s.gear.weapon,null); eq(h.loadouts[2].s.army.length,1); eq(h.loadouts[2].s.res.length,0); eq(h.loadouts[2].s.ult,null);
});

test('Loadouts: the Gear tab strip; Use is one press, Save over a stored slot two; rename; Turkish',()=>{
  setLvl(2); S.mode='town'; ui.tab='gear'; ok(!/h-lo/.test(renderAll('locked')),'not before the Town tab opens');
  setup(); ui.tab='gear'; let h=renderAll('strip'); ok(/h-lo/.test(h)&&(h.match(/class="lo-slot empty"/g)||[]).length===3); ok(/data-a="louse" data-k="0" disabled/.test(h));
  ACTIONS.losave('0'); ok(S.loadouts[0].s,'an empty slot saves at once'); h=renderAll('saved'); ok(/2 worn &middot; 2 in the army/.test(h));
  const w=S.equip.weapon; unequip('weapon'); ACTIONS.losave('0'); eq(ui.confirm,'lo0'); eq(S.loadouts[0].s.gear.weapon[0],w.u,'not yet overwritten'); ok(/Confirm/.test(renderAll('confirm')));
  ACTIONS.losave('0'); eq(ui.confirm,null); eq(S.loadouts[0].s.gear.weapon,null,'overwritten on the second press');
  ACTIONS.loreno('1'); h=renderAll('rename'); ok(/id="lrn"/.test(h)); ui.lrn='Rift'; ACTIONS.loren('1'); eq(loadoutName(1),'Rift'); eq(ui.lren,null);
  eq(trText('Loadouts'),'Donanımlar'); eq(trText('Loadout 3'),'Donanım 3'); eq(trText('2 worn · 5 in the army'),'2 giyili · 5 orduda'); eq(trText('Save here'),'Buraya kaydet');
  eq(trText('Loadout restored: Rift. Could not restore: Bone Blade (gone), Ana (no room).'),'Donanım geri yüklendi: Rift. Geri yüklenemedi: Bone Blade (yok), Ana (yer yok).');
  eq(trText('Loadout restored: Rift.'),'Donanım geri yüklendi: Rift.');
});
})();

// ===== from 78-awakening
// Awakening: gold, bone dust and a boss's hearts raise a unique's own stats (src/game-phases-town.js AWAKENING, item cards in src/ui-panels.js).
(function(){
const {test,ok,eq,setLvl,give,wear,renderAll,cdx,invariants}=window.LOTD_T;
const rich=()=>{ setLvl(30); S.mode='town'; S.gold=1e7; S.dust=1e5; };

test('Awakening: a rank costs gold, dust and hearts, adds its share of the unique\'s stats (not army slots or mana per turn), and stops at the top (and 1 more)',()=>steps(
  ['a rank costs gold, dust and hearts, adds its share of the unique\'s stats (not army slots or mana per turn), and stops at the top',()=>{
  rich(); const it=give('u0'), key='b:The Rat King'; eq(uniqHeart('u0'),key); S.trophies[key]=100;
  const c=awakenCost(it); eq(c.h,1); eq(c.g,AWAKEN_GOLD); eq(c.key,key);
  ok(awaken(it.u)); eq(it.aw,1); eq(S.gold,1e7-c.g); eq(S.dust,1e5-c.d); eq(S.trophies[key],99); ok(T_('awakened')===1&&T_('awakenG')===c.g,'counted');
  eq(itStat(it,'mpow'),Math.round(ITEM.u0.stats.mpow*(1+AWAKEN_K)),'its own stats grow'); eq(itStat(it,'slot'),ITEM.u0.stats.slot,'army slots do not'); eq(itStats(it).mana,Math.round(ITEM.u0.stats.mana*(1+AWAKEN_K)));
  eq(awakenCost(it).h,2,'the next rank wants more hearts'); ok(awakenCost(it).g>c.g,'and more gold');
  for(let i=1;i<AWAKEN_MAX;i++) ok(awaken(it.u),'rank '+(i+1)); eq(it.aw,AWAKEN_MAX); eq(awakenCost(it),null); ok(!awaken(it.u),'no rank past the top');
  eq(itStat(it,'will'),Math.round(ITEM.u0.stats.will*(1+AWAKEN_K*AWAKEN_MAX))); invariants('awakened');
}],
  ['needs every part of the price, in town; never for ordinary gear; Tower uniques take their warden\'s heart',()=>{
  rich(); const it=give('u5'), key=uniqHeart('u5'); eq(key,'b:The Pale Sovereign');
  ok(!awaken(it.u),'no hearts'); S.trophies[key]=1; S.gold=awakenCost(it).g-1; ok(!awaken(it.u),'too poor'); S.gold=1e7; S.dust=0; ok(!awaken(it.u),'no dust');
  S.dust=1e5; S.mode='battle'; ok(!awaken(it.u),'town only'); S.mode='town'; ok(awaken(it.u)); eq(S.trophies[key],undefined,'the last heart is gone');
  const g=give('3-wa'); eq(awakenCost(g),null); ok(!awaken(g.u),'not ordinary gear');
  eq(uniqHeart('w1'),'b:'+TW_BOSS[0]); eq(uniqHeart('w10'),'b:'+TW_BOSS[9]); eq(uniqHeart('w12'),'b:'+TW_BOSS[9],'the last warden\'s three'); ok(awakenScale(ITEM.w12)>awakenScale(ITEM.u5),'Tower uniques cost more');
}]
));

test('Awakening: a worn unique makes you stronger; Sell all keeps the hearts your uniques still need',()=>{
  rich(); wear('u2'); const hp=pMax(); const it=S.equip.armor; S.trophies['b:The Ember Knight']=50; ok(awaken(it.u)); ok(pMax()>hp,'more HP');
  const need=[2,3,4,5].reduce((a,b)=>a+b,0); eq(heartsKept('b:The Ember Knight'),need);
  S.trophies['Tunnel Rat']=4; S.trophies['b:The Crypt Warden']=3; sellAllTrophies();
  eq(S.trophies['b:The Ember Knight'],need,'kept what the armor still needs'); eq(S.trophies['Tunnel Rat'],undefined); eq(S.trophies['b:The Crypt Warden'],undefined,'no unique wants these');
});

test('Awakening: item cards, the Gear tab button, the Codex and Turkish; saves repair it; New Game+ keeps the carried unique\'s ranks',()=>{
  rich(); const it=give('u1'); S.trophies['b:The Crypt Warden']=3; ui.tab='gear';
  let h=renderAll('gear awaken'); ok(new RegExp('data-a="awaken" data-k="'+it.u+'"').test(h),'the button'); ok(h.includes('Awaken I')&&h.includes('Heart of The Crypt Warden 3/1'),'its price');
  ACTIONS.awaken(String(it.u)); eq(it.aw,1); h=renderAll('awakened'); ok(h.includes('Awakened I'),'the tag'); ok(h.includes(String(Math.round(ITEM.u1.stats.atk*(1+AWAKEN_K)))),'the awakened figure');
  wear('u2'); S.trophies['b:The Ember Knight']=1; ok(goals().some(x=>x.t==='A unique you wear can be awakened.'),'What next'); ok(trText('A unique you wear can be awakened.')!=='A unique you wear can be awakened.');
  S.trophies={}; ok(/data-a="awaken"[^>]*disabled/.test(renderAll('poor')),'disabled without hearts');
  ok(cdx('gear').includes('Awaken'),'Codex'); ok(trText(AWAKEN_TXT)!==AWAKEN_TXT&&trText('Awakened II')==='Uyanmış II'&&trText('Awaken III')==='Uyandır III','Turkish');
  const n=give('2-wa'); n.aw=3; const big=give('u3'); big.aw=99; const bad=give('u4'); bad.aw='x';
  const g=normalizeSave(JSON.parse(JSON.stringify(S))), find=u=>g.inv.find(x=>x.u===u);
  ok(!('aw' in find(n.u)),'ordinary gear never'); eq(find(big.u).aw,AWAKEN_MAX); ok(!('aw' in find(bad.u)),'junk dropped'); eq(find(it.u).aw,1,'a good rank stays');
  S.ti.clr={5:1}; ok(startNGP('u1')); const c=S.inv.find(x=>x.id==='u1'); ok(c,'carried'); eq(c.aw,1,'with its rank');
});
})();
