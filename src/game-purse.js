// ===== R33: one purse, currencies that travel and loot that finishes =====
// Eight currencies lived in one or two modules each. Every one now has more sources and sinks outside its home system, and
// every sink is an existing action that takes the currency as part of its price (the button shows both prices). The black
// market gains a weekly converter (PURSE_CV, each line once a week, every line loses value at PURSE_VAL and the trade graph has
// no cycle), four research nodes cost RP and a second currency, abyssal wardens drop abyssal trophies that forge a Throne-set
// piece with one abyssal line, delver seals forge Delver pieces (it.dv), and a tournament win adds a heartforged line (held in
// S.pit.hfl until a piece has room). The Purse page (PURSE) lists every currency with where it comes from and where it goes.
// Save: S.purse = {d,st,lw,ln,rest} (today's shard temper and rests, the lens's week and count); S.bm.used['cv:'+k]; S.pit.hfl;
// S.pit.du = [day, uids] (the Pit's fighters, for Pit Drills); it.ab, it.dv on items; trophies 'a:'+signature.
let PURSE_ON=true;   // the bots' off-switch ("off":["purse"])
const PURSE_VAL={gold:1,dust:10,shards:300,tok:150,ess:100,spirits:150,rp:100,parts:500,ore:120,salt:80,troC:180,heart:1200,seal:300,abyss:2500};   // gold per unit, for the converter's value check and the Purse page
const PS_SHARD_G=1500, PS_ORE_K=.4, PS_ORE_MAX=2, PS_LENS_RP=2, PS_LENS_WK=20, PS_DRILL=8, PS_TRAP_G=200, PS_DOOR=5, PS_FERT=3, PS_REST=3, PS_RUB=.25,
  PS_CHARM_K=3, PS_CLOTH=2, PS_PLATE=1, PS_SALT_DUST=50, PS_SALT_LV=3, PS_CUT=2, PS_SPELL=2, PS_FELL=.5, PS_HF_K=.7, PS_HF_FREE=3,
  PS_AB_N=6, PS_AB_G=3000, PS_DV_N=4, PS_DV_G=1500, PS_SEAL_G=600, PS_DV_ROAD=10, PS_DV_TRAP=.5, PS_DV_RP=5;
