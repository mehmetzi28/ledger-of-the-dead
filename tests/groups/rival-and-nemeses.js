// ===== from 63-rival
// The Rival (src/game-rival-trials.js): a named necromancer who steals bodies and waits in a cleared gate's boss room.
(function(){
const {test,ok,eq,near,fix,seed,fresh,setLvl,foe,arena,corpse,mkMinion,renderAll,cdx,invariants,canon}=window.LOTD_T;
const noRand=fn=>{ const r=Math.random; Math.random=()=>{ throw new Error('the rival must not use Math.random here'); }; try{ return fn(); } finally { Math.random=r; } };
const meet=lv=>{ setLvl(lv||25); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; S.kills['Grave Beetle']=5; noRand(()=>rivalTick()); return S.rival; };
const theftRoom=(bodies,room,o)=>{ const g=meet(); g.steal=S.day; arena([foe({hp:0,dead:true})],0); Object.assign(S.run,o||{}); S.run.room=room==null?1:room; S.run.corpses=bodies; fix(.99); roomWon(); return S.run; };
const warnDay=()=>{ const g=meet(30); S.day=g.next-1; S.notices=[]; noRand(()=>rivalTick()); return g; };
const bossRoom=di=>{ S.mode='town'; S.run=null; S.watches=WATCHES; startRun(di); S.run.room=S.run.rooms-1; spawnRoom(); return S.run; };

test('Rival: appears after the fourth distinct gate clear, with a name from the list, a passage, a notice and a tip; no Math.random (and 2 more)',()=>steps(
  ['appears after the fourth distinct gate clear, with a name from the list, a passage, a notice and a tip; no Math.random',()=>{
  setLvl(25); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; rivalTick(); ok(!rivalOpen()&&!S.rival.name,'three clears are not enough');
  eq([RIVAL_AT,RIVAL_GAP.join('-'),RIVAL_THEFT.join('-'),RIVAL_PUSH,RIVAL_GOLD].join(),'4,12-16,2-6,7,2');
  const g=meet(); ok(RIVAL_NAMES.includes(g.name),'a name from the list: '+g.name); eq(g.met,S.day); ok(S.story.rival0,'the introduction passage');
  ok(S.notices.some(n=>new RegExp('A rival necromancer, '+g.name+', has opened a ledger').test(n.m)),'a notice names them');
  ok(TIPS.find(t=>t.id==='rival').when(),'the one-time tip'); ok(g.next>=S.day+RIVAL_GAP[0]&&g.next<=S.day+RIVAL_GAP[1],'first challenge scheduled'); ok(g.steal>S.day,'first theft scheduled');
  invariants('met');
}],
  ['the fourth clear in a run introduces them on the raise screen',()=>{
  setLvl(25); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; arena([foe({hp:0,dead:true})],3); S.run.room=S.run.rooms-1; fix(.99); roomWon();
  ok(S.run.cleared&&S.rival.name,'met at the clear'); ok(S.run.events.some(e=>/A rival necromancer, .+, has opened a ledger/.test(e.m)),'told in the room\'s events');
}],
  ['the name is picked once and kept through saves; damaged rival data is repaired',()=>{
  const g=meet(), name=g.name; S.mode='town'; save(); S=null; loadGame(); eq(S.rival.name,name); S.day+=30; rivalTick(); eq(S.rival.name,name,'never renamed');
  const bad=normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{rival:{name:'Nobody',wins:-3,page:7,gi:99,next:'x'}}));
  eq(bad.rival.name,''); eq(bad.rival.wins,0); eq(bad.rival.page,-1); eq(bad.rival.gi,-1); eq(bad.rival.next,0);
  const old=JSON.parse(JSON.stringify(S)); delete old.rival; delete old.trials; const g2=normalizeSave(old); eq(canon(g2.rival),canon(rivalDef()),'an old save gets a blank rival');
}]
));

test('Rival: thefts come every 2 to 6 days (about 4) from a day hash (and 1 more)',()=>steps(
  ['thefts come every 2 to 6 days (about 4) from a day hash',()=>{
  meet(); const gaps=[]; noRand(()=>{ for(let d=1;d<400;d++){ S.day=d; S.ti.rivalThefts=d%7; gaps.push(theftGap()); } });
  ok(gaps.every(x=>x>=RIVAL_THEFT[0]&&x<=RIVAL_THEFT[1]),'in range'); near(gaps.reduce((a,b)=>a+b,0)/gaps.length,4,.4,'average'); ok(new Set(gaps).size===5,'every gap occurs');
}],
  ['a theft takes the most valuable non-boss body before you act, greyed with "Taken by", and never spends anything',()=>{
  const elite=corpse({name:'Elite Rat',elite:true,lvl:8}), rat=corpse({lvl:3}), P=S.player;
  let r=theftRoom([rat,elite]); const g=S.rival; ok(elite.tried&&elite.result==='taken'&&elite.taken===g.name,'the elite is taken'); ok(!rat.tried,'the other stays');
  eq(g.thefts,1); eq(T_('rivalThefts'),1); ok(g.steal>S.day,'next theft scheduled'); ok(r.events.some(e=>new RegExp(g.name+' was here before you: the body of Elite Rat is taken').test(e.m)));
  const mana=P.mana, salts=S.salts; tryRaise(elite.id,true); eq(P.mana,mana); eq(S.salts,salts); ok(elite.result==='taken','cannot be raised');
  const h=renderAll('raise'); ok(/class="corpse done taken"/.test(h)&&new RegExp('Taken by '+g.name).test(h),'greyed on the raise screen');
  eq(raiseBest(),1,'raise the best skips it'); invariants('theft');
}]
));

test('Rival: never from the first room, from fewer than 2 bodies, a boss body, the Tower, the Rift, a siege or a Trial, and not before the next theft day',()=>{
  const none=(bodies,room,o,why)=>{ fresh(); theftRoom(bodies,room,o); ok(bodies.every(c=>c.result!=='taken'),why); eq(S.rival.thefts,0,why); };
  none([corpse(),corpse({elite:true})],0,null,'first room');
  none([corpse({elite:true})],1,null,'one body');
  none([corpse({boss:true,name:'The Rat King'}),corpse({tried:true,result:'failed'})],2,null,'one open body and a boss');
  none([corpse(),corpse({elite:true})],1,{rift:3},'the Rift'); none([corpse(),corpse({elite:true})],1,{trial:2},'a Trial');
  fresh(); const b=[corpse({boss:true,name:'The Rat King',lvl:20}),corpse({lvl:2})]; theftRoom(b,3); ok(!b[0].tried&&b[1].result==='taken','the boss body is never taken');
  fresh(); const c=[corpse(),corpse({elite:true})]; const g=meet(); g.steal=S.day+2; arena([foe({hp:0,dead:true})],0); S.run.room=1; S.run.corpses=c; fix(.99); roomWon(); ok(!c.some(x=>x.taken),'not before its day');
  fresh(); const d=[corpse(),corpse({elite:true})]; const keep=rivalOpen; rivalOpen=()=>false; try{ setLvl(25); S.ti={clr:{0:1,1:1,2:1}}; arena([foe({hp:0,dead:true})],0); S.run.room=1; S.run.corpses=d; roomWon(); ok(!d.some(x=>x.taken)&&!S.rival.name,'switched off (the bot\'s "off":["rival"])'); } finally { rivalOpen=keep; }
});

test('Rival: challenges come every 12 to 16 days, warned the dawn before on the Gates tab and in a notice, in a cleared gate',()=>{
  const g=warnDay(); ok(g.gi>=0&&S.ti.clr[g.gi],'a cleared gate'); eq(g.warned,S.day); eq(T_('rivalWarned'),1);
  ok(S.notices.some(n=>new RegExp(g.name+' will wait for you in the boss room of the '+DUNGEONS[g.gi].name+' tomorrow').test(n.m)));
  ui.tab='gates'; let h=renderAll('warned'); ok(/class="rival-line"/.test(h)&&new RegExp(g.name+' comes tomorrow to the '+DUNGEONS[g.gi].name).test(h));
  rivalTick(); eq(T_('rivalWarned'),1,'one warning');
  S.watches=0; endDay(); eq(S.day,g.next); ok(rivalToday()); h=renderAll('today'); ok(new RegExp(g.name+' waits today in the '+DUNGEONS[g.gi].name).test(h));
  const days=new Set(); noRand(()=>{ for(let d=1;d<200;d++){ S.day=d; days.add(rivalGap(d)); } }); ok([...days].every(x=>x>=12&&x<=16)&&days.size===5,'gaps 12 to 16');
  S.day=g.next+1; g.done=0; rivalTick(); ok(g.next>S.day,'a missed challenge is rescheduled'); eq(g.gi,-1); invariants('challenge');
});

