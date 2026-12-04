// ===== from 18-tips
// Tips tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Tips: shown one at a time, the first time they apply; no tip throws in any screen',()=>steps(
  ['shown one at a time, the first time they apply',()=>{
  eq(currentTip().id,'stats'); dismissTip('stats'); eq(currentTip(),null); S.player.sp=1; eq(currentTip().id,'skill');
  S.tips.off=1; eq(currentTip(),null); delete S.tips.off; dismissTip('skill'); arena([foe()]); eq(currentTip().id,'battle');
}],
  ['no tip throws in any screen',()=>{
  const all=()=>TIPS.forEach(t=>{ t.when(); });
  all(); arena([foe()],3); all(); S.mode='raise'; all(); S.mode='defeat'; all(); S.run=null; S.mode='town'; S.player.lvl=12; all();
}]
));

test('Tips: one guidance box at a time; a story note waits under a tip, the next tip follows what you did; an old save with seen tips (and an unknown one) loads and skips them',()=>steps(
  ['one guidance box at a time; a story note waits under a tip, the next tip follows what you did',()=>{
  const tips=h=>(h.match(/class="tip"/g)||[]).length;
  newGame(); ui.tab='gates'; let h=renderAll('fresh game'); eq(tips(h),1,'a fresh game shows exactly one tip'); ok(/Spend your points/.test(h),'the stats tip');
  ok(!/From the Ledger/.test(h),'the intro story note waits'); ok(/The Ledger is open/.test(h),'the real notice still shows');
  ACTIONS.dismiss(); ok(S.notices.some(n=>n.c==='story'),'Dismiss keeps the note it hid');
  S.player.pts=0; h=renderAll('points spent'); eq(tips(h),0); ok(/From the Ledger/.test(h),'then the story note shows');
  arena([foe()]); h=renderAll('first fight'); eq(tips(h),1); eq(currentTip().id,'battle','before the first fight: how a fight works');
  ACTIONS.tip('battle'); S.mode='raise'; S.run.corpses=[corpse()]; eq(currentTip().id,'raise','then raising');
  mkMinion({traits:[Object.keys(TRAITS)[0]]}); ACTIONS.tip('raise'); eq(currentTip().id,'trait','after the first raise: its trait');
  S.run.events.push({m:'From the Ledger, "x": y',c:'story'}); eq(currentTip(),null,'a room log with a story note holds the tip for the next screen');
  S.run.events=[]; ACTIONS.tipsoff(); eq(currentTip(),null); S.mode='town'; S.run=null; S.player.pts=3; notify('From the Ledger, "x": y','story'); h=renderAll('tips off'); eq(tips(h),0,'Stop showing tips stops all'); ok(/From the Ledger/.test(h),'story with tips off');
}],
  ['an old save with seen tips (and an unknown one) loads and skips them',()=>{
  fresh(); const old=JSON.parse(JSON.stringify(S)); old.tips={stats:1,battle:1,gone_tip:1}; const g=normalizeSave(old); ok(g&&g.tips.stats&&g.tips.gone_tip);
  adoptSave(g); S.mode='town'; S.player.pts=3; eq(currentTip(),null,'stats seen'); arena([foe()]); ok(!currentTip()||currentTip().id!=='battle','battle seen');
}]
));

})();

// ===== from 56-first-hour
// First-hour fixes: recommended gate levels that follow the tuning, the sure first raise, no quest penalty before a first clear,
// the Gates tab as the first screen, and foe armor explained.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,corpse,raiseScene,renderAll,cdx}=window.LOTD_T;
const card=(h,name)=>{ const i=h.indexOf('<h3>'+name+'</h3>'); return h.slice(i,h.indexOf('</button>',i)); };
function tuned(fn){ const keep=JSON.stringify({armor:DIFF.armor,foeAtk:DIFF.foeAtk,gate:DIFF.gate}), lv=RK.map(r=>r.lv);
  try{ fn(); } finally{ const k=JSON.parse(keep); DIFF.armor=k.armor; DIFF.foeAtk=k.foeAtk; DIFF.gate=k.gate; RK.forEach((r,i)=>{ r.lv=lv[i]; }); } }

test('Recommended level: measured per gate, at or above its unlock, and not drifted far from the measurement; follows a gate\'s armor, foe attack, gate multiplier and foe level',()=>steps(
  ['measured per gate, at or above its unlock, and not drifted far from the measurement',()=>{
  eq(REC_BASE.join(),'1,5,10,15,20,25,31','measured with the market bot (byLvl, R31); re-measure before changing');
  tuned(()=>{ REC_AT.forEach((a,i)=>{ DIFF.armor[i]=a[0]; DIFF.foeAtk[i]=a[1]; DIFF.gate[i]=a[2]; RK[i].lv=a[3]; });
    for(let i=0;i<7;i++) eq(gateRec(i),REC_BASE[i],RANKS[i]+' at the measured tuning'); });
  for(let i=0;i<7;i++){ ok(gateRec(i)>=RK[i].unlock,RANKS[i]+' recommendation below its unlock level');
    ok(Math.abs(recShift(i))<=REC_DRIFT,RANKS[i]+' tuning moved the advice '+recShift(i).toFixed(1)+' levels: re-measure with node tests/run-balance.js \'{"byLvl":true}\' and update REC_BASE and REC_AT'); }
}],
  ['follows a gate\'s armor, foe attack, gate multiplier and foe level',()=>tuned(()=>{
  DIFF.armor[1]=.74; DIFF.foeAtk[1]=1.4; eq(gateRec(1),8,'more armor and harder hits');
  DIFF.armor[1]=.5; DIFF.foeAtk[1]=.85; ok(gateRec(1)<5,'less armor, easier');
  DIFF.foeAtk[2]=2.0; ok(gateRec(2)>10,'harder hits');
  DIFF.gate[3]*=1.2; ok(gateRec(3)>15,'stronger foes');
  RK[4].lv+=2; eq(gateRec(4),22,'two foe levels, two hero levels');
  eq(gateRec(0),1,'other gates untouched'); eq(gateRec(5),25);
})]
));

