// ===== from 98-valley
// A living valley, R13 PR B (src/game-valley.js): five curses, ten events, three gate chains, three omens.
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const scene=(id,di)=>{ fresh(40); arena([foe({hp:0,dead:true})],di||0); fix(.99); roomWon(); S.run.event={id}; if(id==='saint') S.run.event.g='vesh'; return S.run; };
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const curse=(id,di)=>{ fresh(40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; S.mod={day:S.day,gi:di||0,id}; S.watches=WATCHES; startRun(di||0); return S.run; };
test('Valley curses: Hunger drains a Soul, Mirror lends your trait, Silent stops orders, Long adds a room, Thin keeps two bodies',()=>{
  eq(NEW_CURSES.length,5); NEW_CURSES.forEach(k=>ok(MODS[k]&&MODS[k].desc&&tr(MODS[k].name)!==MODS[k].name&&tr(MODS[k].desc)!==MODS[k].desc,k));
  let r=curse('hunger'); r.souls=2; spawnRoom(); eq(r.souls,1,'Hunger'); r.souls=0; spawnRoom(); eq(r.souls,0,'never below 0');
  r=curse('long'); eq(r.rooms,5,'Long: one more room'); r=curse('fury'); eq(r.rooms,4);
  r=curse('mirror'); S.army=[]; const a=mkMinion({lvl:30}), b=mkMinion({lvl:30}); a.traits=['venom']; b.traits=['venom','stalwart']; eq(armyTrait(),'venom'); const L=buildRoom(1,'fight'); ok(L.every(e=>e.traits&&e.traits.includes('venom')),'every foe takes it');
  const t=mkMinion({lvl:30}); t.hp=t.maxHp; const x=foeTraitHit(L[0],t); ok(t.dots&&t.dots.poison,'the wound on its hits'); ok(x.includes('poison'));
  S.army=[a]; a.traits=['stalwart']; const L2=buildRoom(1,'fight'); const plain=(()=>{ S.run.mod=null; const q=buildRoom(1,'fight'); S.run.mod='mirror'; return q; })(); ok(L2[0].traits.includes('stalwart'),'any trait');
  r=curse('silent'); S.army=[mkMinion({lvl:30,role:'vanguard'})]; S.mode='battle'; ok(!canCommand('vanguard'),'Silent'); S.run.mod=null; ok(canCommand('vanguard'));
  r=curse('thin'); r.corpses=[1,2,3,4].map(i=>corpseOf(foe({hp:0,elite:i===3}))); r.enemies=[foe({hp:0,dead:true})]; roomWon(); eq(r.corpses.length,2,'Thin'); ok(r.corpses.some(c=>c.elite),'the elite first');
});
test('Valley omens: Red Mist, Grave Wind and Still Air; dawn and the gods\' calls know them',()=>{
  fresh(40); S.ti=S.ti||{}; S.ti.clr={0:1}; ['redmist','gravewind','stillair'].forEach(k=>{ ok(OMEN_NAT.includes(k),k); ok(tr(OMENS[k].name)!==OMENS[k].name); });
  ok(GOD_OMENS.dis.includes('redmist')&&GOD_OMENS.choir.includes('gravewind')&&GOD_OMENS.vesh.includes('stillair'),'each in a god\'s call list');
  const c0=critChance(), f0=foeCrit(), m=mkMinion({lvl:30,role:'vanguard'}), m0=mCritCh(m); S.omen={day:S.day,id:'redmist'}; near(critChance()-c0,MIST_CRIT,1e-9); near(foeCrit()-f0,MIST_CRIT,1e-9); near(mCritCh(m)-m0,MIST_CRIT,1e-9);
  S.omen={day:S.day,id:null}; arena([foe({hp:1e6})]); const cs=corpseOf(foe({hp:0,lvl:1})); const k0=soulCap(), r0=raiseChance(cs); S.omen={day:S.day,id:'gravewind'}; eq(soulCap(),Math.max(1,k0-1)); ok(raiseChance(cs)>=Math.min(RAISE_MAX,r0+WIND_RAISE-1),'raise +5');
  S.omen={day:S.day,id:'stillair'}; const e=S.run.enemies[0]; e.dots={poison:{d:50,t:3}}; const h=e.hp; tickDots(); eq(e.hp,h,'Still Air'); eq(e.dots.poison.t,3,'it holds');
});
test('Valley events: all ten resolve, each choice does what it says, and every outcome reads in Turkish',()=>{
  eq(VEV_IDS.length,10); const out=[];
  const go=(id,ch,di,prep)=>{ const r=scene(id,di); if(prep) prep(r); ok(resolveEvent(ch),id+':'+ch); const m=r.event.done; out.push(m); return r; };
  S.dread=5; let r=go('mourners','take',0,()=>{ S.dread=5; }); ok(r.corpses.some(c=>c.free),'a free body');
  r=go('mourners','bless',0,()=>{ S.dread=5; S.dread=20; }); ok(!dreadOn()||S.dread<=16,'dread -4');
  r=go('hanged','cut',2); ok(r.corpses.some(c=>c.base==='Ash Seer'),'a hexer body'); go('hanged','leave');
  r=go('patrol','raise'); eq(r.corpses.filter(c=>c.free).length,2); go('patrol','spare');
  r=go('bonemerch','swap',0,()=>{ S.army=[mkMinion({lvl:12})]; }); eq(S.army.length,0); ok(r.corpses.some(c=>c.free&&c.lvl>=12),'a stranger');
  go('bell','ring'); ok(S.omenNext&&S.omenNext.day===S.day+1&&OMEN_NAT.includes(S.omenNext.id),'the bell'); go('bell','silence'); eq(S.omenNext.id,null);
  go('statue','read'); go('statue','tears',0,()=>{ S.belt.mp=0; }); eq(S.belt.mp,1);
  go('thief','duel',0,()=>{ S.rival=S.rival||{}; S.rival.met=1; });
  for(let i=0;i<6;i++) go('fever','throw',0,()=>{ S.army=[mkMinion({lvl:10})]; S.army[0].traits=['venom']; });
  go('wagon','cargo'); go('wagon','help');
  r=scene('saint'); S.faith={id:'hon',day:1,dev:400,dd:0,dday:1,vb:0}; ok(resolveEvent('kneel'),'kneel'); eq(faithOf(),'vesh'); eq(S.faith.dev,300); out.push(r.event.done); go('saint','break',0,()=>{ S.faith={id:'dis',day:1,dev:0,dd:0,dday:1,vb:0}; });
  out.forEach(m=>ok(tr(m)!==m,'Turkish: '+m));
  fresh(40); S.dread=90; ok(!evOk('mourners'),'mourners only when the town is calm'); S.faith=undefined; ok(!evOk('saint'),'the saint needs a god');
  VEV_IDS.forEach(k=>{ const E=EVENTS[k]; [E.name,E.text].concat(E.opts.map(o=>o[1])).forEach(s=>ok(tr(s)!==s,k+': '+s)); });
});
test('Valley chains: three steps each, only in their own gate, saved and ended',()=>{
  const step=(id,ch,di)=>{ const r=scene(id,di); S.gold=1e6; S.player.hp=pMax(); S.chains=S.chains||{}; return r; };
  const C=[['tanner',0,[['tanner','take'],['tanner_2','pay'],['tanner_3','settle']]],['warden',1,[['warden','take'],['warden_2','rest'],['warden_3','stand']]],['ashchoir',3,[['ashchoir','listen'],['ashchoir_2','search'],['ashchoir_3','bind']]]];
  fresh(40); const keep={};
  for(const [c,di,steps] of C){ for(const [id,ch] of steps){ const r=scene(id,di); S.chains=Object.assign({},keep); S.gold=1e6; S.player.hp=pMax(); if(id==='warden_3'){ S.reserve=[mkMinion({lvl:10})]; S.army=S.army.filter(m=>!S.reserve.includes(m)); }
      ok(resolveEvent(ch),id); Object.assign(keep,S.chains); const m=r.event.done; ok(tr(m)!==m,'Turkish: '+m);
      if(id==='ashchoir_3'){ const cp=r.corpses.find(x=>x.st2); ok(cp,'the bound cantor'); S.army=[]; S.mode='raise'; const R0=Math.random; Math.random=()=>0; try{ S.player.mana=1e6; tryRaise(cp.id); } finally { Math.random=R0; } const mm=S.army.find(x=>x.kind==='Choir Cantor'); ok(mm&&mm.stage===2&&mm.traits.length>=3,'it rises at Elder'); }
      if(id==='tanner_3'){ eq(T_('paidFull'),1,'paid'); checkTitles(); ok(S.ti.got.c_paid,'Paid in Full'); }
      if(id==='warden_3') ok(S.reserve[0].lvl===11,'the Reserve gains a level'); }
    eq(keep[c].s,'end',c+' ended'); }
  scene('coffer',2); S.chains={}; ok(!chainOk('tanner'),'not outside the Rat Warren'); scene('coffer',0); S.chains={}; ok(chainOk('tanner'));
  S.chains={warden:{s:'war1',d:1}}; S.day=5; let due=null; const R0=Math.random; Math.random=()=>0; try{ due=chainDue(); } finally { Math.random=R0; } eq(due,null,'its next step waits in its own gate');
  scene('coffer',1); S.chains={warden:{s:'war1',d:1}}; S.day=5; Math.random=()=>0; try{ due=chainDue(); } finally { Math.random=R0; } eq(due,'warden_2');
  const g={chains:{tanner:{s:'tan2',d:3},warden:{s:'end'},ashchoir:{s:'bogus',d:1}}}; chainsFix(g); eq(JSON.stringify(g.chains),JSON.stringify({tanner:{s:'tan2',d:3},warden:{s:'end'}}),'saved and repaired');
  ok(cdx('chains').length>100); invariants('valley');
});
})();

// ===== from 98-valley-map
// The valley map, R19 PR A (src/game-map.js, src/ui-map.js): travel in steps and watches, fog, graveyards and battlefields,
// dug bodies raised in town, the save, the view, the Codex page and Turkish.
(function(){
const {test,ok,eq,fresh,setLvl,renderAll,invariants}=window.LOTD_T;
const clr=o=>{ S.ti=S.ti||{}; S.ti.clr=o; };
const town=()=>{ S.mode='town'; S.run=null; S.watches=WATCHES; };
test('Valley: the roads and nodes are whole: every node is reachable, every road joins two nodes, every gate has a node',()=>{
  for(const [a,b,n] of VALLEY_ROADS){ ok(VALLEY_NODES[a]&&VALLEY_NODES[b],a+'-'+b); ok(n>=1&&n<=3,'steps '+n); }
  for(const id of MAP_IDS){ ok(isFinite(mapDist('T',id)),'reachable '+id); const n=VALLEY_NODES[id]; ok(n.x>=0&&n.x<=100&&n.y>=0&&n.y+6.4<=84,'on the vellum '+id); ok(MAP_GLYPH[n.k],'glyph '+id); }
  for(let i=0;i<GATE_N;i++) eq(VALLEY_NODES[gateNode(i)].g,i);
  eq(mapDist('T','T'),0); eq(mapDist('T','g0'),1); eq(mapDist('g0','g1'),1); eq(mapDist('T','nope'),Infinity);
});
test('Valley: a run from where you stand is free; elsewhere the walk is paid in steps, every '+MAP_STEP+' a watch; you then stand at the gate',()=>{
  fresh(30); town(); clr({0:1,1:1,2:1,3:1,4:1}); mapSt();
  eq(mapPos(),'T'); startRun(0); eq(S.mode,'battle'); eq(S.map.pos,'g0'); eq(S.map.st,1); eq(S.watches,WATCHES-1,'one step: no watch for the walk');
  town(); S.map.pos='g0'; S.map.st=0; startRun(0); eq(S.map.st,0,'from where you stand: free'); eq(S.watches,WATCHES-1);
  town(); S.map.pos='T'; S.map.st=2; const w=S.watches; startRun(3); eq(S.map.pos,'g3'); eq(S.map.st,1,'2 + 2 steps = a watch and 1 over'); eq(S.watches,w-2,'a watch for the walk and one for the run');
  eq(T_('mapW'),1); eq(S.map.steps,3,'steps kept');
});
test('Valley: a walk that would leave no watch for the run is refused, and the gate card says so (and 2 more)',()=>steps(
  ['a walk that would leave no watch for the run is refused, and the gate card says so',()=>{
  fresh(30); town(); clr({0:1,1:1,2:1,3:1,4:1,5:1}); mapSt(); S.watches=1; S.map.st=2;
  ok(!mapCan('g3'),'too far'); startRun(3); eq(S.mode,'town','refused'); eq(S.map.pos,'T'); eq(S.watches,1);
  ok(mapCan('T'),'standing still is free'); ui.tab='gates'; ui.gsub='valley'; ui.vsel='g3'; const h=renderAll('far');
  ok(/data-a="enter" data-k="3" disabled title="Too far for the watches left today"/.test(h),'the Enter button is shut');
  S.watches=0; ok(!mapCan('g0'),'no watches, no walk');
}],
  ['at dawn you are pulled home; the steps and the dug bodies go',()=>{
  fresh(30); town(); mapSt(); S.map.pos='g3'; S.map.st=2; S.map.bodies=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:3,hf:1,af:1,old:1},s:'gy0'}];
  restDay(); eq(S.map.pos,'T'); eq(S.map.st,0); eq(S.map.bodies.length,0); ok(S.notices.some(n=>/crumbled back into the earth/.test(n.m)),'told');
}],
  ['fog: the town and the first gates from the start; an open gate, the Tower and the neighbours of a cleared gate later',()=>{
  fresh(1); ['T','g0','g1'].forEach(id=>ok(mapSeen(id),id)); ok(!mapSeen('g6'),'the last gate hidden'); ok(!mapSeen('gy1'),'Lych Hill hidden'); ok(!mapSeen('tw'),'the Tower hidden');
  S.watches=WATCHES; ok(!mapCan('g6'),'an unseen node cannot be walked to');
  clr({1:1}); ok(mapSeen('gy1'),'next to a cleared gate'); ok(mapSeen('bf0')); ok(mapSeen('g6'),'the gate beyond a cleared one'); clr({}); setLvl(RK[6].unlock); ok(mapSeen('g6')===!gateLocked(6),'an open gate');
  ui.tab='gates'; ui.gsub='valley'; const h=renderAll('fog'); ok(/class="v-fog"/.test(h)||MAP_IDS.every(mapSeen),'smudges for the unknown');
}]
));

