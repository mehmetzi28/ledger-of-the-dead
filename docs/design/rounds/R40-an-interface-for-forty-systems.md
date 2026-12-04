# R40. An interface for forty systems

**Phase** 6 (connect and polish; no new systems). **Closes** G49. **Size** XL, two PRs.
**Pillars served**: 3 (read the fight and the game), and every pillar indirectly: a system nobody finds is a system that
doesn't exist.
**Depends on**: R32 (the Board and the dawn page are placed here), R33 (the Purse), R35 (the Story and Shaping views)
and R38 (*The road ahead*). It runs late on purpose, so it lays out what the other rounds built.

## 1. The problem, measured in the code

### 1.1 The tabs today

`townHTML` (`ui-screens.js:7`) draws **nine top tabs** (Gates, Hell Tower, Gear, Market, Army, Town, Skills, Collection,
Ledger) plus a settings button. Two of them have their own sub-tabs:

| Tab | Holds (the functions it calls) |
|---|---|
| Gates | sub-tabs from `gateSubs()`: the gates (open), Valley (`valleyHTML`), War table (`raidHTML`), Rift (`riftHTML`), Trials (`trialHTML`) |
| Hell Tower | `towerHTML` |
| Gear | `scarsHTML`, `loadoutHTML`, `bagHTML` (scars live on the Gear tab) |
| Market | `marketHTML` (shop, trophies, salts, bag, commissions, black market) |
| Army | `armyTabHTML` (army, Reserve, bonds, the Flesh Pit, charms...) |
| Town | `buildHTML`: every building's card, including the Library (apprentices, study), the crypt, the Pit, the Workshop, the Embalmery (the garden), the Temple, the Yard |
| Skills | `skillsHTML` and `researchHTML` (research sits under Skills) |
| Collection | `titlesHTML` |
| Ledger | sub-tabs from `LEDGER`: Lore, Codex, Bestiary, History, Records, Memorial, How I play, How to play |

The rail beside them always shows `goalsHTML`, `questHTML` (orders), `statusHTML`, `equipHTML` and `bountyHTML`.

### 1.2 What is wrong with it

- **The Town tab is a list.** R5's spec promised a town map, and R18 noted that "the town map from the spec does not
  exist". By day 60, `buildHTML` is the longest page in the game after the bag.
- **Services live where their round put them.** The Workshop bench is drawn inside the Codex module (`wsHTML` in
  `ui-codex.js`), research sits under Skills, scars under Gear, the garden on the Embalmery card, commissions in the
  Market, and the Pit and the crypt in the building list.
- **The Codex has a page per system but no structure by player question** ("how do I get stronger?").
- **Names drift between rounds.** "bench" appears 57 times in the code where the noun is the Reserve. "War table" (27)
  and "War Room" (14) name the same place.
- **The UI modules are split by history, not by screen.** `ui-panels.js` (931 lines), `ui-codex.js` (829) and
  `ui-screens.js` (679) each hold parts of every screen.
- **Size.** `tools/perf.js` shows the Gear tab at 415 KB of HTML and 7.3 ms, the bestiary at 276 KB, and the Collection
  at 166 KB and 7.8 ms. These are the pages to page or fold.

## 2. Five homes

The game becomes **five homes**, each a top tab with its own sub-tabs. The number keys 1-5 pick a home, and Shift+1-9
picks a sub-tab.

| Home | Sub-tabs (in order) | From today |
|---|---|---|
| **The Valley** | Gates · Map · Tower · Rift · Trials · Abbey · War table | Gates tab and its sub-tabs; Hell Tower tab |
| **The Army** | Army · Reserve · Shaping (R35) · Story (R35) · Flesh Pit · Charms · Workshop · Garden | Army tab; Workshop and garden out of Town; the Workshop out of `ui-codex.js` |
| **The Necropolis** | Town map · Board (R32) · Market · Black market · Pit · Crypt · Library · Temple | Town tab, Market tab; the Pit, the crypt and the Library as places |
| **The Hero** | Stats · Skills · Runes · Gear · Heartforge · Brewing · Scars · Form · Purse (R33) | Skills tab, Gear tab; research moves to the Library |
| **The Ledger** | Story · Pages · Memorial · Collection · Records · History · Why I lost · Codex · How to play | Ledger tab; Collection tab; Lore becomes *Story*; *How I play* folds into Records |

