# R38. Pacing the long game: when each system arrives, and New Game+ played

**Phase** 6 (connect and polish; no new systems). **Closes** G47. **Size** L, two PRs.
**Pillars served**: 7 (a long game with a destination), 4.
**Depends on**: R32 (the dawn page shows "New:" lines) and R33-R37 (their systems need unlock rows). This is the round
that sets *when* everything happens.

## 1. The problem, measured

Each system decides on its own when it opens. The conditions are scattered over the modules:

| System | Opens when (code) | Day the bots reach it (R18-R31 notes) |
|---|---|---|
| Town | 2 distinct clears (`OPEN_AT.town`) | ~5 |
| Faith | 3 clears and `FAITH_LV` (`OPEN_AT.faith`) | ~11-13 |
| Tower | 3 clears and `TW.unlock` (`OPEN_AT.tower`) | ~11-13 |
| Orders | a building stands (`ordersOn`: `builtLevels() > 0`) | ~5 |
| Sieges | `SIEGE_BUILT` building levels (`siegeOpen`) | ~11-13 |
| The rival | `RIVAL_AT` (4) distinct clears | ~8 |
| Workbench (salvage, enchant) | level 6 or any bone dust (`workOpen`) | day 1 |
| The Pit | Charnel Yard at `PIT_YARD` (2), or a rival win | ~25 |
| Apprentices | the Library at level 2 (`apprCap`) | ~30 |
| The crypt | the Crypt building at level 1 (`cryptOpen`) | ~30 |
| Bone Workshop | the Crypt at level 2 (`BUILD.workshop.open`) | **~50** |
| First construct | the Workshop and 6 trophies of a kind | **~62** |
| The Rift | gate 5 cleared and level `RIFT_LV` (40) | ~45 |
| Phylactery | level `PHYL_LV` (30) and corruption `PHYL_AT` (25) | **~68** |
| Hero forms | bound, and corruption `FM_FORM_AT` (50); stage 2 at 75, apotheosis at 100 | **~71-79**; stage 2 and apotheosis for ~17 of 40 bots |
| Vane Abbey | the deep key (Throne, Tower `ABBEY_TOWER` 90, `ABBEY_PAGES` 20) or the secret key | rarely by day 100 |
| Riftborn gear | drops in the Rift; the bot never wears it | never |
| New Game+ | an ending at day 100+ | **no bot has ever played a cycle** |

The systems that make the late game feel different (forms, constructs, the abbey and ascension) are the least played.
The first day is the opposite: about 15 tips, and the workbench and brewing open at once.

There is also no shared table. A player can't see what is coming, and a designer can't see two systems landing on the
same day.

## 2. The unlock map

### 2.1 `UNLOCK`, one table

`game-data.js` gains `UNLOCK = [{id, name, cond(), hint, phase}]`, one row per system (about 45). Each row's `cond`
**is** the system's open check. The modules call `unlocked('pit')` in place of their own `pitOpen` body, and the old
names stay as aliases. `S.unlk = {id: day}` records the first day each row was true, from a check run at every dawn and
every town render.

### 2.2 Three rules

1. **Days 1-10, the core** (gates, raising, roles, orders, the town). At most **one new system a day**, counting the
   system itself and not only its tip. The workbench and brewing open on the first gear that wants them: the first
   salvageable drop for the workbench, the first trophy set of 4 for brewing. They no longer open on day 1.
2. **Days 10-40, the web** (faith, Tower, sieges, dread, villages, map sites, expeditions, apprentices, the Pit). At
   most two a day.
3. **Days 40-70, the late kit** (Workshop, phylactery, forms, the Rift, the crypt, research). Each is pulled early enough
   to get **30+ days of play** before day 100.

### 2.3 Changes (starting values; the bot measures them)

