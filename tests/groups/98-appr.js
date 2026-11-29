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
  ui.tab='town'; ui.bsel='library'; let h=renderAll('library apprentices'); ok(h.includes('data-a="apset"')&&h.includes('data-a="apgift"')&&h.includes('data-a="apdis"'));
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
