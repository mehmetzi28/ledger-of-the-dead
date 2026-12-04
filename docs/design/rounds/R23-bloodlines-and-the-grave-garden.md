# R23. Bloodlines and the grave garden

**Priority** P4 (new system). **Size** L. **Needs** R5 (the Embalmery and its Grave Garden spec become this round's
base); R12's kill counts feed lineage.
**Pillars served**: 2 (every death is a resource: the fallen strengthen the next), 1 (the army is the character, across
generations), 7 (a long game).

## 1. Why

When an Eternal falls it goes to the Memorial and gives a small army-wide HP bonus through headstones. Nothing of *what
it was* carries on. Raising the same kind again starts from nothing. Bloodlines make a fallen minion's line continue,
and the grave garden makes raising a slow craft as well as a dice roll.

## 2. Bloodlines

- Every foe kind (the 42 gate kinds, Tower kinds, hexers) has a **bloodline** record.
- When a minion of Elder stage or above falls (shatters) or is retired (section 4), it adds an **ancestor** to its kind's
  line: its name, its highest trait, its mark, its kill count.
- Every new minion of that kind raised later inherits from its line:

| Ancestors in the line | Inheritance |
|---|---|
| 1 | +3% stats |
| 2 | +6% stats; 25% chance to rise with one ancestor's trait instead of a random one |
| 3 | +9%; 50% trait chance |
| 5 | +12%; the trait is guaranteed; rises one level higher |
| 8 (cap) | +15%; also inherits a mark at Elder without choosing |

