// R40: the Hero home: skills, gear and the bag, the Heartforge, brewing, scars, the form and the Purse.
function heartforgeHTML(bagFull){   // the Heartforge (game-forge.js): pick a heart, a slot and its lines
  const hs=hfHearts(); let h='<p class="group-h">Heartforge</p>'+brief('hforge','A boss, warden, secret master or Hunger heart, gold and bone dust forge a piece of its set in the slot you pick, with the bonus lines you choose from the boss\'s six, at the top of their range. Secret masters and the Hunger add a minor power. Reforging keeps the lines; a second heart swaps one.','q-note');
  if(!hs.length) return h+'<p class="q-note">You hold no heart that the forge can use yet.</p>';
  const boss=hs.includes(hfKey(ui.hfB))?ui.hfB:hs[0].slice(2), I=hfInfo(boss), slot=SLOTS[ui.hfS]?ui.hfS:'weapon', ok=hfLinesFor(boss,slot), want=I.n-(I.pw?1:0), sel=(ui.hfL||[]).filter(k=>ok.includes(k)).slice(0,want), c=hfCost(boss);
  h+='<div class="chips">'+hs.map(k=>'<button class="btn small'+(k.slice(2)===boss?' primary':'')+'" data-a="hfb" data-k="'+k.slice(2)+'" aria-pressed="'+(k.slice(2)===boss)+'">'+TROPHY[k].name+' &times;'+S.trophies[k]+'</button>').join('')+'</div>';
  h+='<div class="chips">'+GEAR_SLOTS.map(sl=>'<button class="btn small'+(sl===slot?' primary':'')+'" data-a="hfs" data-k="'+sl+'" aria-pressed="'+(sl===slot)+'">'+SLOTS[sl]+'</button>').join('')+'</div>';
  h+='<p class="q-note">Pick '+want+' line'+(want>1?'s':'')+(I.pw?', plus '+HF_POW[I.pw].name+': '+HF_POW[I.pw].desc:'')+'</p><div class="chips">'+ok.map(k=>'<button class="btn small'+(sel.includes(k)?' primary':'')+'" data-a="hfl" data-k="'+k+'" aria-pressed="'+sel.includes(k)+'">'+statTxt(k,hfLineVal(I,k))+'</button>').join('')+'</div>';
  const can=hfCan(boss,slot,sel), guard=hfGuard(boss), conf=ui.confirm==='hf';
  return h+'<div class="btns"><button class="btn small '+(guard?'warn':'primary')+'" data-a="hforge"'+(can?'':' disabled')+'>'+(conf?'Press again: a unique you hold still needs this heart':'Forge &middot; '+gold(c.g)+' &middot; '+dust(c.d))+'</button>'+(bagFull?'<span class="q-note bad">Your bag is full.</span>':'')+'</div>';
}
function hfSwapHTML(it){   // a heartforged piece: a second heart of its boss swaps one line (game-forge.js)
  if(!it||!it.hf||S.mode!=='town'||!it.ro) return ''; const n=S.trophies[hfKey(it.hf)]||0, open=ui.hfsw===it.u;
  let h='<button class="btn small" data-a="hfsw" data-k="'+it.u+'" aria-expanded="'+open+'"'+(n?'':' disabled')+' title="A heart of '+it.hf+' swaps one line for another of its list">Swap a line &middot; 1 heart ('+n+')</button>';
  if(open&&n){ const left=hfLinesFor(it.hf,ITEM[it.id].slot).filter(k=>!it.ro.some(r=>r[0]===k));
    h+='<div class="ench">'+it.ro.map((r,i)=>left.map(k=>'<button class="btn small" data-a="hfswap" data-k="'+it.u+'|'+i+'|'+k+'">'+statTxt(r[0],r[1])+' &rarr; '+statTxt(k,hfLineVal(hfInfo(it.hf),k))+'</button>').join('')).join('')+'</div>'; }
  return h;
}
function loadoutHTML(){   // three named setups on the Gear page, in town once the Necropolis is open: Use is one press, Save over a stored one is two
  if(S.mode!=='town'||!townOpen()) return ''; const LS=Array.isArray(S.loadouts)?S.loadouts:[];
  return '<section class="win lo-w" aria-labelledby="h-lo"><h2 class="win-h" id="h-lo">Loadouts</h2><div class="lo-strip">'+Array.from({length:LOADOUT_N},(x,i)=>{ const L=LS[i]||{}, s=L.s, conf=ui.confirm==='lo'+i;
    return '<div class="lo-slot'+(s?'':' empty')+'">'+(ui.lren===i?'<div class="rn-row"><input id="lrn" class="rn-in" maxlength="'+NICK_MAX+'" value="'+cleanNick(ui.lrn==null?loadoutName(i):ui.lrn)+'" aria-label="New name for '+loadoutName(i)+'"><button class="btn small primary" data-a="loren" data-k="'+i+'">Save</button><button class="btn small" data-a="lorenx">Cancel</button></div>'
       :'<b class="lo-n">'+loadoutName(i)+'</b>')
     +'<span class="u-sub">'+(s?GEAR_SLOTS.filter(sl=>s.gear&&s.gear[sl]).length+' worn &middot; '+s.army.length+' in the army':'Empty')+'</span>'
     +'<div class="lo-btns"><button class="btn small primary" data-a="louse" data-k="'+i+'"'+(s?'':' disabled')+'>Use</button><button class="btn small'+(conf?' warn':'')+'" data-a="losave" data-k="'+i+'">'+(conf?'Confirm':'Save here')+'</button>'
     +(ui.lren===i?'':'<button class="linkbtn" data-a="loreno" data-k="'+i+'">Rename</button>')+'</div></div>'; }).join('')+'</div></section>';
}
function sortedBag(){
  const by=ui.sort||'tier', D=it=>ITEM[it.id], score=it=>D(it).tier*100+D(it).set*10+((it.ro&&it.ro.length)||0);
  const order={weapon:0,armor:1,relic:2};
  return S.inv.slice().sort(by==='new'?(a,b)=>b.u-a.u:by==='slot'?(a,b)=>order[D(a).slot]-order[D(b).slot]||score(b)-score(a):(a,b)=>score(b)-score(a)||D(a).name.localeCompare(D(b).name));
}
function junkHTML(){
  const j=S.inv.filter(isJunk); if(!j.length||S.mode!=='town') return '';
  const g=j.reduce((a,it)=>a+sellValue(it),0);
  return '<button class="btn small warn" data-a="junk">'+(ui.confirm==='junk'?'Press again to sell '+j.length+' for '+gold(g):'Sell junk ('+j.length+' Common and Uncommon) &middot; '+gold(g))+'</button>';
}
function tierBulkHTML(kind){   // kind 'sell' or 'salv'
  if(S.mode!=='town'||(kind==='salv'&&!workOpen())) return '';
  return BULK_TIERS.map(t=>{ const lot=tierLot(t); if(!lot.length) return ''; const key=(kind==='sell'?'st':'sv')+t;
    const v=lot.reduce((a,it)=>a+(kind==='sell'?sellValue(it):dustValue(it)),0), price=kind==='sell'?gold(v):dust(v);
    return '<button class="btn small bulk t'+t+'" data-a="'+(kind==='sell'?'selltier':'salvtier')+'" data-k="'+t+'">'+(ui.confirm===key?'Press again: '+lot.length+' for '+price:(kind==='sell'?'Sell':'Salvage')+' '+TIERS[t]+' ('+lot.length+') &middot; '+price)+'</button>'; }).join(''); }
