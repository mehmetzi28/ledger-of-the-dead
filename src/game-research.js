// ===== R30: necromantic research, a tree that ties everything =====
// Research points (S.rp) come from study and discovery (RS_SRC): a watch of study at the Library, a bestiary page reaching
// Ledgered, a torn page found, an apprentice's study task, a new boss kind's second phase seen, a secret master slain.
// Four branches (RS_BR) of seven nodes in tiers: a node of tier t needs two nodes of tier t-1 in its branch (tier 1 is
// open); each branch ends in a capstone. Every node is a small rule change that names the two systems it ties
// (RS_NODE.ties). S.research = {id:1} and S.rp live at the top of the save and survive New Game+ (rsKeep in startNGP).
// Hooks: rsHas(id) where a rule reads one node; rsB(k) in xb for the stat nodes.
let RESEARCH_ON=true;   // the bots' off-switch ("off":["research"])
const RS_SRC={study:3,ledger:5,page:3,appr:2,phase:2,secret:10}, RS_LIB_LV=2, RS_TIER_NEED=2;
const RS_BR={anatomy:{name:'Anatomy',d:'The army and raising.'},occult:{name:'Occult',d:'The hero, skills and Souls.'},logistics:{name:'Logistics',d:'The town, the economy, the roads.'},warfare:{name:'Warfare',d:'Combat, sieges and bosses.'}};
const RS_NODE={
  clean:   {br:'anatomy',  t:1,rp:10,name:'Clean Cuts',       d:'+3% raise chance on every body.',                         ties:['Raising','Corpse conditions']},
  sinew:   {br:'anatomy',  t:1,rp:15,name:'Sinew Grafts',     d:'Fusion keeps a fourth trait.',                            ties:['Fusion','Traits']},
  wind:    {br:'anatomy',  t:2,rp:20,name:'Second Wind',      d:'Downed minions bind back at 50% HP (was 40%).',            ties:['Shattering','Army']},
  drills:  {br:'anatomy',  t:2,rp:20,name:'Pit Drills',       d:'The Charnel Yard trains once more any Reserve minion that fought in the Pit that day.', ties:['Bone Pit','Reserve']},   /* R33: also costs 30 Pit tokens (RS_COST2, game-purse.js) */
  yard:    {br:'anatomy',  t:2,rp:25,name:'Lineage Charts',   d:'Every seventh dawn the Charnel Yard trains the Reserve once more.', ties:['Reserve','Town']},
  soft:    {br:'anatomy',  t:3,rp:30,name:'Soft Tissue',      d:'Shatter chance 5 points lower.',                           ties:['Shattering','Will']},
  deathless:{br:'anatomy', t:3,rp:40,name:'Deathless Study',  d:'Eternals never shatter.',                                  ties:['Evolution','Shattering']},
  perfect: {br:'anatomy',  t:4,rp:60,name:'The Perfect Dead', d:'The raise chance cap rises by 5.',                         ties:['Raising','Mastery'],cap:1},
  manalines:{br:'occult',  t:1,rp:10,name:'Mana Lines',       d:'+1 mana from every Strike.',                               ties:['Hero','Combat']},
  ledgerm: {br:'occult',   t:1,rp:15,name:'Soul Ledger',      d:'+5% max mana.',                                            ties:['Souls','Hero'],b:{manap:5}},
  corr:    {br:'occult',   t:2,rp:20,name:'Corruption Theory',d:'Corruption rises 20% slower.',                             ties:['Phylactery','Hero']},
  lens:    {br:'occult',   t:2,rp:20,name:'Shard Lenses',     d:'Riftborn powers work at 45% outside the Rift (was 30%).',  ties:['Rift','Gear']},   /* R33: also 20 Rift Shards */
  wells:   {br:'occult',   t:2,rp:20,name:'Essence Wells',    d:'+1 lantern place; calling a boss costs 15 Soul Essence (was 20).', ties:['Spirits','Souls']},   /* R33: also 40 Soul Essence */
  weights: {br:'occult',   t:2,rp:25,name:'Soul Weights',     d:'Soul Siphon deals 10% more.',                              ties:['Souls','Skills']},
  grammar: {br:'occult',   t:3,rp:30,name:'Grave Grammar',    d:'Skill damage +5%.',                                        ties:['Skills','Hero']},
  wardmind:{br:'occult',   t:3,rp:40,name:'Warded Mind',      d:'Bone Ward is 15% stronger.',                               ties:['Hero','Combat']},
  ink:     {br:'occult',   t:4,rp:60,name:'Ink of the Book',  d:'Every skill\'s cooldown is a turn shorter (at least one).', ties:['Skills','Combat'],cap:1},
  ledger:  {br:'logistics',t:1,rp:10,name:'Ledger Accounts',  d:'Trophies sell for 10% more.',                              ties:['Market','Trophies']},
  cold:    {br:'logistics',t:1,rp:15,name:'Cold Storage',     d:'Embalmery bodies keep 2 more days.',                       ties:['Embalmery','Raising']},
  roads:   {br:'logistics',t:2,rp:20,name:'Road Maps',        d:'A watch buys one more step of travel.',                    ties:['Map','Gates']},
  salted:  {br:'logistics',t:2,rp:20,name:'Salted Roads',     d:'The last road into a village costs no step of travel at standing 30 or better.', ties:['Villages','Map']},   /* R33: also 5 grain-salt (you carry at most 6) */
  tithe:   {br:'logistics',t:2,rp:25,name:'Tithe Rolls',      d:'Trade with a village gives twice the standing.',           ties:['Villages','Market']},
  supply:  {br:'logistics',t:3,rp:30,name:'Supply Lines',     d:'Every step of an expedition is 5% likelier.',              ties:['Expeditions','Economy']},
  grand:   {br:'logistics',t:3,rp:40,name:'Grand Design',     d:'Building upkeep 30% lower.',                               ties:['Town','Economy']},
  necro:   {br:'logistics',t:4,rp:60,name:'The Necropolis',   d:'Every building you have built works one level higher (at most 5).', ties:['Town','Every system'],cap:1},
  notes:   {br:'warfare',  t:1,rp:10,name:'Field Notes',      d:'Kills count twice toward study 10 points more often.',     ties:['Bestiary','Combat']},
  weak:    {br:'warfare',  t:1,rp:15,name:'Weak Points',      d:'Hits on a weakness deal 10% more.',                        ties:['Damage types','Bestiary']},
  siegecraft:{br:'warfare',t:2,rp:20,name:'Siegecraft',       d:'Siege works cost 25% less.',                               ties:['Sieges','Town']},
  doctrine:{br:'warfare',  t:2,rp:25,name:'Counter-Doctrine', d:'The first charged boss move of each fight is 25% weaker.',  ties:['Bosses','Combat']},
  college: {br:'warfare',  t:3,rp:30,name:'War College',      d:'Your side deals 3% more damage.',                          ties:['Army','Hero'],b:{dmgp:3}},
  iron:    {br:'warfare',  t:3,rp:40,name:'Iron Discipline',  d:'2% less damage taken.',                                    ties:['Hero','Combat'],b:{drp:2}},
  legion:  {br:'warfare',  t:4,rp:60,name:'Undying Legion',   d:'The Soul Tether caps a blow at 45% of your HP (was 50%).', ties:['Soul Tether','Army'],cap:1}
};
const RS_IDS=Object.keys(RS_NODE);
const rsHas=id=>RESEARCH_ON&&!!S&&!!S.research&&!!S.research[id];
const rsB=k=>{ if(!RESEARCH_ON||!S||!S.research) return 0; let v=0; for(const id in S.research){ const N=RS_NODE[id]; if(N&&N.b&&N.b[k]) v+=N.b[k]; } return v; };   // xb
const rsN=br=>RS_IDS.filter(id=>RS_NODE[id].br===br&&rsHas(id)).length;
function rsGain(n,why){ if(!RESEARCH_ON||!S||!(n>0)) return 0; S.rp=(S.rp|0)+n; tally('rpGot',n); return n; }
function rsWhy(id){ const N=RS_NODE[id]; if(!RESEARCH_ON) return 'off'; if(!N) return 'No such node.'; if(rsHas(id)) return 'Already researched.'; if(S.mode!=='town') return 'Only in town.';
  if(N.t>1){ const lo=RS_IDS.filter(x=>RS_NODE[x].br===N.br&&RS_NODE[x].t===N.t-1&&rsHas(x)).length; if(lo<RS_TIER_NEED) return 'Needs '+RS_TIER_NEED+' nodes of tier '+(N.t-1)+' in '+RS_BR[N.br].name+'.'; }
  if((S.rp|0)<N.rp) return 'Needs '+N.rp+' research points.'; return rsWhy2(id); }   /* a second currency (game-purse.js) */
