# R41. The second balance pass, with a human playtest

**Phase** 6 (connect and polish; the last round of the phase). **Closes** G50, B6, and re-checks every band in
04-balance. **Size** L.
**Pillars served**: the project rule that balance is measured, never guessed.
**Depends on**: every other Phase 6 round. Mehmet asked for R31 to be one pass at the end, and this round follows the
same rule for Phase 6: it runs last.

## 1. Why a second pass

R31 tuned the game once every system existed. Phase 6 then changes:

- **what touches what**: R33's currency exits, R34's links, R35's line feedback, R36's Successor;
- **when things arrive**: R38's unlock map, with forms, constructs and the phylactery earlier;
- **how top fights work**: R39's ranks, phase gates and crypt initiative, which bring `STIER_K` and `CR_POW` down.

Each Phase 6 round keeps its own sanity check ("within noise of R31"), but sanity checks don't catch drift that adds up
across rounds. R31's targets must be measured again on the finished web.

## 2. The human playtest

### 2.1 Why

The play log (R15) and the bot replay exist, but **no human log has ever been reviewed** (B6). The only row in 04-balance's
log table is a scripted careless player used to check the format.

### 2.2 How (Mehmet's part is steps 1-2)

1. **Play** a game locally with the play log on. Nothing is published: open the built `index.html` from disk. Play for
   as many days as you like, ideally past day 30 so the town, sieges and the Tower are in.
2. **Export** the log from the Records ("Export play log") and drop the file in the project (Library or chat).
3. **Replay**: `node tests/run-balance.js '{"log":"play-log.json"}'` compares the human's choices and results with the
   bot at the same levels and seeds (the replay tool, `tests/replay-log.js`).
