// ===== from 98-pantheon
// The pantheon (src/game-pantheon.js, R8 PR A): five gods, devotion by deeds, vows, boons by rank, shrines and conversion.
(function(){
const {test,ok,eq,near,fix,seq,seed,fresh,setLvl,foe,arena,corpse,mkMinion,renderAll,cdx,invariants,eventScene}=window.LOTD_T;
const K0=Object.assign({},DEED_K);   // the deed tests count raw points; DEED_K is put back in the last test
const sworn=(id,rank)=>{ GODS.forEach(g=>{ DEED_K[g]=1; }); fresh(30); S.ti=Object.assign(S.ti||{},{clr:{0:1,1:1,2:1}}); S.mode='town'; ok(swear(id),'swear '+id); if(rank) S.faith.dev=rank*DEV_STEP; syncArmy(); return S.faith; };
const dev=()=>faithDev();

test('Pantheon: Morrow\'s deeds: a fire kill, a minion healed from low, a clean clear; the vow breaks on the eleventh raise',()=>{
  sworn('hon'); const e=foe({hp:10}); arena([e,foe()]); hurtFoe(e,50,'fire'); fix(.99); checkDeaths(); eq(dev(),1,'fire kill');
  const m=mkMinion({lvl:10}); m.hp=1; healAlly(m,Math.round(m.maxHp*.5)); eq(dev(),3,'healed from under 25%'); healAlly(m,5); eq(dev(),3,'only from low');
  S.run.lostN=0; gateCleared(S.run); eq(dev(),13,'a clean clear'); S.run.lostN=1; gateCleared(S.run); eq(dev(),13);
  S.faith.dev=250; S.faith.dd=0; S.run.raised=MORROW_RAISE; ok(vowWarn('raise'),'the game warns first'); S.run.corpses=[corpse()]; S.mode='raise'; S.player.mana=1e4; fix(0); S.firstRaise=1; tryRaise(S.run.corpses[0].id);
  ok(S.run.raised>MORROW_RAISE); eq(dev(),150,'a rank lost'); eq(S.faith.vb,S.day); eq(T_('vowsBroken'),1); ok(!vowBreak('hon'),'once a day');
});
test('Pantheon: Vesh, Ulm, the Choir and the Profane earn by their deeds; their vows break',()=>{
  sworn('vesh'); S.player.mana=1e4; const t=foe({hp:1e6}); arena([t]); S.player.skills.chill=1; S.run.cd={}; fix(0); useSkill('chill',t); eq(dev(),1,'a freeze');
  const b=foe({hp:1e6,boss:true}); S.run.enemies=[b]; S.run.cd={}; fix(0); useSkill('chill',b); eq(dev(),6,'a boss frozen');
  S.run.corpses=[corpse({cd:'preserved'})]; S.mode='raise'; fix(0); S.firstRaise=1; tryRaise(S.run.corpses[0].id); eq(dev(),11,'a Preserved body raised');
  const r=foe({hp:5}); S.run.enemies=[r,foe()]; addDot(r,'blight',50,2); KILL='blight'; hurtFoe(r,50,'rot'); KILL=null; fix(.99); checkDeaths(); ok(S.faith.vb!==S.day,'one Rotten body is forgiven'); S.run.vrot=VESH_ROT-1; const r2=foe({hp:5}); S.run.enemies=[r2,foe()]; addDot(r2,'blight',50,2); KILL='blight'; hurtFoe(r2,50,'rot'); KILL=null; checkDeaths(); eq(S.faith.vb,S.day,'bodies rotted'); eq(dev(),0);
  sworn('ulm'); arena([foe()]); S.player.skills.blast=1; S.player.mana=1e4; S.run.corpses=[corpse()]; S.run.cd={}; useSkill('blast',S.run.enemies[0]); eq(dev(),2,'a body exploded'); faithUsed(3); eq(dev(),5,'trophies used');
  S.mode='town'; S.run=null; S.trophies={'Tunnel Rat':3}; ok(vowWarn('sell')); sellTrophy('Tunnel Rat',false); eq(S.faith.vb,S.day,'a trophy sold');
  sworn('choir'); arena([foe({hp:1e6})]); S.player.mana=1e4; act('siphon'); eq(dev(),1,'Soul Siphon'); S.mode='town'; S.run=null; S.gold=1e9; S.memorial=[{nick:'A',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:1,tr:[],role:'striker',day:1}];
  ok(carveHead(0)); eq(dev(),11,'a headstone'); ok(honour(0)); eq(dev(),16,'an honour'); S.faith.dev=300; const el=mkMinion({lvl:20,stage:2}); memorialize(el,{g:0}); eq(S.faith.vb,S.day,'a named minion lost'); ok(dev()<=200);
  sworn('dis'); arena([foe({hp:1,elite:true}),foe()]); hurtFoe(S.run.enemies[0],10); fix(.99); checkDeaths(); eq(dev(),2,'an elite'); ok(!vowBreak('dis'),'no vow');
  S.faith.dev=12; faithDawn(); eq(dev(),12-PROFANE_DECAY,'devotion fades'); invariants('deeds');
});
test('Pantheon: Morrow\'s boons: fire scorches the foes beside, the first minion stands at 10%, a fallen one rises once a run (and 1 more)',()=>steps(
  ['Morrow\'s boons: fire scorches the foes beside, the first minion stands at 10%, a fallen one rises once a run',()=>{
  sworn('hon',3); const a=foe({hp:1e5}), b=foe({hp:10}), c=foe({hp:1e5}); arena([a,b,c]); hurtFoe(b,1000,'fire'); fix(.99); checkDeaths(); ok(a.hp<1e5&&a.hp>=1e5-1000,'scorched: '+a.hp); eq(c.hp,a.hp);
  S.faith.dev=4*DEV_STEP; const m=mkMinion({lvl:10}), n=mkMinion({lvl:10}); hurtAlly(m,1e6); eq(m.hp,Math.max(1,Math.round(m.maxHp*MORROW_STAND)),'stands'); hurtAlly(n,1e6); eq(n.hp,0,'once a room');
  S.faith.dev=5*DEV_STEP; n.hp=n.maxHp; hurtAlly(n,1e6); eq(n.hp,Math.max(1,Math.round(n.maxHp*MORROW_RISE)),'rises at rank 5'); n.hp=n.maxHp; hurtAlly(n,1e6); eq(n.hp,0,'once a run'); ok(blessed('hon'));
}],
  ['Vesh\'s boons: cheaper Chill, frozen foes take more, Preserved bodies rise easier, longer freezes, Hibernation',()=>{
  sworn('vesh'); const c0=skCost(SKILL.chill); S.faith.dev=DEV_STEP; eq(skCost(SKILL.chill),Math.max(0,c0-VESH_CHILL));
  const e=foe({hp:1e6}); arena([e]); e.stun=1; const h0=e.hp; hurtFoe(e,100,'phys'); const d1=h0-e.hp; S.faith.dev=2*DEV_STEP; const h1=e.hp; hurtFoe(e,100,'phys'); ok(h1-e.hp>d1,'frozen foes take more at rank 2');
  const pc=corpse({cd:'preserved'}), base=raiseChance(pc); S.faith.dev=3*DEV_STEP; eq(raiseChance(pc),Math.min(RAISE_MAX,base+VESH_PRES));
  S.faith.dev=4*DEV_STEP; const t=foe({hp:1e6}); S.run.enemies=[t]; S.player.skills.chill=1; S.player.mana=1e4; S.run.cd={}; fix(0); useSkill('chill',t); eq(t.stun,2,'one turn longer');
  S.faith.dev=5*DEV_STEP; const bo=foe({hp:100,maxHp:1000,boss:true,abil:'sunder',rankI:2}); S.run.enemies=[bo]; bo.stun=1; checkPhase(); ok(!bo.phase2,'Hibernation'); bo.stun=0; checkPhase(); ok(bo.phase2);
}]
));

test('Pantheon: Ulm\'s boons: more trophies, harder blight, rot left behind, a faster Corpse Explosion, Harvest Home; the Choir\'s and the Profane\'s boons',()=>steps(
  ['Ulm\'s boons: more trophies, harder blight, rot left behind, a faster Corpse Explosion, Harvest Home',()=>{
  sworn('ulm',3); arena([foe({hp:1}),foe({hp:1e6})]); hurtFoe(S.run.enemies[0],10); fix(.99); checkDeaths(); ok(S.run.enemies[1].dots&&S.run.enemies[1].dots.blight,'rot left behind');
  S.faith.dev=4*DEV_STEP; S.player.skills.blast=1; S.player.mana=1e4; S.run.corpses=[corpse()]; S.run.cd={}; useSkill('blast',S.run.enemies[1]); eq(S.run.cd.blast,SKILL.blast.cd);
  S.faith.dev=5*DEV_STEP; S.run.troph={'Tunnel Rat':2}; S.run.events=[]; gateCleared(S.run); eq(S.run.troph['Tunnel Rat'],4,'Harvest Home'); eq(faithTro(),ULM_TRO); eq(faithRot(),ULM_ROT);
}],
  ['the Choir\'s and the Profane\'s boons',()=>{
  sworn('choir',1); for(let i=0;i<4;i++) mkMinion({lvl:60}); near(faithSiph(),1+CHOIR_SIPH*4,1e-9); S.faith.dev=2*DEV_STEP; eq(silenceT(3),2);
  S.faith.dev=3*DEV_STEP; S.gold=1e9; S.memorial=[{nick:'A',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:1,tr:[],role:'striker',day:1,hs:1},{nick:'B',kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:1,tr:[],role:'striker',day:1}];
  ok(honour(0)); S.day++; ok(remembered(),'two days'); S.day++; ok(!remembered());
  S.faith.dev=5*DEV_STEP; near(choirK(),1+CHOIR_STONE+CHOIR_REQ*2,1e-9); syncArmy(); const m=S.army[0], a0=m.atk; S.faith.dev=0; syncArmy(); ok(m.atk<a0,'army damage');
  sworn('dis',3); arena([foe({hp:1e6})]); for(let i=0;i<9;i++) gainSoul(); eq(S.run.souls,SOUL_MAX+1); S.player.lvl=Math.max(S.player.lvl,ULT_LV); S.player.ult=Object.keys(ULTS)[0]; ok(useUlt(S.run.enemies[0])); eq(S.run.souls,1,'one Soul kept past the ultimate');
}]
));

test('Pantheon: another god\'s shrine converts with half the devotion; the Profane may desecrate it; Turncoat and Godless (and 1 more)',()=>steps(
  ['another god\'s shrine converts with half the devotion; the Profane may desecrate it; Turncoat and Godless',()=>{
  sworn('hon',3); eventScene('godshrine'); S.run.event.g='vesh'; ok(!resolveEvent('desecrate'),'the Profane only'); ok(resolveEvent('convert')); eq(faithOf(),'vesh'); eq(dev(),150); eq(S.faith.cv,1); eq(T_('converted'),1);
  S.mode='town'; S.run=null; S.gold=1e6; renounce(); swear('dis'); eventScene('godshrine'); S.run.event.g='ulm'; const g0=S.gold; ok(resolveEvent('desecrate')); ok(S.gold>g0); eq(dev(),10); eq(T_('desecrated'),1);
  S.ti.converted=3; checkTitles(); ok(S.ti.got.f_turncoat); S.mode='town'; S.run=null; S.ti.clr={5:1}; ok(startNGP()); eq(T_('godless'),1); checkTitles(); ok(S.ti.got.f_godless);
}],
  ['rank-ups say so, write a passage at ranks 1 and 5, and earn the god\'s title',()=>{
  sworn('ulm'); S.faith.dev=DEV_STEP-1; deed('ulm',1); eq(faithRank(),1); ok(S.notices.some(n=>/grants you rank 1/.test(n.m))); ok(S.story.g_ulm1);
  S.faith.dev=5*DEV_STEP-1; deed('ulm',1); ok(S.story.g_ulm5); eq(T_('r5_ulm'),1); checkTitles(); ok(S.ti.got.f_ulm);
  const t0=templeDev(); S.build={temple:2}; S.faith.dev=0; deed('ulm',10); near(dev(),10*templeDev(),1e-9); ok(templeDev()>t0,'the Temple speeds devotion');
}]
));

test('Pantheon: the Codex, the Pantheon screen and Turkish',()=>{
  sworn('choir',2); ui.tab='pantheon'; const h=renderAll('pantheon'); ok(/rank 2\/5/.test(h)&&/dev-bar/.test(h)&&h.includes(FAITH.choir.vow)); ok(/faith-l choir/.test(h));
  const c=cdx('faith'); GODS.forEach(k=>ok(c.includes(FAITH[k].name),k)); ok(c.includes('Requiem Chorus'));
  VIEW.lang='tr'; try{ ['Morrow grants you rank 3: Fire kills scorch the foes beside them for 20% of the blow.','You broke your vow to Ulm (a trophy sold). You lose a rank of devotion and today\'s.','120 of 200 devotion for rank 2.','Raising another body breaks your vow to Morrow (no more than 10 in a run). Press again to raise anyway.','Selling a trophy breaks your vow to Ulm. Press again to sell anyway.'].forEach(s=>ok(trText(s)!==s,'untranslated: '+s)); } finally { VIEW.lang='en'; }
});
test('Omens of the gods: a sworn necromancer sees tomorrow, calls one of their god\'s omens or wards it; once a day',()=>{
  fresh(30); S.ti=Object.assign(S.ti||{},{clr:{0:1}}); S.mode='town'; closeDay(); ok(!S.omenNext,'no oath, no forecast');
  sworn('vesh',2); S.mode='town'; seed(3); closeDay(); const f=forecast(); ok(f&&f.day===S.day+1&&(f.id===null||OMEN_NAT.includes(f.id)),'foreseen');
  ok(!canCall('paletide'),'not Vesh\'s'); ok(callGodOmen('longnight')); eq(forecast().id,'longnight'); eq(dev(),DEV_STEP,'a rank spent'); eq(faithRank(),1);
  ok(!callGodOmen('soulstorm'),'once a day'); ok(!wardOmen(),'once a day'); eq(T_('godCalls'),1);
  const w0=WATCHES-pactWatch(); closeDay(); eq(S.watches,w0+1,'Long Night: a watch more'); eq(omen(),'longnight'); ok(/Long Night/.test(renderAll('gates')));
  const e=foe({hp:1000}); e.maxHp=1000; arena([e]); foeRise([e]); eq(e.maxHp,Math.round(1000*LONG_HP),'foes 10% hardier'); S.run=null; S.mode='town';
  S.faith.dev=2*DEV_STEP; S.omenNext.id='soulstorm'; ok(canWard()); ok(wardOmen()); eq(forecast().id,null); eq(forecast().ward,'soulstorm'); eq(dev(),DEV_STEP); eq(T_('wards'),1);
  S.day++; S.faith.dev=5; S.build={temple:5}; S.omenCall=0; S.omenNext={day:S.day+1,id:null}; ok(freeCall()); ok(callGodOmen('soulstorm'),'the Temple\'s free call'); eq(dev(),5); eq(S.omenCall,S.day); S.day++; S.omenNext={day:S.day+1,id:null}; ok(!canCall('soulstorm'),'no rank, no free call');
  sworn('dis',1); S.mode='town'; S.omenNext={day:S.day+1,id:'paletide'}; ok(!canWard(),'the Profane cannot ward'); const o=callGodOmen(); ok(o&&o!=='paletide'&&OMENS[o]); eq(dev(),DEV_STEP,'free'); S.day++; S.omenNext={day:S.day+1,id:null}; ok(!canCall(),'once a week');
  const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.omenNext.day,S.omenNext.day,'saved'); eq(normalizeSave({v:2,player:{lvl:5},omenNext:{day:2,id:'nope'}}).omenNext,undefined);
  S.ti.godCalls=20; checkTitles(); ok(S.ti.got.f_weather,'Weather-Maker'); invariants('omen calls');
});
test('Omens of the gods: Rot Bloom blights every foe, Choir Night silences the room and lifts the minions',()=>{
  sworn('ulm'); S.omen={day:S.day,id:'rotbloom'}; const e=foe({hp:1000}); arena([e]); foeRise([e]); ok(e.dots&&e.dots.blight,'Blighted'); hurtFoe(e,1e6); eq(e.cd,'rot','the body rots');
  sworn('choir'); mkMinion({lvl:60}); syncArmy(); const a0=S.army[0].atk; S.omen={day:S.day,id:'choirnight'}; syncArmy(); near(S.army[0].atk/a0,CHOIR_NIGHT,.02,'minions +15%');
  const b=foe({hp:1e6,boss:true,abil:'sunder',rankI:2}); arena([b]); b.abilT=3; S.run.silence=0; roomStart([b]); ok(S.run.silence>0,'silenced'); eq(b.abilT,4,'the boss waits a turn');
});
test('The Temple\'s chapels and the town: each god changes something at home',()=>{
  sworn('hon'); const m=mkMinion({lvl:10}); const s0=shatterOdds(m); S.build={temple:3}; eq(shatterOdds(m),s0-HOSPICE_SHATTER,'Hospice'); ui.tab='pantheon'; ok(/Hospice/.test(renderAll('chapel')),'the chapel on the Pantheon');
  sworn('vesh'); S.build={temple:3,embalm:1}; ok(embDays(1)>1000,'Ice House');
  sworn('ulm'); S.build={temple:3}; const B=Object.values(BREWS).find(x=>x.parts&&Object.values(x.parts).some(n=>n>1)); const P=granary(B); eq(Object.values(P).reduce((a,n)=>a+n,0),Object.values(B.parts).reduce((a,n)=>a+n,0)-1,'Granary');
  const c={k:'min',st:1}; const p1=commPay(c).g; S.faith.id='hon'; eq(Math.round(commPay(c).g*ULM_COMM),p1,'Ulm: commissions +20%');
  sworn('choir'); const e={hs:0}, h0=headCost(e); S.build={temple:3}; eq(headCost(e),Math.round(h0*BELL_CHOIR),'Bell Choir'); const k0=siegePayK(); S.faith.id='hon'; near(siegePayK()*CHOIR_PAY,k0,1e-9,'the Choir: sieges pay more');
  sworn('dis',1); S.build={temple:3}; S.faith.dev=50; faithDawn(); eq(dev(),50-PROFANE_DECAY/2,'Black Chapel'); eq(dreadRest(),DREAD_REST+PROFANE_DREAD);
  sworn('hon'); S.siege=S.siege||{}; const so=siegeOpen; siegeOpen=()=>true; try{ S.dread=60; godDreadDawn(); eq(S.dread,60-MORROW_DREAD,'Morrow eases the dread'); } finally { siegeOpen=so; }
  ok(/Last Light is a candle/.test(captainLine()));
  sworn('vesh'); const w=[foe(),foe()]; arena(w); godSiegeWave(w,{room:2}); ok(w.every(x=>x.stun>=1),'the third wave frozen'); const w2=[foe()]; godSiegeWave(w2,{room:1}); ok(!w2[0].stun);
});
test('Omens of the gods: the Pantheon screen, the Codex and Turkish',()=>{
  sworn('choir',2); S.mode='town'; S.omenNext={day:S.day+1,id:'bloodmoon'}; ui.tab='pantheon'; const h=renderAll('calls'); ok(/data-a="gcall" data-k="eclipse"/.test(h)&&/data-a="gcall" data-k="choirnight"/.test(h)&&/data-a="gward"/.test(h)); ok(h.includes('Blood Moon'));
  ACTIONS.gcall('choirnight'); eq(forecast().id,'choirnight'); const o=cdx('omens'); ok(o.includes('Choir Night')&&o.includes('ward off')); ok(cdx('faith').includes('Bell Choir'));
  VIEW.lang='tr'; try{ [OMENS.longnight.name,OMENS.rotbloom.desc,OMENS.choirnight.desc,CHAPELS.vesh.name+': '+CHAPELS.vesh.d,GOD_TOWN.dis,'Tomorrow: Rot Bloom (foreseen by Ulm).','Day 4 begins. You have 3 watches. Vesh shows you tomorrow: Long Night.',
    'Siege, wave 3 of 3. The Inquisitor Captain comes through the smoke.'+(S.faith.id='ulm',captainLine()),'Call Rot Bloom · 100 devotion','Ward it off · 100 devotion','Your god calls tomorrow\'s omen: Choir Night.','Vesh breathes on the third wave. It stands frozen for a turn.'].forEach(s=>ok(trText(s)!==s&&!/Captain:|shows you|foreseen/.test(trText(s)),s.slice(0,50))); } finally { VIEW.lang='en'; }
});
test('Pantheon: each god\'s pace (DEED_K) scales its deeds',()=>{ Object.assign(DEED_K,K0); sworn('choir'); Object.assign(DEED_K,K0); deed('choir',10); near(dev(),10*K0.choir*templeDev(),1e-6); Object.assign(DEED_K,K0); });
})();

