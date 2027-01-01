# The war on the necropolis

**Siege nights** (`SIEGE_*`). Once the town has 2 building levels, the living march every 7-10 days (warned the dawn
before). Three waves (militia, crossbowmen, chaplains, witch-hunters, then the Inquisitor Captain with Royal Decree);
foes x2.2 HP, x2.5 attack. You pick a building to guard and up to 2 Reserve minions for the wall; each building lends a
perk. Win: ~1.5 clears of gold, dust, gear. Loss: a building is damaged (off until repaired) or a 10% gold fine. Bot
holds 84-86%.
**Siege tiers** (R14, `godot/game/game_siege2.gd`): five tiers (Militia, Templars, Inquisition, Crusade, Purge); two held in a
row raise the tier, a loss lowers it, and the Inquisition counts three great deeds of the dead as held sieges, once each
a cycle (`STIER_NOTICE`, R102: the Throne of Ash broken, a phylactery bound, the rival ended or spared), Calm fights one lower and Terror one higher. Each tier adds kinds with kits (Templar
Shieldwall, Flagellant, Relic Bearer, Exorcist, Pyre Priest, Hound Master and War Hounds), waves (3, 3, 4, 4, 5), a boss
(the Captain, then the Witchfinder General, the Saint of Pyres, the Grand Inquisitor) and pay (x1 to x2). Tier 4+ burns
the strongest unguarded perk for the night. On the night you pick a wall: North road (+1 foe, Bell Tower defenses x2,
+25%), River gate (one fewer, all elites, the boss a turn late, +15%) or Graveyard (the Ossuary raises two). Five siege works
(caltrops, oil, palisade, catapult, Ward stones) are built once in town. You choose all this on the town seen from above, with
their camp on the chosen road ([R118](../rounds/R118-simple-pages.md)). Each new tier reads a passage of the
Inquisition's arc; reaching tier 5 brings the Purge (three waves of two ranks, every wall, tier 5 whatever the dread; the siege plan shows them). Break it: 20 days of peace,
Calm, the Grand Inquisitor's heart, tier 3 again. Lose it: tier 3. While it climbs the tiers the Inquisition also patrols
the roads: each tier above the first makes an expedition's Approach 5% harder (`EXP_PATROL`). Past 8 levels over
your hardest open gate every siege gains 6% HP and attack a level (`siegeGrow`), so an old army still has to fight.

**The Rival** (`RIVAL_*`). After 4 distinct clears a rival keeper (one of six names) appears. Every 2-6 days they steal
the best body of the role your army leans on; about every two weeks (warned a day ahead) they wait in a cleared gate's
boss room with 2-4 followers, fielding the bodies they stole. Their HP, attack and armor are your hardest open gate's
wherever they wait (`powGate`), and they grow as you out-level it (`rivalGrow`: 19% a level for ten levels, then 10%), about as an army does.
They grow 4% per win of yours. Beat them: a legendary,
x2 gold, a stolen page back, the next challenge pushed back. Lose: they borrow a torn page or 10% gold. Bot wins: 04-balance.
**The rival's war** (`godot/game/game_rival_arc.gd`, R7; `S.rival.arc`). Chapters: 1 Margins; 2 The Open Hand after 2 challenges
fought: before a challenge (the Gates tab) you may stake a Reserve minion against the closest stolen body of theirs at its
rank or higher, which then sits out the fight; win and it joins you **Reclaimed** (+5% HP and attack; stolen followers
killed and raised are Reclaimed too), lose and yours goes into their book (`b.mine`); 3 Fire at the Walls 10 days later
once a siege is held: the next siege's last wave is the rival, who waits while the Purge is due (in a Custom game without sieges this chapter is passed over) (a challenge's strength x1.25) and their stolen dead instead
of the Captain; broken, 2 stolen bodies come back and the next theft waits; lost, they carry off the weakest Reserve
minion; 4 Their Own Gate once their siege is fought: the Rival's Ledger, four rooms of their stolen dead (never below your
level, foes x1.4) open 7 days, closed 10, with a lieutenant shaped like your strongest minion; 5 The Reckoning the next
day: the rival with every move (x0.9 a challenge) and The Last Page at half HP (followers burn to heal them 6% each); a
loss costs a Reserve minion and a week. Beaten, you **end them** (three rival uniques, set The Rival's Book, and every
stolen body back Reclaimed) or **spare them** (`S.ally`: a weekly body trade and the first wave of a siege, from the next
cycle); the rival is gone for good either way. The bot finishes the arc by day ~70.
