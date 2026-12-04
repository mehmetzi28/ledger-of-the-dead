# R25. Seasons and weather

**Priority** P4 (new system). **Size** L. **Needs** nothing hard; R8 (omens and gods), R19 (map), R23 (garden) all take
hooks.
**Pillars served**: 3 (read the fight: the day's weather is a rule), 7 (a long game with a rhythm), 4 (plan around it).

## 1. Why

The calendar is 100 days of the same valley. Omens (25% of days) are the only daily variation, and they are rare and
unconnected to time. Seasons give the year a shape (the game's 100 days become a year), and weather gives every day a
small readable rule, so planning a day means reading the sky.

## 2. Seasons

The 100-day year has four seasons of 25 days: **Thaw** (spring), **High Sun** (summer), **Harvest** (autumn), **Long
Dark** (winter). Each sets the weather table, a festival of the living, and seasonal rules.

| Season | Rules | Seasonal foes | Festival (day 13) |
|---|---|---|---|
| **Thaw** | bodies keep a day longer; the garden grows faster (R23); floods close the river ford (R19) | Mud-born variants in E and D (resist physical) | *Planting Day*: villages (R20) offer double standing for favors |
| **High Sun** | the first room each day is bright: undead -5% damage (Blood Lord form worse, R21); long days: +1 step of travel per watch | Sun-scorched (fire) variants in C and A | *Midsummer Pyres*: the Inquisition's siege that week is a tier lower but pays half |
| **Harvest** | trophies drop +15%; bodies rot a day sooner; Ulm's deeds +50% (R8) | Scarecrow-thing (a new rare elite in every gate) | *The Reaping*: a free raise of a village body if standing +30 |
| **Long Dark** | each day has an extra night watch at -10% foe sight (ambushes more likely for both sides); frost +10%; mountain roads closed | Frost-wight variants in B and S | *Night of Names*: the Memorial's honor gives a week-long bonus |

NG+ cycles keep the calendar; a year past 100 days (custom year length, R15) wraps seasons.

## 3. Weather

Each day rolls weather from the season's table (shown at dawn, forecast a day ahead by the Bell Tower or a god):

| Weather | Rule | Seasons (weight) |
|---|---|---|
| **Clear** | none | all (high) |
| **Rain** | fire -15%, rot +10%; the river ford closed | Thaw, Harvest |
| **Fog** | door sight -1; foes' intents are hidden for their first turn; ambusher kits +50% | Thaw, Harvest, Long Dark |
| **Heat** | burns last a turn longer; mana regen -10% | High Sun |
| **Storm** | every third turn lightning strikes a random unit (either side) for 10% max HP | High Sun, Harvest |
| **Snow** | frost +15%, travel steps +1 on long roads; freezes last a turn longer | Long Dark |
| **Blood rain** (rare) | crits +10% both sides; raise chance +5 | any (low) |
| **Ashfall wind** (rare) | the Ashen Barrow's foes appear in other gates' rooms | any (low) |

Weather and omens stack; a god's omen call (R8) can't change the weather, but Vesh's rank 5 can call snow and Morrow's
clear skies (one each a week).

## 4. Connections

| System | Link |
|---|---|
| Damage types (R1) | weather shifts types day to day: plan oils (R4) for rain or snow |
| Map (R19) | roads and the ford open and close; snow slows travel |
| Garden and bodies (R23, R5) | growth and rot by season |
| Villages (R20) | festivals; seasonal favors (harvest help, snow clearing) |
| Gods (R8) | each god likes a season (+25% deeds) |
| Sieges | fog sieges: the attackers' first wave is hidden; snow sieges: the Bell Tower's oil freezes (no fire defense) |
| Story | four seasonal passages a year; the first snow passage |
| Presentation (R17) | the stage and map tinted by season; weather particles |

## 5. Numbers

- No weather should move a gate's clear rate more than ~5 points for the `market` bot.
- Seasonal foes: variants on the same stat curve, with a different resist.
- Bot gains from planning around weather (oils, gate choice): ~1 point over a weather-blind bot (`"weather":"blind"`
  probe), so reading the sky is worth it but not mandatory.

## 6. Save

`S.season` derived from the day (no save); `S.wx = {today, tomorrow}`; festival flags in `S.fest = {day: true}`.

## 7. UI, Turkish, Codex, titles

A season banner and weather icon on the day bar; the forecast on the day-end card; the map and stage tinted. ~120 strings.
Codex: Seasons, Weather, Festivals. Titles (5): *Four Seasons* (a full year), *Stormcaller* (win 20 fights in storms),
*Snowbound*, *Night of Names*, *Blood Rain* (raise 10 bodies under it).

## 8. Tests

`116-seasons`: seasons by day and wrap; each weather's rule; forecasts; festivals once a season; seasonal foes appear in
their gates; hooks (ford, garden, oils).

## 9. Bot policy

Brew the oil that weather favors; prefer gates whose foes the weather weakens; `"off":["weather"]`.

## 10. Risks

- **Randomness that frustrates**: weather is shown a day ahead and small; harsh days are rare.
- **Too many daily modifiers** (omen + weather + curse): the day bar shows all three with one-line rules; the Codex has a
  "today" page.

## As built

### PR A: seasons and weather
- **Seasons** (`src/game-wx.js`): 25 days each from day 1, wrapping after day 100 (a custom year length is not read).
  Thaw: kept bodies a day longer (`embDays`), the garden a day ahead from its first day (`gGrowth`; rot keeps its own
  count). High Sun: your dead deal 5% less in the day's first room (the first run of the day, `S.sunD`), and a watch
  walks 4 steps (`mapStep`). Harvest: trophies drop 15% more often, kept bodies spoil a day sooner, Ulm's deeds x1.5.
  Long Dark: frost 10% stronger, walks of 3 steps or more take one more.
- **Weather**: one a day from the season's weights (Blood rain rare everywhere), drawn with `dayHash(day, ngp, S.wxs)`:
  no dice in play, the same sky on a reload, another save another sky. Clear, Rain, Fog, Heat, Storm, Snow, Blood rain
  with the spec's rules, except: the Ford *site* closes in rain (roads never close: the map has no path-finding around a
  closed road), Fog hides intents for every non-boss foe's first turn and the Ambusher's bonus gains half (30% to 45%),
  Snow lengthens the Hoarfrost Lance's freeze, a Storm never takes the last HP. **Ashfall wind** was left out (no
  gate is named the Ashen Barrow now, and pulling another gate's foes in needs per-gate stats).
- **Not built**: the Long Dark's extra night watch (a 26th watch a season is a large economy change: kept for R31's pass; dropped in R37, R42 gave the Long Dark its night).
- **Forecast**: tomorrow's weather with the Bell Tower or any god, on the day bar's tooltip and the dawn notice.
- **UI**: the season and weather chip on the day bar (coloured by weather), the dawn line, the fog intent, the Codex's
  Seasons and Weather sections on the damage types page, the tip. Turkish.
