# Presentation: what you see and hear

The game is a Godot 4.8 desktop game (GL Compatibility). The rules build each screen as data, and the client in
`godot/scripts/` draws it: a 3D field on the left (isometric for the camp and the maps, seen through a lens from the
front in a fight) and drawn panels on the right. The look is set in
[08-art.md](../08-art.md). This page says what each part of the screen does and which file draws it.

## The screen

- **Top band** (`main.gd`, `hud.gd top_chips`): the moon and day, three candles for the day's watches, gold, the day's
  weather and season (once seen), the place's name, and Options / Speed (the way back to the title is Main menu, on the
  Options panel). In a fight the band is gone; see *The fight screen* below.
- **Rail** (left, `main.gd`; `L_Screens.goals_place`, `status_place`): *What next* (the next objective and goal cards)
  and *Status* (title, the hero's stats, corruption). Notices and the dawn report sit at the top of the sheet.
- **Hero plate** (`hud.gd hero_plate`): a medallion with the level, HP and mana bars (an HP ghost bar drains after a
  hit), XP. It carries the armour value; a fight shows only the two bars, over the fight bar.
- **Sheet** (right): the ten pages as drawn tabs (Gates, Crypt, Flesh Pit, Forge, Market, Library, Temple, Town,
  Hero, Ledger; [19-town-by-day](19-town-by-day.md)) with their parts under them (`L_Screens.homes`). Every page is a native screen: the rules hand over data per screen
  (`godot/game/screens.gd`, class `L_Screens`, keys in `state.screens`) and `scripts/screens.gd` draws cards, portraits,
  meters, badges and buttons. A few reference pages are laid out from their text by `page.gd`.
- **The fight screen** (R115): the field fills the window and the words stay off it until asked for. At the top, the
  gate's rooms as pips (`hud.room_pips`: done, here, the boss's skull; under them a red skull with "N more next turn" while a second rank is on its way; a foe that gathers has a flame over it, and its card says what for) and three signs in the corner (log, speed,
  options). At the foot, your HP (with armour) and mana as two bars over the fight bar. Nothing else stands open.
- **Fight bar** (`L_Screens.cmdbar`, `screens.gd cmdbar`): actions, skills and potions as picture tiles with their key,
  cooldown and cost; the name, numbers and effect are on the hover card (`main._act_card`). The elders' powers and the
  orders are each folded into one tile with a count, which opens a tray of named tiles above the bar (Esc or a click on
  the field shuts it). The tiles shrink before the bar would leave the window (`screens.cb_size`).
- **The fight in which every fighter has its turn** (R116, `turns_hud.gd`, behind its switch): the round's faces in a row at the
  top, whoever is up first and large, a lost turn crossed out, a flame on a foe that gathers a blow, small dark heads for those
  who wait behind (yours before the row, theirs after it). The one who is up stands in a light, a step in front of its place, and each role move has a motion of its own; its bar has its face, three tiles and Wait; yours is the usual
  bar. Whom a move cannot reach goes dark; your own whom it can reach get a green ring. A click on a foe strikes it; other
  moves take a tile and then a target. The last target stays. The next press is taken while the foes still move, and hurries them;
  one within 0.2 s of a new bar was meant for the fighter before, and is dropped. About 0.5 s for your blow, 0.6 s for a foe's.
- **Texts of a fight of turns**: the rules' texts are written for the old fights. `data/turn_words.json` says what each of them
  reads as where every fighter has its turn; `L_PageReader.of_turns` puts it in, before the Turkish is looked up. The guide
  teaches a turn by playing it: your blow, a blow of one of your dead, its role move, then who acts next (`game_guide.gd`).
- **Log** (right, in a fight): one line per event with a sign per kind and a rule at each turn. Shut by default (R115):
  L or the corner sign opens it, and the choice is kept (*Fight log* in Options > Display). While it is shut, only bad
  news and story lines show, one at a time, over the field on a small
  dark plate (`main._tell`), and they name no foe (`inside.bar_line`): a great move is its name and what stops it (two at
  once: both names), a plain blow says nothing, anything else loses the foe's name. The log itself still names them.
