# 08 Art direction

Mehmet, 2026-12-16: "game looks ugly ... all of it", then "using assets might help?". He chose (decision card) to use
**free CC0 asset packs by Kay Lousberg (KayKit), recoloured dark**, in place of the bodies and props built in code. Menus
stay drawn in code and are restyled to the same palette. This replaces the older rule "original art only, nothing
borrowed": CC0 packs are allowed. Copying another game's look is still not.

Mehmet, 2026-12-18: the KayKit and Quaternius look reads as cute; he bought dark PS1 (PSX) packs on itch.io and asked
for a dark gothic mood. Round P1 swaps them in where they fit (see below). Their files and licences: [godot/art/psx/CREDITS.md](../../godot/art/psx/CREDITS.md).
Bought packs forbid handing the files on, so **the repo stays private while they are in it**.

## The look in one line

A candlelit crypt at night: warm light on worn, desaturated shapes, black all around, and colour only where it means
something (your green soul-fire, a foe's red eyes, gold for rank, blue for mana, rarity colours on items).

## Palette

| Use | Colour | Where it lives |
|---|---|---|
| Ink (the dark around everything) | `#0b0908` | `Gothic.INK` |
| Stone (frames, floors) | `#3a342e` | `Gothic.STONE` |
| Parchment (panels) | `#1c1612` | `Gothic.PARCH` |
| Bone (text, skulls) | `#dccfb4` | `Gothic.BONE` |
| Dim text | `#948a78` | `Gothic.DIM` |
| Gold (rank, headings, crowns) | `#c9a24a` | `Gothic.GOLD` |
| Crimson and blood (danger, foes) | `#8e1f1a`, `#b2342a` | `Gothic.CRIMSON`, `Gothic.BLOOD` |
| Your dead's eyes and soul-fire | `#9dff8a`, `#7dff9a` | `model.gd` |
| Foes' eyes | `#ff4a2a` | `model.gd` |

Blue and purple stay reserved for Rare and Epic items and for mana. Fonts stay Cinzel (headings) and EB Garamond
(text), no italics.

## Asset packs (all CC0, free tiers, licences beside the files)

| Pack | In the game | Folder |
|---|---|---|
| KayKit Skeletons 1.1 | your raised dead (warrior, minion, rogue, mage) and their weapons | `godot/art/kaykit/chars`, `gear` |
| KayKit Adventurers 2.0 | the living foes (knight, mage, hooded cultist, barbarian, ranger) and the necromancer | `chars`, `gear` |
| KayKit Character Animations 1.1 | one shared rig: idle, attacks, casting, hits, deaths, walking, skeletons' awakening | `anims` |
| KayKit Dungeon Pack 1.1 | floors, walls, pillars, torches, candles, coffins, rubble in the gate rooms | `godot/art/kaykit/props` |
| KayKit Medieval Hexagon 1.0 | the town's buildings (red set, recoloured to near-brown), scaffolding for unbuilt ones | `props` |
| KayKit Forest Nature 1.0 | the valley's pines, bare trees and stones; the town's dead trees | `props` |
| KayKit Halloween Bits 1.0 | the yard: gravestones, the iron fence, dead trees, the tomb, benches, a shrine | `props` |
| Quaternius Fantasy Props MegaKit (Standard) | room dressing: bookcases, shelves, banners, chandeliers, chains, stores, weapon stands, clutter; the yard's camp kit | `godot/art/quaternius/props` |
| Quaternius Stylized Nature MegaKit (Standard) | grass, ferns, toadstools, pebbles, dead, twisted and pine trees in the yard, earth rooms and valley | `godot/art/quaternius/nature` |
| Quaternius Animated Monster Pack | the winged devil (imps, Archdevil, Abaddon, King of Hell), the bat (Stone Gargoyle), the slime (The Hunger) | `godot/art/quaternius/monsters` |
| Quaternius Ultimate Monsters (A7) | the horned demon (lesser devils), the orc (Thorn Troll), ghosts (wraiths), the armoured fly (Lord of Flies) | `godot/art/quaternius/ultimate` |
| Quaternius Ultimate Animated Animals (A7) | the wolf (hounds) | `godot/art/quaternius/animals` |
| OpenGameArt CC0 models (A7) | a rat (rats), a stinging spider-bug (beetles, mites, crawlers, weavers), a stone knight (golems, the glass sentinel) | `godot/art/oga` |

Mehmet, 2026-12-16 (after A1-A5): "Can you mix it with quaternius models and will you add more details to do
background." Quaternius packs are mixed in where KayKit has nothing. Their glTFs are copied by a script that drops the
normal and roughness maps and darkens the colour maps with the same recipe (nature: saturation 0.3, brightness 0.5).
The Ultimate Monsters and Ultimate Animated Animals packs are only on Google Drive; on Dec 17 single files came down
from `drive.usercontent.google.com/download?id=FILE_ID&export=download&confirm=t` (the folder pages list the file ids),
which avoids the zip's quota. Their cute googly eyes are the one thing that fights the look: the atlas's eye-white cell
is made a dim ember and lit by `Atlas_Glow.png` (emission multiplied, so only that cell glows), so they stare out red.

How to fetch a pack again: itch.io's free download (see the project notes); Kenney's site does not answer the cloud
container.

**Recolour recipe** (once per pack atlas, results in `godot/art/kaykit/tex`): saturation x0.45, brightness x0.72,
contrast x1.15, red x1.04, blue x0.86. The hooded figures use `shade_texture.png` (the rogue atlas at saturation x0.1,
brightness x0.42) so they wear grey, not the pack's green. The props' atlases (`props/dungeon_texture.png`, `props/halloweenbits_texture.png`) use the same recipe; the room's stone colour washes the floor and walls. Each creature's own colour (its `MAT` colour) washes the atlas
by 35%, so two kinds wearing the same body still differ. The packs' hats are hidden: they read as toys.

## PSX packs (P1, bought and CC-BY, `godot/art/psx`, credits in its CREDITS.md)

| Pack | In the game | Folder |
|---|---|---|
| McSteeg PSX Skeleton Warrior | every skeleton: your raised dead and bone foes; its own 14 animations; three bone textures and three armour sets by role | `mega/skeleton` |
| McSteeg Knight | the knight foes (metal); its sword is the skeletons' weapon | `mega/knight` |
| McSteeg Village Buildings | the town's buildings and the valley's houses, each fitted into the old building's box | `mega/village` |
| McSteeg Boxes and Barrels, Mine Props | barrels, crates, chests, the barrel stand, torches | `mega/props` |
| PSX Dungeon (Goblinatron, CC BY 4.0) | the rooms' walls, pillars, flagstones, candles, chandelier; the valley's stone arches | `dungeon` |
| Halloween Graveyard | the tomb, coffins, benches, a tombstone, the cauldron; the earth rooms' floor texture | `graveyard` |
| PSX Modular Graveyard (BlenderVoyage, CC BY 4.0) | gravestones, the yard's fence and its pillars | `graveyard` |
| Retro Tree Pack (Pizza Doggy) | dead and living trees in the yard, valley and town | `trees` |

How it works: `KayKit.PSX` maps an old piece's name to a PSX piece (file, node, the axis or box it is fitted to, the old
size). `KayKit.prop/prop_mesh/has_prop` and the Quaternius loaders (`arena._qp`, `world._q_h`) ask it first, so every
spot, scale and footprint the rooms, yard, valley and town give stays as it was. Each PSX piece is baked into one mesh
(cached), its textures filtered nearest, darkened x(0.78, 0.74, 0.68) and without normal maps. The skeleton and the
knight are `Model.Q_LOOK` bodies (`psx: true`): their own rig and animations, nearest filtering, the sword on the right
hand bone. They have no casting animation, so a raise or a spell plays the attack.

