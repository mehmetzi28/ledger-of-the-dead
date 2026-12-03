# R36. After the rival: the hooks a finished war left behind

**Phase** 6 (connect and polish; no new systems). **Closes** G43. **Size** L.
**Pillars served**: 5 (the story keeps reacting), 4.
**Depends on**: R34 (the nemesis and crypt links that the rival can join). **Open decision for Mehmet**: section 2 offers
the Successor (recommended) or the Inquisition fallback. Both are specified, so the round can start with either.

## 1. The problem, measured in the code

The rival's war (R7, `game-rival-arc.js`) runs five chapters (`ARC_CH`: Margins, The Open Hand, Fire at the Walls,
Their Own Gate, The Reckoning). It ends in `arcEnd(k)` with `a.end = 'ended'` or `'spared'`. After that:

| What stops | Code | Effect |
|---|---|---|
| Thefts and challenges | `rivalOpen()` is false once `S.rival.arc.end` is set | no more thefts, challenges or warnings |
| The rival's crypt band | `crBandsOpen` adds `thieves` only while `arc.ch >= 2 && !arc.end` | the crypt loses a band |
| Apprentice defection | `apprDefect` needs `rivalOpen()` | an Ambitious apprentice with low loyalty never leaves; the Turncoat (`turncoatRoom`) never appears |
| The spared ally | `allyOn()` needs `(S.ngp||0) > S.ally.ngp` | a rival spared in this cycle does nothing until the next one |
| Ascension's *Early Rival* | dropped in R10 PR B ("after the rival's war the rival is gone for good in later cycles") | |
| The rival recruiting an arch-nemesis (R13) | not built ("the rival is gone for good after its war") | |
| Expedition target: the rival's stash (R6) | not built | |

The Valley event *The Ledger thief* (`game-valley.js:53`) still says "a masked agent of your rival" after the rival is
dead or kneeling. That's a small lie the player can see.

When does the war end? No balance report has recorded it yet, so the round starts by measuring it: the bot's tally
`rivalEnded` with its day (`arc.ed`), over 40 full bots. The chapter timings (`ARC_SIEGE_DAYS` 10, `ARC_GATE_DAYS` 7,
`ARC_DUEL_WAIT` 7, after three challenges for chapter 2) put it around the second half of the first cycle. Every day after
it, and the whole of every later cycle after an *End them*, has none of the pressure above.

## 2. What fills the gap

### 2.1 Option A (recommended): the Successor

When the war ends with **End them**, someone picks up the torn pages: **the Successor**. They are a lesser keeper who
runs the rival's **chapter 1 only** (Margins: thefts and challenges, no wagers, siege, gate or Reckoning) until beaten
three times, and then leaves the valley for good.

| Field | Value |
|---|---|
| Name | from `SUCC_NAMES` (six new names, never the same as `RIVAL_NAMES`), picked by `dayHash` |
| Arrives | `SUCC_WAIT` (10) days after the Reckoning, with a story passage |
| Strength | `SUCC_K` (0.6) of the rival's `RIVAL_HP`/`RIVAL_ATK` at the same step; followers from `rivalFollowers()` minus one |
| Schedule | the rival's own (`rivalGap`, `theftGap`), so the code is the rival's with `g.succ` set |
| Thefts | as the rival's; the stash is theirs (`S.rival.succ.stash`) |
| Leaves | after three challenges lost (`beaten >= 3`): their stash comes home Reclaimed, plus one rival unique not yet owned (`RIVAL_UQ`) or 5,000 gold |
| Comes back? | never in this cycle. In NG+ the cycle's new rival is drawn as usual |

**Why it isn't a new system.** It reuses `rivalTick`, `makeRival` and the theft code with one flag, and it adds no screen.
The Successor exists so the late systems keep a thief to react to.

### 2.2 Option B: the Inquisition takes the hooks

If a second keeper feels too much like a new thing, the same hooks go to the **Inquisition**, which already exists
after the war (sieges, tiers and the Purge):

