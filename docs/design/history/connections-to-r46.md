# 3. How the systems connect

This page maps what feeds what, so new work connects systems instead of adding islands. The numbered gaps at the end
(G1, G2, ...) are referenced by the roadmap: a round lists the gaps it closes, and when it ships, the gap is struck
through here with the PR number.

## 3.1 Resource flows

```mermaid
flowchart LR
  subgraph Fight
    KILL[Kill]
  end
  KILL -->|XP| HERO[Hero level<br/>stats, skills]
  KILL -->|body + condition| RAISE[Raise]
  KILL -->|gold| GOLD[(Gold)]
  KILL -->|trophies, hearts| TRO[(Trophies)]
  KILL -->|drops| GEAR[(Gear)]
  KILL -->|kill count| BES[Bestiary mastery]
  KILL -->|Souls| ULT[Ultimate]
  KILL -->|torn pages| STORY[Story]
  RAISE --> ARMY[Army]
  ARMY -->|room XP| EVO[Evolution, marks]
  ARMY -->|25 rooms| BOND[Bonds]
  ARMY -->|elite/boss Commander| RAID[Expeditions]
  ARMY -->|front row| TETHER[Soul Tether]
  ARMY -->|shatters| MEM[Memorial]
  BES -->|raise %, damage, levels| RAISE
  BES -->|second intent, answers| FIGHTUI[Foe cards]
  BES -->|door sight| DOORS[Doors]
  GEAR -->|salvage| DUST[(Bone dust)]
  GEAR -->|sell| GOLD
  GEAR -->|armed kinds| ARMY
  TRO -->|sell| GOLD
  TRO -->|forge 6| GEAR
  TRO -->|brew 4| POT[Potions]
  TRO -->|hearts| AWAKEN[Awakening]
  GOLD --> MARKET[Market, Altar, salts, bag]
  GOLD --> TOWN[Buildings]
  GOLD --> AWAKEN
  GOLD --> MEM
  DUST --> TOWN
  DUST --> ENCH[Enchant]
  DUST --> AWAKEN
  TOWN -->|perks| SIEGE[Sieges]
  TOWN -->|slots, Reserve| ARMY
  SIEGE -->|gold, dust, gear| GOLD
  RAID -->|gold, gear, minion XP| GOLD
  TRIAL[Weekly Trials] -->|boss hearts| AWAKEN
  RIVAL[Rival] -->|steals bodies| RAISE
  RIVAL -->|borrows pages| STORY
  MEM -->|honour, headstones, mausoleums| ARMY
```

## 3.2 System by system

