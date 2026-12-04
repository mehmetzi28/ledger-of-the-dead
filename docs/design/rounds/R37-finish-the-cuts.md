# R37. Finish the cuts: the "Not built" lines

**Phase** 6 (connect and polish; no new systems). **Closes** G45, the rest of G44. **Size** L, two PRs.
**Pillars served**: all of them a little. A half-built feature a player can see costs more trust than one never promised.
**Depends on**: R33 (the tournament line and delver gear move there) and R34 (an apprentice leading an expedition moves
there). Both are listed below as *moved*, so this round doesn't build them twice.

## 1. The problem

Every round from R1 to R30 ended with an As-built section listing what it didn't build. A grep of the round files
finds 24 "not built" lines. Some cuts were right: the feature didn't fit what the round actually built. Others left a
visible gap: a Codex line, a spec promise, a currency or a title that points at nothing. This round goes through
every line and decides **build**, **replace**, **moved** or **drop for good**. It removes any trace of a dropped item
from the Codex, tips and titles, and writes the decision back into the round's As-built section ("built in R37",
"dropped in R37: why"), so the spec files stay the record.

## 2. The full list

Each row gives the round, the cut as its As-built section words it, the decision, and what changes.

### 2.1 Build (14)

Each build is small and sits on a system that already exists.

| # | Cut | Round | What to build | Code anchor |
|---|---|---|---|---|
| B1 | Expedition kit intel | R6 | the War table shows the target's two most common foe kits (`KIT_OF` over the gate's mobs) and the Codex's listed answer for each kit (a new small table, `KIT_ANSWER`, built from the kit pages' text); +3% odds if the squad carries an answer (`EXP_TYPE` already rewards role mix) | `game-exp.js` `warOdds`, the target card |
| B2 | Difficulties as expedition targets | R6 | a `gate` target can be sent at any heat the hero has cleared there (`HEAT`), with the heat's reward and foe multipliers on the odds and haul | `EXP_TARGETS.gate`, `expSpoils` |
| B3 | Vane Abbey as a target | R6 | once the abbey is open (`abbeyOpen`): 3 nights, the abbey's trophies (R45 makes them brewable), a Scribe's Regalia chance of 5% a night held | `EXP_TARGETS` gains `abbey` |
| B4 | Fold Sense (Riftborn power) | R9 | a Riftborn amulet power: the guardian's first move is shown two turns ahead (the intent line, `e.intent`, with a "2" badge) | `RB_POW`, `game-rift.js` |
| B5 | Weekly dive's extra attempt | R9 | a second attempt a week for 5 shards (`S.rift.wk.x`) | `wkSt` |
| B6 | Boss-heart core's signature | R22 | a construct with a boss heart core uses that boss's signature move (`GATE_ABIL`) once a fight at 30% power, when it is below 50% HP | a new `consSig(m)` hook in the army's turn, `consK`, `CONS_HEART` |
| B7 | Releasing a body for a spirit | R26 | a *Release* button on the raise card: the body is spent, a spirit of its kind at 100% (in the lantern if there's room, else banked at run end). R33 counts it as a source | `raiseHTML`, `spiritFrom`, `spiritBank` |
| B8 | Apprentice honoring at the Memorial | R24 | honoring a name (`S.honor`) gives each apprentice 25% of a level and +2 loyalty | the honor action in `game-phases-town.js` |
| B9 | Scars on the hero sprite | R28 | three sprite overlays by scar kind (slash, burn, brand), drawn on the stage's hero (`scenes.js`) | `S.player.scars` |
| B10 | Scar → bestiary link | R28 | each scar's line links to its source's bestiary page | the scars panel |
| B11 | Weather tint and particles | R25 | the stage and map tinted by season and weather; rain, snow, ash and fog particles in `fx.js`, off with *reduced effects* (`VIEW.calm`) and `fxLight()` | `fx.js`, `ui-map.js` |
| B12 | Act I "second reading" lines | R3 | one added sentence for each act I passage, shown only in the Quiet Valley cycle | the story table in `game-faith-story.js` |
| B13 | The rival speaking in *The last entry* | R3 | one line per rival name in the last passage, varied by ended, spared or Successor-gone (R36) | `ARC_VOICE`-style table |
| B14 | Crypt editing by drag | R29 | drag a Reserve minion onto a post, and a trap onto a room (pointer events, buttons stay for keyboards and phones) | `ui-panels.js` crypt card |

### 2.2 Replace (6)

| # | Cut | Round | Why the original doesn't fit | Replacement |
|---|---|---|---|---|
| P1 | Ashfall wind (another gate's foes in a room) | R25 | needs per-gate stat tables in every room | *Ash Haze*: on an ash-weather day, every foe takes the Ashen Barrow's fire profile (resist fire, weak to frost) |
| P2 | Long Dark's extra night watch | R25 | a 26th watch a season is a large economy change | the Long Dark's last watch of each day is a **night watch**: ambush doors come twice as often (`rollDoors`), and so do the bodies they leave |
| P3 | Evolution-mark carry | R10 | marks belong to a role and a stage, so a minion would have to hold them | carry a mark **choice**: the first Elder of that role in the new cycle may take both of its marks |
| P4 | A cycle curse on rewritten gates | R10 | a curse on top of a rewrite stacked two rules (lesson 3) | the rewritten gate's boss drops a *Written-over page* (counts as a torn page for the abbey's key) |
| P5 | Chain's unique-power reward | R13 | a unique power per chain asks for a new item for each | *Paid in Full* also unlocks a cosmetic (R16's collection) |
| P6 | Research nodes that needed missing hooks (Bone Reading, Rune Theory, Omenology, The Long Name, Foe Manuals) | R30 | replaced in R30 by plain nodes | **keep R30's replacements**, and remove the old names from the spec's tables and the Codex so they don't look missing |

