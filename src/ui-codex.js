// ----- the Codex: every rule and list in the game, read straight from the game's own tables so it never goes stale.
// Enemies you have not met yet stay hidden, as in the bestiary.
const CODEX=[['basics','Basics'],['road','The road ahead'],['raising','Raising'],['faith','Faith'],['omens','Omens'],['roles','Roles'],['traits','Traits'],['minions','Minion stats'],['army','Army'],['reserve','Reserve'],['pit','The Bone Pit'],['scars','Scars'],['crypt','The crypt beneath'],['research','Research'],['fusion','Fusion'],['affixes','Elite affixes'],['bosses','Bosses'],['status','Status effects'],['types','Damage types'],['kits','Foe kits'],['nemeses','Nemeses'],['skills','Skills'],['orders','Orders'],['board','The Board'],['purse','The Purse'],['valleypeople','The valley\'s people'],['dawn','The dawn'],
  ['gates','Gates'],['valley','The valley'],['villages','The villages'],['phyl','The phylactery'],['tower','Hell Tower'],['gear','Gear'],['forge','Heartforge'],['uniques','Unique powers'],['sets','Sets'],['supplies','Supplies'],['trade','Commissions and black market'],['rooms','Doors and events'],['curses','Curses'],['raids','Raids'],['rift','The Rift'],['town','Town'],['sieges','Sieges'],['bounties','Bounties'],['rival','The Rival'],['trials','Trials'],['titles','Titles'],['collection','Collection'],['records','Records'],['modes','Modes'],['codes','Challenge codes'],['playlog','Play log'],['endings','Endings']];