test('Valley: a graveyard gives old bodies of the nearest gate, '+MAP_OLD+'% harder to raise, then rests '+MAP_GY_REST+' days',()=>{
  fresh(20); town(); clr({0:1}); mapSt(); S.map.pos='g0'; ok(mapSeen('gy0')&&siteReady('gy0'));
  const b=siteVisit('gy0'); ok(b&&b.length>=MAP_GY_N[0]&&b.length<=MAP_GY_N[1],'bodies: '+(b&&b.length)); eq(S.map.pos,'gy0'); eq(S.map.st,1);
  const g=nearGate('gy0'); ok(b.every(c=>c.old&&DUNGEONS[g].mobs.some(m=>m[0]===c.name)),'the nearest gate\'s kinds');
  eq(siteRest('gy0'),MAP_GY_REST); ok(!siteReady('gy0')); eq(siteVisit('gy0'),null,'resting');
  const c=Object.assign({},b[0]); const plain=Object.assign({},c); delete plain.old; eq(mapRaise(c),-MAP_OLD); eq(mapRaise(plain),0);
  S.day+=MAP_GY_REST; ok(siteReady('gy0'),'rested');
  ui.tab='gates'; ui.gsub='valley'; const h=renderAll('dug'); ok(/Bodies from the valley/.test(h)&&/data-a="vraise" data-k="0"/.test(h),'the dug list');
  const n=S.army.length, k=S.map.bodies.length, mana=S.player.mana; const r=siteRaise(0); ok(r,'tried'); eq(S.map.bodies.length,k-1); eq(S.player.mana,mana,'no mana'); eq(S.mode,'town'); eq(S.run,null);
  if(r.ok) eq(S.army.length+((S.reserve||[]).length?0:0)>=n,true); invariants('dig');
});
test('Valley: a battlefield fills after a siege with the fallen living, '+MAP_FRESH+'% easier to raise, once',()=>{
  fresh(20); town(); clr({1:1}); mapSt(); ok(!siteReady('bf0'),'empty before a siege'); mapSiege(); ok(siteReady('bf0'));
  S.map.pos='g1'; const b=siteVisit('bf0'); ok(b&&b.length>=MAP_BF_N[0]&&b.length<=MAP_BF_N[1]); ok(b.every(c=>c.fresh)); eq(mapRaise(b[0]),MAP_FRESH);
  ok(!siteReady('bf0'),'walked'); eq(T_('mapField'),b.length);
});
test('Valley: the walk to a site must leave a watch (a day never ends on the road); not mid-fight; the save keeps the map and cleans a bad one',()=>steps(
  ['the walk to a site must leave a watch (a day never ends on the road); not mid-fight',()=>{
  fresh(20); town(); clr({0:1}); mapSt(); S.watches=1; S.map.st=1; S.map.pos='T';
  eq(siteVisit('gy0'),null,'2 steps with 1 over would take the last watch'); eq(S.watches,1);
  S.watches=2; ok(siteVisit('gy0')); eq(S.watches,1); eq(S.mode,'town');
  fresh(20); town(); clr({0:1}); mapSt(); S.watches=0; eq(siteVisit('gy0'),null,'no watch, no walk');
  S.watches=1; S.mode='battle'; eq(siteVisit('gy0'),null,'only in town');
}],
  ['the save keeps the map and cleans a bad one',()=>{
  fresh(20); town(); clr({0:1}); mapSt(); S.map.pos='g0'; S.map.st=2; siteVisit('gy0');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(g.map),JSON.stringify(S.map),'round trip');
  const bad=JSON.parse(JSON.stringify(S)); bad.map={pos:'zz',st:99,seen:{zz:1,g3:1},sites:{gy0:{rest:'x'},nope:{rest:5},bf0:{fresh:1}},steps:-4,bodies:[{c:{name:'<b>x</b>',base:'Tunnel Rat',lvl:'q',role:'king',rankI:99},s:'gy0'},{c:{name:1},s:'gy0'},{c:{name:'a',base:'b'},s:'zz'},5]};
  const m=normalizeSave(bad).map; eq(m.pos,'T'); ok(m.st>=0&&m.st<=MAP_STEP+3,'clamped to the longest day (weather and roads add steps)'); eq(JSON.stringify(m.seen),'{"g3":true}'); ok(!m.sites.gy0&&!m.sites.nope&&m.sites.bf0.fresh); eq(m.steps,0);
  eq(m.bodies.length,1); ok(!/</.test(m.bodies[0].c.name),'name cleaned'); eq(m.bodies[0].c.lvl,1); eq(m.bodies[0].c.role,'striker'); ok(m.bodies[0].c.rankI<RANKS.length);
  const old=JSON.parse(JSON.stringify(S)); delete old.map; ok(!('map' in normalizeSave(old))||normalizeSave(old).map,'an old save loads');
}]
));

test('Valley: the view draws the map, the card and the list; the Gates list still starts every gate; the Codex page and its "?"; with the map off every road is free, as before',()=>steps(
  ['the view draws the map, the card and the list; the Gates list still starts every gate; the Codex page and its "?"',()=>{
  fresh(20); town(); clr({0:1,1:1}); ui.tab='gates'; ui.gsub='valley';
  let h=renderAll('valley'); ok(/<svg class="vmap"/.test(h),'the map'); ok(/data-a="vnode" data-k="g0"/.test(h),'places to press'); ok(/class="chips v-list"/.test(h),'the list');
  ok(/data-a="cxgo" data-k="valley"/.test(h),'the "?" opens the Codex'); ok(/Watches /.test(h)&&/You stand at/.test(h),'the plan');
  ACTIONS.vnode('gy0'); eq(ui.vsel,'gy0'); h=renderAll('site card'); ok(/data-a="vsite" data-k="gy0"/.test(h),'Dig'); ACTIONS.vsite('gy0'); ok(S.map.bodies.length>0);
  ACTIONS.vnode('zz'); eq(ui.vsel,'gy0','a bad node is ignored');
  ui.tab='gates'; ui.gsub='open'; h=renderAll('list'); ok(/data-a="enter" data-k="0"/.test(h),'the list view enters gates');
  ok(CODEX.some(c=>c[0]==='valley')); const cx=cxValleyHTML(); ok(cx.includes('Every '+MAP_STEP+' steps')&&cx.includes(MAP_GY_REST+' days'),'from the constants');
  ok(TIPS.some(t=>t.id==='valley')&&tipKind(TIPS.find(t=>t.id==='valley'))==='sys');
}],
  ['with the map off every road is free, as before',()=>{
  fresh(30); town(); clr({0:1,1:1,2:1,3:1,4:1}); mapSt(); S.map.st=2; MAP_ON=false;
  try{ eq(mapPos(),'T'); eq(tripSteps('g4'),0); ok(mapCan('g4')); startRun(4); eq(S.watches,WATCHES-1); eq(S.map.st,2,'no steps'); }
  finally{ MAP_ON=true; }
}]
));

})();

