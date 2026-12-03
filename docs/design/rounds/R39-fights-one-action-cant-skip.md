# R39. Fights one action can't skip: the top of the curve

**Phase** 6 (connect and polish; no new systems). **Closes** G48, the rest of G2. **Size** L.
**Pillars served**: 3 (read the fight), 1.

## 1. The problem

R1 gave foes kits and R2 gave bosses moves, so gate rooms last a few actions and deaths come from boss moves rather
than one-shots (R31's hit-size probe). At the top of the curve, a late army still wipes a wave before it acts:

- Siege tiers 3-5: R31 had to push `STIER_K` to 6/7/8.5 before the waves could act at all. Waves that strong punish
  armies that aren't wiping them in one action.
- The Purge was won 100% by bots (R14).
- Crypt raids needed `CR_POW` 1.7. They auto-resolve, so the player never reads them.
- The Pit's bouts resolve on their own (`pitSim`), with one order before the bout.

Bigger multipliers turn into walls (lesson 3). These fights need **rules** that an army can't skip with one big action.

## 2. Rules to add to existing fights

| Fight | Rule (reusing existing mechanics) |
|---|---|
| **Siege waves, tier 3+** | *Ranks*: each wave enters in two ranks; the second rank arrives at the start of turn 2 whatever happened to the first (a one-action wipe meets a fresh rank). *Banner*: a Relic Bearer's banner (R14) makes foes in its wave ignore the first lethal hit once while it stands |
| **Tier bosses** | each siege boss gets R2's *phase at 50%* with a hard **phase gate**: damage past 50% in one action is held at 50% until the boss acts once (the boss always shows its twist) |
| **The Purge** | five waves become three waves of two ranks each, plus the Grand Inquisitor with two phase gates (66%, 33%); *Absolution* heals only the current rank |
| **Crypt raids** | the band moves room by room; traps and posts act **before** the band in their room (initiative), so the layout matters more than raw strength; `CR_POW` comes back down toward 1.2 |
| **Pit bouts** | 3v3 bouts give the hero one order per turn (R27's spec), on a fast stage view, with a "resolve at once" toggle for players who prefer it |
| **Gate boss rooms, Brutal/Nightmare** | the boss's adds (R2) arrive at turn 2 as a second rank, so a boss room always has a second beat |

The phase gate is the core rule: it guarantees every boss shows its twist (pillar 3) without raising HP.

## 3. Targets

- Siege waves tier 3-5: 2-4 player actions each at the bot's level (measure actions per wave); held 80-87% with
  `STIER_K` back below ~3.
- The Purge: 70-80% won by the full bot.
- Crypt raids repelled 80-85% with `CR_POW` near 1.2; layout matters (a default layout vs the bot's own: at least 8
  points apart).
- Pit: bot win rate per rank unchanged within 5 points; average bout length 4-8 turns.
- Gate boss rooms on Brutal/Nightmare: 3+ actions at the Recommended level.

## 4. Save

None beyond run state (`e.rank2`, `e.pgate`). The Pit's turn-by-turn bout is UI over the existing simulation (`pitSim`
gains a step mode).

## 5. Tests

`top-fights`: second ranks arrive on turn 2; phase gates hold damage at the threshold until the boss acts; the Purge's
structure; crypt initiative order; Pit step mode equals the instant result for the same seed.

## 6. Bot and balance

Re-tune `STIER_K`, `CR_POW` and the Purge after the rules land (expect large drops in the multipliers). R31's bands are
the targets.

## 7. Risks

- **Phase gates feel cheap**: they're shown on the boss bar as a lock icon with the reason ("it will show its twist").
- **Slower sieges**: at most one extra beat per wave.
