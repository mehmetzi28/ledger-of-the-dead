// ===== from 19-saves
// Saves tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Saves: save and load bring back the same game; closing the tab mid-run counts as walking out (watch spent, run gone) (and 3 more)',()=>steps(
  ['save and load bring back the same game',()=>{
  const s=richState(); S.mode='town'; save(); const before=canon(JSON.parse(localStorage.getItem(SAVE_KEY))); S=null; loadGame();
  const d=firstDiff(JSON.parse(before),JSON.parse(canon(S))); eq(d,null,'differs at');
}],
  ['closing the tab mid-run counts as walking out (watch spent, run gone)',()=>{
  startRun(0); eq(S.watches,2); S.player.hp=1; const snap=snapshot(); eq(snap.mode,'town'); eq(snap.run,null); eq(snap.player.hp,pMax()); eq(S.mode,'battle','the live game is untouched');
  save(); S=null; loadGame(); eq(S.mode,'town'); eq(S.watches,2); eq(S.player.hp,pMax());
}],
  ['loading after the last watch ends the day',()=>{ S.watches=0; save(); S=null; loadGame(); eq(S.day,2); eq(S.watches,WATCHES); }],
  ['old v1 saves migrate stat names and get skill points',()=>{
  const g=normalizeSave({v:1,player:{lvl:5,stats:{might:9,vigor:7,intellect:6,will:5}}}); eq(g.v,2); eq(g.player.stats.strength,9); eq(g.player.stats.constitution,7); eq(g.player.stats.intelligence,6); eq(g.player.sp,4); eq(g.player.stats.might,undefined);
  eq(normalizeSave({v:2,player:{lvl:5,sp:1}}).player.sp,1,'existing points kept');
}],
  ['junk is rejected',()=>{ [null,undefined,'x',5,[],{},{player:{}},{v:2,player:{lvl:0}},{v:3,player:{lvl:2}},{v:2,player:{lvl:'9'}}].forEach((x,i)=>eq(normalizeSave(x),null,'case '+i)); }]
));

test('Saves: damaged saves are repaired; an unreadable save is kept aside and a new game starts; a bad load never replaces the current game',()=>steps(
  ['damaged saves are repaired',()=>{
  const g=normalizeSave({v:2,uid:3,gold:NaN,player:{lvl:3.7,xp:'a',stats:{strength:'x'},skills:{spear:1,fly:2}},
    inv:[{u:50,id:'0-wa'},{u:51,id:'nope'},null],equip:{weapon:{u:9,id:'bad'}},army:[{role:'striker',lvl:2,rankI:0,name:'Imp',traits:['vicious','fake'],stage:9},{role:'wizard',lvl:1,rankI:0}],
    trophies:{'Tunnel Rat':2.6,'Fake':3,'Imp':-1},belt:{hp:99,mp:-1},bagLv:99,salts:-4,shop:{day:1,stock:[{id:'nope'}]},quest:'x'});
  eq(g.player.lvl,3); eq(g.player.xp,0); eq(g.player.stats.strength,4); eq(Object.keys(g.player.skills).join(),'spear'); eq(g.gold,0);
  eq(g.inv.length,1); eq(g.equip.weapon,null); eq(g.army.length,1); eq(g.army[0].traits.join(),'vicious'); eq(g.army[0].stage,STAGE_MAX); eq(g.army[0].uid,51); eq(g.uid,51);
  eq(canon(g.trophies),canon({'Tunnel Rat':2})); eq(g.belt.hp,BELT_MAX); eq(g.belt.mp,0); eq(g.bagLv,BAG_COST.length); eq(g.salts,0); eq(g.shop,null); eq(g.quest.kills,0); eq(g.mode,'town');
  ok(adoptSave(g),'the repaired save loads'); invariants('repaired save');
}],
  ['an unreadable save is kept aside and a new game starts',()=>{
  localStorage.setItem(SAVE_KEY,'{not json'); S.day=9; loadGame(); eq(S.day,1); eq(localStorage.getItem(SAVE_KEY+'-broken'),'{not json'); ok(S.notices.some(n=>n.c==='bad'));
}],
  ['a bad load never replaces the current game',()=>{
  S.day=7; const cur=S; ok(!adoptSave({v:2,player:{lvl:1e308}}),'impossible numbers'); ok(S===cur); ok(!adoptSave('junk')); ok(!importCode('LOTD1:@@@')); ok(!importCode('hello')); ok(!importCode('')); ok(S===cur); eq(S.day,7);
}]
));

