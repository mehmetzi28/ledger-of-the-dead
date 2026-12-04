# R43. The gods in every house: devotion reaches the spokes

**Phase** 6 (connect and polish; no new systems). **Closes** G52. **Size** L.
**Pillars served**: 4 (choices with a cost), 5, 1.
**Depends on**: R34 (the spokes' new events are what the gods watch), R35 (bloodlines and the story record).

## 1. The problem, measured

The Pantheon (R8, `game-pantheon.js`) is the best-woven late system: it shares names with all but 8 of the 30 other
player systems. Its five oaths (`FAITH`: Morrow `hon`, Vesh, Ulm, the Hollow Choir, the Profane `dis`) each have:

- a **vow** (Morrow: raise at most 10 bodies a run; Vesh: no more than 3 Blighted deaths a run; Ulm: never sell a
  trophy; the Choir: never lose a named minion; the Profane: devotion fades 5 a day);
- **deeds** that earn devotion, at `DEED_K` pace (`hon` .4, `vesh` 1, `ulm` .4, `choir` 3, `dis` 1), `DEV_STEP` 100
  points a rank, five ranks;
- **five boons** (`BOONS`), one a rank, almost all combat numbers.

The 8 systems it never touches are **expeditions, bloodlines, the map, nemeses, the Pit, research, the Workshop** and
Why did I lose. Those are the systems a late player spends whole days in, and their god doesn't notice. `deed()` is
called from only 9 modules.

Hook names in the tables are today's call sites where they exist; names that don't exist yet (for example `deedAt`) are working
names the PR replaces with the real call site.

## 2. Design rules

1. **Every god watches every spoke.** Each god gets one new deed in each of the seven untouched systems, chosen to fit
   the god's character, so no oath goes quiet when the player spends a week in the Pit or the Workshop.
2. **Every god answers in one spoke.** Rank 3 and rank 5 each gain a **second line**: a rule in a spoke. The existing
   boon stays. The second line is smaller than the first.
3. **Every vow reaches one spoke.** A vow broken in a spoke counts like any other broken vow (a rank and the day's points,
   once a day).
4. Deed sizes follow `DEED_K`, so each god still ranks up at about the same pace (the bot measures it).

## 3. New deeds (each god, each spoke)

| Spoke | Morrow (mercy) | Vesh (sleep) | Ulm (harvest) | The Choir (voices) | The Profane (defiance) |
|---|---|---|---|---|---|
| **Expeditions** | a squad comes home with no losses (5) | a squad held on a snow or Long Dark night (5) | a haul with 10+ trophies (3) | a squad led by a named minion (5) | a risky target held (5) |
| **Bloodlines** | a minion retired at the Yard (10) | an ancestor added from a Preserved body (5) | a planted body of a 3+ line raised (3) | an ancestor added (5) | a line reaching 8 (10) |
| **The map** | a battlefield buried (5) | a walk in snow (1) | a graveyard dug empty (3) | a shrine sung at (5) | a shrine desecrated (5) |
| **Nemeses** | a nemesis avenged with no minion downed (10) | a nemesis frozen as it fell (5) | a nemesis's body raised (5) | a nemesis avenged by its victim's bonded partner (10) | a nemesis taken alive for the Pit (R34) (5) |
| **The Pit** | a bout won with no fighter falling (3) | a bout won with a freeze (2) | a bout won with poison or blight (2) | a bout won by a named minion (3) | a bet won (2) |
| **Research** | an Anatomy node learned (10) | an Occult node learned (10) | a Logistics node learned (10) | a capstone learned, any branch (20) | a Warfare node learned (10) |
| **The Workshop** | a construct repaired (2) | a construct with a frost head built (5) | a part sewn from trophies (1 each) | a construct named (it gets a story, R35) (3) | a construct broken in a fight (2) |

The deeds are written into `FAITH[id].deeds` text, so the Temple card and the Codex show them.

## 4. Second lines at ranks 3 and 5

| God | Rank 3 adds | Rank 5 adds |
|---|---|---|
| **Morrow** | expeditions: a squad member that would be lost comes home at 1 HP instead, once a week | nemeses: a nemesis born from your fall starts at half its level |
| **Vesh** | the crypt: posts in the Flooded vault freeze the first intruder for a turn | bloodlines: a fallen minion's body is kept Preserved for 3 days, so its kind's next raise inherits twice |
| **Ulm** | the Workshop: parts sewn from trophies take one fewer | the garden: every plot ripens a day sooner |
| **The Choir** | the Pit: named minions fight bouts at +10% | bloodlines: an ancestor counts double if it had a name line |
| **The Profane** | nemeses: each nemesis slain pays 50% more gold and trophies | the Pit: bets pay as if the house took nothing (`PIT_HOUSE` 5% → 0) |

## 5. Vows in the spokes

| God | The vow, extended |
|---|---|
| Morrow | raises from the garden and the Pit's bodies count toward the 10 a run, on the day they happen |
| Vesh | Blighted deaths in Pit bouts count (a bout is a run for the vow) |
| Ulm | selling parts back or scrapping a construct counts as selling a trophy |
| The Choir | a named minion lost in the crypt, on an expedition or in the Pit breaks the vow |
| The Profane | no vow; devotion fades 5 a day, but a day spent entirely in town fades 10 |

## 6. Code plan

- `game-pantheon.js`: `DEEDS_SPOKE` (section 3 as data: `{sys:{god:[event, pts]}}`), `deedAt(sys, event)` which looks up
  the current god's row and calls `deed()`; `BOONS2` (section 4); `vowSpoke(sys, event)`.
- Each spoke calls `deedAt('exp','home_clean')` and similar at the moment the event happens. That gives seven modules
  their first link to the Pantheon.
- The Temple card lists each god's spoke deeds under a fold, "In the valley".

## 7. Save

Nothing new. Devotion and ranks are in `S.faith` already.

## 8. Tests (`tests/groups/98-gods-reach.js`)

1. Every cell of the deed table fires `deed()` for its god only, with its points times `DEED_K`.
2. Rank 3 and rank 5 second lines apply only at that rank, for that god.
3. Each spoke vow breaks the vow once a day and only for its god.
4. With no oath, nothing fires.

## 9. Bot and balance

The full bot already swears to each god in turn (`GODS[b % 5]`). Measure:

| Number | Target |
|---|---|
| Rank 5 by day 100, per god | within ±10 days of each other (`DEED_K` retuned if not) |
| Gates, Tower, sieges | within noise of R31 |
| Pit, crypt, expeditions | each god within 5 points of the others |
| Pair count | the Pantheon touches every player system |

## 10. Acceptance

- [ ] `game-pantheon.js` shares names with exp, lines, map, nemesis, pit, research and workshop.
- [ ] Each god's Temple card names a deed in every spoke.
- [ ] No god ranks up more than 10 days faster than another.

## As built (#77)

- `DEEDS_SPOKE` (35 cells) and `deedAt(sys, ev, n)` in `game-pantheon.js`; the spokes call it at the moment of the event.
  `BOONS2` holds the ten second lines, each read by a small `god…` helper at its hook. `GODS_REACH_ON` is the bots' switch
  (`"off":["gods2"]`).
- Changed cells: Vesh's Pit deed is "a bout won in snow or the Long Dark" (Pit bouts have no freeze); Vesh's bloodline deed
  is an ancestor whose story begins with a Preserved raise; Ulm's map deed is any graveyard dug; the Choir's Workshop deed
  is a construct built (constructs have no names of their own yet); the Choir's nemesis deed is a nemesis avenged by a
  named minion (bond partners aren't tracked on the blow). Vesh's rank 5 doubles a raise's chance to inherit its line's
  trait rather than keeping a body Preserved; the Profane's rank 3 is trophies only (a nemesis drops no gold of its own).
- Vows: Morrow's ten counts garden raises and the Pit's champion bodies by the day (`S.faith.xd`/`xr`); the Profane fades
  twice on a day with no run (`S.faith.rd`). The Choir's vow already covered a named minion lost anywhere (every loss goes
  through `memorialize`). **Not built**: Vesh's Pit Blight (bouts have no Blight) and Ulm's scrapping (there is no way to
  sell parts back or scrap a construct).
- The Temple card folds the god's seven spoke deeds and two second lines under "In the valley"; the Codex lists all 35.
- Also in this PR: an expedition sent on a snow day (R42, one night longer) keeps its length through a save.
- Tests: `tests/groups/98-gods-reach.js` (7).
