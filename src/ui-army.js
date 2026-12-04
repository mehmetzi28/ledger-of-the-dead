// R40: the Army home: the army and the Reserve, charms, the Flesh Pit, the Workshop and the garden.
function armyHTML(view){   // view (the Army page): filters and orders what is shown, and sets the army and the Reserve side by side
  const canRel=S.mode==='town'||S.mode==='raise', mode=S.mode==='battle'?'':VIEW.army==='compact'?(S.army.length>1?'compact':''):view&&VIEW.army==='grid'?'grid':'';   // portraits only on the Army page; elsewhere the grid view shows cards
  const list=view?view(S.army):S.army, body=(S.army.length?(list.length?armyList(list,canRel,'',mode):'<p class="u-sub">No minion matches the filter.</p>'):'<p class="lede">No one answers you yet. Win a room, then raise what fell.</p>');
  return '<section class="win" aria-labelledby="h-army"><h2 class="win-h" id="h-army">Army '+armyUsed()+'/'+slots()+(raidN()?' &middot; '+raidN()+' raiding':'')+slotsHTML()+'</h2>'
   +(S.army.length>1&&S.mode!=='battle'?'<div class="bag-tools">Order: '
     +Object.keys(ARMY_SORTS).map(k=>'<button class="linkbtn" data-a="asort" data-k="'+k+'">'+ARMY_SORTS[k]+'</button>').join('')
     +'<span class="a-dens" role="group" aria-label="Army view">View: '
     +[['grid','Portraits'],['compact','Compact']].map(x=>'<button class="linkbtn'+(VIEW.army===x[0]?' on':'')+'" data-a="view" data-k="army|'+x[0]
       +'" aria-pressed="'+(VIEW.army===x[0])+'">'+x[1]+'</button>').join('')
     +'</span></div>':'')
   +(view?'<div class="army-cols"><div class="army-col">'+body+gateWaitHTML()+'</div>'+reserveHTML(view)+'</div>':body+gateWaitHTML()+reserveHTML())+'</section>';
}
function armyList(L,can,where,mode){   // mode 'grid': portraits, an opened one (Details, Rename, Swap) followed by its full card; 'compact': rows (an opened one is a card); else cards
  const open=m=>ui.mdet===m.uid||ui.rename===m.uid||ui.swap===m.uid;
  return '<div class="army'+(mode==='grid'?' pgrid':mode?' '+mode:'')+'">'+L.map(m=>mode==='grid'?mPortrait(m,open(m))+(open(m)?'<div class="mp-card">'+minionCard(m,can,where)+'</div>':'')
    :mode==='compact'&&!open(m)?minionRow(m,can,where):minionCard(m,can,where)).join('')+'</div>';
}
function mPortrait(m,on){   // one framed portrait: level, HP on the frame, role badge, evolution pips, trait and mark glyphs (their tooltips are the stat-glyph ones)
  const hp=Math.max(0,m.hp), st=m.stage||0, low=hp>0&&hp<m.maxHp*.3;
  const tg=(m.traits||[]).map(t=>[TRAITS[t].name,traitTip(m,t),t==='commander'?' cmdr':'']).concat([...new Set(m.marks||[])].map(k=>[MARK[k].name,markDesc(m,k),' mk']));
  const lab=m.nick+', '+theName(mName(m))+', Rank '+RANKS[m.rankI]+', '+ROLES[m.role].label+', Lv '+m.lvl+', HP '+hp+'/'+m.maxHp+(st?', '+STAGES[st].trim():'')+(m.armed?', Armed':'')+(tg.length?', '+tg.map(x=>x[0]).join(', '):'');
  let pips=''; for(let i=1;i<=STAGE_MAX;i++) pips+='<i'+(i<=st?' class="on"':'')+'></i>';
  return '<div class="mport'+(on?' on':'')+(hp<=0?' down':low?' low':'')+(m.elite?' elite':'')+'"><button class="mp-btn" data-a="mdet" data-k="'+m.uid+'" aria-expanded="'+on+'" aria-label="'+lab+'">'
   +ico(m.kind||m.name,m.rankI,m)+'<span class="mp-lv num" aria-hidden="true">'+m.lvl+'</span><span class="mp-st" aria-hidden="true">'+pips+'</span>'
   +'<span class="mp-hp" aria-hidden="true"><i style="width:'+pct(hp,m.maxHp)+'%"></i></span>'
   +(m.armed?'<span class="sg mp-gear" data-k="gear" aria-label="Gear-bearer" data-h="Carries a weapon, armor and a relic; open the card to change them">'+GEAR_SLOTS.map(sl=>{ const it=m.eq&&m.eq[sl]; return '<i class="'+(it&&ITEM[it.id]?'t'+ITEM[it.id].tier:'empty')+'"></i>'; }).join('')+'</span>':'')   /* weapon, armor, relic: filled in the item's rarity colour */
   +'<span class="mp-nm" aria-hidden="true">'+m.nick+'</span></button>'
   +(tg.length?'<span class="mp-tr" aria-hidden="true">'+tg.map(x=>'<span class="sg tg'+x[2]+'" data-k="trait" aria-label="'+x[0]+'" data-h="'+x[1]+'">'+x[0][0]+'</span>').join('')+'</span>':'')+'</div>';
}
function reserveHTML(view){   // the bench under the army, in town once the Necropolis is open; same cards and rows, its own Order links
  if(S.mode!=='town'||!reserveOpen()) return ''; const R0=S.reserve||[], R=view?view(R0):R0, mode=VIEW.army==='compact'?(R0.length>1?'compact':''):view&&VIEW.army==='grid'?'grid':'';
  return '<div class="reserve" role="region" aria-labelledby="h-res"><h3 class="res-h" id="h-res">Reserve '+R0.length+'/'+reserveMax()+'</h3>'
   +(R0.length>1?'<div class="bag-tools">Order: '+Object.keys(ARMY_SORTS).map(k=>'<button class="linkbtn" data-a="rsort" data-k="'+k+'" aria-label="Order the Reserve: '+ARMY_SORTS[k]+'">'+ARMY_SORTS[k]+'</button>').join('')+'</div>':'')
   +(R.length?armyList(R,true,'res',mode)
     :R0.length?'<p class="u-sub">No minion matches the filter.</p>':brief('res','Places for minions you keep but do not take along. They do not fight, take damage or earn XP, and keep their gear. Moving one in or out is free, in town.','u-sub'))+'</div>';
}
function gateWaitHTML(){   // raiders home when both the army and the Reserve were full: nobody is lost, they wait here
  const W=S.waiting||[]; if(S.mode!=='town'||!W.length) return '';
  return '<div class="note bad gate-wait"><i>Waiting</i><span>Back from a raid, with no room in your army or the Reserve. Make room, or let one go.</span></div><div class="army">'
   +W.map(m=>{ const conf=ui.confirm===m.uid; return '<div class="mrow wait-row">'+ico(m.kind||m.name,m.rankI,m)+'<span class="rk r'+m.rankI+'">'+RANKS[m.rankI]+'</span><span class="mr-name"><b>'+m.nick+'</b> <span class="dim">'+theName(mName(m))+'</span></span><span class="num mr-st">Lv '+m.lvl+' &middot; '+sgl('atk','ATK')+m.atk+'</span>'
     +'<span class="mr-acts"><button class="btn small" data-a="gatearmy" data-k="'+m.uid+'" aria-label="To army: '+m.nick+'"'+(armyRoom()?'':' disabled title="Your army is full"')+'>Army</button>'
     +'<button class="btn small" data-a="gateres" data-k="'+m.uid+'" aria-label="To reserve: '+m.nick+'"'+(reserveRoom()?'':' disabled title="The Reserve is full"')+'>Reserve</button>'
     +'<button class="btn small warn" data-a="release" data-k="'+m.uid+'" aria-label="'+(conf?'Confirm release':'Release')+': '+m.nick+'">'+(conf?'Sure?':'Release')+'</button></span></div>'; }).join('')+'</div>';
}
function armyTabHTML(){ return armySumHTML()+pitHTML()+cryptHTML()+charmsHTML()+markPickHTML()+specPickHTML()+bondsArmyHTML()+armyRaidHTML()+armyFilterHTML()+armyHTML(armyView)+quickGearHTML()+evoHTML(); }
function armySumHTML(){
  const A=S.army, R=S.reserve||[], sum=(L,f)=>L.reduce((a,m)=>a+f(m),0), n=r=>A.filter(m=>m.role===r).length;
  const st=(l,v,t)=>'<div class="as-st"'+(t?' title="'+t+'"':'')+'><span class="u-tag">'+l+'</span><b class="num">'+v+'</b></div>';
  return '<section class="win army-sum" aria-labelledby="h-asum"><h2 class="win-h" id="h-asum">Command</h2><div class="as-stats">'
   +st('Power',Math.round(sum(A,mPower)).toLocaleString(),'Attack x2 plus a quarter of health, added up over the army')
   +st('Damage per turn',sum(A.filter(m=>m.role!=='mender'),m=>m.atk).toLocaleString(),'The ATK of every minion that strikes, added up. Menders heal instead. Crits, cleaves and armor are not counted')
   +st('Health',sum(A,m=>Math.max(0,m.hp)).toLocaleString()+'<span class="as-max">/ '+sum(A,m=>m.maxHp).toLocaleString()+'</span>')
   +(reserveOpen()&&R.length?st('Reserve power',Math.round(sum(R,mPower)).toLocaleString()):'')+'</div>'
   +'<div class="as-roles" role="group" aria-label="Roles">'+Object.keys(ROLES).map(r=>{ const c=n(r), on=ui.afr===r;
     return '<button class="as-role'+(on?' on':'')+'" data-a="afr" data-k="'+r+'" aria-pressed="'+on+'" title="'+ROLES[r].text+'"><b>'+ROLES[r].label+'</b><span class="num">'+c+'</span><span class="as-bar"><i style="width:'+pct(c,A.length)+'%"></i></span></button>'; }).join('')+'</div></section>';
}
function armyRaidHTML(){   // tonight's standing raid orders, read-only here; the War table changes them
  if(S.mode!=='town') return ''; const out=raidOrders(), cmds=raidPool().some(isCommander);
  if(!out.length&&!cmds) return '';
  return '<section class="win" aria-labelledby="h-araid"><h2 class="win-h" id="h-araid">Raid squads'+(out.length?' &middot; '+out.length+' tonight':'')+'</h2>'
   +(out.length?out.map(x=>{ const u=orderSquad(x); if(!u.length) return ''; return '<div class="raid-row"><div><b>'+u[0].nick+'</b> leads '+u.length+' to the '+DUNGEONS[x.di].name+' tonight<div class="u-sub">'+u.map(m=>m.nick).join(', ')+' &middot; '+Math.round(raidOdds(u,x.di)*100)+'% odds now</div></div></div>'; }).join('')
     :'<p class="u-sub">No raid is ordered for tonight.</p>')
   +'<div class="btns"><button class="btn small" data-a="war">War table</button></div></section>';
}
function armyFilterHTML(){
  if(S.army.length+(S.reserve||[]).length<2) return ''; const F=ui.afr||'', K=ui.asv||'';
  return '<div class="chips army-filter" role="group" aria-label="Filter the army"><span class="u-tag">Role</span>'
   +[['','All']].concat(Object.keys(ROLES).map(r=>[r,ROLES[r].label])).map(x=>avBtn('afr',x[0],x[1],F===x[0])).join('')
   +avBtn('agb','1','Gear-bearers only',!!ui.agb)+'<span class="u-tag">Sort</span>'+Object.keys(AV_SORTS).map(k=>avBtn('asv',k,AV_SORTS[k],K===k)).join('')+'</div>';
}
function gearDelta(m,it){   // what giving this piece to a gear-bearer would change: the real stat sum, run on a copy
  const sl=ITEM[it.id].slot, c=Object.assign({},m,{eq:Object.assign({weapon:null,armor:null,relic:null},m.eq,{[sl]:it})}); syncMinion(c);
  return {atk:c.atk-m.atk,hp:c.maxHp-m.maxHp};
}
function quickGearHTML(){   // the bag's best pieces for you or one gear-bearer, with what each would change
  if(S.mode!=='town') return ''; const bearers=raidPool().filter(m=>m.armed), who=ui.aqt==null||ui.aqt==='p'?null:bearers.find(m=>m.uid===+ui.aqt)||null;
  let h='<section class="win" aria-labelledby="h-qg"><h2 class="win-h" id="h-qg">Quick equip</h2><div class="chips" role="group" aria-label="Equip whom">'
   +avBtn('aqt','p','You',!who)+bearers.map(m=>avBtn('aqt',m.uid,m.nick,who===m)).join('')+'</div>';
  if(!S.inv.length) return h+'<p class="u-sub">Your bag is empty.</p></section>';
  const row=(it,cmp,act)=>{ const d=ITEM[it.id]; return '<div class="qg-row t'+d.tier+'">'+iico(d)+'<div class="qg-b"><span class="i-name">'+d.name+'</span> <span class="i-tag">'+TIERS[d.tier]+' &middot; '+SLOTS[d.slot]+'</span>'+cmp+'</div>'+act+'</div>'; };
  const sgn=(v,l)=>'<span class="'+(v>0?'up':'down')+'"><span class="sv">'+sgl(l==='HP'?'hp':'atk',l)+(v>0?'+':'&minus;')+Math.abs(v)+'</span></span>';
  let rows;
  if(!who) rows=sortedBag().slice(0,QG_N).map(it=>row(it,cmpHTML(it),'<button class="btn small primary" data-a="equip" data-k="'+it.u+'">'+(S.equip[ITEM[it.id].slot]?'Swap':'Equip')+'</button>'));
  else rows=S.inv.map(it=>({it,d:gearDelta(who,it)})).sort((a,b)=>(b.d.atk*2+b.d.hp/4)-(a.d.atk*2+a.d.hp/4)).slice(0,QG_N).map(x=>{ const cur=who.eq&&who.eq[ITEM[x.it.id].slot], ch=[x.d.atk?sgn(x.d.atk,'ATK'):'',x.d.hp?sgn(x.d.hp,'HP'):''].join('');
    return row(x.it,'<div class="cmp">'+(cur?'vs '+ITEM[cur.id].name+': ':'Empty slot: ')+(ch||'<span>same stats</span>')+'</div>','<button class="btn small primary" data-a="give" data-k="'+who.uid+'|'+x.it.u+'">Give</button>'); });
  return h+'<div class="qg-list">'+rows.join('')+'</div><p class="u-sub">The best '+Math.min(QG_N,S.inv.length)+' of '+S.inv.length+' in your bag. The Gear page holds them all.</p></section>';
}
function markPickHTML(){   // minions with a mark choice waiting: one press picks (out of battle only)
  const L=raidPool().filter(m=>markPend(m)); if(!L.length||S.mode==='battle') return '';
  return '<section class="win" aria-labelledby="h-mark"><h2 class="win-h" id="h-mark">Marks</h2><div class="evo-list">'+L.map(m=>{ const c=m.marks||[];
    return '<div class="mark-row"><span class="mr-name"><b>'+m.nick+'</b> <span class="dim">'+theName(mName(m))+'</span></span><div class="chips">'+markOpts(m).map(k=>{ const emp=c.includes(k), x=MARK[k].v*(emp?2:1);
      return '<button class="btn small" data-a="mark" data-k="'+m.uid+'|'+k+'" title="'+MARK[k].desc(x)+'">'+(emp?'Empower '+MARK[k].name:c.length?'Take '+MARK[k].name:MARK[k].name)+'</button>'; }).join('')+'</div></div>'; }).join('')
   +'</div>'+brief('marks','At Elder a minion takes one of two marks; at Eternal it empowers that mark (its numbers doubled) or takes the other.','u-sub')+'</section>';
}
function evoHTML(){   // how close each minion is to its next form, nearest first
  const L=raidPool().filter(m=>evoNext(m)!=null).sort((a,b)=>(evoNext(a)-a.lvl)-(evoNext(b)-b.lvl)); if(!L.length) return '';
  return '<section class="win" aria-labelledby="h-evo"><h2 class="win-h" id="h-evo">Evolution</h2><div class="evo-list">'+L.map(m=>{ const st=m.stage||0, from=m.lvl0+EVOLVE_AT[st], to=evoNext(m);
    return '<div class="evo-row"><span class="mr-name"><b>'+m.nick+'</b> <span class="dim">'+theName(mName(m))+'</span></span><span class="u-tag">'+STAGES[st+1].trim()+' at Lv '+to+'</span>'
     +'<span class="as-bar" role="img" aria-label="Lv '+m.lvl+' of '+to+'"><i style="width:'+pct(m.lvl-from,to-from)+'%"></i></span><span class="num">Lv '+m.lvl+'/'+to+'</span></div>'; }).join('')+'</div></section>';
}
function charmsHTML(){   // the charm pouch and the bench where they are made (town only)
  if(S.mode!=='town') return ''; const P=Array.isArray(S.charms)?S.charms:[], worn=S.army.concat(S.reserve||[]).filter(m=>m.charm).length;
  const kinds=charmKinds().filter(n=>charmKnown(n)||((S.trophies||{})[charmKey(n)]||0)>0).sort((a,b)=>(craftWhy(a)?1:0)-(craftWhy(b)?1:0)||charmTier(a)-charmTier(b));
  let h='<section class="win" aria-labelledby="h-charm"><h2 class="win-h" id="h-charm">Charms &middot; '+P.length+' in the pouch, '+worn+' worn</h2>'
   +brief('charms','A charm is made from '+CHARM_TROPHIES+' trophies of one kind you know and some gold. It carries that kind\'s kit as an echo, like an Undone body, on any minion you give it to. One charm a minion; move them freely in town. A charm of a Ledgered kind is half again as strong.','q-note');
  if(P.length) h+='<p class="u-sub">'+P.map(c=>'<span class="kit" title="'+echoTxt(c.k)+'">'+charmName(c)+'</span> <span class="dim">('+cleanText(c.src)+')</span>').join(', ')+'</p>';
  if(!kinds.length) return h+'<p class="q-note">Know a kind in the bestiary (and keep its trophies) to make its charm.</p></section>';
  h+='<div class="ch-list">'+kinds.slice(0,ui.chAll?999:8).map(n=>{ const w=craftWhy(n), k=KIT_OF[n];
    return '<div class="mrow"><span class="mr-name"><b>'+KITS[k].name+' charm</b> <span class="dim">'+n+' &middot; '+((S.trophies||{})[charmKey(n)]||0)+'/'+CHARM_TROPHIES+' trophies</span></span><span class="u-sub">'+echoTxt(k)+'</span>'
     +'<span class="mr-acts"><button class="btn small" data-a="craftc" data-k="'+n+'"'+(w?' disabled title="'+w+'"':'')+'>Make &middot; '+charmCost(n)+' gold</button>'+psCharmBtn(n)+'</span></div>'; }).join('')+'</div>';
  if(kinds.length>8) h+='<div class="btns"><button class="linkbtn" data-a="chall">'+(ui.chAll?'Show fewer':'Show all '+kinds.length)+'</button></div>';
  return h+'</section>';
}
function specPickHTML(){   // Elder minions with a specialization to choose (final), out of battle
  const L=raidPool().filter(m=>mspecPend(m)); if(!L.length||S.mode==='battle') return '';
  return '<section class="win" aria-labelledby="h-spec"><h2 class="win-h" id="h-spec">Specializations</h2>'+brief('mspec','At Elder each minion picks one of two specializations for its role. The choice is final.','q-note')
   +'<div class="evo-list">'+L.map(m=>'<div class="mark-row"><span class="mr-name"><b>'+m.nick+'</b> <span class="dim">'+theName(mName(m))+'</span></span><div class="chips">'
     +roleSpecs(m.role).map(k=>'<button class="btn small" data-a="mspec" data-k="'+m.uid+'|'+k+'" title="'+SPECS[k].desc+'">'+SPECS[k].name+'</button>').join('')+'</div></div>').join('')+'</div></section>';
}
function fleshPitHTML(){   // R40: the Flesh Pit, the Army home's own page (it was the end of the town list)
  let h='<section class="win" aria-labelledby="h-fuse"><h2 class="win-h" id="h-fuse">The Flesh Pit</h2><h3 class="win-title">Fuse two minions</h3>';
  if(ui.msg&&ui.msg.mk) h+='<div class="note '+(ui.msg.c||'')+'"><i>Flesh Pit</i><span>'+ui.msg.m+'</span></div>';
  h+=''+brief('pit','Two minions of the same role become one. The stronger survives, gains '+FUSE_LV+' level (never past your level + 2), keeps the higher evolution and takes the other\'s traits, up to '+FUSE_TRAITS+'. A minion can take part in at most '+FUSE_MAX+' fusions. The other\'s gear returns to your bag.','q-note');
  const all=S.army.concat(S.reserve||[]), a=ui.fuse!=null&&all.find(m=>m.uid===ui.fuse);   // the Reserve fuses too
  if(all.length<2) h+='<p class="lede">You need at least two minions.</p>';
  else if(!a) h+='<div class="items">'+all.map(m=>{ const pals=all.filter(x=>canFuse(m,x)).length;
      return '<div class="tt-row trow">'+ico(m.kind||m.name,m.rankI,m)+'<div><h4>'+m.nick+' <span class="dim" style="font-size:13px">'+theName(mName(m))+'</span></h4><div class="u-sub">'+ROLES[m.role].label+' &middot; Lv '+m.lvl+' &middot; '+(m.traits||[]).map(t=>TRAITS[t].name).join(', ')+'</div></div>'
       +'<button class="btn small" data-a="fusepick" data-k="'+m.uid+'"'+(pals?'':' disabled title="No other '+ROLES[m.role].label.toLowerCase()+' to fuse with"')+'>Choose</button></div>'; }).join('')+'</div>';
  else{
    h+='<p class="q-note">Fusing <b>'+a.nick+'</b> ('+ROLES[a.role].label+', Lv '+a.lvl+') with: <button class="linkbtn" data-a="fusepick" data-k="'+a.uid+'">change</button></p><div class="items">'
     +all.filter(x=>canFuse(a,x)).map(m=>{ const c=fuseCost(a,m), conf=ui.confirm==='fu'+m.uid;
       return '<div class="tt-row trow">'+ico(m.kind||m.name,m.rankI,m)+'<div><h4>'+m.nick+' <span class="dim" style="font-size:13px">'+theName(mName(m))+'</span></h4><div class="u-sub">Lv '+m.lvl+' &middot; '+(m.traits||[]).map(t=>TRAITS[t].name).join(', ')+'</div>'+fusePrev(a,m)+'</div>'
        +'<button class="btn small '+(conf?'warn':'primary')+'" data-a="fuse" data-k="'+m.uid+'"'+(S.gold<c?' disabled':'')+'>'+(conf?'Confirm: one is consumed':'Fuse &middot; '+gold(c))+'</button></div>'; }).join('')+'</div>';
  }
  return h+'</section>';
}
function fusePrev(a,b){   // exactly which traits the survivor will carry; an unfound compound stays a mystery
  const [k,x]=fuseOrder(a,b), f=fuseTraits(k,x), hid=f.made.some(c=>!compoundFound(c));
  return '<div class="u-sub fu-prev">Becomes: '+(f.tr.map(t=>COMPOUND[t]&&!compoundFound(t)?'???':TRAITS[t].name).join(', ')||'no traits')+(hid?' &middot; <b>Something new will form</b>':'')+'</div>'; }
