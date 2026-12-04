// ===== from 11-skills
// Skills tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Skills: learning needs a point, the right level, and town; forgetting returns every point; Bone Armor follows learning and forgetting (and 2 more)',()=>steps(
  ['learning needs a point, the right level, and town',()=>{
  const P=S.player; learnSkill('spear'); eq(sk('spear'),0,'no points');
  P.sp=10; learnSkill('spear'); eq(sk('spear'),0,'level 1 is too low'); setLvl(2); learnSkill('spear'); eq(sk('spear'),1); eq(P.sp,9);
  learnSkill('spear'); eq(sk('spear'),1,'rank 2 needs level 7'); setLvl(12); learnSkill('spear'); learnSkill('spear'); eq(sk('spear'),3); learnSkill('spear'); eq(sk('spear'),3,'max rank 3'); eq(P.sp,7);
  learnSkill('reap'); eq(sk('reap'),0); setLvl(18); learnSkill('reap'); eq(sk('reap'),1); learnSkill('nope'); eq(P.sp,6);
  arena([foe()],0); learnSkill('mend'); eq(sk('mend'),0,'not in battle');
}],
  ['forgetting returns every point; Bone Armor follows learning and forgetting',()=>{
  const P=S.player; setLvl(20); P.sp=6; learnSkill('bonearmor'); learnSkill('bonearmor'); learnSkill('spear'); ok(pMax()>Math.round((24+24+80))); eq(P.hp,pMax());
  resetSkills(); eq(P.sp,6); eq(Object.keys(P.skills).length,0); eq(P.hp,pMax()); ok(P.hp<=pMax());
}],
  ['actives are blocked in town, by silence, cooldown and low mana',()=>{
  S.player.skills.spear=1; ok(!canUse('spear'),'town'); arena([foe({hp:1e6})]); S.player.mana=100; ok(canUse('spear'));
  S.run.silence=2; ok(!canUse('spear'),'silenced'); S.run.silence=0; S.player.mana=5; ok(!canUse('spear'),'mana'); S.player.mana=100;
  fix(.5); act('sk:spear'); eq(skCd('spear'),2); ok(!canUse('spear'),'cooldown'); act('strike'); act('strike'); ok(canUse('spear'),'ready again after 2 turns');
  ok(!canUse('bonearmor'),'passives are never used'); ok(!canUse('reap'),'not learned');
}],
  ['Bone Spear pierces half of armor',()=>{
  const t=foe({hp:1e6}); arena([t],3); fix(.5); S.player.skills.spear=1; S.player.mana=100; act('sk:spear');
  eq(1e6-t.hp,Math.round(H((pAtk()+pSiph())*.85*(1-DIFF.armor[3]*.5)*skMul())*(1-foeRes(t,'phys'))),'Intelligence adds skill damage (the Cathedral is weak to physical)');
}]
));

test('Skills: Corpse Explosion hits every foe through armor and uses up a body; Dark Mending heals hurt minions only (and 3 more)',()=>steps(
  ['Corpse Explosion hits every foe through armor and uses up a body',()=>{
  const a=foe({hp:1e6}), b=foe({hp:1e6}); arena([a,b],2); fix(.5); S.player.skills.blast=1; S.player.mana=100;
  ok(!canUse('blast'),'needs a body'); const c=corpse(); S.run.corpses=[c]; act('sk:blast'); const d=H(pSiph()*.8*skMul());
  eq(1e6-a.hp,d); eq(1e6-b.hp,d); eq(c.result,'exploded'); ok(c.tried);
}],
  ['Dark Mending heals hurt minions only',()=>{
  arena([foe({hp:1e6})]); S.player.skills.mend=1; S.player.mana=100; const m=mkMinion({lvl:10}); ok(!canUse('mend'),'nobody hurt');
  m.hp=1; ok(canUse('mend')); fix(.5); act('sk:mend'); ok(m.hp>=1+Math.round(m.maxHp*.23)-1-1);
}],
  ['Curse of Frailty adds damage for 3 turns',()=>{
  const t=foe({hp:1e6}); arena([t]); fix(.5); S.player.skills.curse=1; S.player.mana=100; act('sk:curse'); ok(t.curse); near(t.curse.mul,1.25,1e-9);
  act('strike'); ok(t.curse,'still cursed'); act('strike'); eq(t.curse,undefined,'gone after 3 turns');
}],
  ['Grave Chill freezes foes; bosses may resist; frozen foes skip their turn',()=>{
  const t=foe({hp:1e6,atk:9999}); arena([t]); S.player.skills.chill=1; S.player.mana=100; fix(.5); act('sk:chill'); ok(!t.stun,'stun used up this turn');
  eq(S.player.hp,pMax(),'frozen foe did not hit'); S.player.skills.chill=3; S.run.cd={}; S.player.mana=100;
  const b=foe({hp:1e6,boss:true,atk:1}); S.run.enemies=[b]; S.run.target=b.id; fix(.99); useSkill('chill',b); ok(!b.stun,'boss resisted'); S.run.cd={}; fix(0); useSkill('chill',b); eq(b.stun,2,'rank 3 freezes for 2 turns');
}],
  ['freezing a charging boss cancels its move',()=>{
  setLvl(23); const b=makeEnemy(5,25,true); b.hp=b.maxHp=1e7; arena([b],5); fix(.5); b.charging=true; b.stun=1; const hp=S.player.hp;
  act('strike'); ok(!b.charging); eq(b.abilT,BOSS_ABIL.decree.every); eq(S.ti.cancels,1); eq(S.player.hp,hp); checkTitles(); ok(S.ti.got.d_cancel);
}]
));