- **Guide card** (R105, `scripts/guide.gd`): one card over the field, between the rail and the sheet (or the fight's
  log): the welcome on a fresh game (the first time it also asks whether to keep a play log), a tip or the next first step, with a gold ring and arrow on the button it means.
  Every pressable control wears its press as meta `"ak"` (`main.tag_ak`), which is how the guide finds it. Tabs of
  systems just opened wear a small gold "New" seal. On an enlarged interface the town's page narrows while a card shows.
  In a fight the card stands small in the top left corner, and points at the fold when its button is folded away.
  A new card waits while one of the dead is still getting up (R117). In a won room it stands beside your line where there is room, else where it covers the fewest of yours, and the arrow
  keeps off words as well as buttons (R119).
  It is read by its pictures (R118): a strip of signs, a title, one line and one word button. The full text is on hover ("?", which also opens the
  Codex page), "x" ends the tips and asks once more first. The signs' kinds: [R118](../rounds/R118-simple-pages.md).
- **Keys** (`L_Screens.cmdbar` gives each tile its key, `main._unhandled_input` presses it): 1 to 3 the blows, 4 to 9
  the skills, Q W E T the drinks, Z X C V the orders, R the ultimate, G guard, T the signature; an elder or a rally
  takes a number no skill uses; L the log; Flee has no key. Between rooms the numbers pick a door. The page's "?" opens Options,
  where the keys are listed.
- **Inspect card**: hovering a fighter shows its name, HP, conditions as pills, its intent (and its damage), an elder's
  power and its kit (`main._inspect`). A foe's card says its role in place of its name, and its health is a bar without numbers.
- **Options** (Esc, `main._show_options`): seven tabs, opening on the one last looked at. *Saves*: slots, the last days, the save code. *Game*: language, fight speed,
  screen shake, hit pause, tips and the guide on or off, start the guide again (R105), the dawn page. *Display*:
  full screen, interface size 90-130%, fighters as models or paintings, names over fighters, the fight log, frame limit, vsync.
  *Graphics* (R100, `scripts/gfx.gd`): Auto/Low/Medium/High, then shadows, lights at once, 3D resolution, effects and
  scenery, glow, smooth edges. *Sound*: master, music, effects and ambience volume. *Controls*: the keys. Main menu
  (in a game) and Close stay at the top on every tab; the version and *Report a problem* at the foot. That page has a
  picture of the game as it was, a line for a note, one button that writes the file, and the play log on or off; what is in
  the file: [17](17-saves-and-tooling.md).
