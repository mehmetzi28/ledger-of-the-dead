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
**Copy the save code** in the town gives a code for it.

In a fight: click a foe to target it (or press Tab), press 1 to 9 for the first nine actions, and use Speed in the top bar
to play the turns faster. The mouse wheel brings the field closer, F11 switches to full screen (remembered), and the action
bar grows to show every row of actions, moving the field up with it. Sound, Music, a volume slider and Models/Paintings
sit in the top bar.

## How it fits together

| Piece | What it does |
|---|---|
| `game/*.gd` | The rules and the pages: one class per former JavaScript file (`L_GamePlayer` was `game-player.js`, `L_UiTown` was `ui-town.js`...), still written in the translation's style over the runtime `game/j.gd` (class `J`: JavaScript's values and methods). R54 rewrites them into plain GDScript, hottest first. `rules_order.gd` runs every file's top level in order. |
| `game/inside.gd` | The bridge's far side. A press calls the page's own `ACTIONS[a](k)` and `settled()`, exactly as a click did in the browser. It returns the state to draw, the screen's layout tree (read from the page's HTML and the styles in `page_css.gd` by `page_reader.gd`), and the turn's log lines, combat cues and sounds. |
| `data/*.json` | The fixed tables (dungeons, kits, the Turkish dictionary...), read with `J.data()`. Edit them by hand. |
| `scripts/bridge.gd` | Loads the rules and passes the client's JSON commands to them (autoload `Bridge`). |
| `scripts/sound.gd` | The game's effects and music, synthesized at start-up (autoload `Sound`). |
| `scripts/arena.gd` | The isometric field: orthographic camera at the true isometric angle, a stone floor, pillars, graves and torches lit per gate, your side on the left and the foes on the right in their front and back rows. Plays each turn's cues in order: lunges, casts, hits, falls. |
| `scripts/kaykit.gd` | Which KayKit character (CC0, `art/kaykit`, recoloured dark) a creature wears, its weapons, and the shared animation library. See docs/design/08-art.md. |
| `scripts/model.gd` | A fighter's body: a KayKit character when one fits (animated from the shared rig), otherwise built in code with no model files: a body plan from the creature's material in the `MAT` table (skeleton, ghoul, robed, knight, wraith, golem, scarecrow, crystal, insect, beast; hounds, rats, beetles and devils by name), its own colour, its role's weapon, a crown for bosses and a torc for elites. Joints let it breathe, swing, cast, fall, and (skeletons, golems, crystals, scarecrows) break into pieces. |
| `scripts/figure.gd` | One fighter: the game's own painting of the creature (its `ico()` art as a plain SVG) standing on a disc like a paper figure on a board, at boss or elite size. Overhead: HP bar, name, conditions, and a foe's intent. |
| `scripts/world.gd` | The valley map and the town plan in 3D, from the same tables the pages read (`VALLEY_NODES`, `VALLEY_ROADS`, `TOWN_PLAN`, what you have seen, building levels, burnt or unpaid buildings, badges). Every place is a landmark you can click: it presses the same button as the map page. |
| `scripts/main.gd` | The menu, the action bar, the log, and the sheet and rail where every other screen is drawn (all town pages, raising, events, doors, the fall, sieges). |
| `scripts/page.gd` | Lays those screens out from the layout tree: rows, columns, grids and framed windows around styled text, the painted icons, stat glyphs and coins inline, buttons, dropdowns, text fields, bars and folds. |

Commands the bridge understands: `hello`, `state`, `new_game`, `load_json {save}`, `load_code {code}`, `export`,
`press {a, k}`, `type {id, value}`, `lang {v}`, `tr {s}`, `icons {list}`. `press` takes any `data-a`/`data-k` pair from a page and
`type` feeds a text field to the page's own input listener, so every screen plays through the page's own controls.

Turkish: the bridge translates each text piece the way the browser's `trDom` did, with the same `TR_DICT` and `TR_RX`
tables, and the client's own few words go through them too (`tr`). Nothing is translated twice or by hand.