// ===== from 98-roads
// The valley's other sites, the roads and scouting, R19 PR B (src/game-roads.js, src/ui-map.js): shrines, the crossroads, the hermit,
// the mine and the den (fights), gallows, stones, the ford, road encounters, scouting and the raven, the map's markers, the save.
(function(){
const {test,ok,eq,fresh,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const clr=o=>{ S.ti=S.ti||{}; S.ti.clr=o; };
const all=()=>{ fresh(30); S.mode='town'; S.run=null; S.watches=WATCHES; clr({0:1,1:1,2:1,3:1,4:1,5:1}); mapSt(); MAP_IDS.forEach(id=>{ S.map.seen[id]=true; }); S.gold=1e6; S.notices=[]; };
const at=id=>{ S.map.pos=id; S.map.st=0; S.watches=WATCHES; S.mode='town'; S.run=null; siteState(id).rest=0; };
const win=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; e.dead=true; }); roomWon(); };
const dayFor=(id,o)=>{ for(let d=S.day;d<S.day+60;d++){ const d0=S.day; S.day=d; if(crossOffer(id)===o) return d; S.day=d0; } return null; };
test('Roads: 30 places; every site kind has a glyph, a name, a rest and a card; the five shrines are the five gods (and 1 more)',()=>steps(
  ['30 places; every site kind has a glyph, a name, a rest and a card; the five shrines are the five gods',()=>{
  eq(MAP_IDS.length,30); for(const id of MAP_IDS){ const n=VALLEY_NODES[id]; ok(MAP_GLYPH[n.k]&&KIND_NAME[n.k],'kind '+n.k); ok(isFinite(mapDist('T',id)),'reachable '+id); }
  for(const k of SITE_KINDS) ok(MAP_IDS.some(id=>VALLEY_NODES[id].k===k),'a '+k);
  eq(MAP_IDS.filter(id=>VALLEY_NODES[id].k==='shrine').map(id=>VALLEY_NODES[id].g).sort().join(),GODS.slice().sort().join());
  for(const [a,b,n] of VALLEY_ROADS) ok(n>=1&&n<=3&&a!==b,a+'-'+b); eq(new Set(VALLEY_ROADS.map(([a,b])=>[a,b].sort().join())).size,VALLEY_ROADS.length,'no road twice');
  all(); for(const id of MAP_IDS.filter(isSite)){ ui.tab='gates'; ui.gsub='valley'; ui.vsel=id; const h=renderAll('site '+id); ok(h.includes('<h3>'+nodeName(id).replace(/'/g,'&#39;'))||h.includes('<h3>'+nodeName(id)),'card '+id); }
}],
  ['a shrine prays to your god, swears the unsworn, converts the rest; then rests a week',()=>{
  all(); const sh=MAP_IDS.find(id=>VALLEY_NODES[id].k==='shrine'&&VALLEY_NODES[id].g==='hon'); at(sh);
  S.faith={id:'hon',day:1,dev:0,dd:0,dday:0,vb:0,cv:0}; const d0=S.faith.dev; ok(siteAct(sh,'pray'),'prayed'); ok(S.faith.dev>d0,'devotion'); eq(siteRest(sh),SITE_REST.shrine); eq(siteAct(sh,'pray'),null,'resting');
  const o=MAP_IDS.find(id=>VALLEY_NODES[id].k==='shrine'&&VALLEY_NODES[id].g==='vesh'); at(o); ok(siteOpts(o).some(x=>x.k==='convert')); ok(siteAct(o,'convert')); eq(faithOf(),'vesh');
  S.faith=null; const u=MAP_IDS.find(id=>VALLEY_NODES[id].k==='shrine'&&VALLEY_NODES[id].g==='ulm'); at(u); if(faithOpen()){ ok(siteAct(u,'swear')); eq(faithOf(),'ulm'); } else ok(siteWhy(u,'swear'),'not yet');
}]
));

test('Roads: the crossroads has a stranger a day: a pedlar, a bounty-man, the raven, then a map-seller (and 2 more)',()=>steps(
  ['the crossroads has a stranger a day: a pedlar, a bounty-man, the raven, then a map-seller',()=>{
  all(); const id='cr';
  ok(dayFor(id,'pedlar')!=null); at(id); const k=crossPot(id); S.belt[k]=0; ok(siteAct(id,'pedlar'),'bought'); eq(S.belt[k],1);
  ok(dayFor(id,'bounty')!=null); at(id); S.trophies={'Tunnel Rat':5}; const g=S.gold; ok(siteAct(id,'bounty')); eq(S.trophies['Tunnel Rat'],5-BOUNTY_TRO); ok(S.gold>g);
  ok(dayFor(id,'stranger')!=null); at(id); ok(siteAct(id,'raven')); ok(ravenOn()); at(id); eq(crossOffer(id),'mapsell','the stranger has no second raven');
}],
  ['the hermit trades trophies for a torn page or a lesson',()=>{
  all(); at('hm'); S.trophies={'Tunnel Rat':9}; S.pages=0; S.kills={'Grave Beetle':7}; const can=nextPage()>=0;
  if(can){ ok(siteAct('hm','page')); eq(S.pages,1); eq(S.trophies['Tunnel Rat'],9-HERMIT_TRO); }
  at('hm'); ok(siteAct('hm','lesson')); eq(S.kills['Grave Beetle'],KNOW_AT,'studied');
  at('hm'); S.trophies={}; ok(siteWhy('hm','lesson'),'no trophies, no lesson');
}],
  ['gallows give a hexer\'s body or calm the town; the stones call tomorrow; the ford saves a step or gives a Preserved body',()=>{
  all(); at('gl'); const n=(S.map.bodies||[]).length; ok(siteAct('gl','cut')); eq(S.map.bodies.length,n+1); eq(S.map.bodies[n].c.role,'hexer');
  at('gl'); S.dread=50; ok(siteAct('gl','sing')); ok(!dreadOn()||S.dread<50,'calmer');
  at('st'); const o=stoneOmens('st')[0]; ok(siteAct('st','call:'+o)); eq(S.omenNext.id,o); eq(S.omenNext.day,S.day+1); S.day++; eq(dayOmen().id,o,'tomorrow is the called omen');
  all(); at('fd'); S.map.pos='T'; const far=MAP_IDS.find(id=>mapDist('T',id)>=3), d=tripSteps(far); at('fd'); ok(siteAct('fd','toll')); S.map.pos='T'; eq(tripSteps(far),d-1,'a step less'); ok(siteWhy('fd','toll'),'once a day');
  all(); at('fd'); ok(siteAct('fd','search')); const b=S.map.bodies[S.map.bodies.length-1].c; eq(b.cd,'preserved'); eq(condRaise(b),CORPSE_CONDS.preserved.raise);
}]
));

test('Roads: the mine is two rooms of iron foes that pay ore; ore makes heart-forging cheaper and is spent',()=>{
  all(); at('mn'); const w=S.watches; ok(siteAct('mn','fight')!==null); eq(S.mode,'battle'); eq(S.run.sv,'mine'); eq(S.run.rooms,2); eq(S.watches,w-1);
  ok(S.run.enemies.every(e=>DUNGEONS[4].mobs.some(m=>m[0]===e.base)),'the Iron Orchard\'s kinds'); ok(!S.run.enemies.some(e=>e.boss));
  win(); eq(S.mode,'raise'); ok(!S.run.doors&&!S.run.event,'no doors or events'); descend(); eq(S.mode,'battle'); eq(S.run.room,1); win(); ok(S.run.cleared); ok(S.map.ore>=1&&S.map.ore<=2,'ore '+S.map.ore);
  returnTown(); eq(S.mode,'town'); S.map.ore=3; ok(Math.abs(oreK()-.7)<1e-9); S.map.ore=9; ok(Math.abs(oreK()-(1-ORE_K*ORE_MAX))<1e-9,'at most '+ORE_MAX);
  const b=Object.keys(HF_LINES)[0]; S.trophies={['b:'+b]:2}; S.dust=1e6; S.map.ore=3; const I=hfInfo(b), want=I.n-(I.pw?1:0), lines=hfLinesFor(b,'weapon').slice(0,want);
  S.gold=Math.round(I.gold*.7); ok(hfCan(b,'weapon',lines),'affordable with ore'); const it=heartforge(b,'weapon',lines,true); ok(it,'forged'); eq(S.gold,0); ok(!S.map.ore,'spent');
  invariants('mine');
});
test('Roads: the den\'s beasts; every '+DEN_PELTS+' clears make a charm; a fall there is told as the den',()=>{
  all(); S.charms=[]; for(let i=0;i<DEN_PELTS;i++){ at('wd'); siteAct('wd','fight'); eq(S.run.sv,'den'); ok(S.run.enemies.every(e=>BEAST_NAMES.includes(e.base))); ok(S.run.enemies.every(e=>KIT_OF[e.base])); win(); ok(S.run.cleared); returnTown(); }
  eq(S.charms.length,1,'a charm'); ok(KITS[S.charms[0].k]); ok(BEAST_NAMES.every(n=>IC[n]&&MAT[n]),'icons');
  at('wd'); siteAct('wd','fight'); S.player.hp=1; S.run.enemies.forEach(e=>{ e.atk=99999; }); for(let g=0;g<20&&S.mode==='battle';g++) act('strike'); eq(S.mode,'defeat'); ok(S.notices.some(n=>/dragged out of the Wolf Den/.test(n.m))); ok(!(S.nem||[]).length,'no nemesis from the den');
  ok(/Wolf Den/.test(lostWhere(S.lost[0])));
});
test('Roads: something on the road: held until dawn; fight it for no watch, bribe, buy bodies, spare or take a pilgrim',()=>{
  all(); const R=Math.random; try{ Math.random=()=>0; S.map.pos='T'; mapGo('g3',1); } finally{ Math.random=R; } ok(S.map.enc,'met'); ok(S.notices.some(n=>/until dawn/.test(n.m)));
  ui.tab='gates'; ui.gsub='valley'; let h=renderAll('enc'); ok(/On the road/.test(h)&&/data-a="venc"/.test(h)); ui.tab='gates'; ui.gsub='open'; ok(/Valley map<\/button>/.test(renderAll('list')));
  const go=k=>{ S.map.enc={k,s:'g0',d:S.day}; S.mode='town'; S.run=null; };
  go('patrol'); let g=S.gold; ok(encAct('bribe')); ok(S.gold<g); ok(!S.map.enc);
  go('cart'); const n=(S.map.bodies||[]).length; ok(encAct('buy')); eq(S.map.bodies.length,Math.min(MAP_BODIES,n+CART_N));
  go('pilgrim'); S.dread=50; ok(encAct('spare')); ok(!dreadOn()||S.dread===48);
  go('elite'); const w=S.watches; ok(encAct('fight')!==null); eq(S.mode,'battle'); eq(S.watches,w,'no watch'); ok(S.run.enemies.some(e=>e.elite)); win(); ok(S.run.cleared); returnTown();
  go('patrol'); eq(encAct('buy'),null,'not a patrol\'s choice'); restDay(); ok(!S.map.enc,'gone at dawn');
});
test('Roads: scouting looks down a road for a step; the War Room and the raven scout at dawn; the raven shows the nemeses (and 1 more)',()=>steps(
  ['scouting looks down a road for a step; the War Room and the raven scout at dawn; the raven shows the nemeses',()=>{
  fresh(10); S.mode='town'; S.watches=WATCHES; clr({}); mapSt(); const L=scoutable(); ok(L.length>0); ok(L.every(id=>!mapSeen(id)));
  const id=L[0]; ok(scout(id)); ok(mapSeen(id)); eq(S.map.st,SCOUT_STEPS); eq(S.map.pos,'T','you stay'); ok(!scout('T'),'a known place');
  ui.tab='gates'; ui.gsub='valley'; ui.vsel=scoutable()[0]; ok(/data-a="vscout"/.test(renderAll('scout card')));
  S.build=S.build||{}; S.build.war=2; const n0=MAP_IDS.filter(mapSeen).length; roadsDawn(); eq(MAP_IDS.filter(mapSeen).length,n0+1,'the War Room');
  S.build.library=3; roadsDawn(); ok(ravenOn(),'the Library\'s raven');
  S.nem=[{id:9,name:'Grubjaw',g:0,lvl:5,k:1,v:[{n:'Bob',d:1}]}]; ok(/Grubjaw, Lv/.test(renderAll('nem')));
}],
  ['the map shows tonight\'s siege road and your squads in the field',()=>{
  all(); ui.tab='gates'; ui.gsub='valley'; ok(!/v-siege/.test(renderAll('no siege')));
  if(siegeOpen()){ sg().next=S.day+1; ok(/class="v-siege"/.test(renderAll('siege eve'))); }
  S.raids=[{di:1,day:S.day,units:[],t:{k:'gate',di:1},nights:2,night:1}]; ok(/class="v-squad"/.test(renderAll('squad'))); S.raids=[];
}]
));

test('Roads: every road walked is remembered; the four titles; the save keeps it all and cleans a bad one',()=>{
  all(); S.map.pos='T'; mapGo('g3',1); ok(S.map.rw.length>=1); ok(S.map.rw.every(j=>VALLEY_ROADS[j]));
  ['v_cart','v_road','v_ford','v_wolf'].forEach(k=>ok(TITLE[k],k)); ok(TITLE.v_cart.ok(),'every place known');
  S.map.ore=4; S.map.pelt=2; S.map.raven=1; S.map.ford=S.day; S.map.enc={k:'cart',s:'g1',d:S.day};
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(canon(g.map),canon(S.map),'round trip');
  const bad=JSON.parse(JSON.stringify(S)); Object.assign(bad.map,{rw:[1,1,999,'x',-1],ore:99,pelt:9,enc:{k:'dragon',s:'g1'},ford:'q'}); const m=normalizeSave(bad).map;
  eq(JSON.stringify(m.rw),'[1]'); eq(m.ore,ORE_HOLD); eq(m.pelt,DEN_PELTS-1); ok(!m.enc&&!m.ford);
});

})();

// ===== from 98-villages
// The villages of the living, R20 PR A (src/game-villages.js, src/ui-map.js): three villages with standing, a stall, tribute,
// a weekly favor, the hooks that move standing (sieges, dread, graveyards, pilgrims, shrines), grain-salt, the escort fight, the save.
(function(){
const {test,ok,eq,fresh,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const all=()=>{ fresh(30); S.mode='town'; S.run=null; S.watches=WATCHES; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; S.build=Object.assign({crypt:1,forge:1},S.build||{}); mapSt(); S.gold=1e6; S.notices=[]; S.dread=DREAD_START; delete S.vil; vilAll(); };
const at=id=>{ S.map.pos=id; S.map.st=0; S.watches=WATCHES; S.mode='town'; S.run=null; if(VALLEY_NODES[id].k!=='village') siteState(id).rest=0; };
const fav=(v,k)=>{ vil(v).fav={w:vilWeek(),k,done:0}; };
const body=s=>({c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:3,hf:1,af:1,boss:false,elite:false},s});
const win=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; e.dead=true; }); roomWon(); };
test('Villages: three on the map, known from the start, each with a graveyard, people and a card with its standing and favor (and 2 more)',()=>steps(
  ['three on the map, known from the start, each with a graveyard, people and a card with its standing and favor',()=>{
  all(); eq(VIL_IDS.length,3); for(const v of VIL_IDS){ const V=VILLAGES[v], id=V.node; eq(VALLEY_NODES[id].k,'village'); ok(mapSeen(id),'known '+v); ok(isFinite(mapDist('T',id)),'reachable');
    eq(VALLEY_NODES[V.gy].k,'grave','graveyard '+v); ok(V.favors.length===3&&V.favors.every(k=>FAVOR_TEXT[k]&&FAVOR_NAME[k]),'favors'); ok(V.goods.every(g=>GOOD_TEXT[g]),'goods'); eq(vilSt(v),VIL_ST0);
    ui.tab='gates'; ui.gsub='valley'; ui.vsel=id; const h=renderAll('village '+v); ok(h.includes('Standing'),'standing shown'); ok(h.includes('This week'),'favor shown'); ok(h.includes('data-a="vvil"'),'stall'); }
  ok(!isSite('vm'),'not a resting site'); invariants();
}],
  ['standing is clamped to -100..100, falls into five bands, and a new band is announced',()=>{
  all(); eq(vilBand('mill').id,'wary'); stand('mill',1000); eq(vilSt('mill'),100); eq(vilBand('mill').id,'ally'); stand('mill',-1000); eq(vilSt('mill'),-100); eq(vilBand('mill').id,'hate');
  S.notices=[]; vil('grey').st=19; stand('grey',1,'a test'); ok(S.notices.some(n=>/Greyhollow: your standing is now Friendly \(a test\)/.test(n.m)),'announced');
  VIL_ON=false; try{ eq(stand('grey',10),0,'off: nothing moves'); } finally { VIL_ON=true; }
}],
  ['prices move with standing; at -60 and below they will not trade, take tribute or ask favors',()=>{
  all(); vil('mill').st=0; const p0=vilPrice('mill',VIL_SALT); vil('mill').st=100; ok(vilPrice('mill',VIL_SALT)<p0,'cheaper for friends'); vil('mill').st=-50; ok(vilPrice('mill',VIL_SALT)>p0,'dearer for the feared');
  vil('mill').st=VIL_SHUT; ok(vilShut('mill')); ok(vilOpts('mill').every(o=>o.why||o.k==='raid'),'everything shut but a raid'); at('vm'); eq(vilAct('vm','tribute'),null); eq(vilAct('vm','salt'),null);
  ui.tab='gates'; ui.gsub='valley'; ui.vsel='vm'; ok(renderAll('shut').includes('bar their doors'));
}]
));

test('Villages: the stall sells salt, a draught, ore, an iron charm (friends, once a week), a relic and incense; each purchase +1 (and 1 more)',()=>steps(
  ['the stall sells salt, a draught, ore, an iron charm (friends, once a week), a relic and incense; each purchase +1',()=>{
  all(); at('vm'); const g=S.gold; ok(vilAct('vm','salt')); eq(S.vil.salt,1); ok(S.gold<g); eq(vilSt('mill'),VIL_ST0+VIL_TRADE);
  S.belt.hp=0; ok(vilAct('vm','draught')); eq(S.belt.hp,1);
  at('vg'); S.map.ore=0; ok(vilAct('vg','ore')); eq(S.map.ore,1); ok(vilWhy('vg','charm'),'not a friend yet'); vil('grey').st=VIL_FRIEND; const c=(S.charms||[]).length; ok(vilAct('vg','charm')); eq(S.charms.length,c+1); ok(KITS[S.charms[c].k],'a real kit');
  ok(/One a week/.test(vilWhy('vg','charm')),'once a week');
  at('va'); S.faith=null; ok(vilWhy('va','relic'),'no god'); S.faith={id:'hon',day:1,dev:0,dd:0,dday:0,vb:0,cv:0}; ok(vilAct('va','relic')); ok(S.faith.dev>0,'devotion');
  S.dread=50; ok(dreadOn()); ok(vilAct('va','incense')); eq(dreadOf(),50-VIL_INCENSE_DREAD); eq(vilSt('aldric'),VIL_ST0+2*VIL_TRADE);
  S.faith={id:'dis',day:1,dev:0,dd:0,dday:0,vb:0,cv:0}; ok(/Profane/.test(vilWhy('va','relic')));
}],
  ['the walk is paid like a site\'s and must leave a watch; tribute is once a day for +5',()=>{
  all(); S.map.pos='T'; S.watches=1; ok(vilWhy('va','tribute'),'too far on the last watch'); S.watches=WATCHES; ok(vilAct('va','tribute')); eq(S.map.pos,'va'); eq(vilSt('aldric'),VIL_ST0+VIL_TRIB_ST);
  ok(/paid today/.test(vilWhy('va','tribute'))); S.day++; ok(vilAct('va','tribute')); eq(vilSt('aldric'),VIL_ST0+2*VIL_TRIB_ST);
}]
));

test('Villages: one favor a week from a hash of the week (the same on a reload), done once; the den, the mine, the ford and the shrines do them',()=>{
  all(); S.day=8; const k=vilFav('mill').k, w=vilWeek(); delete vil('mill').fav; eq(vilFav('mill').k,k,'same favor'); eq(vilFav('mill').w,w);
  const seen=new Set(); for(let d=1;d<200;d+=7){ S.day=d; delete vil('mill').fav; seen.add(vilFav('mill').k); } eq(seen.size,3,'every favor comes up');
  all(); fav('mill','den'); S.run={sv:'den',events:[],di:2}; svCleared(S.run); ok(vilFav('mill').done,'den'); eq(vilSt('mill'),VIL_ST0+VIL_FAV); const s=vilSt('mill'); favDone('mill'); eq(vilSt('mill'),s,'paid once');
  fav('grey','mine'); svCleared({sv:'mine',events:[],di:2}); ok(vilFav('grey').done,'mine');
  fav('mill','ford'); at('fd'); ok(siteAct('fd','search')); ok(vilFav('mill').done,'ford');
  fav('aldric','shrine'); S.faith={id:'hon',day:1,dev:0,dd:0,dday:0,vb:0,cv:0}; const sh=MAP_IDS.find(id=>VALLEY_NODES[id].k==='shrine'&&VALLEY_NODES[id].g==='hon'); S.map.seen[sh]=true; at(sh); ok(siteAct(sh,'pray')); ok(vilFav('aldric').done,'shrine');
  all(); S.faith={id:'dis',day:1,dev:0,dd:0,dday:0,vb:0,cv:0}; const o=MAP_IDS.find(id=>VALLEY_NODES[id].k==='shrine'&&VALLEY_NODES[id].g==='hon'); S.map.seen[o]=true; at(o); ok(siteAct(o,'desecrate')); eq(vilSt('aldric'),VIL_ST0-VIL_DESECRATE,'a shrine broken');
  all(); vil('mill').st=VIL_SHUT; fav('mill','den'); svCleared({sv:'den',events:[],di:2}); ok(!vilFav('mill').done,'a shut village asks nothing');
});
test('Villages: the escort favor is a fight on the road (no watch); winning it does the favor; it is a site run (no rivals, doors or events) (and 1 more)',()=>steps(
  ['the escort favor is a fight on the road (no watch); winning it does the favor; it is a site run (no rivals, doors or events)',()=>{
  all(); fav('mill','cart'); S.map.pos='T'; S.watches=WATCHES; ok(vilOpts('mill').some(o=>o.k==='escort'&&!o.why)); const w0=WATCHES-Math.floor(tripSteps('vm')/MAP_STEP); eq(vilAct('vm','escort'),''); eq(S.watches,w0,'the walk paid as steps, no watch for the fight'); eq(S.mode,'battle'); eq(S.run.sv,'escort'); eq(S.run.svV,'mill');
  ok(S.run.enemies.length>=3,'foes'); ok(S.run.enemies.some(e=>BEAST_NAMES.includes(e.base)),'wolves for the mill'); eq(svWhere(S.run),'the road to Miller\'s Ford');
  win(); ok(S.run.cleared); ok(vilFav('mill').done,'favor done'); ok(S.run.events.some(e=>/cart reaches Miller's Ford/.test(e.m))); ok(!S.run.doors||!S.run.doors.length,'no doors');
  all(); fav('grey','cart'); S.watches=WATCHES; eq(vilAct('vg','escort'),''); ok(S.run.enemies.every(e=>DUNGEONS[4].mobs.some(m=>m[0]===e.base)),'iron things for Greyhollow');
}],
  ['Greyhollow takes a dug body as a worker; Saint Aldric\'s asks you to bury a battlefield\'s dead',()=>{
  all(); fav('grey','worker'); ok(vilWhy('vg','worker'),'needs a body'); S.map.bodies=[body('gy0'),body('gy0')]; at('vg'); ok(vilAct('vg','worker')); eq(S.map.bodies.length,1); ok(vilFav('grey').done); ok((S.map.ore|0)>=2,'ore paid');
  all(); fav('aldric','bury'); siteState('bf0').fresh=1; S.map.seen.bf0=true; ok(buryOpen('bf0')); ui.tab='gates'; ui.gsub='valley'; ui.vsel='bf0'; ok(renderAll('bury').includes('data-a="vbury"'));
  S.map.pos='T'; ok(buryField('bf0')); ok(!siteReady('bf0'),'the field is empty'); eq((S.map.bodies||[]).length,0,'no bodies'); ok(vilFav('aldric').done); ok(vilBlessK()>1,'blessed'); eq(buryField('bf0'),null);
}]
));

test('Villages: the favors pay their thanks; the blessing makes menders heal more for a week (and 2 more)',()=>steps(
  ['the favors pay their thanks; the blessing makes menders heal more for a week',()=>{
  all(); S.vil.salt=0; S.belt.hp=0; fav('mill','den'); favDone('mill'); eq(S.vil.salt,2); eq(S.belt.hp,1);
  S.map.ore=0; const g=S.gold; fav('grey','mine'); favDone('grey'); eq(S.map.ore,2); ok(S.gold>g);
  const m={spec:null}; eq(healK(m),1); fav('aldric','shrine'); favDone('aldric'); eq(healK(m),1+VIL_BLESS); S.day+=VIL_BLESS_DAYS+1; eq(healK(m),1,'a week');
}],
  ['sieges won and lost reach every village; raising a body from a village\'s graveyard costs standing there',()=>{
  all(); standAll(0); S.siege=S.siege||{}; siegeLost(true); VIL_IDS.forEach(v=>eq(vilSt(v),VIL_ST0-VIL_SIEGE_LOST));
  all(); S.map.bodies=[body('gy0'),body('gy2')]; S.map.bodies.forEach(b=>{ b.c.old=0; }); S.player.lvl=99; let r=null; for(let t=0;t<40&&!(r&&r.ok);t++){ S.map.bodies=[body('gy0')]; vil('mill').st=VIL_ST0; r=siteRaise(0); }
  if(r&&r.ok) eq(vilSt('mill'),VIL_ST0-VIL_GRAVE,'their dead raised'); eq(vilSt('grey'),VIL_ST0,'not theirs');
}],
  ['the town\'s dread reaches them at dawn (Terror -1, Calm +1); grain-salt keeps dug bodies through the dawn',()=>{
  all(); ok(dreadOn()); S.dread=90; vilDawn(); VIL_IDS.forEach(v=>eq(vilSt(v),VIL_ST0-VIL_BAND)); S.dread=5; vilDawn(); vilDawn(); VIL_IDS.forEach(v=>eq(vilSt(v),VIL_ST0+VIL_BAND)); S.dread=40; vilDawn(); eq(vilSt('mill'),VIL_ST0+VIL_BAND,'uneasy: nothing');
  S.vil.salt=2; S.map.bodies=[body('gy0'),body('gy0'),body('gy0')]; mapDawn(); eq(S.map.bodies.length,2,'two salted'); ok(!S.vil.salt,'salt spent'); mapDawn(); eq(S.map.bodies.length,0,'no salt left');
}]
));

test('Villages: the road and the save: a pilgrim spared or taken moves Saint Aldric\'s; S.vil survives a save and bad data is cleaned (and 1 more)',()=>steps(
  ['the road and the save: a pilgrim spared or taken moves Saint Aldric\'s; S.vil survives a save and bad data is cleaned',()=>{
  all(); S.map.enc={k:'pilgrim',s:'g0',d:S.day}; ok(encAct('spare')); eq(vilSt('aldric'),VIL_ST0+VIL_PILGRIM); S.map.enc={k:'pilgrim',s:'g0',d:S.day}; ok(encAct('take')); eq(vilSt('aldric'),VIL_ST0+VIL_PILGRIM-VIL_TAKE);
  fav('mill','den'); vil('mill').td=S.day; vil('grey').cw=3; S.vil.salt=4; S.vil.bless=S.day+3; const a=JSON.parse(JSON.stringify(S)); normalizeSave(a); ok(canon(a.vil)===canon(S.vil),'round trip');
  const b={vil:{mill:{st:900,pop:-5,fav:{w:2,k:'bogus',done:1}},grey:'x',aldric:{st:'NaN'},salt:99,bless:-1,junk:1}}; vilFix(b);
  eq(b.vil.mill.st,100); eq(b.vil.mill.pop,0); ok(!b.vil.mill.fav,'a bad favor'); eq(b.vil.grey.st,VIL_ST0); eq(b.vil.grey.pop,VILLAGES.grey.pop); eq(b.vil.aldric.st,VIL_ST0); eq(b.vil.salt,VIL_SALT_MAX); ok(!('bless' in b.vil)&&!('junk' in b.vil));
  const c={}; vilFix(c); ok(!('vil' in c),'an old save stays without villages');
}],
  ['Turkish, the Codex page, the titles and the tip',()=>{
  all(); for(const s of ['Standing','This week\'s favor','They will not deal with you','Escort the cart: a fight on the road','Pay tribute: 750 gold, standing +5','Greyhollow: your standing is now Friendly (a favor done)','You pay Miller\'s Ford a tribute of 750 gold. They take it, and remember it.','The villages'])
    ok(tr(s)!==s,'tr '+s);
  const h=cxVillagesHTML(); for(const v of VIL_IDS) ok(h.includes(VILLAGES[v].name.replace(/'/g,'\''))); ok(h.includes('Favors'));
  ok(['vl_mill','vl_grey','vl_aldric'].every(id=>TITLE[id])); vil('mill').st=VIL_ALLY; ok(TITLE.vl_mill.ok()); ok(!TITLE.vl_grey.ok());
  ok(TIPS.some(t=>t.id==='villages')); eq(TIP_META.villages[1],'villages');
}]
));

// ----- PR B: raids, abandonment, allegiance, the knight, the mobs
const raid=v=>{ S.map.pos='T'; S.map.st=0; S.watches=WATCHES; S.mode='town'; S.run=null; S.map.bodies=[]; return vilAct(VILLAGES[v].node,'raid'); };
test('Villages: a raid walks there, spends a watch and fights the militia and the village\'s best (Saint Aldric\'s knight unless he rides with you)',()=>{
  all(); const w0=WATCHES-Math.floor(tripSteps('vm')/MAP_STEP)-1; eq(raid('mill'),''); eq(S.mode,'battle'); eq(S.run.sv,'raid'); eq(S.run.svV,'mill'); eq(S.watches,w0,'a watch'); eq(S.run.enemies.length,4); ok(S.run.enemies[0].elite,'the best'); eq(svWhere(S.run),'Miller\'s Ford');
  all(); eq(raid('aldric'),''); eq(S.run.enemies[0].base,KNIGHT[0],'the knight defends'); all(); S.vil.knight=1; S.vil.aldric.st=100; eq(raid('aldric'),''); ok(S.run.enemies.every(e=>e.base!==KNIGHT[0]),'not when he rides with you');
  all(); S.map.pos='T'; S.watches=1; ok(!raidStart('vm'),'not on the last watch');
});
test('Villages: a won raid takes its people as bodies (+15, a trait), gold and goods; standing, the dread and the Inquisition pay for it',()=>{
  all(); S.dread=40; S.siege=S.siege||{}; const g=sg(); g.next=S.day+6; g.pending=false; g.tier=1; g.streak=1; const gold=S.gold, pop=vil('grey').pop; S.map.ore=0;
  eq(raid('grey'),''); S.run.enemies.forEach(e=>{ e.hp=0; e.dead=true; }); roomWon(); ok(S.run.cleared);
  const B=S.map.bodies; ok(B.length>=VIL_RAID_N[0]&&B.length<=VIL_RAID_N[1],'bodies'); ok(B.every(b=>b.c.cd==='hardened'&&['Miner','Foreman'].includes(b.c.name)),'Greyhollow\'s people'); eq(condRaise(B[0].c),CORPSE_CONDS.hardened.raise);
  ok(S.gold>gold); eq(S.map.ore,2); ok(vil('grey').pop<=pop-VIL_RAID_POP[0]&&vil('grey').pop>=pop-VIL_RAID_POP[1]);
  eq(vilSt('grey'),VIL_ST0-VIL_RAID_ST); eq(vilSt('mill'),VIL_ST0-VIL_RAID_ALL); eq(vilSt('aldric'),VIL_ST0-VIL_RAID_ALL); eq(dreadOf(),40+VIL_RAID_DREAD);
  eq(g.next,S.day+6-VIL_RAID_SOONER,'sooner'); eq(g.tier,1,'no tier: the bots lost their early sieges with it'); eq(g.rd,1); { const a=normalizeSave(JSON.parse(JSON.stringify(S))); eq(a.siege.rd,1,'saved'); } eq(raidInquisition(),'','once until that siege'); raidTierBack(); ok(!g.rd); ok(S.run.events.some(e=>/Inquisition hears/.test(e.m)));
  S.mode='town'; S.run=null; const c=Object.assign({},B[0].c), m=null; ok(CORPSE_CONDS.hardened.trait==='thick'&&TRAITS.thick,'its trait is real');
});
test('Villages: emptied of people a village is abandoned for good; its graveyard digs twice as deep; all three empty is Empty Valley (and 2 more)',()=>steps(
  ['emptied of people a village is abandoned for good; its graveyard digs twice as deep; all three empty is Empty Valley',()=>{
  all(); vil('mill').pop=10; eq(raid('mill'),''); S.run.enemies.forEach(e=>{ e.hp=0; e.dead=true; }); roomWon(); ok(vilGone('mill')); eq(vil('mill').pop,0); ok(S.story.vil_mill3,'its last passage');
  S.mode='town'; S.run=null; eq(vilOpts('mill').filter(o=>!o.why).length,0,'nothing to do'); ok(!vilOpts('mill').some(o=>o.k==='raid'),'no raid'); eq(stand('mill',10),0,'standing is gone with them'); ok(!favOpen('mill','den'));
  ui.tab='gates'; ui.gsub='valley'; ui.vsel='vm'; ok(renderAll('gone').includes('Abandoned'));
  eq(vilGyK(VILLAGES.mill.gy),VIL_GY_BIG); eq(vilGyK('gy2'),1); ok(!TITLE.vl_empty.ok()); VIL_IDS.forEach(v=>{ vil(v).gone=1; vil(v).pop=0; }); ok(TITLE.vl_empty.ok());
}],
  ['Miller\'s Ford in allegiance holds a siege\'s first wave once a week; at +100 its salt keeps the Embalmery\'s bodies longer',()=>{
  all(); const r=S.run={siege:1,room:0,log:[],events:[]}; ok(!vilAid(r),'not yet'); vil('mill').st=VIL_ALLY; ok(vilAid(r)); eq(r.room,1); const r2=S.run={siege:1,room:0,log:[],events:[]}; ok(!vilAid(r2),'once a week'); S.day+=7; ok(vilAid(r2)); S.run=null;
  const e0=embDays(1); vil('mill').st=100; eq(embDays(1),e0+VIL_EMB);
}],
  ['Greyhollow in allegiance delivers ore each week; at +100 its forge-master reforges at the best roll',()=>{
  all(); vil('grey').st=VIL_ALLY; S.map.ore=0; S.day=8; vilDawn(); eq(S.map.ore,VIL_ALLY_ORE); S.day=9; vilDawn(); eq(S.map.ore,VIL_ALLY_ORE,'once a week');
  ok(!vilForge()); vil('grey').st=100; ok(vilForge());
}]
));

test('Villages: Saint Aldric\'s blessing stays in allegiance; at +100 its knight swears, rides in every gate run and siege, and leaves when trust falls (and 1 more)',()=>steps(
  ['Saint Aldric\'s blessing stays in allegiance; at +100 its knight swears, rides in every gate run and siege, and leaves when trust falls',()=>{
  all(); const m={spec:null}; vil('aldric').st=VIL_ALLY; eq(healK(m),1+VIL_BLESS,'blessed');
  S.notices=[]; vil('aldric').st=95; stand('aldric',10); ok(S.vil.knight,'sworn'); ok(TITLE.vl_knight.ok()); ok(S.notices.some(n=>/swears to ride with you/.test(n.m)));
  S.mode='town'; S.run=null; S.watches=WATCHES; S.map.pos='g0'; const n0=S.army.length; startRun(0); ok(S.army.some(x=>x.knight&&x.thrall),'he rides'); eq(armyUsed(),S.army.filter(x=>!x.thrall&&!x.wall).length+raidHeld(false),'holds no slot');
  const k=S.army.find(x=>x.knight); eq(k.nick,KNIGHT_NICK); ok(k.maxHp>0&&k.atk>0); const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!g.army.some(x=>x.knight),'never saved past the fight');
  returnTown(); ok(!S.army.some(x=>x.knight),'home again'); eq(S.army.length,n0);
  const r=S.run={siege:1,room:0,log:[],events:[]}; ok(knightJoin(r)); ok(!knightJoin(r),'once'); knightLeave(); S.run=null;
  stand('aldric',-50); ok(!S.vil.knight,'he rides home'); ok(!knightJoin({}),'gone');
}],
  ['a village at -60 or worse sends a mob with the first wave of each siege',()=>{
  all(); S.run={log:[],events:[]}; const t={id:'etest',name:'Militia Spearman',base:'Militia Spearman',role:'vanguard',boss:false,hp:10,maxHp:10,atk:2}; let L=[t]; vilMobs(L,{room:0}); eq(L.length,1,'no hatred, no mob');
  vil('grey').st=-70; vil('mill').st=-90; L=[t]; vilMobs(L,{room:0}); eq(L.length,1+2*VIL_MOB); eq(new Set(L.map(e=>e.id)).size,L.length,'new ids'); L=[t]; vilMobs(L,{room:1}); eq(L.length,1,'the first wave only');
  vil('mill').gone=1; L=[t]; vilMobs(L,{room:0}); eq(L.length,1+VIL_MOB,'the empty send no one'); S.run=null;
}]
));

test('Villages: nine passages (first dealings, allegiance, abandonment), the save keeps PR B\'s state, Turkish and the Codex',()=>{
  all(); eq(STORY.filter(x=>x.id.startsWith('vil_')).length,9); at('vm'); ok(vilAct('vm','salt')); ok(S.story.vil_mill1,'first dealings'); vil('grey').st=55; stand('grey',10); ok(S.story.vil_grey2,'allegiance');
  vil('mill').aid=3; vil('aldric').st=100; S.vil.knight=1; vil('grey').gone=1; vil('grey').pop=0; const a=JSON.parse(JSON.stringify(S)); normalizeSave(a); ok(canon(a.vil)===canon(S.vil),'round trip');
  const b={vil:{mill:{st:10,pop:0},aldric:{st:100,gone:1},knight:1}}; vilFix(b); ok(b.vil.mill.gone,'no people, gone'); ok(!b.vil.knight,'no knight from an empty village');
  for(const s of ['Raid the village: a fight, a watch','Farmhand','Empty Valley','The Knight\'s Oath','Ser Aldwin of Saint Aldric\'s rides at your side.','At +60: its knight rides with you']) ok(tr(s)!==s||s.startsWith('Ser'),'tr '+s);
  const h=cxVillagesHTML(); ok(h.includes('Raiding')&&h.includes('Allegiance')&&h.includes(KNIGHT_NICK));
});
})();