test('Skills: Unholy Frenzy boosts minion damage for 3 turns; Reap ignores armor and doubles on a foe below 35% (and 2 more)',()=>steps(
  ['Unholy Frenzy boosts minion damage for 3 turns',()=>{
  const t=foe({hp:1e6}); arena([t]); fix(.5); S.player.skills.frenzy=2; S.player.mana=100; const m=mkMinion({}); m.atk=100;
  act('sk:frenzy'); eq(S.run.frenzy,2); near(S.run.frenzyMul,1.5,1e-9); const before=t.hp; act('strike'); eq(before-t.hp,H(pAtk()*dmgMul())+H(100*dmgMul()*1.5));
}],
  ['Reap ignores armor and doubles on a foe below 35%',()=>{
  const a=foe({hp:1e6}), b=foe({hp:3e5,maxHp:1e6}); arena([a,b],4); fix(.5); S.player.skills.reap=1; S.player.mana=100;
  act('sk:reap'); const d=1e6-a.hp; eq(d,H(pSiph()*1.5*skMul())); S.run.cd={}; S.player.mana=100; setTarget(b.id); act('sk:reap'); eq(3e5-b.hp,2*d);
}],
  ['Soul Well adds mana each turn, Necrotic Edge sharpens Strike',()=>{
  const t=foe({hp:1e6}); arena([t]); fix(.5); S.player.skills.soulwell=2; S.player.skills.edge=3; S.player.mana=0;
  act('strike'); eq(S.player.mana,3+1+2); eq(1e6-t.hp,H(pAtk()*dmgMul()*1.3));
}],
  ['active skills map to keys 4 and up in battle',()=>{ S.player.skills.spear=1; S.player.skills.reap=1; S.player.skills.bonearmor=1; eq(activeSkills().map(s=>s.id).join(),'spear,reap'); }]
));

test('Skills: Grave Chill by rank: 1 freezes a turn, 2 adds a Chill even when resisted, 3 freezes 2 turns; bosses resist 50/40/30%',()=>{
  const b=foe({hp:1e6,boss:true,atk:1}); arena([b]); const P=S.player; P.mana=999;
  P.skills.chill=1; fix(.55); useSkill('chill',b); ok(!b.stun,'50% at rank 1'); ok(!hasSt(b,'chilled'),'no chill at rank 1'); S.run.cd={}; fix(.45); useSkill('chill',b); eq(b.stun,1);
  b.stun=0; P.skills.chill=2; S.run.cd={}; fix(.65); useSkill('chill',b); ok(!b.stun,'40% at rank 2'); eq(b.st.chilled,2,'chilled although it resisted'); const h=b.hp; hurtFoe(b,100); eq(h-b.hp,Math.round(100*CHILL_MUL));
  P.skills.chill=3; S.run.cd={}; fix(.75); useSkill('chill',b); ok(!b.stun,'30% at rank 3'); S.run.cd={}; fix(.65); useSkill('chill',b); eq(b.stun,2);
  ['1 turn','Bosses resist 50%'].forEach(x=>ok(SKILL.chill.desc(1).includes(x))); ok(/Chilled/.test(SKILL.chill.desc(2))&&!/Chilled/.test(SKILL.chill.desc(1))); ok(/2 turns/.test(SKILL.chill.desc(3))&&/30%/.test(SKILL.chill.desc(3)));
  ok(trText(SKILL.chill.desc(2))!==SKILL.chill.desc(2)&&!/Chilled|Bosses/.test(trText(SKILL.chill.desc(2))),'Turkish');
  [SKILL.curse.desc(3),SKILL.frenzy.desc(3),SKILL.mend.desc(1)].forEach(d=>ok(!/ turns| damage|minions/.test(trText(d)),trText(d)));
});

})();

// ===== from 32-skill-upgrades
// Skill Upgrades tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Upgrades: every skill offers two upgrades, chosen once at rank 3, in town; forgetting skills clears the choice; saves keep only valid choices (and 1 more)',()=>steps(
  ['every skill offers two upgrades, chosen once at rank 3, in town',()=>{
  eq(Object.keys(SKILL_MODS).length,SKILLS.length); SKILLS.forEach(s=>{ const M=SKILL_MODS[s.id]; ok(M&&M.a&&M.b,s.id); ok(!BAD_TEXT.test(M.a.join()+M.b.join())); });
  S.player.skills.spear=2; ok(!chooseMod('spear','a'),'not mastered'); master('spear'); ok(!chooseMod('spear','c')); ok(chooseMod('spear','b')); eq(skMod('spear'),'b'); ok(!chooseMod('spear','a'),'only once');
  master('reap'); arena([foe()]); ok(!chooseMod('reap','a'),'not in battle');
}],
  ['forgetting skills clears the choice; saves keep only valid choices',()=>{
  master('spear'); chooseMod('spear','a'); resetSkills(); eq(skMod('spear'),null); eq(Object.keys(S.player.skMod).length,0);
  const g=normalizeSave({v:2,player:{lvl:30,skills:{spear:3,reap:2},skMod:{spear:'a',reap:'b',fly:'a',curse:'z'}}}); eq(canon(g.player.skMod),canon({spear:'a'}));
}],
  ['Bone Spear Impaler pierces all armor, Splinter hits a second foe',()=>{
  const a=foe({hp:1e6}), b=foe({hp:1e6}); arena([a,b],3); master('spear'); S.mode='town'; chooseMod('spear','a'); S.mode='battle'; S.player.mana=200; fix(.5); act('sk:spear');
  eq(1e6-a.hp,Math.round(H((pAtk()+pSiph())*1.15*pierceMul(1)*skMul())*(1-foeRes(a,'phys')))); eq(b.hp,1e6);
  S.player.skMod.spear='b'; S.run.cd={}; const a2=a.hp; act('sk:spear'); near(1e6-b.hp,Math.round((a2-a.hp)*.5),1);
}]
));