test('Recommended level: the gate card states it apart from the label it drives, locked or not, in Turkish too',()=>{
  ui.tab='gates'; ui.gsub='open';
  let c=card(renderAll('locked'),'Sunken Crypt'); ok(/Opens at level 4/.test(c)); ok(/Recommended Lv 5\+/.test(c)); ok(!/Lv 6&ndash;9/.test(c),'old band gone');
  const lab=l=>{ setLvl(l); return (card(renderAll('lv '+l),'Sunken Crypt').match(/danger-(\w+)/)||[])[1]; };
  eq(lab(4),'hard'); eq(lab(5),'fair'); eq(lab(8),'fair'); eq(lab(9),'easy');
  tuned(()=>{ DIFF.armor[1]=.5; eq(lab(4),'fair','the label follows the tuning'); ok(/Recommended Lv [1-4]\+/.test(card(renderAll('tuned'),'Sunken Crypt'))); });
  ok(/recommended from level 5\./.test(cdx('gates')),'Codex');
  eq(trText('Recommended Lv 7+'),'Önerilen Sv 7+'); eq(trText('Opens at level 4, recommended from level 7. Armor 66%. Clear bonus 90 XP.'),'4 seviyede açılır, önerilen seviye 7. Zırh %66. Temizleme ödülü 90 TP.');
});
test('Recommended level per difficulty: rises with the tier, measured shares, and not drifted from the measured HEAT',()=>{
  eq(REC_TIER.join(),'1,0.2,0.18,0.13','measured with the tier probe (re-measured 2026-11-26 after the Soul Tether); re-measure before changing'); eq(REC_TIER_F.join(),HEAT.map(h=>h.foe).join(),'HEAT foe values at the measurement');
  for(let i=0;i<6;i++){ eq(tierRec(i,0),gateRec(i),RANKS[i]+' Normal is the gate advice');
    for(let h=1;h<HEAT.length;h++){ ok(tierRec(i,h)>tierRec(i,h-1),RANKS[i]+' '+HEAT[h].name+' above '+HEAT[h-1].name);
      ok(Math.abs(tierRaw(i,h,HEAT[h].foe)-tierRaw(i,h,REC_TIER_F[h]))<=REC_DRIFT,RANKS[i]+' '+HEAT[h].name+': HEAT moved the advice: re-measure with the tiers probe'); } }
  eq([2,3,4,5].map(i=>[1,2,3].map(h=>tierRec(i,h)).join('/')).join(' '),'13/14/15 18/20/22 24/27/29 30/33/36','C to S as modeled (probe 2026-11-26 after the Soul Tether, market, first ~75%: Hard/Brutal/Nightmare C 13/14/16, B 18/22/24, A 24/26/28, S 28/30/34)');
});
test('Recommended level per difficulty: follows HEAT.foe, shows on each chip, and the label follows the picked tier',()=>{
  const keep=HEAT[1].foe;
  try{ const a=tierRec(3,1); HEAT[1].foe=keep+.4; ok(tierRec(3,1)>a,'harder Hard, higher advice'); HEAT[1].foe=1.1; ok(tierRec(3,1)<=a,'softer Hard, lower'); ok(tierRec(3,1)>gateRec(3),'still above Normal'); }
  finally{ HEAT[1].foe=keep; }
  fresh(12); ui.tab='gates'; ui.gsub='open'; S.ti=S.ti||{}; S.ti.clr={1:1}; S.heatMax={1:2}; S.mode='town';
  const whole=n=>{ const h=renderAll(n), i=h.indexOf('<h3>Sunken Crypt</h3>'); return h.slice(i,h.indexOf('data-a="enter"',i)); };
  let c=whole('chips');
  for(let h=0;h<4;h++) ok(c.includes('>'+HEAT[h].name+' <span class="chip-lv" title="Recommended Lv '+tierRec(1,h)+'+">'+tierRec(1,h)+'+</span></button>'),HEAT[h].name+' chip');
  const lab=()=>(card(renderAll('lab'),'Sunken Crypt').match(/danger-(\w+)/)||[])[1];
  eq(lab(),'easy','Normal at 12'); ok(/Recommended Lv 5\+/.test(card(renderAll('n'),'Sunken Crypt')));
  ok(setHeat(1,3)); eq(heatOf(1),3);
  eq(lab(),'fair','Nightmare at 12 (advice '+tierRec(1,3)+')'); setLvl(6); eq(lab(),'deadly','Nightmare at 6'); setLvl(12); c=whole('nm');
  ok(c.includes('Recommended Lv '+tierRec(1,3)+'+'),'meta follows the tier'); ok(/clear this gate on Nightmare from/.test(c));
  setHeat(1,2); eq(lab(),'easy','Brutal at 12 (advice '+tierRec(1,2)+')'); setLvl(tierRec(1,2)); eq(lab(),'fair','Brutal at its advice'); setLvl(12);
  ok(/Hard\/Brutal\/Nightmare: E \d+\/\d+\/\d+, D 7\/8\/9/.test(cdx('gates')),'Codex');
  eq(trText('Most necromancers clear this gate on Hard from this hero level'),'Çoğu ölü çağıran bu kapıyı Zor\'da bu kahraman seviyesinden itibaren temizler');
  ok(/^Her zorluk çipi/.test(trText('Each difficulty chip shows the hero level from which most necromancers clear the gate on it (Hard/Brutal/Nightmare: E 3/5/11, D 10/13/20, C 15/18/28, B 20/25/37, A 26/31/46, S 32/39/58).')));
});
test('Armor: the gate card and the battle screen say what it does, in words a screen reader gets too',()=>{
  const said=/title="Foes shrug off 66% of every hit you and your minions land\. Piercing skills such as Bone Spear ignore part of it\.">armor 66%<span class="sr-only">/;
  setLvl(7); ui.tab='gates'; ui.gsub='open'; ok(said.test(card(renderAll('card'),'Sunken Crypt')),'gate card');
  arena([foe()],1); ok(said.test(renderAll('battle')),'battle');
  ok(/^Düşmanlar senin ve minyonlarının her vuruşunun %30/.test(trText('Foes shrug off 30% of every hit you and your minions land. Piercing skills such as Bone Spear ignore part of it.')));
});

test('First raise: a new save\'s first raise always answers, shown as 100%, then odds go back to normal (and 1 more)',()=>steps(
  ['a new save\'s first raise always answers, shown as 100%, then odds go back to normal',()=>{
  newGame(); S.notices=[]; ok(firstRaise()); const a=corpse(), b=corpse(); raiseScene([a,b]); S.run.lastXp=0; S.player.mana=99; fix(.99);
  eq(raiseChance(a),100); eq(saltChance(a),100); const h=renderAll('raise'); ok(/title="Your first raise always answers">Raise &middot; 100%/.test(h),'the button tells the truth');
  const mana=S.player.mana, cost=raiseCost(a); tryRaise(a.id); eq(S.army.length,1); eq(a.result,'raised'); eq(S.player.mana,mana-cost,'costs its mana as usual');
  ok(!firstRaise()); eq(S.firstRaise,0); ok(raiseChance(b)<100); tryRaise(b.id); eq(b.result,'failed','the second one rolls'); eq(S.army.length,1);
  eq(trText('Your first raise always answers'),'İlk diriltmen her zaman karşılık bulur');
}],
  ['a failed raise never happens before it, an elite or boss counts, and the tips say so',()=>{
  newGame(); const e=corpse({elite:true,lvl:3}); raiseScene([e]); S.player.mana=99; fix(.99); eq(raiseChance(e),100); tryRaise(e.id); eq(e.result,'raised');
  ok(/your first never does/.test(TIPS.find(t=>t.id==='raise').m)); ok(/your first raise always answers/.test(FIRST_STEPS[1][2]));
}]
));

test('First raise: old saves with an army, history or progress count as having raised; a new save keeps it across reloads (and 1 more)',()=>steps(
  ['old saves with an army, history or progress count as having raised; a new save keeps it across reloads',()=>{
  eq(normalizeSave({v:2,player:{lvl:3}}).firstRaise,0,'progress');
  eq(normalizeSave({v:2,player:{lvl:1},day:2}).firstRaise,0,'a later day');
  eq(normalizeSave({v:2,player:{lvl:1},army:[{role:'striker',rankI:0,lvl:1}]}).firstRaise,0,'an army');
  eq(normalizeSave({v:2,player:{lvl:1},runs:1}).firstRaise,0,'history');
  eq(normalizeSave({v:2,player:{lvl:1},ti:{raised:2}}).firstRaise,0,'raised before');
  eq(normalizeSave({v:2,player:{lvl:1}}).firstRaise,1,'an untouched day-1 save');
  newGame(); S.day=4; S.runs=6; eq(normalizeSave(JSON.parse(JSON.stringify(S))).firstRaise,1,'a new save that has not raised yet keeps the promise');
  S.firstRaise=0; eq(normalizeSave(JSON.parse(JSON.stringify(S))).firstRaise,0);
}],
  ['New Game+ keeps its lifetime raise count, so it does not get the sure raise again',()=>{
  fresh(); S.ti={clr:{5:1},raised:12}; ok(startNGP()); eq(S.army.length,0); eq(S.firstRaise,1); ok(!firstRaise()); const c=corpse(); raiseScene([c]); ok(raiseChance(c)<100);
}]
));

