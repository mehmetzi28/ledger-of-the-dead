let CR_DAWN=null;   // the night's crypt raid, told at dawn (closeDay0)
// ===== R29: the crypt beneath, tomb robbers and a dungeon to defend =====
// Under the town, the Crypt building's deeper levels: a chain of rooms you lay out (S.crypt.rooms, the last always the
// treasure room), up to 3 + the Crypt's level (8 at level 5). Each room has a type (CR_ROOM), up to three posted Reserve
// minions (m.post = the room's index) and up to two traps (CR_TRAP). Every 5-8 days (sooner at high dread) tomb robbers come
// at night, never on a siege night (endDay runs a siege first and the raid waits for the next quiet night). The raid
// resolves on its own, room by room (crSim, seeded dice: trialRng, no Math.random): traps fire as the band enters, the posts
// fight, the intruders' wounds carry from room to room. If any reach the treasure room they take its share of your gold
// (S.crypt.share, 5-15%) and break a trap; if all fall the house keeps their gold, a piece of gear, their trophies, and
// one body may rise (+10%: they died in your house). Posted minions never shatter (home ground) but a fallen one is out for
// a day (m.crOut). PR B: templars (an exorcist silences the spirit shrine), the rival's thieves (they steal a body, not
// gold), delver heroes (a named party of four: delver trophies and a fine piece of gear), standing watch (spend a watch:
// the hero fights in the treasure room) and the replay of the night.
let CRYPT_ON=true;   // the bots' off-switch ("off":["crypt"])
const CR_MAX=8, CR_POST=3, CR_TRAPS=2, CR_ROOM_G=2000, CR_RETYPE=500, CR_TURNS=20, CR_GAP=[5,8], CR_SHARES=[.05,.1,.15], CR_LOG=6, CR_RISE=.6, CR_HALL=.1, CR_WORKS=.25,
  CR_SHRINE=.05, CR_SHRINE_MAX=6, CR_LOST=.25, CR_XP=.08, CR_DELVER_G=50000, CR_WATCH_ATK=1.5;