**The rail** becomes: goals, the Board (R32, today's contracts only), status and equipment. The dawn planner (R32) opens
over whichever home is current.

Every panel that exists today gets exactly one home. The test in section 8 walks a list of all of them, and each must
be reachable in at most two clicks from any home.

## 3. The town map

### 3.1 What it shows

The Necropolis home opens on a **drawn plan of the town**. It is a canvas drawn in the game's palette, with no outside
art, in the same style as R19's valley map. It shows:

- the **twelve buildings** (`BUILD`: Crypt, Forge, Ossuary, Altar, Charnel Yard, Library, Embalmery, Bell Tower,
  Apothecary, War table, Temple, Bone Workshop) and the **market square** as places, laid out on fixed coordinates (`TOWN_PLAN`), each drawn as a small shape whose
  size grows with its level (an outline at level 0 to show where it would stand);
- the **Pit** as a ring and the **crypt entrance** as a stair, each opening its card;
- damage: a building that lost its perk in last night's siege (`r.burnt`) smokes until dawn, and an unpaid building
  (`S.unpaid`) is drawn grey;
- people: apprentices at the Library, the ally (R36) at the gate, the Reserve in the Yard (dots, at most 12).

```
                N gate
    ┌────────────┴────────────┐
    │ Bell Tower ▲   Temple ✝ │
    │ War table ⚑    Altar ◇  │
    │ Yard ▣  Market ◎  Pit ○ │
    │ Library ▤     Forge ⚒   │
    │ Apothecary ⚗  Crypt ↧   │
    │ Embalmery ▥ Ossuary ☗   │
    │       Workshop ⚙        │
    └────────────┬────────────┘
              river gate
```

### 3.2 How it works

- Tap or click a place to open its **card**, the same card `buildHTML` draws today, in a side panel (a sheet from the
  bottom on phones).
- Keyboard: Tab moves through the places in reading order, and Enter opens one. Every place has an `aria-label` with its
  name, level and state ("Crypt, level 2, a raid due tomorrow").
- **Phones** (under 600 px): the plan becomes a horizontally scrolling strip of places in the same order, with the cards
  below.
- A **list view** toggle keeps today's list for players who prefer it (remembered in `VIEW`).
- Badges on places: something to do (a ready commission at the market, a ripe garden, the Pit's bout open, a contract
  due).

## 4. The Codex by question

Every page stays. A **front page** of eight questions gets a path through the pages for each:

| Question | Path (pages, in order) |
|---|---|
| *How do I get stronger?* | Levels and stats → Skills and runes → Gear, sets and the Heartforge → The army's growth → Research |
| *Where do bodies come from?* | Raising → Corpse conditions → The Embalmery → The garden → Villages → The map's sites → The Pit's bodies |
| *What do I spend this on?* | The Purse (R33) → one section per currency |
| *Why did I lose?* | Why I lost (R15) → Boss kits → Foe kits → The tether → Shattering |
| *What happens tonight?* | The dawn (R32) → Raids → Sieges → The crypt → Expeditions |
| *What should I do next?* | The road ahead (R38) → The Board → Goals |
| *How does my army grow?* | Roles → Evolution and marks → Traits and compounds → Bloodlines → A minion's story |
| *What are the endings?* | The abbey → The endings → New Game+ and ascension |

Each path is data (`CX_PATHS`), and each step is a link to an existing page anchor. A test checks every link.

## 5. One vocabulary

### 5.1 `TERMS`

A glossary table in `game-data.js`: `TERMS = {id: {en, tr, wrong:[...]}}`, one row per game noun. A first cut, from the
audit:

| id | English | Wrong forms in UI strings today |
|---|---|---|
| reserve | the Reserve | bench, benched, on the bench |
| wartable | the War table | War Room |
| heartforge | the Heartforge | Forge tab |
| yard | the Charnel Yard | Yard (alone is fine after the first mention) |
| contract | a contract | (new, R32) |
| purse | the Purse | (new, R33) |
| shaping | Shaping | (new, R35) |
| essence | Soul Essence | essence (alone) |

### 5.2 The glossary test

A test scans every user-visible string (the `t:`, `d:`, `name:`, `desc:` fields, Codex text and tips) for each row's
`wrong` forms and fails on any hit outside a code comment. Renames happen in place. Ids never change, so old saves are
unaffected. `tr.js` uses the row's `tr` for each term, so Turkish stays consistent too.

## 6. Code shape

### 6.1 Modules by home

| New file | Takes from |
|---|---|
| `ui-valley.js` | the Gates part of `ui-screens.js`, `ui-map.js`, `towerHTML`, `riftHTML`, `trialHTML` (from `ui-rival-trials.js`), `raidHTML` |
| `ui-army.js` | `armyTabHTML` and its helpers from `ui-panels.js`; `wsHTML` from `ui-codex.js`; the charm bench; the garden card |
| `ui-town.js` | `buildHTML` and the building cards from `ui-panels.js`; `marketHTML`; the Board and the dawn page (R32); the town map |
| `ui-hero.js` | `skillsHTML`, `bagHTML`, `loadoutHTML`, `scarsHTML`, the Heartforge, brewing, forms, the Purse (R33) |
| `ui-ledger.js` | `codexHTML` and the Codex pages (from `ui-codex.js`), `loreHTML`, `memorialHTML`, `recordsHTML`, `histHTML`, `titlesHTML` |

`ui-screens.js` keeps the battle, raise, defeat and siege screens and the home shell. `ui-panels.js` keeps the rail.
The build order in `tools/build.js` is updated, and `build.js --check` fails on a function defined twice.

### 6.2 The heavy pages

| Page | Today (perf.js) | Change | Target |
|---|---|---|---|
| Gear (bag) | 415 KB, 7.3 ms | the bag pages at 40 items, with a filter that remembers its setting | under 150 KB, 4 ms |
| Bestiary | 276 KB, 3.8 ms | entries fold to one line until opened | under 120 KB |
| Collection | 166 KB, 7.8 ms | titles grouped by category, closed categories show counts only | under 80 KB, 4 ms |

No behavior change. The tests and the bots are the check.

## 7. The recurring bug hunt

The Dec 3 hunt (PR #65) becomes a tool, `tools/hunt.js`:

1. It builds `index.html` and loads two bot saves from `tests/fixtures/saves/` (day 26 and day 101, made by the bot with
   `"saveAt":[26,101]`).
2. It runs the real-browser random-click fuzzer (Playwright, the pre-installed Chromium) for N clicks (default 2,000) on
   each save at **1280 px and 390 px**, in **English and Turkish**.
3. After each click, it scans the page for "undefined", "NaN", "[object", leftover English in Turkish mode (words not in
   `tr.js`'s allow list), and console errors.
4. It writes `hunt-report.md`: each finding with the click path that led to it and a screenshot at 1x.

`claude.md` gets a line: run `node tools/hunt.js` at the end of every round, and fix or list what it finds in the PR.

## 8. Tests (`tests/groups/98-ui-shape.js`)

1. Every old tab's panel is reachable from a home in at most two clicks (a list of today's panel functions, each mapped
   to its home and sub-tab).
2. The town map opens every building card, the Pit and the crypt, by click and by keyboard.
3. Every `CX_PATHS` link points at an existing Codex anchor.
4. The glossary test (5.2).
5. `tools/mobile-check.js` (R18) passes at 360 px for every home and sub-tab.
6. The heavy pages are under their targets on the test's rich state (6.2).
7. The number keys: 1-5 pick homes, and Shift+digits pick sub-tabs.

## 9. Bot and balance

No rule change. The bots must match R39's numbers **exactly**: same seeds, same results. Any difference is a bug in the
move.

## 10. Acceptance

- [ ] Five top tabs, and every panel in at most two clicks.
- [ ] The town map on desktop and as a strip on phones.
- [ ] No "bench" or "War Room" in any user-visible string.
- [ ] `ui-codex.js` holds only the Codex.
- [ ] `tools/hunt.js` runs and its report is in the PR.

## 11. PR split

- **PR A**: the five homes, moving panels, the code split, the glossary and its test, the heavy pages.
- **PR B**: the town map, the Codex by question, the hunt tool and its fixture saves.

## As built, PR A

- **Five homes** (`HOMES`, `HOME_PANEL`, `tabGo` in ui-screens.js) as section 2, with these differences: the Valley has
  no Abbey page (the abbey is a gate on the Gates page); the Army has no Reserve, Shaping or Story pages of its own (the
  Reserve sits beside the army as before, and Shaping and a minion's story are on the minion card); the Board stays in the
  rail; the Hero has no Stats, Runes or Form pages (stats are the rail's Status, runes sit under each skill, the form
  under the phylactery in the Status panel); the Ledger has no Pages or Why I lost pages (the torn pages are in the
  Story, the death ledger in Records). Every page id is a `ui.tab` value, so old links land; `play` opens Records,
  `ledger` the Ledger's last page. Keys 1-5 and Shift+1-9.
- **Moved panels**: the Flesh Pit out of the building list, the Workshop bench, the garden, apprentices and research,
  the Temple's Pantheon, brewing, the Heartforge and the black market to their own pages; each old card keeps a link.
- **Code split**: `ui-valley.js`, `ui-army.js`, `ui-town.js`, `ui-hero.js`, `ui-ledger.js` take their homes' panels;
  `ui-codex.js` holds only the Codex; `tools/build.js` fails on a function defined twice.
- **Glossary** (`TERMS`): "bench" and "War Room" are gone from player text (the War Room building is the War table), and
  the pages are named as pages. The Turkish follows ("sayfa", "Savaş masası", "Nekropol").
- **Heavy pages** (richState in `tools/perf.js`): the bestiary 281 to 107 KB (one gate open at a time), the Collection
  171 to 63 KB and 11 to 3 ms (one family open under All), the Gear page 422 to 247 KB. Its target was not met at 40 a
  page (184-206 KB for the bag alone), so the bag pages at **30** with a slot filter, and the stat glyphs became a
  sprite (a card's glyph paths were a third of it). The item icons can't share a sprite: their materials and ranks are
  styled through their parents.
- Tests: `tests/groups/98-ui-shape.js` (5: homes and two clicks, closed pages and old links, keys, the glossary, heavy
  pages); `tools/mobile-check.js` walks every page at 360 px. 1205 in all. The bots match R39 exactly (4 bots, seed 7700: the same report line for line).

## As built, PR B

- **The town plan** (`TOWN_PLAN`, `townPlanHTML`, `tpBadge`, `tpLabel` in ui-town.js): the Buildings page draws the
  twelve buildings, the market square, the Pit's ring and the crypt stair on the section 3.1 layout, each building's own
  painted outline (`VB_SHAPE`) sized by its level, an outline at level 0; smoke for the building the siege burnt, grey for
  unpaid upkeep; dots for apprentices, the Reserve and the ally; a gold dot for something to do (you can build, a ripe
  body in the garden, a ready commission, the Pit's bout, a crypt raid tonight or tomorrow). Each place is
  `role="button"` with a label ("Crypt, level 2, a raid comes tomorrow"); Enter or Space on any such drawn button runs
  it (ui-input.js). The card sits beside the plan (not a side sheet). Under 600 px the village strip stands in for the
  plan, and "Show the buildings as a strip" keeps the strip everywhere (`VIEW.tmap`, remembered). Not built: closed
  buildings are not drawn (no spoilers), and the plan is SVG, not a canvas, so it can carry the buttons.
- **The Codex by question** (`CX_PATHS`, `cxAskHTML`, `cxPathStrip` in ui-codex.js): "Questions" is the Codex's first
  page and its front page; eight questions, each a path of 3 to 7 existing pages with what to read on each. A page on the
  path you follow shows "2 of 7" and a link to the next. The paths point at pages, not anchors inside them; R41's
  playtest can say which need finer steps. Codex search skips the questions page.
- **The bug hunt** (`tools/hunt.js`): builds, loads `tests/fixtures/saves/day26.json` and `day101.json` (the full bot's
  saves, `"saveAt"` in `run-balance.js`), presses random buttons (never the ones that wipe, swap or download the save,
  nor the language switch) at 1280 and 390 px in English and Turkish, and reports "undefined", "NaN", "[object", console
  errors and English left in Turkish mode (a common English word once names and capitalised phrases are taken out),
  each once with the ten presses before it and a screenshot. `--clicks`, `--saves`, `--widths`, `--langs`, `--shots no`.
- **What the first hunts found**: one bug, the Board's apprentice line read "1 undefined" for R34's crypt, Pit and
  expedition tasks (fixed, with a test), and its link went to the old Town tab. No console errors and no NaN. The rest
  was Turkish: the secret masters' hints, order cries, reforge and vault lines, the bestiary's study line and others
  were added; R39's Turkish patterns never matched (they expected the final period, which the lookup strips) and PR A's
  new keys with a colon didn't either (fixed); PR A's "sayfasi" forms broke vowel harmony (now "sayfası", "sayfasında").
  What is still English in Turkish mode is listed in the PR; most are built sentences (event outcomes, gate lore lines,
  title rewards, the Pit's turn log).
- Tests: 98-ui-shape gains the town plan (every place by click and by Enter, damage and upkeep marks, the strip and list
  views), the Codex by question (every step a real page, the strip, bad steps ignored) and the hunt's Board fix; 1208 in
  all. `tools/mobile-check.js` passes at 360 px.
