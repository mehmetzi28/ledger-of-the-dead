# Ledger of the Dead in Godot

The game, built in Godot 4.8. Since the cut-over (R53, 2026-12-15) everything is here: the rules and pages are GDScript
in `game/` (translated from the old JavaScript game in phase 7, R47-R52, and checked against it until they played
identically), the client in `scripts/`, the fixed tables in `data/`, the tests and the balance bot in `tests/`. No
JavaScript, Node or browser is involved. The old web game lives on in git history (before PR #110).

## Run it

1. Install [Godot 4.8](https://godotengine.org/download).
2. Open this `godot/` folder in the Godot editor and press Play, or run `godot --path godot` from the repository root.

The menu offers the bot's saves (day 26 and day 101, while developing), a new game, or a save code or save file (the
old browser version's still load). The game keeps its own save in Godot's user folder whenever you come home, and
**Copy the save code** on the Options panel gives a code for it.

In a fight: click a foe to target it (or press Tab), press 1 to 9 for the first nine actions, and use Speed in the top bar
to play the turns faster. Hover a fighter for its card, or a tile of the action bar for the skill's card. The mouse
wheel brings the field closer, the right button held and dragged turns the view (in a fight, on the maps, in the yard and
at night; a double click turns it back) and F11 switches to full screen (remembered). Sound levels, interface size, names on the
field and Models/Paintings are on the Options panel (top bar, the title screen, or Esc).

**With a controller** (Xbox, PlayStation or Nintendo; its own signs are shown): the cross or the left stick jumps to the
next button, fighter or place on the map, A presses it, B goes back or closes the guide's card, X is the page's main
button (Strike in a fight), Y raises the dead (Soul Siphon in a fight, cover the lantern at night), the shoulders go
through the ten pages or the targets, the triggers through a page's parts or nearer and further, the right stick turns
the view and scrolls the page (pressed: back to its own angle; the left one pressed: closer), View lets you choose signs that only explain, Menu opens Options. A text field opens letters
on the screen. The first press wakes it; moving the mouse or pressing a key hands the game back to them.

## How it fits together

| Piece | What it does |
|---|---|
| `game/*.gd` | The rules and the pages: one class per former JavaScript file (`L_GamePlayer` was `game-player.js`, `L_UiTown` was `ui-town.js`...), still written in the translation's style over the runtime `game/j.gd` (class `J`: JavaScript's values and methods). R54 and C5 rewrite them into plain GDScript, hottest first. `rules_order.gd` runs every file's top level in order. |
| `game/inside.gd` | The bridge's far side. A press calls the page's own `ACTIONS[a](k)` and `settled()`, exactly as a click did in the browser. It returns the state to draw, the screen's layout tree (read from the page's HTML and the styles in `page_css.gd` by `page_reader.gd` and `page_style.gd`), and the turn's log lines, combat cues and sounds. |
| `data/*.json` | The fixed tables (dungeons, kits, the Turkish dictionary...), read with `J.data()`. Edit them by hand. |
| `scripts/bridge.gd` | Loads the rules and passes the client's JSON commands to them as they were sent (autoload `Bridge`); `--log=PATH` writes them down, numbered by `seq`. |
| `scripts/sound.gd` | The game's effects, music and ambience (autoload `Sound`): recorded CC0 files from `audio/` where they exist (A6), synthesized otherwise. |
| `scripts/arena.gd` | The isometric field: orthographic camera at the true isometric angle, a stone floor, pillars, graves and torches lit per gate, your side on the left and the foes on the right in their front and back rows. Plays each turn's cues in order: lunges, casts, hits, falls. |
| `scripts/kaykit.gd` | Which pack body (KayKit or Quaternius, CC0, in `art/`, recoloured dark) a creature wears, its weapons, the shared animation library, and pack props for rooms. See docs/design/08-art.md. |
| `scripts/model.gd` | A fighter's body: a KayKit or Quaternius model when one fits (animated), creatures the packs lack built from pack pieces (A3b), otherwise built in code with no model files: a body plan from the creature's material in the `MAT` table (skeleton, ghoul, robed, knight, wraith, golem, scarecrow, crystal, insect, beast; hounds, rats, beetles and devils by name), its own colour, its role's weapon, a crown for bosses and a torc for elites. Joints let it breathe, swing, cast, fall, and (skeletons, golems, crystals, scarecrows) break into pieces. |
| `scripts/figure.gd` | One fighter on the field: its body (from `model.gd`, or the game's painting with Paintings on) at boss or elite size, the HP bar with its draining ghost, the intent and condition signs, threat, and the hover that opens its card. |
| `scripts/world.gd` | The valley map and the town plan in 3D, from the same tables the pages read (`VALLEY_NODES`, `VALLEY_ROADS`, `TOWN_PLAN`, what you have seen, building levels, burnt or unpaid buildings, badges). Every place is a landmark you can click: it presses the same button as the map page. Each gate has its own, lit or fallen (R120). |
| `scripts/valley_mist.gd` | The mist the valley map fades into (R120): one mesh laid on the land's outer cells and past its edge, coloured each frame from the hour's light, and the soft patch over a place not found yet. |
| `scripts/folk.gd` | Who moves about on the town and valley maps (R112): your dead at their trades, guards, the reserve on the wall, repair crews, squads, nemeses, the siege column, villagers and crows. The pointer on one shows its name and what it is doing. Fewer on lower graphics. |
| `scripts/dress.gd` | The still pieces of the same two maps (R112): each building's tools and level banners, ruins, unpaid buildings, siege works, and how each valley place looks in its state. |
| `scripts/main.gd` | The title screen, the top bar, the action bar, the log, banners, the Options panel, and the sheet and rail where every other screen is drawn. |
| `scripts/screens.gd` | The native screens (market, army, items, skills, gates, bestiary, raise...) and the fight's command bar, drawn from `L_Screens` data. |
| `scripts/screens_army.gd` | The army's five pages (Army, Charms, Flesh Pit, Workshop, Garden), from `L_ScreensArmy` data. |
| `scripts/screens_hero.gd` | The hero's six pages (Skills, Gear, Heartforge, Brewing, Scars, Purse), from `L_ScreensHero` data. |
| `scripts/screens_ledger.gd` | The Ledger's six pages (Story, Memorial, Collection, Records, Bestiary, Codex), from `L_ScreensLedger` data. |
| `scripts/screens_houses.gd` | The town houses' pages (Pit, crypt, Library, Temple) and the dawn, from `L_ScreensHouses` data. |
| `scripts/guide.gd` | R105: the first hour's guide on screen: the welcome, one card over the field (a tip or the next first step, from `state.guide`), a gold ring on the button it means (controls wear their press as meta `ak`), and "New" seals on the tabs of systems just opened. |
| `scripts/pad.gd` | The controller: finds what can be pressed in whatever is drawn, keeps one chosen with a frame round it, and presses it as a click would. New buttons need nothing; a card that listens to `gui_input` needs the pointing-hand cursor, a place in 3D goes through `world.gd` `_clickable_as_seen`, a panel over the whole screen a line in `scope()`, and a button with its key in its words goes through `PadS.keyed`. |
| `scripts/hud.gd` | The hero plate (medallion, HP and mana bars, XP), the top chips (day, watches, gold, weather), and a fight's room pips and corner signs (R115). |
| `scripts/page.gd` | Lays the other screens out from the layout tree: rows, columns, grids and framed windows around styled text, the painted icons, stat glyphs and coins inline, buttons, dropdowns, text fields, bars and folds. |

Commands the bridge understands: `hello`, `state`, `new_game`, `load_json {save}`, `load_code {code}`, `export`,
`press {a, k}`, `type {id, value}`, `lang {v}`, `tr {s}`, `icons {list}`. `press` takes any `data-a`/`data-k` pair from a page and
`type` feeds a text field to the page's own input listener, so every screen plays through the page's own controls.

Turkish: the bridge translates each text piece the way the browser's `trDom` did, with the same `TR_DICT` and `TR_RX`
tables, and the client's own few words go through them too (`tr`). Nothing is translated twice or by hand.

## Test it

```
godot --headless --path godot --import          # once, and after adding a class_name (or Godot hangs on a parse error)
godot --headless --path godot -- --smoke        # loads the day 26 save, fights a room, checks the field, goes home
godot --headless --path godot -- --smoke --night=6 [--seed=S] [--lang=tr]   # whole trial nights through the buttons on the screen
godot --headless --path godot --resolution 1600x900 -- --smoke --pad   # played by controller events alone: everything on every page can be reached (--pad=map,fight: parts; --pad=storm --seed=S: random presses)
python3 godot/dev/tests_par.py [filter]                              # the 904 game tests, one Godot per core (GODOT=path, J=n)
godot --headless --path godot -s res://dev/tests.gd [-- filter]     # the same on one core (--shard=k/n: every n-th test)
godot --headless --path godot -s res://dev/bots.gd -- '{"bots":2,"days":30,"modes":["market"]}'   # the balance bot
python3 godot/dev/duels_par.py '{"trials":1}' OUT/*.saves   # the rival and sieges from bot saves, in minutes (saves: bots_par.py with "saveAt"; "kinds":["night"]: the fights of a night)
godot --headless --path godot -s res://dev/newplayer.gd -- '{"n":5,"days":8,"seed":1,"trace":1}'   # a newcomer who does only what the guide says: what opens when, falls, and whether the guide ever leaves them stuck
python3 godot/dev/nights_sum.py OUT   # campaigns won by night, from bots_par.py with "nights":"fair" (or "kind": burns nobody, "cold": burns anybody)
godot --headless --path godot --resolution 1366x768 -s res://dev/textcheck.gd -- [--lang=tr] [--scale=1.3]   # every text: on the type scale, bright enough, whole
godot --headless --path godot -s res://dev/viewcheck.gd             # the page reader on every town page and fight screen
xvfb-run -a godot --path godot --rendering-driver opengl3 -s res://dev/gallery.gd -- --out=/tmp/g.png [--kits=0]   # every creature body in a row (art review)
godot --headless --path godot -- --hunt=80 --seed=3 --save=res://tests/fixtures/saves/day101.json   # 80 random presses on drawn buttons
godot --headless --path godot -s res://dev/fuzz.gd -- --save=PATH --n=3000 --seed=1 [--lang=tr] [--ngp=K] [--out=PATH]   # random presses on the rules alone
godot --headless --path godot -s res://dev/presses.gd -- --save=PATH [--days=2] [--list]   # how many presses a normal day takes, and how many have a key
```

`dev/fuzz.gd` presses what the page, rail and fight bar offer straight on the rules (about 10 a second, so a few thousand
presses play two or three weeks of a late save), and after every press checks the tests' invariants (bars inside their
tops, whole gold, the army cap...) and for broken words; every 25 presses in town it writes the save out and reads it back
(file and code) and reports anything a load would change. `--ngp=K` starts New Game+ whenever it opens, `--out` keeps the
save it ends on (to start a `--hunt` there), `--trace=STEP` prints each press from that step. Saves for it come from the
bot's `"saveAt":[days]`. The Dec 18 hunt (bot saves at days 20-100 of four full bots, a market bot and NG+1-5 bots with
ascension rules and pacts; about 85,000 presses in English and Turkish, plus 12 click hunts) found the bugs in
tests/regressions.gd "Bug hunt 3". Since the page rebuilds (Dec 22, "Bug hunt 6") it walks the native screens' own data and
picks the kind of press first, so rare buttons get their turn.