const CR_ROOM={
  hall:  {name:'Ossuary hall',  d:'Posted minions have +10% HP.'},
  stair: {name:'Narrow stair',  d:'Intruders fight one at a time.'},
  vault: {name:'Flooded vault', d:'Intruders are slowed: your posts act first.'},
  maze:  {name:'Bone maze',     d:'Each turn an intruder may get lost (25%): it skips the room but reaches the next with a wound.'},
  shrine:{name:'Spirit shrine', d:'The spirits you have banked haunt it: intruders lose 5% of their HP per kind (at most 30%).'},
  works: {name:'Workshop floor',d:'A construct posted here fights 25% stronger.'},
  treasure:{name:'Treasure room',d:'The end of the crypt. It holds your share of gold; what intruders steal comes from here.'}
};
const CR_TYPES=['hall','stair','vault','maze','shrine','works'];
const CR_TRAP={
  spikes:{name:'Pit of spikes',     g:300,  d:0,  desc:'15% of max HP to the first intruder.'},
  gas:   {name:'Grave-gas',          g:600,  d:0,  desc:'Poisons every intruder for 3 turns (4% of max HP a turn).'},
  snare: {name:'Bone snare',         g:500,  d:0,  desc:'Roots the strongest intruder for 2 turns.'},
  ceiling:{name:'Collapsing ceiling',g:800,  d:5,  desc:'25% of max HP to every intruder in the room, once: then it is gone.'},
  mirror:{name:'Mirror of Names',    g:2000, d:20, desc:'The strongest intruder fights for you for one turn.'}
};
// Bands: [name, kind of body, role, the intruder's title]; power is their strength against your gate level
const CR_BAND={
  robbers:{name:'Grave robbers',  pow:.8,  who:[['Grave Robber','Shiv Cutpurse','striker'],['Grave Robber','Shiv Cutpurse','striker'],['Digger','Tannery Brute','vanguard']]},
  hunters:{name:'Relic hunters',  pow:.95, who:[['Scholar','Court Astrologer','hexer'],['Sellsword','Crownless Duelist','striker'],['Sellsword','Rust Knight','striker'],['Lockbreaker','Warren Bandit','striker',1]]},
  templars:{name:'Templar delvers',pow:1.05,who:[['Templar','Cathedral Templar','vanguard'],['Templar','Cathedral Templar','vanguard'],['Exorcist','Hollow Chorister','mender',0,1],['Crusader','Rust Knight','striker']]},
  thieves:{name:'The rival\'s thieves',pow:.95,who:[['Body-thief','Ash Revenant','striker'],['Body-thief','Ash Revenant','striker'],['Cutthroat','Crownless Duelist','striker',1]]},
  delvers:{name:'Delver heroes',  pow:1.35,who:[['Paladin','Throne Guard','vanguard'],['Ranger','Fruit Reaver','striker'],['Priest','Pallbearer','mender'],['Rogue','Crownless Duelist','striker',1]]}
};
let CR_POW=1.3;   /* let: R39's tuning probe sets it */   /* R41 (2026-12-04): 1.2->1.3, repelled 86/90% -> 84-86% (full, 40 bots, both seeds). R39 (2026-12-04): with the posts' initiative, 12-bot probes repelled 85% and 88% of raids at 1.2. R31 (2026-12-03): every band's strength, on top of its own pow. The full bot repelled 87-88% of raids at 1, 86% at 1.15 and 1.35, 79-81% at 1.7 (the spec aims at 80-85%) */
const CR_DELVERS=['Ser Aldous Vane','Mira of the Long Road','Brother Tamsin','Quick Hal','Dame Elsbet','Corwin Ashgrove','Sister Maud','Jory Lightfingers','Ser Edric the Bold','Wren of Greyhollow','Father Odo','Nell Two-Knives'];
const cryptOpen=()=>CRYPT_ON&&!!S&&townOpen()&&bl('crypt')>=1;
const crSt=()=>{ if(!S.crypt) S.crypt={rooms:[{t:'treasure',tr:[]}],share:.1,next:S.day+CR_GAP[1]}; return S.crypt; };
const crGet=()=>S.crypt||{rooms:[{t:'treasure',tr:[]}],share:.1,next:S.day+CR_GAP[1]};   // read only: the page never makes the crypt
const cryptCap=()=>Math.min(CR_MAX,3+bl('crypt'));
const crRoomG=()=>CR_ROOM_G*crGet().rooms.length;   // the second room 2,000, the eighth 14,000
const crPosts=i=>(S.reserve||[]).filter(m=>m.post===i&&S.crypt);
const crPostable=m=>!!m&&!m.thrall&&!m.wall&&(S.reserve||[]).includes(m);
function crAddWhy(t){ if(!cryptOpen()) return 'Needs the Crypt.'; if(S.mode!=='town') return 'Only in town.'; if(!CR_ROOM[t]||t==='treasure') return 'No such room.'; if(crGet().rooms.length>=cryptCap()) return 'The crypt holds '+cryptCap()+' rooms at this Crypt level.';
  if(t==='shrine'&&!(typeof SPIRIT_ON!=='undefined'&&SPIRIT_ON)) return 'Needs the spirits.'; if(t==='works'&&!(typeof CONS_ON!=='undefined'&&CONS_ON)) return 'Needs the constructs.'; if(S.gold<crRoomG()) return 'Needs '+crRoomG()+' gold.'; return ''; }
function crAdd(t){ if(crAddWhy(t)) return false; const C=crSt(), ti=C.rooms.length-1; S.gold-=crRoomG(); for(const m of S.reserve||[]) if(m.post===ti) m.post=ti+1;   /* the treasure room's posts move with it */
  C.rooms.splice(ti,0,{t,tr:[]}); tally('cryptRooms'); if(C.rooms.length>=CR_MAX) tally('crypt8'); return true; }
function crRetype(i,t){ const C=crSt(), R=C.rooms[i|0]; if(!cryptOpen()||S.mode!=='town'||!R||R.t==='treasure'||!CR_TYPES.includes(t)||R.t===t||S.gold<CR_RETYPE) return false; if(t==='shrine'&&!(typeof SPIRIT_ON!=='undefined'&&SPIRIT_ON)) return false; if(t==='works'&&!(typeof CONS_ON!=='undefined'&&CONS_ON)) return false; S.gold-=CR_RETYPE; R.t=t; return true; }
function crPost(uid,i){ const C=crSt(), m=(S.reserve||[]).find(x=>x.uid===uid); if(!cryptOpen()||S.mode!=='town'||!crPostable(m)) return false;
  if(i==null||i<0){ delete m.post; return true; } i=i|0; if(!C.rooms[i]||crPosts(i).filter(x=>x!==m).length>=CR_POST) return false; m.post=i; return true; }
