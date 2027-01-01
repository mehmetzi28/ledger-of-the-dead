# 3. How the systems connect

This page maps what feeds what, so new work connects systems instead of adding islands. Open gaps are numbered (G1,
G2, ...) and the roadmap names the gaps a round closes. Every gap from G1 to G56 except two is closed; the full text of
each gap, the 2026-12-03 connection audit and its re-count after phase 6 are kept in
[history/connections-to-r46.md](history/connections-to-r46.md). A new gap takes the next free number, **G57**.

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
  TOWN -->|strength, places, Reserve| ARMY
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
| Trophies | Kills | Gold, forged gear, potions, hearts | Every trophy and heart forges something (R4, R33) |
| Town buildings | Gold, dust, clears, sieges, raids, oath | Slots, Reserve growth, raise %, mana, study, kept bodies, potions, brewing, raids, devotion, siege perks | Eleven buildings to level 5 with forty specializations (R5 PR A) |
| Bounties | Tallies of any activity | Gold, salts, dust, gear | Good glue: reads many systems |
| Expeditions (R6) | Commander minions, squad roles, damage types, bonds, curses, the Tower, the bestiary (mastery), banners, the siege tier (road patrols, R102) | Gold, gear, trophies, hearts, bone dust, minion XP, the Embalmery, dread, Memorial, titles | Three steps a night and a dawn choice (G17 closed); Rally ties the Commander to every fight (G8 closed) |
| Sieges | Town levels, calendar, dread band, Bell Tower defenses, Reserve wall, guard choice, wall choice, the Throne's fall, a phylactery bound, the rival's end (R102) | Gold, dust, gear, building damage, dread, siege tier, expedition patrols | Closed by R14 (tiers, walls, works, the Purge) |
| Rival | Calendar, your army's main role, your bodies, sieges, the Reserve | Legendary, gold, page loss or fine, Reclaimed bodies, wagers, story | A five-chapter arc with an ending (R7): their gate, the Reckoning, the rival's book or an ally in NG+ |
| Trials | Throne clear, curses, tiers, seed | Gold, dust, hearts, records | Good: pays the Awakening economy |
| Faith (the pantheon) | Kills, healing, raises, trophies, Siphon, headstones, the Memorial, shrines | Boons by rank, vows, conversion, titles, story, omen forecast/call/ward, Temple chapels, dread, sieges, commissions, one rule for the night (R119) | |
| Omens | Calendar | Rule changes for a day, titles | Forecast, called and warded through the pantheon (R8) |
| Curses | Calendar, cleared gates | Harder runs, more reward, titles, bounty | Ten curses, twenty events (R13) |
| Hell Tower | Level 10, 3 clears | 12 uniques, titles, story, abyss gold | Wardens have signatures (R2); milestones pay upkeep and the abbey key (R45) |
| Rift | Level 40, Throne, sigils, the Memorial (events) | Legendaries, Riftborn gear, Rift Shards (attunement, secret hearts for the Heartforge), records, titles, story (the other half) | - |
| Titles | Tallies, records, everything | Worn bonus, inscriptions, milestones, cosmetics | Inscriptions and cosmetics (R16) |
| Memorial | Shattered and raid-fallen minions | Honour buff, headstones, mausoleums | Strong emotional link |
| Story and pages | Clears, milestones, page drops (Tower wardens most of all, R102) | Lore, rival stakes | Seven acts, the abbey, the Hunger and a chosen ending (R3) |
| NG+ | Throne clear | A new cycle with carried knowledge and ascension rules that touch gates, doors, town, omens, market and army | Fifteen ascension rules picked per cycle (R10); bots play three cycles (R38) |
| Valley map and roads (R19) | Watches, steps, fog, the season | Sites, encounters, nemesis walks, travel to every place | The game's places are a map you walk |
| Villages (R20) | Sieges, dread, graveyards, pilgrims, shrines, deep dives | Standing, a stall, tribute, weekly favors, bodies, crypt intruders | |
| Phylactery and forms (R21, R44) | Bosses raised, dark skills, altars, restraint, burial | Corruption bands, forms, changes in places outside combat | |
| Bone workshop (R22) | Parts from trophies and bodies | Constructs | First construct pulled earlier by R38 |
| Bloodlines and the garden (R23, R35, R46) | Fallen and retired Elders, planted bodies, weather | Heirs, ancestors, garden-grown minions, one story per minion | Read by the dead, the pantheon and the story (R46) |
| Apprentices (R24) | Library, tasks | Farming, study, garden, walls, the Tower, the crypt, the Pit, succession | |
| Seasons and weather (R25, R42) | The calendar | A rule in 14 systems (`WX_SYS`), shown on the dawn page and the field | |
| Spirits (R26, R46) | Failed raises, fallen Elders | The Spirit Ledger, soulbinding, headstones | The biggest single system in the bot (04-balance) |
| Bone Pit (R27, R34) | Your minions alone, Pit tokens | Ranks, tournaments, Pit scars, runes, village standing | |
| Scars (R28, R44) | The killing blow's source | A bane and a boon each; revenge heals a nemesis's scar | |
| Crypt beneath (R29, R34) | Posted Reserve minions, traps, villages, templars | Bodies, kills, research, siege help | |
| Research (R30) | Study, Ledgered pages, torn pages, apprentices, sigils | A tree that touches every system | |
| The purse (R33) | Every side currency | A converter and two exits each outside its home | G41 closed |
| Day planner and contract board (R32) | Orders, bounties, commissions, favors, tasks | One dawn page and one board | G42 closed |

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
- **Every spoke touches another** (R34, R35): nemeses walk the map and meet villages, sieges and the crypt; apprentices
  hold the crypt and the Pit and can birth nemeses; bloodlines feed the garden, the Pit, the crypt and apprentices.