test('Saves: three save slots write, read, load and delete; save codes round-trip, even with non-English text; a full browser storage does not crash the game',()=>steps(
  ['three save slots write, read, load and delete',()=>{
  S.gold=321; ok(slotWrite(1)); ok(slotRead(1)); eq(slotRead(1).data.gold,321); eq(slotRead(2),null);
  S.gold=0; ok(slotLoad(1)); eq(S.gold,321); slotDelete(1); eq(slotRead(1),null); ok(!slotLoad(1));
  arena([foe()]); ok(!slotWrite(2),'no slot saves mid-run'); localStorage.setItem(slotKey(3),'{"data":{"bad":1}}'); eq(slotRead(3),null);
}],
  ['save codes round-trip, even with non-English text',()=>{
  S.gold=4321; mkMinion({nick:'Çağrı Ğü 墓'}); const code=exportCode(); ok(code.startsWith(CODE_TAG)); S.gold=0; S.army=[];
  ok(importCode(' '+code.slice(0,20)+'\n'+code.slice(20)+' '),'whitespace is ignored'); eq(S.gold,4321); eq(S.army[0].nick,'Çağrı Ğü 墓');
}],
  ['a full browser storage does not crash the game',()=>{
  if(!NODE) return; const orig=localStorage.setItem; localStorage.setItem=()=>{ throw new Error('QuotaExceeded'); };
  try{ save(); eq(slotWrite(1),false); eq(storageOk(),false); }finally{ localStorage.setItem=orig; } ok(storageOk());
}]
));

test('Saves: a poisoned save code cannot put markup in the page or break a tab; item and minion ids stay unique after loading',()=>steps(
  ['a poisoned save code cannot put markup in the page or break a tab',()=>{
  richState(); S.mode='town'; S.run=null; const X='<i>X</i>', g=JSON.parse(JSON.stringify(S)), m=mkMinion({nick:'Tw'});
  g.hist.push({d:1,g:999,res:'cleared',rooms:1},{d:2,g:0,res:X,rooms:1},{d:3,g:0,res:'left',rooms:X,kills:X,xp:-5,gold:{},items:null,raised:[]});
  g.kills={'Tunnel Rat':X,'Imp':-1}; g.ti=Object.assign({},g.ti,{got:{d_raise1:X},bosses:X}); g.equip.zz=X;
  g.army.push(Object.assign(JSON.parse(JSON.stringify(m)),{uid:9999,tw:30,rankI:X,eq:X}));
  let ok1; try{ ok1=importCode(CODE_TAG+btoa(unescape(encodeURIComponent(JSON.stringify(g))))); }catch(e){ ok(false,'importCode threw: '+e.message); }
  ok(ok1,'the repaired code loads'); eq(S.hist[S.hist.length-1].rooms,0); ok(!S.hist.some(h=>h.g===999||h.res===X)); eq(S.army.find(x=>x.uid===9999).rankI,twRank(30));
  for(const t of ['hist','bes','titles','army','town']){ ui.tab=t; const h=renderAll('poisoned '+t); ok(!h.includes('<i>X'),t); }
}],
  ['item and minion ids stay unique after loading',()=>{
  const g=normalizeSave({v:2,uid:1,player:{lvl:2},inv:[{u:5,id:'0-wa'}],army:[{role:'striker',lvl:2,rankI:0,name:'Imp',uid:9}]}); adoptSave(g); eq(S.uid,9); const it=addItem('0-ta'); eq(it.u,10);
}]
));

})();