## Test it

```
godot --headless --path godot --import          # once, and after adding a class_name (or Godot hangs on a parse error)
godot --headless --path godot -- --smoke        # loads the day 26 save, fights a room, checks the field, goes home
godot --headless --path godot -s res://dev/tests.gd [-- filter]     # the 785 game tests (about 8 minutes)
godot --headless --path godot -s res://dev/bots.gd -- '{"bots":2,"days":30,"modes":["market"]}'   # the balance bot
godot --headless --path godot -s res://dev/viewcheck.gd             # the page reader against its translated original
xvfb-run -a godot --path godot --rendering-driver opengl3 -s res://dev/gallery.gd -- --out=/tmp/g.png [--kits=0]   # every creature body in a row (art review)
```

`--smoke` fails (exit code 1) if the save does not load, a sound was not made, a fight makes no sound or plays
another theme than the page's, the field shows a different number of fighters than the rules
have, a fighter stands that the rules say is down, or the fight does not end. Options:
`--gate=N`, `--do=a:k;a:k` (press the page's own buttons instead of entering a gate: `tower:1`, `rift:1`,
`rest;siegego`; CI runs all three on the day 101 save, plus `dawnx;mk:sell;sellalltro;mk:buy;tower:1` and
`dawnx;tab:army;view:army|compact;mdet:3903;view:army|grid;tower:1` `dawnx;tab:gear;sort:slot;tab:skills;tower:1` and
`dawnx;tab:gates;gdet:1;tower:1` with `--tab=market` for the native screens), `--save=PATH`, and `--shot=PATH --at=battle|raise|town` for a
screenshot (needs a display, not `--headless`). `--pages` turns native screens off (the Bone Market, the army, the charm
recipes, item cards, skills and gates drawn from their HTML as before; see docs/design/07-godot.md "Native screens"). CI runs the smoke tests, the game tests, viewcheck and a short bot run.

The tests live in `tests/` (`game_tests.gd` is the harness: `test`, `ok`, `eq`, `fresh`, `arena`...; one file per system),
the bot in `tests/balance_test.gd` with its save fixtures in `tests/fixtures/saves`. The bot's options are as before
(`modes`, `bots`, `days`, `seed`, `off`, `saveAt`...; see `docs/tuning.md`); it prints its results as JSON. In Godot it
plays about 35 times slower than Node did: a 2-bot, 30-day market run takes about 2.5 minutes.

Speed tools in `dev/`: `boot.gd` (loading the rules), `pagebench.gd` (drawing pages), `split.gd` (rules apart from
pages, for JSON commands on stdin; `dev/scripts/compare-cmds.jsonl` is a 63-command script for it) and `profile.py`
(a per-function profile of the game scripts on that script: `python3 godot/dev/profile.py`).

## What works and what does not yet

