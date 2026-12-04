// ===== from 14-boss-abilities
// Boss Abilities tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Bosses: each gate boss has its own move; Call the Swarm adds two foes, at most 4 per fight and 5 alive (and 3 more)',()=>steps(
  ['each gate boss has its own move',()=>{ for(let di=0;di<6;di++){ setLvl(30); const b=makeEnemy(di,10,true); eq(b.abil,GATE_ABIL[di]); eq(b.abilT,BOSS_ABIL[GATE_ABIL[di]].every); } }],
  ['Call the Swarm adds two foes, at most 4 per fight and 5 alive',()=>{
  const b=bossFight(0); eq(bossTurn(b),false); eq(bossTurn(b),false); eq(bossTurn(b),true); eq(S.run.enemies.length,3);
  for(let i=0;i<5;i++) fireAbility(b,'swarm'); eq(b.summoned,SUMMON_CAP); ok(liveFoes().length<=5); S.run.enemies.forEach(e=>ok(e.atk>0&&e.hp>0));
}],
  ['Bone Wall shields every foe, capped at 40% of HP',()=>{ const b=bossFight(1); const x=foe({hp:100}); S.run.enemies.push(x); fireAbility(b); eq(x.shield,20); fireAbility(b); fireAbility(b); eq(x.shield,40); }],
  ['Cinder Wave is telegraphed, then burns you and every minion',()=>{
  const b=bossFight(2); const m=mkMinion({}); m.hp=m.maxHp=1e5; const P=S.player; P.stats.constitution=1e3; P.hp=pMax(); const h=P.hp;
  bossTurn(b); bossTurn(b); eq(bossTurn(b),true); ok(b.charging); eq(P.hp,h,'warning only');
  eq(bossTurn(b),true); ok(!b.charging); ok(P.hp<h); ok(m.hp<1e5); eq(b.abilT,BOSS_ABIL.cinder.every);
}],
  ['Hymn of Silence silences skills for 2 turns and mends foes',()=>{
  const b=bossFight(3); b.hp=b.maxHp/2; S.player.skills.spear=1; S.player.mana=100; fireAbility(b); eq(S.run.silence,3); ok(!canUse('spear')); eq(b.hp,b.maxHp*.6);
  skillTick(); skillTick(); skillTick(); ok(canUse('spear'),'silence fades');
}]
));

test('Bosses: Seedfall mends every foe and sprouts a new one; Royal Decree hits for 45% of max HP, and Bone Ward soaks it; a boss spends its turn charging instead of hitting',()=>steps(
  ['Seedfall mends every foe and sprouts a new one',()=>{ const b=bossFight(4); b.hp=b.maxHp/2; fireAbility(b); eq(b.hp,b.maxHp*.65); eq(S.run.enemies.length,2); }],
  ['Royal Decree hits for 45% of max HP, and Bone Ward soaks it',()=>{
  const b=bossFight(5); const P=S.player; P.hp=pMax(); fireAbility(b); eq(P.hp,pMax()-Math.round(Math.round(pMax()*.45)*(1-pDr()/100)),'Constitution trims it'); P.hp=pMax(); P.shield=1e5; fireAbility(b); eq(P.hp,pMax());
}],
  ['a boss spends its turn charging instead of hitting',()=>{
  const b=bossFight(5); b.atk=1e6; b.abilT=1; fix(.5); const P=S.player; P.stats.constitution=500; P.hp=pMax(); act('strike'); ok(b.charging); eq(P.hp,pMax());
}]
));

})();

// ===== from 38-elite-affixes
// Elite Affixes tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Affixes: every elite gets one (two deeper), and a shield matches its final HP; Splitting, Vampiric, Enraged and Warded do what they say',()=>steps(
  ['every elite gets one (two deeper), and a shield matches its final HP',()=>{
  setLvl(40); arena([foe()],0); const e=foe({elite:true}); affixAll([e]); eq(e.aff.length,1); ok(AFFIX[e.aff[0]]);
  const n=foe(); affixAll([n]); eq(n.aff,undefined,'ordinary foes have none');
  flee(); arena([foe()],3); const d=foe({elite:true}); affixAll([d]); eq(d.aff.length,2); ok(d.aff[0]!==d.aff[1]);
  fix(0); const s=foe({elite:true,hp:1000}); giveAffixes(s,1); eq(s.aff[0],'shielded'); eq(s.shield,300);
  flee(); fix(.05); S.watches=3; startRun(0); ok(S.run.enemies.length&&S.run.enemies.every(x=>x.elite&&x.aff&&x.aff.length===1),'spawned elites carry affixes');
}],
  ['Splitting, Vampiric, Enraged and Warded do what they say',()=>{
  const P=S.player; P.stats.constitution=500; P.hp=pMax();
  const sp=foe({elite:true,aff:['splitting'],hp:100,atk:10}); arena([sp,foe()]); sp.hp=0; checkDeaths(); eq(S.run.enemies.length,4);
  const kids=S.run.enemies.slice(2); kids.forEach(k=>{ eq(k.maxHp,35); eq(k.atk,5); ok(k.split&&!k.elite); }); kids.forEach(k=>k.hp=0); checkDeaths(); eq(S.run.enemies.length,4,'copies do not split again'); eq(S.run.corpses.length,3);
  flee(); const v=foe({aff:['vampiric'],atk:100,hp:1e5}); arena([v]); v.hp=v.maxHp/2; fix(.5); act('strike'); eq(S.run.fx[v.id].h,40,'heals 40% of a 100 hit');
  flee(); P.hp=pMax(); const en=foe({aff:['enraged'],atk:100,hp:1e5}); arena([en]); en.hp=en.maxHp*.4; const h=P.hp; act('strike'); eq(h-P.hp,Math.round(160*(1-pDr()/100)),'60% harder below half (less your damage reduction)');
  const w=foe({aff:['warded']}); addDot(w,'poison',10,3); eq(w.dots,undefined); const m=mkMinion({traits:['warded']}); addDot(m,'bleed',10,2); eq(m.dots,undefined); const o=foe(); addDot(o,'burn',10,2); ok(o.dots&&o.dots.burn);
}]
));

test('Affixes: a Warded minion hit by a crit does not bleed, and the log does not claim it does; Wrathful minions hit harder while wounded (and 2 more)',()=>steps(
  ['a Warded minion hit by a crit does not bleed, and the log does not claim it does',()=>{
  const P=S.player; P.stats.constitution=500; P.hp=pMax(); arena([foe({role:'striker',atk:10})]); const m=mkMinion({role:'vanguard',traits:['warded']}); m.hp=m.maxHp=1e5; S.run.taunt=2; fix(.1); act('strike');
  const l=S.run.log.find(x=>/hits Mn/.test(x.m)); ok(l&&/\(crit\)/.test(l.m),'a crit landed'); ok(!/bleeding/.test(l.m)); eq(m.dots,undefined);
}],
  ['Wrathful minions hit harder while wounded',()=>{
  const e=foe({hp:1e6}); arena([e]); const m=mkMinion({role:'vanguard',traits:['wrathful'],lvl:10}); fix(.5);
  act('strike'); const d1=e.maxHp-e.hp; e.hp=e.maxHp; S.run.cd={}; m.hp=Math.floor(m.maxHp*.4); act('strike'); const d2=e.maxHp-e.hp; ok(d2>d1,'wounded '+d2+' vs '+d1);
}],
  ['a raised elite keeps one of its affixes as a trait, and cards show them',()=>{
  const c=corpse({elite:true,aff:['vampiric']}); raiseScene([c],20); S.run.lastXp=0; ok(/Vampiric &rarr; Leeching/.test(renderAll('corpse'))); fix(0); tryRaise(c.id); eq(c.result,'raised');
  const m=S.army[0]; ok(m.traits.includes('leech')&&m.traits.includes('thick'),m.traits.join());
  returnTown(); arena([foe({elite:true,aff:['enraged','warded']})]); const h=renderAll('elite'); ok(/class="aff"[^>]*>Enraged/.test(h)&&/Warded/.test(h));
  eq(corpseOf(foe({aff:['warded']})).aff[0],'warded'); eq(corpseOf(foe()).aff,undefined);
}],
  ['Plaguebearer, Sundering, Hexing and Swift; raised, each becomes its own trait',()=>{
  ['plague','sundering','hexing','swift'].forEach(a=>{ ok(AFFIX_IDS.includes(a),a); ok(AFFIX_TRAITS.includes(AFFIX[a].trait),a); });
  const c=corpse({elite:true,aff:['plague']}); raiseScene([c],20); fix(0); tryRaise(c.id); ok(hasTrait(S.army[S.army.length-1],'necrotic'));
}]
));

})();

