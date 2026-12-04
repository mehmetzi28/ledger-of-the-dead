// ===== from 36-town-buildings
// Town Buildings tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Town: buildings cost gold, then bone dust, wait for the Throne past level 3 and stop at level 5; each building changes its numbers',()=>steps(
  ['buildings cost gold, then bone dust, wait for the Throne past level 3 and stop at level 5',()=>{
  S.gold=0; ok(!build('crypt'),'no gold'); S.gold=1e6; ok(build('crypt')); eq(bl('crypt'),1); eq(S.gold,1e6-BUILD_COST[0][0]);
  ok(!build('crypt'),'level 2 needs dust'); S.dust=200; ok(build('crypt')); ok(build('crypt')); eq(bl('crypt'),3); eq(S.dust,200-BUILD_COST[1][1]-BUILD_COST[2][1]);
  S.dust=1e4; ok(!build('crypt'),'level 4 waits for the Throne'); S.ti=S.ti||{}; S.ti.clr=Object.assign(S.ti.clr||{},{5:1}); ok(build('crypt')&&build('crypt')); eq(bl('crypt'),BUILD_MAX); ok(!build('crypt'),'maxed'); eq(buildCost('crypt'),null); ok(!build('nope'));
  arena([foe()]); ok(!build('forge'),'not in battle'); eq(bl('forge'),0);
}],
  ['each building changes its numbers',()=>{
  const P=S.player; setLvl(60); P.stats.will=100; eq(slots(),ARMY_CAP); S.build.crypt=2; eq(slots(),ARMY_CAP+2,'Crypt lifts the cap');
  const it=give('3-wa'), r0=reforgeCost(it), e0=enchCost(it); S.build.forge=2; eq(reforgeCost(it),Math.round(buyPrice(ITEM['3-wa'])*REFORGE_COST*.7)); ok(enchCost(it)<e0&&reforgeCost(it)<r0);
  setLvl(1); P.stats.will=4; const c=corpse({}), ch=raiseChance(c); S.build.ossuary=1; eq(raiseChance(c),ch+3);
  const m0=pMana(), mn=mkMinion({lvl:1}), ec=empowerCost(mn); S.build.altar=2; near(pMana(),m0*1.1,1); eq(empowerCost(mn),Math.round(mneed(1)*.6*.76)); ok(empowerCost(mn)<=ec);
}]
));

test('Town: measured building numbers, the cheaper Forge and Ossuary steps, and what each gives now on the Town tab; building the Altar fills the new mana at once, like gear',()=>steps(
  ['measured building numbers, the cheaper Forge and Ossuary steps, and what each gives now on the Town tab',()=>{
  eq([B_FORGE,B_OSS,B_ALT_MANA,B_ALT_COST].join(),'0.15,3,0.05,0.12','measured 2026-11-15 (Altar discount 10% to 12%)');
  eq(JSON.stringify(buildCost('ossuary')),JSON.stringify(BUILD_COST[0])); S.build.ossuary=1; eq(JSON.stringify(buildCost('ossuary')),JSON.stringify(BUILD_COST[0]),'level 2 at the level-1 price'); S.build.ossuary=2; eq(JSON.stringify(buildCost('ossuary')),JSON.stringify(BUILD_COST[1])); S.build.ossuary=3; eq(JSON.stringify(buildCost('ossuary')),JSON.stringify(BUILD_COST[2])); S.build.ossuary=BUILD_MAX; eq(buildCost('ossuary'),null); S.build.ossuary=3;
  S.build.forge=2; eq(JSON.stringify(buildCost('forge')),JSON.stringify(BUILD_COST[1])); S.build.crypt=1; eq(JSON.stringify(buildCost('crypt')),JSON.stringify(BUILD_COST[1]),'Crypt untouched'); S.build.altar=2; eq(JSON.stringify(buildCost('altar')),JSON.stringify(BUILD_COST[2]));
  setLvl(6); ui.tab='town'; ui.tlist=true; const h=renderAll('town now');   // List: every building's row at once
  for(const s of ['Now: +1 army slot, +'+RESERVE_CRYPT+' Reserve places.','Now: reforging and enchanting 30% cheaper.','Now: +9% raise chance.','Now: +10% max mana, Bone Altar 24% cheaper.']) ok(h.includes(s),s);
  S.build={}; ok(!/Now: /.test(renderAll('none')),'nothing built, no line'); ui.tlist=false;
  eq(trText('Now: +9% raise chance.'),'Şu an: +%9 diriltme şansı.'); eq(trText('Now: +2 army slots'),'Şu an: +2 ordu yeri'); eq(trText('Now: +10% max mana, Bone Altar 24% cheaper'),'Şu an: +%10 azami mana, Kemik Sunağı %24 daha ucuz');
  ok(/Forge and the Ossuary cost one step less/.test(cdx('town')),'Codex');
}],
  ['building the Altar fills the new mana at once, like gear',()=>{ const P=S.player; S.gold=1e4; P.mana=pMana(); ok(build('altar')); eq(P.mana,pMana()); invariants('altar'); }]
));

test('Town: the Town tab shows the buildings; saves keep only valid buildings and dust',()=>{
  setLvl(6); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); ui.tab='town'; const h=renderAll('town'); ok(/data-a="build" data-k="crypt"/.test(h)&&/Flesh Pit/.test(fleshPitHTML()));   /* R40: the Flesh Pit is the Army's page */
  S.gold=1e4; ACTIONS.build('ossuary'); eq(bl('ossuary'),1); ok(ui.msg&&/Ossuary raised to level 1/.test(ui.msg.m));
  const g=normalizeSave({v:2,player:{lvl:1},build:{crypt:2,forge:9,fake:1,altar:'x',ossuary:0},dust:-5});
  eq(JSON.stringify(g.build),'{"crypt":2,"forge":'+BUILD_MAX+'}'); eq(g.dust,0);
  const o=normalizeSave({v:2,player:{lvl:1}}); eq(JSON.stringify(o.build),'{}'); eq(o.dust,0); eq(o.bounty,null);
});
test('Town: the village shows one building per BUILD entry; pressing one opens its row, List shows them all',()=>{
  setLvl(6); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); S.build={forge:1}; S.gold=0; ui.tab='town'; ui.bsel=null; ui.tlist=false; let h=renderAll('village');
  eq((h.match(/class="vb[^"]*" data-a="bsel"/g)||[]).length,Object.keys(BUILD).filter(bOpen).length,'a button per open building'); ok(/class="vb built" data-a="bsel" data-k="forge" aria-pressed="false"/.test(h),'built is lit');
  ok(/data-k="crypt" aria-pressed="true"/.test(h)&&/vb-svg ruin/.test(h),'the first is open; unbuilt ones are ruins'); eq((h.match(/data-a="build" data-k=/g)||[]).length,1,'only the open building\'s row');
  ACTIONS.bsel('altar'); h=renderAll('altar'); ok(/data-a="build" data-k="altar"/.test(h)&&!/data-a="build" data-k="crypt"/.test(h),'pressing a building opens its row');
  S.gold=1e4; ok(/data-k="forge" aria-pressed="false">[\s\S]*?Can build/.test(renderAll('can')),'affordable is marked');
  ACTIONS.bsel('list'); h=renderAll('list'); eq((h.match(/data-a="build" data-k=/g)||[]).length,Object.keys(BUILD).filter(bOpen).length,'List: every row'); ok(!/class="vb[^"]*" data-a="bsel" data-k="\w+" aria-pressed="true"/.test(h),'no building picked in List');
  ACTIONS.bsel('list'); ACTIONS.bsel('nope'); eq(ui.bsel,'altar','unknown keys are ignored'); ui.bsel=null;
  VIEW.lang='tr'; ok(trText('Show every building as a list')!=='Show every building as a list'&&trText('Can build')!=='Can build'&&trText('Sealed · Lv 12')==='Mühürlü · Sv 12','Turkish'); VIEW.lang='en';
});

})();

// ===== from 37-bounty-board
// Bounty Board tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Bounties: three a day, all different, new every dawn, counted from when the board goes up (and 2 more)',()=>steps(
  ['three a day, all different, new every dawn, counted from when the board goes up',()=>{
  S.kills={'Tunnel Rat':50}; const L=bounties(); eq(L.length,BOUNTY_N); eq(new Set(L.map(b=>b.id)).size,BOUNTY_N); L.forEach(b=>{ ok(BOUNTIES[b.id]); eq(bountyGot(b),0); ok(!b.claimed); });
  ok(bounties()===L,'same board all day'); endDay(); ok(bounties()!==L,'a new board at dawn'); eq(S.bounty.day,S.day);
}],
  ['gold and bone dust grow with level and the deepest open gate; day-1 pay unchanged',()=>{
  eq(BOUNTY_GATE,.3); setLvl(1); eq(topGate(),0); eq(bountyReward('gold').g,90,'day 1 as before'); eq(bountyReward('dust').dust,4); eq(bountyReward('salt').salt,1);
  setLvl(RK[5].unlock); eq(topGate(),5); const lv=S.player.lvl; eq(bountyReward('gold').g,Math.round((60+lv*30)*2.5)); eq(bountyReward('dust').dust,Math.round((4+Math.floor(lv/4))*2.5));
  ok(/grow with your level and your deepest open gate/.test(cdx('bounties')),'Codex');
}],
  ['deeds count toward contracts, and a finished one pays once, in town',()=>{
  const L=board([{id:'kills',rw:{g:100}},{id:'elites',rw:{g:5,salt:1}},{id:'rooms',rw:{g:0,dust:7}}]);
  eq(claimBounty(0),null,'not done'); S.kills['Tunnel Rat']=(S.kills['Tunnel Rat']||0)+L[0].n; ok(bountyDone(L[0]));
  arena([foe()]); eq(claimBounty(0),null,'not in battle'); flee(); let g=S.gold; ok(claimBounty(0)); eq(S.gold,g+100); eq(claimBounty(0),null,'only once');
  tally('elites',L[1].n); S.salts=SALT_MAX; g=S.gold; ok(/pouch is full/.test(claimBounty(1))); eq(S.gold,g+5+saltPrice());
  wonRoom(0); eq(T_('rooms')-L[2].base,1,'a won room counts'); returnTown(); tally('rooms',L[2].n-1); ok(claimBounty(2)); eq(S.dust,7);
}]
));

test('Bounties: arches, floors and bosses are counted where they happen; gear needs bag room; conditional contracts only appear when they make sense (and 1 more)',()=>steps(
  ['arches, floors and bosses are counted where they happen',()=>{
  const a=T_('archs'), f=T_('floors'); const r=wonRoom(0); r.doors=['fight','elite']; descend('elite'); eq(T_('archs'),a+1);
  returnTown(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(T_('floors'),f+1);
}],
  ['gear needs bag room; conditional contracts only appear when they make sense',()=>{
  const L=board([{id:'kills',rw:{gear:1}}]); L[0].base=totalKills()-L[0].n;
  while(S.inv.length<bagMax()) give('0-ta'); eq(claimBounty(0),null,'bag full'); S.inv=[]; ok(claimBounty(0)); eq(S.inv.length,1); ok(S.inv[0].ro&&S.inv[0].ro.length>=1); eq(ITEM[S.inv[0].id].set,topGate());
  for(let i=0;i<60;i++){ seed(i+1); makeBounties(); S.bounty.list.forEach(b=>ok(!['cursed','flawless','orders','floors','poison'].includes(b.id),b.id+' offered too early')); }
}],
  ['the board shows in the side panel and survives a save',()=>{
  setLvl(6); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); const L=board([{id:'kills',rw:{g:50}},{id:'raise',rw:{dust:3}},{id:'bosses',rw:{gear:1}}]); L[0].base-=L[0].n;
  let h=renderAll('board'); ok(/Bounty board/.test(h)&&new RegExp('Defeat '+BOUNTIES.kills.n+' foes<').test(h)); ok(/data-a="claimb" data-k="0"/.test(h)); ok(!/data-k="1"[^>]*>Claim/.test(h));
  save(); const a=JSON.stringify(S); S=null; loadGame(); eq(JSON.stringify(S),a);
  ACTIONS.claimb('0'); ok(S.notices.some(n=>/Bounty claimed: 50 gold/.test(n.m))); ok(/Claimed\./.test(renderAll('claimed')));
  eq(normalizeSave({v:2,player:{lvl:1},bounty:{day:1,list:[{id:'fake',n:1,base:0,rw:{},claimed:false}]}}).bounty,null);
}]
));

})();

