// ===== R28: Scars, what death leaves on the hero =====
// When you fall, the killing blow's source may leave a scar (SCAR_CH, every time on a boss's first killing blow of that kind).
// Each scar is named after what caused it and has a bane and a boon, both shown at once. At most SCAR_MAX: a sixth waits
// (S.player.scarP) until you pick one to replace or let it fade. The Temple (or Morrow at rank 3) heals a scar for gold;
// the Apothecary deepens one with ten of its source's trophies (both sides +50%; free for the Choir); a deepened boss scar
// can be ritualized with that boss's heart (the bane is gone: a Mark of Survival). Every death goes into the death
// ledger (S.deaths, newest last, at most DEATH_N; older ones only counted in S.deathsOld). Milestones: 10 deaths open the
// deepening, 25 the ritual, 50 a permanent +2% max HP (Death Knows Your Name).
// Effects: [key, value, place]. Keys: the xb keys (hpp, manap, dmgp, drp, healp, xpp, goldp; percent), crit (crit damage,
// percent points), skd (skill damage %), sk1 (mana on the first skill of a room), siph (Siphon healing %), thorn (% of a
// blow reflected), slot (army slots), dotT (turns more on rot wounds on you), pay (siege pay %), r_<type> (your resistance
// %), d_<type> (your damage of a type %). Places: g0-g6 (that gate), tw (the Tower), siege, rift; none: everywhere.
let SCAR_ON=true;   // the bots' off-switch ("off":["scars"])
const SCAR_CH=.3, SCAR_MAX=5, SCAR_DEEP=1.5, SCAR_TRO=10, SCAR_HEAL_G=100, DEATH_N=200, SCAR_M_DEEP=10, SCAR_M_RIT=25, SCAR_M_NAME=50, SCAR_NAME_HP=2;
const SCARS={
  broken:     {name:'Broken',       from:'a crushing critical blow',     bane:[['drp',-4]],         boon:[['crit',15]]},
  battered:   {name:'Battered',     from:'a plain blow or a bleeding wound', bane:[['dmgp',-3]],     boon:[['hpp',5]]},
  rotted:     {name:'Rotted',       from:'rot',                          bane:[['dotT',1]],         boon:[['d_rot',10]]},
  frostbitten:{name:'Frostbitten',  from:'frost',                        bane:[['manap',-5]],       boon:[['r_frost',15]]},
  burned:     {name:'Burned',       from:'fire',                         bane:[['healp',-5]],       boon:[['r_fire',15]]},
  hollowed:   {name:'Hollowed',     from:'shadow',                       bane:[['siph',-10]],       boon:[['d_shad',10]]},
  gnawed:     {name:'Gnawed',       from:'The Rat King',      boss:'The Rat King',      g:0, bane:[['hpp',-5]],   boon:[['dmgp',10,'g0'],['r_rot',10]]},
  drowned:    {name:'Drowned',      from:'The Crypt Warden',  boss:'The Crypt Warden',  g:1, bane:[['manap',-5]], boon:[['dmgp',10,'g1'],['r_frost',10]]},
  seared:     {name:'Seared',       from:'The Ember Knight',  boss:'The Ember Knight',  g:2, bane:[['healp',-5]], boon:[['dmgp',10,'g2'],['r_fire',10]]},
  silenced:   {name:'Silenced',     from:'The Bishop of Teeth', boss:'The Bishop of Teeth', g:3, bane:[['sk1',2]], boon:[['skd',10]]},
  thorned:    {name:'Thorned',      from:'The Orchard Mother', boss:'The Orchard Mother', g:4, bane:[['hpp',-3]],  boon:[['thorn',5]]},
  decreed:    {name:'Decreed',      from:'The Pale Sovereign', boss:'The Pale Sovereign', g:5, bane:[['drp',-10,'g5']], boon:[['slot',1]]},
  unwritten:  {name:'Unwritten',    from:'The Hunger',        boss:'The Hunger',        g:6, bane:[['xpp',-5]],   boon:[['d_shad',10],['dmgp',10,'g6']]},
  plagued:    {name:'Plagued',      from:'The Plague Matriarch', boss:'The Plague Matriarch', g:0, bane:[['dotT',1]], boon:[['r_rot',20]]},
  tidemarked: {name:'Tide-marked',  from:'The Drowned Abbot', boss:'The Drowned Abbot', g:1, bane:[['hpp',-4]],   boon:[['manap',10]]},
  wyrmburned: {name:'Wyrm-burned',  from:'The Cinder Wyrm',   boss:'The Cinder Wyrm',   g:2, bane:[['r_frost',-10]], boon:[['d_fire',15]]},
  deafened:   {name:'Deafened',     from:'The Choir Eternal', boss:'The Choir Eternal', g:3, bane:[['skd',-5]],   boon:[['siph',15]]},
  rooted:     {name:'Rooted',       from:'The Rootking',      boss:'The Rootking',      g:4, bane:[['dmgp',-3]],  boon:[['healp',10]]},
  nameless:   {name:'Nameless',     from:'The Nameless Sovereign', boss:'The Nameless Sovereign', g:5, bane:[['goldp',-5]], boon:[['xpp',8]]},
  hellmarked: {name:'Hellmarked',   from:'the Hell Tower',    g:'t', bane:[['drp',-5,'tw']],    boon:[['goldp',15,'tw'],['dmgp',5,'tw']]},
  branded:    {name:'Branded',      from:'the Inquisition, on the walls', bane:[['drp',-5,'siege']], boon:[['pay',15]]},
  riftworn:   {name:'Riftworn',     from:'the Rift',                     bane:[['drp',-5,'rift']],  boon:[['goldp',15,'rift']]},
  bested:     {name:'Bested',       from:'the rival',                    bane:[['goldp',-5]],       boon:[['dmgp',4]]},
  hunted:     {name:'Hunted',       from:'a nemesis',                    bane:[['hpp',-3]],         boon:[['crit',10]]}
};
const SCAR_IDS=Object.keys(SCARS);
const SCAR_KEYN={hpp:'max HP',manap:'max mana',dmgp:'damage',drp:'damage reduction',healp:'healing received',xpp:'XP',goldp:'gold',crit:'crit damage',skd:'skill damage',sk1:'mana on your first skill each room',
  siph:'Siphon healing',thorn:'of each blow reflected',slot:'army slot',dotT:'turn on rot wounds you suffer',pay:'siege pay',r_frost:'frost resistance',r_fire:'fire resistance',r_rot:'rot resistance',r_shad:'shadow resistance',
  d_rot:'rot damage',d_shad:'shadow damage',d_fire:'fire damage',d_frost:'frost damage'};