// ===== from 39-boss-phases
// Boss Phases tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Phases: at half HP a boss enters its second phase once, and speaks; every second-phase move is announced; a boss without a move set alternates with Sundering Blow',()=>steps(
  ['at half HP a boss enters its second phase once, and speaks',()=>{
  const rk=bossFight(0); rk.hp=rk.maxHp*.3; checkPhase(); ok(!rk.phase2,'the Rat King, a first boss, keeps one phase'); flee();
  const b=bossFight(1); b.hp=b.maxHp*.6; checkPhase(); ok(!b.phase2); b.hp=b.maxHp*.5; checkPhase(); ok(b.phase2); eq(b.fast,1); ok(b.abilT<=2);
  ok(S.run.log.some(l=>/Two hundred years/.test(l.m))&&S.run.log.some(l=>/second phase/.test(l.m))); eq(T_('phases'),1); checkPhase(); eq(T_('phases'),1,'only once');
  const x=foe({hp:10}); S.run.enemies.push(x); x.hp=1; checkPhase(); ok(!x.phase2,'only bosses');
}],
  ['every second-phase move is announced; a boss without a move set alternates with Sundering Blow',()=>{
  const b=bossFight(1), P=S.player; giveAbility(b,'bonewall');   /* as a warden or secret master: the single move */ P.stats.constitution=900; P.hp=pMax(); b.hp=b.maxHp/2; checkPhase(); b.abilT=1;
  ok(bossTurn(b)); ok(b.charging); eq(b.move,'sunder'); eq(P.hp,pMax(),'warning only');
  ok(bossTurn(b)); ok(!b.charging); eq(P.hp,pMax()-Math.round(Math.round(pMax()*.35)*(1-pDr()/100))); eq(b.abilT,2);
  eq(bossTurn(b),false); ok(bossTurn(b)); ok(b.charging); eq(b.move,'bonewall','its own move, now telegraphed'); ok(bossTurn(b)); ok(b.shield>0);
}]
));

test('Phases: Taunt turns Sundering Blow onto a vanguard; Focus crits and Grave Chill break a charge; the boss card shows its phase and the move it is charging',()=>steps(
  ['Taunt turns Sundering Blow onto a vanguard; Focus crits and Grave Chill break a charge',()=>{
  const b=bossFight(2), P=S.player; P.stats.constitution=900; P.hp=pMax(); const v=mkMinion({role:'vanguard'}); v.hp=v.maxHp=1e6; fix(.5);
  S.run.taunt=2; fireAbility(b,'sunder'); eq(P.hp,pMax()); eq(v.hp,1e6-H(b.atk*2.2));
  S.run.taunt=0; fireAbility(b,'sunder'); eq(P.hp,pMax()-Math.round(Math.round(pMax()*.35)*(1-pDr()/100)));
  P.hp=pMax(); mkMinion({role:'striker'}); b.charging=true; b.move='sunder'; ok(command('striker')); act('strike'); ok(!b.charging,'focus broke it'); ok(S.run.log.some(l=>/focused strike/.test(l.m)&&/Sundering Blow is lost/.test(l.m)));
  b.charging=true; b.move='sunder'; b.stun=1; S.run.cmd={}; act('strike'); ok(!b.charging); ok(S.run.log.some(l=>/frozen/.test(l.m)&&/Sundering Blow is lost/.test(l.m)));
}],
  ['the boss card shows its phase and the move it is charging',()=>{
  const b=bossFight(3); b.phase2=true; b.charging=true; b.move='sunder'; const h=renderAll('phase'); ok(/Second phase/.test(h)&&/Charging: Sundering Blow/.test(h));
}]
));

const card=(h,id)=>{ const i=h.indexOf('data-u="'+id+'"'); return i<0?'':h.slice(h.lastIndexOf('<button',i),h.indexOf('</button>',i)); };
function srEl(fn){   // the page's live region (in Node a stand-in, since the fake document has none)
  TAB.srCh=''; const real=document.getElementById('sr-live'); if(real) return fn(real);
  const el={textContent:''}, g=document.getElementById; document.getElementById=id=>id==='sr-live'?el:g(id);
  try{ return fn(el); } finally{ document.getElementById=g; }
}
test('Telegraphs: a charging boss card carries a banner, the answer and an ember frame; nothing when no charge is pending',()=>{
  const b=bossFight(5); S.player.mana=99; let h=renderAll('calm boss'), c=card(h,b.id);
  ok(c&&!/class="charge"/.test(c)&&!/ charging/.test(c),'no banner without a charge'); ok(!/class="ans-m"/.test(h),'no answer marks either'); eq(chargeInfo(b),null);
  b.charging=true; b.move='decree'; h=renderAll('decree'); c=card(h,b.id);
  ok(/class="unit foe[^"]* charging/.test(c),'ember frame class'); ok(/<b>Charging: Royal Decree<\/b><span class="charge-h">Ward or freeze it<\/span>/.test(c),'banner and answer');
  ok(/class="btn answer" data-a="act" data-k="ward"/.test(h),'Bone Ward is marked'); eq(chargeInfo(b).ans.join(),'ward,chill,striker');
  S.player.mana=0; ok(!/data-k="ward"[^>]*>[^<]*<span class="ans-m"/.test(renderAll('no mana'))&&!/btn answer" data-a="act" data-k="ward"/.test(renderAll('no mana')),'no mark on a ward you cannot cast'); S.player.mana=99;
  b.move='sunder'; b.phase2=true; mkMinion({role:'vanguard'}); h=renderAll('sunder'); c=card(h,b.id);
  ok(/Charging: Sundering Blow<\/b><span class="charge-h">Taunt it onto a vanguard, or freeze it</.test(c),'Sundering Blow answer');
  ok(/class="btn small answer" data-a="cmd" data-k="vanguard"/.test(h),'Taunt order is marked'); ok(!/btn answer" data-a="act" data-k="ward"/.test(h),'a ward does not answer it');
  S.run.cmd={vanguard:1}; ok(!/answer" data-a="cmd" data-k="vanguard"/.test(renderAll('taunt given')),'a given order is not marked');
  b.move='hymn'; eq(chargeInfo(b).hint,'Freeze it or Focus-crit it');
  b.hp=0; eq(chargeInfo(b),null,'a dead boss charges nothing');
});
test('Telegraphs: the charge is announced once in the live region, in Turkish too, and fires the effects hook',()=>{
  const b=bossFight(5); renderAll('start');
  srEl(el=>{ b.charging=true; b.move='decree'; el.textContent=''; srAnnounce(); ok(/Charging: Royal Decree\. Ward or freeze it\./.test(el.textContent),'announced: '+el.textContent);
    el.textContent=''; srAnnounce(); eq(el.textContent,'','only once');
    b.charging=false; srAnnounce(); b.charging=true; b.move='sunder'; VIEW.lang='tr';
    try{ srAnnounce(); ok(/Güç topluyor: Sundering Blow/.test(el.textContent)&&/Kışkırt ile bir öncüye çevir/.test(el.textContent),'Turkish: '+el.textContent); } finally{ VIEW.lang='en'; } });
  eq(trText('Ward or freeze it'),'Kalkan kaldır ya da dondur'); ok(trText('Freeze it or Focus-crit it')!=='Freeze it or Focus-crit it'); ok(trText('Charging: Royal Decree')==='Güç topluyor: Royal Decree');
  const c=bossFight(5); c.abilT=1; const calls=[]; FXL.spy=(k,key)=>calls.push(k+':'+key);
  try{ bossTurn(c); } finally{ FXL.spy=null; }
  ok(c.charging,'charging'); ok(calls.includes('charge:'+c.id),'charge hook fired: '+calls.join()); eq(FXL.q.length,0,'nothing queued with the layer off');
  const calls2=[]; FXL.spy=(k)=>calls2.push(k); try{ bossTurn(c); } finally{ FXL.spy=null; } ok(!calls2.includes('charge'),'not when the move lands');
});

})();

