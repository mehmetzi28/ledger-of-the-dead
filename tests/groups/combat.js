// ===== from 06-combat
// Combat tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Combat: Strike hits through armor, gives mana and ends the turn; Soul Siphon needs 8 mana, drains and heals (and 3 more)',()=>steps(
  ['Strike hits through armor, gives mana and ends the turn',()=>{
  const t=foe({hp:10000}); arena([t]); fix(.5); const P=S.player; P.mana=0;
  const d=H(pAtk()*pierceMul(strPen())); act('strike'); eq(t.hp,10000-d); eq(d,9,'Strength pierces a little armor'); eq(P.mana,4,'+3 strike, +1 per turn'); eq(S.run.turn,2); eq(P.hp,pMax()-1,'the foe hits back for 1');
}],
  ['Soul Siphon needs 8 mana, drains and heals',()=>{
  const t=foe({hp:10000}); arena([t]); fix(.5); const P=S.player;
  P.mana=7; act('siphon'); eq(S.run.turn,1,'no turn spent'); eq(P.mana,7);
  P.mana=20; P.hp=10; const d=H(pSiph()*pierceMul(SIPHON_PIERCE)); act('siphon'); eq(t.hp,10000-d); eq(S.run.souls,1,'a Soul'); eq(P.hp,10+Math.round(d*.35)-1); eq(P.mana,20-8+1);
}],
  ['Bone Ward shields you (capped at 60% max HP) and soaks hits first',()=>{
  arena([foe({atk:1})]); fix(.5); const P=S.player; P.mana=20; act('ward'); eq(P.shield,Math.min(Math.round(pMax()*.6),pWard())-1); eq(P.hp,pMax());
  P.mana=60; for(let i=0;i<5;i++) act('ward'); ok(P.shield<=Math.round(pMax()*.6));
  P.mana=5; const s=P.shield; act('ward'); eq(S.run.turn,7,'not enough mana: no turn'); ok(P.shield===s);
}],
  ['foe shields soak damage before HP, curses add damage',()=>{
  const e=foe({hp:100}); arena([e]); e.shield=8; hurtFoe(e,10); eq(e.shield,0); eq(e.hp,98);
  e.curse={mul:1.5,t:3}; hurtFoe(e,10); eq(e.hp,83); hurtFoe(e,1000); eq(e.hp,0,'HP never goes below zero');
}],
  ['a kill leaves a body, counts for the quest and bestiary, and wins the room',()=>{
  const t=foe({hp:1,lvl:1}); arena([t]); fix(.5); act('strike');
  eq(S.mode,'raise'); eq(S.run.corpses.length,1); eq(S.quest.kills,1); eq(S.kills['Tunnel Rat'],1); eq(S.player.xp,killXp(t)); ok(S.gold>0,'gold banked');
  eq(S.run.corpses[0].base,'Tunnel Rat'); ok(!S.run.corpses[0].tried);
}]
));

test('Combat: falling ends the run, costs XP and the room\'s gold and trophies; going deeper heals a little and resets cooldowns; leaving heals fully (and 2 more)',()=>steps(
  ['falling ends the run, costs XP and the room\'s gold and trophies',()=>{
  arena([foe({atk:9999})]); fix(.5); const P=S.player; P.xp=50; P.hp=1; S.run.gold=25; S.run.troph={'Tunnel Rat':2}; S.gold=7;
  act('strike'); eq(S.mode,'defeat'); eq(P.xp,50-Math.round(need(1)*DIFF.deathXp)); eq(S.run.gold,0); eq(Object.keys(S.run.troph).length,0); eq(S.gold,7); eq(S.ti.deaths,1);
  returnTown(); eq(S.mode,'town'); eq(P.hp,pMax());
}],
  ['going deeper heals a little and resets cooldowns; leaving heals fully',()=>{
  arena([foe({hp:1})]); fix(.5); act('strike'); const P=S.player; P.hp=10; S.run.cd={spear:2}; S.run.silence=2;
  descend(); eq(S.mode,'battle'); eq(S.run.room,1); eq(P.hp,10+Math.round(pMax()*DIFF.heal)); eq(Object.keys(S.run.cd).length,0); eq(S.run.silence,0); eq(S.run.enemies.length,3);
  flee(); eq(S.mode,'town'); eq(P.hp,pMax()); ok(S.notices.some(n=>/fled/.test(n.m)));
}],
  ['a strong necromancer clears the whole Rat Warren',()=>{
  const P=S.player; P.stats.strength=400; P.stats.constitution=300; P.hp=pMax(); startRun(0); let n=0;
  while(n++<300){ if(S.mode==='battle') act('strike'); else if(S.mode==='raise'){ if(S.run.cleared) break; descend(); } else break; }
  ok(S.run.cleared,'cleared'); eq(S.run.room,3); eq(S.ti.clr[0],1); eq(S.quest.clears,1); ok(S.kills['The Rat King']>=1);
  returnTown(); checkTitles(); ok(S.ti.got.g0,'Ratcatcher title');
}],
  ['foe menders heal hurt allies, weakened by armor',()=>{
  const md=foe({role:'mender',atk:10,hp:10000}), hurt=foe({hp:10,maxHp:100}); arena([md,hurt]); fix(.5); act('strike');
  eq(hurt.hp,10+Math.round(10*.9*(1-DIFF.armor[0])));
}]
));

test('Combat: minion menders heal you, reapers cleave a second foe; vanguards draw most enemy blows; the target can be chosen and moves on when it dies (and 1 more)',()=>steps(
  ['minion menders heal you, reapers cleave a second foe',()=>{
  const a=foe({hp:10000}), b=foe({hp:10000}); arena([a,b]); fix(.5);
  const md=mkMinion({role:'mender'}); md.atk=20; const rp=mkMinion({role:'reaper'}); rp.atk=100; S.player.hp=10;
  act('strike'); ok(S.player.hp>=10+18-2,'healed by the mender'); const d=H(100*dmgMul()); eq(b.hp,10000-Math.round(d*.5));
}],
  ['vanguards draw most enemy blows',()=>{
  arena([foe({hp:1e6,atk:1,role:'striker'})]); seed(5); const v=mkMinion({role:'vanguard'});   /* a striker reaches every row */ v.maxHp=v.hp=1e6; S.player.stats.constitution=1e4; S.player.hp=pMax();
  let onV=0; for(let i=0;i<300;i++){ const h=v.hp; act('strike'); if(v.hp<h) onV++; } ok(onV>170&&onV<260,'vanguard took '+onV+' of 300 blows');
}],
  ['the target can be chosen and moves on when it dies',()=>{
  const a=foe({hp:1}), b=foe({hp:1000}); arena([a,b]); setTarget(b.id); eq(S.run.target,b.id); setTarget('nope'); eq(S.run.target,b.id);
  setTarget(a.id); fix(.5); act('strike'); eq(currentTarget().id,b.id);
}],
  ['nothing happens on unknown actions or outside battle',()=>{ act('strike'); eq(S.mode,'town'); arena([foe()]); act('dance'); eq(S.run.turn,1); }]
));

})();

// ===== from 27-status-effects
// Status Effects tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Status: a new dose refreshes, it ticks each turn, then wears off; bleeding ignores your ward, can down minions, and can kill you (and 2 more)',()=>steps(
  ['a new dose refreshes, it ticks each turn, then wears off',()=>{
  const t=foe({hp:1000}); arena([t]); addDot(t,'poison',10,2); addDot(t,'poison',6,3); eq(t.dots.poison.d,10); eq(t.dots.poison.t,3); addDot(t,'poison',0.2,5); eq(t.dots.poison.t,3,'tiny doses are ignored');
  const pk=Math.round(10*(1-foeRes(t,'rot')));   /* poison is rot: the Rat Warren resists it */
  tickDots(); eq(t.hp,1000-pk); tickDots(); tickDots(); eq(t.hp,1000-3*pk); eq(t.dots,undefined); const dead=foe({hp:0}); addDot(dead,'poison',5,3); eq(dead.dots,undefined,'the dead cannot be poisoned');
}],
  ['bleeding ignores your ward, can down minions, and can kill you',()=>{
  arena([foe({hp:1e6})]); const P=S.player; P.shield=500; addDot(P,'bleed',7,2); tickDots(); eq(P.hp,pMax()-7); eq(P.shield,500);
  const m=mkMinion({}); m.hp=3; addDot(m,'burn',10,2); tickDots(); eq(m.hp,0); ok(S.run.log.some(l=>/succumbs/.test(l.m)));
  P.shield=0; P.hp=5; addDot(P,'bleed',50,2); fix(.5); act('strike'); eq(S.mode,'defeat','bled out');
}],
  ['enemy striker crits cause bleeding, Cinder Wave burns',()=>{
  const s=foe({role:'striker',atk:20,hp:1e6}); arena([s]); S.player.stats.constitution=200; S.player.hp=pMax(); seq([.5,.9,.5,.5,.1],.5); act('strike'); ok(S.player.dots&&S.player.dots.bleed,'bleeding after a crit'); eq(S.player.dots.bleed.d,6);
  fresh(); const b=bossFight(2); const m=mkMinion({}); m.hp=m.maxHp=1e5; S.player.stats.constitution=500; S.player.hp=pMax(); fireAbility(b); ok(S.player.dots.burn); ok(m.dots.burn);
}],
  ['Venomous minions poison what they hit',()=>{ const t=foe({hp:1e6}); arena([t],3); const m=mkMinion({traits:['venom']}); m.atk=200; fix(.5); act('strike'); ok(t.dots&&t.dots.poison); eq(t.dots.poison.d,Math.round(200*.15*pierceMul(.5))); ok(TRAITS.venom); }]
));

