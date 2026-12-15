// ===== from 21-ui
// Ui tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('UI: every town tab renders without blank values; every bestiary entry opens without blank values; battle, raise and defeat screens render in gates and the Tower',()=>steps(
  ['every town tab renders without blank values',()=>{ for(const t of TABS){ ui.tab=t; renderAll('fresh game, '+t+' tab'); } richState(); for(const t of TABS){ ui.tab=t; renderAll('late game, '+t+' tab'); } }],
  ['every bestiary entry opens without blank values',()=>{ richState(); ui.tab='bes'; allNames().forEach(n=>{ ui.bes=n; renderAll('bestiary: '+n); }); fresh(); ui.tab='bes'; ui.bes='Tunnel Rat'; renderAll('unstudied bestiary'); }],
  ['battle, raise and defeat screens render in gates and the Tower',()=>{
  richState(); startRun(5); renderAll('gate battle'); const b=makeEnemy(5,30,true); b.charging=true; b.shield=50; b.stun=1; b.curse={mul:1.5,t:2}; S.run.enemies.push(b); S.run.frenzy=2; S.run.frenzyMul=1.4; S.run.silence=2; S.run.cd={spear:2}; renderAll('busy gate battle');
  S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); eq(S.mode,'raise'); renderAll('raise screen'); fix(0); S.player.mana=999; S.army=[]; S.run.corpses.slice(0,2).forEach(c=>tryRaise(c.id)); renderAll('raise screen after raising');
  S.mode='defeat'; renderAll('defeat screen'); returnTown();
  S.watches=3; startTower(91); renderAll('tower battle'); ok(document.body.classList.contains('hell'),'hell backdrop in the Tower');
  flee(); ui.tab='gates'; renderAll('back in town'); ok(!document.body.classList.contains('hell')); ui.tab='tower'; renderAll('tower tab'); ok(document.body.classList.contains('hell'));
}]
));

test('UI: every button on every screen has a handler; settings open only in town; risky buttons ask twice',()=>steps(
  ['every button on every screen has a handler',()=>{
  const seen=new Set(); const grab=h=>{ for(const m of h.matchAll(/data-a="([^"]+)"/g)) seen.add(m[1]); };
  richState(); TABS.forEach(t=>{ ui.tab=t; grab(renderAll(t)); }); ui.tab='market'; ui.confirm='new'; grab(renderAll()); ui.exp=exportCode(); ui.tab='settings'; grab(renderAll());
  startRun(5); grab(renderAll()); S.run.enemies.forEach(e=>{ e.hp=0; }); checkDeaths(); roomWon(); grab(renderAll()); S.mode='defeat'; grab(renderAll());
  const miss=[...seen].filter(a=>!ACTIONS[a]); eq(miss.join(),'','buttons without a handler'); ok(seen.size>25,'found '+seen.size+' kinds of buttons');
}],
  ['settings open only in town',()=>{ ACTIONS.settings(); eq(ui.tab,'settings'); ACTIONS.settings(); eq(ui.tab,'gates'); arena([foe()]); ACTIONS.settings(); eq(ui.tab,'gates'); ok(/gearbtn[^>]*disabled/.test(renderAll())); }],
  ['risky buttons ask twice',()=>{
  S.day=5; ACTIONS.newgame(); eq(S.day,5); ACTIONS.newgame(); eq(S.day,1);
  const a=give('0-wa'); ACTIONS.discard(String(a.u)); eq(S.inv.length,1); ACTIONS.discard(String(a.u)); eq(S.inv.length,0);
  const b=give('1-wa'); ACTIONS.sellitem(String(b.u)); eq(S.gold,0); ACTIONS.sellitem(String(b.u)); eq(S.gold,20);
  const m=mkMinion({}); ACTIONS.release(String(m.uid)); eq(S.army.length,1); ACTIONS.release(String(m.uid)); eq(S.army.length,0);
  S.player.skills={}; setLvl(5); S.player.sp=1; ACTIONS.learn('spear'); eq(sk('spear'),1); ACTIONS.skreset(); eq(sk('spear'),1); ACTIONS.skreset(); eq(sk('spear'),0);
}]
));

test('UI: save slot and save code buttons work end to end; market buttons report what happened; tips, titles and sound switches',()=>steps(
  ['save slot and save code buttons work end to end',()=>{
  S.gold=77; ACTIONS.slotsave('2'); ok(slotRead(2)); eq(ui.msg.c,'ok'); S.gold=1; ACTIONS.slotsave('2'); eq(slotRead(2).data.gold,77,'overwrite asks first'); ACTIONS.slotsave('2'); eq(slotRead(2).data.gold,1);
  S.gold=50; ACTIONS.slotload('2'); eq(S.gold,50); ACTIONS.slotload('2'); eq(S.gold,1); ACTIONS.slotdel('2'); ACTIONS.slotdel('2'); eq(slotRead(2),null);
  S.gold=999; ACTIONS.mkcode(); ok(ui.exp.startsWith(CODE_TAG)); S.gold=0; ui.imp=ui.exp; ACTIONS.loadcode(); ACTIONS.loadcode(); eq(S.gold,999); eq(ui.msg.c,'ok');
  ui.imp='nonsense'; ACTIONS.loadcode(); ACTIONS.loadcode(); eq(ui.msg.c,'bad'); eq(S.gold,999);
}],
  ['market buttons report what happened',()=>{
  S.gold=1e5; S.trophies={'Tunnel Rat':10}; const m=mkMinion({}); setLvl(5);
  ACTIONS.buypot('hp'); ok(/Healing/.test(ui.msg.m)); ACTIONS.buyitem('0'); ok(/Bought/.test(ui.msg.m)); ACTIONS.selltro('Tunnel Rat'); ok(/Sold/.test(ui.msg.m)); ACTIONS.selltroall('Tunnel Rat'); ok(/Sold 9/.test(ui.msg.m));
  ACTIONS.buysalt(); ok(/Salts/.test(ui.msg.m)); ACTIONS.buybag(); ok(/35/.test(ui.msg.m)); ACTIONS.empower(String(m.uid)); ok(/level 2/.test(ui.msg.m));
  S.trophies={'Tunnel Rat':10}; ACTIONS.forge('0|armor'); ok(/forge/.test(ui.msg.m)); ACTIONS.brew('mp'); ok(/brew/.test(ui.msg.m)); S.trophies={}; ACTIONS.sellalltro(); eq(ui.msg,null);
  ui.tab='market'; renderAll('market after shopping');
}],
  ['tips, titles and sound switches',()=>{
  ACTIONS.tip('stats'); ok(S.tips.stats); ACTIONS.tipsoff(); ok(S.tips.off); ACTIONS.tipson(); ok(!S.tips.off); ACTIONS.tipsreset(); eq(Object.keys(S.tips).length,0);
  S.ti={got:{g0:1},sel:null}; ACTIONS.wear('g0'); eq(S.ti.sel,'g0'); ACTIONS.wear('g0'); eq(S.ti.sel,null);
  const was=SFX.on; ACTIONS.sound(); eq(SFX.on,!was); eq(localStorage.getItem('lotd-sound'),SFX.on?'on':'off'); ACTIONS.sound(); eq(SFX.on,was);
}]
));

test('UI: a whole run can be played through the buttons alone; clicks and number keys reach the game',()=>steps(
  ['a whole run can be played through the buttons alone',()=>{
  const P=S.player; P.stats.strength=400; P.stats.constitution=300; P.hp=pMax(); fix(.5); ACTIONS.enter('0'); eq(S.mode,'battle'); let n=0;
  while(n++<200&&!(S.mode==='raise'&&S.run.cleared)){ if(S.mode==='battle') ACTIONS.act('strike'); else ACTIONS.descend(); render(); }
  ok(S.run.cleared); fix(0); P.mana=999; S.run.corpses.forEach(c=>ACTIONS.raise(c.id)); ok(S.army.length>0); ACTIONS.town(); eq(S.mode,'town'); renderAll('after a full run');
}],
  ['clicks and number keys reach the game',()=>{
  if(!NODE) return; const click=(a,k,dis)=>window.__listeners.click[0]({target:{closest:()=>({dataset:{a,k},disabled:!!dis})}});
  click('tab','market'); eq(ui.tab,'market'); ok(/Market/i.test(app.innerHTML)); click('tab','gear',true); eq(ui.tab,'market','disabled buttons do nothing');
  ui.confirm='new'; click('tab','gates'); eq(ui.confirm,null,'another click cancels a pending confirm');
  arena([foe({hp:1e6})]); fix(.5); window.__listeners.keydown[0]({key:'1',preventDefault(){}}); eq(S.run.turn,2); S.player.skills.spear=1; S.player.mana=99; window.__listeners.keydown[0]({key:'4',preventDefault(){}}); ok(skCd('spear')>0,'key 4 = first skill');
}]
));

})();

// ===== from 22-sound
// Sound tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Sound: effects never throw, even without Web Audio, and stay quiet when off',()=>{
  if(!NODE) return; const was=SFX.on; SFX.on=true; try{ ['strike','skill','hurt','heal','kill','raise','fail','coin','level','warn','boss','death','nope'].forEach(k=>sfx(k)); }finally{ SFX.on=was; }
  let made=0; window.AudioContext=function(){ made++; throw new Error('no audio'); }; SFX.on=false; sfx('coin'); eq(made,0); SFX.on=true; SFX.last={}; sfx('coin'); eq(made,1); SFX.on=was; delete window.AudioContext; SFX.ctx=null;
});

})();

// ===== from 43-icons
// Icons tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Icons: creatures show a role badge (bosses too), you do not; set gear shows its gate letter, uniques do not (and 1 more)',()=>steps(
  ['creatures show a role badge (bosses too), you do not; set gear shows its gate letter, uniques do not',()=>{
  for(const r of Object.keys(ROLES)){ const h=ico('Tunnel Rat',0,{role:r}); ok(h.includes('rb rb-'+r),r+' badge'); }
  ok(!ico('Necromancer',0,{role:'striker'}).includes('class="rb'),'no badge on you'); ok(!ico('Tunnel Rat',0,{}).includes('class="rb'),'no role, no badge');
  const g=iico(ITEM['3-wa']); ok(/class="ico t\d s3"/.test(g)&&/class="rb gl r3">B</.test(g));
  const u=Object.values(ITEM).find(d=>d.uq); ok(!iico(u).includes('rb gl')); const tw=Object.values(ITEM).find(d=>d.tower); ok(!tw||!iico(tw).includes('rb gl'));
  arena([foe({role:'mender'})]); mkMinion({role:'reaper'}); const h=renderAll('badges'); ok(h.includes('rb rb-mender')&&h.includes('rb rb-reaper'));
}],
  ['every set piece and unique has its own painted shape; the old shared glyphs stay as fallbacks',()=>{
  const generic=KINDS.map(k=>'i_'+k), seen={};
  generic.forEach(k=>ok(IC[k]&&IC[k].length>100,'fallback '+k));
  Object.values(ITEM).forEach(d=>{ const g=iglyph(d); ok(IC[g]&&IC[g].length>150,d.name+' painted'); ok(!generic.includes(g),d.name+' has its own shape');
    ok(!seen[g],d.name+' shares '+g+' with '+seen[g]); seen[g]=d.name; ok(iico(d).includes(IC[g]),d.name+' drawn'); });
  eq(iglyph({id:'u1',kind:'u',glyph:'i_wa'}),'i_wa','an old shared glyph still draws');
  eq(iglyph({id:'zz',kind:'wa'}),'i_wa','unknown pieces fall back to their kind');
  ok(iico(ITEM['0-ab']).includes('mt-fur')&&iico(ITEM['1-wa']).includes('mt-metal'),'gear has its own material');
  ok(iico(ITEM['u0']).includes('class="glint"')&&!iico(ITEM['0-wa']).includes('class="glint"'),'only Legendary and Unique gear glints');
}]
));

test('Icons: every redrawn enemy still has a picture and no two gate or Tower icons are identical',()=>{
  const names=allNames(); names.forEach(n=>ok(IC[n]&&IC[n].length>200,n));
  const seen={}; names.forEach(n=>{ ok(!seen[IC[n]],n+' looks exactly like '+seen[IC[n]]); seen[IC[n]]=n; });
});

})();

