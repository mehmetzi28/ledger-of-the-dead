# The army

**Few and strong** (`host`, `slots`, `hostK` in `game_player.gd`; Mehmet, Dec 24: "making minions stronger while reducing
their number"). An army is six minions at most (`ARMY_MAX`), where it could be 13. Everything that used to give an army
slot (Will, level, the Crypt, a gate's rank, a Throne Crypt, gear) now gives a point of the **host**. Places are
`1 + host / 2`, 1 to 6, so an army is full around host 10; every point past `HOST_FROM` (2) gives each minion +14%
attack and max HP (`HOST_K`), so a late army of six hits and lasts about like the ten to thirteen before it. The words on
the cards say the percent, never "host". What weighs a minion's bare numbers against something that did not grow divides
by `hostK()` or multiplies with it: Command, raid and expedition odds, Pit champions, crypt raiders, the apprentice. The
title screen's trial keeps its own hand-made party (`hostK` 1). Effects that count heads were raised to match: Hexers'
curse needs 3 (was 4), The Swarm gives 4% a minion (was 2), the Choir's siphon 2% (was 1). An old save's army is cut down once,
in town (`L_GamePhasesTown.fewer`): the best of each role stay, then the strongest; those out on a raid come on top of the six until they are back; the rest go to the Reserve or wait at
the gate, and nobody is lost.

**Raising** (`raiseChance`, `tryRaise`). Every kill leaves a body. Raising costs mana (`8 + 3 x rank`, +4 for a boss) and
rolls: base 18% + 1.1% per Will + gear + 4% per Master of Bones rank + 3% per Ossuary level + omen + 3% per level you
stand above the body - the gate's rank penalty (0 to 20), -10% for an elite, -15% for a boss and -10% more per boss you
already own, + bestiary mastery + the corpse condition; clamped 1-80% (Grave Salts add 20%, up to 95%). **One soul per
boss**: while a body of a boss serves you anywhere, another of that boss will not rise. Bodies can also go straight to the
Reserve when the army is full. "Raise best" tries every body in value order. A raise that is turned down (soul already bound,
quiet Ledger, full army, Deaf Graves, no mana) says why at its button. You see each of them get up: [16](16-presentation.md).

**Who they were** (R117). Your dead show on their bodies what they are: the role by head, stance and weapons (each of the five has its own
body), the origin by one sign on chest, shoulder or back (`KayKit.SIGNS`, eight of them by kind: a bedroll for townsfolk and thieves, a hump
of ribs for ghouls, a great pauldron for soldiers, a broken halo for clergy, a net for the drowned, a stake for the burnt, a branch for the
Orchard, a wing for hell), and the age by cleaner bones, a larger ember in the ribs and a larger sign. Beasts, insects, stone, glass,
spirits and bosses keep the body they had alive, without a sign. Looks only: no rule reads them. Shapes: [08-art](../08-art.md).

**Roles** (`ROLES`): Vanguard (draws blows, sometimes sunders), Striker (25% crit for 1.8x), Mender (heals instead of
striking), Reaper (cleaves a second foe for half). Minion stats follow `mobStats` at their level, times Will, minion
power, gear, traits, stage, Constitution, bonds, headstones and mausoleums (`syncMinion`). Minions level with half of a
room's XP, never past your level + 2.

**Traits** (`TRAITS`). Every minion rises with one (bosses two): 9 common traits (Thick-boned, Vicious, Frenzied,
Leeching, Stalwart, Grave-bound, Venomous, Wrathful, Warded), or the elite's affix trait (Necrotic, Crushing, Hexing,
Swift...), or a **death trait** from how its body died (`CORPSE_CONDS`: Preserved = frozen -> Rimeborn, Clean = reaped ->
Unmarred, Rotten -> Necrotic, Tainted -> Venomous, Charred -> Cinderborn, Mangled -> Stitched; each also moves the raise
chance). **Commander** comes only to raised elites (20%) and bosses (40%), at the raise or at an evolution.

**The Undone** (`CORPSE_CONDS.undone`, `ECHO`, R1 PR B). A foe killed by damage of a type its place is weak to leaves an
Undone body (+10 raise; after the DoT conditions in `deathCond`), which rises with the `undone` trait and an echo of its
kind's kit, read from `m.kind` (`echoOf`): Shieldbearer (every second turn wards the most hurt minion for 9% of its HP),
Pack hunter (+6% per other minion of its gate, max +18%), Bulwark stance (30% less damage every other turn), Thorned
(reflects 9% of melee hits), Frenzy (+9% per fallen foe this fight), Banner-bearer (your other minions +6%), Marker (its
first hit each room marks the target: +15% from your minions next turn), Gravecaller (once a room the first minion to fall
gets up at 25%). R12 gave the other eight kits real echoes (Ambusher: first blow +30%; Mana thief: 1 mana a hit;
Bomber: bursts for 30% of max HP on falling; Sapper: tears half a shield; Skirmisher: 30% less damage under 30% HP;
Hexer: every third hit hexes; Purifier: sheds a condition a turn; Burrower: 50% less damage on turn 1), replacing
`ECHO_PLAIN`; a charm carries the same echoes (`echoV`). Minion cards show "Echo: <kit>".

**Evolution** (`checkEvolve`). At 5, 10, 18 and 28 levels above its raise level a minion becomes Greater, Elder, Ancient,
then Eternal: more HP and attack and one more trait each time. **Evolution marks** (`MARK`): at Elder a minion picks one of
its role's two marks (Bulwark / Spiked, Marksman / Volley, Warden / Purifier, Butcher / Harvester); at Eternal it
empowers that mark or takes the other.

**Fusion** (the Flesh Pit, `fuse`). Two minions of one role become one: the stronger survives, gains a level, keeps the
higher stage and takes the other's traits up to three. A minion takes at most two fusions. 12 **compound traits**
(`COMPOUNDS`) form only when a fusion brings both halves of a recipe together (Plaguebearer, Shatterwrought, Patchwork,
Pristine, Blur, Bloodfiend, Ironbound, Bonebreaker, Witchrot, Deathless Husk, Glaciermaul, Pyreheart).

**Gear-bearers** (`ARMED`). One armed kind per gate (two in the Tower) keeps weapon, armor and relic slots once raised;
gear converts to minion attack and HP (`gearBonus`). R12: a unique on a gear-bearer gives the minion its own version of
the unique's power at about 40% (`MINION_FLAG`, `game_army.gd`); powers with no minion meaning give +8% HP and attack.

**Charms** (R12, `game_army.gd`). Six trophies of one Known kind and 60 gold a gate tier make a charm that carries that
kind's kit as an echo (the Undone's table, now with an echo for all sixteen kits). One per minion, moved freely in town,
back to the pouch (`S.charms`) when its minion leaves; fusion keeps the stronger; a Ledgered kind's charm is x1.5.