test('First screen: a new game opens on the Gates tab with a link to How to play that goes once the steps are done or tips are off',()=>{
  newGame(); OPEN_HELP.on=false; ui.confirm='new'; ACTIONS.newgame(); eq(ui.tab,'gates');
  const link=/<p class="q-note guide-link"><button class="linkbtn" data-a="tab" data-k="help">How to play &middot; first steps (\d)\/9<\/button><\/p>/;
  let m=renderAll('new game').match(link); ok(m,'link shown'); eq(m[1],'0');
  ACTIONS.tab('help'); eq(ui.tab,'help'); ok(/Begin: to the gates/.test(renderAll('guide')));
  ui.tab='gates'; S.tips.off=1; ok(!link.test(renderAll('tips off')),'hidden with tips off'); delete S.tips.off;
  const keep=FIRST_STEPS.map(x=>x[1]); try{ FIRST_STEPS.forEach(x=>{ x[1]=()=>true; }); ok(!link.test(renderAll('all done')),'hidden once every step is done'); } finally{ FIRST_STEPS.forEach((x,i)=>{ x[1]=keep[i]; }); }
  eq(trText('How to play · first steps 0/9'),'Nasıl oynanır · ilk adımlar 0/9');
});
test('Gate cards: the boss stays ??? until you have met or beaten it',()=>{
  fresh(); S.kills={}; S.ti={clr:{}}; const B=DUNGEONS[1].boss[0];
  let h=gateHTML(1); ok(h.includes('Boss: <b>???</b>')&&!h.includes(B),'unmet: hidden');
  S.kills[B]=1; h=gateHTML(1); ok(h.includes('Boss: <b>'+B+'</b>'),'met');
  S.kills={}; S.ti={clr:{1:1}}; ok(gateHTML(1).includes('Boss: <b>'+B+'</b>'),'cleared (an old save without kills) counts too');
  S.ti={clr:{}}; ok(!gateHTML(0).includes(DUNGEONS[0].boss[0]),'the first gate too');
});
})();

// ===== from 65-guidance-polish
// Guidance and polish: the What next panel, Codex search in both languages and "new" page marks, tier marks on item icons,
// glyphs on status pills (src/ui-codex.js, src/ui-panels.js, src/ui-screens.js).
(function(){
const {test,ok,eq,fresh,setLvl,foe,arena,give,wear,renderAll,richState}=window.LOTD_T;
const kinds=()=>goals().map(g=>g.k);

test('Goals: a fresh game has no goals and no panel; points show up first, at most three',()=>{
  fresh(); S.player.pts=0; S.player.sp=0; eq(kinds().join(),'','a new game: no side goals'); eq(nextObjective().k,'gates|open','the objective: the first gate');
  S.ti={clr:{0:1,1:1,2:1,3:1,4:1,5:1}}; S.heatMax={0:3,1:3,2:3,3:3,4:3,5:3}; tri().day=S.day; eq(goals().length,0,'nothing to do'); eq(nextObjective(),null,'no objective either'); ok(!renderAll('town').includes('h-goal'),'panel hidden');
  S.player.pts=2; S.player.sp=1; const g=goals(); eq(g[0].k,'||status'); eq(g[1].k,'skills'); ok(g[0].t.includes('2 stat points'),g[0].t);
  const h=renderAll('town'); ok(h.includes('id="h-goal"')&&h.includes('What next'),'panel shown');
  ok(h.indexOf('h-goal')<h.indexOf('h-quest'),'What next sits at the top of the side panel');
  richState(); S.mode='town'; ok(goals().length<=GOAL_N,'never more than '+GOAL_N);
});
test('Goals: claims, upgrades, gear, gates, buildings and the Memorial; each button takes you there, and the panel folds like the others',()=>steps(
  ['claims, upgrades, gear, gates, buildings and the Memorial',()=>{
  fresh(); S.player.pts=0; S.player.sp=0;
  S.quest.kills=QUEST.kills; S.quest.rooms=QUEST.rooms; S.quest.clears=QUEST.clears; ok(kinds().includes('||quest'),'quest claim');
  S.quest.claimed=true; ok(!kinds().includes('||quest'),'claimed quest gone');
  wear('0-wa'); give('1-wa'); ok(kinds().includes('gear'),'a higher tier weapon in the bag');
  fresh(); S.player.pts=0; S.player.sp=0; S.player.skills.spear=SK_MAX; ok(goals().some(g=>g.t.includes('rank 3')),'a rank 3 choice waits');
  chooseMod('spear','a'); ok(!goals().some(g=>g.t.includes('rank 3')),'chosen: gone');
  fresh(); S.player.pts=0; S.player.sp=0; setLvl(tierRec(0,0)); const g=nextObjective(); ok(g.k==='gates|open'&&g.t.includes(DUNGEONS[0].name),'the first gate is the objective');
  S.ti={clr:{0:1}}; setLvl(tierRec(0,1)); eq(nextObjective().k,'gates|open','cleared: the next gate or a harder tier is suggested');
  fresh(); S.player.pts=0; S.player.sp=0; setLvl(10); S.ti={clr:{0:1,1:1}}; S.gold=BUILD_COST[0][0]; ok(kinds().includes('town'),'a building is affordable');
  S.mode='battle'; eq(goals().length,0,'no goals outside town');
}],
  ['each button takes you there, and the panel folds like the others',()=>{
  fresh(); S.player.sp=1; S.player.pts=0; ACTIONS.goal('skills'); eq(ui.tab,'skills');
  ACTIONS.goal('gates|war'); eq(ui.tab,'gates','R40: the War table is closed in a new game');
  VIEW.fold.bounty=true; ACTIONS.goal('||bounty'); eq(ui.goto,'h-bty'); ok(!VIEW.fold.bounty,'a folded bounty board opens');
  render(); ok(!ui.goto,'scroll target used once');
  ACTIONS.fold('goal'); ok(VIEW.fold.goal,'folds'); S.player.sp=1; ok(renderAll('town').includes('goals folded'),'folded class'); ACTIONS.fold('goal'); ok(!VIEW.fold.goal,'unfolds');
}]
));

test('Codex search: matches the text as shown, in Turkish too',()=>{
  fresh(); ui.tab='codex'; ui.cxq='poison'; let h=renderAll('codex'); ok(/[1-9]\d* match/.test(h)&&h.includes('class="cx-hits"'),'English finds poison');
  VIEW.lang='tr';
  try{ ui.cxq='zehir'; h=renderAll('codex tr'); ok(/[1-9]\d* match/.test(h),'Turkish word finds the Turkish text');
    ui.cxq='ZEHİR'; ok(cxQuery()==='zehir','Turkish casing: İ lowers to i');
  } finally { VIEW.lang='en'; ui.cxq=''; }
});
test('Codex: a page whose text changed since it was last opened is marked new, and opening it clears the mark',()=>{
  fresh(); localStorage.removeItem(CX_SEEN_KEY); CXS.v=null; ui.tab='codex'; ui.cx='basics';
  ok(!renderAll('codex').includes('cx-new'),'first visit marks nothing');
  CXS.v.bosses='stale'; let h=renderAll('codex'); ok(/data-k="bosses"[^>]*>[^<]*<span class="cx-new"/.test(h),'changed page marked');
  ok(JSON.parse(localStorage.getItem(CX_SEEN_KEY)).basics,'hashes kept in the browser, not the save'); ok(!JSON.stringify(S).includes('cx-seen'),'not in the save');
  ui.cx='bosses'; renderAll('codex'); ui.cx='basics'; ok(!renderAll('codex').includes('cx-new'),'opened: no longer new');
  eq(cxHash('basics'),cxHash('basics'),'stable hash');
});
test('Tier marks: item icons show their tier as a shape, distinct from the set rank letter',()=>{
  eq(TIER_MARK.length,TIERS.length);
  for(let t=0;t<5;t++) eq((TIER_MARK[t].match(/<path/g)||[]).length,t+1,'tier '+t+' diamonds');
  ok(TIER_MARK[5].includes('<path')&&!/[A-Z]</.test(TIER_MARK[5]),'unique: a star, no letter');
  ok(iico(ITEM['2-wa']).includes('class="tmark"')&&iico(ITEM['2-wa']).includes('class="rb gl'),'both marks on a set piece');
  ok(iico(ITEM.u0).includes('class="tmark"'),'unique has a mark');
});
test('Status pills: every status carries its own glyph',()=>{
  const all=Object.keys(DOTS).concat(Object.keys(CONDS),['frozen','cursed','shield']);
  all.forEach(k=>ok(ST_GLYPH[k],'glyph for '+k)); eq(new Set(all.map(k=>ST_GLYPH[k])).size,all.length,'all different');
  fresh(); const e=foe({}); arena([e]); e.dots={poison:{d:3,t:2}}; e.st={hexed:2}; e.stun=1; e.curse={t:2,mul:1.2}; e.shield=5;
  const h=stPills(e); ['p-poison','p-hexed','p-frozen','p-cursed','p-shield'].forEach(c=>ok(new RegExp('class="pill '+c+'"[^>]*><svg class="pg"').test(h),c+' has a glyph'));
});

})();