// ===== from 35-music-display-save-files
// Music, Display, Save Files tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Music: a switch in Settings, remembered; picks a scene; silent without Web Audio',()=>{
  const was=MUSIC.on; ok(/^town:(calm|uneasy|afraid|terror)$/.test(musicScene())); ui.tab='tower'; ok(/^tower:\d+$/.test(musicScene())); ui.tab='gates'; arena([foe()]); eq(musicScene(),'g0'); flee(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); startTower(1); eq(musicScene(),'tower:0'); flee();
  ACTIONS.music(); eq(MUSIC.on,!was); eq(localStorage.getItem('lotd-music'),MUSIC.on?'on':'off'); music(); ACTIONS.music(); eq(MUSIC.on,was); ok(/data-a="music"/.test((ui.tab='settings',renderAll('settings'))));
});
test('Display: text size, reduced motion and high contrast apply and are remembered',()=>{
  const keep=Object.assign({},VIEW);
  try{ ACTIONS.view('size|2'); eq(VIEW.size,2); ok(document.body.classList.contains('ts2')); ACTIONS.view('size|9'); eq(VIEW.size,3,'clamped at 130%'); ok(document.body.classList.contains('ts3')); ACTIONS.view('size|0'); ok(!document.body.classList.contains('ts2')); ACTIONS.view('size|-1'); eq(VIEW.size,-1,'compact'); ok(document.body.classList.contains('compact')); ACTIONS.view('size|-5'); eq(VIEW.size,-1,'clamped low'); ui.tab='settings'; ok(/data-k="size\|-1"[^>]*aria-pressed="true">90%/.test(renderAll('compact'))); ACTIONS.view('size|0'); ok(!document.body.classList.contains('compact'));
    const c=VIEW.calm; ACTIONS.view('calm'); eq(VIEW.calm,!c); eq(document.body.classList.contains('calm'),VIEW.calm); ACTIONS.view('hc'); ok(document.body.classList.contains('hc')||!VIEW.hc);
    eq(JSON.parse(localStorage.getItem('lotd-view')).size,0); ui.tab='settings'; ok(/data-a="view" data-k="size\|1"/.test(renderAll('display'))); }
  finally{ Object.assign(VIEW,keep); saveView(); applyView(); }
});
test('Save files: a save file round-trips, plain JSON saves load too, junk is refused',()=>{
  S.gold=777; const code=exportCode(); S.gold=0; ok(importText('\n'+code+'\n')); eq(S.gold,777);
  S.gold=5; ok(importText(JSON.stringify(Object.assign(JSON.parse(JSON.stringify(S)),{gold:42})))); eq(S.gold,42);
  const cur=S; ok(!importText('hello')); ok(!importText('')); ok(!importText('{"v":9}')); ok(S===cur);
  ui.file={name:'save.txt',text:code}; S.gold=1; ACTIONS.loadfile(); eq(S.gold,1,'asks first'); ACTIONS.loadfile(); eq(S.gold,777); eq(ui.file,null);
  ui.file={name:'bad.txt',text:'nope'}; ACTIONS.loadfile(); ACTIONS.loadfile(); eq(ui.msg.c,'bad'); ACTIONS.dlsave(); ok(ui.msg); ui.tab='settings'; ok(/data-a="dlsave"/.test(renderAll('save files')));
});

})();

// ===== from 47-safety
// Safety tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Safety: another tab saving stops this tab from saving until you load the newer save (and 2 more)',()=>steps(
  ['another tab saving stops this tab from saving until you load the newer save',()=>{
  if(!NODE) return; const ls=window.__listeners['w:storage']; ok(ls&&ls.length,'listens for other tabs');
  save(); const mine=localStorage.getItem(SAVE_KEY); S.gold=123;
  try{ ls[0]({key:SAVE_KEY,newValue:'{"other":1}'}); ok(TAB.blocked); save(); eq(localStorage.getItem(SAVE_KEY),mine,'no overwrite while blocked');
    ok(/data-a="tabsync"/.test(renderAll('blocked'))); ACTIONS.tabsync(); ok(!TAB.blocked); }
  finally{ TAB.blocked=false; }
  ls[0]({key:'lotd-view',newValue:'{}'}); ok(!TAB.blocked,'other keys are ignored');
}],
  ['an unchanged game is not written again, but a cleared save is written back',()=>{
  save(); const a=localStorage.getItem(SAVE_KEY); let writes=0; const set=localStorage.setItem; localStorage.setItem=function(k,v){ if(k===SAVE_KEY) writes++; return set.call(this,k,v); };
  try{ save(); save(); eq(writes,0,'nothing changed'); S.gold+=5; save(); eq(writes,1,'a change is saved'); localStorage.removeItem(SAVE_KEY); save(); eq(writes,2,'a missing save is written back'); ok(localStorage.getItem(SAVE_KEY)); }
  finally{ localStorage.setItem=set; }
  ok(a);
}],
  ['a pasted save code cannot put markup into the page (notices, memorial names)',()=>{
  const g=JSON.parse(JSON.stringify(S)); g.notices=[{m:'<img src=x onerror=alert(1)>',c:'x" onclick='}];
  g.memorial=[{nick:'Bob',name:'<svg onload=alert(2)>',kind:'Rat',rk:0,lvl:1,st:0,tr:[],role:'striker',day:1}];
  ok(importCode('LOTD1:'+btoa(unescape(encodeURIComponent(JSON.stringify(g))))),'imports'); eq(S.notices[0].c,'info');
  ok(!/<img/.test(notesHTML()),'notices'); ok(!/<svg onload/.test(memorialHTML()),'memorial');
}]
));

