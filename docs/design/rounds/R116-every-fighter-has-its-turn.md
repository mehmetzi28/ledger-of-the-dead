# R116. Every fighter has its turn

**Status** (2026-12-31): decided, the next big round ([05-roadmap](../05-roadmap.md)). Parts 1 to 3 of section 10 are done (#341).
Mehmet tried part 3 and wants it in every fight. Part 4's motions are done; its sounds are made, but nobody has listened yet. Part 5 is done: with the switch on, every place of section 6. Parts 6 and 7 are written, not tested. One thing differs from
the spec: Tower floors keep their four foes, as a floor of three would pay less. Question 1 of section 11 is taken as recommended; 2 and 3 are **open**.

Design spec, 2026-12-31. Mehmet: "make the game fully turn based"; from three choices, "I command every fighter".
Numbers marked * are my starting guesses for the Balance Designer. The rest was read in the code or the player's log.

## 1. The core

A **round** is what the game calls a turn today: everyone acts once. Inside it each fighter has a **turn**.

1. You act first, with everything you have today (strike, siphon, ward, skills, potions, Guard, ultimate).
2. Then the sides mix, spread evenly, until all have acted. (If they outnumber your dead, a foe comes first.)
3. The round ends: poison and the like, mana, cooldowns, hazards, new foe intents.

On each of your dead's turns the fight waits. You pick a move and a target. Nothing of yours acts without a press.

## 2. Turn order

| Question | Rule |
|---|---|
| Who goes when | Your dead: army order, as today. Foes: the order they stand in, a boss first. No speed stat, no dice, so no new random roll |
| Mixing | Fighter i of a side of n sits at (i - 0.5) / n; the lowest goes first, yours on a tie. Four against one boss: two of yours, the boss, two of yours |
| When it is set | At the start of each round. The fallen drop out. Whoever is raised, called or summoned waits for the next round |
| Changing it | **Wait**: this fighter goes to the end of the round, once a round |
| Haste, Swift | The extra half blow comes right after the fighter's own turn, on the same target |
| Freeze, roots, Keymaster's Lock | The fighter's next turn is lost, and shows as lost in the order. If it has acted this round, that is its turn next round |
| "Fast" bosses | As today: great blows come more often, never two turns a round |
| Great blows | Gathered on the boss's turn, struck on its next one. Everyone of yours gets a turn between the two |
| Counted in rounds, at the end | Poison, bleed, burn, blight, cooldowns, mana, hazards, Frenzy, "every second turn" kits, Wrath |
| Hexed and Hasted | If given to someone who has already acted, this round does not count |

The counter `r.turn` keeps its meaning (a round). About 200 places in 28 files of `godot/game` read it, and keep working.

## 3. What a minion can do

Three buttons and Wait. **Strike** is always there. The **role move** takes the turn instead of a strike, and cannot be used
two turns running: that is the choice. The **Elder power** exists already and stays once a fight; it now costs that minion's
turn, not yours.

| Role | Strike | Role move (rests one turn) | Elder power |
|---|---|---|---|
| Vanguard | front row only, as today | **Taunt**: until its next turn foes must hit it, it takes half*, and Sundering Blow lands on it | Hold the Line |
| Striker | anyone | **Focus**: a sure crit on a foe that gathers or carries a condition, else a plain strike. It breaks a gathering blow, once a fight for each striker | Execute Order |
| Mender | a foe, or **mend** the ally you click | **Bone Shield**: a ward of 150%* of its attack, on you or any ally; 300%* while a foe gathers; at most 60% of its health | Last Rites |
| Reaper | cleaves a second foe, as today | **Execute**: double damage under 40% health or on a sundered foe, no cleave | Collect |
| Hexer | a blow that leaves its condition | **Curse**: its condition on every foe in the target's row, a turn longer than a strike's, no damage | Doom |

**Stopping a great blow opens the foe** (added 2026-12-31, not tested yet). When a gathered blow that would cost you health (`L_GameTurns.BLOWS`) is stopped,
the foe is sundered for 2 rounds (+25% damage taken; the round it happens in counts), and if it falls in that time its body is Clean (+8 to the raise),
unless it died in a way that raises better (Undone, Preserved).
A blow counts as stopped when Focus breaks it, when a taunting vanguard takes it (Sundering Blow, or an Edict meant for another), or when it costs your side no
health: a ward took it whole, or a freeze broke it.

What this does to the things built on "minions act by themselves":

| Today | Becomes |
|---|---|
| Free orders, once a room by role | Gone: they are the role moves. Titles and tallies count each role's first use in a fight, so they keep their pace |
| Guard | Stays yours and costs your turn. You open the round, so it lasts until your next turn |
| Rally (Commander) | Stays free, once a room, and covers the round |
| Extra Order charm, the Saint form's extra order, "order again" gear | Once a fight, a role move does not rest |
| Bastion; Elder Commander's longer Taunt | That Taunt lasts one more turn |
| Traits and marks on a hit, a kill or a wound; runes; gear powers | Unchanged: they fire on that minion's blow |
| Echo, Bishop's tooth, Requiem | Unchanged: extra blows that you cause |
| Pale circlet | You choose who strikes for its wearer; the strongest is offered first |
| Things that grow each turn (Hundredth step) | Fights have fewer rounds: Balance raises the step |

## 4. Length: the main risk

The log is one player: ten days, two gates, level 7. Late numbers are from [04-balance](../04-balance.md) (days 61 to 100).

| Fight | Today, player's log (median) | Today, late (bots) | Target rounds | Target presses | Target time* |
|---|---|---|---|---|---|
| Ordinary room | 3 presses | 5.4 | 2 to 3 | 10 to 14 | under 30 s |
| Elite room | 3.5 presses | in the line above | 3 to 4 | 14 to 18 | 40 s |
| Boss room | 6.5 presses (8 with retries, 27 s) | 6.4 | 5 to 6 | 22 to 28 | 60 to 75 s |
| Day run, 4 rooms | about 45 s of fighting | | 12 to 16 | 55 to 75 | 2.5 min |

A day run then has over three times today's fighting time. I assumed 1.8 s for each of your turns and 0.6 s for each foe's;
today a press takes 1.3 s, the whole army's blows included.

How to get there:

- **Four of your dead fight; the others wait behind.** When one falls, the next steps up at the start of the next round. Nights
  already take four down. Bodies raised in a night also wait, past four. With six in the line every fight needs 40% more presses.
- **At most four foes stand at once**, a boss with three. The rest wait as a second rank (`rank2` does this today) and
  fill a gap at the start of a round. Tower floors: three.
- **Foe health is set in rounds of your side's damage**, the way `game_wake.gd` does it (`round_of`): ordinary 2.5*, elite
  3.5*, boss 5.5*, counting only the four who fight. Outgrown gates get that health at once, not an added rank; one or two* of
  the foes come up gathering, as their leaders do today.
- **Bosses by day** (2026-12-31; not climbs, not nights): 5.6* rounds, pulled at most 1.0 to 1.25 times, their blows cut to no less than half; in an outgrown gate
  7* rounds at half weight. Their first move comes a round later, two in an outgrown gate.
- **Foe attack x1.3*** for fewer rounds. Goal: the same health left after a room as today, and the same win rates. Late
  fights get longer, not harder, until people have played.
- **Animation**: a blow of yours 0.5 s, a foe's 0.6 s, at speed x1. The next press is taken while a foe is still moving.
- **One press is enough**: the last target stays chosen, so Strike is one key. Holding the key does nothing: each turn needs
  its own press. No "finish the round" button, no auto, no skip.

**Stop rule:** if Mehmet's own ordinary room takes over 45 s in part 3, cut rounds, not choices.

## 5. Foes

On its turn a foe does one thing, as today: strike, mend, a kit move (shield, call, burrow, mark, cleanse) or a boss move.
Intents are still rolled at the start of the round. If the target fell or a Taunt
pulls, the intent changes on screen at once. Shown over the foe: its intent, whom it aims at, its damage once
the bestiary knows it, and the flame of a gathering blow. Bosses keep their moves, phases and hazards. A phase changes the moment the line is
crossed, after that fighter's turn; the phase gate then holds until the boss has acted.

## 6. Where it applies

| Place | What happens |
|---|---|
| Day runs and hell gates, bosses, secret masters, rival, roads, village raids | Fully |
| Night fights | Fully. A round now burns 2 light*, and counts double* for the rival below, since fights have fewer rounds. The unbeaten hunter's rage starts at round 6*, not 9 |
| Tower | Fully. Three foes, 2 rounds a floor*, wardens 5*. A ten-floor climb is about 4 minutes*: watch it |
| Rift, Weekly Trials | Fully. Trial par and "best turns" records are measured anew; old records stay, marked as of the old rules |
| Sieges | Fully, four of yours on the field. Wall minions step up first when one falls. Waves above four foes come in ranks |
| **Bone Pit** | Not now. A bout is its own simulation (`pitSim`), watched, or fought with one order a turn (question 3) |
| **Crypt raids, expeditions** | No: nobody commands there. They stay reports at dawn |
| **Sweep** of outgrown gates | Not touched by this round |

## 7. The screen (words only; the look is UI/UX's)

The player must see, without reading:

1. **Whose turn it is**: the fighter itself is lit on the field, and the bar shows its face.
2. **The order**: this round's faces in a row, the acting one first; lost turns crossed out; waiting ones moved to the end;
   a gathering foe has its flame there too. 
3. **What it can do**: three tiles and Wait. A resting role move shows that it comes back next turn.
4. **Who it can reach**: those it cannot reach are dimmed. For a mender allies light up as well.
5. **What answers a gathering blow**: the tile that breaks or takes it is marked, as the bar does today.
6. **Who waits behind**, small, at the side.

No enemy names or health numbers.

| | Mouse | Keyboard | Controller |
|---|---|---|---|
| Strike | click the target | 1 or Space | A |
| Role move, Elder power | tile, then target | 2, 3, then target | X, Y |
| Change target | hover | Tab or arrows | stick or cross |
| Wait | tile | W | B |

On your own turn the present bar and its keys stay.

## 8. Saves

- A day fight is never in a save: `normalizeSave` puts every save back in town. Nothing to convert.
- A night put down in the middle restarts its fight ("a fight begun starts again"). The new round starts with a new order.
- New marks on the run (order, who acts, rests or waits behind) go in `ONE_FIGHT`, so each fight clears them.
- Those who wait behind **stay in `S.army`**, marked, never moved out: a minion must not be lost by a crash, a flight or a defeat.
- An old army keeps its order: the first four fight. New saved field: only the marks on old records.

## 9. The bot and the tests

- `act(kind)` is one function of about 420 lines: your blow, the army's loop, the foes' loop, the end of the round. Cut it along those
  lines into four. With the new rules off, `act` calls them in the old order with the same dice, so the bots' seeds hold.
- New `act_round(kind)`: you act, each minion takes its default move (what it does today), until you are up again. The tests and the
  bot call `act` 249 times in 22 test files; most can move to `act_round` unchanged.
- **What will break**: tests that need your whole army to strike before any foe does; the four orders as free commands;
  `focus` and `execute` as army-wide flags; Elder powers costing your action; the wake's second rank; armies of five or six all
  striking; page and smoke tests that press once and expect a new turn.
- **The bot** gets a second brain, `decide_minion`. "Plain" always strikes the weakest foe in reach. "Fair" adds four answers: Taunt or Focus
  on a gathering blow, mend under 60%, shield the one aimed at, Execute under 40%. The gap between the two shows whether the moves matter:
  aim for fair to keep 10 to 20 points* more health in elite and boss rooms.
- The play log must count rounds, presses and seconds per fight.

## 10. Steps

Each part merges alone. A switch (`L_GameTurns.on`, "Every fighter has its turn" in Options) keeps the old fights. Since part 7 it is on for everybody but who turned it off by hand (`Hud.turns_wanted`).

| # | Part | Role | What could go wrong |
|---|---|---|---|
| 1 (done, #341) | Cut `act` in four. Nothing changes for the player; bot games come out identical | Coder | A roll moves by one place and every seed shifts. Check with a bot run before and after |
| 2 (done, #341) | The round behind the switch: order, waiting for a press, the moves of section 3, `act_round`, tests | Coder | A blow that answers another (thorns, tooth, bursts) ends the fight in the middle of someone's turn: check for the end after every turn |
| **3** (done, #341) | **The fight screen for it, with rough health numbers. The smallest part Mehmet can play** | UI/UX Designer, Coder for the numbers | Too many signs. A click meant for one fighter reaches the next: each press names whose turn it is for, and a late one is dropped |
| 4 (motions done, #342; sounds made, nobody has listened yet) | A motion for each role move, a step forward for the one whose turn it is, shorter blows; sounds | Animator, then SFX Designer | Longer clips slow every fight. Hold to 0.5 s |
| 5 (done) | Four on the field, foe ranks, every place in section 6, retry, flight, defeat | Coder | Effects that hit "all your army" reach those behind. One function says who is on the field, and everything asks it |
| 6 (done; numbers in [04-balance](../04-balance.md) 4.2) | Bot brain, then the full balance pass: gates, nights, Tower, sieges, rival, records | Balance Designer | Bots take no time to think. The seconds must come from people |
| 7 (switch, guide and texts written, not tested) | Switch on for everybody; old orders out; guide, Codex, Turkish, design pages; full QA | Coder, UI/UX, Dialogue Writer, Vault Keeper, QA Lead | Old words ("order", "turn") left in the text |

**How Mehmet judges part 3:** the Sunken Crypt trial on the title screen, which has a ready party of four (no Elders) and leaves his game alone. Three questions:
did you use a move other than Strike because you wanted to? Did you know whose turn it was? Would you fight the same room again tomorrow?
He has answered: yes, everywhere (2026-12-31).

**Done** when: the length targets hold in Mehmet's own play log; "fair" beats "plain" as above; campaign nights are won 60 to 75% of the time; all
save fixtures open; the suite, smoke tests and click hunts pass in both languages; every fight can be played with a controller alone.

## 11. Open questions for Mehmet

None is answered yet. The spec is written as if each answer were the one recommended, but for the shorter day run (2), whose lengths in section 4 are still for four rooms.

1. **Do four of your six fight, with two waiting to step in?** I recommend yes. All six means 40% more presses in every fight.
2. **Does a day run go from four rooms to three (one ordinary, one elite, the boss), paying the same?** I recommend yes: about 2 minutes of fighting instead of 2.5.
   The Abbey, nights, Tower and Rift keep their length.
3. **Should you also command each fighter in the Bone Pit?** I recommend yes, but as a round of its own after this one: the Pit has its own rules engine.