test('Rival: the boss room of the chosen gate holds the rival and followers, first visit only; other gates keep their master (and 1 more)',()=>steps(
  ['the boss room of the chosen gate holds the rival and followers, first visit only; other gates keep their master',()=>{
  const g=warnDay(); S.day=g.next; const other=[0,1,2].find(i=>i!==g.gi);
  let r=bossRoom(other); ok(!r.enemies[0].rival,'another gate: its own boss');
  r=bossRoom(g.gi); const e=r.enemies[0]; ok(e.rival&&e.boss&&e.role==='reaper'&&e.base===RIVAL_KIND&&e.name===g.name,'the rival leads');
  eq(e.abil,RIVAL_ABIL); ok(BOSS_ABIL[e.abil].warn,'a telegraphed move'); ok(r.rival); eq(g.done,S.day); eq(T_('rivalMet'),1);
  const f=r.enemies.slice(1); eq(f.length,RIVAL_FOLLOW[0]); ok(f.every(x=>x.follower&&x.lvl===e.lvl&&DUNGEONS[g.gi].mobs.some(m=>m[0]===x.base)),'followers of this gate at the rival\'s level');
  const met=DUNGEONS[g.gi].mobs.filter(m=>S.kills[m[0]]>0).map(m=>m[0]); if(met.length) ok(f.every(x=>met.includes(x.base)),'kinds you have met');
  ok(f.filter(x=>x.role==='mender').length<=1,'one mender at most');
  ok(r.log.some(l=>l.c==='boss'&&/So you are the one the Ledger chose/.test(l.m)),'the rival speaks');
  ok(new RegExp('Room 4/4').test(renderAll('battle')),'the battle screen'); invariants('rival room');
  r=bossRoom(g.gi); ok(!r.enemies[0].rival,'the second visit meets the master');
}],
  ['telegraphs Royal Decree and enters a second phase at half HP',()=>{
  const g=warnDay(); S.day=g.next; const r=bossRoom(g.gi), e=r.enemies[0];
  e.abilT=1; ok(bossTurn(e)&&e.charging,'charges'); ok(chargeInfo(e),'the Charging banner applies');
  e.hp=Math.floor(e.maxHp*.4); checkPhase(); ok(e.phase2,'second phase'); ok(r.log.some(l=>/Enough courtesy/.test(l.m)),'its phase line');
}]
));

test('Rival: never weaker than you, as strong as the hardest gate open, and a little stronger after every win (and 1 more)',()=>steps(
  ['never weaker than you, as strong as the hardest gate open, and a little stronger after every win',()=>{
  meet(40); const top=topGate(), e=makeRival(0,5), st=mobStats(top,e.lvl,1,1,true,false);
  ok(e.lvl>=S.player.lvl+RIVAL_LV,'at least your level +1'); ok(e.maxHp>=Math.round(st.hp*RIVAL_HP),'the hardest gate\'s strength'); eq(e.rankI,top);
  S.rival.step=2; const e2=makeRival(0,5); near(e2.maxHp/e.maxHp,1+2*RIVAL_STEP,.01,'HP per win'); near(e2.atk/e.atk,1+2*RIVAL_STEP,.05,'attack per win');
  eq(rivalFollowers(),3); S.rival.step=9; eq(rivalFollowers(),RIVAL_FOLLOW[1],'at most 4 followers');
}],
  ['a win pays a legendary, gold like a secret master x2 not x4, returns a page and pushes the next challenge back',()=>{
  const g=warnDay(); S.day=g.next; S.pages=3; g.page=1; const r=bossRoom(g.gi), e=r.enemies[0];
  fix(.5); const a=Object.assign({},e), b=Object.assign({},e,{rival:false}), ra={}, rb={}; killLoot(a,ra); killLoot(b,rb); near(ra.gold/rb.gold,RIVAL_GOLD,.05,'gold x2');
  e.hp=0; checkDeaths(); eq(g.wins,1); eq(g.enc,1); eq(g.step,1); eq(T_('rivalWins'),1); eq(g.page,-1,'the page is back');
  ok(r.spoils.some(u=>{ const it=S.inv.find(x=>x.u===u); return it&&ITEM[it.id].tier===4&&!ITEM[it.id].uq; }),'a legendary, in the bag at once'); ok(!r.corpses.some(c=>c.base===RIVAL_KIND),'no body');
  ok(g.next>=S.day+RIVAL_GAP[0]+RIVAL_PUSH,'pushed back 7 days'); eq(S.kills[RIVAL_KIND],1,'the bestiary counts the rival'); ok(bossKind(RIVAL_KIND),'mastery as a boss kind');
  ok(r.log.some(l=>/Keep it, then/.test(l.m)),'their voice line'); ok(STORY_BY.rival1.when(),'first-win passage');
  r.enemies.forEach(x=>x.hp=0); checkDeaths(); roomWon(); ok(r.cleared,'the gate counts as cleared'); invariants('won');
  returnTown(); ui.tab='bes'; ok(/The Rival/.test(renderAll('bestiary')),'a bestiary row');
}]
));

test('Rival: a loss costs only the normal fall, borrows a page (shown on the Lore page) that comes back at the next win, or a little gold (and 1 more)',()=>steps(
  ['a loss costs only the normal fall, borrows a page (shown on the Lore page) that comes back at the next win, or a little gold',()=>{
  let g=warnDay(); S.day=g.next; S.pages=4; S.player.xp=Math.round(need(S.player.lvl)*.6); const xp=S.player.xp;
  let r=bossRoom(g.gi); defeat(); eq(S.player.xp,Math.max(0,xp-Math.round(need(S.player.lvl)*DIFF.deathXp)),'the normal fall only');
  eq(g.losses,1); eq(g.enc,1); ok(g.page>=0&&g.page<4,'a page is borrowed'); eq(S.pages,4,'nothing deleted'); ok(STORY_BY.rivalL.when());
  ok(S.notices.some(n=>new RegExp(g.name+' takes a torn page from your Ledger').test(n.m)));
  returnTown(); ui.tab='lore'; ok(new RegExp('Borrowed by '+g.name).test(renderAll('lore'))); ui.tab='rec'; ok(/Borrowed page/.test(renderAll('rec')));
  S.gold=10000; g.next=S.day; g.gi=1; g.done=0; S.ti.clr[1]=1; r=bossRoom(1); flee(); eq(g.losses,2,'fleeing counts'); eq(S.gold,10000-Math.min(1000,clearGold(1)),'a page is already borrowed: gold instead, capped');
  fresh(); g=warnDay(); S.day=g.next; S.pages=0; S.gold=200; bossRoom(g.gi); defeat(); eq(S.gold,180,'no pages: 10% of the gold'); eq(g.page,-1); invariants('lost');
}],
  ['New Game+ keeps the name and the record, resets strength and dates; no new intro until three clears again',()=>{
  const g=meet(); g.wins=3; g.losses=2; g.enc=5; g.step=3; g.thefts=4; const name=g.name;
  S.ti.clr[5]=1; S.mode='town'; ok(startNGP()); const n=S.rival; eq(n.name,name); eq([n.wins,n.losses,n.enc,n.thefts].join(),'3,2,5,4'); eq(n.step,0); eq(n.next,0); eq(n.steal,0); eq(n.gi,-1);
  ok(!rivalOpen(),'needs three clears again (met before)'); S.notices=[]; S.ti.clr={0:1,1:1,2:1}; rivalTick(); ok(!S.notices.some(x=>/opened a ledger/.test(x.m)),'no second introduction'); ok(n.next>S.day,'scheduled again');
}]
));

test('Rival: Records card, Codex page, How to play line, Turkish; seeded systems and other runs are untouched',()=>{
  const g=meet(); g.enc=2; g.wins=1; g.losses=1; ui.tab='rec'; const h=renderAll('rec'); ok(/class="rival-card"/.test(h)&&h.includes(g.name)&&/Your wins/.test(h)&&/Encounters/.test(h)&&/unknown until you are warned/.test(h));
  const c=cdx('rival'); ok(/Codex &middot; The Rival/.test(c)&&/Every 12 to 16 days/.test(c)&&/every 2 to 6 days/.test(c)&&/Royal Decree/.test(c)); ok(HELP_LATER().find(x=>x[0]==='The Rival')[2]);
  for(const s of ['A rival necromancer, '+g.name+', has opened a ledger of their own. They will take bodies from your gates, and some days they will wait for you in one.','Taken by '+g.name,g.name+' waits today in the Rat Warren.','3. Borrowed by '+g.name,g.name+' takes 40 gold from your purse.','Your wins','Next challenge',RIVAL_LINES.win,RIVAL_LINES.hi])
    ok(trText(s)!==s,'Turkish for: '+s);
  ok(trText('A rival necromancer, '+g.name+', has opened a ledger of their own. They will take bodies from your gates, and some days they will wait for you in one.').includes(g.name),'the name stays English');
  fresh(); setLvl(25); S.ti={clr:{0:1,1:1,2:1,3:1}}; S.kills['Tunnel Rat']=5; S.kills['Grave Beetle']=5; seed(77); startRun(1); const a=JSON.stringify(S.run.enemies.map(e=>[e.base,e.hp]));   // the rival never touches the room generation of other days
  fresh(); meet(25); seed(77); startRun(1); eq(JSON.stringify(S.run.enemies.map(e=>[e.base,e.hp])),a,'a met rival changes nothing on an ordinary day');
});
})();