function salvJunkHTML(){
  const j=S.inv.filter(isJunk); if(!j.length||S.mode!=='town'||!workOpen()) return '';
  const n=j.reduce((a,it)=>a+dustValue(it),0);
  return '<button class="btn small" data-a="sjunk">'+(ui.confirm==='sjunk'?'Press again to salvage '+j.length+' for '+dust(n):'Salvage junk &middot; '+dust(n))+'</button>';
}
function bagHTML(){
  const sl=VIEW.bag||'all', all=sortedBag().filter(it=>sl==='all'||ITEM[it.id].slot===sl), n=Math.max(BAG_PAGE,ui.bagN|0), more=all.length-n;
  const rows=all.slice(0,n).map(it=>{ const d=ITEM[it.id], cur=S.equip[d.slot], conf=ui.confirm==='d'+it.u;
    return itemCard(it,'<button class="btn small primary" data-a="equip" data-k="'+it.u+'">'+(cur?'Swap':'Equip')+'</button>'+(d.uq?'':lockBtn(it))
      +reforgeBtn(it)
      +(d.uq||it.lk?'':(workOpen()?'<button class="btn small" data-a="salvage" data-k="'+it.u+'" title="Break it into bone dust">Salvage &middot; '
        +dust(dustValue(it))+'</button>':'')
        +'<button class="btn small warn" data-a="discard" data-k="'+it.u+'">'+(conf?'Confirm':'Discard')+'</button>'),true); }).join('');
  return '<section class="win" aria-labelledby="h-bag"><h2 class="win-h" id="h-bag">Bag '+S.inv.length+'/'+bagMax()+(workOpen()?' &middot; '+dust(S.dust||0):'')+'</h2>'
   +'<p class="lede">Uniques ignore the bag limit. Green lines are bonus rolls.</p>'
   +(ui.msg&&ui.msg.mk?'<div class="note '+(ui.msg.c||'')+'"><span>'+ui.msg.m+'</span></div>':'')
   +(S.inv.length?'<div class="bag-tools">Sort: '+Object.keys(BAG_SORTS).map(k=>'<button class="linkbtn" data-a="sort" data-k="'+k+'" aria-pressed="'+((ui.sort||'tier')===k)+'">'+BAG_SORTS[k]+'</button>').join('')+' &middot; Show: '+[['all','All']].concat(GEAR_SLOTS.map(x=>[x,SLOTS[x]])).map(([k,t])=>'<button class="linkbtn" data-a="bagsl" data-k="'+k+'" aria-pressed="'+(sl===k)+'">'+t+'</button>').join('')+junkHTML()+salvJunkHTML()+tierBulkHTML('salv')+'</div>':'')
   +(rows?'<div class="items">'+rows+'</div>':(S.inv.length?'<p class="lede">No '+(SLOTS[sl]||'').toLowerCase()+' pieces in the bag. <button class="linkbtn" data-a="bagsl" data-k="all">Show all</button></p>':'<p class="lede">Empty. Kill things and clear rooms to fill it.</p>'))
   +(more>0?'<div class="btns"><button class="btn small" data-a="bagmore">Show '+Math.min(BAG_PAGE,more)+' more ('+more+' not shown)</button></div>':'')+'</section>';
}
function skillsHTML(){
  const P=S.player, spent=Object.values(P.skills).reduce((a,b)=>a+b,0);
  let h='<section class="win" aria-labelledby="h-sk"><h2 class="win-h" id="h-sk">Skills &middot; '+P.sp+' point'+(P.sp===1?'':'s')+' to spend</h2>'
   +brief('skills','You earn one skill point each level. Active skills appear as buttons in battle (keys 4 and up). They cost mana, and their cooldowns reset every room. Passive skills always apply. Each skill has '+SK_MAX+' ranks, and each rank needs '+SK_STEP+' more levels than the last.','lede');
  [['active','Active'],['passive','Passive']].forEach(g=>{
    h+='<p class="group-h">'+g[1]+'</p><div class="items">'+SKILLS.filter(s=>s.type===g[0]).map(s=>{
      const rk=sk(s.id), next=rk+1, req=rk<SK_MAX?skReq(s,next):0, lockedLv=rk<SK_MAX&&P.lvl<req;
      const meta=(s.type==='active'?skCost(s)+' mana &middot; cooldown '+s.cd+' turn'+(s.cd>1?'s':'')+' &middot; ':'')+'Unlocks at Lv '+s.lv;
      const body='<div class="u-sub">'+(rk?'<span class="ok">Rank '+rk+':</span> '+s.desc(rk):s.desc(1))+'</div>'
        +(rk&&rk<SK_MAX?'<div class="u-sub dim">Rank '+next+(lockedLv?' (Lv '+req+')':'')+': '+s.desc(next)+'</div>':'');
      const M=SKILL_MODS[s.id], mod=skMod(s.id);
      const modH=rk>=SK_MAX?(mod?'<div class="u-sub ok">Upgrade: <b>'+M[mod][0]+'</b>. '+M[mod][1]+'</div>'
          :'<div class="u-sub">Choose an upgrade:</div><div class="btns" style="margin:4px 0 0">'+['a','b'].map(c=>'<button class="btn small primary" data-a="skmod" data-k="'+s.id+'|'+c+'" title="'+M[c][1]+'">'+M[c][0]+': '+M[c][1]+'</button>').join('')+'</div>')
        :'<div class="u-sub dim">At rank '+SK_MAX+', choose: '+M.a[0]+' ('+M.a[1].replace(/\.$/,'')+') or '+M.b[0]+' ('+M.b[1].replace(/\.$/,'')+').</div>';
      const btn=rk>=SK_MAX?'<span class="u-tag ok">Mastered</span>'
        :lockedLv?'<button class="btn small" disabled>Reach Lv '+req+'</button>'
        :'<button class="btn small primary" data-a="learn" data-k="'+s.id+'"'+(P.sp<=0?' disabled':'')+'>'+(rk?'Rank up':'Learn')+'</button>';
      return '<div class="tt-row'+(rk?' on':'')+(!rk&&lockedLv?' off':'')+'"><div><h4>'+s.name+' <span class="u-tag">'+rk+'/'+SK_MAX+'</span></h4><div class="u-sub">'+meta+'</div>'+body+modH+runeRowHTML(s)+'</div>'+btn+'</div>';
    }).join('')+'</div>';
  });
  h+=capHTML();   // mastery paths and capstones (src/ui-progression.js)
  h+=sgnHTML();   /* the signature (game-builds.js) */
  h+='<p class="group-h">Ultimate'+(P.lvl<ULT_LV?' &middot; opens at level '+ULT_LV:'')+'</p>'+brief('ult','Soul Siphon harvests a Soul, and every elite or boss that falls gives one. With '+SOUL_MAX+' Souls, unleash your ultimate in battle (key R). Choose one here; you can switch for free in town.','q-note')+'<div class="items">'
   +Object.keys(ULTS).map(id=>{ const U=ULTS[id], on=P.ult===id; return '<div class="tt-row'+(on?' on':'')+(P.lvl<ULT_LV?' off':'')+'"><div><h4>'+U.name+'</h4><div class="u-sub">'+U.desc+'</div></div>'
     +(on?'<span class="u-tag ok">Chosen</span>':'<button class="btn small primary" data-a="ult" data-k="'+id+'"'+(P.lvl<ULT_LV?' disabled':'')+'>Choose</button>')+'</div>'; }).join('')+'</div>';
  if(spent) h+='<div class="btns"><button class="btn small warn" data-a="skreset">'+(ui.confirm==='skreset'?'Press again to forget all skills':'Forget all skills ('+spent+' back)')+'</button></div>';
  return h+'</section>';
}
function buildLineHTML(){   // the build summary on the Status panel: leaning path, signature, slotted runes (game-builds.js)
  const P=S.player, k=Object.keys(PATHS), best=Math.max(...k.map(pathPts)); if(best<=0) return ''; const p=k.filter(x=>pathPts(x)===best), lean=p.includes(P.capPath)?P.capPath:p[0], sp=sgnPath();
  const rn=Object.values(P.runes||{}).filter(id=>RUNES[id]).map(id=>RUNES[id].name);
  return '<p class="u-sub"><span>Build: '+PATHS[lean].name+' ('+best+(best===1?' point)':' points)')+'</span>'+(sp?' &middot; <span>Signature: '+SGN[sp].name+'</span>':'')+(rn.length?' &middot; <span>Runes:</span> '+rn.map(n=>'<span>'+n+'</span>').join(', '):'')+'</p>'; }
