// R40 PR B: the recurring bug hunt (the Dec 3 hunt, PR #65, as a tool). Run it at the end of every round.
//   node tools/hunt.js                      2,000 random clicks on each fixture save, at 1280 and 390 px, in English and Turkish
//   node tools/hunt.js --clicks 300 --seed 5 --out /tmp/hunt --shots no   (no screenshots: a report to commit)
//   node tools/hunt.js --saves day26 --widths 390 --langs tr               one save, one width, one language
// It builds index.html, loads the bot's saves from tests/fixtures/saves/ (made with
//   node tests/run-balance.js '{"saveAt":[26,101],"modes":["full"],"bots":1,"days":101}'),
// presses random buttons ([data-a], never the ones that wipe or swap the save), and after each press scans the page for
// "undefined", "NaN", "[object", English left in Turkish mode (beyond the names, which stay English) and console errors.
// It writes <out>/hunt-report.md: each finding once, with the presses that led to it and a screenshot at 1x.
// Exits 1 when it finds something. Needs Playwright (pre-installed in the cloud sessions).
const path=require('path'), fs=require('fs'), {execFileSync}=require('child_process');
let chromium; try{ ({chromium}=require('playwright')); }catch(e){ console.log('Playwright is not installed: nothing hunted.'); process.exit(0); }
const arg=(k,d)=>{ const i=process.argv.indexOf('--'+k); return i>0?process.argv[i+1]:d; };
const SHOTS=arg('shots','yes')!=='no', CLICKS=+arg('clicks',2000), SEED=+arg('seed',1), OUT=path.resolve(arg('out',path.join(__dirname,'..','hunt'))), ROOT=path.join(__dirname,'..');
const SAVES=path.join(ROOT,'tests','fixtures','saves'), WIDTHS=arg('widths','1280,390').split(',').map(Number), LANGS=arg('langs','en,tr').split(','), ONLY=arg('saves','');
const SKIP=['newgame','newgamego','slotload','slotdel','loadgo','loadfile','imp','dlsave','plogexp','plogclr','ngcode','codego','reset'];   // presses that wipe, swap or download the save
execFileSync('node',[path.join(ROOT,'tools','build.js')],{stdio:'ignore'});
fs.mkdirSync(OUT,{recursive:true});
const saves=fs.existsSync(SAVES)?fs.readdirSync(SAVES).filter(f=>/\.json$/.test(f)&&(!ONLY||ONLY.split(',').includes(f.replace('.json','')))).sort((a,b)=>parseInt(a.replace(/\D/g,''))-parseInt(b.replace(/\D/g,''))):[];
if(!saves.length){ console.log('No fixture saves in tests/fixtures/saves: make them with run-balance.js "saveAt" (see the top of this file).'); process.exit(1); }
// the page-side scan: returns the problems on the page now
function SCAN(){ const out=[], app=document.getElementById('app'); if(!app) return out;   // runs in the page
  const text=app.innerText||'';
  for(const w of ['undefined','NaN','[object']){ const i=text.indexOf(w); if(i>=0) out.push({k:w,t:text.slice(Math.max(0,i-60),i+40).replace(/\s+/g,' ')}); }
  for(const el of app.querySelectorAll('[title],[aria-label]')) for(const a of ['title','aria-label']){ const v=el.getAttribute(a); if(v&&/undefined|NaN|\[object/.test(v)) out.push({k:'attr',t:a+'="'+v.slice(0,100)+'"'}); }
  if(VIEW.lang!=='tr') return out;
  if(!window.__huntNames){ const L=[].concat(allNames(),DUNGEONS.map(D=>D.name),SECRET.map(B=>B.name),Object.values(ITEM).map(d=>d.name),typeof SET_NAMES!=='undefined'?SET_NAMES:[],typeof USET!=='undefined'?USET.map(U=>U.name):[],
      typeof MAP_IDS!=='undefined'?MAP_IDS.map(nodeName):[],Object.values(BOSS_ABIL).map(a=>a.name),typeof RIVAL_NAMES!=='undefined'?RIVAL_NAMES:[],(S.army||[]).concat(S.reserve||[]).map(m=>m.nick),(S.appr||[]).map(a=>a.n),(S.memorial||[]).map(m=>m.nick),S.player&&S.player.name?[S.player.name]:[]);
    window.__huntNames=[...new Set(L.filter(Boolean))].sort((a,b)=>b.length-a.length).map(n=>new RegExp('(?<!\\p{L})'+n.replace(/[.*+?^${}()|[\]\\]/g,'\\$&')+'(?!\\p{L})','gu')); }
  // English left in Turkish: a common English word, once the names (which stay English) and capitalised phrases are taken out
  const EN=/(?<!\p{L})(the|and|your|you|with|from|this|that|each|every|when|until|before|after|will|have|has|is|are|of|to|a|an|it|its|for|on|in|as|by|at|or|not|but)(?!\p{L})/iu,
    PROPER=/(?<!\p{L})(?:[Tt]he\s+)?\p{Lu}[\p{L}'’-]*(?:\s+(?:of\s+the\s+|of\s+|the\s+)?\p{Lu}[\p{L}'’-]*)*/gu, w=document.createTreeWalker(app,4); let n, seen=0;
  while((n=w.nextNode())&&seen<6){ let v=n.nodeValue; if(!/[A-Za-z]{3}/.test(v)) continue; const p=n.parentElement; if(p&&p.closest('input,textarea,script,style')) continue;
    v=v.replace(PROPER,' '); for(const re of window.__huntNames) v=v.replace(re,' ');
    if(EN.test(v)&&/[A-Za-z]{3}/.test(v)){ out.push({k:'english',t:n.nodeValue.trim().slice(0,120)}); seen++; } }
  return out; }