`--hunt` fails on broken words (`undefined`, `NaN`...) and reports any screen wider than its room. Every option for
shots (`--at`, `--gate`, `--tab`, `--scroll`, `--wx`, `--hour`, `--inspect`, `--fxdemo`...) is listed in
docs/design/systems/17-saves-and-tooling.md.

`--smoke` fails (exit code 1) if the save does not load, a sound was not made, a fight makes no sound or plays
another theme than the page's, the field shows a different number of fighters than the rules
have, a fighter stands that the rules say is down, or the fight does not end. Options:
`--gate=N`, `--do=a:k;a:k` (press the page's own buttons instead of entering a gate: `tower:1`, `rift:1`,
`rest;siegego`; CI runs all three on the day 101 save, plus `dawnx;mk:sell;sellalltro;mk:buy;tower:1` and
`dawnx;tab:army;apick:3903;mtab:det;mtab:shape;tab:charms;tab:fuse;fusepick:4683;fuse2:5297;tab:workshop;wsopen:3903;tab:garden;gplot:1;tower:1` `dawnx;tab:gear;sort:slot;tab:skills;tower:1` and
`dawnx;tab:gates;gdet:1;tower:1` with `--tab=market` for the native screens), `--save=PATH`, and `--shot=PATH --at=battle|raise|town` for a
screenshot (needs a display, not `--headless`). CI runs the smoke tests, two click hunts, the game tests, viewcheck and a short bot run.