- **Title** (`main._title_screen`): the carved name over the yard at night, where the hooded necromancer casts over the
  fire with four of the dead round it; Continue (with the save's day, level and army), a new game, bring a save,
  Options, Quit, and the version in the corner. In the player's language (R100: read straight from `tr.json`, the rules may still be compiling).
  While the rules compile behind it a line and a bar at its foot show how far; Continue or New game pressed before
  that opens a "Waking the dead" card with the bar and the time left instead of freezing.

## The field (`arena.gd`, `world.gd`)

- **Gate rooms**: each gate has its own room built from the KayKit Dungeon pack and dressed with Quaternius props by
  place (`_add_gate_room`, `_kit_floor`, `_kit_walls`, `_q_dress`): the warren's tunnels, the crypt's coffins and
  chains, the barrow's mound and embers, the cathedral's pews, window and library, the orchard's twisted trees, the
  throne's banners and arms, the abbey's books. The Hell Tower, the Rift and the fight on the wall have their own
  scenes; the night before that fight is the town from above (below).
- **The yard** (theme -1, `_add_yard`): home between fights: a fire with your army round it, the crypt tomb, graves,
  the iron fence, dead trees, the camp's kit. The figures turn to the fire and lose their bars.
- **The valley map and the town** (`world.gd`): the valley's places as landmarks on a hilly, wooded map with a river,
  roads and mist; your band walks the roads when you travel. The town shows each building (KayKit Medieval Hexagon) at
  its level, burnt or unpaid, with folk walking between them. Click a place to act on it: it answers with its own shape, its ground and its name
  (`_clickable_as_seen`). The town's names never lie over
  each other: one that would is lifted clear, again whenever the view turns (`world._part_names`).
- **Fog round a fight** (`fog_bank.gd`; Mehmet, 2026-12-26): a bank of fog covers the empty space beyond the floor's edge
  and behind the walls, and stays clear of the fighters. Each place has its own tint, lit by its torches; in a boss's
  second phase it turns dark red. Every fight has it. In those of a night walked through a gate
  ([18-one-night](18-one-night.md)) it is darker, thicker and closes in sooner. On Low it has fewer layers and stands still.
- **Light**: an hour of the day lights the maps (`_daylight`); one colour grade lies over everything (A4).
- **Weather** (`set_weather`): rain, storms with lightning, blood rain, snow, fog or heat haze outdoors, or the
  season's sign on a clear day; rooms under the ground keep their own air.

## Fighters (`figure.gd`, `model.gd`, `kaykit.gd`)

- **Bodies**: your raised dead are skeletons, a body for each role, with a sign of who they were (R117, [04](04-army.md)); living foes wear KayKit adventurers by material; imps and
  the lords of Hell are the Quaternius winged devil, the Stone Gargoyle the bat, The Hunger the slime; golems,
  crystals, insects and beasts are built in code in the packs' chunky shape. Bosses wear a crown, elites a torc.
  Options can show the game's paintings instead (`figure_style`).
- **Over each fighter**: an HP bar with a ghost, conditions as drawn signs (up to six), and a foe's intent sign with the
  damage it will do beside it (R115; only once the bestiary knows that much of its kind, as on its card). A fighter of
  yours that is aimed at shows the total coming at it. The target wears only its ring (its role and health are on the hover card); a foe you can't reach has a
  faint bar; a boss's bar is wider. A dead with a power of its own wears a gold seal while the power is ready: click it to
  use it. Your own dead are named on hover; *Names over fighters* (off by default) names everybody.
- **Animation**: idle, attacks by role, casting, hits, deaths, walking; skeletons and golems break apart.

## Fight feel

**The view (R101).** A fight is seen through a lens (perspective, 34°) from in front and a little above: your side on the
left, the foes on the right, the room's back wall behind them. The camp, the valley and the town keep the isometric
orthographic view. Each side stands in *files* of up to four (`arena.slot_pos`): the front row nearest the middle, the back
row behind it, every second file shifted half a step so nobody hides behind another, the first of each file in its
centre. A boss stands alone before its guard, as long as there is room for the files, so that it hides nobody. Each fighter stands on a dark plate with a lit rim: green yours, red the foes', gold the necromancer; your dead
carry shorter HP bars than foes. The rim of whoever acts flares as it acts. Since R115 the view stands closer (the panels
no longer cover the field), slides aside when the log is open, and steps back in a window squarer than 16:9 so nobody is
cut off (`arena.fight_layout`, `_place_cam`).

**A blow.** Each blow has its own look by role (`arena._blow`: slashes, rings, curling hexes, a mender's lamp, the
hero's spear and drain). A melee blow draws back, steps in fast and holds at the end of its reach. Where it lands
(`arena._hit_feel`), the struck one is thrown back from the blow and leans away (`figure.knock`), further the more of its
life it took; the camera jolts along the blow's line. A heavy blow (a quarter of its life or more, or a boss's) stops the
world for a breath (hit pause, 85-120 ms of real time), closes the camera in a hair and kicks dust off the floor; your own
blows always land with a short pause. The camera trembles by "trauma" that dies away (its square, so small knocks stay
small). However many blows overlap, a fighter ends on its plate, facing its own way (`figure.home`, `_yaw`). Screen shake (Off, Soft, Full) and Hit pause (Off, On) are on the Options panel; smoke and hunt runs skip all of it.

**Credits** (Options, Credits; also from the title screen): the makers of the music, the sounds, the fonts and the engine, because some
licences ask to be named in the game, with the fonts' and the engine's licences behind *Read the licences*.

**Numbers.** Damage to the foes is bone-white, tinted by its damage type (fire, frost, rot, shadow); a heavy blow is gold,
bigger and slammed in; damage to your side is red; heals are green. Several on one fighter stack instead of covering.
They fade out in their own colour: the outline goes first, or it would turn them black.

**Playing with a controller.** Everything can be done with one: the cross or left stick jumps between buttons, fighters
and map places, and a gold frame shows which is chosen; its card or words open as under the mouse. The buttons that do
something now wear their sign (Xbox, PlayStation or Nintendo), and the keys' own numbers go while a controller is held.
The mouse or a key takes over at once. The list is on Options, Controls. Opening a save file still needs the system's
own window.

**A press that is refused** says why at its button (`main._say_at`): whatever the rules turn down (`L_GamePlayer.refuse`: a full
bag, a raise, a wager, a repair, a vow's "press again"), or any greyed button that has a reason on hover. A notice is only for news you
did not ask for. A minion's gear card then also names the bag's
weakest piece, never a locked one or a unique, with a button to throw it away.

**Turning the view.** The right mouse button held and dragged turns the camera round the fight, the yard, the valley and
the town, and tilts it (26 to 80 degrees); a double click turns it back. Each place keeps its own turn until the game is
closed (`arena.gd` `turn_by`, `_turns`). The tall things on the side of the room the camera stands on sink out of sight
(`_part_sides`, `_clear_sight`): a new tall prop must stand past the room's back or left edge, or it will block the view.

**Big moments.** The camera comes down onto each new room; it closes on a boss as it enters (R97), leans in when your
strongest spell lands, and stops the world and leans in when a boss falls. Stopping a gathering blow shows a gold banner
with the move's name and "broken" (R118). A move comes back only if the view did not
change meanwhile, and always to the fight's own view, not to where the camera happened to be. A room fades between rooms with a banner (Room, Boss, Victory, Defeat), coins fly from fallen foes to
the gold chip, and the dead lie where they fell until raised or released.

**The dead rise (R117, `raising.gd`).** Each raise is a short scene on the field. Light runs from your staff through the joints of the floor
to the body, its living shape falls to dust, and the bones left there gather, stand, light their ember and run to their place. It is the
minion's own figure from the start, so there is never a second body. An ordinary one takes 1.4 s; a failed one falls apart halfway (0.9);
an elite has a ring of old signs in the floor (2.0); a boss, and the first raise of a game, is slow with the camera close (3.0), and your line
turns to a boss. One for the Reserve stands and sinks again. *Raise the best* starts them one after another, best first, all up within 2.5 s (3.5 with a
slow one). A body that keeps its shape just gets up.

Nothing waits for it: every button works meanwhile, and leaving, a click on the field or an idle key puts everyone in place at once. At night
the same scene starts from the lantern ([18](18-one-night.md)). Bodies raised in town (embalmery, garden and so on) have no scene, nor do
fighters shown as paintings. All timings are at the top of the file; each beat has one `fx_` and one `snd_` call at its end.

**Boss rooms (R111).** A boss stands in a lair of its own: a ring of runes under it, two tall fires in its place's
colour, a shaft of light, and a set piece behind it by gate (a bone heap, a drowned iron gate, a forge-altar, a high
altar, a grafting tree, the throne, a well of ink). It waits unseen in the dark lair until its entrance: the fires catch
one by one, the ring wakes, it rises in its gate's way and a title card names it with its epithet (a click skips). A
horn sounds as it enters and its own track comes in under it; at its second phase a dark swell plays, the room reddens,
the floor cracks round it and it smoulders; when it falls its fires gutter and the ring goes dark. Presentation only.

**The living town and valley (R112).** The 3D town, camp and valley show the state the rules already keep;
nothing there rolls, spends or changes the save (`L_Living` in `game/living.gd` only reads it).

- **Your dead at work.** Those in the army stand where their role fits (the forge, the bone yard, the temple, the
  war table), swing, dig, stir and pray, and walk between places round the buildings. Two hold the gates, the reserve
  keeps the wall, apprentices are about unless they are away. Point at one to read its name and what it is doing.
- **Buildings.** Each has the tools of its trade, more of them and a banner as it levels; an upgrade or a repair makes
  it rise in dust. A burnt one smokes, with a crew clearing it; an unpaid one is dark. Siege works, garden plots,
  bodies in the embalmery and one grave for each name in the Memorial are there to see.
- **The night of a siege (R118).** The same town by moonlight, seen from further off (`world._frame`, the siege hour `DAYLIGHT[4]` in
  `arena.gd`), with the camp on the road you choose; choose another and their men run round the walls to it (`folk._host`). A gold
  ring stands round the building you guard, and pressing a building guards it.
- **The siege.** From the day you are warned, the living camp outside the gate they will come by, and on the valley
  map they march toward you along that road.
- **The valley.** Raiding squads sit at their fires, nemeses wait where they were last seen (hooded in fog), and a
  village looks open, shut, allied or gone. Gates show if they are cleared, cursed or folding, and by
  their landmark whether the keeper still stands (R120).
- **The camp.** Some of the dead pace a watch, dig at the open grave or spar; the rest keep to the fire.

**Few words, but the numbers stay** (Mehmet, 2027-01-01, after playing the won room of R118). Every page keeps to few words: signs, names, a short line, the explanation on hover. But **a number that
drives a choice stays in view, never only on hover**: what a body would rise as, what a piece changes, what a press costs and its chance. Where a thing would take another's place, the difference
stands beside it in green or red.

**Every symbol says what it is** (Mehmet, 2027-01-02: "more tooltips for symbols"). Under the pointer: its name, then at most one short line, and the number beside it answers the same. A tooltip explains; it
never replaces a number in view. The words are in one table, `game/ui_signs.gd` (`L_UiSigns`), so the same symbol says the same everywhere; a new symbol takes its words from there.
An ornament that means nothing carries the meta `deco`. `dev/textcheck.gd` fails in CI on a symbol without words ("sign"); the nights in a gate are not among the pages CI opens with it.

**The valley pages (B1).** Built like the fight screen: pictures first, the words on hover, rules behind *How it works*.

- **Gates.** One row of doorways, one per gate: rank, boss, level for you in its colour, a diamond per difficulty
  cleared, signs for a curse, a rewrite, the rival or a fold; bars when sealed. Pressing one opens it below
  (`gpick`): difficulties, what they change, run prep, Enter and Sweep in one panel. The army, its omens and
  *Rest until dawn* sit above.
- **Map.** A gate on the map opens the same panel. Known places are signs, a row a kind: gold dots are road steps, a
  green mark means there is something to do there.
- **War table.** One board (Dec 24). Left, where to: a doorway a gate with its keeper, its difficulties and its hunts
  (faces) only once it is picked. Right, tonight's order: who leads, a place for each follower, the odds of the three steps
  over the sign of the role that covers them, what waits there (green once the squad has its answer), nights, Send;
  under it the faces to lead and to go. Squads already out are one line each over the board: a moon a night, a sign a
  step (green held, red failed), and the ways on with their odds. Rules and reasons are on hover.
- **Rift, Tower, Trials.** The way in comes first; unseen wardens are only the "?" on the climb.

The rules side is `gates_board` and `gate_panel` in `game/screens.gd`, drawn by `_gboard` and `_gpan` in
`scripts/screens.gd`; the War table is `game/screens_war.gd` and `scripts/screens_war.gd`.

**The town and market pages (B2).** The same pattern: a shelf of pictures, one card open.

- **Town.** Every building is a picture with its level on it: a green arrow where you can build, a red sign where it is
  damaged or unpaid, a green dot where something waits. Pressing one (`bsel`) opens its card below: now, next level,
  siege perk, price, its own work. The dread is one card at the end, its rules behind the "?".
- **A won room (R118).** From the top: the road and the gains, the fallen (one *Raise* a body, and under it what would rise: level, attack, health, traits), what happened
  between rooms, the doors with what you get back on the way, the spoils (each number with its change from the piece you wear), and your army folded. Explanations are on hover
  ([R118](../rounds/R118-simple-pages.md)).
- **Siege night (R118).** The waves as faces, the roads, and one drawer at a time for the building you guard and the two on the wall.
- **Siege.** One strip above the buildings: when, which tier, a sign for each work, lit once it stands. Pressing it
  (`sgopen`) opens the waves, the roads and the works for sale.
- **Market.** Wares and gear are picture tiles with the price; the picked one (`mkpick`) shows its card, beside the
  shelf on a wide page and under it on a narrow one. Trophies sell from their own tile, the altar levels a minion with
  one press on its face, the forge is a row per gate with a tile per slot.
- **Black market.** While it is shut its trades stand behind bars, with the days gone as pips.
- **For the night (R119).** A button that earns something for the night wears its small sign at its right edge, a tile in its corner: gold if it would
  come now, dim if not (`_night_marks`).
- **Sub-tabs** that do not fit in one row stand up (the sign over smaller words) instead of wrapping.

The rules side is `town_html`, `bld_panel`, `market` and `bm_html` in `game/screens.gd`; the drawing is `_town`,
`_bpan`, `_market`, `_ptile`/`_shelf` and `_bmarket` in `scripts/screens.gd`.

**The army pages (B3).** One board: faces on one side, the picked one's card beside them (under them on a narrow page).

- **Army** (rebuilt Dec 24 for the army of six). The six stand big, front row over back row, with free places drawn as
  empty tiles; the Reserve is small faces under them, and those who wait for a place stand on top. The picked one's card
  is always beside them. A big face shows its picture, name, level and role; the rest shows only when it matters: a bar
  when wounded, a gold "!" when a choice waits, crossed blades for a raid tonight, a crown for a Commander. Pressing a
  face (`apick`) opens its card: body, attack and health, orders as signs, choices that wait, traits, then its charm and
  gear as places; a place opens its drawer (the pouch, `mtab:charm`; the bag, `pick`), one at a time. Dragging a face to
  another lane is the same press as the order (`mrow`, `tores`, `toarmy`, `gatearmy`, `gateres`); dropped on a face where
  there is no room, the two change places (`swap`). Swap on a Reserve minion's card makes the army's own faces the ones
  to press. The role lights and the orders for army and Reserve are folded behind Sort (`mkpick:army|tools`).
- **Big numbers** on this page are short (`short()` in `scripts/screens.gd`: 41K, 1.05M; Turkish 41 B, 1,05 Mn), with
  the whole number on hover and under Details.
- **Charms.** In the pouch, worn, to make: shelves of pictures. The picked one says what it does and offers the faces
  that can take it.
- **Flesh Pit.** Two places with what climbs out between them. The first press fills one, the second (`fuse2`) the
  other; only bodies that can join stay lit.
- **Workshop and garden.** The slots, then the parts for the open slot; your constructs as faces (`wsopen`) with one
  card. The plots stand in a row (`gplot`), the picked one's card below.

The rules side is `game/screens_army.gd`, the drawing `scripts/screens_army.gd`.

**The hero's pages (B4).** Six boards built the same way. Pressing a picture only opens its card (`mkpick` with
`skill|`, `gear|`, `brew|` or `coin|`).

- **Skills.** A tab a path (Dec 24), and one for the ultimate; the open one is the picked skill's. Its five skills stand in
  one line, first to last, its two capstones at the end; the last tab holds the signature and the ultimates. The rim of a
  skill's disc fills a third a rank; a gold "+" means a point can go there, "!" that its upgrade waits (both show on the
  tab too), a number the level that opens it. The page opens on what waits, else on a skill you can learn. The card
  under them shows the next rank inside the text ("100% → 115%"); an upgrade still ranks away is two names, a rune not
  found one line, the rest on hover.
