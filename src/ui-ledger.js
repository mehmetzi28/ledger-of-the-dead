// R40: the Ledger home: the story, the Memorial, the Collection, the Records, History, the Bestiary and How to play (the Codex is ui-codex.js).
// R40: the open gate is the one picked (ui.besg), else the one holding the entry that is open, else the deepest gate met.
function besOpen(di,list,kn){ if(ui.besg!=null) return ui.besg===di; if(ui.bes&&list.some(e=>e.name===ui.bes)) return true; if(ui.bes&&DUNGEONS.some((D,i)=>D.mobs.some(m=>m[0]===ui.bes)||D.boss[0]===ui.bes||(SECRET[i]&&SECRET[i].name===ui.bes))) return false;
  const deep=DUNGEONS.map((D,i)=>i).filter(i=>DUNGEONS[i].mobs.some(m=>kn(m[0])>0)||kn(DUNGEONS[i].boss[0])>0).pop(); return di===(deep==null?0:deep); }
function bestiaryHTML(){
  const all=[]; DUNGEONS.forEach(D=>{ D.mobs.forEach(m=>all.push(m[0])); all.push(D.boss[0]); });
  const kn=n=>(S.kills&&S.kills[n])||0;
  const met=all.filter(n=>kn(n)>0).length, studied=all.filter(n=>kn(n)>=KNOW_AT).length;
  let h='<section class="win" aria-labelledby="h-bes"><h2 class="win-h" id="h-bes">Bestiary &amp; drop tables</h2>'
   +'<p class="lede">Entries stay hidden until you kill the creature. Defeat one '+KNOW_AT+' times to study it and reveal its drop table. Ordinary enemies drop something 28% of the time, elites 65% with a lean toward better tiers, and bosses roll twice. Percentages are the share of drops.</p>'
   +'<div class="tiers-line">Met '+met+'/'+all.length+' &middot; Studied '+studied+'/'+all.length+'</div>';
  DUNGEONS.forEach((D,di)=>{
    const list=D.mobs.map(m=>({name:m[0],role:m[1],boss:false})).concat([{name:D.boss[0],role:D.boss[1],boss:true}]).concat(SECRET[di]&&kn(SECRET[di].name)>0?[{name:SECRET[di].name,role:'reaper',boss:true,secret:true}]:[]);
    const anyStudied=list.some(e=>kn(e.name)>=KNOW_AT), gm=list.filter(e=>kn(e.name)>0).length, gOpen=besOpen(di,list,kn);   /* R40: one gate open at a time, the others one line */
    if(!gOpen){ h+='<button class="bes-gate bes-fold" data-a="besg" data-k="'+di+'" aria-expanded="false"><span class="badge r'+di+'">'+RANKS[di]+'</span><b>'+D.name+'</b><span class="u-sub">Met '+gm+'/'+list.length+' &middot; Studied '+list.filter(e=>kn(e.name)>=KNOW_AT).length+'/'+list.length+'</span><span class="u-tag">Open</span></button>'; return; }
    h+='<div class="bes-gate"><div class="bes-h"><div class="badge r'+di+'">'+RANKS[di]+'</div><div><h3>'+D.name+' <button class="linkbtn" data-a="besg" data-k="'+di+'" aria-expanded="true">Fold</button></h3><div class="tiers-line">'+(anyStudied?TIER_W[di].map((w,t)=>w?TIERS[t]+' '+w+'%':'').filter(Boolean).join(' &middot; '):'Tier mix unknown. Study an enemy here to learn it.')+'</div></div></div>';
    list.forEach(e=>{
      const k=kn(e.name), isStudied=k>=KNOW_AT, open=ui.bes===e.name;
      if(k<=0){
        h+='<div class="bes-row locked"><span class="ico unk" aria-hidden="true"><svg viewBox="0 0 64 64">'+IC['?']+'</svg></span><div><div class="u-name">???</div><div class="u-sub">Unknown. Defeat it to add it to the ledger.</div></div><span class="u-tag">Locked</span></div>';
        return;
      }
      const rolls=e.boss?'2 rolls (100% and 60%)':'28% per kill';
      h+='<button class="bes-row" data-a="bes" data-k="'+e.name+'" aria-expanded="'+open+'">'+ico(e.name,di,{boss:e.boss,role:e.role,secret:e.secret})
        +'<div><div class="u-name">'+e.name+'</div><div class="u-sub">'+ROLES[e.role].label+(isArmed(e.name)?' &middot; Gear-bearer':'')+' &middot; '
        +(isStudied?rolls:'Kills '+k+'/'+KNOW_AT+' &middot; drops unknown')+'</div>'+masteryLine(e.name)+(lineN(e.name)?'<div class="u-sub">'+lineTxt(e.name)+'</div>':'')+'</div><span class="u-tag">'
        +(open?'Hide':(isStudied?'Drops':'Study'))+'</span></button>';
      if(!open) return;
      h+=besExtra(e.boss?'b:'+e.name:e.name, e.boss?GATE_ABIL[di]:null);
      if(isStudied){
        const rows=tableFor(di,e.role,e.boss,false,SIG[e.name]).filter(r=>r.p>0).sort((a,b)=>ITEM[b.id].tier-ITEM[a.id].tier||b.p-a.p);
        h+='<div class="bes-table">'+rows.map(r=>{ const d=ITEM[r.id]; return '<div class="drop t'+d.tier+'"><span class="tn">'+d.name+'</span><span class="u-tag">'+TIERS[d.tier]+' '+SLOTS[d.slot]+'</span><span class="num">'+pc(r.p)+'</span><div class="dbar"><i style="width:'+Math.max(1.5,r.p*100)+'%"></i></div></div>'; }).join('')+'</div>';
      } else {
        h+='<div class="bes-table"><div class="u-sub">Its drops are still a mystery. Defeat '+e.name+' '+(KNOW_AT-k)+' more time'+(KNOW_AT-k===1?'':'s')+' to study it.</div>'
         +'<div class="bar"><i class="fill xp" style="width:'+pct(k,KNOW_AT)+'%"></i></div>'
         +['','',''].map(()=>'<div class="drop"><span class="dim">???</span><span class="u-tag">???</span><span class="num dim">??%</span></div>').join('')+'</div>';
      }
    });
    h+='</div>';
  });
  h+=rivalBesHTML();
  // Hell Tower
  const twList=TW_MOBS.map(m=>({name:m[0],role:m[1],boss:false})).concat(TW_BOSS.map(n=>({name:n,role:'vanguard',boss:true})));
  h+='<div class="bes-gate"><div class="bes-h"><div class="badge" style="color:#ff8a6a">T</div><div><h3>The Hell Tower</h3><div class="tiers-line">Drops improve with every floor. Studied entries show the tier mix at several heights.</div></div></div>';
  twList.forEach(e=>{
    const k=kn(e.name), isStudied=k>=KNOW_AT, open=ui.bes===e.name;
    if(k<=0){ h+='<div class="bes-row locked"><span class="ico unk" aria-hidden="true"><svg viewBox="0 0 64 64">'+IC['?']+'</svg></span><div><div class="u-name">???</div><div class="u-sub">Unknown. Defeat it to add it to the ledger.</div></div><span class="u-tag">Unseen</span></div>'; return; }
    h+='<button class="bes-row" data-a="bes" data-k="'+e.name+'" aria-expanded="'+open+'">'+ico(e.name,5,{boss:e.boss,role:e.boss?'reaper':e.role})
      +'<div><div class="u-name">'+e.name+'</div><div class="u-sub">'
      +(e.boss?'Warden':ROLES[e.role].label+(isArmed(e.name)?' &middot; Gear-bearer':''))+' &middot; '+(isStudied?'Studied':'Kills '+k+'/'+KNOW_AT)
      +'</div>'+masteryLine(e.name)+(lineN(e.name)?'<div class="u-sub">'+lineTxt(e.name)+'</div>':'')+'</div><span class="u-tag">'+(open?'Hide':'Open')+'</span></button>';
    if(!open) return;
    h+=besExtra(e.boss?'b:'+e.name:'t:'+e.name, e.boss?GATE_ABIL[TW_BOSS.indexOf(e.name)%GATE_ABIL.length]:null);
    if(isStudied){
      h+='<div class="bes-table">'+[1,25,50,75,100].map(f=>{ const rows=towerTable(f,e.role,e.boss,false), tot=[0,0,0,0,0]; rows.forEach(r=>{ tot[ITEM[r.id].tier]+=r.p; });
        return '<div class="u-sub num">Floor '+f+': '+tot.map((v,t)=>v>=.005?TIERS[t]+' '+Math.round(v*100)+'%':'').filter(Boolean).join(' &middot; ')+'</div>'; }).join('')
        +(e.boss?'<div class="u-sub">Its unique: guaranteed the first time, '+Math.round(TW.repeat*100)+'% after (gold instead while you carry one).</div>':'<div class="u-sub">Elites of this kind lean toward better tiers.</div>')+'</div>';
    } else {
      h+='<div class="bes-table"><div class="u-sub">Its drops are still a mystery. Defeat it '+(KNOW_AT-k)+' more time'+(KNOW_AT-k===1?'':'s')+' to study it.</div><div class="bar"><i class="fill xp" style="width:'+pct(k,KNOW_AT)+'%"></i></div></div>';
    }
  });
  h+='</div>';
  const liv=SIEGE_NAMES.filter(n=>kn(n)>0);   // the living who came in sieges: kills and mastery (their gear is the deepest gate's)
  if(liv.length) h+='<div class="bes-gate bes-living"><div class="bes-h"><div class="badge">&#9876;</div><div><h3>The living</h3><div class="tiers-line">They come in sieges and carry the deepest open gate\'s gear, at reduced odds.</div></div></div>'
    +liv.map(n=>{ const boss=SIEGE_BOSSES.includes(n), role=siegeRoleOf(n);
      return '<div class="bes-row">'+ico(n,siegeGate(),{boss,role})+'<div><div class="u-name">'+n+'</div><div class="u-sub">'+ROLES[role].label+' &middot; Kills '+kn(n)+'</div>'+masteryLine(n)+'</div></div>'; }).join('')+'</div>';
  return h+'</section>';
}
function besExtra(tkey,abil){   // trophy and boss move, shown on every opened bestiary entry (known from the first kill)
  const t=TROPHY[tkey], A=abil&&BOSS_ABIL[abil];
  return '<div class="bes-extra">'+(t?'<div class="u-sub"><b>Trophy:</b> '+t.name+' &middot; '+gold(t.value)+' each'+(tkey.startsWith('b:')?' &middot; counts as 5 at the forge':'')+'</div>':'')
    +(A?'<div class="u-sub"><b>Signature move:</b> '+A.name+(A.warn?' (telegraphed)':'')+' &middot; '+A.desc+'</div>':'')+'</div>';
}
function masteryLine(name){   // the bestiary's mastery line: tier, kills, progress to the next tier and what the tier gives
  const k=(S.kills&&S.kills[name])||0, t=masteryOf(name), nx=masteryNext(name);
  return '<div class="u-sub bes-mastery">Mastery: '+(t?t.name:'None yet')+' &middot; '+k+' kills &middot; '+(nx?k+'/'+nx.at+' to '+nx.t.name:'Mastery complete')
    +(t?'<br><span class="dim">'+masteryGives(t)+'.</span>':'')+'</div>';
}
function masteryTag(name){   // a small marker on foe cards and bodies of a kind you have Mastered or Ledgered
  const t=masteryOf(name); if(!t||!t.dmg) return '';
  return ' &middot; <span class="mst dim" title="'+t.name+' in your bestiary: '+masteryGives(t)+'">'+t.name+'</span>';
}
function titlesHTML(){   // the Collection: titles by family (with inscriptions) and milestones (game-collection.js)
  const sub=ui.coll==='ms'||ui.coll==='cos'?ui.coll:'tt';
  let h='<div class="chips sub-nav coll-nav" role="tablist">'+[['tt','Titles'],['ms','Milestones'],['cos','Cosmetics']].map(([k,n])=>'<button class="btn small'+(sub===k?' primary':'')+'" role="tab" data-a="collsub" data-k="'+k+'" aria-selected="'+(sub===k)+'">'+n+'</button>').join('')+'</div>';
  return h+(sub==='ms'?milestonesHTML():sub==='cos'?wardrobeHTML():titleListHTML());
}
function inscHTML(){   // the three inscription slots
  const n=titlesGot(), sl=inscSlots(n), L=inscList();
  let h='<p class="group-h">Inscribed titles &middot; '+L.length+'/'+sl+'</p><p class="q-note">Up to three earned titles written beside the one you wear (slots at '+INSC_AT.join(', ')+' titles). Each gives its family\'s small perk, one title a family.</p>';
  if(!sl) return h+'<p class="lede">The first slot opens at '+INSC_AT[0]+' titles. You have '+n+'.</p>';
  h+='<div class="items">'+L.map(id=>{ const t=TITLE[id], f=famOf(t); return '<div class="tt-row on"><div><h4>'+t.name+' <span class="u-tag fam-'+f+'">'+FAMS[f].name+'</span></h4><div class="u-sub tbuff">'+FAMS[f].perk+'</div></div><button class="btn small" data-a="insc" data-k="'+id+'">Erase</button></div>'; }).join('')
   +(L.length<sl?'<p class="u-sub">'+(sl-L.length)+' slot'+(sl-L.length>1?'s':'')+' free: choose Inscribe on an earned title below.</p>':'')+'</div>';
  return h;
}
function titleListHTML(){
  const T=Object.assign({got:{}},S.ti), n=titlesGot(), L=inscList();   /* S.ti can exist before checkTitles first adds got */
  let h='<section class="win" aria-labelledby="h-tt"><h2 class="win-h" id="h-tt">Titles &middot; '+n+'/'+TITLES.length+'</h2>'
   +'<p class="q-note tt-col" title="+1% gold from kills for every '+TCOL_STEP+' titles earned, up to +'+TCOL_MAX+'%">'+titleColTxt(n)+'</p>'
   +'<p class="lede">Earned once, kept forever. The title you wear gives its bonus; inscribed titles give their family\'s perk.</p>'
   +(titleName()?'<p class="q-note ok">Wearing <b>'+titleName()+'</b>: '+(buffTxt(TITLE[T.sel].b)||'no bonus')+'.</p>':'<p class="q-note">You wear no title, so no title bonus applies.</p>')+inscHTML();
  const F=ui.ttf||'all', FL={all:'All',got:'Earned',locked:'Locked',close:'Close to earning'}, hint=hintsOn(), town=S.mode!=='battle';
  const keep=t=>{ const got=T.got[t.id]; if(F==='got') return got; if(F==='locked') return !got; if(F==='close'){ const p=!got&&!titleHidden(t)&&titleProg(t); return p&&p.v/p.n>=.5; } if(F[0]==='r') return t.r===+F.slice(1); return true; };
  h+='<div class="chips tt-filter" role="group" aria-label="Show titles">'+Object.keys(FL).map(k=>'<button class="btn small'+(F===k?' primary':'')+'" data-a="ttf" data-k="'+k+'" aria-pressed="'+(F===k)+'">'+FL[k]+'</button>').join('')
   +'<label class="tt-rsel"><span>Rarity</span><select data-a="ttf" aria-label="Show titles of one rarity"><option value="all"'+(F[0]==='r'?'':' selected')+'>Any</option>'+TIERS.map((n,r)=>'<option value="r'+r+'"'+(F==='r'+r?' selected':'')+'>'+n+'</option>').join('')+'</select></label></div>';
  let shown=0;
  FAM_IDS.forEach(f=>{
    const all=TITLES.filter(t=>famOf(t)===f), list=all.filter(keep), have=all.filter(t=>T.got[t.id]).length;
    if(!list.length) return; shown+=list.length;
    if(F==='all'&&(ui.ttfam||FAM_IDS[0])!==f){ h+='<button class="bes-fold fam-fold" data-a="ttfam" data-k="'+f+'" aria-expanded="false"><b>'+FAMS[f].name+'</b><span class="u-sub">'+have+'/'+all.length+(have===all.length?' &middot; complete':'')+'</span><span class="u-tag">Open</span></button>'; return; }   /* R40: one family open at a time under All */
    h+='<p class="group-h fam-h">'+FAMS[f].name+' &middot; '+have+'/'+all.length+(have===all.length?' &middot; complete':'')+'</p><div class="fam-bar" role="img" aria-label="'+have+' of '+all.length+'"><i style="width:'+Math.round(have/all.length*100)+'%"></i></div><p class="u-sub fam-perk">Inscribed: '+FAMS[f].perk+'.</p><div class="items">'+list.map(t=>{
      const got=T.got[t.id], on=T.sel===t.id, ins=L.includes(t.id), hid=titleHidden(t), rt='<span class="t-rar t'+t.r+'">'+TIERS[t.r]+'</span>';
      if(hid) return '<div class="tt-row off hidden-t"><div><h4>??? '+rt+'</h4><div class="u-sub">'+(hint?'Hint: <span class="t-hint">'+titleHint(t)+'</span>':'A hidden '+TIERS[t.r].toLowerCase()+' title. Keep playing to discover it.')+'</div></div><span class="u-tag">Hidden</span></div>';
      const why=got?inscWhy(t.id):'';
      return '<div class="tt-row'+(on||ins?' on':'')+(got?'':' off')+(f==='endless'?' hellt':'')+'"><div><h4>'+t.name+' '+rt+(ins?' <span class="u-tag">Inscribed</span>':'')+'</h4><div class="u-sub">'+t.req+(got?' &middot; earned day '+got:'')+'</div>'+(buffTxt(t.b)?'<div class="u-sub tbuff">When worn: '+buffTxt(t.b)+'</div>':'')+'</div>'
        +(got?'<div class="btns" style="margin:0"><button class="btn small'+(on?'':' primary')+'" data-a="wear" data-k="'+t.id+'">'+(on?'Remove':'Wear')+'</button>'+(town&&(ins||(inscSlots(n)&&!why))?'<button class="btn small" data-a="insc" data-k="'+t.id+'">'+(ins?'Erase':'Inscribe')+'</button>':'')+'</div>'
          :(p=>p?'<span class="u-tag num tprog" title="Progress">'+p.v+'/'+p.n+'<i style="width:'+Math.round(p.v/p.n*100)+'%"></i></span>':'<span class="u-tag">Locked</span>')(titleProg(t)))+'</div>'; }).join('')+'</div>';
  });
  if(!shown) h+='<p class="q-note">No titles match this filter yet.</p>';
  return h+'</section>';
}
function milestonesHTML(){   // six collections, three steps each
  let h='<section class="win" aria-labelledby="h-ms"><h2 class="win-h" id="h-ms">Milestones</h2><h3 class="win-title">What the Ledger has gathered</h3><p class="lede">Each collection pays at three steps, once and for good, through every New Game+. The middle step eases a rule a little; the others give a cosmetic.</p><div class="items">';
  for(const k of MS_IDS){ const M=MILESTONES[k], st=msSteps(k), v=M.get(), at=msAt(k), nx=st[at];
    h+='<div class="tt-row'+(at>=3?' on':'')+'"><div><h4>'+M.name+' <span class="num dim">'+Math.min(v,st[2])+'/'+(nx||st[2])+'</span></h4><div class="u-sub">'+M.unit+'</div>'
      +st.map((n,i)=>'<div class="u-sub ms-step'+(at>i?' ok':'')+'">'+(at>i?'&#10003; ':'')+'<span>'+n+'</span>: <span>'+M.rew[i]+'</span></div>').join('')
      +'</div>'+(nx?'<span class="u-tag num tprog" title="Progress">'+Math.min(v,nx)+'/'+nx+'<i style="width:'+Math.round(Math.min(v,nx)/nx*100)+'%"></i></span>':'<span class="u-tag">Complete</span>')+'</div>'; }
  return h+'</div></section>';
}
function helpHTML(){
  const done=stepsDone();
  return '<section class="win" aria-labelledby="h-help"><h2 class="win-h" id="h-help">How to play &middot; first steps '+done+'/'+FIRST_STEPS.length+'</h2><h3 class="win-title">Every name in this book answers to you.</h3>'
   +(done<=1&&S.day===1?'<div class="btns"><button class="btn primary" data-a="tab" data-k="gates">Begin: to the gates</button></div>':'')
   +'<p class="lede">Each day has '+WATCHES+' watches; a gate or the Tower uses one. These steps tick off as you play.</p>'
   +'<div class="items">'+FIRST_STEPS.map((x,i)=>{ let ok=false; try{ ok=x[1](); }catch(e){}
      return '<div class="tt-row step'+(ok?' on':'')+'"><div><h4><span class="step-n">'+(ok?'&#10003;':(i+1))+'</span>'+x[0]+'</h4><div class="u-sub">'+x[2]+'</div></div></div>'; }).join('')+'</div>'
   +'<p class="group-h">What opens later</p><div class="items">'+HELP_LATER().map(x=>'<div class="tt-row'+(x[2]?' on':'')+'"><div><h4>'+x[0]+'</h4><div class="u-sub">'+x[1]+'</div></div>'+(x[2]?'<span class="u-tag ok">Open</span>':'')+'</div>').join('')+'</div>'
   +'<p class="group-h">Keys in battle</p><p class="help-p">1 Strike, 2 Soul Siphon, 3 Bone Ward, 4 to 9 your skills, R your ultimate (from level '+ULT_LV+'), Q and W potions, '+Object.keys(ORDER_KEYS).map(k=>k.toUpperCase()).join(' ')+' orders ('+Object.values(ORDER_KEYS).map(r=>CMDS[r].name).join(', ')+'), and ] and [ to change target. Tab moves between buttons as usual.</p>'
   +'<p class="group-h">Saving</p><p class="help-p">The game saves itself after every action, and keeps your save from the start of each of the last '+BAK_N+' days (Settings). In a gate or the Tower it saves as if you had walked out, so closing the tab there counts as leaving. Use save slots before something risky, and save files or codes to move to another browser.</p>'
   +'<div class="btns"><button class="btn small primary" data-a="tab" data-k="codex">Open the Codex: every rule and number</button></div></section>';
}
function tipHTML(){
  const t=currentTip(); if(!t) return '';
  return '<div class="tip" role="note"><div class="tip-b"><i>Tip</i><b>'+t.t+'</b><p>'+t.m+'</p></div><div class="btns" style="margin:0;align-items:center"><button class="btn small primary" data-a="tip" data-k="'+t.id+'">Got it</button>'+(S.mode==='town'?'<button class="linkbtn" data-a="cxgo" data-k="'+tipCx(t)+'">Read more in the Codex</button>':'')+'<button class="linkbtn" data-a="tipsoff">Stop showing tips</button></div></div>';
}
function loreHTML(){
  const seen=STORY.filter(st=>S.story&&S.story[st.id]), last=seen.slice().sort((a,b)=>S.story[b.id]-S.story[a.id])[0], np=S.pages||0;
  let h='<section class="win" aria-labelledby="h-lore"><h2 class="win-h" id="h-lore">Lore</h2><h3 class="win-title">What the Ledger has told you</h3>'
   +'<p class="lede">The story unfolds as you play: passages for the gates, the Tower and the milestones along the way, and torn pages of the Ledger&#39;s own history. '+seen.length+'/'+STORY.length+' passages, '+np+'/'+LORE_PAGES.length+' pages.</p>';
  for(let a=1;a<ACTS.length;a++){ const all=STORY.filter(st=>st.act===a), got=all.filter(st=>S.story&&S.story[st.id]); if(!got.length&&a>1&&!STORY.filter(st=>st.act===a-1).some(st=>S.story&&S.story[st.id])) break;
    h+='<p class="group-h">'+ACTS[a].replace(' · ',' &middot; ')+' &middot; '+got.length+'/'+all.length+'</p>'
     +got.sort((x,y)=>S.story[x.id]-S.story[y.id]).map(st=>'<details class="chron"'+(st===last?' open':'')+'><summary>'+st.t+' <span class="dim">&middot; day '+S.story[st.id]+'</span></summary><p>'+storyM(st)+'</p></details>').join('')
     +(got.length<all.length?'<p class="q-note">'+(all.length-got.length)+' more in this act.</p>':''); }
  h+='<p class="group-h">Torn pages &middot; '+np+'/'+LORE_PAGES.length+'</p>'
   +LORE_PAGES.slice(0,np).map((P0,i)=>S.rival&&S.rival.page===i?'<details class="chron borrowed"><summary>'+(i+1)+'. Borrowed by '+S.rival.name+'</summary><p class="dim">The page is gone from the binding. Beat '+S.rival.name+' to bring it back.</p></details>':'<details class="chron"'+(i===np-1?' open':'')+'><summary>'+(i+1)+'. '+P0.t+'</summary><p>'+P0.m+'</p></details>').join('')
   +(np<LORE_PAGES.length&&abbeyPage(np)?'<p class="q-note">The last pages lie only in Vane Abbey: its bosses, elites and coffers may hold them.</p>':np<LORE_PAGES.length?'<p class="q-note">Bosses, Tower wardens, elites and sealed coffers sometimes hold the next page'+(S.player.lvl<PAGE_LV(np)?', but page '+(np+1)+' waits until you reach level '+PAGE_LV(np):'')+'. Secret masters always carry one.</p>':'<p class="q-note ok">Every page is home.</p>');
  return h+'</section>';
}
function recordsHTML(){
  const Rc=S.rec||{}, n=v=>(v||0).toLocaleString(), on=o=>o?'<b>'+n(o.v)+'</b> <span class="dim">&middot; day '+o.day+'</span>':'<span class="dim">not yet</span>';
  const row=(t,v)=>'<div class="tt-row"><div><h4>'+t+'</h4></div><div class="rec-v">'+v+'</div></div>';
  let h='<section class="win" aria-labelledby="h-rec"><h2 class="win-h" id="h-rec">Records</h2><h3 class="win-title">Your best, kept through every New Game+</h3>'
   +'<div class="items">'+row('Deepest Tower floor',Rc.floor?'<b>'+Rc.floor.v+'</b>'+(Rc.floor.v>100?' <span class="dim">(Abyss)</span>':'')+' <span class="dim">&middot; day '+Rc.floor.day+'</span>':'<span class="dim">not yet</span>')
   +row('Ascension',S.ngp?'Level '+S.ngp+(ascRules().length?' &middot; '+ascRules().map(k=>ASC_RULES[k].name).join(', '):''):'<span class="dim">not yet</span>')+(T_('rewritten')?row('Rewritten gates cleared','<b>'+T_('rewritten')+'</b>'):'')
   +row('Endings',(S.endHist||[]).length?S.endHist.map(e=>'<b>'+ENDINGS[e.k].name+'</b> <span class="dim">&middot; cycle '+(e.cycle+1)+', day '+e.day+'</span>').join('<br>'):'<span class="dim">not yet</span>')
   +row('Biggest single hit',on(Rc.hit))+row('Most foes slain in one run',on(Rc.kills))+row('Most gold from one run',on(Rc.gold))
   +row('Souls spent on ultimates','<b>'+n(T_('ults')*SOUL_MAX)+'</b> <span class="dim">&middot; '+n(T_('ults'))+' ultimate'+(T_('ults')===1?'':'s')+'</span>')
   +row('Sieges fought / held','<b>'+n(T_('sieges'))+'</b> <span class="dim">&middot; '+n(T_('siegeWins'))+' held</span>')
   +row('Highest level','<b>'+S.player.lvl+'</b>'+(S.ngp?' <span class="dim">&middot; New Game+ '+S.ngp+'</span>':''))
   +row('Longest win streak',on(Rc.streak)+(S.life&&S.life.stk?' <span class="dim">&middot; now '+n(S.life.stk)+'</span>':''))+row('Most damage taken and survived in one run',on(Rc.taken))
   +row('Highest minion level',on(Rc.mlv))+row('Most traits on a fused minion',on(Rc.ftr))+row('Most gold held at once',on(Rc.held))+'</div>'
   +'<p class="group-h">Fastest climbs and dives</p><p class="q-note">The Tower: fewest turns for ten floors in a row in one climb. The Rift: fewest turns to clear a dive, for each band of '+RIFT_BAND+' depths (a dive at depth 12 counts for 10 and deeper).</p><div class="items">'
   +row('Hell Tower, '+TW_SPLIT+' floors',Rc.tw10?'<b>'+Rc.tw10.v+(Rc.tw10.v===1?' turn':' turns')+'</b> <span class="dim">&middot; day '+Rc.tw10.day+'</span>':'<span class="dim">not yet</span>')
   +(()=>{ const F=Rc.riftF||{}, ks=Object.keys(F).map(Number).filter(m=>m>0).sort((a,b)=>a-b); return ks.length?ks.map(m=>row('The Rift, depth '+m+'&ndash;'+(m+RIFT_BAND-1),'<b>'+F[m].t+(F[m].t===1?' turn':' turns')+'</b> <span class="dim">&middot; depth '+F[m].d+' &middot; day '+F[m].day+'</span>')).join(''):row('The Rift','<span class="dim">not yet</span>'); })()+'</div>'
   +'<p class="group-h">Fastest clears</p><p class="q-note">Fewest turns from the first room to the fallen boss, on any difficulty.</p><div class="items">'
   +DUNGEONS.map((D,i)=>{ const o=Rc.fast&&Rc.fast[i]; return row(D.name,o?'<b>'+o.t+' turns</b> <span class="dim">&middot; day '+o.day+(o.heat&&HEAT[o.heat]?' &middot; '+HEAT[o.heat].name:'')+'</span>':'<span class="dim">not yet</span>'); }).join('')+'</div>';
  const sl=SECRET.map((B,i)=>({B,i})).filter(x=>Rc.sec&&Rc.sec[x.i]);
  if(sl.length) h+='<p class="group-h">Secret masters</p><div class="items">'+sl.map(x=>row('<span class="sec-k">&#9760; '+x.B.name+'</span>','<span class="dim">first slain day '+Rc.sec[x.i]+'</span>')).join('')+'</div>';
  return h+rivalCardHTML()+trialRecHTML()+challengeRecHTML()+plogRecHTML()+'</section>';
}
function challengeRecHTML(){   // this game's challenge code and the challenges this browser played (game-playlog.js)
  const H=chHist(); if(!chOn()&&!H.length) return '';
  let h='<p class="group-h">Challenge codes</p>'+(chOn()?'<p class="q-note">This game is the challenge <b class="num">'+S.code.c+'</b>. Anyone who starts a new game with this code gets the same valley.</p>':'');
  if(H.length) h+='<div class="items">'+H.slice(0,8).map(x=>'<div class="tt-row"><div><h4 class="num">'+cleanText(x.c)+'</h4><div class="u-sub">Day '+(x.day|0)+' &middot; Level '+(x.lvl|0)+' &middot; '+(x.gates|0)+' gate'+((x.gates|0)===1?'':'s')+' cleared &middot; Tower '+(x.tower|0)+(x.iron!=null?' &middot; Ironman, '+(x.iron|0)+' fall'+((x.iron|0)===1?'':'s'):'')+'</div></div></div>').join('')+'</div>';
  return h;
}
function plogRecHTML(){   // the play log's switch, export and clear
  const on=plogOn(), n=plogLoad().runs.filter(e=>e.out).length;
  return '<p class="group-h">Play log</p><p class="q-note">'+(on?'On. ':'Off. ')+'An optional record of how you play (runs, deaths, choices, time per tab), kept only in this browser and never sent anywhere. '+n+' run'+(n===1?'':'s')+' logged. The Ledger\'s How I play page reads it.</p>'
   +'<div class="btns"><button class="btn small'+(on?'':' primary')+'" data-a="'+(on?'plogoff':'plogon')+'">'+(on?'Turn the play log off':'Turn the play log on')+'</button>'+(n?'<button class="btn small" data-a="plogexp">Export play log</button><button class="btn small warn" data-a="plogclr">'+(ui.confirm==='plc'?'Press again to clear it':'Clear the play log')+'</button>':'')+'</div>';
}
function playHTML(){   // How I play: the play log, read back
  let h='<section class="win" aria-labelledby="h-play"><h2 class="win-h" id="h-play">How I play</h2><h3 class="win-title">What the play log saw</h3>';
  if(!plogOn()&&!plogLoad().runs.length) return h+'<p class="lede">The play log is off. Turn it on to see where you fall, what you choose and what you never open. It stays in this browser.</p><div class="btns"><button class="btn small primary" data-a="plogon">Turn the play log on</button></div></section>';
  const st=plogStats(), row=(t,v)=>'<div class="tt-row"><div><h4>'+t+'</h4></div><div class="rec-v">'+v+'</div></div>', mins=ms=>Math.max(1,Math.round(ms/60000))+' min';
  if(!st.runs) return h+'<p class="lede">Nothing logged yet. Finish a run and come back.</p>'+plogRecHTML()+'</section>';
  h+='<div class="items">'+row('Runs logged','<b>'+st.runs+'</b> <span class="dim">&middot; '+st.clears+' cleared, '+st.dn+' fallen</span>')+row('Time a run','<b>'+mins(st.ms)+'</b> <span class="dim">of play, idle minutes left out</span>')
   +(st.gn?row('Gate clears','<b>'+Math.round(st.gClr)+'%</b> <span class="dim">&middot; the bot clears '+Math.round(st.botClr)+'% at the same gates</span>'):'')
   +(st.rooms?row('Actions a fight','<b>'+st.apr.toFixed(1)+'</b> <span class="dim">&middot; the bot takes '+st.bpr.toFixed(1)+'</span>'):'')+'</div>';
  const D=Object.entries(st.deaths).sort((a,b)=>b[1]-a[1]);
  h+='<p class="group-h">Deaths by cause</p>'+(D.length?'<div class="items">'+D.slice(0,8).map(([k,n])=>row(cleanText(k),'<b>'+n+'</b>')).join('')+'</div>'+(st.unseen?'<p class="q-note">'+st.unseen+' of '+st.dn+' killing blows came from a foe whose card showed no intent.</p>':''):'<p class="lede">None. Nothing has felled you while the log was on.</p>');
  if(st.picks) h+='<p class="group-h">Doors chosen</p><div class="items">'+Object.entries(st.doors).sort((a,b)=>b[1]-a[1]).map(([k,n])=>row(cleanText(DOOR_NAMES[k]||k),'<b>'+Math.round(n/st.picks*100)+'%</b> <span class="dim">&middot; '+n+'</span>')).join('')+'</div>';
  const T=Object.entries(st.tab).filter(x=>x[1]>=1000).sort((a,b)=>b[1]-a[1]);
  if(T.length) h+='<p class="group-h">Time by tab</p><div class="items">'+T.slice(0,8).map(([k,ms])=>row(cleanText(PLOG_TAB_NAMES[k]||k),'<b>'+mins(ms)+'</b>')).join('')+'</div>';
  const nv=plogNever();
  const sp=a=>a.map(x=>'<span>'+cleanText(x)+'</span>').join(', ');
  h+='<p class="group-h">Never opened</p><div class="items">'+row('Tabs',nv.tabs.length?sp(nv.tabs.map(k=>PLOG_TAB_NAMES[k]||k)):'<span class="dim">Every tab</span>')+row('Codex pages',nv.cx.length?'<span>'+nv.cx.length+' of '+CODEX.length+' Codex pages</span>':'<span class="dim">Every Codex page</span>')+(townOpen()?row('Buildings never built',nv.bld.length?sp(nv.bld.map(k=>BUILD[k].name)):'<span class="dim">None</span>'):'')+'</div>';
  return h+plogRecHTML()+'</section>';
}
function memorialHTML(){   // the fallen, newest first, in a muted hand; honouring one is a town action, once a day
  const M=S.memorial||[], town=S.mode==='town', list=ui.memAll?M:M.slice(0,MEM_SHOW);
  let h='<section class="win mem-w" aria-labelledby="h-mem"><h2 class="win-h" id="h-mem">Memorial'+(M.length?' &middot; '+M.length:'')+'</h2><h3 class="win-title">Every name in this book answered to you</h3>';
  if(!M.length) return h+'<p class="lede">No name has been lost yet.</p></section>';
  h+=brief('mem','The Ledger keeps the names of those lost for good, shattered after a fight or fallen on a raid. The released are not written here.','q-note')
   +(remembered()?'<p class="q-note ok mem-hon">Honoured today: <b>'+S.honor.nick+'</b>. Your army is Remembered until dawn.</p>'
     :M.some(e=>e.st>=1)?'<p class="q-note">Once a day, in town, you may honour one of the Greater or older: the living army has +'+Math.round(MEM_HP*100)+'% max HP until dawn.</p>':'');
  h+=mausNote()+nameLinesHTML()+psRestHTML();   /* the Ledger's name lines (game-army.js); spirits laid to rest (R33) */
  { const t=headTiers(); h+='<p class="q-note mem-head-n">'+(t?'Headstones: '+t+' tiers carved. Your minions have +'+(headBonus()*100).toFixed(1)+'% max HP for good, at most +'+Math.round(HEAD_CAP*100)+'%.'
    :'In town you may carve a headstone over any name here and raise it with gold, tier by tier. Each tier gives your minions a little more max HP for good, at most +'+Math.round(HEAD_CAP*100)+'% in all.')+'</p>'; }
  h+='<div class="mem-list">'+list.map((e,i)=>{ const c=honourCost(e);
    return '<div class="mem-row">'+ico(e.kind,e.rk,{boss:e.boss,elite:e.elite,role:e.role})+'<span class="rk r'+e.rk+'">'+RANKS[e.rk]+'</span><div class="mem-t"><b>'+e.nick+'</b> <span class="dim">'+theName(mName({name:e.name,stage:e.st}))+'</span>'
     +'<div class="u-sub"><span>'+memWhere(e)+'</span> &middot; <span>Day '+e.day+'</span> &middot; <span>Lv '+e.lvl+'</span>'+(e.kl?' &middot; <span>Kills '+e.kl+'</span>':'')+'</div>'
     +(e.tr.length?'<div class="u-sub mem-tr">'+e.tr.map(t=>TRAITS[t].name).join(', ')+'</div>':'')+(e.bd?'<div class="u-sub mem-bd">Bonded to '+cleanText(e.bd)+'</div>':'')+stHeadHTML(e)+(e.maus?'<div class="u-sub mem-maus">Rests in a mausoleum</div>':'')+(e.hs?'<div class="u-sub mem-hs">Headstone, tier '+e.hs+'</div>':'')+(e.sp?'<div class="u-sub mem-sp">'+(e.lr?'Laid to rest':'Left a spirit of its own')+'</div>':'')+(e.av?'<div class="u-sub mem-av">Avenged on day '+e.av+(e.avw?(e.avw==='your crypt'?', in your crypt':e.avw==='the Bone Pit'?', in the Bone Pit':', on the road at '+cleanText(e.avw)):'')+'</div>':'')+'</div>'+(town?'<div class="mem-b">':'')+mausBtn(e,i)
     +(town&&(e.hs|0)<HEAD_TOP?'<button class="btn small" data-a="head" data-k="'+i+'"'+(S.gold<headCost(e)?' disabled title="Not enough gold"':'')+'>'+(e.hs?'Raise headstone':'Carve a headstone')+' &middot; '+headCost(e)+' gold</button>':'')+(town?psRubBtn(e,i)+dmRestBtn(e,i):'')
     +(town&&e.st>=1&&!remembered()?'<button class="btn small" data-a="honour" data-k="'+i+'"'+(S.gold<c?' disabled title="Not enough gold"':'')+'>Honour &middot; '+c+' gold</button>':'')+(town?'</div>':'')+'</div>'; }).join('')+'</div>';
  h+=dmLedgerHTML();   /* R46 (game-dead.js) */
  if(M.length>MEM_SHOW) h+='<div class="btns"><button class="linkbtn" data-a="memall">'+(ui.memAll?'Show the newest '+MEM_SHOW:'Show all '+M.length)+'</button></div>';
  return h+'</section>';
}
function histStatsHTML(L){   // lifetime analytics: from the lifetime counters, not only the last runs
  const n=v=>(v||0).toLocaleString(), rate=L.wt?L.wn/L.wt:(L.runs?(L.clears||0)/L.runs:0), avg=L.cn?Math.round(L.ct/L.cn):0;
  let fav=-1, fn=0; DUNGEONS.forEach((D,i)=>{ const c=T_('clrN'+i); if(c>fn){ fn=c; fav=i; } });
  return '<p class="group-h">Lifetime analytics</p><div class="life h-stats">'
   +[['Win rate',L.runs?Math.round(rate*100)+'%':'&ndash;'],['Average turns per clear',avg?n(avg):'&ndash;'],['Favorite gate',fav>=0?DUNGEONS[fav].name+' <span class="dim">x'+n(fn)+'</span>':'&ndash;'],
     ['Bosses slain',n(T_('bosses'))],['Souls harvested',n(L.souls)],['Win streak',n(L.stk)+(S.rec&&S.rec.streak?' <span class="dim">&middot; best '+n(S.rec.streak.v)+'</span>':'')]]
     .map(x=>'<div><span>'+x[0]+'</span><b>'+x[1]+'</b></div>').join('')+'</div>';
}
function histDetail(x){   // the expandable line under a run; runs from before these details were kept have none
  const n=v=>(v||0).toLocaleString(), out=[];
  if(x.bo) out.push('<div><span>Boss</span> <b>'+cleanText(x.bo[0])+'</b> <span class="'+(x.bo[1]?'ok':'dim')+'">'+(x.bo[1]?'slain':'still standing')+'</span></div>');
  if(x.mvp) out.push('<div><span>Best minion</span> <b>'+cleanText(x.mvp[0])+'</b> <span class="dim">'+(ROLES[x.mvp[1]]?ROLES[x.mvp[1]].label:cleanText(x.mvp[1]))+' &middot; Lv '+(+x.mvp[2]||1)+'</span></div>');
  if(x.lv) out.push('<div><span>Your level</span> <b>'+x.lv+'</b></div>');
  if(x.dd||x.mh) out.push('<div><span>Damage dealt</span> <b>'+n(x.dd)+'</b> <span class="dim">&middot; biggest hit '+n(x.mh)+'</span></div>');
  if(x.dt) out.push('<div><span>Damage taken</span> <b>'+n(x.dt)+'</b></div>');
  if(x.om&&OMENS[x.om]) out.push('<div><span>Omen</span> <b>'+OMENS[x.om].name+'</b></div>');
  const cs=[x.mod,x.m2].filter(c=>c&&MODS[c]).map(c=>MODS[c].name); if(cs.length) out.push('<div><span>Curse</span> <b>'+cs.join(', ')+'</b></div>');
  if(out.length&&!x.siege&&x.g>=0) out.push('<div><span>Difficulty</span> <b>'+(HEAT[x.heat||0]?HEAT[x.heat||0].name:'Normal')+'</b></div>');
  return out.length?'<details class="h-det"><summary>Details</summary>'+out.join('')+'</details>':'';
}
function lostHTML(x){
  if(!x) return ''; const T={}; for(const [t,m,c] of x.turns) (T[t]=T[t]||[]).push([m,c]);
  const ts=Object.keys(T).map(Number).sort((a,b)=>a-b), sh=lostShown(x), an=lostAnswers(x), kn=lostKnew(x);
  const row=t=>{ const h=x.hp[t]; return '<li><b>Turn '+t+'</b>'+(h?' <span class="u-sub">You '+h[0]+'/'+h[1]+' HP &middot; army '+h[2]+'/'+h[3]+' standing</span>':'')
    +'<ul>'+T[t].map(([m,c])=>'<li class="'+escH(c)+'">'+escH(m)+'</li>').join('')+'</ul></li>'; };
  return '<div class="lost"><p class="group-h">The lost room &middot; '+lostWhere(x)+' &middot; Day '+x.d+' &middot; Level '+x.lv+'</p>'+felledHTML(x.fb)
   +((sh||an.length||kn)?'<dl class="lost-q">'+(sh?'<dt>Was it shown?</dt><dd>'+sh+'</dd>':'')+(an.length?'<dt>The answers</dt><dd>'+an.join(' ')+'</dd>':'')+(kn?'<dt>The bestiary</dt><dd>'+kn+'</dd>':'')+'</dl>':'')
   +(x.foes.length?'<p class="u-sub">Still standing: '+x.foes.map(f=>cleanText(f.n)+' '+f.hp+'/'+f.mx).join(', ')+'</p>':'')
   +(ts.length?'<ol class="lost-turns">'+ts.map(row).join('')+'</ol>':'<p class="q-note">No turns were written down.</p>')+'</div>';
}
function lostListHTML(){   // the History: the last falls, each opening its room
  const L=S.lost||[]; if(!L.length) return '';
  return '<p class="group-h">Why you fell &middot; the last '+L.length+'</p><ul class="lost-list">'+L.map((x,i)=>'<li><span>Day '+x.d+' &middot; '+lostWhere(x)+'</span><button class="btn small" data-a="lostv" data-k="'+i+'" aria-expanded="'+(ui.lostV===i)+'">'+(ui.lostV===i?'Hide the room':'See the room')+'</button>'+(ui.lostV===i?lostHTML(x):'')+'</li>').join('')+'</ul>';
}
function histHTML(){
  const L=S.life||{}, n=v=>(v||0).toLocaleString(), H=(S.hist||[]).slice().reverse();
  const where=h=>h.trial&&DUNGEONS[h.g]?'Trial, week '+h.trial+' &middot; '+DUNGEONS[h.g].name:h.siege?'Siege on the necropolis':h.g<0?'Hell Tower, floor'+(h.f1>h.f0?'s '+h.f0+'&ndash;'+h.f1:' '+h.f0):h.rift?'The Rift, depth '+h.rift+(h.rr?' &middot; new deepest':''):DUNGEONS[h.g].name;
  const RES={cleared:'Cleared',fell:'Fell',fled:'Fled',left:'Walked out'};
  const seen=STORY.filter(st=>S.story&&S.story[st.id]);
  let h='<section class="win" aria-labelledby="h-hist"><h2 class="win-h" id="h-hist">History</h2><h3 class="win-title">The ledger keeps count</h3>'
   +'<p class="q-note">The Ledger&#39;s story ('+seen.length+'/'+STORY.length+' passages, '+(S.pages||0)+'/'+LORE_PAGES.length+' torn pages) is on the <button class="linkbtn" data-a="tab" data-k="lore">Story page</button>.</p>'
   +'<p class="group-h">Every run so far'+(S.ngp?' (New Game+ runs included)':'')+'</p><div class="life">'
   +[['Runs',L.runs],['Gates cleared',L.clears],['Falls',L.deaths],['Fled',L.fled],['Rooms won',L.rooms],['Kills',L.kills],['XP earned',L.xp],['Gold found',L.gold],['Gear found',L.items],['Dead raised',L.raised]]
     .map(x=>'<div><span>'+x[0]+'</span><b>'+n(x[1])+'</b></div>').join('')+'</div>'
   +histStatsHTML(L)
   +(()=>{ const sl=SECRET.filter((B,i)=>T_('secret_'+i)); return sl.length?'<p class="group-h">Secret masters slain &middot; '+sl.length+'/'+SECRET.length+'</p><div class="sec-list">'+sl.map(B=>'<span class="sec-k">&#9760; '+B.name+(T_('secret_'+secretOf(B.name))>1?' x'+T_('secret_'+secretOf(B.name)):'')+'</span>').join('')+'</div>':''; })()
   +'<p class="group-h">Last '+HIST_N+' runs</p>';
  if(!H.length) return h+'<p class="lede">No runs yet. Enter a gate and the ledger will remember it.</p>'+lostListHTML()+'</section>';
  return h+'<div class="hist-wrap"><table class="hist"><thead><tr><th>Day</th><th>Where</th><th>Result</th><th class="num">Turns</th><th class="num">Rooms</th><th class="num">Kills</th><th class="num">XP</th><th class="num">Gold</th><th class="num">Gear</th><th class="num">Raised</th></tr></thead><tbody>'
   +H.map(x=>'<tr><td class="num">'+x.d+'</td><td>'+where(x)+(x.mod&&MODS[x.mod]?' <span class="dim">('+MODS[x.mod].name+')</span>':'')
     +(x.heat&&HEAT[x.heat]?' <span class="dim">'+HEAT[x.heat].name+'</span>':'')+(x.om&&OMENS[x.om]?' <span class="dim h-om">'+OMENS[x.om].name+'</span>':'')+(x.sec?'<div class="sec-k">&#9760; '+x.sec+' slain</div>':'')+histDetail(x)
     +'</td><td class="res-'+x.res+'">'+(x.siege&&x.res==='cleared'?'Held':RES[x.res]||x.res)+(x.bo&&!x.sec?'<div class="u-sub h-bo">'+(x.bo[1]?'&#9760; ':'')+cleanText(x.bo[0])+'</div>':'')+'</td><td class="num">'+(x.tt?x.tt:'&ndash;')+'</td><td class="num">'+x.rooms+'</td><td class="num">'+x.kills+'</td><td class="num">'
     +n(x.xp)+'</td><td class="num">'+n(x.gold)+'</td><td class="num">'+x.items+'</td><td class="num">'+x.raised+'</td></tr>').join('')
   +'</tbody></table></div>'+lostListHTML()+'</section>';
}
function wardrobeHTML(){
  const town=S.mode!=='battle';
  let h='<section class="win" aria-labelledby="h-cos"><h2 class="win-h" id="h-cos">Cosmetics &middot; '+cosCount()+'/'+cosTotal()+'</h2><h3 class="win-title">Looks the Ledger lets you wear</h3><p class="lede">Each look comes from a finished title family, a milestone or a deed. They change nothing but how things look.</p>';
  for(const k of COS_KIND_IDS){ const on=cosOf(k);
    h+='<p class="group-h">'+COS_KINDS[k]+'</p><div class="items cos-list">';
    h+='<div class="tt-row'+(on?'':' on')+'">'+(k==='robe'||k==='staff'?cosPreview(k,null):'<span class="cos-pv"></span>')+'<div><h4>'+(k==='stage'?'As the day finds it':k==='staff'?'Skull':'Plain')+'</h4><div class="u-sub">The look you start with.</div></div>'+(on&&town?'<button class="btn small" data-a="coswear" data-k="'+k+'|">Wear</button>':'<span class="u-tag">'+(on?'':'Worn')+'</span>')+'</div>';
    for(const id of Object.keys(COS[k])){ const c=COS[k][id], own=cosOwned(k,id), w=on===id;
      h+='<div class="tt-row'+(w?' on':'')+(own?'':' off')+'">'+cosPreview(k,id)+'<div><h4>'+c.name+'</h4><div class="u-sub">'+(own?'Yours':'Locked')+': <span>'+cosSrc(k,id)+'</span></div>'+(k==='stage'?'<div class="u-sub">Its gate\'s battles are fought at night.</div>':'')+'</div>'
        +(own?(town?'<button class="btn small'+(w?'':' primary')+'" data-a="coswear" data-k="'+k+'|'+id+'">'+(w?'Take off':'Wear')+'</button>':''):'<span class="u-tag">Locked</span>')+'</div>'; }
    h+='</div>'; }
  return h+'</section>';
}
function cosPreview(kind,id){
  if(kind==='robe') return ico('Necromancer',0,{robe:id});
  if(kind==='staff') return ico('Necromancer',0,{staff:id});
  if(kind==='banner') return '<span class="cos-pv">'+bannerSVG(id,26)+'</span>';
  if(kind==='stage') return '<span class="cos-pv cos-night gs-g'+id.slice(1)+'"><i></i></span>';
  return '<span class="cos-pv cos-cover" style="background:'+COS.cover[id].c+'"></span>';
}
function mausNote(){ const n=mausN(); return '<p class="q-note mem-maus-n">'+(n?'Mausoleums: '+n+'/'+MAUS_MAX+'. Your minions have +'+Math.round(n*MAUS_K*100)+'% max HP and attack for good.':'In town you may raise a mausoleum over any name here, at most '+MAUS_MAX+'. Each gives every minion +'+Math.round(MAUS_K*100)+'% max HP and attack for good, kept through New Game+.')+'</p>'; }
function deathLedgerHTML(){   // the Records page: every fall, newest first
  if(!SCAR_ON) return ''; const L=Array.isArray(S.deaths)?S.deaths:[]; if(!L.length) return '';
  const blow=b=>b==='dot'?'a wound':b==='crit'?'a critical hit':b==='hit'||b==='haste'?'a blow':BOSS_ABIL[b]?BOSS_ABIL[b].name:'a signature move';
  return '<section class="win" aria-labelledby="h-deaths"><h2 class="win-h" id="h-deaths">The death ledger</h2><h3 class="win-title">'+(L.length+(S.deathsOld|0))+' deaths'+(S.deathsOld?' &middot; '+S.deathsOld+' older ones only counted':'')+'</h3><div class="items">'
   +L.slice(-30).reverse().map(e=>'<div class="tt-row"><div><h4>Day '+e.day+' &middot; '+deathWhere(e)+'</h4><small>'+e.by+' &middot; '+blow(e.b)+'.'+(e.sc==='reopened'?' An old scar reopened.':e.sc&&SCARS[e.sc]?' It left a scar: '+SCARS[e.sc].name+'.':'')+'</small></div></div>').join('')+'</div></section>'; }
const mausBtn=(e,i)=>S.mode==='town'&&!e.maus&&mausN()<MAUS_MAX?'<button class="btn small" data-a="maus" data-k="'+i+'"'+(S.gold<mausCost()?' disabled title="Not enough gold"':'')+'>Mausoleum &middot; '+mausCost()+' gold</button>':'';
