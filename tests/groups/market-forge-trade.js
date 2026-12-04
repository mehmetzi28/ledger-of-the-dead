// ===== from 12-gold-loot-and-the-market
// Gold, Loot And The Market tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Market: kills drop gold, and trophies (bosses 1, elites 2, others 60%) (and 2 more)',()=>steps(
  ['kills drop gold, and trophies (bosses 1, elites 2, others 60%)',()=>{
  arena([foe()]); const r=S.run; fix(.5); killLoot(foe({boss:true,base:'The Rat King'}),r); eq(r.troph['b:The Rat King'],1);
  killLoot(foe({elite:true}),r); eq(r.troph['Tunnel Rat'],2); killLoot(foe(),r); eq(r.troph['Tunnel Rat'],3); fix(.7); killLoot(foe(),r); eq(r.troph['Tunnel Rat'],3); ok(r.gold>=4);
  const g=r.gold; bankLoot(r); eq(S.gold,g); eq(S.trophies['Tunnel Rat'],3); eq(r.gold,0);
}],
  ['the shop sells 4 pieces from your top gate and the one below, restocking daily and on a new gate',()=>{
  const st=shopStock(); eq(st.length,4); eq(new Set(st.map(s=>s.id)).size,4); st.forEach(s=>eq(ITEM[s.id].set,0));
  eq(shopStock(),st,'same stock all day'); setLvl(4); const st2=shopStock(); ok(st2!==st,'restocked on the new gate'); st2.forEach(s=>ok(ITEM[s.id].set<=1));
  S.day++; ok(shopStock()!==st2,'restocked on a new day'); setLvl(60); shopStock().forEach(s=>ok(ITEM[s.id].set>=4&&!ITEM[s.id].uq));
}],
  ['buying gear costs the set price and fills the bag',()=>{
  const st=shopStock(); S.gold=1000; const p=buyPrice(ITEM[st[0].id]); ok(buyStock(0)); eq(S.gold,1000-p); ok(st[0].sold); eq(S.inv[0].id,st[0].id);
  ok(!buyStock(0),'sold out'); S.gold=0; ok(!buyStock(1),'too poor'); S.gold=1e5; while(S.inv.length<bagMax()) give('0-ta'); ok(!buyStock(1),'bag full'); ok(!buyStock(9),'no such slot');
}]
));

test('Market: potions cost more with level, fill a belt of 3, and are drunk in battle; gear sells for a quarter, uniques never, only in town (and 2 more)',()=>steps(
  ['potions cost more with level, fill a belt of 3, and are drunk in battle',()=>{
  S.gold=1000; ok(buyPotion('hp')); eq(S.gold,1000-20); ok(buyPotion('hp')); ok(buyPotion('hp')); ok(!buyPotion('hp'),'belt full'); eq(S.belt.hp,3); ok(buyPotion('mp')); ok(!buyPotion('elixir'));
  setLvl(10); eq(POTIONS.hp.price(),65);
  arena([foe({hp:1e6})]); ok(!buyPotion('mp'),'not in battle'); fix(.5); const P=S.player;
  act('pot:hp'); eq(S.run.turn,1,'full HP: refuses'); P.hp=10; act('pot:hp'); eq(P.hp,10+Math.round(Math.round(pMax()*.35)*(1+conHeal()/100))-1,'Constitution adds to healing received'); eq(S.belt.hp,2); eq(S.run.turn,2);
  P.mana=0; act('pot:mp'); eq(P.mana,Math.round(pMana()*.4)+1); eq(S.belt.mp,0); act('pot:mp'); eq(S.run.turn,3,'empty belt: refuses');
}],
  ['gear sells for a quarter, uniques never, only in town',()=>{
  const a=give('1-wa'), u=give('u0'); eq(sellItem(a.u),20); eq(S.gold,20); eq(sellItem(u.u),0); ok(S.inv.includes(u)); eq(sellItem(999),0);
  const b=give('0-wa'); arena([foe()]); eq(sellItem(b.u),0);
}],
  ['trophies sell one at a time or all at once',()=>{
  S.trophies={'Tunnel Rat':3,'b:The Rat King':1}; eq(sellTrophy('Tunnel Rat'),3); eq(S.trophies['Tunnel Rat'],2); eq(sellTrophy('Tunnel Rat',true),6); eq(S.trophies['Tunnel Rat'],undefined);
  eq(sellAllTrophies(),TROPHY['b:The Rat King'].value); eq(Object.keys(S.trophies).length,0); eq(S.ti.soldTro,4); eq(sellTrophy('nope'),0);
}],
  ['the Bone Altar levels a minion for gold, up to your level + 2',()=>{
  setLvl(5); const m=mkMinion({lvl:1}); S.gold=1000; const c=empowerCost(m); ok(empower(m.uid)); eq(m.lvl,2); eq(S.gold,1000-c); eq(m.hp,m.maxHp); eq(S.ti.emp,1);
  m.lvl=7; ok(!empower(m.uid),'capped'); m.lvl=2; S.gold=0; ok(!empower(m.uid),'too poor');
}]
));

test('Market: bag upgrades add 5 slots, four times; Grave Salts stack to 3 (and 1 more)',()=>steps(
  ['bag upgrades add 5 slots, four times',()=>{
  S.gold=1e5; for(let i=0;i<4;i++){ ok(buyBag()); eq(bagMax(),35+5*i); } ok(!buyBag(),'maxed'); eq(S.gold,1e5-BAG_COST.reduce((a,b)=>a+b,0));
}],
  ['Grave Salts stack to 3',()=>{ S.gold=1000; for(let i=0;i<3;i++) ok(buySalt()); ok(!buySalt()); eq(S.salts,3); eq(S.gold,1000-3*saltPrice()); }],
  ['Buy max fills the salt pouch as far as the gold goes, in one click, and is disabled when nothing can be bought',()=>{
  const c=saltPrice(); S.salts=0; S.gold=c*2+1; ok(/data-a="buysaltmax"[^>]*>Buy max/.test(marketHTML()),'shown');
  eq(saltMaxN(),2); ACTIONS.buysaltmax(); eq(S.salts,2); eq(S.gold,1); eq(ui.msg.m,'Bought 2 Grave Salts for '+(2*c)+' gold.');
  ok(/data-a="buysaltmax" disabled/.test(marketHTML()),'no gold: disabled'); ACTIONS.buysaltmax(); eq(S.salts,2); eq(ui.msg,null);
  S.gold=1e6; ACTIONS.buysaltmax(); eq(S.salts,SALT_MAX,'never past the pouch'); eq(S.gold,1e6-(SALT_MAX-2)*c); ok(!/data-a="buysaltmax"/.test(marketHTML()),'pouch full: only the full label');
  S.salts=0; arena([foe()]); eq(buySaltMax().n,0,'not in battle'); eq(S.salts,0);
  eq(trText('Buy max'),'En fazlasını al'); eq(trText('Bought 2 Grave Salts for 40 gold.'),'2 Mezar Tuzu 40 altına alındı.');
}]
));

})();

// ===== from 13-forge-and-brewing
// Forge And Brewing tests. Helpers and the runner live in tests/game-tests.js; this file only adds tests.
(function(){
const {test,ok,eq,near,finite,fmt,BAD_TEXT,cleanHTML,mulberry32,seed,fix,seq,H,fresh,setLvl,foe,arena,mkMinion,corpse,raiseScene,wear,give,canon,firstDiff,renderAll,TABS,richState,invariants,NODE,bossFight,earn,eventScene,cursedRun,wonRoom,master,board,cdx}=window.LOTD_T;
test('Forge: six trophies from one gate and some gold forge that gate\'s gear; a boss heart counts as 5 and is spent last (and 3 more)',()=>steps(
  ['six trophies from one gate and some gold forge that gate\'s gear',()=>{
  S.trophies={'Tunnel Rat':6,'Skeleton Guard':9}; S.gold=100; eq(forgePoints(0),6); fix(.5);
  const r=forgeGear(0,'weapon'); ok(r&&!r.master); eq(ITEM[r.it.id].set,0); eq(ITEM[r.it.id].slot,'weapon'); eq(S.gold,100-forgeGold(0)); eq(S.trophies['Tunnel Rat'],undefined); eq(S.trophies['Skeleton Guard'],9,'other gates untouched');
  eq(forgeGear(0,'weapon'),null,'out of trophies'); eq(forgeGear(1,'cape'),null,'bad slot');
}],
  ['a boss heart counts as 5 and is spent last',()=>{
  S.trophies={'Tunnel Rat':7,'b:The Rat King':1}; S.gold=100; eq(forgePoints(0),12); fix(.5); forgeGear(0,'armor'); eq(S.trophies['b:The Rat King'],1); eq(S.trophies['Tunnel Rat'],1);
  S.trophies={'Tunnel Rat':2,'b:The Rat King':1}; forgeGear(0,'relic'); eq(Object.keys(S.trophies).length,0);
}],
  ['20% masterworks come from the next gate (never past the last)',()=>{
  S.trophies={'Tunnel Rat':6}; S.gold=100; fix(0); const r=forgeGear(0,'relic'); ok(r.master); eq(ITEM[r.it.id].set,1); eq(S.ti.master,1);
  S.trophies={'Throne Guard':6}; S.gold=1e4; const r2=forgeGear(5,'weapon'); ok(!r2.master); eq(ITEM[r2.it.id].set,5);
}],
  ['needs gold and bag space, only in town',()=>{
  S.trophies={'Tunnel Rat':12}; S.gold=0; eq(forgeGear(0,'weapon'),null); S.gold=100; while(S.inv.length<bagMax()) give('0-ta'); eq(forgeGear(0,'weapon'),null); S.inv=[]; arena([foe()]); eq(forgeGear(0,'weapon'),null);
}],
  ['any four trophies brew a potion',()=>{
  S.trophies={'Tunnel Rat':2,'t:Imp':2}; ok(brew('hp')); eq(S.belt.hp,1); eq(Object.keys(S.trophies).length,0);
  S.trophies={'Tunnel Rat':3}; ok(!brew('mp'),'only 3'); S.trophies={'Tunnel Rat':40}; S.belt.mp=3; ok(!brew('mp'),'belt full'); ok(!brew('x'));
}]
));

})();

