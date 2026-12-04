// ===== from 07-raising
// Raising tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Raising: chance rises with Will and level, falls for rank, elites and bosses, clamped 1-80; a success adds a named minion with a trait (bosses two) (and 1 more)',()=>steps(
  ['chance rises with Will and level, falls for rank, elites and bosses, clamped 1-80',()=>{
  const c=corpse({lvl:1}); const base=raiseChance(c); eq(base,Math.round(RAISE_BASE+4*RAISE_WILL)); eq(RAISE_BASE,18); eq(RAISE_WILL,1.1); eq(RAISE_MIN,1); eq(RAISE_MAX,80); eq(SALT_CAP,95);
  S.player.stats.will=10; ok(raiseChance(c)>base); S.player.stats.will=4;
  ok(raiseChance(corpse({elite:true}))<base); ok(raiseChance(corpse({boss:true}))<raiseChance(corpse({elite:true})));
  { const b=corpse({boss:true,lvl:-20}), b0=raiseChance(b); S.army.push({boss:true}); eq(raiseChance(b),b0-RAISE_BOSS_EACH,'each boss owned lowers boss raises'); S.army.pop(); }
  eq(raiseChance(corpse({lvl:99})),1); S.player.lvl=99; eq(raiseChance(c),80); S.player.lvl=1;
  S.player.skills.mastery=2; eq(raiseChance(c),base+8);
}],
  ['a success adds a named minion with a trait (bosses two)',()=>{
  const c=corpse(), b=corpse({boss:true,name:'The Rat King',base:'The Rat King',role:'reaper'}); const r=raiseScene([c,b],5); fix(0); const P=S.player; P.mana=100;
  tryRaise(c.id); eq(S.army.length,1); eq(P.mana,100-raiseCost(c)); eq(c.result,'raised'); ok(c.tried); eq(S.army[0].traits.length,1); eq(S.army[0].hp,S.army[0].maxHp); eq(S.ti.raised,1); eq(r.raised,1);
  tryRaise(b.id); eq(S.army[1].traits.filter(t=>t!=='commander').length,2); ok(S.army[1].traits[0]!==S.army[1].traits[1]); ok(S.army[0].nick!==S.army[1].nick,'unique names');
  tryRaise(c.id); eq(S.army.length,2,'a body can only be tried once');
}],
  ['a failure still spends the mana',()=>{ const c=corpse(); raiseScene([c]); fix(.999); S.player.mana=50; tryRaise(c.id); eq(S.army.length,0); eq(c.result,'failed'); eq(S.player.mana,50-raiseCost(c)); }]
));

test('Raising: blocked when the army is full or mana is short; Grave Salts add 20% (up to 95%) and are used up (and 3 more)',()=>steps(
  ['blocked when the army is full or mana is short',()=>{
  const c=corpse(); raiseScene([c]); fix(0); S.player.mana=0; tryRaise(c.id); ok(!c.tried); ok(/mana/.test(S.run.events[0].m));
  S.player.mana=100; while(S.army.length<slots()) mkMinion({}); tryRaise(c.id); ok(!c.tried); ok(/full/.test(S.run.events[0].m)); eq(S.player.mana,100);
}],
  ['Grave Salts add 20% (up to 95%) and are used up',()=>{
  const c=corpse(); raiseScene([c]); S.salts=2; S.player.mana=100; eq(saltChance(c),raiseChance(c)+SALT_BONUS); eq(saltChance(corpse({lvl:-99})),95);
  fix((raiseChance(c)+5)/100); tryRaise(c.id,true); eq(S.army.length,1,'salt turned a miss into a raise'); eq(S.salts,1);
}],
  ['gear-bearers rise with three empty gear slots',()=>{ const c=corpse({armed:true,name:'Warren Bandit',base:'Warren Bandit'}); raiseScene([c]); fix(0); S.player.mana=99; tryRaise(c.id); const m=S.army[0]; ok(m.armed); eq(Object.keys(m.eq).join(),'weapon,armor,relic'); eq(S.ti.armed,1); }],
  ['cost depends on rank and boss',()=>{ eq(raiseCost(corpse()),8); eq(raiseCost(corpse({rankI:2})),14); eq(raiseCost(corpse({boss:true})),12); }],
  ['only possible on the raise screen',()=>{ const c=corpse(); arena([foe()]); S.run.corpses=[c]; S.player.mana=99; fix(0); tryRaise(c.id); eq(S.army.length,0); }]
));

test('Raising: "Raise the best" tries bodies most valuable first, salts the boss, and stops when the army is full (and 1 more)',()=>steps(
  ['"Raise the best" tries bodies most valuable first, salts the boss, and stops when the army is full',()=>{
  const low=corpse({lvl:1}), boss=corpse({boss:true,name:'The Rat King',base:'The Rat King',role:'reaper',lvl:3}), el=corpse({elite:true,lvl:2});
  raiseScene([low,boss,el],20); S.player.mana=999; S.salts=2; S.player.stats.will=4; const cap=slots(); fix(0);
  ui.tab='gates'; const rh=renderAll('raise'); ok(/data-a="raisebest"/.test(rh)); ok(!/undefined/.test(rh),'no undefined on the raise screen');
  const n=raiseBest(); ok(n>=1); ok(boss.tried&&boss.result==='raised','the boss first'); eq(S.salts,cap>=2?0:1,'salts on the boss and elite');
  ok(S.army.length<=cap); if(cap<3) ok(!low.tried,'stops when full');
}],
  ['a full army offers to release its weakest minion right on the raise screen',()=>{
  setLvl(1); const strong=mkMinion({lvl:5}), weak=mkMinion({lvl:1}); while(S.army.length<slots()) mkMinion({lvl:3});
  raiseScene([corpse({})],1); S.run.lastXp=0; S.player.lvl=1; let h=renderAll('full'); ok(new RegExp('data-a="release" data-k="'+weak.uid+'"[^>]*>Release your weakest, '+weak.nick).test(h));
  ACTIONS.release(String(weak.uid)); ok(/Confirm: release/.test(renderAll('confirm'))); ACTIONS.release(String(weak.uid)); ok(!S.army.includes(weak)); ok(S.army.includes(strong));
}]
));

})();

// ===== from 08-minions-traits-and-evolution
// Minions, Traits And Evolution tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Minions: Thick-boned adds 25% HP, Vicious 20% attack; Will, minion power gear and Grave Pact make minions stronger (and 3 more)',()=>steps(
  ['Thick-boned adds 25% HP, Vicious 20% attack',()=>{
  setLvl(40); const o={lvl:40,rankI:5}, a=mkMinion(o), b=mkMinion(Object.assign({traits:['thick']},o)), c=mkMinion(Object.assign({traits:['vicious']},o));
  near(b.maxHp/a.maxHp,1.25,.02); near(c.atk/a.atk,1.2,.03); eq(c.maxHp,a.maxHp);
}],
  ['Will, minion power gear and Grave Pact make minions stronger',()=>{
  const a=mkMinion({lvl:10}); const h=a.maxHp; S.player.stats.will=20; syncMinion(a); ok(a.maxHp>h);
  const h2=a.maxHp; S.player.skills.gravepact=3; syncMinion(a); near(a.maxHp/h2,1.18,.02); const h3=a.maxHp; wear('0-tc'); syncMinion(a); ok(a.maxHp>h3);
}],
  ['Stalwart and Swarmguard cut damage taken',()=>{
  arena([foe()]); const a=mkMinion({traits:['stalwart']}); a.hp=a.maxHp=1000; hurtAlly(a,100); eq(a.hp,920);
  const b=mkMinion({}); b.hp=b.maxHp=1000; wear('w4'); hurtAlly(b,100); eq(b.hp,925);
}],
  ['Leeching heals, Frenzied can strike twice',()=>{
  const t=foe({hp:1e6}); arena([t]); const m=mkMinion({traits:['leech','frenzied']}); m.atk=100; m.hp=10; m.maxHp=1000;
  seq([.5,.9,.5,.5,.1,.5]); act('strike'); ok(m.hp>10,'leech healed'); const d=H(100*dmgMul()); ok(1e6-t.hp>=H(pAtk()*dmgMul())+d,'minion hit');
}],
  ['downed minions shatter or bind back; Grave-bound and Bone Bank never shatter',()=>{
  arena([foe({hp:0,dead:true})]); fix(0); const a=mkMinion({}), b=mkMinion({traits:['gravebound']}); a.hp=0; b.hp=0;
  roomWon(); ok(!S.army.includes(a),'shattered'); ok(S.army.includes(b)); eq(b.hp,Math.ceil(b.maxHp*.4));
  S.mode='battle'; const c=mkMinion({}); c.hp=0; wear('u0'); roomWon(); ok(S.army.includes(c),'Bone Bank kept it');
}]
));

test('Minions: shattered gear-bearers drop their gear into the bag; evolve at +5, +10, +18 and +28 levels, each stage with its own buff and a trait (and 1 more)',()=>steps(
  ['shattered gear-bearers drop their gear into the bag',()=>{
  arena([foe({hp:0,dead:true})]); fix(0); const m=mkMinion({armed:true,eq:{weapon:{u:++S.uid,id:'0-wa'},armor:null,relic:null}}); m.hp=0; roomWon();
  ok(S.inv.some(it=>it.id==='0-wa'));
}],
  ['evolve at +5, +10, +18 and +28 levels, each stage with its own buff and a trait',()=>{
  setLvl(30); const m=mkMinion({lvl:1}); const h=m.maxHp; m.lvl=6; checkEvolve(m); syncMinion(m); eq(m.stage,1); eq(m.traits.length,1); eq(mName(m),'Greater Tunnel Rat'); eq(S.ti.evolved,1);
  m.lvl=11; checkEvolve(m); eq(m.stage,2); eq(m.traits.length,2); eq(S.ti.elder,1); m.lvl=18; checkEvolve(m); eq(m.stage,2,'not Ancient before +18'); m.lvl=19; checkEvolve(m); eq(m.stage,3); eq(S.ti.ancient,1); eq(mName(m),'Ancient Tunnel Rat');
  m.lvl=60; checkEvolve(m); eq(m.stage,4,'Eternal is the last stage'); eq(S.ti.eternal,1); eq(m.traits.length,4);
  const p=mkMinion({lvl:30,rankI:5}), q=mkMinion({lvl:30,rankI:5,stage:2}), g=mkMinion({lvl:30,rankI:5,stage:1});
  near(g.maxHp/p.maxHp,1.2,.01,'Greater HP'); near(g.atk/p.atk,1.1,.02,'Greater attack'); near(q.maxHp/p.maxHp,1.3,.01,'Elder HP'); near(q.atk/p.atk,1.3,.02,'Elder attack');
  const e=mkMinion({lvl:30,rankI:5,stage:4}); near(e.maxHp/p.maxHp,1.65,.01,'Eternal HP'); ok(/Greater \+20% HP, \+10% ATK; Elder/.test(minionDetail(q)),'buffs listed by stage'); ok(/Base stats/.test(minionDetail(q)));
}],
  ['evolving through XP or the Bone Altar works too',()=>{ setLvl(30); const m=mkMinion({lvl:1}); minionXp(m,1e5); eq(m.stage,4); const k=mkMinion({lvl:1}); S.gold=1e6; for(let i=0;i<5;i++) empower(k.uid); eq(k.stage,1); }]
));

test('Minions: names read naturally; releasing returns gear; trait rolls never repeat',()=>steps(
  ['names read naturally',()=>{
  eq(mName({name:'The Rat King',stage:2}),'The Elder Rat King'); eq(mName({name:'Crypt Ghoul',stage:1}),'Greater Crypt Ghoul'); eq(mName({name:'Imp'}),'Imp');
  eq(withArticle('Elder Imp'),'an Elder Imp'); eq(withArticle('Greater Imp'),'a Greater Imp'); eq(withArticle('The Elder Rat King'),'The Elder Rat King'); eq(theName('Imp'),'the Imp'); eq(theName('The Rat King'),'the Rat King');
}],
  ['releasing returns gear; trait rolls never repeat',()=>{
  const m=mkMinion({armed:true,eq:{weapon:{u:++S.uid,id:'0-wa'},armor:{u:++S.uid,id:'0-aa'},relic:null}}); release(m.uid); eq(S.army.length,0); eq(S.inv.length,2);
  const have=[]; let t; while((t=rollTrait(have))) have.push(t); eq(have.length,TRAIT_IDS.length); eq(new Set(have).size,have.length);
}]
));

})();

// ===== from 09-gear-bearers
// Gear-Bearers tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Gear-bearers: giving gear raises stats, taking it back returns it; ordinary minions cannot hold gear; full bag blocks taking gear; no swaps in battle (and 1 more)',()=>steps(
  ['giving gear raises stats, taking it back returns it',()=>{
  const m=mkMinion({armed:true,eq:{weapon:null,armor:null,relic:null},lvl:5}); const a=m.atk, h=m.maxHp; const w=give('2-wa'), ar=give('2-aa');
  giveGear(m.uid,w.u); ok(m.atk>a); giveGear(m.uid,ar.u); ok(m.maxHp>h); eq(S.inv.length,0);
  const w2=give('3-wa'); giveGear(m.uid,w2.u); eq(m.eq.weapon.id,'3-wa'); ok(S.inv.some(x=>x.id==='2-wa'),'old weapon back in bag');
  takeGear(m.uid,'armor'); eq(m.eq.armor,null); eq(m.maxHp,Math.min(m.maxHp,m.maxHp)); ok(m.hp<=m.maxHp);
}],
  ['ordinary minions cannot hold gear; full bag blocks taking gear; no swaps in battle',()=>{
  const n=mkMinion({}); const it=give('0-wa'); giveGear(n.uid,it.u); eq(S.inv.length,1);
  const m=mkMinion({armed:true,eq:{weapon:{u:++S.uid,id:'0-wa'},armor:null,relic:null}}); while(S.inv.length<bagMax()) give('0-ta');
  takeGear(m.uid,'weapon'); ok(m.eq.weapon,'kept when the bag is full'); ok(S.notices.some(x=>/bag is full/.test(x.m)));
  S.inv=[]; arena([foe()]); takeGear(m.uid,'weapon'); ok(m.eq.weapon,'not in battle');
}],
  ['gear converts sensibly into minion attack and HP',()=>{ const o=gearBonus({eq:{weapon:{id:'0-wa'},armor:{id:'0-aa'},relic:{id:'0-tc'}}}); ok(o.atk>0&&o.hp>0&&o.mpow>0); eq(gearBonus({}).atk,0); }]
));

})();