const SCAR_PLACE={g0:'in the Rat Warren',g1:'in the Sunken Crypt',g2:'in the Ashen Barrow',g3:'in the Hollow Cathedral',g4:'in the Iron Orchard',g5:'in the Throne of Ash',g6:'in Vane Abbey',tw:'in the Hell Tower',siege:'in a siege',rift:'in the Rift'};
const scarsL=()=>(SCAR_ON&&S&&S.player&&Array.isArray(S.player.scars))?S.player.scars:[];
function scarHere(p){ if(!p) return true; const r=S&&S.run; if(!r) return false;
  if(p==='siege') return !!r.siege; if(p==='tw') return !!r.tw; if(p==='rift') return !!r.rift;
  return p[0]==='g'&&!r.siege&&!r.tw&&!r.rift&&!r.sv&&!r.trial&&(r.di|0)===+p.slice(1); }
const scarSide=(s,side)=>{ const D=SCARS[s.k]; if(!D||(side==='bane'&&(s.rit||s.av))) return [];   /* av: its nemesis slain (game-marks.js) */ const m=(s.deep?SCAR_DEEP:1)*wxK('scars','k',1);   /* rain: old wounds ache (game-wx.js) */
  return D[side].map(([k,v,p])=>{ let x=v*m; if(side==='bane'&&k==='drp'&&typeof formIs==='function'&&formIs('colossus')) x=Math.abs(x); return [k,k==='slot'||k==='dotT'||k==='sk1'?Math.round(x):x,p]; }); };   // the Bone Colossus turns armor banes into boons
function scarV(k){   // the sum of one effect over your scars, where you stand now
  if(!SCAR_ON||!S||!S.player) return 0; let v=0;
  for(const s of scarsL()) for(const side of ['bane','boon']) for(const [kk,x,p] of scarSide(s,side)) if(kk===k&&scarHere(p)) v+=x;
  if(k==='hpp'&&T_('deaths')>=SCAR_M_NAME) v+=SCAR_NAME_HP;   /* Death Knows Your Name */
  return v; }
