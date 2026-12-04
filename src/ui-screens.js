// R40: five homes. Each is a top tab (keys 1-5) with its own sub-tabs (Shift+1-9). A sub-tab is a ui.tab value, so every
// old link (data-a="tab" data-k="gear", "gsub" for the Valley's pages) still lands; HOME_PANEL draws each one.
const winP=(id,t,b)=>'<section class="win" aria-labelledby="h-'+id+'"><h2 class="win-h" id="h-'+id+'">'+t+'</h2>'+b+'</section>';
const warOpen=()=>raidPool().some(isCommander)||raidOrders().length>0||(S.raidLog||[]).length>0||expOut().length>0;
const HOMES=[
  {id:'h-valley',name:'The Valley',subs:[['gates','Gates'],['vmap','Map'],['tower','Tower',()=>towerOpen()],['rift',()=>'The Rift'+(riftOpen()?' &middot; next '+(riftBest()+1):' &middot; Lv '+RIFT_LV),()=>!!(S.ti&&S.ti.clr&&S.ti.clr[5])],['trial',()=>'Trials'+(tri().day===S.day?' &middot; tried today':''),()=>trialOpen()],['war',()=>'War table'+(raidOrders().length?' &middot; '+raidOrders().length+' tonight':''),warOpen]]},
  {id:'h-army',name:'The Army',n:()=>S.army.length,subs:[['army','Army'],['charms','Charms',()=>S.mode==='town'],['fuse','Flesh Pit'],['workshop','Workshop',()=>consOpen()],['garden','Garden',()=>gardenOpen()]]},
  {id:'h-necro',name:'The Necropolis',subs:[['town','Buildings',()=>townOpen()],['market','Market'],['bm','Black market',()=>S.day>=BM_DAY||bmOpen()],['pit','The Pit',()=>PIT_ON&&pitOpen()],['crypt','The crypt',()=>CRYPT_ON&&cryptOpen()],['library','Library',()=>(APPR_ON&&apprOpen())||(RESEARCH_ON&&!!(S.rp||S.research||bl('library')>=1))],['pantheon','Temple',()=>faithOpen()]]},
  {id:'h-hero',name:'The Hero',n:()=>S.player.sp,subs:[['skills','Skills'],['gear','Gear'],['hforge','Heartforge'],['brew','Brewing',()=>brewOpen()],['scars','Scars',()=>SCAR_ON&&(scarsL().length>0||!!S.player.scarP)],['purse','Purse']]},
  {id:'h-ledger',name:'The Ledger',def:'codex',subs:[['lore','Story'],['mem','Memorial'],['titles','Collection'],['rec','Records'],['hist','History'],['bes','Bestiary'],['codex','Codex'],['help','How to play']]}];
const LEDGER=HOMES[4].subs;   // the Ledger's pages (R40: a home of its own)
const TAB_ALIAS={play:'rec',ledger:'h-ledger'};   // How I play folds into Records
const subOpen=x=>{ try{ return !x[2]||!!x[2](); }catch(e){ return false; } };
const homeOf=k=>HOMES.find(H=>H.subs.some(x=>x[0]===k))||null;
const homeSubs=H=>H.subs.filter(subOpen);
function homeFirst(H){ const L=homeSubs(H), last=(ui.hsub||{})[H.id]; return L.some(x=>x[0]===last)?last:L.some(x=>x[0]===H.def)?H.def:L[0][0]; }
function tabGo(k){   // ACTIONS.tab: a home id opens its last page; a page id opens that page if it is open
  k=TAB_ALIAS[k]||k; const H=HOMES.find(x=>x.id===k); if(H) k=homeFirst(H);
  const h=homeOf(k); if(h){ const x=h.subs.find(y=>y[0]===k); if(!subOpen(x)) return false; ui.hsub=ui.hsub||{}; ui.hsub[h.id]=k; }
  ui.tab=k; const g={gates:'open',vmap:'valley',war:'war',rift:'rift',trial:'trial'}[k]; if(g) ui.gsub=g; return true;
}
const GSUB_TAB={open:'gates',valley:'vmap',war:'war',rift:'rift',trial:'trial'};
const HOME_PANEL={
  vmap:()=>valleyHTML(), tower:()=>towerHTML(), war:()=>(raidHTML()||winP('war','The War table','<p class="lede">No commander stands ready and nothing is in the field.</p>'))+armyBriefHTML(),
  rift:()=>riftHTML()+armyBriefHTML(), trial:()=>trialHTML()+armyBriefHTML(),
  army:()=>armyTabHTML(), charms:()=>charmsHTML(), fuse:()=>fleshPitHTML(), workshop:()=>winP('ws','The Bone Workshop',wsHTML()), garden:()=>winP('gd','The grave garden',(S.embalm||[]).map((x,i)=>'<div class="b-row"><span>'+x.c.name+' &middot; Lv '+x.c.lvl+'</span><span class="u-sub">kept at the Embalmery</span><button class="btn small" data-a="plant" data-k="'+i+'"'+(gardenL().length<gardenPlots()?'':' disabled title="Every plot is taken"')+'>Plant</button></div>').join('')+gardenHTML()),
  town:()=>buildHTML(), market:()=>marketHTML(), bm:()=>winP('bm','Black market',bmHTML(S.inv.length>=bagMax())), pit:()=>pitHTML(), crypt:()=>cryptHTML(),
  library:()=>winP('lib','The Library',apprHTML()||'<p class="lede">Apprentices come to the Library at level 2.</p>')+researchHTML(), pantheon:()=>winP('tpl','The Temple',faithHTML()),
  skills:()=>skillsHTML(), gear:()=>loadoutHTML()+bagHTML(), hforge:()=>winP('hf','The Heartforge',heartforgeHTML(S.inv.length>=bagMax())+psForgeHTML(S.inv.length>=bagMax())),
  brew:()=>winP('brew','Brewing',brewHTML()), scars:()=>scarsHTML()||winP('sc','Scars','<p class="lede">No scars.</p>'), purse:()=>purseHTML(),
  gates:()=>gatesPageHTML(), lore:()=>loreHTML(), mem:()=>memorialHTML(), titles:()=>titlesHTML(), rec:()=>recordsHTML()+deathLedgerHTML()+playHTML(), hist:()=>histHTML(), bes:()=>bestiaryHTML(), codex:()=>codexHTML(), help:()=>helpHTML(),
  settings:()=>saveTabHTML()};
