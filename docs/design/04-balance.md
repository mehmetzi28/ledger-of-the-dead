# 4. Balance

Balance is measured with bots, never guessed. This page holds the targets, the latest numbers, what we have learned
about how the game behaves, the open problems, and the levers. The numbers below were measured by the JavaScript bot
before the move to Godot (R41, 2026-12-04); the Godot port plays the same dice and gives identical bot results (checked
in R52 and at the cut-over), and no round since has changed a balance number, so they still hold. Re-measure in Godot before the next tuning round.

## 4.1 Targets

| What | Target | Why |
|---|---|---|
| Gate clears, `market` bot, entering at the Recommended level | ~80% per gate; ~85% per gate over a 100-day game (R31: D-A 85-91%; the aggregate sits ~91% because the bot farms S) | Hard enough that a fair player sometimes falls |
| `full` bot (uses every system) vs `market` | 1 to 3 points above | Systems should help, not trivialize |
| `full` bot on Normal only (`"heat":0`) | at most ~91-92% | The guard rail: Normal must not become a walk |
| No-skill bot | clearly below the skill bot | Skills must matter |
| Recommended level (`gateRec`, `tierRec`) | the lowest level where the bot clears ~75% | The gate card must tell the truth |
| Hell Tower (market) | floor ~43 by day 35, ~68 by day 60, ~78 by day 100 | A climb that lasts the whole game |
| Hell Tower (full) | ~85-90 by day 100 | Floor 100 stays a real goal |
| Sieges held (full) | 80-87% | A real threat to the town |
| Rival challenges won (full) | ~65-75% | They should win sometimes |
| Expedition nights held (full) | ~75-80% (85% at R31: the bot sends only at good odds) | A reliable but risky order |
| Stat builds (Will + one other) | within ~4 points of each other on gates | No dead stat |
| Rank-3 skill upgrades (a vs b) | within ~2 points | Both choices real |
| Each system switched off (`"off"`) | costs about 1 point of clears or a few Tower floors | Every system pulls its weight |

## 4.2 Current measurements (R41, 2026-12-04, seeds 7700 and 9100, 40 bots x 100 days)

The second balance pass, after every Phase 6 round (R32-R40, R42-R46). Measured first, then tuned ([history/balance-to-r41.md](history/balance-to-r41.md) has the history). R41 changed four numbers: `STIER_K` t1 .85->.75 and t3 4->4.5, `CR_POW` 1.2->1.3, `DIFF.foeAtk` A 8->7 (with
`REC_AT` A following; `REC_BASE` unchanged at Lv20). The table is after those changes; "before" is the same matrix on main
at #86.

| Band | Target | Before (#86) | After (R41) | Met? |
|---|---|---|---|---|
| Market clears per gate | ~80-85% (E-A) | E 91/91, D 91/90, C 84/85, B 81/83, A 78/70, S 94/94 | E 91/91, D 91/90, C 84/85, B 81/83, A 84/78, S 95/94 | C-A yes; E/D 91% (left easy for new heroes, B1); S farmed |
| Market aggregate | (reads ~3 over, the S farm) | 88/87% | 90/88% | as R31 |
| Full vs market per gate | 1-3 points above on Normal | full on Normal 91/91% | 91/91% | yes (+1-3); on Hard full is 88-89%, near market |
| Full clears (Hard where cleared) | | 88/88% | 89/89% | |
| Recommended level | ~75% at the advice | A Lv20 65% | A Lv20 77-78% (push 82%), S Lv26 82-84% | yes |
| Tier advice (Hard/Brutal/Nightmare) | ~75% at the advice | B Hard 69% at 18; B Brutal 16% at 20, B Nightmare 13% at 22; A and S 50-80% at theirs | (unchanged) | B Brutal/Nightmare advise 3-4 levels low (B11) |
| Tower market / full | ~78 / ~85-90 | 77-79 / 81-82 | 79-80 / 83 | market yes; full ~3 low (B10) |
| Sieges held (full) | 80-87%, each tier 75-95% | 80/79% (t1 72-73, t2 78-82, t3 96-100, t4 86-89) | 82/82% (t1 78-81, t2 78, t3 90-98, t4 75-100 of 8-15) | yes |
| The Purge | 70-80% | 1 fought in 80 bots | 0 fought | unmeasured: bots rarely reach tier 5 (B13) |
| Crypt raids repelled | 80-85% | 86/90% | 86/86% (probe 84/84%) | yes, at the top |
| Rival challenges (and the Successor) | 65-75% | 67/73% | 66-68% | yes |
| Expedition nights held | 75-80% | 87/87% | 84-87% | no: the bot sends only at good odds (B9) |
| Gold held at day 100 | 10-20k | full 14.1/12.8k; market 38/45k avg, 19/14k median | full ~14k | full yes; market average high (B3) |
| No-skill bot | clearly below | 29%, Tower 32 | (unchanged) | yes |
| Stat builds (Will + one), market 7700 | within ~4 points | | Con 91%, Str 93%, Int 95%; Tower 79/79/83 | yes (4 points) |
| NG+ cycles 1-3 (full, 20 bots, 60 days each) | on the gate curve | c1 89%, c2 90%, c3 92%; Tower 65/64/63 at day 60 | | yes (R38) |
| First-seen days (R38, medians) | +-5 days of target | town 5, faith 13, Tower 13, orders 17, sieges 18-20, rival 23 | | yes |

**Each system off** (full, 20 bots, seed 7700; baseline 88% clears, Tower 80.8, sieges 84%, crypt 84%, rival 67%; a
20-bot sample swings about +-5 points on sieges and +-8 on the rival):

| Off | Clears | Tower | Sieges | Crypt | Rival | Reads |
|---|---|---|---|---|---|---|
| spirits | 83% | 77.4 | 66% | 81% | 57% | the biggest single system: 5 points of clears, 18 of sieges |
| crypt | 85% | 80.4 | 77% | | 51% | 3 points, 7 of sieges (its bodies and posts) |
| dead (R46) | 87% | 79.5 | 75% | 85% | 72% | 9 points of sieges |
| research | 88% | 80.7 | 78% | 90% | 75% | 6 points of sieges |
| weather | 87% | 81.7 | 80% | 86% | 59% | |
| purse, cuts, deep, gods2, marks, pace, pgate, ranks, pit, scars, story, succ, inq | 88-89% | 79-83 | 81-89% | 84-87% | 62-79% | within noise |
| raid (expeditions) | 89% | 84.0 | 89% | 89% | 77% | better off: a squad away is an army thinner at home (B9) |
| spokes | 89% | 83.4 | 84% | 84% | 85% | the rival line is noise at 20 bots |

`pgate` and `ranks` (R39) still measure within noise: the bot's armies wipe ranks either way (R39's As built).