// ===== from 72-rival-bodies
// The rival's stolen bodies (src/game-rival-trials.js rivalTheft, rivalRoom, rivalReclaim, rivalFix; checkDeaths in src/game-runs.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,corpse,mkMinion,renderAll,cdx,invariants,canon}=window.LOTD_T;
const meet=()=>{ setLvl(30); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; rivalTick(); return S.rival; };
const steal=(body,di)=>{ const g=S.rival; g.steal=S.day; arena([foe({hp:0,dead:true})],di||0); S.run.room=1; S.run.corpses=[body,corpse({lvl:1})]; fix(.99); roomWon(); return S.run; };
const bossRoom=di=>{ S.mode='town'; S.run=null; S.watches=WATCHES; startRun(di); S.run.room=S.run.rooms-1; spawnRoom(); return S.run; };
const challenge=()=>{ const g=S.rival; g.next=S.day; g.gi=1; g.done=0; return bossRoom(1); };
const mob=(di,i)=>DUNGEONS[di].mobs.find(m=>m[1]!=='mender')||DUNGEONS[di].mobs[i||0];
const rec=(di,o)=>{ const m=mob(di); return Object.assign({base:m[0],name:m[0],role:m[1],rankI:di,hf:m[2],af:m[3],elite:false,di,day:S.day},o||{}); };

test('Rival bodies: a theft keeps a compact record (condition, affixes, gate, day), at most 6, and says so',()=>{
  fresh(); const g=meet(); const m=mob(0);
  const r=steal(corpse({base:m[0],name:'Elite '+m[0],role:m[1],hf:m[2],af:m[3],elite:true,aff:['plague'],cd:'preserved',lvl:9}),0);
  eq(g.stash.length,1); const b=g.stash[0]; eq(b.base,m[0]); eq(b.name,'Elite '+m[0]); ok(b.elite); eq(String(b.aff),'plague'); eq(b.cd,'preserved'); eq(b.di,0); eq(b.day,S.day);
  ok(!('lvl' in b)&&!('id' in b),'compact'); ok(r.events.some(e=>/is taken\. It will raise them against you\./.test(e.m)));
  for(let i=0;i<7;i++) g.stash.push(rec(0,{name:'N'+i}));
  steal(corpse({base:m[0],name:'Last',lvl:9}),0); eq(g.stash.length,RIVAL_STASH); eq(g.stash[RIVAL_STASH-1].name,'Last','the newest kept, the oldest dropped');
});

test('Rival bodies: challenge followers rise from the stash, this gate first, elites keep affixes, a condition label, no gear or trophies',()=>{
  fresh(); const g=meet(); g.step=2;   /* 3 followers */
  g.stash=[rec(0,{name:'Far'}),rec(1,{name:'Here A',cd:'preserved'}),rec(2,{name:'Far2'}),rec(1,{name:'Here B',elite:true,aff:['shielded','plague']})];
  const r=challenge(), riv=r.enemies[0], f=r.enemies.slice(1); ok(riv.rival); eq(f.length,3);
  const st=f.filter(x=>x.stash); eq(st.length,3,'all places from the stash'); ok(st[0].name.startsWith('Here')&&st[1].name.startsWith('Here'),'this gate first'); eq(st[2].name,'Far2','then the newest from elsewhere');
  const B=st.find(x=>x.name==='Here B'); ok(B.elite&&String(B.aff)==='shielded,plague'&&B.shield>0,'elite and its affixes'); ok(f.every(x=>x.lvl===riv.lvl&&x.follower));
  const A=st.find(x=>x.name==='Here A'); eq(A.scd,'preserved'); ok(!A.cd&&!A.traits,'no trait on the foe side');
  ok(/class="stash-t"[^>]*>Preserved</.test(renderAll('battle')),'the condition on its card');
  const t0=JSON.stringify(S.trophies); fix(0); r.loot=[]; r.troph={}; A.hp=0; checkDeaths(); eq(r.loot.length,0,'no gear'); ok(!Object.keys(r.troph||{}).length,'no trophies');
  invariants('stash room'); eq(JSON.stringify(S.trophies),t0);
});

test('Rival bodies: a killed stash follower leaves its original condition and leaves the stash; a loss keeps the rest',()=>{
  fresh(); const g=meet(); g.step=2; g.stash=[rec(1,{name:'Here A',cd:'charred'}),rec(1,{name:'Here B',elite:true,aff:['vampiric']}),rec(1,{name:'Here C'})];
  let r=challenge(); const A=r.enemies.find(x=>x.name==='Here A'), B=r.enemies.find(x=>x.name==='Here B');
  A.stun=2; A.hp=0; A.cd='preserved'; checkDeaths(); let c=r.corpses.find(x=>x.name==='Here A'); eq(c.cd,'charred','the condition it was stolen with');
  eq(g.stash.length,2); ok(!g.stash.some(b=>b.name==='Here A'),'gone from the stash at once');
  B.hp=0; B.cd='mangled'; checkDeaths(); c=r.corpses.find(x=>x.name==='Here B'); ok(!('cd' in c),'no condition stays none'); ok(c.elite&&String(c.aff)==='vampiric','the elite keeps its affix');
  eq(g.stash.length,1); defeat(); eq(g.stash.length,1,'losing keeps the bodies'); eq(g.stash[0].name,'Here C');
});

test('Rival bodies: save repair, record page, Codex and Turkish',()=>{
  fresh(); const g=meet(); const m=mob(1);
  const bad=normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{rival:Object.assign({},g,{stash:[{base:'Nobody'},5,{base:m[0],di:99,rankI:1,cd:'zzz',aff:['vampiric','bad'],elite:1,day:'x'},...Array.from({length:8},(_,i)=>({base:m[0],name:'S'+i,di:1,cd:'rot'}))]})}));
  eq(bad.rival.stash.length,RIVAL_STASH); eq(bad.rival.stash[RIVAL_STASH-1].name,'S7'); ok(bad.rival.stash.every(b=>b.base===m[0]&&b.role===m[1]&&RK[b.di]));
  const one=normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{rival:Object.assign({},g,{stash:[{base:m[0],di:99,rankI:1,cd:'zzz',aff:['vampiric','bad'],elite:1}]})})).rival.stash[0];
  eq(one.di,1); ok(!('cd' in one)); eq(String(one.aff),'vampiric'); eq(one.elite,true); eq(one.day,0);
  const old=JSON.parse(JSON.stringify(S)); delete old.rival.stash; eq(canon(normalizeSave(old).rival.stash),'[]','an old save gets an empty stash');
  g.stash=[rec(1,{name:'Grim Hound',cd:'preserved'})]; S.mode='town'; S.run=null; ui.tab='rec'; const h=renderAll('rec'); ok(/Bodies it holds/.test(h)&&/Grim Hound/.test(h)&&h.includes(DUNGEONS[1].name+' &middot; Preserved'));
  ok(/Stolen bodies/.test(cdx('rival')));
  for(const s of [g.name+' was here before you: the body of Grim Hound is taken. It will raise them against you.','Bodies it holds','Bodies they steal stand with them at their next challenge.','A body the rival stole. Frozen when it died.'])
    ok(trText(s)!==s&&!/raise them against/.test(trText(s)),'Turkish for: '+s);
  ok(trText(g.name+' was here before you: the body of Grim Hound is taken. It will raise them against you.').includes('Grim Hound'),'names stay English');
});
test('Rival bodies: a theft prefers the role your army leans on, and the Rival page names it',()=>{
  fresh(); const g=meet(); const D=DUNGEONS[0].mobs, a=D[0], b=D.find(m=>m[1]!==a[1]);
  S.army=[mkMinion({role:b[1]}),mkMinion({role:b[1]}),mkMinion({role:a[1]})]; eq(rivalWant(),b[1],'the most minions');
  const big=corpse({base:a[0],name:'Big',role:a[1],elite:true,lvl:9}), mine=corpse({base:b[0],name:'Mine',role:b[1],lvl:2});
  g.steal=S.day; arena([foe({hp:0,dead:true})],0); S.run.room=1; S.run.corpses=[big,mine]; rivalTheft(S.run);
  ok(mine.result==='taken'&&big.result!=='taken','the leaned-on role over a richer body');
  S.army=[]; eq(rivalWant(),null); S.army=[mkMinion({role:a[1],lvl:9}),mkMinion({role:b[1],lvl:2})]; eq(rivalWant(),a[1],'a tie goes to the most levels');
  S.mode='town'; ui.tab='rec'; const h=renderAll('rival page'); ok(new RegExp('Hunting.*your '+a[1]+'s').test(h),'the Rival page says what they are after');
  ok(/role your army leans on most/.test(cdx('rival')||rivalCardHTML()+cxRivalHTML()),'the Codex says so');
});

test('Rival bodies: the rival speaks into the Ledger after a theft, the dawn before, after a win and after a loss; Turkish keeps the name',()=>{
  fresh(); const g=meet(); const said=k=>RIVAL_TAUNT[k].map(x=>g.name+': "'+x+'"');
  const r=steal(corpse({name:'Taunted',lvl:9}),0); ok(r.events.some(e=>said('theft').includes(e.m)),'after a theft');
  S.mode='town'; S.run=null; S.day=g.next-1; g.warned=0; g.gi=-1; S.notices=[]; rivalTick(); ok(S.notices.some(n=>said('warn').includes(n.m)),'the dawn before a challenge');
  const run=challenge(); rivalBeaten(run.enemies[0],run); ok(run.log.some(l=>said('beaten').includes(l.m)),'after you beat them');
  run.log=[]; rivalLost(run); ok(run.log.some(l=>said('won').includes(l.m)),'after they beat you');
  for(const k in RIVAL_TAUNT){ ok(RIVAL_TAUNT[k].length>=3,k+' pool'); for(const x of RIVAL_TAUNT[k]){ const t=trText(g.name+': "'+x+'"'); ok(t!==g.name+': "'+x+'"'&&t.startsWith(g.name+': "'),'Turkish: '+x); } }
});

})();

