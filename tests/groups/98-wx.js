// Seasons and weather, R25 PR A (src/game-wx.js): seasons by day (and the wrap), the day's weather from the save's seed,
// each weather's rule, each season's rule, the forecast, the day bar, the Codex, Turkish and the save. The runner turns the
// weather off for every other test; these turn it on.
(function(){
const {test,ok,eq,near,fresh,foe,arena,corpse,renderAll,invariants}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const on=()=>{ WX_ON=true; S.wxs=777; };
const dayOf=(k,from)=>{ for(let d=from||1;d<from+400||d<400;d++) if(wxOf(d)===k) return d; return null; };
const at=k=>{ const d=dayOf(k,1); ok(d,'a day of '+k); S.day=d; return d; };

test('Seasons: 25 days each, wrapping after day 100; the weather is the day\'s own and its season\'s',()=>{
  fresh(); on(); eq(seasonOf(1).id,'thaw'); eq(seasonOf(25).id,'thaw'); eq(seasonOf(26).id,'sun'); eq(seasonOf(51).id,'harvest'); eq(seasonOf(100).id,'dark'); eq(seasonOf(101).id,'thaw'); eq(seasonDay(27),2);
  const seen={}; for(let d=1;d<=400;d++){ const w=wxOf(d); eq(wxOf(d),w,'the same every time'); ok(WX_TABLE[seasonOf(d).id][w],w+' in '+seasonOf(d).id); seen[w]=1; }
  for(const k of Object.keys(WEATHER)) ok(seen[k],'seen: '+k);
  const a=wxOf(10); S.wxs=778; let diff=0; for(let d=1;d<=60;d++){ S.wxs=777; const x=wxOf(d); S.wxs=778; if(wxOf(d)!==x) diff++; } ok(diff>5,'another save, another sky'); S.wxs=777; eq(wxOf(10),a);
  WX_ON=false; eq(wxNow(),'clear'); eq(seasonNow(),null); eq(wxChip(),'');
});
test('Weather rules: rain and snow shift damage types; heat burns longer; fog hides intents and doors; blood rain raises; a storm never kills',()=>{
  fresh(10); on(); at('rain'); arena([foe()]); const e=S.run.enemies[0]; const f0=(WX_ON=false,foeRes(e,'fire')); WX_ON=true; near(foeRes(e,'fire')-f0,WX_RAIN_FIRE,1e-9); near(foeRes(e,'rot')-(WX_ON=false,foeRes(e,'rot')),-WX_RAIN_ROT,1e-9); WX_ON=true;
  ok(!siteReady('fd')||VALLEY_NODES.fd.k!=='ford','the Ford is closed');
  S.mode='town'; S.run=null; at('snow'); arena([foe()]); near(wxRes('frost'),-(WX_SNOW_FROST+WX_DARK_FROST),1e-9,'snow in the Long Dark'); eq(wxFrozen(),1);
  S.mode='town'; S.run=null; at('heat'); arena([foe()]); const h=S.run.enemies[0]; addDot(h,'burn',10,2); eq(h.dots.burn.t,3); eq(wxRegen(S.run,10),9);
  S.mode='town'; S.run=null; at('fog'); arena([foe()]); S.run.turn=1; eq(intentInfo(S.run.enemies[0]).k,'fog'); S.run.turn=2; { const i2=intentInfo(S.run.enemies[0]); ok(!i2||i2.k!=='fog'); } eq(wxSight(),1); eq(wxAmbush(),WX_AMBUSH);
  S.mode='town'; S.run=null; at('bloodrain'); const c=corpse({lvl:10}); const r1=raiseChance(c); WX_ON=false; const r0=raiseChance(c); WX_ON=true; ok(r1>=r0&&r1-r0<=WX_BLOOD_RAISE); near(wxCrit(),WX_BLOOD_CRIT,1e-9);
  S.mode='town'; S.run=null; at('storm'); arena([foe({hp:5,maxHp:1000})]); S.run.turn=3; const r=Math.random; Math.random=()=>0; try{ wxStorm(S.run); } finally{ Math.random=r; } eq(S.run.enemies[0].hp,1,'never the killing blow'); eq(T_('lightning'),1);
  S.run.turn=4; wxStorm(S.run); eq(T_('lightning'),1,'every third turn');
});
test('Season rules: Thaw keeps bodies and grows the garden; High Sun\'s first room and longer watches; Harvest trophies and Ulm; the Long Dark\'s walks',()=>{
  fresh(10); on(); S.build=Object.assign({},S.build,{embalm:1}); S.day=5; const t=embDays(1); S.day=60; eq(embDays(1),t-2,'Thaw +1, Harvest -1'); near(wxTro(),WX_HARVEST_TRO,1e-9); eq(wxDeed('ulm'),WX_ULM); eq(wxDeed('vesh'),1);
  S.day=5; eq(wxGarden(1),1); eq(wxGarden(0),0); S.day=30; eq(mapStep(),MAP_STEP+1); eq(wxLong(3),0); S.day=80; eq(wxLong(3),1); eq(wxLong(2),0); eq(mapStep(),MAP_STEP);
  S.day=30; S.mode='town'; S.watches=WATCHES; delete S.sunD; startRun(0); ok(S.run.sun,'the day\'s first run'); eq(wxSun({id:'m'}),WX_SUN_K); eq(wxSun(S.player),1); S.run.room=1; eq(wxSun({id:'m'}),1);
  S.mode='town'; S.run=null; startRun(0); ok(!S.run.sun,'only the first');
});
test('The day bar, the forecast, the dawn line, the Codex, titles, Turkish, the save',()=>{
  fresh(); on(); S.day=26; let h=renderAll('day bar'); ok(h.includes('wx-chip')&&h.includes('High Sun')); ok(!wxSeen()); S.build=Object.assign({},S.build,{bell:1}); ok(wxSeen()); ok(wxDawnLine().includes('Tomorrow: '+wxName(wxOf(27))));
  ok(wxDawnLine().includes('High Sun begins')); ok(wxCxHTML().includes('Long Dark')&&wxCxHTML().includes('Blood rain'));
  S.day=25; const n0=T_('seasons'); closeDay0(); eq(T_('seasons'),n0+1); eq(S.day,26);
  for(const x of ['Seasons','Weather','Thaw','Long Dark','Blood rain','Four Seasons','Stormcaller',WEATHER.fog.d,SEASONS[2].d,'Hidden','The sky: Snow','Tomorrow: Rain','High Sun begins','Lightning strikes Bob for 12.','Today: Thaw, day 3 of 25']) ok(tr(x)!==x,'Turkish: '+x);
  const j=JSON.parse(JSON.stringify(S)); const g=normalizeSave(j); eq(g.wxs,777); const b={wxs:'x',sunD:'y'}; wxFix(b); ok(!('wxs' in b)&&!('sunD' in b)); invariants();
  WX_ON=true; newGame(); ok(typeof S.wxs==='number','a new game draws its sky'); WX_ON=false; newGame(); ok(!('wxs' in S),'off: no dice');
});
})();
