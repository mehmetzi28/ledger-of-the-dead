// ===== R27 PR A: the Bone Pit =====
// A pit where your minions fight other minions, opened by the Charnel Yard at level 2 or a first win over the rival. Once a
// day one bout (no watch): 1v1, 2v2 or 3v3, your fighters from the army or the Reserve at their real stats, against the next
// of thirty champions in five ranks (Bronze, Iron, Silver, Gold, Bone King). The hero does not fight: you pick a tactic
// before the bout (PIT_TAC). The bout resolves on its own, turn by turn, with its own seeded dice (trialRng: no Math.random,
// the same bout on a reload). Nothing shatters: the Pit is sport. A win moves you up the ladder and pays gold, Pit Tokens and
// Pit XP (the Reserve trains here); a loss pays a little XP. Tokens buy a trait reroll or a beaten champion's body.
let PIT_ON=true;   // the bots' off-switch ("off":["pit"])
const PIT_RANKS=['Bronze','Iron','Silver','Gold','Bone King'], PIT_K=[1,1.12,1.25,1.4,1.6], PIT_TURNS=30, PIT_XP_WIN=.15, PIT_XP_LOSS=.06, PIT_TOK=[2,3,4,6,10],
  PIT_GOLD=[60,140,300,600,1200], PIT_REROLL=5, PIT_BODY=15, PIT_YARD=2,
  PIT_BET_CAP=.1, PIT_HOUSE=.05, PIT_ODDS_N=16, PIT_CROWN=.1, PIT_VIL_ST=5, PIT_TOUR_DAY=23, PIT_TOUR_RANK=3, PIT_TOUR_TOK=30, PIT_TOUR_GOLD=2000;
