/* Ledger of the Dead: test helpers, the rules check (invariants) and the runner. The tests themselves live in
 * tests/groups/, one file per system, listed in FILES below in the order they run.
 *
 * Node (recommended):   node tests/run-tests.js            (or: node tests/run-tests.js market   to run matching tests)
 * Browser:              with the game open on http://localhost:5173, load this file with a script tag, then
 *                       await LOTD_TESTS.load(); LOTD_TESTS.run()   Your game and saves are backed up and put back afterwards.
 * Adding tests:         put them in the group file for that system (or a new file added to FILES); small checks of one
 *                       feature go in one test as steps([label,fn],...), each step from a fresh game. Group files
 *                       get every helper from window.LOTD_T; a helper used by several groups belongs in this file.
 *
 * Each test starts from a fresh level-1 game with a seeded random number generator, so results are repeatable.
 * Group names come before the colon in each test name.
 */
(function(){
const TESTS=[];
const test=(name,fn)=>TESTS.push({name,fn});
const NODE=!!window.__listeners;
ui.title=false;   // R17: the title screen is for people opening the page, not for tests

// ---------- assertions
const fmt=v=>{ try{ return JSON.stringify(v); }catch(e){ return String(v); } };
function ok(c,msg){ if(!c) throw new Error(msg||'expected true'); }
function eq(a,b,msg){ if(a!==b) throw new Error((msg?msg+': ':'')+'expected '+fmt(b)+', got '+fmt(a)); }
function near(a,b,tol,msg){ if(!(Math.abs(a-b)<=tol)) throw new Error((msg?msg+': ':'')+'expected '+b+' ±'+tol+', got '+a); }
function finite(v,msg){ if(typeof v!=='number'||!isFinite(v)) throw new Error((msg||'value')+' is not a finite number: '+v); }
const BAD_TEXT=/undefined|\bNaN\b|\[object Object\]|Infinity/;
function cleanHTML(h,where){ const m=h.match(BAD_TEXT); if(m){ const i=h.indexOf(m[0]); throw new Error((where||'page')+' shows "'+m[0]+'": …'+h.slice(Math.max(0,i-80),i+40).replace(/\s+/g,' ')+'…'); } }

// ---------- randomness
function mulberry32(a){ return function(){ a|=0; a=a+0x6D2B79F5|0; let t=Math.imul(a^a>>>15,1|a); t=t+Math.imul(t^t>>>7,61|t)^t; return ((t^t>>>14)>>>0)/4294967296; }; }
const seed=n=>{ Math.random=mulberry32(n); };
const fix=v=>{ Math.random=()=>v; };
const seq=(list,after)=>{ let i=0; Math.random=()=>i<list.length?list[i++]:(after==null?.5:after); };
const H=b=>Math.max(1,Math.round(b*(.85+.5*.3)));   // what hit(b) returns while Math.random is fixed at .5

// ---------- state helpers
function fresh(lvl){ newGame(); S.firstRaise=0; S.notices=[]; for(const k in ui) delete ui[k]; ui.confirm=null; ui.tab='gates'; S.omen={day:S.day,id:null}; if(lvl&&lvl>1) setLvl(lvl); return S; }   // firstRaise=0: tests start past the sure first raise (the first-raise tests in tests/groups/guidance.js cover it)
function setLvl(l){ S.player.lvl=l; S.player.hp=pMax(); S.player.mana=pMana(); }
function foe(o){ const e=Object.assign({id:'e'+(++S.uid),name:'Test Foe',base:'Tunnel Rat',role:'vanguard',rankI:0,lvl:1,hf:1,af:1,boss:false,elite:false,maxHp:1000,hp:1000,atk:1,dead:false},o); if(o&&o.hp!=null&&o.maxHp==null) e.maxHp=o.hp; return e; }
function arena(list,di){ di=di||0; S.mode='town'; S.run=null; if(S.player.lvl<RK[di].unlock) setLvl(RK[di].unlock); S.watches=WATCHES; startRun(di); const r=S.run; r.enemies=list; r.target=list[0].id; r.log=[]; return r; }
function mkMinion(o){
  const m=Object.assign({uid:++S.uid,armed:false,eq:null,nick:'Mn'+S.uid,name:'Tunnel Rat',kind:'Tunnel Rat',role:'striker',rankI:0,lvl:1,xp:0,boss:false,elite:false,hf:1,af:1,hp:1,maxHp:null,atk:0,lvl0:null,stage:0,traits:[]},o);
  if(m.lvl0==null) m.lvl0=m.lvl; syncMinion(m); m.hp=m.maxHp; S.army.push(m); return m;
}
function corpse(o){ return Object.assign({id:'c'+(++S.uid),armed:false,name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:1,hf:.85,af:1.1,boss:false,elite:false,tried:false,result:null,minion:null},o); }
function raiseScene(list,lvl){ arena([foe()],0); if(lvl) setLvl(lvl); S.mode='raise'; S.run.corpses=list; S.run.lastXp=0; return S.run; }
const wear=id=>{ S.equip[ITEM[id].slot]={u:++S.uid,id}; };
const give=id=>{ const it={u:++S.uid,id}; S.inv.push(it); return it; };
const canon=o=>JSON.stringify(o,(k,v)=>v&&typeof v==='object'&&!Array.isArray(v)?Object.keys(v).sort().reduce((a,x)=>(a[x]=v[x],a),{}):v);
function firstDiff(a,b,p){ p=p||''; if(canon(a)===canon(b)) return null;
  if(!a||!b||typeof a!=='object'||typeof b!=='object') return p+': '+fmt(a)+' vs '+fmt(b);
  for(const k of new Set(Object.keys(a).concat(Object.keys(b)))){ const d=firstDiff(a[k],b[k],p+'.'+k); if(d) return d; } return p; }
function renderAll(where){ render(); cleanHTML(app.innerHTML,where); return app.innerHTML.replace(/·/g,'&middot;').replace(/→/g,'&rarr;').replace(/−/g,'&minus;'); }   // a real browser turns entities into characters; tests match the entity form
const TABS=['gates','vmap','tower','rift','trial','war','army','charms','fuse','workshop','garden','town','market','bm','pit','crypt','library','pantheon','skills','gear','hforge','brew','scars','purse','lore','mem','titles','rec','hist','bes','codex','help','settings'];   /* R40: every page of the five homes */
function richState(){
  fresh(30); const P=S.player; P.sp=4; P.pts=2; SKILLS.forEach(s=>P.skills[s.id]=3);
  S.gold=99999; S.belt={hp:3,mp:3}; S.bagLv=BAG_COST.length; S.salts=SALT_MAX; S.ngp=2; S.day=40;
  Object.keys(ITEM).forEach(id=>give(id));
  wear('w11'); wear('w12'); wear('w10');
  Object.keys(TROPHY).forEach(k=>S.trophies[k]=2);
  allNames().forEach(n=>S.kills[n]=KNOW_AT+1);
  S.tower.best=120; TW_UNIQ.forEach((u,i)=>S.tower.got['w'+(i+1)]=true);
  checkTitles(); TITLES.forEach(t=>S.ti.got[t.id]=1); S.ti.sel='d_all'; S.ti.clr={0:1,1:1,2:1,3:1,4:1,5:1};
  mkMinion({name:'Warren Bandit',kind:'Warren Bandit',armed:true,eq:{weapon:{u:++S.uid,id:'2-wa'},armor:{u:++S.uid,id:'2-aa'},relic:{u:++S.uid,id:'2-ta'}},traits:['thick']});
  mkMinion({name:'The Rat King',kind:'The Rat King',role:'reaper',boss:true,traits:['vicious','leech'],lvl:20,lvl0:10,stage:2});
  mkMinion({name:'Imp',kind:'Imp',tw:30,rankI:3,lvl:20,traits:['gravebound'],stage:1});
  mkMinion({name:'Ashen Drowned Priest',kind:'Drowned Priest',role:'mender',rankI:1,elite:true,lvl:12,traits:['stalwart','frenzied']});
  S.inv.forEach((it,i)=>{ if(!ITEM[it.id].uq&&i%2) it.ro=rollItem(it.id,true); });
  S.hist=[]; for(let i=0;i<25;i++){ const r={di:i%6,tw:i%5===0?10+i:0,tw0:i%5===0?10:0,won:3,kills:9,gained:400,goldTot:120,items:2,raised:1,mod:i%3?null:'drought',cleared:i%2===0}; S.mode='town'; recordRun(S,r,['cleared','fell','fled','left'][i%4]); }
  S.mod={day:S.day,gi:2,id:'horde'};
  S.notices=[{m:'A notice.',c:'info'},{m:'A bad one.',c:'bad'}];
  return S;
}
function invariants(where){
  const P=S.player, w=' ('+where+')';
  ok(['town','battle','raise','defeat','siege'].includes(S.mode),'unknown mode '+S.mode+w);
  finite(P.hp,'player hp'+w); finite(P.mana,'player mana'+w); finite(P.xp,'xp'+w); finite(S.gold,'gold'+w); finite(P.shield,'shield'+w);
  ok(P.hp<=pMax(),'player hp '+P.hp+' above max '+pMax()+w); ok(P.mana>=0&&P.mana<=pMana(),'mana '+P.mana+' outside 0..'+pMana()+w);
  ok(S.gold>=0,'gold below zero'+w); ok(Number.isInteger(S.gold),'gold '+S.gold+' not a whole number'+w); ok(S.watches>=0&&S.watches<=WATCHES,'watches '+S.watches+w); ok(P.xp>=0&&P.xp<need(P.lvl),'xp '+P.xp+' not rolled into a level'+w);
  ok(armyUsed()<=ARMY_CAP+bl('crypt'),'army larger than its cap'+w); finite(S.dust||0,'dust'+w); ok((S.dust||0)>=0,'dust below zero'+w);
  const own=S.army.concat(S.reserve||[],S.waiting||[]);   // the Reserve and the gate are checked like the army
  ok((S.reserve||[]).every(m=>!S.army.includes(m))&&(S.waiting||[]).every(m=>!S.army.includes(m)&&!(S.reserve||[]).includes(m)),'a minion in two lists'+w);
  for(const m of own){ finite(m.hp,'minion hp'+w); finite(m.maxHp,'minion maxHp'+w); finite(m.atk,'minion atk'+w); ok(m.hp<=m.maxHp,m.nick+' hp above max'+w); ok(m.lvl<=Math.max(P.lvl+2,m.lvl0),m.nick+' grew past the level cap'+w);
    const c=JSON.parse(JSON.stringify(m)); syncMinion(c); ok(c.maxHp===m.maxHp&&c.atk===m.atk,m.nick+' has stale stats ('+m.maxHp+'/'+m.atk+', should be '+c.maxHp+'/'+c.atk+')'+w); }
  const seen=new Set(), all=S.inv.concat(Object.values(S.equip).filter(Boolean)); own.forEach(m=>m.eq&&Object.values(m.eq).forEach(x=>x&&all.push(x)));
  for(const it of all){ ok(ITEM[it.id],'unknown item '+it.id+w); ok(!seen.has(it.u),'two items share id '+it.u+w); seen.add(it.u); ok(it.u<=S.uid,'item id above S.uid'+w); }
  for(const k in S.trophies) ok(TROPHY[k]&&S.trophies[k]>0,'bad trophy entry '+k+w);
  for(const k of DRINK_IDS) ok((S.belt[k]||0)>=0&&(S.belt[k]||0)<=BELT_CAP,'belt '+k+' = '+S.belt[k]+w);
  if(S.run) for(const e of S.run.enemies){ finite(e.hp,'foe hp'+w); finite(e.atk,'foe atk'+w); ok(e.hp>=0&&e.hp<=e.maxHp,e.name+' hp '+e.hp+'/'+e.maxHp+w); }
  if(S.mode==='town'||S.mode==='siege') ok(!S.run,'a run is left over in '+S.mode+w); else ok(S.run,'no run outside town'+w);
  const g=S.siege||{}; ok(g.next>=0&&Number.isInteger(g.next),'siege day '+g.next+w); ok(g.dmg==null||(BUILD[g.dmg]&&blRaw(g.dmg)>0),'a damaged building that is not built: '+g.dmg+w);   // sieges
  if(S.mode==='siege') ok(g.pending&&siegeOpen(),'a siege screen with no siege pending'+w); if(S.run&&S.run.siege){ ok(g.pending||S.mode!=='battle','a siege fought that is not pending'+w); ok(S.run.room<(S.run.rooms||SIEGE_WAVES)&&S.run.rooms===siegeRooms(S.run.tier||1),'siege wave '+S.run.room+w); }
  ok(Array.isArray(S.memorial)&&S.memorial.length<=MEM_MAX&&S.memorial.every(e=>e&&typeof e.nick==='string'&&RANKS[e.rk]),'a bad Memorial'+w); ok(Array.isArray(S.loadouts)&&S.loadouts.length===LOADOUT_N,'loadouts'+w);   // the Memorial and loadouts
  const R=S.rival; ok(R&&typeof R.name==='string'&&(!R.name||RIVAL_NAMES.includes(R.name)),'rival name'+w);   // the rival
  if(R){ for(const k of ['met','enc','wins','losses','thefts','step','next','warned','done','steal']) ok(Number.isInteger(R[k])&&R[k]>=0,'rival '+k+' = '+R[k]+w); ok(R.enc===R.wins+R.losses,'rival record '+R.enc+' vs '+R.wins+'+'+R.losses+w);
    ok(R.page===-1||(R.page>=0&&R.page<(S.pages||0)),'a borrowed page that is not owned: '+R.page+w); ok(R.gi===-1||!!RK[R.gi],'rival gate '+R.gi+w); if(!R.name) ok(!R.met&&!R.enc,'a rival met without a name'+w); }
  const TR=S.trials; ok(TR&&Array.isArray(TR.log)&&TR.log.length<=TRIAL_LOG&&TR.log.every(x=>Number.isInteger(x.s)&&x.s>=0&&RK[x.di]),'trial records'+w);   // Trials
  if(TR&&TR.best) ok(TR.log.every(x=>x.s>=TR.best.s),'a week better than the best ever'+w);
  if(S.run&&S.run.trial){ ok(!S.run.doors&&!S.run.event,'a Trial with doors or an event'+w); if(S.mode==='raise') ok(!S.run.corpses.length,'bodies to raise in a Trial'+w); ok(S.run.rooms===TRIAL_ROOMS,'Trial rooms'+w); }
  if(!(S.run&&S.run.siege)) ok(!S.army.some(m=>m.thrall&&!m.ln),'a siege thrall outside a siege'+w); ok(S.army.filter(m=>m.thrall&&!m.ln).length<=Math.max(0,((S.run&&S.run.rooms)||SIEGE_WAVES)-1)*2,'too many thralls'+w);   // the Ossuary raises one a wave after the first, two on the Graveyard wall (R14)
}

// steps: one test made of several checks, each starting from the same fresh, seeded game as a test of its own.
// A failure names the step. Used where small checks of one feature share a test.
const VIEW0=JSON.stringify(VIEW);   // the view as the page opens: every test starts from it, so none leans on what an earlier one left
function resetView(){ const v=JSON.parse(VIEW0); for(const k in VIEW) if(!(k in v)) delete VIEW[k]; Object.assign(VIEW,v); }
function reset(){ resetView();  for(let i=localStorage.length-1;i>=0;i--){ const k=localStorage.key(i); if((k.startsWith(SAVE_KEY)||k.startsWith('lotd'))&&k!=='lotd-sound') localStorage.removeItem(k); } WX_ON=false; seed(12345); fresh(); }
window.steps=(...list)=>list.forEach(([label,fn],i)=>{ if(i) reset(); try{ fn(); }catch(e){ throw new Error(label+': '+((e&&e.message)||e)); } });

// helpers shared by several test groups
function bossFight(di,lvl){ setLvl(Math.max(RK[di].unlock,lvl||1)); const b=makeEnemy(di,RK[di].lv+3,true); b.hp=b.maxHp=1e7; arena([b],di); return b; }
const earn=(...ids)=>{ checkTitles(); ids.forEach(id=>S.ti.got[id]=1); };
function eventScene(id,lvl){ arena([foe({hp:0,dead:true})],0); if(lvl) setLvl(lvl); fix(.99); roomWon(); S.run.event=Object.assign(rollEvent(),{id}); if(id==='pedlar'){ S.run.event.pot='hp'; S.run.event.price=Math.ceil(POTIONS.hp.price()/2); } return S.run; }
function cursedRun(id,di){ di=di||0; setLvl(Math.max(RK[di].unlock,5)); S.ti={clr:{[di]:1}}; S.mod={day:S.day,gi:di,id}; S.watches=3; startRun(di); eq(S.run.mod,id); return S.run; }
function wonRoom(room){ arena([foe({hp:0,dead:true})]); S.run.room=room||0; fix(.99); roomWon(); return S.run; }
const master=id=>{ setLvl(40); S.player.skills[id]=SK_MAX; };
const board=list=>{ S.bounty={day:S.day,list:list.map(b=>Object.assign({claimed:false,base:bountyVal(b.id),n:BOUNTIES[b.id].n},b))}; return S.bounty.list; };
const cdx=k=>{ ui.tab='codex'; ACTIONS.cx(k); return renderAll('codex '+k); };

// The test groups, in the order they run. Node (tests/run-tests.js) and the browser loader both use this list.
const FILES=["core.js", "combat.js", "raising-and-minions.js", "items-and-gear.js", "skills.js", "market-forge-trade.js", "bosses-and-foes.js", "tower-and-rift.js", "titles-and-collection.js", "guidance.js", "saves.js", "new-game-plus-and-modes.js", "ui-and-screens.js", "gates-and-runs.js", "story-lore-memorial.js", "codex-history-bestiary.js", "town.js", "sieges.js", "rival-and-nemeses.js", "raids-and-expeditions.js", "faith-corruption-spirits.js", "valley.js", "pit-and-crypt.js", "abbey-and-endings.js", "regressions.js", "playthrough.js"];
window.LOTD_T={test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx};

// =====================================================================================================
// RUNNER
function run(opts){
  opts=opts||{}; const filter=(opts.filter||'').toLowerCase();
  const keep={S,rnd:Math.random,sfx:SFX.on,ui:Object.assign({},ui),store:{}}, ours=k=>k.startsWith(SAVE_KEY)||k.startsWith('lotd');
  for(let i=0;i<localStorage.length;i++){ const k=localStorage.key(i); if(ours(k)) keep.store[k]=localStorage.getItem(k); }
  SFX.on=false; const results=[]; const t0=Date.now();
  for(const t of TESTS){
    if(filter&&!t.name.toLowerCase().includes(filter)) continue;
    const ks=[]; for(let i=0;i<localStorage.length;i++){ const k=localStorage.key(i); if(ours(k)&&k!=='lotd-sound') ks.push(k); } ks.forEach(k=>localStorage.removeItem(k));
    if(opts.trace) console.log('… '+t.name);
    WX_ON=false; seed(12345); resetView(); let res={name:t.name,ok:true};   // the weather is off unless a test turns it on (the weather tests in tests/groups/valley.js)
    try{ fresh(); t.fn(); }catch(e){ res={name:t.name,ok:false,err:(e&&e.message)||String(e),stack:e&&e.stack}; }
    results.push(res); if(!opts.quiet) console[res.ok?'log':'error']((res.ok?'ok   ':'FAIL ')+t.name+(res.ok?'':'\n     '+res.err));
  }
  WX_ON=true; Math.random=keep.rnd; S=keep.S; SFX.on=keep.sfx; for(const k in ui) delete ui[k]; Object.assign(ui,keep.ui);
  const now=[]; for(let i=0;i<localStorage.length;i++){ const k=localStorage.key(i); if(ours(k)) now.push(k); } now.forEach(k=>localStorage.removeItem(k)); for(const k in keep.store) localStorage.setItem(k,keep.store[k]);
  if(S) try{ render(); }catch(e){}
  const pass=results.filter(r=>r.ok).length, out={pass,fail:results.length-pass,results,ms:Date.now()-t0};
  if(!opts.quiet) console.log(pass+' passed, '+out.fail+' failed');
  return out;
}
async function load(base){ base=base||'/tests/groups/'; for(const f of FILES){ await new Promise((ok,bad)=>{ const s=document.createElement('script'); s.src=base+f+'?'+Date.now(); s.onload=ok; s.onerror=()=>bad(new Error('could not load '+f)); document.head.appendChild(s); }); } return TESTS.length; }
window.LOTD_TESTS={run,load,files:FILES,get count(){ return TESTS.length; },invariants,cleanHTML,mulberry32};   // invariants and cleanHTML are also used by tests/fuzz.js
})();
