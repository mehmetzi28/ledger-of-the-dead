# The valley

**The valley map** (R19, `godot/game/game_map.gd`, `godot/game/ui_map.gd`). The Gates tab's **Valley map** sub-tab paints the valley
as a place: the town, the seven gates, the Hell Tower, four old graveyards and two battlefields (15 nodes), joined by
roads of 1 to 3 steps. The hero stands somewhere (`S.map.pos`): a run from the node you stand on costs no travel; from
anywhere else the road is walked first (fewest steps), and every `MAP_STEP` (3) steps walked in a day spend a watch,
with steps left over carried to the next. A walk that would leave no watch for the run is refused (the gate card's Enter
is shut and says so). After a run you stand at that gate; at dawn the Ledger pulls you home. Every start goes through
it: gate runs, the Tower (its node), the Rift (under the Throne), Trials, the rival's fights and sweeps. **Fog**: the
town, the Rat Warren and the Sunken Crypt are known; an open gate is known, the Tower once open, and clearing a gate
shows its neighbours; the unknown are smudges on the vellum. **Sites**: an old graveyard is dug for 2-4 old bodies of
the nearest gate's kinds (-10% to raise), then rests 5 days; a battlefield fills after every siege, won or lost, with 3-6
of the fallen living (+10% to raise) and empties once walked. A site needs a watch in hand but none left over. Dug
bodies wait in the valley view until dawn and rise in town at no mana, into the army or the Reserve; at dawn the rest
crumble. Two titles: Grave Digger (dig 100) and Wayfarer (300 steps). The Gates list still starts every gate.
**How it looks** (R120, [spec](../rounds/R120-the-valley.md)): the land fades into mist (`scripts/valley_mist.gd`), a place not found yet is a patch of it, and each gate has a landmark of its own
that is lit while its keeper stands and dark and broken once he has fallen ([07-gates](07-gates.md)).
**Roads and sites** (R19 PR B, `godot/game/game_roads.gd`): the map grows to 27 nodes. A **shrine** to each of the five gods
(swear, pray for devotion, convert, or desecrate it for the Dissonance), a **crossroads** with a daily offer from
`dayHash` (a pedlar's potion at half price, a bounty-man buying trophies, a stranger's raven, a map of two unknown
places), a **hermit** (trophies for a torn page or a lesson on a kind), **gallows** (cut down a hexer's body, or sing
for the hanged), the **standing stones** (call tomorrow's omen), a **ford** (a toll for a step off longer walks that
day, or a drowned Preserved body), an **iron mine** (a two-room fight against Iron Orchard kinds that pays ore, which
cheapens heart-forging) and a **wolf den** (a fight against the valley's beasts, Dire Wolf, Carrion Crows and Grave
Bear, whose pelts make a charm). Each site rests 3-7 days after use (`SITE_REST`). A walk to any site must leave a
watch over, so a day never ends on the road. A walked road can roll an **encounter** (`ENC_CH` 5%, more under
terror): a patrol (fight or bribe), an elite, a body-cart, or a pilgrim (spare or take); fights are where they stand,
at no watch. **Scouting**: a step of walking lifts the fog on a neighbouring node; at dawn the War Room's scouts (level
2) and the **raven** (Library 3, or the stranger's) each find one more, and the raven shows nemeses on the map. The
siege's coming road, squads out and the encounter are markers too. Site fights are runs flagged `r.sv` and leave out
rivals, orders, events, doors, nemesis births and theft. Four titles: Cartographer, Every Road, Ford-Crosser and
Wolf-Skinner.
**The villages of the living** (R20 PR A, `godot/game/game_villages.gd`): three villages on the map, known from the start:
**Miller's Ford** (sells grain-salt, which keeps a dug body through a dawn, and Healing Draughts at 70%), **Greyhollow**
(ore, and an iron charm once a week for friends) and **Saint Aldric's** (relics for devotion, incense that calms the
town). Each has a **standing** from -100 to +100 (from -20) in five bands (Hatred, Fear, Wary, Friendly, Allegiance)
and a population. Standing moves with deeds: a weekly **favor** (+10; from a hash of the week: clear the den or the
mine, search the ford, escort a cart on the road (a fight with no watch), send a dug body as a worker, bury a
battlefield, keep a shrine), each purchase (+1), tribute (25 gold a level for +5, once a day), sieges won (+3 to all)
or lost (-5), raising a body from the graveyard a village buries its dead in (-3), the town's dread (Terror -1 a day,
Calm +1), pilgrims spared (+3) or taken (-5) and shrines desecrated (-5). Prices move up to 25% with standing; at -60
and below the doors shut. Favors pay grain-salt and a draught, ore and gold, or a week's blessing (menders heal 5%
more). Three titles at +60.
**Raids and allegiance** (R20 PR B): a **raid** walks to a village and spends a watch on a fight with three militia and
its best (at Saint Aldric's, its knight). Won, it takes 4-6 of its people as bodies (Farmhand, Hardened or Pious: new
corpse conditions, +15 to raise, with the Stalwart, Thick-boned or Warded trait), gold and goods; standing -40 there
and -10 with the others, dread +8, the next siege 2 days sooner (once a siege), and 40-60 souls gone. With no one left
a village is **abandoned** for good: no trade, no favors, and its graveyard digs twice as deep. **Allegiance** (+60 /
+100): Miller's Ford's militia hold a siege's first wave once a week / its salt keeps the Embalmery's bodies 3 days
longer; Greyhollow sends 2 ore a week / its forge-master reforges heart-forged lines at their best; Saint Aldric's
blessing stays / its knight, **Ser Aldwin**, rides with you: a living companion added to every gate run and siege (a
thrall: no slot, never saved past the fight, never raised or evolved, his level set by the standing), who leaves if
the standing falls under +60. At -60 and below a village sends a mob with each siege's first wave. Nine passages (first
dealings, allegiance, abandonment) and three more titles: Empty Valley, Neither Feared nor Loved, The Knight's Oath.
**Corruption and the phylactery** (R21 PR A, `godot/game/game_phyl.gd`): the hero carries **corruption** from 0 to 100 in five
bands (Clean, Stained 25, Marked 50, Hungering 75, Named 100), shown on the Status panel as an ink stain that spreads.
It rises with dark power: a boss raised +3, Corpse Explosion, Reap or an Execute order +0.2 each (at most +0.5 a day), a defiled altar or a
broken shrine +5, an Eternal +5, a village raided +10, a day at Terror +1. It falls with restraint: a day without
raising -2, a battlefield buried -1 a body (3), the Memorial honoured -2, Morrow or the Choir at rank 5 -1 a day. At
level 30 and corruption 25 the Ledger offers the **phylactery**: bind the soul into a vessel (the Ledger's clasp, a
bone ring, a skull lantern; cosmetic). Bound, **Death's Door** holds a killing blow at 1 HP once a day (after gear
revives, Grace and the Second Draft; the vessel mends at dawn), and corruption never falls under 25. New Game+ keeps
the soul bound at the floor. The Temple shatters it for 20,000 gold: corruption to 0, the title *Mortal Again*. The
other edge: at 50 each siege wave brings one more foe and every village loses 1 standing a day; at 75 one dawn in ten
the Ledger **hungers** (give it a Reserve minion for +5% damage that day, or refuse and lose 5% max HP that day; a run
started with the question open refuses it); at 100 the Grand Inquisitor **names** you for good (until a shattering):
siege captains come 15% harder and the Hunger reads your own echo as a fourth. Three passages.
**The forms** (R21 PR B): bound, at corruption 50, the hero may take one **form** for the cycle (only a shattering or
New Game+ clears it), if the build carries it. **Lich** (Intelligence highest): Soul Siphon becomes Soul Rend and hits
a second foe, +1 Soul, your frost and shadow +15%; healing received -30%, Bone Ward -20%. **Blood Lord** (Strength):
Strike heals 15% of its damage, Bloodfiend minions drink double; sunlight, the first room of each day, -10% damage.
**Bone Colossus** (Constitution): the hero stands in the front row with +40% max HP and Strike hits every foe in the
target's row (50% to the others); foes reach the hero first, Siphon -25%. **Choir Saint** (Will): every minion's marks
count a step higher, each order twice a room; the hero's own damage -20%. **Plague Herald** (the Rot path deepest): a
fallen foe passes its poison and blight on, Corpse Explosion leaves plague; menders heal 15% less. At corruption 75 the
**second stage** (Phylactery Ward: the first minion blow each room that would destroy it is held at 1 HP for 20% of max
mana; Red Tithe: each kill heals 4%; Ossuary Mass: 15% less damage taken; Choir of Many: minions +10% damage; Rotting
Air: every room's foes start poisoned) and at 100 the **apotheosis**, a once-a-run act (Winter of the Book, Red Feast,
Earthshaker, Hymn of All, Pandemic); both stay open once reached. The hero's sprite takes the form's tint. Six titles
(one per form, Apotheosis). Close the book under corruption 25 adds *The Clean Hand* to the epilogue, above 75 *The
Ledger's Own*.

