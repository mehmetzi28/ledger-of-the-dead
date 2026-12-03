# R33. Plague season: a sickness that walks the valley

**Priority** P5 (phase 6, new system). **Size** L. **Needs** R25 (seasons), R20 (villages), R19 (the valley map); R8
(Ulm), R23 (the garden) and R30 (research) make it deeper.
**Pillars served**: 4 (systems talk), 5 (the valley is a place), 6 (the necromancer profits from death).
**Closes** G41.

## 1. Why

The valley's places do not affect each other. A village's standing, a gate's foes and the town's dread each move
alone. A plague that spreads along the map's roads, from gate to village to town, links them. It also gives the necromancer a
real dilemma: a plague brings bodies and Ulm's favour, but it empties the villages that trade with you and frightens your
own town.

## 2. The outbreak

- Once a year, in autumn or winter (R25), on a day from dayHash, a **plague** starts at one gate's node on the map.
- Each node carries a **sickness** from 0 to 100. Each dawn the plague spreads along roads: a neighbour gains 20% of the node's
  sickness, rain doubles the spread, and frost halves it. Sickness falls by 5 a day on its own and ends after ~25 days.
- **Gates** with sickness of 30 or more: foes there are Plagued (+15% HP, carry Blight). Their corpses raise with +10%, and the
  bodies are Plague-touched (a minion trait: its attacks spread Blight; -10% max HP).
- **Villages** with sickness of 30 or more lose people. Each dawn there are 1-3 deaths, which become bodies you may claim
  (standing -2 each, or +3 if you **bury** them instead). Trade there halves. At 80 or more the village closes until the plague ends.
- **Town** with sickness of 30 or more: dread rises by 1 a day, and the Temple and Apothecary prices go up by 25%.

## 3. Answers

- **Quarantine** a road (a watch at a crossroads): that road carries no sickness for 5 days.
- **Cure**: the Apothecary brews a Plague Draught (herbs from the garden, R23). Given to a village, it removes 30 sickness and
  adds +10 standing.
- **Burn the dead**: at a battlefield or a graveyard, removes 20 sickness and yields no bodies.
- **Spread it** (the dark way): carry a Plague-touched minion into a village. +20 sickness there and +2 Ulm devotion, but
  standing drops sharply (and the town learns of it).
- **Research** (R30): the Anatomy node "Plague Doctor" halves your minions' Blight from the plague. The Logistics node "Cordon"
  doubles how long a quarantine lasts.

## 4. Connections

- **Ulm** (R8): plague deaths are Ulm deeds. Ulm's rank-5 omen Bone Harvest is stronger during a plague.
- **Morrow**: burying plague dead counts as honour deeds.
- **Rot paths and forms**: minions with rot traits and the Ossuary Mass form resist (no Blight from the plague).
- **Sieges**: the living don't march on a town with sickness 50 or more ("the Inquisition fears the plague"). The siege gap
  grows by 3 days.
- **Crypt**: delvers don't come during a plague, but robbers still do (they come for the dead).
- **Seasonal foes** (R25): the Plague Rat Lord, a seasonal elite, rides the outbreak.

## 5. Numbers

- One outbreak a year, about 25 days long, in autumn or winter. The start node comes from dayHash.
- The spread is 20% of sickness along roads.
- Gate threshold 30: +15% foe HP and +10% raise chance.
- Village deaths 1-3 a day. A cure removes 30 sickness, and a burial adds +3 standing.
- Target: the full bot's gates move less than 2 points over the outbreak. Raises go up 5-10% during it. Village standing drops
  ~20 unless the bot cures.

## 6. Save

`S.plague={day, src, sick:{node:n}, q:{road:until}, end}`. A fixer clamps sickness to 0-100, drops unknown nodes, and deletes
the plague when it is over.

## 7. UI, Turkish, Codex, titles

- The valley map shades sick nodes (green to black) and marks quarantined roads.
- A plague line on the Gates and Town tabs.
- Dawn notices for spread, deaths and closings.
- A Codex page "Plague season".
- Four titles: Plague Doctor (cure 5 times), Bringer of Pestilence (spread it 3 times), Gravedigger of the Valley (bury 30),
  Quarantine Warden.
- All new strings get Turkish.

## 8. Tests

- The outbreak day and node are seeded and fall only in autumn or winter.
- Spread follows the roads, with weather factors.
- Thresholds apply to gates, villages and town.
- Every answer works: quarantine, cure, burn and spread.
- Siege and crypt ties.
- The save round-trips.
- The off-switch leaves Math.random untouched.

## 9. Bot policy

The full bot cures villages with standing over 0, quarantines the road to the town when town sickness passes 20, and
raises Plague-touched bodies only into the Reserve. Off-switch `"off":["plague"]`.

## 10. PR split

- PR A: the outbreak, the spread, the thresholds, the map shading and the save.
- PR B: answers, god, form and research ties, the Plague Rat Lord, titles and the Codex.

## 11. Risks

A plague can make a village close for good if the bot neglects it. It must reopen when the plague ends. Plague-touched
traits must not stack with Blight into a new wall: Blight from the plague caps at one stack.