// ===== from 73-forge-compounds
// Tempering (temper, temperTo, temperCost in src/game-phases-town.js) and fusion compounds (COMPOUNDS in src/game-skills-market.js,
// fuseTraits in src/game-phases-town.js, their hooks in game-runs.js and game-gate-rules.js). Helpers and the runner live in tests/game-tests.js.
(function(){
const {test,ok,eq,fresh,setLvl,foe,arena,mkMinion,give,renderAll,invariants,cdx}=window.LOTD_T;
const uqId=()=>Object.values(ITEM).find(d=>d.uq).id;
const bare=(...t)=>({traits:t});

test('Forge: tempering moves a line a quarter of the way to its best roll, for gold that grows with each temper (and 1 more)',()=>steps(
  ['tempering moves a line a quarter of the way to its best roll, for gold that grows with each temper',()=>{
  fresh(); setLvl(6); const it=give('3-wa'), d=ITEM['3-wa'], mx=rollMax(it,'hp');
  eq(mx,Math.max(1,Math.round(ROLL_KEYS.hp*TM[d.set])),'max is ROLL_KEYS x TM'); it.ro=[['hp',2],['atk',rollMax(it,'atk')]];
  eq(temperTo(it,0),Math.min(mx,2+Math.max(1,Math.ceil((mx-2)*.25)))); eq(temperTo(it,1),null,'a line at its best cannot be tempered');
  const cost=n=>Math.round(TEMPER_GOLD*(d.tier+1)*(1+.5*d.set)*Math.pow(TEMPER_GROW,n)); eq(temperCost(it),cost(0));
  S.gold=0; ok(!temper(it.u,0),'no gold'); S.gold=1e6; const to=temperTo(it,0); ok(temper(it.u,0)); eq(it.ro[0][1],to); eq(it.tp,1); eq(S.gold,1e6-cost(0));
  eq(temperCost(it),cost(1),'x TEMPER_GROW per temper of this piece'); ok(!temper(it.u,1)); ok(!temper(it.u,7),'no such line');
  let n=0; while(temperTo(it,0)!=null&&n<50){ ok(temper(it.u,0)); n++; } eq(it.ro[0][1],mx,'never past its best'); eq(it.tp,1+n);
  it.ro=[['hp',mx-1]]; eq(temperTo(it,0),mx,'at least +1'); invariants('tempered');
}],
  ['tempering needs the workshop and town, refuses uniques, and its count survives re-rolls and saves',()=>{
  fresh(); setLvl(1); S.dust=0; const it=give('3-wa'); it.ro=[['hp',2]]; S.gold=1e6;
  ok(!workOpen()); ok(!temper(it.u,0),'no workshop'); setLvl(6); ok(temper(it.u,0)); S.dust=100; ok(enchant(it.u,0)); eq(it.tp,1,'a dust re-roll keeps the count');
  const uq=give(uqId()); uq.ro=[['hp',1]]; eq(temperTo(uq,0),null); ok(!temper(uq.u,0),'uniques cannot be tempered');
  arena([foe()]); ok(!temper(it.u,0),'not in battle'); flee();
  const bad=give('3-wa'); bad.ro=[['hp',2]]; bad.tp='x'; uq.tp=3;
  const nm=normalizeSave(JSON.parse(JSON.stringify(S))), f=u=>nm.inv.find(x=>x.u===u);
  eq(f(it.u).tp,1,'kept'); ok(!('tp' in f(bad.u)),'junk dropped'); ok(!('tp' in f(uq.u)),'never on a unique');
}]
));

test('Forge: the Temper button sits with the enchant choices and reads in Turkish',()=>{
  fresh(); setLvl(6); S.gold=1e6; const it=give('3-wa'); it.ro=[['hp',2]]; const mx=rollMax(it,'hp'), to=temperTo(it,0); ui.tab='gear'; ACTIONS.ench(String(it.u));
  const h=renderAll('temper'); ok(h.includes('data-a="temper" data-k="'+it.u+'|0"')); ok(h.includes('Temper: 2 &rarr; '+to+' (max '+mx+')'),'shows from, to and max');
  ACTIONS.temper(it.u+'|0'); eq(it.tp,1); ok(ui.msg&&/Tempered/.test(ui.msg.m));
  eq(trText('Temper: 12 → 14 (max 16)'),'Tavla: 12 → 14 (en çok 16)'); ok(trText('Tempered a line on Bone Blade.').includes('tavlandı'));
});

test('Compounds: every recipe forms in the Flesh Pit and counts as both halves (and 1 more)',()=>steps(
  ['every recipe forms in the Flesh Pit and counts as both halves',()=>{
  for(const [c,p,q] of COMPOUNDS){ fresh(); setLvl(40); S.gold=1e7; const a=mkMinion({role:'striker',lvl:20,traits:[p]}), b=mkMinion({role:'striker',lvl:10,traits:[q]});
    const k=fuse(a.uid,b.uid); eq(k.traits.join(),c,c); ok(hasTrait(k,p)&&hasTrait(k,q)&&hasTrait(k,c),c+' counts as '+p+' and '+q); ok(compoundFound(c),c+' found'); ok(TRAITS[c].name&&TRAITS[c].desc&&TRAITS[c].story); }
  eq(COMPOUNDS.length,12);
}],
  ['recipes resolve in order, each trait feeds one, compounds never feed another, and the cap comes after',()=>{
  eq(fuseTraits(bare('unmarred','crushing'),bare('vicious')).tr.join(),'pristine,crushing','Pristine before Bonebreaker');
  eq(fuseTraits(bare('rimeborn','crushing'),bare('cinderborn')).tr.join(),'shatterwrought,crushing','Shatterwrought before Glaciermaul');
  eq(fuseTraits(bare('stitched','gravebound'),bare('thick')).tr.join(),'patchwork,gravebound','Patchwork before Deathless Husk');
  eq(fuseTraits(bare('venom','necrotic'),bare('hexing')).tr.join(),'plaguebearer,hexing','Plaguebearer takes the necrotic before Witchrot');
  eq(fuseTraits(bare('plaguebearer'),bare('hexing')).tr.join(),'plaguebearer,hexing','a compound is never an ingredient');
  const r=fuseTraits(bare('thick','stalwart','venom'),bare('necrotic','warded')); eq(r.tr.join(),'thick,ironbound,plaguebearer','merged first, so all fit under the cap'); eq(r.made.join(),'ironbound,plaguebearer');
  eq(fuseTraits(bare('plaguebearer'),bare('necrotic','venom')).tr.join(),'plaguebearer,necrotic,venom','never two of one compound');
  eq(fuseTraits(bare('thick','vicious','leech'),bare('stalwart')).tr.join(),'thick,vicious,leech','no recipe: the old cap');
  const e={traits:['commander','venom'],elite:true}; eq(fuseTraits(e,bare('necrotic')).tr.join(),'commander,plaguebearer','Commander never takes part');
}]
));

test('Compounds: never rolled, never from a death or an affix, kept out of TRAIT_IDS, and kept by a save',()=>{
  const ids=COMPOUNDS.map(x=>x[0]);
  for(const c of ids){ ok(!TRAIT_IDS.includes(c)&&!AFFIX_TRAITS.includes(c)&&!DEATH_TRAITS.includes(c),c); ok(!Object.values(CORPSE_CONDS).some(k=>k.trait===c)); ok(!Object.values(AFFIX).some(a=>a.trait===c)); }
  for(let i=0;i<300;i++) ok(!ids.includes(rollTrait([])));
  fresh(); const m=mkMinion({traits:['bloodfiend']}); S.ti=S.ti||{}; S.ti.compounds=['bloodfiend','nonsense','bloodfiend'];
  const nm=normalizeSave(JSON.parse(JSON.stringify(S))); eq(nm.army.find(x=>x.uid===m.uid).traits.join(),'bloodfiend'); eq(nm.ti.compounds.join(),'bloodfiend','repaired');
});
test('Compounds: Plaguebearer spreads, Patchwork rises twice, Deathless Husk at half HP, Bonebreaker, Glaciermaul and the immunities',()=>{
  fresh(); const a=foe(), b=foe(); arena([a,b]); const pl=mkMinion({traits:['plaguebearer']});
  a.dots={poison:{d:7,t:3},blight:{d:4,t:2}}; a.hp=0; ok(/plague jumps/.test(minionOnHit(pl,a))); ok(b.dots&&b.dots.poison&&b.dots.poison.d===7&&b.dots.blight&&b.dots.blight.d===4,'poison and blight jump');
  fresh(); arena([foe({hp:1e6})]); const pw=mkMinion({traits:['patchwork']});
  hurtAlly(pw,1e9); ok(pw.hp>0,'first rise'); hurtAlly(pw,1e9); ok(pw.hp>0,'second rise'); hurtAlly(pw,1e9); eq(pw.hp,0,'only twice'); roomStart([]); ok(!pw.sx);
  const dh=mkMinion({traits:['deathlesshusk']}); hurtAlly(dh,1e9); eq(dh.hp,Math.round(dh.maxHp*.5),'rises at 50%'); ok(hasTrait(dh,'gravebound'),'never shatters');
  fresh(); const e=foe(); arena([e]); const bb=mkMinion({traits:['bonebreaker']}), plain=mkMinion({});
  eq(breakK(bb,e),1); addSt(e,'sundered',2); eq(breakK(bb,e),1.25,'+25% on Sundered'); eq(breakK(plain,e),1);
  const f=foe(); arena([f]); const gm=mkMinion({traits:['glaciermaul']}); addSt(f,'chilled',2); minionOnHit(gm,f); ok(hasSt(f,'sundered'),'a Chilled foe is always Sundered');
  const g=foe(); arena([g]); const sw=mkMinion({traits:['shatterwrought']}); minionOnHit(sw,g); ok(hasSt(g,'chilled')&&!(g.dots&&g.dots.burn),'Chill first'); minionOnHit(sw,g); ok(g.dots&&g.dots.burn,'then Burn');
  ok(!addSt(sw,'chilled',2)); addDot(sw,'burn',10,2); ok(!(sw.dots&&sw.dots.burn),'Shatterwrought is immune to both');
  const ib=mkMinion({traits:['ironbound']}); ok(!addSt(ib,'hexed',2)&&!addSt(ib,'chilled',2)); const pr=mkMinion({traits:['pristine']}); ok(!addSt(pr,'sundered',2)); ok(addSt(plain,'sundered',2));
  const h=foe(); arena([h]); const wr=mkMinion({traits:['witchrot']}); h.dots={blight:{d:5,t:2}}; minionOnHit(wr,h); ok(h.dots&&h.dots.blight&&hasSt(h,'hexed'),'Witchrot: blighted, so hexed too');
});
test('Compounds: discovery, the Flesh Pit preview and the Codex, in Turkish too',()=>{
  fresh(); setLvl(20); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1}}); S.gold=1e5; delete S.ti.compounds;
  const a=mkMinion({role:'mender',lvl:9,traits:['venom','thick']}), b=mkMinion({role:'mender',lvl:8,traits:['necrotic']}); ui.tab='fuse'; ACTIONS.fusepick(String(a.uid));
  let h=renderAll('preview'); ok(h.includes('Becomes: Thick-boned, ???')||h.includes('Becomes: ???, Thick-boned'),'traits shown, the unfound one hidden'); ok(h.includes('Something new will form')); ok(!h.includes('Plaguebearer'));
  let c=cdx('fusion'); ok(c.includes('Compounds')&&!c.includes('Plaguebearer')&&(c.match(/\?\?\?/g)||[]).length>=12,'all 12 listed as ???');
  S.ti.compounds=['plaguebearer']; ui.tab='fuse'; ACTIONS.fusepick(String(a.uid)); ACTIONS.fusepick(String(a.uid)); h=renderAll('found'); ok(h.includes('Plaguebearer')&&!h.includes('Something new will form'),'named once found');
  delete S.ti.compounds; ACTIONS.fuse(String(b.uid)); ACTIONS.fuse(String(b.uid)); ok(compoundFound('plaguebearer')); ok(ui.msg&&/Something new has formed/.test(ui.msg.m));
  c=cdx('fusion'); ok(c.includes('Plaguebearer')&&c.includes('Found'),'found in the Codex');
  S.ti.compounds=COMPOUNDS.map(x=>x[0]);
  const nodes=codexSection('fusion').replace(/<[^>]+>/g,'\u0001').split('\u0001').map(s=>s.replace(/&middot;/g,'·').replace(/&#39;/g,"'").replace(/&amp;/g,'&').replace(/&[a-z#0-9]+;/gi,' ')).filter(s=>/[A-Za-z]{2}/.test(s));
  for(const s of nodes) ok(trText(s)!==s,'Turkish for "'+s.trim().slice(0,80)+'"');
  for(const [k] of COMPOUNDS){ const t=TRAITS[k].desc+' '+TRAITS[k].story; ok(trText(t)!==t&&!/[A-Z][a-z]+ and [A-Z]/.test(trText(t)),'tooltip in Turkish: '+k); ok(trText(TRAITS[k].name)!==TRAITS[k].name,'name '+k); }
  for(const s of ['Becomes','Something new will form','Something new has formed in the pit','Temper','Compounds']) ok(TR_DICT.has(s),s);
});

})();

