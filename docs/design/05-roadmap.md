# 5. Roadmap

What to build next, in priority order, and the record of what has shipped. Each round is a substantial feature or
rework; small fixes ride along inside one. A round names the gaps it closes (G-numbers in
[03-connections.md](03-connections.md)) and the balance problems it addresses (B-numbers in
[04-balance.md](04-balance.md)). The full text of every round from R0 to R99, with its "done when" line, is in
[history/roadmap-r0-r99.md](history/roadmap-r0-r99.md); the design spec of R1-R46 is in [rounds/](rounds/).

## Where the game is (2026-12-17)

Every system in [systems/](systems/) is built and connected (phases 1-6). The game is a Godot game written entirely in
GDScript (phase 7), its busy screens are drawn by Godot from the rules' data (phase 8), the fights, places and HUD have
had a look-and-feel pass (R66-R99), and the art moved to darkened CC0 packs (A1-A5, A3b, Q1, A6). R102 re-measured the
full bot in Godot and closed B9-B13 by tying the Inquisition, expeditions, the Tower, the story and the abbey together.
R104 faded the Tower's floor XP below the hero's level, which brought the rival (B15), the Tower's XP (B16) and the
late purse back into their bands, and measured the market bot in Godot. R105 made the first hour teach the game: a
welcome, one guide card at a time pointing at the button it means, and the R18 tips back on screen. R106 balanced New
Game+ from NG+1 to NG+5: sieges and the rival no longer take the cycle's foe growth, and the Rat Warren starts a cycle
without a wall. R107 made the New Game+ rival 20% lighter, which brought it into its band. R108 made the rules faster with the same results. Two connection gaps are open (G10 partly,
G50); the per-system "off" matrix still carries R41's JavaScript numbers.

## Next

Pick from the top unless something hurts more right now. None of these adds a new system: Mehmet froze new systems on
2026-12-03 (the parking lot below needs his go).

| # | Round | Why | Closes | Size |
|---|---|---|---|---|
| N1 | **Mehmet's art verdict.** Ask him to play after Q1 and name what still looks wrong; plan the art round from that (KayKit's chibi proportions, the Ultimate Monsters pack, rooms that changed little). | The overhaul started from "looks ugly" and has had no answer since A1 | | L |
| N2 | **Re-measure the per-system matrix in Godot** (`bots_par.py`, both seeds, each `"off"` switch; ~16 hours on 4 cores, so a few switches a round). The market bot was re-measured in R104. | 4.2's "each system off" table is still R41's JavaScript numbers | | M |
| N3 | **A human playtest.** Mehmet plays a few days with the play log on; replay it with the bot (`{"log":...}`) and fill the play-log row. | Every number so far is a bot's | G50, B6 | M |
| N4 | **Plain GDScript, hottest systems first.** Rewrite the translated rules (combat blocks, the army, the save, the pages with the most cost) into typed GDScript without `J`, each checked by the tests, viewcheck and an identical fixed-seed bot run. | Speed (a press is ~150 ms) and code anyone can read | | XL, several PRs |
| N5 | **The last text screens.** The Heartforge's reforge swap and anything the click hunt still finds wide or broken. | Phase 8 left them on purpose | | S, ride along |

## Phases