- **One memory of the dead** (R46): spirits, headstones, bloodlines and the fall journal read each other and show in one
  row on the Memorial.
- **Side currencies travel** (R33): every currency has a way out of its home system through the purse.
- **The Inquisition watches everything you become** (R102): the Throne of Ash broken, a phylactery bound and the rival
  ended each count as a held siege, so the siege tiers and the Purge follow the story; the higher the tier, the harder
  its patrols make every expedition's Approach.
- **Every activity feeds the night** (2026-12-24): each gives one thing only it gives, and three of them change the next night
  ([18-one-night](systems/18-one-night.md)). An activity that would pay only gold and XP gets such a thing first.
  Since R119 each gate's run, each held room and your god bring one too, and the day's buttons show it.
- **A night costs the army** (true on the screen only since R119): whoever is burnt or broken there is gone from the army for good, and whoever is taken waits in the cells.
- **The climb opens the last door** (R102): a torn page every 2 levels, wardens' pages and the Tower floor together turn
  the abbey's deep key late in a first game (day ~77-98 for the full bot).

## 3.4 Open gaps

| Gap | What is weak | Systems | Status |
|---|---|---|---|
| G10 | **Late gold outruns the sinks for a player who ignores the side systems.** The full bot ends a game with ~14k gold (target 10-20k), but the market bot, which skips the side sinks, averages 38-45k (median 14-19k). | Economy, town, Awakening | Reduced by R4 and R33. Watch it; see B3 in [04-balance.md](04-balance.md). |
| G50 | **No human has played and logged a game.** Every number in 04-balance comes from bots. The play log and its replay exist (R15) and wait for a log. Since 2026-12-26 it holds nights too, a new game asks once whether to keep it, and *Report a problem* puts it in the file a player sends. | Balance | Open: nobody has played with it yet. Needs Mehmet's play log; see B6. |

## 3.5 Closed gaps

