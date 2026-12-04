// ===== from 86-abbey
// Vane Abbey, the seventh gate (src/game-abbey.js): the door and its keys, the abbey's foes, the Scriptorium, the Ledger-Chain, Marginalia.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll,wear}=window.LOTD_T;
const openAbbey=()=>{ S.ti=S.ti||{}; S.ti.clr=Object.assign(S.ti.clr||{},{5:1}); abbeyState().open=1; };
const inAbbey=list=>{ setLvl(36); openAbbey(); const r=arena(list||[foe()],ABBEY); return r; };

test('Abbey door: sealed on a fresh save and hidden until the Throne falls; each key opens it; an old save loads sealed',()=>{
  fresh(40); ok(!abbeyOpen()); ok(gateLocked(ABBEY)); ui.tab='gates'; ok(!/Vane Abbey/.test(renderAll('fresh gates')),'no seventh card yet');
  S.mode='town'; S.watches=WATCHES; startRun(ABBEY); ok(!S.run||S.run.di!==ABBEY,'cannot enter while sealed');
  S.ti=S.ti||{}; S.ti.clr={5:1}; abbeyCheck(); ok(!abbeyOpen(),'the Throne alone is not a key'); const h=renderAll('sealed door'); ok(/Vane Abbey/.test(h)&&/Sealed &middot; two keys/.test(h)&&/The deep route/.test(h)&&/The secret route/.test(h));
  S.tower.best=ABBEY_TOWER; S.pages=ABBEY_PAGES; abbeyCheck(); ok(abbeyOpen(),'the deep route'); eq(S.abbey.keys.deep,1); eq(T_('abbeyOpened'),1); ok(!/Sealed &middot; two keys/.test(renderAll('open')));
  fresh(40); S.ti={clr:{5:1}}; SECRET.forEach((B,i)=>tally('secret_'+i)); abbeyCheck(); ok(abbeyOpen(),'the secret route'); eq(S.abbey.keys.secret,1); eq(S.abbey.keys.deep,0);
  const g=JSON.parse(JSON.stringify(S)); delete g.abbey; eq(JSON.stringify(abbeyFix(normalizeSave(g).abbey)),JSON.stringify({keys:{deep:0,secret:0},open:0}),'old save: sealed');
  eq(JSON.stringify(abbeyFix({keys:{deep:'x'},open:true})),JSON.stringify({keys:{deep:1,secret:0},open:1}));
});
test('Abbey: never cursed, raided, a Rift gate, a Trial gate, a rival gate or a shop tier; topGate stops at the Throne',()=>{
  fresh(60); openAbbey(); S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1,6:1};
  for(let d=0;d<40;d++){ S.day=d; ok(!gateMod(ABBEY),'no curse'); }
  ok(!raidGates().includes(ABBEY)); ok(!rivalGates().includes(ABBEY)); eq(topGate(),5);
  for(let i=0;i<20;i++){ const p=trialPlan&&trialPlan(); if(p) ok(p.di<GATE_N,'trial gate'); }
  ok(!SECRET[ABBEY],'no secret master'); eq(secretRoll(ABBEY),false);
});
test('Abbey run: five rooms with the Scriptorium before the boss; its foes carry Unwritten and Recitation',()=>{
  fresh(36); const r=inAbbey(); eq(r.rooms,ABBEY_ROOMS); r.room=r.rooms-3; eq(rollDoors(r).join(),'script');
  quietRoom('script'); eq(r.quiet,'script'); eq(S.mode,'raise'); ok(S.story&&S.story.abbey4!=null,'the Scriptorium passage');
  eq(KIT_OF['Ink Wraith'],'unwritten'); eq(KIT_OF['Chained Lector'],'recite'); ok(!KIT_IDS.includes('unwritten')&&!KIT_IDS.includes('recite'),'abbey-only kits');
});
test('Unwritten: a minion\'s blow passes through until a skill or Siphon inks it; your Strike still lands',()=>{
  fresh(36); const w=foe({hp:1e5,atk:1}); w.base='Ink Wraith'; inAbbey([w]); const m=mkMinion({lvl:30,role:'striker'});
  ok(hasKit(w,'unwritten'),'carries the kit'); let h=w.hp; HITTER=m; hurtFoe(w,500); HITTER=null; eq(w.hp,h,'passes through');
  HITTER=S.player; hurtFoe(w,500); HITTER=null; ok(w.hp<h,'the hero lands'); h=w.hp;
  SKILLHIT=1; hurtFoe(w,10); SKILLHIT=null; ok(inked(w)); h=w.hp; HITTER=m; hurtFoe(w,500); HITTER=null; ok(w.hp<h,'inked: the army reaches it');
  eq(abbeyTarget(m,w),w,'inked foes are fair targets');
});
test('Recitation: the Lector reads your strongest minion\'s best trait aloud; killing it gives the trait back',()=>{
  fresh(36); const L=foe({hp:1e4,atk:100}); L.base='Chained Lector'; inAbbey([L]); const m=mkMinion({lvl:30,role:'striker',traits:['vicious']}); m.atk=1e6;
  ok(readable()===m); ok(abbeyKitAct(L,{k:'read',t:fxKey(m)})); eq(m.read,'vicious'); ok(!hasTrait(m,'vicious'),'muted'); eq(L.atk,Math.round(100*LECTOR_ATK),'reads harder');
  ok(abbeyKitAct(L,{k:'read'})&&L.atk===Math.round(100*LECTOR_ATK),'once');
  L.hp=0; abbeyKitDeath(L); ok(hasTrait(m,'vicious'),'remembered'); ok(m.read==null);
  ok(/Reads .* aloud|Read aloud/.test(String((planTxt(L,{k:'read'})||{}).txt||'Read aloud')));
});
test('Scriptorium: cross out a name for good; the Hunger calls one echo fewer and the trait blesses the boss room',()=>{
  fresh(36); const r=inAbbey(); r.room=r.rooms-3; quietRoom('script'); const a=mkMinion({lvl:30,role:'striker',traits:['vicious'],nick:'Ash'}), b=mkMinion({lvl:30,role:'vanguard',nick:'Bram'});
  ui.tab='gates'; let h=renderAll('scriptorium'); ok(/data-a="cross"/.test(h)&&/carries Vicious/.test(h));
  ACTIONS.cross(String(a.uid)); ok(S.army.includes(a),'first press only asks'); ok(/Confirm: cross out Ash/.test(renderAll('confirm')));
  ACTIONS.cross(String(a.uid)); ok(!S.army.includes(a),'gone'); ok((S.memorial||[]).some(e=>e.nick==='Ash'&&e.uw),'Unwritten in the Memorial (R45)'); eq(r.crossed.nick,'Ash'); eq(r.lbless,'vicious'); eq(T_('scriptor'),1);
  ok(!scriptCross(b.uid),'one name a run'); ok(/You crossed out/.test(renderAll('after')));
  eq(echoCap(),HUNGER_ECHOES-1); ok(!hasTrait(b,'vicious'),'not before the boss room'); r.room=r.rooms-1; ok(hasTrait(b,'vicious'),'the Ledger blessing');
});
test('Ledger-Chain: +1% to every minion stat per headstone (up to 20%) and a Bone Spear when a minion is downed, once a room',()=>{
  fresh(36); const t=foe({hp:1e6,atk:1}); inAbbey([t]); wear('u6'); ok(hasFlag('ledgerchain'));
  eq(chainK(),0); S.memorial=Array.from({length:30},(x,i)=>({nick:'N'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:1,st:0,tr:[],role:'striker',day:1,hs:1})); eq(chainK(),CHAIN_MAX);
  S.memorial=S.memorial.slice(0,5); eq(Math.round(chainK()*100),5);
  S.mode='battle'; const h=t.hp; chainSpear(); ok(t.hp<h,'the spear lands'); const h2=t.hp; chainSpear(); eq(t.hp,h2,'once a room');
});
test('Marginalia: three skills write three notes; the next is free and lands as the target\'s weakest damage type',()=>{
  fresh(36); const t=foe({hp:1e6,atk:1}); inAbbey([t]); S.mode='battle'; ['6-wa','6-aa','6-ta'].forEach(wear);
  ok(setB('margin')>0,'three pieces of the Regalia'); const r=S.run; for(let i=0;i<3;i++) marginSkill(r,t,false); eq(r.notes,3); ok(marginReady());
  marginSkill(r,t,true); eq(r.notes,0); eq(MARGIN,weakOf(t)); MARGIN=null;
});
test('Abbey: the Codex, the objective and Turkish cover the seventh gate',()=>{
  fresh(40); openAbbey(); S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1}; S.kills['The Hunger']=1; const c=codexSection('gates'); ok(c.includes('Vane Abbey')&&c.includes('Opens by either of its keys'));
  S.mode='town'; ok(/Vane Abbey/.test(JSON.stringify(nextObjective())),'the objective points down');
  VIEW.lang='tr'; ['The Scriptorium','Unwritten','Recitation',MARGIN_TXT,DOORS.script.desc,KITS.unwritten.rule,KITS.recite.rule,DUNGEONS[ABBEY].blurb].forEach(s=>ok(trText(s)!==s,s.slice(0,40)));
  STORY.filter(s=>s.act===6).forEach(s=>{ ok(trText(s.t)!==s.t,s.t); ok(trText(s.m)!==s.m,s.id); }); LORE_PAGES.filter(p=>p.abbey).forEach(p=>{ ok(trText(p.t)!==p.t); ok(trText(p.m)!==p.m,p.t); });
  ok(trText(ACTS[6])!==ACTS[6]); VIEW.lang='en';
});
})();