// ===== from 44-screens
// Screens tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Screens: the Ledger tab holds the Codex, Bestiary, History and How to play, and remembers the last page (and 2 more)',()=>steps(
  ['the Ledger tab holds the Codex, Bestiary, History and How to play, and remembers the last page',()=>{
  ui.tab='gates'; let h=renderAll('tabs'); ok(!/data-k="bes"/.test(h)&&!/data-k="hist"/.test(h),'old tabs folded in');
  ACTIONS.tab('ledger'); eq(ui.tab,'codex','opens on the Codex'); h=renderAll('ledger'); ok(/data-k="h-ledger" aria-keyshortcuts="[0-9]" aria-selected="true"/.test(h)); LEDGER.forEach(x=>ok(new RegExp('data-a="tab" data-k="'+x[0]+'"').test(h),x[0]));
  ACTIONS.tab('hist'); renderAll('hist'); ACTIONS.tab('gates'); ACTIONS.tab('ledger'); eq(ui.tab,'hist','back to the last page');
}],
  ['the Market is split into Buy, Forge, Altar and bag, and Sell',()=>{
  S.gold=1e4; S.trophies={'Tunnel Rat':8}; mkMinion({}); give('0-wa'); ui.tab='market';
  const page=k=>{ ACTIONS.mk(k); return renderAll('market '+k); };
  let h=page('buy'); ok(/data-a="buypot"/.test(h)&&/data-a="buysalt"/.test(h)&&!/data-a="forge"/.test(h)&&!/data-a="sellitem"/.test(h));
  h=page('forge'); ok(/data-a="forge"/.test(h)&&/data-a="brew"/.test(h)&&!/data-a="buypot"/.test(h));
  h=page('altar'); ok(/data-a="empower"/.test(h)&&/data-a="buybag"/.test(h));
  h=page('sell'); ok(/data-a="selltro"/.test(h)&&/data-a="sellitem"/.test(h)); ui.mk='bogus'; ok(/data-a="buypot"/.test(renderAll('fallback')));
}],
  ['side panel windows fold to one line with a summary, remembered per browser',()=>{
  const keep=JSON.stringify(VIEW.fold);
  try{ VIEW.fold={}; let h=renderAll('open'); ok(!/class="win folded"/.test(h)); ACTIONS.fold('quest'); h=renderAll('folded'); ok(/class="win folded" aria-labelledby="h-quest"/.test(h)&&/fold-sum">0\/3/.test(h));
    eq(JSON.parse(localStorage.getItem('lotd-view')).fold.quest,true); ACTIONS.fold('quest'); ok(!VIEW.fold.quest); ACTIONS.fold('nope'); eq(VIEW.fold.nope,undefined); }
  finally{ VIEW.fold=JSON.parse(keep); saveView(); }
}]
));