| Gap | What was missing | Closed by |
|---|---|---|
| G1 | Foe kinds have no identity | R1 PR B (#10): sixteen foe kits |
| G2 | Strong players alpha-strike | R1 PR B (#10), R2, R39 (#84): kits, boss kits, ranks and phase gates |
| G3 | Bosses have one move | R2 (#11, #12): move sets, twists, hazards, secret-master kits, warden signatures |
| G4 | No damage types | R1 PR A (#9): five types, place profiles, resistances |
| G5 | Outgrown content is slow | R1 PR B (#10): Sweep |
| G6 | The Reserve is only storage | R5 PR A (#17): the Charnel Yard trains it; Yard minions hold the wall |
| G7 | Most minions cannot use gear | R12 (#30, #31): charms, gear-bearer uniques, Elder actives, the Hexer |
| G8 | Commander only matters for raids | R6 (#19): Rally in battle |
| G9 | Hero power vs army strength | Command (#5): the hero draws on the army's power |
| G11 | Some loot is dead-end | R4 PR A (#15), R5 PR A (#17): heart-forging, Tower forge |
| G12 | The town is small and finishes early | R5 PR A (#17): eleven buildings to level 5, forty specializations |
| G13 | The daily quest is not a choice | R5 PR B (#18): daily orders |
| G14 | Consumables are thin | R4 PR B (#16): brewing, belt, run prep |
| G15 | The town's fear has no memory | R5 PR B (#18): dread and its bands |
| G16 | The story has no ending | R3 (#13, #14): act VI, Vane Abbey, the Hunger, the last page |
| G17 | Raids are one dice roll | R6 (#19): expeditions |
| G18 | Faith is a binary with a static buff | R8 (#22, #23): five gods, devotion, vows, boons |
| G19 | The rival has no arc | R7 (#20, #21): five chapters and an ending |
| G20 | Omens are weather, not choices | R8 (#22, #23), R13 (#32, #33): forecast, call and ward; omens in events |
| G21 | New Game+ is the same content harder | R3, R10 (#26, #27), R38 (#83): ascension rules, cycles played |
| G22 | The Rift only scales | R9 (#24, #25): sigils, guardians, Rift Shards, Riftborn gear |
| G23 | Sieges never change | R14 (#34, #35): five tiers, walls, works, the Purge |
| G24 | Curses and events repeat | R13 (#32, #33): ten curses, twenty events |
| G25 | Hero builds are narrow | R11 (#28, #29): five skills a path, runes, ultimates |
| G26 | Titles are mostly a list | R16 (#38, #39): inscriptions, cosmetics |
| G27 | Balance is measured only by bots | R15 PR B (#37): the play log and its replay (no human log yet: G50) |
| G28 | The valley is a list, not a place | R19 (#44, #45): the valley map |
| G29 | The living are faceless | R20 (#46, #47): villages |
| G30 | Power has no personal cost | R21 (#48, #49): corruption and forms |
| G31 | Minions can be shaped but never designed | R22 (#50, #51): the bone workshop |
| G32 | A fallen minion's line ends | R23 (#52, #53): bloodlines and the garden |
| G33 | The keeper does everything personally | R24 (#54, #55): apprentices |
| G34 | The year is flat | R25 (#56, #57): seasons and weather |
| G35 | A failed raise is a dead end | R26 (#58, #59): spirits |
| G36 | Minions are never tested on their own | R27 (#60): the Bone Pit |
| G37 | The hero's deaths are pure loss | R28 (#61): scars |
| G38 | The player never defends a dungeon | R29 (#62): the crypt beneath |
| G39 | No long project that ties systems | R30 (#62): research |
| G40 | Spokes that don't touch | R34 (#72, #73), R35 (#74) |
| G41 | Single-system currencies | R33 (#71): the purse |
| G42 | Five job boards and a dozen rhythms | R32 (#70): one board, one dawn page |
| G43 | Rival hooks lost after the war | R36 (#75): the Successor, the ally |
| G44 | Dead-end loot again | R33 (#71), R37 (#81, #82) |
| G45 | "Not built" leftovers | R37 (#81, #82) |
| G46 | A minion has no single story | R35 (#74): one story record per minion |
| G47 | Late systems come too late, NG+ is never played | R38 (#83): pacing, bots play NG+ |
| G48 | One-action wins at the top | R39 (#84): ranks, phase gates, a three-wave Purge |
| G49 | An interface built for ten systems carries forty | R40 (#85, #86): five homes; then phase 8 native screens (#114-#139) |
| G51 | The seasons stop at the gates | R42 (#76): `WX_SYS` |
| G52 | The gods don't see the spokes | R43 (#77): `DEEDS_SPOKE`, `BOONS2` |
| G53 | The hero's marks stay on the hero | R44 (#78): `game_marks.gd` |
| G54 | The deep places pay and feed nothing back | R45 (#79): `game_deep.gd` |
| G55 | The dead are remembered five times, separately | R46 (#80): `game_dead.gd` |
| G56 | A day run, a held room and a god bring nothing to the night | R119 (#346): `L_GamePack.SUPPLY`, `GODS`, `_gift` |

## 3.6 How to check the connections

Count, for each rules module (`godot/game/game_*.gd`), how many other modules use at least two of its top-level names.
"In" is how many systems react to it, "out" how many it reads. A system read by fewer than three others is an island
unless it is a link module (the phase 6 modules such as `game_dead`, `game_lost`, `game_cuts`, `game_pacing`,
`game_board` and `game_fights` read many systems and hook into the core, so nothing needs to read them back). The finer
check counts pairs of the 31 player systems that share no names; after phase 6, 312 of 465 pairs were at zero, each
with a reason. Run the count again after any round that adds a system or a currency, and add a gap here for each new
island.
