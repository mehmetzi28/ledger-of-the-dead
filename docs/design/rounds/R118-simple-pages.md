# R118. Simple pages

**Status** (2027-01-01): **built** (#345), as written here. No rule, number, random roll or save field is new.
Section 1 is as it stands since #348 (version 2027.1.6).

**Goal.** The three places that asked for the most reading say it with pictures: the page after a won room, the night of a siege and the
guide's card. Whatever left the page is on hover, and every press is still there.
The counts are of the first build; the won room shows more numbers now.

| Page | Words before | after | Buttons before | after |
|---|---|---|---|---|
| A won room | 451 | 68 | 43 | 17 |
| A siege night | 564 | 56 | 45 | 20 |
| A guide card | 32-39 | about 20 | | |

## 1. The page after a won room

Data: `ui_screens.raiseHTML` with the pieces in `game/screens.gd` (`win_place`, `fallen_place`, `event_place`, `doors_place`, `spoil_place`,
`spoil_notes`, `army_fold`); drawing: `scripts/screens.gd`.

**Why it changed** (#348): Mehmet played it and said it had been simplified too much; what he missed after a won room was the numbers and stats. The words stayed few, the numbers came back
into view: [16](../systems/16-presentation.md), "Few words, but the numbers stay". From the top:

1. **The road and the gains**: the run's rooms as pips, then XP (and how much is left to the next level), a level gained, gold, each trophy by
   name and number, and your health and mana.
2. **The fallen**: each body's face in a ring of its chance, its name, one *Raise* button with chance and mana. Salts (with the chance they give), releasing its
   spirit and the embalmer's jar are small signs beside it. Under them **what would rise** (`risen`): rank, role, level, attack and health, how it died with its percent, and the
   traits it brings (`_brings`). A trait still to be drawn is left out, so what rises is this or a little better. With one or two bodies the face is larger and a trait says what it does.
   The heading holds *Raise the best* and how many Grave Salts you have. With a full army it says how full (8/8), shows your weakest in the same numbers with
   *Release* (it asks twice), holds each body's attack and health against it in green or red, or offers to raise all to the Reserve.
3. **What happened between rooms**: a sign, a name, its choices; the story on hover.
4. **The way on**: the doors as cards with the faces behind them, or one main button (the gate, the necropolis, up or down). Above the doors, the health and mana
   you get back on the way.
5. **The spoils**: the piece's kind and how many of its set you wear, each of its numbers with the change from the piece you wear in green or red, a set bonus won or lost, the one thing it
   does besides, and the press to wear it. That press is gold when the piece is of a higher tier and nothing gets worse. The full card on hover.
6. **Your army**, the whole army page, folded.

**Found on the way, and fixed**: the difference between two pieces left out set bonuses, here, in the bag and on the market (the last two older); all three now ask `swap` in `ui_panels.gd`,
which works it out from a copy of what you wear. One stat could show twice. The boss door named the ordinary healing before the first gate is won, though you meet that boss rested.
Ten trophies had no Turkish name.

## 2. The night of a siege

**The field** is your town from above, by moonlight, with the living camped on the road you choose (`inside.world` gives the town's scene for the
mode `siege`; the light is the siege hour, `DAYLIGHT[4]` in `arena.gd`). Another road sends their men running round the walls to it, and the tents go
up there (`folk._host`). A gold ring stands round the building you guard; pressing a building guards it. To the wall, the view fades.

**The page** (`screens.siege_night`, drawn by `_siegen`): the tier and *Man the walls*; the waves as small faces; the three roads with their pay and
one line on what the chosen one does; the guarded building and the two places on the wall, which open one drawer of tiles at a time; the buildings
that help tonight and the five works as signs (a flame on the one burnt tonight, a work lit once built); what holding and falling bring. The Purge comes by
every road, so it has no road tiles; with a building in ruins there is none to guard.

## 3. The guide's card

A card is a strip of signs, a title, one line and one word button. `card()` in `game_guide.gd` gives it:

| Field | What it is |
|---|---|
| `t` | the title, four words at most |
| `s` | the line; written by hand, twelve words at most |
| `pics` | the strip: signs `[kind, name]` with a joint between each two: `"->"`, `"+"` or `","` |
| `m` | the full text, for the hover |

The kinds: `rec`, `cb`, `coin`, `vessel`, `own` and `crypt` are the pages' own signs; `page` a tab's sign, `key` a key cap (or the controller's),
`mark` a sign over a foe, `pack` a sign of the nights, `art` drawn in `scripts/guide.gd`. The cards made by hand are in `CARDS`; every other tip shows
its page's sign and the first sentence of its text, cut after the translation.

"?" in the corner shows the full text on hover and opens the Codex page where there is one. "x" ends the tips, and asks once more first.

## 4. Two things that were never seen

- **"Focus broken."** Stopping a gathering blow now shows a gold banner with the move's name, right after the blow that broke it (`breakCharge` sends
  the cue `broke`).
- **The hover card's plate.** It is solid now: `gothic.gd` had set it under a name the engine does not read.

## What the test found, and is fixed

- In a won room with doors, Enter and the controller's X ended the run and lost the bodies. Older than this round; there they do nothing now.
- A building in town answers the pointer with its own shape, not with a neighbour's box (`_clickable_as_seen` in `scripts/world.gd`).
- The role badge on every face has the role's colour (`ROLE_HEX` in `game/ui_icons.gd`).
- On a siege night the controller picks buildings too.
- The guide's "Raise one" waits until a body can be raised.

## Left out

- A night loaded from a save: done in [R119](R119-days-feed-nights.md).
- The town page's siege strip, the page after a fall, the night's own pages and the dawn stay as they are. No new models.
