# R37. Finish the cuts: the "Not built" lines

**Phase** 6 (connect and polish; no new systems). **Closes** G45, the rest of G44. **Size** L, two PRs.
**Pillars served**: all of them a little. A half-built feature a player can see costs more trust than one never promised.

## 1. The problem

Rounds R1-R30 each listed what they didn't build in their As-built section. Some cuts were right: the feature didn't fit
what the round actually built. Others left a visible gap: a Codex line, a spec promise, a currency or a title that
points at nothing. This round goes through every line and decides **build**, **replace** or **drop for good** (and
removes any trace of a dropped one from the Codex and tips).

## 2. The list

Grouped by decision. "Where" is the round whose As-built section lists it.

### 2.1 Build (visible gaps, small, existing systems)

| Item | Where | What to build |
|---|---|---|
| Expedition kit intel and difficulty targets | R6 | the War Room shows the target's two common kits and their answers; targets at any cleared difficulty with its pay |
| Vane Abbey as an expedition target | R6 | 3 nights, Vellum Scraps, a Regalia chance |
| Fold Sense (Riftborn power) | R9 | the guardian's first move shown two turns ahead |
| Weekly dive's extra attempt | R9 | one more try a week for 5 shards |
| Boss-heart core's signature | R22 | a construct with a boss heart core uses that boss's signature move at 30% once a fight |
| Releasing a body for a spirit | R26 | a button on the raise card |
| Apprentice honoring at the Memorial | R24 | the daily honor also gives each apprentice XP |
| Scars on the hero sprite and the bestiary link | R28 | marks on the sprite by scar kind; each scar links to its source's bestiary page |
| Weather tint and particles | R25 | the stage and the map tinted by season and weather; rain, snow, fog particles (R17's reduced-effects switch covers them) |
| Act I "second reading" lines | R3 | one added sentence for each act I passage in the Quiet Valley |
| The rival speaking in *The last entry* | R3 | now that R7 has shipped (with R36's spared ally and Successor) |
| Crypt editing by drag | R29 | drag a Reserve minion onto a post (buttons stay) |

### 2.2 Replace (the original idea doesn't fit; something smaller does the same job)

| Item | Where | Replacement |
|---|---|---|
| Ashfall wind (another gate's foes in a room) | R25 | *Ash Haze*: the Ashen Barrow's fire profile on every foe for the day (no per-gate stats needed) |
| Long Dark's extra night watch | R25 | the Long Dark's last watch of each day is a night watch: ambush doors are twice as common, and so are the bodies they leave |
| Evolution-mark carry | R10 | carry a mark *choice*: the first Elder of that role may take both marks |
| Chain's unique-power reward | R13 | *Paid in Full* also unlocks a cosmetic (R16) |
| Profane's extra witch-hunter | R8 | already covered by dread: drop, and fix the Codex line |
| "Unheld walls below Bell Tower 3" | R14 | drop: the guard rule covers it; fix the Codex line |

### 2.3 Drop for good (and clean their traces)

Year length slider (R15, no year), "keep planting" (R23, one press already), Pit "out for the day" (R27), presets beyond
the last sigil set (R9), the Pit's heartforged line on its own (moved to R33's tournament purse).

## 3. Process

For each item: check the Codex, tips, titles and spec for references; build or replace; update the round's As-built
section ("built in R37") so the spec stays the record.

## 4. Tests

One test per built item in the group of the system it belongs to; a **Codex lint** test that fails if a Codex page names
a constant, title or feature id that doesn't exist (catches future cuts).

## 5. Bot and balance

The bot learns: expedition targets by difficulty, Fold Sense equips, boss cores, release when the lantern has room and
the body is weak. Numbers within noise of R31 except expeditions (more targets: measure held % stays 75-85%).

## 6. PR split

- **PR A**: section 2.1 rows 1-7 (systems).
- **PR B**: 2.1 rows 8-12 (presentation, story), 2.2, 2.3 and the Codex lint.