const pOn=()=>PURSE_ON&&!!S;
const psSt=()=>{ if(!S.purse) S.purse={}; return S.purse; };
// ----- the currencies' own counters (read only)
const psShards=()=>(typeof RIFT_ON==='undefined'||RIFT_ON)?riftShards():0;
const psTok=()=>(S.pit&&S.pit.tok)|0;
const psEss=()=>S.essence|0;
const psSpiritN=()=>Object.values(S.spirits||{}).reduce((a,b)=>a+(b|0),0);
const psOre=()=>(S.map&&S.map.ore)|0;
const psSalt=()=>(S.vil&&S.vil.salt)|0;
const psPartN=()=>Object.values(S.parts||{}).reduce((a,b)=>a+(b|0),0);
const psAbyss=()=>Object.keys(S.trophies||{}).filter(k=>k.startsWith('a:')).reduce((a,k)=>a+(S.trophies[k]|0),0);
const psSeals=()=>Object.keys(S.trophies||{}).filter(k=>k.startsWith('d:')).reduce((a,k)=>a+(S.trophies[k]|0),0);
// ----- paying in each currency (guarded: a closed home system pays nothing)
function psAddTok(n){ if(!pOn()||!(n>0)||typeof PIT_ON==='undefined'||!PIT_ON) return 0; const P=pitSt(); P.tok=(P.tok|0)+n; tally('psTok',n); return n; }
function psAddShards(n,why){ if(!pOn()||!(n>0)||(typeof RIFT_ON!=='undefined'&&!RIFT_ON)) return 0; tally('psShards',n); return gainShards(n,why||'the purse'); }
function psAddOre(n){ if(!pOn()||!(n>0)||!MAP_ON) return 0; const M=mapSt(), was=M.ore|0; M.ore=Math.min(ORE_HOLD,was+n); tally('psOre',M.ore-was); return M.ore-was; }
function psAddEss(n){ if(!pOn()||!(n>0)||!SPIRIT_ON) return 0; S.essence=(S.essence||0)+n; tally('essence',n); tally('psEss',n); return n; }
function psAddSalt(n){ if(!pOn()||!(n>0)||typeof VIL_ON==='undefined'||!VIL_ON) return 0; const s=vilAll(), was=s.salt|0; s.salt=Math.min(VIL_SALT_MAX,was+n); return s.salt-was; }
const psRP=n=>pOn()?rsGain(n,'purse'):0;
// ----- new sources
const PS_BAND_TOK={robbers:1,hunters:2,thieves:2,templars:3,delvers:3};
function psRepelled(L,band,res){   // crRepelled: the purse's share of a repelled raid
  if(!pOn()) return; const got=[]; const t=psAddTok(PS_BAND_TOK[band]|0); if(t) got.push(t+' Pit token'+(t>1?'s':''));
  if(band==='delvers'){ const s=psAddShards(2,'delvers repelled'); if(s) got.push(s+' Rift Shards'); const r=psRP(5+(psDvN()>=3?PS_DV_RP:0)); if(r) got.push(r+' research points');
    if(psDvN()>=3){ const k='d:'+(['Paladin','Ranger','Priest','Rogue'][dayHash(L.day,0xd5)%4]); S.trophies[k]=(S.trophies[k]||0)+1; got.push('a '+TROPHY[k].name); } }
  if(res.fallen.some(u=>u.lock)){ const o=psAddOre(1); if(o) got.push('a lump of ore'); }
  if(got.length) L.ps=got.join(', ');
}
function psNemesis(n){ if(!pOn()) return; psRP(3); if(n.g>=5) psAddShards(3,'it walked through the folds'); }   // nemSlain
function psVillageChamp(){ return psAddTok(2); }   // pitFight: a village champion beaten fairly the first time
function psTour(){ if(!pOn()) return ''; psRP(5); if(typeof PIT_ON!=='undefined'&&PIT_ON){ const P=pitSt(); P.hfl=1; } return ' +5 research points, and a heartforged line waits for a piece of yours.'; }   // tourAfter
function psOrchard(x){ if(!pOn()) return 0; const t=x.t; return t&&tDi(t)===4&&x.won?psAddOre(x.won|0):0; }   // expHome: the Iron Orchard's rusted trees
function psFellSouls(r){ return pOn()&&SPIRIT_ON&&faithOf()==='choir'&&faithRank('choir')>=5?Math.floor((r.souls|0)*PS_FELL):0; }   // spiritBank: the Choir keeps half a fallen run's Souls
function psSpellsKept(r,fell){ if(!pOn()||!SPIRIT_ON||fell||r.spX) return 0; const n=Math.floor(spellsL().length/PS_SPELL); return n>0?psAddEss(n):0; }   // spiritBank: no spell spent this run
// ----- the embalmery's salt (level 3)
function psSaltWhy(){ if(!pOn()) return 'off'; if(typeof VIL_ON==='undefined'||!VIL_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(bl('embalm')<PS_SALT_LV) return 'Needs the Embalmery at level '+PS_SALT_LV+'.';
  if(psSalt()>=VIL_SALT_MAX) return 'You hold all the salt you can carry.'; if((S.dust||0)<PS_SALT_DUST) return 'Needs '+PS_SALT_DUST+' bone dust.'; return ''; }
function psSaltMake(){ if(psSaltWhy()) return false; S.dust-=PS_SALT_DUST; psAddSalt(1); tally('psSaltMade'); return true; }
// ----- sinks: the Forge's temper
const psShardTemper=it=>Math.max(1,Math.ceil(temperCost(it)/PS_SHARD_G));
function psTemperWhy(it,pay){ if(!pOn()) return 'off'; if(pay==='s'){ if(typeof RIFT_ON!=='undefined'&&!RIFT_ON) return 'off'; if((S.purse&&S.purse.st)===S.day) return 'One Shard temper a day.'; if(psShards()<psShardTemper(it)) return 'Needs '+psShardTemper(it)+' Rift Shards.'; return ''; }
  if(pay==='o'){ if(!MAP_ON) return 'off'; if(psOre()<1) return 'Needs ore.'; return ''; } return 'off'; }
const psOreUse=()=>Math.min(PS_ORE_MAX,psOre());
const psOreGold=c=>Math.round(c*(1-PS_ORE_K*psOreUse()));
function psTemperPay(it,c,pay){   // temper: what the step costs in gold after the other currency, or -1 when it cannot be paid
  if(!pay||pay==='g') return c; if(psTemperWhy(it,pay)) return -1;
  if(pay==='s') return 0; return psOreGold(c); }
function psTemperSpend(it,pay){ if(pay==='s'){ const n=psShardTemper(it); S.rift.shards-=n; psSt().d=S.day; S.purse.st=S.day; tally('psShardTemper'); tally('psShardsOut',n); }
  else if(pay==='o'){ const n=psOreUse(); S.map.ore-=n; if(!S.map.ore) delete S.map.ore; tally('psOreTemper'); tally('psOreOut',n); } }
// ----- the Library's research lens: shards into research points
const psLensLeft=()=>{ const P=S.purse||{}; return P.lw===weekOf(S.day)?Math.max(0,PS_LENS_WK-(P.ln|0)):PS_LENS_WK; };
function psLensWhy(n){ if(!pOn()||!RESEARCH_ON||(typeof RIFT_ON!=='undefined'&&!RIFT_ON)) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!(bl('library')>=1)) return 'Needs the Library.';
  n=n|0; if(n<1) return 'Nothing to grind.'; if(psLensLeft()<n) return 'The lens takes '+PS_LENS_WK+' shards a week ('+psLensLeft()+' left).'; if(psShards()<n) return 'Needs '+n+' Rift Shards.'; return ''; }
