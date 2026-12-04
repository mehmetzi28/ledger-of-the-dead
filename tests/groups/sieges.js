// ===== from 60-sieges
// Siege nights (src/game-phases-town.js): the living march on the necropolis; raids march at nightfall first.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,mkMinion,renderAll,cdx,invariants,canon}=window.LOTD_T;
const town=(lv,b)=>{ setLvl(lv||20); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build=Object.assign({crypt:1,forge:1},b||{}); S.mode='town'; S.run=null; S.watches=WATCHES; siegeTick(); return S.siege; };
const dueTonight=()=>{ S.siege.next=S.day; S.watches=0; endDay(); };
const killWave=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); };
const cmdr=o=>mkMinion(Object.assign({elite:true,traits:['commander'],lvl:12,rankI:2},o));

test('Sieges: they open with the Town tab and two building levels, then come 7 to 10 days ahead, without touching Math.random',()=>{
  eq([SIEGE_BUILT,SIEGE_GAP.join('-'),SIEGE_WAVES].join(),'2,7-10,3');
  ok(!siegeOpen(),'a new game'); S.build={crypt:1}; setLvl(5); ok(townOpen()&&!siegeOpen(),'one level is not enough'); siegeTick(); eq(S.siege.next,0,'nothing scheduled');
  S.mode='town'; S.gold=1e6; S.dust=1e3; const r=Math.random; Math.random=()=>{ throw new Error('the siege day must not use Math.random'); };
  try{ ok(build('forge')); } finally { Math.random=r; }
  ok(siegeOpen()); const gap=S.siege.next-S.day; ok(gap>=7&&gap<=10,'scheduled '+gap+' days ahead');
  const days=new Set(); for(let d=1;d<60;d++){ S.day=d; S.siege.next=0; siegeTick(); days.add(S.siege.next-d); } ok([...days].every(x=>x>=7&&x<=10)&&days.size>=3,'gaps vary between 7 and 10: '+[...days].sort());
  S.siege.next=0; setLvl(1); S.ti={}; S.build={forge:1,ossuary:1}; ok(siegeOpen(),'buildings keep the town open'); invariants('scheduled');
});

test('Sieges: the dawn before brings a notice, a tip and a banner on the Town tab; the exact day stays hidden before that',()=>{
  const g=town(); ui.tab='town'; let h=renderAll('town early'); ok(!/siege-warn/.test(h)&&!/siege-line/.test(h),'no banner, no day shown early'); ok(/b-siege/.test(h),'each building shows its siege perk');
  S.day=g.next-2; S.notices=[]; S.watches=0; endDay(); eq(S.day,g.next-1); ok(S.notices.some(n=>/The living march on the necropolis tomorrow at dusk/.test(n.m)),'a notice at dawn'); eq(g.warned,S.day); eq(T_('siegeWarned'),1);
  h=renderAll('warned'); ok(/class="siege-warn"/.test(h)&&/tomorrow at dusk/.test(h)&&/data-a="cxgo" data-k="sieges"/.test(h),'banner with a Codex link'); ok(/Siege: in 1 day/.test(h));
  ok(TIPS.find(t=>t.id==='siege').when(),'the one-time tip'); ok(STORY_BY.siege0.when(),'first-warning lore');
  ACTIONS.cxgo('sieges'); eq(ui.tab,'codex'); eq(ui.cx,'sieges');
  S.watches=0; S.notices=[]; const before=T_('siegeWarned'); siegeTick(); eq(T_('siegeWarned'),before,'one warning per day');
});

test('Sieges: the day ending (last watch or Rest until dawn) brings the siege after tonight\'s raids have marched; the War table says so',()=>{
  const g=town(); const c=cmdr(), a=mkMinion({lvl:12}), b=mkMinion({lvl:12}); S.day=g.next; ui.tab='gates'; ui.gsub='war';
  ok(/siege-note/.test(renderAll('war on a siege day'))&&/whoever you send will not be on the walls/.test(renderAll('war')),'a real choice, stated'); ok(sendRaid(c.uid,1,[a.uid]));
  const day=S.day; restDay(); eq(S.mode,'siege'); eq(S.day,day,'dawn waits for the siege'); eq(S.raids.length,1,'the raid marched first'); ok(!S.army.includes(c),'the Commander is not on the walls'); ok(S.army.includes(b));
  ok(S.siege.pending); invariants('siege screen'); const h=renderAll('intro'); ok(/class="win siege-intro"/.test(h)&&/The living are at the walls/.test(h)&&/data-a="siegego"/.test(h)&&/marched on a raid tonight/.test(h));
  ok(/Crypt<\/b>: minions have \+5% max HP/.test(h)&&/Forge<\/b>: attackers have 5% less armor/.test(h),'perks listed');
  endDay(); eq(S.mode,'siege','cannot be skipped'); ok(!startRun(0)&&S.mode==='siege','no runs from the siege screen');
  ACTIONS.siegego(); eq(S.mode,'battle'); ok(S.run.siege); invariants('wave 1');
});

