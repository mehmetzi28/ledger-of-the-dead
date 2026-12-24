# The hero's body

**Scars** (R28, `godot/game/game_scars.gd`): when the hero falls, the killing blow's source may leave a scar (30%; always the
first time a boss of that kind kills you; dayHash dice). The source is read in order: a siege (*Branded*), a gate or
secret boss by name (one scar each, 13), a nemesis (*Hunted*), the rival (*Bested*), the Tower (*Hellmarked*), the Rift
(*Riftworn*), then the blow's damage type (the blow note now keeps `ty`; a wound uses its DoT's type): *Rotted*,
*Frostbitten*, *Burned*, *Hollowed*, and for physical *Broken* (a crit) or *Battered*. 24 in all, each a bane and a boon
(effects: the xb keys, crit damage, skill damage, the first skill's cost, Siphon healing, thorns, minion attack and HP, rot
wounds' length, siege pay, resistance and typed damage; some only in one gate or place). At most five; a sixth waits
until you replace one or let it fade; the same scar never opens twice. The Temple heals one for 100 gold a level (Morrow
at rank 3 anywhere, for half); from 10 deaths the Apothecary deepens one with ten trophies of its source (both sides
+50%, free for the Choir); from 25 a deepened boss scar is ritualized with that boss's heart (no bane: a Mark of
Survival). The Bone Colossus turns armor banes into boons. The death ledger (`S.deaths`, the last 200; older ones
counted) is on the Records page; at 50 deaths, +2% max HP for good. Strip on the Status card, a Scars window on the Gear
tab, a line on the defeat screen, a Codex page. Titles *Scarred*, *Five Scars*, *Mark of Survival*, *Hard to Kill*, *Clean
Skin*. `SCAR_ON` is the bots' switch.