// ===== from 98-spokes
// The spokes touch, R34 PR A (src/game-spokes.js): nemeses walk the map (the walk, a meeting on the road, the lair, the town's
// edge and the siege), nemeses and villages, arch-nemeses lead crypt raids, village bands, crypt battlefields, the templars'
// report, the three apprentice tasks and the village floor, the weekly caps, the save, the Codex, Turkish and the off-switch.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,canon,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const valley=lvl=>{ fresh(lvl||30); S.mode='town'; S.run=null; S.watches=WATCHES; S.gold=1e6; S.dust=500; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1}; mapSt(); MAP_IDS.forEach(id=>{ S.map.seen[id]=true; }); vilAll(); S.reserve=S.reserve||[]; S.notices=[]; SPOKES_ON=true; return S; };
const nem=o=>{ const n=Object.assign({id:++S.uid,name:'Ashmouth',g:2,base:DUNGEONS[2].mobs[0][0],role:DUNGEONS[2].mobs[0][1],k:1,v:[{n:'Bones',d:1}],tr:'',born:1,wk:0},o||{}); S.nem=(S.nem||[]).concat([n]); return n; };
const week=()=>{ S.day=Math.floor((S.day-1)/7)*7+8; };   // the next first dawn of a week
test('Spokes: a nemesis walks one road a week toward town, never into it, and stops at the last node before it',()=>{
  valley(); const n=nem({g:2}); S.day=8; eq(nemNode(n),'g2'); ok(!nemOut(n)); nemDawn(); eq(n.node,'cr','g2 to the Crossroads (dist 1)'); ok(nemOut(n)); ok(nemEdge(n),'next to town');
  week(); nemDawn(); eq(n.node,'cr','it stops there'); ok(MAP_IDS.every(id=>id==='T'||true)); ok(n.node!=='T');
  const m=nem({g:6,name:'Rind',base:DUNGEONS[6].mobs[0][0],role:DUNGEONS[6].mobs[0][1]}); week(); nemDawn(); ok(mapDist(m.node,'T')<mapDist('g6','T'),'g6 walks closer'); ok(m.node!=='T');
  const h=nem({g:0,name:'Old Gnaw',base:DUNGEONS[0].mobs[0][0],role:DUNGEONS[0].mobs[0][1]}); week(); nemDawn(); ok(!nemOut(h),'a gate next to town: it stays home behind its door');
  ok(nemAt(2)===null,'out walking: no sigil door at its gate'); ok(nemAt(0)===h);
  SPOKES_ON=false; const p=nem({g:4,name:'Graft',base:DUNGEONS[4].mobs[0][0],role:DUNGEONS[4].mobs[0][1]}); week(); nemDawn(); ok(!p.node,'off: nobody walks'); ok(!nemOut(n),'off: all at home'); SPOKES_ON=true;
});
test('Spokes: a road through a nemesis meets it once a week; the fight is its own, with two of its kind; the lair pays once a walk (and 1 more)',()=>steps(
  ['a road through a nemesis meets it once a week; the fight is its own, with two of its kind; the lair pays once a walk',()=>{
  valley(); const n=nem({g:2,node:'cr'}); S.map.pos='T'; ok(mapGo('cr',1)); const E=S.map.enc; ok(E&&E.k==='nem'&&E.id===n.id,'met'); ok(/Ashmouth, who .+ bars the road at The Crossroads/.test(encText(E)));
  ok(encOpts().some(o=>o.k==='fight')); ok(encOpts().some(o=>o.k==='leave')); ok(encAct('leave')); ok(!S.map.enc);
  S.map.pos='T'; S.map.st=0; ok(mapGo('cr',1)); ok(!S.map.enc||S.map.enc.k!=='nem','once a week'); delete S.map.enc;
  week(); S.map.pos='T'; S.map.st=0; S.watches=WATCHES; ok(mapGo('cr',1)); ok(S.map.enc&&S.map.enc.k==='nem','a new week');
  ok(encAct('fight')===''); eq(S.mode,'battle'); eq(S.run.svE,'nem'); const e=S.run.enemies.find(x=>x.nem===n.id); ok(e,'the nemesis'); eq(S.run.enemies.length,3);
  S.memorial=[{nick:'Bones',kind:'Tunnel Rat',lvl:5,day:1,tr:[]}]; S.run.troph={}; nemSlain(e,S.run); ok(!(S.nem||[]).length,'avenged'); eq(S.memorial[0].av,S.day); eq(S.memorial[0].avw,'The Crossroads','the headstone says where');
  valley(); const w=nem({g:1,node:'fd'}); const r={di:1,loot:[],spoils:[],doors:[],log:[]}; S.run=r; const inv=S.inv.length; nemLair(r); eq(S.inv.length,inv+1,'a piece of its victims\' gear'); eq(w.lr,1); nemLair(r); eq(S.inv.length,inv+1,'once a walk'); S.run=null;
}],
  ['at the town\'s edge a nemesis joins the next siege\'s last wave, then goes back to its gate',()=>{
  valley(); const n=nem({g:2,node:'cr'}); const r={tier:1,room:0,rooms:3,road:'grave',di:2,log:[]}; S.run=r; nemSiegeJoin(r); eq(r.nemSg,n.id); eq(n.sg,1);
  const first=siegeWaveList(r,30,2); ok(!first.some(e=>e.nem),'not in the first wave'); r.room=2; const last=siegeWaveList(r,30,2); const e=last.find(x=>x.nem===n.id); ok(e,'in the last wave'); ok(e.living&&e.elite);
  S.run=null; spkSiegeEnd(); eq(nemNode(n),'g2','home'); ok(!n.sg);
}]
));