function psLens(n){ n=n|0; if(psLensWhy(n)) return 0; const P=psSt(), w=weekOf(S.day); if(P.lw!==w){ P.lw=w; P.ln=0; } P.ln+=n; S.rift.shards-=n; tally('psShardsOut',n); tally('psLens',n); return rsGain(n*PS_LENS_RP,'lens'); }
// ----- the Charnel Yard's drill: tokens train a Reserve minion twice now
function psTrain(m,times,lv){ const top=Math.max(0,...S.army.map(x=>x.lvl)); if(!top) return 0; const k=YARD_XP*Math.max(1,lv||bl('yard')), cap=top-(hasSpec('yard',3,'b')?0:YARD_GAP); let ups=0;
  for(let t=0;t<times;t++){ let gain=Math.round(mneed(m.lvl)*k); while(gain>0&&m.lvl<cap&&m.lvl<S.player.lvl+2){ const step=Math.min(gain,Math.max(1,mneed(m.lvl)-m.xp)); gain-=step; ups+=minionXp(m,step); } } return ups; }
function psDrillWhy(uid){ if(!pOn()||typeof PIT_ON==='undefined'||!PIT_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!(bl('yard')>=1)) return 'Needs the Charnel Yard.';
  const m=(S.reserve||[]).find(x=>x.uid===uid); if(!m) return 'Only a Reserve minion drills.'; if(psTok()<PS_DRILL) return 'It takes '+PS_DRILL+' Pit tokens.';
  const top=Math.max(0,...S.army.map(x=>x.lvl)); if(m.lvl>=top-(hasSpec('yard',3,'b')?0:YARD_GAP)) return 'Already as trained as the Yard allows.'; return ''; }
function psDrill(uid){ if(psDrillWhy(uid)) return 0; const m=S.reserve.find(x=>x.uid===uid); S.pit.tok-=PS_DRILL; tally('psDrill'); tally('psTokOut',PS_DRILL); return psTrain(m,2,BUILD_MAX); }   /* the drill trains as a Yard at its top level */
function psPitDrills(){ if(!pOn()||!rsHas('drills')||!S.pit||!Array.isArray(S.pit.du)) return 0; const [d,...u]=S.pit.du; delete S.pit.du; if(d<S.day-1) return 0; let ups=0;   // closeDay0: Pit Drills
  for(const uid of u){ const m=(S.reserve||[]).find(x=>x.uid===uid); if(m) ups+=psTrain(m,1); } return ups; }
function psPitFought(uids){ if(!pOn()||!rsHas('drills')) return; const u=uids.filter(id=>(S.reserve||[]).some(m=>m.uid===id)); if(u.length) S.pit.du=[S.day].concat(u); }   // pitFight
// ----- the crypt's traps: tokens halve the gold
const psTrapTok=T=>Math.max(1,Math.ceil(T.g/PS_TRAP_G));
function psTrapWhy(i,k){ if(!pOn()||typeof PIT_ON==='undefined'||!PIT_ON) return 'off'; const T=CR_TRAP[k]; if(!T) return 'No such trap.'; const s=S.gold; S.gold+=Math.ceil(T.g/2); const w=crTrapWhy(i,k); S.gold=s; if(w) return w;
  if(psTok()<psTrapTok(T)) return 'Needs '+psTrapTok(T)+' Pit tokens.'; return ''; }
function psTrap(i,k){ if(psTrapWhy(i,k)) return false; const T=CR_TRAP[k], n=psTrapTok(T); S.pit.tok-=n; S.gold+=Math.ceil(T.g/2); if(!crTrap(i,k)){ S.pit.tok+=n; S.gold-=Math.ceil(T.g/2); return false; } tally('psTrap'); tally('psTokOut',n); return true; }
// ----- the boss room's door: essence for a Soul, once a run
function psDoorWhy(){ const r=S.run; if(!pOn()||!SPIRIT_ON) return 'off'; if(!r||S.mode!=='battle') return 'Only in battle.'; if(r.tw||r.sv||r.site||r.rift||r.siege||r.room!==r.rooms-1) return 'Only at a gate\'s boss room.';
  if(r.psDoor) return 'Once a run.'; if(psEss()<PS_DOOR) return 'It takes '+PS_DOOR+' Soul Essence.'; if((r.souls|0)>=soulCap()) return 'You carry all the Souls you can.'; return ''; }
