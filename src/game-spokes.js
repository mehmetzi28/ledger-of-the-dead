// ===== R34 PR A: the spokes touch (nemeses, the crypt, the villages, the map, apprentices) =====
// The valley's people meet. A nemesis no longer only waits at its gate: each week it walks one road toward town (n.node),
// stops at the last node before it, and you may meet it on the road (a fight in place of a road encounter). Next to town it
// joins the next siege's last wave and goes home after; next to a village it preys on the village (standing -1 a day), and
// its death pays that village back. An arch-nemesis leads one crypt raid a month. A village that fears you (standing -30
// or worse) sends its own people to rob the crypt, a fortnight apart at most. A repelled raid leaves its dead on the nearest
// battlefield. Templars who escape the crypt add a foe to the next siege's first wave; templars who all fall take one away.
// Apprentices can hold the crypt, train in the Pit and, once ordained, lead an expedition, and one born in a village speaks
// for you there (its standing never falls below -30 while their loyalty is 50 or more). Pacing: one event of each kind a week
// (S.spk = {kind: week}); every event is one line under "The valley" on the dawn page. No new Math.random outside the
// apprentices' own tasks: walks, meetings and bands roll on dayHash.
let SPOKES_ON=true;   // the bots' off-switch ("off":["spokes"])
const SPK_KINDS=['meet','arch','vband','bf','tpl','pitnem','apnem'], SPK_VIL=1, SPK_VIL_WK=7, SPK_SLAIN=10, SPK_ARCH_GAP=28, SPK_VB_AT=-30, SPK_VB_GAP=14, SPK_VB_ST=5,
  SPK_FLOOR=-30, SPK_FLOOR_LOY=50, SPK_POST_K=.05, SPK_EXP_K=.1, SPK_EXP_MAX=.3, SPK_PIT_TOK=.5, SPK_PIT_LOY=2;
