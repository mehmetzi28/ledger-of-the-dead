// ===== R38: pacing the long game. One table (UNLOCK) names every system, when it opens and what opens it. Each row's cond
// is the system's own open check (the modules keep their names: townOpen, pitOpen...; unlocked(id) reads the row). S.unlk
// keeps the first day each row was open, recorded quietly on the way home from a run and at each dawn, when the dawn page
// says "New:". The Codex's *The road ahead* page lists the rows: open ones with their day, the next step of the others
// with its hint, and "Later" for a row whose own step has not opened yet (pre). Also here: the late kit pulled earlier
// (the Workshop by the crypt, the first construct's parts at half, corruption from elites, the forms' thresholds, the
// abbey's Tower floor) live in their modules, named in 02-systems.
const UNLOCK=[
  {id:'gates',   ph:'core', name:'Gates and raising',  cond:()=>true, hint:''},
  {id:'work',    ph:'core', name:'Salvage and enchanting', cond:()=>workOpen(), hint:'Clear a gate with spare gear or bone dust in hand, or reach level 6.'},
  {id:'brew',    ph:'core', name:'Brewing',             cond:()=>brewOpen(), hint:'Carry '+PACE_BREW_TRO+' trophies of one kind.'},
  {id:'town',    ph:'core', name:'The town and the Reserve', cond:()=>townOpen(), hint:'Clear '+OPEN_AT.town+' different gates.'},
  {id:'orders',  ph:'core', name:'Orders and dread',    pre:'town', cond:()=>ordersOn(), hint:'Raise a building in town.'},
  {id:'rival',   ph:'core', name:'The rival',           pre:'town', cond:()=>rivalOpen(), hint:'Clear '+RIVAL_AT+' different gates.'},
  {id:'faith',   ph:'web',  name:'Faith',               cond:()=>faithOpen(), hint:'Clear '+OPEN_AT.faith+' gates and reach level '+FAITH_LV+'.'},
  {id:'tower',   ph:'web',  name:'The Hell Tower',      cond:()=>towerOpen(), hint:'Clear '+OPEN_AT.tower+' gates and reach level '+TW.unlock+'.'},
  {id:'heat',    ph:'web',  name:'Harder gates',        cond:()=>DUNGEONS.some((D,i)=>heatMax(i)>0), hint:'Clear a gate once to open its Hard difficulty.'},
  {id:'sieges',  ph:'web',  name:'Sieges',              pre:'orders', cond:()=>siegeOpen(), hint:'Your buildings reach '+SIEGE_BUILT+' levels in all.'},
  {id:'raids',   ph:'web',  name:'Expeditions',         pre:'town', cond:()=>raidGates().length>0&&raidPool().some(isCommander), hint:'Raise a Commander (an elite or a boss may rise as one).'},
  {id:'pit',     ph:'web',  name:'The Bone Pit',        pre:'town', cond:()=>pitOpen(), hint:'Raise the Charnel Yard to level '+PIT_YARD+', or beat the rival once.'},
  {id:'appr',    ph:'web',  name:'Apprentices',         pre:'town', cond:()=>apprOpen(), hint:'Raise the Library to level 2.'},
  {id:'garden',  ph:'web',  name:'The grave garden',    pre:'town', cond:()=>gardenOpen(), hint:'Build the Embalmery.'},
  {id:'bm',      ph:'web',  name:'The black market',    pre:'town', cond:()=>S.day>=BM_DAY, hint:'Day '+BM_DAY+': it comes every seventh day.'},
  {id:'ult',     ph:'web',  name:'Ultimates',           cond:()=>S.player.lvl>=ULT_LV, hint:'Reach level '+ULT_LV+'.'},
  {id:'crypt',   ph:'late', name:'The crypt beneath',   pre:'town', cond:()=>cryptOpen(), hint:'Build the Crypt.'},
  {id:'workshop',ph:'late', name:'The Bone Workshop',   pre:'crypt', cond:()=>blRaw('workshop')>0||!!(BUILD.workshop&&BUILD.workshop.open()), hint:'Your crypt holds '+PACE_WS_HELD+' raids, or the Crypt reaches level 2.'},
  {id:'cons',    ph:'late', name:'Constructs',          pre:'workshop', cond:()=>consOpen(), hint:'Build the Bone Workshop. The first construct\'s parts take half the trophies.'},
  {id:'phyl',    ph:'late', name:'The phylactery',      cond:()=>phylOn()||phylCan(), hint:'Reach level '+PHYL_LV+' with corruption '+PHYL_AT+' (bosses and elites raised add to it).'},
  {id:'forms',   ph:'late', name:'Hero forms',          pre:'phyl', cond:()=>!!S.player.form||(phylOn()&&corr()>=FM_FORM_AT), hint:'Bound to a phylactery, reach corruption '+FM_FORM_AT+'.'},
  {id:'trials',  ph:'late', name:'Trials',              pre:'tower', cond:()=>trialOpen(), hint:'Break the Throne of Ash.'},
  {id:'rift',    ph:'late', name:'The Rift',            pre:'trials', cond:()=>riftOpen(), hint:'Break the Throne of Ash and reach level '+RIFT_LV+'.'},
  {id:'abbey',   ph:'late', name:'Vane Abbey',          pre:'trials', cond:()=>abbeyOpen(), hint:'Climb the Tower to floor '+ABBEY_TOWER+' and gather '+ABBEY_PAGES+' torn pages, or find the secret way.'},
  {id:'ngp',     ph:'late', name:'New Game+',           pre:'trials', cond:()=>canNGP(), hint:'Break the Throne of Ash, then close the book or keep writing.'}];
