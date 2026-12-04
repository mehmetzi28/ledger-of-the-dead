// ===== from 49-play-test-fixes
// Play-Test Fixes tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Play-test: Call the Swarm never adds a second enemy mender (bug found in play-testing) (and 2 more)',()=>steps(
  ['Call the Swarm never adds a second enemy mender (bug found in play-testing)',()=>{
  const b=bossFight(0); const m=foe({role:'mender',name:'Marrow Mite',base:'Marrow Mite'}); S.run.enemies.push(m); seed(7);
  for(let i=0;i<40;i++){ b.summoned=0; S.run.enemies=S.run.enemies.filter(e=>e===b||e===m); summonAdd(b); ok(S.run.enemies.filter(e=>e.role==='mender'&&e.hp>0).length<=1,'try '+i); }
}],
  ['notes clear when a run starts, and titles earned together make one note and a banner',()=>{
  notify('old news'); S.watches=3; startRun(0); eq(S.notices.length,0,'old notes gone'); flee();
  S.notices=[]; MOMENTS.length=0; S.ti=S.ti||{}; S.ti.raised=1; S.ti.deaths=1; checkTitles(); const n=S.notices.filter(x=>/title/i.test(x.m)); eq(n.length,1,'one note'); ok(/2 titles earned|titles earned/.test(n[0].m)); ok(MOMENTS.some(x=>/titles earned/.test(x.t)));
}],
  ['on phones the point buttons sit at the top while points wait; wording fixes',()=>{
  S.player.pts=2; let h=renderAll('strip'); ok(/class="spend-strip"/.test(h)&&/data-a="alloc" data-k="will"[^>]*>\+ Will/.test(h)); S.player.pts=0; S.player.sp=1; ok(/1 skill point: open Skills/.test(renderAll('sp'))); S.player.sp=0; ok(!/spend-strip/.test(renderAll('none')));
  const m=mkMinion({role:'mender'}); m.hp=1; arena([foe({hp:1e6,atk:1})]); fix(.5); act('strike'); ok(S.run.log.some(l=>/mends itself/.test(l.m)),'mends itself');
  flee(); raiseScene([corpse({elite:true,aff:['warded','vampiric']})],5); S.run.lastXp=0; h=renderAll('raise'); ok(/keeps Warded/.test(h)&&/Vampiric &rarr; Leeching/.test(h)); ok(/Room 1 cleared/.test(h));
  ui.tab='gates'; S.mode='town'; S.run=null; ok(/aria-label="(Hide|Show) Daily quest"/.test(renderAll('fold labels')));
}]
));

test('Requests: the daily quest sits at the top of the side panel, and a new game opens on the Gates tab with a link to How to play; bounties ask for more',()=>steps(
  ['the daily quest sits at the top of the side panel, and a new game opens on the Gates tab with a link to How to play',()=>{
  const h=renderAll('rail'); const r=h.slice(h.indexOf('class="rail"')); ok(r.indexOf('h-quest')>-1&&r.indexOf('h-quest')<r.indexOf('h-status'),'quest above status');
  newGame(); ok(OPEN_HELP.on,'a new game is marked new'); OPEN_HELP.on=false; ui.confirm='new'; ACTIONS.newgame(); eq(ui.tab,'gates'); ok(/data-a="tab" data-k="help">How to play &middot; first steps 0\/9</.test(renderAll('gates')),'guide link');
  ui.tab='help'; ok(/Begin: to the gates/.test(renderAll('guide')),'the guide keeps its button');
}],
  ['bounties ask for more',()=>{ eq(BOUNTIES.kills.n,50); eq(BOUNTIES.elites.n,4); eq(BOUNTIES.rooms.n,12); eq(BOUNTIES.bosses.n,3); eq(BOUNTIES.poison.n,30); }]
));

})();

