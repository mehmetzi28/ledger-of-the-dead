# R5. The necropolis grows: town expansion and the town's dread

**Priority** P1. **Closes** G6, G12, G13, G15, B7. **Size** XL, two PRs. **Needs** R4 helps (the Apothecary brews R4's
recipes, upkeep joins R4's sinks); works without it.
**Pillars served**: 1 (the army is the character), 4 (choices with a cost), 7 (a long game).

## 1. The problem

- The town is four buildings (Crypt, Forge, Ossuary, Altar) of three levels each (`BUILD_MAX` 3, costs 1.5k / 5k+30 dust
  / 14k+90 dust). A bot finishes it by about day 30, and then the Town tab is a place to sell.
- The Reserve (`RESERVE_BASE` 6, +2 per Crypt level) is storage: benched minions do nothing.
- The daily quest is a free stat point a day (~100 over a game) that asks for no choice.
- The living (sieges) react only to buildings built, never to what the player does.

## 2. Buildings

Ten buildings. The four existing ones go to **five levels**; six new ones arrive with the town's growth. Levels 3 and 5
each offer a **specialization** (pick one of two, final for this cycle; NG+ resets buildings as today).

Costs per level, shared by all buildings (gold, bone dust): **1.5k / 5k+30 / 14k+90 / 30k+180 / 60k+300**.
`step:1` buildings stay one step cheaper. Levels 4-5 need the Throne of Ash cleared (late sinks, see R4).

### 2.1 Existing buildings, extended

| Building | L1-3 (as today) | L4 | L5 | Spec at 3 (pick one) | Spec at 5 (pick one) |
|---|---|---|---|---|---|
| **Crypt** | +1 army slot and cap, +2 Reserve | +1 slot | +1 slot, +4 Reserve | *Ossuary Halls* +4 Reserve / *War Crypt* minions +5% HP | *Catacombs*: Reserve minions fight in sieges / *Throne Crypt*: +1 more slot |
| **Forge** | -15% reforge/enchant cost | -15% | -15% and heart-forging (R4) -20% | *Smithy* masterwork chance +10% / *Bonewright* enchants cost no gold | *Great Forge* heartforged 3rd line from any boss / *Tempering Pit* temper goes one step past "best" |
| **Ossuary** | +3% raise chance | +3% | +3% | *Charnel Rites* elites raise +10% / *Soul Well* +1 Soul per gate run | *Grave Lord's Seat* bosses raise +10% / *Deep Ossuary* corpse conditions give +5% more |
| **Altar** | +5% mana, Bone Altar -12% | same | same | *Blood Altar* skills cost 5% less / *Bone Altar* empower +1 step | *Black Altar* ultimate charges 15% faster / *Grave Altar* +1 ult charge after a boss |

### 2.2 New buildings

| Building | Opens | Per level (1-5) | Spec at 3 | Spec at 5 |
|---|---|---|---|---|
| **Charnel Yard** | town open | Reserve minions gain XP each dawn: 4% of a level per level (L5: 20% a day), never past the army's highest level -2 | *Drill Yard*: one Reserve minion a day gains a trait reroll / *Bone Pits*: Reserve minions evolve when they cross a stage | *Yard of Heroes*: Reserve minions may earn marks / *Grave Market*: sell a Reserve minion for gold by tier |
| **Library** | 3rd clear | bestiary study +20% per level; L2 unlocks stat respec (cost below); L3 research projects | *Scriptorium*: lore pages give a small stat each / *Archive*: Codex numbers for kits shown at Known | *Forbidden Stacks*: one extra skill rank / *Grand Archive*: Ledgered bestiary pages give +2% damage vs that kind (cap 20%) |
| **Embalmery** | 4th clear | keep **one body** per run out of the gate (L1), raise it in town later at +5% chance per level; bodies keep 3 days (L1) to 7 days (L5) | *Preservers*: kept bodies count as Preserved / *Body Thieves*: +1 body kept per run | *Grand Embalmery*: a kept boss body can be raised even if that boss's soul is taken (once per cycle) / *Grave Garden*: plant a body, raise it 3 days later one tier higher |
| **Bell Tower** | first siege warned | siege warning one more dawn ahead per two levels; each level adds a **wall defense** (L1 caltrops: wave 1 starts with 1 bleed stack each; L2 oil: wave 2 takes 10% fire; L3 bells: wave 3's boss acts a turn later; L4 arrow slits: 5% of foe HP lost at each wave start; L5 sanctuary: one fallen minion revives between waves) | *Watchtower*: see the siege's composition / *Belfry*: raises the siege's pay +20% | *Toll of the Dead*: a siege won lowers dread twice as much / *Iron Bells*: the Captain loses one move |
| **Apothecary** | Forge L2 | potion prices -10% per level; L1 brewing (R4 recipes), L3 +1 belt slot, L5 brews two at once | *Distillery*: oils last two runs / *Censer House*: incense counts double for raise chance | *Alchemist*: one free brew a day / *Plague Kitchen*: draughts affect the army too |
| **War Room** | first raid | squad size +1 at L1, L3, L5; raids won +2% per level; intel: the dawn report shows the target's kits | *Map Table*: expeditions (R6) can take two nights / *Quartermaster*: war banners cost no gold | *Generals' Hall*: a Commander leads the squad for +10% / *Spy Network*: rival thefts warned a day before |
| **Temple** | an oath sworn | devotion gain +10% per level; L3 a second boon slot; L5 call an omen once a week (R8 makes this richer) | spec by oath (R8) | spec by oath (R8) |

Before R8, the Temple's L3 and L5 are plain: a second boon at half strength, and a weekly omen re-roll.

## 3. The Reserve and the Charnel Yard

The Yard turns the Reserve into a training bench: dawn XP, the stage rules unchanged, never past the army's highest
level minus 2 (so it fills the bench, not the front line). Bot measurement: Reserve average level vs army average at day
60 (target: within 3-5 levels at Yard L3). With *Catacombs* (Crypt L5) Reserve minions fight siege waves as a second
line that enters when an army minion falls.

## 4. Stat respec (Library L2)

Respec all stat points for `500 x level` gold and 20 dust, once per 7 days. The first respec is free (to fix a new
player's mistake). This answers B2's "Constitution builds trail" in part: a player can move to the stat the content needs.

## 5. Dread

A town meter from 0 (calm) to 100 (terror), starting at 30. Shown on the Town tab as a band with its effects listed.

### 5.1 What moves it (per event)

| Event | Dread |
|---|---|
| Siege won | -6 (Bell Tower *Toll of the Dead*: -12) |
| Siege lost | +10 |
| Raising in the gates (per 20 raises) | +2 |
| A raid or expedition won near town (gates E-D) | +3 |
| A commission filled (R4) | -3 |
| Tithe paid at the Old Shrine (new: 5% of held gold) | -5 |
| An oath to the Old Gods kept a week | -2 / a Dishonored oath: +2 |
| Daily drift toward 40 | 1 point a day |
| A building raised to a new level | +2 (the town sees it grow) |

### 5.2 Bands

| Band | Dread | Market | Sieges | Events and other |
|---|---|---|---|---|
| **Calm** | 0-19 | prices -10%, the pedlar appears twice as often | gap 9-12 days, waves -10% | the "Mourners at the gate" event (the living bring a body to raise) |
| **Uneasy** | 20-49 | as now | as now (gap 7-10) | none |
| **Afraid** | 50-79 | prices +10% | gap 6-9, waves +10%, pay +15% | "Tribute" event: the living leave gold at the gate (once a week) |
| **Terror** | 80-100 | prices +25%, no black market | gap 5-7, waves +20%, the Captain brings two elites, pay +30% | "Plunder" order: take gold and bodies from the town once a week (+8 dread) |

The bands are a real choice: a high-dread necromancer earns more and fights more; a calm one buys cheap and sleeps.
Siege tuning targets stay 80-87% held across bands (measured per band).

## 6. Daily orders

The daily quest becomes **daily orders**: at dawn three orders are drawn from a pool; the player picks one (or none).
Each pays one reward from its line.

| Order | Asks | Pays |
|---|---|---|
| *Hunt* | clear a named gate (any difficulty) | 1 stat point |
| *Harvest* | raise 3 minions of a named role | 30 bone dust |
| *Clean kill* | win a room with no minion falling, on the highest gate cleared | an Ossuary-style +5% raise chance for tomorrow |
| *Stand watch* | spend a watch in town (Yard, Library, Temple) | 2 Library study points or devotion |
| *Tribute* | fill a commission | town standing (dread -5) |
| *Climb* | take 3 Tower floors | 1 Tower trophy of your best floor |
| *Old debt* | answer a bounty | gold x1.5 of the bounty |

Stat points from orders: at most 1 a day (as now), but only through *Hunt*, so it is a choice between stats and other
rewards. Measure: stat points from orders per 100 days (target ~50-60, was ~100), and that bots choose differently.

## 7. Upkeep

Every building level past 2 costs `20 x level x (gate cleared+1)` gold at dawn (a full L5 town at S costs ~1.2k a day,
~60k over the late game). Unpaid upkeep (not enough gold) turns off the building's top level until paid, and adds 1 dread.
Shown on the dawn report.

## 8. Siege perks

Every new building gets a `SIEGE_PERK` entry: the Yard (Reserve minions as a second line, with *Catacombs*), the Library
(the Captain's moves shown a turn ahead), the Embalmery (a fallen attacker can be kept as a body), the Bell Tower (its wall
defenses), the Apothecary (one free Healing Draught a wave), the War Room (a squad joins wave 3), the Temple (the god's
boon is doubled during sieges).

## 9. Tuning steps

1. Ship buildings L4-5 and the new six with their costs; measure gold held (R4 target 10-20k with upkeep in play).
2. Measure the Yard: Reserve level gap; tune Yard XP.
3. Dread: run 40 bots with a fixed policy per band (calm / afraid / terror) and check sieges held 80-87% in each.
4. Orders: stat points and choice spread; check stat builds still within 4 points (the respec helps).
5. `"off":["yard","dread","orders","upkeep"]` and per-building off switches for "every system costs ~1 point".

## 10. Bot policy

Build order by measured value (Crypt, Ossuary, Yard, Forge, Altar, the rest); specializations by a fixed table per
build; keep dread in Uneasy by default (`"dread":"calm"|"terror"` to probe); orders: *Hunt* when below the stat curve,
else the reward the bot values most that day.

## 11. Save, UI, Turkish, Codex

- Save: `S.build` keeps `{k:level}` (loader caps at 5); `S.spec = {k:{3:'a',5:'b'}}`; `S.dread` (number); `S.orders =
  {day, list:[...], pick}` replaces `S.quest` (loader keeps clears); `S.embalm = [{body, day}]`; `S.respec = {last}`.
- UI: the Town tab becomes a map of buildings (a grid of cards, each with its level pips, specs and siege perk); the dread
  band bar with its effects; the orders card at dawn; the Yard list of trainees with their XP.
- Codex: one page per building, Dread, Orders, Upkeep. ~260 Turkish strings.

## 12. Tests

- `92-buildings`: every building to L5, specs exclusive, costs and gates (Throne for L4-5), old saves capped right.
- `93-yard-reserve`: dawn XP, the cap, evolution with *Bone Pits*, Catacombs in sieges.
- `94-dread-orders`: each event moves dread as stated, bands apply, orders draw three and pay once, the quest save
  converts; upkeep turns off a top level when unpaid.

## 13. PR split

- **PR A**: buildings to L5, specs, the six new buildings, Yard, respec, Embalmery, siege perks, tests 92-93.
- **PR B**: dread, orders, upkeep, Bell Tower defenses, test 94, retune and docs.

## 14. Risks

- **Upkeep feels like a tax**: it starts only past level 2 and is shown before building ("adds 120 gold a day").
- **Ten buildings overwhelm**: they open over time (section 2.2's Opens column) and the first hour still sees one.
- **Dread punishes raising**: raising adds only +2 per 20; sieges won pull it back. The default bot sits in Uneasy.

## As built (PR A)

- Code in `src/game-town2.js` (loaded last). `BUILD_MAX` 5, `BUILD_COST` adds 30k+180 and 60k+300; levels past
  `B4_LOCK` (3) need the Throne of Ash (`buildReady`). Seven buildings join `BUILD`, each with an `open` test (`bOpen`):
  Charnel Yard (town open), Library (3 gates cleared), Embalmery (4), Bell Tower (a siege warned), Apothecary (Forge 2),
  War Room (a raid sent), Temple (an oath sworn). The Town tab lists only open buildings.
- Specializations (`SPEC`, `S.spec[k][3|5]`, `chooseSpec`, `hasSpec`) for the ten buildings with picks; the Temple has
  none until R8. Picks that needed systems not built yet (kept as they are in R37) were replaced with plain numbers: Smithy (+10% masterwork, the
  Tower forge an extra line), Bonewright (temper 25% cheaper), Great Forge (heart-forging 25% cheaper), Tempering Pit
  (each temper moves twice as far), Deep Ossuary (+5% on every raise), Bone Altar (Bone Altar 25% cheaper), Black Altar
  (+10% max mana), Grave Altar (a Soul when a boss falls), Catacombs (the Yard trains twice as fast), Drill Yard (+50%
  Yard XP), Bone Pits (Yard up to the army's top level), Yard of Heroes (the Yard also trains the army's three weakest),
  Reading Room (+1 stat point, once; spec's Scriptorium), Archive (study counts twice 50% more often), Preservers (bodies
  keep 3 days longer), Grand Embalmery (kept bodies +15%), Grave Garden (a kept body rises 3 levels higher, never past
  your level + 2), Watchtower (attackers 5% softer), Toll of the Dead (twice the siege dust, until dread exists), Iron
  Bells (the Captain 15% less HP), Distillery (each brew makes two), Plague Kitchen (a Healing Draught mends the army
  15%), Map Table (raids +25% gold), Generals' Hall (raids +5%), Spy Network (the rival steals half as often).
- The Charnel Yard (`yardDawn`, at `closeDay`) trains the Reserve 4% of a level per Yard level each dawn, never past the
  army's top level - `YARD_GAP` (2); Grave Market sells a Reserve minion (`yardSell`, 150 x level x stage, x3 bosses).
- The Library: kills count twice for study 20% per level (`libStudy`); the respec (`respec`, Library 2) returns every
  stat point, free the first time, then 500 x level gold and 20 dust, once a week.
- The Embalmery: one untried body a run (two with Body Thieves) is kept from the raise screen ("Keep for the
  Embalmery"); it holds 2 + level bodies, which spoil after 3 + level days; `embRaise` raises one in town (no mana
  spent) with +5% per level; a full army sends it to the Reserve, and with both full it waits.
- The Temple at level 5 calls a new omen once a week (`callOmen`); the second boon waits for R8.
- Siege perks (`SIEGE_PERK`): Yard minions on the wall +5% HP per level, the Library and Bell Tower weaken the Captain
  and the attackers 3% per level, the Apothecary mends you 4% per level before waves 2 and 3, the War Room pays 4% more
  per level, the Embalmery keeps one fallen attacker. Dread, orders, upkeep and the Bell Tower's wall defenses are PR B.
- The full bot (`townPolicy`, `BOT_SPEC`) builds every open new building while 5,000 gold stays in hand, picks a fixed
  spec per building, keeps the best untried body and raises kept bodies in town (`"off":["town2"]`, `["embalm"]`).
- Measured (seeds 7700/9100, 40 bots x 100 days): market unchanged (89/90%, Tower 78.6/77.1). Full 91/91%, Tower
  86.6/86.5, Rift 13.6/13.1, sieges 87/83%, rival 67/76%, raids 81/80%. With `"off":["town2","embalm"]`: 91%, Tower 86.1,
  Rift 12.5, sieges 86%. The bot raises about 20 new-building levels and makes 9-10 picks a game (most buildings reach 3,
  the old four 4), raises ~200 kept bodies, and holds ~19k gold at day 100: the new levels absorb gold that went to
  headstones before.
- Tests: `92-buildings` (9) and `93-yard-reserve` (10).

## As built (PR B)

- Code in `src/game-dread.js` (after `game-town2.js`).
- **Dread** (`S.dread`, 0-100, from `DREAD_START` 30) wakes with the sieges (`dreadOn` = `siegeOpen`), so the market bot
  and the first hours are untouched. Moves: a raise in the gates +0.1 (2 per 20), a raid won on gates E-D +3, a building
  level +2, a siege lost +10, unpaid upkeep +1; a siege won -6 (Toll of the Dead -12: its pick now also doubles this), a
  commission -3, a tithe at the Old Shrine -5 (5% of held gold, at least 100, once a day; a button on the Town tab); each
  dawn one point toward 40. The oath line of the table (kept or Dishonored) waits for R8.
- **Bands** (`DREAD_BANDS`) as in section 5.2, with Terror's waves at +15% (+20% held 75-77% in the probe). Prices move
  the merchant's stock (`shopPrice`; selling still uses `buyPrice`), potions and salts. The siege gap comes from the band
  (`dreadGap`, still a hash of the day). Calm mourners (day 3 of each week) bring a body to the Embalmery if there is
  room; the Afraid tribute (day 5) pays a quarter of a siege's gold; Terror shuts the black market and offers Plunder.
- **Daily orders** (`S.orders`, `ORDERS`) once any building stands (`ordersOn`); before that the old quest stays. Three a
  day from a hash of the day (`ordHash`; no Math.random): a Hunt on 60% of days (the deepest gate or the one above it),
  Plunder in Terror, then two of Harvest, Clean kill, Old debt, Stand watch (with a Charnel Yard), Tribute (with an
  unfilled commission on this week's board) and Climb (Tower open). Every order pays the old quest's 15% of a level;
  only a Hunt adds the stat point. A day of the old quest's work with no order fulfilled still pays its XP at dawn
  (`dayWork`): without it the bots ended 3 levels lower (58 at day 100 instead of 61).
- **Upkeep** (`UPKEEP` 15): each building level past 2 costs 15 x (deepest gate + 1) gold at dawn, paid in building
  order; an unpaid building loses its top level (`S.unpaid`, read by `bl`, so a level-5 pick turns off too) until a
  dawn pays it. The Town tab shows the day's total and, on each building, its upkeep and what the next level adds.
- **Bell Tower defenses** (`BELL_DEF`, `bellDefense`): L1 caltrops (wave 1 bleeds 2% of its HP for 3 turns), L2 burning
  oil (wave 2 loses 10% of its HP as fire, after resistance), L3 great bells (the Captain is stunned for a turn), L4
  arrow slits (every wave loses 5% of its HP), L5 sanctuary (a shield of 10% of your max HP each wave; the spec's revive
  was already the between-wave rule).
- Bot: takes an order before claiming bounties (Hunt first, then Old debt, Tribute, Harvest of a role it has, Clean
  kill, Climb, Stand watch), tithes when dread is 45+ and it holds 20k; `"off":["orders"]`; `"dread":"calm"|"afraid"|
  "terror"` holds the town in one band to measure it.
- Measured (seeds 7700/9100, 40 bots x 100 days): market unchanged (89/90%, Tower 78.6/77.1). Full 90/90% (91 before),
  Tower 84.8/85.3 (86.6), Rift 11.3/11.3, levels 61 at day 100, sieges held 85/82%. The bots take ~90 orders and fulfil
  ~58 (48 Hunts: the stat points from the day's work fall from ~95 to ~48+, the spec's 50-60), and pay ~30k upkeep a
  game. Dread sits at 41-44 at day 100, entering Afraid ~4 times a game. Per band (seed 7700): Calm sieges held 82%,
  Afraid 80%, Terror 77% at +20% and 79% at +15%, Uneasy 85%.
- Tests: `94-dread-orders` (11). Fuzz found a save round-trip bug from R4: `S.prep` keys came back in another order;
  `prepOrder` now writes them in the order the loader does. Also from R4: a commission that took a minion left its bonds.