function crTrapWhy(i,k){ const C=crGet(), R=C.rooms[i|0], T=CR_TRAP[k]; if(!cryptOpen()) return 'Needs the Crypt.'; if(S.mode!=='town') return 'Only in town.'; if(!R||!T) return 'No such trap.'; if(R.tr.length>=CR_TRAPS) return 'Two traps a room.';
  if(R.tr.includes(k)) return 'Already set here.'; if(S.gold<crTrapG(T)) return 'Needs '+crTrapG(T)+' gold.'; if(T.d&&(S.dust||0)<T.d) return 'Needs '+T.d+' bone dust.'; return ''; }
function crTrap(i,k){ if(crTrapWhy(i,k)) return false; const T=CR_TRAP[k]; S.gold-=crTrapG(T); if(T.d) S.dust-=T.d; crSt().rooms[i|0].tr.push(k); tally('cryptTraps'); if(k==='mirror') tally('crMirror'); return true; }
function crUntrap(i,k){ const R=crSt().rooms[i|0]; if(!R||S.mode!=='town') return false; const j=R.tr.indexOf(k); if(j<0) return false; R.tr.splice(j,1); return true; }
function crShare(v){ if(!CR_SHARES.includes(+v)||S.mode!=='town') return false; crSt().share=+v; return true; }
function crDefault(){   // the default layout: rooms you can afford, posts by role, spikes and gas
  if(!cryptOpen()||S.mode!=='town') return false; const C=crSt(), want=['stair','hall','vault','maze','hall','stair','vault'];
  while(C.rooms.length<cryptCap()&&S.gold>crRoomG()*3){ if(!crAdd(want[C.rooms.length-1]||'hall')) break; }
  crAutoPost(); return true; }
function crAutoPost(){   // vanguards to the stairs and vaults, menders to the halls, the rest by strength from the treasure room out
  if(!cryptOpen()) return; const C=crSt(), pool=(S.reserve||[]).filter(m=>crPostable(m)).sort((a,b)=>mPower(b)-mPower(a)); pool.forEach(m=>{ delete m.post; });
  const fit=(m,t)=>t==='stair'||t==='vault'?(m.role==='vanguard'?2:1):t==='hall'?(m.role==='mender'?2:1):t==='works'?(m.cons?3:1):1;
  for(let i=C.rooms.length-1;i>=0;i--){ const t=C.rooms[i].t; for(let k=0;k<CR_POST;k++){ const j=pool.map((m,x)=>[x,fit(m,t)*1000+mPower(m)]).sort((a,b)=>b[1]-a[1])[0]; if(!j) break; pool[j[0]].post=i; pool.splice(j[0],1); } } }
// ----- who comes, and when
function crBandsOpen(){ const C=crGet(), L=['robbers']; if(C.rooms.length>=3) L.push('hunters');
  if(siegeOpen()&&siegeTier()>=2) L.push('templars'); if((S.rival&&S.rival.arc&&(S.rival.arc.ch|0)>=2&&!S.rival.arc.end)||succThieves()) L.push('thieves');   /* the Successor's thieves (game-after.js) */
  if(S.gold>=CR_DELVER_G&&dreadBand().id!=='terror') L.push('delvers'); if(spkVbOpen(S.day)) L.push('village');   /* a village that fears you (game-spokes.js) */ return L; }   // Terror: nobody dares delve