A script error fails the test it happens in, and one outside them (a file that does not compile) fails the run: GDScript itself
only leaves the function and goes on (`dev/crashes.gd`). The game's autoloads are there, so a test may load any scene.
The tests live in `tests/` (`game_tests.gd` is the harness: `test`, `ok`, `eq`, `fresh`, `arena`...; one file per system),
the bot in `tests/balance_test.gd` with its save fixtures in `tests/fixtures/saves`. The bot's options are as before
(`modes`, `bots`, `days`, `seed`, `off`, `saveAt`...; see `docs/tuning.md`); it prints its results as JSON. In Godot it
plays about 35 times slower than Node did: a 2-bot, 30-day market run takes about 2.5 minutes.

Speed tools in `dev/`: `boot.gd` (loading the rules), `pagebench.gd` (drawing pages), `split.gd` (rules apart from
pages, for JSON commands on stdin; `dev/scripts/compare-cmds.jsonl` is a 63-command script for it) and `profile.py`
(a per-function profile of the game scripts on that script: `python3 godot/dev/profile.py`).

## What works

Everything the game has: every system, page and fight action, English and Turkish, saving and loading old saves. The
busy screens are drawn natively (`scripts/screens.gd`); reference pages (the Codex, help, settings) are laid out from
their HTML by `page.gd`. Fights, the yard, every gate room, the Tower, the Rift, sieges, the valley and the town are 3D
places. For what is next, see docs/design/05-roadmap.md.