test('Screens: a battle carries a pinned HP and mana bar for phones; the army list has a Compact view, one row per minion with the same actions, remembered in VIEW',()=>steps(
  ['a battle carries a pinned HP and mana bar for phones',()=>{ arena([foe()]); const h=renderAll('mini'); ok(/class="mini-hp"/.test(h)&&new RegExp('HP '+S.player.hp+'/'+pMax()).test(h)); }],
  ['the army list has a Compact view, one row per minion with the same actions, remembered in VIEW',()=>{
  S.mode='town'; S.army=[]; const a=mkMinion({lvl:5}), b=mkMinion({lvl:6}), c=mkMinion({lvl:7}); b.hp=Math.floor(b.maxHp*.2);
  let h=armyHTML(); eq(VIEW.army,'grid','portraits by default'); ok(/class="minion"/.test(h)&&!/class="mrow"/.test(h)&&!/class="mport/.test(h),'cards outside the Army tab'); ok(/data-k="army\|compact" aria-pressed="false"/.test(h));
  ACTIONS.view('army|compact'); eq(VIEW.army,'compact'); eq(JSON.parse(localStorage.getItem('lotd-view')).army,'compact','saved');
  h=armyHTML(); eq((h.match(/class="mrow"/g)||[]).length,3,'one row each'); ok(!/class="minion"/.test(h)); eq((h.match(/data-a="release"/g)||[]).length,3); eq((h.match(/data-a="mdet"/g)||[]).length,3); eq((h.match(/data-a="renameo"/g)||[]).length,3);
  ok(/class="mr-hp low"/.test(h),'low HP marked'); ok(h.includes('Lv '+c.lvl+' &middot; ')&&h.includes('aria-label="ATK"><svg viewBox="0 0 10 10" aria-hidden="true"><use href="#sgp-atk"/></svg></span>'+c.atk),'level and attack: the attack glyph, labelled ATK, then the number'); ok(!/data-a="(fuse|releaseall|bulk)/.test(h),'no bulk action');
  ui.confirm=a.uid; ok(/Confirm release/.test(armyHTML()),'release keeps its two presses'); ui.confirm=null;
  ui.mdet=b.uid; h=armyHTML(); eq((h.match(/class="minion"/g)||[]).length,1,'Details expands that row'); eq((h.match(/class="mrow"/g)||[]).length,2); ui.mdet=null;
  ui.rename=c.uid; ok(/id="rn"/.test(armyHTML()),'Rename expands that row'); ui.rename=null;
  ACTIONS.view('army|nonsense'); eq(VIEW.army,'compact'); ACTIONS.view('army|cards'); eq(VIEW.army,'compact','no separate cards view'); ACTIONS.view('army|grid'); eq(VIEW.army,'grid'); VIEW.army='cards'; S.army=[];
}]
));

test('Screens: the Army tab shows framed portraits; a press opens that minion\'s full card after it, with every action; the Reserve too',()=>{
  setLvl(4); S.mode='town'; ui.tab='army'; S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); VIEW.army='grid'; S.army=[]; S.reserve=[];
  const a=mkMinion({lvl:5,traits:['stalwart'],armed:true,eq:{weapon:null,armor:null,relic:null}}), b=mkMinion({lvl:6}); a.stage=2; b.hp=Math.floor(b.maxHp*.2);
  let h=armyHTML(armyView); ok(/class="army pgrid"/.test(h)); eq((h.match(/class="mport/g)||[]).length,2,'a portrait each'); ok(!/class="minion"/.test(h)&&!/class="mrow"/.test(h),'no card until one is opened');
  ok(new RegExp('class="mp-btn" data-a="mdet" data-k="'+a.uid+'" aria-expanded="false" aria-label="'+a.nick+', [^"]*Lv '+a.lvl+', HP '+a.hp+'/'+a.maxHp+', Elder, Armed, '+TRAITS.stalwart.name+'"').test(h),'one button: name, level, HP, stage, gear and traits in its label');
  ok(h.includes(ico(a.kind||a.name,a.rankI,a)),'the painted icon'); ok(/class="mport low/.test(h),'low HP'); eq((h.match(/<i class="on"><\/i>/g)||[]).length,2,'stage pips');
  ok(h.includes('class="sg tg" data-k="trait" aria-label="'+TRAITS.stalwart.name+'" data-h="'),'trait glyph, with the stat-glyph tooltip'); ok(/data-k="army\|grid" aria-pressed="true"/.test(h),'the view switch');
  ACTIONS.mdet(String(a.uid)); h=armyHTML(armyView); eq((h.match(/class="minion"/g)||[]).length,1,'opened: its card'); ok(h.indexOf('class="mp-card"')>h.indexOf('data-k="'+a.uid+'" aria-expanded="true"')&&h.indexOf('class="mp-card"')<h.indexOf('data-k="'+b.uid+'" aria-expanded'),'right after its portrait');
  ['release','renameo','mrow','tores','pick'].forEach(x=>ok(new RegExp('data-a="'+x+'" data-k="'+a.uid).test(h),x)); ok(/class="m-det"/.test(h),'and its details');
  ACTIONS.mdet(String(a.uid)); ACTIONS.renameo(String(b.uid)); ok(/id="rn"/.test(armyHTML(armyView)),'Rename opens it too'); ui.rename=null;
  ok(toReserve(b.uid)); h=renderAll('reserve'); ok(new RegExp('class="reserve"[^]*class="army pgrid"[^]*data-k="'+b.uid+'" aria-expanded="false"').test(h),'the Reserve as portraits');
  ACTIONS.swapo(String(b.uid)); h=renderAll('swap'); ok(/class="swap-pick"/.test(h)&&h.includes('data-a="toarmy" data-k="'+b.uid+'"'),'Swap opens its card'); ui.swap=null;
  mkMinion({lvl:2}); h=renderAll('sort'); ok(/data-a="asort"/.test(h)&&/data-a="rsort"/.test(h)===false,'Order links stay'); VIEW.lang='tr'; try{ eq(trText('Portraits'),'Portreler'); } finally{ VIEW.lang='en'; }
  VIEW.army='cards'; S.army=[]; S.reserve=[];
});
test('Screens: HP and mana are painted flasks with meter roles and the numbers on them; XP a groove; + stays one press per stat (and 1 more)',()=>steps(
  ['HP and mana are painted flasks with meter roles and the numbers on them; XP a groove; + stays one press per stat',()=>{
  setLvl(10); S.mode='town'; S.player.pts=2; S.player.hp=17; let h=statusHTML();
  ok(new RegExp('class="vial v-hp" role="meter" aria-label="HP" aria-valuemin="0" aria-valuemax="'+pMax()+'" aria-valuenow="17" aria-valuetext="17 / '+pMax()+'"').test(h),'HP meter');
  ok(new RegExp('class="vial v-mp" role="meter" aria-label="Mana"[^>]*aria-valuenow="'+S.player.mana+'"').test(h),'mana meter'); ok(/<span class="v-num num">17<\/span>/.test(h),'the number on the flask'); ok(/class="xp-eng"><div class="meter">/.test(h),'XP groove');
  ok(/<span class="chip pts">2 unspent points<\/span>/.test(h),'engraved counter'); eq((h.match(/class="plus" data-a="alloc"/g)||[]).length,4,'a + per stat'); const s0=S.player.stats.will; ACTIONS.alloc('will'); eq(S.player.stats.will,s0+1); eq(S.player.pts,1);
  S.player.hp=-5; ok(/aria-valuenow="0"/.test(statusHTML()),'never below zero');
}],
  ['each compact army row starts with the minion icon, the same one its card uses',()=>{
  S.mode='town'; S.army=[]; const m=mkMinion({name:'Grave Ghoul',kind:'Grave Ghoul',rankI:2,role:'vanguard'}); VIEW.army='compact';
  const h=minionRow(m,true); ok(h.startsWith('<div class="mrow">'+ico('Grave Ghoul',2,m)),'icon first'); ok(h.includes('<span class="ico r2'),'rank class');
  mkMinion({lvl:3}); eq((armyHTML().match(/class="mrow"><span class="ico /g)||[]).length,2,'every row'); VIEW.army='cards'; S.army=[];
}]
));

test('Screens: a compact row keeps traits, evolution and Commander in the name title, one short marker, and named actions (and 1 more)',()=>steps(
  ['a compact row keeps traits, evolution and Commander in the name title, one short marker, and named actions',()=>{
  S.mode='town'; S.army=[]; const m=mkMinion({name:'Grave Ghoul',kind:'Grave Ghoul',rankI:2,role:'vanguard',elite:true,traits:['stalwart']}); VIEW.army='compact';
  let h=minionRow(m,true); ok(!/mr-tags/.test(h),'no wrapped tag line'); ok(new RegExp('class="mr-name" title="'+m.nick+', the Grave Ghoul &middot; Vanguard &middot; '+TRAITS.stalwart.name).test(h),'traits in the title: '+h.slice(0,400));
  ok(!/class="mr-mk"/.test(h),'no marker without a Commander');
  m.traits.push('commander'); ok(isCommander(m),'an elite Commander'); h=minionRow(m,true); ok(/<span class="mr-mk" title="Commander: can lead raids">Cmdr<\/span>/.test(h),'Commander marker');
  ok(/aria-label="Details: /.test(h)&&/aria-label="Rename: /.test(h)&&/aria-label="Release: /.test(h),'accessible names');
  ui.confirm=m.uid; ok(/aria-label="Confirm release: [^"]+"[^>]*>Sure\?</.test(minionRow(m,true)),'two-press release'); ui.confirm=null;
  eq(trText('Sure?'),'Emin misin?'); eq(trText('Info'),'Bilgi'); VIEW.army='cards'; S.army=[];
}],
  ['on phones the pinned action bar carries a thin HP tick per minion, none without an army',()=>{
  S.army=[]; arena([foe()]); let h=renderAll('no army'); ok(/class="actbar"/.test(h),'battle bar'); ok(!/class="pstrip"/.test(h),'absent with no army');
  const a=mkMinion({lvl:5}), b=mkMinion({lvl:5}), c=mkMinion({lvl:5}); b.hp=Math.floor(b.maxHp*.2); c.hp=0; h=renderAll('party strip');
  ok(/class="actbar"><div class="pstrip"/.test(h),'inside the pinned bar, above the buttons'); eq((h.match(/class="pt[ "]/g)||[]).length,3);
  ok(h.includes('title="'+a.nick+': '+a.hp+'/'+a.maxHp+'"'),'title'); ok(/class="pt low"/.test(h),'low'); c.hp=0; h=partyStrip(); ok(/class="pt down"/.test(h),'fallen dimmed'); ok(h.includes('aria-label="'+c.nick+': '+downTip(c)+'"'),'down label');
  S.army=[];
}]
));

test('Screens: every stat glyph explains itself in a tooltip (name and what it does), in Turkish too; no slow native title (and 2 more)',()=>steps(
  ['every stat glyph explains itself in a tooltip (name and what it does), in Turkish too; no slow native title',()=>{
  for(const k of Object.keys(SG_PATH)){ ok(SG_HINT[k],'hint for '+k); ok(trText(SG_HINT[k])!==SG_HINT[k],'Turkish for the '+k+' hint'); }
  const g=sgl('atk'); ok(g.includes('data-k="atk"')&&g.includes('aria-label="Strike"'),'key and label'); ok(!/title=/.test(g),'no native title');
  ok(typeof sgTipShow==='function'&&typeof sgTipHide==='function','tooltip helpers');
}],
  ['a gear-bearer portrait shows its three gear slots, filled in the item rarity colour; others show none',()=>{
  fresh(); const a=mkMinion({armed:true,eq:{weapon:{u:++S.uid,id:'0-wa'},armor:null,relic:null}}), b=mkMinion({});
  const ha=mPortrait(a,false), hb=mPortrait(b,false);
  ok(/class="sg mp-gear" data-k="gear" aria-label="Gear-bearer"/.test(ha),'marked'); eq((ha.match(/<span class="sg mp-gear"[^]*?<\/span>/)[0].match(/<i /g)||[]).length,3,'three slots');
  ok(ha.includes('<i class="t'+ITEM['0-wa'].tier+'"></i><i class="empty"></i><i class="empty"></i>'),'weapon filled, armor and relic empty'); ok(!/mp-gear/.test(hb),'not a gear-bearer');
  ok(trText('Carries a weapon, armor and a relic; open the card to change them')!=='Carries a weapon, armor and a relic; open the card to change them','Turkish');
}],
  ['battle buttons show their mana cost with the mana glyph, not a bare number',()=>{
  fresh(); arena([foe()]); S.player.skills.spear=1; const h=battleHTML(), m='aria-label="Mana cost"';
  ok(new RegExp('data-k="siphon"[^>]*>Soul Siphon <span class="mcost">[^]*?'+m+'[^]*?</span>'+siphonCost()+'</span>').test(h),'Soul Siphon');
  ok(new RegExp('Bone Ward <span class="mcost">[^]*?'+m+'[^]*?</span>6</span>').test(h),'Bone Ward');
  ok(new RegExp('data-k="sk:spear"[^>]*>Bone Spear <span class="mcost">[^]*?'+m).test(h),'a skill'); ok(trText('Mana cost')!=='Mana cost','Turkish');
}]
));

test('Screens: item lines are stat glyphs with numbers, each glyph labelled with the full word; the comparison keeps its colours',()=>{
  const it=give('2-wa'); it.ro=[['will',3]]; const h=itemCard(it,'',true), d=ITEM['2-wa'];
  Object.keys(d.stats).filter(k=>d.stats[k]).forEach(k=>ok(h.includes('class="sg sg-'+k+'" role="img" data-k="'+k+'" aria-label="'+STATL[k][0]+'"'),'glyph for '+k));
  ok(/class="roll" title="Bonus line"><span class="sv"><span class="sg sg-will"[^>]*aria-label="Will"/.test(h)&&h.includes('+3</span>'),'a bonus line');
  ok(!/\d (Strike|Siphon|Max HP|Will)\b/.test(h.replace(/<[^>]+>/g,' ').replace(/title="[^"]*"/g,'')),'no stat words after numbers');
  ok(Object.keys(SG_PATH).every(k=>!!sgl(k).match(/aria-label="[A-Z][^"]+"/)),'every glyph has a word'); ['Armor pierce','Minion attack','Skill damage','Healing received'].forEach(w=>{ VIEW.lang='tr'; try{ ok(trText(w)!==w,'Turkish: '+w); } finally{ VIEW.lang='en'; } });
});
test('Screens: long text folds behind Details (native, keyboard-ready) and stays open across renders; the full text is kept',()=>{
  S.mode='town'; ui.tab='town'; const h=buildHTML();
  ok(/<details class="more brief lede" data-det="town"><summary title="Build up the necropolis\. [^"]+"><span class="more-l">How it works<\/span>/.test(h),'the lede is one small link, its text in the tooltip'); ok(h.includes('which you get by salvaging gear on the Gear page.</div></details>'),'the whole paragraph is in Details');
  ok(h.includes('data-det="bcrypt"')&&h.includes(BUILD.crypt.desc),'building descriptions fold, kept whole');
  ok(/data-det="pit"/.test(fleshPitHTML()),'the Flesh Pit intro folds'); ui.det={town:true}; ok(/data-det="town" open>/.test(buildHTML()),'remembered open');
  ui.det={}; const it=give('w1'), c=itemCard(it,''); ok(/<details class="more i-fx"[^>]*><summary><span class="more-1">[^<:]+<\/span>/.test(c)&&c.includes(FLAGS[ITEM.w1.flag]),'a unique effect: its name, the rule one press away');
  setLvl(10); S.player.pts=1; const st=statusHTML(); ok(/<details class="more keep sdesc" data-det="ststrength"><summary><b>Strength<\/b>/.test(st)&&st.includes('Strike damage, crit chance'),'stat descriptions fold');
  ok(/<small class="gain">Next: <span class="sv"><span class="sg sg-atk"/.test(st),'the next point in glyphs'); ok(/class="derived"><div><span class="sg sg-atk"[^>]*aria-label="Strike"/.test(st),'derived stats as glyphs');
});
test('Screens: the notices box shows the newest two, with Show all and Dismiss',()=>{
  S.mode='town'; ui.notesAll=false; S.notices=[]; ['one','two','three','four'].forEach(m=>notify(m)); let h=notesHTML();
  eq((h.match(/class="note /g)||[]).length,2); ok(h.includes('four')&&h.includes('three')&&!h.includes('>one<'),'newest first'); ok(/data-a="notesall" aria-expanded="false">Show all \(4\)/.test(h)&&/data-a="dismiss"/.test(h));
  ACTIONS.notesall(); h=notesHTML(); eq((h.match(/class="note /g)||[]).length,4); ok(/Show fewer/.test(h)); ACTIONS.notesall();
  S.notices=[]; notify('only'); ok(!/notesall/.test(notesHTML()),'no toggle for one or two'); VIEW.lang='tr'; try{ ok(trText('Show all (4)')!=='Show all (4)'&&trText('Show fewer')!=='Show fewer'&&trText('Next')!=='Next'); } finally{ VIEW.lang='en'; }
});

})();

// ===== from 46-feel
// Feel tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Feel: big moments get a banner once (level up, boss phase, broken move, evolution, a raised elite) (and 1 more)',()=>steps(
  ['big moments get a banner once (level up, boss phase, broken move, evolution, a raised elite)',()=>{
  MOMENTS.length=0; addXp(need(1)); ok(MOMENTS.some(x=>/Level 2/.test(x.t)&&x.c==='gold')); let h=renderAll('banner'); ok(/class="moments"/.test(h)&&/Level 2/.test(h)); eq(MOMENTS.length,0,'cleared after showing'); ok(!/class="moments"/.test(renderAll('gone')));
  const b=bossFight(1); b.hp=b.maxHp/2; checkPhase(); ok(MOMENTS.some(x=>/second phase/.test(x.t)&&x.c==='bad')); b.charging=true; b.move='sunder'; breakCharge(b,'Test.'); ok(MOMENTS.some(x=>/Sundering Blow broken/.test(x.t)));
  flee(); const m=mkMinion({lvl:5}); m.lvl=10; checkEvolve(m); ok(MOMENTS.some(x=>/evolves/.test(x.t))); ok(MOMENTS.length<=3,'at most three at once');
  MOMENTS.length=0; const c=corpse({elite:true}); raiseScene([c],20); fix(0); tryRaise(c.id); ok(MOMENTS.some(x=>/an elite serves you/.test(x.t)));
}],
  ['] and [ change target (Tab is left to the browser), Z X C V give orders',()=>{
  if(!NODE) return; const key=(k,o)=>window.__listeners.keydown[0](Object.assign({key:k,preventDefault(){},target:{}},o||{}));
  const a=foe(), b=foe(), c=foe(); arena([a,b,c]); eq(S.run.target,a.id); key(']'); eq(S.run.target,b.id); key(']'); eq(S.run.target,c.id); key(']'); eq(S.run.target,a.id); key('['); eq(S.run.target,c.id);
  let prevented=false; window.__listeners.keydown[0]({key:'Tab',preventDefault(){ prevented=true; },target:{}}); ok(!prevented,'Tab is not taken over'); eq(S.run.target,c.id);
  mkMinion({role:'vanguard'}); mkMinion({role:'striker'}); key('z'); eq(S.run.taunt,2); ok(S.run.cmd.vanguard); key('X'); ok(S.run.focus); eq(S.run.turn,1,'orders do not use the turn');
  ok(/Taunt &middot; given<kbd>Z<\/kbd>/.test(renderAll('keys')));
  S.mode='town'; S.run=null; ui.rename=null; const m=mkMinion({}); ui.rename=m.uid; ui.rn='Keyed'; key('Enter',{target:{id:'rn'}}); eq(m.nick,'Keyed','Enter saves a new name');
}]
));

})();

// ===== from 57-battle-effects
// Battle effects tests (src/fx.js, the PixiJS layer). Helpers and the runner live in tests/game-tests.js; this file only adds tests.
// In Node there is no PIXI and no DOM: the layer never starts, and every hook must be a no-op.
(function(){
const {test,ok,eq,seed,fix,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,canon,renderAll,invariants,NODE}=window.LOTD_T;
function noLayer(fn){   // in a browser the real layer may be running: hold it as "failed" for the test so nothing loads or plays
  const st=FXL.st; if(!NODE) FXL.st='failed';
  try{ fn(); } finally{ FXL.st=st; FXL.spy=null; FXL.q.length=0; }
}
function spied(fn){ const calls=[]; FXL.spy=(k,key)=>calls.push(k+':'+key); try{ fn(calls); } finally{ FXL.spy=null; } return calls; }
function playGate(steps){   // a real gate run: fight, raise every body, go on, until the boss room is won or steps run out
  S.watches=WATCHES; startRun(0); let boss=false;
  for(let i=0;i<steps&&S.run&&S.mode!=='town';i++){
    if(S.mode==='battle'){ if(S.run.room===S.run.rooms-1) boss=true; act(S.player.mana>=siphonCost()&&i%3===0?'siphon':'strike'); }
    else if(S.mode==='raise'){ for(const c of S.run.corpses) if(!c.tried) tryRaise(c.id); if(S.run.cleared) break; descend(); }
    else break;
    renderAll('fx play '+i); invariants('fx play '+i);
  }
  return boss;
}

test('Battle effects: with no PIXI every hook is a no-op, and a full battle, raises and a boss room run clean',()=>noLayer(()=>{
  if(NODE){ ok(typeof window.PIXI==='undefined','no library in the Node harness'); eq(FXL.st,'off'); }
  seed(77); setLvl(12); S.army=[]; mkMinion({lvl:8}); mkMinion({lvl:8,role:'striker'});
  ok(playGate(400),'reached the boss room'); ok(S.run.cleared||S.mode==='defeat','the gate ended');
  eq(FXL.q.length,0,'nothing queued while the layer is off'); eq(FXL.live.length,0); ok(FXL.app===null);
  fxe('strike',null); fxe('strike','nobody'); fxe('ult',{id:'e1'},{id:'toll'}); fxSync(); eq(FXL.q.length,0);
}));

test('Battle effects: hooks fire on strike, crit, siphon, ward, a minion hit, a foe hit, deaths, raises and a boss room',()=>noLayer(()=>{
  setLvl(10); const a=foe({hp:3}), b=foe({atk:5}); arena([a,b]); const m=mkMinion({});
  let c=spied(()=>{ fix(.5); act('strike'); });
  ok(c.includes('strike:'+a.id),'strike'); ok(c.includes('death:'+a.id),'a foe dies'); ok(c.includes('mhit:'+b.id),'a minion hit sparks on its target'); ok(c.some(x=>/^hurt:(p|m\d+)$/.test(x)),'a foe hits back');
  ok(c.indexOf('strike:'+a.id)<c.indexOf('death:'+a.id),'the death comes after the blow that caused it');
  c=spied(()=>{ fix(0); act('strike'); }); ok(c.includes('strike:'+b.id),'a crit is still a strike');
  S.player.mana=99; c=spied(()=>{ fix(.5); act('siphon'); }); ok(c.includes('siphon:'+b.id),'siphon');
  S.player.mana=99; c=spied(()=>{ act('ward'); }); ok(c.includes('ward:p'),'ward');
  c=spied(()=>{ hurtAlly(m,m.hp+5); hurtAlly(S.player,1); }); ok(c.includes('death:m'+m.uid),'a minion that falls'); ok(!c.includes('death:p'),'not the Necromancer: the defeat screen covers that');
  const ok1=corpse(), bad=corpse(); raiseScene([ok1,bad],20);
  c=spied(()=>{ fix(0); tryRaise(ok1.id); fix(.999); tryRaise(bad.id); }); ok(c.includes('raise:'+ok1.id),'raise'); ok(c.includes('rfail:'+bad.id),'failed raise');
  arena([foe()]); S.run.room=S.run.rooms-1; c=spied(()=>{ spawnRoom(); }); ok(c.includes('boss:'+S.run.enemies[0].id),'a boss room starts');
}));

test('Battle effects: the cards carry the data-u keys the layer aims at, and hooks never move the numbers',()=>noLayer(()=>{
  setLvl(10); const e=foe(), m=mkMinion({}); arena([e,foe({hp:0,dead:true})]);
  let h=renderAll('fx keys'); ok(h.includes('data-u="p"'),'the Necromancer'); ok(h.includes('data-u="m'+m.uid+'"'),'a minion'); ok(h.includes('data-u="'+e.id+'"'),'a foe');
  ok(h.includes('data-u="'+S.run.enemies[1].id+'"'),'a fallen foe keeps its key'); eq(fxKey(m),'m'+m.uid); eq(fxKey(S.player),'p'); eq(fxKey(null),null);
  const c=corpse(); raiseScene([c],10); S.run.lastXp=0; h=renderAll('fx raise'); ok(h.includes('data-u="'+c.id+'"'),'a body on the raise screen');
  const fight=spy=>{ fresh(); seed(4242); setLvl(14); mkMinion({lvl:10}); mkMinion({lvl:10,role:'reaper'}); S.watches=WATCHES; startRun(1);
    if(spy) FXL.spy=()=>{}; for(let i=0;i<30&&S.mode==='battle';i++) act(i%4===1?'siphon':'strike'); FXL.spy=null; return canon({run:S.run,p:S.player,army:S.army,rnd:Math.random()}); };
  eq(fight(true),fight(false),'the same seed gives the same fight with the hooks spied on');
}));

test('Battle effects: each minion card shows its own damage number, and an unhurt one shows none',()=>noLayer(()=>{
  setLvl(10); S.army=[]; const a=mkMinion({lvl:8}), b=mkMinion({lvl:8}), c=mkMinion({lvl:8}); arena([foe()]);
  S.run.fx={}; hurtAlly(a,4); hurtAlly(b,9);   /* one turn: act() clears r.fx first, then the hits land */
  ok(!('undefined' in S.run.fx),'no mark lands on an undefined key'); eq(S.run.fx['m'+a.uid].d,4); eq(S.run.fx['m'+b.uid].d,9); ok(!S.run.fx['m'+c.uid],'the third minion was not hit');
  const h=renderAll('fx minion marks'), card=u=>{ const i=h.indexOf('data-u="m'+u.uid+'"'); ok(i>=0,'card for '+u.uid); const st=h.lastIndexOf('<div class="unit',i); return h.slice(st,h.indexOf('<div class="bar"',i)); };
  const A=card(a), B=card(b), C=card(c);
  ok(A.includes('<span class="fx neg">-4</span>')&&!A.includes('-9<'),'the first minion shows 4'); ok(B.includes('<span class="fx neg">-9</span>')&&!B.includes('-4<'),'the second shows 9');
  const hit=s=>/^<div class="[^"]*\bhit\b/.test(s);
  ok(hit(A)&&hit(B),'both hurt cards shake'); ok(!C.includes('class="fx')&&!hit(C),'the unhurt minion shows no number and no hit');
}));

test('Battle effects: Light, Reduce motion and the OS reduced-motion setting keep the library from loading',()=>{
  if(!NODE) return;   // needs the fake document
  const keep={st:FXL.st,tag:FXL.tag,later:FXL.later,mm:window.matchMedia,ce:document.createElement,head:document.head,fx:VIEW.fx,calm:VIEW.calm,info:console.info};
  const made=[]; let added=0;
  try{
    window.matchMedia=()=>({matches:false}); document.createElement=t=>{ const el={tag:t}; made.push(el); return el; }; document.head={appendChild(){ added++; }};
    FXL.later=f=>f(); FXL.st='off'; FXL.tag=false; console.info=()=>{};
    VIEW.calm=false; VIEW.fx='light'; ok(!fxAllowed()); fxSync(); eq(FXL.st,'off','Light'); eq(made.length,0);
    VIEW.fx='full'; VIEW.calm=true; ok(!fxAllowed()); fxSync(); eq(FXL.st,'off','Reduce motion'); eq(made.length,0);
    VIEW.calm=false; window.matchMedia=()=>({matches:true}); ok(!fxAllowed()); fxSync(); eq(FXL.st,'off','OS reduced motion'); eq(made.length,0);
    window.matchMedia=()=>({matches:false}); ok(fxAllowed(),'Full, calm off, no OS request'); fxSync();
    eq(FXL.st,'loading'); eq(made.length,1); eq(made[0].tag,'script'); eq(made[0].src,'lib/pixi.min.js','relative path, so it works from disk too'); eq(added,1);
    fxSync(); eq(made.length,1,'loaded once');
    VIEW.fx='light'; fxSync(); eq(FXL.st,'off','switched off while loading'); made[0].onload(); eq(FXL.st,'off','a late load does not start it');
    VIEW.fx='full'; FXL.st='loading'; made[0].onload(); eq(FXL.st,'failed','loaded but no PIXI: off, quietly'); fxSync(); eq(made.length,1,'never retried');
    FXL.st='loading'; made[0].onerror(); eq(FXL.st,'failed','a missing file');
    fxe('strike',S.player); eq(FXL.q.length,0,'still a no-op');
  } finally {
    FXL.st=keep.st; FXL.tag=keep.tag; FXL.later=keep.later; window.matchMedia=keep.mm; document.createElement=keep.ce; document.head=keep.head; VIEW.fx=keep.fx; VIEW.calm=keep.calm; console.info=keep.info;
    if(keep.ce===undefined) delete document.createElement; if(keep.head===undefined) delete document.head;
  }
});

test('Battle effects: the Effects setting says Full draws them, in Turkish too',()=>{
  VIEW.fx='auto'; ui.tab='settings'; let h=renderAll('fx setting'); ok(/Full also draws battle effects/.test(h));
  const en='Light uses simpler icon shading and still backgrounds, for phones. Full also draws battle effects. Auto picks Light shading on small or slow devices and keeps battle effects unless the device is slow';
  for(const t of [en+' (now: Full).',en+' (now: Light).',en+'.']) ok(/savaş efektlerini de çizer/.test(trText(t)),'Turkish: '+t);
  VIEW.fx='auto';
});

test('Battle stage: off in Node, so the battle keeps its cards and the full log; the short log shows the newest three lines and a toggle that opens the rest',()=>steps(
  ['off in Node, so the battle keeps its cards and the full log',()=>noLayer(()=>{
  setLvl(10); arena([foe(),foe()]); for(let i=0;i<6;i++) log('line '+i);
  ok(!stageOn(),'no stage without the layer'); const h=renderAll('stage off');
  ok(!h.includes(' staged')&&!h.includes('class="stage"'),'no stage, no strip'); ok(!h.includes('data-a="logall"'),'no log toggle'); ok(h.includes('line 0')&&h.includes('line 5'),'every line');
})],
  ['the short log shows the newest three lines and a toggle that opens the rest',()=>{
  setLvl(10); arena([foe()]); S.run.log=[]; for(let i=0;i<6;i++) log('line '+i); ui.logAll=false;
  let h=logHTML(true); eq((h.match(/<li/g)||[]).length,3,'three lines'); ok(h.includes('line 5')&&!h.includes('line 2<'),'the newest first');
  ok(h.includes('data-a="logall"')&&h.includes('aria-expanded="false"')&&h.includes('Show the full log'),'a toggle');
  ACTIONS.logall(); h=logHTML(true); eq((h.match(/<li/g)||[]).length,6,'opened'); ok(h.includes('aria-expanded="true"')&&h.includes('Show fewer lines'));
  ACTIONS.logall(); ok(!ui.logAll,'closes again');
  ok(!logHTML().includes('logall'),'the long log has no toggle'); S.run.log=S.run.log.slice(0,2); ok(!logHTML(true).includes('logall'),'two lines need no toggle');
  for(const k of ['Show the full log','Show fewer lines']) ok(TR_DICT.has(k),'Turkish: '+k);
}]
));

test('Battle stage: clicking a foe on the stage targets it like its card, and dead or unknown foes are ignored',()=>{
  setLvl(10); const a=foe(), b=foe(), c=foe({hp:0,dead:true}); arena([a,b,c]); const A=S.run.enemies[0].id, B=S.run.enemies[1].id, C=S.run.enemies[2].id;
  S.run.target=A; ok(stageTap(B),'a living foe'); eq(S.run.target,B,'targeted');
  ok(!stageTap(C),'a fallen foe'); ok(!stageTap('nobody'),'no such foe'); eq(S.run.target,B,'the target stays');
  ui.confirm=5; stageTap(A); eq(S.run.target,A); eq(ui.confirm,null,'a pending confirm is dropped, as any click does');
  S.mode='town'; ok(!stageTap(B),'only in battle'); S.mode='battle';
});

test('Battle stage: with the stage on, the cards fold into a strip that keeps targets, intents and the short log',()=>{
  setLvl(10); arena([foe(),foe()]); for(let i=0;i<6;i++) log('line '+i); ui.logAll=false;
  const ok0=FXS.ok, st=FXL.st, fx=VIEW.fx; FXS.ok=true; FXL.st='ready'; VIEW.fx='full';
  try{
    if(!fxAllowed()) return;   /* a browser asking for reduced motion: the stage stays off */
    const h=battleHTML();
    ok(h.includes('<section class="win staged"'),'the strip'); ok(/<div class="stage" aria-hidden="true" style="height:\d+px"><\/div>/.test(h),'the stage host');
    for(const e of S.run.enemies) ok(h.includes('data-a="target" data-k="'+e.id+'"'),'a target button for '+e.id);
    eq((h.match(/<div class="strip" role="group"/g)||[]).length,2,'one strip per side'); ok(!h.includes('class="row'),'no card rows');
    ok(/class="unit chip foe[^"]*" data-a="target"/.test(h),'foe chips are the target buttons'); ok(h.includes('<div class="sr-only">')&&h.includes('class="intent'),'the intent text stays for screen readers');
    ok(h.includes('class="c-i i-'),'an intent glyph'); ok(h.includes('data-u="p"'),'your chip'); ok(h.includes('data-a="logall"'),'the short log');
  } finally { FXS.ok=ok0; FXL.st=st; VIEW.fx=fx; }
  ok(!battleHTML().includes('staged'),'and back to cards');
  const u=foe(); u.dots={poison:{d:3,t:2}}; u.st={hasted:1}; eq(fxStatus(u).length,2,'a colour per status'); u.hp=0; eq(fxStatus(u).length,0,'none on the dead');
});
test('Battle command book: every action keeps its data-a, key and order, grouped under Actions, Skills, Orders and Potions',()=>noLayer(()=>{
  setLvl(30); S.army=[]; mkMinion({role:'vanguard',lvl:20}); mkMinion({role:'striker',lvl:20}); S.player.skills.spear=1; S.player.skills.reap=1; S.belt={hp:2,mp:1}; arena([foe(),foe()]);
  const h=renderAll('command book');
  ok(/<div class="bat"><div class="bat-main">[\s\S]*<\/div><div class="bat-cmd"><div class="actbar">/.test(h),'the stage column, then the command column');
  const rub=[...h.matchAll(/<p class="rub">([^<]+)<\/p>/g)].map(m=>m[1]); eq(rub.join(),'Actions,Skills,Orders,Potions','rubrics in order');
  const at=k=>h.indexOf('data-k="'+k+'"');
  for(const [k,key] of [['strike','1'],['siphon','2'],['ward','3'],['sk:spear','4'],['sk:reap','5'],['pot:hp',POTIONS.hp.key],['pot:mp',POTIONS.mp.key],['vanguard','Z'],['striker','X'],['guard','G']]){
    const i=at(k); ok(i>0,k+' is there'); ok(h.slice(i,h.indexOf('</button>',i)).includes('<kbd>'+key+'</kbd>'),k+' shows its key '+key); }
  ok(h.includes('data-a="flee"'),'Flee'); ok(at('strike')<at('sk:spear')&&at('sk:spear')<at('vanguard')&&at('vanguard')<at('pot:hp'),'Actions, Skills, Orders, Potions');
  ok(h.indexOf('class="log')>h.indexOf('class="bat-cmd"'),'the log sits under the commands');
  for(const k of ['Actions','Skills','Orders','Potions']) ok(TR_DICT.has(k),'Turkish: '+k);
  S.belt={hp:0,mp:0}; ok(!renderAll('no potions').includes('>Potions<'),'an empty group has no rubric');
}));

test('Battle stage: Auto keeps the effects (and the stage) on a phone, unless the device is weak or asks for less motion',()=>{
  const w=window.innerWidth, fx=VIEW.fx; VIEW.fx='auto'; window.innerWidth=375;
  try{ ok(fxLight(),'the icon shading still goes Light'); if(!fxWeak()&&!fxReduced()&&!VIEW.calm) ok(fxAllowed(),'battle effects stay on');
    VIEW.fx='light'; ok(!fxAllowed(),'Light turns them off'); VIEW.fx='full'; if(!fxReduced()&&!VIEW.calm) ok(fxAllowed(),'Full keeps them'); }
  finally{ window.innerWidth=w; VIEW.fx=fx; }
});

test('Raise stage: clicking a body raises it like its card, into the Reserve when the army is full; tried or unknown bodies are ignored (and 1 more)',()=>steps(
  ['clicking a body raises it like its card, into the Reserve when the army is full; tried or unknown bodies are ignored',()=>{
  setLvl(4); const r=raiseScene([corpse({}),corpse({}),corpse({})],4); S.player.mana=100; const [a,b,c]=r.corpses;
  fix(0); ok(stageRaise(a.id),'a body'); ok(a.tried&&a.result==='raised','raised'); ok(!stageRaise(a.id),'tried already'); ok(!stageRaise('nobody'),'no such body');
  ui.confirm=5; fix(.99); stageRaise(b.id); eq(b.result,'failed','the odds still decide'); eq(ui.confirm,null,'a pending confirm is dropped');
  S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); while(armyUsed()<slots()) mkMinion({}); const n=S.reserve.length; fix(0); ok(stageRaise(c.id)); eq(S.reserve.length,n+1,'into the Reserve'); ok(c.res);
  S.mode='town'; r.corpses.push(corpse({})); ok(!stageRaise(r.corpses[3].id),'only on the raise screen');
}],
  ['with the stage on, the bodies get a stage and the cards a compact strip that keeps Raise and With salts',()=>{
  setLvl(4); const r=raiseScene([corpse({}),corpse({})],4); S.player.mana=100; S.salts=2;
  ok(!raiseHTML().includes('class="stage'),'no stage without the layer'); ok(raiseHTML().includes('<div class="corpses">'));
  const ok0=FXS.ok, st=FXL.st, fx=VIEW.fx; FXS.ok=true; FXL.st='ready'; VIEW.fx='full';
  try{
    if(!fxAllowed()) return;
    const h=raiseHTML();
    ok(/<div class="stage raise-st" aria-hidden="true" style="height:\d+px"><\/div>/.test(h),'the stage host'); ok(h.includes('<div class="corpses staged">'),'the compact strip');
    for(const c of r.corpses){ ok(h.includes('data-a="raise" data-k="'+c.id+'"'),'Raise '+c.id); ok(h.includes('data-a="raisesalt" data-k="'+c.id+'"'),'With salts '+c.id); }
    ok(h.includes('data-a="raisebest"'),'Raise the best (Space)');
    r.corpses=[]; ok(!raiseHTML().includes('class="stage'),'no bodies, no stage');
  } finally { FXS.ok=ok0; FXL.st=st; VIEW.fx=fx; }
}]
));

test('Spoils: the loot row shows item icons by rarity, the gold to count up and a bag mark, hidden from screen readers; the text stays',()=>{
  setLvl(4); const r=raiseScene([],4); const it={u:++S.uid,id:'1-wa'}; S.inv.push(it); r.spoils=[it.u]; r.lastGold=57; r.lastTroph={};
  const h=spoilsHTML(); ok(/<div class="loot-fly" aria-hidden="true" data-k="[^"]+">/.test(h),'the row');
  ok(h.includes('<b class="gold-up" data-n="57">57</b>'),'the gold'); ok(h.includes('class="lf-i t'+ITEM['1-wa'].tier+'"'),'the item, by tier'); ok(/class="lf-bag">.*<b>1<\/b>/.test(h),'the bag and its count');
  ok(h.includes('Spoils from this room')&&h.includes('data-a="equip"'),'the cards stay'); ok(h.includes('Gold and trophies'),'the text line stays');
  r.spoils=[]; r.lastGold=0; ok(!spoilsHTML().includes('loot-fly'),'nothing won, no row');
});

test('Moments: a level-up and a new title are queued as big framed banners; other moments stay small',()=>{
  setLvl(1); MOMENTS.length=0; addXp(need(1)); const m=MOMENTS.find(x=>/Level 2/.test(x.t)); ok(m&&m.k==='lvl','level-up banner');
  let h=renderAll('lvl banner'); ok(h.includes('class="moment gold big lvl"'),'drawn big');
  MOMENTS.length=0; S.ti=S.ti||{}; S.ti.raised=1; checkTitles(); const t=MOMENTS.find(x=>/title/i.test(x.t)); ok(t&&t.k==='title','title banner');
  MOMENTS.length=0; moment('Grace','gold'); ok(!MOMENTS[0].k); h=renderAll('small'); ok(h.includes('class="moment gold"'),'a plain moment');
});

})();

// ===== from 98-stage
// What the fight shows, R17 PR A (src/fx-cues.js): typed hits, weak and resisted, kit glyphs, boss cues and threats, evolution looks.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,give,renderAll,cdx,bossFight}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const spy=f=>{ const c=[]; FXL.spy=(k,key,o)=>c.push({k,key,o}); try{ f(); } finally { FXL.spy=null; } return c; };
test('Stage tables: every damage type, kit, boss move and evolution stage has its cue',()=>{
  for(const t of DT_IDS){ ok(DT_FX[t]&&/^#[0-9a-f]{6}$/.test(DT_FX[t].c)&&DT_FX[t].x===parseInt(DT_FX[t].c.slice(1),16)&&DT_FX[t].g.length,'type '+t); ok(/<polygon/.test(dtGlyph(t))); }
  const fx=new Set(DT_IDS.map(t=>DT_FX[t].fx)); eq(fx.size,5,'five different bursts');
  for(const k of KIT_IDS){ ok(KIT_FX[k]&&KIT_FX[k].g.every(p=>p.length>=6&&p.length%2===0&&p.every(v=>v>=0&&v<=10)),'kit '+k); ok(KIT_FX[k].m===null||['ward','dust','motes','mark','cleanse','step'].includes(KIT_FX[k].m)); }
  const poses=['lunge','rear','cast','call','guard'];
  for(const mv of Object.keys(BOSS_ABIL)){ const c=BOSS_CUE[mv]; ok(c&&poses.includes(c.pose)&&CUE_AT[c.at],'boss move '+mv); }
  for(const mv of Object.keys(BOSS_ABIL)) if(BOSS_ABIL[mv].warn) ok(!['foes','self'].includes(BOSS_CUE[mv].at),'a telegraphed move names its targets: '+mv);
  eq(STAGE_LOOK.length,STAGE_MAX+1); ok(!STAGE_LOOK[0]); for(let i=1;i<=STAGE_MAX;i++) ok(STAGE_LOOK[i].ol,'stage '+i);
});
test('Typed hits: the biggest hit\'s type, Weak and Resisted on the card, a burst queued; physical plain hits stay quiet',()=>{
  fresh(10); const e=foe({hp:5000,res:{frost:-.25,shad:.5}}); arena([e]);
  let c=spy(()=>hurtFoe(e,100,'frost')); const f=S.run.fx[e.id]; eq(f.ty,'frost'); eq(f.w,'weak'); ok(c.some(x=>x.k==='typed'&&x.o.ty==='frost'&&x.o.w===1),'a typed burst');
  c=spy(()=>hurtFoe(e,10,'shad')); eq(f.ty,'frost','the bigger hit keeps the colour'); eq(f.w,'weak','weak stays over resisted');
  S.run.fx={}; c=spy(()=>hurtFoe(e,50,'shad')); eq(S.run.fx[e.id].w,'res'); ok(c.some(x=>x.k==='typed'&&x.o.w===-1));
  S.run.fx={}; c=spy(()=>hurtFoe(e,50,'phys')); ok(!c.some(x=>x.k==='typed'),'plain physical'); ok(!S.run.fx[e.id].w);
  S.run.fx={}; hurtFoe(e,100,'frost'); S.mode='battle'; let h=renderAll('typed'); ok(/fx neg dt-frost wk/.test(h)&&h.includes(DT_FX.frost.c)&&/class="dtg"/.test(h)&&/>Weak</.test(h),'the card');
  S.run.fx={}; hurtFoe(e,100,'shad'); h=renderAll('resisted'); ok(/>Resisted</.test(h)&&/dt-shad/.test(h));
  const m=mkMinion({lvl:10}); S.run.fx={}; hurtAlly(m,5,'rot'); eq(S.run.fx[String(fxKey(m))].ty,'rot','our side too');
  S.run.fx={}; const e2=foe({hp:10}); S.run.enemies.push(e2); KILL='exec'; try{ hurtFoe(e2,50,'phys'); } finally{ KILL=null; } eq(S.run.fx[e2.id].x,1,'an execution is marked for the hit-stop');
});
test('Telegraphs: a gathering move marks the units it will land on; its own side and itself mark no one',()=>{
  fresh(20); const v=mkMinion({lvl:20,role:'vanguard',atk:5}), s=mkMinion({lvl:20,role:'striker',atk:50}), d=mkMinion({lvl:20,role:'mender',atk:1});
  const b=bossFight(0,20); syncArmy(); const K=u=>String(fxKey(u)), at=mv=>{ b.charging=true; b.move=mv; return threatKeys(b).sort().join(); };
  eq(at('decree'),'p'); eq(at('cinder'),['p',K(v),K(s),K(d)].sort().join(),'the whole side');
  eq(at('lance'),[S.player,...S.army].filter(u=>rowOf(u)==='b').map(K).sort().join(),'the back row'); ok(at('lance').includes('p'));
  eq(at('breath'),S.army.filter(u=>rowOf(u)==='f').map(K).sort().join(),'the front row');
  b.edictT=K(d); eq(at('edict'),K(d),'the minion the Edict names'); eq(at('lock'),K(strongestMinion()),'the strongest');
  eq(at('bonewall'),''); eq(at('heartwood'),''); b.charging=false; eq(threatKeys(b).length,0,'nothing gathers');
  s.lock=S.run.turn+3; b.charging=true; b.move='cinder'; ok(!threatKeys(b).includes(K(s)),'a locked minion cannot be hit'); delete s.lock;
  b.move='decree'; S.mode='battle'; const h=renderAll('threat'); ok(/unit[^"]*threat/.test(h)&&/>Threatened</.test(h)&&/Gathering against it: Royal Decree/.test(h),'the hero card'); ok(/pose-rear/.test(h),'the boss draws back');
  eq(threatMap().get('p').join(),'Royal Decree');
});
test('Cards: an intent that changes pulses for its turn, kit glyphs, the phase cue reaches the stage',()=>{
  fresh(10); const e=foe({hp:1000,atk:5,stun:1}); arena([e]); S.mode='battle';
  let h=renderAll('first'); ok(/class="intent i-frozen"/.test(h)&&!/i-chg/.test(h),'not on first sight'); h=renderAll('same'); ok(!/i-chg/.test(h));
  e.stun=0; e.abil='swarm'; e.abilT=1; h=renderAll('changed'); ok(/class="intent i-abil i-chg"/.test(h),'a changed intent pulses'); h=renderAll('again'); ok(/i-chg/.test(h),'all this turn');
  S.run.turn++; h=renderAll('next turn'); ok(!/i-chg/.test(h),'and stops next turn');
  const kf=foe({base:'Skeleton Guard',name:'Skeleton Guard',hp:100}); S.run.enemies.push(kf); S.bestiary=S.bestiary||{}; const c=kitChip(kf); if(knowLv(kf)>=1) ok(/class="ktg"/.test(c),'the kit glyph'); else ok(/Kit \?/.test(c));
  const b=bossFight(1,30); b.hp=Math.round(b.maxHp*.3); const calls=spy(()=>checkPhase()); if(b.phase2) ok(calls.some(x=>x.k==='phase'),'the phase cue');
  const m=mkMinion({lvl:10}); const ms=foe({hp:5,base:'Coffin Crawler',name:'Coffin Crawler'}); arena([ms]); const c2=spy(()=>kitAct(ms,{k:'burrow'})); ok(c2.some(x=>x.k==='kit'&&x.o.k==='burrow'),'a kit moment');
});
test('Evolution looks: outline, role glow, larger with motes, halo; the hero and foes stay as drawn; item frames',()=>{
  fresh(10); const base=ico('Tunnel Rat',0,{stage:0,role:'striker'}); ok(!/ st\d/.test(base)&&!/drop-shadow/.test(base));
  const l=s=>ico('Tunnel Rat',0,{stage:s,role:'mender'});
  ok(/ st1/.test(l(1))&&/drop-shadow\(0 0 1px/.test(l(1))&&!l(1).includes(ROLE_GLOW.mender),'Greater');
  ok(l(2).includes('drop-shadow(0 0 3px '+ROLE_GLOW.mender),'Elder glows in its role colour'); ok(/scale\(1\.1\)/.test(l(3))&&/class="motes"/.test(l(3))&&!/halo/.test(l(3)),'Ancient');
  ok(/class="halo"/.test(l(4)),'Eternal'); for(let s=0;s<=4;s++) ok(!/undefined|NaN/.test(l(s)));
  eq(ico('Necromancer',0,{stage:4}),ico('Necromancer',0,{}),'the hero');
  const m=mkMinion({lvl:30,stage:4,role:'vanguard'}); ui.tab='army'; ok(/class="halo"/.test(renderAll('army')),'on the Army tab');
  const uq=Object.values(ITEM).find(d=>d.uq); ok(/item[^"]*f-uq/.test(itemCard({id:uq.id,u:1})),'a unique frame');
  const any=Object.values(ITEM).find(d=>!d.uq&&!d.tower); ok(/f-hf/.test(itemCard({id:any.id,u:2,hf:'The Rat King'}))&&/f-rb/.test(itemCard({id:any.id,u:3,rb:{d:5,p:Object.keys(RB_POW)[0]}})));
});

})();

// ===== from 98-ui-shape
// An interface for forty systems, R40 (ui-screens.js: HOMES, HOME_PANEL, tabGo; game-data.js: TERMS): five homes with
// their pages, every old panel in at most two clicks, one vocabulary, and the heavy pages kept light.
(function(){
const {test,ok,eq,fresh,richState,renderAll,setLvl,give}=window.LOTD_T;
// every panel the nine old tabs drew, and the page that draws it now
const OLD=[['valleyHTML','vmap'],['towerHTML','tower'],['riftHTML','rift'],['trialHTML','trial'],['raidHTML','war'],['armyTabHTML','army'],['charmsHTML','charms'],
  ['fleshPitHTML','fuse'],['wsHTML','workshop'],['gardenHTML','garden'],['buildHTML','town'],['marketHTML','market'],['bmHTML','bm'],['pitHTML','pit'],['cryptHTML','crypt'],
  ['apprHTML','library'],['researchHTML','library'],['faithHTML','pantheon'],['skillsHTML','skills'],['loadoutHTML','gear'],['bagHTML','gear'],['heartforgeHTML','hforge'],
  ['psForgeHTML','hforge'],['brewHTML','brew'],['scarsHTML','scars'],['purseHTML','purse'],['loreHTML','lore'],['memorialHTML','mem'],['titlesHTML','titles'],
  ['recordsHTML','rec'],['playHTML','rec'],['deathLedgerHTML','rec'],['histHTML','hist'],['bestiaryHTML','bes'],['codexHTML','codex'],['helpHTML','help']];
const rich=()=>{ richState(); S.mode='town'; S.run=null; S.ti=S.ti||{}; S.ti.clr=Object.assign({},S.ti.clr,{0:1,1:1,2:1,3:1,4:1,5:1}); };
test('Homes: five top tabs, each with its pages; every old panel has one page, reached in two clicks from anywhere (and 1 more)',()=>steps(
  ['five top tabs, each with its pages; every old panel has one page, reached in two clicks from anywhere',()=>{
  eq(HOMES.length,5); eq(HOMES.map(H=>H.name).join(),'The Valley,The Army,The Necropolis,The Hero,The Ledger');
  const subs=HOMES.flatMap(H=>H.subs.map(x=>x[0])); eq(new Set(subs).size,subs.length,'each page in one home'); subs.forEach(k=>ok(HOME_PANEL[k],k+' draws'));
  OLD.forEach(([f,k])=>{ ok(typeof window[f]==='function'||typeof eval(f)==='function',f); ok(String(HOME_PANEL[k]).includes(f),f+' on '+k); });
  rich(); for(const H of HOMES) for(const x of homeSubs(H)){
    ui.tab='gates'; ok(ACTIONS.tab(H.id)!==false,H.id); eq(homeOf(ui.tab),H,'one click: '+H.name);
    const h=renderAll(H.id+' '+x[0]); ok(new RegExp('data-a="tab" data-k="'+x[0]+'"').test(h)||homeSubs(H).length===1,'its page button: '+x[0]);
    ACTIONS.tab(x[0]); eq(ui.tab,x[0],'two clicks: '+x[0]); const p=renderAll(x[0]); ok(new RegExp('data-k="'+H.id+'"[^>]*aria-selected="true"').test(p),x[0]+' lights its home'); }
  ui.tab='gates'; ACTIONS.tab('play'); eq(ui.tab,'rec','How I play folds into Records'); ACTIONS.tab('h-ledger'); eq(ui.tab,'rec','a home remembers its page');
}],
  ['closed pages stay hidden and fall back to the gates; old links (gsub, war, ledger) still land',()=>{
  fresh(); S.mode='town'; ui.tab='gates'; let h=renderAll('fresh');
  ['tower','rift','trial','war'].forEach(k=>ok(!new RegExp('data-k="'+k+'"').test(h),k+' hidden')); ok(ACTIONS.tab('tower')===undefined&&ui.tab==='gates','a closed page does not open');
  ui.tab='crypt'; renderAll('closed crypt'); eq(ui.tab,'gates','falls back');
  ACTIONS.gsub('valley'); eq(ui.tab,'vmap'); ACTIONS.gsub('open'); eq(ui.tab,'gates'); ACTIONS.tab('ledger'); eq(homeOf(ui.tab),HOMES[4]);
  rich(); ACTIONS.war(); ok(['war','gates'].includes(ui.tab)); ACTIONS.tab('gates'); eq(ui.gsub,'open');
}]
));

test('Homes: keys 1-5 pick a home and Shift+1-9 a page; the sheet says so',()=>{
  rich(); ui.tab='gear'; const h=renderAll('keys');
  HOMES.forEach((H,i)=>ok(new RegExp('data-k="'+H.id+'" aria-keyshortcuts="'+(i+1)+'"').test(h),H.id+' key '+(i+1)));
  const L=homeSubs(HOMES[3]); L.slice(0,9).forEach((x,i)=>ok(new RegExp('data-k="'+x[0]+'" aria-selected="(true|false)" aria-keyshortcuts="Shift\\+'+(i+1)+'"').test(h),x[0]+' Shift+'+(i+1)));
  ACTIONS.keys(); ok(/Shift\+1-9/.test(renderAll('sheet'))); ACTIONS.keys();
  if(window.__listeners){ ui.tab='gates'; const ev={key:'!',code:'Digit2',shiftKey:true,target:{tagName:'BODY'},preventDefault(){},ctrlKey:false,metaKey:false,altKey:false}; window.__listeners.keydown.forEach(f=>f(ev)); eq(ui.tab,'gates','no page under the key in a test DOM: nothing happens'); }
});
test('Town plan: every open building, the market, the Pit and the crypt stair are places; a click or Enter opens each; phones keep the strip',()=>{
  rich(); S.build=Object.assign({},S.build,{crypt:2,yard:PIT_YARD,library:1}); S.gold=0; ui.tab='town'; ui.tlist=false; VIEW.tmap='plan'; let h=renderAll('plan');
  const places=[...h.matchAll(/<g class="tp-p[^"]*" data-a="tsel" data-k="([a-z]+)" tabindex="0" role="button" aria-label="([^"]+)"/g)];
  const want=Object.keys(TOWN_PLAN).filter(tpOpen); eq(places.map(m=>m[1]).sort().join(),want.sort().join(),'one place per open spot');
  ok(want.includes('market')&&want.includes('pit')&&want.includes('stair'),'the square, the ring and the stair'); ok(/aria-label="Crypt, level 2/.test(h),'a label says name and level');
  ok(/class="village gs-vil tp-phone"/.test(h),'the strip stays for phones'); ok(/min-width:600px\)\{\.village\.tp-phone\{display:none\}/.test(window.__css)&&/max-width:599px/.test(window.__css),'shown under 600 px');
  const kd=t=>window.__listeners.keydown.forEach(f=>f({key:'Enter',code:'Enter',target:t,preventDefault(){},shiftKey:false,ctrlKey:false,metaKey:false,altKey:false}));
  for(const k of want){ ui.tab='town'; if(BUILD[k]){ ACTIONS.tsel(k); eq(ui.bsel,k,'click '+k); ok(new RegExp('data-k="'+k+'" tabindex="0" role="button" aria-label="[^"]*" aria-pressed="true"').test(renderAll(k)),k+' lit');
      ui.bsel=null; kd({tagName:'g',getAttribute:a=>a==='role'?'button':null,dataset:{a:'tsel',k}}); eq(ui.bsel,k,'Enter '+k); }
    else { ACTIONS.tsel(k); eq(ui.tab,TP_PAGE[k],'click '+k); ui.tab='town'; kd({tagName:'g',getAttribute:a=>a==='role'?'button':null,dataset:{a:'tsel',k}}); eq(ui.tab,TP_PAGE[k],'Enter '+k); } }
  S.unpaid={forge:1}; S.siege.dmg='crypt'; ui.tab='town'; h=renderAll('marks'); ok(/class="tp-p tp-b[^"]* tp-dmg[^"]*" data-a="tsel" data-k="crypt"/.test(h)&&/tp-smoke/.test(h),'a burnt building smokes'); ok(/class="tp-p tp-b[^"]* tp-up[^"]*" data-a="tsel" data-k="forge"/.test(h),'unpaid is grey');
  S.unpaid={}; S.siege.dmg=null; ACTIONS.tmap(); eq(VIEW.tmap,'list'); h=renderAll('list'); ok(!/class="tplan"/.test(h)&&/class="village gs-vil"/.test(h),'the list view keeps today\'s strip'); ACTIONS.tmap(); eq(VIEW.tmap,'plan');
  ACTIONS.tsel('nope'); ACTIONS.tsel('tower'); eq(ui.tab,'town','unknown places do nothing');
});
test('Codex by question: eight questions, each a path through pages that exist; a page on the path shows the next step',()=>{
  rich(); eq(CX_PATHS.length,8); const ids=CODEX.map(c=>c[0]); eq(ids[0],'ask','the questions come first');
  CX_PATHS.forEach(([q,L])=>{ ok(L.length>=3,q); L.forEach(([k,t])=>ok(ids.includes(k)&&codexSection(k)&&t,q+' -> '+k)); });
  ui.tab='codex'; ui.cx=null; let h=renderAll('front'); ok(/Codex &middot; Questions/.test(h)&&CX_PATHS.every(p=>h.includes(p[0].replace(/'/g,'&#39;'))||h.includes(p[0])),'the front page');
  const L=CX_PATHS[3][1]; ACTIONS.cxpath('3|'+L[0][0]); eq(ui.cx,L[0][0]); h=renderAll('path'); ok(h.includes('1 of '+L.length)&&new RegExp('data-a="cxpath" data-k="3\\|'+L[1][0]+'"').test(h),'where you are and the next page');
  ACTIONS.cxpath('3|'+L[L.length-1][0]); ok(/Back to the questions/.test(renderAll('end')),'the last step goes back'); ACTIONS.cx('ask'); eq(ui.cxp,null);
  ACTIONS.cxpath('9|basics'); ACTIONS.cxpath('0|nope'); eq(ui.cx,'ask','a bad step does nothing');
});
test('Hunt finds: the Board names every apprentice task (crypt, Pit, expedition) and links the Library page',()=>{
  rich(); if(!APPR_ON) return; S.build=Object.assign({},S.build,{library:2}); S.appr=[{n:'Ada',t:Object.keys(APPR_TEMPS)[0],o:Object.keys(APPR_FROM)[0],lvl:5,loy:60,army:[],log:[],task:{k:'exp',di:0}},{n:'Bo',t:Object.keys(APPR_TEMPS)[0],o:Object.keys(APPR_FROM)[0],lvl:5,loy:60,army:[],log:[],task:{k:'pit'}}];
  const h=apprBoardLine(); ok(h&&!/undefined/.test(h),h); ok(/1 on an expedition/.test(h)&&/1 training in the Pit/.test(h)); ok(/data-a="tab" data-k="library"/.test(h)); ok(trText('Apprentices: 1 on an expedition (set at the Library).')!=='Apprentices: 1 on an expedition (set at the Library).');
});
// the glossary: every wrong form, as a word, in everything a player reads
const WRONG=()=>Object.values(TERMS).flatMap(t=>t.wrong);
const hits=txt=>WRONG().filter(w=>new RegExp('(^|[^A-Za-z])'+w.replace(/[.*+?^${}()|[\]\\]/g,'\\$&')+'($|[^A-Za-z])').test(txt));
const visible=h=>h.replace(/ (data-[a-z]+|class|id|for|aria-labelledby|style)="[^"]*"/g,'');
test('Glossary: one word per thing; no wrong form in any page, the Codex, tips, titles or the road ahead',()=>{
  Object.entries(TERMS).forEach(([k,t])=>ok(t.en&&t.tr&&Array.isArray(t.wrong),k));
  rich(); const seen=[];
  for(const H of HOMES) for(const x of homeSubs(H)){ ui.tab=x[0]; const h=visible(renderAll(x[0])); const w=hits(h); if(w.length) seen.push(x[0]+': '+w.join()); }
  for(const [k] of CODEX){ const w=hits(visible(codexSection(k)||'')); if(w.length) seen.push('codex '+k+': '+w.join()); }
  TIPS.forEach(t=>{ const w=hits(t.t+' '+t.m); if(w.length) seen.push('tip '+t.id+': '+w.join()); });
  TITLES.forEach(t=>{ const w=hits(t.name+' '+(t.req||'')); if(w.length) seen.push('title '+t.id+': '+w.join()); });
  UNLOCK.forEach(u=>{ const w=hits(u.name+' '+u.hint); if(w.length) seen.push('road '+u.id+': '+w.join()); });
  Object.keys(BUILD).forEach(k=>{ const w=hits(BUILD[k].name+' '+BUILD[k].desc); if(w.length) seen.push('building '+k+': '+w.join()); });
  eq(seen.join(' | '),'','no wrong forms');
  ok(hits('Put it on the bench.').includes('bench'),'a planted form is caught'); eq(hits('the workbench').join(),'','a longer word is not');
  ok(BUILD.war.name==='War table'&&trText('War table')!=='War table','the War table is one place, in Turkish too');
});
test('Heavy pages: the bag pages at 30 with a slot filter it remembers; the bestiary opens one gate, the Collection one family',()=>{
  rich(); const ids=Object.keys(ITEM).filter(k=>!ITEM[k].uq); for(let i=0;i<120;i++) S.inv.push({u:++S.uid,id:ids[i%ids.length]});
  eq(BAG_PAGE,30); ui.tab='gear'; let h=renderAll('bag'); eq((bagHTML().match(/data-a="equip"/g)||[]).length,30,'a page of 30'); ok(h.length<200*1024,'the whole Gear page '+Math.round(h.length/1024)+' KB');
  ACTIONS.bagsl('weapon'); eq(VIEW.bag,'weapon'); h=bagHTML(); ok(!/data-a="equip"/.test(h)||[...h.matchAll(/data-a="equip" data-k="(\d+)"/g)].every(m=>ITEM[S.inv.find(it=>it.u===+m[1]).id].slot==='weapon'),'weapons only');
  ok(h.length<150*1024,'a filtered page is light: '+Math.round(h.length/1024)+' KB'); ACTIONS.bagsl('nope'); eq(VIEW.bag,'all');
  const b=bestiaryHTML(); ok(b.length<120*1024,'bestiary '+Math.round(b.length/1024)+' KB'); ok((b.match(/data-a="besg"/g)||[]).length>=DUNGEONS.length-1,'the other gates fold to one line');
  ACTIONS.besg('0'); ok(/data-a="besg" data-k="0" aria-expanded="true"/.test(bestiaryHTML()),'a gate opens on a press');
  ui.ttf='all'; const t=titlesHTML(); ok(t.length<80*1024,'Collection '+Math.round(t.length/1024)+' KB'); ok(/data-a="ttfam"/.test(t),'families fold');
});
})();

// ===== from 98-ux-b
// UX and onboarding, R18 PR B: a late-game save renders within budget, the save size is watched, damage colours stay apart
// for colour blindness, text size 90-130%, the phone's short battle log and tap-to-open tooltips.
(function(){
const {test,ok,eq,fresh,foe,arena,mkMinion,give,renderAll,TABS,richState}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
function lateSave(){   // the spec's fixture: 500+ items, 60 minions, every title, 200 Memorial names, a full History and three lost rooms
  richState(); const ids=Object.keys(ITEM).filter(id=>!ITEM[id].uq);
  while(S.inv.length<520) give(ids[S.inv.length%ids.length]); S.inv.forEach((it,i)=>{ if(i%2&&!ITEM[it.id].uq&&!it.ro) it.ro=rollItem(it.id,true); });
  const names=allNames().filter(n=>!TW_BOSS.includes(n));
  for(let i=S.army.length;i<40;i++) mkMinion({name:names[i%names.length],kind:names[i%names.length],lvl:30+i%20,lvl0:20,stage:i%4,traits:['thick','vicious']});
  S.reserve=S.reserve||[]; for(let i=0;i<20;i++){ const m=mkMinion({name:names[i],kind:names[i],lvl:25}); S.army.pop(); S.reserve.push(m); }
  S.memorial=Array.from({length:MEM_MAX},(_,i)=>({nick:'N'+i,name:'Tunnel Rat',kind:'Tunnel Rat',rk:0,st:i%3,lvl:10+i%40,day:i,tr:['thick'],role:'striker'}));
  S.lost=Array.from({length:LOST_N},(_,i)=>({d:30+i,g:i,room:2,lv:30,turns:Array.from({length:TJ_MAX},(_,j)=>[1+(j>>2),'Line '+j+' of a long fight in the dark.','']),hp:{1:[100,200,3,5]},foes:[{n:'Tunnel Rat',hp:5,mx:90}],fb:{n:'Tunnel Rat',k:'hit'}}));
  syncArmy(); S.mode='town'; return S;
}
const med=f=>{ f(); const t=[]; for(let i=0;i<5;i++){ const a=performance.now(); f(); t.push(performance.now()-a); } return t.sort((a,b)=>a-b)[2]; };
test('A late save: every tab renders within budget (Town and Army under 50 ms) and a battle turn under 16 ms',()=>{
  lateSave(); eq(S.army.length+S.reserve.length,60); ok(S.inv.length>=500); const got=[], K=window.LOTD_PERF_K||1;   // K: the Godot run (godot/port/tests.gd) allows more until the GDScript rules are fast (roadmap R54)
  for(const t of TABS){ ui.tab=t; const ms=med(()=>{ PAINTED.top=null; render(); }); got.push(t+' '+ms.toFixed(1)); ok(ms<K*(t==='town'||t==='army'?50:100),'tab '+t+': '+ms.toFixed(1)+' ms'); }
  arena([foe({hp:1e9}),foe({hp:1e9}),foe({hp:1e9})]); const turn=med(()=>{ S.player.hp=pMax(); act('strike'); }); ok(turn<K*16,'a battle turn: '+turn.toFixed(1)+' ms');
  if(K>1) console.log('render times (ms): '+got.join(', ')+', battle turn '+turn.toFixed(1));
  ok(TAB.size>0&&TAB.size<SAVE_WARN,'the save stays well under the warning: '+TAB.size);
});
test('A long bag shows '+'60 pieces at a time, with Show more',()=>{
  lateSave(); S.mode='town'; ui.tab='gear'; const eqN=h=>(h.match(/data-a="equip"/g)||[]).length; let h=renderAll('bag');
  eq(eqN(h),BAG_PAGE); ok(new RegExp('Show '+BAG_PAGE+' more \\('+(S.inv.length-BAG_PAGE)+' not shown\\)').test(h));
  ACTIONS.bagmore(); eq(eqN(renderAll('more')),2*BAG_PAGE); ui.bagN=1e4; h=renderAll('all'); eq(eqN(h),S.inv.filter(it=>it).length); ok(!/data-a="bagmore"/.test(h));
  ok(tr('Show 60 more (460 not shown)')!=='Show 60 more (460 not shown)','Turkish');
});
test('Saves stay bounded: History, Memorial, lost rooms and the turn journal keep their caps through a load',()=>{
  lateSave(); S.hist=Array.from({length:HIST_N+30},(_,i)=>({d:i,g:0,f0:0,f1:0,rooms:1,kills:1,xp:1,gold:1,items:0,raised:0,mod:null,res:'cleared'}));
  S.memorial=S.memorial.concat(S.memorial); S.lost=S.lost.concat(S.lost);
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.hist.length,HIST_N); ok(g.memorial.length<=MEM_MAX); eq(g.lost.length,LOST_N); ok(g.lost.every(x=>x.turns.length<=TJ_MAX));
  const r=arena([foe({hp:1e9})]); r.tj=[]; for(let i=0;i<TJ_MAX+40;i++) log('x'.repeat(400)); eq(r.tj.length,TJ_MAX); ok(r.tj.every(t=>t[1].length<=TJ_LINE));
});
test('Save size: the Settings page shows it; a large save and a refused write warn on every screen',()=>{
  fresh(5); ui.tab='settings'; let h=renderAll('settings'); ok(/Save size: [\d,]+ KB/.test(h));
  const keep=save; try{ save=()=>{}; TAB.size=SAVE_WARN+1e5; h=renderAll('big'); ok(/Your save is 4\.1 MB/.test(h)&&/large: download a save file/.test(h));
    TAB.size=1000; TAB.full=true; ui.tab='gates'; h=renderAll('full'); ok(/refused the last save/.test(h)); TAB.full=false; ok(!/refused the last save/.test(renderAll('ok')));
  } finally { save=keep; TAB.size=0; TAB.full=false; }
  const set=localStorage.setItem; try{ localStorage.setItem=()=>{ throw new Error('QuotaExceededError'); }; S.gold++; save(); ok(TAB.full,'a refused write is caught'); } finally { localStorage.setItem=set; } S.gold++; save(); ok(!TAB.full);
});
test('Damage colours: apart under protanopia, deuteranopia and tritanopia, never blue or purple, always with their glyph',()=>{
  const M={none:[1,0,0,0,1,0,0,0,1],prot:[.152286,1.052583,-.204868,.114503,.786281,.099216,-.003882,-.048116,1.051998],deut:[.367322,.860646,-.227968,.280085,.672501,.047413,-.01182,.04294,.968881],trit:[1.255528,-.076749,-.178779,-.078411,.930809,.147602,.004733,.691367,.3039]};
  const lin=c=>{ c/=255; return c<=.04045?c/12.92:Math.pow((c+.055)/1.055,2.4); }, rgb=h=>[1,3,5].map(i=>lin(parseInt(h.slice(i,i+2),16)));
  const lab=([r,g,b])=>{ [r,g,b]=[r,g,b].map(v=>Math.max(0,v)); const f=t=>t>.008856?Math.cbrt(t):7.787*t+16/116, X=f((r*.4124+g*.3576+b*.1805)/.95047), Y=f(r*.2126+g*.7152+b*.0722), Z=f((r*.0193+g*.1192+b*.9505)/1.08883); return [116*Y-16,500*(X-Y),200*(Y-Z)]; };
  for(const m in M){ const a=M[m], L=DT_IDS.map(t=>{ const [r,g,b]=rgb(DT_FX[t].c); return lab([a[0]*r+a[1]*g+a[2]*b,a[3]*r+a[4]*g+a[5]*b,a[6]*r+a[7]*g+a[8]*b]); });
    for(let i=0;i<L.length;i++) for(let j=i+1;j<L.length;j++){ const d=Math.hypot(L[i][0]-L[j][0],L[i][1]-L[j][1],L[i][2]-L[j][2]); ok(d>=12,m+': '+DT_IDS[i]+' and '+DT_IDS[j]+' '+d.toFixed(1)); } }
  for(const t of DT_IDS){ const [r,g,b]=[1,3,5].map(i=>parseInt(DT_FX[t].c.slice(i,i+2),16)/255), mx=Math.max(r,g,b), mn=Math.min(r,g,b), d=mx-mn;
    const hue=d?(mx===r?((g-b)/d)%6:mx===g?(b-r)/d+2:(r-g)/d+4)*60:0, sat=mx?d/mx:0; ok(!(sat>.2&&((hue+360)%360)>=190&&((hue+360)%360)<=300),'not blue or purple: '+t); }
  if(window.__css) for(const t of DT_IDS) ok(window.__css.includes('.dt-'+t+'{color:'+DT_FX[t].c+'}'),'the CSS class matches: '+t);
  fresh(30); ui.tab='gates'; ok(/Weak: <b class="dt dt-fire"><svg class="dtg"/.test(renderAll('gates')),'a type name carries its glyph');
});
test('Text size: five steps from 90% to 130%, kept by the view; the phone shows the short battle log',()=>{
  fresh(5); ui.tab='settings'; let h=renderAll('sizes'); for(const p of ['90%','100%','110%','120%','130%']) ok(h.includes('>'+p+'</button>'),p);
  ACTIONS.view('size|3'); ok(document.body.classList.contains('ts3')); eq(VIEW.size,3); ACTIONS.view('size|0'); ok(!document.body.classList.contains('ts3'));
  arena([foe({hp:1e6})]); for(let i=0;i<6;i++) log('line '+i); const w=window.innerWidth;
  try{ window.innerWidth=1200; ok(!/class="log short"/.test(renderAll('wide'))||FXS.on,'wide: the whole log'); window.innerWidth=360; ok(/class="log short"/.test(renderAll('phone')),'a phone: three lines and a toggle'); } finally { window.innerWidth=w; }
});
test('Tooltips on touch: a tap on text with a tooltip opens it; controls keep their own tap',()=>{
  const el=(title,ctl)=>({closest:sel=>sel==='[title]'?(title?{getAttribute:()=>title,closest:s=>ctl&&s.includes('button')?{}:null}:null):null});
  eq(tsheetFor(el('+20% HP')),'+20% HP'); eq(tsheetFor(el('Ready in 2 turns',true)),null,'a button'); eq(tsheetFor(el(null)),null);
});

})();

// ===== from 98-music-title
// Music themes, the title screen and the epilogues, R17 PR B (src/scenes.js, ui-screens.js titleHTML).
(function(){
const {test,ok,eq,near,fresh,setLvl,foe,arena,renderAll,bossFight}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
function mockCtx(){   // a stand-in AudioContext: counts the nodes a theme builds and the notes it schedules
  const n={osc:0,gain:0,filt:0,buf:0}, param=v=>({value:v||0,setValueAtTime(){},linearRampToValueAtTime(){},exponentialRampToValueAtTime(x){ if(!(x>0)) throw new Error('exp ramp to '+x); },setTargetAtTime(){},cancelScheduledValues(){}});
  const node=o=>Object.assign({connect(x){ return x; },disconnect(){}},o);
  return {n,currentTime:0,sampleRate:8000,destination:node({}),
    createOscillator(){ n.osc++; return node({type:'sine',frequency:param(440),detune:param(0),start(){},stop(){}}); },
    createGain(){ n.gain++; return node({gain:param(1)}); }, createBiquadFilter(){ n.filt++; return node({type:'lowpass',frequency:param(350),Q:param(1)}); },
    createDelay(){ return node({delayTime:param(0)}); }, createBuffer(c,len){ n.buf++; const d=new Float32Array(len); return {getChannelData:()=>d}; }, createBufferSource(){ return node({buffer:null,loop:false,start(){},stop(){}}); }};
}
const KEYS=()=>Object.keys(THEMES).filter(k=>k!=='tower').concat(['tower:0','tower:5','tower:12'],Object.keys(BOSS_THEME).map(n=>'boss:'+n),Object.keys(BOSS_THEME).map(n=>'boss:'+n+'|2'));
test('Themes: every gate, the town by its dread, Tower bands, the Rift and every boss have a full theme',()=>{
  for(let g=0;g<=6;g++) ok(THEMES['g'+g],'gate '+g); for(const b of DREAD_BANDS) ok(THEMES['town:'+b.id],'town '+b.id);
  for(const k of KEYS()){ const P=themeOf(k); ok(MODES[P.mode]&&P.root>20&&P.bpm>=30&&P.vol>0&&P.cut>0&&Array.isArray(P.motif)&&P.motif.length>=2&&P.motif.every(Number.isInteger),'theme '+k);
    ok(P.lead==null||VOICES[P.lead],'voice '+k); ok(P.pad==null||PADS[P.pad],'pad '+k); }
  eq(new Set([0,1,2,3,4,5,6].map(g=>THEMES['g'+g].mode+THEMES['g'+g].lead)).size,7,'seven gates, seven sounds');
  const g2=themeOf('g2'), kb=themeOf('boss:The Ember Knight'); eq(kb.motif.join(),g2.motif.join(),'a gate boss plays its gate\'s motif'); eq(kb.mode,'hm','in its own mode');
  const p2=themeOf('boss:The Ember Knight|2'); ok(p2.bpm>kb.bpm&&p2.root>kb.root&&p2.drum>kb.drum,'the second phase is faster, higher, with more drums');
  ok(themeOf('tower:3').root>themeOf('tower:0').root,'the Tower climbs a semitone every 10 floors'); ok(themeOf('rift').atonal);
  ok(themeOf('boss:The Gate Hound').motif.length>=4,'a boss of no gate has its own motif'); eq(themeOf('nowhere').name,'Town, uneasy');
});
test('Scenes: the gate you stand in, the town by dread, the Tower band, a boss and its second phase',()=>{
  fresh(20); S.mode='town'; ui.tab='gates'; ok(/^town:/.test(musicScene()));
  S.dread=90; S.siege=S.siege||{}; const want=typeof dreadOn==='function'&&dreadOn()?'town:'+dreadBand().id:'town:uneasy'; eq(musicScene(),want);
  S.tower.best=34; ui.tab='tower'; eq(musicScene(),'tower:3'); ui.tab='gates';
  arena([foe()],3); eq(musicScene(),'g3'); S.run.di=6; eq(musicScene(),'g6'); S.run.di=3; S.run.tw=57; eq(musicScene(),'tower:5'); delete S.run.tw; S.run.rift=1; eq(musicScene(),'rift'); delete S.run.rift;
  S.mode='town'; S.run=null; const b=bossFight(1,30); eq(musicScene(),'boss:'+b.base); b.phase2=true; eq(musicScene(),'boss:'+b.base+'|2');
  S.mode='siege'; eq(musicScene(),'town:terror'); S.mode='town'; S.run=null;
});
test('The engine builds every theme and schedules its motif, the same way each time',()=>{
  for(const k of KEYS()){ const c=mockCtx(); MUSIC.scene=k; const P=themeOf(k), n=musicGraph(c,P); ok(n.g&&n.src.length>=2,'graph '+k); const o0=c.n.osc;
    for(let t=0;t<12;t+=.35){ c.currentTime=t; musicTick(c,n,t,.35); }
    ok(c.n.osc>o0||!P.lead,'notes for '+k);
    const c2=mockCtx(), n2=musicGraph(c2,themeOf(k)); for(let t=0;t<12;t+=.35){ c2.currentTime=t; musicTick(c2,n2,t,.35); } eq(c2.n.osc,c.n.osc,'deterministic '+k); }
  MUSIC.scene=null; const c=mockCtx(), n=musicGraph(c,themeOf('g1')); n.next=0; c.currentTime=10; musicTick(c,n,10,.35); ok(n.next>=10,'a late timer skips ahead');
  ok(!/Math\.random/.test(musicTick.toString()+musicGraph.toString()+musicNote.toString()),'the music never touches the game\'s dice');
});
test('Music volume: its own, kept per browser, and touching it turns the music on',()=>{
  const was=MUSIC.on, v0=MUSIC.vol; MUSIC.on=false; musicSetVol(.3); near(MUSIC.vol,.3,1e-9); eq(localStorage.getItem('lotd-music-vol'),'0.3'); ok(MUSIC.on,'on');
  musicSetVol(5); eq(MUSIC.vol,1); musicSetVol(-1); eq(MUSIC.vol,0); ACTIONS.mvol('1'); near(MUSIC.vol,.1,1e-9);
  ui.tab='settings'; const h=renderAll('settings'); ok(/data-a="mvol"/.test(h)&&/10%/.test(h)&&/data-k="notitle"/.test(h));
  MUSIC.on=was; MUSIC.vol=v0; music();
});
test('Title screen: the drowned chapel, go on, a slot as a page, a new book; Enter closes it; Settings turns it off',()=>{
  fresh(12); S.day=9; ui.title=true; let h=renderAll('title'); ok(/class="title-screen"/.test(h)&&/Go on/.test(h)&&/Day 9 &middot; Level 12/.test(h)&&/A new book/.test(h)); ok(!/class="top"/.test(h),'no header');
  ok(!/NaN|undefined/.test(scTitle()));
  ACTIONS.titlego(); ok(!ui.title); h=renderAll('after'); ok(!/title-screen/.test(h));
  slotWrite(2); const day=S.day; S.day=20; ui.title=true; h=renderAll('slot'); ok(/data-a="titleslot" data-k="2"/.test(h));
  ACTIONS.titleslot('2'); ok(ui.title&&ui.confirm==='sl2','two presses'); h=renderAll('confirm'); ok(/Press again to open slot 2/.test(h)); ACTIONS.titleslot('2'); ok(!ui.title); eq(S.day,day,'loaded');
  ui.title=true; ACTIONS.titlenew(); ok(!ui.title&&ui.tab==='settings'&&ui.confirm==='new'); ui.confirm=null;
  const nt=VIEW.notitle; ACTIONS.view('notitle'); eq(VIEW.notitle,!nt); ACTIONS.view('notitle'); try{ localStorage.removeItem(slotKey(2)); }catch(e){}
  fresh(1); ui.title=true; h=renderAll('new'); ok(/Open the Ledger/.test(h)&&!/A new book<\/b>/.test(h)); ui.title=false;
});
test('Epilogues: each ending painted on its last page; none without backgrounds',()=>{
  for(const k of Object.keys(ENDINGS)){ const a=scEpilogue(k); ok(a.length>2000&&!/NaN|undefined/.test(a),k); }
  ok(scEpilogue('closed')!==scEpilogue('kept'));
  fresh(60); S.lastPage=1; S.ending={k:'kept',day:60,cycle:0,v:'The pen is still warm.'}; ok(/class="epi-art"/.test(lastPageHTML()));
  VIEW.nobg=true; ok(!/epi-art/.test(lastPageHTML())); VIEW.nobg=false; S.ending=null; S.lastPage=0;
});

})();
