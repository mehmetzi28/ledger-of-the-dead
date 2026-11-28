// Bloodlines and retirement, R23 PR A (src/game-lines.js): ancestors join on a fall (Elder or older) and on retirement
// (counted twice), the line caps at 8, raised minions inherit (stats, an ancestor's trait, a level, the Elder mark), the save.
(function(){
const {test,ok,eq,fix,fresh,corpse,raiseScene,mkMinion,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const elder=o=>mkMinion(Object.assign({stage:2,lvl:20,traits:['vicious','thick'],marks:['marksman']},o));
const raise=()=>{ const c=corpse(); raiseScene([c],30); fix(0); S.player.mana=1e4; tryRaise(c.id); return S.army[S.army.length-1]; };

test('Lines: an Elder that falls joins its kind\'s line; a younger one or a thrall does not; the cap is 8',()=>{
  fresh(30); S.lines={}; memorialize(mkMinion({stage:1})); eq(lineN('Tunnel Rat'),0,'Greater is too young');
  const m=elder(); memorialize(m); eq(lineN('Tunnel Rat'),1); const a=lineOf('Tunnel Rat')[0]; eq(a.n,m.nick); eq(a.t,'thick','its latest trait'); eq(a.mk,'marksman');
  memorialize(elder({thrall:1})); eq(lineN('Tunnel Rat'),1,'no thralls'); for(let i=0;i<10;i++) memorialize(elder()); eq(lineN('Tunnel Rat'),8); eq(lineOf('Tunnel Rat').length,8); eq(T_('dynasty')>=1,true);
  LINES_ON=false; memorialize(elder({kind:'Grave Beetle',name:'Grave Beetle'})); eq(lineN('Grave Beetle'),0,'off'); LINES_ON=true;
  ok(lineTxt('Tunnel Rat').includes('+15%'));
});
test('Inheritance: +3% a step to +15%, an ancestor\'s trait from 2 (sure from 5), a level more from 5',()=>{
  fresh(30); S.lines={'Tunnel Rat':[{n:'A',d:1,st:2,t:'thick'}]}; let m=raise(); eq(m.lin,1); eq(lineK(m),.03);
  const hp=m.maxHp; delete m.lin; syncMinion(m); ok(m.maxHp<hp,'the line adds HP');
  S.lines={'Tunnel Rat':[1,2,3,4,5].map(i=>({n:'A'+i,d:1,st:2,t:'thick'}))}; m=raise(); eq(m.lin,5); ok(m.traits.includes('thick'),'sure from 5'); eq(m.lvl,2,'a level higher (the body was 1)');
  S.lines={}; m=raise(); ok(m.lin==null,'no line, nothing');
});
test('A line of 8 gives the Elder mark without a choice; retirement at the Charnel Yard counts twice and carves a headstone',()=>{
  fresh(30); const m=mkMinion({lin:8,lvl:1,lvl0:1}); S.lines={'Tunnel Rat':[{n:'A',d:1,st:2,mk:'volley'}]}; m.lvl=12; checkEvolve(m); eq(m.stage,2); eq(canon(m.marks),canon(['volley']));
  fresh(30); S.mode='town'; S.lines={}; S.build=Object.assign({},S.build,{yard:0}); const e=elder(); ok(!retire(e.uid),'needs the Yard'); S.build.yard=1;
  ok(!retire(mkMinion({stage:1}).uid),'Elder or older'); ok(retire(e.uid)); ok(!S.army.includes(e)); eq(lineN('Tunnel Rat'),2,'counts twice'); eq(S.memorial[0].nick,e.nick); eq(S.memorial[0].hs,1); ok(S.memorial[0].ret); eq(T_('retired'),1);
  const f=elder(); ui.tab='town'; ui.bsel='yard'; let h=renderAll('yard retire'); ok(h.includes('data-a="retire"'));
  ACTIONS.retire(String(f.uid)); ok(S.army.includes(f),'two presses'); ACTIONS.retire(String(f.uid)); ok(!S.army.includes(f)); eq(lineN('Tunnel Rat'),4);
  ui.tab='bes'; ui.bes='Tunnel Rat'; S.kills={'Tunnel Rat':30}; h=renderAll('bestiary line'); ok(h.includes('Line of Tunnel Rat'));
  const c=corpse(); raiseScene([c],30); h=renderAll('raise card line'); ok(h.includes('Line of Tunnel Rat'));
  ok(linesCxHTML().includes('Bloodlines')&&linesCxHTML().includes('Tunnel Rat'));
  for(const x of ['Bloodlines','Retirement','Dynasty','Honorable Discharge',lineTxt('Tunnel Rat'),'Retire']) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
test('Save: lines and m.lin survive and are cleaned; nothing is added to an old save',()=>{
  fresh(30); S.lines={}; memorialize(elder()); const m=elder({lin:3}); const j=JSON.parse(JSON.stringify(S)); normalizeSave(j); eq(canon(j.lines),canon(S.lines)); eq(j.army.find(x=>x.uid===m.uid).lin,3);
  const b={army:[{lin:'x'},{lin:20}],reserve:[],lines:{'Tunnel Rat':[{n:'A',t:'nope',mk:'nope',dbl:1},{x:1},5],'Empty':[]}}; lineFix(b); eq(canon(b.lines),canon({'Tunnel Rat':[{n:'A',d:0,st:0,dbl:1}]})); ok(!('lin' in b.army[0])); eq(b.army[1].lin,8);
  const c={army:[],reserve:[]}; lineFix(c); ok(!('lines' in c));
});
})();
