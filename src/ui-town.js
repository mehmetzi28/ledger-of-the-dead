// R40: the Necropolis home: the buildings, the market and the black market, the Board and the dawn, the Pit, the crypt, the Library, the Temple and the siege lines.
function boonList(k,rank){ return '<ol class="boons">'+BOONS[k].map((b,i)=>'<li class="'+(i<rank?'ok':'dim')+'">'+b.t+'</li>').join('')+'</ol>'; }
function omenCallHTML(id){   // the Pantheon: tomorrow's omen, the calls and the ward (game-pantheon.js)
  const f=forecast(), dv=faithDev(), ch=bl('temple')>=3?'<div class="u-sub"><b>Temple chapel:</b> '+CHAPELS[id].name+': '+CHAPELS[id].d+'.</div>':'';
  if(!f) return ch+'<div class="u-sub"><b>Tomorrow:</b> your god shows you tomorrow\'s omen once a gate is cleared.</div>';
  const used=callUsed(), cost=freeCall()?'free (the Temple)':CALL_COST+' devotion';
  let b='';
  if(id==='dis') b='<button class="btn small" data-a="gcall"'+(canCall()?'':' disabled')+'>'+(profCall()?'Call a random omen &middot; free this week':'Your free call returns in '+(7-(S.day-S.faith.pc))+' days')+'</button>';
  else b=godOmens(id).map(o=>'<button class="btn small" data-a="gcall" data-k="'+o+'"'+(canCall(o)?'':' disabled')+'>Call '+OMENS[o].name+' &middot; '+cost+'</button>').join(' ')
    +(f.id?' <button class="btn small" data-a="gward"'+(canWard()?'':' disabled')+'>Ward it off &middot; '+CALL_COST+' devotion</button>':'');
  if(WX_ON&&WX_CALLS[id]){ const w=wxCallWhy(); b+=' <button class="btn small" data-a="wxcall"'+(w?' disabled title="'+w+'"':'')+'>Call '+WEATHER[WX_CALLS[id]].name.toLowerCase()+' skies for tomorrow</button>'; }   /* the gods' weather (game-wx.js) */
  return ch+'<div class="u-sub omen-fc"><b>Tomorrow:</b> '+(f.id?'<b>'+OMENS[f.id].name+'</b> <span>'+OMENS[f.id].desc+'</span>':'<span>no omen</span>')+(f.ward?' <span>(You warded off '+OMENS[f.ward].name+'.)</span>':'')+(used?' <span class="dim">You have spoken to your god today.</span>':'')+'</div><div class="btns">'+b+'</div>';
}
function faithHTML(){
  const id=faithOf();
  let h='<p class="group-h">The Pantheon &middot; faith</p>';
  if(!faithOpen()) return h+'<p class="lede">A ring of cracked altars at the edge of town. They will hear an oath once '+OPEN_AT.faith+' gates are cleared, from a necromancer of level '+FAITH_LV+' or more.</p>';
  if(id){ const F=FAITH[id], k=faithRank(), dv=Math.floor(faithDev()), nx=k<DEV_RANKS?(k+1)*DEV_STEP:null, pc=nx?Math.round((dv-k*DEV_STEP)/DEV_STEP*100):100;
    return h+'<div class="items"><div class="tt-row on god-'+id+'"><div><h4>'+F.name+' <span class="u-tag">rank '+k+'/'+DEV_RANKS+'</span></h4><div class="u-sub">'+F.domain+'. '+F.about+'</div>'
      +'<div class="dev-bar" title="'+dv+' devotion"><i style="width:'+pc+'%"></i></div><div class="u-sub">'+(nx?dv+' of '+nx+' devotion for rank '+(k+1)+'.':'Your devotion is complete ('+dv+' points).')+(S.faith.dday===S.day&&S.faith.dd?' Today: +'+Math.round(S.faith.dd)+'.':'')+'</div>'
      +'<div class="u-sub"><b>Vow:</b> '+F.vow+(S.faith.vb===S.day?' <span class="bad">Broken today.</span>':'')+'</div><div class="u-sub"><b>Deeds:</b> '+F.deeds+'</div>'+godsReachHTML(id)+boonList(id,k)+omenCallHTML(id)+'</div>'
      +'<button class="btn small warn" data-a="renounce"'+(S.gold<renounceCost()?' disabled':'')+'>'+(ui.confirm==='renounce'?'Confirm: renounce for '+renounceCost()+' gold':'Renounce &middot; '+gold(renounceCost()))+'</button></div></div>';
  }
  return h+brief('faith','Swear to a god. Devotion grows with the deeds they like, each rank opens a boon, and each god asks a vow. Renouncing costs gold and starts devotion over.','q-note')+'<div class="items">'
   +GODS.map(k=>{ const F=FAITH[k]; return '<div class="tt-row god-'+k+'"><div><h4>'+F.name+'</h4><div class="u-sub">'+F.domain+'. '+F.about+'</div><div class="u-sub"><b>Vow:</b> '+F.vow+'</div><div class="u-sub"><b>Deeds:</b> '+F.deeds+'</div>'+godsReachHTML(k)+boonList(k,0)+'</div>'
     +'<button class="btn small primary" data-a="swear" data-k="'+k+'">'+(ui.confirm==='swear'+k?'Confirm the oath':'Swear')+'</button></div>'; }).join('')+'</div>';
}
// ----- R40 PR B: the town plan. Twelve buildings, the market square, the Pit's ring and the crypt stair on fixed spots (TOWN_PLAN),
// in the valley map's style: a place grows with its level, an outline at level 0; smoke on a burnt building, grey for unpaid upkeep;
// dots for apprentices, the ally and the Reserve; a badge for something to do. Each place is a keyboard button (tsel opens its card).
const TOWN_PLAN={bell:[26,15],temple:[74,15],war:[26,31],altar:[74,31],yard:[18,47],market:[50,47],pit:[82,47],library:[26,63],forge:[74,63],
  apoth:[26,79],crypt:[66,79],stair:[84,79],embalm:[26,95],ossuary:[74,95],workshop:[50,103]};
