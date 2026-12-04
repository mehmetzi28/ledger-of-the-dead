// ===== from 28-history
// History tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('History: every way out of a run is recorded with its numbers; Tower runs record their floors; only the last 20 runs are kept (and 2 more)',()=>steps(
  ['every way out of a run is recorded with its numbers',()=>{
  arena([foe({hp:1})]); fix(.5); act('strike'); returnTown(); let h=S.hist[S.hist.length-1]; eq(h.res,'left'); eq(h.rooms,1); eq(h.kills,1); ok(h.xp>0&&h.gold>0); eq(h.g,0);
  arena([foe()]); flee(); eq(S.hist[S.hist.length-1].res,'fled');
  arena([foe({atk:1e6})]); S.player.hp=1; act('strike'); returnTown(); eq(S.hist[S.hist.length-1].res,'fell');
  const P=S.player; P.stats.strength=400; P.stats.constitution=300; P.hp=pMax(); S.watches=3; startRun(0); let n=0; while(n++<300&&!(S.mode==='raise'&&S.run.cleared)){ if(S.mode==='battle') act('strike'); else descend(); } returnTown();
  h=S.hist[S.hist.length-1]; eq(h.res,'cleared'); eq(h.rooms,4);
  const L=S.life; eq(L.runs,4); eq(L.clears,1); eq(L.deaths,1); eq(L.fled,1); eq(L.rooms,5); ok(L.kills>=5); eq(L.gold,S.hist.reduce((a,x)=>a+x.gold,0));
}],
  ['Tower runs record their floors; only the last 20 runs are kept',()=>{
  setLvl(30); S.tower.best=20; startTower(11); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); descend(); S.run.enemies=[foe({hp:0,dead:true})]; roomWon(); returnTown();
  const h=S.hist[0]; eq(h.g,-1); eq(h.f0,11); eq(h.f1,12); eq(h.rooms,2);
  for(let i=0;i<30;i++){ S.watches=3; startRun(0); flee(); } eq(S.hist.length,HIST_N); eq(S.life.runs,31);
}],
  ['closing the tab mid-run records it in the save, not twice',()=>{
  startRun(0); const snap=snapshot(); eq(snap.hist.length,1); eq(snap.life.runs,1); eq(S.hist.length,0,'live game untouched');
  save(); S=null; loadGame(); eq(S.hist.length,1); eq(S.life.runs,1);
}],
  ['lifetime totals survive New Game+, damaged history is cleaned',()=>{
  S.life.runs=50; S.ti={clr:{5:1}}; ok(startNGP()); eq(S.life.runs,50); eq(S.hist.length,0);
  const g=normalizeSave({v:2,player:{lvl:2},hist:[{d:1,g:0,res:'left'},null,'x',{d:'a'}],life:{runs:'x',kills:5,bogus:9}}); eq(g.hist.length,1); eq(g.life.runs,0); eq(g.life.kills,5); eq(g.life.bogus,undefined);
}]
));

test('History: the History tab renders',()=>{ ui.tab='hist'; ok(/No runs yet/.test(renderAll('empty history'))); richState(); ui.tab='hist'; const h=renderAll('full history'); ok(/Hell Tower, floor/.test(h)&&/Drought/.test(h)); });

