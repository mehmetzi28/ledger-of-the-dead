// One purse, R33 (src/game-purse.js): every currency's new sources and sinks, the black market's converter, the four
// research nodes that cost a second currency, abyssal trophies and lines, the Delver pieces, the tournament's line, the
// Purse page, the save, the Codex and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const town=(lv,b)=>{ fresh(lv||40); S.mode='town'; S.gold=1e6; S.dust=1e4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1}; S.build=Object.assign({crypt:2,forge:1,library:2,yard:2,embalm:3,workshop:1,garden:1},b||{}); S.watches=WATCHES; S.day=42; return S; };
const tem=()=>{ const it=addItem(Object.values(ITEM).find(d=>!d.uq&&!d.tower&&d.set===3&&d.slot==='weapon').id,[['atk',1]]); return it; };
test('Purse: the table lists every currency the save counts, and each source and sink names a function that exists',()=>{
  town(); const keys=PURSE.map(C=>C.k); for(const k of ['gold','dust','shards','tok','ess','spirits','rp','parts','ore','salt','abyss','seal']) ok(keys.includes(k),'listed: '+k);
  for(const C of PURSE){ ok(typeof C.held()==='number','held: '+C.k); ok(C.src.length>=1&&C.sink.length>=1,C.k);
    for(const [t,cx,fn] of C.src.concat(C.sink)){ ok(typeof window[fn]==='function'||typeof eval(fn)==='function',C.k+': '+fn+' exists'); ok(t.length>3); } }
  for(const k of ['shards','tok','ess','spirits','parts','ore','salt']){ const C=PURSE.find(x=>x.k===k); ok(C.src.length>=3&&C.sink.length>=3,k+': three sources and three sinks'); }
  ui.tab='purse'; const h=renderAll('purse'); ok(/id="h-ps">The Purse/.test(h)); ok(/Not met yet/.test(h),'a currency never earned shows its first source');
  S.rift={best:5,shards:7}; ok(/Rift Shards <span class="u-tag num">7/.test(renderAll('purse2')));
});
test('Purse: crypt raids, nemeses, the Pit, the Orchard, spells and the Choir pay the new sources, each in its condition',()=>{
  town(); S.trophies=S.trophies||{}; let L={day:42}; psRepelled(L,'robbers',{fallen:[]}); eq(S.pit.tok,1); ok(/1 Pit token/.test(L.ps));
  L={day:43}; S.rp=0; psRepelled(L,'delvers',{fallen:[{lock:1}]}); eq(S.pit.tok,4); eq(riftShards(),2); eq(S.rp,5); eq(S.map.ore,1); ok(/lump of ore/.test(L.ps)); ok(crLine(Object.assign(L,{band:'delvers',won:true})).includes('The purse:'));
  S.rp=0; psNemesis({g:2}); eq(S.rp,3); eq(riftShards(),2,'no shards under the Throne'); psNemesis({g:5}); eq(riftShards(),5);
  const tok=S.pit.tok; ok(psVillageChamp()===2); eq(S.pit.tok,tok+2);
  S.rp=0; ok(/heartforged line/.test(psTour())); eq(S.rp,5); eq(S.pit.hfl,1);
  const M=mapSt(); M.ore=0; eq(psOrchard({t:{k:'raid',di:4},won:2}),2); eq(psOrchard({t:{k:'raid',di:3},won:2}),0);
  S.spells=['Grave Robber|0','Grave Robber|0']; S.essence=0; const r={souls:0,lantern:[]}; spiritBank(r,'clear'); eq(S.essence,1,'two spells kept: an essence'); r.spX=1; spiritBank(r,'clear'); eq(S.essence,1,'a spell spent: none');
  eq(psFellSouls({souls:6}),0,'only the Choir');
  PURSE_ON=false; L={day:44}; psRepelled(L,'delvers',{fallen:[]}); ok(!L.ps,'off: nothing'); PURSE_ON=true;
});
test('Purse: Shard and ore temper, the lens, the Drill, trap tokens, the door, the garden, rest and rubbing each spend and do what they say, within their caps',()=>{
  town(); const it=tem(); S.rift={best:5,shards:20}; const n=psShardTemper(it), g=S.gold;
  ok(temper(it.u,0,'s')); eq(S.gold,g,'no gold'); eq(riftShards(),20-n); ok(!temper(it.u,0,'s'),'one a day'); S.day++;
  mapSt().ore=3; const c=temperCost(it), g2=S.gold; ok(temper(it.u,0,'o')); eq(g2-S.gold,Math.round(c*(1-2*PS_ORE_K))); eq(S.map.ore,1);
  S.rp=0; S.rift.shards=50; eq(psLens(15),30); eq(psLensLeft(),5); ok(psLensWhy(6)!==''); eq(psLens(5),10); eq(psLensLeft(),0); S.day+=7; eq(psLensLeft(),PS_LENS_WK,'a new week');
  S.army=[mkMinion({lvl:30})]; const m=mkMinion({lvl:10}); S.reserve=[m]; pitSt().tok=10; const xp0=m.lvl*1e6+m.xp; ok(psDrill(m.uid)>=0); ok(m.lvl*1e6+m.xp>xp0,'it trained'); eq(S.pit.tok,2); eq(psDrillWhy(m.uid),'It takes '+PS_DRILL+' Pit tokens.');
  crSt(); pitSt().tok=20; const g3=S.gold; ok(psTrap(0,'mirror')); eq(g3-S.gold,1000,'half the gold'); eq(S.pit.tok,10); ok(S.crypt.rooms[0].tr.includes('mirror'));
  S.essence=10; S.run={rooms:3,room:2,souls:0,di:2,log:[],events:[]}; S.mode='battle'; ok(psDoor()); eq(S.run.souls,1); eq(S.essence,5); eq(psDoorWhy(),'Once a run.'); S.run.room=1; delete S.run.psDoor; ok(/boss room/.test(psDoorWhy())); S.run=null; S.mode='town';
  S.garden=[{c:{name:'Ghoul',base:'Ghoul',lvl:5},d:S.day,f:{}}]; S.essence=5; ok(fertilize(0,'ess')); eq(S.garden[0].d,S.day-1); eq(S.essence,2); ok(!fertCan(S.garden[0],'ess'),'once a plot');
  vilAll().salt=2; ok(fertilize(0,'gsalt')); eq(S.garden[0].f.salt,1); eq(S.vil.salt,1);
  S.player.corr=10; S.spirits={'Ghoul|0':5}; for(let i=0;i<PS_REST;i++) ok(psRest('Ghoul|0')); ok(corr()<10); ok(psRestWhy('Ghoul|0')!=='','three a day'); S.day++; ok(psRest('Ghoul|0'));
  S.memorial=[{nick:'Bob',name:'Ghoul',kind:'Ghoul',rk:0,st:1,day:3,lvl:5,tr:[]}]; const e=S.memorial[0], hc=psRubCost(e), g4=S.gold; eq(hc,Math.round(headCost(e)*.75)); ok(psRub(0)); eq(g4-S.gold,hc); eq(e.hs,1); ok(!S.spirits['Ghoul|0'],'the last spirit of its kind spent');
  S.dust=100; vilAll().salt=0; ok(psSaltMake()); eq(S.vil.salt,1); eq(S.dust,100-PS_SALT_DUST); S.build.embalm=2; ok(psSaltWhy()!=='');
});
test('Purse: parts make charms and banners, ore plates a construct, and a Pit champion cuts into parts',()=>{
  town(); const name=charmKinds().find(n=>charmKnown(n))||Object.keys(KIT_OF).find(n=>charmKey(n)); if(!charmKnown(name)){ S.kills=S.kills||{}; S.kills[name]=999; }
  S.parts={[name]:2}; S.trophies[charmKey(name)]=0; eq(psCharmParts(name),2); eq(psCharmTro(name),0); ok(craftWhy(name)!==''); eq(craftWhy(name,true),''); ok(craftCharm(name,true)); ok(!S.parts[name],'two parts spent');
  S.parts={[name]:3}; S.stash={}; ok(psCloth('bn_host')); eq(stashN('bn_host'),1); eq(psPartN(),1);
  const m=mkMinion({lvl:10}); m.cons={fr:name,ar:name,hd:name,co:''}; m.broken=S.day-1; S.broken=[m]; mapSt().ore=1; const g=S.gold; ok(repairCons(m.uid,true)); eq(S.gold,g,'no gold'); ok(!S.map.ore);
  pitSt().beat=[0]; S.pit.tok=20; const k=psCut(0); ok(k); eq(partsOf(k),2+(k===name?1:0)); eq(S.pit.tok,20-PIT_BODY); ok(pitBodyWhy(0)!=='','the body is taken');
});
test('Purse: the converter: every line loses at least 10% at PURSE_VAL, the trade graph has no cycle, each line once a week',()=>{
  town(); for(const k of PS_CV_IDS){ const C=PURSE_CV[k], gv=PURSE_VAL[C.give[0]]*C.give[1], tv=PURSE_VAL[C.take[0]]*C.take[1]; ok(gv<=tv*.9,k+': '+gv+' for '+tv); }
  const edges=PS_CV_IDS.map(k=>[PURSE_CV[k].take[0],PURSE_CV[k].give[0]]).concat([['troC','dust'],['heart','heart']].filter(e=>e[0]!==e[1]));
  const reach=(a,seen)=>{ for(const [x,y] of edges) if(x===a&&!seen.has(y)){ seen.add(y); reach(y,seen); } return seen; };
  for(const [a] of edges) ok(!reach(a,new Set()).has(a),'no cycle through '+a);
  S.day=49; ok(bmOpen()); S.dust=100; vilAll().salt=0; ok(psCv('salt')); eq(S.vil.salt,5); eq(psCvWhy('salt'),'Traded this week.'); S.rift={best:0,shards:5}; ok(psCv('tok')); eq(S.rift.shards,2);
  ui.tab='market'; ui.mk='bm'; ok(/The converter/.test(renderAll('m2'))); ui.mk=null; S.day=50; ok(psCvWhy('tok')!=='','shut on other days');
  CRYPT_ON=false; S.day=56; const g=S.gold; ok(psCv('seal')); eq(g-S.gold,PS_SEAL_G); ok(psSeals()>=1); CRYPT_ON=true; S.day=63; eq(psCvWhy('seal'),'off','the seal is for a shut crypt only');
});
test('Purse: abyssal trophies drop past floor 100 only, forge a Throne piece with one abyssal line, and the lines cap',()=>{
  town(); const r={loot:[],events:[],gold:0,spoils:[]}; towerBossLoot(100,r); ok(!r.troph||!Object.keys(r.troph).some(k=>k.startsWith('a:')),'not at 100'); const r2={loot:[],events:[],gold:0,spoils:[]}; towerBossLoot(110,r2); ok(Object.keys(r2.troph).some(k=>k.startsWith('a:')));
  S.trophies['a:moth']=6; const it=psAbyssForge('weapon','deep'); ok(it); eq(ITEM[it.id].set,5); eq(it.ab,'deep'); eq(psAbyss(),0);
  S.equip.weapon=it; S.tower.best=160; eq(purseB('dmgp'),6); S.tower.best=999; eq(purseB('dmgp'),15,'capped');
  const a2=addItem(Object.values(ITEM).find(d=>!d.uq&&!d.tower&&d.set===5&&d.slot==='armor').id); a2.ab='press'; S.equip.armor=a2; eq(purseB('drp'),0,'outside the Tower'); S.run={tw:1}; eq(purseB('drp'),10); S.run=null;
});
test('Purse: Delver pieces: two give road damage, three double the crypt\'s traps and pay delvers more',()=>{
  town(); S.trophies['d:Paladin']=12; S.equip={}; const pieces=GEAR_SLOTS.map(sl=>psDvForge(sl)); ok(pieces.every(it=>it&&it.dv===1)); eq(ITEM[pieces[0].id].set,psDvGate());
  S.equip.weapon=pieces[0]; eq(psDvN(),1); S.run={sv:'den'}; eq(purseB('dmgp'),0); S.equip.armor=pieces[1]; eq(purseB('dmgp'),PS_DV_ROAD); S.run=null; eq(purseB('dmgp'),0,'not at a gate');
  eq(psDvTrap(),0); S.equip.relic=pieces[2]; eq(psDvTrap(),PS_DV_TRAP); S.rp=0; const L={day:50}; psRepelled(L,'delvers',{fallen:[]}); eq(S.rp,5+PS_DV_RP);
  const party=[{n:'A',hp:100,maxHp:100,atk:1,role:'striker'}], rooms=[{t:'hall',tr:['spikes'],posts:[]},{t:'treasure',tr:[],posts:[]}]; const res=crSim(rooms,party,false,7); ok(res.lines.some(x=>/second time/.test(x[1]))); eq(party[0].hp,100-15-8);
});
test('Purse: the tournament line goes on a free slot, or waits; the four nodes cost both currencies and their hooks read them',()=>{
  town(); S.pit=Object.assign(pitSt(),{hfl:1}); const it=tem(); ok(psHfPieces().includes(it)); const k=psHfKeys(it)[0]; ok(psHfApply(it.u,k)); eq(it.ro.length,2); eq(it.ro[1][1],Math.max(1,Math.round(rollMax(it,k)*PS_HF_K))); ok(!S.pit.hfl); ok(!psHfApply(it.u,psHfKeys(it)[0]),'nothing held');
  S.rp=100; S.research={clean:1,sinew:1,manalines:1,ledgerm:1,ledger:1,cold:1}; S.rift={best:0,shards:0}; ok(/Rift Shards/.test(rsWhy('lens'))); S.rift.shards=20; ok(rsLearn('lens')); eq(S.rift.shards,0); ok(rbK()>RB_OUT);
  S.essence=40; const lc=lanternCap(); ok(rsLearn('wells')); eq(lanternCap(),lc+1); eq(rsBossCall(),15); eq(S.essence||0,0);
  vilAll().salt=6; ok(rsLearn('salted')); eq(S.vil.salt,1); pitSt().tok=30; ok(rsLearn('drills')); eq(S.pit.tok,0);
  S.army=[mkMinion({lvl:30})]; const m=mkMinion({lvl:10}); S.reserve=[m]; psPitFought([m.uid]); ok(Array.isArray(S.pit.du)); const xp0=m.lvl*1e6+m.xp; S.day++; psPitDrills(); ok(m.lvl*1e6+m.xp>xp0,'the Yard drilled it'); ok(!S.pit.du);
  if(MAP_ON){ S.vil.mill.st=40; const d=mapDist(mapPos(),'vm'); eq(tripSteps('vm'),Math.max(0,d-1+wxLong(d))); }
});
test('Purse: off switches it all; the save keeps the new keys, cleans them, and an old save loads unchanged; Codex and Turkish',()=>{
  town(); S.purse={d:S.day,st:S.day,lw:6,ln:5,rest:2,zz:4}; S.pit=Object.assign(pitSt(),{hfl:7,du:[S.day,1,2]}); const it=tem(); it.ab='nope'; const it2=tem(); it2.dv=3; S.trophies['a:moth']=2;
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('zz' in g.purse)); eq(g.purse.ln,5); eq(g.pit.hfl,1); eq(g.pit.du.length,3); ok(!g.inv.find(x=>x.u===it.u).ab); eq(g.inv.find(x=>x.u===it2.u).dv,1); eq(g.trophies['a:moth'],2);
  eq(JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(g)))),JSON.stringify(g),'a round trip keeps it');
  town(); delete S.purse; const g2=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('purse' in g2)); ok(!g2.pit||!('hfl' in g2.pit));
  PURSE_ON=false; S.rift={best:0,shards:50}; const it3=tem(); ok(!temper(it3.u,0,'s')); eq(psLens(5),0); ok(psCvWhy('salt')==='off'); eq(rsWhy2('lens'),'off'); eq(purseB('dmgp'),0); PURSE_ON=true;
  ok(cdx('purse').includes('converter')); ok(cdx('purse').includes('Abyssal trophies'));
  for(const x of ['The Purse','Rift Shards','Pit tokens','Shard Lenses','Pit Drills','Essence Wells','Salted Roads','Deep-forged','Pressure-tempered','Temper · 2 Rift Shards','A Soul at the door · 5 Soul Essence','The converter','For 3 Rift Shards.','Rough values in gold, as the black market weighs them: a shard 300, a token 150, an essence 100, a part 500, an ore 120, a sack 80.','Lay a spirit to rest: corruption -1, 3 a day (2 left today).','Research · 20 + 30 Pit tokens']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('purse');
});
})();