function spendStrip(){   // on narrow screens the stats sit far below: offer the + buttons up here while points are waiting
  const P=S.player; if(P.pts<=0&&!(P.sp>0)) return '';
  return '<div class="spend-strip">'+(P.pts>0?'<span>'+P.pts+' point'+(P.pts>1?'s':'')+' to spend:</span>'+[['strength','Strength'],['constitution','Constitution'],['intelligence','Intelligence'],['will','Will']].map(([k,n])=>'<button class="btn small" data-a="alloc" data-k="'+k+'" aria-label="Add a point to '+n+'">+ '+n+'</button>').join(''):'')
   +(P.sp>0?'<button class="btn small primary" data-a="tab" data-k="skills">'+P.sp+' skill point'+(P.sp>1?'s':'')+': open Skills</button>':'')+'</div>';
}
function townHTML(){
  ui.tab=TAB_ALIAS[ui.tab]&&ui.tab!=='ledger'?TAB_ALIAS[ui.tab]:ui.tab;
  if(ui.tab==='gates'&&GSUB_TAB[ui.gsub]&&ui.gsub!=='open') ui.tab=GSUB_TAB[ui.gsub];   // an old "gsub" link
  { const H=homeOf(ui.tab); if((H&&!subOpen(H.subs.find(x=>x[0]===ui.tab)))||(!H&&!HOME_PANEL[ui.tab])) ui.tab='gates'; }   // closed pages are not shown at all
  const cur=homeOf(ui.tab);
  let h=notesHTML()+((dawnDue()||ui.dawn)&&S.mode==='town'?dawnHTML():'')+spendStrip();   /* R32: the dawn page (ui-panels.js) */
  h+='<div class="tabs" role="tablist">'
    +HOMES.map((H,i)=>{ const n=H.n?H.n():0; return '<button class="tab" role="tab" data-a="tab" data-k="'+H.id+'" aria-keyshortcuts="'+(i+1)+'" aria-selected="'+(cur===H)+'">'+H.name+(n?' &middot; '+n:'')+'<kbd aria-hidden="true">'+(i+1)+'</kbd></button>'; }).join('')
   +'<button class="tab keyhint" data-a="keys" aria-keyshortcuts="?" aria-label="Keyboard shortcuts" title="Keyboard shortcuts">?</button></div>';
  { const lg=cur===HOMES[4], cv=cosOf('cover'); for(const k of Object.keys(COS.cover)) document.body.classList.toggle('cv-'+k,lg&&cv===k); }   /* R16 PR B: the Ledger's cover (game-collection.js) */
  if(cur){ if(cur===HOMES[4]) ui.ledger=ui.tab; const L=homeSubs(cur);
    if(L.length>1) h+='<div class="chips sub-nav home-subs" role="tablist" aria-label="'+cur.name+'">'+L.map((x,i)=>'<button class="btn small'+(x[0]===ui.tab?' primary':'')+'" role="tab" data-a="tab" data-k="'+x[0]+'" aria-selected="'+(x[0]===ui.tab)+'"'+(i<9?' aria-keyshortcuts="Shift+'+(i+1)+'"':'')+'>'+(typeof x[1]==='function'?x[1]():x[1])+'</button>').join('')+'</div>'; }
  return h+HOME_PANEL[ui.tab]();
}
function nick(u){ return u.id==='p'?'You':u.nick||u.name; }
// A small glyph on each status pill, so they read without colour: drop, bubbles, flame, wilt, snowflake, frost waves, eye, crack, down arrow, chevrons, shield.
const ST_GLYPH=(G=>{ const o={}; for(const k in G) o[k]='<svg class="pg" viewBox="0 0 10 10" aria-hidden="true">'+G[k]+'</svg>'; return o; })({
  bleed:'<path d="M5 1C3 4 2 5.5 2 6.8A3 3 0 0 0 8 6.8C8 5.5 7 4 5 1Z"/>',
  poison:'<circle cx="3.2" cy="6.6" r="2.1"/><circle cx="6.9" cy="5.4" r="1.6"/><circle cx="5" cy="2.4" r="1.2"/>',
  burn:'<path d="M5 .8C6.6 3 8 4.3 8 6.4A3 3 0 0 1 2 6.4C2 5 2.8 4.2 3.4 3.6C3.6 4.7 4.1 5.2 4.6 5.3C4.4 3.7 4.5 2.3 5 .8Z"/>',
  blight:'<path class="pgs" d="M5 9V4.5M5 4.5C3.5 4.5 2 3.6 1.6 1.6M5 4.5C6.5 4.5 8 3.6 8.4 1.6M5 6.5L3 8M5 6.5L7 8"/>',
  frozen:'<path class="pgs" d="M5 .8V9.2M1.4 2.9L8.6 7.1M1.4 7.1L8.6 2.9M3.8 1.6L5 2.8L6.2 1.6M3.8 8.4L5 7.2L6.2 8.4"/>',
  chilled:'<path class="pgs" d="M1 3.2Q2.5 2 4 3.2T7 3.2T9.6 3.2M1 6.8Q2.5 5.6 4 6.8T7 6.8T9.6 6.8"/>',
  cursed:'<path class="pgs" d="M.8 5Q5 .6 9.2 5Q5 9.4 .8 5Z"/><circle cx="5" cy="5" r="1.6"/>',
  sundered:'<path class="pgs" d="M5 .8L8.6 2.2V5.2C8.6 7.2 7 8.6 5 9.3C3 8.6 1.4 7.2 1.4 5.2V2.2Z"/><path class="pgs" d="M5.4 1.4L4.2 4L6 5.2L4.6 8.6"/>',
  hexed:'<path d="M5 9.2L1.2 4.6H3.6V.8H6.4V4.6H8.8Z"/>',
  hasted:'<path class="pgs" d="M1.4 1.8L4.6 5L1.4 8.2M5.2 1.8L8.4 5L5.2 8.2"/>',
  shield:'<path d="M5 .8L8.6 2.2V5.2C8.6 7.2 7 8.6 5 9.3C3 8.6 1.4 7.2 1.4 5.2V2.2Z"/>'
});
// Status pills under a unit's name in battle: damage over time, conditions, Frozen, Cursed and a foe's shield. Small, wrapping, each with a tooltip.
function stPills(u){
  if(!u||u.hp<=0) return '';
  const p=[], tl=t=>t+' turn'+(t>1?'s':'')+' left.', add=(cls,lab,tip)=>p.push('<span class="pill '+cls+'" title="'+tip+'">'+(ST_GLYPH[cls.slice(2)]||'')+lab+'</span>');
  if(u.dots) for(const k of Object.keys(u.dots)){ const o=u.dots[k]; if(DOTS[k]) add('p-'+k,DOTS[k].name+' '+o.t,DOTS[k].tip+' '+o.d+' damage a turn. '+tl(o.t)); }
  if(hasTrait(u,'stitched')) add('p-shield','Stitched &middot; '+((u.sx||0)>=(hasTrait(u,'patchwork')?2:1)?'spent':'ready'),TRAITS.stitched.desc);   // its one rise this room
  if(u.stun>0) add('p-frozen','Frozen '+u.stun,'Frozen solid: skips its turn, and a charging move is lost. '+tl(u.stun));
  if(u.curse) add('p-cursed','Cursed '+u.curse.t,'Takes '+Math.round((u.curse.mul-1)*100)+'% more damage from every source. '+tl(u.curse.t));
  if(u.st) for(const k of Object.keys(CONDS)) if(u.st[k]>0) add('p-'+k,CONDS[k].name+' '+u.st[k],CONDS[k].desc+' '+tl(u.st[k]));
  if(u.id!=='p'&&u.shield>0) add('p-shield','Shield '+u.shield,'A bone shield soaks damage before HP.');
  if(u.id==='p'&&S.run){ const t=tetherFront(); if(t) add('p-shield','Tethered','Soul Tether: '+t.nick+' stands in front. '+TETHER_TXT); }
  return p.length?'<div class="pills">'+p.join('')+'</div>':'';
}
// A foe's next action under its name (intentInfo, game-gate-rules.js): a small glyph, a few words, the detail in the tooltip.
const INTENT_ICO={shield:'M6 1L10 2.6V6C10 8.4 8.2 10 6 10.8 3.8 10 2 8.4 2 6V2.6Z',atk:'M2 10L9 3M6.5 3H9V5.5M3 7l2 2',heal:'M6 2v8M2 6h8',abil:'M6 1l1.4 3.6L11 6 7.4 7.4 6 11 4.6 7.4 1 6l3.6-1.4z',frozen:'M6 1v10M1.7 3.5l8.6 5M1.7 8.5l8.6-5',fog:'M1 4h7M3 6h8M1 8h7'};
const KNOW_ANS={taunt:['Taunt','Taunt pulls this onto a vanguard.'],guard:['Guard','Guard has a front-row vanguard take it if it would kill you.'],ward:['Bone Ward','Bone Ward soaks it.'],chill:['Grave Chill','Grave Chill freezes it first.'],focus:['Focus','Focus breaks it.']};
const aboutN=n=>n<50?n:Math.round(n/(n<200?5:10))*(n<200?5:10);   // "about": the roll spreads a blow by 15% either way
const endDot=t=>/[.!?]$/.test(t)?t:t+'.';
function sigHTML(s){ return s?(s.you!=null?'<b class="kn">you '+s.you+'</b>':'')+(s.army?'<b class="kn">army '+s.army+'</b>':'')+(s.van!=null?'<b class="kn">vanguard '+aboutN(s.van)+'</b>':''):''; }
function ansHTML(c){ return c&&c.length?'<div class="kn-ans" title="'+c.map(k=>KNOW_ANS[k][1]).join(' ')+'">'+c.map(k=>'<span>'+KNOW_ANS[k][0]+'</span>').join(' &middot; ')+'</div>':''; }
const INT_SEEN=new WeakMap();   // view only: each foe's last intent and the turn it changed
function intentHTML(u){ const i=intentInfo(u); if(!i) return ''; const K=foeKnow(u);   // bestiary knowledge (foeKnow) adds figures by tier; the tooltip carries the detail
  const tip=[i.tip].concat(K.aff?K.aff.map(a=>endDot(AFFIX[a].name+': '+AFFIX[a].desc)):[],K.ans?K.ans.map(k=>KNOW_ANS[k][1]):[]).join(' ');
  const ik=i.k+'|'+i.txt, im=INT_SEEN.get(u)||{}, T=S.run?S.run.turn:0; if(im.k!==ik){ if(im.k!=null) im.t=T; im.k=ik; INT_SEEN.set(u,im); }   /* R17: an intent that changed this turn pulses once */
  return '<div class="intent i-'+i.k+(im.t===T?' i-chg':'')+'" title="'+tip+'"><svg viewBox="0 0 12 12" width="12" height="12" aria-hidden="true"><path d="'+INTENT_ICO[i.k]+'"/></svg><span>'+i.txt+'</span>'
   +(K.dmg!=null?'<b class="kn">about '+aboutN(K.dmg)+'</b>':'')+(K.crit?'<span class="kn-crit" title="A striker: its blow can crit for 80% more and open a wound.">can crit</span>':'')+sigHTML(K.sig)+'</div>'
   +(K.next?'<div class="intent-2"><span>then likely</span> <span>'+K.next.txt+'</span></div>':'')+ansHTML(K.ans);
}
const downTip=m=>{ const c=shatterOdds(m); return c?'Down: '+c+'% to shatter after the room':'Down: cannot shatter'; };   // a downed minion either shatters when the room ends or binds back at BIND_HP
function unitCard(u,side,mini){
  const r=S.run, isP=u.id==='p', max=isP?pMax():u.maxHp, f=r.fx[fxKey(u)]||{d:0,h:0}, dead=u.hp<=0;
  const sel=side==='foe'&&r.target===u.id&&!dead, ch=side==='foe'&&!isP?chargeInfo(u):null;
  const tag=isP?'Necromancer':ROLES[u.role].label+(isArmed(u.base||u.name)?' &middot; Armed':'')+(u.boss?' &middot; Boss':'')
    +(u.elite?' &middot; Elite':'')+(u.abil&&!isP&&!u.kit?' &middot; <span title="'+BOSS_ABIL[u.abil].desc+'">'+BOSS_ABIL[u.abil].name+'</span>':'')+(u.kit&&!isP?bossRotChip(u):'')
    +(u.phase2&&!isP?' &middot; <span class="phase-t">Second phase</span>':'')+(u.pgate&&!isP?' &middot; <span class="phase-t pg-lock" title="It will show its twist before it falls further.">&#128274; Held at the line</span>':'')
    +(u.aff&&!isP?u.aff.map(a=>' &middot; <span class="aff" title="'+AFFIX[a].desc+'">'+AFFIX[a].name+'</span>').join(''):'')+(side==='foe'&&!isP?kitChip(u):echoKits(u).length?echoKits(u).map(k=>' &middot; <span class="kit" title="'+echoTxt(k)+'">Echo: '+KITS[k].name+'</span>').join(''):'')
    +(u.scd&&CORPSE_CONDS[u.scd]?' &middot; <span class="stash-t" title="A body the rival stole. '+CORPSE_CONDS[u.scd].when+'">'+CORPSE_CONDS[u.scd].name+'</span>':'');
  const rk=isP?'':'<span class="rk r'+u.rankI+'">'+RANKS[u.rankI]+'</span>';
  const D=f.ty&&f.ty!=='phys'&&DT_FX[f.ty], th=!dead&&side!=='foe'?threatMap().get(String(fxKey(u))):null;   /* R17: the hit's type and a telegraph that names this unit (fx-cues.js) */
  const fx=(f.d?'<span class="fx neg'+(D?' dt-'+f.ty:'')+(f.w==='weak'?' wk':'')+'"'+(D?' style="color:'+D.c+'"':'')+'>'+(D?dtGlyph(f.ty):'')+'-'+f.d+'</span>':f.h?'<span class="fx pos">+'+f.h+'</span>':'')
    +(f.d&&f.w==='weak'?'<span class="fx wkt">Weak</span>':f.d&&f.w==='res'?'<span class="fx rst">Resisted</span>':'')+(f.c?'<span class="fx cmb">'+f.c+'</span>':'')   // c: a status combo fired on it
    +(th?'<span class="thr-t" title="Gathering against it: '+th.join(', ')+'">Threatened</span>':'');
  const dots=stPills(u)+(side==='foe'?intentHTML(u)+(!dead&&execMark(u)?'<div class="kn-exe" title="Below 40% HP: Execute doubles your reapers\' blows on it this turn.">Execute</div>':''):''), K=ch?foeKnow(u):null;
  const sub=side==='foe'?'Lv '+u.lvl+' &middot; ATK '+u.atk+(dead?'':masteryTag(u.base))
    :(isP?'Lv '+u.lvl+' &middot; ATK '+pAtk():mName(u)+' &middot; Lv '+u.lvl+' &middot; ATK '+u.atk);
  const inner=fx+(ch?'<div class="charge"><b>Charging: '+ch.name+'</b><span class="charge-h">'+ch.hint+'</span>'+sigHTML(K.sig)+ansHTML(K.ans)+(canCommand('striker')?'<span class="kn-ord">Focus breaks this</span>':'')+'</div>':'')+'<div class="u-head">'+(isP?ico('Necromancer',pRankI(),{}):ico(u.base||u.kind||u.name,u.rankI,u))+'<div class="u-id"><div class="u-top">'+rk+'<span class="u-tag">'+tag+'</span></div>'
   +'<div class="u-name'+(u.echo?' echo':'')+'">'+(side==='foe'?u.name:nick(u))+'</div><div class="u-sub num">'+sub+'</div>'+dots+'</div></div>'
   +'<div class="bar"><i class="fill hp" style="width:'+pct(u.hp,max)+'%"></i></div>'
   +'<div class="num u-hp">'+Math.max(0,u.hp)+'/'+max+(isP&&u.shield?' <span class="sh-t">+'+u.shield+' ward</span>':'')+'</div>'
   +(isP?'<div class="bar"><i class="fill mp" style="width:'+pct(u.mana,pMana())+'%"></i></div><div class="num u-hp">Mana '+u.mana+'/'+pMana()+'</div>':'');
  if(mini){   // a minion in battle: icon, name, level, attack, HP; the rest lives on the Army page
    const m='<div class="u-head">'+ico(u.base||u.kind||u.name,u.rankI,u)+'<div class="u-id"><div class="u-name">'+nick(u)+'</div><div class="u-sub num">'+(dead?'<span class="down-t">'+downTip(u)+'</span>':'Lv '+u.lvl+' &middot; ATK '+u.atk+(u.wall?' &middot; Wall':''))+'</div>'+dots+'</div></div>'
      +'<div class="bar"><i class="fill hp" style="width:'+pct(u.hp,max)+'%"></i></div><div class="num u-hp">'+Math.max(0,u.hp)+'/'+max+'</div>';
    return '<div class="unit ally mini'+(dead?' dead':'')+(u.elite?' elite':'')+(f.d?' hit':'')+(th?' threat':'')+'" data-u="'+fxKey(u)+'" title="'+mName(u)+', '+ROLES[u.role].label+(u.wall?', on the wall':'')+(echoKits(u).length?', Echo: '+echoKits(u).map(k=>KITS[k].name).join(', '):'')+'">'+fx+m+'</div>'; }
  const cls='unit '+side+(dead?' dead':'')+(sel?' sel':'')+(ch?' charging':'')+(u.elite?' elite':'')+(f.d?' hit':'')+(th?' threat':'')+(ch?' pose-'+cueOf(u.move||u.abil).pose:'');
  return side==='foe'&&!dead?'<button class="'+cls+'" data-a="target" data-k="'+u.id+'" data-u="'+u.id+'" aria-pressed="'+sel+'">'+inner+'</button>':'<div class="'+cls+'" data-u="'+fxKey(u)+'">'+inner+'</div>';
}
const ORDER_KEYS={z:'vanguard',x:'striker',c:'mender',v:'reaper'}, ORDER_KEY=Object.fromEntries(Object.entries(ORDER_KEYS).map(([k,r])=>[r,k.toUpperCase()]));
function sgnBtnHTML(){ const p=sgnPath(); if(!p||!S.run) return ''; return '<button class="btn sgn'+(canSgn()?' primary':'')+'" data-a="sgn" title="'+SGN[p].desc()+' It does not use your turn."'+(canSgn()?'':' disabled')+'>'+SGN[p].name+' '+manaCost(SGN_COST)+(S.run.sgnU?' &middot; used':'')+'<kbd>T</kbd></button>'; }   /* the signature (game-builds.js) */
function ultHTML(){   // Souls and the ultimate, from level 20
  const P=S.player; if(P.lvl<ULT_LV) return '';
  const n=S.run.souls||0, U=ULTS[P.ult]; let pips=''; for(let i=0;i<ultCost();i++) pips+='<i class="soul'+(i<n?' on':'')+'"></i>';
  return '<div class="btns ult-row"><span class="souls" aria-label="'+n+' of '+ultCost()+' Souls">Souls '+pips+'</span>'
   +(U?'<button class="btn ult'+(canUlt()?' primary':'')+'" data-a="act" data-k="ult" title="'+U.desc+'"'+(canUlt()?'':' disabled')+'>'+U.name+'<kbd>R</kbd></button>':'<span class="u-sub">Choose an ultimate on the Skills page.</span>')+sgnBtnHTML()+apoBtnHTML()+maBtnsHTML()+'</div>';
}
const ANS_M='<span class="ans-m" aria-hidden="true" title="Answers the charge"></span>', ANS_S='<span class="sr-only">, answers the charge</span>';
function chargeAns(){ const c=S.run&&S.mode==='battle'&&S.run.enemies.map(chargeInfo).find(Boolean); return c?c.ans:[]; }   // answer keys for the pending charge (none when nothing charges)
function cmdHTML(){
  const roles=Object.keys(CMDS).filter(k=>S.army.some(m=>m.role===k&&m.hp>0)); if(!roles.length) return ''; const ans=chargeAns(), oh=orderHints(), OH={vanguard:n=>'pulls '+n,mender:n=>'+'+n+' ward'};
  return '<div class="btns cmds"><span class="cmd-l" title="Free, once a room">Orders:</span>'+roles.map(k=>{ const used=S.run.cmd&&S.run.cmd[k];
    const an=!used&&ans.includes(k);
    return '<button class="btn small'+(an?' answer':'')+'" data-a="cmd" data-k="'+k+'" title="'+CMDS[k].desc+'"'+(used?' disabled':'')+'>'+(an?ANS_M:'')+CMDS[k].name+(used?' &middot; given':'')+(oh[k]!=null?'<span class="ord-h">'+OH[k](oh[k])+'</span>':'')+(an?ANS_S:'')+'<kbd>'+ORDER_KEY[k]+'</kbd></button>'+(k==='vanguard'?guardBtn():''); }).join('')+rallyHTML()+'</div>';
}
function guardBtn(){ const used=S.run.cmd&&S.run.cmd.guard;   // Guard: costs the turn, so it goes through act; disabled with no vanguard in the front row
  return '<button class="btn small" data-a="act" data-k="guard" title="'+GUARD.desc+'"'+(canGuard()?'':' disabled')+'>'+GUARD.name+(used?' &middot; given':'')+'<kbd>G</kbd></button>';
}
function srAnnounce(){   // read out the newest battle line once (the log itself is rebuilt on every render, so it cannot be the live region)
  const el=document.getElementById('sr-live'); if(!el) return; const L=S.run&&S.mode!=='town'&&S.run.log, last=L&&L.length?L[L.length-1].m:'';
  let say=last&&last!==TAB.sr?last.replace(/<[^>]+>/g,''):'';
  if(last) TAB.sr=last;
  const ch=S.run&&S.mode==='battle'?S.run.enemies.map(e=>[e,chargeInfo(e)]).find(x=>x[1]):null, ck=ch?ch[0].id+'|'+ch[1].mv:'';
  if(ck&&ck!==TAB.srCh){ TAB.srCh=ck; say=(say?say+' ':'')+ch[0].name+'. Charging: '+ch[1].name+'. '+ch[1].hint+'.'; }   /* once per charge, with what answers it */
  if(!ck) TAB.srCh='';
  if(say) el.textContent=VIEW.lang==='tr'?trText(say):say; }