test('History: a run keeps its turns, boss, best minion, level, damage, omen and curse; old runs render without them',()=>{
  const P=S.player; P.stats.strength=400; P.stats.constitution=300; P.hp=pMax(); mkMinion({nick:'Gnaw',lvl:7,hf:40}); S.omen={day:S.day,id:'paletide'}; S.watches=3; startRun(0); let n=0;
  while(n++<300&&!(S.mode==='raise'&&S.run.cleared)){ if(S.mode==='battle') act('strike'); else descend(); } const tt=S.run.tt; returnTown();
  const h=S.hist[S.hist.length-1]; eq(h.res,'cleared'); eq(h.tt,tt); ok(h.tt>0); ok(h.bo[0].includes(DUNGEONS[0].boss[0]),h.bo[0]); eq(h.bo[1],1,'the boss fell'); eq(h.mvp[0],'Gnaw'); eq(h.lv,P.lvl); ok(h.dd>0&&h.mh>0&&h.mh<=h.dd); eq(h.om,'paletide');
  const L=S.life; eq(L.wn,1); eq(L.wt,1); eq(L.stk,1); eq(L.cn,1); eq(L.ct,tt);
  arena([foe()]); flee(); eq(S.life.stk,0,'a flight breaks the streak'); eq(S.life.wt,2);
  S.hist.push({d:1,g:1,f0:0,f1:0,rooms:2,kills:3,xp:5,gold:6,items:0,raised:0,mod:'drought',res:'left'}); S.life.souls=4;
  ui.tab='hist'; const html=renderAll('history details'); ok(html.includes('Lifetime analytics')&&html.includes('Win rate')&&html.includes('Souls harvested')&&html.includes('h-det'));
  ok(html.includes('Favorite gate')&&html.includes(DUNGEONS[0].name)); eq(trText('Lifetime analytics')!=='Lifetime analytics',true);
  const g=normalizeSave({v:2,player:{lvl:2},hist:[{d:1,g:0,res:'left',bo:'x',mvp:[3],om:5,tt:-1,dd:'a'},{d:2,g:0,res:'cleared',bo:['Rat King',1],tt:9}]}); eq(g.hist.length,2);
  ok(!('bo' in g.hist[0])&&!('mvp' in g.hist[0])&&!('om' in g.hist[0])&&!('tt' in g.hist[0])&&!('dd' in g.hist[0]),'damaged details dropped'); eq(g.hist[1].tt,9); eq(g.hist[1].bo[0],'Rat King');
  const old=normalizeSave({v:2,player:{lvl:2},life:{runs:5,clears:2}}); eq(old.life.wn,0); eq(old.life.souls,0);
});
test('History: souls harvested and a boss left standing are written down',()=>{
  setLvl(20); const b=foe({boss:true,hp:1e6}); arena([b]); S.run.souls=0; gainSoul(); gainSoul(); flee(); const h=S.hist[S.hist.length-1]; eq(h.bo[1],0,'still standing'); eq(S.life.souls,2);
});

})();

// ===== from 42-codex
// Codex tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Codex: a tab with a page for every part of the game, each rendering cleanly (and 1 more)',()=>steps(
  ['a tab with a page for every part of the game, each rendering cleanly',()=>{
  ui.tab='gates'; ok(/data-a="tab" data-k="h-ledger"/.test(renderAll('tabs'))); eq(new Set(CODEX.map(c=>c[0])).size,CODEX.length);
  for(const [k] of CODEX){ const h=cdx(k); ok(new RegExp('data-a="cx" data-k="'+k+'"[^>]*aria-selected="true"').test(h),k+' selected'); ok(codexSection(k).length>200,k+' has content'); }
  ui.cx='nope'; ok(/Codex &middot; Questions/.test(renderAll('fallback')));
}],
  ['lists every role, trait, affix, boss move, status, skill, order, power, set, building, door, event, curse and bounty',()=>{
  const has=(k,names)=>{ const h=cdx(k); names.forEach(n=>ok(h.includes(n),k+' is missing '+n)); };
  has('roles',Object.values(ROLES).map(r=>r.label)); has('traits',TRAIT_IDS.map(t=>TRAITS[t].name)); has('affixes',AFFIX_IDS.map(a=>AFFIX[a].name));
  has('bosses',Object.values(BOSS_ABIL).map(a=>a.name)); has('status',Object.values(DOTS).map(d=>d.name)); has('skills',SKILLS.map(x=>x.name).concat(Object.values(SKILL_MODS).map(m=>m.a[0])));
  has('orders',Object.values(CMDS).map(c=>c.name)); has('uniques',Object.values(FLAGS).map(f=>f.split(':')[0])); has('sets',SET_NAMES);
  has('gear',TIERS); has('supplies',Object.values(POTIONS).map(p=>p.name)); has('rooms',Object.values(DOORS).map(d=>d.name).concat(Object.values(EVENTS).filter(e=>!e.chain&&!e.rift).map(e=>e.name))); has('rift',RIFT_EV_IDS.map(id=>EVENTS[id].name).concat(RB_IDS.map(p=>RB_POW[p].name))); has('chains',CHAIN_IDS.map(id=>EVENTS[id].name));
  has('curses',Object.values(MODS).map(m=>m.name)); has('town',Object.values(BUILD).map(b=>b.name)); has('bounties',Object.keys(BOUNTIES).map(b=>BOUNTIES[b].t(BOUNTIES[b].n)));
  has('gates',DUNGEONS.map(d=>d.name));
}]
));