function psDoor(){ if(psDoorWhy()) return false; S.essence-=PS_DOOR; if(!S.essence) delete S.essence; S.run.psDoor=1; gainSoul(); tally('psDoor'); tally('psEssOut',PS_DOOR); log('You pay '+PS_DOOR+' Soul Essence at the boss\'s door: a Soul comes with you.','ok'); return true; }
// ----- the garden: essence ripens a plot a day sooner; grain-salt keeps like Grave Salt
function psFertCan(p,k){ const f=(p&&p.f)||{}; if(!pOn()) return false;
  if(k==='ess') return SPIRIT_ON&&!f.ess&&psEss()>=PS_FERT;
  if(k==='gsalt') return typeof VIL_ON!=='undefined'&&VIL_ON&&(f.salt|0)<GARDEN_SALT_MAX&&psSalt()>0;
  return false; }
function psFert(p,k){ if(k==='ess'){ S.essence-=PS_FERT; if(!S.essence) delete S.essence; p.f.ess=1; p.d=(p.d|0)-1; tally('psEssOut',PS_FERT); tally('psFertEss'); }
  else if(k==='gsalt'){ S.vil.salt--; if(!S.vil.salt) delete S.vil.salt; p.f.salt=(p.f.salt|0)+1; tally('psGardenSalt'); } }
// ----- the Memorial: spirits laid to rest, headstones rubbed
const psRestLeft=()=>{ const P=S.purse||{}; return P.d===S.day?Math.max(0,PS_REST-(P.rest|0)):PS_REST; };
function psRestWhy(k){ if(!pOn()||!SPIRIT_ON||!PHYL_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!((S.spirits||{})[k]>0)) return 'No such spirit banked.';
  if(psRestLeft()<1) return PS_REST+' spirits a day.'; if(!(corr()>0)) return 'Your corruption is already at 0.'; return ''; }
function psRest(k){ if(psRestWhy(k)) return false; S.spirits[k]--; if(!S.spirits[k]) delete S.spirits[k]; const P=psSt(); if(P.d!==S.day){ P.d=S.day; delete P.rest; } P.rest=(P.rest|0)+1; corrAdd(-1,'a spirit laid to rest'); tally('psRest'); return true; }
const psRubKey=e=>{ if(!pOn()||!SPIRIT_ON||!e) return null; const kind=e.kind||e.name; return Object.keys(S.spirits||{}).find(k=>S.spirits[k]>0&&spiritParse(k)&&spiritParse(k).n===kind)||null; };
const psRubCost=e=>Math.round(headCost(e)*(1-PS_RUB));
function psRub(i){ const e=(S.memorial||[])[i], k=psRubKey(e); if(!k||S.mode!=='town'||(e.hs|0)>=HEAD_TOP||S.gold<psRubCost(e)) return false; const c=psRubCost(e);
  S.spirits[k]--; if(!S.spirits[k]) delete S.spirits[k]; S.gold-=c; e.hs=(e.hs|0)+1; tally('headG',c); tally('psRub'); deed('choir',10); syncArmy(); sfx('carve'); return true; }
