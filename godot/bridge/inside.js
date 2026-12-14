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

// ---------- the buttons of a screen, read from the page's own HTML
const ENT={'&amp;':'&','&lt;':'<','&gt;':'>','&quot;':'"','&#39;':"'",'&middot;':'·','&rarr;':'→','&larr;':'←','&times;':'×','&minus;':'−','&hellip;':'…','&nbsp;':' ','&mdash;':'—','&ndash;':'–'};
const plain=h=>String(h||'').replace(/<kbd>[\s\S]*?<\/kbd>/g,'').replace(/<[^>]*>/g,' ').replace(/&#(\d+);/g,(_,n)=>String.fromCharCode(+n)).replace(/&[a-z]+;|&#39;/g,e=>ENT[e]||' ').replace(/\s+/g,' ').trim();
const attr=(s,n)=>{ const m=s.match(new RegExp('\\s'+n+'="([^"]*)"')); return m?plain(m[1]):null; };
function buttons(html){
  const out=[], re=/<(button|[a-z]+)\b([^>]*\bdata-a="[^"]*"[^>]*)>([\s\S]*?)<\/\1>/g; let m;
  while((m=re.exec(html))){
    const at=m[2]; if(m[1]!=='button'&&!/role="button"/.test(at)) continue;
    const a=attr(at,'data-a'); if(!a||!ACTIONS[a]) continue;
    out.push({a,k:attr(at,'data-k'),label:plain(m[3])||attr(at,'aria-label')||a,on:!/\sdisabled(\s|=|$)/.test(at),tip:attr(at,'title')||''});
  }
  return out;
}

// ---------- the state the client draws
const n=v=>typeof v==='number'&&isFinite(v)?v:0;
const stList=u=>Object.keys(u.st||{}).concat(Object.keys(u.dots||{}));
function unit(u,side){
  const P=u.id==='p';
  const o={key:fxKey(u),side,name:P?'You':(u.nick||u.name),kind:P?'Necromancer':(u.kind||u.base||u.name),role:P?'hero':u.role,
    rank:u.rankI|0,lvl:P?S.player.lvl:u.lvl|0,hp:Math.max(0,n(u.hp)),max:P?pMax():n(u.maxHp),row:rowOf(u),
    boss:!!u.boss,elite:!!u.elite,st:stList(u),shield:P?n(S.player.shield):n(u.ward||0)};
  if(P){ o.mana=n(S.player.mana); o.maxMana=pMana(); }
  return o;
}
function foeUnit(e){
  const o=unit(e,'foe'), it=intentInfo(e);
  o.intent=it?{k:it.k,txt:plain(it.txt),tip:plain(it.tip||'')}:null; o.aim=e.it&&e.it.t!=null?String(e.it.t):null;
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
  if(S.mode==='town'){ o.gates=gates(); return o; }
  const h=mainHTML();
  o.buttons=buttons(h).filter(b=>b.a!=='target'); o.text=plain(h).slice(0,1600);
  if(r){
    o.run={di:r.di|0,gate:r.tw?'Hell Tower':r.siege?'Siege':(DUNGEONS[r.di]||{}).name||'',room:r.room|0,rooms:r.rooms|0,turn:r.turn|0,kind:r.roomKind||'fight',
      tower:r.tw|0,boss:!!(r.enemies&&r.enemies.some(e=>e.boss)),log:(r.log||[]).map(x=>({m:plain(x.m),c:x.c||''}))};
    o.foes=(r.enemies||[]).map(foeUnit); o.target=r.target!=null?String(r.target):null;
    o.fx={}; for(const k in (r.fx||{})) o.fx[k]={d:n(r.fx[k].d),h:n(r.fx[k].h),ty:r.fx[k].ty||null,w:r.fx[k].w||null};
    if(S.mode==='raise') o.corpses=(r.corpses||[]).map(c=>({id:c.id,name:c.name,base:c.base,role:c.role,rank:c.rankI|0,lvl:c.lvl|0,boss:!!c.boss,elite:!!c.elite,tried:!!c.tried,result:c.result||null,chance:raiseChance(c)}));
  }
  return o;
}

// ---------- commands
function adopt(g){ ui.title=false; for(const k in ui) if(k!=='confirm') delete ui[k]; ui.confirm=null; ui.tab='gates'; return adoptSave(g); }
const CMDS={
  hello:()=>({engine:'Ledger of the Dead (web rules)',gates:DUNGEONS.length,saveKey:SAVE_KEY}),
  state:()=>({}),
  new_game:()=>{ newGame(); ui.title=false; return {}; },
  load_json:c=>{ const g=typeof c.save==='string'?JSON.parse(c.save):c.save; if(!adopt(g)) throw new Error('That save could not be read.'); return {}; },
  load_code:c=>{ ui.title=false; if(!importCode(c.code)) throw new Error('That save code could not be read.'); return {}; },
  export:()=>({save:JSON.stringify(S),code:exportCode()}),
  press:c=>{ const f=ACTIONS[c.a]; if(!f) throw new Error('No such action: '+c.a); f(c.k==null?undefined:String(c.k)); settled(); return {}; },
};
window.__bridge={handle(cmd){
  TL.length=0;
  const f=CMDS[cmd&&cmd.cmd]; if(!f) return {ok:false,error:'Unknown command '+(cmd&&cmd.cmd)};
  try{ const data=f(cmd)||{}; return {ok:true,data,events:TL.slice(),state:state()}; }
  catch(e){ return {ok:false,error:String(e&&e.message||e),events:TL.slice(),state:S?state():null}; }
}};
})();
