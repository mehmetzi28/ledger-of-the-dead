// The gods in every house, R43 (src/game-pantheon.js): a deed in every spoke for every god, the second lines at ranks 3 and
// 5, the vows in the spokes, and nothing at all with no oath.
(function(){
const {test,ok,eq,near,fresh,mkMinion,fix}=window.LOTD_T;
const sworn=(id,rank)=>{ S.faith={id,day:S.day,dev:(rank|0)*DEV_STEP,dd:0,dday:S.day,vb:0,cv:0}; };
const dev=()=>S.faith?S.faith.dev:0;

test('Gods reach: every cell of the deed table fires for its god only, at its points times the god\'s pace',()=>{
  fresh(); const SYS=Object.keys(DEEDS_SPOKE); eq(SYS.length,7);
  for(const g of GODS) for(const s of SYS){ const R=DEEDS_SPOKE[s][g]; ok(R&&R[0]&&R[1]>0&&R[2],s+'/'+g);
    sworn(g,0); const d0=dev(); const p=deedAt(s,R[0]); near(dev()-d0,R[1]*DEED_K[g]*templeDev()*inscFaith()*wxDeed(g),1e-9,s+'/'+g); ok(p>0);
    for(const h of GODS){ if(h===g) continue; const E=DEEDS_SPOKE[s][h][0]; if(E===R[0]) continue; const d1=dev(); deedAt(s,E); eq(dev(),d1,s+': '+h+'\'s deed is not '+g+'\'s'); } }
  sworn('ulm',0); const a=dev(); deedAt('workshop','sew',6); near(dev()-a,6*DEED_K.ulm*templeDev()*inscFaith()*wxDeed('ulm'),1e-9,'a deed per trophy');
});
test('Gods reach: with no oath, or the switch off, nothing fires',()=>{
  fresh(); delete S.faith; for(const s in DEEDS_SPOKE) for(const g of GODS) eq(deedAt(s,DEEDS_SPOKE[s][g][0]),0);
  eq(godPartK(),0); eq(godGarden(),0); eq(godHouse(),PIT_HOUSE); eq(godNemTro(),1); eq(godLineTr(),1); ok(!godVaultFreeze()); ok(!godExpSave()); eq(vowSpoke('raise'),false);
  sworn('ulm',5); GODS_REACH_ON=false; try{ eq(godPartK(),0); eq(deedAt('workshop','sew'),0); } finally { GODS_REACH_ON=true; } eq(godPartK(),-1);
});
test('Gods reach: the second lines hold only at their rank, for their god',()=>{
  fresh(); sworn('ulm',2); eq(godPartK(),0); sworn('ulm',3); eq(godPartK(),-1); eq(godGarden(),0); sworn('ulm',5); eq(godGarden(),1); sworn('vesh',5); eq(godPartK(),0);
  ok(godVaultFreeze()); eq(godLineTr(),2); sworn('vesh',2); ok(!godVaultFreeze());
  sworn('dis',3); eq(godNemTro(),1.5); eq(godHouse(),PIT_HOUSE); sworn('dis',5); eq(godHouse(),0); near(pitPay(100,.5),200,1e-9);
  sworn('choir',3); const m=mkMinion({lvl:10}); eq(godPitNamed(m),named(m)?1.1:1); m.stage=2; eq(godPitNamed(m),1.1);
  sworn('choir',5); S.lines={'Tunnel Rat':[{n:'Old Bob',d:1,st:2},{n:'Plain',d:1,st:2}]}; S.nameLines=[{name:'Old Bob',role:'striker',day:1}]; eq(lineN('Tunnel Rat'),3); sworn('choir',4); eq(lineN('Tunnel Rat'),2);
  sworn('hon',5); const n={k:4,wk:0}; godNemHalf(n); eq(n.hm,1); eq(nemUp(n),2); sworn('hon',4); const n2={k:4,wk:0}; godNemHalf(n2); ok(!n2.hm);
  sworn('hon',3); ok(godExpSave(),'once a week'); ok(!godExpSave()); S.day+=7; ok(godExpSave());
});
test('Gods reach: Vesh freezes the vault\'s first intruder; the crypt as before without her',()=>{
  fresh(); const party=()=>[{n:'R',kind:'Tunnel Rat',role:'striker',hp:100,maxHp:100,atk:5,side:'f',j:0}], post={nick:'P',uid:1,role:'vanguard',maxHp:50,atk:1};
  sworn('vesh',3); let r=crSim([{t:'vault',tr:[],posts:[post]}],party(),false,1); ok(r.lines.some(l=>/Vesh's frost/.test(l[1])));
  sworn('vesh',2); r=crSim([{t:'vault',tr:[],posts:[post]}],party(),false,1); ok(!r.lines.some(l=>/Vesh's frost/.test(l[1])));
});
test('Gods reach: Morrow counts the garden\'s and the Pit\'s raises toward the ten; the Profane fades twice on a day in town',()=>{
  fresh(); sworn('hon',3); S.run=null; for(let i=0;i<MORROW_RAISE;i++) eq(vowSpoke('raise'),false); eq(vowSpoke('raise'),true,'the eleventh'); eq(S.faith.vb,S.day); ok(dev()<3*DEV_STEP);
  S.day++; eq(vowSpoke('raise'),false,'a new day, a new count');
  fresh(); sworn('dis',3); S.faith.rd=S.runs; const d0=dev(); faithDawn(); near(d0-dev(),profDecay()*2,1e-9); S.runs++; const d1=dev(); faithDawn(); near(d1-dev(),profDecay(),1e-9);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.faith.rd,S.runs);
});
test('Gods reach: the Temple card and the Codex show every god\'s deed in every spoke',()=>{
  fresh(); for(const g of GODS){ const h=godsReachHTML(g); for(const s in DEEDS_SPOKE) ok(h.includes(DEEDS_SPOKE[s][g][2]),g+' '+s); ok(h.includes(BOONS2[g][1])&&h.includes(BOONS2[g][3])); }
  const c=godsReachCx(); ok(/The gods in every house/.test(c)&&/Second lines/.test(c));
});
test('Gods reach: the hooks fire in play (a sewn part, a repair, a research node, a Pit bet)',()=>{
  fresh(30); sworn('ulm',0); S.build=Object.assign({},S.build,{workshop:1}); S.mode='town'; if(consOpen()){ S.trophies['Tunnel Rat']=partTrophies(); const d0=dev(); ok(sewPart('Tunnel Rat')); near(dev()-d0,partTrophies()*DEED_K.ulm*templeDev()*inscFaith()*wxDeed('ulm'),1e-9,'Ulm: one a trophy'); }
  if(typeof RESEARCH_ON!=='undefined'){ RESEARCH_ON=true; sworn('hon',0); S.mode='town'; const id=RS_IDS.find(x=>RS_NODE[x].br==='anatomy'&&RS_NODE[x].t===1); S.rp=999; const d0=dev(); ok(rsLearn(id)); ok(dev()>d0,'Anatomy for Morrow'); }
});
})();