test('Status: a Healing Draught cures you, Dark Mending cures your whole side; effects end when you leave a room and never reach a save (and 1 more)',()=>steps(
  ['a Healing Draught cures you, Dark Mending cures your whole side',()=>{
  arena([foe({hp:1e6})]); const P=S.player; S.belt.hp=2; addDot(P,'bleed',5,3); fix(.5); act('pot:hp'); eq(P.dots,undefined,'drinkable even at full HP when bleeding'); eq(S.belt.hp,1);
  const m=mkMinion({}); S.player.skills.mend=1; S.player.mana=100; ok(!canUse('mend')); addDot(m,'burn',5,3); addDot(P,'burn',5,3); ok(canUse('mend'),'usable to cure alone'); act('sk:mend'); eq(m.dots,undefined); eq(P.dots,undefined);
}],
  ['effects end when you leave a room and never reach a save',()=>{
  arena([foe({hp:0,dead:true})]); fix(.5); const m=mkMinion({}); addDot(S.player,'bleed',3,3); addDot(m,'poison',3,3); const snap=snapshot(); eq(snap.player.dots,undefined); eq(snap.army[0].dots,undefined); ok(S.player.dots,'live game untouched');
  roomWon(); descend(); eq(S.player.dots,undefined); eq(m.dots,undefined);
  addDot(S.player,'bleed',3,3); flee(); eq(S.player.dots,undefined);
  eq(normalizeSave({v:2,player:{lvl:2,dots:{bleed:{d:9,t:9}}},army:[{role:'striker',lvl:1,rankI:0,name:'Imp',dots:{poison:{d:1,t:1}}}]}).player.dots,undefined);
}],
  ['Blight is a wound that halves healing, for you and for a foe mender',()=>{
  const t=foe({hp:1e6}); arena([t]); const P=S.player; P.stats.constitution=300; P.hp=10; const h0=healAlly(P,100); P.hp=10; addDot(P,'blight',5,2); const h1=healAlly(P,100); eq(h1,Math.round(h0*BLIGHT_HEAL)); ok(DOTS.blight&&DOTS.blight.tip);
  const mnd=foe({role:'mender',atk:100,hp:1000}), hurt=foe({hp:1000}); arena([mnd,hurt]); hurt.hp=100; fix(.5); act('strike'); const g0=hurt.hp-100;
  hurt.hp=100; addDot(hurt,'blight',1,5); act('strike'); ok(Math.abs((hurt.hp-100+1)-g0*BLIGHT_HEAL)<=2,'the mender heals half');
}]
));

test('Status: Sundered takes 25% more, Hexed deals 20% less, Chilled takes 20% more; they tick and end with the room (and 1 more)',()=>steps(
  ['Sundered takes 25% more, Hexed deals 20% less, Chilled takes 20% more; they tick and end with the room',()=>{
  const t=foe({hp:1e6}); arena([t]); hurtFoe(t,100); eq(1e6-t.hp,100); addSt(t,'sundered',2); hurtFoe(t,100); eq(1e6-t.hp,225); addSt(t,'chilled',2); hurtFoe(t,100); eq(1e6-t.hp,225+150);
  const P=S.player; P.stats.constitution=300; P.shield=0; P.hp=pMax(); hurtAlly(P,100); const a=pMax()-P.hp; P.hp=pMax(); addSt(P,'sundered',2); hurtAlly(P,100); ok(pMax()-P.hp>a,'you take more too'); clearSt(P);
  const f=foe({atk:100,hp:1e6}); arena([f]); P.stats.constitution=300; P.hp=pMax(); fix(.5); act('strike'); const d0=pMax()-P.hp; P.hp=pMax(); addSt(f,'hexed',2); act('strike'); near(pMax()-P.hp,d0*HEX_MUL,2);
  eq(f.st.hexed,1,'ticks at the end of the turn'); act('strike'); eq(f.st,undefined,'and wears off');
  addSt(P,'hexed',2); const m=mkMinion({}); addSt(m,'hasted',2); const snap=snapshot(); eq(snap.player.st,undefined); eq(snap.army[0].st,undefined);
  eq(normalizeSave({v:2,player:{lvl:2,st:{hexed:3}},army:[{role:'striker',lvl:1,rankI:0,name:'Imp',st:{hasted:1}}]}).player.st,undefined);
  flee(); eq(P.st,undefined); eq(m.st,undefined); ok(!addSt(foe({hp:0}),'hexed',2),'not on the dead'); ok(!addSt(t,'bogus',2));
}],
  ['Hasted units strike again for half at the end of the turn, on both sides',()=>{
  const t=foe({hp:1e6,atk:1}); arena([t]); const m=mkMinion({}); m.atk=200; addSt(m,'hasted',2); fix(.5); act('strike'); ok(S.run.log.some(l=>/is hasted and strikes Test Foe again for \d+/.test(l.m)));
  const e=foe({hp:1e6,atk:50}); arena([e]); S.army=[]; S.player.stats.constitution=300; S.player.hp=pMax(); addSt(e,'hasted',3); act('strike'); ok(S.run.log.some(l=>/is hasted and strikes you again/.test(l.m)));
  e.stun=1; S.run.log=[]; act('strike'); ok(!S.run.log.some(l=>/hasted/.test(l.m)),'a frozen foe does not follow up');
}]
));

test('Status: a Hasted strike carries Unholy Frenzy, like a normal minion hit (and 1 more)',()=>steps(
  ['a Hasted strike carries Unholy Frenzy, like a normal minion hit',()=>{
  const t=foe({hp:1e6,atk:1}); arena([t]); const m=mkMinion({}); m.atk=200; fix(.5); const blow=()=>{ addSt(m,'hasted',2); const h=t.hp; hasteStrikes(); return h-t.hp; };
  const d0=blow(); S.run.frenzy=2; S.run.frenzyMul=1.5; const d1=blow(); ok(d0>0); near(d1/d0,1.5,.02);
}],
  ['sources: vanguards and Crushing sunder, Necrotic blights, Hexing hexes, Swift hastes, Frenzy 3 hastes, Curse 3 hexes',()=>{
  const t=foe({hp:1e6}); arena([t]); const v=mkMinion({role:'vanguard'}); v.atk=50; fix(.05); act('strike'); ok(hasSt(t,'sundered'),'a vanguard hit 1 in 10');
  S.army=[]; delete t.st; const n=mkMinion({traits:['necrotic','hexing']}); n.atk=100; fix(.2); act('strike'); ok(t.dots&&t.dots.blight); ok(hasSt(t,'hexed'));
  S.army=[]; delete t.st; const c=mkMinion({traits:['crushing']}); c.atk=50; fix(.3); act('strike'); ok(hasSt(t,'sundered'));
  ok(AFFIX_TRAITS.every(k=>TRAITS[k]&&!TRAIT_IDS.includes(k)),'affix traits are never rolled');
  S.army=[]; const sw=mkMinion({traits:['swift']}); flee(); S.watches=3; startRun(0); eq(sw.st.hasted,2,'Swift: hasted as the room starts');
  const P=S.player; const t2=foe({hp:1e6}); arena([t2]); P.mana=999; P.skills.frenzy=3; fix(.5); act('sk:frenzy'); ok(S.army.every(m=>m.hp<=0||hasSt(m,'hasted')));
  P.skills.curse=2; act('sk:curse'); ok(!hasSt(t2,'hexed'),'rank 2: no hex'); delete t2.curse; S.run.cd={}; P.skills.curse=3; act('sk:curse'); ok(hasSt(t2,'hexed'),'rank 3 hexes');
}]
));

test('Status: foes apply them too: Sundering Blow, Plaguebearer, Sundering and Hexing elites, the Whisper Choir, Swift elites',()=>{
  const b=bossFight(1); const P=S.player; P.stats.constitution=500; P.hp=pMax(); fireAbility(b,'sunder'); ok(hasSt(P,'sundered'),'the Sundering Blow cracks your guard');
  const e=foe({atk:10,hp:1e6,elite:true,aff:['plague','sundering','hexing']}); arena([e]); S.army=[]; P.hp=pMax(); fix(.1); act('strike'); ok(P.dots&&P.dots.blight); ok(hasSt(P,'sundered')&&hasSt(P,'hexed'));
  clearAll(P); const w=foe({base:'Whisper Choir',name:'Whisper Choir',role:'mender',atk:10,hp:1e6}); arena([w]); fix(.1); act('strike'); ok(hasSt(P,'hexed'),'the Choir hexes');
  const s=foe({hp:1000,elite:true,aff:['swift']}); foeRise([s]); eq(s.st.hasted,3);
  ok(['plague','sundering','hexing','swift'].every(a=>AFFIX[a]&&TRAITS[AFFIX[a].trait]));
});
test('Status: pills with tooltips on every card in battle, in the Codex, and in Turkish',()=>{
  const t=foe({hp:1e6,shield:20}); arena([t]); const m=mkMinion({}); addDot(t,'blight',4,2); addSt(t,'sundered',2); t.stun=1; t.curse={mul:1.3,t:2}; addSt(m,'hasted',2); addSt(S.player,'hexed',2);
  const h=renderAll('pills'); ['p-blight','p-sundered','p-frozen','p-cursed','p-shield','p-hasted','p-hexed'].forEach(c=>ok(h.includes('pill '+c),c));
  ok(/title="Deals 20% less damage\. 2 turns left\."/.test(h)); ok(/title="Rot eats HP[^"]*4 damage a turn\. 2 turns left\."/.test(h));
  flee(); const c=cdx('status'); ['Blighted','Sundered','Hexed','Hasted','Chilled'].forEach(n=>ok(c.includes(n),'codex '+n)); ok(cdx('traits').includes('Necrotic')); ok(cdx('affixes').includes('Plaguebearer'));
  ['Blighted 2','Sundered 2','Hexed 2','Hasted 2','Chilled 2','Frozen 1','Cursed 2'].forEach(x=>ok(trText(x)!==x,x));
  [CONDS.hexed.desc+' 2 turns left.',DOTS.blight.tip+' 4 damage a turn. 2 turns left.',CONDS.hasted.desc+' 1 turn left.'].forEach(x=>{ const y=trText(x); ok(y!==x&&!/turns? left|damage a turn/.test(y),y); });
  Object.values(CONDS).forEach(C=>{ ok(trText(C.name)!==C.name,'tr '+C.name); ok(trText(C.desc)!==C.desc,'tr '+C.desc); });
});

})();

// ===== from 33-minion-commands
// Minion Commands tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Orders: each kind of minion takes one free order per room; Taunt makes foes hit only your vanguards for 2 turns (and 1 more)',()=>steps(
  ['each kind of minion takes one free order per room',()=>{
  arena([foe({hp:1e6})]); ok(!canCommand('vanguard'),'no vanguard'); const v=mkMinion({role:'vanguard'}); ok(canCommand('vanguard')); const t=S.run.turn;
  ok(command('vanguard')); eq(S.run.turn,t,'free'); ok(!command('vanguard'),'once a room'); eq(S.ti.commands,1);
  S.run.enemies=[foe({hp:0,dead:true})]; fix(.99); roomWon(); descend(); ok(canCommand('vanguard'),'again next room'); v.hp=0; ok(!canCommand('vanguard'),'not with the dead');
}],
  ['Taunt makes foes hit only your vanguards for 2 turns',()=>{
  const e=foe({hp:1e6,atk:5,role:'striker'}); arena([e]); const v=mkMinion({role:'vanguard'}); v.maxHp=v.hp=1e6; const P=S.player; seed(3); command('vanguard');   /* a striker: melee could not reach you past the front row anyway */
  for(let i=0;i<2;i++){ const hp=P.hp; act('strike'); eq(P.hp,hp,'turn '+i+': you are untouched'); } eq(S.run.taunt,0); let hit=false; for(let i=0;i<20&&!hit;i++){ const hp=P.hp; act('strike'); if(P.hp<hp) hit=true; } ok(hit,'after Taunt you can be hit again');
}],
  ['Focus makes strikers crit, Execute doubles reapers on weak foes, Bone Shield wards you',()=>{
  const t=foe({hp:1e6}); arena([t]); const s=mkMinion({role:'striker'}); s.atk=100; fix(.5); command('striker'); act('strike'); eq(1e6-t.hp,H(pAtk()*dmgMul())+Math.round(H(100*dmgMul())*1.8)); ok(!S.run.focus,'only one turn');
  fresh(); const w=foe({hp:3e5,maxHp:1e6}); arena([w]); const r=mkMinion({role:'reaper'}); r.atk=100; fix(.5); command('reaper'); act('strike'); eq(3e5-w.hp,H(pAtk()*dmgMul())+H(100*dmgMul()*2));
  fresh(); arena([foe()]); const m=mkMinion({role:'mender'}); m.atk=10; command('mender'); eq(S.player.shield,15);
}]
));