function crBand(day){ const L=crBandsOpen(); if(L.includes('delvers')&&dayHash(day,0xde1)%3===0) return 'delvers'; return L[dayHash(day,0xba4)%L.length]; }
const crGap=()=>{ const b=dreadBand().id, g=b==='afraid'||b==='terror'?[4,6]:CR_GAP, x=wxK('crypt','gap',0)+mkCryptGap();   /* Hungering (game-marks.js) */ return x?g.map(v=>Math.max(1,v+x)):g; };   /* Thaw: a day sooner (game-wx.js) */
const crTrapG=T=>Math.round(T.g*wxK('crypt','trap',1));   /* Thaw: traps 20% cheaper (game-wx.js) */
const crTonight=()=>cryptOpen()&&!!S.crypt&&S.day>=S.crypt.next;
function crParty(band,day){   // the intruders, fresh: stats at your gate's rank and your level
  const B=CR_BAND[band], rk=topGate(), lv=S.player.lvl, nm=band==='delvers'?CR_DELVERS.slice():null;
  const who=band==='robbers'&&allyGuard()?B.who.slice(1):B.who;   /* the ally's thieves guard: a robber fewer (game-after.js) */
  return who.map(([title,kind,role,lock,exo],j)=>{ const I=pitKindInfo(kind), s=mobStats(rk,lv,I.hf,I.af,false,band==='delvers'); const hp=Math.round(s.hp*B.pow*CR_POW*(role==='vanguard'?1.2:1));
    let n=title; if(nm){ const x=dayHash(day,j,0xd31)%nm.length; n=nm.splice(x,1)[0]+' the '+title; }
    const u={n,kind,role,hp,maxHp:hp,atk:Math.round(s.atk*B.pow*CR_POW),side:'f',j,lvl:lv}; if(lock) u.lock=1; if(exo) u.exo=1; return u; }); }