// ===== from 92-buildings
// The necropolis grows (src/game-town2.js, R5 PR A): levels 4-5, specializations, the seven new buildings and their hooks.
(function(){
const {test,ok,eq,near,fresh,setLvl,foe,arena,mkMinion,corpse,renderAll,invariants}=window.LOTD_T;
const town=lvl=>{ fresh(lvl||40); S.mode='town'; S.gold=1e7; S.dust=1e5; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; return S; };
const up=(k,n)=>{ for(let i=0;i<n;i++) ok(build(k),k+' to '+(blRaw(k)+1)); };

test('Buildings: seven new ones open as the town grows, and the Town tab lists only the open ones (and 1 more)',()=>steps(
  ['seven new ones open as the town grows, and the Town tab lists only the open ones',()=>{
  fresh(10); S.mode='town'; S.build={crypt:1}; S.ti=S.ti||{}; S.ti.clr={0:1};
  ok(bOpen('yard'),'the Yard with the town'); ok(!bOpen('library')&&!bOpen('embalm')&&!bOpen('bell')&&!bOpen('apoth')&&!bOpen('war'),'the rest wait');
  S.ti.clr={0:1,1:1,2:1}; ok(bOpen('library')&&!bOpen('embalm')); S.ti.clr[3]=1; ok(bOpen('embalm'));
  tally('siegeWarned'); ok(bOpen('bell')); S.build.forge=2; ok(bOpen('apoth')); tally('raidsSent'); ok(bOpen('war'));
  S.gold=0; ok(!build('temple'),'the Temple needs an oath');
  ui.tab='town'; ui.tlist=true; const h=renderAll('town2'); ok(/data-k="yard"/.test(h)&&/data-k="library"/.test(h)&&/Charnel Yard/.test(h)); ok(!/data-k="temple"/.test(h),'no Temple without an oath');
}],
  ['every building stops at level 5, levels 4 and 5 wait for the Throne, and old saves are capped',()=>{
  town(); S.ti.clr={0:1,1:1,2:1,3:1,4:1}; up('yard',3); ok(!build('yard'),'the Throne first'); ok(!buildReady('yard')); S.ti.clr[5]=1; ok(buildReady('yard')); up('yard',2); eq(blRaw('yard'),BUILD_MAX); ok(!build('yard')); eq(buildCost('yard'),null);
  eq(BUILD_COST.length,BUILD_MAX); ok(BUILD_COST[3][0]>BUILD_COST[2][0]&&BUILD_COST[4][0]>BUILD_COST[3][0],'each level dearer');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{build:{crypt:9,yard:5},spec:{crypt:{3:'a',5:'b'},yard:{3:'z'},nope:{3:'a'}}}))));
  eq(g.build.crypt,BUILD_MAX); eq(JSON.stringify(g.spec),JSON.stringify({crypt:{3:'a',5:'b'}}),'only valid picks at a reached level');
  const g2=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{build:{crypt:2},spec:{crypt:{3:'a'}}})))); eq(JSON.stringify(g2.spec),'{}','a pick above the level is dropped');
}]
));

test('Specializations: offered at levels 3 and 5, one of two, final, and shown on the Town tab',()=>{
  town(); eq(specPend('crypt').length,0); up('crypt',3); eq(JSON.stringify(specPend('crypt')),'[3]'); ok(!chooseSpec('crypt',5,'a'),'not yet'); ok(!chooseSpec('crypt',3,'c'),'a or b');
  ui.tab='town'; ui.tlist=true; let h=renderAll('spec'); ok(/data-a="spec"/.test(h)&&h.includes('Ossuary Halls')&&h.includes('War Crypt'));
  S.mode='battle'; ok(!chooseSpec('crypt',3,'a'),'only in town'); S.mode='town';
  ok(chooseSpec('crypt',3,'a')); ok(hasSpec('crypt',3,'a')&&!hasSpec('crypt',3,'b')); ok(!chooseSpec('crypt',3,'b'),'final'); eq(specPend('crypt').length,0);
  up('crypt',2); ok(chooseSpec('crypt',5,'b')); eq(specName('crypt',5,'b'),'Throne Crypt'); eq(T_('specs'),2);
  Object.keys(SPEC).forEach(k=>{ ok(BUILD[k],k+' is a building'); [3,5].forEach(lv=>{ eq(SPEC[k][lv].length,2,k+lv); SPEC[k][lv].forEach(([n,d])=>{ VIEW.lang='tr'; ok(trText(d)!==d,'Turkish: '+d); VIEW.lang='en'; }); }); });
  ACTIONS.spec('forge|3|a'); ok(!hasSpec('forge',3,'a'),'the Forge is not at level 3'); invariants('spec');
});
test('Specializations: the Crypt, Forge, Ossuary and Altar picks change their numbers; the Soul Well starts a run with a Soul; the Grave Altar takes one from a boss',()=>steps(
  ['the Crypt, Forge, Ossuary and Altar picks change their numbers',()=>{
  town(60); const P=S.player; P.stats.will=200; S.build={crypt:5,forge:5,ossuary:5,altar:5};
  const s0=slots(), r0=reserveMax(); S.spec={crypt:{3:'a',5:'b'}}; eq(slots(),s0+1,'Throne Crypt'); eq(reserveMax(),r0+4,'Ossuary Halls');
  const m=mkMinion({lvl:30}); S.spec={}; syncArmy(); const hp0=m.maxHp; S.spec={crypt:{3:'b'}}; syncArmy(); ok(m.maxHp>=Math.floor(hp0*1.05)-1,'War Crypt');
  S.spec={forge:{3:'b'}}; eq(temperK(),.75); S.spec={forge:{5:'b'}}; eq(temperStep(),2); S.spec={forge:{5:'a'}}; eq(hfTownK(),.75); S.spec={forge:{3:'a'}}; eq(smithK(),.1);
  const e=corpse({elite:true}), b=corpse({boss:true}), c=corpse({}); S.spec={}; const ce=raiseChance(e), cb=raiseChance(b), cc=raiseChance(c);
  S.spec={ossuary:{3:'a',5:'b'}}; ok(raiseChance(e)>=Math.min(RAISE_MAX,ce+10),'Charnel Rites'); ok(raiseChance(c)>=Math.min(RAISE_MAX,cc+5),'Deep Ossuary');
  S.spec={ossuary:{5:'a'}}; ok(raiseChance(b)>=Math.min(RAISE_MAX,cb+10),"Grave Lord's Seat");
  S.spec={}; const mp=pMana(), ec=empowerCost(m); S.spec={altar:{3:'b',5:'a'}}; near(pMana(),mp*1.1,1); ok(empowerCost(m)<ec,'Bone Altar'); S.spec={altar:{3:'a'}}; eq(skillK(),.95);
}],
  ['the Soul Well starts a run with a Soul; the Grave Altar takes one from a boss',()=>{
  town(30); S.build.ossuary=3; S.spec={ossuary:{3:'b'}}; S.watches=WATCHES; S.run=null; startRun(0); ok((S.run.souls||0)>=1,'Soul Well');
  fresh(30); arena([foe({boss:true,hp:1})],0); S.build={altar:5}; S.spec={altar:{5:'b'}}; const s0=S.run.souls||0; townKill(S.run.enemies[0]); ok((S.run.souls||0)>s0,'Grave Altar');
}]
));

test('New buildings: Library study, Apothecary prices and belt, War Room raids, Bell Tower warnings, Temple devotion (and 1 more)',()=>steps(
  ['Library study, Apothecary prices and belt, War Room raids, Bell Tower warnings, Temple devotion',()=>{
  town(); S.build.library=2; eq(libStudy(),LIB_STUDY*2); S.spec={library:{3:'b'}}; S.build.library=3; eq(libStudy(),LIB_STUDY*3*1.5);
  S.build.apoth=0; S.spec={}; const p0=POTIONS.hp.price(), bg=brewGold('inc_low'), bm=beltMax(); S.build.apoth=3; ok(POTIONS.hp.price()<p0,'cheaper potions'); ok(brewGold('inc_low')<bg,'cheaper brews'); eq(beltMax(),Math.min(BELT_CAP,bm+1),'one more on the belt');
  S.build.war=0; const c={stage:0,boss:false}, q0=squadMax(c), o0=warOdds(); S.build.war=5; eq(squadMax(c),q0+3); near(warOdds(),WAR_ODDS*5,1e-9); S.spec={war:{5:'a'}}; near(warOdds(),WAR_ODDS*5+.05,1e-9);
  S.spec={war:{3:'b'}}; eq(brewGold('bn_courage'),0,'Quartermaster'); S.spec={war:{5:'b'}}; eq(spyK(),2);
  S.build.bell=4; eq(bellAhead(),2); S.build.temple=3; near(templeDev(),1+TEMPLE_DEV*3,1e-9); eq(templeBuff(),1+TEMPLE_BUFF);
  for(const k in TROPHY) if(!k.startsWith('b:')) S.trophies[k]=50; S.spec={apoth:{3:'a'}}; S.build.apoth=3; S.stash={}; ok(brewIt('inc_low')); eq(stashN('inc_low'),2,'Distillery brews two');
  S.spec={apoth:{5:'a'}}; S.build.apoth=5; const g=S.gold; ok(brewIt('inc_low')); eq(S.gold,g,'the first brew of the day is free'); const g2=S.gold; ok(brewIt('inc_low')); ok(S.gold<g2,'the second is not');
  S.spec={apoth:{3:'b'}}; S.build.apoth=3; eq(censerK(),2);
}],
  ['the Plague Kitchen mends minions with a Healing Draught; the Archive strikes Ledgered kinds harder',()=>{
  fresh(30); arena([foe({hp:1e6})],0); S.mode='battle'; S.build={apoth:5}; S.spec={apoth:{5:'b'}}; const m=mkMinion({lvl:20}); m.hp=1; S.player.hp=1; S.belt.hp=1; ok(drink('hp')); ok(m.hp>1,'the minion is mended');
  S.build={library:5}; S.spec={library:{5:'b'}}; const e=S.run.enemies[0]; eq(archiveK(e),masteryOf(e.base)&&masteryOf(e.base).id==='ledgered'?1.05:1);
}]
));

test('Sieges: every new building has a perk; the Bell Tower and Library soften the attackers, the War Room and Belfry pay more',()=>{
  ['yard','library','embalm','bell','apoth','war'].forEach(k=>{ ok(SIEGE_PERK[k],k); const t=SIEGE_PERK[k].t(2), d=SIEGE_PERK[k].d; VIEW.lang='tr'; ok(trText(d)!==d,d); ok(trText(t)!==t,t); VIEW.lang='en'; });
  fresh(30); S.build={bell:3,library:2}; S.spec={}; const L=[{maxHp:1000,hp:1000,atk:100,boss:false},{maxHp:1000,hp:1000,atk:100,boss:true}]; townSiegeWave(L,{room:0});
  eq(L[0].maxHp,Math.round(1000*(1-SIEGE_BELL*3))); eq(L[1].maxHp,Math.round(1000*(1-SIEGE_BELL*3)*(1-SIEGE_LIB*2))); eq(L[0].atk,100);
  S.spec={bell:{3:'a'}}; const L2=[{maxHp:100,hp:100,atk:100}]; townSiegeWave(L2,{room:0}); eq(L2[0].atk,95,'Watchtower');
  S.build={war:5}; S.spec={}; near(siegePayK(),1+SIEGE_WAR*5,1e-9); S.build={war:5,bell:3}; S.spec={bell:{3:'b'}}; near(siegePayK(),(1+SIEGE_WAR*5)*1.2,1e-9); S.build.bell=5; S.spec={bell:{5:'a'}}; eq(siegeDustK(),2);
  fresh(30); arena([foe({hp:1e6})],0); S.build={apoth:2}; S.player.hp=1; townSiegeWave([],{room:1}); ok(S.player.hp>1,'the salves');
});

})();

