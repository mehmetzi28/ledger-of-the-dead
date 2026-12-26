# Climbs and modes

**The Hell Tower** (`TW`). 100 floors, one fight each, a warden every 10th floor with a unique, checkpoints every 10;
endless "abyssal" floors past 100 pay gold and a legendary. Foes grow every floor (faster past 60). A Tower foe's XP is
multiplied by 1 + floor/12, but that floor bonus fades on foes below the hero's level (`twXpK`: down to `TW_XP_MIN`
25% at `TW_XP_FADE` 10 levels over, R104), so the Tower is the fastest XP only while you climb at your level. Bot curve: floor ~43
on day 35, ~68 on day 60, ~78 on day 100 (market); ~88 (full).

**The Rift** (`RIFT_*`). From level 40 after the Throne. Depth n: five rooms of a random gate's dead at the Throne's
strength, at your level + n/3, x(1 + 0.55(n-1)). A new deepest depth leaves a legendary. Bot: depth ~16 (market), ~19
(full). **Sigils and guardians** (`game_rift.gd`, R9 PR A): before a dive pick up to three of ten sigils (SIGILS: Iron Sky,
Hungry Dark, Many Hands, Mirror, Short Breath, Old Wounds, Named, Loud Grave, Typed Dark, Thin Veil), each a harder rule
and +10-30% to the dive's reward multiplier (riftRew: gold, XP, drops, the clear's XP); three open at depth 5, one more
per 5 depths, or for Rift Shards (10, 20, ...). Every fifth depth ends in a guardian (GUARDIANS, in turn: the Folded Knight,
Mother of Gates, the Echo, Brass Saint, the Tear Itself, the Counting Dead), a boss kit of two moves, a second phase and
sometimes a hazard; it leaves no body. Rift Shards (`S.rift.shards`): 1 + depth/10 per guardian, 1 per sigil on a cleared
dive. **Riftborn gear** (R9 PR B, `it.rb={p,d,a}`): from depth 10 a room leaves one 5% of the time (x the reward
multiplier), a guardian always; a legendary Throne-set piece with one rift power that grows with its depth d (RB_POW:
Descent, First Light, Bulwark of the Deep, Deep Lungs, Riftwalker, Deep Ward), full in the Rift and 30% elsewhere; the
drop is rolled from a hash (no Math.random). Attunement: +5 depth for 5, 10, 15... shards, up to 100. 40 shards buy a
secret master's heart. **The weekly dive** (`S.rift.wk`): once a day, rooms seeded by the week, three fixed sigils, one
room a depth from depth 1 with a guardian every fifth, no Retry, events or doors; a shard per 5 depths; a new weekly best
from depth 10 leaves a Riftborn piece. **Rift events** (EVENTS with `rift:true`, half the events of a dive): a fold (+2
depths), one of yours from the Memorial (a free body that keeps its name, or let it go), a fragment of the other half
(four pages, `S.rift.fr`), a tear-shrine (-10% max HP, +20% rewards). Never in the gates.

**Weekly Trials** (`TRIAL_*`, `game_rival_trials.gd`). After the Throne: each week a seeded cleared gate on a fixed tier
with one or two curses, the same rooms for every attempt, once a day, no doors, raising or loot. Foes fight at the
Throne's strength. Score = turns + 5 per minion downed; the first completion pays a clear's gold and dust, a score at or
under par 8 pays 1-3 of that boss's hearts once a week.

**Modes** (R15, `godot/game/game_modes.gd`). At New game: Normal, Ironman (`S.iron`: no Retry or save slots; a fall costs the
run's banked gold, trophies and gear and shatters one fallen minion; three Iron titles), or custom difficulty (`S.custom`:
foe HP, foe attack, raise, gold, siege frequency in 10% steps; Story and Hardened presets). Easing anything makes the save
Custom: no titles.

**Challenge codes and the play log** (R15 PR B, `godot/game/game_playlog.gd`). A challenge code (`seed-rules` in base 36 with
a check letter; rules are Ironman and the custom settings) starts a game in a shared valley: the dawn, the day's curse, the
market stock, Tower floors, the night in each gate, and the rooms, doors and events of each gate draw from their own seeded streams keyed by day,
gate, room and door (`chSeeded`), so nothing the player does elsewhere shifts them; each part of the dawn has a stream of its own (`dawnSys`). Fights are not seeded. `S.code = {c, s}`;
the game keeps a list of challenges played (`lotd-codes`). The play log (`lotd-log`, opt-in, never in the save, ~2 MB
cap) records runs, rooms, doors, events, orders, skills, the fatal blow (whether its intent showed, HP before), town spending
and time per tab, and apart from the runs one record for each night (`plogNight`: gate, who went, fights, how it ended, what came home); a player's first new game asks once whether to keep it. The Ledger's How I play page reads it and Records exports it as JSON for the bot replay. The replay reads only the runs; *How I play* also counts the nights and how they ended.