test('Orders: order buttons show in battle',()=>{ arena([foe()]); mkMinion({role:'vanguard'}); mkMinion({role:'mender'}); const h=renderAll('orders'); ok(/data-a="cmd" data-k="vanguard"/.test(h)&&/data-a="cmd" data-k="mender"/.test(h)); ACTIONS.cmd('mender'); ok(/Bone Shield &middot; given/.test(renderAll('given'))); });

test('Commands: Focus and Execute end with the room even when your own blow won it',()=>{
  fresh(10); arena([foe({hp:1})]); mkMinion({role:'striker'}); mkMinion({role:'reaper'});
  ok(command('striker')); ok(command('reaper')); act('strike'); eq(S.mode,'raise'); descend('fight');
  ok(!S.run.focus,'no free Focus in the next room'); ok(!S.run.execute,'no free Execute');
});
// Guard (game-faith-story.js): the vanguard order that costs your turn and takes one killing blow
const guardRoom=(atk)=>{ fresh(10); const a=foe({name:'Grim Biter',hp:1e6,atk:atk||50,role:'striker'}); arena([a]); const v=mkMinion({role:'vanguard'}); v.maxHp=v.hp=1e6; const P=S.player; P.hp=1; P.shield=0; fix(.99); a.it={k:'atk',t:'p'}; return {a,v,P}; };
test('Orders: Guard costs your turn, and a front-row vanguard takes the blow that would kill you at SB_TAKE (and 2 more)',()=>steps(
  ['Guard costs your turn, and a front-row vanguard takes the blow that would kill you at SB_TAKE',()=>{
  let {a,v,P}=guardRoom(); const t=S.run.turn; ok(canGuard()); act('guard'); eq(S.run.turn,t+1,'Guard was your turn'); eq(S.mode,'battle','saved'); eq(P.hp,1);
  ok(S.run.log.some(l=>/^Guard: .+ steps in front of you and takes the killing blow\.$/.test(l.m)),'logged'); const took=v.maxHp-v.hp; ok(took>0); ok(!canGuard(),'once per room'); const t1=S.run.turn; act('guard'); eq(S.run.turn,t1,'refused the second time');
  ({a,v,P}=guardRoom()); a.it={k:'atk',t:fxKey(v)}; act('strike'); near(took/(v.maxHp-v.hp),SB_TAKE,.05,'at SB_TAKE of the same blow');
}],
  ['Guard holds only until your next turn and lets survivable hits through',()=>{
  let {a,v,P}=guardRoom(); P.hp=pMax(); a.atk=2; act('guard'); ok(P.hp<pMax(),'a hit you survive lands on you'); eq(v.hp,v.maxHp,'the vanguard is untouched');
  P.hp=1; a.atk=50; a.it={k:'atk',t:'p'}; act('strike'); eq(S.mode,'defeat','gone at your next turn: it was spent on nothing'); ok(!S.run.felled.c||!S.run.felled.c.includes('guard'),'given this room: not listed');
  ({a,v,P}=guardRoom()); act('strike'); eq(S.mode,'defeat','no Guard, no save'); ok(S.run.felled.c.includes('guard')); ok(renderAll('recap').includes('Guard was not used.'));
}],
  ['Guard covers a telegraphed boss move, unlike Taunt',()=>{
  fresh(); const b=bossFight(5); S.run.enemies.forEach(e=>{ if(e!==b) e.hp=1e6, e.maxHp=1e6, e.stun=5; }); b.charging=true; b.move='decree'; const v=mkMinion({role:'vanguard'}); v.maxHp=v.hp=1e7; fix(.99); S.player.hp=1; S.player.shield=0;
  act('guard'); eq(S.mode,'battle','the Decree landed on the vanguard'); eq(S.player.hp,1); ok(v.hp<v.maxHp);
}]
));

test('Orders: Guard needs a living vanguard in the front row, comes back each room and after a Retry; button, key, Codex, Turkish',()=>{
  let {v}=guardRoom(); v.row='b'; ok(!canGuard(),'back row'); const t=S.run.turn; act('guard'); eq(S.run.turn,t,'refused: no turn spent'); v.row='f'; v.hp=0; ok(!canGuard(),'downed');
  ({v}=guardRoom()); mkMinion({role:'reaper'}); v.role='striker'; ok(!canGuard(),'only a vanguard');
  ({v}=guardRoom()); S.player.hp=pMax(); snapRoom(); act('guard'); ok(!canGuard()); S.player.hp=0; defeat(); ok(retryRoom()); ok(canGuard(),'back after a Retry');
  wonRoom(0); descend('fight'); ok(canGuard(),'back in the next room');
  let h=renderAll('guard'); ok(/data-a="act" data-k="guard"[^>]*>Guard<kbd>G<\/kbd>/.test(h),'the button'); ok(keysHTML().includes('Guard (uses your turn)'));
  if(NODE){ const t2=S.run.turn; window.__listeners.keydown[0]({key:'g',preventDefault(){},target:{}}); eq(S.run.turn,t2+1,'G guards'); }
  fresh(); ok(cdx('orders').includes('Unlike Taunt'),'Codex');
  ok(trText(GUARD.desc)!==GUARD.desc&&trText('Guard was not used.')==='Siper kullanılmadı.','Turkish'); ok(trText('Guard: Bonehound steps in front of you and takes the killing blow.').startsWith('Siper:'));
  ok(trText('Guard: Bonehound plants itself before you. The next blow that would kill you is its to take.').startsWith('Siper:'));
});
})();

// ===== from 62-combat-depth
// Combat Depth tests: foe intents, status combos and the reworked rank-3 choices. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Intents: every foe plans its next action, the card shows it, and the foe does exactly that (and 2 more)',()=>steps(
  ['every foe plans its next action, the card shows it, and the foe does exactly that',()=>{
  const a=foe({hp:1e6,atk:30}), b=foe({hp:1e6,atk:30}); arena([a,b]); const m=mkMinion({role:'striker'}); m.hp=m.maxHp=1e5;
  planFoes(); ok(a.it&&a.it.k==='atk'&&b.it,'both planned');
  a.it={k:'atk',t:fxKey(m)}; b.it={k:'atk',t:'p'}; S.mode='battle'; const h=renderAll('intents'); ok(/class="intent i-atk"[^>]*>.*Attacks Mn\d+/.test(h)&&/Attacks you/.test(h),'shown on the cards');
  const mh=m.hp, ph=S.player.hp; fix(.5); act('strike'); ok(m.hp<mh,'the minion it named took the blow'); ok(S.player.hp<ph,'you took the other');
  ok(a.it&&b.it,'planned again for the next turn');
}],
  ['re-rolled when the target falls or Taunt pulls the foe away; a frozen foe loses its action',()=>{
  const a=foe({hp:1e6,atk:30}); arena([a]); const m=mkMinion({role:'striker'}), v=mkMinion({role:'vanguard'}); v.hp=v.maxHp=1e5;
  a.it={k:'atk',t:fxKey(m)}; m.hp=0; ok(!intentOk(a),'a fallen target'); planFoes(); ok(a.it.t!==fxKey(m),'rolled again');
  m.hp=m.maxHp; a.it={k:'atk',t:'p'}; S.run.cmd={}; command('vanguard'); ok(!intentOk(a),'Taunt pulls it away'); const vh=v.hp, ph=S.player.hp; fix(.5); act('strike'); ok(v.hp<vh&&S.player.hp===ph,'it hits the vanguard instead');
  a.it={k:'atk',t:'p'}; a.stun=1; S.mode='battle'; ok(/Frozen/.test(intentInfo(a).txt)); const p2=S.player.hp; act('strike'); eq(S.player.hp,p2,'frozen: no blow'); ok(a.it,'a fresh plan after the freeze');
}],
  ['the same target weights as before (vanguards 5, everyone else 2)',()=>{
  const a=foe({hp:1e6,role:'striker'}); arena([a]); const v=mkMinion({role:'vanguard'}); mkMinion({role:'striker'}); seed(77);   /* a ranged foe: the row rule leaves the weights alone */ let n=0; const N=4000;
  for(let i=0;i<N;i++){ delete a.it; rollIntent(a); if(a.it.t===fxKey(v)) n++; } near(n/N,5/9,.03);
}]
));

