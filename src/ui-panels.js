// ----- item icons + cards
Object.assign(GLYPH,{
 i_wa:'<path d="M16 1l3.5 15-3.5 3-3.5-3z"/><rect x="9" y="17" width="14" height="3" rx="1"/><rect x="14.5" y="20" width="3" height="8"/><circle cx="16" cy="29.5" r="2"/>',
 i_wb:'<rect x="15" y="9" width="2" height="21"/><circle cx="16" cy="6" r="5"/><circle class="c" cx="14" cy="5.5" r="1.3"/><circle class="c" cx="18" cy="5.5" r="1.3"/>',
 i_aa:'<path d="M10 3l6 3 6-3 7 5-3 6-3-1v16H9V13l-3 1-3-6z"/><path class="cs" d="M16 6v21"/>',
 i_ab:'<path d="M16 2c-4 0-7 3-8 7l-5 6 5 2-3 13h22l-3-13 5-2-5-6c-1-4-4-7-8-7z"/><path class="cs" d="M16 9v19"/>',
 i_ta:'<path class="s" style="stroke-width:2" d="M8 2c0 10 3 14 8 14s8-4 8-14"/><circle cx="16" cy="22" r="6.5"/><circle class="c" cx="16" cy="22" r="2.5"/>',
 i_tb:'<circle class="s" cx="16" cy="20" r="8" style="stroke-width:3.2"/><path d="M16 2l5 7h-10z"/>',
 i_tc:'<circle cx="16" cy="16" r="12"/><circle class="c" cx="16" cy="16" r="8"/><path d="M16 9l2 5 5 .5-4 3.5 1.2 5-4.2-2.7-4.2 2.7 1.2-5-4-3.5 5-.5z"/>',
 i_u0:'<g transform="translate(-5 6) scale(2)"><path d="M5 3l3 3 3-4 3 4 3-3-1.5 7h-9z"/></g><rect x="6" y="23" width="20" height="4"/>',
 i_u4:'<path d="M16 29C5 21 3 13 7 8c3-4 8-3 9 1 1-4 6-5 9-1 4 5 2 13-9 21z"/><path class="cs" d="M16 9c-1 5 1 9 0 14"/>'
});
const ITEM_HUE={weapon:'#6f665a',armor:'#5f5a52',relic:'#6e5e40'};   // gear is painted in worn steel, leather and brass; rarity shows on the frame and the name
const GLINT='<path class="glint" d="M51 5L52.2 9.8L57 11L52.2 12.2L51 17L49.8 12.2L45 11L49.8 9.8Z"/>';   // a small star of light on Legendary and Unique gear
// The tier also as a shape, for anyone who cannot tell the frame colours apart: one to five small diamonds (Common to Legendary), a star for a Unique.
const TIER_MARK=TIERS.map((n,t)=>'<svg class="tmark" viewBox="0 0 '+(t>=5?8:t*5+4)+' 8" aria-hidden="true">'+(t>=5?'<path d="M4 0L5 3L8 4L5 5L4 8L3 5L0 4L3 3Z"/>':Array.from({length:t+1},(x,i)=>'<path d="M'+(i*5+2)+' 1.5L'+(i*5+4)+' 4L'+(i*5+2)+' 6.5L'+i*5+' 4Z"/>').join(''))+'</svg>');
function iico(d){ const set=!d.uq&&!d.tower&&RANKS[d.set]!=null, g=iglyph(d), M=IMAT[g]||['metal',ITEM_HUE[d.slot]||'#6a655c'];   // each gate's set has its own metal and its rank letter in the corner; each piece its own shape and material
  return '<span class="ico t'+d.tier+(set?' s'+d.set:'')+'" aria-hidden="true"><svg viewBox="0 0 64 64" class="mt-'+M[0]+'" style="color:'+M[1]+'"><g filter="url(#paint)">'+(IC[g]||IC._)+'</g>'+(d.tier>=4?GLINT:'')+'</svg>'+(set?'<span class="rb gl r'+d.set+'">'+RANKS[d.set]+'</span>':'')+(TIER_MARK[d.tier]||'')+'</span>'; }
const statTxt=(k,v)=>(v>0?'+':'&minus;')+Math.abs(v)+STATL[k][1]+' '+STATL[k][0];
function statsHTML(d,it){ return Object.keys(d.stats).filter(k=>d.stats[k]).map(k=>'<span>'+statG(k,baseStat(it,d,k))+'</span>').join('')
  +((it&&it.ro)||[]).map(r=>'<span class="roll" title="Bonus line">'+statG(r[0],r[1])+'</span>').join(''); }
