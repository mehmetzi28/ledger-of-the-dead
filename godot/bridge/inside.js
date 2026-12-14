/* Runs inside the game's own global scope (the same Node vm the tests use), next to every function of index.html.
 * It turns the game into a small command interface for the Godot client: load a save, press any button the web page
 * would show, and read back the state, the log lines and the combat cues of that press.
 *
 * A press goes through the page's own ACTIONS table and settled(), exactly as a click on the web page does, so the
 * rules cannot drift between the two clients. Nothing here changes a rule; it only reads.
 */
(function(){
'use strict';
const TL=[];   // what happened during one command, in order: log lines and combat cues
const log0=log;
log=function(m,c){ TL.push({t:'log',m:String(m),c:c||''}); return log0(m,c); };   // eslint-disable-line no-global-assign
FXL.spy=(kind,k,o)=>{ TL.push({t:'fx',kind,k,o:o||null}); };
// the page's sound cues, in order with the rest; the browser drops a repeat of the same cue within 70 ms, and every cue of
// one press comes in the same instant, so a press keeps each kind once
sfx=function(k){ k=String(k); if(!TL.some(e=>e.t==='sfx'&&e.k===k)) TL.push({t:'sfx',k}); };   // eslint-disable-line no-global-assign

// ---------- the music: which theme plays where, and everything the client needs to play it the way scenes.js does
function musicInfo(){
  const scene=musicScene(), P=themeOf(scene);
  return {scene,seed:strHash(scene),P,mode:MODES[P.mode]||MODES.aeo,voice:VOICES[P.lead]||null,pad:P.pad&&PADS[P.pad]||null};
}

// ---------- the buttons of a screen, read from the page's own HTML
const ENT={'&amp;':'&','&lt;':'<','&gt;':'>','&quot;':'"','&#39;':"'",'&middot;':'·','&rarr;':'→','&larr;':'←','&times;':'×','&minus;':'−','&hellip;':'…','&nbsp;':' ','&mdash;':'—','&ndash;':'–'};
const plain=h=>String(h||'').replace(/<kbd>[\s\S]*?<\/kbd>/g,'').replace(/<[^>]*>/g,' ').replace(/&#(\d+);/g,(_,n)=>String.fromCharCode(+n)).replace(/&[a-z]+;|&#39;/g,e=>ENT[e]||' ').replace(/\s+/g,' ').trim();
const attr=(s,n)=>{ const m=s.match(new RegExp('\\s'+n+'="([^"]*)"')); return m?plain(m[1]):null; };
function buttons(html){ return blocks(html).filter(b=>b.t==='btn').map(b=>({a:b.a,k:b.k,label:b.label,on:b.on,tip:b.tip})); }

// ---------- a whole page as blocks: headings, paragraphs, buttons, choices, bars
// The client draws any screen it has no native scene for from these, in the page's own order. Text is translated the way
// trDom translates the page: one text piece at a time, so the Turkish tables match exactly as in the browser.
const VOID={br:1,img:1,input:1,hr:1,meta:1,link:1,wbr:1,source:1};
const SKIP={svg:1,style:1,script:1,kbd:1,template:1,noscript:1,canvas:1};
const BLOCK={div:1,p:1,section:1,li:1,ul:1,ol:1,header:1,footer:1,nav:1,table:1,tr:1,details:1,summary:1,article:1,aside:1,h1:1,h2:1,h3:1,h4:1,h5:1,dl:1,dt:1,dd:1,label:1,fieldset:1,figure:1,blockquote:1};
const tx=s=>{ s=plain(s); return VIEW.lang==='tr'&&/[A-Za-z]/.test(s)?trText(s):s; };
function blocks(html){
  html=markIcons(String(html||''));
  const out=[], stack=[]; let para='', skip=0, ctl=null, pic=null;   // ctl: the button or select being read; pic: an icon waiting for its line
  const flush=()=>{ const t=para.replace(/\s+/g,' ').trim(); para=''; if(!t) return; const h=stack.find(x=>x.head); const b=h?{t:'h',text:t,lv:h.head}:{t:'p',text:t}; if(pic&&!h){ b.icon=pic; pic=null; } out.push(b); };
  const re=/<!--[\s\S]*?-->|<(\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)/g; let m;
  while((m=re.exec(html))){
    if(m[4]!=null){ if(skip) continue; const s=tx(m[4]); if(!s) continue; if(ctl) ctl.text+=' '+s; else para+=(para&&!/\s$/.test(para)?' ':'')+s; continue; }
    if(!m[2]) continue;
    const close=!!m[1], tag=m[2].toLowerCase(), at=m[3]||'';
    if(!close){
      if(tag==='lotdicon'){ if(!skip){ const ic={k:attr(at,'k'),tier:attr(at,'tier'),rank:attr(at,'rank')}; if(ctl&&ctl.t==='btn') ctl.icon=ctl.icon||ic; else { if(para.trim()) flush(); pic=ic; } } continue; }
      if((tag==='input'||tag==='textarea')&&!skip&&!ctl){ const id=attr(at,'id'), ty=attr(at,'type')||'text';
        if(id&&!/file|hidden|checkbox|radio/.test(ty)&&!/\sreadonly/.test(at)){ flush(); out.push({t:'input',id,value:attr(at,'value')||'',ph:tx(attr(at,'placeholder')||attr(at,'aria-label')||''),max:+(attr(at,'maxlength')||0)}); } }
      if(VOID[tag]||/\/\s*$/.test(at)) { if(tag==='br'&&!ctl) para+=' '; continue; }
      const hidden=/aria-hidden="true"/.test(at)||/class="[^"]*\b(sr-only|vh)\b/.test(at);
      const fr={tag,skip:SKIP[tag]||hidden};
      if(fr.skip) skip++;
      if(!skip){
        const cls=attr(at,'class')||'';
        const head=/^h[1-5]$/.test(tag)?+tag[1]:/\b(win-h|group-h|rub|sect-h|card-h)\b/.test(cls)?3:0;
        if(BLOCK[tag]||head) flush();
        if(head) fr.head=head;
        const a=attr(at,'data-a');
        if(!ctl&&a&&ACTIONS[a]&&(tag==='button'||/role="button"/.test(at))){ flush(); ctl={t:'btn',a,k:attr(at,'data-k'),text:'',on:!/\sdisabled(\s|=|$)/.test(at),tip:tx(attr(at,'title')||''),sel:/aria-(pressed|selected)="true"/.test(at)||/\bprimary\b/.test(cls)&&/role="tab"/.test(at),tab:/role="tab"/.test(at)}; fr.ctl=true; }
        else if(!ctl&&tag==='select'&&a&&ACTIONS[a]){ flush(); ctl={t:'sel',a,opts:[],text:'',label:tx(attr(at,'aria-label')||'')}; fr.ctl=true; }
        else if(ctl&&ctl.t==='sel'&&tag==='option'){ ctl.opts.push({v:attr(at,'value'),text:'',on:/\sselected/.test(at)}); }
        const w=tag==='i'&&/\bfill\b/.test(cls)?(at.match(/width:\s*([\d.]+)%/)||[])[1]:null;
        if(w!=null&&!ctl){ flush(); out.push({t:'bar',v:+w,k:(cls.match(/\bfill\s+(\w+)/)||[])[1]||''}); }
      }
      stack.push(fr);
    }else{
      // close the nearest open tag of this name (the page's HTML is well formed; this only guards stray tags)
      let i=stack.length-1; while(i>=0&&stack[i].tag!==tag) i--; if(i<0) continue;
      while(stack.length>i){ const fr=stack.pop();
        if(fr.skip) skip--;
        if(fr.ctl&&ctl){ if(ctl.t==='btn'){ ctl.label=ctl.text.replace(/\s+/g,' ').trim()||ctl.tip||(ctl.icon||pic?'':ctl.a); delete ctl.text; if(!ctl.icon&&pic){ ctl.icon=pic; pic=null; } if(ctl.label||ctl.icon) out.push(ctl); } else { delete ctl.text; out.push(ctl); } ctl=null; }
        else if(!skip&&(BLOCK[fr.tag]||fr.head)) flush();
      }
      if(ctl&&ctl.t==='sel'&&tag==='option'&&ctl.opts.length){ const o=ctl.opts[ctl.opts.length-1]; o.text=ctl.text.replace(/\s+/g,' ').trim(); ctl.text=''; }
    }
  }
  flush();
  return out;
}
function page(){
  if(S.mode==='battle') return [];
  if(S.mode!=='town') return blocks(mainHTML());
  return blocks(townHTML());
}
// ---------- the game's own creature art, as a standalone SVG Godot can load (no CSS, no filters, no shared defs)
// The page paints its icons with CSS classes, an SVG filter and texture patterns. Here each class becomes plain fill and
// stroke attributes, the texture and shading overlays are left out, and currentColor becomes the creature's colour.
const ICO_CLS={b:'fill:C',m:'fill:M',dk:'fill:#0a0807',bn:'fill:#e9dfc6',gd:'fill:#d3a64d',glint:'fill:#ffe9a8;opacity:.7',lf:'fill:#4b6031',fl:'fill:#8f7c66',
  st:'fill:none;stroke:#0a0807;stroke-width:1.4;stroke-linecap:round;stroke-linejoin:round',stb:'fill:none;stroke:C;stroke-linecap:round',
  c:'fill:#1a1410',cs:'fill:none;stroke:#1a1410;stroke-width:1.6;stroke-linecap:round',s:'fill:none;stroke:C;stroke-width:1.8;stroke-linecap:round',gold:'fill:#c9a24a',ember:'fill:#e0703a'};
const ICO_MEMO=new Map();
function mixHex(a,b,t){ const p=h=>{ h=h.replace('#',''); if(h.length===3) h=h.split('').map(x=>x+x).join(''); return [0,2,4].map(i=>parseInt(h.slice(i,i+2),16)); };
  try{ const x=p(a), y=p(b); return '#'+x.map((v,i)=>Math.round(v*t+y[i]*(1-t)).toString(16).padStart(2,'0')).join(''); }catch(e){ return a; } }
function iconSVG(kind,rank,o){
  const key=kind+'|'+rank+'|'+(o&&o.stage||0)+'|'+(o&&o.boss?1:0);
  if(ICO_MEMO.has(key)) return ICO_MEMO.get(key);
  const svg=cleanIco(ico(kind,rank|0,o||{}));
  ICO_MEMO.set(key,svg); return svg;
}
// any of the page's painted icons (a creature's ico() or an item's iico()) as a standalone SVG
function cleanIco(h){
  const m=h.match(/<svg[^>]*?style="color:([^;"]+)[^"]*"[^>]*>([\s\S]*)<\/svg>/);
  if(!m) return '';
  const C=/^#[0-9a-f]{3,6}$/i.test(m[1])?m[1]:'#8a7f70', M=mixHex(C,'#0a0807',.62);
  let body=m[2].replace(/\sfilter="[^"]*"/g,'')
    .replace(/<(path|circle|ellipse|rect|polygon|polyline|line)\b[^>]*\b(fill|stroke)="url\([^"]*\)"[^>]*\/>/g,'')   // shading overlays
    .replace(/<(path|circle|ellipse|rect|polygon|polyline|line)\b[^>]*class="[^"]*\btx\b[^"]*"[^>]*\/>/g,'')   // texture overlays
    .replace(/<([a-zA-Z]+)\b([^>]*?)(\/?)>/g,(x,tag,at,sl)=>{   // each tag: its classes become a style, its own style wins after them
      let cls='', own=''; at=at.replace(/\sclass="([^"]*)"/g,(y,c)=>{ cls=c.split(/\s+/).map(k=>ICO_CLS[k]).filter(Boolean).join(';'); return ''; })
        .replace(/\sstyle="([^"]*)"/g,(y,v)=>{ own+=(own?';':'')+v; return ''; });
      const st=[cls,own].filter(Boolean).join(';'); return '<'+tag+at+(st?' style="'+st+'"':'')+sl+'>'; })
    .replace(/\bC\b(?=[;"])/g,C).replace(/\bM\b(?=[;"])/g,M).replace(/currentColor/g,C).replace(/url\(#[^)]*\)/g,'none');
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="64" height="64" fill="'+C+'">'+body+'</svg>';
}
// The icons on a page: each painted <span class="ico ..."> becomes a <lotdicon> mark the page reader attaches to the
// next button or line; the SVG itself is sent once per id (command svgs), so a page with many items stays small.
const PIC_ID=new Map(), PIC_SVG=[];
function markIcons(html){
  let out='', i=0;
  for(;;){
    const at=html.indexOf('<span class="ico ',i); if(at<0){ out+=html.slice(i); break; }
    out+=html.slice(i,at);
    let d=0, j=at; const re=/<(\/?)span\b[^>]*>/g; re.lastIndex=at; let m;   // the span's balanced end
    while((m=re.exec(html))){ d+=m[1]?-1:1; if(d===0){ j=re.lastIndex; break; } }
    if(d!==0){ out+=html.slice(at); break; }
    const span=html.slice(at,j), cls=(span.match(/^<span class="([^"]*)"/)||[])[1]||'';
    const svg=cleanIco(span); let id='';
    if(svg){ if(!PIC_ID.has(svg)){ PIC_ID.set(svg,'i'+PIC_SVG.length); PIC_SVG.push(svg); } id=PIC_ID.get(svg); }
    const tier=(cls.match(/\bt(\d)\b/)||[])[1], rank=(cls.match(/\br(\d)\b/)||[])[1];
    out+=id?'<lotdicon k="'+id+'" tier="'+(tier==null?'':tier)+'" rank="'+(rank==null?'':rank)+'">':'';
    i=j;
  }
  return out;
}

// ---------- the places the client draws in 3D: the valley map and the town plan, read from the same tables as the SVG
function world(){
  if(S.mode!=='town') return {scene:'fight'};
  if(ui.tab==='vmap'&&MAP_ON){
    const pos=mapPos(), sc=scoutable(), N=VALLEY_NODES;
    return {scene:'valley',pos,sel:ui.vsel&&N[ui.vsel]?ui.vsel:pos,
      nodes:MAP_IDS.map(id=>{ const n=N[id], seen=mapSeen(id);
        return {id,k:n.k,x:n.x,y:n.y,g:n.k==='gate'?n.g:null,seen,scout:!seen&&sc.includes(id),name:seen?tx(nodeName(id)):'',steps:seen?tripSteps(id):0}; }),
      roads:VALLEY_ROADS.filter(([p,q])=>mapSeen(p)||mapSeen(q)).map(([p,q,n])=>[p,q,n,mapSeen(p)&&mapSeen(q)]),
      enc:S.map&&S.map.enc&&N[S.map.enc.s]?S.map.enc.s:null};
  }
  if(ui.tab==='town'&&townOpen()){
    return {scene:'town',sel:ui.bsel||null,places:Object.keys(TOWN_PLAN).filter(tpOpen).map(k=>{ const B=BUILD[k];
      return {k,x:TOWN_PLAN[k][0],y:TOWN_PLAN[k][1],b:!!B,lv:B?blRaw(k):1,dmg:!!(B&&sg().dmg===k),unpaid:!!(B&&S.unpaid&&S.unpaid[k]),
        badge:tx(tpBadge(k)),name:tx(B?B.name:k==='market'?'Market':k==='pit'?'The Pit':'Crypt stair'),label:tx(tpLabel(k))}; }),
      reserve:(S.reserve||[]).length};
  }
  return {scene:'yard'};
}
const rail=()=>S.mode==='town'?blocks([goalsHTML(),statusHTML()].filter(Boolean).join('')):[];

// ---------- the state the client draws
const n=v=>typeof v==='number'&&isFinite(v)?v:0;
const stList=u=>Object.keys(u.st||{}).concat(Object.keys(u.dots||{}));
function unit(u,side){
  const P=u.id==='p';
  const o={key:fxKey(u),side,name:P?tx('You'):(u.nick||u.name),kind:P?'Necromancer':(u.kind||u.base||u.name),role:P?'hero':u.role,
    rank:u.rankI|0,lvl:P?S.player.lvl:u.lvl|0,hp:Math.max(0,n(u.hp)),max:P?pMax():n(u.maxHp),row:rowOf(u),
    boss:!!u.boss,elite:!!u.elite,stage:u.stage|0,st:stList(u),shield:P?n(S.player.shield):n(u.ward||0)};
  if(P){ o.mana=n(S.player.mana); o.maxMana=pMana(); }
  const M=matOf(o.kind); o.mat=[M[0],P?(heroRobe({})||M[1]):M[1]];   // the web game's material and colour for this creature
  return o;
}
function foeUnit(e){
  const o=unit(e,'foe'), it=intentInfo(e);
  o.intent=it?{k:it.k,txt:tx(it.txt),tip:tx(it.tip||'')}:null; o.aim=e.it&&e.it.t!=null?String(e.it.t):null;
  o.charging=!!e.charging; o.reach=reachable(e); o.rival=!!e.rival;
  return o;
}
const mainHTML=()=>S.mode==='battle'?battleHTML():S.mode==='raise'?raiseHTML():S.mode==='defeat'?defeatHTML():S.mode==='siege'?siegeHTML():'';
function gates(){
  return DUNGEONS.map((d,i)=>{ const lock=gateLocked(i), road=!lock&&mapCan(gateNode(i));
    return {i,name:d.name,blurb:d.blurb,unlock:RK[i].unlock,locked:lock,
      can:S.mode==='town'&&S.watches>0&&!lock&&!!road,why:lock?(i===ABBEY?'Sealed':'Needs level '+RK[i].unlock):S.watches<=0?'No watches left today':!road?'Out of reach today':''}; });
}
function state(){
  const P=S.player, r=S.run, o={mode:S.mode,day:S.day,watches:S.watches,gold:S.gold|0,lvl:P.lvl,xp:P.xp,need:need(P.lvl),
    hero:unit(P,'ally'),army:S.army.map(m=>unit(m,'ally'))};
  o.lang=VIEW.lang; o.tab=ui.tab||'gates'; o.music=musicInfo();
  if(S.mode!=='battle'){ o.page=page(); o.rail=rail(); } o.world=world();
  if(S.mode==='town'){ o.gates=gates(); return o; }
  const h=mainHTML();
  o.buttons=buttons(h).filter(b=>b.a!=='target'); o.text=plain(h).slice(0,1600);
  if(r){
    const place=r.tw?'tower':r.rift?'rift':r.siege?'siege':r.trial?'trial':r.sv?'site':'gate';
    o.run={di:r.di|0,place,gate:tx(r.tw?'The Hell Tower · Floor '+r.tw:r.rift?'The Rift · Depth '+r.rift:r.siege?'Siege · Wave '+((r.room|0)+1):(DUNGEONS[r.di]||{}).name||''),room:r.room|0,rooms:r.rooms|0,turn:r.turn|0,kind:r.roomKind||'fight',
      tower:r.tw|0,boss:!!(r.enemies&&r.enemies.some(e=>e.boss)),log:(r.log||[]).map(x=>({m:tx(x.m),c:x.c||''}))};
    o.foes=(r.enemies||[]).map(foeUnit); o.target=r.target!=null?String(r.target):null;
    o.fx={}; for(const k in (r.fx||{})) o.fx[k]={d:n(r.fx[k].d),h:n(r.fx[k].h),ty:r.fx[k].ty||null,w:r.fx[k].w||null};
    if(S.mode==='raise') o.corpses=(r.corpses||[]).map(c=>({id:c.id,name:c.name,base:c.base,role:c.role,rank:c.rankI|0,lvl:c.lvl|0,boss:!!c.boss,elite:!!c.elite,tried:!!c.tried,result:c.result||null,chance:raiseChance(c)}));
  }
  return o;
}

// ---------- commands
function adopt(g){ ui.title=false; for(const k in ui) if(k!=='confirm') delete ui[k]; ui.confirm=null; ui.tab='gates'; return adoptSave(g); }
const CMDS={
  seed:c=>{ let x=(c.n>>>0)||1; Math.random=()=>{ x=(Math.imul(x,1664525)+1013904223)>>>0; return x/4294967296; }; return {}; },   // tests: the same dice in every engine
  hello:()=>({engine:'Ledger of the Dead (web rules)',gates:DUNGEONS.length,saveKey:SAVE_KEY}),
  state:()=>({}),
  new_game:()=>{ newGame(); ui.title=false; return {}; },
  load_json:c=>{ const g=typeof c.save==='string'?JSON.parse(c.save):c.save; if(!adopt(g)) throw new Error('That save could not be read.'); return {}; },
  load_code:c=>{ ui.title=false; if(!importCode(c.code)) throw new Error('That save code could not be read.'); return {}; },
  export:()=>({save:JSON.stringify(S),code:exportCode()}),
  type:c=>{ const t={id:String(c.id),value:String(c.value==null?'':c.value),tagName:'INPUT',dataset:{}}; for(const f of (window.__listeners.input||[])) f({target:t}); return {}; },   // a text field, as the page's input listener reads it
  icons:c=>({svg:(c.list||[]).map(x=>iconSVG(String(x.kind),x.rank|0,{boss:!!x.boss,elite:!!x.elite,stage:x.stage|0,role:x.role}))}),
  svgs:c=>({svg:(c.ids||[]).map(id=>PIC_SVG[+String(id).slice(1)]||'')}),   // the icons a page named, by id
  tr:c=>({out:(c.s||[]).map(x=>tx(String(x)))}),   // the client's own words, through the same tables
  lang:c=>{ VIEW.lang=c.v==='tr'?'tr':'en'; saveView(); return {}; },
  press:c=>{ const f=ACTIONS[c.a]; if(!f) throw new Error('No such action: '+c.a); f(c.k==null?undefined:String(c.k)); settled(); return {}; },
};
window.__bridge={handle(cmd){
  TL.length=0;
  const f=CMDS[cmd&&cmd.cmd]; if(!f) return {ok:false,error:'Unknown command '+(cmd&&cmd.cmd)};
  try{ const data=f(cmd)||{}; return {ok:true,data,events:TL.map(e=>e.t==='log'?{t:'log',m:tx(e.m),c:e.c}:e),state:state()}; }
  catch(e){ return {ok:false,error:String(e&&e.message||e),events:TL.slice(),state:S?state():null}; }
}};
})();