| System | Takes from | Gives to | Notes |
|---|---|---|---|
| Combat | Hero stats, skills, army, gear, statuses, omens, curses, difficulty | Kills, Souls, corpse conditions, records, tallies | Everything ends here; most time is spent here |
| Raising | Bodies, mana, Will, salts, Ossuary, bestiary, corpse condition, omen | The army, titles, tallies | One soul per boss limits boss stacking |
| Army (traits, evolution, marks, fusion, bonds) | Raises, room XP, Bone Altar gold, fusion gold | Combat power, tether, raids, siege wall, titles | The deepest web in the game |
| Bestiary mastery | Kill counts | Raise chance, damage, raise levels, foe-card info, door sight, titles | Kept through NG+ |
| Gear and uniques | Drops, market, forge, raids, sieges, bounties, rival | Hero and gear-bearer stats, unique flags, sets | Rolls, reforge, enchant, temper |
| Awakening | Gold, dust, boss hearts (kills, Trials) | Unique stats | Hearts tie bosses and Trials to the endgame |
| Trophies | Kills | Gold, forged gear, potions, hearts | Tower trophies only sell (G11) |
| Town buildings | Gold, dust, clears, sieges, raids, oath | Slots, Reserve growth, raise %, mana, study, kept bodies, potions, brewing, raids, devotion, siege perks | Eleven buildings to level 5 with forty specializations (R5 PR A) |
| Bounties | Tallies of any activity | Gold, salts, dust, gear | Good glue: reads many systems |
| Expeditions (R6) | Commander minions, squad roles, damage types, bonds, curses, the Tower, the bestiary (mastery), banners | Gold, gear, trophies, hearts, bone dust, minion XP, the Embalmery, dread, Memorial, titles | Three steps a night and a dawn choice (G17 closed); Rally ties the Commander to every fight (G8 closed) |
| Sieges | Town levels, calendar, dread band, Bell Tower defenses, Reserve wall, guard choice, wall choice | Gold, dust, gear, building damage, dread, siege tier | Closed by R14 (tiers, walls, works, the Purge) |
| Rival | Calendar, your army's main role, your bodies, sieges, the Reserve | Legendary, gold, page loss or fine, Reclaimed bodies, wagers, story | A five-chapter arc with an ending (R7): their gate, the Reckoning, the rival's book or an ally in NG+ |
| Trials | Throne clear, curses, tiers, seed | Gold, dust, hearts, records | Good: pays the Awakening economy |
| Faith (the pantheon) | Kills, healing, raises, trophies, Siphon, headstones, the Memorial, shrines | Boons by rank, vows, conversion, titles, story, omen forecast/call/ward, Temple chapels, dread, sieges, commissions | |
| Omens | Calendar | Rule changes for a day, titles | Not forecast or caused (G20) |
| Curses | Calendar, cleared gates | Harder runs, more reward, titles, bounty | Ten curses (G24 closed by R13) |
| Hell Tower | Level 10, 3 clears | 12 uniques, titles, story, abyss gold | Wardens reuse gate moves (G3) |
| Rift | Level 40, Throne, sigils, the Memorial (events) | Legendaries, Riftborn gear, Rift Shards (attunement, secret hearts for the Heartforge), records, titles, story (the other half) | - |
| Titles | Tallies, records, everything | Worn bonus, inscriptions, milestones, cosmetics | Closed (G26, R16) |
| Memorial | Shattered and raid-fallen minions | Honour buff, headstones, mausoleums | Strong emotional link |
| Story and pages | Clears, milestones, page drops | Lore, rival stakes | Missing ending (G16) |
| NG+ | Throne clear | A new cycle with carried knowledge and ascension rules that touch gates, doors, town, omens, market and army | One gate rewritten per cycle; no cycle curse yet (R13) |

## 3.3 Strong links to keep

These are the connections that make the game feel like one thing. Don't break them; build more like them.

- **How it died decides what it becomes**: kill method -> corpse condition -> raise chance and death trait.
- **Knowledge is sight**: kill counts -> mastery -> foe intents, damage figures, answers, door previews, raise bonuses.
- **Your dead are your armor**: front row -> Soul Tether; Constitution -> minion HP; Guard; Taunt.
- **Theft and reclaim**: the rival steals your best body -> fields it against you -> you kill it and get the body back.
- **Loss becomes a monument**: shatter -> Memorial -> honour, headstones, mausoleums -> army strength.
- **Bosses keep paying**: boss hearts from kills and Trials -> Awakening of that boss's unique.
- **Nightfall ties the day together**: raids march, sieges come, the Reserve guards the wall, dawn brings them home.
- **Bounties read everything**: kills, elites, raises, arches, orders, floors, poisonings, the cursed gate.

## 3.4 Weak or missing links (the gap list)

Each gap names the systems involved and why it matters. The roadmap's rounds reference these numbers.

**Combat depth**

- ~~**G1. Foe kinds have no identity.**~~ Closed by R1 PR B: sixteen foe kits, one per kind, shown on the card by mastery
  tier, listed in door lore and the Codex; weakness kills raise the Undone with an echo of the kit. (Was: The 42 gate foes share their role's stat factors; only the Whisper Choir does
  something of its own. Learning a foe in the bestiary reveals numbers, not behavior, so "read the fight" has little to
  read in ordinary rooms. (Combat, bestiary, doors, corpse conditions.))
- ~~**G2. Strong players alpha-strike.**~~ Closed in part by R1 PR B: kits give rooms at your level something to read
  (shields, marks, burrows, banners, bombers) and the bot now targets by kit; outgrown rooms are swept instead of
  clicked. Boss fights stay for R2. (Was: The bots end most rooms in one action once ahead; turn-based Trial scores floor
  near 4; orders, statuses and combos rarely matter in content you have outgrown. Stacked foe multipliers above ~3x HP per
  hit become walls instead of puzzles. (Combat, difficulty, Trials.))
- ~~**G3. Bosses have one move.**~~ Closed by R2: the six gate bosses, the rival and the Inquisitor Captain fight with move
  sets, twists and hazards (PR A); secret masters have their own kits and a half-HP rule, wardens a signature each (PR B). (Was: Six gate bosses, ten wardens, six secret masters and the rival share seven moves
  between them; wardens and secret masters reuse the gate moves, the rival only has Royal Decree. (Bosses, Tower, secret
  masters, rival.))