- **Gear.** Your figure (one body, handed from page to page by `main.gd` `seat_hero_figure`), your three pieces, the
  sets they wake and three banners for the loadouts. The bag is pictures; name, numbers and stats are on hover. The card
  compares with what you wear, set bonuses won and lost included (`L_UiPanels.swap`), and holds every deed; Enchant and the heart swap turn it into its bonus lines, each with
  its own buttons. Dragging a piece onto the figure is `equip`, off it `unequip`. What a full bag left behind is one row of tiles over
  the bag, in town and only when there is any; a press takes a piece, the tile at its end turns to the next rowful (`_behind`, R117).
- **Heartforge.** Heart, slot, lines on the left; the piece they make, its sockets and its price on the right. The
  abyssal and Delver forges appear once you hold what they take.
- **Brewing.** A row of vessels a kind, a pip for each one held, "+" when it can be brewed.
- **Scars.** A line each: bane, boon, Heal, Deepen, Ritualize; your deaths on a meter with the marks they reach.
- **Purse.** A tile a currency; the picked one says where it comes from and goes to.

The rules side is `game/screens_hero.gd`, the drawing `scripts/screens_hero.gd` (it extends the army's file for its
shared pieces).

**The Ledger and the Codex (B5).** Six tabs, and *New game* (C6: New Game+, modes and challenge codes). `L_ScreensLedger.fold` sends the tabs that are gone to where they live
now, so every old link still works: `hist` and `play` to a view of the Records, `help` to a page of the Codex.
Pressing a picture only opens its card (`mkpick` with `act|`, `mem|`, `title|`, `rec|`, `run|`, `fall|` or `bes|`).