- **Titles**: *Four Seasons*, *Stormcaller* (20 fights won in storms), *Snowbound* (10 gates cleared in snow), *Blood
  Rain* (10 raises) (256 in all).
- **Tests**: `tests/groups/98-wx.js` (4 tests); the runner turns the weather off for every other test. 1028 in all.

### PR B: festivals, seasonal foes, the gods' seasons
- **Festivals** on day 13 of every season, on the day bar and the dawn notice: Planting Day (favors done that day give
  double standing), Midsummer Pyres (a siege in the festival's week, days 13-19, is a tier lower and pays half), The
  Reaping (at dawn the first village at +30 or better sends a Farmhand body to the Embalmery, if there is one and it
  has room), the Night of Names (an honor at the Memorial that day keeps the army Remembered for 7 days).
- **Seasonal foes** (`wxVariants`, gate runs only, the dice rolled only in their season and gates): Mud-born (E, D;
  Thaw; +25% physical resistance), Sun-scorched (C, A; High Sun; fire), Frost-wights (B, S; Long Dark; frost), one in
  five foes; in the Harvest a room in eight holds a Scarecrow-thing (an elite with 1.6x HP and 1.3x attack, weak to
  fire). Variants are the same foes renamed with a resistance, so their bodies, trophies and kits are their kind's.
- **The gods' seasons**: +25% deeds in the god's season (Morrow: Thaw, the Choir: High Sun, Ulm: Harvest at +50%,
  Vesh: Long Dark; the Profane none). At rank 5 Vesh calls snow and Morrow clear skies for tomorrow, once a week, from
  the Pantheon (`S.wxCall`; it overrides the day's draw).
- **Sieges**: snow freezes the Oil cauldron; fog already hides each wave's first turn. Fog sieges' "first wave hidden"
  is that rule.
- **Story**: four seasonal passages, each at its season's first dawn.
- **Not built**: the stage and map tint and weather particles (presentation; the day bar colours the weather), a
  weather-reading bot policy (the bots are weather-blind; the spec's ~1 point probe waits for R31). The tint and particles: built in R37 (PR B).
- **Titles**: *Night of Names* (257 in all).
- **Tests**: 3 more in `tests/groups/98-wx.js`; 1031 in all.