test('Sieges: raiders keep their places overnight, so the siege raise goes to the Reserve and nobody waits at the gate at dawn',()=>{
  const g=town(); const c=cmdr(), a=mkMinion({lvl:12}); while(S.army.length<slots()) mkMinion({lvl:12});
  const r=mkMinion({lvl:12}); S.army=S.army.filter(m=>m!==r); S.reserve.push(r); for(let i=0;i<5;i++){ const m=mkMinion({lvl:6}); S.army=S.army.filter(x=>x!==m); S.reserve.push(m); }
  eq(reserveMax()-S.reserve.length,2,'two free Reserve places before the march'); const all=S.army.length+S.reserve.length;
  ok(sendRaid(c.uid,1,[a.uid,r.uid])); S.day=g.next; restDay(); eq(S.mode,'siege'); eq(raidN(),3);
  eq(armyUsed(),slots(),'the army is still full: the raiders keep their places'); eq(S.reserve.length+raidHeld(true),6,'and the one from the Reserve keeps its bench place');
  beginSiege(); fix(.99); killWave(); killWave(); killWave(); eq(S.mode,'raise'); const cs=S.run.corpses; S.player.mana=9999; fix(0);
  tryRaise(cs[0].id,false,false); ok(!cs[0].tried&&/army is full/.test(S.run.events[0].m),'no army place to fill'); ok(/Raise to the Reserve/.test(renderAll('raise')),'Raise to the Reserve offered');
  tryRaise(cs[0].id,false,true); eq(S.reserve.length,6,'raised to the Reserve'); tryRaise(cs[1].id,false,true); eq(S.reserve.length,7); tryRaise(cs[2].id,false,true); eq(S.reserve.length,7,'the raider bench place stays free'); ok(!cs[2].tried);
  S.notices=[]; returnTown(); eq(S.mode,'town'); eq(raidN(),0); eq((S.waiting||[]).length,0,'nobody waits at the gate');
  ok(S.army.includes(c)&&S.army.includes(a),'back in the army'); ok(S.reserve.includes(r),'back on the bench'); eq(S.army.length,slots()); eq(S.reserve.length,8); eq(S.army.length+S.reserve.length,all+2,'everyone, plus the two raised');
  invariants('dawn after a siege with raiders out');
});

test('Sieges: three waves with the between-room heal, no doors, events or raising until the last; the living stand at your level -1 (and 1 more)',()=>steps(
  ['three waves with the between-room heal, no doors, events or raising until the last; the living stand at your level -1',()=>{
  town(20); const m=mkMinion({lvl:12,role:'vanguard'}); dueTonight(); beginSiege(); const r=S.run, P=S.player;
  eq(r.rooms,3); eq(r.di,siegeGate()); ok(r.enemies.every(e=>e.lvl===19&&e.living),'level 19'); eq(r.enemies.map(e=>e.base).join(),'Militia Spearman,Militia Spearman,Crossbowman');
  ui.tab='gates'; ok(/Siege &middot; Wave 1\/3/.test(renderAll('battle')),'header'); ok(/Abandon the walls/.test(renderAll('flee')));
  P.hp=10; P.mana=0; m.hp=1; fix(.99); killWave(); eq(S.mode,'battle','straight on to wave 2'); eq(r.room,1); ok(!r.doors&&!r.event,'no doors or events');
  eq(P.hp,Math.min(pMax(),10+Math.round(pMax()*DIFF.heal)),'the between-room heal'); ok(P.mana>=Math.round(pMana()*DIFF.mana)); ok(m.hp>1);
  ok(r.enemies.some(e=>e.base==='Witch-hunter'&&e.elite),'an elite witch-hunter'); eq(r.corpses.length,0,'nothing to raise between waves');
  killWave(); eq(r.room,2); const b=r.enemies.find(e=>e.boss); eq(b.base,SIEGE_BOSS); eq(b.lvl,20); eq(b.abil,SIEGE_MOVE); ok(BOSS_ABIL[SIEGE_MOVE].warn,'a telegraphed move');
  killWave(); eq(S.mode,'raise'); ok(r.cleared); ok(r.corpses.length>=4,'the raise screen for the last wave'); invariants('won');
  const h=renderAll('raise'); ok(/Siege &middot; The necropolis holds/.test(h)&&/Back to the necropolis/.test(h));
}],
  ['downed minions never shatter, and a kill counts for the quest, the bestiary and mastery',()=>{
  town(); const m=mkMinion({lvl:12}); dueTonight(); beginSiege(); m.hp=0; const q=S.quest.kills; fix(0); killWave(); ok(S.army.includes(m),'home ground'); ok(m.hp>0);
  ok(S.quest.kills>q,'daily quest'); ok(S.kills['Militia Spearman']>=2,'bestiary'); ok(masteryRungs(SIEGE_BOSS)[0].at===MASTERY[1].bossAt,'the captain counts as a boss kind');
  ui.tab='bes'; ok(/The living/.test(renderAll('bestiary'))&&/Militia Spearman/.test(renderAll('bes')));
}]
));

test('Sieges: building perks: Crypt HP, Ossuary thralls, Altar mana, Forge armor',()=>{
  town(20,{crypt:2,ossuary:3,altar:2,forge:3}); const m=mkMinion({lvl:12}); const hp0=m.maxHp; dueTonight(); beginSiege();
  near(m.maxHp,Math.round(hp0*1.1),2,'Crypt 2: +10% max HP'); invariants('crypt perk');
  near(foeArmor(),DIFF.armor[siegeGate()]*(1-.15),1e-9,'Forge 3: 15% less armor');
  const P=S.player; P.mana=0; fix(.99); killWave(); ok(S.army.some(x=>x.thrall),'Ossuary: a fallen attacker rises'); const t=S.army.find(x=>x.thrall); eq(t.lvl,19-SIEGE_OSS_GAP,'Ossuary 3: 2 levels below');
  ok(armyUsed()===S.army.filter(x=>!x.thrall).length,'a thrall holds no slot'); ok(P.mana>=Math.round(pMana()*DIFF.mana)+Math.round(pMana()*.2)-1,'Altar 2: +20% mana at wave 2');
  invariants('thrall'); killWave(); killWave(); returnTown(); ok(!S.army.some(x=>x.thrall),'thralls are gone at dawn'); eq(m.maxHp,hp0,'HP back to normal'); invariants('after');
  ui.tab='town'; ui.bsel='ossuary'; const h=renderAll('town'); ui.bsel=null; ok(/Siege: a fallen attacker rises for you at waves 2 and 3, at its level -2/.test(h));
});

