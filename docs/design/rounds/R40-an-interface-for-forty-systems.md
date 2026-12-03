# R40. An interface for forty systems

**Phase** 6 (connect and polish; no new systems). **Closes** G49. **Size** XL, two PRs.
**Pillars served**: 3 (read the fight and the game), and every pillar indirectly: a system nobody finds is a system that
doesn't exist.

## 1. The problem

The interface grew one panel per round. R18 paced the tips, linked panels to the Codex and fixed phones, but the shape
is still the shape of a ten-system game:

- The **Town tab is a list** of buildings and services. R5's spec promised a town map, and R18 noted that "the town map
  from the spec does not exist".
- Services live where their round put them: the Board pieces on the Town tab, apprentices in the Library card, the Pit,
  the crypt, the Workshop bench inside the Codex module (`wsHTML` in `ui-codex.js`), the charm bench, the Heartforge,
  brewing, the garden on the Embalmery card.
- The Codex has a page per system but no structure by player question ("how do I get stronger", "where do bodies come
  from").
- Names drift between rounds (Reserve, bench, Yard trainees; Heartforge, Forge tab; War table, War Room, expeditions).
- `ui-codex.js` holds non-Codex UI. The UI modules are split by history, not by screen.

## 2. Navigation

Group the game into five homes, each a tab with sub-tabs:

| Home | Holds |
|---|---|
| **The Valley** | the map (R19), gates list, Tower, Rift, Trials, abbey, sites, villages |
| **The Army** | army, Reserve, shaping (R35), Story (R35), the Flesh Pit, charms, Workshop, garden |
| **The Necropolis** | a **town map** (buildings as places on a drawn plan, each opening its card), the Board (R32), market, black market, the Pit, the crypt, Library (apprentices, research), Temple |
| **The Hero** | stats, skills, runes, gear, Heartforge, brewing, scars, phylactery and form, the Purse (R33) |
| **The Ledger** | story, pages, the Memorial, titles and collection, Records, History, Why did I lose, the Codex |

The dawn planner (R32) opens over whichever home is current.

## 3. The town map

The Necropolis home shows the town as a drawn plan (canvas, the palette, no outside art): each of the eleven buildings
as a place, its level shown by size, damaged buildings smoking (sieges), the Pit and the crypt entrance. Tap a place to
open its card (today's cards, unchanged). On phones the plan becomes a scrollable strip.

## 4. The Codex by question

Keep every page, and add a front page of eight questions with paths through the pages: *How do I get stronger? Where do
bodies come from? What do I spend this on? (each currency) Why did I lose? What happens tonight? What should I do next?
How does my army grow? What are the endings?*

## 5. One vocabulary

A glossary table (`TERMS`) of each game noun with its one English name and its one Turkish name. A test checks that UI
strings use the glossary terms (no "bench" where the noun is Reserve). Rename in place where needed; old saves are
unaffected (ids don't change).

## 6. Code shape

UI modules by home: `ui-valley.js`, `ui-army.js`, `ui-town.js`, `ui-hero.js`, `ui-ledger.js` (moving code out of
`ui-codex.js`, `ui-panels.js` and the others), with the build order updated. No behavior change, so tests and bots are
the check.

## 7. The recurring bug hunt

Make the Dec 3 hunt (PR #65) a tool: `tools/hunt.js` runs the real-browser random-click fuzzer on two bot saves (day 26,
day 101) at 1280 and 390 px, the leftover-English and "undefined/NaN" scan in both languages, and writes a report. Run it
at the end of every round from now on (documented in claude.md).

## 8. Tests

`ui-shape`: every old tab's panel is reachable from a home; the town map opens every building card; Codex question paths
link to existing pages; the glossary test; mobile-check (R18's tool) passes at 360 px for every home.

## 9. Bot and balance

No rule change. Bots must match R39's numbers exactly.

## 10. PR split

- **PR A**: the five homes, moving panels, the code split, the glossary.
- **PR B**: the town map, the Codex by question, the hunt tool.