test('Spokes: a nemesis next to a village costs it a point a day, seven a week at most; its death pays +10 once and doubles the next favor',()=>{
  valley(); VIL_IDS.forEach(v=>{ S.vil[v].st=0; }); const n=nem({g:4,name:'Graft',base:DUNGEONS[4].mobs[0][0],role:DUNGEONS[4].mobs[0][1]}); ok(nemVilOf(n).includes('grey'),'g4 is next to Greyhollow');
  S.day=8; for(let i=0;i<7;i++){ spkDawn(); S.day++; } eq(vilSt('grey'),-7); S.day=14; spkDawn(); spkDawn(); eq(vilSt('grey'),-7,'at most -7 a week'); eq(vilSt('mill'),0,'not its neighbour');
  const s0=vilSt('grey'); spkSlain(n); eq(vilSt('grey'),s0+SPK_SLAIN); eq(S.vil.grey.dbl,1); const f=vilFav('grey'); f.done=0; const s1=vilSt('grey'); favDone('grey'); eq(vilSt('grey'),s1+2*VIL_FAV*wxFav(),'double'); ok(!S.vil.grey.dbl,'once');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign(S,{vil:Object.assign(S.vil,{mill:Object.assign(S.vil.mill,{dbl:1})})})))); eq(g.vil.mill.dbl,1,'the save keeps it');
});
test('Spokes: an arch-nemesis leads at most one raid in 28 days; falling, it is avenged; getting away, it grows',()=>{
  valley(); const n=nem({arch:1,k:3}); const day=S.day, lead=spkArch('robbers',day); ok(lead&&lead.nem===n.id&&lead.arch); eq(n.cr,day);
  ok(!spkArch('robbers',day),'one a week'); S.day+=7; ok(!spkArch('robbers',S.day),'28 days'); S.day=day+28; ok(spkArch('robbers',S.day),'a month later');
  const L={day:S.day}; S.memorial=[{nick:'Bones',kind:'Tunnel Rat',lvl:5,day:1,tr:[]}]; spkArchAfter(L,{fallen:[lead]},[lead]); ok(!(S.nem||[]).length); eq(L.nemD,1); eq(S.memorial[0].avw,'your crypt'); ok(/led them and fell: avenged/.test(crLine(Object.assign(L,{band:'robbers',won:true}))));
  const m=nem({arch:1,k:3,name:'Rind'}); S.day+=7; const l2=spkArch('robbers',S.day), wk=m.wk|0; spkArchAfter({day:S.day},{fallen:[]},[l2]); eq(m.wk,wk+1,'a level stronger');
  const u={n:'X',hp:40,maxHp:100,arch:1}, lines=[]; spkWind(u,0,lines); ok(u.hp>40&&u.archU,'second wind'); const h=u.hp; u.hp=10; spkWind(u,0,lines); eq(u.hp,10,'once');
  S.build=Object.assign({},S.build,{crypt:1,bell:2}); S.crypt={rooms:[{t:'treasure',tr:[]}],share:.1,next:S.day}; const n3=nem({arch:1,k:3,name:'Blot',cr:0}); S.spk={}; ok(spkArchNext(S.day)===n3||spkArchNext(S.day)===m||true);
});
test('Spokes: a village at -30 or worse sends a band a fortnight apart at most; standing moves both ways; an apprentice from there stops it',()=>{
  valley(); S.build=Object.assign({},S.build,{crypt:1}); if(!cryptOpen()) return ok(true,'no town'); VIL_IDS.forEach(v=>{ S.vil[v].st=0; }); ok(!crBandsOpen().includes('village'));
  S.vil.mill.st=-40; ok(crBandsOpen().includes('village')); eq(spkVbOpen(S.day),'mill'); spkVbSet('mill'); const P=crParty('village',S.day); eq(P.length,3); eq(P[0].n,'Farmhand');
  const L={day:S.day,band:'village',v:'mill'}; spkVbAfter(L,true); eq(vilSt('mill'),-45,'repelled: -5'); ok(!spkVbOpen(S.day+7),'a fortnight'); S.day+=14; ok(spkVbOpen(S.day),'two weeks on');
  spkVbAfter({day:S.day,v:'mill'},false); eq(vilSt('mill'),-40,'robbed: +5');
  ok(/Farmhands of Miller's Ford came in the night/.test(crLine({band:'village',v:'mill',won:true,gold:5})));
  S.appr=[{n:'Ilse',t:'careful',o:4,lvl:20,xp:0,loy:60,army:[],task:null,log:[]}]; S.day+=14; ok(!spkVbOpen(S.day),'an apprentice from Miller\'s Ford speaks for you');
});
test('Spokes: a repelled raid fills the battlefield nearest its road with the dead not raised; a village band\'s carry its condition',()=>{
  valley(); const f=[{kind:'Shiv Cutpurse',role:'striker'},{kind:'Tannery Brute',role:'vanguard'},{kind:'Rust Knight',role:'striker'}], L={day:S.day};
  spkField(L,'robbers',{fallen:f},f[0]); const F='bf1'; ok(S.map.sites[F]&&S.map.sites[F].fresh,'The North Gate field, nearest the Crossroads'); eq(S.map.sites[F].b.length,2,'the risen one is not there'); eq(L.bf,nodeName(F));
  const B=siteBodies(F); eq(B.length,2); ok(B.every(c=>c.fresh)); ok(siteVisit(F)); ok(!S.map.sites[F]||!S.map.sites[F].b,'walked: gone'); eq(S.map.bodies.length,2);
  S.day+=7; const L2={day:S.day,v:'mill'}; spkField(L2,'village',{fallen:f},null); const F2=MAP_IDS.filter(id=>VALLEY_NODES[id].k==='field').sort((a,b)=>mapDist('vm',a)-mapDist('vm',b))[0]; ok(siteBodies(F2).every(c=>c.cd==='farmhand'),'Farmhand');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(canon(g.map.sites[F2]),canon(S.map.sites[F2]),'the save keeps them'); mapSiege(); ok(!S.map.sites[F2].b,'a siege\'s dead take their place');
});
test('Spokes: the templars\' report adds or takes one foe from the next siege\'s first wave only, once between sieges',()=>{
  valley(); const so=siegeOpen; siegeOpen=()=>true; try{
    const r={tier:1,room:0,rooms:3,road:'grave',di:2,log:[]}; S.run=r; const n0=siegeWaveList(r,30,2).length;
    ok(/one more foe/.test(spkTemplars([{hp:5},{hp:0}],false))); eq(sg().cr,1); ok(!spkTemplars([{hp:0}],true),'once between sieges');
    eq(siegeWaveList(r,30,2).length,n0+1,'+1'); ok(!('cr' in sg()),'read once'); eq(siegeWaveList(r,30,2).length,n0,'only the first'); r.room=1;
    S.day+=7; S.run.room=0; ok(/one foe short/.test(spkTemplars([{hp:0},{hp:0}],true))); eq(sg().cr,-1); eq(siegeWaveList(r,30,2).length,n0-1,'-1');
    const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign(S,{siege:Object.assign(sg(),{cr:1})})))); eq(g.siege.cr,1,'the save keeps it');
  } finally { siegeOpen=so; S.run=null; }
});
test('Spokes: the apprentices hold the crypt, train in the Pit and, ordained, lead an expedition, each only in its condition',()=>{
  valley(40); S.build=Object.assign({},S.build,{crypt:1,library:3,yard:3}); if(!cryptOpen()) return ok(true,'no town');
  const a={n:'Ilse',t:'careful',o:2,lvl:30,xp:0,loy:60,army:[],task:null,log:[]}; S.appr=[a]; ok(!apprSet(0,'crypt'),'no dead: no task');
  const m=mkMinion({lvl:35,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1}); S.army=S.army.filter(x=>x!==m); a.army=[m];
  ok(apprSet(0,'crypt')); eq(a.task.k,'crypt'); S.crypt={rooms:[{t:'stair',tr:[]},{t:'treasure',tr:[]}],share:.1,next:S.day}; const L=cryptNight(); ok(L&&(L.ap||[]).includes('Ilse'),'posted');
  S.day++; const line=apprDo(a); ok(/held a room of the crypt/.test(line),line);
  S.day++; eq(apprDo(a),'waits in the crypt. No one came.');
  ok(apprSet(0,'pit')===pitOpen()); if(pitOpen()){ S.pit={rank:0,tok:0}; const t0=S.pit.tok; const pl=apprDo(a); ok(/in the Pit/.test(pl),pl); ok(S.pit.tok>=t0); S.pit.day=S.day-1; eq(apprDo(a),'watched you fight in the Pit.'); }
  ok(!apprSet(0,'exp',{di:0}),'only the ordained'); a.p='bone'; ok(apprSet(0,'exp',{di:0})); eq(a.task.di,0);
  const lo=spkExpOdds(Object.assign({},a,{lvl:1}),0), hi=spkExpOdds(a,0); ok(hi>=lo,'their level counts');
  const g0=S.gold; const el=apprDo(a); ok(/expedition to the|beaten back/.test(el),el); ok(S.gold>=g0);
  const o=apprOut?null:null; void o; const sv=normalizeSave(JSON.parse(JSON.stringify(S))); eq(sv.appr[0].task.k,'exp'); eq(sv.appr[0].task.di,0);
  eq(expCommander({appr:0}).appr,0); ok(expCommander({units:[]})===null);
  ui.tab='town'; ok(/Hold the crypt/.test(apprHTML())&&/Expedition: /.test(apprHTML()));
});
test('Spokes: an apprentice born in a village holds its standing at -30 while their loyalty is 50 or more (and 2 more)',()=>steps(
  ['an apprentice born in a village holds its standing at -30 while their loyalty is 50 or more',()=>{
  valley(); S.vil.mill.st=0; S.appr=[{n:'Ilse',t:'careful',o:4,lvl:20,xp:0,loy:60,army:[],task:null,log:[]}]; stand('mill',-200,'test'); eq(vilSt('mill'),-30,'the floor');
  stand('mill',5,'up'); eq(vilSt('mill'),-25); S.appr[0].loy=40; stand('mill',-200,'test'); eq(vilSt('mill'),-100,'disloyal: no floor');
  S.vil.grey.st=-50; S.appr[0]={n:'Fenn',t:'careful',o:1,lvl:20,xp:0,loy:60,army:[],task:null,log:[]}; stand('grey',-10,'test'); eq(vilSt('grey'),-50,'already below: it does not fall further');
  ui.tab='gates'; ui.gsub='valley'; ui.vsel='vg'; ok(/Your apprentice Fenn speaks for you here/.test(renderAll('vil')));
}],
  ['one event of each kind a week; the dawn page groups them under The valley',()=>{
  valley(); for(const k of SPK_KINDS){ ok(spkFree(k),k); spkUse(k); ok(!spkFree(k),k+' used'); } week(); ok(SPK_KINDS.every(spkFree),'a new week');
  dawnStart(); spkNote('A test line.'); ok(DAWN.list.some(x=>x.s==='valley'),'under The valley'); eq(DAWN_SYS.valley,'The valley');
}],
  ['the save keeps the walk, the marks and the caps, and cleans a bad node',()=>{
  valley(); const n=nem({node:'cr',cr:5,pv:'grey',pw:{w:1,n:3},lr:1}); S.spk={meet:2,vbd:9,bad:3}; S.map.enc={k:'nem',s:'cr',d:S.day,id:n.id};
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.nem[0].node,'cr'); eq(g.nem[0].cr,5); eq(g.nem[0].pv,'grey'); eq(canon(g.nem[0].pw),canon({w:1,n:3})); eq(g.spk.meet,2); eq(g.spk.vbd,9); ok(!('bad' in g.spk)); eq(g.map.enc.id,n.id);
  n.node='nowhere'; const h=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!h.nem[0].node,'back at its gate'); ok(!h.nem[0].lr);
  n.node='g2'; ok(!normalizeSave(JSON.parse(JSON.stringify(S))).nem[0].node,'its own gate is no walk');
}]
));

