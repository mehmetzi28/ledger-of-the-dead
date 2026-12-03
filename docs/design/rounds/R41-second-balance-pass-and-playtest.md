# R41. The second balance pass, with a human playtest

**Phase** 6 (connect and polish; the last round of the phase). **Closes** G50, B6, and re-checks every band in
04-balance. **Size** L.
**Pillars served**: the project rule that balance is measured, never guessed.

## 1. Why a second pass

R31 tuned the game once every system existed. Phase 6 then changes what touches what (R33's currency exits, R34's links,
R35's line feedback), when things arrive (R38), and how top fights work (R39). Each Phase 6 round keeps its own sanity
check, but R31's targets must be re-measured on the finished web, as Mehmet asked for R31: balance once, at the end.

## 2. The human playtest

The play log (R15) and the bot replay exist; no human log has ever been reviewed (B6).

1. Mehmet plays a game locally (no publishing: the built `index.html` opened from disk), with the play log on, for as many
   days as he likes, ideally past day 30.
2. He exports the log from the Records ("Export play log") and drops the file in the project.
3. `node tests/run-balance.js '{"log":"play-log.json"}'` compares his choices and results with the bot at the same
   levels and seeds.
4. Read: where he died and what killed him, which systems he never opened, time per run, where his clear rate differs
   from the bot's by more than 10 points.
5. Record the review in 04-balance (a row in the log table) and turn findings into tuning or catalogue items.

The round can start without a log, and a log that arrives later reopens the review.

## 3. The pass

Measure first (40 bots, seeds 7700 and 9100, market and full, plus R38's NG+ mode), then tune against the bands:

| Band | Target |
|---|---|
| Per-gate market clears at the Recommended level | ~80-85% (E to A; S is farmed over level and read separately) |
| full vs market per gate on Normal | 1-3 points above |
| Tower market / full | ~78 / ~85-90 at day 100 |
| Sieges held | 80-87% (each tier 75-95%) |
| The Purge | 70-80% |
| Crypt raids repelled | 80-85% |
| Rival (and Successor) challenges | 65-75% |
| Expedition nights held | 75-80% |
| Each system `"off"` | ~1 point or a few floors |
| NG+ cycles 1-3 | on the gate curve at their Recommended level |
| Gold held at day 100 | 10-20k; every currency under ~2 weeks of its sinks |

Then re-measure `REC_BASE` and the tier advice (the drift test).

## 4. Deliverables

04-balance 4.2 rewritten as a clean current table (the per-round history moves to an appendix), 4.4 problems refreshed,
the levers table updated with every lever added in R1-R40.

## 5. Tests

The drift test and every balance-bound test updated; no new behavior.

## 6. Risks

- **No log arrives**: the pass runs on bots as R31 did. The log row stays open.
- **The playtest disagrees with the bots**: the human's data wins where the difference is about difficulty felt, and
  the bot's numbers win where they're about rates (the human plays one game, the bots play eighty).