test('Upgrades: passive upgrades change your numbers; every rank-3 choice is its own mechanic, never a copy of the rank bonus',()=>steps(
  ['passive upgrades change your numbers',()=>{
  const P=S.player; master('bonearmor'); const h=pMax(); P.skMod.bonearmor='a'; eq(pMax(),h,'Ossified wards instead of adding HP'); P.skMod.bonearmor='b'; const w=pWard(); delete P.skMod.bonearmor; eq(w,Math.round(pWard()*MARROW)); eq(MARROW,1.5);
  master('mastery'); const c=corpse({lvl:40,rankI:3}); const ch=raiseChance(c), cost=raiseCost(corpse({rankI:3})); P.skMod.mastery='a'; eq(raiseChance(c),ch,'Gravecaller lifts levels, not the chance'); P.skMod.mastery='b'; eq(raiseCost(corpse({rankI:3})),Math.ceil(17*.75)); ok(raiseCost(corpse({rankI:3}))<cost);
  master('soulwell'); P.skMod.soulwell='b'; eq(siphonCost(),6); master('gravepact'); const m=mkMinion({lvl:20,rankI:4}), mh=m.maxHp; P.skMod.gravepact='a'; syncMinion(m); eq(m.maxHp,mh,'Blood Oath is crit chance, not power');
}],
  ['every rank-3 choice is its own mechanic, never a copy of the rank bonus',()=>{
  SKILLS.forEach(s=>{ const M=SKILL_MODS[s.id]; ok(M.a[1]!==M.b[1],s.id); ok(!/^\+\d+% (more )?(max HP|gold|XP|max mana|healing)/.test(M.a[1])&&!/^\+\d+% (more )?(max HP|gold|XP|max mana|healing)/.test(M.b[1]),s.id+' still a flat clone'); });
  SKILLS.forEach(s=>['a','b'].forEach(c=>{ const M=SKILL_MODS[s.id][c]; ok(trText(M[0])!==M[0]&&trText(M[1])!==M[1],'Turkish: '+M[0]+' / '+M[1]); }));
  const P=S.player; setLvl(40); ['robber','scholar','calcify','sanguine','deathless'].forEach(id=>P.skills[id]=3); const k=['goldp','xpp','drp','healp','manap','hpp'], b=k.map(x=>skB(x));
  ['robber','scholar','calcify','sanguine','deathless'].forEach(id=>['a','b'].forEach(c=>{ P.skMod[id]=c; eq(canon(k.map(x=>skB(x))),canon(b),id+' '+c+' adds no flat bonus'); delete P.skMod[id]; }));
}]
));

test('Upgrades: Ossified wards each room, Overflow, Deep Well, Gravecaller, Frugal Rites and Grave Sense',()=>{
  const P=S.player; master('bonearmor'); P.skMod.bonearmor='a'; P.shield=0; S.watches=3; startRun(0); eq(P.shield,Math.round(pMax()*OSSIFIED),'a Ward to start the room'); flee();
  master('soulwell'); P.skMod.soulwell='a'; arena([foe({hp:1e6})]); P.mana=10; S.run.souls=0; gainSoul(); eq(P.mana,10+OVERFLOW_MANA);
  master('deathless'); P.skills.reap=3; eq(skCost(SKILL.reap),18); P.skMod.deathless='a'; eq(skCost(SKILL.reap),Math.round(18*DEEP_WELL)); P.mana=50; S.run.cd={}; fix(.5); act('sk:reap'); ok(P.mana>=50-Math.round(18*DEEP_WELL),'pays the lower cost');
  flee(); master('mastery'); P.skMod.mastery='a'; const c=corpse({lvl:5}); raiseScene([c],40); fix(0); P.mana=99; tryRaise(c.id); eq(S.army[S.army.length-1].lvl,7,'two levels higher');
  master('thrift'); P.skMod.thrift='a'; const c2=corpse({rankI:3}); raiseScene([c2],40); fix(.999); P.mana=50; const cost=raiseCost(c2); tryRaise(c2.id); eq(c2.result,'failed'); eq(P.mana,50-cost+Math.floor(cost*FRUGAL));
  P.skMod.thrift='b'; const c3=corpse({}); eq(saltChance(c3),Math.min(SALT_CAP,raiseChance(c3)+30));
});
test('Upgrades: Deep Pockets, Keen Eye, Insight and Field Notes',()=>{
  const P=S.player; master('robber'); master('scholar'); arena([foe()]); const el=foe({elite:true,lvl:10}); fix(.5); const r=S.run; r.gold=0; killLoot(el,r); const g0=r.gold; r.gold=0; P.skMod.robber='a'; killLoot(el,r); near(r.gold,g0*POCKETS,2);
  P.skMod.robber='b'; r.troph={}; fix(.7); killLoot(foe({lvl:3}),r); eq(r.troph['Tunnel Rat'],1,'Keen Eye: a trophy at 70%'); delete P.skMod.robber; r.troph={}; killLoot(foe({lvl:3}),r); eq(r.troph['Tunnel Rat'],undefined);
  const o=foe(), x0=killXp(el), o0=killXp(o); P.skMod.scholar='a'; ok(Math.abs(killXp(el)-x0*INSIGHT)<=1); eq(killXp(o),o0,'ordinary foes unchanged');
  P.skMod.scholar='b'; S.kills={}; S.ti=S.ti||{}; S.ti.notes=0; for(let i=0;i<6;i++) studyFoe('Grave Beetle'); eq(S.kills['Grave Beetle'],9,'every second kill counts twice: 1.5x');
  S.kills['Tunnel Rat']=KNOW_AT-1; S.ti.notes=1; S.notices=[]; studyFoe('Tunnel Rat'); eq(S.kills['Tunnel Rat'],KNOW_AT+1); ok(S.notices.some(n=>/studied Tunnel Rat/.test(n.m)),'the threshold it jumps over still counts');
});
test('Upgrades: Petrified refuses crits, Barbed Hide bites back, Blood Feast wards, Clear Mind refills, Iron Will holds (and 1 more)',()=>steps(
  ['Petrified refuses crits, Barbed Hide bites back, Blood Feast wards, Clear Mind refills, Iron Will holds',()=>{
  const P=S.player; master('calcify'); master('sanguine'); master('deathless'); const s=foe({role:'striker',atk:40,hp:1e6}); arena([s]); P.stats.constitution=300; P.hp=pMax();
  P.skMod.calcify='a'; seq([.5,.5,.5,.5,.1],.5); act('strike'); ok(!(P.dots&&P.dots.bleed),'no wound from a refused crit'); ok(!S.run.log.some(l=>/crit/.test(l.m)&&/hits you/.test(l.m)));
  P.skMod.calcify='b'; const h0=s.hp; fix(.5); act('strike'); ok(h0-s.hp>H(pAtk()*pierceMul(strPen())*(1+.1*sk('edge'))),'the hide bites back');
  P.skMod.sanguine='a'; P.hp=pMax()-5; P.shield=0; healAlly(P,50); eq(P.hp,pMax()); ok(P.shield>0&&P.shield<=Math.round(pMax()*FEAST_CAP),'overheal became ward');
  P.skMod.sanguine='b'; P.hp=pMax()-300; P.mana=0; const got=healAlly(P,100); eq(P.mana,Math.round(got*CLEAR_MIND));
  P.skMod.deathless='b'; P.shield=0; P.hp=pMax(); hurtAlly(P,100); const full=pMax()-P.hp; P.hp=Math.floor(pMax()*.2); const lo=P.hp; hurtAlly(P,100); ok(lo-P.hp<full,'less damage when low');
}],
  ['Deep Mending revives, Bigger Bang sunders, Grave Gas blights, Blood Oath crits',()=>{
  const t=foe({hp:1e6}); arena([t]); const P=S.player; P.mana=999; fix(.5);
  master('mend'); P.skMod.mend='a'; const m=mkMinion({}); m.hp=0; ok(canUse('mend'),'usable for a downed minion alone'); act('sk:mend'); eq(m.hp,Math.round(m.maxHp*MEND_REVIVE));
  master('blast'); P.skMod.blast='a'; S.run.corpses=[corpse()]; act('sk:blast'); ok(hasSt(t,'sundered'));
  P.skMod.blast='b'; S.run.cd={}; S.run.corpses=[corpse()]; act('sk:blast'); ok(t.dots.blight&&t.dots.poison,'poison and blight');
  master('gravepact'); P.skMod.gravepact='a'; S.army=[]; const v=mkMinion({role:'vanguard'}); v.atk=100; S.run.log=[]; fix(.05); act('strike'); ok(S.run.log.some(l=>/Mn\d+ hits .*\(crit\)/.test(l.m)),'a vanguard can crit');
}]
));