// ===== from 98-gods-reach
// The gods in every house, R43 (src/game-pantheon.js): a deed in every spoke for every god, the second lines at ranks 3 and
// 5, the vows in the spokes, and nothing at all with no oath.
(function(){
const {test,ok,eq,near,fresh,mkMinion,fix}=window.LOTD_T;
const sworn=(id,rank)=>{ S.faith={id,day:S.day,dev:(rank|0)*DEV_STEP,dd:0,dday:S.day,vb:0,cv:0}; };
const dev=()=>S.faith?S.faith.dev:0;

test('Gods reach: every cell of the deed table fires for its god only, at its points times the god\'s pace; with no oath, or the switch off, nothing fires',()=>steps(
  ['every cell of the deed table fires for its god only, at its points times the god\'s pace',()=>{
  fresh(); const SYS=Object.keys(DEEDS_SPOKE); eq(SYS.length,7);
  for(const g of GODS) for(const s of SYS){ const R=DEEDS_SPOKE[s][g]; ok(R&&R[0]&&R[1]>0&&R[2],s+'/'+g);
    sworn(g,0); const d0=dev(); const p=deedAt(s,R[0]); near(dev()-d0,R[1]*DEED_K[g]*templeDev()*inscFaith()*wxDeed(g),1e-9,s+'/'+g); ok(p>0);
    for(const h of GODS){ if(h===g) continue; const E=DEEDS_SPOKE[s][h][0]; if(E===R[0]) continue; const d1=dev(); deedAt(s,E); eq(dev(),d1,s+': '+h+'\'s deed is not '+g+'\'s'); } }
  sworn('ulm',0); const a=dev(); deedAt('workshop','sew',6); near(dev()-a,6*DEED_K.ulm*templeDev()*inscFaith()*wxDeed('ulm'),1e-9,'a deed per trophy');
}],
  ['with no oath, or the switch off, nothing fires',()=>{
  fresh(); delete S.faith; for(const s in DEEDS_SPOKE) for(const g of GODS) eq(deedAt(s,DEEDS_SPOKE[s][g][0]),0);
  eq(godPartK(),0); eq(godGarden(),0); eq(godHouse(),PIT_HOUSE); eq(godNemTro(),1); eq(godLineTr(),1); ok(!godVaultFreeze()); ok(!godExpSave()); eq(vowSpoke('raise'),false);
  sworn('ulm',5); GODS_REACH_ON=false; try{ eq(godPartK(),0); eq(deedAt('workshop','sew'),0); } finally { GODS_REACH_ON=true; } eq(godPartK(),-1);
}]
));

test('Gods reach: the second lines hold only at their rank, for their god; Vesh freezes the vault\'s first intruder; the crypt as before without her',()=>steps(
  ['the second lines hold only at their rank, for their god',()=>{
  fresh(); sworn('ulm',2); eq(godPartK(),0); sworn('ulm',3); eq(godPartK(),-1); eq(godGarden(),0); sworn('ulm',5); eq(godGarden(),1); sworn('vesh',5); eq(godPartK(),0);
  ok(godVaultFreeze()); eq(godLineTr(),2); sworn('vesh',2); ok(!godVaultFreeze());
  sworn('dis',3); eq(godNemTro(),1.5); eq(godHouse(),PIT_HOUSE); sworn('dis',5); eq(godHouse(),0); near(pitPay(100,.5),200,1e-9);
  sworn('choir',3); const m=mkMinion({lvl:10}); eq(godPitNamed(m),named(m)?1.1:1); m.stage=2; eq(godPitNamed(m),1.1);
  sworn('choir',5); S.lines={'Tunnel Rat':[{n:'Old Bob',d:1,st:2},{n:'Plain',d:1,st:2}]}; S.nameLines=[{name:'Old Bob',role:'striker',day:1}]; eq(lineN('Tunnel Rat'),3); sworn('choir',4); eq(lineN('Tunnel Rat'),2);
  sworn('hon',5); const n={k:4,wk:0}; godNemHalf(n); eq(n.hm,1); eq(nemUp(n),2); sworn('hon',4); const n2={k:4,wk:0}; godNemHalf(n2); ok(!n2.hm);
  sworn('hon',3); ok(godExpSave(),'once a week'); ok(!godExpSave()); S.day+=7; ok(godExpSave());
}],
  ['Vesh freezes the vault\'s first intruder; the crypt as before without her',()=>{
  fresh(); const party=()=>[{n:'R',kind:'Tunnel Rat',role:'striker',hp:100,maxHp:100,atk:5,side:'f',j:0}], post={nick:'P',uid:1,role:'vanguard',maxHp:50,atk:1};
  sworn('vesh',3); let r=crSim([{t:'vault',tr:[],posts:[post]}],party(),false,1); ok(r.lines.some(l=>/Vesh's frost/.test(l[1])));
  sworn('vesh',2); r=crSim([{t:'vault',tr:[],posts:[post]}],party(),false,1); ok(!r.lines.some(l=>/Vesh's frost/.test(l[1])));
}]
));

test('Gods reach: Morrow counts the garden\'s and the Pit\'s raises toward the ten; the Profane fades twice on a day in town (and 2 more)',()=>steps(
  ['Morrow counts the garden\'s and the Pit\'s raises toward the ten; the Profane fades twice on a day in town',()=>{
  fresh(); sworn('hon',3); S.run=null; for(let i=0;i<MORROW_RAISE;i++) eq(vowSpoke('raise'),false); eq(vowSpoke('raise'),true,'the eleventh'); eq(S.faith.vb,S.day); ok(dev()<3*DEV_STEP);
  S.day++; eq(vowSpoke('raise'),false,'a new day, a new count');
  fresh(); sworn('dis',3); S.faith.rd=S.runs; const d0=dev(); faithDawn(); near(d0-dev(),profDecay()*2,1e-9); S.runs++; const d1=dev(); faithDawn(); near(d1-dev(),profDecay(),1e-9);
  const o=normalizeSave(JSON.parse(JSON.stringify(S))); eq(o.faith.rd,S.runs);
}],
  ['the Temple card and the Codex show every god\'s deed in every spoke',()=>{
  fresh(); for(const g of GODS){ const h=godsReachHTML(g); for(const s in DEEDS_SPOKE) ok(h.includes(DEEDS_SPOKE[s][g][2]),g+' '+s); ok(h.includes(BOONS2[g][1])&&h.includes(BOONS2[g][3])); }
  const c=godsReachCx(); ok(/The gods in every house/.test(c)&&/Second lines/.test(c));
}],
  ['the hooks fire in play (a sewn part, a repair, a research node, a Pit bet)',()=>{
  fresh(30); sworn('ulm',0); S.build=Object.assign({},S.build,{workshop:1}); S.mode='town'; if(consOpen()){ S.trophies['Tunnel Rat']=partTrophies(); const d0=dev(); ok(sewPart('Tunnel Rat')); near(dev()-d0,partTrophies()*DEED_K.ulm*templeDev()*inscFaith()*wxDeed('ulm'),1e-9,'Ulm: one a trophy'); }
  if(typeof RESEARCH_ON!=='undefined'){ RESEARCH_ON=true; sworn('hon',0); S.mode='town'; const id=RS_IDS.find(x=>RS_NODE[x].br==='anatomy'&&RS_NODE[x].t===1); S.rp=999; const d0=dev(); ok(rsLearn(id)); ok(dev()>d0,'Anatomy for Morrow'); }
}]
));

})();

// ===== from 98-phylactery
// Corruption and the phylactery, R21 PR A (src/game-phyl.js, src/ui-panels.js): the meter and what moves it, binding at
// level 30 and corruption 25, Death's Door once a day, the floor, shattering at the Temple, the other edge (50, 75, 100), the save.
(function(){
const {test,ok,eq,fresh,arena,foe,renderAll,invariants,canon}=window.LOTD_T;
const tr=s=>{ VIEW.lang='tr'; try{ return trText(s); } finally { VIEW.lang='en'; } };
const base=(lv)=>{ fresh(lv||30); S.mode='town'; S.run=null; S.watches=WATCHES; S.gold=1e6; S.notices=[]; S.player.corr=0; delete S.player.phyl; delete S.player.named; delete S.player.hunP; delete S.player.hun; S.dread=DREAD_START; };
const rm=()=>({room:0,log:[],events:[],enemies:[]});
const res=(nick)=>({uid:++S.uid,nick,name:'Tunnel Rat',kind:'Tunnel Rat',role:'striker',rankI:0,lvl:3,xp:0,hf:1,af:1,hp:10,maxHp:10,atk:2,traits:[],stage:0});

test('Corruption: clamped to 0..100, five bands, a new band is announced; nothing moves while it is off',()=>{
  base(); eq(corrBand().name,'Clean'); corrAdd(500); eq(corr(),100); eq(corrBand().name,'Named'); corrAdd(-500); eq(corr(),0);
  S.notices=[]; S.player.corr=24; corrAdd(1,'a test'); ok(S.notices.some(n=>/^Corruption 25: Stained \(a test\)/.test(n.m)),'announced');
  eq(CORR_BANDS.map(b=>b.min).join(),'0,25,50,75,100');
  PHYL_ON=false; try{ eq(corrAdd(10),0); eq(corr(),0,'reads 0 while off'); ok(!phylCan()); } finally { PHYL_ON=true; }
});
test('Corruption rises with dark power: a boss raised, Corpse Explosion, Reap, Execute, the altar, a broken shrine, an Eternal, a raid, a Terror day',()=>{
  base(); corrRaised({boss:true}); eq(corr(),CORR_BOSS); corrRaised({boss:false}); eq(corr(),CORR_BOSS,'an ordinary raise adds nothing'); eq(S.player.rday,S.day,'but counts as raising today');
  S.player.corr=0; corrSkill('blast'); corrSkill('reap'); corrSkill('spear'); eq(corr(),.4); corrExec(); eq(corr(),CORR_DARK_DAY,'the order, up to the cap'); for(let i=0;i<20;i++) corrSkill('reap'); eq(corr(),CORR_DARK_DAY,'at most the cap a day'); S.day++; corrSkill('reap'); eq(corr(),CORR_DARK_DAY+CORR_DARK,'a new day');
  S.player.corr=0; corrAltar(); corrEternal(); corrRaid(); eq(corr(),CORR_ALTAR+CORR_ETERNAL+CORR_RAID);
  // the hooks are wired into the systems they name
  ok(/corrRaised\(c\)/.test(String(tryRaise)),'tryRaise'); ok(/corrSkill\(id\)/.test(String(useSkill)),'useSkill'); ok(/corrRaid\(\)/.test(String(raidWon)),'raidWon'); ok(/corrAltar/.test(String(siteChoice)),'desecrate');
  base(); S.ti=S.ti||{}; S.ti.clr={0:1,1:1,2:1,3:1}; S.build=Object.assign({crypt:1,forge:1},S.build||{}); ok(dreadOn(),'sieges open'); S.dread=95; S.player.rday=S.day; S.day++; S.player.rday=S.day-1; corrDawn(); eq(corr(),CORR_TERROR,'a day at Terror');
});
test('Corruption falls with restraint: a day without raising, the dead buried, the Memorial honoured, Morrow or the Choir at rank 5',()=>{
  base(); S.player.corr=40; S.player.rday=S.day; S.day++; corrDawn(); eq(corr(),40,'raised yesterday'); S.day++; corrDawn(); eq(corr(),40-CORR_CLEAN,'a clean day');
  S.player.corr=40; corrBury(4); eq(corr(),40-4*CORR_BURY); corrMem(); eq(corr(),40-4*CORR_BURY-CORR_MEM);
  ok(/corrBury/.test(String(buryField)),'buryField'); ok(/corrMem\(\)/.test(String(honour)),'honour');
  for(const g of ['hon','choir','ulm','dis']){ S.faith={id:g,dev:1e6,dd:0,dday:0,vb:0,cv:0}; S.player.corr=40; S.player.rday=S.day; S.day++; corrDawn(); eq(corr(),g==='hon'||g==='choir'?40-CORR_GOD:40,g); }
});
test('The phylactery: offered at level 30 and corruption 25, three vessels, binding sets the floor at 25',()=>{
  base(29); S.player.corr=30; ok(!phylCan(),'level 29'); base(30); S.player.corr=24; ok(!phylCan(),'corruption 24'); S.player.corr=25; ok(phylCan());
  ui.tab='hero'; let h=renderAll('offer'); ok(h.includes('data-a="phylbind"'),'the offer shows'); eq(VESSEL_IDS.length,3);
  ok(!phylBind('nope'),'a real vessel'); ok(phylBind('lantern')); ok(phylOn()); eq(S.player.phyl.v,'lantern'); ok(!phylCan(),'once'); ok(S.story.phyl_bound!=null,'The vessel');
  corrAdd(-100); eq(corr(),PHYL_FLOOR,'the floor'); h=renderAll('bound'); ok(h.includes('A skull lantern'),'the vessel on the card'); ok(!h.includes('data-a="phylbind"'));
});
test('Death\'s Door: once a day a killing blow leaves the hero at 1 HP; the vessel mends at dawn',()=>{
  base(); S.player.corr=30; phylBind('ring'); arena([foe({hp:1e6})]); const P=S.player; P.hp=0; ok(!playerFalls(),'held'); eq(P.hp,1); eq(S.player.phyl.cr,1); eq(T_('door'),1);
  P.hp=0; ok(playerFalls(),'only once a day'); eq(S.mode,'defeat');
  S.mode='town'; S.run=null; S.day++; corrDawn(); eq(S.player.phyl.cr,0,'mended');
  base(); arena([foe({hp:1e6})]); S.player.hp=0; ok(playerFalls(),'unbound: no door');
});
test('Shattering at the Temple: 20,000 gold, corruption to 0, the vessel and the name gone, Mortal Again',()=>{
  base(); S.player.corr=60; phylBind('clasp'); S.player.named=1; S.build=Object.assign({},S.build,{temple:0}); ok(!phylShatterReady(),'needs the Temple');
  S.build.temple=1; S.gold=PHYL_SHATTER-1; ok(!phylShatter(),'needs the gold'); S.gold=PHYL_SHATTER; ok(phylShatter()); eq(S.gold,0); eq(corr(),0); ok(!phylOn()); ok(!S.player.named);
  checkTitles(); ok(S.ti.got.ph_mortal,'Mortal Again');
  ok(CONFIRM_ACTS.includes('phylshatter'),'two presses');
});
test('Corruption 50: one more foe each siege wave, the villages cool a step a day',()=>{
  base(); S.run=rm(); const L=()=>[{id:'a',name:'Militia Spearman',role:'striker',boss:false,hp:10,maxHp:10,atk:2},{id:'b',name:'Captain',role:'vanguard',boss:true,hp:100,maxHp:100,atk:10}];
  let l=L(); S.player.corr=49; phylWave(l,S.run); eq(l.length,2); S.player.corr=50; l=L(); phylWave(l,S.run); eq(l.length,3); ok(l[2].id!=='a'&&!l[2].boss,'a new foe');
  ok(/phylWave\(list,r\)/.test(String(townSiegeWave)),'every wave');
  vilAll(); const st=vilSt('mill'); S.player.rday=S.day; S.day++; S.player.rday=S.day-1; corrDawn(); eq(vilSt('mill'),st-1);
});
test('Corruption 75: the Hunger at dawn asks for a Reserve minion (+5% damage) or takes 5% max HP; it lapses and a run refuses it',()=>{
  base(); S.player.corr=80; let n=0; for(let i=0;i<400;i++){ delete S.player.hunP; S.player.rday=S.day; S.day++; S.player.rday=S.day-1; S.player.corr=80; corrDawn(); if(S.player.hunP===S.day) n++; } ok(n>15&&n<70,'about one dawn in ten: '+n);
  S.player.hunP=S.day; S.reserve=[]; ok(hungerOpen()); eq(hungerAnswer(true),null,'nothing to give'); const m=res('Bob'); S.reserve=[m];
  const d0=dmgMul(); ok(/Bob/.test(hungerAnswer(true))); eq(S.reserve.length,0); ok(Math.abs(dmgMul()/d0-1.05)<1e-9,'+5% damage'); ok(!hungerOpen());
  delete S.player.hun; const h0=pMax(); S.player.hunP=S.day; hungerAnswer(false); eq(pMax(),Math.round(h0*.95)||pMax(),'-5% HP'); ok(pMax()<h0);
  S.day++; eq(pMax(),h0,'until dawn');
  S.player.hunP=S.day; hungerLeave(); eq(S.player.hun.k,'hp','a run refuses'); S.player.hunP=S.day-1; S.player.corr=0; corrDawn(); ok(!S.player.hunP,'an old one lapses');
});
test('Corruption 100: named for good; siege captains come harder; the Hunger reads your own echo once',()=>{
  base(); S.notices=[]; corrAdd(100); ok(S.player.named); ok(S.story.phyl_named!=null); corrAdd(-60); ok(S.player.named,'stays named');
  S.run=rm(); const b={id:'b',name:'Captain',role:'vanguard',boss:true,hp:100,maxHp:100,atk:10}; phylWave([b],S.run); eq(b.maxHp,Math.round(100*NAMED_BOSS));
  ok(/phylEcho\(e\)/.test(String(callEchoes)),'callEchoes');
});
test('New Game+ keeps the soul bound at the floor; the save repairs bad state; Turkish, the Codex, the tip and the title',()=>{
  base(); S.player.corr=70; phylBind('ring'); const old=S.player; S.player={lvl:1}; phylNgp(old); eq(S.player.phyl.v,'ring'); eq(S.player.corr,PHYL_FLOOR); S.player=old;
  const P={corr:'x',phyl:{v:'bad'},named:'yes',hunP:-1,hun:{d:'z'}}; phylFix(P); eq(P.corr,0); ok(!P.phyl); eq(P.named,1); ok(!('hunP' in P)); ok(!P.hun);
  const Q={corr:3,phyl:{v:'clasp',cr:5}}; phylFix(Q); eq(Q.corr,PHYL_FLOOR,'the floor holds in a save'); eq(Q.phyl.cr,1);
  const s=canon(); const g=normalizeSave(JSON.parse(JSON.stringify(S))); ok(g&&g.player.phyl&&g.player.phyl.v==='ring','round trip');
  ok(tr('Corruption 30: Stained (a boss raised)').startsWith('Yozlaşma 30'),'tr band'); ok(tr('Mortal Again')!=='Mortal Again'); ok(tr('The phylactery')!=='The phylactery');
  ok(CODEX.some(t=>t[0]==='phyl'),'Codex tab'); ok(cxPhylHTML().includes('What raises it')); ok(TIPS.some(t=>t.id==='phyl')); eq(TITLE.ph_mortal.r,4);
  invariants();
});
})();

// ===== from 98-scars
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

// ===== from 98-spirit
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

// ===== from 64-bonds-events
// Bonds, event chains and mausoleums (src/game-faith-story.js, Memorial hooks in src/game-phases-town.js).
(function(){
const {test,ok,eq,near,fix,seq,fresh,setLvl,foe,arena,mkMinion,renderAll,cdx,invariants,eventScene}=window.LOTD_T;
const win=n=>{ for(let i=0;i<n;i++){ arena([foe({hp:0,dead:true})],0); fix(.99); roomWon(); S.mode='town'; S.run=null; } };
const pair=()=>{ setLvl(10); const a=mkMinion({nick:'Thane',lvl:10}), b=mkMinion({nick:'Brine',lvl:10}); return [a,b]; };
const bonded=()=>{ const [a,b]=pair(); win(BOND_ROOMS); return [a,b]; };

test('Bonds: two minions standing together for 25 won rooms bond, one partner each, +5% attack, shown on cards and the Army tab (and 1 more)',()=>steps(
  ['two minions standing together for 25 won rooms bond, one partner each, +5% attack, shown on cards and the Army tab',()=>{ VIEW.army='cards';   /* the full minion cards */
  const [a,b]=pair(); const atk=a.atk; win(BOND_ROOMS-1); ok(!a.bond&&!b.bond,'not yet'); eq(S.bondT[bondKey(a.uid,b.uid)],BOND_ROOMS-1);
  win(1); eq(a.bond.u,b.uid); eq(b.bond.u,a.uid); { const c=JSON.parse(JSON.stringify(a)); delete c.bond; syncMinion(c); near(a.atk,c.atk*(1+BOND_ATK),1); ok(bondMul(a)>1&&bondMul(c)===1,'stronger'); } invariants('bonded');
  const c=mkMinion({nick:'Third'}); win(BOND_ROOMS+2); ok(!c.bond,'no free partner: one bond each'); eq(Object.keys(S.bondT).length,0,'pairs with a bonded minion are not counted');
  S.mode='town'; ui.tab='army'; const h=renderAll('army with bonds'); ok(h.includes('Bonded: Brine')&&h.includes('Bonded: Thane'),'chips'); ok(/id="h-bonds"/.test(h)&&h.includes('Thane &amp; Brine'),'Army tab section');
  const d=mkMinion({nick:'Dusk'}); win(3); ok(renderAll('near').includes('Third &amp; Dusk: 3/'+BOND_ROOMS+' rooms together'),'closest pairs');
}],
  ['downed, benched or raiding minions do not count; the Reserve pauses the count',()=>{
  const [a,b]=pair(); win(5); a.hp=0; arena([foe({hp:0,dead:true})],0); a.hp=0; fix(.99); roomWon(); S.mode='town'; S.run=null; eq(S.bondT[bondKey(a.uid,b.uid)],5,'a downed minion shares nothing');
  S.reserve=[a]; S.army=S.army.filter(m=>m!==a); win(4); eq(S.bondT[bondKey(a.uid,b.uid)],5,'paused, not lost, in the Reserve');
}]
));

test('Bonds: a partner lost in the same fight makes the survivor Vengeful until dawn; the Memorial names the bond',()=>{ VIEW.army='cards';   /* the full minion cards */
  const [a,b]=bonded(); S.day=7; const base=b.atk/(1+BOND_ATK);
  arena([foe({hp:0,dead:true})],0); a.hp=0; fix(0); roomWon(); S.mode='town'; S.run=null;
  ok(!S.army.includes(a)); eq(S.memorial[0].bd,'Brine'); ok(!b.bond,'free to bond again'); eq(b.mood.k,'v'); near(b.atk,base*(1+BOND_VENGE),2);
  ok(S.notices.some(n=>n.m==='Brine saw Thane fall and is Vengeful until dawn.')); ui.tab='army'; ok(renderAll('vengeful').includes('Vengeful: Thane'));
  ui.tab='mem'; ok(renderAll('memorial').includes('Bonded to Brine')); invariants('vengeful');
  endDay(); ok(!b.mood,'gone at dawn'); near(b.atk,base,2); invariants('dawn');
});

test('Bonds: a partner lost elsewhere (benched, or on a raid) leaves the survivor Grieving for a day',()=>{
  let [a,b]=bonded(); S.day=4; S.reserve=[b]; S.army=S.army.filter(m=>m!==b);
  arena([foe({hp:0,dead:true})],0); a.hp=0; fix(0); roomWon(); S.mode='town'; S.run=null; eq(b.mood.k,'g'); eq(b.mood.u,5,'through tomorrow');
  endDay(); eq(b.mood&&b.mood.k,'g','still grieving on day 5'); endDay(); ok(!b.mood,'over on day 6');
  fresh(); [a,b]=bonded(); S.ti={clr:{2:1}}; S.army=S.army.filter(m=>m!==a&&m!==b); const c=mkMinion({elite:true,traits:['commander'],lvl:10}); S.army=S.army.filter(m=>m!==c);
  S.raids=[{di:2,day:S.day,units:[c,a],odds:.5,res:[],saved:1}]; S.reserve=[b]; seq([0,.99,0],0); endDay();   // the raid fails and a falls at dawn while b waits in the Reserve
  ok(S.memorial.some(e=>e.nick==='Thane'&&e.bd==='Brine'),'on the raid'); eq(b.mood&&b.mood.k,'g'); eq(b.mood.u,S.day,'news at dawn: grieves through the day that begins'); ok(!b.bond);
  fresh(); [a,b]=bonded(); S.army=S.army.filter(m=>m!==a&&m!==b); const c2=mkMinion({elite:true,traits:['commander'],lvl:10}); S.army=S.army.filter(m=>m!==c2);
  S.raids=[{di:2,day:S.day,units:[c2,a],odds:.5,res:[],saved:1},{di:1,day:S.day,units:[b],odds:1,res:[]}]; seq([0,.99,0],0); endDay();   // the partner learns when it comes home
  ok(S.army.concat(S.reserve||[],S.waiting||[]).includes(b)); eq(b.mood&&b.mood.k,'g','grieves on its return'); invariants('raid grief');
});

test('Bonds: a release or a fusion breaks the bond; saves repair bond data and keep it',()=>{
  let [a,b]=bonded(); release(a.uid); ok(!b.bond,'release'); invariants('released');
  fresh(); [a,b]=bonded(); S.mode='town'; S.gold=1e6; const k=fuse(a.uid,b.uid); ok(k&&!k.bond,'fused into one: no bond'); invariants('fused');
  fresh(); [a,b]=bonded(); const g=normalizeSave(JSON.parse(JSON.stringify(S))); eq(g.army[0].bond.u,b.uid); eq(g.army[1].bond.u,a.uid);
  const bad=JSON.parse(JSON.stringify(S)); bad.army[0].bond={u:999}; bad.army[1].mood={k:'x',u:'y'}; bad.bondT={'1-2':5,'nope':3,'3-4':-1}; bad.chains={priest:{s:'spared',d:'x'},deserter:{s:'end'},bogus:{s:'end'}};
  const h=normalizeSave(bad); ok(!h.army[0].bond&&!h.army[1].bond,'a one-sided bond is dropped on both'); ok(!h.army[1].mood); eq(JSON.stringify(h.bondT),'{"1-2":5}'); eq(JSON.stringify(h.chains),'{"deserter":{"s":"end"}}');
  const old=JSON.parse(JSON.stringify(S)); old.army.forEach(m=>{ delete m.bond; }); delete old.bondT; const o=normalizeSave(old); ok(!('bondT' in o)&&!('chains' in o),'old saves load unchanged');
  const met=JSON.parse(JSON.stringify(S)); met.chains={deserter:{s:'paid',d:5},priest:{s:'end'},reliquary:{s:'looted',d:4}}; const js=JSON.stringify(met.chains);
  eq(JSON.stringify(normalizeSave(met).chains),js,'chains met out of CHAIN_IDS order keep their order through a reload');
});

test('Event chains: a first meeting chosen comes back days later as its follow-up, once, and ends; walking past starts nothing',()=>{
  setLvl(10); S.day=3; eventScene('priest',10); ok(resolveEvent('pass')); ok(!S.chains||!S.chains.priest,'walking past starts nothing');
  eventScene('priest',10); const hp=S.player.hp=pMax(); ok(resolveEvent('spare')); eq(S.chains.priest.s,'spared'); eq(S.chains.priest.d,3+CHAIN_DAYS); ok(S.player.hp<hp);
  for(let i=0;i<30;i++){ Math.random=()=>i/30; const id=rollEvent().id; ok(!EVENTS[id].chain||EVENTS[id].start,'no follow-up before its day'); }
  for(let i=0;i<30;i++){ Math.random=()=>i/30; ok(rollEvent().id!=='priest','a chosen first meeting does not come again'); }
  S.day=3+CHAIN_DAYS; fix(0); eq(chainDue(),'priest_back'); fix(.99); eq(chainDue(),null,'only in some events');
  eventScene('priest_back',10); S.run.event={id:'priest_back'}; ok(resolveEvent('pass')); eq(S.chains.priest.s,'spared','a follow-up walked past keeps waiting');
  eventScene('priest_back',10); S.run.event={id:'priest_back'}; S.player.hp=1; ok(resolveEvent('bless')); eq(S.player.hp,pMax()); ok(S.run.bless); eq(S.chains.priest.s,'end'); S.day+=5; fix(0); eq(chainDue(),null,'ended');
  ok(rollEvent().id!=='priest_back');
});

test('Event chains: each choice leads to its own follow-up, and paid choices need the gold (and 1 more)',()=>steps(
  ['each choice leads to its own follow-up, and paid choices need the gold',()=>{
  setLvl(10); S.day=1; eventScene('reliquary',10); S.gold=0; ok(!resolveEvent('offer'),'too poor'); ok(/disabled/.test(renderAll('poor offer').match(/data-k="offer"[^>]*/)[0]));
  ok(resolveEvent('loot')); eq(S.chains.reliquary.s,'looted'); ok(S.gold>0);
  eventScene('deserter',10); S.gold=1e5; ok(resolveEvent('pay')); eq(S.chains.deserter.s,'paid'); eventScene('priest',10); ok(resolveEvent('finish')); eq(S.chains.priest.s,'slain');
  S.day=10; const want={relic_curse:1,deserter_true:1,priest_kin:1}, seen={}; for(let i=0;i<60;i++){ Math.random=(()=>{ let n=0; return ()=>[0,i/60][n++]||0; })(); const id=chainDue(); if(id) seen[id]=1; }
  eq(Object.keys(seen).sort().join(),Object.keys(want).sort().join());
  for(const [id,ch] of [['relic_curse','endure'],['deserter_true','take'],['priest_kin','pay']]){ eventScene(id,10); S.run.event={id}; S.player.hp=pMax(); ok(resolveEvent(ch),id); ok(S.run.event.done); }
  ok(['priest','reliquary','deserter'].every(id=>S.chains[id].s==='end'),'all three ended'); eq(chainDue(),null); invariants('chains');
  S.chains={deserter:{s:'fedFalse',d:1}}; eventScene('deserter_false',10); S.run.event={id:'deserter_false'}; const hp=S.player.hp=pMax(); ok(resolveEvent('fight')); ok(S.player.hp<hp);
}],
  ['the Codex has a page that names the first meetings and their state, never the outcomes; the Doors page leaves chains out',()=>{
  const h=cdx('chains'); CHAIN_IDS.forEach(id=>ok(h.includes(EVENTS[id].name),id)); ok(h.includes('Not begun'));
  ['priest_back','priest_kin','relic_curse','relic_gift','deserter_true','deserter_false'].forEach(id=>{ ok(!h.includes(EVENTS[id].name),'no spoiler '+id); ok(!cdx('rooms').includes(EVENTS[id].name)); });
  S.chains={priest:{s:'end'},deserter:{s:'paid',d:9}}; const k=cdx('chains'); ok(k.includes('Ended')&&k.includes('Waiting'));
  ok(cdx('bonds').includes(BOND_ROOMS+' won rooms'));
}]
));

test('Mausoleums: raised over a Memorial name in town, climbing costs, +2% minion HP and attack each, at most 5, kept through New Game+',()=>{
  setLvl(20); S.memorial=Array.from({length:7},(x,i)=>({nick:'N'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1,g:0}));
  const m=mkMinion({nick:'Live',lvl:20}), hp=m.maxHp, atk=m.atk; S.mode='town'; S.gold=MAUS_COST[0]-1; ok(!raiseMaus(0),'too poor');
  ui.tab='mem'; ok(/data-a="maus"[^>]*disabled/.test(renderAll('poor maus')),'a disabled button');
  S.gold=1e6; ok(raiseMaus(0)); eq(S.gold,1e6-MAUS_COST[0]); ok(!raiseMaus(0),'one per name'); eq(mausN(),1); near(m.maxHp,hp*(1+MAUS_K),1); ok(m.maxHp>hp,'stronger'); near(m.atk,atk*(1+MAUS_K),1);
  for(let i=1;i<7;i++) raiseMaus(i); eq(mausN(),MAUS_MAX); eq(S.gold,1e6-MAUS_COST.reduce((a,b)=>a+b,0)); invariants('mausoleums');
  ACTIONS.maus('6'); eq(mausN(),MAUS_MAX); ok(renderAll('maus').includes('Rests in a mausoleum'),'rests'); ok(renderAll('maus').includes('Mausoleums: 5/5'),'note');
  S.memorial=S.memorial.concat(Array.from({length:MEM_MAX},(x,i)=>({nick:'Z'+i,kind:'Tunnel Rat',name:'Tunnel Rat',rk:0,lvl:5,st:0,tr:[],role:'striker',day:1,g:0}))).slice(0,MEM_MAX);
  const x=mkMinion({nick:'Last'}); arena([foe({hp:0,dead:true})],0); x.hp=0; fix(0); roomWon(); S.mode='town'; S.run=null; eq(S.memorial.length,MEM_MAX); eq(mausN(),MAUS_MAX,'a mausoleum name is never dropped');
  eq(normalizeSave(JSON.parse(JSON.stringify(S))).memorial.filter(e=>e.maus).length,MAUS_MAX); S.mode='town'; S.ti={clr:{5:1}}; ok(startNGP(),'ngp'); eq(mausN(),MAUS_MAX,'kept through New Game+');
});

})();
