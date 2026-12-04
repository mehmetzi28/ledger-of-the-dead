// Fights one action can't skip, R39 (src/game-fights.js): the phase gate, siege ranks and banners, the Purge's two gates,
// a Brutal court, the crypt's initiative and the Pit turn by turn.
(function(){
const {test,ok,eq,near,fix,fresh,mkMinion,bossFight,foe,arena}=window.LOTD_T;
const town=(lv)=>{ fresh(lv||40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build={crypt:1,forge:1}; S.mode='town'; S.run=null; S.watches=WATCHES; S.dread=30; siegeTick(); return S.siege; };
const night=t=>{ const g=sg(); if(t>1) g.tier=t; S.siege.next=S.day; S.watches=0; endDay(); };
test('Top fights: a siege wave from tier 3 comes in two ranks; the second arrives on turn 2 whatever became of the first',()=>{
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r=S.run; ok(r.rank2&&r.rank2.length>=1); ok(r.enemies.every(e=>e.rk===1)&&r.rank2.every(e=>e.rk===2)); ok(r.enemies.every(RANK_FRONT));
  const n2=r.rank2.length, w=r.room; r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); eq(r.room,w,'the wave is not over'); eq(liveFoes().length,n2,'the second rank is here'); ok(!r.rank2);
  r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); ok(r.room>w||S.mode!=='battle','now it is');
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r2=S.run; r2.turn=1; rankTurn(r2); ok(r2.rank2,'not yet on turn 1'); r2.turn=2; rankTurn(r2); ok(!r2.rank2,'turn 2 brings it');
  town(40); mkMinion({lvl:40}); night(2); beginSiege(); ok(!S.run.rank2,'tier 2 is one rank');
  RANKS_ON=false; try{ town(40); mkMinion({lvl:40}); night(3); beginSiege(); ok(!S.run.rank2); } finally { RANKS_ON=true; }
});
test('Top fights: the phase gate holds a Brutal boss at its line until it acts; the twist shows; overkill is lost; not on Normal or Hard',()=>{
  const b=bossFight(1,30); b.hp=b.maxHp=10000; S.run.heat=2; ok(pgOn(b)); const L=Math.floor(b.maxHp*phaseAt());
  hurtFoe(b,99999,'phys'); eq(b.hp,L,'held at the line'); ok(b.pgate); hurtFoe(b,5000,'phys'); eq(b.hp,L,'nothing more this action'); checkPhase(); ok(b.phase2,'its twist shows');
  pgLift(b); hurtFoe(b,1000,'phys'); eq(b.hp,L-1000,'it acted: damage flows'); ok(T_('pgate')>=1);
  const c=bossFight(1,30); c.hp=c.maxHp=10000; S.run.heat=1; ok(!pgOn(c)); hurtFoe(c,99999,'phys'); ok(c.hp<=0,'Hard: no gate');
  PGATE_ON=false; try{ const d=bossFight(1,30); d.hp=d.maxHp=10000; S.run.heat=2; hurtFoe(d,99999,'phys'); ok(d.hp<=0); } finally { PGATE_ON=true; }
});
test('Top fights: the Purge is three waves of two ranks; the Grand Inquisitor holds at 66% and 33%, the second his Last Rite on the current rank',()=>{
  town(40); mkMinion({lvl:40}); sg().pd=1; night(5); beginSiege(); const r=S.run; ok(r.purge); eq(r.rooms,PURGE_WAVES);
  while(r.room<r.rooms-1){ for(let i=0;i<3&&S.run&&r.room===r.room;i++){ const w=r.room; const more=!!(r.rank2&&r.rank2.length); r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); if(!more||r.room!==w) break; } }
  const G=r.enemies.concat(r.rank2||[]).find(e=>e.boss); eq(G.base,'The Grand Inquisitor'); ok(G.gi); eq(G.pgAt,GI_GATES[0]); G.hp=G.maxHp=100000;
  hurtFoe(G,1e7,'phys'); eq(G.hp,Math.floor(G.maxHp*GI_GATES[0])); checkPhase(); ok(G.phase2); pgLift(G);
  const o=r.enemies.find(e=>e!==G&&e.hp>0); if(o) o.hp=Math.round(o.maxHp/2); const oh=o?o.hp:0;
  hurtFoe(G,1e7,'phys'); eq(G.hp,Math.floor(G.maxHp*GI_GATES[1]),'the second gate'); ok(G.lr); if(o) ok(o.hp>oh,'the Last Rite mends the rank');
  pgLift(G); hurtFoe(G,1e7,'phys'); ok(G.hp<=0||G.martyrU,'then it can fall');
});
test('Top fights: a Relic Bearer\'s banner keeps its rank from the first lethal blow while it stands',()=>{
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r=S.run; const f=r.enemies[0]; const rb=Object.assign(foe({hp:100}),{base:'Relic Bearer',name:'Relic Bearer',rk:f.rk}); r.enemies.push(rb);
  f.hp=50; hurtFoe(f,1000,'phys'); eq(f.hp,1,'held at 1 HP'); ok(f.bnU); hurtFoe(f,1000,'phys'); ok(f.hp<=0,'once each');
  const g=r.enemies.find(e=>e!==f&&e!==rb&&e.hp>0&&!e.boss)||Object.assign(foe({hp:100}),{rk:f.rk}); if(!r.enemies.includes(g)) r.enemies.push(g); rb.hp=0; g.hp=50; hurtFoe(g,1000,'phys'); ok(g.hp<=0,'the banner falls with its bearer');
});
test('Top fights: in the crypt the posts strike first in a vault, on the stairs and where they outrank the band',()=>{
  fresh(20); const P=[{lvl:10,hp:1}], B=[{lvl:5,hp:1}], B2=[{lvl:30,hp:1}];
  ok(crInit({t:'vault'},P,B2)); ok(crInit({t:'stair'},P,B2)); ok(crInit({t:'hall'},P,B),'they outrank the band'); ok(!crInit({t:'hall'},P,B2),'the band outranks them');
  RANKS_ON=false; try{ ok(!crInit({t:'hall'},P,B)); ok(crInit({t:'vault'},P,B2)); } finally { RANKS_ON=true; }
});
test('Top fights: a Pit bout turn by turn gives the bout at once for the same orders, and settles when it ends',()=>{
  fresh(30); S.mode='town'; S.build=Object.assign({},S.build,{yard:PIT_YARD}); S.ti=S.ti||{}; S.ti.rivalWins=1; const m=mkMinion({lvl:30,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1});
  const a=pitSim(pitMine([m.uid]),pitChamp(0),'guard',77), b=pitSim(pitMine([m.uid]),pitChamp(0),['guard'],77); eq(JSON.stringify(a.log),JSON.stringify(b.log),'one order or one a turn');
  const c=pitSim(pitMine([m.uid]),pitChamp(0),['guard','fury','focus'],77), d=pitSim(pitMine([m.uid]),pitChamp(0),['guard','fury','focus'],77,2); eq(JSON.stringify(c.log.filter(x=>x[0]<=2)),JSON.stringify(d.log),'step by step is the same bout'); ok(!d.done||c.turns<=2);
  if(!pitOpen()) return; ok(pitStepStart([m.uid],0)); ok(pitStepSt()); let out=null; for(let i=0;i<PIT_TURNS&&pitStepSt();i++) out=pitStep('guard'); ok(!pitStepSt(),'settled'); ok(out&&out.won!=null); eq(pitSt().day,S.day,'the day\'s bout is spent');
  const o=normalizeSave(JSON.parse(JSON.stringify(Object.assign(S,{pit:Object.assign(S.pit,{step:{u:[m.uid],o:['guard','junk'],b:0}})})))); ok(!o.pit.step,'a broken step is dropped'); delete S.pit.step;
});
test('Top fights: at Brutal a gate boss\'s court joins on turn 2; the battle header says what is coming',()=>{
  const b=bossFight(1,30); const r=S.run; r.heat=2; courtSetup(r,true); ok(r.addT); ok(/court arrives next turn/.test(fgRankTag(r))); const n=liveFoes().length; r.turn=2; rankTurn(r); eq(liveFoes().length,n+1); ok(!r.addT);
  r.heat=1; courtSetup(r,true); ok(!r.addT,'not on Hard'); ok(/Two ranks/.test(fgCxHTML()));
});
})();