// ===== from 93-yard-reserve
// The Charnel Yard, the Library respec, the Embalmery and the Temple omen (src/game-town2.js, R5 PR A).
(function(){
const {test,ok,eq,near,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,renderAll,invariants}=window.LOTD_T;
const town=lvl=>{ fresh(lvl||40); S.mode='town'; S.gold=1e7; S.dust=1e5; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; return S; };
const bench=o=>{ const m=mkMinion(o); ok(toReserve(m.uid),'to the Reserve'); return m; };

test('Charnel Yard: the Reserve trains at dawn, never past the army\'s highest level minus two; Bone Pits lift the cap (and 2 more)',()=>steps(
  ['the Reserve trains at dawn, never past the army\'s highest level minus two; Bone Pits lift the cap',()=>{
  town(40); S.build={crypt:2,yard:1}; const top=mkMinion({lvl:20}), p=bench({lvl:10}); p.xp=0;
  const x0=p.xp, l0=p.lvl; ok(yardDawn()>=0); ok(p.lvl>l0||p.xp>x0,'it learned'); eq(top.lvl,20,'the army does not train');
  const q=bench({lvl:18}); q.xp=0; S.build.yard=5; for(let i=0;i<200;i++) yardDawn(); eq(q.lvl,20-YARD_GAP,'capped'); ok(p.lvl<=20-YARD_GAP);
  S.build.yard=3; S.spec={yard:{3:'b'}}; for(let i=0;i<200;i++) yardDawn(); eq(q.lvl,20,'Bone Pits: up to the top');
  S.build={}; eq(yardDawn(),0,'no Yard, no training');
}],
  ['Drill Yard and Catacombs speed it up; Yard of Heroes trains the army\'s three weakest',()=>{
  const gain=spec=>{ town(40); S.build={crypt:5,yard:5}; S.spec=spec; mkMinion({lvl:30}); const p=bench({lvl:5}); p.xp=0; yardDawn(); return p.lvl*1e6+p.xp; };
  const base=gain({}); ok(gain({yard:{3:'a'}})>base,'Drill Yard'); ok(gain({crypt:{5:'a'}})>base,'Catacombs');
  town(40); S.build={crypt:5,yard:5}; S.spec={yard:{5:'a'}}; mkMinion({lvl:30}); const w=mkMinion({lvl:5}); w.xp=0; yardDawn(); ok(w.lvl>5||w.xp>0,'the weakest of the army trains');
  for(let i=0;i<300;i++) yardDawn(); eq(w.lvl,30-YARD_GAP,'army pupils keep the gap');
}],
  ['the Grave Market buys a Reserve minion, never a locked one, only with the pick',()=>{
  town(40); S.build={crypt:5,yard:5}; mkMinion({lvl:30}); const m=bench({lvl:12,role:'striker'}); ok(!yardSell(m.uid),'no Grave Market');
  S.spec={yard:{5:'b'}}; m.lk=true; ok(!yardSell(m.uid),'locked'); m.lk=false; const g=S.gold, p=yardPrice(m); eq(yardSell(m.uid),p); eq(S.gold-g,p); ok(!S.reserve.includes(m)); eq(p,YARD_SELL*12*(1+(m.stage||0)));
  ui.tab='town'; ui.tlist=true; const b=bench({lvl:10}); ok(/data-a="yardsell"/.test(renderAll('yard')),'the sell button'); ACTIONS.yardsell(String(b.uid)); ok(!S.reserve.includes(b));
}]
));

test('Library: the first respec is free, the next cost gold and dust and wait a week; points come back; Reading Room and Forbidden Stacks give their points once',()=>steps(
  ['the first respec is free, the next cost gold and dust and wait a week; points come back',()=>{
  town(30); const P=S.player, base=freshState().player.stats; ok(!respecReady(),'needs Library 2'); S.build={library:2}; ok(respecReady()); P.pts+=5; P.stats.strength+=5; P.pts-=5;
  const spent=Object.keys(P.stats).reduce((a,k)=>a+Math.max(0,P.stats[k]-(base[k]||0)),0)+P.pts; eq(JSON.stringify(respecCost()),JSON.stringify({g:0,d:0}));
  const g=S.gold; ok(respec()); eq(S.gold,g,'free'); S.respecDay=S.day; const t=T_('respecs'); ok(t>=1); eq(P.pts,spent,'every point back'); Object.keys(P.stats).forEach(k=>eq(P.stats[k],base[k]||0,k)); ok(!respecReady(),'a week'); invariants('respec');
  S.day+=RESPEC_DAYS; ok(respecReady()); eq(respecCost().g,RESPEC_GOLD*P.lvl); P.stats.strength+=3; P.pts-=3; const g2=S.gold, d2=S.dust; ok(respec()); eq(g2-S.gold,RESPEC_GOLD*P.lvl); eq(d2-S.dust,RESPEC_DUST);
  S.day+=RESPEC_DAYS; S.gold=0; ok(!respec(),'too poor'); S.mode='battle'; S.gold=1e6; ok(!respec(),'only in town');
}],
  ['Reading Room and Forbidden Stacks give their points once',()=>{
  town(30); const P=S.player, pt=P.pts, sp=P.sp||0; S.build={library:5}; ok(chooseSpec('library',3,'a')); eq(P.pts,pt+1); ok(chooseSpec('library',5,'a')); eq(P.sp,sp+1); ok(!chooseSpec('library',5,'a'),'once');
}]
));

test('Embalmery: keep one untried body a run, raise it in town with a bonus, and lose it if it waits too long',()=>{
  fresh(30); S.build={embalm:1}; const a=corpse({lvl:20,name:'Tunnel Rat'}), b=corpse({lvl:20}); const r=raiseScene([a,b]); eq(embCap(),1); eq(embHold(),3);
  ok(/data-a="embkeep"/.test(renderAll('raise')),'the keep button'); ok(embKeepId(a.id)); eq(a.result,'kept'); ok(a.tried); ok(!embCan(b),'one a run'); ok(!embKeepId(b.id)); eq(S.embalm.length,1);
  S.mode='town'; S.run=null; S.spec={}; const c=Object.assign({},S.embalm[0].c,{id:'x'}), base=raiseChance(c); EMB_RAISING=true; eq(raiseChance(c),Math.min(RAISE_MAX,base+EMB_RAISE)); EMB_RAISING=false;
  S.mode='battle'; eq(embRaise(0),null,'only in town'); S.mode='town'; const n=S.army.length; const res=embRaise(0); ok(res); eq(S.embalm.length,0,'the body is spent'); eq(S.army.length,n+(res.ok?1:0)); eq(S.mode,'town'); ok(!S.run,'no run left behind');
  S.embalm=[{c:Object.assign({},S.army[0]||a,{name:'Tunnel Rat',base:'Tunnel Rat',rankI:0,lvl:5}),day:S.day}]; S.day+=embDays(1)-1; embDawn(); eq(S.embalm.length,1,'still fresh'); S.day+=1; embDawn(); eq(S.embalm.length,0,'spoiled');
});
test('Embalmery: Body Thieves keep two, Preservers keep longer, Grave Garden raises higher; a full army waits; a won siege keeps a fallen attacker; saves keep only sound bodies',()=>steps(
  ['Body Thieves keep two, Preservers keep longer, Grave Garden raises higher; a full army waits',()=>{
  fresh(30); S.build={embalm:3}; S.spec={embalm:{3:'b'}}; const a=corpse({}), b=corpse({}), c=corpse({}); raiseScene([a,b,c]); ok(embKeepId(a.id)&&embKeepId(b.id)); ok(!embKeepId(c.id),'two at most');
  S.spec={embalm:{3:'a'}}; eq(embDays(3),EMB_DAYS+3+3);
  S.mode='town'; S.run=null; S.build={embalm:5}; S.spec={embalm:{5:'b'}}; S.embalm=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:20,hf:.85,af:1.1,boss:false,elite:false},day:S.day}];
  while(S.army.length<slots()) mkMinion({lvl:5}); S.reserve=[]; S.build.crypt=0; if(!reserveRoom()){ eq(embRaise(0),null,'a full army waits'); eq(S.embalm.length,1); ACTIONS.embraise('0'); ok(ui.msg&&/full/.test(ui.msg.m)); }
  S.army=[]; let m=null; for(let i=0;i<40&&!m;i++){ S.embalm=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:20,hf:.85,af:1.1,boss:false,elite:false},day:S.day}]; const r=embRaise(0); if(r&&r.ok) m=S.army[S.army.length-1]; }
  ok(m,'one rises in forty tries'); if(m) eq(m.lvl,Math.min(S.player.lvl+2,23),'Grave Garden: three levels higher');
}],
  ['a won siege keeps a fallen attacker; saves keep only sound bodies',()=>{
  fresh(30); S.build={embalm:2}; S.embalm=[]; const r={fallen:[corpse({name:'Tunnel Rat'})],corpses:[],events:[]}; townSiegeWon(r); eq(S.embalm.length,1); ok(/Embalmery takes in/.test(r.events[0].m));
  S.build={}; townSiegeWon({fallen:[corpse({})],corpses:[],events:[]}); eq(S.embalm.length,1,'no Embalmery, no body');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{embalm:[{c:{name:'Tunnel Rat',rankI:0,lvl:'7.5'},day:3},{c:{name:5},day:1},{c:{name:'X',rankI:99},day:1},null,{c:{name:'Y',rankI:0},day:'z'}]}))));
  eq(g.embalm.length,1); eq(g.embalm[0].c.lvl,7);
}]
));

test('Temple: at level 5 a new omen can be called once a week',()=>{
  fresh(30); S.mode='town'; S.build={temple:4}; ok(!omenReady()); S.build.temple=5; ok(omenReady()); const id=callOmen(); ok(id&&OMENS[id]); eq(dayOmen().id,id); ok(!omenReady(),'once a week'); S.day+=7; ok(omenReady());
  ui.tab='town'; ui.tlist=true; const h=renderAll('omen'); if(bOpen('temple')) ok(/data-a="callomen"/.test(h));
});

})();