const TP_PAGE={market:'market',pit:'pit',stair:'crypt'};   // the three places that are pages, not buildings
function tpBadge(k){   // something to do here (read only: the page never makes a week's commissions)
  if(BUILD[k]){ const c=buildCost(k); if(sg().dmg!==k&&c&&buildReady(k)&&S.gold>=c[0]&&(S.dust||0)>=c[1]) return 'You can build here';
    if(k==='embalm'&&typeof gardenOpen==='function'&&gardenOpen()&&gardenL().some(p=>{ const g=gGrowth(p); return g.lv>=2&&!g.rot; })) return 'A body is ripe in the garden';
    return ''; }
  if(k==='market') return S.comm&&Array.isArray(S.comm.list)&&S.comm.week===weekOf(S.day)&&S.comm.list.some((c,i)=>commCan(i))?'A commission is ready':'';
  if(k==='pit') return PIT_ON&&pitOpen()&&!pitFoughtToday()&&pitOpp()?'A bout is open today':'';
  if(k==='stair') return CRYPT_ON&&cryptOpen()&&S.crypt&&S.crypt.next<=S.day+1?(S.crypt.next<=S.day?'A raid comes tonight':'A raid comes tomorrow'):'';
  return '';
}
function tpOpen(k){ return BUILD[k]?bOpen(k):k==='market'?townOpen():k==='pit'?!!(PIT_ON&&pitOpen()):k==='stair'?!!(CRYPT_ON&&cryptOpen()):false; }
function tpLabel(k){
  const B=BUILD[k], b=tpBadge(k);
  if(!B) return (k==='market'?'The market square':k==='pit'?'The Bone Pit':'The crypt beneath')+(b?', '+b.toLowerCase():'');
  const lv=blRaw(k), st=sg().dmg===k?'burnt in the siege':S.unpaid&&S.unpaid[k]?'upkeep unpaid':lv?'':'not built yet';
  return B.name+', level '+lv+(st?', '+st:'')+(b?', '+b.toLowerCase():'');
}
function townPlanHTML(sel){
  const keys=Object.keys(TOWN_PLAN).filter(tpOpen);
  let h='<svg class="tplan" viewBox="0 0 100 118" role="group" aria-label="Plan of the town"><defs><radialGradient id="tpg" cx="50%" cy="50%" r="70%"><stop offset="0" stop-color="#2c241b"/><stop offset="1" stop-color="#120e0a"/></radialGradient></defs>'
    +'<rect width="100" height="118" rx="2" fill="url(#tpg)"/><path class="tp-wall" d="M6 4H44M56 4H94V114H56M44 114H6V4"/><text class="tp-gate" x="50" y="5.4">North gate</text><text class="tp-gate" x="50" y="116.6">River gate</text>'
    +'<path class="tp-road" d="M50 7V111.5M18 47H82M26 15V95M74 15V95"/>';   /* the road stops short of the gate names */
  for(const k of keys){ const [x,y]=TOWN_PLAN[k], B=BUILD[k], lv=B?blRaw(k):1, dmg=B&&sg().dmg===k, up=B&&S.unpaid&&S.unpaid[k], b=tpBadge(k), V=B&&VB_SHAPE[k], s=B?(lv?9+lv*1.6:10):0;
    const name=B?B.name:k==='market'?'Market':k==='pit'?'The Pit':'Crypt stair', on=B&&k===sel;
    h+='<g class="tp-p'+(B?' tp-b':' tp-x tp-'+k)+(B&&!lv?' tp-0':'')+(dmg?' tp-dmg':'')+(up?' tp-up':'')+(on?' sel':'')+'" data-a="tsel" data-k="'+k+'" tabindex="0" role="button" aria-label="'+tpLabel(k)+'"'+(B?' aria-pressed="'+on+'"':'')+' transform="translate('+x+' '+y+')"><title>'+tpLabel(k)+'</title>';
    if(V) h+='<path class="tp-sh" d="'+V.d+'" transform="translate('+(-s/2)+' '+(-s*.6)+') scale('+(s/100)+')"/>';
    else if(k==='market') h+='<circle class="tp-sq" r="5"/><circle class="tp-sq2" r="1.4"/>';
    else if(k==='pit') h+='<circle class="tp-ring" r="4.6"/><circle class="tp-ring2" r="2.4"/>';
    else h+='<path class="tp-st" d="M-4 3H4M-3 1H3M-2-1H2M-1-3H1"/>';
    if(dmg) h+='<path class="tp-smoke" d="M0-6C-2-9 2-10 0-13M3-5C1-8 5-9 3-12"/>';
    if(b) h+='<circle class="tp-bdg" cx="'+(B?s/2:4.5)+'" cy="-4.6" r="1.5"/>';
    h+='<text class="tp-n" y="'+(B?s*.4+3:8.4)+'">'+name+(B?' <tspan>'+lv+'</tspan>':'')+'</text></g>'; }
  // people: apprentices at the Library, the ally at the north gate, the Reserve in the Yard (at most 12 dots)
  // two columns of dots beside the building (dx: which side), clear of the names above and below it
  const dots=(n,[x,y],c,t,dx)=>{ let r=''; for(let i=0;i<Math.min(12,n);i++) r+='<circle class="tp-dot '+c+'" cx="'+(x+dx+(i%2)*2*Math.sign(dx))+'" cy="'+(y-5+Math.floor(i/2)*2)+'" r=".7"/>'; return n?'<g aria-hidden="true"><title>'+t+'</title>'+r+'</g>':''; };
  if(keys.includes('library')&&typeof apprL==='function') h+=dots(apprL().length,TOWN_PLAN.library,'ap',apprL().length+' apprentice'+(apprL().length>1?'s':''),9);
  if(keys.includes('yard')) h+=dots((S.reserve||[]).length,TOWN_PLAN.yard,'rs','The Reserve: '+(S.reserve||[]).length,-8);
  if(typeof allyOn==='function'&&allyOn()) h+='<g class="tp-ally" aria-hidden="true"><title>'+S.ally.name+', your ally</title><circle cx="57" cy="8" r="1.1"/></g>';
  return '<div class="tplan-wrap">'+h+'</svg></div>';
}
function buildHTML(){
  const P=S.player;
  let h='<section class="win" aria-labelledby="h-bld"><h2 class="win-h" id="h-bld">The town</h2><h3 class="win-title">You have '+gold(S.gold)+' and '+dust(S.dust||0)+'</h3>'
   +brief('town','Build up the necropolis. Each building has '+BUILD_MAX+' levels and its bonus lasts for the rest of this game. The higher levels need bone dust, which you get by salvaging gear on the Gear page.','lede');
  if(ui.msg&&ui.msg.mk) h+='<div class="note '+(ui.msg.c||'')+'"><i>Town</i><span>'+ui.msg.m+'</span></div>';
  h+=siegeTownHTML()+dreadHTML();
  const so=siegeOpen(), keys=Object.keys(BUILD).filter(bOpen), sel=keys.includes(ui.bsel)?ui.bsel:sg().dmg||keys[0], list=!!ui.tlist; scThumbs();
  // the village: one painted building per BUILD entry, a button that opens that building's row below; List shows every row at once
  const plan=VIEW.tmap!=='list'&&!list;   // R40: the plan on wide screens (the village strip on phones); List keeps today's strip everywhere
  if(plan) h+='<div class="tp-lay">'+townPlanHTML(sel);
  h+='<div class="village gs-vil'+(list?' listed':'')+(plan?' tp-phone':'')+'" role="group" aria-label="Buildings">'+keys.map(k=>{ const lv=blRaw(k), dmg=sg().dmg===k, c=buildCost(k), can=c&&!dmg&&S.gold>=c[0]&&(S.dust||0)>=c[1];
     return '<button class="vb'+(lv?' built':'')+(dmg?' dmg':'')+(can?' can':'')+'" data-a="bsel" data-k="'+k+'" aria-pressed="'+(!list&&k===sel)+'">'+vbIcon(k,dmg?0:lv)
      +'<span class="vb-n">'+BUILD[k].name+'</span><span class="vb-lv">Level '+lv+'/'+BUILD_MAX+'</span>'+'<span class="vb-st'+(dmg?' bad">Damaged':can?' ok">Can build':'">')+'</span>'+'</button>'; }).join('')
   +'</div>';
  const tog='<p class="vb-tog"><button class="linkbtn" data-a="bsel" data-k="list" aria-pressed="'+list+'">Show every building as a list</button> <button class="linkbtn" data-a="tmap" aria-pressed="'+(VIEW.tmap!=='list')+'">'+(VIEW.tmap==='list'?'Show the plan of the town':'Show the buildings as a strip')+'</button></p>';
  if(!plan) h+=tog;
  h+='<div class="items">'+keys.filter(k=>list||k===sel).map(k=>{ const B=BUILD[k], lv=blRaw(k), dmg=sg().dmg===k, c=buildCost(k), can=c&&S.gold>=c[0]&&(S.dust||0)>=c[1];
    return '<div class="tt-row bld'+(dmg?' b-dmg':'')+'"><div><h4>'+B.name+' <span class="u-tag">Level '+lv+'/'+BUILD_MAX+'</span>'+(dmg?' <span class="u-tag bad">Damaged</span>':'')+'</h4>'+(i=>i<0?'<div class="u-sub">'+B.desc+'</div>':detl('b'+k,B.desc.slice(0,i+1),B.desc,'u-sub'))(B.desc.indexOf('. '))+''+(lv?'<div class="u-sub b-now">Now: '+(dmg?'nothing until it is repaired':B.now(lv))+'.</div>'+(so&&SIEGE_PERK[k]?'<div class="u-sub b-siege">Siege: '+(dmg?'nothing until it is repaired':SIEGE_PERK[k].t(lv))+'.</div>':''):'')+'</div>'
     +(dmg?'<span class="u-tag bad">Repair first</span>':c&&!buildReady(k)?'<span class="u-tag">Level 4 waits for the Throne of Ash</span>':c?'<button class="btn small primary" data-a="build" data-k="'+k+'"'+(can?'':' disabled')+'>'+(lv?'Upgrade':'Build')+' &middot; '+gold(c[0])+(c[1]?' + '+dust(c[1]):'')+'</button>':'<span class="u-tag ok">Complete</span>')+'</div>'+bldExtra(k); }).join('')+'</div>';
  if(plan) h+='</div>'+tog;
  return h+'</section>';
}
// ----- the necropolis grows (game-town2.js): specializations and what each new building lets you do
function bldExtra(k){
  if(!blRaw(k)) return ''; let h=upkeepLine(k);
  if(SPEC[k]){ const done=[3,5].filter(lv=>S.spec&&S.spec[k]&&S.spec[k][lv]).map(lv=>'<b>'+specName(k,lv,S.spec[k][lv])+'</b>: '+SPEC[k][lv][S.spec[k][lv]==='a'?0:1][1]);
    if(done.length) h+='<div class="u-sub b-now">'+done.join(' ')+'</div>';
    for(const lv of specPend(k)) h+='<p class="q-note">Level '+lv+': choose a specialization. It is final for this cycle.</p><div class="btns">'+['a','b'].map((c,i)=>'<button class="btn small" data-a="spec" data-k="'+k+'|'+lv+'|'+c+'" title="'+SPEC[k][lv][i][1]+'">'+SPEC[k][lv][i][0]+'</button>').join('')+'</div>'+'<p class="u-sub">'+SPEC[k][lv].map(x=>'<b>'+x[0]+'</b>: '+x[1]).join(' ')+'</p>'; }
  if(k==='library'&&(apprOpen()||RESEARCH_ON)) h+='<p class="u-sub">Apprentices and research: <button class="linkbtn" data-a="tab" data-k="library">the Library page</button>.</p>';   /* R40: their own page in the Necropolis */
  if(k==='library'&&bl('library')>=2){ const c=respecCost(), rd=respecReady(), conf=ui.confirm==='respec';
    h+='<div class="btns"><button class="btn small'+(conf?' warn':'')+'" data-a="respec"'+(rd&&S.gold>=c.g&&(S.dust||0)>=c.d?'':' disabled')+'>'+(conf?'Confirm: every stat point comes back':'Respec your stats &middot; '+(c.g?gold(c.g)+' + '+dust(c.d):'free the first time'))+'</button>'+(rd?'':'<span class="u-sub">Once every '+RESPEC_DAYS+' days.</span>')+'</div>'; }
  if(k==='embalm'){ const L=S.embalm||[]; h+='<p class="u-sub">Kept bodies '+L.length+'/'+embHold()+'. Each run keeps '+embCap()+'.</p>'+L.map((x,i)=>'<div class="b-row"><span>'+x.c.name+' &middot; Lv '+x.c.lvl+'</span><span class="u-sub">spoils in '+Math.max(0,embDays(bl('embalm'))-(S.day-x.day))+' days</span><button class="btn small primary" data-a="embraise" data-k="'+i+'"'+(armyUsed()<slots()?'':' disabled title="Your army is full"')+'>Raise &middot; '+raiseChanceEmb(x.c)+'%</button>'+(gardenOpen()?'<button class="btn small" data-a="plant" data-k="'+i+'"'+(gardenL().length<gardenPlots()?'':' disabled title="Every plot is taken"')+'>Plant</button>':'')+'</div>').join('')+(gardenOpen()?'<p class="u-sub">The grave garden: <button class="linkbtn" data-a="tab" data-k="garden">its page in the Army</button>.</p>':''); }   /* R40 */
  if(k==='embalm') h+=psSaltBtn();   /* R33 */
  if(k==='workshop'&&consOpen()) h+='<p class="u-sub">Sew and cut: <button class="linkbtn" data-a="tab" data-k="workshop">the Workshop page in the Army</button>.</p>';   /* R40 */
  if(k==='yard') h+=psDrillHTML()+retireHTML();   /* bloodlines (game-lines.js) */
  if(k==='yard'&&hasSpec('yard',5,'b')&&(S.reserve||[]).length) h+='<p class="u-sub">Grave Market: sell a Reserve minion.</p><div class="btns">'+S.reserve.filter(m=>!m.lk&&!m.cons).map(m=>'<button class="btn small" data-a="yardsell" data-k="'+m.uid+'">'+m.nick+' &middot; '+gold(Math.round(yardPrice(m)))+'</button>').join('')+'</div>';
  if(k==='temple'&&phylOn()){ const conf=ui.confirm==='shatter'; h+='<p class="u-sub ph-sh">The priests can break the vessel that holds your soul: corruption goes to 0, and Death\'s Door is gone.</p><div class="btns"><button class="btn small'+(conf?' warn':'')+'" data-a="phylshatter"'+(S.gold>=PHYL_SHATTER?'':' disabled title="Not enough gold"')+'>'+(conf?'Confirm: shatter the phylactery':'Shatter the phylactery &middot; '+gold(PHYL_SHATTER))+'</button></div>'; }
  if(k==='temple'&&bl('temple')>=5) h+='<div class="btns"><button class="btn small" data-a="callomen"'+(omenReady()?'':' disabled')+'>Call a new omen'+(omenReady()?'':' &middot; once a week')+'</button></div>';
  return h;
}
function apprHTML(){   // the Library: apprentices, their armies and tasks
  if(!APPR_ON||!apprOpen()) return ''; const L=apprL(), c=S.apprCand, why=apprRecruitWhy(), sel=ui.apsel;
  let h='<p class="group-h">Apprentices '+L.length+'/'+Math.max(apprCap(),L.length)+'</p>';
  if(c&&L.length<apprCap()) h+='<div class="b-row ap-cand"><span>'+c.n+', '+APPR_FROM[c.o]+'</span> <span class="u-tag">'+APPR_TEMPS[c.t].name+'</span><button class="btn small primary" data-a="aprec"'+(why?' disabled title="'+why+'"':'')+'>Take as apprentice &middot; '+gold(apprCost())+'</button><span class="u-sub">'+APPR_TEMPS[c.t].good+' <i>'+APPR_TEMPS[c.t].bad+'</i></span></div>';
  else if(why&&!L.length) h+='<p class="u-sub">'+why+'</p>';
  return h+L.map((a,i)=>{ const T=APPR_TEMPS[a.t], t=a.task, conf=ui.confirm==='apdis'+i, odds=t&&['farm','climb','hold'].includes(t.k)?' <span class="u-sub">'+Math.round(apprOdds(a)*100)+'%</span>':t&&t.k==='exp'&&RK[t.di]?' <span class="u-sub">'+Math.round(spkExpOdds(a,t.di)*100)+'%</span>':t&&t.k==='pit'&&pitOpen()&&pitNext()!=null?' <span class="u-sub">'+Math.round(spkApprPitOdds(a)*100)+'%</span>':'';
    const tname=!t?'Resting':t.k==='farm'?'Farming the '+DUNGEONS[t.di].name:t.k==='study'?'Studying the '+t.kind:t.k==='climb'?'Climbing Tower floors '+apprClimbF()+'+':t.k==='exp'&&DUNGEONS[t.di]?'Leading an expedition to the '+DUNGEONS[t.di].name:APPR_TASKS[t.k];
    let r='<div class="ap-card"><div class="b-row"><span><b>'+a.n+'</b> <span>Lv '+a.lvl+'</span> <span class="u-tag">'+T.name+'</span>'+(a.p?' <span class="u-tag" title="'+APPR_PATH[a.p].d+'">'+APPR_PATH[a.p].name+'</span>':'')+(apprDevoted(a)?' <span class="u-tag">Devoted</span>':'')+'</span><span><span class="u-sub">'+tname+'</span>'+odds+'</span></div>'
     +'<div class="u-sub">Loyalty '+a.loy+'/100</div><div class="bar ap-loy"><i class="fill'+(a.loy<25?' bad':'')+'" style="width:'+a.loy+'%"></i></div>'
     +'<div class="u-sub"><span>Their dead '+(a.army||[]).length+'/'+apprArmyMax(a)+'</span> '+((a.army||[]).map(m=>'<span>'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</span> <button class="btn tiny" data-a="aptake" data-k="'+i+'|'+m.uid+'" title="Back to you">&times;</button>').join(' ')||'<span>none yet</span>')+'</div>';
    const tk=[['rest','Rest',''],...apprFarmGates().map(di=>['farm|'+di,'Farm: '+DUNGEONS[di].name,'']),['tend','Tend the garden',apprTaskWhy('tend')],['hold','Hold the walls',apprTaskWhy('hold')],['climb','Climb the Tower',apprTaskWhy('climb')]].concat(SPOKES_ON?[['crypt',APPR_TASKS.crypt,apprTaskWhy('crypt')||((a.army||[]).length?'':'Give them a minion first.')],['pit',APPR_TASKS.pit,apprTaskWhy('pit')||((a.army||[]).length?'':'Give them a minion first.')]].concat(a.p&&(a.army||[]).length?raidGates().map(di=>['exp|'+di,'Expedition: '+DUNGEONS[di].name+' &middot; '+Math.round(spkExpOdds(a,di)*100)+'%','']):[]):[]);   /* R34 (game-spokes.js) */
    r+='<div class="btns">'+tk.map(([k,n,w])=>{ const on=k==='rest'?!t:t&&(t.k+(t.di!=null&&(t.k==='farm'||t.k==='exp')?'|'+t.di:''))===k; return '<button class="btn small'+(on?' primary':'')+'" data-a="apset" data-k="'+i+'|'+k+'"'+(w?' disabled title="'+w+'"':'')+'>'+n+(k.startsWith('farm')?' &middot; '+Math.round(apprOdds(a,{k:'farm',di:+k.split('|')[1]})*100)+'%':'')+'</button>'; }).join('')
     +(bl('library')?'<button class="btn small'+(t&&t.k==='study'?' primary':'')+'" data-a="apsel" data-k="s'+i+'"'+(apprStudyKinds().length?'':' disabled')+'>Study&hellip;</button>':'')+'</div>';
    if(sel==='s'+i) r+='<div class="btns">'+apprStudyKinds().slice().sort((x,y)=>(S.kills[x]|0)-(S.kills[y]|0)).slice(0,10).map(k=>'<button class="btn small" data-a="apset" data-k="'+i+'|study|'+k+'">'+k+' &middot; '+(S.kills[k]|0)+' kills</button>').join('')+'</div>';
    const pool=S.army.concat(S.reserve||[]).filter(apprGiveable), full=(a.army||[]).length>=apprArmyMax(a);
    r+='<div class="btns"><button class="btn small" data-a="apsel" data-k="g'+i+'"'+(full||!pool.length?' disabled':'')+'>Give a minion&hellip;</button><button class="btn small" data-a="apgift" data-k="'+i+'"'+(apprGiftCan(a)?'':' disabled')+' title="Loyalty +'+APPR_GIFT+', once a day">Gift &middot; '+gold(apprGiftCost(a))+'</button><button class="btn small'+(conf?' warn':'')+'" data-a="apdis" data-k="'+i+'">'+(conf?'Confirm: let '+a.n+' go':'Dismiss')+'</button></div>';
    if(!a.p&&(a.lvl|0)>=APPR_ORD_LV){ const w=apprOrdWhy(a); r+='<div class="btns"><span class="u-sub">Ordain &middot; '+gold(APPR_ORD_G)+':</span>'+Object.keys(APPR_PATH).map(p=>'<button class="btn small" data-a="apord" data-k="'+i+'|'+p+'"'+(w?' disabled title="'+w+'"':' title="'+APPR_PATH[p].d+'"')+'>'+APPR_PATH[p].name+'</button>').join('')+'</div>'; }
    if(sel==='g'+i&&!full) r+='<div class="btns">'+pool.map(m=>'<button class="btn small" data-a="apgive" data-k="'+i+'|'+m.uid+'">'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</button>').join('')+'</div>';
    if((a.log||[]).length) r+='<div class="u-sub ap-log">'+a.log.map(x=>'Day '+x.d+': '+a.n+' '+x.m).join('<br>')+'</div>';
    return r+'</div>'; }).join('');
}
function retireHTML(){   // the Charnel Yard: retire an Elder or older minion into its line
  if(!LINES_ON) return ''; const L=S.army.concat(S.reserve||[]).filter(m=>lineCan(m)&&!m.lk&&!m.wall); if(!L.length) return '';
  return '<p class="u-sub">Retire an Elder or older minion: it leaves for the Memorial with a headstone and counts twice in its line.</p>'+L.map(m=>{ const k=lineKind(m), conf=ui.confirm==='retire'+m.uid;
    return '<div class="b-row"><span>'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</span><button class="btn small'+(conf?' warn':'')+'" data-a="retire" data-k="'+m.uid+'">'+(conf?'Confirm: retire '+m.nick:'Retire')+'</button><span class="u-sub">'+(lineTxt(k)||'No line yet')+' &rarr; '+Math.min(LINE_CAP,lineN(k)+2)+'</span></div>'; }).join('');
}
function raiseChanceEmb(c){ EMB_RAISING=true; try{ return raiseChance(Object.assign({},c,hasSpec('embalm',5,'b')?{lvl:Math.min(S.player.lvl+2,c.lvl+3)}:{})); } finally{ EMB_RAISING=false; } }
function spiritsHTML(){
  if(!SPIRIT_ON) return ''; const ks=Object.keys(S.spirits||{}).filter(k=>S.spirits[k]>0).sort(), sel=ks.includes(ui.spk)?ui.spk:null, alt=bl('altar')>0;
  let h='<p class="group-h">Spirit Ledger &middot; '+(S.essence||0)+' Soul Essence</p>'+brief('spirits','A body that fails its raise leaves a spirit of its kind '+Math.round(SPIRIT_CH*100)+'% of the time ('+Math.round(SPIRIT_CH_ELITE*100)+'% an elite, always a boss), if its kind has a kit or is a boss. Spirits ride in the lantern ('+LANTERN+' places, '+(LANTERN+LANTERN_ALT)+' with the Altar at level '+LANTERN_ALT_LV+') and bank here when you come home; a run that falls loses them. At the Altar a spirit binds into a piece of gear as its soul socket: the kind\'s kit gives the power, by slot. Its strength grows with the spirit\'s gate and the kind\'s bestiary mastery (Ledgered x1.5). Rebinding destroys the old spirit. Every three Souls you did not spend in a run bank as one Soul Essence, which empowers a socket (+'+Math.round(SO_EMP*100)+'% a step, up to +'+Math.round(SO_EMP*SO_EMP_MAX*100)+'%).','q-note');
  if(!alt) h+='<p class="q-note">Build the Altar to bind spirits.</p>';
  if(!ks.length) h+='<p class="lede">No spirits yet. Failed raises leave them.</p>';
  else h+='<div class="chips">'+ks.map(k=>{ const p=spiritParse(k); return '<button class="btn small'+(k===sel?' primary':'')+'" data-a="spk" data-k="'+k+'" aria-pressed="'+(k===sel)+'">'+p.n+' ('+RANKS[p.t]+') &times;'+S.spirits[k]+'</button>'; }).join('')+'</div>';
  if(sel){ const p=spiritParse(sel);
    h+='<div class="q-note">'+p.n+': '+(soKitName(p.n))+'. '+GEAR_SLOTS.map(sl=>'<b>'+SLOTS[sl]+'</b>: '+(soPowTxt(p.n,sl,p.t)||'no power')).join(' &middot; ')+'</div>';
    { const ww=wispWhy(sel), K=spellKit(sel); h+='<div class="btns"><button class="btn small" data-a="spslot" data-k="'+sel+'"'+(spellsL().length>=SPELL_MAX?' disabled':'')+' title="'+(K?SPELL[K].d:'')+'">Slot as a spell ('+spellsL().length+'/'+SPELL_MAX+')</button>'
      +(spiritBoss(p.n)?'':'<button class="btn small" data-a="wisp" data-k="'+sel+'"'+(ww?' disabled title="'+ww+'"':'')+'>Free as a wisp ('+WISP_TXT[WISP_OF[KIT_OF[p.n]]]+') &middot; '+WISP_ESS+' essence</button>')+'</div>'; }
    const gear=GEAR_SLOTS.map(sl=>S.equip[sl]).filter(Boolean).concat(S.inv.filter(it=>ITEM[it.id]&&GEAR_SLOTS.includes(ITEM[it.id].slot)));
    h+='<div class="items">'+gear.map(it=>{ const why=soBindWhy(sel,it), worn=GEAR_SLOTS.some(sl=>S.equip[sl]===it);
      return '<div class="tt-row"><div><h4>'+ITEM[it.id].name+(worn?' <span class="u-tag">worn</span>':'')+'</h4><div class="u-sub">'+SLOTS[ITEM[it.id].slot]+(it.so?' &middot; holds '+it.so.n+'\'s spirit (rebinding destroys it)':'')+'</div></div><button class="btn small'+(why?'':' primary')+'" data-a="sobind" data-k="'+sel+'|'+it.u+'"'+(why?' disabled title="'+why+'"':'')+'>Bind</button></div>'; }).join('')+'</div>'; }
  if(spellsL().length) h+='<p class="group-h">Spirit spells &middot; '+spellsL().length+'/'+SPELL_MAX+'</p><div class="items">'+spellsL().map((k,i)=>{ const K=spellKit(k), p=spiritParse(k); return '<div class="tt-row"><div><h4>'+p.n+' ('+RANKS[p.t]+')</h4><div class="u-sub">'+SPELL[K].d+'</div></div><button class="btn small" data-a="spun" data-k="'+i+'">Unslot</button></div>'; }).join('')+'</div>';
  if(S.wisps) h+='<p class="group-h">Wisps &middot; '+wispN()+'/'+WISP_MAX+'</p><p class="q-note">'+Object.keys(WISP_TXT).filter(x=>wispB(x)).map(x=>WISP_TXT[x].replace('1%',wispB(x)+'%')).join(' &middot; ')+'</p>';
  { const bc=bossCallable(); if(bc.length) h+='<p class="group-h">Call a boss back &middot; '+BOSS_CALL+' essence</p><div class="chips">'+bc.map(n=>'<button class="btn small" data-a="bcall" data-k="'+n+'"'+(bossCallWhy(n)?' disabled':'')+'>'+n+'</button>').join('')+'</div>'; }
  const so=GEAR_SLOTS.map(sl=>S.equip[sl]).filter(it=>it&&it.so).concat(S.inv.filter(it=>it.so));
  if(so.length) h+='<p class="group-h">Soul sockets</p><div class="items">'+so.map(it=>{ const c=soEmpCost(it);
    return '<div class="tt-row"><div><h4>'+ITEM[it.id].name+'</h4><div class="u-sub">'+soLineHTML(it)+'</div></div>'+(c==null?'<span class="u-tag ok">Fully empowered</span>':'<button class="btn small" data-a="soemp" data-k="'+it.u+'"'+((S.essence||0)<c?' disabled':'')+'>Empower &middot; '+c+' essence</button>')+'</div>'; }).join('')+'</div>';
  return h;
}
// ----- R27: the Bone Pit (game-pit.js)
function pitHTML(){
  if(!PIT_ON||S.mode!=='town'||!pitOpen()) return ''; const P=pitSt(), O=pitOpp(), i=O?O.i:null;
  let h='<section class="win pit-w" aria-labelledby="h-pit"><h2 class="win-h" id="h-pit">The Bone Pit<span class="fold-sum">'+(pitNext()==null?'Champion of the Pit':PIT_RANKS[pitRankOf(pitNext())]+' '+(pitNext()%6+1)+'/6')+' &middot; '+(P.tok|0)+' tokens</span></h2>'
   +brief('pit','Once a day your dead fight another keeper\'s champions here, at their real stats. You give one order before the bout; the hero does not fight. Nothing shatters in the Pit. A win climbs the ladder of thirty champions and pays gold, Pit Tokens and Pit XP; a loss pays a little XP. Tokens buy a trait reroll ('+PIT_REROLL+') or a beaten champion\'s body ('+PIT_BODY+').','q-note');
  if(P.last){ const L=P.last, C=PIT_CHAMPS[L.i];
    h+='<div class="note '+(L.won?'ok':'bad')+'"><i>Last bout</i><span>'+(L.won?'You beat ':'You lost to ')+C[0]+' in '+L.turns+' turn'+(L.turns===1?'':'s')+(L.won?': +'+L.g+' gold, +'+L.tk+' tokens':'')+(L.ups?', '+L.ups+' level'+(L.ups>1?'s':'')+' gained':'')+'.'+(L.bet?' Your bet of '+L.bet+' gold '+(L.bw>0?'pays '+(L.bw+L.bet)+'.':'is lost.'):'')+(L.note?' '+L.note:'')+'</span></div>'
     +detl('pitlog','The bout, blow by blow',L.log.map(x=>'<div class="u-sub">Turn '+x[0]+': '+x[1]+' '+(x[2]==='falls'?'falls':x[2]+' '+x[3]+(x[2]==='heals'?' for ':' for ')+x[4])+'</div>').join(''),'pit-log'); }
  if(P.crown) h+='<p class="q-note ok">The Crown of the Pit: your fighters are '+Math.round(PIT_CROWN*100)+'% stronger here.</p>';
  if(P.tour&&!P.tour.out&&!P.tour.won&&S.day<=P.tour.d+2) h+='<p class="group-h">Tournament &middot; '+['quarter-finals','semi-finals','final'][Math.min(2,P.tour.r)]+'</p><p class="q-note">'+P.tour.b.map(x=>x===-1?'<b>You</b>':PIT_CHAMPS[x][0]).join(' &middot; ')+'</p>';
  if(O&&O.k==='rematch') h+='<div class="btns"><span class="q-note">'+PIT_CHAMPS[i][0]+' calls you back for a rematch (until day '+(P.ch.d+6)+').</span><button class="btn small warn" data-a="pitdecl">Decline (a step down)</button></div>';
  if(pitStepSt()) return h+pitStepHTML()+'</section>';   /* R39: a bout turn by turn */
  if(i!=null){ const C=O.k==='nem'?[spkPitNems()[O.j].name,null,spkPitNems()[O.j].lvl]:PIT_CHAMPS[i], F=O.k==='nem'?spkPitNemFoes(O):pitChamp(i), n=pitOppSize(O), sel=(ui.pitSel||[]).filter(u=>pitPool().some(m=>m.uid===u)), tac=PIT_TAC[ui.pitTac]?ui.pitTac:'none', why=pitWhy(sel);
    h+='<p class="group-h">Next: '+C[0]+' &middot; '+n+'v'+n+' &middot; level '+C[2]+'</p><div class="items">'+F.map(f=>'<div class="tt-row"><div><h4>'+f.kind+(f.tr?' <span class="u-tag">'+PIT_TR[f.tr]+'</span>':'')+'</h4><div class="u-sub">'+ROLES[f.role].label+' &middot; ATK '+f.atk+' &middot; HP '+f.maxHp+'</div></div></div>').join('')+'</div>';
    h+='<p class="group-h">Your fighters &middot; '+sel.length+'/'+n+'</p><div class="chips">'+pitPool().sort((a,b)=>mPower(b)-mPower(a)).slice(0,24).map(m=>{ const on=sel.includes(m.uid); return '<button class="btn small'+(on?' primary':'')+'" data-a="pitpick" data-k="'+m.uid+'" aria-pressed="'+on+'">'+m.nick+' &middot; Lv '+m.lvl+' '+ROLES[m.role].label+'</button>'; }).join('')+'</div>';
    h+='<div class="chips">'+Object.keys(PIT_TAC).map(k=>'<button class="btn small'+(k===tac?' primary':'')+'" data-a="pittac" data-k="'+k+'" aria-pressed="'+(k===tac)+'" title="'+PIT_TAC[k].d+'">'+PIT_TAC[k].name+'</button>').join('')+'</div>'
     +(function(){ const bf=[0,.05,.1].includes(ui.pitBet)?ui.pitBet:0, amt=Math.floor((S.gold||0)*bf), p=amt&&!why?pitOdds(pitMine(sel),pitChamp(i),tac,i):0;
        return '<div class="chips"><span class="q-note">Bet:</span>'+[0,.05,.1].map(f=>'<button class="btn small'+(f===bf?' primary':'')+'" data-a="pitbet" data-k="'+f+'" aria-pressed="'+(f===bf)+'">'+(f?Math.floor((S.gold||0)*f)+' gold':'None')+'</button>').join('')+(p?'<span class="q-note">Odds '+Math.round(p*100)+'%: a win pays '+pitPay(amt,p)+'.</span>':'')+'</div>'; })()
     +'<div class="btns"><button class="btn'+(O.k==='tour'?'':' primary')+'" data-a="pitgo"'+(why?' disabled title="'+why+'"':'')+'>Fight</button><button class="btn'+(O.k==='tour'?' primary':'')+'" data-a="pitstep"'+(why?' disabled title="'+why+'"':'')+' title="Give a new order each turn">Fight turn by turn</button>'+(pitFoughtToday()?'<span class="q-note">One bout a day. Come back tomorrow.</span>':'')+'</div>'; }
  { const [a,b]=pitExhibit(), p=pitExOdds(), amt=Math.floor((S.gold||0)*([.05,.1].includes(ui.pitBet)?ui.pitBet:.05));
    h+='<p class="group-h">Exhibition &middot; '+PIT_CHAMPS[a][0]+' against '+PIT_CHAMPS[b][0]+'</p>'+(P.exD===S.day&&P.ex?'<p class="q-note">'+PIT_CHAMPS[P.ex.won?P.ex.a:P.ex.b][0]+' won. Your bet '+(P.ex.d>0?'paid '+(P.ex.d+P.ex.bet)+' gold.':'was lost.')+'</p>'
      :'<div class="chips">'+[0,1].map(sd=>{ const q=sd?1-p:p; return '<button class="btn small" data-a="pitex" data-k="'+sd+'"'+(amt<1?' disabled':'')+'>Bet '+amt+' on '+PIT_CHAMPS[sd?b:a][0]+' ('+Math.round(q*100)+'%, pays '+pitPay(amt,q)+')</button>'; }).join('')+'</div>'); }
  h+=spkPitHTML();   /* R34 PR B (ui-map.js) */
  const beat=P.beat||[];
  if((P.tok|0)>=PIT_REROLL||beat.length){ h+='<p class="group-h">Token shop</p>';
    const bodies=beat.filter(b=>!(P.bodies||[]).includes(b)); if(bodies.length) h+='<div class="chips">'+bodies.map(b=>'<button class="btn small" data-a="pitbody" data-k="'+b+'"'+(pitBodyWhy(b)?' disabled title="'+pitBodyWhy(b)+'"':'')+'>'+PIT_CHAMPS[b][0]+'\'s body &middot; '+PIT_BODY+' tokens</button>'+psCutBtn(b)).join('')+'</div>';
    h+=psHfHTML();
    const sel=(ui.pitSel||[]).map(u=>pitPool().find(m=>m.uid===u)).filter(Boolean)[0];
    h+=sel&&sel.traits&&sel.traits.length?'<div class="chips">'+sel.traits.map((t,ti)=>t==='commander'?'':'<button class="btn small" data-a="pitrr" data-k="'+sel.uid+'|'+ti+'"'+((P.tok|0)<PIT_REROLL?' disabled':'')+'>Reroll '+sel.nick+'\'s '+TRAITS[t].name+' &middot; '+PIT_REROLL+' tokens</button>').join('')+'</div>':'<p class="q-note">Pick a fighter to reroll one of their traits.</p>'; }
  return h+'</section>';
}
// ===== R29: the crypt beneath (game-crypt.js) =====
function cryptHTML(){
  if(!CRYPT_ON||S.mode!=='town'||!cryptOpen()) return ''; const C=S.crypt||{rooms:[{t:'treasure',tr:[]}],share:.1,next:S.day+CR_GAP[1]}, sel=Math.min(C.rooms.length-1,Math.max(0,ui.crSel|0)), R=C.rooms[sel], L=(C.log||[])[0];
  let h='<section class="win crypt-w" aria-labelledby="h-crypt"><h2 class="win-h" id="h-crypt">The crypt beneath<span class="fold-sum">'+C.rooms.length+'/'+cryptCap()+' rooms &middot; '+(C.won|0)+' raids repelled</span></h2>'
   +brief('crypt','Tomb robbers come for the treasure room every few nights, never on a siege night. Lay out the rooms, post Reserve minions (three a room) and set traps (two a room). The raid plays out on its own; posted minions never shatter, but one that falls is out for a day.');
  if(crTonight()) h+='<div class="siege-warn" role="status"><b>Tomb robbers come for your crypt tonight.</b> '+(bl('bell')>=2&&spkArchNext(S.day)?'<span>'+spkArchNext(S.day).name+' may lead them.</span> ':'')+(crWatchWhy()?'<span class="u-sub">'+(S.crypt.watch===S.day?'You stand watch tonight.':crWatchWhy())+'</span>':'<button class="btn small" data-a="crwatch">Stand watch (a watch)</button>')+'</div>';
  else h+='<p class="u-sub">Next raid: in about '+Math.max(1,C.next-S.day)+' day'+(C.next-S.day===1?'':'s')+'.</p>';
  if(L) h+='<div class="note '+(L.won?'ok':'bad')+'"><i>Day '+L.day+'</i><span>'+crLine(L)+'</span></div>'+detl('crlog','The night, room by room',L.lines.map(x=>'<div class="u-sub">'+x+'</div>').join(''),'pit-log');
  h+='<div class="crypt-map" role="list">'+C.rooms.map((x,i)=>'<button class="btn small crypt-room'+(i===sel?' primary':'')+'" role="listitem" data-a="crsel" data-k="'+i+'" data-drop="'+i+'" title="'+CR_ROOM[x.t].d+'">'+(i+1)+'. '+CR_ROOM[x.t].name+' &middot; '+crPosts(i).length+'/'+CR_POST+' &middot; '+x.tr.length+'/'+CR_TRAPS+'</button>').join('<span aria-hidden="true">&rarr;</span>')+'</div>';
  h+='<p class="group-h">'+(sel+1)+'. '+CR_ROOM[R.t].name+'</p><p class="u-sub">'+CR_ROOM[R.t].d+'</p>';
  if(R.t!=='treasure') h+='<div class="btns">'+CR_TYPES.filter(t=>t!==R.t).map(t=>'<button class="btn small" data-a="crtype" data-k="'+sel+':'+t+'" title="'+CR_ROOM[t].d+'"'+(S.gold<CR_RETYPE?' disabled':'')+'>Make it a '+CR_ROOM[t].name+' &middot; '+CR_RETYPE+' gold</button>').join('')+'</div>';
  h+='<p class="group-h">Posts</p><div class="items">'+crPosts(sel).map(m=>'<div class="tt-row"><div><h4>'+m.nick+'</h4><small>'+m.kind+' &middot; '+m.role+' &middot; level '+m.lvl+(m.crOut>=S.day?' &middot; out for the day':'')+'</small></div><div class="btns"><button class="btn small" data-a="crpost" data-k="'+m.uid+':-1">Take off</button></div></div>').join('')+'</div>';
  if(crPosts(sel).length<CR_POST){ const free=(S.reserve||[]).filter(m=>crPostable(m)&&m.post==null).sort((a,b)=>mPower(b)-mPower(a)).slice(0,8);
    h+=free.length?'<div class="btns">'+free.map(m=>'<button class="btn small" data-a="crpost" data-k="'+m.uid+':'+sel+'" draggable="true" data-drag="crpost:'+m.uid+'">Post '+m.nick+' ('+m.role+')</button>').join('')+'</div>':'<p class="u-sub">No free minions in the Reserve.</p>'; }
  h+='<p class="group-h">Traps</p><div class="btns">'+R.tr.map(k=>'<button class="btn small warn" data-a="cruntrap" data-k="'+sel+':'+k+'" title="'+CR_TRAP[k].desc+'">'+CR_TRAP[k].name+' (take down)</button>').join('')
   +Object.keys(CR_TRAP).filter(k=>!R.tr.includes(k)).map(k=>{ const w=crTrapWhy(sel,k); return '<button class="btn small" data-a="crtrap" data-k="'+sel+':'+k+'" draggable="true" data-drag="crtrap:'+k+'" title="'+CR_TRAP[k].desc+(w?' '+w:'')+'"'+(w?' disabled':'')+'>'+CR_TRAP[k].name+' &middot; '+CR_TRAP[k].g+' gold'+(CR_TRAP[k].d?', '+CR_TRAP[k].d+' dust':'')+'</button>'+psTrapBtn(sel,k); }).join('')+'</div>';
  if(C.rooms.length<cryptCap()) h+='<p class="group-h">Dig a room ('+crRoomG()+' gold)</p><div class="btns">'+CR_TYPES.map(t=>{ const w=crAddWhy(t); return '<button class="btn small" data-a="cradd" data-k="'+t+'" title="'+CR_ROOM[t].d+(w?' '+w:'')+'"'+(w?' disabled':'')+'>'+CR_ROOM[t].name+'</button>'; }).join('')+'</div>';
  h+='<p class="group-h">The treasure room\'s share</p><div class="btns">'+CR_SHARES.map(v=>'<button class="btn small'+(C.share===v?' primary':'')+'" data-a="crshare" data-k="'+v+'">'+Math.round(v*100)+'% of your gold</button>').join('')+'<button class="btn small" data-a="crdef">Default layout</button></div>'
   +'<p class="u-sub">A bigger share draws more gold from the robbers you repel, and loses more when they get through.</p></section>';
  return h; }
// ===== R30: necromantic research (game-research.js) =====
function researchHTML(){
  if(!RESEARCH_ON||!(S.rp||S.research||bl('library')>=1)) return ''; const n=RS_IDS.filter(rsHas).length;
  let h='<section class="win rs-w" aria-labelledby="h-rs"><h2 class="win-h" id="h-rs">Research<span class="fold-sum">'+(S.rp|0)+' points &middot; '+n+'/'+RS_IDS.length+' nodes</span></h2>'
   +brief('rs','Research points come from study at the Library, bestiary pages reaching Ledgered, torn pages, apprentices\' study, a boss kind\'s second phase seen and secret masters slain. Each node ties two systems; a node needs two of the tier below in its branch. Research is knowledge: it stays through New Game+.');
  if(S.mode==='town'&&bl('library')>=1){ const w=rsStudyWhy(); h+='<div class="btns"><button class="btn small" data-a="rsstudy"'+(w?' disabled title="'+w+'"':'')+'>Study at the Library (a watch, +'+rsStudyRP()+' points)</button>'+psLensBtns()+'</div>'+mkRuneBtn(); }   /* R44: what a spare rune becomes (game-marks.js) */
  for(const br in RS_BR){ h+='<p class="group-h">'+RS_BR[br].name+' &middot; '+rsN(br)+'/'+RS_IDS.filter(id=>RS_NODE[id].br===br).length+'</p><p class="u-sub">'+RS_BR[br].d+'</p><div class="items rs-tree">';
    for(let t=1;t<=4;t++) h+='<div class="rs-tier">'+RS_IDS.filter(id=>RS_NODE[id].br===br&&RS_NODE[id].t===t).map(id=>{ const N=RS_NODE[id], got=rsHas(id), w=got?'':rsWhy(id);
      return '<div class="tt-row rs-node'+(got?' got':'')+(N.cap?' cap':'')+'"><div><h4>'+N.name+(got?' <span class="ok">researched</span>':'')+'</h4><small>'+N.d+'</small><small class="dim">Ties '+N.ties[0]+' and '+N.ties[1]+'.</small></div>'
       +(got?'':'<div class="btns"><button class="btn small" data-a="rslearn" data-k="'+id+'"'+(w?' disabled title="'+w+'"':'')+'>Research &middot; '+N.rp+(RS_COST2[id]&&PURSE_ON?' + '+RS_COST2[id][1]+' '+PS_CUR_NAME[RS_COST2[id][0]]:'')+'</button></div>')+'</div>'; }).join('')+'</div>';
    h+='</div>'; }
  return h+'</section>'; }
function marketHTML(){
  const P=S.player, stock=shopStock(), tk=Object.keys(S.trophies).sort((a,b)=>TROPHY[b].value-TROPHY[a].value||TROPHY[a].name.localeCompare(TROPHY[b].name));
  const tTotal=tk.reduce((a,k)=>a+S.trophies[k]*TROPHY[k].value,0), bagFull=S.inv.length>=bagMax();
  let h='<section class="win" aria-labelledby="h-mk"><h2 class="win-h" id="h-mk">Bone Market</h2><h3 class="win-title">You have '+gold(S.gold)+'</h3>'
   +brief('market','The dead pay well for what the living leave behind. Sell trophies and spare gear here, and buy supplies before you go down. The merchant\'s wares change every dawn.','lede');
  if(ui.msg&&ui.msg.mk) h+='<div class="note '+(ui.msg.c||'')+'"><i>Market</i><span>'+ui.msg.m+'</span></div>';
  const sec=MK_SECS.some(x=>x[0]===ui.mk)?ui.mk:'buy';
  h+='<div class="chips sub-nav" role="tablist">'+MK_SECS.filter(x=>x[0]!=='brew'||brewOpen()||sec==='brew').map(x=>'<button class="btn small'+(x[0]===sec?' primary':'')+'" role="tab" data-a="mk" data-k="'+x[0]+'" aria-selected="'+(x[0]===sec)+'">'+x[1]+'</button>').join('')+'</div>';
  if(sec==='buy'){
  // supplies
  h+='<p class="group-h">Supplies &middot; carry up to '+beltMax()+' of each</p><div class="items">'+Object.keys(POTIONS).map(k=>{ const p=POTIONS[k], c=p.price(), full=S.belt[k]>=beltMax();
    return '<div class="tt-row"><div><h4>'+p.name+' <span class="u-tag">'+S.belt[k]+'/'+beltMax()+'</span></h4><div class="u-sub">'+p.desc+' Key '+p.key+' in battle.</div></div>'
     +'<button class="btn small primary" data-a="buypot" data-k="'+k+'"'+(full||S.gold<c?' disabled':'')+'>'+(full?'Belt full':'Buy &middot; '+gold(c))+'</button></div>'; }).join('')+'</div>';
  // merchant stock
  h+='<p class="group-h">Merchant\'s wares &middot; day '+S.day+'</p>'+(bagFull?'<p class="q-note bad">Your bag is full. Sell or discard something first.</p>':'')
   +'<div class="items">'+stock.map((s,i)=>{ const d=ITEM[s.id], c=shopPrice(d);
     return itemCard({id:s.id,ro:s.ro,u:-1-i},s.sold?'<span class="u-tag">Sold</span>':'<button class="btn small primary" data-a="buyitem" data-k="'+i+'"'+(S.gold<c||bagFull?' disabled':'')+'>Buy &middot; '+gold(c)+'</button>',!s.sold); }).join('')+'</div>';
  // grave salts (raising aid)
  { const c=saltPrice(), full=S.salts>=SALT_MAX;
    h+='<div class="items" style="margin-top:8px"><div class="tt-row"><div><h4>Grave Salts <span class="u-tag">'+S.salts+'/'+SALT_MAX+'</span></h4><div class="u-sub">Sprinkle on a body before raising it: +'+saltAdd()+'% raise chance for that attempt. Worth it on bosses and elites.</div></div>'
     +'<button class="btn small primary" data-a="buysalt"'+(full||S.gold<c?' disabled':'')+'>'+(full?'Pouch full':'Buy &middot; '+gold(c))+'</button>'
     +(full?'':'<button class="btn small" data-a="buysaltmax"'+(saltMaxN()?' title="Buy '+saltMaxN()+' for '+saltMaxN()*c+' gold"':' disabled')+'>Buy max</button>')+'</div></div>'; }
  }
  if(sec==='forge'){
  // trophy forge
  const fg=DUNGEONS.map((D,i)=>i).filter(i=>forgePoints(i)>0);
  h+='<p class="group-h">Trophy forge</p>'+brief('forge',''+FORGE_N+' trophies from one gate (a boss heart counts as 5) and a little gold forge that gate\'s gear in the slot you pick. One in five comes out a masterwork from the next gate. Or brew a potion from any '+BREW_N+' trophies.','q-note');
  if(fg.length) h+='<div class="items">'+fg.map(i=>{ const pts=forgePoints(i), ok=pts>=FORGE_N&&S.gold>=forgeGold(i)&&!bagFull;
      return '<div class="tt-row"><div><h4>'+DUNGEONS[i].name+' forge <span class="u-tag">'+Math.min(pts,99)+'/'+FORGE_N+' trophies</span></h4><div class="u-sub">'+TIERS[SET_TIER[i]]+' gear &middot; costs '+gold(forgeGold(i))+'</div></div>'
       +'<div class="btns" style="margin:0">'+GEAR_SLOTS.map(sl=>'<button class="btn small'+(ok?' primary':'')+'" data-a="forge" data-k="'+i+'|'+sl+'"'+(ok?'':' disabled')+'>'+SLOTS[sl]+'</button>').join('')+'</div></div>'; }).join('')+'</div>';
  { const n=towerTrophies(), ok=n>=TW_FORGE_N&&S.gold>=TW_FORGE_GOLD&&!bagFull; if(n) h+='<div class="items"><div class="tt-row"><div><h4>Hell Tower forge <span class="u-tag">'+Math.min(n,99)+'/'+TW_FORGE_N+' Tower trophies</span></h4><div class="u-sub">Throne of Ash gear, '+Math.round(TW_EXTRA*100)+'% with an extra line &middot; costs '+gold(TW_FORGE_GOLD)+'</div></div><div class="btns" style="margin:0">'+GEAR_SLOTS.map(sl=>'<button class="btn small'+(ok?' primary':'')+'" data-a="twforge" data-k="'+sl+'"'+(ok?'':' disabled')+'>'+SLOTS[sl]+'</button>').join('')+'</div></div></div>'; }
  h+='<p class="q-note">Hearts, abyssal and Delver pieces are forged at <button class="linkbtn" data-a="tab" data-k="hforge">the Heartforge</button>.</p>';   /* R40 */
  { const n=Object.values(S.trophies).reduce((a,b)=>a+b,0);
    h+='<div class="btns">'+Object.keys(POTIONS).map(k=>'<button class="btn small" data-a="brew" data-k="'+k+'"'+(n<BREW_N||S.belt[k]>=beltMax()?' disabled':'')+'>Brew '+POTIONS[k].name+' &middot; '+BREW_N+' trophies</button>').join('')+'</div>'; }
  }
  if(sec==='spirits') h+=spiritsHTML();   /* R26 (ui-codex.js) */
  if(sec==='altar'){
  // bone altar
  h+='<p class="group-h">Bone Altar</p>'+brief('altar','Pour gold on the altar to raise a minion one level at once. Minions still stop at your level + 2.','q-note');
  h+=S.army.length+(S.reserve||[]).length?'<div class="items">'+S.army.concat(S.reserve||[]).map(m=>{ const capped=m.lvl>=P.lvl+2, c=empowerCost(m);
      return '<div class="tt-row trow">'+ico(m.kind||m.name,m.rankI,m)+'<div><h4>'+m.nick+' <span class="dim" style="font-size:13px">'+theName(mName(m))+'</span></h4><div class="u-sub">Lv '+m.lvl+' &middot; '+sgl('atk','ATK')+m.atk+' &middot; '+sgl('hp','HP')+m.maxHp+'</div></div>'
       +'<button class="btn small primary" data-a="empower" data-k="'+m.uid+'"'+(capped||S.gold<c?' disabled':'')+'>'+(capped?'At the cap':'Empower &middot; '+gold(c))+'</button></div>'; }).join('')+'</div>'
    :'<p class="lede">No minions yet. Raise the dead first.</p>';
  // bag upgrades
  { const lv=S.bagLv||0, c=BAG_COST[lv];
    h+='<p class="group-h">Bag</p><div class="items"><div class="tt-row"><div><h4>Larger bag <span class="u-tag">'+bagMax()+' slots</span></h4><div class="u-sub">'+(c!=null?'Stitch in '+BAG_STEP+' more slots. Upgrade '+(lv+1)+' of '+BAG_COST.length+'.':'Your bag cannot grow any larger.')+'</div></div>'
     +(c!=null?'<button class="btn small primary" data-a="buybag"'+(S.gold<c?' disabled':'')+'>Upgrade &middot; '+gold(c)+'</button>':'<span class="u-tag ok">Maxed</span>')+'</div></div>'; }
  }
  if(sec==='sell'){
  // trophies
  h+='<p class="group-h">Trophy pouch &middot; worth '+gold(tTotal)+'</p>';
  if(tk.length){
    h+='<div class="items">'+tk.map(k=>{ const t=TROPHY[k], n=S.trophies[k];
      return '<div class="tt-row trow">'+ico(t.ico,t.rankI,{boss:k.startsWith('b:')})+'<div><h4>'+t.name+' <span class="u-tag">&times;'+n+'</span></h4><div class="u-sub">'+gold(t.value)+' each</div></div>'
       +'<div class="btns" style="margin:0"><button class="btn small" data-a="selltro" data-k="'+k+'">Sell 1</button>'+(n>1?'<button class="btn small primary" data-a="selltroall" data-k="'+k+'">Sell all &middot; '+gold(n*t.value)+'</button>':'')+'</div></div>'; }).join('')+'</div>'
     +'<div class="btns"><button class="btn primary" data-a="sellalltro">Sell every trophy &middot; '+gold(tTotal)+'</button></div>';
  } else h+='<p class="lede">Empty. Enemies drop trophies when they fall; win the room to keep them.</p>';
  // gear from the bag
  const sellable=S.inv.slice().sort((a,b)=>ITEM[a.id].tier-ITEM[b.id].tier||ITEM[a.id].name.localeCompare(ITEM[b.id].name));
  h+='<p class="group-h">Sell gear from your bag &middot; '+S.inv.length+'/'+bagMax()+'</p>'+((junkHTML()||tierBulkHTML('sell'))?'<div class="btns">'+junkHTML()+tierBulkHTML('sell')+'</div>':'');
  h+=sellable.length?'<div class="items">'+sellable.map(it=>{ const d=ITEM[it.id];
      return itemCard(it,d.uq?'<span class="u-tag">Cannot be sold</span>':it.lk?'<span class="u-tag">Locked</span>':'<button class="btn small" data-a="sellitem" data-k="'+it.u+'">'+(ui.confirm==='si'+it.u?'Confirm':'Sell &middot; '+gold(sellValue(it)))+'</button>'); }).join('')+'</div>'
    :'<p class="lede">Nothing in your bag. Equipped gear is not for sale; unequip it first.</p>';
  }
  return h+'</section>';
}
function bmHTML(bagFull){
  let h='<p class="group-h">Black market</p>'+brief('bm','A stall that opens every seventh day and trades without gold (but for one trade). Each trade once a week.','q-note');
  if(!bmOpen()) return h+'<p class="q-note">The stall is shut. It opens on day '+Math.max(BM_DAY,Math.ceil((S.day+1)/BM_DAY)*BM_DAY)+'.</p>';
  return h+'<div class="items">'+Object.keys(BM_TRADES).map(k=>{ const T=BM_TRADES[k], used=bmUsed(k), ok=!used&&T.can();
    const btn=k==='piece'?GEAR_SLOTS.map(sl=>'<button class="btn small'+(ok?' primary':'')+'" data-a="bmt" data-k="piece|'+sl+'"'+(ok?'':' disabled')+'>'+SLOTS[sl]+'</button>').join(''):'<button class="btn small primary" data-a="bmt" data-k="'+k+'"'+(ok?'':' disabled')+'>'+(used?'Traded':'Trade')+'</button>';
    return '<div class="tt-row"><div><h4>'+T.name+'</h4><div class="u-sub">For '+T.take+'.'+(used?' Traded this week.':'')+'</div></div><div class="btns" style="margin:0">'+btn+'</div></div>'; }).join('')+'</div>'+psCvHTML();
}
function commHTML(){
  if(!townOpen()) return ''; const list=commissions(), town=S.mode==='town';
  return '<p class="group-h">Commissions &middot; this week</p>'+list.map((c,i)=>{ const p=commPay(c);
    return '<div class="b-row'+(c.done?' claimed':commCan(i)?' done':'')+'"><span>'+commTxt(c)+'</span><span class="u-sub">'+(c.done?'Filled.':'Pays '+gold(p.g)+' + '+dust(p.d))+'</span>'+(!c.done&&town&&commCan(i)?'<button class="btn small primary" data-a="comm" data-k="'+i+'">Fill</button>':'')+'</div>'; }).join('')
   +brief('comm','The town posts three orders each week. They lapse when the week ends.','q-note');
}
function boardRowHTML(c){
  const town=S.mode==='town', cls=c.claimed?' claimed':c.can?' ready':c.done?' done':'', O=S.orders;
  let btn='';
  if(c.src==='ledger'){ if(c.can) btn='<button class="btn small'+(c.red?' warn':'')+'" data-a="ord" data-k="'+c.i+'">Take</button>'; else if(c.picked&&!c.done&&c.k==='watch'&&town) btn='<button class="btn small primary" data-a="standwatch"'+(S.watches<1?' disabled':'')+'>Stand watch</button>'; }
  else if(c.src==='town'&&c.can){ const b=S.bounty.list[c.i]; btn='<button class="btn small primary" data-a="claimb" data-k="'+c.i+'"'+(b.rw.gear&&S.inv.length>=bagMax()?' disabled title="Your bag is full"':'')+'>Claim</button>'; }
  else if(c.src==='market'&&c.can) btn='<button class="btn small primary" data-a="comm" data-k="'+c.i+'">Fill</button>';
  const prog=c.n>1?'<span class="num">'+Math.min(c.got,c.n)+'/'+c.n+'</span>':'<span class="num">'+(c.done?'done':c.picked?'in hand':'')+'</span>';
  return '<div class="b-row bd-row'+cls+(c.red?' bd-red':'')+'"><span><span class="bd-src">'+bdSrcName(c.src)+'</span> '+c.ask+(c.bonus?' <span class="u-tag bd-bonus" title="Today\'s order pays this one again">&#9670; bonus</span>':'')+(c.link!=null?' <span class="u-tag bd-link" title="One run in the '+DUNGEONS[c.link].name+' serves both">&#8734; '+DUNGEONS[c.link].name+'</span>':'')+(c.ap?' <span class="u-tag">an apprentice works it</span>':'')+'</span>'+prog
   +'<span class="u-sub">'+(c.claimed?(c.src==='ledger'?'Fulfilled.':c.src==='town'?'Claimed.':'Done.'):'<span>'+bdDue(c)+'</span> &middot; <span>Pays '+bdPayHTML(c)+'</span>'+(c.bonus?' &middot; <span>'+(c.src==='town'?'and half its gold again today':'and dread -'+DREAD_TITHE+' again today')+'</span>':''))+'</span>'+btn+'</div>';
}
function boardHTML(){   // the rail's first panel once the town opens; before that, the daily quest
  if(!townOpen()) return questHTML();
  const L=boardList(), f=ui.bf||'all', show=L.filter(c=>bdIn(c,f)).sort((a,b)=>(b.can-a.can)||(a.claimed-b.claimed)), ready=L.filter(c=>c.can).length;
  let h='<section class="win board'+foldCls('quest')+'" aria-labelledby="h-quest"><h2 class="win-h" id="h-quest">The Board &middot; Day '+S.day+'<span class="fold-sum">'+(ready?ready+' ready':L.filter(bdOpen).length+' open')+'</span>'+foldBtn('quest').replace('Daily quest','The Board')+'</h2>';
  h+='<div class="chips bd-f" role="tablist">'+BD_F.map(([k,t])=>'<button class="btn small'+(f===k?' primary':'')+'" role="tab" data-a="bfilter" data-k="'+k+'" aria-selected="'+(f===k)+'">'+t+' &middot; '+L.filter(c=>bdIn(c,k)&&bdOpen(c)).length+'</button>').join('')+'</div>';
  if(!ordersOn()&&bdIn({src:'ledger'},f)){ const q=S.quest, done=questDone(); h+='<div class="b-row bd-row'+(q.claimed?' claimed':done?' ready':'')+'"><span><span class="bd-src">The Ledger</span> Daily quest: Defeat foes '+Math.min(q.kills,QUEST.kills)+'/'+QUEST.kills+' &middot; Clear rooms '+Math.min(q.rooms,QUEST.rooms)+'/'+QUEST.rooms+' &middot; Clear a dungeon '+Math.min(q.clears,QUEST.clears)+'/'+QUEST.clears+'</span><span class="num"></span><span class="u-sub">today &middot; Pays +'+QUEST_PTS+' stat point and XP</span>'+(!q.claimed&&done?'<button class="btn small primary" data-a="claim">Claim</button>':'')+'</div>'; }
  h+=show.map(boardRowHTML).join('')||'<p class="q-note">Nothing on the Board here.</p>';
  const O=orders(); if(O&&bdIn({src:'ledger'},f)) h+=O.done?'<p class="q-note ok">Today\'s order is fulfilled.</p>':O.pick>=0?'':'<p class="q-note">'+(S.mode==='town'?'Take one Ledger order for today. Only a Hunt pays a stat point.':'Orders are taken in town.')+'</p>';
  if(f==='all'||f==='open') h+=apprBoardLine();
  return h+brief('board','One Board for every contract. The Ledger posts three orders at dawn (take one; they lapse at dawn). The town banks up to '+BOUNTY_N+' bounties that never expire. The market posts three commissions a week and each village one favor, both lapsing when the week ends. Before a siege the Inquisition posts a contract for that night. A link mark shows two contracts one run can serve.','q-note')+'</section>';
}
function bdPayHTML(c){
  if(c.src==='town'){ const r=c.pay; return [r.g?gold(r.g):'',r.salt?'Grave Salts':'',r.dust?dust(r.dust):'',r.gear?'a '+TIERS[SET_TIER[topGate()]]+' piece with bonus lines':''].filter(Boolean).join(' + '); }
  if(c.src==='market') return gold(c.pay.g)+' + '+dust(c.pay.d)+', dread -'+DREAD_COMM;
  return c.pay;
}
function apprBoardLine(){
  if(!APPR_ON||!apprOpen()||!apprL().length) return ''; const n={}; apprL().forEach(a=>{ const k=a.task?a.task.k:'rest'; n[k]=(n[k]||0)+1; });
  const W={farm:'farming',study:'studying',tend:'tending the garden',hold:'on the walls',climb:'climbing',bounty:'on a bounty',crypt:'holding the crypt',pit:'training in the Pit',exp:'on an expedition',rest:'resting'};   /* crypt, pit, exp: R34's tasks (the R40 hunt found them missing) */
  return '<p class="q-note bd-appr">Apprentices: '+Object.keys(n).map(k=>n[k]+' '+(W[k]||'busy')).join(', ')+' (set at the Library). <button class="linkbtn" data-a="tab" data-k="library">Library</button></p>';
}
function weekStripHTML(){
  if(!S||S.day<DAWN_FROM) return ''; const C=weekCells();
  return '<div class="week-strip" role="list" aria-label="The week ahead">'+C.map(c=>'<div class="wk-c'+(c.s?' wk-'+c.s:'')+(c.d===S.day?' now':'')+'" role="listitem"><b>'+(c.d===S.day?'Today':'Day '+c.d)+'</b><span class="wk-ic">'+c.ic.map(k=>'<i title="'+WEEK_IC[k][1]+'" aria-label="'+WEEK_IC[k][1]+'">'+WEEK_IC[k][0]+'</i>').join('')+'</span>'+(c.wx?'<small>'+WEATHER[c.wx].name+'</small>':'')+'</div>').join('')+'</div>';
}
function dawnDueLines(){
  const out=[], add=(t,a,k,b)=>out.push('<div class="b-row dawn-due"><span>'+t+'</span>'+(a?'<button class="btn small" data-a="'+a+'" data-k="'+(k||'')+'">'+b+'</button>':'')+'</div>');
  if(siegeOpen()&&siegeWarned()){ const t=siegeTier(), g=sg(); add((S.day>=g.next?'Siege tonight':'Siege tomorrow night')+' &middot; tier '+t+' &middot; '+siegeBossName(t)+(siegeRoad()!=='grave'?' &middot; '+ROADS[siegeRoad()].name:''),'tab','town','Plan'); }
  if(rivalWarned()) add(rivalToday()?'The rival\'s challenge is today':'The rival challenges you tomorrow','tab','gates','Gates');
  const L=boardList(), q=L.filter(c=>c.src==='inq').length, o=L.filter(c=>c.src==='ledger'&&c.can).length, b=L.filter(c=>c.src==='town'&&c.can).length, cm=L.filter(c=>c.src==='market'&&c.can).length;
  const bits=[q?q+' Inquisition contract'+(q>1?'s':''):'',o?o+' Ledger orders':'',b?b+' bount'+(b>1?'ies':'y')+' ready':'',cm?cm+' commission'+(cm>1?'s':'')+' ready':''].filter(Boolean);
  if(bits.length) add(bits.join(' &middot; '),'goal','||quest','Board');
  if(cryptOpen()&&S.crypt&&bl('bell')>=2&&S.crypt.next-S.day<=1) { const ln=spkArchNext(S.crypt.next); add('Tomb robbers are near the crypt: a raid '+(S.crypt.next<=S.day?'tonight':'tomorrow night')+(ln?', and '+ln.name+' may lead it':''),'tab','army','Crypt'); }   /* R34: the arch-nemesis who leads the next raid (game-spokes.js) */
  if(bmOpen()) add('The black market is open today','tab','market','Market');
  if(typeof tourOpp==='function'&&tourOpp()) add('A tournament round in the Bone Pit today','tab','army','Pit');
  if(festToday()) add('Today is '+FESTS[seasonNow()].name+': '+FESTS[seasonNow()].d);
  { const T=wxToday(); if(T.length) add('<b>Today\'s sky:</b> '+T.map(t=>'<span>'+t+'</span>').join(' ')); }   /* R42: the season and weather in every house (game-wx.js) */
  return out.join('')||'<p class="q-note">Nothing is due today.</p>';
}
function dawnHTML(){
  const L=dawnList(), by={}, order=[]; L.forEach(x=>{ if(x.s==='day') return; if(!by[x.s]){ by[x.s]=[]; order.push(x.s); } by[x.s].push(x); });
  const day=L.find(x=>x.s==='day');
  let h='<section class="win dawn-page" aria-labelledby="h-dawn"><h2 class="win-h" id="h-dawn">Day '+S.day+(WX_ON?' &middot; '+seasonOf(S.day).name+', day '+seasonDay()+' &middot; '+WEATHER[wxNow()].name:'')+'<button class="btn small dawn-x" data-a="dawnx" aria-label="Close the dawn page">Close</button></h2>';
  if(day) h+='<p class="lede">'+day.m+'</p>';
  h+='<p class="group-h">What happened</p>'+(order.map(s=>{ const l=by[s], go=DAWN_GO[s];
    return '<div class="b-row dawn-l '+l[0].c+'"><span><b>'+DAWN_SYS[s]+'</b>'+(l.length>1?' <span class="u-tag">'+l.length+'</span>':'')+' <span>'+l[0].m+'</span>'+(l.length>1?'<details class="more"><summary>'+(l.length-1)+' more</summary>'+l.slice(1).map(x=>'<p>'+x.m+'</p>').join('')+'</details>':'')+'</span>'+(go&&S.mode==='town'?'<button class="btn small" data-a="tab" data-k="'+go+'">Open</button>':'')+'</div>'; }).join('')||'<p class="q-note">A quiet dawn.</p>');
  h+='<p class="group-h">What\'s due</p>'+dawnDueLines();
  const opts=planOpts(), P=S.plan&&S.plan.day===S.day?S.plan.w:['','',''];
  h+='<p class="group-h">The day ('+S.watches+' watch'+(S.watches===1?'':'es')+')</p><div class="dawn-plan">'+[0,1,2].map(i=>'<label><span>'+(i+1)+'</span><select data-a="plan" aria-label="Watch '+(i+1)+'">'+opts.map(o=>'<option value="'+i+'|'+o.k+'"'+(P[i]===o.k?' selected':'')+'>'+o.t+'</option>').join('')+'</select></label>').join('')+'</div><p class="q-note">A plan is only a reminder: it shows by the day and changes nothing.</p>';
  return h+weekStripHTML()+'</section>';
}
function psDrillHTML(){ if(!PURSE_ON||typeof PIT_ON==='undefined'||!PIT_ON||S.mode!=='town'||!(S.reserve||[]).length||psTok()<1) return '';
  return '<p class="group-h">Drill &middot; '+PS_DRILL+' Pit tokens</p><div class="btns">'+S.reserve.slice(0,8).map(m=>{ const w=psDrillWhy(m.uid); return '<button class="btn small" data-a="psdrill" data-k="'+m.uid+'"'+(w?' disabled title="'+w+'"':'')+'>'+m.nick+' &middot; Lv '+m.lvl+'</button>'; }).join('')+'</div><p class="u-sub">A Reserve minion trains twice now, as a Charnel Yard of the top level trains at dawn.</p>'; }
function psSaltBtn(){ if(!PURSE_ON||typeof VIL_ON==='undefined'||!VIL_ON||bl('embalm')<PS_SALT_LV) return ''; const w=psSaltWhy();
  return '<div class="btns"><button class="btn small" data-a="pssalt"'+(w?' disabled title="'+w+'"':'')+'>Pack grain-salt &middot; '+dust(PS_SALT_DUST)+'</button><span class="u-sub">'+psSalt()+'/'+VIL_SALT_MAX+' sacks</span></div>'; }
// ----- sieges: the War table note, the Necropolis's banner and repair row, the intro screen
function siegeWarNote(){ return siegeTonight()?'<p class="u-sub siege-note bad">The living march on the necropolis tonight. Raids march first: whoever you send will not be on the walls.</p>':''; }
function siegeTownHTML(){   // the Necropolis: a warning banner (only once warned: the exact day stays hidden before), the damaged building
  if(!siegeOpen()) return ''; const g=sg(); let h='';
  if(siegeWarned()){ const now=siegeTonight();
    h+='<div class="siege-warn" role="status"><b>'+(now?'The living march on the necropolis tonight, when the day ends.':'The living march on the necropolis tomorrow at dusk.')+'</b> '
     +'<button class="linkbtn" data-a="cxgo" data-k="sieges">Read about sieges</button></div>'
     +'<p class="u-sub siege-line">Siege: '+(now?'tonight':'in 1 day')+'</p>'+siegePlanHTML(); }
  if(siegePeace()) h+='<p class="u-sub siege-peace ok">The Inquisition\'s peace: no siege until day '+sg().peace.until+'.</p>';
  if(STIERS_ON&&(T_('sieges')||stierRaw()>1)){ const t=siegeTier(); h+='<p class="u-sub siege-tier" title="'+STIERS[t-1].rule+' Two sieges held in a row raise the tier; a lost one lowers it. Calm lowers the tier a siege is fought at by one, Terror raises it.">Siege tier '+t+': '+STIERS[t-1].name+(t<STIER_MAX?' &middot; held in a row '+(sg().streak|0)+'/'+STIER_UP:'')+'</p>'; }
  h+=siegeWorksHTML();
  if(g.dmg){ const c=repairCost(), conf=ui.confirm==='repair';
    h+='<div class="tt-row siege-dmg bad"><div><h4>'+BUILD[g.dmg].name+' &middot; damaged</h4><div class="u-sub" title="Burned in the last siege. Its effects, siege perk included, are lost until it is repaired. Repairs cost gold only.">No effect until repaired</div></div>'
     +'<button class="btn small '+(conf?'warn':'primary')+'" data-a="repair"'+(S.gold<c?' disabled':'')+'>'+(conf?'Confirm: repair for '+c+' gold':'Repair &middot; '+gold(c))+'</button></div>'; }
  return h;
}
// ===== R14 PR B: the siege planning card (once warned) and the siege works (game-siege2.js) =====
function siegePlanHTML(){   // the waves to come with their kits, and the wall to hold
  const t=siegeTier(), W=t<=1?SIEGE_WAVE:STIER_WAVES[t-1], rd=siegeRoad(), nm=k=>{ k=k.replace('*',''); if(k==='boss') return siegeBossName(t); const F=SIEGE2_FOES[k]; return F?F[0]:SIEGE_FOES[k][0]; };
  const chip=k=>'<button class="btn small'+(rd===k?' primary':'')+'" data-a="sroad" data-k="'+k+'" aria-pressed="'+(rd===k)+'">'+ROADS[k].name+'</button>';
  return '<div class="siege-plan"><p class="group-h">'+(purgeDue()?'The Purge':'Tier '+t+': '+STIERS[t-1].name)+'</p><ol class="siege-waves">'+W.map(w=>'<li>'+[...new Set(w.map(nm))].map(n=>{ const k=KIT_OF[n]; return k?n+' ('+KITS[k].name+')':n; }).join(', ')+'</li>').join('')+'</ol>'
   +(rd==='all'?'<p class="u-sub bad">'+ROADS.all.desc+'</p>':'<p class="u-sub">'+ROADS[rd].desc+'</p><div class="chips siege-roads">'+ROAD_IDS.map(chip).join('')+'</div>')+'</div>';
}
function siegeWorksHTML(){   // the siege works: built once, used in every siege
  return '<p class="group-h">Siege works</p><div class="siege-works">'+WORK_IDS.map(k=>{ const W=WORKS[k], own=worksOwn(k);
    return '<div class="tt-row"><div><h4>'+W.name+(own?' &middot; <span class="ok">built</span>':'')+'</h4><div class="u-sub">'+W.desc+'</div></div>'+(own?'':'<button class="btn small" data-a="swork" data-k="'+k+'"'+(workCan(k)?'':' disabled')+'>Build &middot; '+gold(W.g)+(W.d?' &middot; '+W.d+' dust':'')+'</button>')+'</div>'; }).join('')+'</div>';
}