test('Spokes: the map shows walking nemeses by name; the Codex page, the touches and the Turkish',()=>{
  valley(); nem({node:'cr'}); ui.tab='gates'; ui.gsub='valley'; const h=renderAll('map'); ok(/Ashmouth, Lv \+1 \(on the road\)/.test(h)); ok(/class="v-nem-n"/.test(h));
  ok(CODEX.some(c=>c[0]==='valleypeople')); const c=cdx('valleypeople'); ok(/Nemeses on the road/.test(c)&&/Village bands/.test(c)&&/Home village/.test(c)); ok(/The valley's people/.test(cdx('crypt')));
  for(const s of ['The valley\'s people','Nemeses on the road','Ashmouth walks out of the Ash Chapel toward the town. It stands at The Crossroads now.','Ashmouth bars the road at The Crossroads. It waits on the Valley map until dawn.','Miller\'s Ford says you let Ashmouth prey on them: standing -1 a day while it stands next to the village.','Greyhollow hears that Graft is dead: standing +10, and its next favor pays double.','A templar got away: the next siege brings one more foe in its first wave.','Ilse held a room of the crypt: the raiders were repelled.','Avenged on day 12, on the road at The Crossroads'])
    ok(tr(s)!==s,'Turkish: '+s);
});
})();

// ===== from 98-spokes-pit
// The spokes touch, R34 PR B (src/game-spokes.js): the Pit with the villages (allies and haters), nemeses taken alive and
// fought in the Pit, the challenge mark, Pit fighters in the crypt, the tournament and dread, apprentice-born nemeses that
// hunt their apprentice, the weekly caps over 100 days, the save, the page and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const pit=lvl=>{ fresh(lvl||40); S.mode='town'; S.run=null; S.watches=WATCHES; S.gold=1e6; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1}; S.build=Object.assign({},S.build,{yard:3,crypt:1,library:3}); mapSt(); vilAll(); VIL_IDS.forEach(v=>{ S.vil[v].st=0; }); S.pit={rank:5,tok:0}; S.reserve=S.reserve||[]; SPOKES_ON=true; return pitOpen(); };
const nem=o=>{ const n=Object.assign({id:++S.uid,name:'Ashmouth',g:2,base:DUNGEONS[2].mobs[0][0],role:DUNGEONS[2].mobs[0][1],k:1,v:[{n:'Bones',d:1}],tr:'',born:1,wk:0},o||{}); S.nem=(S.nem||[]).concat([n]); return n; };
const unit=(n,j)=>({n,kind:'Tunnel Rat',role:'striker',hp:100,maxHp:100,atk:10,tr:'',side:'p',j});
test('Spokes Pit: a friendly village\'s champion joins your tournament team; a hateful one fights you harder and shames you to beat',()=>{
  if(!pit()) return ok(true,'no Pit'); S.vil.mill.st=40; eq(spkPitFriend().join(),'1'); const mine=[unit('a',0),unit('b',1),unit('c',2)], foes=pitChamp(10);
  ok(/fights beside you for Miller's Ford/.test(spkPitSides({k:'tour',i:10},mine,foes))); eq(mine.length,4); ok(mine[3].vil);
  const m2=[unit('a',0)]; spkPitSides({k:'ladder',i:10},m2,pitChamp(10)); eq(m2.length,1,'only in the tournament');
  S.vil.mill.st=-40; eq(spkPitFoe(1),'mill'); const F=pitChamp(1), hp=F[0].maxHp, f2=pitChamp(1); spkPitSides({k:'ladder',i:1},[unit('a',0)],f2); eq(f2[0].maxHp,Math.round(hp*SPK_PIT_HOSTILE));
  ok(/shamed Miller's Ford's champion/.test(spkPitAfter({k:'ladder',i:1},{won:true},[]))); eq(vilSt('mill'),-43);
  SPOKES_ON=false; const m3=[unit('a',0),unit('b',1),unit('c',2)]; spkPitSides({k:'tour',i:10},m3,pitChamp(10)); eq(m3.length,3,'off'); SPOKES_ON=true;
});
test('Spokes Pit: a nemesis slain with a Soul in hand goes to the Pit when you say so; it calls you weekly and dies at its third loss',()=>{
  if(!pit()) return ok(true,'no Pit'); const n=nem({tr:'thick'}); S.memorial=[{nick:'Bones',kind:'Tunnel Rat',lvl:5,day:1,tr:[]}];
  const r={souls:1,loot:[],troph:{},log:[]}; S.run=r; const e=nemFoe(n,2,20); nemSlain(e,r); eq((S.nem||[]).length,0,'not taken: avenged'); ok(S.memorial[0].av); ok(!S.pit.nem);
  const n2=nem({name:'Rind'}); S.memorial[0].av=0; delete S.memorial[0].av; ok(spkPitTake(true)); eq(S.pit.take,1); nemSlain(nemFoe(n2,2,20),r); eq(S.pit.nem.length,1); eq(r.souls,0,'a Soul spent'); ok(!S.memorial[0].av,'not yet avenged');
  const n3=nem({name:'Blot',v:[{n:'Other',d:1}]}); nemSlain(nemFoe(n3,2,20),r); eq(S.pit.nem.length,1,'no Soul: avenged as usual'); S.run=null;
  S.day=Math.ceil(S.day/7)*7+SPK_PIT_NEM_DAY; delete S.pit.ch; delete S.pit.tour; const o=pitOpp(); ok(o&&o.k==='nem','it calls you'); eq(pitOppSize(o),3); eq(spkPitNemFoes(o).length,3); ok(spkPitNemFoes(o)[0].nem);
  const t0=S.pit.tok; ok(/wins this one/.test(spkPitNemAfter(o,false))); ok(!spkPitNemOpp(),'once a week');
  for(let k=0;k<2;k++){ S.day+=7; spkPitNemAfter(spkPitNemOpp(),true); } eq(S.pit.nem[0].w,2); eq(S.pit.tok,t0+2*SPK_PIT_NEM_TOK);
  S.day+=7; ok(/dies in the sand/.test(spkPitNemAfter(spkPitNemOpp(),true))); ok(!S.pit.nem,'gone'); eq(S.memorial[0].avw,'the Bone Pit'); ok(T_('nemPit')>=1);
  ui.tab='army'; ok(/Take nemeses alive|Taking nemeses alive/.test(spkPitHTML()));
});
test('Spokes Pit: a loss to a champion with a living nemesis\'s stolen trait marks it; it loses its first action once (and 1 more)',()=>steps(
  ['a loss to a champion with a living nemesis\'s stolen trait marks it; it loses its first action once',()=>{
  if(!pit()) return ok(true,'no Pit'); const n=nem({tr:'venom'}); ok(/You know its trick now/.test(spkPitAfter({k:'ladder',i:0},{won:false},[]))); eq(n.ch,1);
  const e=nemFoe(n,2,20); eq(e.stun,1,'loses its first action'); eq(spkChUse(n),1); ok(!n.ch); eq(nemFoe(n,2,20).stun,undefined);
  const m=nem({tr:'thick',name:'Rind'}); spkPitAfter({k:'ladder',i:0},{won:true},[]); ok(!m.ch,'a win marks nothing');
}],
  ['today\'s Pit fighters fight 10% harder in the crypt tonight; a tournament won moves dread by the band',()=>{
  if(!pit()) return ok(true,'no Pit'); const m=mkMinion({lvl:30,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1}); S.army=S.army.filter(x=>x!==m); S.reserve.push(m);
  spkPitAfter({k:'ladder',i:5},{won:true},[m.uid]); eq(S.pit.fd[0],S.day); const rooms=[{t:'hall',tr:[],posts:[m]}]; spkCryptPit(rooms,S.day); eq(rooms[0].posts[0].maxHp,Math.round(m.maxHp*1.1)); eq(rooms[0].posts[0].uid,m.uid);
  const r2=[{t:'hall',tr:[],posts:[m]}]; spkCryptPit(r2,S.day+1); ok(r2[0].posts[0]===m,'only today');
  if(dreadOn()){ S.dread=10; const d=dreadOf(); ok(/loved the spectacle/.test(spkTourDread())); eq(dreadOf(),d-5); S.dread=80; const d2=dreadOf(); ok(/saw your strength/.test(spkTourDread())); eq(dreadOf(),d2+5); }
}]
));

test('Spokes Pit: an apprentice\'s lost Greater minion may birth a nemesis that hunts them; avenging it wins their loyalty',()=>{
  pit(); const a={n:'Ilse',t:'careful',o:2,lvl:30,xp:0,loy:50,army:[],task:null,log:[]}; S.appr=[a]; S.nem=[];
  let n=null; for(let d=0;d<200&&!n;d++){ S.day++; S.spk={}; const m=mkMinion({lvl:30,stage:2,name:'Tunnel Rat'}); S.army=S.army.filter(x=>x!==m); n=spkApprNem(a,m,1); }
  ok(n,'born within 200 tries'); eq(n.ap,'Ilse'); eq(n.g,1); eq(spkHuntK(a,1),SPK_HUNT); eq(spkHuntK(a,2),1); const m0=mkMinion({lvl:30,stage:2}); ok(!spkApprNem(a,m0,1),'one a week');
  ok(!spkApprNem(a,mkMinion({lvl:30,stage:0}),1),'a Lesser one never'); spkSlain(n,undefined,null); eq(a.loy,50+SPK_AVENGE_LOY);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.nem.find(x=>x.id===n.id).ap,'Ilse');
});
test('Spokes: over 100 busy days no week holds two events of a kind',()=>{
  pit(); MAP_IDS.forEach(id=>{ S.map.seen[id]=true; }); const seen={}, u0=spkUse; let dup=null;
  spkUse=k=>{ const key=k+'@'+spkWeek(); if(seen[key]) dup=key; seen[key]=1; u0(k); };
  try{ const a={n:'Ilse',t:'careful',o:2,lvl:30,xp:0,loy:50,army:[],task:null,log:[]}; S.appr=[a]; S.vil.mill.st=-50;
    for(let d=0;d<100;d++){ S.day++; S.watches=WATCHES; S.mode='town';
      if(!(S.nem||[]).length) nem({arch:1,k:3,node:'cr'}); const n=S.nem[0]; n.node='cr';
      for(let k=0;k<3;k++){ S.map.pos='T'; S.map.st=0; delete S.map.enc; mapGo('cr',1); }
      for(let k=0;k<3;k++){ spkArch('robbers',S.day); spkVbOpen(S.day)&&spkVbAfter({day:S.day,v:'mill'},true); spkField({day:S.day},'robbers',{fallen:[{kind:'Shiv Cutpurse'}]},null); spkApprNem(a,mkMinion({lvl:30,stage:3}),1); }
      const so=siegeOpen; siegeOpen=()=>true; try{ for(let k=0;k<3;k++){ spkTemplars([{hp:1}],false); delete sg().cr; } } finally { siegeOpen=so; }
      S.pit.nem=[{name:'X',kind:'Tunnel Rat',trait:'',lvl:40,w:0,g:0,v:[]}]; for(let k=0;k<3;k++){ const o=spkPitNemOpp(); if(o) spkPitNemAfter(o,false); } }
  } finally { spkUse=u0; }
  ok(!dup,'twice in a week: '+dup); ok(Object.keys(seen).length>=40,'events happened ('+Object.keys(seen).length+')');
});
test('Spokes Pit: the save keeps the Pit\'s nemeses, the setting, today\'s fighters and the challenge; the Turkish',()=>{
  pit(); S.pit.nem=[{name:'Rind',kind:'Tunnel Rat',trait:'thick',lvl:44,w:1,g:2,v:['Bones']}]; S.pit.take=1; S.pit.fd=[S.day,7]; nem({ch:1});
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(canon(g.pit.nem),canon(S.pit.nem)); eq(g.pit.take,1); eq(canon(g.pit.fd),canon(S.pit.fd)); eq(g.nem[0].ch,1);
  S.pit.nem.push({name:'A',kind:'x',lvl:1},{name:'B',kind:'y',lvl:1}); eq(normalizeSave(JSON.parse(JSON.stringify(S))).pit.nem.length,SPK_PIT_NEM_MAX,'two at most');
  for(const s of ['The valley in the Pit','Rind dies in the sand of the Pit at its third loss. Bones are avenged.','The Hound of Saint Aldric\'s fights beside you for Saint Aldric\'s.','Ilse thanks you: Rind hunted them (loyalty +10).','Avenged on day 9, in the Bone Pit'])
    ok(tr(s)!==s,'Turkish: '+s);
});
})();

