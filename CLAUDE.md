Ledger of the Dead: a necromancer RPG made in Godot 4.8. Since the cut-over (R53, 2026-12-15) everything is GDScript in `godot/`; the old HTML/JS game is in git history only.

## Mehmet's rules (Dec 26, 2026)
Where an older page in `docs/` disagrees, this section wins.
- Work in big rounds, start the next one without waiting for Mehmet, and merge your own PRs once CI is green. The balance pass comes after a whole set of rounds, not after each.
- Testing comes once, when all the work of a round or build is done: all the work, then one test of everything, then the fixes, then only what the fixes touched is tested again. No test runs between parts; write new tests along with the work and run them at the end (Dec 31).
- PC first: a single Windows .exe, all Godot and GDScript.
- Screens: simple, visual, little to read; rebuild a bad one rather than trim it. No enemy names or health numbers on the fight screen.
- Art: our own Blender models only, no asset packs, one original gothic style with Darkest Dungeon as the mood. Reaper and Will are purple, Hexer and Intelligence blue.
- Music: keep the present tracks; none made by us, no Suno. Trailer: Nolan-like, scripted scenes are fine, no dripping water.
- Nights carry the campaign: the boss, the next gate, the story. At every gate a day run comes first, then its night opens the next gate (Dec 31). Classic runs are short daily trips for supplies and levels. Keep the Rift, hell gates, Tower, Trials, Pit and every other system; old saves must still open.
- Every activity gives something that matters to the army or the nights, not only gold or XP (Path of Exile is the reference). Few, strong minions.

## Where the game stands (Dec 26, 2026)
- Done: phase 11, nights at all seven gates, the story, the trailer, the first hours and the credits (up to PR #334).
- Next: Mehmet and friends play the .exe; fix what they find first. Make late fights no harder until people have played.
- Never tried: a real weak PC, a real controller.
- On Mehmet's PC: the test .exe is in `Desktop\lotd-wintest`, Windows is in Turkish, and the local branch `depth-effects` holds an unpushed "Depth effects" commit: leave it alone. `vault/` is an Obsidian vault made from the game: never overwrite its "My notes" or `.obsidian`.

## Where things are
- `godot/game/`: the rules and pages, one class per former JS file (`game_player.gd` = `L_GamePlayer`, `ui_town.gd` = `L_UiTown`...), still in the translation's style over the runtime `j.gd` (class `J`: JavaScript values and methods). Which file holds what: [docs/source-map.md](docs/source-map.md).
- `godot/data/`: the fixed tables as JSON, read with `J.data()`. `godot/scripts/`: the client (field, pages, sound, bridge). `godot/tests/`: the tests, the balance bot and save fixtures. `godot/dev/`: the test, bot and speed runners.
- How it all fits: [godot/README.md](godot/README.md) and [docs/design/07-godot.md](docs/design/07-godot.md).
- `docs/design/`: vision, systems, how they connect, balance targets and the roadmap. Start each round there, and update what you touched in the same PR (the system file in systems/, 03 gaps, 04 measurements, 05 roadmap, 07 engine, 08 art; see docs/design/README.md).
- Difficulty constants, the balance bot and past measurements: [docs/tuning.md](docs/tuning.md). Current targets and numbers: `docs/design/04-balance.md`.

## Run and test
- `godot --headless --path godot --import` once, and after adding a `class_name` (a GDScript parse error makes Godot hang: wrap runs in `timeout`).
- Play: `godot --path godot`. Smoke test: `godot --headless --path godot -- --smoke` (options in godot/README.md).
- Tests (run once, when all the work is done): `python3 godot/dev/tests_par.py [filter]` runs all the tests, one Godot per core (about 1.5 minutes on 4 cores; `GODOT=` names the binary, `J=n` the number at once; a filter word runs only matching ones). One core: `godot --headless --path godot -s res://dev/tests.gd [-- filter] [--shard=k/n]`. Keep the suite lean: add a test for new behaviour, a save change or a fixed bug, in its system's file.
- Balance bot: `godot --headless --path godot -s res://dev/bots.gd -- '{"bots":2,"days":30,"modes":["market"]}'` (options in docs/tuning.md). It is slow (about 35x Node; a full 100-day bot takes ~5 minutes): run big ones in the background and write the output to a file, or use `python3 godot/dev/bots_par.py OUT OPTS SEED N` to run one bot per core and get a pooled summary (`LOTD_GSRC=1` adds a gold-by-function trace per bot).
- Rules fuzz (bug hunts): `godot --headless --path godot -s res://dev/fuzz.gd -- --save=PATH --n=3000 [--lang=tr] [--ngp=K]` presses at random on the rules, checking the tests' invariants and that a save reads back unchanged (godot/README.md).
- Page reader check: `godot --headless --path godot -s res://dev/viewcheck.gd`. CI runs the smoke tests, click hunts, viewcheck, a bot run and the tests as five jobs side by side, each running one Godot per core (`godot/dev/par.sh` runs a list of smoke/hunt runs at once, each with its own user:// folder).
- Builds (local only, never uploaded): `godot --headless --path godot --export-release Linux ../build/linux/ledger-of-the-dead.x86_64` (and `Windows`).

- Preload blocks: a rules file that names another rules class (`J`, `L_...`) has a const for it at the top. After naming a new one, run `python3 godot/dev/preloads.py`; CI checks it (why: "Load times" in docs/design/07-godot.md).

## Rules
- The code in `godot/game` keeps JavaScript's semantics through `J` until a rewrite (R54, C5) turns a system into plain typed GDScript. In that style, `undefined` and `null` are both `null`: never write logic that tells them apart.
- Saves: the client keeps `user://lotd-save.json`, written only through `scripts/saves.gd` (never in place, so a crash cannot empty it); codes and old browser save files must keep loading. Every load goes through `normalizeSave` and `applyLoaded`. Save-fix functions run while `S` is null, so they must not read the live save.
- New damage sources must pass a damage type to `hurtFoe`/`hurtAlly`. A new boss move needs a `BOSS_CUE` entry (`fx_cues.gd`).
- A new page goes in `HOMES` and `HOME_PANEL`; a new building needs a `TOWN_PLAN` spot. Words in the glossary `TERMS` must not appear in player text.
- Turkish: every new UI string needs a `TR_DICT` entry (`godot/data/tr.json`, numbers as `#`); text containing names uses a `TR_RX` pattern.
- Any new random roll must be skipped when its feature is off, or it reshuffles the fixed-seed bots.
- Look: dark, worn and textured, not cartoonish; no italic fonts. Blue and purple are only for Rare and Epic items, except mana (blue) and the two colours under Mehmet's rules. Models are built by `godot/dev/blender/make.py` into `godot/art/own/`; never copy another game's look. Art direction: [docs/design/08-art.md](docs/design/08-art.md).
- Line endings are LF everywhere.
- Keep the output clean: the editor shows no GDScript warnings (only `incompatible_ternary` is off, for the rules' JavaScript-style values) and the smoke test ends with no errors or warnings. A control or body kept off the tree for later must be freed in `main.gd` `_free_kept` at exit, and anything thrown away must be freed; a lambda that holds its own box (`f[0] = func(): f[0]...`) must let go of it after use. To list the warnings without the editor, run it with `--lsp-port` and read the language server's diagnostics.
- Never publish or deploy the game.
