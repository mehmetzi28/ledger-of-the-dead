# 2. Systems

How every system works on `main` today: its rules, key numbers, unlocks and where its code lives. One file per area in
[systems/](systems/), so a round reads only the files it touches. Code paths are `godot/game/*.gd` (rules and pages) and
`godot/scripts/*.gd` (the client); [docs/source-map.md](../source-map.md) says which file holds what. Most entries name
the round that built them (R-number, [05-roadmap.md](05-roadmap.md)). Connections between systems are in
[03-connections.md](03-connections.md), numbers to aim for in [04-balance.md](04-balance.md).

| File | Systems in it |
|---|---|
| [00-unlocks](systems/00-unlocks.md) | When each system opens; the pacing table `UNLOCK` (R38) |
| [01-core-loop](systems/01-core-loop.md) | Days and watches, the daily quest, the Board and the dawn page (R32), the Purse (R33), the valley's people (R34), a minion's story (R35), after the rival (R36), the town's dread, a gate run, doors, events between rooms, defeat, farming falloff |
| [02-hero](systems/02-hero.md) | Stats, Command, base actions, skills, Endurance, signatures and runes, mastery paths and capstones, Souls and ultimates, the pantheon and the gods in every house (R43), the hero's marks (R44), titles |
| [03-combat](systems/03-combat.md) | Turn order, foe strength, rows, intents, the Soul Tether, free orders, damage types, foe kits, statuses, bosses, elite affixes, unique powers, fights one action can't skip (R39) |
| [04-army](systems/04-army.md) | Raising, roles, traits, the Undone, evolution, fusion, gear-bearers, charms, the Hexer, Elder actives, nemeses, kills and names, bonds, the Memorial, the Reserve, expeditions, Rally, the dead remember (R46) |
| [05-loot-and-gear](systems/05-loot-and-gear.md) | Items, drops, bonus lines, sets, Awakening, heart-forging, brewing, the belt and the bag |
| [06-economy-and-town](systems/06-economy-and-town.md) | Gold, the Market, buildings and specializations, the bounty board, commissions, every sink |
| [07-gates](systems/07-gates.md) | The six gates and Vane Abbey, the last page, Sweep, gate difficulty, cursed gates, omens, valley events, secret masters |
| [08-valley](systems/08-valley.md) | The valley map, roads and sites, villages, raids and allegiance, corruption and forms, seasons and weather |
| [09-hero-body](systems/09-hero-body.md) | Scars and the hero's marks (R28, R44) |
| [10-making-the-dead](systems/10-making-the-dead.md) | The Bone Workshop, bloodlines and retirement, the grave garden, spirits and soulbinding |
| [11-houses](systems/11-houses.md) | Apprentices, the Bone Pit, the crypt beneath, necromantic research |
| [12-climbs-and-modes](systems/12-climbs-and-modes.md) | The Hell Tower, the Rift, weekly Trials, modes, challenge codes and the play log, collection, New Game+ and ascension, the deep places (R45) |
| [13-war](systems/13-war.md) | Siege nights and tiers, the Rival and the rival's war |
| [14-knowledge](systems/14-knowledge.md) | Bestiary mastery, records, the Codex, the finished cuts (R37) |
| [15-story](systems/15-story.md) | The Ledger's six acts, torn pages, boss voices, the final choice |
| [16-presentation](systems/16-presentation.md) | The Godot client: the screen, the field, fighters, fight feel, sound, language |
| [17-saves-and-tooling](systems/17-saves-and-tooling.md) | Saves and settings, running and testing (smoke, hunt, shots, gallery, tests, bots), building |
| [18-one-night](systems/18-one-night.md) | Each gate that has a night (Warren, Crypt, Barrow, Cathedral, Orchard, Vane Abbey) as one long walk by night: light, hunter, wishes, secret |
| [19-town-by-day](systems/19-town-by-day.md) | The town rebuilt around the night: ten pages (built), four things to collect, one night a day (planned) |
| [20-last-pages](systems/20-last-pages.md) | Eight endings, by whom you gave to the lantern: the count, who gets which, the scene |

When a round changes a system, update its file in the same PR. A new system gets a section in the file of its area,
or a new numbered file if it fits none; add it to this table and to the unlock table in 00.