// ===== from 68-hub
// The hub pass: the Next objective callout (src/ui-codex.js), no dawn penalty for the daily quest, features that open with gate clears
// (src/game-phases-town.js townOpen/faithOpen/towerOpen, RIVAL_AT) and the banked bounty board.
(function(){
const {test,ok,eq,fresh,setLvl,renderAll,cdx,mkMinion}=window.LOTD_T;
const clears=n=>{ S.ti=S.ti||{}; S.ti.clr={}; for(let i=0;i<n;i++) S.ti.clr[i]=1; };

test('Hub: the Next objective points at the first uncleared gate, or at the best way to grow strong enough for it (and 1 more)',()=>steps(
  ['the Next objective points at the first uncleared gate, or at the best way to grow strong enough for it',()=>{
  S.mode='town'; let n=nextObjective(); eq(n.k,'gates|open'); ok(n.t.startsWith('Clear the '+DUNGEONS[0].name+' (recommended Lv '),n.t);
  const h=renderAll('objective'); ok(/class="next-obj" data-a="goal" data-k="gates\|open"/.test(h)&&/Next objective/.test(h),'the callout');
  ok(h.indexOf('next-obj')<h.indexOf('goal-list')||!/goal-list/.test(h),'on top of the other goals');
  clears(1); const rec=Math.max(RK[1].unlock,tierRec(1,0)); setLvl(rec); n=nextObjective(); ok(n.t.includes(DUNGEONS[1].name)&&n.t.includes('Lv '+rec),n.t);
  setLvl(tierRec(0,1)); ok(tierRec(0,1)<rec); n=nextObjective(); ok(n.t.startsWith('Grow stronger for the '+DUNGEONS[1].name)&&n.t.endsWith('take on the '+DUNGEONS[0].name+' on Hard.'),n.t);
  S.heatMax={0:3}; n=nextObjective(); ok(/raise more of the dead/.test(n.t),'room in the army: raise');
  while(armyUsed()<slots()) mkMinion({}); n=nextObjective(); ok(/clear the gates you know again/.test(n.t),n.t);
  clears(5); setLvl(TW.unlock); S.heatMax={0:3,1:3,2:3,3:3,4:3}; n=nextObjective(); eq(n.k,'tower','under level: the Tower'); ACTIONS.goal(n.k); eq(ui.tab,'tower','the button goes there');
}],
  ['after the Throne of Ash the objective is its next difficulty, then the Rift, then the Tower',()=>{
  S.mode='town'; clears(6); setLvl(60); S.heatMax={5:0}; let n=nextObjective(); ok(n.t.startsWith('Break the '+DUNGEONS[5].name+' on Hard'),n.t);
  S.heatMax={5:3}; setLvl(RIFT_LV); n=nextObjective(); eq(n.k,'gates|rift'); ok(n.t.includes('depth '+(riftBest()+1)));
  setLvl(30); n=nextObjective(); eq(n.k,'tower'); ok(n.t.includes('The Rift opens at level '+RIFT_LV),n.t);
  S.mode='battle'; eq(nextObjective(),null,'town only');
}]
));

test('Hub: an unfinished daily quest costs nothing at dawn, and the Codex and help say so (and 1 more)',()=>steps(
  ['an unfinished daily quest costs nothing at dawn, and the Codex and help say so',()=>{
  S.ti={clr:{0:1,1:1,2:1}}; const P=S.player; P.xp=30; const hp=pMax(); endDay(); eq(P.xp,30); eq(pMax(),hp); ok(!S.notices.some(n=>n.c==='bad'));
  const c=cdx('basics'); ok(/simply lapses at dawn, at no cost/.test(c)&&!/dawn costs/.test(c)); ui.tab='help'; ok(/An unfinished quest costs nothing/.test(renderAll('help')));
}],
  ['the town opens after the 2nd clear, the shrine and the Tower after the 3rd, the rival after the 4th, whatever the level',()=>{
  setLvl(60); S.mode='town'; clears(1); ok(!townOpen()&&!faithOpen()&&!towerOpen()&&!rivalOpen()&&!siegeOpen(),'one clear');
  ui.tab='gates'; let h=renderAll('one clear'); ok(!/data-k="town"/.test(h)&&!/data-k="tower"/.test(h)&&!/The Board/.test(h),'no tabs, no board');
  clears(2); ok(townOpen()&&!faithOpen()&&!towerOpen()); h=renderAll('two'); ok(/The Board/.test(h)); ui.tab='market'; ok(/data-k="town"/.test(renderAll('two, the Necropolis'))); ui.tab='gates';
  clears(3); ok(faithOpen()&&towerOpen()&&!rivalOpen()); h=renderAll('three'); ok(/data-k="tower"/.test(h),'R40: the Tower is a Valley page');
  const keys=[...h.matchAll(/aria-keyshortcuts="(\d)"/g)].map(m=>+m[1]); eq(keys.join(),keys.map((x,i)=>i+1).join(),'number keys run 1, 2, 3... over the shown tabs');
  clears(4); ok(rivalOpen()); setLvl(9); clears(3); ok(!towerOpen()&&faithOpen(),'the Tower keeps its level 10 rule, the shrine its level 8');
  setLvl(7); ok(!faithOpen()&&!swear('hon'));
}]
));

test('Hub: a save that already used a feature keeps it; the story and tips announce the Tower and the shrine when they open',()=>steps(
  ['a save that already used a feature keeps it',()=>{
  setLvl(30); S.mode='town'; clears(0);
  S.build={crypt:1}; ok(townOpen(),'buildings'); S.build={}; S.reserve=[mkMinion({})]; S.army=[]; ok(townOpen(),'a benched minion'); S.reserve=[];
  S.faith={id:'hon',day:1}; ok(faithOpen()&&townOpen(),'an oath'); delete S.faith;
  S.tower.best=3; ok(towerOpen(),'a Tower floor'); S.tower.best=0;
  clears(3); S.rival.met=1; ok(rivalOpen(),'a rival met under the old three-clear rule'); clears(2); ok(!rivalOpen());
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{build:{forge:2}})))); ok(!('open' in g)&&!('unlocked' in g),'nothing stored');
}],
  ['the story and tips announce the Tower and the shrine when they open',()=>{
  setLvl(TW.unlock); S.mode='town'; clears(2); S.story={intro:1}; loreCheck(); ok(!S.story.tower0); ok(!TIPS.find(t=>t.id==='tower').when());
  clears(3); loreCheck(); ok(S.story.tower0,'the Tower passage'); ok(TIPS.find(t=>t.id==='tower').when()&&TIPS.find(t=>t.id==='faith').when());
  ui.tab='help'; const h=renderAll('help'); ok(h.includes('Once '+OPEN_AT.tower+' gates are cleared, from level '+TW.unlock)&&h.includes('Clear '+OPEN_AT.town+' gates'));
  ok(cdx('tower').includes('Opens once '+OPEN_AT.tower+' gates are cleared')&&cdx('town').includes('open once '+OPEN_AT.town+' gates are cleared'));
}]
));