| Hook | Taken by |
|---|---|
| Thefts | an *Inquisition seizure* every 10-14 days: a Reserve minion of Greater stage or older is taken as evidence, recoverable by holding the next siege |
| Challenges | none (the Inquisition doesn't duel) |
| The crypt band | the templar band (exists) comes twice as often |
| Defection | to the Inquisition: the Turncoat leads the next siege's first wave |
| Ledger thief | an Inquisition clerk with a stolen page |

Option B is smaller but loses the duels, which are the part of the rival players remember. The rest of this spec is
written for Option A and notes where Option B differs.

### 2.3 Spared: the ally from the day they kneel

When the war ends with **Spare them**, `allyOn()` drops its NG+ condition. The spared rival is an ally **from the day
they kneel**, with R7's ally rules: a weekly body trade (`allyOffer`, `allyTrade`) and help in one siege's first wave a
cycle (`allyAid`). The kneel notice changes from "in the next cycle they will stand with you" to "they will stand with
you". In NG+ the ally carries on as today.

## 3. Hooks restored

| Hook | With a living rival or the Successor | With a spared ally | Code |
|---|---|---|---|
| **Arch-nemesis recruiting** (R13) | a living arch-nemesis may join them (once per arch-nemesis, `dayHash`): it fights in their next challenge as a follower, and beating that challenge also slays it (avenged) | the ally hunts it: the nemesis loses a level a week (`n.wk -= 1`, never below 0) | `nemDawn`, `makeRival` |
| **Expedition target** (R6) | *The thieves' cache*: 2 nights, recovers up to 2 stolen bodies Reclaimed (+ the usual haul) | *The ally's camp*: 1 night, safe (no loss rolls): trade one body for one of theirs | `EXP_TARGETS` |
| **Ascension** (R10) | *Early Rival* returns: the rival meets you at 3 distinct clears (`RIVAL_AT` today) and starts at chapter 2. Reward: +10% rival loot | not offered in cycles that start with an ally | `ASC_RULES` |
| **Apprentice defection** (R24) | to the rival or the Successor, as today | to the Inquisition: the Turncoat leads the first wave of the next siege | `apprDefect`, `siege2` |
| **The crypt** (R29) | the thieves' band (exists) | the ally's thieves **guard** instead: one fewer robber in every robber band | `crBandsOpen`, `CR_BAND.robbers` |
| **The Ledger thief** (Valley event) | as today | the ally's courier: a free trophy of your top gate or a torn page | `game-valley.js` |
| **The Pit** (R27) | the rival's pet (a Gold-rank champion) fights while they live | the ally's champion spars with your fighters: Pit XP from bouts +25% | `pitChamp`, `pitFight` |
| **The Board** (R32) | a Ledger contract on challenge days: "Win the challenge without losing a minion" (+1 Reclaimed rank) | an ally contract once a week: "Send them a body of rank X" (+5 standing with every village: the valley trusts a keeper who keeps allies) | `game-board.js` |

With the rival dead and the Successor gone, the hooks fall back to the Inquisition (Option B's table), so a long game
never ends up with a hook that points at no one.

## 4. Story and voice

| Passage | When | Text sketch |
|---|---|---|
| *Someone else picked up the pages* | the Successor arrives | "The book you burned had a spine. Someone has bound what was left." |
| *The last of the thieves* | the Successor leaves | they leave a note on the ruined stall: "Your valley. Keep it." |
| *An uneasy guest* | the spared rival's first day as an ally | they come to the gate with their dead behind them, unarmed |

The ally gets one line per rival name (six lines) for the weekly trade, in each rival's voice (`ARC_VOICE`'s style). The
Successor's six names each get a warning line and a defeat line. The Valley event's text is fixed in all three cases.

## 5. Save

```
S.rival.succ = {name, beaten, step, stash:[], next, steal, gi, warned, done}   (the rival's schedule fields, under succ)
S.ally       usable from the kneel (no new fields)
S.nem[i].rc  1 | absent    (recruited by the rival or Successor)
```

The loader handles saves past the war. If `arc.end === 'ended'` and there's no `succ` and `ed + SUCC_WAIT` has passed,
the Successor arrives at the next dawn with its passage. If `arc.end === 'spared'`, the ally simply starts working.

## 6. Code plan

| File | Change |
|---|---|
| `game-rival-trials.js` | `rivalOpen` also opens while `S.rival.succ` is active; `rv()` returns the Successor's record when active; `makeRival` reads `SUCC_K` |
| `game-rival-arc.js` | `arcEnd('end')` schedules the Successor; `allyOn` without the NG+ condition; `succBeaten()` |
| `game-nemesis.js` | recruiting and hunting in `nemDawn` |
| `game-exp.js` | the two targets |
| `game-asc.js` | *Early Rival* back in `ASC_RULES` (16 rules) |
| `game-appr.js` | `apprDefect` to the Inquisition when no rival is open |
| `game-crypt.js`, `game-valley.js`, `game-pit.js`, `game-board.js` | the table's hooks |
| `game-faith-story.js` | the three passages |

## 7. Tests (`tests/groups/98-after-rival.js`)

1. After *End them*, the Successor arrives after `SUCC_WAIT` days, runs chapter 1 only (no wager, siege or gate), and
   leaves after three losses with the stash and the reward.
2. Its strength is `SUCC_K` of the rival's, and its names never repeat `RIVAL_NAMES`.
3. After *Spare them*, the ally trades and aids in cycle one, and NG+ behaves as today.
4. Each restored hook fires in the right case (rival, Successor, ally, nobody) and never in the wrong one.
5. *Early Rival* starts at chapter 2 and is not offered when the cycle starts with an ally.
6. The Valley event's text never mentions a rival who is dead or an ally.
7. Old saves past the war get the Successor or the ally on load.

## 8. Bot and balance

The default bot ends the rival (as now) and so meets the Successor. Measure:

| Number | Target |
|---|---|
| Rival challenges won (full), counting the Successor's | 65-75%; the Successor alone ~80% (it is weaker) |
| Days with an active thief after day 70 | from ~0 today to 15-25 |
| Gates, Tower, sieges | within noise of R31 |
| Expedition held % with the two targets | 75-85% |

A probe with a bot that spares: the ally's trades and aid in cycle one. `"off":["succ"]` turns off the Successor and the
cycle-one ally.

## 9. Acceptance

- [ ] A game that ends its rival on day 70 still has thefts, a challenge and a crypt thieves' band before day 100.
- [ ] A game that spares its rival gets their help in the same cycle.
- [ ] No hook points at a rival who isn't there.

## 10. Risks

- **A second rival feels like a retread**: it runs chapter 1 only, leaves after three losses, and has its own passages.
  Option B exists if Mehmet prefers no second keeper.
- **The spared ally makes the late game easier**: one aid per cycle and one trade per week, as in NG+ today.
