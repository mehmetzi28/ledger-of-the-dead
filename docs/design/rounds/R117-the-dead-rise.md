# R117. The dead rise

**Status** (2027-01-01): **built** (#344, version 2027.1.2), as written here.
Times are at normal speed. No new system, currency, reward or random roll.

**Goal.** Raising is the core act of the game and was a card changing colour. Now you see your dead get up, can tell a mender
from a hexer and can see who each of them was; and four leftovers of [R116](R116-every-fighter-has-its-turn.md) are closed.

## 1. The raising scene (`scripts/raising.gd`)

The rules have already decided; the scene only shows it, by day (`arena._raise`) and at night (`night_place._rises`).

An ordinary body by day:

| Share of its time | What you see |
|---|---|
| 0 | You lift the staff. Light creeps through the joints of the floor to the body, whose living shape goes dark |
| 14% | That shape falls to dust. The bones of its new body lie there, with sign, torc and weapons on |
| 21% | It gathers its bones and stands |
| 71% | The ember lights in its ribs |
| 79% | It runs to its place in your line |

**One body, never two**: the minion's own figure plays the scene where the corpse lay. Once raised, the card, the field and
the save's minion share one key (`c.mu`, "m" + uid), so the weapons are the same on all three.

| Outcome | Difference | Seconds |
|---|---|---|
| Failed | halfway up it falls apart; the light gutters, the bones sink | 0.9 |
| Clean body | no dust, up in one move, paler light | 1.2 |
| Ordinary, and every other condition | as above | 1.4 |
| Night | the lantern dips, and the light comes from it | 1.6 |
| Elite; a great one at night (white light) | a ring of old signs lights in the floor, the camera leans in a little | 2.0 |
| Boss | stands by 60% of the time and waits; your line turns to it, one low hit, the camera comes close | 3.0 |
| The first raise of a game (`c.first`) | the slow version whatever the body; the next guide card waits for it | 3.0 |
| To the Reserve | it stands, then sinks back in green light | as its kind |
| A body that keeps its shape (beast, golem, shade, boss) | no dust and no bones: the light reaches it and it gets up | as its kind |

- **Several at once** (Raise the best): the best body first, each up to 0.25 s after the one before, all over in 2.5 s, or 3.5 s
  with a boss or a first raise. The camera goes to the best elite, boss or first one.
- **It never blocks.** Buttons, doors and keys work from the first frame. Leaving the page, a click on the field or a key with no
  other job ends it (`end_raisings`): everyone stands in place at once and its sounds stop. At night the next step does.
- A page loaded with bodies already raised shows only the end. With fighters as paintings there is no scene.
- **Not in town**: the embalmery, garden, valley graves, Workshop, Pit, crypt and apprentices keep their message.

## 2. Who they were

| Shows | Field | Where |
|---|---|---|
| Role | `role` | head, stance, weapons; a sign never covers these |
| Origin | `kind` | one of eight signs on the chest bone, or the body it kept |
| Elite, boss | `elite`, `boss` | torc; own body or crown |
| Age | `stage` | cleaner bones, a larger ember, a larger sign |

- **Two caster bodies** replace the shared one: `skeleton_mender` (broad, a wheel of candles on a linen wimple, a lantern in hand) and
  `skeleton_hexer` (tall, coffin nails fanned from the skull, always the skull staff). The reaper's hood and cape are purple.
- **Only role skeletons wear a sign.** Beasts, insects, stone, glass, spirits and bosses keep the body they had. A person rises as a
  person: Hound Master and Soul Tender are no longer a hound and a glass body.
- `KayKit.SIGNS` is a plain table, kind to sign: `bedroll` (townsfolk, thieves), `hump` (ghouls, brutes), `pauldron` (soldiers), `halo`
  (clergy), `net` (the drowned), `stake` (the burnt), `branch` (the Orchard), `wing` (hell). The place wins over the trade only
  where the kind's own name or shape shows the place. An unknown kind has no sign.
- A minion that grows a stage gets its new look at the next redraw (`figure.refresh`). Kept bodies do not show their age.

Shapes, stages and how to add a kind: [08-art](../08-art.md).

## 3. What the bag cannot hold waits (`S.behind`)

- Gear you win with a full bag waits in town until you take it by hand, for as long as it takes. It cannot be worn, sold or
  salvaged from there, so bag size still matters. The Gear page shows it as a row over the bag; a press takes a piece, and a full
  bag refuses at the tile.
- Kept unrolled, `{id}`; `{id, ro}` where the lines were already rolled; `{rb: [depth, hash]}` for a Riftborn piece, which
  `makeRiftborn` builds again the same. So nothing is rolled at the moment of the loss, and the bots keep their seeds.
- `L_GameRuns.leave_behind` is called where `addItem` came back empty, not inside it, since `game_after.gd` pays gold instead. Places:
  won rooms, nights, expeditions, sieges, the rival, Riftborn (fold door, weekly dive), coffer, vault, nemesis lair, apprentices, crypt, chains.
  The forges, the black market and bounties that pay gear need room before they start, as before.
- Emptied at New Game+. Not covered, by rule: spoils lost by fleeing or an Ironman fall.

## 4. "Fight him": the hunter who has never lost

With turns on the same fight is shorter and denser (`L_GameTurns.weigh`, the `NEVER_` numbers in `game_turns.gd`):

- **His health shrinks** past a set number of rounds, and the more the longer he was. By how much is kept in his mark, `e.never`.
- **He strikes more than once a round** for it. Each strike is a turn of its own in the row (`_again`). The extra ones are plain: they bring his
  great blow no nearer, and he has none while he gathers.
- **His rage counts faster.** His blows start no heavier: one heavy blow a round fells one of yours at most, so that alone made him easier.
- **What returns to him from his own blow** (thorns and the like) counts at most the health the struck one had left (`foe_turn`). In this
  shortened fight only.

A fight that was short enough is as it was; no other foe is touched. No skip, no auto, no holding a key. The median is now
42 presses. From level 60 up he is won as often as before, within the margin. Levels 20 to 49 win 20 to 23 points more, on purpose: late fights may not
get harder until people have played. The first place to make him harder later is `NEVER_GATE`. All numbers: [04-balance](../04-balance.md).

## 5. A press turned down answers at its button

A press the rules turn down calls `L_GamePlayer.refuse`; a notice is only for news you did not ask for. New here: the five refusals of
`tryRaise` (soul already bound, quiet Ledger, full army, Deaf Graves, no mana), also from the embalmery, garden and valley graves, where they were silent; an
apprentice's dead with no room; Workshop part and repair; the rival's wager and trade; a title's inscription; a vow's "press again".
*Raise the best* says nothing if at least one rose. The raise and salts buttons that are shut give the same reason (`L_GameRuns.raise_why`).

## 6. Also in it

- **Turkish**: every boss move has its Turkish name wherever it is said, and a test holds it. A nemesis called Dirge or Graft keeps the name.
- **A great one raised at night** is an elite in the fights of that night too, not only at home.
- **Saves**: only `S.behind` is new; an old save gets an empty list, a damaged one keeps what the game knows. `c.mu` and `c.first` are never saved.
- **Bots**: no roll is added, moved or removed; only fights with the never-lost hunter should differ.

## 7. What the test found, fixed

- At night a raise or a burn takes the lying body of the kind the page names, not just the first one there (`night_place.lying`).
- A body with a rig of its own lies as its own death clip leaves it when it lacks the fall asked for (`Model.lie`).
- Shut raise and salts buttons say why (section 5).
- The night's end page says "What does not fit in your bag waits in town." when the bag may be too full for what the night brings
  (`L_GameNights.no_room`).

## 8. Open

- "Fight him": make him harder again for levels 20 to 49 once people have played (section 4).
- By ear: the gathering bones, the breath, the crumble and the boss's hit.
- Decided as recommended, Mehmet may change them: left-behind gear waits for ever, and every boss raise gets its 3 seconds.
