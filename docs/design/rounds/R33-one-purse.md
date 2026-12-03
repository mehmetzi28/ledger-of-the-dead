# R33. One purse: currencies that travel, loot that finishes

**Phase** 6 (connect and polish; no new systems). **Closes** G41, part of G44. **Size** L.
**Pillars served**: 2 (every death is a resource, and every resource is worth something elsewhere), 4.
**Depends on**: none. R32's Board shows the new pay lines, and R41 measures the purse.

## 1. The problem, measured in the code

Gold, bone dust and trophies travel: dozens of systems pay them and dozens spend them. Eight other currencies each live
in one or two modules:

| Currency | Held in | Earned (today) | Spent (today) | Modules that touch it |
|---|---|---|---|---|
| Rift Shards | `S.rift.shards` | Rift guardians, sigiled dives, a new weekly-dive best (`S.rift.wk`) | sigils (`unlockSigil`), Riftborn attunement (`RB_ATT_STEP` +5% a step), a secret master's heart (`RB_HEART` 40), a Rift core (`CONS_SHARD` 3) | rift, workshop |
| Pit Tokens | `S.pit.tok` | ladder wins (`PIT_TOK` 2/3/4/6/10 by rank), tournament (`TOUR_TOK` 30) | trait reroll (`PIT_REROLL` 5), a champion's body (`PIT_BODY` 15) | pit |
| Soul Essence | `S.essence` | 1 per `ESS_SOULS` (3) unspent Souls at run end (x2 for the Choir) | socket empower, wisps, boss calls (`BOSS_CALL` 20) | spirit |
| Spirits | `S.spirits` | failed raises (40%, elites 60%, bosses always) | sockets, wisps; the crypt's shrine reads how many kinds you bank (`CR_SHRINE`) | spirit, crypt |
| Research points | `S.rp` | `RS_SRC`: study 3, a Ledgered page 5, a page 3, an apprentice 2, a phase two 2, a secret master 10 | the 28 nodes of `RS_NODE` | research, appr |
| Construct parts | `S.parts` | an Embalmery body, or `CONS_TROPHIES` (6) trophies of a kind | constructs | workshop |
| Ore | `S.map.ore` (max `ORE_HOLD` 10) | the Old Iron Mine, Greyhollow's favor and stall | the heartforging discount | roads, villages |
| Grain-salt | `S.vil.all.salt` (max `VIL_SALT_MAX` 6) | Miller's Ford's stall and favor | keeps one dug body through a dawn | villages |

Three kinds of loot point at nothing:

- **Abyssal floors** (101+): `game-data.js:330` pays gold and a legendary, and R4's abyssal trophies were never built.
- **Delver seals** (`d:Paladin`, `d:Ranger`...: value 300, brewing parts): they only sell or brew. R29's delver gear was
  never built.
- **The tournament's heartforged line** (R27): cut. The purse is 30 tokens and `TOUR_GOLD` (2,000).

R31 measured gold at day 100 at ~12k for the full bot and ~26k average (~13k median) for the market bot. The other
currencies were never measured. A bot that ignores the Rift never sees a shard, and a bot that loves the Pit can only
spend its tokens on rerolls.

## 2. The rule: three exits

Every currency gets **at least one more source and two more sinks outside its home system**. Every sink is an
**existing action** that accepts the currency as part of its price, in a menu the player already opens. The design
targets:

1. A player who ignores a system still meets its currency.
2. A player who loves a system can spend its currency on the rest of the game.
3. No currency piles past about two weeks of what its sinks can take (R41 measures this).

### 2.1 Sources and sinks

