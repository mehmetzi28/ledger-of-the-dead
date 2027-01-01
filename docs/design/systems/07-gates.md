# The gates

**The six gates** (`DUNGEONS`): Rat Warren (E, the Rat King: Call the Swarm), Sunken Crypt (D, the Crypt Warden: Bone
Wall), Ashen Barrow (C, the Ember Knight: Cinder Wave), Hollow Cathedral (B, the Bishop of Teeth: Hymn of Silence), Iron
Orchard (A, the Orchard Mother: Seedfall), Throne of Ash (S, the Pale Sovereign: Royal Decree). Each has 7 foe kinds (two
of each role plus a gear-bearer), and opens at its level once the keeper before it has fallen by night (`L_GameNights.waits_for`; in Ironman the level is enough): first for runs by day, and once one is cleared there, for the night (18); sharing their role's stat factors; each kind has a foe kit (2.3).

**Vane Abbey, the seventh gate** (`ABBEY`=6, rank SS, `godot/game/game_abbey.gd`, R3 PR A). Its card shows once the Throne of Ash
falls, as a sealed door with two key slots (`ABBEY_KEYS`): the deep route (Throne cleared, Tower floor `ABBEY_TOWER` 70 (apprentice climbs count),
`ABBEY_PAGES` 20 torn pages) or the secret route (Throne cleared, all six secret masters slain). Either key opens it for
the cycle (`S.abbey`). `GATE_N`=6 keeps every "the six gates" rule (curses, raids, the rival, Trials, the Rift, shop
stock, `topGate`, gate-count titles) on the valley's gates. Five rooms: three fights, the **Scriptorium** (a quiet door:
cross out one minion of the army or Reserve for good, not to the Memorial; the Hunger then calls one echo fewer and every
minion of yours carries its best trait in the boss room) and the boss. Seven kinds (one mender, two reapers) with two
abbey-only kits: **Unwritten** (Ink Wraith: a minion's blow passes through unless a skill or your Siphon struck it this
turn) and **Recitation** (Chained Lector: reads your strongest minion's best trait aloud; the minion loses it and the
Lector hits 25% harder until it dies). The boss, **the Hunger**, has three pages at 100/60/30% HP, each with its own
three moves (the boss-kit engine): The Blank Page (immune to shadow, mends 3% a turn unless fire hit it), The Remembered
(calls up to three of your fallen from the Memorial as gold-ink echoes at 60%, three plague-year stand-ins for an empty
Memorial; it takes 50% less while one stands; a minion bonded to an echo will not strike it and hits the Hunger 30%
harder) and The Last Entry (Write Your Name sets you to 1 HP unless warded or frozen, Devour the Margin eats your
strongest minion once unless Guarded; after six of your actions the book runs out and you win). Loot: the Scribe's
Regalia (legendary set; 3 pieces give Marginalia: every third skill is free and lands as the target's weakest damage
type) and Oswin's Ledger-Chain (+1% minion stats per headstone, up to 20%; a downed minion's last blow comes back as a
free Bone Spear once a room). Eight titles (Riverturner, Scriptor, Echo-Breaker, Unwritten, Seven Seals, The Last Keeper, The Hand That Writes, Both
Endings).

