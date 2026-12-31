# Tuning and balance notes

**Since the cut-over (R53) the constants live in `godot/game/*.gd` (same names; the old `src/game-x.js` is `godot/game/game_x.gd`, and file names below use the new names) and the
bot runs in Godot:** `godot --headless --path godot -s res://dev/bots.gd -- '{"bots":40,"days":100,"seed":7700,"modes":["market"]}'`
takes the same options `tests/run-balance.js` took and prints the raw result as JSON (`BOTS ...`). It plays about 35
times slower than Node did, so prefer fewer bots or days, or run it in the background. The numbers below were all
measured in Node; the Godot bot gives the same results (checked to the save, day by day, in R52).

The difficulty constants and the bot measurements behind them, moved here from `CLAUDE.md` as they were written. Read `docs/design/04-balance.md` first: it holds the target bands, the current measurements and the open balance items. This page is the long history and the per-constant detail.

## Constants by system

The army's size and strength (game_player.gd): ARMY_MAX (6 places), HOST_FROM and HOST_K (each host point past 2 gives every minion +14% attack and HP; 8 bots each: .10 and .12 left clears at 83-84% and the Tower at 77-81, .14 gives 86% and 84). HOST_K also stands as "slot" percents in game_data.json, game_gate_rules.json and the Crypt's text in game_town2.json: change them together.

Every fighter has its turn (game_turns.gd, off by default): TRIAL (the Crypt trial: a room's health in rounds of your side's damage, and the foes' attack), TAUNT_LESS, SHIELD, FIELD. Measure with `-s res://dev/turns_bot.gd` (`"off":1` today's round, `"role":1` role moves, `"trial"` other numbers).

Late rooms (game_wake.gd): FROM (level 30; without it early games were stunted, level 21 on day 83), EASY, LAST, BOSS (rounds of your damage), BITE (plain blows; at .2 they hurt more than the great ones, and answering paid nothing), WAIL (Grave Wail, a share of your max HP), MOVES, WIDE (how much each further foe counts once Corpse Explosion is learned; without it one blast emptied the second rank). Measure with dev/rooms_sum.py OUT after bots_par.py with "nights"; `"off":["wake"]` plays without it, `"off":["answers"]` with a bot that ignores what the leaders gather.

Difficulty is tuned with the DIFF block (gates; R31 retuned foeAtk per gate on 2026-12-03, see docs/design/04-balance.md 4.2), STIER_K and SIEGE_RISE (siege tiers and their growth with your level, game_siege2.gd), CR_POW (crypt raid bands, game_crypt.gd), HEAT (Hard/Brutal/Nightmare), the TW constants (Hell Tower), SIEGE_* (SIEGE_WALL: Reserve minions on the wall), RIVAL_* (RIVAL_BASE/RIVAL_RISE: how it grows with your level; RIVAL_STASH: stolen bodies the rival keeps), the temper cost (TEMPER_GOLD/TEMPER_GROW, game_phases_town.gd), Awakening (AWAKEN_*, game_phases_town.gd: uniques ranked up with gold, bone dust and their boss's hearts), Command (CMD_STR/CMD_INT/CMD_CON/CMD_TOP, game_player.gd: the hero's Strike, Soul Siphon and max HP take a share of the average attack/max HP of the army's 3 strongest minions per Strength/Intelligence/Constitution point, measured by cmdSync at each room start, on the way home and after town actions), Tower minions (TW_MINION, game_data.gd twMinion: a raised Tower minion is a Throne of Ash minion of its level +1% per floor), Trials (TRIAL_GATE, trialLv, TRIAL_PAR in game_rival_trials.gd: foes at the Throne of Ash's strength whatever the gate, as far below your level as the Throne's foes sit below its tier advice, the tier capped by that advice, no curse multiplier; a score at or under par pays 1/2/3 hearts of the gate's boss once a week), the Soul Tether (TETHER, game_faith_story.gd: while a minion holds your front row a single foe blow takes at most that share of your max HP, the minion takes the rest), the headstone constants (HEAD_*, game_phases_town.gd), Guard's SB_TAKE (game_faith_story.gd), COMPOUNDS (game_skills_market.gd), the capstone constants at the top of game_progression.gd, the bond and mausoleum constants, CORPSE_CONDS and the death-trait constants (game_gate_rules.gd) and MARK (game_skills_market.gd)., the shatter constants (SHATTER_BASE/SHATTER_WILL/SHATTER_MIN and BIND_HP, game_runs.gd shatterOdds: a minion downed in a fight shatters when the room ends at 50% - 1% per Will, never under 20%, else binds back at 40% HP; raised from 25/1.5/5 on 2026-11-26 because downed minions almost always came back: market 92/92% and full 90->91% unchanged, Tower and Rift within a point, the bots raise ~15% more, rival 77->73%).

