# The hero

**Stats** (`game_player.gd`). Four, +3 points per level, +1 per daily quest; no respec.

| Stat | Gives |
|---|---|
| Strength | Strike (+2.2 per point), crit (+0.5%, cap 15%), Strike armor piercing (1% per 2 points, cap 25%), minion attack +1.3% |
| Constitution | Max HP (+5), damage taken -0.25% (cap 8%), healing received +1.5% (cap 20%), minion max HP +1% |
| Intelligence | Mana (+6), Siphon (+2.8), Bone Ward (+3), skill damage +2%, minion attack +1.2% |
| Will | Mana (+3), the **host** (1 point per 2.5: +14% minion attack and HP, below), raise chance (+1.1%), minion power +2%, shatter chance -1.5% |

**Command** (PR #5, `cmdSync` in `game_player.gd`): the army's power is the average attack and max HP of its three
strongest minions (empty places count as nothing). Strike gains 1.5% of that attack per Strength point, Siphon and the
skills built on it 0.5% per Intelligence point, max HP 0.04% of that HP per Constitution point. Measured at each room
start, on the way home and after town actions.

Derived: max HP `(24 + 5 Con + 4 lvl + gear) x Bone Armor x %HP`; Strike `3 + 2.2 Str + lvl + gear`; Siphon
`6 + 2.8 Int + lvl + gear`; the host `1 + Will x 0.4 + lvl/4 + gear + Crypt` (cap 10 + Crypt), which sets the army's places
and its strength ([04-army.md](04-army.md)). All damage reduction
together is capped at 75% (`DR_CAP`). Leveling needs `64 x lvl^1.85` XP.

**Base actions**: Strike (+3 mana, 10% base crit), Soul Siphon (8 mana, pierces 25% armor, double damage under 30% HP,
heals 35% of damage, harvests a Soul), Bone Ward (6 mana, a shield up to 60% of max HP). Potions (belt of 3 each):
Healing Draught 35% HP and cures, Mana Tonic 40% mana; drinking costs the turn.

**Skills** (`game_skills_market.gd`: `SKILLS`). 20 skills, 3 ranks each (rank n needs level `lv + 5(n-1)`), one point per
level, free reset in town. 8 actives (Bone Spear, Dark Mending, Corpse Explosion, Curse of Frailty, Grave Chill, Unholy
Frenzy, Reap, Hoarfrost Lance) with mana costs and cooldowns that reset each room; 12 passives (Pestilence, R11, makes wounds
on a foe tick harder per wound). Five ultimates (Death's Toll, Unholy Resurrection, Soul Prison, Requiem, The Long Name).
**Endurance** (R11, `game_builds.gd`): past turn 5, Constitution adds damage every turn, up to +25%. At rank 3 each skill offers one of two
upgrades (`SKILL_MODS`, `game_faith_story.gd`), each adding a mechanic, not more of the same number.
**Skills that reach the army** (R113, R114, `game_makes.gd`): Bone Armor also gives minions +5% max HP a rank, Calcified Hide the front
row -5% damage taken, Sanguine Rites +8% healing on minions, Soul Well +10% minion damage to frozen or chilled foes,
Necrotic Edge leaves poison on a Strike that grows with Command, and Deathless Will holds a falling minion at a quarter of its HP for 8
mana, once a room a rank. Bone Spear cracks its target open (minions +12% a rank to it until the end of your next turn), Corpse
Explosion adds 8% a rank of the army's attack to the blast, Grave Chill and Hoarfrost Lance chill the foes beside their target for 2 turns.
**Signatures and runes** (R11 PR B, `game_builds.gd`): from level 40 the path with the most points gives a signature
(Ossuary Gate, Exsanguinate, White Silence, Bloom of Ruin), 22 mana, once a room, a free action (key T). 16 skill runes,
one slot per active, change how it works; Tower wardens, secret masters and Rift guardians drop them; swapped free in town.

**Mastery paths and capstones** (`game_progression.gd`). Skills belong to four paths: Bone, Blood, Frost and Rot,
five skills each. From level 30 the path with the most points (at least 10) grants its first capstone, from level 50 the
second (the Ossuary Ward covers every minion too): Ossuary Ward / Barbed Ossuary, Blood Tithe / Sanguine Covenant, Rime / Deep Winter, Festering / Plague Bloom.

**Souls and ultimates** (`game_phases_town.gd`: `ULTS`). Siphon, elite kills and boss kills harvest Souls (max 5, per
run). From level 20 you pick one ultimate: Death's Toll (400% Siphon to all, executes non-bosses under 20%), Unholy
Resurrection (raise all downed, heal, +50% army damage), Soul Prison (freeze all, +30% damage taken).

**The pantheon** (`game_pantheon.gd`: `FAITH`, `BOONS`, R8 PR A). From level 8 and 3 clears, swear to one of four Old Gods or the Profane path: Morrow, the Last Light (fire; vow: never raise more than 10 bodies in one run), Vesh, the Cold Mother (frost; vow: 3 foes dying Blighted in one run, your minions' blight included, breaks it), Ulm of the Furrow (rot; vow: never sell a trophy), the Hollow Choir (shadow; vow: never lose a named minion) and the Profane (no vow; devotion fades 5 a day). Devotion is points earned by deeds the god likes (fire kills, healing from low, clean clears; freezes and Preserved raises; trophies used, rot kills, bodies exploded; Siphons, headstones, honours; elite and boss kills), x DEED_K (each god's pace) x the Temple; every 100 points (DEV_STEP) is a rank, five ranks, each a boon (`BOONS`: stats through faithB, or hooks such as Morrow's stand and rise, Vesh's extra freeze turn and Hibernation, Ulm's rot pools and Harvest Home, the Choir's siphon, silence and Requiem, the Profane's Soul and Tithe). Breaking a vow (once a day) loses that day's points and a rank; the game asks once before a raise or sale that would break it. Shrines: every god has one in the gates (your own +20 devotion; another's offers conversion at half the points; the Profane may desecrate). Rank 1 and rank 5 write a passage each; seven titles (one per god at rank 5, Godless, Turncoat). Old saves keep their oath (Honored -> Morrow, Dishonored -> Profane) with points from their days. Renouncing costs 100 gold per level. **The gods and the weather** (R8 PR B): a sworn necromancer sees tomorrow's omen (S.omenNext, rolled at dawn for the next day) and once a day may spend CALL_COST 100 devotion to call one of their god's two omens (GOD_OMENS: Morrow Pale Tide/Ashfall, Vesh Soul Storm/Long Night, Ulm Bone Harvest/Rot Bloom, the Choir Black Eclipse/Choir Night, the Profane Blood Moon/Iron Rain) or to ward the forecast off; the Temple at level 5 makes one call a week free; the Profane cannot ward but calls a random omen free once a week. Three omens come only by a call (OMEN_NAT holds the seven a dawn may bring): Long Night (a watch more, foes +10% HP), Rot Bloom (every foe starts each room Blighted), Choir Night (rooms start silenced, foes' signature moves a turn late, minions +15%). The Temple at level 3 opens the god's chapel (CHAPELS: Hospice -10% shatter, Ice House: Embalmery bodies never spoil, Granary: a brew needs a part fewer, Bell Choir: headstones -20%, Black Chapel: decay halved). The town: Morrow -1 dread a dawn, Vesh freezes a siege's third wave for a turn, Ulm commissions +20%, the Choir sieges +10% pay, the Profane's dread rests 10 higher; the Captain curses your god. Title Weather-Maker (20 calls; 184 titles).

**Your god by night** (R119): from the first rank your god gives one rule for a whole night in a gate ([18-one-night](18-one-night.md)); the Temple's card says it beside a moon.

**The gods in every house** (R43, `game_pantheon.gd`): `DEEDS_SPOKE` gives every god one deed in each of seven spokes
(expeditions, bloodlines, the valley, nemeses, the Pit, research, the Workshop), fired by `deedAt(sys, event)` at its
points times `DEED_K`. `BOONS2` adds a second line at ranks 3 and 5 (Morrow: a squad member saved once a week, a nemesis
born at half level; Vesh: the vault freezes the first intruder, line traits inherited twice as often; Ulm: a part a
trophy cheaper, the garden a day sooner; the Choir: named Pit fighters +10%, name-line ancestors count double; the
Profane: nemeses leave 50% more trophies, Pit bets with no house cut). Morrow's ten raises count the garden and the Pit's
bodies on the day; the Profane's devotion fades twice on a day with no run. The Temple card folds the god's spoke deeds
under "In the valley"; the Codex lists them all.

**The hero's marks** (R44, `game_marks.gd`): a scar a nemesis leaves is named for it ("Gutter-Tooth's Bite", `sc.nem`,
`sc.nn`); killing that nemesis heals the scar's bane and keeps its boon (`sc.av`). A Pit fighter that falls in a bout
carries a Pit scar (`m.pitScar`: 5% less HP, 10% more damage; never a construct). Corruption reaches the spokes from its
band up: Stained, devout apprentices lose a loyalty a week and cruel ones gain one; Marked, Pit champions hit 5% softer,
tournaments pay 25% less gold and failed raises leave spirits 5 points more often; Hungering, tomb robbers come a day later
and expeditions carry 10% more; Named, every new nemesis is an arch-nemesis. Each form changes a place outside combat:
Lich, crypt traps hit 50% harder (stage 2: Library study +1 point); Blood Lord, Pit fighters heal 5% of the damage they
deal; Colossus, constructs cost 25% less gold; Saint, apprentices gain a loyalty a day in town (stage 2: an ancestor added
counts double); Plague Herald, garden plots age a day each dawn. A tournament won, a delver party repelled and an
arch-nemesis slain each give a rune you don't hold; a duplicate becomes 2 research points once the Library stands (or bone
dust, `S.runeTo`, chosen in the Research panel).

**Titles** (`game_player.gd`: `TITLES`). 148 titles, earned once and kept through New Game+. The worn title gives a
small bonus scaled by rarity (Common to Unique; Epic and up hidden until earned). Every 10 titles add 1% gold from kills
(max 10%).