// ===== from 81-foe-kits
// Foe kits, the Undone and Sweep (src/game-kits.js).
(function(){
const {test,ok,eq,near,fix,H,fresh,setLvl,foe,arena,mkMinion,corpse,renderAll,cdx}=window.LOTD_T;
const kf=(base,o)=>foe(Object.assign({base,name:base,hp:1e6,maxHp:1e6,atk:100},o||{}));   /* a foe of a kind, so it carries that kind's kit */
const plan=(e,turn)=>{ S.run.turn=turn; delete e.it; return rollIntent(e); };

test('Kits: every kind of foe has one; a gate never repeats a kit; all sixteen (and the abbey\'s two) are carried; bosses, the rival and secret masters have none',()=>{
  fresh(); eq(KIT_IDS.length,16);
  DUNGEONS.forEach(D=>{ const ks=D.mobs.map(m=>KIT_OF[m[0]]); ok(ks.every(k=>KITS[k]),D.name+': every kind'); eq(new Set(ks).size,ks.length,D.name+': no kit twice'); ok(!KIT_OF[D.boss[0]],'no boss kit'); });
  TW_MOBS.forEach(m=>ok(KITS[KIT_OF[m[0]]],m[0])); Object.values(SIEGE_FOES).forEach(f=>ok(KITS[KIT_OF[f[0]]],f[0]));
  eq(new Set(Object.values(KIT_OF)).size,18,'all sixteen are carried, and the abbey\'s Unwritten and Recitation'); ok(!KIT_IDS.includes('unwritten')&&!KIT_IDS.includes('recite'),'outside the Kit-Reader sixteen');
  ok(Object.keys(KIT_OF).every(n=>allNames().includes(n)||SIEGE_NAMES.includes(n)||BEAST_NAMES.includes(n)),'only real kinds');
  eq(kitOf(kf('Tunnel Rat')),'pack'); eq(kitOf(kf('Tunnel Rat',{boss:true})),null); eq(kitOf(kf('Tunnel Rat',{rival:true})),null); eq(kitOf(kf('Tunnel Rat',{secret:true})),null);
  ok(Object.values(KITS).every(K=>K.name&&K.rule&&K.ans),'names, rules and answers');
});
test('Kits: Shieldbearer shields the most hurt foe every second turn; Banner-bearer stands back and lifts the others',()=>{
  fresh(20); const s=kf('Tannery Brute'), o=kf('Grave Beetle'); arena([s,o],0); o.hp=5e5;
  eq(plan(s,1).k,'atk','odd turns: a blow'); const it=plan(s,2); eq(it.k,'shield'); eq(it.t,o.id,'the most hurt');
  S.run.turn=2; ok(kitAct(s,it)); eq(o.shield,Math.round(s.maxHp*KIT_SHIELD)); for(let i=0;i<5;i++) kitAct(s,it); eq(o.shield,Math.round(o.maxHp*KIT_SHIELD_CAP),'capped');
  fresh(20); const b=kf('Orchard Marshal',{role:'vanguard'}), x=kf('Thorn Troll',{role:'vanguard'}); arena([b,x],4);
  eq(rowOf(b),'b','a banner vanguard stands back'); eq(rowOf(x),'f'); near(kitAtk(x),1+KIT_BANNER,1e-9); eq(kitAtk(b),1,'not for itself');
  eq(kitTaken(x,1000),Math.round(1000*(1-KIT_BANNER))); b.hp=0; eq(kitTaken(x,1000),1000,'gone with the banner');
});
test('Kits: an Ambusher\'s first blow ignores rows for 30% more; a Mana thief drains; a Sapper tears ward twice as fast',()=>{
  fresh(20); const a=kf('Shiv Cutpurse',{role:'striker'}); arena([a],0); const v=mkMinion({lvl:10,role:'vanguard'}), b=mkMinion({lvl:10,role:'mender'});
  let it=plan(a,1); ok(it.amb,'an ambush'); eq(it.t,fxKey(b),'the back-row minion'); near(kitAtk(a,it),KIT_AMBUSH,1e-9);
  b.hp=0; it=plan(a,1); eq(it.t,'p','you, with no minion in the back row'); a.ambU=1; it=plan(a,1); ok(!it.amb,'once a fight');
  S.run.taunt=2; delete a.ambU; it=plan(a,1); eq(it.t,fxKey(v),'Taunt still pulls it'); S.run.taunt=0;
  fresh(20); const t=kf('Warren Bandit',{role:'striker'}); arena([t],0); const P=S.player; P.mana=pMana(); foeOnHit(t,P); eq(P.mana,pMana()-Math.round(pMana()*KIT_THIEF));
  fresh(20); const sp=kf('Cinder Weaver',{atk:100}); arena([sp],2); const P2=S.player; P2.stats.constitution=300; P2.hp=pMax(); P2.shield=500;
  hurtAlly(P2,100); const L=500-P2.shield; P2.shield=500; SAP=true; hurtAlly(P2,100); SAP=false; ok(L>0); eq(500-P2.shield,L*KIT_SAP,'the same blow tears twice the ward'); eq(P2.hp,pMax(),'and none of it gets through');
});
test('Kits: a Gravecaller calls a fallen body back once; a burst body cannot be called; the second death pays nothing',()=>{
  fresh(20); const g=kf('Drowned Priest',{role:'mender'}), d=kf('Skeleton Guard',{hp:100,maxHp:100}); arena([g,d],1); g.hp=g.maxHp;
  d.hp=0; checkDeaths(); ok(d.dead); const k0=S.run.kills, xp0=S.run.pending; const it=plan(g,2); eq(it.k,'call'); eq(it.t,d.id);
  ok(kitAct(g,it)); ok(!d.dead&&d.hp===Math.round(d.maxHp*KIT_CALL),'back at 40%'); ok(d.risen); ok(!S.run.corpses.some(c=>c.id==='c'+d.id),'its body is up');
  d.hp=0; checkDeaths(); eq(S.run.kills,k0,'no second kill'); eq(S.run.pending,xp0,'no second XP'); ok(S.run.corpses.some(c=>c.id==='c'+d.id),'a body again');
  ok(!plan(g,3)||plan(g,3).k!=='call','once a fight');
  fresh(20); const g2=kf('Sap Weaver',{role:'mender'}), d2=kf('Thorn Troll',{hp:100,maxHp:100}); arena([g2,d2],4); d2.hp=0; checkDeaths(); S.run.corpses[0].tried=true; S.run.corpses[0].result='exploded';
  ok(plan(g2,2).k!=='call','a burst body cannot rise'); const t0=T_('gcBane'); g2.hp=0; checkDeaths(); eq(T_('gcBane'),t0+1,'killed before it called');
});
test('Kits: Pack hunter and Frenzy grow; a Bomber bursts on your front row unless frozen or reaped; Thorned bites melee back',()=>{
  fresh(20); const p=kf('Tunnel Rat',{role:'striker'}), o1=kf('Grave Beetle'), o2=kf('Marrow Mite',{role:'mender'}); arena([p,o1,o2],0);
  near(kitAtk(p),1+2*KIT_PACK,1e-9); o2.hp=0; near(kitAtk(p),1+KIT_PACK,1e-9);
  fresh(20); const f=kf('Crypt Ghoul',{role:'striker'}), v=kf('Skeleton Guard',{hp:10}); arena([f,v],1); v.hp=0; checkDeaths(); eq(f.fz,1); near(kitAtk(f),1+KIT_FRENZY,1e-9);
  fresh(20); const bm=kf('Tallow Chandler',{atk:200}); arena([bm,kf('Grave Beetle')],0); const m=mkMinion({lvl:30,role:'vanguard'}), bk=mkMinion({lvl:30,role:'mender'}); m.hp=m.maxHp; const h=m.hp, hb=bk.hp;
  bm.hp=0; checkDeaths(); ok(m.hp<h,'the front row burns'); eq(bk.hp,hb,'the back row does not');
  fresh(20); const bm2=kf('Tallow Chandler',{atk:200}); arena([bm2,kf('Grave Beetle')],0); const m2=mkMinion({lvl:30,role:'vanguard'}); const h2=m2.hp, d0=T_('defused');
  bm2.stun=1; hurtFoe(bm2,2e6); eq(bm2.cd,'preserved'); checkDeaths(); eq(m2.hp,h2,'frozen: no burst'); eq(T_('defused'),d0+1);
  fresh(20); const th=kf('Thorn Troll'); arena([th],4); const mv=mkMinion({lvl:30,role:'vanguard'}), ms=mkMinion({lvl:30,role:'striker'}); const hv=mv.hp, hs=ms.hp;
  ok(/thorns bite back/.test(kitReflect(th,mv,1000))); ok(hv>mv.hp&&hv-mv.hp<=Math.round(1000*KIT_THORN),'up to 15% back'); eq(kitReflect(th,ms,1000),'','strikers are safe'); eq(ms.hp,hs);
});
test('Kits: Bulwark stance braces every other turn (a Sundered foe cannot); a Skirmisher steps back; a Hexer hexes; no kit doubles an affix (and 1 more)',()=>steps(
  ['Bulwark stance braces every other turn (a Sundered foe cannot); a Skirmisher steps back; a Hexer hexes; no kit doubles an affix',()=>{
  fresh(20); const s=kf('Grave Beetle'); arena([s],0); const n=kitNum(s);
  S.run.turn=(2-n%2)%2+2; ok(stanceOn(s),'braced on its turn'); eq(kitTaken(s,1000),500); S.run.turn++; ok(!stanceOn(s)); eq(kitTaken(s,1000),1000,'open the next');
  S.run.turn--; addSt(s,'sundered',2); ok(!stanceOn(s),'Sundered: no stance');
  fresh(20); const k=kf('Ember Herald',{role:'vanguard',hp:1000,maxHp:1000}); arena([k,kf('Throne Guard')],5); eq(rowOf(k),'f'); hurtFoe(k,10,'frost'); eq(rowOf(k),'f');
  k.hp=600; hurtFoe(k,200,'frost'); ok(k.back); eq(rowOf(k),'b','below half: the back row');
  fresh(20); const hx=kf('Tide Acolyte',{role:'mender'}); arena([hx],1); fix(0); foeOnHit(hx,S.player); ok(hasSt(S.player,'hexed'));
  for(let i=0;i<40;i++){ const e=kf('Tide Acolyte'); giveAffixes(e,2); ok(!e.aff.includes('hexing'),'a Hexer is never also Hexing'); const s2=kf('Skeleton Guard'); giveAffixes(s2,2); ok(!s2.aff.includes('shielded')); }
}],
  ['a Marker\'s mark draws every blow that can reach it next turn; Taunt overrides; a Purifier cleanses a stacked foe',()=>{
  fresh(20); const mk=kf('Tooth Collector',{role:'striker'}), s=kf('Nave Stalker',{role:'striker'}); arena([mk,s],3); const a=mkMinion({lvl:10,role:'striker'}), b=mkMinion({lvl:20,role:'vanguard'});
  const it=plan(mk,1); eq(it.k,'mark'); eq(it.t,fxKey(b),'the sturdiest minion'); S.run.turn=1; kitAct(mk,it); eq(S.run.mk.turn,2);
  s.ambU=1; for(let i=0;i<10;i++){ const j=plan(s,2); eq(j.t,fxKey(b),'drawn to the mark'); ok(j.mk); }
  S.run.taunt=2; const j2=plan(s,2); ok(!j2.mk,'Taunt overrides the mark'); S.run.taunt=0;
  fresh(20); const pu=kf('Marrow Mite',{role:'mender'}), o=kf('Grave Beetle'); arena([pu,o],0); addSt(o,'sundered',2); addDot(o,'poison',50,3);
  const c=plan(pu,1); eq(c.k,'cleanse'); eq(c.t,o.id); kitAct(pu,c); ok(!o.dots&&!o.st,'cleansed');
}]
));

test('Kits: a Burrower goes under every third turn, out of reach of single blows, and surfaces 50% harder; Corpse Explosion still finds it (and 1 more)',()=>steps(
  ['a Burrower goes under every third turn, out of reach of single blows, and surfaces 50% harder; Corpse Explosion still finds it',()=>{
  fresh(30); const bw=kf('Coffin Crawler',{role:'striker'}), o=kf('Skeleton Guard'); arena([bw,o],1); S.run.target=bw.id;
  eq(plan(bw,3).k,'burrow'); S.run.turn=3; kitAct(bw,bw.it); ok(bw.burrow); eq(currentTarget(),o,'your target moves to a foe in reach'); setTarget(bw.id); eq(S.run.target,o.id,'cannot pick it');
  const s=plan(bw,4); ok(s.sf); near(kitAtk(bw,s),KIT_SURFACE,1e-9);
  S.player.skills.blast=1; S.player.mana=500; S.run.corpses=[corpse()]; const h=bw.hp; fix(.5); act('sk:blast'); ok(bw.hp<h,'room-wide damage reaches it');
}],
  ['the card shows "Kit ?" until the kind is studied, then the kit and its rule; Known adds its state; Ledgered the answer; intents read the kit',()=>{
  fresh(20); const s=kf('Grave Beetle'); arena([s],0); S.kills={};
  ok(/Kit \?/.test(kitChip(s)),'unknown: '+kitChip(s)); S.kills['Grave Beetle']=KNOW_AT; ok(kitChip(s).includes('Bulwark stance')&&kitChip(s).includes(KITS.stance.rule.slice(0,20)),'studied: '+kitChip(s));
  const tiers=MASTERY.map(t=>t.at); S.kills['Grave Beetle']=tiers[1]; ok(/Braced|Open this turn/.test(kitChip(s)),'Known: its state');
  S.kills['Grave Beetle']=tiers[tiers.length-1]; ok(kitChip(s).includes('Answer: '+KITS.stance.ans),'ledgered: '+kitChip(s));
  const t=kf('Tannery Brute'); S.run.enemies.push(t); s.hp=1; plan(t,2); ok(/Shields/.test(planTxt(t,t.it).txt),'intent: '+JSON.stringify(t.it)+planTxt(t,t.it).txt);
  const h=renderAll('battle'); ok(h.includes('class="kit'),'on the card');
  KIT_IDS.forEach(k=>ok(trText(KITS[k].name)!==KITS[k].name,'Turkish name '+k)); ok(trText('Kit ?')!=='Kit ?','tr kit');
  ok(CODEX.some(c=>c[0]==='kits')); const c=codexSection('kits'); KIT_IDS.forEach(k=>ok(c.includes(KITS[k].name)));
}]
));

test('Undone: a weakness kill leaves an Undone body that rises with the trait and an echo of its kind\'s kit',()=>{
  fresh(30); const e=kf('Tunnel Rat',{hp:100,maxHp:100}); arena([e,kf('Grave Beetle')],0);   /* the Rat Warren is weak to fire */
  hurtFoe(e,500,'fire'); eq(e.cd,'undone'); checkDeaths(); const c=S.run.corpses.find(x=>x.id==='c'+e.id); eq(c.cd,'undone'); eq(condRaise(c),CORPSE_CONDS.undone.raise);
  const e2=kf('Grave Beetle',{hp:100,maxHp:100}); S.run.enemies.push(e2); hurtFoe(e2,500,'phys'); ok(e2.cd!=='undone','no weakness, no Undone');
  ok(DEATH_TRAITS.includes('undone')&&TRAITS.undone);
  const m=mkMinion({lvl:20,kind:'Tunnel Rat',traits:['undone'],rankI:0}); eq(echoOf(m),'pack'); mkMinion({lvl:20,rankI:0}); mkMinion({lvl:20,rankI:0});
  near(echoDmg(m,null),1+ECHO.pack*2,1e-9);
  const b=mkMinion({lvl:20,kind:'Pyre Witch',traits:['undone'],role:'mender'}); near(echoDmg(m,null),(1+ECHO.pack*3)*(1+ECHO.banner),1e-9,'a Banner echo lifts the others');
  const w=mkMinion({lvl:20,kind:'Warren Bandit',traits:['undone']}); near(echoDmg(w,null),1+ECHO.banner,1e-9,'a thief echo adds no damage'); { const t=foe({hp:1e6}); S.player.mana=0; echoHit(w,t); eq(S.player.mana,ECHO.thief,'a thief echo gives mana'); }
  const st=mkMinion({lvl:20,kind:'Grave Beetle',traits:['undone']}); S.run.turn=2; eq(echoDr(st,1000),700); S.run.turn=3; eq(echoDr(st,1000),1000);
  const gc=mkMinion({lvl:20,kind:'Drowned Priest',traits:['undone']}); const v=mkMinion({lvl:20}); v.hp=0; ok(echoCall(v)); eq(v.hp,Math.round(v.maxHp*ECHO.call)); v.hp=0; ok(!echoCall(v),'once a room');
  ok(/Echo: /.test(renderAll('battle')),'the minion card names its echo (the small card in its title)'); ok(trText('Undone')!=='Undone');
});
test('Sweep: offered on an outgrown, Normal, uncursed gate cleared 5 times; pays the run at 80% kill XP; a secret master stops it',()=>{
  fresh(); setLvl(40); S.ti=S.ti||{}; S.ti.clr={0:1}; S.watches=WATCHES; ok(!sweepOk(0),'not cleared often enough'); S.ti.clrN0=SWEEP_CLEARS; S.mod={day:S.day,gi:-1,id:null}; ok(sweepOk(0));
  S.heat={0:1}; ok(!sweepOk(0),'Normal only'); S.heat={}; setLvl(gateRec(0)+SWEEP_LV-1); ok(!sweepOk(0),'not far enough above'); setLvl(40);
  ui.tab='gates'; ok(/data-a="sweep" data-k="0"/.test(renderAll('gates')),'the gate card offers it');
  const w0=S.watches, xp0=S.player.xp, k0=S.quest.kills, sw0=T_('sweeps'), roll0=secretRoll; secretRoll=()=>false;
  ok(sweep(0)); eq(S.watches,w0-1,'one watch'); eq(S.mode,'raise'); ok(S.run.cleared&&S.run.sweep); ok(S.run.kills>0); ok(S.quest.kills>k0,'quest progress'); eq(S.run.corpses.length,0,'nothing to raise'); eq(T_('sweeps'),sw0+1);
  ok(/Swept/.test(renderAll('swept'))); returnTown(); ok(!(S.rec&&S.rec.fast&&S.rec.fast[0]),'no fastest-clear record');
  const e=kf('Tunnel Rat',{lvl:10,rankI:0}); S.run={sweep:1}; const a=killXp(e); S.run={}; const b=killXp(e); S.run=null; near(a/b,SWEEP_XP,.02,'80% kill XP');
  fresh(); setLvl(40); S.ti={clr:{0:1},clrN0:SWEEP_CLEARS}; S.mod={day:S.day,gi:-1,id:null}; S.watches=WATCHES; secretRoll=()=>true; ok(sweep(0)); eq(S.mode,'battle','stopped at the master'); ok(S.run.enemies.some(x=>x.secret)); ok(!S.run.sweep,'fought as usual');
  secretRoll=roll0;   /* put the real roll back: later tests (the playthrough) need it */
  ok(trText('Sweep')!=='Sweep');
});

})();

