# R32. One dawn, one board: the day planner and the contract board

**Phase** 6 (connect and polish; no new systems). **Closes** G42. **Size** L, shipped as one PR (#70, 2026-12-03).
**Pillars served**: 4 (choices with a cost, made in one place), 3 (read the day like a fight).
**Depends on**: nothing in Phase 6. R34 and R36 post their events through the dawn page this round builds.

## 1. The problem, measured in the code

Five "do X, get Y" systems each have their own screen, data, rhythm and random source:

| Board | Code | State | Rhythm | Random source | Pays |
|---|---|---|---|---|---|
| Daily orders (R5) | `ORDERS`, `makeOrders`, `orderEv` in `game-dread.js` | `S.orders = {day, list, pick, n, done, bg?}` | 3 at dawn, take 1, lapse at dawn | `ordHash` (no `Math.random`) | `QUEST_XP` of a level, plus one of: stat point (Hunt only), `ORD_DUST`x(gate+3) dust, +`CLEAN_RAISE`% raise, Yard x2, dread -`DREAD_TITHE` (5), a Tower trophy, half a bounty's gold, plunder gold and dread +`DREAD_PLUNDER` (8) |
| Bounties | `BOUNTIES`, `makeBounties` in `game-phases-town.js` | `S.bounty = {day, list:[{id, n, base, rw, claimed}]}` | banks up to `BOUNTY_N` (3), one new a dawn, never expire | `Math.random` | gold, salt, dust or gear (`BOUNTY_RW`), x(1 + `BOUNTY_GATE` x gate) |
| Commissions (R4) | `makeComm`, `commFill` in `game-brew.js` | `S.comm = {week, list:[{k:'tro'|'hf'|'min', ...}]}` | `COMM_N` (3) a week | `Math.random` | gold (`commPay`, x`godCommK`), dust, dread -`DREAD_COMM` (3) |
| Village favors (R20) | `vilFav`, `favDone` in `game-villages.js` | `S.vil[v].fav = {w, k, done}` | 1 a week per village | `dayHash` | +`VIL_FAV` (10) standing x`wxFav`, the village's thanks |
| Apprentice tasks (R24) | `APPR_TASKS`, `apprSet`, `apprDo` in `game-appr.js` | `S.appr[i].task = {k, di?, kind?}` | stands until changed, runs each dawn | `Math.random` | farm shares, study, garden, walls, Tower |

Two orders exist only to point at another board: *Tribute* ("fill a commission", completed by `orderEv('comm')`) and
*Old debt* ("claim a bounty", completed by `orderEv('bounty')`). *Plunder* is posted only at Terror and pays on the spot.

Each lives in a different place on screen. Orders are a rail panel (`questHTML` → `ordersHTML`), bounties are another rail
panel (`bountyHTML`), commissions are on the Market tab, favors are on each village's card on the Valley map, and
apprentice tasks are in the Library card. On top of that, `closeDay0` calls about twenty dawn functions, and many of
them `notify()` a line of their own: raids (`raidDayLine`), the map, the roads, the villages, corruption, apprentices, the
garden, the weather, the Pit (`pitDawn`), research, the crypt (`crLine`), bonds, the Yard, the Embalmery, upkeep, dread,
faith, the gods, the omen, then `siegeTick` and `rivalTick` with their own warnings. A busy day-60 dawn can show
about 8-14 notices in the toast stack (an estimate from those calls; PR B counts it on the day-101 bot save). They vanish as the player clicks, and nothing collects them.

The weekly rhythms are scattered too. The black market opens every 7th day (`BM_DAY`). The tournament runs on day 23
of each 25 (`TOUR_DAY`). Festivals fall on day 13 of each season (`FEST_DAY`). Sieges come every 7-10 days and are warned
the dawn before (`siegeWarned`, earlier with the Bell Tower). Crypt raids come every 5-8 days (`CR_GAP`). The rival's
challenge is warned the dawn before (`rivalWarned`), Trials reset weekly (`trialWeek`), and commissions and favors expire
at the week's end. None of this is shown in one place, so the player can't plan a week.

## 2. The contract board

### 2.1 One list, five sources

The **Board** is one panel. On wide screens it replaces the orders and bounty panels on the rail. It also sits on the
Town tab (the Necropolis home after R40). The commissions block leaves the Market tab, and the Market keeps a one-line
link to the Board. Every contract has the same shape:

```
{ id, src, k, ask, n, got, pay, due, done, claimed, bonus? }
  src  : 'ledger' | 'town' | 'market' | 'vil:mill' | 'vil:grey' | 'vil:aldric' | 'inq'
  k    : the old kind key (hunt, kills, tro, den...)
  ask  : the parameters the old record carried (g, role, slot, st...)
  due  : the last day it can be done (Infinity for bounties)
```

| Source | Old system | Posts | Pick rule | Deadline | Completion hook (unchanged) |
|---|---|---|---|---|---|
| **The Ledger** | orders | 3 a dawn (`makeOrders`) | take at most 1 a day | that dawn | `orderEv` |
| **The town** | bounties | 1 a dawn, up to 3 banked | all at once | none | `bountyDone` / `claimBounty` |
| **The market** | commissions | 3 a week | all at once | the week's last day | `commCan` / `commFill` |
| **Each village** | favors | 1 a week per village | all at once | the week's last day | `favDone` (called by its systems) |
| **The Inquisition** | new source, siege data | 1-2 at a siege warning | all at once | the siege night | siege end (`siegeWon`) |

The data and pay of the four old sources stay the same. This round changes where they are shown and the shape they are
stored in, and nothing else.

### 2.2 The two pointer orders become bonuses

*Tribute* and *Old debt* leave the order pool (`makeOrders`). In their place, when today's Ledger draw would have picked
one of them, the Board marks a **bonus** on one open commission or bounty: "Today's order pays this one again". The bonus
pays what the order paid: dread -5 for a commission, half its gold again for a bounty. It needs no pick, so the player
still takes one Ledger order that day. The draw keeps its `ordHash` slot, so the other two orders are the same ones the
old code would have drawn.

### 2.3 Plunder

At Terror, *Plunder* shows as a Ledger contract in red, with the dread cost on the line ("+8 dread"). Taking it pays at
once, as today, and uses up the day's Ledger pick.

### 2.4 The Inquisition's contracts (the one new source)

When a siege is warned (`siegeTick` sets `g.warned`), the Inquisition posts **one** contract, or **two** from tier 3
(`siegeTier()>=3`). Each reads data the siege already keeps:

| Contract | Ask | Check at siege end | Pay |
|---|---|---|---|
| *Hold the line* | hold the siege with the hero never below 50% HP | `r.hpLow` (new: lowest HP fraction this siege) | dread -4 |
| *Not one stone* | lose no building's perk tonight (tier 4: guard the right one) | `r.burnt` empty | the next siege work costs 25% less |
| *The road you chose* | hold on the North road | `S.run.road==='north'` and won | +25% siege gold again |
| *Leave none standing* | no foe flees (raid foes that run, tier 2+) | count of fled foes = 0 | a Relic Bearer banner (R14 stash item) |

The pick comes from `dayHash(g.next, tier)`, so a save always posts the same contracts. If the siege is lost, they lapse.
The Purge posts no contract.

### 2.5 Filters and lines

The Board has three filters: *Today* (Ledger and Inquisition), *This week* (commissions and favors) and *Open*
(bounties). A count shows on each. Every line reads:

```
[source icon] Ask text                                   progress   due     pays
 Ledger       Clear the Ashen Barrow or a deeper gate     -          today   +1 stat point, 22% of a level
 Market       6 striker parts from the Flooded Crypt      4/6        Sun     3,180 gold, 10 dust, dread -3   ◆ bonus
 Miller's     Clear the Wolf Den                          -          Sun     +10 standing, 2 grain-salt
 Inquisition  Not one stone (tonight)                     -          tonight next siege work -25%
```

The "pays" column names every currency the contract touches and the system it feeds ("+10 standing, Miller's Ford").
Contracts that can be done right now (`commCan`, `bountyDone`) sort first, with a gold border.

### 2.6 Overlaps

When one run can serve two contracts, the Board marks both with the same small link mark. For example, a commission's
trophies drop in the gate a favor sends you to, or a Hunt order's gate is today's cursed gate with a *cursed* bounty
open. The check uses data the contracts already hold: the gate index and the trophy role per gate (`DUNGEONS[g].mobs`).

### 2.7 Apprentices on the Board

Apprentice tasks stay in the Library. The Board shows one line, "Apprentices: 2 farming, 1 studying (set at dawn)", with a
link. From R24's ordination on, an ordained apprentice may take a **town** contract as their task (`task:{k:'bounty',
i}`). It counts their kills, raises and rooms toward that bounty (`bountyVal` reads `T_()` counters, so the apprentice's
dawn adds to the same counters through `tally`). It pays at 75%, and the apprentice gains loyalty +2.

## 3. The dawn page

### 3.1 What it collects

`closeDay0` gets a collector. Every `notify()` made between `S.day++` and the end of `rivalTick()` is pushed to
`DAWN.list = [{sys, m, c, act?}]` as well as the toast stack. Each item gets a `sys` key from a small map of the
function that sent it: `raid`, `map`, `road`, `vil`, `corr`, `appr`, `garden`, `wx`, `pit`, `rs`, `crypt`, `bond`,
`yard`, `emb`, `upkeep`, `dread`, `faith`, `god`, `omen`, `siege`, `rival`. When the player is in town, the toasts for a
dawn are folded into one: "Day 61: 11 reports. Open the dawn". Players who turn the dawn page off keep today's toasts.

### 3.2 The page

`dawnHTML()` opens over the current tab once per dawn (and from the day bar at any time that day). It has three parts:

```
┌ Day 61 · Autumn, day 5 · Rain ───────────────────────────────────────────┐
│ WHAT HAPPENED                                                            │
│  ⚔ Raids: 2 of 3 held · 1,840 gold · 3 bodies                    [open] │
│  ☗ Crypt: grave robbers repelled in the Narrow stair             [watch] │
│  ✎ Apprentices: Ilse farmed the Ashen Barrow (+2 bodies)          [open] │
│  ❦ Garden: the Ash Revenant is ripe (2 plots)                     [open] │
│  ☠ Nemesis: Cinder Jack grew to level +3                           [open] │
│  ☂ Rain today: fire -10%, menders +5%                                   │
│ WHAT'S DUE                                                               │
│  ⚑ Siege tonight · tier 3 · Witchfinder General                [plan]   │
│  ◆ 2 Inquisition contracts · 3 Ledger orders · 1 bounty ready  [Board]  │
│  ⚖ Black market open today                                     [go]     │
│ THE DAY (3 watches)                                                      │
│  1 [ Ashen Barrow ▾ ]   2 [ Town: Board ▾ ]   3 [ hold for the siege ▾ ] │
└──────────────────────────────────────────────────────────────────────────┘
```

- **What happened**: one line for each `sys`, with the first sentence of its notices and a count when there is more than
  one. *Open* goes to its panel (`ui.goto`), and *watch* opens the crypt replay.
- **What's due**: what the player can act on today. It shows the siege tonight (tier, boss, and the road pick from
  `siegeRoadPick`), the rival's challenge (`rivalWarned`), contracts by source, a crypt raid that is due (once
  `S.crypt.next - S.day <= 1`), the black market (`bmOpen`), a tournament round (`tourOpp`), and a festival.
- **The day**: three watch slots, filled from a picker that offers the day's sensible actions. The picker lists gates the
  hero can enter, sites on the map within reach, villages, the Pit bout, study, the Board, and holding a watch for the
  siege. A plan is **only a reminder**: it shows on the day bar ("next: Ashen Barrow") and adds a button on the Gates tab.
  Watches are spent exactly as today. The bot ignores plans.

### 3.3 Dawn page settings

Settings → Interface gets "Dawn page: open each dawn / button only / off". The default is to open it, from day 5 (the
town opens on day 5; before that a dawn has two lines at most). The tips that announce a system's first dawn report
(R18's one-a-day limit) are shown inside the page as a "New:" line, not as a separate tip.

## 4. The week strip

A strip of seven cells sits under the day bar and on the dawn page. Each cell shows the day number, the season colour
and up to three icons:

| Icon | Shown when | Source |
|---|---|---|
| Siege | warned, or scheduled (after the first siege, `sg().next` is known; shown as "~" until warned) | `sg().next`, `siegeWarned` |
| Rival | challenge warned | `rv().next`, `rivalWarned` |
| Black market | always (fixed rhythm) | `S.day % BM_DAY` |
| Tournament | always once the Pit's ladder reaches its 4th step (`TOUR_RANK`) | `TOUR_DAY` cycle |
| Festival | always with the weather on | `FEST_DAY` per season |
| Trial reset | always | `trialWeek` boundary |
| Contracts expire | commissions or favors still open | the week's last day |
| Crypt raid | only when the Bell Tower is at 2+ (it hears them coming), otherwise hidden | `S.crypt.next` |
| Forecast | tomorrow's weather, if R25 forecasts it | `forecastLine` data |

The strip only shows what the game already knows. Hidden schedules stay hidden. That rule is tested.

## 5. Connections this round adds

| From | To | Rule |
|---|---|---|
| Sieges | Board | the Inquisition's contracts (2.4) give a siege a goal besides surviving it |
| Board | dread | contract pay states dread changes; Plunder shows its cost before it is taken |
| Board | apprentices | an ordained apprentice works a bounty (2.7) |
| Board | villages | favors on the same list as commissions; overlaps marked (2.6) |
| Dawn page | every dawn system | one collector, one page; the audit's "dawn reads them" edge becomes one shared reader |

## 6. Code plan

| File | Change |
|---|---|
| `src/game-board.js` (new, after `game-villages.js` in the build order) | `BOARD_SRC`, `boardList()` (gathers the contracts from the four old states plus `S.board.inq`), `boardBonus()`, `inqPost()`, `inqCheck(r, won)`, `boardFix(g)` |
| `game-dread.js` | `makeOrders` keeps its hash slots but turns `tribute`/`debt` into a bonus mark (`O.bonus = {src, i}`); `ordersHTML` is removed (the Board draws orders) |
| `game-phases-town.js` | `bountyHTML` is removed from the rail; `siegeTick` calls `inqPost()` on the warning |
| `game-siege2.js` / `siegeWon` | calls `inqCheck(r, true)`; `r.hpLow` and `r.fled` are tracked in the siege run |
| `game-player.js` / `closeDay0` | opens `DAWN={day, list:[]}` before the first dawn call, closes it after `rivalTick`; `notify` pushes there while it is open |
| `ui-panels.js` (`ui-town.js` after R40) | `boardHTML()`, `dawnHTML()`, `weekHTML()`; ACTIONS `board`, `bfilter`, `dawn`, `plan` |
| `ui-input.js` / `render` | the rail list: `[goalsHTML(), boardRailHTML(), statusHTML(), equipHTML()]` |
| `tests/balance-test.js` | the bot reads `boardList()` for its order, bounty, commission and favor picks (the same choices as before) |

**The save stays as it is.** `S.orders`, `S.bounty`, `S.comm` and `S.vil[v].fav` stay where they are. The Board is a
**view** over them, plus one new key. That means no conversion and no risk to old saves, and the bot's numbers can't move
because of storage. The spec's earlier idea of merging them into `S.board` is dropped. The only new state:

```
S.board = { inq: [{k, t, due, done}] | absent, seen: day }   // Inquisition contracts; the last dawn page opened
S.plan  = { day, w: [a, b, c] } | absent                     // the day's watch reminders (strings: 'g:3', 'site:gy2', 'town', 'pit', ...)
```

`boardFix` drops unknown kinds and contracts past their deadline. `S.plan` is dropped when `plan.day !== S.day`.

## 7. UI, Turkish, Codex

- Strings: about 70 new (the dawn page's headings, the Inquisition's four contracts, the filters, the week strip's
  icons and labels, the settings line). The contract texts are the old ones.
- Codex: a new page *The Board* (the five sources, deadlines, bonuses, overlaps) and *The dawn* (what it collects, the
  week strip's rule that only known events show). The *Daily orders*, *Bounties* and *Commissions* pages fold into
  The Board as sections. Their anchors stay so old links still work.
- Tips: `orders`, `bounty` and `comm` merge into one tip, `board`, shown on day 5. A new `dawn` tip is shown the first
  time the page opens.
- Phones: the Board is one column with the filters as a segmented control, and the week strip scrolls sideways (R18's
  360 px check).

## 8. Tests (`tests/groups/98-board.js`)

1. `boardList()` returns every open order, bounty, commission and favor, and its pay matches `ORDERS[k].pay`,
   `bountyReward`, `commPay` and the favor's thanks.
2. The pointer orders never appear. Over 200 seeded days, the bonus appears exactly on the days `makeOrders` would have
   drawn *Tribute* or *Old debt*, and pays once.
3. The other two orders on such a day match the old draw (a frozen copy of the old `makeOrders` is used as the oracle).
4. Plunder at Terror shows its dread cost, and taking it uses the day's pick.
5. A siege warning posts 1 contract (2 at tier 3+). Each pays in its condition, never outside it, and lapses on a loss.
   The Purge posts none.
6. The dawn collector holds every `notify` of `closeDay0`. Each line maps to a `sys`. A dawn with no reports shows "A
   quiet dawn".
7. The week strip never shows a hidden schedule: a crypt raid without the Bell Tower at 2, or a siege before it is known.
8. An apprentice on a bounty task moves that bounty's counter and is paid at 75%.
9. Save round trip with `S.board` and `S.plan`. An old save without them loads with no changes.
10. Fuzz: the random-click fuzzer covers the Board's filters and the dawn picker.

## 9. Bot and balance

The bot reads the Board but makes the same choices. Its order pick, bounty claims, commission fills and favor runs keep
their old priority. The Inquisition contracts are new pay: the full bot takes *Hold the line* and *The road you chose*
when its siege odds are above 85%. Measure:

- market and full gate clears, Tower and sieges: **identical within noise** (±1 point) to R31's numbers on both seeds.
- Inquisition contracts per bot and their fill rate (target 40-60%: a real ask, not a free reward). Dread at day 100
  moves at most 3 points.
- Off switch: `"off":["inq"]` removes the Inquisition source.

## 10. Acceptance

- [ ] The rail has one Board panel in place of two, and the Market tab has no commission block.
- [ ] A dawn with ten reports shows one toast and one page.
- [ ] The week strip on day 40 of the reference bot save shows the black market, the siege (once warned), the
  tournament and the festival, and nothing it shouldn't.
- [ ] Bots match R31 within noise. `98-board` passes, and every other group passes unchanged.

## 11. Risks

- **The dawn page becomes one more screen to click through.** It opens once, closes with any key, and can be set to
  button only. Fewer toasts are the point.
- **Plans feel binding.** They are reminders. The planner says so, and no rule reads them.
- **The Inquisition's contracts make sieges easier.** Their pay is small (dread, a discount, a banner), and the bot
  measures it.

## 12. PR split

- **PR A**: the Board (`game-board.js`, bonuses, the Inquisition's contracts, the rail change, the bot reading it,
  `98-board` 1-5, 8-9).
- **PR B**: the dawn page, the collector, the week strip, the plans, settings, tests 6-7 and 10.

## Appendix: the connection count script

Run from `src/` after each Phase 6 round and paste the table into 03-connections.md 3.5. It counts a module as "read by"
another when that module names at least two of its top-level identifiers, so a single shared call (the Pit's one `stand()`
call into the villages) does not count. That is on purpose: one call is a hook, not a connection.

```python
import re,glob,collections
files=glob.glob('game-*.js'); src={f:open(f).read() for f in files}
decl={f:{n for n in re.findall(r'^(?:const|let|var|function)\s+([A-Za-z_$][\w$]*)',src[f],re.M) if len(n)>3} for f in files}
ins=collections.defaultdict(set)
for a in files:
    for b in files:
        if a!=b and sum(bool(re.search(r'\b'+re.escape(n)+r'\b',src[a])) for n in decl[b])>=2: ins[b].add(a)