| Phase | Rounds | PRs | The game after it |
|---|---|---|---|
| Before the roadmap | Soul Tether, one soul per boss, Awakening, Command (R0) | #1-#5 | the hero draws on the army; the first retunes |
| **1. Fights worth reading** | R1, R2 | #9-#12 | every foe and boss has a kit and a damage type; rooms last a few actions |
| **2. A game with an end** | R3, R4, R5 | #13-#18 | the book ends with a choice; late gold buys things; the town grows and fears you |
| **3. Systems that talk** | R6-R12 | #19-#31 | raids, the rival, faith, the Rift, NG+, hero builds and army roles each tie into three or more systems |
| **4. A finished game** | R13-R18 | #32-#43 | content depth, modes, collection, music and art, a UX pass |
| **5. New systems** | R19-R30 | #44-#62 | the valley map, villages, corruption, the workshop, bloodlines, apprentices, seasons, spirits, the Pit, scars, the crypt, research |
| Balance pass | R31 | #63 | every band in 04-balance met |
| **6. Connect and polish** | R32-R46 (R41 the second balance pass) | #70-#87 | one dawn and one board, currencies that travel, the spokes wired together, one story per minion, seasons, gods and marks everywhere |
| Bug hunt and lean tests | | #65, #66, #88, #90 | army cap 10; Turkish complete; 785 tests in 27 files |
| Bug hunt with bot playthroughs | | #199 | rules fuzz (dev/fuzz.gd) on bot saves and NG+; 10 fixes, mostly saves that changed on load |
| Godot client | | #91-#103 | the game playable in Godot over the JavaScript rules |
| **7. The Godot game** | R47-R54 | #104-#113 | the rules, data, pages, tests and bots in GDScript, checked identical, then JavaScript removed (R53) and the hottest paths made native |
| **8. Native screens** | R55-R64 | #114-#139 | the busy pages drawn by Godot from rules data; a click hunt in CI |
| **9. Look and feel** | R65-R99 | #140-#175 | faster presses; fights that land and read at a glance; HUD, rail, title screen, Options; every gate its own room, a living town and valley; weather, ambience, the boss's entrance, the formation board |
| **10. Art and sound overhaul** | A1-A5, A3b, Q1, A6 | #176-#182, #184 | darkened CC0 KayKit and Quaternius bodies, props, buildings and nature; drawn plates for every panel ([08-art.md](08-art.md)) |
| GDD rewrite | | #183 | this folder reorganised: one file per system, open items separated from history |
| Speed and start-up | R100 | #185-#187 | batched scenery, the rules compiled behind the title with a progress bar, graphics presets for weak PCs, release builds no longer crash on quit |
| Fight feel and camera | R101 | #189, #190 | fights seen through a lens from the front (your side left, the foes right), sides in files instead of long lines, lit rings per side, blows with wind-up, knockback, hit pause, a trembling and kicking camera, readable numbers, camera moves on big moments; Screen shake and Hit pause options |
| Gameplay depth and balance | R102 | #193 | the Inquisition hears of the Throne, the phylactery and the rival and patrols the roads; honest expedition odds; pages every 2 levels so the abbey opens in a first game; B-gate tier advice; the full bot climbs the Tower weekly; B9-B13 closed |
| UI and readability | R103 | #196 | less to read, more to see: notices as one line each (all of it on hover), one-line "What next" cards, long page intros folded under How it works, a ? seal for the market's intro, supply effects in one line, the hero's gear as pictures, choice tiles that no longer spill their words (the name big, the mode and odds small), the title's keys as key caps, every tooltip wrapped and larger; two Turkish slips fixed ("rapor..", Dismiss read Gönder) |
| Rival and economy | R104 | #198 | the Tower's floor XP fades on foes below the hero's level (`twXpK`): rival 58% -> 69%, day-100 gold 8.7k -> 10.8k, level 57.5 -> 53.3; the market bot measured in Godot; a gold trace per game function for the bot (`LOTD_GSRC`); B15, B16 closed |
| Tutorial and the first hour | R105 | #200 | the tips reach the screen again (lost since the port), a welcome on a fresh game, one guide card at a time with a gold ring on the button it means, nine moment tips for the first fights (Soul Siphon's numbers, the signs, badly hurt, the boss is next...), the first steps as a card, "New" seals on opened systems, tips on/off and start again on Options; EN and TR ([spec](rounds/R105-tutorial-and-first-hour.md)) |
| New Game+ balance | R106 | #201 | sieges and the rival take no NG+ foe growth (`NGP_MATCH`), the Rat Warren 35% and the Sunken Crypt 70% (`NGP_GATE`), the advice moves less and reads the foe pacts, NG+ rewards +20%: NG+1-5 sieges 76/78/50/41/22% -> 84/86/79/82/76%, gates on the curve (89-90%), NG+5 Warren 79 -> 90% from a fresh start; the NG+ rival stays ~54% (B17) |
| The New Game+ rival | R107 | #203 | a New Game+ rival comes 20% lighter (`RIVAL_NGP`): NG+1-5 rival 57% -> 68% of ~117 duels, first game the same to the digit; a per-duel rival log for the bot (`LOTD_RLOG`); B17 closed, B18 (the rival in deep gates) opened |
| Rules speed | R108 | #204 | the same results, sooner: a stat's sum over titles, sets, faith, scars and the rest skips the sources that can never give that stat, set bonuses are remembered until the worn items change, scars are summed without building rows, the weather of the day is asked once, the hero-wide numbers every minion shares are worked out once per army sync; fights (bot games) ~30% faster, town presses ~13%, the tests 88 s -> 78 s; checked against the old code on four fixed-seed bot games and two fuzz runs (identical output); `--times` prints the worst frame after each step |
| Overall polish | R109 | #205 | a screen-by-screen pass at 1920x1080 and 1366x768 in English and Turkish: an inline chip laid out at no width showed only its first word ("3" for "3 unspent points"); the Victory and room banners drop below the guide card instead of over its buttons; the dawn's day plan sits in one row with its watch numbers and the week ahead is a strip of seven day tiles (both were unstyled); "What's due" lines at body size; story notices no longer purple; a dropdown is as wide as its choice on show; Turkish: no doubled full stops, "earned day" kept apart from a title's goal, the Pit bout line, the hero heading; the fight field framed clear of the hero plate; the valley map framed so no place hides under the panel; the title screen quits without leaking its ambience players |
| Animation pass | R110 | #211 | smoother fighters from the KayKit clips already in the game: blows matched to each weapon and timed to land with the hit, cross-fades everywhere, fight stances (shield up, two-hander ready, bow low), archers shoot instead of stepping in, fighters turn to their mark, a fallen skeleton gets up where it lies, the raised climb out of the ground, walks keep pace with the ground (no sliding feet); no rule changes (see 08-art A11) |
| Boss fight showcase | R111 | #212 | every boss gets a lair of its own: a ring of runes under it, two tall fires in its colour, a shaft of light and a set piece by gate (a bone heap crowned with skulls, a drowned iron gate, a forge-altar over an ember pit, a high altar under a red window, a grafting tree hung with cages, the throne with banners and coin, a well of ink); an entrance (the lair dark, the fires catch one by one, the ring wakes, the boss rises its gate's way, a title card with its name and epithet in EN/TR; a click skips it); a horn as it enters and a dark swell at its second phase, its track coming in under them; the second phase turns the room red, cracks the floor round it and sets it smouldering; when it falls the fires gutter and the ring goes dark; no rule changes (see 08-art A12) |
| Livelier town and valley | R112 | #214 | no new rules, only what the game already tracks made visible: your dead work the trade of the building they stand at, guard the gates and the wall, repair what burned and walk between places; buildings show their level, fire damage and unpaid upkeep, and rise when you upgrade them; the siege camps outside the gate it will come by; squads, nemeses, travellers and villages (open, shut, allied, gone) show on the valley; in the camp some of the dead keep watch, dig and spar |
| Gear that plays differently | R113 | #217 | every ordinary piece is one of seven kinds with a rule for the whole army, on its card (Blade, Staff, Plate, Robe, Talisman, Rosary, Token), some growing with a stat; the third piece of a gate set adds a rule; six passives and seven uniques nobody would choose reach the army; foes keep pace by gate; a probe that measures what each choice is worth (`worth_par.py`) ([spec](rounds/R113-gear-that-plays-differently.md)) |
| Polish and bug hunt 5 | fixes | #218 | every screen and fight looked over in both languages after R111-R113, 14,000 random presses and real-click runs: rats move their legs, bite and fall (their skin had come loose from its bones), a dead beast lies down on the raise screen; the valley map's watch counters show their numbers; the status rail no longer hides under the hero's plate; the title fits at 130% interface size; max HP is right the moment a save loads; long numbers are grouped (11,397); doubled headings and broken lines gone; Turkish: tabs with a count, set rules, memorial steps, stat tips |
| Balance the build paths | R114 | #PRNUM | Bone, Frost and Rot reach the army as Blood does; unique weapons keep their kind's rule and the Strike ones hit through the army; the Bone Altar's late price softens and is halved for a minion far under you; sieges a touch harder; the probe reads "how much tougher foes" ([spec](rounds/R114-balance-the-build-paths.md)) |
| The fight screen, rebuilt | R115 | #219 | after Mehmet named menus and text as the weakest part: the fight fills the window. The top band, hero plate, log and rows of named buttons are gone from it; in their place room pips, three corner signs, two bars and one row of picture tiles, with the elders' powers and the orders folded into trays and the log behind L. The fighters say more themselves: a foe's coming damage beside its sign, the total coming at each of yours, the target's name and HP, gold seals on the dead whose power is ready (click them); no rule changes ([16-presentation.md](systems/16-presentation.md)) |
| Richer low-poly scenes | A9 | this PR | Kenney's Graveyard Kit and more Halloween Bits in the darkened look: mausoleums, graves, lamp posts, stone walls, cobbles and clutter in the yard, town, rooms and valley; bats and rats; colder, lower light and ground fog ([08-art.md](08-art.md)) |
| Tutorial bug hunt | fixes | #213 | the guide's ring no longer stays behind and its card leaves the title; town changes are saved as they are made; the keys the tips name work and Flee has none; the first steps' Later, count, last two steps and pointers |