// ===== from 82-boss-kits
// Boss kits: move sets, second-phase twists and hazards for the gate bosses, the rival and the Inquisitor Captain (src/game-boss-kits.js).
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,mkMinion,bossFight,renderAll}=window.LOTD_T;
const big=()=>{ const P=S.player; P.stats.constitution=3000; P.hp=pMax(); return P; };
const toPhase2=b=>{ b.hp=Math.floor(b.maxHp*.4); checkPhase(); return b; };
const knownAt=n=>{ const t=MASTERY[1]; S.kills[n]=t.bossAt||t.at; };

test('Boss kits: every gate boss and the Captain carry two or three moves, a twist and a personal resistance; the kits-off switch keeps one move (and 1 more)',()=>steps(
  ['every gate boss and the Captain carry two or three moves, a twist and a personal resistance; the kits-off switch keeps one move',()=>{
  fresh(30);
  DUNGEONS.slice(0,GATE_N).forEach((D,di)=>{ const K=BOSS_KIT[D.boss[0]]; ok(K&&K.moves.length>=2&&K.moves.length<=3,D.name); ok(K.moves.every(m=>BOSS_ABIL[m]),'known moves'); ok(TWISTS[K.twist],'a twist'); if(K.hazard) ok(HAZARDS[K.hazard]);
    const b=bossFight(di); eq(JSON.stringify(b.kit),JSON.stringify(K.moves)); eq(b.abil,K.moves[0]); for(const t in K.res) ok(foeRes(b,t)!==placeRes()[t]||0,'its own resistance '+t); });
  const b=bossFight(2); eq(foeRes(b,'fire'),Math.min(FOE_RES_MAX,(placeRes().fire||0)+.5));
  const c=siegeFoe('vanguard',20,5,true,false); eq(JSON.stringify(c.kit),JSON.stringify(['decree','purge','rally']));
  BOSS_KITS_ON=false; const o=bossFight(3); ok(!o.kit&&o.abil==='hymn'); BOSS_KITS_ON=true;
}],
  ['moves come in rotation, each at its own pace; the card names the next move, and from Known the one after',()=>{
  fresh(30); const b=bossFight(1), P=big(); mkMinion({lvl:20,role:'striker'}); const seen=[];
  for(let i=0;i<30&&seen.length<4;i++){ const mv=b.abil; if(bossTurn(b)&&!b.charging) seen.push(mv); }
  eq(seen.slice(0,3).join(),'bonewall,lock,bash'); eq(seen[3],'bonewall','and around again');
  ui.tab='gates'; let h=renderAll('battle'); ok(h.includes('Next: '+BOSS_ABIL[b.abil].name)); ok(!h.includes(' &rarr; '),'Unknown: the next move only');
  knownAt(b.base); h=renderAll('battle'); ok(h.includes('Next: '+BOSS_ABIL[b.abil].name+' &rarr; ')||h.includes('Next: '+BOSS_ABIL[b.abil].name+' → '),'Known: the rotation');
  eq(JSON.stringify(bossNext(b)),JSON.stringify(b.kit.slice(b.kitIx).concat(b.kit.slice(0,b.kitIx))));
}]
));