## Build it

A build is one file per platform: the game, its rules, its tables and its fonts are all inside it.
`godot/export_presets.cfg` holds the local build settings for Linux and Windows (x86_64); exporting only writes files on
your own machine. Install the Godot 4.8 export templates once (Editor > Manage Export Templates, or unpack the templates
into Godot's `export_templates/4.8.stable` folder), then from the repository root:

```
mkdir -p build/linux build/windows
godot --headless --path godot --export-release Linux ../build/linux/ledger-of-the-dead.x86_64      # about 123 MB
godot --headless --path godot --export-release Windows ../build/windows/ledger-of-the-dead.exe     # about 151 MB (105 MB of it is Godot's own player)
```

`tests/` and `dev/` stay out of a build. `build/` is ignored by git. Check: the Linux file alone in a folder passes
`ledger-of-the-dead.x86_64 --headless -- --smoke --save=PATH` (pipe its output through `stdbuf -oL` to see it: a
release build leaves with `OS.kill`, see below, so its exit code is 137). The Windows
file was played by hand on Mehmet's PC (R103: title, Continue, options, a fight, New game, Quit and the window's X);
`--smoke`, `--shot`, `--hunt`, `--listen` and `--times` never write the player's own save, so the check is safe on a played PC.

A release build used to crash on quitting once the rules were compiled (a double free in the engine's clean-up of the
rules' scripts; the editor and debug builds were fine). `main._leave` now ends a release build without that clean-up;
saves and settings are on disk by then. In a build the rules are stored as compressed tokens but still
compile behind the title: about 2 s on Mehmet's PC (14 s before the rules files
preloaded each other, `dev/preloads.py`; "Load times" in docs/design/07-godot.md).

## Graphics quality