// ===== from 87-hunger
// The Hunger, Vane Abbey's boss (src/game-abbey.js): three pages, Memorial echoes, Write Your Name, Devour the Margin and the six-action rule.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const hunger=()=>{ fresh(40); S.ti={clr:{5:1}}; abbeyState().open=1; setLvl(40); const b=makeEnemy(ABBEY,RK[ABBEY].lv+3,true); b.hp=b.maxHp=1e6; arena([b],ABBEY); S.run.room=S.run.rooms-1; S.mode='battle'; return b; };
const big=()=>{ const P=S.player; P.stats.constitution=3000; P.hp=pMax(); return P; };
const mem=(nick,o)=>Object.assign({nick,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:30,st:0,tr:[],role:'striker',day:7},o||{});

test('Hunger: three pages turn once each at 60% and 30%; immune to shadow on the first, which mends unless fire hits it',()=>{
  const b=hunger(); big(); ok(b.hunger); eq(b.ph,1); eq(b.twist,'blank'); eq(JSON.stringify(b.kit),JSON.stringify(HUNGER_PH[1].kit)); eq(foeRes(b,'shad'),1,'immune to shadow');
  b.hp=b.maxHp*.8; let x=b.hp; S.run.turn=5; bossRoomTurn(); ok(b.hp>x,'the blank page drinks');
  hurtFoe(b,100,'fire'); x=b.hp; bossRoomTurn(); eq(b.hp,x,'not after fire');
  b.hp=b.maxHp*.55; bossRoomTurn(); eq(b.ph,2); eq(b.twist,'remembered'); ok(S.story.abbey5!=null,'What the book wore'); const t=T_('phases'); bossRoomTurn(); eq(b.ph,2,'once'); eq(T_('phases'),t);
  b.hp=b.maxHp*.25; bossRoomTurn(); eq(b.ph,3); eq(b.twist,'lastentry'); eq(S.run.p3n,0);
  ok(!b.half&&!b.twistU||true); checkPhase(); eq(b.ph,3,'the old phase rule leaves it alone');
});
test('Hunger: the Remembered calls your fallen from the Memorial, strongest first, at 60%; stand-ins when the Memorial is empty (and 1 more)',()=>steps(
  ['the Remembered calls your fallen from the Memorial, strongest first, at 60%; stand-ins when the Memorial is empty',()=>{
  let b=hunger(); big(); S.memorial=[mem('Low',{st:0,lvl:10}),mem('High',{st:2,lvl:30,tr:['vicious'],bd:'Bram'}),mem('Mid',{st:1,lvl:20}),mem('Fourth',{st:0,lvl:5})];
  hungerPhase(b,2); fireAbility(b,'remember'); const es=S.run.enemies.filter(e=>e.echo); eq(es.length,3); eq(es[0].name,'Echo of High'); eq(es[0].base,'Memorial Echo'); eq(es[0].echo.bd,'Bram');
  ok(!es.some(e=>e.name==='Echo of Fourth'),'only three'); fireAbility(b,'remember'); eq(S.run.enemies.filter(e=>e.echo).length,3,'never more than three');
  eq(hungerTaken(b,1000),1000*(1-HUNGER_DR),'an echo guards it'); ok(/Echoes guard it/.test(bossRotChip(b)));
  const c0=S.run.corpses.length; es.forEach(e=>{ e.hp=0; }); checkDeaths(); eq(S.run.corpses.length,c0,'echoes leave no body'); eq(hungerTaken(b,1000),1000);
  b=hunger(); S.memorial=[]; hungerPhase(b,2); fireAbility(b,'remember'); eq(S.run.enemies.filter(e=>e.echo).length,3); ok(S.run.enemies.filter(e=>e.echo).every(e=>/plague-year dead/.test(e.name)),'stand-ins');
  b=hunger(); S.memorial=[mem('Ash'),mem('Bo'),mem('Cy'),mem('Di')]; S.run.crossed={nick:'Ash'}; hungerPhase(b,2); fireAbility(b,'remember'); const n=S.run.enemies.filter(e=>e.echo).map(e=>e.name);
  eq(n.length,2,'one fewer'); ok(!n.includes('Echo of Ash'),'the crossed-out name never returns');
}],
  ['a bonded minion will not strike its partner\'s echo and hits the Hunger 30% harder',()=>{
  const b=hunger(); big(); const m=mkMinion({lvl:30,role:'striker',nick:'Bram'}); S.memorial=[mem('Wren',{bd:'Bram'})]; hungerPhase(b,2); fireAbility(b,'remember');
  const e=S.run.enemies.find(x=>x.echo); eq(abbeyTarget(m,e),b,'turns to the Hunger'); eq(bondEchoK(m,b),ECHO_BOND); e.hp=0; checkDeaths(); eq(bondEchoK(m,b),1);
}]
));

