// ===== R37 PR A: finish the cuts. Lines that earlier rounds left "not built", now built on the systems they named: the War
// table reads the target's foe kits and their answers, sends squads to a gate at a difficulty you have cleared there or to
// Vane Abbey, the weekly dive sells a second attempt, a body can be released as a spirit, and honouring a name teaches the
// apprentices. CUTS_ON is the bots' switch ("off":["cuts"]).
let CUTS_ON=true;
const CUT_ANS=.03, CUT_WK_SHARDS=5, CUT_ABBEY_NIGHTS=3, CUT_REGALIA=.05, CUT_HON_LV=.25, CUT_HON_LOY=2;
const cutOn=()=>CUTS_ON&&!!S&&!!S.player;
// ----- B1: the War table's kit intel
const KIT_ANSWER={shield:'reaper',ambush:'vanguard',thief:'vanguard',call:'reaper',pack:'striker',bomb:'reaper',sapper:'striker',skirm:'striker',
  stance:'reaper',hexer:'vanguard',marker:'vanguard',purify:'striker',burrow:'mender',thorns:'striker',frenzy:'reaper',banner:'striker'};   // the role that carries each kit's answer
function cutKits(di){   // the target's two most common foe kits, among kinds you have met
  const D=DUNGEONS[di]; if(!D) return []; const n={}; for(const m of D.mobs){ const k=KIT_OF[m[0]]; if(k&&KITS[k]&&metName(m[0])) n[k]=(n[k]||0)+1; }
  return Object.keys(n).sort((a,b)=>n[b]-n[a]||a.localeCompare(b)).slice(0,2);
}
const cutKitT=t=>!!t&&t.di!=null&&t.k!=='band'&&t.k!=='scav'&&t.k!=='camp'&&t.k!=='cache';
const cutAnsK=(units,t)=>cutOn()&&cutKitT(t)&&Array.isArray(units)&&cutKits(t.di).some(k=>units.some(m=>m&&m.role===KIT_ANSWER[k]))?CUT_ANS:0;   // expOdds: the fight
function cutIntelHTML(t,units){   // the War table, under the steps
  if(!cutOn()||!cutKitT(t)) return ''; const ks=cutKits(t.di); if(!ks.length) return '';
  return '<div class="u-sub exp-intel">'+ks.map(k=>'<div><b>'+KITS[k].name+'</b> &middot; <span>'+KITS[k].ans+'</span> &middot; <span class="dim">'+ROLES[KIT_ANSWER[k]].label+'</span></div>').join('')+(cutAnsK(units,t)?'<div class="ok">Your squad carries an answer: Fight +'+Math.round(CUT_ANS*100)+'%.</div>':'')+'</div>';
}
// ----- B2: a gate at a difficulty you have cleared there
const cutHeatOk=(di,h)=>cutOn()&&h>=1&&h<HEAT.length&&((S.heatMax&&S.heatMax[di])|0)>=h;
function cutHeatTargets(out,G){ if(!cutOn()) return; G.forEach(di=>{ for(let h=1;h<HEAT.length;h++) if(cutHeatOk(di,h)) out.push({k:'gate',di,h}); }); }   // expTargets
function cutHeatOdds(p,t){   // expBase: the squad's strength against foes HEAT[h].foe times stronger
  if(!t||!t.h||!HEAT[t.h]) return p; const x=p/Math.max(1e-6,1-p)/HEAT[t.h].foe; return clamp(x/(1+x),RAID_MIN,RAID_MAX);
}
const cutHeatPay=t=>t&&t.h&&HEAT[t.h]?HEAT[t.h].gold:1;   // expSpoils: the gate's gold
const cutHeatName=t=>t&&t.h&&HEAT[t.h]?' ('+HEAT[t.h].name+')':'';
// ----- B3: Vane Abbey as a target
function cutAbbeyTarget(out){ if(cutOn()&&typeof abbeyOpen==='function'&&abbeyOpen()) out.push({k:'abbey',di:ABBEY}); }   // expTargets
function cutAbbeySpoils(sp,k,g0,tro){   // expSpoils: the abbey's trophies, and now and then a piece of the Scribe's Regalia
  sp.g=g0*.75*k; const ks=DUNGEONS[ABBEY].mobs.map(m=>m[0]).filter(n=>TROPHY[n]); for(let i=0;i<2&&ks.length;i++) tro(pick(ks),Math.round(2*k));
  if(Math.random()<CUT_REGALIA){ const L=Object.values(ITEM).filter(d=>d.set===ABBEY&&!d.uq); if(L.length){ sp.items.push(pick(L).id); tally('cutRegalia'); } }
}
// ----- B5: the weekly dive's second attempt
const cutWeekWhy=()=>{ if(!cutOn()||S.mode!=='town'||typeof riftOpen!=='function'||!riftOpen()) return 'closed'; const W=S.rift&&S.rift.wk;
  if(!W||W.w!==weekNo()||W.day!==S.day) return 'Dive first today.'; if(W.x) return 'Once a week.'; if(riftShards()<CUT_WK_SHARDS) return 'Not enough shards.'; return ''; };
