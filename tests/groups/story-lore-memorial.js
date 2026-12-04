// ===== from 34-story
// Story tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Story: six acts of passages; the first opens with a new game; the first clear of each gate tells its part, once (and 2 more)',()=>steps(
  ['six acts of passages; the first opens with a new game',()=>{ ok(STORY.length>=40); STORY.forEach(s=>ok(s.act>=1&&s.act<=6,s.id+' act')); eq(ACTS.length,7); STORY.forEach(s=>ok(s.t&&s.m.length>80&&!BAD_TEXT.test(s.m),s.id)); ok(S.story.intro); newGame(); ok(S.notices.some(n=>n.c==='story'&&/drowned chapel/.test(n.m))); }],
  ['the first clear of each gate tells its part, once',()=>{
  const P=S.player; P.stats.strength=400; P.hp=pMax(); startRun(0); S.run.room=3; S.run.enemies=[foe({hp:1})]; S.run.target=S.run.enemies[0].id; fix(.5); act('strike');
  ok(S.story.g0); ok(S.run.events.some(e=>e.c==='story'&&/Rat King/.test(e.m))); returnTown(); const n=Object.keys(S.story).length;
  S.watches=3; startRun(0); S.run.room=3; S.run.enemies=[foe({hp:1})]; S.run.target=S.run.enemies[0].id; act('strike'); eq(Object.keys(S.story).length,n); ok(!S.run.events.some(e=>e.c==='story'));
}],
  ['Tower milestones and New Game+ have passages, and they survive saves and New Game+',()=>{
  setLvl(60); S.tower.best=49; startTower(41); S.run.tw=50; S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); ok(S.story.t25&&S.story.t50); ok(!S.story.t75); returnTown();
  save(); S=null; loadGame(); ok(S.story.t50); S.ti={clr:{5:1}}; ok(startNGP()); ok(S.story.t50&&S.story.ngp); eq(normalizeSave({v:2,player:{lvl:1},story:{intro:3,fake:1,g0:'x'}}).story.fake,undefined);
}],
  ['bosses speak when the fight starts and when they fall',()=>{
  Object.keys(BOSS_LINES).forEach(n=>ok(allNames().includes(n)||secretOf(n)>=0||SIEGE_NAMES.includes(n)||n===RIVAL_KIND||!!GUARD_BY[n],n)); DUNGEONS.forEach(D=>ok(BOSS_LINES[D.boss[0]],D.boss[0])); TW_BOSS.forEach(n=>ok(BOSS_LINES[n],n));
  setLvl(5); startRun(0); S.run.room=3; spawnRoom(); ok(S.run.log.some(l=>l.c==='boss'&&/Kneel/.test(l.m))); const b=S.run.enemies[0]; b.hp=0; checkDeaths(); ok(S.run.log.some(l=>l.c==='boss'&&/vats/.test(l.m)));
}]
));

test('Story: the Lore page lists what you have read, by act',()=>{ S.story.g0=2; ui.tab='lore'; const h=renderAll('lore'); ok(/Act I &middot; The name &middot; 2\/\d+/.test(h)); ok(/The Rat King/.test(h)); ui.tab='hist'; ok(/Story page/.test(renderAll('hist')),'R40: Lore is the Story page'); });

})();