- **Story.** The acts and the torn pages as chips, the passages of the open one, the picked passage as a page. Wax
  seals stand for what is still shut.
- **Memorial.** The stones first, the picked one's card beside them; what the stones give is four small signs at the
  top, the rules are on the "?". The Book of the Dead by kind folds out under them.
- **Collection.** Titles by family: a ring that fills, then the family's medals and one card. What you wear and what you
  inscribed stand above. Milestones are bars, looks are swatches.
- **Records.** Best, Runs, Deaths, How I play. A run is a seal in the colour of how it ended; a death is the face of
  what dealt it, with the last room on its card.
- **Bestiary.** A row of gates, then its creatures with four pips for what you know; the card has the mastery bar and
  the drops as pictures with their chance.
- **Codex.** Questions as chips and shelves of signs. A page shows its shelf above it, so the next page is one press.
  Searching lists the cards a word is on, page by page. Each page is cut from the same text as before
  (`_blocks`); a test checks that no word is lost.

The rules side is `game/screens_ledger.gd`, the drawing `scripts/screens_ledger.gd`.

**The town houses and the dawn (B6).** Five boards, the choice first and what it means on hover or on the picked one's
card (`mkpick` with `appr|`, `node|`, `body|` or `god|`). Last night's report is one line that folds out (`ptlog|`,
`crlog|`).