test('Hub: the bounty board banks up to three, posts one each dawn while there is room, never expires (and 1 more)',()=>steps(
  ['the bounty board banks up to three, posts one each dawn while there is room, never expires',()=>{
  clears(2); S.mode='town'; const L=bounties(); eq(L.length,BOUNTY_N,'starts full');
  endDay(); const L2=bounties(); eq(L2.length,BOUNTY_N,'full: nothing new'); eq(L2.map(b=>b.id+b.base).join(),L.map(b=>b.id+b.base).join(),'kept as they were');
  L2[0].claimed=true; L2[1].claimed=true; eq(bounties().length,3,'claimed ones stay until dawn');
  endDay(); let L3=bounties(); eq(L3.length,2,'one left plus one new'); ok(L3.every(b=>!b.claimed)); eq(new Set(L3.map(b=>b.id)).size,2,'no two alike');
  L3.forEach(b=>b.claimed=true); endDay(); eq(bounties().length,1,'one a dawn, not a refill');
  S.bounty.list[0].claimed=true; S.day+=3; eq(bounties().length,3,'missed dawns each post one, up to three');
  ui.tab='gates'; ok(/banks up to 3 bounties that never expire/.test(renderAll('board')));
}],
  ['an old board from yesterday migrates: unclaimed contracts stay, claimed ones leave, one new is posted',()=>{
  clears(2); const g=normalizeSave({v:2,day:5,player:{lvl:6},bounty:{day:4,list:[{id:'kills',n:50,base:10,rw:{g:60},claimed:false},{id:'raise',n:6,base:0,rw:{dust:3},claimed:true},{id:'rooms',n:12,base:2,rw:{g:60},claimed:false}]}});
  S.bounty=g.bounty; S.day=5; const L=bounties(); eq(L.length,3); eq(L[0].id+L[0].base,'kills10'); eq(L[1].id,'rooms'); ok(!L.some(b=>b.claimed)); eq(S.bounty.day,5);
}]
));

})();

// ===== from 98-pacing
// Pacing the long game, R38 PR A (src/game-pacing.js): one unlock table, the first days, S.unlk, old saves, the late kit
// pulled earlier and the Codex's road ahead.
(function(){
const {test,ok,eq,fresh,richState,give,setLvl}=window.LOTD_T;
const MOD={work:()=>workOpen(),brew:()=>brewOpen(),town:()=>townOpen(),orders:()=>ordersOn(),rival:()=>rivalOpen(),faith:()=>faithOpen(),tower:()=>towerOpen(),sieges:()=>siegeOpen(),
  pit:()=>pitOpen(),appr:()=>apprOpen(),garden:()=>gardenOpen(),crypt:()=>cryptOpen(),cons:()=>consOpen(),trials:()=>trialOpen(),rift:()=>riftOpen(),abbey:()=>abbeyOpen(),ngp:()=>canNGP()};
test('Pacing: every system has an unlock row, and each row answers as its module does (and 2 more)',()=>steps(
  ['every system has an unlock row, and each row answers as its module does',()=>{
  eq(new Set(UNLOCK.map(u=>u.id)).size,UNLOCK.length); ok(UNLOCK.length>=20); UNLOCK.forEach(u=>ok(u.name&&(u.id==='gates'||u.hint)&&['core','web','late'].includes(u.ph)&&(!u.pre||UNLOCK_BY[u.pre]),u.id));
  for(const st of ['fresh','rich','mid']){ if(st==='rich') richState(); else if(st==='fresh') fresh(); else { fresh(12); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.build={crypt:1,library:2}; }
    for(const k in MOD) eq(unlocked(k),!!MOD[k](),st+': '+k); }
}],
  ['day one opens the gates alone; the workbench and brewing wait for the gear and trophies that want them',()=>{
  fresh(); const open=UNLOCK.filter(u=>unlocked(u.id)).map(u=>u.id); eq(open.join(),'gates');
  S.dust=5; ok(!workOpen(),'dust alone, before a clear'); S.ti=S.ti||{}; S.ti.clr={0:1}; ok(workOpen(),'a clear and dust'); S.dust=0; ok(!workOpen()); give('2-wa'); ok(workOpen(),'a clear and spare gear');
  S.trophies={}; ok(!brewOpen()); S.trophies={'Tunnel Rat':PACE_BREW_TRO}; ok(brewOpen()); S.trophies={}; S.ti.brewed=1; ok(brewOpen(),'kept once used');
  PACE_ON=false; try{ S.ti.brewed=0; ok(brewOpen()); } finally { PACE_ON=true; }
}],
  ['S.unlk keeps the first day each system opened, says "New:" at dawn, and survives a save',()=>{
  fresh(); delete S.unlk; S.notices=[]; eq(unlkTick(true).length,0,'a new record is seeded quietly'); eq(S.unlk.gates,1); eq(S.notices.length,0);
  S.day=4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1}; const f=unlkTick(true).map(u=>u.id); ok(f.includes('town')); eq(S.unlk.town,4); ok(S.notices.some(n=>/^New: The town and the Reserve/.test(n.m)));
  S.day=9; unlkTick(true); eq(S.unlk.town,4,'the first day stays');
  S.unlk.junk=3; S.unlk.faith=-1; const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.unlk.town,4); ok(!('junk' in o.unlk)&&!('faith' in o.unlk)); S.unlk=[1]; ok(!('unlk' in normalizeSave(JSON.parse(JSON.stringify(S)))));
}]
));