test('Upgrades: active upgrades change what the skill does; the Skills tab offers the choice and shows what you chose',()=>steps(
  ['active upgrades change what the skill does',()=>{
  const t=foe({hp:1e6}), o=foe({hp:1e6}); arena([t,o]); const P=S.player; fix(.5); P.mana=999;
  master('curse'); P.skMod.curse='b'; act('sk:curse'); ok(t.curse&&o.curse,'Spreading curses everyone'); near(o.curse.mul,1+.45*.8,1e-9);
  P.skMod.curse='a'; S.run.cd={}; delete t.curse; act('sk:curse'); eq(t.curse.t,5-1,'Lingering lasts 5 turns');
  master('frenzy'); P.skMod.frenzy='a'; act('sk:frenzy'); eq(S.run.frenzy,4);
  master('blast'); P.skMod.blast='b'; S.run.corpses=[corpse()]; act('sk:blast'); ok(t.dots&&t.dots.poison,'Grave Gas poisons');
  master('reap'); P.skMod.reap='b'; const low=foe({hp:1,maxHp:1e6}); S.run.enemies.push(low); setTarget(low.id); P.mana=50; act('sk:reap'); ok(P.mana>=50-18+10,'Soul Reap refunds mana');
  master('edge'); P.skMod.edge='b'; P.hp=10; const hp=P.hp; setTarget(t.id); act('strike'); ok(P.hp>hp-2,'Vampiric heals');
}],
  ['the Skills tab offers the choice and shows what you chose',()=>{ master('spear'); ui.tab='skills'; ok(/data-a="skmod" data-k="spear\|a"/.test(renderAll('choose'))); ACTIONS.skmod('spear|a'); ok(/Upgrade: <b>Impaler/.test(renderAll('chosen'))); }]
));

})();

// ===== from 63-progression
// Mastery paths, capstones and New Game+ pacts (src/game-progression.js, src/ui-progression.js).
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,mkMinion,renderAll,cdx,canon}=window.LOTD_T;
const learn=(p,n)=>{ let left=n; for(const id of PATHS[p].skills){ const k=Math.min(SK_MAX,left); if(k>0) S.player.skills[id]=k; left-=k; } };
const heal=h=>Math.round(h*(1+(xb('healp')+conHeal())/100));   // healing you receive, as healAlly scales it
const throne=()=>{ S.ti=S.ti||{}; S.ti.clr=Object.assign(S.ti.clr||{},{5:1}); };

