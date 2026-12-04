// Finish the cuts, R37 PR A (src/game-cuts.js): the War table's kit intel, expeditions at a cleared difficulty and to Vane
// Abbey, the weekly dive's second attempt, releasing a body as a spirit, and honouring that teaches the apprentices.
(function(){
const {test,ok,eq,near,fresh,mkMinion,corpse,raiseScene}=window.LOTD_T;
const clr=n=>{ S.ti=S.ti||{}; S.ti.clr={}; for(let i=0;i<n;i++) S.ti.clr[i]=1; };

test('Cuts: the War table names the target\'s two kits and their answers; an answering role adds 3% to the Fight',()=>{
  fresh(20); clr(3); const di=0; DUNGEONS[di].mobs.forEach(m=>{ S.kills[m[0]]=1; }); const ks=cutKits(di); ok(ks.length>=1&&ks.length<=2); ok(ks.every(k=>KITS[k]));
  const ans=KIT_ANSWER[ks[0]], other=Object.keys(ROLES).find(r=>!ks.some(k=>KIT_ANSWER[k]===r));
  const a=mkMinion({role:ans}), b=mkMinion({role:other}); eq(cutAnsK([a],{k:'gate',di}),CUT_ANS); eq(cutAnsK([b],{k:'gate',di}),0); eq(cutAnsK([a],{k:'band',di:5}),0);
  const p1=expOdds([a],{k:'gate',di},{}).fight; CUTS_ON=false; const p0=expOdds([a],{k:'gate',di},{}).fight; CUTS_ON=true; ok(p1>=p0); ok(/exp-intel/.test(cutIntelHTML({k:'gate',di},[a]))&&/Fight \+3%/.test(cutIntelHTML({k:'gate',di},[a])));
  S.kills={}; eq(cutKits(di).length,0,'an unmet kind tells nothing');
});
test('Cuts: a gate at a cleared difficulty is a target, harder and better paid; it keeps its difficulty through a save',()=>{
  fresh(30); clr(3); S.heatMax={1:2}; const T=expTargets(); ok(T.some(t=>t.k==='gate'&&t.di===1&&t.h===2)); ok(!T.some(t=>t.di===1&&t.h===3)); ok(!T.some(t=>t.di===0&&t.h));
  near(cutHeatOdds(.5,{k:'gate',di:1,h:1}),(1/HEAT[1].foe)/(1+1/HEAT[1].foe),1e-9); eq(cutHeatPay({k:'gate',h:2}),HEAT[2].gold); ok(/\(Brutal\)|\(Hard\)/.test(tName({k:'gate',di:1,h:2})));
  ok(tKey({k:'gate',di:1,h:2})!==tKey({k:'gate',di:1}));
  const o=expOrderFix({t:{k:'gate',di:1,h:2},nights:1}); eq(o.t.h,2); const x=expFix({t:{k:'gate',di:1,h:2},nights:1,night:0}); eq(x.t.h,2);
  CUTS_ON=false; try{ ok(!expTargets().some(t=>t.h)); } finally { CUTS_ON=true; }
});
test('Cuts: Vane Abbey is a three-night target once it opens, paying its trophies and sometimes the Regalia',()=>{
  fresh(40); clr(6); ok(!expTargets().some(t=>t.k==='abbey')); abbeyState().open=1; const t=expTargets().find(x=>x.k==='abbey'); ok(t); eq(expNights('abbey',0)[0],CUT_ABBEY_NIGHTS); eq(tName(t),'Vane Abbey');
  let reg=0; for(let i=0;i<200;i++){ const sp=expSpoils({t,units:[]},1); ok(sp.g>0); ok(Object.keys(sp.tro).length>0); if(sp.items.length) reg++; } ok(reg>0&&reg<40,'about 5%: '+reg);
});
test('Cuts: once a week, 5 shards buy a second weekly dive the same day',()=>{
  fresh(40); clr(6); S.mode='town'; S.rift={best:30,shards:12}; if(!riftOpen()) return; eq(cutWeekBtn(),''); ok(startWeek()); S.run=null; S.mode='town'; ok(!weekReady());
  ok(/data-a="wagain"/.test(cutWeekBtn())); ok(cutWeekAgain()); eq(riftShards(),12-CUT_WK_SHARDS); ok(weekReady()); ok(startWeek()); S.run=null; S.mode='town'; ok(!cutWeekAgain(),'once a week'); eq(cutWeekBtn(),'');
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.rift.wk.x,1);
});
test('Cuts: a body released goes to the lantern as a spirit (or the Spirit Ledger), and is spent',()=>{
  fresh(10); SPIRIT_ON=true; const n=Object.keys(KIT_OF).find(k=>!spiritBoss(k)); const c=corpse({name:n,base:n}); const r=raiseScene([c],10); r.lantern=[];
  ok(/data-a="release"/.test(cutRelBtn(c))); ok(cutRelease(c.id)); eq(c.result,'released'); ok(c.tried); eq(r.lantern.length,1); ok(!cutRelease(c.id),'spent');
  const d=corpse({name:n,base:n}); r.corpses.push(d); r.lantern=new Array(lanternCap()).fill(r.lantern[0]); S.spirits={}; ok(cutRelease(d.id)); eq(Object.values(S.spirits).reduce((a,b)=>a+b,0),1,'banked when the lantern is full');
});
test('Cuts: honouring a name gives every apprentice a quarter level and +2 loyalty',()=>{
  fresh(30); if(typeof apprL!=='function') return; S.appr=[{n:'Ada',lvl:5,xp:0,loy:50,t:'bookish',p:''}]; S.mode='town';
  S.memorial=[{nick:'Old',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:1,tr:[],role:'striker',day:1}]; S.gold=1e6; ok(honour(0)); eq(S.appr[0].loy,52); eq(S.appr[0].xp,Math.round(apprNeed(5)*CUT_HON_LV));
});
test('Cuts B: the hero\'s figure wears up to three scars by kind; the plain figure and the off-switch wear none',()=>{
  fresh(10); S.player.scars=[]; eq(cutScarArt(),''); S.player.scars=[{k:'burned',deep:0,rit:0,day:1},{k:'decreed',deep:0,rit:0,day:1},{k:'cut',deep:0,rit:0,day:1},{k:'seared',deep:0,rit:0,day:1}];
  const h=cutScarArt(); ok(h.includes(CUT_SCAR_ART.burn)&&h.includes(CUT_SCAR_ART.brand)&&h.includes(CUT_SCAR_ART.slash)); eq(h.split('<ellipse').length,2,'one burn mark');
  ok(heroArt({}).includes(CUT_SCAR_ART.burn)); ok(!heroArt({plain:1}).includes(CUT_SCAR_ART.burn)); CUTS_ON=false; try{ eq(cutScarArt(),''); } finally { CUTS_ON=true; }
});
test('Cuts B: the day\'s weather tints the stage and the map, and stills with calm effects',()=>{
  fresh(10); if(typeof WX_ON==='undefined') return; WX_ON=true; let d=0; for(;d<400&&wxOf(d)==='clear';d++); S.day=d; const w=wxNow(); ok(w!=='clear');
  ok(cutWxCls().includes(' wx-'+w)); const c=VIEW.calm; VIEW.calm=true; try{ ok(/wx-still/.test(cutWxCls())); } finally { VIEW.calm=c; }
  let e=0; for(;e<400&&wxOf(e)!=='clear';e++); S.day=e; eq(cutWxCls(),''); WX_ON=false; S.day=d; eq(cutWxCls(),''); WX_ON=true;
});
test('Cuts B: Act I reads twice in a Quiet Valley cycle, and the rival speaks in the last entry',()=>{
  fresh(10); const st=STORY_BY.intro; ok(!/lore-2/.test(storyM(st))); S.cycle='quiet'; ok(storyM(st).includes(CUT_SECOND.intro)); ok(!/lore-2/.test(storyM(STORY_BY.t25||{id:'x',act:3,m:'m'})));
  S.cycle=null; const g6={act:6,id:'g6',m:'The end.'}; S.rival=S.rival||{}; S.rival.name='Corvin'; eq(cutRivalVoice(),''); ok(!/lore-2/.test(storyM(g6)));
  S.ti=S.ti||{}; S.ti.rivalEnded=1; ok(/Write me down properly/.test(storyM(g6))); S.ti.rivalSpared=1; ok(/You let me live/.test(cutRivalVoice())); S.rival.succ={gone:5}; ok(/Only one of us kept the dead/.test(cutRivalVoice()));
  Object.keys(CUT_SECOND).forEach(k=>ok(STORY_BY[k]&&STORY_BY[k].act===1,k+' is an Act I passage'));
});
test('Cuts B: a rewritten gate\'s boss leaves a written-over page; Paid in Full has a banner',()=>{
  fresh(20); const p=S.pages|0; const r={events:[],di:0}; ok(cutRwPage(r)||(S.pages|0)>=LORE_PAGES.length); if((S.pages|0)<=LORE_PAGES.length) eq(S.pages|0,Math.min(LORE_PAGES.length,p+1));
  ok(COS.banner.paid&&COS.banner.paid.name==='Paid in Full');
});
test('Cuts B: dragging a Reserve minion or a trap onto a crypt room posts it or sets it, as the buttons do',()=>{
  fresh(30); if(typeof crSt!=='function') return; ok(!cutDrop('crpost:1','x'),'no room'); ok(!cutDrop('nope:1',0)); S.mode='town';
  const trap=Object.keys(CR_TRAP)[0]; S.gold=1e6; S.dust=1e4; S.build.crypt=1; ok(cryptOpen()); const n=crSt().rooms[0].tr.length; ok(cutDrop('crtrap:'+trap,0)); eq(crSt().rooms[0].tr.length,n+1);
});
})();
