// Runs the balance bot (tests/balance-test.js) in Node.
//   node tests/run-balance.js                                  market bot, 40 bots x 100 days, seed 7700
//   node tests/run-balance.js '{"modes":["skills"],"days":40}'  any LOTD_BALANCE.run options as JSON
//   node tests/run-balance.js '{"byLvl":true}'                 also prints each gate's clear rate by hero level on entry (Normal runs)
//   node tests/run-balance.js '{"tiers":{"gates":[1,2],"near":8}}'  every 2nd dawn (tiers.every) each listed gate is also fought once per
//        difficulty (tiers.heats, default Hard/Brutal/Nightmare) from a copy of the bot, within `near` levels of tierRec; prints clear % by level
//   node tests/run-balance.js '{"log":"play-log.json"}'        R15: replays a play log (Records, Export play log) against the bots at
//        the same gates, difficulties and levels (tests/replay-log.js); the market bot unless "modes" says otherwise
const ctx=require('./load-game')(['balance-test.js']);
const opts=Object.assign({bots:40,days:100,seed:7700,modes:['market']},process.argv[2]?JSON.parse(process.argv[2]):{});
let LOG=null;
if(opts.log){ const REPLAY=require('./replay-log'); LOG=JSON.parse(require('fs').readFileSync(opts.log,'utf8')); if(!REPLAY.valid(LOG)){ console.error(opts.log+' is not a play log (Records, Export play log).'); process.exit(1); } opts.raw=true;
  require('vm').runInContext('var BOT_DOORS={}; (function(){ const d0=descend; descend=function(kind){ const r=S.run; if(r&&r.doors&&r.doors.length>1){ const k=kind==null?r.doors[0]:kind; if(r.doors.includes(k)) BOT_DOORS[k]=(BOT_DOORS[k]|0)+1; } return d0.apply(this,arguments); }; })();',ctx); }
const out=ctx.LOTD_BALANCE.run(opts);
if(LOG){ const REPLAY=require('./replay-log'), m=opts.modes[opts.modes.length-1], names=require('vm').runInContext("DUNGEONS.map((D,i)=>RANKS[i]+' '+D.name)",ctx);
  console.log('\n'+REPLAY.lines(REPLAY.compare(LOG,(out[m]&&out[m].raw)||[],ctx.BOT_DOORS,names)).join('\n')); }
