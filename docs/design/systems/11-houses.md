# The houses of the necropolis

**For the night.** An apprentice's finished task, a bout won in the Pit and robbers driven out of the crypt each give a thing to carry down, and the god of the Temple goes
down with you from the first rank (R119). The buttons that earn a thing show its sign: [18-one-night](18-one-night.md).

**Apprentices** (R24 PR A, `godot/game/game_appr.gd`, `S.appr`): the Library takes one at L2, two at L4 and three at L5 once
the abbey has fallen (1500/6000/15000 gold); a new candidate comes each week (`S.apprCand`). Each has a temperament
(Careful: one loss a task at most, 20% less pay; Ambitious: +25% pay, keeps the haul one task in ten; Devout: a deed for
your god each task, refuses in Terror; Cruel: +30% to raise a body, +2 dread a task; Bookish: study x2, 15% weaker), a
level (task XP, up to the hero's level - 2), loyalty 0-100 (from 50: +2 a win, -3 a loss, -5 a fallen minion, +5 a
minion given, -3 taken back, +10 a daily gift; at 0 they leave with their army) and an army of 2 (+1 every 10 levels,
at most 5) given from the Reserve or the army. The task stands until changed and resolves at dawn: farm a cleared gate
5+ levels under the hero (half a raid night's gold, trophies, a 30% chance of a body for their army or the Embalmery),
study a kind (3 kills' worth, more from level 10), tend the garden (every plot a day older), hold the walls (on a
siege night they try to hold wave 1: `apprAid` in beginSiege), climb the Tower 30 floors under the best. Fights use
the raid odds of their army plus themselves (a body of their level); a loss costs minions like a raid. Titles
*Teacher*, *Three Students*. PR B: at level 30 and loyalty 50 an apprentice is **ordained** on a path for 5000 gold
(tasks +20%; Bone +10% to fights, Blood saves a falling minion half the time, Frost studies 50% more and climbs 10%
better, Rot +25% to a body). At loyalty 100 they turn **Devoted** (while loyalty stays 50+): once a siege they take the
blow that would fell the hero (`apprGuard` in playerFalls, half HP). An Ambitious apprentice under 20 loyalty may
**defect** to the rival (a quarter of dawns while the rival's war runs): `S.apprFoe` waits in the first room of their
gate as *Name the Turncoat* (an elite reaper, 3x HP) with two of their dead (`turncoatRoom` in buildRoom). After Keep
writing, New Game+ can **pass the Ledger** to an ordained apprentice (`S.heirPick`, `heirTake`/`heirStart` in
startNGP): `S.heir` gives the new hero their temperament's perk (Careful +5% HP, Ambitious +5% gold, Devout +5% mana,
Cruel +4% damage, Bookish +4% XP, through `xb`), three of their dead join the Reserve at level 1, and `S.mentor` (the
old keeper) gives +5% XP; both stay through later cycles. Titles *Ordained*, *The Book Changes Hands*, *Betrayed*.

**The Bone Pit** (R27, `godot/game/game_pit.gd`, on the Army tab): opens with the Charnel Yard at level 2 or a first win over
the rival. Once a day, without a watch, one bout against the next of thirty champions (`PIT_CHAMPS`, five ranks of six:
Bronze, Iron, Silver, Gold, Bone King; teams of 1-3 gate kinds at a fixed level, trained x1-1.6 by rank, each with a
theme trait: stalwart, venomous, thick-boned, berserk, self-mending). Your 1-3 fighters come from the army or the
Reserve at their real stats; the hero picks one order (`PIT_TAC`: Focus, Hold the line, Keep them standing, No quarter)
and does not fight. The bout resolves by itself (`pitSim`: vanguards draw blows, strikers and reapers take the weakest,
menders heal, hexers weaken) with seeded dice (`trialRng`, no Math.random). Nothing shatters. A win moves you up and pays
gold, Pit Tokens and Pit XP (15% of a level, 6% for a loss; a Reserve minion never past the army's top); tokens buy a
trait reroll (5) or a beaten champion's body (15, an elite at the champion's level). Five rank titles. PR B: bets up to
10% of your gold on your bout or the day's exhibition (honest odds from 16 other runs of the bout, the house keeps 5%);
every seventh day the last champion beaten calls a rematch (lose, decline or ignore it: a step down); on day 23 of every
25 from the fourth step, an eight-team 3v3 tournament over three days (30 tokens and gold; a day without your match puts you out); the villages' champions give
+5 standing the first time; the Bone King gives the Crown of the Pit (+10% in the Pit). Titles *Tournament Champion*,
*House Edge*. `PIT_ON` is the bots' switch.

**The crypt beneath** (R29, `godot/game/game_crypt.gd`, on the Army tab from Crypt level 1): a chain of rooms dug under the town
(`S.crypt.rooms`, the last always the treasure room; up to 3 + the Crypt's level, eight at level 5; the second room
2,000 gold and each next one 2,000 more; retyping 500). Room types: Ossuary hall (+10% HP to posts), Narrow stair (one
intruder at a time), Flooded vault (your posts act first), Bone maze (an intruder may get lost: it skips the room but
takes a wound), Spirit shrine (5% of intruder HP per banked spirit kind, at most 30%), Workshop floor (a construct
+25%). Up to three Reserve minions a room (`m.post`) and two traps (spikes, grave-gas, bone snare, collapsing ceiling
(once), Mirror of Names). Every 5-8 days (4-6 when Afraid or in Terror) a band comes at night, never on a siege night:
grave robbers, relic hunters (3+ rooms; a lockbreaker disarms each room's first trap), templar delvers (siege tier 2+;
an exorcist silences the shrine), the rival's thieves (chapter 2+; they steal a Reserve body), delver heroes (50,000 gold
held, never in Terror; a named party of four). The raid resolves room by room with seeded dice (`crSim`), wounds carried
on. Repelled: gold scaled by the treasure share (5/10/15%), their trophies (delvers leave seals, a new trophy family), a
piece of gear, 60% that one body rises in the Reserve. Robbed: half to all of the share and a trap broken. Posts learn
(8% of a level, never past the army's top), never shatter; one that falls is out for a day. Standing watch spends a
watch: the hero fights in the treasure room. Titles *Dungeon Keeper*, *Nothing Taken*, *Adventurer's End*, *Eight Rooms*,
*Mirror of Names*, *Home Ground*. `CRYPT_ON` is the bots' switch.

**Necromantic research** (R30, `godot/game/game_research.gd`, on the Skills tab; a line on the Library card): research points
(`S.rp`) from a watch of study at the Library (3, +1 per level past 2), a bestiary page reaching Ledgered (5), a torn page
(3), an apprentice's study task (2), a boss kind's second phase seen the first time (2) and a secret master slain (10).
Four branches of seven nodes (`RS_NODE`): two nodes a tier for three tiers and a capstone; a node needs two of the tier
below in its branch. Anatomy: +3% raise chance, fusion keeps a fourth trait, bind back at 50%, the Yard trains once more
each week, shatter -5 points, Eternals never shatter; capstone the raise cap +5. Occult: +1 mana a Strike, +5% max mana,
corruption 20% slower, Siphon +10%, skill damage +5%, Bone Ward +15%; capstone every cooldown a turn shorter. Logistics:
trophies sell +10%, Embalmery bodies keep 2 more days, a watch walks a step more, village trade standing x2, expedition
steps +5%, upkeep -30%; capstone every built building one level higher. Warfare: study doubles 10 points more often,
weakness hits +10%, siege works -25%, the first charged boss move of a fight -25%, +3% damage, 2% less damage taken;
capstone the Soul Tether at 45%. `S.research` and `S.rp` survive New Game+. Titles: one per capstone and *The Whole
Book*. `RESEARCH_ON` is the bots' switch.