test('Sieges: victory pays gold, bone dust and gear with a bonus line, and is recorded',()=>{
  town(20); dueTonight(); beginSiege(); const g0=S.gold, d0=S.dust||0, inv0=S.inv.length, pay=siegeGoldPay(); seed(11); killWave(); killWave(); killWave();
  ok(S.gold-g0>=pay,'gold '+(S.gold-g0)+' >= '+pay); ok((S.dust||0)>d0,'dust'); ok(S.inv.length>inv0,'gear'); const it=S.inv.filter(x=>S.run.spoils.includes(x.u)&&ITEM[x.id].name===S.run.siegePay.item).pop(); ok(it&&it.ro&&it.ro.length>=1,'a bonus line'); ok(!ITEM[it.id].uq);
  eq(T_('sieges'),1); eq(T_('siegeWins'),1); ok(!S.siege.pending,'settled'); const day=S.day; returnTown(); eq(S.day,day+1,'dawn'); eq(S.mode,'town');
  ok(S.siege.next>=S.day+6&&S.siege.next<=S.day+10,'the next one is scheduled'); const h=S.hist[S.hist.length-1]; ok(h.siege&&h.res==='cleared');
  ui.tab='rec'; ok(/Sieges fought \/ held/.test(renderAll('rec'))); ui.tab='hist'; ok(/Siege on the necropolis/.test(renderAll('hist'))&&/Held/.test(renderAll('hist')));
  ok(STORY_BY.siege1.when()); ok(S.notices.some(n=>/necropolis held/.test(n.m)));
  eq(SIEGE_GOLD*20*(1+(RK[siegeGate()].lv+1)*.5)*(1+siegeGate()*.5)>0,true);
});

test('Sieges: a defeat damages exactly one building (its effects off), costs no XP, and a two-press repair for half its level\'s gold restores it (and 1 more)',()=>steps(
  ['a defeat damages exactly one building (its effects off), costs no XP, and a two-press repair for half its level\'s gold restores it',()=>{
  town(20,{crypt:2,forge:1}); const xp=S.player.xp=50; dueTonight(); beginSiege(); fix(.99); S.player.hp=0; ok(playerFalls()); eq(S.mode,'defeat'); eq(S.player.xp,xp,'no XP lost');
  const k=S.siege.dmg; ok(k==='crypt'||k==='forge','one built building'); eq(bl(k),0,'its effects are off'); eq(blRaw(k),k==='crypt'?2:1,'never deleted'); eq(buildCost(k),null,'repair before upgrading');
  ok(/class="win siege-lost"/.test(renderAll('lost'))&&/Wait for dawn/.test(renderAll('lost'))); returnTown(); eq(S.mode,'town'); eq(T_('siegeLosses'),1); ok(STORY_BY.siegeL.when());
  invariants('damaged'); ui.tab='town'; let h=renderAll('damaged'); ok(/siege-dmg/.test(h)&&/Damaged/.test(h)&&/data-a="repair"/.test(h));
  const c=repairCost(); eq(c,Math.round(BUILD_COST[Math.max(0,blRaw(k)-1-(BUILD[k].step||0))][0]*SIEGE_REPAIR)); S.gold=c; ACTIONS.repair(); eq(S.siege.dmg,k,'first press asks'); ok(/Confirm: repair for/.test(renderAll('confirm')));
  ACTIONS.repair(); eq(S.siege.dmg,null); eq(S.gold,0); ok(bl(k)>0,'works again'); invariants('repaired');
}],
  ['a defeat while a building is damaged costs 10% of your gold (capped) and damages nothing more; fleeing counts as a defeat',()=>{
  town(20,{crypt:1,forge:1,ossuary:1}); S.siege.dmg='forge'; S.gold=1000; dueTonight(); beginSiege(); flee(); eq(S.mode,'defeat','fleeing is a defeat'); eq(S.siege.dmg,'forge','still one');
  eq(S.gold,1000-Math.min(100,Math.round(siegeGoldPay()*SIEGE_FINE_MAX/SIEGE_GOLD))); returnTown(); eq(S.hist[S.hist.length-1].res,'fled');
  S.gold=1e7; dueTonight(); beginSiege(); S.player.hp=0; playerFalls(); ok(1e7-S.gold<=Math.round(siegeGoldPay()*SIEGE_FINE_MAX/SIEGE_GOLD),'capped'); invariants('fined');
}]
));

test('Sieges: the fine is a whole number of gold even when the cap is the smaller side (and 1 more)',()=>steps(
  ['the fine is a whole number of gold even when the cap is the smaller side',()=>{
  town(10,{crypt:1,forge:1,ossuary:1}); S.ngp=1; S.siege.dmg='forge'; const cap=siegeGoldPay()*SIEGE_FINE_MAX/SIEGE_GOLD; ok(cap%1,'a cap that does not divide evenly: '+cap);
  S.gold=1e6; const g0=S.gold; dueTonight(); beginSiege(); flee(); ok(Number.isInteger(S.gold),'gold '+S.gold); eq(g0-S.gold,Math.round(cap)); invariants('fine');
}],
  ['closing the tab mid-siege starts it again from wave 1 on load; old saves get a first siege; New Game+ resets it',()=>{
  town(20,{ossuary:2}); mkMinion({lvl:12}); dueTonight(); beginSiege(); fix(.99); killWave(); ok(S.army.some(m=>m.thrall));
  const snap=JSON.parse(JSON.stringify(snapshot())); ok(snap.siege.pending,'kept pending'); ok(!snap.army.some(m=>m.thrall),'thralls never saved'); eq(snap.watches,0);
  const g=normalizeSave(snap); applyLoaded(g); eq(S.mode,'siege','the siege again'); eq(S.run,null); beginSiege(); eq(S.run.room,0,'from wave 1'); invariants('reloaded');
  const old=JSON.parse(JSON.stringify(Object.assign({},S,{mode:'town',run:null,watches:3}))); delete old.siege; const o=normalizeSave(old); eq(canon(o.siege),canon({next:0,pending:false,dmg:null,warned:0}),'safe defaults');
  applyLoaded(o); ok(S.siege.next>=S.day+7&&S.siege.next<=S.day+10,'old saves that meet the unlock get one 7-10 days out');
  eq(normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{siege:{next:-4,pending:'x',dmg:'castle'}})).siege.dmg,null,'repaired');
  S.siege.dmg='crypt'; S.ti.clr[5]=1; S.mode='town'; S.run=null; ok(startNGP()); eq(canon(S.siege),canon({next:0,pending:false,dmg:null,warned:0}),'New Game+ resets it with the town'); ok(!siegeOpen());
}]
));