test('Paths: every skill is on exactly one path; capstones need the level and the points, ties follow the choice',()=>{
  const all=[].concat(...Object.values(PATHS).map(P=>P.skills)); eq(all.length,SKILLS.length); eq(new Set(all).size,SKILLS.length); ok(all.every(id=>SKILL[id]),'known skills');
  eq(pathOf('chill'),'frost'); eq(pathOf('sanguine'),'blood'); eq(pathOf('blast'),'rot'); eq(pathOf('spear'),'bone');
  eq(Object.keys(CAPS).length,8); ok(Object.values(CAPS).every(C=>PATHS[C.path]&&C.name&&C.desc().length>20));
  fresh(29); learn('frost',12); eq(pathPts('frost'),12); eq(capPath(),null,'level 29: none');
  setLvl(30); eq(capPath(),'frost'); eq(capsOn().join(),'frost1'); setLvl(50); eq(capsOn().join(),'frost1,frost2');
  fresh(50); learn('rot',CAP_MIN-1); eq(capPath(),null,'too few points');
  fresh(50); learn('bone',10); learn('blood',10); eq(capTied().join(),'bone,blood'); eq(capPath(),'bone','first in order');
  ok(choosePath('blood')); eq(capPath(),'blood'); ok(!choosePath('nope'));
  S.player.skills.thrift=1; eq(capPath(),'bone','a clear lead beats the choice');
  S.player.sp=0; resetSkills(); eq(capPath(),null,'forgetting recounts');
});

test('Capstones: Bone gives Ward at each room and then Thorns; Blood sends overhealing to the most wounded minion, and every kill heals (and 1 more)',()=>steps(
  ['Bone gives Ward at each room and then Thorns',()=>{
  fresh(30); learn('bone',10); arena([foe()]); S.player.shield=0; roomStart(S.run.enemies); eq(S.player.shield,Math.round(pMax()*CAP_WARD)); ok(!hasFlag('thorns'));
  setLvl(50); S.player.shield=0; roomStart(S.run.enemies); eq(S.player.shield,Math.round(pMax()*CAP_WARD*2)); ok(hasFlag('thorns'),'Thorns');
  fresh(50); arena([foe()]); S.player.shield=0; roomStart(S.run.enemies); eq(S.player.shield,0,'no path, no Ward');
}],
  ['Blood sends overhealing to the most wounded minion, and every kill heals',()=>{
  fresh(30); learn('blood',10); arena([foe()]); const a=mkMinion({}), b=mkMinion({}); a.maxHp=b.maxHp=100; a.hp=80; b.hp=20;
  S.player.hp=pMax()-10; healAlly(S.player,110); eq(b.hp,20+Math.round((heal(110)-10)*CAP_FEED),'half of the overheal'); eq(a.hp,80);
  setLvl(50); const e=foe({hp:0}); S.run.enemies=[e,foe()]; S.player.hp=1; a.hp=10; checkDeaths(); eq(S.player.hp,1+heal(Math.round(pMax()*CAP_COV))); eq(a.hp,10+Math.round(100*CAP_COV));
}],
  ['Frost makes frozen foes take more and burns those that lost a turn, without finishing them',()=>{
  fresh(30); learn('frost',10); arena([foe()]); const e=S.run.enemies[0]; e.stun=1; hurtFoe(e,100); eq(e.hp,1000-Math.round(100*CAP_RIME));
  e.stun=0; e.hp=1000; hurtFoe(e,100); eq(e.hp,900,'not frozen');
  setLvl(50); fix(.5); e.froze=S.run.turn-1; e.hp=900; progTick(); ok(e.hp<900,'Deep Winter'); ok(hasSt(e,'chilled'),'Chilled'); const h=e.hp; progTick(); eq(e.hp,h,'once per frozen turn');
  e.froze=S.run.turn-1; e.capW=null; e.hp=2; progTick(); eq(e.hp,1,'never finishes a foe');
}]
));

test('Capstones: Rot heals you from ticking wounds and spreads poison when a foe falls',()=>{
  fresh(30); learn('rot',10); arena([foe(),foe()]); const [e,o]=S.run.enemies; e.dots={poison:{d:100,t:2}}; S.player.hp=1; tickDots(); eq(S.player.hp,1+heal(Math.round(Math.round(100*(1-foeRes(e,'rot')))*CAP_FESTER)));
  setLvl(50); e.hp=0; delete o.dots; checkDeaths(); ok(o.dots&&o.dots.poison,'poison spread'); eq(o.dots.poison.d,Math.round(pSiph()*CAP_BLOOM));
});

test('Pacts: chosen at New Game+, at most three, kept in the save, through reloads and repairs; each handicap works and the rewards follow',()=>steps(
  ['chosen at New Game+, at most three, kept in the save, through reloads and repairs',()=>{
  fresh(30); throne(); ok(startNGP(null,['hides','claws','bogus','claws','regen','dry'])); eq(S.pacts.join(),'hides,claws,regen'); eq(S.ngp,1);
  const g=normalizeSave(JSON.parse(JSON.stringify(snapshot()))); eq(g.pacts.join(),'hides,claws,regen');
  eq(normalizeSave({v:2,player:{lvl:3},ngp:1,pacts:['dry','x',5,'dry']}).pacts.join(),'dry'); eq(normalizeSave({v:2,player:{lvl:3}}).pacts.length,0,'old saves');
  eq(normalizeSave({v:2,player:{lvl:3},pacts:['dry']}).pacts.length,0,'no pacts outside New Game+'); eq(normalizeSave({v:2,player:{lvl:3,capPath:'x'}}).player.capPath,undefined);
  eq(freshState().pacts.length,0); fresh(30); throne(); startNGP(null); eq(S.pacts.length,0,'none by default'); eq(pactReward(),1);
}],
  ['each handicap works and the rewards follow',()=>{
  fresh(30); S.ngp=1; S.pacts=['hides','claws']; const e=foe({hp:1000,atk:100}); foeRise([e]); eq(e.maxHp,Math.round(1000*(1+PACT_HP))); eq(e.atk,Math.round(100*(1+PACT_ATK)));
  near(ngpReward(),(1+NGP_REWARD)*(1+0.4),1e-9); near(pactDrop(),1.2,1e-9);
  S.pacts=['regen']; arena([foe({hp:500})]); S.run.enemies[0].maxHp=1000; progTick(); eq(S.run.enemies[0].hp,500+Math.round(1000*PACT_REGEN));
  S.pacts=[]; const c={lvl:30,rankI:0,base:'Tunnel Rat'}, base=raiseChance(c); S.pacts=['deaf']; eq(raiseChance(c),base-PACT_RAISE);
  S.pacts=['dry']; S.belt={hp:1,mp:0}; S.player.hp=1; ok(!drink('hp')); eq(S.belt.hp,1); ok(!/data-k="pot:hp"/.test(renderAll('battle')),'no potion button');
  S.pacts=['bitter']; S.player.hp=1; eq(healAlly(S.player,100),Math.round(heal(100)*(1-PACT_BITTER)));
  S.mode='town'; S.run=null; S.pacts=['night']; S.watches=0; endDay(); eq(S.watches,WATCHES-1);
  fresh(30); throne(); startNGP(null,['night']); eq(S.watches,WATCHES-1,'the first day too');
}]
));

