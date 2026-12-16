# Making the dead

**The Bone Workshop and constructs** (R22 PR A, `godot/game/game_workshop.gd`): a building that opens at the Crypt L2. Parts
(`S.parts`) are sewn from 6 trophies of one kind (4 with *Bonesmith*) or cut from a body kept in the Embalmery (two with
*Flesh Sculptor*). A **construct** takes four slots: the **frame** sets its role and HP factor (its gate is the tier),
the **arms** its attack factor and damage type (a striker's arms hit with their gate's type), the **head** its kind's
kit as a full echo plus the role's trait (Stalwart, Vicious, Warded, Wrathful, Hexing), and the **core** a spare boss
heart (+15% HP and attack, +25% from a secret master), a Soul core (40 bone dust: a Soul once a room when it kills) or a
Rift core (3 shards: +10% attack, +25% in the Rift). Parts below the frame's gate cost 5% a step of the average.
Building costs 1,000 gold and 10 dust a tier and a watch. A construct is an ordinary minion record (`m.cons`) that
levels and evolves, can never be fused, sold at the Grave Market, staked, fed to the Hunger or taken by the rival, and
never shatters: it **breaks** (`S.broken`) and is repaired after a day (300 gold and 5 dust a tier, half at L2, free and
at once with *Living Steel*). A part can be replaced in town (500 gold a tier, the old part lost); *Masterwork* allows a
second head. The Workshop keeps 1/2/3 constructs at L1/2/5 (broken ones count); L4 gives +10% max HP, and its siege
perk +10% max HP on the wall. **Evolution slots** (R22 PR B): each stage opens a fifth slot, filled in town like a
replaced part: Greater a **plate** (a vanguard part: 10% less damage taken, 15% if its gate is the frame's or deeper),
Elder a **second core** (its gift added to the first), Ancient **wings** (any part: once a room, falling under 40% HP in
the front row, it flies to the back row) and Eternal a **crown** (any part: the head's kit echoes at 30% on the minions
beside it in the army). Five titles (First Stitch, Patchwork Army, Heart of a King, Every Gate in One, Eternal Machine).

**Bloodlines and retirement** (R23 PR A, `godot/game/game_lines.gd`): each kind of foe keeps a line (`S.lines`, at most 8
ancestors). An Elder or older minion that falls (memorialize) adds an ancestor: its name, its latest trait, its first
mark, its kills. One retired at the Charnel Yard (two presses) leaves for the Memorial with a free headstone and counts
twice. A minion raised later (any raise: gates, the Embalmery, the valley) inherits from the line as it stands
(`m.lin`): +3/6/9/12/15% to every stat at 1/2/3/5/8 ancestors, a 25%/50%/sure chance (2/3/5) to rise with an
ancestor's trait instead of a random one, a level more from 5, and at 8 its Elder mark from an ancestor without a
choice. The bestiary and the raise card show the line. Titles *Dynasty* (a line of 8) and *Honorable Discharge*
(retire 10). **The grave garden** (R23 PR B, `godot/game/game_garden.gd`): the Embalmery keeps 2 plots at L1, one more a level
(`S.garden`). A kept body is planted and raised later in town (the usual raise): 1-2 days as it was (+10% to raise), 3-4
a level a day past the second (+20%), 5-7 a stage higher and two levels (+30%), from day 8 over-ripe (it rises Rotten)
unless Grave Salt holds it (a day a salt, up to 3) or Vesh's Ice House. Fertilizers: Bone Meal (50 dust, a level),
Blood Soil (3 mender trophies, it rises Warded), Moonlit Water (only on a Pale Tide, a stage more). A **graft** (3
trophies of another kind with a kit) makes it rise with that kit as an echo at 60% (`m.graft`). Titles *Green Thumb*,
*Over-Ripe*, *Strange Fruit*.

**Spirits and soulbinding** (R26 PR A, `godot/game/game_spirit.gd`): a body that fails its raise leaves a spirit of its kind
40% of the time (60% an elite, always a boss), if the kind has a kit or is a boss (`spiritFrom`). Spirits ride in the
run's Spirit Lantern (`r.lantern`, 6 places, 8 with the Altar at level 4) and bank at home into the Spirit Ledger
(`S.spirits`, a pouch keyed by kind and gate); a run that falls loses its lantern unless you follow Vesh. At the Altar
(Bone Market, Spirit Ledger) a spirit binds into a worn or carried weapon, armor or relic as its soul socket
(`it.so={n,t,emp}`), one each; rebinding destroys the old spirit. Each of the 16 kits has a power by slot (`SOCK`: a
rule such as the shield-bearer's room-start ward, the ambusher's first Strike +25%, the pack hunter's +2% a standing
minion, the thorned armor's 8% reflect; or a stat line valued like a rolled line of the item's set); some slots have
none. A boss's spirit binds its echo (a 10% chance on Strike for 60% of the blow again as shadow; 5% less damage taken;
a Minion power line). Strength `soK`: 60% at gate E up to full at gate S, times the kind's mastery (Known x1.1,
Mastered x1.25, Ledgered x1.5), times empowering. Unspent Souls at the end of a run (not one that falls) bank three to a
Soul Essence (`S.essence`, `S.soulB`; the Choir counts each twice); essence empowers a socket, 5 steps of +10% for 3, 5,
7, 9 and 11. Titles *Lantern Bearer*, *King in a Gem*, *Hoarder of Souls* (300 essence), *Bound Sixteen*. `SPIRIT_ON` is
the bots' switch.
PR B: **spirit spells**: in town up to three spirits from the Ledger are slotted (`S.spells`); in battle one a room is
cast free (no mana, no turn) and spent, the kit firing once on your side (`SPELL`: a ward on the most hurt minion, a
burst, a hex on every foe, a turn of half damage, a fallen minion raised at 30%, a boss's echo for twice your Siphon...).
**Wisps**: a spirit and 3 essence free it as a lasting buff by its kit (`S.wisps`, 10 in all; `wispB` in xb: attacking
kits +1% minion power, guarding kits 1% less damage taken, the mana thief +1% max mana, the gravecaller +1% raise).
A Ledgered boss's spirit can be **called back** for 20 essence. Title *Will-o'-Wisp*.