// ----- parts: charm stock and banner cloth; ore: plates for a construct
const psCharmParts=name=>pOn()&&CONS_ON?Math.min(Math.ceil(CHARM_TROPHIES/PS_CHARM_K),partsOf(name)):0;   // parts a charm can take in place of trophies
const psCharmTro=name=>Math.max(0,CHARM_TROPHIES-PS_CHARM_K*psCharmParts(name));
function psClothWhy(id){ if(!pOn()||!CONS_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; const B=BREWS[id]; if(!B||B.kind!=='banner') return 'No such banner.'; if(stashN(id)>=BREW_STASH) return 'Your stash is full.';
  if(psPartN()<PS_CLOTH) return 'Needs '+PS_CLOTH+' construct parts.'; return ''; }
function psCloth(id){ if(psClothWhy(id)) return false; let n=PS_CLOTH; for(const k of Object.keys(S.parts).sort((a,b)=>S.parts[b]-S.parts[a])){ while(n>0&&usePart(k)) n--; if(!n) break; }
  S.stash=S.stash||{}; S.stash[id]=stashN(id)+1; tally('psCloth'); return true; }
const psPlateCan=m=>pOn()&&MAP_ON&&psOre()>=PS_PLATE&&consRepairCost(m).g>0;
// ----- research: a node's second cost
const RS_COST2={lens:['shards',20],drills:['tok',30],wells:['ess',40],salted:['salt',5]};
const PS_CUR_NAME={shards:'Rift Shards',tok:'Pit tokens',ess:'Soul Essence',salt:'grain-salt'};
const psHave=k=>k==='shards'?psShards():k==='tok'?psTok():k==='ess'?psEss():k==='salt'?psSalt():0;
function psSpend(k,n){ if(k==='shards') S.rift.shards-=n; else if(k==='tok') S.pit.tok-=n; else if(k==='ess'){ S.essence-=n; if(!S.essence) delete S.essence; } else if(k==='salt'){ S.vil.salt-=n; if(!S.vil.salt) delete S.vil.salt; } tally('ps'+(k==='shards'?'Shards':k==='tok'?'Tok':k==='ess'?'Ess':'Salt')+'Out',n); }
function rsWhy2(id){ const c=RS_COST2[id]; if(!c) return ''; if(!PURSE_ON) return 'off'; return psHave(c[0])<c[1]?'Needs '+c[1]+' '+PS_CUR_NAME[c[0]]+'.':''; }   // rsWhy
function rsLearn2(id){ const c=RS_COST2[id]; if(c) psSpend(c[0],c[1]); }   // rsLearn
const rsRbOut=()=>rsHas('lens')&&PURSE_ON?.45:RB_OUT;   // rbK: Shard Lenses
const rsLantern=()=>rsHas('wells')&&PURSE_ON?1:0;   // lanternCap: Essence Wells
const rsBossCall=()=>rsHas('wells')&&PURSE_ON?15:BOSS_CALL;   // bossCall: Essence Wells
const PS_VIL_NODE={vm:'mill',vg:'grey',va:'aldric'};
const rsSalted=id=>rsHas('salted')&&PURSE_ON&&PS_VIL_NODE[id]&&typeof VIL_ON!=='undefined'&&VIL_ON&&vilSt(PS_VIL_NODE[id])>=30?1:0;   // tripSteps: Salted Roads
// ----- the black market's converter: each line once a week
const PS_TROC=()=>Object.keys(S.trophies||{}).filter(k=>!k.startsWith('b:')&&!k.startsWith('t:')&&!k.startsWith('a:')&&!k.startsWith('d:')&&partGate(k)>=2);
const psHeart=()=>Object.keys(S.trophies||{}).find(k=>k.startsWith('b:')&&S.trophies[k]>heartsKept(k))||null;
const psPartKind=()=>{ const K=Object.keys(S.trophies||{}).map(k=>k.replace(/^t:/,'')).concat(Object.keys(S.parts||{})).filter((n,i,a)=>a.indexOf(n)===i&&kindInfo(n)&&charmKnown(n)); return K[0]||null; };
const PURSE_CV={
  shard:{give:['shards',5], take:['troC',10],  name:'5 Rift Shards',    tk:'10 trophies of gate C or deeper', on:()=>typeof RIFT_ON==='undefined'||RIFT_ON, can:()=>PS_TROC().reduce((a,k)=>a+S.trophies[k],0)>=10},
  tok:  {give:['tok',5],    take:['shards',3], name:'5 Pit tokens',     tk:'3 Rift Shards', on:()=>typeof PIT_ON!=='undefined'&&PIT_ON, can:()=>psShards()>=3},
  ess:  {give:['ess',10],   take:['heart',1],  name:'10 Soul Essence',  tk:'1 spare boss heart', on:()=>SPIRIT_ON, can:()=>!!psHeart()},
  part: {give:['parts',1],  take:['tok',4],    name:'A construct part', tk:'4 Pit tokens', on:()=>CONS_ON&&typeof PIT_ON!=='undefined'&&PIT_ON, can:()=>psTok()>=4&&!!psPartKind()},
  ore:  {give:['ore',2],    take:['ess',3],    name:'2 lumps of ore',   tk:'3 Soul Essence', on:()=>MAP_ON&&SPIRIT_ON, can:()=>psEss()>=3&&psOre()<ORE_HOLD},
  salt: {give:['salt',5],   take:['dust',50],  name:'5 sacks of grain-salt', tk:'50 bone dust', on:()=>typeof VIL_ON!=='undefined'&&VIL_ON, can:()=>(S.dust||0)>=50&&psSalt()<VIL_SALT_MAX},
  seal: {give:['seal',1],   take:['gold',PS_SEAL_G], name:'A delver\'s seal', tk:PS_SEAL_G+' gold', on:()=>!CRYPT_ON, can:()=>S.gold>=PS_SEAL_G}
};
const PS_CV_IDS=Object.keys(PURSE_CV);
const psCvUsed=k=>!!(S.bm&&S.bm.week===weekOf(S.day)&&S.bm.used&&S.bm.used['cv:'+k]);
function psCvWhy(k){ const C=PURSE_CV[k]; if(!pOn()||!C||!C.on()) return 'off'; if(!bmOpen()) return 'The stall is shut.'; if(psCvUsed(k)) return 'Traded this week.'; if(!C.can()) return 'For '+C.tk+'.'; return ''; }
function psCv(k){ if(psCvWhy(k)) return null; const C=PURSE_CV[k];
  if(k==='shard') spendTrophies(PS_TROC(),10,()=>1);
  else if(k==='tok'||k==='part') { if(k==='tok') psSpend('shards',3); else psSpend('tok',4); }
  else if(k==='ess'){ const h=psHeart(); S.trophies[h]--; if(!S.trophies[h]) delete S.trophies[h]; }
  else if(k==='ore') psSpend('ess',3);
  else if(k==='salt') S.dust-=50;
  else if(k==='seal') S.gold-=PS_SEAL_G;
  if(k==='shard') gainShards(5,'the black market'); else if(k==='tok'){ const P=pitSt(); P.tok=(P.tok|0)+5; } else if(k==='ess') S.essence=(S.essence||0)+10;
  else if(k==='part') addPart(psPartKind(),1); else if(k==='ore'){ const M=mapSt(); M.ore=Math.min(ORE_HOLD,(M.ore|0)+2); } else if(k==='salt'){ const s=vilAll(); s.salt=Math.min(VIL_SALT_MAX,(s.salt|0)+5); }
  else if(k==='seal'){ const s='d:'+['Paladin','Ranger','Priest','Rogue'][weekOf(S.day)%4]; S.trophies[s]=(S.trophies[s]||0)+1; }
  bmState().used['cv:'+k]=1; tally('psCv'); tally('bmTrades'); sfx('coin'); return C.name; }
// ----- abyssal trophies and lines
(function(){ for(const s of WARDEN_SIG){ const k='a:'+s; if(!TROPHY[k]) TROPHY[k]={name:'Abyssal '+BOSS_ABIL[s].name+' Shard',value:PURSE_VAL.abyss,ico:'wraith',rankI:5,gate:undefined,role:'vanguard'}; } })();
const ABYSS_LINE={deep:{name:'Deep-forged',d:'+1% damage for every 10 floors past 100 you have reached, up to 15%.',cap:15},press:{name:'Pressure-tempered',d:'Tower foes deal 1% less for every 10 floors past 100 you have reached, up to 10%.',cap:10}};
function psAbyssDrop(f,r){ if(!pOn()||f<=100) return; const k='a:'+WARDEN_SIG[Math.floor(f/10)%9]; r.troph=r.troph||{}; r.troph[k]=(r.troph[k]||0)+1; r.events.push({m:'It leaves an '+TROPHY[k].name+'.',c:'ok'}); }   // towerBossLoot
const psAbyssV=k=>{ const A=ABYSS_LINE[k]; if(!A) return 0; return Math.min(A.cap,Math.floor(Math.max(0,((S.tower&&S.tower.best)||0)-100)/10)); };
const psAbyssWorn=k=>pOn()&&!!S.equip&&GEAR_SLOTS.some(sl=>S.equip[sl]&&S.equip[sl].ab===k);
function psAbyssWhy(slot,k){ if(!pOn()) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!SLOTS[slot]||!ABYSS_LINE[k]) return 'No such line.'; if(psAbyss()<PS_AB_N) return 'Needs '+PS_AB_N+' abyssal trophies.';
  if(S.gold<PS_AB_G) return 'Needs '+PS_AB_G+' gold.'; if(S.inv.length>=bagMax()) return 'Your bag is full.'; return ''; }