const CDX_ROLE={
  hexer:'Only raised from the hexer foes (one in each gate). It stands in the back row with low HP and attack, and each of its hits leaves a condition: a Hex by default, or its trait\'s wound (Rimeborn chills, Venomous poisons, Necrotic blights, Cinderborn burns). At most one hexer for every four army places brings its conditions; more fight plainly. As a foe it hexes your side.',
  vanguard:'When a foe picks a target, each vanguard counts 5 and everyone else (you included) counts 2, so vanguards draw most blows. They take Taunt orders and stand in front of a Sundering Blow.',
  striker:'This goes for your strikers and the enemy\'s. An enemy striker\'s crit also makes its target bleed. Focus makes your strikers crit every hit for a turn.',
  mender:'As a minion: heals the ally with the lowest share of HP, if anyone is below 85%. As a foe: heals the most hurt foe below 70%, blunted by its armor. A room never holds more than one enemy mender.',
  reaper:'Only your reapers cleave; enemy reapers strike one target. Every gate boss and Tower warden is a reaper, so a raised boss cleaves for you. Execute doubles your reapers\' hits on foes below 40% HP.'
};
const CDX_DOT={
  poison:'From Venomous minions and the Grave Gas upgrade of Corpse Explosion. 15% of the poisoner\'s attack (Grave Gas: 15% of your Siphon) each turn for 3 turns. The '+CAPS.rot2.name+' capstone poisons too: '+Math.round(CAP_BLOOM*100)+'% of your Siphon, 3 turns.',
  bleed:'From an enemy striker\'s crit. 30% of its attack each turn for 2 turns. Your Strike with the '+SKILL_MODS.edge.b[0]+' upgrade bleeds its target too, for '+Math.round(BLOODLET*100)+'% of the hit.',
  burn:'From a Cinder Wave. 15% of the boss\'s attack each turn for 2 turns. '+TRAITS.cinderborn.name+' minions burn their target too, for '+Math.round(CINDER_K*100)+'% of their attack.',
  blight:'Rot. From Necrotic minions (10% of their attack, 2 turns), Plaguebearer elites (20% of their attack, 2 turns) and the Grave Gas upgrade of Corpse Explosion (10% of your Siphon, 3 turns). It deals that damage each turn, and its bearer receives half the healing (an enemy mender\'s too). Black Eclipse makes your blight 20% stronger.'
};
// What each record measures (keys follow REC_NUM, so a new record without a line here fails the Codex test).
const CDX_REC={
  hit:'The biggest single hit you or a minion has landed.', kills:'The most foes slain in one run.', gold:'The most gold found in one run.', floor:'The deepest Hell Tower floor you have cleared.',
  rift:'The deepest Rift depth you have cleared.', tw10:'The fewest turns for ten Tower floors in a row in one climb.', streak:'The most runs won in a row. A fall or a flight breaks it.',
  taken:'The most damage taken in one run that you walked out of alive.', mlv:'The highest level of any minion in your army or the Reserve.', ftr:'The most traits a minion has carried out of the Flesh Pit.', held:'The most gold you have held at once.'
};
const cxRow=(title,body,tag)=>'<div class="tt-row cx-row"><div><h4>'+title+(tag?' <span class="u-tag">'+tag+'</span>':'')+'</h4><div class="u-sub">'+body+'</div></div></div>';
const cxP=t=>'<p class="help-p">'+t+'</p>';
const cxList=a=>'<div class="items">'+a.join('')+'</div>';
const metName=n=>!!(S.kills&&S.kills[n]>0);
function codexSection(k){
  if(k==='road') return roadHTML();   /* R38 (game-pacing.js) */
  if(k==='capstones') return cxCapHTML(); if(k==='pacts') return cxPactHTML();   // src/ui-progression.js
  const pct=v=>Math.round(v*100)+'%';
  if(k==='basics') return cxP('A day has '+WATCHES+' watches. Entering a gate or the Tower uses one; when the last is spent the day ends. The daily quest asks you to defeat '+QUEST.kills+' foes, clear '+QUEST.rooms+' rooms (gate rooms or Tower floors) and clear '+QUEST.clears+' dungeon. Finish it for '+QUEST_PTS+' stat point'+(QUEST_PTS>1?'s':'')+' and '+pct(QUEST_XP)+' of a level in XP. Leave it unfinished and it simply lapses at dawn, at no cost.')
    +cxP('Each level gives 3 stat points and 1 skill point. Falling in a fight loses that room\'s spoils and '+pct(DIFF.deathXp)+' of a level in XP. Going on to the next room heals '+pct(DIFF.heal)+' of your HP, restores '+pct(DIFF.mana)+' of your mana and heals your minions '+pct(DIFF.mheal)+'.')
    +cxP('After a fall in a gate room, a Tower floor or the Rift, Retry on the defeat screen starts that room over as it began: the same foes at full strength, you and your army as you stood when you entered, and no watch spent. The XP loss stands, potions you drank stay drunk, and the defeat screen names the blow that felled you. Sieges, Trials and rooms the rival stood in cannot be retried.')
    +'<p class="group-h">Stats</p>'+cxList([cxRow('Strength','Strike damage: 3 + 2.2 per point + your level + gear. Also '+STR_CRIT+'% crit chance per point (up to '+STR_CRIT_CAP+'%), 1% of foe armor pierced by Strike per '+STR_PEN+' points (up to '+STR_PEN_CAP+'%), and '+STR_MINION+'% minion attack per point.'),
      cxRow('Constitution','Max HP: 24 + '+CON_HP+' per point + 4 per level + gear. Also '+CON_DR+'% less damage taken per point (up to '+CON_DR_CAP+'%), '+CON_HEAL+'% more healing received per point (up to '+CON_HEAL_CAP+'%) and '+CON_MINION+'% minion max HP per point.'),
      cxRow('Intelligence','Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), '+INT_SKILL+'% skill damage per point (Bone Spear, Corpse Explosion, Grave Chill and Reap) and '+INT_MINION+'% minion attack per point.'),cxRow('Will','Mana (3 per point), one army slot per 2.5 points, '+RAISE_WILL+'% raise chance per point, 2% minion power per point, and '+SHATTER_WILL+'% less chance per point that a downed minion shatters (never below '+SHATTER_MIN+'%).'),
      cxRow('Endurance','Past turn '+ENDURE_FROM+' of a fight, you and your army deal '+(CON_ENDURE*100)+'% more damage per 10 Constitution for every further turn, up to +'+Math.round(CON_ENDURE_CAP*100)+'%. Gates rarely last that long; the Tower, the Rift, secret masters and sieges do.'),
      cxRow('Command','Your army\'s power is the average attack and max HP of its '+CMD_TOP+' strongest minions; empty places count as nothing. Strike gains '+CMD_STR+'% of that attack per Strength point, Soul Siphon and the skills built on it '+CMD_INT+'% per Intelligence point, and max HP '+CMD_CON+'% of that HP per Constitution point. It is measured as each room begins and in town, so it holds through a fight.'+(cmd().a?' Now: +'+cmdAtk()+' Strike, +'+cmdSiph()+' Siphon, +'+cmdHp()+' max HP.':'')),
      cxRow('Limits','Strike crits 10% of the time before Strength, gear and skills. All your damage reduction together (Constitution, titles, sets, faith and Calcified Hide) stops at '+DR_CAP+'%.')])
    +'<p class="group-h">Everything gear can give</p>'+cxList(Object.keys(STATL).map(s=>cxRow(STATL[s][0],(ROLL_KEYS[s]?'Can appear as a bonus line.':'Only on base stats and uniques.')+(STATL[s][1]?' Measured in percent.':''))))
    +'<p class="group-h">New Game+</p>'+cxP('Clear the Throne of Ash and Settings offers New Game+: start again at level 1 with your titles, bestiary, story and one unique of your choice. Foes get '+Math.round(NGP_FOE*100)+'% more HP and attack and pay '+Math.round(NGP_REWARD*100)+'% more XP and gold, and each New Game+ stacks.')
    +'<p class="group-h">Ascension</p>'+cxP('Each New Game+ is an ascension level. Starting a cycle, pick one rule from three: it makes one thing harder and pays for it, and it stays for every later cycle. The three on offer are fixed for each level. The Quiet Valley draws no rule; the Keeper\'s Cycle takes two from four.')+cxList(ASC_IDS.map(k=>cxRow(ASC_RULES[k].name,ASC_RULES[k].desc+' '+ASC_RULES[k].rew,ascRules().includes(k)?'Chosen':'')))
    +'<p class="group-h">Rewritten gates</p>'+cxP('Every ascension cycle but the Quiet Valley, the Ledger writes over one gate, never the same twice in a row. Its boss returns in Ledger form: in its second phase from the start, with a move borrowed from another gate\'s boss, its heart paid twice. Two of its kinds come back Ink-Wet, with another kit, '+Math.round((RW_HP-1)*100)+'% more HP and twice the trophies. The gate card shows the seal.')+(rwGate()>=0?cxP('This cycle: '+DUNGEONS[rwGate()].name+(S.asc.rw.clr?', cleared.':'.')):'')
    +'<p class="group-h">Carries</p>'+cxP('Besides the unique, one more thing crosses into a new cycle (two into the Quiet Valley): a trait from one of your minions, given to your first raise; a building at level '+CARRY_BUILD+'; a Riftborn piece at half its depth; or a heartforged piece with its lines at '+Math.round(CARRY_HF*100)+'%.')
    +'<p class="group-h">Bestiary</p>'+cxP('Defeat '+KNOW_AT+' of one kind of foe to study it: its drop table opens in the bestiary. Foes you have not met stay hidden, here and there.')
    +'<p class="group-h">Mastery</p>'+cxP('Keep killing one kind of foe and you master it. Elites count as their base kind. New Game+ keeps the bestiary, so mastery carries over.')+cxP('Bosses, Tower wardens and secret masters need far fewer kills. With the '+SKILL_MODS.scholar.b[0]+' upgrade of Forbidden Lore every second kill counts twice. The bestiary shows each kind\'s tier and how far it is to the next.')
      +cxList(MASTERY.map(t=>cxRow(t.name,t.at+' kills'+(t.bossAt!=null?' ('+t.bossAt+' for bosses, Tower wardens and secret masters)':'')+'. '+masteryGives(t)+'.')))
    +'<p class="group-h">What the Ledger tells you</p>'+cxP('The better you know a kind of foe, the more its card tells you in battle; its intent\'s tooltip carries the detail. Each tier keeps what the ones before it show.')
      +cxList([cxRow('Unknown','What it will do next, and to whom.'),cxRow('Studied','About how hard its blow lands, after your damage reduction and ward, and whether it can crit.'),cxRow('Known','Its move after that, marked then likely, and its elite affixes explained.'),cxRow('Mastered','The damage of a boss\'s signature move, and on whom it falls.'),cxRow('Ledgered','The answers you still hold for boss moves and heavy blows on you.')])
      +cxP("The doors between rooms read the same way. When most of a gate's kinds are Studied, a fight or bloodied-arch door names the foes behind it, the elite and its affixes; when most are Known, their rows and levels too. Once the gate's master is Ledgered, its door names the signature move and what answers it.")
      +cxP('Orders always show what they would do now: Taunt how many planned blows it pulls, Bone Shield the ward it adds, Focus breaks this on a charging boss, and Execute on foes below 40% HP.')
    +'<p class="group-h">Lore</p>'+cxP('The Ledger tells its story in four acts as you play, and '+LORE_PAGES.length+' torn pages tell its history in order. Bosses ('+pct(PAGE_CHANCE.boss)+'), Tower wardens ('+pct(PAGE_CHANCE.warden)+'), elites ('+pct(PAGE_CHANCE.elite)+') and sealed coffers ('+pct(PAGE_CHANCE.coffer)+') may hold the next page, and secret masters always do; page N waits until level '+PAGE_LV(0)+' + 3 per page. Read them on the Lore page.')
    +'<p class="group-h">Saving</p>'+cxP('The game saves itself after every action. Settings holds '+SLOTS_N+' save slots, save codes and save files, and the first save of each day is kept as a backup ('+BAK_N+' days back).')
    +'<p class="group-h">Ranks</p>'+cxList(RK.map((R,i)=>cxRow('Rank '+RANKS[i],(i===ABBEY?'Vane Abbey alone, opened by its keys':'Your rank at level '+R.unlock+'+')+'. Rank '+RANKS[i]+' foes have '+R.hp+'x HP and '+R.atk+'x attack, give '+R.xp+'x XP and are '+R.pen+'% harder to raise.')));
  if(k==='raising') return cxP('After a room, every foe that fell leaves a body. Raising one costs mana and can fail: the chance starts at '+RAISE_BASE+'% and rises with Will ('+RAISE_WILL+'% a point), your level above the body\'s, gear, the Ossuary and Master of Bones. Deeper ranks are harder to raise; elites cost '+RAISE_ELITE+'% and bosses '+RAISE_BOSS+'%. Each boss already in your army or Reserve takes '+RAISE_BOSS_EACH+'% more off a boss body. Odds stay between '+RAISE_MIN+'% and '+RAISE_MAX+'% ('+SALT_CAP+'% with salts).')
    +cxP('Grave Salts add '+SALT_BONUS+'% to one attempt. A wounded straggler between rooms can be raised for free at +'+STRAGGLER_BONUS+'%. Bodies you do not raise before moving on are gone. "Raise the best" on the raise screen tries every body, most valuable first.')
    +'<p class="group-h">How the chance is made</p>'+cxList([cxRow('Adds','Each Will point adds '+RAISE_WILL+'%; each level you stand above the body '+RAISE_LV+'% (and it takes '+RAISE_LV+'% per level below it); Raise chance on gear; each rank of Master of Bones 4%; each Ossuary level '+B_OSS+'%; the '+OMENS.paletide.name+' '+OMEN_RAISE+'%; and its kind\'s mastery: '+MASTERY.filter(t=>t.raise).map(t=>t.name+' '+t.raise+'%').join(', ')+'.'),
      cxRow('Takes away','By the body\'s rank: '+RK.map((R,i)=>RANKS[i]+' '+R.pen+'%').join(', ')+'. An elite '+RAISE_ELITE+'% more, a boss '+RAISE_BOSS+'%. Each boss already in your army or Reserve takes '+RAISE_BOSS_EACH+'% more off a boss body.'),
      cxRow('Caps','The total stays between '+RAISE_MIN+'% and '+RAISE_MAX+'%. Grave Salts add '+SALT_BONUS+'% ('+SENSE_SALT+'% with '+SKILL_MODS.thrift.b[0]+') and may lift it to '+SALT_CAP+'%. You carry up to '+SALT_MAX+'; the market sells them, and Buy max takes as many as you can carry and afford.'),
      cxRow('How it died','A body\'s condition adds or takes: '+Object.keys(CORPSE_CONDS).map(k=>CORPSE_CONDS[k].name+' '+(CORPSE_CONDS[k].raise>0?'+':'')+CORPSE_CONDS[k].raise+'%').join(', ')+'.'),
      cxRow('One soul per boss',SOUL_BOUND),
      cxRow('First raise','The first raise of a new save always answers.'),
      cxRow('Mana','8 mana, 3 more per rank of the body and 4 more for a boss. Corpse Thrift, '+SKILL_MODS.mastery.b[0]+' and '+FLAGS.cheapraise.split(':')[0]+' make it cheaper; a straggler costs nothing.')])
    +'<p class="group-h">How they died</p>'+cxP('How a foe dies marks its body. Each body has at most one condition, the first that fits in this order. It changes the raise chance, and the minion rises with the condition\'s trait in place of its random one (a boss still rolls a second trait, and an elite still keeps an affix).')
    +cxList(Object.keys(CORPSE_CONDS).map(k=>{ const K=CORPSE_CONDS[k], T=TRAITS[K.trait]; return cxRow(K.name,K.when+' Rises '+T.name+': '+T.desc,(K.raise>0?'+':'')+K.raise+'%'); }))
    +cxP('Minions keep the level they had, share half of each room\'s XP, and grow up to two levels above you. One downed in a fight shatters when the room ends '+SHATTER_BASE+'% of the time, '+SHATTER_WILL+'% less per Will point (never below '+SHATTER_MIN+'%); Grave-bound minions, the '+FLAGS.bonebank.split(':')[0]+' power and siege nights stop it. Otherwise it binds back together. Released or shattered gear-bearers return their gear to your bag.')
    +'<p class="group-h">Memorial</p>'+cxP('A minion that shatters or falls on a raid is written into the Memorial on the Ledger tab; the released are not. Once a day, in town, honour one of the Greater or older for about the gold of one Bone Altar level: the living army has +'+Math.round(MEM_HP*100)+'% max HP until dawn.')
    +cxP('In town you may also carve a headstone over any name there and raise it tier by tier with gold. The first tier costs '+HEAD_GOLD+' gold and each further tier of that stone costs '+HEAD_GROW+' times the last. Every tier of every headstone gives your minions about +'+(HEAD_K*100)+'% max HP for good, less and less the more you carve, never past +'+Math.round(HEAD_CAP*100)+'% in all.')
    +cxP('You may also raise a mausoleum over a name there, at most '+MAUS_MAX+', for '+MAUS_COST.join(', ')+' gold in turn. Each gives every minion +'+Math.round(MAUS_K*100)+'% max HP and attack for good, kept through New Game+.')
    +cxList([cxRow('Army slots','1, plus one per 2.5 Will, one per 4 levels, gear and the Crypt. At most '+ARMY_CAP+', plus the Crypt\'s levels.'),cxRow('Gear-bearers','Armed foes (marked Armed) can wear a weapon, armor and relic from your bag once raised.'),cxRow('Bone Altar','Gold raises a minion one level at once, never past your level + 2.'),
      cxRow('Reserve','Opens with the Town tab: '+RESERVE_BASE+' places, +'+RESERVE_CRYPT+' per Crypt level. Benched minions do not fight, take damage or earn XP, and keep their gear. Moving one is free, in town; a full army can raise straight into it.')])
    +'<div class="btns"><button class="btn small" data-a="cx" data-k="army">Army</button><button class="btn small" data-a="cx" data-k="reserve">Reserve</button><button class="btn small" data-a="cx" data-k="fusion">Fusion</button></div>';
  if(k==='faith') return cxP('Once '+OPEN_AT.faith+' gates are cleared, from level '+FAITH_LV+', the Pantheon on the Town tab takes an oath to one of five Old Gods, or to none (the Profane path). Devotion is earned by deeds your god likes; every '+DEV_STEP+' points is a rank, up to '+DEV_RANKS+', and each rank opens a boon. Each god asks a vow: break it and you lose a rank and that day\'s devotion (once a day). Renouncing costs 100 gold per level and starts devotion over. Swearing and renouncing happen in town.')
    +cxP('In about '+pct(FAITH_EVENT)+' of the events between rooms a sworn necromancer meets a shrine: their own god\'s (pray: heal, refill mana, +'+DEV_SHRINE+' devotion), or another god\'s, which offers a conversion (that god, keeping '+pct(CONVERT_KEEP)+' of your devotion points). The Profane may desecrate another god\'s shrine instead.')
    +cxList(GODS.map(k=>{ const F=FAITH[k]; return cxRow(F.name,F.domain+'. '+F.about+'<br><b>Vow:</b> '+F.vow+'<br><b>Deeds:</b> '+F.deeds+BOONS[k].map((b,i)=>'<br><b>Rank '+(i+1)+':</b> '+b.t+'.').join('')+'<br><b>Omens:</b> '+godOmens(k).map(o=>OMENS[o].name).join(', ')+'.<br><b>Temple chapel:</b> '+CHAPELS[k].name+': '+CHAPELS[k].d+'.<br><b>The town:</b> '+GOD_TOWN[k]+'.',faithOf()===k?'Sworn':''); }))+godsReachCx();   /* R43 (game-pantheon.js) */
  if(k==='omens') return cxP('Once you have cleared a gate, about '+pct(OMEN_CHANCE)+' of dawns bring an omen. It lasts the whole day and touches every gate, the Tower and the Rift, but never a siege or a Trial. Today: '+(omen()?OMENS[omen()].name:'no omen')+'.')
    +cxP('A sworn necromancer sees tomorrow\'s omen a day ahead. Once a day they may spend '+CALL_COST+' devotion (a rank, or the points past rank '+DEV_RANKS+') to call one of their god\'s two omens for tomorrow, or to ward off the omen foreseen. The Temple at level 5 makes one call a week free. The Profane cannot ward, but once a week calls a random omen for free. Long Night, Rot Bloom and Choir Night never come at dawn: only a god calls them.')
    +cxList(Object.keys(OMENS).map(o=>cxRow(OMENS[o].name,OMENS[o].desc+(OMENS[o].god?' Only '+FAITH[OMENS[o].god].short+' calls it.':''),omen()===o?'Today':forecast()&&forecast().id===o?'Tomorrow':'')));
  if(k==='roles') return cxP('Every creature, yours or the enemy\'s, has one of four roles.')+cxList(Object.keys(ROLES).map(r=>cxRow(ROLES[r].label,ROLES[r].text+' '+CDX_ROLE[r])))
    +'<p class="group-h">Rows</p>'+cxP('Every fighter stands in the front row or the back row. Your vanguards and reapers start in front; strikers, menders and you stand at the back. Out of battle, move a minion forward or back on the Army tab. Among foes, bosses, vanguards and reapers stand in front.')
    +cxList([cxRow('Melee','Vanguards and reapers fight up close. While the other side has anyone standing in its front row, they can only strike that row. So enemy melee cannot reach you while one of your minions holds the front, and your vanguards and reapers hit the weakest foe in front when your target stands at the back.'),
      cxRow('Reach','Strikers, menders and bosses reach any row, with the usual odds. Your Strike, skills and ultimate always hit the foe you choose.'),
      cxRow('Back-row melee','A vanguard or reaper you move to the back row is safe from enemy melee while your front holds, but it strikes over the line for only '+pct(BACK_MELEE)+' of its damage, cleave included.'),
      cxRow('Soul Tether',TETHER_TXT+' A broken front leaves you bare, so keep someone sturdy in it.'),
      cxRow('What ignores rows','Taunt pulls every blow onto your vanguards, wherever they stand. Cleaves, blasts and other splash damage hit every row, and so do boss moves.')]);
  if(k==='minions') return cxP('What each body rises with at its gate\'s base foe level, before Will, Grave Pact, gear, traits and evolution. Every level adds '+pct(LV_HP)+' HP and '+pct(LV_ATK)+' attack. A raised elite has x1.5 HP and x1.3 attack; a raised boss x3.2 HP and x1.4 attack.')
    +DUNGEONS.map((D,di)=>{ const lv=RK[di].lv, list=D.mobs.map(t=>({n:t[0],role:t[1],hf:t[2],af:t[3],boss:false})).concat([{n:D.boss[0],role:D.boss[1],hf:1,af:1,boss:true}]);
      return '<p class="group-h">'+D.name+' &middot; Lv '+lv+'</p>'+cxList(list.map(x=>{ const met=!!(S.kills&&S.kills[x.n]); if(!met) return cxRow('???','Not met yet.');
        const st=mobStats(di,lv,x.hf,x.af,x.boss,false); return cxRow(x.n,'HP '+st.hp+' &middot; ATK '+st.atk+(x.boss?' &middot; boss':''),ROLES[x.role].label); })); }).join('');
  if(k==='traits') return cxP('Each evolution stage also shows on the minion: Greater a darker outline, Elder a glow in its role\'s colour, Ancient a tenth larger with motes about it, Eternal a halo.')+cxP('Every raised minion rolls one trait (bosses two). It evolves at set levels above the level it was raised at; each stage adds its own buff and one more trait. A raised elite also keeps one of its affixes as a trait. Fusion can stack traits up to '+FUSE_TRAITS+'.')
    +cxList(STAGES.slice(1).map((n,i)=>cxRow(n.trim(),fxText(STAGE_FX[i+1])+' and one more trait.','+'+EVOLVE_AT[i+1]+' levels')))
    +cxList(['commander'].concat(TRAIT_IDS,AFFIX_TRAITS,DEATH_TRAITS).map(t=>{ const from=AFFIX_IDS.filter(a=>AFFIX[a].trait===t).map(a=>AFFIX[a].name), died=Object.keys(CORPSE_CONDS).filter(k=>CORPSE_CONDS[k].trait===t).map(k=>CORPSE_CONDS[k].name); return cxRow(TRAITS[t].name,TRAITS[t].desc+(from.length?' Kept from '+withArticle(from.join(' or '))+' elite.':'')+(died.length?' Rises from '+withArticle(died.join(' or ').toLowerCase())+' body.':'')); }));
  if(k==='affixes') return cxP('About one foe in ten is an elite: '+pct(.5)+' more HP, 30% more attack, more XP, gold, trophies and better drops, and harder to raise. Every elite carries a named affix, two in the '+DUNGEONS[3].name+' and deeper and from Tower floor 50.')
    +cxList(AFFIX_IDS.map(a=>cxRow(AFFIX[a].name,AFFIX[a].desc+' Raised, it becomes '+TRAITS[AFFIX[a].trait].name+': '+TRAITS[AFFIX[a].trait].desc)));
  if(k==='bosses') return cxP('While a move gathers (Charging), the units it will land on are marked Threatened, and on the battle stage the boss draws back for the blow and a red ring marks the ground under them.')+cxP('Every gate boss fights with a move set: two or three moves it uses in turn every few turns in place of attacking, shown on its card once Known ("Next: ..."). Moves marked telegraphed are announced a turn ahead (Charging): soak a blow with Bone Ward, or freeze the boss with Grave Chill to cancel the move. A boss calls at most '+SUMMON_CAP+' helpers a fight. Some bosses also bring a hazard, a rule for the whole room while they stand. Tower wardens bring a signature move of their own beside the gate move they borrow (Abaddon all of them, abyssal wardens two); wardens move a turn sooner from floor 50 and grow wrathful after turn 8: every turn after that they hit 7% harder (12% on floor 100).')
    +cxP('At '+pct(PHASE_AT)+' HP a boss (from the Sunken Crypt on, and every Tower warden) enters its second phase: its moves come a turn sooner and every move is telegraphed. A gate boss turns its fight with a twist of its own; wardens and secret masters alternate their moves with Sundering Blow. Taunt sends that blow at a vanguard, and a Focus crit breaks any charging move.')
    +'<p class="group-h">Gate bosses</p>'+cxList(DUNGEONS.map(D=>{ const n=D.boss[0], met=metName(n); return cxRow(met?n:'An unmet boss',met?bossKitTxt(n):'Meet it to learn its moves.',D.name); }))
    +SIEGE_BOSSES.map((n,i)=>cxRow(n,bossKitTxt(n)+(SBOSS_PASSIVE[n]?'. '+SBOSS_PASSIVE[n][0]+': '+SBOSS_PASSIVE[n][1]:''),i?'Sieges, tier '+(i+2):'Sieges')).join('')
    +cxRow('The rival','Royal Decree, and a second move shaped by the bodies they stole: mostly vanguards bring '+BOSS_ABIL.rampart.name+', strikers '+BOSS_ABIL.called.name+', menders '+BOSS_ABIL.blackmass.name+', reapers '+BOSS_ABIL.harvest.name+'.','Challenges')
    +'<p class="group-h">Moves</p>'+cxList(Object.keys(BOSS_ABIL).map(id=>{ const A=BOSS_ABIL[id], own=Object.keys(BOSS_KIT).filter(n=>BOSS_KIT[n].moves.includes(id)), gi=GATE_ABIL.indexOf(id);
      const who=id==='sunder'?'Wardens and secret masters, second phase':id==='mirror'?'The Pale Sovereign, second phase':WARDEN_SIG.includes(id)?'A Tower warden':id==='otherhalf'?'Abaddon, King of Hell':own.length?own.map(n=>n===SIEGE_BOSS||metName(n)?n:'An unmet boss').join(', '):Object.values(RIVAL_MOVE).includes(id)?'The rival':gi>=0?DUNGEONS[gi].name:'';
      return cxRow(A.name,A.desc+' Every '+A.every+' turns.',(A.warn?'Telegraphed &middot; ':'')+who); }))
    +'<p class="group-h">Second phases and hazards</p>'+cxList(Object.keys(TWISTS).map(t=>cxRow(TWISTS[t].name,TWISTS[t].desc,'Second phase')).concat(Object.keys(HALVES).map(t=>cxRow(HALVES[t].name,HALVES[t].desc,'A secret master at half HP'))).concat(Object.keys(HAZARDS).map(h=>cxRow(HAZARDS[h].name,HAZARDS[h].desc,'Hazard'))))
    +(()=>{ const met=SECRET.map((B,i)=>({B,i})).filter(x=>metName(x.B.name)); if(!met.length) return '';
      return '<p class="group-h">Secret masters</p>'+cxP('Some gates hide an older master. Once a gate is cleared, its boss room very rarely holds that master instead, a little more often on harder difficulty and each time it stays away. It is never weaker than you, fights with the strength of the hardest gate open to you, and grows tougher the further you stand past that gate. It enters its second phase at once and acts faster, alternating its own moves with Sundering Blow, and at half HP a second rule wakes. It pays four times the XP and gold, two legendaries and its heart, and its title.')
        +cxList(met.map(x=>cxRow(x.B.name,'The secret master of the '+DUNGEONS[x.i].name+'. '+bossKitTxt(x.B.name)+'.',T_('secret_'+x.i)?'Slain':'Met'))); })();
  if(k==='kits'){ const who=K=>Object.keys(KIT_OF).filter(n=>KIT_OF[n]===K&&metName(n));
    return cxP('Every kind of foe has a kit: one rule of its own. Bosses, the rival and secret masters have none. A foe card shows "Kit ?" until you have studied its kind; then it names the kit and its rule. Known kinds also show what the kit does this turn, and Ledgered kinds the answer.')
      +'<p class="group-h">The sixteen kits</p>'+cxList(KIT_IDS.map(K=>{ const w=who(K); return cxRow(KITS[K].name,KITS[K].rule+' Answer: '+KITS[K].ans+(w.length?' Carried by '+w.join(', ')+'.':'')); }))
      +'<p class="group-h">The Undone</p>'+cxP('A foe killed by damage of a type it was weak to leaves an Undone body (+'+CORPSE_CONDS.undone.raise+'% to raise). The minion keeps an echo of its kind\'s kit at 60% strength; a charm carries it at '+Math.round(CHARM_K*100)+'% of that (see Charms).')
      +cxList(Object.keys(ECHO).map(K=>cxRow(KITS[K].name+' echo',echoTxt(K))))
      +spiritCxHTML()+'<p class="group-h">Charms</p>'+cxP('In town, '+CHARM_TROPHIES+' trophies of one kind you know (Known in the bestiary) and '+CHARM_GOLD+' gold a gate tier make a charm: it carries that kind\'s echo on any minion at '+Math.round(CHARM_K*100)+'% of an Undone body\'s, one charm each. Charms move freely in town and come back to the pouch when a minion leaves or shatters; fusion keeps the stronger one. A charm of a Ledgered kind is half again as strong.')
      +consCxHTML()+linesCxHTML()+gardenCxHTML()+apprCxHTML()
      +'<p class="group-h">Gear-bearer powers</p>'+cxP('A unique worn by a gear-bearer gives it its own version of the unique\'s power, at about '+Math.round(MF_K*100)+'%. Powers that mean nothing on a minion give +'+Math.round(MF_STAT*100)+'% HP and attack instead.')
      +cxList(Object.keys(MINION_FLAG).map(f=>cxRow(FLAGS[f].split(':')[0],MINION_FLAG[f])))
      +'<p class="group-h">Elder actives</p>'+cxP('From Elder each minion has an active for its role, used from the battle bar as an order: it costs your action, once a room (twice from Eternal; Ancient makes it half again as strong).')
      +cxList(Object.keys(ACTIVES).map(r=>cxRow(ACTIVES[r].name,ACTIVES[r].desc,ROLES[r].label)))
      +'<p class="group-h">Specializations</p>'+cxP('At Elder each minion also picks one of two specializations for its role, for good.')
      +cxList(Object.keys(SPECS).map(k=>cxRow(SPECS[k].name,SPECS[k].desc,ROLES[SPECS[k].role].label)))
      +'<p class="group-h">Kills and names</p>'+cxP('Every minion counts its kills, and the Memorial keeps the count. At '+NAME_AT+' kills its name is written into the Ledger: +'+Math.round(NAME_K*100)+'% HP and attack for every minion of its role, for good, even after it falls ('+NAME_MAX+' names at most).')
      +'<p class="group-h">Sweep</p>'+cxP('A gate you have cleared on Normal at least '+SWEEP_CLEARS+' times can be swept from its card on a Normal, uncursed day once you stand '+SWEEP_LV+' levels above its advice. A sweep costs one watch and wins every room at once: kill XP at '+Math.round(SWEEP_XP*100)+'%, gold, trophies, gear, bestiary kills and quest progress as usual; nothing is raised, and there are no events, doors or records. A secret master or the rival stops the sweep at the boss room, and you fight it.'); }
  if(k==='nemeses') return cxP('A foe that downs one of your Greater or older minions and is still standing when the room ends (you fell or fled) may live on as a nemesis: '+Math.round(NEM_CH*100)+'%, and '+Math.round(NEM_STAGE*100)+'% more for each stage of its victim past Greater. The Ledger gives it a name and the name of its first victim.')
      +cxList([cxRow('What it carries','One level above its room for every minion it has downed and every week it lives. The best trait of its victims (the victim keeps it). A second kit from its gate once it has downed '+NEM_KIT2+'.'),
        cxRow('Where it waits','In its own gate, behind a sigil-marked door that shows up once a run. The door is always read, whatever you know of the gate. At most '+NEM_MAX+' nemeses live at once; a new one pushes out the weakest.'),
        cxRow('Arch-nemesis','Once it has downed '+NEM_ARCH+' of yours. At half HP it eats the trait it stole and heals '+Math.round(NEM_ARCH_HEAL*100)+'%, once.'),
        cxRow('Avenged','Killing it pays '+NEM_TRO+' more trophies and one roll on its gate boss\'s table. Its body rises Avenged: +'+NEM_RAISE+'% to raise, and it brings the stolen trait home. Its victims\' headstones in the Memorial say when, and where.')])+spkTouches('nemeses')
      +((S.nem||[]).length?'<p class="group-h">Alive now</p>'+cxList(S.nem.map(n=>cxRow(n.name,nemTitle(n)+'. '+(nemOut(n)?'On the road at '+nodeName(nemNode(n)):DUNGEONS[n.g].name)+', Lv +'+nemUp(n)+'.',n.arch?'Arch-nemesis':''))):'');
  if(k==='types'){ const pc=v=>Math.round(Math.abs(v)*100)+'%', prof=(res,hits)=>{ const w=DT_IDS.filter(t=>res[t]<0), r=DT_IDS.filter(t=>res[t]>0); return (w.length?'Weak to '+w.map(t=>DTYPE[t].name+' (+'+pc(res[t])+')').join(', ')+'. ':'')+(r.length?'Resists '+r.map(t=>DTYPE[t].name+' (-'+pc(res[t])+')').join(', ')+'. ':'')+'Strikers deal '+DTYPE[hits].name+'.'; };
    return cxP('Every hit has one of five damage types: Physical, Shadow, Frost, Fire and Rot. Where foes stand decides what they are weak to and what they resist. A weakness adds to the damage, a resistance takes from it, once, after armor and before any shield. Armor and resistance are separate: piercing beats armor, the right type beats resistance.')
      +cxP('In a fight each hit shows its type: its number takes the type\'s colour and glyph, a hit on a weakness reads Weak and cracks, a resisted one reads Resisted. On the battle stage frost throws shards, fire embers, rot a mist and shadow ink.')
      +'<p class="group-h">Your damage</p>'+cxList([cxRow(DTYPE.phys.name,'Strike, Echo, Hellfire, Cleave, Bone Spear and its Splinter, Thorns, Barbed Hide, the Spiked and Volley marks, bleeding, and every minion hit without a typed trait.'),
        cxRow(DTYPE.shad.name,'Soul Siphon and Chorus, Reap, Death\'s Toll, and Bloodfiend minions.'),
        cxRow(DTYPE.frost.name,'Grave Chill, the Deep Winter capstone, and Rimeborn, Glaciermaul and Shatterwrought minions (Shatterwrought alternates frost and fire).'),
        cxRow(DTYPE.fire.name,'Burns, and Cinderborn and Pyreheart minions.'),
        cxRow(DTYPE.rot.name,'Corpse Explosion, poison and blight, and Venomous, Necrotic, Plaguebearer and Witchrot minions.')])
      +'<p class="group-h">Where foes stand</p>'+cxList(DUNGEONS.map((D,i)=>cxRow(D.name,prof(GATE_RES[i],GATE_HITS[i]))).concat([cxRow('The Hell Tower',prof(TOWER_RES,TOWER_HITS)),cxRow('The Rift','Each depth has one weakness and one resistance, the same every time, shown before you enter. Strikers deal '+DTYPE[GATE_HITS[5]].name+'.'),cxRow('Sieges',prof(SIEGE_RES,SIEGE_HITS)+' The living have no resistances.'),cxRow('Trials','As the gate the Trial is set in.')]))
      +'<p class="group-h">Your defenses</p>'+cxList([cxRow('Resistance lines','Armor can roll Fire, Frost, Rot or Shadow resistance as a bonus line. Each takes that much from hits, burns and wounds of its type, up to '+pc(RES_CAP)+'. Physical damage has no resistance line: Constitution, armor sets and titles cover it.'),
        cxRow('Damage lines','Weapons and relics can roll Fire, Frost, Rot or Shadow damage as a bonus line: that much more damage of the type from you and your army.'),
        cxRow('Typed minions','A minion with Rimeborn resists frost, Cinderborn fire, Venomous or Necrotic rot, each by '+pc(TRAIT_RES.rimeborn[1])+'.'),
        cxRow('What hits you','Vanguards and menders hit physical; strikers hit with their place\'s type. Frost-touched elites hit frost and chill, Burning elites hit fire and burn. Cinder Wave and Volatile bodies are fire, poison and blight are rot, bleeding is physical.')])
      +'<p class="group-h">Omens</p>'+cxP(OMENS.ironrain.name+': foes also resist '+pc(IRON_PHYS)+' of physical damage. '+OMENS.soulstorm.name+': your shadow damage is '+pc(STORM_SHAD-1)+' stronger.')+wxCxHTML(); }
  if(k==='status') return cxP('Damage over time ticks at the end of each turn, ignores ward and armor, and wears off when you leave the room. A new dose of the same kind refreshes it rather than stacking. A Healing Draught cures you; Dark Mending cures your whole side. Foes with the Warded affix and minions with the Warded trait are immune.')
    +cxList(Object.keys(DOTS).map(d=>cxRow(DOTS[d].name,CDX_DOT[d])))
    +'<p class="group-h">Other effects in a fight</p>'+cxList([cxRow('Frozen','From Grave Chill (1 turn, 2 at rank 3) and Soul Prison (2 turns, bosses 1). The foe skips its turn; a charging move is lost.'),cxRow('Cursed','From Curse of Frailty and Soul Prison. The foe takes more damage from everything.'),
      cxRow(CONDS.chilled.name,'From Grave Chill at rank 2 and up, even when a boss resists the freeze. '+CONDS.chilled.desc+' 2 turns.'),
      cxRow(CONDS.sundered.name,'From your vanguards (1 hit in 10), Crushing minions, the Bigger Bang upgrade, and on your side from Sundering elites and the Sundering Blow. '+CONDS.sundered.desc+' 2 turns.'),
      cxRow(CONDS.hexed.name,'From Curse of Frailty at rank 3 and Hexing minions, and on your side from Hexing elites and the Whisper Choir. '+CONDS.hexed.desc+' 2 turns. Hexed, your skills hit 20% softer too.'),
      cxRow(CONDS.hasted.name,'From Unholy Frenzy at rank 3 (your army, 2 turns) and Swift minions (the first 2 turns of a fight), and on their side from Swift elites (the first 3 turns). '+CONDS.hasted.desc),
      cxRow('Shield','Soaks damage before HP. Foes get it from Bone Wall and the Shielded affix; your Bone Ward is capped at 60% of your max HP.'),cxRow('Silenced','From the Hymn of Silence. Your skills cannot be used for 2 turns.'),
      cxRow('Armor','Deeper foes wear armor that blunts every hit you and your army land: '+DIFF.armor.map((a,i)=>RANKS[i]+' '+pct(a)).join(', ')+', Tower '+pct(TW.armor)+'. Soul Siphon pierces '+pct(SIPHON_PIERCE)+', Bone Spear half (all of it with Impaler); Corpse Explosion, Reap and Death\'s Toll ignore it.')])
    +'<p class="group-h">Combos</p>'+cxP('Some effects feed each other. When one fires, the log says so and its name rises from the card.')+cxList(Object.keys(COMBOS).map(k=>cxRow(COMBOS[k].name,COMBOS[k].desc)));
  if(k==='skills') return cxP('One skill point per level. Each skill has '+SK_MAX+' ranks, and each rank needs '+SK_STEP+' more levels than the last. Active skills cost mana and have cooldowns that reset every room. At rank '+SK_MAX+' you choose one of two upgrades. Forgetting your skills in town refunds every point.')
    +cxList(SKILLS.map(s=>{ const M=SKILL_MODS[s.id]; return cxRow(s.name,[1,2,3].map(r=>'<b>Rank '+r+' (Lv '+skReq(s,r)+'):</b> '+s.desc(r)).join('<br>')+(M?'<br><b>Upgrades:</b> '+M.a[0]+' ('+M.a[1]+') or '+M.b[0]+' ('+M.b[1]+')':''),s.type==='active'?'Active &middot; '+s.cost+' mana &middot; cooldown '+s.cd:'Passive'); }))
    +'<p class="group-h">Soul Siphon and Souls</p>'+cxP('Soul Siphon (key 2, '+siphonCost()+' mana) pierces '+pct(SIPHON_PIERCE)+' of foe armor, drains twice as hard from a foe below '+pct(SIPHON_LOW)+' HP, heals you for '+pct(SIPHON_HEAL)+' of what it drains ('+pct(SIPHON_HEAL_LD)+' with Lifedrain), and harvests a Soul. Every elite or boss that falls also gives a Soul. You hold up to '+SOUL_MAX+', and they last for the whole run.')
    +'<p class="group-h">Signatures</p>'+cxP('From level '+SGN_LV+', the path with the most skill points (at least '+CAP_MIN+'; a tie goes to the path you chose) gives its signature: one more active, '+SGN_COST+' mana, once a room, and it does not use your turn (key T). Forget your skills and lean another way to change it.')+cxList(Object.keys(SGN).map(p=>cxRow(SGN[p].name+' ('+PATHS[p].name+')',SGN[p].desc(),sgnPath()===p?'Yours':'')))
    +'<p class="group-h">Runes</p>'+cxP('A rune slots into an active skill and changes how it works; each active has two. Tower wardens leave their two runes the first time they fall ('+RUNE_WARDEN+'% after), each secret master one, Rift guardians '+RUNE_GUARD+'% of the time. A rune you already hold crumbles into '+RUNE_DUST+' bone dust. Swap them for free in town on the Skills tab.')+cxList(RUNE_IDS.map(id=>cxRow(RUNES[id].name+' ('+SKILL[RUNES[id].sk].name+')',RUNES[id].desc,runeOwned(id)?'Found':'')))
    +'<p class="group-h">Ultimates</p>'+cxP('From level '+ULT_LV+', choose one ultimate on the Skills tab (switch for free in town). With '+SOUL_MAX+' Souls, unleash it in battle with R; it uses your turn and all your Souls.')
    +cxList(Object.keys(ULTS).map(id=>cxRow(ULTS[id].name,ULTS[id].desc,S.player.ult===id?'Chosen':'')));
  if(k==='orders') return cxP('Once per room, each kind of minion in your army can be given one order. Orders are free and do not use your turn.')+cxP('Every foe card shows what that foe will do on its turn: whom it attacks, whom it mends, or the move a boss is about to use. It does exactly that, unless its target falls first, Taunt pulls it onto a vanguard, or you freeze it, which costs it the action.')+cxList(Object.keys(CMDS).map(r=>cxRow(CMDS[r].name,CMDS[r].desc,ROLES[r].label+'s')).concat([cxRow(GUARD.name,GUARD.desc+' Unlike Taunt, it covers boss moves, but only the one blow, and the vanguard must stand in the front row.','Vanguards')]));
  if(k==='gates') return cxP('Six gates of four rooms each, the last holding the boss. Clearing a gate pays bonus XP and, the first time, a page of the story.')
    +cxP('A cleared gate can be entered on a harder difficulty, picked on its card: '+HEAT.slice(1).map(h=>h.name+' (foes x'+h.foe+'; XP x'+h.xp+', gold x'+h.gold+', gear x'+h.drop+')').join(', ')+'. Each opens after clearing the one below. On a cursed day the curse feeds on it: a further x'+DAMNED_FOE+' to foes, x'+DAMNED+' to rewards. A Nightmare clear marks the gate\'s card and earns that gate\'s Nightmare title.')
    +cxP('Each harder difficulty also adds a rule and keeps the rules below it. Elites the rules add drop as elites, but carry the gate\'s unique only at an ordinary foe\'s odds.')+cxList(HEAT.slice(1).map(h=>cxRow(h.name,h.rule)))
    +cxP('Each gate card shows a star for every difficulty you have cleared it on and your fastest clear. Details opens its boss, how many of its foes you have studied, its gear tiers and its clear bonus.')
    +cxP('Each difficulty chip shows the hero level from which most necromancers clear the gate on it (Hard/Brutal/Nightmare: '+DUNGEONS.map((D,i)=>RANKS[i]+' '+[1,2,3].map(h=>tierRec(i,h)).join('/')).join(', ')+').')
    +cxP('On Normal, a gate far below you pays less: kill XP, gold and the clear bonus stay full until you stand about '+DIFF.farmFrom+' levels past its recommended level, then fall to '+pct(DIFF.farmMin)+' at about '+DIFF.farmTo+' levels past; the gate card says when it applies. A first clear, a cursed gate and every harder difficulty pay in full, and gear drops never shrink.')
    +cxList(DUNGEONS.map((D,i)=>{ const mobs=D.mobs.map(m=>metName(m[0])?m[0]+' ('+ROLES[m[1]].label.toLowerCase()+(isArmed(m[0])?', gear-bearer':'')+')':'???').join(', ');
      return cxRow(D.name,(i===ABBEY?'Opens by either of its keys (the deep route or the secret route)':'Opens at level '+RK[i].unlock)+', recommended from level '+gateRec(i)+'. Armor '+pct(DIFF.armor[i])+'. Clear bonus '+RK[i].clear+' XP.<br><b>Foes:</b> '+mobs+'<br><b>Boss:</b> '+(metName(D.boss[0])?D.boss[0]+', '+(i===ABBEY?'three pages of moves':BOSS_ABIL[GATE_ABIL[i]].name):'???')+(secretHinted(i)?'<br><i class="dim">'+SECRET[i].hint+'</i>':''),'Rank '+RANKS[i]); }));
  if(k==='tower') return cxP('Opens once '+OPEN_AT.tower+' gates are cleared, from level '+TW.unlock+'. One fight per floor and a warden every tenth floor, each carrying a unique: guaranteed the first time, '+pct(TW.repeat)+' after (as gold while you carry one). Floors you clear become checkpoints every ten floors. Past floor 100 the Abyss never ends, and each tenth floor pays gold and a legendary. Tower foes wear '+pct(TW.armor)+' armor. A minion raised in the Tower stands like a '+DUNGEONS[5].name+' minion of its level, '+Math.round(TW_MINION*100)+'% stronger for each floor it fell on.')
    +cxList(TW_BOSS.map((n,i)=>{ const f=(i+1)*10, seen=S.tower.best>=f-10; return cxRow(seen?n:'???','Floor '+f+' &middot; recommended level '+recLv(f)+(seen?' &middot; '+wardenKit(f).map(m=>BOSS_ABIL[m].name).join(', '):''),S.tower.best>=f?'Defeated':''); }));
  if(k==='gear') return cxP('You wear a weapon, armor and a relic. Gear-bearer minions can wear them too. On a minion, attack, strength, crit, Siphon and intelligence add to its attack; HP, constitution, ward, mana and will add to its HP; minion power works as usual.')
    +cxList(TIERS.map((t,i)=>cxRow(t,i===5?'One per gate boss and Tower warden. Fixed stats and a unique power. A unique you already carry never drops again: you get ordinary gear (or gold, from a warden) instead. Cannot be sold, salvaged or enchanted, and ignores the bag limit. Gold, bone dust and its boss\'s hearts awaken it instead.':(ROLL_LINES[i]?'Up to '+ROLL_LINES[i][0]+' bonus line'+(ROLL_LINES[i][0]>1?'s':'')+', each rolled at '+pct(ROLL_LINES[i][1])+'.':'')+' Salvages for '+(DUST_TIER[i]||0)+' bone dust, plus 1 per two bonus lines.',i===5?'':'Tier '+(i+1))))
    +'<p class="group-h">Working on gear</p>'+cxList([cxRow('Reforge','Re-rolls every bonus line for '+pct(REFORGE_COST)+' of the merchant price in gold. Always leaves at least one line.'),cxRow('Enchant','Spends bone dust to add one bonus line to a piece with room for it, or to re-roll one line you choose.'),
      cxRow('Temper','Gold moves one bonus line '+pct(TEMPER_STEP)+' of the way to its best roll (at least 1 more). Each temper on the same piece costs '+pct(TEMPER_GROW-1)+' more than the last; re-rolling a line does not reset it. Not for uniques.'),
      cxRow('Awaken',AWAKEN_TXT+' Five ranks of a Rat Warren unique cost about '+Math.round(awakenTotal(0)/1000)+'k gold, of a Throne of Ash unique about '+Math.round(awakenTotal(5)/1000)+'k. "Sell all" keeps the hearts your uniques still need.'),
      cxRow('Salvage','Breaks a piece into bone dust.'),cxRow('Lock','A locked piece cannot be sold, salvaged or discarded until you unlock it.'),cxRow('Sell','Gear sells for a quarter of the merchant price, plus a quarter more per bonus line.'),cxRow('Trophy forge',FORGE_N+' trophies from one gate (a boss heart counts as 5) and some gold forge that gate\'s gear in the slot you choose. '+pct(MASTERWORK)+' come out a masterwork from the next gate.')]);
  if(k==='uniques') return cxP('Each gate boss and Tower warden has its unique. A gate boss leaves one drop for sure and a second '+pct(dropChances(true,false)[1])+' of the time, and each drop has the chance below to be its unique. Ordinary foes of the gate carry it at '+(UQ_MOB*100)+'% of the boss\'s odds, elites at twice that. A Tower warden gives its unique the first time and '+pct(TW.repeat)+' of the time after. A unique you already carry never drops again: you get ordinary gear instead.')
    +cxList(DUNGEONS.map((D,i)=>cxRow(D.name,'Boss '+(+UQ[i].toFixed(4))+'% per drop &middot; elite '+(+(UQ[i]*UQ_MOB*2).toFixed(4))+'% &middot; foe '+(+(UQ[i]*UQ_MOB).toFixed(4))+'%',metName(D.boss[0])?D.boss[0]:'')))
    +'<p class="group-h">Powers</p>'+cxP('Uniques carry one of these powers. Only worn gear counts.')+cxList(Object.keys(FLAGS).map(f=>{ const i=FLAGS[f].indexOf(':'), d=FLAGS[f].slice(i+1).trim(); return cxRow(FLAGS[f].slice(0,i),d.charAt(0).toUpperCase()+d.slice(1)); }));
  if(k==='sets') return cxP('Each gate\'s gear is a set, and its unique counts toward it. Ordinary Tower gear belongs to no set.')+cxList(SET_NAMES.map((n,i)=>cxRow(n,'<b>2 pieces:</b> '+buffTxt(SET_BONUS[i][2])+'<br><b>3 pieces:</b> '+buffTxt(SET_BONUS[i][3]),DUNGEONS[i].name)))
    +'<p class="group-h">Unique sets</p>'+cxP('The uniques form six sets of three: a weapon, an armor and a relic. Their bonuses are bigger than a gate set\'s, and a gate unique counts toward both its gate set and its unique set.')
    +cxList(USET.map((U,i)=>{ return cxRow(U.name,'<b>Pieces:</b> '+U.ids.map(id=>ITEM[id].name).join(', ')+'<br><b>From:</b> '+U.from+'<br><b>2 pieces:</b> '+buffTxt(U.b[2])+'<br><b>3 pieces:</b> '+buffTxt(U.b[3]),'Worn '+usetCount(i)+'/3'); }));
  if(k==='supplies') return cxList(DRINK_IDS.map(p=>cxRow(drinkDef(p).name,drinkDef(p).desc+' Key '+drinkDef(p).key+'.'+(POTIONS[p]?'':' Brewed only.'))).concat([cxRow('Belt','Carry up to '+BELT_MAX+' of each drinkable, one more at Forge level 2 and at level 3 (at most '+BELT_CAP+').')]))
    +'<p class="group-h">Brewing</p>'+cxP('Recipes at the market take trophy parts of a role (striker, reaper, mender, vanguard: the part word in a trophy\'s name) from a gate of a given rank or deeper, and a little gold; bone charms take spare boss hearts instead (never those a unique you hold still needs). Tower trophies count as the deepest gate. Up to '+BREW_STASH+' of each brew wait in your stash. On the Gates tab you arm one oil, one incense and one charm; each gate run takes one of each from the stash. A banner armed goes with each raid you order that day.')
    +cxList(BREW_IDS.map(id=>cxRow(BREWS[id].name,BREWS[id].desc+' Needs '+partsTxt(BREWS[id])+'.')))
    +cxList([cxRow('Grave Salts','+'+SALT_BONUS+'% chance on one raise. Carry up to '+SALT_MAX+'.'),cxRow('Brewing','Any '+BREW_N+' trophies brew a potion at the market.'),cxRow('Bone Altar','Pour gold on it to raise a minion one level, never past your level + 2.'),cxRow('Larger bag','+'+BAG_STEP+' slots per upgrade, '+BAG_COST.length+' upgrades. The bag starts at '+BAG_MAX+'.')]);
  if(k==='trade') return '<p class="group-h">Commissions</p>'+cxP('Once the town opens, the bounty board also carries '+COMM_N+' commissions each week: trophy parts from a gate, a heartforged piece, or a grown minion of a role. Filling one pays gold and bone dust; trophy orders pay '+COMM_TRO_K+' times the trophies\' price and more. They lapse when the week ends, filled or not.')
    +'<p class="group-h">Black market</p>'+cxP('A stall in the market that opens every seventh day from day '+BM_DAY+'. It trades without gold, but for one trade, and each trade once a week.')
    +cxList(Object.keys(BM_TRADES).map(k=>cxRow(BM_TRADES[k].name,'For '+BM_TRADES[k].take+'.')));
  if(k==='rooms') return '<p class="group-h">Doors</p>'+cxP('After each gate room you choose the next from two or three doors. The first is always an ordinary fight; the room before the boss leads only to the boss.')
    +cxList(Object.keys(DOORS).map(d=>cxRow(DOORS[d].name,DOORS[d].desc)))
    +'<p class="group-h">Between rooms</p>'+cxP('After '+pct(EVENT_CHANCE)+' of gate and Rift rooms (never the last, never in the Tower, a siege or a Trial) you find something. Walking past is always safe.')
    +cxList(Object.keys(EVENTS).filter(e=>!EVENTS[e].chain&&!EVENTS[e].rift).map(e=>cxRow(EVENTS[e].name,EVENTS[e].text+' Choices: '+EVENTS[e].opts.map(o=>o[1]).join(' or ')+'.'+(EVENTS[e].faith==='*'?' Only for a sworn necromancer, in about '+pct(FAITH_EVENT*SHRINE_OTHER)+' of events.':EVENTS[e].faith?' Only for those sworn to '+FAITH[EVENTS[e].faith].name+', in about '+pct(FAITH_EVENT*(1-SHRINE_OTHER))+' of events.':''))));
  if(k==='raids') return cxP('A raised elite can rise as a Commander ('+pct(CMD_ELITE)+'; a boss '+pct(CMD_BOSS)+'), and may become one when it evolves. Only elites and bosses can hold it, even through fusion. From the War table on the Gates tab, a Commander leads one to '+RAID_SQUAD+' followers (+1 per evolution, +1 for a boss) against a gate you have cleared. A raid is an order for tonight: the squad fights the rest of the day\'s runs with you and marches when the day ends, with whoever is still standing (no Commander, no raid). You can cancel the order any time before nightfall. Away overnight they keep their places in the army or the Reserve, so a siege raise cannot fill them, and at dawn they step back in. Only if those places are gone (a burned Crypt) do they wait at the gate.')
    +cxList([cxRow('Odds','Taken when the squad marches: its total attack and HP against the gate\'s foes, raised 10% per Commander evolution and 15% for a boss. Between '+pct(RAID_MIN)+' and '+pct(RAID_MAX)+'.'),cxRow('A night won at a gate',RAID_GOLD+'x a gate\'s gold, two or three pieces of gear from its table (never a unique) and '+(RAID_XP===.75?'three quarters':RAID_XP===.5?'half':pct(RAID_XP))+' of a level of XP for each member.'),cxRow('Loss','Each follower falls '+pct(RAID_LOSS)+' of the time (Grave-bound never do); its gear returns to your bag. The Commander always comes home.'),
      cxRow('Steps','Each night has three steps, each at the cube root of the odds: the Approach ('+pct(EXP_NO_VAN)+' less with no vanguard), the Fight ('+pct(EXP_NO_FIGHT)+' less with no striker or reaper; '+pct(EXP_FIGHTER)+' more per striker or reaper, at most '+pct(EXP_FIGHT_MAX)+'; '+pct(EXP_TYPE)+' more or less per minion whose type the gate is weak to or resists; '+pct(EXP_BOND)+' more for a bonded pair) and the Haul. A failed Approach loses the night and nothing else. A failed Fight ends the night: each follower may fall, but the Commander shields the first, once an expedition. A failed Haul halves what the squad carries; with no mender, each night\'s take is halved. A step stays between '+pct(EXP_STEP_MIN)+' and '+pct(EXP_STEP_MAX)+'.'),
      cxRow('Targets','A cleared gate (one or two nights). Today\'s cursed gate (one or two nights): steps '+pct(EXP_CURSE)+' harder, gold x'+EXP_CURSE_PAY+', two pieces of gear at most. Ten floors of the Hell Tower once your best is floor '+EXP_BAND_AT+' (two nights): Tower trophies, half the gold, a warden\'s heart '+pct(EXP_WARDEN)+' of nights. A hunt for a kind you have mastered (one night): the Fight '+pct(EXP_HUNT_KIT)+' harder, '+EXP_HUNT_TRO+' of its trophies, or a boss\'s heart '+pct(EXP_HEART)+' of nights. A scavenge near your deepest gate (one night): no Fight, bone dust and trophies, half the XP.'),
      cxRow('Dawn','With nights left, the squad waits at dawn for your word: press on (spoils '+pct(EXP_PRESS_PAY)+' more for each night pressed, steps '+pct(EXP_PRESS)+' harder), the risky path (no Approach and spoils doubled, but a lost Fight costs the weakest follower outright) or come home now. Spoils come home with the squad.'),
      cxRow('On the road','One night in ten that holds brings something on the road: a lost patrol of the living (the Embalmery keeps one, or the town calms), an old camp (bone dust) or another keeper\'s squad (win: spoils +50% that night; lose: a follower may fall).'),
      cxRow('Rally','In battle, a Commander in your army gives one free order a room: Strike harder (your minions deal '+pct(RALLY_DMG)+' more damage this turn, '+pct(RALLY_DMG+RALLY_TWO)+' with two Commanders) or Steady (every minion sheds one condition). An Elder Commander (evolved twice) also makes Taunt last a turn longer and Bone Shield '+pct(ELDER_SHIELD-1)+' stronger.')])+cutCxHTML();   /* R37 (game-cuts.js) */
  if(k==='rift') return cxP('Opens at level '+RIFT_LV+' once the Throne of Ash has fallen. Each depth is a '+RIFT_ROOMS+'-room run through a random gate\'s dead, at your level plus one per three depths, as strong as the deepest gate and '+pct(RIFT_STEP)+' harder per depth. Gear drops rise '+pct(RIFT_DROP)+' per depth (at most x'+RIFT_DROP_MAX+'). Clearing your deepest depth opens the next and leaves an extra legendary. No curses, no difficulty levels.')
    +'<p class="group-h">Sigils</p>'+cxP('Before a dive, pick up to '+SIGIL_MAX+' sigils. Each makes the dive harder in one way and adds to its reward multiplier, for gold, XP and gear drops. The first three open at depth '+SIGIL_AT+', one more every '+SIGIL_STEP+' depths of your deepest dive, or sooner for Rift Shards. A cleared dive pays '+SHARD_SIGIL+' shard per sigil.')
    +cxList(SIGIL_IDS.map(k=>cxRow(SIGILS[k].name,SIGILS[k].desc+' Rewards +'+Math.round(SIGILS[k].rew*100)+'%.',sigOpen(k)?(sigPicked().includes(k)?'Picked':'Open'):'')))
    +'<p class="group-h">Guardians</p>'+cxP('Every '+GUARD_EVERY+'th depth ends in a guardian instead of a gate master: six in turn, each with a move set, a second phase and some with a hazard. A guardian leaves no body, but pays 1 Rift Shard and one more per 10 depths.')
    +cxList(GUARDIANS.map((G,i)=>cxRow(G.name,G.moves.map(m=>'<b>'+BOSS_ABIL[m].name+':</b> '+BOSS_ABIL[m].desc).join('<br>')+'<br><b>'+TWISTS[G.twist].name+':</b> '+TWISTS[G.twist].desc+(G.hazard?'<br><b>'+HAZARDS[G.hazard].name+':</b> '+HAZARDS[G.hazard].desc:''),'Depth '+(GUARD_EVERY*(i+1))+', '+(GUARD_EVERY*(i+1+GUARDIANS.length))+', ...')))
    +'<p class="group-h">Riftborn gear</p>'+cxP('From depth '+RB_AT+', each room of a dive leaves a Riftborn piece '+pct(RB_DROP)+' of the time (times the dive\'s reward multiplier), and every guardian leaves one. It is a legendary piece of the Throne\'s set with every bonus line at its best roll and one rift power, which grows with the depth it was found at. In the Rift a power works in full; elsewhere at '+pct(RB_OUT)+'. Only what you wear counts, and two pieces of one power do not add up: the deeper one counts. Attuning a piece raises its depth by '+RB_ATT_STEP+' for Rift Shards: '+RB_ATT_COST+', then '+(2*RB_ATT_COST)+', '+(3*RB_ATT_COST)+' and so on, up to depth '+RB_DMAX+'.')
    +cxList(RB_IDS.map(p=>cxRow(RB_POW[p].name,RB_POW[p].desc(50),'At depth 50')))
    +'<p class="group-h">The weekly dive</p>'+cxP('Beside the Trial, once a day: the same rooms all week, with three sigils fixed by the week. Every room is one depth, from depth 1 down, with a guardian on every '+GUARD_EVERY+'th; the dive ends when you fall or leave, and there is no Retry. Nothing shatters in it. It costs no watch and pays no XP, gold, trophies or gear. A new best for the week pays a shard for every '+WEEK_SHARD+' depths it adds and, from depth '+RB_AT+', leaves a Riftborn piece of that depth.')
    +'<p class="group-h">Rift events</p>'+cxP('Half the events between a dive\'s rooms come from the Rift itself (never in the weekly dive).')
    +cxList(RIFT_EV_IDS.map(e=>cxRow(EVENTS[e].name,EVENTS[e].text+' Choices: '+EVENTS[e].opts.map(o=>o[1]).join(' or ')+'.')))
    +'<p class="group-h">The other half</p>'+cxList(RIFT_FRAGS.map((F,i)=>i<fragN()?cxRow(F.t,F.m):cxRow('???','Not yet found.')))
    +cxP('Spend '+RB_HEART+' Rift Shards for the heart of a secret master, for the Heartforge.')+dpCxHTML();   /* R45 (game-deep.js) */
  if(k==='curses') return cxP('Each day one gate you have cleared is cursed. '+MOD_REWARD+' Once the Throne of Ash has fallen, a cursed gate\'s foes rise to '+CURSE_GAP+' levels below yours, so cursed days stay a real fight.')+cxList(Object.keys(MODS).map(m=>cxRow(MODS[m].name,MODS[m].desc)));
  if(k==='town') return cxP('The Town tab, the bounty board and the Reserve open once '+OPEN_AT.town+' gates are cleared.')+'<p class="group-h">Buildings</p>'+cxP('Each has '+BUILD_MAX+' levels, costing '+BUILD_COST.map((c,i)=>'level '+(i+1)+': '+c[0]+' gold'+(c[1]?' + '+c[1]+' bone dust':'')).join('; ')+'. The '+Object.keys(BUILD).filter(k=>BUILD[k].step).map(k=>BUILD[k].name).join(' and the ')+' cost one step less: level 2 at the level-1 price, level 3 at the level-2 price. They last until New Game+.')
    +cxList(Object.keys(BUILD).map(b=>cxRow(BUILD[b].name,BUILD[b].desc,'Level '+bl(b)+'/'+BUILD_MAX)))
    +cxP('Levels 4 and 5 wait until the Throne of Ash has fallen. The newer buildings open as the town grows: the Charnel Yard with the town, the Library after '+3+' gate clears, the Embalmery after 4, the Bell Tower once a siege has been warned, the Apothecary at Forge level 2, the War Room after your first raid, the Temple once you swear an oath.')
    +'<p class="group-h">Specializations</p>'+cxP('At levels 3 and 5 a building offers two specializations. You pick one, and it is final for this cycle.')
    +cxList(Object.keys(SPEC).map(b=>cxRow(BUILD[b].name,[3,5].map(lv=>'Level '+lv+': '+SPEC[b][lv].map(x=>x[0]+' ('+x[1].replace(/\.$/,'')+')').join(' or ')).join('. ')+'.')))
    +'<p class="group-h">Library and Embalmery</p>'+cxP('From Library level 2 you can take back every stat point you spent and spend them again: free the first time, then '+RESPEC_GOLD+' gold per level and '+RESPEC_DUST+' bone dust, once every '+RESPEC_DAYS+' days. The Embalmery keeps untried bodies from your gate runs (Keep for the Embalmery on the raise screen) and holds two plus its level; raise them in town with its bonus before they spoil.')
    +'<p class="group-h">The town\'s dread</p>'+cxP('Once sieges begin, the town keeps a dread meter from 0 to 100, starting at '+DREAD_START+'. Every 20 raises in the gates add 2, a raid won on the two nearest gates adds '+DREAD_RAID+', a new building level '+DREAD_BUILD+' and a siege lost '+DREAD_SIEGE_LOST+'. A siege won takes off '+DREAD_SIEGE_WON+', a commission '+DREAD_COMM+' and a tithe at the Old Shrine ('+b100(TITHE_K)+'% of your gold, once a day) '+DREAD_TITHE+'. Each dawn it drifts a point toward '+DREAD_REST+'.')
    +cxList(DREAD_BANDS.map(b=>cxRow(b.name,b.fx,b.min+'+')))
    +'<p class="group-h">Daily orders</p>'+cxP('Once a building stands, the daily quest gives way to orders: three are posted at dawn, you take one, and it pays once when done, always with '+b100(QUEST_XP)+'% of a level. Only a Hunt pays a stat point.')
    +cxList(Object.keys(ORDERS).map(k=>cxRow(ORDERS[k].name,ORDERS[k].pay())))
    +'<p class="group-h">Upkeep</p>'+cxP('Every building level past 2 costs '+UPKEEP+' gold a day per level past 2 per gate step of your deepest gate, paid at dawn. A building that cannot be paid loses its top level until a dawn pays it, and the town\'s dread rises by '+DREAD_UNPAID+'.')
    +'<p class="group-h">Bell Tower defenses</p>'+cxList(BELL_DEF.map((x,i)=>cxRow(x[0],x[1],'Level '+(i+1))))
    +'<p class="group-h">The Flesh Pit</p>'+cxP('Fuse two minions of the same role. The stronger survives with '+FUSE_LV+' more level (never past your level + 2), the higher evolution, and both sets of traits up to '+FUSE_TRAITS+'. A minion can take part in at most '+FUSE_MAX+' fusions. It costs '+FUSE_GOLD+' gold per level of the two minions together.')+'<div class="btns"><button class="btn small" data-a="cx" data-k="fusion">Fusion</button></div>';
  if(k==='sieges') return cxP('Once the Town tab is open and your buildings have '+SIEGE_BUILT+' levels between them, the living march on the necropolis every '+SIEGE_GAP[0]+' to '+SIEGE_GAP[1]+' days. The dawn before, a notice and a banner on the Town tab warn you. The siege comes when that day ends (your last watch, or Rest until dawn), after tonight\'s raids have marched, so a Commander sent raiding is not on the walls. It costs no watch and cannot be skipped. Closing the game does not stop it: it starts again from the first wave.')
    +cxList([cxRow('The fight',SIEGE_WAVES+' waves on the normal battle screen, with every skill, order, potion and ultimate. Between waves you heal as between rooms ('+pct(DIFF.heal)+' HP, '+pct(DIFF.mana)+' mana, your army '+pct(DIFF.mheal)+'); no doors, no events, no raising until the last wave falls. Downed minions never shatter. Curses, omens and difficulty do not apply.'),
      cxRow('The living','Militia spearmen (vanguard), crossbowmen (striker), chaplains (mender) and a witch-hunter (an elite reaper). The last wave is led by the '+SIEGE_BOSS+', who speaks a telegraphed '+BOSS_ABIL[SIEGE_MOVE].name+'. They stand at your level -'+SIEGE_LV+' (the captain +'+SIEGE_BOSS_LV+'), as hard as the deepest gate open to you. They drop that gate\'s gear at '+pct(SIEGE_DROP)+' of the usual odds.'),
      cxRow('Victory','Gold worth about '+SIEGE_GOLD+' clears of the deepest open gate, bone dust, one piece of that gate\'s gear with a bonus line, and the raise screen for the last wave\'s bodies.'),
      cxRow('Guard and wall','On the night, before the first wave, choose one building to guard: a defeat cannot burn it (another burns instead, or you pay the fine if none is left). You can also send up to '+SIEGE_WALL+' Reserve minions to the wall: they fight this siege in your front row without taking army places, and go back to the Reserve when it ends. Raiders and minions waiting at the gate cannot go.'),
      cxRow('Defeat','Fleeing counts as one. No XP is lost and nothing is deleted. One built building is damaged: its effects, siege perk included, are lost until you repair it on the Town tab for '+pct(SIEGE_REPAIR)+' of its current level\'s gold. Only one can be damaged at a time; a defeat while one is costs '+pct(SIEGE_FINE)+' of the gold you carry instead (at most about '+SIEGE_FINE_MAX+' clear\'s worth).')])
    +'<p class="group-h">Buildings on the walls</p>'+cxList(Object.keys(BUILD).filter(b=>SIEGE_PERK[b]).map(b=>cxRow(BUILD[b].name,SIEGE_PERK[b].d,'Level '+bl(b)+'/'+BUILD_MAX)))+siegeTiersCx()+fgCxHTML()   /* R39 (game-fights.js) */
    
    +(T_('sieges')?cxP('Sieges fought: '+T_('sieges')+', held: '+T_('siegeWins')+'.'):'');
  if(k==='army') return cxP('The Army tab is the command view over your army and the Reserve. Only its buttons change anything; filters and sorting change only what it shows.')
    +cxList([cxRow('Command','Power (attack x2 plus a quarter of health, added up over the army), damage per turn (the attack of every minion that strikes; menders heal instead), health, and the Reserve\'s power. Below them, one bar per role shows its share of the army; press one to show only that role.'),
      cxRow('Slots','1, plus one per 2.5 Will, one per 4 levels, gear and the Crypt. At most '+ARMY_CAP+', plus the Crypt\'s levels. A raider away overnight keeps its place.'),
      cxRow('Filters and order','Filter by role or show gear-bearers only, and sort the view by power, level, rank or stage. The view moves no one; the Order links re-order the army itself, and Cards or Compact sets how much each minion shows.'),
      cxRow('Gear-bearers','Armed foes (marked Armed) can wear a weapon, armor and relic from your bag once raised. On a minion, attack, strength, crit, Siphon and intelligence add to its attack; HP, constitution, ward, mana and will add to its HP.'),
      cxRow('Quick equip','In town: the best '+QG_N+' pieces in your bag for you, or for any gear-bearer in the army or the Reserve, with what each would change. Give puts it on at once, and what it replaces goes back to your bag.'),
      cxRow('Raid squads','Tonight\'s raid orders and their odds as they stand. The War table sets them.')])+stCodexHTML()
    +'<p class="group-h">Evolution</p>'+cxP('A minion evolves at set levels above the level it was raised at. Each stage adds its own buff and one more trait, and an elite or boss may become a Commander. The Evolution list shows who is closest to the next stage.')
    +cxList(STAGES.slice(1).map((n,i)=>cxRow(n.trim(),fxText(STAGE_FX[i+1])+' and one more trait.','+'+EVOLVE_AT[i+1]+' levels')))
    +'<p class="group-h">Marks</p>'+cxP('At Elder a minion chooses one of two marks for its role. At Eternal it either empowers that mark, doubling its numbers, or takes the other at base strength. A choice never interrupts a fight: it waits for you out of battle, in the Marks section of the Army tab. Fusion keeps the survivor\'s marks; the other\'s are lost.')
    +cxList(MARK_IDS.map(k=>cxRow(MARK[k].name,MARK[k].desc(MARK[k].v)+'. Empowered: '+MARK[k].desc(2*MARK[k].v)+'.',ROLES[MARK[k].role].label)));
  if(k==='pit') return pitCxHTML()+spkTouches('pit');   /* R27; R34 */
  if(k==='scars') return scarsCxHTML()+dmCxHTML();   /* R28; R46 (game-dead.js) */
  if(k==='crypt') return cryptCxHTML()+spkTouches('crypt');   /* R29; R34 (ui-map.js) */
  if(k==='board') return boardCxHTML(); if(k==='dawn') return dawnCxHTML();   /* R32 */
  if(k==='purse') return purseCxHTML();   /* R33 */
  if(k==='valleypeople') return spkCxHTML();   /* R34 (ui-map.js) */
  if(k==='research') return researchCxHTML();   /* R30 */
  if(k==='reserve') return cxP('A bench beside the army. It opens with the Town tab and holds '+RESERVE_BASE+' minions, +'+RESERVE_CRYPT+' per Crypt level (now '+reserveMax()+').')
    +cxList([cxRow('On the bench','Benched minions do not fight, take damage, heal or earn XP. They keep their gear, traits, level and name, keep up with your Will and gear, and leave the bench at full HP with every wound gone.'),
      cxRow('Moving','Free and instant, in town only: To army, To reserve, or Swap, which trades an army minion and a benched one in one press. The Reserve has its own Order links.'),
      cxRow('Raising into it','When your army is full, the raise screen can raise straight into the Reserve while it has room.'),
      cxRow('Raids','A Commander may take Reserve minions on a raid. Away overnight, each keeps its place in the army or the Reserve, so a siege raise cannot fill it, and steps back in at dawn. If both are full when they come home (a burned Crypt, say), they wait at the gate until you make room or release one. No one is lost.'),
      cxRow('Fusion and gear','The Flesh Pit fuses benched minions too, and Quick equip can arm a benched gear-bearer.'),
      cxRow('Over the limit','A Reserve holding more than its places keeps everyone; it only takes no one new.'),
      cxRow('Loadouts','In town, the Gear tab keeps '+LOADOUT_N+' named loadouts: your worn gear, who stands in the army and who sits in the Reserve, and your ultimate. Use puts it all back as far as it can and names what it could not.')]);
  if(k==='fusion') return cxP('The Flesh Pit on the Town tab fuses two minions of the same role into one, in town. Minions in the Reserve can be fused too.')
    +cxList([cxRow('Who survives','The higher level (on a tie, the higher evolution). It ends '+FUSE_LV+' level above the higher of the two, never past your level + 2, keeps the higher evolution stage of the two, starts its next level afresh and rises at full HP. The new level may make it evolve on the spot.'),
      cxRow('Traits','The survivor keeps its own traits, then takes the other\'s that it lacks until it carries '+FUSE_TRAITS+'. Commander passes only to an elite or a boss.'),
      cxRow('Limit','A minion can take part in at most '+FUSE_MAX+' fusions, counting those its partner already took.'),
      cxRow('Cost',FUSE_GOLD+' gold per level of the two minions together.'),
      cxRow('Gear','The consumed minion\'s gear returns to your bag.'),
      cxRow('Compounds','When a fusion brings together two traits that belong together, they fuse into one compound trait: one slot that counts as both, with something more besides. It happens before the trait limit, and only in the pit. Each trait joins at most one compound, and compounds never fuse further. The pit shows when something new will form.')])
    +'<p class="group-h">Compounds</p>'+cxList(COMPOUNDS.map(([c])=>compoundFound(c)?cxRow(TRAITS[c].name,TRAITS[c].desc+' '+TRAITS[c].story,'Found'):cxRow('???','Two traits that have not yet met in the pit.')));
  if(k==='forge') return cxP('At the Forge (the Market) a boss, Tower warden, secret master or Hunger heart, gold and bone dust forge a heartforged piece: an item of that boss\'s set in the slot you pick, whose bonus lines you choose from the boss\'s six instead of rolling them, at the top of their range. Secret masters and the Hunger give three: two lines and a minor power. Reforging a heartforged piece re-rolls its values, never its lines; a second heart of the same boss swaps one line. The forge warns before it spends a heart a unique you hold still needs to awaken.')
    +cxList(Object.keys(HF_LINES).filter(b=>metName(b)||(S.kills&&S.kills[b])).map(b=>{ const I=hfInfo(b), c=hfCost(b); return cxRow(b,HF_LINES[b].map(k=>'<span>'+statTxt(k,hfLineVal(I,k))+'</span>').join(' &middot; ')+'<br>'+(I.n-(I.pw?1:0))+' lines'+(I.pw?' and a minor power':'')+'. Costs '+c.g+' gold and '+c.d+' dust.'+(I.pw?'<br><b>'+HF_POW[I.pw].name+'</b>: '+HF_POW[I.pw].desc:'')); }))
    +'<p class="group-h">Hell Tower forge</p>'+cxP(TW_FORGE_N+' Tower trophies and '+TW_FORGE_GOLD.toLocaleString()+' gold forge a Throne of Ash piece in the slot you pick, '+Math.round(TW_EXTRA*100)+'% of the time with an extra line.')
    +'<p class="group-h">Late gold</p>'+cxP('Past level '+GOLD_SOFT_LV+' the level part of kill and vault gold grows at a third of its rate: later gold comes from difficulty, curses, pacts and what you sell.');
  if(k==='endings'){ if(!S.lastPage&&!(S.endHist||[]).length) return cxP('The Ledger keeps its last page shut until what waits under Vane Abbey has fallen. Open the drowned door with either of its keys, cross the Scriptorium and end the Hunger, and the book will ask you how it ends.');
    return cxP('When the Hunger falls the Ledger opens at its last page and asks once each cycle. The page waits on the Gates tab: you can answer later, and the gates stay open. Either answer lets you keep playing the cycle; it decides what New Game+ becomes.')
      +cxList(Object.values(ENDINGS).map(E=>cxRow(E.name,'&ldquo;'+E.line+'&rdquo; Title: '+E.title+'. New Game+ becomes '+E.cycle+': '+E.ngp)))
      +'<p class="group-h">Ledger inscriptions</p>'+cxP('Each ending lets you write one inscription you earned in that cycle. Inscriptions are permanent and stay through every New Game+, at most '+INSC_MAX+'.')
      +cxList(INSC_IDS.map(id=>{ const I=INSCRIPTIONS[id]; return cxRow(I.name,'Earned by '+I.need+'. '+I.desc+(hasInsc(id)?' Written.':'')); })); }
  if(k==='modes') return cxP('A mode is chosen at New game (Settings) and kept for the whole game, New Game+ too.')
    +cxList(Object.keys(NG_MODES).map(m=>cxRow(NG_MODES[m].name,NG_MODES[m].desc)))
    +'<p class="group-h">Custom difficulty</p>'+cxP('Each setting moves in steps of 10%. A game that eases any of them (foes or sieges below 100%, raise or gold above) is Custom and earns no titles; making it only harder keeps them.')
    +cxList(CUSTOM_IDS.map(c=>cxRow(CUSTOM_KEYS[c][3],(c==='siege'?50:CUSTOM_KEYS[c][0])+'% to '+CUSTOM_KEYS[c][1]+'%'+(c==='siege'?', or off':'')+(custOf()?'. This game: '+(c==='siege'&&!custOf()[c]?'off':custOf()[c]+'%'):''))))
    +'<p class="group-h">Ironman titles</p>'+cxList(IRON_TITLES.map(id=>cxRow(TITLE[id].name,TITLE[id].req)))
    +(ironOn()?cxP('This is an Ironman game: '+(S.ironDeaths|0)+' falls so far.'):'');
  if(k==='codes') return cxP('A challenge code starts a new game (Settings, New game, Challenge code) in a valley everyone with the same code shares. Codes stay on your device: copy one to a friend and compare how far you got.')
    +cxP('A code is two parts in base 36: the seed, then the rules with a check letter at the end, so a mistyped code is refused. The rules are Ironman and the five custom settings.')+(chOn()?cxP('This game is the challenge '+S.code.c+'.'):'')
    +'<p class="group-h">What a code fixes</p>'+cxP('Each of these draws from its own stream, keyed by the day (and the gate, room and door), so what you do elsewhere never shifts it. The fights themselves are not fixed: your choices change them.')
    +cxList(CH_SEEDED.map((t,i)=>cxRow(String(i+1),t)));
  if(k==='playlog') return cxP('The play log is off until you turn it on (Records or How I play, on the Ledger tab). It is kept in this browser only, apart from your save, and never sent anywhere. When it grows past about 2 MB the oldest runs are dropped.')
    +cxList([cxRow('Runs','The gate, difficulty, rooms, the outcome, minutes of play (idle time left out) and actions.'),cxRow('Deaths','The room, the blow and its move, whether its foe showed an intent, your HP before it, and the answers you had left.'),cxRow('Choices','Doors, events, orders and skills cast, room by room.'),cxRow('Town','What you bought, built and crafted, and the time on each tab, day by day.'),cxRow('Never opened','Tabs, Codex pages and buildings you have not used.')])
    +cxP('Export play log (Records) saves it as a JSON file. Only you choose to share it. The game\'s balance bot can replay it against its own play at the same gates and levels.');
  if(k==='records') return cxP('The Records page on the Ledger tab keeps your personal bests through every New Game+. A new best flashes a banner, once per run and kind, but never for a first record.')
    +cxList(REC_NUM.map(r=>cxRow(REC_NAME[r].charAt(0).toUpperCase()+REC_NAME[r].slice(1),CDX_REC[r]||'')).concat([cxRow('Fastest clears','The fewest turns from the first room to the fallen boss, for each gate, on any difficulty.'),
      cxRow('Fastest Rift dives','The fewest turns to clear a dive, for each band of '+RIFT_BAND+' depths. A dive at depth 12 counts for 10 and deeper.'),cxRow('Secret masters','The day you first slew each one.')]))
    +'<p class="group-h">History</p>'+cxP('The History page counts every run: runs, clears, falls, flights, rooms, kills, XP, gold, gear and the dead raised. Its lifetime analytics add your win rate, average turns per clear, favorite gate, bosses slain, Souls harvested and win streak. Each of the last '+HIST_N+' runs opens Details: the boss, your best minion, your level, damage dealt and taken, the biggest hit, the omen, the curse and the difficulty.');
  if(k==='valley') return cxValleyHTML();
  if(k==='phyl') return cxPhylHTML()+mkCxHTML();   /* R21 (ui-panels.js); R44 (game-marks.js) */
  if(k==='villages') return cxVillagesHTML()+spkTouches('villages');   /* R20 (ui-map.js) */   /* R19 (ui-map.js) */
  if(k==='rival') return cxRivalHTML();
  if(k==='trials') return cxTrialsHTML();
  if(k==='bonds') return cxBondsHTML();
  if(k==='chains') return cxChainsHTML();
  if(k==='bounties') return cxP('The board holds up to '+BOUNTY_N+' contracts. It starts full, and each dawn one new contract goes up while there is room; progress counts from then. Contracts never expire and leaving one costs nothing. Claim finished ones in town. Rewards are gold, Grave Salts, bone dust, or a piece of gear from your deepest open gate with bonus lines. Gold and bone dust grow with your level and your deepest open gate.')
    +cxList(Object.keys(BOUNTIES).map(b=>cxRow(BOUNTIES[b].t(BOUNTIES[b].n),BOUNTIES[b].ok?'Only offered once it makes sense for you.':'Can be offered any day.')));
  if(k==='collection') return cxP('The Collection tab holds your titles, by family, and the milestones of what you have gathered. All of it stays through New Game+.')
    +'<p class="group-h">Inscriptions</p>'+cxP('Up to three earned titles can be inscribed beside the one you wear: a slot opens at each of '+INSC_AT.join(', ')+' titles. An inscribed title gives its family\'s perk, not its own bonus, and only one title of each family can be inscribed, so perks never stack. Inscribe and erase in town, as often as you like.')
    +'<p class="group-h">Families</p>'+cxList(FAM_IDS.map(f=>cxRow(FAMS[f].name,TITLES.filter(t=>famOf(t)===f).length+' titles. Inscribed: '+FAMS[f].perk+'.')))
    +'<p class="group-h">Milestones</p>'+cxP('Six collections pay at three steps each, once and for good. The middle step eases a rule a little; the first and last give a cosmetic.')
    +cxList(MS_IDS.map(m=>{ const M=MILESTONES[m], st=msSteps(m); return cxRow(M.name,'<span>'+M.unit+'</span><br>'+st.map((n,i)=>'<span>'+n+'</span>: <span>'+M.rew[i]+'</span>').join('<br>')); }))
    +'<p class="group-h">Cosmetics</p>'+cxP('Twenty-seven looks, worn from the Cosmetics page of the Collection tab in town: robes and staff heads for the hero, a banner behind your army in a fight, a night backdrop for one gate\'s battles and a cover for the Ledger\'s pages. They change nothing but how things look. Each is yours once its family, milestone step or title is, and a finished family also puts its seal on the hero card.')
      +COS_KIND_IDS.map(k=>'<p class="group-h">'+COS_KINDS[k]+'</p>'+cxList(Object.keys(COS[k]).map(id=>cxRow(COS[k][id].name,cosSrc(k,id))))).join('')
    +'<p class="group-h">Hidden titles</p>'+cxP('Epic and rarer titles stay hidden until earned. Once you hold '+HINT_AT+' titles ('+HINT_AT_PAGES+' with the Pages milestone), each hidden title shows a hint: its requirement with most words cut to their first letter.');
  if(k==='titles'){ const by=g=>TITLES.filter(t=>t.grp===g).length, rc=TIERS.map((n,i)=>TITLES.filter(t=>t.r===i).length+' '+n.toLowerCase()).join(', ');
    return cxP('Titles are earned once and kept forever, even through New Game+. Each gives a small bonus, but only the one you wear counts. There are '+TITLES.length+': '+['Gates','Hell Tower','Curses and events','Deeds'].map(g=>by(g)+' for '+(g==='Hell Tower'?g:g.toLowerCase())).join(', ')+'.')
      +'<p class="group-h">Rarity</p>'+cxP('Titles come in the same rarities as gear: '+rc+'. A rarer title gives a bigger bonus ('+TIERS.map((n,i)=>RARITY_MUL[i]>1?n+' x'+RARITY_MUL[i]:'').filter(Boolean).join(', ')+'). '+TIERS.slice(HIDDEN_FROM).join(', ').replace(/, ([^,]*)$/,' and $1')+' titles stay hidden as "???" until you earn them.')
      +'<p class="group-h">Collection</p>'+cxP('Every '+TCOL_STEP+' titles you have earned add 1% gold from kills, up to +'+TCOL_MAX+'%, whatever you wear. It is not combat power, and it stays through New Game+.')+cxP(titleColTxt(titlesGot())+'.')
      +cxP('The Titles tab filters by earned, locked, close to earning and rarity, and titles that count something show how far along you are.')
      +cxP('Many titles count lifetime deeds that survive New Game+: gate clears and fast clears, Tower floors and climbs, Rift dives, fusions and minion levels, runs under each omen, bestiary mastery, the uniques and gold you hold, and the titles you have earned.')
      +'<p class="group-h">Kinds of title bonus</p>'+cxList((()=>{ const n={}; TITLES.forEach(t=>Object.keys(t.b||{}).forEach(k=>{ n[k]=(n[k]||0)+1; })); return Object.keys(n).sort((a,b)=>n[b]-n[a]).map(k=>{ const L=TBUFF_L[k]||STATL[k], pc=!!TBUFF_L[k], twin=!pc&&Object.values(TBUFF_L).some(x=>x[0]===L[0]);
        return cxRow(L[0]+(pc&&Object.values(STATL).some(x=>x[0]===L[0])?' (percent)':twin?' (flat)':''),pc?(L[2]<0?'Lowers ':'Raises ')+'it by a percent of the total.':'Added like the same stat on gear'+(L[1]?' (in percentage points).':'.'),n[k]+' title'+(n[k]>1?'s':'')); }); })())
      +'<div class="btns"><button class="btn small" data-a="tab" data-k="titles">Open the Titles tab</button></div>'; }
  return '';
}
const cxLow=s=>VIEW.lang==='tr'?s.toLocaleLowerCase('tr'):s.toLowerCase();   // Turkish dotted and dotless i
const cxQuery=()=>{ const q=cxLow(String(ui.cxq||'').trim()); return q.length>=2?q:''; };
const CX_ENT={'&middot;':'·','&amp;':'&','&rarr;':'→','&minus;':'−','&quot;':'"','&#39;':"'",'&lt;':'<','&gt;':'>','&nbsp;':' '};
const cxPlain=x=>cxLow(x.split(/<[^>]+>/).map(t=>{ t=t.replace(/&[a-z#0-9]+;/gi,e=>CX_ENT[e]||' '); return VIEW.lang==='tr'&&/[A-Za-z]/.test(t)?trText(t):t; }).join(' '));   // the text as shown, in the current language
function cxSearchHTML(){   // every row and paragraph of every page that mentions the search, grouped by page
  const q=cxQuery(); let n=0, h='';
  for(const [k,name] of CODEX){ const html=codexSection(k); if(!html) continue;
    const bits=(html.match(/<div class="tt-row cx-row">[\s\S]*?<\/div><\/div><\/div>|<p class="help-p">[\s\S]*?<\/p>/g)||[]).filter(b=>cxPlain(b).includes(q));
    if(!bits.length) continue; n+=bits.length;
    h+='<p class="group-h">'+name+' <button class="linkbtn" data-a="cx" data-k="'+k+'">open page</button></p>'+bits.map(b=>b.startsWith('<p')?b:'<div class="items">'+b+'</div>').join(''); }
  return '<p class="q-note">'+(n?n+' match'+(n>1?'es':'')+' for "'+q.replace(/[&<>]/g,'')+'". <button class="linkbtn" data-a="cxclear">Clear</button>':'Nothing in the Codex mentions "'+q.replace(/[&<>]/g,'')+'". <button class="linkbtn" data-a="cxclear">Clear</button>')+'</p><div class="cx-hits">'+h+'</div>';
}
// "new" on a Codex page whose text changed since this browser last opened it: a small hash per page in localStorage (not in the save).
// Numbers are left out of the hash, so a page is new when rows appear or change, not when a count ticks. The first visit marks nothing.
const CX_SEEN_KEY='lotd-cx-seen', CXS={};
function cxHash(k){ const s=codexSection(k).replace(/\d+/g,''); let h=5381; for(let i=0;i<s.length;i++) h=(h*33)^s.charCodeAt(i); return (h>>>0).toString(36); }
function cxFresh(open){   // marks the open page as read; returns the pages changed since they were last read
  if(!CXS.v){ try{ CXS.v=JSON.parse(localStorage.getItem(CX_SEEN_KEY)||'null'); }catch(e){} if(!CXS.v||typeof CXS.v!=='object') CXS.v=null; }
  const now={}; for(const [k] of CODEX) now[k]=cxHash(k);
  const first=!CXS.v; if(first) CXS.v=Object.assign({},now);
  const fresh=CODEX.map(c=>c[0]).filter(k=>k!==open&&CXS.v[k]!==now[k]);
  if(first||CXS.v[open]!==now[open]){ CXS.v[open]=now[open]; try{ localStorage.setItem(CX_SEEN_KEY,JSON.stringify(CXS.v)); }catch(e){} }
  return fresh;
}
function cxMark(root){   // after the Turkish pass: highlight the search words in the Codex results
  const q=S&&S.mode==='town'&&ui.tab==='codex'&&cxQuery(), box=q&&root&&root.querySelector&&root.querySelector('.cx-hits'); if(!box||typeof document.createTreeWalker!=='function') return;
  const w=document.createTreeWalker(box,4), list=[]; let n; while((n=w.nextNode())) if(cxLow(n.nodeValue).includes(q)) list.push(n);
  for(const t of list){ const v=t.nodeValue, low=cxLow(v), f=document.createDocumentFragment(); let i=0, j;
    if(low.length!==v.length) continue;   // a case change that alters length: leave this one plain
    while((j=low.indexOf(q,i))>=0){ if(j>i) f.appendChild(document.createTextNode(v.slice(i,j))); const m=document.createElement('mark'); m.className='cx-hit'; m.textContent=v.slice(j,j+q.length); f.appendChild(m); i=j+q.length; }
    if(i<v.length) f.appendChild(document.createTextNode(v.slice(i))); t.parentNode.replaceChild(f,t); }
}
// ----- R18: a small "?" on each town panel's heading opens the Codex page that explains it (every target is checked by a test)
const H_CX={'h-status':'basics','h-sk':'skills','h-army':'army','h-asum':'orders','h-res':'reserve','h-gear':'gear','h-bag':'gear','h-qg':'gear','h-lo':'gear','h-gates':'gates','h-valley':'valley',
  'h-tw':'tower','h-rift':'rift','h-bld':'town','h-spec':'town','h-siege':'sieges','h-bty':'bounties','h-raid':'raids','h-araid':'raids','h-trial':'trials','h-mem':'raising',
  'h-ms':'collection','h-tt':'titles','h-cos':'collection','h-rec':'records','h-hist':'records','h-mk':'supplies','h-charm':'supplies','h-evo':'traits','h-mark':'army','h-bonds':'bonds','h-bes':'kits'};
const hCx=id=>id==='h-quest'?(ordersOn()?'town':'basics'):H_CX[id];
function cxHeads(html){
  if(!S||S.mode!=='town'||ui.tab==='codex'||typeof html!=='string') return html;
  return html.replace(/(<h2 class="win-h" id="(h-[a-z]+)">)([\s\S]*?)(<\/h2>)/g,(all,open,id,inner,close)=>{ const k=hCx(id); if(!k||!CODEX.some(c=>c[0]===k)) return all;
    const q='<button class="cx-ln" data-a="cxgo" data-k="'+k+'" title="Read about this in the Codex" aria-label="Read about this in the Codex">?</button>', i=inner.search(/<span class="fold-sum"|<button class="fold"/);
    return open+(i<0?inner+q:inner.slice(0,i)+q+inner.slice(i))+close; });
}
function codexHTML(){
  const k=CODEX.some(c=>c[0]===ui.cx)?ui.cx:'basics', name=CODEX.find(c=>c[0]===k)[1];
  return '<section class="win" aria-labelledby="h-cx"><h2 class="win-h" id="h-cx">Codex &middot; '+name+'</h2>'
   +'<input id="cxq" class="cx-q" type="search" data-a="cxq" placeholder="Search every page (poison, armor, Lifedrain...)" aria-label="Search the Codex" value="'+String(ui.cxq||'').replace(/[&"<>]/g,c=>({'&':'&amp;','"':'&quot;','<':'&lt;','>':'&gt;'}[c]))+'">'
   +(cxQuery()?cxSearchHTML():(fresh=>'<div class="chips cx-nav" role="tablist">'+CODEX.map(c=>'<button class="btn small'+(c[0]===k?' primary':'')+'" role="tab" data-a="cx" data-k="'+c[0]+'" aria-selected="'+(c[0]===k)+'">'+c[1]+(fresh.includes(c[0])?'<span class="cx-new" title="Changed since you last read it">new</span>':'')+'</button>').join('')+'</div>')(cxFresh(k))
   +codexSection(k))+'</section>';
}
function boonList(k,rank){ return '<ol class="boons">'+BOONS[k].map((b,i)=>'<li class="'+(i<rank?'ok':'dim')+'">'+b.t+'</li>').join('')+'</ol>'; }
function omenCallHTML(id){   // the Pantheon: tomorrow's omen, the calls and the ward (game-pantheon.js)
  const f=forecast(), dv=faithDev(), ch=bl('temple')>=3?'<div class="u-sub"><b>Temple chapel:</b> '+CHAPELS[id].name+': '+CHAPELS[id].d+'.</div>':'';
  if(!f) return ch+'<div class="u-sub"><b>Tomorrow:</b> your god shows you tomorrow\'s omen once a gate is cleared.</div>';
  const used=callUsed(), cost=freeCall()?'free (the Temple)':CALL_COST+' devotion';
  let b='';
  if(id==='dis') b='<button class="btn small" data-a="gcall"'+(canCall()?'':' disabled')+'>'+(profCall()?'Call a random omen &middot; free this week':'Your free call returns in '+(7-(S.day-S.faith.pc))+' days')+'</button>';
  else b=godOmens(id).map(o=>'<button class="btn small" data-a="gcall" data-k="'+o+'"'+(canCall(o)?'':' disabled')+'>Call '+OMENS[o].name+' &middot; '+cost+'</button>').join(' ')
    +(f.id?' <button class="btn small" data-a="gward"'+(canWard()?'':' disabled')+'>Ward it off &middot; '+CALL_COST+' devotion</button>':'');
  if(WX_ON&&WX_CALLS[id]){ const w=wxCallWhy(); b+=' <button class="btn small" data-a="wxcall"'+(w?' disabled title="'+w+'"':'')+'>Call '+WEATHER[WX_CALLS[id]].name.toLowerCase()+' skies for tomorrow</button>'; }   /* the gods' weather (game-wx.js) */
  return ch+'<div class="u-sub omen-fc"><b>Tomorrow:</b> '+(f.id?'<b>'+OMENS[f.id].name+'</b> <span>'+OMENS[f.id].desc+'</span>':'<span>no omen</span>')+(f.ward?' <span>(You warded off '+OMENS[f.ward].name+'.)</span>':'')+(used?' <span class="dim">You have spoken to your god today.</span>':'')+'</div><div class="btns">'+b+'</div>';
}
function faithHTML(){
  const id=faithOf();
  let h='<p class="group-h">The Pantheon &middot; faith</p>';
  if(!faithOpen()) return h+'<p class="lede">A ring of cracked altars at the edge of town. They will hear an oath once '+OPEN_AT.faith+' gates are cleared, from a necromancer of level '+FAITH_LV+' or more.</p>';
  if(id){ const F=FAITH[id], k=faithRank(), dv=Math.floor(faithDev()), nx=k<DEV_RANKS?(k+1)*DEV_STEP:null, pc=nx?Math.round((dv-k*DEV_STEP)/DEV_STEP*100):100;
    return h+'<div class="items"><div class="tt-row on god-'+id+'"><div><h4>'+F.name+' <span class="u-tag">rank '+k+'/'+DEV_RANKS+'</span></h4><div class="u-sub">'+F.domain+'. '+F.about+'</div>'
      +'<div class="dev-bar" title="'+dv+' devotion"><i style="width:'+pc+'%"></i></div><div class="u-sub">'+(nx?dv+' of '+nx+' devotion for rank '+(k+1)+'.':'Your devotion is complete ('+dv+' points).')+(S.faith.dday===S.day&&S.faith.dd?' Today: +'+Math.round(S.faith.dd)+'.':'')+'</div>'
      +'<div class="u-sub"><b>Vow:</b> '+F.vow+(S.faith.vb===S.day?' <span class="bad">Broken today.</span>':'')+'</div><div class="u-sub"><b>Deeds:</b> '+F.deeds+'</div>'+godsReachHTML(id)+boonList(id,k)+omenCallHTML(id)+'</div>'
      +'<button class="btn small warn" data-a="renounce"'+(S.gold<renounceCost()?' disabled':'')+'>'+(ui.confirm==='renounce'?'Confirm: renounce for '+renounceCost()+' gold':'Renounce &middot; '+gold(renounceCost()))+'</button></div></div>';
  }
  return h+brief('faith','Swear to a god. Devotion grows with the deeds they like, each rank opens a boon, and each god asks a vow. Renouncing costs gold and starts devotion over.','q-note')+'<div class="items">'
   +GODS.map(k=>{ const F=FAITH[k]; return '<div class="tt-row god-'+k+'"><div><h4>'+F.name+'</h4><div class="u-sub">'+F.domain+'. '+F.about+'</div><div class="u-sub"><b>Vow:</b> '+F.vow+'</div><div class="u-sub"><b>Deeds:</b> '+F.deeds+'</div>'+godsReachHTML(k)+boonList(k,0)+'</div>'
     +'<button class="btn small primary" data-a="swear" data-k="'+k+'">'+(ui.confirm==='swear'+k?'Confirm the oath':'Swear')+'</button></div>'; }).join('')+'</div>';
}
function buildHTML(){
  const P=S.player;
  let h='<section class="win" aria-labelledby="h-bld"><h2 class="win-h" id="h-bld">The town</h2><h3 class="win-title">You have '+gold(S.gold)+' and '+dust(S.dust||0)+'</h3>'
   +brief('town','Build up the necropolis. Each building has '+BUILD_MAX+' levels and its bonus lasts for the rest of this game. The higher levels need bone dust, which you get by salvaging gear on the Gear tab.','lede');
  if(ui.msg&&ui.msg.mk) h+='<div class="note '+(ui.msg.c||'')+'"><i>Town</i><span>'+ui.msg.m+'</span></div>';
  h+=siegeTownHTML()+dreadHTML();
  const so=siegeOpen(), keys=Object.keys(BUILD).filter(bOpen), sel=keys.includes(ui.bsel)?ui.bsel:sg().dmg||keys[0], list=!!ui.tlist; scThumbs();
  // the village: one painted building per BUILD entry, a button that opens that building's row below; List shows every row at once
  h+='<div class="village gs-vil'+(list?' listed':'')+'" role="group" aria-label="Buildings">'+keys.map(k=>{ const lv=blRaw(k), dmg=sg().dmg===k, c=buildCost(k), can=c&&!dmg&&S.gold>=c[0]&&(S.dust||0)>=c[1];
     return '<button class="vb'+(lv?' built':'')+(dmg?' dmg':'')+(can?' can':'')+'" data-a="bsel" data-k="'+k+'" aria-pressed="'+(!list&&k===sel)+'">'+vbIcon(k,dmg?0:lv)
      +'<span class="vb-n">'+BUILD[k].name+'</span><span class="vb-lv">Level '+lv+'/'+BUILD_MAX+'</span>'+'<span class="vb-st'+(dmg?' bad">Damaged':can?' ok">Can build':'">')+'</span>'+'</button>'; }).join('')
   +'</div><p class="vb-tog"><button class="linkbtn" data-a="bsel" data-k="list" aria-pressed="'+list+'">Show every building as a list</button></p>';
  h+='<div class="items">'+keys.filter(k=>list||k===sel).map(k=>{ const B=BUILD[k], lv=blRaw(k), dmg=sg().dmg===k, c=buildCost(k), can=c&&S.gold>=c[0]&&(S.dust||0)>=c[1];
    return '<div class="tt-row bld'+(dmg?' b-dmg':'')+'"><div><h4>'+B.name+' <span class="u-tag">Level '+lv+'/'+BUILD_MAX+'</span>'+(dmg?' <span class="u-tag bad">Damaged</span>':'')+'</h4>'+(i=>i<0?'<div class="u-sub">'+B.desc+'</div>':detl('b'+k,B.desc.slice(0,i+1),B.desc,'u-sub'))(B.desc.indexOf('. '))+''+(lv?'<div class="u-sub b-now">Now: '+(dmg?'nothing until it is repaired':B.now(lv))+'.</div>'+(so&&SIEGE_PERK[k]?'<div class="u-sub b-siege">Siege: '+(dmg?'nothing until it is repaired':SIEGE_PERK[k].t(lv))+'.</div>':''):'')+'</div>'
     +(dmg?'<span class="u-tag bad">Repair first</span>':c&&!buildReady(k)?'<span class="u-tag">Level 4 waits for the Throne of Ash</span>':c?'<button class="btn small primary" data-a="build" data-k="'+k+'"'+(can?'':' disabled')+'>'+(lv?'Upgrade':'Build')+' &middot; '+gold(c[0])+(c[1]?' + '+dust(c[1]):'')+'</button>':'<span class="u-tag ok">Complete</span>')+'</div>'+bldExtra(k); }).join('')+'</div>';
  h+=faithHTML();
  // flesh pit
  h+='<p class="group-h">The Flesh Pit &middot; fuse two minions</p>'+brief('pit','Two minions of the same role become one. The stronger survives, gains '+FUSE_LV+' level (never past your level + 2), keeps the higher evolution and takes the other\'s traits, up to '+FUSE_TRAITS+'. A minion can take part in at most '+FUSE_MAX+' fusions. The other\'s gear returns to your bag.','q-note');
  const all=S.army.concat(S.reserve||[]), a=ui.fuse!=null&&all.find(m=>m.uid===ui.fuse);   // the Reserve fuses too
  if(all.length<2) h+='<p class="lede">You need at least two minions.</p>';
  else if(!a) h+='<div class="items">'+all.map(m=>{ const pals=all.filter(x=>canFuse(m,x)).length;
      return '<div class="tt-row trow">'+ico(m.kind||m.name,m.rankI,m)+'<div><h4>'+m.nick+' <span class="dim" style="font-size:13px">'+theName(mName(m))+'</span></h4><div class="u-sub">'+ROLES[m.role].label+' &middot; Lv '+m.lvl+' &middot; '+(m.traits||[]).map(t=>TRAITS[t].name).join(', ')+'</div></div>'
       +'<button class="btn small" data-a="fusepick" data-k="'+m.uid+'"'+(pals?'':' disabled title="No other '+ROLES[m.role].label.toLowerCase()+' to fuse with"')+'>Choose</button></div>'; }).join('')+'</div>';
  else{
    h+='<p class="q-note">Fusing <b>'+a.nick+'</b> ('+ROLES[a.role].label+', Lv '+a.lvl+') with: <button class="linkbtn" data-a="fusepick" data-k="'+a.uid+'">change</button></p><div class="items">'
     +all.filter(x=>canFuse(a,x)).map(m=>{ const c=fuseCost(a,m), conf=ui.confirm==='fu'+m.uid;
       return '<div class="tt-row trow">'+ico(m.kind||m.name,m.rankI,m)+'<div><h4>'+m.nick+' <span class="dim" style="font-size:13px">'+theName(mName(m))+'</span></h4><div class="u-sub">Lv '+m.lvl+' &middot; '+(m.traits||[]).map(t=>TRAITS[t].name).join(', ')+'</div>'+fusePrev(a,m)+'</div>'
        +'<button class="btn small '+(conf?'warn':'primary')+'" data-a="fuse" data-k="'+m.uid+'"'+(S.gold<c?' disabled':'')+'>'+(conf?'Confirm: one is consumed':'Fuse &middot; '+gold(c))+'</button></div>'; }).join('')+'</div>';
  }
  return h+'</section>';
}

function fusePrev(a,b){   // exactly which traits the survivor will carry; an unfound compound stays a mystery
  const [k,x]=fuseOrder(a,b), f=fuseTraits(k,x), hid=f.made.some(c=>!compoundFound(c));
  return '<div class="u-sub fu-prev">Becomes: '+(f.tr.map(t=>COMPOUND[t]&&!compoundFound(t)?'???':TRAITS[t].name).join(', ')||'no traits')+(hid?' &middot; <b>Something new will form</b>':'')+'</div>'; }

// ----- What next: the Next objective callout on top (the spine: which gate next, or how to grow strong enough for it), then up to GOAL_N goals
// picked from the game as it stands, each with a button that takes you there. Claims first, then points to spend, then gear, buildings, raids,
// the Trial and the Memorial. Town only.
const betterGear=()=>GEAR_SLOTS.some(sl=>{ const cur=S.equip[sl]; return S.inv.some(it=>{ const d=ITEM[it.id]; return d.slot===sl&&(!cur||d.tier>ITEM[cur.id].tier); }); });
function nextObjective(){   // after the Throne of Ash: its next difficulty, then the Rift, then the Tower
  if(!S||S.mode!=='town') return null;
  const P=S.player, clr=i=>!!(S.ti&&S.ti.clr&&S.ti.clr[i]), beat=i=>(S.heatMax&&S.heatMax[i])||0, o=(t,b,k)=>({t,b,k});
  const ng=DUNGEONS.findIndex((D,i)=>i<GATE_N&&!clr(i));
  if(ng>=0){ const D=DUNGEONS[ng], rec=Math.max(RK[ng].unlock,tierRec(ng,0));
    if(P.lvl>=rec) return o('Clear the '+D.name+' (recommended Lv '+rec+').','Gates','gates|open');
    const pre='Grow stronger for the '+D.name+' (recommended Lv '+rec+'): ', hg=DUNGEONS.map((x,i)=>i).reverse().find(i=>clr(i)&&heatMax(i)>beat(i)&&P.lvl>=tierRec(i,heatMax(i)));
    if(hg!=null) return o(pre+'take on the '+DUNGEONS[hg].name+' on '+HEAT[heatMax(hg)].name+'.','Gates','gates|open');
    if(towerOpen()) return o(pre+'climb the Hell Tower.','Hell Tower','tower');
    if(armyRoom()) return o(pre+'raise more of the dead.','Gates','gates|open');
    if(betterGear()) return o(pre+'wear the better gear in your bag.','Gear','gear');
    return o(pre+'clear the gates you know again.','Gates','gates|open');
  }
  if(abbeyOpen()&&!clr(ABBEY)) return o('Descend into Vane Abbey and face what waits under the book (recommended Lv '+tierRec(ABBEY,0)+').','Gates','gates|open');
  const top=GATE_N-1, h=heatMax(top), heat=o('Break the '+DUNGEONS[top].name+' on '+HEAT[h].name+' (recommended Lv '+tierRec(top,h)+').','Gates','gates|open');
  if(beat(top)<HEAT.length-1&&P.lvl>=tierRec(top,h)) return heat;
  if(riftOpen()) return o('Reach depth '+(riftBest()+1)+' of the Rift.','The Rift','gates|rift');
  if(towerOpen()) return o('Climb the Hell Tower: your best floor is '+S.tower.best+'.'+(P.lvl<RIFT_LV?' The Rift opens at level '+RIFT_LV+'.':''),'Hell Tower','tower');
  return beat(top)<HEAT.length-1?heat:null;
}
const GOAL_N=3;
function goalsAll(){   // every goal that applies, in order; What next shows the first GOAL_N
  if(!S||S.mode!=='town') return [];
  const P=S.player, g=[], add=(t,b,k)=>g.push({t,b,k});
  if(townOpen()&&bounties().some(b=>bountyDone(b)&&!b.claimed)) add('A bounty is ready to claim.','Bounty board','||bounty');
  if(questDone()&&!S.quest.claimed) add('Today\'s quest is done: claim the reward.','Daily quest','||quest');
  if(P.pts>0) add(P.pts+' stat point'+(P.pts>1?'s':'')+' to spend.','Status','||status');
  if(typeof crTonight==='function'&&crTonight()) add('Tomb robbers come for your crypt tonight: check its posts and traps.','Army','army');   /* R29 */
  if(siegeWarned()) add('A siege comes when '+(S.day>=sg().next?'this':'tomorrow\'s')+' day ends: look to the walls.','Town','town');   /* R18: the systems added since What next was written */
  if(ordersOn()&&orders().pick<0) add('Today\'s orders are posted: take one.','Daily orders','||quest');
  if(P.sp>0) add(P.sp+' skill point'+(P.sp>1?'s':'')+' to spend.','Skills','skills');
  if(SKILLS.some(s=>SKILL_MODS[s.id]&&sk(s.id)>=SK_MAX&&!skMod(s.id))) add('A rank 3 skill upgrade is waiting for your choice.','Skills','skills');
  if(betterGear()) add('Your bag holds gear of a higher tier than you wear.','Gear','gear');
  if(townOpen()&&Object.keys(BUILD).some(k=>{ const c=buildCost(k); return c&&S.gold>=c[0]&&(S.dust||0)>=c[1]; })) add('You can afford a building.','Town','town');
  if(expOut().length) add(expOut().length===1?'A squad in the field waits for your word.':expOut().length+' squads in the field wait for your word.','War table','gates|war');
  if(raidGates().length&&raidPool().some(m=>isCommander(m)&&!inOrder(m))) add('A Commander is free to lead a raid tonight.','War table','gates|war');
  if(trialOpen()&&trialReady()&&!trialBestWeek()) add('This week\'s Trial is not done yet.','Trial','gates|trial');
  if(raidPool().some(m=>markPend(m))) add('A minion is ready to choose its mark.','Army','army');
  if((S.memorial||[]).some(canHonour)) add('You can honour a fallen minion in the Memorial.','Memorial','mem');
  if(GEAR_SLOTS.some(sl=>S.equip[sl]&&canAwaken(S.equip[sl]))) add('A unique you wear can be awakened.','Gear','gear');
  { const n=(S.nem||[])[0]; if(n&&DUNGEONS[n.g]) add(n.name+' waits for you in the '+DUNGEONS[n.g].name+'.','Gates','gates|open'); }
  if(inscSlots()>inscList().length) add('An inscription slot is free.','Collection','titles');
  if(workOpen()&&hfHearts().some(k=>!hfGuard(k.slice(2)))&&S.inv.length<bagMax()) add('A boss heart can be forged into gear.','Forge','market');
  if(titheReady()&&dreadOf()>=DREAD_BANDS[2].min) add('The living are afraid: a tithe would calm them.','Town','town');
  if(Object.keys(BREWS).some(brewCan)) add('You have the parts for a brew.','Market','market');
  if(bmOpen()) add('The black market is open today.','Market','market');
  return g;
}
const goals=()=>goalsAll().slice(0,GOAL_N);
function goalsHTML(){
  const g=goals(), n=nextObjective(); if(!g.length&&!n) return '';
  return '<section class="win goals'+foldCls('goal')+'" aria-labelledby="h-goal"><h2 class="win-h" id="h-goal">What next<span class="fold-sum">'+(g.length+(n?1:0))+'</span>'+foldBtn('goal')+'</h2>'
   +(n?'<button class="next-obj" data-a="goal" data-k="'+n.k+'"><b>Next objective</b><span>'+n.t+'</span><span class="next-go">'+n.b+'</span></button>':'')
   +'<ul class="goal-list">'+g.map(x=>'<li><span>'+x.t+'</span><button class="btn small" data-a="goal" data-k="'+x.k+'">'+x.b+'</button></li>').join('')+'</ul></section>';
}
function goGoal(k){   // "tab|gate sub-tab|side panel": open the tab, then scroll to the panel after the next render (unfolding it)
  const a=String(k||'').split('|');
  if(a[0]) ACTIONS.tab(a[0]); if(a[1]) ACTIONS.gsub(a[1]);
  const id={bounty:'h-bty',quest:'h-quest',status:'h-status'}[a[2]]; if(id){ ui.goto=id; if(VIEW.fold[a[2]]){ delete VIEW.fold[a[2]]; saveView(); } }
}
// ----- bonds on minion cards and the Army tab, and the Codex pages for bonds and event chains
const bondPct=v=>Math.round(Math.abs(v)*100)+'%';
function bondTags(m){   // plain words for the compact row's title and the card's chips
  const t=[]; if(m.bond) t.push('Bonded: '+bondName(m));
  if(moodOn(m)) t.push(m.mood.k==='v'?'Vengeful: '+m.mood.n:'Grieving: '+m.mood.n); return t;
}
function bondChips(m){
  let h=''; if(m.bond) h+='<span class="trait bond" title="+'+bondPct(BOND_ATK)+' attack while the bond holds">Bonded: '+cleanText(bondName(m))+'</span>';
  if(moodOn(m)) h+=m.mood.k==='v'?'<span class="trait mood-v" title="+'+bondPct(BOND_VENGE)+' attack until dawn">Vengeful: '+cleanText(m.mood.n)+'</span>'
    :'<span class="trait mood-g" title="'+bondPct(BOND_GRIEF)+' less attack for a day">Grieving: '+cleanText(m.mood.n)+'</span>';
  return h;
}
function bondsArmyHTML(){   // the Army tab: every bonded pair, and the pairs closest to bonding
  const P=bondPairs(), N=bondNear().slice(0,3); if(!P.length&&!N.length) return '';
  return '<section class="win bonds-w" aria-labelledby="h-bonds"><h2 class="win-h" id="h-bonds">Bonds</h2>'
   +(P.length?'<div class="items">'+P.map(([a,b])=>'<div class="tt-row"><div><h4>'+cleanText(a.nick)+' &amp; '+cleanText(b.nick)+'</h4><div class="u-sub">Bonded &middot; +'+bondPct(BOND_ATK)+' attack each</div></div></div>').join('')+'</div>':'')
   +(N.length?'<p class="u-sub">'+N.map(x=>cleanText(x.a.nick)+' &amp; '+cleanText(x.b.nick)+': '+x.n+'/'+BOND_ROOMS+' rooms together').join(' &middot; ')+'</p>':'')+'</section>';
}
CODEX.splice(CODEX.findIndex(c=>c[0]==='fusion')+1,0,['bonds','Bonds']);
CODEX.splice(CODEX.findIndex(c=>c[0]==='rooms')+1,0,['chains','Event chains']);
function cxBondsHTML(){
  const P=bondPairs();
  return cxP('Two minions that are both standing in your army at the end of '+BOND_ROOMS+' won rooms become Bonded. Each minion has at most one partner. Rooms only count while both fight in the army: the Reserve, the gate and a raid pause the count, and a new partner starts from nothing.')
   +cxP('A bonded minion hits '+bondPct(BOND_ATK)+' harder for as long as the bond holds. Releasing either one, or fusing one into another minion, breaks the bond.')
   +cxP('When one partner is lost for good, the other takes it hard. If it was in your army in that same fight, it is Vengeful: '+bondPct(BOND_VENGE)+' more attack until dawn. If it was anywhere else (benched, waiting, or the loss came on a raid), it is Grieving: '+bondPct(BOND_GRIEF)+' less attack for a day. Either way it is free to bond again. The Memorial remembers who the fallen was bonded to.')
   +'<p class="group-h">Your bonds</p>'+(P.length?cxList(P.map(([a,b])=>cxRow(cleanText(a.nick)+' &amp; '+cleanText(b.nick),'Bonded'))):cxP('None yet.'));
}
function cxChainsHTML(){
  const st=id=>{ const c=chainSt(id); return !c?'Not begun':c.s==='end'?'Ended':'Waiting'; };
  return cxP('Some meetings between rooms are remembered. What you choose is written in the Ledger, and '+CHAIN_DAYS+' or more days later the chain comes back to you in a gate event, once, and ends there. Walking past a first meeting starts nothing; it may come again. A later meeting you walk past waits for another day.')
   +cxP('What comes back depends on what you chose. The Ledger does not say more.')
   +cxList(CHAIN_IDS.map(id=>cxRow(EVENTS[id].name,EVENTS[id].text,st(id))));
}
function mausNote(){ const n=mausN(); return '<p class="q-note mem-maus-n">'+(n?'Mausoleums: '+n+'/'+MAUS_MAX+'. Your minions have +'+Math.round(n*MAUS_K*100)+'% max HP and attack for good.':'In town you may raise a mausoleum over any name here, at most '+MAUS_MAX+'. Each gives every minion +'+Math.round(MAUS_K*100)+'% max HP and attack for good, kept through New Game+.')+'</p>'; }
const mausBtn=(e,i)=>S.mode==='town'&&!e.maus&&mausN()<MAUS_MAX?'<button class="btn small" data-a="maus" data-k="'+i+'"'+(S.gold<mausCost()?' disabled title="Not enough gold"':'')+'>Mausoleum &middot; '+mausCost()+' gold</button>':'';

// ----- the necropolis grows (game-town2.js): specializations and what each new building lets you do
function bldExtra(k){
  if(!blRaw(k)) return ''; let h=upkeepLine(k);
  if(SPEC[k]){ const done=[3,5].filter(lv=>S.spec&&S.spec[k]&&S.spec[k][lv]).map(lv=>'<b>'+specName(k,lv,S.spec[k][lv])+'</b>: '+SPEC[k][lv][S.spec[k][lv]==='a'?0:1][1]);
    if(done.length) h+='<div class="u-sub b-now">'+done.join(' ')+'</div>';
    for(const lv of specPend(k)) h+='<p class="q-note">Level '+lv+': choose a specialization. It is final for this cycle.</p><div class="btns">'+['a','b'].map((c,i)=>'<button class="btn small" data-a="spec" data-k="'+k+'|'+lv+'|'+c+'" title="'+SPEC[k][lv][i][1]+'">'+SPEC[k][lv][i][0]+'</button>').join('')+'</div>'+'<p class="u-sub">'+SPEC[k][lv].map(x=>'<b>'+x[0]+'</b>: '+x[1]).join(' ')+'</p>'; }
  if(k==='library'&&RESEARCH_ON) h+='<p class="u-sub">Research: '+(S.rp|0)+' points. Study and the tree are on the Skills tab.</p>';   /* R30 */
  if(k==='library') h+=apprHTML();   /* apprentices (game-appr.js) */
  if(k==='library'&&bl('library')>=2){ const c=respecCost(), rd=respecReady(), conf=ui.confirm==='respec';
    h+='<div class="btns"><button class="btn small'+(conf?' warn':'')+'" data-a="respec"'+(rd&&S.gold>=c.g&&(S.dust||0)>=c.d?'':' disabled')+'>'+(conf?'Confirm: every stat point comes back':'Respec your stats &middot; '+(c.g?gold(c.g)+' + '+dust(c.d):'free the first time'))+'</button>'+(rd?'':'<span class="u-sub">Once every '+RESPEC_DAYS+' days.</span>')+'</div>'; }
  if(k==='embalm'){ const L=S.embalm||[]; h+='<p class="u-sub">Kept bodies '+L.length+'/'+embHold()+'. Each run keeps '+embCap()+'.</p>'+L.map((x,i)=>'<div class="b-row"><span>'+x.c.name+' &middot; Lv '+x.c.lvl+'</span><span class="u-sub">spoils in '+Math.max(0,embDays(bl('embalm'))-(S.day-x.day))+' days</span><button class="btn small primary" data-a="embraise" data-k="'+i+'"'+(armyUsed()<slots()?'':' disabled title="Your army is full"')+'>Raise &middot; '+raiseChanceEmb(x.c)+'%</button>'+(gardenOpen()?'<button class="btn small" data-a="plant" data-k="'+i+'"'+(gardenL().length<gardenPlots()?'':' disabled title="Every plot is taken"')+'>Plant</button>':'')+'</div>').join('')+gardenHTML(); }
  if(k==='embalm') h+=psSaltBtn();   /* R33 */
  if(k==='workshop') h+=wsHTML();
  if(k==='yard') h+=psDrillHTML()+retireHTML();   /* bloodlines (game-lines.js) */
  if(k==='yard'&&hasSpec('yard',5,'b')&&(S.reserve||[]).length) h+='<p class="u-sub">Grave Market: sell a Reserve minion.</p><div class="btns">'+S.reserve.filter(m=>!m.lk&&!m.cons).map(m=>'<button class="btn small" data-a="yardsell" data-k="'+m.uid+'">'+m.nick+' &middot; '+gold(Math.round(yardPrice(m)))+'</button>').join('')+'</div>';
  if(k==='temple'&&phylOn()){ const conf=ui.confirm==='shatter'; h+='<p class="u-sub ph-sh">The priests can break the vessel that holds your soul: corruption goes to 0, and Death\'s Door is gone.</p><div class="btns"><button class="btn small'+(conf?' warn':'')+'" data-a="phylshatter"'+(S.gold>=PHYL_SHATTER?'':' disabled title="Not enough gold"')+'>'+(conf?'Confirm: shatter the phylactery':'Shatter the phylactery &middot; '+gold(PHYL_SHATTER))+'</button></div>'; }
  if(k==='temple'&&bl('temple')>=5) h+='<div class="btns"><button class="btn small" data-a="callomen"'+(omenReady()?'':' disabled')+'>Call a new omen'+(omenReady()?'':' &middot; once a week')+'</button></div>';
  return h;
}
// ===== R22 PR A: the Bone Workshop's bench (game-workshop.js) =====
function gardenHTML(){   // the Embalmery's grave garden: plots, growth, fertilizers, grafts
  if(!gardenOpen()) return ''; const L=gardenL(), sel=ui.gsel;
  let h='<p class="group-h">The grave garden '+L.length+'/'+gardenPlots()+'</p>';
  if(!L.length) return h+'<p class="u-sub">Plant a kept body to let it grow: a level a day from the third day, a stage higher from the fifth, rotten from the eighth.</p>';
  return h+L.map((p,i)=>{ const G=gGrowth(p), f=p.f||{}, w=Math.min(100,Math.round(G.d/gRotAt(p)*100));
    const what=G.rot?'Over-ripe: it will rise Rotten':G.st?'Rises '+STAGES[G.st].trim()+(G.lv?', '+G.lv+' level'+(G.lv>1?'s':'')+' higher':''):G.lv?'Rises '+G.lv+' level'+(G.lv>1?'s':'')+' higher':'Rises as it was';
    const ferts=[['meal','Bone Meal',GARDEN_MEAL+' dust: a level'],['salt','Grave Salt','a salt: a day before it rots'+(f.salt?' ('+f.salt+'/'+GARDEN_SALT_MAX+')':'')],['blood','Blood Soil',GARDEN_BLOOD+' mender trophies: it rises Warded'],['moon','Moonlit Water','only on a Pale Tide: a stage more']].concat(PURSE_ON?[['ess','Essence',PS_FERT+' Soul Essence: it ripens a day sooner'],['gsalt','Grain-salt','a sack of grain-salt: as Grave Salt']].filter(([k])=>k==='ess'?SPIRIT_ON&&(f.ess||psEss()>0):VIL_ON&&psSalt()>0):[]);
    return '<div class="b-row gdn"><span>'+p.c.name+' &middot; Lv '+p.c.lvl+' &middot; day '+G.d+(p.g?' &middot; grafted: '+p.g:'')+'</span><button class="btn small primary" data-a="gdnraise" data-k="'+i+'">Raise &middot; '+gardenChance(i)+'%</button>'
     +'<span class="u-sub">'+what+' &middot; +'+G.ch+'% to raise</span><div class="bar gdn-bar"><i class="fill'+(G.rot?' bad':'')+'" style="width:'+w+'%"></i></div>'
     +'<div class="btns">'+ferts.map(([k,n,d])=>'<button class="btn small" data-a="fert" data-k="'+i+'|'+k+'"'+(fertCan(p,k)?'':' disabled')+' title="'+d+'">'+n+((k==='salt'?f.salt>=GARDEN_SALT_MAX:f[k])?' &#10003;':'')+'</button>').join('')
     +(p.g?'':'<button class="btn small" data-a="gsel" data-k="'+i+'"'+(graftOpts(p).length?'':' disabled title="Graft: '+GRAFT_TRO+' trophies of another kind with a kit"')+'>Graft</button>')+'</div>'
     +(sel===i&&!p.g?'<div class="btns">'+graftOpts(p).map(k=>'<button class="btn small" data-a="graft" data-k="'+i+'|'+k+'" title="'+KITS[KIT_OF[k]].name+': '+KITS[KIT_OF[k]].rule+'">'+k+' &middot; '+KITS[KIT_OF[k]].name+'</button>').join('')+'</div>':'')+'</div>'; }).join('');
}
function gardenChance(i){ const p=gardenL()[i]; if(!p) return 0; const G=gGrowth(p), c=Object.assign({},p.c,{lvl:Math.min(S.player.lvl+2,(p.c.lvl|0)+G.lv)},G.rot?{cd:'rot'}:{}); EMB_RAISING=false; GARDEN_RAISING=G.ch; try{ return raiseChance(c); } finally{ GARDEN_RAISING=0; } }
function gardenCxHTML(){
  return '<p class="group-h">The grave garden</p>'+cxP('The Embalmery keeps a garden of 2 plots at level 1 and one more each level. Plant a kept body and raise it later in town: 1-2 days as it was (+'+GARDEN_CH[0]+'% to raise), 3-4 days a level a day past the second (+'+GARDEN_CH[1]+'%), 5-7 days a stage higher and two levels (+'+GARDEN_CH[2]+'%), from day '+GARDEN_ROT+' over-ripe: it rises Rotten, unless Vesh\'s Ice House keeps it.')
   +cxList([cxRow('Bone Meal','A level more.',GARDEN_MEAL+' dust'),cxRow('Grave Salt','It rots a day later, up to '+GARDEN_SALT_MAX+' days.','a salt'),cxRow('Blood Soil','It rises Warded.',GARDEN_BLOOD+' mender trophies'),cxRow('Moonlit Water','A stage more.','a Pale Tide')])
   +'<p class="group-h">Grafting</p>'+cxP('A planted body can be grafted once with '+GRAFT_TRO+' trophies of another kind that has a kit: it rises with that kit as an echo at '+Math.round(GRAFT_K*100)+'% strength.');
}
function wxChip(){   // the day bar: the season and today's weather (tomorrow's with the Bell Tower or a god)
  if(!WX_ON||!S) return ''; const s=seasonOf(S.day), w=wxNow(), t=wxSeen()?wxOf(S.day+1):null;
  return '<span class="wx-chip wx-'+w+'" title="'+s.name+': '+s.d+' '+WEATHER[w].name+': '+WEATHER[w].d+(t?' Tomorrow: '+WEATHER[t].name+'.':'')+'">'+s.name+' &middot; '+WEATHER[w].name+'</span>'+(seasonDay()===FEST_DAY?'<span class="wx-chip wx-fest" title="'+FESTS[s.id].d+'">'+FESTS[s.id].name+'</span>':'');
}
function wxCxHTML(){
  return '<p class="group-h">Seasons</p>'+cxP('The year has four seasons of '+SEASON_LEN+' days, starting again after day '+YEAR_LEN+'. Today: '+wxLine())
   +cxList(SEASONS.map(s=>cxRow(s.name,s.d)))
   +'<p class="group-h">Weather</p>'+cxP('Every day has weather from its season. It shows beside the day count; the Bell Tower or a god shows tomorrow\'s too. A storm never strikes the killing blow.')
   +cxList(Object.keys(WEATHER).map(k=>cxRow(WEATHER[k].name,WEATHER[k].d,SEASONS.filter(s=>WX_TABLE[s.id][k]).map(s=>s.name).join(', '))))
   +'<p class="group-h">Festivals</p>'+cxP('The living keep a festival on day '+FEST_DAY+' of every season.')+cxList(SEASONS.map(s=>cxRow(FESTS[s.id].name,FESTS[s.id].d,s.name)))
   +wxSysCxHTML()   /* R42 */
   +'<p class="group-h">Seasonal foes</p>'+cxP('In their season one foe in five in some gates comes as a variant that resists one more type by '+Math.round(WX_VAR_RES*100)+'%. In the Harvest one gate room in eight may hold a Scarecrow-thing: an elite, tougher, weak to fire.')+cxList(Object.keys(WX_VARS).map(k=>cxRow(WX_VARS[k].pre,'Resists '+DTYPE[WX_VARS[k].res].name.toLowerCase()+'.',WX_VARS[k].gates.map(i=>DUNGEONS[i].name).join(', '))))
   +'<p class="group-h">The gods\' seasons</p>'+cxP('Each god likes a season: deeds count '+Math.round((WX_GOD-1)*100)+'% more in it (Ulm\'s Harvest +'+Math.round((WX_ULM-1)*100)+'%). Morrow: the Thaw. The Choir: the High Sun. Ulm: the Harvest. Vesh: the Long Dark. At rank '+WX_CALL_RANK+' Vesh can call snow and Morrow clear skies for tomorrow, once a week. Snow freezes the Oil cauldron.');
}
function apprHTML(){   // the Library: apprentices, their armies and tasks
  if(!APPR_ON||!apprOpen()) return ''; const L=apprL(), c=S.apprCand, why=apprRecruitWhy(), sel=ui.apsel;
  let h='<p class="group-h">Apprentices '+L.length+'/'+Math.max(apprCap(),L.length)+'</p>';
  if(c&&L.length<apprCap()) h+='<div class="b-row ap-cand"><span>'+c.n+', '+APPR_FROM[c.o]+'</span> <span class="u-tag">'+APPR_TEMPS[c.t].name+'</span><button class="btn small primary" data-a="aprec"'+(why?' disabled title="'+why+'"':'')+'>Take as apprentice &middot; '+gold(apprCost())+'</button><span class="u-sub">'+APPR_TEMPS[c.t].good+' <i>'+APPR_TEMPS[c.t].bad+'</i></span></div>';
  else if(why&&!L.length) h+='<p class="u-sub">'+why+'</p>';
  return h+L.map((a,i)=>{ const T=APPR_TEMPS[a.t], t=a.task, conf=ui.confirm==='apdis'+i, odds=t&&['farm','climb','hold'].includes(t.k)?' <span class="u-sub">'+Math.round(apprOdds(a)*100)+'%</span>':t&&t.k==='exp'&&RK[t.di]?' <span class="u-sub">'+Math.round(spkExpOdds(a,t.di)*100)+'%</span>':t&&t.k==='pit'&&pitOpen()&&pitNext()!=null?' <span class="u-sub">'+Math.round(spkApprPitOdds(a)*100)+'%</span>':'';
    const tname=!t?'Resting':t.k==='farm'?'Farming the '+DUNGEONS[t.di].name:t.k==='study'?'Studying the '+t.kind:t.k==='climb'?'Climbing Tower floors '+apprClimbF()+'+':t.k==='exp'&&DUNGEONS[t.di]?'Leading an expedition to the '+DUNGEONS[t.di].name:APPR_TASKS[t.k];
    let r='<div class="ap-card"><div class="b-row"><span><b>'+a.n+'</b> <span>Lv '+a.lvl+'</span> <span class="u-tag">'+T.name+'</span>'+(a.p?' <span class="u-tag" title="'+APPR_PATH[a.p].d+'">'+APPR_PATH[a.p].name+'</span>':'')+(apprDevoted(a)?' <span class="u-tag">Devoted</span>':'')+'</span><span><span class="u-sub">'+tname+'</span>'+odds+'</span></div>'
     +'<div class="u-sub">Loyalty '+a.loy+'/100</div><div class="bar ap-loy"><i class="fill'+(a.loy<25?' bad':'')+'" style="width:'+a.loy+'%"></i></div>'
     +'<div class="u-sub"><span>Their dead '+(a.army||[]).length+'/'+apprArmyMax(a)+'</span> '+((a.army||[]).map(m=>'<span>'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</span> <button class="btn tiny" data-a="aptake" data-k="'+i+'|'+m.uid+'" title="Back to you">&times;</button>').join(' ')||'<span>none yet</span>')+'</div>';
    const tk=[['rest','Rest',''],...apprFarmGates().map(di=>['farm|'+di,'Farm: '+DUNGEONS[di].name,'']),['tend','Tend the garden',apprTaskWhy('tend')],['hold','Hold the walls',apprTaskWhy('hold')],['climb','Climb the Tower',apprTaskWhy('climb')]].concat(SPOKES_ON?[['crypt',APPR_TASKS.crypt,apprTaskWhy('crypt')||((a.army||[]).length?'':'Give them a minion first.')],['pit',APPR_TASKS.pit,apprTaskWhy('pit')||((a.army||[]).length?'':'Give them a minion first.')]].concat(a.p&&(a.army||[]).length?raidGates().map(di=>['exp|'+di,'Expedition: '+DUNGEONS[di].name+' &middot; '+Math.round(spkExpOdds(a,di)*100)+'%','']):[]):[]);   /* R34 (game-spokes.js) */
    r+='<div class="btns">'+tk.map(([k,n,w])=>{ const on=k==='rest'?!t:t&&(t.k+(t.di!=null&&(t.k==='farm'||t.k==='exp')?'|'+t.di:''))===k; return '<button class="btn small'+(on?' primary':'')+'" data-a="apset" data-k="'+i+'|'+k+'"'+(w?' disabled title="'+w+'"':'')+'>'+n+(k.startsWith('farm')?' &middot; '+Math.round(apprOdds(a,{k:'farm',di:+k.split('|')[1]})*100)+'%':'')+'</button>'; }).join('')
     +(bl('library')?'<button class="btn small'+(t&&t.k==='study'?' primary':'')+'" data-a="apsel" data-k="s'+i+'"'+(apprStudyKinds().length?'':' disabled')+'>Study&hellip;</button>':'')+'</div>';
    if(sel==='s'+i) r+='<div class="btns">'+apprStudyKinds().slice().sort((x,y)=>(S.kills[x]|0)-(S.kills[y]|0)).slice(0,10).map(k=>'<button class="btn small" data-a="apset" data-k="'+i+'|study|'+k+'">'+k+' &middot; '+(S.kills[k]|0)+' kills</button>').join('')+'</div>';
    const pool=S.army.concat(S.reserve||[]).filter(apprGiveable), full=(a.army||[]).length>=apprArmyMax(a);
    r+='<div class="btns"><button class="btn small" data-a="apsel" data-k="g'+i+'"'+(full||!pool.length?' disabled':'')+'>Give a minion&hellip;</button><button class="btn small" data-a="apgift" data-k="'+i+'"'+(apprGiftCan(a)?'':' disabled')+' title="Loyalty +'+APPR_GIFT+', once a day">Gift &middot; '+gold(apprGiftCost(a))+'</button><button class="btn small'+(conf?' warn':'')+'" data-a="apdis" data-k="'+i+'">'+(conf?'Confirm: let '+a.n+' go':'Dismiss')+'</button></div>';
    if(!a.p&&(a.lvl|0)>=APPR_ORD_LV){ const w=apprOrdWhy(a); r+='<div class="btns"><span class="u-sub">Ordain &middot; '+gold(APPR_ORD_G)+':</span>'+Object.keys(APPR_PATH).map(p=>'<button class="btn small" data-a="apord" data-k="'+i+'|'+p+'"'+(w?' disabled title="'+w+'"':' title="'+APPR_PATH[p].d+'"')+'>'+APPR_PATH[p].name+'</button>').join('')+'</div>'; }
    if(sel==='g'+i&&!full) r+='<div class="btns">'+pool.map(m=>'<button class="btn small" data-a="apgive" data-k="'+i+'|'+m.uid+'">'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</button>').join('')+'</div>';
    if((a.log||[]).length) r+='<div class="u-sub ap-log">'+a.log.map(x=>'Day '+x.d+': '+a.n+' '+x.m).join('<br>')+'</div>';
    return r+'</div>'; }).join('');
}
function apprCxHTML(){
  return '<p class="group-h">Apprentices</p>'+cxP('The Library takes an apprentice at level 2, a second at level 4 and a third at level 5 once the abbey has fallen ('+APPR_COST.map(g=>g+' gold').join(', ')+'). A new face comes each week. Each has a temperament, a level (they learn from their tasks, up to two levels under you) and loyalty: it rises with success, gifts and the minions you give them, and falls with losses and refusals. At 0 they leave and take their dead with them.')
   +cxList(APPR_TEMP_IDS.map(k=>cxRow(APPR_TEMPS[k].name,APPR_TEMPS[k].good+' '+APPR_TEMPS[k].bad)))
   +'<p class="group-h">Tasks</p>'+cxP('Each dawn every apprentice does the task you set, until you change it. Fights use their dead and themselves against the target, like a raid; a lost fight may cost them minions.')
   +cxList([cxRow('Farm a gate','Half a raid night\'s gold, trophies, and sometimes a body: they raise it into their army, or keep it for your Embalmery.','a cleared gate '+APPR_GAP+'+ levels under you'),cxRow('Study','Three kills\' worth of study on a kind, more from level 10.','the Library'),cxRow('Tend the garden','Every planted body grows a day faster.','the grave garden'),cxRow('Hold the walls','On a siege night they try to hold the first wave for you.','sieges'),cxRow('Climb the Tower','Gold and Tower trophies '+APPR_CLIMB+' floors under your best.','floor '+(APPR_CLIMB+10))])
   +'<p class="group-h">Ordination and the Devoted</p>'+cxP('At level '+APPR_ORD_LV+' and loyalty '+APPR_ORD_LOY+' an apprentice can be ordained on a path for '+APPR_ORD_G+' gold: their tasks pay '+Math.round((APPR_ORD_PAY-1)*100)+'% more and they take the path\'s passive at half strength. At loyalty '+APPR_DEV_AT+' they become Devoted, while loyalty stays '+APPR_DEV_KEEP+' or more: once a siege they take the blow that would fell you, and you stand at half your HP.')
   +cxList(Object.keys(APPR_PATH).map(p=>cxRow(APPR_PATH[p].name,APPR_PATH[p].d)))
   +'<p class="group-h">Betrayal and succession</p>'+cxP('An Ambitious apprentice whose loyalty falls under '+APPR_DEFECT_LOY+' may go over to the rival while the rival\'s war runs. They wait in the first room of their gate with two of their dead. After Keep writing, New Game+ can pass the Ledger to an ordained apprentice: the new cycle\'s hero takes their temperament as a perk and three of their dead as a Reserve, and the old keeper stays on as the Mentor (+'+APPR_MENTOR_XP+'% XP).')
   +cxList(APPR_TEMP_IDS.map(k=>cxRow(APPR_TEMPS[k].name+' heir',APPR_HEIR[k].d+'.')));
}
function retireHTML(){   // the Charnel Yard: retire an Elder or older minion into its line
  if(!LINES_ON) return ''; const L=S.army.concat(S.reserve||[]).filter(m=>lineCan(m)&&!m.lk&&!m.wall); if(!L.length) return '';
  return '<p class="u-sub">Retire an Elder or older minion: it leaves for the Memorial with a headstone and counts twice in its line.</p>'+L.map(m=>{ const k=lineKind(m), conf=ui.confirm==='retire'+m.uid;
    return '<div class="b-row"><span>'+m.nick+' &middot; '+mName(m)+' &middot; Lv '+m.lvl+'</span><button class="btn small'+(conf?' warn':'')+'" data-a="retire" data-k="'+m.uid+'">'+(conf?'Confirm: retire '+m.nick:'Retire')+'</button><span class="u-sub">'+(lineTxt(k)||'No line yet')+' &rarr; '+Math.min(LINE_CAP,lineN(k)+2)+'</span></div>'; }).join('');
}
function linesCxHTML(){
  const own=Object.keys(S.lines||{}).filter(k=>lineN(k)>0).sort((a,b)=>lineN(b)-lineN(a));
  return '<p class="group-h">Bloodlines</p>'+cxP('An Elder or older minion that falls adds an ancestor to its kind\'s line (at most '+LINE_CAP+'). A minion of that kind raised later inherits from the line as it stands: '+[1,2,3,5,8].map(n=>n+': +'+Math.round(LINE_K[n]*100)+'%').join(', ')+' to every stat; from 2 ancestors a '+Math.round(LINE_TR[2]*100)+'% chance ('+Math.round(LINE_TR[3]*100)+'% from 3, sure from 5) to rise with an ancestor\'s trait instead of a random one; from '+LINE_LV_AT+' a level higher; at '+LINE_MARK_AT+' its Elder mark comes from an ancestor without a choice.')
   +'<p class="group-h">Retirement</p>'+cxP('At the Charnel Yard an Elder or older minion can be retired: it leaves for good, goes to the Memorial with a headstone at no cost, and counts twice in its line.')
   +(own.length?cxList(own.map(k=>cxRow(k,lineOf(k).map(x=>x.n+(x.t&&TRAITS[x.t]?' ('+TRAITS[x.t].name+')':'')+(x.dbl?', retired':'')).join(', '),lineN(k)+'/'+LINE_CAP))):'');
}
function consCxHTML(){
  return '<p class="group-h">Constructs</p>'+cxP('The Bone Workshop (Crypt level 2) sews a construct from four slots. The frame gives its role and HP, and its gate sets the tier. The arms give its attack (a striker\'s arms strike with its gate\'s damage). The head gives its kind\'s kit as a full echo and a trait for its role: a vanguard\'s Stalwart, a striker\'s Vicious, a mender\'s Warded, a reaper\'s Wrathful, a hexer\'s Hexing. The core is a spare boss heart (+'+b100(CONS_HEART)+'% HP and attack, +'+b100(CONS_HEART_SB)+'% from a secret master), a Soul core ('+CONS_SOUL_DUST+' bone dust: a Soul once a room when it kills) or a Rift core ('+CONS_SHARD+' shards: +'+b100(CONS_SHARD_K)+'% attack, +'+b100(CONS_SHARD_RIFT)+'% in the Rift). Parts below the frame\'s gate cost '+b100(CONS_LOW)+'% a step.')
   +(PACE_ON?cxP('The Workshop also opens once your crypt has held '+PACE_WS_HELD+' raids, and your first construct\'s parts take half the trophies.'):'')   /* R38 */
   +cxP('Parts are sewn from '+CONS_TROPHIES+' trophies of one kind, or cut from a body kept in the Embalmery. Building costs '+CONS_GOLD+' gold and '+CONS_DUST+' bone dust a tier, and a watch. A construct levels and evolves like any minion but can never be fused. It never shatters: it breaks, and after a day the Workshop repairs it for '+CONS_REPAIR_G+' gold and '+CONS_REPAIR_D+' dust a tier. A part can be replaced in town for '+CONS_REPLACE+' gold a tier; the old part is lost.')
   +cxP('Each stage of evolution opens a fifth slot, filled in town like a replaced part:')+cxList(CONS_EVO_IDS.map(k=>cxRow(CONS_SLOT_NAME[k],evoRule(k),STAGES[CONS_EVO[k]].trim())))
   +(consOpen()?cxP('You keep '+consN()+' of '+consCap()+' constructs.'):'');
}
function wsSt(){ ui.ws=ui.ws&&typeof ui.ws==='object'?ui.ws:{s:'fr'}; return ui.ws; }
function wsPickHTML(){   // what can go in the slot picked now: parts, or cores
  const W=wsSt(), s=W.s||'fr', rep=W.r!=null;
  if(s==='co'||s==='c2'){ const o=coreOpts(); return o.length?o.map(([k,n])=>'<button class="btn small'+(W.co===k&&!rep?' primary':'')+'" data-a="wspick" data-k="'+k+'">'+(k==='soul'?'Soul core &middot; '+dust(CONS_SOUL_DUST):k==='shard'?'Rift core &middot; '+CONS_SHARD+' shards':n)+'</button>').join(''):'<span class="u-sub">No core at hand. A core is a spare boss heart, '+CONS_SOUL_DUST+' bone dust or '+CONS_SHARD+' Rift shards.</span>'; }
  const K=partKinds().filter(k=>s!=='pl'||kindInfo(k).role==='vanguard'); return K.length?K.map(k=>{ const I=kindInfo(k); return '<button class="btn small'+(W[s]===k&&!rep?' primary':'')+'" data-a="wspick" data-k="'+k+'" title="'+ROLES[I.role].label+' &middot; '+DUNGEONS[Math.min(I.g,DUNGEONS.length-1)].name+'">'+k+' &times;'+partsOf(k)+'</button>'; }).join(''):'<span class="u-sub">No parts yet. Sew them from trophies or cut them from kept bodies.</span>';
}
function wsPreviewHTML(c){
  const m=consPreview(c), p=consCost(c), kits=consKits(m).map(k=>KITS[k]?KITS[k].name:k), why=consWhy(c), T=consTier(c);
  return '<div class="ws-card"><b>'+m.name+'</b> <span class="u-sub">'+ROLES[m.role].label+' &middot; Lv '+m.lvl+'</span>'
   +'<div class="u-sub">HP '+m.maxHp+' &middot; attack '+m.atk+' &middot; '+DTYPE[consType(m)||'phys'].name+' blows'+(T&&T.t>T.avg?' &middot; mismatched parts: -'+Math.round(CONS_LOW*(T.t-T.avg)*100)+'%':'')+'</div>'
   +(kits.length||(m.ht&&m.ht.length)?'<div class="u-sub">Head: '+kits.map(k=>k+' (a full echo)').concat((m.ht||[]).map(t=>TRAITS[t]?TRAITS[t].name:t)).join(', ')+'</div>':'')
   +(c.co?'<div class="u-sub">Core: '+coreName(c.co)+'</div>':'')
   +'<div class="btns"><button class="btn small primary" data-a="wsbuild"'+(why?' disabled title="'+why+'"':'')+'>Build &middot; '+gold(p.g)+' + '+dust(p.d)+' &middot; a watch</button>'+(why?'<span class="u-sub">'+why+'</span>':'')+'</div></div>';
}
function wsHTML(){
  if(!consOpen()) return ''; const W=wsSt(), slots=CONS_SLOTS.concat(hasSpec('workshop',5,'a')?['h2']:[]), rep=W.r!=null&&consAll().find(m=>m.uid===W.r&&!m.broken);
  if(W.r!=null&&!rep) delete W.r;
  let h='<p class="group-h">The bench</p>';
  const sw=sewable(), body=(S.embalm||[]).map((x,i)=>[x,i]).filter(([x])=>x.c&&!x.c.boss&&kindInfo(x.c.base));
  if(sw.length) h+='<p class="u-sub">Sew a part from '+partTrophies()+' trophies:</p><div class="btns">'+sw.map(n=>'<button class="btn small" data-a="wssew" data-k="'+n+'">'+n+'</button>').join('')+'</div>';
  if(body.length) h+='<p class="u-sub">Cut a kept body into '+(hasSpec('workshop',3,'b')?'two parts':'a part')+':</p><div class="btns">'+body.map(([x,i])=>'<button class="btn small" data-a="wscut" data-k="'+i+'">'+x.c.name+'</button>').join('')+'</div>';
  if(rep){ const T=consTier(rep.cons), g=CONS_REPLACE*((T?T.t:0)+1); h+='<p class="q-note">Replacing a part of '+rep.nick+'. The old part is lost. Pick the slot, then the new part. Cost: '+gold(g)+'</p>'; }
  const shown=rep?slots.concat(CONS_EVO_IDS):slots;
  h+='<div class="btns">'+shown.map(s=>{ const v=rep?rep.cons[s]:W[s], lock=rep&&CONS_EVO[s]&&!evoOpen(rep,s); if(lock) return '<button class="btn small" disabled title="'+evoRule(s)+'">'+CONS_SLOT_NAME[s]+': at '+STAGES[CONS_EVO[s]].trim()+'</button>'; return '<button class="btn small'+(W.s===s?' primary':'')+'" data-a="wsslot" data-k="'+s+'"'+(CONS_EVO[s]?' title="'+evoRule(s)+'"':'')+'>'+CONS_SLOT_NAME[s]+': '+(v?(s==='co'||s==='c2'?coreName(v):s==='fr'?v+' ('+ROLES[kindInfo(v).role].label+')':v):'empty')+'</button>'; }).join('')+(rep?'<button class="btn small" data-a="wsrep" data-k="">Done</button>':'')+'</div>';
  if(rep&&CONS_EVO[W.s]) h+='<p class="u-sub">'+evoRule(W.s)+'</p>';
  h+='<div class="btns">'+wsPickHTML()+'</div>';
  if(!rep&&W.fr&&W.ar&&W.hd) h+=wsPreviewHTML({fr:W.fr,ar:W.ar,hd:W.hd,co:W.co||'',h2:W.h2});
  const own=consAll();
  if(own.length) h+='<p class="group-h">Constructs '+own.filter(m=>!m.broken).length+'/'+consCap()+'</p>'+own.map(m=>{ const c=m.broken!=null?consRepairCost(m):null, rd=m.broken!=null&&consRepairReady(m);
    return '<div class="b-row"><span>'+m.nick+' &middot; '+m.name+' &middot; Lv '+m.lvl+'</span>'
     +(m.broken!=null?'<button class="btn small" data-a="wsfix" data-k="'+m.uid+'"'+(rd&&S.gold>=c.g&&(S.dust||0)>=c.d?'':' disabled')+'>'+(rd?'Repair'+(c.g?' &middot; '+gold(c.g)+' + '+dust(c.d):' &middot; free'):'Broken: it can be mended tomorrow')+'</button>'+(rd&&psPlateCan(m)?'<button class="btn small" data-a="wsfix" data-k="'+m.uid+'|o"'+((S.dust||0)>=c.d?'':' disabled')+'>Repair with plates &middot; '+PS_PLATE+' ore + '+dust(c.d)+'</button>':'')
      :'<button class="btn small" data-a="wsrep" data-k="'+m.uid+'">Replace a part</button>')+'<span class="u-sub">'+[m.cons.fr,m.cons.ar,m.cons.hd].concat(m.cons.h2?[m.cons.h2]:[]).join(' / ')+' &middot; '+coreName(m.cons.co)+CONS_EVO_IDS.filter(k=>m.cons[k]).map(k=>' &middot; '+CONS_SLOT_NAME[k]+': '+(k==='c2'?coreName(m.cons[k]):m.cons[k])).join('')+'</span></div>'; }).join('');
  return h;
}
function raiseChanceEmb(c){ EMB_RAISING=true; try{ return raiseChance(Object.assign({},c,hasSpec('embalm',5,'b')?{lvl:Math.min(S.player.lvl+2,c.lvl+3)}:{})); } finally{ EMB_RAISING=false; } }

// ===== R14 PR A: siege tiers, walls and the living by tier (game-siege2.js) =====
function siegeTiersCx(){
  return '<p class="group-h">Siege tiers</p>'+cxP('Sieges climb through '+STIER_MAX+' tiers. Two sieges held in a row raise the tier by one; a lost siege lowers it by one. The town\'s dread moves the tier a siege is fought at: Calm one lower, Terror one higher. Each tier pays more: '+STIER_PAY.map((p,i)=>'tier '+(i+1)+' x'+p).join(', ')+'.')
   +cxList(STIERS.map((t,i)=>cxRow(t.name,t.rule,'Tier '+(i+1))))
   +'<p class="group-h">Walls</p>'+cxP('On the night of a siege, before the first wave, choose the wall you hold. The Graveyard is the usual fight.')
   +cxList(ROAD_IDS.map(k=>cxRow(ROADS[k].name,ROADS[k].desc)))
   +'<p class="group-h">The living by tier</p>'+cxList(Object.keys(SIEGE2_FOES).map(k=>{ const F=SIEGE2_FOES[k], kt=KIT_OF[F[0]]; return cxRow(F[0],ROLES[F[1]].label+(kt?'. '+KITS[kt].name+': '+KITS[kt].rule:''),'Tier '+(STIER_WAVES.findIndex(W=>W&&W.some(w=>w.some(x=>x.replace('*','')===k)))+1)); }))
   +'<p class="group-h">Siege works</p>'+cxP('Built once on the Town tab with gold and bone dust; each serves every siege after.')+cxList(WORK_IDS.map(k=>cxRow(WORKS[k].name+(worksOwn(k)?' (built)':''),WORKS[k].desc,WORKS[k].g+' gold'+(WORKS[k].d?', '+WORKS[k].d+' dust':''))))
   +'<p class="group-h">The Inquisition</p>'+cxP('Reaching tier '+STIER_MAX+' makes the next siege the Purge: the Grand Inquisitor, five waves, every wall at once, whatever the dread. Break it and the Inquisition sues for peace: no siege for '+PEACE_DAYS+' days, the town falls Calm, and the Grand Inquisitor\'s heart goes to the Forge; the sieges restart at tier '+PURGE_RESET+'. Lose it and the tier falls to '+PURGE_RESET+'; the Purge comes again at tier '+STIER_MAX+'.')
   +cxList(SIEGE_ARC.filter(a=>(sg().arc|0)>=a.t-1).map(a=>cxRow(a.name,a.m,'Tier '+a.t)))+(sg().purge?cxP('Purges broken: '+sg().purge.won+'.'):'')
   +(STIERS_ON&&T_('sieges')?cxP('Your sieges stand at tier '+stierRaw()+(siegeTier()!==stierRaw()?' (tier '+siegeTier()+' with the town\'s dread)':'')+'.'):'');
}
// ----- R26: spirits and soulbinding (game-spirit.js)
const soKitName=n=>spiritBoss(n)?'Boss':KITS[KIT_OF[n]]?KITS[KIT_OF[n]].name:'';
function soPowTxt(n,slot,t){ const P=soPow(n,slot); if(!P) return ''; const K=soK({n,t,emp:0}); return P.st?STATL[P.st][0]+' line ('+(P.v>1?'x'+P.v+' ':'')+'a rolled line of the item\'s set at '+Math.round(K*100)+'%)':P.d(P.v*K); }
function soLineHTML(it){ if(!it.so||!SPIRIT_ON) return ''; const e=it.so.emp|0;
  return '<div class="i-so"><span class="so-gem'+(spiritBoss(it.so.n)?' boss':'')+'" aria-hidden="true"></span>Soul socket &middot; '+it.so.n+' ('+RANKS[it.so.t]+')'+(e?' &middot; empowered '+e+'/'+SO_EMP_MAX:'')+': <b>'+soDesc(it)+'</b></div>'; }
function lanternHTML(){ if(!SPIRIT_ON||!S.run) return ''; const n=(S.run.lantern||[]).length, L=spellsL(); if(!n&&!L.length&&S.player.lvl<5&&!psDoorBtn()) return '';
  const why=spellWhy();
  return '<div class="btns sp-row"><span class="lantern" title="Spirits of failed raises ride here until you are home. A run that falls loses them.">Lantern '+n+'/'+lanternCap()+'</span>'
   +L.map((k,i)=>{ const K=spellKit(k), p=spiritParse(k); return '<button class="btn small spell" data-a="spell" data-k="'+i+'" title="'+SPELL[K].d+' Free: no mana, no turn; one a room."'+(why?' disabled':'')+'>'+p.n+'</button>'; }).join('')+psDoorBtn()+'</div>'; }
function spiritsHTML(){
  if(!SPIRIT_ON) return ''; const ks=Object.keys(S.spirits||{}).filter(k=>S.spirits[k]>0).sort(), sel=ks.includes(ui.spk)?ui.spk:null, alt=bl('altar')>0;
  let h='<p class="group-h">Spirit Ledger &middot; '+(S.essence||0)+' Soul Essence</p>'+brief('spirits','A body that fails its raise leaves a spirit of its kind '+Math.round(SPIRIT_CH*100)+'% of the time ('+Math.round(SPIRIT_CH_ELITE*100)+'% an elite, always a boss), if its kind has a kit or is a boss. Spirits ride in the lantern ('+LANTERN+' places, '+(LANTERN+LANTERN_ALT)+' with the Altar at level '+LANTERN_ALT_LV+') and bank here when you come home; a run that falls loses them. At the Altar a spirit binds into a piece of gear as its soul socket: the kind\'s kit gives the power, by slot. Its strength grows with the spirit\'s gate and the kind\'s bestiary mastery (Ledgered x1.5). Rebinding destroys the old spirit. Every three Souls you did not spend in a run bank as one Soul Essence, which empowers a socket (+'+Math.round(SO_EMP*100)+'% a step, up to +'+Math.round(SO_EMP*SO_EMP_MAX*100)+'%).','q-note');
  if(!alt) h+='<p class="q-note">Build the Altar to bind spirits.</p>';
  if(!ks.length) h+='<p class="lede">No spirits yet. Failed raises leave them.</p>';
  else h+='<div class="chips">'+ks.map(k=>{ const p=spiritParse(k); return '<button class="btn small'+(k===sel?' primary':'')+'" data-a="spk" data-k="'+k+'" aria-pressed="'+(k===sel)+'">'+p.n+' ('+RANKS[p.t]+') &times;'+S.spirits[k]+'</button>'; }).join('')+'</div>';
  if(sel){ const p=spiritParse(sel);
    h+='<div class="q-note">'+p.n+': '+(soKitName(p.n))+'. '+GEAR_SLOTS.map(sl=>'<b>'+SLOTS[sl]+'</b>: '+(soPowTxt(p.n,sl,p.t)||'no power')).join(' &middot; ')+'</div>';
    { const ww=wispWhy(sel), K=spellKit(sel); h+='<div class="btns"><button class="btn small" data-a="spslot" data-k="'+sel+'"'+(spellsL().length>=SPELL_MAX?' disabled':'')+' title="'+(K?SPELL[K].d:'')+'">Slot as a spell ('+spellsL().length+'/'+SPELL_MAX+')</button>'
      +(spiritBoss(p.n)?'':'<button class="btn small" data-a="wisp" data-k="'+sel+'"'+(ww?' disabled title="'+ww+'"':'')+'>Free as a wisp ('+WISP_TXT[WISP_OF[KIT_OF[p.n]]]+') &middot; '+WISP_ESS+' essence</button>')+'</div>'; }
    const gear=GEAR_SLOTS.map(sl=>S.equip[sl]).filter(Boolean).concat(S.inv.filter(it=>ITEM[it.id]&&GEAR_SLOTS.includes(ITEM[it.id].slot)));
    h+='<div class="items">'+gear.map(it=>{ const why=soBindWhy(sel,it), worn=GEAR_SLOTS.some(sl=>S.equip[sl]===it);
      return '<div class="tt-row"><div><h4>'+ITEM[it.id].name+(worn?' <span class="u-tag">worn</span>':'')+'</h4><div class="u-sub">'+SLOTS[ITEM[it.id].slot]+(it.so?' &middot; holds '+it.so.n+'\'s spirit (rebinding destroys it)':'')+'</div></div><button class="btn small'+(why?'':' primary')+'" data-a="sobind" data-k="'+sel+'|'+it.u+'"'+(why?' disabled title="'+why+'"':'')+'>Bind</button></div>'; }).join('')+'</div>'; }
  if(spellsL().length) h+='<p class="group-h">Spirit spells &middot; '+spellsL().length+'/'+SPELL_MAX+'</p><div class="items">'+spellsL().map((k,i)=>{ const K=spellKit(k), p=spiritParse(k); return '<div class="tt-row"><div><h4>'+p.n+' ('+RANKS[p.t]+')</h4><div class="u-sub">'+SPELL[K].d+'</div></div><button class="btn small" data-a="spun" data-k="'+i+'">Unslot</button></div>'; }).join('')+'</div>';
  if(S.wisps) h+='<p class="group-h">Wisps &middot; '+wispN()+'/'+WISP_MAX+'</p><p class="q-note">'+Object.keys(WISP_TXT).filter(x=>wispB(x)).map(x=>WISP_TXT[x].replace('1%',wispB(x)+'%')).join(' &middot; ')+'</p>';
  { const bc=bossCallable(); if(bc.length) h+='<p class="group-h">Call a boss back &middot; '+BOSS_CALL+' essence</p><div class="chips">'+bc.map(n=>'<button class="btn small" data-a="bcall" data-k="'+n+'"'+(bossCallWhy(n)?' disabled':'')+'>'+n+'</button>').join('')+'</div>'; }
  const so=GEAR_SLOTS.map(sl=>S.equip[sl]).filter(it=>it&&it.so).concat(S.inv.filter(it=>it.so));
  if(so.length) h+='<p class="group-h">Soul sockets</p><div class="items">'+so.map(it=>{ const c=soEmpCost(it);
    return '<div class="tt-row"><div><h4>'+ITEM[it.id].name+'</h4><div class="u-sub">'+soLineHTML(it)+'</div></div>'+(c==null?'<span class="u-tag ok">Fully empowered</span>':'<button class="btn small" data-a="soemp" data-k="'+it.u+'"'+((S.essence||0)<c?' disabled':'')+'>Empower &middot; '+c+' essence</button>')+'</div>'; }).join('')+'</div>';
  return h;
}
function spiritCxHTML(){ if(!SPIRIT_ON) return '';
  return '<p class="group-h">Spirits</p>'+cxP('A body that fails its raise leaves a spirit of its kind '+Math.round(SPIRIT_CH*100)+'% of the time, '+Math.round(SPIRIT_CH_ELITE*100)+'% for an elite and always for a boss (kinds with a kit, and bosses). They ride in the Spirit Lantern ('+LANTERN+' places, '+(LANTERN+LANTERN_ALT)+' with the Altar at level '+LANTERN_ALT_LV+') and bank in the Spirit Ledger (Bone Market, Spirit Ledger) when you come home. A run that falls loses its lantern, unless you follow Vesh.')
   +'<p class="group-h">Soulbinding</p>'+cxP('At the Altar a spirit binds into a weapon, armor or relic as its soul socket, one each; rebinding destroys the old spirit. Strength: 60% from gate E up to full from gate S, times the kind\'s mastery (Known x1.1, Mastered x1.25, Ledgered x1.5), times its empowering. A boss\'s spirit binds its echo.')
   +cxList(KIT_IDS.map(K=>cxRow(KITS[K].name,GEAR_SLOTS.map(sl=>{ const P=SOCK[K][SO_SL[sl]]; return SLOTS[sl]+': '+(!P?'none':P.st?STATL[P.st][0]+' line':P.d(P.v)); }).join(' · '))).concat([cxRow('A boss',GEAR_SLOTS.map(sl=>{ const P=SOCK_BOSS[SO_SL[sl]]; return SLOTS[sl]+': '+(P.st?STATL[P.st][0]+' line':P.d(P.v)); }).join(' · '))]))
   +'<p class="group-h">Spirit spells</p>'+cxP('In town up to '+SPELL_MAX+' spirits from the Ledger can be slotted as spells. In battle one spell a room is cast for free (no mana, no turn) and the spirit is spent.')
   +cxList(KIT_IDS.map(K=>cxRow(KITS[K].name,SPELL[K].d)).concat([cxRow('A boss',SPELL.B.d)]))
   +'<p class="group-h">Wisps</p>'+cxP('A spirit and '+WISP_ESS+' Soul Essence free it as a wisp: a lasting buff by its kit, '+WISP_MAX+' wisps in all. Attacking kits give +1% minion power each; guarding kits (shield-bearer, bulwark, thorned, purifier, hexer) 1% less damage taken; the mana thief +1% max mana; the gravecaller +1% raise chance. A Ledgered boss\'s spirit can be called back from the bestiary for '+BOSS_CALL+' essence.')
   +'<p class="group-h">Soul Essence</p>'+cxP('Souls left unspent when a run ends (not one that falls) bank toward Soul Essence: three Souls make one, and the Choir counts each Soul twice. Essence empowers a socket: '+SO_EMP_MAX+' steps of +'+Math.round(SO_EMP*100)+'%, costing 3, 5, 7, 9 and 11.');
}
// ----- R27: the Bone Pit (game-pit.js)
function pitHTML(){
  if(!PIT_ON||S.mode!=='town'||!pitOpen()) return ''; const P=pitSt(), O=pitOpp(), i=O?O.i:null;
  let h='<section class="win pit-w" aria-labelledby="h-pit"><h2 class="win-h" id="h-pit">The Bone Pit<span class="fold-sum">'+(pitNext()==null?'Champion of the Pit':PIT_RANKS[pitRankOf(pitNext())]+' '+(pitNext()%6+1)+'/6')+' &middot; '+(P.tok|0)+' tokens</span></h2>'
   +brief('pit','Once a day your dead fight another keeper\'s champions here, at their real stats. You give one order before the bout; the hero does not fight. Nothing shatters in the Pit. A win climbs the ladder of thirty champions and pays gold, Pit Tokens and Pit XP; a loss pays a little XP. Tokens buy a trait reroll ('+PIT_REROLL+') or a beaten champion\'s body ('+PIT_BODY+').','q-note');
  if(P.last){ const L=P.last, C=PIT_CHAMPS[L.i];
    h+='<div class="note '+(L.won?'ok':'bad')+'"><i>Last bout</i><span>'+(L.won?'You beat ':'You lost to ')+C[0]+' in '+L.turns+' turn'+(L.turns===1?'':'s')+(L.won?': +'+L.g+' gold, +'+L.tk+' tokens':'')+(L.ups?', '+L.ups+' level'+(L.ups>1?'s':'')+' gained':'')+'.'+(L.bet?' Your bet of '+L.bet+' gold '+(L.bw>0?'pays '+(L.bw+L.bet)+'.':'is lost.'):'')+(L.note?' '+L.note:'')+'</span></div>'
     +detl('pitlog','The bout, blow by blow',L.log.map(x=>'<div class="u-sub">Turn '+x[0]+': '+x[1]+' '+(x[2]==='falls'?'falls':x[2]+' '+x[3]+(x[2]==='heals'?' for ':' for ')+x[4])+'</div>').join(''),'pit-log'); }
  if(P.crown) h+='<p class="q-note ok">The Crown of the Pit: your fighters are '+Math.round(PIT_CROWN*100)+'% stronger here.</p>';
  if(P.tour&&!P.tour.out&&!P.tour.won&&S.day<=P.tour.d+2) h+='<p class="group-h">Tournament &middot; '+['quarter-finals','semi-finals','final'][Math.min(2,P.tour.r)]+'</p><p class="q-note">'+P.tour.b.map(x=>x===-1?'<b>You</b>':PIT_CHAMPS[x][0]).join(' &middot; ')+'</p>';
  if(O&&O.k==='rematch') h+='<div class="btns"><span class="q-note">'+PIT_CHAMPS[i][0]+' calls you back for a rematch (until day '+(P.ch.d+6)+').</span><button class="btn small warn" data-a="pitdecl">Decline (a step down)</button></div>';
  if(pitStepSt()) return h+pitStepHTML()+'</section>';   /* R39: a bout turn by turn */
  if(i!=null){ const C=O.k==='nem'?[spkPitNems()[O.j].name,null,spkPitNems()[O.j].lvl]:PIT_CHAMPS[i], F=O.k==='nem'?spkPitNemFoes(O):pitChamp(i), n=pitOppSize(O), sel=(ui.pitSel||[]).filter(u=>pitPool().some(m=>m.uid===u)), tac=PIT_TAC[ui.pitTac]?ui.pitTac:'none', why=pitWhy(sel);
    h+='<p class="group-h">Next: '+C[0]+' &middot; '+n+'v'+n+' &middot; level '+C[2]+'</p><div class="items">'+F.map(f=>'<div class="tt-row"><div><h4>'+f.kind+(f.tr?' <span class="u-tag">'+PIT_TR[f.tr]+'</span>':'')+'</h4><div class="u-sub">'+ROLES[f.role].label+' &middot; ATK '+f.atk+' &middot; HP '+f.maxHp+'</div></div></div>').join('')+'</div>';
    h+='<p class="group-h">Your fighters &middot; '+sel.length+'/'+n+'</p><div class="chips">'+pitPool().sort((a,b)=>mPower(b)-mPower(a)).slice(0,24).map(m=>{ const on=sel.includes(m.uid); return '<button class="btn small'+(on?' primary':'')+'" data-a="pitpick" data-k="'+m.uid+'" aria-pressed="'+on+'">'+m.nick+' &middot; Lv '+m.lvl+' '+ROLES[m.role].label+'</button>'; }).join('')+'</div>';
    h+='<div class="chips">'+Object.keys(PIT_TAC).map(k=>'<button class="btn small'+(k===tac?' primary':'')+'" data-a="pittac" data-k="'+k+'" aria-pressed="'+(k===tac)+'" title="'+PIT_TAC[k].d+'">'+PIT_TAC[k].name+'</button>').join('')+'</div>'
     +(function(){ const bf=[0,.05,.1].includes(ui.pitBet)?ui.pitBet:0, amt=Math.floor((S.gold||0)*bf), p=amt&&!why?pitOdds(pitMine(sel),pitChamp(i),tac,i):0;
        return '<div class="chips"><span class="q-note">Bet:</span>'+[0,.05,.1].map(f=>'<button class="btn small'+(f===bf?' primary':'')+'" data-a="pitbet" data-k="'+f+'" aria-pressed="'+(f===bf)+'">'+(f?Math.floor((S.gold||0)*f)+' gold':'None')+'</button>').join('')+(p?'<span class="q-note">Odds '+Math.round(p*100)+'%: a win pays '+pitPay(amt,p)+'.</span>':'')+'</div>'; })()
     +'<div class="btns"><button class="btn'+(O.k==='tour'?'':' primary')+'" data-a="pitgo"'+(why?' disabled title="'+why+'"':'')+'>Fight</button><button class="btn'+(O.k==='tour'?' primary':'')+'" data-a="pitstep"'+(why?' disabled title="'+why+'"':'')+' title="Give a new order each turn">Fight turn by turn</button>'+(pitFoughtToday()?'<span class="q-note">One bout a day. Come back tomorrow.</span>':'')+'</div>'; }
  { const [a,b]=pitExhibit(), p=pitExOdds(), amt=Math.floor((S.gold||0)*([.05,.1].includes(ui.pitBet)?ui.pitBet:.05));
    h+='<p class="group-h">Exhibition &middot; '+PIT_CHAMPS[a][0]+' against '+PIT_CHAMPS[b][0]+'</p>'+(P.exD===S.day&&P.ex?'<p class="q-note">'+PIT_CHAMPS[P.ex.won?P.ex.a:P.ex.b][0]+' won. Your bet '+(P.ex.d>0?'paid '+(P.ex.d+P.ex.bet)+' gold.':'was lost.')+'</p>'
      :'<div class="chips">'+[0,1].map(sd=>{ const q=sd?1-p:p; return '<button class="btn small" data-a="pitex" data-k="'+sd+'"'+(amt<1?' disabled':'')+'>Bet '+amt+' on '+PIT_CHAMPS[sd?b:a][0]+' ('+Math.round(q*100)+'%, pays '+pitPay(amt,q)+')</button>'; }).join('')+'</div>'); }
  h+=spkPitHTML();   /* R34 PR B (ui-map.js) */
  const beat=P.beat||[];
  if((P.tok|0)>=PIT_REROLL||beat.length){ h+='<p class="group-h">Token shop</p>';
    const bodies=beat.filter(b=>!(P.bodies||[]).includes(b)); if(bodies.length) h+='<div class="chips">'+bodies.map(b=>'<button class="btn small" data-a="pitbody" data-k="'+b+'"'+(pitBodyWhy(b)?' disabled title="'+pitBodyWhy(b)+'"':'')+'>'+PIT_CHAMPS[b][0]+'\'s body &middot; '+PIT_BODY+' tokens</button>'+psCutBtn(b)).join('')+'</div>';
    h+=psHfHTML();
    const sel=(ui.pitSel||[]).map(u=>pitPool().find(m=>m.uid===u)).filter(Boolean)[0];
    h+=sel&&sel.traits&&sel.traits.length?'<div class="chips">'+sel.traits.map((t,ti)=>t==='commander'?'':'<button class="btn small" data-a="pitrr" data-k="'+sel.uid+'|'+ti+'"'+((P.tok|0)<PIT_REROLL?' disabled':'')+'>Reroll '+sel.nick+'\'s '+TRAITS[t].name+' &middot; '+PIT_REROLL+' tokens</button>').join('')+'</div>':'<p class="q-note">Pick a fighter to reroll one of their traits.</p>'; }
  return h+'</section>';
}
function pitCxHTML(){
  return cxP('The Bone Pit opens with the Charnel Yard at level '+PIT_YARD+' or your first win over the rival, on the Army tab. Once a day, without a watch, your dead fight the next of thirty champions: 1v1 at first, up to 3v3. Your fighters come from the army or the Reserve at their real stats; the hero gives one order before the bout and does not fight. The bout plays out on its own. Nothing shatters in the Pit.')
   +'<p class="group-h">Orders</p>'+cxList(Object.keys(PIT_TAC).map(k=>cxRow(PIT_TAC[k].name,PIT_TAC[k].d)))
   +'<p class="group-h">The bout</p>'+cxP('Vanguards draw blows; strikers and reapers go for the weakest (strikers crit one time in four for 80% more, reapers deal double below 30% HP); menders heal the most hurt; hexers hit for 60% and weaken their target by 20% for two turns. After '+PIT_TURNS+' turns the champion keeps the pit.')
   +cxList(Object.keys(PIT_TR).map(k=>cxRow(PIT_TR[k],{stalwart:'20% less damage taken',venom:'10% more damage',thick:'25% more HP',berserk:'25% more damage below half HP',mending:'heals itself 5% a turn'}[k])))
   +'<p class="group-h">The ladder</p>'+cxList(PIT_RANKS.map((R,r)=>cxRow(R,PIT_CHAMPS.slice(r*6,r*6+6).map(c=>c[0]).join(', ')+'. A win pays '+PIT_GOLD[r]+' gold and more, and '+PIT_TOK[r]+' tokens.')))
   +'<p class="group-h">Betting</p>'+cxP('Before your bout, or on the day\'s exhibition between two champions, you can bet up to '+Math.round(PIT_BET_CAP*100)+'% of your gold. The odds are honest (the same bout fought '+PIT_ODDS_N+' other ways) and the house keeps '+Math.round(PIT_HOUSE*100)+'%.')
   +'<p class="group-h">Rematches</p>'+cxP('Every seventh day the champion you beat last calls you back. Win and they pay again; lose, decline or let the week pass and you drop a step.')
   +'<p class="group-h">Tournament</p>'+cxP('On day '+PIT_TOUR_DAY+' of every 25, once you stand on the ladder\'s fourth step or higher, an eight-team bracket: you and seven champions near your step, one 3v3 round a day for three days. The winner takes '+PIT_TOUR_TOK+' tokens and gold. Beating the Bone King gives the Crown of the Pit: your fighters are '+Math.round(PIT_CROWN*100)+'% stronger here.')
   +'<p class="group-h">Rewards</p>'+cxP('Every fighter gains Pit XP: '+Math.round(PIT_XP_WIN*100)+'% of a level for a win, '+Math.round(PIT_XP_LOSS*100)+'% for a loss (a Reserve minion never past your army\'s highest level). Tokens buy a trait reroll ('+PIT_REROLL+') or the body of a champion you have beaten ('+PIT_BODY+'), which joins you as an elite at the champion\'s level.');
}
// ===== R28: scars (game-scars.js) =====
function scarTip(s){ const D=SCARS[s.k]; return D.name+(s.rit?' (Mark of Survival)':s.deep?' (deepened)':'')+'. From '+D.from+'. Bane: '+scarLine(s,'bane')+'. Boon: '+scarLine(s,'boon')+'.'; }
function scarStripHTML(){   // the hero card: one chip a scar, both sides in its tooltip; the sixth waiting
  if(!SCAR_ON) return ''; const L=scarsL(), p=S.player.scarP; if(!L.length&&!p) return '';
  return '<div class="chips scar-strip">'+L.map(s=>'<span class="chip scar'+(s.rit?' rit':s.deep?' deep':'')+'" title="'+scarTip(s)+'"><i aria-hidden="true">&#10007;</i> '+scarName(s)+'</span>').join('')
    +(p?'<span class="chip bad" title="'+scarTip(p)+'">A sixth scar waits: '+SCARS[p.k].name+'</span>':'')+'</div>'; }
function scarsHTML(){   // the Gear tab: heal, deepen, ritualize, and the replace dialog
  if(!SCAR_ON) return ''; const L=scarsL(), p=S.player.scarP, town=S.mode==='town'; if(!L.length&&!p) return '';
  const row=(s,i)=>{ const hw=scarHealWhy(i), dw=scarDeepWhy(i), rw=SCARS[s.k].boss?scarRitWhy(i):null;
    return '<div class="tt-row"><div><h4>'+scarName(s)+(s.av?' <span class="ok">Avenged</span>':'')+(s.rit?' <span class="ok">Mark of Survival</span>':s.deep?' <span class="dim">deepened</span>':'')+'</h4><small>From '+SCARS[s.k].from+', day '+s.day+'.</small>'
     +'<small class="bad">Bane: '+scarLine(s,'bane')+'</small><small class="ok">Boon: '+scarLine(s,'boon')+'</small></div><div class="btns">'
     +(p?'<button class="btn small warn" data-a="scrp" data-k="'+i+'"'+(S.mode==='battle'?' disabled':'')+'>Replace with '+SCARS[p.k].name+'</button>':'')
     +(town?'<button class="btn small" data-a="schl" data-k="'+i+'"'+(hw?' disabled title="'+hw+'"':'')+'>Heal &middot; '+scarHealG()+' gold</button>'
       +'<button class="btn small" data-a="scdp" data-k="'+i+'"'+(dw?' disabled title="'+dw+'"':'')+'>Deepen'+(scarFreeDeep()?'':' &middot; '+SCAR_TRO+' trophies')+'</button>'
       +(rw!=null?'<button class="btn small" data-a="scrt" data-k="'+i+'"'+(rw?' disabled title="'+rw+'"':'')+'>Ritualize &middot; a heart</button>':''):'')+'</div></div>'; };
  return '<section class="win" aria-labelledby="h-scars"><h2 class="win-h" id="h-scars">Scars &middot; '+L.length+'/'+SCAR_MAX+'</h2>'
   +(p?'<div class="tt-row"><div><h4 class="bad">The fall left a sixth scar: '+SCARS[p.k].name+'.</h4><small class="bad">Bane: '+scarLine(p,'bane')+'</small><small class="ok">Boon: '+scarLine(p,'boon')+'</small><small>Replace one below, or let it fade.</small></div><div class="btns"><button class="btn small" data-a="scfd">Let it fade</button></div></div>':'')
   +'<div class="items">'+L.map(row).join('')+'</div>'
   +'<p class="dim">'+T_('deaths')+' deaths. Deepening opens at '+SCAR_M_DEEP+', the ritual at '+SCAR_M_RIT+'; at '+SCAR_M_NAME+' death knows your name (+'+SCAR_NAME_HP+'% max HP).</p></section>'; }
function deathLedgerHTML(){   // the Records page: every fall, newest first
  if(!SCAR_ON) return ''; const L=Array.isArray(S.deaths)?S.deaths:[]; if(!L.length) return '';
  const blow=b=>b==='dot'?'a wound':b==='crit'?'a critical hit':b==='hit'||b==='haste'?'a blow':BOSS_ABIL[b]?BOSS_ABIL[b].name:'a signature move';
  return '<section class="win" aria-labelledby="h-deaths"><h2 class="win-h" id="h-deaths">The death ledger</h2><h3 class="win-title">'+(L.length+(S.deathsOld|0))+' deaths'+(S.deathsOld?' &middot; '+S.deathsOld+' older ones only counted':'')+'</h3><div class="items">'
   +L.slice(-30).reverse().map(e=>'<div class="tt-row"><div><h4>Day '+e.day+' &middot; '+deathWhere(e)+'</h4><small>'+e.by+', with '+blow(e.b)+'.'+(e.sc==='reopened'?' An old scar reopened.':e.sc&&SCARS[e.sc]?' It left a scar: '+SCARS[e.sc].name+'.':'')+'</small></div></div>').join('')+'</div></section>'; }
function scarsCxHTML(){
  return cxP('When you fall, the killing blow may leave a scar ('+Math.round(SCAR_CH*100)+'%; always the first time a boss of that kind kills you). A scar is named after what caused it and has a bane and a boon, both shown on your Status card. You carry at most '+SCAR_MAX+': a sixth waits until you replace one or let it fade. The same scar never opens twice.')
   +'<p class="group-h">The scars</p>'+cxList(SCAR_IDS.map(k=>cxRow(SCARS[k].name,'From '+SCARS[k].from+'. Bane: '+scarLine({k},'bane')+'. Boon: '+scarLine({k},'boon')+'.')))
   +'<p class="group-h">Deepening and rituals</p>'+cxP('The Temple heals a scar for '+SCAR_HEAL_G+' gold per level (Morrow at rank 3 heals anywhere in town, for half). From '+SCAR_M_DEEP+' deaths the Apothecary deepens a scar with '+SCAR_TRO+' trophies from its source: bane and boon both +50% (free for the Choir). From '+SCAR_M_RIT+' deaths a deepened boss scar can be ritualized with that boss\'s heart: the bane is gone and the boon stays, a Mark of Survival. The Bone Colossus turns armor banes into boons.')
   +'<p class="group-h">The death ledger</p>'+cxP('The Records page keeps every fall: the day, the place, the killer, the blow and the scar it left (the last '+DEATH_N+'; older ones are counted). At '+SCAR_M_NAME+' deaths, Death Knows Your Name: +'+SCAR_NAME_HP+'% max HP for good.');
}
// ===== R29: the crypt beneath (game-crypt.js) =====
function cryptHTML(){
  if(!CRYPT_ON||S.mode!=='town'||!cryptOpen()) return ''; const C=S.crypt||{rooms:[{t:'treasure',tr:[]}],share:.1,next:S.day+CR_GAP[1]}, sel=Math.min(C.rooms.length-1,Math.max(0,ui.crSel|0)), R=C.rooms[sel], L=(C.log||[])[0];
  let h='<section class="win crypt-w" aria-labelledby="h-crypt"><h2 class="win-h" id="h-crypt">The crypt beneath<span class="fold-sum">'+C.rooms.length+'/'+cryptCap()+' rooms &middot; '+(C.won|0)+' raids repelled</span></h2>'
   +brief('crypt','Tomb robbers come for the treasure room every few nights, never on a siege night. Lay out the rooms, post Reserve minions (three a room) and set traps (two a room). The raid plays out on its own; posted minions never shatter, but one that falls is out for a day.');
  if(crTonight()) h+='<div class="siege-warn" role="status"><b>Tomb robbers come for your crypt tonight.</b> '+(bl('bell')>=2&&spkArchNext(S.day)?'<span>'+spkArchNext(S.day).name+' may lead them.</span> ':'')+(crWatchWhy()?'<span class="u-sub">'+(S.crypt.watch===S.day?'You stand watch tonight.':crWatchWhy())+'</span>':'<button class="btn small" data-a="crwatch">Stand watch (a watch)</button>')+'</div>';
  else h+='<p class="u-sub">Next raid: in about '+Math.max(1,C.next-S.day)+' day'+(C.next-S.day===1?'':'s')+'.</p>';
  if(L) h+='<div class="note '+(L.won?'ok':'bad')+'"><i>Day '+L.day+'</i><span>'+crLine(L)+'</span></div>'+detl('crlog','The night, room by room',L.lines.map(x=>'<div class="u-sub">'+x+'</div>').join(''),'pit-log');
  h+='<div class="crypt-map" role="list">'+C.rooms.map((x,i)=>'<button class="btn small crypt-room'+(i===sel?' primary':'')+'" role="listitem" data-a="crsel" data-k="'+i+'" data-drop="'+i+'" title="'+CR_ROOM[x.t].d+'">'+(i+1)+'. '+CR_ROOM[x.t].name+' &middot; '+crPosts(i).length+'/'+CR_POST+' &middot; '+x.tr.length+'/'+CR_TRAPS+'</button>').join('<span aria-hidden="true">&rarr;</span>')+'</div>';
  h+='<p class="group-h">'+(sel+1)+'. '+CR_ROOM[R.t].name+'</p><p class="u-sub">'+CR_ROOM[R.t].d+'</p>';
  if(R.t!=='treasure') h+='<div class="btns">'+CR_TYPES.filter(t=>t!==R.t).map(t=>'<button class="btn small" data-a="crtype" data-k="'+sel+':'+t+'" title="'+CR_ROOM[t].d+'"'+(S.gold<CR_RETYPE?' disabled':'')+'>Make it a '+CR_ROOM[t].name+' &middot; '+CR_RETYPE+' gold</button>').join('')+'</div>';
  h+='<p class="group-h">Posts</p><div class="items">'+crPosts(sel).map(m=>'<div class="tt-row"><div><h4>'+m.nick+'</h4><small>'+m.kind+' &middot; '+m.role+' &middot; level '+m.lvl+(m.crOut>=S.day?' &middot; out for the day':'')+'</small></div><div class="btns"><button class="btn small" data-a="crpost" data-k="'+m.uid+':-1">Take off</button></div></div>').join('')+'</div>';
  if(crPosts(sel).length<CR_POST){ const free=(S.reserve||[]).filter(m=>crPostable(m)&&m.post==null).sort((a,b)=>mPower(b)-mPower(a)).slice(0,8);
    h+=free.length?'<div class="btns">'+free.map(m=>'<button class="btn small" data-a="crpost" data-k="'+m.uid+':'+sel+'" draggable="true" data-drag="crpost:'+m.uid+'">Post '+m.nick+' ('+m.role+')</button>').join('')+'</div>':'<p class="u-sub">No free minions in the Reserve.</p>'; }
  h+='<p class="group-h">Traps</p><div class="btns">'+R.tr.map(k=>'<button class="btn small warn" data-a="cruntrap" data-k="'+sel+':'+k+'" title="'+CR_TRAP[k].desc+'">'+CR_TRAP[k].name+' (take down)</button>').join('')
   +Object.keys(CR_TRAP).filter(k=>!R.tr.includes(k)).map(k=>{ const w=crTrapWhy(sel,k); return '<button class="btn small" data-a="crtrap" data-k="'+sel+':'+k+'" draggable="true" data-drag="crtrap:'+k+'" title="'+CR_TRAP[k].desc+(w?' '+w:'')+'"'+(w?' disabled':'')+'>'+CR_TRAP[k].name+' &middot; '+CR_TRAP[k].g+' gold'+(CR_TRAP[k].d?', '+CR_TRAP[k].d+' dust':'')+'</button>'+psTrapBtn(sel,k); }).join('')+'</div>';
  if(C.rooms.length<cryptCap()) h+='<p class="group-h">Dig a room ('+crRoomG()+' gold)</p><div class="btns">'+CR_TYPES.map(t=>{ const w=crAddWhy(t); return '<button class="btn small" data-a="cradd" data-k="'+t+'" title="'+CR_ROOM[t].d+(w?' '+w:'')+'"'+(w?' disabled':'')+'>'+CR_ROOM[t].name+'</button>'; }).join('')+'</div>';
  h+='<p class="group-h">The treasure room\'s share</p><div class="btns">'+CR_SHARES.map(v=>'<button class="btn small'+(C.share===v?' primary':'')+'" data-a="crshare" data-k="'+v+'">'+Math.round(v*100)+'% of your gold</button>').join('')+'<button class="btn small" data-a="crdef">Default layout</button></div>'
   +'<p class="u-sub">A bigger share draws more gold from the robbers you repel, and loses more when they get through.</p></section>';
  return h; }
function cryptCxHTML(){
  return cxP('The Crypt building\'s deeper levels open at Crypt level 1 on the Army tab: a chain of rooms you dig (the second costs '+CR_ROOM_G+' gold, each next one '+CR_ROOM_G+' more), up to three plus the Crypt\'s level (eight at level 5). The last room is always the treasure room. Each room takes up to '+CR_POST+' minions from the Reserve and '+CR_TRAPS+' traps.')
   +'<p class="group-h">Rooms</p>'+cxList(Object.keys(CR_ROOM).map(k=>cxRow(CR_ROOM[k].name,CR_ROOM[k].d)))
   +'<p class="group-h">Traps</p>'+cxList(Object.keys(CR_TRAP).map(k=>cxRow(CR_TRAP[k].name,CR_TRAP[k].g+' gold'+(CR_TRAP[k].d?' and '+CR_TRAP[k].d+' dust':'')+'. '+CR_TRAP[k].desc)))
   +'<p class="group-h">Intruders</p>'+cxP('Every '+CR_GAP[0]+' to '+CR_GAP[1]+' days (every 4 to 6 when the town is Afraid or in Terror) a band comes at night for the treasure room, never on a siege night. They fight room by room; their wounds carry on. A lockbreaker disarms the first trap of each room.')
   +cxList([cxRow(CR_BAND.robbers.name,'From the first room: thieves and a digger.'),cxRow(CR_BAND.hunters.name,'From three rooms: a scholar, sellswords and a lockbreaker.'),cxRow(CR_BAND.templars.name,'From siege tier 2: templars, a crusader and an exorcist who silences the spirit shrine.'),cxRow(CR_BAND.thieves.name,'From the rival\'s second chapter: they steal a body from the Reserve, not gold.'),cxRow(CR_BAND.delvers.name,'When you hold '+CR_DELVER_G+' gold or more (never in Terror): a named party of four. Their seals sell well and brew as parts, and they carry fine gear.')])
   +'<p class="group-h">Outcomes</p>'+cxP('Repelled: the gold they carried (more for a bigger share), their trophies, a piece of gear, and one body may rise in your Reserve ('+Math.round(CR_RISE*100)+'%). Robbed: the treasure room\'s share of your gold (half to all of it) and a trap broken. Posted minions learn from every raid and never shatter; one that falls is out for a day. Stand watch (a watch, on the night they come) and you fight in the treasure room yourself.');
}
// ===== R30: necromantic research (game-research.js) =====
function researchHTML(){
  if(!RESEARCH_ON||!(S.rp||S.research||bl('library')>=1)) return ''; const n=RS_IDS.filter(rsHas).length;
  let h='<section class="win rs-w" aria-labelledby="h-rs"><h2 class="win-h" id="h-rs">Research<span class="fold-sum">'+(S.rp|0)+' points &middot; '+n+'/'+RS_IDS.length+' nodes</span></h2>'
   +brief('rs','Research points come from study at the Library, bestiary pages reaching Ledgered, torn pages, apprentices\' study, a boss kind\'s second phase seen and secret masters slain. Each node ties two systems; a node needs two of the tier below in its branch. Research is knowledge: it stays through New Game+.');
  if(S.mode==='town'&&bl('library')>=1){ const w=rsStudyWhy(); h+='<div class="btns"><button class="btn small" data-a="rsstudy"'+(w?' disabled title="'+w+'"':'')+'>Study at the Library (a watch, +'+rsStudyRP()+' points)</button>'+psLensBtns()+'</div>'+mkRuneBtn(); }   /* R44: what a spare rune becomes (game-marks.js) */
  for(const br in RS_BR){ h+='<p class="group-h">'+RS_BR[br].name+' &middot; '+rsN(br)+'/'+RS_IDS.filter(id=>RS_NODE[id].br===br).length+'</p><p class="u-sub">'+RS_BR[br].d+'</p><div class="items rs-tree">';
    for(let t=1;t<=4;t++) h+='<div class="rs-tier">'+RS_IDS.filter(id=>RS_NODE[id].br===br&&RS_NODE[id].t===t).map(id=>{ const N=RS_NODE[id], got=rsHas(id), w=got?'':rsWhy(id);
      return '<div class="tt-row rs-node'+(got?' got':'')+(N.cap?' cap':'')+'"><div><h4>'+N.name+(got?' <span class="ok">researched</span>':'')+'</h4><small>'+N.d+'</small><small class="dim">Ties '+N.ties[0]+' and '+N.ties[1]+'.</small></div>'
       +(got?'':'<div class="btns"><button class="btn small" data-a="rslearn" data-k="'+id+'"'+(w?' disabled title="'+w+'"':'')+'>Research &middot; '+N.rp+(RS_COST2[id]&&PURSE_ON?' + '+RS_COST2[id][1]+' '+PS_CUR_NAME[RS_COST2[id][0]]:'')+'</button></div>')+'</div>'; }).join('')+'</div>';
    h+='</div>'; }
  return h+'</section>'; }
function researchCxHTML(){
  return cxP('Research points: a watch of study at the Library ('+RS_SRC.study+', +1 per Library level past '+RS_LIB_LV+'), a bestiary page reaching Ledgered ('+RS_SRC.ledger+'), a torn page found ('+RS_SRC.page+'), an apprentice\'s study task ('+RS_SRC.appr+'), a boss kind\'s second phase seen for the first time ('+RS_SRC.phase+'), a secret master slain ('+RS_SRC.secret+'). Four branches of seven nodes; a node needs two nodes of the tier below in its branch, and each branch ends in a capstone. Research stays through New Game+. The page is on the Skills tab.')
   +Object.keys(RS_BR).map(br=>'<p class="group-h">'+RS_BR[br].name+'</p>'+cxList(RS_IDS.filter(id=>RS_NODE[id].br===br).map(id=>cxRow(RS_NODE[id].name,'Tier '+RS_NODE[id].t+', '+RS_NODE[id].rp+' points. '+RS_NODE[id].d+' Ties '+RS_NODE[id].ties[0]+' and '+RS_NODE[id].ties[1]+'.')))).join('');
}
