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
| Rules (every system in 02-systems) | `src/game-*.js`, run inside the build as a QuickJS program (`godot/bridge/pack.js`), unpacked once to the player's data folder; translated to `godot/game/*.gd` by `godot/port/js2gd.js` and checked (R47) | `godot/game/*.gd`, one script per file it came from, then cleaned by hand (R54); a `Rules` autoload answers the same commands the bridge does (`press`, `state`, `load_json`, `export`...), so the client above it does not change |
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
   both, or wait. (Done: R53, below.)

## What R47 found: translate first, then make it fast and clean

Porting ~11,000 lines by hand, system by system, would leave the game half in each language for months. R47 instead
wrote a translator, and the whole game runs in GDScript today:

- `godot/port/js2gd.js` (with acorn, vendored) reads `src/*.js` in the build's order and `godot/bridge/inside.js`, and
  writes `godot/game/<file>.gd`, one class per file (`L_GameData`, `L_GameFights`...): top-level names become static
  vars and static funcs, closures become lambdas (a captured variable that changes goes in a one-element box), lazy
  `&&` / `||` / `?:` stay lazy. `godot/game/page_css.gd` carries `src/style.css` and `rules_order.gd` runs the files' top
  levels in the page's order. **The generated files are not edited by hand**: fix the translator and run it again. CI
  fails if `godot/game` is stale.
- `godot/game/j.gd` (class `J`, hand-written) gives the generated code JavaScript's meaning: truthiness, `+` on
  strings, `===` across types, numbers printed as JavaScript prints them, object keys in JavaScript's order, the
  array and string methods (a stable sort with a comparator), regexes through PCRE2 with `$1` and function replacers,
  Set and Map, JSON as JavaScript writes it, `toFixed` and `toLocaleString` as the QuickJS host does, the seeded dice,
  and the same small fake browser the Node tests use (`localStorage`, `document`, `window`).
- `godot/port/host.gd` answers the bridge's line protocol from the GDScript rules, so `compare.js` checks it exactly as
  it checks the QuickJS program: `node godot/bridge/compare.js godot --headless --path godot -s res://port/host.gd`.
  Every answer is the whole state and page tree, so a difference anywhere shows.
- Two dev tools: `JS2GD_PROF=1 node godot/port/js2gd.js` times every function (then `LOTD_PROF=1` on the host prints
  the table), and `godot/port/split.gd` times a command's rules apart from its pages.
- Not modelled: exceptions (a `throw` logs and returns; `try` runs its block). The checks pass because the rules only
  throw on bad input; the in-engine round (R49) revisits this with the fuzz scripts.

