# 7. The engine: Godot

From 2026-12-14 the game is a **Godot 4.8** game (Mehmet: "we are going to full godot from now on"). What you play is
the Godot client in `godot/`: an isometric field for fights, the valley and the town in 3D, its own sound and music,
and every other screen laid out in its sheet. A build is **one file per platform** (Linux, Windows) with nothing beside
it, made on your own machine with `node godot/bridge/export.js`. It is still **never published or deployed** unless
Mehmet asks.

## The decision

Mehmet chose (2026-12-14, on the question "keep the rules in JavaScript inside the build, or rewrite them in
GDScript?") to **rewrite the rules in GDScript**. The end state is a Godot project with no JavaScript in it: rules, data,
pages, Turkish, saves, tests and balance bots all in Godot. Until the port is complete, the build keeps running the
JavaScript rules (as below), so the game stays playable at every step.

## Where things live today, and where they go

| Part | Today | After the port |
|---|---|---|
| Rules (every system in 02-systems) | `src/game-*.js`, run inside the build as a QuickJS program (`godot/bridge/pack.js`), unpacked once to the player's data folder | `godot/rules/*.gd`, one script per system, the same names as the `game-*.js` files they replace; a `Rules` autoload answers the same commands the bridge does (`press`, `state`, `load_json`, `export`...), so the client above it does not change |
| Data tables (`DUNGEONS`, `ITEM`, kits, `MAT`, `VALLEY_NODES`, `TOWN_PLAN`...) | `src/game-data.js` and the other `game-*.js` | `godot/data/*.json`, dumped once from the JavaScript by a tool and owned by Godot from then on |
| Pages (town tabs, raising, events, doors, the fall, sieges, the Codex) | `src/ui-*.js` (HTML) and `src/style.css`, read by the bridge into a layout tree that `godot/scripts/page.gd` draws | GDScript page builders that write the same layout tree directly (`page.gd` already draws it), so the look stays |
| Places and fights | `godot/scripts/` (`arena.gd`, `world.gd`, `figure.gd`, `model.gd`) | unchanged |
| Look, sound and music | `godot/scripts/gothic.gd`, `sound.gd` (numbers from `src/scenes.js`) | unchanged |
| Saves | `user://` (JSON and the save code), the JavaScript save format | the same format, so every old save and save code still loads (`normalizeSave` / `applyLoaded` ported first) |
| Turkish | `src/tr.js`, applied by the bridge | `godot/data/tr.json` and a GDScript `tr()` with the same `TR_DICT` / `TR_RX` behaviour |
| Tests and bots | Node: 785 tests, the fuzzer, the balance bots | GDScript test groups run headless by Godot, the fuzzer and the bots as Godot command-line modes |

## How the port is done: the JavaScript is the oracle

A port that "looks right" is not enough: the game has ~11,000 dense lines of rules and their balance was measured by
bots. So every stage is checked against the JavaScript rules:

1. **Same dice.** Both sides use the same seeded generator (the bridge's `seed` command: an LCG in place of
   `Math.random`), so a seeded game plays the same in both.
2. **Same state.** A diff tool plays one seeded command script through the JavaScript rules and through the GDScript
   rules and compares the whole save (`S`) after every press, plus the log lines and fx cues. The first difference is
   reported with its press and its path in the save. Scripts: the `compare.js` script, the fixture saves (day 26 and day
   101), and fuzz scripts (random presses, many seeds).
3. **Function by function.** While a system is being ported, a dev-only bridge command calls one JavaScript function with
   given arguments so its GDScript twin can be checked on thousands of inputs before the whole system is wired in.
4. **A system counts as ported** when the diff tool shows no difference over all scripts and 50 fuzz seeds with that
   system on, and its Node tests have GDScript twins that pass.
5. **The cut-over** happens once every system is ported: the build stops carrying QuickJS, `godot/bridge` and the rules
   program are removed, and `src/` stays in git history only. Until then, no new feature work: rule changes land in
   both, or wait.

## Rules for work from now on

- **Godot is the target.** A round is done when it plays right in the Godot client: check its pages and places with the
  Godot smoke test and screenshots (`godot/README.md`, "Test it").
- **During the port**, the JavaScript rules stay the source of truth for behaviour: a difference found by the diff tool
  is a port bug unless the JavaScript is clearly wrong, and then both are fixed in the same PR.
- **A new fight effect** needs its fx cue and its look in `arena.gd`.
- **Builds stay local.** `node godot/bridge/export.js` writes to `build/` (ignored by git), one file per platform with
  nothing beside it. Never upload a build, attach it to a release, or host it.
- **CI** checks every push: the Node tests and fuzzer, the Godot smoke tests (a fight, the Tower, the Rift, a siege, all
  pages in English and Turkish), the packed rules against Node (on Linux and on a Windows runner), and, from R47 on, the
  diff tool for every system ported so far.

## Not doing (engine)

- A browser or mobile release of the Godot client.
- Changing rules or balance during the port: a ported system must play exactly as the JavaScript did. Balance work
  resumes after the cut-over, with the bots ported.
