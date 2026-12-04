// The deep places open outward, R45 (src/game-deep.js): fold doors and deep dives, sigil research points, the Tower's
// milestones, climbs and parts, Trials at par, the abbey's crossed-out name, the Hunger beaten and the Regalia, and the save.
(function(){
const {test,ok,eq,near,fresh,mkMinion}=window.LOTD_T;
const clr=n=>{ S.ti=S.ti||{}; S.ti.clr={}; for(let i=0;i<n;i++) S.ti.clr[i]=1; };

test('Deep places: a new weekly best opens one fold door for 3 days; clearing that gate pays a shard and a Riftborn piece, once',()=>{
  fresh(40); clr(3); const g=dpFoldOpen(30); ok(g>=0&&g<3,'a cleared gate'); eq(T_('dpFolds'),1); ok(dpFold(g)); ok(!dpFold((g+1)%3)); ok(/fold door/.test(dpGateLine(g)));
  const s0=riftShards(), n0=S.inv.length; const r={di:g,events:[]}; ok(dpFoldClear(r)); eq(riftShards()-s0,1); ok(S.inv.length>n0,'a Riftborn piece'); ok(!dpFold(g)); ok(!dpFoldClear(r),'once');
  dpFoldOpen(5); const f=S.dp.fold; S.day=f.until+1; ok(!dpFold(f.g),'gone after 3 days'); eq(dpGateLine(f.g),'');
  fresh(); clr(0); eq(dpFoldOpen(30),null,'no cleared gate, no door');
});
test('Deep places: a dive past 20 tears the sky over Saint Aldric\'s and pays Greyhollow, once a day; sigils pay research points',()=>{
  fresh(40); if(typeof VIL_ON==='undefined') return; VIL_ON=true; const a0=vil('aldric').st, g0=vil('grey').st;
  dpRiftVil({rift:20}); eq(vil('aldric').st,a0,'20 is not past 20'); dpRiftVil({rift:21}); eq(vil('aldric').st,a0+DP_RIFT_ALD); eq(vil('grey').st,g0+DP_RIFT_GREY); dpRiftVil({rift:30}); eq(vil('grey').st,g0+DP_RIFT_GREY,'once a day');
  RESEARCH_ON=true; S.rift={best:0}; delete S.dp.sg; eq(dpSigils(),0,'the first call counts'); const rp=S.rp|0; S.rift.best=SIGIL_AT; ok(sigOpenN()>0); dpSigils(); eq((S.rp|0)-rp,DP_SIG_RP*sigOpenN()); eq(dpSigils(),0);
});
test('Deep places: milestone floors pay the costliest upkeep for a week; apprentices climb toward the key; deep climbers sew Tower parts at the Throne\'s tier',()=>{
  fresh(40); eq(dpUpKey(),null); dpTowerMile(24,26); eq(T_('dpMile'),1); dpTowerMile(26,27); eq(T_('dpMile'),1,'once'); S.build=Object.assign({},S.build,{library:1,forge:1});
  const k=dpUpKey(); ok(!k||Object.keys(BUILD).every(b=>upkeepOf(b)<=upkeepOf(k))); S.day+=DP_UP_DAYS+1; eq(dpUpKey(),null);
  S.tower={best:80}; eq(dpClimbF(),0); dpClimb(); eq(dpClimbF(),5); dpClimb(); dpClimb(); eq(dpClimbF(),DP_CLIMB_MAX); S.tower.best=80; ok(ABBEY_KEYS.deep.parts()[1][1],'80 + 10 climbed = 90');
  const t=TW_MOBS[0][0]; eq(kindInfo(t).g,5); S.tower.best=50; eq(kindInfo(t).g,4); DEEP_ON=false; try{ S.tower.best=99; eq(kindInfo(t).g,4); eq(dpClimbF(),0); } finally { DEEP_ON=true; }
});
test('Deep places: a Trial at par pays its nearest village and guides the week\'s expeditions and studies to its gate',()=>{
  fresh(40); clr(6); eq(dpParDi(),-1); const di=2; S.trials={cur:{w:trialWeek(),di,tier:0,mods:[]},day:0,log:[{w:trialWeek(),di,t:0,s:6,day:S.day,paid:1,hp:1}],best:null};
  eq(dpParDi(),di); near(dpExpK({k:'gate',di}),DP_PAR_EXP,1e-9); eq(dpExpK({k:'gate',di:1}),0); eq(dpStudyK(DUNGEONS[di].mobs[0][0]),2); eq(dpStudyK('Nobody'),1);
  if(typeof VIL_ON!=='undefined'){ VIL_ON=true; const v=dpNearVil(di); ok(VILLAGES[v]); const s0=vil(v).st; const r={di,events:[]}; dpParVil(r); eq(vil(v).st,s0+DP_PAR_STAND); ok(r.events.length); }
  S.trials.log[0].hp=0; eq(dpParDi(),-1,'no par this week');
});
test('Deep places: the crossed-out name is Unwritten in the Memorial with a double ancestor; the Hunger beaten once a cycle; the Regalia',()=>{
  fresh(40); const m=mkMinion({lvl:20,stage:2}); m.nick='Quill'; ok(dpUnwritten(m)); const e=S.memorial[0]; eq(e.nick,'Quill'); eq(e.uw,1); eq(e.hs,1); eq(memWhere(e),'Unwritten in Vane Abbey');
  ok(lineCan(m)); ok(lineOf(lineKind(m)).some(x=>x.n==='Quill'&&x.dbl));
  const t0=siegeTier(); const r={di:ABBEY,events:[]}; dpHunger(r); eq(S.dp.hs,1); ok(r.events.length); if(STIERS_ON) eq(siegeTier(),Math.max(1,t0-1)); dpHunger({di:ABBEY,events:[]}); eq(T_('dpHunger'),1,'once a cycle');
  dpSiegeDone(); ok(!S.dp.hs); eq(siegeTier(),t0); dpHunger({di:2}); eq(T_('dpHunger'),1);
  eq(dpRegRP(),0); const ids=Object.values(ITEM).filter(d=>d.set===ABBEY).filter((d,i,A)=>A.findIndex(x=>x.slot===d.slot)===i).slice(0,3); if(ids.length===3){ S.equip={}; ids.forEach(d=>{ S.equip[d.slot]={id:d.id,uid:++S.uid}; }); eq(setCount(ABBEY),3); eq(dpRegRP(),DP_REG_RP); }
});
test('Deep places: the save keeps S.dp and the Unwritten tag, and drops what is bad',()=>{
  fresh(40); S.dp={fold:{g:1,until:S.day+2,d:30},up:S.day+3,cl:4,sg:3,rv:S.day,hn:1,hs:1,junk:5}; S.memorial=[{nick:'Q',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1,uw:1,hs:1}];
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.dp.fold.g,1); eq(o.dp.cl,4); eq(o.dp.hn,1); ok(!('junk' in o.dp)); eq(o.memorial[0].uw,1);
  S.dp={fold:{g:99,until:1,d:1},cl:99}; const p=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!p.dp.fold); eq(p.dp.cl,DP_CLIMB_MAX); S.dp=[1]; ok(!('dp' in normalizeSave(JSON.parse(JSON.stringify(S)))));
});
test('Deep places: the Codex lists them, in Turkish too',()=>{
  fresh(); const h=dpCxHTML(); ok(/Fold doors/.test(h)&&/Unwritten/.test(h));
  VIEW.lang='tr'; try{ ok(trText('The Rift leaks: a fold door opens in the Sunken Crypt until day 12. Clear the gate to pass through it.')!=='The Rift leaks: a fold door opens in the Sunken Crypt until day 12. Clear the gate to pass through it.'); ok(trText('Unwritten in Vane Abbey')!=='Unwritten in Vane Abbey'); } finally { VIEW.lang='en'; }
});
})();
