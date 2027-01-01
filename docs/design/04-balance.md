# 4. Balance

Balance is measured with bots, never guessed. This page holds the targets, the latest numbers, what we have learned
about how the game behaves, the open problems, and the levers. R102 (2026-12-17) re-measured the full bot in Godot and
closed B9-B13 (4.2 first table); the market numbers and the per-system matrix are still R41's, measured by the JavaScript
bot (the Godot port plays the same dice, checked in R52 and at the cut-over). Since nights win the gates (round 8, the first table of 4.2)
a campaign is measured with `"nights":"fair"`; every older table is of the campaign where a run won a gate.

## 4.1 Targets

| What | Target | Why |
|---|---|---|
| Gate clears, `market` bot, entering at the Recommended level | ~80% per gate; ~85% per gate over a 100-day game (R31: D-A 85-91%; the aggregate sits ~91% because the bot farms S) | Hard enough that a fair player sometimes falls |
| `full` bot (uses every system) vs `market` | 1 to 3 points above | Systems should help, not trivialize |
| `full` bot on Normal only (`"heat":0`) | at most ~91-92% | The guard rail: Normal must not become a walk |
| No-skill bot | clearly below the skill bot | Skills must matter |
| Recommended level (`gateRec`, `tierRec`) | the lowest level where the bot clears ~75% | The gate card must tell the truth |
| Hell Tower (market) | floor ~43 by day 35, ~68 by day 60, ~78 by day 100 | A climb that lasts the whole game |
| Hell Tower (full) | ~85-90 by day 100 | Floor 100 stays a real goal |
| Sieges held (full) | 80-87% | A real threat to the town |
| Rival challenges won (full) | ~65-75% | They should win sometimes |
| Expedition nights held (full) | ~75-80% | A reliable but risky order |
| Gold in the evening, days 81-100 (full) | 10-20k | There is always something worth buying, and the purse never piles up |
| Nights that move the campaign (`"nights":"fair"`) | won 60-75% at the first try or later; the last of the six gates falls around day 45 | The story's fights can be lost, and a lost one costs days, not the game |
| A won night's pay | about two runs at the same level, gold and XP | A night replaces runs; paid less, it leaves the army behind (round 8) |
| Vane Abbey (full, 100 days) | opens around day 75-80 in most games | The seventh gate is the last chapter, with time left to play it (round 8; before, it opened late in half the games) |
| The Purge (full) | fought in some games; 70-80% held | The top of the Inquisition's arc is reachable |
| Stat builds (Will + one other) | within ~4 points of each other on gates | No dead stat |
| Rank-3 skill upgrades (a vs b) | within ~2 points | Both choices real |
| New Game+ cycles 1-5 (full bot chaining cycles, 60 days each, two ascension rules a cycle) | gates on the first cycle's curve (~87-91%); sieges 75-87% in every cycle; gold under 20k at a cycle's end; Tower ~65-72 at day 60 | Each cycle harder by its rules, never a wall (R106) |
| New Game+ starts (fresh NG+5 probe; worst case NG+5 with 10 rules and 3 foe pacts) | Rat Warren ~85-90%; worst case over 60%, and level 1-4 runs not hopeless | A cycle starts at level 1 in the Warren (R106) |
| Each system switched off (`"off"`) | costs about 1 point of clears or a few Tower floors | Every system pulls its weight |

## 4.2 Current measurements

### Days feed nights (Godot, 2027-01-01, R119, turns "fair")

Single nights from the saves of day 26 and day 101, 120 a gate and save on the same seeds, one of yours holding a room in every arm; margins 95%, both saves together.
"Now" is what is built. "First build" had stronger rats and a Profane who filled the lantern every time; supplies, held room and god apart were measured only there.

| Nights won | Off | **All, now** | Limit | All, first build | Supplies | Held room | God |
|---|---|---|---|---|---|---|---|
| All gates, 1320 nights an arm | 84% | **+4.8 (2.0)** | | +6.4 (2.0) | +3.9 (1.9) | +2.3 (1.5) | +1.6 (1.0) |
| Warren | 88% | +4.6 (4.2) | +8: met | +5.0 | +5 | +1 | 0 |
| Crypt | 75% | +8.8 (6.0) | +8: **over by 0.8** | +11.7 | +3 | +6 | +5 |
| Barrow | 79% | +7.5 (4.8) | +8: met | +12.5 | +10 | +2 | +3 |
| Cathedral | 91% | +5.8 (3.6) | +8: met | +5.8 | +4 | +5 | -1 |
| Orchard, Throne, Abbey (day 101 only) | 98, 96, 59% | -2 (3), +2 (4), -1 (10) | +8: met | -2, +2, -1 | -2, 0, -1 | 0, +3, -5 | -1, 0, +3 |
| Light at the end | 11.0 | 14.7 | 13.8: **over**, by the Profane alone (11.5 without him) | 16.1 | 11.7 | 11.6 | 15.8 |
| Lost a night | 0.98 | 0.94 | 0.73 or more: met | 0.92 | 0.88 | 0.97 | 1.05 |
| A won night's gold | 3455 | 3245 (-6%) | within 10%: met | 3226 | 3256 | 3406 | 3449 |

**Campaigns** (first build only; 12 bots of 60 days, seeds 7700-7711, the five gods in turn), off and all: campaign nights won a try 70% (9) of 106 and 71% (9) of 102, limit 80%: met. Runs cleared 91 and 90%, sieges 50 of 51 both,
rival 17 of 17 and 18 of 18, Tower 89 and 90, light at the end 15.1 and 16.0, named ones burnt a night 0.49 and 0.50, a won night's gold 2203 and 2076.

**"Fight him"** with the Crypt bolt (829 fights an arm, `dev/duels.gd`): rested 60%, tired (half health, .3 mana) 52%, tired with the bolt 59%; levels 20 to 49: 63, 54 and 63%. It brings a tired party up to a rested one and not past it; it can do nothing for a rested one.

**Two rules were changed.** The **bag of rats** only sends the hunter home and loses your trail; he sets out again at once, where the bolt still gives a head start (`near` -2). The **Profane** fills the lantern only for the first of your own burnt that night; later ones give ordinary light.
The levers the spec names did not move what was over and stay as they were: bolt .25, pitch 30, lamp 12 and Vesh 5 all together left the Crypt at +12.9 and the Barrow at +12.5, one gate supply instead of two +8.3 and +11.7.

**The Profane alone**, now: +8.5 (1.8) nights won, light 28.0, 0.23 named ones more burnt a night; in the first build +8.3, 33.9 and 0.33. The new rule cuts his light and his price, not his wins (Crypt +15, Barrow +11, Abbey +19). He is the best god by far.
About half of it is only burning sooner, which helps without him too (+4.8 against +9.1 in the first four gates).

**The others alone** (first build, 220 nights, margin 3 to 4): rats +4, bolt +1, the other five supplies within 1 of nothing, but pitch saves someone every eighth night. Vesh +2. Ulm and the Choir changed 15 and 3 nights of 264, Morrow none: a rested party is hardly ever cracked before the hunter.