// A fold for long text: a native <details>, so it opens from the keyboard; ui.det remembers it across renders (ui-input.js). With keep the summary
// stays when open (a heading); without it the summary (a short line) gives way to the body, which holds the full text.
const detl=(k,sum,body,cls,keep)=>'<details class="more'+(keep?' keep':'')+(cls?' '+cls:'')+'" data-det="'+k+'"'+(ui.det&&ui.det[k]?' open':'')+'><summary>'+(keep?sum:'<span class="more-1">'+sum+'</span>')+' <span class="more-l">Details</span><span class="more-h">Hide details</span></summary><div class="more-b">'+body+'</div></details>';
function brief(k,t,cls){ return '<details class="more brief '+(cls||'q-note')+'" data-det="'+k+'"'+(ui.det&&ui.det[k]?' open':'')+'><summary title="'+t.replace(/<[^>]+>/g,'').replace(/"/g,'&quot;')+'"><span class="more-l">How it works</span><span class="more-h">Hide</span></summary><div class="more-b">'+t+'</div></details>'; }   // a rule text folded to one small link (its tooltip holds the text), the whole text one press away
function cmpHTML(it){   // what wearing this would change, against what is in that slot now
  const d=ITEM[it.id], cur=S.equip[d.slot]; if(cur&&cur.u===it.u) return '';
  if(!cur) return '<div class="cmp">Your '+SLOTS[d.slot].toLowerCase()+' slot is empty.</div>';
  const a=itStats(it), b=itStats(cur), keys=[...new Set(Object.keys(a).concat(Object.keys(b)))].filter(k=>(a[k]||0)!==(b[k]||0));
  return '<div class="cmp">vs '+ITEM[cur.id].name+': '+(keys.length?keys.map(k=>{ const v=(a[k]||0)-(b[k]||0); return '<span class="'+(v>0?'up':'down')+'">'+statG(k,v)+'</span>'; }).join(''):'<span>same stats</span>')+'</div>';
}
function usetLine(d){ if(d.uset==null) return ''; const U=USET[d.uset], n=usetCount(d.uset), worn=id=>GEAR_SLOTS.some(sl=>S.equip[sl]&&S.equip[sl].id===id);
  return detl('us'+d.uset,'Unique set: <b>'+U.name+'</b>'+(n?' ('+n+'/3 worn)':''),U.ids.map(id=>'<span class="'+(worn(id)?'on':'')+'">'+ITEM[id].name+'</span>').join(', ')
   +'<br><span class="'+(n>=2?'on':'')+'">2: '+buffTxt(U.b[2])+'</span> &middot; <span class="'+(n>=3?'on':'')+'">3: '+buffTxt(U.b[3])+'</span>','setl uset',1); }
function setLine(d){ if(d.tower||SET_NAMES[d.set]==null) return usetLine(d); const n=setCount(d.set), B=SET_BONUS[d.set];
  return detl('gs'+d.set,SET_NAMES[d.set]+' set'+(n?' ('+n+'/3 worn)':''),'<span class="'+(n>=2?'on':'')+'">2: '+buffTxt(B[2])+'</span> &middot; <span class="'+(n>=3?'on':'')+'">3: '+buffTxt(B[3])+'</span>','setl',1)+usetLine(d); }
function itemCard(it,acts,cmp){
  const d=ITEM[it.id];
  return '<div class="item t'+d.tier+(d.uq?' f-uq':'')+(it.hf?' f-hf':'')+(it.rb?' f-rb':'')+(it.aw?' f-aw':'')+'">'+iico(d)+'<div class="i-body"><div class="i-top"><span class="i-name">'+d.name+'</span><span class="i-tag">'+TIERS[d.tier]+' &middot; '+SLOTS[d.slot]+(!d.uq&&!d.tower&&RANKS[d.set]?'<span class="sr"> &middot; gate '+RANKS[d.set]+' set</span>':'')+(d.tower?' &middot; <span class="i-floor">Hell Tower '+d.floor+'</span>':'')+(it.aw?' &middot; <span class="i-aw" title="'+AWAKEN_TXT+'">Awakened '+AWAKEN_RN[it.aw]+'</span>':'')+'</span></div>'
   +'<div class="i-stats">'+statsHTML(d,it)+'</div>'+(it.rb&&RB_POW[it.rb.p]?'<div class="i-rb">Riftborn &middot; depth '+it.rb.d+' &middot; <b>'+RB_POW[it.rb.p].name+'</b>: '+rbDesc(it)+'</div>':'')+(it.hf?'<div class="i-hf">Heartforged from '+it.hf+(it.pw?' &middot; <b>'+HF_POW[it.pw].name+'</b>: '+HF_POW[it.pw].desc:'')+'</div>':'')+soLineHTML(it)+(d.flag?detl('fx'+d.flag,FLAGS[d.flag].split(':')[0],FLAGS[d.flag],'i-fx'):'')+setLine(d)+(cmp?cmpHTML(it):'')+'</div><div class="i-acts">'+(acts||'')+'</div></div>';
}
const lockBtn=it=>'<button class="btn small lockb'+(it.lk?' on':'')+'" data-a="lock" data-k="'+it.u+'" aria-pressed="'+!!it.lk+'" title="'+(it.lk?'Locked: never sold, salvaged or discarded. Press to unlock.':'Lock it so it is never sold, salvaged or discarded')+'">'+(it.lk?'Locked':'Lock')+'</button>';
const reforgeBtn=it=>S.mode!=='town'?'':ITEM[it.id].uq?awakenBtn(it):'<button class="btn small" data-a="reforge" data-k="'+it.u+'"'+(S.gold<reforgeCost(it)?' disabled':'')+' title="Re-roll its bonus lines">Reforge &middot; '+gold(reforgeCost(it))+'</button>'+enchBtn(it)+attuneBtn(it);
const attuneBtn=it=>!it.rb||it.rb.d>=RB_DMAX?'':'<button class="btn small" data-a="attune" data-k="'+it.u+'"'+(riftShards()<attuneCost(it)?' disabled':'')+' title="Raise its depth by '+RB_ATT_STEP+' with Rift Shards">Attune &middot; '+attuneCost(it)+' shards</button>';   // a Riftborn piece (game-rift.js)
const dust=n=>'<span class="dust-n">'+n.toLocaleString()+' dust</span>';
function enchBtn(it){   // Enchant opens the choices: add a line (if there is room) or re-roll one line
  if(ITEM[it.id].uq||it.hf||S.mode!=='town'||!workOpen()) return hfSwapHTML(it);
  const open=ui.ench===it.u, c=enchCost(it), poor=(S.dust||0)<c, ro=it.ro||[];
  let h='<button class="btn small" data-a="ench" data-k="'+it.u+'" aria-expanded="'+open+'" title="Spend bone dust on its bonus lines">Enchant</button>';
  if(open) h+='<div class="ench">'+(ro.length<lineMax(it)?'<button class="btn small primary" data-a="enchadd" data-k="'+it.u+'"'+(poor?' disabled':'')+'>Add a line &middot; '+dust(c)+'</button>':'')
    +ro.map((r,i)=>'<button class="btn small" data-a="enchline" data-k="'+it.u+'|'+i+'"'+(poor?' disabled':'')+'>Re-roll '+statTxt(r[0],r[1])+' &middot; '+dust(c)+'</button>'+temperBtn(it,i)+psTemperBtns(it,i)).join('')
    +(!ro.length&&!lineMax(it)?'<span class="u-sub">Common gear has no room for a bonus line.</span>':'')+'</div>';
  return h;
}
function awakenBtn(it){   // a unique: gold, bone dust and its boss's hearts raise its own stats a rank (game-phases-town.js AWAKENING)
  if(!workOpen()) return ''; const c=awakenCost(it); if(!c) return '<span class="u-sub">Fully awakened</span>';
  const T=TROPHY[c.key], have=S.trophies[c.key]||0;
  return '<button class="btn small" data-a="awaken" data-k="'+it.u+'"'+(canAwaken(it)?'':' disabled')+' title="'+AWAKEN_TXT+'">Awaken '+AWAKEN_RN[(it.aw|0)+1]+' &middot; '+gold(c.g)+' &middot; '+dust(c.d)+' &middot; '+(T?T.name:'hearts')+' '+have+'/'+c.h+'</button>'; }
function temperBtn(it,i){ const r=it.ro[i], to=temperTo(it,i), mx=rollMax(it,r[0]), c=temperCost(it);   // gold moves a line toward its best roll
  return to==null?'<span class="u-sub">'+statTxt(r[0],r[1])+': at its best</span>':'<button class="btn small" data-a="temper" data-k="'+it.u+'|'+i+'"'+(S.gold<c?' disabled':'')+' title="Move this line a quarter of the way to its best roll">Temper: '+r[1]+' &rarr; '+to+' (max '+mx+') &middot; '+gold(c)+'</button>'; }
const pc=p=>{ p*=100; return (p>=10?p.toFixed(0):p>=1?p.toFixed(1):p.toFixed(2))+'%'; };
function equipHTML(){
  const locked=S.mode==='battle';
  const rows=['weapon','armor','relic'].map(sl=>{ const it=S.equip[sl];
    return it?itemCard(it,locked?'':'<button class="btn small" data-a="unequip" data-k="'+sl+'">Unequip</button>'+reforgeBtn(it)):'<div class="gempty">No '+SLOTS[sl].toLowerCase()+' equipped.</div>'; }).join('');
  const sets=SET_NAMES.map((n,i)=>({n,i,c:setCount(i)})).filter(x=>x.c>=2);
  return '<section class="win'+foldCls('equip')+'" aria-labelledby="h-gear"><h2 class="win-h" id="h-gear">Equipment<span class="fold-sum">'+GEAR_SLOTS.filter(sl=>S.equip[sl]).length+'/3 worn</span>'+foldBtn('equip')+'</h2><div class="items">'+rows+'</div>'
   +(sets.length?sets.map(x=>'<p class="q-note ok">'+x.n+' set ('+x.c+'/3): '+buffTxt(SET_BONUS[x.i][2])+(x.c>=3?', '+buffTxt(SET_BONUS[x.i][3]):'')+'</p>').join(''):'')
   +USET.map((U,i)=>({U,c:usetCount(i)})).filter(x=>x.c>=2).map(x=>'<p class="q-note uset-on">'+x.U.name+' ('+x.c+'/3): '+buffTxt(x.U.b[2])+(x.c>=3?', '+buffTxt(x.U.b[3]):'')+'</p>').join('')+(locked?'<p class="q-note">Gear is locked while you fight.</p>':'')+'</section>';
}
const BAG_SORTS={tier:'Best first',slot:'By slot',new:'Newest'};
const BAG_PAGE=30;   // R18: a long bag shows BAG_PAGE pieces at a time (R40: 30, with a slot filter VIEW.bag; 40 measured 184-206 KB, over the 150 KB budget) ("Show more"), so a late save's Gear page stays quick
const traitTip=(m,t)=>TRAITS[t].desc+(TRAITS[t].story?' '+TRAITS[t].story:'')+(m.cd&&CORPSE_CONDS[m.cd]&&CORPSE_CONDS[m.cd].trait===t?' '+CORPSE_CONDS[m.cd].story:'');   // a death trait tells how its body died
function traitChips(m){
  const stage=m.stage||0, next=evoNext(m);
  return '<div class="traits">'+(m.traits||[]).map(t=>'<span class="trait'+(t==='commander'?' cmdr':'')+'" title="'+traitTip(m,t)+'">'+TRAITS[t].name+'</span>').join('')+(m.recl?'<span class="trait recl" title="Won back from the rival: +'+Math.round(RECL_K*100)+'% to its stats">Reclaimed</span>':'')+markChips(m)+bondChips(m)
    +(next!=null?'<span class="evo">Evolves at Lv '+next+'</span>':stage===STAGE_MAX?'<span class="evo">Eternal</span>':'')+'</div>';
}
function markChips(m){   // evolution marks: one chip per mark (empowered ones say so), and a waiting choice
  return [...new Set(m.marks||[])].map(k=>'<span class="trait mark" title="'+markDesc(m,k)+'">'+MARK[k].name+(markLv(m,k)>1?' (empowered)':'')+'</span>').join('')
    +(markPend(m)?'<span class="trait mark-pend" title="Choose its mark out of battle, in the Marks section of the Army page">Ready to choose</span>':'');
}

// What one more point in a stat would change, worked out from the real formulas (shown next to each + button).
const GAIN_G={Strike:'atk','Max HP':'hp',Mana:'mana',Siphon:'siph',Ward:'ward',Slots:'slot',crit:'crit','armor pierce':'pierce','damage taken':'dr','healing received':'heal','skill damage':'skill','minion attack':'matk','minion HP':'mhp',raise:'raise',minions:'mpow'};
const GAIN_W={Slots:'Army slots',crit:'Crit chance',raise:'Raise chance',minions:'Minion power'};   // the glyph's full word where the gain's own word is short
function statGainList(k){   // [name, change, unit] for each thing one more point changes
  const P=S.player, f=()=>({Strike:pAtk(),'Max HP':pMax(),Mana:pMana(),Siphon:pSiph(),Ward:pWard(),Slots:slots()}),
    g=()=>({crit:strCrit(),'armor pierce':strPen()*100,'damage taken':-conDr(),'healing received':conHeal(),'skill damage':intSkill(),'minion attack':statMinion(),'minion HP':conMinion()});   // percent parts
  const a=f(), ga=g(); P.stats[k]++; const b=f(), gb=g(); P.stats[k]--;
  const out=Object.keys(a).filter(x=>b[x]!==a[x]).map(x=>[x,b[x]-a[x],'']);
  for(const x in ga){ const d=Math.round((gb[x]-ga[x])*100)/100; if(d) out.push([x,d,'%']); }
  if(k==='will') out.push(['raise',RAISE_WILL,'%'],['minions',2,'%']);
  return out;
}
const statGain=k=>statGainList(k).map(([x,d,u])=>x+' '+(d>0?'+':'')+d+u).join(', ');
const gainG=k=>statGainList(k).map(([x,d,u])=>'<span class="sv">'+sgl(GAIN_G[x],GAIN_W[x]||x[0].toUpperCase()+x.slice(1))+(d>0?'+':'')+d+u+'</span>').join(' ');
function statusHTML(){
  const P=S.player, st=P.stats, ri=pRankI();
  const rows=[['strength','Strength','Strike damage, crit chance, armor piercing, minion attack, Command',['atk','crit','pierce','matk']],['constitution','Constitution','Max HP, damage taken, healing received, minion HP, Command, Endurance',['hp','dr','heal','mhp']],['intelligence','Intelligence','Mana, Siphon, Ward, skill damage, minion attack, Command',['mana','siph','ward','skill','matk']],['will','Will','Mana, army slots, raise odds, minion bond',['mana','slot','raise','mpow']]];
  const canAlloc=P.pts>0&&S.mode!=='battle';
  return '<section class="win" aria-labelledby="h-status"><h2 class="win-h" id="h-status">Status</h2>'
   +'<div class="id-row"><div class="badge r'+ri+'" title="Necromancer rank">'+RANKS[ri]+'</div><div><div class="who">Gravewalker</div>'+(faithOf()?'<div class="faith-l '+faithOf()+'" title="Devotion rank '+faithRank()+' of '+DEV_RANKS+'">'+FAITH[faithOf()].name+' &middot; '+faithRank()+'</div>':'')+(titleName()?'<div class="ttl" title="'+buffTxt(TITLE[S.ti.sel].b)+'">'+titleName()+'</div>':'')+(inscList().length?'<div class="ttl insc-l" title="Inscribed titles">'+inscList().map(id=>TITLE[id].name).join(' &middot; ')+'</div>':'')+sealsHTML()+'<div class="num dim" style="font-size:12px">Level '+P.lvl+'</div></div></div>'
   +'<div class="vials">'+vial('HP',P.hp,pMax(),'hp')+vial('Mana',P.mana,pMana(),'mp')+'</div>'+'<div class="xp-eng">'+meter('XP',P.xp,need(P.lvl),'xp')+'</div>'
   +((P.pts>0||P.sp>0)?'<div class="chips">'+(P.pts>0?'<span class="chip pts">'+P.pts+' unspent point'+(P.pts>1?'s':'')+'</span>':'')+(P.sp>0?'<span class="chip pts">'+P.sp+' skill point'+(P.sp>1?'s':'')+'</span>':'')+'</div>':'')
   +(remembered()?'<div class="chips"><span class="chip mem-buff" title="Honoured a fallen minion today">Remembered: +'+Math.round(MEM_HP*100)+'% minion max HP until dawn</span></div>':'')
   +pactChipsHTML()+phylHTML()+scarStripHTML()
   +'<div class="stats">'+rows.map(r=>'<div class="stat"><div>'+detl('st'+r[0],'<b>'+r[1]+'</b><span class="st-g">'+r[3].map(g=>sgl(g)).join('')+'</span>','<small>'+r[2]+'</small>'+(canAlloc?'<small>Next point: '+statGain(r[0])+'</small>':''),'sdesc',1)
      +(canAlloc?'<small class="gain">Next: '+gainG(r[0])+'</small>':'')+'</div><span class="val">'+st[r[0]]+(G(r[0])?'<small class="gb"> +'+G(r[0])+'</small>':'')+'</span>'
      +(canAlloc?'<button class="plus" data-a="alloc" data-k="'+r[0]+'" aria-label="Add a point to '+r[1]+'">+</button>':'<span class="plus-slot"></span>')+'</div>').join('')+'</div>'
   +'<div class="derived"><div>'+sgl('atk')+'<b>'+pAtk()+'</b></div><div>'+sgl('siph')+'<b>'+pSiph()+'</b></div><div>'+sgl('slot')+'<b>'+slots()+'</b></div></div>'
   +(cmdAtk()||cmdSiph()||cmdHp()?'<p class="cmd-line u-sub" title="Command: your hero draws on the power of your three strongest minions">Command: +'+cmdAtk()+' Strike, +'+cmdSiph()+' Siphon, +'+cmdHp()+' max HP</p>':'')
   +(A('constitution')>0?'<p class="u-sub" title="Endurance: Constitution in long fights (game-builds.js)">Endurance: +'+(Math.round(CON_ENDURE*A('constitution')/10*1000)/10)+'% damage a turn after turn '+ENDURE_FROM+', up to +'+Math.round(CON_ENDURE_CAP*100)+'%</p>':'')
   +buildLineHTML()
   +'</section>';
}
function questHTML(){
  if(ordersOn()) return ordersHTML();   /* daily orders (game-dread.js) */
  const q=S.quest, rows=[['Defeat foes',q.kills,QUEST.kills],['Clear rooms',q.rooms,QUEST.rooms],['Clear a dungeon',q.clears,QUEST.clears]];
  const done=questDone();
  return '<section class="win'+foldCls('quest')+'" aria-labelledby="h-quest"><h2 class="win-h" id="h-quest">Daily quest &middot; Day '+S.day+'<span class="fold-sum">'+(q.claimed?'claimed':done?'ready to claim':rows.filter(r=>r[1]>=r[2]).length+'/3')+'</span>'+foldBtn('quest')+'</h2>'
   +rows.map(r=>'<div class="q-row"><span class="box'+(r[1]>=r[2]?' on':'')+'"></span><span>'+r[0]+'</span><span class="num">'+Math.min(r[1],r[2])+'/'+r[2]+'</span></div>').join('')
   +(q.claimed?'<p class="q-note ok">Reward claimed for today.</p>':done?'<button class="btn primary" data-a="claim">Claim reward</button>':'<p class="q-note" title="Unfinished at dawn, it simply lapses.">Reward: +'+QUEST_PTS+' stat point'+(QUEST_PTS>1?'s':'')+' &middot; XP</p>')+'</section>';
}
function bountyHTML(){
  const list=bounties(), town=S.mode==='town';
  const rw=r=>[r.g?gold(r.g):'',r.salt?'Grave Salts':'',r.dust?dust(r.dust):'',r.gear?'a '+TIERS[SET_TIER[topGate()]]+' piece with bonus lines':''].filter(Boolean).join(' + ');
  return '<section class="win'+foldCls('bounty')+'" aria-labelledby="h-bty"><h2 class="win-h" id="h-bty">Bounty board<span class="fold-sum">'+list.filter(b=>bountyDone(b)&&!b.claimed).length+' ready</span>'+foldBtn('bounty')+'</h2>'
   +list.map((b,i)=>{ const got=Math.min(bountyGot(b),b.n), done=got>=b.n;
     return '<div class="b-row'+(b.claimed?' claimed':done?' done':'')+'"><span>'+BOUNTIES[b.id].t(b.n)+'</span><span class="num">'+got+'/'+b.n+'</span>'
      +'<span class="u-sub">'+(b.claimed?'Claimed.':'Pays '+rw(b.rw))+'</span>'
      +(done&&!b.claimed&&town?'<button class="btn small primary" data-a="claimb" data-k="'+i+'"'+(b.rw.gear&&S.inv.length>=bagMax()?' disabled title="Your bag is full"':'')+'>Claim</button>':'')+'</div>'; }).join('')
   +brief('bty','Up to '+BOUNTY_N+' contracts; a new one goes up each dawn while there is room. They never expire. Claim finished ones in town.','q-note')+commHTML()+'</section>';
}
const NOTE_N=2;
function notesHTML(){
  const tip=!!currentTip(); let ns=S.notices.filter(n=>!(tip&&n.c==='story'));   // a story note waits under a tip: one guidance box at a time
  const dl=S.mode==='town'&&dawnMode()!=='off'&&S.day>=DAWN_FROM?dawnList():[];   /* R32: a dawn's toasts fold into one line (game-board.js) */
  if(dl.length>1){ const ms=new Set(dl.map(x=>x.m)), n0=ns.length; ns=ns.filter(n=>!ms.has(n.m)); if(ns.length<n0&&!(dawnDue()||ui.dawn)) ns.unshift({m:'Day '+S.day+': '+dl.length+' reports. <button class="linkbtn" data-a="dawn">Open the dawn</button>',c:'info'}); }
  if(!ns.length) return '';
  const all=ui.notesAll||ns.length<=NOTE_N;   // newest first: the newest two, the rest one press away
  return '<div class="notes">'+(all?ns:ns.slice(0,NOTE_N)).map(n=>'<div class="note '+n.c+'"><span>'+n.m+'</span></div>').join('')
   +'<div class="note-acts">'+(ns.length>NOTE_N?'<button class="linkbtn" data-a="notesall" aria-expanded="'+all+'">'+(all?'Show fewer':'Show all ('+ns.length+')')+'</button>':'')+'<button class="linkbtn" data-a="dismiss">Dismiss</button></div></div>';
}
function armorTag(a){   // foe armor with its rule spelled out (pierceMul): hover text plus the same words for screen readers
  const p=Math.round(a*100), t='Foes shrug off '+p+'% of every hit you and your minions land. Piercing skills such as Bone Spear ignore part of it';
  return '<span class="armor-tag" title="'+t+'.">armor '+p+'%<span class="sr-only">. '+t+'.</span></span>';
}
function resTag(res,hits){   // where foes stand against your damage types (placeRes) and what their strikers hit with: chips with the rule in the hover
  res=res||{}; const nm=t=>'<b class="dt dt-'+t+'">'+dtGlyph(t)+DTYPE[t].name+'</b>', grp=(lab,l)=>l.length?'<span class="dt-g">'+lab+': '+l.map(nm).join(', ')+'</span>':'';
  const w=DT_IDS.filter(t=>res[t]<0), r=DT_IDS.filter(t=>res[t]>0&&res[t]<.5), rs=DT_IDS.filter(t=>res[t]>=.5);
  const parts=[grp('Weak',w),grp('Resists',r),grp('Resists strongly',rs),hits&&hits!=='phys'?grp('Strikers deal',[hits]):''].filter(Boolean); if(!parts.length) return '';
  return '<span class="dt-tag" title="Weak: takes 25% more damage of that type. Resists: takes 25% less. Resists strongly: takes 50% less. Strikers deal: the damage type of their hits; your resistance lines soften it.">'+parts.join(' &middot; ')+'</span>';
}
// A gate tile's painted marks: a hooded shape for a boss not yet met, chains and a padlock over a sealed gate, skulls for each difficulty (one on Normal, four on Nightmare).
const G_UNKNOWN='<svg viewBox="0 0 64 64"><path d="M32 7C21 7 15 16 15 27c0 7-3 11-7 15 5 3 7 9 7 18h34c0-9 2-15 7-18-4-4-7-8-7-15C49 16 43 7 32 7Z" fill="#050403"/><path d="M22 30c2-9 6-13 10-13s8 4 10 13c-3-2-6-3-10-3s-7 1-10 3Z" fill="#000"/></svg><b>?</b>';
const G_SEAL='<svg class="g-seal" viewBox="0 0 200 100" preserveAspectRatio="none"><path d="M-10 6L210 94M-10 94L210 6" stroke="#0a0806" stroke-width="9" stroke-dasharray="14 5"/><path d="M-10 6L210 94M-10 94L210 6" stroke="#6a5a44" stroke-opacity=".5" stroke-width="2" stroke-dasharray="14 5" stroke-dashoffset="7"/></svg><svg class="g-lock" viewBox="0 0 24 28"><path d="M6 13V9a6 6 0 0 1 12 0v4" stroke="#3a3128" stroke-width="3" fill="none"/><rect x="3" y="13" width="18" height="14" rx="2" fill="#1a1612" stroke="#5a4a38"/><path d="M12 18v4" stroke="#000" stroke-width="2.4"/></svg>';
const HEAT_SKULL='<svg viewBox="0 0 10 10"><path d="M5 .8C2.5.8 1 2.5 1 4.6c0 1.3.6 2.2 1.5 2.7V9.2h5V7.3C8.4 6.8 9 5.9 9 4.6 9 2.5 7.5.8 5 .8Z"/><circle cx="3.5" cy="4.9" r="1.1" fill="#0a0806"/><circle cx="6.5" cy="4.9" r="1.1" fill="#0a0806"/></svg>';
const heatMarks=lv=>'<i class="hm h'+lv+'" aria-hidden="true">'+HEAT_SKULL.repeat(lv+1)+'</i>';
const bossMet=i=>metName(DUNGEONS[i].boss[0])||!!(S.ti&&S.ti.clr&&S.ti.clr[i]);   // a gate's boss stays ??? on its card until you have met or beaten it
const gateStars=i=>HEAT.map((x,lv)=>lv?!!(S.heatMax&&S.heatMax[i]>=lv):!!(S.ti&&S.ti.clr&&S.ti.clr[i]));   // cleared on Normal, Hard, Brutal, Nightmare
function inscChips(){ const o=inscOffer(); return o.length?'<p class="group-h">Write one inscription &middot; it stays in the Ledger for every cycle to come</p><div class="insc-list">'+o.map(id=>{ const I=INSCRIPTIONS[id]; return '<button class="btn small" data-a="inscribe" data-k="'+id+'" title="Earned: '+I.need+'"><b>'+I.name+'</b> &middot; '+I.desc+'</button>'; }).join('')+'</div>':''; }
const epilogueArt=k=>VIEW.nobg?'':'<div class="epi-art" aria-hidden="true"><svg viewBox="0 0 1600 900" preserveAspectRatio="xMidYMid slice">'+scEpilogue(k)+'</svg></div>';   // R17: the ending painted (scenes.js)
function lastPageHTML(){   // the Hunger has fallen: the Ledger open at its last page (chooseEnding, inscribe in game-abbey.js)
  if(!S.ending) return '<section class="win last-page" aria-labelledby="h-lp"><h2 class="win-h" id="h-lp">The last page</h2><h3 class="win-title">The Ledger lies open, and the pen is in your hand</h3>'
    +'<p class="lede">The Hunger is gone. What is left is a blank page and a choice Oswin never made. Answer now, or leave it: the page waits, and the gates stay open.</p><div class="lp-choices">'
    +Object.entries(ENDINGS).map(([k,E])=>'<div class="lp-choice"><h4>'+E.name+'</h4><p class="lp-line">&ldquo;'+E.line+'&rdquo;</p><p class="dim">Title: '+E.title+'. New Game+ becomes '+E.cycle+': '+E.ngp+'</p><button class="btn '+(ui.confirm==='end:'+k?'warn':'primary')+'" data-a="ending" data-k="'+k+'">'+(ui.confirm==='end:'+k?'Press again: '+E.name.toLowerCase():E.name)+'</button></div>').join('')
    +'</div><div class="btns"><button class="btn small" data-a="lplater">Not yet</button></div></section>';
  const st=STORY_BY[S.ending.k==='closed'?'end_closed':'end_kept'];
  return '<section class="win last-page" aria-labelledby="h-lp"><h2 class="win-h" id="h-lp">'+ENDINGS[S.ending.k].name+'</h2>'+epilogueArt(S.ending.k)+'<h3 class="win-title">'+st.t+'</h3><p class="lp-text">'+st.m+'</p><p class="lp-text">'+S.ending.v+'</p>'
    +inscChips()+'<p class="q-note">You can keep playing this cycle. New Game+ (Ledger, Settings) now begins '+ENDINGS[S.ending.k].cycle+'.</p><div class="btns"><button class="btn primary" data-a="lpseen">Close the Ledger</button></div></section>';
}
function lastPageBanner(){
  if(!S.lastPage||S.mode!=='town') return '';
  if(!S.ending) return '<div class="note story lp-banner"><i>Ledger</i><span>The last page waits for your answer.</span><button class="btn small" data-a="lpopen">Open the Ledger</button></div>';
  return inscOffer().length?'<div class="note story lp-banner"><i>Ledger</i><span>An inscription waits to be written.</span><button class="btn small" data-a="lpopen">Open the Ledger</button></div>':'';
}
const COIN='<svg class="coin" viewBox="0 0 16 16" width="14" height="14" aria-hidden="true"><circle cx="8" cy="8" r="6.5" fill="currentColor"/><circle cx="8" cy="8" r="4.3" fill="none" stroke="#5a4420" stroke-width="1.1"/><path d="M8 5.2v5.6M6.4 6.6h3.2" stroke="#5a4420" stroke-width="1.1"/></svg>';
const gold=n=>'<span class="gold-n">'+COIN+n.toLocaleString()+'</span>';
const MK_SECS=[['buy','Buy'],['forge','Forge'],['altar','Altar and bag'],['spirits','Spirit Ledger'],['sell','Sell']];   /* R40: brewing and the Heartforge are the Hero's, the black market its own page */
function ascPickHTML(){   // the next level's rules (one; two in the Keeper's Cycle; none in the Quiet Valley), kept for every later cycle, and the carries (game-asc.js)
  const off=ascOffer(), N=ascPicks(), pk=ascPickList(), kept=ascRules();
  let h='<p class="q-note">'+(kept.length?'Rules the valley remembers: '+kept.map(k=>'<b title="'+ASC_RULES[k].desc+' '+ASC_RULES[k].rew+'">'+ASC_RULES[k].name+'</b>').join(', ')+'. ':'')
    +(!N?'The Quiet Valley draws no rule.':off.length?(N>1?'Pick up to two rules for ascension level ':'Pick a rule for ascension level ')+((S.ngp||0)+1)+' (optional): '+(N>1?'they stay':'it stays')+' for every later cycle.':'Every rule is already yours.')+'</p>';
  if(off.length) h+='<div class="items">'+off.map(k=>{ const R=ASC_RULES[k], on=pk.includes(k); return '<div class="item'+(on?' on':'')+'"><div class="i-body"><div class="i-top"><span class="i-name">'+R.name+'</span></div><div class="i-stats">'+R.desc+'</div><div class="i-hf">'+R.rew+'</div></div><div class="i-acts"><button class="btn small'+(on?' primary':'')+'" data-a="ascpick" data-k="'+k+'" aria-pressed="'+on+'">'+(on?'Chosen':'Choose')+'</button></div></div>'; }).join('')+'</div>';
  const C=carryOpts(), cn=carryN(), cp=carryPickList();
  h+='<p class="q-note">'+(C.length?'Carry '+(cn>1?'up to two more things':'one more thing')+' into the new cycle (optional):':'Nothing else to carry: a minion\'s trait, a building at level '+CARRY_BUILD+' or more, a Riftborn or heartforged piece could cross.')+'</p>';
  if(C.length) h+='<div class="chips">'+C.map(o=>{ const on=cp.includes(o.k); return '<button class="btn small'+(on?' primary':'')+'" data-a="carrypick" data-k="'+o.k+'" aria-pressed="'+on+'" title="'+o.desc+'">'+({trait:'Trait',build:'Building',rb:'Riftborn',hf:'Heartforged'}[o.kind])+': '+o.name+'</button>'; }).join('')+'</div>';
  return h;
}
const ascPickList=()=>(Array.isArray(ui.ascPick)?ui.ascPick:[]).filter(k=>ascOffer().includes(k)).slice(0,ascPicks());
const carryPickList=()=>(Array.isArray(ui.carry)?ui.carry:[]).filter(k=>carryOpts().some(o=>o.k===k)).slice(0,carryN());
function ngpHTML(){
  const n=(S.ngp||0)+1;
  let h='<p class="group-h">New Game+'+(S.ngp?' &middot; you are in New Game+ '+S.ngp:'')+'</p>';
  if(!canNGP()) return h+'<p class="q-note">Clear the Throne of Ash to unlock New Game+ '+n+'. You start again at level 1 with your titles, your bestiary and one unique, against foes with '+Math.round(NGP_FOE*n*100)+'% more HP and attack that pay '+Math.round(NGP_REWARD*n*100)+'% more XP and gold.</p>';
  const own=ownedUniques(), sel=own.includes(ui.ngpPick)?ui.ngpPick:null;
  h+='<div class="danger-zone"><p class="q-note" style="margin-top:0">Begin New Game+ '+n+': level 1, day 1, a fresh army, bag and gold. You keep your titles and bestiary, and one unique. Foes get '+Math.round(NGP_FOE*n*100)+'% more HP and attack and pay '+Math.round(NGP_REWARD*n*100)+'% more XP and gold, and you pick a rule for ascension level '+n+' and one more thing to carry.</p>';
  h+=own.length?'<p class="q-note">Choose the unique to carry:</p><div class="chips">'+own.map(id=>'<button class="btn small'+(sel===id?' primary':'')+'" data-a="ngppick" data-k="'+id+'" aria-pressed="'+(sel===id)+'">'+ITEM[id].name+'</button>').join('')+'</div>'
    :'<p class="q-note">You hold no unique to carry.</p>';
  if(S.ending) h+='<p class="q-note"><b>'+ENDINGS[S.ending.k].cycle+'.</b> '+ENDINGS[S.ending.k].ngp+'</p>';   /* the ending you chose (game-abbey.js) */
  if(heirOpen()) h+='<p class="q-note">Pass the Ledger to an ordained apprentice (optional): they become the hero of the new cycle, and you stay on as the Mentor.</p><div class="chips">'+apprHeirs().map(i=>{ const a=apprL()[i], on=S.heirPick===i; return '<button class="btn small'+(on?' primary':'')+'" data-a="apheir" data-k="'+i+'" aria-pressed="'+on+'" title="'+APPR_HEIR[a.t].d+'">'+a.n+' &middot; '+APPR_TEMPS[a.t].name+'</button>'; }).join('')+'</div>';   /* succession (game-appr.js) */
  if((S.inscriptions||[]).length) h+='<p class="q-note">Ledger inscriptions you carry: '+S.inscriptions.map(id=>INSCRIPTIONS[id].name).join(', ')+'.</p>';
  h+=ascPickHTML()+pactPickHTML();   // the ascension rule (game-asc.js), New Game+ pacts (src/ui-progression.js)
  return h+'<div class="btns"><button class="btn small warn" data-a="ngp">'+(ui.confirm==='ngp'?'Press again: this replaces your current game':'Begin New Game+ '+n+(sel?' with '+ITEM[sel].name:''))+'</button></div></div>';
}
// First steps: a short guide that ticks itself off as you play. Every rule and number lives in the Codex.
const FIRST_STEPS=[
  ['Spend your stat points',()=>S.player.pts===0||S.player.lvl>1,'Press + next to a stat. Constitution keeps you alive early; Will lets you raise more of the dead.'],
  ['Raise your first minion',()=>T_('raised')>0,'Win a room, then raise what fell. Raising costs mana; your first raise always answers, later ones can fail. Your army fights beside you and grows.'],
  ['Clear the Rat Warren',()=>!!(S.ti&&S.ti.clr&&S.ti.clr[0]),'Four rooms, the last holding the Rat King. Between rooms, pick a door: a fight, a stronger room with better loot, a rest or a vault.'],
  ['Learn a skill',()=>Object.keys(S.player.skills||{}).length>0,'You get a skill point each level. Bone Spear (Skills page) is a strong first pick; active skills sit on keys 4 and up in battle.'],
  ['Stock up at the Market',()=>(S.belt.hp+S.belt.mp)>0||T_('drank')>0,'Healing Draughts (Q) and Mana Tonics (W) save runs. Sell trophies and spare gear there to pay for them.'],
  ['Finish a daily quest',()=>T_('claims')>0,'Defeat foes, clear rooms and clear a dungeon in one day for a stat point and XP. An unfinished quest costs nothing.'],
  ['Open the town',()=>townOpen(),'Clear '+OPEN_AT.town+' gates and a Necropolis and a bounty board appear: buildings, fusion and contracts.'],
  ['Reach the Hell Tower',()=>towerOpen(),'Once '+OPEN_AT.tower+' gates are cleared, from level '+TW.unlock+', a separate climb opens: one fight per floor, a warden with a unique every tenth floor, checkpoints as you go.'],
  ['Break the Throne of Ash',()=>!!(S.ti&&S.ti.clr&&S.ti.clr[5]),'The last gate. Clearing it opens New Game+ in Settings and makes cursed gates rise to just below your level.']
];
// Later systems for the How to play page, read from the game's own unlock levels so the page cannot go stale.
const HELP_LATER=()=>[
  ['Town and bounties','Once '+OPEN_AT.town+' gates are cleared: buildings, the Flesh Pit, the Reserve (a row of '+RESERVE_BASE+' places for spare minions) and a board of up to three contracts.',townOpen()],
  ['Salvage and enchanting','At level 6 or once you have bone dust: break spare gear into dust and add bonus lines.',workOpen()],
  ['Faith','Once '+OPEN_AT.faith+' gates are cleared, from level '+FAITH_LV+', the Pantheon (the Necropolis) takes an oath to one of five Old Gods or to none: devotion grows with deeds, every rank gives a boon, and each god asks a vow.',faithOpen()],
  ['The Hell Tower','Once '+OPEN_AT.tower+' gates are cleared, from level '+TW.unlock+': one fight per floor and a unique on every tenth floor.',towerOpen()],
  ['Harder gates','A cleared gate offers Hard, then Brutal and Nightmare: stronger foes, bigger rewards.',DUNGEONS.some((D,i)=>heatMax(i)>0)],
  ['Cursed gates','Each day one cleared gate is cursed: harder, and pays more.',DUNGEONS.some((D,i)=>S.ti&&S.ti.clr&&S.ti.clr[i])],
  ['Sieges','Once your buildings have '+SIEGE_BUILT+' levels, the living march on the necropolis every '+SIEGE_GAP[0]+' to '+SIEGE_GAP[1]+' days, at the end of a day you are warned about.',siegeOpen()],
  ['Raids','A raised elite or boss may rise as a Commander. From the War table on the Gates page it leads a squad against a cleared gate for gold, gear and XP.',raidGates().length>0&&raidPool().some(isCommander)],
  ['The Rift','Once the Throne of Ash has fallen, from level '+RIFT_LV+': a dive through the dead of every gate, one depth deeper each time you clear your deepest.',riftOpen()],
  ['Ultimates','At level '+ULT_LV+' choose an ultimate on the Skills page. Gather '+SOUL_MAX+' Souls in a run and press R.',S.player.lvl>=ULT_LV],
  ['The Rival','After '+RIVAL_AT+' different gate clears a rival necromancer steals bodies now and then and, about every two weeks, waits in one of your cleared gates.',rivalOpen()&&!!(S.rival&&S.rival.met)],
  ['Trials','Once the Throne of Ash has fallen: one fixed four-room challenge each week, scored by turns, on the Gates page.',trialOpen()]
];
const stepsDone=()=>FIRST_STEPS.filter(x=>{ try{ return x[1](); }catch(e){ return false; } }).length;
function saveTabHTML(){
  const ok=storageOk(), when=t=>t?new Date(t).toLocaleString([], {month:'short',day:'numeric',hour:'2-digit',minute:'2-digit'}):'never';
  const tipsOff=!!(S.tips&&S.tips.off), seenTips=TIPS.filter(t=>S.tips&&S.tips[t.id]).length;
  let h='<section class="win" aria-labelledby="h-sv"><h2 class="win-h" id="h-sv">Settings</h2>'
   +'<p class="group-h">Help</p><div class="items"><div class="tt-row"><div><h4>How to play</h4><div class="u-sub">First steps, ticked off as you play.</div></div>'
   +'<button class="btn small primary" data-a="tab" data-k="help">Open</button></div>'
   +'<div class="tt-row'+(tipsOff?'':' on')+'"><div><h4>Tips</h4><div class="u-sub">'+(tipsOff?'Tips are hidden.':seenTips+' of '+TIPS.length+' seen.')+'</div></div>'
   +'<div class="btns" style="margin:0">'+(tipsOff?'<button class="btn small primary" data-a="tipson">Show tips</button>':'')+(seenTips?'<button class="btn small" data-a="tipsreset">Show all again</button>':tipsOff?'':'<button class="btn small" disabled>No tips seen yet</button>')+'</div></div></div>'
   +'<p class="group-h">Sound</p><div class="tt-row'+(SFX.on?' on':'')+'"><div><h4>Sound effects</h4><div class="u-sub">Remembered in this browser.</div></div>'
   +'<button class="btn small'+(SFX.on?'':' primary')+'" data-a="sound" aria-pressed="'+SFX.on+'">'+(SFX.on?'Turn off':'Turn on')+'</button></div>'
   +'<div class="tt-row'+(MUSIC.on?' on':'')+'"><div><h4>Music</h4><div class="u-sub">A theme for each gate, the Tower, the Rift, the town as its fear changes, and every boss. Its own volume; sound effects keep theirs.</div></div>'
   +'<div class="btns" style="margin:0"><button class="btn small" data-a="mvol" data-k="-1"'+(MUSIC.vol<=0?' disabled':'')+' aria-label="Music quieter">&minus;</button><span class="num mvol" aria-label="Music volume">'+Math.round(MUSIC.vol*100)+'%</span><button class="btn small" data-a="mvol" data-k="1"'+(MUSIC.vol>=1?' disabled':'')+' aria-label="Music louder">+</button>'
   +'<button class="btn small'+(MUSIC.on?'':' primary')+'" data-a="music" aria-pressed="'+MUSIC.on+'">'+(MUSIC.on?'Turn off':'Turn on')+'</button></div></div>'
   +'<p class="group-h">Language</p><div class="tt-row"><div><h4>Language</h4><div class="u-sub">Names of places, foes and items stay in English.</div></div><div class="btns" style="margin:0">'
     +Object.keys(LANGS).map(k=>'<button class="btn small'+(VIEW.lang===k?' primary':'')+'" data-a="view" data-k="lang|'+k+'" aria-pressed="'+(VIEW.lang===k)+'" lang="'+k+'">'+LANGS[k]+'</button>').join('')+'</div></div>'
   +'<p class="group-h">Display</p><div class="items"><div class="tt-row"><div><h4>Text size</h4><div class="u-sub">90% is the compact view: it fits more on a phone, with tighter spacing and tabs on one swipeable line'+(window.innerWidth<=540&&VIEW.size!==-1?' (recommended on this screen)':'')+'. 110% to 130% make the whole page bigger.</div></div><div class="btns" style="margin:0">'
   +[['90%',-1],['100%',0],['110%',1],['120%',2],['130%',3]].map(([t,i])=>'<button class="btn small'+(VIEW.size===i?' primary':'')+'" data-a="view" data-k="size|'+i+'" aria-pressed="'+(VIEW.size===i)+'">'+t+'</button>').join('')+'</div></div>'
   +'<div class="tt-row'+(VIEW.calm?' on':'')+'"><div><h4>Reduce motion</h4><div class="u-sub">Stops embers, flames, pulses and shake.</div></div><button class="btn small'+(VIEW.calm?'':' primary')+'" data-a="view" data-k="calm" aria-pressed="'+VIEW.calm+'">'+(VIEW.calm?'Turn off':'Turn on')+'</button></div>'
   +'<div class="tt-row'+(VIEW.notitle?'':' on')+'"><div><h4>Title screen</h4><div class="u-sub">The drowned chapel when the page opens.</div></div><button class="btn small'+(VIEW.notitle?' primary':'')+'" data-a="view" data-k="notitle" aria-pressed="'+!VIEW.notitle+'">'+(VIEW.notitle?'Turn on':'Turn off')+'</button></div>'
   +'<div class="tt-row"><div><h4>Dawn page</h4><div class="u-sub">Each dawn\'s reports on one page, from day '+DAWN_FROM+'. Button only keeps it a press away on the day bar; off shows the old notices.</div></div><div class="btns" style="margin:0">'+[['open','Open each dawn'],['btn','Button only'],['off','Off']].map(([k,t])=>'<button class="btn small'+(dawnMode()===k?' primary':'')+'" data-a="view" data-k="dawn|'+k+'" aria-pressed="'+(dawnMode()===k)+'">'+t+'</button>').join('')+'</div></div>'
   +'<div class="tt-row'+(VIEW.nobg?'':' on')+'"><div><h4>Backgrounds</h4><div class="u-sub">Painted scenes and boss arenas.</div></div><button class="btn small'+(VIEW.nobg?' primary':'')+'" data-a="view" data-k="nobg" aria-pressed="'+!VIEW.nobg+'">'+(VIEW.nobg?'Turn on':'Turn off')+'</button></div>'
   +'<div class="tt-row"><div><h4>Effects</h4><div class="u-sub">Light uses simpler icon shading and still backgrounds, for phones. Full also draws battle effects. Auto picks Light shading on small or slow devices and keeps battle effects unless the device is slow'+(VIEW.fx==='auto'?' (now: '+(fxLight()?'Light':'Full')+')':'')+'.</div></div><div class="btns" style="margin:0">'
     +Object.keys(FX_MODES).map(k=>'<button class="btn small'+(VIEW.fx===k?' primary':'')+'" data-a="view" data-k="fx|'+k+'" aria-pressed="'+(VIEW.fx===k)+'">'+FX_MODES[k]+'</button>').join('')+'</div></div>'
   +'<div class="tt-row'+(VIEW.hc?' on':'')+'"><div><h4>High contrast</h4><div class="u-sub">Brighter text and bolder bars.</div></div><button class="btn small'+(VIEW.hc?'':' primary')+'" data-a="view" data-k="hc" aria-pressed="'+VIEW.hc+'">'+(VIEW.hc?'Turn off':'Turn on')+'</button></div></div>'
   +'<p class="group-h">Save &amp; load</p><p class="lede">The game saves itself after every action (in a gate or the Tower, as if you had walked out). Slots are for keeping a safe copy before something risky, like a Tower warden. A save code lets you carry your progress to another browser or device.</p>';
  if(!ok) h+='<div class="note bad"><i>Storage</i><span>This browser is not letting the page store anything, so autosave and slots will not persist. Use a save code below to keep your progress.</span></div>';
  if(ui.msg) h+='<div class="note '+(ui.msg.c||'')+'"><i>Save</i><span>'+ui.msg.m+'</span></div>';
  h+='<div class="u-sub">Autosave: '+(ok?'on &middot; last saved '+when(S.savedAt):'off')+'</div>'+(modeLabel(S)?'<div class="u-sub mode-line">This game: '+modeLabel(S)+'</div>':'')+(ironOn()?'<p class="q-note bad">Ironman: this game cannot be saved to a slot.</p>':'')+'<p class="group-h">Slots</p><div class="items">';
  for(let i=1;i<=SLOTS_N;i++){
    const g=slotRead(i), d=g&&g.data;
    const info=d?'Level '+d.player.lvl+' &middot; Day '+d.day+' &middot; Tower '+((d.tower&&d.tower.best)||0)+'/100 &middot; '+Object.keys((d.ti&&d.ti.got)||{}).length+' titles'+(modeLabel(d)?' &middot; '+modeLabel(d):'')+' &middot; saved '+when(g.t):'Empty';
    h+='<div class="tt-row'+(d?' on':'')+'"><div><h4>Slot '+i+'</h4><div class="u-sub">'+info+'</div></div><div class="btns" style="margin:0">'
     +'<button class="btn small primary" data-a="slotsave" data-k="'+i+'"'+(ironOn()?' disabled title="Ironman games cannot be saved to a slot"':'')+'>'+(d?(ui.confirm==='ss'+i?'Confirm overwrite':'Save over'):'Save here')+'</button>'
     +(d?'<button class="btn small" data-a="slotload" data-k="'+i+'">'+(ui.confirm==='sl'+i?'Confirm load':'Load')+'</button><button class="btn small warn" data-a="slotdel" data-k="'+i+'">'+(ui.confirm==='sd'+i?'Confirm':'Delete')+'</button>':'')
     +'</div></div>';
  }
  h+='</div><p class="group-h">Earlier autosaves</p><p class="q-note">The game keeps your save from the start of each of the last '+BAK_N+' days. Restore one if something went wrong.</p><div class="items">';
  let anyBak=false;
  for(let i=1;i<=BAK_N;i++){ const g=bakRead(i), d=g&&g.data; if(!d) continue; anyBak=true;
    h+='<div class="tt-row"><div><h4>Start of day '+d.day+'</h4><div class="u-sub">Level '+d.player.lvl+' &middot; '+(d.gold||0).toLocaleString()+' gold &middot; '+(d.army||[]).length+' minions &middot; saved '+when(g.t)+'</div></div>'
     +'<button class="btn small" data-a="bakload" data-k="'+i+'">'+(ui.confirm==='bl'+i?'Confirm: replaces your current game':'Restore')+'</button></div>'; }
  if(!anyBak) h+='<p class="lede">None yet. One is kept at the start of every day.</p>';
  h+='</div><p class="group-h">Save file</p><p class="q-note">Download your game as a small file to keep as a backup or move to another browser, then load it back here.</p>'
   +'<div class="btns"><button class="btn small primary" data-a="dlsave">Download save file</button><label class="btn small filebtn">Load a save file<input type="file" id="loadfile" accept=".txt,.json,text/plain,application/json"></label></div>'
   +(ui.file?'<div class="btns"><button class="btn small warn" data-a="loadfile">'+(ui.confirm==='lf'?'Press again: '+ui.file.name+' replaces your current game':'Load '+ui.file.name)+'</button><button class="linkbtn" data-a="dropfile">Cancel</button></div>':'');
  h+='<p class="u-sub save-size">Save size: '+Math.max(1,Math.round((TAB.size||0)/1024)).toLocaleString()+' KB'+(TAB.size>SAVE_WARN?' &middot; <b class="bad">large: download a save file</b>':'')+'</p>';   /* R18 */
  h+='<p class="group-h">Save code</p><p class="q-note">Copy this text somewhere safe. Pasting it back restores this exact character.</p>'
   +(ui.exp?'<textarea id="exp" class="codebox" readonly rows="4">'+ui.exp+'</textarea><div class="btns"><button class="btn small primary" data-a="copycode">Copy code</button></div>'
     :'<div class="btns"><button class="btn small primary" data-a="mkcode">Create save code</button></div>')
   +'<p class="group-h">Restore from a code</p><textarea id="imp" class="codebox" rows="3" placeholder="Paste a save code here">'+(ui.imp||'')+'</textarea>'
   +'<div class="btns"><button class="btn small" data-a="loadcode">'+(ui.confirm==='lc'?'Confirm: replaces your current game':'Load code')+'</button></div>'
   +ngpHTML()
   +'<p class="group-h">New game</p><div class="danger-zone"><p class="q-note" style="margin-top:0">Erases this character, its army, gear, skills and titles, and starts again on day 1. Save slots are kept, so save to a slot first if you might want this character back.</p>'
   +(ui.confirm==='new'?ngModesHTML():'')+'<div class="btns"><button class="btn small warn" data-a="newgame">'+(ui.confirm==='new'?'Press again to erase everything and start: '+NG_MODES[ngPick().mode].name:'New game')+'</button></div></div></section>';
  return h;
}
const DOOR_NAMES={fight:'Fight',elite:'Bloodied arch (elite)',rest:'Rest',treasure:'Treasure',nem:'Sigil door (nemesis)',boss:'Boss',script:'Scriptorium',floor:'Tower floor'};
const PLOG_TAB_NAMES={gates:'Gates',tower:'Hell Tower',gear:'Gear',market:'Market',army:'Army',town:'Town',skills:'Skills',titles:'Titles',lore:'Lore',codex:'Codex',bes:'Bestiary',hist:'History',rec:'Records',mem:'Memorial',help:'How to play',play:'How I play',settings:'Settings'};
const MEM_SHOW=30;
// ----- R18: the lost room, turn by turn (game-lost.js): on the defeat screen and in the History
const escH=t=>String(t==null?'':t).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'})[c]);

// ----- brewing, run prep, commissions and the black market (game-brew.js)
const partsTxt=B=>B.hearts?B.hearts+' spare boss hearts':(P=>Object.keys(P).map(r=>P[r]+' '+r))(granary(B)).join(' + ')+' parts'+(B.g?' from a gate of rank '+RANKS[B.g]+' or deeper':'');

// ===== R15 PR A: the New game modes (game-modes.js) =====
const ngPick=()=>{ const n=ui.ng&&NG_MODES[ui.ng.mode]?ui.ng:{mode:'normal'}; return {mode:n.mode,c:custClamp(n.c||(CUSTOM_PRESETS[n.mode]||{}).c||{})}; };
function ngModesHTML(){   // the mode cards and, for Custom, the sliders as steps
  const n=ngPick();
  return '<p class="group-h">Mode</p><div class="chips ng-modes">'+Object.keys(NG_MODES).map(k=>'<button class="btn small'+(n.mode===k?' primary':'')+'" data-a="ngmode" data-k="'+k+'" aria-pressed="'+(n.mode===k)+'">'+NG_MODES[k].name+'</button>').join('')+'</div><p class="u-sub">'+NG_MODES[n.mode].desc+'</p>'
   +(n.mode==='custom'||CUSTOM_PRESETS[n.mode]?'<div class="items ng-custom">'+CUSTOM_IDS.map(k=>{ const K=CUSTOM_KEYS[k], v=n.c[k];
      return '<div class="tt-row"><div><h4>'+K[3]+'</h4><div class="u-sub num">'+(k==='siege'&&!v?'Off':v+'%')+'</div></div><div class="btns" style="margin:0"><button class="btn small" data-a="ngstep" data-k="'+k+'|-1"'+(v<=K[0]?' disabled':'')+' aria-label="Less">&minus;</button><button class="btn small" data-a="ngstep" data-k="'+k+'|1"'+(v>=K[1]?' disabled':'')+' aria-label="More">+</button></div></div>'; }).join('')+'</div>'
     +(custEasy(n.c)?'<p class="q-note bad">Custom: this game will earn no titles.</p>':''):'')
   +(n.mode==='code'?ngCodeHTML():'');
}
function ngCodeHTML(){   // a challenge code: typed, pasted or made at random (game-playlog.js)
  const d=chDecode(ui.ngcode);
  return '<div class="ng-code"><input id="ngcode" class="codebox" maxlength="20" autocomplete="off" spellcheck="false" placeholder="Type or paste a code, such as 1A2B3C-4D5E" aria-label="Challenge code" value="'+cleanText(ui.ngcode||'')+'">'
   +'<div class="btns"><button class="btn small" data-a="ngcode" data-k="normal">New random code</button><button class="btn small" data-a="ngcode" data-k="iron">New random Ironman code</button></div>'
   +(ui.ngcode?(d?'<p class="u-sub ok">Rules: '+chRulesText(d)+'.</p>':'<p class="u-sub bad">Not a valid code yet.</p>'):'')+'</div>';
}
const chRulesText=d=>{ const t=[d.iron?'Ironman':'Normal']; if(!custNorm(d.c)) t.push(CUSTOM_IDS.filter(k=>d.c[k]!==100).map(k=>CUSTOM_KEYS[k][3]+' '+(k==='siege'&&!d.c[k]?'off':d.c[k]+'%')).join(', ')+(custEasy(d.c)?' (Custom: no titles)':'')); return t.join(', '); };

// R16 PR B: family seals on the hero card, army banners, the wardrobe (game-collection.js)
const sealsHTML=()=>{ const F=FAM_IDS.filter(famDone); return F.length?'<div class="seals" title="Title families complete">'+F.map(f=>'<span class="seal fam-'+f+'" title="'+FAMS[f].name+' family complete">'+FAMS[f].name.charAt(0)+'</span>').join('')+'</div>':''; };
function bannerSVG(id,w){ const B=COS.banner[id]; if(!B) return ''; return '<svg class="bn-svg" viewBox="0 0 40 72" width="'+(w||28)+'" aria-hidden="true"><path d="M2 3H38" stroke="#2a221a" stroke-width="3"/><path d="M5 4H35V54L28 47L20 58L12 47L5 54Z" fill="'+B.c+'"/><path d="M5 4H35V54L28 47L20 58L12 47L5 54Z" fill="none" stroke="'+B.t+'" stroke-width="1.4" opacity=".8"/>'
  +'<circle cx="20" cy="22" r="7" fill="'+B.t+'" opacity=".85"/><path d="M16.5 21.5h2.5v2.5h-2.5zM21 21.5h2.5v2.5H21z" fill="'+B.c+'"/><path d="M17 29h6v4h-6z" fill="'+B.t+'" opacity=".85"/></svg>'; }
const armyBannerHTML=()=>{ const b=cosOf('banner'); return b?'<div class="army-bn" aria-hidden="true" title="'+COS.banner[b].name+' banner">'+bannerSVG(b)+'</div>':''; };

function cxPhylHTML(){
  const P=S.player;
  return cxP('Corruption runs from 0 to 100 and shows what the Ledger has made of you. It is on the Status panel as an ink stain that spreads. You stand at '+corrI()+' ('+corrBand().name+').')
   +'<p class="group-h">What raises it</p>'+cxList([cxRow('A boss raised','+'+CORR_BOSS),cxRow('Corpse Explosion, Reap, an Execute order (each, at most +'+CORR_DARK_DAY+' a day)','+'+CORR_DARK),cxRow('A defiled altar, a broken shrine','+'+CORR_ALTAR),cxRow('An Eternal in your army','+'+CORR_ETERNAL),cxRow('A village raided','+'+CORR_RAID),cxRow('A day at Terror','+'+CORR_TERROR)])
   +'<p class="group-h">What lowers it</p>'+cxList([cxRow('A day without raising','-'+CORR_CLEAN),cxRow('A battlefield buried (per body)','-'+CORR_BURY),cxRow('The Memorial honoured','-'+CORR_MEM),cxRow('Morrow or the Choir at rank '+DEV_RANKS+' (each day)','-'+CORR_GOD)])
   +'<p class="group-h">The phylactery</p>'+cxP('At level '+PHYL_LV+' and corruption '+PHYL_AT+' the Ledger offers to bind your soul into a vessel. Bound, Death\'s Door holds a killing blow at 1 HP once a day, and the vessel stays cracked until dawn. Corruption never falls under '+PHYL_FLOOR+' while you are bound. New Game+ keeps the soul bound. The Temple can shatter the vessel for '+PHYL_SHATTER+' gold, and corruption goes to 0.')+cxList(VESSEL_IDS.map(k=>cxRow(VESSELS[k].name,VESSELS[k].desc,phylOn()&&P.phyl.v===k?'Your soul':'')))
   +'<p class="group-h">Forms</p>'+cxP('Bound, at corruption '+FM_FORM_AT+', you may take one form for the cycle; only a shattering or New Game+ clears it. Each needs its build. Its second stage opens at corruption '+FM_FORM_S2+' and its apotheosis, a once-a-run power, at '+FM_FORM_S3+'. Both stay open once reached.')+cxList(FORM_IDS.map(k=>{ const F=FORMS[k]; return cxRow(F.name+(formIs(k)?' (yours)':''),F.gain+'. Cost: '+F.cost+'. Second stage, '+F.s2[0]+': '+F.s2[1]+'. Apotheosis, '+F.apo[0]+': '+F.apo[1]+'.',F.need); }))
   +'<p class="group-h">The other edge</p>'+cxList([cxRow('Marked','Sieges bring one more foe each wave; every village loses 1 standing a day.','Corruption '+CORR_SEEN),cxRow('Hungering','Some dawns the Ledger asks for a Reserve minion: +5% damage that day, or refuse and lose 5% max HP that day.','Corruption '+CORR_HUNGER),cxRow('Named','The Grand Inquisitor knows you: siege captains come 15% harder, and the Hunger reads your own echo from the book.','Corruption '+CORR_NAMED)]);
}
// ===== R32: the Board (one rail panel over five sources), the dawn page and the week strip (game-board.js)
const BD_F=[['all','All'],['today','Today'],['week','This week'],['open','Open']];
const bdDue=c=>c.due===Infinity?'no deadline':c.night?'tonight\'s siege':c.due<=S.day?'today':'by day '+c.due;
const WEEK_IC={siege:['&#9876;','Siege'],'siege~':['~','A siege, as you reckon it'],rival:['&#9760;','The rival\'s challenge'],bm:['&#9878;','Black market'],tour:['&#9819;','The Pit\'s tournament'],fest:['&#10047;','Festival'],trial:['&#8987;','New Trial week'],lapse:['&#10005;','Commissions and favors lapse'],crypt:['&#9751;','Crypt raid (the Bell Tower hears it)']};
function boardCxHTML(){
  return cxP('One Board in the side panel holds every contract. Each line names its source, what it asks, how far along it is, when it lapses and everything it pays. Contracts you can finish now sort first, with a gold edge.')
   +cxList([cxRow('The Ledger','Three orders at dawn (daily orders). Take one a day; they lapse at dawn. Only a Hunt pays a stat point. Plunder shows in red with the dread it costs.'),
     cxRow('The town','Bounties: up to '+BOUNTY_N+' banked, one new a dawn while there is room. They never expire.'),
     cxRow('The market','Three commissions a week, lapsing when the week ends. Each also calms the town (dread -'+DREAD_COMM+').'),
     cxRow('Each village','One favor a week per village, lapsing when the week ends. Pays standing and the village\'s thanks.'),
     cxRow('The Inquisition','At a siege warning: one contract for that night, two from tier 3. Met when the siege is won; a lost siege loses them. The Purge posts none.')])
   +'<p class="group-h">The Inquisition\'s contracts</p>'+cxList(Object.keys(INQ).map(k=>cxRow(INQ[k].name,INQ[k].t({b:'crypt'})+'. Pays '+INQ[k].pay()+'.',INQ[k].tier?'From tier '+INQ[k].tier:'')))
   +'<p class="group-h">Bonuses and links</p>'+cxP('Tribute and Old debt are no longer orders. On a day the Ledger would have drawn one, the first commission you fill (or the first bounty you claim) pays again: dread -'+DREAD_TITHE+', or half the bounty\'s gold. A link mark joins two contracts from different sources that one run in the same gate can serve.')
   +'<p class="group-h">Apprentices</p>'+cxP('An ordained apprentice can work an open bounty as their task: each dawn they fight in their best gate, and a win moves it a quarter of the way. A bounty they worked pays '+Math.round(APPR_BTY_PAY*100)+'%, and they gain '+APPR_BTY_LOY+' loyalty.');
}
function dawnCxHTML(){
  return cxP('From day '+DAWN_FROM+' every report a dawn brings is gathered on one page instead of a stack of notices: what happened (one line per system, with the rest one press away), what is due today, and three watches you can plan. A plan is only a reminder on the day bar. Settings can make the page a button or turn it off.')
   +'<p class="group-h">The week strip</p>'+cxP('Seven days ahead, each with its season and what the game already knows: a siege once warned (a ~ for one you reckon after your first), the rival\'s challenge once warned, the black market, the Pit\'s tournament (from its fourth step), festivals, a new Trial week, the day contracts lapse, and a crypt raid only when the Bell Tower stands at level 2. What is hidden stays hidden.')
   +cxList(Object.keys(WEEK_IC).map(k=>cxRow(WEEK_IC[k][0]+' '+WEEK_IC[k][1],'')));
}

// ===== R33: the purse (game-purse.js): alternative prices on the old buttons, and the Purse page =====
function psTemperBtns(it,i){ if(!PURSE_ON||S.mode!=='town'||temperTo(it,i)==null) return ''; let h='';
  if(psShards()>0){ const w=psTemperWhy(it,'s'); h+='<button class="btn small" data-a="temper" data-k="'+it.u+'|'+i+'|s"'+(w?' disabled title="'+w+'"':'')+'>Temper &middot; '+psShardTemper(it)+' Rift Shards</button>'; }
  if(MAP_ON&&psOre()>0){ const c=psOreGold(temperCost(it)); h+='<button class="btn small" data-a="temper" data-k="'+it.u+'|'+i+'|o"'+(S.gold<c?' disabled':'')+'>Temper &middot; '+gold(c)+' + '+psOreUse()+' ore</button>'; }
  return h; }
function psLensBtns(){ if(!PURSE_ON||psShards()<1) return ''; const n=Math.min(psShards(),psLensLeft()), w=psLensWhy(Math.max(1,n));
  return '<button class="btn small" data-a="pslens" data-k="'+n+'"'+(w?' disabled title="'+w+'"':'')+' title="'+PS_LENS_RP+' research points a shard, '+PS_LENS_WK+' shards a week">The lens: '+n+' Rift Shards &rarr; '+(n*PS_LENS_RP)+' points</button>'; }
function psTrapBtn(i,k){ if(!PURSE_ON||psTok()<1) return ''; const w=psTrapWhy(i,k); if(w==='off') return '';
  return '<button class="btn small" data-a="pstrap" data-k="'+i+':'+k+'"'+(w?' disabled title="'+w+'"':'')+'>'+CR_TRAP[k].name+' &middot; '+Math.floor(CR_TRAP[k].g/2)+' gold + '+psTrapTok(CR_TRAP[k])+' tokens</button>'; }
function psDoorBtn(){ const w=psDoorWhy(); if(w&&!/Essence|Souls|Once/.test(w)) return ''; if(w==='Once a run.') return '';
  return '<button class="btn small" data-a="psdoor"'+(w?' disabled title="'+w+'"':'')+' title="Once a run, at a gate\'s boss room">A Soul at the door &middot; '+PS_DOOR+' Soul Essence</button>'; }
function psRestHTML(){ if(!PURSE_ON||!SPIRIT_ON||!PHYL_ON||S.mode!=='town'||!psSpiritN()||!(corr()>0)) return ''; const ks=Object.keys(S.spirits||{}).filter(k=>S.spirits[k]>0).sort((a,b)=>S.spirits[b]-S.spirits[a]).slice(0,4);
  return '<p class="q-note">Lay a spirit to rest: corruption -1, '+PS_REST+' a day ('+psRestLeft()+' left today).</p><div class="btns">'+ks.map(k=>{ const w=psRestWhy(k); return '<button class="btn small" data-a="psrest" data-k="'+k+'"'+(w?' disabled title="'+w+'"':'')+'>'+spiritParse(k).n+' &middot; '+S.spirits[k]+'</button>'; }).join('')+'</div>'; }
function psRubBtn(e,i){ const k=psRubKey(e); if(!k||(e.hs|0)>=HEAD_TOP) return ''; const c=psRubCost(e);
  return '<button class="btn small" data-a="psrub" data-k="'+i+'"'+(S.gold<c?' disabled title="Not enough gold"':'')+' title="A spirit of its kind is spent">Rub it &middot; '+c+' gold + a spirit</button>'; }
function psCharmBtn(n){ const p=psCharmParts(n); if(!p) return ''; const w=craftWhy(n,true);
  return '<button class="btn small" data-a="craftc" data-k="'+n+'|p"'+(w?' disabled title="'+w+'"':'')+'>Make with '+p+' part'+(p>1?'s':'')+' &middot; '+psCharmTro(n)+' trophies</button>'; }
function psClothHTML(){ if(!PURSE_ON||!CONS_ON||psPartN()<1) return ''; const ids=Object.keys(BREWS).filter(id=>BREWS[id].kind==='banner');
  return '<div class="chips"><span class="u-sub">Banner cloth ('+PS_CLOTH+' parts):</span>'+ids.map(id=>{ const w=psClothWhy(id); return '<button class="btn small" data-a="pscloth" data-k="'+id+'"'+(w?' disabled title="'+w+'"':'')+'>'+BREWS[id].name+'</button>'; }).join('')+'</div>'; }
function psCvHTML(){ if(!PURSE_ON) return ''; const L=PS_CV_IDS.filter(k=>PURSE_CV[k].on()); if(!L.length) return '';
  return '<p class="group-h">The converter</p><div class="items">'+L.map(k=>{ const C=PURSE_CV[k], w=psCvWhy(k), used=psCvUsed(k);
    return '<div class="tt-row"><div><h4>'+C.name+'</h4><div class="u-sub">For '+C.tk+'.'+(used?' Traded this week.':'')+'</div></div><div class="btns" style="margin:0"><button class="btn small primary" data-a="pscv" data-k="'+k+'"'+(w?' disabled':'')+'>'+(used?'Traded':'Trade')+'</button></div></div>'; }).join('')+'</div>'; }
function psCutBtn(b){ if(!PURSE_ON||!CONS_ON) return ''; const w=psCutWhy(b); return '<button class="btn small" data-a="pscut" data-k="'+b+'"'+(w?' disabled title="'+w+'"':'')+'>Cut into '+PS_CUT+' parts &middot; '+PIT_BODY+' tokens</button>'; }
function psHfHTML(){ if(!PURSE_ON||!S.pit||!S.pit.hfl) return ''; const L=psHfPieces(), sel=L.find(it=>it.u===ui.hfSel);
  let h='<p class="group-h">The tournament\'s line</p><p class="u-sub">One bonus line of your choice, at '+Math.round(PS_HF_K*100)+'% of its best roll, on a piece with fewer than '+PS_HF_FREE+' lines. It waits until you choose.</p>';
  if(!L.length) return h+'<p class="q-note">No piece has room for another line.</p>';
  h+='<div class="chips">'+L.slice(0,12).map(it=>'<button class="btn small'+(sel===it?' primary':'')+'" data-a="pshfsel" data-k="'+it.u+'">'+ITEM[it.id].name+'</button>').join('')+'</div>';
  if(sel) h+='<div class="chips">'+psHfKeys(sel).map(k=>'<button class="btn small" data-a="pshf" data-k="'+sel.u+'|'+k+'">'+statTxt(k,Math.max(1,Math.round(rollMax(sel,k)*PS_HF_K)))+'</button>').join('')+'</div>';
  return h; }
const PS_CX_NAME={market:'The Market',board:'The Board',siege:'Sieges',town:'The town',forge:'The Forge',memorial:'The Memorial',garden:'The garden',purse:'The Purse',rift:'The Rift',crypt:'The crypt',nemesis:'Nemeses',research:'Research',pit:'The Bone Pit',spirits:'Spirits',workshop:'The Workshop',army:'Charms',map:'The valley',exp:'Expeditions',villages:'The villages',tower:'The Tower'};
function purseCxHTML(){
  return cxP('Eight currencies besides gold and bone dust: Rift Shards, Pit tokens, Soul Essence, spirits, research points, construct parts, ore and grain-salt. Each has sources and sinks outside its home system, and every sink is a second price on a button you already use. The Purse page in the Ledger lists them all.')
   +'<p class="group-h">Second prices</p>'+cxList([cxRow('Shard temper','One temper step for a Rift Shard per '+PS_SHARD_G+' gold of its price, once a day.'),cxRow('Ore temper','Each ore pays '+Math.round(PS_ORE_K*100)+'% of a temper step\'s gold, up to '+PS_ORE_MAX+' a step.'),cxRow('The Library\'s lens','A Rift Shard grinds into '+PS_LENS_RP+' research points, up to '+PS_LENS_WK+' shards a week.'),cxRow('Drill','The Charnel Yard trains a Reserve minion twice now, as at its top level, for '+PS_DRILL+' Pit tokens.'),cxRow('Trap tokens','A crypt trap for half its gold and a Pit token for every '+PS_TRAP_G+' gold of its price.'),cxRow('A Soul at the door','At a gate\'s boss room, '+PS_DOOR+' Soul Essence for a Soul, once a run.'),cxRow('Essence in the garden','A plot ripens a day sooner for '+PS_FERT+' Soul Essence, once a plot.'),cxRow('Grain-salt in the garden','A sack counts as a Grave Salt.'),cxRow('Lay to rest','At the Memorial a banked spirit lowers corruption by 1, up to '+PS_REST+' a day.'),cxRow('Headstone rubbing','A headstone costs '+Math.round(PS_RUB*100)+'% less with a spirit of the dead one\'s kind.'),cxRow('Charm stock','A construct part counts as '+PS_CHARM_K+' trophies of its kind toward a charm.'),cxRow('Banner cloth',PS_CLOTH+' construct parts make a banner for your stash.'),cxRow('Plates','A construct\'s repair takes '+PS_PLATE+' ore in place of its gold.')])
   +'<p class="group-h">New sources</p>'+cxList([cxRow('The crypt','A repelled raid pays Pit tokens (1 to 3 by the band). Delvers add 2 Rift Shards and 5 research points; a lockbreaker among the fallen leaves a lump of ore.'),cxRow('Nemeses','Every nemesis slain pays 3 research points; one of the Throne of Ash or deeper, 3 Rift Shards.'),cxRow('The Bone Pit','A village\'s champion beaten fairly sends 2 tokens; a tournament won pays 5 research points and a heartforged line; a champion\'s body can be cut into '+PS_CUT+' parts.'),cxRow('Expeditions','The Iron Orchard pays a lump of ore for each night held.'),cxRow('Spirits','A run in which you cast no spirit spell banks 1 Soul Essence for every '+PS_SPELL+' spells you carried. The Choir at rank 5 keeps half a fallen run\'s Souls.'),cxRow('The Embalmery','At level '+PS_SALT_LV+' it packs a sack of grain-salt from '+PS_SALT_DUST+' bone dust.')])
   +'<p class="group-h">The converter</p>'+cxP('The black market\'s converter trades one currency for another, each line once a week. Every line loses value, and no chain of trades comes back to where it started.')+cxList(PS_CV_IDS.map(k=>cxRow(PURSE_CV[k].name,'For '+PURSE_CV[k].tk+'.')))
   +'<p class="group-h">Loot that finishes</p>'+cxList([cxRow('Abyssal trophies','Every abyssal warden (floor 101 and up) leaves one. '+PS_AB_N+' forge a Throne of Ash piece with one abyssal line: '+Object.keys(ABYSS_LINE).map(l=>ABYSS_LINE[l].name+' ('+ABYSS_LINE[l].d.replace(/\.$/,'')+')').join(' or ')+'.'),cxRow('Delver pieces',PS_DV_N+' delver seals forge a piece of your best gate with the Delver mark. Two worn: +'+PS_DV_ROAD+'% damage on the roads and at map sites. Three: crypt traps fire again at half, and repelled delvers leave one more seal and '+PS_DV_RP+' more research points. With the crypt shut, the converter sells a seal a week.'),cxRow('The tournament\'s line','A tournament won adds a bonus line of your choice at '+Math.round(PS_HF_K*100)+'% of its best roll to a piece with room for it.')]); }
// R40: moved here from ui-codex.js (the rail and the battle)
function nextObjective(){   // after the Throne of Ash: its next difficulty, then the Rift, then the Tower
  if(!S||S.mode!=='town') return null;
  const P=S.player, clr=i=>!!(S.ti&&S.ti.clr&&S.ti.clr[i]), beat=i=>(S.heatMax&&S.heatMax[i])||0, o=(t,b,k)=>({t,b,k});
  const ng=DUNGEONS.findIndex((D,i)=>i<GATE_N&&!clr(i));
  if(ng>=0){ const D=DUNGEONS[ng], rec=Math.max(RK[ng].unlock,tierRec(ng,0));
    if(P.lvl>=rec) return o('Clear the '+D.name+' (recommended Lv '+rec+').','Gates','gates|open');
    const pre='Grow stronger for the '+D.name+' (recommended Lv '+rec+'): ', hg=DUNGEONS.map((x,i)=>i).reverse().find(i=>clr(i)&&heatMax(i)>beat(i)&&P.lvl>=tierRec(i,heatMax(i)));
    if(hg!=null) return o(pre+'take on the '+DUNGEONS[hg].name+' on '+HEAT[heatMax(hg)].name+'.','Gates','gates|open');
    if(towerOpen()) return o(pre+'climb the Hell Tower.','Hell Tower','tower');
    if(armyRoom()) return o(pre+'raise more of the dead.','Gates','gates|open');
    if(betterGear()) return o(pre+'wear the better gear in your bag.','Gear','gear');
    return o(pre+'clear the gates you know again.','Gates','gates|open');
  }
  if(abbeyOpen()&&!clr(ABBEY)) return o('Descend into Vane Abbey and face what waits under the book (recommended Lv '+tierRec(ABBEY,0)+').','Gates','gates|open');
  const top=GATE_N-1, h=heatMax(top), heat=o('Break the '+DUNGEONS[top].name+' on '+HEAT[h].name+' (recommended Lv '+tierRec(top,h)+').','Gates','gates|open');
  if(beat(top)<HEAT.length-1&&P.lvl>=tierRec(top,h)) return heat;
  if(riftOpen()) return o('Reach depth '+(riftBest()+1)+' of the Rift.','The Rift','gates|rift');
  if(towerOpen()) return o('Climb the Hell Tower: your best floor is '+S.tower.best+'.'+(P.lvl<RIFT_LV?' The Rift opens at level '+RIFT_LV+'.':''),'Hell Tower','tower');
  return beat(top)<HEAT.length-1?heat:null;
}
function goalsAll(){   // every goal that applies, in order; What next shows the first GOAL_N
  if(!S||S.mode!=='town') return [];
  const P=S.player, g=[], add=(t,b,k)=>g.push({t,b,k});
  if(townOpen()&&bounties().some(b=>bountyDone(b)&&!b.claimed)) add('A bounty is ready to claim.','Bounty board','||bounty');
  if(questDone()&&!S.quest.claimed) add('Today\'s quest is done: claim the reward.','Daily quest','||quest');
  if(P.pts>0) add(P.pts+' stat point'+(P.pts>1?'s':'')+' to spend.','Status','||status');
  if(typeof crTonight==='function'&&crTonight()) add('Tomb robbers come for your crypt tonight: check its posts and traps.','Army','army');   /* R29 */
  if(siegeWarned()) add('A siege comes when '+(S.day>=sg().next?'this':'tomorrow\'s')+' day ends: look to the walls.','Town','town');   /* R18: the systems added since What next was written */
  if(ordersOn()&&orders().pick<0) add('Today\'s orders are posted: take one.','Daily orders','||quest');
  if(P.sp>0) add(P.sp+' skill point'+(P.sp>1?'s':'')+' to spend.','Skills','skills');
  if(SKILLS.some(s=>SKILL_MODS[s.id]&&sk(s.id)>=SK_MAX&&!skMod(s.id))) add('A rank 3 skill upgrade is waiting for your choice.','Skills','skills');
  if(betterGear()) add('Your bag holds gear of a higher tier than you wear.','Gear','gear');
  if(townOpen()&&Object.keys(BUILD).some(k=>{ const c=buildCost(k); return c&&S.gold>=c[0]&&(S.dust||0)>=c[1]; })) add('You can afford a building.','Town','town');
  if(expOut().length) add(expOut().length===1?'A squad in the field waits for your word.':expOut().length+' squads in the field wait for your word.','War table','gates|war');
  if(raidGates().length&&raidPool().some(m=>isCommander(m)&&!inOrder(m))) add('A Commander is free to lead a raid tonight.','War table','gates|war');
  if(trialOpen()&&trialReady()&&!trialBestWeek()) add('This week\'s Trial is not done yet.','Trial','gates|trial');
  if(raidPool().some(m=>markPend(m))) add('A minion is ready to choose its mark.','Army','army');
  if((S.memorial||[]).some(canHonour)) add('You can honour a fallen minion in the Memorial.','Memorial','mem');
  if(GEAR_SLOTS.some(sl=>S.equip[sl]&&canAwaken(S.equip[sl]))) add('A unique you wear can be awakened.','Gear','gear');
  { const n=(S.nem||[])[0]; if(n&&DUNGEONS[n.g]) add(n.name+' waits for you in the '+DUNGEONS[n.g].name+'.','Gates','gates|open'); }
  if(inscSlots()>inscList().length) add('An inscription slot is free.','Collection','titles');
  if(workOpen()&&hfHearts().some(k=>!hfGuard(k.slice(2)))&&S.inv.length<bagMax()) add('A boss heart can be forged into gear.','Forge','market');
  if(titheReady()&&dreadOf()>=DREAD_BANDS[2].min) add('The living are afraid: a tithe would calm them.','Town','town');
  if(Object.keys(BREWS).some(brewCan)) add('You have the parts for a brew.','Market','market');
  if(bmOpen()) add('The black market is open today.','Market','market');
  return g;
}
function goalsHTML(){
  const g=goals(), n=nextObjective(); if(!g.length&&!n) return '';
  return '<section class="win goals'+foldCls('goal')+'" aria-labelledby="h-goal"><h2 class="win-h" id="h-goal">What next<span class="fold-sum">'+(g.length+(n?1:0))+'</span>'+foldBtn('goal')+'</h2>'
   +(n?'<button class="next-obj" data-a="goal" data-k="'+n.k+'"><b>Next objective</b><span>'+n.t+'</span><span class="next-go">'+n.b+'</span></button>':'')
   +'<ul class="goal-list">'+g.map(x=>'<li><span>'+x.t+'</span><button class="btn small" data-a="goal" data-k="'+x.k+'">'+x.b+'</button></li>').join('')+'</ul></section>';
}
function goGoal(k){   // "tab|gate sub-tab|side panel": open the tab, then scroll to the panel after the next render (unfolding it)
  const a=String(k||'').split('|');
  if(a[0]) ACTIONS.tab(a[0]); if(a[1]) ACTIONS.gsub(a[1]);
  const id={bounty:'h-bty',quest:'h-quest',status:'h-status'}[a[2]]; if(id){ ui.goto=id; if(VIEW.fold[a[2]]){ delete VIEW.fold[a[2]]; saveView(); } }
}
function wxChip(){   // the day bar: the season and today's weather (tomorrow's with the Bell Tower or a god)
  if(!WX_ON||!S) return ''; const s=seasonOf(S.day), w=wxNow(), t=wxSeen()?wxOf(S.day+1):null;
  return '<span class="wx-chip wx-'+w+'" title="'+s.name+': '+s.d+' '+WEATHER[w].name+': '+WEATHER[w].d+(t?' Tomorrow: '+WEATHER[t].name+'.':'')+'">'+s.name+' &middot; '+WEATHER[w].name+'</span>'+(seasonDay()===FEST_DAY?'<span class="wx-chip wx-fest" title="'+FESTS[s.id].d+'">'+FESTS[s.id].name+'</span>':'');
}
const betterGear=()=>GEAR_SLOTS.some(sl=>{ const cur=S.equip[sl]; return S.inv.some(it=>{ const d=ITEM[it.id]; return d.slot===sl&&(!cur||d.tier>ITEM[cur.id].tier); }); });
const GOAL_N=3;
const goals=()=>goalsAll().slice(0,GOAL_N);