**Seasons and weather** (R25 PR A, `godot/game/game_wx.gd`): four seasons of 25 days (`seasonOf`, wrapping after day 100):
Thaw (kept bodies +1 day, the garden a day ahead), High Sun (your dead -5% in the day's first room, `S.sunD`/`r.sun`;
a watch walks 4 steps), Harvest (trophies +15%, kept bodies -1 day, Ulm's deeds x1.5), Long Dark (frost +10%, walks
of 3+ a step more). Each day's weather (`wxOf(day)`) comes from the season's table through `dayHash` and the save's
seed `S.wxs` (drawn at New Game; no other dice, nothing else saved): Clear; Rain (fire 15% weaker, rot 10% stronger,
the Ford closed); Fog (intents hidden on the foes' first turn, door sight -1, the Ambusher's +30% becomes +45%);
Heat (burns +1 turn, mana regen -10%); Storm (every third turn lightning hits a random minion or foe for 10% max
HP, never killing); Snow (frost +15%, the Hoarfrost Lance's freeze +1 turn, walks of 3+ a step more); Blood rain
(crits +10% both sides, +5 to raise). Types act through `wxRes` in foeRes and hurtAlly. The day bar shows the season
and the weather (`wxChip`), tomorrow's with the Bell Tower or a god; the dawn notice names them. Titles *Four
Seasons*, *Stormcaller*, *Snowbound*, *Blood Rain*. `WX_ON` is the bots' switch; the test runner turns it off
except in the weather tests (`godot/tests/valley.gd`).
PR B: **festivals** on day 13 of each season: Planting Day (favors x2 standing), Midsummer Pyres (a siege in days 13-19
of High Sun is a tier lower and pays half), The Reaping (a village at +30 sends a Farmhand body to the Embalmery at
dawn), the Night of Names (an honor that day keeps the army Remembered 7 days). **Seasonal foes** (`wxVariants` in
buildRoom, gate runs only): one in five of a room's foes in the season's gates (Mud-born in E/D, Thaw, +25% physical
resist; Sun-scorched in C/A, High Sun, fire; Frost-wight in B/S, Long Dark, frost), and in the Harvest a room in
eight holds a Scarecrow-thing (elite, 1.6x HP, 1.3x attack, weak to fire). **The gods' seasons**: +25% deeds in
Morrow's Thaw, the Choir's High Sun, Vesh's Long Dark (Ulm's Harvest stays +50%); at rank 5 Vesh calls snow and Morrow
clear skies for tomorrow, once a week (`S.wxCall`). Snow freezes the Oil cauldron. Four seasonal passages. Title
*Night of Names*.

