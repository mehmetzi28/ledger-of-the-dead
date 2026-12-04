// R40: the Valley home: the gates, the Tower, the Rift, the Trials and the War table (the map is ui-map.js).
function gatesPageHTML(){   // the Valley's first page: the open gates
  let h='';
  if(S.lastPage&&S.mode==='town'&&((!S.ending&&!ui.lpLater)||ui.lpJust)) return lastPageHTML();   /* the last page (game-abbey.js): the Ledger itself, not a popup */
  h+=lastPageBanner();
  h+='<section class="win" aria-labelledby="h-gates"><h2 class="win-h" id="h-gates">Open gates</h2><h3 class="win-title">Choose where to hunt</h3>'+gateArmyHTML()+nemStripHTML()
   +((n=>n<FIRST_STEPS.length&&!(S.tips&&S.tips.off)?'<p class="q-note guide-link"><button class="linkbtn" data-a="tab" data-k="help">How to play &middot; first steps '+n+'/'+FIRST_STEPS.length+'</button></p>':'')(stepsDone()))   /* for a new player; gone once every step is done or tips are switched off */
   +(omen()?'<div class="omen-line" title="It touches every gate and the Tower until dawn."><b>Omen today: '+OMENS[omen()].name+'.</b> '+OMENS[omen()].desc+'</div>':'')+(forecast()?'<div class="omen-line dim">Tomorrow: '+(forecast().id?OMENS[forecast().id].name:'no omen')+' (foreseen by '+FAITH[faithOf()].short+').</div>':'')+rivalWarnHTML()+arcGateHTML()
   +((S.map&&S.map.bodies||[]).length?'<p class="q-note">'+S.map.bodies.length+' bod'+(S.map.bodies.length>1?'ies':'y')+' from the valley wait to be raised before dawn: <button class="linkbtn" data-a="gsub" data-k="valley">Valley map</button></p>':'')+(S.map&&S.map.enc?'<p class="q-note">'+encText(S.map.enc)+' <button class="linkbtn" data-a="gsub" data-k="valley">Valley map</button></p>':'')
   +prepHTML()+'<div class="gates">'+DUNGEONS.map((d,i)=>gateHTML(i)).join('')+'</div>'
   +'<div class="btns"><button class="btn small" data-a="rest">Rest until dawn</button></div></section>';
  return h;
}
function gateSubs(){
  const out=raidOrders(), war=raidPool().some(isCommander)||out.length||(S.raidLog||[]).length||expOut().length;   // a squad in the field waits there for its dawn choice
  return [['open','Gates'],['valley','Valley map']].concat(war?[['war','War table'+(out.length?' &middot; '+out.length+' tonight':'')]]:[]).concat(S.ti&&S.ti.clr&&S.ti.clr[5]?[['rift','The Rift'+(riftOpen()?' &middot; next '+(riftBest()+1):' &middot; Lv '+RIFT_LV)]]:[]).concat(trialOpen()?[['trial','Trial'+(tri().day===S.day?' &middot; tried today':'')]]:[]);
}
function riftHTML(){
  if(!(S.ti&&S.ti.clr&&S.ti.clr[5])) return '';
  if(!riftOpen()) return '<section class="win rift-w locked"><h2 class="win-h">The Rift</h2><p class="lede">Something tears beneath the Throne of Ash. It opens at level '+RIFT_LV+'.</p></section>';
  const b=riftBest(), n=clamp(ui.rd||b+1,1,b+1);
  return '<section class="win rift-w" aria-labelledby="h-rift"><h2 class="win-h" id="h-rift">The Rift &middot; deepest '+b+'</h2>'
   +'<div class="rift-pick"><button class="btn small" data-a="rdep" data-k="-1"'+(n<=1?' disabled':'')+' aria-label="Shallower">&minus;</button><b class="num">Depth '+n+'</b><button class="btn small" data-a="rdep" data-k="1"'+(n>b?' disabled':'')+' aria-label="Deeper">+</button>'
   +'<span class="u-sub num">Foes Lv '+riftLvl(n)+'+ &middot; x'+riftMul(n).toFixed(1)+' strength'+(n>b?' &middot; new depth':'')+'</span><span class="u-sub">'+resTag(riftRes(n),GATE_HITS[5])+'</span></div>'
   +(guardAt(n)?'<p class="u-sub rift-g"><b>A guardian waits at the bottom:</b> '+guardAt(n).name+' &middot; '+guardAt(n).moves.map(m=>BOSS_ABIL[m].name).join(', ')+'.</p>':'')
   +sigilHTML()+weekHTML()
   +'<div class="btns"><button class="btn primary" data-a="rift" data-k="'+n+'"'+(S.watches<=0?' disabled':'')+'>Enter the Rift'+(sigPicked().length?' &middot; rewards x'+riftRew(sigPicked()).toFixed(2):'')+'</button></div></section>';
}
function weekHTML(){   // the weekly seeded dive (game-rift.js)
  const p=weekPlan(), b=weekBest(), top=(S.rift&&S.rift.wk&&S.rift.wk.top)||0, done=!!(S.rift&&S.rift.wk&&S.rift.wk.w===weekNo()&&S.rift.wk.day===S.day);
  let h='<p class="group-h">Weekly dive &middot; week '+p.w+'</p><p class="u-sub">The same rooms all week, from depth 1 down, one room a depth, a guardian every '+GUARD_EVERY+'th. Sigils: '+p.sig.map(k=>'<b title="'+SIGILS[k].desc+'">'+SIGILS[k].name+'</b>').join(', ')+'. Best this week: '+(b?'depth '+b:'none')+(top?' &middot; best ever: depth '+top:'')+'. No watch, no XP, gold or gear: a new weekly best pays a shard per '+WEEK_SHARD+' depths it adds, and from depth '+RB_AT+' a Riftborn piece.</p>';
  h+='<div class="btns"><button class="btn" data-a="wdive"'+(weekReady()?'':' disabled')+'>'+(done?'Dived today':'Weekly dive')+'</button>'+cutWeekBtn();
  if(heartOpts().length) h+='<button class="btn small" data-a="rheart"'+(riftShards()>=RB_HEART?'':' disabled')+' title="A secret master\'s heart, for the Heartforge">Trade '+RB_HEART+' shards for a secret master\'s heart</button>';
  return h+'</div>';
}
function sigilHTML(){   // the sigil picker (game-rift.js)
  const N=sigOpenN(), pk=sigPicked(), sh=riftShards();
  let h='<p class="group-h">Sigils &middot; '+pk.length+'/'+SIGIL_MAX+' &middot; '+sh+' Rift Shard'+(sh===1?'':'s')+'</p>';
  if(!N) return h+'<p class="u-sub">Sigils open once your deepest dive reaches depth '+SIGIL_AT+'. Each makes a dive harder and pays more for it.</p>';
  h+='<div class="sig-list">'+SIGIL_IDS.map((k,i)=>{ const S0=SIGILS[k], on=pk.includes(k); if(i>=N) return ''; return '<button class="btn small sig'+(on?' primary':'')+'" data-a="rsig" data-k="'+k+'" aria-pressed="'+on+'"'+(!on&&pk.length>=SIGIL_MAX?' disabled':'')+' title="'+S0.desc+'">'+S0.name+' &middot; +'+Math.round(S0.rew*100)+'%</button>'; }).join('')+'</div>';
  h+=pk.length?'<ul class="sig-on u-sub">'+pk.map(k=>'<li><b>'+SIGILS[k].name+':</b> '+SIGILS[k].desc+'</li>').join('')+'</ul>':'<p class="u-sub">No sigils: an ordinary dive.</p>';
  if(N<SIGIL_IDS.length) h+='<p class="u-sub">Next sigil: '+SIGILS[SIGIL_IDS[N]].name+', at depth '+(SIGIL_AT+(N-2)*SIGIL_STEP-((S.rift&&S.rift.xs)||0)*SIGIL_STEP)+' or for '+unlockCost()+' shards. <button class="btn small" data-a="runlock"'+(sh>=unlockCost()?'':' disabled')+'>Unlock now &middot; '+unlockCost()+' shards</button></p>';
  return h;
}
function raidHTML(){   // the War table: expeditions (game-exp.js)
  if(S.mode!=='town') return ''; const pool=raidPool(), cmds=pool.filter(isCommander).filter(m=>!inOrder(m)), out=raidOrders(), logs=S.raidLog||[], field=S.raids||[];
  if(!cmds.length&&!out.length&&!logs.length&&!field.length) return '';
  let h='<section class="win" aria-labelledby="h-raid"><h2 class="win-h" id="h-raid">War table'+(out.length?' &middot; '+out.length+' tonight':'')+'</h2>';
  field.forEach((x,i)=>{ if(!(x.night>0)||x.night>=x.nights) return; const last=(x.log||[])[x.log.length-1]||{}, sp=x.sp||{}, tro=Object.values(sp.tro||{}).reduce((a,b)=>a+b,0);
    h+='<div class="raid-row exp-out"><div><b>'+x.units[0].nick+'</b> is out on '+tName(x.t)+' &middot; night '+x.night+' of '+x.nights
     +'<div class="u-sub exp-steps">'+EXP_STEPS.filter(s=>last.roll&&s in last.roll).map(s=>'<span class="'+(last.roll[s]?'ok':'bad')+'">'+EXP_STEP_NAME[s]+(last.roll[s]?' held':' failed')+'</span>').join(' ')+'</div>'
     +'<div class="u-sub">Carrying '+(sp.g||0)+' gold'+(tro?', '+tro+' trophies':'')+((sp.items||[]).length?', '+sp.items.length+' pieces of gear':'')+'. Tonight: '+Math.round(expNightOdds(x.units,x.t,{pressed:x.pressed||0})*100)+'% to press on, '+Math.round(expNightOdds(x.units,x.t,{pressed:x.pressed||0,risky:1})*100)+'% on the risky path.</div></div>'
     +'<div class="btns"><button class="btn small'+(x.pick!=='risky'?' primary':'')+'" data-a="expc" data-k="'+i+'|press" aria-pressed="'+(x.pick!=='risky')+'">Press on</button><button class="btn small'+(x.pick==='risky'?' primary':'')+'" data-a="expc" data-k="'+i+'|risky" aria-pressed="'+(x.pick==='risky')+'">Risky path</button><button class="btn small" data-a="expc" data-k="'+i+'|home">Come home</button></div></div>'; });
  out.forEach((x,i)=>{ const u=orderSquad(x); if(!u.length) return; const t=x.t||{k:'gate',di:x.di}; h+='<div class="raid-row"><div><b>'+u[0].nick+'</b> leads '+u.length+' on '+tName(t)+' tonight'+(x.nights>1?' for '+x.nights+' nights':'')+'<div class="u-sub">'+Math.round(expNightOdds(u,t,x)*100)+'% a night now &middot; marches at nightfall</div></div><button class="btn small warn" data-a="recall" data-k="'+i+'">Cancel</button></div>'; });
  const T=expTargets().filter(t=>t.k!=='scav'||raidGates().length);
  if(cmds.length&&raidGates().length){
    const c=cmds.find(m=>m.uid===ui.rc)||cmds[0], t=T.find(x=>tKey(x)===ui.rt)||T.filter(x=>x.k==='gate').slice(-1)[0], NN=expNights(t.k), nights=NN.includes(ui.rn)?ui.rn:NN[0], max=squadMax(c)-1;
    const sel=(ui.rsq||[]).filter(u=>pool.some(m=>m.uid===u&&m!==c&&!inOrder(m))).slice(0,max), units=[c].concat(sel.map(u=>pool.find(m=>m.uid===u)));
    const rtag=m=>inReserve(m)?' &middot; Reserve':'', chip=x=>'<button class="btn small'+(tKey(x)===tKey(t)?' primary':'')+'" data-a="rtgt" data-k="'+tKey(x)+'" aria-pressed="'+(tKey(x)===tKey(t))+'">'+(x.k==='hunt'?x.kind:x.k==='gate'?DUNGEONS[x.di].name+cutHeatName(x):EXP_NAME[x.k]+(x.k==='band'?' '+x.f+'-'+(x.f+9):x.k==='curse'?': '+DUNGEONS[x.di].name:''))+'</button>';
    const p=expOdds(units,t,{}), cv=expCover(units), hunts=T.filter(x=>x.k==='hunt');
    h+=(cmds.length>1?'<p class="group-h">Commander</p><div class="chips">'+cmds.map(m=>'<button class="btn small'+(m===c?' primary':'')+'" data-a="rcmd" data-k="'+m.uid+'" aria-pressed="'+(m===c)+'">'+m.nick+rtag(m)+'</button>').join('')+'</div>':'<p class="u-sub">Commander: <b>'+c.nick+'</b>, '+theName(mName(c))+rtag(c)+'</p>')
     +'<p class="group-h">Target</p><div class="chips">'+T.filter(x=>x.k!=='hunt').map(chip).join('')+'</div>'+(hunts.length?'<p class="group-h">Hunts</p><div class="chips">'+hunts.map(chip).join('')+'</div>':'')
     +(NN.length>1?'<p class="group-h">Nights</p><div class="chips">'+NN.map(n=>'<button class="btn small'+(n===nights?' primary':'')+'" data-a="rnight" data-k="'+n+'" aria-pressed="'+(n===nights)+'">'+n+' night'+(n>1?'s':'')+'</button>').join('')+'</div>':'')
     +'<p class="group-h">Squad &middot; '+sel.length+'/'+max+'</p><div class="chips">'+pool.filter(m=>m!==c&&!inOrder(m)).map(m=>{ const on=sel.includes(m.uid); return '<button class="btn small'+(on?' primary':'')+'" data-a="rsq" data-k="'+m.uid+'" aria-pressed="'+on+'"'+(!on&&sel.length>=max?' disabled':'')+'>'+m.nick+' &middot; '+ROLES[m.role].label+' &middot; Lv '+m.lvl+rtag(m)+'</button>'; }).join('')+'</div>'
     +'<div class="exp-steps u-sub">'+EXP_STEPS.filter(s=>!(s==='fight'&&t.k==='scav')).map(s=>'<span>'+EXP_STEP_NAME[s]+' '+Math.round(p[s]*100)+'%'+(s==='approach'&&!cv.van?' (no vanguard)':s==='fight'&&!cv.fight?' (no striker or reaper)':s==='haul'&&!cv.mend?' (no mender: half the spoils lost)':'')+'</span>').join(' &middot; ')+'</div>'
     +cutIntelHTML(t,units)+'<p class="u-sub war-note">An expedition is an order for tonight: the squad fights the rest of today\'s runs with you and marches when the day ends. Each night has three steps: a vanguard covers the Approach, strikers and reapers the Fight, a mender the Haul. Away, each keeps its place in the army or the Reserve. Cancel any time before nightfall.</p>'+siegeWarNote()
     +'<div class="btns"><button class="btn primary" data-a="raid"'+(sel.length?'':' disabled title="Pick at least one follower"')+'>Send on '+tName(t)+' &middot; '+Math.round(expNightOdds(units,t,{})*100)+'% a night</button></div>';
  } else if(cmds.length) h+='<p class="lede">Clear a gate first.</p>';
  if(logs.length) h+='<p class="group-h">Last expeditions</p><ul class="raid-log">'+logs.slice(0,3).map(x=>'<li class="'+(x.won?'ok':'bad')+'">Day '+x.day+': '+x.nick+', '+(x.k&&x.k!=='gate'?EXP_NAME[x.k]+', ':'')+DUNGEONS[x.di].name+(x.nights>1?' &middot; '+x.nights+' nights':'')+' &middot; '+(x.won?'won':'lost'+(x.lost?' ('+x.lost+' fell)':''))+'</li>').join('')+'</ul>';
  return h+'</section>';
}
function gateArmyHTML(){   // the Gates page's one-line army status: size, health, the fallen and the hurt, tonight's raid, raiders waiting; the Army page holds the rest
  const A=S.army, W=S.mode==='town'?(S.waiting||[]):[]; if(!A.length&&!W.length) return '';
  const hp=A.reduce((a,m)=>a+Math.max(0,m.hp),0), mx=A.reduce((a,m)=>a+m.maxHp,0), p=Math.round(pct(hp,mx)), down=A.filter(m=>m.hp<=0).length, hurt=A.filter(m=>m.hp>0&&m.hp<m.maxHp).length;
  const out=S.mode==='town'?raidOrders():[], o0=out.length===1?orderSquad(out[0]):null;
  return '<div class="gate-army" role="group" aria-label="Army status"><span class="ga-n"><b>Army</b> <span class="num">'+armyUsed()+'/'+slots()+'</span></span>'
   +(A.length?'<span class="ga-hp" title="'+hp+' / '+mx+' HP"><span class="u-tag">Health</span> <b class="num">'+p+'%</b><span class="as-bar ga-bar'+(p<35?' low':'')+'" role="img" aria-label="'+p+'% health"><i style="width:'+p+'%"></i></span><span class="num dim">'+hp+'/'+mx+'</span></span>':'')
   +(down?'<span class="ga-down">'+down+' down</span>':'')+(hurt?'<span class="ga-hurt">'+hurt+' wounded</span>':'')+(A.length&&!down&&!hurt?'<span class="ga-ok">All whole</span>':'')
   +(out.length?'<span class="ga-raid">'+(o0&&o0.length?'Raid tonight: '+o0[0].nick+' to the '+DUNGEONS[out[0].di].name:out.length+' raids tonight')+'</span>':'')
   +(W.length?'<span class="ga-wait">'+W.length+(W.length>1?' raiders':' raider')+' waiting at the gate</span>':'')
   +'<button class="linkbtn ga-go" data-a="tab" data-k="army">Army page</button></div>';
}
function armyBriefHTML(){   // the War table, the Rift and the Trial: who would go, one line each; the full army is on the Army page
  if(!S.army.length) return '';
  return '<section class="win" aria-labelledby="h-army"><h2 class="win-h" id="h-army">Army '+armyUsed()+'/'+slots()+(raidN()?' &middot; '+raidN()+' raiding':'')+slotsHTML()+'</h2>'
   +'<div class="army compact">'+S.army.map(m=>ui.mdet===m.uid?minionCard(m,false):minionRow(m,false)).join('')+'</div>'
   +'<div class="btns"><button class="btn small" data-a="tab" data-k="army">Open the Army page</button></div></section>';
}
function nemStripHTML(){   // the Gates page: the nemeses alive (game-nemesis.js)
  const L=S.nem||[]; if(!L.length) return '';
  return '<div class="nem-strip" role="list" aria-label="Nemeses"><span class="rub">Nemeses</span>'+L.map(n=>{ const w=Math.floor((S.day-n.born)/7);
    return '<span class="nem-c'+(n.arch?' arch':'')+'" role="listitem" title="'+nemTitle(n)+'. Downed: '+n.v.map(v=>v.n).join(', ')+'.'+(n.tr?' Stole '+TRAITS[n.tr].name+'.':'')+'"><b>'+n.name+'</b>'+(n.arch?' <small>Arch-nemesis</small>':'')
      +'<small>'+DUNGEONS[n.g].name+' &middot; Lv +'+nemUp(n)+' &middot; Victims '+n.k+' &middot; '+(w?w+(w>1?' weeks':' week'):'New')+'</small></span>'; }).join('')+'</div>';
}
function gateHTML(i){
  if(i===ABBEY&&!abbeyOpen()) return throneDown()?abbeyDoorHTML():'';   // the seventh gate shows once the Throne of Ash has fallen
  const D=DUNGEONS[i], R=RK[i], P=S.player, locked=gateLocked(i), rec=tierRec(i,locked?0:heatOf(i)), diff=P.lvl-rec;   // advice and label follow the difficulty picked on the card
  const danger=locked?'Locked':diff<-2?'Deadly':diff<0?'Hard':diff<=3?'Fair':'Easy', met=bossMet(i), stars=gateStars(i), best=S.rec&&S.rec.fast&&S.rec.fast[i], det=ui.gdet===i;
  const GL=BOSS_LOOK[D.boss[0]]||['#1a1714','#5a4a3a']; scThumbs();
  return '<div class="gate'+(locked?' locked':'')+(gateMod(i)?' cursed':'')+'" style="--g1:'+GL[0]+';--g2:'+GL[1]+'">'
   +'<div class="g-head gs-g'+i+'" aria-hidden="true">'+(locked?G_SEAL+'<span class="g-sealtxt">Sealed &middot; Lv '+R.unlock+'</span>':'')   /* the painted place, its boss once met; text here repeats the card, so screen readers skip it */
   +(met?'<span class="g-por gate-mark">'+ico(D.boss[0],i,{boss:true})+'</span>':'<span class="g-por unknown">'+G_UNKNOWN+'</span>')+'</div>'
   +'<div class="badge r'+i+'">'+RANKS[i]+'</div><div class="g-body"><h3>'+D.name+'</h3>'
   +(gateMod(i)?(M=>'<div role="note" class="curse-line" title="Cursed: '+M.name+'. '+M.desc+' '+MOD_REWARD+'"><b class="curse-tag"><i aria-hidden="true">&#9760;</i> '+M.name+'</b> Foes +'+Math.round((CURSE_FOE-1)*100)+'% &middot; gold x'+MOD_GOLD+' &middot; XP +'+Math.round((MOD_XP-1)*100)+'% &middot; gear +'+Math.round((MOD_DROP-1)*100)+'%'+(S.ti&&S.ti.clr&&S.ti.clr[5]&&P.lvl-CURSE_GAP>RK[i].lv?' &middot; Foes Lv '+(P.lvl-CURSE_GAP):'')+'</div>')(MODS[gateMod(i)]):'')
   +rwLineHTML(i)+dpGateLine(i)+'<div class="g-stars" role="list" aria-label="Clears by difficulty">'+HEAT.map((x,lv)=>'<span role="listitem" class="g-star h'+lv+(stars[lv]?' on':'')+'" title="'+x.name+(stars[lv]?': cleared':': not cleared yet')+'">'+'<i aria-hidden="true">'+(stars[lv]?'&#9733;':'&#9734;')+'</i> '+x.name+'</span>').join('')
   +(best?'<span class="g-best" title="Your fastest clear of this gate, day '+best.day+(best.heat?', '+HEAT[best.heat].name:'')+'">Best '+best.t+(best.t===1?' turn':' turns')+'</span>':'')+'</div>'
   +'<p>'+D.blurb+'</p>'
   +'<div class="meta">'+(locked?'Opens at level '+R.unlock:'<span class="danger-'+danger.toLowerCase()+'">'+danger+' for you</span>')+' &middot; <span class="rec-lv" title="Most necromancers clear this gate'+(heatOf(i)&&!locked?' on '+HEAT[heatOf(i)].name:'')+' from this hero level">Recommended Lv '+rec+'+</span>'
   +(DIFF.armor[i]?' &middot; '+armorTag(DIFF.armor[i]):'')+' &middot; '+resTag(GATE_RES[i],GATE_HITS[i])+' &middot; Boss: <b>'+(met?D.boss[0]:'???')+'</b>'
   +(S.mode==='town'&&raidGates().includes(i)&&bestSquad()&&!raidOrders().length?(sq=>'<div class="raid-odds" title="'+sq[0].nick+' and '+(sq.length-1)+' of your strongest; set the squad on the War table">Raid odds '+Math.round(raidOdds(sq,i)*100)+'%</div>')(bestSquad()):'')
   +heatHTML(i)+(gateFarm(i)<1?'<div class="farm-line dim" title="Rewards here '+Math.round(gateFarm(i)*100)+'% on Normal at your level; Hard and up pay in full.">Rewards '+Math.round(gateFarm(i)*100)+'% &middot; Hard+ full</div>':'')+'</div>'
   +'<button class="linkbtn g-detb" data-a="gdet" data-k="'+i+'" aria-expanded="'+det+'">'+(det?'Hide details':'Details')+'</button>'+(det?gateDetHTML(i):'')+'</div>'
   +'<button class="btn '+(locked?'':'primary')+'" data-a="enter" data-k="'+i+'"'+(locked?' disabled':!mapCan(gateNode(i))&&S.watches>0?' disabled title="Too far for the watches left today: every '+MAP_STEP+' steps on the road spend a watch"':'')+'>'+(locked?'Reach Lv '+R.unlock:'Enter'+(heatOf(i)?' &middot; '+HEAT[heatOf(i)].name:'')+tripTag(gateNode(i)))+'</button>'
   +(sweepOk(i)?'<button class="btn sweep-b" data-a="sweep" data-k="'+i+'" title="Win the whole run at once: one watch, kill XP at '+Math.round(SWEEP_XP*100)+'%, gold, trophies and gear as usual; nothing raised, no events or doors. A secret master or the rival stops it at the boss room.">Sweep &middot; 1 watch</button>':'')+'</div>';
}
function gateDetHTML(i){   // a gate card's Details: the boss (painted once met), study progress and what the gate pays
  const D=DUNGEONS[i], kn=n=>(S.kills&&S.kills[n])||0, foes=D.mobs.map(m=>m[0]).concat([D.boss[0]]), studied=foes.filter(n=>kn(n)>=KNOW_AT).length, met=bossMet(i), H=HEAT[heatOf(i)];
  const boss=met?'<span class="g-boss">'+ico(D.boss[0],i,{boss:true})+'</span>':'<span class="g-boss unknown" aria-hidden="true">?</span>';
  const st=S.ti&&S.ti.clr&&S.ti.clr[i]?'Beaten':met?'Met, not yet beaten':'Unknown: reach its room to see it';
  return '<div class="g-det">'+boss+'<div class="g-rows">'
   +'<div><b>Boss</b><span>'+(met?D.boss[0]+' &middot; '+ROLES[D.boss[1]].label:'???')+' &middot; '+st+'</span></div>'
   +'<div><b>Studied</b><span>'+studied+'/'+foes.length+' foes'+(studied<foes.length?' &middot; '+KNOW_AT+' kills each to study':'')+'</span></div>'
   +'<div><b>Gear</b><span>'+(studied?TIER_W[i].map((w,t)=>w?TIERS[t]+' '+w+'%':'').filter(Boolean).join(' &middot; '):'Tier mix unknown. Study an enemy here to learn it.')+(H&&heatOf(i)?' &middot; x'+H.drop+' on '+H.name:'')+'</span></div>'
   +(heatOf(i)?'<div class="g-rules"><b>Rules</b><span>'+heatRules(heatOf(i)).join(' ')+'</span></div>':'')
   +'<div><b>Clear bonus</b><span>'+Math.round(RK[i].clear*gateFarm(i)).toLocaleString()+' XP</span></div>'
   +'</div></div>';
}
function heatHTML(i){   // difficulty picker on a cleared gate's card
  const mx=heatMax(i); if(!mx) return '';
  const cur=heatOf(i), H=HEAT[cur], nm=T_('nm'+i);
  return '<div class="heat" role="group" aria-label="Difficulty">'+HEAT.map((x,lv)=>'<button class="chip-btn'+(lv===cur?' on':'')+'" data-a="heat" data-k="'+i+'|'+lv+'"'+(lv>mx?' disabled title="Clear the gate on '+HEAT[lv-1].name+' first"':lv?' title="'+heatRules(lv).join(' ')+'"':'')+' aria-pressed="'+(lv===cur)+'">'+heatMarks(lv)+x.name+' <span class="chip-lv" title="Recommended Lv '+tierRec(i,lv)+'+">'+tierRec(i,lv)+'+</span></button>').join('')
   +(nm?'<span class="nm-mark" title="Cleared on Nightmare '+nm+' time'+(nm>1?'s':'')+'">&#9760; Nightmare'+(nm>1?' x'+nm:'')+'</span>':'')
   +(cur?'<div class="heat-note">Foes x'+H.foe+' &middot; XP x'+H.xp+' &middot; gold x'+H.gold+' &middot; gear x'+H.drop+(gateMod(i)?' <b class="bad" title="Cursed and '+H.name+': the curse feeds on it: foes x'+DAMNED_FOE+', rewards x'+DAMNED+'."><i aria-hidden="true">&#9760;</i> Curse + '+H.name+': foes x'+DAMNED_FOE+' &middot; rewards x'+DAMNED+'</b>':'')+'</div>':'')+'</div>';
}
function abbeyDoorHTML(){   // Vane Abbey while sealed (game-abbey.js): the drowned door and its two key slots, either one opens it
  const D=DUNGEONS[ABBEY], A=abbeyState(), GL=BOSS_LOOK[D.boss[0]]||['#1a1714','#5a4a3a'];
  const slot=k=>{ const K=ABBEY_KEYS[k], ps=K.parts(), n=ps.filter(p=>p[1]).length; return '<div class="key-slot'+(A.keys[k]?' on':'')+'"><b>'+K.name+'</b> <span class="dim num">'+n+'/'+ps.length+'</span><ul>'+ps.map(p=>'<li class="'+(p[1]?'ok':'dim')+'"><i aria-hidden="true">'+(p[1]?'&#10003;':'&#9675;')+'</i> '+p[0]+'</li>').join('')+'</ul></div>'; };
  return '<div class="gate locked abbey-door" style="--g1:'+GL[0]+';--g2:'+GL[1]+'"><div class="g-head gs-g'+ABBEY+'" aria-hidden="true">'+G_SEAL+'<span class="g-sealtxt">Sealed &middot; two keys</span></div>'
   +'<div class="badge r'+ABBEY+'">'+RANKS[ABBEY]+'</div><div class="g-body"><h3>'+D.name+'</h3><p>'+D.blurb+'</p>'
   +'<p class="lede">A door in the riverbed, bound in chain. Either key opens it.</p><div class="key-slots">'+abbeyKeyIds().map(slot).join('')+'</div></div>'
   +'<button class="btn" disabled>Sealed</button></div>';
}
function rwLineHTML(i){   // the gate the Ledger wrote over this cycle (game-asc.js)
  const W=S.asc&&S.asc.rw; if(rwGate()!==i||!W) return '';
  return '<div role="note" class="curse-line rw-line" title="This cycle the Ledger wrote over this gate. Its boss is in Ledger form with '+BOSS_ABIL[W.mv].name+' borrowed from another gate, its heart paid twice. '+W.foes.map((k,j)=>'Ink-Wet '+k+': '+KITS[W.kits[j]].name).join('; ')+', 15% more HP, trophies twice.'+'"><b class="curse-tag rw-tag"><i aria-hidden="true">&#10070;</i> Written over</b> '+(W.clr?'Cleared this cycle':'Ledger-form boss &middot; two Ink-Wet kinds')+'</div>';
}
function towerHTML(){
  const P=S.player, T=S.tower, st=towerStarts(), locked=!towerOpen(), noWatch=S.watches<=0;
  const bosses=TW_BOSS.map((n,i)=>({f:(i+1)*10,name:n}));
  let h='<section class="win" aria-labelledby="h-tw"><h2 class="win-h" id="h-tw">The Hell Tower</h2>'
   +'<h3 class="win-title">One hundred floors. Every floor is harder than the last.</h3>'
   +brief('tower','A separate climb from the gates. Each floor is a single fight; between floors you raise the dead and climb on. A warden waits on every tenth floor and carries a unique item. The first time you break a warden its unique is guaranteed. After that it drops '+Math.round(TW.repeat*100)+'% of the time, as gold if you already carry it. Wardens grow wrathful if the fight drags on. A climb uses one watch, and floors you have cleared become checkpoints.'+(TW.armor?' Tower foes wear '+Math.round(TW.armor*100)+'% armor.':'')+'','lede')
   +'<div class="tw-hero"><b>Highest floor '+T.best+' / 100</b><div class="tw-prog"><i style="width:'+Math.min(100,T.best)+'%"></i></div>'
   +'<div class="u-sub">Uniques claimed '+Object.keys(T.got).length+' / '+TW_UNIQ.length+'</div></div>'
   +'<p class="group-h">Begin the climb from</p>';
  if(locked) h+='<p class="lede bad">The Tower opens once '+OPEN_AT.tower+' gates are cleared, from level '+TW.unlock+'.</p>';
  else{
    h+='<div class="chips">'+st.map(f=>'<button class="btn'+(f===st[st.length-1]?' primary':'')+'" data-a="tower" data-k="'+f+'"'+(noWatch?' disabled':'')+'>Floor '+f+'</button>').join('')+'</div>'
     +'<p class="q-note"><span class="rec-lv">Floor '+st[st.length-1]+': Recommended Lv '+recLv(st[st.length-1])+'+</span> &middot; '+resTag(TOWER_RES,TOWER_HITS)+' &middot; '+(noWatch?'<span class="bad">No watches left</span>':'1 watch')+'</p>';
  }
  h+=T.best>=100?'<div class="tw-hero abyss"><b>The Abyss &middot; floor '+(T.best>100?T.best:'101')+'+</b><div class="u-sub" title="Abaddon is dead, but the Tower goes on. Past floor 100 every floor is harder than the last, forever. Each tenth floor holds an abyssal warden that leaves gold and a legendary.">Endless &middot; every 10th floor: gold + legendary &middot; Record '+T.best+'</div></div>'
     :'<p class="q-note">Beyond floor 100 lies the Abyss, a climb with no top.</p>';
  h+='<p class="group-h">The wardens</p><div class="items">';
  bosses.forEach(b=>{
    const seen=T.best>=b.f-10, ids=TW_IDS[b.f]||[], fin=b.f===100;
    h+='<div class="tw-row'+(seen?'':' locked')+(fin?' final':'')+'">'+(seen?ico(b.name,5,{boss:true}):'<span class="ico unk" aria-hidden="true"><svg viewBox="0 0 64 64">'+IC['?']+'</svg></span>')
     +'<div><div class="tw-fl">Floor '+b.f+(T.best>=b.f?' &middot; defeated':'')+'</div><h4>'+(seen?b.name:'???')+'</h4>'
     +(seen?'<div class="u-sub"'+(fin?' title="The final warden. It drops three uniques and is the hardest thing in the game."':'')+'><span class="rec-lv">Recommended Lv '+recLv(b.f)+'+</span> &middot; '+(fin?'3 uniques':'1 unique')+'</div>'
        +'<div class="tw-uq">'+ids.map(id=>{ const d=ITEM[id], got=T.got[id];
            return itemCard({id:id},got?'<span class="tw-got">Owned</span>':''); }).join('')+'</div>'
       :'<div class="u-sub">Reach floor '+(b.f-9)+' to learn what waits here.</div>')+'</div></div>';
  });
  return h+'</div></section>';
}
function prepHTML(){   // the Gates page: arm one oil, incense and charm for the next gate run, and a banner for tonight's raids
  if(S.mode!=='town') return ''; const have=id=>stashN(id)>0, p=S.prep||{};
  const rows=PREP_KINDS.map(kind=>{ const ids=BREW_IDS.filter(id=>BREWS[id].kind===kind&&!BREWS[id].use&&(have(id)||p[kind]===id)); if(!ids.length) return '';
    return '<div class="chips"><span class="u-sub">'+BREW_KIND_NAME[kind]+':</span>'+ids.map(id=>'<button class="btn small'+(p[kind]===id?' primary':'')+'" data-a="prep" data-k="'+kind+'|'+id+'" aria-pressed="'+(p[kind]===id)+'">'+BREWS[id].name+' &times;'+stashN(id)+'</button>').join('')+'</div>'; }).join('');
  const burn=stashN('ch_quiet')?'<div class="chips"><button class="btn small" data-a="burn" data-k="ch_quiet"'+(siegeOpen()&&sg().next?'':' disabled')+'>Burn a Quiet Grave &times;'+stashN('ch_quiet')+'</button></div>':'';
  if(!rows&&!burn&&!p.soul) return '';
  return '<div class="prep"><p class="group-h">Run prep</p>'+brief('prep','Armed brews go with your next gate run, one of each kind, while your stash lasts. A banner goes with each raid you order tonight.','q-note')+rows+psClothHTML()+burn+(p.soul?'<p class="q-note">A Soul from the black market waits for your next run.</p>':'')+'</div>';
}
function trialHTML(){   // the Gates page's Trial sub-tab
  if(!trialOpen()) return ''; const p=trialPlan(), T=tri(), wb=trialBestWeek(), w=trialWeek(), left=7-((S.day-1)%7);
  let h='<section class="win trial-w" aria-labelledby="h-trial"><h2 class="win-h" id="h-trial">Trial &middot; Week '+w+'</h2><h3 class="win-title">The same four rooms for everyone who tries this week</h3>';
  if(!p) return h+'<p class="lede">No gate you have cleared in this book stands open to you yet. Clear one, and the week&#39;s Trial waits there.</p></section>';
  h+='<div class="items"><div class="tt-row"><div><h4>'+DUNGEONS[p.di].name+'</h4><div class="u-sub">'+HEAT[p.tier].name+' &middot; foes from Lv '+p.lv+' &middot; '+left+' day'+(left===1?'':'s')+' left this week</div></div></div>'
   +p.mods.map(k=>'<div class="tt-row"><div><h4>'+MODS[k].name+'</h4><div class="u-sub">'+MODS[k].desc+'</div></div></div>').join('')+'</div>'
   +'<p class="q-note">Four rooms, no doors, no events, no raising. Potions, skills and orders as usual. Score: turns taken plus '+TRIAL_DOWN+' for each minion downed; lower is better. A fall scores nothing. The first completion each week pays gold and bone dust like one clear of the gate.</p>'
   +'<p class="q-note">Par '+TRIAL_PAR+': the first score at or under it this week also pays '+trialHearts(p.tier)+' Heart'+(trialHearts(p.tier)===1?'':'s')+' of '+DUNGEONS[p.di].boss[0]+' (for Awakening)'+(wb&&wb.hp?'. <span class="ok">Paid this week.</span>':'.')+'</p>'
   +'<div class="items"><div class="tt-row"><div><h4>Your best this week</h4></div><div class="rec-v">'+(wb?'<b>'+wb.s+'</b> <span class="dim">&middot; day '+wb.day+'</span>':'<span class="dim">not yet</span>')+'</div></div>'
   +'<div class="tt-row"><div><h4>Your best ever</h4></div><div class="rec-v">'+(T.best?'<b>'+T.best.s+'</b> <span class="dim">&middot; day '+T.best.day+'</span>':'<span class="dim">not yet</span>')+'</div></div></div>';
  const why=T.day===S.day?'You have tried the Trial today. Come back tomorrow.':S.watches<=0?'No watches left today.':S.player.lvl<RK[p.di].unlock?'This gate opens at level '+RK[p.di].unlock+'.':'';
  return h+(why?'<p class="q-note">'+why+'</p>':'')+'<div class="btns"><button class="btn primary" data-a="trial"'+(trialReady()?'':' disabled')+'>Enter the Trial &middot; 1 watch</button></div></section>';
}
function trialRecHTML(){   // Records: the week's best, the all-time best and the last weeks
  const T=S.trials; if(!T||(!T.best&&!(T.log||[]).length)) return '';
  const row=(t,v)=>'<div class="tt-row"><div><h4>'+t+'</h4></div><div class="rec-v">'+v+'</div></div>', at=x=>DUNGEONS[x.di].name+', '+HEAT[x.t].name;
  return '<p class="group-h">Trials</p><p class="q-note">Turns plus '+TRIAL_DOWN+' per minion downed; lower is better.</p><div class="items">'
   +(T.best?row('Best ever','<b>'+T.best.s+'</b> <span class="dim">&middot; week '+T.best.w+' &middot; '+at(T.best)+' &middot; day '+T.best.day+'</span>'):'')
   +T.log.map(x=>row('Week '+x.w,'<b>'+x.s+'</b> <span class="dim">&middot; '+at(x)+' &middot; day '+x.day+'</span>')).join('')+'</div>';
}
function trialResultHTML(r){   // the raise screen after a Trial's last room
  const t=r.trialRes; if(!t) return '';
  return '<div class="trial-res"><p class="group-h">Score</p><div class="items">'
   +'<div class="tt-row"><div><h4>Turns taken</h4></div><div class="rec-v"><b>'+t.turns+'</b></div></div>'
   +'<div class="tt-row"><div><h4>Minions downed</h4></div><div class="rec-v"><b>'+t.downs+'</b> <span class="dim">&times; '+TRIAL_DOWN+' = '+t.downs*TRIAL_DOWN+'</span></div></div>'
   +'<div class="tt-row"><div><h4>Score</h4></div><div class="rec-v"><b>'+t.s+'</b>'+(t.record?' <span class="ok">new best ever</span>':t.better?' <span class="ok">new best this week</span>':'')+'</div></div></div>'
   +(t.g?'<p class="q-note ok">First completion this week: +'+t.g+' gold, +'+t.d+' bone dust.</p>':'<p class="q-note">This week&#39;s reward has been paid.</p>')
   +(t.h?'<p class="q-note ok">Par '+TRIAL_PAR+' beaten: +'+t.h+' Heart'+(t.h===1?'':'s')+' of '+DUNGEONS[r.di].boss[0]+'.</p>':t.s>TRIAL_PAR?'<p class="q-note">Par is '+TRIAL_PAR+'. Beat it for the week&#39;s hearts.</p>':'')+'</div>';
}
