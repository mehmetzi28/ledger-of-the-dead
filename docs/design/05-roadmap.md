# 5. Roadmap

Everything worth adding, improving or connecting, grouped into big rounds and ordered by priority. Each round is a
substantial feature or rework; small fixes ride along inside one. Rounds name the gaps they close (G-numbers from
[03-connections.md](03-connections.md)) and the balance problems they address (B-numbers from
[04-balance.md](04-balance.md)).

**How to read a round**

- **Goal**: the one-sentence promise to the player.
- **Closes**: gaps and balance problems.
- **Scope**: what gets built. Names are working names.
- **Connects**: the systems it ties together.
- **Done when**: the measurable bar, mostly bot numbers.
- **Needs**: rounds that should ship first. **Size**: L (one PR, a few days) or XL (may split into two PRs).

**Priority order at a glance**

| # | Round | Priority | Closes | Needs | Size | Spec |
|---|---|---|---|---|---|---|
| R0 | Hero power scales with army strength | Shipped (#5) | G9, B8 | | L | |
| R1 | Every foe is a puzzle: foe kits and damage types | Shipped (#9, #10) | G1, G2, G4, G5, B1, B2, B5 | | XL | [spec](rounds/R01-foe-kits-and-damage-types.md) |
| R2 | Masters worth remembering: boss kits | Shipped (#11, #12) | G3, G11 (part) | R1 | XL | [spec](rounds/R02-boss-kits.md) |
| R3 | The end of the book: the seventh gate and the ending | Shipped (#13, #14) | G16, G21 (part) | R2 helps | XL | [spec](rounds/R03-the-end-of-the-book.md) |
| R4 | Gold that means something: late economy and crafting | Shipped (#15, #16) | G10, G11, G14, B3 | | L | [spec](rounds/R04-late-economy-and-crafting.md) |
| R5 | The necropolis grows: town expansion and the town's dread | Shipped (#17, #18) | G6, G12, G13, G15, B7 | R4 helps | XL | [spec](rounds/R05-the-necropolis-grows.md) |
| R6 | Expeditions: raids rework and Commanders in battle | Shipped (#19) | G17, G8 | R5 | L | [spec](rounds/R06-expeditions.md) |
| R7 | The rival's war: an arc with an ending | Shipped (#20, #21) | G19 | R2 | L | [spec](rounds/R07-the-rivals-war.md) |
| R8 | The pantheon: faith rework, gods and omens | Shipped (#22, #23) | G18, G20 | R5 | L | [spec](rounds/R08-the-pantheon.md) |
| R9 | Rift sigils and Riftborn gear | Shipped (#24, #25) | G22, B4 | R2 | L | [spec](rounds/R09-rift-sigils.md) |
| R10 | Ascension: New Game+ rework | Shipped (#26, #27) | G21 | R3 | L | [spec](rounds/R10-ascension.md) |
| R11 | Hero builds 2.0 | Shipped (#28, #29) | G25, B2 | | L | [spec](rounds/R11-hero-builds.md) |
| R12 | Army roles 2.0: charms, minion actives, a fifth role | Shipped (#30, #31) | G7, G8 | R1 | XL | [spec](rounds/R12-army-roles.md) |
| R13 | Nemeses and a living valley: content pack | Shipped (PR A #32, PR B #33) | G24, G20 | R1 | L | [spec](rounds/R13-nemeses-and-content.md) |
| R14 | Sieges 2.0: the Inquisition escalates | Shipped (PR A #34, PR B #35) | G23 | R5 | L | [spec](rounds/R14-sieges-2.md) |
| R15 | Modes and playtest logs | Shipped (PR A #36, PR B #37) | G27, B6 | | L | [spec](rounds/R15-modes-and-logs.md) |
| R16 | Titles and collection 2.0 | Shipped (#38, #39) | G26 | | L | [spec](rounds/R16-titles-and-collection.md) |
| R17 | Presentation: music, stage, art | Shipped (#40, #41) | | R1, R2 | L | [spec](rounds/R17-presentation.md) |
| R18 | UX and onboarding pass | Shipped (#42, #43) | | after any 3 rounds | L | [spec](rounds/R18-ux-and-onboarding.md) |
| R19 | The valley map: roads, sites and travel | Shipped (#44, #45) | G28 | | XL | [spec](rounds/R19-the-valley-map.md) |
| R20 | Villages of the living: trade, tribute and fear | Shipped (#46, #47) | G29 | R5 | L | [spec](rounds/R20-villages-of-the-living.md) |
| R21 | The phylactery: corruption and the hero's transformation | Shipped (#48, #49) | G30 | | L | [spec](rounds/R21-the-phylactery.md) |
| R22 | The bone workshop: constructs built from parts | Shipped (#50, #51) | G31 | R4 helps | L | [spec](rounds/R22-the-bone-workshop.md) |
| R23 | Bloodlines and the grave garden | Shipped (#52, #53) | G32 | R5 | L | [spec](rounds/R23-bloodlines-and-the-grave-garden.md) |
| R24 | Apprentices: a school of the Ledger | Shipped (#54, #55) | G33 | R5 | L | [spec](rounds/R24-apprentices.md) |
| R25 | Seasons and weather | Shipped (#56, #57) | G34 | | L | [spec](rounds/R25-seasons-and-weather.md) |
| R26 | Spirits and soulbinding | Shipped (#58, #59) | G35 | R1 | L | [spec](rounds/R26-spirits-and-soulbinding.md) |
| R27 | The Bone Pit: minion duels and tournaments | Shipped (#60) | G36 | | L | [spec](rounds/R27-the-bone-pit.md) |
| R28 | Scars: what death leaves on the hero | Shipped (#61) | G37 | | L | [spec](rounds/R28-scars.md) |
| R29 | The crypt beneath: tomb robbers and a dungeon to defend | Shipped (#62, with R30) | G38 | R5 | XL | [spec](rounds/R29-the-crypt-beneath.md) |
| R30 | Necromantic research: a tree that ties everything | Shipped (#62, with R29) | G39 | R5 | L | [spec](rounds/R30-necromantic-research.md) |
| R31 | Full balance pass, after every round is built | Shipped (#63) | B1 and the bands in 04-balance | R1-R30 | L | below |
| R32 | One dawn, one board: the day planner and the contract board | Shipped (#70) | G42 |  | L | [spec](rounds/R32-one-dawn-one-board.md) |
| R33 | One purse: currencies that travel, loot that finishes | Shipped (#71) | G41, G44 |  | L | [spec](rounds/R33-one-purse.md) |
| R34 | The spokes touch: the Pit, the crypt, apprentices and nemeses in one valley | Shipped (#72, #73) | G40 | R32 | XL | [spec](rounds/R34-the-spokes-touch.md) |
| R35 | A minion's story: one record from raising to the Memorial | Shipped (#74) | G46, G40 | R34 helps | L | [spec](rounds/R35-a-minions-story.md) |
| R36 | After the rival: the hooks a finished war left behind | Shipped (#75) | G43 | R34 | L | [spec](rounds/R36-after-the-rival.md) |
| R37 | Finish the cuts: the "Not built" lines | Shipped (#81, #82) | G45, G44 | R33, R34 | L | [spec](rounds/R37-finish-the-cuts.md) |
| R38 | Pacing the long game: when each system arrives, and New Game+ played | Shipped (#83) | G47 | R32-R37, R42-R46 | L | [spec](rounds/R38-pacing-the-long-game.md) |
| R39 | Fights one action can't skip: the top of the curve | Shipped (#84) | G48, G2 | R34 | L | [spec](rounds/R39-fights-one-action-cant-skip.md) |
| R40 | An interface for forty systems | Shipped (#85, #86) | G49 | R32, R33, R35, R38 | XL | [spec](rounds/R40-an-interface-for-forty-systems.md) |
| R41 | The second balance pass, with a human playtest | Shipped (#87) | G50, B6 | R32-R40, R42-R46 | L | [spec](rounds/R41-second-balance-pass-and-playtest.md) |
| R42 | Every season, everywhere: the weather reaches the newest systems | Shipped (#76) | G51 | R32, R34 | L | [spec](rounds/R42-every-season-everywhere.md) |
| R43 | The gods in every house: devotion reaches the spokes | Shipped (#77) | G52 | R34, R35 | L | [spec](rounds/R43-the-gods-in-every-house.md) |
| R44 | The hero's marks: scars, corruption, forms and runes in the valley | Shipped (#78) | G53 | R33, R34 | L | [spec](rounds/R44-the-heros-marks.md) |
| R45 | The deep places open outward: the Rift, the Tower, the Trials and the abbey | Shipped (#79) | G54 | R33, R34 | L | [spec](rounds/R45-the-deep-places-open-outward.md) |
| R46 | The dead remember: spirits, headstones, bloodlines and the fall journal as one memory | Shipped (#80) | G55 | R35, R45 | L | [spec](rounds/R46-the-dead-remember.md) |

The order is a recommendation, not a queue: pick the highest round whose needs are met, unless a later one fixes
something that hurts more right now.

## Phases

The rounds fall into seven phases. Phase 5 rounds are new systems; they can be picked earlier when their needs are met
and one fits what the game needs most at the time. A phase is done when its rounds have shipped and 04-balance.md shows its numbers.

| Phase | Rounds | The game after it |
|---|---|---|
| **1. Fights worth reading** | R0, R1, R2 | every foe and boss has a kit and a damage type; rooms last a few actions; bosses are remembered |
| **2. A game with an end** | R3, R4, R5 | the book ends with a choice; late gold, trophies and hearts all buy something; the town grows all game and fears you |
| **3. Systems that talk** | R6-R12 | raids, the rival, faith, the Rift, NG+, hero builds and army roles each tie into three or more other systems |
| **4. A finished game** | R13-R18 | content depth, modes, collection, music and art, and a UX pass over everything |
| **5. New systems** | R19-R30 | the valley becomes a place with villages, seasons and a crypt to defend; the hero can be corrupted and scarred; minions can be designed, bred, trained in a pit and succeeded by apprentices; a research tree ties it all |
| **6. Connect and polish** | R32-R46 | no new systems (Mehmet, 2026-12-03): one dawn and one board, currencies that travel, the newest systems wired to each other, one story per minion, the rival's leftover hooks, the seasons, gods, the hero's marks, the deep places and the dead woven through every system, the cut features finished, the late kit brought earlier and New Game+ measured, top fights with rules, an interface organized into five homes, then a second balance pass with a human playtest |
| **7. The Godot game** | R47-R54 | Godot is the game (2026-12-14, see [07-godot.md](07-godot.md)): the rules, data, pages, Turkish, tests and bots rewritten in GDScript, each stage checked against the JavaScript rules, then the JavaScript removed |
| **8. Native screens** | R55- | the busiest pages drawn by Godot itself from the rules' data (cards, icons, coins, counts) instead of from the web game's HTML, one home at a time |

## Dependencies

```mermaid
graph LR
  R0[R0 hero vs army] --> R11
  R1[R1 foe kits, types] --> R2[R2 boss kits]
  R1 --> R12[R12 army roles 2.0]
  R1 --> R13[R13 nemeses, content]
  R2 --> R3[R3 seventh gate, ending]
  R2 --> R7[R7 rival's war]
  R2 --> R9[R9 Rift sigils]
  R2 --> R17[R17 presentation]
  R1 --> R17
  R4[R4 late economy] --> R5[R5 town, dread]
  R5 --> R6[R6 expeditions]
  R5 --> R8[R8 pantheon]
  R5 --> R14[R14 sieges 2.0]
  R3 --> R10[R10 ascension]
  R11[R11 hero builds 2.0]
  R15[R15 modes, logs]
  R16[R16 titles 2.0]
  R18[R18 UX pass]
  R5 --> R20[R20 villages]
  R19[R19 valley map] --> R20
  R5 --> R23[R23 bloodlines, garden]
  R5 --> R24[R24 apprentices]
  R5 --> R29[R29 the crypt]
  R5 --> R30[R30 research]
  R1 --> R26[R26 spirits]
  R4 --> R22[R22 bone workshop]
  R22 --> R29
  R26 --> R29
  R6 --> R24
  R21[R21 phylactery]
  R25[R25 seasons] -.-> R19
  R25 -.-> R23
  R27[R27 Bone Pit]
  R28[R28 scars]
  R32[R32 one board] --> R34[R34 spokes touch]
  R33[R33 one purse] --> R37[R37 finish the cuts]
  R34 --> R37
  R34 --> R36[R36 after the rival]
  R34 -.-> R35[R35 a minion's story]
  R34 --> R39[R39 top fights]
  R35 --> R40[R40 interface]
  R32 --> R40
  R33 --> R40
  R37 --> R38[R38 pacing, NG+]
  R36 --> R38
  R38 --> R40
  R34 --> R42[R42 seasons everywhere]
  R34 --> R43[R43 gods in every house]
  R34 --> R44[R44 the hero's marks]
  R34 --> R45[R45 the deep places]
  R35 --> R46[R46 the dead remember]
  R45 --> R46
  R42 --> R38
  R43 --> R38
  R44 --> R38
  R46 --> R38
  R34 --> R41[R41 balance pass 2]
  R37 --> R41
  R38 --> R41
  R39 --> R41
  R40 --> R41
```

Solid arrows are hard needs (the later round uses code the earlier one adds); dotted arrows are hooks that make the
later round richer. R3 can ship before R2 with the fallback
moves in its spec; R5 can ship before R4 with its Apothecary limited to potions.

## Which systems each round touches

A round that touches many systems is a connecting round; the matrix shows where the game's links will come from.
**●** builds the system, **○** connects to it.

| System | R1 | R2 | R3 | R4 | R5 | R6 | R7 | R8 | R9 | R10 | R11 | R12 | R13 | R14 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Combat | ● | ● | ○ | ○ | | ○ | | ○ | ○ | ○ | ● | ● | ○ | ○ |
| Foes and bestiary | ● | ○ | ● | | ○ | ○ | | | ○ | ○ | | ○ | ● | ● |
| Bosses | ○ | ● | ● | ○ | | | ○ | ○ | ● | ○ | | | | ● |
| Army and traits | ○ | | ○ | | ● | ○ | ○ | ○ | ○ | ○ | | ● | ○ | |
| Gear and crafting | ○ | ○ | ○ | ● | ○ | | ○ | | ● | ○ | ○ | ● | | |
| Economy | | | | ● | ● | ○ | | | | | | | | ○ |
| Town and Reserve | | | | ○ | ● | ○ | | ○ | | ○ | ○ | | ○ | ● |
| Sieges | ○ | ○ | | | ● | ○ | ● | ○ | | | | | | ● |
| Raids | ○ | | | ○ | ○ | ● | ○ | | | | | | | |
| Faith and omens | ○ | | ○ | | ○ | | | ● | | | | | ● | ○ |
| Story and endings | | ○ | ● | | | | ● | ○ | ○ | ● | | | ● | ● |
| Tower, Rift, Trials | ○ | ● | ○ | ● | | ○ | | | ● | | ○ | | | |
| Rival | | ● | ○ | | ○ | ○ | ● | | | ○ | | | ○ | |
| Memorial | ○ | | ● | | | | | ○ | | | | ● | ○ | |
| NG+ | | | ● | | | | ○ | | | ● | | | | |


**Phase 5 rounds** (new systems):

| System | R19 | R20 | R21 | R22 | R23 | R24 | R25 | R26 | R27 | R28 | R29 | R30 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Combat | ○ | | ● | | | | ○ | ○ | ● | ○ | ● | ○ |
| Army and traits | | ○ | ○ | ● | ● | ○ | | ○ | ● | | ○ | ○ |
| Hero | | | ● | | | | | | | ● | | ○ |
| Raising and corpses | ○ | ○ | ○ | ○ | ● | | ○ | ● | | | ○ | ○ |
| Gear and crafting | | ○ | | ● | | | | ● | ○ | | ○ | |
| Economy | ○ | ● | | ○ | | ○ | | | ○ | | ● | ○ |
| Town and Reserve | | ○ | ○ | ● | ● | ● | | ○ | ● | ○ | ● | ● |
| Sieges | ○ | ○ | ○ | ○ | | ○ | ○ | | | ○ | ○ | ○ |
| Faith and omens | ○ | ○ | ○ | | ○ | ○ | ● | ○ | | ○ | | ○ |
| Story and endings | ● | ● | ● | | | ● | ○ | | | ○ | | |
| Map and travel | ● | ○ | | | | | ○ | | | | | ○ |
| Memorial | | | | ○ | ● | ○ | | | | | | |
| Rival | ○ | | | | | ○ | | | ○ | | ○ | |

## Every idea

[06-idea-catalogue.md](06-idea-catalogue.md) lists every add, improve and connect idea per system with an ID and its
round. Ideas marked **free** are not in a round yet; pick them up as ride-alongs.

---

---

## P1: the next five rounds

### R1. Every foe is a puzzle: foe kits and damage types
**Full spec**: [R01-foe-kits-and-damage-types.md](rounds/R01-foe-kits-and-damage-types.md).
**Goal**: every kind of foe fights in its own way, so reading a room and choosing answers matters in every fight, not
just boss rooms.
**Closes**: G1, G2, G4, G5; B1, B2, B5.

**Scope**
- **Damage types**: physical, frost, fire, rot and shadow. Every source gets one: Strike and Bone Spear physical; Soul
  Siphon, Reap and blight shadow; Grave Chill frost; Corpse Explosion and poison rot; Cinder Wave and burns fire. Minion
  hits take their trait's type (Rimeborn frost, Cinderborn fire, Venomous and Necrotic rot), else physical.
- **Resistances and weaknesses per gate and per kind**, small and readable (weak +25%, resist -25%, immune only on a few
  bosses): the Ashen Barrow resists fire and is weak to frost, the Sunken Crypt's drowned dead are weak to fire, the
  Hollow Cathedral's choir resists shadow, the Iron Orchard's iron is weak to rot, and so on.
- **Foe kits**: each of the 42 gate foes and 8 Tower foes gets one behavior from a pool of about 16, shown on its card:
  shield-bearer (guards the weakest ally), ambusher (opens on your back row), mana thief, grave-caller (raises a fallen
  foe once), pack hunter (stronger per living kin), bomber (bursts on death), sapper (breaks your ward), skirmisher
  (steps to the back row when hurt), bulwark stance (armor up every other turn), hexer, marker (marks a minion for
  focus fire), mender-priest (cleanses foes), burrower (untargetable for a turn), reflector, frenzy (faster when allies
  fall), banner-bearer (buffs the room while alive). Two foes of the same role in one gate never share a kit.
- **Bestiary**: Studied shows the kit's name, Known its rules and the kind's weakness, Mastered the numbers, Ledgered the
  best answer. Doors show kits as far as door sight reaches.
- **Corpse conditions**: a foe killed by its weakness rises "Undone" (a new death trait that inherits a weaker copy of
  its kit), linking kits to the army.
- **Gear and affixes**: resistance and "+% type damage" bonus lines; elite affixes gain typed variants (Frost-touched,
  Burning).
- **Sweep** (G5): on Normal, a cleared gate whose rooms the hero's modeled strength far outclasses can be swept: the run
  resolves at once with its full loot and reduced XP (the farming falloff already applies), so outgrown farming costs one
  click, not twenty.
- Teach the bot to answer kits (focus shield-bearers, ward before sappers, kill bombers away from the front row).

**Connects**: combat, bestiary, doors, corpse conditions, traits, gear lines, affixes, omens (Eclipse already boosts
shadow; Iron Rain and Soul Storm get type hooks), Trials.
**Done when**: at the Recommended level a gate room lasts 2-4 player actions for the `market` bot (it is ~1 now when
ahead); gate clears back near 85% (retune `DIFF` down where kits add danger); stat builds within 4 points on gates and
Constitution within 5 floors in the Tower; Sweep used on outgrown gates by the bot with no change to gate rates.
**Size**: XL (damage types and resistances, then kits).

### R2. Masters worth remembering: boss kits
**Full spec**: [R02-boss-kits.md](rounds/R02-boss-kits.md).
**Goal**: every boss, warden and secret master is a fight with its own moves, phases and answers.
**Closes**: G3, part of G11.

**Scope**
- **Gate bosses**: three moves each (the signature plus two), and a phase two of their own instead of the shared
  Sundering Blow. Examples: the Rat King's court grows a rat for each Swarm left alive; the Crypt Warden locks a minion
  behind the Bone Wall; the Ember Knight's burning ground punishes the front row; the Bishop of Teeth turns your Silence
  into a choir that heals; the Orchard Mother's seedlings mature into vanguards; the Pale Sovereign's Decree names one of
  your minions and executes it unless guarded.
- **Secret masters** with their own kits: the Plague Matriarch's brood, the Drowned Abbot's rising tide (a turn counter),
  the Cinder Wyrm's breath line, the Choir Eternal's verses, the Rootking's regrowth, the Nameless Sovereign copying your
  last skill.
- **Tower wardens**: ten signature moves of their own (the Gate Hound's three heads act as three intents, the Duke of
  Chains chains a minion, the Pale Executioner marks a target for execution, the Hollow Seraph's halo reflects...).
- **Boss damage types and resistances** from R1; arena hazards shown on the boss card.
- **The rival** fights with moves drawn from the roles of the bodies they stole, so their thefts change the duel.
- **Hearts**: each boss's heart gets a second use beyond Awakening (a heart-forged item line, see R4).
- Bestiary Ledgered shows the whole kit and its answers; defeat recaps name kit moves.

**Connects**: combat, bestiary, rival, Tower, secret masters, Awakening, crafting, presentation (arenas).
**Done when**: each boss fight averages 4-7 turns at the Recommended level; boss room clears stay at the gate's target;
the Tower curve and rival win rate stay in their target bands.
**Needs**: R1 (damage types). **Size**: XL (gate bosses and rival, then wardens and secret masters).

### R3. The end of the book: the seventh gate and the ending
**Full spec**: [R03-the-end-of-the-book.md](rounds/R03-the-end-of-the-book.md).
**Goal**: the story the Ledger has been telling ends with a real choice and a final place to fight for it.
**Closes**: G16, part of G21.

**Scope**
- **Vane Abbey**, a seventh gate beneath the drowned chapel, opening once the Throne has fallen, the Tower's floor 100 is
  taken and the twentieth page is found (or all six secret masters slain, so a player has two routes). New foes (the
  plague year's dead, Oswin's brothers), its own set, unique and boss: **the Hunger**, the thing Oswin gave a shape to.
- **The choice** after the Hunger falls: **Close the book** (write your own name: an epilogue, the dead sleep, the save is
  marked Closed, and a New Game+ "The Quiet Valley" begins with gentler gates but no raising until the first clear) or
  **Keep writing** (the book stays open: a New Game+ "The Keeper's Cycle" begins, carrying one Ledger inscription, a
  permanent small perk chosen from your deeds). Both endings have their own title and passages, and the Records keep the
  day and cycle you ended on.
- **Act VI** passages for the abbey and both endings; the rival appears at the end if R7 has shipped.
- Floor 100 of the Tower and the twentieth page get mechanical weight: they are the abbey's keys.

**Connects**: story, pages, Tower, secret masters, NG+, titles, records, rival.
**Done when**: a `full` bot can reach and clear the abbey in a long game (measure the day it does), the boss sits on the
gate curve (~80% at its Recommended level), both endings start a valid New Game+ and survive save round trips.
**Needs**: R2 makes the final boss richer but is not required. **Size**: XL.

### R4. Gold that means something: late economy and crafting
**Full spec**: [R04-late-economy-and-crafting.md](rounds/R04-late-economy-and-crafting.md).
**Goal**: late gold, trophies and hearts always have something worth buying, and every kind of loot has a use.
**Closes**: G10, G11, G14; B3.

**Scope**
- **Heart-forging** (the Forge): boss and warden hearts plus gold and dust forge a legendary of your choice of slot with
  two bonus lines you pick from that boss's themed list; secret-master hearts add a third line or a minor power.
- **Tower trophies** forge Tower-tier gear; abyssal floors past 100 pay abyssal trophies for the same.
- **Consumables 2.0** (brewing from specific trophies): weapon oils (a damage type for a run), incense (raise chance for a
  run), bone charms (one-shot effects: an extra order, a free Retry, a guaranteed elite door), war banners for raids. Belt
  upgrades (three to five slots).
- **The income curve**: kill gold grows more slowly past the Throne; open-ended sinks (heart-forging, consumables,
  commissions, town upkeep from R5) take over from capped ones. Keep the measured Awakening and headstone spending.
- **Commissions**: the town posts orders for specific trophies or gear (gold and town standing, see R5).
- **Market**: a weekly black-market stall that trades dust, hearts and abyssal trophies.

**Connects**: trophies, bosses, Tower, secret masters, market, Awakening, combat (consumables), raids (banners), town.
**Done when**: `full` bot gold held at day 100 ~10-20k (from ~35k) with most lifetime gold spent; every trophy kind has
at least one use besides selling; `full` stays 1-3 points over `market`.
**Size**: L.

### R5. The necropolis grows: town expansion and the town's dread
**Full spec**: [R05-the-necropolis-grows.md](rounds/R05-the-necropolis-grows.md).
**Goal**: the town keeps growing all game, every building changes how you play, and the living react to what you do.
**Closes**: G6, G12, G13, G15; B7.

**Scope**
- **New buildings** (to about ten): the **Charnel Yard** (benched Reserve minions train and earn XP each day), the
  **Library** (faster bestiary study, research projects, stat respec), the **Embalmery** (keep one body per run to raise
  later), the **Bell Tower** (siege warning and wall defenses), the **Apothecary** (R4's consumables), the **War Room**
  (R6), the **Temple** (R8). Existing buildings go to five levels with a choice of specialization at levels 3 and 5.
- **Dread**: a town meter moved by sieges won and lost, raising near town, oaths, commissions and tithes. Low dread: better
  prices and gentler sieges; high dread: bigger sieges, harder market, but plunder and fear-driven events.
- **Daily orders** replace the fixed daily quest: pick one of three each dawn (a gate, a role to raise, a style of win),
  each paying a different reward (a stat point, dust, standing).
- **Upkeep**: higher building levels cost a little gold each dawn, a soft sink that scales with the town.
- Every building lends a siege perk (extend `SIEGE_PERK`).

**Connects**: town, Reserve, sieges, raids, faith, bestiary, economy, calendar, events.
**Done when**: the Reserve's minions grow while benched; the town has something to build through day 100; daily order
choice measurably varies between bots; sieges held stays 80-87% with dread in play.
**Needs**: R4 helps (Apothecary, upkeep). **Size**: XL (buildings and the Yard, then dread and orders).

---

## P2: rounds after that

### R6. Expeditions: raids rework and Commanders in battle
**Full spec**: [R06-expeditions.md](rounds/R06-expeditions.md).
**Goal**: sending your dead out is a plan with choices, and a Commander matters in every fight.
**Closes**: G17, G8.
**Scope**: raids become expeditions of one to three nights against any cleared gate on any cleared difficulty, a cursed
gate, a Tower floor band, a hunt for one kind (its trophies and hearts) or the rival's stash (with R7); dawn reports offer
a choice (press on, come home, take the risky path); squad roles and damage types against the target's kits change the
odds; a Commander in your army grants a free **Rally** order once per room; the War Room building (R5) adds squad size and
intel. **Connects**: raids, Commander, town, bestiary, kits, economy, rival. **Done when**: raids won stays ~75-80% with
choices; expeditions are worth about as much as a watch spent fighting; Rally changes room outcomes measurably.
**Needs**: R5 (War Room). **Size**: L.

### R7. The rival's war: an arc with an ending
**Full spec**: [R07-the-rivals-war.md](rounds/R07-the-rivals-war.md).
**Goal**: the rival becomes a story with stakes that builds to a final reckoning.
**Closes**: G19.
**Scope**: an escalating arc (thefts, challenges, a raid on your town led by the rival, then their lair, a gate of their
own built from the bodies they stole); the final duel with their whole book; outcomes that matter (beat them for good and
their ledger becomes a set of three rival uniques, or spare them and they return in New Game+ as an uneasy ally who
trades bodies); rival strength carries a share into New Game+; recover stolen bodies by raiding their stash.
**Connects**: rival, sieges, expeditions, story, NG+, uniques, bestiary. **Done when**: the arc completes in a 100-day
`full` bot game; the duel is won ~65-75%. **Needs**: R2 (rival kit). **Size**: L.

### R8. The pantheon: faith rework, gods and omens
**Full spec**: [R08-the-pantheon.md](rounds/R08-the-pantheon.md).
**Goal**: an oath is a relationship with a god that you grow through deeds, and the gods move the weather.
**Closes**: G18, G20.
**Scope**: four named Old Gods and a profane path, each tied to omens and a playstyle; devotion grows by deeds (not only
days); boons unlock in steps; an oath forecasts tomorrow's omen and lets you spend devotion to call or ward one; shrines
in gates per god; the Inquisition (sieges) and the town's dread react to your god. **Connects**: faith, omens, events,
sieges, dread, story. **Done when**: each oath is within a few points of the others on gates; omen calls are used by the
bot. **Needs**: R5 (Temple, dread). **Size**: L.

### R9. Rift sigils and Riftborn gear
**Full spec**: [R09-rift-sigils.md](rounds/R09-rift-sigils.md).
**Goal**: the Rift is a chosen risk with rewards that exist nowhere else.
**Closes**: G22, B4.
**Scope**: pick sigils (modifiers) before a dive for better rewards; Riftborn items with a fixed rift power; named
guardians every five depths with kits from R2; a weekly seeded Rift dive beside the Trial; Rift events; a dedicated bot
probe for depth. **Connects**: Rift, gear, Trials, records, kits. **Done when**: sigils change the bot's depth by a
predictable amount; Riftborn gear is wanted by the bot. **Needs**: R2. **Size**: L.

### R10. Ascension: New Game+ rework
**Full spec**: [R10-ascension.md](rounds/R10-ascension.md).
**Goal**: each cycle is new, not just harder.
**Closes**: G21.
**Scope**: each cycle rewrites part of the valley (a boss variant per gate, new foe variants, a new curse); ascension
levels with rules instead of flat +30% numbers; pacts become rule changes; carry choices (a trait, a mark, a building
level) chosen when the cycle starts; ties to R3's two endings. **Connects**: NG+, story, kits, curses, town. **Done when**:
cycles 1-3 each play differently in bot runs and stay on the gate curve. **Needs**: R3. **Size**: L.

### R11. Hero builds 2.0
**Full spec**: [R11-hero-builds.md](rounds/R11-hero-builds.md).
**Goal**: a necromancer's build is a real choice that can be changed at a cost.
**Closes**: G25, B2.
**Scope**: paid stat respec (Library); Frost and Rot get a fifth skill; each path gets a signature active at level 40;
skill runes (dropped by wardens and secret masters) modify actives; two more ultimates; a clear endless-mode role for
Constitution builds. **Connects**: skills, paths, stats, loot, Library. **Done when**: path builds within ~4 points on
gates and within a few floors in the Tower. **Size**: L.

### R12. Army roles 2.0: charms, minion actives, a fifth role
**Full spec**: [R12-army-roles.md](rounds/R12-army-roles.md).
**Goal**: every minion can be shaped, and elders can act on command.
**Closes**: G7, G8.
**Scope**: a charm slot on every minion (crafted from trophies); a gear-bearer wearing a unique gains a minion version of
its power; Elder minions gain one active ability given through orders; a fifth role (the Hexer: back row, applies
conditions) or role specializations at Elder; per-minion kill counts for the Memorial. **Connects**: army, gear, uniques,
commands, crafting, Memorial. **Done when**: the bot's army mix uses every role; charm and active use measurable with
`"off"` switches. **Needs**: R1. **Size**: XL.

---

## P3: later

### R13. Nemeses and a living valley: content pack
**Full spec**: [R13-nemeses-and-content.md](rounds/R13-nemeses-and-content.md).
**Closes**: G24, G20. A foe that downs one of your minions may survive with a name, grow, and return in later runs (avenge
it for its trophies and a Memorial line); five more curses, ten more events, three more chains, three more omens, event
outcomes that touch dread, faith and the rival. **Needs**: R1.

### R14. Sieges 2.0: the Inquisition escalates
**Full spec**: [R14-sieges-2.md](rounds/R14-sieges-2.md).
**Closes**: G23. Siege tiers that grow with your wins; new foe kinds with kits and damage types; choose which wall to
hold; defenses built in town; siege boss variants; an Inquisition story arc that ends in a confrontation. **Needs**: R5.

### R15. Modes and playtest logs
**Full spec**: [R15-modes-and-logs.md](rounds/R15-modes-and-logs.md).
**Closes**: G27, B6. An Ironman save slot (falls cost much more, nothing else changes); seeded challenge codes to share
locally; custom difficulty sliders; a local play log (runs, deaths and their blows, time per run, ignored systems)
exportable as a file for review. Never uploaded anywhere.

### R16. Titles and collection 2.0
**Full spec**: [R16-titles-and-collection.md](rounds/R16-titles-and-collection.md).
**Closes**: G26. Inscribe up to three earned titles beside the worn one (slots unlock with the collection); collection
milestones pay cosmetics (robes, army banners, stage backdrops) and small rule perks.

### R17. Presentation: music, stage, art
**Full spec**: [R17-presentation.md](rounds/R17-presentation.md).
Per-gate and per-boss music themes; stage animations for kits, damage types and boss moves; evolved minion art by stage;
a title screen; painted epilogues for the endings. **Needs**: R1, R2.

### R18. UX and onboarding pass
**Full spec**: [R18-ux-and-onboarding.md](rounds/R18-ux-and-onboarding.md).
Re-run the first hour with the new systems; a mobile layout pass; Codex links from every number; a "why did I lose"
view in the History; render performance on large late-game saves.

---

## P4: new systems

Twelve systems the game does not have yet (gaps G28-G39). Each spec is as complete as the P1 specs. They can be picked
earlier than their phase when their needs are met.

### R19. The valley map: roads, sites and travel
**Full spec**: [R19-the-valley-map.md](rounds/R19-the-valley-map.md). **Closes** G28. A painted map with roads, fog, travel in steps, and sites that are not gates (graveyards, battlefields, shrines, a mine, a wolf den); road encounters; scouting and a raven familiar.

### R20. Villages of the living: trade, tribute and fear
**Full spec**: [R20-villages-of-the-living.md](rounds/R20-villages-of-the-living.md). **Closes** G29. Three villages with standing, weekly favors, trade, allegiance rewards (a living knight companion), and the dark path of raiding them for bodies.

### R21. The phylactery: corruption and the hero's transformation
**Full spec**: [R21-the-phylactery.md](rounds/R21-the-phylactery.md). **Closes** G30. A corruption meter, a phylactery that cheats death once a day, five hero forms (Lich, Blood Lord, Bone Colossus, Choir Saint, Plague Herald) with stages and an apotheosis.

### R22. The bone workshop: constructs built from parts
**Full spec**: [R22-the-bone-workshop.md](rounds/R22-the-bone-workshop.md). **Closes** G31. Design a minion from four parts (frame, arms, head, core) taken from bodies, trophies and boss hearts; constructs break instead of shattering.

### R23. Bloodlines and the grave garden
**Full spec**: [R23-bloodlines-and-the-grave-garden.md](rounds/R23-bloodlines-and-the-grave-garden.md). **Closes** G32. Fallen and retired Elders become ancestors of their kind's line (up to +15% and inherited traits); plant bodies to raise them a stage higher; graft kits across kinds.

### R24. Apprentices: a school of the Ledger
**Full spec**: [R24-apprentices.md](rounds/R24-apprentices.md). **Closes** G33. Up to three apprentices with temperaments and loyalty run daily tasks, can be ordained, can defect to the rival, and can inherit the Ledger at the ending.

### R25. Seasons and weather
**Full spec**: [R25-seasons-and-weather.md](rounds/R25-seasons-and-weather.md). **Closes** G34. Four seasons of 25 days with festivals and seasonal foes; daily weather rules (rain, fog, heat, storm, snow) forecast a day ahead.

### R26. Spirits and soulbinding
**Full spec**: [R26-spirits-and-soulbinding.md](rounds/R26-spirits-and-soulbinding.md). **Closes** G35. Failed raises leave spirits; bind them into gear sockets by kit, spend them as one-use spells; unspent Souls bank as essence.

### R27. The Bone Pit: minion duels and tournaments
**Full spec**: [R27-the-bone-pit.md](rounds/R27-the-bone-pit.md). **Closes** G36. Daily minion-only bouts on a 30-champion ladder, Pit Tokens, betting, seasonal tournaments; trains the Reserve.

### R28. Scars: what death leaves on the hero
**Full spec**: [R28-scars.md](rounds/R28-scars.md). **Closes** G37. Killing blows leave scars with a bane and a boon by source; heal, deepen or ritualize them; a death ledger with milestones.

### R29. The crypt beneath: tomb robbers and a dungeon to defend
**Full spec**: [R29-the-crypt-beneath.md](rounds/R29-the-crypt-beneath.md). **Closes** G38. Lay out a crypt of rooms, traps and posted minions; robbers, relic hunters, templars, the rival's thieves and delver heroes come for the treasure.

### R30. Necromantic research: a tree that ties everything
**Full spec**: [R30-necromantic-research.md](rounds/R30-necromantic-research.md). **Closes** G39. Research points from study and discovery buy nodes in four branches; every node names the two systems it ties; kept through New Game+.


### R31. Full balance pass, after every round is built
Mehmet's call (2026-11-28): balance once, after R23-R30 ship, instead of retuning round by round. Until then each round
keeps its sanity check (its feature on and off, within about a point) and its off-switch, and no round retunes gate,
siege or expedition difficulty. Scope, from the 2026-11-28 review: `market` clears 95% against the ~85% target; the
`full` bot sits below `market` where it should be 1-3 points above; sieges and expeditions are held above their bands;
the later siege tiers and the Purge are held 97-100%; fights still end in one blow (alpha-strike), so foe multipliers
move little until that changes. Update B1 in 04-balance section 4.4 (it still says 91%) as part of the pass.

**As built (#63, 2026-12-03)**: measured first (40 bots, seeds 7700 and 9100), then tuned in four places.
- **Gates**: `DIFF.foeAtk` D/C/B/A .9/1/7/5.7 -> 1.17/1.6/9.45/8. The market bot went from 96/96/96-97/90-93% to
  91/85-86/88-90/85-90% on those gates. E stays at 1.0, because at 1.15 a level-1 hero cleared it only 17-19% instead of 46%.
  S stays too: the bots farm it 10-16 levels over, where foe attack barely moves it (96-98%).
- **Recommended levels**: re-measured (`REC_BASE` 1/5/10/15/20/25/31).
- **Siege tiers**: `STIER_K` .8/1.2/1.5/1.85/2.2 -> .85/1.65/6/7/8.5. Late armies wiped tiers 3-5 before the waves could act,
  so those tiers only started to bite past ~4x. Sieges are now held 86-89% (was 94-96%).
- **Crypt raids**: a new `CR_POW` of 1.7 brings raids repelled to 79-81% (was 87-88%).
- **Rival**: `RIVAL_HP`/`ATK` 22/9 -> 24/10, so challenges are won 70-78% (was 77-83%).
- **Probe findings**: hero deaths are boss moves landing on the hero, not one-shots, since the Soul Tether caps a lone blow.
  Hits on the hero average 9-49% of max HP by gate.
- **Bot fix**: the full bot hung forever when it tried to empower spirits during a siege night, and that is fixed.

Left as measured: the aggregate market clear (91-92%), because the S farm is a third to a half of all runs; expeditions
held ~85% (the bot only sends at good odds); the full bot 1-4 points under market per gate while it plays Hard on 60% of
its runs (on Normal it sits ~4-5 over). See 04-balance.
---

## P6: connect and polish

Mehmet's call (2026-12-03): no new systems for a while; connect what exists and polish it. These rounds come from the
connection audit in [03-connections.md](03-connections.md) section 3.5 (gaps G40-G50), which counts in the code how many
systems read each system. Every round re-runs that count (the script is in R32's appendix), and the phase is done when
no game module has fewer than three readers apart from tools (the play log, Why did I lose).

**Rule for this phase**: a round may add rules, links, screens and data to existing systems; it may not add a new
system (a new currency, a new building, a new mode, a new resource loop). R36's Successor reuses the rival's chapter-1
code and counts as a hook, not a new system; if that feels too new, its fallback is to give the orphaned hooks to the
Inquisition (R14) instead.

| Round | What changes for the player |
|---|---|
| [R32](rounds/R32-one-dawn-one-board.md) | one Board for orders, bounties, commissions, favors and the Inquisition's contracts; one dawn page; a week strip |
| [R33](rounds/R33-one-purse.md) | every currency gets sources and sinks outside its home; the black market converts all; abyssal trophies, delver gear and the tournament line finished; a Purse page |
| [R34](rounds/R34-the-spokes-touch.md) | nemeses walk the map and raid the crypt; villages send Pit champions and crypt robbers; apprentices train in the Pit, hold the crypt and lead expeditions |
| [R35](rounds/R35-a-minions-story.md) | every minion has a Story; bloodlines feed the garden, the Pit, the crypt and apprentices; kills count from every fight; one Shaping view |
| [R36](rounds/R36-after-the-rival.md) | after the rival's war, a Successor (ended) or the ally in this cycle (spared) keeps the rival hooks alive |
| [R37](rounds/R37-finish-the-cuts.md) | every "Not built" line decided: build, replace or drop and clean; a Codex lint |
| [R38](rounds/R38-pacing-the-long-game.md) | an unlock map; the Workshop, phylactery and forms earlier; the abbey reachable; the bot plays New Game+ |
| [R39](rounds/R39-fights-one-action-cant-skip.md) | second ranks, phase gates and initiative so late sieges, the Purge, the crypt and top boss rooms can't be skipped in one action |
| [R40](rounds/R40-an-interface-for-forty-systems.md) | five homes (Valley, Army, Necropolis, Hero, Ledger), a drawn town map, the Codex by question, one vocabulary, a bug-hunt tool |
| [R41](rounds/R41-second-balance-pass-and-playtest.md) | the second balance pass on the finished web, with Mehmet's play log if one exists |
| [R42](rounds/R42-every-season-everywhere.md) | each season and weather gets a rule in the Pit, the crypt, expeditions, nemeses, spirits, research, corruption, the Workshop and the Rift; festivals reach further |
| [R43](rounds/R43-the-gods-in-every-house.md) | every god gets a deed in every spoke, a second line at ranks 3 and 5, and a vow that reaches one spoke |
| [R44](rounds/R44-the-heros-marks.md) | scars name their source (revenge cures a nemesis scar); each corruption band and each form changes a place outside combat; runes from the Pit, crypt and nemeses |
| [R45](rounds/R45-the-deep-places-open-outward.md) | Rift fold doors in gates, roaming guardians, Tower trophies as construct frames, Trials at par teach the valley, the abbey's news spreads |
| [R46](rounds/R46-the-dead-remember.md) | fallen Elders leave their own spirits; falls teach the bestiary and research; the Memorial, lines, spirits and the death ledger read each other; one Ledger of the Dead page |

Suggested order: R32 and R33 first (they make every later link visible and spendable), then R34-R36 (the links), then
R42-R46 (the second ring of links, from the pair audit), R37 (cleanup), R38-R39 (pacing and fights), R40 (interface, once
the screens stop moving), R41 last.

### Phase 6 scoreboard

The phase is done when every line below holds. Each round's spec has its own acceptance list; this is the summary.

| Measure | Today (2026-12-03) | Target | Round |
|---|---|---|---|
| Modules read by fewer than 3 others (connection count) | 8 (lines 0, lost 1, pit 1, crypt 1, workshop 2, exp 2, appr 2, nemesis 2) | 0, apart from `game-playlog` and `game-modes` | R33-R35 |
| Notices on a busy day-60 dawn | ~8-14 toasts (estimated from the ~20 dawn calls) | 1 toast and one dawn page | R32 |
| Currencies with 2+ sinks outside their home | 0 of 8 | 8 of 8 | R33 |
| "Not built" lines in R1-R30 without a decision | 24 | 0 | R37 |
| Hooks that point at a rival who is gone | 6 | 0 | R36 |
| Median first day of the Workshop / phylactery / forms (full bot) | ~50 / ~68 / ~75 | ~35 / ~50 / ~60 | R38 |
| NG+ cycles played by the bot | 0 | 3 cycles measured | R38 |
| `STIER_K` tiers 3-5 / `CR_POW` | 6-8.5 / 1.7 | ≤ ~3 / ~1.2 | R39 |
| Top tabs / UI modules split by screen | 9 / no | 5 homes / yes | R40 |
| Pairs of the 31 player systems that never touch | 335 of 465 | each remaining zero pair has a reason in 03-connections | R33-R36, R42-R46 |
| Human play logs reviewed | 0 | 1 (or the row open) | R41 |

### What every Phase 6 round adds

| Round | New test group | Bot off switch | New save keys |
|---|---|---|---|
| R32 | `98-board` | `inq` | `S.board`, `S.plan` |
| R33 | `98-purse` | `purse` | `S.bm.cv`, `S.pit.hfLine`, `S.purse`, `a:` trophies |
| R34 | `98-spokes` | `spokes` | `S.nem[i].node/cr/ch`, `S.pit.nem`, `S.siege.cr`, `S.spk` |
| R35 | `98-story` | `story` | `m.st`, `m.stN`, `m.kl`, `e.st5`, `e.ln` |
| R36 | `98-after-rival` | `succ` | `S.rival.succ`, `S.nem[i].rc` |
| R37 | `98-codex-lint` + one test per item | none | `S.rift.wk.x` |
| R38 | `98-pacing` | none (balance options `cycles`, `cycleDays`, `ending`) | `S.unlk` |
| R39 | `98-top-fights` | `ranks`, `pgate` | run state only |
| R40 | `98-ui-shape` | none (no rule change) | `VIEW` settings only |
| R42 | `98-wx-reach` | (the existing `weather`) | none |
| R43 | `98-gods-reach` | (the existing faith switches) | none |
| R44 | `98-marks` | `formspoke` | `sc.nem`, `m.pitScar`, `S.runeTo` |
| R45 | `98-deep-places` | `deep` | `S.dp` (as built) |
| R46 | `98-dead-remember` | `dead` | `S.dm`, memorial `sp`/`lr` (as built) |
| R41 | none (constants only) | | |

### Corrections made while deepening the specs (2026-12-03)

Checking each spec against the code turned up claims that were wrong. They are fixed in the specs:

- Bounties are stored in `S.bounty` (not `S.bounties`), and commissions live in `game-brew.js`. R32 now keeps every old
  state where it is and makes the Board a view over them, so no save conversion is needed.
- The Pit already touches the villages once (`PIT_VIL`: a first fair win over three village champions, +5 standing).
  R34 extends it.
- Crypt traps already fire before the band, and vaults already give the posts the first move. R39's initiative rule
  extends that to stairs and to posts that outlevel the band.
- A spared rival becomes an ally only in New Game+ (`allyOn` needs `ngp > ally.ngp`). R36 removes that condition.
- `ABBEY_TOWER` is 90 today (not 100). R38 lowers it to 80.
- R30 built *Lineage Charts* as an extra Yard training, not as a bloodline view. R35 puts the bloodline on the raise card
  instead.
- The weekly dive already pays a shard for a new best. R33 doesn't count it as a new source.
- Charms cost 60 gold per tier, so paying for them in tokens would mean nothing. R33's sinks sit on costs that are big
  today (temper, repairs, traps, trophies).
- The balance tool's `"ngp"` option starts a fresh save at an ascension level. R38's played cycles use a new option,
  `"cycles"`.
- A day-101 save is ~72 KB (measured), far under R18's 4 MB warning, so no save-size round is needed. R35 keeps its
  story under +60 KB anyway.

---

## P7: the Godot game

Mehmet's calls (2026-12-14): full Godot from now on, and the rules rewritten in GDScript. The plan and its checks are in
[07-godot.md](07-godot.md): every stage is checked against the JavaScript rules (same dice, same answers after every
press). R47 found a faster road than porting system by system: the whole game translated at once by a tool, then made
fast, moved inside the engine, and cleaned by hand. No new features and no balance changes during the port. Specs get written in
[rounds/](rounds/) when a round is picked. Sizes are larger than earlier rounds: each may take several PRs.

| Round | What | Done when |
|---|---|---|
| R47 | **The harness and the whole port, translated** (shipped): `godot/port/js2gd.js` translates every `src/*.js` file and the bridge into GDScript (`godot/game/`, one class per file) over a runtime with JavaScript's semantics (`godot/game/j.gd`); `godot/port/host.gd` answers the bridge's commands from it; CI checks the generated code is fresh and plays the same | `compare.js` against the GDScript host: all 48 answers identical (pages, a gate fight, Tower, Rift, Turkish, export) |
| R48 | **Speed** (shipped): no `match` in the runtime (GDScript's `match` costs about 3 times an `if` chain), plain regex replacements done by PCRE2 itself, array searches native, the commonest checks written in place by the translator (truthiness, `===` against a literal, property reads and writes, index reads, lengths), regex literals made once per file; the bridge's render() no longer draws (state() draws for Godot), and a page whose HTML did not change reuses its tree. The check script grew to 64 answers with a fixed clock | the whole check runs about 40% faster; a press's rules take 30 to 190 ms, its state and pages 70 to 430 ms (a big town page's HTML is the bulk, gone with R51); answers identical |
| R49 | **The rules inside the engine** (shipped): `--rules=gd` (or `LOTD_RULES=gd`) runs `godot/game` in-process behind the same `Bridge` calls, loaded only when chosen; `godot/port/fuzzdiff.js` plays random seeded presses from the day 26 and day 101 saves through Node and through GDScript and compares every answer; decimals read exactly (Godot's own parser is an ulp off on some); compared answers leave out keys whose value is null (GDScript has one null for JavaScript's null and undefined) | smoke tests pass on the in-engine rules (a fight, the Tower, the Rift, a siege); 50 fuzz seeds of 40 presses identical; CI runs 3 seeds and a fight. The default stays the rules program until pages are native (R51) |
| R50 | **Data out** (shipped): every fixed table in the files' top-level code (`DUNGEONS`, kits, `MAT`, `VALLEY_NODES`, `TOWN_PLAN`, `TR_DICT`..., and the fixed parts of tables built by code) written by the translator to `godot/data/<file>.json` and read back with `J.data()`; the export carries the data; CI fails if it is stale | 353 tables in 54 files, about 1 MB out of the code; `compare.js` 64 answers and 50 fuzz seeds identical |
| R51 | **Pages read natively** (shipped): the page reader (`view0`, `markIcons`) written by hand in GDScript (`godot/game/page_reader.gd`), hot functions found by profiling made native (`godot/game/native.gd`: the codex page hash, the title count), the translator routing them (`NATIVE`) and keeping each translation as `name__js`; faster JSON in the runtime. Page builders as GDScript move into R54 with the rest of the clean-up | 160 page trees identical between the two readers (`viewcheck.gd`), `compare.js` and the fuzz diff identical; page reading about 3x faster, codex and ledger tabs about 5x; a press still about 3 to 6 times slower than the packed QuickJS rules, so those stay the default |
| R52 | **Tests and bots in Godot** (shipped): the test harness, all 785 tests and the balance bot translated into `godot/tests` and run by `port/tests.gd` and `port/bots.gd`; `port/botdiff.js` compares the bot's results (and its daily saves) with Node's; exceptions, setters, evaluation order and argument-passed checks in the translator; JavaScript that relied on null against undefined made plain (fixing a stale-army bug in `checkTitles`) | 785 of 785 tests pass in Godot; the market bot (2 bots, 30 days) and the full bot (40 daily saves) identical to Node; CI runs the tests and a full-bot diff. The render budget allows 16x in Godot until R54 |
| R53 | **The cut-over** (shipped): the GDScript in `godot/game`, `godot/tests` and `godot/data` became the source; the translator, the rules process (Node and QuickJS), the compare tools, `src/`, the Node tests, `lib/`, `tools/` and `index.html` left the repository (git history keeps them); the bridge runs the rules in the engine; builds are plain Godot exports; dev scripts in `godot/dev` | CI runs only Godot (smoke tests, viewcheck, a bot run, all 785 tests); a build carries no JavaScript and passes the smoke test alone |
| R54 | **Clean GDScript** (part A shipped: save, fight blocks, set bonuses, day hash, CSS splitting and the Turkish lookup, see 07-godot.md "Speed, part A"; rules 2.4x and pages 1.3x faster on the 63-command script; part B: element styles by hand, pages 1.7x in all; part C: weather, set bonuses, scars and mastery in plain GDScript, a bot game 2.1x faster than before R54): system by system, the hottest first (the state a press sends, save, the fight's blocks, styles; then the page builders), the generated code rewritten into readable typed GDScript (the `J.*` calls replaced by plain Godot code), each step checked by the bots and the tests | no system needs `J` for its own logic |

Afterwards (optional, as before): the army hall scene, fights that read at a glance, a Godot-first interface pass, a
macOS build (all local).

## P8: native screens

Started 2026-12-15 (the recommended option after phase 7; Mehmet earlier asked for a "more visual, less text"
interface). A screen's rules side (`godot/game/screens.gd`) hands the client a plain dictionary (titles, buttons with
their action and key, item cards, prices, counts), and `godot/scripts/screens.gd` draws it with Godot controls. The
page builder keeps its HTML for everything not yet native, the dev runners and `--pages` (which turns native screens
off). No rule changes: the buttons press the same actions. See 07-godot.md "Native screens".

| Round | What | Done when |
|---|---|---|
| R55 | **The Bone Market** (part A): buying (supplies with count badges, the merchant's wares as item cards, grave salts) and selling (trophy cards, every trophy at once, gear cards with sell and confirm, the bulk-sell bar) drawn natively; other market sections (forge, altar, spirit ledger) stay HTML for now | the market's buy and sell views drawn natively in English and Turkish, a CI smoke that sells and buys on them, 785 tests and 160 page trees unchanged |
| R55 B | **The army** (part B): the army and the Reserve as a wall of portraits (framed face, rank, level, role, stage seals, health, trait seals, gear) or compact rows (face, rank, name, role, health, traits and the row's own buttons); an open minion's card with a native header (large portrait, name and title) over its working parts; the charm recipes as cards with trophy meters (the web list's grid squeezed their text into one letter a line in Godot) | portraits, rows, an open card and charms drawn natively in English and Turkish; a CI smoke that opens a card and switches views; 785 tests and 160 page trees unchanged |
| R55 C | **Items and skills** (part C): every item card in the game (`itemCard`: the bag, worn gear, a gear-bearer's choices, the forges) drawn natively, its buttons in one row under it instead of a tall column; every skill as a card with a drawn sigil (its initial in a ring of rank arcs, gold for active, blue for passive), its name and rank, its lines and its buttons | gear and skills tabs drawn natively in English and Turkish; the smoke test's page checks read native screens too; a CI smoke over gear and skills; 785 tests and 160 page trees unchanged |
| R56 A | **The gates** (part A): every gate card on the Gates page (`gateHTML`) with a drawn banner in the gate's own colours (the boss look), the boss's portrait once met (a "?" seal before), the rank letter in its colour, the name and the boss; sealed gates dimmed with their level; the card's stars, curse, lines and buttons below | gate cards native in English and Turkish on the day 26 and day 101 saves; a CI smoke over the Gates page; 785 tests and 160 page trees unchanged |
| R56 B | **Layout fixes** in the page renderer (`page.gd`) that show on every screen: a framed fixed-width badge in a row (the Status rank badge) keeps its own height instead of stretching to the row; grid columns get widths by kind (fixed, auto capped at 150 px or 30%, flexible share the rest), and a short single-row grid drops its empty columns, so text beside a button column (the morning report, What next) uses the room it has | screenshots of status, morning report, town, army, pit, crypt, codex and titles; 785 tests, 160 page trees and all smoke runs unchanged |
| R56 C | **The Necropolis** drawn natively: the coming siege (`siegePlanHTML`) as one row of foe portraits per wave (name, kit, count), the roads as buttons; the town's dread (`dreadHTML`) as a meter over its four bands with the band's effect, upkeep and tithe; each building card (`bldRow`, split out of `buildHTML`) with its level as gold pips, its lines and its button; the strip of buildings as tiles with level pips | Necropolis shots in English and Turkish, plan, strip and list views; a CI smoke over the town page; 785 tests and 160 page trees unchanged. Known, also on main: the list view of every building is wider than the panel |
| R56 D | **The valley** drawn natively: the known places (`valleyHTML`) grouped by kind (town, gates and the Tower; villages; graveyards and battlefields; shrines; other sites), each a tile with a drawn sign (a gate's rank letter in its colour, a house, a cross, a spire, a flame) and the road's length as step dots; the chosen place's card (`nodeCardHTML`) with a large sign, its name and kind, its lines and buttons below | valley shots in English and Turkish (gate, village, town cards); a CI smoke over the valley; 785 tests and 160 page trees unchanged |
| R57 A | **The Bestiary** drawn natively (`bestiaryHTML`): each known creature a row with its portrait, name and role, its kills, and a drawn mastery track (each rung a diamond notch, named under it, filled to the kills), with its rung, drop odds and the way to the next rung; each gate's heading (folded or open) with the rank letter in its colour, met and studied bars and, when open, the tier mix as a coloured bar; an open creature's drop table stays the page's | Bestiary shots (folded and open gates, an open creature); a CI smoke over the Bestiary; 785 tests and 160 page trees unchanged |
| R57 B | **Titles** drawn natively (`titleListHTML` rows through `L_Screens.title_wrap`): each title with a drawn medallion in its rarity's colour (a star once earned, a gold ring when worn, "?" when hidden), its name, rarity and Worn/Inscribed/Hidden tags, its requirement and buff lines, Wear/Inscribe buttons at the right, or a progress bar (or Locked) while unearned | Titles shots (earned, worn, inscribed, hidden, locked); a CI smoke over the Collection; 785 tests and 160 page trees unchanged |
| R58 A | **After a fight** drawn natively (`raiseHTML`, `doorsHTML`): each fallen body a card with its face inside a ring that fills with the raise chance (green, gold or red), rank, role and tags, the name on its own line, its lines, and the raise, salts, release and Embalmery buttons in one row; the next room's doors as cards with a drawn arch in the door's colour and its key, the name, the effect, the boss or the faces of the foes behind it (affixes, row and level on hover) | raise-screen shots on the day 26 and day 101 saves; 785 tests, 160 page trees and every smoke run unchanged |
| R58 B | **The fight's command bar** drawn natively (`L_Screens.cmdbar`, state `cmdbar`, client `cmdbar`/`_cb_tile`/`_cb_glyph`): every battle button a tile in its group (Actions, Skills, Elder actives, Orders, Potions) with a drawn sign (blade, spiral, shield, burst, doorway, sigil, lance, cross, eye, snowflake, flame, scythe, mark, banner, flask), its mana cost as a blue gem, the cooldown counted over a darkened sign, the elder's face and health, the flask's count, the ultimate's souls as pips, a gold edge where it answers a charging foe, its number key; keys 1 to 9 still follow the web bar's order | fight shots in EN and TR on the day 101 save; smoke checks every button has a tile and keys 1 to 9 are wired; 785 tests, 160 page trees unchanged |
| R59 A | **Records** drawn natively (`recordsHTML` rows -> `L_Screens.rec_row`, one screen per group: main, climbs and dives, fastest clears, secret masters): each record a plaque in a 3-column grid with a drawn sign (tower, crack, chevrons, page, flash, skull, coins, soul flame, wall, star, chain, cracked shield, seals; a gate's rank letter in its tier colour), the record's name small, its value big and the day it was set small; records not yet set are dimmed | Records shots in EN and TR on the day 101 save; CI smoke `dawnx;tab:rec;tower:1`; 785 tests, 160 page trees unchanged |
| R59 B | **The Memorial** drawn natively (`memorialHTML` rows -> `L_Screens.mem_wrap`): each lost name under a drawn headstone (rounded slab, the face set in it, rank letter in its tier colour, a gold cross for a mausoleum, the carving as a gold meter toward the top tier), the name big with its kind small, the row's lines from the page, and the mausoleum, headstone, rest and honour buttons right-aligned | Memorial shots on the day 101 save; CI smoke `dawnx;tab:mem;tower:1`; 785 tests, 160 page trees unchanged |
| R59 C | **History's runs** drawn natively (`histHTML` table -> `L_Screens.runs_place`): the last 20 runs as cards instead of a ten-column table: a sign for where it went (the gate's rank letter in its tier colour, the tower, the rift, the walls) ringed in the result's colour, the place, its curse, difficulty and omen, the result and the boss, the day, and turns, rooms, kills, XP, gold, gear and raised as small drawn signs with figures; the details fold below | History shots in EN and TR; CI smoke `dawnx;tab:hist;tower:1`; 785 tests, 160 page trees unchanged |
| R60 A | **The Purse and Scars** drawn natively (`purseRowHTML` -> `L_Screens.purse_row`, one "purse" screen; scar rows -> `scar_wrap`): each currency a tile with a drawn coin of its kind (coin, heap, crystal, struck token, orb, wisp, book, crossed bones, ore, seal), the amount big, its sources and sinks as small chips after a green rise and a red fall; each scar a card with drawn claw marks (gold ring for a Mark of Survival, four marks when deepened), Avenged and other tags, where it came from, the bane in red and the boon in green, the heal, deepen and ritualize buttons right | Purse and Scars shots on the day 101 save; CI smoke `dawnx;tab:purse;tab:scars;tower:1`; 785 tests, 160 page trees unchanged |
| R60 B | **The War table and the Rift's army** drawn natively: raidHTML's commander, target, hunt and squad buttons -> `L_Screens.picks` (picture tiles: a minion's face, a gate's rank letter in its tier colour, a hunted kind's face; the chosen one lit in gold), and the Rift and Trial pages' army list (armyBriefHTML) uses the native compact rows instead of the broken grid rows | War table and Rift shots on the day 101 save; CI smoke `dawnx;tab:war;rcmd:3091;tab:rift;tower:1`; 785 tests, 160 page trees unchanged |
| R60 C | **Brewing** drawn natively (`brewHTML` recipe rows -> `L_Screens.brew_wrap`, one screen per kind: oils, incense, charms, banners, draughts): each recipe a card in a 2-column grid with a drawn vessel of its kind (phial, censer, bone charm, war banner, bottle) in the kind's colour, the stock as pips, what it does, what it needs and the brew button | Brewing shot on the day 101 save; CI smoke `dawnx;tab:brew;tower:1`; 785 tests, 160 page trees unchanged |
| R60 D | **The Library's apprentice tasks** drawn natively: the task buttons and the Study button go through `L_Screens.picks("task", ...)` (a gate's rank letter for farms and expeditions, a drawn sign for rest, the garden, the walls, the Tower, the crypt, the Pit and study; the current task lit in gold, its button now aria-pressed), and the study kinds through `picks("hunt", ...)` with each kind's face | Library shot on the day 101 save; CI smoke `dawnx;tab:library;tower:1`; 785 tests, 160 page trees unchanged |
| R61 A | **The Bone Pit** drawn natively: `L_Screens.pit_champs(kind, ids, html, odds)` makes champion cards (a ladder-rung shield in the rank's colour with the level, name, rank, the team as portraits with traits, the buttons grouped by champion). Kind `shop` is the token shop's bodies (take the body, or cut it into parts), kind `vs` is the day's exhibition (two cards face to face, the odds as a split bar, one bet button each). `pit_next` draws the next bout's opponent (role, ATK, HP under each face; nemeses too). Your fighters (`picks("pitf")`, portraits) and the orders (`picks("ptac")`, a drawn sign each) are picture tiles. |
| R61 B | **The Temple** drawn natively: `L_Screens.god_place(id, rank, pc, parts, html)` (keys `god:<id>`) makes each god a card: a drawn sigil on an altar stone in the god's colour (sun, frost star, horned skull, sheaf, singing mouth), name, rank pips and a devotion bar when sworn, the boons as a numbered ladder lit up to the rank, the domain/vow/deeds and the reach and tomorrow's omen as page trees, the Swear or Renounce button. faithHTML's sworn branch is rewritten as named pieces (same HTML). |
| R62 A | **The crypt** drawn natively: `L_Screens.crypt_plan(rooms, sel, html)` (key `crplan`) draws the rooms as chambers joined by a passage, entrance to treasure, each with its kind's sign, its posts as small skulls and its traps as red spikes, the chosen room lit. Posts (`picks("crpost")`: face, name, level, "Take off"), free Reserve minions (`picks("crfree")`), traps (`picks("crtrap")`, set traps lit), room kinds and digging (`picks("crtype")`, `picks("cradd")`) become picture tiles with drawn signs (`_crypt_glyph`). |
| R62 B | **The grave garden and the Bone Workshop** drawn natively. `L_Screens.gdn_wrap(p, i, G_, head, sub, html)` (keys `gdn:<i>`): each plot is the body's face over a drawn grave mound that sprouts at a level (day 3) and more at a stage (day 5), flies when it rots; a growth timeline with the day-3, day-5 and rot marks; the fertilisers and the graft as small signed tiles (bone, salt, blood drop, crescent, wisp, stitches; applied ones edged green); the raise button. `cons_wrap(m, html)` (keys `cons:<uid>`): a construct card with its face and every part as a small face with its slot (cores as a stitched heart), repair or replace. `ws_slots` makes the workbench's slots tiles (a filled slot shows its part's face, an empty one a drawn ribcage, arm, skull, heart, plate, wing or crown). |
| R63 A | **The Heartforge** drawn natively: the hearts (`picks("hfb")`, the boss's face), the gear slot (`picks("hfs")`, a drawn blade, shield or relic) and the bonus lines (`picks("hfl")`, a sign per stat, elemental lines in the element's colour) become picture tiles. `L_Screens.hf_forge` (key `hforge`) draws what the forge will make: the heart's boss, an arrow, the slot, the picked lines with empty sockets for the rest and the minor power, and the forge button. |
| R63 B | **The Trial and the Hell Tower** drawn natively. `L_Screens.trial_place` (key `trial`): the week's gate as a card (its boss's face, name, heat and level line, the days left as seven pips), then each rule as an arched door with its sign, name and text. `tower_place` (key `tower`): the climb as ten stretches of ten floors with battlements, filled to the best floor, each crowned by its warden's face once seen ("?" before), defeated ones edged gold. |
| R63 C | **The Library's dead and the Pit trait rerolls** as tiles. The apprentice card's "their dead" buttons go through `L_Screens.picks("crpost", ...)` (portrait tiles with the button word under the name); the Pit trait reroll chips through `picks("pitrr", ...)` (tall tiles with a drawn tending glyph). After this only reference pages (Codex, help, settings) stay as text. |
| R64 | **A click hunt on the native screens.** `--hunt=N --seed=S [--lang] [--save] [--do] [--shot]` presses N random buttons the client really drew (pages, native screens, the fight bar, the rail; a fifth of the time another page) and checks each screen: broken words (`undefined`, `NaN`, `[object`, `{t1}`, `%s`) fail it, and a page wider than the screen is reported with the path of widest children down to what sets the width. Found: the fight bar's tiles never pressed anything since R58 B (fixed; the smoke now checks a tile press plays a turn); fold titles, rows of buttons, the rename row, the compact army rows and one-line labels that did not fit pushed pages wider than the panel (they now wrap); `result` "undefined" in raise cards' data. CI runs two 150-press hunts (English day 26, Turkish day 101). Known: a Turkish minion card stat line on the raise page can sit 17 px wide. |
| R65 A | **Faster presses** (Mehmet picked speed after phase 8). Client: a page's top-level blocks stay in place between presses and only blocks whose tree, native screens, width or language changed are built again (`main._render_blocks`, `_clear(box, keep)`): an unchanged page draws in 0-5 ms (was 40-130), the rail in 1 ms (was 20). Rules: `L_PageReader.view_blocks` reads a page block by block (`top_blocks`) and keeps each block's tree, checked equal to the whole read on every page (viewcheck); `titlesGot` cached by the titles' hash, `famDone` from a family index, `xb` memoised while `state()` builds the answer (`L_Native.memo_begin/end`). Town presses 100-125 ms -> 50-80 ms in the rules; the 30-day bot game is identical and 16% faster. Tools: `--log=PATH` writes the commands for `dev/split.gd`/`dev/profile.py`; the hunt prints `HUNT MS` per press. Left for B: the after-fight screen's army section is one 50 KB block (about 160 ms). |
| R65 B | **The army's full cards drawn natively.** `army_place` now takes the list view too (mode "list"): every minion is the native card (portrait, name, title over the card's working parts), each card's tree kept by its own text (`_tree` memo), and the client moves a card or compact row whose data did not change over from the last drawing (`_pooled`, per list). The after-fight screen's presses: about 160 ms -> 90 ms in the rules; all screens 131 -> 70 ms on average (day 101 hunt). |
| R65 C | **Drawing reuse below the top level, and pages kept for coming back.** page.gd: inside a block that changed, a box down to the third level whose tree (with its native screens), width and layout are unchanged is moved over from the last drawing (`pool_begin/pool_end` around each drawing; the block it came from is marked torn). main: blocks taken off the page are shelved (up to 80) and put back when their page comes again. Drawing 104 -> 84 ms on average (day 101 hunt); the slowest remain first visits to big pages (Codex, Black Market, Memorial). |
| R66 | **Look and feel: fights that land.** Overhead HP bars drop at once and leave a pale ghost that drains after a beat; heals fill up smoothly. Each fighter's damage, heal and ward numbers pop at the moment of the hit (big ones for a hit of a quarter of max HP or more, with a small camera shake); deaths, bosses and phase changes shake the camera too. The arena fades through black between rooms; a banner names the room (or the boss) on the way in, and Victory or Defeat when a fight ends. New page blocks fade in instead of popping. Client only: rules, tests and viewcheck unchanged. `--wait=SEC` sets when the battle screenshot is taken. |
| R67 | **Look and feel: the HUD drawn.** godot/scripts/hud.gd: the hero's plate is a medallion with the hooded skull (HP runs round its rim), the level on a diamond, HP and mana as framed bars with the numbers inside that drain and fill like the fighters' bars, XP to the next level, ward and conditions; numbers in the tooltip. The top bar's day, watches and gold are a moon, three candles (burnt down once spent) and a coin. The home tabs (Valley, Army, Necropolis, Hero, Ledger) are emblems over their names and every sub-tab carries a drawn sign (rules: L_Screens.homes("homes"/"hsubs", html), native only). |
| R68 | **Look and feel: the rail drawn.** What next: the next objective is a banner card with a target sign, each goal a card with the sign of the page it leads to; the whole card is the button (L_Screens.goals_place). Status: a rank shield, who you are (faith, title, inscriptions), the four stats as signed rows in their colours with the gear bonus and the + (L_Screens.status_place; HP, mana and XP left to the hero's plate); corruption is a meter marked at each band, the vessel under it (corr_place). Native only: statusHTML marks its pieces and strips the marks without native screens, so tests and viewcheck see the same page. The rail's screens are sent with the page's (state.screens after rail()). `--rail_scroll=PX` for screenshots. |
| R69 | **Look and feel: news and preparations drawn.** Notices over the page are cards with their kind's sign (good news a laurel, bad a cracked skull, story a quill, news a bell) and coloured edge; their words and links laid out from the page (notes_place). The dawn page's What happened is a card for each system: a sign per system, its name in the report's colour, the first report, the rest folded, Open (dawn_place). Gates run prep rows are vessels to arm, with the stash count (prep_place). Native only; the web page is unchanged for tests and viewcheck. |
| R70 | **Look and feel: the Army's Command and the Gear's loadouts drawn; a wider click hunt.** Command: Power, Damage per turn, Health (with its bar) and Reserve power are plaques with signs; the roles are buttons in their colours with the role's sign, the count and its share of the army (command_place). Loadouts: a banner card each, the worn gear as shield pips and the army as a skull count, the page's buttons under it (loadouts_place; the rename field stays the web page's). Home tab names shrink on the narrow town panel instead of being cut. Click hunt: a button pressed 4 times on one screen rests, and after 15 presses on an after-fight screen the hunt goes home, so a run covers more pages. |
| R71 | **Look and feel: fights you can read at a glance.** A foe's intent is a drawn sign over its words (sword strike, star ability, cross heal, shield, cloud fog, snowflake frozen, flame charging; figure.intent_icon, drawn once per kind). The state sends whom each foe aims at (intent.tk); each of yours that a foe aims at carries a small red sword (×N for more than one), and hovering a foe draws a red arc from it to its mark. Speed check first: a press is about 155 ms on the day-101 hunt (rules+pages 98, drawing 57), down from about 170 after R65, so no speed work this round. `--aim` (with --shot --at=enter) shows the first foe's arc. |
| R72 | **Look and feel: conditions as signs.** Each fighter's conditions (bleed drop, poison bubbles, burn flame, blight sprout, snowflake for frozen/chilled/stun, cursed ring, cracked shield for sundered, chevrons for hasted, shield, star for hexed) are a row of up to six small drawn signs under its HP bar instead of words; hovering a fighter still shows the words. Signs are painted once per kind (figure.status_icon) and hidden while the fighter is down. |
| R73 | **Look and feel: a won room and a lost run, drawn.** After a fight the page opens on a card (L_Screens.win_wrap, key win): the run's road with a pip a room (walked ones lit, this one ringed, the boss's face at its end), then what the fight gave as tiles: XP, a level, mana with its bar, gold and each trophy with its picture (the old "Gold and trophies" line is left out while the card shows them). A lost run (fell_wrap, key fell) draws the same road with a red cross where you went down, over the words on what felled you. Foes drop their intents once a fight is over; a long hero name shrinks beside the ward instead of being cut. |
| R74 | **Look and feel: the hunt's head drawn.** The gates page opens on a card (L_Screens.hunt_place, key hunt) instead of the army text line: the army's count and health as a bar, the whole army as a row of faces each with its health under it, how many are down or wounded, raid and waiting notes kept from the page, the Army page button. Today's omen and tomorrow's are cards with a drawn sign each (blood moon, pale tide over waves, ash, eclipse corona, crossed bone, iron rain, soul spiral, long-night crescent, rot bloom, choir bell); the web omen lines are left out while the card shows them. |
| R75 | **Look and feel: look at a fighter.** Hovering any fighter opens a card beside it (main._inspect, on arena's new inspect signal): name (Boss or Elite marked), kind, role, level and row, an HP bar with its numbers, the ward and (for you) mana, every condition as its drawn sign with its word and what it does, and for a foe its next move with its sign and its tip. The rules send each fighter's condition chips in battle (unit.pills from stPills, native only); the card refreshes with each turn and closes when its fighter is gone. `--inspect=N` (with --shot --at=enter) shows the Nth fighter's card, foes first. |
| R76 | **Look and feel: a clean field and a fight chronicle.** The field carries only bars and signs (HP bar, ward, intent sign just over the bar, condition signs, threat swords); names, HP numbers, condition words and intent words now live on the hover card from R75. The fight log reads as a chronicle: a rule with the turn number between turns, every line led by its sign (red sword for blows taken, green cross for healing, violet star for story lines, a dim ring for the rest) and its numbers picked out in a lighter shade. Client only. |
| R77 | **Speed: faster first visits.** Look-ups (pictures `svgs`/`icons`, words `tr`, the save code `export`) no longer build and send the whole game state back (inside.gd QUIET): each cost about 55 ms, and a page with new pictures or new client words paid it many times over (the Skills page's first look took 1.1 s). Bridge.timing keeps the press's own time. The Codex hashes every section for its new marks only when the game or the language changed (keyed on the last save text). Day-101 hunt, seed 4, 80 presses: average press 177 -> 129 ms, slowest 1153 -> 429 ms, Codex 197 -> 99 ms. |
| R78 | **Look and feel: the spoils fly home (plus small speed cuts).** After a won room the gold leaves the fallen as coins that arc to the purse in the top bar, which holds the old number and counts up as they land (hud top_chips: disp, hold, count); the XP rises off the hero's plate. state.run carries lastGold and lastXp. Speed: the client's autosave on returning to town asks for the save without the long save code (export nocode, about 150 ms saved there); painted-icon look-ups (_ic) and gate-card bodies are remembered; a native screen whose data did not change is moved over when the page is drawn again (page.gd pool). A profile of the day-101 hunt found little else to cut cheaply on the rules side (save, page reading, title checks). |
| R79 | **Look and feel: the yard is home.** Between fights the field is a night camp, not a dungeon floor: a campfire (flickering tongues, sparks, a warm light that casts shadows) with your dead standing around its far side, turned to the fire and swaying a little as they wait, the hero in the middle of the near ring and a wider ring behind; no health bars over their heads at home. Behind them two rows of graves, the family tomb with a faint light under its door, lanterns on the path, an iron fence, dead trees; up front a grave dug and waiting with a spade in it and a heap of bones. A cold moon light and trodden mossy earth replace the stone tiles. Client only (arena.gd _add_yard, yard_layout; figure.gd set_yard, idle); fights are unchanged. |
| R80 | **Look and feel: every gate its own room.** The seven gates stop sharing the same broken pillars and rubble; each room is dressed along its far walls and corners, out of the fighting lanes. Rat Warren: walls of packed earth full of burrows (red eyes in some), pit props, puddles, straw. Sunken Crypt: stone coffins along the wall (one lid pushed aside), leaning columns, still water with a cold light under it. Ashen Barrow: grave mounds with stone doorways, a ring of standing stones, ash heaps, embers in the cracks and the air. Hollow Cathedral: columns with a stained-glass window, pews (one knocked over), an altar, clusters of candles. Iron Orchard: trees of rusted iron with spiked boughs and hanging chains, a spear fence, rust flakes falling. Throne of Ash: the empty throne on its dais between gold braziers, banners, heaps of gold, ash falling. Vane Abbey: shelves of books, lecterns with open books, spilt ink, pages in the air. Candle and brazier flames flicker. Client only (arena.gd _add_gate_room and one _room_* per gate). |
| R81 | **Look and feel: the Necropolis is a town.** On the town map every building has its own shape instead of the same box and roof, and grows with its level: a bell tower with an open belfry and a rocking bell, a temple nave with buttresses and a rose window, the war tent with a banner and a map table, a stepped altar with a black monolith and violet candles, the charnel yard's paling round heaps of bones and a cart, a library hall with tall lit windows and a reading tower, a smithy with a glowing chimney and smoke, a crooked apothecary with green windows and a steaming cauldron, a half-sunk crypt with steps into the dark, an embalmery with brine vats, a domed ossuary with a skull over the door, a workshop with a crane. Lamp posts line the roads, old graves and dead trees fill the gaps, and the maps get more of the night's ambient light (the yard and the rooms keep theirs). Client only (world.gd _building, _tree; arena.gd keeps the room's ambient in _amb). |
| R82 | **Look and feel: the valley is country.** The valley map's ground is drawn in half-size tiles coloured by smooth noise (moss, bare earth, the grey of the northern hills), darker and wetter along the river, so it reads as land rather than a board. Woods of dark pines and dead trees grow wherever no place, road or river is; boulders lie on the hills; reeds line the river, whose water now has a sheen; soft mist drifts over the low ground. Client only (world.gd _valley, _valley_dress, _hill, _near_line). |
| R83 | **Look and feel: blows that show what they are.** A fighter's blow now looks like its role: a striker's blade cuts a bright arc across the target, a reaper's scythe sweeps a wide red one, a vanguard's shield lands with a thud ring and sparks, a hexer stays back and throws a curling orb with a trail that bursts in a ring, a mender's lamp flares across. The hero's skills differ too: the bone spear flies straight and splinters, the siphon draws a stream of red motes out of the foe that turn green as they reach you, the strike cuts, a burst or the ultimate spreads a ring (the ultimate with a shower of gold sparks). A ward closes a pale shell round its fighter, a heal raises gold motes with a green ring, a heavy blow (a quarter of the target's health or more) throws sparks, the fallen give up a soul that rises and fades with a puff of dust, and a boss's roar or a charge sends a red ring over the floor. Client only (arena.gd _blow, _slash, _missile, _drain, _shell, _motes, _soul, _ring_pulse, _sparks); `--fxdemo[=SECS]` with `--shot --at=enter` shows them all at once. |
| R84 | **Look and feel: a title screen.** The menu stops being a text sheet: the yard at night fills the screen (a closer view with the fire and the tomb to the right), and on the left a great carved name (THE / LEDGER / OF THE DEAD, outlined and shadowed) over a rule with a diamond, a one-line lede, and a column of tall buttons; Continue shows the saved game's day, level and how many dead stand with you. The ways to bring a save (the bot's saves, a save code, a file) fold away under Bring a save. The title fades in and goes as soon as a game opens. `--shot=PATH --at=menu` takes its picture. Client only (main.gd _title_screen; arena.gd menu_view). |
| R85 | **Speed: no stall on entering a fight.** Entering a gate took about 190 ms more than other presses: the change of music built the new piece's held loops (pad, sub, noise; 4 seconds of samples) on the main thread. They are now made on a worker thread, once per piece (cached by scene and seed), and join the theme when ready while it fades in; drawing the press that enters a gate went from ~195 ms to ~23 ms. Rules: work that cannot change while one answer is built is remembered: valley paths (the roads are fixed; 195 ms to 4 ms over the day-101 hunt), the mastery rung by name and kill count (207 to 77 ms), and, while state() builds the answer, scarV and distinctClears (431 to 236, 149 to 55 ms). Bot game identical to main (days 10/20/30 saves), tests 785/785, viewcheck 0 different. Left: first looks at the big pages (Army tab, item cards, Gear) draw 120 to 180 ms. |
| R86 | **Speed: big pages draw in steps.** A press used to build and show its whole page in one frame, so the first look at a big page (Gear, Army, item cards) froze the game for 100 to 190 ms. Now one frame spends at most ~35 ms on the page: blocks past that budget get a stand-in and are drawn over the next frames in page order, and inside a block that is being drawn, native screens and boxes below the top level become holders filled in later frames. Showing a label costs about three times building it (its text is shaped as it enters the tree), so the budget counts labels made (70) as well as time. Each box's native screen keys are noted in one walk per block instead of three nested walks. Day-101 hunt seed 4 x120 with the player's drawing: draw avg 43 to 27 ms, max 189 to 72 ms. Tests, smokes and shots still draw everything at once (`--late` turns stepping on), and pages end up pixel-identical. |
| R87 | **Options panel.** Sound, display and game choices move off the top bar and the town page onto one Options panel (top bar button, the title screen, or Esc; clicking outside or Esc closes it), kept in settings at once. Sound: master, music and effects sliders (iron groove, blood fill, gold diamond grabber). Display: full screen, interface size 90 to 130% (the window's content scale), fighters as models or paintings, names over fighters (off by default since R76; now the player's choice), fight speed. Game: language, copy the save code. Keys: the fight's keys listed. The top bar keeps Options, Speed and Menu; the town page loses its Copy/Türkçe bar; the title screen gains Options and Quit. Names over allies show whole levels (Lv 50, not 50.0). Turkish for every new word. Smoke opens the panel, counts its 17 buttons and 3 sliders, and closes it with Esc. |
| R88 | **Weather and seasons you can see.** The day's weather already changed the rules but never showed. The rules now hand the client the day's weather and season (state.wx: kind, name, rule, season, whether the player has met the weather yet, how often a storm strikes). Over the yard, a siege's walls and the valley and town maps: rain with splashes, a storm (heavier rain, far lightning every 5 to 12 s with a jagged bolt, a flash of blue light and thunder), blood rain, snow (flakes and patchy snow on the ground), fog (haze and drifting banks), heat (warm dust rising). On a clear day the season shows: thaw fireflies, high-sun seed fluff, harvest leaves turning as they fall, the long dark's few flakes and frost. Rooms under the ground keep their own air, but on a storm's striking turn the lightning lights them too. The top bar draws the weather's sign with its name and the season; hovering gives both rules. New thunder sound. `--wx=KIND[,SEASON]` shows any weather in shots. |
| R89 | **The air of a place.** Looping layers of sound under the music, made once each on a worker thread (8 s, the end faded into the start so the loop has no seam) and faded in and out as the place or the weather changes: the campfire's roar and crackle in the yard (and behind the title), rain with single drops, a storm's rain with thunder rolling far off, wind (snow, fog, the long dark), crickets on clear nights (louder in heat), and water dripping with its echo in the rooms under the ground (a storm's thunder comes through dull). Its own Ambience bus and slider in Options (default 70%). Smoke waits for the yard's first layer. |
| R90 | **Skill cards in the fight.** Hovering a tile of the fight's bar opens a card just above it instead of a plain tooltip: the tile's sign drawn large (or the elder's face), the name in gold (grey when it can't be used now), the elder's name or the sub-line, its number key as a key cap, chips for its mana cost or gain, its cooldown (Ready in N turns), flasks left, the ultimate's souls, whether it answers a charge, Not now; then the game's own words for it with the numbers picked out. The card goes when the bar is drawn again. `--actcard=N` opens the Nth tile's card in shots. Turkish for the chips. |
| R91 | **Bodies in the army cards, and cards their right size.** An opened army card shows the minion's own body (the model the field shows) on a plinth in a small world of its own, lit warm from the front and edged green from behind, turning slowly (when bodies are shown as models; paintings keep the face). Found on the way: words that wrap inside a page's grid were first laid out at no width, asked for a line per word, and the grid kept that height, so an opened card stood about 13,000 px tall and the Army page ran to ~39,000 px. Wrapping labels in a grid's flexible column and wrapping rich text in a column now get their room's width from the start: the same card is ~760 px and the page ~6,900 px. |
| R92 | **Your gear on the necromancer.** The rules hand the client the tier and name of each worn piece (state.hero.gear). The necromancer's body shows them, on the field and anywhere else it stands: the staff's flame burns in the weapon's tier colour, a tier 2+ weapon cups it in bone prongs (five at tier 4+) and tier 4+ adds shards circling it; armor edges the mantle in its tier colour (glowing from tier 3), raises more and longer shoulder spikes at tier 3 and a high collar at tier 5; the relic hangs at the belt as a chained book or a caged orb in its colour, glowing from tier 3. The Hero's Skills and Gear tabs open, under their tabs, on the necromancer turning on a plinth with the three pieces named in their tiers' colours (kept between presses while nothing worn changes). |
| R93 | **The fallen lie on the raise screen.** Each corpse card after a fight (rules: corpse_wrap hands kind, colours, role, elite/boss as `fallen`) shows the body itself: the same 3D figure the army uses, laid on its back across a dark slab under cold light. A raised body stands back up in its card; a failed raise leaves it dim, only dust. Drawn only with model figures and when the panel is 420 px or wider. |
| R94 | **Your band on the valley roads.** The valley map shows the necromancer (in their worn gear) and the first four of the army as small figures in a wedge, under the staff's green light, instead of a hooded marker. When you move to another place they walk there along the known roads (fewest roads, each leg faced, never longer than 2.4 s), legs and arms swinging. Picking a place lays a line of glinting gold dots along the road you would take. The land itself is now built once and kept: picking, moving or an encounter redraws only what stands on it. Shots: `--at=town --tab=vmap --walk=ID[,S]`. |
| R95 | **The necropolis at work.** On the town map up to ten of your army walk the plan's roads from building to building (to the nearest north-south road, along the cross road, up to the door), stop a while facing the building, and at the forge, workshop, yard, crypt, embalmery, ossuary and altar set to work with a blow every beat. The town's land is built once and kept; picking a building moves only the ring. |
| R96 | **The fallen on the field.** After a fight, each body on the raise screen lies on the room's floor where a foe fell (the foes' own fallen figures give way to them). Raising one throws up a column of green light with a ring and sparks; the body swings to its feet and turns to face you. Releasing its spirit sends a pale light up as the body sinks; a failed raise crumbles to dust; an exploded one bursts in red with a shake. Bug fixed on the way: the corpse's "Release its spirit" button sent `release`, which the army's minion release had taken over, so it did nothing; it is now `cutrel`. Shots: `--at=battle --then=a:k;... [--thenwait=S]`. |
| R97 | **The boss's entrance.** Entering a boss room, once the fight's screen is up, the camera closes on the boss (half the view, centred a little high), the boss rears up with a dark red ring, sparks, the boss sound and a shake, and its name stands across the room under the word BOSS. After 1.5 s the camera draws back to the whole field; no press is taken until then. Smokes and hunts skip it. Shots: `--at=battle --then="door;act:strike;door;act:strike;!door" --thenwait=1.4` (`!` does not wait for that press to play out). |
| R98 | **The day passes with the watches.** On the valley and town maps the light follows the watches left: a low gold morning sun from the east with three, a pale high noon with two, a red dusk from the west with one, and the blue moon when none are left. Spending a watch sweeps the light to the next hour over 1.6 s; inside a room or at the camp each place keeps its own light. Shots: `--at=town --tab=vmap --hour=N`. |
| R99 | **The formation board.** The Army tab opens, under its tabs, on a board of two lanes: the front row and the back row, each minion as its face, name and level, with the count in each lane. Clicking one, or dragging it to the other lane, moves it there (the same press as its card's Move button). A minion bound to the wall is dimmed and stays put. The rules hand the client `state.formation` (army tab only). The smoke moves one and back. |
| R56+ | The rest of the homes the same way (the valley map, the Necropolis buildings, the Ledger), then the fight screen's command bar | every home drawn natively |

## Ride-alongs

Small fixes to bundle into the round named. Don't ship them alone.

| Fix | Ride with |
|---|---|
| Tower trophies forge Tower-tier gear | R4 |
| Belt upgrades for potions | R4 |
| Daily quest becomes a choice (daily orders) | R5 |
| Stat respec | R5 (Library) or R11 |
| Frost and Rot paths get a fifth skill | R11 |
| Commander gives Rally in battle | R6 |
| Per-minion kill counts in the Memorial | R12 |
| A dedicated Rift depth probe in the bot | R9 |
| Typed variants of elite affixes | R1 |
| Re-measure `REC_BASE` after kits | R1 |
| Every new string gets Turkish, every new system a Codex page and a tip | every round |

## Parking lot

**Frozen** (Mehmet, 2026-12-03: no new systems for a while). Kept for later; don't start one without asking him.

Ideas worth keeping that are not yet a round:

- **Minion voices**: short lines from evolved minions at key moments (R17 can carry them).
- **Infernal contracts**: the Tower's devils offer a contract per 10 floors: a strong boon for a debt paid later (a minion,
  a building's level, a day lost); unpaid debts send a collector. Ties the Tower, the town and the phylactery (R21).
- **Plague season**: a valley-wide plague that spreads between gates and villages over days; minions with rot traits
  resist; villages lose people (bodies), dread rises. Ties seasons (R25), villages (R20), Ulm (R8).
- **Bone steeds**: a mount raised from beast bodies (R19's wolf den) that cuts travel steps and joins the hero in the back
  row with one action of its own. Ties the map, raising, the hero.
- **Minion morale**: a mood per minion moved by bonds, losses, rest and victories, nudging its attack ±10%. Ties bonds,
  the Memorial, the Pit (R27).
- **The Ledger's own pages**: the player writes short names into blank pages (a minion, a foe, a place) for small
  permanent effects; a page can be torn out to undo. Ties the Memorial, R3's inscriptions, the rival's torn pages.
- **Wandering dead**: unbound undead roam the map at night; bind them with Soul Essence (R26) instead of raising. Ties the
  map, spirits, raising.
- **Rift cartography**: map the Rift's folds as depths are reached; a mapped depth can be skipped or revisited for its
  guardian. Ties the Rift (R9), research (R30).
- **Heraldry**: design the necropolis banner (shapes and colors from the palette); villages and the rival react to it.
  Ties collection (R16), villages (R20).

## Not doing

- Publishing, hosting or deploying the game (only if Mehmet asks).
- Online features, accounts, servers, leaderboards that need a server.
- Monetization of any kind.
- Real-time combat.
- Outside image or audio files, or CDNs (the vendored PixiJS and Google Fonts are the exceptions).
- Recreating any existing game's content, characters or look.

## Shipped

| Round | PR | Date |
|---|---|---|
| Soul Tether, one soul per boss, unique Awakening, B/A/S/Tower/Rift retune | #1 | 2026-11-26 |
| Constitution feeds the army, tier advice refit, Throne-strength Trials paying hearts | #2 | 2026-11-26 |
| Lord of the Eclipse requirement fix, bot raise rate | #3 | 2026-11-26 |
| Design documents (this folder) | #4 | 2026-11-26 |
| R0 Command: the hero draws on the army's power; Tower minions off the foe curve; B/A/S, Tower and Rift retune | #5 | 2026-11-26 |
| Deeper roadmap: full specs per round, idea catalogue, phases and dependency map | #6 | 2026-11-26 |
| A full spec file for every round R6-R18, twelve new systems R19-R30, gaps G28-G39 | #7 | 2026-11-26 |
| R1 PR A: damage types, place profiles, typed affixes, resistance and damage lines | #9 | 2026-11-26 |
| R1 PR B: sixteen foe kits, the Undone, Sweep, kit-aware bot, E/D retune | #10 | 2026-11-26 |
| R2 PR A: move sets, twists and hazards for the gate bosses; the rival's and the Captain's kits | #11 | 2026-11-26 |
| R2 PR B: secret master kits with half-HP rules, warden signatures, boss titles | #12 | 2026-11-26 |
| R4 PR A: heart-forging, minor powers, the Tower forge, the late gold soft cap; abbey gear stays in the abbey | #15 | 2026-11-26 |
| R4 PR B: brewing from role parts, a growing belt, run prep, commissions, the black market | #16 | 2026-11-26 |
| R5 PR A: seven new buildings, levels 4-5, forty specializations, the Charnel Yard, respec, the Embalmery | #17 | 2026-11-26 |
| R5 PR B: the town's dread and its bands, daily orders, upkeep, Bell Tower defenses | #18 | 2026-11-26 |
| Godot client: proof of concept to full port (isometric fights, valley and town in 3D, gothic look, sound, models, icons, QuickJS rules) | #91-#101 | 2026-12-14 |
| Godot pages laid out from the web game's own stylesheet | #102 | 2026-12-14 |
| Godot builds as one file per platform; Godot becomes the game's engine and the GDScript rules port is planned (07-godot.md, phase 7) | #103 | 2026-12-14 |