- The line is per kind, so a player who loved their Crypt Warden's Gravekeepers builds a dynasty of them.
- The bestiary page of a kind shows its line (the ancestors' names and traits).

## 3. Retirement

A living minion of Elder or above can be **retired** in town (the Charnel Yard, R5): it leaves the army for good, goes to
the Memorial with full honors (a headstone at no cost), and joins its line as an ancestor counting double. This gives a
reason to let an outgrown minion go with meaning instead of letting it sit in the Reserve.

## 4. The grave garden

The Embalmery (R5) gains a garden: **plant** a body (kept from a run) in a plot; it grows for days and is raised later,
stronger.

| Days planted | Raised as |
|---|---|
| 1-2 | as the body was (no change), raise +10% |
| 3-4 | one level higher per day; raise +20% |
| 5-7 | **one stage higher** (a Greater from a fresh body), raise +30% |
| 8+ | over-ripe: the body rots (Rotten condition) unless frozen by Vesh's boon (R8) |

- Plots: 2 at Embalmery L1, +1 per level (6 at L5).
- **Fertilizers** (R4 brewing): *Bone Meal* (bone dust: +1 level), *Grave Salt* (keeps the body from rotting a day),
  *Blood Soil* (a mender's trophies: the body rises with a mender trait), *Moonlit Water* (Pale Tide omen days: +stage).
- Seasons (R25): spring grows a day faster; winter a day slower.

## 5. Grafting

At the garden, a planted body can be **grafted** with a trophy of another kind (one per body): it rises with that kind's
kit trait (R1) as a second trait. The first cross-kind minions: a Rat-Warren body grafted with a Shield-bearer trophy
rises guarding.

## 6. Connections

The Memorial (ancestors), the bestiary (lines on pages), traits and compounds (inherited traits feed compounds in
fusion), the Embalmery and brewing (garden and fertilizers), seasons and omens (growth), R12 kill counts (an ancestor's
kills shown), the Choir god (R8: its rank 5 sings for ancestors too).

## 7. Numbers

- Lines should add ~2-3% to the late army's strength for the `full` bot (it retires Elders it outgrows).
- Garden raises: 5-10% of a late game's raises; the stage jump is the attraction for players who can't raise Greater
  bodies yet.
- `"off":["lines","garden"]` each about a point.

## 8. Save

`S.lines = {kind: [{name, trait, mark, kills, day, dbl}]}` (cap 8 per kind), `S.garden = [{body, day, fert:[], graft}]`.

## 9. UI, Turkish, Codex, titles

The garden as plots with growth bars and fertilizer slots; the line on each bestiary page and on the raise card ("Line of
Ash: 3 ancestors, +9%"). ~110 strings. Codex: Bloodlines, Retirement, The grave garden, Grafting. Titles (5): *Dynasty*
(a line of 8), *Green Thumb* (raise 20 garden bodies), *Over-Ripe* (let one rot), *Honorable Discharge* (retire 10),
*Strange Fruit* (raise 10 grafted bodies).

## 10. Tests

`114-lines-garden`: ancestors join on fall and retirement (double); inheritance by count; garden growth by days; rot past
8; fertilizers; grafting; seasons modify growth.

## 11. Bot policy

Retire Elders that leave the top army; plant the best boss or elite body each run; graft a Shield-bearer trophy on
vanguard bodies.

## 12. Risks

- **Lines snowball one kind**: +15% cap; the line helps raising, not fusion stacking.
- **Too many town chores**: the garden auto-replants the last choice if the player wants ("keep planting").

## As built

### PR A: bloodlines and retirement
- **Lines** (`src/game-lines.js`, `S.lines={kind:[{n,d,st,t?,mk?,kl?,dbl?}]}`): `lineAdd` from `memorialize` for an Elder or
  older minion (not thralls, constructs or the knight): its name, its latest trait (the one evolution gave it; the spec's
  "highest" has no ranking to read), its first mark, its kills. The line holds 8 counted ancestors; past that the oldest
  single goes first.
- **Inheritance** (`lineRise` in `tryRaise`, so every raise path): `m.lin` = the line's count at the raise; `lineK` in
  extraMul (+3/6/9/9/12/12/12/15% for 1-8); a 25% (2), 50% (3-4) or sure (5+) chance to replace the first trait with an
  ancestor's; a level more from 5 (never past the hero's level + 2); `lineMark` in checkEvolve gives the Elder mark from
  an ancestor at 8. A raise event names the line.
- **Retirement** (`retire`, the Charnel Yard's card, two presses): Elder or older, not locked or on the wall; the
  ancestor counts twice, the Memorial entry gets `ret` and a free headstone (`hs` 1).
- **UI**: the line on the bestiary row and the raise card ("Line of Tunnel Rat: 3 ancestors, +9%"), the Yard's retire
  list (with what the line would become), the Codex's Bloodlines and Retirement sections on the Kits page with every
  line you hold, the tip. Turkish.
- **Titles**: *Dynasty*, *Honorable Discharge* (244 in all).
- **Bots**: see 04-balance; `"off":["lines"]`.
- **Tests**: `tests/groups/98-lines.js` (4 tests); 1012 in all.

### PR B: the grave garden and grafting
- **Plots** (`src/game-garden.js`, `S.garden=[{c,d,f:{meal,salt,blood,moon},g?,rot?}]`): 1 + the Embalmery's level (2 at
  level 1, 6 at 5). `plant` moves a kept body from the Embalmery into a free plot, in town.
- **Growth** (`gGrowth`, by days since planting): 1-2 days as it was (+10% to raise), 3-4 a level a day past 2 (+20%),
  5-7 a stage higher and two levels (+30%), from 8 over-ripe: it rises Rotten (`cd:'rot'`). Grave Salt adds a day before
  rot (up to three); Vesh's Ice House stops rot altogether. `gardenDawn` announces an over-ripe plot once.
- **Fertilizers** (`fertilize`): Bone Meal (50 bone dust: a level), Grave Salt (one salt), Blood Soil (3 mender trophies:
  it rises Warded), Moonlit Water (free, only on a Pale Tide: a stage more, never past Elder from the plot).
- **Grafting** (`graft`): 3 trophies of another kind with a kit; the minion rises with `m.graft` and that kit as an echo
  at 60% (`graftV`/`graftKits` in echoV/echoKits), once a plot.
- **Raising** (`gardenRaise`, like the Embalmery's raise: `tryRaise` in town with the plot's raise bonus; `gardenRise`
  gives the stage with a rolled trait a stage, the ward and the graft). The plot empties whatever the roll.
- **Not built** (dropped in R37): the spec's "keep planting" auto-replant (planting is one press a body already).
- **UI**: the garden on the Embalmery card (plots with days, growth, chance, fertilizer and graft buttons, a Plant
  button on each kept body), the Codex's Grave garden and Grafting sections, the tip. Turkish.
- **Titles**: *Green Thumb*, *Over-Ripe*, *Strange Fruit* (247 in all).
- **Bots**: see 04-balance; `"off":["garden"]`.
- **Tests**: `tests/groups/98-garden.js` (4 tests); 1016 in all.