// ----- the night
function crSim(rooms,party,watch,seed){   // room by room; returns {won (you held), lines, fallen (intruders), out (your posts that fell), room (where it ended)}
  const rnd=trialRng(seed,9), lines=[], out=[], fallen=[], ks={}, shrineK=typeof SPIRIT_ON!=='undefined'&&SPIRIT_ON?Math.min(CR_SHRINE_MAX,new Set(Object.keys(S.spirits||{}).filter(k=>S.spirits[k]>0).map(k=>k.split('|')[0])).size):0;
  const alive=()=>party.filter(u=>u.hp>0&&!u.gone); let ri=0; const broke=[], W=wxRule('crypt')||{}, tK=(W.trapK||1)*mkTrapK();   /* a Lich's stone (game-marks.js) */   /* fog and rain on the crypt (game-wx.js) */
  for(;ri<rooms.length&&alive().length;ri++){
    const R=rooms[ri], RN=CR_ROOM[R.t].name; party.forEach(u=>{ delete u.gone; delete u.root; delete u.pois; delete u.mir; });
    const posts=R.posts.map((m,j)=>{ const fk=stFamK(R.posts,m); let hp=m.maxHp*(R.t==='hall'?1+CR_HALL:1)*fk, atk=m.atk*fk;   /* a family guards its tomb (game-story.js) */ if(R.t==='works'&&m.cons){ hp*=1+CR_WORKS; atk*=1+CR_WORKS; } return {n:m.nick,uid:m.uid,role:m.role,hp:Math.round(hp),maxHp:Math.round(hp),atk:Math.round(atk),side:'p',j,lvl:m.lvl|0}; });
    if(ri===rooms.length-1&&watch) posts.push({n:'You',hero:1,role:'vanguard',hp:pMax(),maxHp:pMax(),atk:Math.round(pAtk()*CR_WATCH_ATK),side:'p',j:9});
    lines.push([ri,RN+': '+alive().length+' intruder'+(alive().length>1?'s':'')+' enter'+(alive().length>1?'':'s')+(posts.length?', '+posts.length+' to meet them.':', and no one stands here.')]);
    // traps, unless a lockbreaker disarms the first
    let traps=R.tr.slice(); const lk=alive().find(u=>u.lock); if(lk&&traps.length){ const k=traps.shift(); lines.push([ri,lk.n+' disarms the '+CR_TRAP[k].name+'.']); }
    for(const k of traps){ const A=alive(); if(!A.length) break; const big=A.slice().sort((a,b)=>b.atk*2+b.hp/4-(a.atk*2+a.hp/4))[0];
      if(k==='spikes'){ const d=Math.round(A[0].maxHp*.15*tK); A[0].hp=Math.max(0,A[0].hp-d); lines.push([ri,'The '+CR_TRAP[k].name+' takes '+A[0].n+' for '+d+'.']); }
      else if(k==='ceiling'){ A.forEach(u=>{ u.hp=Math.max(0,u.hp-Math.round(u.maxHp*.25*tK)); }); broke.push([ri,k]); lines.push([ri,'The ceiling comes down on them.']); }
      else if(k==='gas'){ A.forEach(u=>{ u.pois=3; }); lines.push([ri,'Grave-gas fills the room.']); }
      else if(k==='snare'){ big.root=2; lines.push([ri,'A bone snare roots '+big.n+'.']); }
      else if(k==='mirror'){ big.mir=1; lines.push([ri,'The Mirror of Names turns '+big.n+' against its own.']); }
      for(const u of A) if(u.hp<=0&&!fallen.includes(u)){ fallen.push(u); lines.push([ri,u.n+' falls.']); } }
    if(psDvTrap()&&traps.some(k=>k==='spikes'||k==='ceiling')){ const A=alive(); for(const k of traps){ if(k==='spikes'&&A[0]) A[0].hp=Math.max(0,A[0].hp-Math.round(A[0].maxHp*.15*psDvTrap())); if(k==='ceiling') A.forEach(u=>{ u.hp=Math.max(0,u.hp-Math.round(u.maxHp*.25*psDvTrap())); }); }   /* the Delver pieces: the traps fire again at half */
      lines.push([ri,'The traps catch them a second time.']); for(const u of A) if(u.hp<=0&&!fallen.includes(u)){ fallen.push(u); lines.push([ri,u.n+' falls.']); } }
    if(R.t==='shrine'&&shrineK){ const ex=alive().some(u=>u.exo); if(ex) lines.push([ri,'An exorcist silences the shrine.']); else { alive().forEach(u=>{ u.hp=Math.max(1,u.hp-Math.round(u.hp*CR_SHRINE*shrineK)); }); lines.push([ri,'The shrine\'s spirits haunt them ('+shrineK+' kinds).']); } }
    if(!posts.length) continue;
    const vault=R.t==='vault', stair=R.t==='stair'; if(vault&&godVaultFreeze()){ const f0=alive()[0]; if(f0){ f0.root=Math.max(f0.root|0,1); lines.push([ri,'Vesh\'s frost takes '+f0.n+' in the vault.']); } }   /* Vesh, rank 3 (game-pantheon.js) */
    for(let turn=1;turn<=CR_TURNS;turn++){
      const P=posts.filter(u=>u.hp>0), F=alive(); if(!P.length||!F.length) break;
      if(R.t==='maze') for(const u of F){ if(rnd()<CR_LOST){ u.gone=1; u.hp=Math.max(1,u.hp-Math.round(u.maxHp*.1)); lines.push([ri,u.n+' gets lost in the maze.']); } }
      const order=crInit(R,posts,party)?posts.concat(party):party.concat(posts);   /* initiative (game-fights.js) */
      for(const a of order){ if(a.hp<=0||a.gone) continue; const foeSide=a.side==='p'?'f':'p';
        if(turn===1&&((W.blind&&!vault&&a.side==='p'&&!a.hero)||(W.flood&&vault&&a.side==='f'))) continue;   /* fog: the posts don't see them come; rain: the flooded vault holds them */
        let T=foeSide==='f'?alive():posts.filter(u=>u.hp>0); if(foeSide==='f'&&stair) T=T.slice(0,1); if(a.side==='f'&&a.mir&&turn===1){ T=alive().filter(u=>u!==a); }
        if(!T.length) continue; if(a.root>0){ a.root--; continue; }
        if(a.role==='mender'){ const own=(a.side==='p'?posts:alive()).filter(u=>u.hp>0), w=own.sort((x,y)=>x.hp/x.maxHp-y.hp/y.maxHp)[0]; if(w&&w.hp<w.maxHp*.8){ w.hp=Math.min(w.maxHp,w.hp+Math.round(a.atk*.9)); continue; } }
        const van=T.filter(u=>u.role==='vanguard'); let t=a.role==='striker'||a.role==='reaper'?T.slice().sort((x,y)=>x.hp-y.hp)[0]:(van[0]||T[0]);
        let d=a.atk*(a.role==='hexer'?.6:1); if(a.role==='striker'&&rnd()<.25) d*=1.8; if(a.role==='reaper'&&t.hp<t.maxHp*.3) d*=2; d=Math.max(1,Math.round(d*(.9+rnd()*.2)));
        t.hp=Math.max(0,t.hp-d); spkWind(t,ri,lines); if(t.hp<=0){ if(t.side==='f'){ fallen.push(t); lines.push([ri,t.n+' falls.']); if(a.uid!=null) ks[a.uid]=(ks[a.uid]|0)+1; } else { out.push(t.uid); lines.push([ri,t.n+(t.hero?' are':' is')+' down.']); } }
        if(!alive().length) break; }
      for(const u of alive()) if(u.pois>0){ u.pois--; u.hp=Math.max(0,u.hp-Math.round(u.maxHp*.04)); if(u.hp<=0){ fallen.push(u); lines.push([ri,u.n+' succumbs to the gas.']); } }
    }
    if(alive().length&&posts.some(u=>u.hp>0)) lines.push([ri,'They push past your posts.']);
  }
  const won=!party.some(u=>u.hp>0);
  return {won,lines,fallen,out,room:Math.min(ri,rooms.length-1),broke,ks};
}
function cryptNight(){   // endDay, on a night with no siege: the band comes if it is due
  if(!crTonight()) return null; const C=S.crypt, day=S.day, band=crBand(day), vb=band==='village'?spkVbOpen(day):null; if(vb) spkVbSet(vb); const party=crParty(band,day);
  const lead=spkArch(band,day); if(lead) party.push(lead);   /* an arch-nemesis leads the band (game-spokes.js) */
  const rooms=C.rooms.map((R,i)=>({t:R.t,tr:R.tr.slice(),posts:crPosts(i).filter(m=>!(m.crOut>=day)&&m.hp>0)})), ap=spkApprPost(rooms); spkCryptPit(rooms,day);   /* apprentices hold a room; today's Pit fighters (game-spokes.js) */
  const res=crSim(rooms,party,!!C.watch&&C.watch===day,dayHash(day,0xc2b));
  const L={day,band,won:res.won,lines:res.lines.slice(-60).map(x=>x[1])}; if(band==='delvers') L.party=party.map(u=>u.n); if(vb) L.v=vb; if(ap.length) L.ap=ap;
  spkArchAfter(L,res,party); if(vb) spkVbAfter(L,res.won); if(band==='templars'){ const t=spkTemplars(party,res.won); if(t) L.tpl=t; }   /* the leader, the village, the templars' report (game-spokes.js) */
  for(const [ri,k] of res.broke){ const R=C.rooms[ri]; const j=R&&R.tr.indexOf(k); if(j>=0) R.tr.splice(j,1); }
  for(const uid of res.out){ const m=(S.reserve||[]).find(x=>x.uid===uid); if(m) m.crOut=day+1; }
  { const top=Math.max(1,...S.army.filter(m=>!m.thrall).map(m=>m.lvl)); for(const m of S.reserve||[]) if(rooms.some(R=>R.posts.some(x=>x.uid===m.uid))&&m.lvl<top) minionXp(m,Math.round(mneed(m.lvl)*CR_XP)); }   /* the posts learn, never past the army's top */
  if(C.watch===day) tally('crWatch'); stCryptNight(res,rooms,band);   /* the posts' kills and stories (game-story.js) */
  if(WX_ON){ tally('crWx_'+wxNow()); if(res.won) tally('crWxW_'+wxNow()); }   /* R42: the bots' crypt by weather */
  if(res.won) crRepelled(C,L,band,res); else crRobbed(C,L,band,res);
  C.log=[L].concat(C.log||[]).slice(0,CR_LOG); C.n=(C.n|0)+1; delete C.watch;
  const g=crGap(); C.next=day+1+g[0]+dayHash(day,0x6a9)%(g[1]-g[0]+1); if(siegeOpen()&&sg().next===C.next) C.next++;   /* never on a siege night */
  return L;
}
function crRepelled(C,L,band,res){
  C.won=(C.won|0)+1; C.streak=(C.streak|0)+1; tally('crRepelled'); if(C.streak>=10) tally('crTen'); if(band==='delvers'){ tally('crDelvers'); mkRuneGift(null,'from the delvers\' packs',C.n|0); }
  const share=(C.share||.1)/.1, rk=topGate(), g=Math.round((40+softLv(S.player.lvl)*12)*(1+rk)*CR_BAND[band].pow*share*ngpReward()); S.gold+=g; L.gold=g;
  const tro={}; for(const u of res.fallen){ const k=TROPHY[u.kind]&&band!=='village'&&!u.nem?u.kind:null; if(k) tro[k]=(tro[k]||0)+1; } S.trophies=S.trophies||{}; for(const k in tro) S.trophies[k]=(S.trophies[k]||0)+tro[k]; L.tro=Object.values(tro).reduce((a,b)=>a+b,0);
  if(band==='delvers'){ for(const u of res.fallen){ const k='d:'+u.n.split(' the ').pop(); if(TROPHY[k]) S.trophies[k]=(S.trophies[k]||0)+1; } }
  psRepelled(L,band,res);   /* the purse (game-purse.js) */
  { const role=res.fallen.length?res.fallen[0].role:'vanguard', it=addItem(pickRow(tableFor(rk,role==='hexer'?'striker':role,band==='delvers',true))); if(it){ L.item=ITEM[it.id].name; } }
  const best=spkBest(res)||res.fallen.slice().sort((a,b)=>b.atk*2+b.maxHp/4-(a.atk*2+a.maxHp/4))[0];   /* a fallen nemesis rises first (game-spokes.js) */ let risen=null;
  if(best&&reserveRoom()&&dayHash(L.day,0x41e)%100<CR_RISE*100){ const I=pitKindInfo(best.kind);
    const m={uid:++S.uid,armed:false,eq:null,nick:freeNick(),name:best.kind,kind:best.kind,role:I.role,rankI:Math.min(rk,RK.length-1),lvl:Math.max(1,S.player.lvl-2),xp:0,boss:false,elite:band==='delvers',hf:I.hf,af:I.af,hp:1,maxHp:null,atk:0,stage:0,traits:[rollTrait([])],crypt:1};
    spkRisen(m,best,L); stAdd(m,'rs','cr'); m.lvl0=m.lvl; syncMinion(m); m.hp=m.maxHp; S.reserve.push(m); L.body=m.nick+' ('+best.kind+')'; tally('crBodies'); risen=best; }
  spkField(L,band,res,risen);   /* the rest lie on the battlefield by their road (game-spokes.js) */
}
function crRobbed(C,L,band,res){
  delete C.streak; tally('crRobbed');
  if(band==='thieves'){ const pool=(S.reserve||[]).filter(m=>m.post==null&&!m.thrall&&!m.wall&&!m.cons); if(pool.length){ const m=pool[dayHash(L.day,0x7b1)%pool.length]; S.reserve=S.reserve.filter(x=>x!==m); L.stole=m.nick; tally('crStolen'); } return; }
  const take=Math.round((S.gold||0)*(C.share||.1)*(.5+(dayHash(L.day,0x9a3)%51)/100)); S.gold=Math.max(0,S.gold-take); L.lost=take;
  const withT=C.rooms.map((R,i)=>[i,R]).filter(([,R])=>R.tr.length); if(withT.length){ const [i,R]=withT[dayHash(L.day,0x3b5)%withT.length]; L.broke=CR_TRAP[R.tr.pop()].name; }
}
function crLine(L){ const B=L.band==='village'&&SPK_VB[L.v]?SPK_VB[L.v]:CR_BAND[L.band], X=spkCryptLine(L); if(L.won) return B.name+' came in the night and were repelled: +'+(L.gold||0)+' gold'+(L.tro?', '+L.tro+' troph'+(L.tro>1?'ies':'y'):'')+(L.item?', '+L.item:'')+(L.body?', and '+L.body+' rises in your Reserve':'')+'.'+(L.ps?' The purse: '+L.ps+'.':'')+X;
  return B.name+' got into your treasure room: '+(L.stole?L.stole+' was carried off':'-'+(L.lost||0)+' gold')+(L.broke?'; your '+L.broke+' is broken':'')+'.'+X; }
