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
  if(!WX_ON||!S) return 'clear'; if(S.wxCall&&S.wxCall.d===d&&WEATHER[S.wxCall.k]) return S.wxCall.k;   /* a god's call (PR B) */
  const T=WX_TABLE[seasonOf(d).id], ks=Object.keys(T), tot=ks.reduce((a,k)=>a+T[k],0);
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
const wxDeed=g=>Math.max(seasonNow()==='harvest'&&g==='ulm'?WX_ULM:1,wxGod(g));   // deed: Ulm's Harvest, or the god's own season (PR B)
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
  const u=L[Math.floor(Math.random()*L.length)], d=Math.max(1,Math.round(u.maxHp*WX_STORM)); tally('lightning');
  if(u.cons&&S.army.includes(u)&&wxK('workshop','heal')){ u.hp=Math.min(u.maxHp,u.hp+d); tally('wxConsHeal'); log('Lightning strikes '+u.nick+', and the iron drinks it: +'+d+' HP.','ok'); return; }   /* R42 */
  u.hp=Math.max(1,u.hp-d); log('Lightning strikes '+(u.nick||theName(u.name))+' for '+d+'.',S.army.includes(u)?'bad':'ok');
}
// ----- what the player reads
const wxName=k=>(WEATHER[k]||WEATHER.clear).name;
function wxLine(){ if(!WX_ON) return ''; const s=seasonOf(S.day), w=wxNow(); return s.name+', day '+seasonDay()+' of '+SEASON_LEN+'. '+wxName(w)+(w==='clear'?'.':': '+WEATHER[w].d); }
function wxDawnLine(){ if(!WX_ON) return ''; const w=wxNow(); let m=' '+(seasonDay()===1?seasonOf(S.day).name+' begins. ':'')+(seasonDay()===FEST_DAY?'Today is '+FESTS[seasonNow()].name+'. ':'')+'The sky: '+wxName(w)+'.'; if(wxSeen()) m+=' Tomorrow: '+wxName(wxOf(S.day+1))+'.'; return m; }
function wxDawn(){   // closeDay0: titles and the year, the season's passage, the Reaping
  if(!WX_ON) return; wxSeasonStory(); wxReap(); if(seasonDay()===1) tally('seasons'); if(S.day>YEAR_LEN&&seasonDay()===1&&seasonIx()===0) tally('years');
}
function wxWin(r){   // a run won: weather deeds
  if(!WX_ON||!r) return; const w=wxNow(); if(w==='storm') tally('stormWins'); if(w==='snow') tally('snowWins');
}
function wxRaised(){ if(WX_ON&&wxIs('bloodrain')) tally('bloodRaised'); }
function wxFix(g){ wxCallFix(g); if(typeof g.wxs!=='number'||!isFinite(g.wxs)) delete g.wxs; else g.wxs=Math.floor(Math.abs(g.wxs))%2147483647; if(typeof g.sunD!=='number') delete g.sunD; if(!Number.isInteger(g.wxb)||g.wxb<0) delete g.wxb; }   // normalizeSave (wxb: R42's Harvest brew week)
// ----- titles, tip
[['wx_year','Four Seasons','See a whole year through: every season once.',()=>T_('seasons')>=4,{xpp:3},3],
 ['wx_storm','Stormcaller','Win 20 fights in a storm.',()=>T_('stormWins')>=20,{dmgp:3},3],
 ['wx_snow','Snowbound','Clear 10 gates in the snow.',()=>T_('snowWins')>=10,{hpp:3},3],
 ['wx_blood','Blood Rain','Raise 10 bodies under a blood rain.',()=>T_('bloodRaised')>=10,{mpow:3},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
TIPS.push({id:'weather',t:'Seasons and weather',m:'The year has four seasons of 25 days, and every day has weather beside the day count. Rain weakens fire, snow strengthens frost, fog hides what foes will do. The Bell Tower or a god shows you tomorrow\'s sky.',when:()=>S.mode==='town'&&WX_ON&&S.day>=3&&wxNow()!=='clear'});
TIP_META.weather=['sys','town'];
// ===== R25 PR B: festivals, seasonal foes, the gods' seasons, weather calls, siege weather =====
// Festivals of the living fall on day 13 of each season: Planting Day (Thaw: favors done today count double with the
// villages), Midsummer Pyres (High Sun: a siege in the festival's week, days 13-19, comes a tier lower and pays half), The
// Reaping (Harvest: at dawn a village at +30 or better sends a farmhand's body to your Embalmery, or straight to you), the
// Night of Names (Long Dark: honoring a name at the Memorial today keeps your army Remembered for a week). Seasonal foes:
// in their season a gate room's foes may come as a variant (one in five): Mud-born in E and D (Thaw, resist physical),
// Sun-scorched in C and A (High Sun, resist fire), Frost-wights in B and S (Long Dark, resist frost); in Harvest any
// gate room may hold a Scarecrow-thing (a rare elite, one room in eight). Each god likes a season (+25% deeds; Ulm's
// Harvest stays at +50%): Morrow the Thaw, the Choir the High Sun, Ulm the Harvest, Vesh the Long Dark. At rank 5 Vesh
// can call snow and Morrow clear skies for tomorrow, once a week (S.wxCall = {d, k, w}). Snow freezes the Oil cauldron.
const FEST_DAY=13, FEST_WEEK=7, FEST_REAP=30, FEST_NAMES=7, WX_VAR=.2, WX_SCARE=.125, WX_VAR_RES=.25, WX_GOD=1.25, WX_CALL_RANK=5;
const FESTS={thaw:{name:'Planting Day',d:'Favors done today count double with the villages.'},sun:{name:'Midsummer Pyres',d:'A siege this week comes a tier lower and pays half.'},
  harvest:{name:'The Reaping',d:'A village at +30 or better sends you a farmhand\'s body at dawn.'},dark:{name:'Night of Names',d:'Honoring a name at the Memorial today keeps your army Remembered for a week.'}};
const WX_VARS={thaw:{gates:[0,1],pre:'Mud-born',res:'phys'},sun:{gates:[2,4],pre:'Sun-scorched',res:'fire'},dark:{gates:[3,5],pre:'Frost-wight',res:'frost'}};
const GOD_SEASON={hon:'thaw',choir:'sun',ulm:'harvest',vesh:'dark'};
const WX_CALLS={vesh:'snow',hon:'clear'};
const festToday=s=>WX_ON&&!!S&&seasonDay()===FEST_DAY&&(!s||seasonNow()===s);
const pyresWeek=()=>WX_ON&&!!S&&seasonNow()==='sun'&&seasonDay()>=FEST_DAY&&seasonDay()<FEST_DAY+FEST_WEEK;
const wxFav=()=>festToday('thaw')?2:1;   // favDone
const wxPyresTier=()=>pyresWeek()?-1:0;   // siegeTier
const wxPyresPay=()=>pyresWeek()?.5:1;   // siegeGoldPay
const wxHonor=d=>WX_ON&&d!=null&&seasonDay(d)===FEST_DAY&&seasonOf(d).id==='dark'?FEST_NAMES:0;   // remembered: a week from the Night of Names
const wxOil=()=>!wxIs('snow');   // the Oil cauldron
function wxGod(id){ const s=GOD_SEASON[id]; return WX_ON&&S&&s&&seasonNow()===s?WX_GOD:1; }   // deed (Ulm's Harvest: the larger of the two)
function wxVariants(list,di,room){   // buildRoom: the season's foes (the dice only in their season and gates)
  const r=S.run; if(!WX_ON||!r||r.trial||r.rift||r.sv||r.rg||r.rk||r.wk||r.tw||r.siege) return; const s=seasonNow(), V=WX_VARS[s];
  if(V&&V.gates.includes(di)) for(const e of list){ if(e.boss||e.wxv||Math.random()>=WX_VAR) continue; e.wxv=s; e.name=V.pre+' '+e.name; e.res=Object.assign({},e.res||{}); e.res[V.res]=(e.res[V.res]||0)+WX_VAR_RES; tally('wxVariants'); }
  if(s==='harvest'&&!list.some(e=>e.boss)&&Math.random()<WX_SCARE){ const t=list.find(e=>!e.boss&&!e.elite); if(t){ t.name='Scarecrow-thing'; t.elite=true; t.wxv='scare'; t.maxHp=t.hp=Math.round(t.maxHp*1.6); t.atk=Math.max(1,Math.round(t.atk*1.3)); t.res=Object.assign({},t.res||{},{fire:-.25}); tally('scarecrows'); } }
}
function wxReap(){   // closeDay0 on the Reaping: a farmhand's body from a friendly village
  if(!festToday('harvest')||!S.vil||typeof vilSt!=='function') return false; const v=VIL_IDS.find(x=>!vilGone(x)&&vilSt(x)>=FEST_REAP); if(!v) return false;
  const c={name:'Farmhand',base:'Militia Spearman',role:'vanguard',rankI:Math.min(GATE_N-1,Math.max(0,topGate())),lvl:Math.max(1,S.player.lvl-2),hf:1.1,af:1,boss:false,elite:false};
  if(bl('embalm')&&embKeep(c,true)){ tally('reaped'); notify('The Reaping: '+VILLAGES[v].name+' sends you one of its own, laid out in a cart. The body waits in your Embalmery.','ok'); return true; }
  return false;
}
function wxNames(){ if(festToday('dark')) tally('nightNames'); }   // the Memorial's honor on the Night of Names
// ----- the gods' weather calls
const wxCallGod=()=>{ const id=faithOf(); return WX_ON&&S&&WX_CALLS[id]&&faithRank(id)>=WX_CALL_RANK?id:null; };
const wxCallWhy=()=>!wxCallGod()?'Vesh or Morrow at rank '+WX_CALL_RANK+'.':S.wxCall&&S.wxCall.w===vilWeek()?'Once a week.':S.mode!=='town'?'Only in town.':'';
function wxCall(){ if(wxCallWhy()) return false; const id=wxCallGod(), k=WX_CALLS[id]; S.wxCall={d:S.day+1,k,w:vilWeek()}; tally('wxCalls'); notify(FAITH[id].short+' answers: tomorrow will be '+WEATHER[k].name.toLowerCase()+'.','ok'); return true; }
function wxCallFix(g){ const c=g.wxCall; if(c&&typeof c==='object'&&WEATHER[c.k]&&Number.isInteger(c.d)) g.wxCall={d:c.d,k:c.k,w:Math.floor(+c.w||0)}; else delete g.wxCall; }
// ----- the seasons' passages
STORY.push(
  {act:5,id:'season_thaw',t:'The thaw',when:()=>false,m:'The ice let go of the river in the night with a sound like a door. By morning the graves were soft again, and the dead you had not raised yet lay a little closer to the surface, as if they had heard you were looking for them.'},
  {act:5,id:'season_sun',t:'High sun',when:()=>false,m:'The days stretched until the Ledger\'s ink would not dry in the heat. The living worked their fields at dawn and dusk and slept through noon, and your dead stood in the shade of the walls and did not complain.'},
  {act:5,id:'season_harvest',t:'The harvest',when:()=>false,m:'Every farm in the valley is cutting and stacking now, and every field has a scarecrow. Some of the scarecrows were not there last week. The villages leave a sheaf at the crossroads for whatever walks at night, and this year they leave one for you.'},
  {act:5,id:'season_dark',t:'The first snow',when:()=>false,m:'The first snow fell on the necropolis without a sound. It settled on your dead and did not melt, and for a whole morning the valley was so quiet you could hear the Ledger\'s pages turning on their own.'}
);
['season_thaw','season_sun','season_harvest','season_dark'].forEach(id=>{ STORY_BY[id]=STORY.find(s=>s.id===id); });
function wxSeasonStory(){ if(WX_ON&&seasonDay()===1) unlockStory('season_'+seasonNow()); }   // closeDay0
[['wx_names','Night of Names','Honor a name at the Memorial on the Night of Names.',()=>T_('nightNames')>=1,{hpp:3},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
// ===== R42: every season, everywhere. One small rule per system a season, one a weather, a few on the festivals; every hook
// reads wxRule(sys) (or wxK), so "off":["weather"] turns all of it off with the rest of R25. The rows are the Codex and the
// dawn page's "Today" line too.
const WX_SYS=[
  {s:'thaw',sys:'nem',k:{walk2:1},t:'Nemeses wake hungry: in the season\'s first week each walks two roads, not one.'},
  {s:'thaw',sys:'crypt',k:{gap:-1,trap:.8},t:'Soft ground: tomb robbers come a day sooner, and crypt traps cost 20% less.'},
  {s:'thaw',sys:'research',k:{study:1},t:'Spring cleaning at the Library: study pays +1 research point.'},
  {s:'sun',sys:'pit',k:{tour:1.5},t:'Crowds at the Pit: a tournament pays 50% more tokens and gold.'},
  {s:'sun',sys:'exp',k:{app:.05,haul:-.03},t:'Long days: an expedition\'s approach is 5% likelier, its haul 3% less (it spoils in the sun).'},
  {s:'sun',sys:'spirit',k:{ch:-.1},t:'The veil is thick: a failed raise leaves a spirit 10 points less often.'},
  {s:'harvest',sys:'workshop',k:{tro:-1},t:'Parts are plenty: sewing a construct part takes one trophy fewer.'},
  {s:'harvest',sys:'brew',k:{dose:1},t:'A rich harvest: the first brew of each week yields one more dose.'},
  {s:'harvest',sys:'rift',k:{rb:.01},t:'The folds are ripe: Riftborn pieces drop 6% a room, not 5%.'},
  {s:'dark',sys:'spirit',k:{ch:.1,lantern:1},t:'The veil is thin: spirits come 10 points more often, and the lantern holds one more.'},
  {s:'dark',sys:'research',k:{study:1},t:'Long nights by candle: study pays +1 research point.'},
  {s:'dark',sys:'phyl',k:{gain:1.25,clean:1},t:'The dark is close: corruption gains are 25% larger, and a day without raising takes 1 more off.'},
  {s:'dark',sys:'pit',k:{nowx:1},t:'The Pit moves under the town: no weather in its bouts.'},
  {w:'fog',sys:'crypt',k:{trapK:1.25,blind:1},t:'Fog on the crypt: traps deal 25% more, but your posts lose their first turn outside the vaults.'},
  {w:'fog',sys:'nem',k:{hide:1},t:'Fog on the roads: a walking nemesis shows only as a "?" on the map.'},
  {w:'fog',sys:'exp',k:{app:.05,haul:-.05},t:'Fog: expeditions sneak in (approach +5%) and carry less out (haul -5%).'},
  {w:'storm',sys:'pit',k:{storm:1},t:'Storm over the Pit: every third turn lightning strikes a fighter for 10% (never a killing blow).'},
  {w:'storm',sys:'workshop',k:{heal:1},t:'Iron draws the charge: lightning heals a construct 10% instead of hurting it.'},
  {w:'snow',sys:'crypt',k:{seen:1},t:'Tracks in the snow: tonight\'s crypt raid shows on the week strip.'},
  {w:'snow',sys:'exp',k:{night:1},t:'Snow: an expedition sent today stays out a night longer, at the same pay a night.'},
  {w:'snow',sys:'nem',k:{stay:1},t:'Snow: nemeses wait out the cold and do not walk.'},
  {w:'rain',sys:'crypt',k:{flood:1},t:'Rain floods the vaults: intruders lose their first turn there.'},
  {w:'rain',sys:'scars',k:{k:1.25},t:'Old wounds ache: every scar\'s bane and boon is 25% stronger today.'},
  {w:'heat',sys:'garden',k:{age:1},t:'Heat: every plot in the grave garden ages a day (it ripens, and rots, a day sooner).'},
  {w:'heat',sys:'pit',k:{turns:20},t:'Heat in the Pit: bouts last at most 20 turns, and are then decided on HP.'},
  {w:'bloodrain',sys:'phyl',k:{gain:2,cleanK:2},t:'Blood rain: every corruption gain is doubled, and so is the day without raising.'},
  {w:'bloodrain',sys:'nem',k:{lvl:1,rise:15},t:'Blood rain: a nemesis met today is a level higher, and its body rises at +15.'},
  {w:'bloodrain',sys:'lines',k:{step:1},t:'Blood rain: a minion raised today inherits one more step of its line.'},
  {f:'thaw',sys:'scars',k:{heal:.5},t:'Planting Day: the Temple heals scars at half price.'},
  {f:'thaw',sys:'appr',k:{tend:5},t:'Planting Day: an apprentice who tends the garden today gains 5 loyalty.'}
];
const WX_SYS_NAME={nem:'Nemeses',crypt:'The crypt',research:'Research',pit:'The Pit',exp:'Expeditions',spirit:'Spirits',workshop:'The Workshop',brew:'Brewing',rift:'The Rift',phyl:'Corruption',scars:'Scars',garden:'The grave garden',lines:'Bloodlines',appr:'Apprentices'};
const wxRowOn=(r,s,w)=>r.s?r.s===s:r.w?r.w===w:festToday(r.f);
function wxRule(sys){ if(!WX_ON||!S) return null; const s=seasonNow(), w=wxNow(); let o=null; for(const r of WX_SYS) if(r.sys===sys&&wxRowOn(r,s,w)) o=Object.assign(o||{},r.k); return o; }
const wxK=(sys,k,d)=>{ const R=wxRule(sys); return R&&R[k]!=null?R[k]:d; };
const WX_SYS_OPEN={nem:()=>(S.nem||[]).length>0,crypt:()=>cryptOpen(),research:()=>typeof RESEARCH_ON!=='undefined'&&RESEARCH_ON&&bl('library')>=1,pit:()=>pitOpen(),
  exp:()=>typeof raidPool==='function'&&raidPool().some(isCommander),spirit:()=>typeof SPIRIT_ON!=='undefined'&&SPIRIT_ON&&T_('spirits')>0,workshop:()=>consOpen(),brew:()=>bl('apoth')>=1,
  rift:()=>riftOpen(),phyl:()=>typeof PHYL_ON!=='undefined'&&PHYL_ON&&corr()>0,scars:()=>scarsL().length>0,garden:()=>gardenOpen(),lines:()=>typeof LINES_ON!=='undefined'&&LINES_ON&&Object.keys(S.lines||{}).length>0,appr:()=>apprOpen()};
function wxToday(){   // the dawn page: today's rules for the systems you have opened
  if(!WX_ON||!S) return []; const s=seasonNow(), w=wxNow(); return WX_SYS.filter(r=>wxRowOn(r,s,w)&&(!WX_SYS_OPEN[r.sys]||(()=>{ try{ return !!WX_SYS_OPEN[r.sys](); }catch(e){ return false; } })())).map(r=>r.t);
}
function wxSysCxHTML(){
  const nm=r=>r.s?SEASONS.find(x=>x.id===r.s).name:r.w?wxName(r.w):FESTS[r.f].name;
  return '<p class="group-h">The seasons and the weather in every house</p>'+cxList(WX_SYS.map(r=>cxRow(nm(r)+': '+WX_SYS_NAME[r.sys],r.t)));
}
