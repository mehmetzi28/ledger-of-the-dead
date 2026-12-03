# R34. Bone steeds: a mount raised from the valley's beasts

**Priority** P5 (phase 6, new system). **Size** L. **Needs** R19 (the valley map and the wolf den); R22 (the Bone
Workshop) and R12 (actives) make it deeper.
**Pillars served**: 1 (the army is the character), 5 (the valley is a place), 3 (read the fight).
**Closes** G42.

## 1. Why

Travel on the valley map costs watches (R19). The full bot spends ~17% of its watches on roads, above the 10-15% target.
The hero also has nothing of their own that grows the way a minion does. A **steed**, raised from a beast's body, cuts
travel, rides into battle with one action of its own, and grows. That gives the map, the den and the hero a shared
project.

## 2. Raising a steed

- Steeds rise from **beast bodies**: wolves from the den (R19), boars, stags, and later the Wyrmling's hatch (a secret
  master's drop). The Stable, a new building (Charnel Yard L3), holds one steed, or two at Stable L3.
- Raising one costs the body plus bone dust. It uses the same raise roll at +20% (the Stable's bones are kind).

## 3. What a steed does

- **Travel**: +1 map step per watch (MAP_STEP 3 becomes 4). A wyrm steed instead crosses the Ford and the marsh freely.
- **Battle**: the steed stands in the **back row** beside the hero. It has one action a turn, chosen from its kind:
  - wolf: a bite on the weakest foe;
  - boar: a charge that staggers a vanguard;
  - stag: a guard that takes the next blow aimed at the hero;
  - wyrm: a breath against the whole front row.
- **Growth**: steeds gain XP like minions (half rate) and evolve at levels 15 and 35 (R12 looks). Barding, made at the
  forge from Tower trophies, adds armour and a second action every 3 turns.
- **Loss**: a steed that falls is **lame** for 2 days, not shattered. If it falls three times in one run, it is gone.

## 4. Connections

- **Map** (R19): faster travel; mounted encounters (a highwayman ambush targets the steed).
- **Workshop** (R22): bone barding. A construct part (a steed head) gives its kind's action to a construct.
- **Pit** (R27): a steeds' race each week (betting with pit tokens).
- **Seasons** (R25): snow slows non-wyrm steeds (-1 step).
- **Research** (R30): the Logistics node "Bone Roads" adds +1 step for a mounted hero.
- **Scars** (R28): the Thrown Rider scar, from a death while mounted (bane: -5% DR; boon: +1 step).

## 5. Numbers

- +1 step a watch.
- A steed's action is ~15% of the army's average hit at its level (wolf), with others in proportion.
- The guard takes 50% of one blow.
- Target: the full bot's watches on roads fall from ~17% to 11-14%. Gates move 0-1 point, and the Tower and Rift move less
  than 1 floor or depth.

## 6. Save

`S.steeds=[{uid, kind, lvl, xp, barding, lame, falls}]` and `S.ride` (the uid ridden). A fixer drops unknown kinds and
clamps levels.

## 7. UI, Turkish, Codex, titles

- A Stable card on the Town tab (raise, ride, barding, rest).
- The steed shown in the battle's back row with its action button.
- A map line showing steps per watch.
- A Codex page "Bone steeds".
- Four titles: Rider of Bones, Wyrm Rider, Unhorsed (lose a steed), Winged Courier (cross the valley in one watch).
- All new strings get Turkish.

## 8. Tests

- Raising needs a beast body and the Stable.
- Steps per watch, with snow and the wyrm's crossings.
- Each kind's action.
- Lameness and loss.
- Barding, XP and evolution.
- The save round-trips.
- The off-switch keeps the map's old step count.

## 9. Bot policy

The full bot builds the Stable when the Yard reaches L3, raises the first wolf from the den, rides it everywhere, and buys
barding after its forge needs are met. Off-switch `"off":["steeds"]`.

## 10. PR split

- PR A: the Stable, raising, riding and travel, the battle action and the save.
- PR B: growth, evolution, barding, the race, the workshop and scar ties, titles and the Codex.

## 11. Risks

- A steed action is one more source of damage, so keep it small or alpha-strike gets worse.
- The guard must not stack with the Soul Tether into near immunity: the guard applies only when the front row has
  fallen.
