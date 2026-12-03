# R35. The Throne Ascendant: an endgame that keeps the last gate alive

**Priority** P5 (phase 6, rework). **Size** L. **Needs** R3 (the seventh gate and the ending), R10 (ascension); R31's
measurements show the gap.
**Pillars served**: 2 (choices with costs), 3 (read the fight), 7 (a game that lasts).
**Closes** G43.

## 1. Why

R31 found that the bots farm the Throne of Ash (S) 10-16 levels over its Recommended level. That farm is 40-50% of all their
runs, cleared 96-98%. In those runs, foe attack barely matters. The last gate becomes a chore with no tension, and
the overall clear rate stays near 91% whatever the tuning. Real players do the same thing: once S is beaten, the
game's middle (days 40-100) is spent where nothing can kill you. An endgame layer is needed. It must keep S dangerous and rewarding for a hero who outgrows it, without punishing anyone for growing.

## 2. Ash Tide

- After the first S clear, the Throne gains an **Ash Tide** meter from 0 to 10.
- Each S clear at more than 6 levels over its Recommended level raises the Tide by 1. Each day without an S run lowers it by 1.
- Each Tide point adds **+12% foe HP and attack** in S, and **+10% gold, XP and trophy rolls** there.
- The gate card shows the Tide and its "next run" strength, so the risk is always readable.
- At Tide 10, the run's boss room holds the **Ashen King Awakened**, a three-phase boss with a kit of his own (ash storm,
  crown of cinders, the throne's call). He drops an Ash Crown shard. Five shards forge the **Ash Crown**, a unique with a
  build-defining power.

## 3. Ash Rites (the player's dial)

At the Throne, before a run, you may choose one **Rite**. A Rite adds a rule and its reward instead of Tide:

| Rite | Rule | Reward |
|---|---|---|
| No Retreat | you cannot leave mid-run | +25% XP |
| Bare Bones | no potions | +1 trophy roll |
| The King's Court | +1 elite per room | +1 heart chance |
| Ashfall | rooms burn (5% max HP a turn) | +30% gold |

Rites stack with the Tide (at most 2 Rites).

## 4. Connections

- **Ascension** (R10): New Game+ starts the Tide at 2. The Hungry Ledger rule doubles how fast the Tide rises.
- **Research** (R30): a Warfare node "Read the Ash" shows the next Tide room's kit in advance.
- **Contracts** (R32): the Ash Crown boon becomes a Tide-skipping contract.
- **Titles and collection**: Ash Crown, Tide 10, King slain three times.
- **Music** (R17): the Throne's theme gains a layer per 3 Tide.

## 5. Numbers

- Tide 0-10. A point rises per S clear over +6 levels and falls 1 a day away.
- Each point gives +12% foe stats and +10% rewards.
- The Ashen King appears at Tide 10.
- Target: the market bot's S farm clears ~85-88% at the Tide it settles at (it farms until losses push the Tide down).
  The overall market clear rate moves from 91% toward 87-88%. The full bot does not drop below market on S. The Tower
  and Rift move less than 1 floor or depth. The Recommended level is unchanged (Tide 0).

## 6. Save

`S.tide`, `S.tideDay`, `S.ashShards`, and `S.run.rites`. A fixer clamps the Tide to 0-10 and drops unknown Rites.

## 7. UI, Turkish, Codex, titles

- The Throne's card shows the Tide pips, the next run's multiplier and Rite toggles.
- The Ashen King has a boss card and a BOSS_CUE for each of his moves (R17 rule).
- A Codex page "The Throne Ascendant".
- Four titles: Tide-Walker (Tide 5), King-Breaker (slay the Ashen King), Crowned in Ash (forge the Crown), Rite-Bound (all four
  Rites in one run).
- All new strings get Turkish.

## 8. Tests

- The Tide rises and falls by the rules, and only after the first S clear and above the level margin.
- The multipliers apply to S only.
- The King appears at Tide 10. Shards and the forge.
- Rites' rules and rewards.
- The save round-trips.
- The off-switch keeps S as before.

## 9. Bot policy

- The market bot never picks Rites. It goes back to S whenever S is its best gate (as now), so the Tide finds its own level.
- The full bot picks Bare Bones when it holds no potions, and stops at Tide 8 unless its last 5 S runs were all clears.
- Off-switch `"off":["tide"]`.

## 10. PR split

- PR A: the Tide, its multipliers and rewards, the gate card and the save, with a bot re-measure.
- PR B: the Ashen King, shards, the Crown, the Rites, titles, the Codex and music.

## 11. Risks

- A falling Tide must never trap a player. Losses push it down, and a day away lowers it, so a struggling player always
  meets Tide 0 again.
- Rewards at high Tide must not outrun the gold sinks (G10): they come mostly as hearts and trophies, not gold.