### 2.3 Moved (3)

| Cut | Round | Built in |
|---|---|---|
| Tournament's heartforged line | R27 | R33 (the tournament purse) |
| Delver gear to forge | R29 | R33 (the Delver set) |
| Apprentice leads an expedition | R24 | R34 (*Lead an expedition*) |

### 2.4 Drop for good (8), and clean their traces

| Cut | Round | Why |
|---|---|---|
| Year length slider | R15 | the game has no year end; seasons wrap |
| "Keep planting" auto-replant | R23 | planting is already one press |
| Pit "out for the day" for a downed fighter | R27 | one bout a day already |
| Sigil presets beyond the last set | R9 | the sigil list already fits on one screen |
| Profane's extra witch-hunter | R8 | the Profane's higher dread already brings sieges sooner |
| "Unheld walls below Bell Tower 3" | R14 | the guard already decides what burns |
| The dread rule "more robbers" beyond a shorter gap | R29 | the shorter gap (`crGap`) is the rule |
| Ironman note on scars | R28 | Ironman already ends the save on a fall |

For each dropped item, the Codex lint (section 4) proves no page or tip still mentions it.

## 3. Process for each item

1. `grep` the Codex, tips, titles, `tr.js` and the spec for its name.
2. Build, replace or drop it, and remove dead references.
3. Write the decision into the round's As-built section, with the PR number.
4. Add one test in the group of the system it belongs to (for example, B1 goes in `95-expeditions.js`).

## 4. The Codex lint

A test (`tests/groups/98-codex-lint.js`) that keeps future cuts honest:

- Every Codex page's text is scanned for **constant names** (`[A-Z][A-Z0-9_]{3,}`), **title ids** (`T_('...')`, `ar_`,
  `x_`), **story ids**, **item ids** and **system names** from a maintained list.
- Each must exist in the game (`typeof window[name] !== 'undefined'`, `TITLES`, `STORY`, `ITEM`).
- A list of **dropped names** (section 2.4 and the old R30 node names) must not appear anywhere in the Codex, tips or
  title texts.
- Codex links (`data-cx="..."`) must point at a page that exists.

## 5. Tests

One per built or replaced item, in its system's group, plus the Codex lint. The As-built sections are checked by a
small script in the lint: each "not built" line in `docs/design/rounds/R0*-R30*` must be followed by a "built in R37",
"moved to R3x" or "dropped in R37" note.

## 6. Bot and balance

The bot learns: expedition targets at a cleared heat when the odds are 75%+; the abbey target when it is open; Fold
Sense as a power choice (it compares it with its current power by its Rift clear rate); boss cores on its best
construct; Release when the lantern has room and the body's raise chance is under 30%. Measure:

| Number | Target |
|---|---|
| Gates, Tower, sieges | within noise of R31 |
| Expedition nights held | 75-85% (more targets and heats) |
| Night-watch ambush doors (P2) | raises in the Long Dark up 3-6%, no drop in clears |
| Rift (Fold Sense) | +0 to +1 depth for the full bot |

## 7. Acceptance

- [ ] `grep -n "not built" docs/design/rounds/R[0-3]*.md` shows every line answered.
- [ ] The Codex lint passes and fails on a planted dead name.
- [ ] Bots within noise, and expeditions in band.