test('Intents: menders plan a heal, bosses show their next move',()=>{
  const md=foe({role:'mender',hp:1e6,atk:20}), hurt=foe({hp:100,maxHp:1000}); arena([md,hurt]); planFoes(); eq(md.it.k,'heal'); eq(md.it.t,hurt.id); ok(/Heals Test Foe/.test(intentInfo(md).txt));
  fix(.5); S.player.hp=pMax(); act('strike'); ok(hurt.hp>100-H(pAtk())||S.run.log.some(l=>/mends/.test(l.m)),'it mended');
  const b=bossFight(1); b.abilT=1; S.mode='battle'; const i=intentInfo(b); eq(i.k,'abil'); ok(i.txt.includes(BOSS_ABIL[b.abil].name)); b.abilT=3; planFoes(); eq(intentInfo(b).k,'atk');
});
test('Combos: Frostbreak, Spreading Rot, Fizzle, Breach and Swift Blow',()=>{
  const P=S.player, t=foe({hp:1e6}); arena([t]); fix(.5); t.stun=1; addSt(t,'chilled',2); const base=H(pAtk()*pierceMul(strPen())); act('strike');
  ok(1e6-t.hp>=Math.round(Math.round(base*CHILL_MUL)*FROSTBREAK)-2,'50% more'); ok(S.run.log.some(l=>/^Frostbreak/.test(l.m)),'logged');
  // Spreading Rot
  const x=foe({hp:1e6}), y=foe({hp:1e6}); arena([x,y],2); setLvl(40); master('blast'); P.mana=99; S.run.corpses=[corpse({bl:20})]; act('sk:blast'); ok(x.dots&&x.dots.blight&&y.dots&&y.dots.blight,'the blight spreads'); ok(S.run.log.some(l=>/Spreading Rot/.test(l.m)));
  const z=foe({hp:1e6}); arena([z]); S.run.corpses=[corpse()]; S.run.cd={}; P.mana=99; act('sk:blast'); ok(!(z.dots&&z.dots.blight),'no blight, no spread');
  // Fizzle
  const s=foe({role:'striker',hp:1e6,atk:40}); arena([s]); addSt(s,'hexed',3); s.it={k:'atk',t:'p'}; fix(.1); act('strike'); ok(!(P.dots&&P.dots.bleed),'a hexed foe opens no wound'); ok(S.run.log.some(l=>/^Fizzle/.test(l.m)));
  // Breach
  const k=foe({hp:1e6}); arena([k],3); S.army=[]; const rp=mkMinion({role:'reaper'}); rp.atk=100; addSt(k,'sundered',3); S.run.cmd={}; command('reaper'); fix(.5); const h0=k.hp; act('strike');
  ok(S.run.log.some(l=>/^Breach/.test(l.m)),'Breach logged'); ok(h0-k.hp>H(pAtk()*pierceMul(strPen())*SUNDER_MUL)+H(100*dmgMul())*SUNDER_MUL,'armor ignored');
  // Swift Blow
  const w=foe({hp:1e6}); arena([w]); S.army=[]; const vm=mkMinion({role:'striker',traits:['venom']}); addSt(vm,'hasted',2); delete w.dots; fix(.5); hasteStrikes(); ok(w.dots&&w.dots.poison,'the follow-up poisons'); ok(S.run.log.some(l=>/^Swift Blow: .* is poisoned/.test(l.m)));
  ok(S.run.fx[w.id]&&S.run.fx[w.id].c==='Swift Blow','a floating word on the card');
});
test('Rank 3: Necrotic Edge, Reap and Deathless Will choices each work in normal play',()=>{
  const P=S.player, t=foe({hp:1e6}); arena([t]); setLvl(40); fix(.5); P.mana=999;
  master('reap'); const d0=(()=>{ S.run.cd={}; const h=t.hp; act('sk:reap'); return h-t.hp; })(); P.skMod.reap='a'; S.run.cd={}; let h=t.hp; act('sk:reap'); near(h-t.hp,d0*MOON_HIGH,2,'Harvest Moon above the line');
  P.skMod.reap='b'; P.hp=100; S.run.cd={}; act('sk:reap'); ok(P.hp>100,'Soul Reap heals on every reap');
  master('edge'); P.skMod.edge='a'; fix(.01); act('strike'); ok(hasSt(t,'sundered'),'Rending: a crit sunders');
  P.skMod.edge='b'; fix(.5); delete t.dots; act('strike'); ok(t.dots&&t.dots.bleed,'Bloodletting: the target bleeds');
  master('deathless'); P.skMod.deathless='a'; P.mana=0; act('strike'); const g1=P.mana; P.skMod.deathless='b'; P.mana=0; act('strike'); eq(g1-P.mana,DEEP_REGEN,'Deep Well: a mana more each turn');
  P.hp=pMax(); P.shield=0; delete P.skMod.deathless; hurtAlly(P,200); const full=pMax()-P.hp; P.hp=pMax(); P.skMod.deathless='b'; hurtAlly(P,200); ok(pMax()-P.hp<full,'Iron Will at full HP');
  eq(normalizeSave({v:2,player:{lvl:40,skills:{reap:3,edge:3,deathless:3},skMod:{reap:'a',edge:'b',deathless:'b'}}}).player.skMod.reap,'a','saved choices stay valid');
});

})();