const UNLOCK_BY=Object.fromEntries(UNLOCK.map(u=>[u.id,u]));
function unlocked(id){ const u=UNLOCK_BY[id]; if(!u||!S||!S.player) return false; try{ return !!u.cond(); }catch(e){ return false; } }
// The first day each row was open. A save with no record yet (a new game, an old save) is seeded quietly, with no "New:".
function unlkTick(say){
  if(!S||!S.player) return []; const seed=!S.unlk||typeof S.unlk!=='object', U=seed?(S.unlk={}):S.unlk, fresh=[];
  for(const u of UNLOCK) if(!U[u.id]&&unlocked(u.id)){ U[u.id]=Math.max(1,S.day|0); if(!seed&&u.id!=='gates') fresh.push(u); }
  if(say) for(const u of fresh) notify('New: '+u.name+'. Read about it in the Codex (The road ahead).','story');
  return fresh;
}
const unlkDay=id=>(S&&S.unlk&&S.unlk[id])|0;
function unlkFix(g){   // normalizeSave
  if(!('unlk' in g)) return; const o=g.unlk; if(!o||typeof o!=='object'||Array.isArray(o)){ delete g.unlk; return; } const x={};
  for(const k in o) if(UNLOCK_BY[k]&&typeof o[k]==='number'&&isFinite(o[k])&&o[k]>=1) x[k]=Math.floor(o[k]); g.unlk=keepOrder(o,x);
}
// The road ahead: a row is open (its day), next (its hint: its own step is open), or Later.
function roadRows(){ return UNLOCK.map(u=>{ const on=unlocked(u.id), pre=u.pre&&!unlocked(u.pre); return {u,on,day:unlkDay(u.id),st:on?'open':pre?'later':'next'}; }); }
function roadHTML(){
  const R=roadRows(), PH={core:'The first days',web:'The web (days 10 to 40)',late:'The late kit (days 40 to 70)'};
  return cxP('Every system of the game, in the order it usually opens. An open one shows the day it opened; a closed one shows its next step, or Later while the step before it is still closed.')
    +Object.keys(PH).map(ph=>'<p class="group-h">'+PH[ph]+'</p>'+cxList(R.filter(r=>r.u.ph===ph).map(r=>cxRow(r.u.name,r.st==='open'?(r.day?'<span>Open since day '+r.day+'.</span>':'<span>Open.</span>'):r.st==='later'?'<span>Later.</span>':'<span>'+r.u.hint+'</span>',r.st==='open'?'Open':r.st==='later'?'':'Next')))).join('');
}