// ===== from 40-minion-fusion
// Minion Fusion tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Fusion: two minions of one role become one stronger minion; same role, in town, paid for; levels and traits are capped and gear comes back (and 1 more)',()=>steps(
  ['two minions of one role become one stronger minion',()=>{
  setLvl(20); const a=mkMinion({role:'striker',lvl:10,traits:['thick']}), b=mkMinion({role:'striker',lvl:12,traits:['vicious','thick'],stage:1}); S.gold=1e4;
  const c=fuseCost(a,b); eq(c,(10+12)*60); const k=fuse(a.uid,b.uid); ok(k===b,'the stronger survives'); eq(S.army.length,1); eq(k.lvl,12+FUSE_LV); eq(k.traits.join(),'vicious,thick'); eq(S.gold,1e4-c); eq(k.hp,k.maxHp); eq(T_('fused'),1); invariants('fused');
}],
  ['same role, in town, paid for; levels and traits are capped and gear comes back',()=>{
  setLvl(10); S.gold=1e5; const a=mkMinion({role:'striker',lvl:12,traits:['thick','vicious','leech']}), v=mkMinion({role:'vanguard',lvl:5});
  eq(fuse(a.uid,v.uid),null,'different roles'); eq(fuse(a.uid,a.uid),null,'itself');
  const b=mkMinion({role:'striker',lvl:11,armed:true,eq:{weapon:{u:++S.uid,id:'1-wa'},armor:null,relic:null},traits:['stalwart','gravebound','venom']});
  S.gold=0; eq(fuse(a.uid,b.uid),null,'no gold'); S.gold=1e5; arena([foe()]); eq(fuse(a.uid,b.uid),null,'not in battle'); flee();
  const k=fuse(a.uid,b.uid); ok(k===a); eq(k.lvl,12,'never past your level + 2'); eq(k.traits.length,FUSE_TRAITS); ok(S.inv.some(it=>it.id==='1-wa'),'gear back in the bag');
}],
  ['a minion takes part in at most two fusions',()=>{
  setLvl(40); S.gold=1e6; const a=mkMinion({role:'striker',lvl:20}); for(let i=0;i<FUSE_MAX;i++){ const b=mkMinion({role:'striker',lvl:10}); ok(fuse(a.uid,b.uid)===a,'fusion '+(i+1)); }
  const c=mkMinion({role:'striker',lvl:10}); ok(!canFuse(a,c)); eq(fuse(a.uid,c.uid),null); eq(a.fused,FUSE_MAX);
  const d=mkMinion({role:'striker',lvl:10}), e=mkMinion({role:'striker',lvl:9}); e.fused=1; ok(fuse(d.uid,e.uid)); eq(d.fused,2,'fusions carry over'); ok(!canFuse(d,c));
}]
));

test('Fusion: the Flesh Pit on the Town tab asks before it consumes a minion',()=>{
  setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); S.gold=1e4; const a=mkMinion({role:'mender',lvl:8}), b=mkMinion({role:'mender',lvl:9}); mkMinion({role:'reaper'}); ui.tab='fuse';   /* R40: the Army's Flesh Pit page */
  let h=renderAll('pit'); ok(new RegExp('data-a="fusepick" data-k="'+a.uid+'"').test(h)); ACTIONS.fusepick(String(a.uid)); h=renderAll('picked'); ok(new RegExp('data-a="fuse" data-k="'+b.uid+'"').test(h));
  ACTIONS.fuse(String(b.uid)); eq(S.army.length,3,'asks first'); ok(/Confirm/.test(renderAll('confirm'))); ACTIONS.fuse(String(b.uid)); eq(S.army.length,2); ok(ui.msg&&ui.msg.c==='ok'); eq(ui.fuse,null);
});

})();

// ===== from 69-corpses
// Corpse conditions: how a foe died marks its body (CORPSE_CONDS, deathCond, stitchUp in src/game-gate-rules.js; the killing-blow
// context KILL and the raise in src/game-runs.js; the death traits in src/game-skills-market.js; condHTML in src/ui-screens.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,renderAll,cdx}=window.LOTD_T;
const body=()=>S.run.corpses[S.run.corpses.length-1];
const tickKill=(e,k)=>{ e.dots={[k]:{d:50,t:2}}; tickDots(); checkDeaths(); return body(); };

test('Corpses: each condition comes from its cause; first match wins (preserved, clean, rot, tainted, charred, mangled)',()=>steps(
  ['each condition comes from its cause',()=>{
  fresh(); let a=foe({hp:5,stun:2}); arena([a]); fix(.5); act('strike'); eq(body().cd,'preserved','frozen at death');
  fresh(); setLvl(18); S.player.skills.reap=1; S.player.mana=100; a=foe({hp:5,maxHp:1e6}); arena([a]); act('sk:reap'); eq(body().cd,'clean','Reap');
  fresh(); a=foe({hp:1000,maxHp:1e6}); arena([a]); const m=mkMinion({role:'reaper'}); m.atk=1e5; S.run.execute=true; fix(.5); act('strike'); eq(body().cd,'clean','a reaper under Execute');
  fresh(); a=foe({hp:5,maxHp:1e6,dots:{blight:{d:1,t:3}}}); arena([a]); fix(.5); act('strike'); eq(body().cd,'rot','died Blighted');
  fresh(); a=foe({hp:10,maxHp:1e6}); arena([a]); eq(tickKill(a,'poison').cd,'tainted','a poison tick');
  fresh(); a=foe({hp:10,maxHp:1e6}); arena([a]); eq(tickKill(a,'burn').cd,'charred','a burn tick');
  fresh(); a=foe({hp:1,maxHp:1}); arena([a]); fix(.5); act('strike'); eq(body().cd,'mangled','the blow went past HP + max HP');
  fresh(); a=foe({hp:5,maxHp:1e6}); arena([a]); fix(.5); act('strike'); ok(!('cd' in body()),'a plain blow leaves no condition');
  fresh(); a=foe({hp:10,maxHp:1e6}); arena([a]); ok(!('cd' in tickKill(a,'bleed')),'a bleed tick is a plain death');
}],
  ['first match wins (preserved, clean, rot, tainted, charred, mangled)',()=>{
  const kill=(o,k,d)=>{ fresh(); const e=foe(Object.assign({hp:10,maxHp:5},o)); arena([e]); KILL=k||null; hurtFoe(e,d||1000); KILL=null; return corpseOf(e).cd; };
  eq(kill({stun:1},'reap'),'preserved'); eq(kill({dots:{blight:{d:1,t:2}}},'reap'),'clean'); eq(kill({dots:{blight:{d:1,t:2}}},'poison'),'rot');
  eq(kill({},'poison'),'tainted','a poison kill past max HP is still Tainted'); eq(kill({},'burn'),'charred'); eq(kill({},null),'mangled');
  eq(kill({},null,15),undefined,'overkill of exactly max HP is not Mangled'); eq(kill({},'blight'),'rot','a blight tick on its last turn');
}]
));

test('Corpses: the death trait replaces the random one; a boss rolls one more, an elite keeps its affix (and 1 more)',()=>steps(
  ['the death trait replaces the random one; a boss rolls one more, an elite keeps its affix',()=>{
  for(const k of Object.keys(CORPSE_CONDS)){ fresh(); const c=corpse({cd:k}); raiseScene([c],10); fix(0); tryRaise(c.id); const m=S.army[S.army.length-1]; eq(String(m.traits),CORPSE_CONDS[k].trait,k); eq(m.cd,k); }
  fresh(); let c=corpse({cd:'charred',boss:true}); raiseScene([c],10); fix(0); tryRaise(c.id); let m=S.army[0]; eq(m.traits[0],'cinderborn'); ok(TRAIT_IDS.includes(m.traits[1]),'a boss rolls a second, common trait');
  fresh(); c=corpse({cd:'clean',elite:true,aff:['plague']}); raiseScene([c],10); fix(0); tryRaise(c.id); m=S.army[0]; eq(m.traits[0],'unmarred'); ok(m.traits.includes(AFFIX.plague.trait),'the elite keeps its affix trait');
  fresh(); c=corpse(); raiseScene([c],10); fix(0); tryRaise(c.id); m=S.army[0]; ok(TRAIT_IDS.includes(m.traits[0])&&!('cd' in m),'no condition: random as before');
  ok(DEATH_TRAITS.every(t=>TRAITS[t]&&!TRAIT_IDS.includes(t)),'death traits stay out of TRAIT_IDS (Menagerie)');
}],
  ['the condition moves the raise chance before the clamp, and the raise screen shows it',()=>{
  fresh(); raiseScene([],10); const base=raiseChance(corpse());
  for(const k of Object.keys(CORPSE_CONDS)) eq(raiseChance(corpse({cd:k}))-base,CORPSE_CONDS[k].raise,k);
  eq(raiseChance(corpse({cd:'bogus'})),base,'an unknown key adds nothing');
  const c=corpse({cd:'preserved'}); raiseScene([c,corpse({cd:'mangled'})],10); S.run.lastXp=0; const h=renderAll('raise conditions');
  ok(h.includes('Preserved +15%')&&h.includes('Rises Rimeborn')&&h.includes('Mangled -8%')&&h.includes('Rises Stitched'),'chips on the raise screen');
  ok(h.includes('title="'+TRAITS.rimeborn.desc+'"'),'the trait tooltip');
  S.mode='town'; S.run=null; const x=cdx('raising'); ok(x.includes('How they died')&&x.includes('How it died')&&Object.keys(CORPSE_CONDS).every(k=>x.includes(CORPSE_CONDS[k].name)),'the Codex table');
}]
));

test('Corpses: Rimeborn chills, Cinderborn burns and is immune, Unmarred is stronger; Stitched rises once per room at 25% HP, with 10% less max HP, and the card shows it',()=>steps(
  ['Rimeborn chills, Cinderborn burns and is immune, Unmarred is stronger',()=>{
  fresh(); const e=foe({hp:1e6}); arena([e]); const r=mkMinion({traits:['rimeborn']}), c=mkMinion({traits:['cinderborn']});
  fix(0); ok(minionOnHit(r,e).includes('chills it')&&hasSt(e,'chilled'),'Rimeborn chills');
  ok(minionOnHit(c,e).includes('burns it')&&e.dots.burn.d===Math.round(c.atk*CINDER_K),'Cinderborn burns, sized like venom');
  fix(.9); const e2=foe({hp:1e6}); minionOnHit(r,e2); minionOnHit(c,e2); ok(!hasSt(e2,'chilled')&&!e2.dots,'only 1 time in 3');
  addDot(c,'burn',50,2); ok(!c.dots,'immune to burns'); addDot(c,'poison',50,2); ok(c.dots.poison,'but not to poison');
  const p=mkMinion({}), u=mkMinion({traits:['unmarred']}); ok(Math.abs(u.maxHp-p.maxHp*1.15)<=1&&Math.abs(u.atk-p.atk*1.15)<=1,'Unmarred +15% HP and attack: '+u.maxHp+'/'+p.maxHp+' '+u.atk+'/'+p.atk);
}],
  ['Stitched rises once per room at 25% HP, with 10% less max HP, and the card shows it',()=>{
  fresh(); const e=foe({hp:1e6}); arena([e]); const p=mkMinion({}), m=mkMinion({traits:['stitched'],cd:'mangled'});
  ok(Math.abs(m.maxHp-p.maxHp*.9)<=1,'-10% max HP');
  ok(renderAll('stitched ready').includes('Stitched &middot; ready'),'ready on the card');
  hurtAlly(m,1e6); eq(m.hp,Math.round(m.maxHp*STITCH_HP),'gets up again'); eq(m.sx,1);
  ok(renderAll('stitched spent').includes('Stitched &middot; spent'),'spent on the card');
  hurtAlly(m,1e6); eq(m.hp,0,'only once a room');
  roomStart([]); ok(!m.sx,'a new room'); m.hp=5; m.dots={bleed:{d:50,t:1}}; tickDots(); eq(m.hp,Math.round(m.maxHp*STITCH_HP),'a wound that downs it counts too');
  ok(traitTip(m,'stitched').endsWith(CORPSE_CONDS.mangled.story),'the tooltip tells how its body died'); ok(!traitTip(p,'thick').includes(':'),'others keep the plain text');
}]
));

test('Corpses: save repair keeps good condition keys and drops unknown ones; Turkish is present',()=>{
  fresh(); mkMinion({traits:['rimeborn','bogus'],cd:'preserved'}); mkMinion({traits:['stitched'],cd:'weird'});
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(String(g.army[0].traits),'rimeborn'); eq(g.army[0].cd,'preserved'); ok(!('cd' in g.army[1]),'an unknown condition is dropped'); eq(String(g.army[1].traits),'stitched');
  for(const k of Object.keys(CORPSE_CONDS)) ok(TR_DICT.has(CORPSE_CONDS[k].name)&&TR_DICT.has(CORPSE_CONDS[k].when.replace(/\.$/,''))&&TR_DICT.has(CORPSE_CONDS[k].story.replace(/\.$/,'')),'tr '+k);
  for(const t of DEATH_TRAITS) ok(TR_DICT.has(TRAITS[t].name)&&trText(TRAITS[t].desc)!==TRAITS[t].desc,'tr '+t);
  ok(trText('Rises Rimeborn')!=='Rises Rimeborn'&&trText('Preserved +15%').includes('+15%')&&trText('Preserved +15%')!=='Preserved +15%','tr chips');
  ok(trText('Mn3 is Stitched together and gets up again.').startsWith('Mn3 '),'tr log');
});
})();