// ===== from 66-rows
// Front and back rows: defaults, the melee reach rule both ways, Taunt, row switching and saves, the battle and Army tab display,
// the Codex section and Turkish (src/game-gate-rules.js ROWS, src/game-runs.js act, src/ui-screens.js).
(function(){
const {test,ok,eq,fresh,foe,arena,mkMinion,seed,renderAll,cdx}=window.LOTD_T;

test('Rows: vanguards and reapers stand in front, strikers, menders and you at the back; bosses in front (and 1 more)',()=>steps(
  ['vanguards and reapers stand in front, strikers, menders and you at the back; bosses in front',()=>{
  fresh(); const m=r=>mkMinion({role:r});
  eq(rowOf(S.player),'b'); eq(rowOf(m('vanguard')),'f'); eq(rowOf(m('reaper')),'f'); eq(rowOf(m('striker')),'b'); eq(rowOf(m('mender')),'b');
  eq(rowOf(foe({role:'vanguard'})),'f'); eq(rowOf(foe({role:'reaper'})),'f'); eq(rowOf(foe({role:'striker'})),'b'); eq(rowOf(foe({role:'mender'})),'b'); eq(rowOf(foe({role:'striker',boss:true})),'f');
  const s=m('striker'); s.row='f'; eq(rowOf(s),'f','a chosen row wins');
}],
  ['foe melee strikes only the front row while it stands; ranged foes and bosses reach anyone',()=>{
  fresh(); const a=foe({hp:1e6}); arena([a]); const v=mkMinion({role:'vanguard'}), st=mkMinion({role:'striker'}); seed(11);
  for(let i=0;i<300;i++){ delete a.it; rollIntent(a); if(a.it.t!==fxKey(v)) throw new Error('a melee foe planned to hit '+a.it.t); }
  a.it={k:'atk',t:'p'}; ok(!intentOk(a),'a plan on the back row is rolled again'); planFoes(); eq(a.it.t,fxKey(v));
  a.role='striker'; const seen=new Set(); for(let i=0;i<300;i++){ delete a.it; rollIntent(a); seen.add(a.it.t); } ok(seen.has('p')&&seen.has(fxKey(st)),'a striker reaches the back row');
  a.role='vanguard'; a.boss=true; const sb=new Set(); for(let i=0;i<300;i++){ delete a.it; rollIntent(a); sb.add(a.it.t); } ok(sb.has('p'),'a boss reaches every row'); a.boss=false;
  a.role='vanguard'; v.hp=0; const s2=new Set(); for(let i=0;i<300;i++){ delete a.it; rollIntent(a); s2.add(a.it.t); } ok(s2.has('p'),'with the front row down, melee reaches you');
}]
));

test('Rows: the foe phase does what the intent says, and a vanguard moved back is not a front row (and 2 more)',()=>steps(
  ['the foe phase does what the intent says, and a vanguard moved back is not a front row',()=>{
  fresh(); const a=foe({hp:1e6,atk:20}); arena([a]); const v=mkMinion({role:'vanguard'}); v.maxHp=v.hp=1e6; S.player.hp=S.player.maxHp=pMax(); seed(4);
  for(let i=0;i<30;i++){ const hp=S.player.hp; act('strike'); eq(S.player.hp,hp,'turn '+i+': you are behind the front row'); }
  v.row='b'; let hit=false; for(let i=0;i<30&&!hit;i++){ const hp=S.player.hp; act('strike'); if(S.player.hp<hp) hit=true; } ok(hit,'nobody in front: you can be hit');
}],
  ['Taunt pulls melee onto your vanguards even in the back row',()=>{
  fresh(); const a=foe({hp:1e6}); arena([a]); const v=mkMinion({role:'vanguard'}); v.row='b'; mkMinion({role:'reaper'}); S.run.taunt=2; seed(9);
  for(let i=0;i<200;i++){ delete a.it; rollIntent(a); if(a.it.t!==fxKey(v)) throw new Error('Taunt lost a blow to '+a.it.t); }
}],
  ['your melee hits the foe front row, strikers and your Strike reach the back',()=>{
  fresh(); const f=foe({name:'Front Foe',hp:1e6,role:'vanguard'}), b=foe({name:'Back Foe',hp:1e6,role:'mender'}); arena([f,b]); setTarget(b.id);
  const v=mkMinion({role:'vanguard'}), s=mkMinion({role:'striker'}); seed(2); act('strike'); const L=S.run.log.map(l=>l.m).join('|');
  ok(L.includes(v.nick+' hits Front Foe'),'vanguard hits the front: '+L); ok(L.includes(s.nick+' hits Back Foe'),'striker reaches the back'); ok(/You strike Back Foe/.test(L),'you hit whom you choose');
  f.hp=0; S.run.log=[]; act('strike'); ok(S.run.log.some(l=>l.m.startsWith(v.nick+' hits Back Foe')),'front row down: melee reaches the back');
}]
));

test('Rows: a vanguard or reaper in the back row strikes for half damage; strikers lose nothing; switched out of battle only, saved on the minion, junk repaired on load',()=>steps(
  ['a vanguard or reaper in the back row strikes for half damage; strikers lose nothing',()=>{
  fresh(); const v=mkMinion({role:'vanguard'}), s=mkMinion({role:'striker'}); eq(rowK(v),1); eq(rowK(s),1);
  v.row='b'; eq(rowK(v),BACK_MELEE); eq(BACK_MELEE,.5); s.row='f'; eq(rowK(s),1,'a striker in front keeps full damage');
  const run=row=>{ fresh(); const f=foe({name:'Dummy',hp:1e7,atk:0}); arena([f]); const m=mkMinion({role:'vanguard'}); m.atk=1000; m.row=row; seed(5); const h=f.hp; S.player.atk=0; act('strike'); return h-f.hp; };
  const front=run('f'), back=run('b'); ok(back<front*.7&&back>front*.3,'back '+back+' vs front '+front);
}],
  ['switched out of battle only, saved on the minion, junk repaired on load',()=>{
  fresh(); const v=mkMinion({role:'vanguard'}); S.mode='town'; ACTIONS.mrow(String(v.uid)); eq(v.row,'b'); ACTIONS.mrow(String(v.uid)); eq(v.row,'f');
  arena([foe()]); ACTIONS.mrow(String(v.uid)); eq(v.row,'f','no switching mid-fight');
  S.mode='town'; S.run=null; v.row='b'; const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.army[0].row,'b','kept');
  const j=JSON.parse(JSON.stringify(S)); j.army[0].row='side'; eq(normalizeSave(j).army[0].row,undefined,'junk dropped: the role decides');
}]
));

test('Rows: battle shows Front and Back, the Army tab toggles them, the Codex explains, all in Turkish too',()=>{ VIEW.army='cards';   /* the full minion cards */
  fresh(); const v=mkMinion({role:'vanguard'}); mkMinion({role:'striker'}); arena([foe({role:'vanguard'}),foe({role:'striker'})]);
  let h=renderAll('battle'); eq((h.match(/class="row-l"/g)||[]).length,4,'two rows a side'); ok(h.indexOf('>Front<')<h.indexOf('>Back<')); ok(!/data-a="mrow"/.test(h),'no switch in battle');
  S.mode='town'; S.run=null; ui.tab='army'; h=renderAll('army'); ok(new RegExp('data-a="mrow" data-k="'+v.uid+'"').test(h)&&/Front row/.test(h)&&/Back row/.test(h));
  VIEW.army='compact'; ok(/data-a="mrow"[^>]*>Front</.test(renderAll('compact'))); VIEW.army='cards';
  ok(/Rows/.test(cdx('roles'))&&/What ignores rows/.test(cdx('roles')));
  try{ VIEW.lang='tr'; ['Front','Back','Front row','Back row','Move to back','Move to front','Rows','Melee','Reach','Back-row melee','What ignores rows'].forEach(t=>ok(trText(t)!==t,'untranslated: '+t));
    ok(trText('Vanguard · Front row')==='Öncü · Ön sıra','a card tag');
    const nodes=codexSection('roles').replace(/<[^>]+>/g,'|').split('|').map(x=>x.replace(/&#39;/g,"'")).filter(x=>/Rows|row|Taunt pulls/.test(x)); ok(nodes.length>=4); nodes.forEach(x=>ok(trText(x)!==x,'untranslated: '+x)); } finally { VIEW.lang='en'; }
});
})();

// ===== from 71-knowledge
// Bestiary knowledge on foe intents (by mastery tier), the second planned intent (e.it2), the order hints and the Codex page
// (src/game-gate-rules.js planFoes, nextInfo, foeKnow, orderHints; src/game-runs.js allyDr, blowCounters; src/ui-screens.js intentHTML, cmdHTML).
(function(){
const {test,ok,eq,fix,seed,fresh,foe,arena,mkMinion,renderAll,bossFight}=window.LOTD_T;
const kills=(name,n)=>{ S.kills=S.kills||{}; S.kills[name]=n; };
const card=e=>{ const h=renderAll('knowledge'), i=h.indexOf('data-u="'+e.id+'"'); ok(i>=0,'the foe card is drawn'); return h.slice(i,h.indexOf('</button>',i)); };

test('Knowledge: unstudied shows the action only; Studied adds the blow after reduction and ward and a crit mark; Known adds the next move and affixes',()=>{
  fresh(); const a=foe({name:'Grim Biter',base:'Tunnel Rat',role:'striker',atk:300,aff:['vampiric']}); arena([a]); planFoes(); a.it={k:'atk',t:'p'}; kills('Tunnel Rat',0);
  let c=card(a); ok(c.includes('Attacks you')&&!c.includes('about ')&&!c.includes('then likely')&&!c.includes('can crit'),'action only');
  kills('Tunnel Rat',25); const P=S.player; P.shield=40; c=card(a);
  ok(c.includes('about '+aboutN(Math.max(0,allyDr(P,300)-40))),'damage after reduction and ward: '+c); ok(c.includes('can crit'),'a striker can crit'); ok(!c.includes('then likely'),'not yet Known');
  kills('Tunnel Rat',75); c=card(a); const n=nextInfo(a); ok(n&&c.includes('then likely')&&c.includes(n.txt),'Known: the move after');
  ok(c.includes(AFFIX.vampiric.desc),'Known: the affix explained in the tooltip');
});
test('Knowledge: Mastered gives boss signature numbers, Ledgered the answers you hold; a boss needs 6/15/35 kills',()=>{
  fresh(); const b=bossFight(5); giveAbility(b,'decree'); b.abilT=1; planFoes(); const P=S.player; P.shield=0; mkMinion({role:'striker'});
  kills(b.base,5); let c=card(b); ok(c.includes('Gathers for Royal Decree')&&!c.includes('kn-ans')&&!c.includes('then likely'),'too few kills: no knowledge');
  kills(b.base,6); c=card(b); ok(c.includes('then likely')&&c.includes('Will use Royal Decree'),'Known boss: then it lands');
  ok(!c.includes('>you '),'not yet Mastered');
  kills(b.base,15); c=card(b); const d=allyDr(P,Math.round(pMax()*.45)); ok(c.includes('you '+d),'Mastered: exact damage to you '+d);
  kills(b.base,35); c=card(b); ok(c.includes('kn-ans')&&c.includes('Bone Ward')&&c.includes('Focus')&&!c.includes('>Taunt<'),'Ledgered: ward and focus, no Taunt for a Decree');
  P.shield=5; ok(!card(b).includes('>Bone Ward<'),'a ward already up is not offered');
  b.charging=true; b.move='decree'; P.shield=0; c=card(b); ok(c.includes('Charging: Royal Decree')&&c.includes('you '+d)&&c.includes('Focus breaks this'),'the charge banner carries it too');
});
test('Knowledge: the second intent is truthful: promoted and then carried out, re-rolled only when it no longer holds (and 1 more)',()=>steps(
  ['the second intent is truthful: promoted and then carried out, re-rolled only when it no longer holds',()=>{
  fresh(); seed(4242); const A=foe({name:'Foe A',role:'striker',atk:2,hp:1e7}), B=foe({name:'Foe B',role:'vanguard',atk:2,hp:1e7}); arena([A,B]);
  ['vanguard','striker','mender','reaper'].forEach(r=>{ const m=mkMinion({role:r}); m.maxHp=m.hp=1e6; }); S.player.hp=1e6; S.player.lvl=50; planFoes();
  for(let t=0;t<8;t++){ const want=[A,B].map(e=>e.it2&&Object.assign({},e.it2)); act('strike'); eq(S.mode,'battle');
    [A,B].forEach((e,i)=>{ eq(JSON.stringify(e.it),JSON.stringify(want[i]),'turn '+t+': the shown next move became the plan'); });
    const plan=[A,B].map(e=>e.it); S.run.log=[]; act('strike'); const L=S.run.log.map(x=>x.m).join('|');
    [A,B].forEach((e,i)=>{ const tg=allies().find(a=>fxKey(a)===plan[i].t); ok(L.includes(e.name+' hits '+(tg.id==='p'?'you':nameOf(tg))),'carried out: '+e.name+' on '+plan[i].t); }); }
  const r=S.run, v=S.army.find(m=>m.role==='vanguard'); r.taunt=1; delete A.it2; planFoes(); eq(A.it2.t,fxKey(v),'rolled under Taunt'); ok(A.it2.tn);
  r.taunt=0; delete A.it; planFoes(); ok(!A.it.tn,'Taunt lapsed: the promoted move is rolled again');
  const tgt=allies().find(a=>fxKey(a)===A.it2.t); if(tgt.id!=='p'){ tgt.hp=0; planFoes(); ok(A.it2.t!==fxKey(tgt),'its target fell: rolled again'); }
}],
  ['a boss move turn keeps its planned blow, which the card showed as the next move',()=>{
  fresh(); fix(.5); const b=bossFight(1); giveAbility(b,'bonewall'); b.abilT=1; mkMinion({role:'vanguard'}).maxHp=1e6; S.player.hp=S.player.maxHp=1e6; planFoes(); kills(b.base,6);
  const said=nextInfo(b), it=JSON.stringify(b.it); eq(said.txt,planTxt(b,b.it).txt); act('strike'); ok(b.shield>0,'the wall went up'); eq(JSON.stringify(b.it),it,'the blow is kept for its next turn');
}]
));

test('Knowledge: menders heal whoever is most hurt when the move comes up, as a fresh roll would',()=>{
  fresh(); fix(.5); const m=foe({name:'Mender',role:'mender',hp:1000}), x=foe({name:'X',hp:1000}); arena([m,x]); mkMinion({role:'vanguard'}); planFoes();
  eq(m.it2.k,'atk','nobody hurt: it attacks'); x.hp=100; delete m.it; planFoes(); eq(m.it.k,'heal'); eq(m.it.t,x.id,'the promoted attack gives way to a heal');
});
test('Order hints: Taunt pulls, Bone Shield ward, Execute marks, Focus on a charge; each gone once its order is given',()=>{
  fresh(); const a=foe({name:'A',role:'striker',atk:5}), b=foe({name:'B',role:'striker',atk:5,hp:300,maxHp:1000}); arena([a,b]);
  const v=mkMinion({role:'vanguard'}), s=mkMinion({role:'striker'}), md=mkMinion({role:'mender'}); mkMinion({role:'reaper'}); planFoes();
  a.it={k:'atk',t:'p'}; b.it={k:'atk',t:fxKey(s)}; let h=renderAll('hints'); ok(h.includes('pulls 2'),'two blows to pull');
  b.it={k:'atk',t:fxKey(v)}; ok(renderAll('hints').includes('pulls 1'),'a blow already on a vanguard is not counted');
  S.player.shield=0; const w=Math.min(Math.round(pMax()*.6),Math.round(md.atk*1.5)); ok(renderAll('hints').includes('+'+w+' ward'),'Bone Shield ward');
  ok(card(b).includes('kn-exe')&&!card(a).includes('kn-exe'),'Execute marks the foe below 40%');
  command('vanguard'); command('mender'); command('reaper'); h=renderAll('hints'); ok(!h.includes('pulls ')&&!h.includes('kn-exe')&&!/ord-h/.test(h),'given: hints hidden');
  fresh(); const c=bossFight(5); c.charging=true; c.move='decree'; mkMinion({role:'striker'}); ok(card(c).includes('Focus breaks this')); command('striker'); ok(!card(c).includes('Focus breaks this'),'Focus given');
});
test('Knowledge: drawing it never touches Math.random or the game state; the same seeded fight ends the same whether or not its knowledge is drawn',()=>steps(
  ['drawing it never touches Math.random or the game state',()=>{
  fresh(); const b=bossFight(5); giveAbility(b,'cinder'); b.abilT=2; const e=foe({name:'Low',role:'striker',hp:100,maxHp:1000,aff:['vampiric']}); S.run.enemies.push(e);
  ['vanguard','striker','mender','reaper'].forEach(r=>mkMinion({role:r})); planFoes(); kills(b.base,99); kills(e.base,999);
  renderAll('warm-up');   // the bounty board is made on first sight, with its own rolls
  const before=JSON.stringify(S.run)+JSON.stringify(S.player), R=Math.random; Math.random=()=>{ throw new Error('random during render '+new Error().stack.split('\n').slice(2,6).join(' < ')); };
  try{ renderAll('no rng'); b.charging=true; b.move='cinder'; renderAll('no rng, charging'); delete b.charging; delete b.move; } finally { Math.random=R; }
  eq(JSON.stringify(S.run)+JSON.stringify(S.player),before,'nothing changed');
}],
  ['the same seeded fight ends the same whether or not its knowledge is drawn',()=>{
  const fight=draw=>{ fresh(); renderAll('warm-up'); seed(9); const A=foe({name:'A',role:'striker',atk:30,hp:4000}), B=foe({name:'B',role:'mender',atk:20,hp:3000}); arena([A,B]);
    ['vanguard','striker','mender'].forEach(r=>mkMinion({role:r,lvl:20})); planFoes(); kills('Tunnel Rat',999);
    const L=[]; let shown=false; for(let t=0;t<12&&S.mode==='battle';t++){ if(renderAll('fight').includes('class="kn')) shown=true; S.run.log=[]; act('strike'); L.push(S.run.log.map(x=>x.m)); }
    ok(shown===draw,'knowledge drawn: '+draw); return JSON.stringify([L,S.player.hp,S.army.map(m=>m.hp),A.hp,B.hp]); };
  const K=foeKnow, O=orderHints, on=fight(true); let off;   // off: the same screens drawn with the Ledger silent
  try{ foeKnow=()=>({lv:0}); orderHints=()=>({}); off=fight(false); } finally { foeKnow=K; orderHints=O; }
  eq(on,off);
}]
));

test('Safety: the same seeded fight ends with identical state whether or not render() runs each turn',()=>{
  const fight=draw=>{ fresh(); renderAll('warm-up'); seed(9); const A=foe({name:'A',role:'striker',atk:30,hp:4000}), B=foe({name:'B',role:'mender',atk:20,hp:3000}); arena([A,B]);
    ['vanguard','striker','mender','reaper'].forEach(r=>mkMinion({role:r,lvl:20})); planFoes(); kills('Tunnel Rat',999);
    for(let t=0;t<12&&S.mode==='battle';t++){ if(draw) renderAll('fight'); act('strike'); }
    return JSON.stringify([S.run,S.player,S.army,S.mode]); };
  eq(fight(true),fight(false));
});
test('Knowledge: the Codex explains it, and all of it reads in Turkish',()=>{
  const cx=codexSection('basics'); ok(cx.includes('What the Ledger tells you')&&cx.includes('Ledgered'));
  try{ VIEW.lang='tr';
    ['about 120','can crit','you 85','army 40','vanguard 60','then likely','Focus breaks this','pulls 3','12 ward','Taunt pulls this onto a vanguard','Bone Ward soaks it','Grave Chill freezes it first','Focus breaks it',
     'A striker: its blow can crit for 80% more and open a wound','Below 40% HP: Execute doubles your reapers\' blows on it this turn'].forEach(t=>ok(trText(t)!==t,'untranslated: '+t));
    const i=cx.indexOf('What the Ledger tells you'), part=cx.slice(i,cx.indexOf('<p class="group-h">Lore',i)); part.replace(/<[^>]+>/g,'|').split('|').map(x=>x.replace(/&#39;/g,"'").trim()).filter(x=>/[A-Za-z]/.test(x)).forEach(x=>ok(trText(x)!==x,'untranslated: '+x));
  } finally { VIEW.lang='en'; }
});
})();

// ===== from 77-tether-souls
// The Soul Tether (src/game-faith-story.js tetherBlow, hurtAlly in src/game-runs.js) and one soul per boss (soulBound, src/game-runs.js).
(function(){
const {test,ok,eq,fix,fresh,foe,arena,mkMinion,corpse,raiseScene,renderAll,cdx}=window.LOTD_T;
// a striker that will hit you this turn for about atk, and a sturdy vanguard; you at full HP with no ward
const room=(atk,row)=>{ fresh(10); const a=foe({name:'Grim Biter',hp:1e6,atk,role:'striker'}); arena([a]); const v=mkMinion({role:'vanguard'}); v.maxHp=v.hp=1e6; if(row) v.row=row;
  const P=S.player; P.hp=pMax(); P.shield=0; fix(.99); a.it={k:'atk',t:'p'}; return {a,v,P}; };

test('Tether: while a minion holds the front row, one foe blow takes at most half your max HP and the minion takes the rest (and 1 more)',()=>steps(
  ['while a minion holds the front row, one foe blow takes at most half your max HP and the minion takes the rest',()=>{
  const {v,P}=room(5000), cap=Math.round(pMax()*TETHER); act('strike');
  eq(S.mode,'battle','you stand'); eq(P.hp,pMax()-cap,'exactly the cap');
  ok(v.maxHp-v.hp>4000,'the vanguard took the rest'); ok(S.run.log.some(l=>/^Soul Tether: .+ takes \d+ of the blow for you\.$/.test(l.m)),'logged'); ok(T_('tethered')>=1,'counted');
}],
  ['no front row, no tether; a small blow is not touched; Bone Ward soaks first; damage over time is never tethered',()=>{
  let {v,P}=room(5000,'b'); act('strike'); eq(S.mode,'defeat','a back-row army cannot hold the blow'); eq(v.hp,v.maxHp,'and takes none of it');
  ({v,P}=room(5)); act('strike'); ok(P.hp<pMax()&&P.hp>pMax()-20,'a small blow lands on you'); eq(v.hp,v.maxHp,'the tether stays out of it');
  ({v,P}=room(5000)); const cap=Math.round(pMax()*TETHER); P.shield=100; act('strike'); eq(P.shield,0,'the ward went first'); eq(P.hp,pMax()-cap,'then the cap');
  ({v,P}=room(1)); const d=Math.round(pMax()*.9), want=P.hp-allyDr(P,d); hurtAlly(P,d); eq(P.hp,want,'not a blow: no cap'); eq(v.hp,v.maxHp);
}]
));

test('Tether: the blow previews and Guard count it; the battle shows a Tethered pill; Codex and Turkish',()=>{
  let {v,P}=room(5000); const cap=Math.round(pMax()*TETHER);
  eq(afterWard(P,99999),cap,'previews are capped'); v.row='b'; eq(afterWard(P,99999),99999,'not without a front row'); v.row='f';
  mkMinion({role:'vanguard'}); act('guard'); ok(S.run.guard!=null,'Guard given'); S.run.enemies[0].it={k:'atk',t:'p'}; act('strike');
  ok(S.run.guard!=null||!S.run.log.some(l=>/^Guard: .+ steps in front/.test(l.m)),'a held blow does not spend Guard'); ok(S.run.log.some(l=>/^Soul Tether:/.test(l.m)));
  ({v,P}=room(1)); const h=renderAll('tether pill'); ok(/class="pill p-shield" title="Soul Tether: [^"]+ stands in front\./.test(h)&&h.includes('Tethered'),'the pill on you');
  ok(cdx('roles').includes('Soul Tether'),'Codex row');
  ok(trText('Soul Tether: Vesk takes 120 of the blow for you.').startsWith('Ruh Bağı:'),'log in Turkish'); ok(trText(TETHER_TXT)!==TETHER_TXT,'rule in Turkish');
});

test('Souls: a boss already serving you will not rise again; another boss will; the Reserve and raids count; a release frees the soul',()=>{
  fresh(20); const k=mkMinion({name:'The Rat King',kind:'The Rat King',role:'reaper',boss:true,lvl:10});
  const r=raiseScene([corpse({name:'The Rat King',base:'The Rat King',role:'reaper',boss:true,lvl:3}),corpse({name:'The Crypt Warden',base:'The Crypt Warden',role:'reaper',rankI:1,boss:true,lvl:6})],20);
  const [c1,c2]=r.corpses; ok(soulBound(c1)&&!soulBound(c2)); eq(raiseChance(c1),0); eq(saltChance(c1),0); ok(raiseChance(c2)>0,'another boss is fine');
  S.player.mana=pMana(); S.salts=1; const mana=S.player.mana; tryRaise(c1.id,true); eq(S.player.mana,mana,'no mana spent'); eq(S.salts,1,'no salt spent'); ok(!c1.tried,'not tried');
  ok(r.events.some(e=>e.m==="The Rat King's soul is already bound to you."),'told why');
  const h=renderAll('bound'); ok(h.includes('Soul already bound'),'raise screen'); ok(!new RegExp('data-a="raise" data-k="'+c1.id+'"').test(h),'no raise button for it');
  S.army=S.army.filter(m=>m!==k); S.reserve=[k]; ok(soulBound(c1),'in the Reserve'); S.reserve=[]; S.raids=[{units:[k]}]; ok(soulBound(c1),'on a raid');
  S.raids=[]; ok(!soulBound(c1),'released: free again'); ok(raiseChance(c1)>0); ok(!soulBound(corpse({base:'Tunnel Rat'})),'ordinary bodies never');
  S.mode='town'; S.run=null; ok(cdx('raising').includes('One soul per boss'),'Codex'); ok(trText(SOUL_BOUND)!==SOUL_BOUND&&trText("The Rat King's soul is already bound to you.")!=="The Rat King's soul is already bound to you.",'Turkish');
});
})();

// ===== from 79-command
// Command (src/game-player.js cmdPow/cmdSync): the hero draws on the army's power; raised Tower minions follow the Throne's curve (src/game-data.js twMinion).
(function(){
const {test,ok,eq,near,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,renderAll,cdx,invariants}=window.LOTD_T;
const st=(s,c,i)=>{ Object.assign(S.player.stats,{strength:s,constitution:c,intelligence:i,will:4}); };

test('Command: the army\'s power is its three strongest minions averaged over three places; Strength, Intelligence and Constitution take their shares',()=>{
  fresh(30); st(0,0,0); const a=mkMinion({lvl:30,rankI:5}), b=mkMinion({lvl:10}), w=mkMinion({lvl:40,rankI:5}); w.wall=true;
  let c=cmdPow(); eq(c.a,Math.round((a.atk+b.atk)/CMD_TOP),'empty places count as nothing; the siege wall is not the army'); eq(c.h,Math.round((a.maxHp+b.maxHp)/CMD_TOP));
  const base={atk:pAtk(),siph:pSiph(),hp:pMax()}; cmdSync(); eq(pAtk(),base.atk,'no Strength, no share'); eq(pMax(),base.hp);
  st(20,30,40); syncArmy(); cmdSync(); const p0={atk:Math.round(3+20*2.2+S.player.lvl+G('atk')),siph:Math.round(6+40*2.8+S.player.lvl+G('siph'))};
  eq(cmdAtk(),Math.round(cmd().a*20*CMD_STR/100)); eq(pAtk(),p0.atk+cmdAtk(),'Strike'); eq(pSiph(),p0.siph+cmdSiph(),'Siphon, and the skills built on it'); eq(cmdHp(),Math.round(cmd().h*30*CMD_CON/100)); ok(cmdHp()>0);
  for(let i=0;i<4;i++) mkMinion({lvl:30,rankI:5}); cmdSync(); const top=S.army.filter(m=>!m.wall).map(m=>m.atk).sort((x,y)=>y-x).slice(0,3); eq(cmd().a,Math.round(top.reduce((x,y)=>x+y,0)/3),'only the three strongest count'); ok(S.army.filter(m=>!m.wall).length>3); invariants('command');
});

test('Command: measured as each room begins and on the way home, never mid-fight; a stronger army never heals you, a weaker one caps your HP (and 1 more)',()=>steps(
  ['measured as each room begins and on the way home, never mid-fight; a stronger army never heals you, a weaker one caps your HP',()=>{
  fresh(30); st(10,60,10); mkMinion({lvl:30,rankI:5}); mkMinion({lvl:30,rankI:5}); mkMinion({lvl:30,rankI:5}); cmdSync(); S.player.hp=pMax();
  arena([foe({hp:999})]); const hp=pMax(), atk=pAtk(); ok(hp>S.player.lvl*4+60*CON_HP,'Constitution draws on the army');
  S.army.forEach(m=>{ m.hp=0; }); S.army.length=0; eq(pMax(),hp,'a minion lost mid-fight changes nothing until the next room'); eq(pAtk(),atk);
  roomStart(S.run.enemies); ok(pMax()<hp,'the next room measures again'); ok(S.player.hp<=pMax(),'and caps your HP');
  const lo=pMax(); S.player.hp=10; mkMinion({lvl:40,rankI:5}); roomStart(S.run.enemies); ok(pMax()>lo); eq(S.player.hp,10,'a stronger army is no heal'); invariants('rooms');
  returnTown(); eq(S.player.hp,pMax(),'home: full HP at the new measure');
}],
  ['saves keep a sound measure and measure an old or damaged one again',()=>{
  fresh(30); st(10,10,10); mkMinion({lvl:30,rankI:5}); cmdSync(); const want=JSON.stringify(cmd());
  eq(JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(S))).player.cmd),want,'kept');
  const g=JSON.parse(JSON.stringify(S)); delete g.player.cmd; eq(JSON.stringify(normalizeSave(g).player.cmd),want,'an old save measures its army');
  const j=JSON.parse(JSON.stringify(S)); j.player.cmd={a:'x',h:-5}; eq(JSON.stringify(normalizeSave(j).player.cmd),want,'junk measured again');
  S.player.cmd={a:NaN}; eq(cmdAtk(),0,'a broken measure reads as none'); ok(isFinite(pMax()));
}]
));

test('Command: the status panel line, the Codex row and Turkish',()=>{
  fresh(30); st(10,10,10); mkMinion({lvl:30,rankI:5}); cmdSync(); S.mode='town';
  const h=renderAll('status'); ok(h.includes('Command: +'+cmdAtk()+' Strike, +'+cmdSiph()+' Siphon, +'+cmdHp()+' max HP'),'the line');
  const c=cdx('basics'); ok(c.includes('strongest minions')&&c.includes(CMD_STR+'% of that attack per Strength point')&&c.includes('Now: +'+cmdAtk()+' Strike'),'Codex');
  eq(trText('Command: +5 Strike, +3 Siphon, +40 max HP'),'Komuta: +5 Vuruş, +3 Emme, +40 azami can');
  fresh(1); S.mode='town'; ok(!/Command: \+/.test(renderAll('none')),'no army, no line');
});

test('Tower minions: like a Throne of Ash minion of their level plus 1% per floor; no more runaway from the floor curve',()=>{
  fresh(60); const s=mobStats(5,60,1,1,true,false), t=twMinion(90,60,1,1,true,false);
  eq(t.hp,Math.round(s.hp*(1+TW_MINION*90))); eq(t.atk,Math.max(1,Math.round(s.atk*(1+TW_MINION*90))));
  ok(towerStats(90,60,1,1,true,false).hp>t.hp*50,'the foe curve itself is untouched');
  const m=mkMinion({name:'Archdevil Vael',kind:'Archdevil Vael',tw:80,boss:true,lvl:60,role:'reaper',rankI:5}), g=mkMinion({name:'The Pale Sovereign',kind:'The Pale Sovereign',boss:true,lvl:60,role:'reaper',rankI:5});
  ok(m.maxHp>g.maxHp&&m.maxHp<g.maxHp*2,'a floor-80 warden: stronger than a Throne boss, not hundreds of times'); eq(JSON.stringify(minionBase(m)),JSON.stringify(twMinion(80,60,1,1,true,false)));
  ok(cdx('tower').includes('% stronger for each floor it fell on'),'Codex');
});
})();