function sgnHTML(){   // the signature card on the Skills page (game-builds.js)
  const P=S.player, p=sgnPath(); let h='<p class="group-h">Signature'+(P.lvl<SGN_LV?' &middot; opens at level '+SGN_LV:'')+'</p>';
  if(!p) return h+'<p class="q-note">'+(P.lvl<SGN_LV?'At level '+SGN_LV+' the path with the most skill points (at least '+CAP_MIN+') gives its signature: one active, '+SGN_COST+' mana, once a room.':'Spend at least '+CAP_MIN+' points in one path to gain its signature.')+'</p>';
  return h+'<div class="tt-row on"><div><h4>'+SGN[p].name+' <span class="u-tag">'+PATHS[p].name+'</span></h4><div class="u-sub">'+SGN_COST+' mana &middot; once a room &middot; key T</div><div>'+SGN[p].desc()+'</div></div></div>';
}
function runeRowHTML(s){   // the rune slot on an active skill's card (game-builds.js)
  if(s.type!=='active'||!sk(s.id)) return ''; const own=RUNE_IDS.filter(id=>RUNES[id].sk===s.id&&runeOwned(id)), cur=S.player.runes&&S.player.runes[s.id];
  if(!own.length) return '<div class="u-sub dim rune-row">Rune: none found yet ('+RUNE_IDS.filter(id=>RUNES[id].sk===s.id).map(id=>RUNES[id].name).join(' or ')+')</div>';
  return '<div class="rune-row chips"><span class="u-sub">Rune:</span>'+own.map(id=>'<button class="btn small'+(cur===id?' primary':'')+'" data-a="rune" data-k="'+s.id+'|'+id+'" aria-pressed="'+(cur===id)+'" title="'+RUNES[id].desc+'"'+(S.mode!=='town'?' disabled':'')+'>'+RUNES[id].name+'</button>').join('')+'</div>';
}
function brewHTML(){
  let h='<p class="group-h">Brewing</p>'+brief('brew2','Recipes take trophy parts of a role (the part words: Fang, Hide, Relic...) from a gate or deeper, plus a little gold. Tower trophies count as the deepest gate. Oils, incense and charms wait in your stash for the Gates page, banners for tonight\'s raids; draughts go on your belt.','q-note');
  h+='<p class="q-note">Your parts: '+['striker','reaper','mender','vanguard'].map(r=>partCount(r,0)+' '+r).join(' &middot; ')+' &middot; spare hearts '+spareHearts().reduce((a,[,n])=>a+n,0)+'</p>';
  for(const kind of BREW_KINDS){ h+='<p class="group-h">'+BREW_KIND_NAME[kind]+'</p><div class="items">'+BREW_IDS.filter(id=>BREWS[id].kind===kind).map(id=>{ const B=BREWS[id], n=B.belt?(S.belt[B.belt]||0):stashN(id), cap=B.belt?beltMax():BREW_STASH;
    return '<div class="tt-row"><div><h4>'+B.name+' <span class="u-tag">'+n+'/'+cap+'</span></h4><div class="u-sub">'+B.desc+' Needs '+partsTxt(B)+'.</div></div><button class="btn small primary" data-a="brewx" data-k="'+id+'"'+(brewCan(id)?'':' disabled')+'>Brew &middot; '+gold(brewGold(id))+'</button></div>'; }).join('')+'</div>'; }
  return h;
}
function phylHTML(){
  if(!PHYL_ON) return ''; const P=S.player, c=corrI(), b=corrBand(), town=S.mode==='town';
  let h='<div class="ph-row" title="Corruption: what the Ledger has made of you. Dark power raises it; restraint lowers it.">'+inkStain(c)+'<span><b>Corruption '+c+'</b> &middot; '+b.name+(phylOn()?' &middot; <span class="ph-v">'+VESSELS[P.phyl.v].name+(P.phyl.cr?' (cracked until dawn)':'')+'</span>':'')+'</span></div>';
  const fx=[]; if(c>=CORR_SEEN) fx.push('sieges bring one more foe each wave; the villages cool a step a day'); if(c>=CORR_HUNGER) fx.push('the Ledger may hunger at dawn'); if(P.named) fx.push('the Grand Inquisitor knows your name');
  if(fx.length){ const t=fx.join('; '); h+='<p class="u-sub ph-fx">'+t[0].toUpperCase()+t.slice(1)+'.</p>'; }
  if(P.hun&&P.hun.d===S.day) h+='<div class="chips"><span class="chip '+(P.hun.k==='dmg'?'mem-buff':'')+'">'+(P.hun.k==='dmg'?'Fed the Ledger: +5% damage until dawn':'Refused the Ledger: -5% max HP until dawn')+'</span></div>';
  if(hungerOpen()){ const v=hungerVictim(); h+='<div class="ph-hunger"><p class="q-note bad">The Ledger hungers. Give it one of your Reserve and your dead strike 5% harder today; refuse and it takes 5% of your max HP until dawn.</p><div class="btns"><button class="btn small danger" data-a="hunger" data-k="feed"'+(v?'':' disabled title="No one in your Reserve"')+'>'+(v?'Give it '+v.nick:'Give it a Reserve minion')+'</button><button class="btn small" data-a="hunger" data-k="refuse">Refuse</button></div></div>'; }
  h+=formHTML(town);
  if(phylCan()&&town) h+='<div class="ph-bind"><p class="q-note">The Ledger offers to bind your soul into a vessel. Once a day a killing blow will leave you at 1 HP, but your corruption will never fall under '+PHYL_FLOOR+'. Choose the vessel:</p><div class="btns">'+VESSEL_IDS.map(k=>'<button class="btn small primary" data-a="phylbind" data-k="'+k+'" title="'+VESSELS[k].desc+'">'+VESSELS[k].name+'</button>').join('')+'</div></div>';
  return h;
}
// ===== R21 PR B: the forms (game-phyl.js) =====
function formHTML(town){
  const P=S.player, k=formOf();
  if(k){ const F=FORMS[k], st=formSt(); return '<div class="ph-form f-'+k+'"><p><b>'+F.name+'</b> &middot; stage '+st+' of 3</p><p class="u-sub">'+F.gain+'.</p><p class="u-sub bad">Cost: '+F.cost+'.</p>'+(st>=2?'<p class="u-sub">'+F.s2[0]+': '+F.s2[1]+'.</p>':'<p class="u-sub dim">At corruption '+FM_FORM_S2+': '+F.s2[0]+'.</p>')+(st>=3?'<p class="u-sub">Apotheosis, '+F.apo[0]+': '+F.apo[1]+'. Once a run.</p>':'<p class="u-sub dim">At corruption '+FM_FORM_S3+': '+F.apo[0]+'.</p>')+'</div>'; }
  if(!town||!phylOn()||corr()<FM_FORM_AT||P.form) return '';
  return '<div class="ph-forms"><p class="q-note">The Ledger will rewrite you, once this cycle. Choose a form your build can carry:</p>'+FORM_IDS.map(f=>{ const F=FORMS[f], ok=F.ok();
    return '<div class="ph-fcard'+(ok?'':' dim')+'"><p><b>'+F.name+'</b> <span class="u-sub">'+F.need+'</span></p><p class="u-sub">'+F.gain+'.</p><p class="u-sub bad">Cost: '+F.cost+'.</p><button class="btn small'+(ok?' primary':'')+'" data-a="form" data-k="'+f+'"'+(ok?'':' disabled title="'+F.need+'"')+'>Take the form of the '+F.name+'</button></div>'; }).join('')+'</div>';
}
function apoBtnHTML(){ if(formSt()<3) return ''; const F=FORMS[formOf()]; return '<button class="btn ult'+(canApo()?' primary':'')+'" data-a="act" data-k="apo" title="'+F.apo[1]+'. Once a run."'+(canApo()?'':' disabled')+'>'+F.apo[0]+'</button>'; }
// ===== R21 PR A: the ink stain, the binding and the Hunger (game-phyl.js) =====
function inkStain(c){   // a blot that spreads with corruption, with drops thrown off past 25, 50 and 75
  const r=3+c*.065, k=c/100, q=x=>Math.round(x*10)/10;
  const d='M '+q(12-r)+' 12 Q '+q(12-r*1.05)+' '+q(12-r*1.1)+' 12 '+q(12-r*.95)+' Q '+q(12+r*1.25)+' '+q(12-r*1.05)+' '+q(12+r*.95)+' '+q(12+r*.15)+' Q '+q(12+r*.75)+' '+q(12+r*1.2)+' '+q(12-r*.15)+' '+q(12+r)+' Q '+q(12-r*1.2)+' '+q(12+r*.8)+' '+q(12-r)+' 12 Z';
  const drops=[[25,19.5,5,1.1],[50,4.5,19,1.4],[75,20,19.5,1.7]].filter(x=>c>=x[0]).map(x=>'<circle cx="'+x[1]+'" cy="'+x[2]+'" r="'+x[3]+'" fill="currentColor"/>').join('');
  return '<svg class="ink-stain" viewBox="0 0 24 24" width="28" height="28" aria-hidden="true"><path d="'+d+'" fill="currentColor" opacity="'+(.45+k*.55).toFixed(2)+'"/>'+drops+'</svg>';
}
function psForgeHTML(bagFull){ if(!PURSE_ON) return ''; let h='';
  if(psAbyss()) h+='<div class="items"><div class="tt-row"><div><h4>Abyssal forge <span class="u-tag">'+Math.min(psAbyss(),99)+'/'+PS_AB_N+' abyssal trophies</span></h4><div class="u-sub">Throne of Ash gear with one abyssal line &middot; costs '+gold(PS_AB_G)+'</div></div></div>'
    +Object.keys(ABYSS_LINE).map(l=>'<div class="tt-row"><div><h4>'+ABYSS_LINE[l].name+'</h4><div class="u-sub">'+ABYSS_LINE[l].d+'</div></div><div class="btns" style="margin:0">'+GEAR_SLOTS.map(sl=>{ const w=psAbyssWhy(sl,l); return '<button class="btn small" data-a="psab" data-k="'+sl+'|'+l+'"'+(w?' disabled title="'+w+'"':'')+'>'+SLOTS[sl]+'</button>'; }).join('')+'</div></div>').join('')+'</div>';
  if(psSeals()) h+='<div class="items"><div class="tt-row"><div><h4>Delver forge <span class="u-tag">'+Math.min(psSeals(),99)+'/'+PS_DV_N+' seals</span></h4><div class="u-sub">'+DUNGEONS[psDvGate()].name+' gear with the Delver mark &middot; costs '+gold(psDvG())+'. Two worn: +'+PS_DV_ROAD+'% damage on the roads and map sites. Three: crypt traps fire again at half, and delvers repelled leave a seal and +'+PS_DV_RP+' research points more.</div></div><div class="btns" style="margin:0">'
    +GEAR_SLOTS.map(sl=>{ const w=psDvWhy(sl); return '<button class="btn small" data-a="psdv" data-k="'+sl+'"'+(w?' disabled title="'+w+'"':'')+'>'+SLOTS[sl]+'</button>'; }).join('')+'</div></div></div>';
  return h; }