`scripts/gfx.gd` (autoload `Gfx`): Auto, Low, Medium or High on the Options panel, and each detail on its own row:
shadows (none, the sun's, the sun's and the campfire's cube), how many point lights shine at once (the strongest are
kept, the campfire always), the 3D resolution, effects and scenery (a share of every particle emitter and of the small
scenery batches), glow and smoothed edges; then a frame limit and vsync. Saved in `user://settings.json` (`gfx`,
`gfx_custom`, `gfx_auto`, `fps_cap`, `vsync`). Auto starts from the graphics chip (software renderer Low, a chip on the
processor Medium, a card High) and steps down, with a note, whenever the game runs under 70% of its target for ten
seconds: a level at a time, and at Low the 3D resolution, by a fifth down to 60% of Low's (`gfx_lean`). It does not judge
while the rules compile behind the title. Low and Medium never draw more 3D pixels than they would at 1920x1080 (`PIXELS`),
so a big screen costs a weak chip nothing extra. The few lights they allow go to those that can be seen. Test runs draw at High unless `--gfx=low|medium|high`; `--perf` prints the level and the lights on.

## Sound and music

`scripts/sound.gd` (autoload `Sound`) plays recorded CC0 music, effects and loops from `audio/` where one exists (A6; sources in `audio/CREDITS.md`) and synthesizes the rest. The bridge records every
`sfx(kind)` cue the rules give, in order with the log and the combat cues, and each kind is synthesized at start-up from
the same tones and noise bursts the browser used (`game/scenes.gd`). For music the bridge reports the page's `musicScene()` and its
theme (`themeOf`), with the mode, lead voice and pad resolved; the client builds the same graph (a pad through a
breathing low-pass, a sub, a noise bed, the lead with its echo, a pulse) and runs the same phrase generator with the
same seeded random numbers. Bosses, their second phase, the Tower's bands, the Rift and the town's dread all come from
the page, so nothing is decided twice. Themes crossfade over 1.5 s. Ambience (fire, rain, wind, crickets, drips) loops under the music by place
and weather. Master, music, effects and ambience levels are on the Options panel, kept in `user://settings.json`.

`--listen=SECS --record=FILE.wav` (with `--save`, `--do`) stays that long and saves what played, to check by ear.

## Figures

By default every fighter is a 3D body built in `scripts/model.gd`, from the creature's own description in the rules
(its material and colour in `MAT`, its role, its rank). The **Models / Paintings** choice on the Options panel (or
`--figures=paintings`) swaps in the game's own paintings on cards instead. Your dead are bleached toward bone and their
eyes burn green; the foes' eyes burn red. `--shot=PATH --zoom=SIZE,X,Z` takes a close look for checking them. `--turn=YAW[,TILT]` shows it with the camera turned. `--room=N` puts a fight in the gate's Nth room (from 0; 3 is the boss's). `--stay=SECS` (with `--at=town`) waits that long
before the picture, so the walkers have moved.

## The look

`scripts/gothic.gd` gives the client its face: every panel, button and card is a plate drawn at start-up (cut corners,
a field lit from above, a bevelled rim, gold hairlines and corner brackets), in ink, stone, parchment, bone and old
gold, with Cinzel headings and EB Garamond text (SIL Open Font License, `fonts/OFL.txt`). The 3D places use darkened
CC0 packs (KayKit, Quaternius) under one colour grade. Art direction: docs/design/08-art.md.

### Pages laid out like the browser's

`page_style.gd` reads the game's stylesheet (`page_css.gd`) once: plain selectors (classes, tags, attributes, `:not()`,
descendant and child), `!important`, `var()` and `color-mix()`. States (`:hover`), pseudo elements, sibling combinators,
animations and phone rules are not read, so the sheet holds none. Each element's computed look
gives the client what it needs: grid (and its columns, or `auto-fill` minimum width), flex row, wrap or column, a frame's
background, border (with a left edge in its own colour) and padding, text colour, size, weight and face, and
`display:none`. Flex and grid items become blocks, as in CSS. `<details>` becomes a fold the player opens. A change to
the styles in `page_css.gd` shows up on every page.