test('Sieges: "off":["siege"] (the bot switch) keeps the living away; nothing else changes in seeded play without them',()=>{
  town(20); const keep=siegeOpen; try{ siegeOpen=()=>false; S.siege.next=S.day; S.watches=0; const d=S.day; endDay(); eq(S.mode,'town'); eq(S.day,d+1,'straight to dawn'); } finally { siegeOpen=keep; }
  const play=on=>{ fresh(15); S.ti={clr:{0:1,1:1}}; S.build=on?{crypt:1,forge:1}:{}; S.siege.next=on?S.day+5:0; mkMinion({lvl:12}); seed(4242); S.watches=WATCHES; startRun(1); const out=[];
    for(let i=0;i<60&&S.mode==='battle';i++){ act('strike'); out.push(S.player.hp,S.run.enemies.map(e=>e.hp).join()); } out.push(Math.random()); return out.join('|'); };
  const a=play(false), b=play(true); ok(a.length>40,'a real fight'); eq(a,b,'the same fight and the same random stream with a siege scheduled');
});

test('Sieges: the Codex, How to play, the screens and Turkish',()=>{
  town(); const h=cdx('sieges'); ok(/every 7 to 10 days/.test(h)&&/3 waves on the normal battle screen/.test(h)&&/Inquisitor Captain/.test(h)&&/50% of its current level/.test(h)&&/10% of the gold you carry/.test(h),'built from the constants');
  ok(/Buildings on the walls/.test(h)&&/Minions have \+5% max HP per level/.test(h));
  ok(HELP_LATER().some(x=>x[0]==='Sieges'&&x[2]),'How to play');
  for(const s of ['The living march on the necropolis tomorrow at dusk','The living are at the walls','Man the walls','Siege · Wave 1/3 · Turn 2','Abandon the walls','Siege · The walls fell','Wait for dawn','Sieges fought / held','Siege on the necropolis',
    'Burned in the last siege. Its effects, siege perk included, are lost until it is repaired. Repairs cost gold only','The living break and run. Their dead are yours','Siege: in 1 day',
    'They fired the Crypt: its effects are lost until you repair it in town for 2500 gold','The Ossuary stirs: Wren, once a Crossbowman, rises to fight for you tonight',
    'Order the raid for tonight · 60% odds','War table · 1 tonight','marches at nightfall, back at dawn',"Tonight's raid on the Rat Warren lapses: its Commander is gone"]) ok(trText(s)!==s,'Turkish: '+s);
  eq(trText('Siege: in 1 day'),'Kuşatma: 1 gün sonra'); ok(STORY.filter(s=>/^siege/.test(s.id)).every(s=>trText(s.m)!==s.m&&trText(s.t)!==s.t),'lore in Turkish');
  ok(BOSS_LINES[SIEGE_BOSS].every(l=>trText(l)!==l),'the captain speaks Turkish');
  ok(SIEGE_NAMES.every(n=>IC[n]&&MAT[n]),'each of the living has an icon and colours'); ok(SIEGE_NAMES.every(n=>!/#(2a3a8a|5a3a9a)/i.test(MAT[n][1])),'no blue or purple');
});
test('Sieges: every wave starts like a room, so Swift hastes and Stitched is fresh',()=>{
  town(20); const m=mkMinion({lvl:12,traits:['swift','stitched']}); m.sx=1; dueTonight(); beginSiege();
  ok(hasSt(m,'hasted'),'Swift'); ok(!m.sx,'Stitched unused'); m.sx=1; killWave(); eq(S.run.room,1); ok(!m.sx,'fresh again at wave 2');
});
})();

