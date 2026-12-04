// ===== R35: a minion's story, one record from raising to the Memorial =====
// m.sty = [[day, code, a, b], ...] at most ST_MAX entries (the text is built when shown, stLine, never stored); m.styN = entries
// folded away; m.styC = {cr, sg, pw} milestone counts; m.kl = {g, pit, cr, sg, ex} kills by where they were taken (m.kills stays
// the total). A headstone keeps the last ST_HEAD entries (e.st5) and the line's count (e.ln). Old minions have no m.sty: the
// card says they were raised before the Ledger kept stories. Bloodlines get six readers (garden, Pit, crypt, apprentices,
// nemeses, the raise card), and kills count from the crypt, the Pit and expeditions too.
let STORY_ON=true;   // the bots' off-switch ("off":["story"]): no record, no kills outside the army's fights, no line links
const ST_MAX=24, ST_HEAD=5, ST_ORIGIN=['rs','ru','rg','rv','rp','rr'], ST_KEEP=ST_ORIGIN.concat(['nm','ev','fl','rt','old']),
  ST_KL=['g','pit','cr','sg','ex'], ST_KL_NAME={g:'gates',pit:'the Pit',cr:'the crypt',sg:'sieges',ex:'expeditions'},
  ST_PIT_KILL=.5, ST_EXP_KILLS=3, ST_LINE_GARDEN=3, ST_LINE_PIT=5, ST_LINE_PIT_K=.5, ST_LINE_CRYPT=.05, ST_LINE_APPR=5, ST_LINE_APPR_LOY=10,
  ST_PIT_TR=['stalwart','venom','berserk','mending'], ST_FERT={meal:'bone meal',salt:'grave salt',blood:'blood soil',moon:'moonlit water'};
