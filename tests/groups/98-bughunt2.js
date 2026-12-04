// The 2026-12-04 bug hunt (after phase 6): the garden's essence mark on reload, the battle log's doubled hex, where a trait came
// from, the town plan, the Codex's question page and town costs, and the Turkish reader (big numbers, labels, choices, hit tails).
(function(){
const {test,ok,eq,fresh}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };

test('Bug hunt 2: a garden plot keeps its Soul Essence mark through a save and load',()=>{
  fresh(); const raw=JSON.parse(JSON.stringify(S)); raw.garden=[{c:{name:'Tunnel Rat'},d:2,f:{ess:1,meal:1,junk:5}}]; const g=normalizeSave(raw);
  eq(g.garden[0].f.ess,1,'the essence mark stays (once a plot)'); eq(g.garden[0].f.meal,1); ok(!('junk' in g.garden[0].f),'unknown marks still go');
});
test('Bug hunt 2: a trait reads where it came from without "from taken from"',()=>{
  const w='taken from the Ford, its body pious'; ok(/^(taken|raised|rose|built|grown|bought|reclaimed) /.test(w));
  eq(tr('Warded (taken from The Hill Road field, its body pious)').startsWith('Warded ('),true);
  ok(!/from evolution/.test(tr('Grave-bound (from evolution or fusion)')),'Turkish');
});
test('Bug hunt 2: the town plan keeps its dots and the gate names clear of the labels and the road',()=>{
  fresh(); S.reserve=[]; for(let i=0;i<8;i++) S.reserve.push({uid:900+i,nick:'R'+i,name:'Tunnel Rat',lvl:1,role:'striker',hp:1,maxHp:1,atk:1});
  const h=townPlanHTML(), xs=[...h.matchAll(/class="tp-dot rs" cx="([\d.]+)" cy="([\d.]+)"/g)].map(m=>[+m[1],+m[2]]);
  if(xs.length){ ok(xs.every(([x,y])=>x<TOWN_PLAN.yard[0]-5&&x>6.5),'the Reserve stands beside the Yard, inside the wall'); ok(xs.every(([x,y])=>y>TOWN_PLAN.war[1]+9),'below the War table\'s name'); }
  ok(/class="tp-road" d="M50 7V111.5/.test(h),'the road stops short of the gate names');
});
test('Bug hunt 2: the Codex shows its questions before the page list, and town costs one level a row',()=>{
  fresh(); ui.cx='ask'; const h=codexHTML(); ok(h.indexOf('cx-ask')>=0&&h.indexOf('cx-ask')<h.indexOf('cx-nav'),'questions first');
  ok(!/<span class="u-sub">sets<\/span>/.test(h),'no note that only repeats the page name');
  const t=codexSection('town'); ok(!/level 2: \d+ gold/.test(t)&&/Level 2/.test(t),'each level its own row');
  ok(!/\. Level 5:/.test(t),'specializations: one level a line');
});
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