function psAbyssForge(slot,k){ if(psAbyssWhy(slot,k)) return null; const pool=Object.values(ITEM).filter(d=>!d.uq&&!d.tower&&d.set===5&&d.slot===slot); if(!pool.length) return null;
  S.gold-=PS_AB_G; spendTrophies(Object.keys(S.trophies).filter(x=>x.startsWith('a:')),PS_AB_N,()=>1); const id=pool[dayHash(S.day,S.uid,0xab)%pool.length].id; const it=addItem(id,rollItem(id,true)); if(it) it.ab=k; tally('psAbyss'); sfx('level'); return it; }
// ----- the Delver pieces: seals forge your best gate's gear with the Delver mark
const psDvN=()=>pOn()&&!!S.equip?GEAR_SLOTS.filter(sl=>S.equip[sl]&&S.equip[sl].dv).length:0;
const psDvGate=()=>Math.min(5,Math.max(0,...clearedGates(),topGate()));
const psDvG=()=>PS_DV_G*(psDvGate()+1);
function psDvWhy(slot){ if(!pOn()) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!SLOTS[slot]) return 'No such slot.'; if(psSeals()<PS_DV_N) return 'Needs '+PS_DV_N+' delver seals.'; if(S.gold<psDvG()) return 'Needs '+psDvG()+' gold.';
  if(S.inv.length>=bagMax()) return 'Your bag is full.'; return ''; }