**Speed (R48).** The runtime avoids GDScript's `match` (about 3 times the cost of an `if` chain), lets PCRE2 do plain
regex replacements and Godot do array searches, and the translator writes the commonest checks in place when the operand
is a plain name. The bridge's render() no longer builds the browser's HTML (state() draws for Godot), and an unchanged
page reuses its tree. A press now takes 30 to 190 ms of rules and 70 to 430 ms of state and pages on the dev container;
the rest is the HTML and CSS reading of big town pages, which R51 removes. Dev tools: `godot/port/split.gd` (rules apart
from pages), `godot/port/pagebench.gd` (one page's HTML and tree), `godot/port/bench.gd` (runtime calls).

**Inside the engine (R49).** `--rules=gd` (or `LOTD_RULES=gd`) plays with no rules process: `bridge.gd` loads
`res://game` on first use and hands each command to the same bridge code, with the same JSON both ways, so nothing above
it changes. `godot/port/fuzzdiff.js` plays random seeded presses (picked from the buttons each answer offers, from the day
26 and day 101 saves) through Node, then through the GDScript host, and compares every answer; 50 seeds of 40 presses
were identical before R49 shipped. Two things the fuzzing found: Godot reads some decimals an ulp off (`J.dec()` picks
the neighbour that writes back as the same text, for strings and for JSON), and GDScript has one null where JavaScript
has null and undefined (a key whose value is undefined is written as null in a GDScript save and left out of a
JavaScript one, so the checks compare with null-valued keys left out). The rules program stays the default until the
pages are native (R51).

**Data out (R50).** The translator takes every fixed table out of the code: an object or array literal in a file's
top-level code that holds only strings, numbers, booleans and null (and is at least 200 characters as JSON) goes to
`godot/data/<file>.json` under the name it is assigned to (`DUNGEONS`, `KITS`, `MAT`, `VALLEY_NODES`, `TOWN_PLAN`,
`TR_DICT`...; a table that is only partly fixed gives its fixed parts, named by their path, such as `SPEC.ward`). The
code reads each back with `J.data(file, name)`. 353 tables in 54 files, about 1 MB, now live as data (Turkish alone is
0.9 MB). Tables built by code or holding functions (`ITEM` is filled by a loop, kits carry their effects) stay in code
until the clean-up (R54). Until the cut-over (R53) the JSON is still generated from `src/` and CI fails if it is stale;
from R53 on, `godot/data` is the source and is edited by hand.

**Pages read natively (R51).** Reading a page's HTML into the layout tree was the biggest single cost of a press
(60 to 250 ms for a town page through the translated reader). `godot/game/page_reader.gd` is that reader (inside.js's
`view0` and `markIcons`, and a memo over `plain`) written by hand in GDScript; `godot/game/native.gd` holds other hot
functions found by profiling (the codex's page hash, which alone cost 1.5 s on the codex tab, and the title count).
The translator routes each listed function (`NATIVE` in js2gd.js) to its hand-written version and keeps the translation
beside it as `name__js`. They must give exactly what the JavaScript gives: `godot/port/viewcheck.gd` compares 160 page
trees (both saves, every tab, English and Turkish) between the two readers, and compare.js and the fuzz diff check
the whole. The JSON runtime got faster too (a save reads in 20 ms instead of 39: only the numbers that are not whole
are read again; strings with nothing to escape are written as they are).

**Tests and bots in Godot (R52).** js2gd.js also translates the test harness (`tests/game-tests.js`,
`tests/replay-log.js`), every test group in `tests/groups` and the balance bot (`tests/balance-test.js`) into
`godot/tests` (classes `LT_*`; each group's names stay its own). `godot --headless --path godot -s res://port/tests.gd
[-- filter]` runs all 785 tests on the GDScript rules; they all pass. `node godot/port/botdiff.js '{...}'` plays the
balance bot with the same options and seed in Node and in Godot (`port/bots.gd`) and requires identical results; with
`"saveAt":[days]` it also compares the bot's save on each of those days and names the first place they part. To get
there the translator learned exceptions (`throw`, `try`/`catch`/`finally`, a `return` through `finally`), the
JavaScript order of a binary expression whose right side has statements, `String(fn)`, setters
(`Object.defineProperty` with `set`), `...rest` calls of up to 16 arguments, and "was this argument passed" for a
parameter compared with `undefined` (default `J.NA`). The runtime got exact `escape`/`unescape`/URI coding, kept event
listeners and a JSON.stringify replacer. Where the JavaScript itself leaned on null against undefined, the source was
changed so both mean the same: the omen roll (`ascOmen` returns false when off), save fields checked with `in`, and
`checkTitles` (an unset worn title counted as a change, so the army was re-synced on every check; now unset and
null both do, and `soEmpower` re-syncs by itself too). The render-budget test allows 16 times its browser budget in Godot (`LOTD_PERF_K`; CI runners are slower) until R54; it prints the
times (220 to 350 ms a tab, 105 ms a battle turn).

Result: page reading about 3 times faster (the army page 260 to 85 ms), the codex and ledger tabs 0.9 to 1.0 s down
to about 0.2 s. A press on the GDScript rules still takes 150 to 350 ms in town and about 220 ms in a fight (rules
about 85 ms, state about 135 ms), against about 70 ms on the packed QuickJS rules: the 64-answer check script takes
about 28 s on GDScript and under 5 s on QuickJS. The cost is now spread over the whole translated game (every
property read and call goes through the `J` runtime), so no single native function closes the gap. The packed rules
stay the default; the speed comes with R54, which rewrites the systems into plain GDScript, starting with the ones a
press always runs (state, save, the fight's blocks, styles on a cold page).

**Before R48, speed was the open problem.** The generated code plays exactly right but about 30 times slower than Node: 0.2 to 0.6 s
of rules and 0.2 to 0.9 s of page layout per press (the pages are still HTML laid out by the CSS reader). R48 makes it
fast before R49 moves it inside the engine; until then the client keeps the JavaScript rules program.

## Rules for work from now on

- **Godot is the target.** A round is done when it plays right in the Godot client: check its pages and places with the
  Godot smoke test and screenshots (`godot/README.md`, "Test it").
- **During the port**, the JavaScript rules stay the source of truth for behaviour: a difference found by the diff tool
  is a port bug unless the JavaScript is clearly wrong, and then both are fixed in the same PR.
- **A new fight effect** needs its fx cue and its look in `arena.gd`.
- **Builds stay local.** `node godot/bridge/export.js` writes to `build/` (ignored by git), one file per platform with
  nothing beside it. Never upload a build, attach it to a release, or host it.
- **CI** checks every push: the Node tests and fuzzer, the Godot smoke tests (a fight, the Tower, the Rift, a siege, all
  pages in English and Turkish), the packed rules against Node (on Linux and on a Windows runner), and, from R47 on, that
  `godot/game` is fresh from the JavaScript and answers every check exactly as Node does.

## Not doing (engine)

- A browser or mobile release of the Godot client.
- Changing rules or balance during the port: a ported system must play exactly as the JavaScript did. Balance work
  resumes after the cut-over, with the bots ported.

## The cut-over (R53)

On 2026-12-15, with all 785 tests passing in Godot and the balance bot matching Node to the save, the GDScript became
the source:

- `godot/game` (rules and pages), `godot/tests` (tests and bot) and `godot/data` (tables) are edited by hand. Their
  first lines say which JavaScript file each came from. The translator (`js2gd.js`), the Node and QuickJS rules
  process (`godot/bridge`), the compare and fuzz diff tools, `src/`, the Node tests, `lib/`, `tools/` and `index.html`
  are gone (in git history before the cut-over PR).
- `scripts/bridge.gd` loads the rules in the engine; the commands are unchanged. A build is a plain Godot export (one
  file per platform, about 80 MB on Linux, 110 MB on Windows) with `tests/` and `dev/` left out.
- The dev scripts moved from `godot/port` to `godot/dev`: `tests.gd`, `bots.gd`, `viewcheck.gd`, `boot.gd`,
  `pagebench.gd`, `split.gd`. Save fixtures are in `godot/tests/fixtures`.
- CI runs only Godot: four smoke tests, viewcheck, a 12-day full bot run and all the tests.
- The cost: every press runs the translated code (100 to 600 ms, where the packed QuickJS rules took about 70). R54 makes
  it fast by rewriting the hottest systems into plain GDScript first. The rule for changes is now simple: change the
  GDScript, run the tests, measure with the bot.

## Speed, part A (R54)

A function profiler (`godot/dev/profile.py`: it copies `godot/`, wraps every static function of `game/*.gd` with a
timer and runs `dev/split.gd` on `dev/scripts/compare-cmds.jsonl`, 63 commands from loading the day 101 save through
town tabs, two fights, a Rift, Turkish and an export) found where a press goes. Part A rewrote the hottest parts into
plain GDScript, each checked against what it replaced:

- **Save.** `save()` wrote the whole state as JSON twice a press (once to see if anything changed, once with the new
  time). It now writes it once and puts the time into the text. `J.json_stringify` without an indent goes through
  Godot's own JSON writer (`J.json_text`: a tree in JavaScript's key order with numbers marked by their JavaScript
  text); a text with a control character in it falls back to the old writer. `snapshot()` copies the state without
  text (`J.json_clone`).
- **A fight's blocks.** `inside.gd`'s `blocks` (the buttons and text of a non-town screen) is written by hand in
  `page_reader.gd`, jumping over hidden and SVG parts in one step; `plain` (HTML to text) no longer runs the
  translated regex chain.
- **Rules.** Set bonuses (`setB`, `usetB`, `setCount`, `usetCount`) count from one look at what is worn instead of a
  filter per set per slot (they ran some 30,000 times on the script); `dayHash` does its 32-bit arithmetic in Godot
  ints.
- **Pages.** `splitTop` (CSS values) is one pass over the text; the Turkish lookup (`trText1`) tries a `TR_RX` pattern
  only on a text that has the pattern's fixed start and end.

Checks: `viewcheck.gd` also compares the fight blocks on the script's 47 fight screens and the JSON writer on the
save; the 2316 page and log texts of the saves and the script translate the same with and without the prefilter;
785 of 785 tests pass; a 30-day full bot with saves on days 10, 20 and 30 gives the same output as before. On the
script, the rules went from 6.6 s to 2.7 s and state plus pages from 9.8 s to 7.3 s (a fight press about 210 ms to
95 ms); the bot run takes about a third less time. Next for speed: first-visit styles (`styleOf`), the page reader's
own walk, minion cards and the codex.

Part B wrote `styleOf` (an element's style: the CSS rules that match it, in specificity order, then its style
attribute, read into what `page.gd` draws) by hand as `page_reader.gd`'s `style_of`; the translation stays as
`styleOf__js`. `viewcheck.gd` rebuilds every page from an empty memo with both and compares each style: 25,767
identical. A first visit to a town tab now takes about 160 to 250 ms (it was 220 to 470), and state plus pages on the
script went from 7.3 s to 5.7 s.

Part C took the rules a bot game spends most in (profiled with `profile.py res://dev/bots.gd /dev/null -- '{opts}'`)
into plain GDScript: the calendar (`seasonIx`, `seasonDay`), a day's weather (`wxOf`, kept per day, NG+ cycle and
reroll count) and a system's weather rule (`wxRule`, kept per system, day and weather and handed out as a copy), set
bonuses counted in one pass over what is worn, `scarSide`, and `masteryRungs` kept per name. A 30-day full bot with
saves and a 2-bot 30-day market run give the same output as before R54; the full bot game took 118 s before R54 and
55 s after part C.


## Native screens (phase 8, R55-)

The Godot pages so far were the web game's HTML read and laid out by `page.gd`. A native screen skips the HTML: the
page builder puts a `<lotdscreen k="...">` placeholder where the screen goes, the page reader turns it into a
`{"t":"screen"}` node, the state a press sends carries `screen` (the screen's data from `L_Screens.data()`), and
`godot/scripts/screens.gd` draws it with Godot controls: item cards with a framed 64 px icon, the name in its tier
colour, tags, the stat line (still read from the rules' HTML by the page reader), and a footer button with a drawn
coin and the price; round count badges on supplies; section tabs; two columns when the panel is at least 640 px wide.
Buttons send the same action and key as the HTML ones, so the rules do not change.

`native` (a bridge command) turns native screens on; the game sends it at start unless run with `--pages`. The dev
runners (tests, bots, viewcheck) leave it off, so the 160 page trees, the tests and the bots compare the HTML as
before. R55 part A is the Bone Market's buy and sell views; CI smoke-tests selling every trophy and buying on them.

Part B (the army) puts several screens on one page: `state.screens` holds each placed screen's data by key
(`market`, `army`, `reserve`, `charms`). `armyList` and `charmsHTML` hand their own filtered, sorted lists to
`L_Screens` (`army_place`, `charms_place`) and get a placeholder back, so the order, filters and views stay the page's.
Where a screen needs buttons the web page builds (a compact row's Front, Info, Name, Reserve and Release; a charm's
Make), it lays that HTML out with the page reader and keeps only the buttons; an open minion card keeps the web card's
working parts (charm picker, links, details, bars, buttons) under a header the screen draws.

Part C makes two builders native wherever they are used: `itemCard` (every item card in the game) and the skill rows
of `skillsHTML`. Each call registers its own screen (`it0`, `it1`... and `sk:<id>`), and the card's lines come from
the web card laid out by the page reader, without the head the screen draws. The `--smoke` page checks read the
native screens' data as well (their words for "undefined"/"NaN", their icons).

R56 part A does the same for `gateHTML` (keys `gate<i>`): the banner, rank, name and boss are drawn by the screen,
and everything else on the card (stars, curse line, blurb, meta, difficulty and enter buttons) comes from the web card.
The abbey's closed door stays the web page's.