## 4.3 What we have learned

1. **Combat is alpha-strike.** Strong bots end most rooms in one action, so level offsets barely move results, and
   turn-count scores floor out around 4 for an over-leveled player. Design that relies on long fights only works where
   the player is not far ahead. (Gap G2.)
2. **One-shots hid everything.** Before the tether, ~97% of hero deaths from the B gate on were one blow at full HP (foe
   hits 0.8-1.1x max HP at B-S, 1.6x in the Tower, 5x in the Rift), so foe attack barely moved those gates. With the
   tether, foe attack matters again (B/A/S `foeAtk` 5.2 / 4.2 / 4.5).
3. **Stacked multipliers become walls.** Foe multipliers stacked past ~3x HP per hit stop being harder and start being
   impossible. Prefer rules (an extra elite, a phase sooner, an affix) over bigger numbers.
4. **Bots farm the S gate ~15 levels over.** Its losses were back-row one-shots, so S looked easy only because it was
   farmed; at its Recommended level it is on target.
5. **Late income outruns every capped sink.** Tempering stops once every line is at its best, mausoleums cap at five,
   buildings at three levels. Headstones and Awakening now absorb a lot (~186k and ~60k a bot), but income keeps growing
   with level and difficulty. (Gap G10.)
6. **Constitution needed an army hook.** It was the one stat that gave the army nothing; 1% minion HP per point fixed the
   gates, and it still trails in damage-decided endless modes.
7. **Bosses stacked before one soul per boss.** Armies ended as ten or more Pale Sovereigns and no vanguards.
8. **The Recommended-level model drifts.** `gateRec` shifts the measured `REC_BASE` with the tuning; a test fails once
   the shift passes `REC_DRIFT` (2 levels), and then the gate must be re-measured.
9. **Collection perks are small by design** (R16). Three inscriptions are worth under half a Tower floor (market bot:
   Tower 83 with them, 82.6 without), and the 27 cosmetics change no rule at all, so the bot numbers are the same with them.
10. **Late armies outgrow siege multipliers.** Tiers 3-5 meet an army that wipes a wave before it acts, so they held
   97-100% at 1.5-2.2x and only began to bite past ~4x (R31: 6/7/8.5x). Gates answer foe attack per gate very
   differently (B fast, C slow), so tune each gate on its own.
11. **The aggregate clear is mostly the S farm.** The market bot spends 40% of its runs on S, 10 levels over, so read
   gates one by one.

## 4.4 Known problems

Open problems first; the B-numbers are named by the roadmap.