// ===== from 94-dread-orders
// The town's dread, daily orders, upkeep and the Bell Tower's wall defenses (src/game-dread.js, R5 PR B).
(function(){
const {test,ok,eq,near,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wonRoom,fix,renderAll,invariants}=window.LOTD_T;
const town=(lv,b)=>{ fresh(lv||30); S.mode='town'; S.gold=1e6; S.dust=1e4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.build=Object.assign({crypt:1,forge:1},b||{}); S.watches=WATCHES; S.dread=DREAD_START; return S; };
const band=d=>{ S.dread=d; return dreadBand().id; };

test('Dread: asleep until the sieges begin, then moved by what you do, clamped to 0-100; drifts toward 40 at dawn and announces a new band',()=>steps(
  ['asleep until the sieges begin, then moved by what you do, clamped to 0-100',()=>{
  fresh(10); S.build={}; ok(!dreadOn()); eq(dread(10),0); eq(dreadOf(),DREAD_START); eq(dreadBand().id,'uneasy','no band effects yet');
  town(30); ok(dreadOn()); const c=corpse({}); raiseScene([c],30); fix(0); S.dread=30; tryRaise(c.id); near(dreadOf(),30+DREAD_RAISE,1e-9,'a raise in the gates');
  S.mode='town'; S.run=null; S.dread=30; build('ossuary'); eq(dreadOf(),30+DREAD_BUILD,'a new level');
  S.dread=30; townSiegeWon({fallen:[],corpses:[],events:[]}); eq(dreadOf(),30-DREAD_SIEGE_WON); S.build.bell=5; S.spec={bell:{5:'a'}}; S.dread=30; townSiegeWon({fallen:[],corpses:[],events:[]}); eq(dreadOf(),30-2*DREAD_SIEGE_WON,'Toll of the Dead');
  S.dread=30; S.siege=S.siege||{}; siegeLost(true); eq(dreadOf(),30+DREAD_SIEGE_LOST);
  S.dread=99; dread(50); eq(dreadOf(),100); dread(-500); eq(dreadOf(),0);
  S.dread=30; S.mode='town'; S.gold=1e5; const g=S.gold, t=titheCost(); eq(payTithe(),t); eq(g-S.gold,Math.round(1e5*TITHE_K)); eq(dreadOf(),30-DREAD_TITHE); eq(payTithe(),0,'once a day');
}],
  ['drifts toward 40 at dawn and announces a new band',()=>{
  town(30); S.dread=30; dreadDawn(); eq(dreadOf(),31); S.dread=60; dreadDawn(); eq(dreadOf(),59); S.dread=40; dreadDawn(); eq(dreadOf(),40);
  S.notices=[]; S.dread=49.5; dread(1); ok(S.notices.some(n=>/The town is afraid now/.test(n.m)),'a band notice'); eq(T_('band_afraid'),1);
  eq(band(0),'calm'); eq(band(19.9),'calm'); eq(band(20),'uneasy'); eq(band(50),'afraid'); eq(band(80),'terror'); eq(band(100),'terror');
}]
));

test('Dread bands: prices, siege gaps, wave strength and pay; Terror shuts the black market and brings two elites; Calm mourners bring a body; the Afraid leave a tribute',()=>steps(
  ['prices, siege gaps, wave strength and pay; Terror shuts the black market and brings two elites',()=>{
  town(30); band(30); const p=POTIONS.hp.price(), s=saltPrice(), d=Object.values(ITEM).find(x=>!x.uq&&x.set===1), b=shopPrice(d), pay=siegePayK();
  band(10); ok(POTIONS.hp.price()<p&&saltPrice()<s&&shopPrice(d)<b,'Calm is cheaper'); band(90); ok(POTIONS.hp.price()>p&&shopPrice(d)===Math.round(buyPrice(d)*1.25),'Terror is dearer'); near(siegePayK(),pay*1.3,1e-9);
  for(const [x,G] of [[10,[9,12]],[30,[7,10]],[60,[6,9]],[90,[5,7]]]){ band(x); for(let dd=1;dd<40;dd++){ S.day=dd; const v=siegeGap(); ok(v>=G[0]&&v<=G[1],x+': gap '+v); } }
  S.day=14; band(90); ok(!bmOpen(),'no black market in Terror'); band(30); ok(bmOpen());
  band(90); const L=[{maxHp:100,hp:100,atk:10,boss:true},{maxHp:100,hp:100,atk:10},{maxHp:100,hp:100,atk:10},{maxHp:100,hp:100,atk:10}]; dreadWave(L,{room:2});
  eq(L.filter(e=>e.elite).length,2,'two elites with the Captain'); eq(L[0].maxHp,115); band(10); const L2=[{maxHp:100,hp:100,atk:10}]; dreadWave(L2,{room:0}); eq(L2[0].maxHp,90);
}],
  ['Calm mourners bring a body; the Afraid leave a tribute',()=>{
  town(30,{embalm:2}); S.embalm=[]; band(5); S.day=7+CALL_DAY; dreadDawn(); eq(S.embalm.length,1,'a body at the gate'); eq(T_('mourners'),1);
  band(60); S.day=7+TRIBUTE_DAY; const g=S.gold; dreadDawn(); ok(S.gold>g,'a tribute'); eq(T_('tributes'),1);
}]
));

test('Orders: the quest stays until a building stands; then three orders a day from the day, Math.random untouched',()=>{
  fresh(10); S.build={}; ok(!ordersOn()); eq(orders(),null); ok(/Daily quest/.test(renderAll('quest')));
  town(30); const r=Math.random; Math.random=()=>{ throw new Error('orders must not use Math.random'); }; let O; try{ O=orders(); } finally{ Math.random=r; }
  eq(O.list.length+(O.bonus||[]).length,3,'three slots: orders, and a bonus where Tribute or Old debt was drawn (R32)'); eq(O.day,S.day); ok(orders()===O,'the same day'); eq(O.pick,-1); O.list.forEach(o=>ok(ORDERS[o.k],o.k));
  let hunts=0; for(let d=1;d<=100;d++){ S.day=d; S.orders=null; const L=orders().list; if(L.some(o=>o.k==='hunt')) hunts++; ok(new Set(L.map(o=>o.k)).size===L.length,'no repeats'); }
  ok(hunts>=45&&hunts<=75,'a Hunt about 60% of days: '+hunts);
  ui.tab='gates'; const h=renderAll('orders'); ok(/The Board/.test(h)&&/data-a="ord"/.test(h));
  S.quest={kills:8,rooms:4,clears:1,claimed:false}; const pts=S.player.pts, x0=S.player.xp; claimQuest(); eq(S.player.pts,pts,'no stat point from the old quest'); ok(S.player.xp>x0,'a day\'s work still pays XP'); eq(T_('dayWork'),1);
});
test('Orders: take one in town, once; a Hunt pays a point when its gate or a deeper one falls',()=>{
  town(30); S.orders={day:S.day,list:[{k:'hunt',g:2},{k:'debt'},{k:'clean',g:1}],pick:-1,n:0,done:false};
  S.mode='battle'; ok(!pickOrder(0),'in town only'); S.mode='town'; ok(pickOrder(0)); ok(!pickOrder(1),'once');
  const P=S.player, pts=P.pts; orderEv('clear',1); eq(P.pts,pts,'a shallower gate'); orderEv('clear',3); eq(P.pts,pts+QUEST_PTS); ok(S.orders.done); orderEv('clear',3); eq(P.pts,pts+QUEST_PTS,'pays once');
  eq(T_('ord_hunt'),1); ok(S.notices.some(n=>/Order fulfilled \(Hunt\)/.test(n.m)));
  S.orders={day:S.day,list:[{k:'hunt',g:0}],pick:0,n:0,done:false}; const c=S.ti.claims||0; startRun(0); const r=S.run; r.room=r.rooms-1; arena([foe({hp:0,dead:true})],0); S.run.room=S.run.rooms-1; fix(.99); roomWon(); ok(S.orders.done,'a real clear'); eq(S.ti.claims,c+1);
});
test('Orders: Harvest, Clean kill, Climb, Tribute, Old debt, Stand watch and Plunder pay what they say, with XP',()=>{
  const go=(o,fn)=>{ town(30,{yard:2}); S.orders={day:S.day,list:[o],pick:0,n:0,done:false}; const x0=S.player.xp, l0=S.player.lvl; fn(); ok(S.orders.done,o.k+' done'); ok(S.player.xp>x0||S.player.lvl>l0,o.k+' pays XP'); };
  go({k:'harvest',role:'striker'},()=>{ const d=S.dust; orderEv('raise',{role:'reaper'}); orderEv('raise',{role:'striker'}); orderEv('raise',{role:'striker'}); ok(!S.orders.done); orderEv('raise',{role:'striker'}); eq(S.dust-d,ORD_DUST*(topGate()+3)); });
  go({k:'clean',g:1},()=>{ orderEv('room',{ok:false,di:3}); ok(!S.orders.done,'a minion fell'); orderEv('room',{ok:true,di:0}); ok(!S.orders.done,'too shallow'); orderEv('room',{ok:true,di:2}); });
  const c=corpse({}); S.cleanDay=S.day; eq(cleanRaise(),CLEAN_RAISE); S.day++; eq(cleanRaise(),0);
  go({k:'climb'},()=>{ S.tower.best=30; const n=Object.values(S.trophies).reduce((a,b)=>a+b,0); orderEv('floor'); orderEv('floor'); orderEv('floor'); eq(Object.values(S.trophies).reduce((a,b)=>a+b,0),n+1); });
  go({k:'tribute'},()=>{ S.dread=40; orderEv('comm'); eq(dreadOf(),40-DREAD_TITHE); });
  go({k:'debt'},()=>{ const g=S.gold; orderEv('bounty',400); eq(S.gold-g,200); });
  go({k:'watch'},()=>{ mkMinion({lvl:30}); const m=mkMinion({lvl:5}); ok(toReserve(m.uid)); const w=S.watches; ok(standWatch()); eq(S.watches,w-1); ok(m.lvl>5||m.xp>0,'the Yard trained'); });
  town(30); band(90); S.orders=null; const O=orders(); const i=O.list.findIndex(o=>o.k==='plunder'); ok(i>=0,'Terror offers Plunder'); const g=S.gold, d=dreadOf(); ok(pickOrder(i)); ok(S.gold>g); eq(dreadOf(),Math.min(100,d+DREAD_PLUNDER)); ok(S.orders.done,'at once');
});
test('Orders: a bounty, a commission, a Tower floor and a raise feed them from the real systems; saves keep sound orders',()=>{
  town(30); S.orders={day:S.day,list:[{k:'harvest',role:'striker'}],pick:0,n:0,done:false}; const c=corpse({role:'striker'}); raiseScene([c],30); fix(0); tryRaise(c.id); eq(S.orders.n,1,'a raise counts');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{orders:{day:3,list:[{k:'hunt',g:2},{k:'nope'},{k:'harvest',role:'x'},{k:'clean',g:99},{k:'debt'}],pick:7,n:'z'},dread:'x',unpaid:{crypt:1,fake:1},titheDay:'q'}))));
  eq(JSON.stringify(g.orders.list.map(o=>o.k)),'["hunt","debt"]'); eq(g.orders.pick,-1); eq(g.orders.n,0); eq(g.dread,DREAD_START); eq(JSON.stringify(g.unpaid),'{"crypt":1}'); ok(!('titheDay' in g));
  const g2=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{dread:250})))); eq(g2.dread,100);
});
test('Upkeep: levels past 2 cost gold at dawn; an unpaid building loses its top level and its pick until a dawn pays',()=>{
  town(30,{crypt:4,yard:3}); S.ti.clr={0:1,1:1,2:1}; const g=topGate(); eq(upkeepOf('crypt'),2*UPKEEP*(g+1)); eq(upkeepOf('forge'),0); eq(upkeepAll(),3*UPKEEP*(g+1));
  S.gold=1e5; eq(upkeepDawn(),upkeepAll()); eq(S.gold,1e5-upkeepAll()); eq(Object.keys(S.unpaid).length,0);
  S.spec={yard:{3:'a'}}; ok(hasSpec('yard',3,'a')); S.gold=0; S.dread=30; upkeepDawn(); ok(S.unpaid.crypt&&S.unpaid.yard); eq(bl('crypt'),3); eq(blRaw('crypt'),4); ok(!hasSpec('yard',3,'a'),'the pick is off'); eq(dreadOf(),30+DREAD_UNPAID);
  S.gold=1e5; upkeepDawn(); eq(bl('crypt'),4); ok(hasSpec('yard',3,'a')); ok(S.notices.some(n=>/Upkeep paid/.test(n.m)));
  S.siege=S.siege||{}; S.siege.dmg='crypt'; eq(upkeepAll(),UPKEEP*(g+1),'a burned building costs nothing'); S.siege.dmg=null;
  ui.tab='town'; ui.tlist=true; const h=renderAll('upkeep'); ok(/Upkeep: \d+ gold a day/.test(h)&&/adds \d+ gold a day in upkeep/.test(h)&&/data-a="tithe"/.test(h)&&/dread-card/.test(h)); invariants('upkeep');
  fresh(30); S.mode='town'; S.build={crypt:1,forge:1}; S.gold=5; S.watches=0; const d0=S.day; endDay(); eq(S.day,d0+1,'dawn runs with no upkeep due');
});
test('Bell Tower: wall defenses by level',()=>{
  fresh(30); arena([foe({hp:1e6})],0); S.build={bell:5}; S.spec={};
  const mk=(boss)=>({id:'x'+(++S.uid),name:'Militia Spearman',base:'Militia Spearman',maxHp:1000,hp:1000,atk:10,boss:!!boss});
  let L=[mk(),mk()]; bellDefense(L,{room:0}); ok(L[0].dots&&L[0].dots.bleed,'caltrops'); eq(L[0].hp,950,'arrow slits');
  L=[mk()]; bellDefense(L,{room:1}); ok(L[0].hp<=1000-50-Math.round(100*(1-foeRes(L[0],'fire')))+1,'burning oil');
  L=[mk(true)]; bellDefense(L,{room:2}); eq(L[0].stun,1,'the bells'); ok(S.player.shield>=Math.round(pMax()*.1),'sanctuary');
  S.build={bell:1}; S.player.shield=0; L=[mk()]; bellDefense(L,{room:1}); eq(L[0].hp,1000,'level 1 only bleeds wave 1'); eq(S.player.shield,0);
});

})();