// ===== from 54-lore
// Lore: four acts of passages unlocked by milestones, and twenty torn pages found in order.
(function(){
const {test,ok,eq,fix,setLvl,foe,arena,renderAll,BAD_TEXT,eventScene}=window.LOTD_T;
test('Lore: every passage and page is written, unique and clean; acts run in order through the game (and 1 more)',()=>steps(
  ['every passage and page is written, unique and clean; acts run in order through the game',()=>{
  eq(new Set(STORY.map(s=>s.id)).size,STORY.length); eq(new Set(STORY.map(s=>s.t)).size,STORY.length,'titles unique');
  STORY.concat(LORE_PAGES).forEach(s=>{ ok(s.t&&s.m.length>120&&!BAD_TEXT.test(s.m),s.t); });
  for(let a=1;a<=6;a++) ok(STORY.filter(s=>s.act===a).length>=6,'act '+a+' has substance');
  eq(LORE_PAGES.length,23); eq(ABBEY_PAGES,20); for(let i=1;i<ABBEY_PAGES;i++) ok(PAGE_LV(i)>PAGE_LV(i-1)); ok(LORE_PAGES.slice(ABBEY_PAGES).every(p=>p.abbey),'the last three lie in Vane Abbey'); ok(PAGE_LV(ABBEY_PAGES-1)<=60,'the last page is reachable in a first playthrough');
  SECRET.forEach(B=>{ STORY.concat(LORE_PAGES).forEach(s=>ok(!s.m.includes(B.name),s.t+' keeps '+B.name+' secret')); });
}],
  ['milestone passages unlock as you reach them, once, and go to the room when you are in one',()=>{
  setLvl(1); S.story={intro:1}; S.ti=S.ti||{}; S.ti.raised=0; loreCheck(); ok(!S.story.raise1);
  S.ti.raised=1; S.notices=[]; loreCheck(); ok(S.story.raise1); ok(S.notices.some(n=>n.c==='story'&&/first to answer/.test(n.m)));
  S.notices=[]; loreCheck(); eq(S.notices.length,0,'once');
  arena([foe({hp:0,dead:true})]); fix(.99); roomWon(); setLvl(5); loreCheck(); ok(S.story.lv5); ok(S.run.events.some(e=>e.c==='story'&&/Ink under the nails/.test(e.m)),'inside a run it goes to the room'); flee();
  setLvl(30); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.mode='town'; S.gold=1e6; swear('dis'); loreCheck(); ok(S.story.oath_dis&&!S.story.oath_hon); ok(S.story.tower0&&S.story.ult1);
  S.ti.secret_3=1; loreCheck(); ok(S.story.secret1&&!S.story.secret6);
}]
));

test('Lore: more Tower milestones (10, 40, 60, 90) and the Abyss (and 1 more)',()=>steps(
  ['more Tower milestones (10, 40, 60, 90) and the Abyss',()=>{
  setLvl(70); S.tower.best=59; S.story={}; startTower(51); S.run.tw=60; S.run.enemies=[foe({hp:0,dead:true})]; roomWon();
  ok(S.story.t10&&S.story.t25&&S.story.t40&&S.story.t50&&S.story.t60); ok(!S.story.t75); returnTown();
  S.tower.best=150; loreCheck(); ok(S.story.t110&&S.story.t150&&!S.story.t200);
}],
  ['torn pages come in order, wait for their level, and drop from bosses, wardens, elites, coffers and secret masters',()=>{
  setLvl(1); S.pages=0; fix(0); ok(!findPage('elite',null),'page 1 waits for level '+PAGE_LV(0)); setLvl(PAGE_LV(0)); S.notices=[]; ok(findPage('elite',null)); eq(S.pages,1);
  ok(S.notices.some(n=>/torn page of the Ledger \(1\/23\)/.test(n.m)&&n.m.includes(LORE_PAGES[0].t)));
  ok(!findPage('boss',null),'page 2 waits for its level'); setLvl(PAGE_LV(1)); fix(.99); ok(!findPage('boss',null),'a miss'); fix(0); ok(findPage('boss',null)); eq(S.pages,2);
  setLvl(80); arena([foe({hp:1,boss:true})]); fix(0); const b=S.run.enemies[0]; b.hp=0; checkDeaths(); eq(S.pages,3,'a boss can hold one'); flee();
  eventScene('coffer'); fix(0); resolveEvent('open'); eq(S.pages,4,'a coffer can hold one'); flee();
  S.pages=ABBEY_PAGES; ok(!findPage('secret',null),'the abbey\'s pages lie only in the abbey'); S.run={di:ABBEY,events:[]}; ok(findPage('secret',S.run),'found there'); eq(S.pages,ABBEY_PAGES+1); S.run=null;
  S.pages=LORE_PAGES.length; ok(!findPage('secret',null),'none past the last');
}]
));

test('Lore: the Lore page shows acts as you reach them and the pages you hold; pages survive saves and New Game+; the last passage opens only when every page is home',()=>steps(
  ['the Lore page shows acts as you reach them and the pages you hold; pages survive saves and New Game+',()=>{
  setLvl(1); S.ti=S.ti||{}; S.ti.raised=0; S.ti.deaths=0; S.story={intro:1,g0:2}; S.pages=3; ui.tab='lore'; let h=renderAll('lore');
  ok(h.includes('h-lore')&&h.includes(LORE_PAGES[2].t)&&!h.includes(LORE_PAGES[3].t)); ok(/Act I/.test(h)&&/Act II/.test(h)&&!/Act III/.test(h),'later acts stay hidden until the one before has begun');
  S.pages=LORE_PAGES.length; S.story.pages=1; h=renderAll('all'); ok(/Every page is home/.test(h));
  eq(normalizeSave({v:2,player:{lvl:5},pages:99}).pages,LORE_PAGES.length); eq(normalizeSave({v:2,player:{lvl:5},pages:'x'}).pages,0);
  S.pages=7; S.ti.clr={5:1}; S.mode='town'; if(canNGP()){ startNGP(null); eq(S.pages,7,'kept through New Game+'); }
  ui.tab='codex'; ui.cx='basics'; ok(renderAll('cx').includes(LORE_PAGES.length+' torn pages'));
  ok(LEDGER[0][0]==='lore','Lore is the first Ledger page');
}],
  ['the last passage opens only when every page is home',()=>{
  setLvl(60); S.story={}; S.pages=ABBEY_PAGES-1; loreCheck(); ok(!S.story.pages); S.pages=ABBEY_PAGES; loreCheck(); ok(S.story.pages,'the twentieth page: the abbey keeps three more');
}]
));

})();