// ===== from 98-bughunt
// The 2026-12-03 bug hunt: what a real browser and a played game turned up (the title screen left a blank page, fastest-clear turns,
// skill mana costs, combat text, plurals, Turkish number endings and untranslated lines, the Story label, the Ossuary line).
(function(){
const {test,ok,eq,fresh,foe,arena,renderAll}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };

test('Bug hunt: leaving the title screen paints the whole game, not only the header (and 2 more)',()=>steps(
  ['leaving the title screen paints the whole game, not only the header',()=>{
  fresh(); ui.title=false; const fakeTop={outerHTML:''}, m={innerHTML:''}, r={children:[],innerHTML:''}, q=app.querySelector;
  app.firstElementChild=fakeTop; app.querySelector=s=>s==='.main'?m:s==='.rail'?r:null;   /* the page as the title screen left it: a shell with no header */
  try{ Object.assign(PAINTED,{top:fakeTop,hdr:'',main:'TITLE',rail:[],tail:'',lang:VIEW.lang}); app.innerHTML='';
    paintApp('<header class="top">H</header>','<p>GATES</p>',['<div>R</div>'],'');
    ok(app.innerHTML.includes('<header class="top">')&&app.innerHTML.includes('GATES'),'a full repaint: header, main column and rails'); eq(fakeTop.outerHTML,'','the old shell was not swapped for the header');
  } finally{ delete app.firstElementChild; app.querySelector=q; for(const k in PAINTED) delete PAINTED[k]; }
}],
  ['the fastest-clear record counts the turn that wins each room, and a sweep sets none',()=>{
  fresh(5); const r=arena([foe({hp:1,maxHp:1})]); r.tt=0; act('strike'); eq(S.mode,'raise'); eq(r.tt,1,'one turn, one room');
  fresh(5); S.rec={}; const r2=arena([foe({hp:1,maxHp:1})]); r2.tt=4; r2.cleared=true; r2.sweep=1; recRun(r2,'cleared'); ok(!(S.rec.fast&&S.rec.fast[0]),'no record from a sweep');
  delete r2.sweep; recRun(r2,'cleared'); eq(S.rec.fast[0].t,4);
}],
  ['skill mana costs are whole numbers',()=>{
  fresh(20); S.build=S.build||{}; S.build.altar=3; S.spec={altar:{3:'a'}}; eq(skillK(),.95,'the Blood Altar discount'); for(const s of SKILLS.filter(x=>x.cost)){ const c=skCost(s); eq(c,Math.round(c),s.name+' costs whole mana'); }
}]
));

test('Bug hunt: plurals read "Best 1 turn"; a boss name mid-sentence reads "the Rat King"; Turkish endings follow the number ("%20\'si", "%30\'u", "kat 30\'da")',()=>steps(
  ['plurals read "Best 1 turn"; a boss name mid-sentence reads "the Rat King"',()=>{
  fresh(10); S.rec={fast:{0:{t:1,day:1,heat:0}}}; S.ti=S.ti||{}; S.ti.clr={0:1}; ui.tab='gates'; let h=renderAll('best 1 turn'); ok(h.includes('Best 1 turn<'),'Best 1 turn'); ok(!h.includes('1 turns'));
  eq(theName('The Rat King'),'the Rat King');
}],
  ['Turkish endings follow the number ("%20\'si", "%30\'u", "kat 30\'da")',()=>{
  eq(trSuffix("%20'i"),"%20'si"); eq(trSuffix("%30'ini"),"%30'unu"); eq(trSuffix("%40'ine"),"%40'ına"); eq(trSuffix("%25'inde"),"%25'inde"); eq(trSuffix("%7'luk"),"%7'lik");
  eq(trSuffix("kat 30'de"),"kat 30'da"); eq(trSuffix("seviye 40'den"),"seviye 40'tan"); eq(trSuffix("20'yi"),"20'yi"); eq(trSuffix("3'te"),"3'te"); eq(trSuffix("%12.5'i"),"%12.5'i"); eq(trSuffix("x2'den"),"x2'den");
  ok(tr('Rank 2: Deal 50% of your Siphon and freeze your target for 1 turn. Bosses resist 40% of the time.').includes("%50'si"),'a rank line: label and sentence');
  ok(tr('Petrified: Enemy crits cannot crit you: they land as plain hits and open no wound.').startsWith('Taşlaşmış: Düşman'),'a label before a sentence with a colon');
  ok(!/Throne of Ash to unlock/.test(tr('Clear the Throne of Ash to unlock New Game+ 1. You start again at level 1 with your titles, your bestiary and one unique, against foes with 15% more HP and attack that pay 25% more XP and gold.')),'the New Game+ note');
  ok(tr('“Write your own name, and let the rest rest.”').startsWith('“Kendi'),'a quoted line');
  eq(tr('Best 1 turn'),'En iyi 1 tur');
}]
));

test('Bug hunt: the Story preset reads as Story; the Ossuary at its top level says "its own level" (and 2 more)',()=>steps(
  ['the Story preset reads as Story; the Ossuary at its top level says "its own level"',()=>{
  fresh(); newGameMode('story'); eq(modeLabel(S),'Story'); fresh(); newGameMode('hardened'); eq(modeLabel(S),'Hardened');
  fresh(); newGameMode('custom',{foeHp:80,foeAtk:100,raise:100,gold:100,siege:100}); eq(modeLabel(S),'Custom');
  ok(/own level$/.test(SIEGE_PERK.ossuary.t(SIEGE_OSS_REF+1)),'no "level -0"'); ok(/level -\d+$/.test(SIEGE_PERK.ossuary.t(1)));
}],
  ['studying at the Library or standing watch in the Crypt on the last watch closes the day (a reload used to)',()=>{
  fresh(10); S.build=S.build||{}; S.build.library=1; S.watches=1; const d0=S.day; ok(!rsStudyWhy(),'can study'); rsStudy(); ok(S.day===d0+1||S.mode==='siege','the day closed'); ok(S.watches>0||S.mode==='siege');
  fresh(10); S.watches=2; const d1=S.day; S.build.library=1; rsStudy(); eq(S.day,d1,'a watch left: the same day'); eq(S.watches,1);
}],
  ['every foe kit has a spirit spell (the abbey\'s Ink Wraith and Chained Lector broke the Market)',()=>{
  for(const k of new Set(Object.values(KIT_OF))){ ok(SPELL[k]&&SPELL[k].d,'a spell for '+k); ok(WISP_TXT[WISP_OF[k]],'a wisp blessing for '+k); }
  fresh(30); S.spells=['Chained Lector|5','Ink Wraith|5']; S.mode='town'; ui.tab='market'; ui.mk='spirits'; const h=renderAll('spirit spells from the abbey'); ok(h.includes('Hexes and sunders the target'),'the Lector\'s spell is listed');
}]
));

})();