for(const m of ['noSkills','skills','market','full']){
  const r=out[m]; if(!r) continue;
  console.log('\n== '+m+'  runs '+r.runs+'  clears '+r.clearRate+'  deaths '+r.deathRate+'  tower '+r.towerBest+'  levels '+JSON.stringify(r.level));
  console.table(r.gates);
  if(opts.byLvl&&r.byLvl) console.log('  clear by hero level on entry (Normal):\n    '+r.byLvl.join('\n    '));
  if(r.tiers&&r.tiers.length) console.log('  clear by hero level (2-level bins) per difficulty:\n    '+r.tiers.join('\n    '));
  if(r.heat&&r.heat.length>1) console.log('  difficulty: '+r.heat.join(' | '));
  if(r.raise) console.log('  raises: '+r.raise+' attempts answered');
  if(r.curses) console.log('  clears by curse: '+r.curses);
  if(r.stiers) console.log('  siege tiers: held by tier '+r.stiers.held+'; average tier on day 60 '+r.stiers.d60+', day 100 '+r.stiers.d100+'; Purges broken '+r.stiers.purge);
  if(r.nem) console.log('  nemeses (a bot): born '+r.nem.born+', avenged '+r.nem.slain+', arch '+r.nem.arch+', alive at the end '+r.nem.alive);
  if(r.sweeps) console.log('  sweeps: '+r.sweeps.n+' ('+r.sweeps.perBot+' a bot, '+r.sweeps.stopped+' stopped by a master)');
  if(r.abbey) console.log('  vane abbey: opened by '+r.abbey.open+' bots ('+r.abbey.inSim+' within the days, on day '+r.abbey.day+' on average; the rest after the final Tower climb; '+r.abbey.probed+' still sealed, opened anyway for the measuring runs in the SS row)');
  if(r.sec) console.log('  secret masters: met '+r.sec.met+', slain '+r.sec.slain);
  if(r.lore) console.log('  lore: '+Object.entries(r.lore).map(([d,v])=>d+' '+v).join(' | '));
  if(r.sieges&&r.sieges.fought) console.log('  sieges: fought '+r.sieges.fought+', held '+r.sieges.won+' ('+Math.round(r.sieges.won/r.sieges.fought*100)+'%)');
  if(r.rival&&(r.rival.fights||r.rival.thefts)) console.log('  rival: met on day '+r.rival.metDay+' on average, challenges '+r.rival.fights+', won '+r.rival.wins+', lost '+r.rival.losses+' ('+r.rival.winRate+'), bodies taken '+r.rival.thefts);
  if(r.raids&&r.raids.sent) console.log('  raids: sent '+r.raids.sent+', won '+r.raids.won+' ('+Math.round(r.raids.won/r.raids.sent*100)+'%)');
  if(r.gold) console.log('  gold held (avg / median, lifetime earned / spent): '+Object.entries(r.gold).filter(([d])=>/^day/.test(d)).map(([d,g])=>d+' '+g.avg+' / '+g.median+' ('+g.earned+' / '+g.spent+')').join(' | ')+'  |  mausoleums '+r.gold.maus+', bonded pairs '+r.gold.bonds);
  if(r.rift) console.log('  rift: reached by '+r.rift.open+' bots, average deepest '+r.rift.best+', best '+r.rift.deepest+'  |  passive ranks learned: '+r.passives);
  if(r.rift&&r.rift.sig) console.log('  rift sigils: '+r.rift.sig.dives+' sigiled dives a bot ('+r.rift.sig.k+' sigils each), '+r.rift.sig.won+' cleared; '+r.rift.sig.shards+' shards earned, '+r.rift.sig.guards+' guardians slain a bot');
  if(r.rift&&r.rift.sig) console.log('  riftborn: '+r.rift.sig.rb+' found a bot, '+r.rift.sig.worn+' of bots wear one for their last Rift dives (deepest worn '+r.rift.sig.rbd+'), '+r.rift.sig.at+' attunements; weekly dives '+r.rift.sig.wd+' a bot, best depth '+r.rift.sig.wt);
  if(r.trials) console.log('  trials: '+r.trials.n+' tried ('+r.trials.perBot+' a bot), '+r.trials.done+' completed, hearts won '+r.trials.hearts+' a bot | '+r.trials.tiers.join(' | '));
  if(r.gold&&r.gold.hforge) console.log('  heartforge: '+r.gold.hforge.n+' pieces a bot, '+r.gold.hforge.spent+' gold');
  if(r.gold&&r.gold.brew){ const b=r.gold.brew; console.log('  brewing: '+b.n+' brews a bot ('+b.spent+' gold), '+b.prep+' brews carried into runs; commissions '+b.comm+' (+'+b.commG+' gold); black market '+b.bm+' trades'); }
  if(r.gold&&r.gold.gods) console.log('  gods: '+r.gold.gods.join(' | '));
  if(r.gold&&r.gold.arc&&r.gold.arc.d2!=='-'){ const a=r.gold.arc; console.log('  rival war: chapter '+a.ch+' on average; chapter 2 on day '+a.d2+', chapter 3 on day '+a.d3+'; wagers won '+a.ww+', lost '+a.wl+' a bot; their sieges held '+a.sw+' of '+(a.sw+a.sl)+'; '+a.rec+' bodies reclaimed a bot'); if(a.d4) console.log('  rival end: chapter 4 on day '+a.d4+', chapter 5 on day '+a.d5+', ended on day '+a.ed+'; their gate cleared '+a.rgC+' of '+a.rgR+' runs; the Reckoning won '+a.rkW+' of '+a.rkT+'; rival uniques worn at the end '+a.uq); }
  if(r.gold&&r.gold.exp){ const e=r.gold.exp; console.log('  expeditions: '+e.nights+' nights a bot, '+e.won+' held; homecomings with spoils: gate '+e.gate+', cursed '+e.curse+', band '+e.band+', hunt '+e.hunt+', scavenge '+e.scav+'; '+e.clean+' whole, '+e.long+' long; '+e.rallies+' rallies'); }
  if(r.gold&&r.gold.map){ const m=r.gold.map; console.log('  valley: '+m.spd+' steps a day, '+m.wpc+'% of watches spent on roads, '+m.sites+' site visits, '+m.dug+' bodies dug or gathered, '+m.raised+' raised ('+m.rpc+'% of all raises)'); if(m.enc!=null) console.log('  roads: '+m.enc+' road encounters ('+m.encW+' fought and won), '+m.sc+' places scouted, '+m.seen+'/'+(m.nodes||30)+' known at the end; mine '+m.mine+' (ore '+m.ore+'), den '+m.den+', shrines '+m.shr); if(m.vil) console.log('  villages: standing at the end '+m.vil.join(' / ')+' (mill / grey / aldric), '+m.fav+' favors, '+m.esc+' escorts, '+m.bur+' burials, '+m.trib+' tributes; '+m.raids+' raids, '+m.gone+' abandoned, the knight rode '+m.kn+' times, militia aid '+m.aid+', mobs '+m.mobs); }
  if(r.gold&&r.gold.rs){ const q=r.gold.rs; console.log('  research: '+q.got+' points a bot, '+q.nodes+' nodes (anatomy '+q.an+', occult '+q.oc+', logistics '+q.lo+', warfare '+q.wa+'), '+q.left+' left'); }
  if(r.gold&&r.gold.purse){ const q=r.gold.purse, out=(o,g)=>g?Math.round(o/g*100)+'%':'-'; console.log('  purse (R33): held at the end shards '+q.shards+', tokens '+q.tok+', essence '+q.ess+', spirits '+q.spirits+', RP '+q.rp+', parts '+q.parts+', ore '+q.ore+', salt '+q.salt+', abyssal '+q.abyss+', seals '+q.seal+' | spent outside home: shards '+q.shardsOut+' of '+q.shardsGot+' earned, tokens '+q.tokOut+' (+'+q.tokGot+' new), essence '+q.essOut+' of '+q.essGot+', ore '+q.oreOut+' | converter '+q.cv+', abyssal pieces '+q.abF+', Delver '+q.dvF+', tournament lines '+q.hf+', doors '+q.door+', rests '+q.rest+', drills '+q.drill+', Shard tempers '+q.stemp+', lens '+q.lens); }
  if(r.gold&&r.gold.inq){ const q=r.gold.inq; console.log('  board (R32): Inquisition contracts posted '+q.posted+', met '+q.done+' ('+(q.posted?Math.round(q.done/q.posted*100):0)+'%) a bot; order bonuses paid '+q.bonus+'; dread at the end '+q.dread); }
  if(r.gold&&r.gold.crypt){ const q=r.gold.crypt; console.log('  crypt: open for '+q.n+' bots, '+q.rooms+' rooms and '+q.traps+' traps at the end, raids '+q.raids+', repelled '+q.won+' ('+(q.raids?Math.round(q.won/q.raids*100):0)+'%), bodies risen '+q.bodies+', stolen '+q.stolen+', watches '+q.watch+', delvers repelled '+q.delv); }
  if(r.gold&&r.gold.scar){ const q=r.gold.scar; console.log('  scars: deaths '+q.deaths+' a bot, scars taken '+q.got+', carried at the end '+q.now+' ('+q.deep+' deepened), rituals '+q.rit+', healed '+q.heals); }
  if(r.gold&&r.gold.pit){ const q=r.gold.pit; console.log('  bone pit: open for '+q.n+' bots, ladder step '+q.rank+' of 30 at the end, bouts '+q.bouts+', won '+q.wins+', bodies bought '+q.bodies+', tokens left '+q.tok+'; Gold reached by '+q.goldN+' (day '+q.gold+')'); }
  if(r.gold&&r.gold.spirit){ const q=r.gold.spirit; console.log('  spirits: '+q.sp+' a bot ('+q.bs+' bosses), '+q.bank+' in the Ledger at the end; sockets bound '+q.so+' ('+q.boss+' boss), '+q.worn+' worn at the end; essence '+q.ess+', empowered '+q.emp+' | spells cast '+q.spells+', wisps '+q.wisps+', bosses called '+q.bc); }
  if(r.gold&&r.gold.appr){ const q=r.gold.appr; console.log('  apprentices: taken '+q.rec+' a bot ('+q.n+' at the end, level '+q.lv+', first on day '+q.d+'), tasks '+q.tasks+', fights won '+q.wins+', minions lost '+q.lost+', left '+q.left+', walls held '+q.held+', raised '+q.raised+', their dead '+q.army+' | ordained '+q.ord+', Devoted '+q.dev+', defected '+q.def+', blows taken '+q.grd+', turncoats met '+q.turn); }
  if(r.gold&&r.gold.garden){ const q=r.gold.garden; console.log('  garden: planted '+q.pl+' a bot, raised '+q.r+' of '+q.all+' raises, over-ripe '+q.rot+', grafted raised '+q.gr+', fertilizers '+q.fz); }
  if(r.gold&&r.gold.lines){ const q=r.gold.lines; console.log('  lines: ancestors '+q.anc+' a bot ('+q.ret+' retired), lines '+q.kinds+', longest '+q.top+', army line average '+q.lin+', inherited traits '+q.tr+', inherited marks '+q.mk); }
  if(r.gold&&r.gold.cons){ const q=r.gold.cons; console.log('  constructs: built '+q.built+' a bot ('+q.any+' built any, first on day '+q.d+'), own '+q.own+' at the end, broken '+q.br+', repaired '+q.rep+', parts sewn '+q.sewn+', heart cores '+q.hc+', Workshop level '+q.lv+', evolution slots filled '+q.evo+', top stage '+q.st); }
  if(r.gold&&r.gold.phyl){ const q=r.gold.phyl; console.log('  phylactery: corruption '+q.c+' at the end (top '+q.top+', '+q.at50+' on day 50, 50 first on day '+q.c50+'), bound '+q.bound+' (day '+q.bd+'), Death\'s Door '+q.door+', hungers '+q.hun+' (fed '+q.fed+'), named '+q.named+', extra siege foes '+q.cf); if(q.forms) console.log('  forms: '+q.forms+' (taken on day '+q.fd+'), '+q.st2+' at stage 2+, apotheosis used '+q.apo+' times a bot'); }
  if(r.gold&&r.gold.town2){ const t=r.gold.town2; console.log('  town: '+t.n+' new-building levels a bot, '+t.spec+' specializations, '+t.emb+' embalmed raises, '+t.omen+' omens called | levels '+t.lv); console.log('  dread: '+t.dread+' at day 100, band entries calm/uneasy/afraid/terror '+t.bands+', tithes '+t.tithes+' | orders taken '+t.pick+', fulfilled '+t.ord+' (Hunts '+t.hunts+'; quest and order rewards '+t.claims+') | upkeep paid '+t.upk+' gold'); }
  if(r.gold&&r.gold.awaken) console.log('  awakening: '+r.gold.awaken.ranks+' ranks a bot, '+r.gold.awaken.spent+' gold');
  if(r.gold&&r.gold.headstones){ const h=r.gold.headstones; console.log('  headstones: spent avg '+h.spent+' / median '+h.medianSpent+' gold, '+h.tiers+' tiers, minion max HP +'+h.hpBonus); }
  if(r.events&&r.events.met!=null) console.log('  events: '+r.events.perBot+' a bot, '+r.events.met+' plain and '+r.events.chainMet+' chain events met, '+r.events.chainsEnded+' chains ended; outcomes ok '+(r.events.ok||0)+', bad '+(r.events.bad||0)+'\n    '+Object.keys(r.events).filter(k=>k.includes(':')).sort().map(k=>k+' '+r.events[k]).join(', '));
}
console.log((out.ms/1000).toFixed(1)+' s');