// ===== from 89-forge
// Heartforging and the late economy (src/game-forge.js, R4 PR A): hearts forge chosen-line set pieces, minor powers, the Tower forge, the gold soft cap.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll,wear}=window.LOTD_T;
const rich=()=>{ fresh(40); S.mode='town'; S.gold=1e6; S.dust=1e4; S.inv=[]; return S; };
const heart=(boss,n)=>{ S.trophies[hfKey(boss)]=(S.trophies[hfKey(boss)]||0)+(n||1); };
const lines=(boss,slot,n)=>hfLinesFor(boss,slot).slice(0,n);

test('Heartforge: every gate boss, warden, secret master and the Hunger has six real lines; masters and the Hunger carry a power (and 1 more)',()=>steps(
  ['every gate boss, warden, secret master and the Hunger has six real lines; masters and the Hunger carry a power',()=>{
  const all=DUNGEONS.map(D=>D.boss[0]).concat(TW_BOSS,SECRET.map(B=>B.name));
  all.forEach(b=>{ ok(HF_LINES[b],'lines for '+b); eq(new Set(HF_LINES[b]).size,6,b); HF_LINES[b].forEach(k=>ok(ROLL_KEYS[k]!=null,b+': '+k)); ok(TROPHY[hfKey(b)],'a heart trophy for '+b); ok(hfInfo(b),b); });
  SECRET.forEach(B=>{ const I=hfInfo(B.name); eq(I.n,3); ok(HF_POW[I.pw],B.name+' power'); eq(HF_POW[I.pw].boss,B.name); });
  const H=hfInfo('The Hunger'); eq(H.pw,'hungry'); eq(H.set,ABBEY); eq(H.n,3);
  DUNGEONS.slice(0,GATE_N).forEach((D,i)=>{ const I=hfInfo(D.boss[0]); eq(I.set,i); eq(I.n,2); ok(!I.pw); });
  const w1=hfInfo(TW_BOSS[0]), w9=hfInfo(TW_BOSS[8]); ok(w9.m>w1.m,'deeper wardens forge stronger lines'); eq(w1.set,5);
  ok(hfInfo('Tunnel Rat')===null,'no heart, no forge');
}],
  ['forging spends a heart, gold and dust and gives a set piece with exactly the chosen lines at the top of their range',()=>{
  rich(); const b=DUNGEONS[2].boss[0]; heart(b,2); const L=lines(b,'weapon',2), c=hfCost(b), g=S.gold, d=S.dust;
  const it=heartforge(b,'weapon',L); ok(it,'forged'); eq(it.hf,b); eq(ITEM[it.id].set,2); eq(ITEM[it.id].slot,'weapon'); ok(!ITEM[it.id].uq);
  eq(it.ro.map(r=>r[0]).join(),L.join(),'the lines you picked'); it.ro.forEach(([k,v])=>eq(v,hfLineVal(hfInfo(b),k),'top of the range'));
  eq(g-S.gold,c.g); eq(d-S.dust,c.d); eq(S.trophies[hfKey(b)],1); eq(T_('heartforged'),1);
  ok(!heartforge(b,'weapon',[L[0]]),'needs two lines'); ok(!heartforge(b,'weapon',[L[0],L[0]]),'two different lines'); ok(!heartforge(b,'weapon',[L[0],'nope']),'from the list');
  heartforge(b,'weapon',L); ok(!S.trophies[hfKey(b)],'the last heart is gone'); ok(!heartforge(b,'weapon',L),'no heart left');
  heart(b); S.mode='battle'; ok(!heartforge(b,'weapon',L),'only in town'); S.mode='town'; S.gold=0; ok(!heartforge(b,'weapon',L),'needs the gold');
}]
));