- ~~**G4. No damage types.**~~ Closed by R1 PR A: five types, place profiles, typed affixes, resistance and damage bonus lines.
  (Was: Frost, fire, rot and shadow exist as flavor (Rimeborn, Cinderborn, blight, the Eclipse's
  "shadow"), but nothing resists or is weak to them, so gear, affixes, traits and skills cannot specialize against a gate.
  (Combat, traits, gear, omens, bestiary.))
- ~~**G5. Outgrown content is slow.**~~ Closed by R1 PR B: Sweep wins an outgrown Normal gate run for one watch at 80%
  kill XP. (Was: Farming far below your level pays less but costs the same clicks; there is no quick
  resolve for rooms you cannot lose. (Combat, raids, calendar.))

**Army**

- ~~**G6. The Reserve is only storage.**~~ Closed by R5 PR A: the Charnel Yard trains the Reserve each dawn (Bone Pits up
  to the army's top level), the Grave Market sells a benched minion, and Yard minions on the siege wall have more HP.
  (Was: benched minions did not grow or do anything.) (Reserve, town, sieges.)
- ~~**G7. Most minions cannot use gear.**~~ Closed by R12: every minion takes a charm made from trophies, a unique on a
  gear-bearer gives the minion its power, Elder minions gain an active order and a specialization, and the Hexer is a
  fifth role. (Gear, army, uniques, commands, crafting, Memorial.)
- ~~**G8. Commander only matters for raids.**~~ Closed by R6: a Commander in your army gives a free Rally once a room
  (+20% minion damage or a condition off every minion), and an Elder Commander lengthens Taunt and strengthens Bone Shield.
- **G9. Hero power vs army strength.** ~~The hero alone can still carry rooms.~~ Closed by Command (PR #5): the hero's
  Strike, Siphon and HP grow from the army's three strongest minions.

**Economy and town**

- **G10. Late gold outruns every sink.** ~1.1M lifetime gold in the full bot; most sinks are capped (buildings, bag,
  salts, tempering lines, mausoleums); headstones are the only open-ended one and are softly capped at 6%. (Economy,
  town, Awakening.) (R4 adds heart-forging, a soft cap on late kill gold, brewing, commissions and a black market; the full bot now spends
  ~60k a game on forging and brewing, see 04.)
- **G11. Some loot is dead-end.** Tower trophies (40 gold, sell only), Tower and secret-master hearts beyond Awakening,
  and abyssal floors that pay generic legendaries. (Trophies, Tower, secret masters, crafting.) (Mostly closed by R4 PR A:
  every boss, warden, master and Hunger heart forges a heartforged piece, and six Tower trophies forge Throne-set gear;
  abyssal trophies are still to come.)
- ~~**G12. The town is small and finishes early.**~~ Closed by R5 PR A: eleven buildings of five levels (4-5 after the
  Throne, 30k and 60k gold), forty specializations, and the new buildings touch study, bodies, potions, brewing, raids,
  the oath, the rival and every siege. (Was: four buildings, three levels, done by mid-game.) (Town, sieges, raids,
  faith, Reserve.)
- ~~**G13. The daily quest is not a choice.**~~ Closed by R5 PR B: once a building stands, three daily orders replace
  it; only a Hunt pays the stat point, the others pay dust, a raise bonus, Yard training, calm, a Tower trophy or gold.
  (Was: 8 kills, 4 rooms, 1 clear, always done.) (Quest, calendar, bounties, commissions, the Tower, the Yard.)
- ~~**G14. Consumables are thin.**~~ Closed by R4 PR B: oils, incense, bone charms, war banners and two draughts brewed
  from role parts, a growing belt and run prep on the Gates tab. (Was: two potions and salts, belts of three.)
  (Market, trophies, brewing, combat.)
- ~~**G15. The town's fear has no memory.**~~ Closed by R5 PR B: the dread meter remembers raising, raids, building,
  sieges, commissions and tithes, and its band moves prices, pedlars, the siege gap, strength and pay, the black market
  and the dawn (mourners, tribute, Plunder). (Sieges, market, raids, commissions, events, the Embalmery.)

**Content and modes**

- ~~**G16. The story has no ending.**~~ Closed by R3: act VI and Vane Abbey lead to the Hunger, and the last page lets
  the player close the book or keep writing, each with an epilogue, a title and its own New Game+. Five acts and twenty pages build to "write your name and close the book, or keep
  writing", and the game does not let the player choose. Tower floor 100 makes the book "whole" with no consequence.
  (Story, pages, Tower, secret masters, NG+.)
- ~~**G17. Raids are one dice roll.**~~ Closed by R6: expeditions to gates, the day's cursed gate, Tower bands, hunts and
  scavenges, three steps a night covered by roles, types and bonds, carried spoils and a dawn choice (press on, the risky
  path, come home), road events. Not yet: difficulties, the Rift, the rival's stash (R7) and Vane Abbey as targets.
- ~~**G18. Faith is a binary with a static buff.**~~ Closed by R8: five gods, devotion by deeds, vows, boons by rank,
  shrines per god and passages (PR A); gods foresee, call and ward omens, open Temple chapels and move dread and sieges (PR B).
- ~~**G19. The rival has no arc.**~~ Closed by R7: five chapters (wagers, their siege, their own gate built from your
  stolen dead, the Reckoning) and an ending you choose: end them for their book (three uniques, a set) or spare them for
  an ally in New Game+ (a weekly body trade, a siege's first wave).
  (Rival, story, NG+, raids.)
- **G20. Omens are weather, not choices.** Nothing forecasts, calls or wards off an omen, and the town never reacts to
  one. (Omens, faith, town, calendar.)
- **G21. New Game+ is the same content harder.** (Part closed by R3: the Quiet Valley and the Keeper's Cycle, Ledger
  inscriptions and Ledger-form bosses.) Closed by R10: 15 ascension rules, picked per cycle and kept, reach
  gates, doors, kits, ultimates, the town's dread, sieges, omens, the market, forging and the army; each cycle rewrites one
  gate (Ledger-form boss, Ink-Wet kinds); carries tie Riftborn, forging, buildings and traits to the next cycle; pacts add
  rules; the two endings change the picks. Open: no cycle curse yet (R13). (NG+, story, content.)
- **G22. The Rift only scales.** Closed by R9: sigils to choose before a dive, guardians every fifth depth, Rift Shards
  (PR A); Riftborn gear with rift powers and attunement, the weekly seeded dive, Rift events and the other half's four
  pages (PR B). (Rift, gear, records.)
- ~~**G23. Sieges never change.**~~ Closed by R14: five tiers with their own living and bosses, walls, siege works, and
  the Inquisition's arc that ends in the Purge and a peace. (Sieges, story, town.)
- ~~**G24. Curses and events repeat.**~~ Closed by R13: ten curses, twenty events (ten in R13, touching dread, faith,
  omens, traits, the Reserve, commissions and the rival), six chains (three tied to their gates, three steps each) and
  nemeses that remember your dead. (Curses, events, Trials, nemeses.)

**Hero and meta**

- **G25. Hero builds are narrow.** (Closed by R11: every path has five skills and a signature at level 40, eight actives
  with two runes each, five ultimates, Constitution's Endurance; the Library's respec came with R5.) Still open: the
  Constitution build's Rift depth trails Intelligence (B2). (Skills, paths, stats.)
- ~~**G26. Titles are mostly a list.**~~ Closed by R16: inscriptions (three family perks beside the worn title),
  milestones with rule perks, and 27 cosmetics from families, milestones and titles. (Titles, meta.)
- ~~**G27. Balance is measured only by bots.**~~ Closed by R15 PR B: an opt-in local play log (Records, Export play log),
  a How I play page, and `run-balance.js {"log"}` replays a log against the bots at the same gates and levels. (Tooling.)

**Missing systems** (found 2026-11-26 when the roadmap was deepened; each is a whole system the game lacks, not a weak
link between existing ones)

- **G28. The valley is a list, not a place.** Gates, Tower, Rift and town are cards; the lore's river, roads, villages
  and chapel are never somewhere the player stands. Watches have no geography. (Map, travel, story.) R19. **Closed by
  R19**: a map with roads, fog and travel in steps that every run start pays (PR A); graveyards and battlefields as body
  sources (sieges feed the fields); and in PR B five shrines, a crossroads, a hermit, an iron mine and a wolf den (two
  site fights), gallows, standing stones and a ford, road encounters, scouting from the War Room and a raven familiar.
- **G29. The living are faceless.** They exist only as siege waves; there is no one to trade with, help or prey on, so
  dread and raising have no moral or economic face. (Villages, dread, raising.) R20. **Closed by R20**: three
  villages with standing, a stall, tribute and a weekly favor, moved by sieges, dread, graveyards, pilgrims and shrines
  (PR A); raids that take their people as bodies and can empty them for good, allegiance rewards, a living knight
  companion and mobs from the villages that hate you (PR B).
- **G30. Power has no personal cost.** The hero's body and kit never change with what they do; the Ledger's corruption
  of its keeper is only lore. (Hero, faith, story.) R21. **Partly closed by R21 PR A**: a corruption meter moved by
  bosses raised, dark skills, altars, Eternals, raids and Terror, and pulled down by restraint, burial, the Memorial
  and Morrow or the Choir; the phylactery (Death's Door once a day, a floor of 25, shattered at the Temple); and the
  other edge (sieges and villages at 50, the dawn Hunger at 75, named by the Grand Inquisitor at 100). **Closed by R21
  PR B**: five forms by build (Lich, Blood Lord, Bone Colossus, Choir Saint, Plague Herald) that change the kit and
  the hero's look, with a second stage at 75, an apotheosis at 100, and the endings' Clean Hand and Ledger's Own lines.
- **G31. Minions can be shaped but never designed.** Every minion is a foe that rose; spare bodies and trophies have no
  creative use. (Army, crafting, trophies.) R22. **Closed by R22** (PR A): the Bone Workshop sews constructs from
  parts (trophies or Embalmery bodies) in four slots, with boss-heart, Soul and Rift cores; they break instead of
  shattering and are repaired, and parts can be replaced; PR B adds a slot at each evolution stage (plate, second
  core, wings, crown) and *Eternal Machine*.
- **G32. A fallen minion's line ends.** The Memorial remembers names, but nothing of what a minion was carries into the
  next raise of its kind; raising is only a dice roll, never a slow craft. (Memorial, raising, Embalmery.) R23.
  **Closed by R23**: Elder or older minions that fall (or are retired at the Charnel Yard, counted twice) become
  ancestors of their kind's line; minions raised later inherit stats, ancestors' traits, a level and the mark (PR A).
  The grave garden makes raising a slow craft: bodies grow by the day to a stage higher, take fertilizers and a graft
  of another kind's kit (PR B).
- **G33. The keeper does everything personally.** No one but the hero (and a raid squad) works; no succession for the
  book. (Late game, endings, town.) R24.
  **Closed by R24**: up to three apprentices work on their own each dawn (farming old gates, studying, tending the
  garden, holding the walls, climbing the Tower) with armies of their own and loyalty that can run out (PR A). Ordained
  apprentices take a path; the Devoted take a siege blow for you; an Ambitious one can go over to the rival; after Keep
  writing the book can pass to an ordained apprentice at New Game+, with the old keeper as the Mentor (PR B).
- **G34. The year is flat.** 100 days with no seasons; omens are the only daily variation and are unconnected to time.
  (Calendar, omens, garden, map.) R25.
  **Closed by R25**: four seasons of 25 days and a weather a day (seven kinds), each a small rule of the day (damage
  types, intents, doors, burns and freezes, crits and raising, travel, the Ford, the garden and the Embalmery, Ulm's
  deeds); tomorrow's sky with the Bell Tower or a god (PR A). Festivals on day 13 (villages, sieges, the Embalmery,
  the Memorial), seasonal foe variants and the Scarecrow-thing, each god's season and Vesh's and Morrow's weather
  calls, snow freezing the Oil cauldron, the seasons' passages (PR B).
- **G35. A failed raise is a dead end.** The body is gone; Souls exist only inside a run. (Raising, Souls, gear.) R26.
  **Closed by R26**: failed raises leave spirits, carried in a lantern and banked in a Spirit Ledger; bound into gear
  they give the kind's kit as a power by slot, stronger with the bestiary's mastery; unspent Souls bank as Soul
  Essence, which empowers sockets (PR A). Spirits spent as free spells once a room, freed as wisps for a lasting
  buff, and Ledgered bosses' spirits called back with essence (PR B).
- **G36. Minions are never tested on their own.** The Reserve and the army's builds have no stage of their own. (Army,
  Reserve, commands.) R27.
  **Closed by R27**: the Bone Pit, a daily bout of your minions alone (1v1 to 3v3) against a ladder of thirty
  champions, with the hero's order before it, Pit XP that trains the Reserve, tokens for trait rerolls and champions'
  bodies (PR A); bets, rematches, a seasonal tournament, the villages' champions and the Crown of the Pit (PR B).
- **G37. The hero's deaths are pure loss.** A counter remembers them; nothing else does. (Defeat, hero, story.) R28.
  **Closed by R28**: scars from the killing blow's source (24, each a bane and a boon, at most five), healed at the
  Temple, deepened at the Apothecary with the source's trophies, ritualized with a boss's heart; the death ledger on the
  Records page with milestones at 10, 25 and 50 deaths.
- **G38. The player never defends a dungeon.** Sieges are fixed battles at the walls; the town's treasure is never at
  risk in a way the player designs against. (Town, Reserve, economy.) R29.
  **Closed by R29**: the crypt beneath, a chain of up to eight rooms under the town with posted Reserve minions and
  traps; tomb robbers, relic hunters, templars, the rival's thieves and delver heroes come every few nights for the
  treasure room's share of your gold, never on a siege night; the hero can stand watch.
- **G39. No long project that ties systems.** Progress is split across a dozen places; nothing lets the player pay one
  system's resource to improve another's rules. (Meta, Library, every system.) R30.
  **Closed by R30**: necromantic research, research points from study, Ledgered pages, torn pages, apprentices, second
  phases and secret masters; four branches of seven nodes, each node a small rule tying two systems, kept through New
  Game+.

## 3.5 Connection audit (2026-12-03, after R1-R31)

Every round from the gap list has shipped. Gaps G1-G39 are closed or reduced to tuning. The game now has 45 game
modules. This audit measures how connected they really are, using the code rather than the docs.

**Method.** For each `src/game-*.js` module, count how many other modules use at least two of its top-level names
(its functions and constants). "In" means how many systems react to this one. "Out" means how many systems this one
reads. A system with a low "in" count is an island: it reads the game but nothing reads it back. Repeat the count after
each Phase 6 round (the script is in the R32 spec's appendix).

| System (module) | In | Out | Who reads it |
|---|---|---|---|
| Bloodlines (`game-lines`) | 0 | 5 | only the core hooks that write to it |
| Why did I lose (`game-lost`) | 1 | 4 | the run journal |
| **The Bone Pit** (`game-pit`) | 1 | 7 | dawn only (the crypt borrows one helper) |
| **The crypt** (`game-crypt`) | 1 | 7 | dawn only |
| Expeditions (`game-exp`) | 2 | 8 | core, research, brewing |
| Apprentices (`game-appr`) | 2 | 9 | dawn, siege guard, the abbey |
| Nemeses (`game-nemesis`) | 2 | 7 | runs and doors |
| Grave garden (`game-garden`) | 3 | 4 | weather, kits, apprentices |
| The rival's war (`game-rival-arc`) | 3 | 10 | sieges, challenges, runs (and it ends for good) |
| Scars, valley content, builds, army, roads, modes | 4 | 3-13 | |
| Workshop, spirits, weather, siege tiers, collection, Rift | 5-12 | 5-13 | |
| Pantheon, dread, town, kits, abbey | 11-20 | 6-13 | well woven |
| Core (player, runs, data, market, town, gate rules, story) | 26-43 | 13-38 | the hub |

**What the numbers say**

1. **The newest systems hang off the core like spokes, but they don't touch each other.** The Pit, the crypt,
   apprentices, the garden and bloodlines each read the army and the town. None of them reads another spoke. A Pit
   champion is never a nemesis. Crypt intruders never come from a village. An apprentice never trains in the Pit.
2. **Too many currencies live in one system each.** Rift Shards, Pit Tokens, Soul Essence, research points, construct
   parts, spirits, ore and grain-salt each have one source, one or two sinks, and appear in only one or two modules.
   Gold, dust and trophies are the only currencies that move between systems.
3. **Five job boards overlap.** Daily orders, bounties, commissions, village favors and apprentice tasks each ask "do
   this, get that" on different screens at different times. Add the weekly rhythms (Trials, the weekly dive, the black
   market, commissions, favors, the tournament every 25 days, sieges every 7-10 days, crypt raids every 5-8 days, the
   rival) and a dawn can carry a dozen separate notices.
4. **Systems that hook into the rival lose those hooks once the rival is gone.** After the rival's war ends (R7), the
   rival is gone for good, so its stash, arch-nemesis recruiting, Early Rival and the expedition target all fell out of
   their specs.
5. **Rounds cut corners.** Most rounds list a "Not built" line in their As-built section. Some of those cuts are dead
   ends a player can see: abyssal trophies, delver gear, the tournament's heartforged line.
6. **Late systems arrive late.** In a 100-day bot game, hero forms come around day 78 and the first construct around day
   62. The abbey never opens on its own, Riftborn gear is never worn, and New Game+ (with all of ascension) is never
   played by a bot.
7. **Strong players still win rooms in one action** at late siege tiers, the Purge and the crypt. R31 tuned the numbers,
   but its notes say the late tiers need rules a one-action wave can't skip.

**Checked against the code (2026-12-03, second pass).** Three readings above needed care:

- The Pit's one "touch" is real but small. It calls `stand()` once (`PIT_VIL`: the first fair win over three village
  champions, +5 standing). The count needs two names to score a link, so it misses this. R34 builds on it rather than
  starting from zero.
- Bloodlines' 0 is literal: `lineAdd` is called from `memorialize` and `retire`, and `m.lin` is read only inside the
  module's own hooks. R35 gives it six readers.
- A crypt post can't earn kills (`mKill` checks `S.army`), so the crypt also never feeds name lines. R35 fixes it.

### Re-count after Phase 6 (R41, 2026-12-04)

The same script on main after R40 (#86): 55 game modules. The old islands are read by more systems now: the Pit, the
crypt, apprentices, nemeses, expeditions and the garden by 4 or more each; bloodlines (`game-lines`) by 3 (dead,
pantheon, story) and the rival's war by 4. Read by fewer than 3: `game-dead` (0), `game-lost` (1, runs), `game-cuts` (1,
exp), `game-pacing` (1, player), `game-board` (2), `game-fights` (2): all of them are link modules from Phase 6 that
read many systems and hook into the core, so nothing needs to read them back. The pair count fell from 335 to **312 of
465** pairs at zero. Target met for the systems; the link modules are the expected exceptions.

### New gaps (G40-G50): connections and polish

- **G40. Spokes that don't touch.** The Pit, the crypt, apprentices, the garden, bloodlines and nemeses never read each
  other. (Pit, crypt, apprentices, garden, lines, nemeses.) R34, R35. **World half closed** by R34 PR A (#72): nemeses walk the map and
  meet villages, sieges and the crypt; villages and templars reach the crypt; apprentices hold the crypt, the Pit and an
  expedition. **Pit half closed** by R34 PR B (#73): the Pit reads villages, nemeses, the crypt and dread, and
  apprentices birth nemeses. **Army half closed** by R35 (#74): bloodlines feed the garden, the Pit, the crypt,
  apprentices and nemeses, and the raise card shows the best ancestor.
- **G41. Single-system currencies.** Shards, Tokens, Essence, research points, parts, spirits, ore and grain-salt each
  have one home. (Economy.) R33. **Closed** by R33 (#71): every currency has two or more sources and sinks outside
  its home, a weekly converter that always loses value, and four research nodes paid in a second currency.
- **G42. Five job boards and a dozen rhythms.** Orders, bounties, commissions, favors and tasks overlap; dawn is a pile
  of notices. (Town, villages, apprentices, calendar.) R32. **Closed** by R32 (#70): one Board over the five sources plus
  the Inquisition's siege contracts, one dawn page that collects every dawn notice, and a week strip.
- **G43. Rival hooks lost after the war.** The rival's end cut its stash, recruiting, Early Rival and the expedition
  target. (Rival, nemeses, expeditions, ascension, villages.) R36. **Closed** by R36 (#75): after *End them* a Successor
  keeps chapter 1 (thefts and challenges) alive until beaten three times; after *Spare them* the ally works from the day
  they kneel. Arch-nemeses join the rival or the Successor and the ally hunts them; expeditions gain the thieves' cache and
  the ally's camp; Early Rival is back in ascension; with no rival left a turncoat apprentice goes to the Inquisition.
- **G44. Dead-end loot again.** Abyssal trophies, delver gear and the tournament's heartforged line were cut. (Loot,
  Tower, crypt, Pit.) R33, R37. **Partly closed** by R33 (#71): abyssal trophies forge abyssal lines, delver seals forge
  Delver pieces, and a tournament win adds a heartforged line.
- **G45. "Not built" leftovers.** Visible half-features from the As-built sections. (Many systems.) R37.
- **G46. A minion has no single story.** Bloodline, kills, name lines, garden origin, graft, avenged, Pit record and
  construct parts are scattered across six screens. (Army, Memorial, lines, garden, Pit, workshop.) R35. **Closed** by R35
  (#74): one story record per minion (`m.sty`), shown on the card, the headstone and the death screen, and kills from every source.
- **G47. Late systems come too late, NG+ is never played.** (Pacing, ascension, abbey, forms, workshop, Riftborn.) R38.
- **G48. One-action wins at the top.** Late siege tiers, the Purge, crypt raids. (Combat, sieges, crypt.) R39.
- **G49. An interface built for ten systems carries forty.** The tabs, a Town tab that is a list, Codex structure,
  naming consistency. (UI.) R40.
- **G50. Still no human playtest.** The tools exist (R15) and no log has been reviewed. (Balance.) R41.

### Pair audit (2026-12-03, after the Phase 6 specs): G51-G55

A finer count: for each **pair** of the 31 player systems (the spokes, the late kit, the town and the world modules, not
the core), count the top-level names each module uses from the other. 335 of the 465 pairs share no names either way.
R32-R41 close some of them. The rest cluster around five systems that touch almost nothing outside their own corner:

| System | Pairs at zero | Round |
|---|---|---|
| Seasons and weather (`game-wx`) | 21 | R42 |
| The Pantheon's spokes (`game-pantheon` with exp, lines, map, nemesis, pit, research, workshop) | 8 | R43 |
| Scars, corruption and forms, runes (`game-scars`, `game-phyl`, `game-builds`) | 26 / 22 / 25 | R44 |
| The Rift, Trials, the abbey (`game-rift`, `game-rival-trials`, `game-abbey`) | 24 / 14 / 19 | R45 |
| Spirits, bloodlines, Why did I lose (`game-spirit`, `game-lines`, `game-lost`) | 28 / 30 / 30 | R46 |

- **G51. The seasons stop at the gates.** The weather changes combat, walking, bodies and villages, but not the Pit,
  the crypt, expeditions, nemeses, spirits, research, corruption or the Workshop. R42. **Closed** by R42 (#76): `WX_SYS`
  gives 14 systems a season or weather rule (30 rows), read through `wxRule(sys)` and listed on the dawn page.
- **G52. The gods don't see the spokes.** No god has a deed in expeditions, bloodlines, the map, nemeses, the Pit,
  research or the Workshop. R43. **Closed** by R43 (#77): `DEEDS_SPOKE` gives each god a deed in all seven, `BOONS2` a
  second line at ranks 3 and 5, and Morrow's and the Profane's vows reach the garden, the Pit and the town day.
- **G53. The hero's marks stay on the hero.** Scars don't name their source, corruption bands and forms change combat
  only, and runes come from three late fights and crumble into dust. R44. **Closed** by R44 (#78): `game-marks.js` names
  a nemesis's scar for it and heals its bane on revenge, gives Pit fighters a Pit scar, lets each corruption band and form
  change a place outside combat, and gives runes from the tournament, the delvers and arch-nemeses (a duplicate becomes
  research points).
- **G54. The deep places pay and feed nothing back.** The Rift, the Tower, Trials and the abbey pay their own loot and
  rarely touch a gate, a village, the map or the town. R45. **Closed** by R45 (#79): `game-deep.js` opens fold doors into
  the gates, lets deep dives and par Trials move village standing, pays research for sigils and the Regalia, lets Tower
  milestones pay upkeep and apprentices' climbs count toward the abbey's key, and writes the crossed-out name as Unwritten.
- **G55. The dead are remembered five times, separately.** Spirits are only foes', the Memorial, bloodlines, the fall
  journals and the death ledger never read each other, and the journals are a third of the save. R46. **Closed** by R46
  (#80): `game-dead.js` gives a fallen Elder a spirit of its kind, lets the Memorial lay it to rest into a headstone and a
  double ancestor, makes a fall teach the bestiary, research and the Choir, carves headstones at death milestones, trims
  the journals to 40 lines, and shows every memory of a kind in one row on the Memorial.

The phase target adds: **every pair that makes sense touches**. A pair that stays at zero gets a reason in this table
(for example, the collection and the Pit: titles already count Pit wins through `T_()`).
