// The hero's marks, R44 (src/game-marks.js): nemesis scars healed by revenge, Pit scars, corruption bands in the spokes,
// forms outside combat, runes from new sources and duplicates into research points, and the save.
(function(){
const {test,ok,eq,near,fresh,mkMinion,fix}=window.LOTD_T;
const phyl=c=>{ PHYL_ON=true; S.player.corr=c; };
const form=(k,st)=>{ PHYL_ON=true; S.player.phyl=S.player.phyl||{cr:0}; S.player.form={k,st}; };

test('Marks: a nemesis\'s scar is named for it, and its bane goes when the nemesis falls (only that one)',()=>{
  fresh(20); SCAR_ON=true; const r={blow:{n:'Gutter-Tooth'},enemies:[{name:'Gutter-Tooth',nem:41}]}; const x=mkScarNem(r,'hunted'); eq(x.nem,41); eq(x.nn,'Gutter-Tooth'); eq(mkScarNem(r,'battered'),null);
  S.player.scars=[Object.assign({k:'hunted',deep:0,rit:0,day:1},x)]; eq(scarName(S.player.scars[0]),'Gutter-Tooth\'s Bite'); ok(scarSide(S.player.scars[0],'bane').length>0);
  mkNemScarHeal({id:7,name:'Other'},null); ok(!S.player.scars[0].av,'another nemesis');
  mkNemScarHeal({id:41,name:'Gutter-Tooth'},null); eq(S.player.scars[0].av,1); eq(scarSide(S.player.scars[0],'bane').length,0); ok(scarSide(S.player.scars[0],'boon').length>0);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.player.scars[0].nem,41); eq(o.player.scars[0].av,1); eq(o.player.scars[0].nn,'Gutter-Tooth');
  MARKS_ON=false; try{ eq(mkScarNem(r,'hunted'),null); } finally { MARKS_ON=true; }
});
test('Marks: a fighter that falls in a bout carries a Pit scar (-5% HP, +10% damage), once, never a construct',()=>{
  fresh(20); const m=mkMinion({lvl:10}); S.reserve=[m]; S.army=S.army.filter(x=>x!==m); const hp0=m.maxHp, at0=m.atk;
  mkPitScars({mine:[{uid:m.uid,hp:0}]},[m.uid]); eq(m.pitScar,1); ok(m.maxHp<hp0&&m.atk>at0,'hp '+hp0+'→'+m.maxHp+', atk '+at0+'→'+m.atk);
  eq(mkPitScarK(m,'atk'),1.1); eq(mkPitScarK(m,'hp'),.95); mkPitScars({mine:[{uid:m.uid,hp:5}]},[m.uid]); eq(T_('mkPitScars'),1);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.reserve[0].pitScar,1);
});
test('Marks: each corruption band reaches its spoke from its band up, and not below',()=>{
  fresh(20); phyl(20); eq(mkPitFear(),1); eq(mkSpirit(),0); eq(mkCryptGap(),0); eq(mkHaul(),1);
  const a={t:'devout',loy:50}, b={t:'cruel',loy:50}; S.day=8; mkApprWeek(a); eq(a.loy,50,'Clean: nothing');
  phyl(30); mkApprWeek(a); mkApprWeek(b); eq(a.loy,49); eq(b.loy,51); S.day=9; mkApprWeek(a); eq(a.loy,49,'once a week');
  phyl(55); near(mkPitFear(),.95,1e-9); near(mkTourGold(),.75,1e-9); near(mkSpirit(),.05,1e-9); eq(mkCryptGap(),0);
  phyl(80); eq(mkCryptGap(),1); near(mkHaul(),1.1,1e-9); const n={k:1}; mkNamedArch(n); ok(!n.arch);
  phyl(100); mkNamedArch(n); eq(n.arch,1); PHYL_ON=false; eq(mkHaul(),1);
});
test('Marks: each form changes its place outside combat, at its stage, only in that form',()=>{
  fresh(20); eq(mkTrapK(),1); form('lich',1); eq(mkTrapK(),MK_LICH_TRAP); eq(mkStudy(),0); form('lich',2); eq(mkStudy(),1);
  form('blood',1); eq(mkLeech(),MK_BLOOD_LEECH); eq(mkTrapK(),1); form('colossus',1); eq(mkConsG(),MK_COLOSSUS_G);
  form('saint',1); ok(!mkSaintLine()); S.appr=[{n:'A',loy:10,t:'bookish'}]; S.mode='town'; mkSaintDay(); eq(S.appr[0].loy,11); form('saint',2); ok(mkSaintLine());
  form('herald',1); S.garden=[{c:{name:'Tunnel Rat'},d:10,f:{}}]; mkHeraldDawn(); eq(S.garden[0].d,9); form('lich',1); mkHeraldDawn(); eq(S.garden[0].d,9);
  const mine=[{n:'a',side:'p',j:0,role:'vanguard',hp:500,maxHp:1000,atk:50}], foes=[{n:'b',side:'f',j:0,role:'vanguard',hp:2000,maxHp:2000,atk:1}];
  form('blood',1); const r=pitSim(mine,foes,'',3); ok(r.mine[0].hp>500,'drinks: '+r.mine[0].hp);
});
test('Marks: runes from the tournament, the delvers and arch-nemeses; a duplicate becomes research points at the Library',()=>{
  fresh(30); S.runes=[]; mkRuneGift(null,'test',1); eq(S.runes.length,1); eq(T_('mkRunes'),1);
  S.runes=RUNE_IDS.slice(); const d0=S.dust||0; RESEARCH_ON=true; S.build=Object.assign({},S.build,{library:1}); const rp0=S.rp|0; mkRuneGift(null,'dup',2); eq((S.rp|0)-rp0,MK_RUNE_RP); eq(S.dust||0,d0);
  ok(mkRuneTo('dust')); mkRuneGift(null,'dup',3); eq((S.dust||0)-d0,RUNE_DUST); eq(normalizeSave(JSON.parse(JSON.stringify(S))).runeTo,'dust'); ok(mkRuneTo('rp')); ok(!('runeTo' in S)); ok(!mkRuneTo('x'));
  S.mode='town'; ok(/data-a="runeto"/.test(mkRuneBtn()));
});
test('Marks: the Codex lists the marks, in Turkish too',()=>{
  fresh(); const h=mkCxHTML(); ok(/A nemesis's scar/.test(h)&&/Plague Herald/.test(h));
  VIEW.lang='tr'; try{ ok(trText('The hero\'s marks in the valley')!=='The hero\'s marks in the valley'); ok(trText('Gutter-Tooth\'s Bite')!=='Gutter-Tooth\'s Bite'); } finally { VIEW.lang='en'; }
});
})();