- **The Pit.** The ladder of thirty is five shields with six rungs each. Your side faces theirs; a face under them steps
  in or out (`pitpick`), five signs are the order, three the bet, and the odds stand between the sides once a bet asks
  for them. Then the exhibition, the beaten champions by face with the picked one's prices, and the valley's visitors.
- **The crypt.** The rooms run from the stair to the treasure. A room shows its posts by face and its traps; the dashed
  rock before the treasure (`crsel` 99) opens the kinds of room to dig. A Reserve face is dragged to a room or pressed.
- **The Library.** Two tabs (Dec 24, `mkpick lib|appr` and `lib|rs`). Apprentices: every job is a tile; Farm and Expedition
  open their gates under them with the chance in each, Study its kinds. The apprentice's card holds loyalty, dead, path
  and gifts, what they did lately on hover. Research: a tab a branch, its nodes by name, tier under tier, a gold "+" on
  what you can pay for.
- **The Temple.** Unsworn: five altars and the picked god's card. Sworn: your god alone, its boons a ladder lit to your
  rank, tomorrow's sky and what devotion can do to it. A moon and a line say what the god does at night (R119).
- **The dawn.** The week, the plan, what is due, what happened. A plan picture fills the first empty watch, a filled
  watch pressed is empty again. A line opens the page it is about.