function psDvForge(slot){ if(psDvWhy(slot)) return null; const g=psDvGate(), pool=Object.values(ITEM).filter(d=>!d.uq&&!d.tower&&d.set===g&&d.slot===slot); if(!pool.length) return null;
  S.gold-=psDvG(); spendTrophies(Object.keys(S.trophies).filter(x=>x.startsWith('d:')),PS_DV_N,()=>1); const id=pool[dayHash(S.day,S.uid,0xd7)%pool.length].id; const it=addItem(id,rollItem(id,true)); if(it) it.dv=1; tally('psDelver'); sfx('level'); return it; }
const psDvTrap=()=>psDvN()>=3?PS_DV_TRAP:0;   // crSim: traps fire a second time at half effect
// the stat hooks (xb): Deep-forged, Pressure-tempered, the Delver pair on the roads
function purseB(k){ if(!pOn()||!S.equip) return 0; let v=0;
  if(k==='dmgp'){ if(psAbyssWorn('deep')) v+=psAbyssV('deep'); const r=S.run; if(r&&(r.sv||r.site)&&psDvN()>=2) v+=PS_DV_ROAD; }
  if(k==='drp'){ const r=S.run; if(r&&r.tw&&psAbyssWorn('press')) v+=psAbyssV('press'); }
  return v; }
// ----- the tournament's line
const psHfFree=it=>!!it&&!ITEM[it.id].uq&&!ITEM[it.id].tower&&(it.ro||[]).length<PS_HF_FREE;
const psHfPieces=()=>S.inv.concat(GEAR_SLOTS.map(sl=>S.equip&&S.equip[sl]).filter(Boolean)).filter(psHfFree);
const psHfKeys=it=>rollKeys(ITEM[it.id].slot).filter(k=>!(it.ro||[]).some(r=>r[0]===k));
function psHfApply(u,k){ const it=findItem(u); if(!pOn()||!S.pit||!S.pit.hfl||S.mode!=='town'||!psHfFree(it)||!psHfKeys(it).includes(k)) return false;
  vitals(()=>{ it.ro=(it.ro||[]).concat([[k,Math.max(1,Math.round(rollMax(it,k)*PS_HF_K))]]); }); delete S.pit.hfl; tally('psHfLine'); sfx('level'); return true; }