test('Boss kits: Gnaw bleeds, Shield Bash sunders, Burning Ground burns the front row, Ember Lance and Called Shot find the back row',()=>{
  fresh(30); let b=bossFight(0); const P=big(); const v=mkMinion({lvl:20,role:'vanguard'}), m=mkMinion({lvl:20,role:'mender'}); fix(.5);
  fireAbility(b,'gnaw'); ok(v.hp<v.maxHp&&v.dots&&v.dots.bleed,'the front row bleeds'); eq(P.hp,pMax());
  fresh(30); b=bossFight(1); big(); const v2=mkMinion({lvl:20,role:'vanguard'}); fireAbility(b,'bash'); ok(hasSt(v2,'sundered'));
  fresh(30); b=bossFight(2); const P2=big(); const f=mkMinion({lvl:20,role:'vanguard'}), bk=mkMinion({lvl:20,role:'mender'}); fireAbility(b,'burnground'); ok(f.dots&&f.dots.burn&&f.dots.burn.t===3); ok(!(bk.dots&&bk.dots.burn),'the back row does not burn');
  const h=bk.hp; fireAbility(b,'lance'); ok(bk.hp<h,'the lance finds the back-row minion'); bk.hp=0; const ph=P2.hp; fireAbility(b,'lance'); ok(P2.hp<ph,'no minion behind: you');
  eq(chargeInfo({charging:true,hp:1,move:'lance'}).hint,'Ward or freeze it');
});
test('Boss kits: Keymaster\'s Lock takes a minion out of the fight for two turns; Iron Thorns roots and rots one; locked minions draw no blows (and 1 more)',()=>steps(
  ['Keymaster\'s Lock takes a minion out of the fight for two turns; Iron Thorns roots and rots one; locked minions draw no blows',()=>{
  fresh(30); const b=bossFight(1); big(); const m=mkMinion({lvl:30,role:'striker'}), w=mkMinion({lvl:5,role:'vanguard'}); m.atk=w.atk*10;
  const t0=S.run.turn; fireAbility(b,'lock'); eq(m.lock,t0+3); S.run.turn=t0+1; ok(lockedNow(m)&&!hittable(m),'locked');
  const a=foe({hp:1e6,maxHp:1e6,atk:10,role:'striker'}); S.run.enemies.push(a); for(let i=0;i<20;i++){ delete a.it; rollIntent(a); ok(a.it.t!==fxKey(m),'never aimed at the locked minion'); }
  S.run.turn=t0+3; ok(!lockedNow(m)&&hittable(m),'back after two turns');
  const o=bossFight(4); big(); const r=mkMinion({lvl:30,role:'striker'}); r.atk=1e5; fireAbility(o,'ironthorns'); ok(r.root>S.run.turn&&r.dots&&r.dots.poison); S.run.turn++; ok(lockedNow(r)&&hittable(r),'rooted: it cannot act but can be hit');
  clearAll(r); ok(r.root==null,'gone when the room ends');
}],
  ['Tithe of Teeth drains mana and mends; Bite of Faith hexes; Graft drinks a seedling (and is skipped without one); Court Summons calls Throne Guards',()=>{
  fresh(30); let b=bossFight(3); const P=big(); P.mana=pMana(); b.hp=b.maxHp/2; const hb=b.hp; fireAbility(b,'tithe'); eq(P.mana,pMana()-Math.round(pMana()*.2)); ok(b.hp>hb);
  const m=mkMinion({lvl:20,role:'striker'}); fireAbility(b,'bite'); ok(hasSt(m,'hexed'));
  b=bossFight(4); fireAbility(b,'seedfall'); const s=S.run.enemies.find(x=>x!==b); ok(s&&s.seed!=null,'a seedling'); b.hp=b.maxHp/2; const h2=b.hp; fireAbility(b,'graft'); ok(!S.run.enemies.includes(s),'drunk'); ok(b.hp>h2);
  b.kitIx=1; b.abil='ironthorns'; nextMove(b); eq(b.abil,'seedfall','no seedling: Graft is skipped');
  b=bossFight(5); fireAbility(b,'summons'); const g=S.run.enemies.filter(x=>x!==b); eq(g.length,2); ok(g.every(x=>x.base==='Throne Guard'&&kitOf(x)==='shield'));
}]
));

