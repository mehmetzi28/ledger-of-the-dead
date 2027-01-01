# Saves and tooling

## Saves

- The game keeps one save as JSON in Godot's user folder (`user://lotd-save.json`, `main._autosave`, `scripts/saves.gd`), written on
  coming home and half a second after the last press in town (`_save_soon`; at once before the next press, the title or
  quitting). A run is not saved: Continue goes back to the town before it. An Ironman fall is the exception:
  it is written on the defeat page (`L_GameModes.fallKept`), so quitting there does not undo it. Settings (language, volumes, fight speed, interface size, full screen, fighters' look, names)
  live beside it in `user://settings.json`.
- **A crash never costs the game** (C1). `saves.gd` writes each save beside the old one (`.new`), reads it back and swaps
  it in by renaming, so a whole save is on disk at every moment. Beside it stay the save before (`lotd-save.prev.json`) and
  the first save of each of the last three days (`lotd-save.day1..3.json`). Continue opens the main save, or the newest good copy when it is
  damaged or the rules turn it down, and says so; the damaged file is kept as `lotd-save.damaged.json`. A save that
  cannot be written (a full disk) leaves the last one standing and is reported once. Settings are written the same way.
- A game replaced by another (a new game, a loaded save or code, a new cycle) is put aside as `lotd-save.kept-*.json` and
  listed under *Bring a save*: five at most, and the one with the fewest days goes first, never the newest.
- What the rules remember outside a save (the play log, challenge codes played, Codex pages read, view choices) is
  `user://lotd-notes.json` (`bridge.gd` `NOTES`, C6): read before the rules start, written with each save and on quitting; test runs
  neither read nor write it. *Export play log* writes `ledger-play-log-dayN.json` to the Documents folder and shows it.
- **Report a problem** (Options, `scripts/report.gd`): one `ledger-report-DATE.zip` in Documents with the player's note, version, machine,
  frame rate, the save, the open game, settings, play log, the last three game logs and a picture taken before Options opened. Nothing is sent. The Windows
  user's name and the PC's are taken out of the notes and logs, and the user's folder out of the rest.
- The game's log is `user://logs` (the last five runs), written line by line (`run/flush_stdout_on_print`), with every press of a page or a fight in it. A
  release export reports no script errors at all: only a debug export (`--export-debug`) puts them in the log.
- The version is `config/version` in `project.godot`, raised for each build; the title and Options show it.
- **Options, Saves** (`main._opt_saves`) has the player's three slots (`lotd-save.slot1..3.json`: Save here, Load, Delete)
  and the first save of each of the last three days, each of which can be opened again; whatever overwrites, loads or
  deletes asks once more. It works in town and on the title screen, not in a fight; an Ironman game saves to no slot.
  *Bring a save* lists the slots too. The game a load replaces is put aside like any other.
- A save carries its run's number (`S.gid`, given with the run's first save by `L_Inside.save_text`). Going back within a
  run keeps the daily saves up to that day, and of one run only the furthest and the newest are kept aside, so loading a
  slot again and again never pushes another game out.
- **Copy the save code** (Options, Saves) gives a code anyone can paste back in.
- Every load goes through `normalizeSave` (repairs, migrations, markup stripped from pasted codes), so the old browser
  version's codes and files still load. The title screen's *Bring a save* takes a code, a file, or (while developing)
  the bot's day 26 and day 101 saves.
- **Gear left behind** (`S.behind`, R117): a list of `{id}`, `{id, ro}` (lines already rolled) or `{rb: [depth, hash]}` (a Riftborn piece,
  built again from its seed). `L_GameRuns.behind_fix` drops what the game does not know; an old save gets an empty list. What it is for:
  [05](05-loot-and-gear.md).
- **The night's gifts** (R119): `S.pack` holds at most one of each gate's supply, `S.night.god` is the god who went down or "", and the walk's text also keeps
  `god`, `prayed`, `asked`, `fell`, `risen` and `theirs`. Missing ones read as none; in a half-walked night from before, every finished room counts as fought out.