const SPK_FROM={0:'aldric',1:'grey',4:'mill'};   // APPR_FROM: a child of Saint Aldric's, a Greyhollow outcast, a runaway from Miller's Ford
const SPK_SRC={robbers:'cr',hunters:'cr',thieves:'cr',templars:'sh0',delvers:'mn'};   // the road a band comes by (a village band: its village)
const SPK_VB={   // the villages' own bands: [title, kind of body, role]
  mill:{name:'Farmhands of Miller\'s Ford',who:[['Farmhand','Tannery Brute','vanguard'],['Farmhand','Shiv Cutpurse','striker'],['Miller','Shiv Cutpurse','striker']]},
  grey:{name:'Miners of Greyhollow',who:[['Miner','Tannery Brute','vanguard'],['Miner','Tannery Brute','vanguard'],['Foreman','Rust Knight','striker']]},
  aldric:{name:'Pilgrims of Saint Aldric\'s',who:[['Pilgrim','Hollow Chorister','mender'],['Knight','Rust Knight','vanguard'],['Pilgrim','Tannery Brute','vanguard']]}
};
CR_BAND.village={name:'Villagers',pow:.85,who:SPK_VB.mill.who};   // its people are set for the night (crBandsOpen, crParty)
const spkOn=()=>SPOKES_ON&&!!S;
const spkWeek=()=>Math.floor(Math.max(0,S.day-1)/7);
const spkFree=k=>spkOn()&&!(S.spk&&S.spk[k]===spkWeek());
function spkUse(k){ S.spk=S.spk||{}; S.spk[k]=spkWeek(); }
function spkNote(m,c){ const d=typeof DAWN!=='undefined'&&DAWN?DAWN:null, k=d?d.sys:null; if(d) d.sys='valley'; notify(m,c||'info'); if(d) d.sys=k; tally('spkEvents'); }   // one line under The valley
// ----- nemeses on the map
const nemHome=n=>gateNode(n.g);
const nemNode=n=>n&&VALLEY_NODES[n.node]?n.node:nemHome(n);
const nemOut=n=>spkOn()&&MAP_ON&&!!n&&nemNode(n)!==nemHome(n);
const nemEdge=n=>nemOut(n)&&VALLEY_ADJ[nemNode(n)].some(([v])=>v==='T');
const nemVilOf=n=>{ const id=nemNode(n); return VIL_IDS.filter(v=>VALLEY_ADJ[id].some(([x])=>x===VILLAGES[v].node)); };
function nemWalk(){   // nemDawn, the first dawn of a week: every nemesis takes one road toward town, never into it
  if(!spkOn()||!MAP_ON||wxK('nem','stay')) return; const steps=wxK('nem','walk2')&&seasonDay()<=7?2:1;   /* snow: they wait; Thaw's first week: two roads (game-wx.js) */
  for(let st=0;st<steps;st++) for(const n of S.nem||[]){ const at=nemNode(n), d=mapDist(at,'T');
    const L=VALLEY_ADJ[at].map(([v])=>v).filter(v=>v!=='T'&&mapDist(v,'T')<d).sort((a,b)=>mapDist(a,'T')-mapDist(b,'T')||(a<b?-1:1)); if(!L.length) continue;
    n.node=L[0]; delete n.lr; tally('nemSteps'); spkNote(n.name+' walks out of the '+DUNGEONS[n.g].name+' toward the town. It stands at '+nodeName(n.node)+' now'+(nemEdge(n)?', at the town\'s edge: it will join the next siege.':'.'),'bad'); }
}
function nemMeet(path){   // mapGo: a road through a node where a nemesis stands meets it (in place of a road encounter, once a week)
  const M=mapSt(); if(!spkFree('meet')||M.enc||!Array.isArray(path)) return false;
  for(const id of path){ const n=(S.nem||[]).find(x=>nemOut(x)&&nemNode(x)===id); if(!n) continue;
    M.enc={k:'nem',s:id,d:S.day,id:n.id}; spkUse('meet'); tally('nemMet'); spkNote(n.name+' bars the road at '+nodeName(id)+'. It waits on the Valley map until dawn.','bad'); return true; }
  return false;
}
const nemEncN=E=>E&&E.k==='nem'?nemById(E.id):null;
function nemRoad(list,r){   // svRoom: the nemesis on the road, with two of its gate's kind
  const n=nemById(r.svN); if(!n) return false; const g=n.g, M=DUNGEONS[g].mobs, lv=RK[g].lv+2;
  list.push(nemFoe(n,g,lv)); spkChUse(n); for(let i=0;i<2;i++){ const a=M[dayHash(S.day,n.id,i,0x5e1)%M.length]; list.push(svFoe(a[0],a[1],a[2],a[3],g,lv-1)); } return true;
}
function nemLair(r){   // nemDoor: the nemesis is out walking: its lair lies open, once a walk (a bag of one piece, no fight)
  if(!spkOn()||!nemOn(r)) return; const n=(S.nem||[]).find(x=>x.g===r.di&&nemOut(x)&&!x.lr); if(!n) return;
  n.lr=1; const row=pickRow(tableFor(r.di,n.role==='hexer'?'striker':n.role,false,false)); const it=row&&addItem(row); if(it){ (r.spoils=r.spoils||[]).push(it.u); r.items=(r.items||0)+1; tally('nemLairs'); log(n.name+' is out on the roads. Its lair lies open: you take a piece of '+(n.v[0]?n.v[0].n+'\'s':'its victims\'')+' gear.','ok'); }
}
function nemSiegeJoin(r){   // siegeBegin2: a nemesis at the town's edge joins the last wave tonight
  if(!spkOn()) return; const n=(S.nem||[]).filter(nemEdge).sort((a,b)=>nemUp(b)-nemUp(a))[0]; if(!n) return;
  r.nemSg=n.id; n.sg=1; tally('nemSieges'); log(n.name+' has come down the road with the living. It waits for the last wave.','bad');
}
function spkSiegeWave(list,r,lvl,di){   // siegeWaveList: the templar report on the first wave, the nemesis on the last
  if(!spkOn()) return; const g=sg(), K=STIER_K[(r.tier||1)-1]||1;
  if(r.room===0&&(g.cr===1||g.cr===-1)){ r.cr=g.cr; delete g.cr;
    if(r.cr>0){ const e=siegeFoe2('vanguard',lvl,di,r.tier||1); e.maxHp=e.hp=Math.max(1,Math.round(e.maxHp*K)); e.atk=Math.max(1,Math.round(e.atk*K)); list.push(e); log('The templars who fled your crypt bring a friend to the walls.','bad'); }
    else if(list.length>1){ const j=list.map(e=>!e.boss).lastIndexOf(true); if(j>=0){ list.splice(j,1); log('The templars who should have led this wave lie dead in your crypt.','ok'); } } }
  if(r.room===r.rooms-1&&r.nemSg){ const n=nemById(r.nemSg); if(n){ const row=DUNGEONS[n.g].mobs.find(m=>m[0]===n.base)||DUNGEONS[n.g].mobs[0], e=nemFoe(n,n.g,lvl), s=mobStats(di,e.lvl,row[2],row[3],false,true);
    e.maxHp=e.hp=Math.max(1,Math.round(s.hp*SIEGE_HP*K)); e.atk=Math.max(1,Math.round(s.atk*SIEGE_ATK*K)); e.living=true; list.push(e); log(n.name+' climbs the wall with the last of the living.','bad'); } }
}
function spkSiegeEnd(){ for(const n of S.nem||[]) if(n.sg){ delete n.sg; n.node=nemHome(n); delete n.lr; spkNote(n.name+' goes back to the '+DUNGEONS[n.g].name+' after the siege.','info'); } }   // siegeEnd: win or lose, home
// ----- nemeses and villages
function spkDawn(){   // closeDay0: nemeses prey on the villages next to them (-1 a day, at most -7 a week each)
  if(!spkOn()||!MAP_ON||typeof VIL_ON==='undefined'||!VIL_ON) return; const w=spkWeek();
  for(const n of S.nem||[]) for(const v of nemVilOf(n)){ if(vilGone(v)) continue; if(!n.pw||n.pw.w!==w) n.pw={w,n:0}; if(n.pw.n>=SPK_VIL_WK) continue;
    const first=n.pv!==v; n.pw.n+=SPK_VIL; n.pv=v; stand(v,-SPK_VIL,'you let '+n.name+' prey on them'); tally('nemPrey');
    if(first) spkNote(VILLAGES[v].name+' says you let '+n.name+' prey on them: standing -'+SPK_VIL+' a day while it stands next to the village.','bad'); }
}
function spkSlain(n,where,r){   // nemSlain (anywhere): the village it stood next to, or preyed on, is paid back once, and its next favor pays double
  if(r&&spkOn()) tally(r.sv?'nemRoad':r.siege?'nemSiegeSlain':'nemGate');
  if(spkOn()&&n.ap&&typeof apprL==='function'){ const ap=apprL().find(x=>x.n===n.ap); if(ap){ apprLoy(ap,SPK_AVENGE_LOY); spkNote(ap.n+' thanks you: '+n.name+' hunted them (loyalty +'+SPK_AVENGE_LOY+').','ok'); } }
  if(!spkOn()||typeof VIL_ON==='undefined'||!VIL_ON) return; const vs=[...new Set(nemVilOf(n).concat(n.pv&&VILLAGES[n.pv]?[n.pv]:[]))].filter(v=>!vilGone(v));
  for(const v of vs){ stand(v,SPK_SLAIN,n.name+' is dead'); vil(v).dbl=1; spkNote(VILLAGES[v].name+' hears that '+n.name+' is dead: standing +'+SPK_SLAIN+', and its next favor pays double.','ok'); }
  const at=where===undefined?nemNode(n):where; if(at&&at!==nemHome(n)&&VALLEY_NODES[at]) for(const v of n.v){ const h=(S.memorial||[]).find(x=>x.nick===v.n&&x.av===S.day); if(h) h.avw=nodeName(at); }
}
const spkFavK=v=>{ const x=S.vil&&S.vil[v]; if(!x||!x.dbl) return 1; delete x.dbl; return 2; };   // favDone: the doubled favor
function spkFloor(v,st0,st){   // stand: an apprentice born in the village speaks for you (never below -30 while loyal)
  if(!spkOn()||st>=st0||st>=SPK_FLOOR||!spkSpeaker(v)) return st; return Math.max(st,Math.min(st0,SPK_FLOOR)); }