test('Pacing: an old save keeps every system it had open, and is seeded without a flood of "New:" (and 2 more)',()=>steps(
  ['an old save keeps every system it had open, and is seeded without a flood of "New:"',()=>{
  richState(); delete S.unlk; S.notices=[]; unlkTick(true); eq(S.notices.length,0); UNLOCK.filter(u=>unlocked(u.id)).forEach(u=>eq(S.unlk[u.id],S.day,u.id));
  S.build.crypt=1; S.build.workshop=1; S.ti.crRepelled=0; ok(unlocked('workshop'),'a Workshop already built stays open');
}],
  ['the late kit comes sooner: the Workshop by a crypt that held, half-price first parts, corruption from elites, earlier forms',()=>{
  fresh(30); S.build={crypt:1}; S.ti=S.ti||{}; ok(!BUILD.workshop.open()); S.ti.crRepelled=PACE_WS_HELD; ok(BUILD.workshop.open()); PACE_ON=false; try{ ok(!BUILD.workshop.open()); } finally { PACE_ON=true; }
  S.ti.constructs=0; const p=partTrophies(); S.ti.constructs=1; ok(partTrophies()>p);
  if(typeof PHYL_ON!=='undefined'){ PHYL_ON=true; S.player.corr=0; corrRaised({elite:true}); ok(S.player.corr>0,'an elite raised'); S.player.corr=0; corrRaised({}); eq(S.player.corr,0); }
  ok(FM_FORM_AT<50&&FM_FORM_S2<75&&FM_FORM_S3<100); ok(ABBEY_TOWER<=80);
}],
  ['the road ahead lists every row; a closed one gives its next step, or Later, never further',()=>{
  fresh(); const R=roadRows(); eq(R.length,UNLOCK.length); const h=codexSection('road'); UNLOCK.forEach(u=>ok(h.includes(u.name),u.name));
  ok(R.every(r=>r.st!=='next'||!r.u.pre||unlocked(r.u.pre)),'a hint only one step ahead'); ok(R.some(r=>r.st==='later')); ok(!h.includes(UNLOCK_BY.rift.hint),'the Rift is Later on day one');
  richState(); ok(/Open since day/.test(codexSection('road'))||UNLOCK.some(u=>unlocked(u.id)));
}]
));

})();

// ===== from 98-ux
// UX and onboarding, R18 PR A: paced tips with Codex links, What next for the newer systems, the Codex "?" on panel headings,
// and Why did I lose (src/game-lost.js).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,give,renderAll,TABS,richState,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const cxIds=()=>new Set(CODEX.map(c=>c[0]));
test('Tips: each has a kind and a Codex page that exists; every moment reads without error; nothing stale (and 1 more)',()=>steps(
  ['each has a kind and a Codex page that exists; every moment reads without error; nothing stale',()=>{
  fresh(1); const ids=cxIds();
  for(const t of TIPS){ ok(['core','ctx','sys'].includes(tipKind(t)),'kind of '+t.id); ok(ids.has(tipCx(t)),'Codex page of '+t.id+': '+tipCx(t)); ok(TIP_META[t.id],'listed in TIP_META: '+t.id);
    for(const m of ['town','battle','raise','defeat']){ S.mode=m; try{ t.when(); }catch(e){ ok(false,t.id+' in '+m+': '+e.message); } } S.mode='town'; }
  const all=TIPS.map(t=>t.m).join(' ');
  ok(!/four Old Gods/.test(all),'five gods'); ok(/5, 10, 18 and 28/.test(TIPS.find(t=>t.id==='trait').m),'every evolution step');
  ok(/twist/.test(TIPS.find(t=>t.id==='phase').m)); eq(GODS.length,5);
  ['heart','brews','orders','dread','nemesis','mark','awaken','bmarket','insc','cosmetic'].forEach(id=>ok(TIPS.some(t=>t.id===id),'a tip for '+id));
}],
  ['at most one new system a day; core and moment tips are never held; the pace survives a save',()=>{
  fresh(1); S.tips={}; S.player.pts=0; S.mode='town'; ui.tab='gates';
  const sys=TIPS.filter(t=>tipKind(t)==='sys'); const A=sys[0], B=sys[1]; const wA=A.when, wB=B.when;
  try{ A.when=()=>S.mode==='town'; B.when=()=>S.mode==='town'; TIPS.forEach(t=>{ if(t!==A&&t!==B) S.tips[t.id]=1; });
    eq(currentTip().id,A.id); dismissTip(A.id); eq(currentTip(),null,'the second system waits'); eq(S.tips.pace.sys,1);
    S.player.pts=3; delete S.tips.stats; S.player.lvl=1; eq(currentTip().id,'stats','a core tip still shows'); dismissTip('stats');
    dismissTip(A.id); eq(S.tips.pace.sys,1,'dismissing twice counts once');
    const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(g.tips.pace),JSON.stringify(S.tips.pace),'kept by a save');
    const bad=JSON.parse(JSON.stringify(S)); bad.tips.pace='x'; ok(!('pace' in normalizeSave(bad).tips),'a bad pace is dropped');
    S.day++; eq(currentTip().id,B.id,'the next dawn brings it');
  } finally { A.when=wA; B.when=wB; }
}]
));

