// ===== R25 PR A: seasons and weather =====
// The 100-day year has four seasons of 25 days (Thaw, High Sun, Harvest, Long Dark; a longer game wraps), and every day has
// weather from its season's table, drawn from the day itself (dayHash with the save's own seed S.wxs: no dice, nothing to
// save but the seed). Tomorrow's weather shows with the Bell Tower or a god. Each weather is a small rule of the day:
// Rain (fire 15% weaker, rot 10% stronger, the Ford closed), Fog (foes' intents hidden on their first turn, door sight one
// less, an Ambusher's +30% first strike becomes +45%), Heat (burns a turn longer, mana regen 10% lower), Storm (every third turn lightning
// strikes a random minion or foe for 10% of its max HP, never a killing blow), Snow (frost 15% stronger, freezes a turn
// longer, long walks a step more), Blood rain (crits +10% both sides, +5 to raise). The seasons: Thaw (bodies keep a day
// longer, the garden grows a day ahead), High Sun (your dead deal 5% less in the day's first room; a watch walks 4 steps),
// Harvest (trophies drop 15% more often, bodies spoil a day sooner, Ulm's deeds +50%), Long Dark (frost 10% stronger,
// long walks a step more).
let WX_ON=true;   // the bots' off-switch ("off":["weather"])
const SEASON_LEN=25, YEAR_LEN=100;
const SEASONS=[{id:'thaw',name:'Thaw',d:'Bodies keep a day longer and the grave garden grows a day ahead.'},{id:'sun',name:'High Sun',d:'Your dead deal 5% less in the day\'s first room; a watch walks 4 steps.'},
  {id:'harvest',name:'Harvest',d:'Trophies drop 15% more often, kept bodies spoil a day sooner, and Ulm\'s deeds count half again.'},{id:'dark',name:'Long Dark',d:'Frost is 10% stronger and long walks take a step more.'}];
const WEATHER={
  clear:{name:'Clear',d:'No rule today.'},
  rain:{name:'Rain',d:'Fire 15% weaker, rot 10% stronger; the Ford is closed.'},
  fog:{name:'Fog',d:'Foes\' intents are hidden on their first turn, doors show less, and an Ambusher\'s first strike gains half again.'},
  heat:{name:'Heat',d:'Burns last a turn longer; mana comes back 10% slower.'},
  storm:{name:'Storm',d:'Every third turn lightning strikes a random minion or foe for 10% of its max HP.'},
  snow:{name:'Snow',d:'Frost 15% stronger, freezes last a turn longer, and long walks take a step more.'},
  bloodrain:{name:'Blood rain',d:'Crits 10% more likely on both sides; +5 to raise.'}
};
const WX_TABLE={thaw:{clear:5,rain:3,fog:2,bloodrain:.4},sun:{clear:5,heat:3,storm:2,bloodrain:.4},harvest:{clear:5,rain:2,fog:2,storm:1,bloodrain:.4},dark:{clear:4,fog:2,snow:4,bloodrain:.4}};
const WX_RAIN_FIRE=.15, WX_RAIN_ROT=.1, WX_SNOW_FROST=.15, WX_DARK_FROST=.1, WX_AMBUSH=1.5, WX_HEAT_REGEN=.1, WX_STORM=.1, WX_STORM_EVERY=3, WX_BLOOD_CRIT=.1, WX_BLOOD_RAISE=5,
  WX_SUN_K=.95, WX_HARVEST_TRO=1.15, WX_ULM=1.5;
