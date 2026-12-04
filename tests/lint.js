// Lint: finds line comments whose text looks like code. Much of the game is long one-line statements; a "// note" dropped
// into the middle of one silently comments out everything after it on that line (it happened twice). Run by run-tests.js.
//   node tests/lint.js           lint src/*.js (control characters: every src file), report file:line; exit code 1 if anything looks swallowed
//   node tests/lint.js [file]    lint the <script> part of one HTML file (e.g. a tuned copy of index.html)
const fs=require('fs'), path=require('path');
function commentAt(line){   // index of a // that starts a comment, skipping strings, template literals and regex literals (roughly)
  let q=null;
  for(let i=0;i<line.length;i++){ const c=line[i];
    if(q){ if(c==='\\'){ i++; continue; } if(c===q) q=null; continue; }
    if(c==='"'||c==="'"||c==='`'){ q=c; continue; }
    if(c==='/'&&line[i+1]==='/') return i;
    if(c==='/'&&line[i+1]!=='*'){ const prev=line.slice(0,i).trimEnd().slice(-1); if(!prev||'(,=:[!&|?{};+-*%<>~^'.includes(prev)){ let j=i+1; for(;j<line.length;j++){ if(line[j]==='\\'){ j++; continue; } if(line[j]==='[') { while(j<line.length&&line[j]!==']') j++; continue; } if(line[j]==='/') break; } i=j; continue; } }
  }
  return -1;
}
// text: the file's text; name: shown before each line number; codeFrom: line index where JavaScript starts (0 for a .js file)
function lintText(text,name,codeFrom){
  const hits=[], all=text.split('\n');
  all.forEach((l,n)=>{ if(n<codeFrom) return; const i=commentAt(l); if(i<0) return; const c=l.slice(i+2);
    if(/;\s*[A-Za-z_$][\w$.\[\]'"]*\s*(=(?!=)|\()/.test(c)&&/[;})]\s*$/.test(c.trim())) hits.push(name+':'+(n+1)+': '+c.trim().slice(0,120)); });
  // Stray control characters (a backslash-b written through a script once became a real backspace and silently broke a regex).
  all.forEach((l,n)=>{ const m=l.match(/[\x00-\x08\x0b\x0c\x0e-\x1f\u0080-\u009f]/);   /* C1 too: a mangled arrow once showed as "A" with a box (style.css) */ if(m) hits.push(name+':'+(n+1)+': control character U+'+m[0].charCodeAt(0).toString(16).padStart(4,'0')+' near "'+l.slice(Math.max(0,m.index-30),m.index).trim()+'"'); });
  return hits;
}
// R37: every "not built" line in an As-built section of rounds R0-R30 says what became of it (built, moved or dropped in R3x/R4x)
function asBuilt(){
  const dir=path.join(__dirname,'..','docs','design','rounds'), out=[]; if(!fs.existsSync(dir)) return out;
  for(const f of fs.readdirSync(dir).sort()){ const m=f.match(/^R(\d+)-.*\.md$/); if(!m||+m[1]>30) continue;
    const L=fs.readFileSync(path.join(dir,f),'utf8').split('\n'); let on=false;
    L.forEach((l,n)=>{ if(/^## As built/.test(l)) on=true; else if(/^## /.test(l)) on=false;
      if(on&&/not built/i.test(l)&&!/\bR(3[1-9]|4\d)\b/.test(L.slice(n,n+3).join(' '))) out.push('docs/design/rounds/'+f+':'+(n+1)+': a "not built" line with no R37 decision'); }); }
  return out;
}
const arg=require.main===module&&process.argv[2];
let hits;
if(arg){ const html=fs.readFileSync(arg,'utf8'); hits=lintText(html,path.basename(arg),html.slice(0,html.indexOf('<script>')).split('\n').length-1); }
else { const src=path.join(__dirname,'..','src'); hits=[].concat(...fs.readdirSync(src).sort().map(f=>lintText(fs.readFileSync(path.join(src,f),'utf8'),'src/'+f,f.endsWith('.js')?0:Infinity)));
  hits=hits.concat(asBuilt()); }
if(require.main===module){ console.log(hits.length?hits.length+' problem(s): line comments that look like swallowed code, or control characters:':'lint: no swallowed code, every cut answered'); hits.forEach(h=>console.log('  '+h)); process.exit(hits.length?1:0); }
module.exports=hits;
