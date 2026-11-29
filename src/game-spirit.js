// ===== R26 PR A: spirits and soulbinding =====
// A body that fails its raise leaves a spirit of its kind 40% of the time (60% for an elite, always for a boss), if its kind
// has a foe kit or is a boss. Spirits ride in the Spirit Lantern for the run (6 places, 8 with the Altar at level 4) and bank
// in town into the Spirit Ledger, a pouch by kind and gate (S.spirits = {"Tunnel Rat|0": n}). A run that falls loses its
// lantern (Vesh keeps it). At the Altar a spirit binds into a piece of gear as its soul socket (it.so = {n, t, emp}): the
// kind's kit decides the power by slot (SOCK), a boss gives its echo. Socket strength: the spirit's gate (60% at E, full at
// S), the kind's bestiary mastery (Known x1.1, Mastered x1.25, Ledgered x1.5) and Soul Essence spent on it (+10% a step, up
// to +50%). Souls left at the end of a run bank toward Soul Essence, three Souls an essence (S.essence, S.soulB; the Choir counts each Soul twice).
let SPIRIT_ON=true;   // the bots' off-switch ("off":["spirits"])
const SPIRIT_CH=.4, SPIRIT_CH_ELITE=.6, LANTERN=6, LANTERN_ALT=2, LANTERN_ALT_LV=4, SO_EMP_MAX=5, SO_EMP=.1, SO_MAST={known:1.1,mastered:1.25,ledgered:1.5};
const SO_TIER_TOP=5, ESS_SOULS=3;   // three unspent Souls bank as one Soul Essence (S.soulB: the Souls toward the next)   // a spirit from gate S or higher binds at full strength
// Each kit's power by slot: w (weapon), a (armor), r (relic). fx: a rule read by a hook (v: its full-strength value);
// st: a stat line, valued like a rolled line of the item's own set (ROLL_KEYS x the set's multiplier). null: no power there.
const SOCK={
  shield:{w:null, a:{fx:'ward',v:.05,d:v=>'A Bone Ward of '+pcs(v)+' of your max HP at the start of every room'}, r:{fx:'mguard',v:.04,d:v=>'Your minions take '+pcs(v)+' less damage'}},
  ambush:{w:{fx:'amb',v:.25,d:v=>'Your first Strike each room deals '+pcs(v)+' more'}, a:null, r:{fx:'sk1',v:.5,d:v=>'Your first skill each room costs '+pcs(Math.min(1,v))+' less mana'}},
  thief:{w:{fx:'smana',v:2,d:v=>'Strike gives '+Math.round(v)+' more mana'}, a:{fx:'drain',v:.5,d:v=>'Mana thieves drain '+pcs(Math.min(1,v))+' less from you'}, r:{fx:'siphm',v:.1,d:v=>'Soul Siphon gives back '+pcs(v)+' of its mana'}},
  call:{w:{fx:'spk',v:.1,d:v=>'Failed raises leave a spirit '+pcs(v)+' more often'}, a:{st:'hp',v:1}, r:{st:'raise',v:1}},
  pack:{w:{fx:'pack',v:.02,d:v=>'Strike deals '+pcs(v)+' more for every minion standing (up to 5)'}, a:{fx:'packdr',v:.015,d:v=>'You take '+pcs(v)+' less damage for every minion standing (up to 5)'}, r:{st:'mpow',v:1}},
  bomb:{w:{fx:'burst',v:.1,d:v=>'A foe your Strike kills bursts for '+pcs(v)+' of the blow on every other foe'}, a:{fx:'bombdr',v:.3,d:v=>'Bombers\' bursts deal '+pcs(Math.min(.9,v))+' less to your army'}, r:{fx:'ce',v:.15,d:v=>'Corpse Explosion deals '+pcs(v)+' more'}},
  sapper:{w:{fx:'sap',v:1,d:v=>'Strike tears '+pcs(v)+' more off a foe\'s shield'}, a:{st:'ward',v:1}, r:{st:'atk',v:1}},
  skirm:{w:{fx:'low',v:.1,d:v=>'Strike deals '+pcs(v)+' more to foes below half HP'}, a:{st:'hp',v:1}, r:{st:'crit',v:1}},
  stance:{w:{fx:'big',v:.1,d:v=>'Strike deals '+pcs(v)+' more to elites and bosses'}, a:{fx:'brace',v:.1,d:v=>'Every other turn you take '+pcs(v)+' less damage'}, r:{st:'constitution',v:1}},
  hexer:{w:{fx:'hex',v:.1,d:v=>'Strike hexes its target '+pcs(Math.min(1,v))+' of the time'}, a:{st:'will',v:1}, r:{fx:'curse',v:1,d:v=>'Your curses last '+Math.max(1,Math.round(v))+' turn'+(Math.round(v)>1?'s':'')+' longer'}},
  marker:{w:{st:'crit',v:1}, a:null, r:{st:'mpow',v:1}},
  purify:{w:{fx:'kheal',v:.03,d:v=>'A foe your Strike kills heals you '+pcs(v)+' of your max HP'}, a:{st:'hp',v:1}, r:{st:'intelligence',v:1}},
  burrow:{w:{fx:'full',v:.1,d:v=>'Strike deals '+pcs(v)+' more to foes at full HP'}, a:{st:'hp',v:1}, r:{st:'mana',v:1}},
  thorns:{w:null, a:{fx:'reflect',v:.08,d:v=>'Blows on you reflect '+pcs(v)+' back'}, r:null},
  frenzy:{w:{fx:'fz',v:.05,d:v=>'Strike deals '+pcs(v)+' more for every foe fallen this room (up to 5)'}, a:null, r:{fx:'frz',v:1,d:v=>'Unholy Frenzy lasts '+Math.max(1,Math.round(v))+' turn'+(Math.round(v)>1?'s':'')+' longer'}},
  banner:{w:{st:'mpow',v:1}, a:{st:'hp',v:1}, r:{st:'mpow',v:2}}
};
const SOCK_BOSS={w:{fx:'echo',v:.1,d:v=>'Strike has a '+pcs(Math.min(1,v))+' chance to call the boss\'s echo: 60% of the blow again as shadow'}, a:{fx:'bdr',v:.05,d:v=>'You take '+pcs(v)+' less damage'}, r:{st:'mpow',v:2}};
const pcs=v=>(Math.round(v*1000)/10)+'%';
const spiritKey=(n,t)=>n+'|'+(t|0);
const spiritParse=k=>{ const i=String(k).lastIndexOf('|'); return i<0?null:{n:k.slice(0,i),t:+k.slice(i+1)||0}; };
const spiritBoss=n=>bossKind(n);
const spiritKit=n=>spiritBoss(n)?null:(KIT_OF[n]||null);
const spiritOk=n=>!!n&&(spiritBoss(n)||!!KIT_OF[n]);
const spiritName=n=>(spiritBoss(n)?'':'')+n;
const lanternCap=()=>LANTERN+(bl('altar')>=LANTERN_ALT_LV?LANTERN_ALT:0);
const spiritTier=r=>Math.max(0,Math.min(DUNGEONS.length-1,(r&&r.di)|0));
// ----- spirits from failed raises (tryRaise)
function spiritCh(c){ return Math.min(1,(c.boss?1:c.elite?SPIRIT_CH_ELITE:SPIRIT_CH)+soV('spk')); }
function spiritFrom(c){
  const r=S.run; if(!SPIRIT_ON||!r||!c||!spiritOk(c.base)) return false;
  if(Math.random()>=spiritCh(c)) return false;
  r.lantern=r.lantern||[];
  if(r.lantern.length>=lanternCap()){ r.events.push({m:c.name+'\'s spirit slips away: your lantern is full.',c:'bad'}); return false; }
  r.lantern.push(spiritKey(c.base,spiritTier(r))); tally('spirits'); if(c.boss) tally('bossSpirits');
  if(r.lantern.length>=LANTERN) tally('lanternFull',r.lantern.length===LANTERN?1:0);
  r.events.push({m:c.name+'\'s spirit drifts into your lantern ('+r.lantern.length+'/'+lanternCap()+').',c:'ok'}); return true;
}
// ----- banking at the end of a run (returnTown, siegeEnd)
function spiritBank(r,res){
  if(!SPIRIT_ON||!r) return ''; const out=[]; const fell=res==='fell';
  const L=r.lantern||[];
  if(L.length){ if(fell&&faithOf()!=='vesh') out.push('Your lantern went out when you fell: '+L.length+' spirit'+(L.length>1?'s':'')+' lost.');
    else { S.spirits=S.spirits||{}; for(const k of L) S.spirits[k]=(S.spirits[k]||0)+1; out.push(L.length+' spirit'+(L.length>1?'s':'')+' banked in the Spirit Ledger'+(fell?' (Vesh kept the lantern lit)':'')+'.'); } }
  r.lantern=[];
  const n=fell?0:(r.souls|0);
  if(n>0){ const b=(S.soulB|0)+n*(faithOf()==='choir'?2:1), e=Math.floor(b/ESS_SOULS); S.soulB=b%ESS_SOULS; if(!S.soulB) delete S.soulB;
    if(e>0){ S.essence=(S.essence||0)+e; tally('essence',e); } out.push(n+' unspent Soul'+(n>1?'s':'')+' banked'+(e>0?': +'+e+' Soul Essence':'')+' ('+(S.soulB|0)+'/'+ESS_SOULS+' toward the next).'); }
  return out.join(' ');
}
// ----- sockets
function soK(so){ if(!so) return 0; const t=Math.min(1,(so.t|0)/SO_TIER_TOP), m=masteryOf(so.n);
  return (.6+.4*t)*(m&&SO_MAST[m.id]||1)*(1+SO_EMP*Math.min(SO_EMP_MAX,so.emp|0)); }
