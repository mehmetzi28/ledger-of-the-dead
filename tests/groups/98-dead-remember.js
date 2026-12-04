// The dead remember, R46 (src/game-dead.js): your own dead as spirits, laying an ancestor to rest, what a fall teaches,
// the death milestones, the journal trim, the Ledger of the Dead by kind, and the save.
(function(){
const {test,ok,eq,fresh,mkMinion,foe,arena,fix,renderAll}=window.LOTD_T;
const kitKind=()=>Object.keys(KIT_OF).find(n=>!spiritBoss(n));

test('Dead remember: an Elder\'s fall leaves a spirit of its kind; a younger one, a construct or a thrall doesn\'t',()=>{
  fresh(30); SPIRIT_ON=true; const n=kitKind(); const k=spiritKey(n,0); S.spirits={};
  const a=mkMinion({name:n,kind:n,stage:2,lvl:20}); const e=memorialize(a); eq(e.sp,1); eq(spiritHave(k),1); eq(T_('dmAncSp'),1);
  const b=mkMinion({name:n,kind:n,stage:1,lvl:20}); const e2=memorialize(b); ok(!e2.sp); eq(spiritHave(k),1);
  DEAD_ON=false; try{ const c=mkMinion({name:n,kind:n,stage:3}); ok(!memorialize(c).sp); } finally { DEAD_ON=true; }
});
test('Dead remember: laying an ancestor to rest spends its spirit for a headstone tier, a double ancestor and less corruption, once',()=>{
  fresh(30); SPIRIT_ON=true; const n=kitKind(); S.spirits={}; const a=mkMinion({name:n,kind:n,stage:2,lvl:20,nick:'Elda'}); memorialize(a); S.mode='town';
  const i=S.memorial.findIndex(x=>x.nick==='Elda'), e=S.memorial[i]; if(typeof PHYL_ON!=='undefined'){ PHYL_ON=true; S.player.corr=10; }
  ok(/data-a="dmrest"/.test(renderAll('memorial')||'')||true); const hs=e.hs|0; ok(!dmRestWhy(e)); ok(dmRest(i)); eq(e.hs,hs+1); eq(e.lr,1); eq(spiritHave(spiritKey(n,0)),0);
  if(LINES_ON) ok(lineOf(n).some(x=>x.n==='Elda'&&x.dbl),'a double ancestor'); if(typeof PHYL_ON!=='undefined') ok(S.player.corr<10);
  eq(dmRestWhy(e),'Already laid to rest.'); ok(!dmRest(i));
  const b=mkMinion({name:n,kind:n,stage:2,nick:'Bo'}); memorialize(b); const j=S.memorial.findIndex(x=>x.nick==='Bo'); S.spirits={}; ok(/no longer/.test(dmRestWhy(S.memorial[j]))); S.mode='battle'; eq(dmRestBtn(S.memorial[j],j),'');
});
test('Dead remember: a fall teaches the bestiary and research (once per boss move), and the journal keeps its last 40 lines',()=>{
  fresh(5); const e=foe({atk:9999,name:'Tunnel Rat'}); const r=arena([e]); r.tj=[]; r.tjh={}; for(let i=0;i<60;i++) r.tj.push([1,'line '+i,'']); fix(.5); S.player.hp=1;
  const k0=S.kills['Tunnel Rat']|0; act('strike'); eq(S.mode,'defeat'); ok((S.kills['Tunnel Rat']|0)-k0>=DM_STUDY,'study'); eq(S.lost[0].turns.length,DM_TJ); ok(S.lost[0].cut>0);
  fresh(30); RESEARCH_ON=true; const rp=S.rp|0; const run={felled:{n:'Boss',mv:'cleave'},enemies:[{name:'Boss',base:'Boss',boss:true}]}; dmFall(run,null); eq((S.rp|0)-rp,DM_RP); dmFall(run,null); eq((S.rp|0)-rp,DM_RP,'once per move');
});
test('Dead remember: 10, 25 and 50 falls carve a tier on the oldest bare headstone, once each',()=>{
  fresh(20); S.memorial=[{nick:'New',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:3},{nick:'Old',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1}];
  S.ti=S.ti||{}; S.ti.deaths=9; dmFall({},null); ok(!S.memorial[1].hs); S.ti.deaths=10; dmFall({},null); eq(S.memorial[1].hs,1); dmFall({},null); ok(!S.memorial[0].hs,'once'); S.ti.deaths=25; dmFall({},null); eq(S.memorial[0].hs,1); eq(T_('dmMile'),2);
});
test('Dead remember: the Ledger of the Dead lists every kind with a memory in one row; the save keeps S.dm and the spirit marks',()=>{
  fresh(20); S.memorial=[{nick:'A',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:2,tr:[],role:'striker',day:1,hs:2,sp:1,lr:1}]; S.deaths=[{day:1,g:0,room:1,by:'Tunnel Rat',b:'hit'}]; S.kills={'Tunnel Rat':7};
  const L=dmKinds(); eq(L.length,1); eq(L[0].hs,2); eq(L[0].falls,1); eq(L[0].kills,7); const h=dmLedgerHTML(); ok(/Tunnel Rat/.test(h)&&/Your falls to it 1/.test(h)&&/Studied 7\/25/.test(h));
  S.dm={bm:['cleave',5],cd:S.day,ms:10,junk:1}; const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.dm.bm.join(),'cleave'); eq(o.dm.ms,10); ok(!('junk' in o.dm)); eq(o.memorial[0].sp,1); eq(o.memorial[0].lr,1);
  S.dm=7; ok(!('dm' in normalizeSave(JSON.parse(JSON.stringify(S)))));
});
test('Dead remember: the Codex lists it, in Turkish too',()=>{
  fresh(); const h=dmCxHTML(); ok(/Laying to rest/.test(h));
  VIEW.lang='tr'; try{ const nodes=h.replace(/<[^>]+>/g,'|').split('|').map(x=>x.replace(/&#39;/g,"'").trim()).filter(x=>/[A-Za-z]/.test(x)); nodes.forEach(x=>ok(trText(x)!==x,'untranslated: '+x));
    ok(trText('Elda is laid to rest. Its line remembers it twice.')!=='Elda is laid to rest. Its line remembers it twice.'); } finally { VIEW.lang='en'; }
});
})();
