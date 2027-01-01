# The core loop

**Days and watches** (`game_player.gd`: `endDay`, `closeDay`). Each day has 3 watches (`WATCHES`); a gate run, a Tower
climb, a Rift dive or a Trial costs one. A night in a gate begins with any watch left and ends the day. A new gate
is run by day first; one cleared run opens its night, and only the night wins it for good and opens the next ([18-one-night](18-one-night.md)). When the last is spent (or you Rest until dawn) night falls: ordered raids march,
then a siege if one is due, then dawn: the quest resets, raids resolve, waiting minions find places, bond moods update,
HP and mana refill, the siege and rival schedules tick, and a new curse, omen, shop stock and bounty arrive lazily.

**Daily quest** (`QUEST`): 8 kills, 4 rooms, 1 clear. Pays 1 stat point and 15% of a level's XP, claimed automatically at
dawn. Once a building stands it gives way to **daily orders** (`godot/game/game_dread.gd`, `S.orders`): three drawn each dawn from
a hash of the day (a Hunt about 60% of days; Plunder in Terror), you take one in town, and it pays once with 15% of a
level: Hunt (clear the deepest gate or the one above it: +1 stat point), Harvest (raise 3 of a role, reapers only once Vane Abbey is open: bone dust), Clean
kill (a room with no minion downed: +5% raise chance tomorrow), Stand watch (spend a watch: the Charnel Yard trains
twice), Tribute (fill a commission: dread -5), Climb (3 Tower floors: a Tower trophy), Old debt (claim a bounty: half its
gold again), Plunder (half a siege's gold at once, dread +8). Since R32 Tribute and Old debt no longer post: on a day the
draw lands on one, the first commission filled (dread -5) or bounty claimed (half its gold again) pays it as a bonus
(`S.orders.bonus`), and the other orders are the ones the old draw gave.

**The Board** (R32, `godot/game/game_board.gd`, opened over the page from the rail's goals and the dawn, `L_Screens.board_place`, B7): one list over five sources, each
kept in its own state. The Ledger (daily orders, lapse at dawn), the town (bounties, never expire), the market
(commissions, lapse at the week's end), each village (its weekly favor) and the Inquisition: at a siege warning it posts
one contract for that night, two from tier 3 (`S.board.inq`, picked by `dayHash`; the Purge posts none). Hold the line
(hero never under 50% HP, `r.hpLow`: dread -4), The road you chose (hold the North road: +25% of the siege gold again),
None of yours lost (no minion down at the end: a Banner of Courage), Not one stone (tier 4+: guard the building they
mean to burn: the next siege work costs 25% less, `S.board.wk`). They pay only when the siege is won. Filters: Today,
This week, Open. Lines show source, ask, progress, deadline and every pay; ready ones sort first; a link mark joins two
contracts from different sources one run in the same gate can serve. An ordained apprentice can work an open bounty
(task `{k:'bounty', id}`): a win in their best gate moves it a quarter of the way (`b.ap`), and the bounty then pays 75%
and the apprentice +2 loyalty. `"off":["inq"]` removes the Inquisition.

**The dawn page** (R32): `closeDay0` tags every notice with the system that sent it (`DAWN`, kept as `S.board.dl`), and
from day 5 a page opens over the tab once a dawn (Settings: open, button only, off): what happened (one line per system),
what's due (the siege and its road, the rival, contracts, a crypt raid the Bell Tower hears, the black market, a Pit
round, a festival), three watch slots (`S.plan`, reminders only), and the week strip. The dawn's toasts fold into one
line. The **week strip** shows seven days with their season and only what the game knows: a warned siege (~ for one you
reckon after your first), a warned challenge, the black market, the Pit's tournament, festivals, Trial weeks, the day
contracts lapse, a crypt raid with the Bell Tower at 2+, tomorrow's weather when you can see it.

**The Purse** (R33, `godot/game/game_purse.gd`, a Ledger page): every currency besides gold and dust now has sources and
sinks outside its home, and every sink is a second price on a button the player already opens. Shards: a delver raid
repelled (2), an S-gate nemesis slain (3); Shard temper (one step for `ceil(cost/1500)` shards, once a day) and the
Library's lens (1 shard = 2 RP, 20 a week). Pit tokens: a repelled raid (1-3 by band), a village champion beaten (+2);
a Drill (8 tokens: a Reserve minion trains twice as at Yard level 5) and trap tokens (half a trap's gold for
`ceil(g/200)` tokens). Essence: spells kept through a run (1 per 2 slotted, no spell cast), the Choir at rank 5 keeps
half a fallen run's Souls; a Soul at a gate's boss door (5, once a run) and a plot ripened a day sooner (3, once a plot).
Spirits: laid to rest at the Memorial (corruption -1, 3 a day) and headstone rubbing (25% off with a spirit of its kind).
RP: a tournament won and delvers repelled (5), a nemesis (3). Parts: a Pit champion's body cut into 2; charm stock (a
part counts as 3 trophies) and banner cloth (2 parts). Ore: lockbreakers repelled (1), the Iron Orchard (1 a night won);
ore temper (40% of a step's gold each, up to 2) and plates (a construct repair for 1 ore). Grain-salt: the Embalmery at 3
packs one from 50 dust; it counts as Grave Salt in the garden. Four tier-2 nodes cost RP and a second currency: Shard
Lenses (Riftborn 45% outside the Rift), Pit Drills (the Yard trains a Pit fighter once more), Essence Wells (+1 lantern,
boss calls 15) and Salted Roads (the last road into a village at standing 30+ costs no step). The black market adds a
converter of six weekly lines (plus a seal for 600 gold with the crypt shut); each loses value at `PURSE_VAL` and the
trade graph has no cycle. Abyssal wardens (101+) drop `a:` trophies: 6 forge a Throne piece with Deep-forged (+1% damage
per 10 floors past 100, cap 15) or Pressure-tempered (Tower foes 1% weaker per 10, cap 10). Four delver seals forge a
Delver piece (`it.dv`) of the best gate: two worn give +10% on roads and map sites, three fire crypt traps again at half
and pay delvers a seal and 5 RP more. A tournament win holds a heartforged line (`S.pit.hfl`) for a piece with fewer than
3 lines, at 70% of its best roll.

**The valley's people** (R34 PR A, `godot/game/game_spokes.gd`): the spokes touch. A nemesis walks one road a week toward town
(`n.node`, `nemWalk` in `nemDawn`) and stops at the last node before it; a walk through its node meets it as a road
encounter (`M.enc={k:'nem'}`, a fight with two of its gate's kind, `r.svE='nem'`); while it walks its sigil door is its
lair (a piece of gear once a walk). At the town's edge it joins the next siege's last wave and goes home after. Next to
a village it costs a point of standing a day (-7 a week at most); its death pays that village +10 and doubles its next
favor (`S.vil[v].dbl`). An arch-nemesis leads one crypt raid in 28 days (`n.cr`); a village at -30 standing or worse
sends its own band (`CR_BAND.village`, a fortnight apart); a repelled raid fills the battlefield nearest its road
(`st.b`); templars report to the Inquisition (`S.siege.cr` = +1 or -1 foe in the next first wave). Apprentices hold the
crypt, train in the Pit and, ordained, lead an expedition; one born in a village holds its standing at -30 while loyal.
Each kind of event comes once a week at most (`S.spk`), as one line under *The valley* on the dawn page. PR B: the Pit
reads the valley. A village at +30 sends its champion to your tournament team (4v3); at -30 its champion fights you 20%
stronger and beating it costs 3 standing. With *Take nemeses alive* set, a nemesis slain while you hold a Soul goes to the
Pit (`S.pit.nem`, two at most): a weekly Gold bout, trophies and 2 tokens a win, dead at its third loss. A Pit loss to a
champion carrying a living nemesis's trait marks it challenged (`n.ch`: it loses its first action). Today's Pit fighters
guard the crypt 10% harder (`S.pit.fd`); a tournament won moves dread 5 toward the middle or past it by band; an
apprentice's lost Greater minion may birth a nemesis that hunts them (`n.ap`, -10% at its gate).

**A minion's story** (R35, `godot/game/game_story.gd`): every minion keeps one record, `m.sty` = [[day, code, a, b]] (at most
24; the origin, stages, its name line and its fall survive folding, the rest count in `m.styN`). Its origin (raised in a
gate with its body's condition, Undone, grown in the garden, taken from a valley body, bought from the Pit, reclaimed,
built in the Workshop, risen in the crypt), stages and marks, fusions, grafts, bonds, charms, its name line, Pit wins
and ranks, tournaments, crypt nights and sieges held (1st, 5th, 10th, every 10th), expeditions, the nemesis its fall
named, the nemesis it avenged, construct parts, and its fall (where, and to whom) or retirement. The card has Story and
Shaping views; the headstone keeps the last five entries and the line (`e.st5`, `e.ln`); the death screen lists each
fallen minion's last two. Kills count from every source (`m.kl` = gates, sieges, crypt, Pit at half, expeditions
shared), so a crypt guard can earn its name line. Bloodlines get six readers: a line of 3+ ripens a garden body a day
sooner, a line of 5+ gives a Pit fighter its line's best trait at half strength, kin posted together in a crypt room
fight +5% each past the first, a minion of a 5+ line given to an apprentice earns +10 loyalty once, avenging a nemesis
makes each victim count twice in its line, and the raise card names the best ancestor.

**After the rival** (R36, `godot/game/game_after.gd`): *End them* leaves a record, `S.rival.succ`, that arrives `SUCC_WAIT` (10)
days later as **the Successor**, a lesser keeper with one of six names of its own. While they are here `rv()` returns
their record, so the rival's chapter-1 code (thefts, challenges, warnings) runs for them at `SUCC_K` (0.95) of the
rival's strength and a follower fewer. After three lost challenges they leave for good: their stash comes home Reclaimed
with a rival unique you lack (or 5,000 gold). *Spare them* makes the ally work from the day they kneel (`allyNow`). With
a living rival or the Successor an arch-nemesis may go over to them (`n.rc`, 1 day in 7) and stand among their
followers; beating the challenge kills it. With the ally, each nemesis loses a level a week. Expeditions gain two
targets: the thieves' cache (two stolen bodies home) and the ally's camp (a safe night and a body trade). The ally's
thieves guard the crypt (one robber fewer), their courier replaces the valley's Ledger thief, and their champion gives
Pit fighters 25% more XP. *Early Rival* is an ascension rule again (the rival after three clears, at chapter 2, +10%
gold; never offered with an ally). With no rival left an Ambitious apprentice defects to the Inquisition and leads a
siege's first wave. A New Game+ after an ended war draws a new rival name.

**The town's dread** (`S.dread`, 0-100 from 30, once sieges begin): raises in the gates +0.1 each, a raid won on gates
E-D +3, a building level +2, a siege lost +10, unpaid upkeep +1; a siege won -6 (Toll of the Dead -12), a commission -3,
a tithe at the Old Shrine (5% of held gold, once a day) -5; each dawn a point toward 40. Bands (`DREAD_BANDS`): Calm
(0-19: prices -10%, pedlars twice as common, sieges every 9-12 days and 10% weaker, weekly mourners bring a body to the
Embalmery), Uneasy (20-49: as before), Afraid (50-79: prices +10%, sieges every 6-9 days, 10% stronger, pay +15%, a
weekly tribute), Terror (80+: prices +25%, no black market, sieges every 5-7 days, 15% stronger, the Captain brings two
elites, pay +30%, the Plunder order). **Upkeep**: each building level past 2 costs 15 gold x (deepest gate + 1) at dawn;
one that cannot be paid loses its top level (and a level-5 pick) until a dawn pays it.

**A gate run** (`game_runs.gd`: `startRun`, `spawnRoom`, `roomWon`, `descend`). Four rooms; the last holds the boss.
Room 1 has 2 foes, room 2 has 3, later rooms 3-4; the boss brings 2-3 adds. Foe level is the gate's `RK.lv` plus half
the room index (+2 for the boss). At most one mender per room. After each room: XP is banked, loot lands in the bag,
gold and trophies bank, minions get half the room's XP, downed minions shatter or bind back, then the raise screen
(bodies), maybe an event (30%), and the doors, all on one page with the numbers of each choice in view ([R118](../rounds/R118-simple-pages.md)). Between rooms you heal 15% HP, 25% mana, minions 20%.

**Doors** (`game_gate_rules.gd`: `DOORS`, `rollDoors`, `preRooms`). After each non-boss room you pick from the ordinary
passage plus one or two of: a bloodied arch (foes +25%, gear x2, gold +50%), a quiet ossuary (rest 40%), a sealed vault
(gold and gear). The room behind a fight door is pre-rolled, and the Ledger shows as much of it as your bestiary
knowledge allows (`doorSight`, `doorBoss`).

**Events between rooms** (`EVENTS`, `resolveEvent`): blood shrine (pay 20% HP, +15% damage this gate), pedlar (a potion
at half price), sealed coffer (60% gold and gear, 40% needle trap), wounded straggler (free raise at +25%, or bonus XP),
and faith shrines (one per god: Morrow's, Vesh's, Ulm's, the Choir's and the Profane's defiled altar, plus a shrine to a god not your own that offers conversion). **Event chains** (`CHAIN_EV`): three
first meetings (wounded priest, sealed reliquary, deserter) whose choice decides a follow-up two days later.

**Defeat** (`defeat`, `retryRoom`). Falling loses that room's spoils and 15% of a level's XP; downed minions get up at
40%. The defeat recap names the blow that felled you and the answers you had and did not use. **Instant Retry** replays
the room from its start (not for sieges, Trials or a rival room). Fleeing keeps earlier rooms' loot.

**Farming falloff** (`farmK`): on Normal, kill XP, kill gold and the clear bonus fall from full at 8 levels past a gate's
`SAFE` level to half at 20 past. Hard and up, cursed gates, first clears, drops and every other mode pay in full.