const spkSpeaker=v=>spkOn()&&typeof apprL==='function'?apprL().find(a=>SPK_FROM[a.o]===v&&a.loy>=SPK_FLOOR_LOY)||null:null;
// ----- the crypt: arch-nemeses, village bands, battlefields, templars
const spkVilBand=()=>{ if(!spkOn()||typeof VIL_ON==='undefined'||!VIL_ON||!S.vil) return null; const L=VIL_IDS.filter(v=>!vilGone(v)&&vilSt(v)<=SPK_VB_AT&&!spkSpeaker(v)).sort((a,b)=>vilSt(a)-vilSt(b)||(a<b?-1:1)); return L[0]||null; };
const spkVbOpen=day=>{ const v=spkVilBand(); return v&&spkFree('vband')&&!(S.spk&&isFinite(S.spk.vbd)&&day-S.spk.vbd<SPK_VB_GAP)?v:null; };
function spkVbSet(v){ const B=CR_BAND.village, V=SPK_VB[v]||SPK_VB.mill; B.who=V.who; B.name=V.name; }   // the band's people for tonight
const spkArchNext=day=>spkOn()?(S.nem||[]).filter(n=>n.arch&&!n.sg&&!(isFinite(n.cr)&&day-n.cr<SPK_ARCH_GAP)).sort((a,b)=>nemUp(b)-nemUp(a))[0]||null:null;
function spkArch(band,day){   // cryptNight: an arch-nemesis leads tonight's band (once in 28 days each, one a week)
  if(!spkFree('arch')) return null; const n=spkArchNext(day); if(!n) return null; const I=pitKindInfo(n.base), B=CR_BAND[band]||CR_BAND.robbers, s=mobStats(topGate(),S.player.lvl+nemUp(n),I.hf,I.af,false,true);
  const hp=Math.round(s.hp*B.pow*CR_POW*1.2); n.cr=day; spkUse('arch'); tally('nemRaids');
  return {n:n.name,kind:n.base,role:n.role==='mender'?'striker':n.role,hp,maxHp:hp,atk:Math.round(s.atk*B.pow*CR_POW),side:'f',j:8,nem:n.id,arch:1};
}
function spkWind(t,ri,lines){ if(!t.arch||t.archU||!(t.hp>0)||t.hp>=t.maxHp*.5) return; t.archU=1; const h=Math.round(t.maxHp*NEM_ARCH_HEAL); t.hp=Math.min(t.maxHp,t.hp+h); lines.push([ri,t.n+' devours what it stole from your dead and rises again.']); }   // crSim: the second wind
function spkArchAfter(L,res,party){   // cryptNight: the leader falls (avenged) or gets away (a level stronger)
  const u=party.find(x=>x.nem); if(!u) return; const n=nemById(u.nem); if(!n) return; L.nem=n.name;
  if(res.fallen.includes(u)){ S.nem=S.nem.filter(x=>x!==n); tally('nemSlain'); tally('nemCrypt'); psNemesis(n); if(S.day-n.born>=NEM_OLD) tally('nemOld');
    if(TROPHY[n.base]){ S.trophies=S.trophies||{}; S.trophies[n.base]=(S.trophies[n.base]||0)+NEM_TRO; }
    for(const v of n.v){ const h=(S.memorial||[]).find(x=>x.nick===v.n&&!x.av); if(h){ h.av=S.day; h.avw='your crypt'; } }
    u.avg=n.tr||'+'; spkSlain(n,false); L.nemD=1; moment(n.name+' is avenged','gold'); }
  else { n.wk=(n.wk|0)+1; }
}
function spkVbAfter(L,won){ const v=L.v; if(!VILLAGES[v]) return; S.spk=S.spk||{}; S.spk.vbd=L.day; spkUse('vband'); tally('vilBands');
  if(won) stand(v,-SPK_VB_ST,'you killed our sons'); else stand(v,SPK_VB_ST,'we took back what was ours'); }
