// The 2026-12-03 bug hunt: what a real browser and a played game turned up (the title screen left a blank page, fastest-clear turns,
// skill mana costs, combat text, plurals, Turkish number endings and untranslated lines, the Story label, the Ossuary line).
(function(){
const {test,ok,eq,fresh,foe,arena,renderAll}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };

test('Bug hunt: leaving the title screen paints the whole game, not only the header',()=>{
  fresh(); ui.title=false; const fakeTop={outerHTML:''}, m={innerHTML:''}, r={children:[],innerHTML:''}, q=app.querySelector;
  app.firstElementChild=fakeTop; app.querySelector=s=>s==='.main'?m:s==='.rail'?r:null;   /* the page as the title screen left it: a shell with no header */
  try{ Object.assign(PAINTED,{top:fakeTop,hdr:'',main:'TITLE',rail:[],tail:'',lang:VIEW.lang}); app.innerHTML='';
    paintApp('<header class="top">H</header>','<p>GATES</p>',['<div>R</div>'],'');
    ok(app.innerHTML.includes('<header class="top">')&&app.innerHTML.includes('GATES'),'a full repaint: header, main column and rails'); eq(fakeTop.outerHTML,'','the old shell was not swapped for the header');
  } finally{ delete app.firstElementChild; app.querySelector=q; for(const k in PAINTED) delete PAINTED[k]; }
});
test('Bug hunt: the fastest-clear record counts the turn that wins each room, and a sweep sets none',()=>{
  fresh(5); const r=arena([foe({hp:1,maxHp:1})]); r.tt=0; act('strike'); eq(S.mode,'raise'); eq(r.tt,1,'one turn, one room');
  fresh(5); S.rec={}; const r2=arena([foe({hp:1,maxHp:1})]); r2.tt=4; r2.cleared=true; r2.sweep=1; recRun(r2,'cleared'); ok(!(S.rec.fast&&S.rec.fast[0]),'no record from a sweep');
  delete r2.sweep; recRun(r2,'cleared'); eq(S.rec.fast[0].t,4);
});
test('Bug hunt: skill mana costs are whole numbers',()=>{
  fresh(20); S.build=S.build||{}; S.build.altar=3; S.spec={altar:{3:'a'}}; eq(skillK(),.95,'the Blood Altar discount'); for(const s of SKILLS.filter(x=>x.cost)){ const c=skCost(s); eq(c,Math.round(c),s.name+' costs whole mana'); }
});
test('Bug hunt: plurals read "Best 1 turn"; a boss name mid-sentence reads "the Rat King"',()=>{
  fresh(10); S.rec={fast:{0:{t:1,day:1,heat:0}}}; S.ti=S.ti||{}; S.ti.clr={0:1}; ui.tab='gates'; let h=renderAll('best 1 turn'); ok(h.includes('Best 1 turn<'),'Best 1 turn'); ok(!h.includes('1 turns'));
  eq(theName('The Rat King'),'the Rat King');
});
test('Bug hunt: Turkish endings follow the number ("%20\'si", "%30\'u", "kat 30\'da")',()=>{
  eq(trSuffix("%20'i"),"%20'si"); eq(trSuffix("%30'ini"),"%30'unu"); eq(trSuffix("%40'ine"),"%40'ına"); eq(trSuffix("%25'inde"),"%25'inde"); eq(trSuffix("%7'luk"),"%7'lik");
  eq(trSuffix("kat 30'de"),"kat 30'da"); eq(trSuffix("seviye 40'den"),"seviye 40'tan"); eq(trSuffix("20'yi"),"20'yi"); eq(trSuffix("3'te"),"3'te"); eq(trSuffix("%12.5'i"),"%12.5'i"); eq(trSuffix("x2'den"),"x2'den");
  ok(tr('Rank 2: Deal 50% of your Siphon and freeze your target for 1 turn. Bosses resist 40% of the time.').includes("%50'si"),'a rank line: label and sentence');
  ok(tr('Petrified: Enemy crits cannot crit you: they land as plain hits and open no wound.').startsWith('Taşlaşmış: Düşman'),'a label before a sentence with a colon');
  ok(!/Throne of Ash to unlock/.test(tr('Clear the Throne of Ash to unlock New Game+ 1. You start again at level 1 with your titles, your bestiary and one unique, against foes with 15% more HP and attack that pay 25% more XP and gold.')),'the New Game+ note');
  ok(tr('“Write your own name, and let the rest rest.”').startsWith('“Kendi'),'a quoted line');
  eq(tr('Best 1 turn'),'En iyi 1 tur');
});
test('Bug hunt: the Story preset reads as Story; the Ossuary at its top level says "its own level"',()=>{
  fresh(); newGameMode('story'); eq(modeLabel(S),'Story'); fresh(); newGameMode('hardened'); eq(modeLabel(S),'Hardened');
  fresh(); newGameMode('custom',{foeHp:80,foeAtk:100,raise:100,gold:100,siege:100}); eq(modeLabel(S),'Custom');
  ok(/own level$/.test(SIEGE_PERK.ossuary.t(SIEGE_OSS_REF+1)),'no "level -0"'); ok(/level -\d+$/.test(SIEGE_PERK.ossuary.t(1)));
});
test('Bug hunt: studying at the Library or standing watch in the Crypt on the last watch closes the day (a reload used to)',()=>{
  fresh(10); S.build=S.build||{}; S.build.library=1; S.watches=1; const d0=S.day; ok(!rsStudyWhy(),'can study'); rsStudy(); ok(S.day===d0+1||S.mode==='siege','the day closed'); ok(S.watches>0||S.mode==='siege');
  fresh(10); S.watches=2; const d1=S.day; S.build.library=1; rsStudy(); eq(S.day,d1,'a watch left: the same day'); eq(S.watches,1);
});
test('Bug hunt: every foe kit has a spirit spell (the abbey\'s Ink Wraith and Chained Lector broke the Market)',()=>{
  for(const k of new Set(Object.values(KIT_OF))){ ok(SPELL[k]&&SPELL[k].d,'a spell for '+k); ok(WISP_TXT[WISP_OF[k]],'a wisp blessing for '+k); }
  fresh(30); S.spells=['Chained Lector|5','Ink Wraith|5']; S.mode='town'; ui.tab='market'; ui.mk='spirits'; const h=renderAll('spirit spells from the abbey'); ok(h.includes('Hexes and sunders the target'),'the Lector\'s spell is listed');
});
})();
