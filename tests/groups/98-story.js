// A minion's story, R35 (src/game-story.js): the origins, the writers once each, milestones and folding, the headstone,
// the six bloodline links, kills from everywhere, the Shaping view, the save and its size, and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,corpse,raiseScene,fix,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const codes=m=>(m.sty||[]).map(e=>e[1]);
const line=(k,n,o)=>{ S.lines=S.lines||{}; S.lines[k]=[]; for(let i=0;i<n;i++) S.lines[k].push(Object.assign({n:'Anc'+i,d:1,st:2},o||{})); };
test('Story: each creation path writes one origin entry with the right code',()=>{
  fresh(20); const c=corpse({cd:'rot'}); const r=raiseScene([c],200); r.di=1; fix(0); tryRaise(c.id); const m=S.army[S.army.length-1]; eq(codes(m).join(),'rs'); eq(m.sty[0][2],1); eq(m.sty[0][3],'rot'); ok(/^Raised in the .+, its body rotten$/.test(stLine(m.sty[0])));
  const u=corpse({cd:'undone'}); raiseScene([u],200); fix(0); tryRaise(u.id); eq(codes(S.army[S.army.length-1]).join(),'ru');
  const v=corpse({recl:1}); raiseScene([v],200); fix(0); tryRaise(v.id); eq(codes(S.army[S.army.length-1]).join(),'rr');
  S.mode='town'; S.run=null; mapSt(); S.map.bodies=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:1,hf:1,af:1,boss:false,elite:false},s:'cr'}]; fix(0); const n0=S.army.length+(S.reserve||[]).length; siteRaise(0);
  const got=S.army.concat(S.reserve||[]).filter(x=>codes(x)[0]==='rv'); ok(S.army.length+(S.reserve||[]).length>n0); eq(got.length,1); eq(got[0].sty[0][2],'cr'); eq(ST_FROM,null);
  const w={uid:++S.uid,nick:'Work',traits:[],cons:{}}; stAdd(w,'rs','ws'); eq(stLine(w.sty[0]),'Built in the Workshop');
  ok(!stAdd({uid:1,thrall:true,nick:'T'},'rs',0),'a thrall keeps no story'); fix(null);
});
test('Story: the writers add their entries; milestones at 1, 5, 10, 20',()=>{
  fresh(30); const m=mkMinion({lvl:30,lvl0:1}); checkEvolve(m); ok(codes(m).filter(c=>c==='ev').length>=2,'stages'); ok(/^Became /.test(stLine(m.sty.find(e=>e[1]==='ev'))));
  const k=markOpts(m)[0]; if(k){ chooseMark(m.uid,k); ok(codes(m).includes('mk')); }
  for(let i=1;i<=20;i++) stMilestone(m,'cr','robbers'); eq(m.sty.filter(e=>e[1]==='cr').map(e=>e[2]).join(),'1,5,10,20'); eq(m.styC.cr,20); ok(/\(10th night\)$/.test(stLine(m.sty.find(e=>e[1]==='cr'&&e[2]===10))));
  m.kills=99; stKill(m,'cr',1); eq(m.kills,100); ok(m.nl,'a name line from the crypt'); ok(codes(m).includes('nm'));
  STORY_ON=false; const n=m.sty.length; stAdd(m,'bd','X'); stKill(m,'cr',5); eq(m.sty.length,n); eq(m.kills,100); STORY_ON=true;
});
test('Story: folding keeps the origin, stages, the name line and the fall; styN counts the rest',()=>{
  fresh(10); const m=mkMinion({}); stAdd(m,'rs',0); stAdd(m,'ev',1); stAdd(m,'nm',100); for(let i=0;i<30;i++) stAdd(m,'bd','B'+i); stAdd(m,'fl','Pale Herald',2);
  eq(m.sty.length,ST_MAX); ok(['rs','ev','nm','fl'].every(c=>codes(m).includes(c))); eq(m.styN,10); eq(m.sty[m.sty.length-1][1],'fl'); eq(stLine(m.sty[m.sty.length-1]),'Fell in the '+DUNGEONS[2].name+' to Pale Herald');
});
test('Story: a headstone keeps five entries and its line; a retired minion gets rt',()=>{
  fresh(20); line('Tunnel Rat',3); const m=mkMinion({stage:2}); for(let i=0;i<8;i++) stAdd(m,'bd','B'+i); S.run={dby:{[m.uid]:'Pale Herald'},di:1,log:[]}; S.mode='battle';
  const e=memorialize(m,{g:1}); eq(e.st5.length,5); eq(e.st5[4][1],'fl'); eq(e.st5[4][2],'Pale Herald'); ok(e.ln>=3); eq(S.run.stF[0],m.nick); ok(/Pale Herald/.test(stFellHTML(S.run)));
  ok(/Fell in the .+ to Pale Herald/.test(stHeadHTML(e))); S.run=null; S.mode='town';
  const y=mkMinion({stage:2,nick:'Yard'}); const e2=memorialize(y,{ret:1}); eq(e2.st5[e2.st5.length-1][1],'rt');
});
test('Story: each bloodline link fires at its threshold and not below',()=>{
  fresh(30); const p={c:{name:'Tunnel Rat',base:'Tunnel Rat'},d:S.day,f:{}}; line('Tunnel Rat',2); eq(stGardenDay(p),0); line('Tunnel Rat',3); eq(stGardenDay(p),1);
  const m=mkMinion({}); line('Tunnel Rat',4,{t:'venom'}); eq(stPitTr({tr:''},m).tr,''); line('Tunnel Rat',5,{t:'venom'}); const u=stPitTr({tr:''},m); eq(u.tr,'venom'); eq(u.trK,ST_LINE_PIT_K); eq(stPitTr({tr:'stalwart'},m).tr,'stalwart','its own trait first');
  const a=mkMinion({nick:'Kin2'}); eq(stFamK([m],m),1); near(stFamK([m,a],m),1+ST_LINE_CRYPT); S.lines={}; eq(stFamK([m,a],m),1,'no line, no family');
  const ap={n:'Ilse',loy:50,army:[]}; line('Tunnel Rat',4); stApprGive(ap,m); eq(ap.loy,50); line('Tunnel Rat',5); stApprGive(ap,m); eq(ap.loy,50+ST_LINE_APPR_LOY); stApprGive(ap,m); eq(ap.loy,50+ST_LINE_APPR_LOY,'once');
  S.lines={'Tunnel Rat':[{n:'Bones',d:1,st:2}]}; S.memorial=[{nick:'Bones',kind:'Tunnel Rat',name:'Tunnel Rat',st:2,tr:[],day:1}]; const k=mkMinion({nick:'Killer'}); const n0=lineN('Tunnel Rat');
  stAvenged({name:'Ashmouth',v:[{n:'Bones',d:1}]},k); eq(lineN('Tunnel Rat'),n0+1,'the victim counts twice'); ok(codes(k).includes('na'));
  line('Tunnel Rat',3,{t:'venom'}); ok(/best ancestor Anc0 \(Venomous\)/.test(lineBestTxt('Tunnel Rat')));
  function near(a,b){ ok(Math.abs(a-b)<1e-9,a+' vs '+b); }
});
test('Story: kills from every source, the Pit at half; m.kills equals the split\'s sum',()=>{
  fresh(20); const m=mkMinion({}); S.run={siege:0,log:[]}; minionKill(m,{}); S.run.siege=1; minionKill(m,{}); S.run=null; stKill(m,'cr',3); stKill(m,'ex',2);
  const res={won:true,mine:[{n:m.nick,uid:m.uid}],foes:[{n:'F1'},{n:'F2'},{n:'F3'}],log:[[1,m.nick,'hits','F1',9],[1,'F1','falls'],[2,m.nick,'crits','F2',9],[2,'F2','falls'],[3,m.nick,'hits','F3',9],[3,'F3','falls']]};
  stPitAfter({k:'ladder',i:0},res,[m.uid]); eq(m.kl.pit,2,'three kills, half rounded'); eq(canon(m.kl),canon({g:1,sg:1,cr:3,ex:2,pit:2})); eq(m.kills,stKlSum(m)); ok(codes(m).includes('pw')); eq(m.sty.find(e=>e[1]==='pw')[2],PIT_CHAMPS[0][0]);
  stPitAfter({k:'ladder',i:1},res,[m.uid]); eq(codes(m).filter(c=>c==='pw').length,1,'the first win only');
  const x={t:{k:'gate',di:1},units:[m,mkMinion({nick:'Sq'})],won:2}; stExpHome(x); eq(m.kl.ex,2+3); ok(codes(m).includes('ex'));
});
test('Story: the crypt counts each post\'s kills and a repelled night; the walls count a siege held',()=>{
  fresh(20); const m=mkMinion({}); S.army=S.army.filter(x=>x!==m); S.reserve=[m]; const rooms=[{t:'hall',tr:[],posts:[m]}];
  stCryptNight({won:true,ks:{[m.uid]:4}},rooms,'robbers'); eq(m.kl.cr,4); eq(m.styC.cr,1); ok(/grave robbers \(1st night\)/.test(stLine(m.sty.find(e=>e[1]==='cr'))));
  const party=[{n:'A',role:'striker',hp:1,maxHp:1,atk:1,side:'f'}], out=crSim([{t:'hall',tr:[],posts:[m]}],party,false,7); ok(out.won); eq(out.ks[m.uid],1,'the post that dealt the blow');
  const g=mkMinion({}); S.run={siege:1,tier:3}; stSiegeHeld(); S.run=null; eq(g.sty.find(e=>e[1]==='sg')[3],3);
});
test('Story: the card\'s Story and Shaping views; an old minion\'s default',()=>{
  fresh(30); const m=mkMinion({traits:['venom']}); stAdd(m,'rs',1); m.kills=7; m.kl={g:5};
  const h=stStoryHTML(m); ok(/Raised in the/.test(h)); ok(/gates 5, before the Ledger counted 2/.test(h));
  const s=stShapeHTML(m); for(const r of ['Traits','Mark','Specialization','Charm','Line']) ok(s.includes('<b>'+r+'</b>'),'row '+r); ok(/Venomous \(raised in the/.test(s),s);   /* the Dec 4 hunt: "raised in the ...", not "from raised in the ..." */
  const o=mkMinion({}); ok(/Raised before the Ledger kept stories/.test(stStoryHTML(o)));
  ui.tab='army'; ui.mdet=m.uid; ui.mtab='story'; ok(/st-story/.test(minionCard(m,true))); ui.mtab='shape'; ok(/st-shape/.test(minionCard(m,true))); ACTIONS.mtab('shape'); eq(ui.mtab,null); ACTIONS.mdet(String(m.uid)); eq(ui.mtab,null);
  ok(/A minion's story/.test(stCodexHTML()));
  STORY_ON=false; ok(/no stories/.test(stStoryHTML(m))); STORY_ON=true;
});
test('Story: the save keeps the record and repairs it; the size budget holds',()=>{
  fresh(30); const m=mkMinion({}); stAdd(m,'rs',1,'rot'); stAdd(m,'fu','<b>x</b>'); m.styN=3; m.styC={cr:5,zz:2}; m.kl={g:4,pit:2,bad:9}; m.kills=1; m.sty.push(['x','nope']);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))), q=g.army.find(x=>x.uid===m.uid); eq(q.sty.length,2); eq(q.sty[1][2],'bx/b'); eq(q.styN,3); eq(canon(q.styC),canon({cr:5})); eq(canon(q.kl),canon({g:4,pit:2})); eq(q.kills,6,'at least the split');
  const e=memorialize(mkMinion({nick:'Gone'}),{g:1}); const g2=normalizeSave(JSON.parse(JSON.stringify(S))); eq(canon(g2.memorial[0].st5),canon(e.st5));
  const g3=normalizeSave(JSON.parse(JSON.stringify(g2))); eq(JSON.stringify(g3.army),JSON.stringify(g2.army),'stable');
  const base=JSON.stringify(S).length; const A=[]; for(let i=0;i<60;i++){ const x={uid:++S.uid,nick:'Long name '+i,traits:[]}; for(let j=0;j<30;j++) stAdd(x,['bd','fu','cr','pw','ex'][j%5],'Somebody Long',j); x.kl={g:99,pit:9,cr:20,sg:30,ex:5}; A.push(x); }
  const M=[]; for(let i=0;i<200;i++) M.push({st5:A[0].sty.slice(-5),ln:8});
  ok(JSON.stringify(A).length+JSON.stringify(M).length-0<60*1024+40*1024,'60 full stories and 200 headstones stay small ('+Math.round((JSON.stringify(A).length+JSON.stringify(M).length)/1024)+' KB)'); ok(base>0);
});
test('Story: every code has a Turkish template',()=>{
  const sample={rs:[1,'rot'],ru:[1],rg:['blood'],rv:['cr','rot'],rp:['Old Gnasher'],rr:['Corvin Hale'],ev:[2],mk:['bulwark'],fu:['Ash'],gr:['Fruit Reaver'],bd:['Gristle'],ch:[Object.keys(KITS)[0]],nm:[100],pw:['Old Gnasher'],pr:['Iron'],pt:[48],cr:[5,'robbers'],ex:[1],nb:['Cinder Jack'],na:['Gutter-Tooth'],sg:[10,3],cp:['ar'],rt:[],fl:['Pale Herald',2],old:[]};
  for(const c of Object.keys(ST_CODES)){ ok(sample[c],'a sample for '+c); const s=stLine([1,c].concat(sample[c]||[])); ok(s&&tr(s)!==s,'Turkish: '+s); }
  for(const s of ['Fell in the Rift','Fell to Pale Herald','and 3 more, folded away','Line of 4']) ok(tr(s)!==s,'Turkish: '+s);
});
test('Saves: a master\'s piece from the Tower forge keeps its fourth line through a save',()=>{
  fresh(20); const id=Object.values(ITEM).find(d=>!d.uq&&d.set===5).id, it=addItem(id,[['atk',5],['hp',20],['crit',2],['fdmg',9]].filter(r=>ROLL_KEYS[r[0]]));
  const n=it.ro.length; const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.inv.find(x=>x.u===it.u).ro.length,n);
});
})();