const SCAR_XB=new Set(['hpp','manap','dmgp','drp','healp','xpp','goldp']);
const scarB=k=>SCAR_XB.has(k)?scarV(k):0;   // xb (only its own keys: G() reads xb too)
const scarRes=ty=>scarV('r_'+ty)/100;   // allyRes, for you
const scarDmg=ty=>1+scarV('d_'+ty)/100;   // typeDmg
const scarCrit=()=>scarV('crit')/100;   // your Strike's crit
const scarSkK=()=>1+scarV('skd')/100;   // skMul
const scarSk1=()=>SCAR_ON&&S&&S.mode==='battle'&&S.run&&!S.run.soS?scarV('sk1'):0;   // skCost: the room's first skill
const scarSiph=()=>1+scarV('siph')/100;   // Siphon's healing
const scarThorn=()=>scarV('thorn')/100;   // a foe's blow on you
const scarSlot=()=>scarV('slot');   // slots
const scarDotT=(u,k)=>u&&u.id==='p'&&(k==='poison'||k==='blight')?scarV('dotT'):0;   // addDot
const scarPay=()=>1+scarV('pay')/100;   // siegeGoldPay
function scarSrc(r){   // the scar the fall would leave: the killer, then the place, then the blow's type
  const fb=r.blow||r.felled||{}, e=fb.n?(r.enemies||[]).find(x=>x.name===fb.n):null;
  if(r.siege) return 'branded';
  if(e&&(e.boss||e.secret)){ const k=SCAR_IDS.find(i=>SCARS[i].boss&&SCARS[i].boss===(e.base||e.name)); if(k) return k; }
  if(e&&e.nem) return 'hunted'; if(e&&e.rival) return 'bested';
  if(r.tw) return 'hellmarked'; if(r.rift) return 'riftworn';
  const ty=fb.k==='dot'?(DOT_TYPE[fb.dot]||'phys'):(fb.ty||'phys');
  return ty==='rot'?'rotted':ty==='frost'?'frostbitten':ty==='fire'?'burned':ty==='shad'?'hollowed':fb.k==='crit'?'broken':'battered';
}
function scarFall(r){   // defeat: the death ledger, and maybe a scar
  if(!SCAR_ON||!r||!S.player) return null; const k=scarSrc(r), D=SCARS[k], fb=r.blow||r.felled||{}, P=S.player; if(!Array.isArray(P.scars)) delete P.scars;
  const first=!!D.boss&&!T_('scb_'+k), n=T_('deaths'), got=first||dayHash(S.day,n,r.room|0,0x5ca2)%1000<SCAR_CH*1000;
  let left='';
  if(got){ if(D.boss) tally('scb_'+k);
    const L=P.scars||[]; if(L.some(s=>s.k===k)) left='reopened';
    else if(L.length>=SCAR_MAX){ P.scarP={k,day:S.day}; left=k; }
    else { P.scars=L; P.scars.push(Object.assign({k,deep:0,rit:0,day:S.day},mkScarNem(r,k)||{})); left=k;   /* a nemesis's name (game-marks.js) */ tally('scars'); if(P.scars.length>=SCAR_MAX) tally('scar5'); } }
  const e={day:S.day,g:r.siege?-2:r.tw?-1:r.di|0,room:r.room|0,by:fb.n||(fb.k==='dot'?(DOTS[fb.dot]?DOTS[fb.dot].name:'A wound'):'Unknown'),b:fb.k==='dot'?'dot':fb.mv||fb.k||'hit'};
  if(r.tw) e.tw=r.tw; if(r.rift) e.rift=r.rift; if(left) e.sc=left;
  S.deaths=Array.isArray(S.deaths)?S.deaths:[]; S.deaths.push(e); if(S.deaths.length>DEATH_N){ S.deathsOld=(S.deathsOld|0)+S.deaths.length-DEATH_N; S.deaths.splice(0,S.deaths.length-DEATH_N); }
  if(left){ P.hp=Math.min(P.hp,pMax()); P.mana=Math.min(P.mana,pMana()); }   /* a new scar's bane can lower max HP or mana at once (the Dec 4 fuzz) */
  if(left&&left!=='reopened'){ r.scar=left; if(!P.scarP||P.scarP.k!==left) notify('The fall leaves a scar: '+D.name+' ('+scarLine({k:left},'bane')+'; '+scarLine({k:left},'boon')+').','bad'); else notify('The fall leaves a sixth scar, '+D.name+'. Choose one to replace or let it fade (Status).','bad'); }
  return e;
}
function scarLine(s,side){ const L=scarSide(Object.assign({deep:0,rit:0},s),side); if(!L.length) return side==='bane'?'no bane':'';
  return L.map(([k,v,p])=>{ const pct=!['slot','dotT','sk1'].includes(k), sg=v>0?'+':''; return k==='slot'?sg+v+' army slot'+(Math.abs(v)>1?'s':''):k==='dotT'?sg+v+' turn on rot wounds you suffer':k==='sk1'?sg+v+' mana on your first skill each room':sg+(Math.round(v*10)/10)+'% '+SCAR_KEYN[k]+(p?' '+SCAR_PLACE[p]:''); }).join(', '); }
