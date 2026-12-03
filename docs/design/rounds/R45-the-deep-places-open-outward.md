# R45. The deep places open outward: the Rift, the Tower, the Trials and the abbey

**Phase** 6 (connect and polish; no new systems). **Closes** G54. **Size** L.
**Pillars served**: 7 (a long game with a destination), 5, 2.
**Depends on**: R33 (shards and abyssal trophies), R34 (the map), R38 (when each place opens).

## 1. The problem, measured

Four places are "the deep end" of the game. Each pays well but feeds very little back into the valley:

| Place | Module | What it pays today | Player systems it never touches (pair count) |
|---|---|---|---|
| **The Rift** (R9) | `game-rift.js`, `game-skills-market.js` | shards, Riftborn gear, sigils, a weekly dive | 24 of 30: abbey, appr, crypt, exp, garden, lines, map, nemesis, pit, research, spirit, villages, wx... |
| **The Hell Tower** | `game-runs.js`, `TW` | floors, wardens with signatures, Tower trophies (`t:`), runes, the abbey key | the Tower lives in the core; its pay is trophies and gold |
| **Trials** (R7) | `game-rival-trials.js` | a weekly score per gate; at par (`TRIAL_PAR` 8) once a week, hearts of the gate's boss | appr, crypt, exp, nemesis, pit, villages, map |
| **Vane Abbey** (R3) | `game-abbey.js` | the Scriptorium's blessing, the Hunger, the Scribe's Regalia (3 pieces), the endings | 19 of 30: brew, crypt, exp, garden, lines, pit, research, rift, roads, scars, spirit, wx... |

A player who loves the Tower climbs alone. The Rift's folds never touch a gate. Nobody in the valley hears that you
beat the Hunger.

Hook names in the tables are today's call sites where they exist; names that don't exist yet (for example `mapSite`) are working
names the PR replaces with the real call site.

## 2. The Rift leaks

| Link | Rule | Hook |
|---|---|---|
| **Fold doors** | after a dive that reached a new weekly best, one gate (`dayHash` of the week) gets a **fold door** for 3 days: a door that leads to one Rift room at the gate's level, with the week's sigil. It drops Riftborn gear at `RB_DROP` and a shard | `rollDoors`, `rbDrop` |
| **Rift-touched bodies** | a body raised from a Rift room (today: Rift kinds raise normally) carries a *Fold-touched* corpse condition: +5% damage in the Rift, -5% elsewhere, +10 to raise. It is shown on the minion's story (R35) | `CORPSE_CONDS` |
| **Guardians on the map** | a Rift guardian that wipes your dive steps out onto the map for a week as a roaming elite at the Rift's mouth (`cr` node). Beating it there pays its shard twice | `mapSite` |
| **Villages and the Rift** | a dive deeper than 20: Saint Aldric's -3 standing (the sky tears over them), Greyhollow +3 (the miners sell you Riftstone tools) | `stand` |
| **Research** | each new sigil learned pays 3 RP (`RS_SRC.sigil`) | `rsGain` |

## 3. The Tower's floors reach the town

| Link | Rule |
|---|---|
| **Warden trophies as frames** | a Tower trophy (`t:`) can be a construct frame of tier `floor/25` (Workshop, R22), so a Tower climber builds constructs |
| **Milestone floors** | floors 25, 50, 75 and 100 each post a Board contract (R32) for the town: "Bring a warden's trophy" (pay: a building's upkeep paid for a week) |
| **Apprentice climb** | today an apprentice's `climb` task climbs (`APPR_CLIMB` 30). Now each 10 floors they climb also count as one floor of yours toward the abbey key, up to 10 floors |
| **The Pit** | the Tower's warden signatures (`WARDEN_SIG`) appear in the Pit's Iron rank as champions' moves after you have beaten that warden |

## 4. Trials teach the valley

| Link | Rule |
|---|---|
| **Par pays the village** | a Trial run at par gives +5 standing to the village nearest its gate (they heard of the clean work) |
| **Apprentices study Trials** | an apprentice on *Study* who studies a kind from this week's Trial gate gains double study |
| **The crypt** | a gate's Trial best under par lets you set that gate's boss as a crypt trap: *Boss echo* (once a raid, the boss's first move at 50%), 1 per crypt |
| **Expeditions** | a gate with a par Trial this week: squads there are 5% likelier on every step (you know the ground) |

## 5. The abbey answers

| Link | Rule |
|---|---|
| **The Scriptorium's crossed-out name** | the name you cross out (`r.crossed`) goes into the Memorial with its own headstone, *Unwritten*, and its kind's bloodline gains an ancestor counting double (R35) |
| **The Hunger beaten** | the Inquisition hears: the next siege is 1 tier lower; the villages hear: +10 standing with all three |
| **The Regalia** | a full Scribe's Regalia (3 pieces) makes study pay +2 RP and lets the Purse page (R33) show exact sink values |
| **Abbey trophies** | the abbey's rooms drop trophies of its kinds that can be brewed (brewing has no abbey ingredients today) and sewn into parts |
| **Spirits** | the Hunger's echoes, beaten, each leave a spirit of the minion it wore (a spirit of your own fallen: R46 reads it) |

## 6. Code plan

| File | Change |
|---|---|
| `game-rift.js` | fold doors (`S.rift.fold = {g, until, sig}`), roaming guardian, sigil RP |
| `game-runs.js` | fold door rooms; `CORPSE_CONDS.fold` |
| `game-workshop.js` | Tower trophies as frames |
| `game-board.js` (R32) | the milestone contracts |
| `game-rival-trials.js` | par effects |
| `game-crypt.js` | the boss echo trap |
| `game-abbey.js` | the crossed-out headstone, the Hunger's news, abbey trophies |
| `game-pit.js` | warden moves for Iron champions |

## 7. Save

`S.rift.fold`, `S.map.rg` (a roaming guardian), `S.crypt.echo` (the boss echo trap's gate). The loaders default.

## 8. Tests (`tests/groups/98-deep-places.js`)

1. A new weekly best opens one fold door for 3 days, and its room uses the week's sigil.
2. Fold-touched bodies get the condition only from Rift rooms.
3. A roaming guardian appears after a wiped dive and leaves after a week.
4. Tower frames by floor; milestone contracts post once each.
5. Each Trial par link fires only at par, once a week.
6. The abbey links fire once per cycle.
7. Save round trip.

## 9. Bot and balance

| Number | Target |
|---|---|
| Gates, Tower, sieges | within noise of R31 |
| Rift depth (full) | +0 to +1 |
| Fold doors taken per bot | 3-8 |
| Pair count | the Rift touches 8+ more systems; the abbey 6+ more |

## 10. Acceptance

- [ ] The Rift, the Tower, Trials and the abbey each feed the valley in at least four places.
- [ ] Bots within noise.