test('Pacts: titles for finishing a cycle under one and under three pacts',()=>{
  fresh(30); S.ngp=1; S.pacts=['dry']; S.ti=S.ti||{}; S.ti.clr={}; checkTitles(); ok(!S.ti.got.pk1);
  throne(); checkTitles(); ok(S.ti.got.pk1); ok(!S.ti.got.pk3); S.pacts=['dry','night','deaf']; checkTitles(); ok(S.ti.got.pk3);
  eq(TITLE.pk3.r,5); ok(TITLE.pk1.b.goldp>=4);
});

test('Progression on screen: Skills tab paths, the New Game+ pact picker, the Status chips, two Codex pages, Turkish',()=>{
  fresh(50); learn('bone',10); learn('blood',10); ui.tab='skills'; let h=renderAll('skills');
  ok(/Mastery paths/.test(h)&&h.includes('Bone path')&&h.includes(CAPS.bone2.name)&&h.includes('data-a="cappath" data-k="blood"'),'paths and a tie');
  ACTIONS.cappath('blood'); eq(S.player.capPath,'blood');
  fresh(30); throne(); ui.tab='settings'; h=renderAll('settings'); ok(h.includes('data-a="ngppact" data-k="hides"'),'picker');
  ['hides','claws','regen','dry'].forEach(k=>ACTIONS.ngppact(k)); eq(ui.ngpPacts.join(),'hides,claws,regen','three at most'); ACTIONS.ngppact('claws'); eq(ui.ngpPacts.join(),'hides,regen');
  h=renderAll('settings'); ok(/2 of 3 pacts: \+35% XP and gold/.test(h));
  ACTIONS.ngp(); ACTIONS.ngp(); eq(S.ngp,1); eq(S.pacts.join(),'hides,regen'); eq(ui.ngpPacts,null);
  ui.tab='gates'; h=renderAll('gates'); ok(h.includes(PACTS.hides.name)&&h.includes('+35% XP and gold'),'status chips');
  ok(CODEX.some(c=>c[0]==='capstones')&&CODEX.some(c=>c[0]==='pacts'));
  h=cdx('pacts'); ok(h.includes(PACTS.night.name)&&h.includes('This cycle: '+PACTS.hides.name)); h=cdx('capstones'); ok(h.includes(CAPS.rot2.name));
  const strs=[].concat(...Object.values(CAPS).map(C=>[C.name,C.desc()]),...Object.values(PACTS).map(A=>[A.name,A.desc()]),Object.values(PATHS).map(P=>P.name+' path'),
    [TITLE.pk1.name,TITLE.pk3.name,TITLE.pk1.req,TITLE.pk3.req,'Mastery paths','Capstones','Pacts','Sworn','Follow','No pacts','2 of 3 pacts: +35% XP and gold, +17.5% gear drops.']);
  strs.forEach(s=>ok(trText(s)!==s,'Turkish for: '+s));
});
})();

// ===== from 98-builds
// Hero builds 2.0, R11 (src/game-builds.js): fifth skills, new ultimates, Endurance, titles.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,arena,mkMinion,master,renderAll,cdx}=window.LOTD_T;
test('Builds: every path has five skills; Hoarfrost Lance freezes, chills the neighbors, and its upgrades (and 1 more)',()=>steps(
  ['every path has five skills; Hoarfrost Lance freezes, chills the neighbors, and its upgrades',()=>{
  Object.keys(PATHS).forEach(p=>eq(PATHS[p].skills.length,5,p)); eq(pathOf('lance'),'frost'); eq(pathOf('pest'),'rot');
  fresh(30); setLvl(40); const P=S.player; P.skills.lance=1; const a=foe({hp:1e6}), b=foe({hp:1e6}), c=foe({hp:1e6}); arena([a,b,c]); P.mana=99; fix(.5); ok(canUse('lance')); useSkill('lance',b);
  ok(b.hp<1e6,'it hurts'); ok(b.stun>0,'frozen'); ok(hasSt(a,'chilled')&&hasSt(c,'chilled'),'the neighbors are chilled'); eq(skCd('lance'),SKILL.lance.cd+1);
  const d1=1e6-b.hp; P.skills.lance=3; P.skMod.lance='a'; S.run.cd={}; b.hp=1e6; b.stun=1; useSkill('lance',b); ok(1e6-b.hp>d1*LANCE_SHATTER*.9,'Shatterpoint: '+(1e6-b.hp)+' vs '+d1);
  P.skMod.lance='b'; S.run.cd={}; a.stun=0; c.stun=0; useSkill('lance',b); ok(a.stun>0||c.stun>0,'Rime Spread freezes a neighbor');
  const bo=foe({hp:1e6,boss:true}); arena([bo]); P.skMod.lance=null; P.skills.lance=1; fix(.99); P.mana=99; useSkill('lance',bo); ok(!(bo.stun>0),'a boss can resist');
}],
  ['Pestilence makes wounds tick harder per wound; Contagion and Virulence',()=>{
  fresh(30); setLvl(40); const P=S.player; const e=foe({hp:1e6}); arena([e]); addDot(e,'poison',100,5); const h0=e.hp; tickDots(); const t0=h0-e.hp;
  P.skills.pest=2; e.hp=1e6; addDot(e,'bleed',1,5); addDot(e,'burn',1,5); delete e.dots.bleed; delete e.dots.burn; addDot(e,'blight',100,5); eq(pestN(e),2); near(pestK(e),1+PEST_STEP*2*2,1e-9);
  P.skills.pest=3; P.skMod.pest='a'; const x=foe({hp:10}), y=foe({hp:1e6}); arena([x,y]); addDot(x,'poison',5,3); addDot(x,'blight',5,3); x.hp=0; checkDeaths(); ok(y.dots&&(y.dots.poison||y.dots.blight),'Contagion passes a wound on');
  P.skMod.pest='b'; fix(0); ok(pestCrit(),'Virulence can crit'); P.skMod.pest='a'; ok(!pestCrit());
  ok(t0>0);
}]
));