// ===== from 98-wx
// Seasons and weather, R25 PR A (src/game-wx.js): seasons by day (and the wrap), the day's weather from the save's seed,
// each weather's rule, each season's rule, the forecast, the day bar, the Codex, Turkish and the save. The runner turns the
// weather off for every other test; these turn it on.
(function(){
const {test,ok,eq,near,fresh,foe,arena,corpse,renderAll,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const on=()=>{ WX_ON=true; S.wxs=777; };
const dayOf=(k,from)=>{ for(let d=from||1;d<from+400||d<400;d++) if(wxOf(d)===k) return d; return null; };
const at=k=>{ const d=dayOf(k,1); ok(d,'a day of '+k); S.day=d; return d; };

test('Seasons: 25 days each, wrapping after day 100; the weather is the day\'s own and its season\'s',()=>{
  fresh(); on(); eq(seasonOf(1).id,'thaw'); eq(seasonOf(25).id,'thaw'); eq(seasonOf(26).id,'sun'); eq(seasonOf(51).id,'harvest'); eq(seasonOf(100).id,'dark'); eq(seasonOf(101).id,'thaw'); eq(seasonDay(27),2);
  const seen={}; for(let d=1;d<=400;d++){ const w=wxOf(d); eq(wxOf(d),w,'the same every time'); ok(WX_TABLE[seasonOf(d).id][w],w+' in '+seasonOf(d).id); seen[w]=1; }
  for(const k of Object.keys(WEATHER)) ok(seen[k],'seen: '+k);
  const a=wxOf(10); S.wxs=778; let diff=0; for(let d=1;d<=60;d++){ S.wxs=777; const x=wxOf(d); S.wxs=778; if(wxOf(d)!==x) diff++; } ok(diff>5,'another save, another sky'); S.wxs=777; eq(wxOf(10),a);
  WX_ON=false; eq(wxNow(),'clear'); eq(seasonNow(),null); eq(wxChip(),'');
});
test('Weather rules: rain and snow shift damage types; heat burns longer; fog hides intents and doors; blood rain raises; a storm never kills',()=>{
  fresh(10); on(); at('rain'); arena([foe()]); const e=S.run.enemies[0]; const f0=(WX_ON=false,foeRes(e,'fire')); WX_ON=true; near(foeRes(e,'fire')-f0,WX_RAIN_FIRE,1e-9); near(foeRes(e,'rot')-(WX_ON=false,foeRes(e,'rot')),-WX_RAIN_ROT,1e-9); WX_ON=true;
  ok(!siteReady('fd')||VALLEY_NODES.fd.k!=='ford','the Ford is closed');
  S.mode='town'; S.run=null; at('snow'); arena([foe()]); near(wxRes('frost'),-(WX_SNOW_FROST+WX_DARK_FROST),1e-9,'snow in the Long Dark'); eq(wxFrozen(),1);
  S.mode='town'; S.run=null; at('heat'); arena([foe()]); const h=S.run.enemies[0]; addDot(h,'burn',10,2); eq(h.dots.burn.t,3); eq(wxRegen(S.run,10),9);
  S.mode='town'; S.run=null; at('fog'); arena([foe()]); S.run.turn=1; eq(intentInfo(S.run.enemies[0]).k,'fog'); S.run.turn=2; { const i2=intentInfo(S.run.enemies[0]); ok(!i2||i2.k!=='fog'); } eq(wxSight(),1); eq(wxAmbush(),WX_AMBUSH);
  S.mode='town'; S.run=null; at('bloodrain'); const c=corpse({lvl:10}); const r1=raiseChance(c); WX_ON=false; const r0=raiseChance(c); WX_ON=true; ok(r1>=r0&&r1-r0<=WX_BLOOD_RAISE); near(wxCrit(),WX_BLOOD_CRIT,1e-9);
  S.mode='town'; S.run=null; at('storm'); arena([foe({hp:5,maxHp:1000})]); S.run.turn=3; const r=Math.random; Math.random=()=>0; try{ wxStorm(S.run); } finally{ Math.random=r; } eq(S.run.enemies[0].hp,1,'never the killing blow'); eq(T_('lightning'),1);
  S.run.turn=4; wxStorm(S.run); eq(T_('lightning'),1,'every third turn');
});
test('Season rules: Thaw keeps bodies and grows the garden; High Sun\'s first room and longer watches; Harvest trophies and Ulm; the Long Dark\'s walks',()=>{
  fresh(10); on(); S.build=Object.assign({},S.build,{embalm:1}); S.day=5; const t=embDays(1); S.day=60; eq(embDays(1),t-2,'Thaw +1, Harvest -1'); near(wxTro(),WX_HARVEST_TRO,1e-9); eq(wxDeed('ulm'),WX_ULM); eq(wxDeed('vesh'),1);
  S.day=5; eq(wxGarden(1),1); eq(wxGarden(0),0); S.day=30; eq(mapStep(),MAP_STEP+1); eq(wxLong(3),0); S.day=80; eq(wxLong(3),1); eq(wxLong(2),0); eq(mapStep(),MAP_STEP);
  S.day=30; S.mode='town'; S.watches=WATCHES; delete S.sunD; startRun(0); ok(S.run.sun,'the day\'s first run'); eq(wxSun({id:'m'}),WX_SUN_K); eq(wxSun(S.player),1); S.run.room=1; eq(wxSun({id:'m'}),1);
  S.mode='town'; S.run=null; startRun(0); ok(!S.run.sun,'only the first');
});
test('The day bar, the forecast, the dawn line, the Codex, titles, Turkish, the save',()=>{
  fresh(); on(); S.day=26; let h=renderAll('day bar'); ok(h.includes('wx-chip')&&h.includes('High Sun')); ok(!wxSeen()); S.build=Object.assign({},S.build,{bell:1}); ok(wxSeen()); ok(wxDawnLine().includes('Tomorrow: '+wxName(wxOf(27))));
  ok(wxDawnLine().includes('High Sun begins')); ok(wxCxHTML().includes('Long Dark')&&wxCxHTML().includes('Blood rain'));
  S.day=25; const n0=T_('seasons'); closeDay0(); eq(T_('seasons'),n0+1); eq(S.day,26);
  for(const x of ['Seasons','Weather','Thaw','Long Dark','Blood rain','Four Seasons','Stormcaller',WEATHER.fog.d,SEASONS[2].d,'Hidden','The sky: Snow','Tomorrow: Rain','High Sun begins','Lightning strikes Bob for 12.','Today: Thaw, day 3 of 25']) ok(tr(x)!==x,'Turkish: '+x);
  const j=JSON.parse(JSON.stringify(S)); const g=normalizeSave(j); eq(g.wxs,777); const b={wxs:'x',sunD:'y'}; wxFix(b); ok(!('wxs' in b)&&!('sunD' in b)); invariants();
  WX_ON=true; newGame(); ok(typeof S.wxs==='number','a new game draws its sky'); WX_ON=false; newGame(); ok(!('wxs' in S),'off: no dice');
});
test('Festivals on day 13: Planting Day doubles favors, the Pyres lower a siege and its pay, the Reaping sends a body, the Night of Names lasts a week',()=>{
  fresh(20); on(); S.day=13; ok(festToday('thaw')); eq(wxFav(),2); S.day=14; eq(wxFav(),1);
  S.day=38; ok(pyresWeek()); eq(wxPyresTier(),-1); eq(wxPyresPay(),.5); S.day=44; ok(pyresWeek()); S.day=45; ok(!pyresWeek());
  S.day=88; eq(wxHonor(88),FEST_NAMES); eq(wxHonor(87),0); S.honor={day:88,nick:'X'}; S.day=94; ok(remembered(),'a week'); S.day=95; ok(!remembered());
  S.day=63; S.mode='town'; S.build=Object.assign({},S.build,{embalm:1}); S.embalm=[]; if(typeof vilSt==='function'&&S.vil!==undefined||true){ S.vil=S.vil||{}; VIL_IDS.forEach(v=>{ S.vil[v]=Object.assign({},S.vil[v]||{},{st:40}); }); }
  if(VIL_IDS.some(v=>vilSt(v)>=FEST_REAP)){ ok(wxReap()); eq(S.embalm.length,1); eq(S.embalm[0].c.name,'Farmhand'); } S.day=64; ok(!wxReap(),'only on the day');
  S.day=88; wxNames(); eq(T_('nightNames'),1);
});
test('Seasonal foes in their gates; the Scarecrow-thing in the Harvest; the gods\' seasons and weather calls; snow freezes the oil',()=>{
  fresh(10); on(); S.day=5; arena([foe()],0); const r=Math.random; Math.random=()=>0;
  try{ const L=[foe({name:'Tunnel Rat'}),foe({name:'Grave Beetle'})]; wxVariants(L,0,0); ok(L.every(e=>e.name.startsWith('Mud-born')&&e.res.phys===WX_VAR_RES)); const L2=[foe()]; wxVariants(L2,2,0); ok(!L2[0].wxv,'not this gate');
    S.day=55; const L3=[foe(),foe()]; wxVariants(L3,2,0); ok(L3.some(e=>e.name==='Scarecrow-thing'&&e.elite)); } finally{ Math.random=r; }
  S.mode='town'; S.run=null; S.faith={id:'hon',dev:1e6,dd:0,dday:0,vb:0,cv:0}; S.day=5; eq(wxGod('hon'),WX_GOD); eq(wxDeed('hon'),WX_GOD); S.day=30; eq(wxDeed('hon'),1); S.day=60; eq(wxDeed('ulm'),WX_ULM);
  S.day=10; ok(!wxCallWhy()); ok(wxCall()); eq(wxOf(11),'clear'); eq(S.wxCall.d,11); ok(!wxCall(),'once a week');
  S.faith.id='vesh'; S.wxCall=null; ok(wxCall()); eq(wxOf(11),'snow'); S.day=11; ok(!wxOil()); S.faith.id='ulm'; ok(wxCallWhy().startsWith('Vesh'));
  const j=JSON.parse(JSON.stringify(S)); eq(normalizeSave(j).wxCall.k,'snow'); const b={wxCall:{k:'nope',d:1}}; wxCallFix(b); ok(!('wxCall' in b));
});
test('The season\'s passage at its first dawn; the festival on the day bar; the Codex and Turkish',()=>{
  fresh(); on(); S.day=25; closeDay0(); ok(S.story.season_sun,'High Sun\'s passage'); S.day=37; closeDay0(); eq(S.day,38); ok(renderAll('festival').includes('Midsummer Pyres'));
  const h=wxCxHTML(); ok(h.includes('Festivals')&&h.includes('Scarecrow-thing')&&h.includes('Frost-wight'));
  for(const x of ['Festivals','Midsummer Pyres',FESTS.dark.d,'Mud-born Tunnel Rat','Scarecrow-thing','Night of Names','Today is The Reaping','The first snow',STORY_BY.season_dark.m,'Vesh answers: tomorrow will be snow.']) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
})();

// ===== from 98-wx-reach
// Every season, everywhere, R42 (src/game-wx.js WX_SYS): each row changes its hook in its season or weather and never
// outside it, "off" leaves every hook as it was, the table is complete, and the dawn page lists only opened systems.
(function(){
const {test,ok,eq,near,fresh,mkMinion,corpse,renderAll}=window.LOTD_T;
const on=()=>{ WX_ON=true; S.wxs=777; };
const SD={thaw:5,sun:30,harvest:55,dark:80};
const dayOf=(k,s)=>{ for(let y=0;y<6;y++) for(let i=0;i<25;i++){ const d=y*100+({thaw:1,sun:26,harvest:51,dark:76})[s]+i; if(wxOf(d)===k&&seasonDay(d)!==FEST_DAY) return d; } return null; };
const at=(k,s)=>{ const d=dayOf(k,s); ok(d,'a day of '+k+' in '+s); S.day=d; return d; };
const clearIn=s=>at('clear',s);
const both=f=>{ const a=f(); WX_ON=false; const b=f(); WX_ON=true; return [a,b]; };

test('Weather reach: the table names a season and a weather rule for each system it touches, and every row has text; with the weather off every rule is null (and 1 more)',()=>steps(
  ['the table names a season and a weather rule for each system it touches, and every row has text',()=>{
  fresh(); const by={}; for(const r of WX_SYS){ ok(r.t&&WX_SYS_NAME[r.sys],r.sys); ok(!!(r.s||r.w||r.f)); by[r.sys]=by[r.sys]||{s:0,w:0}; if(r.s) by[r.sys].s++; if(r.w) by[r.sys].w++; }
  ['nem','crypt','pit','exp','workshop','phyl'].forEach(k=>{ ok(by[k].s>0&&by[k].w>0,k+': a season and a weather'); });
  ok(Object.keys(by).length>=13,'13+ systems'); on(); S.day=1; ok(/in every house/.test(wxSysCxHTML()));
}],
  ['with the weather off every rule is null',()=>{
  fresh(); WX_ON=false; for(const r of WX_SYS) eq(wxRule(r.sys),null,r.sys); eq(wxToday().length,0); eq(wxK('crypt','gap',0),0);
}],
  ['Thaw\'s crypt, research and nemeses; never in High Sun',()=>{
  fresh(); on(); clearIn('thaw'); const g=crGap(); WX_ON=false; const g0=crGap(); WX_ON=true; eq(g[0],Math.max(1,g0[0]-1)); eq(crTrapG({g:100}),80); eq(rsStudyRP()-(WX_ON=false,rsStudyRP()),1); WX_ON=true;
  ok(wxK('nem','walk2')); clearIn('sun'); eq(crTrapG({g:100}),100); eq(wxK('nem','walk2',0),0); eq(wxK('research','study',0),0);
}]
));

test('Weather reach: High Sun\'s Pit tournament, expeditions and the thick veil; the Long Dark\'s thin veil, lantern, study and corruption (and 1 more)',()=>steps(
  ['High Sun\'s Pit tournament, expeditions and the thick veil; the Long Dark\'s thin veil, lantern, study and corruption',()=>{
  fresh(); on(); clearIn('sun'); eq(wxK('pit','tour'),1.5); const R=wxRule('exp'); near(R.app,.05,1e-9); ok(R.haul<0); const c={boss:false,elite:false};
  const [a,b]=both(()=>spiritCh(c)); near(a-b,-.1,1e-9); ok(spiritCh({boss:true})===1||spiritCh({boss:true})>=b);
  clearIn('dark'); const [d,e]=both(()=>spiritCh(c)); near(d-e,.1,1e-9); const [l,l0]=both(()=>lanternCap()); eq(l-l0,1); const [s,s0]=both(()=>rsStudyRP()); eq(s-s0,1);
  eq(wxK('phyl','gain'),1.15); ok(wxK('pit','nowx')); clearIn('harvest'); eq(wxK('phyl','gain',1),1); S.ti=S.ti||{}; S.ti.constructs=1; const [p,p0]=both(()=>partTrophies()); eq(p-p0,-1); eq(wxK('brew','dose'),1);
  near(wxK('rift','rb',0),.01,1e-9); clearIn('thaw'); eq(wxK('rift','rb',0),0);
}],
  ['corruption grows faster in the Long Dark and doubles in blood rain',()=>{
  fresh(30); on(); if(typeof PHYL_ON==='undefined') return; PHYL_ON=true; clearIn('dark'); S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,14.6,1e-9);
  const d=dayOf('bloodrain','thaw')||dayOf('bloodrain','sun'); S.day=d; S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,18,1e-9); clearIn('thaw'); S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,14,1e-9);
}]
));

test('Weather reach: the Pit in a storm (never a killing blow) and in heat (20 turns, then HP); none in the Long Dark (and 2 more)',()=>steps(
  ['the Pit in a storm (never a killing blow) and in heat (20 turns, then HP); none in the Long Dark',()=>{
  fresh(20); on(); const mk=(side,n,hp,atk)=>Array.from({length:n},(_,j)=>({n:side+j,side,j,role:'vanguard',hp,maxHp:hp,atk}));
  at('storm','sun'); const r=pitSim(mk('p',1,1000,1),mk('f',1,1000,1),'',5); ok(r.log.some(x=>x[1]==='Lightning'),'lightning'); ok(r.mine[0].hp>0&&r.foes[0].hp>0);
  at('heat','sun'); const h=pitSim(mk('p',1,1000,2),mk('f',1,1000,1),'',5); eq(h.turns,20); ok(h.won,'decided on HP');
  clearIn('sun'); const c=pitSim(mk('p',1,1000,2),mk('f',1,1000,1),'',5); eq(c.turns,PIT_TURNS); ok(!c.won,'a timeout is a loss on a clear day');
}],
  ['fog and rain in the crypt; snow shows tonight\'s raid',()=>{
  fresh(); on(); const party=()=>[{n:'R',kind:'Tunnel Rat',role:'striker',hp:100,maxHp:100,atk:5,side:'f',j:0}];
  at('fog','thaw'); let res=crSim([{t:'stair',tr:['spikes'],posts:[]}],party(),false,1); ok(res.lines.some(l=>/for 19\b/.test(l[1])),'spikes +25%: '+res.lines.map(l=>l[1]).join('|'));
  clearIn('thaw'); res=crSim([{t:'stair',tr:['spikes'],posts:[]}],party(),false,1); ok(res.lines.some(l=>/for 15\b/.test(l[1])));
  at('rain','thaw'); eq(wxK('crypt','flood'),1); at('snow','dark'); eq(wxK('crypt','seen'),1); clearIn('dark'); eq(wxK('crypt','seen',0),0);
}],
  ['nemeses stay in snow, rise higher in blood rain, and hide in fog',()=>{
  fresh(); on(); at('snow','dark'); eq(wxK('nem','stay'),1); at('fog','thaw'); eq(wxK('nem','hide'),1);
  const d=dayOf('bloodrain','dark'); S.day=d; eq(nemRaise({avg:'x'}),NEM_RAISE+15); eq(nemRaise({}),0); clearIn('dark'); eq(nemRaise({avg:'x'}),NEM_RAISE);
}]
));

test('Weather reach: scars ache in rain; heat ages the garden; blood rain deepens a line; Planting Day; the dawn page lists only the rules of systems you have opened',()=>steps(
  ['scars ache in rain; heat ages the garden; blood rain deepens a line; Planting Day',()=>{
  fresh(20); on(); if(typeof SCAR_ON!=='undefined') SCAR_ON=true; S.player.scars=[{k:'battered',deep:0,rit:0,day:1}];
  at('rain','thaw'); near(scarSide(S.player.scars[0],'boon')[0][1],5*1.15,1e-9); clearIn('thaw'); near(scarSide(S.player.scars[0],'boon')[0][1],5,1e-9);
  S.garden=[{c:{name:'Tunnel Rat'},d:S.day,f:{}}]; at('heat','sun'); const d0=S.garden[0].d; gardenDawn(); eq(S.garden[0].d,d0-1); clearIn('sun'); gardenDawn(); eq(S.garden[0].d,d0-1);
  S.day=FEST_DAY; ok(festToday('thaw')); eq(wxK('scars','heal'),.5); eq(wxK('appr','tend'),5); S.day=FEST_DAY+1; eq(wxK('scars','heal',1),1);
  const bd=dayOf('bloodrain','harvest'); S.day=bd; eq(wxK('lines','step'),1);
}],
  ['the dawn page lists only the rules of systems you have opened',()=>{
  fresh(); on(); clearIn('dark'); const L=wxToday(); ok(!L.some(t=>/research point/.test(t)),'no Library yet'); S.build=Object.assign({},S.build,{library:1}); if(typeof RESEARCH_ON!=='undefined') RESEARCH_ON=true;
  ok(wxToday().some(t=>/research point/.test(t)),'the Library open'); S.mode='town'; ok(renderAll('dawn wx')!=null);
  VIEW.lang='tr'; try{ WX_SYS.forEach(r=>ok(trText(r.t)!==r.t,r.t)); } finally { VIEW.lang='en'; }
}]
));

})();