4. **Read** the report for:
   - where the human died and what killed them (boss move, kit, one-shot or attrition);
   - which systems they never opened (from `S.unlk`, R38, and the log's tab events);
   - time per run and per day (the log's timestamps);
   - every gate where the human's clear rate differs from the bot's by more than 10 points at the same level;
   - doors they took and skipped, compared with the bot's;
   - the first day each system was opened, compared with R38's targets.
5. **Record** the review as a row in 04-balance's log table and turn each finding into a tuning change or a catalogue
   item.

The round can start without a log. A log that arrives later reopens the review, and the row stays open until then.

### 2.3 When the human and the bots disagree

| The difference is about | Who wins | Why |
|---|---|---|
| difficulty felt (a gate felt unfair, a boss move felt unreadable, a screen was confusing) | the human | the bots can't feel |
| rates (clear %, held %, gold) | the bots | one human game vs 80 bot games |
| a system never opened | the human | the bots open everything by script |
| time per day | the human | the bots don't read text |

## 3. The pass

### 3.1 Measure first

Run the full matrix before changing anything. Each line runs on both seeds (7700 and 9100), with 40 bots unless noted:

| Run | Command |
|---|---|
| market | `node tests/run-balance.js '{"modes":["market"]}'` (+ `"seed":9100`) |
| full | `'{"modes":["full"]}'` |
| full on Normal | `'{"modes":["full"],"heat":0}'` |
| by level | `'{"byLvl":true}'` (the Recommended-level curve) |
| tier advice | `'{"tiers":{"gates":[3,4,5],"heats":[1,2,3],"near":20,"every":3}}'` |
| each system off | `'{"modes":["full"],"off":["X"]}'` for each switch (20 bots) |
| cycles | `'{"cycles":3,"modes":["full"],"bots":20}'` (R38) |
| no skills | `'{"skills":false}'` |
| stat builds | `'{"stats":[...]}'` for each build |

Each mode takes ~70-120 s and the machine has 4 cores, so the matrix runs in parallel batches. The full matrix is a long
run: it goes wherever project memory says long runs go.

### 3.2 The bands

| Band | Target | Last measured (R31) |
|---|---|---|
| Per-gate market clears at the Recommended level | ~80-85% (E to A; S is farmed over level and read separately) | E 91-92, D 91, C 85-86, B 88-90, A 85-90, S 96 |
| full vs market per gate on Normal | 1-3 points above | 90-91% on Normal and Hard alike |
| Tower market / full | ~78 / ~85-90 at day 100 | 82.1-82.9 / 87.2-87.7 |
| Sieges held | 80-87% (each tier 75-95%) | 86-89% (t1 82-86, t2 86-93, t3 89-91, t4 95-96) |
| The Purge | 70-80% | (R14: 100%; R39 retunes it) |
| Crypt raids repelled | 80-85% | 79-81% |
| Rival (and Successor) challenges | 65-75% | 70-78% |
| Expedition nights held | 75-80% | 85% |
| Each system `"off"` | ~1 point or a few floors | crypt ~6 points of sieges and 2 floors; scars within noise |
| NG+ cycles 1-3 | on the gate curve at their Recommended level | never measured in played cycles |
| Gold held at day 100 | 10-20k; every currency under ~2 weeks of its sinks | full ~12k, market ~26k average / ~13k median |
| No-skill bot | clearly below the skill bot | |
| Stat builds | within ~4 points of each other on gates | |
| First-seen days (R38) | each within ±5 days of its target | |

### 3.3 Tune

Tune in this order, so earlier changes don't undo later ones:

1. Gates (`DIFF.foeAtk`, per gate), since everything else is built on them.
2. Top fights (`STIER_K`, `CR_POW`, the Purge), using the R39 rules.
3. The rival and Successor (`RIVAL_HP`/`ATK`, `SUCC_K`).
4. Expeditions (`warOdds` constants).
5. The economy (gold income curve, R33's sink rates, the converter).
6. NG+ (`REC_NGP`, `NGP_FOE`, rule costs).
7. Then re-measure `REC_BASE` and the tier advice (the drift test, `REC_DRIFT` 2 levels).

Each change is written next to its constant with the measurement that justified it, in R31's comment style.

## 4. Deliverables

- **04-balance 4.2** rewritten as one clean current table (the measurements in 3.2's shape). The per-round history moves
  to an appendix, *4.7 Measurement history*.
- **4.4 Known problems** refreshed: B1-B6 closed or re-stated, and new problems found by the pass.
- **4.5 Levers** updated with every lever added in R1-R40 (about 30 rows today; R32-R40 add `SPOKE_WEEK`, `SUCC_K`,
  `PURSE_VAL`, `UNLOCK` thresholds, `FM_FORM_*`, `ABBEY_TOWER`, `STIER_K`, `CR_POW` and others).
- **The play log row**, or "open: no log yet".
- **03-connections 3.5**: the final connection count (target: every game module read by 3+).

## 5. Tests

The drift test and every balance-bound test updated to the new constants. No new behavior.

## 6. Acceptance

- [ ] Every band in 3.2 is met on both seeds, or listed in 4.4 with a reason.
- [ ] The drift test passes.
- [ ] 04-balance 4.2, 4.4 and 4.5 are current.
- [ ] The log row exists (filled or open).

## 7. Risks

- **No log arrives**: the pass runs on bots, as R31 did, and the log row stays open.
- **The playtest disagrees with the bots**: section 2.3 decides who wins.
- **Phase 6 moved more than expected**: if a band is more than 10 points off, the round that moved it is reopened
  instead of covering it with a multiplier here (lesson 3: rules over bigger numbers).

## As built (#87)

- **Measured first** (both seeds, 40 bots): market, full, full on Normal, by level, the tier probe, no skills and NG+
  cycles; then 21 `"off"` switches and three stat builds (20 bots, seed 7700). The table is 04-balance 4.2; the old
  per-round notes moved to 4.7.
- **Tuned four numbers**: `STIER_K` t1 .85->.75 and t3 4->4.5 (sieges 79-80% -> 82%, tier 1 72-73% -> 78-81%, tier 3
  96-100% -> 90-98%); `CR_POW` 1.2->1.3 (crypt 86/90% -> 84-86%); `DIFF.foeAtk` A 8->7 (market A 78/70% -> 84/78%), with
  `REC_AT` following and `REC_BASE` re-measured at Lv20. The drift tests pass.
- **Not met, listed in 4.4**: expeditions 84-87% (B9: two probes moved how often the bot sends, not the rate, so they
  were left out), the full Tower 83 (B10), the B gate's Brutal and Nightmare advice 3-4 levels low (B11), the abbey (B12)
  and the Purge (B13) unmeasured within 100 days.
- **The playtest**: no log yet; the row in 04-balance is open, and Mehmet was asked for one on 2026-12-04.
- **03-connections**: 55 modules; every system read by 3+ except the Phase 6 link modules; 312 of 465 pairs at zero
  (335 before Phase 6).
- Tests: 1208, unchanged (the drift test follows `REC_AT`).
