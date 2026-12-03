# R36. Minion voices: an army that speaks and remembers

**Priority** P5 (phase 6, presentation and depth). **Size** M. **Needs** R12 (name lines, kill counts), R17 (cues);
R23 (bloodlines), R27 (the Pit) and R13 (nemeses) give it things to say.
**Pillars served**: 1 (the army is the character), 7 (moments worth remembering).
**Closes** G44.

## 1. Why

Minions have names, kill counts, bonds, lines of descent and scars of battle, but they never speak. The army is the
game's main character (pillar 1), yet it is silent. Short voiced lines at key moments make a minion's history readable at a
glance. They also give the late game (a hundred minions in the Memorial) a reason to care which one stands in front.

## 2. Voices

- An evolved minion (stage 2 or later) has a **voice**: one of eight temperaments, picked from its kind and its first trait.
  The temperaments are grim, proud, hungry, pious, mad, loyal, mocking and silent.
- **Moments**, each with 3-6 lines per temperament:
  - entering a gate it has died in before (as a body);
  - meeting its own kind's living;
  - its 100th kill;
  - a bonded partner falling;
  - a nemesis seen;
  - the Pit's final;
  - before it retires to the Yard;
  - a minion that rose from a garden or a bloodline greeting its ancestor in the Memorial.
- Each run may show at most one line per room, as a speech bubble over the minion (R17's floating text). Line choice comes
  from dayHash, never Math.random.

## 3. Moods (the small rule)

- Each voiced minion has a **mood** from -3 to +3. It rises with kills, wins and the Pit, and with being fielded. It falls when
  the minion is benched for long, when its bond partner shatters, or when the hero takes a dark form it hates (a pious minion versus the Lich).
- Mood +3: +5% damage. Mood -3: a 10% chance a turn to hesitate (skip its action), shown in its line.
- Moods drift back toward 0 over days, so nothing is permanent.

## 4. Connections

- **Bonds**: bonded pairs speak to each other. A bond forms faster between minions whose temperaments match.
- **Lines** (R23): a descendant's first line names its ancestor.
- **Memorial**: the last line of each fallen minion is kept on its headstone.
- **Apprentices** (R24): a defecting apprentice's minions say why they follow.
- **Turkish**: every line gets a Turkish line. This is the largest string batch of any round, so lines are written short.

## 5. Numbers

- 8 temperaments × 8 moments × ~4 lines is ~256 lines.
- Mood ±3 gives +5% damage at most or a 10% hesitate chance at least.
- Target: gates move less than 1 point for the full bot, which keeps fielded minions happy.

## 6. Save

`m.voice` (a temperament id), `m.mood` (deleted at 0), and `m.last` (the last line, kept only for the Memorial). A fixer
drops unknown temperaments.

## 7. UI, Turkish, Codex, titles

- Speech bubbles in battle.
- A minion card shows its temperament and mood.
- The Memorial shows each headstone's last line.
- A text-size-aware bubble length.
- A Codex page "Voices of the dead".
- Three titles: They Speak (hear 50 lines), A Happy Host (five minions at mood +3), The Last Word.
- All lines get Turkish.

## 8. Tests

- Voices are assigned only at stage 2, and are deterministic.
- Each moment fires once, under its condition.
- Moods move and drift, and hesitation never stops a whole army.
- The save round-trips.
- Every line has Turkish.
- The off-switch is silent and has no moods.

## 9. Bot policy

The full bot ignores voices but keeps the mood rule (it fields its best minions, so moods stay high). Off-switch
`"off":["voices"]`.

## 10. PR split

One PR: the round is mostly text and a small rule.

## 11. Risks

Too many bubbles become noise, so keep the cap at one per room and add a setting to hide them. The hesitation must not
become a hidden loss: it is always said aloud.
