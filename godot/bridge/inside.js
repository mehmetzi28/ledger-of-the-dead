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
// ---------- the page's own stylesheet, read once: enough CSS to know how each element looks (layout, colour, size)
// The client lays a page out from this the way the browser does in broad strokes: a grid stays a grid, a flex row a row,
// a framed window a frame, a coloured word its colour. Only plain selectors are read: classes, tags, attributes, :not(),
// descendant and child; a rule with a state (:hover), a pseudo element or a sibling combinator is left out. The media
// queries are read for a 1280 px wide window.
const VW=1280;
// a compound selector's most telling key (#id, .class or tag)
const ckey=c=>c.id?'#'+c.id:c.cls.length?'.'+c.cls[0]:c.tag||null;
const CSSX=(()=>{
  const src=String(window.__css||'').replace(/\/\*[\s\S]*?\*\//g,'');
  const vars={}, idx=new Map(); let order=0;
  const KEEP=/^(display|grid-template-columns|flex-direction|flex-wrap|flex|flex-grow|justify-content|grid-column|color|background|background-color|border|border-(top|right|bottom|left)|border-color|border-width|border-style|border-radius|font|font-(size|weight|style|family|variant)|text-transform|text-align|opacity|gap|column-gap|padding|width|height|min-width|max-width|margin-left|visibility|text-decoration|--[\w-]+)$/;
  const mediaOk=h=>h.replace(/^@media/,'').split(',').some(q=>{ q=q.trim(); if(/prefers-|pointer|hover|print|orientation|aspect/.test(q)) return false;
    let ok=true; q.replace(/\((max|min)-width:\s*([\d.]+)px\)/g,(_,k,n)=>{ if(k==='max'?VW>+n:VW<+n) ok=false; return ''; }); return ok; });
  const splitTop=(s,ch)=>{ const out=[]; let d=0, q='', cur=''; for(const c of s){ if(q){ if(c===q) q=''; cur+=c; continue; } if(c==='"'||c==="'"){ q=c; cur+=c; continue; }
    if(c==='('||c==='[') d++; else if(c===')'||c===']') d--; if(c===ch&&!d){ out.push(cur); cur=''; } else cur+=c; } out.push(cur); return out; };
  const comp=s=>{ const c={tag:null,cls:[],at:[],not:[]}; let rest=s.replace(/:not\(([^()]*)\)/g,(_,x)=>{ const n=comp(x.trim()); if(n) c.not.push(n); else c.bad=1; return ''; });
    rest=rest.replace(/\[([\w-]+)(?:([~^$*|]?=)\s*"?([^"\]]*)"?)?\]/g,(_,n,op,v)=>{ c.at.push([n,op||'',v||'']); return ''; });
    rest=rest.replace(/\.([\w-]+)/g,(_,x)=>{ c.cls.push(x); return ''; }).replace(/#([\w-]+)/g,(_,x)=>{ c.id=x; return ''; });
    rest=rest.replace(/^(\*|[a-zA-Z][\w-]*)/,(_,x)=>{ if(x!=='*') c.tag=x.toLowerCase(); return ''; });
    return rest||c.bad?null:c; };
  function sel(s){
    s=s.trim(); if(!s||/::|:(?!not\()/.test(s.replace(/:not\([^()]*\)/g,''))||/[+~]/.test(s.replace(/\[[^\]]*\]/g,''))) return null;
    const toks=s.replace(/\s*>\s*/g,' > ').split(/\s+/), parts=[]; let comb=null;
    for(let i=toks.length-1;i>=0;i--){ if(toks[i]==='>'){ comb='>'; continue; } const c=comp(toks[i]); if(!c) return null; if(parts.length) parts[parts.length-1].comb=comb||' '; parts.push(c); comb=null; }
    let spec=0; for(const p of parts) spec+=(p.id?10000:0)+(p.cls.length+p.at.length+p.not.length)*100+(p.tag?1:0);
    const need=parts.slice(1).map(ckey).filter(Boolean);   // what some ancestor must have: a quick no before smatch
    return {parts,spec,need}; }
  function addRule(head,body){
    const decl=[]; for(const d of splitTop(body,';')){ const i=d.indexOf(':'); if(i<0) continue; const p=d.slice(0,i).trim().toLowerCase(); let v=d.slice(i+1).trim();
      if(!KEEP.test(p)) continue; const imp=/!important\s*$/.test(v); v=v.replace(/\s*!important\s*$/,''); decl.push([p,v,imp]); }
    if(!decl.length) return;
    for(const s of splitTop(head,',')){
      if(s.trim()===':root'){ for(const [p,v] of decl) if(p.startsWith('--')) vars[p]=v; continue; }
      const S=sel(s); if(!S) continue; S.decl=decl; S.order=order++;
      const r=S.parts[0], key=r.cls.length?'.'+r.cls[0]:r.tag||'*';
      if(!idx.has(key)) idx.set(key,[]); idx.get(key).push(S); }
  }
  (function walk(s){ let i=0; while(i<s.length){ const ob=s.indexOf('{',i); if(ob<0) break; const head=s.slice(i,ob).trim();
    let d=1, j=ob+1, q=''; while(j<s.length&&d){ const c=s[j]; if(q){ if(c===q) q=''; } else if(c==='"'||c==="'") q=c; else if(c==='{') d++; else if(c==='}') d--; j++; }
    const body=s.slice(ob+1,j-1);
    if(head.startsWith('@')){ if(/^@media/.test(head)&&mediaOk(head)) walk(body); } else addRule(head,body);
    i=j; } })(src);
  return {vars,idx};
})();
// the keys (#id, .class, tag) on an element's ancestors, worked out once per element
const ancKeys=el=>{ if(el.ak) return el.ak; const a={}, P=el.up; if(P){ Object.assign(a,ancKeys(P)); a[P.tag]=1; for(const c of P.cls) a['.'+c]=1; if(P.at.id) a['#'+P.at.id]=1; } return el.ak=a; };
const cmatch=(c,el)=>{ if(c.tag&&c.tag!==el.tag) return false; if(c.id&&el.at.id!==c.id) return false;
  for(const k of c.cls) if(!el.cls.includes(k)) return false;
  for(const [n,op,v] of c.at){ const x=el.at[n]; if(x==null) return false; if(op==='='&&x!==v) return false; if(op==='^='&&!x.startsWith(v)) return false; if(op==='*='&&!x.includes(v)) return false; if(op==='~='&&!x.split(/\s+/).includes(v)) return false; if(op==='$='&&!x.endsWith(v)) return false; }
  for(const n of c.not) if(cmatch(n,el)) return false;
  return true; };
function smatch(parts,i,el){
  if(!el||!cmatch(parts[i],el)) return false;
  if(i===parts.length-1) return true;
  if(parts[i].comb==='>') return smatch(parts,i+1,el.up);
  for(let a=el.up;a;a=a.up) if(smatch(parts,i+1,a)) return true;
  return false; }
// colours as #rrggbbaa; null for none
const NAMED={white:'#ffffff',black:'#000000',red:'#ff0000',transparent:null};
function cmix(v){   // color-mix(in srgb, A p%, B): worked out, so a colour reads as one #rrggbbaa
  for(let n=0;n<6&&/color-mix\(/.test(v);n++) v=v.replace(/color-mix\(\s*in\s+\w+\s*,\s*((?:[^(),]|\([^()]*\))+?)\s*(?:([\d.]+)%)?\s*,\s*((?:[^(),]|\([^()]*\))+?)\s*(?:([\d.]+)%)?\s*\)/,(_,a,p,b,q)=>{
    const A=colr(a)||'#00000000', B=colr(b)||'#00000000'; let x=p!=null?p/100:q!=null?1-q/100:.5;
    const h=c=>[1,3,5,7].map(i=>parseInt(c.slice(i,i+2),16)); const P=h(A), Q=h(B);
    const al=P[3]*x+Q[3]*(1-x), mix=i=>al?Math.round((P[i]*P[3]*x+Q[i]*Q[3]*(1-x))/al):0;
    return '#'+[mix(0),mix(1),mix(2),Math.round(al)].map(z=>Math.max(0,Math.min(255,z)).toString(16).padStart(2,'0')).join(''); });
  return v; }
// a background's own colour: the last layer (the base under any gradients), or a gradient's first stop
function bgColr(v){ const L=splitTop(v,','); const last=L[L.length-1].trim(); return /gradient\(/.test(last)||/^url\(/.test(last)?(L.length>1&&!/gradient\(|url\(/.test(last)?null:colr(L.find(x=>!/url\(/.test(x))||'')):colr(last); }
function splitTop(s,ch){ const out=[]; let d=0, cur=''; for(const c of s){ if(c==='('||c==='[') d++; else if(c===')'||c===']') d--; if(c===ch&&!d){ out.push(cur); cur=''; } else cur+=c; } out.push(cur); return out; }
function colr(v){
  if(!v) return null; v=v.trim(); if(/color-mix\(/.test(v)) v=cmix(v);
  let m=v.match(/#([0-9a-f]{3,8})\b/i);
  const rm=v.match(/rgba?\(\s*([\d.]+)[\s,]+([\d.]+)[\s,]+([\d.]+)(?:\s*[,/]\s*([\d.]+%?))?\s*\)/i);
  const at=s=>s==null?Infinity:v.indexOf(s);
  if(rm&&(!m||at(rm[0])<at(m[0]))){ let a=rm[4]==null?1:/%$/.test(rm[4])?parseFloat(rm[4])/100:+rm[4]; return '#'+[rm[1],rm[2],rm[3]].map(x=>Math.max(0,Math.min(255,Math.round(+x))).toString(16).padStart(2,'0')).join('')+Math.round(a*255).toString(16).padStart(2,'0'); }
  if(m){ let h=m[1]; if(h.length===3||h.length===4) h=h.split('').map(x=>x+x).join(''); if(h.length===6) h+='ff'; return h.length===8?'#'+h.toLowerCase():null; }
  const w=v.match(/^[a-z]+$/i); if(w&&w[0].toLowerCase() in NAMED) return NAMED[w[0].toLowerCase()];
  return null; }
const INHERIT=['color','fz','fw','fi','fd','caps','ta'];
// an element's computed look, from its parent's; memoised by the path of tags, classes and attributes from the root
const STY_MEMO=new Map();
function styleOf(el,P){
  const sig=P.key+'>'+el.tag+'.'+el.cls.join('.')+'['+Object.keys(el.at).filter(k=>k!=='class'&&k!=='data-k'&&k!=='title'&&k!=='data-h'&&k!=='aria-label').map(k=>k+'='+el.at[k]).join(',')+']';
  if(STY_MEMO.has(sig)) return STY_MEMO.get(sig);
  const hits=[], ak=ancKeys(el); const look=k=>{ const L=CSSX.idx.get(k); if(L) for(const r of L){ let ok=true; for(const x of r.need) if(!ak[x]){ ok=false; break; } if(ok&&smatch(r.parts,0,el)) hits.push(r); } };
  for(const c of el.cls) look('.'+c); look(el.tag); look('*');
  const seen=new Set(), H=hits.filter(r=>!seen.has(r)&&seen.add(r)).sort((a,b)=>a.spec-b.spec||a.order-b.order);
  const d={}; for(const r of H) for(const [p,v,imp] of r.decl) if(imp||!d['!'+p]){ d[p]=v; if(imp) d['!'+p]=1; }
  if(el.at.style) for(const x of splitDecl(el.at.style)){ const i=x.indexOf(':'); if(i>0){ const p=x.slice(0,i).trim().toLowerCase(); if(!d['!'+p]) d[p]=x.slice(i+1).trim(); } }
  const vars=Object.assign(Object.create(P.vars),{}); for(const p in d) if(p.startsWith('--')) vars[p]=d[p];
  const res=v=>{ for(let n=0;n<8&&v&&v.includes('var(');n++) v=v.replace(/var\(\s*(--[\w-]+)\s*(?:,([^()]*(?:\([^()]*\))?[^()]*))?\)/g,(_,k,fb)=>vars[k]!=null?vars[k]:CSSX.vars[k]!=null?CSSX.vars[k]:(fb||'').trim()); return v; };
  const g=p=>d[p]!=null?res(d[p]):null;
  const s={key:sig,vars};
  for(const k of INHERIT) s[k]=P[k];
  // font: size, weight, family
  const font=g('font'); let fz=g('font-size'), fw=g('font-weight'), ff=g('font-family'), fs=g('font-style');
  if(font){ const m=font.match(/(?:^|\s)([\d.]+)(px|em|rem|%)(?:\/[\d.]+\w*)?\s+(.*)$/); if(m){ fz=fz||m[1]+m[2]; ff=ff||m[3]; } const w=font.match(/(?:^|\s)(bold|[1-9]00)(?=\s)/); if(w) fw=fw||w[1]; if(/(^|\s)italic\s/.test(font)) fs=fs||'italic'; }
  if(fz){ const m=fz.match(/^([\d.]+)(px|em|rem|%)$/); if(m) s.fz=m[2]==='px'?+m[1]:m[2]==='rem'?15*m[1]:m[2]==='em'?P.fz*m[1]:P.fz*m[1]/100; else if(/smaller|small/.test(fz)) s.fz=P.fz*.85; else if(/larger/.test(fz)) s.fz=P.fz*1.2; }
  if(fw) s.fw=fw==='bold'?700:fw==='normal'?400:+fw||s.fw;
  if(fs) s.fi=fs==='italic';
  if(ff) s.fd=/Cinzel/.test(ff)?'d':/Garamond/.test(ff)?'h':'';
  if(/^h[1-6]$/.test(el.tag)&&!fw) s.fw=Math.max(s.fw,600);
  if(el.tag==='b'||el.tag==='strong') s.fw=Math.max(s.fw,700);
  if(el.tag==='em'||el.tag==='i'&&!fs) s.fi=true;
  const tt=g('text-transform'), fv=g('font-variant'); if(tt) s.caps=tt==='uppercase'?'u':tt==='none'?'':s.caps; if(fv&&/small-caps/.test(fv)) s.caps='s';
  const c=g('color'); if(c){ const x=/^currentcolor$/i.test(c.trim())?P.color:colr(c.replace(/currentcolor/gi,P.color)); if(x) s.color=x; }
  const op=g('opacity'); if(op!=null&&!isNaN(+op)&&+op<1) s.op=+op;
  const ta=g('text-align'); if(ta) s.ta=ta==='center'?'c':ta==='right'||ta==='end'?'r':'';
  // the box
  s.d=g('display')||'';
  if(g('visibility')==='hidden') s.d='none';
  const cc0=v=>v&&v.replace(/currentcolor/gi,s.color||'#e8dec6ff');
  const bg=cc0(g('background-color')||g('background')); if(bg&&!/^none/.test(bg)) s.bg=bgColr(bg);
  const bw=[0,0,0,0]; let bc=null; const BS=['top','right','bottom','left'];
  const bd=cc0(g('border')); if(bd&&!/^(none|0)\b/.test(bd)){ const w=+((bd.match(/([\d.]+)px/)||[])[1]||1); const cc=colr(bd)||(/currentcolor/i.test(bd)?s.color:null); if(cc){ bc=cc; bw.fill(Math.round(w)||1); } }
  BS.forEach((sd,i)=>{ const v=cc0(g('border-'+sd)); if(v!=null){ if(/^(none|0)\b/.test(v)){ bw[i]=0; return; } const w=+((v.match(/([\d.]+)px/)||[])[1]||1), cc=colr(v); if(cc){ bw[i]=Math.round(w)||1; if(!bc||i===3) bc=bc||cc; s.bdc=s.bdc||{}; s.bdc[i]=cc; } } });
  const bcc=cc0(g('border-color')); if(bcc&&colr(bcc)) bc=colr(bcc);
  if(bc&&bw.some(x=>x)){ s.bd=bc; s.bw=bw; }
  const rad=g('border-radius'); if(rad){ const m=rad.match(/([\d.]+)px/); if(m) s.rad=+m[1]; else if(/50%|999/.test(rad)) s.rad=99; }
  const pad=g('padding'); if(pad){ const L=pad.split(/\s+/).map(x=>{ const m=x.match(/^([\d.]+)(px|em)$/); return m?(m[2]==='em'?m[1]*s.fz:+m[1]):0; }); s.pad=[L[0]||0,L[1]!=null?L[1]:L[0]||0,L[2]!=null?L[2]:L[0]||0,L[3]!=null?L[3]:L[1]!=null?L[1]:L[0]||0].map(Math.round); }
  const px=v=>{ const m=(v||'').match(/^([\d.]+)(px|em)$/); return m?(m[2]==='em'?m[1]*s.fz:+m[1]):0; };
  s.w=px(g('width'))||px(g('min-width')); s.h=px(g('height')); s.mw=px(g('max-width'));
  const gap=g('gap')||g('column-gap'); if(gap) s.gap=px(gap.split(/\s+/).pop())||px(gap.split(/\s+/)[0]);
  if(/^flex|inline-flex/.test(s.d)){ s.dir=/column/.test(g('flex-direction')||'')?'v':'h'; s.wrap=/^wrap/.test(g('flex-wrap')||''); s.jc=g('justify-content')||''; }
  if(/grid/.test(s.d)) s.cols=g('grid-template-columns')||'';
  const fl=g('flex')||g('flex-grow'); if(fl&&/^[1-9]/.test(fl)) s.grow=1;
  if(/^auto/.test(g('margin-left')||'')) s.ml=1;
  const gc=g('grid-column'); if(gc&&/-1|span\s*[2-9]/.test(gc)) s.span=1;   // a grid item across the whole row
  if(/underline/.test(g('text-decoration')||'')) s.ul=1;
  STY_MEMO.set(sig,s); if(STY_MEMO.size>6000) STY_MEMO.clear();
  return s;
}
function splitDecl(s){ const out=[]; let d=0, cur=''; for(const c of s){ if(c==='(') d++; else if(c===')') d--; if(c===';'&&!d){ out.push(cur); cur=''; } else cur+=c; } out.push(cur); return out; }
const ROOT_STY={key:'',vars:Object.create(null),color:colr(CSSX.vars['--bone'])||'#e8dec6ff',fz:15,fw:400,fi:false,fd:'',caps:'',ta:''};
// ---------- a whole page as a tree the client lays out: boxes (rows, columns, grids, framed windows) around lines of
// styled text, buttons, choices, fields and bars. Text is translated one piece at a time, as trDom does in the browser.
const SG_MEMO=new Map();
function sgIcon(k,col){   // a stat glyph (heart, sword, crit star...) in its colour, as a standalone SVG
  const key=k+col; if(SG_MEMO.has(key)) return SG_MEMO.get(key);
  const P=typeof SG_PATH!=='undefined'&&SG_PATH[k]; let id='';
  if(P){ const C=col.slice(0,7);
    const body=P.replace(/\sclass="k"/g,' fill="none" stroke="#0a0806" stroke-opacity=".62" stroke-width=".7" stroke-linecap="round"').replace(/\sclass="d"/g,' fill="#0a0806" fill-opacity=".75"')
      .replace(/\sclass="o"/g,' fill="none" stroke="'+C+'" stroke-width="1.25" stroke-linecap="round" stroke-linejoin="round"').replace(/currentColor/g,C);
    const svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10" width="40" height="40" fill="'+C+'">'+body+'</svg>';
    if(!PIC_ID.has(svg)){ PIC_ID.set(svg,'i'+PIC_SVG.length); PIC_SVG.push(svg); } id=PIC_ID.get(svg); }
  SG_MEMO.set(key,id); return id; }
const attrs=at=>{ const o={}; at.replace(/([\w:-]+)(?:\s*=\s*"([^"]*)"|\s*=\s*'([^']*)')?/g,(_,k,v,w)=>{ o[k.toLowerCase()]=v!=null?v:w!=null?w:''; return ''; }); return o; };
const decode=s=>s.replace(/&#(\d+);/g,(_,n)=>String.fromCharCode(+n)).replace(/&[a-z]+;|&#39;/g,e=>ENT[e]||' ');
const INLINE_TAG={span:1,b:1,strong:1,i:1,em:1,a:1,small:1,code:1,abbr:1,sup:1,sub:1,u:1,s:1,q:1,time:1,mark:1,kbd:1,label:0};
// the page sits in <body><div id="app">, as in the browser, so rules that name them apply
const BODY_EL={tag:'body',cls:[],at:{},up:null}, APP_EL={tag:'div',cls:[],at:{id:'app'},up:BODY_EL};
let APP_STY=null; const appSty=()=>APP_STY||(APP_STY=styleOf(APP_EL,styleOf(BODY_EL,ROOT_STY)));
// the same HTML draws the same tree (the rail and a page often stay as they were): the last few are kept
const VIEW_MEMO=new Map();
function view(html){
  const key=VIEW.lang+'|'+String(html||''), hit=VIEW_MEMO.get(key); if(hit) return hit;
  const out=view0(html); VIEW_MEMO.set(key,out); if(VIEW_MEMO.size>8) for(const k of VIEW_MEMO.keys()){ VIEW_MEMO.delete(k); break; }
  return out; }
function view0(html){
  html=markIcons(String(html||''));
  const root={t:'box',L:'v',kids:[]};
  const top={el:APP_EL,st:appSty(),box:root,runs:[],skip:0};
  const stack=[top]; let ctl=null;
  const cur=()=>{ for(let i=stack.length-1;i>=0;i--) if(stack[i].box) return stack[i]; return top; };
  const runOf=(st,s)=>{ const r={s}; r.c=st.color; r.z=Math.round(st.fz*10)/10; if(st.fw>=600) r.b=1; if(st.fi) r.i=1; if(st.fd) r.f=st.fd; if(st.caps) r.u=st.caps; if(st.op) r.o=st.op; if(st.ul) r.l=1; return r; };
  const sameRun=(a,b)=>a&&!a.ic&&!b.ic&&!a.bg&&!b.bg&&a.c===b.c&&a.z===b.z&&a.b===b.b&&a.i===b.i&&a.f===b.f&&a.u===b.u&&a.o===b.o&&a.l===b.l;
  const addRun=(F,r)=>{ const L=F.runs, p=L[L.length-1]; if(sameRun(p,r)) p.s+=r.s; else L.push(r); };
  const flush=F=>{ const L=F.runs; F.runs=[]; while(L.length&&!L[0].ic&&!L[0].s.trim()) L.shift(); while(L.length&&!L[L.length-1].ic&&!L[L.length-1].s.trim()) L.pop();
    if(!L.length) return; if(!L[0].ic) L[0].s=L[0].s.replace(/^\s+/,''); const z=L[L.length-1]; if(!z.ic) z.s=z.s.replace(/\s+$/,'');
    const text=L.map(r=>r.s||'').join('').replace(/\s+/g,' ').trim();
    const b={t:F.head?'h':'p',text,r:L}; if(F.head) b.lv=F.head; if(F.orn) b.orn=1; if(F.st.ta) b.ta=F.st.ta;
    if(!F.head){ const ic=L.find(r=>r.ic); if(ic) b.icon=ic.ic; }
    F.box.kids.push(b); };
  const push=(node)=>{ const F=cur(); flush(F); F.box.kids.push(node); };
  const re=/<!--[\s\S]*?-->|<(\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)/g; let m;
  while((m=re.exec(html))){
    const F0=stack[stack.length-1];
    if(m[4]!=null){ if(F0.skip) continue; let raw=decode(m[4]).replace(/\s+/g,' '); if(!raw) continue;
      const core=raw.trim(); let s=core?(VIEW.lang==='tr'&&/[A-Za-z]/.test(core)?trText(core):core):'';
      s=(/^\s/.test(raw)?' ':'')+s+(core&&/\s$/.test(raw)?' ':'');
      if(ctl){ ctl.text+=s; continue; }
      const F=cur(); const r=runOf(F0.st,s); if(F0.chip) r.bg=F0.chip; addRun(F,r); continue; }
    if(!m[2]) continue;
    const close=!!m[1], tag=m[2].toLowerCase(), at=m[3]||'';
    if(!close){
      const A=attrs(at), cls=(A.class||'').split(/\s+/).filter(Boolean);
      if(F0.skip){ if(!VOID[tag]&&tag!=='lotdicon'&&!/\/\s*$/.test(at)) stack.push({el:null,st:F0.st,skip:1,tag}); continue; }
      const el={tag:tag==='lotdicon'?'span':tag,cls,at:A,up:F0.el};
      if(tag==='lotdicon'){   // a painted icon or a stat glyph
        let st=styleOf(el,F0.st); if(st.d==='none') continue;
        let ic;
        if(A.sg!=null){ const id=sgIcon(A.sg,st.color||'#9a8f81ff'); if(!id) continue; ic={k:id,g:1}; }
        else if(A.raw!=null){ const C=(st.color||'#e8dec6ff').slice(0,7); let svg=(RAW_SVG[+A.raw]||'').replace(/currentColor/g,C).replace(/\s(class|aria-hidden|role)="[^"]*"/g,'');
          if(!/xmlns=/.test(svg)) svg=svg.replace('<svg','<svg xmlns="http://www.w3.org/2000/svg"'); if(!/\sfill="/.test(svg.slice(0,svg.indexOf('>')))) svg=svg.replace('<svg','<svg fill="'+C+'"');
          svg=svg.replace(/(<svg[^>]*?)\swidth="[^"]*"/,'$1').replace(/(<svg[^>]*?)\sheight="[^"]*"/,'$1').replace('<svg','<svg width="48" height="48"');
          if(!PIC_ID.has(svg)){ PIC_ID.set(svg,'i'+PIC_SVG.length); PIC_SVG.push(svg); } ic={k:PIC_ID.get(svg),g:1}; if(+A.w) st={...st,w:+A.w}; }
        else ic={k:A.k,tier:A.tier||'',rank:A.rank||''};
        const sz=Math.round(st.w||st.h||(A.sg!=null||A.raw!=null?st.fz*1.05:Math.max(28,st.fz*2)));
        if(ctl&&ctl.t==='btn'){ ctl.icon=ctl.icon||ic; continue; }
        ic.z=sz; addRun(cur(),{s:'',ic}); continue; }
      if(tag==='br'){ if(!ctl) addRun(cur(),runOf(F0.st,'\n')); continue; }
      if(tag==='hr'){ if(!ctl) push({t:'hr'}); continue; }
      if((tag==='input'||tag==='textarea')&&!ctl){ const id=A.id, ty=A.type||'text';
        if(id&&!/file|hidden|checkbox|radio/.test(ty)&&A.readonly==null) push({t:'input',id,value:A.value||'',ph:tx(A.placeholder||A['aria-label']||''),max:+(A.maxlength||0)}); continue; }
      if(VOID[tag]||/\/\s*$/.test(at)) continue;
      const st=styleOf(el,F0.st);
      const F={el,st,tag,skip:0};
      if(SKIP[tag]||A['aria-hidden']==='true'||cls.includes('sr-only')||cls.includes('vh')||st.d==='none'){ F.skip=1; stack.push(F); continue; }
      if(ctl){ stack.push(F); if(ctl.t==='btn'&&!/^(b|i|em|strong|u|small)$/.test(tag)&&ctl.text&&!/\s$/.test(ctl.text)) ctl.text+=' '; if(ctl.t==='sel'&&tag==='option') ctl.opts.push({v:A.value!=null?plain(A.value):'',text:'',on:A.selected!=null}); continue; }
      const a=A['data-a'];
      if(a&&ACTIONS[a]&&(tag==='button'||A.role==='button')){
        flush(cur()); ctl={t:'btn',a,k:A['data-k']!=null?plain(A['data-k']):null,text:'',on:A.disabled==null,tip:tx(A.title||A['data-h']||''),
          sel:A['aria-pressed']==='true'||A['aria-selected']==='true'||cls.includes('primary')&&A.role==='tab',tab:A.role==='tab'};
        const k=[]; if(cls.includes('primary')) k.push('primary'); if(cls.includes('linkbtn')||cls.includes('link')) k.push('link'); if(cls.includes('small')||cls.includes('chip-btn')) k.push('small'); if(cls.includes('tab')) k.push('tab'); if(cls.includes('danger')||cls.includes('bad')) k.push('danger');
        if(k.length) ctl.k2=k; ctl.c=st.color; ctl.z=Math.round(st.fz); if(st.bg) ctl.bg=st.bg; if(st.bd) ctl.bd=st.bd; if(st.grow||/100%/.test(A.style||'')) ctl.grow=1; if(st.span) ctl.span=1;
        F.ctl=1; stack.push(F); continue; }
      if(tag==='select'&&a&&ACTIONS[a]){ flush(cur()); ctl={t:'sel',a,opts:[],text:'',label:tx(A['aria-label']||'')}; F.ctl=1; stack.push(F); continue; }
      // a bar's fill: the width is the value, its own colour the fill's
      if(tag==='i'&&cls.includes('fill')){ const w=((A.style||'').match(/width:\s*([\d.]+)%/)||[])[1];
        if(w!=null){ const bar=F0.st; push({t:'bar',v:+w,k:(cls[1]||''),c:st.bg||'#8fd46aff',h:Math.max(3,Math.min(14,bar.h||st.h||6)),bg:bar.bg||null}); F.skip=1; stack.push(F); continue; } }
      const item=!!F0.box&&/flex|grid/.test(F0.st.d||'');   // a flex or grid item is a block, whatever its tag
      const inline=!item&&(INLINE_TAG[tag]&&!/^(block|flex|grid|list-item|table)/.test(st.d)||/^inline/.test(st.d)&&tag!=='div'&&tag!=='li'&&tag!=='section');
      const head=/^h[1-5]$/.test(tag)?+tag[1]:cls.some(c=>/^(win-h|group-h|rub|sect-h|card-h)$/.test(c))?3:0;
      if(!inline||head){
        const P=cur(); flush(P);
        const b={t:'box',kids:[]};
        if(/flex/.test(st.d)) b.L=st.dir==='v'?'v':st.wrap?'w':'h';
        else if(/grid/.test(st.d)){ const c=st.cols||''; const am=c.match(/repeat\(\s*auto-(?:fill|fit)\s*,\s*minmax\(\s*([\d.]+)px/); if(am){ b.L='g'; b.minw=+am[1]; }
          else { const rp=c.match(/^repeat\(\s*(\d+)\s*,/); const tr=rp?Array(+rp[1]).fill('f'):splitTop2(c).map(x=>/fr|minmax\([^,]*,\s*[\d.]*fr/.test(x)?'f':/^[\d.]+px$/.test(x)?+parseFloat(x):'a');
            if(tr.length>1){ b.L='g'; b.tr=tr; } else b.L='v'; } }
        else if(tag==='tr') b.L='h';
        else b.L='v';
        if(/^inline/.test(st.d)) b.inl=1;
        if(st.gap) b.gap=Math.round(st.gap);
        if(st.bg&&parseInt(st.bg.slice(7),16)>8) b.bg=st.bg;
        if(st.bd){ b.bd=st.bd; b.bw=st.bw; const l=st.bdc&&st.bdc[3]; if(l&&l!==st.bd&&st.bw[3]>=2) b.bdl=l; }
        if(st.rad&&(b.bg||b.bd)) b.rad=Math.min(14,st.rad);
        if(st.pad&&(b.bg||b.bd)) b.pad=st.pad;
        if(st.grow) b.grow=1; if(st.ml) b.ml=1; if(/space-between|flex-end|end/.test(st.jc||'')) b.jc=/between/.test(st.jc)?'b':'e'; if(/center/.test(st.jc||'')) b.jc='c';
        if(st.w&&st.w<400) b.w=Math.round(st.w); if(st.mw&&st.mw<900) b.mw=Math.round(st.mw);
        if(st.op) b.o=st.op; if(st.span) b.span=1;
        const tip=A['data-h']||(A.title&&tag!=='details'?A.title:''); if(tip) b.tip=tx(tip);
        if(tag==='details'){ b.fold=1; if(A.open!=null) b.open=1; }
        if(tag==='summary') b.sum=1;
        if(cls.length) b.cls=cls.slice(0,3).join(' ');
        P.box.kids.push(b); F.box=b; F.runs=[]; if(head){ F.head=head; if(cls.includes('win-h')||tag==='h2') F.orn=1; }
      } else if(st.bg&&parseInt(st.bg.slice(7),16)>16||st.bd&&/^inline/.test(st.d)) F.chip=st.bg||'#00000000';
      else if(F0.chip) F.chip=F0.chip;
      stack.push(F);
    } else {
      let i=stack.length-1; while(i>0&&stack[i].tag!==tag) i--; if(i<=0) continue;
      while(stack.length>i){ const F=stack.pop();
        if(F.ctl&&ctl){ if(ctl.t==='btn'){ ctl.label=ctl.text.replace(/\s+/g,' ').trim()||ctl.tip||(ctl.icon?'':ctl.a); delete ctl.text; if(ctl.label||ctl.icon) push(ctl); } else { delete ctl.text; push(ctl); } ctl=null; }
        else if(ctl&&ctl.t==='sel'&&F.tag==='option'&&ctl.opts.length){ const o=ctl.opts[ctl.opts.length-1]; o.text=ctl.text.replace(/\s+/g,' ').trim(); ctl.text=''; }
        else if(F.box){ flush(F); tidy(F.box); } }
    }
  }
  flush(top); tidy(root);
  return root.kids;
}
function splitTop2(s){ const out=[]; let d=0, cur=''; for(const c of s.trim()){ if(c==='(') d++; else if(c===')') d--; if(/\s/.test(c)&&!d){ if(cur) out.push(cur); cur=''; } else cur+=c; } if(cur) out.push(cur); return out; }
// boxes with nothing in them go; a plain box around one thing is that thing
function tidy(b){
  b.kids=b.kids.filter(k=>k.t!=='box'||k.kids.length||k.bg&&k.h);
  for(let i=0;i<b.kids.length;i++){ const k=b.kids[i];
    if(k.t==='box'&&k.kids.length===1&&!k.bg&&!k.bd&&!k.tip&&!k.fold&&!k.sum&&!k.w&&!k.ml){ const c=k.kids[0]; if(k.grow&&c.t==='box') c.grow=1; b.kids[i]=c; } }
}
function page(){
  if(S.mode==='battle') return [];
  if(S.mode!=='town') return view(mainHTML());
  return view(townHTML());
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
const PIC_ID=new Map(), PIC_SVG=[], RAW_ID=new Map(), RAW_SVG=[];
function markIcons(html){
  let out='', i=0;
  for(;;){
    const a1=html.indexOf('<span class="ico ',i), a2=html.indexOf('<span class="sg sg-',i), a3=html.indexOf('<svg class="',i);
    const at=[a1,a2,a3].filter(x=>x>=0).reduce((a,b)=>Math.min(a,b),Infinity); if(at===Infinity){ out+=html.slice(i); break; }
    if(at===a3){   // a small inline drawing (the coin, a mark): kept as a picture, drawn in its text's colour
      const end=html.indexOf('</svg>',at); if(end<0){ out+=html.slice(i); break; }
      const svg=html.slice(at,end+6), cls=(svg.match(/^<svg class="([^"]*)"/)||[])[1]||'';
      out+=html.slice(i,at);
      if(svg.length<3000&&/viewBox=/.test(svg)&&!/<use\b|url\(#|<svg[\s\S]*<svg/.test(svg.slice(4))){
        if(!RAW_ID.has(svg)){ RAW_ID.set(svg,RAW_SVG.length); RAW_SVG.push(svg); }
        out+='<lotdicon raw="'+RAW_ID.get(svg)+'" class="'+cls+'" w="'+((svg.match(/\swidth="([\d.]+)"/)||[])[1]||'')+'">';
      }
      i=end+6; continue; }
    out+=html.slice(i,at);
    let d=0, j=at; const re=/<(\/?)span\b[^>]*>/g; re.lastIndex=at; let m;   // the span's balanced end
    while((m=re.exec(html))){ d+=m[1]?-1:1; if(d===0){ j=re.lastIndex; break; } }
    if(d!==0){ out+=html.slice(at); break; }
    const span=html.slice(at,j), cls=(span.match(/^<span class="([^"]*)"/)||[])[1]||'';
    if(at===a2){ const k=(cls.match(/\bsg-(\w+)/)||[])[1]; out+=k&&typeof SG_PATH!=='undefined'&&SG_PATH[k]?'<lotdicon sg="'+k+'" class="'+cls+'">':span; i=j; continue; }
    const svg=cleanIco(span); let id='';
    if(svg){ if(!PIC_ID.has(svg)){ PIC_ID.set(svg,'i'+PIC_SVG.length); PIC_SVG.push(svg); } id=PIC_ID.get(svg); }
    const tier=(cls.match(/\bt(\d)\b/)||[])[1], rank=(cls.match(/\br(\d)\b/)||[])[1];
    out+=id?'<lotdicon k="'+id+'" tier="'+(tier==null?'':tier)+'" rank="'+(rank==null?'':rank)+'" class="'+cls+'">':'';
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
const rail=()=>S.mode==='town'?view([goalsHTML(),statusHTML()].filter(Boolean).join('')):[];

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
  seed:c=>{ let x=(c.n>>>0)||1; Math.random=()=>{ x=(Math.imul(x,1664525)+1013904223)>>>0; return x/4294967296; };
    if(c.t!=null){ const t=+c.t; Date.now=()=>t; } return {}; },   // t: a fixed clock, so saves and their times match too   // tests: the same dice in every engine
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
// render() draws the page for the browser; here state() draws it for Godot. So the bridge's render() does only what
// render() does besides drawing (ui-input.js): moments, the scroll key, sound and scene cues, the save.
render=function(){
  document.body.classList.toggle('hell', S.mode==='town'?ui.tab==='tower':!!(S.run&&S.run.tw));
  document.body.classList.toggle('fight', S.mode!=='town');
  MOMENTS.length=0;
  if(ui.title){ try{ scene(); }catch(e){} try{ music(); }catch(e){} return; }
  ui.scr=S.mode+'|'+(S.mode==='town'?ui.tab:(S.run?(S.run.tw||'g')+':'+S.run.room:''));
  ui.goto=null; if(ui.shake&&!VIEW.calm) ui.shake=false;
  try{ bossBg(); }catch(e){} try{ scene(); }catch(e){} try{ srAnnounce(); }catch(e){}
  try{ music(); }catch(e){} try{ fxSync(); }catch(e){}
  save();
};
window.__bridge={handle(cmd){
  TL.length=0;
  const f=CMDS[cmd&&cmd.cmd]; if(!f) return {ok:false,error:'Unknown command '+(cmd&&cmd.cmd)};
  try{ const data=f(cmd)||{}; return {ok:true,data,events:TL.map(e=>e.t==='log'?{t:'log',m:tx(e.m),c:e.c}:e),state:state()}; }
  catch(e){ return {ok:false,error:String(e&&e.message||e),events:TL.slice(),state:S?state():null}; }
}};
})();
