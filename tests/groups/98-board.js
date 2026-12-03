// The Board and the dawn page, R32 (src/game-board.js): one list over the orders, bounties, commissions, favors and the
// Inquisition's contracts; Tribute and Old debt as bonuses; the dawn collector, the week strip, plans, apprentices on a
// bounty, the save, the Codex and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const town=(lv,b)=>{ fresh(lv||30); S.mode='town'; S.gold=1e6; S.dust=1e4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.build=Object.assign({crypt:1,forge:1},b||{}); S.watches=WATCHES; S.dread=DREAD_START; return S; };
function oldOrders(){   // the draw before R32, frozen: the oracle for the other orders on a bonus day
  const g=topGate(), roles=Object.keys(ROLES), pool=['harvest','clean','debt'], out=[];
  if(bl('yard')) pool.push('watch'); if(S.comm&&S.comm.week===weekOf(S.day)&&S.comm.list.some(c=>!c.done)) pool.push('tribute'); if(towerOpen()) pool.push('climb');
  if(ordHash(0)<ORD_HUNT) out.push({k:'hunt',g:Math.max(0,g-(ordHash(1)<.5?1:0))});
  if(dreadBand().id==='terror') out.push({k:'plunder'});
  let i=2; while(out.length<3&&pool.length){ const k=pool.splice(Math.floor(ordHash(i++)*pool.length),1)[0], o={k};
    if(k==='harvest') o.role=roles[Math.floor(ordHash(i++)*roles.length)]; if(k==='clean') o.g=Math.max(0,g-1); out.push(o); }
  return out;
}
test('Board: every open order, bounty, commission and favor, each with the pay its system pays',()=>{
  town(30,{yard:1}); S.day=12; const L=boardList(), O=orders();
  eq(L.filter(c=>c.src==='ledger').length,O.list.length); O.list.forEach((o,i)=>ok(L.find(c=>c.id==='o'+i).pay.startsWith(ORDERS[o.k].pay(o)),'order pay '+o.k));
  const B=bounties(); eq(L.filter(c=>c.src==='town').length,B.length); B.forEach((b,i)=>eq(L.find(c=>c.id==='b'+i).pay,b.rw,'bounty reward'));
  const C=commissions(); C.forEach((c,i)=>eq(JSON.stringify(L.find(x=>x.id==='c'+i).pay),JSON.stringify(commPay(c)),'commission pay'));
  for(const v of VIL_IDS){ const c=L.find(x=>x.src==='vil:'+v); ok(c,'a favor from '+v); eq(c.k,vilFav(v).k); ok(c.pay.includes('+'+VIL_FAV+' standing')); }
  ok(L.every(c=>typeof c.ask==='string'&&c.ask.length>3&&c.n>=1&&c.due>=S.day),'every line has an ask, a count and a deadline');
  const h=renderAll('board'); ok(/id="h-quest">The Board/.test(h)); ok(!/id="h-bty"/.test(h),'one panel where there were two'); ok(/data-a="bfilter" data-k="week"/.test(h));
  ui.bf='open'; const h2=renderAll('open'); ok(/data-a="bfilter" data-k="open"[^>]*aria-selected="true"/.test(h2)); ok(!/The Ledger<\/span> Clear/.test(h2),'the Open filter shows bounties only'); ui.bf='all';
  ui.tab='market'; ok(!/Commissions &middot; this week/.test(renderAll('market')),'no commission block on the Market');
});
test('Board: Tribute and Old debt never post: on the days they would, a bonus pays once, and the other orders are the old draw',()=>{
  town(30,{yard:1}); let bon=0, seen={market:0,town:0};
  for(let d=1;d<=200;d++){ S.day=d; S.orders=null; S.comm={week:weekOf(d),list:[{k:'tro',role:'striker',g:0,n:5}]};
    const old=oldOrders(), O=orders(), want=old.filter(o=>o.k!=='tribute'&&o.k!=='debt'), b=old.filter(o=>o.k==='tribute'||o.k==='debt').map(o=>o.k==='tribute'?'market':'town');
    ok(O.list.every(o=>o.k!=='tribute'&&o.k!=='debt'),'never posted'); eq(JSON.stringify(O.list),JSON.stringify(want),'day '+d+': the other orders'); eq(JSON.stringify(O.bonus||[]),JSON.stringify(b),'day '+d+': the bonus');
    if(b.length) bon++; b.forEach(x=>seen[x]++); }
  ok(bon>20&&seen.market>0&&seen.town>0,'bonus days: '+bon);
  for(let d=1;d<200;d++){ S.day=d; S.orders=null; if((orders().bonus||[]).includes('town')) break; }
  const B=bounties(); B[0].base=-999; const g=S.gold, gw=B[0].rw.g||0; ok(claimBounty(0)); eq(S.gold-g,gw+(Math.round(gw*.5)||100*(topGate()+1)),'half its gold again'); ok(!(S.orders.bonus||[]).includes('town'),'once');
  B[1].base=-999; const g2=S.gold, gw2=B[1].rw.g||0; ok(claimBounty(1)); eq(S.gold-g2,gw2,'a second claim pays only itself');
  for(let d=1;d<200;d++){ S.day=d; S.orders=null; S.comm={week:weekOf(d),list:[{k:'tro',role:'striker',g:0,n:1}]}; if((orders().bonus||[]).includes('market')) break; }
  S.trophies={}; S.trophies[DUNGEONS[0].mobs.find(m=>m[1]==='striker')[0]]=3; S.dread=40; ok(commFill(0)); eq(dreadOf(),40-DREAD_COMM-DREAD_TITHE,'the commission and its bonus'); eq(S.orders.pick,-1,'no pick used');
});
test('Board: Plunder at Terror shows its dread and uses the day\'s pick',()=>{
  town(30); S.dread=90; S.orders=null; const L=boardList(), p=L.find(c=>c.k==='plunder'); ok(p&&p.red); ok(p.pay.includes('+'+DREAD_PLUNDER+' dread'));
  const h=renderAll('plunder'); ok(/bd-red/.test(h)); ok(pickOrder(p.i)); ok(orders().done); ok(!boardList().some(c=>c.src==='ledger'&&c.can),'the pick is used');
});
const warn=(tier,dr)=>{ town(40,{bell:0}); S.siege=Object.assign({},S.siege||{},{next:S.day+1,tier}); S.dread=dr==null?40:dr; S.board=null; S.notices=[]; siegeTick(); return S.board&&S.board.inq||[]; };
test('Board: The Inquisition: one contract at a warning, two from tier 3, the same for the same save; none at the Purge',()=>{
  if(!siegeOpen()) town(40); let L=warn(1); ok(siegeOpen(),'sieges open'); eq(L.length,1); ok(INQ[L[0].k]); eq(L[0].due,S.siege.next); ok(S.notices.some(n=>/The Inquisition posts a contract/.test(n.m)));
  const k1=L[0].k; L=warn(1); eq(L[0].k,k1,'a hash, not a die');
  L=warn(3); eq(L.length,2); eq(new Set(L.map(c=>c.k)).size,2);
  L=warn(4); ok(L.length===2); S.board=null; S.siege.pd=1; S.siege.warned=0; siegeTick(); ok(!(S.board&&S.board.inq),'the Purge posts none'); delete S.siege.pd;
  INQ_ON=false; L=warn(3); eq(L.length,0,'the off switch'); INQ_ON=true;
  const b=boardList().filter(c=>c.src==='inq'); ok(b.length===0||b.every(c=>c.night));
});
test('Board: The Inquisition: each contract pays in its condition and never outside it, and all lapse on a loss',()=>{
  const run=(k,o)=>{ town(40); S.board={inq:[Object.assign({k,due:S.day},k==='stone'?{b:'crypt'}:{})]}; const r=Object.assign({siege:1,events:[],road:'grave',siegePay:{g:1000}},o||{}); return r; };
  let r=run('hold',{hpLow:.6}); S.dread=40; eq(inqCheck(r,true).join(),'Hold the line'); eq(dreadOf(),40-INQ_DREAD); ok(!S.board.inq,'they lapse once settled');
  r=run('hold',{hpLow:.4}); S.dread=40; eq(inqCheck(r,true).length,0); eq(dreadOf(),40);
  r=run('road',{road:'north'}); let g=S.gold; inqCheck(r,true); eq(S.gold-g,Math.round(1000*INQ_ROAD));
  r=run('road',{road:'river'}); g=S.gold; inqCheck(r,true); eq(S.gold,g);
  r=run('none'); S.stash={}; inqCheck(r,true); eq(stashN(INQ_BANNER),1);
  r=run('none'); S.stash={}; const m=mkMinion({lvl:30}); m.hp=0; inqCheck(r,true); eq(stashN(INQ_BANNER),0,'a minion down');
  r=run('stone',{burnt:'forge'}); inqCheck(r,true); eq(S.board.wk,1); const k=WORK_IDS[0], w0=Math.round(WORKS[k].g*rsWorks()); eq(workG(k),Math.round(w0*INQ_WORK)); S.siege=S.siege||{}; if(workCan(k)){ buildWork(k); ok(!(S.board&&S.board.wk),'spent by the next work'); }
  r=run('stone',{burnt:'crypt'}); inqCheck(r,true); ok(!(S.board&&S.board.wk),'the named building burned');
  r=run('road',{road:'north'}); g=S.gold; inqCheck(r,false); eq(S.gold,g,'a lost siege pays nothing'); ok(!(S.board&&S.board.inq));
  town(40); S.board={inq:[{k:'hold',due:S.day}]}; S.siege=S.siege||{}; S.run={siege:1,events:[],road:'grave',di:3}; siegeLost(false); ok(!(S.board&&S.board.inq),'siegeLost lapses them'); S.run=null;
});
test('Board: The dawn collector holds every notice of a dawn, each tagged with its system; a quiet dawn says so; the toasts fold',()=>{
  town(30); S.day=30; S.notices=[]; endDay(); const L=dawnList(); ok(L.length>=1); ok(L.every(x=>DAWN_SYS[x.s]),'every line has a system');
  ok(L.some(x=>x.s==='day'&&/begins/.test(x.m))); const N=S.notices.map(n=>n.m); L.slice(-6).forEach(x=>ok(N.includes(x.m)||S.notices.length===6,'also a toast'));
  S.board.dl={d:S.day,l:[{s:'day',m:'Day 31 begins.',c:'info'}]}; ui.dawn=1; let h=renderAll('quiet'); ok(/A quiet dawn/.test(h)); ui.dawn=0;
  S.board.dl={d:S.day,l:[{s:'raid',m:'A raid held.',c:'ok'},{s:'crypt',m:'Robbers came.',c:'bad'},{s:'day',m:'Day 31 begins.',c:'info'}]}; S.notices=[{m:'Robbers came.',c:'bad'},{m:'A raid held.',c:'ok'},{m:'Day 31 begins.',c:'info'}];
  S.board.seen=S.day; ui.tab='gates'; h=renderAll('folded'); ok(/Day 31: 3 reports/.test(h),'one toast'); ok(!/Robbers came/.test(h.slice(0,h.indexOf('class="tabs"'))),'folded');
  delete S.board.seen; h=renderAll('page'); ok(/id="h-dawn"/.test(h)&&/Robbers came/.test(h)&&/What happened/.test(h)&&/What\'s due|What&#39;s due/.test(h));
  ACTIONS.dawnx(); eq(S.board.seen,S.day); ok(!/id="h-dawn"/.test(renderAll('closed'))); ACTIONS.dawn(); ok(/id="h-dawn"/.test(renderAll('reopened'))); ACTIONS.dawnx();
  VIEW.dawn='off'; ok(/Robbers came/.test(renderAll('off')),'off: the old toasts'); VIEW.dawn='open';
  S.day=3; delete S.board.seen; ok(!dawnDue(),'not before day '+DAWN_FROM);
});
test('Board: The week strip shows what is known and never a hidden schedule',()=>{
  town(30); S.day=40; S.build.bell=0; S.crypt={rooms:[{t:'treasure',tr:[]}],share:.1,next:42}; S.build.crypt=1;
  let C=weekCells(); ok(!C.some(c=>c.ic.includes('crypt')),'no crypt raid without the Bell Tower at 2: '+JSON.stringify(C)); S.build.bell=2; C=weekCells(); ok(C.find(c=>c.d===42).ic.includes('crypt'),'crypt with the Bell Tower: '+JSON.stringify(C));
  ok(C.find(c=>c.d===42).ic.includes('bm'),'the black market every 7th day');
  S.siege=Object.assign(S.siege||{},{next:44,warned:0}); S.ti.sieges=0; C=weekCells(); ok(!C.find(c=>c.d===44).ic.some(k=>k.startsWith('siege')),'no siege before it is known');
  S.ti.sieges=2; C=weekCells(); ok(C.find(c=>c.d===44).ic.includes('siege~'),'reckoned: '+siegeOpen()+JSON.stringify(C)); S.day=43; C=weekCells(); ok(C.find(c=>c.d===44).ic.includes('siege'),'warned: '+JSON.stringify(C));
  ok(/class="week-strip"/.test(weekStripHTML()));
});
test('Board: Plans are reminders: three watch slots, shown by the day, never read by a rule',()=>{
  town(30); ok(planSet(0,'g:1')); eq(S.plan.w.join('|'),'g:1||'); ok(!planSet(1,'g:99'),'not on the list'); ok(planSet(1,'tower')||!towerOpen());
  ok(/next: /.test(renderAll('plan'))); ACTIONS.plan('0|'); ACTIONS.plan('1|'); ok(!S.plan,'an empty plan is dropped');
  planSet(2,'g:0'); S.day++; eq(planNext(),null,'yesterday\'s plan is gone'); const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('plan' in g));
});
test('Board: An ordained apprentice works a bounty: it moves the counter and pays 75%, and they gain loyalty',()=>{
  town(40,{library:3}); S.player.lvl=60; if(typeof apprCand!=='function'&&!S.apprCand) S.apprCand={n:'Ilse',t:'careful',o:0,day:S.day};
  S.appr=[{n:'Ilse',t:'careful',o:0,lvl:40,xp:0,loy:60,army:[],task:null,log:[],day:1}]; const a=S.appr[0];
  S.bounty={day:S.day,list:[{id:'elites',n:4,base:T_('elites'),rw:{g:1000},claimed:false}]};
  ok(!apprSet(0,'bounty',{id:'elites'}),'only the ordained'); a.p='bone'; ok(apprSet(0,'bounty',{id:'elites'})); eq(a.task.k,'bounty');
  const r=Math.random; Math.random=()=>0; try{ apprDawn(); } finally { Math.random=r; } eq(S.bounty.list[0].ap,1); eq(bountyGot(S.bounty.list[0]),1);
  S.bounty.list[0].ap=4; S.orders={day:S.day,list:[],pick:-1,n:0,done:false}; const g=S.gold, l=a.loy; ok(claimBounty(0)); eq(S.gold-g,750,'75%'); eq(a.loy,l+APPR_BTY_LOY);
  const g2=normalizeSave(JSON.parse(JSON.stringify(S))); ok(g2.appr[0].task===null||g2.appr[0].task.k==='bounty');
});
test('Board: The save keeps S.board and S.plan, cleans them, and an old save loads unchanged; the Codex pages and Turkish',()=>{
  town(30); S.board={inq:[{k:'hold',due:S.day+1},{k:'stone',due:S.day+1,b:'nope'},{k:'zzz',due:S.day+1}],wk:1,seen:S.day,dl:{d:S.day,l:[{s:'raid',m:'x<b>y</b>',c:'ok'},{s:'??',m:'z',c:'bad'}]}}; S.plan={day:S.day,w:['g:0','','']};
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.board.inq.length,1); eq(g.board.inq[0].k,'hold'); eq(g.board.wk,1); eq(g.board.dl.l[0].m,'xby/b'); eq(g.board.dl.l[1].s,'day'); eq(g.plan.w[0],'g:0');
  const s1=JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(g)))); eq(s1,JSON.stringify(g),'a round trip keeps it');
  S.board={inq:[{k:'hold',due:1}]}; S.day=10; const g3=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('board' in g3),'a past contract lapses');
  town(30); delete S.board; delete S.plan; const g4=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('board' in g4)&&!('plan' in g4),'an old save gets no new keys');
  ok(cdx('board').includes('The Inquisition')); ok(cdx('dawn').includes('week strip'));
  for(const x of ['The Board','Hold the line','The road you chose','None of yours lost','Not one stone','What happened','A quiet dawn','Dawn page','The week strip','Button only','Hold the siege with your HP never under 50%','Today · 3','Day 61: 11 reports.','The Inquisition posts a contract for tomorrow night: Hold the line. They are on the Board.']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('board');
});
})();