test('Boss kits: the Edict of Ash names a minion and executes it unless Guard or Taunt puts another vanguard under it; freezing breaks it',()=>{
  fresh(30); let b=bossFight(5); big(); let m=mkMinion({lvl:30,role:'striker'}); m.atk=1e6; mkMinion({lvl:10,role:'mender'});
  b.kitIx=2; b.abil='edict'; b.abilT=1; ok(bossTurn(b)); ok(b.charging); eq(b.edictT,fxKey(m),'the strongest is named'); ok(/is named/.test(chargeInfo(b).hint)); ok(chargeInfo(b).ans.includes('guard'));
  ok(bossTurn(b)); eq(m.hp,0,'executed'); ok(!b.edictT); eq(b.abil,'decree','the rotation goes on');
  b=bossFight(5); big(); m=mkMinion({lvl:30,role:'striker'}); m.atk=1e6; const v=mkMinion({lvl:30,role:'vanguard'}); v.hp=v.maxHp=1e9; S.run.taunt=2;
  b.edictT=fxKey(m); fireAbility(b,'edict'); ok(m.hp>0,'Taunt: a vanguard takes it'); ok(v.hp<1e9); S.run.taunt=0;
  b.edictT=fxKey(m); S.run.guard=S.run.turn; fireAbility(b,'edict'); ok(m.hp>0,'Guard: the vanguard takes it'); ok(S.run.guard==null);
  b.kitIx=2; b.abil='edict'; b.abilT=1; bossTurn(b); ok(b.charging); b.stun=1; act('strike'); ok(!b.charging&&m.hp>0,'frozen: the Edict is broken');
});
test('Boss kits: each gate boss\'s second phase has its own twist instead of Sundering Blow',()=>{
  fresh(30); setLvl(30);
  let b=bossFight(0); bossTwist(b); eq(b.twist,'crown'); fireAbility(b,'swarm'); const adds=S.run.enemies.filter(x=>x!==b); eq(adds.length,3,'three answer'); ok(adds.every(a=>kitOf(a)==='pack'),'Pack hunters');
  b=bossFight(1); big(); toPhase2(b); eq(b.twist,'watch'); eq(sigMove(b),b.abil,'no Sundering Blow'); b.abilT=1; bossTurn(b); ok(b.move!=='sunder');
  const m=mkMinion({lvl:30,role:'vanguard'}); m.hp=m.maxHp=1e6; const x=foe({hp:100}); x.shield=50; S.run.enemies.push(x); HITTER=m; hurtFoe(b,1000); HITTER=null; ok(m.hp<1e6,'the Last Watch bites back');
  x.shield=0; b.shield=0; m.hp=1e6; HITTER=m; hurtFoe(b,1000); HITTER=null; eq(m.hp,1e6,'with no shield standing it does not');
  b=bossFight(2); toPhase2(b); eq(b.imm,'fire'); eq(foeRes(b,'fire'),1); const h=b.hp; hurtFoe(b,5000,'fire'); eq(h-b.hp,1,'immune to fire'); eq(b.kit.filter(k=>k==='cinder').length,2,'Cinder Wave every second move');
  b=bossFight(3); toPhase2(b); const a=foe({hp:1e6}); S.run.enemies.push(a); bossRoomTurn(); ok(!hasSt(a,'hasted')); S.run.silence=2; bossRoomTurn(); ok(hasSt(a,'hasted'),'silenced: its adds are Hasted');
  b=bossFight(4); toPhase2(b); fireAbility(b,'seedfall'); const s=S.run.enemies.find(o=>o!==b&&o.seed!=null); ok(s); S.run.turn+=2; bossRoomTurn(); eq(s.base,'Thorn Troll','Bloom'); ok(s.seed==null);
  b=bossFight(5); const P=big(); toPhase2(b); eq(b.twist,'book'); const seq=[]; b.mvN=0; for(let i=0;i<6;i++){ nextMove(b); seq.push(b.abil); } eq(seq.filter(v=>v==='mirror').length,2,'every third move');
  S.run.lastSk=null; let hp=P.hp; mirrorLands(b); ok(P.hp<hp,'nothing to copy: a Royal Decree');
  P.hp=pMax(); S.run.lastSk='spear'; hp=P.hp; mirrorLands(b); ok(P.hp<hp); S.run.lastSk='curse'; mirrorLands(b); ok(hasSt(P,'sundered'));
});
test('Boss kits: hazards rule the room while their boss stands: Smoke weakens Bone Ward, the Echoing nave doubles the first skill, Roots bite the back row',()=>{
  fresh(30); let b=bossFight(2); eq(smokeK(),BK_SMOKE); b.hp=0; eq(smokeK(),1,'only while it stands');
  b=bossFight(3); const s=SKILL.spear; eq(skCost(s),s.cost*2); S.run.naveU=1; eq(skCost(s),s.cost,'only the first skill');
  b=bossFight(4); const bk=mkMinion({lvl:20,role:'mender'}), fr=mkMinion({lvl:20,role:'vanguard'}); bossEndTurn(); ok(bk.hp<bk.maxHp,'the back row'); eq(fr.hp,fr.maxHp,'not the front');
  BOSS_KITS_ON=false; b=bossFight(4); const bk2=mkMinion({lvl:20,role:'mender'}); bossEndTurn(); eq(bk2.hp,bk2.maxHp,'kits off: no hazard'); BOSS_KITS_ON=true;
});
test('Boss kits: the rival\'s second move comes from the bodies they stole, and the warning names it; the Captain purges and rallies (and 1 more)',()=>steps(
  ['the rival\'s second move comes from the bodies they stole, and the warning names it; the Captain purges and rallies',()=>{
  fresh(30); S.rival=Object.assign(rivalDef(),{name:'Vex',met:1,stash:[{role:'mender'},{role:'mender'},{role:'vanguard'}]});
  eq(rivalKitMove(),'mender'); eq(rivalKitName(),BOSS_ABIL.blackmass.name); arena([foe()],2); const r=makeRival(2,20); eq(JSON.stringify(r.kit),JSON.stringify([RIVAL_ABIL,'blackmass']));
  S.rival.stash=[]; ok(!makeRival(2,20).kit,'no bodies: the old single move');
  const R=foe({hp:1e6,maxHp:1e6,atk:100}), f1=foe({hp:50,maxHp:100}); arena([R,f1],2); fireKitMove(R,'blackmass'); eq(f1.hp,65); fireKitMove(R,'rampart'); eq(f1.shield,20); eq(R.shield||0,0,'not itself');
  const P=big(); const low=mkMinion({lvl:20,role:'striker'}); low.hp=Math.floor(low.maxHp*.2); fireKitMove(R,'harvest'); eq(low.hp,0,'harvested');
  const c=siegeFoe('vanguard',20,5,true,false), mil=foe({atk:100}); arena([c,mil],5); const ev=mkMinion({lvl:30,role:'vanguard',stage:2}); ev.mw=50; fireKitMove(c,'purge'); ok(hasSt(ev,'hexed')&&hasSt(ev,'sundered')); ok(!ev.mw,'Bone Shields crumble');
  const a0=mil.atk; fireKitMove(c,'rally'); eq(mil.atk,Math.round(a0*BK_RALLY)); fireKitMove(c,'rally'); eq(mil.atk,Math.round(a0*BK_RALLY),'once each');
}],
  ['the boss door, the Codex and Turkish carry every move, twist and hazard',()=>{
  fresh(30); const c=codexSection('bosses'); Object.values(BOSS_ABIL).forEach(A=>ok(c.includes(A.name),A.name)); Object.values(TWISTS).concat(Object.values(HAZARDS)).forEach(T=>ok(c.includes(T.name),T.name));
  VIEW.lang='tr'; Object.values(BOSS_ABIL).concat(Object.values(TWISTS),Object.values(HAZARDS)).forEach(A=>ok(trText(A.desc)!==A.desc,'Turkish: '+A.desc.slice(0,40)));
  Object.values(TWISTS).concat(Object.values(HAZARDS)).forEach(T=>ok(trText(T.name)!==T.name,T.name)); VIEW.lang='en';
  ok(bossKitTxt('The Ember Knight').includes('Hazard: Smoke'));
}]
));

})();

// ===== from 83-masters-wardens
// Boss kits, part two: secret masters and Tower wardens (src/game-boss-kits.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const big=()=>{ const P=S.player; P.stats.constitution=3000; P.hp=pMax(); return P; };
const master=di=>{ setLvl(40); arena([foe()],di); const e=makeSecret(di,30); e.hp=e.maxHp=1e7; S.run.enemies=[e]; return e; };
const warden=f=>{ setLvl(60); arena([foe()],5); const e=makeTowerEnemy(f,true); e.hp=e.maxHp=1e7; S.run.tw=f; S.run.enemies=[e]; return e; };

