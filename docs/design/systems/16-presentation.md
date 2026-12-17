# Presentation: what you see and hear

The game is a Godot 4.8 desktop game (GL Compatibility). The rules build each screen as data, and the client in
`godot/scripts/` draws it: a 3D isometric field on the left and drawn panels on the right. The look is set in
[08-art.md](../08-art.md). This page says what each part of the screen does and which file draws it.

## The screen

- **Top band** (`main.gd`, `hud.gd top_chips`): the moon and day, three candles for the day's watches, gold, the day's
  weather and season (once seen), the place's name, and Options / Speed / Menu.
- **Rail** (left, `main.gd`; `L_Screens.goals_place`, `status_place`): *What next* (the next objective and goal cards)
  and *Status* (title, the hero's stats, corruption). Notices and the dawn report sit at the top of the sheet.
- **Hero plate** (`hud.gd hero_plate`): a medallion with the level, HP and mana bars (an HP ghost bar drains after a
  hit), XP. In a fight it carries the armour value.
- **Sheet** (right): the five homes as drawn tabs (the Valley, the Army, the Necropolis, the Hero, the Ledger) with
  sub-tabs under them (`L_Screens.homes`). Every page is a native screen: the rules hand over data per screen
  (`godot/game/screens.gd`, class `L_Screens`, keys in `state.screens`) and `scripts/screens.gd` draws cards, portraits,
  meters, badges and buttons. A few reference pages (Codex, How to play) are laid out from their text by `page.gd`.
- **Fight bar** (`L_Screens.cmdbar`, `screens.gd cmdbar`): actions, skills, elder actives, orders and potions as tiles
  with cooldown and cost badges; 1 to 9 press the first nine, hovering one shows its card (`main._act_card`).
- **Log** (right, in a fight): one line per event with a sign per kind and a rule at each turn.
- **Inspect card**: hovering a fighter shows its name, HP, conditions as pills, its intent and its kit
  (`main._inspect`).
- **Options** (Esc, `main._show_options`): master, music, effects and ambience volume; full screen; interface size
  90-130%; fighters as models or paintings; names over fighters; fight speed; language; copy the save code; graphics
  (R100: Auto/Low/Medium/High, then shadows, lights at once, 3D resolution, effects and scenery, glow, smooth edges,
  frame limit, vsync; `scripts/gfx.gd`); the keys in one line.
- **Title** (`main._title_screen`): the carved name over the yard at night, where the hooded necromancer casts over the
  fire with four of the dead round it; Continue (with the save's day, level and army), a new game, bring a save,
  Options, Quit. In the player's language (R100: read straight from `tr.json`, the rules may still be compiling).
  While the rules compile behind it a line and a bar at its foot show how far; Continue or New game pressed before
  that opens a "Waking the dead" card with the bar and the time left instead of freezing.

## The field (`arena.gd`, `world.gd`)

- **Gate rooms**: each gate has its own room built from the KayKit Dungeon pack and dressed with Quaternius props by
  place (`_add_gate_room`, `_kit_floor`, `_kit_walls`, `_q_dress`): the warren's tunnels, the crypt's coffins and
  chains, the barrow's mound and embers, the cathedral's pews, window and library, the orchard's twisted trees, the
  throne's banners and arms, the abbey's books. The Hell Tower, the Rift and a siege night have their own scenes.
- **The yard** (theme -1, `_add_yard`): home between fights: a fire with your army round it, the crypt tomb, graves,
  the iron fence, dead trees, the camp's kit. The figures turn to the fire and lose their bars.
- **The valley map and the town** (`world.gd`): the valley's places as landmarks on a hilly, wooded map with a river,
  roads and mist; your band walks the roads when you travel. The town shows each building (KayKit Medieval Hexagon) at
  its level, burnt or unpaid, with folk walking between them. Click a place to act on it.
- **Light**: an hour of the day lights the maps (`_daylight`); one colour grade lies over everything (A4).
- **Weather** (`set_weather`): rain, storms with lightning, blood rain, snow, fog or heat haze outdoors, or the
  season's sign on a clear day; rooms under the ground keep their own air.

## Fighters (`figure.gd`, `model.gd`, `kaykit.gd`)

- **Bodies**: your raised dead are KayKit skeletons by role; living foes wear KayKit adventurers by material; imps and
  the lords of Hell are the Quaternius winged devil, the Stone Gargoyle the bat, The Hunger the slime; golems,
  crystals, insects and beasts are built in code in the packs' chunky shape. Bosses wear a crown, elites a torc.
  Options can show the game's paintings instead (`figure_style`).
- **Over each fighter**: an HP bar with a ghost, conditions as drawn signs (up to six), and a foe's intent sign with a
  threat count; words appear only on hover or with *Names over fighters*.
- **Animation**: idle, attacks by role, casting, hits, deaths, walking; skeletons and golems break apart.

## Fight feel

Each blow has its own look by role (`arena._blow`: slashes, rings, curling hexes, a mender's lamp, the hero's spear and
drain), numbers pop at the moment of the hit, big hits shake the camera, a room fades between rooms with a banner (Room,
Boss, Victory, Defeat), a boss gets a close-in on entry, coins fly from fallen foes to the gold chip, and the dead lie
where they fell until raised (a green column) or released.

## Sound (`sound.gd`)

Since A6 (#184) the game plays recorded CC0 sound where it has one (`godot/audio`, sources in `audio/CREDITS.md`): a
track for every place (home by dread band, each gate, the Tower, the Rift, the siege, bosses and their second phases, a
defeat sting) picked by `Sound.track_for(scene)` and crossfaded; effects (`audio/sfx/KIND_N.ogg`, a different take each
time, pitch ±6%, a page turn on every press); and loops for fire, wind, drips and storm. Everything without a recording
is synthesized as before: effects per event, music per place, and ambience layers (rain, storm, wind, fire, crickets,
drips) faded by the scene and weather. Flipbook effects (`vfx.gd`, CC0 sprite sheets in `godot/art/vfx`) play on hits,
heavy blows, wards, mends, hexes, deaths, bosses and raises.

## Language

English and Turkish. The rules translate their own text (`TR_DICT`/`TR_RX` in `godot/data/tr.json`); every new
string needs a Turkish entry at the top of `TR_DICT`. The language is a setting in Options.

## Checking it

Screenshots, smoke tests and the click hunt are in [17-saves-and-tooling.md](17-saves-and-tooling.md).
