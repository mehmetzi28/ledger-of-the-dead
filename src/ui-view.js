function trCore(t){ const nums=[]; const key=t.replace(/\d+(?:[.,]\d+)?/g,m=>{ nums.push(m); return '#'; }); let v=TR_DICT.get(key), low=false;
  if(v==null&&/^[a-z]/.test(key)){ v=TR_DICT.get(key[0].toUpperCase()+key.slice(1)); low=v!=null; }   // "every kill restores # mana" after "Censer: "
  if(v==null) return null; v=trFill(key,v,nums); return low?v[0].toLocaleLowerCase('tr')+v.slice(1):v; }
// Turkish often puts a sentence's numbers in another order ("for 3 turns" comes first). A percent in the English ("20%") fills
// the Turkish table's next percent ("%#") and a bare number its next bare "#", so "deal 20% more for 3 turns" reads
// "3 tur boyunca %20 daha fazla" even when the table wrote the kinds in another order.
function trFill(key,v,nums){ const kk=[...key.matchAll(/#(%?)/g)].map(m=>m[1]?'p':'n'), vk=[...v.matchAll(/(%?)#/g)].map(m=>m[1]?'p':'n');
  if(kk.length!==vk.length||kk.join('')===vk.join('')){ let i=0; return v.replace(/#/g,()=>nums[i++]); }
  const q={p:[],n:[]}; kk.forEach((k,i)=>q[k].push(nums[i])); if(q.p.length!==vk.filter(k=>k==='p').length){ let i=0; return v.replace(/#/g,()=>nums[i++]); }
  let j=0; return v.replace(/#/g,()=>q[vk[j++]].shift()); }
const phoneW=()=>typeof innerWidth==='number'&&innerWidth<=600;   // R18: a phone-width window (the short battle log)
const TR_MEMO=new Map();   // R18: trText is a pure function of its text (the tables never change after load), so each text is worked out once
function trText(s){
  if(!s||!/[A-Za-z]/.test(s)) return s; const hit=TR_MEMO.get(s); if(hit!==undefined) return hit;
  const v=trSuffix(trText1(s)); if(TR_MEMO.size>20000) TR_MEMO.clear(); TR_MEMO.set(s,v); return v;
}
// Turkish case endings after a number follow how the number is read: "%20'si" (yirmi), "%30'u" (otuz), "%40'ı" (kırk), never one
// fixed "'i" from the table. The table writes the ending once; trSuffix re-forms it for the number in front of it.
const TR_NUM_W=['sıfır','bir','iki','üç','dört','beş','altı','yedi','sekiz','dokuz'], TR_TEN_W=['','on','yirmi','otuz','kırk','elli','altmış','yetmiş','seksen','doksan'];
function trNumWord(d){ const f=String(d).match(/[.,](\d+)$/), n=f?+f[1]:parseInt(String(d),10);   /* "12.5" is read "on iki virgül beş": its decimals are read last */
  if(!isFinite(n)) return null; if(n===0) return 'sıfır'; if(n%10) return TR_NUM_W[n%10]; if(n%100) return TR_TEN_W[(n%100)/10]; if(n%1000) return 'yüz'; if(n%1e6) return 'bin'; return 'milyon'; }
function trEnding(w,suf,pc){   // pc: after a percent the ending is possessive ("yüzde yirmisi"); after a bare number it is a plain case ("yirmiyi", "otuzda")
  const fam={'i':1,'si':1,'in':1,'nin':1,'ini':1,'sini':1,'ine':1,'sine':1,'inde':1,'sinde':1,'inden':1,'sinden':1,'iyle':1,'siyle':1,'e':1,'ye':1,'yi':1,'de':1,'den':1,'lik':1,'dir':1};
  let c=suf.replace(/[ıuü]/g,'i').replace(/a/g,'e').replace(/t(?=e)/g,'d').replace(/^d(?=ir$)/,'d'); if(c.startsWith('ti')) c='d'+c.slice(1); if(!fam[c]) return null;
  c=c.replace(/^s(?=i)/,'').replace(/^n(?=in$)/,'').replace(/^y(?=[ei]$)/,'');
  const vs=w.match(/[aeıioöuü]/g), lv=vs[vs.length-1], vowelEnd=/[aeıioöuü]$/.test(w), hard=/[çfhkpsştç]$/.test(w);
  const H={e:'i',i:'i',a:'ı',ı:'ı',o:'u',u:'u',ö:'ü',ü:'ü'}[lv], A=/[eiöü]/.test(lv)?'e':'a', D=hard?'t':'d';
  const poss=pc?(vowelEnd?'s'+H:H):(vowelEnd?'y'+H:H);   /* the possessive "-(s)I", or a plain accusative "-(y)I" */
  switch(c){ case 'i': return poss; case 'in': return vowelEnd?'n'+H+'n':H+'n';   /* the genitive reads the same either way */ case 'ini': return poss+'n'+H; case 'ine': return poss+'n'+A; case 'inde': return poss+'nd'+A; case 'inden': return poss+'nd'+A+'n';
    case 'iyle': return poss+'yl'+A; case 'e': return (vowelEnd?'y':'')+A; case 'de': return D+A; case 'den': return D+A+'n'; case 'lik': return 'l'+H+'k'; case 'dir': return D+H+'r'; }
  return null; }
function trSuffix(v){ return typeof v!=='string'||v.indexOf("'")<0?v:v.replace(/(%?)(?<![A-Za-z\d.,])(\d+(?:[.,]\d+)?)'([a-zçğıöşü]+)/g,(m,p,d,suf)=>{ const w=trNumWord(d), e=w&&trEnding(w,suf,!!p); return e?p+d+"'"+e:m; }); }
function trText1(s){
  const m=s.match(/^([\s·.,:;+\-−–“]*)([\s\S]*?)([\s·.,:;!?\-–”]*)$/), pre=m[1], core=m[2], post=m[3]; if(!core) return s;
  let v=trCore(core);
  if(v==null&&/\((vanguard|striker|mender|reaper)/.test(core)){ const r2=core.replace(/\((vanguard|striker|mender|reaper)(, gear-bearer)?\)/g,(x,a,b)=>'('+trCore(a)+(b?', '+trCore('gear-bearer'):'')+')'); if(r2!==core) v=r2; }   // creature lists: names stay, roles translate
  if(v==null) for(const [re,rep] of TR_RX){ const g=core.match(re); if(g&&typeof rep==='function'){ const r=rep(g); if(r!=null){ v=r; break; } continue; } if(g){ v=rep.replace(/\{t(\d)\}/g,(x,n)=>trText(g[+n]||'')).replace(/\$(\d)/g,(x,n)=>g[+n]||''); break; } }
  if(v==null){ const i=core.indexOf(': '); if(i>0&&i<40){ const b=core.slice(i+2); let tb=trCore(b); if(tb==null&&b.includes('. ')){ const t=trText(b); if(t!==b) tb=t; } if(tb!=null) v=trText(core.slice(0,i))+': '+tb; } }   // "Label: a sentence the table knows" (rank-3 upgrades): before the comma split cuts the sentence in two
  if(v==null&&core.includes('. ')){ const P=core.split('. '), out=[]; let changed=false;   // sentences: take the longest run of them the table knows, then the next
    for(let i=0;i<P.length;){ let hit=null, j=P.length; for(;j>i;j--){ hit=trCore(P.slice(i,j).join('. ')); if(hit!=null) break; }
      if(hit!=null){ out.push(hit); changed=true; i=j; } else { const t=trText(P[i]); if(t!==P[i]) changed=true; out.push(t); i++; } }
    if(changed) v=out.join('. '); }
  if(v==null) for(const sep of [' · ',', ',': ']){ if(!core.includes(sep)) continue; const parts=core.split(sep), out=parts.map(x=>trText(x)); if(out.some((x,i)=>x!==parts[i])){ v=out.join(sep); break; } }
  if(v==null){ const k=core.match(/^([+-]?\d+(?:[.,]\d+)*%?) (.+)$/);   /* "11,397 gold" too */ if(k){ const r=trCore('# '+k[2])||trCore(k[2]); if(r!=null) v=r.startsWith(k[1])?r:k[1]+' '+r; } }
  return v==null?s:pre+v+post;
}
function trDom(root){
  if(VIEW.lang!=='tr'||!root||typeof document.createTreeWalker!=='function') return;
  const w=document.createTreeWalker(root,4); let n; while((n=w.nextNode())){ const v=n.nodeValue; if(/[A-Za-z]/.test(v)){ const t=trText(v); if(t!==v) n.nodeValue=t; } }
  root.querySelectorAll('[title],[aria-label],[placeholder]').forEach(el=>{ for(const a of ['title','aria-label','placeholder']){ const v=el.getAttribute(a); if(v){ const t=trText(v); if(t!==v) el.setAttribute(a,t); } } });
}
function saveView(){ try{ localStorage.setItem('lotd-view',JSON.stringify(VIEW)); }catch(e){} }
function applyView(){ const c=document.body.classList; c.toggle('compact',VIEW.size===-1); c.toggle('ts1',VIEW.size===1); c.toggle('ts2',VIEW.size===2); c.toggle('ts3',VIEW.size===3); c.toggle('calm',VIEW.calm); c.toggle('hc',VIEW.hc); c.toggle('nobg',VIEW.nobg); c.toggle('lite',fxLight()); }
// ----- save files: the same text as a save code, as a download
function downloadSave(){
  try{ const code=exportCode(); if(!code) return false; const url=URL.createObjectURL(new Blob([code],{type:'text/plain'})), a=document.createElement('a');
    a.href=url; a.download='ledger-of-the-dead-day'+S.day+'-lv'+S.player.lvl+'.txt'; document.body.appendChild(a); a.click(); a.remove(); setTimeout(()=>URL.revokeObjectURL(url),2000); return true; }catch(e){ return false; }
}
function importText(txt){   // a save file holds a save code; plain JSON saves work too
  txt=String(txt||'').trim(); if(txt.indexOf(CODE_TAG)===0) return importCode(txt);
  try{ return adoptSave(JSON.parse(txt)); }catch(e){ return false; }
}