**Collection** (R16, `godot/game/game_collection.gd`). Every title has one of ten families (Gates, Army, Raising, Hero, Tower and
Rift, Town, Faith, Rival and sieges, Story, Secrets). Up to three earned titles are inscribed (`S.insc`; slots at 40, 80
and 120 titles), one a family, each giving its family's ~1% perk. Six milestones (`S.coll`: Bestiary Ledgered, Uniques
found, Sets completed, Trophy kinds, Pages, Memorial) pay at three steps; the middle step eases a rule (door sight, Awakening
-10%, a bag row, a free weekly brew, early title hints, headstones -10%). Hidden titles show a masked hint from 100 titles.
The Titles tab is now Collection. **Cosmetics** (PR B, `S.cos`): 27 looks (robes, staff heads, army banners, night
backdrops per gate, Ledger covers) owned through families, milestone steps and five titles; only worn looks are saved.
On screen: robe and staff on the hero (`inside.hero_gear`); a night backdrop puts its gate's rooms, the boss's too, under the
moon (`run.night`, `arena.set_theme`); the banner stands behind your side in every fight (`arena._sync_banner`); the cover
colours the frame of the Ledger's pages (`main._ledger_cover`; both from `state.looks`).
A finished family sets a seal on the hero card.

**New Game+** (`startNGP`). After the Throne: start again at level 1 keeping titles, bestiary, tips, lifetime counts,
story, records, pages, Rift best, Memorial, rival name and record, and one unique (with its Awakening ranks). Foes +15%
per cycle (the **ascension level**, R10), rewards +20% (R106; it was 25%). The growth lies lighter where no level can be
gained first and on fights built from the hero's own level (R106, `NGP_GATE` and `NGP_MATCH` in `game_data.gd`): the
Rat Warren takes 35% of it and the Sunken Crypt 70%, so the Warren's advice stays at level 1-2 when a cycle starts at
level 1; sieges and the rival take none, so their New Game+ edge is the ascension rules'. The gate advice moves by 35% of
the growth's level-equivalent (`REC_NGP`, was 50%), and the rival and secret masters grow past that moved advice, not the
base safe level (`sbFloor`). The New Game+ notice, the Ledger's *New game* page (`L_ScreensLedger.cycle_html`: New Game+ with its choices, and a new game with a mode or a code; C6) and the Codex name the shares. Each cycle start offers three **ascension rules** (15 in `ASC_RULES`,
`godot/game/game_asc.gd`: Two Faces, Elite Doors, Crowded Gates, Cold Town, Black Omens, Kits Plus and more); a chosen rule stays
for every later cycle and brings its own reward. Each cycle also **rewrites one gate** (a Ledger-form boss with a borrowed
move, two Ink-Wet kinds) and lets one more thing **cross** besides the unique (a trait, a building at level 2, a Riftborn
or heartforged piece). Close the book: no rule, no rewrite, two carries; Keep writing: two rules from four. Up to 3 of 7 **pacts** (`PACTS`) make the cycle harder for more XP, gold and drops, and each adds a rule (stance foes brace at once, deeper crit
bleeds, menders cleanse, boss bodies cost a Soul, draughts at half, Dark Mending heals foes, expeditions a night longer).

**The deep places open outward** (R45, `game_deep.gd`, `S.dp`): a new weekly best in the Rift opens a fold door in one
cleared gate for 3 days (`S.dp.fold`); clearing that gate pays a shard and, from a week deep enough, a Riftborn piece. A
Rift depth past 20 cleared moves Saint Aldric's -3 and Greyhollow +3 (once a day), and each sigil that opens pays 3
research points. Tower floors 25, 50, 75 and 100 pay the costliest building's upkeep for a week; an apprentice's climb
counts a floor toward the abbey's deep key for every ten they climb (at most 10, `S.dp.cl`); from floor 75 Tower parts
sew at the Throne's tier. A Trial at par gives the nearest village +5 standing, makes expeditions to that gate 5% likelier
on every step for the week, and doubles an apprentice's study of the week's Trial kinds. In Vane Abbey the crossed-out
name goes into the Memorial as Unwritten (with a headstone) and its line gains a double ancestor; the Hunger beaten
gives every village +10 and the next siege a tier lower, once a cycle; the full Scribe's Regalia makes study pay +2.