Works: loading any save (a code or file, the bot's saves, a new game); every fight action the game offers
(strike, siphon, ward, skills, orders, potions, ultimates, Elder actives, flee), targeting, the foes' intents; raising,
events between rooms, doors, the fall and Instant Retry; every page of the five homes (Valley, Army, Necropolis, Hero,
Ledger) with its buttons, dropdowns and text fields, through the page reader; English and Turkish; saving.

Drawn natively in 3D so far: fights (each gate lit its own way, plus three places of their own: the Hell Tower's
black spires, fire seams and rising embers; the Rift's broken floor over the void with drifting stones and crystals;
a siege on your own walls at night, with the barred gate, braziers and barricades), the army in the yard, the valley map (fog, roads, steps, where you stand, the
road's encounters) and the town plan (buildings by level, burnt and unpaid ones, badges). Everything else is the page
reader: plain, but complete. Item and creature icons on the pages come through too: the bridge turns each painted icon into a plain SVG, sent once
by id, and the client frames items in their tier's colour.

## Build it

A build is one file per platform: the game, its rules, its tables and its fonts are all inside it.
`godot/export_presets.cfg` holds the local build settings for Linux and Windows (x86_64); exporting only writes files on
your own machine. Install the Godot 4.8 export templates once (Editor > Manage Export Templates, or unpack the templates
into Godot's `export_templates/4.8.stable` folder), then from the repository root:

```
mkdir -p build/linux build/windows
godot --headless --path godot --export-release Linux ../build/linux/ledger-of-the-dead.x86_64      # about 80 MB
godot --headless --path godot --export-release Windows ../build/windows/ledger-of-the-dead.exe     # about 110 MB
```

`tests/` and `dev/` stay out of a build. `build/` is ignored by git. Check: the Linux file alone in a folder passes
`ledger-of-the-dead.x86_64 --headless -- --smoke --save=PATH`.

## Sound and music

`scripts/sound.gd` (autoload `Sound`) plays the game's sound with no audio files. The bridge records every
`sfx(kind)` cue the rules give, in order with the log and the combat cues, and each kind is synthesized at start-up from
the same tones and noise bursts the browser used (`game/scenes.gd`). For music the bridge reports the page's `musicScene()` and its
theme (`themeOf`), with the mode, lead voice and pad resolved; the client builds the same graph (a pad through a
breathing low-pass, a sub, a noise bed, the lead with its echo, a pulse) and runs the same phrase generator with the
same seeded random numbers. Bosses, their second phase, the Tower's bands, the Rift and the town's dread all come from
the page, so nothing is decided twice. Themes crossfade over 1.5 s. The top bar has Sound, Music and a volume slider,
kept in `user://settings.json`; both are on by default.

`--listen=SECS --record=FILE.wav` (with `--save`, `--do`) stays that long and saves what played, to check by ear.

## Figures

By default every fighter is a 3D body built in `scripts/model.gd`, from the creature's own description in the rules
(its material and colour in `MAT`, its role, its rank). The **Models / Paintings** button in the top bar (or
`--figures=paintings`) swaps in the game's own paintings on cards instead. Your dead are bleached toward bone and their
eyes burn green; the foes' eyes burn red. `--shot=PATH --zoom=SIZE,X,Z` takes a close look for checking them.

## The look

`scripts/gothic.gd` gives the client its face: worn stone frames with rivets around dark, ink-stained parchment, a
crimson rule under Cinzel headings in old gold, EB Garamond text, crimson bars in iron troughs, and a vignette over the
field. The mood follows dark gothic dungeon games; every texture is drawn from noise at start-up, nothing is borrowed.
The fonts are Cinzel and EB Garamond (SIL Open Font License, `fonts/OFL.txt`).

### Pages laid out like the browser's

The bridge reads the game's stylesheet once (`CSSX` in `inside.gd`, from `page_css.gd`): plain selectors (classes, tags,
attributes, `:not()`, descendant and child), `!important`, `var()`, `color-mix()` and the media queries for a 1280 px
window. Rules with a state (`:hover`), pseudo elements or sibling combinators are left out. Each element's computed look
gives the client what it needs: grid (and its columns, or `auto-fill` minimum width), flex row, wrap or column, a frame's
background, border (with a left edge in its own colour) and padding, text colour, size, weight and face, and
`display:none`. Flex and grid items become blocks, as in CSS. `<details>` becomes a fold the player opens. A change to
the styles in `page_css.gd` shows up on every page.

## Notes for the next steps

- **Speed (R54).** Part A (save, fight blocks, set bonuses, Turkish lookup) brought a fight press from about 210 to
  95 ms; a first visit to a town tab still takes 100 to 400 ms. `python3 dev/profile.py` shows where the time goes;
  each rewrite is checked by viewcheck, the tests and the bot.
- **Art.** The bodies are built from primitives in `model.gd`, one function per plan. Hand-made models could replace one
  plan at a time; the joints (hips, torso, head, arms, legs) are what the animations need.
- **Screens.** A screen the client does not draw natively is laid out from its page; native screens replace them one by one.