// ----- the Purse page's table: every currency, where it comes from and where it goes
// src/sink rows: [text, codex page, the function that pays or spends it (the test checks it exists)]
const PURSE=[
  {k:'gold',name:'Gold',held:()=>S.gold|0,src:[['kills, vaults and trophies','market','sellTrophy'],['bounties and the Board','board','claimBounty'],['sieges and raids','siege','siegeWon']],sink:[['buildings and upkeep','town','build'],['temper and heart-forging','forge','temper'],['headstones and awakening','memorial','carveHead']]},
  {k:'dust',name:'Bone dust',held:()=>S.dust|0,src:[['salvage','market','salvage'],['the black market','market','bmTrade'],['Harvest orders','board','orders']],sink:[['re-rolls','forge','enchant'],['Bone Meal','garden','fertilize'],['grain-salt at the Embalmery','purse','psSaltMake']]},
  {k:'shards',name:'Rift Shards',held:psShards,on:()=>typeof RIFT_ON==='undefined'||RIFT_ON,src:[['Rift guardians and the weekly dive','rift','gainShards'],['delvers repelled from the crypt','crypt','psRepelled'],['an S-gate nemesis slain','nemesis','psNemesis'],['the black market','purse','psCv']],sink:[['sigils and attunement','rift','unlockSigil'],['Shard temper at the Forge','forge','psTemperSpend'],['the Library\'s lens','research','psLens'],['Shard Lenses','research','rsLearn2']]},
  {k:'tok',name:'Pit tokens',held:psTok,on:()=>typeof PIT_ON!=='undefined'&&PIT_ON,src:[['ladder wins and the tournament','pit','pitFight'],['a crypt raid repelled','crypt','psRepelled'],['a village champion beaten','pit','psVillageChamp'],['the black market','purse','psCv']],sink:[['trait rerolls and champions\' bodies','pit','pitReroll'],['a Drill at the Charnel Yard','purse','psDrill'],['a crypt trap at half the gold','crypt','psTrap'],['Pit Drills','research','rsLearn2']]},
  {k:'ess',name:'Soul Essence',held:psEss,on:()=>SPIRIT_ON,src:[['unspent Souls at a run\'s end','spirits','spiritBank'],['spirit spells kept through a run','spirits','psSpellsKept'],['the Choir, for a fallen run','spirits','psFellSouls'],['the black market','purse','psCv']],sink:[['sockets, wisps and boss calls','spirits','bossCall'],['a Soul at the boss\'s door','purse','psDoor'],['essence in the garden','garden','psFert'],['Essence Wells','research','rsLearn2']]},
  {k:'spirits',name:'Spirits',held:psSpiritN,on:()=>SPIRIT_ON,src:[['failed raises','spirits','spiritFrom'],['boss calls','spirits','bossCall'],['the crypt\'s shrine reads them','crypt','crSim']],sink:[['spells, sockets and wisps','spirits','spellSlot'],['laid to rest at the Memorial','memorial','psRest'],['headstone rubbing','memorial','psRub']]},
  {k:'rp',name:'Research points',held:()=>S.rp|0,on:()=>RESEARCH_ON,src:[['study, pages and apprentices','research','rsStudy'],['the tournament and delvers','purse','psTour'],['a nemesis avenged','nemesis','psNemesis'],['the Library\'s lens','research','psLens']],sink:[['the research tree','research','rsLearn']]},
  {k:'parts',name:'Construct parts',held:psPartN,on:()=>CONS_ON,src:[['an Embalmery body, or trophies','workshop','sewPart'],['a Pit champion\'s body cut up','pit','psCut'],['the black market','purse','psCv']],sink:[['constructs','workshop','buildCons'],['charm stock','army','craftCharm'],['banner cloth','purse','psCloth']]},
  {k:'ore',name:'Ore',held:psOre,on:()=>MAP_ON,src:[['the Old Iron Mine and Greyhollow','map','mapGo'],['crypt lockbreakers repelled','crypt','psRepelled'],['expeditions to the Iron Orchard','exp','psOrchard'],['the black market','purse','psCv']],sink:[['the heartforging discount','forge','heartforge'],['Ore temper at the Forge','forge','psTemperSpend'],['plates for a construct','workshop','repairCons']]},
  {k:'salt',name:'Grain-salt',held:psSalt,on:()=>typeof VIL_ON!=='undefined'&&VIL_ON,src:[['Miller\'s Ford','villages','vilAct'],['the Embalmery at level 3','purse','psSaltMake'],['the black market','purse','psCv']],sink:[['keeps a dug body through a dawn','map','vilSalt'],['salt in the garden','garden','psFert'],['Salted Roads','research','rsLearn2']]},
  {k:'abyss',name:'Abyssal trophies',held:psAbyss,src:[['abyssal wardens, Tower floor 101+','tower','psAbyssDrop']],sink:[['an abyssal piece at the Forge','forge','psAbyssForge'],['the market','market','sellTrophy']]},
  {k:'seal',name:'Delver seals',held:psSeals,src:[['delver heroes repelled','crypt','crRepelled'],['the black market (crypt shut)','purse','psCv']],sink:[['a Delver piece at the Forge','forge','psDvForge'],['brewing','market','brew']]}
];
// ----- the Pit: a champion's body cut into parts
function psCutWhy(i){ if(!pOn()||!CONS_ON) return 'off'; const w=pitBodyWhy(i); if(w&&!/full/.test(w)) return w; return ''; }
function psCut(i){ if(psCutWhy(i)) return false; const P=pitSt(), f=pitChamp(i).sort((a,b)=>b.atk*2+b.maxHp/4-(a.atk*2+a.maxHp/4))[0]; P.tok-=PIT_BODY; P.bodies=(P.bodies||[]).concat([i]); addPart(f.kind,PS_CUT); tally('psCut'); return f.kind; }
// ----- save
function purseFix(g){   // normalizeSave
  if('purse' in g){ const p=g.purse; if(!p||typeof p!=='object'){ delete g.purse; } else { for(const k of Object.keys(p)){ if(!['d','st','lw','ln','rest'].includes(k)||!isFinite(p[k])||!(p[k]|0)&&k!=='lw'&&k!=='d') delete p[k]; else p[k]=p[k]|0; } if(!Object.keys(p).length) delete g.purse; } }
  if(g.pit&&typeof g.pit==='object'){ if(g.pit.hfl) g.pit.hfl=1; else delete g.pit.hfl; if(g.pit.du!=null&&!(Array.isArray(g.pit.du)&&g.pit.du.length>1&&g.pit.du.every(x=>isFinite(x)))) delete g.pit.du; }
  const fixIt=it=>{ if(!it||typeof it!=='object') return; if(it.ab!=null&&!ABYSS_LINE[it.ab]) delete it.ab; if(it.dv!=null){ if(it.dv) it.dv=1; else delete it.dv; } };
  (g.inv||[]).forEach(fixIt); if(g.equip) Object.values(g.equip).forEach(fixIt);
}
// ----- tips
TIPS.push({id:'purse',t:'The Purse',m:'Rift Shards, Pit tokens, Soul Essence, spirits, parts, ore and grain-salt each pay for things outside their home: the Forge\'s temper, the Library\'s lens, the Yard\'s drill, the crypt\'s traps, the garden and more. The Purse page in the Ledger lists every source and every sink.',when:()=>S.mode==='town'&&PURSE_ON&&S.day>=12});
TIP_META.purse=['sys','purse'];
