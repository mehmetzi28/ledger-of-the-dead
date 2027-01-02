# 5. Roadmap

What to build next, in priority order, and the record of what has shipped. Each round is a substantial feature or
rework; small fixes ride along inside one. A round names the gaps it closes (G-numbers in
[03-connections.md](03-connections.md)) and the balance problems it addresses (B-numbers in
[04-balance.md](04-balance.md)). The full text of every round from R0 to R99, with its "done when" line, is in
[history/roadmap-r0-r99.md](history/roadmap-r0-r99.md); the design spec of R1-R46 is in [rounds/](rounds/).

## Where the game is (2027-01-01)

Phase 11 and the deeper gates are done: nights at all seven gates, the story, the trailer, the first hours and the
credits. Every fight but the Bone Pit's goes turn by turn, and you command each fighter (R116).
Your dead are seen getting up, and show who they were (R117, version 2027.1.2).
The page after a won room, the siege night and the guide are read by their pictures (R118).
A day run, a held room and your god each bring something to the night (R119, version 2027.1.4).
The valley fades into mist, and each gate has a landmark that breaks when its keeper falls (R120, version 2027.1.5).
A first friend has played and sent five reports, all answered in #340. Never tried: a real weak PC, a real controller.

### The road here, up to 2026-12-22

Every system in [systems/](systems/) is built and connected (phases 1-6). The game is a Godot game written entirely in
GDScript (phase 7), its busy screens are drawn by Godot from the rules' data (phase 8), the fights, places and HUD have
had a look-and-feel pass (R66-R99), and the art moved to darkened CC0 packs (A1-A5, A3b, Q1, A6), which phase 11 now
replaces with our own models. R102 re-measured the
full bot in Godot and closed B9-B13 by tying the Inquisition, expeditions, the Tower, the story and the abbey together.
R104 faded the Tower's floor XP below the hero's level, which brought the rival (B15), the Tower's XP (B16) and the
late purse back into their bands, and measured the market bot in Godot. R105 made the first hour teach the game: a
welcome, one guide card at a time pointing at the button it means, and the R18 tips back on screen. R106 balanced New
Game+ from NG+1 to NG+5: sieges and the rival no longer take the cycle's foe growth, and the Rat Warren starts a cycle
without a wall. R107 made the New Game+ rival 20% lighter, which brought it into its band. R108 made the rules faster with the same results. Two connection gaps are open (G10 partly,
G50); the per-system "off" matrix still carries R41's JavaScript numbers.

## Done: phase 11, the game we have, made well

Mehmet, 2026-12-22: every asset in the game is remade by us in Blender with more detail; the rest of the roadmap is
polish, quality of life, bug hunts and work like that. **Nothing here adds a feature, a system or content.** New ideas go
to the parking lot. Written after looking at all 32 town tabs, the dawn, the raise screen, the title and the rooms of
gates E to S on the day-101 save (some also on day 26), so each "what is wrong" below was seen on screen unless it says
otherwise.

### How to run it

Three lanes run side by side, **one round per lane at a time**, because rounds in the same lane share files:

| Lane | Works in | Never touches |
|---|---|---|
| **A. Art** | `godot/dev/blender/`, `godot/art/`, `kaykit.gd`, `model.gd`, `figure.gd`, `arena.gd`, `world.gd`, `dress.gd`, `folk.gd`, `vfx.gd` | the pages and rules in `godot/game/` |
| **B. Screens and comfort** | `godot/game/ui_*.gd`, `game/screens.gd`, `scripts/screens.gd`, `page.gd`, `hud.gd`, `main.gd` | the 3D scenes, rule numbers |
| **C. Health** | rules files, `godot/tests/`, `godot/dev/`, save code, 04-balance | layouts, models |

All lanes add to `tr.json` and this page, so merge `main` in just before opening a PR. Two rounds cross lanes and wait
for a gap: **O10** (pictures) needs lane B free, and **C1** (safe saves) went in before B1, because both touch `main.gd`.

**Order**

