# R42. Every season, everywhere: the weather reaches the newest systems

**Phase** 6 (connect and polish; no new systems). **Closes** G51. **Size** L.
**Pillars served**: 5 (a living valley), 3 (read the day), 4.
**Depends on**: R32 (the dawn page and the week strip show the day's rules), R34 (nemeses on the map).

## 1. The problem, measured

R25 gave the game four seasons of 25 days (`SEASONS`: Thaw, High Sun, Harvest, Long Dark), a weather a day from each
season's table (`WX_TABLE`: clear, rain, fog, heat, storm, snow, blood rain), four festivals on day 13 of each season
(`FEST_DAY`) and a favorite season for each god (`WX_GOD` +25% deeds). The weather touches combat (damage types,
intents, crits), walking, bodies, the garden, villages, sieges and the gods.

The pair count (R42's audit, below) shows `game-wx.js` shares **no names in either direction** with 21 of the 30 other
player systems. Among them:

> abbey, appr, asc, brew, collection, crypt, dread, exp, forge, lines, lost, nemesis, phyl, pit, research, rift,
> rival-arc, roads, scars, spirit, workshop

So the Pit fights in the same sun every day, a crypt raid on a foggy night plays like one on a clear night, and the
Long Dark doesn't thin the veil for spirits. A season changes the gates but not the late systems.

**Audit method** (added to R32's appendix as a second table): for each pair of the 31 player systems, count the
top-level names each module uses from the other. A pair with 0 both ways never touches. On main at #68: **335 of 465
pairs** never touch.

## 2. Design rules

1. A season is a **mood for 25 days**: one small rule per system, the same all season.
2. A weather is a **rule for one day**: it reuses the weather's existing meaning (fog hides, storm strikes, snow slows,
   rain floods, heat burns, blood rain raises the stakes).
3. Every rule shows on the dawn page and the week strip (R32), and in the Codex's season and weather tables.
4. No rule is bigger than ±15%, and none is a pure loss: each season gives one system something and costs another
   something.

## 3. Seasons in every system

| Season | System | Rule | Hook |
|---|---|---|---|
| **Thaw** | nemeses (R34) | they wake hungry: in the season's first week each nemesis walks **two** steps, not one | `nemWalk` |
| Thaw | the crypt | robbers dig through soft ground: raids come a day sooner (`CR_GAP` -1), and traps cost 20% less to set | `crGap`, `crTrapWhy` |
| Thaw | research | spring cleaning at the Library: the first study watch each day pays +1 RP | `rsGain('study')` |
| **High Sun** | the Pit | the tournament draws crowds: High Sun tournaments pay +50% tokens and gold (`TOUR_TOK`, `TOUR_GOLD`) | `tourAfter` |
| High Sun | expeditions | long days: a squad's approach step is 5% likelier, but its haul spoils (dug bodies -1 day kept) | `warOdds`, `expSpoils` |
| High Sun | spirits | the veil is thick: the spirit chance on a failed raise is 10 points lower | `spiritCh` |
| **Harvest** | the Workshop | parts are plenty: sewing a part from trophies takes one fewer (`CONS_TROPHIES` 6 → 5) | `consWhy` |
| Harvest | brewing | every brew made with a trophy counts it for Ulm (exists) and also yields one more dose a week | `brewMake` |
| Harvest | the Rift | folds are ripe: Riftborn drops (`RB_DROP` 5%) are 6% from depth 10 | `rbDrop` |
| **Long Dark** | spirits | the veil is thin: the spirit chance is 10 points higher, and the lantern holds one more | `spiritCh`, `lanternCap` |
| Long Dark | research | long nights by candle: study pays +1 RP | `rsGain('study')` |
| Long Dark | corruption (R21) | the dark is close: dark acts (`CORR_DARK`) add 25% more corruption, and a day without raising takes 1 more off | `corrAdd`, `corrDawn` |
| Long Dark | the Pit | the Pit moves under the town: no weather in bouts all season | `pitSim` |

## 4. Weather in every system

| Weather | System | Rule | Hook |
|---|---|---|---|
| **Fog** | the crypt | a raid on a foggy night: the band can't see the traps (traps deal +25%), and the posts don't see the band coming (rooms without initiative lose their first turn, R39) | `crSim` |
| Fog | nemeses | a nemesis on the road can't be seen on the map (its mark is a "?" for the day) | `ui-map.js` |
| Fog | expeditions | approach +5%, haul -5% (sneaking in, carrying less out) | `warOdds` |
| **Storm** | the Pit | lightning strikes a random fighter every third turn for 10% of its max HP (the gate rule, `WX_STORM_EVERY`), never a killing blow | `pitSim` |
| Storm | the Workshop | a construct struck by lightning in any fight heals 10% instead of taking damage (iron draws the charge) | `wxStorm` → `consK` |
| Storm | the Rift | the folds crackle: the dive's first room shows its sigil's next room too | `riftRoom` |
| **Snow** | the crypt | tracks in the snow: tonight's raid is shown on the week strip (as with the Bell Tower at 2) | `weekHTML` |
| Snow | expeditions | +1 night for every squad sent today, at the same pay per night | `expStart` |
| Snow | nemeses | a nemesis doesn't walk on a snow day (it waits out the cold) | `nemWalk` |
| **Rain** | the crypt | the Flooded vault floods higher: intruders lose a second turn there | `crSim` |
| Rain | scars (R28) | old wounds ache: scar banes +25% for the day, boons too | `scarK` |
| **Heat** | the garden | over-ripe comes a day sooner, and the next plot to ripen ripens a day sooner | `gardenDawn` |
| Heat | the Pit | bouts last at most 20 turns (`PIT_TURNS` 30), and the bout ends on HP | `pitSim` |
| **Blood rain** | corruption | every corruption gain is doubled for the day; every Long Dark restraint is doubled too | `corrAdd` |
| Blood rain | nemeses | a nemesis met today has +1 level, and its body rises at +15 | `nemMeet` |
| Blood rain | bloodlines (R23) | a minion raised today inherits one more step of its line (capped at `LINE_CAP`) | `lineN` at raise |

## 5. Festivals reach further

| Festival | Today | Added |
|---|---|---|
| Planting Day (Thaw) | favors count double | the Temple heals scars at half price; apprentices gain +5 loyalty if they spend the day tending the garden |
| Midsummer Pyres (High Sun) | a siege in the week comes a tier lower and pays half | the Pit's tournament round on the festival day pays a rune (R44) |
| The Reaping (Harvest) | a farmhand's body from a friendly village | the Workshop accepts the farmhand as a frame of its gate's tier |
| Night of Names (Long Dark) | honoring keeps the army Remembered a week | each bloodline adds the newest headstone of its kind as an ancestor, once (R46) |

## 6. Code plan

Hook names marked in the tables are the call sites as they exist today where they exist (`crSim`, `pitSim`, `spiritCh`,
`lanternCap`, `rbDrop`, `gardenDawn`, `corrAdd`, `tourAfter`, `warOdds`, `consWhy`); the others are working names the PR
replaces with the real call site.

One helper, `wxRule(sys)`, returns the season's and the weather's rule object for a system (or `null` when the weather
is off). Every hook reads it, so `"off":["weather"]` turns all of this off with the rest of R25.

| File | Change |
|---|---|
| `game-wx.js` | `WX_SYS` table (sections 3-5 as data), `wxRule(sys)`, Codex rows |
| `game-crypt.js`, `game-pit.js`, `game-exp.js`, `game-nemesis.js`, `game-spirit.js`, `game-research.js`, `game-phyl.js`, `game-workshop.js`, `game-rift.js`, `game-scars.js`, `game-garden.js`, `game-lines.js` | one `wxRule` read each, at the hook named |
| `ui-panels.js` | the dawn page's "Today" line lists the day's rules for systems the player has opened |

## 7. Save

Nothing new: the season and weather are drawn from the day and `S.wxs`.

## 8. Tests (`tests/groups/98-wx-reach.js`)

1. Every row of `WX_SYS` changes its hook on its season or weather and never outside it.
2. `"off":["weather"]` leaves every hook at today's value.
3. Each system named has at least one season rule and one weather rule (the table is complete).
4. The dawn page lists only rules for systems the player has opened.

## 9. Bot and balance

The rules apply by themselves. Two bot changes: it sends no expedition on a snow day unless it can afford the longer
absence, and it fights the Pit bout before a storm only if its odds are 70%+. Measure:

| Number | Target |
|---|---|
| Gates, Tower, sieges | within noise of R31 |
| Crypt repelled, by weather | fog nights within 5 points of clear nights (both sides gain) |
| Pit win rate in storms | within 5 points of clear days |
| Spirits banked per bot | Long Dark +20-40% over High Sun |
| Pair count | wx touches 12+ more systems |

## 10. Acceptance

- [ ] `game-wx.js` shares names with crypt, pit, exp, nemesis, spirit, research, phyl, workshop, rift, scars, lines,
  brew and appr (13 systems that share none today).
- [ ] Every day's rules show on the dawn page.
- [ ] Bots within noise.

## As built (#76)

- `WX_SYS` is a list of 30 rows (`{s|w|f, sys, k, t}`) in `game-wx.js`; `wxRule(sys)` merges the rows that apply today and
  `wxK(sys,key,default)` reads one value. Every hook is one `wxK` call, so `"off":["weather"]` restores every hook.
- Built as specified, with these changes: High Sun's "haul spoils" is a 3% haul penalty (dug bodies have no keep-day on
  an expedition); heat ages every garden plot a day at dawn (ripens and rots a day sooner, kept in the save as the plot's
  day); fog's "posts lose their first turn" applies outside vaults until R39 adds initiative; rain's flooded vault takes
  the intruders' first turn; the Harvest's extra dose is the week's first brew (`S.wxb` is the week).
- **Not built**: Storm in the Rift (a sigil's next room shown), Midsummer's rune (needs R44), the Reaping's farmhand as a
  Workshop frame, and the Night of Names' ancestor (needs R46). The bots' two changes (no snow-day expedition, Pit odds in
  storms) were not needed: snow adds a paid night, and the Pit bot doesn't see the weather.
- The dawn page shows "Today's sky" with each rule for a system you have opened; the Codex's Seasons page lists all rows.
- Tests: `tests/groups/98-wx-reach.js` (10). Bots: an extra "weather reach (R42)" line (crypt held on fog vs clear nights).