const seasonIx=d=>Math.floor((((d==null?(S?S.day:1):d)-1)%YEAR_LEN+YEAR_LEN)%YEAR_LEN/SEASON_LEN);
const seasonOf=d=>SEASONS[seasonIx(d)];
const seasonNow=()=>WX_ON&&S?seasonOf(S.day).id:null;
const seasonDay=d=>(((d==null?S.day:d)-1)%YEAR_LEN+YEAR_LEN)%YEAR_LEN%SEASON_LEN+1;   // 1-25 within the season
function wxOf(d){   // the weather of day d, the same every time for this save
  if(!WX_ON||!S) return 'clear'; const T=WX_TABLE[seasonOf(d).id], ks=Object.keys(T), tot=ks.reduce((a,k)=>a+T[k],0);
  let x=(dayHash(d,S.ngp|0,S.wxs|0,0x5ea5)%100000)/100000*tot; for(const k of ks){ x-=T[k]; if(x<0) return k; } return 'clear';
}
const wxNow=()=>WX_ON&&S?wxOf(S.day):'clear';
const wxIs=k=>wxNow()===k;
const wxSeen=()=>WX_ON&&!!S&&(bl('bell')>0||!!faithOf());   // tomorrow's weather: the Bell Tower or a god
// ----- the rules, read by the hooks
function wxRes(ty){   // foeRes and allyRes: what the day does to a damage type (positive = weaker)
  if(!WX_ON||!S||!S.run) return 0; const w=wxNow(), s=seasonNow(); let v=0;
  if(w==='rain'){ if(ty==='fire') v+=WX_RAIN_FIRE; if(ty==='rot') v-=WX_RAIN_ROT; }
  if(ty==='frost'){ if(w==='snow') v-=WX_SNOW_FROST; if(s==='dark') v-=WX_DARK_FROST; }
  return v;
}
const wxBurn=()=>wxIs('heat')?1:0;   // addDot: burns a turn longer
const wxFrozen=()=>wxIs('snow')?1:0;   // a freeze a turn longer
const wxFogHide=e=>wxIs('fog')&&!!S.run&&(S.run.turn|0)<=1&&!!e&&!e.boss;   // intentInfo
const wxSight=()=>wxIs('fog')?1:0;   // doorSight
const wxAmbush=()=>wxIs('fog')?WX_AMBUSH:1;   // the Ambusher's first strike
const wxCrit=()=>wxIs('bloodrain')?WX_BLOOD_CRIT:0;   // mistCrit
const wxRaise=()=>wxIs('bloodrain')?WX_BLOOD_RAISE:0;   // raiseChance
const wxTro=()=>seasonNow()==='harvest'?WX_HARVEST_TRO:1;   // trophy drops
const wxEmb=()=>seasonNow()==='thaw'?1:seasonNow()==='harvest'?-1:0;   // embDays
const wxGarden=d=>seasonNow()==='thaw'&&d>=1?1:0;   // gGrowth: a day ahead
const wxDeed=g=>seasonNow()==='harvest'&&g==='ulm'?WX_ULM:1;   // deed
const wxStep=()=>seasonNow()==='sun'?1:0;   // a watch walks one step more
const wxLong=d=>(wxIs('snow')||seasonNow()==='dark')&&d>=3?1:0;   // tripSteps: long walks a step more
const wxFord=()=>wxIs('rain');   // the Ford site is closed
const wxSun=m=>S&&S.run&&S.run.sun&&S.run.room===0&&m&&m.id!=='p'?WX_SUN_K:1;   // your dead in the day's first room
function wxRunStart(r){   // startRun: High Sun marks the day's first run
  if(!r||seasonNow()!=='sun'||S.sunD===S.day) return; S.sunD=S.day; r.sun=1;
}
function wxRegen(r,g){   // the mana a turn: Heat takes a tenth, the fractions carried
  if(!wxIs('heat')||!r) return g; r.hx=(r.hx||0)+g*WX_HEAT_REGEN; const x=Math.floor(r.hx); r.hx-=x; return Math.max(0,g-x);
}
function wxStorm(r){   // end of a turn: every third, lightning
  if(!wxIs('storm')||!r||!(r.turn>0)||r.turn%WX_STORM_EVERY) return; const L=liveFoes().concat(S.army.filter(m=>m.hp>0)); if(!L.length) return;
  const u=L[Math.floor(Math.random()*L.length)], d=Math.max(1,Math.round(u.maxHp*WX_STORM)); u.hp=Math.max(1,u.hp-d); tally('lightning');
  log('Lightning strikes '+(u.nick||theName(u.name))+' for '+d+'.',S.army.includes(u)?'bad':'ok');
}
// ----- what the player reads
const wxName=k=>(WEATHER[k]||WEATHER.clear).name;
function wxLine(){ if(!WX_ON) return ''; const s=seasonOf(S.day), w=wxNow(); return s.name+', day '+seasonDay()+' of '+SEASON_LEN+'. '+wxName(w)+(w==='clear'?'.':': '+WEATHER[w].d); }
function wxDawnLine(){ if(!WX_ON) return ''; const w=wxNow(); let m=' '+(seasonDay()===1?seasonOf(S.day).name+' begins. ':'')+'The sky: '+wxName(w)+'.'; if(wxSeen()) m+=' Tomorrow: '+wxName(wxOf(S.day+1))+'.'; return m; }
function wxDawn(){   // closeDay0: titles and the year
  if(!WX_ON) return; if(seasonDay()===1) tally('seasons'); if(S.day>YEAR_LEN&&seasonDay()===1&&seasonIx()===0) tally('years');
}
function wxWin(r){   // a run won: weather deeds
  if(!WX_ON||!r) return; const w=wxNow(); if(w==='storm') tally('stormWins'); if(w==='snow') tally('snowWins');
}
function wxRaised(){ if(WX_ON&&wxIs('bloodrain')) tally('bloodRaised'); }
function wxFix(g){ if(typeof g.wxs!=='number'||!isFinite(g.wxs)) delete g.wxs; else g.wxs=Math.floor(Math.abs(g.wxs))%2147483647; if(typeof g.sunD!=='number') delete g.sunD; }   // normalizeSave
// ----- titles, tip
[['wx_year','Four Seasons','See a whole year through: every season once.',()=>T_('seasons')>=4,{xpp:3},3],
 ['wx_storm','Stormcaller','Win 20 fights in a storm.',()=>T_('stormWins')>=20,{dmgp:3},3],
 ['wx_snow','Snowbound','Clear 10 gates in the snow.',()=>T_('snowWins')>=10,{hpp:3},3],
 ['wx_blood','Blood Rain','Raise 10 bodies under a blood rain.',()=>T_('bloodRaised')>=10,{mpow:3},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
TIPS.push({id:'weather',t:'Seasons and weather',m:'The year has four seasons of 25 days, and every day has weather beside the day count. Rain weakens fire, snow strengthens frost, fog hides what foes will do. The Bell Tower or a god shows you tomorrow\'s sky.',when:()=>S.mode==='town'&&WX_ON&&S.day>=3&&wxNow()!=='clear'});
TIP_META.weather=['sys','town'];