test('Tips: the box links its Codex page in town, not in a fight',()=>{
  fresh(1); S.tips={}; S.player.pts=3; ui.tab='gates'; let h=renderAll('tip in town'); ok(new RegExp('data-a="cxgo" data-k="'+tipCx(TIPS.find(t=>t.id==='stats'))+'">Read more in the Codex').test(h),'the link');
  ACTIONS.cxgo('basics'); eq(ui.tab,'codex'); eq(ui.cx,'basics');
  dismissTip('stats'); arena([foe()]); h=renderAll('tip in battle'); ok(/class="tip"/.test(h)&&!/Read more in the Codex/.test(h),'no tab jump mid-fight');
});
test('Codex links: every cxgo on every town tab opens a page that exists; panel headings carry a "?"',()=>{
  richState(); const ids=cxIds(), seen=new Set(); let heads=0;
  for(const t of TABS){ ui.tab=t; const h=renderAll('tab '+t); for(const m of h.matchAll(/data-a="cxgo" data-k="([^"]+)"/g)){ ok(ids.has(m[1]),'tab '+t+' links '+m[1]); seen.add(m[1]); } heads+=(h.match(/class="cx-ln"/g)||[]).length; }
  ok(heads>=12,'"?" links on headings: '+heads); ok(seen.size>=10,'pages linked: '+seen.size);
  for(const k of Object.keys(H_CX)) ok(ids.has(H_CX[k]),'heading '+k+' -> '+H_CX[k]);
  ui.tab='codex'; ok(!/class="cx-ln"/.test(renderAll('codex')),'not inside the Codex itself');
  ui.tab='gates'; let h=renderAll('fold'); ok(/<h2 class="win-h" id="h-goal">What next<span class="fold-sum">/.test(h)||!/id="h-goal"/.test(h),'unmapped headings untouched');
});
test('What next: orders, a nemesis, a free inscription, a heart to forge, a siege and the black market',()=>{
  fresh(20); S.mode='town'; S.player.pts=0; S.player.sp=0;
  S.nem=[{id:'n1',name:'Grubjaw',g:0,lvl:5,k:1,v:[{n:'Bob',d:1}]}]; ok(goalsAll().some(x=>/Grubjaw waits for you in the Rat Warren/.test(x.t)),'a nemesis');
  S.ti=S.ti||{}; S.ti.got={}; let i=0; for(const t of TITLES){ if(i++>=40) break; S.ti.got[t.id]=1; } S.insc=[]; ok(goalsAll().some(x=>/inscription slot/.test(x.t)&&x.k==='titles'),'an inscription');
  const b=Object.keys(BUILD)[0]; S.town=S.town||{}; S.town[b]=1; if(ordersOn()){ orders(); ok(goalsAll().some(x=>/orders are posted/.test(x.t)),'orders'); pickOrder(0); ok(!goalsAll().some(x=>/orders are posted/.test(x.t)),'taken'); }
  S.day=14; ok(goalsAll().some(x=>/black market/.test(x.t))===bmOpen(),'the black market on its day');
  eq(goals().length<=GOAL_N,true,'still at most '+GOAL_N+' shown');
});
test('Why did I lose: the room is kept turn by turn with the blow, the answers and the bestiary; the defeat screen and History show it',()=>{
  fresh(5); const e=foe({atk:9999,name:'Tunnel Rat'}); const r=arena([e]); r.tj=[]; r.tjh={}; fix(.5); S.player.hp=1; const P=S.player;
  act('strike'); eq(S.mode,'defeat'); const x=S.lost[0]; ok(x,'recorded'); eq(x.d,S.day); eq(x.g,0); ok(x.turns.length>0,'lines'); ok(x.turns.every(t=>t[0]===1),'turn 1');
  ok(x.fb&&x.fb.n==='Tunnel Rat','the blow'); ok(x.hp[1]&&x.hp[1][0]===0,'where you stood'); ok(x.foes.some(f=>f.n==='Tunnel Rat'),'still standing');
  ok(typeof x.kn==='number','what the bestiary knew'); ok(lostShown(x)&&/card showed/.test(lostShown(x)));
  let h=renderAll('defeat'); ok(/data-a="lostv" data-k="0"/.test(h)&&/Why did I fall/.test(h),'the defeat link');
  ACTIONS.lostv('0'); h=renderAll('defeat open'); ok(/class="lost"/.test(h)&&/Turn 1/.test(h)&&/Was it shown\?/.test(h)&&/The bestiary/.test(h),'the room on the defeat screen');
  ACTIONS.lostv('0'); eq(ui.lostV,null);
  returnTown(); ui.tab='hist'; h=renderAll('history'); ok(/Why you fell/.test(h)&&/See the room/.test(h),'History lists it'); ACTIONS.lostv('0'); ok(/Turn 1/.test(renderAll('history open')));
  for(let i=0;i<4;i++){ const r2=arena([foe({atk:9999})]); S.player.hp=1; act('strike'); returnTown(); } eq(S.lost.length,LOST_N,'the last '+LOST_N);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(JSON.stringify(g.lost),JSON.stringify(S.lost),'kept by a save');
  const bad=JSON.parse(JSON.stringify(S)); bad.lost=[{d:1,g:0,turns:[[1,'<b>x</b>'],['y',2]],hp:null},{x:1},5]; const n=normalizeSave(bad).lost; eq(n.length,1); eq(n[0].turns.length,1); eq(JSON.stringify(n[0].hp),'{}');
  S.lost=n; ui.tab='hist'; ui.lostV=0; h=renderAll('escaped'); ok(h.includes('&lt;b&gt;x&lt;/b&gt;')&&!h.includes('<b>x</b>'),'a line from a save is text');
  const before=S.lost.length; S.ti.clr={5:1}; S.mode='town'; ok(startNGP(null,[])); ok(!S.lost||S.lost.length===0,'New Game+ starts a clean book'); invariants('lost');
});
test('Why did I lose: a boss move names its warning and its answer; a wound names its cure',()=>{
  const x={d:1,g:0,room:3,lv:9,turns:[],hp:{},foes:[],fb:{n:'The Rat King',k:'sig',mv:'sunder',w:1}};
  ok(/announced 1 turn ahead/.test(lostShown(x))); ok(lostAnswers(x).some(a=>/Taunt it onto a vanguard/.test(a)));
  const d={d:1,g:0,room:0,lv:3,turns:[],hp:{},foes:[],fb:{k:'dot',dot:'bleed'}}; ok(/go past your ward/.test(lostShown(d))); ok(lostAnswers(d).some(a=>/Healing Draught/.test(a))); eq(lostKnew(d),null);
  const k={d:1,g:0,room:0,lv:3,turns:[],hp:{},foes:[],fb:{n:'Tunnel Rat',k:'hit'},kit:'pack',kn:0,kills:3}; ok(/not studied its kind \(3 of 25 kills\)/.test(lostKnew(k))); ok(lostAnswers(k).some(a=>a.startsWith(KITS.pack.name)));
});

})();