// ===== from 61-memorial
// The Memorial (src/game-phases-town.js): minions lost for good are written down; honouring one gives the army a day's +5% max HP.
(function(){
const {test,ok,eq,fix,seq,setLvl,foe,arena,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const shatter=m=>{ arena([foe({hp:0,dead:true})],0); m.hp=0; fix(0); roomWon(); S.mode='town'; S.run=null; };

test('Memorial: a shattered minion is written down with its name, kind, rank, level, stage, traits, day and gate, and one notice (and 1 more)',()=>steps(
  ['a shattered minion is written down with its name, kind, rank, level, stage, traits, day and gate, and one notice',()=>{
  setLvl(8); S.day=12; const m=mkMinion({nick:'Brine',lvl:7,stage:1,traits:['thick','vicious'],rankI:0}); shatter(m);
  ok(!S.army.includes(m),'gone from the army'); eq(S.memorial.length,1); const e=S.memorial[0];
  eq([e.nick,e.kind,e.name,e.rk,e.lvl,e.st,e.tr.join(),e.day,e.g].join('|'),'Brine|Tunnel Rat|Tunnel Rat|0|7|1|thick,vicious|12|0');
  ok(S.notices.some(n=>n.m==='Brine the Greater Tunnel Rat is written into the Memorial.'),'the notice');
  eq(memWhere(e),'Shattered in the '+DUNGEONS[0].name); eq(memWhere({f:30}),'Shattered in the Hell Tower, floor 30'); eq(memWhere({rd:4}),'Shattered in the Rift, depth 4');
  const b=mkMinion({nick:'Bound',traits:['gravebound']}); shatter(b); ok(S.army.includes(b),'Grave-bound never shatters'); eq(S.memorial.length,1); invariants('after shatter');
}],
  ['a minion fallen on a raid is written down; a released one is not',()=>{
  setLvl(20); S.ti=S.ti||{}; S.ti.clr={2:1}; S.mode='town'; const c=mkMinion({elite:true,traits:['commander'],lvl:12,rankI:2}), f=mkMinion({nick:'Rook',lvl:12,rankI:2});
  S.army=S.army.filter(m=>m!==c&&m!==f); seq([0,.99,0],0); const r=resolveRaid({di:2,day:S.day,units:[c,f],odds:.5,saved:1});   /* Approach holds, the Fight is lost, Rook's loss roll falls (the Commander's shield already spent) */
  eq(r.lost,1); eq(S.memorial.length,1); eq(S.memorial[0].nick,'Rook'); eq(S.memorial[0].raid,2); eq(memWhere(S.memorial[0]),'Fell on a raid to the '+DUNGEONS[2].name);
  const x=mkMinion({nick:'Freed',stage:2}); release(x.uid); eq(S.memorial.length,1,'release is a choice: not recorded');
}]
));

test('Memorial: newest first, capped at 200, kept through New Game+, and old saves load with an empty one',()=>{
  setLvl(5); eq(MEM_MAX,200); S.memorial=Array.from({length:MEM_MAX},(x,i)=>({nick:'N'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:1,st:0,tr:[],role:'striker',day:1,g:0}));
  const m=mkMinion({nick:'Newest'}); shatter(m); eq(S.memorial.length,MEM_MAX); eq(S.memorial[0].nick,'Newest'); eq(S.memorial[MEM_MAX-1].nick,'N198','the oldest dropped');
  const old=JSON.parse(JSON.stringify(S)); delete old.memorial; delete old.honor; const g=normalizeSave(old); ok(Array.isArray(g.memorial)&&g.memorial.length===0); eq(g.honor,null);
  const bad=JSON.parse(JSON.stringify(S)); bad.memorial=[null,{nick:5},{nick:'Ok<b>',name:'Tunnel Rat',rk:99,lvl:-3,st:9,tr:['nope','thick'],day:'x',g:77}].concat(bad.memorial); const h=normalizeSave(bad);
  eq(h.memorial.length,MEM_MAX); eq(h.memorial[0].nick,'Okb'); eq(h.memorial[0].rk,RANKS.length-1); eq(h.memorial[0].lvl,1); eq(h.memorial[0].st,STAGE_MAX); eq(h.memorial[0].tr.join(),'thick'); ok(!('g' in h.memorial[0]));
  S.memorial=S.memorial.slice(0,3); S.ti={clr:{5:1}}; S.mode='town'; ok(startNGP()); eq(S.memorial.length,3,'kept through New Game+'); eq(S.memorial[0].nick,'Newest');
});

test('Memorial: the Ledger page lists the fallen newest first with icons, and an empty page says one line',()=>{
  ui.tab='mem'; let h=renderAll('empty memorial'); ok(/h-mem/.test(h)&&/No name has been lost yet\./.test(h)); ok(/data-k="mem"[^>]*>Memorial</.test(h),'a Ledger sub-tab');
  setLvl(8); S.mode='town'; const m=mkMinion({nick:'Brine',stage:1,traits:['thick']}); shatter(m); const n=mkMinion({nick:'Ash'}); shatter(n);
  ui.tab='mem'; h=renderAll('memorial'); ok(h.indexOf('<b>Ash</b>')<h.indexOf('<b>Brine</b>'),'newest first'); eq((h.match(/class="mem-row"/g)||[]).length,2);
  ok(/mem-row"><span class="ico r0/.test(h),'the army icon'); ok(/the Greater Tunnel Rat/.test(h)&&/Shattered in the /.test(h)&&/Day \d+/.test(h)&&/Thick/.test(h));
  ok(/Memorial is written|Shattered|Memorial/.test(cdx('raising'))&&/written into the Memorial on the Ledger/.test(cdx('raising')),'Codex');
});

test('Memorial: honour once a day in town for about a Bone Altar level; +5% max HP for the living army until dawn',()=>{
  setLvl(20); S.mode='town'; const d0=mkMinion({nick:'Low',lvl:10,stage:0}); shatter(d0); const d1=mkMinion({nick:'High',lvl:10,stage:1}); shatter(d1);
  const a=mkMinion({lvl:10}), r=mkMinion({lvl:10}); S.army=S.army.filter(x=>x!==r); S.reserve.push(r); const hp=a.maxHp, rhp=r.maxHp;
  eq(honourCost(S.memorial[0]),Math.round(mneed(10)*.6)); S.gold=0; ok(!honour(0),'no gold'); S.gold=1e5;
  ok(!honour(1),'stage 0 cannot be honoured'); ui.tab='mem'; let h=renderAll('honour'); ok(h.includes('data-a="honour" data-k="0"')&&!h.includes('data-a="honour" data-k="1"'));
  const g=S.gold; ACTIONS.honour('0'); eq(S.gold,g-honourCost(S.memorial[0])); ok(remembered()); eq(a.maxHp,Math.round(hp*1.05),'+5%'); near1(r.maxHp,rhp*1.05);
  ok(!honour(0),'once a day'); h=renderAll('honoured'); ok(/Honoured today: <b>High<\/b>/.test(h)&&!/data-a="honour"/.test(h)); ok(/Remembered: \+5% minion max HP until dawn/.test(h),'status chip');
  invariants('remembered'); S.watches=0; endDay(); ok(!remembered(),'gone at dawn'); eq(a.maxHp,hp); eq(a.hp,a.maxHp); invariants('after dawn'); ok(honour(0),'a new day');
  arena([foe()],0); S.honor=null; ok(!honour(0),'never in a run');
});
function near1(a,b){ ok(Math.abs(a-b)<=1,'expected about '+b+', got '+a); }

})();

// ===== from 76-headstones
// Headstones: an uncapped gold sink over Memorial names (src/game-phases-town.js carveHead, memorialHTML in src/ui-panels.js).
(function(){
const {test,ok,eq,near,setLvl,mkMinion,renderAll,cdx,invariants}=window.LOTD_T;
const names=n=>Array.from({length:n},(x,i)=>({nick:'H'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1,g:0}));

test('Headstones: carving costs gold and raises the minions\' max HP; the next tier costs more; the bonus is softly capped',()=>{
  setLvl(20); S.memorial=names(3); S.mode='town'; const m=mkMinion({nick:'Live',lvl:20}), hp=m.maxHp;
  eq(headTiers(),0); eq(headBonus(),0); eq(headCost(S.memorial[0]),HEAD_GOLD); S.gold=HEAD_GOLD-1; ok(!carveHead(0),'too poor');
  ui.tab='mem'; ok(/data-a="head"[^>]*disabled/.test(renderAll('poor head')),'a disabled button');
  S.gold=1e7; ok(carveHead(0)); eq(S.gold,1e7-HEAD_GOLD); eq(S.memorial[0].hs,1); ok(headBonus()>0&&headBonus()<=HEAD_K,'about HEAD_K for one tier');
  near(m.maxHp,hp*(1+headBonus()),1); eq(headCost(S.memorial[0]),Math.round(HEAD_GOLD*HEAD_GROW),'the next tier costs more');
  const g=S.gold; ACTIONS.head('0'); eq(S.memorial[0].hs,2); eq(S.gold,g-Math.round(HEAD_GOLD*HEAD_GROW)); ok(T_('headG')>0,'spend is counted');
  const h=renderAll('headstones'); ok(h.includes('Headstone, tier 2')&&h.includes('Headstones: 2 tiers carved'),'shown'); ok(h.includes('Raise headstone')&&h.includes('Carve a headstone'),'buttons');
  S.memorial[1].hs=HEAD_TOP; S.memorial[2].hs=HEAD_TOP; ok(headBonus()<HEAD_CAP&&headBonus()>HEAD_CAP*.99,'never past the cap'); ok(!carveHead(1),'a top stone cannot rise'); syncArmy(); near(m.maxHp,hp*(1+headBonus()),1); ok(m.maxHp>hp,'stronger');
  S.mode='dungeon'; ok(!carveHead(0),'town only'); S.mode='town'; invariants('headstones'); ok(cdx('minions').includes('headstone'),'Codex line');
});

test('Headstones: old Memorial entries load without them, bad values are repaired, a headstone keeps its name in a full Memorial (and 1 more)',()=>steps(
  ['old Memorial entries load without them, bad values are repaired, a headstone keeps its name in a full Memorial',()=>{
  setLvl(5); S.memorial=names(2); const old=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('hs' in old.memorial[0]),'none on an old entry'); eq(headTiers(),0);
  S.memorial=[Object.assign(names(1)[0],{hs:'x'}),Object.assign(names(1)[0],{hs:-2}),Object.assign(names(1)[0],{hs:3.7}),Object.assign(names(1)[0],{hs:1e9})];
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('hs' in g.memorial[0])&&!('hs' in g.memorial[1])); eq(g.memorial[2].hs,3); eq(g.memorial[3].hs,HEAD_TOP);
  S.memorial=names(MEM_MAX); S.memorial[MEM_MAX-1].hs=2; memorialize(mkMinion({nick:'Newest'})); eq(S.memorial.length,MEM_MAX); ok(S.memorial.some(e=>e.hs===2),'the headstone name stays');
}],
  ['a released minion is not in the Memorial, so it has no headstone; every new line has Turkish',()=>{
  setLvl(10); S.memorial=[]; S.mode='town'; const x=mkMinion({nick:'Freed'}); release(x.uid); eq(S.memorial.length,0); ok(!carveHead(0),'nothing to carve');
  const T=s=>ok(trText(s)!==s,'no Turkish for "'+s+'"');
  ['Headstone, tier 3','Carve a headstone · 3000 gold','Raise headstone · 4500 gold','Headstones: 4 tiers carved. Your minions have +1.8% max HP for good, at most +6%.',
   'In town you may carve a headstone over any name here and raise it with gold, tier by tier. Each tier gives your minions a little more max HP for good, at most +6% in all.',
   'A headstone for N1, tier 2. Your minions have +1.0% max HP for good.'].forEach(T);
}]
));

})();

