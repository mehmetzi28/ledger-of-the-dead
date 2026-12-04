// ===== R44: the hero's marks in the valley. A nemesis's scar is named for it and healed by revenge; a Pit fighter that
// falls carries a Pit scar; each corruption band reaches one spoke; each form changes one place outside combat at stage 1
// and another at stage 2; runes come from the Pit, the crypt and arch-nemeses, and a duplicate becomes research points.
let MARKS_ON=true;   // the bots' off-switch ("off":["marks"])
const MK_PIT_SCAR_HP=.05, MK_PIT_SCAR_DMG=.1, MK_RUNE_RP=2, MK_CRYPT_GAP=1, MK_EXP_HAUL=.1, MK_PIT_FEAR=.05, MK_TOUR_HATE=.75, MK_SPIRIT=.05,
  MK_LICH_TRAP=1.5, MK_BLOOD_LEECH=.05, MK_COLOSSUS_G=.75;
const mkOn=()=>MARKS_ON&&!!S&&!!S.player;
// ----- scars reach their source
function mkScarNem(r,k){   // scarFall: a nemesis's blow names the scar and remembers it
  if(!mkOn()||k!=='hunted') return null; const fb=r.blow||r.felled||{}, e=fb.n?(r.enemies||[]).find(x=>x.name===fb.n&&x.nem):null;
  return e?{nem:e.nem,nn:String(e.name).slice(0,40)}:null;
}
const scarName=s=>s&&s.nn?s.nn+'\'s Bite':(SCARS[s.k]||{}).name;
function mkNemScarHeal(n,r){   // nemSlain: revenge heals its scar's bane
  if(!mkOn()||!n) return; for(const s of scarsL()) if(s.nem===n.id&&!s.av){ s.av=1; tally('mkScarAvenged'); const m='With '+n.name+' dead, its scar stops aching: '+scarName(s)+' keeps only its boon.'; if(r&&r.events) r.events.push({m,c:'ok'}); else notify(m,'ok'); syncArmy(); }
}
function mkPitScars(res,uids){   // pitFight: a fighter that fell in the bout carries a Pit scar
  if(!mkOn()) return; for(const u of res.mine) if(u.hp<=0){ const m=pitPool().find(x=>x.uid===u.uid); if(m&&!m.pitScar&&!m.cons){ m.pitScar=1; tally('mkPitScars'); syncMinion(m); } }
}
const mkPitScarK=(m,k)=>MARKS_ON&&m&&m.pitScar?(k==='atk'?1+MK_PIT_SCAR_DMG:1-MK_PIT_SCAR_HP):1;   // extraMul
// ----- corruption reaches the spokes (from its band up)
const mkBand=n=>mkOn()&&typeof PHYL_ON!=='undefined'&&PHYL_ON&&corr()>=n;
function mkApprWeek(a){   // apprDawn, the first dawn of a week: Stained, the devout fret and the cruel thrive
  if(!mkBand(PHYL_AT)||(S.day-1)%7!==0||!a) return; if(a.t==='devout') apprLoy(a,-1); else if(a.t==='cruel') apprLoy(a,1);
}
const mkPitFear=()=>mkBand(CORR_SEEN)?1-MK_PIT_FEAR:1;   // pitFight: the champions' attack
const mkTourGold=()=>mkBand(CORR_SEEN)?MK_TOUR_HATE:1;   // tourAfter: the crowd hates you
const mkSpirit=()=>mkBand(CORR_SEEN)?MK_SPIRIT:0;   // spiritCh
const mkCryptGap=()=>mkBand(CORR_HUNGER)?MK_CRYPT_GAP:0;   // crGap: robbers dare less
const mkHaul=()=>mkBand(CORR_HUNGER)?1+MK_EXP_HAUL:1;   // expSpoils
const mkNamedArch=n=>{ if(mkBand(CORR_NAMED)&&n&&!n.arch){ n.arch=1; tally('mkNamedArch'); } };   // nemMake
// ----- forms outside combat
const mkForm=(k,st)=>mkOn()&&formIs(k)&&formSt()>=(st||1);
const mkTrapK=()=>mkForm('lich')?MK_LICH_TRAP:1;   // crSim: the stone moves for a Lich
const mkStudy=()=>mkForm('lich',2)?1:0;   // rsStudyRP
const mkLeech=()=>mkForm('blood')?MK_BLOOD_LEECH:0;   // pitSim: your fighters drink
const mkConsG=()=>mkForm('colossus')?MK_COLOSSUS_G:1;   // consCost
function mkSaintDay(){ if(!mkForm('saint')||S.mode!=='town') return; for(const a of apprL()) apprLoy(a,1); }   // apprDawn: +1 loyalty a day
const mkSaintLine=()=>mkForm('saint',2);   // lineAdd: an ancestor counts double
function mkHeraldDawn(){ if(!mkForm('herald')||!gardenL().length) return; gardenL().forEach(p=>{ p.d=(p.d|0)-1; }); tally('mkHerald'); }   // gardenDawn: plots age a day
const FORM_SPOKE={lich:['The crypt: its traps hit 50% harder.','Research: study pays +1 research point.'],blood:['The Pit: your fighters heal 5% of the damage they deal.',''],
  colossus:['The Workshop: constructs cost 25% less gold.',''],saint:['Apprentices: +1 loyalty a day.','Bloodlines: an ancestor added counts double.'],herald:['The grave garden: every plot ages a day each dawn.','']};