for f in sorted(files,key=lambda f:len(ins[f])): print(f,len(ins[f]),sorted(x[5:-3] for x in ins[f]))
```

Baseline (2026-12-03, main at #67): lines 0; lost 1 (runs); pit 1 (player); crypt 1 (player); workshop 2; exp 2; appr 2;
nemesis 2; garden 3; rival-arc 3. The Phase 6 target: every game module except `game-playlog` and `game-modes` read by 3+.

### The pair count (added with R42-R46)

The same script, per pair of player systems: a pair is at zero when neither module names any of the other's top-level
identifiers. Baseline: 335 of 465 pairs at zero among the 31 systems below.

```python
import re,glob,itertools
P='pit crypt appr nemesis lines garden exp workshop spirit scars rift abbey pantheon villages roads map wx research phyl rival-arc siege2 dread town2 brew forge collection builds asc valley lost rival-trials'.split()
src={x:open('game-%s.js'%x).read() for x in P}
decl={x:{n for n in re.findall(r'^(?:const|let|var|function)\s+([A-Za-z_$][\w$]*)',src[x],re.M) if len(n)>3} for x in P}
refs=lambda a,b:any(re.search(r'\b'+re.escape(n)+r'\b',src[a]) for n in decl[b])
zero=[(a,b) for a,b in itertools.combinations(P,2) if not refs(a,b) and not refs(b,a)]
print(len(zero),'of',len(P)*(len(P)-1)//2)
```

## As built (2026-12-03, #70)

Built in one PR. Where the build differs from the text above:

- **Leave none standing** became **None of yours lost**: no foe ever flees a siege in the code, so the contract asks
  that none of your minions is down when the last wave falls. It pays a Banner of Courage (the brew stash's banner).
- **Not one stone** is posted only from tier 4, when a building would burn (`siegeBurnPick`). It names that building,
  and it is met when the named building is not the one burnt, which means guarding it. Below tier 4 nothing burns, so
  the old text would have paid for free.
- The bonus that replaced Tribute and Old debt pays on the first commission filled (or bounty claimed) that day, not on
  one fixed line. That is what the old order did, and it needs no index that moves when bounties are claimed. The Board
  marks the first open line.
- The Board takes the rail's first slot (and keeps the old `h-quest` anchor and fold key). Before the town opens the
  rail shows the old daily quest panel, as before. The Board is not repeated on the Town tab, so the page has one panel
  with that id.
- The dawn page is a panel at the top of the town screen, not a modal, so it never blocks a click. The collector tags
  each `notify()` with its system in `closeDay0` (`dawnSys`), and the toasts fold in the display only: `S.notices` keeps
  every notice, which keeps old tests and the fuzz's save round trip intact. Today's list is kept as `S.board.dl`.
- The week strip sits on the dawn page (its own name is `weekStripHTML`: `weekHTML` is the Rift's weekly dive).
- Commissions are still made the first time the Board is drawn in a week, as the old panel did, so the bots' dice are
  unchanged.