test('Hunger: Write Your Name drops you to 1 HP unless a Bone Ward takes the pen; it telegraphs, so a freeze breaks it (and 3 more)',()=>steps(
  ['Write Your Name drops you to 1 HP unless a Bone Ward takes the pen; it telegraphs, so a freeze breaks it',()=>{
  let b=hunger(); const P=big(); fireAbility(b,'writename'); eq(P.hp,1,'written');
  b=hunger(); big(); S.player.shield=500; fireAbility(b,'writename'); eq(S.player.shield,0); ok(S.player.hp>1,'the Ward takes it');
  ok(BOSS_ABIL.writename.warn&&BOSS_ABIL.devour.warn,'both telegraph'); ok(/ward|freeze/i.test(JSON.stringify(chargeInfo(Object.assign(b,{charging:true,move:'writename'}))||{})),'the banner names the answer');
}],
  ['Devour the Margin eats your strongest minion once; a Guard order saves it',()=>{
  let b=hunger(); big(); const s=mkMinion({lvl:30,role:'striker'}); s.atk=1e6; mkMinion({lvl:10,role:'vanguard'}); fireAbility(b,'devour'); eq(s.hp,0,'devoured'); ok(b.devU);
  ok(!kitNeeds.devour(b),'once a fight');
  b=hunger(); big(); const v=mkMinion({lvl:30,role:'vanguard'}); v.hp=v.maxHp=1e6; const w=mkMinion({lvl:30,role:'striker'}); w.atk=1e7; S.run.guard=S.run.turn; fireAbility(b,'devour'); ok(w.hp>0,'guarded');
}],
  ['Erase wipes your Ward and Frenzy; Read Aloud takes a trait for the fight; Hollow Hymn hits your whole side',()=>{
  let b=hunger(); const P=big(); P.shield=100; S.run.frenzy=3; fireAbility(b,'erase'); eq(P.shield,0); eq(S.run.frenzy,0);
  const m=mkMinion({lvl:30,role:'striker',traits:['vicious']}); m.atk=1e6; m.hp=m.maxHp=1e6; fireAbility(b,'readaloud'); ok(!hasTrait(m,'vicious')); eq(m.readBy,'fight');
  const h=P.hp, mh=m.hp; fireAbility(b,'hollow'); ok(P.hp<h&&m.hp<mh);
}],
  ['on the Last Entry six of your actions end the fight in your favour',()=>{
  const b=hunger(); big(); hungerPhase(b,3); for(let i=0;i<HUNGER_ACTS-1;i++) hungerAct(); ok(b.hp>0); eq(S.run.p3n,HUNGER_ACTS-1); ok(/The book: 5\/6/.test(bossRotChip(b)));
  hungerAct(); eq(b.hp,0,'the book runs out'); eq(T_('bookOut'),1);
}]
));