(async()=>{
  const b=await chromium.launch(), found=new Map(); let shot=0, total=0;
  for(const save of saves) for(const W of WIDTHS) for(const lang of LANGS){
    const page=await b.newPage({viewport:{width:W,height:W<600?800:900},deviceScaleFactor:1}), errs=[];
    page.on('pageerror',e=>errs.push('page error: '+e.message)); page.on('console',m=>{ if(m.type()==='error') errs.push('console: '+m.text()); });
    await page.goto('file://'+path.join(ROOT,'index.html')); await page.waitForTimeout(200);
    const json=fs.readFileSync(path.join(SAVES,save),'utf8');
    await page.evaluate(([j,lang])=>{ const g=normalizeSave(JSON.parse(j)); applyLoaded(g); ui.title=false; S.tips={off:1}; VIEW.lang=lang; VIEW.calm=true; render(); },[json,lang]);   // each page is a fresh browser profile: its saves go nowhere
    let seed=(SEED*2654435761+W*31+(lang==='tr'?7:0)+save.length)>>>0; const rnd=()=>{ seed=(seed+0x6D2B79F5)>>>0; let t=seed; t=Math.imul(t^t>>>15,t|1); t^=t+Math.imul(t^t>>>7,t|61); return ((t^t>>>14)>>>0)/4294967296; };
    const trail=[], where=save.replace('.json','')+' '+W+'px '+lang;
    for(let i=0;i<CLICKS;i++){
      const pick=await page.evaluate(([r,SKIP])=>{ const L=[...document.querySelectorAll('#app [data-a]')].filter(e=>!e.disabled&&!SKIP.includes(e.dataset.a)&&!(e.dataset.a==='view'&&/^lang/.test(e.dataset.k||''))&&e.tagName!=='INPUT'&&e.tagName!=='SELECT'&&e.getClientRects().length);
        if(!L.length) return null; const e=L[Math.floor(r*L.length)]; e.click(); return e.dataset.a+(e.dataset.k!=null?':'+e.dataset.k:'')+' ('+S.mode+(S.mode==='town'?' '+ui.tab:'')+')'; },[rnd(),SKIP]).catch(e=>'error: '+e.message);
      total++; trail.push(pick||'(nothing to press: Escape)'); if(trail.length>10) trail.shift();
      if(!pick){ await page.keyboard.press('Escape'); await page.evaluate(()=>{ if(S.mode==='defeat'||S.mode==='raise') try{ returnTown(); }catch(e){} render(); }); continue; }
      const probs=(await page.evaluate(SCAN).catch(e=>[{k:'scan',t:e.message}])).concat(errs.splice(0).map(t=>({k:'error',t})));
      for(const p of probs){ const key=p.k+'|'+p.t.replace(/\d+/g,'#'); if(found.has(key)) { found.get(key).n++; continue; }
        const f=SHOTS?'shot-'+(++shot)+'.png':''; if(f) await page.screenshot({path:path.join(OUT,f)}).catch(()=>{}); found.set(key,{k:p.k,t:p.t,where,step:i+1,trail:trail.slice(),f,n:1}); }
    }
    await page.close(); console.log(where+': '+CLICKS+' presses, '+found.size+' findings so far');
  }
  await b.close();
  const L=[...found.values()], md=['# Bug hunt','',total+' presses on '+saves.join(', ')+' at '+WIDTHS.join(' and ')+' px, in '+LANGS.join(' and ')+' (seed '+SEED+').','',
    L.length?L.length+' findings, each listed once:':'Nothing found.',''];
  L.forEach((x,i)=>md.push('## '+(i+1)+'. '+x.k+(x.n>1?' (seen '+x.n+' times)':''),'','`'+x.t.replace(/`/g,"'")+'`','','First on '+x.where+', press '+x.step+'. The presses before it:','',...x.trail.map(s=>'1. '+s),'',...(x.f?['!['+x.k+']('+x.f+')','']:[])));
  fs.writeFileSync(path.join(OUT,'hunt-report.md'),md.join('\n')); console.log('wrote '+path.join(OUT,'hunt-report.md')+': '+L.length+' findings'); process.exit(L.length?1:0);
})();