function rsLearn(id){ if(rsWhy(id)) return false; const N=RS_NODE[id]; S.rp-=N.rp; rsLearn2(id); if(!S.rp) delete S.rp; S.research=Object.assign({},S.research,{[id]:1}); tally('rsNodes'); if(N.cap) tally('rsCap_'+N.br); deedAt('research',N.br); if(N.cap) deedAt('research','cap');   /* the gods (game-pantheon.js) */ if(RS_IDS.every(rsHas)) tally('rsAll'); syncArmy(); return true; }
const rsStudyRP=()=>RS_SRC.study+Math.max(0,bl('library')-RS_LIB_LV)+wxK('research','study',0)+mkStudy()+dpRegRP();   /* the Scribe's Regalia (game-deep.js) */   /* a Lich (game-marks.js); Thaw, the Long Dark (game-wx.js) */
function rsStudyWhy(){ if(!RESEARCH_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!(bl('library')>=1)) return 'Needs the Library.'; if(S.watches<1) return 'Needs a watch.'; return ''; }
function rsStudy(){ if(rsStudyWhy()) return 0; S.watches--; tally('rsStudy'); const g=rsGain(rsStudyRP(),'study'); if(S.watches<=0) endDay(); return g; }   // the last watch closes the day, as a run's does (a reload would close it anyway)
// ----- the rules the nodes change (read by hooks in the other files)
const rsRaise=()=>rsHas('clean')?3:0;   // raiseChance
const rsRaiseMax=()=>rsHas('perfect')?5:0;   // raiseChance's cap
const rsFuse=()=>rsHas('sinew')?1:0;   // FUSE_TRAITS
const rsBind=()=>rsHas('wind')?.1:0;   // ascBind
const rsShatter=m=>rsHas('deathless')&&m&&m.stage>=4?100:rsHas('soft')?5:0;   // shatterOdds: points off
const rsStrikeMana=()=>rsHas('manalines')?1:0;   // act strike
const rsCorr=n=>n>0&&rsHas('corr')?n*.8:n;   // corrAdd
const rsSiph=()=>rsHas('weights')?1.1:1;   // act siphon
const rsSkill=()=>rsHas('grammar')?1.05:1;   // skMul
const rsWard=()=>rsHas('wardmind')?1.15:1;   // pWard
const rsCd=x=>x>1&&rsHas('ink')?x-1:x;   // useSkill's cooldown
const rsTro=()=>rsHas('ledger')?1.1:1;   // sellTrophy
const rsEmb=()=>rsHas('cold')?2:0;   // embDays
const rsStep=()=>rsHas('roads')?1:0;   // mapStep
const rsTrade=()=>rsHas('tithe')?2:1;   // a village's trade
const rsExp=()=>rsHas('supply')?.05:0;   // expOdds' steps
const rsUpkeep=()=>rsHas('grand')?.7:1;   // upkeepOf
const rsBl=k=>rsHas('necro')&&S&&S.build&&(S.build[k]|0)>=1&&(S.build[k]|0)<BUILD_MAX?1:0;   // bl: one level higher, never past the top
const rsStudyK=()=>rsHas('notes')?10:0;   // libStudy, in points
const rsWeak=rs=>rs<0&&rsHas('weak')?1.1:1;   // hurtFoe, on a weakness
const rsWorks=()=>rsHas('siegecraft')?.75:1;   // siege works' price
const rsTether=()=>rsHas('legion')?.05:0;   // ascTether
function rsDoctrine(d){ const r=S&&S.run; if(!r||!BLOW||!BLOW.w||!rsHas('doctrine')) return d; if(!r.rsD){ r.rsD=BLOW.n||1; } return r.rsD===(BLOW.n||1)&&!r.rsD2?Math.max(1,Math.round(d*.75)):d; }   // hurtAlly: the first charged move
function rsDoctrineDone(){ const r=S&&S.run; if(r&&r.rsD&&!r.rsD2) r.rsD2=1; }   // after that move has landed
function rsDawn(){ if(rsHas('yard')&&S.day%7===0) yardDawn(); psPitDrills(); }   /* Pit Drills (game-purse.js) */   // closeDay0
function rsKeep(keep){ if(S.rp) keep.rp=S.rp; if(S.research) keep.research=S.research; }   // startNGP: research is knowledge, kept
function rsFix(g){   // normalizeSave
  if('rp' in g){ g.rp=Math.max(0,g.rp|0); if(!g.rp) delete g.rp; }
  if('research' in g){ const o={}; if(g.research&&typeof g.research==='object') for(const k in g.research) if(RS_NODE[k]&&g.research[k]) o[k]=1; if(Object.keys(o).length) g.research=o; else delete g.research; }
}
[['rs_anatomy','The Perfect Dead','Research the capstone of Anatomy.',()=>T_('rsCap_anatomy')>=1,{raise:2},4],
 ['rs_occult','Ink of the Book','Research the capstone of the Occult.',()=>T_('rsCap_occult')>=1,{manap:3},4],
 ['rs_logistics','The Necropolis','Research the capstone of Logistics.',()=>T_('rsCap_logistics')>=1,{goldp:3},4],
 ['rs_warfare','Undying Legion','Research the capstone of Warfare.',()=>T_('rsCap_warfare')>=1,{drp:2},4],
 ['rs_all','The Whole Book','Research every node of the tree.',()=>T_('rsAll')>=1,{xpp:4},5]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