const SO_SL={weapon:'w',armor:'a',relic:'r'};
function soPow(n,slot){ const s=SO_SL[slot]||slot; if(spiritBoss(n)) return SOCK_BOSS[s]||null; const k=KIT_OF[n]; return k&&SOCK[k]?SOCK[k][s]||null:null; }
function soStatVal(it,P,K){ const d=ITEM[it.id], m=(TM[d.set]||TM[0]||1); return Math.max(1,Math.round(ROLL_KEYS[P.st]*m*P.v*K)); }
function soStat(it,k){ if(!SPIRIT_ON||!it||!it.so) return 0; const d=ITEM[it.id]; if(!d) return 0; const P=soPow(it.so.n,d.slot); if(!P||P.st!==k) return 0; return soStatVal(it,P,soK(it.so)); }
function soDesc(it){ const d=ITEM[it.id], P=it.so&&soPow(it.so.n,d.slot); if(!P) return ''; const K=soK(it.so); return P.st?statTxt(P.st,soStatVal(it,P,K)):P.d(P.v*K); }
function soV(fx){   // the summed value of a socket rule across your worn gear
  if(!SPIRIT_ON||!S||!S.equip) return 0; let v=0;
  for(const sl of GEAR_SLOTS){ const it=S.equip[sl]; if(!it||!it.so||!ITEM[it.id]) continue; const P=soPow(it.so.n,ITEM[it.id].slot); if(P&&P.fx===fx) v+=P.v*soK(it.so); }
  return v;
}
const soStand=()=>Math.min(5,S.army.filter(m=>m.hp>0).length);
function soStrikeK(t){   // act('strike'): the socket's share of the blow
  if(!SPIRIT_ON||!S.run) return 1; const r=S.run; let k=1;
  if(!r.soA){ const a=soV('amb'); if(a){ k*=1+a; } r.soA=1; }
  k*=1+soV('pack')*soStand();
  k*=1+soV('fz')*Math.min(5,r.enemies.filter(e=>e.dead).length);
  if(t.boss||t.elite) k*=1+soV('big');
  if(t.hp<t.maxHp/2) k*=1+soV('low');
  if(t.hp>=t.maxHp) k*=1+soV('full');
  const sp=soV('sap'); if(sp&&t.shield>0) t.shield=Math.max(0,t.shield-Math.round(pAtk()*sp*.5));
  return k;
}
function soStrikeAfter(t,d){   // act('strike'), after the blow lands
  if(!SPIRIT_ON||!S.run) return; const P=S.player;
  { const m=Math.round(soV('smana')); if(m>0) P.mana=Math.min(pMana(),P.mana+m); }
  { const h=soV('hex'); if(h&&t.hp>0&&Math.random()<h&&addSt(t,'hexed',2)) log('The bound spirit hexes '+t.name+'.','ok'); }
  { const e=soV('echo'); if(e&&t.hp>0&&Math.random()<e){ const d2=Math.max(1,Math.round(d*.6)); hurtFoe(t,d2,'shad'); log('The boss in your gem echoes the blow for '+d2+'.','ok'); } }
  if(!(t.hp>0)){
    const b=soV('burst'); if(b){ const n=Math.max(1,Math.round(d*b)); for(const o of liveFoes()) if(o!==t) hurtFoe(o,n,'fire'); }
    const h=soV('kheal'); if(h) healAlly(P,Math.round(pMax()*h));
  }
}
function soRoom(r){   // spawnRoom: the first Strike and skill of the room, the shield-bearer's ward
  if(!SPIRIT_ON||!r) return; r.soA=0; r.soS=0; const w=soV('ward'); if(w){ const P=S.player; P.shield=Math.min(Math.round(pMax()*.6),(P.shield||0)+Math.round(pMax()*w)); }
}
const soSkK=()=>SPIRIT_ON&&S&&S.mode==='battle'&&S.run&&!S.run.soS?Math.max(0,1-soV('sk1')):1;   // skCost
function soDr(a,d){   // allyDr: blows on you and your army
  if(!SPIRIT_ON||!S||!S.equip) return d;
  if(a.id==='p'){ let k=1-Math.min(.5,soV('packdr')*(S.run?soStand():0))-soV('bdr'); if(S.run&&S.run.turn%2===0) k-=soV('brace'); return k<1?Math.max(1,Math.round(d*Math.max(.3,k))):d; }
  const g=soV('mguard'); return g?Math.max(1,Math.round(d*(1-Math.min(.5,g)))):d;
}
const soDrain=()=>1-Math.min(1,soV('drain'));
const soBomb=()=>1-Math.min(.9,soV('bombdr'));
const soCE=()=>1+soV('ce');
const soCurse=()=>{ const v=soV('curse'); return v?Math.max(1,Math.round(v)):0; };
const soFrenzy=()=>{ const v=soV('frz'); return v?Math.max(1,Math.round(v)):0; };
const soReflect=()=>soV('reflect');
const soSiph=()=>soV('siphm');
// ----- binding and empowering at the Altar (town)
const spiritHave=k=>(S.spirits&&S.spirits[k])|0;
function soBindWhy(k,it){
  if(!SPIRIT_ON) return 'Spirits are off.'; if(S.mode!=='town') return 'Only in town.'; if(!bl('altar')) return 'Build the Altar first.';
  if(!spiritHave(k)) return 'No such spirit in the Ledger.'; if(!it||!ITEM[it.id]) return 'No such item.';
  const p=spiritParse(k); if(!p||!soPow(p.n,ITEM[it.id].slot)) return 'This spirit has no power in that slot.';
  return '';
}
function soBind(k,u){
  const it=findItem(+u); if(soBindWhy(k,it)) return false; const p=spiritParse(k);
  S.spirits[k]--; if(S.spirits[k]<=0) delete S.spirits[k];
  const old=it.so; it.so={n:p.n,t:p.t,emp:0};
  tally('socketed'); if(spiritBoss(p.n)) tally('bossSocket'); else { const kit=KIT_OF[p.n]; if(!T_('soK_'+kit)) tally('soKitN'); tally('soK_'+kit); }
  notify(p.n+'\'s spirit is bound into '+ITEM[it.id].name+(old?' ('+old.n+'\'s spirit is gone)':'')+'.','ok'); return true;
}
const soEmpCost=it=>!it||!it.so||(it.so.emp|0)>=SO_EMP_MAX?null:3+2*(it.so.emp|0);
function soEmpower(u){
  const it=findItem(+u), c=soEmpCost(it); if(!SPIRIT_ON||S.mode!=='town'||c==null||(S.essence||0)<c) return false;
  S.essence-=c; it.so.emp=(it.so.emp|0)+1; tally('soEmp'); return true;
}
// ----- the save
function spiritFix(g){   // normalizeSave: only what the save has
  if('spirits' in g){ const o={}; if(g.spirits&&typeof g.spirits==='object') for(const k in g.spirits){ const p=spiritParse(k), n=Math.floor(+g.spirits[k]); if(p&&spiritOk(p.n)&&n>0){ const kk=spiritKey(p.n,p.t); o[kk]=(o[kk]||0)+n; } } g.spirits=o; }
  if('soulB' in g){ const b=Math.floor(+g.soulB); if(b>0&&b<ESS_SOULS) g.soulB=b; else delete g.soulB; }
  if('essence' in g){ const e=Math.floor(+g.essence); if(e>0) g.essence=e; else delete g.essence; }
  const fixIt=it=>{ if(!it||!('so' in it)) return; const s=it.so; if(!s||typeof s!=='object'||!spiritOk(s.n)) delete it.so; else it.so={n:s.n,t:Math.max(0,Math.min(DUNGEONS.length-1,s.t|0)),emp:Math.max(0,Math.min(SO_EMP_MAX,s.emp|0))}; };
  (g.inv||[]).forEach(fixIt); if(g.equip) for(const sl in g.equip) fixIt(g.equip[sl]);
  if(g.run&&'lantern' in g.run){ g.run.lantern=Array.isArray(g.run.lantern)?g.run.lantern.filter(k=>{ const p=spiritParse(k); return p&&spiritOk(p.n); }):[]; }
}
// ----- titles
[['sp_lantern','Lantern Bearer','Fill the Spirit Lantern in one run.',()=>T_('lanternFull')>=1,{raise:2},2],
 ['sp_king','King in a Gem','Bind a boss\'s spirit into a piece of gear.',()=>T_('bossSocket')>=1,{mpow:3},3],
 ['sp_hoard','Hoarder of Souls','Bank 300 Soul Essence.',()=>T_('essence')>=300,{mana:20},4],
 ['sp_sixteen','Bound Sixteen','Bind a spirit of every one of the sixteen kits.',()=>T_('soKitN')>=KIT_IDS.length,{mpow:5},5]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