Left as they were: the necromancer and the living cloth, flesh, wood and spirit foes (KayKit), the A7 and Q1 monsters,
the mine, well, scaffolding, rocks, shrine and the Quaternius room dressing that has no PSX match. Not used: the
villagers (no role: the town's walkers are your army), Pizza Doggy's paintings, wood and metal textures (no clean
target), its ambience (no converter to .ogg on the machine), the free CC0 medieval town (the McSteeg houses were
already fitted), the CC0 PSX skeleton (no animations, McSteeg's has 14) and The Wrapped (no creature it fits without
new rules).

## Who wears what (`scripts/kaykit.gd`)

- The necromancer: the hooded figure in violet-grey with a skull staff burning in the weapon's tier colour.
- Your raised dead: the PSX skeleton by role (P1: vanguard in the first armour, reaper the second with a dark bone
  texture, hexer and mender the third without a sword, others bare bone with a sword). A raised spirit is a pale
  hooded shade.
- Living foes by material: metal the PSX knight, cloth a mage (casters) or a hooded cultist, flesh a barbarian, wood a ranger,
  spirit a shade; bone foes are skeletons.
- A7: hounds are the wolf, rats the rat, beetles, mites, crawlers and weavers the spider-bug, the golems and the Glass
  Sentinel the stone knight (its bare body takes a dark stone washed in the creature's colour), the lesser devils
  (Chain Devil, Infernal Duelist, Cinder Matron) the horned demon, the Thorn Troll the orc, the wraiths a pale
  half-seen ghost (a skull-faced one for the lesser ones), the Lord of Flies the armoured fly. Only crystals (Soul
  Tender) and creatures of stone, glass, chitin or fur with other names keep the chunky bodies built in code (A3b).
- Quaternius monsters (Q1): imps, the Archdevil, Abaddon and the King of Hell are the winged devil; the Stone Gargoyle
  the bat; The Hunger the slime (`KayKit.quat_of`, foes only).
- Bosses wear a dark gold crown, elites a torc. Corpses on the raise screen keep their living shape.
- Your raised dead stand at 0.86 of a foe's size and a raised boss at 1.3 times that (a foe boss is 1.7); a row of more
  than four is staggered and spread wider (`arena.slot_pos`), so a full army of ten does not overlap (Mehmet, Dec 17).
- Options: `Model.kits_on = false` brings back the bodies built in code.

## Rounds

| Round | What | State |
|---|---|---|
| A1 | KayKit fighters in fights, the yard, corpses, army cards, valley and town walkers; attack, cast, hit, death and walk animations | done (#176) |
| A2 | Rooms and props: pack flagstones (earth for the warren, barrow and orchard) on every room floor, stone walls with wall torches behind the built rooms, pack candles and standing torches, coffins in the crypt, benches in the cathedral; the yard's gravestones, fence, dead trees and tomb from Halloween Bits | done (#177) |
| A3 | Town buildings from Medieval Hexagon (bell tower, church, barracks, smithy, tavern, mill, mine, market...), scaffolding for unbuilt ones, sooty when burnt; the valley's pines, bare trees and rocks and the town's trees and graves from the Forest and Halloween packs | done (#178) |
| A3b | The creatures the free packs have no body for, rebuilt in the packs' chunky shape (`Model._golem_k/_crystal_k/_insect_k/_beast_k`, flat colours, no grit): golems from the Forest rocks with a burning crack and moss on old ones, crystals as a gem-headed shard body with its own light, insects with split wing cases and big eyes (crawlers longer-legged, mites rounder), beasts with big heads and stubby legs (rats: round ears, bare tail). `godot/dev/gallery.gd` draws them all in a row | #181 |
| A4 | One grade over the 3D view (saturation 0.82, contrast 1.08, brightness 0.97 on the arena's environment); the valley's places from the packs (stone arches over the gates' glow, houses, a well, the mine, a ring of stones, graves, the shrine; the Hell Tower and gallows keep their shapes) | #179 |
| A5 | Menus and panels: every frame is one drawn plate (`Gothic.plate`: cut corners, a field lit from above, a bevelled rim; panels add a gold hairline and corner brackets; cards and page boxes keep their edge colour as a strip on the left, `Gothic.card`); buttons are bronze-rimmed plates (gold on hover, crimson when pressed); the top band gets a gold seam; the title has the hooded necromancer casting over the fire with four of the dead round it, and no Speed/Menu buttons; the cathedral's glass dimmed | #180 |
| Q1 | Quaternius mixed in: monsters for devils, the gargoyle and The Hunger (`Model._build_q`, `KayKit.quat_of`); every room dressed along its walls by place (`arena._q_dress`: a library for the cathedral and abbey, chains and stores for the crypt, arms and banners for the throne, weeds and stones in the earth rooms, the camp kit in the yard); the valley's woods mixed with Quaternius trees and its open ground and river banks covered in grass, ferns and toadstools (`world._q_h`) | done (#182) |
| A7 | The last gaps: real CC0 bodies for every creature that was still built in code or wore a stand-in (see "Who wears what"; `Model.Q_LOOK` holds each body's file, size, hover and animations, `KayKit.quat_of` who wears it; a body with no idle stands in its walk's first pose, one with no death is tipped over whole). Sound: bells for a level or unlock, a gong for a warning, four recorded thunders, recorded rain and crickets, and a victory sting when a room is won. The smoke test fails if any of these files or bodies is missing | this PR |
| P1 | The bought PSX packs swapped in for KayKit and Quaternius (see "PSX packs"): skeletons, knights, room walls, floors, pillars, candles, the yard's graves, fence, tomb and trees, the town's buildings, barrels and crates; the replaced pack files removed | this PR |
| A6 | Sound and effects from CC0 packs (sources in `godot/audio/CREDITS.md`): a recorded track for every place (home by dread band, each gate, the Tower, the Rift, the siege, three boss tracks and two for second phases, a defeat sting), picked by `Sound.track_for(scene)` and crossfaded like the made themes; recorded effects (`audio/sfx/KIND_N.ogg`: swords, shield blocks, bone cracks, rattling bones with moans for raising, spells, coins, roars, a page turn on every press), a different one each time, pitch ±6%; the yard's fire, wind, cellar drips and storm as recorded loops; flipbook effects (`scripts/vfx.gd`, Brackeys VFX Bundle) on hits, heavy blows, wards, mends, hexes, deaths (smoke), bosses (fire ring, blast) and the raised climbing out in green wisps. Anything without a recording still uses the made sound | done (#184) |

## Open art work

- **Crystals** (Soul Tender) still wear the chunky body built in code: no CC0 crystal creature was found.
- Quaternius' Bestiary kit (goblins, demons, a lycan) is not CC0 (its own licence), so it was left out.
- **Mehmet's verdict.** He has not yet said whether the packs fixed "looks ugly". Ask him to play and name what still
  looks wrong before planning another art round; the chibi KayKit proportions are the likeliest complaint (P1
  replaced the skeletons, knights and most props; the necromancer and other living foes are still KayKit).
- **Reading load (R103)**: a long explanation goes on hover (`screens._brief`, `_hint`, `Gothic.wrap_tip`) or into a
  closed How it works fold (`L_Inside._fold_ledes`, native client only), never as a paragraph above what you can do.
  Keep new screens to that: a sign and a short line, the rest one hover away.
- **Pages that are still text**: the Codex, help and settings (reference text, fine as pages) and the Heartforge's
  reforge swap.

## How to check art

- `xvfb-run -a -s "-screen 0 1600x900x24" godot --path godot --rendering-driver opengl3 -s res://dev/gallery.gd -- --out=/tmp/g.png [--kits=0]`
  renders every creature body in a row (with `--kits=0`, the bodies built in code).
- Screenshots of places: `--shot=PATH --at=enter --gate=N`, `--at=town --tab=town|vmap`, `--at=menu` (see
  [systems/17-saves-and-tooling.md](systems/17-saves-and-tooling.md)). Post before and after images with every art round.
- New pack files: copy only the models used, run `godot/dev/qimport.py` (Quaternius) or recolour the atlas once (KayKit),
  then `godot --headless --path godot --import`, or `load()` returns null.