// ===== from 70-evolution-marks
// Evolution marks: the choices at Elder and Eternal, old saves, fusion, each mark in a fight, Bulwark planned in the foe's intent,
// the Army tab and card chips, What next, the Codex and Turkish (src/game-skills-market.js MARK, src/game-runs.js act, src/ui-screens.js).
(function(){
const {test,ok,eq,fresh,foe,arena,mkMinion,seed,renderAll,cdx}=window.LOTD_T;

test('Marks: two per role; a choice is due at Elder and Eternal, worked out from the stage; pick one at Elder, then empower it or take the other at Eternal; out of battle only',()=>steps(
  ['two per role; a choice is due at Elder and Eternal, worked out from the stage',()=>{
  fresh(); for(const r of Object.keys(ROLES)) eq(roleMarks(r).length,2,r);
  eq(MARK.bulwark.v,.2); eq(MARK.spiked.v,.1); eq(MARK.marksman.v,.1); eq(MARK.volley.v,.2); eq(MARK.warden.v,.2); eq(MARK.butcher.v,.15); eq(BUTCHER_LOW,.4);
  const m=mkMinion({role:'vanguard'}); eq(markPend(m),0); m.stage=1; eq(markPend(m),0); m.stage=2; eq(markPend(m),1); m.stage=4; eq(markPend(m),2);
  m.thrall=true; eq(markPend(m),0,'a siege thrall chooses nothing'); delete m.thrall;
}],
  ['pick one at Elder, then empower it or take the other at Eternal; out of battle only',()=>{
  fresh(); const m=mkMinion({role:'reaper',stage:2}); S.mode='town';
  ok(!chooseMark(m.uid,'bulwark'),'another role\'s mark is refused'); ok(chooseMark(m.uid,'butcher')); eq(m.marks.join(),'butcher'); eq(markPend(m),0); ok(!chooseMark(m.uid,'harvester'),'no second pick before Eternal');
  m.stage=4; eq(markOpts(m).join(),'butcher,harvester'); ok(chooseMark(m.uid,'butcher')); eq(markLv(m,'butcher'),2); near2(markV(m,'butcher'),.3);
  const n=mkMinion({role:'reaper',stage:4}); ok(chooseMark(n.uid,'harvester')); ok(chooseMark(n.uid,'butcher')); eq(markLv(n,'harvester'),1); eq(markLv(n,'butcher'),1);
  const b=mkMinion({role:'striker',stage:2}); arena([foe()]); ok(!chooseMark(b.uid,'marksman'),'not mid-fight'); eq(markPend(b),1,'it waits');
  function near2(a,x){ ok(Math.abs(a-x)<1e-9,a+' vs '+x); }
}]
));

test('Marks: old Elders get a free choice on load; junk and extra marks are dropped; fusion keeps the survivor\'s marks; the absorbed one\'s are lost',()=>steps(
  ['old Elders get a free choice on load; junk and extra marks are dropped',()=>{
  fresh(); const m=mkMinion({role:'mender',stage:3}), y=mkMinion({role:'mender',stage:1}); S.mode='town';
  let g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.army[0].marks,undefined); eq(markPend(g.army[0]),1,'a free choice');
  const j=JSON.parse(JSON.stringify(S)); j.army[0].marks=['warden','bulwark','purifier']; j.army[1].marks=['warden']; g=normalizeSave(j);
  eq(g.army[0].marks.join(),'warden','off-role dropped, no more than the stage allows'); eq(g.army[1].marks,undefined,'a Greater has no mark yet'); void y; void m;
}],
  ['fusion keeps the survivor\'s marks; the absorbed one\'s are lost',()=>{
  fresh(10); S.mode='town'; S.gold=1e6; const a=mkMinion({role:'striker',lvl:8,stage:2,marks:['volley']}), b=mkMinion({role:'striker',lvl:5,stage:2,marks:['marksman']});
  const k=fuse(a.uid,b.uid); eq(k,a); eq(a.marks.join(),'volley');
}]
));

test('Marks: Bulwark is planned in the foe\'s intent, and the blow lands where the card said',()=>{
  fresh(); const a=foe({role:'striker',hp:1e6,atk:30}); arena([a]); const v=mkMinion({role:'vanguard',stage:4,marks:['bulwark','bulwark']}), s=mkMinion({role:'striker'}); v.maxHp=v.hp=1e6; seed(21);
  const n={p:0,v:0,s:0,bw:0}; for(let i=0;i<3000;i++){ delete a.it; rollIntent(a); const t=a.it.t; if(a.it.bw){ n.bw++; eq(t,fxKey(v),'a Bulwark intent names the Bulwark'); } n[t==='p'?'p':t===fxKey(v)?'v':'s']++; }
  const back=n.p+n.s, aimed=back+n.bw; ok(Math.abs(n.bw/aimed-.4)<.05,'about 40% of back-row blows taken: '+n.bw+'/'+aimed);
  v.marks=['spiked']; let none=0; for(let i=0;i<500;i++){ delete a.it; rollIntent(a); if(a.it.bw) none++; } eq(none,0,'no Bulwark, no redirect');
  v.marks=['bulwark','bulwark']; a.it={k:'atk',t:fxKey(v),bw:1}; const info=intentInfo(a); ok(/Bulwark/.test(info.tip)&&info.txt==='Attacks '+v.nick,info.txt+' / '+info.tip);
  const hp=v.hp; S.run.log=[]; act('strike'); ok(v.hp<hp,'the Bulwark took it'); ok(S.run.log.some(l=>l.m==='Bulwark: '+v.nick+' intercepts Test Foe\'s blow.'),'logged');
});
test('Marks: Spiked hurts attackers; Marksman crits more; Butcher hits low foes harder; Volley hits a second foe',()=>{
  const spike=marks=>{ fresh(); const a=foe({hp:1e6,atk:200}); arena([a]); const v=mkMinion({role:'vanguard',stage:2,marks}); v.maxHp=v.hp=1e7; S.run.taunt=3; seed(3); act('strike'); return 1e6-a.hp; };
  const sp=spike(['spiked']), no=spike(['bulwark']); ok(sp>no,'spikes: '+sp+' vs '+no);
  const crits=marks=>{ fresh(); const a=foe({hp:1e9,atk:0,stun:1e9}); arena([a]); const m=mkMinion({role:'striker',stage:2,marks}); m.atk=50;   /* frozen for good: it never hits back */ seed(8); const c0=T_('crits'); for(let i=0;i<300;i++) act('strike'); return T_('crits')-c0; };
  const cm=crits(['marksman']), cv=crits(['volley']); ok(cm>cv+20,'marksman crits '+cm+' vs '+cv);
  const low=marks=>{ fresh(); const a=foe({hp:1e6,maxHp:1e7,atk:0}); arena([a]); const m=mkMinion({role:'reaper',stage:2,marks}); m.atk=1000; S.player.atk=0; seed(6); act('strike'); return 1e6-a.hp; };
  const bu=low(['butcher']), hv=low(['harvester']); ok(bu>hv*1.08&&bu<hv*1.35,'butcher '+bu+' vs '+hv);
  fresh(); const f1=foe({name:'First',hp:1e6,atk:0}), f2=foe({name:'Second',hp:1e6,atk:0}); arena([f1,f2]); const s=mkMinion({role:'striker',stage:2,marks:['volley']}); s.atk=500; seed(2); act('strike');
  ok(f2.hp<1e6,'the second foe is hit'); ok(S.run.log.some(l=>l.m.startsWith('Volley: '+s.nick+' also hits Second for ')),'logged');
});
test('Marks: Harvester takes a Soul from its first kill each room (two when empowered) (and 1 more)',()=>steps(
  ['Harvester takes a Soul from its first kill each room (two when empowered)',()=>{
  fresh(); const a=foe({name:'Wall',hp:1e7,atk:0}), b=foe({name:'Chaff',hp:2,atk:0}); arena([a,b]); const m=mkMinion({role:'reaper',stage:2,marks:['harvester']}); m.atk=1000; seed(4);
  const s0=S.run.souls||0; act('strike'); eq(b.dead,true); eq((S.run.souls||0)-s0,1,'one Soul'); ok(S.run.log.some(l=>/^Harvester: /.test(l.m)));
  S.run.enemies.push(foe({name:'Chaff Two',hp:2,atk:0})); act('strike'); eq((S.run.souls||0)-s0,1,'only the first kill each room');
  m.marks=['harvester','harvester']; S.run.enemies.push(foe({name:'Chaff Three',hp:2,atk:0})); act('strike'); eq((S.run.souls||0)-s0,2,'empowered: a second kill counts');
}],
  ['Warden wards the healed ally (you or a minion, gone with the room); Purifier lifts a wound',()=>{
  fresh(); const a=foe({hp:1e6,atk:0}); arena([a]); const m=mkMinion({role:'mender',stage:2,marks:['warden']}); m.atk=100; S.player.hp=Math.round(pMax()*.3); S.player.shield=0; seed(5);
  act('strike'); ok(S.player.shield>0,'you hold a ward'); ok(S.run.log.some(l=>/^Warden: .+ wards you for \d+\.$/.test(l.m)));
  const v=mkMinion({role:'vanguard'}); v.mw=10; const hp=v.hp; hurtAlly(v,4); eq(v.hp,hp,'the ward soaks first'); eq(v.mw,6); hurtAlly(v,10); eq(v.hp,hp-4); clearAll(v); eq(v.mw,undefined,'gone with the room');
  fresh(); arena([foe({hp:1e6,atk:0})]); const p=mkMinion({role:'mender',stage:2,marks:['purifier']}); p.atk=50; S.player.hp=Math.round(pMax()*.3); S.player.dots={bleed:{d:1,t:3},burn:{d:1,t:3}}; seed(5);
  act('strike'); eq(Object.keys(S.player.dots||{}).length<=1,true,'one wound lifted'); ok(S.run.log.some(l=>l.m==='Purifier: '+p.nick+' cleanses you.'));
}]
));

test('Marks: card chips, the Army tab\'s Marks section, What next, the Codex, all in Turkish too',()=>{ VIEW.army='cards';
  fresh(); const m=mkMinion({role:'vanguard',stage:2}); S.mode='town'; ui.tab='army';
  let h=renderAll('army'); ok(/Ready to choose/.test(h)); ok(/id="h-mark"/.test(h)); ok(new RegExp('data-a="mark" data-k="'+m.uid+'\\|bulwark"').test(h)&&/>Spiked</.test(h));
  ok(goals().some(g=>g.t==='A minion is ready to choose its mark.'),'What next');
  ACTIONS.mark(m.uid+'|bulwark'); eq(m.marks.join(),'bulwark'); h=renderAll('army'); ok(!/id="h-mark"/.test(h)&&!/Ready to choose/.test(h)); ok(/class="trait mark" title="Takes 20% of the single blows/.test(h),'a chip with its tooltip');
  m.stage=4; h=renderAll('army'); ok(/>Empower Bulwark</.test(h)&&/>Take Spiked</.test(h)); ACTIONS.mark(m.uid+'|bulwark'); ok(/Bulwark \(empowered\)/.test(renderAll('army'))&&/Takes 40%/.test(renderAll('army')));
  const c=cdx('army'); ok(/>Marks</.test(c)); MARK_IDS.forEach(k=>ok(c.includes(MARK[k].name),k));
  try{ VIEW.lang='tr';
    const T=['Marks','Ready to choose','Choose its mark out of battle, in the Marks section of the Army page','A minion is ready to choose its mark.','Bulwark (empowered)','Empower Bulwark','Take Spiked',
      'Volley: Rex also hits Rat for 12.','Harvester: Rex harvests a Soul (2/5).','Warden: Rex wards you for 9.','Warden: Rex wards Bob for 9.','Purifier: Rex cleanses you.','Purifier: Rex cleanses Bob.',
      'Bulwark: Rex intercepts Rat\'s blow.','Bulwark: Rex steps in front of a blow meant for your back row.','At Elder a minion takes one of two marks; at Eternal it empowers that mark (its numbers doubled) or takes the other.'];
    for(const k of MARK_IDS){ const d=MARK[k]; T.push(d.name,d.desc(d.v),d.desc(2*d.v),d.desc(d.v)+'. Empowered: '+d.desc(2*d.v)+'.'); }
    T.forEach(t=>ok(trText(t)!==t,'untranslated: '+t+' -> '+trText(t)));
    const nodes=codexSection('army').split('<p class="group-h">Marks</p>')[1].replace(/<[^>]+>/g,'|').split('|').map(x=>x.replace(/&#39;/g,"'").trim()).filter(x=>/[A-Za-z]/.test(x)); ok(nodes.length>=9); nodes.forEach(x=>ok(trText(x)!==x,'untranslated: '+x));
  } finally { VIEW.lang='en'; }
});
})();

// ===== from 80-downed-minions
// Downed minions (src/game-runs.js roomWon, shatterOdds): a minion downed in a fight shatters when the room ends or binds back; the odds and the outcome are shown, never hidden.
(function(){
const {test,ok,eq,fix,foe,arena,mkMinion,renderAll}=window.LOTD_T;

test('Downed minions: the shatter chance is 25% less 1.5% per Will, never under 5%; Grave-bound, Bone Bank and sieges make it 0 (and 1 more)',()=>steps(
  ['the shatter chance is 25% less 1.5% per Will, never under 5%; Grave-bound, Bone Bank and sieges make it 0',()=>{
  arena([foe({hp:999})]); const m=mkMinion({}), g=mkMinion({traits:['gravebound']});
  S.player.stats.will=0; eq(shatterOdds(m),SHATTER_BASE); S.player.stats.will=4; eq(shatterOdds(m),Math.max(SHATTER_MIN,SHATTER_BASE-A('will')*SHATTER_WILL));
  S.player.stats.will=99; eq(shatterOdds(m),SHATTER_MIN,'the floor'); eq(shatterOdds(g),0,'Grave-bound');
  S.run.siege=true; eq(shatterOdds(m),0,'home ground'); S.run.siege=false;
}],
  ['after a won room (the boss room too) the bound-back and the shattered lead the log, with their odds',()=>{
  S.player.stats.will=0; arena([foe({hp:0,dead:true})]); S.run.room=S.run.rooms-1;   /* the gate's last room: the clear runs the same roll */
  const a=mkMinion({nick:'Grim'}), b=mkMinion({nick:'Rattle'}), c=mkMinion({nick:'Hale'}); a.hp=0; b.hp=0;
  fix(.99); roomWon(); ok(S.run.cleared,'the gate is cleared');
  ok(S.army.includes(a)&&S.army.includes(b),'a 99 roll binds them back'); eq(a.hp,Math.ceil(a.maxHp*BIND_HP)); ok(c.hp>0);
  eq(S.run.events[0].m,'Downed but bound back together at 40% HP: Grim, Rattle. The chance to shatter was '+SHATTER_BASE+'%.'); eq(S.run.events[0].c,'down');
  eq(S.run.events.filter(e=>/bound back/.test(e.m)).length,1,'one line for all of them');
  arena([foe({hp:0,dead:true})]); const d=mkMinion({nick:'Brine'}); d.hp=0; fix(0); roomWon();
  const e=S.run.events[0]; ok(!S.army.includes(d)); ok(e.m.startsWith('Brine, ')&&e.m.endsWith(', shattered and is gone ('+SHATTER_BASE+'% chance).'),e.m); eq(e.c,'bad');
  arena([foe({hp:0,dead:true})]); const g=mkMinion({nick:'Bound',traits:['gravebound']}); g.hp=0; fix(0); roomWon();
  eq(S.run.events[0].m,'Downed but bound back together at 40% HP: Bound. None of them could shatter.');
}]
));

test('Downed minions: the battle shows a downed minion\'s odds; the screen after the fight shows the line; Turkish covers both',()=>{
  S.player.stats.will=0; arena([foe({hp:999})]); const m=mkMinion({nick:'Grim'}); m.hp=0; S.mode='battle'; renderAll();
  ok(app.innerHTML.includes('Down: '+SHATTER_BASE+'% to shatter after the room'),'battle');
  eq(trText('Down: 25% to shatter after the room'),'Yerde: oda bitince %25 parçalanma şansı'); eq(trText('Down: cannot shatter'),'Yerde: parçalanamaz');
  S.run.enemies.forEach(f=>{ f.hp=0; f.dead=true; }); fix(.99); roomWon(); renderAll();
  ok(app.innerHTML.includes('note down'),'raise screen'); ok(app.innerHTML.includes('Downed but bound back together'));
  ok(!/Downed but/.test(trText('Downed but bound back together at 40% HP: Grim, Rattle. The chance to shatter was 25%.')),'Turkish pattern');
  ok(!/None of them/.test(trText('Downed but bound back together at 40% HP: Grim. None of them could shatter.')));
  ok(!/shattered and is gone/.test(trText('Brine, the Tunnel Rat, shattered and is gone (25% chance).')));
});
})();

// ===== from 59-reserve
// The Reserve (src/game-phases-town.js): a bench beside the army, raiders who keep their places overnight, and minions waiting at the gate.
(function(){
const {test,ok,eq,fix,setLvl,foe,arena,mkMinion,corpse,raiseScene,give,renderAll,cdx,invariants}=window.LOTD_T;
const bench=o=>{ const m=mkMinion(o); S.army=S.army.filter(x=>x!==m); S.reserve.push(m); return m; };   // straight onto the bench, like a loaded save
const cmdr=o=>mkMinion(Object.assign({elite:true,traits:['commander'],lvl:12,rankI:2},o));
const fill=()=>{ while(S.army.length<slots()) mkMinion({lvl:2}); };

test('Reserve: 6 places, +2 per Crypt level, and nothing before the Town tab opens; moves and swaps are free and instant in town, refused in a run, and both limits hold',()=>steps(
  ['6 places, +2 per Crypt level, and nothing before the Town tab opens',()=>{ VIEW.army='cards';   /* the full minion cards */
  eq([RESERVE_BASE,RESERVE_CRYPT].join(),'6,2'); eq(reserveMax(),6); S.build={crypt:1}; eq(reserveMax(),8); S.build={crypt:BUILD_MAX}; eq(reserveMax(),6+2*BUILD_MAX); S.build={};
  ok(!townOpen()&&!reserveOpen(),'level 1, nothing cleared'); const a=mkMinion({}); S.mode='town'; ok(!toReserve(a.uid),'locked'); eq(S.reserve.length,0);
  ui.tab='army'; let h=renderAll('locked'); ok(!/Reserve \d/.test(h)&&!/data-a="tores"/.test(h),'no Reserve on screen yet');
  setLvl(4); ok(!reserveOpen(),'level alone opens nothing'); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); ok(reserveOpen()); h=renderAll('open'); ok(/Reserve 0\/6/.test(h),'Reserve 0/6 under the army'); ok(h.includes('data-a="tores" data-k="'+a.uid+'"'),'To reserve on the army minion');
}],
  ['moves and swaps are free and instant in town, refused in a run, and both limits hold',()=>{
  setLvl(4); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); S.mode='town'; const a=mkMinion({lvl:3}), b=mkMinion({lvl:4}); const g=S.gold;
  ok(toReserve(a.uid)); eq(S.army.length,1); eq(S.reserve[0],a); eq(S.gold,g,'free');
  ok(toArmy(a.uid)); eq(S.reserve.length,0); ok(S.army.includes(a)); ok(toReserve(b.uid));
  ok(swapReserve(a.uid,b.uid),'one press'); ok(S.army.includes(b)&&S.reserve.includes(a)); ok(!swapReserve(a.uid,b.uid),'a is no longer in the army');
  fill(); ok(!toArmy(a.uid),'army full: the reserve one stays'); eq(S.reserve.length,1);
  while(S.reserve.length<reserveMax()) bench({}); const x=S.army[0]; ok(!toReserve(x.uid),'Reserve full'); ok(S.army.includes(x));
  ok(swapReserve(x.uid,a.uid),'a swap needs no free place on either side'); invariants('reserve full');
  arena([foe()],0); ok(!toReserve(S.army[0].uid)&&!toArmy(S.reserve[0].uid)&&!swapReserve(S.army[0].uid,S.reserve[0].uid),'never during a run');
}]
));

test('Reserve: benched minions take no part in a fight, take no damage, earn no XP and keep their gear',()=>{
  setLvl(6); S.mode='town'; const a=mkMinion({lvl:3}), r=bench({lvl:3,name:'Warren Bandit',kind:'Warren Bandit',armed:true,eq:{weapon:null,armor:null,relic:null}});
  const it=give('1-wa'); giveGear(r.uid,it.u); eq(r.eq.weapon,it,'gear goes onto a benched minion'); ok(!S.inv.includes(it)); ok(ownsItem('1-wa'),'counts as in use');
  const atk=r.atk; arena([foe({hp:0,dead:true})],0); ok(!allies().includes(r),'not on the field'); ok(allies().includes(a));
  a.hp=0; const xp=r.xp, lvl=r.lvl; fix(0); roomWon(); eq(r.xp,xp); eq(r.lvl,lvl); eq(r.hp,r.maxHp,'no damage, no shatter'); ok(S.reserve.includes(r),'never shattered'); eq(r.atk,atk);
  S.mode='town'; S.run=null; takeGear(r.uid,'weapon'); ok(S.inv.includes(it),'gear comes off again');
});

test('Reserve: a full army may raise straight to the Reserve, with the real odds and mana cost',()=>{
  setLvl(4); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); fill(); const c=raiseScene([corpse({}),corpse({})],4); c.lastXp=0; S.player.mana=100; const cost=raiseCost(c.corpses[0]);
  let h=renderAll('raise full'); ok(/data-a="raiseres"/.test(h),'the option'); ok(h.includes('Raise to the Reserve &middot; '+raiseChance(c.corpses[0])+'% &middot; '+cost+' mana'),'odds and cost'); ok(/Army full &middot; Reserve: 6 free/.test(h));
  tryRaise(c.corpses[0].id); eq(c.corpses[0].tried,false,'a plain raise is still refused');
  fix(0); const n=S.army.length, m0=S.player.mana; tryRaise(c.corpses[0].id,false,true); eq(S.army.length,n); eq(S.reserve.length,1); eq(S.player.mana,m0-cost); eq(S.reserve[0].hp,S.reserve[0].maxHp);
  ok(/Raised to the Reserve as/.test(renderAll('raised')));
  while(S.reserve.length<reserveMax()) bench({}); h=renderAll('both full'); ok(!/data-a="raiseres"/.test(h),'both full: as before'); ok(/Release your weakest/.test(h));
  S.mode='raise'; S.army.pop(); const before=S.reserve.length; fix(0); tryRaise(c.corpses[1].id,false,true); eq(S.reserve.length,before,'room in the army: it goes to the army'); ok(c.corpses[1].result==='raised');
});

test('Reserve: Raise the best, release your weakest, shatter and the army Order never touch it; fusion, the Bone Altar and renaming work on benched minions',()=>steps(
  ['Raise the best, release your weakest, shatter and the army Order never touch it',()=>{
  setLvl(4); S.mode='town'; const r=bench({lvl:1}); fill(); const c=raiseScene([corpse({}),corpse({})],4); S.player.mana=100;
  raiseBest(); eq(S.reserve.length,1,'Raise the best stops at a full army'); ok(weakest()!==r&&S.army.includes(weakest()),'the weakest is from the army');
  S.mode='town'; S.run=null; const before=S.reserve.slice(); sortArmy('level'); eq(S.reserve.join(),before.join()); release(weakest().uid); ok(S.reserve.includes(r));
  bench({lvl:5}); ok(sortReserve('level')); eq(S.reserve[0].lvl,5,'the Reserve has its own Order');
  release(r.uid); ok(!S.reserve.includes(r),'release works on a benched minion when you pick it');
}],
  ['fusion, the Bone Altar and renaming work on benched minions',()=>{
  setLvl(10); S.mode='town'; S.gold=1e6; const a=mkMinion({lvl:5,role:'striker'}), r=bench({lvl:6,role:'striker'});
  ok(renameMinion(r.uid,'Benchwarmer')); eq(r.nick,'Benchwarmer'); const l=r.lvl; ok(empower(r.uid)); eq(r.lvl,l+1);
  ui.tab='fuse'; ok(renderAll('pit').includes('data-a="fusepick" data-k="'+r.uid+'"'),'the Flesh Pit lists the Reserve');
  const k=fuse(a.uid,r.uid); eq(k,r,'the higher level one is kept'); ok(S.reserve.includes(r)&&!S.army.includes(a),'the keeper stays where it was'); invariants('fused on the bench');
}]
));

test('Reserve: raiders keep their places overnight; with no place left (an old save) they come home to the Reserve or the gate',()=>{
  setLvl(20); S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; S.mode='town'; const c=cmdr(), a=mkMinion({lvl:12}), b=mkMinion({lvl:12}), r=bench({lvl:12});
  ok(sendRaid(c.uid,1,[a.uid,b.uid,r.uid].slice(0,squadMax(c)-1))); marchRaids(); const away=raidN(); eq(armyUsed(),3,'army places kept'); while(armyRoom()) mkMinion({lvl:2}); eq(S.army.length,slots()-3,'the home army cannot take them');
  if(away>3){ eq(S.reserve.length,0); while(reserveRoom()) bench({}); eq(S.reserve.length,reserveMax()-1,'the Reserve place is kept too'); }
  fix(0); endDay(); ok(S.army.includes(c)&&S.army.includes(a)&&S.army.includes(b),'back in the army'); if(away>3) ok(S.reserve.includes(r),'back on the bench');
  eq((S.waiting||[]).length,0,'nobody waits at the gate'); S.reserve=[]; S.army=S.army.slice(0,slots());
  const sq=[mkMinion({lvl:3}),mkMinion({lvl:3}),mkMinion({lvl:3})]; S.army=S.army.filter(m=>!sq.includes(m)); fill(); S.raids=[{di:1,day:S.day,units:sq}];   /* no res: an old save's raiders held no places */
  fix(0); endDay(); eq(S.reserve.length,3,'army full: home to the Reserve'); ok(S.notices.some(n=>/3 went to the Reserve: your army is full/.test(n.m)));
  S.reserve=[]; S.raids=[{di:1,day:S.day,units:sq}];
  while(S.reserve.length<reserveMax()) bench({}); fix(0); endDay(); eq((S.waiting||[]).length,3,'both full: they wait at the gate'); ok(S.notices.some(n=>/3 wait at the gate/.test(n.m)));
  ui.tab='army'; let h=renderAll('gate'); ok(/Waiting/.test(h)&&/data-a="gatearmy"/.test(h)&&/data-a="gateres"/.test(h),'release or move choices');
  ok(!fromGate(sq[0].uid,'army'),'no room yet'); release(S.army[0].uid); ok(fromGate(sq[0].uid,'army')); ok(S.army.includes(sq[0]));
  ui.confirm=null; ACTIONS.release(String(sq[1].uid)); ok(S.waiting.includes(sq[1]),'two presses'); ACTIONS.release(String(sq[1].uid)); ok(!S.waiting.includes(sq[1]),'let go');
  S.reserve.pop(); fix(.5); endDay(); eq(S.waiting.length,0,'dawn places whoever still waits'); ok(S.reserve.includes(sq[2])); invariants('gate');
});

test('Reserve: a squad can be formed from the Reserve, and the War table says it will not leave you short',()=>{
  setLvl(20); S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; S.mode='town'; const c=bench({elite:true,traits:['commander'],lvl:12,rankI:2}), f=bench({lvl:12}), a=mkMinion({lvl:12});
  ok(raidPool().includes(c)); ui.tab='gates'; ui.gsub='war'; const h=renderAll('war');
  ok(/fights the rest of today's runs with you and marches when the day ends/.test(h),'the card says so'); ok(/&middot; Reserve/.test(h),'Reserve minions are marked');
  ok(sendRaid(c.uid,1,[f.uid])); eq(S.reserve.length,2,'an order leaves the bench as it is'); marchRaids(); eq(S.reserve.length,0); eq(S.army.length,1); fix(0); endDay(); eq(S.army.length+S.reserve.length,3,'home at dawn');
});

test('Reserve: saves keep it; old saves load with an empty one; an over-limit Reserve is kept but takes no one new',()=>{
  setLvl(6); S.mode='town'; const r=bench({lvl:4,traits:['thick']}); S.waiting=[mkMinion({lvl:2})]; S.army.pop();
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.reserve.length,1); eq(g.reserve[0].nick,r.nick); eq(g.reserve[0].traits.join(),'thick'); eq(g.waiting.length,1); ok(g.reserve[0].uid<=g.uid);
  applyLoaded(g); eq(S.reserve[0].hp,S.reserve[0].maxHp); invariants('loaded');
  const old=JSON.parse(JSON.stringify(S)); delete old.reserve; delete old.waiting; const o=normalizeSave(old); eq(JSON.stringify(o.reserve),'[]'); eq(JSON.stringify(o.waiting),'[]');
  const bad=JSON.parse(JSON.stringify(S)); bad.reserve=['x',null,{nope:1},S.reserve[0]]; eq(normalizeSave(bad).reserve.length,1,'only valid minions');
  const big=JSON.parse(JSON.stringify(S)); big.reserve=[]; for(let i=0;i<9;i++) big.reserve.push(Object.assign(JSON.parse(JSON.stringify(S.reserve[0])),{uid:5000+i}));
  const n=normalizeSave(big); eq(n.reserve.length,9,'never trimmed'); applyLoaded(n); ok(!reserveRoom()); const z=mkMinion({}); ok(!toReserve(z.uid),'no one new while over the limit');
  S.ti=S.ti||{}; S.ti.clr={5:1}; S.mode='town'; ok(startNGP()); eq(S.reserve.length,0,'New Game+ starts over, like the army');
});

test('Reserve: the screens, the Codex, How to play, the tip and Turkish',()=>{ VIEW.army='cards';   /* the full minion cards */
  setLvl(4); S.mode='town'; const a=mkMinion({lvl:3}), r=bench({lvl:2}); ui.tab='army';
  let h=renderAll('cards'); ok(/class="reserve"/.test(h)&&/Reserve 1\/6/.test(h)); ok(h.includes('data-a="toarmy" data-k="'+r.uid+'"')&&h.includes('data-a="swapo" data-k="'+r.uid+'"')&&/aria-label="To army: /.test(h));
  ACTIONS.swapo(String(r.uid)); h=renderAll('swap'); ok(/class="swap-pick"/.test(h)&&h.includes('data-a="swap" data-k="'+a.uid+'|'+r.uid+'"'));
  ACTIONS.swap(a.uid+'|'+r.uid); ok(S.army.includes(r)&&S.reserve.includes(a)&&ui.swap==null);
  bench({lvl:5}); VIEW.army='compact'; h=renderAll('compact'); ok((h.match(/class="mrow"/g)||[]).length>=2,'rows in the Reserve too'); ok(/data-a="rsort"/.test(h),'its own Order links'); VIEW.army='cards';
  ok(/Reserve/.test(cdx('raising'))&&new RegExp(RESERVE_BASE+' places, \\+'+RESERVE_CRYPT+' per Crypt level').test(cdx('raising')),'Codex Raising'); ok(!/still fill their slots/.test(cdx('raids'))&&/keep their places in the army or the Reserve/.test(cdx('raids')),'Codex Raids');
  ui.tab='help'; ok(/the Reserve \(a row of 6 places/.test(renderAll('help')),'How to play');
  ok(TIPS.some(t=>t.id==='reserve')); S.tips={}; TIPS.forEach(t=>{ if(t.id!=='reserve') S.tips[t.id]=1; }); ui.tab='gates'; eq(currentTip()&&currentTip().id,'reserve');
  eq(trText('Reserve 2/6'),'Yedek 2/6'); eq(trText('To army'),'Orduya'); eq(trText('To reserve'),'Yedeğe'); eq(trText('Swap…'),'Değiştir…');
  eq(trText('Raise to the Reserve · 40% · 9 mana'),'Yedeğe dirilt · %40 · 9 mana'); eq(trText('Raised to the Reserve as Grim (Vicious)'),'Yedeğe diriltildi: Grim (Vicious)');
  eq(trText('The Reserve'),'Yedek'); ok(trText(TIPS.find(t=>t.id==='reserve').m)!==TIPS.find(t=>t.id==='reserve').m,'tip text');
  eq(trText('3 went to the Reserve: your army is full.'),'3 tanesi Yedeğe gitti: ordun dolu.'); eq(trText('Waiting'),'Bekliyor');
  for(const s of ['The Reserve is full','Your army is full','Order the Reserve','Swap with an army minion','Now: +1 army slot, +2 Reserve places','Your army is full: the minion goes to the Reserve',
    'A raid is an order for tonight: the squad fights the rest of today\'s runs with you and marches when the day ends. Odds are taken then, from whoever is left. Cancel any time before nightfall. Reserve minions can march too. Away overnight, each keeps its place in the army or the Reserve','Back from a raid, with no room in your army or the Reserve. Make room, or let one go',
    'A bench for minions you keep but do not take along. They do not fight, take damage or earn XP, and keep their gear. Moving one in or out is free, in town']) ok(trText(s)!==s,'Turkish: '+s);
});
test('Reserve: an army of 12 from before the cap of 10 loads unchanged and raises no one new until it is under the cap',()=>{
  setLvl(60); S.player.stats.will=100; S.mode='town'; S.build.crypt=0; S.army=[]; for(let i=0;i<12;i++) mkMinion({}); eq(S.army.length,12);
  eq(slots(),10); applyLoaded(normalizeSave(JSON.parse(JSON.stringify(S)))); eq(S.army.length,12,'loading never changes the game'); ok(armyUsed()>=slots(),'counts as full, so raises go to the Reserve or wait');
});
})();

// ===== from 45-item-locks-and-army-care
// Item Locks And Army Care tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Locks: a locked piece is never sold, salvaged, discarded or swept up as junk, and the lock survives a save (and 1 more)',()=>steps(
  ['a locked piece is never sold, salvaged, discarded or swept up as junk, and the lock survives a save',()=>{
  const a=give('0-wa'), b=give('1-ta'); ok(lockItem(a.u)); ok(a.lk);
  eq(sellItem(a.u),0); eq(salvage(a.u),0); discard(a.u); ok(S.inv.includes(a),'still there');
  const r=sellJunk(); eq(r.n,1,'only the unlocked junk'); ok(S.inv.includes(a)&&!S.inv.includes(b));
  const n=normalizeSave(JSON.parse(JSON.stringify(S))); ok(n.inv.find(x=>x.u===a.u).lk);
  ok(lockItem(a.u)); eq(a.lk,undefined,'unlocking removes the mark'); ok(sellItem(a.u)>0);
  const c=give('0-wa'); c.lk='yes'; eq(normalizeSave(JSON.parse(JSON.stringify(S))).inv.find(x=>x.u===c.u).lk,undefined,'only a real lock loads');
}],
  ['the Gear tab offers Lock, hides Salvage and Discard on locked pieces, and the market marks them',()=>{
  const a=give('2-wa'); ui.tab='gear'; let h=renderAll('gear'); ok(new RegExp('data-a="lock" data-k="'+a.u+'"').test(h));
  ACTIONS.lock(String(a.u)); h=renderAll('locked'); ok(/Locked<\/button>/.test(h)&&!new RegExp('data-a="salvage" data-k="'+a.u+'"').test(h)&&!new RegExp('data-a="discard" data-k="'+a.u+'"').test(h));
  ui.tab='market'; ui.mk='sell'; ok(/u-tag">Locked</.test(renderAll('market')));
}]
));