## 8. PR split

- **PR A**: B1-B8 (systems) and P1-P3.
- **PR B**: B9-B14 (presentation, story, drag), P4-P6, the drops, the Codex lint and the As-built notes.

## As built, PR A (#81)

- `game-cuts.js` holds PR A's rules. `CUTS_ON` is the bots' switch (`"off":["cuts"]`).
- **B1, built.** The War table names the target's two most common kits among met kinds, with each kit's answer and the
  role that carries it (`KIT_ANSWER`). A squad with that role gets +3% to the Fight.
- **B2, built.** A gate target can carry a difficulty (`t.h`) you have cleared there. Odds are taken against foes
  `HEAT[h].foe` times stronger, and the gold is `HEAT[h].gold` times. The target keeps `h` through a save.
- **B3, built.** Vane Abbey is a 3-night target once it is open. It pays the abbey's trophies, and each night held has a
  5% chance of a Scribe's Regalia piece. Abbey trophies are not brewable (R45 did not build that).
- **B5, built.** Once a week, 5 shards buy a second weekly dive on a day already dived (`S.rift.wk.x`).
- **B7, built.** *Release its spirit* on the raise card spends the body and puts its spirit in the lantern, or in the
  Spirit Ledger when the lantern is full.
- **B8, built.** Honouring a name gives every apprentice a quarter of a level and +2 loyalty.
- **B4 (Fold Sense) and B6 (a boss core's signature): moved to PR B.**
- **P1, dropped in R37.** The game has no ash weather. R42's heat and the Ashen Barrow's own profile cover the idea.
- **P2, dropped in R37.** There are no ambush doors to double. R42's Long Dark rules (thin veil, lantern, study and
  corruption) give the season its night.
- **P3: moved to PR B.**
- The bot sends a squad to a gate at a difficulty when the odds are 75%+, and to the abbey when it is open at 75%+.
- Tests: `tests/groups/98-cuts.js` (6).

## As built, PR B (#82)

- **B9, built.** The hero's figure on the stage wears its first three scars, one mark per kind: a slash, a burn (fire,
  frost and rot scars) or a brand (names, decrees and marks). `cutScarArt` in `heroArt`; the plain figure has none.
- **B11, built.** The stage, the raise screen and the village map take the day's weather as a class (`cutWxCls`): a
  tint, and falling rain, snow or ash drawn in CSS. With calm effects (`VIEW.calm`, `fxQuiet`) the tint stays and
  nothing falls; reduced motion stops it too.
- **B12, built.** In a cycle that began in the Quiet Valley, seven Act I passages read one more line on the Lore page
  (`CUT_SECOND`, `storyM`).
- **B13, built.** The last entry (`g6`) gains the rival's line in the margin: ended, spared, or gone as the Successor.
- **B14, built.** A Reserve minion's post button and a trap button can be dragged onto a crypt room (`cutDrop`). The
  buttons stay for keyboards and phones.
- **P4, built.** A rewritten gate's boss leaves a torn page of the Ledger, which counts toward the abbey's key
  (`cutRwPage` in `rwCleared`).
- **P5, built.** *Paid in Full* unlocks a banner (`COS.banner.paid`): 28 banners.
- **P6, kept.** R30's replacement nodes stay; the old names are in the Codex lint's dropped list.
- **B4 (Fold Sense), dropped in R37.** The game has no intent line two turns ahead: guardians' telegraphed moves
  already show a turn early with their targets marked, and a power that only moved that by a turn needed a new
  countdown on the stage.
- **B6 (a boss core's signature), dropped in R37.** Constructs have no turn hook of their own; a boss heart core
  already gives +15% HP and attack (+25% from a secret master's).
- **B10 (scar to bestiary link), dropped in R37.** The bestiary has no per-kind page to open.
- **P3 (mark carry), dropped in R37.** Marks belong to a role and a stage, so carrying a choice across a cycle had nothing to hold it.
- **The 8 drops** of section 2.4 are named nowhere in the Codex, tips or titles (the Codex lint checks it). Two lines
  more were answered here: R6's new power formula and R13's rival recruiting arch-nemeses are dropped (the old odds
  serve, and the rival is gone after its war).
- **The As-built lint** (`tests/lint.js`): every "not built" line in an As-built section of R0-R30 names a round from
  R31 on within two lines. The Codex lint (`tests/groups/98-codex-lint.js`, 3 tests): constants named in the Codex
  exist, Codex links open a page, dropped names are absent and a planted one fails.
- Tests: `tests/groups/98-cuts.js` (11), 1187 in all.