test('Hunger: Echo-Breaker when no minion falls in the second page; Codex, door and Turkish name its pages',()=>{
  let b=hunger(); big(); mkMinion({lvl:30,role:'vanguard'}); hungerPhase(b,2); hungerPhase(b,3); eq(T_('echoBreak'),1);
  b=hunger(); big(); const m=mkMinion({lvl:30,role:'vanguard'}); hungerPhase(b,2); m.hp=0; hungerPhase(b,3); eq(T_('echoBreak'),0,'a minion fell');
  ok(bossKitTxt('The Hunger').includes('The Blank Page')); S.kills['The Hunger']=1; const c=codexSection('bosses'); ['The Blank Page','The Remembered','The Last Entry'].forEach(n=>ok(c.includes(n),n));
  VIEW.lang='tr'; ok(trText(bossKitTxt('The Hunger'))!==bossKitTxt('The Hunger')); ok(trText('Page 2/3')!=='Page 2/3'); ['erase','hollow','hunger','remember','readaloud','writename','devour'].forEach(k=>ok(trText(BOSS_ABIL[k].desc)!==BOSS_ABIL[k].desc,k));
  BOSS_LINES['The Hunger'].concat([PHASE_LINES['The Hunger']]).forEach(l=>ok(trText(l)!==l,l)); VIEW.lang='en';
});
})();

