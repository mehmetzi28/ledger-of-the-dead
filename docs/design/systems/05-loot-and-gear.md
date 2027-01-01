# Loot and gear

**Items** (`ITEM`). Three slots (weapon, armor, relic). Each gate has a set of 7 pieces (two weapons, two armors, three
relics) at its tier: Common, Uncommon, Rare, Epic, Legendary, Legendary (the Throne). 42 ordinary pieces, 6 gate uniques
(one per boss, rare drop) and 12 Tower uniques (one per warden, three at floor 100). Uniques carry a power flag.

**Kinds** (R113, `game_makes.gd`, numbers in `data/game_makes.json`). Each ordinary piece is one of seven kinds, and each kind is a rule for
the whole army while you wear it (a gear-bearer's piece gives it stats only; since R114 a unique weapon keeps its kind's rule beside its power, unique armor and relics have only their power):

| Kind | Rule | Grows with |
|---|---|---|
| Blade | your Strike marks its target: minions hit it harder until the end of your next turn | Strength |
| Staff | each skill you cast makes minions hit harder that turn | Intelligence |
| Plate | the front row takes less damage | Constitution |
| Robe | minions start each room warded, and Bone Ward covers them again | Will |
| Talisman | the first skill cast in each room is free and ready again at once | |
| Rosary | minions hit harder for each body left lying (up to four) | |
| Token | your strongest minion hits much harder | |

The number is `MAKE_V` x the gate's share (`MAKE_TIER`, 60% in the Rat Warren to 100% from the Hollow Cathedral on) x (1 + `LEAN` x the share of your points
in the kind's stat), so it means the same on day 5 and day 100.

**Drops** (`tableFor`, `rollDrops`). Ordinary foes drop 28%, elites 65%, bosses 100% + 60%. A gate leans on its own tier
and sometimes the next; bosses and elites lean higher; each enemy has a signature piece (x4) and a role bias. A unique you
already own becomes ordinary gear instead. Secret masters leave two legendaries.

**Bonus lines** (`rollItem`). Every non-unique piece may roll 1-3 extra stat lines by tier. **Reforge** (gold) re-rolls
all lines; **enchant** (bone dust) adds or re-rolls one; **temper** (gold, growing x1.5 per temper) moves a line 25% toward
its best roll. **Salvage** breaks gear into bone dust. **Locks** protect pieces from bulk actions.

**Sets** (`SET_BONUS`, `SET_RULE`, `USET`). 2 or 3 pieces of one gate's set give a bonus, and since R113 the third piece adds a rule
(The Swarm: harder blows per minion standing; The Vault: foes start each room chilled; Smoulder: your side's wounds on foes
burn deeper; The Choir: each skill mends the army; Thornwall: the front row bites back; Royal Command: each order twice a room); the 18 uniques form six unique sets of three, and the rival's three a seventh
with bigger bonuses.

**Awakening** (`AWAKEN_*`). A unique can be ranked up 5 times (+8% of its own stats each) for gold (doubling), bone
dust and its boss's hearts (1 to 5). Five ranks of a Throne unique cost ~250k gold. New Game+ carries one unique with
its ranks.

**Heart-forging** (`godot/game/game_forge.gd`, the market's Forge section). A boss, Tower warden, secret master or Hunger heart,
gold and bone dust forge a **heartforged** piece of that boss's set (wardens and masters: the Throne set; the Hunger: the
Scribe's Regalia) in the slot you pick, with bonus lines you choose from the boss's six (`HF_LINES`, slot rules respected)
at the top of their range. Gate bosses 2,000 x (gate+1) gold and 10 x (gate+1) dust, two lines; wardens 6,000 + 200 x
floor/10 and 40 dust, two lines, 1.2% stronger per floor; masters 20,000 and 80 dust, two lines and a minor power
(`HF_POW`: Brood, Tide, Scales, Verse, Regrowth, Mirror); the Hunger 40,000 and 150 dust, two lines and the Hungry Page.
Reforging re-rolls values (80-100%) but never the lines; a second heart of the same boss swaps one line. The forge warns
(two presses) before it spends a heart a held unique still needs for Awakening. **Tower forge**: 6 Tower trophies and
3,000 gold forge a Throne-set piece, 20% of the time with an extra line.

**Brewing** (`godot/game/game_brew.gd`, the market's Brewing section). Recipes take trophy parts of a role (every trophy kind
carries its creature's role: striker, reaper, mender, vanguard) from a gate of a given rank or deeper (Tower trophies count as
the deepest), plus 60 gold per gate step; bone charms take two spare boss hearts. Weapon oils (5, one per damage type, C+):
the army deals that type for a run, +10% against foes weak to it. Incense (Low D+ +5% raise, Grave B+ +10%, Abbot's A+ a
Soul at the boss room). Bone charms: Second Draft (rise once at 30%), Open Door (an elite door at every choice), Extra Order
(one order twice in a room), Lantern (door sight +1), Quiet Grave (burned in town: the next siege three days later). War
banners (B+): Courage +10% raid odds, Host +1 follower, Spoils +50% raid gold. Draughts on the belt: Iron Draught (your side
takes 25% less for 2 turns, key E), Bloodwine (your side mends 15%, key T). Brews wait in a stash (5 each); on the Gates
tab you arm one oil, incense and charm (each gate run takes one of each) and a banner (each raid ordered takes one).
**Belt**: 3 of each drinkable, +1 at Forge 2 and Forge 3 (cap 5).

**Bag**: 30 slots, +5 per upgrade (four upgrades, 250 to 3500 gold). Uniques always fit.

**Left behind** (R117, `S.behind`; `leave_behind`, `take_behind` in `game_runs.gd`). Gear you win with a full bag is not lost: it waits in
town, for as long as it takes, in a row over the bag on the Gear page. A press takes a piece once there is room. It cannot be worn, sold
or salvaged from there. Its lines are rolled when you take it, unless they already were; a Riftborn piece comes back as the same piece.
New Game+ empties it. What you lose by fleeing or an Ironman fall is still lost. The forges, the black market and bounties that pay gear ask for
room first. **A new place that gives gear** calls `leave_behind` when `addItem` comes back empty.