| # | Problem | Status / idea | Roadmap |
|---|---|---|---|
| B1 | `market` sits a few points over the ~85% target on gates | R41: C-A 78-85%; E and D stay at 90-91% (left easy for level-1 heroes); S 94-95% because the bot farms it 9-13 levels over. The aggregate reads 88-90% for that reason. Open only if the S farm should bite | R31, R41 |
| B3 | Late gold surplus | Full bot ~14k at day 100 (target 10-20k, met since R33's sinks). The market bot, which ignores the side sinks, averages 38-45k (median 14-19k) | R4, R33 |
| B4 | The `full` bot's Rift depth (~13) is far below `market` (~31) because it spends days elsewhere | Measure the Rift with a dedicated probe, not the 100-day average | R9 |
| B5 | Trial scores floor out for over-leveled players | Trials use Throne strength and a fair level per tier; foes carry kits. Revisit with boss kits | R1, R2 |
| B6 | Balance has never been checked by a human | R41: still open, no log yet (see the play log table). The tool is ready: Records, Export play log, then the bot with `{"log":...}` (4.6) | R15, R41 |
| B9 | Expedition nights held 84-87% (target 75-80%) | The bot sends only at good odds and, with `"off":["raid"]`, does better at home (sieges +5, Tower +3): a squad away thins the army. R41 probes: a lower step cap (.94) and a heavier curse (.08) only cut how often it sends and how long it stays, not the rate, so both were left as they were. The odds are honest; the policy is the bot's | R6, R41 |
| B10 | Full Tower 83 at day 100 (target 85-90) | Market is on target (79-80). The full bot ends ~2 levels lower (49.5 vs 51) because its watches go to the town's systems. Phase 6 drift (86 after #66); not covered with a multiplier (lesson 3) | R41 |
| B11 | Tier advice for the B gate at Brutal and Nightmare is 3-4 levels low | Tier probe (seed 7700): B Brutal 16% at its advice of 20 (57% at 22, 91% at 24), B Nightmare 13% at 22 (41% at 24, 85% at 26); B Hard, A and S are within ~2 levels. `REC_TIER` is one share for all gates; B's foe attack (9.45) makes its tiers steeper. Idea: a per-gate tier share | R41 |
| B12 | Vane Abbey never opens within 100 days | 0 of 80 bots (R38 brought the Tower key to floor `ABBEY_TOWER`, but the bot climbs only after its days). The 8 measuring runs force it open | R3, R38 |
| B13 | The Purge is almost never reached | 1 fought in 80 full bots (tier 5 on day 100 is rare: average tier 3.1-3.4). R39's 3-wave Purge is tested but not measured | R14, R39 |

**Closed:** B2 (Constitution builds trailed Strength and Intelligence); B7 (Daily quest is a free stat point a day (~100 points over a game)); B8 (Hero could carry rooms alone, then fell far behind the army late); B14 (180 lines still English in Turkish mode). Their history is in [history/balance-to-r41.md](history/balance-to-r41.md).

## 4.5 Levers

| Lever | Where (`godot/game/`) | Moves |
|---|---|---|
| `DIFF.hp`, `DIFF.atk`, `DIFF.gate[]` | `game_data.gd` | Foes and minions together |
| `DIFF.armor[]`, `DIFF.foeAtk[]` | `game_data.gd` | Living foes only: fight length and danger per gate |
| `DIFF.xpBase`, `DIFF.xpExp`, `DIFF.farm*` | `game_data.gd` | Leveling pace, farming falloff |
| `REC_BASE`, `REC_AT`, `REC_TIER` | `game_data.gd` | The advice shown to players (re-measure when the drift test fails) |
| `HEAT` | `game_gate_rules.gd` | Hard / Brutal / Nightmare foe and reward multipliers |
| `TW` | `game_data.gd` | Tower growth, armor, attack |
| `RIFT_*` | `game_skills_market.gd` | Rift depth scaling and drops |
| `TETHER`, `SB_TAKE` | `game_faith_story.gd` | How much the front row protects you; Guard's cost |
| `CON_*`, `STR_*`, `INT_*` | `game_player.gd` | What each stat point gives |
| `RAISE_*`, `SHATTER_*` | `game_runs.gd` | Army growth and loss |
| `SIEGE_*` | `game_phases_town.gd` | Siege strength and pay |
| `RIVAL_*` | `game_rival_trials.gd` | Rival strength, schedule, stash |
| `ARC_*`, `RECL_K`, `BOOK_K` | `game_rival_arc.gd` | The rival's war: chapters, their siege, their gate, the Reckoning |
| `TRIAL_*` | `game_rival_trials.gd` | Trial strength, par, hearts |
| `AWAKEN_*`, `TEMPER_*`, `HEAD_*`, `MAUS_*` | `game_phases_town.gd`, `game_faith_story.gd` | Late gold sinks |
| `COMPOUNDS`, `MARK`, `CORPSE_CONDS` | `game_skills_market.gd`, `game_gate_rules.gd` | Army depth |
| Capstone and pact constants | `game_progression.gd` | Paths and New Game+ |
| `NGP_FOE`, `REC_NGP`, `ASC_*` | `game_data.gd`, `game_asc.gd` | Foe growth per ascension level (+15%), how far the advice moves with it, and each rule's cost and reward |
| `STIER_K`, `STIER_PAY` | `game_siege2.gd` | Siege tier strength (R41: .75/1.65/4.5/5/6) and pay |
| `CR_POW`, `CR_GAP`, `CR_TRAP` | `game_crypt.gd` | Crypt raid bands' strength (R41: 1.3), the gap between raids, trap costs |
| `RANK_TIER`, `PG_TW_FLOOR`, `GI_GATES`, `PURGE_TBL` | `game_fights.gd` | R39: from which siege tier waves come in ranks, the Tower floor the phase gate starts on, the Grand Inquisitor's gates, the Purge's waves |
| `EXP_*`, `RAID_K`, `RAID_MIN`/`MAX` | `game_exp.gd` | Expedition odds per step (cover, types, bonds, curse, press) |
| `SUCC_K`, `SUCC_WAIT`, `SUCC_BEAT` | `game_after.gd` | R36: the Successor's strength, arrival and how long it stays |
| `PURSE_VAL`, `PS_*` | `game_purse.gd` | R33: what each side currency is worth at the converter, and its exits |
| `SPK_*` | `game_spokes.gd` | R34: how the Pit, the crypt, apprentices and nemeses feed each other |
| `ST_*` | `game_story.gd` | R35: a minion's story and its feedback |
| `WX_SYS` | `game_wx.gd` | R42: what each weather does to each system |
| `DEEDS_SPOKE`, `BOONS2` | `game_pantheon.gd` | R43: the gods' deeds in the spokes and their second boons |
| `MK_*`, `DP_*`, `DM_*`, `CUT_*` | `game_marks.gd`, `game_deep.gd`, `game_dead.gd`, `game_cuts.gd` | R44-R46 and R37: marks, the deep places, the dead's knowledge, the finished cuts |
| `UNLOCK`, `PACE_BREW_TRO`, `PACE_WS_HELD`, `FM_FORM_AT`, `ABBEY_TOWER` | `game_pacing.gd`, `game_data.gd`, `game_phyl.gd`, `game_abbey.gd` | R38: when each system opens |
| `INQ_WORK` | `game_board.gd` | R32: the Inquisition's contracts |

## 4.6 How to measure

The balance bot is `godot/tests/balance_test.gd`, run by `godot/dev/bots.gd`. It takes one JSON argument and prints
`BOTS {...}` with its results. It is slow in Godot (a 2-bot, 30-day market run takes about 2.5 minutes; 40 bots x 100
days takes hours), so run big ones in the background and write the output to a file.

```sh
B="godot --headless --path godot -s res://dev/bots.gd --"
$B '{"bots":2,"days":30,"modes":["market"]}'                 # a quick look
$B '{"seed":7700,"modes":["market","full"]}'                  # the standard pair; run seed 9100 too (results swing ~7 points per seed set)
$B '{"modes":["full"],"off":["raid"]}'                        # what a system is worth
$B '{"byLvl":true}'                                          # clear rate by hero level (Recommended levels)
$B '{"tiers":{"gates":[3,4,5],"heats":[1,2,3],"near":20,"every":3}}'   # tier advice probe
$B '{"seed":7700,"bots":20,"modes":["market"],"ngp":1,"asc":[...]}'    # New Game+ and ascension rules
$B '{"log":"path/to/play-log.json"}'                         # replay a human play log (Records, Export play log)
$B '{"bots":1,"days":30,"modes":["full"],"saveAt":[10,20,30]}'         # also print the bot's saves on those days
```

- `"stats":[...]`, `"mods":"a"|"b"`, `"mod":"skill:a"`, `"faith"`, `"ult"`, `"heat"` measure builds and choices.
- A change that should not move the rules (a speed or clean-up rewrite) must give the same bot output on a fixed seed
  before and after: run `{"bots":1,"days":30,"modes":["full"],"saveAt":[10,20,30]}` on main and on the branch and compare.
- Any new random roll must be skipped when its feature is off, or it reshuffles every fixed-seed bot.
- Write every new measurement next to the constant it justified, and add the headline numbers to 4.2.
- When a round adds a system, teach the `full` bot to use it and add an `"off"` switch, so its worth can be measured.
- The play log table, the ascension probe (R10) and every per-round measurement from R1 to R41 are in
  [history/balance-to-r41.md](history/balance-to-r41.md). Difficulty constants and their reasons: [docs/tuning.md](../tuning.md).