// ===== from 52-help-records-blessings
// How to play audit, name clashes, records, faith blessings, the Tower tab lock and the titles rarity dropdown.
(function(){
const {test,ok,eq,fix,setLvl,foe,arena,mkMinion,renderAll,wonRoom}=window.LOTD_T;
test('Help: How to play reads its numbers from the game and lists what opens later',()=>{
  ui.tab='help'; const h=renderAll('help');
  ok(h.includes('last '+BAK_N+' days'),'backup days'); ok(h.includes('level '+ULT_LV)); ok(h.includes('level '+FAITH_LV)); ok(h.includes('level '+TW.unlock));
  ok(h.includes(Object.values(ORDER_KEYS).map(r=>CMDS[r].name).join(', ')),'order names in key order');
  ok(/saves itself after every action/.test(h)); ok(!/rise to your level/.test(h),'cursed gates rise to just below your level');
  eq(HELP_LATER().length,12); setLvl(25); ok(HELP_LATER().find(x=>x[0]==='Ultimates')[2],'marked open');
  ui.tab='settings'; const st=renderAll('settings'); ok(/after every action/.test(st)&&!/every time you are in town/.test(st)); ok(/each gate, the Tower, the Rift/.test(st),'music text is current');
});
test('Names: no skill upgrade, unique power, order, affix or basic action shares a name with another',()=>{
  const names=[['Strike','action'],['Soul Siphon','action'],['Bone Ward','action']];
  Object.values(SKILL_MODS).forEach(M=>{ names.push([M.a[0],'upgrade'],[M.b[0],'upgrade']); });
  Object.values(FLAGS).forEach(f=>names.push([f.slice(0,f.indexOf(':')),'power']));
  Object.values(CMDS).forEach(c=>names.push([c.name,'order'])); Object.values(AFFIX).forEach(a=>names.push([a.name,'affix']));
  SKILLS.forEach(s=>names.push([s.name,'skill'])); Object.values(ULTS).forEach(u=>names.push([u.name,'ultimate']));
  const seen={}; for(const [n,k] of names){ ok(!seen[n],n+' is both '+seen[n]+' and '+k); seen[n]=k; }
});
test('Records: biggest hit, fastest clear, most kills and gold, deepest floor; kept through New Game+ and repaired on load (and 1 more)',()=>steps(
  ['biggest hit, fastest clear, most kills and gold, deepest floor; kept through New Game+ and repaired on load',()=>{
  setLvl(30); const t=foe({hp:1e6}); arena([t]); hurtFoe(t,1234); eq(S.rec.hit.v,1234); hurtFoe(t,50); eq(S.rec.hit.v,1234,'only a bigger hit counts'); flee();
  S.ti=S.ti||{}; S.watches=3; startRun(0); S.run.tt=17; S.run.kills=9; S.run.goldTot=321; S.run.cleared=true; returnTown();
  eq(S.rec.fast[0].t,17); eq(S.rec.kills.v,9); eq(S.rec.gold.v,321);
  S.watches=3; startRun(0); S.run.tt=25; S.run.cleared=true; returnTown(); eq(S.rec.fast[0].t,17,'slower does not replace');
  arena([foe({hp:0,dead:true})]); S.run.tw=37; S.run.di=5; roomWon(); eq(S.rec.floor.v,37); returnTown();
  ui.tab='rec'; const h=renderAll('records'); ok(h.includes('h-rec')&&h.includes('1,234')&&h.includes('17 turns')&&h.includes('<b>37</b>'));
  const keep=JSON.stringify(S.rec); S.ti.clr={5:1}; S.mode='town'; if(typeof canNGP==='function'&&canNGP()){ startNGP(null); eq(JSON.stringify(S.rec),keep,'kept through New Game+'); }
  const g=normalizeSave({v:2,player:{lvl:5},rec:{hit:{v:5,day:1},kills:{v:-1,day:1},fast:{0:{t:9,day:2},9:{t:1,day:1}},sec:{1:4,8:2},junk:1}});
  eq(g.rec.hit.v,5); eq('kills' in g.rec,false); eq(Object.keys(g.rec.fast).join(),'0'); eq(Object.keys(g.rec.sec).join(),'1'); eq('junk' in g.rec,false);
  eq('rec' in normalizeSave({v:2,player:{lvl:5},rec:7}),false);
}],
  ['a turn counter runs through the whole gate, and a slain secret master notes its day',()=>{
  setLvl(30); S.watches=3; startRun(0); const r=S.run; skillTick(); skillTick(); eq(r.tt,2);
  const e=makeSecret(0,5); r.enemies=[e]; e.hp=0; checkDeaths(); eq(S.rec.sec[0],S.day); flee();
}]
));

test('Faith: rank 5 grants the last boon — Grace saves Morrow\'s faithful, the Tithe starts the Profane with Souls',()=>{
  setLvl(30); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.mode='town'; S.gold=1e6; ok(swear('hon')); S.faith.dev=DEV_RANKS*DEV_STEP; ok(blessed('hon'));
  arena([foe({hp:1e6})]); const P=S.player; S.run.tw=5; P.hp=0; ok(playerFalls(),'no Grace in the Tower'); S.mode='town'; S.run=null; arena([foe({hp:1e6})]); P.hp=0; ok(!playerFalls(),'saved'); eq(P.hp,Math.round(pMax()*GRACE_HP)); P.hp=0; ok(playerFalls(),'only once a run');
  returnTown(); S.mode='town'; ok(renounce()); ok(swear('dis')); ok(!blessed('dis'),'devotion starts over'); S.watches=3; startRun(0); eq(S.run.souls||0,0); flee();
  S.faith.dev=DEV_RANKS*DEV_STEP; S.watches=3; startRun(0); eq(S.run.souls,TITHE_SOULS); flee();
  ui.tab='pantheon'; ok(renderAll('shrine').includes('Tithe of Souls')); ui.tab='codex'; ui.cx='faith'; ok(renderAll('cx faith').includes('Grace: once a gate run'));
});
test('Tower tab: not shown at all until the Tower opens (three gate clears and level 10)',()=>{
  setLvl(TW.unlock); S.mode='town'; ui.tab='gates'; ACTIONS.tab('tower'); eq(ui.tab,'gates'); ui.tab='tower'; const h=renderAll('closed');
  eq(ui.tab,'gates','falls back'); ok(!/data-a="tab" data-k="tower"/.test(h),'no tab');
  S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); ACTIONS.tab('tower'); eq(ui.tab,'tower'); ok(/data-a="tab" data-k="tower"/.test(renderAll('open')));
});
test('Titles: rarity is one dropdown, and the log is not a live region (a separate one announces new lines)',()=>{
  S.mode='town'; ui.tab='titles'; ui.ttf='all'; let h=renderAll('titles'); ok(/<select data-a="ttf"/.test(h)); ok(!/data-k="r\d"/.test(h),'no rarity chips');
  ACTIONS.ttf('r2'); h=renderAll('rare'); ok(/<option value="r2" selected/.test(h)); ui.ttf='all';
  arena([foe()]); ok(!/class="log" aria-live/.test(renderAll('battle'))); ok(typeof srAnnounce==='function');
});
test('Records: Tower and Rift splits, win streak, damage survived, minion level, fused traits and gold held; kept through New Game+',()=>{
  setLvl(30); S.tower.best=20; startTower(1); const r=S.run;
  for(let f=0;f<11;f++){ r.tt=(r.tt||0)+5; S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); if(f<10) descend(); } eq(S.rec.tw10.v,50,'ten floors at five turns each'); returnTown();
  eq(S.rec.streak.v,1,'a Tower climb with floors won counts as a win');
  S.watches=3; startRun(0); S.run.dt=321; S.run.cleared=true; returnTown(); eq(S.rec.taken.v,321); eq(S.rec.streak.v,2);
  S.watches=3; startRun(0); S.run.dt=9999; S.mode='defeat'; returnTown(); eq(S.rec.taken.v,321,'a fall does not count');
  S.army=[]; mkMinion({lvl:23}); S.gold=4321; checkTitles(); eq(S.rec.mlv.v,23); eq(S.rec.held.v,4321); S.gold=10; checkTitles(); eq(S.rec.held.v,4321,'the most held stays');
  riftFast({rift:12,tt:30}); eq(S.rec.riftF[10].t,30); riftFast({rift:13,tt:40}); eq(S.rec.riftF[10].t,30,'slower does not replace'); eq(riftFastBest(10),30); eq(riftFastBest(15),Infinity); riftFast({rift:4,tt:2}); eq(Object.keys(S.rec.riftF).join(),'10','below the first band: no record');
  const a=mkMinion({traits:['thick']}), b=mkMinion({traits:['vicious']}); S.gold=1e6; S.mode='town'; if(fuse(a.uid,b.uid)) eq(S.rec.ftr.v,2);
  ui.tab='rec'; const h=renderAll('records'); ok(h.includes('Longest win streak')&&h.includes('Highest minion level')&&h.includes('Most gold held at once')&&h.includes('50 turns')&&h.includes('The Rift, depth 10'));
  const keep=JSON.stringify(S.rec); S.ti.clr={5:1}; S.mode='town'; ok(startNGP(null)); eq(JSON.stringify(S.rec),keep,'kept through New Game+');
  save(); S=null; loadGame(); eq(S.rec.tw10.v,50); eq(S.rec.riftF[10].t,30); eq(S.rec.streak.v,2);
  const g=normalizeSave({v:2,player:{lvl:5},rec:{tw10:{v:-3,day:1},held:{v:9,day:2},riftF:{10:{t:5,day:1,d:12},x:{t:1,day:1,d:1},15:{t:0,day:1,d:15}}}});
  ok(!('tw10' in g.rec)); eq(g.rec.held.v,9); eq(Object.keys(g.rec.riftF).join(),'10');
});

})();
