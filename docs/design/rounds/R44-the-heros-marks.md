# R44. The hero's marks: scars, corruption, forms and runes in the valley

**Phase** 6 (connect and polish; no new systems). **Closes** G53. **Size** L.
**Pillars served**: 1 (the hero and the army are one story), 2 (every death is a resource), 5.
**Depends on**: R34 (nemeses, Pit and crypt links), R33 (where runes and RP go).

## 1. The problem, measured

Four systems mark the hero over a game, and each stays in its own corner:

| System | Module | What it does | Player systems it never touches (pair count) |
|---|---|---|---|
| **Scars** (R28) | `game-scars.js` | a fall may leave a scar (`SCAR_CH` 30%, always on a boss's first kill of that kind) with a bane and a boon, up to `SCAR_MAX` 5; healed at the Temple, deepened with 10 of its source's trophies, ritualized with a boss heart | 26 of 30, including crypt, pit, nemesis, villages, exp, rift, spirit, lines |
| **Corruption and the phylactery** (R21) | `game-phyl.js` | `S.player.corr` 0-100 with bands Clean / Stained / Marked / Hungering / Named; the vessel; Death's Door | 22 of 30, including crypt, pit, nemesis, exp, spirit, lines, rift |
| **Hero forms** (R21) | `game-phyl.js` (`FORMS`: Lich, Blood Lord, Bone Colossus, Choir Saint, Plague Herald) | a form at corruption 50, stage 2 at 75, apotheosis at 100 | the same: forms change combat only |
| **Runes** (R11) | `game-builds.js` (`RUNES`, `gainRune`) | one per active skill, dropped by Tower wardens, secret masters and Rift guards only; a duplicate crumbles into `RUNE_DUST` bone dust | 25 of 30 |

So a scar from a nemesis never mentions the nemesis. A Lich hero's crypt is no different from a Saint's. Runes come
only from three late fights and are wasted as dust.

Hook names in the tables are today's call sites where they exist; names that don't exist yet (for example `scarGive`, `vilVisit`) are working
names the PR replaces with the real call site.

## 2. Scars reach their source

| Link | Rule | Hook |
|---|---|---|
| **Nemesis scars** | a scar left by a nemesis's blow is named for it ("Gutter-Tooth's Bite") and stored with `sc.nem = id`. Slaying that nemesis **ritualizes the scar for free** (the bane is gone, as with a boss heart today) | `scarGive`, `nemSlain` |
| **Pit scars** | a Pit loss can't scar the hero (the hero doesn't fight), but a fighter that falls in a bout can carry a *Pit scar* trait on the minion: -5% HP, +10% damage, one per minion | `pitFight` |
| **Crypt scars** | standing watch in the crypt (R29) and falling there leaves a crypt scar whose boon is crypt-only (`place:'crypt'`: +15% damage in the treasure room) | `SCARS` place `crypt` |
| **Villages read scars** | a hero with 3+ scars is *Weathered*: Greyhollow gives +5 standing on each visit (they respect it); Saint Aldric's -5 on the first visit (they fear it) | `vilVisit` |
| **The bestiary reads scars** | each scar from a kind adds +10 bestiary points to that kind (you learned its blow the hard way) | `study` |
| **Spirits read scars** | a spirit of a kind that scarred you binds into a socket at +10% | `soEmp` |

## 3. Corruption reaches the spokes

Each band gets one spoke rule, as the bands already change sieges (50) and villages (50):

| Band | Spoke | Rule |
|---|---|---|
| Stained (25) | apprentices | Devout apprentices lose 1 loyalty a week; Cruel ones gain 1 |
| Marked (50) | the Pit | champions fear you: their attack -5% in your bouts; the crowd hates you: tournament gold -25% |
| Marked (50) | spirits | the spirit chance +5 points (the dead come to you) |
| Hungering (75) | the crypt | robbers dare less: the gap between raids +1 day; delvers dare more: they come twice as often when open |
| Hungering (75) | expeditions | squads carry the Hunger: haul +10%, but a body in each haul is Blighted |
| Named (100) | nemeses | every nemesis born while you are Named starts as an arch-nemesis |