// Front and Back rows in battle (rowOf, game-gate-rules.js): a small label over each row; an empty row is left out
function rowsHTML(list,cls,card){ return [['f','Front'],['b','Back']].map(([k,l])=>{ const L=list.filter(u=>rowOf(u)===k); return L.length?'<div class="brow"><span class="row-l">'+l+'</span><div class="'+cls+'">'+L.map(card).join('')+'</div></div>':''; }).join(''); }
const rowBtn=(m,cls,txt)=>{ const f=rowOf(m)==='f'; return S.mode==='battle'?'':'<button class="'+cls+'" data-a="mrow" data-k="'+m.uid+'" title="'+(f?'Move to back':'Move to front')+'">'+txt(f)+'</button>'; };   // rows change out of battle only
function logHTML(short){   // short (the battle stage is on): the newest three lines, and a toggle for the rest
  const L=S.run.log, cut=short&&L.length>3;
  return '<ol class="log'+(short?' short':'')+'">'+(cut&&!ui.logAll?L.slice(0,3):L).map(l=>'<li class="'+l.c+'">'+l.m+'</li>').join('')+'</ol>'
   +(cut?'<button class="linkbtn log-t" data-a="logall" aria-expanded="'+!!ui.logAll+'">'+(ui.logAll?'Show fewer lines':'Show the full log')+'</button>':''); }
// With the battle stage on (fx.js), each side is one strip of small chips: name, HP, the intent glyph and a charge's answer. The stage
// draws the rest; the card's full text (statuses, intent, bestiary figures) stays in each chip for screen readers.
function chipHTML(u,side){
  const r=S.run, isP=u.id==='p', max=isP?pMax():u.maxHp, dead=u.hp<=0, foe=side==='foe', ch=foe&&!dead?chargeInfo(u):null, i=foe&&!dead&&!ch?intentInfo(u):null, sel=foe&&!dead&&r.target===u.id;
  const inner='<b class="c-n">'+(foe?u.name:nick(u))+'</b><span class="num c-hp">'+Math.max(0,u.hp)+'/'+max+(isP&&u.shield?' +'+u.shield:'')+'</span>'
   +(isP?'<span class="num c-mp">Mana '+u.mana+'/'+pMana()+'</span>':'')
   +(i?'<svg class="c-i i-'+i.k+'" viewBox="0 0 12 12" width="12" height="12" aria-hidden="true"><path d="'+INTENT_ICO[i.k]+'"/></svg>':'')
   +(ch?'<span class="c-ch"><b>'+ch.name+'</b> <span>'+ch.hint+'</span></span>':'')
   +'<div class="sr-only">'+stPills(u)+(foe?intentHTML(u):'')+'</div>';
  const cls='unit chip '+(foe?'foe':'ally')+(dead?' dead':'')+(sel?' sel':'')+(ch?' charging':'');
  return foe&&!dead?'<button class="'+cls+'" data-a="target" data-k="'+u.id+'" data-u="'+u.id+'" aria-pressed="'+sel+'">'+inner+'</button>':'<div class="'+cls+'" data-u="'+fxKey(u)+'">'+inner+'</div>';
}
function stripHTML(lab,list,side){ const L=list.filter(u=>rowOf(u)==='f').concat(list.filter(u=>rowOf(u)!=='f'));   // front row first, as the stage reads from the middle out
  return '<div class="strip" role="group" aria-label="'+(side==='foe'?'Foes':'Your side')+'"><span class="strip-l">'+lab+'</span>'+L.map(u=>chipHTML(u,side)).join('')+'</div>'; }
const grpHTML=(t,h)=>h?'<div class="cgrp"><p class="rub">'+t+'</p>'+h+'</div>':'';   // a rubric over a group of battle commands (shown in the wide command panel)
function stageTap(k){   // a foe clicked on the battle stage (fx.js): the same action as its card's button
  if(S.mode!=='battle'||!S.run||!S.run.enemies.some(e=>e.id===k&&e.hp>0)) return false;
  if(ui.confirm!==null) ui.confirm=null; ACTIONS.target(k); settled(); return true; }