function spkTemplars(party,won){   // cryptNight: templars who got away tell the Inquisition; templars who all fell are missed
  if(!spkFree('tpl')||!siegeOpen()) return ''; const g=sg(); if(g.cr) return ''; const fled=party.some(u=>u.hp>0&&!u.nem);
  g.cr=fled?1:-1; spkUse('tpl'); tally(fled?'tplFled':'tplFell'); return fled?'A templar got away: the next siege brings one more foe in its first wave.':'No templar got away: the next siege\'s first wave is one foe short.';
}
function spkField(L,band,res,risen){   // crRepelled: the intruders not raised lie on the battlefield nearest their road
  if(!spkOn()||!MAP_ON||!spkFree('bf')) return; const src=band==='village'?(VILLAGES[L.v]||{}).node:SPK_SRC[band]; if(!VALLEY_NODES[src]) return;
  const F=MAP_IDS.filter(id=>VALLEY_NODES[id].k==='field').sort((a,b)=>mapDist(src,a)-mapDist(src,b)||(a<b?-1:1))[0]; if(!F) return;
  const cd=band==='village'?(VIL_PEOPLE[L.v]||{}).cd:null, b=res.fallen.filter(u=>u!==risen&&!u.nem).slice(0,MAP_BF_N[1]).map(u=>cd?{k:u.kind,cd}:{k:u.kind}); if(!b.length) return;
  const st=siteState(F); st.fresh=1; st.b=b; spkUse('bf'); tally('crFields'); L.bf=nodeName(F);
}
function spkFieldBodies(id){   // siteBodies: a battlefield the crypt filled gives its own dead
  const st=S.map&&S.map.sites&&S.map.sites[id]; if(!st||!Array.isArray(st.b)||!st.b.length) return null; const g=Math.max(0,Math.min(GATE_N-1,topGate()));
  return st.b.map(x=>{ const I=pitKindInfo(x.k), c={name:x.k,base:x.k,role:I.role,rankI:g,lvl:Math.max(1,S.player.lvl-2),hf:I.hf,af:I.af,boss:false,elite:false,fresh:1}; if(x.cd&&CORPSE_CONDS[x.cd]) c.cd=x.cd; return c; });
}
function spkRisen(m,best,L){   // crRepelled: the body that rises keeps a nemesis's stolen trait, or a village's condition
  if(!m||!best) return; if(best.nem&&best.avg&&TRAITS[best.avg]) m.traits=[best.avg];
  else if(L.band==='village'){ const c=CORPSE_CONDS[(VIL_PEOPLE[L.v]||{}).cd]; if(c&&TRAITS[c.trait]) m.traits=[c.trait]; }
}
const spkBest=res=>res.fallen.find(u=>u.nem)||null;
function spkCryptLine(L){ const bits=[]; if(L.nem) bits.push(L.nemD?L.nem+' led them and fell: avenged.':L.nem+' led them and got away, stronger.'); if(L.bf) bits.push('Their dead lie on '+L.bf+'.'); if(L.tpl) bits.push(L.tpl); if(L.ap) bits.push(L.ap.join(' and ')+' held a room with their dead.'); return bits.length?' '+bits.join(' '):''; }
// ----- apprentices: the crypt, the Pit, an expedition
const spkApprArmy=a=>(a.army||[]).filter(m=>m.maxHp>0).slice().sort((x,y)=>mPower(y)-mPower(x));
function spkApprPost(rooms){   // cryptNight: each apprentice holding the crypt posts their best (up to three) in one empty room
  if(!spkOn()||typeof apprL!=='function') return []; const out=[];
  for(const a of apprL().filter(x=>x.task&&x.task.k==='crypt')){ const U=spkApprArmy(a).slice(0,CR_POST); if(!U.length) continue;
    let i=rooms.findIndex(R=>R.t!=='treasure'&&!R.posts.length); if(i<0) i=rooms.map((R,j)=>[j,R.posts.length]).sort((x,y)=>x[1]-y[1]||x[0]-y[0])[0][0];
    const k=1+SPK_POST_K*Math.floor((a.lvl|0)/10); rooms[i].posts=rooms[i].posts.concat(U.map(m=>({nick:m.nick,uid:m.uid,role:m.role,maxHp:Math.round(m.maxHp*k),atk:Math.round(m.atk*k),hp:1,cons:m.cons,ap:1}))); out.push(a.n); }
  return out;
}
function spkApprWhy(k,o){   // apprTaskWhy for the new tasks
  if(!spkOn()) return 'No such task.';
  if(k==='crypt') return cryptOpen()?'':'The crypt beneath.';
  if(k==='pit') return pitOpen()?'':'The Bone Pit.';
  if(k==='exp') return raidGates().includes(o.di)?'':'A gate your squads can reach.';
  return '';
}
const spkExpT=di=>({k:'gate',di});
function spkExpOdds(a,di){   // an ordained apprentice leads their dead: the night's odds, +10% per 10 levels over the gate (at most +30%)
  const U=apprUnits(a), t=spkExpT(di), lead=Math.min(SPK_EXP_MAX,SPK_EXP_K*Math.floor(Math.max(0,(a.lvl|0)-RK[di].lv)/10));
  return clamp((expNightOdds(U,t,{})+lead)*spkHuntK(a,di),RAID_MIN,RAID_MAX);
}
const expCommander=x=>x&&x.appr!=null?{appr:x.appr}:x&&x.units?x.units.find(isCommander)||null:null;   // a minion, or an apprentice {appr:i}
function spkApprPitOdds(a){ const i=pitNext(); if(i==null) return 0; const U=spkApprArmy(a).slice(0,pitSize(i)); if(!U.length) return 0; return pitOdds(spkPitMine(U),pitChamp(i),'none',i+0xa0); }
const spkPitMine=U=>U.map((m,j)=>({n:m.nick,uid:m.uid,kind:m.kind,role:m.role,hp:m.maxHp,maxHp:m.maxHp,atk:m.atk,tr:hasTrait(m,'stalwart')?'stalwart':hasTrait(m,'venom')?'venom':'',side:'p',j}));
function spkApprDo(a,t){   // apprDo: the line for the new tasks
  if(t.k==='crypt'){ const C=S.crypt, L=C&&C.log&&C.log[0]; if(!L||L.day!==S.day-1||!(L.ap||[]).includes(a.n)) return 'waits in the crypt. No one came.';
    if(L.won){ apprLoy(a,APPR_WIN); apprXp(a,10); tally('apprCrypt'); return 'held a room of the crypt: the raiders were repelled.'; } apprXp(a,5); return 'held a room of the crypt, but the raiders got past.'; }
  if(t.k==='pit'){ const P=pitSt(), i=pitNext(); if(P.day===S.day-1) return 'watched you fight in the Pit.'; if(i==null) return 'finds no champion left in the Pit.';
    const U=spkApprArmy(a).slice(0,pitSize(i)); if(!U.length) return 'has no dead to send into the Pit.';
    const res=pitSim(spkPitMine(U),pitChamp(i),'none',dayHash(S.day,i,a.n.length,0xa77)), rk=pitRankOf(i); U.forEach(m=>minionXp(m,Math.round(mneed(m.lvl)*(res.won?PIT_XP_WIN:PIT_XP_LOSS)))); apprXp(a,8); tally('apprPit');
    if(!res.won) return 'sent '+U.map(m=>m.nick).join(', ')+' against '+PIT_CHAMPS[i][0]+' in the Pit, and lost.';
    const tk=Math.max(1,Math.round(PIT_TOK[rk]*SPK_PIT_TOK)); P.tok=(P.tok|0)+tk; apprLoy(a,SPK_PIT_LOY); tally('apprPitW'); return 'sent '+U.map(m=>m.nick).join(', ')+' against '+PIT_CHAMPS[i][0]+' in the Pit and won: +'+tk+' tokens.'; }
  if(t.k==='exp'){ const di=t.di, ok=Math.random()<spkExpOdds(a,di); tally('apprExp');
    if(!ok){ const lost=apprLosses(a,di); apprLoy(a,-APPR_FAIL); apprXp(a,5); return 'led their dead to the '+DUNGEONS[di].name+' and were beaten back'+(lost.length?': '+lost.join(', ')+' fell':'')+'.'; }
    const x={t:spkExpT(di),units:apprUnits(a)}, sp=expSpoils(x,apprPayK(a)); let items=0; S.gold+=sp.g; if(sp.dust) S.dust=(S.dust||0)+sp.dust; for(const k in sp.tro) S.trophies[k]=(S.trophies[k]||0)+sp.tro[k]; for(const id of sp.items) if(addItem(id)) items++;
    (a.army||[]).forEach(m=>minionXp(m,Math.round(mneed(m.lvl)*RAID_XP))); apprXp(a,12+5*di); apprLoy(a,APPR_WIN); tally('apprExpW');
    const tro=Object.values(sp.tro).reduce((p,q)=>p+q,0); return 'led an expedition to the '+DUNGEONS[di].name+': +'+sp.g+' gold'+(tro?', '+tro+' troph'+(tro>1?'ies':'y'):'')+(items?', '+items+' piece'+(items>1?'s':'')+' of gear':'')+'.'; }
  return null;
}
// ===== R34 PR B: the Pit with the villages, nemeses, the crypt and dread; apprentices birth nemeses =====
// A village at +30 standing or better sends its Pit champion to fight beside you in the tournament (a fourth); at -30 or
// worse its champion fights you 20% stronger and beating it costs 3 standing. With "Take nemeses alive" set on the Pit page,
// a nemesis slain while you hold a Soul goes to the Pit instead of its grave (S.pit.nem, two at most): once a week it calls
// you to a Gold bout, each win pays its trophies again and 2 tokens, and the third win kills it (then it is avenged). A Pit
// loss to a champion carrying a living nemesis's stolen trait marks that nemesis challenged (n.ch): it loses its first
// action in your next fight with it. A Reserve minion that fought in the Pit today fights 10% harder in the crypt tonight.
// A tournament won calms an uneasy town (-5 dread) and steadies a frightened one's respect (+5). An apprentice's task that
// loses a Greater (or older) minion may birth a nemesis that hunts them: their tasks at its gate hold 10% less until it falls.
const SPK_VIL_PIT=30, SPK_PIT_HOSTILE=1.2, SPK_PIT_SHAME=3, SPK_PIT_NEM_MAX=2, SPK_PIT_NEM_TOK=2, SPK_PIT_NEM_W=3, SPK_PIT_NEM_DAY=3, SPK_CRYPT_PIT=.1, SPK_TOUR_DREAD=5, SPK_HUNT=.9, SPK_AVENGE_LOY=10;
const spkPitVils=()=>spkOn()&&typeof VIL_ON!=='undefined'&&VIL_ON&&S.vil?Object.keys(PIT_VIL).map(i=>[+i,PIT_VIL[i]]).filter(([,v])=>!vilGone(v)):[];
const spkPitFriend=()=>spkPitVils().filter(([,v])=>vilSt(v)>=SPK_VIL_PIT).map(([i])=>i);
const spkPitFoe=i=>{ const v=PIT_VIL[i]; return spkOn()&&v&&spkPitVils().some(([j])=>j===i)&&vilSt(v)<=-SPK_VIL_PIT?v:null; };
function spkPitSides(o,mine,foes){   // pitFight: a friendly village's champion joins your tournament team; a hostile one fights you harder
  if(!spkOn()||!o) return ''; let note='';
  if(o.k==='tour'){ const f=spkPitFriend().filter(i=>i!==o.i)[0]; if(f!=null){ const C=PIT_CHAMPS[f], O=PIT_CHAMPS[o.i], I=pitKindInfo(C[1][0][0]), s=mobStats(I.rankI,O[2],I.hf,I.af,false,false), k=PIT_K[pitRankOf(o.i)], hp=Math.round(s.hp*k);
      mine.push({n:C[0],kind:C[1][0][0],role:I.role,hp,maxHp:hp,atk:Math.round(s.atk*k),tr:C[1][0][1]||'',side:'p',j:mine.length,vil:1}); tally('pitVilAlly'); note=C[0]+' fights beside you for '+VILLAGES[PIT_VIL[f]].name+'.'; } }
  if(o.k!=='nem'&&spkPitFoe(o.i)){ for(const u of foes){ u.hp=u.maxHp=Math.round(u.maxHp*SPK_PIT_HOSTILE); u.atk=Math.round(u.atk*SPK_PIT_HOSTILE); } note=(note?note+' ':'')+VILLAGES[spkPitFoe(o.i)].name+'\'s champion fights you with hate.'; }
  return note;
}
function spkPitAfter(o,res,uids){   // pitFight, after the bout: shame, the challenge mark, today's fighters (for the crypt)
  if(!spkOn()||!o) return ''; let note=''; const P=pitSt(); P.fd=[S.day].concat(uids.filter(u=>(S.reserve||[]).some(m=>m.uid===u)));
  const v=o.k!=='nem'&&spkPitFoe(o.i); if(v&&res.won){ stand(v,-SPK_PIT_SHAME,'you shamed their champion'); note='You shamed '+VILLAGES[v].name+'\'s champion (standing -'+SPK_PIT_SHAME+').'; }
  if(!res.won&&o.k!=='nem'){ const trs=new Set((PIT_CHAMPS[o.i]?PIT_CHAMPS[o.i][1]:[]).map(x=>x[1]).filter(Boolean)); const n=(S.nem||[]).find(x=>x.tr&&trs.has(x.tr)&&!x.ch);
    if(n){ n.ch=1; tally('nemChallenged'); note=(note?note+' ':'')+'The champion fought with '+n.name+'\'s stolen trait. You know its trick now: it loses its first action against you.'; } }
  return note;
}
const spkChUse=n=>{ if(n&&n.ch){ delete n.ch; return 1; } return 0; };
// the nemeses in the Pit
const spkPitNems=()=>S.pit&&Array.isArray(S.pit.nem)?S.pit.nem:[];
function spkTake(n,r){   // nemSlain: taken alive for the Pit in place of avenged (the Pit page's setting; spends a Soul)
  if(!spkOn()||!pitOpen()||!S.pit||!S.pit.take||!r||r.siege||!((r.souls|0)>0)||spkPitNems().length>=SPK_PIT_NEM_MAX) return false;
  r.souls--; S.nem=S.nem.filter(x=>x!==n); const i=18+Math.min(5,n.g|0);
  deedAt('nem','taken'); S.pit.nem=spkPitNems().concat([{name:n.name,kind:n.base,trait:TRAITS[n.tr]?n.tr:'',lvl:PIT_CHAMPS[i][2]+nemUp(n),w:0,g:n.g,v:n.v.map(x=>x.n).slice(0,NEM_VMAX)}]); tally('nemTaken');
  log(n.name+' falls to its knees. You bind it with a Soul and send it to the Bone Pit, where it will fight for the crowd until it dies.','story'); moment(n.name+' goes to the Pit','gold'); return true;
}
function spkPitNemOpp(){ const L=spkPitNems(); if(!spkOn()||!L.length||S.day%7!==SPK_PIT_NEM_DAY||!spkFree('pitnem')) return null; return {k:'nem',j:0,i:18+Math.min(5,L[0].g|0)}; }   // pitOpp: once a week it calls you
function spkPitNemFoes(o){ const N=spkPitNems()[o.j], C=pitChamp(o.i); if(!N||!C) return C; const I=pitKindInfo(N.kind), s=mobStats(I.rankI,N.lvl,I.hf,I.af,false,true), k=PIT_K[3], hp=Math.round(s.hp*k*1.3);
  const e={n:N.name,kind:N.kind,role:I.role,hp,maxHp:hp,atk:Math.round(s.atk*k*1.2),tr:PIT_TR[N.trait]?N.trait:'',side:'f',j:0,nem:1}; return [e].concat(C.slice(-2).map((u,j)=>Object.assign(u,{j:j+1}))); }