**Keepsakes** (`game_keep.gd`, `S.keep`; Mehmet, 2026-12-24: "The contents should matter if you gain only gold or xp from them it means
that they are useless", with Path of Exile as the example). Eleven things one of yours can wear, each one of a kind and each from
one place only, so that what you want your army to do decides where you go. A keepsake is a charm: the same pouch, the same one
place on a minion, moved freely in town. Each changes what its wearer does in a fight. Going further where it comes from makes it
stronger, twice (I, II, III). The Charms page shows the ones you have not yet, and where they are.

| Keepsake | From | What its wearer does (at I, II, III) |
|---|---|---|
| Tail-knot | the Rat King, by night | kills, and strikes the next foe at once (90, 105, 120% of a blow), as long as it kills |
| Warden's lock | the Crypt Warden | takes the first blow each turn meant for you, half as hard, and strikes back (75, 100, 125% of a blow) |
| Ember splinter | the Ember Knight | burns what it hits (12, 16, 20% of its attack, 3 turns); a foe already burning passes the fire to all others |
| Bishop's tooth | the Bishop of Teeth | strikes at once when you cast a skill (60, 75, 90%) |
| Iron root | the Orchard Mother | roots 1, 2, 3 foes a fight: they lose their next turn |
| Pale circlet | the Pale Sovereign | does not strike: the strongest of the others strikes once more (150, 180, 210%) |
| Blank mask | the Hunger | mends a quarter when another of yours falls and takes on 60, 80, 100% of their attack for the fight |
| Hundredth step | the Hell Tower: warden of floor 20, 50, 80 | hits 12, 15, 18% harder every turn, eight times at most (where every fighter has its turn: twice that, four times) |
| Torn edge | the Rift: depth 3, 10, 18 | cuts every foe at once, each for 60, 75, 90% of its blow |
| Pit collar | the Bone Pit: 5, 15, 30 bouts won | the hardest hitting foe can strike nobody else, and hits it 25, 35, 45% lighter |
| Judge's hourglass | Weekly Trials: 1, 5, 10 hearts | strikes twice on the first turn (80, 100, 125%) |

Weighed on 2026-12-24 with `dev/worth_par.py SAVE GATE keeps 30 reach` on the army of six: how much tougher foes can be
when one minion wears it in place of its ordinary charm (one reading is good to about 10). Day 26: +3 to +31%. Day 101:
Ember splinter +8 to +16, Iron root +2 to +13, all others within the noise of a good ordinary charm. So a keepsake is
a choice of how to fight, not a must.

A hunter's keepsake comes with a night won there, settled or by force, and each more night won there makes it stronger. An activity's comes with the
next thing done there once the mark is passed, so an older save gets what it has earned already. Every number is a share of the wearer's own, so
army size and strength do not touch them. New Game+ begins without them; Ironman, which has no nights, has the last four only. A save
puts back one that went missing and never keeps two (`fix`). The log says what one did.

**The Hexer** (R12 PR B, `ROLES.hexer`). The fifth role, raised from six hexer foes (one per gate): back row, low HP and
attack; each hit leaves a condition for 2 turns by its trait (chill, poison, blight, burn, else a Hex). One hexer per 4
army places brings conditions (`hexCap`). Marks *Augur* (+1 turn) and *Malefic* (+damage to a conditioned foe).

**Specializations and Elder actives** (R12 PR B). At Elder a minion picks one of two specializations for its role, for good
(`SPECS`, `m.spec`: Bastion/Avenger, Duelist/Cleaver, Saint/Plague-doctor, Soul-taker/Executioner, Seer/Malign), and gains
an active on the battle bar (`ACTIVES`: Hold the Line, Execute Order, Last Rites, Collect, Doom) that costs your action,
once a room (twice from Eternal, x1.5 from Ancient). A charm carries its echo at 75% (`CHARM_K`).

**Nemeses** (R13, `game_nemesis.gd`). A foe that downs a Greater or older minion and still stands when you fall or flee may
live on (35%, +10% a victim stage past Greater): a name, +1 level a victim and a week, its best victim's trait, a second kit
at 2 victims, a second wind at 3 (arch-nemesis). At most 3; each waits behind a sigil door in its gate, always read. Killed,
it pays trophies and a boss-table roll, and its body rises Avenged (+15%, with the stolen trait).

**Kills and names** (R12). Each minion counts its kills (`m.kills`, kept on its headstone); at 100 its name is written
into the Ledger (`S.nameLines`, at most 10): +1% HP and attack for every minion of its role, for good.

**Bonds** (`BOND_ROOMS`). Two minions alive together through 25 won rooms bond (+5% attack). When one is lost the other is
Vengeful (+15% until dawn) if it saw it, else Grieving (-10% through a day).

**Shattering and the Memorial**. A minion downed in a fight shatters afterwards at 50% - 1% per Will (min 20%; never in
sieges, never with Grave-bound or Bone Bank; `shatterOdds`), else binds back at 40% (`BIND_HP`). A downed minion's card in
battle shows its odds, and the screen after the fight opens with who shattered and who bound back (2026-11-26: the old
25% - 1.5%/Will, min 5% read as "my dead came back"; the bots replace the extra losses with ~15% more raises and clear
as often). The lost are written into the **Memorial** (200
names). Once a day you may honour a fallen evolved minion (+5% max HP to the army until dawn). **Headstones**: an
uncapped gold sink, each tier adds about 0.5% army max HP, softly capped at 6%. **Mausoleums**: 5 at most (5k to 40k),
each +2% army HP and attack for good.

**The Reserve** (`RESERVE_BASE`). A bench of 6 places (+2 per Crypt level) beside the army. Benched minions do not fight,
heal, earn XP or bond. **Loadouts**: three named setups of worn gear, army, Reserve and ultimate.

**Expeditions** (`godot/game/game_exp.gd`, R6; `sendRaid(cu,di,uids,t,nights)`, `resolveRaid`, `expChoose`). A Commander leads a
squad (1 + 2 + stage + boss bonus + War Room) against a **target**: a cleared gate (1-2 nights), today's cursed gate (1-2
nights, steps 5% harder, gold x1.25, two pieces of gear), ten Hell Tower floors once your best is floor 20 (2 nights,
Tower trophies, a warden's heart 20%), a hunt for a kind you have mastered (1 night, three of its trophies or a boss's
heart 25%) or a scavenge (1 night, no Fight, bone dust and trophies, half the XP). Ordered in town, the squad fights with
you until nightfall, then marches. Each night has three steps at the cube root of the old raid odds: **Approach**
(-10% with no vanguard, and 5% harder for each siege tier above the first while the Inquisition patrols the roads,
`EXP_PATROL`; a failure loses the night and nothing else), **Fight** (-15% with no striker or reaper, +3% each
up to +9%, +-3% per minion the gate is weak to or resists, +3% for a bonded pair; a failure: each follower may fall (30%),
the Commander shielding the first once) and **Haul** (a failure halves what is carried; with no mender each night's take
is halved). Spoils are carried until the squad comes home. With nights left, the squad waits at dawn in the field (the War
table, and a hub line): **press on** (+50% spoils a night pressed, steps -5%), the **risky path** (no Approach, spoils
x2, a lost Fight costs the weakest follower) or **come home**. One night in ten that holds brings a road event (a lost
patrol, an old camp, another keeper's squad). A night **holds** when its Approach and Fight hold (`expNightOdds`, the
"press on (x% tonight)" figure; the Haul only halves the spoils, and before R102 it was wrongly counted in that figure). A
squad sent on a siege night is not on the walls (the War table says so); the full bot keeps its squads home then.
**Rally**: a Commander in your army gives one free order a room: Strike harder (+20% minion damage this turn, +25% with two
Commanders) or Steady (one condition off every minion). An Elder Commander (stage 2+) lengthens Taunt a turn and makes
Bone Shield 25% stronger.

**The dead remember** (R46, `game_dead.gd`, `S.dm`): a minion of Elder or older that falls leaves a spirit of its kind
in the Spirit Ledger (its headstone is marked `sp`). At the Memorial that spirit can lay it to rest: a free headstone tier,
an ancestor counting double in its line, corruption -2 (`lr`, once). A fall teaches: the kind that dealt the blow gains
15 kills' worth of study, the first fall to each boss move pays 2 research points (`S.dm.bm`), and a fall shared with a
minion is a Choir deed once a day. At 10, 25 and 50 falls the oldest bare name gets a headstone. Fall journals keep their
last 40 lines. The Memorial ends with the Ledger of the Dead: one row per kind with its line, names, headstone tiers,
banked spirits, your falls to it and its study.