| Step | Lane A: art | Lane B: screens and comfort | Lane C: health |
|---|---|---|---|
| 1 | O1 graveyard (PR #220), O2 weapons | - | R114 build paths (running), C1 safe saves (done) |
| 2 | O3 town | B1 gates and valley (done), B2 town and market (done) | C2 balance leftovers (done) |
| 3 | O4 gate rooms, O5 nature | B3 army (done), B4 hero and gear (done) | C3 bug hunt 6 (done) |
| 4 | O6 bodies, O7 creatures and bosses | B5 Ledger and Codex (done), B6 town houses (done) | C4 speed check (done) |
| 5 | O8 clips, O9 effects | B7 fewer clicks (done), B8 one hand for text (done) | C5 plain GDScript (done) |
| 6 | O10 pictures, O11 packs out | (free for O10) | C6 last bug hunt, then C7 Mehmet plays |

After steps 2, 4 and 6, build a fresh Windows .exe on Mehmet's PC, so the new art is judged in play and its real frame
rate is measured. The cloud container only has a software renderer.

### Lane A: every asset remade

What is in the game now: 249 pack models (KayKit 130, Quaternius 83, Kenney 33, OpenGameArt 3), 5 files of KayKit
animation clips and 11 fight-effect sheets, plus creatures and portraits drawn by our own code. The recipe, budget and
state of each area are in [08-art.md](08-art.md). Budget: under 1,000 triangles for a piece that repeats, 5,000 for a building or a hero piece.

| # | Round | What gets remade | What is wrong today | Done when |
|---|---|---|---|---|
| **O1** | Graveyard | crypt, vault, graves, cross, obelisk, fence, gate, lamp posts, coffins, shrine | the yard's tombs were turned backwards | PR #220 |
| **O2** | Weapons and shields | the 23 pieces fighters carry, and the necromancer's skull staff | the packs' toy-thick shapes | each weapon class reads at fight distance. **Also in this round:** one trial body with less chibi proportions, shown to Mehmet beside today's, since body size decides how big weapons, doors and beds are |
| **O3** ✓ | Town | all buildings with their levels, burnt and unbuilt states, the wall and gate, siege camp, stalls and tools | red-roofed board-game houses, many alike; plain wall slabs | you can name a building without its label |
| **O4** ✓ | Gate rooms | floors, walls, pillars, windows, furniture, candles, banners and clutter for all seven gates, the Tower, the Rift and the boss lairs | the floor stops short of the walls and furniture stands in the empty blue beyond it (all six rooms looked at); the Warren's walls are smooth balls; the cathedral window is flat primary colours and its altar a red box | no gap or floating piece from the fight camera, and each gate is known at a glance |
| **O5** ✓ | Nature | trees, bushes, grass, mushrooms, rocks, the valley's landmarks and roads | the valley is a flat dark board where small trees read as specks | the map's places stand out without their names |
| **O6** ✓ | Bodies | your skeletons by role, the necromancer, every human foe. Skinned to the present bone names so today's clips still play | big round heads (the likeliest "toy" complaint); four roles look nearly alike from above | roles are told apart by outline alone; all clips pass `dev/animsheet.gd` |
| **O7** ✓ | Creatures and bosses | wolf, rat, bug, golem, devils, orc, ghosts, bat, slime, fly, the crystals, beasts and insects built in code, and a body of its own for each boss | bosses are mostly a bigger foe with a crown; five sources, five styles | every boss is recognised without its name |
| **O8** ✓ | Our own clips | idle, walk, blows by weapon, cast, shoot, hit, fall, rise; one set per creature skeleton | the last thing on the shared KayKit rig | no KayKit clip is loaded; blows still land on the hit |
| **O9** ✓ | Fight effects | the 11 effect sheets (blood, fire ring, smoke, hits, wisps...), rendered in Blender | cartoon bursts from a pack | same names, so `vfx.gd` is unchanged |
| **O10** ✓ | Portraits and item pictures | the faces on cards, item and building pictures, rendered from the new models | flat drawn icons beside 3D bodies that will no longer match them | the face on a card is the body on the field. A choice of ours: they are our own drawings already, but would clash |
| **O11** ✓ | Packs out | delete `kaykit`, `quaternius`, `kenney`, `oga` and `vfx` from `godot/art`, their import scripts and licences | 54 MB of files | no pack file is loaded; draw calls on High within 10% of today (town 1,099, camp 1,765) |

Hardest: O6, O7 and O8. Each creature has its own skeleton and clips, so each needs its own work; split O7 by creature family into
several PRs. Every art round posts before and after pictures from the game's own camera.

Outside the redo: music, sounds and the two fonts, which Blender can't make. They stay unless Mehmet says otherwise.

### Lane B: screens and quality of life

Mehmet named "Menus and text" the weakest part and chose to **redesign the layouts**, not trim them. The fight screen
(R115) set the pattern: pictures with keys, words on hover, rare things folded into a tray, facts shown on the thing itself. No rule changes.
Since 2027-01-01: a number that drives a choice stays in view, never only on hover ([16](systems/16-presentation.md), "Few words, but the numbers stay").

| # | Round | What is wrong today | What it should be |
|---|---|---|---|
| **B1** | **Gates and valley** (gates, map, war table, Tower, Rift, Trials) | the page you use most hides the gates: on day 101 the first gate card starts at the bottom edge, under the army strip, omens and run prep; each card then takes half a screen, with Enter and Sweep stacked. The war table lists the same gates twice (normal, hard) | all gates in view at once; pick one, and its difficulty, prep and Enter sit in one place |
| **B2** | **Town and market** | the town page opens on a siege roster, the buildings are below it; the seven sub-tabs wrap to two rows; market wares are cut off at the first screen; the black market is an empty page while it is shut | buildings first, the siege as one strip that opens; goods as a shelf of pictures |
| **B3** | **Army** (army, charms, Flesh Pit, workshop, garden) | formation, command and the minion list are three stacked blocks; charms are a wall of text cards; Flesh Pit rows list up to six trait names | one board: click a minion and its card, charms and orders open beside it |
| **B4** | **Hero and gear** (skills, gear, Heartforge, brewing, scars, purse) | three empty loadouts push the bag off the first screen; skills show one and a half at a time; the purse is a page of tiny tags | a worn-gear figure with the bag beside it; skills as one tree of pictures |
| **B5** | **Ledger and Codex** | eight sub-tabs; Records and History overlap; the Memorial opens with six lines of rules; the Codex is a text index | fewer tabs, a searchable Codex with pictures, stones before rules |
| **B6** | **Town houses** (Pit, crypt, Library, Temple, dawn) | the Library offers about 20 job tiles in one grid; the Temple is a paragraph; the dawn's day plan falls below the fold | the choice first, the detail on hover |
| **B7** | **Fewer clicks** | the number keys that opened the five homes in the browser version do nothing in Godot; the last skills on a full fight bar have no key; the goal lines on the left are cut off ("A siege comes when this day ...") | keys for every home and sub-tab; a page reopens where you left it, checked on every tab; sensible defaults for repeated choices; a press count for a normal day, before and after, on a day-26 and a day-101 save |
| **B8** | **One hand for text** | small grey text on near-black under many names; three sizes of heading for the same thing | one type scale and a readable grey, checked at 1366x768 and at 130%, in English and Turkish; the last text screens (Heartforge's reforge swap); a read-through of every Turkish line |

### Lane C: health

| # | Round | Why | Done when |
|---|---|---|---|
| **C2** ✓ | **Balance leftovers** | after R114: evening gold from day 81 (8-10k, target 10-20k), the abbey opening in 7 of 8 games (target half), sieges held 91% (B19); the rival too easy in early gates and nearly unbeatable in the Hollow Cathedral (B18). Re-measure the "each system off" table a few switches at a time | B18 and B19 closed with 24 bots |
| **C3** | **Bug hunt 6** (done) | after the first screen and town rounds: rules fuzz on day 26, day 101 and New Game+, real clicks on every rebuilt page, every room and town state looked at in both languages | nothing open; each fix has a test |
| **C4** | **Speed check** (done) | new bodies are heavier. Measure on Mehmet's PC (165-390 fps before) and with Low and Medium; shorten the slowest first looks at big pages | no place slower than 10% under the old numbers; Low still runs on a weak laptop |
| **C5** | **Plain GDScript** (done) | the hottest translated rules rewritten as typed code, with identical bot output. Invisible to the player, so it only fills gaps | several small PRs |
| **C6** | **Last bug hunt** | a full pass after O11: whole games from day 1 with the guide on, New Game+, sieges, all bosses, old saves | a clean run of everything in CI and by hand |
| **C7** | **Mehmet plays** | no human has logged a game (G50, B6). A few days with the play log on; the bot replays it | his list of what still feels wrong becomes the next roadmap |

### If only three things get done next

**C1** (a lost save is the worst bug a game can have), **O2 with its trial body** (it settles the look of everything
after it) and **B1** (the page every run starts from).

## Done: deeper gates

Mehmet, 2026-12-23, asked for something bigger, with dungeons that matter as in Darkest Dungeon, and said yes to the
plan: one long night replaces the three daily runs, the lantern is the one resource, a hunter walks each gate, minions
have wishes, each gate keeps a secret, and the town shrinks to serve it. A trial night in the Sunken Crypt came first
([systems/18-one-night.md](systems/18-one-night.md)); Mehmet's four questions came back "all yes" the same day, so these
rounds follow (5 and 6 before 4, so that old saves end only once, when every gate has its night):

1. Trial night (#253). 2. The new day: nights replace the three daily runs, Crypt and Warren as full places (done: the
Warren in #254, nights in your own game after it; Hard and up, cursed gates, Ironman and the gates without a night are
still runs). 3. The gate
remembers: wings you hold, your fallen waiting below, safe doors, minions who earn names (done). 4. The town serves the night:
31 pages become 10, all merges and cuts in one go (old saves end here). 5. Barrow and Cathedral (done). 6. Orchard, Throne and
Abbey (done). 7. A soul: the rival's race (done), voices (done), endings (the music stays as it is). 8. Whole game check: bots balance it (done, 4.2 of [04-balance](04-balance.md)), a bug hunt and polish (#269, #270).
9. Ready to show, all kept private (done: weaker PCs, [07-godot](07-godot.md)).

## Now: Mehmet plays the turns, the risen dead, the simple pages, the fed nights and the valley (R116 to R120 are done)

Every fighter has its turn, in every fight but the Bone Pit's ([R116](rounds/R116-every-fighter-has-its-turn.md), #343), and raising is a scene of its own
([R117](rounds/R117-the-dead-rise.md), #344). R117 closed four things R116 had left: "Fight him" at night is a shorter fight in which he strikes more often ([04-balance](04-balance.md)), every boss
move has its Turkish name, what does not fit a full bag waits in town, and refusals answer at their button. Still open:

- **Late bosses** last 4.6 rounds from day 40 (goal 5 to 6): the last gates that are not outgrown are short, and one number for every gate cannot fix them.
- **"Fight him"**: make him harder again for levels 20 to 49 once people have played; they win 20 to 23 points more than before, on purpose. First
  place to do it: `NEVER_GATE` ([04-balance](04-balance.md)).
- **For the Balance Designer**: Avenger says it hits back 30%, but the return is taken from the blow before armour and Taunt reduce it (a log: hits
  for 34,179, avenges 22,786). Older than R117.
- **By hand and by ear**: a real controller, and the sounds of the moves and of a raising.
- **Look at these after people have played** ([R119](rounds/R119-days-feed-nights.md), [04-balance](04-balance.md)): the Crypt by night is won 8.8 points more often than without the day's gifts
  and the lantern ends at 14.7, both a little over their limit; the Profane is the best god by far; Morrow, the Choir, the shriving candle, the graft, the writ and
  the ink hardly change a night for the bot.
- **Nights cost people more than they did**: until R119 whoever was burnt or lost at night came home on the screen, and mending healed nobody. The bots always counted both,
  so the targets hold for them; watch how it feels to people.
- **Campaigns with R119's last rules** (the rats without a head start and only when he is out, the Profane once a night, Vesh never cut short) are not measured.
- **Place names on Low are hard to read** on the valley map: they are drawn in the 3D picture, which Low draws at 67%. Draw them on the screen instead, which also changes how a name is clicked.
  First item of the next UI round.
- **The valley's speed**: one run before R120 gave about 104 frames a second on High where C4 had 277 ([07-godot](07-godot.md)). R120 itself cost 2 to 3% a frame, measured while
  another game ran, so its limit of 5% is not proven. Measure the old and the new build in turn on a quiet PC, then look for the reason.
- **Show the seven landmarks without names** to somebody who has never seen them: can they tell the gates apart, and which keepers have fallen?
- **Your party on the valley map**: at Vane Abbey it stands off the road beside a bush, and at the end of every walk it turns round in one frame (`world.gd` `_walk` sets `rotation.y`; older than R120).
- **The goal "wear the better gear in your bag"** (`betterGear()` in `ui_panels.gd`) goes by tier alone, so it can recommend a piece with worse numbers. `swap` now knows the real difference.
- **Some pictures stand for several things**: the skull (boss, memorial, sell, a raid or a defeat), the shield (gear page, workshop, Guard, a sigil, armor), the eye (Hexer, Intelligence, omens), the ward (Bone Ward,
  charms page, a trial's rule), the flame (Will, a great blow, a burning building) and the souls (garden, a sigil, corruption news). Their words now tell them apart; the pictures do not.
- **For the Art Director**: the spirit of *Release its spirit* (`arena._ghost_up`) is a plain flat ball up close.
- **A small one, to ride along with the next round** (found in R118's test): the rare audio crash (`Sound.loud`) has a smaller exposure left: the 3D voices (the hunter's keys, the rival's noise), whose loudness the engine gives itself.

**Open, for Mehmet**: does a day run go from four rooms to three for the same pay? May the old fights go for good? Do you
command each fighter in the Bone Pit too, as a later round?

## Proposed after it (not decided)

From the ideas of all the roles (2026-12-26). Round 1, *Ready for friends*, is done (#339), and so are round 2, *The dead rise* (R117), round 3, *Simple pages* ([R118](rounds/R118-simple-pages.md)), round 4, *Days feed nights* ([R119](rounds/R119-days-feed-nights.md)), and round 5, *The valley* ([R120](rounds/R120-the-valley.md)). What Mehmet and friends find
in play comes first.

No further round is proposed yet. The next one comes from their reports, the open list above and the ideas below.

## Ideas from all 18 roles (2026-12-26)

Added at Mehmet's word, 2026-12-31. Three from each role, best first; S small, M medium, L large. An idea that
is not marked done has no round yet. Nothing here is decided until its
round is. What most roles agreed on: nights and bosses are the best of the game, your own army and the pages between
fights the weakest.

| Role | First | Second | Third |
|---|---|---|---|
| Game Designer | old companions do more at night: evolving deepens a night gift (M) | a wish belongs to one minion, lasts, and leaves a mark when kept (M) | daytime buttons show what they bring tonight: **done** (R119) |
| Level Designer | a night fight stays in the room you stand in, by lantern light (L) | one room per gate that breaks the form, played by clicking things in it (M) | each gate has its own landmark, changed once its keeper falls: **done** (R120) |
| Balance Designer | each gate's day run brings its own night supply: **done** (R119) | a held room helps your next night there: **done** (R119) | stopping a great blow earns a better body to raise (S); would also make choosing well count for more in R116 |
| Dialogue Writer | Linnet comes home: each memory leaves one more trace of her in town (M) | the last word of a night fits that night (S) | one rule for keepers' names in Turkish (S); Mehmet's rule: title names stay English |
| Animator | the dead claw, gather their bones and stand: **done** (R117) | heavy blows look heavy (M) | each gate boss gets its own stance and great move (L) |
| Sound Designer | nights get their own sound: silence is **done** (#339), a swell is open (M) | the music dips under victory and defeat (S) | every gate keeps its own air in fights (S) |
| Art Director | light the fighters, not the floor; try the Cathedral first (M) | a lower, closer fight camera, two angles for Mehmet to choose from (M) | a valley that looks like a cursed land, not a board (L); the mist and the landmarks are **done** (R120) |
| Integrator | "Report a problem" in Options: **done** (#339) | a version on the title: **done** (#339); one command that builds (S) | ask once whether to keep a play log: **done** (#339) |
| Technical Artist | contact shadows on Low (S-M) | set the graphics at first start (M) | rest the 3D behind pages (M) |
| UI/UX Designer | walk the town, not the tabs: click the Forge and its page opens (L) | a fight told by signs (M); foes' names are gone from it: **done** (#339) | guide cards become pictures: **done** (R118) |
| Originality Reviewer | the Ledger as a real book, starting with the Memorial (L) | our own words for the necromancer's skills (S) | truth can beat Tower wardens too (M) |
| 3D Modeller | your dead keep a sign of who they were: **done** (R117) | a mender who is not the hexer: **done** (R117) | worn armour and relics show (M-L) |
| QA Lead | after a won room, the way on and the bodies come first: **done** (R118) | the siege page becomes a picture of your walls: **done** (R118) | an automatic check for things left behind between scenes (S) |
| VFX Artist | raising the dead in a night becomes a moment: **done** (R117) | every spell looks like itself (M) | five ultimates, five spectacles (M) |
| Coder | closing the game keeps your day run (L) | a "something went wrong" button: **done** (#339) | your god goes down with you: faith gives one thing for a night: **done** (R119) |
| SFX Designer | every blow is heard when it lands (M); made for fights of turns, merges with R116 | your own dead are heard walking behind you at night (S-M) | a rare find has its own sound (S) |
| Character Designer | your dead show who they were and how far they have come: **done** (R117) | the hero is the ferryman, not a stock lich (M) | mender and hexer get separate bodies: **done** (R117) |
| Vault Keeper | the game remembers your nights in the play log: **done** (#339) | the valley's sky changes tonight by one small rule (M) | an ordinary run supplies the night: **done** (R119) |

## Phases

Phase 11 rounds join this table as they merge.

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
| Balance the build paths | R114 | #230 | Bone, Frost and Rot reach the army as Blood does; unique weapons keep their kind's rule and the Strike ones hit through the army; the Bone Altar costs half for a minion far under you; sieges a touch harder; the probe reads "how much tougher foes" ([spec](rounds/R114-balance-the-build-paths.md)) |
| The fight screen, rebuilt | R115 | #219 | after Mehmet named menus and text as the weakest part: the fight fills the window. The top band, hero plate, log and rows of named buttons are gone from it; in their place room pips, three corner signs, two bars and one row of picture tiles, with the elders' powers and the orders folded into trays and the log behind L. The fighters say more themselves: a foe's coming damage beside its sign, the total coming at each of yours, the target's name and HP, gold seals on the dead whose power is ready (click them); no rule changes ([16-presentation.md](systems/16-presentation.md)) |
| Richer low-poly scenes | A9 | this PR | Kenney's Graveyard Kit and more Halloween Bits in the darkened look: mausoleums, graves, lamp posts, stone walls, cobbles and clutter in the yard, town, rooms and valley; bats and rats; colder, lower light and ground fog ([08-art.md](08-art.md)) |
| Tutorial bug hunt | fixes | #213 | the guide's ring no longer stays behind and its card leaves the title; town changes are saved as they are made; the keys the tips name work and Flee has none; the first steps' Later, count, last two steps and pointers |
| Safe saves | C1 | #223 | killing the game while it saved left an empty save file (18 of 20 tries). Every save is now written beside the old one, read back and swapped in; the save before it and the first save of each of the last three days stay on disk; a damaged save opens the newest good one and says so; a game replaced by another is put aside and listed under *Bring a save*; a save that cannot be written says so |
| Gates and valley pages | B1 | #225 | every gate in one row of doorways, the picked one open below with its difficulties, prep and Enter; the same panel on the valley map, whose places are now signs by kind; the war table is one order card and lists a gate once; Rift, Tower and Trials start with the way in, rules folded; no rule changes |
| Town and market pages | B2 | #228 | the town opens on its buildings, a picture each with level and what waits there, the picked one's card below; the siege is one strip that opens on the waves, roads and works; the market's wares, gear, trophies, spirits and altar are shelves of pictures with one card open; the shut black market shows its trades behind bars and the days left; tabs that do not fit stand up in one row; no rule changes |
| Army pages | B3 | #232 | the army is one board: two rows and the Reserve as faces with rank, level, role and health, dragged from row to row, and the picked minion's card beside them with its body turning, its orders as signs, the choices that wait, traits, charm and gear; the Flesh Pit is two places and what climbs out between them; charms, the workshop's parts and the garden's plots are pictures with one card open; the Pit, Crypt and charm pages that were also repeated under the army are gone from it; no rule changes |
| Balance leftovers | C2 | #243 | the rival is as strong in every gate it waits in and grows with your army, so it is no longer a wall early and a walkover late; sieges keep growing once you out-level the last gate; the abbey opens at Tower floor 86, in 9 of 24 games instead of 18 of 20; late gold back in its band; a probe that measures the rival and sieges from bot saves in two minutes (`duels_par.py`); B18 and B19 closed |
| Hero and gear pages | B4 | #234 | the skills are one tree of pictures, a column a path from the first skill to its two capstones, with the signature and ultimates under them and the picked one's card beside; you stand turning with your three pieces round you, the bag beside you as pictures, sorted and filtered by signs, and one card for everything a piece can have done to it; a piece is dragged on and off; loadouts are three banners; the Heartforge shows the heart, the place and the sockets on one card; recipes are vessels, scars one line each, the purse a tile a coin; no rule changes |
| Ledger and Codex pages | B5 | #237 | the Ledger has six tabs instead of eight: runs, deaths and the play log are views of the Records, How to play is a page of the Codex; the Memorial opens on its stones, titles are families of medals, the Bestiary is a row of gates over the creatures' faces with one card, the Codex is shelves of signs with a search that lists the cards a word is on; typing in a page's text field reaches the rules again; no rule changes |
| Town house pages | B6 | #238 | the Pit is a ring: your fighters, theirs, the order and the bet, the ladder of thirty as five shields; its shop is the beaten champions by face. The crypt is a plan of rooms with who stands in each and what is set, the picked room or the bare rock open under it. The Library asks where an apprentice goes first: the gates as two rows of letters with the chance in each, seven signs for the posts, and research as four small trees with one card. The Temple is a row of altars, or your own god with its boons as a ladder. The dawn fits one view, its plan on top: pictures drop into three watches, and every report opens its page; no rule changes |
| One hand for text | B8 | #246 | fifteen sizes of text are six (13 to 28), and the small grey is a readable 7 : 1; on the day-101 save 661 texts were too small, too faint or cut off at 1366x768, and 624 in Turkish at 130%: now none, held by a check in CI (`dev/textcheck.gd`). The Heartforge's swap is two rows of tiles, the line to give up and the line to put in. Every Turkish line was read: one word per thing (minion is always *hizmetkâr*, skill *yetenek*, run *koşu*), about 750 lines changed, names of places, foes and items in English throughout, and numbers, percentages, dates and capitals written the Turkish way; no rule changes |
| Fewer clicks | B7 | #242 | 1 to 5 open the homes, Shift and a number their pages, Enter presses what the page is for, Space raises, and every fight tile but Flee has a key. A page reopens as it was left, scroll and all, checked on all 30. The Board, which no Godot page drew (orders could not be taken nor bounties claimed), opens over the page from the goals and the dawn. The War table suggests a squad and remembers the last one, one press fills the belt, one sends every body to the Reserve when the army is full, and leaving the dawn closes it. Goals are shown whole. A normal two days: 64 presses to 50 on the day-101 save, 60 to 43 on day 26, and those without a key 56 to 4 and 47 to 4 (`dev/presses.gd`); no rule changes |
| Bug hunt 6 | C3 | #239 | random play, real clicks and a look at every room and town state after the rebuilds: the army cap holds when the Crypt is unpaid or burns with squads out, the Successor's count and a squad's road event survive a load, no banner hangs over the town, about 20 unreachable Turkish lines are back (a test checks every entry) and the test runner fails when no test ran |
| Plain GDScript | C5 | #244, #245 | the page reader and its styles, the foes' kits with their echoes, a blow on a foe, the gear, building and title numbers are typed code; bot games, random play and every page come out the same |
| Last bug hunt | C6 | #247 | whole games by bots and by real clicks, every boss, sieges, 25 saves from five older versions, and every button of the old web pages looked for on the Godot ones. **New Game+, the game modes and challenge codes could not be started at all** (they sat on a Settings page nothing opened): the Ledger has a *New game* page for them. **The play log was lost when the game closed**: it is kept, and *Export play log* writes a file. The dawn page's setting is on the Options panel. Smaller: *Raise the best* is off when no body can be raised, the page no longer pulls back while you scroll, a road's boss has its face, long expeditions keep their nights through a save, an elder's power shows its whole name, half-English Turkish lines are whole |
| Bug hunt 8 | - | #248 | beside C6, on what no hunt had read: greyed and stale buttons, 180 damaged saves, games to day 985, clicks and keys that never wait, and every effect's text against its rule. **Answers with no place on the open page were never shown** (the valley, the gates, a raise; a vow's "press again" among them): the client says them. *Ledger Accounts* pays its 10%, *Sell every trophy* shows what it pays, an Ironman fall stays when you quit on the defeat page, and any other press calls off a "press again" |
| Useless code out | - | #249 | what nothing used since the pages moved to Godot: the old web page builders, the browser's drawing, sound and listeners, the pretend browser, and half the style sheet; clumsy leftovers of the translation are shorter. Tests read what the Godot pages show. Play and pages come out the same, but for one bug found on the way: **door cards never listed a foe's affixes** and could show the wrong picture. Two features have no place on the Godot pages yet: save slots, and the "Night backdrops" cosmetics |
| Speed check | C4 | #250 | rooms, fights and the market are as fast as on 2026-12-17 or faster (a fight 179 to 197 fps, a room 343 to 442); the town and the valley had lost about 40% and got part of it back (297 and 277 fps on High) by posing the walkers 30 times a second. They stay more than 10% under the old numbers, at about twice the screen's 144. Every page opens in 0.2 s or less. Still open: Low on a weak laptop chip is unmeasured. Test runs no longer write the player's settings |
| Save slots and backdrops | - | #251 | what #249 found lost since the move to Godot. **Save slots**: Options has a *Saves* tab with three slots, the starts of the last three days and the save code, in crash-safe files; loading puts the game in play aside. **Night backdrops** light their gate's rooms by the moon. Two more looks showed nothing and do now: the **army's banner** stands behind your side in a fight, the **Ledger's cover** colours the frame of its pages. The rules' own slots and daily copies, held in memory only, are gone |
| Shorter wait at launch | - | #252 | compiling the rules behind the title (14 s) meant 196,700 disk look-ups, two for every mention of another rules file (about 98,000 mentions). Each rules file now looks the others up once, which leaves 6,400. Play is the same; the time on Mehmet's PC is still to be measured |
| Fewer, stronger minions | - | Dec 24 | an army is six at most (it could be 13) and what gave army slots now makes every minion hit harder and last longer; your dead stand bigger and further apart in a fight. Old armies: the best of each role stay, the rest go to the Reserve or wait at the gate. Numbers: [04-balance.md](04-balance.md) 4.2, first table. Open: rooms after day 60 still end within two or three turns |
| Late fights that last | - | Dec 24 | from level 30, a room your army would empty in a turn or two sends as many again up from below on your second turn, and its boss holds longer: ordinary rooms after day 60 take 4.4 actions (1.5 before), boss rooms 6.4 (2.5). The screen says how many are coming. The smoke test also passes on early saves |
| Late fights that threaten | - | Dec 24 | the second group's leaders come up already gathering a great blow, two at once past the first room: Taunt, Focus, a fresh Bone Ward or a freeze answers each. A foe that gathers says on its card what for and what stops it (bosses too), and the bar marks the answers to all of them |
| The first days | - | Dec 25 | a first game opens one thing each dawn instead of three or four on day 1, each with a card on what it gives a night ([00-unlocks.md](systems/00-unlocks.md)). "Start a new game" has nights at once (they were missing until the save was loaded again), the first raise can be paid, the Warren eases until it is won, tips go when their button is pressed, and from the first night on the guide names what you left undone before the next gate. `dev/newplayer.gd` plays a newcomer who does only what the guide says |
| Visual bug fixes | - | #336 | bodies stand on raised floors in nights and story scenes, and the tale smoke run fails if one does not; the Abbey night's boss stands at a kerbed well; night speech keeps clear of the map and the story card; fight numbers fade without turning black; the town's names no longer lie over each other; earned titles keep their English names in the Turkish game (Mehmet), and a few missing Turkish lines are in. |
| Fog round the fights | - | #337 | Mehmet: "Add a fog surrounding the fight scenes to cover up void. Except nights." A bank of fog lies round every fight's floor, tinted by place, dark red in a boss's second phase, lighter to draw and still on Low; the fights of a night have none ([16-presentation.md](systems/16-presentation.md)) |
| Small visual fixes | - | #338 | what the two rounds before it saw and left: no wall corner hides the Warren's, the Crypt's and the Cathedral's night bosses when the last room has a door in its back wall; no river water inside the boat in the story scenes; the lines quoted in the endings have their quote marks; no fight numbers or banners ("Victory", "Room 1/4") hang over the yard or the title; the Abbey's fog in its boss's second phase is a duller red |
| Ready for friends | round 1 | #339 | what a friend's PC can tell us, before friends play. **Report a problem** in Options writes one zip to Documents (note, picture, saves, settings, play log, game logs, the machine) with the player's and the PC's names taken out of the notes and logs; nothing is sent. The game's log is written line by line, so a crash no longer leaves it empty. A **version** stands on the title, in Options and in the report. The **play log** has a record for each night, and a first new game asks once whether to keep it. Also: a night's walk is silent (the last track used to play on), and the fight's band and hover card show no foe's name or health numbers |
| First reports from a player | - | #340 | **By day first, then by night** (Mehmet): a new gate opens for runs at once, one cleared run opens its night, and only the night fells the keeper and opens the next gate ([18-one-night.md](systems/18-one-night.md); first bot figures in [04-balance.md](04-balance.md) 4.2). Fog in night fights too, and they stand in different rooms. Bodies no longer slide off their rings, a boss no longer hides its guard, and the camera finds its place again after a boss's entrance and in later rooms. A full bag says so at the button and offers its weakest piece to throw away. The gear card's words are no longer squeezed into a column of letters. New checks for each: "thin" text in `textcheck`, places and the boss's guard in the smoke test |
| Every fighter has its turn | R116 | #341, #342, #343 | Mehmet: "make the game fully turn based", you command every fighter. Each of your dead has its own turn, move and target, and foes act in between; four of a side stand at once. In every fight but the Bone Pit's, on for everybody, with a switch back in Options. Five role moves, and a great blow that is stopped opens the foe; a motion and a sound for each move. All numbers weighed anew ([04-balance.md](04-balance.md) 4.2): bosses by day last 5.5 rounds, sieges are shorter, no fight is a draw, and choosing well saves 11 points of health over plain strikes. The bots play the turns; guide, Codex and Turkish speak of them |
| The dead rise | R117 | #344 | version 2027.1.2: each of the dead is seen getting up, by day and at night: light runs to the body, its living shape falls to dust, the bones gather and take their place; nothing waits for it. The mender and the hexer have a body each, eight signs show who your dead were, and bones, ember and sign show their age. Gear that does not fit the bag waits in town, a press turned down answers at its button, boss moves have Turkish names, and the fight with the hunter who has never lost is shorter and denser ([spec](rounds/R117-the-dead-rise.md)) |
| Simple pages | R118 | (#345) | the page after a won room, the night of a siege and the guide's cards are read by their pictures, with the rest on hover; a siege night shows your town from above with their camp on the chosen road; stopping a gathering blow has its banner ([spec](rounds/R118-simple-pages.md)) |
| Days feed nights | R119 | #346 | version 2027.1.4: each gate's run by day brings a supply of its own, whoever holds a room has something ready, and your god gives the night one rule; the day's buttons show it as signs. A night loaded from a save no longer lays the raised and burnt down again, and whoever is lost at night no longer comes home ([spec](rounds/R119-days-feed-nights.md)) |
| The valley | R120 | #347 | version 2027.1.5: the valley map fades into mist instead of ending at a cut edge, and each gate has a landmark of its own, lit while its keeper stands, dark and broken once he has fallen by night. The woods no longer move the second time the map is drawn ([spec](rounds/R120-the-valley.md)) |
| The won room's numbers | after R120 | #348 | version 2027.1.6, after Mehmet played: the page after a won room shows its numbers again: what each body would rise as, what each piece changes with set bonuses in, what you get back on the way. A number that drives a choice stays in view, on every page ([R118](rounds/R118-simple-pages.md), section 1) |
| Every symbol says what it is | after R120 | #349 | version 2027.1.7, Mehmet's wish: a name and at most one short line under the pointer for every symbol, the number beside it too. 174 places on 39 screens of the day-101 save had none. One table of words (`ui_signs.gd`), and a check in CI ([16](systems/16-presentation.md)) |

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
- New art packs: models are our own (phase 11). Audio is our own or free packs credited in
  `godot/audio/CREDITS.md`.
- Recreating any existing game's content, characters or look.