test('Heartforge: lines respect the slot; secret masters and the Hunger add their power as a third line (and 1 more)',()=>steps(
  ['lines respect the slot; secret masters and the Hunger add their power as a third line',()=>{
  rich(); Object.keys(HF_LINES).forEach(b=>GEAR_SLOTS.forEach(sl=>hfLinesFor(b,sl).forEach(k=>ok(!ROLL_SLOT[k]||ROLL_SLOT[k].includes(sl),b+' '+sl+' '+k))));
  const m=SECRET[1].name; heart(m); const it=heartforge(m,'armor',lines(m,'armor',2)); ok(it); eq(it.ro.length,2); eq(it.pw,powOf(m)); eq(ITEM[it.id].set,5);
  heart('The Hunger'); const h=heartforge('The Hunger','relic',lines('The Hunger','relic',2)); ok(h); eq(h.pw,'hungry'); eq(ITEM[h.id].set,ABBEY,'the Scribe\'s Regalia');
}],
  ['it warns before it spends a heart a held unique still needs; the press-again forges anyway',()=>{
  rich(); const u=Object.values(ITEM).find(d=>d.uq&&!d.tower&&d.set===1); S.inv.push({u:++S.uid,id:u.id}); const k=uniqHeart(u.id), b=k.slice(2); heart(b);
  ok(hfGuard(b),'the unique still needs it'); const L=lines(b,'weapon',2); ok(!heartforge(b,'weapon',L),'not without force');
  ui.tab='hforge'; ui.hfB=b; ui.hfS='weapon'; ui.hfL=L.slice(); ACTIONS.hforge(); eq(ui.confirm,'hf','first press asks'); ok(/Press again: a unique you hold still needs this heart/.test(renderAll('confirm')));
  ACTIONS.hforge(); ok(S.inv.some(it=>it.hf===b),'forged on the second press'); ok(!S.trophies[k]);
  rich(); heart(b,heartsKept(k)+1); ok(!hfGuard(b),'a spare heart forges freely');
}]
));

test('Heartforge: a reforge re-rolls the values but never the lines; a second heart swaps one line',()=>{
  rich(); const b=DUNGEONS[4].boss[0]; heart(b,3); const L=lines(b,'armor',2), it=heartforge(b,'armor',L), I=hfInfo(b);
  for(let i=0;i<10;i++){ hfReroll(it); eq(it.ro.map(r=>r[0]).join(),L.join(),'lines kept'); it.ro.forEach(([k,v])=>ok(v>=Math.round(ROLL_KEYS[k]*I.m*HF_RE[0])-1&&v<=hfLineVal(I,k),'80-100%')); }
  const left=hfLinesFor(b,'armor').filter(k=>!L.includes(k)); ok(left.length>0);
  ok(!hfSwap(it.u,0,L[1]),'not a line it already has'); ok(hfSwap(it.u,0,left[0])); eq(it.ro[0][0],left[0]); eq(it.ro[0][1],hfLineVal(I,left[0])); eq(S.trophies[hfKey(b)],1); eq(T_('hfSwaps'),1);
  ok(!hfSwap(it.u,0,'nope'),'only from its list'); delete S.trophies[hfKey(b)]; ok(!hfSwap(it.u,1,left[1]||left[0]),'needs a heart');
  heart(b); ui.tab='bag'; ui.hfsw=it.u; ok(/data-a="hfswap"/.test(hfSwapHTML(it)),'the swap choices show'); ok(/Heartforged from/.test(itemCard?itemCard(it,''):'Heartforged from'));
});
test('Tower forge: six Tower trophies and gold forge Throne-set gear, sometimes with an extra line',()=>{
  rich(); S.trophies={}; const tk=Object.keys(TROPHY).filter(k=>k.startsWith('t:')); ok(tk.length>0,'Tower trophies exist'); S.trophies[tk[0]]=5;
  ok(!forgeTower('weapon'),'five is not enough'); S.trophies[tk[0]]=TW_FORGE_N*40; const g=S.gold; let extra=0;
  for(let i=0;i<40;i++){ const r=forgeTower(GEAR_SLOTS[i%GEAR_SLOTS.length]); ok(r&&r.it,'forged'); eq(ITEM[r.it.id].set,5); if(r.extra) extra++; S.inv=[]; }
  eq(g-S.gold,40*TW_FORGE_GOLD); ok(!S.trophies[tk[0]],'all spent'); ok(extra>0&&extra<30,'an extra line now and then ('+extra+')');
});
test('Minor powers: Tide, Regrowth, Brood, Scales, Verse, Mirror and the Hungry Page do what they say',()=>{
  fresh(40); const t=foe({hp:1e6,atk:100}); arena([t],0); S.mode='battle'; const P=S.player; const put=pw=>{ S.equip.relic={u:++S.uid,id:Object.values(ITEM).find(d=>d.slot==='relic'&&!d.uq&&d.set===5).id,hf:'x',pw}; };
  put('tide'); P.mana=0; S.run.turn=3; hfTurn(); eq(P.mana,Math.round(pMana()*.06));
  put('regrow'); const m=mkMinion({lvl:30}); m.hp=1; hfTurn(); ok(m.hp>1,'mends');
  put('brood'); eq(hfPoison(t,'poison',100),125,'on a foe'); eq(hfPoison(m,'poison',100),100,'not on your own'); eq(hfPoison(S.player,'poison',100),100); eq(hfPoison(t,'bleed',100),100,'poison only');
  put('scales'); HITTER=t; const h=t.hp; hfScales(P,500); ok(t.hp<h,'the blow comes back as fire'); HITTER=null;
  put('mirror'); S.run.mirU=0; ok(hfFree(),'first skill free'); hfSkill(); ok(!hfFree());
  put('verse'); S.run.verseN=0; ok(!hfFree()); hfSkill(); hfSkill(); ok(hfFree(),'the third is free'); hfSkill(); ok(!hfFree());
  put('hungry'); P.hp=1; hfKill(t); eq(P.hp,1+Math.round(pMax()*.03));
  put(null); P.mana=0; hfTurn(); eq(P.mana,0,'no power, nothing');
});
test('Late gold: past level 35 the level part of gold grows at a third; old saves keep heartforged items and lose bad fields',()=>{
  eq(softLv(10),10); eq(softLv(GOLD_SOFT_LV),GOLD_SOFT_LV); eq(softLv(GOLD_SOFT_LV+30),GOLD_SOFT_LV+30*GOLD_SOFT_K); ok(softLv(80)<80);
  rich(); const b=DUNGEONS[0].boss[0]; heart(b); const it=heartforge(b,'weapon',lines(b,'weapon',2)); S.inv.push({u:++S.uid,id:it.id,hf:'Nobody',pw:'tide'},{u:++S.uid,id:it.id,pw:'brood'});
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); const a=g.inv.find(x=>x.u===it.u); eq(a.hf,b,'kept'); eq(a.ro.length,2);
  const bad=g.inv.slice(-2); ok(bad.every(x=>x.hf==null&&x.pw==null),'unknown boss or a power without a heart is cleared');
});
test('Abbey gear stays in the abbey: the Scribe\'s Regalia drops nowhere else',()=>{
  fresh(60); for(let di=0;di<GATE_N;di++) ['vanguard','striker','mender'].forEach(r=>[true,false].forEach(b=>(tableFor(di,r,b,false)||[]).forEach(row=>{ const id=Array.isArray(row)?row[0]:row.id||row; ok(!ITEM[id]||ITEM[id].set!==ABBEY,'gate '+di+' '+id); })));
  ok((towerTable?towerTable(100):[]).every(row=>{ const id=Array.isArray(row)?row[0]:row.id||row; return !ITEM[id]||ITEM[id].set!==ABBEY; }),'not in the Tower');
});
test('Heartforge: the Forge, the Codex and Turkish',()=>{
  rich(); heart(SECRET[0].name); heart(DUNGEONS[1].boss[0]); S.kills[SECRET[0].name]=1; S.kills[DUNGEONS[1].boss[0]]=1; ui.tab='hforge'; ui.hfB=SECRET[0].name;
  const h=renderAll('forge'); ok(/Heartforge/.test(h)&&/data-a="hfb"/.test(h)&&/data-a="hfl"/.test(h)&&/data-a="hforge"/.test(h)); ok(h.includes(HF_POW[powOf(SECRET[0].name)].name),'the power is named');
  ACTIONS.hfl(lines(SECRET[0].name,'weapon',1)[0]); ACTIONS.hfl(lines(SECRET[0].name,'weapon',2)[1]); eq(ui.hfL.length,2); ACTIONS.hforge(); ok(S.inv.some(it=>it.pw===powOf(SECRET[0].name)),'forged from the screen');
  const c=codexSection('forge'); ok(c.includes(SECRET[0].name)&&c.includes('Hell Tower forge')&&c.includes('Late gold'));
  VIEW.lang='tr'; Object.values(HF_POW).forEach(p=>{ ok(trText(p.name)!==p.name,p.name); ok(trText(p.desc)!==p.desc,p.desc); });
  ['Heartforge','Hell Tower forge','Heartforged from The Rat King','Swap a line','Your bag is full','Press again: a unique you hold still needs this heart'].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
})();