test('Codex: creatures you have not met stay hidden until you meet them; numbers come from the game tables, so they follow balance changes',()=>steps(
  ['creatures you have not met stay hidden until you meet them',()=>{
  S.kills={}; let h=cdx('gates'); ok(!h.includes('Tunnel Rat')&&!h.includes('The Rat King')&&/\?\?\?/.test(h)); ok(!cdx('tower').includes(TW_BOSS[1]));
  S.kills={'Tunnel Rat':1,'The Rat King':1}; h=cdx('gates'); ok(h.includes('Tunnel Rat (striker)')&&h.includes('The Rat King, Call the Swarm')); ok(!h.includes('Grave Beetle'));
  ok(cdx('bosses').includes('The Rat King')); S.tower.best=12; ok(cdx('tower').includes(TW_BOSS[1]));
}],
  ['numbers come from the game tables, so they follow balance changes',()=>{
  ok(cdx('status').includes(Math.round(DIFF.armor[3]*100)+'%')); ok(cdx('town').includes(BUILD_COST[2][0]+' gold + '+BUILD_COST[2][1]+' bone dust')); ok(cdx('skills').includes('Rank 3 (Lv '+skReq(SKILL.reap,3)+')'));
  const keep=EVENT_CHANCE; ok(cdx('rooms').includes(Math.round(keep*100)+'% of gate and Rift rooms'));
}]
));

test('Codex: the numbers it states match what the game does',()=>{
  const txt=k=>cdx(k).replace(/<[^>]+>/g,' ');
  ok(txt('raising').includes(RAISE_MAX+'% ('+SALT_CAP+'% with salts)'),'raise caps');
  const c={rankI:0,lvl:1,boss:false,elite:false}; setLvl(80); S.player.stats.will=200; eq(raiseChance(c),RAISE_MAX); eq(saltChance(c),SALT_CAP,'salts really stop at '+SALT_CAP);
  setLvl(25); S.mode='town'; chooseUlt('rise'); const m=mkMinion({}); arena([foe({hp:1e6})]); S.run.souls=SOUL_MAX; useUlt(); const f=S.run.frenzy; ok(ULTS.rise.desc.includes(f+' turns'),'Resurrection lasts '+f+' turns, as Unholy Frenzy (3) says');
  ok(SKILL.frenzy.desc(1).includes('3 turns')); flee();
  ok(txt('skills').includes(Math.round(SIPHON_HEAL*100)+'% of what it drains'));
  ok(/rise to \d+ levels below yours/.test(txt('curses')));
  ok(!/Kept from a [AEIOU]/.test(txt('traits')),'a/an');
  ok(txt('titles').includes('Max HP (percent)')&&txt('titles').includes('Max HP (flat)')&&!txt('titles').includes('Healing received'),'only bonuses titles give');
  S.kills={}; ok(!cdx('bosses').includes('Secret masters'),'secret until met'); S.kills[SECRET[1].name]=1; ok(cdx('bosses').includes(SECRET[1].name));
  ok(txt('basics').includes('level '+RK[5].unlock+'+')); ok(txt('basics').includes(KNOW_AT+' of one kind'));
});

test('Codex: the stats list every benefit of each point, from the constants',()=>{
  const h=cdx('basics');
  ok(h.includes('3 + 2.2 per point')&&h.includes(STR_CRIT+'% crit chance per point (up to '+STR_CRIT_CAP+'%)')&&h.includes('per '+STR_PEN+' points (up to '+STR_PEN_CAP+'%)')&&h.includes(STR_MINION+'% minion attack per point'),'Strength');
  ok(h.includes('24 + '+CON_HP+' per point')&&h.includes(CON_DR+'% less damage taken per point (up to '+CON_DR_CAP+'%)')&&h.includes(CON_HEAL+'% more healing received per point (up to '+CON_HEAL_CAP+'%)')&&h.includes(CON_MINION+'% minion max HP per point'),'Constitution');
  ok(h.includes('Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), '+INT_SKILL+'% skill damage')&&h.includes(INT_MINION+'% minion attack per point'),'Intelligence');
  ok(h.includes(RAISE_WILL+'% raise chance per point')&&!h.includes('2.2% raise'),'Will follows RAISE_WILL');
  for(const r of ['Strike damage: 3 + 2.2 per point + your level + gear. Also 0.5% crit chance per point (up to 15%), 1% of foe armor pierced by Strike per 2 points (up to 25%), and 1.3% minion attack per point.','Max HP: 24 + 5 per point + 4 per level + gear. Also 0.25% less damage taken per point (up to 8%), 1.5% more healing received per point (up to 20%) and 1% minion max HP per point.','Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), 2% skill damage per point (Bone Spear, Corpse Explosion, Grave Chill and Reap) and 1.2% minion attack per point.'])
    ok(!/per point/.test(trText(r)),trText(r));
});