test('Masters and wardens: each secret master has its own kit and a rule that wakes at half HP; wardens carry their signature beside a gate move; Abaddon carries all; abyssal wardens two',()=>{
  fresh(40);
  SECRET.forEach((B,di)=>{ const e=master(di), K=BOSS_KIT[B.name]; ok(K&&HALVES[K.half],B.name); eq(JSON.stringify(e.kit),JSON.stringify(K.moves)); ok(e.phase2,'enters in phase two'); ok(!e.half);
    e.hp=e.maxHp*.4; bossRoomTurn(); eq(e.half,K.half,'at half HP'); });
  for(let i=0;i<9;i++){ const f=(i+1)*10, k=wardenKit(f); eq(k[0],WARDEN_SIG[i]); eq(k[1],GATE_ABIL[i%6]); }
  eq(wardenKit(100).length,10); ok(wardenKit(100).includes('otherhalf')); const a=wardenKit(130); eq(a.filter(m=>WARDEN_SIG.includes(m)).length,2,'abyssal: two signatures');
  const w=warden(20); eq(w.abil,'moth'); BOSS_KITS_ON=false; const o=warden(20); ok(!o.kit); BOSS_KITS_ON=true;
});
test('Masters: the Matriarch broods mites that burst into poison and feeds on them; the Abbot\'s tide floods unless frozen; the Wyrm is fire-immune and molten',()=>{
  fresh(40); let e=master(0); const P=big(); const m=mkMinion({lvl:30,role:'vanguard'}); fireAbility(e,'brood'); const mi=S.run.enemies.filter(x=>x.mite); eq(mi.length,2);
  addDot(e,'poison',100,3); ok(!(e.dots&&e.dots.poison),'immune to poison');
  e.half='swarm'; const a0=e.atk; mi[0].hp=0; checkDeaths(); ok(m.dots&&m.dots.poison,'the mite bursts'); eq(e.atk,Math.round(a0*1.05),'the swarm remembers');
  e.hp=e.maxHp/2; const h=e.hp; fireAbility(e,'feed'); ok(e.hp>h); ok(!S.run.enemies.includes(mi[1]),'eaten');
  e=master(1); big(); const v=mkMinion({lvl:30,role:'vanguard'}); v.hp=v.maxHp; for(let i=0;i<4;i++) bossRoomTurn(); eq(e.tide,4); e.stun=1; bossRoomTurn(); eq(e.tide,0,'a freeze resets it'); delete e.stun;
  for(let i=0;i<5;i++) bossRoomTurn(); eq(e.tide,0,'flooded'); ok(v.hp<v.maxHp);
  ok(/Tide/.test(bossRotChip(e)));
  e=master(2); eq(foeRes(e,'fire'),1); const mv=mkMinion({lvl:30,role:'vanguard'}); mv.hp=mv.maxHp=1e6; fireAbility(e,'molten'); HITTER=mv; hurtFoe(e,1000); HITTER=null; ok(mv.hp<1e6,'molten scales burn back');
  const back=mkMinion({lvl:30,role:'mender'}); const hb=back.hp; fireAbility(e,'tail'); ok(back.hp<hb);
});
test('Masters: the Choir binds and swells; the Rootking regrows unless it rots, and hardens; the Nameless Sovereign unwrites traits',()=>{
  fresh(40); let e=master(3); const P=big(); fireAbility(e,'verse'); ok(S.run.silence>0); eq(e.verses,1); const h=P.hp; fireAbility(e,'crescendo'); ok(P.hp<h);
  fireAbility(e,'echoes'); eq(S.run.enemies.filter(x=>x.base==='Hollow Chorister').length,2);
  e=master(4); e.hp=e.maxHp/2; let x=e.hp; bossRoomTurn(); ok(e.hp>x,'regrows'); addDot(e,'poison',10,3); x=e.hp; bossRoomTurn(); eq(e.hp,x,'not while it rots');
  fireAbility(e,'heartwood'); const y=e.hp; hurtFoe(e,1000); ok(y-e.hp<=Math.round(1000*(1-foeRes(e,'phys'))*.5)+1,'heartwood halves');
  const m1=mkMinion({lvl:30,role:'striker'}), m2=mkMinion({lvl:30,role:'striker'}); fireAbility(e,'spread'); ok(lockedNow(m1)||m1.root>S.run.turn); ok(m2.root>S.run.turn);
  e=master(5); big(); const t=mkMinion({lvl:30,role:'striker',traits:['vicious']}); t.atk=1e6; ok(hasTrait(t,'vicious')); fireAbility(e,'unwrite'); ok(!hasTrait(t,'vicious'),'forgotten'); clearAll(t); ok(hasTrait(t,'vicious'),'back after the fight');
  const p0=P.hp; fireAbility(e,'nothing'); ok(P.hp<p0);
});
test('Wardens: Three Heads, Moth Light, Confession until you ward, Swarm Cloud, Dirge, Chain, the Block, Infernal Bargain, Halo and the Other Half',()=>{
  fresh(60); let w=warden(10); const P=big(); fix(.5); const h0=P.hp; fireAbility(w,'heads'); ok(w.sigU,'its signature is seen');
  w=warden(20); const b=mkMinion({lvl:30,role:'mender'}); eq(rowOf(b),'b'); fireAbility(w,'moth'); eq(rowOf(b),'f','pulled forward'); clearAll(b); eq(rowOf(b),'b','back after the fight');
  w=warden(30); big(); fireAbility(w,'confess'); ok(S.run.conf); const d=hurtAlly(S.player,100); ok(d>=Math.round(100*BK_CONFESS)-50||d>0); S.player.mana=100; act('ward'); ok(!S.run.conf,'Bone Ward ends it');
  w=warden(40); fireAbility(w,'cloud'); ok(S.run.cloud>S.run.turn);
  w=warden(50); const v=mkMinion({lvl:30,role:'vanguard'}); fireAbility(w,'dirge'); addDot(v,'bleed',10,2); const hv=v.hp; tickDots(); eq(hv-v.hp,20,'wounds bleed twice as fast');
  w=warden(60); big(); const c=mkMinion({lvl:30,role:'striker'}); c.atk=1e6; c.hp=c.maxHp=1e6; fireAbility(w,'chain'); eq(w.chainT,fxKey(c)); hurtFoe(w,10000); ok(c.hp<1e6,'shared');
  w=warden(70); big(); const lo=mkMinion({lvl:30,role:'striker'}); lo.hp=Math.floor(lo.maxHp*.3); w.abil='block'; w.kitIx=0; w.abilT=1; bossTurn(w); ok(w.charging); eq(w.blockT,fxKey(lo)); bossTurn(w); eq(lo.hp,0,'executed under 40%');
  w=warden(80); fireAbility(w,'bargain'); w.hp=w.maxHp/2; let x=w.hp; S.run.turn=5; bossRoomTurn(); ok(w.hp>x,'mends'); x=w.hp; w.frostT=5; bossRoomTurn(); eq(w.hp,x,'not after frost');
  w=warden(90); big(); fireAbility(w,'halo'); const ph=S.player.hp; SKILLHIT=1; hurtFoe(w,10000); SKILLHIT=null; ok(S.player.hp<ph,'the Halo burns you');
  w=warden(100); S.run.souls=3; w.hp=w.maxHp/2; x=w.hp; fireAbility(w,'otherhalf'); eq(S.run.souls,0); ok(w.hp>x);
});
test('Boss titles: a gate boss beaten through its twist without a minion falling, and Ten Faces for every warden whose signature you saw',()=>{
  fresh(30); arena([foe()],2); const b=makeEnemy(2,20,true); b.hp=b.maxHp=1000; S.run.enemies=[b]; const m=mkMinion({lvl:20,role:'vanguard'});
  b.hp=400; checkPhase(); eq(b.twist,'burn'); eq(b.p2d,0); const t0=T_('ub_2'); b.hp=0; checkDeaths(); eq(T_('ub_2'),t0+1);
  fresh(30); arena([foe()],2); const c=makeEnemy(2,20,true); c.hp=c.maxHp=1000; S.run.enemies=[c]; const m2=mkMinion({lvl:20,role:'vanguard'}); c.hp=400; checkPhase(); m2.hp=0; c.hp=0; checkDeaths(); eq(T_('ub_2'),0,'a minion fell');
  fresh(60); const w=warden(30); w.sigU=1; w.hp=0; checkDeaths(); eq(T_('tf_2'),1); const w2=warden(40); w2.hp=0; checkDeaths(); eq(T_('tf_3')||0,0,'its signature unseen');
  ok(TITLES.some(t=>t.id==='b_ten')&&TITLES.some(t=>t.id==='b_ub5'));
});
test('Masters and wardens: the card shows their state; the Codex lists their kits; Turkish covers them',()=>{
  fresh(40); const e=master(2); fireAbility(e,'molten'); ok(/Molten/.test(bossRotChip(e))); e.half='wyrm'; ok(bossRotChip(e).includes(HALVES.wyrm.name));
  S.kills[SECRET[2].name]=1; const c=codexSection('bosses'); ok(c.includes('Breath Line')); Object.values(HALVES).forEach(H=>ok(c.includes(H.name)));
  VIEW.lang='tr'; Object.values(HALVES).forEach(H=>{ ok(trText(H.name)!==H.name,H.name); ok(trText(H.desc)!==H.desc,H.desc); }); WARDEN_SIG.concat(['otherhalf','brood','plague','feed','drown','litany','breath','molten','tail','verse','crescendo','echoes','spread','heartwood','unwrite','nothing']).forEach(m=>ok(trText(BOSS_ABIL[m].desc)!==BOSS_ABIL[m].desc,m)); VIEW.lang='en';
});
})();