function stageRaise(k){   // a body clicked on the raise stage (fx.js): the same action as its card's first button (into the Reserve when the army is full)
  const c=S.mode==='raise'&&S.run&&S.run.corpses.find(x=>x.id===k); if(!c||c.tried) return false;
  if(ui.confirm!==null) ui.confirm=null; (armyUsed()>=slots()&&reserveRoom()?ACTIONS.raiseres:ACTIONS.raise)(k); settled(); return true; }
function battleHTML(){
  currentTarget();
  const r=S.run, D=DUNGEONS[r.di], P=S.player, boss=roomBoss(r,r.room), ans=chargeAns(), st=stageOn();   /* st: the battle stage (fx.js) shows the fight; the cards fold into a strip */
  const foeH='Foes'+(foeArmor()?' &middot; '+armorTag(foeArmor()):'')+(t=>t?' &middot; '+t:'')(resTag(placeRes(),r.siege?SIEGE_HITS:r.tw?TOWER_HITS:GATE_HITS[r.di]))+fgRankTag(r), sideH='Your side'+(r.frenzy>0?' &middot; <span class="ok">Frenzy '+r.frenzy+'</span>':'')+(r.silence>0?' &middot; <span class="bad">Silenced '+r.silence+'</span>':'')+(r.taunt>0?' &middot; <span class="ok">Taunting '+r.taunt+'</span>':'');
  const mini='<div class="mini-hp" aria-hidden="true"><div><span>HP '+Math.max(0,P.hp)+'/'+pMax()+(P.shield?' +'+P.shield:'')+'</span><div class="bar"><i class="fill hp" style="width:'+pct(P.hp,pMax())+'%"></i></div></div><div><span>Mana '+P.mana+'/'+pMana()+'</span><div class="bar"><i class="fill mp" style="width:'+pct(P.mana,pMana())+'%"></i></div></div></div>';
  return '<section class="win'+(st?' staged':'')+'" aria-labelledby="h-battle">'+mini+'<h2 class="win-h" id="h-battle">'+(r.tw?'Hell Tower &middot; Floor '+r.tw+(r.tw%10===0?' &middot; Warden':'')+' &middot; Turn '+r.turn:(r.siege?'Siege &middot; Wave '+(r.room+1)+'/'+r.rooms+' &middot; Turn '+r.turn:r.trial?'Trial &middot; Room '+(r.room+1)+'/'+r.rooms+' &middot; Turn '+((r.tt||0)+1):r.wk?'Weekly dive &middot; Depth '+r.rift+(boss?' &middot; Guardian':'')+' &middot; '+D.name+' &middot; Turn '+r.turn:(r.rift?'The Rift &middot; Depth '+r.rift+' &middot; ':'')+D.name+' &middot; Room '+(r.room+1)+'/'+r.rooms+(boss?' &middot; Boss':'')+' &middot; Turn '+r.turn))+'</h2>'
   +((r.mod||r.mod2||r.heat||r.bless)?'<div class="facts run-mods">'+[r.mod,r.mod2].filter(m=>m&&MODS[m]).map(m=>'<span class="bad" title="Cursed: '+MODS[m].name+'. '+MODS[m].desc+'"><i aria-hidden="true">&#9760;</i> '+MODS[m].name+'</span>').join('')
     +(r.heat?'<span class="bad" title="Difficulty: '+HEAT[r.heat].name+(r.mod?', and the curse feeds on it':'')+'.">'+HEAT[r.heat].name+'</span>':'')
     +(r.bless?'<span class="ok" title="Blood-blessed: you and your army hit 15% harder in this gate.">Blood-blessed +15%</span>':'')+'</div>':'')
   +'<div class="bat"><div class="bat-main">'
   +(st?'<div class="stage'+cutWxCls()+'" aria-hidden="true" style="height:'+(FXS.h||300)+'px"></div>':'')
   +(st?stripHTML(foeH,r.enemies,'foe'):'<p class="group-h">'+foeH+'</p>'+rowsHTML(r.enemies,'row',e=>unitCard(e,'foe')))
   +armyBannerHTML()+(st?stripHTML(sideH,[S.player].concat(S.army),'ally'):'<p class="group-h">'+sideH+'</p>'+rowsHTML([S.player].concat(S.army),'row minis side',u=>u.id==='p'?unitCard(u,'ally'):unitCard(u,'ally',true)))
   +'</div><div class="bat-cmd">'
   +'<div class="actbar">'+partyStrip()+'<div class="cgrp"><p class="rub">Actions</p><div class="btns acts-main"><button class="btn primary" data-a="act" data-k="strike">Strike +3 mana<kbd>1</kbd></button>'
   +'<button class="btn" data-a="act" data-k="siphon"'+(P.mana<siphonCost()?' disabled':'')+'>Soul Siphon '+manaCost(siphonCost())+'<kbd>2</kbd></button>'
   +'<button class="btn'+(ans.includes('ward')&&P.mana>=6?' answer':'')+'" data-a="act" data-k="ward"'+(P.mana<6?' disabled':'')+'>'+(ans.includes('ward')&&P.mana>=6?ANS_M:'')+'Bone Ward '+manaCost(6)+(ans.includes('ward')&&P.mana>=6?ANS_S:'')+'<kbd>3</kbd></button>'
   +'<button class="btn warn" data-a="flee"'+(r.siege?' title="Fleeing a siege counts as a defeat"':'')+'>'+(r.siege?'Abandon the walls':'Flee')+'</button></div>'
   +ultHTML()+lanternHTML()+'</div>'
   +grpHTML('Skills',(activeSkills().length?'<div class="btns">'+activeSkills().map((s,i)=>{ const cd=skCd(s.id), why=r.silence>0?'Silenced by the Hymn':cd>0?'Ready in '+cd+' turn'+(cd>1?'s':''):s.id==='blast'&&!freeCorpse()?'Needs a body that fell this room':s.id==='mend'&&!S.army.some(m=>m.hp>0&&m.hp<m.maxHp)?'No wounded minions':P.mana<s.cost?'Not enough mana':s.desc(sk(s.id));
      const an=ans.includes(s.id)&&canUse(s.id);
      return '<button class="btn'+(an?' answer':'')+'" data-a="act" data-k="sk:'+s.id+'" title="'+why+'"'+(canUse(s.id)?'':' disabled')+'>'+(an?ANS_M:'')+s.name+' '+manaCost(skCost(s))+(cd>0?' &middot; '+cd+'t':'')+(an?ANS_S:'')+(i<6?'<kbd>'+(i+4)+'</kbd>':'')+'</button>'; }).join('')+'</div>':'')
   )
   +grpHTML('Orders',cmdHTML())
   +grpHTML('Potions',(DRINK_IDS.some(k=>S.belt[k])?'<div class="btns">'+DRINK_IDS.filter(k=>S.belt[k]&&(!pactOn('dry')||DRAUGHTS[k])).map(k=>{ const p=drinkDef(k), full=k==='hp'?P.hp>=pMax()&&!P.dots:k==='mp'?P.mana>=pMana():k==='blood'?allies().filter(u=>u.hp>0).every(u=>u.hp>=(u.id==='p'?pMax():u.maxHp)):false;
      return '<button class="btn potion" data-a="act" data-k="pot:'+k+'"'+(full?' disabled title="Already full"':' title="'+p.desc+'"')+'>'+p.name+' &times;'+S.belt[k]+'<kbd>'+p.key+'</kbd></button>'; }).join('')+'</div>':'')
   )
   +'</div>'+logHTML(st||phoneW())+'</div></div></section>';   /* R18: a phone shows the newest three lines too */
}
function slotsHTML(){ const n=slots(), u=armyUsed(); let s='<span class="slots" aria-label="'+u+' of '+n+' slots used">'; for(let i=0;i<n;i++) s+='<i class="slot'+(i<u?' on':'')+'"></i>'; return s+'</span>'; }
function minionDetail(m){   // everything about one minion, readable without hovering
  const stage=m.stage||0, next=evoNext(m), g=gearBonus(m), base=minionBase(m);
  const rows=[['Kind',(m.tw?'Hell Tower ':'')+mName(m)+(m.boss?', a raised boss':m.elite?', a raised elite':'')],['Role',ROLES[m.role].label+': '+ROLES[m.role].text],
    ['Evolution',stage===STAGE_MAX?'Eternal, the last form':(STAGES[stage].trim()||'Base form')+(next!=null?'; next at Lv '+next+' ('+STAGES[stage+1].trim()+': '+fxText(STAGE_FX[stage+1])+')':'')],
    ['Base stats','HP '+base.hp+', ATK '+base.atk+' at Lv '+m.lvl],
    ...(stage?[['Evolution buffs',STAGES.slice(1,stage+1).map((n,i)=>n.trim()+' '+fxText(STAGE_FX[i+1])).join('; ')]]:[]),['Raised at','Lv '+m.lvl0],
    ['Fusions',(m.fused||0)+' of '+FUSE_MAX],['Power','ATK '+m.atk+', HP '+m.maxHp+(m.armed&&(g.atk||g.hp)?' (gear +'+g.atk+' ATK, +'+g.hp+' HP)':'')]];
  return '<div class="m-det">'+rows.map(r=>'<div><b>'+r[0]+'</b><span>'+r[1]+'</span></div>').join('')
    +(m.traits||[]).map(t=>'<div><b>'+TRAITS[t].name+'</b><span>'+traitTip(m,t)+'</span></div>').join('')+'</div>';
}
// The Reserve's controls on a minion: To reserve on an army minion, To army and Swap on one in the Reserve (town only; a move loses nothing, so one press).
function moveActs(m,where,row){
  if(S.mode!=='town'||!reserveOpen()) return '';
  const b=(a,k,t,lab,dis,why)=>'<button class="btn small" data-a="'+a+'" data-k="'+k+'" aria-label="'+lab+': '+m.nick+'"'+(dis?' disabled title="'+why+'"':' title="'+lab+'"')+'>'+t+'</button>';
  if(where==='res') return b('toarmy',m.uid,row?'Army':'To army','To army',!armyRoom(),'Your army is full')
    +b('swapo',m.uid,row?'Swap':'Swap&hellip;','Swap with an army minion',!S.army.length,'Your army is empty');
  return b('tores',m.uid,row?'Reserve':'To reserve','To reserve',!reserveRoom(),'The Reserve is full');
}
function swapPick(m){   // a benched minion's Swap: one press on an army minion trades their places
  return '<div class="swap-pick"><span class="u-tag">Swap '+m.nick+' with</span><div class="chips">'+S.army.map(a=>'<button class="btn small" data-a="swap" data-k="'+a.uid+'|'+m.uid+'" aria-label="Swap '+m.nick+' with '+a.nick+'">'+a.nick+' &middot; Lv '+a.lvl+'</button>').join('')
    +'<button class="btn small" data-a="swapo" data-k="'+m.uid+'">Cancel</button></div></div>';
}
function minionCard(m,canRelease,where){
  const nx=mneed(m.lvl), capped=m.lvl>=S.player.lvl+2;
  const conf=ui.confirm===m.uid;
  return '<div class="minion"><div><div class="u-head">'+ico(m.kind||m.name,m.rankI,m)+'<div class="u-id"><div class="u-top"><span class="rk r'+m.rankI+'">'+RANKS[m.rankI]+'</span><span class="u-tag">'+ROLES[m.role].label+(m.armed?' &middot; Armed':'')+(m.boss?' &middot; Boss':'')+(m.elite?' &middot; Elite':'')+' &middot; '+(rowOf(m)==='f'?'Front row':'Back row')+(m.wall?' &middot; On the wall':'')+'</span></div>'
   +(ui.rename===m.uid&&canRelease?'<div class="rn-row"><input id="rn" class="rn-in" maxlength="'+NICK_MAX+'" value="'+cleanNick(ui.rn==null?m.nick:ui.rn)+'" aria-label="New name for '+m.nick+'"><button class="btn small primary" data-a="rename" data-k="'+m.uid+'">Save</button><button class="btn small" data-a="renamex">Cancel</button></div>'
     :'<div class="u-name" style="'+(m.elite?'color:var(--gold)':'')+'">'+m.nick+' <span class="dim" style="font-size:15px">'+theName(mName(m))+'</span></div>')
   +traitChips(m)+armyLineHTML(m,canRelease)   /* charm, kills, gear-bearer powers (game-army.js) */
   +'<div class="m-links"><button class="linkbtn" data-a="mdet" data-k="'+m.uid+'" aria-expanded="'+(ui.mdet===m.uid)+'">'+(ui.mdet===m.uid?'Hide details':'Details')+'</button>'+(ui.mdet===m.uid?['story','shape'].map(t=>'<button class="linkbtn" data-a="mtab" data-k="'+t+'" aria-pressed="'+(ui.mtab===t)+'">'+(t==='story'?'Story':'Shaping')+'</button>').join(''):'')+rowBtn(m,'linkbtn',f=>f?'Move to back':'Move to front')+(canRelease&&S.mode!=='battle'&&ui.rename!==m.uid?'<button class="linkbtn" data-a="renameo" data-k="'+m.uid+'">Rename</button>':'')+'</div>'
   +(ui.mdet===m.uid?(ui.mtab==='story'?stStoryHTML(m):ui.mtab==='shape'?stShapeHTML(m):minionDetail(m)):'')+'</div></div>'   /* the Story and Shaping views (game-story.js) */
   +'<div class="bars"><div class="meter"><div class="m-top"><span>'+sgl('hp','HP')+'</span><span class="num">'+m.hp+'/'+m.maxHp+'</span></div><div class="bar"><i class="fill hp" style="width:'+pct(m.hp,m.maxHp)+'%"></i></div></div>'
   +'<div class="meter"><div class="m-top"><span>Lv '+m.lvl+' &middot; '+sgl('atk','ATK')+m.atk+'</span><span class="num">'+(capped?'cap':m.xp+'/'+nx)+'</span></div><div class="bar"><i class="fill xp" style="width:'+(capped?100:pct(m.xp,nx))+'%"></i></div></div></div></div>'
   +(canRelease?'<div class="m-acts">'+moveActs(m,where)+'<button class="btn small warn" data-a="release" data-k="'+m.uid+'">'+(conf?'Confirm release':'Release')+'</button></div>':'<span></span>')
   +(where==='res'&&ui.swap===m.uid&&S.mode==='town'?swapPick(m):'')
   +(m.armed?gearRowHTML(m,canRelease):'')+'</div>';
}
function partyStrip(){   // phones: the pinned action bar hides your side, so one thin HP tick per minion sits above the buttons (CSS shows it only at phone width)
  if(!S.army.length) return '';
  return '<div class="pstrip" role="group" aria-label="Army health">'+S.army.map(m=>{ const lab=m.nick+': '+(m.hp>0?m.hp+'/'+m.maxHp:downTip(m)); return '<i class="pt'+(m.hp<=0?' down':m.hp<m.maxHp*.3?' low':'')+'" role="img" title="'+lab+'" aria-label="'+lab+'"><b style="width:'+pct(Math.max(0,m.hp),m.maxHp)+'%"></b></i>'; }).join('')+'</div>';
}
function minionRow(m,canRelease,where){   // the compact army list: one line per minion (two on a phone), same actions as the card; traits and the rest in the name's title
  const low=m.hp>0&&m.hp<m.maxHp*.3, tags=(m.traits||[]).map(t=>TRAITS[t].name), next=evoNext(m), cmd=isCommander(m);
  if(next!=null) tags.push('Evolves at Lv '+next); else if((m.stage||0)===STAGE_MAX) tags.push('Eternal');
  if(m.armed) tags.push('Gear-bearer'); if(m.wall) tags.push('On the wall'); tags.push(...bondTags(m));
  const tip=m.nick+', '+theName(mName(m))+' &middot; '+ROLES[m.role].label+(tags.length?' &middot; '+tags.join(', '):''), conf=ui.confirm===m.uid;
  return '<div class="mrow">'+ico(m.kind||m.name,m.rankI,m)+'<span class="rk r'+m.rankI+'">'+RANKS[m.rankI]+'</span>'
   +'<span class="mr-name" title="'+tip+'"><b style="'+(m.elite?'color:var(--gold)':'')+'">'+m.nick+'</b>'+(cmd?' <span class="mr-mk" title="Commander: can lead raids">Cmdr</span>':'')+(m.wall?' <span class="mr-mk" title="On the wall: back to the Reserve after the siege">Wall</span>':'')+' <span class="dim">'+theName(mName(m))+'</span></span>'
   +'<span class="u-tag mr-role">'+ROLES[m.role].label+(m.armed?' &middot; Armed':'')+'</span><span class="num mr-st">Lv '+m.lvl+' &middot; '+sgl('atk','ATK')+m.atk+'</span>'
   +'<span class="mr-hp'+(low?' low':'')+'"><span class="bar"><i class="fill hp" style="width:'+pct(m.hp,m.maxHp)+'%"></i></span><span class="num">'+m.hp+'/'+m.maxHp+'</span></span>'
   +'<span class="mr-acts">'+rowBtn(m,'btn small',f=>f?'Front':'Back')+'<button class="btn small" data-a="mdet" data-k="'+m.uid+'" aria-expanded="false" aria-label="Details: '+m.nick+'" title="Details">Info</button>'
   +(canRelease?(where==='res'?'':'<button class="btn small" data-a="renameo" data-k="'+m.uid+'" aria-label="Rename: '+m.nick+'" title="Rename">Name</button>')+moveActs(m,where,true)+'<button class="btn small warn" data-a="release" data-k="'+m.uid+'" aria-label="'+(conf?'Confirm release':'Release')+': '+m.nick+'" title="'+(conf?'Press again to release':'Release')+'">'+(conf?'Sure?':'Release')+'</button>':'')+'</span></div>';
}
function gearRowHTML(m,can){
  const g=gearBonus(m), pk=ui.pick&&ui.pick.uid===m.uid?ui.pick.slot:null;
  let h='<div class="gear-row"><div class="gear-h"><span class="u-tag">Gear-bearer</span><span class="u-sub">'+((g.atk||g.hp||g.mpow)?'Gear gives <span class="sv">'+sgl('atk','ATK')+'+'+g.atk+'</span> <span class="sv">'+sgl('hp','HP')+'+'+g.hp+'</span>'+(g.mpow?' '+statG('mpow',g.mpow):''):'Equip it from your bag. Gear returns to the bag if it is released or shattered.')+'</span></div><div class="gear-slots">';
  GEAR_SLOTS.forEach(sl=>{
    const it=m.eq&&m.eq[sl], d=it&&ITEM[it.id];
    h+=d?'<div class="gslot t'+d.tier+'">'+iico(d)+'<div class="gs-b"><b>'+d.name+'</b><small>'+SLOTS[sl]+'</small></div>'+(can?'<button class="btn small" data-a="take" data-k="'+m.uid+'|'+sl+'">Remove</button>':'')+'</div>'
      :'<button class="gslot empty'+(pk===sl?' on':'')+'" data-a="pick" data-k="'+m.uid+'|'+sl+'"'+(can?'':' disabled')+'>+ '+SLOTS[sl]+'</button>';
  });
  h+='</div>';
  if(pk){
    const list=S.inv.filter(it=>ITEM[it.id].slot===pk).sort((a,b)=>ITEM[b.id].tier-ITEM[a.id].tier);
    h+='<div class="items">'+(list.length?list.map(it=>itemCard(it,'<button class="btn small primary" data-a="give" data-k="'+m.uid+'|'+it.u+'">Give</button>')).join(''):'<p class="u-sub">No '+SLOTS[pk].toLowerCase()+' in your bag.</p>')+'</div>';
  }
  return h+'</div>';
}
// ----- the Army page: a command view over the army and the Reserve (strength, roles, filters, quick gear, evolution, tonight's raids)
// Filters and the view order live in ui (not saved) and only change what is shown; the Order links still re-order the army itself.
const AV_SORTS={'':'Army order',power:'Power',level:'Level',rank:'Rank',stage:'Stage'}, QG_N=6;
function armyView(list){
  const r=ui.afr, k=ui.asv||''; let L=list.filter(m=>(!r||m.role===r)&&(!ui.agb||m.armed));
  if(AV_SORTS[k]&&k) L=L.slice().sort(k==='level'?(a,b)=>b.lvl-a.lvl||mPower(b)-mPower(a):k==='rank'?(a,b)=>b.rankI-a.rankI||b.lvl-a.lvl
    :k==='stage'?(a,b)=>(b.stage||0)-(a.stage||0)||b.lvl-a.lvl:(a,b)=>mPower(b)-mPower(a));
  return L;
}
const avBtn=(a,k,t,on)=>'<button class="btn small'+(on?' primary':'')+'" data-a="'+a+'" data-k="'+k+'" aria-pressed="'+on+'">'+t+'</button>';
function condHTML(c){   // how the body died: its condition, the raise chance it adds or takes, and the trait it rises with
  const K=c.cd&&CORPSE_CONDS[c.cd]; if(!K) return '';
  return ' &middot; <span class="cond '+(K.raise>0?'up':'down')+'" title="'+K.when+' '+(K.raise>0?'+':'')+K.raise+'% raise chance">'+K.name+' '+(K.raise>0?'+':'')+K.raise+'%</span> <span class="trait" title="'+TRAITS[K.trait].desc+'">Rises '+TRAITS[K.trait].name+'</span>';
}
function raiseHTML(){
  const r=S.run, P=S.player, D=DUNGEONS[r.di];
  const full=armyUsed()>=slots(), bench=full&&reserveRoom();   // a full army may raise straight into the Reserve
  const corpses=r.corpses.map(c=>{
    const ch=raiseChance(c), cost=raiseCost(c);
    let right;
    if(c.tried) right=c.result==='raised'?'<span class="ok num">'+(c.res?'Raised to the Reserve as ':'Raised as ')+c.minion+'</span>':c.result==='exploded'?'<span class="dim num">Burst apart</span>':c.result==='taken'?'<span class="dim num rival-took">Taken by '+c.taken+'</span>':c.result==='released'?'<span class="dim num">Released as a spirit</span>':'<span class="bad num">Crumbled</span>';
    else if(quietLocked()) right='<span class="dim" title="The Quiet Valley: nothing rises until your first gate clear of this cycle.">The Ledger is quiet</span>';
    else if(soulBound(c)) right='<span class="dim num" title="'+SOUL_BOUND+'">Soul already bound</span>';
    else if(bench) right='<div class="btns" style="margin:0"><button class="btn primary small res-raise" data-a="raiseres" data-k="'+c.id+'"'+(P.mana<cost?' disabled':'')+' title="Your army is full: the minion goes to the Reserve">Raise to the Reserve &middot; '+ch+'% &middot; '+cost+' mana</button>'
      +(S.salts>0?'<button class="btn small" data-a="raiseressalt" data-k="'+c.id+'"'+(P.mana<cost?' disabled':'')+' title="Uses one Grave Salts ('+S.salts+' left)">With salts &middot; '+saltChance(c)+'%</button>':'')+'</div>';
    else right='<div class="btns" style="margin:0"><button class="btn primary small" data-a="raise" data-k="'+c.id+'"'+(P.mana<cost||full?' disabled':'')+(firstRaise()?' title="Your first raise always answers"':'')+'>Raise &middot; '+ch+'% &middot; '+cost+' mana</button>'
      +(S.salts>0?'<button class="btn small" data-a="raisesalt" data-k="'+c.id+'"'+(P.mana<cost||full?' disabled':'')+' title="Uses one Grave Salts ('+S.salts+' left)">With salts &middot; '+saltChance(c)+'%</button>':'')+'</div>';
    right+=cutRelBtn(c);   /* R37 (game-cuts.js) */
    if(embCan(c)) right+='<button class="btn small" data-a="embkeep" data-k="'+c.id+'" title="Keep it in the Embalmery and raise it in town later">Keep for the Embalmery</button>';   /* game-town2.js */
    return '<div class="corpse'+(c.tried?' done '+c.result:'')+'" data-u="'+c.id+'"><div><div class="u-head">'+ico(c.base,c.rankI,c)+'<div class="u-id"><div class="u-top"><span class="rk r'+c.rankI+'">'+RANKS[c.rankI]+'</span><span class="u-tag">'+ROLES[c.role].label+(c.armed?' &middot; Armed':'')+(c.boss?' &middot; Boss':'')+(c.elite?' &middot; Elite':'')+'</span></div>'
     +'<div class="u-name" style="'+(c.elite?'color:var(--gold)':'')+'">'+c.name+'</div><div class="u-sub num">Lv '+c.lvl+masteryTag(c.base)+(LINES_ON&&lineN(c.base)?' &middot; <span class="line-t">'+lineTxt(c.base)+(lineBestTxt(c.base)?', '+lineBestTxt(c.base):'')+'</span>':'')
       +(c.aff?' &middot; <span class="aff" title="A raised elite keeps one of these as a trait">'
         +c.aff.map(a=>AFFIX[a].name===TRAITS[AFFIX[a].trait].name?'keeps '+AFFIX[a].name:AFFIX[a].name+' &rarr; '+TRAITS[AFFIX[a].trait].name).join(', ')+'</span>':'')
       +(c.free?' &middot; <span class="free-t">Straggler: free, +'+STRAGGLER_BONUS+'%</span>':'')+condHTML(c)+'</div></div></div></div>'+right+'</div>';
  }).join('');
  const done=r.cleared, q=r.quiet&&DOORS[r.quiet], st=stageOn()&&r.corpses.length>0;   /* st: the bodies lie on the battle stage (fx.js); the cards fold into a compact strip */
  return '<section class="win" aria-labelledby="h-raise"><h2 class="win-h" id="h-raise">'+(r.trial?'Trial &middot; '+D.name+' &middot; '+(done?'Complete':'Room '+(r.room+1)+'/'+r.rooms+' cleared'):r.siege?'Siege &middot; The necropolis holds':r.tw?'Hell Tower &middot; Floor '+r.tw+(done?' &middot; Conquered':' cleared'):r.wk?'Weekly dive &middot; Depth '+r.rift+' held':(r.rift?'The Rift '+r.rift+' &middot; ':'')+D.name+' &middot; '+(done?'Cleared':'Room '+(r.room+1)+(q?'':' cleared')))+'</h2>'
   +'<h3 class="win-title">'+(r.trial?(done?'The Trial is over.':'No bodies rise in a Trial. On to the next room.'):r.siege?'The living break and run. Their dead are yours.':r.tw?(done?'Abaddon is dead. The Tower is yours.':'The floor is still.'):(r.sweep&&done?'Swept: the gate\'s dead never stood a chance.':done?'The gate falls silent.':q?q.name:'The room is still.'))+'</h3>'
   +(r.sweep&&done?'<p class="lede">'+r.rooms+' rooms &middot; '+r.kills+' kills &middot; +'+r.gained+' XP'+(r.ups?' &middot; '+r.ups+' level'+(r.ups>1?'s':'')+' up':'')+' &middot; '+(r.goldTot||0)+' gold &middot; kill XP '+Math.round(SWEEP_XP*100)+'%, nothing raised</p>':q?'<p class="lede">No fight here &middot; Mana '+P.mana+'/'+pMana()+'</p>':'<p class="lede">+'+r.lastXp+' XP'+(r.ups?' &middot; level up':'')+' &middot; Mana '+P.mana+'/'+pMana()+' &middot; <span title="Whatever you do not raise is gone when you move on">unraised bodies are lost</span></p>')
   +(r.events.length?'<div class="notes">'+r.events.map(e=>'<div class="note '+e.c+'"><i>Log</i><span>'+e.m+'</span></div>').join('')+'</div>':'')
   +(st?'<div class="stage raise-st'+cutWxCls()+'" aria-hidden="true" style="height:'+(FXS.h||300)+'px"></div>':'')
   +(full&&r.corpses.some(c=>!c.tried)?(w=>'<div class="note bad"><i>Full</i><span>'+(bench?'Army full &middot; Reserve: '+(reserveMax()-S.reserve.length)+' free':'Army full &middot; release someone')+'</span>'+(w?'<button class="btn small warn" data-a="release" data-k="'+w.uid+'">'+(ui.confirm===w.uid?'Confirm: release '+w.nick:'Release your weakest, '+w.nick+' (Lv '+w.lvl+' '+ROLES[w.role].label.toLowerCase()+')')+'</button>':'')+'</div>')(weakest()):'')
   +(!full&&r.corpses.filter(c=>!c.tried).length>=2?'<div class="btns"><button class="btn small primary" data-a="raisebest" title="Tries every body, most valuable first; uses salts on bosses and elites" aria-keyshortcuts="Space">Raise the best<kbd>Space</kbd></button></div>':'')
   +(r.trial?trialResultHTML(r):'')+eventHTML()+scriptHTML()+spoilsHTML()+((q||r.trial||r.sweep)&&!r.corpses.length?'':'<p class="group-h">The fallen</p><div class="corpses'+(st?' staged':'')+'">'+(corpses||'<p class="lede">Nothing left to raise.</p>')+'</div>')
   +(r.doors&&!done?doorsHTML():'<div class="btns">'+(done?'<button class="btn primary" data-a="town">'+(r.siege?'Back to the necropolis &middot; dawn':'Return to the gate')+'</button>':'<button class="btn primary" data-a="descend">'+(r.tw?'Ascend to floor '+(r.tw+1)+' (heal ':'Descend (heal ')+Math.round(DIFF.heal*100)+'%, mana +'+Math.round(DIFF.mana*100)+'%)</button><button class="btn" data-a="town">'+(r.tw?'Descend with spoils':r.trial?'Leave the Trial':'Leave with spoils')+'</button>')+'</div>')+'</section>'
   +armyHTML();
}
function doorLore(k){   // what the Ledger reads behind a door (doorSight, doorBoss in game-gate-rules.js); on phones the details move to the tooltips
  const r=S.run, sight=k==='nem'?2:doorSight(r.di), L=r.pre&&r.pre[k];   /* a nemesis's door is always read */
  if(k==='boss'){ const b=doorBoss(r.di); return b?'<span class="dl"><span class="dlb">'+b.name+'</span><span>'+b.tip+'</span></span>':''; }
  if(!sight||!L) return '';
  return '<span class="dl"><span class="dlh">Behind it</span>'+L.map(e=>{ const af=(e.aff||[]).map(a=>AFFIX[a].name).concat(kitOf(e)&&knowLv(e)>=1?[KITS[kitOf(e)].name]:[]), row=rowOf(e)==='f'?'Front':'Back';
    const tip=(e.elite?['Elite']:[]).concat(af).concat(sight>1?[row+' row','Lv '+e.lvl]:[]).join(' · ');
    return '<span class="df'+(e.elite?' el':'')+'"'+(tip?' title="'+tip+'"':'')+'>'+e.name+(af.length?'<small>'+af.join(', ')+'</small>':'')+(sight>1?'<small>'+row+'</small><small>Lv '+e.lvl+'</small>':'')+'</span>'; }).join('')+'</span>';
}
function doorsHTML(){
  const r=S.run;
  return '<p class="group-h">Next room &middot; heal '+Math.round(DIFF.heal*100)+'%, mana +'+Math.round(DIFF.mana*100)+'% &middot; keys 1&ndash;'+r.doors.length+'</p><div class="doors">'
   +r.doors.map((k,i)=>'<button class="door d-'+k+'" data-a="door" data-k="'+k+'" aria-keyshortcuts="'+(i+1)+'"><b>'+DOORS[k].name+'<kbd>'+(i+1)+'</kbd></b><span'+(DOORS[k].s?' title="'+DOORS[k].desc+'"':'')+'>'+(DOORS[k].s||DOORS[k].desc)+'</span>'+doorLore(k)+'</button>').join('')+'</div>'
   +'<div class="btns"><button class="btn" data-a="town">Leave with spoils</button></div>';
}
function scriptHTML(){   // the Scriptorium of Vane Abbey (game-abbey.js): cross out one name from the army or the Reserve, or walk on
  const r=S.run; if(!r||r.quiet!=='script') return '';
  if(r.crossed) return '<div class="script-pg"><p class="group-h">The Ledger</p><p class="lede">You crossed out <s class="ink-x">'+r.crossed.nick+'</s>. The Hunger calls one echo fewer'+(r.lbless?', and every minion of yours carries <b>'+TRAITS[r.lbless].name+'</b> in the boss room.':'.')+'</p></div>';
  const ms=S.army.concat(S.reserve||[]).filter(m=>!m.thrall);
  return '<div class="script-pg"><p class="group-h">The Ledger &middot; cross out one name, or walk on</p><p class="lede dim">The minion leaves for good, not to the Memorial. In return the Hunger calls one echo fewer, and its trait is carried by every minion of yours in the boss room.</p><div class="script-list">'
   +ms.map(m=>{ const t=topTrait(m), c=ui.confirm==='x'+m.uid; return '<div class="script-row"><span class="script-nm">'+m.nick+'</span><span class="dim">Lv '+m.lvl+' '+ROLES[m.role].label.toLowerCase()+(t?' &middot; carries '+TRAITS[t].name:' &middot; no trait')+'</span><button class="btn small'+(c?' warn':'')+'" data-a="cross" data-k="'+m.uid+'">'+(c?'Confirm: cross out '+m.nick:'Cross out')+'</button></div>'; }).join('')
   +(ms.length?'':'<p class="lede">No name to cross out.</p>')+'</div></div>';
}
function eventHTML(){
  const r=S.run, ev=r.event; if(!ev||ev.done) return '';
  const E=EVENTS[ev.id], P=S.player;
  const label=(k,t)=>ev.id==='pedlar'&&k==='buy'?'Buy '+withArticle(POTIONS[ev.pot].name)+' &middot; '+gold(ev.price):t;
  const off=k=>(ev.id==='pedlar'&&k==='buy'&&(S.gold<ev.price||S.belt[ev.pot]>=beltMax()))||!!(E.off&&E.off(k));
  return '<div class="event-box"><h4>'+E.name+'</h4><p>'+E.text+'</p>'+(ev.g&&FAITH[ev.g]?'<p class="q-note">It belongs to '+FAITH[ev.g].name+': '+FAITH[ev.g].domain.toLowerCase()+'. Vow: '+FAITH[ev.g].vow+'</p>':'')+(ev.id==='shrine'&&P.hp<=1?'<p class="q-note">You have no blood to spare.</p>':'')
   +'<div class="btns" style="margin:0">'+E.opts.map((o,i)=>'<button class="btn small'+(i===0?' primary':'')+'" data-a="event" data-k="'+o[0]+'"'+(off(o[0])||(ev.id==='shrine'&&o[0]==='bleed'&&P.hp<=1)?' disabled':'')+'>'+label(o[0],o[1])+'</button>').join('')+'</div></div>';
}
function spoilsHTML(){
  const r=S.run, sp=(r.spoils||[]).map(u=>S.inv.find(x=>x.u===u)).filter(Boolean);
  let h='', n='';   // n: the spoils notes, kept in one box like the room log above them
  if(sp.some(it=>ITEM[it.id].uq)) n+='<div class="note ok"><i>Unique</i><span>Very few ever hold one.</span></div>';
  if((r.lostLoot||[]).length) n+='<div class="note bad"><i>Bag full</i><span>Left behind: '+r.lostLoot.join(', ')+'.</span></div>';
  if(n) h+='<div class="notes">'+n+'</div>';
  const tro=Object.keys(r.lastTroph||{});
  if(r.lastGold||tro.length||sp.length) h+='<div class="loot-fly" aria-hidden="true" data-k="'+[S.day,r.di,r.room,r.tw||0,r.rift||0,r.lastGold||0,(r.spoils||[]).join('.')].join(':')+'">'   // the same loot drawn: fx.js flies it into the bag once
    +(r.lastGold?'<span class="gold-n">'+COIN+'<b class="gold-up" data-n="'+r.lastGold+'">'+r.lastGold.toLocaleString()+'</b></span>':'')
    +tro.map(k=>'<span class="lf-t">'+ico(TROPHY[k].ico,TROPHY[k].rankI,{boss:k.startsWith('b:')})+'</span>').join('')
    +sp.map(it=>'<span class="lf-i t'+ITEM[it.id].tier+'">'+iico(ITEM[it.id])+'</span>').join('')
    +(sp.length?'<span class="lf-bag"><svg viewBox="0 0 24 24" width="26" height="26"><path d="M9 3h6l-1.6 3.2C17.5 8 20 12 20 16c0 3.3-3.6 5-8 5s-8-1.7-8-5c0-4 2.5-8 6.6-9.8z" fill="#3a2c1e" stroke="currentColor" stroke-width="1.2" stroke-linejoin="round"/><path d="M9.6 6.4h4.8" stroke="currentColor" stroke-width="1.4"/></svg><b>'+sp.length+'</b></span>':'')+'</div>';
  if(r.lastGold||tro.length) h+='<p class="group-h">Gold and trophies</p><div class="loot-line">'+gold(r.lastGold||0)
    +tro.map(k=>'<span class="tro-chip">'+TROPHY[k].name+(r.lastTroph[k]>1?' &times;'+r.lastTroph[k]:'')+'</span>').join('')+'</div>';
  if(sp.length) h+='<p class="group-h">Spoils from this room</p><div class="items">'+sp.map(it=>itemCard(it,'<button class="btn small primary" data-a="equip" data-k="'+it.u+'">'+(S.equip[ITEM[it.id].slot]?'Swap in':'Equip')+'</button>',true)).join('')+'</div>';
  return h;
}
const FELL_DOT={bleed:'bleeding',burn:'burns',poison:'poison',blight:'blight'};
const FELL_C={taunt:'Taunt was not used.',ward:'Bone Ward was down.',chill:'Grave Chill was ready but not used.',focus:'Focus was not used to break it.',guard:'Guard was not used.'};
function felledHTML(b){   // the defeat recap: the blow that felled you and the answers you had for it (game-runs.js blowNote)
  if(!b||!b.k) return ''; const A=b.mv&&BOSS_ABIL[b.mv];
  const l1=b.k==='dot'?'Felled by '+(FELL_DOT[b.dot]||'a wound')+'.':'Felled by '+b.n+'\'s '+(A?A.name+(b.w?', telegraphed '+b.w+' turn'+(b.w>1?'s':'')+' ahead':''):b.k==='crit'?'critical hit':b.k==='haste'?'hasted strike':'blow')+'.';
  const c=(b.c||[]).filter(k=>FELL_C[k]);
  return '<div class="felled"><p class="felled-1">'+l1+'</p>'+(c.length?'<p class="felled-2">'+c.map(k=>FELL_C[k]).join(' ')+'</p>':'')+'</div>';
}
function defeatHTML(){
  const r=S.run;
  if(r.siege) return '<section class="win siege-lost" aria-labelledby="h-def"><h2 class="win-h" id="h-def">Siege &middot; The walls fell</h2><h3 class="win-title">'+(r.fled?'You left the walls to the living.':'The living broke through on wave '+(r.room+1)+'.')+'</h3>'
   +'<p class="lede">'+(r.siegeLoss||'')+'</p><div class="facts" title="You lose no XP, and none of your dead were lost: they dragged themselves back into the crypts before dawn."><span class="ok">No XP lost</span><span class="ok">No minions lost</span></div>'
   +'<div class="btns"><button class="btn primary" data-a="town">Wait for dawn</button></div>'+logHTML()+'</section>';
  return '<section class="win" aria-labelledby="h-def"><h2 class="win-h" id="h-def">Fallen</h2><h3 class="win-title">'+(r.tw?'You fell on floor '+r.tw+' of the Hell Tower.':'You went down in room '+(r.room+1)+'.')+'</h3>'
   +felledHTML(r.felled)+stFellHTML(r)+(SCAR_ON&&r.scar&&SCARS[r.scar]?'<div class="scar-left"><p class="bad">The fall left a scar: '+SCARS[r.scar].name+'.</p><p class="dim">Bane: '+scarLine({k:r.scar},'bane')+'</p><p class="dim">Boon: '+scarLine({k:r.scar},'boon')+'</p>'+(S.player.scarP?'<p class="bad">You already carry five: choose on the Gear page.</p>':'')+'</div>':'')+(()=>{ const x=(S.lost||[])[0]; return x&&x.d===S.day&&!r.siege?'<div class="btns lost-go"><button class="linkbtn" data-a="lostv" data-k="0" aria-expanded="'+(ui.lostV===0)+'">'+(ui.lostV===0?'Hide the room':'Why did I fall? See the room, turn by turn')+'</button></div>'+(ui.lostV===0?lostHTML(x):''):''; })()+'<div class="facts" title="Loot from rooms already cleared is kept. This room\'s spoils are lost and you lose some XP. Your army carried you out and bound itself back together."><span class="ok">Earlier loot kept</span><span class="bad">Room spoils lost</span><span class="bad">&minus;XP</span><span class="ok">Army intact</span></div>'
   +'<div class="btns"><button class="btn primary" data-a="town">Return to the gate</button>'+(canRetry()?'<button class="btn" data-a="retry" title="Retry starts this room over as it began: the same foes at full strength, you and your army as you entered. No watch is spent; the XP loss stands.">Retry the room<kbd>R</kbd></button>':'')+'</div>'
   +(canRetry()?'<p class="u-sub">Same foes &middot; no watch spent</p>':r.trial?'<p class="u-sub">A Trial room cannot be retried: its score counts every attempt.</p>':'')+logHTML()+'</section>';
}
function keysHTML(){   // every shortcut in one list; ? opens it, Esc closes it
  const row=(k,t)=>'<div class="kr"><kbd>'+k+'</kbd><span>'+t+'</span></div>';
  return '<div class="keys-ov" role="dialog" aria-modal="true" aria-label="Keyboard shortcuts"><div class="win keys-win"><div class="kh"><h2>Keyboard shortcuts</h2><button class="btn small" data-a="keys">Close<kbd>Esc</kbd></button></div>'
   +'<h3>In town</h3>'+row('1-5','Switch homes: the Valley, the Army, the Necropolis, the Hero, the Ledger')+row('Shift+1-9','Switch pages inside a home')+row('Esc','Back to the gate list, cancel a rename or a confirm')
   +'<h3>Between rooms</h3>'+row('1-4','Pick a door')+row('Space','Raise the best')
   +'<h3>In battle</h3>'+row('1','Strike')+row('2','Soul Siphon')+row('3','Bone Ward')+row('4-9','Your skills')+row('R','Ultimate')+row('[ ]','Change target')
   +Object.keys(CMDS).filter(k=>ORDER_KEY[k]).map(k=>row(ORDER_KEY[k],CMDS[k].name)).join('')+row('G','Guard (uses your turn)')
   +DRINK_IDS.map(k=>row(drinkDef(k).key,drinkDef(k).name)).join('')
   +'<h3>After a fall</h3>'+row('R','Retry the room')+row('?','Show or hide this list')+'</div></div>';
}
function siegeHTML(){   // nightfall on a siege day: the intro screen
  const di=siegeGate(), P=S.player, pk=siegePerks(), away=raidN(), g=sg(), t=siegeTier(), burn=siegeBurnPick(t);
  return '<section class="win siege-intro" aria-labelledby="h-siege"><h2 class="win-h" id="h-siege">Siege &middot; Night of day '+S.day+'</h2><h3 class="win-title">The living are at the walls</h3>'
   +'<p class="lede">Torches on the hill road. The Inquisition leads the town\'s militia.</p>'
   +'<div class="facts" title="Between waves you heal as between rooms; nothing can be raised until the last wave falls. On home ground your downed minions never shatter. Fleeing counts as a defeat."><span class="'+(t>1?'bad':'')+'" title="'+STIERS[t-1].rule+'">Tier '+t+': '+STIERS[t-1].name+'</span><span>'+siegeRooms(t)+' waves</span><span>Lv '+siegeLvl()+'</span><span>Like the '+DUNGEONS[di].name+'</span><span>No raising until the end</span><span class="ok">Minions never shatter</span><span class="bad">Fleeing = defeat</span></div>'
   +'<p class="group-h">Your buildings</p>'+(pk.length?'<ul class="siege-perks">'+pk.map(x=>'<li'+(x.k===burn?' class="bad"':'')+'><b>'+x.name+'</b>: '+x.t+(x.k===burn?' &middot; burnt tonight':'')+'</li>').join('')+'</ul>':'<p class="q-note">No building lends you its strength tonight.</p>')
   +(g.dmg?'<p class="q-note bad">The '+BUILD[g.dmg].name+' still lies in ruins and gives nothing.</p>':'')
   +(away?'<p class="q-note">'+away+' of your dead marched on a raid tonight and are not on the walls.</p>':'')
   +'<div class="facts" title="Hold, and the town pays: gold, bone dust and a piece of gear. Fall, and they burn one of your buildings until you repair it."><span class="ok">Hold: gold, dust, gear</span><span class="bad">Fall: a building burns</span></div>'+siegeChoiceHTML()
   +'<div class="btns"><button class="btn primary" data-a="siegego">Man the walls</button></div></section>'+armyHTML();
}
function siegeChoiceHTML(){   // the intro screen's choices: the wall you hold, the guarded building and the Reserve on the wall
  const g=sg(), gb=g.dmg?[]:guardable(), pool=wallPool(), w=g.wall||[], chip=(a,k,t,on,dis)=>'<button class="btn small'+(on?' primary':'')+'" data-a="'+a+'" data-k="'+k+'" aria-pressed="'+on+'"'+(dis?' disabled':'')+'>'+t+'</button>', rd=siegeRoad();
  return '<p class="group-h">Hold the wall</p><p class="u-sub'+(rd==='all'?' bad':'')+'">'+ROADS[rd].desc+'</p>'+(rd==='all'?'':'<div class="chips siege-roads">'+ROAD_IDS.map(k=>chip('sroad',k,ROADS[k].name+(ROADS[k].pay>1?' &middot; +'+b100(ROADS[k].pay-1)+'%':''),rd===k)).join('')+'</div>')
   +(gb.length?'<p class="group-h">Guard a building</p><p class="u-sub" title="If the walls fall, the living cannot burn the building you guard; they fire another, or take gold if none is left.">Spared if the walls fall</p><div class="chips">'+gb.map(k=>chip('sguard',k,BUILD[k].name+' &middot; Lv '+blRaw(k),g.guard===k)).join('')+'</div>':'')
   +(pool.length?'<p class="group-h">On the wall &middot; '+w.length+'/'+SIEGE_WALL+'</p><p class="u-sub" title="Up to '+SIEGE_WALL+' minions from the Reserve fight this siege in your front row, then go back to the Reserve.">Reserve minions in your front row, tonight only</p><div class="chips">'+pool.map(m=>chip('swall',m.uid,m.nick+' &middot; Lv '+m.lvl,w.includes(m.uid),!w.includes(m.uid)&&w.length>=SIEGE_WALL)).join('')+'</div>':'');
}