const cxNodes=k=>codexSection(k).replace(/<[^>]+>/g,'\u0001').split('\u0001').map(s=>s.replace(/&middot;/g,'·').replace(/&#39;/g,"'").replace(/&amp;/g,'&').replace(/&[a-z#0-9]+;/gi,' ')).filter(s=>/[A-Za-z]{2}/.test(s));
test('Codex: every page renders real text, on a new save and a late one, and the new pages are listed; every line of every page has Turkish (names stay English)',()=>steps(
  ['every page renders real text, on a new save and a late one, and the new pages are listed',()=>{
  for(const st of ['fresh','rich']){ if(st==='rich') richState(); else fresh();
    for(const [k] of CODEX){ const t=cxNodes(k).join(' '); ok(t.replace(/\s+/g,' ').trim().length>80,st+': '+k+' has text'); } }
  ['army','reserve','fusion','records'].forEach(k=>ok(CODEX.some(c=>c[0]===k),k+' is a page'));
  ok(CODEX.findIndex(c=>c[0]==='army')===CODEX.findIndex(c=>c[0]==='minions')+1,'Army sits with the minion pages');
}],
  ['every line of every page has Turkish (names stay English)',()=>{
  richState(); S.omen={day:S.day,id:'eclipse'};
  const names=[...new Set(allNames().concat(DUNGEONS.map(D=>D.name),SECRET.map(B=>B.name),Object.values(BOSS_ABIL).map(a=>a.name),Object.values(FLAGS).map(f=>f.split(':')[0]),
    SET_NAMES,USET.map(U=>U.name),Object.values(ITEM).map(d=>d.name),SIEGE_NAMES,MAP_IDS.map(nodeName),BEAST_NAMES,...COS_KIND_IDS.map(k=>Object.values(COS[k]).map(c=>c.name))))].sort((a,b)=>b.length-a.length);
  const core=s=>s.replace(/^[\s·.,:;+\-−–]*/,'').replace(/[\s·.,:;!?\-–]*$/,'').replace(/\d+(?:[.,]\d+)?/g,'#');
  const bare=s=>{ let t=s; for(const n of names) t=t.split(n).join(' '); return !/[A-Za-z]{2}/.test(t.replace(/\b(Lv|HP|ATK|XP)\b/g,' ')); };
  for(const [k,label] of CODEX){ ok(trText(label)!==label||TR_DICT.has(label),'tab name '+label);
    for(const s of cxNodes(k)) ok(trText(s)!==s||TR_DICT.has(core(s))||bare(s),k+': no Turkish for "'+s.trim().slice(0,90)+'"'); }
}]
));

test('Codex: raising, mastery, skills, omens, uniques, fusion, the Reserve and records follow the constants',()=>{
  fresh(); const txt=k=>cdx(k).replace(/<[^>]+>/g,' ').replace(/&middot;/g,'·').replace(/&#39;/g,"'");
  const r=txt('raising');
  ok(r.includes('Each Will point adds '+RAISE_WILL+'%')&&r.includes('each level you stand above the body '+RAISE_LV+'%')&&r.includes('An elite '+RAISE_ELITE+'% more, a boss '+RAISE_BOSS+'%'),'raise terms');
  ok(r.includes('Grave Salts add '+SALT_BONUS+'% ('+SENSE_SALT+'% with '+SKILL_MODS.thrift.b[0]+') and may lift it to '+SALT_CAP+'%')&&r.includes('between '+RAISE_MIN+'% and '+RAISE_MAX+'%'),'raise caps');
  ok(r.includes('shatters when the room ends '+SHATTER_BASE+'% of the time, '+SHATTER_WILL+'% less per Will point (never below '+SHATTER_MIN+'%)'),'shatter');
  MASTERY.filter(t=>t.raise).forEach(t=>ok(r.includes(t.name+' '+t.raise+'%'),'mastery raise '+t.name));
  setLvl(10); S.player.stats.will=20; const c=corpse({rankI:1,lvl:8,elite:true});   // the stated formula is the real one
  eq(raiseChance(c),Math.round(RAISE_BASE+20*RAISE_WILL+2*RAISE_LV-RK[1].pen-RAISE_ELITE),'raise formula');
  const b=txt('basics'); MASTERY.forEach(t=>{ ok(b.includes(t.name)&&b.includes(t.at+' kills'),'tier '+t.name); if(t.bossAt!=null) ok(b.includes(t.bossAt+' for bosses'),'boss tier '+t.name); ok(b.includes(masteryGives(t)),'gives '+t.name); });
  const sk=txt('skills'); for(const s of SKILLS){ [1,2,3].forEach(n=>ok(sk.includes(s.desc(n).replace(/<[^>]+>/g,' ')),s.name+' rank '+n)); const M=SKILL_MODS[s.id]; ok(sk.includes(M.a[0]+' ('+M.a[1]+') or '+M.b[0]+' ('+M.b[1]+')'),s.name+' upgrades'); }
  const om=txt('omens'); eq(Object.keys(OMENS).length,13); eq(OMEN_NAT.length,10); Object.values(OMENS).forEach(O=>ok(om.includes(O.name)&&om.includes(O.desc),O.name)); ok(om.includes(Math.round(OMEN_CHANCE*100)+'% of dawns'));
  const st=txt('status'); Object.values(CONDS).forEach(x=>ok(st.includes(x.name)&&st.includes(x.desc),x.name)); Object.values(DOTS).forEach(x=>ok(st.includes(x.name),x.name));
  const tr=txt('traits'); AFFIX_TRAITS.forEach(t=>ok(tr.includes(TRAITS[t].name)&&tr.includes(TRAITS[t].desc),t)); const af=txt('affixes'); AFFIX_IDS.forEach(a=>ok(af.includes(AFFIX[a].name),a));
  const u=txt('uniques'); DUNGEONS.forEach((D,i)=>ok(u.includes('Boss '+(+UQ[i].toFixed(4))+'% per drop · elite '+(+(UQ[i]*UQ_MOB*2).toFixed(4))+'% · foe '+(+(UQ[i]*UQ_MOB).toFixed(4))+'%'),D.name+' unique odds'));
  const f=txt('fusion'); ok(f.includes('until it carries '+FUSE_TRAITS)&&f.includes('at most '+FUSE_MAX+' fusions')&&f.includes(FUSE_GOLD+' gold per level'),'fusion');
  const a=mkMinion({lvl:5}), m2=mkMinion({lvl:3}); S.mode='town'; S.gold=1e6; const g=S.gold; ok(fuse(a.uid,m2.uid)); eq(g-S.gold,8*FUSE_GOLD,'fusion costs what the Codex says');
  ok(txt('reserve').includes('holds '+RESERVE_BASE+' minions, +'+RESERVE_CRYPT+' per Crypt level'),'reserve');
  const ar=txt('army'); STAGES.slice(1).forEach((n,i)=>ok(ar.includes(n.trim())&&ar.includes('+'+EVOLVE_AT[i+1]+' levels'),'stage '+n)); ok(ar.includes('best '+QG_N+' pieces'),'quick equip');
  const rc=txt('records'); REC_NUM.forEach(k=>{ ok(CDX_REC[k],'a line for record '+k); ok(rc.includes(CDX_REC[k]),k); }); ok(rc.includes('last '+HIST_N+' runs'),'history');
  const ti=txt('titles'); ok(ti.includes('There are '+TITLES.length)&&ti.includes('Rift dives'),'titles');
  ok(txt('minions').includes(Math.round(LV_HP*100)+'% HP and '+Math.round(LV_ATK*100)+'% attack'),'level growth');
});
})();

// ===== from 98-codex-lint
// The Codex lint, R37 PR B: keeps future cuts honest. Every constant a Codex page names exists, every Codex link opens a
// page, and the names of dropped features stay out of the Codex, the tips and the titles.
(function(){
const {test,ok,richState}=window.LOTD_T;
// R37 section 2.4's drops, the old R30 research nodes, and the R37 drops (Fold Sense). Not "The Long Name": an ultimate has it.
const CX_DROPPED=['Year length','Keep planting','Unheld walls','more robbers','Bone Reading','Rune Theory','Omenology','Foe Manuals','Fold Sense','out for the day for a downed','extra witch-hunter','Sigil presets'];
const cxAll=()=>CODEX.map(([k])=>[k,codexSection(k)]);
const textOf=h=>h.replace(/<[^>]+>/g,' ').replace(/&[a-z#0-9]+;/g,' ');
window.LOTD_CXLINT={CX_DROPPED,cxDead:(texts)=>{ const out=[]; for(const [k,t] of texts) for(const n of CX_DROPPED) if(t.toLowerCase().includes(n.toLowerCase())) out.push(k+': '+n); return out; }};
test('Codex lint: every constant a page names exists in the game; every Codex link opens a page (and 1 more)',()=>steps(
  ['every constant a page names exists in the game',()=>{
  richState(); const miss=[];
  for(const [k,h] of cxAll()) for(const m of textOf(h).match(/\b[A-Z][A-Z0-9]*_[A-Z0-9_]+\b/g)||[]) if(typeof window[m]==='undefined'&&!(()=>{ try{ return eval('typeof '+m)!=='undefined'; }catch(e){ return false; } })()) miss.push(k+': '+m);
  ok(!miss.length,'missing: '+miss.join(', '));
}],
  ['every Codex link opens a page',()=>{
  richState(); const keys=new Set(CODEX.map(c=>c[0])), bad=[];
  for(const [k,h] of cxAll()) for(const m of h.matchAll(/data-a="cx(?:go)?" data-k="([^"]*)"/g)) if(!keys.has(m[1])) bad.push(k+' -> '+m[1]);
  ok(!bad.length,'dead links: '+bad.join(', '));
}],
  ['dropped features are named nowhere in the Codex, the tips or the titles, and a planted one is caught',()=>{
  richState(); const L=window.LOTD_CXLINT;
  const texts=cxAll().map(([k,h])=>[k,textOf(h)]).concat(TIPS.map(t=>['tip '+t.id,t.t+' '+t.m]),TITLES.map(t=>['title '+t.id,t.name+' '+(t.req||'')+' '+(t.d||'')]));
  const dead=L.cxDead(texts); ok(!dead.length,'dead names: '+dead.join(', '));
  ok(L.cxDead([['planted','Your Fold Sense shows the move.']]).length===1,'a planted dead name fails the lint');
}]
));

})();

// ===== from 58-bestiary-mastery
// Bestiary mastery tests (MASTERY in src/game-data.js): tiers read from S.kills only. Helpers and the runner live in tests/game-tests.js.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,renderAll,cdx}=window.LOTD_T;
const tierAt=(name,k)=>{ S.kills[name]=k; const t=masteryOf(name); return t?t.id:null; };

test('Mastery: tier boundaries for an ordinary foe and for bosses, wardens and secret masters',()=>{
  fresh(); const T=id=>MASTERY.find(t=>t.id===id);
  eq(T('studied').at,KNOW_AT); eq(T('known').at,75); eq(T('mastered').at,180); eq(T('ledgered').at,450); eq(T('known').bossAt,6); eq(T('mastered').bossAt,15); eq(T('ledgered').bossAt,35);
  eq(MASTERY.map(t=>t.raise).join(),'0,2,4,5'); eq(MASTERY.map(t=>t.dmg).join(),'0,0,3,4'); eq(MASTERY.map(t=>t.lv).join(),'0,0,0,1','a level only on Ledgered');
  eq(tierAt('Tunnel Rat',0),null); eq(tierAt('Tunnel Rat',24),null); eq(tierAt('Tunnel Rat',25),'studied'); eq(tierAt('Tunnel Rat',74),'studied');
  eq(tierAt('Tunnel Rat',75),'known'); eq(tierAt('Tunnel Rat',179),'known'); eq(tierAt('Tunnel Rat',180),'mastered'); eq(tierAt('Tunnel Rat',449),'mastered'); eq(tierAt('Tunnel Rat',450),'ledgered');
  for(const b of [DUNGEONS[0].boss[0],TW_BOSS[0],SECRET[0].name]){
    ok(bossKind(b),b+' is a boss kind');
    eq(tierAt(b,T('known').bossAt-1),null,b); eq(tierAt(b,T('known').bossAt),'known',b); eq(tierAt(b,T('mastered').bossAt),'mastered',b); eq(tierAt(b,T('ledgered').bossAt),'ledgered',b);
  }
  ok(!bossKind('Tunnel Rat')); eq(masteryNext('Tunnel Rat'),null,'complete at 450'); S.kills['Tunnel Rat']=80; eq(masteryNext('Tunnel Rat').t.id,'mastered');
  eq(masteryRaise('Tunnel Rat'),2); eq(masteryDmg('Tunnel Rat'),0); S.kills['Tunnel Rat']=180; eq(masteryRaise('Tunnel Rat'),4); eq(masteryDmg('Tunnel Rat'),3); eq(masteryLv('Tunnel Rat'),0);
  S.kills['Tunnel Rat']=450; eq(masteryLv('Tunnel Rat'),1); eq(masteryRaise('Tunnel Rat'),5); eq(masteryDmg('Tunnel Rat'),4); eq(masteryRaise('Nobody'),0);
});

test('Mastery: raise chance with and without mastery; the first-raise rule and the clamp still win; +3% damage from the player and from a minion on a Mastered kind, once',()=>steps(
  ['raise chance with and without mastery; the first-raise rule and the clamp still win',()=>{
  fresh(5); const c=corpse({lvl:5}); S.kills={};
  const base=raiseChance(c); ok(base>RAISE_MIN&&base+8<RAISE_MAX,'room to move: '+base);
  S.kills['Tunnel Rat']=75; eq(raiseChance(c),base+2); S.kills['Tunnel Rat']=180; eq(raiseChance(c),base+4); eq(saltChance(c),Math.min(SALT_CAP,base+4+SALT_BONUS));
  const el=corpse({lvl:5,elite:true,name:'Savage Tunnel Rat'}); S.kills['Tunnel Rat']=0; const eb=raiseChance(el); S.kills['Tunnel Rat']=180; eq(raiseChance(el),eb+4,'an elite body counts as its base kind');
  S.player.stats.will=200; eq(raiseChance(c),RAISE_MAX,'the clamp');
  S.player.stats.will=1; S.firstRaise=1; S.ti={}; eq(raiseChance(c),100,'the first raise always answers'); S.firstRaise=0;
}],
  ['+3% damage from the player and from a minion on a Mastered kind, once',()=>{
  const strike=k=>{ fresh(10); S.army=[]; S.kills={'Tunnel Rat':k}; const e=foe({hp:100000}); arena([e]); setLvl(10); fix(.5); act('strike'); return 100000-e.hp; };
  const d0=strike(0), d1=strike(180), d2=strike(75); ok(d0>1); eq(d1,Math.round(d0*1.03)); eq(d2,d0,'Known gives no damage');
  const minion=k=>{ fresh(10); S.army=[]; mkMinion({lvl:10,role:'striker'}); S.kills={'Tunnel Rat':k}; const e=foe({hp:100000}); arena([e]); setLvl(10); fix(.5); act('ward'); return 100000-e.hp; };
  const m0=minion(0), m1=minion(450); ok(m0>1); eq(m1,Math.round(m0*1.04),'Ledgered: +4%');
  const el=k=>{ fresh(10); S.army=[]; S.kills={'Tunnel Rat':k}; const e=foe({hp:100000,elite:true,name:'Savage Tunnel Rat'}); arena([e]); setLvl(10); fix(.5); act('strike'); return 100000-e.hp; };
  eq(el(180),Math.round(el(0)*1.03),'elites count as their base kind');
}]
));

test('Mastery: a Ledgered body rises one level higher, never past your level + 2; kills of an elite count for its base kind, and each new tier sends one notice',()=>steps(
  ['a Ledgered body rises one level higher, never past your level + 2',()=>{
  const rise=(k,lvl,pl)=>{ fresh(pl); S.army=[]; S.kills={'Tunnel Rat':k}; const c=corpse({lvl}); raiseScene([c],pl); S.player.mana=pMana(); fix(0); tryRaise(c.id); eq(c.result,'raised'); return S.army[S.army.length-1].lvl; };
  eq(rise(0,5,10),5); eq(rise(180,5,10),5,'Mastered: no level'); eq(rise(450,5,10),6); eq(rise(450,11,10),12); eq(rise(450,12,10),12,'capped at level + 2'); eq(rise(450,14,10),14,'never lowered');
}],
  ['kills of an elite count for its base kind, and each new tier sends one notice',()=>{
  fresh(10); S.kills={'Tunnel Rat':74}; const e=foe({hp:1,elite:true,name:'Savage Tunnel Rat'}); arena([e,foe()]); setLvl(10); S.notices=[]; act('strike');
  eq(S.kills['Tunnel Rat'],75); ok(!S.kills['Savage Tunnel Rat']); ok(S.notices.some(n=>n.m==='Mastery: Tunnel Rat is now Known. +2% raise chance on its bodies.'),JSON.stringify(S.notices));
  S.notices=[]; S.kills['Tunnel Rat']=178; studyFoe('Tunnel Rat'); eq(S.notices.length,0); studyFoe('Tunnel Rat'); eq(S.notices.length,1); ok(/is now Mastered\. \+4% raise chance on its bodies, you and your minions deal \+3% damage to it\.$/.test(S.notices[0].m));
  S.notices=[]; S.kills['Tunnel Rat']=449; studyFoe('Tunnel Rat'); ok(/is now Ledgered\..*rise 1 level higher\.$/.test(S.notices[0].m)); studyFoe('Tunnel Rat'); eq(S.notices.length,1,'no repeat');
  S.notices=[]; S.kills['Tunnel Rat']=24; studyFoe('Tunnel Rat'); eq(S.notices.length,1); ok(/studied Tunnel Rat/.test(S.notices[0].m),'studying keeps its own notice');
  const B=DUNGEONS[0].boss[0]; S.notices=[]; S.kills[B]=5; studyFoe(B); ok(S.notices[0].m.startsWith('Mastery: '+B+' is now Known.'));
}]
));

test('Mastery: the bestiary shows tier, kills, progress and what it gives; unmet kinds stay hidden; foe cards and bodies of a Mastered or Ledgered kind carry a small marker',()=>steps(
  ['the bestiary shows tier, kills, progress and what it gives; unmet kinds stay hidden',()=>{
  fresh(); S.kills={'Tunnel Rat':80}; ui.tab='bes'; let h=renderAll('bestiary mastery');
  ok(h.includes('Mastery: Known &middot; 80 kills &middot; 80/180 to Mastered')); ok(h.includes('+2% raise chance on its bodies.'));
  eq((h.match(/bes-mastery/g)||[]).length,1,'only the met kind'); ok(h.includes('???'));
  S.kills={'Tunnel Rat':450,'The Gate Hound':6}; h=renderAll('bestiary ledgered'); ok(h.includes('Mastery: Ledgered &middot; 450 kills &middot; Mastery complete')); ok(h.includes('and its bodies rise 1 level higher.'));
  ok(h.includes('Mastery: Known &middot; 6 kills &middot; 6/15 to Mastered'),'a warden uses the boss ladder');
  S.kills={'Tunnel Rat':3}; h=renderAll('bestiary none'); ok(h.includes('Mastery: None yet &middot; 3 kills &middot; 3/25 to Studied'));
}],
  ['foe cards and bodies of a Mastered or Ledgered kind carry a small marker',()=>{
  fresh(10); S.kills={'Tunnel Rat':75}; arena([foe({hp:500})]); setLvl(10); let h=renderAll('battle known'); ok(!h.includes('class="mst'),'Known: no marker');
  S.kills['Tunnel Rat']=180; h=renderAll('battle mastered'); ok(/<span class="mst dim" title="Mastered in your bestiary: [^"]+">Mastered<\/span>/.test(h));
  raiseScene([corpse({lvl:3})],10); S.run.lastXp=0; S.kills['Tunnel Rat']=450; h=renderAll('raise ledgered'); ok(/class="mst dim" title="Ledgered in your bestiary: [^"]*rise 1 level higher">Ledgered</.test(h));
}]
));

test('Mastery: the Codex explains it from the constants, and an old save without new fields keeps working',()=>{
  fresh(); const h=cdx('basics'); ok(h.includes('<p class="group-h">Mastery</p>')); ok(h.includes('180 kills (15 for bosses, Tower wardens and secret masters)')); ok(h.includes('mastery carries over'));
  fresh(); S.kills={'Tunnel Rat':150,'The Rat King':20}; save(); S=null; loadGame();
  eq(masteryOf('Tunnel Rat').id,'known','an old count under the new ladder just recomputes'); eq(masteryOf('The Rat King').id,'mastered');
  const g=normalizeSave({v:2,player:{lvl:5}}); ok(g); S=null; loadGame(); ok(masteryOf('Tunnel Rat'));
});

})();
