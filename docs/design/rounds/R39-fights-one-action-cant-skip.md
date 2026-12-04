# R39. Fights one action can't skip: the top of the curve

**Phase** 6 (connect and polish; no new systems). **Closes** G48, the rest of G2. **Size** L.
**Pillars served**: 3 (read the fight), 1.
**Depends on**: R34 (the nemesis in the siege's last wave; the arch-nemesis in the crypt). Both get the new rules too.

## 1. The problem, measured

R1 gave foes kits and R2 gave bosses moves, so gate rooms last a few actions. Deaths come from boss moves, not
one-shots (R31's hit-size probe: every hero death in a gate came from a boss move). At the top of the curve, though, a
late army still wipes a wave before it acts:

| Fight | Code | What R31 measured | What it took |
|---|---|---|---|
| Siege tiers 3-5 | `siegeWaveList` scales every foe by `STIER_K` = [.85, 1.65, **6, 7, 8.5**] | held 97-100% at the old 1.5-2.2x; tiers began to bite only past ~4x | multipliers of 6-8.5x, which is a wall for armies that can't wipe a wave (lesson 3) |
| The Purge | tier 5, `ROADS.all` (+1 foe a wave), 5 waves, the Grand Inquisitor in two phases | won 100% by bots in R14 | |
| Crypt raids | `crSim` resolves on its own, room by room; traps fire as the band enters, then the posts fight | repelled 88-90% at 1.0 | `CR_POW` 1.7 on top of each band's own power |
| Pit bouts | `pitSim`: up to `PIT_TURNS`, one tactic before the bout | | the player gives one order and watches a log |
| Gate boss rooms, Brutal and Nightmare | the boss phases sooner (`BRUTAL_PHASE`) | rooms still end in 1-2 actions at the Recommended level | |

Bigger multipliers turn into walls. These fights need **rules** that one big action can't skip.

## 2. The core rule: the phase gate

A boss's second phase is `checkPhase` (`game-phases-town.js:13`). It runs *after* damage, so one big action can take
a boss from full HP past 50% and on to 0 without its twist ever showing.

**The phase gate.** While a boss has a second phase still to come (`e.abil && !e.phase2`), damage from **one action**
that would take it below `phaseAt() x maxHp` is held at that line (`e.hp = ceil(maxHp x phaseAt())`, and `e.pgate = 1`).
The gate lifts when the boss acts once. Then `checkPhase` runs as today, the twist (`bossTwist`) shows, and damage flows
normally.

- On the boss bar, a held boss shows a **lock** at the phase line, with the reason: "It will show its twist."
- Overkill isn't stored: damage past the line is lost.
- Applies to: siege tier bosses, the Purge's Grand Inquisitor (two gates, below), gate bosses at Brutal and Nightmare,
  the Tower's wardens from floor 50, and the Rift's guardians. Hard and Normal gate bosses don't get it (new players
  shouldn't hit a wall at the Rat King).
- Doesn't apply: when the boss is already in phase two, or to bosses without a kit (`!e.abil`).

The phase gate guarantees every boss shows its twist (pillar 3) without raising its HP.

## 3. Rules for each fight

### 3.1 Siege waves, tier 3+: ranks

Each wave enters in **two ranks**. `siegeWaveList` splits the wave's tokens: vanguards and the boss in rank 1, the rest
in rank 2 (at least one foe in each). Rank 2 arrives **at the start of turn 2**, whatever happened to rank 1, so a
one-action wipe meets a fresh rank. A wave ends when both ranks fall.

| Tier | Ranks | Rank 2 holds |
|---|---|---|
| 1-2 | one (today) | |
| 3 | two | strikers, hexers, menders |
| 4 | two; the Hound Master's hounds come as rank 2's first foes | |
| 5 / the Purge | two; see 3.2 | |

**Banners.** A Relic Bearer (`SIEGE2_FOES.relic`, from tier 3) raises a banner while it stands: foes of its rank ignore
the **first** lethal hit once each (the hit leaves them at 1 HP). Kill the bearer first and the banner falls. This
reuses R14's banner effect (`bn_*`) in reverse.

### 3.2 The Purge

| Today | After |
|---|---|
| 5 waves, +1 foe each (`ROADS.all`) | **3 waves of two ranks each**, +1 foe in rank 2 |
| the Grand Inquisitor in two phases | the Grand Inquisitor with **two phase gates**, at 66% and 33%; each opens a twist (*Absolution*, then *The Last Rite*) |
| *Absolution* heals the wave | *Absolution* heals only **the current rank** |

A Purge then lasts about 9-12 player actions at the bot's level, and the Inquisitor is the fight's last beat.

### 3.3 Crypt raids: initiative

`crSim` changes the order inside each room:

1. Traps fire as the band enters (as today).
2. **Posts act before the band** in rooms where they hold **initiative**. Initiative goes to vaults (as today), stairs
   (one intruder at a time), and any room whose posts' total level is above the band's.
3. Otherwise the band acts first.

This rewards the layout (where posts and traps sit) over raw strength. `CR_POW` comes back toward **1.2**.

**Layout matters, measured.** A probe runs the same raids against (a) `crAutoPost`'s layout and (b) the bot's own
"vaults and stairs first" layout. They must be at least 8 points apart in repel rate. If not, the initiative rule is too
weak.

### 3.4 Pit bouts: step mode

`pitSim` gains a **step mode**: `pitStep(state, order)` runs one turn with the player's order for that turn (*focus* a
target, *guard*, *mend*, *fury*, or *hold*). The bout shows on a fast stage view (R17's stage, foes on the right). A
toggle, "Resolve at once", keeps today's one-tactic auto bout. With the same seed and the same order each turn, the step
mode gives the same result as `pitSim`, and a test checks it.

The 3v3 tournament bouts get step mode by default. The 1v1 ladder keeps auto.

### 3.5 Gate boss rooms, Brutal and Nightmare: the second beat

The boss's adds (R2's summons, for bosses that have them) come at turn 2 as a **second rank**, in place of the
`summons` move's first use. Bosses without adds get one add from their gate's mob list. A boss room then always has a
second beat, and with the phase gate, a third.

## 4. Targets

| Fight | Target | Measured how |
|---|---|---|
| Siege waves, tiers 3-5 | 2-4 player actions per wave at the bot's level | the bot counts actions per wave |
| Sieges held | 80-87%, each tier 75-95% | with `STIER_K` back below ~3 for tiers 3-5 |
| The Purge | 70-80% won by the full bot | |
| Crypt raids repelled | 80-85% | with `CR_POW` near 1.2; layouts 8+ points apart |
| Pit | bot win rate per rank within 5 points of today | average bout 4-8 turns |
| Gate boss rooms, Brutal/Nightmare | 3+ actions at the Recommended level | the bot counts actions per boss room |
| Phase gates | every gated boss shows its twist in 100% of fights it survives one action of | tally `pgate` vs `rph_*` |

## 5. Save

None beyond run state: `e.rank2` (foes waiting for turn 2), `e.pgate` (held at the line), and the Pit's step state while
a bout is open (`S.pit.step`, dropped if the save loads outside a bout).

## 6. Code plan

| File | Change |
|---|---|
| `game-runs.js` | the phase gate in the damage path on foes (`hurtFoe`), lifted in the foes' turn |
| `game-phases-town.js` | `checkPhase` reads `e.pgate`; the Grand Inquisitor's second gate |
| `game-siege2.js` | `siegeWaveList` returns `{r1, r2}`; the spawn brings in `r2` on turn 2; the banner rule; the Purge's three waves |
| `game-crypt.js` | `crSim` initiative; `CR_POW` |
| `game-pit.js` | `pitStep`, step state, the stage view hooks |
| `game-boss-kits.js` | adds as a second rank at Brutal/Nightmare |
| `ui-screens.js` | the lock on the boss bar; the incoming-rank marker ("Rank 2 arrives next turn") |

## 7. Tests (`tests/groups/98-top-fights.js`)

1. Second ranks arrive on turn 2 whatever happened to rank 1, and a wave ends only when both have fallen.
2. The phase gate holds damage at the line until the boss acts, then the twist shows. Overkill is lost. It isn't on Hard
   or Normal gate bosses.
3. The Grand Inquisitor's two gates at 66% and 33%. *Absolution* heals the current rank only.
4. Relic banners: the first lethal hit per foe leaves 1 HP while the bearer stands.
5. Crypt initiative order per room type and per level comparison.
6. Pit step mode equals the instant result for the same seed and orders.
7. Brutal/Nightmare boss rooms: the second rank at turn 2.

## 8. Bot and balance

Re-tune after the rules land. Expect large drops in the multipliers:

1. Sweep `STIER_K` for tiers 3-5 over [1.5, 2, 2.5, 3] with the ranks on.
2. Sweep `CR_POW` over [1.0, 1.2, 1.4] with initiative on, and run the layout probe.
3. Purge: the Inquisitor's HP factor `SBOSS_F` only if the Purge is outside 70-80%.

All of it is measured on both seeds with 40 full bots. R31's bands are the targets. `"off":["ranks"]` and
`"off":["pgate"]` measure each rule's worth.

## 9. Acceptance

- [ ] `STIER_K` for tiers 3-5 is at or below ~3, with sieges held 80-87%.
- [ ] `CR_POW` is about 1.2, with layouts 8+ points apart.
- [ ] Every gated boss shows its twist.

## 10. Risks

- **Phase gates feel cheap.** They show on the boss bar as a lock with the reason, and they never add HP.
- **Slower sieges.** At most one extra beat per wave, and the Purge drops from 5 waves to 3.
- **Pit step mode is slow.** It is the default only for tournament bouts, and the toggle is remembered.

## As built (#84)

- **The phase gate** (`src/game-fights.js`, `fgHold` in `hurtFoe`, `pgLift` as each foe acts): damage from one action
  stops at the boss's phase line while its second phase is still to come, and the line lifts when the boss acts. It
  covers siege bosses from tier 3, the Rift's guardians, Tower wardens from floor 50 (`PG_TW_FLOOR`) and gate bosses at
  Brutal and above. The boss chip shows "Held at the line". `"off":["pgate"]`.
- **Ranks**: siege waves from tier 3 (`RANK_TIER`) split in two (`rankSplit`): the boss, vanguards and Shieldwalls in
  front, the rest at the start of turn 2; a wave ends only when both have fallen (`rankHeld`). The Foes header says
  "Rank 2 arrives next turn". A Relic Bearer's banner leaves a foe of its rank at 1 HP once. `"off":["ranks"]`.
- **The Purge**: 3 waves (`PURGE_TBL`) of two ranks, the Grand Inquisitor with gates at 66% and 33% (`GI_GATES`):
  *Absolution* (heals the current rank only), then *The Last Rite*.
- **Brutal and Nightmare boss rooms**: a second rank of adds at turn 2 (`courtSetup`).
- **The crypt**: the posts act first in vaults, on stairs, and where their levels outweigh the band's (`crInit`).
  `CR_POW` 1.2. The layout probe (auto layout against the bot's own) was not run: the bot builds only the auto layout.
- **The Pit turn by turn**: `pitSim` takes an order a turn; `pitStepStart`, `pitStep`, `pitStepAll`; tournament bouts
  offer "Fight turn by turn" first, and the same orders give the same result as the bout at once (a test checks it).
- **Not met: `STIER_K` at ~3.** It is 4/5/6 (from 6/7/8.5): at 3x tier 3 held 100%. Sieges hold 79-80%.
- **Not met: 2-4 actions a wave.** A wave takes about 5 turns, with the rules on or off.
- Numbers in 04-balance. Tests: `tests/groups/98-top-fights.js` (7), 1200 in all.