function scarReplace(i){ const P=S.player, p=P&&P.scarP; if(!SCAR_ON||!p||S.mode==='battle') return false; i=i|0; if(!P.scars[i]) return false; P.scars[i]={k:p.k,deep:0,rit:0,day:p.day}; delete P.scarP; tally('scars'); P.hp=Math.min(P.hp,pMax()); P.mana=Math.min(P.mana,pMana()); return true; }
function scarFade(){ const P=S.player; if(!P||!P.scarP||S.mode==='battle') return false; delete P.scarP; return true; }
// ----- the Temple heals, the Apothecary deepens, a heart ritualizes
const scarHealG=()=>Math.round(SCAR_HEAL_G*S.player.lvl*(faithRank('hon')>=3?.5:1)*wxK('scars','heal',1));   /* Planting Day (game-wx.js) */   // Morrow's mercy: half
function scarHealWhy(i){ const s=scarsL()[i|0]; if(!s) return 'No such scar.'; if(S.mode!=='town') return 'Only in town.';
  if(!(bl('temple')>=1)&&!(faithRank('hon')>=3)) return 'The Temple (or Morrow at rank 3) heals scars.'; if(S.gold<scarHealG()) return 'Needs '+scarHealG()+' gold.'; return ''; }
function scarHeal(i){ if(scarHealWhy(i)) return false; S.gold-=scarHealG(); S.player.scars.splice(i|0,1); if(!S.player.scars.length) delete S.player.scars; tally('scarHeals'); return true; }
function scarTro(s){ const D=SCARS[s.k], g=D.g;   // the trophies a deepening may take: the source's gate, the Tower's, or any
  return Object.keys(S.trophies||{}).filter(k=>!k.startsWith('b:')&&TROPHY[k]&&S.trophies[k]>0&&(g==='t'?k.startsWith('t:'):g!=null?trophyGate(k)===g:true)).sort((a,b)=>TROPHY[a].value-TROPHY[b].value); }
const scarTroN=s=>scarTro(s).reduce((a,k)=>a+S.trophies[k],0);
const scarFreeDeep=()=>faithOf()==='choir';
function scarDeepWhy(i){ const s=scarsL()[i|0]; if(!s) return 'No such scar.'; if(S.mode!=='town') return 'Only in town.'; if(s.deep) return 'Already deepened.';
  if(T_('deaths')<SCAR_M_DEEP) return 'Opens at '+SCAR_M_DEEP+' deaths.'; if(!(bl('apoth')>=1)) return 'Needs the Apothecary.';
  if(!scarFreeDeep()&&scarTroN(s)<SCAR_TRO) return 'Needs '+SCAR_TRO+' trophies from '+(SCARS[s.k].g==='t'?'the Hell Tower':SCARS[s.k].g!=null?DUNGEONS[SCARS[s.k].g].name:'anywhere')+'.'; return ''; }
function scarDeep(i){ if(scarDeepWhy(i)) return false; const s=S.player.scars[i|0];
  if(!scarFreeDeep()){ let need=SCAR_TRO; for(const k of scarTro(s)){ const t=Math.min(S.trophies[k],need); S.trophies[k]-=t; need-=t; if(!S.trophies[k]) delete S.trophies[k]; if(!need) break; } }
  s.deep=1; tally('scarDeeps'); return true; }