test('Builds: Endurance grows your side\'s damage after turn 5 with Constitution, capped (and 2 more)',()=>steps(
  ['Endurance grows your side\'s damage after turn 5 with Constitution, capped',()=>{
  fresh(30); setLvl(40); const P=S.player; P.stats.constitution=200; arena([foe({hp:1e6})]); S.run.turn=5; eq(endureK(),1); S.run.turn=6; near(endureK(),1+CON_ENDURE*200/10,1e-9); S.run.turn=200; near(endureK(),1+CON_ENDURE_CAP,1e-9);
  const m6=(S.run.turn=6,dmgMul()), m1=(S.run.turn=1,dmgMul()); ok(m6>m1,'it feeds every hit');
}],
  ['Requiem has every minion act again; The Long Name raises the fallen as thralls for the room',()=>{
  fresh(30); setLvl(25); S.mode='town'; chooseUlt('requiem'); const m=mkMinion({lvl:20}), n=mkMinion({lvl:20}); const e=foe({hp:1e9}); arena([e]); S.run.souls=SOUL_MAX; ok(useUlt()); eq(S.run.requiem,S.run.turn); const h=e.hp; requiemStrikes(); ok(e.hp<h,'a second action');
  S.mode='town'; S.run=null; chooseUlt('longname'); const w=foe({hp:10}), big=foe({hp:1e9}); arena([w,big]); S.run.souls=SOUL_MAX; useUlt(); const n0=S.army.length; w.hp=0; checkDeaths(); eq(S.army.length,n0+1,'a thrall rises'); const t=S.army[S.army.length-1]; ok(t.thrall&&t.ln); eq(armyUsed(),n0,'it holds no slot');
  lnClear(); eq(S.army.length,n0,'gone after the room');
  const b=foe({hp:10,boss:true}); arena([b,foe({hp:1e9})]); S.run.lname=S.run.turn+2; b.hp=0; checkDeaths(); ok(!S.army.some(x=>x.ln),'not a boss');
}],
  ['titles, Codex and Turkish',()=>{
  fresh(30); S.ti=S.ti||{}; S.ti.got=S.ti.got||{}; S.ti.longHaul=1; PATHS.frost.skills.forEach(id=>S.player.skills[id]=3); checkTitles(); ok(S.ti.got.b_haul&&S.ti.got.b_five);
  ok(cdx('skills').includes('Hoarfrost Lance')||renderAll('skills').includes('Hoarfrost Lance'));
  VIEW.lang='tr'; [SKILL.lance.desc(2),SKILL.pest.desc(2),ULTS.requiem.desc,ULTS.longname.desc,SKILL_MODS.lance.a[1],SKILL_MODS.pest.b[1]].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
}]
));