// ===== from 74-siege-guard
// Siege guard and wall (src/game-phases-town.js SIEGE NIGHTS): guard one building, send up to 2 Reserve minions to the wall.
(function(){
const {test,ok,eq,fix,setLvl,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const town=b=>{ setLvl(20); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build=Object.assign({crypt:1,forge:3,altar:2},b||{}); S.mode='town'; S.run=null; S.watches=WATCHES; siegeTick(); return S.siege; };
const night=()=>{ S.siege.next=S.day; S.watches=0; endDay(); eq(S.mode,'siege'); };
const bench=o=>{ const m=mkMinion(Object.assign({lvl:12,role:'striker',row:'b'},o)); S.army=S.army.filter(x=>x!==m); (S.reserve=S.reserve||[]).push(m); return m; };
const lose=()=>{ fix(.99); S.player.hp=0; ok(playerFalls()); };
const killWave=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); };

test('Siege guard: defaults to the highest-level building, is chosen with chips, and is cleared after the night (and 1 more)',()=>steps(
  ['defaults to the highest-level building, is chosen with chips, and is cleared after the night',()=>{
  town(); mkMinion({lvl:12}); night(); eq(S.siege.guard,'forge','highest level by default');
  let h=renderAll('intro'); ok(/Guard a building/.test(h)&&/data-a="sguard" data-k="altar"/.test(h)&&/data-a="sguard" data-k="forge" aria-pressed="true"/.test(h),'chips, the default pressed');
  ok(!siegeGuard('ossuary'),'not built'); ACTIONS.sguard('altar'); eq(S.siege.guard,'altar');
  beginSiege(); fix(.99); killWave(); killWave(); killWave(); eq(S.mode,'raise'); ok(S.run.events.some(e=>/The Altar stood under your guard all night/.test(e.m)),'the result names it');
  returnTown(); eq(S.mode,'town'); ok(!('guard' in S.siege)&&!('wall' in S.siege),'cleared at dawn'); invariants('guard won');
}],
  ['a lost or fled siege never burns the guarded building; with nothing else standing it costs the fine',()=>{
  mkMinion({lvl:12}); for(let i=0;i<30;i++){ town(); night(); siegeGuard('forge'); beginSiege(); if(i%2) lose(); else ACTIONS.flee(); eq(S.mode,'defeat');
    ok(S.siege.dmg&&S.siege.dmg!=='forge','burned '+S.siege.dmg); ok(/The Forge you guarded was spared/.test(S.run.siegeLoss)); returnTown(); S.siege.dmg=null; }
  town({crypt:0,altar:0}); delete S.build.crypt; delete S.build.altar; S.gold=1000; night(); eq(S.siege.guard,'forge'); beginSiege(); lose();
  eq(S.siege.dmg,null,'nothing burned'); ok(S.gold<1000,'the fine'); ok(/With the Forge under guard they took what they could carry instead: \d+ gold/.test(S.run.siegeLoss));
  ok(/With the Forge under guard/.test(renderAll('defeat'))); returnTown(); invariants('fine');
  town(); S.siege.dmg='altar'; night(); ok(!/Guard a building/.test(renderAll('damaged')),'no picker while a building lies in ruins');
}]
));

test('Siege wall: up to 2 Reserve minions fight in the front row, hold no army place, and go back to the Reserve after a win, a loss or flight',()=>{
  for(const end of ['win','lose','flee']){
    town(); while(armyUsed()<slots()) mkMinion({lvl:12}); const a=bench({lvl:14}), b=bench({lvl:13}), c=bench({lvl:12}); night();
    let h=renderAll('intro'); ok(/On the wall &middot; 0\/2/.test(h)&&h.includes('data-a="swall" data-k="'+a.uid+'"'));
    ACTIONS.swall(String(a.uid)); ACTIONS.swall(String(b.uid)); ok(!siegeWallPick(c.uid),'two at most'); ok(renderAll('full').includes('data-a="swall" data-k="'+c.uid+'" aria-pressed="false" disabled'));
    const nRes=S.reserve.length; beginSiege(); ok(S.army.includes(a)&&S.army.includes(b)&&!S.reserve.includes(a),'on the wall'); ok(a.wall&&rowOf(a)==='f'&&rowOf(b)==='f','front row'); eq(a.row,'b','own row kept');
    eq(armyUsed(),slots(),'no army place taken'); ok(!reserveRoom()||S.reserve.length+2<reserveMax(),'their Reserve places stay theirs'); eq(S.reserve.length,nRes-2);
    ok(/ATK [0-9]+ &middot; Wall/.test(renderAll('battle')),'marked on cards'); invariants('wall battle '+end);
    if(end==='win'){ fix(.99); killWave(); killWave(); killWave(); eq(S.mode,'raise'); } else if(end==='lose') lose(); else ACTIONS.flee();
    returnTown(); eq(S.mode,'town'); ok(S.reserve.includes(a)&&S.reserve.includes(b)&&!S.army.includes(a),'back in the Reserve after '+end); ok(!a.wall&&!b.wall); eq(a.hp,a.maxHp); eq(armyUsed(),slots()); invariants('wall home '+end);
  }
});

test('Siege wall: raiders and minions waiting at the gate cannot be chosen; an empty Reserve hides the picker (and 1 more)',()=>steps(
  ['raiders and minions waiting at the gate cannot be chosen; an empty Reserve hides the picker',()=>{
  town(); mkMinion({lvl:12}); night(); ok(!/On the wall/.test(renderAll('no reserve')),'hidden'); ok(!siegeWallPick(S.army[0].uid),'army minions cannot go');
  returnTown(); town(); mkMinion({lvl:12}); const w=bench(); S.reserve=S.reserve.filter(m=>m!==w); S.waiting=[w]; const r=bench(); S.reserve=S.reserve.filter(m=>m!==r); S.raids=[{di:1,units:[r],res:[r.uid]}];
  night(); ok(!siegeWallPick(w.uid)&&!siegeWallPick(r.uid),'not from the gate or a raid'); ok(!/data-a="swall"/.test(renderAll('none free')));
  S.siege.wall=[w.uid]; beginSiege(); ok(!S.army.includes(w),'a stale pick is ignored');
}],
  ['saving mid-siege puts the wall back in the Reserve, keeps tonight\'s choices, and the siege starts again',()=>{
  town(); mkMinion({lvl:12}); const a=bench(); night(); siegeGuard('altar'); siegeWallPick(a.uid); beginSiege(); a.hp=1;
  const snap=JSON.parse(JSON.stringify(snapshot())); ok(snap.reserve.some(m=>m.uid===a.uid&&!m.wall&&m.hp===m.maxHp),'saved in the Reserve, healed'); ok(!snap.army.some(m=>m.uid===a.uid),'not saved in the army');
  ok(S.army.includes(a),'the live game is untouched'); applyLoaded(normalizeSave(snap)); eq(S.mode,'siege'); eq(S.siege.guard,'altar'); eq(S.siege.wall.join(),String(a.uid));
  beginSiege(); ok(S.army.some(m=>m.uid===a.uid&&m.wall),'back on the wall'); invariants('reloaded wall');
  ok(!('guard' in normalizeSave(Object.assign(JSON.parse(JSON.stringify(snap)),{siege:{next:0,pending:false,guard:'altar',wall:[1]}})).siege),'only kept while pending');
}]
));

})();