test('Unique sets: seven trios of one weapon, armor and relic; every unique but the abbey\'s Ledger-Chain belongs to exactly one (and 1 more)',()=>steps(
  ['seven trios of one weapon, armor and relic; every unique but the abbey\'s Ledger-Chain belongs to exactly one',()=>{
  eq(USET.length,7); const all=Object.values(ITEM).filter(d=>d.uq&&d.id!=='u'+ABBEY).map(d=>d.id), used=USET.flatMap(u=>u.ids);
  eq(new Set(used).size,used.length,'no unique in two sets'); eq(used.slice().sort().join(),all.slice().sort().join(),'every unique is in a set');
  USET.forEach(u=>{ eq(u.ids.map(id=>ITEM[id].slot).sort().join(),'armor,relic,weapon',u.name); eq(ITEM[u.ids[0]].uset,USET.indexOf(u)); ok(buffTxt(u.b[2])&&buffTxt(u.b[3]),u.name+' text'); });
}],
  ['two and three worn pieces add their bonuses, on top of the gate set',()=>{
  setLvl(40); const P=S.player; const m0=pMana(), r0=G('raise'), mp0=G('mpow');
  const wearU=id=>{ const it=addItem(id,null); equip(it.u); };
  wearU('u0'); eq(usetCount(0),1); eq(G('raise')-r0,ITEM.u0.stats.raise||0,'one piece: no set bonus');
  wearU('u1'); eq(usetCount(0),2); eq(G('raise'),r0+(ITEM.u0.stats.raise||0)+(ITEM.u1.stats.raise||0)+USET[0].b[2].raise,'two pieces');
  const d0=xb('dmgp'); wearU('u2'); eq(usetCount(0),3); eq(xb('dmgp')-d0,USET[0].b[3].dmgp,'three pieces'); eq(xb('xpp'),titleB('xpp')+USET[0].b[3].xpp);
  ok(P.hp<=pMax()&&P.mana<=pMana()); invariants('uset');
  unequip('weapon'); eq(usetCount(0),2); eq(xb('dmgp'),d0,'the 3-piece bonus goes with the third piece');
  const it=addItem('w10',null); equip(it.u); const it2=addItem('w11',null); equip(it2.u); eq(usetCount(5),2); eq(usetCount(0),1,'only its armor is still worn'); ok(xb('hpp')>=USET[5].b[2].hpp);
}]
));

