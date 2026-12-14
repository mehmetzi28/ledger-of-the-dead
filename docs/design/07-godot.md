# 7. The engine: Godot

From 2026-12-14 the game is a **Godot 4.8** game (Mehmet: "we are going to full godot from now on"). What you play is
the Godot client in `godot/`: an isometric field for fights, the valley and the town in 3D, its own sound and music,
and every other screen laid out in its sheet. A build is **one file per platform** (Linux, Windows) with nothing beside
it, made on your own machine with `node godot/bridge/export.js`. It is still **never published or deployed** unless
Mehmet asks.

## What lives where

| Part | Where | Notes |
|---|---|---|
| Rules (every system in 02-systems) | `src/game-*.js`, run inside the build | One source of truth. The build carries them as a QuickJS program (`godot/bridge/pack.js`), unpacked once to the player's data folder and started by the client. Every press is the web page's own `ACTIONS[a](k)`, so the Godot game and the rules' tests play by the same code. |
| Pages (town tabs, raising, events, doors, the fall, sieges, the Codex) | `src/ui-*.js` (HTML) and `src/style.css` | The bridge reads each page and the stylesheet and sends a layout tree; `godot/scripts/page.gd` draws it (grids, rows, framed windows, colours, icons, glyphs, folds). A new or changed page is written there, as before, and shows in Godot with no Godot work. |
| Places and fights | `godot/scripts/` (`arena.gd`, `world.gd`, `figure.gd`, `model.gd`) | The isometric field, the valley map and the town plan in 3D, fighters built in code, from the same tables as the page (`VALLEY_NODES`, `TOWN_PLAN`, `MAT`, fx cues). |
| Look | `godot/scripts/gothic.gd`, the page's own CSS colours | Dark gothic, worn stone and parchment, Cinzel and EB Garamond; all textures drawn from noise in code. |
| Sound and music | `godot/scripts/sound.gd` | Synthesized from the numbers in `src/scenes.js`. |
| Saves | `user://` in Godot (JSON and the save code) | The same save format as before (`normalizeSave` / `applyLoaded`), so save codes move between builds and the dev page. |
| Turkish | `src/tr.js` | The bridge translates every text piece through the same tables; the client's own words go through them too. |

## Rules for work from now on

- **Godot is the target.** A round is done when it plays right in the Godot client: check its pages and places with the
  Godot smoke test and screenshots (`godot/README.md`, "Test it"). The browser page (`index.html`) stays as the rules'
  harness for the Node tests, the fuzzer, the bug hunt and the balance bots, but it is no longer what players get; its
  phone layout checks (`tools/mobile-check.js`) are optional.
- **Rules stay in `src/game-*.js`.** Never copy a rule into GDScript: the client asks the rules. A rule change needs no
  Godot change unless it adds a place or a fight effect.
- **A new screen is a page first.** Write it in `src/ui-*.js` with the stylesheet's existing classes (`win`, grids, item
  cards, chips); Godot lays it out. Give it a Godot scene only when it needs space, motion or 3D that a page can't give
  (fights, the valley, the town, a future army hall).
- **A new fight effect** needs its `BOSS_CUE` / fx cue as before, and its look in `arena.gd`.
- **Builds stay local.** `export.js` writes to `build/` (ignored by git). Never upload a build, attach it to a release,
  or host it.
- **CI** checks every push: the Node tests and fuzzer, the Godot smoke tests (a fight, the Tower, the Rift, a siege, all
  pages in English and Turkish), the packed rules against Node (`compare.js`, on Linux and on a Windows runner).

## Not doing (engine)

- Rewriting the rules in GDScript: about 11,000 lines, with the tests and bots, for no change the player sees. Asked of
  Mehmet on 2026-12-14; the recommended answer (keep them in JS inside Godot) is what this file describes.
- A browser or mobile release of the Godot client.