// ===== R12 PR A: charms, kill counts, gear-bearer powers and name lines on the Army page (game-army.js) =====
function armyLineHTML(m,can){   // under a minion's traits: its charm (a picker in town), its kills, its gear-bearer powers
  const town=S.mode==='town'&&can, P=Array.isArray(S.charms)?S.charms:[], fl=mfFlags(m);
  let h='<div class="u-sub m-charm">';
  h+=m.charm?'<span class="kit" title="'+echoTxt(m.charm.k)+(charmV(m.charm)>CHARM_K?' (x1.5: its kind is Ledgered)':'')+'">'+charmName(m.charm)+' <span class="dim">from '+cleanText(m.charm.src)+'</span></span>':'<span class="dim">No charm</span>';
  if(town&&(P.length||m.charm)) h+=' <select class="ch-sel" data-a="charm" aria-label="Charm for '+m.nick+'"><option value="">'+(m.charm?'Change charm':'Give a charm')+'</option>'
    +P.map((c,i)=>'<option value="'+m.uid+'|'+i+'">'+charmName(c)+' ('+cleanText(c.src)+')</option>').join('')+(m.charm?'<option value="'+m.uid+'|x">Take it off</option>':'')+'</select>';
  if(m.kills) h+=' &middot; <span>Kills '+m.kills+(m.nl?' (named in the Ledger)':'')+'</span>';
  if(m.spec&&SPECS[m.spec]) h+=' &middot; <span class="kit" title="'+SPECS[m.spec].desc+'">'+SPECS[m.spec].name+'</span>';
  if(m.role==='hexer'&&!hexOn(m)&&S.army.includes(m)) h+=' &middot; <span class="dim" title="At most one hexer for every '+HEX_PER+' army places brings its conditions">Crowded</span>';
  if((m.stage||0)>=MA_AT&&ACTIVES[m.role]) h+=' &middot; <span class="kit" title="'+ACTIVES[m.role].desc+'">Active: '+ACTIVES[m.role].name+'</span>';
  h+='</div>';
  if(fl.length) h+='<div class="u-sub m-mf">'+fl.map(f=>'<span class="kit" title="'+MINION_FLAG[f]+'">'+FLAGS[f].split(':')[0]+'</span>: '+MINION_FLAG[f]).join('<br>')+'</div>';
  return h;
}
function nameLinesHTML(){   // the Memorial: names written into the Ledger at NAME_AT kills
  const L=Array.isArray(S.nameLines)?S.nameLines:[]; if(!L.length) return '<p class="q-note">A minion that takes '+NAME_AT+' lives has its name written into the Ledger: +'+Math.round(NAME_K*100)+'% HP and attack for every minion of its role, for good ('+NAME_MAX+' names at most).</p>';
  return '<p class="group-h">Names in the Ledger &middot; '+L.length+'/'+NAME_MAX+'</p><p class="u-sub">'+L.map(l=>{ const w=stNameWhere(l.name); return '<b>'+cleanText(l.name)+'</b> <span class="dim">('+ROLES[l.role].label+', day '+l.day+(w?', '+w:'')+')</span>'; }).join(', ')+'</p>';
}
function maBtnsHTML(){   // the Elder actives: one button per Elder minion, in the battle bar (each costs your action, once a room)
  if(S.mode!=='battle'||!S.run) return ''; const L=S.army.filter(m=>m.hp>0&&(m.stage||0)>=MA_AT&&ACTIVES[m.role]); if(!L.length) return '';
  return '<div class="ma-row" role="group" aria-label="Elder actives">'+L.map(m=>{ const ok=canActive(m), left=maUses(m)-((S.run.maU||{})[m.uid]||0);
    return '<button class="btn small'+(ok?'':' dim')+'" data-a="act" data-k="ma:'+m.uid+'" title="'+ACTIVES[m.role].desc+' Uses your action.'+'"'+(ok?'':' disabled')+'>'+m.nick+': '+ACTIVES[m.role].name+(left>1?' &times;'+left:'')+'</button>'; }).join('')+'</div>';
}



