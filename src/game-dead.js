// ===== R46: the dead remember. A fallen Elder or older leaves a spirit of its own kind in the Spirit Ledger, and at the Memorial
// it can be laid to rest for a headstone tier, a double ancestor and less corruption. A fall teaches: the kind that dealt the
// blow gains bestiary study, the first fall to each boss move pays research points, the Choir counts a fall shared with a
// minion, and the journal keeps only the last lines. Hero-death milestones carve a tier on the oldest bare headstone. The
// Memorial's "By kind" page shows each kind's line, headstones, spirits, the falls it caused and its study in one row.
let DEAD_ON=true;   // the bots' off-switch ("off":["dead"])
const DM_ANC_ST=2, DM_REST_CORR=2, DM_STUDY=15, DM_RP=2, DM_BM_MAX=60, DM_MILES=[10,25,50], DM_TJ=40, DM_CHOIR=5;
const dmOn=()=>DEAD_ON&&!!S&&!!S.player;
const dmSt=()=>{ if(!S.dm||typeof S.dm!=='object'||Array.isArray(S.dm)) S.dm={}; return S.dm; };
// ----- your own dead as spirits
const dmKind=m=>m&&(m.kind||m.name);
function dmAncSpirit(m,e){   // memorialize: an Elder or older leaves a spirit of its kind (its own, marked on the headstone)
  if(!dmOn()||typeof SPIRIT_ON==='undefined'||!SPIRIT_ON||!m||!e||m.cons||m.thrall||(m.stage|0)<DM_ANC_ST) return false; const n=dmKind(m); if(!spiritOk(n)) return false;
  const k=spiritKey(n,m.rankI|0); S.spirits=S.spirits||{}; S.spirits[k]=(S.spirits[k]||0)+1; e.sp=1; tally('dmAncSp'); return true;
}
const dmRestKey=e=>e&&spiritKey(e.kind,e.rk|0);
function dmRestWhy(e){ if(!dmOn()||!e||!e.sp) return 'No spirit of its own.'; if(e.lr) return 'Already laid to rest.'; if(S.mode!=='town') return 'In town only.'; if(!spiritHave(dmRestKey(e))) return 'Its spirit is no longer in the Spirit Ledger.'; return ''; }
function dmRest(i){   // the Memorial: lay an ancestor to rest (its spirit for a free headstone tier, a double ancestor, less corruption)
  const e=(S.memorial||[])[i]; if(dmRestWhy(e)) return false; const k=dmRestKey(e); S.spirits[k]--; if(S.spirits[k]<=0) delete S.spirits[k];
  e.lr=1; e.hs=Math.min(HEAD_TOP,(e.hs|0)+1); tally('dmRest');
  if(typeof lineAdd==='function') lineAdd({nick:e.nick,kind:e.kind,name:e.name,stage:e.st,traits:e.tr.slice(),kills:e.kl|0},true);
  if(typeof corrAdd==='function'&&typeof corr==='function'&&corr()>0) corrAdd(-DM_REST_CORR,'an ancestor laid to rest'); syncArmy(); sfx('carve'); return true;
}
const dmRestBtn=(e,i)=>e&&e.sp&&!e.lr&&dmOn()&&S.mode==='town'?(w=>'<button class="btn small" data-a="dmrest" data-k="'+i+'"'+(w?' disabled title="'+w+'"':'')+'>Lay to rest</button>')(dmRestWhy(e)):'';
// ----- a fall teaches
function dmFall(r,rec){   // the hero's fall (after lostRecord): the bestiary, research, the Choir, the death milestones
  if(!dmOn()||!r) return; const fb=r.felled||r.blow||{}, by=fb.n?(r.enemies||[]).find(e=>e.name===fb.n):null, s=dmSt();
  if(by){ const kn=by.base||by.name; if(kn&&!by.boss&&typeof studyFoe==='function'){ studyFoe(kn,DM_STUDY-1); tally('dmStudy'); }
    if(by.boss&&fb.mv){ s.bm=Array.isArray(s.bm)?s.bm:[]; if(!s.bm.includes(fb.mv)){ s.bm=s.bm.concat([fb.mv]).slice(-DM_BM_MAX); if(typeof rsGain==='function'&&rsGain(DM_RP,'a fall')) notify('You know how it ends now: +'+DM_RP+' research points.','ok'); tally('dmBossRP'); } } }
  if(r.lostN&&s.cd!==S.day&&typeof deed==='function'){ s.cd=S.day; deed('choir',DM_CHOIR); }
  const d=(S.ti&&S.ti.deaths)|0; for(const k of DM_MILES) if(d>=k&&(s.ms|0)<k){ s.ms=k; dmMile(k); }
  if(rec&&Array.isArray(rec.turns)&&rec.turns.length>DM_TJ){ const cut=rec.turns.length-DM_TJ; rec.turns=rec.turns.slice(-DM_TJ); rec.cut=cut; const t0=rec.turns[0][0]; for(const t in rec.hp) if(+t<t0) delete rec.hp[t]; }
}
function dmMile(k){   // the Ledger counts its own: the oldest bare headstone gains a tier
  const M=S.memorial||[]; for(let i=M.length-1;i>=0;i--) if(!M[i].hs){ M[i].hs=1; tally('dmMile'); notify('The Ledger counts its own: '+k+' falls. A headstone is carved over '+M[i].nick+'.','story'); syncArmy(); return; }
}
// ----- save
function dmFix(g){   // normalizeSave
  if(!('dm' in g)) return; const o=g.dm; if(!o||typeof o!=='object'||Array.isArray(o)){ delete g.dm; return; } const x={};
  if(Array.isArray(o.bm)){ const L=o.bm.filter(v=>typeof v==='string'&&v).slice(-DM_BM_MAX); if(L.length) x.bm=L; }
  for(const k of ['cd','ms']) if(typeof o[k]==='number'&&isFinite(o[k])&&o[k]>0) x[k]=Math.floor(o[k]); g.dm=keepOrder(o,x);
}
// ----- the Ledger of the Dead: one row per kind
function dmKinds(){
  const K={}, row=k=>K[k]||(K[k]={k,line:0,hs:0,names:0,sp:0,falls:0,kills:0});
  for(const e of S.memorial||[]){ const r=row(e.kind); r.names++; r.hs+=e.hs|0; }
  if(S.lines&&typeof S.lines==='object') for(const k in S.lines) if(typeof lineN==='function'&&lineN(k)) row(k).line=lineN(k);
  if(S.spirits) for(const k in S.spirits){ const p=spiritParse(k); if(p&&K[p.n]) K[p.n].sp+=S.spirits[k]|0; }
  for(const d of Array.isArray(S.deaths)?S.deaths:[]) if(K[d.by]) K[d.by].falls++;
  for(const k in K) K[k].kills=(S.kills&&S.kills[k])|0;
  return Object.values(K).sort((a,b)=>(b.line+b.names)-(a.line+a.names)||a.k.localeCompare(b.k));
}
function dmLedgerHTML(){   // the Memorial page: every memory of a kind in one row
  if(!DEAD_ON) return ''; const L=dmKinds(); if(!L.length) return '';
  return '<p class="group-h">The Ledger of the Dead, by kind</p><div class="mem-kinds">'+L.slice(0,ui.memAll?L.length:12).map(r=>'<div class="u-sub mem-kind"><b>'+r.k+'</b> &middot; '
    +['<span>Line '+r.line+'</span>','<span>Names '+r.names+'</span>','<span>Headstone tiers '+r.hs+'</span>','<span>Spirits '+r.sp+'</span>','<span>Your falls to it '+r.falls+'</span>','<span>Studied '+Math.min(r.kills,KNOW_AT)+'/'+KNOW_AT+'</span>'].join(' &middot; ')+'</div>').join('')+'</div>';
}
function dmCxHTML(){
  return '<p class="group-h">The dead remember</p>'+cxList([
    cxRow('Your own spirits','A minion of Elder or older that falls leaves a spirit of its kind in the Spirit Ledger.'),
    cxRow('Laying to rest','<span>At the Memorial, lay an ancestor to rest with its spirit: a free headstone tier and an ancestor counting double in its line.</span> <span>Corruption -'+DM_REST_CORR+'.</span>'),
    cxRow('A fall teaches','<span>The kind that dealt the blow gains '+DM_STUDY+' kills\' worth of study.</span> <span>The first fall to each boss move pays '+DM_RP+' research points.</span> <span>A fall shared with a minion is a deed for the Choir, once a day.</span>'),
    cxRow('The Ledger counts its own','At 10, 25 and 50 falls, the oldest name with no headstone gets one.')]);
}