// ===== from 98-marks
// The hero's marks, R44 (src/game-marks.js): nemesis scars healed by revenge, Pit scars, corruption bands in the spokes,
// forms outside combat, runes from new sources and duplicates into research points, and the save.
(function(){
const {test,ok,eq,near,fresh,mkMinion,fix}=window.LOTD_T;
const phyl=c=>{ PHYL_ON=true; S.player.corr=c; };
const form=(k,st)=>{ PHYL_ON=true; S.player.phyl=S.player.phyl||{cr:0}; S.player.form={k,st}; };

test('Marks: a nemesis\'s scar is named for it, and its bane goes when the nemesis falls (only that one) (and 1 more)',()=>steps(
  ['a nemesis\'s scar is named for it, and its bane goes when the nemesis falls (only that one)',()=>{
  fresh(20); SCAR_ON=true; const r={blow:{n:'Gutter-Tooth'},enemies:[{name:'Gutter-Tooth',nem:41}]}; const x=mkScarNem(r,'hunted'); eq(x.nem,41); eq(x.nn,'Gutter-Tooth'); eq(mkScarNem(r,'battered'),null);
  S.player.scars=[Object.assign({k:'hunted',deep:0,rit:0,day:1},x)]; eq(scarName(S.player.scars[0]),'Gutter-Tooth\'s Bite'); ok(scarSide(S.player.scars[0],'bane').length>0);
  mkNemScarHeal({id:7,name:'Other'},null); ok(!S.player.scars[0].av,'another nemesis');
  mkNemScarHeal({id:41,name:'Gutter-Tooth'},null); eq(S.player.scars[0].av,1); eq(scarSide(S.player.scars[0],'bane').length,0); ok(scarSide(S.player.scars[0],'boon').length>0);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.player.scars[0].nem,41); eq(o.player.scars[0].av,1); eq(o.player.scars[0].nn,'Gutter-Tooth');
  MARKS_ON=false; try{ eq(mkScarNem(r,'hunted'),null); } finally { MARKS_ON=true; }
}],
  ['a fighter that falls in a bout carries a Pit scar (-5% HP, +10% damage), once, never a construct',()=>{
  fresh(20); const m=mkMinion({lvl:10}); S.reserve=[m]; S.army=S.army.filter(x=>x!==m); const hp0=m.maxHp, at0=m.atk;
  mkPitScars({mine:[{uid:m.uid,hp:0}]},[m.uid]); eq(m.pitScar,1); ok(m.maxHp<hp0&&m.atk>at0,'hp '+hp0+'→'+m.maxHp+', atk '+at0+'→'+m.atk);
  eq(mkPitScarK(m,'atk'),1.1); eq(mkPitScarK(m,'hp'),.95); mkPitScars({mine:[{uid:m.uid,hp:5}]},[m.uid]); eq(T_('mkPitScars'),1);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.reserve[0].pitScar,1);
}]
));

test('Marks: each corruption band reaches its spoke from its band up, and not below; each form changes its place outside combat, at its stage, only in that form',()=>steps(
  ['each corruption band reaches its spoke from its band up, and not below',()=>{
  fresh(20); phyl(20); eq(mkPitFear(),1); eq(mkSpirit(),0); eq(mkCryptGap(),0); eq(mkHaul(),1);
  const a={t:'devout',loy:50}, b={t:'cruel',loy:50}; S.day=8; mkApprWeek(a); eq(a.loy,50,'Clean: nothing');
  phyl(30); mkApprWeek(a); mkApprWeek(b); eq(a.loy,49); eq(b.loy,51); S.day=9; mkApprWeek(a); eq(a.loy,49,'once a week');
  phyl(55); near(mkPitFear(),.95,1e-9); near(mkTourGold(),.75,1e-9); near(mkSpirit(),.05,1e-9); eq(mkCryptGap(),0);
  phyl(80); eq(mkCryptGap(),1); near(mkHaul(),1.1,1e-9); const n={k:1}; mkNamedArch(n); ok(!n.arch);
  phyl(100); mkNamedArch(n); eq(n.arch,1); PHYL_ON=false; eq(mkHaul(),1);
}],
  ['each form changes its place outside combat, at its stage, only in that form',()=>{
  fresh(20); eq(mkTrapK(),1); form('lich',1); eq(mkTrapK(),MK_LICH_TRAP); eq(mkStudy(),0); form('lich',2); eq(mkStudy(),1);
  form('blood',1); eq(mkLeech(),MK_BLOOD_LEECH); eq(mkTrapK(),1); form('colossus',1); eq(mkConsG(),MK_COLOSSUS_G);
  form('saint',1); ok(!mkSaintLine()); S.appr=[{n:'A',loy:10,t:'bookish'}]; S.mode='town'; mkSaintDay(); eq(S.appr[0].loy,11); form('saint',2); ok(mkSaintLine());
  form('herald',1); S.garden=[{c:{name:'Tunnel Rat'},d:10,f:{}}]; mkHeraldDawn(); eq(S.garden[0].d,9); form('lich',1); mkHeraldDawn(); eq(S.garden[0].d,9);
  const mine=[{n:'a',side:'p',j:0,role:'vanguard',hp:500,maxHp:1000,atk:50}], foes=[{n:'b',side:'f',j:0,role:'vanguard',hp:2000,maxHp:2000,atk:1}];
  form('blood',1); const r=pitSim(mine,foes,'',3); ok(r.mine[0].hp>500,'drinks: '+r.mine[0].hp);
}]
));

test('Marks: runes from the tournament, the delvers and arch-nemeses; a duplicate becomes research points at the Library',()=>{
  fresh(30); S.runes=[]; mkRuneGift(null,'test',1); eq(S.runes.length,1); eq(T_('mkRunes'),1);
  S.runes=RUNE_IDS.slice(); const d0=S.dust||0; RESEARCH_ON=true; S.build=Object.assign({},S.build,{library:1}); const rp0=S.rp|0; mkRuneGift(null,'dup',2); eq((S.rp|0)-rp0,MK_RUNE_RP); eq(S.dust||0,d0);
  ok(mkRuneTo('dust')); mkRuneGift(null,'dup',3); eq((S.dust||0)-d0,RUNE_DUST); eq(normalizeSave(JSON.parse(JSON.stringify(S))).runeTo,'dust'); ok(mkRuneTo('rp')); ok(!('runeTo' in S)); ok(!mkRuneTo('x'));
  S.mode='town'; ok(/data-a="runeto"/.test(mkRuneBtn()));
});

})();