## Ride-alongs

Every round, whatever it is:

- Every new string gets a Turkish line (`godot/data/tr.json`), every new system a Codex page and a tip.
- Every new screen or place gets a screenshot in English and Turkish, and the click hunt passes on it.
- The docs a round touched are updated in the same PR (see [README.md](README.md)).

## Parking lot

**Frozen** (Mehmet, 2026-12-03: no new systems for a while). Kept for later; don't start one without asking him.

Ideas worth keeping that are not yet a round:

- **Minion voices**: short lines from evolved minions at key moments (R17 can carry them).
- **Infernal contracts**: the Tower's devils offer a contract per 10 floors: a strong boon for a debt paid later (a minion,
  a building's level, a day lost); unpaid debts send a collector. Ties the Tower, the town and the phylactery (R21).
- **Plague season**: a valley-wide plague that spreads between gates and villages over days; minions with rot traits
  resist; villages lose people (bodies), dread rises. Ties seasons (R25), villages (R20), Ulm (R8).
- **Bone steeds**: a mount raised from beast bodies (R19's wolf den) that cuts travel steps and joins the hero in the back
  row with one action of its own. Ties the map, raising, the hero.
- **Minion morale**: a mood per minion moved by bonds, losses, rest and victories, nudging its attack ±10%. Ties bonds,
  the Memorial, the Pit (R27).
- **The Ledger's own pages**: the player writes short names into blank pages (a minion, a foe, a place) for small
  permanent effects; a page can be torn out to undo. Ties the Memorial, R3's inscriptions, the rival's torn pages.
- **Wandering dead**: unbound undead roam the map at night; bind them with Soul Essence (R26) instead of raising. Ties the
  map, spirits, raising.
- **Rift cartography**: map the Rift's folds as depths are reached; a mapped depth can be skipped or revisited for its
  guardian. Ties the Rift (R9), research (R30).
- **Heraldry**: design the necropolis banner (shapes and colors from the palette); villages and the rival react to it.
  Ties collection (R16), villages (R20).

## Not doing

- Publishing, hosting or deploying the game, or uploading a build (only if Mehmet asks).
- Online features, accounts, servers, leaderboards that need a server.
- Monetization of any kind.
- Real-time combat.
- Art or audio from anywhere but our own code and CC0 packs; recreating any existing game's content, characters or look.