Damage types (DTYPE, GATE_RES/GATE_HITS/TOWER_RES/SIEGE_RES/riftRes, RES_CAP, IRON_PHYS, STORM_SHAD, TRAIT_RES in game_data.gd; hurtFoe(e,d,type)/hurtAlly(a,d,type) in game_runs.gd take the type, physical when none is given: a foe's place sets one weakness and one or two resistances, applied once after armor and before shields; armor rolls resistance lines fres/frres/rres/sres, weapons and relics damage lines fdmg/frdmg/rdmg/sdmg, ROLL_SLOT; new damage sources must pass a type; measured 2026-11-26: nothing moved past noise).

Foe kits (KITS, KIT_OF, KIT_* and ECHO/ECHO_PLAIN in game_kits.gd: every non-boss foe kind has one of sixteen kits that act through rollIntent/kitIntent, kitAtk, kitOnHit, kitTaken, kitDeath and rowOf; a weakness kill leaves an Undone body whose minion keeps an echo of its kind's kit, read from m.kind; Sweep: SWEEP_LV/SWEEP_CLEARS/SWEEP_XP).

Measured 2026-11-26 with kits and DIFF.foeAtk E/D 1.2/.95 -> 1.0/.9: market 90/89%, Tower 78, Rift 23; full 91/91%, Tower 83-85, Rift 12, sieges 84-86%, rival 71-72%; the bot's kit policy is `"off":["kits"]` (about 2 points), Sweep `"off":["sweep"]`.

Boss kits (BOSS_KIT, TWISTS, HAZARDS, BK_* in game_boss_kits.gd: the gate bosses, the rival (RIVAL_MOVE, from its stash) and the Inquisitor Captain fight with a move rotation (e.kit, e.kitIx; e.abil is the next move), a second-phase twist instead of Sundering Blow, a personal e.res and an optional hazard; BOSS_KITS_ON false restores the single moves; secret masters (HALVES: a second rule at half HP) and Tower wardens (WARDEN_SIG, wardenKit: a signature beside the borrowed gate move; Abaddon all of them; abyssal two) have kits too and keep Sundering Blow in phase two; BK_* tune them).

Measured 2026-11-26: about 1 point of clears and half a Rift depth (`"off":["bosskits"]`), no retune; the bot reports bossWin and bossActs per gate.

Vane Abbey (game_abbey.gd, R3: GATE_N=6 valley gates, ABBEY=6 the seventh; ABBEY_TOWER/ABBEY_PAGES the deep key, all six masters the secret key; HUNGER_* the boss's pages and echoes; LECTOR_ATK, CHAIN_*; REC_BASE[6] 31 from the tier probe, which may fight the sealed abbey).

The bot honours gateLocked, reports abbeyDay, and after its final Tower climb plays up to 8 abbey runs (opening a sealed door for measuring only, `"off":["abbeyprobe"]` skips that).

The ending (R3 PR B, end of game_abbey.gd): ENDINGS, INSCRIPTIONS/INSC_*, QUIET_FOE (the Quiet Valley's gentler foes, via ngpFoe), LEDGER_HEART (a Ledger-form boss's hearts).

Heart-forging (game_forge.gd, R4 PR A): GOLD_SOFT_LV/GOLD_SOFT_K (softLv: the level part of kill and treasure gold past Lv35), HF_LINES (six roll-key lines per boss, warden, master and the Hunger), HF_POW (minor powers on it.pw), HF_VAL/HF_RE/HF_TW_K, TW_FORGE_* (the Tower trophy forge); the Scribe's Regalia (set ABBEY) drops only in the abbey; the full bot forges from spare hearts (hfPolicy, `"off":["forge"]`).

Brewing and trade (game_brew.gd, R4 PR B): BREWS (recipes by trophy role and lowest gate, TROPHY[k].role), BREW_STASH/BREW_GOLD, beltMax (BELT_MAX +1 at Forge 2 and 3, BELT_CAP), S.stash/S.prep (armed brews; prepTake at startRun, not sweeps: PREP_SKIP), OIL_WEAK/INC_*/DRAFT_HP/IRON_*/BLOOD_HEAL/BANNER_*, COMM_* (S.comm weekly commissions), BM_* (S.bm, the black market every seventh day); the full bot brews (brewPolicy, `"off":["brew"]`).

The necropolis grows (game_town2.gd, R5 PR A): BUILD_MAX 5 (levels past B4_LOCK 3 need the Throne of Ash, buildReady), seven more buildings in BUILD with an `open` test (bOpen: yard, library, embalm, bell, apoth, war, temple), SPEC (two picks at levels 3 and 5, S.spec[k][lv]='a'|'b', hasSpec; final for the cycle), YARD_* (yardDawn: the Reserve trains at dawn, capped at the army's top level - YARD_GAP), RESPEC_* (the Library's stat respec, the first free), EMB_* (S.embalm: bodies kept from a run, embRaise in town), APO_*/WAR_*/TEMPLE_*, SIEGE_BELL/LIB/APO/WAR/YARD (SIEGE_PERK for the new buildings); the full bot builds and specializes (townPolicy, BOT_SPEC, `"off":["town2"]`, `"off":["embalm"]`).

The town's dread, orders and upkeep (game_dread.gd, R5 PR B): DREAD_* and DREAD_BANDS (S.dread from 30, live once sieges begin; prices via shopPrice/potions/salts, dreadGap for the siege gap, dreadWave, dreadPayK, Terror shuts the black market), ORDERS (S.orders: three daily orders from ordHash once a building stands; only Hunt pays the stat point, every order and dayWork the quest XP; orderEv is fed by gateCleared, roomWon, tryRaise, claimBounty, commFill), UPKEEP (S.unpaid: an unpaid building's top level is off in bl), BELL_DEF/bellDefense; bot: botOrders, tithes, `"off":["orders"]`, `"dread":"calm"|"afraid"|"terror"` holds a band.

Expeditions and Rally (game_exp.gd, R6): EXP_* (targets gate/curse/band/hunt/scav via expTargets and tValid; expOdds: each step the cube root of the old raid odds, then cover, types, bonds, curse and press penalties, clamped EXP_STEP_MIN-MAX; expSpoils per target; x.sp carried until expHome; expChoose at dawn; expEvent road events at EXP_EVENT), RALLY_*/ELDER_* (rally, rallyK in hurtFoe, elderCmdr in command); old raids load as one-night gate expeditions (expFix, expOrderFix); bot: role-covering squads, cursed gate first, press on at 70%, `"off":["exp"]`, `"off":["rally"]`.

The rival's war (game_rival_arc.gd, R7): ARC_* (S.rival.arc: ch, op, wg the wager, rs their siege; arcTick from rivalTick, rivalBeaten/rivalLost, the siege), RECL_K (m.recl Reclaimed, in extraMul), rivalFollowersAdd (shared by challenges and their siege; the staked body sits out), arcFix in rivalFix; chapters 4-5: their gate (`r.rg`, rgRoom, ARC_GATE_*), the Reckoning (`r.rk`, reckRoom, ARC_DUEL_K, The Last Page in checkPhase), arcEnd ('end' gives RIVAL_UQ r1-r3 and set The Rival's Book; 'spare' sets S.ally: allyTrade, allyAid in beginSiege); bot stakes its weakest Reserve body and plays playArc (`"rival":"spare"`), `"off":["rivalarc"]`.

The pantheon (game_pantheon.gd, R8 PR A): FAITH (five gods), BOONS (one per rank), DEV_STEP/DEV_RANKS, DEED_K (each god's deed pace, tuned so rank 5 lands on day ~30-50 in the full bot), VESH_ROT, PROFANE_DECAY, MORROW_RAISE, the boon constants (GRACE_HP, MORROW_*, VESH_*, ULM_*, CHOIR_*); deeds come from hooks in the systems they watch (faithKill, faithHealed, faithUsed, ...); the full bot swears GODS[b%5], prays at its own shrines, keeps its vow and prints a per-god line ("gods:").

R8 PR B: GOD_OMENS, CALL_COST (S.omenNext: tomorrow's omen, rolled at dawn for the sworn only; OMEN_NAT the seven dawn omens, the three god omens come only by a call), LONG_HP/BLOOM_ROT/CHOIR_NIGHT, CHAPELS (Temple L3) with HOSPICE_SHATTER/BELL_CHOIR, PROFANE_DREAD/MORROW_DREAD/CHOIR_PAY/ULM_COMM; anything read in syncArmy must not call omen() (it rolls the day's omen and shifts the market bots); the full bot calls its god's best omen with devotion past rank 5 or the Temple's free call (`"off":["calls"]`).

Kinds of gear and set rules (game_makes.gd, data/game_makes.json, R113): MAKE_V (each kind at its best, %), MAKE_TIER (share by gate), MAKE_LEAN and LEAN (the stat a kind grows with), SWARM_K, VAULT_COLD, SMOULDER, CHOIR_HEAL, THORNWALL, HEADSMAN, ARC_K, ECHO_N, THORN_ROW, INFERNAL, EDGE_K, WELL_K, BONE_HP, HIDE_DR, RITE_HEAL, WILL_COST, WILL_HP, SPEAR_K, BLAST_K, UQ_KIND (R114); what foes got in return: FOE_K (by gate), TOWER_K, RIVAL_K. `python3 godot/dev/worth_par.py` measures what each is worth.
Rift sigils and guardians (game_rift.gd, R9 PR A): SIGILS (rew: each sigil's share of riftRew), SIGIL_AT/SIGIL_STEP, SIG_* (each rule), SHARD_UNLOCK, GUARDIANS (registered in BOSS_KIT, BOSS_LINES, PHASE_LINES; moves in BOSS_ABIL: a new move id must not reuse a master's, e.g. `litany`), GUARD_EVERY/GUARD_HP and GUARD_*; the full bot makes 12 sigiled dives after its Rift push (`"off":["sigils"]`); Riftborn gear with RB_DROP/RB_OUT/RB_ATT_* and the RB_* power constants (drops are rolled from a hash, never Math.random, so the rest of a dive rolls as before), the weekly dive with WEEK_SHARD, Rift events with RIFT_EV/TEAR_*; the full bot wears Riftborn pieces deeper than ~20 over uniques, attunes them and dives weekly (`"off":["riftborn","weekly"]`).

Ascension (game_asc.gd, R10): NGP_FOE (+15% a level), ASC_* (each rule's numbers), RW_* (the rewritten gate), CARRY_* (carries), and the pacts' rule constants PACT_CLAW_*/PACT_DRY/PACT_MEND (game_progression.gd); every hook reads ascOn()/pactOn(), which need S.ngp>0, so the bots only meet them through the probe option `"ngp":N,"asc":[rule ids],"pacts":[pact ids]` (a fresh save at that level).

## The balance bot

Balance was tested with bots only.

The bot lives in tests/balance-test.js: paste it into the browser console with the game open, or load it from the local server (see the top of the file), then run LOTD_BALANCE.run({modes:['market']}).

Faster: `node tests/run-balance.js` (options as JSON, e.g. '{"seed":9100}').

The 'full' mode (`'{"modes":["market","full"]}'`) also uses buildings, salvage, enchanting, fusion, bounties, orders and mausoleums and should land 1-3 points above 'market': 89/88%, Tower ~82-84, Rift ~8-9, raises ~32%; it swears faith and plays Hard on cleared gates by default; with `"heat":0` (Normal only) 92% (seed 7700), the limit.

`"stats":["will","constitution"]` replaces the bot's stat order (market, seed 7700: Will+Constitution 89%, Will+Strength 88%, Will+Intelligence 88%, Will 85%, within ~4 points); `"mods":"a"|"b"` buys every skill's rank-3 upgrade a or b (default none, so earlier numbers stay comparable), `"mod":"mend:a"` rushes that one skill to rank 3 and takes that upgrade.

`"off":["fuse"]` switches parts off to measure them (also `maus` for mausoleums, `bonds` for minion bonds, `marks` for evolution marks: about 1 point of clears, ~2 Rift depths).

`faith`, `ult` and `heat` options measure the oath, the ultimate and gate difficulty; `LOTD_BALANCE.duel` tests secret masters; the full bot also orders Commander raids (about 78% won; before the day's last run; a raid is an order for tonight: the squad fights the rest of the day and marches when the day ends, keeps its army or Reserve places overnight so a siege raise cannot fill them, and steps back in at dawn; only if those places are gone does it fall back to the Reserve or the gate), uses the Reserve (benches bodies once a gate is cleared and swaps in whoever beats its weakest minion), raises mausoleums with spare gold (about 4 of 5 by day 100), dives the Rift at the end (reports average and best depth) and learns the six small passives; fights siege nights like rooms (reports sieges fought and held; 80-87% held, 83% after the 2026-11-20 combat fixes: boss adds now scale with difficulty and the Rift, siege waves start like rooms), `"off":["raid"]`, `["rift"]`, `["reserve"]` or `["siege"]` measures without them; the Rival plays only in 'full' (so 'market' is unchanged): the bot meets each challenge as a boss room (about 68% won, 68/68% now), challenge runs stay out of the gate table, and `"off":["rival"]` measures without thefts and challenges.

Since R102 (2026-12-17) the full bot climbs the Hell Tower every 7 days (`TW_WEEK` in godot/tests/balance_test.gd) from its highest start, coming down under 45% HP or with fewer than two minions standing, as a player would (`"off":["twweek"]` restores the old single climb after the days; the final measuring climb from floor 1 is unchanged), and it neither sends nor presses on an expedition on a siege night (`"off":["sbell"]`). A full 100-day bot takes about 5 minutes in Godot; `python3 godot/dev/bots_par.py OUT OPTS SEED N [SEED N...]` runs one Godot process per bot seed on every core and prints a pooled summary (`--sum OUT` re-reads one); it is the practical way to measure 20+ bots. With `LOTD_GSRC=1` set, each bot also writes `OUT/<seed>.gsrc`: the gold it earned (`+`) and spent (`-`), keyed by the game function that moved it (R104); summing two folders' files shows where an economy change went.

The full bot also tempers worn gear while it holds over 10000 gold (`"off":["temper"]` measures without it).

The 'full' bot plays events and event chains with a simple policy (`"off":["events"]`: about 1 point of clears, 4 Tower floors), carves headstones with spare gold above 10000 (`"off":["head"]`: gold held at day 100 ~20-22k instead of ~39k) and gives the Guard order before a telegraphed move that would kill the hero, or under 25% HP when a visible hit would (`"off":["guard"]`), and plays events in the Rift too; 'market' uses none of them.

`LOTD_HTML=path` makes the Node runners load a tuned copy of index.html.

`node tools/perf.js` prints rough render timings in Node with the tests' fake browser.

## Measurement history (November 2026)

Older measurements, kept for the reasoning behind the numbers. The current figures are in `docs/design/04-balance.md`.

Measured 2026-11-20 (seeds 7700/9100) after the difficulty rules (Hard doubles elites, Brutal affixes the front row and moves the boss's second phase to 65%, Nightmare puts an elite in every room and starts bosses in phase two), corpse conditions and death traits, evolution marks, bestiary second intents and gate-clear unlocks (HEAT foe Hard 1.8, Brutal 2.5, Nightmare 3.6; Hard XP 1.3->1.2, as doubled elites pay more; marks Spiked/Marksman .15->.1, Volley/Warden .3->.2, Butcher .2->.15; rival 12.8/5.4->14.8/6.2), and again the same day after the rival fields stolen bodies, tempering, fusion compounds, the siege wall and pre-rolled doors (rival 14.8/6.2->15.4/6.4, TEMPER_GOLD 60->150): 'market' 87/88% (gates 78-89%, the Rat Warren 93-94%), Hell Tower ~70-71, Rift average deepest ~15-17 (15.4 after the combat fixes below), raises answered ~20% of attempts; the S gate is farmed ~15 levels over and its losses are the hero one-shot in the back row, so foe stats barely move it (S foeAtk 1.55->2.2 or DIFF.gate 2.45->2.8 moved it under 2 points while shifting its Recommended level by several), and market sits ~2 over the ~85 target for that reason.

Gold: at day 100 the bots hold avg/median ~33-35k/15-20k (market) and ~34-39k/22-28k (full); late income (~1.1M lifetime in full) outruns every capped sink: tempering stops once every bonus line on the three gear slots is at its best (uniques cannot be tempered), so a higher cost or growth barely moves it, and mausoleums do not fully absorb it.

Measured again 2026-11-20 after Guard, headstones, events, Rift events, the low-HP Guard rule and the rival hunting your main role (seeds 7700/9100): market 87/86%, full 89/89% (the 3-point limit), Tower 69.5/69.3 and 85.7/84.5, sieges held 84/86%, rival won 66/59%, Rift (market) 16.6/15.7.

Nightmare's Recommended level was re-probed the same day (REC_TIER .4 -> .18; the bots reach ~80% from D 10, C 18, B 24-26), so it now sits one level above Brutal's.

New Game+ pacts only exist in NG+.

Measured 2026-11-26 after the Soul Tether, one soul per boss, Awakening and the retune (seeds 7700/9100): market 89/90% (by level: B 82-88% at Lv16, A 68-80% at 19, S 80-85% at 27, the same curve as before), Tower 78/79 (days 35/60/100: ~43/68/78), Rift 25/27; full 90/90%, Tower 88/88, Rift 12/12, sieges 84/84%, rival 71/68%, raids 77%, awakening ~6.5 ranks and ~60k gold a bot.

Then Constitution got CON_MINION (game_player.gd, 1% minion max HP per point; it was the one stat that gave the army nothing): market 91/91%, Tower 80/81, Rift 31/31; full 91%, Tower 88, Rift 13, sieges 86%, rival 79%; builds (market 7700) Will+Con 94% Tower 78 Rift 19, Will+Str 94% Tower 87 Rift 40, Will+Int 95% Tower 87 Rift 37: equal on gates, Constitution still trails in the endless modes, where damage decides.

Then Command (the hero draws on the army; by day 70 minions hit for 10-20k with 70-150k HP while the hero hit for 165 with ~1k HP) with its retune: B/A/S foeAtk 5.2/4.2/4.5 -> 7/5.7/6.1, TW hpG/atkG .06/.04 -> .07/.048, RIFT_STEP .3 -> .55, and raised Tower minions moved off the foes' floor curve (a floor-90 warden had ~290x the HP of an S minion; some full bots went endlessly deep in the Rift on them): market 91/92%, Tower 78/78, Rift 24/24; full 91%, Tower 84-86, Rift 12, sieges 84-85%, rival 78-80%; builds (market 7700) Will+Con 96% Tower 78 Rift 18, Will+Str 94% Tower 82 Rift 19, Will+Int 95% Tower 81 Rift 26 (they were 78/87/87 in the Tower).

Same day: the per-tier advice was refit (REC_TIER .2/.18/.13; it asked 4-12 levels too many), and the 'full' bot now plays the weekly Trial (until it completes it, at most 3 tries a week; "off":["trials"]): before, at their own gate's strength, it wiped every Normal Trial room in one action (score 0); now 97% completed, score median 4-5, ~10 hearts a bot by day 100, awakening 6.2 -> ~7 ranks, full 90-91%, Tower 88.

Why: before the tether ~97% of hero deaths from the B gate on were one blow at full HP (foe hits 0.8-1.1x max HP at B-S, 1.6x Tower, 5x Rift), so foe tuning barely moved those gates and the S gate looked easy only because the bots farm it ~15 levels over; armies also ended as ten or more Pale Sovereigns.

With the tether foe attack matters (B/A/S foeAtk 5.2/4.2/4.5, S armor .94).

The Tower climb's step limit and the Rift's run limit in the bot were raised (they had started capping the results).
