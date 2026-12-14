Ledger of the Dead: a necromancer RPG played in Godot, with its rules and pages written in HTML/CSS/JS (`src/`).

## Where things are
- `src/`: the game source. Which file holds what, and the full tool and style notes: [docs/source-map.md](docs/source-map.md).
- `index.html`: the shipped game, built from `src/` and committed. Never edit it by hand.
- `godot/`: **the game** (Godot 4.8, since 2026-12-14). It runs the built game's own rules through `godot/bridge/` and lays out the pages from `src/ui-*.js` and `style.css`; see [godot/README.md](godot/README.md) and [docs/design/07-godot.md](docs/design/07-godot.md). Its rules are being ported to GDScript (phase 7, R47-R54): during the port `src/game-*.js` stays the reference, and no rules change in one without the other. Builds: `node godot/bridge/export.js` (local only, never uploaded).
- `docs/design/`: vision, systems, how they connect, balance targets and the roadmap. Start each round there, and update the sections you touched (02 systems, 03 gaps, 04 measurements, 05 roadmap status) in the same PR.
- Difficulty constants, the balance bot and past measurements: [docs/tuning.md](docs/tuning.md). Current targets and numbers: `docs/design/04-balance.md`.

## Build and run
- Edit `src/`, then `node tools/build.js`. `node tools/build.js --check` fails if `index.html` is out of date.
- Game logic goes in `game-*.js`; UI and icons in `scenes.js` and the files after it. The build joins files in template order, so a top-level statement never spans two files, and a function defined twice fails the build.
- Play locally with `node tools/serve.js` (http://localhost:5173). It rebuilds when a src file changes. Use port 5174 for a play-test with separate saves and 5175 for throwaway checks (a second tab on a port in use stops that game saving). Browsers block localStorage on `data:` pages, so test saves through the server.

## Tests (run after every change)
- `node tests/run-tests.js` checks the build, lints `src/`, then runs every test group (`tests/groups/`, one file per system; small checks of one feature share a test through `steps`) and a 30-day bot playthrough in Node. Add a word (e.g. `market`) to run only matching tests. CI runs this plus the fuzzer on every push.
- Keep the suite lean: add a test for new behaviour, a save change or a fixed bug, in its system's file; not for wording or translations.
- Lint rule: never put a `//` comment in the middle of a one-line statement. Use `/* */` or put it at the end of the line.
- `node tests/fuzz.js`: random clicks with rule checks. Run after big changes, and don't rebuild while it runs.
- `node tools/hunt.js`: the bug hunt in a real browser. Run it at the end of every round and fix or list its findings in the PR.
- `node tools/mobile-check.js`: 360 px layout and tab-switch timing. Run after layout changes.
- `node tests/run-balance.js '{"seed":9100}'`: the balance bots. Each system has a `*_ON` switch so the bots can measure without it. Details in [docs/tuning.md](docs/tuning.md).

## Rules
- Saves use localStorage key `ledger-of-the-dead-v1`. Keep loading backward compatible: every load goes through `normalizeSave` and `applyLoaded`. Save-fix functions run while `S` is null, so they must not read the live save.
- New damage sources must pass a damage type to `hurtFoe`/`hurtAlly`. A new boss move needs a `BOSS_CUE` entry (`fx-cues.js`).
- A new page goes in `HOMES` and `HOME_PANEL`; a new building needs a `TOWN_PLAN` spot. Words in the glossary `TERMS` must not appear in player text.
- Turkish: every new UI string needs a `TR_DICT` entry in `src/tr.js` (numbers as `#`); text containing names uses a `TR_RX` pattern.
- Look: dark, worn and textured, not cartoonish; no italic fonts. Blue and purple are only for Rare and Epic items, except mana, which is blue.
- Libraries only as vendored files in `lib/` (PixiJS 8 for the battle stage). No CDNs except Google Fonts. The game and tests must work without the library.
- Line endings are LF everywhere.
- Never publish or deploy the game.