test('Builds: each path\'s signature opens at level 40 for the leaning path, once a room, and does what it says',()=>{
  fresh(30); setLvl(39); const P=S.player; PATHS.frost.skills.forEach(id=>P.skills[id]=3); eq(sgnPath(),null,'not before level 40'); setLvl(SGN_LV); eq(sgnPath(),'frost');
  PATHS.bone.skills.forEach(id=>P.skills[id]=3); P.capPath='bone'; eq(sgnPath(),'bone','a tie goes to the chosen path'); PATHS.bone.skills.forEach(id=>P.skills[id]=0); delete P.capPath;
  const a=foe({hp:1e6}), b=foe({hp:1e6,boss:true}); arena([a,b]); b.charging=true; b.move=Object.keys(BOSS_ABIL)[0]; P.mana=99; ok(canSgn()); const t0=S.run.turn; ok(useSgn()); eq(S.run.turn,t0,'a free action: the turn goes on'); eq(S.mode,'battle'); ok(a.stun>0,'White Silence freezes'); ok(!(b.stun>0)&&hasSt(b,'chilled')&&!b.charging,'a boss is chilled and its charge breaks'); eq(P.mana,99-SGN_COST); ok(!canSgn(),'once a room'); ok(!useSgn());
  S.run.sgnU=0; PATHS.frost.skills.forEach(id=>P.skills[id]=0); PATHS.blood.skills.forEach(id=>P.skills[id]=3); eq(sgnPath(),'blood');
  const m=mkMinion({lvl:30}); m.hp=1; const x=foe({hp:1e6}), y=foe({hp:1e6,boss:true}); arena([x,y]); P.mana=99; useSgn(); near(1e6-x.hp,1e6*SGN_DRAIN,2); near(1e6-y.hp,1e6*SGN_DRAIN_BOSS,2); ok(m.hp>1,'the drain mends the most hurt');
  PATHS.blood.skills.forEach(id=>P.skills[id]=0); PATHS.bone.skills.forEach(id=>P.skills[id]=3); S.run.sgnU=0; P.mana=99; useSgn(); ok(m.mw>=Math.round(m.maxHp*SGN_WARD),'Ossuary Gate wards');
  PATHS.bone.skills.forEach(id=>P.skills[id]=0); PATHS.rot.skills.forEach(id=>P.skills[id]=3); const p1=foe({hp:1e6}), p2=foe({hp:1e6}); arena([p1,p2]); addDot(p1,'poison',5,3); S.run.sgnU=0; P.mana=99; useSgn(); ok(p1.hp<1e6-5,'a poisoned foe bursts'); ok(p2.dots&&p2.dots.blight,'every foe is blighted');
  const last=foe({hp:1}); arena([last]); addDot(last,'poison',5,3); S.run.sgnU=0; P.mana=99; useSgn(); ok(S.mode!=='battle','a room the signature ends is won');
});
test('Builds: skill runes drop from wardens, masters and guardians, slot in town one per skill, and crumble to dust as duplicates',()=>{
  fresh(30); const P=S.player; eq(RUNE_IDS.length,16); RUNE_IDS.forEach(id=>ok(SKILL[RUNES[id].sk]&&SKILL[RUNES[id].sk].type==='active',id));
  S.mode='town'; ok(!slotRune('spear','spear_a'),'not owned'); gainRune('spear_a'); ok(runeOwned('spear_a')); ok(slotRune('spear','spear_a')); eq(P.runes.spear,'spear_a'); ok(!slotRune('spear','chill_a'),'the wrong skill');
  const d0=S.dust||0; gainRune('spear_a'); eq(S.dust,d0+RUNE_DUST); eq(S.runes.filter(x=>x==='spear_a').length,1); ok(slotRune('spear',null)); ok(!P.runes.spear);
  const w=foe({hp:1,boss:true}); w.tw=5; w.base=TW_BOSS[0]; arena([w]); const n0=S.runes.length, d1=S.dust; w.hp=0; checkDeaths(); eq(S.runes.length+(S.dust-d1)/RUNE_DUST,n0+2,'a warden leaves two runes the first time');
  const g=JSON.parse(JSON.stringify(S)); g.runes.push('nope','chill_a'); g.player.runes={spear:'chill_a',chill:'chill_a',reap:'reap_b'}; runesFix(g); ok(!g.runes.includes('nope')); eq(g.player.runes.chill,'chill_a'); ok(!g.player.runes.spear&&!g.player.runes.reap,'bad and unowned slots go');
  const h={player:{}}; runesFix(h); ok(!('runes' in h)&&!('runes' in h.player),'a save without runes gets none');
});
test('Builds: each rune changes its skill',()=>{
  fresh(30); setLvl(40); const P=S.player; S.runes=RUNE_IDS.slice(); P.runes={}; ['spear','chill','reap','curse','frenzy','blast','mend','lance'].forEach(id=>P.skills[id]=1);
  let a=foe({hp:1e6}), b=foe({hp:1e6}), c=foe({hp:1e6}); arena([a,b,c]); P.runes.spear='spear_b'; P.mana=999; fix(.5); useSkill('spear',b); ok(hasSt(b,'sundered'),'Sundering Spear');
  P.runes.chill='chill_a'; S.run.cd={}; useSkill('chill',b); ok(a.hp<1e6&&c.hp<1e6,'Avalanche hits the rest');
  P.runes.curse='curse_b'; S.run.cd={}; useSkill('curse',a); eq(a.resD,RUNE_DEEP,'Deep Curse');
  P.runes.frenzy='frenzy_b'; S.run.cd={}; const hp=P.hp; useSkill('frenzy'); ok(P.hp<hp,'Last Frenzy costs HP'); eq(S.run.frenzy,4);
  P.runes.reap='reap_b'; const k=foe({hp:1}); arena([k,foe({hp:1e6})]); S.run.souls=0; S.run.cd={}; P.mana=999; useSkill('reap',k); eq(S.run.souls,1,'Soul Harvest');
  P.runes.reap='reap_a'; const k2=foe({hp:1}); arena([k2,foe({hp:1e6})]); S.run.cd={}; S.run.reapRs=0; P.mana=999; useSkill('reap',k2); eq(skCd('reap'),0,'Second Harvest'); eq(S.run.reapRs,1);
  S.run.sweep=1; ok(!hasRune('reap','a'),'no runes in a Sweep'); S.run.sweep=0;
});
test('Builds: signatures and runes on the Skills tab, the Codex, titles and Turkish',()=>{
  fresh(30); setLvl(40); PATHS.rot.skills.forEach(id=>S.player.skills[id]=3); S.runes=RUNE_IDS.slice(); S.mode='town'; ui.tab='skills';
  const h=renderAll('skills'); ok(h.includes('Bloom of Ruin'),'the signature shows'); ok(h.includes(RUNES.spear_a.name),'the rune row shows');
  ok(cdx('skills').includes('Runes'),'the Codex'); S.player.runes={blast:'blast_a'}; const st=statusHTML(); ok(st.includes('Build: Rot')&&st.includes('Signature: Bloom of Ruin')&&st.includes('Chain'),'the build line');
  S.ti=S.ti||{}; S.ti.got=S.ti.got||{}; S.ti.sgnCast=100; checkTitles(); ok(S.ti.got.b_runes&&S.ti.got.b_sgn);
  VIEW.lang='tr'; [SGN.frost.name,SGN.blood.desc(),SGN.rot.desc(),RUNES.lance_a.desc,RUNES.reap_b.name].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
})();

// ===== from 98-research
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
