# 08 Art direction

Mehmet, 2026-12-16: "game looks ugly ... all of it", then "using assets might help?". He chose (decision card) to use
**free CC0 asset packs by Kay Lousberg (KayKit), recoloured dark**, in place of the bodies and props built in code. Menus
stay drawn in code and are restyled to the same palette. This replaces the older rule "original art only, nothing
borrowed": CC0 packs are allowed. Copying another game's look is still not.

**Mehmet, 2026-12-22: "redo everything in game yourself with more detail."** The packs are on their way out: every model
is being replaced by our own, area by area (see [Our own models](#our-own-models)). Don't add or propose new packs.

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

Text has six sizes and no others, named in `gothic.gd`: `NUM` 13 (a number on a tile), `NOTE` 15 (what goes under a
name), `TEXT` 17 (sentences), `NAME` 19 (what a card is about), `HEAD` 22 (a page's parts) and `TITLE` 28. The grey for
quiet text is `DIM` `#ada18b`, 7 : 1 on the page; `OFF` is only for what is switched off. A colour that carries meaning
goes through `Gothic.readable`, which lifts it until it stands out. Text that may outgrow its tile has the whole of it
on hover. `dev/textcheck.gd` measures all of this on every page, in both languages, and runs in CI.

## Our own models

Built from code with Blender's Python module, no Blender window needed. `godot/dev/blender/kit.py` is the modelling kit
(blocks, outlines given depth, pointed arches, bars, skins of stacked loops, a skull, walls laid in courses of stone at two
triangles a stone, cutting one shape from another); `make.py`, `arms.py` and `town.py` hold the models; the results are `godot/art/own/NAME.glb`.

- **Python for it**: `bpy` installs only on the one Python version it was built for (5.1.2: Python 3.13), not on a newer one; make the venv with that.
  On Mehmet's PC it is ready in `AppData/Local/lotd-bpy`: Python 3.13 in `python/`, the venv with bpy 5.1.2 in `v/` (`v/Scripts/python.exe`).
- **Make them**: `python3 -m venv v && v/bin/pip install bpy==5.1.2`, then
  `v/bin/python godot/dev/blender/make.py godot/art/own [function ...]` (all of them take under half a minute), then `--import`.
- **Kin** (`kin_rooms.py`, `kin_land.py`): the pieces used often have siblings of the same footing, front and scale, listed in
  `KayKit.KIN`. `arena._kit`/`_own` and `world._kit_h` let the spot choose one of them (`KayKit.kin`: a hash of the place and
  the room, never the rules' dice). To add one: model it, `--import`, name it in `KIN`. A piece something stands on, or
  that has to match its neighbour, gets no kin.
- **Rooms**: `arena.set_theme(gate, night, room)` lays and dresses each room of a gate in its own way (day and room number), the
  same after a reload: paving from `FLOORS`, wall bays shuffled from `BAYS`, a pair of pillars from `PIERS`, two bigger pieces from
  `FEATURES`. How it is built comes from `PLANS` (which bays of the back wall are set back, where the doorway stands; the right
  end stays straight for a boss's lair), its walls from `HOUSE` where the gate has its own, and what stands in the part set back
  from `ALCOVE`. In the Warren, the Barrow and the Orchard every other room is walled (`_of_stone`). Look at room N with `--shot=PNG --at=enter --gate=G --dress=N`.
- **Paint**: no textures. Each corner carries its colour: the material's base, baked shade, dirt toward the ground, moss on
  tops, a slight change from face to face. Faces nobody can see are dropped. `gain` lightens a model seen from afar at night
  (the town: 1.7).
- **Style**: chunky bevelled shapes at KayKit's sizes, but gothic: pointed arches, buttresses, skulls, chains, breaks and moss.
- **Budget**: under about 1,000 triangles for a piece that repeats, about 5,000 for a building.
- **In the game**: `KayKit.OWN_OF` (props) and `OWN_GEAR` (weapons) in `scripts/kaykit.gd` name the pack piece each of ours
  stands in for, so the scenes ask for the same names as before; a model with no pack piece before it is `own/NAME`. The
  town's buildings share one measure (a door is about two high); `world.KIT_BUILD` says how tall each stands. Every front looks to +z; the viewer in the yard, town and
  valley stands at yaw 45°.

| Round | Area | State |
|---|---|---|
| O1 | Graveyard: crypt, vault, nine kinds of grave, calvary cross, obelisk, urn, fence, gate, lamp post, coffins, shrine; the skeletons' bone-hilted blade | done |
| O2 | Weapons and shields (`dev/blender/arms.py`): swords, axes, dagger, staffs, wand, grimoire, six shields, bow, crossbows, quiver, arrows. The packs' weapons and the graveyard pieces O1 replaced are deleted | done |
| O3 | Town (`dev/blender/town.py`): a building for each of the twelve trades, the market, the Pit, the crypt stair, a scaffold for unbuilt plots, the wall (whole, breached, tower) and gate posts; in the valley the houses, well, ruin and mine (the arch over each gate made way for O20). The Medieval Hexagon pack and Kenney's walls are deleted. The siege camp and the stores standing about the streets move to O4, which makes the same barrels, crates and tools | done |
| O4 | Gate rooms (`dev/blender/rooms.py`: floors, walls, pillars, furniture, lights, stores, bones, clutter; `sets.py`: each room's own pieces, the bosses' lairs, the Hell Tower, the Rift, the siege wall and gatehouse, the besiegers' camp, the yard's fire and open grave). The floor runs on under the walls and out into the dark (`arena._apron`). The Dungeon Pack, Kenney's kit and Quaternius' props are deleted | done |
| O5 | Nature (`dev/blender/nature.py`): firs, bare, twisted and gallows trees, thorn, grass, reeds, fern, toadstools, boulders and crags; in the valley one skin of land with hills and a cut river bed, trodden roads and plank bridges (`world._valley_ground`), the Hell Tower, battlefields, the gallows, the den and the ring of stones. The Forest, Halloween and Stylized Nature packs are deleted | done |
| O6 | Bodies (`dev/blender/bodies.py`): skeleton warrior, minion, guard, rogue and mage (two bodies since O19), the necromancer, shade, cutpurse, acolyte, knight, ghoul, scarecrow, a boss's crown and an elite's torc. Drawn at a man's proportions, then `squat` broadens head, hands and frame (Mehmet's pick, "in between"). They keep the shared rig's bone names, so the clips still play (`KayKit._fit` moves them onto longer legs) | done |
| O7a | Creatures (`dev/blender/creatures.py`): hound, rat, beetle, mite, spider, coffin crawler, imp, gargoyle, bat, the Lord of Flies, The Hunger, each with a small rig and six clips of its own (`idle, walk, attack, attack2, hit, death`); in `bodies.py`, on the shared rig: horned devil, troll, golem, crystal body. The Quaternius and OpenGameArt packs and every body built in code are deleted | done |
| O7b | A body of its own for each boss (`dev/blender/bosses.py`; its weapons in `arms.py`): the six gates' bosses, the Gate Hound, the four siege leaders, the eight of the Hell Tower, the six of the Rift and the six of the deep gates (the Cinder Wyrm on a rig and clips of its own). With The Hunger and the Lord of Flies from O7a, no boss shares a body | done |
| O8 | Our own animation clips (`dev/blender/clips.py`): 49 moves for the shared rig in `art/own/clips.glb`: a guard stance and blows for each way of fighting (one hand, two hands, shield, two blades, staff, bow, crossbow, fists), casts, walks for the living, the dead and staff bearers, falls and risings; skeletons fall apart into a heap and pull themselves together. The rig itself is ours too (`bodies.rig()`), so nothing of KayKit's is left. Fires got real flames (`kit.blaze`: a hot heart with tongues round it): lit bowls and torches had been washed out white by the lamps beside them, because a glowing face still took light; it is black now and shows only its own | done |
| O9 | The 11 fight-effect sheets (`dev/blender/effects.py`): splinters, blood, a ward of turning plates, rings and bursts of torn flame, smoke, cold glints, a vortex, a gathering charge and the souls that rise, all cut from flat faces like the models. Every frame of a sheet lies in one flat scene, so a sheet is one render; what the game tints is grey. See them all with `--shot=PNG --at=enter --gate=3 --fxdemo` | done |
| O10a | A head of its own for each of the 57 kinds of people you fight (`dev/blender/people.py`, table `KayKit.WHO`), a dire wolf, a bear and a flight of crows, the robes and staffs you unlock worn on the field, and the faces on cards photographed from these bodies (`dev/faces.gd` to `art/pics`) | done |
| O10b | The 78 item pictures: a model of each (`dev/blender/items.py`), photographed by `dev/items.gd`; only the photographs are kept | done |
| O11 | Packs out: their files are all gone, and so is the code that drew boxes and cylinders when a pack was missing; every scene now counts on our own models. The town page shows photographs of our own buildings (`dev/items.gd -- --town`) | done |
| O12 | Fewer repeats (`dev/blender/kin_rooms.py`, `kin_land.py`): about 140 more environment models as kin of the ones seen most: paving for each gate (tiles, slabs, boards, rutted earth, grave slabs), twelve wall bays, five pillars, stores, bones, lights, grave markers, trees and growth, houses, town wall, lamps, fences; and no two rooms of a gate dressed alike | done |
| O13 | The Ashen Barrow by night (`dev/blender/night_barrow.py`): four bays of burnt standing stones (plain, carved, hot at the seams, fallen in), the lintel, the oath table, the split floor and what looks out of it, the woodpile, the cold spring, the last fire | done |
| O14 | Vane Abbey by night (`dev/blender/night_abbey.py`): the wall of wax faces and the mask the Hunger wears, the keepers' seat, the scribe's desk (dark and lit), the chained books, two bays of cloister | done |
| O15 | The Hollow Cathedral by night (`dev/blender/night_cathedral.py`): confessional, choir stalls, bell, fallen window, saint, reliquary, relic heap, hymn rack, organ | done |
| O16 | The Throne of Ash by night (`dev/blender/night_throne.py`, models `thr_*`): the kneeling, the waiting and the seated dead, court robes, portraits, a wall of names, the desk, the table, the chain; and `thr_clips.glb`, three moves of our own for the shared rig (go down on your knees, kneel, sit), which only that night loads | done |
| O17 | Walls and doorways of each gate (`dev/blender/night_walls.py`, 32 models): pale tracery, glass, tombs and curtains for the Cathedral, black panels and gold for the Throne, plaster, oak and books for the Abbey, small red brick for the Warren, great stones and cells for the Barrow, dry stone and hedge for the Orchard, a doorway for all seven; a floor step and the sides of a drop | done |
| O18 | Your own story (`dev/blender/tale.py`, 10 models): the stand the Ledger lies on (`_ledger_on` in `ending_place.gd`), Linnet, the ferryman, the boat with its oar, the landing, her lantern, her stone, and the poses they stand, sit and point in | done |
| O19 | The dead rise (R117): a body each for the mender and the hexer in place of the shared `skeleton_mage` (`bodies.py`), eight signs of who they were (`people.py`, `chest_*`), the reaper's hood and cape in purple (`reap` in `kit.COL`) | done |
| O20 | The valley (R120): a landmark for each gate in place of the one arch over all of them (`dev/blender/landmarks.py`, 14 models `lm_*`: each standing and fallen; the arch, `gate_arch`, is deleted), and the mist the land fades into (`scripts/valley_mist.gd`, a shader, no model). What each is: [R120](rounds/R120-the-valley.md) | done |

## Who wears what (`scripts/kaykit.gd`)

- You: the necromancer, a deep cowl over a wasted face, a feather mantle, skulls at the shoulders, the Ledger chained at
  the hip, a skull staff burning in the weapon's tier colour.
- Your raised dead: skeletons by role (vanguard a horned warrior, reaper a rogue in a purple hood with two blades, the rest
  minions in grave wrappings, one in three a guard in his kettle hat). A raised spirit is a shade.
  - **Mender** (`skeleton_mender`, size 0.95): the wake-keeper, low and wide. A linen wimple with an iron wheel of candles lying on it, a pleated
    robe, a stained apron, bandages at the hip; `hand_lantern` in her hand hangs straight down, burns green and lights nothing.
  - **Hexer** (`skeleton_hexer`, size 1.05): the nailed one, tall and narrow. Coffin nails fanned from the skull, a cloth over the eyes, a tight
    worn blue robe (`hex`), an open claw of a left hand, always the skull staff.
- **Signs of who they were** (`KayKit.SIGNS`, R117): one worn piece on the chest bone of a raised role skeleton, in its kind's own colour (blue and
  purple kept faint), brighter than the bones. Who wears one carries no quiver.

  | Sign | Who | Shape |
  |---|---|---|
  | `bedroll` | townsfolk, thieves | a blanket roll across the back, a pan at its end |
  | `hump` | ghouls, brutes | too many ribs, broken out through the back |
  | `pauldron` | soldiers, knights | one great split shoulder plate |
  | `halo` | clergy, choir | a brass sun behind the neck, a third of it gone |
  | `net` | the drowned | a sodden net from the shoulder down the back |
  | `stake` | the burnt | the charred stake he is still tied to |
  | `branch` | the Iron Orchard | a bough grown out of the shoulder, with fruit |
  | `wing` | hell | one broken wing, hanging |

  **To give a new kind a sign**: one row in `SIGNS`, the kind in lower case. A kind of people in `WHO` needs one (a test checks it), unless it
  rises as a shade; a kind that keeps its own body gets none. A new sign is a `@chest` piece in `people.py`, built with
  `make.py ... chest_NAME`: clear of the ribs and of raised arms, over the right shoulder (x < 0), the one the camera sees.
- **Age** (`Model.CLEAN`, `EMBER`, `SIGN`, by stage: plain, Greater, Elder, Ancient, Eternal): dirt off the bones 0, 0, 37.5, 37.5, 75% (never all,
  or bone looks like plaster); ember in the ribs 0.065, 0.08, 0.08, 0.105, 0.13; sign 1, 1, 1.1, 1.1, 1.2 times its size. Kept bodies do not show it.
- Living foes by material: metal a knight in a great helm, cloth an acolyte (casters) or a cutpurse, flesh a ghoul, wood a
  scarecrow, spirit a shade; bone foes and anything named a skeleton are skeletons.
- Creatures (`KayKit.creature_of`, by name, then by what they are made of): hounds and other fur the hound, rats the rat,
  beetles and other chitin the beetle, mites the mite, weavers the spider, crawlers the coffin crawler; ash husks and other
  stone the golem, glass the crystal body; Chain Devil and Infernal Duelist the horned devil; the imp, the troll, the
  gargoyle, the Lord of Flies and The Hunger their own. Raised golems, crystals, insects and beasts keep their shape. `Model.CREATURES` holds size, crown and torc places.
- Eyes and other lights are a model's second paint (`own_glow`): red for foes, green for yours. Bodies also catch a soft
  light of their own (`arena`, layer 2), so a dark cloak reads on a dark floor.
- A10: arms are picked per fighter from its key (`KayKit.arms_of(body, role, key)`): skeleton vanguards an axe or blade
  with either large shield, minions a blade or axe (sometimes a small shield) or a crossbow and quiver, knights a sword
  with the badge or square shield or a two-handed sword, barbarians a great axe or two axes, rangers a bow or crossbow
  with a quiver, cultists one or two daggers, casters a staff or a wand and book. A third of fighters carry broken
  arrows in the chest or back; each is up to 5% larger or smaller and a little lighter, darker, warmer or colder. Your
  dead are grimier and have a green ember in the ribs; elites are darker.
- Bosses (`KayKit.BOSSES`: a piece of the name, then body, right hand, left hand) keep their own colours, wear no added
  crown or broken arrows, and keep their body when you raise them. Their bar sits above the tallest thing on their head
  (`Model.over`). To see any of them in any gate's lair: `--shot=PNG --at=enter --gate=N --bossas=NAME`. The smoke test
  fails if a boss with a title has no body.
- A boss without a body of its own (the rival's lieutenant) wears a dark gold crown, elites a torc. Corpses on the raise screen keep their living shape.
- Your raised dead stand at 1.14 of a foe's size and a raised boss at 1.25 times that (a foe boss is 1.7), since an army is
  six at most (Dec 24; it was 0.86 with up to 13). A side of eight or fewer in up to three files stands 1.3 times wider apart (`arena.WIDE`); a row of
  more than four, which foes still have, is staggered (`arena.slot_pos`).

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
| A8 | Music overhaul: every recorded track replaced from the dark PS1-horror packs in the asset library (Crow Shade, Pablo Alegria, RyanAvx, CAPTNPHANTOM), one mood throughout: slow melancholic pieces at home, creeping ambience in the gates, long drones in the Tower and Rift, horror combat and chase tracks for bosses, a death sting. Same file names, so `Sound.track_for` is unchanged; licences and credit lines in `godot/audio/CREDITS.md` (three makers ask for credit). Ambience loops and effects unchanged | this PR |
| A10 | Richer creatures and fights ("enrich creatures and fights"). Gear from KayKit Skeletons' unused pieces (Shield_Large_B, Shield_Small_B, Quiver, two arrow stubs) and per-fighter arms, wear, size and colour from the key (see "Who wears what"); your dead grimier with a green ember in the ribs, elites darker; the golem's toy colours and The Hunger toned down. Fights (`arena._mat_burst`): each hit throws off what the body is made of (bone chips, orange sparks off metal, grey grit off stone and glass, a pale wisp from a spirit, blood from flesh and fur, dark ichor from chitin, dust off wood and cloth); a heavy blow or death leaves a dark mark beside a body that bleeds, a fallen skeleton (and your fallen dead) spills a skull and bones (`_splat`, `_remains`: at most 24 per room, gone when the room or fight ends, Medium and High graphics only, placed from the fighter's key, never the rules' dice). `dev/gallery.gd` has a second row for the packs' people and your dead | this PR |
| A9 | Richer low-poly scenes (Mehmet: "go with low poly art, enrich current style"; a PS1 look was tried and rejected). Kenney's Graveyard Kit (CC0) and unused Halloween Bits pieces added in the same darkened look. **Yard**: two mausoleums and a crypt behind the fence, obelisks, urns and candles by the tomb, lamp posts at the fence corners, ten more gravestones and crosses of other kinds, bones, skulls and stones in the dark corners, the lantern tree, three dark bats circling over the graves. **Town**: the wall rebuilt from the kit's stone wall (a column every third piece, some broken), worn cobbles on every road, patches of darker earth and moss on the bare ground, the kit's lamp posts, braziers on the gate posts, mausoleums behind short iron fences in the empty corners, more graves, crosses, urns and obelisks, barrels, crates and scrap by the work buildings, weeds, pebbles and toadstools. **Rooms** (`arena._a9_dress`): clutter by place along the back, left and right edges and in the near corners (coffins, urns and candles in the crypt, bones and stumps in the warren, broken stones and weapons in the barrow, chalices and benches in the cathedral...), two candle-lit corners in the crypt, cathedral and abbey, two rats running along the walls of the warren and the crypt; the field stays bare. **Valley** (`world._a9_valley`): crosses and graves by the graveyards and shrines, a lamp post at every crossroads, stumps and standing stones in the woods, six ruined walls in the open. **Light**: ambient 0.55 -> 0.48, saturation 0.82 -> 0.76, contrast 1.08 -> 1.1, the fog leans to a cold blue-grey and thickens near the ground (height fog), the map's daylight a little dimmer and colder. Bats and rats only at Medium and High graphics; all placement has its own fixed seed. Credits for every pack: `godot/art/CREDITS.md` | this PR |
| A7 | The last gaps: real CC0 bodies for every creature that was still built in code or wore a stand-in (see "Who wears what"; `Model.Q_LOOK` holds each body's file, size, hover and animations, `KayKit.quat_of` who wears it; a body with no idle stands in its walk's first pose, one with no death is tipped over whole). Sound: bells for a level or unlock, a gong for a warning, four recorded thunders, recorded rain and crickets, and a victory sting when a room is won. The smoke test fails if any of these files or bodies is missing | this PR |
| A11 | Animation pass (R110, "smoother walk, attack, hit and death animations"), all from the KayKit Character Animations already in the game (no new files). **Blows by weapon** (`Model._kit_moves`): two-handers chop, sweep and thrust, dual blades cross, shield-bearers cut and bash, daggers stab, bows draw and loose (the bow moved to the left hand), crossbows level and shoot, casters thrust their staff; taken in turn, not alike in a row. **Timing** (`Model._act_play`, `LAND`): each blow lands when the figure's step in arrives (45% of the beat): the wind-up is sped up (at most 2.4x) or partly skipped, the follow-through plays at 1.25x, and it cross-fades back to the idle before the clip ends; every change of clip blends (0.15 s), and each body idles at its own pace. **Stances** (in fights only, `set_ready`): a vanguard's shield held up (it takes a blow on the shield), a two-hander held ready, a bow held low. **Hits**: a blow does not stop a swing already coming down. **Archers** (bows and crossbows) shoot an arrow from where they stand instead of stepping in (`arena._blow`). **Turning**: a fighter turns to face a foe off to its side as it strikes and turns back. **Deaths**: blended in; a flyer drops instead of snapping to the floor. **Getting up**: a fallen pack body gets up where it lies (a skeleton pulls its bones back together, `Skeletons_Death_Resurrect`) instead of being rebuilt; a raised one climbs out of the ground (`Skeletons_Spawn_Ground`). **Walks** keep pace with the ground (`STEP`): the valley band runs, the town's walkers stroll (0.75 -> 0.4 units a second) so their feet no longer slide. The smoke test checks blows by weapon, shooters, shields, getting up and running (`main._anim_check`); clips: `--shot --at=enter --animdemo` with `--write-movie` | done (#211) |
| A12 | Boss fight showcase (R111). **Lair** (`arena._lair_build`, built by `_sync_lair` for the room's boss and cleared with the room): a dais with a turning ring of runes in the place's colour (`LAIR_COL`), two tall fires on decorated pillars, a spotlight and a dust shaft, and a set piece behind the boss by gate: Rat King a heap of earth and bones with a crown of skulls and eyes in the dark; Crypt Warden an iron gate with chains, a keyring and upright coffins over a pool; Ember Knight a forge-altar, a weapon stand and an ember pit throwing sparks; Bishop of Teeth a high altar under a tall red window, candles, a lectern; Orchard Mother a great twisted tree with hanging cages and glowing rust fruit; Pale Sovereign a chandelier, banners, coin and a gold-edged carpet before the throne; The Hunger a well of ink with lecterns and scrolls; the Tower, the Rift and sieges an altar with skull candles. **Entrance** (`arena.boss_intro`, `main._boss_card`): the boss waits unseen (`intro_key`) in the dark lair; the camera comes to it, the fires catch one by one, the ring wakes, the boss rises in its gate's way (rats and dust, cold mist, a fire column, candle-light, leaves and rust, falling gold, ink) and rears up; a title card (a dark band with gold rules, "Boss", the name, an epithet from `BOSS_TITLES`, translated in Turkish); any click or key skips it. **Music**: `boss_horn` (CC0, stumpystrust) as a boss enters and `boss_phase` (CC0, congusbongus) at its second phase; its track waits under the cue (`Sound.CUE_WAIT`). **Second phase** (`arena.boss_phase`, also from the foe's new `p2` view flag so a loaded game or a deep boss's second rule shows it): the ring, fires and spotlight go red, the room's light and fog redden, the floor cracks round the dais, the boss smoulders (`_aura_on`), a "Second phase" banner. **Death** (`arena.lair_dead`): the fires gutter, the ring goes dark, dust falls. The smoke test builds, reddens and puts out every place's lair (`main._lair_check`); shots: `--bossfx=phase|dead`, `--introshot=PATH,SEC` | this PR |
| A13 | Livelier town and valley (R112), from the models already in the game (no new files). **Still dressing** (`dress.gd`): tools of each building's trade, level banners, scorched ruins with fire and smoke, dark unpaid buildings, siege works (palisade, caltrops, oil, catapult, wards), the state of each valley place. **Moving folk** (`folk.gd`): your own dead at work, guards, the reserve on the wall, squads, nemeses, the siege column and its camp, villagers, crows. **Camp** (`arena._yard_duties`): one paces, one digs, two spar. Small bodies cast no shadow, still pieces are batched, and crowds thin out on lower graphics |
| A6 | Sound and effects from CC0 packs (sources in `godot/audio/CREDITS.md`): a recorded track for every place (home by dread band, each gate, the Tower, the Rift, the siege, three boss tracks and two for second phases, a defeat sting), picked by `Sound.track_for(scene)` and crossfaded like the made themes; recorded effects (`audio/sfx/KIND_N.ogg`: swords, shield blocks, bone cracks, rattling bones with moans for raising, spells, coins, roars, a page turn on every press), a different one each time, pitch ±6%; the yard's fire, wind, cellar drips and storm as recorded loops; flipbook effects (`scripts/vfx.gd`, Brackeys VFX Bundle) on hits, heavy blows, wards, mends, hexes, deaths (smoke), bosses (fire ring, blast) and the raised climbing out in green wisps. Anything without a recording still uses the made sound | done (#184) |

## Fog round the fights

The empty space round a fight's floor is fog, not void (Mehmet, 2026-12-26; since 2026-12-31 in night fights too, there nearly the dark of the night's own rooms). Its colours are in
`TINT` in `scripts/fog_bank.gd`, the fog and what the torches add to it: the Crypt cold and drowned, the Cathedral plain grey with a little
candle in it, the Throne ash with gold in it, the Abbey ink and its green candles. A place with no row there takes the
colours of its own floor and lights. A boss's second phase turns it the red of dried blood.

## Mist round the valley (R120)

The valley map fades into mist at its edge. It takes its colour from the hour: a dull warm grey by day, brown-red at dusk, near black at night, never clear blue. On this map a gate's own light (amber,
ember, pale gold, bone) means that its keeper stands, and green means yours.

## Soul-light: the effects of a raising (R117)

At the end of `scripts/vfx.gd`, drawn by shader without a sheet. The light lies just over the floor and once more deep in the joints, where the
stones hide all but the gaps. `stream` is a thread of it that creeps from one place to another; `stones` fills the joints round a body, with a
ring of old signs (of no alphabet) for a great one; `fire` is low soul-fire along that ring; `dust` is heavy dust from soot to ash; `ember` is
a small light seen through the ribs. Green, paler for a clean body, white for a great one at night. None is a light source: one lamp in
`raising.gd` lights the body only.

## Open art work

- Quaternius' Bestiary kit (goblins, demons, a lycan) is not CC0 (its own licence), so it was left out.
- A10 looked at the Gothic Undertaker, Bones (Ini.tial) and Lowpo Undead packs and left them out: their realistic
  proportions do not match KayKit's chunky figures.
- **Mehmet's verdict** (2026-12-22): the packs go; everything is redone as our own models (rounds O1 to O11 above).
- **Reading load (R103)**: a long explanation goes on hover (`screens._brief`, `_hint`, `Gothic.wrap_tip`) or into a
  closed How it works fold (`L_Inside._fold_ledes`, native client only), never as a paragraph above what you can do.
  Keep new screens to that: a sign and a short line, the rest one hover away. Numbers are not reading load: one that
  drives a choice stays in view ([16](systems/16-presentation.md), "Few words, but the numbers stay").
- **Pages that are still text**: the Codex, help and settings (reference text, fine as pages) and the Heartforge's
  reforge swap.

## How to check art

- `xvfb-run -a -s "-screen 0 1600x900x24" godot --path godot --rendering-driver opengl3 -s res://dev/gallery.gd -- --out=/tmp/g.png`
  renders every creature body in a row.
- Animation clips: `xvfb-run -a -s "-screen 0 1600x900x24" godot --path godot --write-movie /tmp/clip/f.png --fixed-fps 24 -- --shot=/tmp/x.png --at=enter --animdemo`
  records a staged exchange from a low side camera (frames as PNGs; ffmpeg them). `dev/animsheet.gd` draws
  our clips, one row a clip: `-s res://dev/animsheet.gd -- --out=/tmp/a.png --anims=chop,walk`.
- **A new clip**: in `dev/blender/clips.py` give a few poses by where the hips, hands and feet are (the limbs are solved),
  and `keys([...])` between them; "in" easing is for the moment a blow lands. Rebuild with `make.py godot/art/own clips`,
  then put the second it lands in `Model.LAND` (or a walk's pace in `Model.STEP`, so feet do not slide).
- Screenshots of places: `--shot=PATH --at=enter --gate=N`, `--at=town --tab=town|vmap`, `--at=menu` (see
  [systems/17-saves-and-tooling.md](systems/17-saves-and-tooling.md)). Post before and after images with every art round.

### Heads and faces (O10)

- **A new kind of foe**: draw its head in `people.py` (`@head`, in the same place as the heads in `bodies.py`: neck at z 1.66, eyes at 1.81, looking to -y; `@chest` for a piece on the chest), run `make.py` with `head_NAME`, and give it a row in `KayKit.WHO` (kind: body, head, chest piece). The bodies named `NAME_` are the shared ones without a head and with undyed cloth: the game dyes them with the kind's own colour from `MAT`, but keeps blue and purple faint, as those belong to Rare and Epic.
- **Its face on cards**: `xvfb-run -a godot --path godot --rendering-driver opengl3 -s res://dev/faces.gd -- --only=NAME`, then `--import`. Without `--only` it takes all of them (about 40 s); `--sheet=FILE.png` puts them in one picture to look at.
- **A building's picture** on the town page: `b_KEY` in `art/pics`, retaken with `-s res://dev/items.gd -- --town` after its model changes; `L_Screens._bld_ic` marks it.
- **An item's picture**: draw it in `items.py` (`@item("KEY")` for the glyph `i_KEY`), then `python dev/blender/make.py DIR i_KEY` into a scratch folder and `-s res://dev/items.gd -- --from=DIR --only=i_KEY`, then `--import`. `make.py` with no names skips the items: their models are not part of the game.
- **How a page gets it**: the rules write `data-pic="NAME"` on the creature's part of the svg (`ui_icons.ico`, `ui_panels.iico`), and `scripts/pics.gd` puts the photograph there, with the halo, motes or glint the rules drew laid over it. A name with no photograph keeps its drawing.