test('Unique sets: item cards, the equipment panel and the Codex show them',()=>{
  const a=addItem('w1',null), b=addItem('w2',null); equip(a.u); equip(b.u); const c=give('w3');
  ok(/Unique set: <b>Wardens&#39;|Unique set: <b>Wardens'/.test(itemCard(c,''))&&/\(2\/3 worn\)/.test(itemCard(c,'')));
  ui.tab='gates'; ok(/uset-on">Wardens/.test(renderAll('panel'))); ui.tab='codex'; ACTIONS.cx('sets'); const h=renderAll('codex'); USET.forEach(u=>ok(h.includes(u.name.replace("'","'")),u.name)); ok(/Worn 2\/3/.test(h));
});
test('Army: the rename box keeps what you typed across a redraw, cleaned (bug found in review)',()=>{
  const m=mkMinion({}); ui.tab='army'; ACTIONS.renameo(String(m.uid)); ui.rn='Half-typed'; ok(/id="rn"[^>]*value="Half-typed"/.test(renderAll('redraw')),'shows the typed text');
  ui.rn='<b>"x"</b>'; const h=renderAll('dirty'); ok(/value="bxb"/.test(h)&&!/value="<b>/.test(h),'never raw HTML in the box');
});
test('Saves: a damaged fusion count is clamped, so the two-fusion limit holds (bug found in review)',()=>{
  const a=mkMinion({role:'striker'}), b=mkMinion({role:'striker'}); a.fused='1'; b.fused=-3;
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.army[0].fused,1); eq(g.army[1].fused,0); a.fused=7; eq(normalizeSave(JSON.parse(JSON.stringify(S))).army[0].fused,FUSE_MAX);
  const c=mkMinion({}); eq('fused' in normalizeSave(JSON.parse(JSON.stringify(S))).army[2],false,'never fused: no field added');
});
test('Screens: the Town tab, bounty board, salvage and enchanting appear only once they matter',()=>{
  ui.tab='gates'; let h=renderAll('new game'); ok(!/data-k="town"/.test(h)&&!/The Board/.test(h),'hidden at the start');
  const it=give('2-wa'); ui.tab='gear'; h=renderAll('gear'); ok(!/data-a="salvage"/.test(h)&&!/data-a="ench"/.test(h)&&!/ dust</.test(h));
  ui.tab='town'; renderAll('locked town'); eq(ui.tab,'gates','a closed tab falls back to the gates');
  setLvl(6); S.ti=S.ti||{}; S.ti.clr={0:1}; ui.tab='gates'; h=renderAll('one clear'); ok(!/data-k="town"/.test(h)&&!/The Board/.test(h),'one clear is not enough, whatever the level'); setLvl(1);
  S.ti.clr={0:1,1:1}; h=renderAll('after two clears'); ok(townOpen()&&/The Board/.test(h)); ui.tab='market'; ok(/data-k="town"/.test(renderAll('the Necropolis')),'R40: Buildings in the Necropolis'); ui.tab='gates'; ok(TIPS.find(t=>t.id==='townopen').when());
  ui.tab='gear'; ok(/data-a="salvage"/.test(renderAll('a clear and spare gear')),'R38: the workbench opens on the first gear that wants it');
  PACE_ON=false; try{ ok(!/data-a="salvage"/.test(renderAll('still early'))); S.dust=1; ok(/data-a="salvage"/.test(renderAll('with dust'))); S.dust=0; setLvl(6); ok(/data-a="ench"/.test(renderAll('level 6'))); } finally { PACE_ON=true; }
});
})();

