// Pacing the long game, R38 PR A (src/game-pacing.js): one unlock table, the first days, S.unlk, old saves, the late kit
// pulled earlier and the Codex's road ahead.
(function(){
const {test,ok,eq,fresh,richState,give,setLvl}=window.LOTD_T;
const MOD={work:()=>workOpen(),brew:()=>brewOpen(),town:()=>townOpen(),orders:()=>ordersOn(),rival:()=>rivalOpen(),faith:()=>faithOpen(),tower:()=>towerOpen(),sieges:()=>siegeOpen(),
  pit:()=>pitOpen(),appr:()=>apprOpen(),garden:()=>gardenOpen(),crypt:()=>cryptOpen(),cons:()=>consOpen(),trials:()=>trialOpen(),rift:()=>riftOpen(),abbey:()=>abbeyOpen(),ngp:()=>canNGP()};
test('Pacing: every system has an unlock row, and each row answers as its module does',()=>{
  eq(new Set(UNLOCK.map(u=>u.id)).size,UNLOCK.length); ok(UNLOCK.length>=20); UNLOCK.forEach(u=>ok(u.name&&(u.id==='gates'||u.hint)&&['core','web','late'].includes(u.ph)&&(!u.pre||UNLOCK_BY[u.pre]),u.id));
  for(const st of ['fresh','rich','mid']){ if(st==='rich') richState(); else if(st==='fresh') fresh(); else { fresh(12); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build={crypt:1,library:2}; }
    for(const k in MOD) eq(unlocked(k),!!MOD[k](),st+': '+k); }
});
test('Pacing: day one opens the gates alone; the workbench and brewing wait for the gear and trophies that want them',()=>{
  fresh(); const open=UNLOCK.filter(u=>unlocked(u.id)).map(u=>u.id); eq(open.join(),'gates');
  S.dust=5; ok(!workOpen(),'dust alone, before a clear'); S.ti=S.ti||{}; S.ti.clr={0:1}; ok(workOpen(),'a clear and dust'); S.dust=0; ok(!workOpen()); give('2-wa'); ok(workOpen(),'a clear and spare gear');
  S.trophies={}; ok(!brewOpen()); S.trophies={'Tunnel Rat':PACE_BREW_TRO}; ok(brewOpen()); S.trophies={}; S.ti.brewed=1; ok(brewOpen(),'kept once used');
  PACE_ON=false; try{ S.ti.brewed=0; ok(brewOpen()); } finally { PACE_ON=true; }
});
test('Pacing: S.unlk keeps the first day each system opened, says "New:" at dawn, and survives a save',()=>{
  fresh(); delete S.unlk; S.notices=[]; eq(unlkTick(true).length,0,'a new record is seeded quietly'); eq(S.unlk.gates,1); eq(S.notices.length,0);
  S.day=4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; const f=unlkTick(true).map(u=>u.id); ok(f.includes('town')); eq(S.unlk.town,4); ok(S.notices.some(n=>/^New: The town and the Reserve/.test(n.m)));
  S.day=9; unlkTick(true); eq(S.unlk.town,4,'the first day stays');
  S.unlk.junk=3; S.unlk.faith=-1; const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.unlk.town,4); ok(!('junk' in o.unlk)&&!('faith' in o.unlk)); S.unlk=[1]; ok(!('unlk' in normalizeSave(JSON.parse(JSON.stringify(S)))));
});
test('Pacing: an old save keeps every system it had open, and is seeded without a flood of "New:"',()=>{
  richState(); delete S.unlk; S.notices=[]; unlkTick(true); eq(S.notices.length,0); UNLOCK.filter(u=>unlocked(u.id)).forEach(u=>eq(S.unlk[u.id],S.day,u.id));
  S.build.crypt=1; S.build.workshop=1; S.ti.crRepelled=0; ok(unlocked('workshop'),'a Workshop already built stays open');
});
test('Pacing: the late kit comes sooner: the Workshop by a crypt that held, half-price first parts, corruption from elites, earlier forms',()=>{
  fresh(30); S.build={crypt:1}; S.ti=S.ti||{}; ok(!BUILD.workshop.open()); S.ti.crRepelled=PACE_WS_HELD; ok(BUILD.workshop.open()); PACE_ON=false; try{ ok(!BUILD.workshop.open()); } finally { PACE_ON=true; }
  S.ti.constructs=0; const p=partTrophies(); S.ti.constructs=1; ok(partTrophies()>p);
  if(typeof PHYL_ON!=='undefined'){ PHYL_ON=true; S.player.corr=0; corrRaised({elite:true}); ok(S.player.corr>0,'an elite raised'); S.player.corr=0; corrRaised({}); eq(S.player.corr,0); }
  ok(FM_FORM_AT<50&&FM_FORM_S2<75&&FM_FORM_S3<100); ok(ABBEY_TOWER<=80);
});
test('Pacing: the road ahead lists every row; a closed one gives its next step, or Later, never further',()=>{
  fresh(); const R=roadRows(); eq(R.length,UNLOCK.length); const h=codexSection('road'); UNLOCK.forEach(u=>ok(h.includes(u.name),u.name));
  ok(R.every(r=>r.st!=='next'||!r.u.pre||unlocked(r.u.pre)),'a hint only one step ahead'); ok(R.some(r=>r.st==='later')); ok(!h.includes(UNLOCK_BY.rift.hint),'the Rift is Later on day one');
  richState(); ok(/Open since day/.test(codexSection('road'))||UNLOCK.some(u=>unlocked(u.id)));
});
})();
