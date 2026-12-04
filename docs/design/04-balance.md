# 4. Balance

Balance is measured with bots, never guessed. This page holds the targets, the latest numbers, what we have learned
about how the game behaves, the known problems, and the levers. The full measurement history lives in the comments next
to each constant in `src/` and in `docs/tuning.md`; this page is the summary to read first.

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

The second balance pass, after every Phase 6 round (R32-R40, R42-R46). Measured first, then tuned (section 4.7 has the
history). R41 changed four numbers: `STIER_K` t1 .85->.75 and t3 4->4.5, `CR_POW` 1.2->1.3, `DIFF.foeAtk` A 8->7 (with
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

## 4.4 Known problems and open questions

| # | Problem | Status / idea | Roadmap |
|---|---|---|---|
| B1 | `market` sits a few points over the ~85% target on gates | R41: C-A 78-85%; E and D stay at 90-91% (left easy for level-1 heroes); S 94-95% because the bot farms it 9-13 levels over. The aggregate reads 88-90% for that reason. Open only if the S farm should bite | R31, R41 |
| B2 | Constitution builds trailed Strength and Intelligence | R41: within 4 points on gates (Con 91%, Str 93%, Int 95%) and 4 Tower floors (79/79/83). Closed for gates; Int still leads the endless modes | R1, R11, R41 |
| B3 | Late gold surplus | Full bot ~14k at day 100 (target 10-20k, met since R33's sinks). The market bot, which ignores the side sinks, averages 38-45k (median 14-19k) | R4, R33 |
| B4 | The `full` bot's Rift depth (~13) is far below `market` (~31) because it spends days elsewhere | Measure the Rift with a dedicated probe, not the 100-day average | R9 |
| B5 | Trial scores floor out for over-leveled players | Trials use Throne strength and a fair level per tier; foes carry kits. Revisit with boss kits | R1, R2 |
| B6 | Balance has never been checked by a human | R41: still open, no log yet (see the play log table). The tool is ready: Records, Export play log, then `run-balance.js {"log":...}` | R15, R41 |
| ~~B7~~ | Daily quest is a free stat point a day (~100 points over a game) | Closed by R5 PR B: daily orders, only a Hunt pays the point | R5 (ride-along) |
| B8 | Hero could carry rooms alone, then fell far behind the army late | Closed by Command (PR #5): the hero draws on the army's power | R0 shipped |
| B9 | Expedition nights held 84-87% (target 75-80%) | The bot sends only at good odds and, with `"off":["raid"]`, does better at home (sieges +5, Tower +3): a squad away thins the army. R41 probes: a lower step cap (.94) and a heavier curse (.08) only cut how often it sends and how long it stays, not the rate, so both were left as they were. The odds are honest; the policy is the bot's | R6, R41 |
| B10 | Full Tower 83 at day 100 (target 85-90) | Market is on target (79-80). The full bot ends ~2 levels lower (49.5 vs 51) because its watches go to the town's systems. Phase 6 drift (86 after #66); not covered with a multiplier (lesson 3) | R41 |
| B11 | Tier advice for the B gate at Brutal and Nightmare is 3-4 levels low | Tier probe (seed 7700): B Brutal 16% at its advice of 20 (57% at 22, 91% at 24), B Nightmare 13% at 22 (41% at 24, 85% at 26); B Hard, A and S are within ~2 levels. `REC_TIER` is one share for all gates; B's foe attack (9.45) makes its tiers steeper. Idea: a per-gate tier share | R41 |
| B12 | Vane Abbey never opens within 100 days | 0 of 80 bots (R38 brought the Tower key to floor `ABBEY_TOWER`, but the bot climbs only after its days). The 8 measuring runs force it open | R3, R38 |
| B13 | The Purge is almost never reached | 1 fought in 80 full bots (tier 5 on day 100 is rare: average tier 3.1-3.4). R39's 3-wave Purge is tested but not measured | R14, R39 |
| ~~B14~~ | 180 lines still English in Turkish mode | Closed by the Dec 4 bug hunt: about 300 lines and 40 patterns added (the battle log's blow tails, events' choices, the Codex's town costs and boss kits, building lines). The reader now takes "11,397 gold", nested brackets in a choice and "Turn 2: ..." lines; a page sweep of every home and Codex page found no English left beyond names. A random hunt can still turn up a rare line | R40, Dec 4 hunt |

## 4.5 Levers

| Lever | Where | Moves |
|---|---|---|
| `DIFF.hp`, `DIFF.atk`, `DIFF.gate[]` | `game-data.js` | Foes and minions together |
| `DIFF.armor[]`, `DIFF.foeAtk[]` | `game-data.js` | Living foes only: fight length and danger per gate |
| `DIFF.xpBase`, `DIFF.xpExp`, `DIFF.farm*` | `game-data.js` | Leveling pace, farming falloff |
| `REC_BASE`, `REC_AT`, `REC_TIER` | `game-data.js` | The advice shown to players (re-measure when the drift test fails) |
| `HEAT` | `game-gate-rules.js` | Hard / Brutal / Nightmare foe and reward multipliers |
| `TW` | `game-data.js` | Tower growth, armor, attack |
| `RIFT_*` | `game-skills-market.js` | Rift depth scaling and drops |
| `TETHER`, `SB_TAKE` | `game-faith-story.js` | How much the front row protects you; Guard's cost |
| `CON_*`, `STR_*`, `INT_*` | `game-player.js` | What each stat point gives |
| `RAISE_*`, `SHATTER_*` | `game-runs.js` | Army growth and loss |
| `SIEGE_*` | `game-phases-town.js` | Siege strength and pay |
| `RIVAL_*` | `game-rival-trials.js` | Rival strength, schedule, stash |
| `ARC_*`, `RECL_K`, `BOOK_K` | `game-rival-arc.js` | The rival's war: chapters, their siege, their gate, the Reckoning |
| `TRIAL_*` | `game-rival-trials.js` | Trial strength, par, hearts |
| `AWAKEN_*`, `TEMPER_*`, `HEAD_*`, `MAUS_*` | `game-phases-town.js`, `game-faith-story.js` | Late gold sinks |
| `COMPOUNDS`, `MARK`, `CORPSE_CONDS` | `game-skills-market.js`, `game-gate-rules.js` | Army depth |
| Capstone and pact constants | `game-progression.js` | Paths and New Game+ |
| `NGP_FOE`, `REC_NGP`, `ASC_*` | `game-data.js`, `game-asc.js` | Foe growth per ascension level (+15%), how far the advice moves with it, and each rule's cost and reward |
| `STIER_K`, `STIER_PAY` | `game-siege2.js` | Siege tier strength (R41: .75/1.65/4.5/5/6) and pay |
| `CR_POW`, `CR_GAP`, `CR_TRAP` | `game-crypt.js` | Crypt raid bands' strength (R41: 1.3), the gap between raids, trap costs |
| `RANK_TIER`, `PG_TW_FLOOR`, `GI_GATES`, `PURGE_TBL` | `game-fights.js` | R39: from which siege tier waves come in ranks, the Tower floor the phase gate starts on, the Grand Inquisitor's gates, the Purge's waves |
| `EXP_*`, `RAID_K`, `RAID_MIN`/`MAX` | `game-exp.js` | Expedition odds per step (cover, types, bonds, curse, press) |
| `SUCC_K`, `SUCC_WAIT`, `SUCC_BEAT` | `game-after.js` | R36: the Successor's strength, arrival and how long it stays |
| `PURSE_VAL`, `PS_*` | `game-purse.js` | R33: what each side currency is worth at the converter, and its exits |
| `SPK_*` | `game-spokes.js` | R34: how the Pit, the crypt, apprentices and nemeses feed each other |
| `ST_*` | `game-story.js` | R35: a minion's story and its feedback |
| `WX_SYS` | `game-wx.js` | R42: what each weather does to each system |
| `DEEDS_SPOKE`, `BOONS2` | `game-pantheon.js` | R43: the gods' deeds in the spokes and their second boons |
| `MK_*`, `DP_*`, `DM_*`, `CUT_*` | `game-marks.js`, `game-deep.js`, `game-dead.js`, `game-cuts.js` | R44-R46 and R37: marks, the deep places, the dead's knowledge, the finished cuts |
| `UNLOCK`, `PACE_BREW_TRO`, `PACE_WS_HELD`, `FM_FORM_AT`, `ABBEY_TOWER` | `game-pacing.js`, `game-data.js`, `game-phyl.js`, `game-abbey.js` | R38: when each system opens |
| `INQ_WORK` | `game-board.js` | R32: the Inquisition's contracts |

### Ascension probe (R10, 2026-11-27)

`node tests/run-balance.js '{"seed":7700,"bots":20,"modes":["market"],"ngp":N,"asc":[...]}'` starts each bot as a fresh save at
ascension level N (no carried unique, titles or bestiary, so it is the hard case). First cycle for reference: 89%.

| Probe | Clears | Tower |
|---|---|---|
| NG+1, no rules, advice not moved | 82% | 78.7 |
| NG+3, no rules, advice not moved | 30% | 48.6 |
| NG+3, `REC_NGP` .2 / .5 / 1 | 74% / 92% / 95% | 76.8 / 78.6 / 74.6 |
| NG+1 (`REC_NGP` .5) | 90% | 78.0 |
| NG+1 + Two Faces, Elite Doors, Crowded Gates | 82% | 79.0 |
| NG+1 + Hungry Ledger, No Retreat, Deep Scars, The Book Hungers | 90% | 78.6 |
| NG+1 + Thin Tether, Kits Plus, Heavy Souls | 89% | 78.1 |
| NG+1 + Cold Town, Black Omens, Iron Market, Blood Price, Wandering Masters | 90% | 78.7 |

`REC_NGP` .5 keeps cycles at the first cycle's clear rate when the bot enters at the advice. The gate rules (Two Faces,
Elite Doors, Crowded Gates) cost about 8 points together; the rest cost under 1 point for the market bot, which uses
no Retry, few potions and little forging, so their rewards roughly pay them back.

## 4.6 How to measure

```sh
node tests/run-balance.js                                   # market, default seed
node tests/run-balance.js '{"seed":9100}'                   # the second seed (always run both: results swing ~±7 points per seed set)
node tests/run-balance.js '{"modes":["market","full"]}'     # both modes
node tests/run-balance.js '{"modes":["full"],"off":["raid"]}'   # what a system is worth
node tests/run-balance.js '{"byLvl":true}'                  # clear rate by hero level (Recommended levels)
node tests/run-balance.js '{"tiers":{"gates":[3,4,5],"heats":[1,2,3],"near":20,"every":3}}'   # tier advice probe
LOTD_HTML=/path/to/tuned/index.html node tests/run-balance.js   # test a tuned copy without committing it
```

- Each mode takes ~70-120 s; the machine has 4 cores, so run seeds and modes in parallel.
- `"stats":[...]`, `"mods":"a"|"b"`, `"mod":"skill:a"`, `"faith"`, `"ult"`, `"heat"` measure builds and choices.
- A mid-line `//` comment silently swallows the code after it on a one-line statement: use `/* */` (the lint catches it).
- Write every new measurement next to the constant it justified, and add the headline numbers to 4.2.
- When a round adds a system, teach the `full` bot to use it and add an `"off"` switch, so its worth can be measured.

## Play logs reviewed (R15)

Each human play log (Records, Export play log) replayed with `node tests/run-balance.js '{"log":"file.json"}'` gets a row.

| Date | Log | Runs | Human / bot clear at matched levels | Notes |
|---|---|---|---|---|
| 2026-11-27 | `tests/fixtures/play-log.json` (a scripted careless player, not a human: strikes only, no skills or gear) | 72 | 14% / 93% | Format check only. It shows what the replay reports: deaths the bot avoided, doors, never-opened tabs |
| R41 (2026-12-04) | open: no human log yet | | | Asked for on 2026-12-04. When one arrives, replay it and fill this row (R41 2.2, steps 3-5) |

## 4.7 Measurement history

The per-round measurements from R1 to R40, as they were written (moved here from 4.2 by R41). The first block was
the 2026-11-26 table; later blocks were appended round by round.

**After the army cap (#66) and R32 (#70)**: the cap of 10 moved the baseline, so R32 was measured against main just
before it (d3a2424). Market 87/87% clears, Tower 78.3/79.2 (identical with and without R32: the market bot never
meets the Board's new rules). Full 90/89% before, 89/89% after; Tower 86.9/85.5 before, 86.9/84.8 after; sieges held
82%/80% before. With the bot taking the Inquisition's North-road contract, sieges fell to 76%/75% (t1 59-64%): the
North road is the hard one at tier 1-2. Without that pick (the bot now ignores the road contract) sieges are 79% on
seed 7700, and with `"off":["inq"]` 80%, so the contracts themselves are within noise. Inquisition contracts: ~12
posted a bot, 52-55% met; dread at day 100 47-49.

**R33, the purse (#71)**, against main after #70 (seeds 7700/9100): market unchanged (87/87%, Tower 78.3/79.2; the
market bot never spends the side currencies). Full 89/89% clears, Tower 84.5/85.8 (86.9/84.8 before), sieges held
81%/81%, gold at day 100 13.5k (target 10-20k). Held at day 100: shards ~15, tokens ~14, essence ~15, spirits ~27, ore
~9 of 10, salt ~3 of 6; spent outside home: shards 54% (lens and Shard temper), tokens all of the new ones (drills,
converter), essence 22% (doors). A first run let the bot buy a Soul at every boss door: essence went to doors in place
of sockets and wisps and the Tower fell 2 floors (83.8/83.9), so the bot now pays at the door only above 20 essence.
Abyssal trophies and Delver pieces do not appear in 100 bot days (the bots reach Tower ~85, and seals go to brewing).

**R34, the spokes touch (#72, #73)**, against main after #71 (full, seeds 7700/9100). With the R34 switch off, seed 7700
gives exactly R33's numbers (Tower 84.5, sieges 269/332). PR A: 88% clears, Tower 85.1, sieges 271/334 (81%), crypt raids
repelled 81%; village bands 1.6 a bot (17 of 40 bots met 2 or more), crypt fields 8.6, apprentices' crypt posts 4.6 and
expeditions 1.2. PR B: 88/88% clears, Tower 84.3/84.1, sieges 79%/80%, crypt 82%/85%; nemeses taken alive 0.4 a bot,
Pit nemesis wins ~1, village allies in the tournament 0.7-1, tournament dread moves 0.5-0.7. All within noise. Finding:
nemeses rarely walk (0.3 steps a bot) and road kills are 0.2 of ~2.5 slain, under the spec's 20-40%, because the bots kill
most nemeses at their gate within days of birth. The challenge mark never fired for the bots (they rarely lose a Pit bout
to a champion with a living nemesis's trait).

**R35, a minion's story (#74)**, against main after #73 (full, seeds 7700/9100). `"off":["story"]` gives exactly R34's
numbers (seed 7700: Tower 84.3, sieges 268/338). On: 88/88% clears, Tower 84.3/83.7, sieges 80%/81%, crypt 81%/84%: within
noise. Name lines by day 100 rose from 4.4 to 5.5/4.8 a bot, because kills now count outside the army's fights (crypt ~32,
Pit ~67 at half, expeditions ~210 a bot, against ~2,450 in gates and ~56 in sieges). The save at day 100 grew from 63 KB to
68 KB (target: under +60 KB). Minions carry ~3 entries each, and ~42 headstones a bot keep a story. Avenging never doubled a
victim's line and no apprentice got a 5+ line minion: the bots' nemeses rarely kill Elders, and the bots give apprentices
fresh raises.

**R36, after the rival (#75)**, against main after #74 (full, seeds 7700/9100, and 7700 with `"off":["succ"]`). Clears
88%/88%, Tower 84.4/83.6, sieges held 81%/81% (off: 88%, 84.3, 80%): within noise. The rival ends around day 82, so the
Successor arrives around day 92 and the bots meet it 0.9 times with 0.2-0.4 challenges (all won) before day 100; nobody
beats it three times inside the window. Days with an active thief after day 70 rise from 12.9 to 21.7/21.9 (target
15-25). All rival challenges won 71%/67% (off 69%). The bots never spare, so the ally hooks, the camp, the hunts and the
turncoat stay at 0; the cache is open while the rival holds bodies but the bot still prefers cursed gates (0 nights).
These are measured by the tests, not the bots.

**R42, every season everywhere (#76)**, against main after #75 (full; seeds 7700/9100, and 7700 with `"off":["weather"]`).
Clears 88%/88%, Tower 82.5/82.5, sieges held 75%/80% (R36: 81%/81%; weather off 79%). Rival challenges 64%/68%. The
7700 dip in sieges is spread over the rules: switching off the scars row gives 79%, the expedition rows 78%, the
corruption and nemesis rows 76%, so it is the seed's noise plus small pulls from each. The round's own rule (no row past
±15%) was then applied to the two rows the spec wrote larger: Long Dark corruption +25% → +15%, rain on scars ±25% → ±15%.
The crypt held 93-95% on fog nights against 78-82% on clear ones (only ~1.4-2 fog raids a bot, so the gap is not
measured well). Constructs healed by lightning 1.2-1.3 times a bot; the Harvest's extra dose 4 times. Garden heat ages and
Planting Day tending stay at 0 (the bot plants no garden and its apprentices rarely tend). These will be re-measured in R41.

**R43, the gods in every house (#77)**, against main after #76 (full; seeds 7700/9100, and 7700 with `"off":["gods2"]`).
Clears 88%/88%, Tower 84.5/82.7, sieges held 78%/79% (off: 88%, 82.5, 78%): within noise. Spoke deeds a bot: Morrow
97-99, Vesh 48-52, Ulm 30, the Choir 31-32, the Profane 3-4 (its deeds are late: nemesis trophies and the Pit's bets).
Rank 5 comes on day 35.5-36.5 (Ulm) to 48.5 (the Choir); with the round off it was 36.3 to 53.1, so the spokes close the
gap from 17 days to 13 (the spec asked for 10; the Choir is the slow god, re-measured in R41).

**R44, the hero's marks (#78)**, against main after #77 (full; seeds 7700/9100, and 7700 with `"off":["marks"]`).
Clears 88%/88%, Tower 83.2/82.2, sieges held 78%/79% (off: 88%, 80.9, 76%): within noise. The bots carry 0.3-0.4 Pit
scars and get 0.7-0.8 runes a bot from the new sources. Nemesis scars are avenged 0 times and corruption names 0-0.1
arch-nemeses, because the bot rarely meets its scar's nemesis again and its corruption stays under the Named band. The
Herald stays at 0 because the bot plants no garden. The tests measure these rules instead.

**R45, the deep places open outward (#79)**, against main after #78 (full; seeds 7700/9100, and 7700 with
`"off":["deep"]`). Clears 88%/88%, Tower 81.7/83.3, sieges held 79%/79% (off: 88%, 83.2, 78%): within noise. Each bot opens
7 fold doors but takes only 1.4-1.6 of them (target 3-8): the bot doesn't steer toward the fold gate, and it only goes
there when it is the gate it would pick anyway. Each bot is paid for 7 sigils (21 research points), hears 0.6-0.8 deep
dives, reaches 2.9 Tower milestones, pays 4.6-4.9 par villages and gets the Hunger's news once (in the measuring runs).
Apprentice climbs counted 0: the bot's apprentices farm and study.

**R46, the dead remember (#80)**, against main after #79 (full; seeds 7700/9100, and 7700 with `"off":["dead"]`).
Clears 89%/88%, Tower 81.6/81.6, sieges held 80%/78% (off: 88%, 81.7, 79%): within noise. Each bot banks 0.6-0.9 spirits
of its own fallen Elders, its falls give 25 kinds' worth of study and 0.7-0.9 boss moves learned, and the death
milestones carve 2 headstones. The bot lays no ancestor to rest (it has no policy for the Memorial; R41 can add one).
The save is 65 KB at day 100, of which the falls' journals are 7 KB after the 40-line trim.

**R37 PR A, finishing the cuts (#81)**, against main after #80 (full; seeds 7700/9100, and 7700 with `"off":["cuts"]`).
Clears 88%/88%, Tower 83.7/82.3, sieges held 83%/78% (off: 89%, 81.6, 80%): within noise. Expeditions hold 87-88% of
93 nights (off: 86% of 87); the kit intel's +3% shows as about 5 more nights held. Each bot sends 0.6-0.8 expeditions
at a difficulty; abbey expeditions stay at 0 because the abbey opens only in the measuring runs. The bot releases no
bodies and buys no second weekly dive (no policy for either; R41 can add them).

**R38, pacing the long game**, against main after #82 (full; seeds 7700/9100, and 7700 with `"off":["pace"]`).
Clears 88%/88%, Tower 81.6/81.4, sieges held 76%/77% (off: 88%, 83.3, 82%). The median first day of each row (40
bots): the Workshop 34-39 (was ~45 with the old Crypt level 2 rule), constructs 35-40, the phylactery 53-55 (off 58),
forms 54-55 (off 88), the crypt 17, the Pit 42, apprentices 64-67. Forms reach stage 2 by day 100 for 32 of 40 bots
(off 11). The bot now wears Riftborn: every bot that reached depth 10 wore a piece for its last dives (deepest 36-38),
and 33-37 of 36-37 keep one on outside the Rift (its inventory trim used to throw them away). Sieges sit 5 points under
the off run: the earlier forms and constructs change no siege rule, so this is the seed spread plus the army the bot
spends on the crypt; R39 retunes the siege tiers anyway. The abbey still opens for no bot by day 100 (the Tower climb
to floor 80 comes after the bot's days). The bot clears a gate on day 1, so salvage, brewing and Hard open that day
for it (3.7-3.8 systems on day 1); days 2-10 open at most 1.3 a day.
New Game+ cycles (20 bots, `"cycles":3`, 60 days each, *Keep writing*): clears 88%, 90%, 91% at ascension 1-3 (cycle 0:
87%), Tower 62.6-63.2 by day 60. Rules picked cheapest first: wandering, then hungry, then ironmarket; every bot carries
a trait. The rewritten gate clears 91%, 91%, 90%, beside 88-91% for the cycle's other gates.

**R39, fights one action can't skip**, against main after #83 (full; seeds 7700/9100, and 7700 with
`"off":["pgate","ranks"]`). `STIER_K` for tiers 3-5 goes from 6/7/8.5 to 4/5/6 and `CR_POW` from 1.7 to 1.2.
Clears 88%/88%, Tower 82.0/80.8, sieges held 80%/79% (off: 88%, 80.8, 79%); by tier t1 72-73%, t2 78-82%, t3 96-100%,
t4 86-89% (13-18 sieges a seed). Crypt raids repelled 86%/90% (off 87%). Each bot sees about 20 phase gates hold (of
~178 second phases); second ranks arrive 4.4-5.6 times and banners save 2-2.3 foes a bot. A siege wave lasts 4.9-5.1
turns (off: 5.0). Probes before it (12 bots): tiers at 3/3.5/4 held t3 100%, at 4/5/6 94%; all sieges 81% at both.
What it shows: the full bot still wins most top fights in the same number of turns with the rules on or off, so the
rules are what let the multipliers come down without the late fights turning trivial, not a new difficulty. Tier 3 at
4x is still easy (96-100%), and `STIER_K` stays above the spec's ~3; R41 takes it from there. Brutal boss rooms
(courts) aren't measured: the full bot plays Normal and Hard. The Pit's bot wins every bout (pre-existing).

**The global balance pass (R31, 2026-12-03)**: the current numbers. Baseline before it, with every round R1-R30 in:
- market: 95/95% clears (E 91, D 96, C 96, B 96-97, A 90-93, S 96-97), Tower 81.5-83.4, Rift 20-21.
- full: 93/93% (E 86-87, D 87-88, C 90-91, B 87-88, A 87-88, S 97-98), Tower 87.
- full side systems: sieges held 94-96% (tiers 3-5 97-100%), rival 78-81%, expeditions 85%, crypt raids repelled 88-90%.

Retune: `DIFF.foeAtk` D/C/B/A, `STIER_K`, `CR_POW` (new), `RIVAL_HP`/`ATK`, then `REC_BASE` re-measured. After it:
- market: 91/92% clears, with E 91-92, D 91, C 85-86, B 88-90, A 85-90 and S 96. Tower 82.1-82.9, Rift 17.7-18.8.
- full: 91/91%, with E 86-87, D 82-84, C 82-86, B 83, A 84-85 and S 97-98. Tower 87.2-87.7. On Normal and Hard alike, 90-91%.
- full side systems: sieges held 86-89% (t1 82-86, t2 86-93, t3 89-91, t4 95-96), rival 70-78%, expeditions 85%
  (91 nights a bot, 78 held), crypt repelled 79-81%.
- Gold at day 100: full ~12k, market ~26k average and ~13k median.
- Off checks on the full bot (seed 7700):
  - `"off":["crypt"]`: sieges 80% and Tower 85.4, so the crypt's posted Reserve is worth about 6 points of sieges and
    2 Tower floors.
  - `"off":["scars"]`: within noise, since banes and boons roughly cancel, as meant.
  - `"off":["pit","crypt","research","scars"]` (20 bots): gates 2-3 points lower.
- Hit-size probe (8 market bots): every hero death in a gate came from a boss move. Hits on the hero average 9% of max HP
  at E, 19% at D, 26% at C and ~48% at B/A. Deaths from 90%+ HP happen only at B and S, a few times. The Soul Tether did
  its job: rooms are now lost to two boss blows, not one.
- Probes that set the numbers:
  - foeAtk x1.15 to x1.6 on every gate (20 bots): B answers fastest (62% at x1.6), C slowest (87% at x1.6), S not at all.
  - `STIER_K` sweeps: tiers 3-5 held 99/98/88% at 3/4.5/6x and 96/87/67% at 4/6.5/9x.
  - `CR_POW` 1.15 and 1.35 gave 86%, and 1.7 gave 80%.
- Read the aggregate with care. The market bot farms S 10 levels over, which is 40% of its runs at 96%, so 91-92% is
  the floor for any tuning that leaves the S farm alone. The per-gate numbers are the ones to tune against.

**After the valley map, PR A (R19, 2026-11-27)**: travel now costs watches, so the numbers moved a little, as meant.
market 95% clears (unchanged), Tower 81 (was 83), Rift 20.8 (was 22.4); the bot walks 2.2 steps a day and spends 3.8%
of its watches on roads. full 92% (was 94), Tower 85 (was 86.5), Rift 24.7, sieges held 88%; 2.8 steps a day and 12.9%
of watches on roads (target 10-15%). Sites: market 10 visits and 30 bodies a bot (9.5% of raises), full 31.5 visits and
119 bodies (14.1% of raises, above the spec's 5-8% because the full bot walks every battlefield after its ~8 sieges;
left as it is: clears went down, not up, and the fields are the siege's harvest). `"off":["map"]` restores the old
numbers.

**After roads and sites, PR B (R19, 2026-11-27)**: market unchanged (95% clears, Tower 81.6, Rift 19.5, 3.7% of
watches on roads; the market bot does not use the new sites). full 92% clears (unchanged), Tower 84.7, Rift 23.8,
sieges held 90%, level 53.9 at day 100; 3 steps a day and 16.8% of watches on roads, a little over the 10-15% target.
Most of that is the bot's own choice: it walks to a choice site every third day, the mine and den every 14 days, and
fights about 3 of its 13 encounters; it knows all 27 nodes by the end. Sites gave 16.4% of raises. Left as it is: clears
and the Tower held, and a player can walk less. `"off":["roads"]` turns the new bot policy off.

**After the villages, PR A (R20, 2026-11-27)**: market unchanged (95% clears, Tower 81.6; the market bot visits no
village). full (friendly policy: at most one favor a week from day 10, only within two steps of where it stands, a
weekly tribute) 91% clears, Tower 84.8, sieges held 91%, Rift 21.3, level 51.7 at day 100; with `"off":["villages"]`
92%, 83.8, 90%, 24.8, 54. A second seed (4242) gave the same shape: Tower 85.6 against 84.6, level 51.7 against 53.6.
The villages cost the bot about 15 gate runs (the walks, 18.8% of watches on roads against 16.7%) and give back a
Tower floor in charms and ore. Standing at day 100: Greyhollow +26, Saint Aldric's +33, Miller's Ford -24 (it lies
far from the gates the bot fights at), a little under the spec's +40 to +60; 6.2 favors a bot. Two bugs found by the
runs: an escort spent two watches (one in the village, one in the fight), which ended days early; it now spends none.

**After raids and allegiance, PR B (R20, 2026-11-27)**: market unchanged (95%, Tower 81.6). The friendly full bot is
unchanged from PR A (it never reaches +60, so no allegiance reward or knight in the runs). The raid probe
(`"villages":"raid"`: a raid a week from day 10 when the army has room) against it: clears 91% / 91%, Tower 82.7 / 84.6,
level 50.5 / 51.6, sieges held 81% / 90% but 9.2 held a bot against 7.5 (more sieges come: the dread sits in Afraid and
Terror), raises 105 / 66, two villages emptied by day 100. First built to the spec (dread +15, a tier harder on each
raid's next siege, two in each mob), the raid bot held 48% of its sieges: an early tier-1 siege bumped to tier 2 was
lost 86% of the time. Now dread +8, one in each mob, and the next siege only comes sooner (once a siege); the tier bump
is behind `VIL_RAID_TIER` (off). The two paths now sit within about 2 points on clears, Tower and level.

**After corruption and the phylactery, PR A (R21, 2026-11-27)**: market 95%, Tower 80.6 (it binds nothing; within
noise of 81.6). Full bot (binds at the first chance, feeds the Hunger from the Reserve, honours the Memorial at 80+,
skips boss raises at 87+) against `"off":["phyl"]`: clears 92% / 91%, Tower 86.1 / 84.6, level 51.8 / 51.6, sieges
held 91% / 90%. Corruption 26.5 on day 50 and 64.3 at day 100 (spec 40-60), 50 first reached on day 71; 31 of 40 bots
bound, on day 68 on average (spec 45-60); Death's Door held 9 blows a bot over 100 days; 1.2 Hungers a bot; 11 of 40
named by day 100. Built to the spec (+0.2 for every Corpse Explosion, Reap and Execute, no cap), every bot hit 100
by day 100, bound on day 53 and held 82% of its sieges against 90%, as the extra foe each wave came from day 34 (the
bots cast hundreds of dark skills a cycle). Dark skills now add at most +0.5 a day (`CORR_DARK_DAY`); measured
sources over 100 days with that cap: dark skills ~43, bosses raised ~22, Eternals ~24, against restraint ~45.

**After the forms, PR B (R21, 2026-11-27)**: the default full bot (Intelligence first) takes the Lich in 18 of 40 games
(one Colossus), on day 78 on average; clears 91%, Tower 86.1, level 51.7, sieges 91%, the same as PR A, and 28
apotheoses a bot. Each form against the same build with `"off":["forms"]`: Blood Lord (a Strength-first mix) 89% /
89% clears, Tower 84.6 / 84.6, sieges 82% / 81%; Bone Colossus (Constitution first) 89% / 90%, Tower 83.9 / 84.2,
sieges 79% / 80%; the Rot lean as Plague Herald 91%, Tower 85.9, sieges 88%; the Will build as Choir Saint 95%, Tower
84.7, sieges 96% (the build, not the form: its corruption and binding come earlier, day 56). All within a point of
their own off runs and of each other on clears, within 2.5 Tower floors (spec: 3 points, 5 floors). The forms come
late (corruption 50 around day 71-79), so they barely move a 100-day bot; their stage 2 and apotheosis are reached by
about 17 of 40. A pure single-stat build (`"stats":["strength"]`) is not a probe: it clears 35-39%, for want of
Intelligence, with or without a form.

**After the Bone Workshop, PR A (R22, 2026-11-27)**: the full bot (seed 9100) builds the Workshop's first two levels
before its other upgrades, keeps the trophies of one gate's kinds until it can sew a vanguard frame, a striker's arms and
a Shield-bearer's head, and builds around a spare boss heart or a Soul core. All 40 build at least one construct, the
first on day 62 (the Crypt L2 arrives around day 50 in the bot; the spec's day 30-40 would need an earlier Crypt), 2.3
built and 1.6 owned at day 100, 0.4 broken. Clears 92% / 91% with `"off":["constructs"]`, Tower 86.6 / 86.1, level
51.8 / 51.7, sieges 89% / 91%: within the noise, as the spec asks (a construct is about a raised minion of its tier).
CONS_GOLD went 2,000 -> 1,000 a tier: at 2,000 the bots held ~3-7k gold at town and built their first construct on
day 79-93.

**After the evolution slots, PR B (R22, 2026-11-28)**: the full bot fills each open slot from the pouch before it sells
trophies (a heart or Soul core for the second core, a vanguard part for the plate, any part for wings and the crown):
7 slots filled a bot, its best construct at stage 3.1 (Ancient) by day 100; no bot reaches Eternal (it needs 28 levels
after the build, day ~62). Clears 92% (91% off), Tower 85.8 (86.1), level 51.9 (51.7), sieges 88% (91%; PR A 89%). The
siege gap is within the spread these runs show from build to build (R21: 88-91%), so nothing was retuned.

**After bloodlines and retirement, PR A (R23, 2026-11-28)**: a sanity check only (balancing waits for R31). The full
bot retires an Elder from the Reserve when the army has outgrown it, or from the army when it sits a whole tier below
the army's middle; it still lets most minions go before Elder (it raises better bodies all game), so lines stay short:
1.7 ancestors a bot (0.7 retired), the longest line 1.3, 0.8 inherited traits. Clears 92% / 92% with `"off":["lines"]`,
Tower 86.1 / 85.8, sieges 89% / 88%. The spec's 2-3% army strength needs players (and a bot) who keep minions to Elder.

**After the grave garden, PR B (R23, 2026-11-28)**: a sanity check only (balancing waits for R31). The full bot plants
its best kept bodies, raises a plot from day 5 (a stage higher), feeds Bone Meal when it has dust to spare and grafts a
Shield-bearer kit on vanguards: 24.9 plants a bot, 17.3 of 370 raises from the garden (about 5%), none left to rot, 1.7
grafted raises. Clears 92% / 92% with `"off":["garden"]`, Tower 86.8 / 86.1, level 51.7 / 51.8, sieges 88% / 89%.

**After apprentices, PR A (R24, 2026-11-29)**: a sanity check only (balancing waits for R31). The full bot pushes the
Library to 2, takes an apprentice when it holds three times the fee, gives them its weakest spare Reserve minions, sets
the walls the day of a siege and otherwise farms the highest old gate it holds at 45% or better (else tends or studies),
and gifts below 40 loyalty. One apprentice a bot, first on day 66, level 29 at day 100; 31 tasks, 21 fights won, 2.8 of
their minions lost, 3.2 first waves held, none left. Clears 92% / 92% with `"off":["appr"]`, Tower 85.7 / 86.8 (the
Library's gold), level 51.8 / 51.7, sieges 89% / 88%. The spec's "three apprentices worth a watch a day" needs Library
4-5, which the bots rarely build.

**After ordination and succession, PR B (R24, 2026-11-29)**: a sanity check only. The full bot ordains on Bone when it
holds three times the fee: 0.3 ordained a bot (their apprentices reach level 30 near day 100), 0.8 Devoted, no blow
taken in a siege, no defection (it gifts below 40 loyalty, and only an Ambitious one under 20 can turn). Bots never
start New Game+, so succession is measured by its test only. Clears 92% (92% off), Tower 85.9 (86.8), level 51.8
(51.7), sieges 89% (88%).

**After seasons and weather, PR A (R25, 2026-11-29)**: a sanity check only. The bots are weather-blind. Market (seed
9100) clears 95% (95% with `"off":["weather"]`), Tower 81.1 (82.6); the largest gate move is D, 97% (93%), inside the
spec's ~5 points and the seed noise; E 90/90, C 94/95, B 95/95, A 92/93, S 97/96. Full clears 92% (92%), Tower 84.2
(85.9), level 52.6 (51.8), sieges 88%; gates within 3 points (E 86/87, D 90/88, C 88/90, B 84/84, A 82/83).

**After festivals and seasonal foes, PR B (R25, 2026-11-29)**: a sanity check only, against PR A's `"off":["weather"]`
numbers. Market clears 95% (95%), Tower 82.6 (82.6), every gate within 2 points (E 91/90, D 95/93, C 95/95, B 96/95,
A 93/93, S 96/96). Full clears 92% (92%), Tower 86.2 (85.9), gates within 2 points (E 86/87, D 87/88, C 90/90, B 85/84,
A 83/83), sieges held 91% (the Pyres week's lower tier). The bots do not call the weather (they are weather-blind).

**After spirits and soulbinding, PR A (R26, 2026-11-29)**: a sanity check only. Market (which banks spirits and essence
but never binds) clears 95% (95% with `"off":["spirits"]`), every gate within 2 points (the spirit roll is skipped when
spirits are off). Full binds the best spirit per slot by kit (boss and pack first) and empowers: 105 spirits a bot, 9.2
sockets bound (5.3 of a boss), 3 worn at the end, 331 essence over 100 days (~3.3 a day; the first build paid a Soul
an essence, ~12 a day, so three Souls now make one), 41 empowering steps. Clears 93% (92%), Tower 87.0 (86.2), level
53.7 (52.7), sieges 94% (91%); the largest gate move is A, 88% (83%): sockets are worth about the spec's 1-2 points.

**After Rift sigils and guardians, PR A (R9)**: gates and the Tower unchanged (market 89/90%, Tower 78.6/77.1; full 90/90%, Tower 87.6/86.6). Guardians cost the Rift ~0.5-1 depth: market 15.8/16.2 (was 16.8/16.6), full 19.4/18.8 (was 20.0/18.7). The full bot then makes 12 dives five depths above its best with three sigils (Thin Veil, Old Wounds, Iron Sky first): 53/55% cleared, ~28-29 shards and 4.4-5 guardians a bot. A first build moved the market bots because the Brass Saint's move reused the id `litany` of the Drowned Abbot's move; a test now checks the ids.

**After Riftborn gear, the weekly dive and Rift events, PR B (R9)**: market unchanged (89/90%, Tower 78.6/77.1, Rift 15.7/16.4: Riftborn drops are rolled from a hash, so nothing else in a dive rolls differently). Full: gates 90/91%, level 60.8/61.4 at day 100, Rift 20.7/21.0 (22.1/20.7 with `"off":["weekly","riftborn"]`), ~13 Riftborn pieces found a bot, the weekly dive 14.3-14.5 times a bot (twice a week) to a best of depth ~38. The weekly dive costs the full bot ~3.5 Tower floors (83.6/84.6; 87.1 with `"off":["weekly"]`), in potions and draughts drunk for no XP: a player's choice, left as it is. Three first builds were cut back: with XP and gold the weekly dive took the full bot to level 95 by day 100 (it now pays only shards and a Riftborn piece); with a watch it cost ~4 levels (it now costs none, and nothing shatters or loses XP in it); every guardian in it left a Riftborn piece (~85 a bot; now only a new weekly best does). **Open**: the bot still prefers its uniques and heartforged pieces to Riftborn ones, even in the Rift (0% worn): its gear score only swaps one in past depth ~40. A probe of their real worth in the Rift is left to a later round.

**After the gods' omens, PR B (R8)**: market unchanged (90%, Tower 77.1, Rift 16.6; a first build moved it because Choir Night's minion bonus read omen() in syncArmy and rolled the day's omen early; it now only peeks). full 90/90%, Tower 87.6/86.6, Rift 20.0/18.7, sieges held 79/82%. Every god 89-92% on gates. The bots call 9-26 omens each over 100 days (Ulm most: Bone Harvest pays in trophies; the Choir least: rank 5 late) and ward Soul Storm 0-2 times; with `"off":["calls"]` (7700) clears 90%, Tower 86.8, Rift 19.5, so calls are worth about a Tower floor and half a Rift depth.

**After the pantheon, PR A (R8)**: market unchanged (90%, Tower 77.1, Rift 16.6). full 90/90%, Tower 86.6/87.4, Rift 20.1/20.9, sieges held 83/81%. Per god (8 bots each, seeds 7700/9100): Morrow 91/91%, Vesh 89/89%, Ulm 90/90%, the Choir 90/90%, the Profane 91/90% (within 2 points); rank 5 on day 33/31 (Morrow), 38/34 (Vesh), 31/32 (Ulm), 37/52 (Choir), 36/40 (Profane); rank 1 on day 14-18 (the Pantheon opens at level 8). DEED_K hon/ulm 1 -> .4 (rank 5 on day ~23), choir 1 -> 3 (~68). Vesh's vow first broke on every Blighted death: the bots' necrotic and witchrot minions broke it ~85 times each and Vesh stayed at rank 0-1; now 3 in one run (VESH_ROT) and the Vesh bot benches rot-spreading minions: 1-3 breaks a bot.

**After the rival's end, chapters 4-5 (R7 PR B)**: market unchanged (89/90%, Tower 78.6/77.1, Rift 16.8/16.6). full
90/90%, Tower 87.8/87.0 (was ~85: the rival's book is worn from day ~70), Rift 20.8/20.2 (was ~15.5), sieges held 80/78%.
The arc ends on day 70-71 in every bot (chapter 4 on day ~65, chapter 5 ~66); their gate cleared 80 of 81 runs; the
Reckoning won 40/58 and 40/62 (69/65%; ARC_DUEL_K x1.25 gave 43%, x1 58%, x.85 73-77%, so x.9; The Last Page's heal
10% -> 6%). Challenges won fell to 46% only because the 40-odd late challenges (day 70-100, nearly all won) no longer
happen once the rival is ended; the rate before day 70 is unchanged. The rival's uniques were first at Tower-floor-30
strength and no bot wore them; now near floors 60-70, all three are worn.

**After the rival's war, chapters 1-3 (R7 PR A)**: market unchanged (89%, Tower 78.6, Rift 16.8). full 90/91%, Tower
84.7/85.4, Rift 15.6/15.4, sieges held 77/80%, rival challenges won 63/65%. Chapter 2 opens on day ~50 (it took ~67 with
three challenges, so two), chapter 3 on day ~60; ~1.2 wagers won a bot (the bot stakes its weakest Reserve body on a
challenge morning); ~3 bodies Reclaimed a bot. The rival's siege was held 93% at a challenge's strength, so its rival
is 25% stronger (ARC_SIEGE_K): 68-85% held (27/40, 34/40), close to the ordinary siege's ~80%.

**After expeditions and Rally (R6)**: market unchanged to the digit (89/90%, Tower 78.6/77.1, Rift 16.8/16.6). full
89/90%, Tower 83.7/85.4, Rift 17.2/15.0, sieges held 81/82%, rival 63/65%, levels 60-61 at day 100. The bot sends ~115
expedition nights a game and holds ~84% of them (target 75-80%; it only sends at 55% or better and covers the steps),
almost all to the day's cursed gate (gold x1.25, two pieces of gear); it presses on at 70% or better and takes two nights
only with no siege within two days. Rally fires ~1,180 times a game and is worth under a point (`"off":["rally"]`: Tower
84.5, Rift 16.3). Expeditions are the Rift's gain: `"off":["exp"]` (plain one-night gate raids, old squad choice) gives
Rift 12.4, so the carried spoils and role-covered squads add ~4 depths without moving gates or the Tower; the cursed pay
was cut from x1.5 and three pieces (Rift 17.0, gold earned +11%) to x1.25 and two. Sieges lose ~2 points because a squad
in the field on a siege night is not on the wall. Left for R9 (the Rift's own retune).

**After the town's dread, daily orders and upkeep (R5 PR B)**: market unchanged (89/90%, Tower 78.6/77.1). full 90/90%,
Tower 84.8/85.3, Rift 11.3, sieges 85/82%, levels 61 at day 100. Daily orders cut the stat points from the day's work from
~95 to ~48 (only Hunts pay one; target 50-60), which costs about a point of clears and 1.5 Tower floors; every order and
an order-less day's work keep the XP, so levels did not move. Upkeep takes ~30k a game; gold held at day 100 ~16.7k. Dread
ends at 41-44 and enters Afraid ~4 times a game. Sieges by band (`"dread"` probe, seed 7700): Calm 82%, Uneasy 85%,
Afraid 80%, Terror 77% at +20% waves and 79% at +15%; all near the 80-87% target.

**After the necropolis grows (R5 PR A)**: market unchanged (89/90%, Tower 78.6/77.1; the market bot does not build).
full 91/91%, Tower 86.6/86.5, Rift 13.6/13.1, sieges 87/83%, rival 67/76%, raids 81/80%. The bot raises ~20 levels of the
new buildings and picks 9-10 specializations a game; `"off":["town2","embalm"]` gives 91%, Tower 86.1, Rift 12.5, so the
town buys about a Rift depth and half a floor at no cost in clears. Gold held at day 100 ~19k (target 10-20k): the new
levels (up to 60k each) take gold that went to headstones before. One finding on the way: a Library roll drew a random
number on every kill even with no Library, which reshuffled the market bots' runs (9100 read 86% from one unlucky bot);
it now rolls only with a Library.

**After brewing, commissions and the black market (R4 PR B)**: market unchanged (89/90% gates, Tower 78.6/77.1:
the market bot does not brew). full 91/91%, Tower 86.9/87.1, Rift 12/11.9, sieges 86/83%, rival 68/75%. The full bot
brews ~160 times a game (~40k gold: an oil for the gate's weakness, incense, a Second Draft and a banner armed, draughts
kept on the belt; ~80 brews carried into runs), fills ~9.5 trophy commissions (+~6.8k gold) and makes 1.4-1.8
black-market trades (it sells its pouch each visit, so it rarely holds 30 deep trophies). With `"off":["brew"]`: 92/92%,
Tower 86.3/85.6, so brewing buys about a Tower floor and costs about a point of gate clears (the gold goes to brews instead
of headstones and the Bone Altar). Lifetime gold ~1.1M; gold held at day 100 ~17.5k (target 10-20k); forging plus
brewing spend ~60k a game against the spec's ~180-280k target, so G10 is narrowed, not closed.

**After heart-forging and the gold soft cap (R4 PR A)**: market 89/90% gates, Tower 78.6/77.1; full 91/91%, Tower
86.9/86.6, Rift 12/11.8, sieges 86/87%, rival 71/72%. A leak was fixed first: the Scribe's Regalia (the abbey's set)
dropped from gate tables, the Tower, master legendaries and Rift records; it now drops only in the abbey, which alone
took market lifetime gold from ~1.73M to ~1.54M (fewer high-value sales). The full bot forges 1.5-1.7 heartforged pieces
a game (~20k gold) from spare hearts. The soft cap moves lifetime gold only ~2% (to ~1.15M in full), far from the spec's
20-25%: most late gold is not the level part (difficulty, curses, bosses, sales). Gold held at day 100 ~20.5k, at the
top of the 10-20k target, but the heart-forging sink is ~20k against a 150-250k target, because the bot holds few spare
hearts; brewing, commissions and the black market (R4 PR B) are the larger sinks still to come.

**After Vane Abbey (R3 PR A)**: the six gates are unchanged (market 90/89%, Tower 78.7/78.2, Rift 15.6/16.5; full
92/92%, Tower 85.2/84.5, Rift 11.2/12.8, sieges 86/84%, rival 74/70%). The abbey opens for no bot inside 100 days: the
bot climbs the Tower only after its days (85 floors on average) and holds the 20 valley pages only near day 100, and no
bot slays all six masters. `ABBEY_TOWER` went 100 -> 90 as the spec says; the page key stays. Players who climb the
Tower as they go reach the deep route around day 90-100 by the same page curve. Tier probe on the abbey (16 bots x 70
days, Normal): 58-90% at Lv28, 80-100% at Lv30, 81-100% at Lv32 (market lowest), so `REC_BASE[6]` = 31 (S is 27);
Hard 53-96% at Lv34, 80-100% at 38-40 (advice 39). At the end of the days (Lv53-62) the bots clear it 99-100% with the
Hunger down in about 3 actions; the 7-10 action target is for Recommended level and could not be measured by the bot
yet.

**After secret-master and warden kits (R2 PR B)**: no retune of the Tower. market 90/89% gates, Tower 78.3/78.4, Rift
22.2/22.5; full 91/91%, Tower 85.8/85.5, Rift 11.3/11.7, sieges 84/86%, rival 71/71%; secret masters slain 88-90% of
meetings (86% before). A duel probe (each cleared gate's boss room at fresh HP, day 50) first showed the Choir Eternal, the
Rootking and the Nameless Sovereign near 0-10% for one seed; the cause was that seed's army (menders and a striker, no
front row, so no Soul Tether), but the flood, regrowth, Crescendo, Decree of Nothing and repeated Edicts were softened
anyway; on seeds 7701 and 9100 every master falls 100% at day 50 (5-11 actions, as before).

**After boss kits for the gate bosses, the rival and the Captain (R2 PR A)**: no retune. market 89/88% gates (S 90 to 88%),
Tower 78.0/77.7, Rift 22.3/22.2; full 91/91%, Tower 85.2/85.5, Rift 12.2/12.1, sieges 85/84%, rival 67/71% (was 71/72).
`"off":["bosskits"]` gives back the R1 numbers exactly (90%, Tower 78.1, Rift 22.9), so the move sets cost about a point
of clears and half a Rift depth. New bot columns (market, 12 bots x 40 days): boss room win rate 90-99% and actions per
won boss room E 5.3, D 7.9, C 8.7, B 4.3, A 5.1, S 8.5, a little over the 4-7 target at D, C and S (the Lock, Burning Ground
and the Edict make the bot spend turns on wards and freezes).

**After foe kits, the Undone and Sweep (R1 PR B)**: before any retune, kits cost the first gates most (market E 92 to 83%,
D 90 to 86%; full E 87 to 81%), Tower 78 to 71-72 and Rift 23 to 18-19. Rat Warren ablation: the Warren Bandit's mana
thief and the Tunnel Rat's pack hunter were each worth 3-4 points of E. Retune: `DIFF.foeAtk` E/D 1.2/.95 to 1.0/.9
(nothing else moved). Then market 90/89% gates (E 89, D 90, C 92, B 91, A 88, S 90), Tower 78.1/78.5, Rift 22.9/23.2;
full 91/91% (E 84, D 85, C 88, B 81, A 84, S 96), Tower 84.6/83.2, Rift 12.1/12.5, sieges 86/84%, rival 71/72%. Turns per
room barely moved (market C 5.3, B 3.4, A 3.7, S 3.0): kits make rooms harder to read, not longer, for a bot that targets
well. `REC_BASE` stands (byLvl and push: D 87% at Lv5, C 78% at 9, B 79-89% at 14-15, A 77-85% at 19, S 86-89% at 26).
The bot's kit policy (target order, no ward into a Sapper, ward before an ambush or surfacing) is worth ~2 points of
clears and ~1 Rift depth (`"off":["kits"]`: 88%, Rift 21.8). Sweep: the market bot sweeps ~105 runs a game (the full bot,
busy elsewhere, under 1); it changes no level, Tower or Rift number (`"off":["sweep"]` 94% clears only because the
swept runs are then fought as easy clears), so it saves clicks without adding power.

**After damage types (R1 PR A)**: profiles, typed affixes and typed lines moved nothing past noise. market 92/93% gates
(main 92/92%), Tower 78.5/78.4, Rift 23-24; full 91/92%, Tower 84-85, Rift 12-13, sieges 85-86%, rival 73-77%. Turns per
room shifted a little where the bots' physical damage meets a profile (Ashen Barrow 5.3 to 5.6, Hollow Cathedral 3.6 to
3.3). The bots ignore types, so this is the floor: types change what a thinking player picks, not what wins. Kits (PR B)
carry the turn-length goal.

**After Command (PR #5)**: B/A/S `foeAtk` 7 / 5.7 / 6.1, `TW` hpG/atkG .07/.048, `RIFT_STEP` .55. market 91/92% gates,
Tower 78, Rift 24; full 91%, Tower 84-86, Rift 12, sieges 84-85%, rival 78-80%. Stat builds even: Will+Con/Str/Int Tower
78/82/81 (B2 mostly closed in the Tower). The table below is the earlier baseline.

After the Soul Tether, one soul per boss, Awakening, the B/A/S retune, Constitution feeding the army, the tier advice
refit and Throne-strength Trials:

| Mode | Gate clears | Tower | Rift | Other |
|---|---|---|---|---|
| market | 91 / 91% (B 82-88% at Lv16, A 68-80% at 19, S 80-85% at 27) | 80 / 81 | 31 / 31 | raises answered ~20% of attempts |
| full | 90-91% | 88 | 13 | sieges 86%, rival 79%, raids ~77%, awakening ~7 ranks, ~10 Trial hearts a bot, ~60k gold on awakening |
| builds (market, 7700) | Will+Con 94%, Will+Str 94%, Will+Int 95% | 78 / 87 / 87 | 19 / 40 / 37 | Constitution trails in the endless modes |

Gold at day 100 (before Awakening and headstones): ~33-39k average held, ~1.1M lifetime in `full`.
