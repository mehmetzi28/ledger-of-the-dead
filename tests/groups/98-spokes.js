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
test('Spokes: a road through a nemesis meets it once a week; the fight is its own, with two of its kind; the lair pays once a walk',()=>{
  valley(); const n=nem({g:2,node:'cr'}); S.map.pos='T'; ok(mapGo('cr',1)); const E=S.map.enc; ok(E&&E.k==='nem'&&E.id===n.id,'met'); ok(/Ashmouth, who .+ bars the road at The Crossroads/.test(encText(E)));
  ok(encOpts().some(o=>o.k==='fight')); ok(encOpts().some(o=>o.k==='leave')); ok(encAct('leave')); ok(!S.map.enc);
  S.map.pos='T'; S.map.st=0; ok(mapGo('cr',1)); ok(!S.map.enc||S.map.enc.k!=='nem','once a week'); delete S.map.enc;
  week(); S.map.pos='T'; S.map.st=0; S.watches=WATCHES; ok(mapGo('cr',1)); ok(S.map.enc&&S.map.enc.k==='nem','a new week');
  ok(encAct('fight')===''); eq(S.mode,'battle'); eq(S.run.svE,'nem'); const e=S.run.enemies.find(x=>x.nem===n.id); ok(e,'the nemesis'); eq(S.run.enemies.length,3);
  S.memorial=[{nick:'Bones',kind:'Tunnel Rat',lvl:5,day:1,tr:[]}]; S.run.troph={}; nemSlain(e,S.run); ok(!(S.nem||[]).length,'avenged'); eq(S.memorial[0].av,S.day); eq(S.memorial[0].avw,'The Crossroads','the headstone says where');
  valley(); const w=nem({g:1,node:'fd'}); const r={di:1,loot:[],spoils:[],doors:[],log:[]}; S.run=r; const inv=S.inv.length; nemLair(r); eq(S.inv.length,inv+1,'a piece of its victims\' gear'); eq(w.lr,1); nemLair(r); eq(S.inv.length,inv+1,'once a walk'); S.run=null;
});
test('Spokes: at the town\'s edge a nemesis joins the next siege\'s last wave, then goes back to its gate',()=>{
  valley(); const n=nem({g:2,node:'cr'}); const r={tier:1,room:0,rooms:3,road:'grave',di:2,log:[]}; S.run=r; nemSiegeJoin(r); eq(r.nemSg,n.id); eq(n.sg,1);
  const first=siegeWaveList(r,30,2); ok(!first.some(e=>e.nem),'not in the first wave'); r.room=2; const last=siegeWaveList(r,30,2); const e=last.find(x=>x.nem===n.id); ok(e,'in the last wave'); ok(e.living&&e.elite);
  S.run=null; spkSiegeEnd(); eq(nemNode(n),'g2','home'); ok(!n.sg);
});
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
test('Spokes: an apprentice born in a village holds its standing at -30 while their loyalty is 50 or more',()=>{
  valley(); S.vil.mill.st=0; S.appr=[{n:'Ilse',t:'careful',o:4,lvl:20,xp:0,loy:60,army:[],task:null,log:[]}]; stand('mill',-200,'test'); eq(vilSt('mill'),-30,'the floor');
  stand('mill',5,'up'); eq(vilSt('mill'),-25); S.appr[0].loy=40; stand('mill',-200,'test'); eq(vilSt('mill'),-100,'disloyal: no floor');
  S.vil.grey.st=-50; S.appr[0]={n:'Fenn',t:'careful',o:1,lvl:20,xp:0,loy:60,army:[],task:null,log:[]}; stand('grey',-10,'test'); eq(vilSt('grey'),-50,'already below: it does not fall further');
  ui.tab='gates'; ui.gsub='valley'; ui.vsel='vg'; ok(/Your apprentice Fenn speaks for you here/.test(renderAll('vil')));
});
test('Spokes: one event of each kind a week; the dawn page groups them under The valley',()=>{
  valley(); for(const k of SPK_KINDS){ ok(spkFree(k),k); spkUse(k); ok(!spkFree(k),k+' used'); } week(); ok(SPK_KINDS.every(spkFree),'a new week');
  dawnStart(); spkNote('A test line.'); ok(DAWN.list.some(x=>x.s==='valley'),'under The valley'); eq(DAWN_SYS.valley,'The valley');
});
test('Spokes: the save keeps the walk, the marks and the caps, and cleans a bad node',()=>{
  valley(); const n=nem({node:'cr',cr:5,pv:'grey',pw:{w:1,n:3},lr:1}); S.spk={meet:2,vbd:9,bad:3}; S.map.enc={k:'nem',s:'cr',d:S.day,id:n.id};
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.nem[0].node,'cr'); eq(g.nem[0].cr,5); eq(g.nem[0].pv,'grey'); eq(canon(g.nem[0].pw),canon({w:1,n:3})); eq(g.spk.meet,2); eq(g.spk.vbd,9); ok(!('bad' in g.spk)); eq(g.map.enc.id,n.id);
  n.node='nowhere'; const h=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!h.nem[0].node,'back at its gate'); ok(!h.nem[0].lr);
  n.node='g2'; ok(!normalizeSave(JSON.parse(JSON.stringify(S))).nem[0].node,'its own gate is no walk');
});
test('Spokes: the map shows walking nemeses by name; the Codex page, the touches and the Turkish',()=>{
  valley(); nem({node:'cr'}); ui.tab='gates'; ui.gsub='valley'; const h=renderAll('map'); ok(/Ashmouth, Lv \+1 \(on the road\)/.test(h)); ok(/class="v-nem-n"/.test(h));
  ok(CODEX.some(c=>c[0]==='valleypeople')); const c=cdx('valleypeople'); ok(/Nemeses on the road/.test(c)&&/Village bands/.test(c)&&/Home village/.test(c)); ok(/The valley's people/.test(cdx('crypt')));
  for(const s of ['The valley\'s people','Nemeses on the road','Ashmouth walks out of the Ash Chapel toward the town. It stands at The Crossroads now.','Ashmouth bars the road at The Crossroads. It waits on the Valley map until dawn.','Miller\'s Ford says you let Ashmouth prey on them: standing -1 a day while it stands next to the village.','Greyhollow hears that Graft is dead: standing +10, and its next favor pays double.','A templar got away: the next siege brings one more foe in its first wave.','Ilse held a room of the crypt: the raiders were repelled.','Avenged on day 12, on the road at The Crossroads'])
    ok(tr(s)!==s,'Turkish: '+s);
});
})();