test('Army: rename a minion (only letters, digits, spaces, apostrophes and dashes), and saves clean names too; re-order by strength, role or level, and open a minion\'s details',()=>steps(
  ['rename a minion (only letters, digits, spaces, apostrophes and dashes), and saves clean names too',()=>{
  const m=mkMinion({}); ok(renameMinion(m.uid,'  Old   Bones ')); eq(m.nick,'Old Bones');
  ok(renameMinion(m.uid,'<img src=x onerror=alert(1)>Rex')); ok(!/[<>="]/.test(m.nick),m.nick);
  ok(!renameMinion(m.uid,'<<>>'),'nothing left'); ok(renameMinion(m.uid,'A'.repeat(40))); eq(m.nick.length,NICK_MAX);
  arena([foe()]); ok(!renameMinion(m.uid,'Nope'),'not in battle'); flee();
  const g=JSON.parse(JSON.stringify(S)); g.army[0].nick='<b>x</b>'; eq(normalizeSave(g).army[0].nick,'bxb');
  ui.tab='army'; ACTIONS.renameo(String(m.uid)); ok(/id="rn"/.test(renderAll('rename'))); ui.rn="Grim O'Hare-Ash"; ACTIONS.rename(String(m.uid)); eq(m.nick,"Grim O'Hare-Ash"); eq(ui.rename,null);
}],
  ['re-order by strength, role or level, and open a minion\'s details',()=>{
  setLvl(30); const a=mkMinion({role:'mender',lvl:5}), b=mkMinion({role:'vanguard',lvl:20}), c=mkMinion({role:'striker',lvl:12,traits:['venom']});
  ok(sortArmy('level')); eq(S.army.map(m=>m.lvl).join(),'20,12,5'); ok(sortArmy('role')); eq(S.army.map(m=>m.role).join(),'vanguard,striker,mender');
  ok(sortArmy('power')); ok(mPower(S.army[0])>=mPower(S.army[1])); ok(!sortArmy('x'));
  ui.tab='army'; let h=renderAll('army'); ok(/data-a="asort" data-k="role"/.test(h)); ACTIONS.mdet(String(c.uid)); h=renderAll('details'); ok(/class="m-det"/.test(h)&&h.includes(TRAITS.venom.desc)&&/Raised at/.test(h));
}]
));

test('Army: its own tab is a command view: power, roles, filters, army beside the Reserve, quick equip, evolution and tonight\'s raids',()=>{ VIEW.army='cards';   /* the full minion cards */
  setLvl(30); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.mode='town'; const a=mkMinion({role:'mender',lvl:5}), b=mkMinion({role:'vanguard',lvl:20,armed:true,eq:{weapon:null,armor:null,relic:null}}), c=mkMinion({role:'striker',lvl:12});
  let h=renderAll('gates'); ok(!/id="h-army"/.test(h),'no army under the gate list'); ok(/data-k="h-army" aria-keyshortcuts="2"[^>]*>The Army &middot; 3/.test(h),'R40: the Army home, key 2');
  ui.tab='gear'; ok(!/id="h-army"/.test(renderAll('gear')),'none on Gear'); ui.tab='town'; ok(!/id="h-army"/.test(renderAll('town')),'none on Town');
  ui.tab='army'; h=renderAll('army'); ok(/class="army-cols"/.test(h)&&/class="reserve"/.test(h),'army and Reserve side by side');
  ok(h.includes('<b class="num">'+Math.round(S.army.reduce((s,m)=>s+mPower(m),0)).toLocaleString()+'</b>'),'power, from mPower');
  ok(h.includes('<b class="num">'+(b.atk+c.atk).toLocaleString()+'</b>'),'damage per turn leaves the Mender out');
  const shown=x=>x.includes('data-a="release" data-k="'+b.uid+'"')+''+x.includes('data-a="release" data-k="'+a.uid+'"')+x.includes('data-a="release" data-k="'+c.uid+'"');
  ACTIONS.afr('vanguard'); eq(shown(renderAll('role')),'truefalsefalse','role filter'); ACTIONS.afr('vanguard'); eq(shown(renderAll('all')),'truetruetrue','pressed again: all');
  ACTIONS.agb(); eq(shown(renderAll('bearers')),'truefalsefalse','gear-bearers only'); ACTIONS.agb();
  ACTIONS.asv('level'); h=renderAll('by level'); ok(h.indexOf('data-a="release" data-k="'+b.uid+'"')<h.indexOf('data-a="release" data-k="'+c.uid+'"')&&h.indexOf('data-a="release" data-k="'+c.uid+'"')<h.indexOf('data-a="release" data-k="'+a.uid+'"'),'shown by level');
  eq(S.army.map(m=>m.uid).join(),[a.uid,b.uid,c.uid].join(),'the view order leaves the army order alone'); ACTIONS.asv('nonsense'); eq(ui.asv,'');
  const it=give('0-wa'), atk=b.atk; ACTIONS.aqt(String(b.uid)); h=renderAll('quick equip'); const d=gearDelta(b,it);
  ok(d.atk>0&&b.atk===atk&&!b.eq.weapon,'a dry run: nothing changes'); ok(h.includes('data-a="give" data-k="'+b.uid+'|'+it.u+'"')&&h.includes('aria-label="ATK"><svg viewBox="0 0 10 10" aria-hidden="true"><use href="#sgp-atk"/></svg></span>+'+d.atk),'what it would add, and Give');
  ACTIONS.give(b.uid+'|'+it.u); eq(b.atk,atk+d.atk,'the preview matched'); ACTIONS.aqt('p'); ok(/data-a="equip"/.test(renderAll('you'))||!S.inv.length);
  ok(/id="h-evo"/.test(h)&&h.includes('Greater at Lv 10'),'evolution progress');
  S.raidOrders=[{di:0,day:S.day,cu:b.uid,uids:[c.uid]}]; h=renderAll('raid'); ok(/Raid squads &middot; 1 tonight/.test(h)&&/leads 2 to the Rat Warren tonight/.test(h),'tonight\'s squad');
  ACTIONS.war(); eq(ui.tab+'|'+ui.gsub,'war|war','R40: the Valley\'s War table page'); h=renderAll('war'); ok(/id="h-army"/.test(h)&&/data-a="tab" data-k="army"/.test(h)&&!/data-a="release"/.test(h),'a compact read-only army beside the War table');
  eq(trText('Damage per turn'),'Tur başına hasar'); eq(trText('Greater at Lv 10'),'Büyük: Sv 10'); eq(trText('Quick equip'),'Hızlı kuşan'); eq(trText('Raid squads'),'Akın bölükleri');
});
})();