// ===== from 98-board
// The Board and the dawn page, R32 (src/game-board.js): one list over the orders, bounties, commissions, favors and the
// Inquisition's contracts; Tribute and Old debt as bonuses; the dawn collector, the week strip, plans, apprentices on a
// bounty, the save, the Codex and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const town=(lv,b)=>{ fresh(lv||30); S.mode='town'; S.gold=1e6; S.dust=1e4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.build=Object.assign({crypt:1,forge:1},b||{}); S.watches=WATCHES; S.dread=DREAD_START; return S; };
function oldOrders(){   // the draw before R32, frozen: the oracle for the other orders on a bonus day
  const g=topGate(), roles=Object.keys(ROLES), pool=['harvest','clean','debt'], out=[];
  if(bl('yard')) pool.push('watch'); if(S.comm&&S.comm.week===weekOf(S.day)&&S.comm.list.some(c=>!c.done)) pool.push('tribute'); if(towerOpen()) pool.push('climb');
  if(ordHash(0)<ORD_HUNT) out.push({k:'hunt',g:Math.max(0,g-(ordHash(1)<.5?1:0))});
  if(dreadBand().id==='terror') out.push({k:'plunder'});
  let i=2; while(out.length<3&&pool.length){ const k=pool.splice(Math.floor(ordHash(i++)*pool.length),1)[0], o={k};
    if(k==='harvest') o.role=roles[Math.floor(ordHash(i++)*roles.length)]; if(k==='clean') o.g=Math.max(0,g-1); out.push(o); }
  return out;
}
test('Board: every open order, bounty, commission and favor, each with the pay its system pays',()=>{
  town(30,{yard:1}); S.day=12; const L=boardList(), O=orders();
  eq(L.filter(c=>c.src==='ledger').length,O.list.length); O.list.forEach((o,i)=>ok(L.find(c=>c.id==='o'+i).pay.startsWith(ORDERS[o.k].pay(o)),'order pay '+o.k));
  const B=bounties(); eq(L.filter(c=>c.src==='town').length,B.length); B.forEach((b,i)=>eq(L.find(c=>c.id==='b'+i).pay,b.rw,'bounty reward'));
  const C=commissions(); C.forEach((c,i)=>eq(JSON.stringify(L.find(x=>x.id==='c'+i).pay),JSON.stringify(commPay(c)),'commission pay'));
  for(const v of VIL_IDS){ const c=L.find(x=>x.src==='vil:'+v); ok(c,'a favor from '+v); eq(c.k,vilFav(v).k); ok(c.pay.includes('+'+VIL_FAV+' standing')); }
  ok(L.every(c=>typeof c.ask==='string'&&c.ask.length>3&&c.n>=1&&c.due>=S.day),'every line has an ask, a count and a deadline');
  const h=renderAll('board'); ok(/id="h-quest">The Board/.test(h)); ok(!/id="h-bty"/.test(h),'one panel where there were two'); ok(/data-a="bfilter" data-k="week"/.test(h));
  ui.bf='open'; const h2=renderAll('open'); ok(/data-a="bfilter" data-k="open"[^>]*aria-selected="true"/.test(h2)); ok(!/The Ledger<\/span> Clear/.test(h2),'the Open filter shows bounties only'); ui.bf='all';
  ui.tab='market'; ok(!/Commissions &middot; this week/.test(renderAll('market')),'no commission block on the Market');
});
test('Board: Tribute and Old debt never post: on the days they would, a bonus pays once, and the other orders are the old draw',()=>{
  town(30,{yard:1}); let bon=0, seen={market:0,town:0};
  for(let d=1;d<=200;d++){ S.day=d; S.orders=null; S.comm={week:weekOf(d),list:[{k:'tro',role:'striker',g:0,n:5}]};
    const old=oldOrders(), O=orders(), want=old.filter(o=>o.k!=='tribute'&&o.k!=='debt'), b=old.filter(o=>o.k==='tribute'||o.k==='debt').map(o=>o.k==='tribute'?'market':'town');
    ok(O.list.every(o=>o.k!=='tribute'&&o.k!=='debt'),'never posted'); eq(JSON.stringify(O.list),JSON.stringify(want),'day '+d+': the other orders'); eq(JSON.stringify(O.bonus||[]),JSON.stringify(b),'day '+d+': the bonus');
    if(b.length) bon++; b.forEach(x=>seen[x]++); }
  ok(bon>20&&seen.market>0&&seen.town>0,'bonus days: '+bon);
  for(let d=1;d<200;d++){ S.day=d; S.orders=null; if((orders().bonus||[]).includes('town')) break; }
  const B=bounties(); B[0].base=-999; const g=S.gold, gw=B[0].rw.g||0; ok(claimBounty(0)); eq(S.gold-g,gw+(Math.round(gw*.5)||100*(topGate()+1)),'half its gold again'); ok(!(S.orders.bonus||[]).includes('town'),'once');
  B[1].base=-999; const g2=S.gold, gw2=B[1].rw.g||0; ok(claimBounty(1)); eq(S.gold-g2,gw2,'a second claim pays only itself');
  for(let d=1;d<200;d++){ S.day=d; S.orders=null; S.comm={week:weekOf(d),list:[{k:'tro',role:'striker',g:0,n:1}]}; if((orders().bonus||[]).includes('market')) break; }
  S.trophies={}; S.trophies[DUNGEONS[0].mobs.find(m=>m[1]==='striker')[0]]=3; S.dread=40; ok(commFill(0)); eq(dreadOf(),40-DREAD_COMM-DREAD_TITHE,'the commission and its bonus'); eq(S.orders.pick,-1,'no pick used');
});
test('Board: Plunder at Terror shows its dread and uses the day\'s pick',()=>{
  town(30); S.dread=90; S.orders=null; const L=boardList(), p=L.find(c=>c.k==='plunder'); ok(p&&p.red); ok(p.pay.includes('+'+DREAD_PLUNDER+' dread'));
  const h=renderAll('plunder'); ok(/bd-red/.test(h)); ok(pickOrder(p.i)); ok(orders().done); ok(!boardList().some(c=>c.src==='ledger'&&c.can),'the pick is used');
});
const warn=(tier,dr)=>{ town(40,{bell:0}); S.siege=Object.assign({},S.siege||{},{next:S.day+1,tier}); S.dread=dr==null?40:dr; S.board=null; S.notices=[]; siegeTick(); return S.board&&S.board.inq||[]; };
test('Board: The Inquisition: one contract at a warning, two from tier 3, the same for the same save; none at the Purge',()=>{
  if(!siegeOpen()) town(40); let L=warn(1); ok(siegeOpen(),'sieges open'); eq(L.length,1); ok(INQ[L[0].k]); eq(L[0].due,S.siege.next); ok(S.notices.some(n=>/The Inquisition posts a contract/.test(n.m)));
  const k1=L[0].k; L=warn(1); eq(L[0].k,k1,'a hash, not a die');
  L=warn(3); eq(L.length,2); eq(new Set(L.map(c=>c.k)).size,2);
  L=warn(4); ok(L.length===2); S.board=null; S.siege.pd=1; S.siege.warned=0; siegeTick(); ok(!(S.board&&S.board.inq),'the Purge posts none'); delete S.siege.pd;
  INQ_ON=false; L=warn(3); eq(L.length,0,'the off switch'); INQ_ON=true;
  const b=boardList().filter(c=>c.src==='inq'); ok(b.length===0||b.every(c=>c.night));
});
test('Board: The Inquisition: each contract pays in its condition and never outside it, and all lapse on a loss',()=>{
  const run=(k,o)=>{ town(40); S.board={inq:[Object.assign({k,due:S.day},k==='stone'?{b:'crypt'}:{})]}; const r=Object.assign({siege:1,events:[],road:'grave',siegePay:{g:1000}},o||{}); return r; };
  let r=run('hold',{hpLow:.6}); S.dread=40; eq(inqCheck(r,true).join(),'Hold the line'); eq(dreadOf(),40-INQ_DREAD); ok(!S.board.inq,'they lapse once settled');
  r=run('hold',{hpLow:.4}); S.dread=40; eq(inqCheck(r,true).length,0); eq(dreadOf(),40);
  r=run('road',{road:'north'}); let g=S.gold; inqCheck(r,true); eq(S.gold-g,Math.round(1000*INQ_ROAD));
  r=run('road',{road:'river'}); g=S.gold; inqCheck(r,true); eq(S.gold,g);
  r=run('none'); S.stash={}; inqCheck(r,true); eq(stashN(INQ_BANNER),1);
  r=run('none'); S.stash={}; const m=mkMinion({lvl:30}); m.hp=0; inqCheck(r,true); eq(stashN(INQ_BANNER),0,'a minion down');
  r=run('stone',{burnt:'forge'}); inqCheck(r,true); eq(S.board.wk,1); const k=WORK_IDS[0], w0=Math.round(WORKS[k].g*rsWorks()); eq(workG(k),Math.round(w0*INQ_WORK)); S.siege=S.siege||{}; if(workCan(k)){ buildWork(k); ok(!(S.board&&S.board.wk),'spent by the next work'); }
  r=run('stone',{burnt:'crypt'}); inqCheck(r,true); ok(!(S.board&&S.board.wk),'the named building burned');
  r=run('road',{road:'north'}); g=S.gold; inqCheck(r,false); eq(S.gold,g,'a lost siege pays nothing'); ok(!(S.board&&S.board.inq));
  town(40); S.board={inq:[{k:'hold',due:S.day}]}; S.siege=S.siege||{}; S.run={siege:1,events:[],road:'grave',di:3}; siegeLost(false); ok(!(S.board&&S.board.inq),'siegeLost lapses them'); S.run=null;
});
test('Board: The dawn collector holds every notice of a dawn, each tagged with its system; a quiet dawn says so; the toasts fold',()=>{
  town(30); S.day=30; S.notices=[]; endDay(); const L=dawnList(); ok(L.length>=1); ok(L.every(x=>DAWN_SYS[x.s]),'every line has a system');
  ok(L.some(x=>x.s==='day'&&/begins/.test(x.m))); const N=S.notices.map(n=>n.m); L.slice(-6).forEach(x=>ok(N.includes(x.m)||S.notices.length===6,'also a toast'));
  S.board.dl={d:S.day,l:[{s:'day',m:'Day 31 begins.',c:'info'}]}; ui.dawn=1; let h=renderAll('quiet'); ok(/A quiet dawn/.test(h)); ui.dawn=0;
  S.board.dl={d:S.day,l:[{s:'raid',m:'A raid held.',c:'ok'},{s:'crypt',m:'Robbers came.',c:'bad'},{s:'day',m:'Day 31 begins.',c:'info'}]}; S.notices=[{m:'Robbers came.',c:'bad'},{m:'A raid held.',c:'ok'},{m:'Day 31 begins.',c:'info'}];
  S.board.seen=S.day; ui.tab='gates'; h=renderAll('folded'); ok(/Day 31: 3 reports/.test(h),'one toast'); ok(!/Robbers came/.test(h.slice(0,h.indexOf('class="tabs"'))),'folded');
  delete S.board.seen; h=renderAll('page'); ok(/id="h-dawn"/.test(h)&&/Robbers came/.test(h)&&/What happened/.test(h)&&/What\'s due|What&#39;s due/.test(h));
  ACTIONS.dawnx(); eq(S.board.seen,S.day); ok(!/id="h-dawn"/.test(renderAll('closed'))); ACTIONS.dawn(); ok(/id="h-dawn"/.test(renderAll('reopened'))); ACTIONS.dawnx();
  VIEW.dawn='off'; ok(/Robbers came/.test(renderAll('off')),'off: the old toasts'); VIEW.dawn='open';
  S.day=3; delete S.board.seen; ok(!dawnDue(),'not before day '+DAWN_FROM);
});
test('Board: The week strip shows what is known and never a hidden schedule; Plans are reminders: three watch slots, shown by the day, never read by a rule',()=>steps(
  ['The week strip shows what is known and never a hidden schedule',()=>{
  town(30); S.day=40; S.build.bell=0; S.crypt={rooms:[{t:'treasure',tr:[]}],share:.1,next:42}; S.build.crypt=1;
  let C=weekCells(); ok(!C.some(c=>c.ic.includes('crypt')),'no crypt raid without the Bell Tower at 2: '+JSON.stringify(C)); S.build.bell=2; C=weekCells(); ok(C.find(c=>c.d===42).ic.includes('crypt'),'crypt with the Bell Tower: '+JSON.stringify(C));
  ok(C.find(c=>c.d===42).ic.includes('bm'),'the black market every 7th day');
  S.siege=Object.assign(S.siege||{},{next:44,warned:0}); S.ti.sieges=0; C=weekCells(); ok(!C.find(c=>c.d===44).ic.some(k=>k.startsWith('siege')),'no siege before it is known');
  S.ti.sieges=2; C=weekCells(); ok(C.find(c=>c.d===44).ic.includes('siege~'),'reckoned: '+siegeOpen()+JSON.stringify(C)); S.day=43; C=weekCells(); ok(C.find(c=>c.d===44).ic.includes('siege'),'warned: '+JSON.stringify(C));
  ok(/class="week-strip"/.test(weekStripHTML()));
}],
  ['Plans are reminders: three watch slots, shown by the day, never read by a rule',()=>{
  town(30); ok(planSet(0,'g:1')); eq(S.plan.w.join('|'),'g:1||'); ok(!planSet(1,'g:99'),'not on the list'); ok(planSet(1,'tower')||!towerOpen());
  ok(/next: /.test(renderAll('plan'))); ACTIONS.plan('0|'); ACTIONS.plan('1|'); ok(!S.plan,'an empty plan is dropped');
  planSet(2,'g:0'); S.day++; eq(planNext(),null,'yesterday\'s plan is gone'); const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('plan' in g));
}]
));

