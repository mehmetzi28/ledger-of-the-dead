# Ledger of the Dead: design documents

This folder is the game's design document (GDD). It says what the game is trying to be, how every system works today,
how the systems feed each other, what the balance numbers are, how the engine and the art work, and what to build next.
Work on the game starts here.

Each page holds what is true **now** and what is **open**. Finished audits, old measurements and the diary of past
rounds live in [history/](history/), so the pages stay short enough to read before every round.

## The pages

| File | What it holds | Read it when |
|---|---|---|
| [01-vision.md](01-vision.md) | The pitch, the design pillars, the player fantasy, the loop at each time scale, the rules we don't break | Before deciding whether an idea belongs in the game |
| [02-systems.md](02-systems.md) and [systems/](systems/) | Every system as it works on `main` today, one file per area: rules, key numbers, unlocks, where the code lives; also the client (16) and the tools (17) | Before touching a system |
| [03-connections.md](03-connections.md) | What feeds what, resource flows, the links to keep, the open gaps (G10, G50) and a one-line table of the 53 closed ones | When looking for what to connect next |
| [04-balance.md](04-balance.md) | Targets, the latest bot measurements, lessons, open balance problems (B-numbers), levers and how to run the Godot bot | Before and after any tuning |
| [05-roadmap.md](05-roadmap.md) | Where the game is, the next rounds in priority order, the phases and their PRs, ride-alongs, the frozen parking lot, what we never do | When picking the next round |
| [06-idea-catalogue.md](06-idea-catalogue.md) | Every add, improve and connect idea per system, with its round or "free" | When looking for a ride-along |
| [07-godot.md](07-godot.md) | The engine: the rules side and the client, where each thing is drawn, speed, rules for engine work | Before any round: it says what "done" means in Godot |
| [08-art.md](08-art.md) | Art direction: palette, the CC0 packs (KayKit and Quaternius) and who wears what, the recolour recipe, art rounds A1-A5, A3b and Q1, open art work | Before touching anything you can see |
| [21-showing.md](21-showing.md) | The draft trailer and store page: how the scripted film and the film of play are made, what they may use | Before filming or showing anything |
| [rounds/](rounds/) | The design spec of each round R1-R46 as built: rules, numbers, content, save fields, UI, tests, bot policy | When a round touches a system one of them built |
| [history/](history/) | The full roadmap R0-R99, the port diary, the connection audits, every balance measurement to R41, and the single systems page as it was on 2026-12-14 | When you need to know why something is the way it is |

Outside this folder: [docs/source-map.md](../source-map.md) (which file holds what), [docs/tuning.md](../tuning.md)
(difficulty constants and their history), [claude.md](../../claude.md) (the short rules for working in the code), and
[godot/README.md](../../godot/README.md) (running, testing and building).

## Mehmet's rules for this project

- **Never publish or deploy the game**: no hosting, no release, no uploaded build. Builds stay on your own machine.
- **Every round is substantial**: a feature or a rework, not a tweak. Small fixes ride along inside a big round.
- **Merge on green**: open the PR, wait for CI, merge it yourself, and start the next round at once from a fresh `main`.
- **No new systems for now** (2026-12-03): connect and polish what exists. The parking lot in 05 waits for his go.
- **Balance only with the bots**, and the big passes after the rounds that change the numbers.
- **Art** (2026-12-22): every model is our own, made in Blender with more detail; no new packs. Never another game's look.
- **Roadmap** (2026-12-22): art redo, polish, quality of life and bug hunts only; nothing new is added.

## How a round works

1. **Pick** the top round in [05-roadmap.md](05-roadmap.md) whose needs are met. If something more urgent came up
   (a bug, a balance break, something Mehmet asked for), add it to the roadmap first, then pick.
2. **Plan** against [systems/](systems/) and [03-connections.md](03-connections.md): list every system the round touches
   and every gap or balance problem it closes. A rules round should connect at least two systems, not add an island.
3. **Build** the rules and pages in `godot/game/`, what you see in `godot/scripts/` ([07-godot.md](07-godot.md)), with
   tests in `godot/tests/`. Follow `claude.md` for saves, Turkish and random rolls.
4. **Measure** rules changes with the bot (both seeds, market and full) and compare with [04-balance.md](04-balance.md).
5. **Check it in Godot**: the tests, the smoke tests, a click hunt, and screenshots of every page and place the round
   touched, in English and Turkish ([systems/17-saves-and-tooling.md](systems/17-saves-and-tooling.md)).
6. **Update the docs in the same PR**: the system's file in [systems/](systems/), any closed or new gap in 03, new
   measurements in 04, the round in 05 (move it to the phases table with its PR), and 07 or 08 if the engine or the art
   changed. Move anything that is now only history into [history/](history/) instead of letting a page grow.
7. **Open the PR**, wait for CI, merge, and start the next round.

## Status

Rewritten 2026-12-16 after the art overhaul (Q1, PR #182). All 46 design rounds, the port to Godot (R47-R54), native
screens (R55-R64), the look-and-feel rounds (R65-R99) and the art and sound rounds (A1-A5, A3b, Q1, A6) are merged. What is next is
in [05-roadmap.md](05-roadmap.md).