// ===== from 48-late-game-backups-previews
// Late Game, Backups, Previews tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Curses: after the Throne falls, a cursed gate\'s foes rise to five levels below you; before that, and in plain gates, they do not',()=>{
  setLvl(40); S.ti={clr:{0:1}}; S.mod={day:S.day,gi:0,id:'fury'}; S.watches=3; startRun(0); eq(curseRise(0),0,'Throne not cleared yet'); const lv0=S.run.enemies[0].lvl; flee();
  S.ti.clr[5]=1; S.mod={day:S.day,gi:0,id:'fury'}; S.watches=3; startRun(0); eq(curseRise(0),40-CURSE_GAP-RK[0].lv); ok(S.run.enemies.every(e=>e.lvl>=40-CURSE_GAP),'foes rose'); ok(S.run.enemies[0].lvl>lv0); flee();
  S.mod={day:S.day,gi:1,id:'fury'}; S.watches=3; startRun(0); eq(curseRise(0),0,'a plain gate stays as it is'); flee();
  ui.tab='gates'; S.mod={day:S.day,gi:0,id:'horde'}; ok(/&middot; Foes Lv 35</.test(renderAll('gate card')));
});
test('Tower: the climb steepens faster past floor 60 (the Soul Tether ended one-shots), and the recommended level tells the truth',()=>{
  eq(twHpF(60),60); eq(twAtkF(60),60); eq(twHpF(100),120); eq(twAtkF(100),120); eq(towerStats(100,60,1,1,false,false).atk,Math.max(1,Math.round(3.2*TW.atk0*Math.pow(1+TW.atkG,119)*DIFF.atk*(1+.12*59))),'floor 100 attacks like a straight floor 120');
  eq(recLv(20),20); eq(recLv(60),40); eq(recLv(90),76); eq(recLv(100),88); for(let f=2;f<=200;f++) ok(recLv(f)>=recLv(f-1),'never drops at floor '+f);
  eq(towerStats(30,20,1,1,false,false).hp,Math.round(14*TW.hp0*Math.pow(1+TW.hpG,29)*DIFF.hp*(1+.16*19)),'floors up to 60 are unchanged');
});
test('Saves: the first save of each day is kept as an earlier autosave (three at most), and can be restored',()=>{
  TAB.bakDay=null; TAB.last=null; for(let i=1;i<=BAK_N;i++) localStorage.removeItem(bakKey(i));
  S.gold=1; save(); eq(bakRead(1).day,1); S.gold=2; save(); eq(bakRead(1).data.gold,1,'once per day');
  for(let d=0;d<4;d++){ endDay(); S.gold=10+d; save(); } eq(bakRead(1).day,5); eq(bakRead(3).day,3); eq(localStorage.getItem(bakKey(4)),null,'only three');
  arena([foe()]); const n=S.day; endDay(); save(); ok(bakRead(1).day!==S.day||S.mode==='town','no backup from inside a fight'); flee();
  ui.tab='settings'; let h=renderAll('settings'); ok(/Earlier autosaves/.test(h)&&/data-a="bakload" data-k="3"/.test(h)); const b3=bakRead(3).data;
  ACTIONS.bakload('3'); eq(ui.confirm,'bl3','asks first'); ACTIONS.bakload('3'); eq(S.day,b3.day); eq(S.gold,b3.gold); ok(/Restored/.test(ui.msg.m));
});
test('Stats: each + button previews what the next point gives, from the real formulas',()=>{
  const P=S.player; P.pts=3; const h=renderAll('preview'); const a=pAtk(), m=pMax();
  ok(/Next point: Strike \+[23], crit \+0.5%/.test(h)); ok(/minion attack \+1.3%/.test(h),'Strength: minion attack'); ok(/Next point: Max HP \+5, damage taken -0.25%, healing received \+1.5%/.test(h)); ok(/Ward \+3, skill damage \+2%, minion attack \+1.2%/.test(h)); ok(/raise \+1.1%/.test(h),'Will follows RAISE_WILL');
  P.stats.strength=4; ok(!/armor pierce/.test(statGain('strength')),'4 to 5: no new piercing'); P.stats.strength=5; ok(/armor pierce \+1%/.test(statGain('strength')),'5 to 6: +1% piercing'); P.stats.strength=4;
  eq(trText('Next point: Strike +2, crit +0.5%, armor pierce +1%'),'Sonraki puan: Vuruş +2, kritik +%0.5, zırh delme +%1'); eq(trText('Next point: Max HP +5, damage taken -0.25%, healing received +1.5%'),'Sonraki puan: Azami Can +5, alınan hasar -%0.25, alınan iyileşme +%1.5'); eq(trText('minion attack +1.3%'),'hizmetkâr saldırısı +%1.3');
  eq(trText('Next point: Mana +6, Siphon +3, Ward +3, skill damage +1%'),'Sonraki puan: Mana +6, Emme +3, Kalkan +3, yetenek hasarı +%1'); eq(trText('Next point: Mana +3, Slots +1, raise +1.1%, minions +2%'),'Sonraki puan: Mana +3, Ordu yeri +1, diriltme +%1.1, hizmetkârlar +%2');
  eq(pAtk(),a,'previewing changes nothing'); eq(pMax(),m);
  P.pts=0; ok(!/Next point/.test(renderAll('no points')));
});
test('Accessibility: an item\'s gate set is spelled out for screen readers',()=>{ ok(/class="sr"> &middot; gate B set/.test(itemCard(give('3-wa'),''))); ok(!/class="sr"/.test(itemCard(give('u0'),''))); });
test('Titles: gate-farming titles ask for fewer clears, and Keeper of the Ledger leaves the wardens out',()=>{
  eq(TITLE.m0.req,'Clear the Rat Warren 10 times.'); S.ti={clrN0:10}; ok(TITLE.m0.ok()); eq(TITLE.m5.req,'Clear the Throne of Ash 25 times.');
  allNames().forEach(n=>{ if(!TW_BOSS.includes(n)) S.kills[n]=KNOW_AT; }); ok(TITLE.d_all.ok(),'no warden kills needed');
});

})();
