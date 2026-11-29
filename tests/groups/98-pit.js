// The Bone Pit, R27 PR A (src/game-pit.js): opening, the ladder of thirty, bouts at real stats with seeded dice and no
// shatter, orders, rewards (gold, tokens, Pit XP), one bout a day, the token shop, the save, the page, the Codex, Turkish.
(function(){
const {test,ok,eq,near,fresh,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const open=()=>{ S.build=Object.assign({},S.build,{yard:PIT_YARD}); if(!townOpen()) S.gate=Object.assign(S.gate||{},{}); };
test('The Pit: opens with the Yard at 2 or a rival win; thirty champions in five ranks of six, 1v1 to 3v3, stronger each step',()=>{
  fresh(20); S.mode='town'; ok(!pitOpen()||blRaw('yard')>=PIT_YARD||T_('rivalWins')>=1); S.build=Object.assign({},S.build,{yard:PIT_YARD});
  const towns=townOpen(); if(towns) ok(pitOpen(),'the Yard at 2'); S.build.yard=0; S.ti=S.ti||{}; S.ti=S.ti||{}; S.ti.rivalWins=1; if(towns) ok(pitOpen(),'a rival win');
  eq(PIT_CHAMPS.length,30); eq(PIT_RANKS.length,5); eq(pitRankOf(0),0); eq(pitRankOf(29),4); eq(pitSize(0),1); eq(pitSize(29),3);
  for(let i=0;i<30;i++){ const T=pitChamp(i); ok(T.length>=1&&T.length<=3&&T.every(u=>u.hp>0&&u.atk>0&&ROLES[u.role]),'champion '+i); for(const [n] of PIT_CHAMPS[i][1]) ok(DUNGEONS.some(D=>D.mobs.some(m=>m[0]===n)),'a gate kind: '+n); }
  const pow=i=>pitChamp(i).reduce((a,u)=>a+u.atk*2+u.maxHp/4,0); ok(pow(29)>pow(12)&&pow(12)>pow(0),'a curve');
  eq(new Set(PIT_CHAMPS.map(c=>c[0])).size,30,'unique names');
});
test('A bout: real stats, the same dice for the same day, orders change it, the longer side wins; nothing shatters, no watch',()=>{
  fresh(30); S.mode='town'; open(); const m=mkMinion({lvl:30,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1}); S.ti=S.ti||{}; S.ti.rivalWins=1;
  const a=pitSim(pitMine([m.uid]),pitChamp(0),'none',123), b=pitSim(pitMine([m.uid]),pitChamp(0),'none',123); eq(JSON.stringify(a.log),JSON.stringify(b.log),'seeded'); ok(a.won,'a level-30 guard beats Old Gnasher');
  eq(a.mine[0].maxHp,m.maxHp,'real HP'); eq(m.hp,m.maxHp,'the minion itself is untouched');
  const weak=mkMinion({lvl:1}); const c=pitSim(pitMine([weak.uid]),pitChamp(29),'none',5); ok(!c.won,'a level-1 rat loses to the Bone King');
  const f=pitSim(pitMine([m.uid]),pitChamp(10).slice(0,1),'fury',9); ok(f.turns>0);
  const w=S.watches, n=S.army.length; const r=pitFight([m.uid],'guard'); ok(r&&r.won); eq(S.watches,w,'no watch'); eq(S.army.length,n,'no shatter'); eq(pitSt().rank,1); eq(pitSt().tok,PIT_TOK[0]); ok(S.gold>0);
  ok(pitWhy([m.uid]).includes('One bout a day')); eq(pitFight([m.uid],'none'),null); S.day++; ok(!pitWhy([m.uid]));
  eq(pitWhy([m.uid,weak.uid]),'Pick 1 fighter.'); eq(T_('pitBouts'),1); eq(T_('pitWins'),1);
});
test('Rewards: Pit XP (more for a win, a Reserve minion never past the army\'s top), a rank title for six wins, the token shop',()=>{
  fresh(40); S.mode='town'; open(); S.ti=S.ti||{}; S.ti.rivalWins=1; const top=mkMinion({lvl:40,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1,traits:['stalwart']}); const lo=mkMinion({lvl:10}); S.army=S.army.filter(x=>x!==lo); S.reserve=[lo];
  const x0=lo.xp, l0=lo.lvl; S.pit={rank:0,tok:0}; pitFight([lo.uid],'none'); ok(lo.lvl>l0||lo.xp>x0,'the Reserve trains');
  S.pit={rank:0,tok:0}; for(let i=0;i<6;i++){ S.day++; const r=pitFight([top.uid],'guard'); ok(r&&r.won,'win '+i); }
  eq(pitSt().rank,6); eq(T_('pitRank0'),1); checkTitles(); ok(S.ti.got&&S.ti.got.pit_bronze,'Bronze of the Pit');
  const t0=pitSt().tok; ok(t0>=PIT_REROLL,'tokens'); const old=top.traits[0]; const nt=pitReroll(top.uid,0); ok(nt&&top.traits[0]!==old); eq(pitSt().tok,t0-PIT_REROLL);
  pitSt().tok=100; const n=S.army.length+(S.reserve||[]).length; ok(pitBodyWhy(7).includes('Beat')); const b=pitBody(0); ok(b&&b.elite&&b.kind==='Tunnel Rat'); eq(S.army.length+(S.reserve||[]).length,n+1); ok(pitBodyWhy(0).includes('already')); eq(pitSt().tok,100-PIT_BODY);
});
test('The save keeps and cleans the Pit; the Army tab shows it; the Codex page and Turkish',()=>{
  fresh(20); S.mode='town'; open(); S.ti=S.ti||{}; S.ti.rivalWins=1; S.pit={rank:99,tok:-4,beat:[0,0,1,77],bodies:[1,5],day:3,junk:1};
  const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(j.pit.rank,30); eq(j.pit.tok,0); eq(j.pit.beat.join(),'0,1'); eq(j.pit.bodies.join(),'1'); ok(!('junk' in j.pit)); const g={}; pitFix(g); ok(!('pit' in g));
  S.pit={rank:0,tok:7}; const m=mkMinion({lvl:20,traits:['venom']}); ui.tab='army'; ui.pitSel=[m.uid]; let h=renderAll('pit'); if(pitOpen()){ ok(h.includes('The Bone Pit')&&h.includes('data-a="pitgo"')&&h.includes('Old Gnasher')&&h.includes('data-a="pitrr"'),'the page');
    pitFight([m.uid],'none'); h=renderAll('pit after'); ok(h.includes('Last bout'),'the last bout'); }
  const c=cdx('pit'); ok(c.includes('The ladder')&&c.includes('The Bone King')&&c.includes('No quarter'),'codex');
  for(const x of ['The Bone Pit','Old Gnasher','No quarter',PIT_TAC.focus.d,'Next: Old Gnasher · 1v1 · level 3','Your fighters · 0/1','Bronze 1/6','7 tokens','Bronze of the Pit','A new trait from the Pit: Venomous.']) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
test('Betting (PR B): capped at 10% of gold, honest odds, the house keeps 5%; the exhibition once a day; House Edge',()=>{
  fresh(40); S.mode='town'; open(); S.ti=S.ti||{}; S.ti.rivalWins=1; S.gold=10000; const m=mkMinion({lvl:40,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1,traits:['stalwart']});
  eq(pitBetMax(),1000); const p=pitOdds(pitMine([m.uid]),pitChamp(0),'none',0); ok(p>.5&&p<=.95,'a sure win shows high odds'); eq(pitPay(100,.5),190);
  const r=pitFight([m.uid],'guard',5000); ok(r.won); eq(r.bet,1000,'capped'); ok(r.bw>=0&&r.bw<1000,'a favourite pays little'); eq(T_('betWins'),1);
  const g0=S.gold, ex=pitExBet(0,100); ok(ex); ok(S.gold!==g0); eq(pitExBet(0,100),null,'once a day'); eq(T_('bets'),2); S.day++; eq(pitExBet(0,1e9),null,'over the cap');
  const [a,b]=pitExhibit(); ok(a!==b&&PIT_CHAMPS[a]&&PIT_CHAMPS[b]);
});
test('Rematches (PR B): every seventh day the last champion calls you back; win pays, a loss or a decline costs a step; ignored, it lapses',()=>{
  fresh(40); S.mode='town'; open(); S.ti=S.ti||{}; S.ti.rivalWins=1; const m=mkMinion({lvl:40,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1,traits:['stalwart']});
  S.pit={rank:3,tok:0}; S.day=14; ok(pitDawn().includes('rematch')); eq(S.pit.ch.i,2); eq(pitOpp().k,'rematch'); const r=pitFight([m.uid],'guard'); ok(r.won&&r.k==='rematch'); eq(S.pit.rank,3); ok(!S.pit.ch);
  S.day=21; pitDawn(); ok(pitDecline()); eq(S.pit.rank,2); S.day=28; pitDawn(); S.day=35; ok(pitDawn().includes('never answered')); eq(S.pit.rank,1);
});
test('The tournament (PR B): day 23 of 25 from the fourth step, eight teams, three 3v3 rounds, a purse and a title; the Crown of the Pit',()=>{
  fresh(70); S.mode='town'; open(); S.ti=S.ti||{}; S.ti.rivalWins=1; const ms=[0,1,2].map(()=>mkMinion({lvl:72,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1,traits:['stalwart']}));
  S.player.lvl=70; ms.forEach(m=>{ m.lvl=72; syncMinion(m); m.hp=m.maxHp; });
  S.pit={rank:2,tok:0}; S.day=23; pitDawn(); ok(!S.pit.tour,'not from the third step'); S.pit.rank=8; S.day=48; ok(pitDawn().includes('tournament')); const T=S.pit.tour; eq(T.b.length,8); eq(T.b[0],-1); eq(new Set(T.b).size,8);
  eq(pitOpp().k,'tour'); eq(pitOppSize(pitOpp()),3); ok(pitWhy([ms[0].uid]).includes('Pick 3'));
  const u=ms.map(m=>m.uid); let r=pitFight(u,'guard'); ok(r.won,'quarter'); eq(S.pit.tour.b.length,4);
  S.day++; r=pitFight(u,'guard'); ok(r.won,'semi'); eq(S.pit.tour.b.length,2); S.day++; const t0=S.pit.tok; r=pitFight(u,'guard'); ok(r.won,'final'); ok(S.pit.tour.won); eq(S.pit.tok,t0+PIT_TOUR_TOK); eq(T_('tourWins'),1);
  S.day++; pitDawn(); S.day+=2; pitDawn(); ok(!S.pit.tour,'over');
  S.pit.rank=29; S.pit.day=null; delete S.pit.ch; ms.forEach(m=>{ m.atk=1e5; m.maxHp=m.hp=1e6; }); r=pitFight(u,'guard'); ok(r.won,'the Bone King falls'); ok(S.pit.crown); eq(T_('pitRank4'),1); ms.forEach(m=>{ syncMinion(m); m.hp=m.maxHp; });
  const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(j.pit.crown,1); S.pit.tour={d:1,b:[-1,99,3],r:0}; S.pit.ch={d:3,i:999}; const k=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!k.pit.tour&&!k.pit.ch);
  for(const x of ['Betting','Tournament','Tournament Champion','House Edge','Exhibition · Old Gnasher against The Bone King','Bet 100 on Old Gnasher (40%, pays 237)','Old Gnasher calls you back to the Pit for a rematch this week.','You win the tournament: +30 tokens, +2000 gold.']) ok(VIEW&&(VIEW.lang='tr',(()=>{ try{ return trText(x)!==x; } finally { VIEW.lang='en'; } })()),'Turkish: '+x);
  invariants();
});
})();