**Decided (the coordinator, 2027-01-01): this stands until people have played.** The Crypt at +8.8 (margin 6.0) and the light at 14.7 are accepted, though both are over their limit. So is
the Profane as the best god by far, and that Morrow, the Choir and four supplies (shriving candle, graft, writ, ink) show almost no effect with this bot.
The campaign figure of 71% is from before the last two rule changes (the rats and the Profane).
The last single nights are from before two fixes of the played test (the rats wait until the hunter is out; nothing cuts Vesh's hold short), and no campaigns were run after them.

Not measured: people, campaigns with the two changed rules, the shriving candle and the writ as a person would use them (this bot gives up and flees too seldom), held rooms in a campaign (it posts nobody), New Game+, Vane Abbey in a campaign.

### The hunter who has never lost, in fewer presses (Godot, 2027-01-01, part 8 of [R117](rounds/R117-the-dead-rise.md), `dev/duels.gd` "strong", turns "fair")

2874 fights before (3d037f1) and as many after, same seeds, 160 saves of 8 bots (seeds 8800-8807, days 8 to 122).
Six fights a save in the Cathedral and from level 60 on, two elsewhere, so "all" leans to those. A rested party of four, he alone. "By his own blow": wins that ended on what
his own blow returned to him.

| | Won before | Won after | Margin (95%) | Median presses | By his own blow, of the wins |
|---|---|---|---|---|---|
| All | 56% | 65% | 2.5 | 140, now 42 | 33%, now 5% |
| Level 40 and up | 69% | 74% | 2.8 | 157, 46 | 37%, 6% |
| Warren | 82% | 84% | 4.9 | 119, 42 | 9%, 5% |
| Crypt | 70% | 72% | 5.9 | 138, 36 | 28%, 6% |
| Barrow | 28% | 41% | 6.3 | 127, 37 | 26%, 8% |
| Cathedral | 42% | 62% | 4.8 | 142, 48 | 69%, 4% |
| Orchard | 55% | 58% | 7.0 | 160, 47 | 23%, 3% |
| Throne | 72% | 73% | 6.6 | 179, 48 | 40%, 2% |
| Level 1-19 | 6% | 11% | 4.6 | 61, 26 | |
| 20s | 22% | 43% | 6.9 | 88, 40 | 4%, 2% |
| 30s | 56% | 78% | 7.7 | 116, 38 | 15%, 0% |
| 40s | 55% | 77% | 7.0 | 141, 43 | 25%, 0% |
| 50s | 61% | 73% | 6.2 | 150, 44 | 25%, 3% |
| 60s | 79% | 77% | 4.1 | 164, 46 | 44%, 8% |
| 70 and up | 69% | 66% | 6.3 | 167, 47 | 42%, 7% |

**Many of the old late wins came from his own returned blow**: 44% of them in the 60s, and 87% of the Cathedral's from level 60 on, in the longest fights, where his rage had grown hundreds of times over.
The cap took those away, so he had to become easier everywhere else for late fights to be no harder: levels 20 to 49 win 20 to 23 points more, the Cathedral 19, the Barrow 14.
When people have played, this is the first place to make him harder again (`NEVER_GATE`).

**Heavier blows could not do it.** One blow a round fells one of yours at most, so 8 rounds of health with any weight of blow was won 79 to 83% of the time (43% before, 110 fights)
in 16 presses. So his health shrinks less the longer he was (8 rounds x (rounds / 8) ^ 0.5) and he **strikes more than once a round**, each blow as heavy as before.
His hardest plain blow of the first three rounds takes at most 49% of a taunting vanguard's full health; several may come in one round.

**What his blow returns to him is capped** at the health it found (`L_GameRuns.foe_turn`, this fight only). With the cap and the numbers of before it (`NEVER_LONG` .6, `NEVER_HAND` .85, `NEVER_RAGE` .9)
he was won only 36% (49% before, 2922 fights on the seeds 7700-7705), the Cathedral 11%.

**How sure.** All but two numbers were fitted on the seeds 7700-7705. `NEVER_GATE` 3 and 5 were lowered (1.25 to .95, 1.46 to 1.15) after the fresh saves had shown the 60s 6 and 70 and up 9 points harder, chosen on
those old seeds and the bots 8800-8803. On the other four bots, untouched by the choice, the 60s are 5.1 points harder (margin 5.9) and 70 and up 5.1 (9.4): just within.
Eight bots are few: drawn again by whole bots, the 60s are anything from 9 harder to 4 easier. `NEVER_GATE` for Vane Abbey is a guess.
Not measured: Vane Abbey, New Game+, a tired party, company at his side, people.

### By day first, then by night (Godot, 2026-12-31, full bot, 30 days, 2 bots: a small sample)

A new gate now opens for runs at once, one cleared run opens its night, and only the night opens the next gate
([18-one-night](systems/18-one-night.md)). Two bots show no more than a direction, and nothing past gate 4 was measured.

| | Before (the night first) | Now |
|---|---|---|
| Keepers fall, gates 1-4 | day 2, 5, 14, 24 | day 2, 6, 14, 28 |
| Runs cleared, levels 1-10 | 94% | 79% |
| Runs cleared, levels 11-20 | 84% | 78% |
| Gold on day 30 | 1799 | 2483 |

Runs now go into gates whose keeper still stands, so more of them fail. To watch in the next balance pass: the early runs, and gates 5 to 7.

### Every fighter has its turn, the Crypt's trial (Godot, 2026-12-31, 40 fights each, seed 1, `dev/turns_bot.gd`)

Plain strikes on the weakest foe in reach; four of yours. First numbers (`L_GameTurns.TRIAL`), for the first look at the screen.

| Fight | Rounds | Presses | Won | Today's round: rounds, won | Target |
|---|---|---|---|---|---|
| Guard post, 2 foes | 2.2 | 9.3 | 100% | 2.8, 100% | 2 to 3 rounds, 10 to 14 presses |
| Silver vault, 3 foes | 2.9 | 11.9 | 100% | 5.5, 100% | the same |
| Supper table, 4 foes | 3.0 | 11.9 | 95% | 5.1, 95% | the same |
| The Warden | 4.7 | 14.6 | 2% | 12.6, 0% | not to be won by strength |
| The Warden, shaken | 3.3 | 15.1 | 100% | 4.2, 100% | 3 to 4 rounds, 14 to 18 presses |

`round_of` counts the better of your Strike and Siphon at full; a boss with 5.5 of its rounds took 8.2 in play.

### Every fighter has its turn, the whole game (Godot, 2026-12-31, part 6 of [R116](rounds/R116-every-fighter-has-its-turn.md))

Full bot, 60 days, nights "fair", 6 bots each on seeds 7700-7705, without the abbey probe. Your dead are played by `dev/turns_brain.gd` "fair": they answer great
blows, mend, shield, execute, curse and use Elder powers. "First" is Coder's rough numbers, "now" the ones in `game_turns.gd`. Six bots are few: sieges and the rival are 20 to 30 fights.

| | Switch off | First | Now | Goal |
|---|---|---|---|---|
| Campaign nights won, a try | 61% of 59 | 68% of 53 | 71% of 51 | 60-75%: met |
| Runs cleared | 85% | 92% | 93% | no harder than off: met |
| Ordinary room without an elite: rounds, presses | 3.2 | 2.4, 10 | 2.5, 9 | 2-3, 10-14: met |
| Elite room | 4.4 | 3.2, 14 | 3.2, 13 | 3-4, 14-18: met |
| Boss room | 6.0 | 4.2, 18 | 4.5, 19 | 5-6, 22-28: **short** |
| Boss room from day 40 | 6.1 | 3.3, 14 | 3.4, 15 | the same: **short** |
| Lowest health in a boss room | 87% | 89% | 87% | as off: met |
| Tower at day 60 | 74.8 | 86.8 | 87.3 (75-98) | as off: 12 floors easier |
| Sieges held | 87% of 23 | 92% of 26 | 100% of 25 | easier |
| Rival won | 89% | 100% | 100% | easier |
| The last keeper falls (median) | day 44 | day 38 | day 38 | |

**Well-led dead are stronger than an army that acts by itself**, so everything is a little easier than with the switch off. That is left so until people have played;
the levers are `HARD_HIT` (Tower), `STIER_K` and `RIVAL_BASE`. Trial pulls of .25 on the climbs made the Tower a walk (98.8), which is why they have a pull of their own.

One place at a time (`dev/turns_bot.gd`, 12 to 14 runs of a gate, 4 to 10 climbs): rounds, presses, share of your own health lost.

| Save, gate | Room | Elite | Boss | Boss, plain strikes only |
|---|---|---|---|---|
| Day 26, Ashen Barrow | 2.1, 8, 0% | 3.2, 15, 3% | 5.3, 24, 12% | 5.9, 28, 34% |
| Day 26, Hollow Cathedral | 1.9, 6, 0% | 2.2, 9, 6% | 3.8, 17, 0% | 4.1, 19, 10% |
| Day 101, Hollow Cathedral | 2.8, 13, 0% | 3.6, 15, 0% | 4.0, 17, 6% | 4.0, 17, 4% |
| Day 101, Throne of Ash | 3.3, 15, 0% | 4.5, 20, 0% | 4.4, 21, 6% | 4.5, 21, 12% |

| Climbs and sieges | Now | Switch off |
|---|---|---|
| Tower from floor 1, day 26 | 27.3 floors | 29.9 |
| Tower from floor 61, day 101 | 22.4 floors | 22.5 |
| Rift from depth 20, day 101 | 20.0 to 25.6 | 15.2 to 22.5 |
| Last wave of a siege, day 26 / 101 | 21 / 31 presses (was 36 / 41) | |
| Weekly Trial | score 10 to 11, par 14 | 6 to 7, par 8 |

**Choosing well** keeps about 8 points more of your own health in elite and boss rooms than plain strikes (goal 10 to 20), from -6 in one place to 22 in another, and made no difference that 8 nights a gate can show.
The numbers cannot widen that much; stronger role moves could.

**A fight could be a draw**: a foe that shields itself outlasted a mender and a reaper for 296 rounds. From round 12 (`WEARY`) foes' shields and mending fade.

**After the five moves and longer bosses** (2026-12-31, same seeds, 6 bots, 60 days). "Before" is the table above, measured again with great blows counted;
"Coder's" is the first guess (`ROUNDS.boss` 5.6, `BOSS_BITE` .5-1, `BOSS_OLD` [7, .5]); "now" has `BOSS_BITE` .5-.9 and `BOSS_OLD` [8.5, .35].

| Boss rooms by day | Before | Coder's | **Now** | Longer still | Goal |
|---|---|---|---|---|---|
| Rounds, presses | 4.5, 19 | 5.5, 24 | 5.5, 23 | 6.1, 26 | 5-6: met |
| From day 40 | 3.4, 15 | 4.5, 20 | 4.6, 21 | 5.1, 23 | 5-6: **short by 0.4** |
| Lowest health; from day 40 | 87%; 91% | 86%; 87% | 86%; 91% | 83%; 86% | as before: met within a point |
| Great blows landed a fight; from day 40 | 0.05; 0.02 | 0.06; 0.01 | 0.02; 0.00 | 0.02; 0.00 | no more: met |
| Campaign nights won, a try | 71% of 51 | 62% of 58 | 75% of 48 | 68% of 53 | 60-75%: met |
| Runs cleared | 93% | 91% | 93% | 91% | |

"Longer still" (`ROUNDS.boss` 6, `BOSS_BITE` .5-.85, `BOSS_OLD` [9, .35]) reaches 5 rounds from day 40 but costs 4 to 5 points of health, so it was left. The gap is the last gates that are not
outgrown: a gate 5 boss lasts 3.9 rounds, while the first gate's already lasts 8.8 (6.9 before). One number for every gate cannot fix both.

**The Rat Warren's boss has a number of its own** (`BOSS_GATE` {0: .5}: half the rounds, blows as they were). The average hid that the first meeting took 10 to 19 rounds, with one or two dead beside you. Boss rounds, before | after:
level 1 14.3 | 5.8, level 2 11.3 | 4.7 (day one of 6 bots, 6 fights each); levels 2 to 5 on the saves of days 1 to 4 of two bots 12.0 | 6.8 (6 fights each of 8 saves; without the slowest, a mender and a vanguard alone, 23.5 | 14.5, it is 10.3 | 5.7).
You lose less health there too: 12% before, 2% after. In an outgrown Warren (days 26 and 101) it took 5.0 and 6.5 rounds; after was measured only at .42, 2.0 and 2.8. Gate 5 is left alone: longer and lighter (1.35, .75) cost no more health on three saves and more on a fourth.

Boss fights, fair against plain (`dev/turns_bot.gd`, 12 to 14 runs a gate): own health lost 2 | 31% (day 26, Ashen Barrow), 6 | 14% (day 26, Hollow Cathedral), 5 | 5% (day 101, Hollow Cathedral),
4 | 12% (day 101, Throne of Ash): 11 points on average, goal 10: met. From "now" on the fair bot saves Focus for a boss's great blow; without that it was resting when the Ember Knight's came
(0.57 landed a fight, 0.07 with it), so part of the gain over "Coder's" is the bot playing better.

Not measured: days 61 to 100 and Vane Abbey, New Game+, the Purge, people's seconds. With the switch off two 30-day bots play the same game as before, to the byte.

### One opening a dawn (Godot, 2026-12-25, full bot, 30 days, nights "fair", 6 bots each on the same seeds)

`"rush":1` plays as before (everything opens as it is earned); without it the bot plays a first game
([00-unlocks.md](systems/00-unlocks.md)). Six bots are few: read it as "no harm", not as a gain.

| | all at once | one a dawn |
|---|---|---|
| Level on day 10 / 20 / 30 | 8.3 / 12.7 / 18.5 | 8.5 / 13.8 / 19.0 |
| Runs cleared | 82% | 87% |
| Keepers fall, gates 1-4 | day 2, 5, 16, 26 | day 1, 7, 14, 23 |

A newcomer who does only what the guide says (`dev/newplayer.gd`) wins the first Warren run without a fall in about 6 games
of 10 (1 of 20 before the Warren eased), and the Warren by night on day 1 or 2 in most.

### Late rooms with leaders (Godot, 2026-12-24, full bot, 100 days, nights "fair", 4 bots each on the same seeds)

The second rank's leaders come up gathering a great blow ([03-combat.md](systems/03-combat.md)). "Answers" uses Taunt, Focus, Bone Ward and a freeze on them;
"ignores" is `"off":["answers"]`, a bot that never reacts to a gathered blow, a boss's included.

| Band, day 61-100 | Before (8 bots) | Answers | Ignores |
|---|---|---|---|
| Lowest health in an ordinary room | not logged | 94%; under half in 2% of rooms | 75%; under half in 15% |
| Health left after it | 97% | 96% | 87% |
| Actions in it | 4.4 | 5.4 | 5.8 |
| Clears, S / SS | 95 / 100% | 97 / 100% | 92 / 98% |
| Full clears | 89% | 90% | 88% |
| Abbey opened, median day | 73.5 | 73.5 | 63 |
| Tower / hero level | 88.9 / 60.9 | 85.0 / 60.5 | 91.2 / 63.2 |

**Answering pays in the room, not yet over a whole game**: the bot that ignores the blows still opened the Abbey earlier and climbed higher. Four bots a side are too few to tell
that from luck. It is a danger, not a wall: nobody is stopped by it.

**Plain blows hid the great ones.** With `BITE` at .2 a room dipped under half health as often for the bot that answered (33%) as for the one that did not (35%): the damage came from
plain hits, and Plague Breath went through a ward of 289 on a hero of 9,334. Hence Grave Wail, which any ward raised that turn takes whole, and `BITE` .16.

### Late rooms that last (Godot, 2026-12-24, full bot, 100 days, nights "fair")

From level 30 a gate you have outgrown sends a second rank ([03-combat.md](systems/03-combat.md)). Army of six and keepsakes in both columns; "before" is
`"off":["wake"]` on 4 of the 8 seeds.

| Band | Target | Before (4 bots) | After (8 bots) | Met? |
|---|---|---|---|---|
| Actions in an ordinary room, day 61-100 | 3-5 | 1.5; 94% over within two | 4.4; 1% over within two, a tenth over 6 | yes |
| Actions in a boss room, day 61-100 | - | 2.5; 70% within two | 6.4; none within two | |
| Your health left after a room | - | 98% | 97% | late rooms ask for more turns, not yet for more care |
| Full clears | 1-3 over market | 90% | 89% (E 88 D 85 C 85 B 77 A 79 S 95 SS 100) | yes |
| Tower full | ~85-90 | 85.2 | 88.9 | yes |
| Hero level, day 100 | - | 55.2 | 60.9 | the second rank pays XP |
| Sieges held | 80-87% | 93% of 29 | 95% of 57 | too easy, as before |
| Rival won | 65-75% | 70% | 82% | a little easy |
| Expedition nights held | 75-80% | 77% | 80% | yes |
| Abbey opened | around day 75-80 | 3 of 4 (days 63-77) | 8 of 8, median 73.5 | yes: the keepsakes brought it back from day 88 |
| Gold in the evening, days 81-100 | 10-20k | 8.1k | 12.6k | yes |

**Health alone did not do it.** With Corpse Explosion the first rank's bodies hit every foe of the second at once, so a rank weighed on the army's blows still
fell to one press (81% within two); it is weighed on that blast now. Without the level floor it hurt a young game: one bot was level 21 on day 83.

### Fewer, stronger minions (Godot, 2026-12-24, full bot, 100 days, nights "fair", 8 bots each on the same seeds)

An army is six at most and every host point past 2 gives each minion +14% ([04-army.md](systems/04-army.md)).

| Band | Target | Before (up to 13) | After (up to 6) | Met? |
|---|---|---|---|---|
| Full clears | 1-3 over market | 87% (E 89 D 80 C 79 B 74 A 76 S 95 SS 99) | 86% (E 90 D 78 C 80 B 74 A 71 S 95 SS 98) | as before |
| Tower full | ~85-90 | 88.9 | 84.1 | just under |
| Hero level, day 100 | - | 55.0 | 53.4 | near |
| Sieges held | 80-87% | 82% of 65 | 92% of 61 | a little easy; noise is about 5 points |
| Rival won | 65-75% | 59% | 72% | yes |
| Expedition nights held | 75-80% | 80% of 510 | 81% of 450 | yes |
| Crypt raids driven off | - | 74% | 79% | |
| Abbey opened | around day 75-80 | 8 of 8, median 77 | 8 of 8, median 88 | late by a week |
| Campaign nights won | 60-75% | 71% | 70% | yes |
| Gold in the evening, days 81-100 | 10-20k | 6.8k | 8.4k | still low |
| Turns a room, D / C / A / S / SS | not shorter | 4.8 / 4.5 / 3.6 / 3.5 / 1.7 | 4.2 / 4.0 / 3.7 / 3.1 / 1.6 | slightly shorter; late rooms stay too short |

**Half an army away is felt.** Three of six on an expedition weakened the runs, so the bot fell behind from day 30 (level 50, Tower 76) at any strength
tried. It now sends the Reserve's strongest first, as a player would, and keeps its best at home; that alone gave the Tower 5 floors.

### Round 8, the campaign won by night (Godot, 2026-12-24, full bot, 100 days)

The bot now goes down at night ([`night_walker.gd`](../../godot/dev/night_walker.gd)): for the campaign's next gate when it has its level, else every
third day into the hardest gate it has won. It learns a gate as it goes and burns the nameless first, its own when it is nearly dark.
"No nights" is the old campaign on the same seeds. "Before" already has the new hunter, gold and drops, but still pays the old XP; "final" has every number below.

| Band | Target | No nights (4 bots) | Before (12 bots) | Final (8 bots) | Met? |
|---|---|---|---|---|---|
| Full clears | 1-3 over market | 90% | 87% | 88% (E 89, D 80, C 79, B 74, A 76, S 97) | 2 under the old campaign |
| Tower full | ~85-90 | 86.5 | 84.6 | 87.0 | yes |
| Hero level, days 41-50 / day 100 | as without nights | 28.1 / 55 | 25.5 / 52.8 | 26.5 / 55.4 | near |
| Sieges held | 80-87% | 88% of 33 | 69% of 96 | 82% of 65 (t1 83, t2 81, t3 81, t4 71) | yes |
| Rival won | 65-75% | 86% | 56% | 68% | yes |
| Abbey opened | around day 75-80 | 3 of 4 (day 98) | 1 of 12 | 8 of 8 (days 63-91, median 77), won by all, median day 78 | yes, see below |
| Gold in the evening, days 81-100 | 10-20k | about 12k | 10.5k | 10.9k | yes |
| Expedition nights held | 75-80% | 80% | 81% | 79% | yes |

**A night has to teach what two runs do.** It paid the gold of two runs but the XP of 1.1 to 1.6, and by day 50 the army had less than half the
attack of the same game without nights. That, not the sieges themselves, lost the sieges. `DAY_XP` 0.17 -> 0.3 closes most of the gap. What is left is the
price of nights (about one of yours lost or burned and one left below each time), so the weak end was eased: `STIER_K` 1.2/2.8/5 -> 0.8/1.9/4.1
for the first three tiers, `RIVAL_BASE` 0.17 -> 0.14, `ABBEY_TOWER` 86 -> 70 (below). It took three steps on the same seeds (sieges 75%, 76%, 82%); the tables below are from
the first of them (12 bots), and nothing that a night uses changed after it.

**How the campaign goes.** The keepers fall on day 1, 5, 14, 24, 33 and 44 (median; at level 3, 6, 10, 15, 19, 25), so the gates still open at the
pace of their levels.

| The campaign's nights | Warren | Crypt | Barrow | Cathedral | Orchard | Throne | Abbey |
|---|---|---|---|---|---|---|---|
| Won | 100% | 75% | 60% | 60% | 55% | 60% | 3 of 3 |
| Won when walked again | 92% | 62% | 75% | 50% | 76% | 86% | - |

The Orchard and the Throne looked too easy to a bot that knew where to ask. One that has to find out is no better there than elsewhere.

| A won night against a run, by hero level | 1-10 | 11-20 | 21-30 | 31-40 | 41-50 | 51-60 |
|---|---|---|---|---|---|---|
| Gold | x1.8 | x2.5 | x2.5 | x1.9 | x1.6 | x2.0 |
| XP | x1.6 | x2.5 | x2.1 | x1.8 | x2.2 | x2.9 |

A point of loot was worth 1.6 gold a level: 5 runs' gold at first and 1.5 late, because runs pay by the square of the level. `WORTH` does so now.

**The hunter who has never lost** was beaten by force 90 to 100% of the time from level 30 on, even at three times his blows: one blow a turn is nothing to an army
that mends itself. With `NEVER` (his health) and `RAGE` (every turn from the ninth a fifth harder) a rested party beats him 0 to 10% of the time
up to level 29, 25% in the 30s, 33% in the 40s and 60% in the 50s. The one who doubts is beaten always by a rested party and 55 to 100% by the tired one that gets to him.

**The rival at night** makes a night no harder: 82% of nights won with them down there, 77% without. They take a page in half of those nights and the
hoard in 3%. That is what they are for; nothing changed.

**The abbey.** Its Tower floor alone decided the day: the 20 pages were in by day 61 to 77, floor 84 around day 98, floor 69 on day 63 to 91. `ABBEY_TOWER` is 70
now, so both halves of the key come together. Measured apart, on the final numbers (8 bots, the same seeds): Tower 88.9, clears 87%, sieges 82% of 65, the rival 10 of 17 (15 of 22 with the abbey late: too few to tell).
The purse pays for it: evening gold from day 81 is 6.8k, under its 10-20k, since the abbey's bodies cost a lot to level. The other rows of the table are from before this step.

**Who is burned.** The kind bot burns nobody all game, the fair one 6 to 18 named ones by the last keeper (11 of 12 bots at the seven that change the
ending), the cold one 38 to 53 of any kind. Counting the nameless, everybody who burned at all was over seven, so [only names count](systems/20-last-pages.md).

**Classic runs** past level 30 are won 98 to 100%. They are the short trips of the day now, so they stay as they are.

**New Game+** (8 bots, 4 with a second cycle of 50 days, on the numbers of "Before"): the keepers fall at the same pace, five or six of six by day 50.

### C2, sieges, the rival and the abbey (Godot, 2026-12-22, full bot, 100 days)

"Before" is main after R114 on 20 bots (seeds 7700-7711, 9100-9107), "after" the final rules on 24 (7700-7711, 9100-9111).
With 20 bots R114's sieges read 86%, not the 91% its eight showed: that miss was noise. What the averages hid was not.

| Band | Target | Before (20 bots) | After (24 bots) | Met? |
|---|---|---|---|---|
| Full clears | 1-3 over market (91%) | 90% | 89% (E 89, D 85, C 82, B 78, A 77, S 97, SS 96) | no: 2 under market, whose own miss is B1 |
| Tower full | ~85-90 | 87.9 | 87.8 (79-89) | yes |
| Sieges held | 80-87% | 86% of 161 (t1 79, t2 97, t3 87, t4 89, t5 90) | 83% of 192 (t1 82, t2 78, t3 92, t4 78, t5 80) | yes |
| The Purge | 70-80% held | 9 of 10 | 8 of 10 | yes |
| Rival won | 65-75% | 75% of 51 | 71% of 62 | yes |
| Rival by hero level 20s / 30s / 40s / 50s | even | 53 / 83 / 91 / 100% | 59 / 81 / 70 / 88% | much closer; 8-22 duels each |
| Abbey opened | about half | 18 of 20 (days 77-98) | 9 of 24 (days 84-98) | near: 86 is the closest floor, 85 opened it in 4 of 4 |
| Gold in the evening, days 81-100 | 10-20k | 8.3k (median 8.5k) | 11.0k (median 11.2k) | yes |
| Expedition nights held | 75-80% | 80% | 82% | 2 over |
| Crypt raids repelled | 80-85% | 82% | 83% | yes |

**The rival (B18).** Its HP came from your hardest open gate, its attack and armor from the gate it stood in. `powGate` now takes
all of it from the hardest gate. The same bot saves meet it in every gate they have cleared
([`duels_par.py`](../../godot/dev/duels_par.py)):

| Gate it waits in | E | D | C | B | A | S |
|---|---|---|---|---|---|---|
| Before (4 saves, days 30-90, 8-14 duels a gate) | 93% | 93% | 71% | 43% | 50% | 62% |
| After (10 saves, days 40-99, 53-62 duels a gate) | 77% | 79% | 79% | 81% | 74% | 72% |

Once the gate no longer mattered, the level did: a wall at level 20-30 and nothing at 50, because its attack never grew and an army gains
~11% HP and as much attack a level. `rivalGrow` replaces `SB_GROW` for it: 17% of the old weight at the gate's own level, x1.19 a
level for ten levels, x1.1 for the next 22. A win of yours adds 4% (was 10%), the Successor stands at 95% of it (was 60%, of a rival that did not grow).

**Sieges (B19)** had the same fault: a tier stopped growing once you out-levelled the last gate, so in the save probe
sieges from day 50 were held ~95%. `siegeGrow` adds 6% a level from 8 to 32 levels past the gate; `STIER_K` 1.2/2/6.2/7/7.6 ->
1.2/2.8/5/4.7/3.2 is read together with it (a tier 5 fought at level 52 is ~9).

**The abbey (B19).** `ABBEY_TOWER` 80 -> 86. Weekly climbs end on days 91 and 98 a few floors apart, so one floor moves many games.

**Late gold (B19)** came into its band by itself and no gold rule changed; the likeliest reason is that the abbey's bodies, which cost a lot to level, come later.

**New Game+** (8 bots, NG+1 and NG+2 at 60 days each): sieges held 62 of 71, gates 91%. With `RIVAL_NGP` at 0.8 the rival was beaten 27
of 32 times, since the wall that number made up for is gone; at 1 (now) it is 25 of 31, still a few over the band (B20).

**What systems are worth** (full, 8 bots each, seeds 7700-7707; at this size sieges swing about +-5 points and the rival more; the
other switches still carry R41's numbers below):

| Off | Clears | Tower | Sieges | Rival | Crypt | Reads |
|---|---|---|---|---|---|---|
| (nothing) | 90% | 88.4 | 85% | 75% | 84% | the baseline |
| spirits | 88% | 85.0 | 71% | 52% | 80% | still the biggest single system |
| research | 88% | 87.1 | 77% | 82% | 78% | 2 points of clears, 8 of sieges |
| dead (R46) | 89% | 87.5 | 89% | 71% | 79% | within noise now (R41 read 9 points of sieges) |

### R114, the build paths (Godot, 2026-12-22, seeds 7700-7707, 8 full and 8 market bots; 100 days)

[The round](rounds/R114-balance-the-build-paths.md): Bone, Frost and Rot reach the army, unique weapons keep their kind's rule, the Bone
Altar costs half for a minion far under you, sieges a touch harder (`STIER_K`). Foes at the gates, in the Tower and the rival needed no change. Both columns are
the same eight seeds, the After one on the round's final rules.

| Band | Target | Before (R113) | After | Met? |
|---|---|---|---|---|
| Full clears | 1-3 over market | 89% | 90% (E 89, D 84, C 78, B 81, A 82, S 97, SS 97) | no: 1 under market |
| Tower full | ~85-90 | 85.8 | 87.4 (84-89) | yes |
| Sieges held | 80-87% | 89% of 63 | 91% of 64 | 4 over: watch (B19); 64 fights swing about +-4 |
| Rival won | 65-75% | 75% | 79% | 4 over: watch (B18) |
| Expedition nights held | 75-80% | 80% | 82% | 2 over |
| Crypt raids repelled | 80-85% | 81% | 86% | 1 over |
| Gold in the evening, days 81-100 | 10-20k | 9.9k | 8.2k (median 8.5k) | under: watch (B19) |
| Abbey opened | about half | 7 of 8 | 7 of 8 | over: watch (B19) |
| Market clears | ~85% | 90% | 91% | 6 over: watch |
| Tower market | ~78 | 79.4 | 80.6 | 3 over |
| Gold in the evening, market bot (B3) | none | 56.9k (median 36.4k) | 59.8k (median 40.5k) | unchanged |

The purse is now read every evening from day 81 (`gold.late`): one evening swings from 3k to 22k between bots.
Even so eight bots only place it to about +-1k, and four variants of this round's gold rules read 8.2k, 9.2k, 9.9k and 10.2k:
the purse did not grow, the same gold buys more minion levels.

### R113, gear that plays differently (Godot, 2026-12-22, seeds 7700-7711, 12 full bots; 7700-7707, 8 market bots; 100 days)

Worn gear now works through the army ([the round](rounds/R113-gear-that-plays-differently.md)), which made every fight easier until foes kept
pace: `FOE_K` by gate (E 0%, D 3, C 8, B 12, A 7, S 6, SS 4), `TOWER_K` 5%, `RIVAL_K` 10% (`game_makes.gd`), `STIER_K` .75/1.65/4.5/5/6 -> 1.1/1.95/5.9/6.6/7.
The recommended levels did not move. "Before" is R104's 24 bots.

| Band | Target | Before (R104) | Gear, foes unchanged | After | Met? |
|---|---|---|---|---|---|
| Full clears | 1-3 over market | 88% | 91% | 89% (E 88, D 81, C 83, B 75, A 80, S 97, SS 98) | level with market, not over it |
| Tower full | ~85-90 | 83.6 | 85.7 | 85.8 (81-89) | yes |
| Sieges held | 80-87% | 86% of 187 | 91% of 89 | 89% of 94: t1 90, t2 89, t3 92, t4 81, t5 100 | 2 over: watch (B19) |
| Rival won | 65-75% | 69% | 66% | 69% | yes |
| Expedition nights held | 75-80% | 81% | 79% | 81% | at the edge |
| Crypt raids repelled | 80-85% | - | 79% | 81% | yes |
| Gold at day 100 | 10-20k | 10.8k (median 9.7k) | 6.9k | 6.8k (median 7.0k) | under: watch (B19) |
| Abbey opened | about half | 11 of 24 | 11 of 12 | 11 of 12 | over: watch (B19) |
| Market clears | ~85% | 87% | - | 90% (E 95, D 87, C 82, B 81, A 86, S 97) | 3 up: this bot leans on gear most |
| Tower market | ~78 | 77.7 | - | 79.4 (75-84) | yes |

What each piece, stat and skill is worth is measured with `godot/dev/worth_par.py` (the round's file has the table).

### R107, the New Game+ rival (Godot, 2026-12-18, seeds 7700-7711, 12 full bots: 100 days, then NG+1 to NG+5 at 60 days each)

**Why.** B17: after R106 the rival won ~57% of New Game+ duels (118 duels here) against 65-75%. A per-duel log of the
bot (`LOTD_RLOG=1`, below) showed the rate flat from NG+1 (61%) to NG+5 (57%), so the ascension rules were not the cause.
A cycle meets the rival earlier in its climb: 60-day cycles leave out the late duels the first game wins at level 32+
(85%), and at the same level the NG+ army trails (hero level 15-25: 64% first game, 55% NG+).

**What changed:** `RIVAL_NGP` 0.8 (`game_rival_trials.gd`): in New Game+ the rival comes with 80% of its HP and attack.
The New Game+ notice says so (EN and TR). The first game is untouched: its bots read the same to the digit.

| | Before | After |
|---|---|---|
| Rival, first game | 72% of 29 | 72% of 29 (the same duels) |
| Rival, NG+1-5 pooled | 57% of 118 | 68% of 116 |
| Rival per cycle NG+1..5 | 61/58/55/54/57% | 64/74/70/58/75% |
| Gates, sieges, Tower, gold, expeditions, crypt raids | R106's curve | unchanged (within a seed's noise) |

Where the rival waits matters far more than its weight: in NG+ the duels in the Hollow Cathedral are won 6 of 25 even
at 80%, the first three gates 41 of 46 (see B18).

### R106, New Game+ (Godot, 2026-12-18, seeds 7700-7707, 8 full bots: 100 days, then NG+1 to NG+5 at 60 days each)

**Why.** The bug hunt (#199) saw NG+3/5 bots clear the Rat Warren 13-29%. Measured properly, the realistic curve (one
bot playing cycle after cycle, two rules a cycle on the Keeper's path) had a different and bigger problem: gates
stayed easy (91-94%) while **sieges** fell 76 -> 78 -> 50 -> 41 -> 22% and the **rival** 60 -> 41 -> 64 -> 38 -> 25%
from NG+1 to NG+5. Cause: the advice moves gate foes out of reach by levels (`REC_NGP`), but sieges (at the hero's level
minus `SIEGE_LV`) and the rival (the hero's level + 1, growing past the top gate) are built from the hero's own level,
so the +15% a cycle could not be out-levelled and stacked on every ascension rule (Cold Town, Deep Scars, The Book
Hungers ... cost sieges ~30 points at NG+5 on their own). The Warren's wall is the start of a cycle: level 1, the only
open gate, advice already at level 4 at NG+5.

**What changed** (all in `game_data.gd`; cycle 0 is untouched: its 100-day bots read the same to the digit):
- `NGP_MATCH` 0: sieges and the rival take none of the New Game+ foe growth; their NG+ edge is the rules'.
- `NGP_GATE` [.35, .7, 1 ...]: the Rat Warren takes 35% of the growth, the Sunken Crypt 70% (advice at NG+5: Warren 2,
  Crypt 8). The Rift keeps the full growth.
- `REC_NGP` .5 -> .35: carried titles, mastery and the unique made later gates easy at the old advice.
- `NGP_REWARD` .25 -> .2 a cycle: NG+5 purses reached 20-22k in 60 days.
- `sbFloor`: the rival and secret masters grow (`SB_GROW`) past the top gate's moved advice, not its base safe level.
- `pactFoeK`: the advice reads Thick Hides and Sharp Claws.
- The New Game+ notice, Settings and the Codex say where the growth lies lighter (EN and TR).

| Cycle | Clears before -> after | Sieges held | Rival won | Tower at day 60 | Gold at cycle end | Deaths a run |
|---|---|---|---|---|---|---|
| first (100 days) | 87% (unchanged) | 84% | 74% | 84.8 at day 100 | 11.9k | 13% |
| NG+1 | 91 -> 89% | 76 -> 84% | 60 -> 62% | 70.4 -> 70.9 | 8.0 -> 9.5k | 9 -> 11% |
| NG+2 | 92 -> 90% | 78 -> 86% | 41 -> 50% | 69.4 -> 71.8 | 11.7 -> 8.2k | 8 -> 11% |
| NG+3 | 92 -> 89% | 50 -> 79% | 64 -> 53% | 63.4 -> 66.9 | 10.4 -> 8.5k | 8 -> 11% |
| NG+4 | 92 -> 90% | 41 -> 82% | 38 -> 67% | 65.6 -> 67.2 | 10.4 -> 11.8k | 9 -> 11% |
| NG+5 | 94 -> 89% | 22 -> 76% | 25 -> 40% | 64.9 -> 67.8 | 19.8 -> 16.0k | 7 -> 12% |

Per-gate after (NG+1..5): Warren 92-96%, Crypt 87-91%, C 85-88%, B 79-84%, A 81-93%, S 92-95%. Expeditions 79-86% and
crypt raids 73-84% in every cycle, both before and after. Sieges and the rival are per-cycle deltas of lifetime tallies
(about 5 sieges and 2 rival fights a bot a cycle, so a cycle's rival figure swings +-12 points; pooled NG+1-5 the rival
went 46% -> 54%).

**Probes** (fresh saves at the ascension level, no carry; 8 bots): NG+3 with three rules, 60 days: sieges 36 -> 59%
(first try at a 40% share). NG+5 with five rules, 60 days: Warren 79 -> 90%, sieges 4 -> 66%, rival 42 -> 50%, clears
86 -> 83% (B 88 -> 71%: the hard case without a carried unique, at the lower advice). Worst case, NG+5 with ten rules
and the three foe pacts, 30 days: Warren 63 -> 69%, all clears 63 -> 70%, sieges 0 -> 41%; its level 1-4 Warren runs 17 -> 33% (from level 5 on, 96%).

### R104, rival and economy (Godot, 2026-12-17, seeds 7700-7711 and 9100-9111, 24 bots x 100 days each)

"Before" is main after R102/R103 (the R102 after-column, re-run on 12 bots: the same). R104 changed one rule: a Tower
foe's floor bonus to XP (x 1 + floor/12) now fades on foes below the hero's level (`twXpK` in `game_runs.gd`: down to
`TW_XP_MIN` 25% at `TW_XP_FADE` 10 levels over). The gold trace (`LOTD_GSRC=1`, below) showed why one rule closes three
items: the weekly Tower climb lifted the hero ~8 levels, the rival grows with the hero's level past the top gate
(`SB_GROW` in `makeRival`), and empowering a minion is capped at the hero's level + 2, so the higher ceiling soaked up
the late gold (the bot spent ~85k more on fusing and ~35k more on empowering than before R102).

| Band | Target | Before (R102) | After (R104) | Met? |
|---|---|---|---|---|
| Full clears | 1-3 over market | 88% | 88% (E 86, D 85, C 78, B 74, A 75, S 96) | yes (+1 over market) |
| Hero level at day 100 (B16) | | 57.5 | 53.3 | the Tower still the fastest XP at your level |
| Rival challenges won (B15) | 65-75% | 58% | 69% | yes |
| Gold held at day 100 (B3) | 10-20k | 8.7k | 10.8k (median 9.7k) | at the floor of the band |
| Tower full | ~85-90 | 85.9 | 83.6 (79-89) | ~1.5 low (B10 watch: fewer levels) |
| Sieges held | 80-87% | 86% | 86% of 187: t1 89, t2 79, t3 82, t4 96, t5 100 | yes |
| The Purge | 70-80% held | 7 of 8 | 7 of 7 | fought: yes |
| Expedition nights held | 75-80% | 81% | 81% | one over |
| Vane Abbey opened in 100 days | about half | 15 of 24 | 11 of 24 (days 84-98) | yes |
| Crypt raids repelled | 80-85% | 81% | 81% | yes |

**The market bot in Godot** (24 bots, same seeds; first Godot measurement, replacing R41's JavaScript numbers): clears
87% (E 93, D 88, C 82, B 76, A 78, S 94, SS 100), Tower 77.7 (68-87), level 50.4 at day 100, gold 26.9k (median 23.6k;
R41 JS: 38-45k, median 14-19k). The full bot is +1 over it. B and A sit a few points under the 80-85% band, inside
the noise of ~190 runs a gate; E stays easy (B1). The "each system off" matrix was not re-run (20 bots per switch,
~16 hours on 4 cores); its table below is still R41's.

**Where the gold goes** (`LOTD_GSRC=1 python3 godot/dev/bots_par.py ...` writes `<seed>.gsrc`: gold in and out per game
function). Full bot, per game, after R104: in, banked loot ~388k, trophies ~217k, expeditions ~128k, bounties ~62k,
apprentices ~32k; out, empowering ~363k, building ~202k, fusing ~182k, carved heads ~25k, brewing ~23k. The day-100 purse is what is left
after empowering, so it follows the hero's level more than income.

### R102, gameplay depth (Godot, 2026-12-17, full bot, seeds 7700-7711 and 9100-9111, 24 bots x 100 days)

Measured in Godot with `godot/dev/bots_par.py`. "Before" is main at #192; "after" is this round's code. R102 changed no
foe numbers: it tied systems together (the Inquisition hears of the Throne, the phylactery and the rival; its patrols
harden expeditions; pages every 2 levels), fixed the expedition night odds, gave the B gate its own tier shares, and
taught the full bot to climb one ten-floor Tower band a week and to keep squads home on siege nights.

| Band | Target | Before (#192) | After (R102) | Met? |
|---|---|---|---|---|
| Full clears | 1-3 over market | 89% (E 86, D 84, C 81, B 78, A 81, S 97) | 88% (E 86, D 85, C 79, B 77, A 75, S 96) | yes (market not re-measured: R41 88-90%) |
| Tower full (B10) | ~85-90 | 81.0 (70-89) | 85.9 (79-97) | yes |
| Hero level at day 100 | | 49.1 | 57.5 | the weekly climb's XP (B16) |
| Sieges held | 80-87% | 86% of 191 (8.0 a bot): t1 84, t2 81, t3 97, t4 100 | 86% of 182: t1 84, t2 89, t3 83, t4 93, t5 88 | yes |
| Siege tier at day 100 | | 3.50 | 3.92 | |
| The Purge (B13) | fought; 70-80% held | 0 fought | 8 fought in 24 games, 7 held (a small sample) | fought: yes; held: watch |
| Expedition nights held (B9) | 75-80% | 88% of 2269 | 81% of 1894 | one over the band |
| Vane Abbey opened in the 100 days (B12) | about half | 0 of 24 | 15 of 24 (days 77-98) | yes |
| Torn pages at day 100 | | 16.2 | 21.3 | |
| Rival challenges won | 65-75% | 72% of 69 | 58% of ~60 (B15) | watch |
| Crypt raids repelled | 80-85% | 83% | 81% | yes |
| Gold held at day 100 | 10-20k | 15.8k | 8.7k (B3) | just under |
| B-gate tier advice (B11) | ~75% at the advice | Hard 18, Brutal 20 (16%), Nightmare 22 (13%) | Hard 19, Brutal 23, Nightmare 26 | yes (probe below) |

How each item closed:

- **B9 (expeditions too safe).** Two causes. The night odds the bot (and the dawn "press on (x% tonight)" line) read
  multiplied in the Haul, which never decides whether a night holds, so every night looked ~10 points riskier than it
  was; `expNightOdds` is now Approach x Fight. And nothing outside the order touched its risk: the Inquisition's road
  patrols now make the Approach `EXP_PATROL` 5% harder per siege tier above the first (3% gave 83%; 5% gives 81%, 79% on seed 7700). The bot also keeps
  squads home on a siege night (it lost ~5 points of sieges to empty walls; the rule that a squad away is off the walls
  stays, as the War table says).
- **B10 (full Tower ~3 low).** The full bot only climbed after its 100 days, so it never met the Tower's floors, wardens'
  hearts and pages, Tower trophies or the Tower band. Climbing one band a week (unlimited weekly climbs gave level 62
  and Tower 88 on 4 bots) puts it at 86.
- **B11 (B tier advice 3-4 levels low).** `REC_TIER_GATE[3]` gives the B gate its own shares (.25/.265/.2) for its steeper
  tiers. Tier probe (Godot, market, seeds 7700-7703, 45 days, gate B, small samples): Hard 43% at 18, 100% at 22;
  Brutal 0-50% at 22, 100% at 24; Nightmare 0% at 24, 100% at 26, consistent with R41's probe (Brutal 57% at 22,
  91% at 24; Nightmare 41% at 24, 85% at 26).
- **B12 (the abbey never opens).** Torn page i waited for level 2 + 3i, so the twentieth page (the deep key) needed level
  59, which no first game reaches by day 100 (the full bot ends at ~50-58). `PAGE_STEP` 2 puts it at level 40; with the
  weekly climb reaching floor 80, the key turns on day 77-98 in 15 of 24 games.
- **B13 (the Purge almost never fought).** A game holds only ~8 sieges and the tier climbs one step per two held in a
  row, so tier 5 was out of reach. The Inquisition now counts three great deeds as held sieges (`STIER_NOTICE`: the
  Throne of Ash broken, a phylactery bound, the rival ended or spared), which ties the siege arc to the story.

### R41 (JavaScript bot, 2026-12-04, seeds 7700 and 9100, 40 bots x 100 days)

The second balance pass, after every Phase 6 round (R32-R40, R42-R46). Measured first, then tuned ([history/balance-to-r41.md](history/balance-to-r41.md) has the history). R41 changed four numbers: `STIER_K` t1 .85->.75 and t3 4->4.5, `CR_POW` 1.2->1.3, `DIFF.foeAtk` A 8->7 (with
`REC_AT` A following; `REC_BASE` unchanged at Lv20). The table is after those changes; "before" is the same matrix on main
at #86.

| Band | Target | Before (#86) | After (R41) | Met? |
|---|---|---|---|---|
| Market clears per gate | ~80-85% (E-A) | E 91/91, D 91/90, C 84/85, B 81/83, A 78/70, S 94/94 | E 91/91, D 91/90, C 84/85, B 81/83, A 84/78, S 95/94 | C-A yes; E/D 91% (left easy for new heroes, B1); S farmed |
| Market aggregate | (reads ~3 over, the S farm) | 88/87% | 90/88% | as R31 |
| Full vs market per gate | 1-3 points above on Normal | full on Normal 91/91% | 91/91% | yes (+1-3); on Hard full is 88-89%, near market |
| Full clears (Hard where cleared) | | 88/88% | 89/89% | |
| Recommended level | ~75% at the advice | A Lv20 65% | A Lv20 77-78% (push 82%), S Lv26 82-84% | yes |
| Tier advice (Hard/Brutal/Nightmare) | ~75% at the advice | B Hard 69% at 18; B Brutal 16% at 20, B Nightmare 13% at 22; A and S 50-80% at theirs | (unchanged) | B Brutal/Nightmare advise 3-4 levels low (B11) |
| Tower market / full | ~78 / ~85-90 | 77-79 / 81-82 | 79-80 / 83 | market yes; full ~3 low (B10) |
| Sieges held (full) | 80-87%, each tier 75-95% | 80/79% (t1 72-73, t2 78-82, t3 96-100, t4 86-89) | 82/82% (t1 78-81, t2 78, t3 90-98, t4 75-100 of 8-15) | yes |
| The Purge | 70-80% | 1 fought in 80 bots | 0 fought | unmeasured: bots rarely reach tier 5 (B13) |
| Crypt raids repelled | 80-85% | 86/90% | 86/86% (probe 84/84%) | yes, at the top |
| Rival challenges (and the Successor) | 65-75% | 67/73% | 66-68% | yes |
| Expedition nights held | 75-80% | 87/87% | 84-87% | no: the bot sends only at good odds (B9) |
| Gold held at day 100 | 10-20k | full 14.1/12.8k; market 38/45k avg, 19/14k median | full ~14k | full yes; market average high (B3) |
| No-skill bot | clearly below | 29%, Tower 32 | (unchanged) | yes |
| Stat builds (Will + one), market 7700 | within ~4 points | | Con 91%, Str 93%, Int 95%; Tower 79/79/83 | yes (4 points) |
| NG+ cycles 1-3 (full, 20 bots, 60 days each) | on the gate curve | c1 89%, c2 90%, c3 92%; Tower 65/64/63 at day 60 | | yes (R38) |
| First-seen days (R38, medians) | +-5 days of target | town 5, faith 13, Tower 13, orders 17, sieges 18-20, rival 23 | | yes |

**Each system off** (full, 20 bots, seed 7700; baseline 88% clears, Tower 80.8, sieges 84%, crypt 84%, rival 67%; a
20-bot sample swings about +-5 points on sieges and +-8 on the rival):

| Off | Clears | Tower | Sieges | Crypt | Rival | Reads |
|---|---|---|---|---|---|---|
| spirits | 83% | 77.4 | 66% | 81% | 57% | the biggest single system: 5 points of clears, 18 of sieges |
| crypt | 85% | 80.4 | 77% | | 51% | 3 points, 7 of sieges (its bodies and posts) |
| dead (R46) | 87% | 79.5 | 75% | 85% | 72% | 9 points of sieges |
| research | 88% | 80.7 | 78% | 90% | 75% | 6 points of sieges |
| weather | 87% | 81.7 | 80% | 86% | 59% | |
| purse, cuts, deep, gods2, marks, pace, pgate, ranks, pit, scars, story, succ, inq | 88-89% | 79-83 | 81-89% | 84-87% | 62-79% | within noise |
| raid (expeditions) | 89% | 84.0 | 89% | 89% | 77% | better off: a squad away is an army thinner at home (B9) |
| spokes | 89% | 83.4 | 84% | 84% | 85% | the rival line is noise at 20 bots |

`pgate` and `ranks` (R39) still measure within noise: the bot's armies wipe ranks either way (R39's As built).

## 4.3 What we have learned

1. **Combat is alpha-strike.** Strong bots end most rooms in one action, so level offsets barely move results, and
   turn-count scores floor out around 4 for an over-leveled player. Design that relies on long fights only works where
   the player is not far ahead. (Gap G2.)
2. **One-shots hid everything.** Before the tether, ~97% of hero deaths from the B gate on were one blow at full HP (foe
   hits 0.8-1.1x max HP at B-S, 1.6x in the Tower, 5x in the Rift), so foe attack barely moved those gates. With the
   tether, foe attack matters again (B/A/S `foeAtk` 5.2 / 4.2 / 4.5).
3. **Stacked multipliers become walls.** Foe multipliers stacked past ~3x HP per hit stop being harder and start being
   impossible. Prefer rules (an extra elite, a phase sooner, an affix) over bigger numbers.
4. **Bots farm the S gate ~15 levels over.** Its losses were back-row one-shots, so S looked easy only because it was
   farmed; at its Recommended level it is on target.
5. **Late income outruns every capped sink.** Tempering stops once every line is at its best, mausoleums cap at five,
   buildings at three levels. Headstones and Awakening now absorb a lot (~186k and ~60k a bot), but income keeps growing
   with level and difficulty. (Gap G10.)
6. **Constitution needed an army hook.** It was the one stat that gave the army nothing; 1% minion HP per point fixed the
   gates, and it still trails in damage-decided endless modes.
7. **Bosses stacked before one soul per boss.** Armies ended as ten or more Pale Sovereigns and no vanguards.
8. **The Recommended-level model drifts.** `gateRec` shifts the measured `REC_BASE` with the tuning; a test fails once
   the shift passes `REC_DRIFT` (2 levels), and then the gate must be re-measured.
9. **Collection perks are small by design** (R16). Three inscriptions are worth under half a Tower floor (market bot:
   Tower 83 with them, 82.6 without), and the 27 cosmetics change no rule at all, so the bot numbers are the same with them.
10. **Late armies outgrow siege multipliers.** Tiers 3-5 meet an army that wipes a wave before it acts, so they held
   97-100% at 1.5-2.2x and only began to bite past ~4x (R31: 6/7/8.5x). Gates answer foe attack per gate very
   differently (B fast, C slow), so tune each gate on its own.
11. **The aggregate clear is mostly the S farm.** The market bot spends 40% of its runs on S, 10 levels over, so read
   gates one by one.
12. **A bot's policy can hide whole systems.** Until R102 the full bot climbed the Tower only after its days, so in every
   measured game the Tower's pages, wardens' hearts, Tower trophies, the Tower band and the abbey's deep key never
   happened, and the abbey looked unreachable. When a target is missed, first check that the bot actually plays the
   system the way a player would.

## 4.4 Known problems

Open problems first; the B-numbers are named by the roadmap.

| # | Problem | Status / idea | Roadmap |
|---|---|---|---|
| B1 | `market` sits a few points over the ~85% target on gates | R41: C-A 78-85%; E and D stay at 90-91% (left easy for level-1 heroes); S 94-95% because the bot farms it 9-13 levels over. The aggregate reads 88-90% for that reason. Open only if the S farm should bite | R31, R41 |
| B3 | Late gold surplus | Full bot ~14k at day 100 at R41 (target 10-20k, met since R33's sinks); 8.7k after R102, 10.8k after R104 (the purse is what empowering leaves, so it tracks the hero's level). The market bot, which ignores the side sinks, averages 27k in Godot (median 24k); every evening from day 81 it holds ~57k (median 36k), about the same after R114 | R4, R33, R104 |
| B4 | The `full` bot's Rift depth (~13) is far below `market` (~31) because it spends days elsewhere | Measure the Rift with a dedicated probe, not the 100-day average | R9 |
| B5 | Trial scores floor out for over-leveled players | Trials use Throne strength and a fair level per tier; foes carry kits. Revisit with boss kits | R1, R2 |
| B20 | The New Game+ rival may be a little easy | C2: beaten 25 of 31 times in NG+1-2 (81%, target 65-75%, +-7 at this size) after its 20% discount went. Re-measure with more bots before touching it; lever: `RIVAL_NGP` over 1 | C2 |
| B6 | Balance has never been checked by a human | R41: still open, no log yet (see the play log table). The tool is ready: Records, Export play log, then the bot with `{"log":...}` (4.6) | R15, R41 |

**Closed:** B18 (the rival by gate) and B19 (sieges, the abbey, late gold), both in C2 (4.2). B17, the New Game+ rival (R107, 4.2). The Rat Warren and sieges in New Game+ (R106, 4.2). B15 (rival won 58%) and B16 (the Tower's XP lifted the hero ~8 levels), both in R104 by fading the Tower's floor XP below the hero's level (4.2). B9 (expeditions too safe), B10 (full Tower low), B11 (B-gate tier advice), B12 (the abbey never opens), B13 (the Purge never fought), all in R102 (4.2). B2 (Constitution builds trailed Strength and Intelligence); B7 (Daily quest is a free stat point a day (~100 points over a game)); B8 (Hero could carry rooms alone, then fell far behind the army late); B14 (180 lines still English in Turkish mode). Their history is in [history/balance-to-r41.md](history/balance-to-r41.md).

## 4.5 Levers

| Lever | Where (`godot/game/`) | Moves |
|---|---|---|
| `DIFF.hp`, `DIFF.atk`, `DIFF.gate[]` | `game_data.gd` | Foes and minions together |
| `DIFF.armor[]`, `DIFF.foeAtk[]` | `game_data.gd` | Living foes only: fight length and danger per gate |
| `DIFF.xpBase`, `DIFF.xpExp`, `DIFF.farm*` | `game_data.gd` | Leveling pace, farming falloff |
| `REC_BASE`, `REC_AT`, `REC_TIER`, `REC_TIER_GATE` | `game_data.gd` | The advice shown to players (re-measure when the drift test fails); the B gate's own tier shares (R102) |
| `PAGE_STEP`, `PAGE_CHANCE`, `ABBEY_TOWER`, `ABBEY_PAGES` | `game_faith_story.gd`, `game_abbey.gd` | When torn pages come (level 2 + 2i, R102) and what the abbey's deep key asks (Tower floor 70, round 8) |
| `HEAT` | `game_gate_rules.gd` | Hard / Brutal / Nightmare foe and reward multipliers |
| `TW` | `game_data.gd` | Tower growth, armor, attack |
| `RIFT_*` | `game_skills_market.gd` | Rift depth scaling and drops |
| `TETHER`, `SB_TAKE` | `game_faith_story.gd` | How much the front row protects you; Guard's cost |
| `CON_*`, `STR_*`, `INT_*` | `game_player.gd` | What each stat point gives |
| `RAISE_*`, `SHATTER_*` | `game_runs.gd` | Army growth and loss |
| `SIEGE_*` | `game_phases_town.gd` | Siege strength and pay |
| `RIVAL_*` | `game_rival_trials.gd` | Rival strength, schedule, stash; `RIVAL_NGP` (R107; 1 since C2) its HP and attack in New Game+; `RIVAL_BASE`, `RIVAL_RISE`, `RIVAL_RISE_AT` how it grows with you (C2; base 0.14 since round 8) |
| `CLEARS`, `WORTH`, `DAY_XP`, `HOLD_PAY` | `game_nights.gd` | What a night pays: drops, gold, XP, held rooms (round 8) |
| `RISE`, `WEAK`, `NEVER`, `RAGE` | `game_nights.gd` | Night foes: the gate's own, the hunter in doubt, the one who has never lost and how his blows grow from turn 9 |
| `NEVER_ROUNDS`, `NEVER_LONG`, `NEVER_HAND`, `NEVER_RAGE`, `NEVER_GATE` | `game_turns.gd` | The same hunter where every fighter has its turn: length, strikes a round, rage, and strikes by gate (R117) |
| `PITCH`, `BOLT`, `VESH` | `scripts/night_rules.gd` | What a gate's supply and Vesh do for one night (R119); each gate's held-room gift is in its own file (`_gift`) |
| `MANY` | `game_last_page.gd` | How many named ones burned make which ending |
| `TW_XP_FADE`, `TW_XP_MIN` | `game_runs.gd` | How fast the Tower's floor XP bonus fades on foes below the hero (R104); through the hero's level it moves the rival (`SB_GROW`), the empower ceiling (hero level + 2) and so the late purse |
| `ARC_*`, `RECL_K`, `BOOK_K` | `game_rival_arc.gd` | The rival's war: chapters, their siege, their gate, the Reckoning |
| `TRIAL_*` | `game_rival_trials.gd` | Trial strength, par, hearts |
| `AWAKEN_*`, `TEMPER_*`, `HEAD_*`, `MAUS_*` | `game_phases_town.gd`, `game_faith_story.gd` | Late gold sinks |
| `ALTAR_FAR`, `ALTAR_CATCH` | `game_skills_market.gd` | R114: how far under you a minion rises at half price at the Bone Altar |
| `SPEAR_K`, `BLAST_K`, `BONE_HP`, `HIDE_DR`, `WELL_K` | `game_makes.gd` | R114: what each path's skills do for the army |
| `COMPOUNDS`, `MARK`, `CORPSE_CONDS` | `game_skills_market.gd`, `game_gate_rules.gd` | Army depth |
| Capstone and pact constants | `game_progression.gd` | Paths and New Game+ |
| `NGP_FOE`, `NGP_REWARD`, `REC_NGP`, `ASC_*` | `game_data.gd`, `game_asc.gd` | Foe growth per ascension level (+15%), rewards (+20%, R106), how far the advice moves with it (.35, R106), and each rule's cost and reward |
| `NGP_GATE`, `NGP_MATCH` | `game_data.gd` | R106: each gate's share of that growth (Warren .35, Crypt .7) and the share of fights built from the hero's level (sieges, the rival: 0) |
| `STIER_K`, `SIEGE_RISE`, `SIEGE_RISE_AT`, `STIER_PAY`, `STIER_NOTICE` | `game_siege2.gd` | Siege tier strength (0.8/1.9/4.1/4.7/3.2 since round 8, times 6% a level from 8 to 32 past the hardest gate) and pay; the deeds that count as held sieges (R102) |
| `CR_POW`, `CR_GAP`, `CR_TRAP` | `game_crypt.gd` | Crypt raid bands' strength (R41: 1.3), the gap between raids, trap costs |
| `RANK_TIER`, `PG_TW_FLOOR`, `GI_GATES`, `PURGE_TBL` | `game_fights.gd` | R39: from which siege tier waves come in ranks, the Tower floor the phase gate starts on, the Grand Inquisitor's gates, the Purge's waves |
| `EXP_*`, `RAID_K`, `RAID_MIN`/`MAX` | `game_exp.gd` | Expedition odds per step (cover, types, bonds, curse, press, the Inquisition's patrols `EXP_PATROL`) |
| `SUCC_K`, `SUCC_WAIT`, `SUCC_BEAT` | `game_after.gd` | R36: the Successor's strength, arrival and how long it stays |
| `PURSE_VAL`, `PS_*` | `game_purse.gd` | R33: what each side currency is worth at the converter, and its exits |
| `SPK_*` | `game_spokes.gd` | R34: how the Pit, the crypt, apprentices and nemeses feed each other |
| `ST_*` | `game_story.gd` | R35: a minion's story and its feedback |
| `WX_SYS` | `game_wx.gd` | R42: what each weather does to each system |
| `DEEDS_SPOKE`, `BOONS2` | `game_pantheon.gd` | R43: the gods' deeds in the spokes and their second boons |
| `MK_*`, `DP_*`, `DM_*`, `CUT_*` | `game_marks.gd`, `game_deep.gd`, `game_dead.gd`, `game_cuts.gd` | R44-R46 and R37: marks, the deep places, the dead's knowledge, the finished cuts |
| `UNLOCK`, `PACE_BREW_TRO`, `PACE_WS_HELD`, `FM_FORM_AT`, `ABBEY_TOWER` | `game_pacing.gd`, `game_data.gd`, `game_phyl.gd`, `game_abbey.gd` | R38: when each system opens |
| `INQ_WORK` | `game_board.gd` | R32: the Inquisition's contracts |

## 4.6 How to measure

The balance bot is `godot/tests/balance_test.gd`, run by `godot/dev/bots.gd`. It takes one JSON argument and prints
`BOTS {...}` with its results. It is slow in Godot (a 2-bot, 30-day market run takes about 2.5 minutes; a full 100-day
bot about 5), so run big ones in the background and write the output to a file. `python3 godot/dev/bots_par.py OUT OPTS
SEED N [SEED N...]` (a first seed and how many, in pairs) runs one bot per core from a copy of `godot/` and prints a pooled summary (24 full bots x 100 days
take about 50 minutes on 4 cores); `--sum OUT` re-reads a finished run, and a `"cycles"` run is summed per cycle (its sieges, rival and expedition counts are lifetime tallies, so read a cycle as the difference from the one before).

```sh
B="godot --headless --path godot -s res://dev/bots.gd --"
$B '{"bots":2,"days":30,"modes":["market"]}'                 # a quick look
$B '{"seed":7700,"modes":["market","full"]}'                  # the standard pair; run seed 9100 too (results swing ~7 points per seed set)
$B '{"modes":["full"],"off":["raid"]}'                        # what a system is worth
$B '{"byLvl":true}'                                          # clear rate by hero level (Recommended levels)
$B '{"tiers":{"gates":[3,4,5],"heats":[1,2,3],"near":20,"every":3}}'   # tier advice probe
$B '{"seed":7700,"bots":20,"modes":["market"],"ngp":1,"asc":[...]}'    # New Game+ and ascension rules
$B '{"days":100,"modes":["full"],"cycles":5,"cycleDays":60}'          # one bot playing NG+1..5 after its first game (R106)
$B '{"days":60,"modes":["full"],"tune":{"GameData.NGP_MATCH":0.25}}'  # a tuned copy: sets rules constants first
python3 godot/dev/duels_par.py '{"trials":1}' OUT/*.saves           # the rival in every gate and sieges from bot saves ("saveAt"), in ~2 minutes; "reach":12 searches how strong they should be (C2)
LOTD_RLOG=1 python3 godot/dev/bots_par.py OUT OPTS SEED N            # also OUT/<seed>.rlog: one line per rival duel (R107)
python3 godot/dev/bots_par.py OUT '{"days":100,"modes":["full"],"nights":"fair"}' 7700 12 && python3 godot/dev/nights_sum.py OUT   # the campaign as it is now, won by night
python3 godot/dev/rooms_sum.py OUT 61   # how many actions its rooms took from day 61
python3 godot/dev/duels_par.py '{"trials":1,"kinds":["night"]}' OUT/*.saves   # the fights of a night alone ("whats", "with")
$B '{"log":"path/to/play-log.json"}'                         # replay a human play log (Records, Export play log)
$B '{"bots":1,"days":30,"modes":["full"],"saveAt":[10,20,30]}'         # also print the bot's saves on those days
```

- `"turns"`: `"fair"` or `"plain"`: every fighter has its turn, your dead played by `dev/turns_brain.gd`; also in `duels.gd` and `night_bot.gd`. `rooms_sum.py` then counts rounds and presses.
- `"nights"`: `"fair"` burns the nameless and, when it is nearly dark, its own; `"kind"` burns nobody, `"cold"` anybody; `"none"` keeps
  the campaign of before (a run wins a gate) and only writes the log. `"again":3`: another night in a won gate every third day. The bot learns a
  gate as it goes (`dev/night_walker.gd`). Without the option it plays the old campaign, so older tables stay comparable.
- `"stats":[...]`, `"mods":"a"|"b"`, `"mod":"skill:a"`, `"faith"`, `"ult"`, `"heat"` measure builds and choices.
- A change that should not move the rules (a speed or clean-up rewrite) must give the same bot output on a fixed seed
  before and after: run `{"bots":1,"days":30,"modes":["full"],"saveAt":[10,20,30]}` on main and on the branch and compare.
- Any new random roll must be skipped when its feature is off, or it reshuffles every fixed-seed bot.
- Write every new measurement next to the constant it justified, and add the headline numbers to 4.2.
- When a round adds a system, teach the `full` bot to use it and add an `"off"` switch, so its worth can be measured.
- The play log table, the ascension probe (R10) and every per-round measurement from R1 to R41 are in
  [history/balance-to-r41.md](history/balance-to-r41.md). Difficulty constants and their reasons: [docs/tuning.md](../tuning.md).