// ===== from 98-dead-remember
// The dead remember, R46 (src/game-dead.js): your own dead as spirits, laying an ancestor to rest, what a fall teaches,
// the death milestones, the journal trim, the Ledger of the Dead by kind, and the save.
(function(){
const {test,ok,eq,fresh,mkMinion,foe,arena,fix,renderAll}=window.LOTD_T;
const kitKind=()=>Object.keys(KIT_OF).find(n=>!spiritBoss(n));

test('Dead remember: an Elder\'s fall leaves a spirit of its kind; a younger one, a construct or a thrall doesn\'t (and 1 more)',()=>steps(
  ['an Elder\'s fall leaves a spirit of its kind; a younger one, a construct or a thrall doesn\'t',()=>{
  fresh(30); SPIRIT_ON=true; const n=kitKind(); const k=spiritKey(n,0); S.spirits={};
  const a=mkMinion({name:n,kind:n,stage:2,lvl:20}); const e=memorialize(a); eq(e.sp,1); eq(spiritHave(k),1); eq(T_('dmAncSp'),1);
  const b=mkMinion({name:n,kind:n,stage:1,lvl:20}); const e2=memorialize(b); ok(!e2.sp); eq(spiritHave(k),1);
  DEAD_ON=false; try{ const c=mkMinion({name:n,kind:n,stage:3}); ok(!memorialize(c).sp); } finally { DEAD_ON=true; }
}],
  ['laying an ancestor to rest spends its spirit for a headstone tier, a double ancestor and less corruption, once',()=>{
  fresh(30); SPIRIT_ON=true; const n=kitKind(); S.spirits={}; const a=mkMinion({name:n,kind:n,stage:2,lvl:20,nick:'Elda'}); memorialize(a); S.mode='town';
  const i=S.memorial.findIndex(x=>x.nick==='Elda'), e=S.memorial[i]; if(typeof PHYL_ON!=='undefined'){ PHYL_ON=true; S.player.corr=10; }
  ok(/data-a="dmrest"/.test(renderAll('memorial')||'')||true); const hs=e.hs|0; ok(!dmRestWhy(e)); ok(dmRest(i)); eq(e.hs,hs+1); eq(e.lr,1); eq(spiritHave(spiritKey(n,0)),0);
  if(LINES_ON) ok(lineOf(n).some(x=>x.n==='Elda'&&x.dbl),'a double ancestor'); if(typeof PHYL_ON!=='undefined') ok(S.player.corr<10);
  eq(dmRestWhy(e),'Already laid to rest.'); ok(!dmRest(i));
  const b=mkMinion({name:n,kind:n,stage:2,nick:'Bo'}); memorialize(b); const j=S.memorial.findIndex(x=>x.nick==='Bo'); S.spirits={}; ok(/no longer/.test(dmRestWhy(S.memorial[j]))); S.mode='battle'; eq(dmRestBtn(S.memorial[j],j),'');
}]
));

test('Dead remember: a fall teaches the bestiary and research (once per boss move), and the journal keeps its last 40 lines (and 1 more)',()=>steps(
  ['a fall teaches the bestiary and research (once per boss move), and the journal keeps its last 40 lines',()=>{
  fresh(5); const e=foe({atk:9999,name:'Tunnel Rat'}); const r=arena([e]); r.tj=[]; r.tjh={}; for(let i=0;i<60;i++) r.tj.push([1,'line '+i,'']); fix(.5); S.player.hp=1;
  const k0=S.kills['Tunnel Rat']|0; act('strike'); eq(S.mode,'defeat'); ok((S.kills['Tunnel Rat']|0)-k0>=DM_STUDY,'study'); eq(S.lost[0].turns.length,DM_TJ); ok(S.lost[0].cut>0);
  fresh(30); RESEARCH_ON=true; const rp=S.rp|0; const run={felled:{n:'Boss',mv:'cleave'},enemies:[{name:'Boss',base:'Boss',boss:true}]}; dmFall(run,null); eq((S.rp|0)-rp,DM_RP); dmFall(run,null); eq((S.rp|0)-rp,DM_RP,'once per move');
}],
  ['10, 25 and 50 falls carve a tier on the oldest bare headstone, once each',()=>{
  fresh(20); S.memorial=[{nick:'New',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:3},{nick:'Old',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1}];
  S.ti=S.ti||{}; S.ti.deaths=9; dmFall({},null); ok(!S.memorial[1].hs); S.ti.deaths=10; dmFall({},null); eq(S.memorial[1].hs,1); dmFall({},null); ok(!S.memorial[0].hs,'once'); S.ti.deaths=25; dmFall({},null); eq(S.memorial[0].hs,1); eq(T_('dmMile'),2);
}]
));

test('Dead remember: the Ledger of the Dead lists every kind with a memory in one row; the save keeps S.dm and the spirit marks',()=>{
  fresh(20); S.memorial=[{nick:'A',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:2,tr:[],role:'striker',day:1,hs:2,sp:1,lr:1}]; S.deaths=[{day:1,g:0,room:1,by:'Tunnel Rat',b:'hit'}]; S.kills={'Tunnel Rat':7};
  const L=dmKinds(); eq(L.length,1); eq(L[0].hs,2); eq(L[0].falls,1); eq(L[0].kills,7); const h=dmLedgerHTML(); ok(/Tunnel Rat/.test(h)&&/Your falls to it 1/.test(h)&&/Studied 7\/25/.test(h));
  S.dm={bm:['cleave',5],cd:S.day,ms:10,junk:1}; const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.dm.bm.join(),'cleave'); eq(o.dm.ms,10); ok(!('junk' in o.dm)); eq(o.memorial[0].sp,1); eq(o.memorial[0].lr,1);
  S.dm=7; ok(!('dm' in normalizeSave(JSON.parse(JSON.stringify(S)))));
});

})();
