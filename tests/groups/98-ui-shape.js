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
test('Homes: five top tabs, each with its pages; every old panel has one page, reached in two clicks from anywhere',()=>{
  eq(HOMES.length,5); eq(HOMES.map(H=>H.name).join(),'The Valley,The Army,The Necropolis,The Hero,The Ledger');
  const subs=HOMES.flatMap(H=>H.subs.map(x=>x[0])); eq(new Set(subs).size,subs.length,'each page in one home'); subs.forEach(k=>ok(HOME_PANEL[k],k+' draws'));
  OLD.forEach(([f,k])=>{ ok(typeof window[f]==='function'||typeof eval(f)==='function',f); ok(String(HOME_PANEL[k]).includes(f),f+' on '+k); });
  rich(); for(const H of HOMES) for(const x of homeSubs(H)){
    ui.tab='gates'; ok(ACTIONS.tab(H.id)!==false,H.id); eq(homeOf(ui.tab),H,'one click: '+H.name);
    const h=renderAll(H.id+' '+x[0]); ok(new RegExp('data-a="tab" data-k="'+x[0]+'"').test(h)||homeSubs(H).length===1,'its page button: '+x[0]);
    ACTIONS.tab(x[0]); eq(ui.tab,x[0],'two clicks: '+x[0]); const p=renderAll(x[0]); ok(new RegExp('data-k="'+H.id+'"[^>]*aria-selected="true"').test(p),x[0]+' lights its home'); }
  ui.tab='gates'; ACTIONS.tab('play'); eq(ui.tab,'rec','How I play folds into Records'); ACTIONS.tab('h-ledger'); eq(ui.tab,'rec','a home remembers its page');
});
test('Homes: closed pages stay hidden and fall back to the gates; old links (gsub, war, ledger) still land',()=>{
  fresh(); S.mode='town'; ui.tab='gates'; let h=renderAll('fresh');
  ['tower','rift','trial','war'].forEach(k=>ok(!new RegExp('data-k="'+k+'"').test(h),k+' hidden')); ok(ACTIONS.tab('tower')===undefined&&ui.tab==='gates','a closed page does not open');
  ui.tab='crypt'; renderAll('closed crypt'); eq(ui.tab,'gates','falls back');
  ACTIONS.gsub('valley'); eq(ui.tab,'vmap'); ACTIONS.gsub('open'); eq(ui.tab,'gates'); ACTIONS.tab('ledger'); eq(homeOf(ui.tab),HOMES[4]);
  rich(); ACTIONS.war(); ok(['war','gates'].includes(ui.tab)); ACTIONS.tab('gates'); eq(ui.gsub,'open');
});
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