// ===== from 80-damage-types
// Damage types (src/game-data.js DAMAGE TYPES): every hit carries a type; where foes stand sets their weaknesses and resistances.
(function(){
const {test,ok,eq,near,fix,H,fresh,setLvl,foe,arena,mkMinion,renderAll,cdx}=window.LOTD_T;
const armorId=()=>Object.keys(ITEM).find(id=>ITEM[id].slot==='armor'&&!ITEM[id].uq&&ITEM[id].tier>=3);
const weaponId=()=>Object.keys(ITEM).find(id=>ITEM[id].slot==='weapon'&&!ITEM[id].uq&&ITEM[id].tier>=3);

test('Damage types: five types; every gate, the Tower, the Rift and sieges have a profile; the Rift rolls one weakness and one resistance per depth',()=>{
  fresh(); eq(DT_IDS.join(),'phys,shad,frost,fire,rot'); eq(GATE_RES.length,DUNGEONS.length); eq(GATE_HITS.length,DUNGEONS.length);
  GATE_RES.forEach((p,i)=>{ ok(DT_IDS.some(t=>p[t]<0),'gate '+i+' has a weakness'); ok(DT_IDS.some(t=>p[t]>0),'gate '+i+' has a resistance'); ok(Object.keys(p).every(t=>DTYPE[t]),'known types'); ok(DTYPE[GATE_HITS[i]]); });
  eq(placeRes({di:2}),GATE_RES[2]); eq(placeRes({tw:7,di:5}),TOWER_RES); eq(placeRes({siege:1,di:3}),SIEGE_RES); eq(JSON.stringify(placeRes(null)),'{}','outside a run');
  for(let n=1;n<=60;n++){ const r=riftRes(n), w=DT_IDS.filter(t=>r[t]<0), s=DT_IDS.filter(t=>r[t]>0); eq(w.length,1,'one weakness at depth '+n); eq(s.length,1,'one resistance at depth '+n); ok(w[0]!==s[0]); eq(JSON.stringify(riftRes(n)),JSON.stringify(r),'the same every time'); eq(JSON.stringify(placeRes({rift:n,di:5})),JSON.stringify(r)); }
  ok(new Set([1,2,3,4,5,6,7,8,9,10].map(n=>JSON.stringify(riftRes(n)))).size>=4,'depths differ');
});
test('Damage types: a resistance or weakness scales a hit once, after armor and before a shield; untyped hits are physical',()=>{
  fresh(10); const a=foe({hp:1e6}), b=foe({hp:1e6}), c=foe({hp:1e6,shield:100}); arena([a,b,c],2);   /* the Ashen Barrow: weak to frost, resists fire strongly */
  hurtFoe(a,1000,'frost'); eq(1e6-a.hp,1250,'weak: +25%'); hurtFoe(b,1000,'fire'); eq(1e6-b.hp,500,'strong resistance: -50%');
  const h=a.hp; hurtFoe(a,1000); eq(h-a.hp,1000,'no type is physical, and the Barrow has no physical profile'); eq(a.lt,'phys');
  hurtFoe(a,1000,'bogus'); eq(a.lt,'phys','an unknown type is physical');
  hurtFoe(c,200,'fire'); eq(c.shield,0,'the shield soaks what is left after the resistance'); eq(1e6-c.hp,0); hurtFoe(c,1000,'frost'); eq(1e6-c.hp,1250);
  a.res={frost:.25}; const h2=a.hp; hurtFoe(a,1000,'frost'); eq(h2-a.hp,1000,'a foe\'s own resistance adds to the place\'s');
  a.res={fire:.9}; const h3=a.hp; hurtFoe(a,1000,'fire'); eq(h3-a.hp,Math.round(1000*(1-FOE_RES_MAX)),'capped at '+FOE_RES_MAX);
});
test('Damage types: every source of your damage carries its type',()=>{
  const lt=(setup,key)=>{ fresh(30); const t=foe({hp:1e8,maxHp:1e8}); arena([t],4); fix(.5); S.player.mana=500; if(setup) setup(t); act(key); return t.lt; };
  eq(lt(null,'strike'),'phys'); eq(lt(null,'siphon'),'shad');
  eq(lt(()=>{ S.player.skills.spear=1; },'sk:spear'),'phys'); eq(lt(()=>{ S.player.skills.chill=1; },'sk:chill'),'frost'); eq(lt(()=>{ S.player.skills.reap=1; },'sk:reap'),'shad');
  eq(lt(()=>{ S.player.skills.blast=1; S.run.corpses=[{id:'cx',name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:1,tried:false}]; },'sk:blast'),'rot');
  fresh(30); const t=foe({hp:1e8,maxHp:1e8}); arena([t],4); fix(.5);
  for(const [k,ty] of [['poison','rot'],['blight','rot'],['burn','fire'],['bleed','phys']]){ t.dots={}; t.dots[k]={d:10,t:1}; tickDots(); eq(t.lt,ty,k+' ticks are '+ty); }
  const m=mkMinion({lvl:20}); const typeOf=tr=>{ m.traits=tr; return minionType(m); };
  eq(typeOf([]),'phys'); eq(typeOf(['rimeborn']),'frost'); eq(typeOf(['glaciermaul']),'frost'); eq(typeOf(['cinderborn']),'fire'); eq(typeOf(['pyreheart']),'fire');
  eq(typeOf(['venom']),'rot'); eq(typeOf(['necrotic']),'rot'); eq(typeOf(['plaguebearer']),'rot'); eq(typeOf(['witchrot']),'rot'); eq(typeOf(['bloodfiend']),'shad');
  m.traits=['shatterwrought']; delete m.swt; const seen=[]; for(let i=0;i<4;i++){ seen.push(minionType(m)); minionOnHit(m,t); } eq(seen.join(),'frost,fire,frost,fire','Shatterwrought alternates with its chill and burn');
  m.traits=['rimeborn']; S.army=[m]; t.dots={}; delete t.dots; act('strike'); eq(t.lt,'frost','a minion\'s hit carries its type');
});
test('Damage types: gear lines resist one type (armor only) or add damage of one type (weapon and relic only)',()=>{
  fresh(30); const types=['fres','frres','rres','sres'], dmg=['fdmg','frdmg','rdmg','sdmg'];
  ok(types.concat(dmg).every(k=>ROLL_KEYS[k]&&STATL[k]&&STATL[k][1]==='%'),'roll keys with labels');
  for(let i=0;i<300;i++){ const a=rollItem(armorId())||[], w=rollItem(weaponId())||[]; ok(!a.some(r=>dmg.includes(r[0])),'no damage line on armor'); ok(!w.some(r=>types.includes(r[0])),'no resistance line on a weapon'); }
  eq(rollKeys('armor').filter(k=>dmg.includes(k)).length,0); eq(rollKeys('relic').filter(k=>types.includes(k)).length,0); ok(rollKeys('relic').includes('sdmg')&&rollKeys('armor').includes('fres'));
  ok(Math.round(ROLL_KEYS.fres*TM[5])<=21,'a best roll stays near 20%');
  const it={u:++S.uid,id:armorId()}; S.inv.push(it); for(let i=0;i<60;i++){ const l=rollLine(it,[]); ok(!dmg.includes(l[0]),'enchanting armor never adds a damage line'); }
});
test('Damage types: your resistance softens typed hits, burns and wounds, up to its cap; physical has none; typed minions resist their element',()=>{
  fresh(30); arena([foe({hp:1e6})],2); const P=S.player; S.equip.armor={u:++S.uid,id:armorId(),ro:[['fres',20]]};
  eq(allyRes(P,'fire'),.2); eq(allyRes(P,'phys'),0); eq(allyRes(P,'frost'),0);
  P.hp=pMax(); P.shield=0; P.stats.constitution=400; P.hp=pMax(); const h=P.hp; hurtAlly(P,1000,'fire'); eq(h-P.hp,Math.round(allyDr(P,1000)*.8),'a fire hit is 20% softer');
  P.hp=pMax(); const h2=P.hp; hurtAlly(P,1000,'phys'); eq(h2-P.hp,allyDr(P,1000),'physical is not resisted');
  P.hp=pMax(); P.dots={burn:{d:100,t:1}}; const h3=P.hp; tickDots(); eq(h3-P.hp,80,'a burn tick is softened too');
  S.equip.armor.ro=[['fres',90]]; eq(allyRes(P,'fire'),RES_CAP,'capped');
  const m=mkMinion({lvl:10,traits:['cinderborn']}); eq(allyRes(m,'fire'),TRAIT_RES.cinderborn[1]); eq(allyRes(m,'frost'),0); m.traits=['shatterwrought']; eq(allyRes(m,'frost'),.25,'compounds count as both halves');
});
test('Damage types: strikers hit with their place\'s type, vanguards and menders physical; Frost-touched and Burning elites',()=>{
  fresh(30); const s=foe({role:'striker'}), v=foe({role:'vanguard'}), md=foe({role:'mender'}); arena([s,v,md],2);
  eq(foeHitType(s),'fire'); eq(foeHitType(v),'phys'); eq(foeHitType(md),'phys'); S.run.di=1; eq(foeHitType(s),'frost');
  S.run.tw=5; eq(foeHitType(s),TOWER_HITS); delete S.run.tw; S.run.siege=1; eq(foeHitType(s),SIEGE_HITS); delete S.run.siege;
  v.aff=['frosty']; eq(foeHitType(v),'frost'); v.aff=['burning']; eq(foeHitType(v),'fire');
  ok(AFFIX.frosty&&AFFIX.burning&&AFFIX_IDS.includes('frosty')&&AFFIX_IDS.includes('burning')); eq(AFFIX.frosty.trait,'rimeborn'); eq(AFFIX.burning.trait,'cinderborn');
  const P=S.player; fix(0); v.atk=50; const tx=foeOnHit(v,P); ok(P.dots&&P.dots.burn,'Burning burns'); ok(/burning/.test(tx));
  P.stats.constitution=400; delete P.dots; v.aff=['frosty']; foeOnHit(v,P); ok(hasSt(P,'chilled'),'Frost-touched chills 1 time in 3'); P.hp=pMax(); P.shield=0; const h=P.hp; hurtAlly(P,1000,'phys'); const chilledHit=h-P.hp; delete P.st; P.hp=pMax(); const h2=P.hp; hurtAlly(P,1000,'phys'); ok(chilledHit>h2-P.hp,'a Chilled ally takes more');
});
test('Damage types: Iron Rain toughens foes against physical, Soul Storm and damage lines sharpen your types',()=>{
  fresh(30); const a=foe({hp:1e6}); arena([a],0);
  S.omen={day:S.day,id:'ironrain'}; near(foeRes(a,'phys'),IRON_PHYS,1e-9); S.omen={day:S.day,id:null}; eq(foeRes(a,'phys'),0);
  eq(typeDmg('shad'),1); S.omen={day:S.day,id:'soulstorm'}; near(typeDmg('shad'),STORM_SHAD,1e-9); eq(typeDmg('frost'),1); S.omen={day:S.day,id:null};
  S.equip.weapon={u:++S.uid,id:weaponId(),ro:[['frdmg',20]]}; near(typeDmg('frost'),1.2,1e-9); eq(typeDmg('phys'),1);
  const h=a.hp; hurtFoe(a,1000,'frost'); eq(h-a.hp,1200,'a frost damage line: +20% for every frost hit of yours');
  ok(/resist 15% of physical/.test(OMENS.ironrain.desc)&&/shadow damage is 10% stronger/.test(OMENS.soulstorm.desc));
});
test('Damage types: the gate card, the Tower, the Rift and the battle show the profile; the Codex page; Turkish',()=>{
  fresh(30); ui.tab='gates'; const g=renderAll('gates'); ok(/class="dt-tag"/.test(g)&&/Weak: <b class="dt dt-fire"><svg class="dtg"[^]*?<\/svg>Fire<\/b>/.test(g),'gate cards');
  arena([foe({hp:1e6})],1); const b=renderAll('battle'); ok(/Weak: <b class="dt dt-frost"><svg[^]*?<\/svg>Frost<\/b>/.test(b)&&/Resists: <b class="dt dt-fire"><svg[^]*?<\/svg>Fire<\/b>/.test(b)&&/Strikers deal: <b class="dt dt-frost">/.test(b),'battle header');
  const t=resTag(riftRes(4),GATE_HITS[5]); ok(/Weak:/.test(t)&&/Resists:/.test(t));
  ok(resTag(TOWER_RES,TOWER_HITS).includes('Resists strongly'),'the Tower resists fire strongly'); eq(resTag({},'phys'),'');
  ok(CODEX.some(c=>c[0]==='types')); const c=codexSection('types'); DUNGEONS.forEach(D=>ok(c.includes(D.name),D.name)); DT_IDS.forEach(t=>ok(c.includes(DTYPE[t].name)));
  ['Weak','Resists','Resists strongly','Strikers deal','Damage types','Frost-touched'].concat(DT_IDS.map(t=>DTYPE[t].name),Object.keys(DTYPE).map(t=>DTYPE[t].res).filter(Boolean).map(k=>STATL[k][0])).forEach(s=>ok(trText(s)!==s,'Turkish: '+s));
  ok(trText('Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire')!=='Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire');
  ok(!/Frost|Fire/.test(trText('Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire')),'every piece translated');
});

})();