function purseRowHTML(C){ const n=C.held(), off=C.on&&!C.on(); const v=C.k==='ore'?n+'/'+ORE_HOLD:C.k==='salt'?n+'/'+VIL_SALT_MAX:C.k==='spirits'?n+' ('+new Set(Object.keys(S.spirits||{}).filter(k=>S.spirits[k]>0).map(k=>spiritParse(k).n)).size+' kinds)':C.k==='parts'?n+(n?' ('+Object.keys(S.parts||{}).filter(k=>S.parts[k]>0).slice(0,3).map(k=>k+' '+S.parts[k]).join(', ')+')':''):String(n);
  const list=L=>L.map(x=>'<span>'+x[0]+'</span>').join(', ');
  return '<div class="tt-row ps-row'+(off?' dim':'')+'"><div><h4>'+C.name+' <span class="u-tag num">'+(off?'off':v)+'</span></h4>'
   +(n||off?'<div class="u-sub">from: '+list(C.src)+'</div><div class="u-sub">spent: '+list(C.sink)+'</div>':'<div class="u-sub">Not met yet: '+C.src[0][0]+'.</div>')+'</div></div>'; }
function purseHTML(){
  let h='<section class="win ps-w" aria-labelledby="h-ps"><h2 class="win-h" id="h-ps">The Purse</h2>'+brief('purse','Every currency you hold, where it comes from and where it goes. Most can pay part of a price outside their home: look for a second price on the Forge, the Library, the Yard, the crypt, the garden, the Memorial and the black market.','q-note');
  h+='<div class="items">'+PURSE.filter(C=>C.k==='gold'||C.k==='dust'||PURSE_ON).map(purseRowHTML).join('')+'</div>';
  if(PURSE_ON&&S.mode==='town') h+=psClothHTML();
  if(PURSE_ON) h+='<p class="u-sub">Rough values in gold, as the black market weighs them: '+['shards','tok','ess','parts','ore','salt'].map(k=>({shards:'a shard',tok:'a token',ess:'an essence',parts:'a part',ore:'an ore',salt:'a sack'})[k]+' '+PURSE_VAL[k]).join(', ')+'.</p>';
  return h+'</section>'; }