// ===== from 98-army
// Army roles 2.0, R12 (src/game-army.js): charms, gear-bearer powers, kill counts and name lines.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,arena,mkMinion,give,renderAll,cdx}=window.LOTD_T;
const know=n=>{ S.kills[n]=masteryRungs(n).find(x=>x.t.id==='known').at; };
test('Charms: made from six trophies of a Known kind and gold, in town; one a minion, moved freely, home when it leaves',()=>{
  fresh(30); S.mode='town'; const n='Tunnel Rat'; S.trophies={}; S.trophies[n]=CHARM_TROPHIES; S.gold=1000; S.charms=[];
  ok(craftWhy(n).includes('Know'),'Known first'); ok(!craftCharm(n)); know(n); eq(craftWhy(n),''); const c=craftCharm(n); ok(c); eq(c.k,KIT_OF[n]); eq(S.gold,1000-charmCost(n)); ok(!S.trophies[n],'trophies spent'); eq(S.charms.length,1);
  ok(craftWhy(n).includes('trophies'),'needs trophies again'); eq(charmCost('Throne Guard'),CHARM_GOLD*6,'priced by the gate tier');
  const m=mkMinion({lvl:20}), o=mkMinion({lvl:20}); ok(giveCharm(m.uid,0)); eq(m.charm.k,'pack'); eq(S.charms.length,0); eq(echoOf(m),'pack'); eq(echoV(m,'pack'),CHARM_K);
  S.trophies['Skeleton Guard']=6; know('Skeleton Guard'); craftCharm('Skeleton Guard'); ok(giveCharm(m.uid,0)); eq(m.charm.k,'shield'); eq(S.charms[0].k,'pack','the old charm goes back');
  ok(takeCharm(m.uid)); ok(!m.charm); eq(S.charms.length,2); giveCharm(o.uid,0); S.mode='battle'; ok(!giveCharm(m.uid,0),'town only'); S.mode='town';
  release(o.uid); eq(S.charms.length,2,'a released minion leaves its charm');
  S.kills[n]=5000; eq(charmV({k:'pack',src:n}),CHARM_K*(1+CHARM_LEDGER),'a Ledgered kind: x1.5');
});
test('Charms: fusion keeps the stronger; every kit now has an echo, Undone or charmed',()=>{
  fresh(30); S.mode='town'; const a=mkMinion({lvl:20}), b=mkMinion({lvl:20}); a.charm={k:'pack',src:'Tunnel Rat'}; b.charm={k:'banner',src:'Pyre Witch'}; S.kills['Pyre Witch']=5000; S.charms=[];
  charmFuse(a,b); eq(a.charm.k,'banner'); eq(b.charm.k,'pack'); returnGear(b); eq(S.charms.length,1);
  KIT_IDS.forEach(k=>{ ok(ECHO[k]!=null,'echo for '+k); ok(echoTxt(k),'text for '+k); });
  S.army=[]; arena([foe({hp:1e6})]); const m=mkMinion({lvl:20}); m.charm={k:'ambush',src:'Shiv Cutpurse'}; near(echoDmg(m,null),1+ECHO.ambush*CHARM_K,1e-9); near(echoDmg(m,null),1,1e-9,'first blow only');
  m.charm={k:'hexer',src:'Tide Acolyte'}; const t=foe({hp:1e6}); arena([t]); echoHit(m,t); echoHit(m,t); echoHit(m,t); ok(!hasSt(t,'hexed')); echoHit(m,t); ok(hasSt(t,'hexed'),'every fourth blow on a charm (every third on an Undone body)');
  m.charm={k:'burrow',src:'Coffin Crawler'}; S.run.turn=1; eq(echoDr(m,1000),Math.round(1000*(1-.5*CHARM_K))); S.run.turn=2; eq(echoDr(m,1000),1000);
  m.charm={k:'skirm',src:'Ember Herald'}; m.hp=m.maxHp; eq(echoDr(m,1000),1000); m.hp=1; eq(echoDr(m,1000),Math.round(1000*(1-.3*CHARM_K)));
  m.charm={k:'purify',src:'Marrow Mite'}; m.hp=m.maxHp; m.st={hexed:2}; echoTurn(); ok(!hasSt(m,'hexed'),'sheds a condition');
  const e=foe({hp:1e6}); arena([e,foe({hp:1e6})]); const bm=mkMinion({lvl:20}); bm.charm={k:'bomb',src:'Ash Husk'}; hurtAlly(bm,1e9); ok(e.hp<1e6,'the bomber echo bursts');
  const s=foe({hp:1e6}); s.shield=1000; const sp=mkMinion({lvl:20}); sp.charm={k:'sapper',src:'Cinder Weaver'}; echoHit(sp,s); eq(s.shield,Math.round(1000*(1-.5*CHARM_K)));
});
test('Gear-bearer powers: a unique on a gear-bearer gives its own power',()=>{
  fresh(30); S.mode='town'; const m=mkMinion({lvl:20,armed:true,eq:{weapon:null,armor:null,relic:null}}); const a0=m.atk;
  const it=give('w10'); giveGear(m.uid,it.u); ok(mfHas(m,'ruin')); near(mfDmg(m,foe({hp:100})),1.1,1e-9);
  const r=give('u6'); giveGear(m.uid,r.u); ok(mfHas(m,'ledgerchain')&&!mfHas(m,'ruin'),'a relic swap'); near(mfStat(m),MF_STAT,1e-9); ok(m.atk>a0,'stat flags lift it');
  const w=give('w4'); giveGear(m.uid,w.u); eq(mfDr(m,1000),900,'Swarmguard');
  const b=give('u0'); giveGear(m.uid,b.u); eq(shatterOdds(m),0,'Bone Bank: it never shatters');
  const t=foe({hp:1e6}), o=foe({hp:1e6}); arena([t,o]); const cl=give('w7'); S.mode='town'; giveGear(m.uid,cl.u); arena([t,o]); const x=mfHit(m,t,1000,'phys'); ok(o.hp<1e6&&x.includes('cuts'),'Wide Arc');
  const dl=give('w12'); S.mode='town'; giveGear(m.uid,dl.u); arena([foe({hp:1e6})]); m.hp=10; hurtAlly(m,1e6); ok(m.hp>0,'Deathless'); hurtAlly(m,1e6); ok(m.hp>0,'twice'); hurtAlly(m,1e6); ok(!(m.hp>0),'not a third time');
  Object.keys(MINION_FLAG).forEach(f=>ok(FLAGS[f],'a real flag: '+f));
});
test('Kills and names: minions count kills; at 100 a name line lifts the whole role, for good',()=>{
  fresh(30); const m=mkMinion({lvl:20}), o=mkMinion({lvl:20}); const a0=extraMul(o,'atk'); const e=foe({hp:1}); arena([e]); HITTER=m; e.hp=0; checkDeaths(); HITTER=null; eq(m.kills,1);
  m.kills=NAME_AT-1; const e2=foe({hp:1}); arena([e2]); HITTER=m; e2.hp=0; checkDeaths(); HITTER=null; eq(S.nameLines.length,1); eq(S.nameLines[0].name,m.nick); ok(m.nl); ok(extraMul(o,'atk')>a0,'every striker is stronger'); near(nameK('striker'),NAME_K,1e-9); eq(nameK('vanguard'),0);
  const me=memorialize(m,{}); eq(me.kl,NAME_AT); S.army=S.army.filter(x=>x!==m); syncArmy(); ok(extraMul(o,'atk')>a0,'the line survives the minion');
  S.nameLines=Array.from({length:NAME_MAX},(_,i)=>({name:'N'+i,role:'mender',day:1})); const n=mkMinion({lvl:20}); n.kills=NAME_AT-1; const e3=foe({hp:1}); arena([e3]); HITTER=n; e3.hp=0; checkDeaths(); HITTER=null; eq(S.nameLines.length,NAME_MAX,'at most ten');
});
test('Charms and names: saves, the Army tab, the Memorial, the Codex, titles and Turkish',()=>{
  fresh(30); S.mode='town'; const m=mkMinion({lvl:20}); m.charm={k:'pack',src:'Tunnel Rat'}; m.kills=7; S.charms=[{k:'shield',src:'Skeleton Guard'},{k:'bogus',src:'x'}]; S.nameLines=[{name:'Ossa',role:'striker',day:3},{name:'Bad',role:'nope',day:1}];
  const g=JSON.parse(JSON.stringify(S)); armyFix(g); eq(g.charms.length,1); eq(g.nameLines.length,1); eq(g.army[0].charm.k,'pack'); eq(g.army[0].kills,7);
  const h={army:[{}]}; armyFix(h); ok(!('charms' in h)&&!('nameLines' in h)&&!('charm' in h.army[0]),'nothing added');
  S.charms=[{k:'shield',src:'Skeleton Guard'}]; S.nameLines=[{name:'Ossa',role:'striker',day:3}]; S.trophies={'Tunnel Rat':3}; know('Tunnel Rat');
  ui.tab='army'; const va=VIEW.army; VIEW.army='cards'; const a=renderAll('army'); VIEW.army=va; ok(a.includes('Charms')&&a.includes('Pack hunter charm')&&a.includes('Kills 7'),'the Army tab');
  ok(cdx('kits').includes('Gear-bearer powers')&&cdx('kits').includes('Kills and names'));
  S.memorial=[{nick:'Rue',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:2,kl:40}]; ui.tab='mem'; const mm=renderAll('memorial'); ok(mm.includes('Kills 40')&&mm.includes('Names in the Ledger'),'the Memorial');
  S.ti=S.ti||{}; S.ti.got=S.ti.got||{}; KIT_IDS.forEach(k=>S.ti['chK_'+k]=1); S.ti.nameLines=1; S.nameLines=Array.from({length:10},(_,i)=>({name:'N'+i,role:'striker',day:1})); checkTitles(); ok(S.ti.got.ar_charmed&&S.ti.got.ar_hundred&&S.ti.got.ar_tennames);
  VIEW.lang='tr'; [echoTxt('bomb'),MINION_FLAG.cleave,charmName({k:'shield'}),'Kills 7'].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
test('Hexer: a fifth role raised from six hexer foes; every hit leaves a condition by trait, up to the cap',()=>{
  ok(ROLES.hexer); eq(HEXER_FOES.length,6); HEXER_FOES.forEach((h,i)=>{ ok(DUNGEONS[i].mobs.some(m=>m[0]===h[0]&&m[1]==='hexer'),h[0]); ok(KIT_OF[h[0]],h[0]+' kit'); ok(TROPHY[h[0]],h[0]+' trophy'); });
  eq(roleMarks('hexer').join(),'augur,malefic'); eq(rowOf({role:'hexer',uid:1}),'b','the back row');
  fresh(30); const t=foe({hp:1e6}); arena([t]); const h=mkMinion({lvl:20,role:'hexer',kind:'Bog Witch'}); ok(hexOn(h)); ok(hexHit(h,t).includes('hexes')); ok(hasSt(t,'hexed'));
  const t2=foe({hp:1e6}); arena([t2]); h.traits=['rimeborn']; hexHit(h,t2); ok(hasSt(t2,'chilled'),'Rimeborn chills');
  h.traits=['venom']; hexHit(h,t2); ok(t2.dots&&t2.dots.poison,'Venomous poisons'); h.traits=[];
  h.marks=['augur']; const t3=foe({hp:1e6}); arena([t3]); hexHit(h,t3); eq(t3.st.hexed,HEX_T+1,'Augur: a turn longer');
  h.marks=['malefic']; near(mfDmg(h,t3),1+MARK.malefic.v,1e-9,'Malefic: more to a conditioned foe'); near(mfDmg(h,foe({hp:9})),1,1e-9);
  S.army=[h]; while(S.army.filter(m=>m.role==='hexer').length<=hexCap()) mkMinion({lvl:20,role:'hexer'}); const last=S.army[S.army.length-1]; ok(!hexOn(last),'over the cap: crowded'); eq(hexHit(last,t3),'');
  const e=foe({hp:1e6,role:'hexer'}); e.base='Bog Witch'; const v=mkMinion({lvl:20}); ok(foeOnHit(e,v)!==null); ok(hasSt(v,'hexed')||hasKit(e,'hexer'),'a hexer foe hexes');
});
test('Specializations: one of two at Elder, final; each does what it says',()=>{
  fresh(30); S.mode='town'; const v=mkMinion({lvl:20,role:'vanguard'}); ok(!mspecPend(v),'not before Elder'); v.stage=2; ok(mspecPend(v)); eq(roleSpecs('vanguard').join(),'bastion,avenger');
  ok(!chooseMSpec(v.uid,'saint'),'another role\'s'); const hp0=v.maxHp; ok(chooseMSpec(v.uid,'bastion')); ok(v.maxHp>hp0,'Bastion: more HP'); ok(!chooseMSpec(v.uid,'avenger'),'final');
  Object.keys(ROLES).forEach(r=>eq(roleSpecs(r).length,2,r));
  const s=mkMinion({lvl:20,role:'striker',stage:2}); s.spec='cleaver'; const a=foe({hp:1e6}), b=foe({hp:1e6}); arena([a,b]); ok(specHit(s,a,1000,'phys').includes('cleaves')); eq(1e6-b.hp,250);
  s.spec='duelist'; eq(duelK(s,a),0); specHit(s,a,10,'phys'); eq(duelK(s,a),.2,'remembers its foe');
  const m=mkMinion({lvl:20,role:'mender',stage:2}); m.spec='saint'; eq(healK(m),1.25); m.spec='plague'; eq(healK(m),.85); const w=mkMinion({lvl:20}); w.st={hexed:2}; specHeal(m,w); ok(!hasSt(w,'hexed'),'the plague-doctor cleanses');
  const rp=mkMinion({lvl:20,role:'reaper',stage:2}); rp.spec='executioner'; eq(execAt(rp),.5); rp.spec='soultaker'; S.run.souls=0; specKill(rp); specKill(rp); eq(S.run.souls,1,'once a room');
  const av=mkMinion({lvl:20,role:'vanguard',stage:2}); av.spec='avenger'; const f=foe({hp:1e6}); arena([f]); mfThorns(f,av,1000); eq(1e6-f.hp,300);
  const g={army:[{role:'striker',stage:2,spec:'saint'},{role:'mender',stage:0,spec:'saint'},{role:'mender',stage:2,spec:'saint'}]}; armyFix(g); ok(!('spec' in g.army[0])&&!('spec' in g.army[1])&&g.army[2].spec==='saint','save repair');
});
test('Elder actives: an order once a room (twice at Eternal), costing the action; each does what it says',()=>{
  fresh(30); const t=foe({hp:1e6}), o=foe({hp:1e6}); arena([t,o]); setTarget(t.id); const s=mkMinion({lvl:20,role:'striker'}); ok(!canActive(s),'not before Elder'); s.stage=2; ok(canActive(s));
  const turn=S.run.turn; act('ma:'+s.uid); ok(t.hp<1e6,'Execute Order hits'); ok(!canActive(s),'once a room'); eq(S.run.turn,turn+1,'it used the action');
  const k=foe({hp:5}), k2=foe({hp:1e6}); arena([k,k2]); setTarget(k.id); s.stage=4; const t1=S.run.turn; act('ma:'+s.uid); ok(k.dead,'a kill'); eq(S.run.turn,t1,'the kill gives the action back'); ok(canActive(s),'twice at Eternal');
  const v=mkMinion({lvl:20,role:'vanguard',stage:2}); const e=foe({hp:1e6}); arena([e]); ok(useActive(v.uid)); eq(holdPool(S.army.concat([S.player])).length,1); eq(mfDr(v,1000),700);
  const md=mkMinion({lvl:20,role:'mender',stage:2}); v.hp=1; ok(useActive(md.uid)); ok(v.hp>1,'Last Rites');
  const hx=mkMinion({lvl:20,role:'hexer',stage:3}); setTarget(e.id); ok(useActive(hx.uid)); eq(e.doom,MA_DOOM_N); const h0=e.hp; hurtFoe(e,100); eq(h0-e.hp,Math.round(100*(1+MA_DOOM*MA_EMP)),'Ancient: Doom half again'); eq(e.doom,MA_DOOM_N-1);
  const rp=mkMinion({lvl:20,role:'reaper',stage:2}); const lo=foe({hp:100}), hi=foe({hp:1e6}); arena([lo,hi]); lo.hp=10; ok(canActive(rp)); ok(useActive(rp.uid)); ok(lo.dead,'Collect'); eq(S.run.corpses.slice(-1)[0].cd||lo.cd,'clean');
  const bo=foe({hp:100,boss:true}); arena([bo,foe({hp:1e6})]); bo.hp=5; ok(!collectFoe(rp)||collectFoe(rp)!==bo,'never a boss');
});
test('Hexer, actives and specs: the Army tab, the battle bar, the Codex, titles and Turkish',()=>{
  fresh(30); S.mode='town'; const m=mkMinion({lvl:20,role:'reaper',stage:2}); ui.tab='army'; const va=VIEW.army; VIEW.army='cards'; const a=renderAll('army'); VIEW.army=va; ok(a.includes('Specializations')&&a.includes('Executioner'),'the spec pick');
  ACTIONS.mspec(m.uid+'|executioner'); eq(m.spec,'executioner');
  const t=foe({hp:1e6}); arena([t]); const b=renderAll('battle'); ok(b.includes('Collect')||b.includes(m.nick+': '),'the battle bar');
  S.mode='town'; S.battle=null; ok(cdx('kits').includes('Elder actives')&&cdx('kits').includes('Specializations'),'the Codex kits page'); ok(cdx('roles').includes('Hexer'),'the Codex roles page');
  S.ti=S.ti||{}; S.ti.got=S.ti.got||{}; S.ti.actives=500; S.army=[]; Object.keys(ROLES).forEach(r=>mkMinion({lvl:30,role:r,stage:4})); checkTitles(); ok(S.ti.got.ar_witch,'witch'); ok(S.ti.got.ar_roles,'roles'); ok(S.ti.got.ar_order,'order');
  VIEW.lang='tr'; [ACTIVES.hexer.desc,SPECS.cleaver.desc,MARK.augur.desc(1),ROLES.hexer.text,'Active: Doom'].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
})();

// ===== from 98-lines
// Bloodlines and retirement, R23 PR A (src/game-lines.js): ancestors join on a fall (Elder or older) and on retirement
// (counted twice), the line caps at 8, raised minions inherit (stats, an ancestor's trait, a level, the Elder mark), the save.
(function(){
const {test,ok,eq,fix,fresh,corpse,raiseScene,mkMinion,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const elder=o=>mkMinion(Object.assign({stage:2,lvl:20,traits:['vicious','thick'],marks:['marksman']},o));
const raise=()=>{ const c=corpse(); raiseScene([c],30); fix(0); S.player.mana=1e4; tryRaise(c.id); return S.army[S.army.length-1]; };

test('Lines: an Elder that falls joins its kind\'s line; a younger one or a thrall does not; the cap is 8',()=>{
  fresh(30); S.lines={}; memorialize(mkMinion({stage:1})); eq(lineN('Tunnel Rat'),0,'Greater is too young');
  const m=elder(); memorialize(m); eq(lineN('Tunnel Rat'),1); const a=lineOf('Tunnel Rat')[0]; eq(a.n,m.nick); eq(a.t,'thick','its latest trait'); eq(a.mk,'marksman');
  memorialize(elder({thrall:1})); eq(lineN('Tunnel Rat'),1,'no thralls'); for(let i=0;i<10;i++) memorialize(elder()); eq(lineN('Tunnel Rat'),8); eq(lineOf('Tunnel Rat').length,8); eq(T_('dynasty')>=1,true);
  LINES_ON=false; memorialize(elder({kind:'Grave Beetle',name:'Grave Beetle'})); eq(lineN('Grave Beetle'),0,'off'); LINES_ON=true;
  ok(lineTxt('Tunnel Rat').includes('+15%'));
});
test('Inheritance: +3% a step to +15%, an ancestor\'s trait from 2 (sure from 5), a level more from 5',()=>{
  fresh(30); S.lines={'Tunnel Rat':[{n:'A',d:1,st:2,t:'thick'}]}; let m=raise(); eq(m.lin,1); eq(lineK(m),.03);
  const hp=m.maxHp; delete m.lin; syncMinion(m); ok(m.maxHp<hp,'the line adds HP');
  S.lines={'Tunnel Rat':[1,2,3,4,5].map(i=>({n:'A'+i,d:1,st:2,t:'thick'}))}; m=raise(); eq(m.lin,5); ok(m.traits.includes('thick'),'sure from 5'); eq(m.lvl,2,'a level higher (the body was 1)');
  S.lines={}; m=raise(); ok(m.lin==null,'no line, nothing');
});
test('A line of 8 gives the Elder mark without a choice; retirement at the Charnel Yard counts twice and carves a headstone',()=>{
  fresh(30); const m=mkMinion({lin:8,lvl:1,lvl0:1}); S.lines={'Tunnel Rat':[{n:'A',d:1,st:2,mk:'volley'}]}; m.lvl=12; checkEvolve(m); eq(m.stage,2); eq(canon(m.marks),canon(['volley']));
  fresh(30); S.mode='town'; S.lines={}; S.build=Object.assign({},S.build,{yard:0}); const e=elder(); ok(!retire(e.uid),'needs the Yard'); S.build.yard=1;
  ok(!retire(mkMinion({stage:1}).uid),'Elder or older'); ok(retire(e.uid)); ok(!S.army.includes(e)); eq(lineN('Tunnel Rat'),2,'counts twice'); eq(S.memorial[0].nick,e.nick); eq(S.memorial[0].hs,1); ok(S.memorial[0].ret); eq(T_('retired'),1);
  const f=elder(); ui.tab='town'; ui.bsel='yard'; let h=renderAll('yard retire'); ok(h.includes('data-a="retire"'));
  ACTIONS.retire(String(f.uid)); ok(S.army.includes(f),'two presses'); ACTIONS.retire(String(f.uid)); ok(!S.army.includes(f)); eq(lineN('Tunnel Rat'),4);
  ui.tab='bes'; ui.bes='Tunnel Rat'; S.kills={'Tunnel Rat':30}; h=renderAll('bestiary line'); ok(h.includes('Line of Tunnel Rat'));
  const c=corpse(); raiseScene([c],30); h=renderAll('raise card line'); ok(h.includes('Line of Tunnel Rat'));
  ok(linesCxHTML().includes('Bloodlines')&&linesCxHTML().includes('Tunnel Rat'));
  for(const x of ['Bloodlines','Retirement','Dynasty','Honorable Discharge',lineTxt('Tunnel Rat'),'Retire']) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
test('Save: lines and m.lin survive and are cleaned; nothing is added to an old save',()=>{
  fresh(30); S.lines={}; memorialize(elder()); const m=elder({lin:3}); const j=JSON.parse(JSON.stringify(S)); normalizeSave(j); eq(canon(j.lines),canon(S.lines)); eq(j.army.find(x=>x.uid===m.uid).lin,3);
  const b={army:[{lin:'x'},{lin:20}],reserve:[],lines:{'Tunnel Rat':[{n:'A',t:'nope',mk:'nope',dbl:1},{x:1},5],'Empty':[]}}; lineFix(b); eq(canon(b.lines),canon({'Tunnel Rat':[{n:'A',d:0,st:0,dbl:1}]})); ok(!('lin' in b.army[0])); eq(b.army[1].lin,8);
  const c={army:[],reserve:[]}; lineFix(c); ok(!('lines' in c));
});
})();

// ===== from 98-story
// A minion's story, R35 (src/game-story.js): the origins, the writers once each, milestones and folding, the headstone,
// the six bloodline links, kills from everywhere, the Shaping view, the save and its size, and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,corpse,raiseScene,fix,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const codes=m=>(m.sty||[]).map(e=>e[1]);
const line=(k,n,o)=>{ S.lines=S.lines||{}; S.lines[k]=[]; for(let i=0;i<n;i++) S.lines[k].push(Object.assign({n:'Anc'+i,d:1,st:2},o||{})); };
test('Story: each creation path writes one origin entry with the right code',()=>{
  fresh(20); const c=corpse({cd:'rot'}); const r=raiseScene([c],200); r.di=1; fix(0); tryRaise(c.id); const m=S.army[S.army.length-1]; eq(codes(m).join(),'rs'); eq(m.sty[0][2],1); eq(m.sty[0][3],'rot'); ok(/^Raised in the .+, its body rotten$/.test(stLine(m.sty[0])));
  const u=corpse({cd:'undone'}); raiseScene([u],200); fix(0); tryRaise(u.id); eq(codes(S.army[S.army.length-1]).join(),'ru');
  const v=corpse({recl:1}); raiseScene([v],200); fix(0); tryRaise(v.id); eq(codes(S.army[S.army.length-1]).join(),'rr');
  S.mode='town'; S.run=null; mapSt(); S.map.bodies=[{c:{name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:1,hf:1,af:1,boss:false,elite:false},s:'cr'}]; fix(0); const n0=S.army.length+(S.reserve||[]).length; siteRaise(0);
  const got=S.army.concat(S.reserve||[]).filter(x=>codes(x)[0]==='rv'); ok(S.army.length+(S.reserve||[]).length>n0); eq(got.length,1); eq(got[0].sty[0][2],'cr'); eq(ST_FROM,null);
  const w={uid:++S.uid,nick:'Work',traits:[],cons:{}}; stAdd(w,'rs','ws'); eq(stLine(w.sty[0]),'Built in the Workshop');
  ok(!stAdd({uid:1,thrall:true,nick:'T'},'rs',0),'a thrall keeps no story'); fix(null);
});
test('Story: the writers add their entries; milestones at 1, 5, 10, 20; folding keeps the origin, stages, the name line and the fall; styN counts the rest (and 1 more)',()=>steps(
  ['the writers add their entries; milestones at 1, 5, 10, 20',()=>{
  fresh(30); const m=mkMinion({lvl:30,lvl0:1}); checkEvolve(m); ok(codes(m).filter(c=>c==='ev').length>=2,'stages'); ok(/^Became /.test(stLine(m.sty.find(e=>e[1]==='ev'))));
  const k=markOpts(m)[0]; if(k){ chooseMark(m.uid,k); ok(codes(m).includes('mk')); }
  for(let i=1;i<=20;i++) stMilestone(m,'cr','robbers'); eq(m.sty.filter(e=>e[1]==='cr').map(e=>e[2]).join(),'1,5,10,20'); eq(m.styC.cr,20); ok(/\(10th night\)$/.test(stLine(m.sty.find(e=>e[1]==='cr'&&e[2]===10))));
  m.kills=99; stKill(m,'cr',1); eq(m.kills,100); ok(m.nl,'a name line from the crypt'); ok(codes(m).includes('nm'));
  STORY_ON=false; const n=m.sty.length; stAdd(m,'bd','X'); stKill(m,'cr',5); eq(m.sty.length,n); eq(m.kills,100); STORY_ON=true;
}],
  ['folding keeps the origin, stages, the name line and the fall; styN counts the rest',()=>{
  fresh(10); const m=mkMinion({}); stAdd(m,'rs',0); stAdd(m,'ev',1); stAdd(m,'nm',100); for(let i=0;i<30;i++) stAdd(m,'bd','B'+i); stAdd(m,'fl','Pale Herald',2);
  eq(m.sty.length,ST_MAX); ok(['rs','ev','nm','fl'].every(c=>codes(m).includes(c))); eq(m.styN,10); eq(m.sty[m.sty.length-1][1],'fl'); eq(stLine(m.sty[m.sty.length-1]),'Fell in the '+DUNGEONS[2].name+' to Pale Herald');
}],
  ['a headstone keeps five entries and its line; a retired minion gets rt',()=>{
  fresh(20); line('Tunnel Rat',3); const m=mkMinion({stage:2}); for(let i=0;i<8;i++) stAdd(m,'bd','B'+i); S.run={dby:{[m.uid]:'Pale Herald'},di:1,log:[]}; S.mode='battle';
  const e=memorialize(m,{g:1}); eq(e.st5.length,5); eq(e.st5[4][1],'fl'); eq(e.st5[4][2],'Pale Herald'); ok(e.ln>=3); eq(S.run.stF[0],m.nick); ok(/Pale Herald/.test(stFellHTML(S.run)));
  ok(/Fell in the .+ to Pale Herald/.test(stHeadHTML(e))); S.run=null; S.mode='town';
  const y=mkMinion({stage:2,nick:'Yard'}); const e2=memorialize(y,{ret:1}); eq(e2.st5[e2.st5.length-1][1],'rt');
}]
));

test('Story: each bloodline link fires at its threshold and not below',()=>{
  fresh(30); const p={c:{name:'Tunnel Rat',base:'Tunnel Rat'},d:S.day,f:{}}; line('Tunnel Rat',2); eq(stGardenDay(p),0); line('Tunnel Rat',3); eq(stGardenDay(p),1);
  const m=mkMinion({}); line('Tunnel Rat',4,{t:'venom'}); eq(stPitTr({tr:''},m).tr,''); line('Tunnel Rat',5,{t:'venom'}); const u=stPitTr({tr:''},m); eq(u.tr,'venom'); eq(u.trK,ST_LINE_PIT_K); eq(stPitTr({tr:'stalwart'},m).tr,'stalwart','its own trait first');
  const a=mkMinion({nick:'Kin2'}); eq(stFamK([m],m),1); near(stFamK([m,a],m),1+ST_LINE_CRYPT); S.lines={}; eq(stFamK([m,a],m),1,'no line, no family');
  const ap={n:'Ilse',loy:50,army:[]}; line('Tunnel Rat',4); stApprGive(ap,m); eq(ap.loy,50); line('Tunnel Rat',5); stApprGive(ap,m); eq(ap.loy,50+ST_LINE_APPR_LOY); stApprGive(ap,m); eq(ap.loy,50+ST_LINE_APPR_LOY,'once');
  S.lines={'Tunnel Rat':[{n:'Bones',d:1,st:2}]}; S.memorial=[{nick:'Bones',kind:'Tunnel Rat',name:'Tunnel Rat',st:2,tr:[],day:1}]; const k=mkMinion({nick:'Killer'}); const n0=lineN('Tunnel Rat');
  stAvenged({name:'Ashmouth',v:[{n:'Bones',d:1}]},k); eq(lineN('Tunnel Rat'),n0+1,'the victim counts twice'); ok(codes(k).includes('na'));
  line('Tunnel Rat',3,{t:'venom'}); ok(/best ancestor Anc0 \(Venomous\)/.test(lineBestTxt('Tunnel Rat')));
  function near(a,b){ ok(Math.abs(a-b)<1e-9,a+' vs '+b); }
});
test('Story: kills from every source, the Pit at half; m.kills equals the split\'s sum; the crypt counts each post\'s kills and a repelled night; the walls count a siege held',()=>steps(
  ['kills from every source, the Pit at half; m.kills equals the split\'s sum',()=>{
  fresh(20); const m=mkMinion({}); S.run={siege:0,log:[]}; minionKill(m,{}); S.run.siege=1; minionKill(m,{}); S.run=null; stKill(m,'cr',3); stKill(m,'ex',2);
  const res={won:true,mine:[{n:m.nick,uid:m.uid}],foes:[{n:'F1'},{n:'F2'},{n:'F3'}],log:[[1,m.nick,'hits','F1',9],[1,'F1','falls'],[2,m.nick,'crits','F2',9],[2,'F2','falls'],[3,m.nick,'hits','F3',9],[3,'F3','falls']]};
  stPitAfter({k:'ladder',i:0},res,[m.uid]); eq(m.kl.pit,2,'three kills, half rounded'); eq(canon(m.kl),canon({g:1,sg:1,cr:3,ex:2,pit:2})); eq(m.kills,stKlSum(m)); ok(codes(m).includes('pw')); eq(m.sty.find(e=>e[1]==='pw')[2],PIT_CHAMPS[0][0]);
  stPitAfter({k:'ladder',i:1},res,[m.uid]); eq(codes(m).filter(c=>c==='pw').length,1,'the first win only');
  const x={t:{k:'gate',di:1},units:[m,mkMinion({nick:'Sq'})],won:2}; stExpHome(x); eq(m.kl.ex,2+3); ok(codes(m).includes('ex'));
}],
  ['the crypt counts each post\'s kills and a repelled night; the walls count a siege held',()=>{
  fresh(20); const m=mkMinion({}); S.army=S.army.filter(x=>x!==m); S.reserve=[m]; const rooms=[{t:'hall',tr:[],posts:[m]}];
  stCryptNight({won:true,ks:{[m.uid]:4}},rooms,'robbers'); eq(m.kl.cr,4); eq(m.styC.cr,1); ok(/grave robbers \(1st night\)/.test(stLine(m.sty.find(e=>e[1]==='cr'))));
  const party=[{n:'A',role:'striker',hp:1,maxHp:1,atk:1,side:'f'}], out=crSim([{t:'hall',tr:[],posts:[m]}],party,false,7); ok(out.won); eq(out.ks[m.uid],1,'the post that dealt the blow');
  const g=mkMinion({}); S.run={siege:1,tier:3}; stSiegeHeld(); S.run=null; eq(g.sty.find(e=>e[1]==='sg')[3],3);
}]
));

test('Story: the card\'s Story and Shaping views; an old minion\'s default',()=>{
  fresh(30); const m=mkMinion({traits:['venom']}); stAdd(m,'rs',1); m.kills=7; m.kl={g:5};
  const h=stStoryHTML(m); ok(/Raised in the/.test(h)); ok(/gates 5, before the Ledger counted 2/.test(h));
  const s=stShapeHTML(m); for(const r of ['Traits','Mark','Specialization','Charm','Line']) ok(s.includes('<b>'+r+'</b>'),'row '+r); ok(/Venomous \(raised in the/.test(s),s);   /* the Dec 4 hunt: "raised in the ...", not "from raised in the ..." */
  const o=mkMinion({}); ok(/Raised before the Ledger kept stories/.test(stStoryHTML(o)));
  ui.tab='army'; ui.mdet=m.uid; ui.mtab='story'; ok(/st-story/.test(minionCard(m,true))); ui.mtab='shape'; ok(/st-shape/.test(minionCard(m,true))); ACTIONS.mtab('shape'); eq(ui.mtab,null); ACTIONS.mdet(String(m.uid)); eq(ui.mtab,null);
  ok(/A minion's story/.test(stCodexHTML()));
  STORY_ON=false; ok(/no stories/.test(stStoryHTML(m))); STORY_ON=true;
});
test('Story: the save keeps the record and repairs it; the size budget holds',()=>{
  fresh(30); const m=mkMinion({}); stAdd(m,'rs',1,'rot'); stAdd(m,'fu','<b>x</b>'); m.styN=3; m.styC={cr:5,zz:2}; m.kl={g:4,pit:2,bad:9}; m.kills=1; m.sty.push(['x','nope']);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))), q=g.army.find(x=>x.uid===m.uid); eq(q.sty.length,2); eq(q.sty[1][2],'bx/b'); eq(q.styN,3); eq(canon(q.styC),canon({cr:5})); eq(canon(q.kl),canon({g:4,pit:2})); eq(q.kills,6,'at least the split');
  const e=memorialize(mkMinion({nick:'Gone'}),{g:1}); const g2=normalizeSave(JSON.parse(JSON.stringify(S))); eq(canon(g2.memorial[0].st5),canon(e.st5));
  const g3=normalizeSave(JSON.parse(JSON.stringify(g2))); eq(JSON.stringify(g3.army),JSON.stringify(g2.army),'stable');
  const base=JSON.stringify(S).length; const A=[]; for(let i=0;i<60;i++){ const x={uid:++S.uid,nick:'Long name '+i,traits:[]}; for(let j=0;j<30;j++) stAdd(x,['bd','fu','cr','pw','ex'][j%5],'Somebody Long',j); x.kl={g:99,pit:9,cr:20,sg:30,ex:5}; A.push(x); }
  const M=[]; for(let i=0;i<200;i++) M.push({st5:A[0].sty.slice(-5),ln:8});
  ok(JSON.stringify(A).length+JSON.stringify(M).length-0<60*1024+40*1024,'60 full stories and 200 headstones stay small ('+Math.round((JSON.stringify(A).length+JSON.stringify(M).length)/1024)+' KB)'); ok(base>0);
});
test('Story: every code has a Turkish template',()=>{
  const sample={rs:[1,'rot'],ru:[1],rg:['blood'],rv:['cr','rot'],rp:['Old Gnasher'],rr:['Corvin Hale'],ev:[2],mk:['bulwark'],fu:['Ash'],gr:['Fruit Reaver'],bd:['Gristle'],ch:[Object.keys(KITS)[0]],nm:[100],pw:['Old Gnasher'],pr:['Iron'],pt:[48],cr:[5,'robbers'],ex:[1],nb:['Cinder Jack'],na:['Gutter-Tooth'],sg:[10,3],cp:['ar'],rt:[],fl:['Pale Herald',2],old:[]};
  for(const c of Object.keys(ST_CODES)){ ok(sample[c],'a sample for '+c); const s=stLine([1,c].concat(sample[c]||[])); ok(s&&tr(s)!==s,'Turkish: '+s); }
  for(const s of ['Fell in the Rift','Fell to Pale Herald','and 3 more, folded away','Line of 4']) ok(tr(s)!==s,'Turkish: '+s);
});
test('Saves: a master\'s piece from the Tower forge keeps its fourth line through a save',()=>{
  fresh(20); const id=Object.values(ITEM).find(d=>!d.uq&&d.set===5).id, it=addItem(id,[['atk',5],['hp',20],['crit',2],['fdmg',9]].filter(r=>ROLL_KEYS[r[0]]));
  const n=it.ro.length; const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.inv.find(x=>x.u===it.u).ro.length,n);
});
})();

// ===== from 98-forms
// The forms, R21 PR B (src/game-phyl.js): five forms that need their build, each with gains and a cost, the second stage at
// corruption 75, the apotheosis at 100 (once a run), the Colossus in the front row, titles, the endings' lines, the save.
(function(){
const {test,ok,eq,fix,fresh,arena,foe,mkMinion,setLvl,renderAll,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const STAT={lich:'intelligence',blood:'strength',colossus:'constitution',saint:'will'};
const ready=(k,c)=>{ fresh(40); S.mode='town'; S.run=null; S.gold=1e6; S.notices=[]; delete S.player.form; S.player.corr=30; phylBind('clasp'); S.player.corr=c==null?55:c;
  S.player.stats={strength:5,constitution:5,intelligence:5,will:5}; if(STAT[k]) S.player.stats[STAT[k]]=40; if(k==='herald') S.player.skills={blast:3}; return S.player; };
const take=(k,c)=>{ ready(k,c); ok(takeForm(k),'took '+k); return S.player; };

test('Forms: five, each needs its build, bound at corruption '+FM_FORM_AT+', once a cycle; the Status panel offers them',()=>{
  eq(FORM_IDS.join(),'lich,blood,colossus,saint,herald');
  ready('lich',FM_FORM_AT-1); ok(!formCan('lich'),'corruption '+(FM_FORM_AT-1)); S.player.corr=FM_FORM_AT; ok(formCan('lich')); ok(!formCan('blood'),'Strength is not highest'); ok(!formCan('herald'),'no Rot path');
  ui.tab='gates'; const h=renderAll('forms'); ok(h.includes('data-a="form"'),'the offer');
  delete S.player.phyl; ok(!formCan('lich'),'needs the phylactery'); S.player.phyl={v:'clasp',cr:0};
  for(const k of FORM_IDS){ ready(k); ok(formCan(k),k+' with its build'); }
  take('lich'); ok(!formCan('lich')&&!takeForm('blood'),'once'); eq(formSt(),1); ok(S.story.form_lich!=null,'its passage');
  S.mode='battle'; delete S.player.form; ok(!formCan('lich'),'not in battle');
});
test('Lich: Soul Rend hits a second foe, +1 Soul, frost and shadow +15%; healing -30%, Bone Ward -20%',()=>{
  ready('lich'); const w0=pWard(), s0=soulCap(); takeForm('lich'); const r=arena([foe({hp:1e6}),foe({hp:1e6})]); fix(.5); S.player.mana=999; act('siphon'); ok(r.enemies[1].hp<1e6,'Soul Rend'); eq(r.enemies[1].hp,r.enemies[0].hp,'the same blow');
  S.mode='town'; S.run=null; ready('lich'); takeForm('lich'); eq(soulCap(),s0+1); eq(pWard(),Math.round(w0*.8)); eq(formHealK(),.7);
  HITTER=S.player; eq(formDmgK('frost'),1.15); eq(formDmgK('shad'),1.15); eq(formDmgK('phys'),1); HITTER=null; eq(formDmgK('frost'),1,'only your blows');
});
test('Blood Lord: Strike heals 15% of its damage, Bloodfiends drink double; the first room of the day is in sunlight',()=>{
  take('blood'); const P=S.player; arena([foe({hp:1e6})]); ok(S.run.sun,'sunlight in the first room'); HITTER=P; eq(formDmgK('phys'),.9); HITTER=null;
  roomStart(S.run.enemies); ok(!S.run.sun,'only once a day'); P.hp=1; fix(.5); act('strike'); ok(P.hp>1,'the strike drinks'); eq(formFiendK(),2);
});
test('Bone Colossus: front row, +40% max HP, Strike hits the row; Siphon -25%; Ossuary Mass at 75 (its own group)',()=>{
  ready('colossus'); const h0=pMax(); eq(rowOf(S.player),'b'); takeForm('colossus'); eq(rowOf(S.player),'f','the front row'); eq(pMax(),Math.round(h0*1.4)||pMax()); ok(pMax()>h0*1.35);
  eq(formSiphK(),.75); const r=arena([foe({hp:1e6,role:'vanguard'}),foe({hp:1e6,role:'vanguard'}),foe({hp:1e6,role:'mender'})]); fix(.5); act('strike');
  ok(r.enemies[1].hp<1e6,'the same row'); eq(r.enemies[2].hp,1e6,'not the back row');
  eq(formDr(100),100,'stage 1'); corrAdd(25); eq(formSt(),2); eq(formDr(100),85);
});
test('Choir Saint: marks count a step higher, each order twice a room; own damage -20%; Choir of Many at 75',()=>{
  take('saint'); const m=mkMinion({role:'striker',marks:['keen']}); ok(markLv(m,'keen')===2,'one step higher'); eq(markLv(m,'other'),0,'no mark, no step');
  HITTER=S.player; eq(formDmgK('phys'),.8); HITTER=null;
  arena([foe({hp:1e6})]); ok(command('striker')); ok(canCommand('striker'),'again'); ok(command('striker')); eq(S.run.saintN,1);
  eq(formArmyK(),1); corrAdd(25); eq(formArmyK(),1.1);
});
test('Plague Herald: a fallen foe passes its rot, Corpse Explosion leaves plague; menders -15%; Rotting Air at 75',()=>{
  take('herald'); eq(formMendK(),.85); const a=foe({hp:1}), b=foe({hp:1e6}); arena([a,b]); a.dots={poison:{d:5,t:2}}; a.hp=0; checkDeaths(); ok(b.dots&&b.dots.poison,'the poison passes');
  b.dots={}; formBlast(); ok(b.dots.poison,'plague'); corrAdd(25); const c=foe({hp:1000}); formRoom([c]); ok(c.dots&&c.dots.poison,'Rotting Air');
});
test('Stages: the second at '+FM_FORM_S2+', the apotheosis at '+FM_FORM_S3+', both stay open; the apotheosis once a run for each form',()=>{
  for(const k of FORM_IDS){ take(k,FM_FORM_S2-20); eq(formSt(),1); corrAdd(19); eq(formSt(),1); corrAdd(1); eq(formSt(),2,k+' stage 2'); corrAdd(FM_FORM_S3-FM_FORM_S2+5); eq(formSt(),3); corrAdd(-60); eq(formSt(),3,'stays open');
    const r=arena([foe({hp:1e6}),foe({hp:1e6})]); mkMinion({role:'striker'}); ok(canApo()); const t0=T_('apo'); fix(.5); act('apo'); eq(T_('apo'),t0+1); ok(r.apoU); ok(!canApo(),'once a run');
    ok(r.enemies.some(e=>e.hp<1e6||e.stun||(e.dots&&e.dots.poison))||r.frenzy>0,k+' did something'); S.mode='town'; S.run=null; }
  ok(String(renderAll('apo')).length>0);
});
test('Lich stage 2: Phylactery Ward holds the first minion blow each room for 20% of your max mana',()=>{
  take('lich',80); const m=mkMinion({role:'vanguard'}); arena([foe({hp:1e6})]); S.player.mana=pMana(); hurtAlly(m,1e6); eq(m.hp,1,'held'); eq(S.player.mana,pMana()-Math.round(pMana()*.2)); hurtAlly(m,1e6); ok(m.hp<=0,'once a room');
});
test('Shattering and New Game+ clear the form; the save repairs it; titles, the endings\' lines, Turkish and the Codex',()=>{
  take('blood'); S.build=Object.assign({},S.build,{temple:1}); phylShatter(); ok(!S.player.form,'shattered');
  take('saint'); const old=S.player; S.player={lvl:1}; phylNgp(old); ok(!S.player.form,'New Game+ resets the form'); ok(S.player.phyl,'but keeps the soul'); S.player=old;
  const P={phyl:{v:'ring'},form:{k:'nope'}}; phylFix(P); ok(!P.form); const Q={phyl:{v:'ring'},form:{k:'lich',st:9}}; phylFix(Q); eq(Q.form.st,3); const R={form:{k:'lich',st:1}}; phylFix(R); ok(!R.form,'no form without the vessel');
  eq(TITLES.filter(t=>t.id.startsWith('fm_')).length,6); S.ti.form_lich=1; S.ti.apo=1; checkTitles(); ok(S.ti.got.fm_lich&&S.ti.got.fm_apo);
  S.player.corr=10; ok(/Clean Hand/.test(endingVariant('closed'))); S.player.corr=90; ok(/Ledger's Own/.test(endingVariant('closed'))); ok(!/Ledger's Own/.test(endingVariant('kept')),'only Close the book');
  ok(tr('Take the form of the Lich')!=='Take the form of the Lich'); ok(tr('Winter of the Book')!=='Winter of the Book'); ok(cxPhylHTML().includes('Plague Herald'));
  eq(typeof formTint(),'number'); invariants();
});
})();