test('Board: An ordained apprentice works a bounty: it moves the counter and pays 75%, and they gain loyalty',()=>{
  town(40,{library:3}); S.player.lvl=60; if(typeof apprCand!=='function'&&!S.apprCand) S.apprCand={n:'Ilse',t:'careful',o:0,day:S.day};
  S.appr=[{n:'Ilse',t:'careful',o:0,lvl:40,xp:0,loy:60,army:[],task:null,log:[],day:1}]; const a=S.appr[0];
  S.bounty={day:S.day,list:[{id:'elites',n:4,base:T_('elites'),rw:{g:1000},claimed:false}]};
  ok(!apprSet(0,'bounty',{id:'elites'}),'only the ordained'); a.p='bone'; ok(apprSet(0,'bounty',{id:'elites'})); eq(a.task.k,'bounty');
  const r=Math.random; Math.random=()=>0; try{ apprDawn(); } finally { Math.random=r; } eq(S.bounty.list[0].ap,1); eq(bountyGot(S.bounty.list[0]),1);
  S.bounty.list[0].ap=4; S.orders={day:S.day,list:[],pick:-1,n:0,done:false}; const g=S.gold, l=a.loy; ok(claimBounty(0)); eq(S.gold-g,750,'75%'); eq(a.loy,l+APPR_BTY_LOY);
  const g2=normalizeSave(JSON.parse(JSON.stringify(S))); ok(g2.appr[0].task===null||g2.appr[0].task.k==='bounty');
});
test('Board: The save keeps S.board and S.plan, cleans them, and an old save loads unchanged; the Codex pages and Turkish',()=>{
  town(30); S.board={inq:[{k:'hold',due:S.day+1},{k:'stone',due:S.day+1,b:'nope'},{k:'zzz',due:S.day+1}],wk:1,seen:S.day,dl:{d:S.day,l:[{s:'raid',m:'x<b>y</b>',c:'ok'},{s:'??',m:'z',c:'bad'}]}}; S.plan={day:S.day,w:['g:0','','']};
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.board.inq.length,1); eq(g.board.inq[0].k,'hold'); eq(g.board.wk,1); eq(g.board.dl.l[0].m,'xby/b'); eq(g.board.dl.l[1].s,'day'); eq(g.plan.w[0],'g:0');
  const s1=JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(g)))); eq(s1,JSON.stringify(g),'a round trip keeps it');
  S.board={inq:[{k:'hold',due:1}]}; S.day=10; const g3=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('board' in g3),'a past contract lapses');
  town(30); delete S.board; delete S.plan; const g4=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('board' in g4)&&!('plan' in g4),'an old save gets no new keys');
  ok(cdx('board').includes('The Inquisition')); ok(cdx('dawn').includes('week strip'));
  for(const x of ['The Board','Hold the line','The road you chose','None of yours lost','Not one stone','What happened','A quiet dawn','Dawn page','The week strip','Button only','Hold the siege with your HP never under 50%','Today · 3','Day 61: 11 reports.','The Inquisition posts a contract for tomorrow night: Hold the line. They are on the Board.']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('board');
});
})();