- With a save on disk, *Start a new game* needs two presses (the first reads "Press again: your saved run is
  put aside"), and the test runs (`--smoke`, `--shot`, `--hunt`, `--listen`) never write `user://lotd-save.json` (R103).

## Running and testing (from the repository root)

```
godot --path godot                                        # play
godot --headless --path godot --import                    # once, and after adding a png, glTF or class_name
godot --headless --path godot -- --smoke                  # load day 26, fight a room, check the field, go home
godot --headless --path godot -s res://dev/tests.gd [-- filter]    # the 904 game tests (about 3 minutes); a script error in one fails it (dev/crashes.gd)
godot --headless --path godot -s res://dev/bots.gd -- '{"bots":2,"days":30,"modes":["market"]}'   # balance bot
godot --headless --path godot --resolution 1366x768 -s res://dev/textcheck.gd -- [--lang=tr] [--scale=1.3]   # every text: on the type scale, bright enough, whole, not "thin" (a wrapping text under three letters wide); every symbol with words under the pointer ("sign")
godot --headless --path godot -s res://dev/viewcheck.gd            # the page reader on every town page and fight screen
godot --headless --path godot -- --hunt=150 --seed=1 --save=res://tests/fixtures/saves/day101.json   # click hunt
```

- **Smoke** (`--smoke`, options `--gate`, `--do=a:k;a:k`, `--tab`, `--save`, `--lang`): fails on a save that will not
  load, a missing sound, a fight that shows a different number of fighters than the rules, a fallen fighter still
  standing, a fight that never ends, a fighter that overlapping blows leave off its plate or turned (`_place_check`), or a
  boss that hides its guard (`_layout_check`). CI runs a list of them (`.github/workflows/tests.yml`).
- **Click hunt** (`--hunt=N --seed=S`): random presses on whatever the client drew; fails on broken words (`HUNT BAD`)
  and reports any page wider than its panel (`HUNT WIDE`). CI runs three hunts of 150 presses and one of 120 from a fresh game.
- **Screenshots** (need a display; in the container use `xvfb-run -a -s "-screen 0 1600x900x24"` and
  `--rendering-driver opengl3`): `-- --shot=PATH --save=... --at=menu|enter|battle|raise|town|end` with `--gate=N`,
  `--tab=KEY`, `--do=...`, `--scroll=PX`, `--options`, `--inspect=N`, `--actcard=N`, `--tray=ma|cmd|pot`, `--log_open`, `--wx=KIND[,SEASON]`, `--hour=N`,
  `--fxdemo=S`, `--then=...` (presses after the shot point), `--walk=NODE,T` on the valley map, `--perf=SEC` (frame cost: draw calls, lights, meshes; with `--perfoff=...` and `--perfdump`).
- **A fresh game** (R105): `--save=new` starts a new game instead of loading a file, for the smoke test, a hunt or a
  shot of the first hour (`--at=town --save=new --do=gintro:on;alloc:constitution;enter:0;...`). CI smokes it (the
  welcome, then the first fight's guide card ringing the Soul Siphon tile) and hunts it in Turkish.
- **Gallery** (`-s res://dev/gallery.gd -- --out=PNG`): every creature body in a row, for art review.
- **Speed tools** in `godot/dev/`: `boot.gd`, `pagebench.gd`, `split.gd`, and `profile.py` (a per-function profile).
- **Balance bot**: modes `market` and `full`, seeds 7700 and 9100; options in [docs/tuning.md](../../tuning.md) and the
  method in [04-balance.md](../04-balance.md).

## Building

`godot/export_presets.cfg` has local Linux and Windows presets; a build is one file with the rules, tables, fonts and
art inside. Builds are for local play only: the game is never published (see the project rules in the
[README](../README.md)).

```
mkdir -p build/linux build/windows
godot --headless --path godot --export-release Linux ../build/linux/ledger-of-the-dead.x86_64
godot --headless --path godot --export-release Windows ../build/windows/ledger-of-the-dead.exe
```