| Currency | New sources | New sinks (where the button lives) |
|---|---|---|
| **Rift Shards** | a crypt raid repelled by delvers (2); the black market converter (3); an S-gate nemesis slain (3: it walked through the folds, `nemSlain`) | **Shard temper** (Forge: one temper step for `ceil(temperCost/1500)` shards in place of the gold, once a day); **Research lens** (Library: 1 shard = 2 RP, up to 20 shards a week); *Shard Lenses* node (4) |
| **Pit Tokens** | a crypt raid repelled (1-3 by band strength); a village champion beaten (R20's `PIT_VIL` already pays standing; +2 tokens); a nemesis slain in the Pit (R34) | **Drill** (Charnel Yard: a Reserve minion trains twice tonight, 8 tokens); **Trap discount** (crypt: a trap's gold halved for `ceil(g/200)` tokens); *Pit Drills* node (4) |
| **Soul Essence** | spirit spells unused at run end (1 per 2); the Choir's rank 5 also banks a fallen run's Souls at half | **Soul at the door** (the boss room's door: 5 essence = 1 Soul, once a run, `gainSoul`); **Fertilizer** (garden: a plot ripens a day sooner, 3 essence, once a plot); *Essence Wells* node (4) |
| **Spirits** | **Release** (raise card: let a body go, a spirit of its kind at 100%, R37 builds the button) | **Lay to rest** (Memorial: corruption -1 per spirit, up to 3 a day, `corrAdd`); **Headstone rubbing** (Memorial: a headstone 25% cheaper with a spirit of its kind) |
| **Research points** | Pit tournament won (5); delver party repelled (5); a nemesis avenged (3) | none new: RP stays knowledge. The tree's new nodes spend other currencies as well (section 4) |
| **Construct parts** | a Pit champion's body cut into 2 parts (in place of raising it); a nemesis's body: a head with its stolen trait | **Charm stock** (charm bench: a part counts as 3 trophies of its kind toward `CHARM_TROPHIES`); **Banner cloth** (War table: one banner of choice for 2 parts) |
| **Ore** | crypt lockbreakers repelled (1); expeditions to the Iron Orchard (1 per night held) | **Ore temper** (Forge: 1 ore pays 40% of a temper step's gold, up to 2 ore a step); **Plates** (Workshop: a construct's repair costs 1 ore in place of `CONS_REPAIR_G` 300 gold) |
| **Grain-salt** | the Embalmery at level 3: 1 sack from 50 bone dust | **Garden salt** (garden: counts as a Grave Salt fertilizer, `GARDEN_SALT_MAX` still 3); **Haul sacks** (War table: +5% haul per sack, up to 2 per squad) |

### 2.2 Why these sinks

Each sink sits on a cost that is **big** today. The rejected options show the pattern: a charm costs 60 gold per tier
(`CHARM_GOLD`), so tokens "in place of gold" there would mean nothing. Instead, parts replace **trophies**, which are
the charm's real cost. Temper is the open-ended gold sink (`TEMPER_GROW` 1.5 per step), so shards and ore enter there.
Every sink is capped per day or week, so none of them replaces gold as the main way to pay.

## 3. The black market trades everything

The weekly stall (`BM_TRADES`, open every 7th day, shut at Terror) gains a **converter** row. Each line can be used once
a week, at fixed rates shown in full:

| Gives | Takes | Value check (rough day-60 gold values; the round measures `PURSE_VAL` from the bot first) |
|---|---|---|
| 5 Rift Shards | 10 trophies of gate C+ | 10 x ~180 = 1,800 → 5 shards ≈ 2 temper steps ≈ 1,500 |
| 5 Pit Tokens | 3 shards | 3 shards ≈ 900 → 5 tokens ≈ a Drill and change ≈ 750 |
| 10 Soul Essence | 1 boss heart (`b:`, past `heartsKept`) | a heart sells for ~1,200 → 2 Souls at the door |
| 1 construct part (any Known kind) | 4 tokens | 4 tokens ≈ 600 → 6 trophies of that kind ≈ 700 |
| 3 ore | 2 essence | 2 essence ≈ 400 → 3 ore ≈ 360 of temper |
| 5 grain-salt | 50 bone dust | 50 dust ≈ 500 → 5 sacks |

The rates are set so that **every cycle of trades loses value**. A test walks every cycle in the trade graph (there are
six edges, so it can enumerate them all) and checks that converting along the cycle and back returns at most 90% of what
went in, at the value table `PURSE_VAL` (gold per unit, kept in data and shown on the Purse page).

## 4. Research nodes that spend

Four nodes join the tree, one per branch at tier 2. Each is paid in RP **and** another currency, so the tree becomes a
hub that every currency feeds:

| Node | Branch | Cost | Effect | Hook |
|---|---|---|---|---|
| *Shard Lenses* | Occult | 20 RP + 20 shards | Riftborn powers work at 45% outside the Rift (`RB_OUT` .3) | `rbK()` |
| *Pit Drills* | Anatomy | 20 RP + 30 tokens | the Charnel Yard trains twice any Reserve minion that fought in the Pit today | `yardDawn` |
| *Essence Wells* | Occult | 20 RP + 40 essence | +1 lantern place; a boss call costs 15 (`BOSS_CALL` 20) | `lanternCap`, `bossCallWhy` |
| *Salted Roads* | Logistics | 20 RP + 20 grain-salt | a village's road costs no travel step at standing +30 or better | `mapPath` step weights, `mapGo` |

A tier needs two nodes of the tier below (`RS_TIER_NEED`), and each tier-2 row gains one node, so the tree stays
reachable as it is now. `rsWhy` grows a second cost check.

## 5. Finish the dead-end loot

### 5.1 Abyssal trophies

Abyssal wardens (floor 101+, two signatures, `game-boss-kits.js:214`) drop **1 abyssal trophy** (`a:` + the warden's
signature name) beside today's gold. The legendary drop stays. At the Forge, 6 abyssal trophies forge a Throne-set piece
(`d.set===5`) with one **abyssal line**:

| Line | Effect | Cap |
|---|---|---|
| *Deep-forged* | +1% damage per 10 floors past 100 you have reached (`S.tower.best`) | +15% (floor 250) |
| *Pressure-tempered* | Tower foes deal 1% less per 10 floors past 100 | 10% |

One abyssal line per item. It counts as a heartforged line for temper and the line view. Market value: 2,500 a trophy,
so abyssal floors also feed the gold curve where R31 said late gold runs high. The Purse page lists it.

### 5.2 The Delver set

Delver seals (`d:` keys) forge the **Delver set**: 7 pieces at your best gate tier, 4 seals a piece plus the usual set
gold. The bonuses tie the crypt to the roads:

| Pieces | Bonus |
|---|---|
| 2 | +10% damage in road encounters and map-site fights (`r.sv` and `r.site` runs) |
| 3 | crypt traps fire twice (the second at half effect) |
| 5 | standing watch in the crypt (R29): the hero deals +25% in the treasure room |
| 7 | a delver party repelled pays one extra seal and +5 RP |

The set uses the existing set format (`ITEM[...].set` with `SET_BONUS`). The 5-piece and 7-piece bonuses need the crypt.
With `"off":["crypt"]` the set still drops from sold seals bought at the black market (1 a week, 600 gold).

### 5.3 The tournament purse

A tournament win (`tourAfter`) adds **one heartforged line of your choice** to an owned piece that has a free line slot.
The line is rolled at 70% of a Heartforge roll. If no piece qualifies, the line is held (`S.pit.hfLine`, one at most)
until one does. This is R27's cut line, moved here because the purse is where it belongs.

## 6. The Purse page

The currency row on the status panel (gold, dust, Souls) opens a **Purse** page:

```
┌ The Purse ───────────────────────────────────────────────────────────────┐
│ Gold        18,420   from: kills, trophies, bounties, sieges, raids ...   │
│                       spent: buildings, temper, headstones, awakening ... │
│ Bone dust      312   from: salvage, Harvest orders, the Yard ...          │
│ Rift Shards     27   from: Rift guardians, weekly dive, delvers, market   │
│                       spent: sigils, attunement, Shard temper, lens ...   │
│ Pit Tokens      44   ...                                                  │
│ Soul Essence     9   ...                                                  │
│ Spirits     12 (5 kinds)                                                  │
│ Research pts    18                                                        │
│ Parts       6 (Ash Revenant 3, Grave Robber 2, Templar 1)                 │
│ Ore          4/10    Grain-salt  2/6                                      │
│ Abyssal       —      not met yet: abyssal wardens, Tower floor 101+       │
└──────────────────────────────────────────────────────────────────────────┘
```

Every source and sink is a link to its Codex section and to the tab that uses it. A currency never earned shows "not
met yet" and its first source. The page is built from one data table, `PURSE`, with
`{k, name, held(), src:[{t, cx, tab}], sink:[...]}` for each currency. The test in section 9 checks it against the code,
so the page can't drift.

## 7. Save

New fields only. The loaders default them:

```
S.trophies['a:...']           abyssal trophies (the trophy map already takes any key that TROPHY knows)
S.bm.cv = {k: week}            converter lines used this week (inside the existing weekly S.bm reset)
S.pit.hfLine = {line} | absent the tournament's held line
S.vil.all.salt                 unchanged (the Embalmery adds to it)
S.purse = {lens:week, n} | absent   the research lens's weekly count
```

The Delver items use the item format. No conversion is needed.

## 8. UI, Turkish, Codex

- About 60 strings: the Purse page, the converter lines, the new buttons, two set names and four node names.
- Codex: a new *The Purse* page (every currency, with links), *Abyssal trophies* (under the Tower), *The Delver set*
  (under Gear sets), and the new nodes (on the research page).
- Each new sink shows its alternative price on the button: "Temper (1,520 gold or 2 shards)".

## 9. Tests (`tests/groups/98-purse.js`)

1. `PURSE` lists every currency the save holds (it walks the save keys that hold counts), and each source and sink
   names a function that exists.
2. Each new source pays in its condition, and each new sink spends and does what it says. Daily and weekly caps hold.
3. Converter: every cycle in the trade graph returns at most 90% of its value at `PURSE_VAL`. The weekly use is kept.
4. Abyssal trophies drop only past floor 100. Forging one gives the right set and one abyssal line, and the line caps
   hold.
5. The Delver set's bonuses at 2/3/5/7 pieces, and its shop fallback with the crypt off.
6. The tournament line goes on a free slot, or is held until one exists, at most one held.
7. The four nodes cost both currencies, and their hooks read them.
8. Save round trip with every new key, and old saves load unchanged.

## 10. Bot and balance

The full bot learns: Shard temper once a day when shards > 10; Drill on its best Reserve minion when tokens > 20; Soul
at the door on every boss room it enters with essence ≥ 5; Lay to rest when corruption is past 40 and it is not aiming
for a form; converting surplus at the stall (any currency above `2 x` its weekly sink). Measure on both seeds:

| Number | Target |
|---|---|
| Gates (market, full) | within noise of R31 |
| Tower (full) | +0 to +2 floors (abyssal lines only matter past 100) |
| Gold at day 100 (full) | 10-20k (R31: ~12k) |
| Each currency held at day 100 | under ~2 weeks of its sinks |
| Shards, tokens, essence spent outside their home | at least 30% of what was spent |

`"off":["purse"]` turns off the new sources, sinks, converters, nodes and lines.

## 11. Acceptance

- [ ] Every currency's line on the Purse page has 3+ sources and 3+ sinks, with 2+ of each outside its home system.
- [ ] No cycle at the stall makes a profit (test 3).
- [ ] The abyssal floors, delver seals and tournament win each lead to gear.
- [ ] The bot's day-100 holdings are in the table above.

## 12. Risks

- **Converters flatten choice.** Weekly caps, a loss on every loop, and the stall is only open one day in seven.
- **More buttons.** Every new sink is an alternative price on a button that already exists, not a new screen.
- **Shard temper makes the Rift mandatory for gear.** It is capped at one step a day, and gold still pays for every
  step.

## As built (#71)

Shipped in `src/game-purse.js`, with hooks in the home systems and the buttons on their old screens. Where it differs
from the spec above:

- **Converter rates.** The spec's table had two lines that gained value against each other (10 essence for a heart at
  essence 200, and 3 ore for 2 essence). `PURSE_VAL` is essence 100, part 500, ore 120, salt 80, and the lines are 5
  shards for 10 C+ trophies, 5 tokens for 3 shards, 10 essence for a spare heart, a part for 4 tokens, **2 ore for 3
  essence**, 5 salt for 50 dust, and a seal for 600 gold only while the crypt is shut. Every line gives at most 90% of
  what it takes, and the graph has no cycle (test 5), so no chain can come back to where it started. The used lines
  live in the existing `S.bm.used` as `cv:` keys, not a new `S.bm.cv`.
- **Salted Roads costs 5 grain-salt**, not 20: you carry at most `VIL_SALT_MAX` 6.
- **Delver pieces** are a mark (`it.dv`) on your best gate's set gear, not a new 7-piece set: the game wears three
  pieces, and a new set index would touch every set table. Two worn give +10% damage in road and map-site fights;
  three make crypt traps fire again at half and add a seal and 5 RP to a repelled delver party (the spec's 3-, 5- and
  7-piece bonuses folded into 3). The treasure-room watch bonus was not built.
- **Abyssal lines** are a mark on the item (`it.ab`), read by `purseB` in `xb`; they do not take a heartforged line.
- **The Drill** trains as a Yard at its top level (twice), since a Yard level 1-2 pass is a few percent of a level.
- **Spells unused at run end**: spells stay slotted between runs, so the source is "a run in which you cast no spirit
  spell banks 1 essence per 2 slotted spells".
- **Not built:** haul sacks (the War table), the nemesis's head part, and a nemesis slain in the Pit (R34's).
- The tournament's line is held in `S.pit.hfl` and goes on any non-unique piece with fewer than 3 lines, chosen on the
  Pit page.