const stMile=n=>n===1||n===5||(n>0&&n%10===0);   // the 1st, 5th, 10th and every 10th after
const stOrd=n=>n===1?'1st':n+'th';
function stPlace(p){
  if(p==='cr') return 'your crypt'; if(p==='ws') return 'the Workshop'; if(p==='tw') return 'the Hell Tower'; if(p==='rf') return 'the Rift'; if(p==='pit') return 'the Bone Pit'; if(p==='sg') return 'the siege';
  if(typeof p==='number'&&DUNGEONS[p]) return 'the '+DUNGEONS[p].name; if(typeof p==='string'&&VALLEY_NODES[p]) return VALLEY_NODES[p].name; return 'the valley';
}
const stCd=b=>b&&CORPSE_CONDS[b]?', its body '+CORPSE_CONDS[b].name.toLowerCase():'';
const ST_CODES={
  rs:(a,b)=>a==='cr'?'Rose in your crypt from a fallen raider':a==='ws'?'Built in the Workshop':'Raised in '+stPlace(a)+stCd(b),
  ru:a=>'Raised Undone in '+stPlace(a),
  rg:a=>'Grown in the grave garden'+(ST_FERT[a]?' ('+ST_FERT[a]+')':''),
  rv:(a,b)=>'Taken from '+stPlace(a)+stCd(b),
  rp:a=>'Bought from the Pit: once '+a+'\'s fighter',
  rr:a=>'Reclaimed from '+(a||'the rival')+'\'s book',
  ev:a=>'Became '+((STAGES[a]||'').trim()||'Greater'),
  mk:a=>'Took the '+(MARK[a]?MARK[a].name:a)+' mark',
  fu:a=>'Fused with '+a,
  gr:a=>'Grafted with '+withArticle(String(a)),
  bd:a=>'Bonded with '+a,
  ch:a=>'Wore '+withArticle(KITS[a]?KITS[a].name:String(a))+' charm',
  nm:a=>'Its name was written in the Ledger ('+a+' kills)',
  pw:a=>'Won its first bout in the Pit, against '+a,
  pr:a=>'Climbed to the '+a+' rank of the Pit',
  pt:a=>'Won the tournament of day '+a,
  cr:(a,b)=>'Held your crypt against '+(CR_BAND[b]?CR_BAND[b].name.toLowerCase():'raiders')+' ('+stOrd(a)+' night)',
  ex:a=>'Came home from an expedition to '+stPlace(a),
  nb:a=>'Downed by '+a+', who took a name from it',
  na:a=>'Avenged its kin on '+a,
  sg:(a,b)=>'Held the walls at tier '+(b||1)+' ('+stOrd(a)+' siege)',
  cp:a=>'Its '+String(CONS_SLOT_NAME[a]||a).toLowerCase()+' was replaced',
  rt:()=>'Retired to the Charnel Yard',
  fl:(a,b)=>'Fell'+(b!=null&&b!==''?' in '+stPlace(b):'')+(a?' to '+a:''),
  old:()=>'Raised before the Ledger kept stories'
};
function stLine(e){ const f=Array.isArray(e)&&ST_CODES[e[1]]; if(!f) return ''; try{ return f(e[2],e[3]); }catch(x){ return ''; } }
// ----- writing
function stAdd(m,code,a,b){
  if(!STORY_ON||!m||m.thrall||m.knight||m.uid==null||!ST_CODES[code]) return false;
  const L=m.sty=Array.isArray(m.sty)?m.sty:[], e=[S.day,code]; if(a!=null) e.push(a); if(b!=null){ if(a==null) e.push(''); e.push(b); } L.push(e);
  while(L.length>ST_MAX){ const i=L.findIndex(x=>!ST_KEEP.includes(x[1])); if(i<0) break; L.splice(i,1); m.styN=(m.styN|0)+1; }   // the origin and the big moments stay
  return true;
}
function stMilestone(m,code,b){ if(!STORY_ON||!m||m.thrall||m.uid==null) return; const C=m.styC=m.styC&&typeof m.styC==='object'?m.styC:{}; C[code]=(C[code]|0)+1; if(stMile(C[code])) stAdd(m,code,C[code],b); }
let ST_FROM=null;   // siteRaise: the node a dug body came from
function stRaise(m,c,r){   // tryRaise: where it came from
  if(!STORY_ON||!m||!c) return;
  if(typeof GARDEN_RISE!=='undefined'&&GARDEN_RISE){ stAdd(m,'rg',GARDEN_RISE.f||undefined); if(GARDEN_RISE.g) stAdd(m,'gr',GARDEN_RISE.g); return; }
  if(ST_FROM){ stAdd(m,'rv',ST_FROM,c.cd||undefined); return; }
  if(c.recl){ stAdd(m,'rr',(S.rival&&S.rival.name)||undefined); return; }
  const p=!r?undefined:r.tw?'tw':r.rift?'rf':r.siege?'sg':r.di;
  if(c.cd==='undone') stAdd(m,'ru',p); else stAdd(m,'rs',p,c.cd||undefined);
}
function stDown(e,tg){ const r=S.run; if(!STORY_ON||!r||!tg||tg.uid==null||!e) return; (r.dby=r.dby||{})[tg.uid]=e.name; }   // act: who downed it, for its headstone
const stAtPlace=at=>!at?undefined:at.raid!=null?at.raid:at.f?'tw':at.rd?'rf':at.g!=null?at.g:undefined;
function stMem(m,e,at){   // memorialize: the fall (or the retirement), then the headstone's copy
  if(!STORY_ON||!m||!e) return; const r=S.run;
  if(at&&at.ret) stAdd(m,'rt'); else stAdd(m,'fl',(r&&r.dby&&r.dby[m.uid])||undefined,stAtPlace(at));
  if(Array.isArray(m.sty)&&m.sty.length) e.st5=m.sty.slice(-ST_HEAD).map(x=>x.slice());
  const n=lineN(lineKind(m)); if(n) e.ln=n;
  if(r&&!(at&&at.ret)&&S.mode!=='town') r.stF=(r.stF||[]).concat([m.nick]).slice(-10);
}
// ----- kills from everywhere
function stKl(m,src,n){ if(!STORY_ON||!m||!(n>0)||!ST_KL.includes(src)) return; const k=m.kl=m.kl&&typeof m.kl==='object'?m.kl:{}; k[src]=(k[src]|0)+n; tally('stK_'+src,n); }
function stKill(m,src,n){   // kills outside the army's fights: the crypt, the Pit, expeditions
  if(!STORY_ON||!m||m.thrall||m.uid==null||!(n>0)) return; m.kills=(m.kills||0)+n; stKl(m,src,n); tally('mKills',n); nameCheck(m);
}
const stKlSum=m=>m&&m.kl?ST_KL.reduce((a,k)=>a+(m.kl[k]|0),0):0;
const stMins=()=>S.army.concat(S.reserve||[],S.waiting||[],...(S.raids||[]).map(x=>x.units||[]),...(typeof apprL==='function'?apprL():[]).map(a=>a.army||[]));
const stFind=uid=>stMins().find(m=>m&&m.uid===uid)||null;
// ----- the writers' hooks
function stPitAfter(o,res,uids){   // pitFight: half the kills, the first win, a rank, the tournament
  if(!STORY_ON||!res) return; const ks={}, mine=res.mine||[], foeN=new Set((res.foes||[]).map(u=>u.n)); let last=null;
  for(const x of res.log||[]){ if(x[2]==='hits'||x[2]==='crits') last=x; else if(x[2]==='falls'&&last&&last[3]===x[1]&&foeN.has(x[1])) ks[last[1]]=(ks[last[1]]|0)+1; }
  const P=pitSt(), champ=o.k==='nem'?((spkPitNems()[o.j]||{}).name||''):PIT_CHAMPS[o.i]?PIT_CHAMPS[o.i][0]:'';
  for(const u of mine){ const m=u.uid!=null?stFind(u.uid):null; if(!m||!uids.includes(m.uid)) continue; const n=ks[u.n]|0; if(n) stKill(m,'pit',Math.round(n*ST_PIT_KILL));
    if(!res.won) continue; const C=m.styC=m.styC&&typeof m.styC==='object'?m.styC:{};
    if(!C.pw&&champ){ C.pw=1; stAdd(m,'pw',champ); }
    if(o.k==='ladder'&&(o.i%6===5||o.i===PIT_CHAMPS.length-1)) stAdd(m,'pr',PIT_RANKS[pitRankOf(o.i)]);
    if(o.k==='tour'&&P.tour&&P.tour.won) stAdd(m,'pt',S.day); }
}
function stCryptNight(res,rooms,band){   // cryptNight: each post's kills, and a repelled raid for everyone posted
  if(!STORY_ON||!res) return; for(const k in res.ks||{}){ const m=stFind(+k); if(m) stKill(m,'cr',res.ks[k]); }
  if(res.won) for(const R of rooms) for(const p of R.posts){ const m=stFind(p.uid); if(m) stMilestone(m,'cr',band); }
}
function stSiegeHeld(){ if(!STORY_ON) return; const t=runTier(); for(const m of S.army) if(!m.thrall) stMilestone(m,'sg',t); }   // siegeWon
function stExpHome(x){   // expHome: the squad shares its kills and comes home
  if(!STORY_ON||!x||!Array.isArray(x.units)||!x.units.length) return; const k=Math.floor((x.won|0)*ST_EXP_KILLS/x.units.length), di=x.t?tDi(x.t):undefined;
  for(const m of x.units){ if(k) stKill(m,'ex',k); stAdd(m,'ex',di); }
}
function stNemBorn(n,vs){   // nemMake: each victim's story names it, on the living card or the newest headstone
  if(!STORY_ON||!n) return; for(const v of vs||[]){ const m=stMins().find(x=>x&&x.nick===v.n); if(m){ stAdd(m,'nb',n.name); continue; }
    const e=(S.memorial||[]).find(x=>x.nick===v.n&&x.day===S.day); if(e&&Array.isArray(e.st5)){ e.st5=e.st5.concat([[S.day,'nb',n.name]]).slice(-ST_HEAD); } }
}
function stAvenged(n,by){   // nemSlain: the blow's story, and each victim's line counts it twice
  if(!STORY_ON||!n) return; if(by&&by.uid!=null&&by.id!=='p') stAdd(by,'na',n.name);
  if(!LINES_ON||!S.lines) return; for(const v of n.v||[]){ const h=(S.memorial||[]).find(x=>x.nick===v.n); if(!h) continue; const L=S.lines[h.kind]; if(!Array.isArray(L)) continue;
    const a=L.find(x=>x.n===v.n&&!x.dbl); if(!a) continue; a.dbl=1; while(L.reduce((s,x)=>s+(x.dbl?2:1),0)>LINE_CAP&&L.length>1){ const i=L.findIndex(x=>!x.dbl); L.splice(i<0?0:i,1); } tally('stLineAvenged'); }
}
// ----- bloodlines feed back
const stLineOn=()=>STORY_ON&&LINES_ON;
const stGardenDay=p=>stLineOn()&&p&&p.c&&lineN(p.c.base||p.c.name)>=ST_LINE_GARDEN?1:0;   // gGrowth: a strong line ripens a day sooner
function stPitTr(u,m){   // pitMine: a fighter of a line of 5 starts with its line's best Pit trait, at half strength
  if(!stLineOn()||!u||u.tr||!m) return u; const k=lineKind(m); if(lineN(k)<ST_LINE_PIT) return u;
  const t=lineOf(k).map(x=>x.t).filter(t=>ST_PIT_TR.includes(t)).pop(); if(t){ u.tr=t; u.trK=ST_LINE_PIT_K; } return u;
}
function stFamK(posts,m){ if(!stLineOn()||!m) return 1; const k=lineKind(m); if(!lineN(k)) return 1; const n=posts.filter(x=>lineKind(x)===k).length; return 1+ST_LINE_CRYPT*Math.max(0,n-1); }   // crSim: a family guards its tomb
function stApprGive(a,m){ if(!stLineOn()||!a||!m||a.lnG||lineN(lineKind(m))<ST_LINE_APPR) return; a.lnG=1; apprLoy(a,ST_LINE_APPR_LOY); tally('stApprLine'); }   // apprGive: once per apprentice
function lineBest(k){ const L=lineOf(k); if(!L.length) return null; return L.slice().sort((a,b)=>(b.st|0)-(a.st|0)||(b.kl|0)-(a.kl|0))[0]; }
function lineBestTxt(k){ const b=stLineOn()?lineBest(k):null; return b?'best ancestor '+cleanText(b.n)+(b.t&&TRAITS[b.t]?' ('+TRAITS[b.t].name+')':''):''; }
// ----- the save
const stVal=v=>typeof v==='number'&&isFinite(v)?v:cleanText(String(v==null?'':v)).slice(0,40);
function stEntries(L,max){ return (Array.isArray(L)?L:[]).filter(e=>Array.isArray(e)&&e.length>=2&&ST_CODES[e[1]]).slice(-max).map(e=>[Math.max(0,Math.floor(+e[0]||0)),e[1]].concat(e.slice(2,4).map(stVal))); }
function stFixM(m){   // armyFix, for every minion: only what is there
  if(!m||typeof m!=='object') return;
  if('sty' in m){ const L=stEntries(m.sty,ST_MAX); if(L.length) m.sty=L; else delete m.sty; }
  if('styN' in m){ const n=Math.floor(+m.styN||0); if(n>0) m.styN=n; else delete m.styN; }
  if('styC' in m){ const o={}; if(m.styC&&typeof m.styC==='object') for(const k of Object.keys(m.styC)) if(['cr','sg','pw'].includes(k)){ const v=Math.floor(+m.styC[k]||0); if(v>0) o[k]=v; } if(Object.keys(o).length) m.styC=o; else delete m.styC; }
  if('kl' in m){ const o={}; let s=0; if(m.kl&&typeof m.kl==='object') for(const k of Object.keys(m.kl)) if(ST_KL.includes(k)){ const v=Math.floor(+m.kl[k]||0); if(v>0){ o[k]=v; s+=v; } }
    if(s){ m.kl=o; if(!((m.kills|0)>=s)) m.kills=s; } else delete m.kl; }
}
function stFixMem(x,o){ if(x.st5!=null){ const L=stEntries(x.st5,ST_HEAD); if(L.length) o.st5=L; } if(x.ln!=null){ const n=Math.floor(+x.ln||0); if(n>0) o.ln=Math.min(LINE_CAP,n); } }   // memorialFix
// ----- the page
function stStoryHTML(m){   // the minion card's Story tab
  if(!STORY_ON) return '<div class="m-det st-off"><p class="u-sub">The Ledger keeps no stories in this game.</p></div>';
  const L=Array.isArray(m.sty)?m.sty:[], k=lineKind(m), n=lineN(k);
  const rows=(L.length?L:[[0,'old']]).map(e=>'<li><span class="dim">'+(e[0]?'Day '+e[0]:'')+'</span> '+stLine(e)+'</li>').join('');
  const kl=m.kl||{}, parts=ST_KL.filter(s=>kl[s]>0).map(s=>ST_KL_NAME[s]+' '+kl[s]), rest=(m.kills|0)-stKlSum(m);
  const C=m.styC||{};
  return '<div class="m-det st-story"><ol class="st-list">'+(m.styN?'<li class="dim">and '+m.styN+' more, folded away</li>':'')+rows+'</ol>'
   +'<div><b>Kills</b><span>'+(m.kills|0)+(parts.length?': '+parts.join(', ')+(rest>0?', before the Ledger counted '+rest:''):'')+'</span></div>'
   +(n?'<div><b>Line</b><span>'+lineTxt(k)+'; ancestors '+lineOf(k).map(x=>cleanText(x.n)+(x.dbl?' (twice)':'')).join(', ')+'</span></div>':'')
   +(C.cr?'<div><b>The crypt</b><span>Held its post through '+C.cr+' raid'+(C.cr>1?'s':'')+'</span></div>':'')+(C.sg?'<div><b>The walls</b><span>Held '+C.sg+' siege'+(C.sg>1?'s':'')+'</span></div>':'')+'</div>';
}
function stShapeHTML(m){   // the Shaping view: where each feature came from and what can still change it
  const L=Array.isArray(m.sty)?m.sty:[], from=c=>L.find(e=>e[1]===c), row=(a,b,c)=>'<div><b>'+a+'</b><span>'+b+(c?' <span class="dim">&middot; '+c+'</span>':'')+'</span></div>';
  const tr=(m.traits||[]).filter(t=>TRAITS[t]), comp=tr.filter(t=>COMPOUND[t]), plain=tr.filter(t=>!COMPOUND[t]), k=lineKind(m), n=lineN(k);
  const gr=from('gr'), origin=L.find(e=>ST_ORIGIN.includes(e[1]));
  const tSrc=(t,i)=>t==='commander'?'its evolution':m.graft&&i===0&&gr?'its graft':i===0?(origin?stLine(origin).replace(/^\w/,c=>c.toLowerCase()):'its raising'):'evolution or fusion';
  let h='<div class="m-det st-shape">';
  h+=row('Traits',plain.map((t,i)=>{ const w=tSrc(t,i); return TRAITS[t].name+' ('+(/^(taken|raised|rose|built|grown|bought|reclaimed) /.test(w)?w:'from '+w)+')'; }).join(', ')||'none',[PIT_ON&&pitOpen()?'Pit reroll ('+PIT_REROLL+' tokens)':'','fusion can add'].filter(Boolean).join(', '));
  if(comp.length) h+=row('Compound',comp.map(t=>TRAITS[t].name).join(', '),'the Fever Pit, fusion');
  h+=row('Mark',(m.marks||[]).map(x=>MARK[x]?MARK[x].name:x).join(', ')||(markPend(m)?'a choice waits on the Army page':'none yet'),(m.marks||[]).length?'fixed':'at Elder and Eternal');
  h+=row('Specialization',m.spec&&SPECS[m.spec]?SPECS[m.spec].name:'none',m.spec?'fixed':'at Elder');
  h+=row('Charm',m.charm&&KITS[m.charm.k]?KITS[m.charm.k].name:'none','the charm workbench');
  if((m.stage||0)>=MA_AT&&ACTIVES[m.role]) h+=row('Active',ACTIVES[m.role].name,'from its role');
  if(m.cons) h+=row('Construct',Object.keys(m.cons).filter(s=>CONS_SLOT_NAME[s]).map(s=>CONS_SLOT_NAME[s]).join(', '),'the Workshop');
  if(m.graft) h+=row('Graft',m.graft,'the grave garden');
  h+=row('Line',n?lineTxt(k)+(m.lin?' (it rose from a line of '+m.lin+')':''):'none yet',n?'grows as its kind falls as Elders':'');
  return h+'</div>';
}
function stHeadHTML(e){ if(!e||!Array.isArray(e.st5)||!e.st5.length) return ''; return '<div class="u-sub mem-st">'+e.st5.map(x=>stLine(x)).filter(Boolean).join(' &middot; ')+'</div>'+(e.ln?'<div class="u-sub mem-ln">Line of '+e.ln+'</div>':''); }   // memorialHTML
function stFellHTML(r){   // defeatHTML: each fallen minion's last two entries
  if(!STORY_ON||!r||!Array.isArray(r.stF)||!r.stF.length) return ''; const M=S.memorial||[];
  const rows=r.stF.map(nk=>{ const e=M.find(x=>x.nick===nk); if(!e) return ''; return '<li><b>'+cleanText(nk)+'</b>: '+(e.st5||[]).slice(-2).map(stLine).filter(Boolean).join('; ')+'</li>'; }).filter(Boolean);
  return rows.length?'<div class="st-fell"><p class="group-h">The fallen</p><ul>'+rows.join('')+'</ul></div>':'';
}
function stNameWhere(nm){ if(stMins().some(m=>m&&m.nick===nm)) return 'in your army'; return (S.memorial||[]).some(e=>e.nick===nm)?'on its headstone':''; }   // nameLinesHTML
function stCodexHTML(){   // the Codex's army page
  return '<p class="group-h">A minion\'s story</p>'+cxP('Every minion keeps a story from the day it rose: where it came from, what it became, its bouts, its nights in the crypt, its sieges, and how it fell. The card\'s Story view shows it, the Shaping view says where each trait, mark and charm came from and what can still change it, and a headstone keeps the last '+ST_HEAD+' entries.')
   +cxP('Kills count wherever they are taken: gates, sieges, the crypt, expeditions (shared by the squad) and the Pit (at half). At '+NAME_AT+' a name is written in the Ledger, a crypt guard\'s too.')
   +'<p class="group-h">What a bloodline gives</p>'+cxList([cxRow('The grave garden','A body of a kind whose line is '+ST_LINE_GARDEN+'+ ripens a day sooner.'),cxRow('The Pit','A fighter of a line of '+ST_LINE_PIT+'+ starts each bout with its line\'s best trait at half strength.'),
     cxRow('The crypt','Posts of the same kind in one room fight '+Math.round(ST_LINE_CRYPT*100)+'% harder for each kin past the first.'),cxRow('Apprentices','An apprentice given a minion of a line of '+ST_LINE_APPR+'+ grows more loyal (+'+ST_LINE_APPR_LOY+', once).'),
     cxRow('Nemeses','Avenging a nemesis makes each of its victims count twice in their line.'),cxRow('Raising','The raise card shows each body\'s line and its best ancestor.')]);
}
