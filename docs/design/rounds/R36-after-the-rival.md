# R36. After the rival: the hooks a finished war left behind

**Phase** 6 (connect and polish; no new systems). **Closes** G43. **Size** L.
**Pillars served**: 5 (the story keeps reacting), 4.

## 1. The problem

The rival's war (R7) ends with the rival ended or spared. After that, the rival is gone for good in this save (spared,
they return only in New Game+). Several later systems were specced against a living rival and cut their hooks when they
were built:

| Cut hook | Spec | Today |
|---|---|---|
| The rival recruits an arch-nemesis | R13 | not built |
| Expedition target: the rival's stash | R6 | not built |
| Early Rival ascension rule | R10 | dropped |
| An Ambitious apprentice defects to the rival | R24 | built as *betrayal* (check its target after the war) |
| The rival's agent in road encounters and the Ledger Thief event | R13, R19 | fire only while the rival lives |
| The rival in R3's last entry | R3 | built for a spared or ended rival |

So the second half of a long game, and every NG+ cycle after an *End them*, loses a whole layer of pressure.

## 2. The successor

When the rival's war ends with **End them**, their book doesn't vanish. Someone picks up the torn pages: **the
Successor**, a lesser keeper (generated from the rival names pool, never the same name), at 60% of the rival's strength,
who runs **chapter 1 only** (thefts and challenges, no wagers, no siege, no gate) until beaten three times, then leaves
the valley for good. The Successor exists so late systems keep a thief to react to; it is a reuse of the rival code, not
a new system.

When the war ends with **Spare them**, the spared rival stays in this save as the ally they become in NG+ (R7's ally
rules apply from the day they kneel): a weekly body trade and help in one siege wave a cycle.

## 3. Hooks restored

| Hook | With a living rival or Successor | With a spared ally |
|---|---|---|
| Arch-nemesis recruiting (R13) | a living arch-nemesis may join them: it fights in their next challenge as a follower | the ally hunts it: the nemesis loses a level a week |
| Expedition target (R6) | the stash: recover up to 2 stolen bodies | the ally's camp: trade one body for one of theirs, safely, as an expedition night |
| Ascension (R10) | *Early Rival* returns as a rule for cycles where the rival lives (it begins at chapter 2) | not offered |
| Apprentice defection (R24) | defects to the rival or the Successor | defects to the Inquisition instead (a templar-led siege with your old student) |
| Road agent, Ledger Thief | fire as today | become the ally's courier: a free trophy or a page |
| Pit (R27) | the rival's pet is a Gold champion while they live | the ally's champion trains with you: +1 Pit XP step |
| Crypt (R29) | the rival's thieves band (exists) | the ally's thieves guard instead: one fewer robber per raid |

## 4. Story

Three short passages: *Someone else picked up the pages* (Successor appears), *The last of the thieves* (Successor
leaves), *An uneasy guest* (the spared rival stays in the valley). Six voice lines for the ally (one per rival name).

## 5. Save

`S.rival.succ = {name, beaten, str}`; `S.rival.ally` usable in cycle one (today NG+ only). Loader: saves past the war get
a Successor or an ally from `S.rival.arc.end`.

## 6. Tests

`after-rival`: the Successor appears after End them and leaves after 3 losses; the spared ally trades and helps in
cycle one; each restored hook fires in the right case; old ended-war saves convert.

## 7. Bot and balance

Rival challenge win rate stays 65-75% counting Successor duels (they're easier: expect the blended rate near 75%); the
default bot ends the rival (as now) and so meets the Successor. `"off":["succ"]`.

## 8. Risks

- **A second rival feels like a retread**: chapter 1 only, three losses and gone, its own passages.