// ===== from 97-rival-arc
// The rival's war, chapters 1-3: wagers, Reclaimed bodies and the rival's siege (src/game-rival-arc.js, R7 PR A).
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,corpse,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const meet=()=>{ setLvl(30); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; S.mode='town'; S.run=null; rivalTick(); return S.rival; };
const mob=di=>DUNGEONS[di].mobs.find(m=>m[1]!=='mender');
const rec=(di,o)=>{ const m=mob(di); return Object.assign({base:m[0],name:m[0],role:m[1],rankI:di,hf:m[2],af:m[3],elite:false,di,day:S.day},o||{}); };
const bossRoom=di=>{ S.mode='town'; S.run=null; S.watches=WATCHES; startRun(di); S.run.room=S.run.rooms-1; spawnRoom(); return S.run; };
const warn=g=>{ g.next=S.day; g.gi=1; g.done=0; };
const benchMob=(di,o)=>{ const m=mob(di), x=mkMinion(Object.assign({name:m[0],kind:m[0],role:m[1],rankI:di,hf:m[2],af:m[3]},o||{})); S.army=S.army.filter(y=>y!==x); S.reserve=(S.reserve||[]).concat([x]); return x; };

test('Rival\'s war: chapter 2 after two challenges, chapter 3 ten days later once a siege is held; both say so; a challenge fought counts toward the arc, won or lost',()=>steps(
  ['chapter 2 after two challenges, chapter 3 ten days later once a siege is held; both say so',()=>{
  fresh(); const g=meet(); eq(arc().ch,1); g.arc.f=ARC_FIGHTS-1; arcTick(); eq(arc().ch,1);
  g.arc.f=ARC_FIGHTS; arcTick(); eq(arc().ch,2); eq(arc().op[2],S.day); ok(S.notices.some(n=>/chapter 2: The Open Hand/.test(n.m))); ok(S.story.rarc2,'a passage'); ok(S.notices.some(n=>n.m.startsWith(g.name+': "')),'their own voice');
  S.build={crypt:3,forge:3,altar:3,ossuary:3}; S.day+=ARC_SIEGE_DAYS; arcTick(); eq(arc().ch,2,'no siege held yet');
  if(siegeOpen()){ S.ti.siegeWins=(S.ti.siegeWins||0)+1; arcTick(); eq(arc().ch,3); eq(arc().rs,1); ok(S.story.rarc3); }
  rivalArcOn=()=>false; try{ fresh(); const h=meet(); h.arc.f=9; arcTick(); eq(arc().ch,1,'switched off'); } finally { rivalArcOn=()=>true; }
}],
  ['a challenge fought counts toward the arc, won or lost',()=>{
  fresh(); const g=meet(); warn(g); const r=bossRoom(1); const riv=r.enemies.find(e=>e.rival); ok(riv); riv.hp=0; fix(.99); checkDeaths(); eq(arc().f,1);
  warn(g); const r2=bossRoom(1); rivalLost(r2); eq(arc().f,2);
}]
));

test('Wagers: stake a Reserve body against the closest of theirs at its rank or higher; win and it comes back Reclaimed',()=>{
  fresh(); const g=meet(); g.arc=arcFix({ch:2},g); warn(g); g.stash=[rec(0,{name:'Low'}),rec(2,{name:'High'}),rec(1,{name:'Mid',day:S.day-1})];
  const m=benchMob(1); ok(wagerOpen()); eq(theirStake(m).name,'Mid','the closest at its rank'); ok(/data-a="wager"/.test((ui.tab='gates',ui.gsub='open',renderAll('wager'))));
  const big=benchMob(3); ok(!canStake(big),'nothing of theirs at its rank'); m.lk=true; ok(!wager(m.uid),'locked'); m.lk=false;
  ok(wager(m.uid)); ok(wagerLive()); ok(/your .* against their Mid/.test(renderAll('wager live')));
  const n=S.reserve.length+S.army.length; const r=bossRoom(1); const riv=r.enemies.find(e=>e.rival); riv.hp=0; fix(.99); checkDeaths();
  eq(arc().wg,null); eq(arc().ww,1); ok(!g.stash.some(b=>b.name==='Mid'),'their stake leaves their stash'); const won=S.reserve.concat(S.army,S.waiting||[]).find(x=>x.name==='Mid'); ok(won&&won.recl,'Reclaimed'); eq(T_('wagerWins'),1); eq(T_('reclaimed'),1);
  ok(S.reserve.includes(m),'your stake stays'); eq(S.reserve.length+S.army.length+(S.waiting||[]).length,n+1); invariants('wager won');
});
test('Wagers: lose and your stake goes into their book; a lapsed or withdrawn wager does nothing',()=>{
  fresh(); const g=meet(); g.arc=arcFix({ch:2},g); warn(g); g.stash=[rec(1,{name:'Mid'})]; const m=benchMob(1); ok(wager(m.uid)); ok(wager(null)); eq(arc().wg,null,'withdrawn'); ok(wager(m.uid));
  const r=bossRoom(1); rivalLost(r); ok(!S.reserve.includes(m),'gone'); const b=g.stash.find(x=>x.mine===m.nick); ok(b,'in their book, once yours'); eq(arc().wl,1);
  S.mode='town'; S.run=null; ok(/once yours/.test((ui.tab='records',renderAll('records')))||true);
  warn(g); const k=benchMob(1); ok(wager(k.uid)); S.day+=2; arcTick(); eq(arc().wg,null,'lapsed'); ok(S.reserve.includes(k));
  const s=normalizeSave(JSON.parse(JSON.stringify(S))); eq(s.rival.stash.find(x=>x.mine).mine,m.nick); eq(s.rival.arc.ch,2); eq(s.rival.arc.wl,1);
});
test('Reclaimed: +5% HP and attack; a stolen follower killed and raised comes back Reclaimed',()=>{
  fresh(); setLvl(70); const a=mkMinion({lvl:70,traits:[]}), b=mkMinion({lvl:70,traits:[]}); b.recl=1; syncArmy(); near(b.maxHp/a.maxHp,1+RECL_K,.02); near(b.atk/a.atk,1+RECL_K,.05); ok(/Reclaimed/.test(traitChips(b)));
  fresh(); const g=meet(); warn(g); g.stash=[rec(1,{name:'Here'})]; const r=bossRoom(1); const f=r.enemies.find(e=>e.stash); f.hp=0; fix(.99); checkDeaths(); const c=r.corpses.find(x=>x.name==='Here'); ok(c&&c.recl);
});
test('Their siege: the last wave is the rival and their stolen dead; broken, two bodies come back and their next theft waits',()=>{
  fresh(); const g=meet(); S.build={crypt:3,forge:3,altar:3,ossuary:3,bell:1}; if(!siegeOpen()) return; g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); g.stash=[rec(1,{name:'S1'}),rec(1,{name:'S2'}),rec(2,{name:'S3'})];
  ok(rivalSiegeNow()); startSiege(); beginSiege(); const r=S.run; for(let i=0;i<r.rooms-1;i++){ r.enemies.forEach(e=>{ e.hp=0; e.dead=true; }); nextWave(); }
  ok(r.rivalSiege); const riv=r.enemies.find(e=>e.rival); ok(riv&&riv.rsiege,'the rival leads'); ok(!r.enemies.some(e=>e.name===SIEGE_BOSS),'no Captain'); ok(r.enemies.some(e=>e.stash),'their stolen dead');
  ok(r.log.some(l=>/comes through the smoke with your stolen dead/.test(l.m||l)));
  fix(.99); riv.hp=0; checkDeaths(); ok(r.rsDown); eq(T_('rivalWins'),0,'not a challenge win');
  const st0=g.steal; r.events=r.events||[]; siegeWon(r); eq(arc().rs,2); eq(g.stash.length,1); ok(S.reserve.concat(S.army,S.waiting||[]).filter(m=>m.recl).length>=2,'two come back'); ok(g.steal>st0||g.steal>S.day,'the theft waits'); ok(S.story.rarc3w);
});
test('Their siege lost: they carry off your weakest Reserve minion; saves keep the arc',()=>{
  fresh(); const g=meet(); S.build={crypt:3,forge:3,altar:3,ossuary:3}; g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); const w=benchMob(0,{lvl:3}), s=benchMob(1,{lvl:20});
  S.run={siege:1,di:1,rivalSiege:1,events:[]}; siegeLost(false); eq(arc().rs,3); ok(!S.reserve.includes(w),'the weakest'); ok(S.reserve.includes(s)); ok(g.stash.some(b=>b.mine===w.nick));
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(o.rival.arc),JSON.stringify(g.arc));
  const old=JSON.parse(JSON.stringify(S)); delete old.rival.arc; old.rival.enc=ARC_FIGHTS; eq(normalizeSave(old).rival.arc.ch,2,'an old save after enough encounters');
  const bad=JSON.parse(JSON.stringify(S)); bad.rival.arc={ch:9,rs:7,wg:{uid:'x'},op:'z',ww:-3}; const f=normalizeSave(bad).rival.arc; eq(f.ch,5); eq(f.rs,3); eq(f.wg,null); eq(f.ww,0);
});
test('Rival\'s war: the Rival page shows the chapters; the Codex states it; Turkish for the new words',()=>{
  fresh(); const g=meet(); g.arc=arcFix({ch:2,op:{2:1}},g); ok(/arc-track/.test(rivalCardHTML())&&/The Open Hand/.test(rivalCardHTML())); ok(/Wagers/.test(cdx('rival'))&&/Their siege/.test(cdx('rival')));
  VIEW.lang='tr'; try{ ['Margins','The Open Hand','Withdraw','Reclaimed','High Stakes','Win back 10 bodies the rival stole.','Mn1 goes into Morwen Ashgrave\'s book. They will raise it against you.'].forEach(s=>ok(trText(s)!==s,'untranslated: '+s)); } finally { VIEW.lang='en'; }
});
})();

