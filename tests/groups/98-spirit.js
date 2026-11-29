// Spirits and soulbinding, R26 PR A (src/game-spirit.js): spirits from failed raises, the lantern and its cap, banking and
// the fall, Soul Essence, binding by kit and slot, rebinding, strength by gate, mastery and empowering, the rules' hooks,
// the save, the Spirit Ledger, the Codex and Turkish.
(function(){
const {test,ok,eq,near,fresh,foe,arena,mkMinion,corpse,raiseScene,wear,give,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const R=(v,f)=>{ const r=Math.random; Math.random=()=>v; try{ return f(); } finally{ Math.random=r; } };
test('Spirits: a failed raise leaves one (40%, elites 60%, bosses always), only of kinds with a kit; the lantern holds 6, 8 with the Altar at 4',()=>{
  fresh(20); const a=corpse({}); raiseScene([a],20); S.player.mana=1e4;
  { const r=Math.random; let n=0; Math.random=()=>(n++===0?.999:.39); try{ tryRaise(a.id); } finally{ Math.random=r; } }
  eq(a.result,'failed'); eq(S.run.lantern.length,1); eq(S.run.lantern[0],'Tunnel Rat|0'); eq(T_('spirits'),1);
  const b=corpse({}); S.run.corpses.push(b); { const r=Math.random; let n=0; Math.random=()=>(n++===0?.999:.41); try{ tryRaise(b.id); } finally{ Math.random=r; } } eq(S.run.lantern.length,1,'41: none');
  near(spiritCh(corpse({elite:true})),SPIRIT_CH_ELITE,1e-9); eq(spiritCh(corpse({boss:true,base:'The Rat King'})),1); ok(!spiritOk('Nobody In Particular'),'no kit, no spirit'); ok(spiritOk('The Rat King'));
  S.run.lantern=Array(LANTERN).fill('Tunnel Rat|0'); ok(!R(0,()=>spiritFrom(corpse({}))),'full'); eq(lanternCap(),LANTERN);
  S.build=Object.assign({},S.build,{altar:LANTERN_ALT_LV}); eq(lanternCap(),LANTERN+LANTERN_ALT); ok(R(0,()=>spiritFrom(corpse({})))); eq(S.run.lantern.length,LANTERN+1);
  SPIRIT_ON=false; ok(!R(0,()=>spiritFrom(corpse({})))); SPIRIT_ON=true;
});
test('Banking: home banks the lantern and unspent Souls as essence; a fall loses both, Vesh keeps the lantern, the Choir doubles essence',()=>{
  fresh(20); arena([foe()],0); S.run.lantern=['Tunnel Rat|0','Tunnel Rat|0','The Rat King|0']; S.run.souls=3; S.run.cleared=true;
  const m=spiritBank(S.run,'cleared'); ok(m.includes('3 spirits banked')); eq(S.spirits['Tunnel Rat|0'],2); eq(S.spirits['The Rat King|0'],1); eq(S.essence,1,'three Souls, one essence'); eq(T_('essence'),1); ok(!('soulB' in S)); eq(S.run.lantern.length,0);
  S.run.souls=2; spiritBank(S.run,'left'); eq(S.essence,1); eq(S.soulB,2,'two toward the next');
  S.run.lantern=['Tunnel Rat|0']; S.run.souls=2; ok(spiritBank(S.run,'fell').includes('lost')); eq(S.spirits['Tunnel Rat|0'],2); eq(S.soulB,2,'no Souls from a fall');
  S.faith={id:'vesh',dev:0,dd:0,dday:0,vb:0,cv:0}; S.run.lantern=['Tunnel Rat|0']; ok(spiritBank(S.run,'fell').includes('Vesh')); eq(S.spirits['Tunnel Rat|0'],3);
  S.faith.id='choir'; S.run.souls=2; spiritBank(S.run,'left'); eq(S.essence,3,'the Choir counts each twice: 2+4=6'); ok(!('soulB' in S));
  S.run.lantern=['Tunnel Rat|1']; returnTown(); eq(S.spirits['Tunnel Rat|1'],1,'returnTown banks'); invariants();
});
test('Binding: each kit\'s power by slot, none where the kit has none; rebinding destroys the old spirit; a stat line adds to your stats',()=>{
  fresh(20); S.mode='town'; S.spirits={'Skeleton Guard|0':2,'Tunnel Rat|5':1,'The Rat King|0':1}; wear('0-wa'); wear('0-aa'); wear('0-ta');
  for(const K of KIT_IDS) ok(SOCK[K]&&'w' in SOCK[K]&&'a' in SOCK[K]&&'r' in SOCK[K],'all three slots: '+K);
  eq(KIT_IDS.length,16); ok(KIT_IDS.every(K=>['w','a','r'].some(s=>SOCK[K][s])),'every kit binds somewhere');
  ok(soBindWhy('Skeleton Guard|0',S.equip.armor).includes('Altar')); S.build=Object.assign({},S.build,{altar:1});
  ok(soBindWhy('Skeleton Guard|0',S.equip.weapon).includes('no power'),'a shield-bearer has no weapon power'); ok(!soBind('Skeleton Guard|0',S.equip.weapon.u));
  ok(soBind('Skeleton Guard|0',S.equip.armor.u)); eq(S.equip.armor.so.n,'Skeleton Guard'); eq(S.spirits['Skeleton Guard|0'],1); near(soV('ward'),SOCK.shield.a.v*.6,1e-9,'gate E: 60%');
  ok(soBind('Skeleton Guard|0',S.equip.relic.u)); ok(!('Skeleton Guard|0' in S.spirits),'the pouch empties'); near(soV('mguard'),SOCK.shield.r.v*.6,1e-9);
  ok(soBind('Tunnel Rat|5',S.equip.relic.u)); eq(S.equip.relic.so.n,'Tunnel Rat','rebound'); eq(soV('mguard'),0,'the old spirit is gone'); eq(S.equip.relic.so.t,5);
  const g0=(()=>{ const s=S.equip.relic.so; delete S.equip.relic.so; const v=G('mpow'); S.equip.relic.so=s; return v; })(); ok(G('mpow')>g0,'pack relic: a Minion power line'); eq(soStat(S.equip.relic,'mpow'),Math.max(1,Math.round(ROLL_KEYS.mpow*TM[0]*1*1)));
  ok(soBind('The Rat King|0',S.equip.weapon.u)); eq(T_('bossSocket'),1); ok(soDesc(S.equip.weapon).includes('echo')); const bag=give('1-wa'); ok(soBindWhy('Tunnel Rat|0',bag).includes('No such spirit'));
  eq(T_('soKitN'),2,'shield and pack'); eq(T_('socketed'),4);
});
test('Strength: gate, mastery and essence; empowering costs 3, 5, 7, 9, 11 and stops at 5',()=>{
  fresh(20); near(soK({n:'Tunnel Rat',t:0}),.6,1e-9); near(soK({n:'Tunnel Rat',t:5}),1,1e-9); near(soK({n:'Tunnel Rat',t:6}),1,1e-9);
  S.kills['Tunnel Rat']=MASTERY[3].at; near(soK({n:'Tunnel Rat',t:5}),1.5,1e-9,'Ledgered'); S.kills['Tunnel Rat']=MASTERY[1].at; near(soK({n:'Tunnel Rat',t:5}),1.1,1e-9);
  near(soK({n:'Tunnel Rat',t:5,emp:5}),1.1*1.5,1e-9);
  S.mode='town'; wear('0-wa'); const it=S.equip.weapon; it.so={n:'Tunnel Rat',t:0,emp:0}; S.essence=100; const cs=[];
  for(let i=0;i<6;i++){ const c=soEmpCost(it); cs.push(c); if(c!=null) ok(soEmpower(it.u)); else ok(!soEmpower(it.u)); }
  eq(cs.join(','),'3,5,7,9,11,'); eq(it.so.emp,5); eq(S.essence,100-35);
});
test('The rules: the first Strike, pack and frenzy, the ward at room start, damage taken, a skill\'s cost, drains, curses and frenzy turns',()=>{
  fresh(20); wear('0-wa'); wear('0-aa'); wear('0-ta'); const W=S.equip.weapon, A=S.equip.armor, Rl=S.equip.relic;
  W.so={n:'Shiv Cutpurse',t:5,emp:0}; arena([foe(),foe()],0); S.run.soA=0; const t=S.run.enemies[0]; near(soStrikeK(t),1+SOCK.ambush.w.v,1e-9); eq(soStrikeK(t),1,'the first Strike only');
  W.so={n:'Tunnel Rat',t:5,emp:0}; mkMinion(); mkMinion(); near(soStrikeK(t),1+SOCK.pack.w.v*2,1e-9);
  W.so={n:'Crypt Ghoul',t:5,emp:0}; S.run.enemies[1].dead=true; S.run.enemies[1].hp=0; near(soStrikeK(t),1+SOCK.frenzy.w.v,1e-9);
  A.so={n:'Skeleton Guard',t:5,emp:0}; S.player.shield=0; soRoom(S.run); eq(S.player.shield,Math.round(pMax()*SOCK.shield.a.v)); eq(S.run.soA,0);
  A.so={n:'Thorn Troll',t:5,emp:0}; near(soReflect(),SOCK.thorns.a.v,1e-9);
  A.so={n:'Tunnel Rat',t:5,emp:0}; const d=soDr(S.player,1000); eq(d,Math.round(1000*(1-SOCK.pack.a.v*2)));
  A.so={n:'Warren Bandit',t:5,emp:0}; near(soDrain(),1-SOCK.thief.a.v,1e-9);
  Rl.so={n:'Shiv Cutpurse',t:5,emp:0}; S.mode='battle'; S.run.soS=0; const s=SKILL.blast||SKILLS[0]; const c1=skCost(s); S.run.soS=1; const c2=skCost(s); near(c1,c2*(1-SOCK.ambush.r.v),1e-9);
  Rl.so={n:'Tide Acolyte',t:5,emp:0}; eq(soCurse(),1); Rl.so={n:'Crypt Ghoul',t:5,emp:0}; eq(soFrenzy(),1); Rl.so={n:'Ash Husk',t:5,emp:0}; near(soCE(),1+SOCK.bomb.r.v,1e-9);
  SPIRIT_ON=false; eq(soStrikeK(t),1); eq(soDr(S.player,1000),1000); eq(G('mpow'),G('mpow')); SPIRIT_ON=true;
});
test('A Strike with a bound spirit: mana, a burst on a kill; the save keeps and cleans spirits, essence and sockets',()=>{
  fresh(20); wear('0-wa'); S.equip.weapon.so={n:'Warren Bandit',t:5,emp:0}; arena([foe({hp:5}),foe()],0); S.player.mana=0; soStrikeAfter(S.run.enemies[1],1); eq(S.player.mana,Math.round(SOCK.thief.w.v));
  S.equip.weapon.so={n:'Tallow Chandler',t:5,emp:0}; arena([foe({hp:5}),foe()],0); const o=S.run.enemies[1], h0=o.hp; act('strike'); ok(o.hp<h0,'the burst');
  S.mode='town'; S.run=null; S.spirits={'Tunnel Rat|0':2,'Nope|0':1,'Tunnel Rat|x':1}; S.essence=4; S.soulB=7; give('1-wa').so={n:'Bad',t:0}; S.inv.push({u:++S.uid,id:'1-aa',so:{n:'Tunnel Rat',t:99,emp:-3}});
  const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(j.spirits['Tunnel Rat|0'],3,'the bad tier reads as 0'); ok(!('Nope|0' in j.spirits)); eq(j.essence,4); ok(!('soulB' in j),'out of range'); ok(!j.inv.some(it=>it.so&&it.so.n==='Bad')); const it=j.inv.find(x=>x.so); eq(it.so.t,DUNGEONS.length-1); eq(it.so.emp,0);
  const g={}; spiritFix(g); ok(!('spirits' in g)&&!('essence' in g),'a new game has none');
});
test('Spirits UI: the Spirit Ledger, the socket on the card, the lantern in battle, the Codex, titles and Turkish',()=>{
  fresh(20); S.mode='town'; S.build=Object.assign({},S.build,{altar:1}); S.spirits={'Tunnel Rat|2':1}; S.essence=9; ui.tab='market'; ui.mk='spirits'; ui.spk='Tunnel Rat|2'; wear('0-wa'); S.equip.weapon.so={n:'The Rat King',t:0,emp:1};
  const h=renderAll('spirits'); const miss=['Spirit Ledger','9 Soul Essence','data-a="sobind"','Soul socket','data-a="soemp"'].filter(x=>!h.includes(x)); eq(miss.join(','),'');
  arena([foe()],0); S.run.lantern=['Tunnel Rat|0']; ok(renderAll('battle').includes('Lantern 1/'),'the lantern');
  S.mode='town'; S.run=null; const c=cdx('kits'); ok(c.includes('Soulbinding')&&c.includes('Soul Essence')&&c.includes('Banner-bearer'),'codex');
  for(const x of ['Spirit Ledger','Soul Essence','Tunnel Rat\'s spirit drifts into your lantern (2/6).','3 spirits banked in the Spirit Ledger.','4 unspent Souls banked: +1 Soul Essence (1/3 toward the next).','2 unspent Souls banked (2/3 toward the next).','Your lantern went out when you fell: 2 spirits lost.','Lantern Bearer','King in a Gem','Hoarder of Souls','Bound Sixteen','Minion power line','Lantern 2/6',SOCK.shield.a.d(.05),SOCK.frenzy.w.d(.05)]) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
test('Spirit spells (PR B): three slotted from the Ledger, one a room for free, each kit fires once; unslotting gives it back',()=>{
  fresh(20); S.mode='town'; S.spirits={'Tunnel Rat|0':2,'Skeleton Guard|0':1,'Ash Husk|0':1,'Warren Bandit|0':1,'The Rat King|0':1};
  for(const K of KIT_IDS) ok(SPELL[K]&&SPELL[K].d,'a spell: '+K); ok(SPELL.B);
  ok(spellSlot('Tunnel Rat|0')); ok(spellSlot('Skeleton Guard|0')); ok(spellSlot('Ash Husk|0')); ok(!spellSlot('Warren Bandit|0'),'three'); eq(S.spirits['Tunnel Rat|0'],1); ok(!('Skeleton Guard|0' in S.spirits));
  ok(spellUnslot(0)); eq(S.spirits['Tunnel Rat|0'],2); eq(spellsL().length,2); ok(spellSlot('The Rat King|0'));
  const m=mkMinion(); arena([foe(),foe()],0); const a=S.army[0]; a.hp=Math.round(a.maxHp/2); const t0=S.run.turn, mana=S.player.mana;
  ok(castSpell(0)); ok(a.mw>=Math.round(a.maxHp*.25),'the shield-bearer wards'); eq(S.run.turn,t0,'no turn'); eq(S.player.mana,mana,'no mana'); eq(spellsL().length,2,'spent'); ok(!castSpell(0),'one a room'); eq(spellWhy(),'One spirit spell a room.');
  soRoom(S.run); const e=S.run.enemies[0], o=S.run.enemies[1], h0=e.hp, h1=o.hp; S.run.target=e.id; ok(castSpell(0)); ok(e.hp<h0&&o.hp<h1,'the bomber bursts');
  soRoom(S.run); const h2=e.hp; ok(castSpell(0)); ok(e.hp<h2,'the boss echo'); ok(!('spells' in S),'all spent'); eq(T_('spells'),3);
  S.run.spSt=S.run.turn; eq(soDr(S.player,1000),Math.round(1000*SPELL_STANCE)); S.run.spTh=S.run.turn; ok(soReflect()>=SPELL_THORN);
  const r=renderAll('battle'); ok(r.includes('Lantern'));
});
test('Wisps (PR B): a spirit and 3 essence, a buff by kit, ten in all; a Ledgered boss called back for 20 essence; the save',()=>{
  fresh(20); S.mode='town'; S.spirits={'Tunnel Rat|0':12,'Skeleton Guard|0':1,'The Rat King|0':1}; S.essence=100; const mp=G('mpow'), dr=xb('drp');
  ok(wispFree('Tunnel Rat|0')); eq(S.wisps.pack,1); eq(S.essence,97); eq(G('mpow'),mp+1,'+1% minion power'); ok(wispFree('Skeleton Guard|0')); eq(xb('drp'),dr+1);
  ok(wispWhy('The Rat King|0').includes('boss')); for(let i=0;i<8;i++) ok(wispFree('Tunnel Rat|0')); eq(wispN(),WISP_MAX); ok(wispWhy('Tunnel Rat|0').includes('Ten')); eq(T_('wisps'),10);
  ok(bossCallWhy('The Rat King').includes('Ledgered')); S.kills['The Rat King']=MASTERY[3].bossAt; ok(bossCallable().includes('The Rat King')); ok(bossCall('The Rat King')); eq(S.spirits['The Rat King|0'],2); eq(S.essence,100-30-20);
  S.spells=['Tunnel Rat|0','Bad|0','Tunnel Rat|1','Tunnel Rat|2','Tunnel Rat|3']; S.wisps.pack=50;
  const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(j.spells.length,SPELL_MAX); ok(!j.spells.includes('Bad|0')); eq(Object.values(j.wisps).reduce((a,b)=>a+b,0),WISP_MAX); const g={}; spellFix(g); ok(!('spells' in g)&&!('wisps' in g));
  SPIRIT_ON=false; eq(wispB('mpow'),0); SPIRIT_ON=true;
});
test('Spirits UI (PR B): slotting, wisps and calling a boss in the Ledger; spells in battle; the Codex and Turkish',()=>{
  fresh(20); S.mode='town'; S.build=Object.assign({},S.build,{altar:1}); S.spirits={'Tunnel Rat|0':2}; S.essence=50; S.wisps={pack:2}; S.spells=['Tunnel Rat|0']; S.kills['The Rat King']=MASTERY[3].bossAt; ui.tab='market'; ui.mk='spirits'; ui.spk='Tunnel Rat|0';
  const h=renderAll('ledger'); const miss=['data-a="spslot"','data-a="wisp"','data-a="spun"','Wisps','data-a="bcall"','+2% minion power'].filter(x=>!h.includes(x)); eq(miss.join(','),'');
  arena([foe()],0); ok(renderAll('battle').includes('data-a="spell"'));
  S.mode='town'; S.run=null; const c=cdx('kits'); ok(c.includes('Spirit spells')&&c.includes('Wisps'),'codex');
  for(const x of ['Spirit spells','Wisps',"Will-o'-Wisp",'Spirit spell: Tunnel Rat\'s spirit is spent, your army surges.','Slot as a spell (1/3)','Free as a wisp (+1% minion power) · 3 essence','Call a boss back · 20 essence',SPELL.stance.d,SPELL.B.d]) ok(tr(x)!==x,'Turkish: '+x);
  invariants();
});
})();