const PIT_VIL={1:'mill',2:'grey',7:'aldric'};   // the villages' own champions: beating one fairly the first time, +5 standing
const PIT_TAC={
  none:{name:'No orders',d:'Your dead fight as they will.'},
  focus:{name:'Focus',d:'Every fighter but the menders strikes the weakest foe, 10% harder.'},
  guard:{name:'Hold the line',d:'Your vanguards take 25% less damage.'},
  mend:{name:'Keep them standing',d:'Your menders heal 50% more.'},
  fury:{name:'No quarter',d:'Your fighters deal 15% more and take 15% more.'}
};
// Thirty champions: name, team ([kind, trait]), the champion's level. Kinds are gate foes; stats are the kind's at that level
// times the rank's training (PIT_K). Theme traits act in the bout: stalwart (20% less damage), venom (+10% damage),
// thick (+25% HP), berserk (+25% damage below half HP), mending (heals itself 5% a turn).
const PIT_CHAMPS=[
  ['Old Gnasher',[['Tunnel Rat','venom']],3],['The Twins of the Ford',[['Grave Beetle','stalwart']],5],['A Greyhollow miner',[['Tannery Brute','thick']],7],
  ['Mother Mite',[['Marrow Mite','mending']],9],['Cutpurse Jory',[['Shiv Cutpurse','berserk']],11],['The Chandler\'s Boy',[['Tallow Chandler','venom']],13],
  ['Sister Ashes',[['Skeleton Guard','stalwart'],['Drowned Priest','mending']],15],['The Hound of Saint Aldric\'s',[['Crypt Ghoul','berserk']],17],['Tide and Tallow',[['Tide Acolyte',''],['Ash Husk','venom']],19],
  ['The Legion of Two',[['Crypt Legionnaire','stalwart'],['Crypt Legionnaire','thick']],21],['Brother Wight',[['Barrow Wight','venom'],['Barrow Thrall','']],23],['The Ember Pair',[['Ember Stalker','berserk'],['Cinder Weaver','']],25],
  ['The Choir Trio',[['Hollow Chorister','mending'],['Nave Stalker','venom'],['Stone Gargoyle','stalwart']],27],['Iron Matron',[['Cathedral Templar','thick'],['Glass Sentinel','']],29],['The Tooth Fairies',[['Tooth Collector','venom'],['Vestment Wraith','berserk']],31],
  ['The Orchard Watch',[['Thorn Troll','thick'],['Rust Knight','stalwart']],33],['Scarecrow Hollis',[['Iron Scarecrow','berserk'],['Fruit Reaver','venom']],35],['The Grove Pact',[['Grove Shepherd','mending'],['Orchard Marshal','stalwart'],['Sap Weaver','']],37],
  ['The Rival\'s Pet',[['Ember Stalker','berserk'],['Ash Husk','venom'],['Tooth Collector','']],40],['The Wyrmling',[['Stone Gargoyle','thick'],['Grove Shepherd','mending']],43],['The Crownless',[['Crownless Duelist','berserk'],['Ash Praetorian','stalwart'],['Whisper Choir','']],46],
  ['Pallbearers Three',[['Pallbearer','thick'],['Pallbearer','stalwart'],['Pallbearer','mending']],49],['The Herald\'s Court',[['Ember Herald','venom'],['Throne Guard','stalwart'],['Ash Revenant','berserk']],52],['Brimstone and Chain',[['Hollow Chorister','mending'],['Cathedral Templar','thick'],['Crownless Duelist','berserk']],55],
  ['The Eternal of the Pit',[['Ash Revenant','thick'],['Throne Guard','stalwart'],['Grove Shepherd','mending']],58],['The Grave-Queen',[['Stone Gargoyle','stalwart'],['Hollow Chorister','mending'],['Ember Stalker','venom']],61],['The Saint of Sand',[['Cathedral Templar','stalwart'],['Glass Sentinel','thick'],['Hollow Chorister','mending']],64],
  ['The Last Legion',[['Cathedral Templar','stalwart'],['Ash Praetorian','thick'],['Crownless Duelist','berserk']],67],['The Bone Queen',[['Pallbearer','thick'],['Whisper Choir','venom'],['Crownless Duelist','berserk']],70],['The Bone King',[['Throne Guard','thick'],['Ash Revenant','berserk'],['Grove Shepherd','mending']],74]
];
const PIT_TR={stalwart:'Stalwart',venom:'Venomous',thick:'Thick-boned',berserk:'Berserk',mending:'Self-mending'};
const pitRankOf=i=>Math.min(PIT_RANKS.length-1,Math.floor(i/6));
const pitSt=()=>{ S.pit=S.pit||{rank:0,tok:0}; return S.pit; };
const pitOpen=()=>PIT_ON&&!!S&&townOpen()&&(blRaw('yard')>=PIT_YARD||T_('rivalWins')>=1);
const pitNext=()=>pitSt().rank<PIT_CHAMPS.length?pitSt().rank:null;
const pitFoughtToday=()=>pitSt().day===S.day;
const pitPool=()=>S.army.concat(S.reserve||[]).filter(m=>!m.thrall&&!m.wall&&m.maxHp>0);
function pitKindInfo(n){ for(let g=0;g<DUNGEONS.length;g++){ const m=DUNGEONS[g].mobs.find(x=>x[0]===n); if(m) return {role:m[1],hf:m[2]||1,af:m[3]||1,rankI:Math.min(g,RK.length-1)}; } return {role:'vanguard',hf:1,af:1,rankI:0}; }
function pitChamp(i){   // the champion's fighters, fresh each bout
  const C=PIT_CHAMPS[i]; if(!C) return null; const k=PIT_K[pitRankOf(i)];
  return C[1].map(([n,tr],j)=>{ const I=pitKindInfo(n), s=mobStats(I.rankI,C[2],I.hf,I.af,false,false); const hp=Math.round(s.hp*k*(tr==='thick'?1.25:1));
    return {n:C[1].length>1?n:C[0],kind:n,role:I.role,hp,maxHp:hp,atk:Math.round(s.atk*k),tr,side:'f',j}; });
}
const pitSize=i=>PIT_CHAMPS[i]?PIT_CHAMPS[i][1].length:1;
function pitMine(uids){ return uids.map(u=>pitPool().find(m=>m.uid===u)).filter(Boolean).map((m,j)=>({n:m.nick,uid:m.uid,kind:m.kind,role:m.role,hp:m.maxHp,maxHp:m.maxHp,atk:Math.round(m.atk*godPitNamed(m)),tr:hasTrait(m,'stalwart')?'stalwart':hasTrait(m,'venom')?'venom':'',side:'p',j})).map((u,j)=>stPitTr(u,pitPool().find(m=>m.uid===u.uid))); }   /* a line's trait (game-story.js) */
// ----- the bout
function pitSim(mine,foes,tacs,seed,upto){   // tacs: one order, or one a turn (R39: the bout turn by turn; the last order holds); upto: stop after that turn
  const rnd=trialRng(seed,7), log=[], all=mine.concat(foes), alive=s=>all.filter(u=>u.side===s&&u.hp>0), tacAt=t=>Array.isArray(tacs)?(PIT_TAC[tacs[Math.min(t,tacs.length)-1]]?tacs[Math.min(t,tacs.length)-1]:'none'):tacs; let tac=tacAt(1);
  const hexd={};
  const tk=u=>u.trK||1, dmgK=(a,t)=>(a.side==='p'&&tac==='fury'?1.15:1)*(a.tr==='venom'?1+.1*tk(a):1)*(a.tr==='berserk'&&a.hp<a.maxHp/2?1+.25*tk(a):1)*(hexd[a.side+a.j]>0?.8:1);
  const takeK=t=>(t.tr==='stalwart'?1-.2*tk(t):1)*(t.side==='p'&&tac==='guard'&&t.role==='vanguard'?.75:1)*(t.side==='p'&&tac==='fury'?1.15:1);
  const lch=mkLeech(); let turn=1; const W=wxRule('pit')||{}, wx=!W.nowx, maxT=wx&&W.turns?W.turns:PIT_TURNS;   /* heat, storm; the Long Dark keeps the weather out (game-wx.js) */
  const stopT=upto>0?Math.min(maxT,upto):maxT;
  for(;turn<=stopT&&alive('p').length&&alive('f').length;turn++){ tac=tacAt(turn);
    if(wx&&W.storm&&turn%WX_STORM_EVERY===0){ const L=all.filter(u=>u.hp>0), u=L[Math.floor(rnd()*L.length)]; if(u){ const d=Math.max(1,Math.round(u.maxHp*WX_STORM)); u.hp=Math.max(1,u.hp-d); log.push([turn,'Lightning','hits',u.n,d]); } }
    for(const a of all){ if(a.hp<=0) continue; const foe=a.side==='p'?'f':'p', F=alive(foe), A=alive(a.side); if(!F.length) break;
      if(a.tr==='mending'&&a.hp<a.maxHp) a.hp=Math.min(a.maxHp,a.hp+Math.round(a.maxHp*.05*tk(a)));
      if(a.role==='mender'){ const w=A.slice().sort((x,y)=>x.hp/x.maxHp-y.hp/y.maxHp)[0]; if(w&&w.hp<w.maxHp){ const h=Math.round(a.atk*.9*(a.side==='p'&&tac==='mend'?1.5:1)); w.hp=Math.min(w.maxHp,w.hp+h); log.push([turn,a.n,'heals',w.n,h]); continue; } }
      const van=F.filter(u=>u.role==='vanguard');
      let t=(a.side==='p'&&tac==='focus')?F.slice().sort((x,y)=>x.hp-y.hp)[0]:a.role==='striker'||a.role==='reaper'?F.slice().sort((x,y)=>x.hp-y.hp)[0]:(van.length?van[0]:F[0]);
      if(van.length&&a.role!=='striker'&&a.role!=='reaper'&&!(a.side==='p'&&tac==='focus')) t=van[0];
      let d=a.atk*dmgK(a,t)*(a.role==='hexer'?.6:1)*(a.side==='p'&&tac==='focus'&&a.role!=='mender'?1.1:1);
      const crit=a.role==='striker'&&rnd()<.25; if(crit) d*=1.8; if(a.role==='reaper'&&t.hp<t.maxHp*.3) d*=2;
      d=Math.max(1,Math.round(d*takeK(t)*(.9+rnd()*.2))); t.hp=Math.max(0,t.hp-d); if(a.side==='p'&&lch) a.hp=Math.min(a.maxHp,a.hp+Math.round(d*lch));   /* a Blood Lord's fighters drink (game-marks.js) */ if(a.role==='hexer') hexd[t.side+t.j]=2;
      log.push([turn,a.n,crit?'crits':'hits',t.n,d]); if(t.hp<=0) log.push([turn,t.n,'falls']);
    }
    for(const k in hexd) if(hexd[k]>0) hexd[k]--;
  }
  const hpF=s=>{ const L=all.filter(u=>u.side===s); return L.reduce((a,u)=>a+Math.max(0,u.hp),0)/Math.max(1,L.reduce((a,u)=>a+u.maxHp,0)); };
  const won=alive('p').length>0&&(!alive('f').length||(wx&&!!W.turns&&turn>maxT&&hpF('p')>hpF('f')));   /* heat: decided on HP */
  return {won,turns:turn-1,log,mine,foes,done:!alive('p').length||!alive('f').length||turn>maxT};
}
function pitOpp(){   // today's opponent: a tournament match (PR B), a rematch (PR B), else the next champion of the ladder
  const P=pitSt(); const t=tourOpp(); if(t) return t;
  if(P.ch&&S.day>=P.ch.d&&S.day<P.ch.d+7&&PIT_CHAMPS[P.ch.i]) return {k:'rematch',i:P.ch.i};
  const sn=spkPitNemOpp(); if(sn) return sn;   /* a nemesis of the Pit calls you (game-spokes.js) */
  const i=pitNext(); return i==null?null:{k:'ladder',i};
}
const pitOppSize=o=>o&&(o.k==='tour'||o.k==='nem')?3:o?pitSize(o.i):1;
function pitWhy(uids){
  if(!PIT_ON) return 'off'; if(S.mode!=='town') return 'Only in town.'; if(!pitOpen()) return 'The Pit is closed.'; if(pitFoughtToday()) return 'One bout a day. Come back tomorrow.';
  const o=pitOpp(); if(!o) return 'You hold the Pit: every champion has fallen.';
  const n=pitOppSize(o); if(!Array.isArray(uids)||uids.length!==n||new Set(uids).size!==n) return 'Pick '+n+' fighter'+(n>1?'s':'')+'.';
  if(pitMine(uids).length!==n) return 'Pick fighters from your army or the Reserve.'; return '';
}
const pitBetMax=()=>Math.floor((S.gold||0)*PIT_BET_CAP);
function pitOdds(mine,foes,tac,salt){ let w=0; for(let j=0;j<PIT_ODDS_N;j++) if(pitSim(mine.map(u=>Object.assign({},u)),foes.map(u=>Object.assign({},u)),tac,dayHash(S.day,salt|0,j,0xbe7)).won) w++; return Math.max(.05,Math.min(.95,(w+.5)/(PIT_ODDS_N+1))); }   // honest odds: the same bout fought sixteen other ways
const pitPay=(bet,p)=>Math.round(bet*(1-godHouse())/p);   /* the Profane, rank 5 (game-pantheon.js) */
function pitFight(uids,tac,bet){
  if(pitWhy(uids)) return null; const P=pitSt(), o=pitOpp(), i=o.i; tac=Array.isArray(tac)?tac.map(k=>PIT_TAC[k]?k:'none'):PIT_TAC[tac]?tac:'none';
  bet=Math.max(0,Math.min(pitBetMax(),Math.floor(+bet||0)));
  const mine=pitMine(uids), foes=o.k==='nem'?spkPitNemFoes(o):pitChamp(i), sideN=spkPitSides(o,mine,foes);   /* the villages' champions, a nemesis of the Pit (game-spokes.js) */ if(P.crown) mine.forEach(u=>{ u.atk=Math.round(u.atk*(1+PIT_CROWN)); u.hp=u.maxHp=Math.round(u.maxHp*(1+PIT_CROWN)); });
  if(mkPitFear()!==1) foes.forEach(u=>{ u.atk=Math.max(1,Math.round(u.atk*mkPitFear())); });   /* Marked: they fear you (game-marks.js) */
  const odds=bet?pitOdds(mine,foes,tac,i):0;
  const res=pitSim(mine,foes,tac,dayHash(S.day,S.ngp|0,i,0x917));
  P.day=S.day; tally('pitBouts'); psPitFought(uids);   /* Pit Drills (game-purse.js) */ const rk=pitRankOf(i);
  const xp=(res.won?PIT_XP_WIN:PIT_XP_LOSS)*allyPitK(),   /* the ally spars (game-after.js) */ top=Math.max(1,...S.army.map(m=>m.lvl)); let ups=0;
  for(const u of uids){ const m=pitPool().find(x=>x.uid===u); if(!m) continue; let gain=Math.round(mneed(m.lvl)*xp); const cap=(S.reserve||[]).includes(m)?top:S.player.lvl+2; while(gain>0&&m.lvl<cap&&m.lvl<S.player.lvl+2){ const step=Math.min(gain,Math.max(1,mneed(m.lvl)-m.xp)); gain-=step; ups+=minionXp(m,step); } }
  let g=0, tk=0, note='';
  if(o.k==='ladder'){
    if(res.won){ P.rank=i+1; g=Math.round(PIT_GOLD[rk]*(1+i%6*.15)); tk=PIT_TOK[rk]; P.beat=(P.beat||[]).concat([i]); tally('pitWins'); if(i%6===5||i===PIT_CHAMPS.length-1) tally('pitRank'+rk);
      { const v=PIT_VIL[i]; if(v&&typeof VIL_ON!=='undefined'&&VIL_ON&&typeof stand==='function'&&S.vil&&S.vil[v]&&!(P.vb||[]).includes(i)){ stand(v,PIT_VIL_ST,'their champion beaten fairly in the Pit'); P.vb=(P.vb||[]).concat([i]); note=' '+VILLAGES[v].name+' respects a fair fight (+'+PIT_VIL_ST+')'+(psVillageChamp()?' and its people send two tokens.':'.'); } }
      if(i===PIT_CHAMPS.length-1&&!P.crown){ P.crown=1; note+=' The Crown of the Pit is yours.'; } }
    else tally('pitLosses');
  } else if(o.k==='nem'){ note=spkPitNemAfter(o,res.won); tally(res.won?'pitWins':'pitLosses'); if(res.won){ g=Math.round(PIT_GOLD[rk]*.5); } }
  else if(o.k==='rematch'){ delete P.ch; if(res.won){ g=Math.round(PIT_GOLD[rk]*.5); tk=PIT_TOK[rk]; tally('pitWins'); note=' The rematch is yours.'; } else { P.rank=Math.max(0,P.rank-1); tally('pitLosses'); note=' You lose the rematch and a step of the ladder.'; } }
  else { note=tourAfter(res.won); if(res.won) tally('pitWins'); else tally('pitLosses'); }
  note=[sideN,note,spkPitAfter(o,res,uids)].filter(Boolean).join(' '); stPitAfter(o,res,uids);   /* the fighters' stories (game-story.js) */
  mkPitScars(res,uids);   /* R44 */
  if(res.won){ if(res.mine.every(u=>u.hp>0)) deedAt('pit','clean'); if(wxIs('snow')||seasonNow()==='dark') deedAt('pit','cold'); if(res.mine.some(u=>u.tr==='venom')) deedAt('pit','venom'); if(uids.some(u=>named(pitPool().find(m=>m.uid===u)))) deedAt('pit','named'); }   /* the gods (game-pantheon.js) */
  let bw=0; if(bet){ if(res.won){ bw=pitPay(bet,odds)-bet; tally('betWins'); deedAt('pit','bet'); } else bw=-bet; S.gold+=bw; tally('bets'); }
  S.gold+=g; P.tok=(P.tok|0)+tk;
  P.last={i,k:o.k,won:res.won,turns:res.turns,tac,g,tk,ups,bet,bw,note:note.trim(),log:res.log.slice(-40),mine:res.mine.map(u=>[u.n,u.hp,u.maxHp]),foes:res.foes.map(u=>[u.n,u.hp,u.maxHp])};
  return P.last;
}
// ----- the token shop
function pitReroll(uid,ti){ const P=pitSt(), m=pitPool().find(x=>x.uid===uid); if(!PIT_ON||S.mode!=='town'||!m||(P.tok|0)<PIT_REROLL||!m.traits||!m.traits[ti]||m.traits[ti]==='commander') return false;
  const nt=rollTrait(m.traits); if(!nt) return false; m.traits[ti]=nt; P.tok-=PIT_REROLL; syncMinion(m); tally('pitRerolls'); return nt; }