// ===== from 98-siege2
// Sieges 2.0, R14 PR A (src/game-siege2.js): five tiers, three walls, the Inquisition's bosses.
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,mkMinion,renderAll,cdx,invariants,canon}=window.LOTD_T;
const town=(lv,b)=>{ fresh(lv||40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build=Object.assign({crypt:1,forge:1},b||{}); S.mode='town'; S.run=null; S.watches=WATCHES; S.dread=30; siegeTick(); return S.siege; };
const night=(tier,road)=>{ const g=sg(); if(tier>1) g.tier=tier; S.siege.next=S.day; S.watches=0; endDay(); if(road) siegeRoadPick(road); };
const killWave=()=>{ for(let i=0;i<3;i++){ const more=!!(S.run&&S.run.rank2&&S.run.rank2.length); S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); if(!more) break; } };   // R39: a second rank comes in when the first falls
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
test('Siege tiers: two held in a row raise the tier, a loss lowers it, dread shifts the night; the save keeps it',()=>{
  const g=town(); eq(siegeTier(),1); ok(!('tier' in g)&&!('streak' in g),'nothing written on a new save');
  const R0=Math.random; Math.random=()=>{ throw new Error('tiers never roll'); }; try{ stierMove(true); eq(g.streak,1); stierMove(true); eq(g.tier,2); eq(g.streak,0); } finally { Math.random=R0; }
  ok(S.notices.some(n=>/tier 2, Templars/.test(n.m)),'announced'); stierMove(true); stierMove(true); eq(g.tier,3);
  stierMove(true); eq(g.streak,1); stierMove(false); eq(g.tier,2,'a loss lowers it'); eq(g.streak,0,'and breaks the streak');
  g.tier=5; stierMove(true); stierMove(true); eq(g.tier,5,'tier 5 is the top'); g.tier=1; stierMove(false); eq(g.tier,1,'tier 1 is the bottom');
  g.tier=3; S.dread=5; eq(siegeTier(),2,'Calm: one lower'); S.dread=90; eq(siegeTier(),4,'Terror: one higher'); S.dread=30; eq(siegeTier(),3);
  STIERS_ON=false; try{ eq(siegeTier(),1,'"off":["siegetiers"]'); } finally { STIERS_ON=true; }
  eq([1,2,3,4,5].map(siegeRooms).join(),'3,3,4,4,5','waves by tier'); eq([1,2,3,4,5].map(t=>siegeBossName(t)).join(),SIEGE_BOSS+','+SIEGE_BOSS+',The Witchfinder General,The Saint of Pyres,The Grand Inquisitor');
  g.streak=1; const c=normalizeSave(JSON.parse(JSON.stringify(S))); eq(c.siege.tier,3); eq(c.siege.streak,1);
  const bad=JSON.parse(JSON.stringify(S)); bad.siege={next:1,pending:false,dmg:null,warned:0,tier:9,streak:-2}; const nb=normalizeSave(bad); eq(nb.siege.tier,5); eq(nb.siege.streak,0,'repaired');
  invariants('tiers');
});
test('Siege tiers: each tier brings its own living with kits, its waves and its pay; the rooms follow the tier',()=>{
  const seen=new Set(), pay={};
  for(const t of [1,2,3,4,5]){ town(40,{crypt:2,forge:2}); mkMinion({lvl:40}); night(t); eq(siegeTier(),t); pay[t]=siegeGoldPay(); beginSiege(); const r=S.run; eq(r.tier,t); eq(r.rooms,siegeRooms(t));
    for(let w=0;w<r.rooms;w++){ eq(r.room,w); r.enemies.concat(r.rank2||[]).forEach(e=>seen.add(e.base)); if(w===0&&t>1) ok(r.enemies[0].base==='Templar Shieldwall'&&r.enemies[0].elite,'tier '+t+': a Templar elite leads'); if(w===r.rooms-1) eq(r.enemies.find(e=>e.boss).base,siegeBossName(t)); if(t>=RANK_TIER) ok(r.rank2&&r.rank2.length,'tier '+t+': two ranks'); killWave(); }
    eq(S.mode,'raise',t+' won'); returnTown(); }
  Object.values(SIEGE2_FOES).forEach(f=>{ ok(seen.has(f[0]),f[0]+' comes'); ok(KITS[KIT_OF[f[0]]],f[0]+' has a kit'); });
  [2,3,4,5].forEach(t=>near(pay[t]/pay[1],STIER_PAY[t-1],.02,'tier '+t+' pays x'+STIER_PAY[t-1]));
  invariants('every tier');
});
test('Siege walls: the North road adds a foe, doubles the Bell Tower and pays more; the River gate thins and hardens; the Graveyard raises two',()=>{
  town(40,{bell:3,ossuary:3}); mkMinion({lvl:40}); night(1,'north'); eq(sg().road,'north'); const pn=siegeGoldPay(); beginSiege(); let r=S.run; eq(r.road,'north'); eq(r.enemies.length,4,'one more foe');
  const b=r.enemies[0]; ok(b.dots&&b.dots.bleed&&b.dots.bleed.d>=Math.round(b.maxHp*.04)-1,'Caltrops twice'); killWave(); killWave(); ok(r.enemies.find(e=>e.boss).stun>=2,'the Great bells twice');
  r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); returnTown();
  town(40,{bell:3,ossuary:3}); mkMinion({lvl:40}); night(1); const pg=siegeGoldPay(); near(pn/pg,1.25,.02,'the North road pays 25% more');
  siegeRoadPick('river'); const pr=siegeGoldPay(); near(pr/pg,1.15,.02,'the River gate 15%'); beginSiege(); r=S.run; eq(r.enemies.length,2); ok(r.enemies.every(e=>e.elite),'all elites'); killWave(); killWave();
  const B=r.enemies.find(e=>e.boss), ab=BOSS_ABIL[B.abil].every-(B.fast||0); ok(B.abilT>=ab+1,'the boss a turn late'); killWave(); returnTown();
  town(40,{ossuary:3}); mkMinion({lvl:40}); night(1,'grave'); ok(!('road' in sg()),'the Graveyard is the usual wall'); beginSiege(); fix(.99); killWave(); eq(S.army.filter(m=>m.thrall).length,2,'the Ossuary raises two');
  ok(!siegeRoadPick('north'),'only on the intro screen'); returnTown(); ok(!('road' in sg()),'tonight only'); invariants('walls');
});
test('Siege tier 4: the crusaders burn the strongest perk you did not guard, for that night only',()=>{
  town(40,{crypt:3,forge:2,altar:1}); const m=mkMinion({lvl:40}), hp0=m.maxHp; night(4); siegeGuard('forge'); eq(siegeBurnPick(),'crypt'); ok(/burnt tonight/.test(renderAll('intro')));
  siegeGuard('crypt'); eq(siegeBurnPick(),'forge','the guard spares it'); siegeGuard('forge'); beginSiege(); eq(S.run.burnt,'crypt'); eq(m.maxHp,hp0,'no Crypt HP tonight'); near(foeArmor(),DIFF.armor[siegeGate()]*(1-.10),1e-9,'the Forge still works');
  returnTown(); town(40,{crypt:3}); night(3); eq(siegeBurnPick(),null,'not below tier 4'); invariants('burnt');
});
test('Siege bosses: the Witchfinder marks and burns and keeps Iron Faith; the Saint preaches, burns a column and rises once; the Grand Inquisitor absolves behind his Templars',()=>{
  town(40); const a=mkMinion({lvl:40,role:'vanguard'}), b=mkMinion({lvl:40,role:'striker'}); night(3); beginSiege(); const r=S.run; while(r.room<r.rooms-1) killWave();
  const W=r.enemies.find(e=>e.boss); eq(W.base,'The Witchfinder General'); ok(W.faith&&!addSt(W,'hexed',2)&&!addSt(W,'sundered',2),'Iron Faith'); fix(.5);
  fireAbility(W,'witchmark'); const mk=S.army.find(m=>m.wmk>r.turn); ok(mk,'a minion is marked'); const t0=mk.hp; hurtAlly(mk,100,'phys'); eq(t0-mk.hp,Math.min(t0,150),'+50% damage on the marked');
  mk.maxHp=mk.hp=1e6; const h1=mk.hp; fireAbility(W,'pyre'); ok(mk.hp<h1&&mk.dots&&mk.dots.burn,'the Pyre Sentence finds the marked'); ok(BOSS_ABIL.pyre.warn,'telegraphed');
  allies().forEach(clearAll); ok(!mk.wmk,'the mark ends with the wave'); returnTown();
  town(40); mkMinion({lvl:40,role:'vanguard'}); mkMinion({lvl:40,role:'striker'}).row='b'; night(4); beginSiege(); const r2=S.run; while(r2.room<r2.rooms-1) killWave();
  const P=r2.enemies.find(e=>e.boss); eq(P.base,'The Saint of Pyres'); const f0=foeBlowK(P); fireAbility(P,'sermon'); near(kitAtk(P)/f0,SERMON_K,1e-9,'the Sermon');
  const hs=S.army.map(m=>m.hp); fireAbility(P,'pillar'); eq(S.army.filter((m,i)=>m.hp<hs[i]).length,2,'a column: one front, one back');
  P.phase2=true; hurtFoe(P,P.hp+10,'phys'); ok(P.hp>0&&P.martyrU,'the Martyr rises'); near(P.hp,Math.round(P.maxHp*MARTYR_HP),1); hurtFoe(P,P.hp+10,'phys'); ok(P.hp<=0,'only once'); returnTown();
  town(40); mkMinion({lvl:40}); night(5); beginSiege(); const r3=S.run; eq(r3.rooms,5); while(r3.room<r3.rooms-1) killWave();
  const G=r3.enemies.find(e=>e.boss); eq(G.base,'The Grand Inquisitor'); ok(r3.enemies.some(e=>e.base==='Templar Shieldwall'),'his Templars'); r3.enemies.forEach(e=>{ if(e!==G) e.hp=Math.round(e.maxHp/2); });
  G.hp=Math.round(G.maxHp*.4); checkPhase(); eq(G.twist,'absolve'); ok(r3.enemies.filter(e=>e!==G).every(e=>e.hp>e.maxHp/2),'Absolution heals the living');
  const g0=G.hp; hurtFoe(G,1000,'phys'); const d1=g0-G.hp; r3.enemies.forEach(e=>{ if(e.base==='Templar Shieldwall') e.hp=0; }); const g1=G.hp; hurtFoe(G,1000,'phys'); ok(g1-G.hp>d1*1.8,'the shelter falls with the Templars');
  invariants('bosses');
});
const foeBlowK=e=>kitAtk(e);
test('Sieges 2.0 on screen: the intro shows the tier and the walls, the Town tab the tier, the Codex the tiers, and every new line has Turkish',()=>{
  const g=town(40,{bell:1}); g.tier=3; tally('sieges'); ui.tab='town'; ok(/Siege tier 3: Inquisition/.test(renderAll('town')),'the Town tab');
  night(3); let h=renderAll('intro'); ok(/Tier 3: Inquisition/.test(h)&&/4 waves/.test(h),'the tier'); ok(/data-a="sroad" data-k="north"/.test(h)&&/River gate/.test(h)&&/Hold the wall/.test(h),'the walls');
  ACTIONS.sroad('river'); eq(sg().road,'river'); ok(/aria-pressed="true">River gate/.test(renderAll('river')));
  S.mode='town'; S.run=null; const cx=cdx('sieges'); ok(/Siege tiers/.test(cx)&&/Templars/.test(cx)&&/North road/.test(cx)&&/Hound Master/.test(cx),'the Codex'); ok(/The Grand Inquisitor/.test(cdx('bosses')));
  const L=[].concat(STIERS.map(t=>t.name),STIERS.map(t=>t.rule),ROAD_IDS.map(k=>ROADS[k].name),ROAD_IDS.map(k=>ROADS[k].desc),['witchmark','pyre','pillar','sermon'].map(k=>BOSS_ABIL[k].desc),[TWISTS.absolve.name,TWISTS.absolve.desc],
    Object.values(SBOSS_PASSIVE).flat(),SIEGE_BOSSES.slice(1).map(n=>BOSS_LINES[n]).flat(),[PHASE_LINES['The Grand Inquisitor']]);
  L.forEach(s=>ok(tr(s)!==s,'Turkish: '+s));
  ['The Witchfinder General brands Ash with the Mark of the Witch: it takes 50% more damage for 3 turns.','The Saint of Pyres falls, and rises again in a pillar of flame: the Martyr (+120 HP).','The Inquisition takes your measure: the next sieges come at tier 4, Crusade.','The crusaders fire the Crypt: its siege perk is lost for the night.','The Grand Inquisitor comes through the smoke.']
    .forEach(s=>ok(tr(s)!==s,'Turkish: '+s));
  ok(SIEGE_NAMES.every(n=>IC[n]&&MAT[n]),'icons'); ok(SIEGE_BOSSES.every(n=>bossKind(n)),'bosses for mastery');
});
test('Siege works: built once in town, each serves every siege: caltrops, oil, palisade, catapult and the Ward stones',()=>{
  const g=town(40,{crypt:1,forge:1}); S.gold=0; S.dust=0; ok(!buildWork('caltrops'),'gold first'); S.gold=1e5; S.dust=500;
  WORK_IDS.forEach(k=>ok(buildWork(k),k)); ok(!buildWork('oil'),'once'); eq(S.gold,1e5-WORK_IDS.reduce((a,k)=>a+WORKS[k].g,0)); eq(S.dust,500-WORK_IDS.reduce((a,k)=>a+WORKS[k].d,0)); eq(Object.keys(g.works).length,5);
  const c=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(c.siege.works),JSON.stringify(g.works),'saved');
  const v=mkMinion({lvl:40,role:'vanguard'}); night(1); beginSiege(); const r=S.run;
  ok(r.enemies.every(e=>e.dots&&e.dots.bleed),'caltrops'); ok(r.enemies.filter(e=>rowOf(e)==='f').every(e=>e.hp<e.maxHp),'oil on the front row'); ok(v.mw>=Math.round(v.maxHp*PALISADE_K)-1,'the palisade');
  fix(.99); r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); ok(r.enemies.every(e=>e.hp<=e.maxHp*(1-CATAPULT_K)+1),'the catapult');
  const b=r.enemies[0]; const P=S.player, h=P.hp; ok(wardStone(b,'decree'),'the stones break a Decree'); ok(!wardStone(b,'decree'),'once a wave'); ok(!wardStone(b,'purge'),'not every move'); r.wsU=0; fireAbility(b,'decree'); eq(P.hp,h,'a broken Decree does nothing');
  r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); eq(r.wsU,0,'the stones are whole again next wave');
  returnTown(); ui.tab='town'; const hh=renderAll('works'); ok(/Siege works/.test(hh)&&/Corpse catapult/.test(hh)&&/built/.test(hh)); invariants('works');
});
test('The Inquisition: a passage at each new tier, then the Purge; breaking it brings the peace and a heart, losing it drops the tier',()=>{
  let g=town(40); for(let i=0;i<8;i++) stierMove(true); eq(g.tier,5); eq(g.arc,4,'four passages'); ok(S.notices.some(n=>/The last crusade/.test(n.m)),'the arc'); eq(g.pd,1,'the Purge is due'); eq(T_('stier5'),1);
  S.dread=5; eq(siegeTier(),5,'the Purge ignores the dread'); mkMinion({lvl:40}); night(5); eq(siegeRoad(),'all','every wall'); ok(!siegeRoadPick('north'),'no wall to choose'); ok(!/data-a="sroad"/.test(renderAll('purge intro')),'no wall chips');
  beginSiege(); let r=S.run; ok(r.purge); eq(r.rooms,PURGE_WAVES); ok(r.enemies.length>=1&&r.rank2&&r.rank2.length>=1,'the Purge comes in two ranks'); while(r.room<r.rooms-1) killWave(); eq(r.enemies.find(e=>e.boss).base,'The Grand Inquisitor'); killWave(); eq(S.mode,'raise');
  ok(!g.pd); eq(g.tier,PURGE_RESET); eq(g.purge.won,1); ok(g.peace.until>S.day+PEACE_DAYS-1); eq(S.trophies['b:The Inquisition'],1,'his heart'); ok(hfInfo('The Inquisition'),'the Forge works it'); eq(T_('purgeWon'),1);
  returnTown(); ok(dreadOf()<=PEACE_DREAD+1,'Calm (one dawn of drift)'); ok(siegePeace()); S.day+=5; siegeTick(); eq(g.next,0,'no siege in the peace'); ui.tab='town'; ok(/The Inquisition's peace/.test(renderAll('peace')));
  S.day=g.peace.until; siegeTick(); ok(g.next>S.day,'the sieges return'); const c=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(c.siege.purge),JSON.stringify(g.purge)); eq(c.siege.peace.until,g.peace.until);
  g=town(40); g.tier=4; stierMove(true); stierMove(true); eq(g.pd,1); mkMinion({lvl:40}); night(5); beginSiege(); S.run.enemies.forEach(e=>{ e.hp=1e9; e.maxHp=1e9; }); S.army.forEach(m=>{ m.hp=0; }); siegeLost(false); siegeEnd(); ok(!g.pd,'lost'); eq(g.tier,PURGE_RESET); ok(!g.peace,'no peace');
  invariants('purge');
});
test('Sieges 2.0, part two on screen: the planning card once warned, the titles, the Codex and Turkish',()=>{
  const g=town(40); g.tier=3; S.day=g.next-1; ui.tab='town'; const h=renderAll('plan'); ok(/siege-plan/.test(h)&&/Tier 3: Inquisition/.test(h)&&/Exorcist \(Sapper\)/.test(h)&&/The Witchfinder General/.test(h),'the waves with kits'); ok(siegeRoadPick('north'),'the wall can be picked the day before'); eq(sg().road,'north');
  ['s_unburnt','s_road','s_tiers','s_pyre','s_works'].forEach(id=>ok(TITLE[id],id)); g.arc=4; S.mode='town'; const cx=cdx('sieges'); ok(/Siege works/.test(cx)&&/The last crusade/.test(cx));
  [].concat(WORK_IDS.map(k=>WORKS[k].name),WORK_IDS.map(k=>WORKS[k].desc),SIEGE_ARC.map(a=>a.name),SIEGE_ARC.map(a=>a.m),[ROADS.all.desc],['s_unburnt','s_road','s_tiers','s_pyre','s_works'].map(id=>TITLE[id].name),['s_unburnt','s_road','s_tiers','s_pyre','s_works'].map(id=>TITLE[id].req))
    .forEach(s=>ok(tr(s)!==s,'Turkish: '+s));
});
})();
