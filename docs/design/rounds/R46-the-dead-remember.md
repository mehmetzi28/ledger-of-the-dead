# R46. The dead remember: spirits, headstones, bloodlines and the fall journal as one memory

**Phase** 6 (connect and polish; no new systems). **Closes** G55. **Size** L.
**Pillars served**: 2 (every death is a resource), 5 (the Ledger remembers), 1.
**Depends on**: R35 (the story record and the line links), R45 (the Hunger's spirits).

## 1. The problem, measured

The game keeps five memories of the dead, and they don't talk to each other:

| Memory | Module | What it holds | Never touches (pair count) |
|---|---|---|---|
| **Spirits** (R26) | `game-spirit.js` | spirits of *foes* from failed raises (`S.spirits`), the lantern, sockets, wisps, boss calls | 28 of 30 |
| **The Memorial** (R5, R13) | `game-phases-town.js` (`memorialize`, `MEM_MAX` 200, headstones, mausoleums, honor) | your fallen | read by the Choir, bonds, lines |
| **Bloodlines** (R23) | `game-lines.js` | ancestors of a kind (`S.lines`) | 30 of 30 (R35 adds six readers) |
| **Why did I lose** (R18) | `game-lost.js` | the last `LOST_N` (3) falls as turn journals (`S.lost`, a third of a day-101 save) | 30 of 30 |
| **The death ledger** (R28) | `game-scars.js` (`S.deaths`, `DEATH_N` 200) | every hero death | scars only |

A minion that falls leaves a headstone and maybe an ancestor, but no spirit. A boss move that killed you three times
teaches you nothing. The fall journals take a third of the save and are read only on the defeat screen.

Hook names in the tables are today's call sites where they exist; names that don't exist yet (for example `memHonor`) are working
names the PR replaces with the real call site.

## 2. Your own dead as spirits

| Link | Rule | Hook |
|---|---|---|
| **Ancestor spirits** | an Elder or older minion that falls leaves a spirit of **itself** (`S.spirits['m:'+uid]`) besides its headstone and ancestor. It socket-binds like a foe spirit but carries the minion's best trait as its echo | `memorialize` → `spiritFrom` |
| **The lantern remembers** | in a run where an ancestor spirit is socketed, minions of the same kind deal +5% | `soEmp` |
| **Laying an ancestor to rest** | at the Memorial: the spirit is released, the headstone gains a tier for free, and the line gains a double ancestor (R35). Corruption -2 (R33's "lay to rest" pays more for your own) | `memHonor` |
| **The garden** | a body planted beside a headstone of its kind (the plot remembers the name) ripens a day sooner and rises with the headstone's mark | `gardenDawn` |
| **The Pit** | a fighter with its ancestor's spirit socketed carries the echo into the bout (`pitMine`) | `pitMine` |

## 3. The fall journal teaches

`S.lost` holds each fall's turn journal, the killing blow (`rec.kit`, `rec.kn`), and the foes still standing.

| Link | Rule |
|---|---|
| **The bestiary learns** | a fall to a kind's move adds +15 bestiary points to that kind (once per fall), so dying to the same move twice moves its kind toward Known (`KNOW_AT` 25) |
| **Research learns** | the first fall to each boss move pays 2 RP (`RS_SRC.lost`): "You know how it ends now" |
| **The Board** | after a fall, a Ledger contract for tomorrow: "Beat the room that killed you" (same gate, same heat) pays its boss's trophies once more |
| **Nemeses** | a fall where a foe downed a minion and stood shows that foe on the defeat screen as *the one to watch* (if it becomes a nemesis, the journal says so) |
| **Save size** | the journals keep only the last 40 lines per fall (today `TJ_MAX` 120) and the rest folds into a summary line, which brings `S.lost` from ~24 KB to ~10 KB |

## 4. The death ledger and the Memorial meet

| Link | Rule |
|---|---|
| **Milestones honor the fallen** | at 10, 25 and 50 hero deaths (R28's milestones), the Memorial's oldest unhonored headstone gains a tier for free ("the Ledger counts its own") |
| **The Choir** | a death in the ledger with a minion falling the same room counts as a Choir deed (5) once a day (R43's deed table adds it) |
| **Mausoleums** | a mausoleum holds a minion's spirit too: its kind's raise chance +3% while the spirit stays in it |

## 5. One page: the Ledger of the Dead

The Ledger home (R40) gains a page that shows the five memories together, sorted by kind: each kind's line, its
headstones, its banked spirits (yours and foes'), the falls it caused you, and its bestiary level. One row per kind, a
link per memory. It is the game's title made into a screen.

## 6. Code plan

| File | Change |
|---|---|
| `game-spirit.js` | `m:` spirits, their echo and socket rule, the lantern bonus |
| `game-phases-town.js` | `memorialize` leaves the spirit; laying to rest; milestone tiers; mausoleum spirits |
| `game-lost.js` | the bestiary and research reads; the Board contract; the journal trim |
| `game-garden.js`, `game-pit.js`, `game-lines.js` | one read each |
| `ui-ledger.js` (R40) | the Ledger of the Dead page |

## 7. Save

`S.spirits['m:uid']` entries (with `{n, kind, tr}` kept beside them in `S.spMem`, at most 20); the journal trim (no new
key). The loaders default and trim.

## 8. Tests (`tests/groups/98-dead-remember.js`)

1. An Elder's fall leaves an ancestor spirit with its trait; a younger minion's doesn't.
2. Laying to rest: headstone tier, double ancestor, corruption, once per spirit.
3. Each fall journal link: bestiary points once per fall, RP once per boss move, the contract once.
4. The journal trim keeps the killing blow and the last 40 lines.
5. The Ledger of the Dead page lists every kind with a memory, and its links resolve.
6. Save round trip, and `S.lost` under 12 KB on the day-101 fixture.

## 9. Bot and balance

| Number | Target |
|---|---|
| Gates, Tower, sieges | within noise of R31 |
| Bestiary Known kinds at day 100 | +1 to +3 (the deaths teach) |
| Save at day 101 | at or under today's ~72 KB, story record included (the trim pays for R35) |
| Pair count | spirits, lines and lost each touch 5+ systems |

## 10. Acceptance

- [ ] A fallen Elder leaves a spirit you can carry or lay to rest.
- [ ] Dying to a move teaches the bestiary and research.
- [ ] The Ledger of the Dead page shows every memory of a kind in one row.

## As built (#80)

- `game-dead.js` holds every rule. The state is `S.dm` (`bm` the boss moves already learned, `cd` the Choir's day, `ms` the
  last death milestone) plus two marks on a Memorial entry: `sp` (it left its own spirit) and `lr` (laid to rest).
  `DEAD_ON` is the bots' switch (`"off":["dead"]`).
- Ancestor spirits are spirits of the minion's kind and gate (`S.spirits["Kind|gate"]`), so they socket, spell and rub like
  any other spirit. They are not a new `m:` key type with their own echo. Laying to rest spends one spirit of that kind.
- A fall: the killing kind gets `DM_STUDY` (15) kills of study through `studyFoe` (so a boss is not studied this way). The
  first fall to each boss move pays 2 RP. A fall where minions were lost is a Choir deed (5) once a day. Falls 10, 25 and
  50 carve the oldest bare headstone. New journals keep their last 40 lines (`rec.cut` counts the rest), and loading trims
  old ones the same way.
- The Ledger of the Dead is the last section of the Memorial, since R40's Ledger home is not built yet: one row per kind.
- **Not built**: the lantern bonus for a socketed ancestor, the garden plot beside a headstone, the Pit echo, the Board's
  "beat the room that killed you" contract, the "one to watch" on the defeat screen, and mausoleum spirits.
- Also in this PR: raid orders keep their key order through a save. The loader used to move a banner ahead of the target,
  and the fuzz found it.
- Tests: `tests/groups/98-dead-remember.js` (6).