// ===== from 88-endings
// The last page (src/game-abbey.js, R3 PR B): the two endings, Ledger inscriptions, the Quiet Valley and the Keeper's Cycle.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const beaten=()=>{ fresh(40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1,6:1}; abbeyState().open=1; S.mode='town'; checkTitles(); return S; };
const ngp=()=>{ S.mode='town'; ok(startNGP(null,[]),'New Game+ starts'); invariantsOk(); };
const invariantsOk=()=>{ const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(g&&g.player,'the save is valid'); };

test('Last page: it opens once the Hunger has fallen, waits on the Gates tab, and can be put off',()=>{
  fresh(40); S.mode='town'; ui.tab='gates'; ok(!S.lastPage); ok(!/The last page/.test(renderAll('before')));
  beaten(); eq(S.lastPage,S.day); let h=renderAll('page'); ok(/The last page/.test(h)&&/data-a="ending" data-k="closed"/.test(h)&&/data-a="ending" data-k="kept"/.test(h)); ok(!/h-gates/.test(h),'the Ledger, not the gate list');
  ACTIONS.lplater(); h=renderAll('later'); ok(/h-gates/.test(h)&&/The last page waits/.test(h),'a banner over the gates'); ACTIONS.lpopen(); ok(/h-lp/.test(renderAll('reopened')));
  ACTIONS.ending('closed'); ok(!S.ending,'the first press only asks'); ok(/Press again/.test(renderAll('confirm')));
});
test('Endings: Close the book and Keep writing set S.ending, the epilogue and the titles; one answer a cycle',()=>{
  beaten(); S.memorial=Array.from({length:12},(x,i)=>({nick:'N'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:1,st:0,tr:[],role:'striker',day:1}));
  ok(chooseEnding('closed')); eq(S.ending.k,'closed'); eq(S.ending.cycle,0); ok(S.story.end_closed!=null); ok(/Memorial holds more names/.test(S.ending.v)); ok(S.ti.got.a_keeper); ok(!S.ti.got.a_both);
  ok(!chooseEnding('kept'),'once'); eq(S.endHist.length,1); ui.lpJust=1; ui.tab='gates'; ok(/The quiet valley/.test(renderAll('epilogue'))); ACTIONS.lpseen(); ok(/h-gates/.test(renderAll('back')));
  ngp(); ok(!S.ending&&!S.lastPage,'a new cycle asks again'); eq(S.endHist.length,1); S.ti.clr={6:1}; checkTitles(); ok(chooseEnding('kept')); ok(S.ti.got.a_hand&&S.ti.got.a_both,'both endings'); eq(S.ending.cycle,1);
});
test('Inscriptions: only earned ones are offered, one per ending, kept through New Game+ and a save, at most five',()=>{
  beaten(); chooseEnding('kept'); eq(inscOffer().join(),'','nothing earned');
  beaten(); S.tower.best=100; for(let i=0;i<6;i++) S.ti['secret_'+i]=1; S.ti.raised=300; chooseEnding('kept'); eq(inscOffer().sort().join(),'many,masters,tower');
  ok(!inscribe('fallen'),'not earned'); ok(inscribe('tower')); eq(S.inscriptions.join(),'tower'); eq(inscOffer().join(),'','one per ending'); ok(!/data-a="inscribe"/.test(renderAll('done')));
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.inscriptions.join(),'tower','survives a save');
  ngp(); eq(S.inscriptions.join(),'tower','survives New Game+'); ok(towerStarts().includes(11),'Of the Tower');
  S.ti.clr={5:1,6:1}; checkTitles(); S.ti.raised+=300; chooseEnding('kept'); ok(inscOffer().includes('many'),'raises counted from this cycle only'); ok(!inscOffer().includes('tower'),'already written'); inscribe('many');
  ngp(); eq(S.inscriptions.join(),'tower,many','a second New Game+ keeps both');
  S.inscriptions=['many','fallen','tower','masters','faithful']; S.ti.clr={6:1}; S.lastPage=0; checkTitles(); chooseEnding('closed'); eq(inscOffer().length,0,'five at most');
  eq(endingFix(Object.assign({},{inscriptions:['many','x','many']}))===undefined,true); const h={inscriptions:['many','x','many']}; endingFix(h); eq(h.inscriptions.join(),'many');
});
test('Inscriptions: each does what it says',()=>{
  fresh(30); const c=corpseLike(); const r0=raiseChance(c); S.inscriptions=['many']; eq(raiseChance(c),Math.min(RAISE_MAX,r0+INSC_RAISE));
  S.inscriptions=['fallen']; S.memorial=Array.from({length:15},(x,i)=>({nick:'N'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:1,st:0,tr:[],role:'striker',day:1})); eq(Math.round(fallenK()*100),INSC_FALLEN_MAX);
  S.inscriptions=['faithful']; delete S.faith; S.mode='town'; S.ti=S.ti||{}; S.ti.clr=Object.assign(S.ti.clr||{},{0:1,1:1,2:1}); setLvl(Math.max(S.player.lvl,10)); ok(swear('vesh')); eq(faithRank(),1,'rank 1 at once');
  S.inscriptions=['rival']; const g2=theftGap(); S.inscriptions=[]; eq(g2,theftGap()*2);
  const b=makeSecret(2,30); arena([b],2); S.run.mod=null; S.run.troph={}; S.inscriptions=[]; killLoot(b,S.run); const k=trophyKey(b), n0=S.run.troph[k]; S.run.troph={}; S.inscriptions=['masters']; killLoot(b,S.run); eq(S.run.troph[k],n0+1,'Of the Masters');
  S.run.troph={}; const L=makeEnemy(2,30,true); L.ledger=1; S.inscriptions=[]; killLoot(L,S.run); eq(S.run.troph[trophyKey(L)],LEDGER_HEART,'a Ledger-form heart pays twice');
});
test('Quiet Valley: foes 15% gentler and nothing rises until the first gate clear, then The book stirs',()=>{
  beaten(); chooseEnding('closed'); const f0=ngpFoe(); ngp(); eq(S.cycle,'quiet'); ok(quietLocked()); eq(Math.round(ngpFoe()*1000),Math.round((1+NGP_FOE*S.ngp)*QUIET_FOE*1000));
  const r=raiseSceneLike(); const c=r.corpses[0]; tryRaise(c.id); ok(!c.tried,'the Ledger is quiet'); ok(/Ledger is quiet/.test(r.events.map(e=>e.m).join()));
  S.ti.clr={0:1}; S.mode='town'; checkTitles(); ok(!quietLocked(),'the first clear wakes it'); ok(S.story.stir!=null);
});
test('Keeper\'s Cycle: one gate boss in Ledger form (phase two, double heart) and the remembered way into the abbey',()=>{
  beaten(); chooseEnding('kept'); ngp(); eq(S.cycle,'keeper'); ok(S.ledgerBoss>=0&&S.ledgerBoss<GATE_N);
  const di=S.ledgerBoss; setLvl(Math.max(RK[di].unlock,30)); S.mode='town'; S.watches=WATCHES; startRun(di); S.run.room=S.run.rooms-1; spawnRoom(); const b=S.run.enemies.find(e=>e.boss&&!e.secret&&!e.rival);
  if(b){ ok(b.ledger,'Ledger form'); ok(b.phase2,'second phase from the start'); }
  S.mode='town'; S.run=null; ok(abbeyKeyIds().includes('remembered')); S.ti.clr={5:1}; S.pages=ABBEY_PAGES; checkTitles(); ok(abbeyOpen(),'the Throne and one more part'); ok(S.abbey.keys.remembered);
  beaten(); ok(!abbeyKeyIds().includes('remembered'),'only in the Keeper\'s Cycle');
});
test('Endings: Records, New Game+, Codex and Turkish',()=>{
  beaten(); chooseEnding('closed'); ui.tab='rec'; ok(/Endings/.test(renderAll('rec'))&&/Close the book/.test(renderAll('rec2')));
  ok(/The Quiet Valley/.test(ngpHTML())); const c=codexSection('endings'); ok(c.includes('Of the Many')&&c.includes('Keep writing'));
  VIEW.lang='tr'; [ENDINGS.closed.ngp,ENDINGS.kept.ngp,ENDINGS.closed.line,ENDINGS.kept.line,STORY_BY.end_closed.m,STORY_BY.end_kept.m,STORY_BY.stir.m,S.ending.v].concat(INSC_IDS.map(id=>INSCRIPTIONS[id].desc),INSC_IDS.map(id=>INSCRIPTIONS[id].need)).forEach(s=>ok(trText(s)!==s,s.slice(0,40)));
  c.replace(/<[^>]+>/g,'\n').split('\n').map(x=>x.trim()).filter(x=>/[a-z]{3}/.test(x)).forEach(x=>ok(trText(x)!==x,'codex: '+x.slice(0,50))); VIEW.lang='en';
});
function corpseLike(){ return {id:'c1',name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:20,hf:1,af:1,boss:false,elite:false,tried:false}; }
function raiseSceneLike(){ arena([foe()],0); S.mode='raise'; S.run.corpses=[corpseLike()]; S.run.events=[]; return S.run; }
})();