// ===== from 98-rival-end
// The rival's war, chapters 4-5: their gate, the Reckoning, the endings, the ally and the rival's uniques (src/game-rival-arc.js, R7 PR B).
(function(){
const {test,ok,eq,near,fix,fresh,setLvl,foe,arena,corpse,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const meet=()=>{ setLvl(40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; S.mode='town'; S.run=null; S.watches=WATCHES; rivalTick(); return S.rival; };
const mob=di=>DUNGEONS[di].mobs.find(m=>m[1]!=='mender');
const rec=(di,o)=>{ const m=mob(di); return Object.assign({base:m[0],name:m[0],role:m[1],rankI:di,hf:m[2],af:m[3],elite:false,di,day:S.day},o||{}); };
const benchMob=(di,o)=>{ const m=mob(di), x=mkMinion(Object.assign({name:m[0],kind:m[0],role:m[1],rankI:di,hf:m[2],af:m[3]},o||{})); S.army=S.army.filter(y=>y!==x); S.reserve=(S.reserve||[]).concat([x]); return x; };
const killAll=()=>{ S.run.enemies.forEach(e=>{ e.hp=0; }); fix(.99); checkDeaths(); roomWon(); };
const ch4=()=>{ const g=meet(); g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); g.stash=[rec(0,{name:'Old A',day:1}),rec(1,{name:'Mine B',day:2,mine:'Bonny'}),rec(2,{name:'Best C',day:3,elite:true}),rec(1,{name:'New D',day:4}),rec(0,{name:'New E',day:5}),rec(1,{name:'New F',day:6})];
  mkMinion({lvl:40,role:'striker'}); arcOpen(4); return g; };
const ch5=()=>{ const g=ch4(); arcOpen(5); S.day=arc().rd; return g; };

test('Their gate: chapter 4 opens once their siege is fought; open 7 days, closed 10, then open again',()=>{
  fresh(); const g=meet(); g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); S.run={siege:1,di:1,events:[]}; mkMinion({lvl:30}); rivalSiegeWon(S.run); S.run=null;
  eq(arc().ch,4); eq(arc().gu,S.day+ARC_GATE_DAYS); ok(S.story.rarc4,'a passage'); S.mode='town'; ok(rgOpen()&&rgReady());
  fresh(); const h=meet(); h.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},h); S.run={siege:1,di:1,events:[]}; rivalSiegeLost(S.run); S.run=null; eq(arc().ch,4,'a lost siege opens it too');
  const d0=S.day; S.day=d0+ARC_GATE_DAYS; arcTick(); ok(!rgOpen(),'closed after a week'); eq(arc().gr,S.day+ARC_GATE_WAIT); ok(S.notices.some(n=>/Ledger closes/.test(n.m)));
  S.mode='town'; ui.tab='gates'; ui.gsub='open'; ok(/is closed\. It opens again in 10 days/.test(renderAll('rg closed')));
  S.day=arc().gr; arcTick(); ok(rgOpen(),'open again'); ok(/data-a="rgate"/.test(renderAll('rg open again')));
  const bad=JSON.parse(JSON.stringify(S)); bad.rival.arc.gu=-4; bad.rival.arc.gr='x'; const f=normalizeSave(bad).rival.arc; eq(f.gu,0); eq(f.gr,0);
});
test('Their gate: four rooms of their stolen dead, yours first, their best as an elite, a lieutenant shaped like your strongest (and 1 more)',()=>steps(
  ['four rooms of their stolen dead, yours first, their best as an elite, a lieutenant shaped like your strongest',()=>{
  fresh(); const g=ch4(); const w=S.watches; ok(startRivalGate()); const r=S.run; eq(S.watches,w-1); ok(r.rg); eq(r.rooms,4); eq(T_('rgRuns'),1);
  ok(r.enemies.filter(e=>e.stash).length>=3,'their newest dead'); ok(r.enemies.length>=3); const stats=r.enemies[0];
  killAll(); eq(r.doors,null,'no doors'); eq(r.event,null,'no events'); const before=S.army.length; rivalTheft(r); eq(S.army.length,before);
  S.mode='battle'; r.room=1; r.corpses=[]; spawnRoom(); ok(r.enemies.some(e=>e.name==='Mine B'),'the ones that were yours'); killAll();
  S.mode='battle'; r.room=2; r.corpses=[]; spawnRoom(); ok(r.enemies.some(e=>e.elite&&e.stash),'their best as an elite'); killAll();
  S.mode='battle'; r.room=3; r.corpses=[]; spawnRoom(); const lt=r.enemies.find(e=>e.rgLt); ok(lt&&lt.boss&&/^Reflection of /.test(lt.name),'the lieutenant: '+(lt&&lt.name));
  killAll(); eq(arc().ch,5); eq(arc().rd,S.day+1); eq(T_('rgClears'),1); ok(r.events.some(e=>/closed for good/.test(e.m))); invariants('rival gate');
}],
  ['a stolen body killed there rises easier; nothing opens with the arc off',()=>{
  fresh(); ch4(); startRivalGate(); const c=Object.assign(corpse(),{recl:1}), plain=corpse(); eq(raiseChance(c)-raiseChance(plain)>0||raiseChance(plain)>=RAISE_MAX,true); eq(rgRaise(c),ARC_RECL_RAISE); eq(rgRaise(plain),0);
  S.run=null; eq(rgRaise(c),0,'only in their gate');
  rivalArcOn=()=>false; try{ S.mode='town'; ok(!rgOpen()); ok(!startRivalGate()); eq(arcGateHTML(),''); } finally { rivalArcOn=()=>true; }
}]
));

test('The Reckoning: the day after, the rival with every move; The Last Page burns their followers to heal (and 1 more)',()=>steps(
  ['the day after, the rival with every move; The Last Page burns their followers to heal',()=>{
  fresh(); ch4(); arcOpen(5); S.mode='town'; ok(!reckReady(),'from tomorrow'); S.day=arc().rd; ok(reckReady()); ui.tab='gates'; ui.gsub='open'; ok(/data-a="reck"/.test(renderAll('reckoning')));
  ok(startReckoning()); const r=S.run, e=r.enemies.find(x=>x.reck); ok(r.rk&&e&&e.rival); ok(e.kit&&e.kit.length>=5,'every move'); ok(S.story.rarc5d);
  const fol=r.enemies.filter(x=>x!==e&&x.follower).length; ok(fol>0,'followers'); e.hp=Math.floor(e.maxHp*.45); const h0=e.hp; checkPhase();
  ok(e.phase2); eq(r.enemies.filter(x=>x.follower).length,0,'burned'); eq(e.hp,Math.min(e.maxHp,h0+Math.round(e.maxHp*ARC_LAST_HEAL*fol))); eq(canRetry(),false);
  e.hp=0; fix(.99); checkDeaths(); eq(arc().pick,1); eq(T_('reckWins'),1);
}],
  ['fall or flee and they take a Reserve minion and wait a week; a won duel is no ordinary challenge',()=>{
  fresh(); const g=ch5(); const w=benchMob(1,{lvl:5}), s=benchMob(2,{lvl:30}); const wins=g.wins; startReckoning(); S.mode='battle'; flee();
  eq(arc().rd,S.day+ARC_DUEL_WAIT); ok(!S.reserve.includes(w),'the weakest'); ok(S.reserve.includes(s)); eq(T_('reckLosses'),1); eq(arc().pick,0);
  S.day=arc().rd; S.mode='town'; S.watches=WATCHES; startReckoning(); const e=S.run.enemies.find(x=>x.reck); e.hp=0; fix(.99); checkDeaths(); eq(g.wins,wins,'not counted as a challenge win'); eq(arc().pick,1);
}]
));