// ===== from 96-rally
// Rally: a Commander's free order in battle, and the Elder Commander's stronger Taunt and Bone Shield (src/game-exp.js, R6).
(function(){
const {test,ok,eq,near,fix,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const cmdr=o=>mkMinion(Object.assign({elite:true,traits:['commander'],lvl:20,rankI:2,role:'striker'},o));

test('Rally: only in battle with a living Commander, once a room, and counted (and 2 more)',()=>steps(
  ['only in battle with a living Commander, once a room, and counted',()=>{
  arena([foe({hp:1e6,atk:0})]); ok(!canRally(),'no Commander'); const c=cmdr(); ok(canRally()); const t=S.run.turn; ok(rally('dmg')); eq(S.run.turn,t,'free'); ok(!rally('cleanse'),'once a room'); eq(T_('rallies'),1);
  arena([foe({hp:1e6,atk:0})]); ok(canRally(),'again next room'); ok(!rally('nope')); c.hp=0; ok(!canRally(),'not with a fallen Commander');
  S.mode='town'; S.run=null; ok(!canRally());
}],
  ['Strike harder lifts your minions\' damage this turn by 20%, 25% with two Commanders; never your own',()=>{
  arena([foe({hp:1e6,atk:0})]); cmdr(); ok(rally('dmg')); eq(S.run.rally,S.run.turn); near(rallyK(true),1+RALLY_DMG,1e-9); HITTER=S.player; eq(rallyK(),1,'your own blows'); HITTER=S.army[0]; near(rallyK(),1+RALLY_DMG,1e-9); HITTER=null;
  arena([foe({hp:1e6,atk:0})]); cmdr(); cmdr(); rally('dmg'); near(rallyK(true),1+RALLY_DMG+RALLY_TWO,1e-9); S.run.turn++; HITTER=S.army[0]; eq(rallyK(),1,'only this turn'); HITTER=null;
  const hit=r=>{ arena([foe({hp:1e6,atk:0})]); S.army=[]; const c=cmdr(); c.atk=200; S.player.mana=100; fix(.5); if(r) rally('dmg'); const e=S.run.enemies[0], h=e.hp; act('ward'); return h-e.hp; };
  const a=hit(false), b=hit(true); ok(a>0,'the Commander strikes'); near(b/a,1+RALLY_DMG,.06,'20% harder');
}],
  ['Steady takes one condition off every living minion',()=>{
  arena([foe({hp:1e6,atk:0})]); const c=cmdr(), m=mkMinion({}); m.st={stun:1,slow:2}; c.dots={bleed:{d:3,t:2}}; ok(rally('cleanse')); eq(Object.keys(m.st).length,1); eq(Object.keys(c.dots).length,0);
  ok(S.run.log.some(l=>/steadies the line/.test(l.m||l)),'logged');
}]
));

test('Rally: an Elder Commander makes Taunt last a turn longer and Bone Shield 25% stronger; the buttons show beside the commands and work',()=>steps(
  ['an Elder Commander makes Taunt last a turn longer and Bone Shield 25% stronger',()=>{
  arena([foe({hp:1e6,atk:0})]); mkMinion({role:'vanguard'}); command('vanguard'); eq(S.run.taunt,2);
  arena([foe({hp:1e6,atk:0})]); S.army=[]; mkMinion({role:'vanguard'}); cmdr({stage:ELDER_STAGE}); ok(elderCmdr()); command('vanguard'); eq(S.run.taunt,3);
  const ward=e=>{ arena([foe({hp:1e6,atk:0})]); S.army=[]; S.player.shield=0; const m=mkMinion({role:'mender'}); m.atk=10; if(e) cmdr({stage:ELDER_STAGE}); command('mender'); return S.player.shield; };
  eq(ward(true),Math.round(15*ELDER_SHIELD)); eq(ward(false),15);
}],
  ['the buttons show beside the commands and work',()=>{
  arena([foe({hp:1e6,atk:0})]); cmdr(); let h=renderAll('rally'); ok(/data-a="rally"/.test(h)&&/Strike harder/.test(h)); ACTIONS.rally('cleanse'); eq(S.run.cmd.rally,'cleanse'); h=renderAll('rally given'); ok(/Steady &middot; given/.test(h));
}]
));

})();