function cutWeekAgain(){ if(cutWeekWhy()) return false; const W=wkSt(); S.rift.shards-=CUT_WK_SHARDS; W.x=1; W.day=0; tally('cutWeekX'); return true; }
function cutWeekBtn(){ const w=cutWeekWhy(); if(w==='closed'||w==='Dive first today.'||w==='Once a week.') return '';
  return '<button class="btn small" data-a="wagain"'+(w?' disabled title="'+w+'"':'')+'>Dive again today &middot; '+CUT_WK_SHARDS+' shards (once a week)</button>'; }
// ----- B7: release a body as a spirit
const cutRelCan=c=>cutOn()&&!!c&&!c.tried&&S.mode==='raise'&&!!S.run&&typeof SPIRIT_ON!=='undefined'&&SPIRIT_ON&&spiritOk(c.base)&&!soulBound(c);
function cutRelease(id){
  const r=S.run, c=r&&(r.corpses||[]).find(x=>x.id===id); if(!cutRelCan(c)) return false; c.tried=true; c.result='released';
  const k=spiritKey(c.base,spiritTier(r)); r.lantern=r.lantern||[]; if(r.lantern.length<lanternCap()) r.lantern.push(k); else { S.spirits=S.spirits||{}; S.spirits[k]=(S.spirits[k]||0)+1; }
  tally('spirits'); tally('cutRelease'); return true;
}
const cutRelBtn=c=>cutRelCan(c)?'<button class="btn small" data-a="release" data-k="'+c.id+'" title="Spend the body: its spirit goes into your lantern">Release its spirit</button>':'';
// ----- B8: honouring a name teaches the apprentices
function cutHonourAppr(){ if(!cutOn()||typeof apprL!=='function') return; for(const a of apprL()){ apprXp(a,Math.round(apprNeed(a.lvl)*CUT_HON_LV)); apprLoy(a,CUT_HON_LOY); } }
function cutCxHTML(){
  return '<p class="group-h">Finished in R37</p>'+cxList([
    cxRow('Expedition intel','The War table names the target\'s two most common foe kits and their answers. A squad that carries an answering role: Fight +'+Math.round(CUT_ANS*100)+'%.'),
    cxRow('Expeditions at a difficulty','<span>A gate can be sent at any difficulty you have cleared there.</span> <span>Its foes are as much stronger as in a run, and it pays that difficulty\'s gold.</span>'),
    cxRow('Vane Abbey by night','<span>Once the abbey is open, a squad can spend '+CUT_ABBEY_NIGHTS+' nights in it: its trophies, and a '+Math.round(CUT_REGALIA*100)+'% chance a night of a Scribe\'s Regalia piece.</span>'),
    cxRow('The weekly dive again','Once a week, after the day\'s dive, '+CUT_WK_SHARDS+' Rift Shards buy a second attempt the same day.'),
    cxRow('Releasing a body','On the raise screen, a body can be released: it is spent, and its spirit goes into your lantern (or the Spirit Ledger if the lantern is full).'),
    cxRow('Honouring teaches','Honouring a name at the Memorial gives every apprentice a quarter of a level and +'+CUT_HON_LOY+' loyalty.')]);
}