// ----- runes from everywhere, and back
function mkRuneGift(r,why,salt){   // a tournament won, a delver party repelled, an arch-nemesis slain: a rune you don't hold if there is one
  if(!mkOn()||typeof RUNE_IDS==='undefined') return; const own=Array.isArray(S.runes)?S.runes:[], L=RUNE_IDS.filter(id=>!own.includes(id)), P=L.length?L:RUNE_IDS;
  tally('mkRunes'); gainRune(P[dayHash(S.day,S.runs|0,salt|0,0x7e4)%P.length],r,why);
}
const mkRuneRP=()=>mkOn()&&typeof RESEARCH_ON!=='undefined'&&RESEARCH_ON&&bl('library')>=1&&S.runeTo!=='dust';   // gainRune: a duplicate becomes research points
function mkRuneTo(k){ if(k!=='rp'&&k!=='dust') return false; if(k==='rp') delete S.runeTo; else S.runeTo='dust'; return true; }
function mkFix(g){ if('runeTo' in g&&g.runeTo!=='dust') delete g.runeTo; for(const m of (g.army||[]).concat(g.reserve||[],g.waiting||[])) if(m&&'pitScar' in m){ if(m.pitScar) m.pitScar=1; else delete m.pitScar; } }   // normalizeSave
function mkCxHTML(){
  return '<p class="group-h">The hero\'s marks in the valley</p>'+cxList([
    cxRow('A nemesis\'s scar','A scar a nemesis leaves is named for it. Kill that nemesis and the scar keeps only its boon.'),
    cxRow('Pit scars','A fighter that falls in a bout carries a Pit scar: 5% less HP, 10% more damage.'),
    cxRow('Stained','Devout apprentices lose a loyalty a week; cruel ones gain one.'),
    cxRow('Marked','Pit champions fear you (5% less attack) and the crowd hates you (tournaments pay 25% less gold); failed raises leave spirits 5 points more often.'),
    cxRow('Hungering','Tomb robbers come a day later; expeditions carry 10% more.'),
    cxRow('Named','Every nemesis born now is an arch-nemesis.'),
    cxRow('Runes','A tournament won, a delver party repelled or an arch-nemesis slain gives a rune. A rune you already hold becomes '+MK_RUNE_RP+' research points (or bone dust, your choice at the Library).')]
    .concat(FORM_IDS.map(k=>cxRow(FORMS[k].name,FORM_SPOKE[k].filter(Boolean).map(t=>'<span>'+t+'</span>').join(' ')))));
}
function mkRuneBtn(){ if(!MARKS_ON||typeof RUNE_IDS==='undefined') return ''; const rp=S.runeTo!=='dust';
  return '<p class="u-sub">A rune you already hold becomes: <button class="btn small'+(rp?' on':'')+'" data-a="runeto" data-k="rp">'+MK_RUNE_RP+' research points</button> <button class="btn small'+(rp?'':' on')+'" data-a="runeto" data-k="dust">'+RUNE_DUST+' bone dust</button></p>'; }