// ===== from 90-brewing
// Brewing 2.0, the belt and run prep (src/game-brew.js, R4 PR B): recipes by part and gate, oils, incense, charms, banners, draughts.
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const pouch=(g,n)=>{ S.trophies={}; for(const k in TROPHY) if(!k.startsWith('b:')&&partGate(k)>=(g||0)) S.trophies[k]=n||3; };
const town=()=>{ fresh(40); S.mode='town'; S.gold=1e5; S.dust=1e3; return S; };

test('Brewing: every trophy kind has a role; recipes need their parts from a deep enough gate, spend the cheapest and some gold (and 1 more)',()=>steps(
  ['every trophy kind has a role; recipes need their parts from a deep enough gate, spend the cheapest and some gold',()=>{
  Object.keys(TROPHY).filter(k=>!k.startsWith('b:')).forEach(k=>ok(TROPHY_PART[TROPHY[k].role],k+' has a role'));
  town(); S.ti=S.ti||{}; S.ti.brewed=1; S.trophies={}; ok(!brewCan('oil_fire'),'no parts');   /* R38: brewing open (game-pacing) */
  const lo=Object.keys(TROPHY).filter(k=>!k.startsWith('b:')&&!k.startsWith('t:')&&trophyGate(k)<2);
  lo.forEach(k=>S.trophies[k]=9); ok(!brewCan('oil_fire'),'gate E and D parts do not make an oil'); ok(brewCan('inc_low')===lo.some(k=>TROPHY[k].role==='mender'&&trophyGate(k)>=1),'Low Incense takes gate D menders');
  pouch(2,3); const n0=Object.values(S.trophies).reduce((a,b)=>a+b,0), g=S.gold; ok(brewIt('oil_fire')); eq(stashN('oil_fire'),1); eq(g-S.gold,brewGold('oil_fire')); eq(n0-Object.values(S.trophies).reduce((a,b)=>a+b,0),4,'3 striker + 1 reaper');
  const tw=Object.keys(TROPHY).filter(k=>k.startsWith('t:')); S.trophies={}; tw.forEach(k=>S.trophies[k]=Math.max(3,PACE_BREW_TRO));   /* R38: brewing opens on a set of one kind */ ok(brewCan('bn_courage')||!tw.some(k=>TROPHY[k].role==='vanguard'),'Tower trophies count as the deepest gate');
  S.mode='battle'; pouch(0,9); ok(!brewIt('dr_iron'),'only in town');
}],
  ['the stash holds five of each; charms take spare hearts, never those a unique still needs',()=>{
  town(); pouch(0,50); for(let i=0;i<7;i++) brewIt('inc_low'); eq(stashN('inc_low'),BREW_STASH);
  S.trophies={'b:The Rat King':1}; ok(!brewCan('ch_draft'),'two hearts'); S.trophies['b:The Rat King']=2; ok(brewIt('ch_draft')); ok(!S.trophies['b:The Rat King']);
  const u=Object.values(ITEM).find(d=>d.uq&&!d.tower&&d.set===0); S.inv.push({u:++S.uid,id:u.id}); S.trophies['b:The Rat King']=3; ok(!brewCan('ch_draft'),'the unique needs them'); eq(spareHearts().length,0);
}]
));

test('Belt: draughts go on the belt; it holds one more at Forge levels 2 and 3; old belts load',()=>{
  town(); pouch(0,50); eq(beltMax(),BELT_MAX); for(let i=0;i<9;i++) brewIt('dr_iron'); eq(S.belt.iron,BELT_MAX);
  S.build.forge=2; eq(beltMax(),BELT_MAX+1); S.build.forge=3; eq(beltMax(),Math.min(BELT_CAP,BELT_MAX+2)); ok(brewIt('dr_iron')); S.gold=1e5; ok(buyPotion('hp')&&buyPotion('hp')&&buyPotion('hp')&&buyPotion('hp'),'four potions with the bigger belt');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{belt:{hp:2,mp:1}})))); eq(g.belt.hp,2); ok(!g.belt.iron,'no draughts in an old belt');
  const g2=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{belt:{hp:9,mp:0,iron:9},build:{}})))); eq(g2.belt.hp,BELT_MAX); eq(g2.belt.iron,BELT_MAX);
});
test('Draughts: the Iron Draught softens every blow for two turns; Bloodwine mends your whole side',()=>{
  fresh(30); const t=foe({hp:1e6,atk:100}); arena([t],0); S.mode='battle'; const P=S.player, m=mkMinion({lvl:20}); S.belt.iron=1; S.belt.blood=1;
  P.hp=pMax(); let h=P.hp; hurtAlly(P,100); const full=h-P.hp; P.hp=pMax(); ok(drink('iron')); eq(S.belt.iron,0); h=P.hp; hurtAlly(P,100); eq(h-P.hp,Math.round(full*(1-IRON_DR)),'25% less');
  const mh=m.hp; hurtAlly(m,100); ok(mh-m.hp<100,'minions too'); S.run.turn+=IRON_TURNS; P.hp=pMax(); h=P.hp; hurtAlly(P,100); eq(h-P.hp,full,'wears off');
  P.hp=10; m.hp=1; ok(drink('blood')); ok(P.hp>10&&m.hp>1,'both mended'); eq(S.belt.blood,0); ok(!drink('blood'),'none left');
  S.belt.iron=1; S.pacts=['dry']; S.belt.hp=1; ok(!drink('hp'),'Dry Throat: no potions'); P.hp=pMax(); ok(drink('iron'),'draughts still work'); h=P.hp; hurtAlly(P,100); eq(h-P.hp,Math.round(full*(1-IRON_DR*PACT_DRY)),'at half');
});
test('Run prep: an armed oil, incense and charm go with each gate run while the stash lasts',()=>{
  town(); setLvl(20); pouch(3,30); brewIt('oil_fire'); brewIt('inc_grave'); S.trophies['b:The Rat King']=2; brewIt('ch_lantern');
  ok(prepSet('oil','oil_fire')&&prepSet('inc','inc_grave')&&prepSet('charm','ch_lantern')); ok(!prepSet('oil','inc_low'),'kind must match'); ok(!prepSet('charm','ch_quiet'),'Quiet Grave is burned, not carried');
  S.watches=WATCHES; startRun(0); const r=S.run; eq(r.oil,'oil_fire'); eq(r.inc,'inc_grave'); eq(r.charm,'ch_lantern'); eq(stashN('oil_fire'),0); eq(T_('prepUsed'),3);
  S.mode='town'; S.run=null; startRun(0); ok(!S.run.oil,'the stash ran out'); eq(S.prep.oil,'oil_fire','still armed for next time');
  S.mode='town'; S.run=null; ok(prepSet('oil','oil_fire')); ok(!S.prep.oil,'pressing again disarms');
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{prep:{oil:'inc_low',inc:'inc_grave',charm:'nope'},stash:{oil_fire:99,dr_iron:2,x:1}}))));
  eq(JSON.stringify(g.prep),JSON.stringify({inc:'inc_grave'})); eq(JSON.stringify(g.stash),JSON.stringify({oil_fire:BREW_STASH}));
});
test('Oils, incense and charms do what they say',()=>{
  fresh(30); const t=foe({hp:1e6,atk:1}); arena([t],1); S.mode='battle'; const r=S.run, m=mkMinion({lvl:20,role:'striker'});
  r.oil='oil_frost'; eq(minionType(m),'frost'); const w=foeRes(t,'frost')<0; HITTER=m; eq(oilK(t,'frost'),w?1+OIL_WEAK:1); eq(oilK(t,'fire'),1); HITTER=S.player; eq(oilK(t,'frost'),1,'only the army'); HITTER=null; r.oil=null;
  const c={id:'c1',name:'Tunnel Rat',base:'Tunnel Rat',role:'striker',rankI:0,lvl:20,boss:false,elite:false}; const c0=raiseChance(c);
  r.inc='inc_low'; eq(raiseChance(c),Math.min(RAISE_MAX,c0+INC_LOW)); r.inc='inc_grave'; eq(raiseChance(c),Math.min(RAISE_MAX,c0+INC_GRAVE)); r.inc=null;
  r.charm='ch_draft'; const P=S.player; P.hp=0; ok(!playerFalls(),'Second Draft'); eq(P.hp,Math.round(pMax()*DRAFT_HP)); P.hp=0; r.revives=9; S.mode='battle';
  r.charm='ch_door'; for(let i=0;i<20;i++){ r.room=0; const d=rollDoors(r); ok(d.includes('elite'),'an elite door'); }
  r.charm='ch_lantern'; ok(doorSight(1)>=1,'the Lantern reads the doors');
  r.charm='ch_order'; mkMinion({lvl:20,role:'vanguard'}); r.cmd={}; ok(command('vanguard')); ok(canCommand('vanguard'),'a second order'); ok(command('vanguard')); ok(!canCommand('vanguard'),'only once');
});
test('Abbot\'s Incense brings a Soul to the boss room; a Quiet Grave pushes the siege; banners ride with raids',()=>{
  fresh(30); S.mode='town'; S.watches=WATCHES; S.stash={inc_abbot:1}; S.prep={inc:'inc_abbot'}; startRun(0); const r=S.run; r.room=r.rooms-1; const s0=r.souls||0; spawnRoom(); eq(r.souls,s0+1); spawnRoom(); eq(r.souls,s0+1,'once');
  fresh(40); S.mode='town'; S.stash={ch_quiet:1}; S.siege={next:S.day+2,pending:false,dmg:null,warned:0}; const open=siegeOpen(); ok(useCharm('ch_quiet')===open); if(open) eq(S.siege.next,S.day+2+QUIET_DAYS);
  const o={}; S.stash={bn_courage:1}; S.prep={banner:'bn_courage'}; bannerTake(o); eq(o.bn,'bn_courage'); eq(stashN('bn_courage'),0); eq(bannerOdds(o,.5),.5+BANNER_ODDS); eq(bannerGold({bn:'bn_spoils'}),BANNER_GOLD);
  S.stash={bn_host:1}; S.prep={banner:'bn_host'}; const c={stage:0,boss:false}; eq(squadMax(c),1+RAID_SQUAD+1,'the Host');
});
test('Brewing: the market, the Gates tab, the battle buttons and Turkish',()=>{
  town(); pouch(3,30); brewIt('oil_fire'); brewIt('dr_iron'); ui.tab='brew'; let h=renderAll('brew'); ok(/data-a="brewx"/.test(h)&&h.includes('Oil of Embers')&&h.includes('Bone charms'));
  ACTIONS.brewx('inc_low'); eq(stashN('inc_low'),1); ui.tab='gates'; h=renderAll('gates'); ok(/Run prep/.test(h)&&/data-a="prep"/.test(h)); ACTIONS.prep('oil|oil_fire'); eq(S.prep.oil,'oil_fire');
  fresh(30); arena([foe({hp:1e6})],0); S.mode='battle'; S.belt.iron=1; h=renderAll('battle'); ok(/data-k="pot:iron"/.test(h),'the draught button');
  VIEW.lang='tr'; BREW_IDS.forEach(id=>{ ok(trText(BREWS[id].name)!==BREWS[id].name,id); ok(trText(BREWS[id].desc)!==BREWS[id].desc,id+' desc'); });
  Object.values(BREW_KIND_NAME).forEach(s=>ok(trText(s)!==s,s)); ['Run prep','Brewing','Iron Draught','Bloodwine'].forEach(s=>ok(trText(s)!==s,s)); VIEW.lang='en';
});
})();