**The weather in every house** (R42, `WX_SYS` in `godot/game/game_wx.gd`): 30 rows give each season, weather and two festivals one
small rule in a later system, read through `wxRule(sys)`/`wxK(sys,key,default)`. Thaw: nemeses walk two roads in its first
week, tomb robbers come a day sooner and traps cost 20% less, study +1 RP. High Sun: tournaments pay +50%, expeditions
approach +5% and haul -3%, spirits -10 points. Harvest: a part takes one trophy fewer, the week's first brew a dose more,
Riftborn 6%. Long Dark: spirits +10 points and a lantern slot, study +1 RP, corruption gains +15% and a clean day -1 more,
no weather in the Pit. Fog: crypt traps +25% but posts outside vaults lose turn one, nemeses show as "?", expeditions
+5%/-5%. Storm: lightning in Pit bouts, and it heals constructs. Snow: tonight's crypt raid on the week strip, expeditions a
night longer, nemeses stay. Rain: intruders lose turn one in vaults, scars ±15%. Heat: garden plots age a day, Pit bouts
end at 20 turns on HP. Blood rain: corruption gains and clean days doubled, nemeses +1 level and +15 to raise, a raise
inherits a line step more. Planting Day: scars healed at half price, tending apprentices +5 loyalty. The dawn page lists
today's rules for the systems you have opened; the Codex's Seasons page lists them all.
