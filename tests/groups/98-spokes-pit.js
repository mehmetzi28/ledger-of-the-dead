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
test('Spokes Pit: a loss to a champion with a living nemesis\'s stolen trait marks it; it loses its first action once',()=>{
  if(!pit()) return ok(true,'no Pit'); const n=nem({tr:'venom'}); ok(/You know its trick now/.test(spkPitAfter({k:'ladder',i:0},{won:false},[]))); eq(n.ch,1);
  const e=nemFoe(n,2,20); eq(e.stun,1,'loses its first action'); eq(spkChUse(n),1); ok(!n.ch); eq(nemFoe(n,2,20).stun,undefined);
  const m=nem({tr:'thick',name:'Rind'}); spkPitAfter({k:'ladder',i:0},{won:true},[]); ok(!m.ch,'a win marks nothing');
});
test('Spokes Pit: today\'s Pit fighters fight 10% harder in the crypt tonight; a tournament won moves dread by the band',()=>{
  if(!pit()) return ok(true,'no Pit'); const m=mkMinion({lvl:30,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1}); S.army=S.army.filter(x=>x!==m); S.reserve.push(m);
  spkPitAfter({k:'ladder',i:5},{won:true},[m.uid]); eq(S.pit.fd[0],S.day); const rooms=[{t:'hall',tr:[],posts:[m]}]; spkCryptPit(rooms,S.day); eq(rooms[0].posts[0].maxHp,Math.round(m.maxHp*1.1)); eq(rooms[0].posts[0].uid,m.uid);
  const r2=[{t:'hall',tr:[],posts:[m]}]; spkCryptPit(r2,S.day+1); ok(r2[0].posts[0]===m,'only today');
  if(dreadOn()){ S.dread=10; const d=dreadOf(); ok(/loved the spectacle/.test(spkTourDread())); eq(dreadOf(),d-5); S.dread=80; const d2=dreadOf(); ok(/saw your strength/.test(spkTourDread())); eq(dreadOf(),d2+5); }
});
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
