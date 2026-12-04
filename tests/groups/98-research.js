// Necromantic research, R30 (src/game-research.js): research points and their sources, tiers, each node's effect (a table
// test), capstones and titles, New Game+ keeps research, the save, the page, the Codex, Turkish, the off-switch.
(function(){
const {test,ok,eq,near,fresh,foe,arena,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const learn=(...ids)=>{ S.research=Object.assign({},S.research); ids.forEach(id=>{ S.research[id]=1; }); };
test('Research points: study at the Library (a watch), Ledgered pages, torn pages, a second phase, a secret master',()=>{
  fresh(20); S.mode='town'; S.build=Object.assign({},S.build,{library:0}); ok(rsStudyWhy().includes('Library')); S.build.library=1; S.watches=2; const n=rsStudy(); eq(n,RS_SRC.study); eq(S.rp,3); eq(S.watches,1);
  S.build.library=4; eq(rsStudyRP(),RS_SRC.study+2); S.watches=0; eq(rsStudy(),0,'needs a watch');
  const rp=S.rp|0, mr=Math.random; Math.random=()=>0; try{ findPage(Object.keys(PAGE_CHANCE)[0],null); } finally { Math.random=mr; } ok(S.rp===rp+RS_SRC.page||S.pages>=LORE_PAGES.length,'a page');
  const r0=S.rp|0; killLoot(foe({secret:true,name:'The Rootking',base:'The Rootking',boss:true,rankI:4,lvl:40}),{di:4,loot:[],spoils:[],gold:0,troph:{}}); eq(S.rp,r0+RS_SRC.secret,'a secret master');
  RESEARCH_ON=false; try{ eq(rsGain(5),0); } finally { RESEARCH_ON=true; }
});
test('Tiers: tier 1 is open, a higher tier needs two of the tier below in its branch; costs; capstones give titles; The Whole Book',()=>{
  fresh(20); S.mode='town'; S.rp=1000; ok(rsWhy('wind').includes('tier 1')); ok(rsLearn('clean')); ok(rsWhy('wind').includes('tier 1')); ok(rsLearn('sinew')); ok(!rsWhy('wind')); ok(rsLearn('wind')); eq(S.rp,1000-10-15-20);
  ok(rsWhy('clean').includes('Already')); ok(rsWhy('perfect').includes('tier 3')); ok(rsWhy('manalines')==='','another branch is open'); S.rp=5; ok(rsWhy('manalines').includes('points'));
  S.rp=1e4; S.rift={best:0,shards:100}; pitSt().tok=100; S.essence=100; vilAll().salt=6; for(const id of RS_IDS.slice().sort((a,b)=>RS_NODE[a].t-RS_NODE[b].t)) rsLearn(id); ok(RS_IDS.every(rsHas),'every node'); eq(T_('rsAll'),1); eq(T_('rsCap_anatomy'),1);
  checkTitles(); ok(S.ti.got.rs_anatomy&&S.ti.got.rs_occult&&S.ti.got.rs_logistics&&S.ti.got.rs_warfare&&S.ti.got.rs_all,'five titles');
  eq(RS_IDS.length,32); const BRN={anatomy:8,occult:9,logistics:8,warfare:7}; for(const br in RS_BR){ eq(RS_IDS.filter(id=>RS_NODE[id].br===br).length,BRN[br]);   /* R33 added four nodes at tier 2 */ eq(RS_IDS.filter(id=>RS_NODE[id].br===br&&RS_NODE[id].cap).length,1); } for(const id of RS_IDS) eq(RS_NODE[id].ties.length,2,id+' ties two systems');
});
test('Each node does what it says',()=>{
  fresh(30); S.mode='town'; const P=S.player;
  const tab=[
    ['clean',()=>rsRaise(),0,3],['perfect',()=>rsRaiseMax(),0,5],['sinew',()=>rsFuse(),0,1],['wind',()=>ascBind(),BIND_HP,BIND_HP+.1],['manalines',()=>rsStrikeMana(),0,1],
    ['ledgerm',()=>xb('manap'),xb('manap'),xb('manap')+5],['corr',()=>rsCorr(10),10,8],['weights',()=>rsSiph(),1,1.1],['grammar',()=>rsSkill(),1,1.05],['wardmind',()=>rsWard(),1,1.15],
    ['ink',()=>rsCd(4),4,3],['ledger',()=>rsTro(),1,1.1],['cold',()=>embDays(0)-0,embDays(0),embDays(0)+2],['roads',()=>mapStep(),mapStep(),mapStep()+1],['tithe',()=>rsTrade(),1,2],
    ['supply',()=>rsExp(),0,.05],['grand',()=>rsUpkeep(),1,.7],['notes',()=>libStudy(),libStudy(),libStudy()+10],['weak',()=>rsWeak(-.25),1,1.1],['siegecraft',()=>rsWorks(),1,.75],
    ['college',()=>xb('dmgp'),xb('dmgp'),xb('dmgp')+3],['iron',()=>xb('drp'),xb('drp'),xb('drp')+2],['legion',()=>ascTether(),TETHER,TETHER-.05]];
  for(const [id,f,off,on] of tab){ S.research={}; near(f(),off,1e-9,id+' off'); learn(id); near(f(),on,1e-9,id+' on'); }
  S.research={}; const m=mkMinion({lvl:10}); m.stage=4; m.hp=0; const s0=shatterOdds(m); learn('soft'); eq(shatterOdds(m),Math.max(0,s0-5),'Soft Tissue'); learn('deathless'); eq(shatterOdds(m),0,'Deathless Study'); m.stage=1; ok(shatterOdds(m)>0||s0===0,'only Eternals');
  S.research={}; S.build=Object.assign({},S.build,{library:2,forge:0}); const b0=bl('library'); learn('necro'); eq(bl('library'),Math.min(BUILD_MAX,b0+1),'The Necropolis'); eq(bl('forge'),0,'only what is built');
  S.research={}; const w0=pWard(); learn('wardmind'); eq(pWard(),Math.round(w0*1.15)||pWard());
  // Counter-Doctrine: the first charged move of a fight is 25% weaker, the next is not
  S.research={}; learn('doctrine'); const r=arena([foe({name:'Boss X',boss:true})]); P.hp=P.maxHp=1e6; P.shield=0;
  BLOW={n:'Boss X',k:'sig',mv:'decree',w:1}; const a=rsDoctrine(100); rsDoctrineDone(); const b=rsDoctrine(100); BLOW=null; eq(a,75); eq(b,100);
  S.research={}; P.hp=pMax(); delete P.maxHp; syncArmy(); invariants('nodes');
});
test('New Game+ keeps research and points; the save cleans it; the page, the Codex and Turkish',()=>{
  fresh(20); S.rp=7; S.research={clean:1,bogus:1}; const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(Object.keys(j.research).join(),'clean'); eq(j.rp,7); const g={rp:-3,research:{}}; rsFix(g); ok(!('rp' in g)&&!('research' in g));
  S.research={clean:1}; const keep={}; rsKeep(keep); eq(keep.rp,7); eq(keep.research.clean,1);
  S.mode='town'; S.build=Object.assign({},S.build,{library:1}); S.watches=1; ui.tab='library'; const h=renderAll('rs'); ok(h.includes('Research')&&h.includes('data-a="rslearn"')&&h.includes('data-a="rsstudy"')&&h.includes('Clean Cuts')&&h.includes('Ties'),'the page');
  const c=cdx('research'); ok(c.includes('Anatomy')&&c.includes('Undying Legion')&&c.includes('Research points'),'codex');
  for(const x of ['Research','Anatomy','Clean Cuts','The Perfect Dead','+3% raise chance on every body.','Ties Raising and Corpse conditions.','Research · 10','Needs 2 nodes of tier 1 in Anatomy.','Study at the Library (a watch, +3 points)','The Whole Book','Research every node of the tree.','7 points · 1/32 nodes']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('rs ui');
});
})();