| System | Today | Target day | Lever | Why it works |
|---|---|---|---|---|
| Workbench | level 6 or any dust | first salvage-worthy drop (~day 2) | `workOpen` | one less day-1 system |
| Brewing | day 1 (no gate today) | first trophy set of 4 (~day 3) | a new `brewOpen` | |
| Bone Workshop | Crypt L2 (~50) | ~35 | opens at Crypt L1 + 3 crypt raids repelled | the crypt itself teaches what the Workshop is for (works rooms) |
| First construct | ~62 | ~40 | the first construct's parts at half (3 trophies of a kind) | |
| Phylactery | level 30 + corruption 25 (~68) | ~50 | raising an elite adds `CORR_ELITE` (+1); the threshold stays | corruption rises with play the player is already doing |
| Forms | corruption 50 / 75 / 100 (~75) | ~60 | `FM_FORM_AT` 40, `FM_FORM_S2` 65, `FM_FORM_S3` 90 | stage 2 and apotheosis inside the first 100 days for most players who take the path |
| Abbey | Tower 90 + Throne + 20 pages | ~90 for a full bot | `ABBEY_TOWER` 80 (R3 foresaw this lever) | the deep route becomes reachable for a full bot |
| Riftborn | never worn by bots | worn when better | a bot policy: compare a Riftborn piece at `RB_OUT` (30%, 45% with R33's *Shard Lenses*) with the piece it would replace | it is a bot fix, not a game change |

### 2.4 "The road ahead"

The Codex gets a page built from `UNLOCK`: every system, opened (with its day from `S.unlk`) or not (with its `hint`:
"The Bone Workshop opens when your crypt has held three raids"). The page has no spoilers beyond the next step of each
row. A row whose condition is more than two steps away shows "Later".

## 3. New Game+, played

### 3.1 The bot's cycle mode

The existing `"ngp":N` option starts a **fresh** save at ascension level N (no carries, no titles, no bestiary). It is the
hard case, and it stays. A new option plays **real** cycles:

```
node tests/run-balance.js '{"cycles":3,"modes":["full"],"bots":20}'
```

- Cycle 0: the normal 100-day game.
- Then the bot takes an ending (default *Keep writing*; `"ending":"close"` takes *Close the book*, the Quiet Valley).
- It picks ascension rules by the R10 policy: the cheapest measured rules first (`ASC_COST`, from 04-balance's probe
  table), as many as the ending allows (`ascPicks`).
- It picks carries: its best unique, then the best trait (`carryOpts` scored by the bot's own minion score).
- It plays the next cycle for 60 days (`"cycleDays":60`), and repeats.

### 3.2 Report per cycle

| Column | What |
|---|---|
| clears (per gate) | at the bot's level and at the Recommended level (`ngpRec`) |
| Tower best | |
| deaths | hero falls per 100 runs |
| rules picked | ids and how often |
| rewrite | the rewritten gate's clear rate vs the same gate unrewritten |
| carries | which kinds |

### 3.3 Targets (from R10)

- Each cycle is on the gate curve at its Recommended level (~80-85% market).
- Each rule's reward is worth within ~5% of a no-rule cycle (the probe in 04-balance said the gate rules cost ~8 points
  together and the rest under 1; this checks them in played cycles).
- The rewritten gate is within 5 points of its normal self.
- The Quiet Valley (*Close the book*) is gentler: at or above cycle 0's clear rate.

## 4. The first hour, again

With the unlock map in place, re-run R18's instrumented first 12 days (the `firstHour` probe in the balance tool):

| Day | Systems opened (target) | Tips (target) |
|---|---|---|
| 1 | gates, raising, roles | ≤ 2 |
| 2 | workbench (first drop) | ≤ 2 |
| 3 | brewing (first set) | ≤ 2 |
| 4-10 | town, orders, Reserve, Yard, rival, bounties: one a day | ≤ 2 a day |

Also checked: the first gate clear by day 2 for the new-player bot (`"newbie":1`: no skills on day 1, takes the first
door).

## 5. Save

`S.unlk = {id: day}`: first-seen days, for the Records and the road ahead. It is filled on load for systems already open
(with the load's day, marked `~`). There is no conversion. Old saves where a system was open under the old rule stay open
(`cond` ORs in "already used": for example a Workshop already built).

## 6. Code plan

| File | Change |
|---|---|
| `game-data.js` | `UNLOCK`, `unlocked(id)`, `unlkDawn()` |
| each module's `*Open` | becomes `unlocked('id')` with its old body moved into the row's `cond` |
| `game-phyl.js` | `CORR_ELITE`, forms thresholds |
| `game-abbey.js` | `ABBEY_TOWER` 80 |
| `game-workshop.js` | the open condition; first construct discount |
| `ui-codex.js` | *The road ahead* page |
| `tests/balance-test.js` | `cycles`, `cycleDays`, `ending`, the R10 rule policy, the carry policy, the Riftborn policy, the `firstHour` probe |

## 7. Tests (`tests/groups/98-pacing.js`)

1. Every system with an open check has an `UNLOCK` row, and every row's `cond` is the one its module uses (the test
   calls both on 20 fixture states).
2. In the scripted first 10 days, no two systems open the same day.
3. `S.unlk` records first days and survives a save.
4. Old saves keep every system they had open.
5. The NG+ cycle mode runs two short cycles (20 days each) without error, and it picks rules and carries.
6. *The road ahead* lists every row, with no hint more than one step ahead.

## 8. Bot and balance

| Number | Target |
|---|---|
| market and full gates | within noise of R31 |
| full Tower and sieges | re-measured; forms and constructs arrive earlier, so expect +1-2 floors and a point of sieges. Tune the forms' numbers (`FM_*`), not the gates |
| First-seen day per system (median of 40 full bots) | the targets in 2.3 within ±5 days |
| Forms stage 2 by day 100 | 25+ of 40 bots (from ~17) |
| Abbey opened by day 100 (full) | 10+ of 40 |
| Riftborn worn (full, day 100) | at least one piece for bots that reached depth 10 |
| NG+ cycles 1-3 | on the gate curve at `ngpRec` (3.3) |

## 9. Acceptance

- [ ] `UNLOCK` has every system, and *The road ahead* shows it.
- [ ] The first-hour probe meets section 4's table.
- [ ] The late kit's median first day is at or before day 60 for every row.
- [ ] A 3-cycle bot report exists in 04-balance.

## 10. PR split

- **PR A**: the unlock map, the earlier late kit, the Riftborn bot policy, the first-hour re-run, `98-pacing` 1-4 and 6.
- **PR B**: the NG+ cycle mode, cycle measurements, ascension tuning from them, the abbey key, test 5.

## As built (#83)

One PR (A and B together).

- **The map.** `src/game-pacing.js`: `UNLOCK`, 25 rows in three phases (core, web, late), each with its `cond`, its
  `hint` and the row it waits on (`pre`). The modules keep their own open checks (`townOpen`, `pitOpen`...), and each
  row calls them, so the table can't drift from the game; `unlocked(id)` reads a row. 25 rows, not 45: villages, map
  sites, dread and research open with the rows they belong to.
- **First days.** `S.unlk` keeps the first day of each row, recorded at dawn and on the way home from a run, never on a
  render. A save with no record is seeded quietly; after that a newly open row gets a "New:" line pointing to the Codex.
  There is no `~` mark for seeded days.
- **The road ahead**, the Codex's second page: open rows with their day, the next step of the others, and "Later" for
  a row whose own step is still closed.
- **Levers.** The workbench opens on a clear with gear or bone dust in hand (or level 6); brewing on 4 trophies of one
  kind (`PACE_BREW_TRO`); the Bone Workshop at Crypt level 1 once the crypt has held 2 raids (`PACE_WS_HELD`; the spec
  said 3, which measured day 43-45); the first construct's parts take half the trophies; a raised elite adds 1
  corruption (`CORR_ELITE`); forms at 40/65/90; `ABBEY_TOWER` 80. `"off":["pace"]` puts the old rules back.
- **Not met: one system a day on day 1.** The bot clears its first gate on day 1 with gear in hand, so salvage, brewing
  and Hard open that day for it. A rule that held Hard to day 2 broke too many day-1 fixtures to be worth it.
- **Not met: the abbey for 10 of 40 bots.** The bot climbs the Tower after its days, so floor 80 comes too late; R41.
- **Bot.** Riftborn pieces are valued by depth in the Rift and at `RB_OUT` outside it, and the inventory trim keeps
  them. The cycles mode (`"cycles"`, `"cycleDays"`, `"ending"`) plays real New Game+ cycles: the ending, the cheapest
  measured rules first, a carried trait. Test 5 (two short cycles) is the bot's cycle mode, not a unit test. The bot
  also takes `"js"`, a tuning line run in the game before the bots start.
- Numbers in 04-balance. Tests: `tests/groups/98-pacing.js` (6), 1193 in all.
