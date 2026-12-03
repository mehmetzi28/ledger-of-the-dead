// ===== THE CONTRACT BOARD AND THE DAWN PAGE (R32) =====
// The Board is one list over five sources, each kept where it always was: the Ledger's daily orders (S.orders, game-dread.js),
// the town's bounties (S.bounty), the market's commissions (S.comm, game-brew.js), each village's weekly favor (S.vil[v].fav)
// and one new source, the Inquisition, which posts one contract at a siege warning (two from tier 3) and checks it when the
// siege is won. Tribute and Old debt no longer take an order's place: when the Ledger's draw lands on one, the next
// commission filled or bounty claimed today pays it again as a bonus. The dawn page collects every notice closeDay0 sends,
// tagged by the system that sent it, and the toasts of a dawn fold into one line. The week strip shows only what the game
// already knows. S.board = {inq:[{k,due,b?}], wk, seen, dl:{d,l:[{s,m,c}]}}, S.plan = {day, w:[a,b,c]}.
let INQ_ON=true;   // the balance bot's off-switch ("off":["inq"]): no Inquisition contracts
const INQ_HP=.5, INQ_DREAD=4, INQ_ROAD=.25, INQ_WORK=.75, INQ_BANNER='bn_courage';
const INQ={
  hold:{name:'Hold the line',      t:()=>'Hold the siege with your HP never under '+Math.round(INQ_HP*100)+'%', pay:()=>'dread -'+INQ_DREAD},
  road:{name:'The road you chose', t:()=>'Hold the North road',                                              pay:()=>'+'+Math.round(INQ_ROAD*100)+'% of the siege gold again'},
  none:{name:'None of yours lost', t:()=>'Hold with none of your minions down at the end',                  pay:()=>'a '+BREWS[INQ_BANNER].name},
  stone:{name:'Not one stone',     t:c=>'Keep the '+(BUILD[c.b]?BUILD[c.b].name:'building')+' from the fire: guard it', pay:()=>'the next siege work costs '+Math.round((1-INQ_WORK)*100)+'% less', tier:4}
};
const BOARD_SRC={ledger:'The Ledger',town:'The town',market:'The market',inq:'The Inquisition'};
const bdSrcName=s=>s.startsWith('vil:')?(VILLAGES[s.slice(4)]||{}).name||'A village':BOARD_SRC[s]||s;
const bdSt=()=>{ if(!S.board||typeof S.board!=='object') S.board={}; return S.board; };
const bdWeekEnd=d=>(weekOf(d==null?S.day:d)+1)*7;   // the last day of the week (commissions and favors lapse after it)
// ----- the Inquisition's contracts
function inqPost(){   // siegeTick, on the warning: one contract, two from tier 3; the Purge posts none
  if(!INQ_ON||!S||!siegeOpen()||purgeDue()) return; const g=sg(), t=siegeTier(), B=bdSt(); if(B.inq&&B.inq.length&&B.inq[0].due===g.next) return;
  const pool=['hold','road','none'], burn=t>=INQ.stone.tier?siegeBurnPick(t):null; if(burn) pool.push('stone');
  const out=[]; let i=0; while(out.length<(t>=3?2:1)&&pool.length){ const k=pool.splice(dayHash(g.next,t,i++,17)%pool.length,1)[0], c={k,due:g.next}; if(k==='stone') c.b=burn; out.push(c); }
  B.inq=out; tally('inqPosted',out.length); notify('The Inquisition posts '+(out.length>1?'two contracts':'a contract')+' for tomorrow night: '+out.map(c=>INQ[c.k].name).join(', ')+'. They are on the Board.','info');
}
function inqHp(r){ if(r&&r.siege){ const f=Math.max(0,S.player.hp)/Math.max(1,pMax()); if(r.hpLow==null||f<r.hpLow) r.hpLow=Math.round(f*1000)/1000; } }   // act: the lowest the hero fell this siege
const inqMet=(c,r)=>c.k==='hold'?(r.hpLow==null?1:r.hpLow)>=INQ_HP:c.k==='road'?r.road==='north':c.k==='none'?!S.army.some(m=>!m.thrall&&m.hp<=0):c.k==='stone'?r.burnt!==c.b:false;
function inqCheck(r,won){   // siegeWon (won) and siegeLost: each contract pays in its condition, and they all lapse
  const B=S.board, L=B&&B.inq; if(!L||!L.length) return []; delete B.inq; const out=[];
  if(won&&r) for(const c of L){ if(!INQ[c.k]||!inqMet(c,r)){ tally('inqMissed'); continue; } tally('inqDone'); let m='';
    if(c.k==='hold'){ dread(-INQ_DREAD); m='the town calms'; }
    else if(c.k==='road'){ const g=Math.round(((r.siegePay&&r.siegePay.g)||siegeGoldPay())*INQ_ROAD); S.gold+=g; m='+'+g+' gold'; }
    else if(c.k==='none'){ S.stash=S.stash||{}; S.stash[INQ_BANNER]=Math.min(BREW_STASH,stashN(INQ_BANNER)+1); m='a '+BREWS[INQ_BANNER].name; }
    else if(c.k==='stone'){ B.wk=1; m='the next siege work costs '+Math.round((1-INQ_WORK)*100)+'% less'; }
    out.push(INQ[c.k].name); if(r.events) r.events.push({m:'The Inquisition\'s contract is met ('+INQ[c.k].name+'): '+m+'.',c:'ok'}); }
  return out;
}
const inqWorkK=()=>S&&S.board&&S.board.wk?INQ_WORK:1;   // workG: Not one stone's discount, spent by the next work built
// ----- the bonus that replaced Tribute and Old debt
const bdBonus=src=>{ const O=S&&S.orders; return !!(O&&O.day===S.day&&Array.isArray(O.bonus)&&O.bonus.includes(src)); };
function bdBonusPay(src,x){   // commFill ('market') and claimBounty ('town'): what the old order paid, once
  if(!bdBonus(src)) return ''; const O=S.orders; O.bonus=O.bonus.filter(s=>s!==src); if(!O.bonus.length) delete O.bonus; tally('bonuses');
  if(src==='market'){ dread(-DREAD_TITHE); notify('Today\'s order pays the commission again: the town calms (dread -'+DREAD_TITHE+').','ok'); return 'dread'; }
  const g=Math.round((x||0)*.5)||100*(topGate()+1); S.gold+=g; notify('Today\'s order pays the bounty again: +'+g+' gold.','ok'); return g;
}
// ----- the list
function favThanks(v){ return v==='mill'?'2 grain-salt and a Healing Draught':v==='grey'?'2 ore and '+VIL_FAV_GOLD*priceK()+' gold':'menders heal '+Math.round(VIL_BLESS*100)+'% more for '+VIL_BLESS_DAYS+' days'; }
const favPeek=v=>{ const x=S.vil&&S.vil[v], w=vilWeek(); if(x&&x.fav&&x.fav.w===w) return x.fav; const L=VILLAGES[v].favors; return {w,k:L[dayHash(w,L.length,VIL_IDS.indexOf(v)+11)%L.length],done:0}; };   // read only: the favor vilFav would make
const bdGate=c=>c.g!=null?c.g:null;
function boardList(){   // every open contract, one shape: {id, src, k, ask, n, got, pay, due, done, claimed, can, bonus, g}
  if(!S) return []; const L=[], town=S.mode==='town';
  if(ordersOn()){ const O=orders(); O.list.forEach((o,i)=>{ const D=ORDERS[o.k], on=O.pick===i;
    L.push({id:'o'+i,src:'ledger',k:o.k,i,ask:D.t(o),n:D.n||1,got:on?(O.done?(D.n||1):Math.min(O.n,D.n||1)):0,pay:D.pay(o)+(o.k==='hunt'||o.k==='plunder'?'':', '+b100(QUEST_XP)+'% of a level')+(o.k==='plunder'?' (+'+DREAD_PLUNDER+' dread)':''),due:S.day,done:on&&O.done,claimed:on&&O.done,picked:on,can:O.pick<0&&town,g:o.g!=null?o.g:null,red:o.k==='plunder'}); }); }
  if(townOpen()){ bounties().forEach((b,i)=>{ const got=Math.min(bountyGot(b),b.n);
      L.push({id:'b'+i,src:'town',k:b.id,i,ask:BOUNTIES[b.id].t(b.n),n:b.n,got,pay:b.rw,due:Infinity,done:got>=b.n,claimed:b.claimed,can:got>=b.n&&!b.claimed&&town,g:b.id==='cursed'?dayMod().gi:null,ap:b.ap>0}); });
    const C=commissions();   /* as the old panel did: the week's board is made on first look */
    C.forEach((c,i)=>{ const got=c.k==='tro'?Math.min(c.n,trosOf(c.role,c.g).reduce((a,k)=>a+S.trophies[k],0)):commCan(i)?1:0;
      L.push({id:'c'+i,src:'market',k:c.k,i,ask:commTxt(c),n:c.k==='tro'?c.n:1,got:c.done?(c.k==='tro'?c.n:1):got,pay:commPay(c),due:bdWeekEnd(),done:!!c.done,claimed:!!c.done,can:!c.done&&commCan(i),g:c.k==='tro'?c.g:null}); }); }
  if(VIL_ON&&MAP_ON) for(const v of VIL_IDS){ if(vilShut(v)) continue; const f=favPeek(v);
    L.push({id:'v'+v,src:'vil:'+v,k:f.k,ask:FAVOR_TEXT[f.k],n:1,got:f.done?1:0,pay:'+'+VIL_FAV+' standing with '+VILLAGES[v].name+', '+favThanks(v),due:(vilWeek()+1)*7+1,done:!!f.done,claimed:!!f.done,can:false,g:null}); }
  const B=S.board; if(B&&B.inq) B.inq.forEach((c,i)=>{ if(INQ[c.k]) L.push({id:'q'+i,src:'inq',k:c.k,i,ask:INQ[c.k].t(c),n:1,got:0,pay:INQ[c.k].pay(c),due:c.due,done:false,claimed:false,can:false,g:null,night:1}); });
  const tb=L.find(c=>c.src==='town'&&!c.claimed), mb=L.find(c=>c.src==='market'&&!c.claimed);   /* the bonus shows on the first open one; it pays on whichever is claimed first today */
  if(tb&&bdBonus('town')) tb.bonus=1; if(mb&&bdBonus('market')) mb.bonus=1;
  const by={}; L.forEach(c=>{ if(c.g!=null&&c.g>=0&&!c.claimed) (by[c.g]=by[c.g]||[]).push(c); }); for(const g in by) if(by[g].length>1&&new Set(by[g].map(c=>c.src)).size>1) by[g].forEach(c=>c.link=+g);   // one run serves both
  return L;
}
const BD_FILTER={today:['ledger','inq'],week:['market','vil'],open:['town']};
const bdIn=(c,f)=>!f||f==='all'||(BD_FILTER[f]||[]).some(s=>c.src===s||c.src.startsWith(s+':'));
const bdOpen=c=>!c.claimed&&!c.done;
// ----- apprentices on the Board: an ordained one may work a town bounty (task {k:'bounty', id})
const APPR_BTY_K=.25, APPR_BTY_PAY=.75, APPR_BTY_LOY=2;
function apprBounty(a,t){   // apprDo: a fight on their best gate; a win moves the bounty a quarter of the way
  const b=(S.bounty&&S.bounty.list||[]).find(x=>x.id===t.id&&!x.claimed); if(!b||bountyDone(b)){ a.task=null; return 'finds the bounty done and waits for a new task.'; }
  const di=apprFarmGates().slice(-1)[0]; if(di==null){ a.task=null; return 'has no gate to work the bounty in.'; }
  if(Math.random()>=apprOdds(a,{k:'farm',di})){ const lost=apprLosses(a,di); apprLoy(a,-APPR_FAIL); return 'was beaten back working the bounty'+(lost.length?': '+lost.join(', ')+' fell':'')+'.'; }
  const n=Math.max(1,Math.round(b.n*APPR_BTY_K)); b.ap=(b.ap|0)+n; b.apn=a.n; apprXp(a,8+4*di); tally('apprBounty');
  return 'worked the bounty "'+BOUNTIES[b.id].t(b.n)+'" (+'+n+').';
}
function apprBountyPaid(b,out){   // claimBounty: a bounty an apprentice worked pays 75%, and they are glad of it
  if(!(b.ap>0)) return; const k=APPR_BTY_PAY; if(b.rw.g){ const cut=b.rw.g-Math.round(b.rw.g*k); S.gold-=cut; } if(b.rw.dust){ const cut=b.rw.dust-Math.round(b.rw.dust*k); S.dust=Math.max(0,(S.dust||0)-cut); }
  const a=apprL().find(x=>x.n===b.apn); if(a) apprLoy(a,APPR_BTY_LOY); out.push('('+Math.round(k*100)+'%: '+(b.apn||'an apprentice')+' worked it)');
}
// ----- the dawn page: a collector around closeDay0
let DAWN=null;   // {day, sys, list:[{s,m,c}]} while closeDay0 runs
const DAWN_SYS={raid:'Raids',map:'The map',road:'The roads',vil:'The villages',corr:'Corruption',appr:'Apprentices',garden:'The garden',wx:'The weather',pit:'The Bone Pit',rs:'Research',crypt:'The crypt',bond:'Bonds',yard:'The Charnel Yard',emb:'The Embalmery',upkeep:'Upkeep',dread:'Dread',faith:'Faith',god:'The gods',omen:'The omen',nem:'Nemeses',valley:'The valley',siege:'The siege',rival:'The rival',inq:'The Inquisition',day:'The day'};
const DAWN_GO={raid:'army',map:'gates',road:'gates',vil:'gates',corr:'skills',appr:'town',garden:'town',pit:'army',rs:'skills',crypt:'army',bond:'army',yard:'town',emb:'town',upkeep:'town',dread:'town',faith:'town',god:'town',nem:'gates',siege:'town',rival:'gates',inq:'town'};
const dawnSys=k=>{ if(DAWN) DAWN.sys=k; };
function dawnStart(){ DAWN={day:S.day,sys:'day',list:[]}; }
function dawnEnd(){   // after rivalTick: keep today's reports for the page
  const D=DAWN; DAWN=null; if(!D) return; const B=bdSt(); B.dl={d:D.day,l:D.list.slice(0,40)}; if(!B.dl.l.length) delete B.dl;
}
const dawnList=()=>S&&S.board&&S.board.dl&&S.board.dl.d===S.day?S.board.dl.l:[];
const dawnMode=()=>VIEW.dawn==='btn'||VIEW.dawn==='off'?VIEW.dawn:'open';
const dawnDue=()=>!!S&&dawnMode()==='open'&&S.day>=DAWN_FROM&&S.mode==='town'&&!(S.board&&S.board.seen===S.day)&&!ui.title;   // the page opens over the tab once a dawn
const DAWN_FROM=5;
function dawnSeen(){ if(!S) return; bdSt().seen=S.day; }
// ----- the plan: three watch reminders for today (no rule reads them)
function planOpts(){   // [{k, t}] the day's sensible actions
  const out=[{k:'',t:'Nothing planned'}]; for(let i=0;i<GATE_N;i++) if(DUNGEONS[i]&&!gateLocked(i)) out.push({k:'g:'+i,t:DUNGEONS[i].name});
  if(towerOpen()) out.push({k:'tower',t:'The Hell Tower'}); if(townOpen()) out.push({k:'board',t:'Town: the Board'}); if(bl('library')) out.push({k:'study',t:'Study at the Library'});
  if(typeof pitOpen==='function'&&pitOpen()) out.push({k:'pit',t:'A bout in the Bone Pit'}); if(MAP_ON) out.push({k:'map',t:'Walk the valley'});
  if(siegeWarned()) out.push({k:'hold',t:'Hold a watch for the siege'}); return out;
}
function planSet(i,k){ if(!S||!(i>=0&&i<3)) return false; if(k&&!planOpts().some(o=>o.k===k)) return false; let P=S.plan; if(!P||P.day!==S.day) P=S.plan={day:S.day,w:['','','']}; P.w[i]=k||''; if(!P.w.some(Boolean)) delete S.plan; return true; }
const planNext=()=>{ const P=S&&S.plan; if(!P||P.day!==S.day) return null; const used=WATCHES-S.watches, k=P.w.slice(used).find(Boolean)||null; return k?(planOpts().find(o=>o.k===k)||{t:k}).t:null; };
// ----- the week strip: what the game already knows, never a hidden schedule
function weekCells(){
  const out=[], tw=S.pit&&typeof pitOpen==='function'&&pitOpen()&&(S.pit.rank|0)>=PIT_TOUR_RANK, g=siegeOpen()?sg():null;
  for(let d=S.day;d<S.day+7;d++){ const ic=[];
    if(g&&g.next>0&&d===g.next) ic.push(siegeWarned()||(g.warned>=g.next-1-bellAhead())?'siege':T_('sieges')>0?'siege~':'');
    if(rivalWarned()&&rv().next===d) ic.push('rival');
    if(d>=BM_DAY&&d%BM_DAY===0) ic.push('bm');
    if(tw&&((d-1)%25)+1>=PIT_TOUR_DAY&&((d-1)%25)+1<PIT_TOUR_DAY+3) ic.push('tour');
    if(WX_ON&&seasonDay(d)===FEST_DAY) ic.push('fest');
    if(d>1&&(d-1)%7===0) ic.push('trial');
    if(d===bdWeekEnd()&&boardList().some(c=>(c.src==='market'||c.src.startsWith('vil:'))&&bdOpen(c))) ic.push('lapse');
    if(cryptOpen()&&S.crypt&&(bl('bell')>=2&&d===Math.max(S.day,S.crypt.next)||wxK('crypt','seen')&&d===S.day&&S.crypt.next<=S.day)) ic.push('crypt');   /* snow: tonight's tracks (game-wx.js) */
    out.push({d,s:WX_ON?seasonOf(d).id:'',ic:ic.filter(Boolean),wx:d===S.day+1&&wxSeen()?wxOf(d):null}); }
  return out;
}
// ----- the save
function boardFix(g){
  const B=g.board; if(!B||typeof B!=='object'){ delete g.board; } else { const o={};
    if(Array.isArray(B.inq)){ const L=B.inq.filter(c=>c&&INQ[c.k]&&isFinite(c.due)&&c.due>=g.day).slice(0,2).map(c=>{ const x={k:c.k,due:Math.floor(c.due)}; if(c.k==='stone'&&BUILD[c.b]) x.b=c.b; return x; }).filter(c=>c.k!=='stone'||c.b); if(L.length) o.inq=L; }
    if(B.wk) o.wk=1; if(isFinite(B.seen)&&B.seen>0) o.seen=Math.floor(B.seen);
    if(B.dl&&typeof B.dl==='object'&&isFinite(B.dl.d)&&Array.isArray(B.dl.l)){ const l=B.dl.l.filter(x=>x&&typeof x.m==='string').slice(0,40).map(x=>({s:DAWN_SYS[x.s]?x.s:'day',m:x.m.replace(/[<>]/g,''),c:/^\w+$/.test(x.c)?x.c:'info'})); if(l.length) o.dl={d:Math.floor(B.dl.d),l}; }
    if(Object.keys(o).length) g.board=keepOrder(B,o); else delete g.board; }
  const P=g.plan; if(P&&typeof P==='object'&&P.day===g.day&&Array.isArray(P.w)&&P.w.length===3&&P.w.every(x=>typeof x==='string'&&x.length<24)&&P.w.some(Boolean)) g.plan={day:P.day,w:P.w.slice()}; else delete g.plan;
}
TIPS.push({id:'board',t:'The Board',m:'Every contract now sits on one Board in the side panel: the Ledger\'s daily orders, the town\'s bounties, the market\'s commissions, each village\'s favor and, before a siege, the Inquisition\'s. The filters show today\'s, this week\'s and the open ones.',when:()=>S.mode==='town'&&townOpen()&&S.day>=5});
TIPS.push({id:'dawn',t:'The dawn page',m:'Each dawn\'s reports are gathered on one page: what happened, what is due, and three watches you can plan. Settings can make it a button or turn it off.',when:()=>S.mode==='town'&&dawnList().length>1&&S.day>=DAWN_FROM});
TIP_META.board=['sys','board']; TIP_META.dawn=['sys','dawn'];