// ===== from 98-bughunt2
// The 2026-12-04 bug hunt (after phase 6): the garden's essence mark on reload, the battle log's doubled hex, where a trait came
// from, the town plan, the Codex's question page and town costs, and the Turkish reader (big numbers, labels, choices, hit tails).
(function(){
const {test,ok,eq,fresh}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };

test('Bug hunt 2: a garden plot keeps its Soul Essence mark through a save and load; a trait reads where it came from without "from taken from" (and 2 more)',()=>steps(
  ['a garden plot keeps its Soul Essence mark through a save and load',()=>{
  fresh(); const raw=JSON.parse(JSON.stringify(S)); raw.garden=[{c:{name:'Tunnel Rat'},d:2,f:{ess:1,meal:1,junk:5}}]; const g=normalizeSave(raw);
  eq(g.garden[0].f.ess,1,'the essence mark stays (once a plot)'); eq(g.garden[0].f.meal,1); ok(!('junk' in g.garden[0].f),'unknown marks still go');
}],
  ['a trait reads where it came from without "from taken from"',()=>{
  const w='taken from the Ford, its body pious'; ok(/^(taken|raised|rose|built|grown|bought|reclaimed) /.test(w));
  eq(tr('Warded (taken from The Hill Road field, its body pious)').startsWith('Warded ('),true);
  ok(!/from evolution/.test(tr('Grave-bound (from evolution or fusion)')),'Turkish');
}],
  ['the town plan keeps its dots and the gate names clear of the labels and the road',()=>{
  fresh(); S.reserve=[]; for(let i=0;i<8;i++) S.reserve.push({uid:900+i,nick:'R'+i,name:'Tunnel Rat',lvl:1,role:'striker',hp:1,maxHp:1,atk:1});
  const h=townPlanHTML(), xs=[...h.matchAll(/class="tp-dot rs" cx="([\d.]+)" cy="([\d.]+)"/g)].map(m=>[+m[1],+m[2]]);
  if(xs.length){ ok(xs.every(([x,y])=>x<TOWN_PLAN.yard[0]-5&&x>6.5),'the Reserve stands beside the Yard, inside the wall'); ok(xs.every(([x,y])=>y>TOWN_PLAN.war[1]+9),'below the War table\'s name'); }
  ok(/class="tp-road" d="M50 7V111.5/.test(h),'the road stops short of the gate names');
}],
  ['the Codex shows its questions before the page list, and town costs one level a row',()=>{
  fresh(); ui.cx='ask'; const h=codexHTML(); ok(h.indexOf('cx-ask')>=0&&h.indexOf('cx-ask')<h.indexOf('cx-nav'),'questions first');
  ok(!/<span class="u-sub">sets<\/span>/.test(h),'no note that only repeats the page name');
  const t=codexSection('town'); ok(!/level 2: \d+ gold/.test(t)&&/Level 2/.test(t),'each level its own row');
  ok(!/\. Level 5:/.test(t),'specializations: one level a line');
}]
));

test('Bug hunt 2: Turkish reads big numbers, labelled patterns, three choices and a blow with its tail',()=>{
  eq(tr('11,397 gold'),'11,397 altın');
  eq(tr('Turn 2: Dusk crits Grove Shepherd for 5665'),'Tur 2: Dusk → Grove Shepherd: 5665 hasar (kritik)');
  eq(tr('Mire hits The Ember Knight for 300 and poisons it and cleaves Barrow Champion for 120.'),'Mire → The Ember Knight: 300 hasar, zehirlendi, yarma: Barrow Champion 120 hasar.');
  eq(tr('Headsman: Strike deals 20% more damage to foes below 30% HP.'),'Cellat: Vuruş %20 daha fazla hasar verir, canı %30\'un altındaki düşmanlara.','numbers keep their order');
  ok(!/[A-Za-z]{4} (or|the) /.test(tr('Shatterpoint (A frozen target takes the lance at x1.5.) or Rime Spread (Also freezes one foe beside it (not a boss).)')),'two choices with a nested bracket');
  eq(tr('From the Sunken Crypt'),'Sunken Crypt kaynaklı'); ok(!/kaynaklı/.test(tr('From level 40, the path with the most skill points (at least 10; a tie goes to the path you chose) gives its signature: one more active, 8 mana, once a room, and it does not use your turn (key T). Forget your skills and lean another way to change it.')),'"From" only for a short label');
  ok(!/sayfasÄ/.test(JSON.stringify([...TR_DICT.values()])),'no garbled letters');
});
})();