const scarHeartK=s=>SCARS[s.k]&&SCARS[s.k].boss?'b:'+SCARS[s.k].boss:null;
const scarHeartN=s=>{ const k=scarHeartK(s); return k&&S.trophies?Math.max(0,(S.trophies[k]|0)-heartsKept(k)):0; };
function scarRitWhy(i){ const s=scarsL()[i|0]; if(!s) return 'No such scar.'; if(S.mode!=='town') return 'Only in town.'; if(!SCARS[s.k].boss) return 'Only a boss\'s scar.'; if(s.rit) return 'Already a Mark of Survival.';
  if(!s.deep) return 'Deepen it first.'; if(T_('deaths')<SCAR_M_RIT) return 'Opens at '+SCAR_M_RIT+' deaths.'; if(!scarHeartN(s)) return 'Needs a spare '+TROPHY[scarHeartK(s)].name+'.'; return ''; }
function scarRit(i){ if(scarRitWhy(i)) return false; const s=S.player.scars[i|0], k=scarHeartK(s); S.trophies[k]--; if(!S.trophies[k]) delete S.trophies[k]; s.rit=1; tally('scarRit'); return true; }
function scarRoom(r){ if(SCAR_ON&&r&&!r.tw&&!r.siege&&!r.rift&&!r.sv&&!r.trial&&(r.di|0)===5&&r.room===0&&!scarsL().length) tally('cleanThrone'); }   // spawnRoom: Clean Skin
function scarFix(g){   // normalizeSave
  const P=g.player; if(P){ if('scars' in P){ const seen=new Set(); const L=(Array.isArray(P.scars)?P.scars:[]).filter(s=>s&&SCARS[s.k]&&!seen.has(s.k)&&seen.add(s.k)).slice(0,SCAR_MAX).map(s=>{ const o={k:s.k,deep:s.deep?1:0,rit:s.rit&&s.deep&&SCARS[s.k].boss?1:0,day:s.day|0}; if(s.k==='hunted'&&Number.isInteger(s.nem)&&typeof s.nn==='string'){ o.nem=s.nem; o.nn=cleanText(s.nn).slice(0,40); if(s.av) o.av=1; } return keepOrder(s,o);   /* R44 */ }); if(L.length) P.scars=L; else delete P.scars; }
    if('scarP' in P){ if(P.scarP&&SCARS[P.scarP.k]&&!(P.scars||[]).some(s=>s.k===P.scarP.k)) P.scarP={k:P.scarP.k,day:P.scarP.day|0}; else delete P.scarP; } }
  if('deaths' in g){ const L=(Array.isArray(g.deaths)?g.deaths:[]).filter(e=>e&&typeof e==='object'&&isFinite(e.day)).map(e=>{ const o={day:e.day|0,g:e.g|0,room:Math.max(0,e.room|0),by:String(e.by||'Unknown').slice(0,60),b:String(e.b||'hit').slice(0,20)}; if(e.tw) o.tw=e.tw|0; if(e.rift) o.rift=e.rift|0; if(e.sc&&(SCARS[e.sc]||e.sc==='reopened')) o.sc=e.sc; return o; });
    if(L.length>DEATH_N){ g.deathsOld=(g.deathsOld|0)+L.length-DEATH_N; L.splice(0,L.length-DEATH_N); } if(L.length) g.deaths=L; else delete g.deaths; }
  if('deathsOld' in g){ g.deathsOld=Math.max(0,g.deathsOld|0); if(!g.deathsOld) delete g.deathsOld; }
}
const deathWhere=e=>e.g===-2?'A siege':e.g===-1?'Hell Tower, floor '+(e.tw||1):e.rift?'The Rift, depth '+e.rift:(DUNGEONS[e.g]?DUNGEONS[e.g].name:'A gate')+', room '+(e.room+1);
[['sc_scarred','Scarred','Carry your first scar.',()=>T_('scars')>=1,{hpp:1},1],
 ['sc_five','Five Scars','Carry five scars at once.',()=>T_('scar5')>=1,{drp:1},3],
 ['sc_mark','Mark of Survival','Ritualize a boss\'s scar with its heart.',()=>T_('scarRit')>=1,{hpp:2},4],
 ['sc_hard','Hard to Kill','Fall fifty times and keep going.',()=>T_('deaths')>=SCAR_M_NAME,{hpp:2},3],
 ['sc_clean','Clean Skin','Enter the Throne of Ash with no scars.',()=>T_('cleanThrone')>=1,{dmgp:2},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