// ===== from 98-top-fights
// Fights one action can't skip, R39 (src/game-fights.js): the phase gate, siege ranks and banners, the Purge's two gates,
// a Brutal court, the crypt's initiative and the Pit turn by turn.
(function(){
const {test,ok,eq,near,fix,fresh,mkMinion,bossFight,foe,arena}=window.LOTD_T;
const town=(lv)=>{ fresh(lv||40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build={crypt:1,forge:1}; S.mode='town'; S.run=null; S.watches=WATCHES; S.dread=30; siegeTick(); return S.siege; };
const night=t=>{ const g=sg(); if(t>1) g.tier=t; S.siege.next=S.day; S.watches=0; endDay(); };
test('Top fights: a siege wave from tier 3 comes in two ranks; the second arrives on turn 2 whatever became of the first (and 1 more)',()=>steps(
  ['a siege wave from tier 3 comes in two ranks; the second arrives on turn 2 whatever became of the first',()=>{
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r=S.run; ok(r.rank2&&r.rank2.length>=1); ok(r.enemies.every(e=>e.rk===1)&&r.rank2.every(e=>e.rk===2)); ok(r.enemies.every(RANK_FRONT));
  const n2=r.rank2.length, w=r.room; r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); eq(r.room,w,'the wave is not over'); eq(liveFoes().length,n2,'the second rank is here'); ok(!r.rank2);
  r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); ok(r.room>w||S.mode!=='battle','now it is');
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r2=S.run; r2.turn=1; rankTurn(r2); ok(r2.rank2,'not yet on turn 1'); r2.turn=2; rankTurn(r2); ok(!r2.rank2,'turn 2 brings it');
  town(40); mkMinion({lvl:40}); night(2); beginSiege(); ok(!S.run.rank2,'tier 2 is one rank');
  RANKS_ON=false; try{ town(40); mkMinion({lvl:40}); night(3); beginSiege(); ok(!S.run.rank2); } finally { RANKS_ON=true; }
}],
  ['the phase gate holds a Brutal boss at its line until it acts; the twist shows; overkill is lost; not on Normal or Hard',()=>{
  const b=bossFight(1,30); b.hp=b.maxHp=10000; S.run.heat=2; ok(pgOn(b)); const L=Math.floor(b.maxHp*phaseAt());
  hurtFoe(b,99999,'phys'); eq(b.hp,L,'held at the line'); ok(b.pgate); hurtFoe(b,5000,'phys'); eq(b.hp,L,'nothing more this action'); checkPhase(); ok(b.phase2,'its twist shows');
  pgLift(b); hurtFoe(b,1000,'phys'); eq(b.hp,L-1000,'it acted: damage flows'); ok(T_('pgate')>=1);
  const c=bossFight(1,30); c.hp=c.maxHp=10000; S.run.heat=1; ok(!pgOn(c)); hurtFoe(c,99999,'phys'); ok(c.hp<=0,'Hard: no gate');
  PGATE_ON=false; try{ const d=bossFight(1,30); d.hp=d.maxHp=10000; S.run.heat=2; hurtFoe(d,99999,'phys'); ok(d.hp<=0); } finally { PGATE_ON=true; }
}]
));

test('Top fights: the Purge is three waves of two ranks; the Grand Inquisitor holds at 66% and 33%, the second his Last Rite on the current rank (and 1 more)',()=>steps(
  ['the Purge is three waves of two ranks; the Grand Inquisitor holds at 66% and 33%, the second his Last Rite on the current rank',()=>{
  town(40); mkMinion({lvl:40}); sg().pd=1; night(5); beginSiege(); const r=S.run; ok(r.purge); eq(r.rooms,PURGE_WAVES);
  while(r.room<r.rooms-1){ for(let i=0;i<3&&S.run&&r.room===r.room;i++){ const w=r.room; const more=!!(r.rank2&&r.rank2.length); r.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); if(!more||r.room!==w) break; } }
  const G=r.enemies.concat(r.rank2||[]).find(e=>e.boss); eq(G.base,'The Grand Inquisitor'); ok(G.gi); eq(G.pgAt,GI_GATES[0]); G.hp=G.maxHp=100000;
  hurtFoe(G,1e7,'phys'); eq(G.hp,Math.floor(G.maxHp*GI_GATES[0])); checkPhase(); ok(G.phase2); pgLift(G);
  const o=r.enemies.find(e=>e!==G&&e.hp>0); if(o) o.hp=Math.round(o.maxHp/2); const oh=o?o.hp:0;
  hurtFoe(G,1e7,'phys'); eq(G.hp,Math.floor(G.maxHp*GI_GATES[1]),'the second gate'); ok(G.lr); if(o) ok(o.hp>oh,'the Last Rite mends the rank');
  pgLift(G); hurtFoe(G,1e7,'phys'); ok(G.hp<=0||G.martyrU,'then it can fall');
}],
  ['a Relic Bearer\'s banner keeps its rank from the first lethal blow while it stands',()=>{
  town(40); mkMinion({lvl:40}); night(3); beginSiege(); const r=S.run; const f=r.enemies[0]; const rb=Object.assign(foe({hp:100}),{base:'Relic Bearer',name:'Relic Bearer',rk:f.rk}); r.enemies.push(rb);
  f.hp=50; hurtFoe(f,1000,'phys'); eq(f.hp,1,'held at 1 HP'); ok(f.bnU); hurtFoe(f,1000,'phys'); ok(f.hp<=0,'once each');
  const g=r.enemies.find(e=>e!==f&&e!==rb&&e.hp>0&&!e.boss)||Object.assign(foe({hp:100}),{rk:f.rk}); if(!r.enemies.includes(g)) r.enemies.push(g); rb.hp=0; g.hp=50; hurtFoe(g,1000,'phys'); ok(g.hp<=0,'the banner falls with its bearer');
}]
));

test('Top fights: in the crypt the posts strike first in a vault, on the stairs and where they outrank the band (and 1 more)',()=>steps(
  ['in the crypt the posts strike first in a vault, on the stairs and where they outrank the band',()=>{
  fresh(20); const P=[{lvl:10,hp:1}], B=[{lvl:5,hp:1}], B2=[{lvl:30,hp:1}];
  ok(crInit({t:'vault'},P,B2)); ok(crInit({t:'stair'},P,B2)); ok(crInit({t:'hall'},P,B),'they outrank the band'); ok(!crInit({t:'hall'},P,B2),'the band outranks them');
  RANKS_ON=false; try{ ok(!crInit({t:'hall'},P,B)); ok(crInit({t:'vault'},P,B2)); } finally { RANKS_ON=true; }
}],
  ['a Pit bout turn by turn gives the bout at once for the same orders, and settles when it ends',()=>{
  fresh(30); S.mode='town'; S.build=Object.assign({},S.build,{yard:PIT_YARD}); S.ti=S.ti||{}; S.ti.rivalWins=1; const m=mkMinion({lvl:30,role:'vanguard',name:'Skeleton Guard',kind:'Skeleton Guard',rankI:1});
  const a=pitSim(pitMine([m.uid]),pitChamp(0),'guard',77), b=pitSim(pitMine([m.uid]),pitChamp(0),['guard'],77); eq(JSON.stringify(a.log),JSON.stringify(b.log),'one order or one a turn');
  const c=pitSim(pitMine([m.uid]),pitChamp(0),['guard','fury','focus'],77), d=pitSim(pitMine([m.uid]),pitChamp(0),['guard','fury','focus'],77,2); eq(JSON.stringify(c.log.filter(x=>x[0]<=2)),JSON.stringify(d.log),'step by step is the same bout'); ok(!d.done||c.turns<=2);
  if(!pitOpen()) return; ok(pitStepStart([m.uid],0)); ok(pitStepSt()); let out=null; for(let i=0;i<PIT_TURNS&&pitStepSt();i++) out=pitStep('guard'); ok(!pitStepSt(),'settled'); ok(out&&out.won!=null); eq(pitSt().day,S.day,'the day\'s bout is spent');
  const o=normalizeSave(JSON.parse(JSON.stringify(Object.assign(S,{pit:Object.assign(S.pit,{step:{u:[m.uid],o:['guard','junk'],b:0}})})))); ok(!o.pit.step,'a broken step is dropped'); delete S.pit.step;
}]
));

test('Top fights: at Brutal a gate boss\'s court joins on turn 2; the battle header says what is coming',()=>{
  const b=bossFight(1,30); const r=S.run; r.heat=2; courtSetup(r,true); ok(r.addT); ok(/court arrives next turn/.test(fgRankTag(r))); const n=liveFoes().length; r.turn=2; rankTurn(r); eq(liveFoes().length,n+1); ok(!r.addT);
  r.heat=1; courtSetup(r,true); ok(!r.addT,'not on Hard'); ok(/Two ranks/.test(fgCxHTML()));
});
})();