// ----- standing watch (PR B)
function crWatchWhy(){ if(!cryptOpen()) return 'Needs the Crypt.'; if(S.mode!=='town') return 'Only in town.'; if(!crTonight()) return 'No one is coming tonight.'; if(S.crypt.watch===S.day) return 'You stand watch tonight.'; if(S.watches<1) return 'Needs a watch.'; return ''; }
function crWatch(){ if(crWatchWhy()) return false; S.watches--; S.crypt.watch=S.day; if(S.watches<=0) endDay(); return true; }   // the last watch closes the day
function cryptFix(g){   // normalizeSave
  if('crypt' in g){ const c=g.crypt; if(!c||typeof c!=='object'||!Array.isArray(c.rooms)){ delete g.crypt; }
    else { let R=c.rooms.filter(r=>r&&CR_ROOM[r.t]&&r.t!=='treasure').slice(0,CR_MAX-1).map(r=>({t:r.t,tr:[...new Set((Array.isArray(r.tr)?r.tr:[]).filter(k=>CR_TRAP[k]))].slice(0,CR_TRAPS)}));
      const T=c.rooms.find(r=>r&&r.t==='treasure'); R.push({t:'treasure',tr:T?[...new Set((Array.isArray(T.tr)?T.tr:[]).filter(k=>CR_TRAP[k]))].slice(0,CR_TRAPS):[]});
      for(const k of Object.keys(c)) if(!['rooms','share','next','log','n','won','streak','watch'].includes(k)) delete c[k];   /* in place: the keys keep their order */
      c.rooms=R; c.share=CR_SHARES.includes(+c.share)?+c.share:.1; c.next=c.next|0; for(const k of ['n','won','streak','watch']){ if(c[k]) c[k]=c[k]|0; else delete c[k]; }
      if(Array.isArray(c.log)){ c.log=c.log.filter(L=>L&&CR_BAND[L.band]&&isFinite(L.day)).slice(0,CR_LOG); c.log.forEach(L=>{ L.lines=Array.isArray(L.lines)?L.lines.filter(x=>typeof x==='string').slice(-60):[]; }); if(!c.log.length) delete c.log; } else delete c.log; } }
  const n=g.crypt?g.crypt.rooms.length:0, cnt={};
  for(const m of (g.army||[])) if(!m.wall) delete m.post;   /* a posted minion on the siege wall stands in the army tonight and goes back to its room after */
  for(const m of (g.reserve||[]).concat((g.army||[]).filter(m=>m.wall))){ if(m.post!=null){ const i=m.post|0; if(!g.crypt||i<0||i>=n||(cnt[i]|0)>=CR_POST) delete m.post; else { m.post=i; cnt[i]=(cnt[i]|0)+1; } } if(m.crOut!=null){ m.crOut=m.crOut|0; if(!m.crOut) delete m.crOut; } }
}
// delver trophies: a new family, high value; the parts' roles let them brew
(function(){ const R={Paladin:'vanguard',Ranger:'striker',Priest:'mender',Rogue:'striker'}; for(const k in R) if(!TROPHY['d:'+k]) TROPHY['d:'+k]={name:'Delver '+k+'\'s Seal',value:300,ico:k,rankI:5,gate:undefined,role:R[k]}; })();
[['cr_keeper','Dungeon Keeper','Repel a band of tomb robbers from your crypt.',()=>T_('crRepelled')>=1,{mpow:1},1],
 ['cr_nothing','Nothing Taken','Repel ten raids on your crypt in a row.',()=>T_('crTen')>=1,{goldp:3},4],
 ['cr_adv','Adventurer\'s End','Repel a party of delver heroes.',()=>T_('crDelvers')>=1,{mpow:3},4],
 ['cr_eight','Eight Rooms','Dig the crypt to eight rooms.',()=>T_('crypt8')>=1,{goldp:2},3],
 ['cr_mirror','Mirror of Names','Set a Mirror of Names in your crypt.',()=>T_('crMirror')>=1,{mpow:2},3],
 ['cr_home','Home Ground','Stand watch in your crypt ten times.',()=>T_('crWatch')>=10,{hpp:2},3]
].forEach(([id,name,req,ok,b,r])=>{ for(const k in b) b[k]=Math.max(b[k],Math.round(b[k]*RARITY_MUL[r])); TITLE_RARITY[id]=r; const t={id,grp:'Deeds',name,req,ok,b,r}; TITLES.push(t); TITLE[id]=t; });
