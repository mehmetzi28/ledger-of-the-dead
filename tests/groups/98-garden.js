// The grave garden, R23 PR B (src/game-garden.js): plots by Embalmery level, growth by days (levels, a stage, the raise bonus),
// rot past 8 (Grave Salt and the Ice House hold it), fertilizers, grafting a kit, the raise itself, the save.
(function(){
const {test,ok,eq,fix,fresh,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const body=o=>({c:Object.assign({name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:5,hf:1,af:1},o),day:S.day});
const yard=lv=>{ fresh(30); S.mode='town'; S.run=null; S.gold=1e6; S.dust=1e4; S.salts=5; S.build=Object.assign({},S.build,{embalm:lv==null?1:lv}); S.embalm=[body(),body({name:'Crypt Ghoul',base:'Crypt Ghoul'})]; S.garden=[]; S.trophies={}; return S; };

test('Garden: plots by Embalmery level; plant a kept body; growth by days; rot from 8 unless salted or iced',()=>{
  yard(0); ok(!plant(0),'no Embalmery'); yard(1); eq(gardenPlots(),2); S.build.embalm=5; eq(gardenPlots(),6); S.build.embalm=1;
  ok(plant(0)); eq(S.embalm.length,1); eq(gardenL().length,1); const p=gardenL()[0];
  let G=gGrowth(p); eq(G.lv,0); eq(G.st,0); eq(G.ch,10);
  S.day+=3; G=gGrowth(p); eq(G.lv,1); eq(G.ch,20); S.day+=1; eq(gGrowth(p).lv,2);
  S.day+=1; G=gGrowth(p); eq(G.st,1); eq(G.lv,2); eq(G.ch,30); ok(!G.rot);
  S.day+=3; ok(gGrowth(p).rot,'day 8: over-ripe'); gardenDawn(); eq(T_('overripe'),1); gardenDawn(); eq(T_('overripe'),1,'announced once');
  ok(fertilize(0,'salt')); ok(!gGrowth(p).rot,'a salt holds it a day'); eq(S.salts,4);
  S.day+=1; ok(gRotten(p)); S.build=Object.assign({},S.build,{chapel_vesh:1}); if(typeof iceHouse==='function'&&iceHouse()) ok(!gRotten(p),'the Ice House');
  plant(0); ok(!plant(0),'no kept body left');
});
test('Fertilizers: Bone Meal a level, Blood Soil a ward, Moonlit Water only on a Pale Tide; a graft of another kind\'s kit',()=>{
  yard(); plant(0); const p=gardenL()[0]; ok(fertilize(0,'meal')); eq(S.dust,1e4-GARDEN_MEAL); eq(gGrowth(p).lv,1); ok(!fertilize(0,'meal'),'once');
  ok(!fertilize(0,'blood'),'no mender trophies'); S.trophies={'Marrow Mite':3}; ok(fertilize(0,'blood')); ok(!S.trophies['Marrow Mite']);
  S.omen={day:S.day,id:null}; ok(!fertilize(0,'moon'),'not without a Pale Tide'); S.omen={day:S.day,id:'paletide'}; ok(fertilize(0,'moon')); eq(gGrowth(p).st,1);
  S.trophies={'Tunnel Rat':5,'Grave Beetle':3,'Bog Witch':2}; eq(canon(graftOpts(p)),canon(['Grave Beetle']),'another kind, with 3 trophies'); ok(graft(0,'Grave Beetle')); eq(p.g,'Grave Beetle'); ok(!S.trophies['Grave Beetle']); ok(!graft(0,'Grave Beetle'),'once');
});
test('Raising a plot: the stage, the levels, the ward and the graft rise with it; the plot empties; titles count',()=>{
  yard(); plant(0); const p=gardenL()[0]; S.day+=5; S.trophies={'Marrow Mite':3,'Grave Beetle':3}; fertilize(0,'blood'); graft(0,'Grave Beetle');
  const c0=gardenChance(0); ok(c0>0); fix(0); const n0=S.army.length+(S.reserve||[]).length; const r=gardenRaise(0); ok(r&&r.ok,'raised'); eq(gardenL().length,0);
  const m=S.army.concat(S.reserve||[]).find(x=>x.graft==='Grave Beetle'); ok(m,'the graft'); eq(m.stage,1); eq(m.lvl,7); ok(m.traits.includes('warded')); eq(m.lvl0,m.lvl-EVOLVE_AT[1]);
  eq(echoV(m,KIT_OF['Grave Beetle']),GRAFT_K); ok(echoKits(m).includes(KIT_OF['Grave Beetle'])); eq(T_('gardenRaised'),1); eq(T_('graftRaised'),1);
  yard(); plant(0); S.day+=9; fix(0); gardenRaise(0); const q=S.army.concat(S.reserve||[]).slice(-1)[0]; ok(q.cd==='rot'||q.traits.includes('necrotic'),'it rose Rotten');
});
test('The garden on the Embalmery card; the Codex; Turkish; the save',()=>{
  yard(); ui.tab='town'; ui.bsel='embalm'; let h=renderAll('garden empty'); ok(h.includes('data-a="plant"'));
  ACTIONS.plant('0'); S.trophies={'Grave Beetle':3}; h=renderAll('garden plot'); ok(h.includes('data-a="gdnraise"')&&h.includes('data-a="fert"')&&h.includes('data-a="gsel"'));
  ACTIONS.gsel('0'); h=renderAll('graft pick'); ok(h.includes('data-a="graft"')); ACTIONS.graft('0|Grave Beetle'); eq(gardenL()[0].g,'Grave Beetle'); ACTIONS.fert('0|meal'); ok(gardenL()[0].f.meal);
  ok(gardenCxHTML().includes('Grafting'));
  for(const x of ['The grave garden','Grafting','Green Thumb','Over-Ripe','Strange Fruit','Bone Meal','Plant','Rises as it was']) ok(tr(x)!==x,'Turkish: '+x);
  const j=JSON.parse(JSON.stringify(S)); normalizeSave(j); eq(canon(j.garden),canon(S.garden));
  const b={army:[{graft:'Nope'},{graft:'Grave Beetle'}],reserve:[],garden:[{c:{name:'X'},d:3,f:{salt:9,meal:1,zz:1},g:'Nope'},5,{c:5}]}; gardenFix(b); eq(b.garden.length,1); eq(canon(b.garden[0].f),canon({meal:1,salt:GARDEN_SALT_MAX})); ok(!b.garden[0].g); ok(!('graft' in b.army[0])); eq(b.army[1].graft,'Grave Beetle');
  const c={army:[],reserve:[]}; gardenFix(c); ok(!('garden' in c)); invariants();
});
})();
