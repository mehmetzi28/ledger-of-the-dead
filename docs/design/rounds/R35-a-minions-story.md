# R35. A minion's story: one record from raising to the Memorial

**Phase** 6 (connect and polish; no new systems). **Closes** G46, G40 (the army half). **Size** L.
**Pillars served**: 1 (the army is the character), 2 (every death is a resource), 5 (the Ledger remembers).
**Depends on**: R34 (Pit and crypt events to record). It can ship before R34. The entries for events that don't exist yet
are added when R34 lands.

## 1. The problem, measured in the code

A minion is created in at least six places (`++S.uid` in `tryRaise`, `game-builds.js`, `game-appr.js`, `game-asc.js`
carries, the Embalmery, the garden, the Pit's bodies), and its life is recorded in many places that don't reference
each other:

| Fact | Where it lives | Who can see it later |
|---|---|---|
| raised from (gate, kind, corpse condition, Undone, garden, graft, village body, Pit champion, Reclaimed) | the run's event log only | nobody, after the run |
| traits, compounds, marks, specs, charm, active | the minion card | while it lives |
| kills (`m.kills`), name line at `NAME_AT` 100 | the card; `S.nameLines` (max 10) | the Ledger keeps the name |
| bloodline (`m.lin`, `S.lines[kind]`) | `game-lines.js` | the bestiary page |
| Pit bouts | `S.pit.last` (the last bout only) | nobody |
| crypt posts and repels | the crypt log (`CR_LOG` 6 nights) | for six nights |
| expeditions, bonds, avenged | dawn reports, `m.bd` on the headstone | toasts |
| construct parts | `m.cons` | the Workshop |
| how it fell | the Memorial entry (`memorialize`: nick, kind, rank, level, stage, traits, kills, bond) | the Memorial (max `MEM_MAX` 200) |

Two measured facts:

- **Kills only count in the army.** `mKill` (`game-army.js:78`) returns unless `S.army.includes(m)`. Crypt posts are
  Reserve minions, and Pit fighters, siege kills by the Ossuary's risen and expedition squads don't count. A crypt
  guard can never earn its name line.
- **Bloodlines are read by nobody.** The connection count gives `game-lines.js` 0 readers: `lineAdd` is called from
  `memorialize` and `retire`, and `m.lin` feeds `extraMul` inside the module's own hooks. Nothing else asks "what line
  is this?".

## 2. The story record

### 2.1 Shape

```
m.st = [[day, code, a, b], ...]    at most ST_MAX = 24 entries
m.stN = n                          entries folded away ("and n more")
```

`code` is a two-letter key from `ST_CODES`. `a` and `b` are short values (a gate index, a kind, a name, a number). The
text is built when it is shown (`stLine(e)`), never stored, so one entry costs about 25 bytes.

| Code | Written by | `a`, `b` | Shown as |
|---|---|---|---|
| `rs` | `tryRaise` | gate, corpse condition | "Raised in the Flooded Crypt from a Drowned body" |
| `ru` | Undone raise | gate | "Raised Undone in the Ashen Barrow" |
| `rg` | garden raise | plot fertilizer | "Grown in the grave garden (bone meal)" |
| `rv` | village body (R20) | village, condition | "Taken from Greyhollow, a Hardened miner" |
| `rp` | Pit body (`PIT_BODY`) | champion name | "Bought from the Pit: once Vashti the Unbowed" |
| `rr` | Reclaimed from the rival | rival name | "Reclaimed from Corvin Hale's book" |
| `rc` | carried into a new cycle (R10) | cycle | "Crossed into the third cycle" |
| `ev` | evolution | stage | "Became Elder" |
| `mk` | evolution mark | mark | "Took the Bonebreaker mark" |
| `fu` | fusion | the other's nick | "Fused with Ash" |
| `gr` | graft (R23) | kind | "Grafted with a Fruit Reaver" |
| `bd` | bond formed | other nick | "Bonded with Gristle" |
| `ch` | charm set | charm name | "Wore a Templar charm" |
| `nm` | name line | kills | "Its name was written in the Ledger (100 kills)" |
| `pw` / `pr` | first Pit win / a Pit rank | champion / rank | "Won its first bout against Old Gnaw" |
| `pt` | tournament won | year | "Won the tournament of day 48" |
| `cr` | crypt raid repelled while posted (first, 5th, 10th...) | band | "Held the Narrow stair against delvers (5th night)" |
| `ex` | expedition led or survived | target | "Came home from the Iron Orchard" |
| `nb` | its fall birthed a nemesis | nemesis name | "Fell to Cinder Jack, who took its name" |
| `na` | it avenged a nemesis | nemesis name | "Avenged Gutter-Tooth" |
| `sg` | siege held (first, 5th, 10th) | tier | "Held the walls at tier 3" |
| `cp` | construct part replaced | slot | "Its arms were replaced" |
| `rt` | retired at the Yard | - | "Retired to the Charnel Yard" |
| `fl` | fell | killer's name, where | "Fell in the Ashen Barrow to the Pale Herald" |

**Repeated events don't flood.** Milestone codes (`cr`, `sg`) write their 1st, 5th, 10th and every 10th after. Pit wins
write the first and each rank.

**Folding.** When a 25th entry comes, the oldest entry that isn't `rs`/`ru`/`rg`/`rv`/`rp`/`rr` (the origin), `nm`,
`ev` (stage changes) or `fl` is removed, and `m.stN` grows by one. The origin and the big moments survive.

### 2.2 Where it shows

- **The minion card** gets a *Story* tab: the entries, newest last, the kill count split by source (2.4), the line it
  belongs to with its ancestors' names, and its Pit and crypt records.
- **The Memorial headstone** keeps the **last five** entries and the line (`e.st5`, `e.ln`). It is copied at
  `memorialize`, so the headstone survives the save trimming the minion.
- **The death screen** (`defeatHTML`, R15's "Why did I lose") lists each fallen minion with its last two entries.
- **The Ledger's Names page** (`S.nameLines`) links each named minion to its headstone or its card.
- **Old minions** start with one entry, `[S.day, 'old']`: "Raised before the Ledger kept stories."

## 3. Bloodlines feed back

The line becomes something other systems read. Each link uses `lineN(kind)` (0-`LINE_CAP` 8):

| Link | Rule | Hook |
|---|---|---|
| Line → garden (R23) | a planted body of a kind whose line is 3+ ripens one day sooner | `gardenDawn` plot growth |
| Line → Pit (R27) | a fighter whose line is 5+ starts each bout with its line's best trait as an echo at 50% (`pitMine` adds `tr`) | `pitMine` |
| Line → crypt (R29) | posts of the same kind in one room: +5% each past the first (a family guards its tomb) | `crSim` room setup |
| Line → apprentices (R24) | giving an apprentice a minion of a 5+ line: loyalty +10, once per apprentice | `apprGive` |
| Line → nemeses (R13) | a nemesis whose victim belonged to a line: avenging it adds an ancestor counting double to that line | `nemSlain` → `lineAdd(v, true)` |
| Line → raising | the raise card shows each body's line (count, best ancestor and its trait), so the player sees what inheritance a raise brings | `raiseHTML` |

R30's *Lineage Charts* node trains the Reserve once more a week (as built). This round doesn't change it, and the old
spec's "show the best ancestor" idea is done by the raise card for everyone.

## 4. Kills from everywhere

`mKill(m)` becomes `mKill(m, src)` with `src` in `gate`, `tower`, `pit`, `crypt`, `siege`, `exp`. The `S.army` check goes
away. Instead the caller passes a minion it knows is yours.

| Source | Counts as | Note |
|---|---|---|
| gate, Tower, Rift, Trials | 1 each, as today | |
| siege | 1 each | Ossuary-risen minions count for their raiser |
| crypt | 1 each, for the post that dealt the blow | `crSim` knows the attacker |
| Pit | ½ each (rounded at the bout's end) | the Pit's foes are champions, not the dead you hunt |
| expedition | the squad's kills shared out evenly over the members who came home | `expSpoils` |

`m.kl = {g, pit, cr, sg, ex}` holds the split for the Story tab. `m.kills` stays the total, so `NAME_AT`, mastery and
titles read the same field. A test checks that `m.kills` equals the split's sum.

## 5. The Shaping view

The army tab gets a **Shaping** view per minion. It replaces the scattered "what can still change this minion?" checks:

```
┌ Gristle · Elder Ash Revenant · Lv 41 · line of 6 ───────────────────────┐
│ TRAITS     Venom (bloodline: Old Rot, 3 generations)  · reroll: Pit 5 ⛁   │
│            Berserk (evolution)                         · fusion can keep │
│            Stalwart (graft: Fruit Reaver)              · locked          │
│ COMPOUND   Plague Fang (Venom + Berserk)               · Fever Pit       │
│ MARK       Bonebreaker (Elder)                         · fixed           │
│ SPEC       Executioner (Lv 30)                         · respec 500 g    │
│ CHARM      Templar (6 Templar parts)                   · charm bench     │
│ ACTIVE     Rend                                        · from its kit    │
│ LINE       +12% stats, Elder mark from an ancestor at 8                 │
└──────────────────────────────────────────────────────────────────────────┘
```

Each row says where the feature came from (from the story record and `m.lin`) and what can still change it, with a link
to that place: the Pit's reroll, fusion, the Fever Pit, the charm bench, the Workshop for constructs, or the garden's
graft. No new rule comes with it: this is a view over the data that already exists.

## 6. Save

```
m.st  [[day, code, a, b]] ≤ 24     m.stN  n | absent     m.kl  {g, pit, cr, sg, ex} | absent
memorial entry: e.st5 (≤ 5 entries), e.ln (line count at death)
```

`armyFix` (game-army.js) checks the codes against `ST_CODES`, cuts to 24 and makes `m.kills` at least the split's sum. Old minions
get `[[day, 'old']]` on load.

**Size budget.** Measured for this spec: a full bot's save is ~35-38 KB at day 26 and ~72 KB at day 101 (seed 7700, two
bots). The biggest keys are `S.lost` (R18's "Why did I lose" journals of the last falls, ~24 KB), `S.memorial` (7-9 KB), `S.ti` (6.4 KB) and the army
(5.8 KB). R18 warns at `SAVE_WARN` (4 MB), so there is plenty of room, but the story shouldn't double the save. A
60-minion save (army 10 + Reserve 50) with full stories adds about 60 x 24 x 25 B ≈ 36 KB, and 200 headstones with five
entries add ~25 KB. Target: under +60 KB at day 101, so the save stays under ~130 KB.

## 7. UI, Turkish, Codex

- About 50 strings: the `stLine` templates (one per code), the Story tab, the Shaping view's row names and "what can
  change it" lines.
- Turkish: the templates take parameters, so word order is set per language in `tr.js` (one template per code).
- Codex: a *A minion's story* section on the army page; the bloodlines page lists the six links of section 3.

## 8. Tests (`tests/groups/98-story.js`)

1. Each creation path writes one origin entry with the right code.
2. Each writer in the table adds its entry once (milestones at 1, 5, 10, 20...).
3. Folding keeps the origin, stages, the name line and the fall, and `m.stN` counts what was folded.
4. A fallen minion's headstone keeps five entries and its line. A retired one gets `rt`.
5. Each of the six line links fires at its threshold and not below.
6. `mKill` from every source. Pit kills count half. `m.kills` equals the split's sum. A crypt post reaches its name line
   at 100.
7. The Shaping view lists every row, and each link points at a place that exists.
8. Save round trip, the old-minion default, and the size budget on the day-101 fixture.

## 9. Bot and balance

The line links apply by rule, and the bot makes no new choices. Measure:

| Number | Target |
|---|---|
| Gates, Tower, sieges, crypt, Pit | within noise of R31 (the line links are small: +5% per post, a day of garden, a 50% echo) |
| Name lines written per full bot by day 100 | up from today (more sources), at most 10 (`NAME_MAX`) |
| Connection count | `game-lines.js` read by 4+ (garden, pit, crypt, appr, nemesis) |
| Save size | under +60 KB raw at day 101 |

`"off":["story"]` stops the record (the view shows "not kept") and the line links.

## 10. Acceptance

- [ ] A minion raised on day 3 and fallen on day 80 shows its whole life on its headstone: where it came from, what it
  became, and what killed it.
- [ ] A crypt post can earn a name line.
- [ ] Bloodlines have 4+ readers.

## 11. Risks

- **Save growth**: compact codes, a 24-entry cap with milestones, and the measured budget.
- **A Story tab nobody opens**: the headstone and the death screen show the record where it matters.
- **Translation of templated lines**: one template per code, with parameters, and a test that every code has a Turkish
  template.

## As built (#74)

`src/game-story.js`, after game-spokes.js. Differences from the plan:

- **The field is `m.sty`, not `m.st`.** `m.st` is already the status-effect map on every combatant (the wall's minions
  drop it on the way home), so the record is `m.sty`, the folded count `m.styN`, and the milestone counters `m.styC`
  (`cr`, `sg`, and `pw` for the first Pit win, so folding can't make it fire twice).
- **No `rc` code.** No minion crosses into a new cycle (R10 carries a trait, a building and an item), so there is
  nothing to write. Apprentice raises, the crypt's risen and Workshop constructs use `rs` with a place (`'cr'`, `'ws'`).
- **Old minions get no entry on load.** Writing `[[day,'old']]` at load would change every old save on its first
  load; the card shows "Raised before the Ledger kept stories" when `m.sty` is absent, which reads the same.
- **The killer** is recorded at the down (`stDown` in the foes' turn: `S.run.dby[uid]`), so `fl` names it.
- **Expedition kills**: expeditions keep no kill count, so a won night counts `ST_EXP_KILLS` 3 kills, shared evenly
  over the squad that comes home.
- **Line → nemeses**: avenging a nemesis makes each victim's own ancestor entry count double (`dbl`), in place of
  adding a second copy of it.
- **Line → Pit**: the echo is the line's latest Pit trait (stalwart, venom, berserk, mending) at half strength
  (`u.trK` scales the Pit's trait numbers).
- **Kills**: run kills keep the army check (combat effects such as specs and gear powers stay in the army); the crypt,
  the Pit and expeditions count through `stKill`, which only writes the count, the split and the name line.
- **A fix found by the fuzz**: a master's piece from the Tower forge carries a fourth line, and the save cut item lines
  to three. The save now keeps four.
