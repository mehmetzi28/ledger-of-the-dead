# Ledger of the Dead in Godot

An isometric client for the game, built in Godot 4.8. It does not copy the rules: the web game's own code runs next to it
and Godot only draws what that code says. A fight in Godot and a fight in the browser are the same fight.

## Run it

1. Install [Godot 4.8](https://godotengine.org/download) and Node.js 20 or newer (the same Node the tests use).
2. Build the web game once if `index.html` is stale: `node tools/build.js`.
3. Open this `godot/` folder in the Godot editor and press Play, or run `godot --path godot` from the repository root.

The menu offers the bot's saves (day 26 and day 101, when the repository is there), a new game, or a save from the
browser: paste a save code, or open a save file downloaded from the web game's Settings. The client keeps its own save in
Godot's user folder whenever you come home, and **Copy the save code** in the town takes it back to the browser.

In a fight: click a foe to target it (or press Tab), press 1 to 9 for the first nine actions, and use Speed in the top bar
to play the turns faster. The mouse wheel brings the field closer, F11 switches to full screen (remembered), and the action
bar grows to show every row of actions, moving the field up with it. Sound, Music, a volume slider and Models/Paintings
sit in the top bar.

## Play without Node

`node godot/bridge/pack.js` packs the rules into one program, `godot/bridge/bin/lotd-rules` (`.exe` on Windows), so
the machine that plays needs no Node. By default it uses [QuickJS](https://bellard.org/quickjs/), a small JavaScript
engine: `bridge/qhost.js` (the same fake browser as `tests/load-game.js`, with the en-US number and date formatting Node
has), the game's script and `inside.js` are compiled to bytecode inside it. The result is about 7 MB and answers a press in
about 70 ms. The first pack downloads QuickJS 2025-09-13 from bellard.org, checks it against its SHA-256 and builds it
in `bridge/.quickjs` (needs curl, tar, make and a C compiler; on Windows, MSYS2/MinGW). `pack.js --node` makes the
older kind instead: the rules inside a copy of Node (single executable applications, about 120 MB, no compiler needed).

`node godot/bridge/compare.js` plays the same commands with the same seeded dice through `node host.js` and through the
packed program (a day 101 save: every page, a gate fight, the Tower, the Rift, Turkish, the icons, export) and fails on
any difference. CI packs with QuickJS, runs it, and plays the smoke test with Node out of reach.

The client looks for the program through `LOTD_RULES`, then next to its own executable, then inside its own file (an
exported build carries it: see "Build it"), then in `bridge/bin`, which it skips while developing if the program is older than `index.html` or the bridge
files. Only then does it fall back to `node host.js`. Pack again after every `node tools/build.js`.

## How it fits together

| Piece | What it does |
|---|---|
| `bridge/host.js` | Loads the built `index.html` into Node with the same small fake browser the tests use (`tests/load-game.js`) and answers one JSON command per line on stdin. |
| `bridge/inside.js` | Runs inside the game's scope. A press calls the page's own `ACTIONS[a](k)` and `settled()`, exactly as a click does. It returns the state to draw, the buttons the page would show on this screen (read from the page's HTML), and the turn's log lines and combat cues (the `fxe` calls the PixiJS stage also listens to). |
| `bridge/pack.js`, `bridge/qhost.js`, `bridge/compare.js` | Pack the rules into one program that needs no Node (QuickJS by default), and check it plays exactly as Node does (see "Play without Node"). |
| `scripts/bridge.gd` | Starts the packed rules program, or `host.js` under Node, and talks to it (autoload `Bridge`). |
| `scripts/sound.gd` | The game's effects and music, synthesized from the same numbers as `src/scenes.js` (autoload `Sound`). |
| `scripts/arena.gd` | The isometric field: orthographic camera at the true isometric angle, a stone floor, pillars, graves and torches lit per gate, your side on the left and the foes on the right in their front and back rows. Plays each turn's cues in order: lunges, casts, hits, falls. |
| `scripts/model.gd` | A fighter's body, built in code with no model files: a body plan from the creature's material in the web game's `MAT` table (skeleton, ghoul, robed, knight, wraith, golem, scarecrow, crystal, insect, beast; hounds, rats, beetles and devils by name), its own colour, its role's weapon, a crown for bosses and a torc for elites. Joints let it breathe, swing, cast, fall, and (skeletons, golems, crystals, scarecrows) break into pieces. |
| `scripts/figure.gd` | One fighter: the game's own painting of the creature (its `ico()` art, sent by the bridge as a plain SVG without the page's CSS, filter and textures) standing on a disc like a paper figure on a board, at boss or elite size. Without the art it falls back to simple shapes by role. Overhead: HP bar, name, conditions, and a foe's intent. |
| `scripts/world.gd` | The valley map and the town plan in 3D, from the same tables the web page's SVG reads (`VALLEY_NODES`, `VALLEY_ROADS`, `TOWN_PLAN`, what you have seen, building levels, burnt or unpaid buildings, badges). Every place is a landmark you can click: it presses the same button as the web map or plan. |
| `scripts/main.gd` | The menu, the action bar, the log, and the sheet and rail where every other screen is drawn (all town pages, raising, events, doors, the fall, sieges). |
| `scripts/page.gd` | Lays those screens out from the tree the bridge reads out of the web page (`view()` in `inside.js`): rows, columns, grids and framed windows around styled text, the page's painted icons, stat glyphs and coins inline, buttons, dropdowns, text fields, bars and folds. |

Commands the host understands: `hello`, `state`, `new_game`, `load_json {save}`, `load_code {code}`, `export`,
`press {a, k}`, `type {id, value}`, `lang {v}`, `tr {s}`, `icons {list}`. `press` takes any `data-a`/`data-k` pair from the web page and
`type` feeds a text field to the page's own input listener, so every screen plays through the page's own controls.

Turkish: the bridge translates each text piece the way the browser's `trDom` does, with the same `TR_DICT` and `TR_RX`
tables, and the client's own few words go through them too (`tr`). Nothing is translated twice or by hand.

## Test it

```
godot --headless --path godot --import          # once, builds the editor cache
godot --headless --path godot -- --smoke        # loads the day 26 save, fights a room, checks the field, goes home
```

`--smoke` fails (exit code 1) if the save does not load, a sound was not made, a fight makes no sound or plays
another theme than the page's, the field shows a different number of fighters than the rules
have, a fighter stands that the rules say is down, or the fight does not end. CI runs it on every push. Options:
`--gate=N`, `--do=a:k;a:k` (press the page's own buttons instead of entering a gate: `tower:1`, `rift:1`,
`rest;siegego`; CI runs all three on the day 101 save), `--save=PATH`, and `--shot=PATH --at=battle|raise|town` for a screenshot (needs a display, not `--headless`).

## The rules in GDScript (phase 7)

`godot/game/` holds the whole game's JavaScript translated to GDScript by `node godot/port/js2gd.js` (generated: fix the
translator, never the files; `j.gd` is the hand-written runtime). `godot/port/host.gd` answers the bridge's commands from
it, and `compare.js` checks it against Node:

    node godot/port/js2gd.js     # after any change to src/*.js or inside.js; then godot --headless --path godot --import
    node godot/bridge/compare.js godot --headless --path godot -s res://port/host.gd

    node godot/port/fuzzdiff.js 1 3 40     # random seeded play: 3 seeds of 40 presses, every answer compared
    godot --headless --path godot -s res://port/tests.gd [-- filter]   # the 785 game tests, on the GDScript rules
    node godot/port/botdiff.js '{"bots":1,"days":12,"modes":["full"]}'   # the balance bot, Node against Godot ("saveAt":[days] compares daily saves)

The fixed tables (`DUNGEONS`, kits, `TR_DICT`...) are taken out of the code into `godot/data/<file>.json` by the same
translator run, and read back with `J.data()`. They are generated too until the cut-over (R53).

A few hot functions are written by hand instead of translated: `godot/game/page_reader.gd` (the page reader) and
`godot/game/native.gd`, listed in `NATIVE` in js2gd.js (each keeps its translation as `name__js`). Check the page
reader against the translated one with `godot --headless --path godot -s res://port/viewcheck.gd`.

Play on it with `--rules=gd` (or `LOTD_RULES=gd`): no rules process at all, the GDScript rules run inside the engine
behind the same `Bridge` calls. It is not the default yet: a press takes a few hundred ms there (pages are still HTML
read by the CSS reader, until R51). See docs/design/07-godot.md.

## What works and what does not yet

Works: loading any save (browser code or file, the bot's saves, a new game); every fight action the web game offers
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

A build is one file per platform: the game, its fonts and its rules program are all inside it, with nothing beside it.
`godot/export_presets.cfg` holds the local build settings for Linux and Windows (x86_64); exporting only writes files on
your own machine. Install the Godot 4.8 export templates once (Editor > Manage Export Templates, or unpack the templates
into Godot's `export_templates/4.8.stable` folder), then from the repository root:

```
node godot/bridge/export.js                 # build/linux/ledger-of-the-dead.x86_64 and build/windows/ledger-of-the-dead.exe
node godot/bridge/export.js --only linux    # one of them
```

It builds `index.html`, packs the rules for each platform (the Windows ones cross-built with MinGW-w64 on Linux:
`apt install gcc-mingw-w64-x86-64`), puts them in `godot/rules` for the export, exports, and removes `godot/rules`.
On its first start a build unpacks its rules program into the player's data folder (`user://rules`, again only when the
build carries a different one) and runs it from there. No Godot editor, Node or repository is needed to play. `build/`
and `godot/rules/` are ignored by git.

Checks: the exported Linux file, alone in an empty folder with Node out of reach, passes the smoke test
(`ledger-of-the-dead.x86_64 --headless -- --smoke --save=PATH`). CI cross-builds the Windows rules on Linux and plays them
against Node on a Windows runner with `compare.js`.

## Sound and music

`scripts/sound.gd` (autoload `Sound`) plays the web game's own sound with no audio files. The bridge records every
`sfx(kind)` cue the page gives, in order with the log and the combat cues, and each kind is synthesized at start-up from
the same tones and noise bursts as `src/scenes.js`. For music the bridge reports the page's `musicScene()` and its
theme (`themeOf`), with the mode, lead voice and pad resolved; the client builds the same graph (a pad through a
breathing low-pass, a sub, a noise bed, the lead with its echo, a pulse) and runs the same phrase generator with the
same seeded random numbers. Bosses, their second phase, the Tower's bands, the Rift and the town's dread all come from
the page, so nothing is decided twice. Themes crossfade over 1.5 s. The top bar has Sound, Music and a volume slider,
kept in `user://settings.json`; both are on by default here (the browser waits for a first click).

`--listen=SECS --record=FILE.wav` (with `--save`, `--do`) stays that long and saves what played, to check by ear.

## Figures

By default every fighter is a 3D body built in `scripts/model.gd`, from the creature's own description in the web game
(its material and colour in `MAT`, its role, its rank). The **Models / Paintings** button in the top bar (or
`--figures=paintings`) swaps in the game's own paintings on cards instead. Your dead are bleached toward bone and their
eyes burn green; the foes' eyes burn red. `--shot=PATH --zoom=SIZE,X,Z` takes a close look for checking them.

## The look

`scripts/gothic.gd` gives the client its face: worn stone frames with rivets around dark, ink-stained parchment, a
crimson rule under Cinzel headings in old gold, EB Garamond text, crimson bars in iron troughs, and a vignette over the
field. The mood follows dark gothic dungeon games; every texture is drawn from noise at start-up, nothing is borrowed.
The fonts are the web game's own (SIL Open Font License, `fonts/OFL.txt`).

### Pages laid out like the browser's

The bridge reads the web game's own stylesheet once (`CSSX` in `inside.js`): plain selectors (classes, tags, attributes,
`:not()`, descendant and child), `!important`, `var()`, `color-mix()` and the media queries for a 1280 px window. Rules
with a state (`:hover`), pseudo elements or sibling combinators are left out. Each element's computed look gives the
client what it needs: grid (and its columns, or `auto-fill` minimum width), flex row, wrap or column, a frame's background,
border (with a left edge in its own colour) and padding, text colour, size, weight and face, and `display:none`. Flex and
grid items become blocks, as in CSS. `<details>` becomes a fold the player opens. So a stat tile, an item card in its
rarity's colour, a skill card or a gate card here has the shape and colours it has in the browser, and a change to
`src/style.css` shows up in the client with nothing to port.

## Notes for the next steps

- **One process.** The rules run in a small second program. QuickJS inside Godot as a GDExtension would remove the
  process too; the commands would stay the same.
- **Art.** The bodies are built from primitives in `model.gd`, one function per plan. Hand-made models could replace one
  plan at a time; the joints (hips, torso, head, arms, legs) are what the animations need.
- **Screens.** A screen the client does not draw natively can still be read from the page's buttons; native screens
  replace them one by one.