The rules side is `game/screens_houses.gd`, the drawing `scripts/screens_houses.gd` (it extends the hero's file).

## Sound (`sound.gd`)

Since A6 (#184) the game plays recorded sound where it has one (CC0, except the music: since A8 it comes from credited dark PS1-horror packs) (`godot/audio`, sources in `audio/CREDITS.md`): a
track for every place (home by dread band, each gate, the Tower, the Rift, the siege, bosses and their second phases, a
defeat sting) picked by `Sound.track_for(scene)` and crossfaded; effects (`audio/sfx/KIND_N.ogg`, a different take each
time, pitch ±6%, a page turn on every press); and loops for fire, wind, drips and storm. Everything without a recording
is synthesized as before: effects per event, music per place, and ambience layers (rain, storm, wind, fire, crickets,
drips) faded by the scene and weather. A night's walk has no music, only its fights do (`Sound.hush`; an empty `set_music`
changes nothing). Flipbook effects (`vfx.gd`, CC0 sprite sheets in `godot/art/vfx`) play on hits,
heavy blows, wards, mends, hexes, deaths, bosses and raises.

**In a fight of turns (R116)** every blow of your dead sounds as it lands (`arena.blow_sound`: `blade`, `bash` for a
vanguard, `arrow`, `hex` for a hexer or a mender; a heavy one 1 dB louder and lower), and each role move has its own
sound (`taunt`, `focus`, `shield`, `execute`, `curse`) in place of the rules' `skill`. `wait` sounds at the press, and
`turn`, the softest sound in the fight, as the bar of your next dead comes up. All lie under `strike` and `skill`.
An Elder's power has one sound, `elder`, heavier than the role moves and pitched a little differently for each role
(`ELDER_PITCH`). Twelve effects can sound at once; when all are taken, `Sound.voice_for` lets the small ones (`click`,
`turn`, `wait`) give way, then repeats of the same blow, and role moves, heavy blows and deaths are always heard.

**A raising (R117)** has the rules' `raise` or `fail` at the press, `bones` as they gather and lock, `breath` as the ember lights, `bonefall`
when a failed one drops, and one low `boss` hit for a boss. Of several at once only the first is heard gathering; the others have a softer
`breath` or `bonefall` each. A scene cut short stops its sounds (`Sound.cut`). Not yet judged by ear.

## Numbers

Numbers of four digits or more are grouped as they are drawn (`Gothic.thousands`): 11,397 in English, 11.397 in Turkish.
The rules may write them plain.

## Language

English and Turkish. The rules translate their own text (`TR_DICT`/`TR_RX` in `godot/data/tr.json`); every new
string needs a Turkish entry at the top of `TR_DICT`. The language is a setting in Options. Earned titles are the
exception: their names stay in English in the Turkish game, on every page and in the messages that name them (Mehmet,
2026-12-26); what they ask for and give is translated.

## Checking it

Screenshots, smoke tests and the click hunt are in [17-saves-and-tooling.md](17-saves-and-tooling.md).