And restraint gets spoke sources (it falls with a day without raising, burying, honoring today): **a nemesis taken alive
and released** (R34's Pit nemesis, released in place of a bout: -3), **a squad sent to bury a battlefield** (-2), **an
apprentice given a day of rest** (-1, once a week).

## 4. Forms reach the spokes

Each form gets one rule outside combat, at stage 1, and one more at stage 2:

| Form | Stage 1 (outside combat) | Stage 2 |
|---|---|---|
| **Lich** | the crypt: each trap fires one more time a raid (you animate the stone) | research: study pays +1 RP |
| **Blood Lord** | the Pit: your fighters heal 5% of the damage they deal | villages: a raid on a village (R20) pays +25% bodies |
| **Bone Colossus** | the Workshop: constructs are built at 75% gold | sieges: the first wall your army holds takes 10% less damage (`r.road`) |
| **Choir Saint** | apprentices: +1 loyalty a day while you are in town | bloodlines: an ancestor added counts double while you stay in this form |
| **Plague Herald** | the garden: plots ripen a day sooner, but over-ripe comes a day sooner too | expeditions: every haul's bodies come Blighted (+15 raise for rot kinds) |

## 5. Runes from everywhere, and back

| Source (new) | Rule |
|---|---|
| A tournament won | one rune of your choice among the two your most-used skill doesn't hold |
| A delver party repelled | one rune at random (`dayHash`) |
| An arch-nemesis slain | the rune for the skill that dealt its killing blow, if you don't hold it |
| Midsummer Pyres' Pit round (R42) | one rune at random |

| Sink (new) | Rule |
|---|---|
| A duplicate rune | crumbles into **2 RP** at the Library instead of `RUNE_DUST` dust (or the dust, the player's choice, remembered) |
| A rune ground into a charm | at the charm bench, a rune replaces 3 of the charm's trophies and gives the charm's echo +10% |

## 6. Code plan

| File | Change |
|---|---|
| `game-scars.js` | `sc.nem`; the `crypt` place; the bestiary and spirit reads |
| `game-phyl.js` | `CORR_SPOKE` (section 3 as data); `FORM_SPOKE` (section 4); the new restraint sources |
| `game-builds.js` | `gainRune` from the new sources; the RP or dust choice; the charm grind |
| `game-pit.js`, `game-crypt.js`, `game-exp.js`, `game-appr.js`, `game-garden.js`, `game-workshop.js`, `game-nemesis.js`, `game-villages.js`, `game-spirit.js`, `game-research.js`, `game-army.js` | one read each at the hook |

## 7. Save

`sc.nem` on a scar; `m.pitScar` on a minion; `S.runeTo` ('rp' | 'dust'). The loaders default.

## 8. Tests (`tests/groups/98-marks.js`)

1. A nemesis scar is named for it and ritualized when it falls, and only then.
2. Pit and crypt scars appear only in their places and apply only there.
3. Each corruption band's spoke rule applies from its band up and stops below it.
4. Each form's two spoke rules apply only in that form and stage.
5. Each new rune source and sink. Duplicates become RP or dust by the setting.
6. Save round trip.

## 9. Bot and balance

The full bot already takes a form when it can. It learns: release a Pit nemesis when its corruption is over 60 and it
isn't aiming for apotheosis; grind spare runes into charms. Measure:

| Number | Target |
|---|---|
| Gates, Tower, sieges | within noise of R31 |
| Each form's spoke worth (`"off":["formspoke"]`) | ~1 point of its spoke or less |
| Runes held at day 100 (full) | +3-6 over today; dust from runes replaced by RP |
| Pair count | scars, phyl and builds each touch 6+ more systems |

## 10. Acceptance

- [ ] Every scar names its source, and a nemesis scar can be cured by revenge.
- [ ] Every form changes one place outside combat.
- [ ] Runes come from the Pit, the crypt and nemeses as well as the late fights.

## As built (#78)

- `game-marks.js` holds every rule; each spoke calls one small `mk…` helper at its hook. `MARKS_ON` is the bots' switch
  (`"off":["marks"]`, one switch for the whole round rather than a separate `formspoke`).
- Scars: `scarFall` asks `mkScarNem` whether the blow came from a nemesis and stores `sc.nem` and `sc.nn`; the scar shows
  as "<name>'s Bite". `nemSlain` calls `mkNemScarHeal`, which sets `sc.av`: `scarSide` drops the bane and the Scars list
  tags it Avenged. Pit scars (`m.pitScar`) go through `extraMul`, so the card, the fight and the Pit read the same numbers.
- Corruption: Stained, Marked, Hungering and Named each reach the spokes listed in section 3, from their band up
  (`mkBand`). Forms: each has one place at stage 1; the Lich and the Saint also have a stage-2 place.
- Runes: a tournament won, a delver party repelled and an arch-nemesis slain each give a rune you don't hold yet (a random
  one rather than a pick tied to the killing skill). A duplicate becomes 2 research points once the Library stands; the
  Research panel switches it back to bone dust (`S.runeTo`).
- **Not built**: crypt scars, villages, the bestiary and spirits reading scars, the restraint sources of section 3,
  stage-2 places for the Blood Lord, the Colossus and the Plague Herald, grinding runes into charms, and the Midsummer
  rune. Each needs a system the game doesn't have yet (crypt deaths for the hero, a charm recipe) or would be new content.
- Tests: `tests/groups/98-marks.js` (6).