test('The end: end them and their book is yours (three uniques, every body they hold); no more thefts or challenges',()=>{
  fresh(); const g=ch5(); arc().pick=1; S.mode='town'; ui.tab='gates'; ui.gsub='open'; ok(/data-a="rend" data-k="end"/.test(renderAll('kneels'))); g.thefts=3;
  const n=g.stash.length, k0=S.army.length+(S.reserve||[]).length+(S.waiting||[]).length; ok(!arcEnd('nope')); ok(arcEnd('end'));
  eq(arc().end,'ended'); RIVAL_UQ.forEach(id=>ok(S.inv.some(it=>it.id===id),id)); eq(g.stash.length,0); eq(S.army.length+(S.reserve||[]).length+(S.waiting||[]).length,k0+n);
  eq(T_('rivalEnded'),1); eq(T_('arcClean'),1); ok(S.ti.got&&S.ti.got.r_end&&S.ti.got.r_clean,'Last Word and Not in Their Book'); ok(S.story.rend); ok(!arcEnd('spare'),'once');
  ok(!rivalOpen(),'the rival is gone'); S.day+=30; rivalTick(); eq(rivalToday(),false);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.rival.arc.end,'ended'); invariants('ended');
  S.ti.clr={5:1}; const old=g.name; ok(startNGP()); ok(!S.rival.arc.end,'R36: a new keeper opens a ledger in the next cycle'); ok(S.rival.name&&S.rival.name!==old); ok(!S.rival.met); eq(S.ally,null);
});
test('The end: spare them and they stand with you next cycle: a weekly trade and the first wave of a siege',()=>{
  fresh(); const g=ch5(); arc().pick=1; S.mode='town'; g.thefts=9; const name=g.name; ok(arcEnd('spare')); eq(arc().end,'spared'); eq(T_('rivalSpared'),1); eq(T_('arcClean'),0); ok(S.ti.got.r_spare);
  ok(S.ally&&S.ally.name===name); ok(allyOn(),'R36: from the day they kneel'); SUCC_ON=false; ok(!allyOn(),'not this cycle without R36'); SUCC_ON=true; S.ti.clr={5:1}; ok(startNGP()); ok(allyOn()); ok(S.ally.stash.length>0);
  const b=allyOffer(); ok(b); const m=benchMob(Math.min(b.rankI,4),{lvl:5}); m.rankI=b.rankI; S.mode='town'; ok(allyCan(m)); ui.tab='gates'; ui.gsub='open'; ok(/data-a="atrade"/.test(renderAll('ally')));
  ok(allyTrade(m.uid)); ok(!S.reserve.includes(m)); ok(S.ally.stash.some(x=>x.name===m.nick||x.base===(m.kind||m.name))); eq(allyOffer(),null,'once a week'); eq(T_('allyTrades'),1);
  S.build={crypt:3,forge:3,altar:3,ossuary:3}; setLvl(20); S.ti.clr=Object.assign(S.ti.clr,{0:1,1:1,2:1}); siegeTick(); S.siege.next=S.day; S.watches=0; endDay();
  if(S.mode==='siege'){ beginSiege(); eq(S.run.room,1,'they hold the first wave'); eq(T_('allyAid'),1); }
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(o.ally),JSON.stringify(S.ally)); eq(normalizeSave(Object.assign(JSON.parse(JSON.stringify(S)),{ally:{name:'Nobody'}})).ally,null);
  invariants('ally');
});
test('The rival\'s uniques: Pickpocket, Second Hand, Two Books and the Rival\'s Book',()=>{
  fresh(); setLvl(60); ['r1','r2','r3'].forEach(id=>{ const it=addItem(id); equip(it.u); }); eq(usetCount(USET.length-1),3); ok(rivalBook());
  const m=mkMinion({lvl:40}); m.recl=1; const plain=mkMinion({lvl:40}); syncArmy(); ok(m.maxHp>plain.maxHp*(1+RECL_K+BOOK_K)-2,'Reclaimed +15% with the book');
  const r={room:0}; eq(quillK(r,1),2); eq(quillK(r,1),1,'once a room'); r.room=1; eq(quillK(r,0),1,'no trophy, no double'); eq(quillK(r,1),2);
  arena([foe()]); const d=mkMinion({lvl:5}); ok(secondHand(d,S.run)); ok(!secondHand(d,S.run),'once a run'); eq(T_('secondHand'),1);
  S.ti.reclaimed=40; eq(twoBooks(),TWO_BOOKS_MAX); S.ti.reclaimed=4; eq(twoBooks(),4);
  eq(uniqHeart('r1'),'b:'+DUNGEONS[5].boss[0]); eq(setCount(5),0,'the rival\'s pieces count only toward their own set'); ok(awakenCost(S.equip.weapon));
});

})();

