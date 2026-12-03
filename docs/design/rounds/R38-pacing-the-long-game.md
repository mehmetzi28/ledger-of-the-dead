# R38. Pacing the long game: when each system arrives, and New Game+ played

**Phase** 6 (connect and polish; no new systems). **Closes** G47. **Size** L, two PRs.
**Pillars served**: 7 (a long game with a destination), 4.

## 1. The problem

Forty systems have to fit into a 100-day game and the cycles after it. Measured in the bots (R18-R31 notes):

| Moment | Today | Problem |
|---|---|---|
| Day 1 | ~15 tips, the Forge, workbench and brewing open | a heavy first day (R18 limited system tips to one a day, but the systems themselves still open) |
| Day 5 | town, bounties, Yard, Reserve | fine |
| Day 11-13 | faith, Tower, orders, sieges, dread | fine |
| Day ~50 | Crypt L2, so the Workshop | late |
| Day ~62 | first construct | late |
| Day ~68 | phylactery bound | late |
| Day ~71-79 | hero forms (corruption 50) | arrive with 20-30 days left; stage 2 and apotheosis for ~17 of 40 bots |
| Day 100 | most bots end | the abbey opens in-sim only when forced; Riftborn never worn; New Game+ never started |
| NG+ | never played by any bot | ascension (13 rules, rewrites, carries) and the endings' cycles are unmeasured |

So the systems that make the late game different (forms, constructs, the abbey, ascension) are the least played.

## 2. An unlock map

Write the unlock moment of every system into one table (`UNLOCK` in data, shown in the Codex as "The road ahead") and
tune it to three rules:

1. **Days 1-10: the core** (gates, raising, roles, orders, the town). At most one new system a day, counting the
   system itself, not only its tip. The Forge, workbench and brewing open on the first gear that wants them
   (first salvage, first trophy set of 4), not day 1.
2. **Days 10-40: the web** (faith, Tower, sieges, dread, villages, map sites, expeditions, apprentices).
3. **Days 40-70: the late kit** (Workshop, phylactery, forms, the Rift, the Pit, the crypt, research), each pulled
   earlier than today so each has 30+ days of play.

Changes to reach it (starting values, measure):

| System | Today | Target | Lever |
|---|---|---|---|
| Workshop | Crypt L2 (~day 50) | ~day 35 | opens at Crypt L1 + 3 clears |
| Phylactery | level 30 and corruption 25 (~day 68) | ~day 50 | corruption sources from R21 count raises of elites (+1) |
| Forms | corruption 50 (~day 75) | ~day 60 | 40 instead of 50, stage 2 at 65, apotheosis at 90 |
| Abbey | Throne + Tower 100 + 20 pages, or six masters | reachable by ~day 90 for a full bot | the deep route's Tower key at 80 (`ABBEY_TOWER`, as R3 foresaw) |
| Riftborn | never worn by bots | worn when better | a bot policy: compare Riftborn with its Tower power at 30% (45% after R33) |

## 3. New Game+ played

- The balance bot gains an **NG+ mode** (`"ngp":1..3`): it plays a 100-day game, takes an ending (default *Keep writing*),
  picks rules by the policy R10 describes (cheapest measured first), and plays the next cycle for 60 days.
- Report per cycle: clears, Tower, deaths, rules picked, rewrite gate's clear rate, carries.
- Targets (from R10): each cycle at its Recommended level on the gate curve (~80-85% market); each rule's reward within
  ~5% of a no-rule cycle; the rewritten gate within 5 points of its normal self.
- The Quiet Valley (*Close the book*) checked separately: gentler, so at or above cycle one.

## 4. The first hour, again

With the unlock map in place, re-run R18's instrumented first 12 days. Target: no day with more than one new system and
two tips; the first gate clear by day 2 for a new player bot.

## 5. Save

`S.unlk = {sys:day}` (first-seen days, for the Records and the Codex "road ahead"). No conversion.

## 6. Tests

`pacing`: every system has an `UNLOCK` row; no two systems open the same day in the scripted first 10 days; NG+ bot
mode runs two cycles without error (a short fixture).

## 7. Bot and balance

The NG+ mode is the main new measurement. After the unlock changes: market and full gates within noise; full bot Tower
and sieges re-measured (forms and constructs earlier will lift them a little: tune the forms' numbers, not the gates).

## 8. PR split

- **PR A**: the unlock map, the earlier late kit, Riftborn bot policy, first-hour re-run.
- **PR B**: the NG+ bot mode, cycle measurements, ascension tuning from them, the abbey key.
