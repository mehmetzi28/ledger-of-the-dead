# R113. Gear and skills that play differently

**Asked by** Mehmet (2026-12-22): "Make gear feel different: check which items and skills nobody would choose, then rework
them so different builds really play differently." No new system: the pieces, sets, passives and uniques that existed.

## 1. What was wrong

Measured with a new probe (`godot/dev/worth_par.py`): one bot save, the last three rooms of a gate, foes scaled until the
plain hero gets about half way, 24 tries on the same dice with one thing changed. A point is one percent of the way; the
noise is about +-3. Two saves: day 12 (level 10) and day 30.

- **Ordinary gear did not matter.** Taking the weapon off cost nothing (+3 and +2 points), nor did the armor (-2 and +1).
  The army does most of the damage and takes most of the hits, and a piece's numbers were only yours.
- **Six of the twelve passives moved little or nothing** in a fight: Necrotic Edge, Soul Well, Deathless Will, Calcified Hide, Sanguine Rites and
  Bone Armor (+4 early, 0 later), beside the four that pay outside it (Thrift, Grave Robber, Mastery, Scholar).
- **The Strike uniques were the worst uniques**: Key-Blade, Hound-Fang and the Executioner's Axe +2 to +4, against +30 to +40 for the best.
- **Two stats were a trap**: all points in Strength -15 and -10, in Constitution -18 and -26, in Intelligence or Will +4 to +9.

## 2. The rule behind the rework

A choice counts when it reaches the army, as a share of the army's own numbers, so it means the same on day 5 and day 100.
Everything is in `godot/game/game_makes.gd`, its numbers in `godot/data/game_makes.json`.

**Seven kinds of ordinary gear**, one rule each, written on the item's card: Blade (Strike marks the target for the army, this turn
and the next), Staff (a skill rouses the army for the turn), Plate (the front row takes less), Robe (minions start each room
warded, Bone Ward adds as much), Talisman (the first skill of a room is free and ready again), Rosary (each body left
lying drives the army: raise it or leave it), Token (your strongest minion hits much harder). Weapons and armors grow with one stat, by the
share of your points in it (Blade Strength, Staff Intelligence, Plate Constitution, Robe Will), which is what lifts the two weak stats.

**A third piece of a gate's set adds a rule**: The Swarm (+2% per minion standing), The Vault (foes start rooms chilled), Smoulder
(your side's poison, blight, bleeding and burns +50%), The Choir (each skill heals the army 4%), Thornwall (the front row
sends 25% back), Royal Command (each order twice a room).

**Six passives reach the army**: Bone Armor (+3% minion HP a rank), Calcified Hide (front row -3%), Sanguine Rites (+8% healing on
minions), Soul Well (+8% minion damage to frozen or chilled foes), Necrotic Edge (Strike leaves poison that grows with the
army's attack), Deathless Will (a falling minion stays at 25% HP for 8 mana, once a room a rank).

**Seven uniques reach the army**: Echo (your strongest minion strikes with each Strike and Siphon; it was a 25% chance of a second Strike),
Headsman (minions +60% on foes under 35%), Wide Arc (minions +35% on the two foes struck), Thorns (40% from the front row), Undying (the army rises
to 30% with you), Infernal (minions warded 15%), Soul Harvest (10 mana, and waiting skills a turn nearer).

Only what you wear yourself works; a gear-bearer's piece gives it stats, as before. `L_GameMakes.ON = false` turns the rules off.
