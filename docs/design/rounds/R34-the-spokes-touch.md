# R34. The spokes touch: the Pit, the crypt, apprentices and nemeses in one valley

**Phase** 6 (connect and polish; no new systems). **Closes** G40 (the world half). **Size** XL, two PRs.
**Pillars served**: 5 (a living valley), 1 (the army is the character everywhere), 2.

## 1. The problem

The audit (03-connections 3.5) counts how many systems read each module. The Pit and the crypt score 1: only dawn
reads them. Apprentices and nemeses score 2. Each one reads the army and the town, but none of them reads another. So
the valley's people (villagers, nemeses, apprentices, Pit champions, crypt intruders) never meet.

## 2. Links to build

Each row is one rule. Most use data that already exists.

### 2.1 Nemeses

| Link | Rule |
|---|---|
| Nemesis -> map (R19) | a nemesis walks: each week it moves one node toward town along the roads; meeting it on a road is the nemesis fight (the spec's walk, cut in R13) |
| Nemesis -> crypt (R29) | an arch-nemesis leads one crypt raid a month: the raid's band gains it as a boss; repelled, it is slain (avenged as usual) |
| Nemesis -> Pit (R27) | a captured nemesis (avenged with a Soul in hand) can be sold to the Pit: it becomes a Gold-rank champion with your victim's trait; beating it pays its trophies again |
| Nemesis -> villages (R20) | a living nemesis near a village costs it 1 standing a day ("you let it prey on us"); slaying it pays +10 standing to the nearest village |

### 2.2 The Pit

| Link | Rule |
|---|---|
| Pit -> villages | each village sends its champion up the ladder at its standing: at +30 they fight for you in the tournament as a fourth team member; at -30 they fight against you with +20% |
| Pit -> nemeses | a Pit loss to a champion carrying a nemesis's trait can mark that nemesis "challenged": its next fight starts with the hero's first action free |
| Pit -> apprentices (R24) | new apprentice task **Train in the Pit**: the apprentice's best minion takes the daily bout if the hero doesn't; pays Pit XP and loyalty +2 |
| Pit -> crypt | Pit fighters rest in the crypt: a minion that won a bout today posted in the crypt fights at +10% tonight |
| Pit -> dread (R5) | a tournament win in front of the town: dread -5 (spectacle calms) at Calm/Uneasy, +5 at Afraid/Terror (it shows strength) |

### 2.3 The crypt

| Link | Rule |
|---|---|
| Crypt -> villages | a village at -30 standing or worse sends its own robbers (farmhands, miners, pilgrims) as an extra band; repelled, they are bodies with village traits (R20's conditions); standing -5 each time |
| Crypt -> map | a repelled raid adds a **battlefield** site on the road it came by (R19), with the intruders' bodies |
| Crypt -> apprentices | new apprentice task **Hold the crypt**: the apprentice's army posts in an empty room for tonight |
| Crypt -> Inquisition (R14) | templar delvers who escape report you: next siege +1 foe; repelled templars: next siege -1 foe |
| Crypt -> research (R30) | a delver party repelled: +5 RP (their notes) |

### 2.4 Apprentices

| Link | Rule |
|---|---|
| Apprentice -> villages | an apprentice from a village (Saint Aldric's child, a Greyhollow outcast) keeps that village's standing from falling below -30 while loyal |
| Apprentice -> expeditions (R6) | the cut task **Run an expedition**: an ordained apprentice may lead a squad as its Commander (their own army, not yours), at their level's odds |
| Apprentice -> nemeses | an apprentice task that loses a minion can birth a nemesis like the hero's fights do (it hunts the apprentice next: their tasks at its gate -10%) |

## 3. Pacing

These links add events, so each is rate-limited: one cross-system event of each kind a week at most, and the dawn
planner (R32) shows them in one line each.

## 4. Save

New fields are small: `S.nem[i].node` (map position), `S.pit.nem` (captured nemeses as champions), `S.appr[i].task`
gains `pit`, `crypt`, `exp`; `S.crypt.vilBand` (pending village band). Loaders default.

## 5. Tests

`spokes`: each rule fires in its condition and not outside it; rate limits hold; save round trips; fuzz the new tasks.

## 6. Bot and balance

The full bot uses the new tasks (Hold the crypt on raid nights, Train in the Pit otherwise) and walks to meet a nemesis
on a road when strong enough. Re-run the audit script: target **in >= 3** for the Pit, the crypt, apprentices and
nemeses. Numbers: within noise of R31 on gates, sieges and the crypt.

## 7. PR split

- **PR A**: nemeses on the map, crypt <-> villages/map/Inquisition/research, apprentice crypt task.
- **PR B**: Pit <-> villages/nemeses/apprentices/crypt/dread, apprentice expeditions and nemesis births.

## 8. Risks

- **Event pile-up**: the weekly caps and the single dawn page.
- **A low-standing village snowballs**: village robbers lower standing only 5 a raid, and the apprentice rule can stop
  the fall.