// ===== from 51-measured-tuning
// Tuning from bot measurements, title filters, faith events, Nightmare titles and secret-master history.
(function(){
const {test,ok,eq,near,fix,seq,H,setLvl,foe,arena,mkMinion,renderAll,eventScene}=window.LOTD_T;
test('Secrets: each boss room without the secret master makes the next likelier; meeting it resets the count (and 1 more)',()=>steps(
  ['each boss room without the secret master makes the next likelier; meeting it resets the count',()=>{
  setLvl(10); S.ti=S.ti||{}; S.ti.clr={0:1}; S.sbPity={};
  eq(secretChance(0),SECRET_CHANCE); fix(.9); ok(!secretRoll(0)); ok(!secretRoll(0)); eq(S.sbPity[0],2); near(secretChance(0),SECRET_CHANCE+2*SECRET_PITY,1e-9);
  fix(SECRET_CHANCE+SECRET_PITY); ok(secretRoll(0),'the extra chance counts'); eq(S.sbPity[0],undefined,'reset');
  S.ti.clr={}; fix(0); ok(!secretRoll(1),'never in an uncleared gate'); eq(S.sbPity[1],undefined);
  eq(JSON.stringify(normalizeSave({v:2,player:{lvl:5},sbPity:{0:3,9:2,1:"x",2:-1}}).sbPity),JSON.stringify({0:3})); eq('sbPity' in normalizeSave({v:2,player:{lvl:5},sbPity:5}),false);
}],
  ['a master never falls below your level, and fights with the strength of your hardest open gate',()=>{
  setLvl(48); const e=makeSecret(0,5); ok(e.lvl>=S.player.lvl+SB_LV,'at least your level +'+SB_LV); eq(e.rankI,0,'still the Warren master');
  const plain=makeEnemy(0,e.lvl,true), top=topGate(); ok(top>0); const st=mobStats(top,e.lvl,1,1,true,false);
  near(e.maxHp,st.hp*SB_HP*(1+SB_GROW*Math.max(0,S.player.lvl-SAFE[top])),3,'HP from the hardest open gate, grown with your lead over it'); ok(e.maxHp>plain.maxHp*SB_HP,'tougher than the Warren boss would be');
}]
));

test("Ultimates: Death's Toll hits for "+'its multiplier and finishes foes below the execute line',()=>{
  setLvl(25); S.mode='town'; chooseUlt('toll'); const a=foe({hp:1e6}), w=foe({hp:1000}); arena([a,w]); fix(.5);
  w.hp=Math.round(H(pSiph()*TOLL_MUL*pierceMul(1))/(1-TOLL_EXEC*.9)); S.run.souls=SOUL_MAX; const before=a.hp; useUlt(a);
  eq(before-a.hp,H(pSiph()*TOLL_MUL*pierceMul(1))); eq(w.hp,0,'executed'); ok(ULTS.toll.desc.includes(TOLL_MUL*100+'%'));
});
test('Titles: count titles show progress, and the filters find what is close',()=>{
  S.ti=S.ti||{}; S.ti.got={}; S.ti.sel=null; S.notices=[]; S.ti.clrN5=13; S.tower.best=34;
  eq(JSON.stringify(titleProg(TITLE.m5)),JSON.stringify({v:13,n:25})); eq(JSON.stringify(titleProg(TITLE.t50)),JSON.stringify({v:34,n:50})); eq(titleProg(TITLE.g0),null,'a one-off has no bar'); eq(titleProg(TITLE.d_raise1),null);
  S.ti.clrN5=99; eq(titleProg(TITLE.m5).v,25,'capped');
  ok(TITLES.filter(t=>t.prog).length>=50);
  S.ti.clrN5=13; S.ti.clrN0=6; S.ti.got={}; S.notices=[]; ui.tab='titles'; ui.ttf='close'; let h=renderAll('close'); ok(h.includes('Warren-Born')&&h.includes('6/10'),'6/10 is close'); ok(!h.includes('Throne-Breaker'),'hidden titles stay hidden'); ok(!h.includes('First Whisper'));
  ui.ttf='r0'; h=renderAll('common'); ok(h.includes('First Whisper')); ok(!h.includes('Warren-Born'));
  ACTIONS.ttf('bogus'); eq(ui.ttf,'all'); ACTIONS.ttf('r5'); eq(ui.ttf,'r5'); ui.ttf='all';
});
test('Tips: ultimates at level 20, and harder difficulty once a gate is cleared',()=>{
  const tip=id=>TIPS.find(t=>t.id===id);
  S.mode='town'; setLvl(19); ok(!tip('ult').when()); setLvl(20); ok(tip('ult').when()); chooseUlt('rise'); ok(!tip('ult').when());
  S.ti=S.ti||{}; S.ti.clr={}; ok(!tip('heat').when()); S.ti.clr={0:1}; ok(tip('heat').when()); S.ti.heat1=1; ok(!tip('heat').when(),'gone after a Hard clear');
});
test('Nightmare: clearing on Nightmare earns that gate\'s title and a mark on its card; cursed too earns The Damned',()=>{
  setLvl(40); S.ti=S.ti||{}; S.ti.clr={2:1}; S.heatMax={2:2}; S.mode='town'; ok(setHeat(2,3));
  S.mod={day:S.day,gi:2,id:'fury'}; S.watches=3; fix(.5); startRun(2); eq(S.run.heat,3); S.run.room=3; S.run.enemies=[foe({hp:0,dead:true})]; roomWon();
  eq(T_('nm2'),1); eq(T_('damned3'),1); checkTitles(); ok(S.ti.got.nm2&&S.ti.got.dm3); eq(TITLE.dm3.r,5);
  returnTown(); ui.tab='gates'; ok(/nm-mark/.test(renderAll('nm mark')));
});
test('Faith events: the sworn sometimes meet their own god\'s shrine, or another god\'s; prayer adds devotion',()=>{
  setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.mode='town'; S.faith=undefined; delete S.faith; fix(0); for(let i=0;i<20;i++) ok(!EVENTS[rollEvent().id].faith,'no faith events unsworn');
  swear('hon'); seq([.1,.9]); eq(rollEvent().id,'oldgods'); fix(.9); ok(!EVENTS[rollEvent().id].faith); seq([.1,.1,0]); const ge=rollEvent(); eq(ge.id,'godshrine'); ok(ge.g&&ge.g!=='hon');
  const P=S.player; eventScene('oldgods'); P.hp=Math.round(pMax()/2); P.mana=0; const d0=faithDev(); ok(resolveEvent('pray')); eq(P.mana,pMana()); ok(P.hp>pMax()/2); eq(faithDev()-d0,DEV_SHRINE);
  S.mode="town"; S.run=null; S.gold=1e6; ok(renounce()); S.gold=0; swear('dis'); seq([.1,.9]); eq(rollEvent().id,'defiled');
  eventScene('defiled'); S.run.souls=0; const g0=S.gold, h0=P.hp; ok(resolveEvent('take')); ok(S.gold>g0); ok(P.hp<h0); eq(S.run.souls,1); eq(faithDev(),DEV_SHRINE);
});
test('History: a slain secret master is written in red in the run history and the list of masters',()=>{
  setLvl(30); S.ti=S.ti||{}; S.ti.clr={0:1}; S.watches=3; startRun(0); S.run.room=3; const e=makeSecret(0,5); S.run.enemies=[e]; e.hp=0; checkDeaths(); returnTown();
  const h=S.hist[S.hist.length-1]; eq(h.sec,SECRET[0].name); ui.tab='hist'; const x=renderAll('history'); ok(x.includes('sec-k')&&x.includes(SECRET[0].name+' slain')&&/Secret masters slain/.test(x));
  const g=normalizeSave({v:2,player:{lvl:5},hist:[{d:1,g:0,res:'cleared',sec:'Bogus'},{d:2,g:1,res:'cleared',sec:SECRET[1].name,heat:9}]}); eq('sec' in g.hist[0],false); eq(g.hist[1].sec,SECRET[1].name); eq('heat' in g.hist[1],false);
});
test('Display: boss backgrounds have their own switch',()=>{
  ui.tab='settings'; ok(/data-k="nobg"/.test(renderAll('settings'))); ACTIONS.view('nobg'); ok(VIEW.nobg); ok(document.body.classList.contains('nobg')); ACTIONS.view('nobg'); ok(!VIEW.nobg);
});
})();