// ===== from 91-trade
// Commissions and the black market (src/game-brew.js, R4 PR B).
(function(){
const {test,ok,eq,fix,fresh,setLvl,foe,arena,mkMinion,renderAll}=window.LOTD_T;
const town=d=>{ fresh(40); S.mode='town'; S.day=d||8; S.gold=1e5; S.dust=100; S.build={crypt:1,forge:1,ossuary:1,altar:1}; return S; };

test('Commissions: three a week, new each week, valid orders only (and 2 more)',()=>steps(
  ['three a week, new each week, valid orders only',()=>{
  town(8); const a=commissions(); eq(a.length,COMM_N); a.forEach(c=>ok(['tro','hf','min'].includes(c.k))); eq(S.comm.week,weekOf(8));
  S.day=13; ok(commissions()===a,'the same week'); S.day=15; ok(commissions()!==a,'a new week'); eq(S.comm.week,weekOf(15));
  for(let i=0;i<30;i++){ S.comm=null; commissions().forEach(c=>{ if(c.k==='tro'){ ok(c.g<=topGate()&&c.n>=4&&c.n<=8); ok(DUNGEONS[c.g].mobs.some(m=>m[1]===c.role),'the gate has that role'); } if(c.k==='hf') ok(T_('heartforged')>0); }); }
}],
  ['a trophy order takes the parts and pays more than selling them; a filled one cannot be filled twice',()=>{
  town(8); S.comm={week:weekOf(8),list:[{k:'tro',role:'striker',g:0,n:4}]}; const ks=Object.keys(TROPHY).filter(k=>!k.startsWith('b:')&&TROPHY[k].role==='striker'&&trophyGate(k)===0); ok(ks.length>0);
  S.trophies={}; S.trophies[ks[0]]=3; ok(!commCan(0),'three is not four'); S.trophies[ks[0]]=5; const g=S.gold, d=S.dust, p=commFill(0); ok(p); eq(S.gold-g,p.g); eq(S.dust-d,p.d); eq(S.trophies[ks[0]],1);
  ok(p.g>4*TROPHY[ks[0]].value*2,'pays well over the price'); ok(!commFill(0),'once'); eq(T_('commissions'),1);
}],
  ['a heartforged piece or a grown minion can be handed over',()=>{
  town(8); const it=addItem(Object.values(ITEM).find(d=>!d.uq&&d.slot==='armor').id); it.hf='The Rat King'; S.comm={week:weekOf(8),list:[{k:'hf',slot:'armor'},{k:'min',role:'striker',st:1}]};
  ok(commFill(0)); ok(!S.inv.includes(it),'the piece goes'); const m=mkMinion({lvl:20,role:'striker'}); m.stage=0; ok(!commCan(1),'not grown'); m.stage=1; const n=S.army.length; ok(commFill(1)); eq(S.army.length,n-1);
  const g=normalizeSave(JSON.parse(JSON.stringify(Object.assign({},S,{comm:{week:1,list:[{k:'tro',role:'x',g:0,n:4},{k:'hf',slot:'armor'},{k:'nope'}]}})))); eq(g.comm.list.length,1);
}]
));

test('Black market: open every seventh day; each trade is exact and once a week',()=>{
  town(6); ok(!bmOpen()); S.day=7; ok(bmOpen()); S.day=13; ok(!bmOpen()); S.day=14; ok(bmOpen());
  const c=Object.keys(TROPHY).filter(k=>!k.startsWith('b:')&&!k.startsWith('t:')&&trophyGate(k)>=2); S.trophies={}; S.trophies[c[0]]=BM_DUST_TRO+2; const d=S.dust; ok(bmTrade('dust')); eq(S.dust-d,BM_DUST); eq(S.trophies[c[0]],2); ok(!bmTrade('dust'),'once a week');
  S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1}; S.trophies['b:The Rat King']=3; const key='b:'+DUNGEONS[2].boss[0]; ok(bmTrade('heart')); ok(!S.trophies['b:The Rat King']); eq(S.trophies[key],1);
  S.tower.best=30; const tk=Object.keys(TROPHY).filter(k=>k.startsWith('t:')); S.trophies[tk[0]]=BM_TW; ok(bmTrade('warden')); eq(S.trophies['b:'+TW_BOSS[2]],1); ok(!S.trophies[tk[0]]);
  S.trophies['b:'+SECRET[0].name]=1; const n=S.inv.length; ok(bmTrade('piece','relic')); eq(S.inv.length,n+1); eq(ITEM[S.inv[n].id].slot,'relic');
  const g=S.gold; ok(bmTrade('soul')); eq(g-S.gold,BM_SOUL_GOLD); ok(S.prep.soul); S.watches=WATCHES; setLvl(30); startRun(0); eq(S.run.souls,1); ok(!S.prep.soul,'spent');
  S.mode='town'; S.run=null; S.day=21; ok(!bmUsed('dust'),'a new week');
});
test('Trade: the board, the stall, the Codex and Turkish',()=>{
  town(7); S.comm=null; ui.tab='gates'; let h=renderAll('board'); ok(/The market<\/span>/.test(h),'commissions on the Board'); ui.tab='bm'; h=renderAll('bm'); ok(/data-a="bmt"/.test(h));
  S.day=8; h=renderAll('shut'); ok(/The stall is shut/.test(h)&&/day 14/.test(h));
  const c=codexSection('trade'); ok(c.includes('Black market')&&c.includes('Commissions')); const s=codexSection('supplies'); ok(s.includes('Iron Draught')&&s.includes('Second Draft'));
  VIEW.lang='tr'; Object.values(BM_TRADES).forEach(T=>ok(trText(T.name)!==T.name,T.name)); commissions().forEach(x=>ok(trText(commTxt(x))!==commTxt(x),commTxt(x))); VIEW.lang='en';
});
})();