const pitBodyWhy=i=>!PIT_ON?'off':S.mode!=='town'?'Only in town.':!(pitSt().beat||[]).includes(i)?'Beat this champion first.':(pitSt().bodies||[]).includes(i)?'Their body is already yours.':(pitSt().tok|0)<PIT_BODY?'It takes '+PIT_BODY+' tokens.':!reserveRoom()&&armyUsed()>=slots()?'Your army and the Reserve are full.':'';
function pitBody(i){   // the champion's best fighter joins you at the champion's level, an Elder of the Pit
  if(pitBodyWhy(i)) return null; const P=pitSt(), C=PIT_CHAMPS[i], f=pitChamp(i).sort((a,b)=>b.atk*2+b.maxHp/4-(a.atk*2+a.maxHp/4))[0], I=pitKindInfo(f.kind);
  const m={uid:++S.uid,armed:false,eq:null,nick:freeNick(),name:f.kind,kind:f.kind,role:I.role,rankI:I.rankI,lvl:Math.min(S.player.lvl+2,C[2]),xp:0,boss:false,elite:true,hf:I.hf,af:I.af,hp:1,maxHp:null,atk:0,stage:0,traits:[rollTrait([])],pit:i};
  m.lvl0=m.lvl; stAdd(m,'rp',C[0]); syncMinion(m); m.hp=m.maxHp; if(armyUsed()<slots()) S.army.push(m); else S.reserve.push(m);
  P.tok-=PIT_BODY; P.bodies=(P.bodies||[]).concat([i]); tally('pitBodies'); vowSpoke('raise');   /* Morrow's ten (game-pantheon.js) */ return m;
}
function pitFix(g){   // normalizeSave
  if(!('pit' in g)) return; const p=g.pit; if(!p||typeof p!=='object'){ delete g.pit; return; }
  const ix=a=>Array.isArray(a)?[...new Set(a.map(x=>x|0).filter(x=>x>=0&&x<PIT_CHAMPS.length))]:[];
  const o={rank:Math.max(0,Math.min(PIT_CHAMPS.length,p.rank|0)),tok:Math.max(0,p.tok|0)}; if(p.day!=null) o.day=p.day|0; const b=ix(p.beat), bo=ix(p.bodies).filter(i=>b.includes(i)); if(b.length) o.beat=b; if(bo.length) o.bodies=bo;
  if(p.last&&typeof p.last==='object'&&PIT_CHAMPS[p.last.i]) o.last=p.last;
  if(p.crown) o.crown=1; { const vb=ix(p.vb); if(vb.length) o.vb=vb; } if(p.exD!=null) o.exD=p.exD|0;
  if(p.ch&&PIT_CHAMPS[p.ch.i]) o.ch={d:p.ch.d|0,i:p.ch.i|0};
  pitStepFix(p,o);   /* R39 (game-fights.js) */ if(p.hfl) o.hfl=1; if(Array.isArray(p.du)) o.du=p.du; spkPitFix(p,o);   /* game-spokes.js */   /* the purse (game-purse.js) */
  if(p.tour&&Array.isArray(p.tour.b)&&[1,2,4,8].includes(p.tour.b.length)&&p.tour.b.every(x=>x===-1||PIT_CHAMPS[x])) o.tour={d:p.tour.d|0,b:p.tour.b.slice(),r:Math.max(0,Math.min(3,p.tour.r|0)),out:!!p.tour.out,won:!!p.tour.won};
  g.pit=o;
}
[['pit_bronze','Bronze of the Pit','Beat the six Bronze champions of the Bone Pit.',()=>T_('pitRank0')>=1,{mpow:2},1],
 ['pit_iron','Iron of the Pit','Beat the six Iron champions.',()=>T_('pitRank1')>=1,{mpow:2},2],
 ['pit_silver','Silver of the Pit','Beat the six Silver champions.',()=>T_('pitRank2')>=1,{mpow:3},3],
 ['pit_gold','Gold of the Pit','Beat the six Gold champions.',()=>T_('pitRank3')>=1,{mpow:3},4],
 ['pit_king','Bone King','Beat the Bone King in his own pit.',()=>T_('pitRank4')>=1,{mpow:4},5]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
// ===== R27 PR B: betting, rematches, the seasonal tournament, the Crown of the Pit =====
// Betting: up to 10% of your gold on your own bout, or on the day's exhibition between two champions; the odds are honest
// (the same bout fought sixteen other ways) and the house keeps 5%. Rematches: every seventh day the champion you beat last
// calls you back: win and they pay again; lose, decline or let the week pass and you drop a step. The tournament: on day
// 23 of every 25 (days 23-25), from Iron's third step up, an eight-team bracket of you and seven champions near your step,
// one 3v3 round a day: the winner takes 30 tokens, gold and the title. Beating the Bone King gives the Crown of the Pit:
// your fighters are 10% stronger in the Pit.
function pitDawn(){   // closeDay0: rematch calls and tournaments
  if(!PIT_ON||!S.pit||!pitOpen()) return ''; const P=S.pit; let m='';
  if(P.ch&&S.day>=P.ch.d+7){ delete P.ch; P.rank=Math.max(0,P.rank-1); tally('pitDeclined'); m='You never answered the rematch: a step down the Pit\'s ladder.'; }
  const sd=((S.day-1)%25)+1;
  if(sd===PIT_TOUR_DAY&&P.rank>=PIT_TOUR_RANK&&!(P.tour&&P.tour.d===S.day)){ P.tour=tourDraw(); m=(m?m+' ':'')+'The Pit\'s tournament begins today: eight teams, three days, 3v3.'; tally('tours'); }
  else if(P.tour&&S.day>P.tour.d+2) delete P.tour;
  if(!P.tour&&!P.ch&&S.day%7===0&&P.rank>0&&P.rank<PIT_CHAMPS.length){ P.ch={d:S.day,i:P.rank-1}; m=(m?m+' ':'')+PIT_CHAMPS[P.ch.i][0]+' calls you back to the Pit for a rematch this week.'; }
  return m;
}
function pitDecline(){ const P=pitSt(); if(S.mode!=='town'||!P.ch) return false; delete P.ch; P.rank=Math.max(0,P.rank-1); tally('pitDeclined'); return true; }
function tourDraw(){   // seven champions near your step, in seeded order; you take the first place
  const P=pitSt(), N=PIT_CHAMPS.length; let lo=Math.max(0,P.rank-4), hi=Math.min(N-1,lo+6); lo=Math.max(0,hi-6);
  const L=[]; for(let i=lo;i<=hi;i++) L.push(i); for(let i=L.length-1;i>0;i--){ const j=dayHash(S.day,i,0x70a)%(i+1); [L[i],L[j]]=[L[j],L[i]]; }
  return {d:S.day,b:[-1].concat(L.slice(0,7)),r:0,out:false,won:false};
}
function tourOpp(){ const P=S&&S.pit, T=P&&P.tour; if(!T||T.out||T.won||S.day!==T.d+T.r) return null; const i=T.b[T.b.indexOf(-1)^1]; return PIT_CHAMPS[i]?{k:'tour',i,r:T.r}:null; }
function tourAfter(won){   // your match is over: the other matches of the round, the bracket halves
  const T=pitSt().tour; if(!T) return ''; const b=T.b, next=[];
  for(let p=0;p<b.length;p+=2){ const a=b[p], c=b[p+1];
    if(a===-1||c===-1) next.push(won?-1:(a===-1?c:a));
    else { const res=pitSim(pitChamp(a).map(u=>Object.assign(u,{side:'p'})),pitChamp(c),'none',dayHash(S.day,a,c,0x70b)); next.push(res.won?a:c); } }
  T.b=next; T.r++;
  if(!won){ T.out=true; return 'You are out of the tournament.'; }
  if(next.length===1){ T.won=true; const P=pitSt(), tk=wxK('pit','tour',1), tt=Math.round(PIT_TOUR_TOK*tk); P.tok=(P.tok|0)+tt; const g=Math.round(PIT_TOUR_GOLD*(1+P.rank/10)*tk*mkTourGold()); mkRuneGift(null,'the tournament\'s prize',0x70);   /* Marked: the crowd's gold; a rune (game-marks.js) */ S.gold+=g; tally('tourWins'); return 'You win the tournament: +'+tt+' tokens, +'+g+' gold'+(tk>1?' (High Sun crowds)':'')+'.'+psTour()+spkTourDread(); }
  return 'Through to the '+(next.length===2?'final':'semi-final')+'.';
}
function pitExhibit(){ const a=dayHash(S.day,0xe7)%PIT_CHAMPS.length, b=(a+1+dayHash(S.day,0xe8)%(PIT_CHAMPS.length-1))%PIT_CHAMPS.length; return [Math.min(a,b),Math.max(a,b)]; }
function pitExOdds(){ const [a,b]=pitExhibit(); return pitOdds(pitChamp(a).map(u=>Object.assign(u,{side:'p'})),pitChamp(b),'none',a*31+b); }   // the chance the first team wins
function pitExBet(side,bet){
  const P=pitSt(); if(!PIT_ON||S.mode!=='town'||!pitOpen()||P.exD===S.day) return null; bet=Math.floor(+bet||0); if(bet<1||bet>pitBetMax()) return null;
  const [a,b]=pitExhibit(), p=pitExOdds(), res=pitSim(pitChamp(a).map(u=>Object.assign(u,{side:'p'})),pitChamp(b),'none',dayHash(S.day,a,b,0xe9)), win=(res.won?0:1)===(side|0);
  const q=side?1-p:p, d=win?pitPay(bet,q)-bet:-bet; S.gold+=d; P.exD=S.day; tally('bets'); if(win) tally('betWins');
  P.ex={a,b,side:side|0,won:res.won,bet,d}; return P.ex;
}
[['pit_tour','Tournament Champion','Win a tournament of the Bone Pit.',()=>T_('tourWins')>=1,{mpow:3},4],
 ['pit_house','House Edge','Win 20 bets in the Bone Pit.',()=>T_('betWins')>=20,{goldp:3},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