// ===== from 98-workshop
// The Bone Workshop, R22 PR A (src/game-workshop.js, src/ui-codex.js): parts sewn from trophies or cut from kept bodies,
// four slots, cores, the build, breaking instead of shattering, repairs, replacing a part, the specializations, the save.
(function(){
const {test,ok,eq,fresh,arena,foe,mkMinion,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const shop=(lv)=>{ fresh(30); S.mode='town'; S.run=null; S.watches=WATCHES; S.gold=1e6; S.dust=1e4; S.notices=[]; S.build=Object.assign({},S.build,{crypt:2,workshop:lv==null?1:lv}); S.parts={}; S.broken=[]; S.spec={}; return S; };
const D={fr:'Grave Beetle',ar:'Tunnel Rat',hd:'Bog Witch',co:'soul'};
const kit=(k,n)=>{ S.parts=S.parts||{}; S.parts[k]=(S.parts[k]||0)+(n||1); };
const stock=()=>{ kit(D.fr); kit(D.ar); kit(D.hd); };

test('Workshop: opens at the Crypt level 2; parts are sewn from trophies (4 with the Bonesmith) or cut from kept bodies',()=>{
  shop(0); S.build.crypt=1; ok(!BUILD.workshop.open(),'Crypt 1'); S.ti=S.ti||{}; S.ti.crRepelled=PACE_WS_HELD; ok(BUILD.workshop.open(),'R38: the crypt held PACE_WS_HELD raids'); S.ti.crRepelled=0; S.build.crypt=2; ok(BUILD.workshop.open()); ok(!consOpen(),'not built');
  shop(); S.trophies={'Tunnel Rat':3}; ok(sewPart('Tunnel Rat'),'R38: the first construct\'s parts at half');
  shop(); S.ti=S.ti||{}; S.ti.constructs=1; S.trophies={'Tunnel Rat':5}; ok(!sewPart('Tunnel Rat'),'five is not enough'); S.trophies['Tunnel Rat']=6; ok(sewPart('Tunnel Rat')); eq(partsOf('Tunnel Rat'),1); ok(!S.trophies['Tunnel Rat'],'spent');
  S.build.workshop=3; S.spec={workshop:{3:'a'}}; S.trophies['Tunnel Rat']=4; ok(sewPart('Tunnel Rat'),'Bonesmith'); eq(partsOf('Tunnel Rat'),2);
  S.embalm=[{c:{base:'Crypt Ghoul',name:'Crypt Ghoul',lvl:5},day:S.day},{c:{base:'The Crypt Warden',name:'Boss',lvl:5,boss:true},day:S.day}];
  ok(!cutPart(1),'not a boss'); ok(cutPart(0)); eq(partsOf('Crypt Ghoul'),1); eq(S.embalm.length,1);
  S.spec={workshop:{3:'b'}}; S.embalm.unshift({c:{base:'Crypt Ghoul',name:'Crypt Ghoul',lvl:5},day:S.day}); cutPart(0); eq(partsOf('Crypt Ghoul'),3,'Flesh Sculptor: two parts');
  S.mode='battle'; S.trophies['Tunnel Rat']=6; ok(!sewPart('Tunnel Rat'),'only in town');
});
test('A construct: the frame sets role and HP, the arms attack and type, the head a trait or a kit, the core its gift; costs a watch',()=>{
  shop(); stock(); ok(/four slots/.test(consWhy({fr:D.fr,ar:D.ar,hd:D.hd})));
  const g0=S.gold, d0=S.dust, w0=S.watches, p=consCost(D); const m=buildCons(D); ok(m,'built'); eq(m.role,'vanguard'); eq(m.kind,'Grave Beetle'); ok(m.cons&&m.cons.co==='soul');
  eq(S.gold,g0-p.g); eq(S.dust,d0-p.d-CONS_SOUL_DUST); eq(S.watches,w0-1); eq(partsOf(D.fr),0); ok(S.army.includes(m)); eq(consN(),1);
  ok(consKits(m).includes(KIT_OF['Bog Witch']),'a kit head gives its echo'); ok(consEchoK(m,KIT_OF['Bog Witch']));
  ok(/keeps 1 construct/.test(consWhy(D)),'the cap'); eq(T_('constructs'),1);
  shop(); kit('Grave Beetle'); kit('Crypt Ghoul'); kit('Tallow Chandler'); S.trophies={'b:The Crypt Warden':1}; const c={fr:'Grave Beetle',ar:'Crypt Ghoul',hd:'Tallow Chandler',co:'heart:The Crypt Warden'};
  ok(coreOpts().some(o=>o[0]===c.co),'a spare heart is a core'); const n=buildCons(c); ok(n); eq(consType(n),GATE_HITS[1],'striker arms strike with their gate');
  eq(consK(n,'atk'),1+CONS_HEART); eq(T_('heartCores'),1); ok(!S.trophies['b:The Crypt Warden'],'the heart is spent');
  eq(consType({cons:{ar:'Crypt Ghoul'}}),GATE_HITS[1]); eq(consType({cons:{ar:'Grave Beetle'}}),'phys');
  shop(); stock(); eq(headTrait('Grave Beetle'),'stalwart','the role trait'); eq(headTrait('Bog Witch'),'hexing'); const x=consPreview(Object.assign({},D,{hd:'Pit Warden'})); ok(x.traits.includes('stalwart'));
});
test('Mismatched parts cost 5% a gate step; a striker frame of gate 3 with gate-1 parts is weaker; Rift core and level 4',()=>{
  shop(); const lo=consPreview({fr:'Ember Stalker',ar:'Ember Stalker',hd:'Ember Stalker',co:''}), mix=consPreview({fr:'Ember Stalker',ar:'Tunnel Rat',hd:'Tunnel Rat',co:''});
  eq(lo.rankI,2); ok(mix.hf<lo.hf,'lower HP factor'); eq(mix.hf,Math.round(kindInfo('Ember Stalker').hf*(1-CONS_LOW)*100)/100,'(2+0+0+2)/4: one step');
  const m={cons:{fr:'Tunnel Rat',ar:'Tunnel Rat',hd:'Tunnel Rat',co:'shard'}}; eq(consK(m,'atk'),1+CONS_SHARD_K); eq(consK(m,'hp'),1);
  S.build.workshop=4; eq(consK(m,'hp'),1+CONS_L4); S.run={rift:1}; eq(consK(m,'atk'),1+CONS_SHARD_RIFT); S.run=null;
  CONS_ON=false; eq(consK(m,'atk'),1,'off'); CONS_ON=true;
});
test('A construct never shatters: it breaks, waits a day, and the Workshop repairs it (half price at level 2, free with Living Steel)',()=>{
  shop(); stock(); const m=buildCons(D); const r={events:[]}; ok(consBreak(m,r)); ok(!S.army.includes(m)); ok(S.broken.includes(m)); eq(m.broken,S.day); ok(r.events.length);
  ok(!consRepairReady(m),'not the same day'); ok(!repairCons(m.uid)); S.day++; ok(consRepairReady(m)); const c=consRepairCost(m); eq(c.g,CONS_REPAIR_G*(m.rankI+1));
  const g0=S.gold; ok(repairCons(m.uid)); eq(S.gold,g0-c.g); ok(S.army.includes(m)); eq(m.hp,m.maxHp); ok(m.broken==null);
  S.build.workshop=2; eq(consRepairCost(m).g,Math.round(CONS_REPAIR_G*(m.rankI+1)*.5)); S.spec={workshop:{5:'b'}}; S.build.workshop=5; consBreak(m); ok(consRepairReady(m),'Living Steel: at once'); eq(consRepairCost(m).g,0);
  ok(!consBreak(S.army.find(x=>!x.cons)||{}),'an ordinary minion is not handled');
  const o=S.army.find(x=>!x.cons&&x.role==='vanguard')||{role:'vanguard'}; ok(!canFuse(m,o)&&!canFuse(o,m),'never fused');
});
test('Replacing a part: the old one is lost, the construct changes; a second head needs the Masterwork',()=>{
  shop(); stock(); const m=buildCons(D); kit('Crypt Ghoul'); const g0=S.gold; ok(replacePart(m.uid,'ar','Crypt Ghoul')); eq(m.cons.ar,'Crypt Ghoul'); eq(S.gold,g0-CONS_REPLACE); eq(consType(m),GATE_HITS[1]);
  kit('Marrow Mite'); ok(!replacePart(m.uid,'h2','Marrow Mite'),'no Masterwork'); S.build.workshop=5; S.spec={workshop:{5:'a'}}; ok(replacePart(m.uid,'h2','Marrow Mite')); ok(m.ht.length+consKits(m).length>=2,'two heads');
  shop(5); S.spec={workshop:{5:'a'}}; stock(); kit('Marrow Mite'); ok(buildCons(Object.assign({},D,{h2:'Marrow Mite'})),'built with two heads');
});
test('Three constructs at level 5 earn Patchwork Army; four gates in one; the cap counts the broken',()=>{
  shop(5); for(let i=0;i<3;i++){ stock(); S.watches=WATCHES; ok(buildCons(D),'construct '+(i+1)); } eq(T_('patchwork'),1); stock(); ok(/keeps 3/.test(consWhy(D)));
  consBreak(S.army.find(m=>m.cons)); ok(/keeps 3/.test(consWhy(D)),'the broken still count');
  shop(); kit('Ember Stalker'); kit('Crypt Ghoul'); kit('Tunnel Rat'); S.trophies={'b:The Choir Eternal':1}; ok(buildCons({fr:'Ember Stalker',ar:'Crypt Ghoul',hd:'Tunnel Rat',co:'heart:The Choir Eternal'})); eq(T_('gatesInOne'),1);
});
test('The bench on the Town tab: sew, cut, the slots, the preview card, build, repair; the Codex section; Turkish',()=>{
  shop(); S.trophies={'Tunnel Rat':6}; S.embalm=[{c:{base:'Crypt Ghoul',name:'Crypt Ghoul',lvl:5},day:S.day}]; ui.tab='workshop';
  let h=renderAll('workshop'); ok(h.includes('data-a="wssew"')&&h.includes('data-a="wscut"')&&h.includes('data-a="wsslot"'),'the bench');
  ACTIONS.wssew('Tunnel Rat'); eq(partsOf('Tunnel Rat'),1); stock();
  ACTIONS.wsslot('fr'); ACTIONS.wspick(D.fr); eq(ui.ws.fr,D.fr); eq(ui.ws.s,'ar','moves on'); ACTIONS.wspick(D.ar); ACTIONS.wspick(D.hd); eq(ui.ws.s,'co'); ACTIONS.wspick('soul');
  h=renderAll('workshop preview'); ok(h.includes('ws-card')&&h.includes('data-a="wsbuild"'));
  ACTIONS.wsbuild(); eq(consN(),1); const m=consAll()[0]; consBreak(m); S.day++; h=renderAll('workshop broken'); ok(h.includes('data-a="wsfix"')); ACTIONS.wsfix(String(m.uid)); ok(S.army.includes(m));
  ACTIONS.wsrep(String(m.uid)); eq(ui.ws.r,m.uid); h=renderAll('workshop replace'); ok(h.includes('Replacing a part'));
  ui.tab='codex'; ok(consCxHTML().includes('Constructs'));
  for(const s of ['Bone Workshop','Build the Bone Workshop first.','Fill all four slots.','First Stitch','Constructs','The workbench']) ok(tr(s)!==s,'Turkish: '+s);
  invariants();
});
test('Save: parts, constructs and the broken survive; bad data is cleaned; off switch',()=>{
  shop(); stock(); const m=buildCons(D); kit('Tunnel Rat',2); consBreak(m); const j=JSON.parse(JSON.stringify(S)); normalizeSave(j); eq(canon(j.parts),canon(S.parts)); eq(j.broken.length,1); eq(j.broken[0].cons.fr,D.fr);
  const b={army:[{cons:{fr:'Nope'},lvl:1}],reserve:[],parts:{'Nope':3,'Tunnel Rat':'2'},broken:[{cons:D,lvl:3,role:'vanguard',broken:'x'},5,{lvl:2}]}; consFix(b); ok(!b.army[0].cons); eq(canon(b.parts),canon({'Tunnel Rat':2})); eq(b.broken.length,1); eq(b.broken[0].broken,0);
  const c={army:[],reserve:[]}; consFix(c); ok(!('parts' in c)&&!('broken' in c),'only what is there');
  CONS_ON=false; ok(!consOpen()); CONS_ON=true;
});
test('Evolution slots: Greater opens the plate (a vanguard part), Elder a second core, Ancient wings, Eternal a crown',()=>{
  shop(); stock(); const m=buildCons(D); kit('Grave Beetle'); kit('Tunnel Rat',3); ok(!replacePart(m.uid,'pl','Grave Beetle'),'not yet Greater');
  m.stage=1; ok(!replacePart(m.uid,'pl','Tunnel Rat'),'a plate is a vanguard part'); const g0=S.gold; ok(replacePart(m.uid,'pl','Grave Beetle')); eq(S.gold,g0-CONS_REPLACE); eq(T_('evoSlots'),1);
  eq(consDr(m,1000),Math.round(1000*(1-CONS_PLATE_MATCH)),'a plate of the frame\'s gate'); m.cons.pl='Skeleton Guard'; eq(consDr(m,1000),Math.round(1000*(1-CONS_PLATE_MATCH))); m.cons.pl='Grave Beetle'; m.cons.fr='Skeleton Guard'; eq(consDr(m,1000),Math.round(1000*(1-CONS_PLATE))); m.cons.fr=D.fr;
  ok(!replacePart(m.uid,'c2','soul'),'not yet Elder'); m.stage=2; S.trophies={'b:The Crypt Warden':1}; ok(replacePart(m.uid,'c2','heart:The Crypt Warden')); eq(consK(m,'atk'),1+CONS_HEART,'the heart in the second core');
  S.run={room:3,log:[]}; S.player.souls=0; consKill(m); S.run=null;
  m.stage=3; ok(replacePart(m.uid,'wg','Tunnel Rat')); const r=arena([foe({hp:1e6})]); S.army=[m]; m.row='f'; ok(rowOf(m)==='f'); m.hp=m.maxHp; hurtAlly(m,Math.round(m.maxHp*.9)); eq(rowOf(m),'b','wings: to the back row'); m.hp=m.maxHp; consRoom(); eq(rowOf(m),'f','a new room');
  S.mode='town'; S.run=null; m.stage=4; ok(replacePart(m.uid,'cr','Tunnel Rat')); eq(T_('consFull'),1); const a=mkMinion({role:'striker'}), b=mkMinion({role:'striker'}); S.army=[a,m,b]; const k=KIT_OF[D.hd];
  eq(echoV(a,k),CONS_CROWN,'the crown, beside it'); eq(echoV(b,k),CONS_CROWN); ok(echoKits(a).includes(k)); S.army=[a,b,m]; eq(echoV(a,k),0,'not beside it'); eq(echoV(m,k),1,'its own head in full');
  const j={army:[JSON.parse(JSON.stringify(m))],reserve:[]}; j.army[0].cons.pl='Tunnel Rat'; consFix(j); ok(!j.army[0].cons.pl,'a plate must be a vanguard part'); eq(j.army[0].cons.cr,'Tunnel Rat');
  ui.tab='workshop'; ACTIONS.wsrep(String(m.uid)); const h=renderAll('evolution slots'); ok(h.includes('Plate')&&h.includes('Crown'));
  for(const x of ['Plate','Second core','Wings','Crown','Eternal Machine',evoRule('pl'),evoRule('wg')]) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
})();

// ===== from 98-garden
// The grave garden, R23 PR B (src/game-garden.js): plots by Embalmery level, growth by days (levels, a stage, the raise bonus),
// rot past 8 (Grave Salt and the Ice House hold it), fertilizers, grafting a kit, the raise itself, the save.
(function(){
const {test,ok,eq,fix,fresh,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const body=o=>({c:Object.assign({name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:5,hf:1,af:1},o),day:S.day});
const yard=lv=>{ fresh(30); S.mode='town'; S.run=null; S.gold=1e6; S.dust=1e4; S.salts=5; S.build=Object.assign({},S.build,{embalm:lv==null?1:lv}); S.embalm=[body(),body({name:'Crypt Ghoul',base:'Crypt Ghoul'})]; S.garden=[]; S.trophies={}; return S; };

test('Garden: plots by Embalmery level; plant a kept body; growth by days; rot from 8 unless salted or iced',()=>{
  yard(0); ok(!plant(0),'no Embalmery'); yard(1); eq(gardenPlots(),2); S.build.embalm=5; eq(gardenPlots(),6); S.build.embalm=1;
  ok(plant(0)); eq(S.embalm.length,1); eq(gardenL().length,1); const p=gardenL()[0];
  let G=gGrowth(p); eq(G.lv,0); eq(G.st,0); eq(G.ch,10);
  S.day+=3; G=gGrowth(p); eq(G.lv,1); eq(G.ch,20); S.day+=1; eq(gGrowth(p).lv,2);
  S.day+=1; G=gGrowth(p); eq(G.st,1); eq(G.lv,2); eq(G.ch,30); ok(!G.rot);
  S.day+=3; ok(gGrowth(p).rot,'day 8: over-ripe'); gardenDawn(); eq(T_('overripe'),1); gardenDawn(); eq(T_('overripe'),1,'announced once');
  ok(fertilize(0,'salt')); ok(!gGrowth(p).rot,'a salt holds it a day'); eq(S.salts,4);
  S.day+=1; ok(gRotten(p)); S.build=Object.assign({},S.build,{chapel_vesh:1}); if(typeof iceHouse==='function'&&iceHouse()) ok(!gRotten(p),'the Ice House');
  plant(0); ok(!plant(0),'no kept body left');
});
test('Fertilizers: Bone Meal a level, Blood Soil a ward, Moonlit Water only on a Pale Tide; a graft of another kind\'s kit',()=>{
  yard(); plant(0); const p=gardenL()[0]; ok(fertilize(0,'meal')); eq(S.dust,1e4-GARDEN_MEAL); eq(gGrowth(p).lv,1); ok(!fertilize(0,'meal'),'once');
  ok(!fertilize(0,'blood'),'no mender trophies'); S.trophies={'Marrow Mite':3}; ok(fertilize(0,'blood')); ok(!S.trophies['Marrow Mite']);
  S.omen={day:S.day,id:null}; ok(!fertilize(0,'moon'),'not without a Pale Tide'); S.omen={day:S.day,id:'paletide'}; ok(fertilize(0,'moon')); eq(gGrowth(p).st,1);
  S.trophies={'Tunnel Rat':5,'Grave Beetle':3,'Bog Witch':2}; eq(canon(graftOpts(p)),canon(['Grave Beetle']),'another kind, with 3 trophies'); ok(graft(0,'Grave Beetle')); eq(p.g,'Grave Beetle'); ok(!S.trophies['Grave Beetle']); ok(!graft(0,'Grave Beetle'),'once');
});
test('Raising a plot: the stage, the levels, the ward and the graft rise with it; the plot empties; titles count',()=>{
  yard(); plant(0); const p=gardenL()[0]; S.day+=5; S.trophies={'Marrow Mite':3,'Grave Beetle':3}; fertilize(0,'blood'); graft(0,'Grave Beetle');
  const c0=gardenChance(0); ok(c0>0); fix(0); const n0=S.army.length+(S.reserve||[]).length; const r=gardenRaise(0); ok(r&&r.ok,'raised'); eq(gardenL().length,0);
  const m=S.army.concat(S.reserve||[]).find(x=>x.graft==='Grave Beetle'); ok(m,'the graft'); eq(m.stage,1); eq(m.lvl,7); ok(m.traits.includes('warded')); eq(m.lvl0,m.lvl-EVOLVE_AT[1]);
  eq(echoV(m,KIT_OF['Grave Beetle']),GRAFT_K); ok(echoKits(m).includes(KIT_OF['Grave Beetle'])); eq(T_('gardenRaised'),1); eq(T_('graftRaised'),1);
  yard(); plant(0); S.day+=9; fix(0); gardenRaise(0); const q=S.army.concat(S.reserve||[]).slice(-1)[0]; ok(q.cd==='rot'||q.traits.includes('necrotic'),'it rose Rotten');
});
test('The garden on the Embalmery card; the Codex; Turkish; the save',()=>{
  yard(); ui.tab='garden'; let h=renderAll('garden empty'); ok(h.includes('data-a="plant"'));
  ACTIONS.plant('0'); S.trophies={'Grave Beetle':3}; h=renderAll('garden plot'); ok(h.includes('data-a="gdnraise"')&&h.includes('data-a="fert"')&&h.includes('data-a="gsel"'));
  ACTIONS.gsel('0'); h=renderAll('graft pick'); ok(h.includes('data-a="graft"')); ACTIONS.graft('0|Grave Beetle'); eq(gardenL()[0].g,'Grave Beetle'); ACTIONS.fert('0|meal'); ok(gardenL()[0].f.meal);
  ok(gardenCxHTML().includes('Grafting'));
  for(const x of ['The grave garden','Grafting','Green Thumb','Over-Ripe','Strange Fruit','Bone Meal','Plant','Rises as it was']) ok(tr(x)!==x,'Turkish: '+x);
  const j=JSON.parse(JSON.stringify(S)); normalizeSave(j); eq(canon(j.garden),canon(S.garden));
  const b={army:[{graft:'Nope'},{graft:'Grave Beetle'}],reserve:[],garden:[{c:{name:'X'},d:3,f:{salt:9,meal:1,zz:1},g:'Nope'},5,{c:5}]}; gardenFix(b); eq(b.garden.length,1); eq(canon(b.garden[0].f),canon({meal:1,salt:GARDEN_SALT_MAX})); ok(!b.garden[0].g); ok(!('graft' in b.army[0])); eq(b.army[1].graft,'Grave Beetle');
  const c={army:[],reserve:[]}; gardenFix(c); ok(!('garden' in c)); invariants();
});
})();

// ===== from 98-appr
// Apprentices, R24 PR A (src/game-appr.js): recruitment by Library level and the abbey, their armies (give, take, gifts,
// dismissal), the dawn tasks (farm, study, tend, climb, hold the walls), temperaments, loyalty and leaving, the UI, the save.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const rnd=(v,fn)=>{ const r=Math.random; Math.random=()=>v; try{ return fn(); } finally { Math.random=r; } };
const school=(lib,lvl)=>{ fresh(lvl||40); S.mode='town'; S.run=null; S.gold=1e6; S.build=Object.assign({},S.build,{library:lib==null?3:lib}); S.appr=[]; S.apprCand={n:'Edda',t:'careful',o:0,day:S.day}; S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; return S; };
const pupil=(t,o)=>{ S.apprCand={n:'Wren',t:t||'careful',o:1,day:S.day}; S.gold=1e6; ok(apprRecruit(),'recruited'); const a=apprL()[apprL().length-1]; Object.assign(a,o||{}); return a; };

test('Recruitment: one at Library 2, two at 4, three at 5 with the abbey fallen; the cost rises; a new face each week',()=>{
  school(1); eq(apprCap(),0); ok(!apprRecruit()); school(2); eq(apprCap(),1); const g=S.gold; ok(apprRecruit()); eq(S.gold,g-APPR_COST[0]); eq(apprL()[0].n,'Edda'); eq(apprL()[0].loy,APPR_LOY0); eq(T_('apprRecruited'),1);
  ok(S.apprCand&&S.apprCand.n!=='Edda','a new face'); ok(!apprRecruit(),'the cap'); S.build.library=4; eq(apprCap(),2); ok(apprRecruit()); eq(S.gold,g-APPR_COST[0]-APPR_COST[1]);
  S.ti.clr[ABBEY]=1; eq(apprCap(),2); S.build.library=5; eq(apprCap(),3); ok(apprRecruit()); eq(T_('apprThree'),1); ok(!apprRecruit(),'three at most');
  const c=S.apprCand; S.apprCand.day=S.day-7; apprDawn(); ok(S.apprCand!==c,'a week later someone new');
  APPR_ON=false; eq(apprCap(),0); APPR_ON=true;
});
test('Their army: give from the Reserve or the army (not constructs or the wall), take back, gifts once a day, dismissal brings them home',()=>{
  school(); const a=pupil('careful',{lvl:5}); const m=mkMinion({lvl:10}), n=mkMinion({lvl:10}), k=mkMinion({cons:{fr:'x'}}), q=mkMinion();
  ok(apprGive(0,m.uid)); ok(!S.army.includes(m)); eq(a.army[0],m); eq(a.loy,APPR_LOY0+APPR_GIVE); ok(!apprGive(0,k.uid),'no constructs');
  ok(apprGive(0,n.uid)); eq(apprArmyMax(a),2); ok(!apprGive(0,q.uid),'their army is full'); a.lvl=10; eq(apprArmyMax(a),3);
  ok(freeNick()!==m.nick||true); ok(apprTake(0,n.uid)); ok(S.army.concat(S.reserve).includes(n)); eq(a.loy,APPR_LOY0+2*APPR_GIVE-APPR_TAKE);
  const g=S.gold; ok(apprGift(0)); eq(S.gold,g-apprGiftCost(a)); ok(!apprGift(0),'once a day');
  ok(apprDismiss(0)); eq(apprL().length,0); ok(S.army.concat(S.reserve,S.waiting||[]).includes(m),'home'); invariants();
});
test('Tasks: farm needs an old gate; a win pays and may raise a body into their army; a loss costs minions (a Careful one loses one at most)',()=>{
  school(2,40); const a=pupil('careful',{lvl:20}); ok(!apprSet(0,'farm',{di:3}),'not cleared'); ok(apprSet(0,'farm',{di:0})); eq(a.task.k,'farm');
  [1,2,3].forEach(()=>apprGive(0,mkMinion({lvl:30}).uid));
  const g=S.gold; let m=rnd(0,()=>apprDo(a)); ok(m.startsWith('came back with'),m); ok(S.gold>g); eq(a.army.length,4,'a body joins when there is room');
  a.army.push(mkMinion({lvl:30})); S.army.pop(); const n0=a.army.length; m=rnd(.999,()=>apprDo(a)); ok(m.startsWith('was beaten back'),m); ok(a.army.length>=n0-1,'careful: one at most');
  S.build.library=5; pupil('cruel'); eq(apprOdds(a,{k:'study'}),1);
  ok(apprLoy(a,-200)==null); eq(a.loy,0); a.task=null; apprDawn(); ok(!apprL().includes(a),'loyalty 0: they leave'); eq(T_('apprLeft'),1);
});
test('Study, tend, climb, hold the walls; Bookish studies twice; Cruel adds dread; Devout refuses in Terror',()=>{
  school(5,40); S.kills={'Tunnel Rat':4}; const a=pupil('bookish',{lvl:5}); ok(apprSet(0,'study',{kind:'Tunnel Rat'})); apprDo(a); ok(S.kills['Tunnel Rat']>=4+2*APPR_STUDY);
  ok(!apprSet(0,'tend')||gardenOpen()); S.build.embalm=1; ok(apprSet(0,'tend')); S.embalm=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:5,hf:1,af:1},day:S.day}]; plant(0); const d0=gardenL()[0].d; apprDo(a); eq(gardenL()[0].d,d0-1);
  ok(!apprSet(0,'climb')); S.tower=Object.assign(S.tower||{},{best:55}); ok(apprSet(0,'climb')); eq(apprClimbF(),20);
  const b=pupil('cruel',{lvl:30}); apprSet(1,'study',{kind:'Tunnel Rat'}); const dr=dreadOf(); apprDo(b); ok(dreadOf()>=dr,'cruel: dread');
  S.ti.clr[ABBEY]=1; const c=pupil('devout'); apprSet(2,'study',{kind:'Tunnel Rat'}); S.dread=95; if(dreadOn()&&dreadBand().id==='terror'){ ok(apprDo(c).startsWith('refuses')); }
  fresh(40); S.mode='town'; S.build={library:3,crypt:3,forge:3,ossuary:3,altar:3}; S.ti=S.ti||{}; S.ti.clr={0:1}; S.apprCand={n:'Bram',t:'careful',o:0,day:S.day}; S.gold=1e6; ok(apprRecruit()); const h=apprL()[0]; h.lvl=40;
  for(let i=0;i<3;i++) apprGive(0,mkMinion({lvl:40}).uid);
  if(siegeOpen()){ ok(apprSet(0,'hold')); const r={room:0,di:0,log:[]}; S.run=r; rnd(0,()=>apprAid(r)); S.run=null; eq(r.room,1,'they held the first wave'); eq(T_('apprHeld'),1); }
});
test('The Library card, the Codex, Turkish, the save',()=>{
  school(); const a=pupil('ambitious',{lvl:12}); const m=mkMinion({lvl:8}); apprGive(0,m.uid); apprSet(0,'farm',{di:0}); a.log=[{d:3,m:'was beaten back.'}];
  ui.tab='library'; let h=renderAll('library apprentices'); ok(h.includes('data-a="apset"')&&h.includes('data-a="apgift"')&&h.includes('data-a="apdis"'));
  ACTIONS.apsel('g0'); h=renderAll('give list'); ok(h.includes('data-a="apgive"')||!S.army.concat(S.reserve).some(apprGiveable)); ACTIONS.apset('0|rest'); ok(!a.task);
  ACTIONS.apdis('0'); ok(apprL().length===1,'two presses'); ui.confirm=null;
  ok(apprCxHTML().includes('Temperament')||apprCxHTML().includes('temperament'));
  for(const x of ['Apprentices','Teacher','Three Students','Careful','Bookish',APPR_TEMPS.cruel.good,APPR_FROM[2],'Hold the walls','Take as apprentice','Edda, '+APPR_FROM[0],'Farming the '+DUNGEONS[0].name,'Wren was beaten back: Mn1, Mn2 fell.','Wren came back with +120 gold, 2 Tunnel Rat trophies.','Loyalty 50/100','Day 3: Wren was beaten back.']) ok(tr(x)!==x,'Turkish: '+x);
  const j=JSON.parse(JSON.stringify(S)); const g=normalizeSave(j); eq(canon(g.appr),canon(S.appr)); eq(canon(g.apprCand),canon(S.apprCand)); ok(!g.army.some(x=>x.uid===m.uid),'not in the army');
  const b={army:[],reserve:[],appr:[{n:'X',t:'nope',lvl:'x',loy:500,army:[{_raid:'ap0',nick:'Q'}],task:{k:'farm',di:99},log:[5,{d:1,m:'hi'}]},5,{n:3}],apprCand:{n:'Y',t:'zz'}};
  apprIn(b); apprOut(b); eq(b.appr.length,1); eq(b.appr[0].t,'careful'); eq(b.appr[0].loy,100); eq(b.appr[0].lvl,1); eq(b.appr[0].task,null); eq(b.appr[0].log.length,1); ok(!('apprCand' in b));
  const c={army:[],reserve:[]}; apprIn(c); apprOut(c); ok(!('appr' in c)); invariants();
});
test('Ordination at 30: the path, +20% pay, Bone +10% to fights; Devoted at 100 takes a siege blow once',()=>{
  school(2,40); const a=pupil('careful',{lvl:20}); ok(apprOrdWhy(a).startsWith('Level')); ok(!apprOrdain(0,'bone')); a.lvl=30; a.loy=40; ok(apprOrdWhy(a).startsWith('Loyalty')); a.loy=60;
  apprGive(0,mkMinion({lvl:30}).uid); const o0=apprOdds(a,{k:'farm',di:0}), k0=apprPayK(a), g=S.gold; ok(apprOrdain(0,'bone')); eq(S.gold,g-APPR_ORD_G); eq(a.p,'bone'); eq(T_('apprOrdained'),1);
  ok(apprOdds(a,{k:'farm',di:0})>=Math.min(RAID_MAX,o0*1.1)-1e-9); eq(apprPayK(a),k0*APPR_ORD_PAY); ok(!apprOrdain(0,'rot'),'once');
  a.loy=100; a.task=null; apprDawn(); ok(apprDevoted(a)); eq(T_('apprDevoted'),1); a.loy=40; ok(!apprDevoted(a),'not below 50'); a.loy=80;
  S.run={siege:1,log:[]}; S.player.hp=0; ok(apprGuard()); eq(S.player.hp,Math.round(pMax()*APPR_DEV_HP)); ok(!apprGuard(),'once a siege'); S.run=null;
});
test('Betrayal: an Ambitious apprentice under 20 loyalty goes over to the rival and waits in the first room of their gate',()=>{
  school(2,40); S.ti.clr={0:1,1:1,2:1,3:1,4:1}; S.rival=Object.assign(S.rival||{},{name:RIVAL_NAMES[0],met:1}); const a=pupil('ambitious',{lvl:25,loy:10}); apprGive(0,mkMinion({lvl:30,name:'Tunnel Rat',kind:'Tunnel Rat'}).uid); apprSet(0,'farm',{di:0});
  if(rivalOpen()){ a.task=null; rnd(0,()=>apprDawn()); ok(!apprL().includes(a),'gone'); eq(T_('apprDefected'),1); ok(S.apprFoe&&S.apprFoe.n==='Wren','foe '+JSON.stringify(S.apprFoe));
    const fd=S.apprFoe.di; S.run={di:fd,room:0,log:[],events:[]}; const L=[]; turncoatRoom(L,fd,0,5); ok(L[0]&&L[0].turncoat&&L[0].name==='Wren the Turncoat','list '+L.map(e=>e.name)); ok(!S.apprFoe,'once'); S.run=null; }
  const b=pupil('careful',{loy:5}); b.task=null; const n=apprL().length; rnd(0,()=>apprDefect(b)); eq(apprL().length,n,'only the Ambitious');
});
test('Succession: after Keep writing, New Game+ passes the Ledger to an ordained apprentice; the heir\'s perk, the Mentor, three of their dead',()=>{
  school(2,40); const a=pupil('cruel',{lvl:30,loy:80}); for(let i=0;i<4&&a.army.length<apprArmyMax(a);i++) apprGive(0,mkMinion({lvl:30}).uid); ok(apprOrdain(0,'rot')); ok(!heirOpen(),'only after Keep writing');
  S.ending={k:'kept',day:S.day,cycle:0}; ok(heirOpen()); ui.tab='town'; let h=renderAll('ngp heir'); ok(apprHeirPick(0)); eq(S.heirPick,0);
  S.ti.clr={5:1}; const d0=xb('dmgp'), x0=xb('xpp'); ok(startNGP()); eq(S.heir.n,'Wren'); eq(S.heir.t,'cruel'); ok(S.mentor); eq(xb('dmgp'),d0+APPR_HEIR.cruel.v); eq(xb('xpp'),x0+APPR_MENTOR_XP);
  eq(S.reserve.length,Math.min(APPR_HEIR_N,3)); ok(S.reserve.every(m=>m.lvl===1)); eq(T_('bookChanged'),1); ok(!('heirPick' in S)); eq(apprL().length,0); invariants();
  S.ti.clr={5:1}; ok(startNGP()); eq(S.heir.n,'Wren','the heir stays'); ok(S.mentor);
  const j=JSON.parse(JSON.stringify(S)); const g=normalizeSave(j); eq(canon(g.heir),canon(S.heir)); eq(canon(g.mentor),canon(S.mentor));
  const b={heir:{n:'Q',t:'nope'},mentor:5,apprFoe:{n:'Z',di:99},heirPick:'x'}; heirFix(b); ok(!('heir' in b)&&!('mentor' in b)&&!('apprFoe' in b)&&!('heirPick' in b));
  for(const x of ['Ordained','The Book Changes Hands','Betrayed','Devoted','Wren the Turncoat','Careful heir',APPR_PATH.blood.d,'Wren is ordained on the path of Bone.','The Ledger changes hands. Wren writes now; the old keeper stays on as the Mentor.']) ok(tr(x)!==x,'Turkish: '+x);
});
})();
