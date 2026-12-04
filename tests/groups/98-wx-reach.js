// Every season, everywhere, R42 (src/game-wx.js WX_SYS): each row changes its hook in its season or weather and never
// outside it, "off" leaves every hook as it was, the table is complete, and the dawn page lists only opened systems.
(function(){
const {test,ok,eq,near,fresh,mkMinion,corpse,renderAll}=window.LOTD_T;
const on=()=>{ WX_ON=true; S.wxs=777; };
const SD={thaw:5,sun:30,harvest:55,dark:80};
const dayOf=(k,s)=>{ for(let y=0;y<6;y++) for(let i=0;i<25;i++){ const d=y*100+({thaw:1,sun:26,harvest:51,dark:76})[s]+i; if(wxOf(d)===k&&seasonDay(d)!==FEST_DAY) return d; } return null; };
const at=(k,s)=>{ const d=dayOf(k,s); ok(d,'a day of '+k+' in '+s); S.day=d; return d; };
const clearIn=s=>at('clear',s);
const both=f=>{ const a=f(); WX_ON=false; const b=f(); WX_ON=true; return [a,b]; };

test('Weather reach: the table names a season and a weather rule for each system it touches, and every row has text',()=>{
  fresh(); const by={}; for(const r of WX_SYS){ ok(r.t&&WX_SYS_NAME[r.sys],r.sys); ok(!!(r.s||r.w||r.f)); by[r.sys]=by[r.sys]||{s:0,w:0}; if(r.s) by[r.sys].s++; if(r.w) by[r.sys].w++; }
  ['nem','crypt','pit','exp','workshop','phyl'].forEach(k=>{ ok(by[k].s>0&&by[k].w>0,k+': a season and a weather'); });
  ok(Object.keys(by).length>=13,'13+ systems'); on(); S.day=1; ok(/in every house/.test(wxSysCxHTML()));
});
test('Weather reach: with the weather off every rule is null',()=>{
  fresh(); WX_ON=false; for(const r of WX_SYS) eq(wxRule(r.sys),null,r.sys); eq(wxToday().length,0); eq(wxK('crypt','gap',0),0);
});
test('Weather reach: Thaw\'s crypt, research and nemeses; never in High Sun',()=>{
  fresh(); on(); clearIn('thaw'); const g=crGap(); WX_ON=false; const g0=crGap(); WX_ON=true; eq(g[0],Math.max(1,g0[0]-1)); eq(crTrapG({g:100}),80); eq(rsStudyRP()-(WX_ON=false,rsStudyRP()),1); WX_ON=true;
  ok(wxK('nem','walk2')); clearIn('sun'); eq(crTrapG({g:100}),100); eq(wxK('nem','walk2',0),0); eq(wxK('research','study',0),0);
});
test('Weather reach: High Sun\'s Pit tournament, expeditions and the thick veil; the Long Dark\'s thin veil, lantern, study and corruption',()=>{
  fresh(); on(); clearIn('sun'); eq(wxK('pit','tour'),1.5); const R=wxRule('exp'); near(R.app,.05,1e-9); ok(R.haul<0); const c={boss:false,elite:false};
  const [a,b]=both(()=>spiritCh(c)); near(a-b,-.1,1e-9); ok(spiritCh({boss:true})===1||spiritCh({boss:true})>=b);
  clearIn('dark'); const [d,e]=both(()=>spiritCh(c)); near(d-e,.1,1e-9); const [l,l0]=both(()=>lanternCap()); eq(l-l0,1); const [s,s0]=both(()=>rsStudyRP()); eq(s-s0,1);
  eq(wxK('phyl','gain'),1.15); ok(wxK('pit','nowx')); clearIn('harvest'); eq(wxK('phyl','gain',1),1); S.ti=S.ti||{}; S.ti.constructs=1; const [p,p0]=both(()=>partTrophies()); eq(p-p0,-1); eq(wxK('brew','dose'),1);
  near(wxK('rift','rb',0),.01,1e-9); clearIn('thaw'); eq(wxK('rift','rb',0),0);
});
test('Weather reach: corruption grows faster in the Long Dark and doubles in blood rain',()=>{
  fresh(30); on(); if(typeof PHYL_ON==='undefined') return; PHYL_ON=true; clearIn('dark'); S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,14.6,1e-9);
  const d=dayOf('bloodrain','thaw')||dayOf('bloodrain','sun'); S.day=d; S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,18,1e-9); clearIn('thaw'); S.player.corr=10; corrAdd(4,'x'); near(S.player.corr,14,1e-9);
});
test('Weather reach: the Pit in a storm (never a killing blow) and in heat (20 turns, then HP); none in the Long Dark',()=>{
  fresh(20); on(); const mk=(side,n,hp,atk)=>Array.from({length:n},(_,j)=>({n:side+j,side,j,role:'vanguard',hp,maxHp:hp,atk}));
  at('storm','sun'); const r=pitSim(mk('p',1,1000,1),mk('f',1,1000,1),'',5); ok(r.log.some(x=>x[1]==='Lightning'),'lightning'); ok(r.mine[0].hp>0&&r.foes[0].hp>0);
  at('heat','sun'); const h=pitSim(mk('p',1,1000,2),mk('f',1,1000,1),'',5); eq(h.turns,20); ok(h.won,'decided on HP');
  clearIn('sun'); const c=pitSim(mk('p',1,1000,2),mk('f',1,1000,1),'',5); eq(c.turns,PIT_TURNS); ok(!c.won,'a timeout is a loss on a clear day');
});
test('Weather reach: fog and rain in the crypt; snow shows tonight\'s raid',()=>{
  fresh(); on(); const party=()=>[{n:'R',kind:'Tunnel Rat',role:'striker',hp:100,maxHp:100,atk:5,side:'f',j:0}];
  at('fog','thaw'); let res=crSim([{t:'stair',tr:['spikes'],posts:[]}],party(),false,1); ok(res.lines.some(l=>/for 19\b/.test(l[1])),'spikes +25%: '+res.lines.map(l=>l[1]).join('|'));
  clearIn('thaw'); res=crSim([{t:'stair',tr:['spikes'],posts:[]}],party(),false,1); ok(res.lines.some(l=>/for 15\b/.test(l[1])));
  at('rain','thaw'); eq(wxK('crypt','flood'),1); at('snow','dark'); eq(wxK('crypt','seen'),1); clearIn('dark'); eq(wxK('crypt','seen',0),0);
});
test('Weather reach: nemeses stay in snow, rise higher in blood rain, and hide in fog',()=>{
  fresh(); on(); at('snow','dark'); eq(wxK('nem','stay'),1); at('fog','thaw'); eq(wxK('nem','hide'),1);
  const d=dayOf('bloodrain','dark'); S.day=d; eq(nemRaise({avg:'x'}),NEM_RAISE+15); eq(nemRaise({}),0); clearIn('dark'); eq(nemRaise({avg:'x'}),NEM_RAISE);
});
test('Weather reach: scars ache in rain; heat ages the garden; blood rain deepens a line; Planting Day',()=>{
  fresh(20); on(); if(typeof SCAR_ON!=='undefined') SCAR_ON=true; S.player.scars=[{k:'battered',deep:0,rit:0,day:1}];
  at('rain','thaw'); near(scarSide(S.player.scars[0],'boon')[0][1],5*1.15,1e-9); clearIn('thaw'); near(scarSide(S.player.scars[0],'boon')[0][1],5,1e-9);
  S.garden=[{c:{name:'Tunnel Rat'},d:S.day,f:{}}]; at('heat','sun'); const d0=S.garden[0].d; gardenDawn(); eq(S.garden[0].d,d0-1); clearIn('sun'); gardenDawn(); eq(S.garden[0].d,d0-1);
  S.day=FEST_DAY; ok(festToday('thaw')); eq(wxK('scars','heal'),.5); eq(wxK('appr','tend'),5); S.day=FEST_DAY+1; eq(wxK('scars','heal',1),1);
  const bd=dayOf('bloodrain','harvest'); S.day=bd; eq(wxK('lines','step'),1);
});
test('Weather reach: the dawn page lists only the rules of systems you have opened',()=>{
  fresh(); on(); clearIn('dark'); const L=wxToday(); ok(!L.some(t=>/research point/.test(t)),'no Library yet'); S.build=Object.assign({},S.build,{library:1}); if(typeof RESEARCH_ON!=='undefined') RESEARCH_ON=true;
  ok(wxToday().some(t=>/research point/.test(t)),'the Library open'); S.mode='town'; ok(renderAll('dawn wx')!=null);
  VIEW.lang='tr'; try{ WX_SYS.forEach(r=>ok(trText(r.t)!==r.t,r.t)); } finally { VIEW.lang='en'; }
});
})();