function spkPitNemAfter(o,won){   // pitFight: a bout with a nemesis of the Pit
  spkUse('pitnem'); const P=pitSt(), L=spkPitNems(), N=L[o.j]; if(!N) return ''; if(!won) return N.name+' wins this one. The crowd roars for it.';
  N.w=(N.w|0)+1; S.trophies=S.trophies||{}; if(TROPHY[N.kind]) S.trophies[N.kind]=(S.trophies[N.kind]||0)+NEM_TRO; P.tok=(P.tok|0)+SPK_PIT_NEM_TOK; tally('pitNemWins');
  if(N.w<SPK_PIT_NEM_W){ spkNote('You beat '+N.name+' in the Pit: its trophies again and '+SPK_PIT_NEM_TOK+' tokens.','ok'); return 'You beat '+N.name+' again: +'+NEM_TRO+' trophies, +'+SPK_PIT_NEM_TOK+' tokens.'; }
  P.nem=L.filter(x=>x!==N); if(!P.nem.length) delete P.nem; tally('nemSlain'); tally('nemPit'); for(const nk of N.v){ const h=(S.memorial||[]).find(x=>x.nick===nk&&!x.av); if(h){ h.av=S.day; h.avw='the Bone Pit'; } }
  moment(N.name+' dies in the sand','gold'); spkNote(N.name+' dies in the sand of the Pit at its third loss. '+(N.v.join(', ')||'Its victims')+' are avenged.','ok'); return N.name+' dies in the sand at its third loss: avenged.';
}
function spkPitTake(on){ if(!spkOn()||S.mode!=='town'||!pitOpen()) return false; const P=pitSt(); if(on) P.take=1; else delete P.take; return true; }
// the crypt, dread, apprentices
function spkCryptPit(rooms,day){   // cryptNight: today's Pit fighters posted in the crypt fight 10% harder
  const P=S.pit; if(!spkOn()||!P||!Array.isArray(P.fd)||P.fd[0]!==day) return; const U=new Set(P.fd.slice(1));
  for(const R of rooms) R.posts=R.posts.map(m=>U.has(m.uid)&&!m.ap?{nick:m.nick,uid:m.uid,role:m.role,maxHp:Math.round(m.maxHp*(1+SPK_CRYPT_PIT)),atk:Math.round(m.atk*(1+SPK_CRYPT_PIT)),hp:1,cons:m.cons,pit:1}:m);
}
function spkTourDread(){ if(!spkOn()||!dreadOn()) return ''; const b=dreadBand().id; if(b==='calm'||b==='uneasy'){ dread(-SPK_TOUR_DREAD); tally('tourCalm'); return ' The town loved the spectacle (dread -'+SPK_TOUR_DREAD+').'; } dread(SPK_TOUR_DREAD); tally('tourFear'); return ' The town saw your strength (dread +'+SPK_TOUR_DREAD+').'; }   // tourAfter, a tournament won
function spkApprNem(a,m,di){   // apprLosses: a Greater (or older) minion lost on a task may birth a nemesis that hunts the apprentice
  if(!spkOn()||!m||(m.stage|0)<1||!DUNGEONS[di]||!spkFree('apnem')) return null; const ch=NEM_CH+NEM_STAGE*Math.max(0,(m.stage|0)-1); if(dayHash(S.day,m.uid|0,di,0x4e1)%1000/1000>=ch) return null;
  const M=DUNGEONS[di].mobs, row=M[dayHash(S.day,m.uid|0,0x4e2)%M.length], L=NEM_NAMES[di]||NEM_NAMES[0], used=(S.nem||[]).map(n=>n.name); let name=L[dayHash(S.day,di,0x4e3)%L.length]; for(let j=0;j<L.length;j++){ const x=L[(L.indexOf(name)+j)%L.length]; if(!used.includes(x)){ name=x; break; } }
  const t=topTrait(m), n={id:++S.uid,name,g:di,base:row[0],role:row[1],k:1,v:[{n:m.nick,d:S.day}],tr:TRAITS[t]?t:'',born:S.day,wk:0,ap:a.n};
  S.nem=S.nem||[]; if(S.nem.length>=NEM_MAX){ const w=S.nem.slice().sort((x,y)=>nemUp(x)-nemUp(y))[0]; S.nem=S.nem.filter(x=>x!==w); }
  S.nem.push(n); spkUse('apnem'); tally('nemBorn'); tally('nemAppr'); spkNote(m.nick+' fell on '+a.n+'\'s task. The thing that killed it lives, and the Ledger names it: '+n.name+'. It hunts '+a.n+' now.','bad'); return n;
}
const spkHuntK=(a,di)=>spkOn()&&a&&(S.nem||[]).some(n=>n.ap===a.n&&n.g===di)?SPK_HUNT:1;   // apprOdds, spkExpOdds
// ----- the save
function spkFix(g){   // normalizeSave: the weekly marks, the nemeses' walks, a village's doubled favor
  if('spk' in g){ const q=g.spk&&typeof g.spk==='object'?g.spk:{}, o={}; for(const k of Object.keys(q)) if((SPK_KINDS.includes(k)||k==='vbd')&&isFinite(q[k])&&q[k]>=0) o[k]=Math.floor(q[k]); if(Object.keys(o).length) g.spk=o; else delete g.spk; }
}
function spkNemFix(n,o){   // nemFix: one nemesis's walk fields
  if(typeof n.node==='string'&&VALLEY_NODES[n.node]&&n.node!=='T'&&n.node!==gateNode(o.g)) o.node=n.node;
  if(isFinite(n.cr)&&n.cr>0) o.cr=Math.floor(n.cr); if(n.lr&&o.node) o.lr=1; if(n.sg&&o.node) o.sg=1;
  if(typeof n.pv==='string'&&VILLAGES[n.pv]) o.pv=n.pv; if(n.ch) o.ch=1; if(typeof n.ap==='string'&&cleanNick(n.ap)) o.ap=cleanNick(n.ap); if(n.pw&&typeof n.pw==='object'&&isFinite(n.pw.w)&&isFinite(n.pw.n)&&n.pw.n>0) o.pw={w:Math.max(0,Math.floor(n.pw.w)),n:clamp(Math.floor(n.pw.n),1,SPK_VIL_WK)};
}
function spkPitFix(p,o){   // pitFix: the nemeses of the Pit, the setting, today's fighters
  if(Array.isArray(p.nem)){ const L=p.nem.filter(x=>x&&typeof x.name==='string'&&typeof x.kind==='string').slice(0,SPK_PIT_NEM_MAX).map(x=>({name:cleanText(x.name).slice(0,40)||'Nameless',kind:x.kind,trait:TRAITS[x.trait]?x.trait:'',lvl:clamp(Math.floor(+x.lvl||1),1,999),w:clamp(Math.floor(+x.w||0),0,SPK_PIT_NEM_W-1),g:clamp(Math.floor(+x.g||0),0,GATE_N-1),v:Array.isArray(x.v)?x.v.filter(y=>typeof y==='string').map(cleanNick).filter(Boolean).slice(0,NEM_VMAX):[]})); if(L.length) o.nem=L; }
  if(p.take) o.take=1; if(Array.isArray(p.fd)&&p.fd.length>1&&p.fd.every(x=>Number.isInteger(x))) o.fd=p.fd.slice(0,4);
}
function spkSiteFix(s,t){ if(Array.isArray(s.b)&&t.fresh){ const b=s.b.filter(x=>x&&typeof x.k==='string'&&DUNGEONS.some(D=>D.mobs.some(m=>m[0]===x.k))).slice(0,MAP_BF_N[1]).map(x=>x.cd&&CORPSE_CONDS[x.cd]?{k:x.k,cd:x.cd}:{k:x.k}); if(b.length) t.b=b; } }   // mapFix: a crypt battlefield's dead
TIPS.push({id:'spokes',t:'The valley\'s people',m:'Nemeses do not stay in their gates now. Each week one walks a road toward the town: meet it on the road, or let it reach the town\'s edge and join the next siege. A village that fears you sends its own people to rob your crypt, and an apprentice born there can speak for you.',when:()=>S.mode==='town'&&spkOn()&&MAP_ON&&(S.nem||[]).some(nemOut)});
TIP_META.spokes=['sys','valleypeople'];