// ===== R28: scars (game-scars.js) =====
function scarTip(s){ const D=SCARS[s.k]; return D.name+(s.rit?' (Mark of Survival)':s.deep?' (deepened)':'')+'. From '+D.from+'. Bane: '+scarLine(s,'bane')+'. Boon: '+scarLine(s,'boon')+'.'; }
function scarStripHTML(){   // the hero card: one chip a scar, both sides in its tooltip; the sixth waiting
  if(!SCAR_ON) return ''; const L=scarsL(), p=S.player.scarP; if(!L.length&&!p) return '';
  return '<div class="chips scar-strip">'+L.map(s=>'<span class="chip scar'+(s.rit?' rit':s.deep?' deep':'')+'" title="'+scarTip(s)+'"><i aria-hidden="true">&#10007;</i> '+scarName(s)+'</span>').join('')
    +(p?'<span class="chip bad" title="'+scarTip(p)+'">A sixth scar waits: '+SCARS[p.k].name+'</span>':'')+'</div>'; }
function scarsHTML(){   // the Gear page: heal, deepen, ritualize, and the replace dialog
  if(!SCAR_ON) return ''; const L=scarsL(), p=S.player.scarP, town=S.mode==='town'; if(!L.length&&!p) return '';
  const row=(s,i)=>{ const hw=scarHealWhy(i), dw=scarDeepWhy(i), rw=SCARS[s.k].boss?scarRitWhy(i):null;
    return '<div class="tt-row"><div><h4>'+scarName(s)+(s.av?' <span class="ok">Avenged</span>':'')+(s.rit?' <span class="ok">Mark of Survival</span>':s.deep?' <span class="dim">deepened</span>':'')+'</h4><small>From '+SCARS[s.k].from+', day '+s.day+'.</small>'
     +'<small class="bad">Bane: '+scarLine(s,'bane')+'</small><small class="ok">Boon: '+scarLine(s,'boon')+'</small></div><div class="btns">'
     +(p?'<button class="btn small warn" data-a="scrp" data-k="'+i+'"'+(S.mode==='battle'?' disabled':'')+'>Replace with '+SCARS[p.k].name+'</button>':'')
     +(town?'<button class="btn small" data-a="schl" data-k="'+i+'"'+(hw?' disabled title="'+hw+'"':'')+'>Heal &middot; '+scarHealG()+' gold</button>'
       +'<button class="btn small" data-a="scdp" data-k="'+i+'"'+(dw?' disabled title="'+dw+'"':'')+'>Deepen'+(scarFreeDeep()?'':' &middot; '+SCAR_TRO+' trophies')+'</button>'
       +(rw!=null?'<button class="btn small" data-a="scrt" data-k="'+i+'"'+(rw?' disabled title="'+rw+'"':'')+'>Ritualize &middot; a heart</button>':''):'')+'</div></div>'; };
  return '<section class="win" aria-labelledby="h-scars"><h2 class="win-h" id="h-scars">Scars &middot; '+L.length+'/'+SCAR_MAX+'</h2>'
   +(p?'<div class="tt-row"><div><h4 class="bad">The fall left a sixth scar: '+SCARS[p.k].name+'.</h4><small class="bad">Bane: '+scarLine(p,'bane')+'</small><small class="ok">Boon: '+scarLine(p,'boon')+'</small><small>Replace one below, or let it fade.</small></div><div class="btns"><button class="btn small" data-a="scfd">Let it fade</button></div></div>':'')
   +'<div class="items">'+L.map(row).join('')+'</div>'
   +'<p class="dim">'+T_('deaths')+' deaths. Deepening opens at '+SCAR_M_DEEP+', the ritual at '+SCAR_M_RIT+'; at '+SCAR_M_NAME+' death knows your name (+'+SCAR_NAME_HP+'% max HP).</p></section>'; }
function soPowTxt(n,slot,t){ const P=soPow(n,slot); if(!P) return ''; const K=soK({n,t,emp:0}); return P.st?STATL[P.st][0]+' line ('+(P.v>1?'x'+P.v+' ':'')+'a rolled line of the item\'s set at '+Math.round(K*100)+'%)':P.d(P.v*K); }
function soLineHTML(it){ if(!it.so||!SPIRIT_ON) return ''; const e=it.so.emp|0;
  return '<div class="i-so"><span class="so-gem'+(spiritBoss(it.so.n)?' boss':'')+'" aria-hidden="true"></span>Soul socket &middot; '+it.so.n+' ('+RANKS[it.so.t]+')'+(e?' &middot; empowered '+e+'/'+SO_EMP_MAX:'')+': <b>'+soDesc(it)+'</b></div>'; }
const soKitName=n=>spiritBoss(n)?'Boss':KITS[KIT_OF[n]]?KITS[KIT_OF[n]].name:'';
