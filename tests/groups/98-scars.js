// Scars, R28 (src/game-scars.js): a scar from the killing blow's source, the cap and the replace, heal, deepen, ritualize,
// the effects where they apply, the death ledger and its milestones, the save, the UI, the Codex, Turkish.
(function(){
const {test,ok,eq,near,fresh,foe,arena,mkMinion,renderAll,invariants,cdx}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const fall=(blow,list,di)=>{ const r=arena(list||[foe({name:'Gate Brute'})],di); r.blow=blow; S.player.hp=0; defeat(); return r; };
const force=()=>{ S.ti=S.ti||{}; };   // the 30% roll: find a day whose roll scars
const scarDay=r0=>{ for(let d=1;d<400;d++){ if(dayHash(d,T_('deaths')+1,0,0x5ca2)%1000<SCAR_CH*1000) return d; } return 1; };
test('The source: a boss by name, a nemesis, the rival, the Tower, a siege, then the blow\'s type (a crit for physical)',()=>{
  fresh(20); const rk=foe({name:'The Rat King',base:'The Rat King',boss:true});
  let r=arena([rk]); r.blow={n:'The Rat King',k:'hit'}; eq(scarSrc(r),'gnawed');
  r.enemies=[foe({name:'The Rootking',base:'The Rootking',boss:true,secret:true})]; r.blow={n:'The Rootking',k:'sig',mv:'x'}; eq(scarSrc(r),'rooted');
  r.enemies=[foe({name:'Gnash the Old',nem:'n1'})]; r.blow={n:'Gnash the Old',k:'hit'}; eq(scarSrc(r),'hunted');
  r.enemies=[foe({name:'Rival Thing',rival:true})]; r.blow={n:'Rival Thing',k:'hit'}; eq(scarSrc(r),'bested');
  r.enemies=[foe({name:'Ash'})]; r.blow={n:'Ash',k:'hit',ty:'fire'}; eq(scarSrc(r),'burned'); r.blow={n:'Ash',k:'crit'}; eq(scarSrc(r),'broken'); r.blow={n:'Ash',k:'hit'}; eq(scarSrc(r),'battered');
  r.blow={k:'dot',dot:'poison'}; eq(scarSrc(r),'rotted'); r.blow={n:'Ash',k:'hit',ty:'shad'}; eq(scarSrc(r),'hollowed'); r.blow={n:'Ash',k:'hit',ty:'frost'}; eq(scarSrc(r),'frostbitten');
  r.tw=3; eq(scarSrc(r),'hellmarked'); delete r.tw; r.siege=1; eq(scarSrc(r),'branded'); delete r.siege; r.rift=2; eq(scarSrc(r),'riftworn');
  eq(SCAR_IDS.length,24,'24 scars'); for(const k of SCAR_IDS){ ok(SCARS[k].bane.length&&SCARS[k].boon.length,k); for(const [e] of SCARS[k].bane.concat(SCARS[k].boon)) ok(SCAR_KEYN[e],'a named effect: '+e); }
  for(const D of DUNGEONS) ok(SCAR_IDS.some(k=>SCARS[k].boss===D.boss[0]),'a scar for '+D.boss[0]); for(const B of SECRET) ok(SCAR_IDS.some(k=>SCARS[k].boss===B.name),'a scar for '+B.name);
  // a hit carries its type into the blow note
  r=arena([foe({name:'Ash'})]); BLOW={n:'Ash',k:'hit'}; hurtAlly(S.player,1,'frost'); BLOW=null; eq(S.run.blow.ty,'frost');
});
test('A fall: always a scar from a boss the first time, 30% otherwise; the ledger keeps every death; the same scar never opens twice',()=>{
  fresh(20); const rk=()=>foe({name:'The Rat King',base:'The Rat King',boss:true}); const P=S.player;
  fall({n:'The Rat King',k:'hit'},[rk()]); eq((P.scars||[]).length,1); eq(P.scars[0].k,'gnawed'); eq(S.run.scar,'gnawed'); eq(T_('scb_gnawed'),1); eq(S.deaths.length,1); eq(S.deaths[0].by,'The Rat King'); eq(S.deaths[0].sc,'gnawed');
  ok(renderAll('defeat').includes('The fall left a scar'),'the defeat screen'); S.mode='town'; S.run=null;
  let n=0; for(let i=0;i<40;i++){ S.day=100+i; const before=(P.scars||[]).length; fall({n:'Gate Brute',k:'hit'}); if((P.scars||[]).length>before) n++; S.mode='town'; S.run=null; }
  ok(P.scars.length<=SCAR_MAX); eq(S.deaths.length,41); ok(S.deaths.slice(1).every(e=>!e.sc||e.sc==='battered'||e.sc==='reopened'),'battered only, then reopened');
  ok(P.scars.filter(s=>s.k==='battered').length<=1,'never twice');
  const rolls=Array.from({length:1000},(x,i)=>dayHash(i,7,0,0x5ca2)%1000<SCAR_CH*1000).filter(Boolean).length; ok(rolls>240&&rolls<360,'about 30%: '+rolls);
  invariants('falls');
});
test('The cap: a sixth scar waits; replace one or let it fade; Five Scars, Scarred',()=>{
  fresh(20); const P=S.player; P.scars=['broken','burned','rotted','hollowed'].map(k=>({k,deep:0,rit:0,day:1})); S.ti=S.ti||{};
  fall({n:'The Rat King',k:'hit'},[foe({name:'The Rat King',base:'The Rat King',boss:true})]); eq(P.scars.length,5); eq(T_('scar5'),1); S.mode='town'; S.run=null;
  fall({n:'The Crypt Warden',k:'hit'},[foe({name:'The Crypt Warden',base:'The Crypt Warden',boss:true})],1); eq(P.scars.length,5); eq(P.scarP.k,'drowned'); S.mode='town'; S.run=null;
  ui.tab='scars'; let h=renderAll('gear'); ok(h.includes('A sixth scar waits')&&h.includes('data-a="scrp"')&&h.includes('data-a="scfd"'),'the replace dialog');
  ok(scarReplace(0)); eq(P.scars[0].k,'drowned'); ok(!P.scarP); P.scarP={k:'seared',day:2}; ok(scarFade()); ok(!P.scarP); eq(P.scars.length,5);
  checkTitles(); ok(S.ti.got.sc_scarred&&S.ti.got.sc_five,'titles');
});
test('Effects apply where they say: max HP, resistance, typed damage, crits, skills, slots, rot wounds, a gate only, siege pay; the Colossus flips armor banes',()=>{
  fresh(30); const P=S.player; S.mode='town'; S.run=null;
  const h0=pMax(); P.scars=[{k:'gnawed',deep:0,rit:0,day:1}]; ok(pMax()<h0,'-5% max HP'); near(scarV('hpp'),-5,1e-9);
  near(allyRes(P,'rot'),Math.min(RES_CAP,G('rres')/100)+.1,1e-9,'rot resistance'); eq(scarV('dmgp'),0,'the gate boon is off in town');
  arena([foe()],0); eq(scarV('dmgp'),10,'in the Rat Warren'); S.mode='town'; S.run=null;
  P.scars=[{k:'thorned',deep:1,rit:0,day:1}]; near(scarV('hpp'),-4.5,1e-9,'deepened: +50%'); near(scarThorn(),.075,1e-9);
  P.scars=[{k:'decreed',deep:0,rit:0,day:1}]; const s0=slots(), v0=scarV('slot'); P.scars=[]; eq(s0,slots()+1,'+1 army slot '+v0+' '+s0+' '+slots());
  P.scars=[{k:'hollowed',deep:0,rit:0,day:1}]; near(scarDmg('shad'),1.1,1e-9); near(scarSiph(),.9,1e-9);
  P.scars=[{k:'broken',deep:0,rit:0,day:1}]; near(scarCrit(),.15,1e-9); eq(scarV('drp'),-4); P.form={k:'colossus'}; P.phyl=P.phyl||{}; if(typeof formIs==='function'&&formIs('colossus')) eq(scarV('drp'),4,'the Colossus'); delete P.form;
  P.scars=[{k:'silenced',deep:0,rit:0,day:1}]; near(skMul()/(1+intSkill()/100),1.1,1e-9); arena([foe()],0); S.run.soS=0; eq(scarSk1(),2); S.run.soS=1; eq(scarSk1(),0);
  P.scars=[{k:'rotted',deep:0,rit:0,day:1}]; addDot(P,'poison',5,2); eq(P.dots.poison.t,3,'a turn longer'); S.mode='town'; S.run=null;
  P.scars=[{k:'branded',deep:0,rit:0,day:1}]; near(scarPay(),1.15,1e-9);
  P.scars=[{k:'decreed',deep:0,rit:1,day:1}]; eq(scarV('drp'),0,'a Mark of Survival has no bane');
  SCAR_ON=false; eq(scarV('slot'),0); SCAR_ON=true; P.scars=[]; invariants('effects');
});
test('Heal at the Temple (Morrow at rank 3 for half), deepen at the Apothecary from 10 deaths, a ritual from 25 with a heart; Death Knows Your Name at 50',()=>{
  fresh(30); const P=S.player; S.mode='town'; S.run=null; P.scars=[{k:'gnawed',deep:0,rit:0,day:1},{k:'burned',deep:0,rit:0,day:1}]; S.gold=1e6; S.ti=S.ti||{};
  S.build=Object.assign({},S.build,{temple:0,apoth:0}); ok(scarHealWhy(1).includes('Temple'),'h1'); S.build.temple=1; S.faith={id:'hon',dev:0}; const g0=S.gold; if(!scarHealWhy(1)){ ok(scarHeal(1),'h2'); eq(S.gold,g0-SCAR_HEAL_G*P.lvl); eq(P.scars.length,1); }
  S.ti.deaths=9; S.build.apoth=1; ok(scarDeepWhy(0).includes('10 deaths'),'h3'); S.ti.deaths=10; ok(scarDeepWhy(0).includes('trophies'),'h4');
  S.trophies={'Tunnel Rat':6,'Grave Beetle':6,'Skeleton Guard':20}; ok(!scarDeepWhy(0),'h5'); ok(scarDeep(0),'h6'); eq(P.scars[0].deep,1); eq((S.trophies['Tunnel Rat']|0)+(S.trophies['Grave Beetle']|0),2,'ten from the Warren'); eq(S.trophies['Skeleton Guard'],20);
  ok(scarRitWhy(0).includes('25 deaths'),'h7'); S.ti.deaths=25; ok(scarRitWhy(0).toLowerCase().includes('heart'),'h8'); S.trophies['b:The Rat King']=1+heartsKept('b:The Rat King'); ok(!scarRitWhy(0),'h9'); ok(scarRit(0),'h10'); eq(P.scars[0].rit,1); eq(T_('scarRit'),1);
  checkTitles(); ok(S.ti.got.sc_mark,'Mark of Survival');
  P.scars.push({k:'rotted',deep:0,rit:0,day:2}); S.faith={id:'choir',dev:0}; S.trophies={}; if(typeof faithOf==='function'&&faithOf()==='choir'){ ok(!scarDeepWhy(1),'the Choir deepens for free'); ok(scarDeep(1),'h11'); }
  const h=pMax(); S.ti.deaths=50; ok(pMax()>h,'Death Knows Your Name'); checkTitles(); ok(S.ti.got.sc_hard,'Hard to Kill');
  invariants('temple');
});
test('The save keeps and cleans scars and the ledger; the ledger caps at 200; the pages, the Codex and Turkish',()=>{
  fresh(20); const P=S.player; P.scars=[{k:'gnawed',deep:1,rit:1,day:3},{k:'gnawed'},{k:'nope'},{k:'burned',rit:1}]; P.scarP={k:'gnawed'}; S.deaths=Array.from({length:230},(x,i)=>({day:i,g:0,room:1,by:'X',b:'hit'})); S.deaths.push({junk:1});
  const j=normalizeSave(JSON.parse(JSON.stringify(S))); eq(j.player.scars.length,2); eq(j.player.scars[1].rit,0,'no ritual without a deepening and a boss'); ok(!j.player.scarP,'a pending duplicate is dropped');
  eq(j.deaths.length,DEATH_N); eq(j.deathsOld,30); eq(j.deaths[0].day,30);
  S.deaths=[{day:4,g:0,room:2,by:'The Rat King',b:'hit',sc:'gnawed'}]; P.scars=[{k:'gnawed',deep:0,rit:0,day:4}]; delete P.scarP; P.hp=Math.min(P.hp,pMax()); S.ti=S.ti||{}; S.ti.deaths=1;
  ui.tab='rec'; let h=renderAll('rec'); ok(h.includes('The death ledger')&&h.includes('The Rat King')&&h.includes('Gnawed'),'the ledger page');
  S.mode='town'; S.run=null; ui.tab='scars'; h=renderAll('gear'); ok(h.includes('Scars')&&h.includes('data-a="schl"')&&h.includes('data-a="scdp"')&&h.includes('data-a="scrt"'),'the Gear tab');
  const c=cdx('scars'); ok(c.includes('Deepening and rituals')&&c.includes('The death ledger')&&c.includes('Gnawed'),'codex');
  for(const x of ['Scars','The death ledger','Gnawed','Mark of Survival','Death Knows Your Name','Bane: -5% max HP','Boon: +10% damage in the Rat Warren, +10% rot resistance','Carry your first scar.','Heal · 2000 gold','The fall leaves a scar: Gnawed (-5% max HP; +10% damage in the Rat Warren, +10% rot resistance).']) ok(tr(x)!==x,'Turkish: '+x);
  invariants('save');
});
test('Off: no scars, no ledger, no effects; a death still counts',()=>{
  fresh(20); SCAR_ON=false; try{ fall({n:'The Rat King',k:'hit'},[foe({name:'The Rat King',base:'The Rat King',boss:true})]); ok(!(S.player.scars||[]).length); ok(!(S.deaths||[]).length); eq(T_('deaths'),1); eq(scarV('hpp'),0); }
  finally { SCAR_ON=true; }
});
})();
