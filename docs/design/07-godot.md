# 7. The engine: Godot

The game is a **Godot 4.8** project (GL Compatibility renderer) in `godot/`. Everything is GDScript: the rules, the
pages, the client, the tests and the balance bot. There is no JavaScript, Node or browser in the repository any more
(the old web game is in git history before PR #110). Builds are made locally, one file per platform, and are **never
published or deployed** unless Mehmet asks.

How we got here (the port from JavaScript in phase 7, R47-R54, and the native screens of phase 8) is told in
[history/godot-port-diary.md](history/godot-port-diary.md). This page describes the engine as it is today.

## The two halves

```mermaid
flowchart LR
  subgraph Rules["Rules side: godot/game (L_* classes)"]
    ACT[ACTIONS a,k] --> S[(Save S)]
    S --> PAGES[Page builders: HTML strings]
    S --> SCR[screens.gd: native screen data]
    PAGES --> READ[page_reader.gd: layout tree]
  end
  subgraph Client["Client: godot/scripts"]
    BR[bridge.gd] --> MAIN[main.gd]
    MAIN --> AR[arena.gd: fights, yard, rooms]
    MAIN --> WO[world.gd: valley and town maps]
    WO --> VM[valley_mist.gd: what the valley fades into]
    MAIN --> PG[page.gd: laid-out pages]
    MAIN --> NS[screens.gd: native screens]
    MAIN --> HUD[hud.gd: hero plate, chips]
    AR --> FIG[figure.gd + model.gd + kaykit.gd]
  end
  BR -- "press a,k / state / tr / icons" --> ACT
  READ -- "state, tree, screens, log, fx, sfx, music" --> BR
```

- **The rules side** (`godot/game/`) holds every system in [systems/](systems/). It is one class per former JavaScript
  file (`game_player.gd` is `L_GamePlayer`, `ui_town.gd` is `L_UiTown`), still in the translation's style over the
  runtime `j.gd` (class `J`, JavaScript's values and methods). `rules_order.gd` runs each file's top level in order.
  `inside.gd` is the entry point: a press calls the page's own `ACTIONS[a](k)` and `settled()`, exactly as a click did
  in the browser, and returns the state, the page's layout tree, the native screens, the log lines, fx cues, sounds and
  music. Fixed tables live in `godot/data/*.json` (read with `J.data()`), and are edited by hand.
- **The client** (`godot/scripts/`) draws what the rules hand it and sends presses back through the autoload `Bridge`.
  `Bridge` passes each command on as it was sent and adds nothing to it (its count, `seq`, goes only into the `--log` file).
  The client never decides a rule. Every button it draws presses the same action a page button would.

## Where each thing is drawn

| What the player sees | Drawn by | Notes |
|---|---|---|
| A fight, the yard, every gate room, the Tower, the Rift, sieges | `arena.gd` | A perspective camera from the front in a fight (your side left), isometric orthographic at the camp and on the maps (R101); hit feel in `_hit_feel`. Rooms are dressed from the art packs ([08-art.md](08-art.md)). Turn cues play in order: lunges, casts, blows (`_blow` per role), hits, falls, raises. |
| The fog round a fight | `fog_bank.gd`, shown by `arena.gd` | One mesh, one draw, a shader of its own (no light or scene fog on it): a full sheet under the floor and five above it with a hole for the fighters, each higher one beginning further out. Two, standing still, when effects are at half or less (Low). It is drawn before every other see-through thing, so rings, bars and numbers lie over it. In the fights of a night it is darker and thicker (`night` in the shader). |
| Each fighter | `figure.gd` (bars, signs, intent, hover) over `model.gd` (the body) | `kaykit.gd` picks a KayKit or Quaternius body; bodies with no pack match are built in code. Paintings (`--figures=paintings`) are the fallback look. |
| The valley map and the town plan | `world.gd` | Built once per land signature and cached; the party and the town's walkers are live on top. Light follows the watches left. |
| The mist round the valley | `valley_mist.gd`, built by `world.gd` (`build`), coloured each frame by `arena.gd` (`air`) | One mesh, one draw, a shader of its own, unlit but under the scene's fog. A collar on the land's outer cells and two sheets over it; the collar alone, standing still, when effects are at half or less (Low). It is drawn before every other see-through thing. The land's grid size (`STEP`, `W`, `D`) is kept here, and `world.gd` takes it from here. |
| Pages (town tabs, the Codex, reference text) | `page.gd` | Laid out from the layout tree that `page_reader.gd` makes from the page's HTML and `page_style.gd` from the styles in `page_css.gd`. Drawn in steps of ~35 ms a frame. |
| Native screens (market, army, items, skills, gates, bestiary, titles, raise, doors, records, memorial, purse, pit, temple, crypt, garden, forge, tower, trial, rail, dawn, notices...) | `screens.gd` (client) from `L_Screens` data (rules) | A page builder hands a screen's data to `L_Screens`; the page marks the spot with `<lotdscreen k=..>`. |
| The fight's command bar | `screens.gd` `cmdbar` from `state.cmdbar` | Number keys 1-9 follow the web order, letters take over past nine, so every tile but Flee has a key (B7). Hovering a tile shows its card. Elders' powers and orders fold into trays (R115). |
| The controller | `pad.gd`, `dev/padcheck.gd` | One layer over whatever is drawn, so no page knows of it. The next thing is found by where things stand on the screen. `--smoke --pad` walks every page by single steps and fails on anything that cannot be reached. |
| The pages by key, and where each was left | `main.gd` `_page_key`, `_keep_scroll` | 1-9 and 0 the ten pages, Shift+number their parts, Enter the main button, Space raise, R try again. One scroll box serves every page, so its place is kept per page. `--smoke --keys` checks both on every page (B7). |
| The hero plate, top chips, weather sign | `hud.gd` | |
| The title screen, the Options panel, banners, the inspect card | `main.gd` | |
| The theme: panels, buttons, frames, fonts | `gothic.gd` | Plates are generated at start-up (cut corners, hairlines, brackets); no UI images are shipped. Fonts: Cinzel and EB Garamond (OFL). |
| Sound, music and ambience | `sound.gd` | Recorded CC0 tracks, effects and loops (`godot/audio`, A6) where they exist; everything else synthesized at start-up or on a worker thread. A playing voice gets its loudness only through `Sound.loud`, under the audio lock: Godot 4.8 frees the old one while the audio thread may be copying it. |
| Flipbook effects on hits, wards, deaths, bosses, raises | `vfx.gd` | CC0 sprite sheets in `godot/art/vfx` (A6). |

## Speed

A press costs about 150 ms on the dev container (rules ~100 ms, drawing ~55 ms). The levers that got it there: native
hot spots in `native.gd` and `page_reader.gd` (save JSON, fight blocks, styles, set bonuses, the Turkish lookup),
pages that only rebuild changed blocks and reuse unchanged boxes (`pool_begin/pool_end`), big pages drawn in steps, and
music and ambience built on worker threads. `python3 godot/dev/profile.py` gives a per-function profile on a fixed
command script. The biggest costs left: the save, `view0`, the Codex hash and the title count.

C5 (plain GDScript, same results): the page reader and its styles (`page_reader.gd`, `page_style.gd`) are typed code
with no JavaScript values left, and their translated twins are gone (about 2,400 lines fewer). A page is read in about
half the time, a fight screen's buttons in a seventh, and the game starts 0.6 s sooner (the stylesheet is read by
patterns, not letter by letter). How it was checked: every text the old reader was given in 1,000 random presses on
the day 26 and day 101 saves, in both languages (19,000 texts), gave the same trees; so did the answers to the command
script.
The second half did the hottest fight rules: `game_kits.gd` whole (the foes' kits and the echoes), a blow on a foe
(`hurtFoe`, `minionOnHit`, `foeRes`, wounds and conditions), and the numbers asked for most (`G__f`, `itStat`, `bl`,
`titleB`, `checkTitles`). Three bot games and 1,000 random presses on fixed seeds ended in the same saves as before, 6 to 11% faster.

R108 (rules speed, same results): `xb(k)` skips the sources whose tables can never give `k` (`_xb_mask`, built from the
tables and rebuilt if one is replaced), `setsB` remembers both set bonuses per key until the worn ids change, `_scarV`
sums the matching rows without building them, `wxNow` and `wxK` keep the last answer (no key text, no copy),
`hasTrait`/`ledgerBless`/`crownV`/`echoV`/`hasFlag` are plain GDScript, and `syncArmy` works out the hero-wide numbers
its minions share once (`L_GamePlayer.hv`, `army_memo`). Fights in bot games ~30% faster, town presses ~13%. How it was
checked: the same bot games (`{"bots":1,"days":15,"seed":7}`, `{"bots":2,"days":12,"seed":7700,"modes":["market","full"]}`,
`{"bots":1,"days":10,"seed":31,"ngp":3}`, `{"bots":1,"days":40,"seed":99}`) and fuzz runs (`--n=1500 --seed=1`, `--seed=2
--lang=tr`) on old and new code give the same output to the byte (fuzz minus its time). A shader warm-up behind the title
was tried and dropped: `--times` (which now also prints the worst frame after each step's first) showed no difference.

Frame cost (the 3D field) is measured with `--perf=SEC` on a shot (`xvfb-run ... -- --shot=/tmp/p.png --at=town --tab=vmap --perf=2`):
it prints draw calls, objects, lights and meshes a frame; `--perfoff=shadow,omni,ortho,fire` tries the scene without
them (R108: also `anim`, `proc`, `parts`: the bodies' animations, every script's `_process`, the particles) and
`--perfdump` lists the meshes by how often they repeat and by triangles (`TRIS`, MultiMeshes counted per copy). A
fight on the software renderer (day 101, Low) costs ~133 ms a frame against ~80 for the town; turning off animations,
scripts or particles changes nothing, and no one mesh dominates its ~214k triangles, so it is the renderer's share. Draw calls are what costs on the Compatibility
renderer. Still pieces that repeat (grass, trees, graves, candles, wall bays) are folded into one MultiMesh each once a
place is built (`scripts/batch.gd`; things that move are marked with meta `live` and left alone); tiny pieces cast no
shadow; the sun uses one orthogonal shadow map (the camera is orthogonal) and the camp fire a cube shadow (Compatibility has no dual paraboloid). That took
the valley from about 2,350 to 860 draw calls a frame, the camp from 1,750 to 1,090 and the rooms down about 20%.
`--perf` also turns vsync off and prints frames a second, the mean and worst frame and the render time on the CPU and
GPU. `_box` and `_cyl` in `arena.gd` share one mesh per size, so their copies batch too (never change a shape you got
from them). Measured 2026-12-17 on an RTX 4060 laptop (day 101 save, 1600x900): valley and town about 390 fps, a room
about 345, a fight about 185 and every page over the camp about 210 (the GPU takes about 2 ms everywhere; the camp's
cost is the fire's shadow, about 2 ms of draw calls on the CPU for the dead round it; a fight's extra is script time).
The fire had asked for a dual paraboloid shadow, which printed an error every frame; that alone cost ~165 -> ~210 fps.

Measured again 2026-12-23 (C4) on the same PC, release builds of that day's code and of 2026-12-17 run in turn, High:

| Place | 12-17 build | 12-23 before C4 | after C4 | Medium* | Low* |
|---|---|---|---|---|---|
| Valley | 432 | 251 | 277 | 251 | 282 |
| Town | 406 | 250 | 297 | 264 | 349 |
| Army page | 239 | 189 | - | 235 | 261 |
| Market page | 247 | 252 | - | - | - |
| A room | 343 | 442 | - | 445 | 518 |
| A fight | 179 | 197 | - | 199 | 259 |

(* before C4.) The walkers of R112 were the town's whole loss: their animation players posed every body on every frame.
`folk.gd` now poses each 30 times a second by hand (`POSE`), not all on one frame; they still move every frame. The rest
of the valley's gap is its richer scenery and the walkers' drawing. The 12-17 build showed the plain dawn report over the
valley and the camp where today's pages draw, so those two rows do not compare like with like (the Army page itself is
about 580 draw calls and 2 ms a frame). A weak laptop chip is still unmeasured: this PC gives the game its RTX 4060.
Always measure one window at a time, old and new build in turn.

The valley since R120 (day 101, noon, 1600x900): High 1,106 draws, 313,352 triangles, 20 lights; Medium 1,102, 251,642, 7; Low 918, 168,175, 3. A frame took 2.7, 2.2 and 2.6% longer than on `main` the same day (High, Medium, Low), but another game was running and one and the same build swung between 6.4 and 9.9 ms,
so the limit of 5% is not proven. Just before that round one run gave 104, 103 and 110 frames a second,
far under the 277 above; nobody has looked for the reason yet. To be measured on a quiet PC ([05-roadmap](05-roadmap.md)).

Load times: `--times` (with a display) prints the title, the rules' start, the save's load, each page and entering a
gate; `--times=bg` compiles the rules behind the title as the game does. Compiling the rules (`load` of
`rules_order.gd`, the whole of `res://game`) takes about 35 s from source on that PC, so the game starts it on a
worker thread when the title shows (`Bridge.preload_rules`); test runners never call it. After that: a save loads in
about 0.6 s, a page in 0.1-0.5 s (Army is the slowest, first time), a gate in 0.2 s.
R100: the title shows the compile's progress (`Bridge.rules_progress`: the share of `res://game` scripts compiled, as
the loader's own figure stays at 0 until the end) and a card waits for it when a game is opened early. An exported build
stores the rules as compressed tokens, but still compiles them: about 14 s behind the title on Mehmet's PC (C4; the
12-17 build took as long). Much of that wait should be disk look-ups: for every mention of a class by its global name
(`J.t`, `L_GameData.S`) the engine's compiler asks the disk what kind of file the class is, and the rules have about
98,000 mentions. Since the round after C4 each rules file preloads the classes it names as consts of the same name (the
block at its top, written by `godot/dev/preloads.py`), so each is looked up once per file: 196,700 file openings while
an exported build compiles became 6,400. On the dev container, where a failed look-up costs almost nothing, the compile
went from about 3.2 s to 2.6 s; on Mehmet's PC, where one costs far more,
from 14.7 s to 2.2 s (`--times=bg`, 2026-12-23). What is left is the
compiler's own work, about 20 million small allocations. Starting the compile before the title is built gained nothing.
Once the rules are in, every page's first look takes 0.05-0.2 s, a gate 0.1-0.2 s.

Graphics quality (R100, `scripts/gfx.gd`, see godot/README.md). Measured with `--gfx=LEVEL --perf=8` on the dev
container's software renderer (llvmpipe, 1600x900, day 101), frames a second High / Medium / Low: valley 2 / 4 / 6
(19 point lights -> 8 -> 4), camp 3 / 6 / 8 (draw calls 1,407 -> 811 -> 573, the fire's cube shadow is the Medium
step), fight 3 / 4 / 5. A software renderer is what the weakest PC looks like; on a graphics card the shares are
smaller but the order is the same.

**Weaker PCs** (round 9, 2026-12-24). `--perfsweep[=FRAMES]` on a shot (`dev/perfsweep.gd`) turns one kind of thing off at a
time and prints what each saves; with `--headless` it counts only the processor's work (0.5-1.2 ms a frame everywhere,
so scripts and animations are not what a weak PC waits for). What it found, and what was done:
- A gate walked by night drew its whole floor and all its walls every frame, because a MultiMesh is culled as one. They
  are laid in patches of 10 m now (`PATCH`, `Batch.bake`'s `cell`), so rooms out of view are not drawn. It also lifts
  a limit of the renderer: a mesh takes 8 lights at most, and one floor for the whole gate lost some (the glow of your
  staff, a brazier here and there); now each patch takes the lights near it.
- The glow stayed on at Low by night (a camera's own `environment`, not a `WorldEnvironment`). Off now.
- Low's four lights could be burning in other rooms. Those out of view come last now (`Gfx._out_of_view`).
- Low and Medium draw bodies and pieces simpler sooner (`mesh_lod_threshold` 4 and 2 pixels; High 1, as before).

Software renderer, 1600x900, ms a frame before / after, one at a time (few frames each, so good to about 10%): by night at Low the Crypt
111 / 80, the Orchard 133 / 87, the Throne 143 / 83; the Crypt at Medium 143 / 105 and at High 222 / 182; the valley at Low 182 / 154, the
town 143 / 133; a fight 118 / 118 (its cost is spread evenly over floor, bodies and pieces: 134k triangles, 466 draws). A real
weak graphics chip is still unmeasured.

Rooms of many shapes (2026-12-24), software renderer, 1280x720 at High, ms a frame before / after, few frames each: the Cold Chapel 167 / 200,
the Cathedral's porch 300 / 273, the Throne's kneeling hall 375 / 375. Classic rooms draw as much as before (about 600-650 draws).

## Rules for work

- **A round is done when it plays right in the Godot client.** Check its pages and places with the smoke test, a
  click hunt and screenshots ([systems/17-saves-and-tooling.md](systems/17-saves-and-tooling.md)), in English and
  Turkish.
- **A new fight effect** needs its fx cue from the rules and its look in `arena.gd`. A new boss move needs a `BOSS_CUE`
  entry (`fx_cues.gd`).
- **A new native screen** needs its key in `L_Screens.data()` or it draws nothing, a client drawing in `screens.gd`, a
  CI smoke that reaches it, and the hunt passing on it.
- **A new `class_name`** needs `godot --headless --path godot --import`, or Godot hangs on a parse error. Wrap headless
  runs in `timeout`.
- **Scripts in `godot/scripts`** use `preload` consts, not `class_name`. `main.gd` has a colour const `OK`: use
  `Error.OK`. Avoid `match` inside draw lambdas.
- **Builds stay local** (`build/` is ignored by git). Never upload a build, attach it to a release or host it.
- **CI** runs on every push: the game tests, viewcheck, a short bot run, the smoke tests (a fight, the Tower, the Rift,
  a siege, the native screens' smokes), and two click hunts.

## Open engine work

- **Plain GDScript.** C5 did the hottest rules; most files are still in the translator's style over `J`. Rewrite the rest
  only when a round changes them anyway, each checked by the tests, viewcheck and bots and random play on fixed seeds
  (`dev/bots.gd` with `saveAt`, `dev/fuzz.gd --out`) that end in the same save as main.
- **A macOS build** (local only), if Mehmet wants one.

## Not doing (engine)

- A browser, mobile or store release.
- Any online feature.