// ----- R17 PR B: the title screen. The drowned chapel at night, the Ledger on its lectern, and the save as its pages: go on
// with this game, open a slot, or begin again. Shown once when the page opens (Settings can turn it off); any page closes it.
function titleHTML(){
  const P=S.player, live=S.day>1||P.lvl>1||(S.ti&&S.ti.clr&&Object.keys(S.ti.clr).length), cl=Object.keys((S.ti&&S.ti.clr)||{}).length;
  let pages='<button class="ts-page primary" data-a="titlego"><b>'+(live?'Go on':'Open the Ledger')+'</b><span>'+(live?'Day '+S.day+' &middot; Level '+P.lvl+' &middot; '+cl+' '+(cl===1?'gate':'gates')+' cleared'+(modeLabel(S)?' &middot; '+modeLabel(S):''):'A new book, a first page')+'</span></button>';
  for(let i=1;i<=SLOTS_N;i++){ const g=slotRead(i), d=g&&g.data; if(!d) continue;
    pages+='<button class="ts-page" data-a="titleslot" data-k="'+i+'"><b>'+(ui.confirm==='sl'+i?'Press again to open slot '+i:'Slot '+i)+'</b><span>Day '+d.day+' &middot; Level '+d.player.lvl+(modeLabel(d)?' &middot; '+modeLabel(d):'')+'</span></button>'; }
  if(live) pages+='<button class="ts-page" data-a="titlenew"><b>A new book</b><span>Begin again (Settings, New game)</span></button>';
  return '<section class="title-screen" aria-labelledby="h-ts">'+(VIEW.nobg?'':'<div class="ts-art" aria-hidden="true"><svg viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice">'+scTitle()+'</svg></div>')
   +'<div class="ts-body"><div class="ts-head"><h2 class="ts-name" id="h-ts">Ledger of the Dead</h2><p class="ts-sub">The chapel drowned. The book did not.</p></div><div class="ts-low"><div class="ts-pages">'+pages+'</div>'
   +'<p class="ts-foot">Press Enter to go on.</p></div></div></section>';
}
// R40: moved here from ui-codex.js (the rail and the battle)
function lanternHTML(){ if(!SPIRIT_ON||!S.run) return ''; const n=(S.run.lantern||[]).length, L=spellsL(); if(!n&&!L.length&&S.player.lvl<5&&!psDoorBtn()) return '';
  const why=spellWhy();
  return '<div class="btns sp-row"><span class="lantern" title="Spirits of failed raises ride here until you are home. A run that falls loses them.">Lantern '+n+'/'+lanternCap()+'</span>'
   +L.map((k,i)=>{ const K=spellKit(k), p=spiritParse(k); return '<button class="btn small spell" data-a="spell" data-k="'+i+'" title="'+SPELL[K].d+' Free: no mana, no turn; one a room."'+(why?' disabled':'')+'>'+p.n+'</button>'; }).join('')+psDoorBtn()+'</div>'; }