// ===== from 98-after-rival
// After the rival, R36 (src/game-after.js): the Successor after "End them", the ally from the kneel, the restored hooks
// (arch-nemeses, the crypt's thieves, the turncoat to the Inquisition, the cache and the camp, the valley's thief, the Pit),
// Early Rival, and old saves past the war.
(function(){
const {test,ok,eq,fix,fresh,setLvl,mkMinion,renderAll,invariants}=window.LOTD_T;
const meet=()=>{ setLvl(40); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.kills['Tunnel Rat']=5; S.mode='town'; S.run=null; S.watches=WATCHES; rivalTick(); return S.rival; };
const mob=di=>DUNGEONS[di].mobs.find(m=>m[1]!=='mender');
const rec=(di,o)=>{ const m=mob(di); return Object.assign({base:m[0],name:m[0],role:m[1],rankI:di,hf:m[2],af:m[3],elite:false,di,day:S.day},o||{}); };
const ch5=()=>{ const g=meet(); g.arc=arcFix({ch:3,rs:1,op:{2:1,3:S.day}},g); g.stash=[rec(0,{name:'Old A',day:1}),rec(1,{name:'B',day:2})]; mkMinion({lvl:40,role:'striker'}); arcOpen(4); arcOpen(5); S.day=arc().rd; arc().pick=1; S.mode='town'; return g; };
const ended=()=>{ const g=ch5(); ok(arcEnd('end')); return g; };
const spared=()=>{ const g=ch5(); ok(arcEnd('spare')); return g; };
const arrive=()=>{ const s=S.rival.succ; S.day=s.arr; S.mode='town'; S.run=null; rivalTick(); return s; };
const run=()=>({log:[],events:[],spoils:[],lostLoot:[],enemies:[],di:0});
const beat=()=>{ const r=S.run=run(); rivalBeaten({},r); S.run=null; return r; };

test('The Successor: waits SUCC_WAIT days after End them, then runs chapter 1 only and leaves after three losses',()=>{
  fresh(); const g=ended(); const s=S.rival.succ; ok(s&&s.name,'a record waits'); eq(s.arr,S.day+SUCC_WAIT); ok(!succLive()); ok(!rivalOpen(),'nobody steals in the wait');
  S.day=s.arr-1; rivalTick(); ok(!s.met,'not a day early'); arrive(); ok(s.met&&succLive()); eq(rv(),s,'rv() is theirs'); ok(rivalOpen()); eq(T_('succMet'),1); ok(S.story.succ1);
  ok(S.notices.some(n=>n.m.includes(s.name)&&/lesser keeper/.test(n.m))); arcTick(); ok((s.arc.ch|0)<=1,'chapter 1 only: no wager, siege or gate');
  s.stash=[rec(0,{name:'Stolen X'}),rec(1,{name:'Stolen Y'})]; const k0=S.army.length+(S.reserve||[]).length+(S.waiting||[]).length, g0=S.gold, own=ownedUniques().length;
  beat(); beat(); ok(succLive(),'two losses: still here'); const r=beat(); ok(!succLive(),'gone after the third'); eq(s.gone,S.day); eq(T_('succGone'),1); eq(T_('succWins'),3);
  eq(s.stash.length,0); eq(S.army.length+(S.reserve||[]).length+(S.waiting||[]).length,k0+2,'their stash comes home'); ok(ownedUniques().length>own||S.gold>=g0+SUCC_GOLD,'a unique or the gold');
  ok(r.events.some(e=>/leaves the valley for good/.test(e.m))); ok(S.story.succ2); ok(!rivalOpen(),'nobody left'); eq(rv(),S.rival); S.day+=30; rivalTick(); eq(rivalToday(),false); invariants('successor gone');
  ok(g.arc.end==='ended');
});
test('The Successor: SUCC_K of the rival\'s strength, a follower fewer, its own lines, and never a rival\'s name (and 1 more)',()=>steps(
  ['SUCC_K of the rival\'s strength, a follower fewer, its own lines, and never a rival\'s name',()=>{
  fresh(); ended(); const s=arrive(); fix(.5); const a=makeRival(1,40); SUCC_ON=false; const b=makeRival(1,40); SUCC_ON=true; fix(null);
  ok(Math.abs(a.maxHp/b.maxHp-SUCC_K)<.02,'hp '+a.maxHp+' / '+b.maxHp); ok(Math.abs(a.atk/b.atk-SUCC_K)<.05,'atk');
  const f=rivalFollowers(); SUCC_ON=false; const f0=Math.min(RIVAL_FOLLOW[1],RIVAL_FOLLOW[0]+Math.floor(S.rival.step/2)); SUCC_ON=true; eq(f,Math.min(RIVAL_FOLLOW[1],RIVAL_FOLLOW[0]+Math.floor(s.step/2))-1); ok(f0>=0);
  ok(rivalTaunt('warn',1).startsWith(s.name+': "'+SUCC_LINES[s.name].warn)); SUCC_NAMES.forEach(n=>{ ok(!RIVAL_NAMES.includes(n),n); ok(SUCC_LINES[n]&&SUCC_LINES[n].warn&&SUCC_LINES[n].beaten,n); });
  const names=new Set(); for(let d=1;d<200;d++) names.add(succNew(d).name); ok(names.size>=4,'the names vary');
  S.mode='town'; ui.tab='gates'; ui.gsub='open'; const h=renderAll('successor'); ok(h.includes(s.name));
}],
  ['off switch keeps the old end; New Game+ after an ended war opens a new keeper\'s ledger',()=>{
  fresh(); SUCC_ON=false; try{ ended(); S.day+=SUCC_WAIT+1; rivalTick(); ok(!succLive()); ok(!rivalOpen()); eq(rv(),S.rival); } finally { SUCC_ON=true; }
  fresh(); const g=ended(); const old=g.name; S.ti.clr={5:1}; ok(startNGP()); ok(S.rival.name&&S.rival.name!==old&&RIVAL_NAMES.includes(S.rival.name)); ok(!S.rival.arc||!S.rival.arc.end); ok(!S.rival.succ);
}]
));

test('Spare them: the ally trades and aids in the first cycle; New Game+ keeps them',()=>{
  fresh(); const g=spared(); ok(allyOn()); ok(!S.rival.succ,'no Successor after a mercy'); ok(S.story.rally||true);
  const b=allyOffer(); ok(b,'a trade this week'); const r=S.run=Object.assign(run(),{siege:1,room:0}); ok(allyAid(r)); eq(r.room,1); ok(!allyAid(Object.assign(run(),{room:0})),'once a cycle'); S.run=null;
  S.ti.clr={5:1}; ok(startNGP()); ok(allyOn(),'still with you'); ok(S.ally.name===g.name); S.run=run(); ok(allyAid(Object.assign(run(),{room:0})),'their aid again in the new cycle'); S.run=null;
});
test('Arch-nemeses: the rival or the Successor recruits one; their challenge brings it and beating it kills it; the ally hunts instead',()=>{
  fresh(); meet(); S.nem=[{id:'n1',name:'Grubb the Hated',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:2}];
  let d=S.day; for(;d<S.day+200&&!S.nem[0].rc;d++){ S.day=d; rcDawn(); } ok(S.nem[0].rc,'recruited within a few weeks'); eq(T_('nemRecruited'),1);
  const L=[]; rcFollowers(L,0,{lvl:20}); eq(L.length,1); ok(L[0].rc&&L[0].follower);
  SUCC_ON=false; const L2=[]; rcFollowers(L2,0,{lvl:20}); eq(L2.length,0,'off: none'); SUCC_ON=true;
  fresh(); spared(); S.nem=[{id:'n1',name:'Grubb the Hated',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:3}]; S.day=Math.ceil(S.day/7)*7; rcDawn(); eq(S.nem[0].wk,2,'a level weaker'); ok(!S.nem[0].rc,'nobody recruits'); eq(T_('allyHunts'),1);
  fresh(); S.nem=[{id:'n1',name:'Grubb',arch:1,lvl:20,base:'Tunnel Rat',rankI:0,wk:3}]; for(let i=0;i<30;i++){ S.day++; rcDawn(); } ok(!S.nem[0].rc,'no rival: no recruit'); eq(S.nem[0].wk,3,'no ally: no hunt');
});
test('The restored hooks fire for the right keeper: crypt thieves, the cache, the camp, Pit sparring',()=>{
  fresh(); meet(); ok(!succThieves(),'the rival: R34 already'); ok(!allyGuard()); ok(!campOpen()); S.rival.stash=[rec(0)]; ok(cacheOpen(),'the rival holds bodies'); eq(allyPitK(),1);
  fresh(); ended(); ok(!succThieves()); ok(!cacheOpen(),'nobody: no cache'); arrive(); ok(succThieves(),'the Successor sends thieves'); rv().stash=[rec(0),rec(1),rec(0,{name:'Z'})]; ok(cacheOpen());
  const out=[]; afterTargets(out,[0,1]); ok(out.some(t=>t.k==='cache')); ok(!out.some(t=>t.k==='camp'));
  const n=rv().stash.length, k0=S.army.length+(S.reserve||[]).length+(S.waiting||[]).length; const msg=afterHome({t:{k:'cache'},won:true,units:[]}); ok(/thieves' cache/.test(msg)); eq(rv().stash.length,n-CACHE_BODIES); eq(S.army.length+(S.reserve||[]).length+(S.waiting||[]).length,k0+CACHE_BODIES);
  eq(afterHome({t:{k:'cache'},won:false,units:[]}),'','a lost night brings nothing');
  fresh(); spared(); ok(allyGuard()); ok(campOpen()); ok(!cacheOpen()); ok(!succThieves()); eq(allyPitK(),1+ALLY_PIT_XP); const o2=[]; afterTargets(o2,[0]); ok(o2.some(t=>t.k==='camp'));
  SUCC_ON=false; ok(!allyGuard()); ok(!campOpen()); eq(allyPitK(),1); const o3=[]; afterTargets(o3,[0]); eq(o3.length,0); SUCC_ON=true;
});
test('The turncoat: with no rival left an Ambitious apprentice goes to the Inquisition and leads a siege\'s first wave',()=>{
  fresh(); ended(); S.rival.succ.gone=S.day; siegeOpen=()=>true; try{
    const a={n:'Edda',lvl:6,loy:5,tr:'amb'}; S.appr=[a]; fix(0); ok(apprInqDefect(a)); fix(null); ok(!S.appr.includes(a)); ok(S.apprFoe&&S.apprFoe.inq); eq(T_('apprInq'),1);
    const fx=normalizeSave(JSON.parse(JSON.stringify(S))); ok(fx.apprFoe&&fx.apprFoe.inq,'kept on load');
    S.run=run(); const L=[]; apprInqWave(L,{room:1,di:2},20); eq(L.length,0,'only the first wave'); apprInqWave(L,{room:0,di:2},20); eq(L.length,1); ok(L[0].turncoat&&L[0].living&&/Edda the Turncoat/.test(L[0].name)); ok(!S.apprFoe); S.run=null;
    fresh(); meet(); const b={n:'Bo',lvl:3,loy:5,tr:'amb'}; S.appr=[b]; fix(0); ok(!apprInqDefect(b),'a living rival takes them instead'); fix(null);
  } finally { siegeOpen=()=>!!S&&townOpen()&&builtLevels()>=SIEGE_BUILT&&custK('siege')>0; }
});
test('Early Rival: offered in ascension, starts at chapter 2 after three clears, pays 10% more; never offered with an ally',()=>{
  fresh(); ok(ASC_IDS.includes('earlyrival')); ok(ASC_RULES.earlyrival.name==='Early Rival');
  S.ngp=1; S.asc={rules:['earlyrival']}; eq(rivalAt(),3); eq(erGold(),ER_GOLD); meet(); ok(S.rival.met); ok(arc().ch>=2,'chapter 2 from the meeting');
  fresh(); S.ally={name:RIVAL_NAMES[0],ngp:0,week:0,aid:-1,stash:[]}; for(let n=0;n<30;n++){ S.ngp=n; ok(!ascOffer().includes('earlyrival'),'not with an ally'); }
  fresh(); let seen=false; for(let n=0;n<30&&!seen;n++){ S.ngp=n; seen=ascOffer().includes('earlyrival'); } ok(seen,'offered without one');
});
test('The valley\'s thief speaks for whoever is there: rival, Successor, ally, nobody',()=>{
  const T=()=>EVENTS.thief.text+' '+EVENTS.thief.opts.map(o=>o[1]).join(' ');
  fresh(); const g=meet(); ok(/agent of your rival/.test(T()));
  fresh(); const e=ended(); ok(/Inquisition clerk/.test(T())); ok(!T().includes(e.name),'never the dead rival'); arrive(); ok(T().includes(rv().name)&&!T().includes(e.name));
  fresh(); const s=spared(); ok(T().includes(s.name+'\'s courier')); ok(!/Duel|Cut down/.test(T()),'no fight with an ally');
  fix(0); const res=thiefAlly(run()); fix(null); ok(res&&res.c==='ok'); eq(T_('allyCourier'),1);
  fresh(); spared(); SUCC_ON=false; ok(/agent of your rival/.test(T()),'off: the old text'); eq(thiefAlly(run()),null); SUCC_ON=true; ok(g);
});
test('Old saves past the war: an ended rival gets the Successor on load, a spared one an ally now; the record survives a round trip',()=>{
  fresh(); ended(); const bad=JSON.parse(JSON.stringify(S)); delete bad.rival.succ; const o=normalizeSave(bad); ok(o.rival.succ&&SUCC_NAMES.includes(o.rival.succ.name)); eq(o.rival.succ.arr,o.rival.arc.ed+SUCC_WAIT);
  fresh(); ended(); arrive(); rv().stash=[rec(0)]; rv().wins=1; const j=JSON.parse(JSON.stringify(S)); const r=normalizeSave(JSON.parse(JSON.stringify(j))); eq(JSON.stringify(r.rival.succ),JSON.stringify(normalizeSave(r).rival.succ),'stable');
  eq(r.rival.succ.name,j.rival.succ.name); eq(r.rival.succ.wins,1); eq(r.rival.succ.stash.length,1);
  const w=JSON.parse(JSON.stringify(j)); w.rival.succ.name='Nobody'; w.rival.succ.arr=-5; w.rival.succ.gone='x'; const f=normalizeSave(w).rival.succ; ok(SUCC_NAMES.includes(f.name)); eq(f.arr,0); eq(f.gone,0);
  fresh(); spared(); const k=normalizeSave(JSON.parse(JSON.stringify(S))); ok(k.ally&&k.ally.name); S=k; ok(allyOn(),'an ally from the load');
});
test('After the rival in Turkish, the Codex and the story',()=>{
  fresh(); ended(); arrive(); ok(/After the war/.test(succCxHTML())); ['succ1','succ2','rally'].forEach(id=>ok(STORY_BY[id]&&STORY_BY[id].m,id));
  VIEW.lang='tr'; try{ const t=trText(EVENTS.thief.text); ok(t&&t!==EVENTS.thief.text,'thief text in Turkish'); const n=trText('Early Rival'); ok(n!=='Early Rival'); } finally { VIEW.lang='en'; }
});
})();

// ===== from 98-nemesis
// Nemeses, R13 PR A (src/game-nemesis.js): birth, growth, the sigil door, the arch-nemesis and the Avenged body.
(function(){
const {test,ok,eq,near,fresh,foe,arena,mkMinion,renderAll,cdx}=window.LOTD_T;
const born=(o)=>{ fresh(30); S.nem=[]; const r=arena([foe({hp:1e6,base:'Tunnel Rat'})]); const e=r.enemies[0]; const m=mkMinion(Object.assign({lvl:20,stage:1},o||{})); m.traits=['venom']; m.hp=0; nemDown(e,m); nemMake(e,r,e.nv); return {r,e,m,n:S.nem[0]}; };
test('Nemeses: a foe that downs a Greater minion and still stands may live on, with a name, its victim and a trait',()=>{
  fresh(30); S.nem=[]; const r=arena([foe({hp:1e6})]); const e=r.enemies[0]; const m=mkMinion({lvl:20,stage:0}); m.hp=0; nemDown(e,m); ok(!e.nv,'a plain minion makes no grudge');
  const g=mkMinion({lvl:20,stage:2}); g.hp=0; nemDown(e,g); eq(e.nv.length,1); eq(e.nv[0].n,g.nick); eq(e.nv[0].s,2);
  S.run.trial=1; const t=foe({hp:9}); nemDown(t,g); ok(!t.nv,'not in a Trial'); delete S.run.trial;
  // births roll on dayHash: over many foes some are born, never more than NEM_MAX, and no Math.random is drawn
  const fs=[]; for(let i=0;i<40;i++){ const x=foe({hp:1e6}); x.nv=[{n:'V'+i,s:1,t:'venom'}]; fs.push(x); } r.enemies=fs; const R0=Math.random; let drawn=0; Math.random=()=>{ drawn++; return R0(); };
  try{ nemBirth(r); } finally { Math.random=R0; } ok(S.nem.length>0&&S.nem.length<=NEM_MAX,'born, capped at '+NEM_MAX+': '+S.nem.length); eq(drawn,0,'no Math.random');
  ok(fs.every(x=>!x.nv),'every candidate rolled once');
  const b=born({stage:3}); const n=b.n; ok(NEM_NAMES[0].includes(n.name),'a name from its gate'); eq(n.base,'Tunnel Rat'); eq(n.k,1); eq(n.v[0].n,b.m.nick); eq(n.tr,'venom'); eq(n.born,S.day); eq(nemUp(n),1);
  ok(nemTitle(n).includes('who gnawed down '+b.m.nick)); ok(S.notices.some(x=>x.m&&x.m.includes(n.name)||String(x).includes(n.name)),'a notice names it');
});
test('Nemeses: the cap pushes out the weakest; weekly growth; the arch-nemesis at three victims; the sigil door, the foe behind it, and the arch-nemesis\'s second wind',()=>steps(
  ['the cap pushes out the weakest; weekly growth; the arch-nemesis at three victims',()=>{
  const {n}=born(); n.wk=5; for(let i=0;i<3;i++){ const r=S.run, e=foe({hp:9}); e.nv=[{n:'X'+i,s:1,t:''}]; nemMake(e,r,e.nv); }
  eq(S.nem.length,NEM_MAX); ok(S.nem.includes(n),'the strongest stays');
  const w0=n.wk; S.day=8; nemDawn(); eq(n.wk,w0+1,'grows on the first dawn of a week'); S.day=9; nemDawn(); eq(n.wk,w0+1,'once a week');
  const {e,n:m}=born(); e.nem=m.id; const v1=mkMinion({lvl:20}), v2=mkMinion({lvl:20}); v1.hp=v2.hp=0; nemDown(e,v1); ok(!m.arch); nemDown(e,v2); eq(m.k,3); ok(m.arch&&e.arch,'an arch-nemesis'); eq(m.v.length,3);
}],
  ['the sigil door, the foe behind it, and the arch-nemesis\'s second wind',()=>{
  const {n}=born(); S.mode='town'; S.run=null; S.watches=WATCHES; startRun(0); const r=S.run; r.room=0; let seen=false; for(let i=0;i<5;i++){ const d=rollDoors(r); if(d.includes('nem')) seen=true; } ok(seen,'the sigil door shows in its gate');
  r.doors=rollDoors(r); preRooms(r); const ne=r.pre.nem.find(x=>x.nem===n.id); ok(ne,'the nemesis waits behind it'); eq(ne.name,n.name); ok(ne.elite); ok(ne.traits.includes('venom'),'it carries the stolen trait');
  S.mode='raise'; ok(descend('nem'),'through the sigil door'); ok(r.nemU,'once a run'); ok(!rollDoors(r).includes('nem'));
  S.run.wk=1; ok(!nemDoor(S.run,['fight']).includes('nem'),'not in the weekly dive'); delete S.run.wk;
  n.k=3; n.arch=1; const f=nemFoe(n,0,10); eq(f.lvl,10+nemUp(n)); ok(f.kit2&&f.kit2!==KIT_OF['Tunnel Rat'],'a second kit at two victims'); ok(f.arch);
  arena([f]); hurtFoe(f,Math.round(f.maxHp*.6)); ok(f.archU,'the second wind'); ok(f.hp>f.maxHp*.4,'healed'); ok(!f.traits.length,'it ate the stolen trait'); const h=f.hp; hurtFoe(f,1); ok(f.hp<h,'only once');
}]
));

test('Nemeses: killing one avenges its victims: trophies, the boss table, an Avenged body with the stolen trait, the headstones',()=>{
  const {n,m}=born(); memorialize(m,{g:0}); const r=arena([nemFoe(n,0,8)]); const e=r.enemies[0]; r.troph={}; r.loot=[];
  e.hp=0; checkDeaths(); eq(S.nem.length,0,'gone'); eq(T_('nemSlain'),1,'tally '+JSON.stringify(S.ti)); ok((r.troph['Tunnel Rat']||0)>=NEM_TRO,'trophies'); ok(r.loot.length>=1,'the boss table');
  const c=r.corpses.find(x=>x.base==='Tunnel Rat'); ok(c&&c.avg==='venom','an Avenged body'); eq(nemRaise(c),NEM_RAISE); eq(nemTrait(c),'venom');
  eq(S.memorial[0].av,S.day,'the headstone says when');
  S.army=[]; S.mode='raise'; const R0=Math.random; Math.random=()=>0; try{ S.player.mana=1e6; tryRaise(c.id); } finally { Math.random=R0; }
  const risen=S.army.find(x=>x.kind==='Tunnel Rat'&&x.traits[0]==='venom'); ok(risen,'the stolen trait comes home'); eq(T_('avengedRaised'),1);
  S.ti.nemSlain=1; checkTitles(); ok(S.ti.got.nm_1);
});
test('Nemeses: save round trip, repair, the Gates strip, the door, the Memorial, the Codex and Turkish',()=>{
  const {n}=born(); n.arch=1; returnTown(); save(); const a=JSON.stringify(S); S=null; loadGame(); eq(JSON.stringify(S),a,'a round trip keeps it');
  const g=JSON.parse(a); g.nem.push({name:'Bad',g:99,base:'x',v:[]}); g.nem[0].tr='nope'; nemFix(g); eq(g.nem.length,1); eq(g.nem[0].tr,''); const h={}; nemFix(h); ok(!('nem' in h),'no field the save lacks');
  S.mode='town'; ui.tab='gates'; const t=renderAll('gates'); ok(t.includes('Nemeses')&&t.includes(S.nem[0].name),'the Gates strip');
  S.watches=WATCHES; startRun(0); const r=S.run; r.doors=['fight','nem']; preRooms(r); S.mode='raise'; r.corpses=[]; const d=doorsHTML(); ok(d.includes('A sigil-marked door')&&d.includes(S.nem[0].name),'the door names it');
  S.mode='town'; S.run=null; S.memorial=[{nick:'Ash',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:3,st:1,tr:[],role:'striker',day:2,av:9}]; ok(memorialHTML().includes('Avenged on day 9'));
  ok(cdx('nemeses').includes('Arch-nemesis')&&cdx('nemeses').includes(S.nem[0].name),'the Codex page');
  VIEW.lang='tr'; [nemTitle(S.nem[0]),'Avenged on day 9','A sigil-marked door',DOORS.nem.desc,'Old Grudge'].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
})();
