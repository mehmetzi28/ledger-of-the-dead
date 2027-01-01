# Economy and town

**Gold** comes from kills (scaled by level, rank, boss/elite, curse, difficulty, gold bonuses; past hero level 35 the level
part grows at a third of its rate, `softLv`), vaults, coffers,
bounties, raids, sieges, Trials and selling. **Trophies** (72 kinds) drop from kills into a pouch: sell, forge 6 points
of one gate (a heart counts 5) into a piece of that gate's gear (20% masterwork from the next set), or brew any 4 into a
potion. Boss hearts also pay for Awakening. **Bone dust** comes from salvage, bounties, sieges, Trials and the Bone
Harvest omen.

**The Market** (`marketHTML`): 4 pieces of stock a day from your top two gates, potions, Grave Salts (max 3), bag
upgrades, and the Bone Altar (pay gold to level a minion, up to your level + 2; the price is halved for a minion more than 5 levels under you, R114).

**Buildings** (`BUILD`, `godot/game/game_town2.gd`): Crypt (+1 host, so +14% minion attack and HP or an army place, +2 Reserve), Forge (reforge and enchant 15%
cheaper), Ossuary (+3% raise chance), Altar (+5% mana, Bone Altar 12% cheaper), and seven that open as the town grows:
Charnel Yard (town open: the Reserve gains 4% of a level per Yard level each dawn, never past the army's top level -2),
Library (3 gates cleared: 20% of kills per level count twice for study; from level 2 a stat respec, the first free, then
500 gold per hero level and 20 dust, once a week), Embalmery (4 gates cleared: keep one untried body a run, raise it in
town later at +5% per level; it keeps 3 days + 1 per level, the Embalmery holds 2 + level), Bell Tower (first siege
warned: the warning comes a dawn earlier per two levels), Apothecary (Forge 2: potions and brewing 10% cheaper per
level, +1 belt at level 3), War Room (first raid sent: +1 raid follower at levels 1, 3 and 5, raids +2% per level) and
Temple (an oath sworn: devotion 10% faster per level, gifts +25% at level 3, call a new omen once a week at level 5).
Five levels each (1.5k / 5k + 30 dust / 14k + 90 dust / 30k + 180 / 60k + 300); levels 4 and 5 need the Throne of Ash.
**Specializations** (`SPEC`): at levels 3 and 5 each building but the Temple offers one of two picks, final for the cycle
(the Town tab lists both with what they do; the Codex's town page lists all forty). **Siege perks**: every new building but
the Temple helps on siege nights (attackers 3% weaker per Bell level, the last wave's leader 3% weaker per Library level, Yard
minions on the wall +5% HP per level, the Apothecary's salves before each wave after the first, the War Room's pay, the Embalmery
keeping a fallen attacker).

**Bounty board** (`BOUNTIES`): up to 3 contracts, one new each dawn, never expiring: kills, elites, raises, rooms,
bosses, the cursed gate, a flawless clear, arches, orders, Tower floors, poisonings. Pay gold, salts, dust or gear,
growing with your deepest gate.

**Commissions** (the Board names the piece or minion that goes and asks once): three town orders a week on the bounty board (trophy parts of a role from a gate, a heartforged piece,
a Greater-or-better minion of a role); they pay gold and dust and lapse at the week's end. **Black market**: a market
section open every seventh day from day 7; each trade once a week: 3 spare lower hearts for a cleared gate's heart, 30
gate-C+ trophies for 50 dust, 8 Tower trophies for a warden's heart, a master's heart for a set piece of your best gate,
1,500 gold and 5 dust for a Soul on your next run.

**Sinks, in the order a player meets them**: potions and salts, bag, Bone Altar, reforging, buildings, fusion,
tempering, honour, Awakening, heart-forging, brewing, building levels 4-5, the Library respec, mausoleums, headstones
(the only uncapped one); upkeep and tithes run beside them.
