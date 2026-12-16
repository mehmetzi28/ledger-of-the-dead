# Ledger of the Dead: design documents

This folder is the game's design document (GDD). It says what the game is trying to be, how every system works today,
how the systems feed each other, what the balance numbers are, and what to build next. Work on the game should start
here instead of from a blank page.

| File | What it holds | Read it when |
|---|---|---|
| [01-vision.md](01-vision.md) | The pitch, the design pillars, the player fantasy, the loop at each time scale, the rules we don't break | Before deciding whether an idea belongs in the game |
| [02-systems.md](02-systems.md) | Every system as it works on `main` today: rules, key numbers, unlocks, where the code lives | Before touching a system |
| [03-connections.md](03-connections.md) | The map of what feeds what, resource flows, and the numbered list of weak or missing links (G1-G27), missing systems (G28-G39), and the 2026-12-03 connection audit with its gaps (G40-G50) | When looking for what to connect next |
| [04-balance.md](04-balance.md) | Targets, the latest bot measurements, known balance problems, tuning levers and how to measure | Before and after any tuning |
| [05-roadmap.md](05-roadmap.md) | The prioritized rounds, phases, dependency map, which systems each round touches, ride-alongs and a parking lot | When picking the next round |
| [06-idea-catalogue.md](06-idea-catalogue.md) | Every add, improve and connect idea per system, with an ID and its round (or "free") | When looking for a ride-along or a new round |
| [07-godot.md](07-godot.md) | The engine: Godot is the game from 2026-12-14 and the rules are being rewritten in GDScript; where each part lives now and after the port; how the port is checked against the JavaScript | Before any round: it says what "done" means in Godot |
| [08-art.md](08-art.md) | Art direction: the palette, the CC0 KayKit packs and who wears what, the recolour recipe, the art rounds A1-A4 | Before touching anything you can see |
| [rounds/](rounds/) | A full design spec per round, one file each (R1-R46): rules, numbers, content tables, save fields, UI, tests, bot policy, PR split, risks. R19-R30 were new systems; R32-R46 (phase 6) connect and polish what exists | When starting a round: build from its spec |

## How a round works

Mehmet's rules for this project: every round is a substantial feature or rework (small fixes ride along inside a big
round), the game is never published or deployed, and a round's PR is merged once CI is green.

1. **Pick** the highest open round in [05-roadmap.md](05-roadmap.md) whose dependencies are met. If something more
   urgent came up (a bug, a balance break), put it in the roadmap first, then pick.
2. **Plan** from the round's spec in [rounds/](rounds/) and against [02-systems.md](02-systems.md) and [03-connections.md](03-connections.md): list every system the
   round touches and every gap (G-number) it closes. A round should connect at least two systems, not add an island.
3. **Build** the rules and pages in `godot/game/`, and any place or fight effect in `godot/scripts/` (see [07-godot.md](07-godot.md), `claude.md` for the save and Turkish rules, and `docs/source-map.md` for which file holds what), with tests in `godot/tests/`. Test group numbers in the specs are working names: use the next free number when
   building, and keep `99-playthrough` last.
4. **Measure** with the balance bot (`godot --headless --path godot -s res://dev/bots.gd -- '{...}'`, both seeds 7700 and 9100, market and full) and compare
   with the targets in [04-balance.md](04-balance.md). Retune until the targets hold.
5. **Update these docs in the same PR**: the system's section in 02, any new links or closed gaps in 03, the new
   measurements in 04, and the round's status in 05 (move it to "Shipped" with the PR number).
6. **Correct the spec** where the build had to differ, so the spec stays the record of what shipped.
7. **Check it in Godot**: the smoke test and screenshots of every page and place the round touched, in English and Turkish.
8. **Open the PR**, wait for CI, merge, start the next round from a fresh `main`.

## Status

Written 2026-11-26 against `main` at `b254d15` (PRs #1 to #3 merged: Soul Tether, one soul per boss, Awakening, the
B/A/S retune, Constitution feeding the army, the tier advice refit, harder Weekly Trials that pay boss hearts, the
Eclipse title fix). A round making the hero's power scale with army strength was in progress in another thread.
