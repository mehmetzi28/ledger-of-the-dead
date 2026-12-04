// The Codex lint, R37 PR B: keeps future cuts honest. Every constant a Codex page names exists, every Codex link opens a
// page, and the names of dropped features stay out of the Codex, the tips and the titles.
(function(){
const {test,ok,richState}=window.LOTD_T;
// R37 section 2.4's drops, the old R30 research nodes, and the R37 drops (Fold Sense). Not "The Long Name": an ultimate has it.
const CX_DROPPED=['Year length','Keep planting','Unheld walls','more robbers','Bone Reading','Rune Theory','Omenology','Foe Manuals','Fold Sense','out for the day for a downed','extra witch-hunter','Sigil presets'];
const cxAll=()=>CODEX.map(([k])=>[k,codexSection(k)]);
const textOf=h=>h.replace(/<[^>]+>/g,' ').replace(/&[a-z#0-9]+;/g,' ');
window.LOTD_CXLINT={CX_DROPPED,cxDead:(texts)=>{ const out=[]; for(const [k,t] of texts) for(const n of CX_DROPPED) if(t.toLowerCase().includes(n.toLowerCase())) out.push(k+': '+n); return out; }};
test('Codex lint: every constant a page names exists in the game',()=>{
  richState(); const miss=[];
  for(const [k,h] of cxAll()) for(const m of textOf(h).match(/\b[A-Z][A-Z0-9]*_[A-Z0-9_]+\b/g)||[]) if(typeof window[m]==='undefined'&&!(()=>{ try{ return eval('typeof '+m)!=='undefined'; }catch(e){ return false; } })()) miss.push(k+': '+m);
  ok(!miss.length,'missing: '+miss.join(', '));
});
test('Codex lint: every Codex link opens a page',()=>{
  richState(); const keys=new Set(CODEX.map(c=>c[0])), bad=[];
  for(const [k,h] of cxAll()) for(const m of h.matchAll(/data-a="cx(?:go)?" data-k="([^"]*)"/g)) if(!keys.has(m[1])) bad.push(k+' -> '+m[1]);
  ok(!bad.length,'dead links: '+bad.join(', '));
});
test('Codex lint: dropped features are named nowhere in the Codex, the tips or the titles, and a planted one is caught',()=>{
  richState(); const L=window.LOTD_CXLINT;
  const texts=cxAll().map(([k,h])=>[k,textOf(h)]).concat(TIPS.map(t=>['tip '+t.id,t.t+' '+t.m]),TITLES.map(t=>['title '+t.id,t.name+' '+(t.req||'')+' '+(t.d||'')]));
  const dead=L.cxDead(texts); ok(!dead.length,'dead names: '+dead.join(', '));
  ok(L.cxDead([['planted','Your Fold Sense shows the move.']]).length===1,'a planted dead name fails the lint');
});
})();