**The last page** (R3 PR B, game_abbey.gd; its eight endings: [20-last-pages](20-last-pages.md)). When the Hunger falls by night (a run by day does not end the story; in Ironman it does) the Gates tab shows the Ledger's last page (it can be
put off; a banner waits). **Close the book** or **Keep writing** sets `S.ending` (once a cycle; `S.endHist` keeps every
ending), unlocks its epilogue (*The quiet valley* or *The open book*, with a closing paragraph varied by your oath, the
rival, the Memorial's size and an Eternal in the army) and its title. Each ending writes one **Ledger inscription**
earned that cycle (`INSCRIPTIONS`, permanent, at most 5): Of the Many (300 raises: +3% raise chance), Of the Fallen
(20 headstones: +1% army max HP per Memorial name, up to 10%), Of the Tower (floor 100: the Tower can start at floor
11), Of the Masters (all six masters: their hearts drop one more), Of the Faithful (an oath held to rank 4 or more with no
renouncing: a new oath starts at the second rank), Of the Rival (5 wins: thefts come half as often). New Game+ after an
ending: **the Quiet Valley** (foes x0.85, no raising until the cycle's first gate clear, then *The book stirs*) or **the
Keeper's Cycle** (one random gate boss in Ledger form: phase two from the start, heart x2; a third abbey key, the
remembered way: the Throne and any one other key part).

**Its landmark on the valley map** (R120). The Warren is a crooked tannery chimney, the Crypt a vault sunk in its pool, the Barrow a split mound in a ring of eleven stones, the Cathedral two gables with
nothing between, the Orchard three propped iron trees, the Throne a chained chair, the Abbey a leaning tower in one great chain. Its light burns while the keeper stands. Once he
has fallen by night (in Ironman, by a won run) it is dark and broken (`fell` in `game/living.gd`); New Game+ stands it up again.

**What a run brings for the night** (R119). Each of the seven gates has a supply of its own, one for a run cleared by day at any difficulty, and the
button to go in shows its sign: [18-one-night](18-one-night.md), "What the day brings". A sweep brings none.

**Sweep** (`sweepOk`, `sweep`, R1 PR B). A gate cleared on Normal at least 5 times (`SWEEP_CLEARS`), Normal and uncursed
today, with you at least 12 levels above its Recommended level (`SWEEP_LV`) and no rival there, offers Sweep on its card:
one watch wins the whole run at once (rooms generated and won as usual, quiet rooms passed), with kill XP at 80%
(`SWEEP_XP`), gold, trophies, drops, bestiary and quest kills, but nothing to raise, no events or doors and no
fastest-clear record. A secret master stops the sweep at the boss room and is fought as usual.

**Gate difficulty** (`HEAT`). After a clear: Hard (foes x1.8, elites doubled), Brutal (x2.5, boss phase at 65%, an affix
on every front-row foe), Nightmare (x3.6, an elite in every room, bosses start in phase two). Rewards rise with it; each
tier's Recommended level is modeled (`tierRec`): a share of the gap the tier's foe multiplier opens (`REC_TIER`), the B
gate on its own steeper shares (`REC_TIER_GATE`, R102: its foe attack makes each tier bite harder).

**Cursed gates** (`MODS`): each day one cleared gate is cursed, once two are cleared (Volatile dead, Drought, Fury, Bulwark, Horde; R13 adds
Hunger, Mirror, Silent, Long and Thin, `game_valley.gd`; a Trial never draws Long): harder
(+15% foes), double gold and trophies, +25% XP, +50% gear. After the Throne, cursed foes rise to 5 levels below you.

**Omens** (`OMENS`): 25% of days once a gate is cleared: Blood Moon, Pale Tide, Ashfall, Black Eclipse, Bone Harvest,
Iron Rain, Soul Storm, and from R13 Red Mist (+10% crit for every unit), Grave Wind (+5% raise, an ultimate needs one Soul more) and Still Air
(no damage over time). They touch every gate and the Tower, never sieges or Trials. Volatile dead bursts for 30% of the
foe's attack, at most 6% of your max HP (R13; it was half, uncapped).

**Valley events and chains** (R13, `game_valley.gd`): ten more events between rooms (Mourners only when the town is Calm,
the Saint only for the sworn, the Ledger thief once the rival is met), and three three-step chains that start and continue
only in their own gate: the Tanner's Debt (Rat Warren, title *Paid in Full*), the Warden's Relief (Sunken Crypt, the
Reserve gains a level) and the Ash Choir (Hollow Cathedral: Choir devotion, or a cantor's body that rises at Elder).

**Secret masters** (`SECRET`). A cleared gate's boss room very rarely (1%, +1% per difficulty tier, +0.05% per boss room
since the last) holds an older master: 3.5x HP growing with your level, 1.7x attack, second phase from turn one, x4
rewards, two legendaries, a red-ink title. After 10 clears the Ledger hints at it.