// ===== from 98-purse
// One purse, R33 (src/game-purse.js): every currency's new sources and sinks, the black market's converter, the four
// research nodes that cost a second currency, abyssal trophies and lines, the Delver pieces, the tournament's line, the
// Purse page, the save, the Codex and Turkish.
(function(){
const {test,ok,eq,fresh,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const town=(lv,b)=>{ fresh(lv||40); S.mode='town'; S.gold=1e6; S.dust=1e4; S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1,4:1}; S.build=Object.assign({crypt:2,forge:1,library:2,yard:2,embalm:3,workshop:1,garden:1},b||{}); S.watches=WATCHES; S.day=42; return S; };
const tem=()=>{ const it=addItem(Object.values(ITEM).find(d=>!d.uq&&!d.tower&&d.set===3&&d.slot==='weapon').id,[['atk',1]]); return it; };
test('Purse: the table lists every currency the save counts, and each source and sink names a function that exists',()=>{
  town(); const keys=PURSE.map(C=>C.k); for(const k of ['gold','dust','shards','tok','ess','spirits','rp','parts','ore','salt','abyss','seal']) ok(keys.includes(k),'listed: '+k);
  for(const C of PURSE){ ok(typeof C.held()==='number','held: '+C.k); ok(C.src.length>=1&&C.sink.length>=1,C.k);
    for(const [t,cx,fn] of C.src.concat(C.sink)){ ok(typeof window[fn]==='function'||typeof eval(fn)==='function',C.k+': '+fn+' exists'); ok(t.length>3); } }
  for(const k of ['shards','tok','ess','spirits','parts','ore','salt']){ const C=PURSE.find(x=>x.k===k); ok(C.src.length>=3&&C.sink.length>=3,k+': three sources and three sinks'); }
  ui.tab='purse'; const h=renderAll('purse'); ok(/id="h-ps">The Purse/.test(h)); ok(/Not met yet/.test(h),'a currency never earned shows its first source');
  S.rift={best:5,shards:7}; ok(/Rift Shards <span class="u-tag num">7/.test(renderAll('purse2')));
});
test('Purse: crypt raids, nemeses, the Pit, the Orchard, spells and the Choir pay the new sources, each in its condition',()=>{
  town(); S.trophies=S.trophies||{}; let L={day:42}; psRepelled(L,'robbers',{fallen:[]}); eq(S.pit.tok,1); ok(/1 Pit token/.test(L.ps));
  L={day:43}; S.rp=0; psRepelled(L,'delvers',{fallen:[{lock:1}]}); eq(S.pit.tok,4); eq(riftShards(),2); eq(S.rp,5); eq(S.map.ore,1); ok(/lump of ore/.test(L.ps)); ok(crLine(Object.assign(L,{band:'delvers',won:true})).includes('The purse:'));
  S.rp=0; psNemesis({g:2}); eq(S.rp,3); eq(riftShards(),2,'no shards under the Throne'); psNemesis({g:5}); eq(riftShards(),5);
  const tok=S.pit.tok; ok(psVillageChamp()===2); eq(S.pit.tok,tok+2);
  S.rp=0; ok(/heartforged line/.test(psTour())); eq(S.rp,5); eq(S.pit.hfl,1);
  const M=mapSt(); M.ore=0; eq(psOrchard({t:{k:'raid',di:4},won:2}),2); eq(psOrchard({t:{k:'raid',di:3},won:2}),0);
  S.spells=['Grave Robber|0','Grave Robber|0']; S.essence=0; const r={souls:0,lantern:[]}; spiritBank(r,'clear'); eq(S.essence,1,'two spells kept: an essence'); r.spX=1; spiritBank(r,'clear'); eq(S.essence,1,'a spell spent: none');
  eq(psFellSouls({souls:6}),0,'only the Choir');
  PURSE_ON=false; L={day:44}; psRepelled(L,'delvers',{fallen:[]}); ok(!L.ps,'off: nothing'); PURSE_ON=true;
});
test('Purse: Shard and ore temper, the lens, the Drill, trap tokens, the door, the garden, rest and rubbing each spend and do what they say, within their caps',()=>{
  town(); const it=tem(); S.rift={best:5,shards:20}; const n=psShardTemper(it), g=S.gold;
  ok(temper(it.u,0,'s')); eq(S.gold,g,'no gold'); eq(riftShards(),20-n); ok(!temper(it.u,0,'s'),'one a day'); S.day++;
  mapSt().ore=3; const c=temperCost(it), g2=S.gold; ok(temper(it.u,0,'o')); eq(g2-S.gold,Math.round(c*(1-2*PS_ORE_K))); eq(S.map.ore,1);
  S.rp=0; S.rift.shards=50; eq(psLens(15),30); eq(psLensLeft(),5); ok(psLensWhy(6)!==''); eq(psLens(5),10); eq(psLensLeft(),0); S.day+=7; eq(psLensLeft(),PS_LENS_WK,'a new week');
  S.army=[mkMinion({lvl:30})]; const m=mkMinion({lvl:10}); S.reserve=[m]; pitSt().tok=10; const xp0=m.lvl*1e6+m.xp; ok(psDrill(m.uid)>=0); ok(m.lvl*1e6+m.xp>xp0,'it trained'); eq(S.pit.tok,2); eq(psDrillWhy(m.uid),'It takes '+PS_DRILL+' Pit tokens.');
  crSt(); pitSt().tok=20; const g3=S.gold; ok(psTrap(0,'mirror')); eq(g3-S.gold,1000,'half the gold'); eq(S.pit.tok,10); ok(S.crypt.rooms[0].tr.includes('mirror'));
  S.essence=10; S.run={rooms:3,room:2,souls:0,di:2,log:[],events:[]}; S.mode='battle'; ok(psDoor()); eq(S.run.souls,1); eq(S.essence,5); eq(psDoorWhy(),'Once a run.'); S.run.room=1; delete S.run.psDoor; ok(/boss room/.test(psDoorWhy())); S.run=null; S.mode='town';
  S.garden=[{c:{name:'Ghoul',base:'Ghoul',lvl:5},d:S.day,f:{}}]; S.essence=5; ok(fertilize(0,'ess')); eq(S.garden[0].d,S.day-1); eq(S.essence,2); ok(!fertCan(S.garden[0],'ess'),'once a plot');
  vilAll().salt=2; ok(fertilize(0,'gsalt')); eq(S.garden[0].f.salt,1); eq(S.vil.salt,1);
  S.player.corr=10; S.spirits={'Ghoul|0':5}; for(let i=0;i<PS_REST;i++) ok(psRest('Ghoul|0')); ok(corr()<10); ok(psRestWhy('Ghoul|0')!=='','three a day'); S.day++; ok(psRest('Ghoul|0'));
  S.memorial=[{nick:'Bob',name:'Ghoul',kind:'Ghoul',rk:0,st:1,day:3,lvl:5,tr:[]}]; const e=S.memorial[0], hc=psRubCost(e), g4=S.gold; eq(hc,Math.round(headCost(e)*.75)); ok(psRub(0)); eq(g4-S.gold,hc); eq(e.hs,1); ok(!S.spirits['Ghoul|0'],'the last spirit of its kind spent');
  S.dust=100; vilAll().salt=0; ok(psSaltMake()); eq(S.vil.salt,1); eq(S.dust,100-PS_SALT_DUST); S.build.embalm=2; ok(psSaltWhy()!=='');
});
test('Purse: parts make charms and banners, ore plates a construct, and a Pit champion cuts into parts',()=>{
  town(); const name=charmKinds().find(n=>charmKnown(n))||Object.keys(KIT_OF).find(n=>charmKey(n)); if(!charmKnown(name)){ S.kills=S.kills||{}; S.kills[name]=999; }
  S.parts={[name]:2}; S.trophies[charmKey(name)]=0; eq(psCharmParts(name),2); eq(psCharmTro(name),0); ok(craftWhy(name)!==''); eq(craftWhy(name,true),''); ok(craftCharm(name,true)); ok(!S.parts[name],'two parts spent');
  S.parts={[name]:3}; S.stash={}; ok(psCloth('bn_host')); eq(stashN('bn_host'),1); eq(psPartN(),1);
  const m=mkMinion({lvl:10}); m.cons={fr:name,ar:name,hd:name,co:''}; m.broken=S.day-1; S.broken=[m]; mapSt().ore=1; const g=S.gold; ok(repairCons(m.uid,true)); eq(S.gold,g,'no gold'); ok(!S.map.ore);
  pitSt().beat=[0]; S.pit.tok=20; const k=psCut(0); ok(k); eq(partsOf(k),2+(k===name?1:0)); eq(S.pit.tok,20-PIT_BODY); ok(pitBodyWhy(0)!=='','the body is taken');
});
test('Purse: the converter: every line loses at least 10% at PURSE_VAL, the trade graph has no cycle, each line once a week',()=>{
  town(); for(const k of PS_CV_IDS){ const C=PURSE_CV[k], gv=PURSE_VAL[C.give[0]]*C.give[1], tv=PURSE_VAL[C.take[0]]*C.take[1]; ok(gv<=tv*.9,k+': '+gv+' for '+tv); }
  const edges=PS_CV_IDS.map(k=>[PURSE_CV[k].take[0],PURSE_CV[k].give[0]]).concat([['troC','dust'],['heart','heart']].filter(e=>e[0]!==e[1]));
  const reach=(a,seen)=>{ for(const [x,y] of edges) if(x===a&&!seen.has(y)){ seen.add(y); reach(y,seen); } return seen; };
  for(const [a] of edges) ok(!reach(a,new Set()).has(a),'no cycle through '+a);
  S.day=49; ok(bmOpen()); S.dust=100; vilAll().salt=0; ok(psCv('salt')); eq(S.vil.salt,5); eq(psCvWhy('salt'),'Traded this week.'); S.rift={best:0,shards:5}; ok(psCv('tok')); eq(S.rift.shards,2);
  ui.tab='bm'; ok(/The converter/.test(renderAll('m2'))); ui.mk=null; S.day=50; ok(psCvWhy('tok')!=='','shut on other days');
  CRYPT_ON=false; S.day=56; const g=S.gold; ok(psCv('seal')); eq(g-S.gold,PS_SEAL_G); ok(psSeals()>=1); CRYPT_ON=true; S.day=63; eq(psCvWhy('seal'),'off','the seal is for a shut crypt only');
});
test('Purse: abyssal trophies drop past floor 100 only, forge a Throne piece with one abyssal line, and the lines cap (and 1 more)',()=>steps(
  ['abyssal trophies drop past floor 100 only, forge a Throne piece with one abyssal line, and the lines cap',()=>{
  town(); const r={loot:[],events:[],gold:0,spoils:[]}; towerBossLoot(100,r); ok(!r.troph||!Object.keys(r.troph).some(k=>k.startsWith('a:')),'not at 100'); const r2={loot:[],events:[],gold:0,spoils:[]}; towerBossLoot(110,r2); ok(Object.keys(r2.troph).some(k=>k.startsWith('a:')));
  S.trophies['a:moth']=6; const it=psAbyssForge('weapon','deep'); ok(it); eq(ITEM[it.id].set,5); eq(it.ab,'deep'); eq(psAbyss(),0);
  S.equip.weapon=it; S.tower.best=160; eq(purseB('dmgp'),6); S.tower.best=999; eq(purseB('dmgp'),15,'capped');
  const a2=addItem(Object.values(ITEM).find(d=>!d.uq&&!d.tower&&d.set===5&&d.slot==='armor').id); a2.ab='press'; S.equip.armor=a2; eq(purseB('drp'),0,'outside the Tower'); S.run={tw:1}; eq(purseB('drp'),10); S.run=null;
}],
  ['Delver pieces: two give road damage, three double the crypt\'s traps and pay delvers more',()=>{
  town(); S.trophies['d:Paladin']=12; S.equip={}; const pieces=GEAR_SLOTS.map(sl=>psDvForge(sl)); ok(pieces.every(it=>it&&it.dv===1)); eq(ITEM[pieces[0].id].set,psDvGate());
  S.equip.weapon=pieces[0]; eq(psDvN(),1); S.run={sv:'den'}; eq(purseB('dmgp'),0); S.equip.armor=pieces[1]; eq(purseB('dmgp'),PS_DV_ROAD); S.run=null; eq(purseB('dmgp'),0,'not at a gate');
  eq(psDvTrap(),0); S.equip.relic=pieces[2]; eq(psDvTrap(),PS_DV_TRAP); S.rp=0; const L={day:50}; psRepelled(L,'delvers',{fallen:[]}); eq(S.rp,5+PS_DV_RP);
  const party=[{n:'A',hp:100,maxHp:100,atk:1,role:'striker'}], rooms=[{t:'hall',tr:['spikes'],posts:[]},{t:'treasure',tr:[],posts:[]}]; const res=crSim(rooms,party,false,7); ok(res.lines.some(x=>/second time/.test(x[1]))); eq(party[0].hp,100-15-8);
}]
));

test('Purse: the tournament line goes on a free slot, or waits; the four nodes cost both currencies and their hooks read them',()=>{
  town(); S.pit=Object.assign(pitSt(),{hfl:1}); const it=tem(); ok(psHfPieces().includes(it)); const k=psHfKeys(it)[0]; ok(psHfApply(it.u,k)); eq(it.ro.length,2); eq(it.ro[1][1],Math.max(1,Math.round(rollMax(it,k)*PS_HF_K))); ok(!S.pit.hfl); ok(!psHfApply(it.u,psHfKeys(it)[0]),'nothing held');
  S.rp=100; S.research={clean:1,sinew:1,manalines:1,ledgerm:1,ledger:1,cold:1}; S.rift={best:0,shards:0}; ok(/Rift Shards/.test(rsWhy('lens'))); S.rift.shards=20; ok(rsLearn('lens')); eq(S.rift.shards,0); ok(rbK()>RB_OUT);
  S.essence=40; const lc=lanternCap(); ok(rsLearn('wells')); eq(lanternCap(),lc+1); eq(rsBossCall(),15); eq(S.essence||0,0);
  vilAll().salt=6; ok(rsLearn('salted')); eq(S.vil.salt,1); pitSt().tok=30; ok(rsLearn('drills')); eq(S.pit.tok,0);
  S.army=[mkMinion({lvl:30})]; const m=mkMinion({lvl:10}); S.reserve=[m]; psPitFought([m.uid]); ok(Array.isArray(S.pit.du)); const xp0=m.lvl*1e6+m.xp; S.day++; psPitDrills(); ok(m.lvl*1e6+m.xp>xp0,'the Yard drilled it'); ok(!S.pit.du);
  if(MAP_ON){ S.vil.mill.st=40; const d=mapDist(mapPos(),'vm'); eq(tripSteps('vm'),Math.max(0,d-1+wxLong(d))); }
});
test('Purse: off switches it all; the save keeps the new keys, cleans them, and an old save loads unchanged; Codex and Turkish',()=>{
  town(); S.purse={d:S.day,st:S.day,lw:6,ln:5,rest:2,zz:4}; S.pit=Object.assign(pitSt(),{hfl:7,du:[S.day,1,2]}); const it=tem(); it.ab='nope'; const it2=tem(); it2.dv=3; S.trophies['a:moth']=2;
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('zz' in g.purse)); eq(g.purse.ln,5); eq(g.pit.hfl,1); eq(g.pit.du.length,3); ok(!g.inv.find(x=>x.u===it.u).ab); eq(g.inv.find(x=>x.u===it2.u).dv,1); eq(g.trophies['a:moth'],2);
  eq(JSON.stringify(normalizeSave(JSON.parse(JSON.stringify(g)))),JSON.stringify(g),'a round trip keeps it');
  town(); delete S.purse; const g2=normalizeSave(JSON.parse(JSON.stringify(S))); ok(!('purse' in g2)); ok(!g2.pit||!('hfl' in g2.pit));
  PURSE_ON=false; S.rift={best:0,shards:50}; const it3=tem(); ok(!temper(it3.u,0,'s')); eq(psLens(5),0); ok(psCvWhy('salt')==='off'); eq(rsWhy2('lens'),'off'); eq(purseB('dmgp'),0); PURSE_ON=true;
  ok(cdx('purse').includes('converter')); ok(cdx('purse').includes('Abyssal trophies'));
  for(const x of ['The Purse','Rift Shards','Pit tokens','Shard Lenses','Pit Drills','Essence Wells','Salted Roads','Deep-forged','Pressure-tempered','Temper · 2 Rift Shards','A Soul at the door · 5 Soul Essence','The converter','For 3 Rift Shards.','Rough values in gold, as the black market weighs them: a shard 300, a token 150, an essence 100, a part 500, an ore 120, a sack 80.','Lay a spirit to rest: corruption -1, 3 a day (2 left today).','Research · 20 + 30 Pit tokens']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('purse');
});
})();