function bondTags(m){   // plain words for the compact row's title and the card's chips
  const t=[]; if(m.bond) t.push('Bonded: '+bondName(m));
  if(moodOn(m)) t.push(m.mood.k==='v'?'Vengeful: '+m.mood.n:'Grieving: '+m.mood.n); return t;
}
function bondChips(m){
  let h=''; if(m.bond) h+='<span class="trait bond" title="+'+bondPct(BOND_ATK)+' attack while the bond holds">Bonded: '+cleanText(bondName(m))+'</span>';
  if(moodOn(m)) h+=m.mood.k==='v'?'<span class="trait mood-v" title="+'+bondPct(BOND_VENGE)+' attack until dawn">Vengeful: '+cleanText(m.mood.n)+'</span>'
    :'<span class="trait mood-g" title="'+bondPct(BOND_GRIEF)+' less attack for a day">Grieving: '+cleanText(m.mood.n)+'</span>';
  return h;
}
function bondsArmyHTML(){   // the Army page: every bonded pair, and the pairs closest to bonding
  const P=bondPairs(), N=bondNear().slice(0,3); if(!P.length&&!N.length) return '';
  return '<section class="win bonds-w" aria-labelledby="h-bonds"><h2 class="win-h" id="h-bonds">Bonds</h2>'
   +(P.length?'<div class="items">'+P.map(([a,b])=>'<div class="tt-row"><div><h4>'+cleanText(a.nick)+' &amp; '+cleanText(b.nick)+'</h4><div class="u-sub">Bonded &middot; +'+bondPct(BOND_ATK)+' attack each</div></div></div>').join('')+'</div>':'')
   +(N.length?'<p class="u-sub">'+N.map(x=>cleanText(x.a.nick)+' &amp; '+cleanText(x.b.nick)+': '+x.n+'/'+BOND_ROOMS+' rooms together').join(' &middot; ')+'</p>':'')+'</section>';
}
// ===== R22 PR A: the Bone Workshop's bench (game-workshop.js) =====
function gardenHTML(){   // the Embalmery's grave garden: plots, growth, fertilizers, grafts
  if(!gardenOpen()) return ''; const L=gardenL(), sel=ui.gsel;
  let h='<p class="group-h">The grave garden '+L.length+'/'+gardenPlots()+'</p>';
  if(!L.length) return h+'<p class="u-sub">Plant a kept body to let it grow: a level a day from the third day, a stage higher from the fifth, rotten from the eighth.</p>';
  return h+L.map((p,i)=>{ const G=gGrowth(p), f=p.f||{}, w=Math.min(100,Math.round(G.d/gRotAt(p)*100));
    const what=G.rot?'Over-ripe: it will rise Rotten':G.st?'Rises '+STAGES[G.st].trim()+(G.lv?', '+G.lv+' level'+(G.lv>1?'s':'')+' higher':''):G.lv?'Rises '+G.lv+' level'+(G.lv>1?'s':'')+' higher':'Rises as it was';
    const ferts=[['meal','Bone Meal',GARDEN_MEAL+' dust: a level'],['salt','Grave Salt','a salt: a day before it rots'+(f.salt?' ('+f.salt+'/'+GARDEN_SALT_MAX+')':'')],['blood','Blood Soil',GARDEN_BLOOD+' mender trophies: it rises Warded'],['moon','Moonlit Water','only on a Pale Tide: a stage more']].concat(PURSE_ON?[['ess','Essence',PS_FERT+' Soul Essence: it ripens a day sooner'],['gsalt','Grain-salt','a sack of grain-salt: as Grave Salt']].filter(([k])=>k==='ess'?SPIRIT_ON&&(f.ess||psEss()>0):VIL_ON&&psSalt()>0):[]);
    return '<div class="b-row gdn"><span>'+p.c.name+' &middot; Lv '+p.c.lvl+' &middot; day '+G.d+(p.g?' &middot; grafted: '+p.g:'')+'</span><button class="btn small primary" data-a="gdnraise" data-k="'+i+'">Raise &middot; '+gardenChance(i)+'%</button>'
     +'<span class="u-sub">'+what+' &middot; +'+G.ch+'% to raise</span><div class="bar gdn-bar"><i class="fill'+(G.rot?' bad':'')+'" style="width:'+w+'%"></i></div>'
     +'<div class="btns">'+ferts.map(([k,n,d])=>'<button class="btn small" data-a="fert" data-k="'+i+'|'+k+'"'+(fertCan(p,k)?'':' disabled')+' title="'+d+'">'+n+((k==='salt'?f.salt>=GARDEN_SALT_MAX:f[k])?' &#10003;':'')+'</button>').join('')
     +(p.g?'':'<button class="btn small" data-a="gsel" data-k="'+i+'"'+(graftOpts(p).length?'':' disabled title="Graft: '+GRAFT_TRO+' trophies of another kind with a kit"')+'>Graft</button>')+'</div>'
     +(sel===i&&!p.g?'<div class="btns">'+graftOpts(p).map(k=>'<button class="btn small" data-a="graft" data-k="'+i+'|'+k+'" title="'+KITS[KIT_OF[k]].name+': '+KITS[KIT_OF[k]].rule+'">'+k+' &middot; '+KITS[KIT_OF[k]].name+'</button>').join('')+'</div>':'')+'</div>'; }).join('');
}
function gardenChance(i){ const p=gardenL()[i]; if(!p) return 0; const G=gGrowth(p), c=Object.assign({},p.c,{lvl:Math.min(S.player.lvl+2,(p.c.lvl|0)+G.lv)},G.rot?{cd:'rot'}:{}); EMB_RAISING=false; GARDEN_RAISING=G.ch; try{ return raiseChance(c); } finally{ GARDEN_RAISING=0; } }
function wsSt(){ ui.ws=ui.ws&&typeof ui.ws==='object'?ui.ws:{s:'fr'}; return ui.ws; }
function wsPickHTML(){   // what can go in the slot picked now: parts, or cores
  const W=wsSt(), s=W.s||'fr', rep=W.r!=null;
  if(s==='co'||s==='c2'){ const o=coreOpts(); return o.length?o.map(([k,n])=>'<button class="btn small'+(W.co===k&&!rep?' primary':'')+'" data-a="wspick" data-k="'+k+'">'+(k==='soul'?'Soul core &middot; '+dust(CONS_SOUL_DUST):k==='shard'?'Rift core &middot; '+CONS_SHARD+' shards':n)+'</button>').join(''):'<span class="u-sub">No core at hand. A core is a spare boss heart, '+CONS_SOUL_DUST+' bone dust or '+CONS_SHARD+' Rift shards.</span>'; }
  const K=partKinds().filter(k=>s!=='pl'||kindInfo(k).role==='vanguard'); return K.length?K.map(k=>{ const I=kindInfo(k); return '<button class="btn small'+(W[s]===k&&!rep?' primary':'')+'" data-a="wspick" data-k="'+k+'" title="'+ROLES[I.role].label+' &middot; '+DUNGEONS[Math.min(I.g,DUNGEONS.length-1)].name+'">'+k+' &times;'+partsOf(k)+'</button>'; }).join(''):'<span class="u-sub">No parts yet. Sew them from trophies or cut them from kept bodies.</span>';
}
function wsPreviewHTML(c){
  const m=consPreview(c), p=consCost(c), kits=consKits(m).map(k=>KITS[k]?KITS[k].name:k), why=consWhy(c), T=consTier(c);
  return '<div class="ws-card"><b>'+m.name+'</b> <span class="u-sub">'+ROLES[m.role].label+' &middot; Lv '+m.lvl+'</span>'
   +'<div class="u-sub">HP '+m.maxHp+' &middot; attack '+m.atk+' &middot; '+DTYPE[consType(m)||'phys'].name+' blows'+(T&&T.t>T.avg?' &middot; mismatched parts: -'+Math.round(CONS_LOW*(T.t-T.avg)*100)+'%':'')+'</div>'
   +(kits.length||(m.ht&&m.ht.length)?'<div class="u-sub">Head: '+kits.map(k=>k+' (a full echo)').concat((m.ht||[]).map(t=>TRAITS[t]?TRAITS[t].name:t)).join(', ')+'</div>':'')
   +(c.co?'<div class="u-sub">Core: '+coreName(c.co)+'</div>':'')
   +'<div class="btns"><button class="btn small primary" data-a="wsbuild"'+(why?' disabled title="'+why+'"':'')+'>Build &middot; '+gold(p.g)+' + '+dust(p.d)+' &middot; a watch</button>'+(why?'<span class="u-sub">'+why+'</span>':'')+'</div></div>';
}
function wsHTML(){
  if(!consOpen()) return ''; const W=wsSt(), slots=CONS_SLOTS.concat(hasSpec('workshop',5,'a')?['h2']:[]), rep=W.r!=null&&consAll().find(m=>m.uid===W.r&&!m.broken);
  if(W.r!=null&&!rep) delete W.r;
  let h='<p class="group-h">The workbench</p>';
  const sw=sewable(), body=(S.embalm||[]).map((x,i)=>[x,i]).filter(([x])=>x.c&&!x.c.boss&&kindInfo(x.c.base));
  if(sw.length) h+='<p class="u-sub">Sew a part from '+partTrophies()+' trophies:</p><div class="btns">'+sw.map(n=>'<button class="btn small" data-a="wssew" data-k="'+n+'">'+n+'</button>').join('')+'</div>';
  if(body.length) h+='<p class="u-sub">Cut a kept body into '+(hasSpec('workshop',3,'b')?'two parts':'a part')+':</p><div class="btns">'+body.map(([x,i])=>'<button class="btn small" data-a="wscut" data-k="'+i+'">'+x.c.name+'</button>').join('')+'</div>';
  if(rep){ const T=consTier(rep.cons), g=CONS_REPLACE*((T?T.t:0)+1); h+='<p class="q-note">Replacing a part of '+rep.nick+'. The old part is lost. Pick the slot, then the new part. Cost: '+gold(g)+'</p>'; }
  const shown=rep?slots.concat(CONS_EVO_IDS):slots;
  h+='<div class="btns">'+shown.map(s=>{ const v=rep?rep.cons[s]:W[s], lock=rep&&CONS_EVO[s]&&!evoOpen(rep,s); if(lock) return '<button class="btn small" disabled title="'+evoRule(s)+'">'+CONS_SLOT_NAME[s]+': at '+STAGES[CONS_EVO[s]].trim()+'</button>'; return '<button class="btn small'+(W.s===s?' primary':'')+'" data-a="wsslot" data-k="'+s+'"'+(CONS_EVO[s]?' title="'+evoRule(s)+'"':'')+'>'+CONS_SLOT_NAME[s]+': '+(v?(s==='co'||s==='c2'?coreName(v):s==='fr'?v+' ('+ROLES[kindInfo(v).role].label+')':v):'empty')+'</button>'; }).join('')+(rep?'<button class="btn small" data-a="wsrep" data-k="">Done</button>':'')+'</div>';
  if(rep&&CONS_EVO[W.s]) h+='<p class="u-sub">'+evoRule(W.s)+'</p>';
  h+='<div class="btns">'+wsPickHTML()+'</div>';
  if(!rep&&W.fr&&W.ar&&W.hd) h+=wsPreviewHTML({fr:W.fr,ar:W.ar,hd:W.hd,co:W.co||'',h2:W.h2});
  const own=consAll();
  if(own.length) h+='<p class="group-h">Constructs '+own.filter(m=>!m.broken).length+'/'+consCap()+'</p>'+own.map(m=>{ const c=m.broken!=null?consRepairCost(m):null, rd=m.broken!=null&&consRepairReady(m);
    return '<div class="b-row"><span>'+m.nick+' &middot; '+m.name+' &middot; Lv '+m.lvl+'</span>'
     +(m.broken!=null?'<button class="btn small" data-a="wsfix" data-k="'+m.uid+'"'+(rd&&S.gold>=c.g&&(S.dust||0)>=c.d?'':' disabled')+'>'+(rd?'Repair'+(c.g?' &middot; '+gold(c.g)+' + '+dust(c.d):' &middot; free'):'Broken: it can be mended tomorrow')+'</button>'+(rd&&psPlateCan(m)?'<button class="btn small" data-a="wsfix" data-k="'+m.uid+'|o"'+((S.dust||0)>=c.d?'':' disabled')+'>Repair with plates &middot; '+PS_PLATE+' ore + '+dust(c.d)+'</button>':'')
      :'<button class="btn small" data-a="wsrep" data-k="'+m.uid+'">Replace a part</button>')+'<span class="u-sub">'+[m.cons.fr,m.cons.ar,m.cons.hd].concat(m.cons.h2?[m.cons.h2]:[]).join(' / ')+' &middot; '+coreName(m.cons.co)+CONS_EVO_IDS.filter(k=>m.cons[k]).map(k=>' &middot; '+CONS_SLOT_NAME[k]+': '+(k==='c2'?coreName(m.cons[k]):m.cons[k])).join('')+'</span></div>'; }).join('');
  return h;
}
const bondPct=v=>Math.round(Math.abs(v)*100)+'%';
