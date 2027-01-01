# Source map

Where each part of the game lives. Everything is GDScript in `godot/` (Godot 4.8). The rules and pages in
`godot/game/` were translated from the old JavaScript game (one class per former `src/*.js` file: `game_player.gd` is
`L_GamePlayer`) and have been the source since the cut-over (R53, 2026-12-15). Functions and constants kept their
JavaScript names. How the halves fit together: [design/07-godot.md](design/07-godot.md).

## Folders

| Folder | What it holds |
|---|---|
| `godot/game/` | The rules and the pages (classes `L_*`). Rules files are `game_*.gd`, page builders `ui_*.gd`. |
| `godot/data/` | The fixed tables as JSON (`<file>.json` per rules file, `tr.json` for Turkish), read with `J.data()`. Edited by hand. |
| `godot/scripts/` | The client: what the player sees and hears (below). Uses `preload` consts, not `class_name`. |
| `godot/tests/` | The tests (one file per system, harness `game_tests.gd`), the balance bot (`balance_test.gd`) and the save fixtures (`fixtures/saves/day26.json`, `day101.json`). |
| `godot/dev/` | Runners: `tests.gd`, `bots.gd`, `viewcheck.gd`, `textcheck.gd` (every text readable and whole, every symbol with words under the pointer), `gallery.gd`, `boot.gd`, `pagebench.gd`, `split.gd`, `profile.py`; `film.gd` and `trailer.py` film and cut the trailer (`docs/design/21-showing.md`). |
| `godot/art/` | `own/` (our models, built by `godot/dev/blender/`), `vfx/` (effect sheets, by `effects.py`). |
| `godot/fonts/` | Cinzel and EB Garamond (OFL). |
| `docs/design/` | The game design document. `docs/tuning.md`: difficulty constants and their history. |

## Rules for the files

- Game logic goes in the `game_*.gd` files; pages in the `ui_*.gd` files. A screen drawn natively gets its data from
  `screens.gd` (`L_Screens`) and its drawing in `godot/scripts/screens.gd`.
- `rules_order.gd` runs every file's top level in the old build order; a new file must be added there. Each file opens with a block of preload consts for the other rules files it names, written by `godot/dev/preloads.py`.
- A new page goes in `HOMES` (a home's sub-tab, a `ui.tab` value) and `HOME_PANEL`; the glossary `TERMS`
  (`game_data.gd`) lists words that must not appear in player text (a test scans for them).
- The town plan's spots are `TOWN_PLAN` (`ui_town.gd`; a new building needs one), and the Codex's front page is
  `CX_PATHS` (`ui_codex.gd`; a new page can join a question's path).
- The code keeps JavaScript's semantics through `J` (`j.gd`): `undefined` and `null` are both `null`, so never write
  logic that tells them apart.

## The engine side of the rules

- `living.gd`: R112: what the 3D town, valley and camp show of the state (who is where, the siege, villages, places); reads only.
- `inside.gd`: the entry point the client talks to. A press runs `ACTIONS[a](k)` and `settled()` and returns the state,
  the page's layout tree, native screens, log, fx cues, sounds and music. Commands: `hello`, `state`, `new_game`,
  `load_json`, `load_code`, `export`, `press`, `type`, `lang`, `tr`, `icons`, `native`.
- `j.gd` (class `J`): JavaScript's values and methods for the translated code.
- `rules_order.gd`: loads every file's top level in order.
- `page_reader.gd`: turns a page's HTML into the layout tree (`view0`, `view_blocks`), lists a fight screen's buttons
  (`buttons`) and makes the icons' pictures (`mark_icons`). `page_style.gd` (`L_PageStyle`): how each element looks,
  from the stylesheet in `page_css.gd`. Both plain typed GDScript (C5).
- `native.gd`: hand-written fast versions of hot functions (the Codex hash, the title count, the JSON writer).
- `screens.gd` (`L_Screens`): the data of every native screen (`data()` lists their keys). For the won room: `risen` (the minion a body would rise as, without a roll) and `_brings` (how it died, its traits). The army's pages are in
  `screens_army.gd`, the hero's in `screens_hero.gd`, the Ledger's in `screens_ledger.gd`,
  the town houses' and the dawn's in `screens_houses.gd`.

## Rules files

- `game_data.gd`: ranks, gates, roster, secret bosses, items, drop tables, gear rolls, Hell Tower, the DIFF block
- `game_player.gd`: player stats, new game, save codes, normalizeSave, titles
- `game_runs.gd`: dungeon runs, combat, bag, raising (one soul per boss), the defeat recap and Instant Retry
- `game_skills_market.gd`: skills, gold and the market, minion traits and death traits, fusion-only compound traits (COMPOUNDS), evolution marks, raids, the Rift, tips
- `game_gate_rules.gd`: boss abilities, status effects, foe intents and bestiary knowledge on them, corpse conditions, events, cursed gates, omens, gate difficulty and its rules (HEAT), history, records, doors (each door pre-rolls its room, shown as far as your Ledger knowledge goes), gear sets
- `game_kits.gd`: foe kits: every non-boss foe kind has one of sixteen kits (KITS, KIT_OF, ECHO); see [tuning.md](tuning.md)
- `game_boss_kits.gd`: boss kits: move rotations, second-phase twists, hazards (BOSS_KIT, TWISTS, HAZARDS, BK_*)
- `game_faith_story.gd`: the Soul Tether, skill upgrades, minion commands, story and boss voices, torn pages
- `game_pantheon.gd`: R8: the five gods, devotion by deeds, vows, boons by rank, shrines and conversion; R43: `DEEDS_SPOKE` and `deedAt(sys,ev,n)` (a deed in each of seven spokes), `BOONS2` second lines read through `godExpSave`/`godNemHalf`/`godVaultFreeze`/`godLineTr`/`godPartK`/`godGarden`/`godPitNamed`/`godAncDbl`/`godNemTro`/`godHouse`, `vowSpoke('raise')`, `profTown`, `godsReachCx`; `GODS_REACH_ON` is the bots' off-switch
- `game_phases_town.gd`: boss phases, elite affixes, town buildings and gate-clear unlocks (OPEN_AT), the Reserve, banked bounties, ultimates, fusion, item locks, salvage, enchanting, tempering and Awakening, siege nights (with a guard building and Reserve minions on the wall), the Memorial, loadouts
- `game_rival_trials.gd`: the Rival, who fields the bodies they stole, and weekly Trials
- `game_progression.gd`: mastery paths, capstones, New Game+ pacts
- `game_abbey.gd`: R3: Vane Abbey, the seventh gate, and the endings (ENDINGS, INSCRIPTIONS)
- `game_tale.gd`: your own story: which of its scenes is due, which are seen, what an old save gets
- `game_last_page.gd`: who was burned at night, and which of the eight endings that gives you (PAGES)
- `game_forge.gd`: R4 PR A: heart-forging and the late economy (softLv, HF_LINES, HF_POW)
- `game_brew.gd`: R4 PR B: brewing, the belt, run prep, commissions and the black market
- `game_town2.gd`: R5 PR A: the necropolis grows (BUILD_MAX, the seven later buildings, SPEC)
- `game_dread.gd`: R5 PR B: the town's dread, daily orders and upkeep
- `game_exp.gd`: R6 PR A: expeditions
- `game_rival_arc.gd`: R7: the rival's war, the rival's story in chapters (S.rival.arc)
- `game_makes.gd` (`L_GameMakes`): R113: what a worn piece does for the army (seven kinds), the third-piece set rules, the passives and uniques that reach the army
- `game_rift.gd`: R9: Rift sigils, guardians, Rift Shards, Riftborn gear and attunement, the weekly seeded dive, Rift events
- `game_asc.gd`: R10: ascension rules, rewritten gates, carries and the endings' picks for New Game+ cycles, active only when S.ngp>0
- `game_builds.gd`: R11: Hoarfrost Lance, Pestilence, Requiem, The Long Name, Endurance, path signatures (a free action) and skill runes; its constants are in game_data.gd
- `game_keep.gd`: keepsakes: what each hunter, the Tower, the Rift, the Pit and the Trials leave for good, worn as a charm; where each comes from and what it does in a fight
- `game_army.gd`: R12: charms (echoes from crafted kinds), gear-bearer powers (`MINION_FLAG`), kill counts and the Ledger's name lines; the Hexer role, minion specializations (`SPECS`, `mspecPend`/`chooseMSpec`, not the buildings' `SPEC`) and Elder actives (`ACTIVES`, act kind `ma:uid`)
- `game_nemesis.gd`: R13: nemeses, the sigil door, the Avenged body; births roll on dayHash
- `game_valley.gd`: R13: five more curses, ten events, three gate chains, three omens, joined to the old tables
- `game_siege2.gd`: R14: siege tiers, the new living, walls, the tier bosses, siege works, the Inquisition's arc, the Purge and the peace; every siege perk read goes through `sbl`
- `game_modes.gd`: R15: Ironman and custom difficulty, `newGameMode`
- `game_playlog.gd`: R15 PR B: challenge codes `chSeeded`/`newChallenge`, the opt-in play log `plog*` (nights: `plogNight`) and How I play; the bot replays a log with `{"log":...}` (`godot/tests/replay_log.gd`)
- `game_lost.gd`: R18: the turn journal `S.run.tj`/`tjh` and Why did I lose `S.lost`/`lostRecord`, read by `lostHTML` in ui_panels.gd
- `game_map.gd`: R19: the valley map `VALLEY_NODES`/`VALLEY_ROADS`, the hero's place `S.map`, travel `mapCan`/`mapGo` (every `MAP_STEP` steps spend a watch; every run start calls them), fog `mapSeen`, graveyards and battlefields `siteVisit`/`siteRaise`, dawn `mapDawn`; `MAP_ON` is the bots' off-switch
- `game_roads.gd`: R19 PR B: the other sites `siteOpts`/`siteAct`, site fights `svStart` (runs flagged `r.sv`), road encounters `encRoll`/`encAct`, scouting `scout`/`roadsDawn`, the raven, the map's markers
- `game_villages.gd`: R20: the villages of the living `VILLAGES`/`S.vil`, standing `stand`/`vilBand`, the stall and tribute `vilOpts`/`vilAct`, weekly favors `vilFav`/`favHook`/`favDone`, the escort fight (`r.sv='escort'`), grain-salt, `vilFix`; PR B: raids `raidStart`/`raidWon` (`r.sv='raid'`), abandonment `vilGone`, allegiance `vilAlly`/`vilAid`, the knight companion `knightJoin`/`knightLeave` (a thrall), mobs `vilMobs`; `VIL_ON` is the bots' off-switch
- `game_board.gd`: R32: the Board `boardList` over the orders, bounties, commissions, favors and the Inquisition's siege contracts `INQ`/`inqPost`/`inqCheck` (`S.board.inq`, `r.hpLow` via `inqHp`), the bonus that replaced Tribute and Old debt `bdBonusPay` (`S.orders.bonus`), an ordained apprentice on a bounty `apprBounty` (`b.ap`), the dawn collector `DAWN`/`dawnSys`/`dawnEnd` in closeDay0 (`S.board.dl`), plans `S.plan`/`planSet`, the week strip `weekCells`; the Board is drawn from `board_place` (screens.gd), the dawn page from `dawn_html` (screens_houses.gd); `INQ_ON` is the bots' off-switch
- `game_phyl.gd`: R21: corruption `S.player.corr`/`corrAdd` and its hooks `corr*`, the phylactery `S.player.phyl`/`phylBind`/`phylDoor` (Death's Door in `playerFalls`)/`phylShatter`, the other edge `phylWave`/the dawn Hunger `hungerAnswer`/`S.player.named`, `phylFix`; PR B: the forms `FORMS`/`S.player.form`/`takeForm`, their hooks `form*` (in hurtFoe, act, healAlly, pWard, pMax, rowOf0, markLv, canCommand, healK, extraMul, allyDr, checkDeaths, hurtAlly, roomStart), the apotheosis `useApo` (act 'apo'), `phylEnding`; `PHYL_ON` is the bots' off-switch
- `game_workshop.gd`: R22: the Bone Workshop `BUILD.workshop` (Crypt L2), parts `S.parts` (`sewPart` from trophies, `cutPart` from Embalmery bodies), constructs as minion records with `m.cons={fr,ar,hd,co,h2?}` (`buildCons`, `consApply`, `consPreview`, `consWhy`), cores (`coreOpts`: a spare boss heart, a Soul core, a Rift core), breaking instead of shattering (`consBreak` in the shatter roll, Ironman's loss and the fever pit; `S.broken`, `repairCons`), `replacePart`, the evolution slots `CONS_EVO` (pl plate in allyDr via `consDr`, c2 second core, wg wings via `consWings` in hurtAlly and `u.fly` in rowOf0, cr crown via `crownV`/`crownKits` in echoV/echoKits), hooks `consK` (extraMul), `consType` (minionType), `consEchoK`/`consKits` (echoes), `consKill` (minionKill), `consFix` (normalizeSave); the bench is `wsHTML` in ui_codex.gd; `CONS_ON` is the bots' off-switch
- `game_pack.gd` (`L_GamePack`): what you carry into a night: `THINGS`, `BY` (the count that brings each), `SUPPLY` (a gate's own, R119), `GODS` (the god's rule below), `brings()` (the signs on the day's buttons), `GIFTS` (the bots' switch); the night itself: [18-one-night](design/systems/18-one-night.md)
- `game_lines.gd`: R23: bloodlines `S.lines`/`lineAdd` (in memorialize)/`lineRise` (in tryRaise, `m.lin`)/`lineK` (extraMul)/`lineMark` (checkEvolve), retirement `retire` (the Charnel Yard card, `retireHTML` in ui_codex.gd), `lineFix`; `LINES_ON` is the bots' off-switch
- `game_garden.gd`: R23 PR B: the grave garden `S.garden` (`plant`, `gGrowth`, `fertilize`, `graft`, `gardenRaise` with `GARDEN_RISE`/`GARDEN_RAISING` read by tryRaise's `gardenRise` and townRaise), `m.graft` echoes via `graftV`/`graftKits`, `gardenDawn`, `gardenFix`; the UI is `gardenHTML` in ui_codex.gd; `GARDEN_ON` is the bots' off-switch
- `game_appr.gd`: R24: apprentices `S.appr`/`S.apprCand` (`apprRecruit`, `apprGive`/`apprTake`/`apprGift`/`apprDismiss`, tasks `apprSet`/`apprDo` at dawn via `apprDawn`, `apprOdds`, the walls `apprAid` in beginSiege), their armies go through normalizeSave's army repair (`apprIn`/`apprOut`); PR B: ordination `apprOrdain`, the Devoted `apprGuard` (playerFalls), defection `apprDefect`/`turncoatRoom` (buildRoom, `S.apprFoe`), succession `heirTake`/`heirStart` (startNGP, `S.heir`/`S.mentor`, `heirB` in xb), `heirFix`; the UI is `apprHTML` on the Library card in ui_codex.gd; `APPR_ON` is the bots' off-switch
- `game_wx.gd`: R42 adds `WX_SYS` (season, weather and festival rules for 14 later systems), `wxRule(sys)`/`wxK(sys,key,d)` read at each hook, `wxToday()` for the dawn page, `wxSysCxHTML`; R25: seasons `seasonOf`/`seasonNow` and the day's weather `wxOf`/`wxNow` (dayHash with the save's seed `S.wxs`), the rule hooks `wx*` (wxRes in foeRes/hurtAlly, wxBurn in addDot, wxFogHide in intentInfo, wxSight in doorSight, wxRegen/wxStorm at the turn's end, wxSun in the minion hit, wxTro, wxEmb, wxGarden, wxDeed, mapStep/wxLong, wxFord; PR B: festivals `festToday`/`wxFav`/`wxPyresTier`/`wxPyresPay`/`wxReap`/`wxHonor`, `wxVariants` in buildRoom, `wxGod`, the calls `wxCall`/`S.wxCall`, `wxOil`), `wxCxHTML` in ui_codex.gd; `WX_ON` is the bots' off-switch and the test runner turns it off for every test but `98_wx.gd`
- `game_spirit.gd`: R26: spirits from failed raises `spiritFrom` in tryRaise into the run's lantern `r.lantern` (`lanternCap`), banked by `spiritBank` in returnTown/siegeEnd into `S.spirits` (a pouch keyed "Kind|tier") with unspent Souls toward `S.essence` (`S.soulB`, 3 Souls an essence); soul sockets `it.so={n,t,emp}` bound by `soBind`, powers by kit and slot in `SOCK`/`SOCK_BOSS`, strength `soK`, stat lines through `soStat` in itStat, rules through `soV` (soStrikeK/soStrikeAfter in act strike, soRoom in spawnRoom, soDr in allyDr, soSkK in skCost, soDrain, soBomb, soCE, soCurse, soFrenzy, soReflect, soSiph); PR B: spells `S.spells`/`spellSlot`/`castSpell` (action `spell`, free, one a room `r.spU`), wisps `S.wisps`/`wispFree`/`wispB` in xb, `bossCall`; `spiritsHTML` (Bone Market, Spirit Ledger), `soLineHTML` on item cards, `lanternHTML` in battle and `spiritCxHTML` on the kits Codex page in ui_codex.gd; `SPIRIT_ON` is the bots' off-switch
- `game_pit.gd`: R27: the Bone Pit on the Army tab, `pitOpen`, the ladder `PIT_CHAMPS`/`pitChamp`, today's opponent `pitOpp` (ladder, rematch `S.pit.ch`, tournament `S.pit.tour`), the bout `pitSim` with seeded dice and `pitFight`, odds `pitOdds`, the exhibition `pitExBet`, `pitDawn` in closeDay0, the token shop `pitReroll`/`pitBody`; `pitHTML`/`pitCxHTML` in ui_codex.gd; `PIT_ON` is the bots' off-switch
- `game_scars.gd`: R28: scars `S.player.scars=[{k,deep,rit,day}]` from the killing blow's source `scarSrc`/`scarFall` (in defeat; the blow note carries its type `ty`), the sixth waiting in `S.player.scarP` (`scarReplace`/`scarFade`), `scarHeal`/`scarDeep`/`scarRit`, effects through `scarV` (scarB in xb; scarRes in allyRes, scarDmg in typeDmg, scarCrit, scarSkK in skMul, scarSk1 in skCost, scarSiph, scarThorn, scarSlot in slots, scarDotT in addDot, scarPay in siegeGoldPay), the death ledger `S.deaths`/`S.deathsOld`, `scarFix`; `scarStripHTML` on the Status card, `scarsHTML` on the Gear tab, `deathLedgerHTML` on Records and `scarsCxHTML` in ui_codex.gd; `SCAR_ON` is the bots' off-switch
- `game_crypt.gd`: R29: the crypt beneath on the Army tab, `cryptOpen` (Crypt level 1), `S.crypt={rooms:[{t,tr}],share,next,log,n,won,streak,watch}` (the last room is the treasure room), posts as `m.post` on Reserve minions, `crAdd`/`crRetype`/`crPost`/`crTrap`/`crAutoPost`/`crDefault`, bands `CR_BAND`/`crBandsOpen`/`crBand`/`crParty`, the night `cryptNight` (endDay, after a siege check: never on a siege night) with the seeded room-by-room `crSim`, `crRepelled`/`crRobbed`, the dawn line through `CR_DAWN` in closeDay0, `crWatch`, delver trophies `d:<role>`, `cryptFix`; `cryptHTML`/`cryptCxHTML` in ui_codex.gd; `CRYPT_ON` is the bots' off-switch
- `game_research.gd`: R30: research points `S.rp` from `rsGain` (sources `RS_SRC`: `rsStudy` at the Library, Ledgered pages in the mastery notice, findPage and the hermit, an apprentice's study, a boss kind's first second phase in checkPhase, a secret master in killLoot), the tree `RS_NODE` (four branches `RS_BR`, tiers, `rsWhy`/`rsLearn`), `S.research` kept through New Game+ by `rsKeep` in startNGP, effects through `rsHas` hooks (rsRaise/rsRaiseMax in raiseChance, rsFuse in fusion, rsBind in ascBind, rsShatter in shatterOdds, rsStrikeMana, rsSiph, rsSkill in skMul, rsWard in pWard, rsCd in useSkill, rsTro, rsEmb in embDays, rsStep in mapStep, rsTrade, rsExp in expOdds, rsUpkeep in upkeepOf, rsBl in bl, rsStudyK in libStudy, rsWeak in hurtFoe, rsWorks in workG, rsDoctrine in hurtAlly, rsTether in ascTether, rsCorr in corrAdd, rsDawn) and `rsB` in xb, `rsFix`; `researchHTML` on the Skills tab and `researchCxHTML` in ui_codex.gd; `RESEARCH_ON` is the bots' off-switch
- `game_purse.gd`: R33: the purse. `PURSE` (the Purse page's table: each currency's `held`, sources and sinks naming their functions), `PURSE_VAL`; sources `psRepelled` (crRepelled), `psNemesis` (nemSlain), `psVillageChamp`/`psPitFought` (pitFight), `psTour` (tourAfter), `psOrchard` (expHome), `psSpellsKept`/`psFellSouls` (spiritBank); sinks as second prices: `psTemperPay`/`psTemperSpend` (temper's `pay` 's'|'o'), `psLens`, `psDrill`, `psTrap`, `psDoor`, `psFertCan`/`psFert` (fertilize 'ess'|'gsalt'), `psRest`, `psRub`, `psCharmParts` (craftCharm's `pp`), `psCloth`, `psPlateCan` (repairCons's `ore`), `psSaltMake`, `psCut`; `RS_COST2` with `rsWhy2`/`rsLearn2` and the hooks `rsRbOut` (rbK), `rsLantern` (lanternCap), `rsBossCall`, `rsSalted` (tripSteps), `psPitDrills` (rsDawn); the converter `PURSE_CV`/`psCv` (`S.bm.used['cv:'+k]`); abyssal trophies `psAbyssDrop` (towerBossLoot), `ABYSS_LINE`, `psAbyssForge` (`it.ab`); Delver pieces `psDvForge` (`it.dv`), `psDvTrap` (crSim); `purseB` in xb; the tournament's line `psHfApply` (`S.pit.hfl`); `purseFix`; UI in ui_panels.gd (`purseHTML`, `purseCxHTML`, the `ps*Btn` helpers); `PURSE_ON` is the bots' off-switch
- `game_spokes.gd`: R34 PR A: the spokes touch. Nemeses on the map `n.node`/`nemNode`/`nemOut`/`nemEdge`, the walk `nemWalk` (nemDawn), a meeting `nemMeet` (mapGo; `M.enc={k:'nem',id}`, the fight `nemRoad` in svRoom), the lair `nemLair` (nemDoor), the siege `nemSiegeJoin`/`spkSiegeWave`/`spkSiegeEnd`, villages `spkDawn`/`spkSlain`/`spkFavK`/`spkFloor` (stand), the crypt `spkArch`/`spkWind`/`spkArchAfter`, village bands `spkVbOpen`/`spkVbSet`/`spkVbAfter` (`CR_BAND.village`), battlefields `spkField`/`spkFieldBodies` (`S.map.sites[id].b`), the templars' report `spkTemplars` (`S.siege.cr`), apprentice tasks `crypt`/`pit`/`exp` (`spkApprPost` in cryptNight, `spkApprDo`, `spkExpOdds`), the weekly caps `S.spk` (`spkFree`/`spkUse`), the dawn page's *The valley* (`spkNote`); `spkFix`/`spkNemFix`/`spkSiteFix`; `spkCxHTML`/`spkVilHTML`/`spkTouches` in ui_map.gd; PR B: the Pit's villages `spkPitSides`/`spkPitAfter` (pitFight), nemeses of the Pit `spkTake` (nemSlain, `S.pit.take`)/`spkPitNemOpp` (pitOpp)/`spkPitNemFoes`/`spkPitNemAfter` (`S.pit.nem`), the challenge `n.ch` (nemFoe's `e.stun`, `spkChUse`), `spkCryptPit` (`S.pit.fd`), `spkTourDread` (tourAfter), `spkApprNem` (apprLosses)/`spkHuntK` (apprOdds), `spkPitFix`, `spkPitHTML`; `SPOKES_ON` is the bots' off-switch
- `game_story.gd`: R35, a minion's story: `m.sty` [[day, code, a, b]] at most `ST_MAX` 24 (`m.st` is the status map, so the record is `m.sty`), `m.styN` folded, `m.styC` milestones, `m.kl` kills by source; `ST_CODES` builds each line when shown (`stLine`); `stAdd`, `stMilestone`, `stRaise` (tryRaise; `ST_FROM` from siteRaise), `stDown`/`stMem` (the fall and the headstone's `e.st5`, `e.ln`), `stKill` (crypt, Pit at half, expeditions; `nameCheck` in game_army.gd), the six bloodline links `stGardenDay`, `stPitTr` (`u.trK`), `stFamK`, `stApprGive` (`a.lnG`), `stAvenged`, `lineBestTxt`; `stPitAfter`, `stCryptNight` (crSim's `ks`), `stSiegeHeld`, `stExpHome`, `stNemBorn`; `stFixM`/`stFixMem`; the card's Story and Shaping views `stStoryHTML`/`stShapeHTML`; `STORY_ON` is the bots' off-switch
- `game_after.gd`: R36, after the rival: `S.rival.succ` the Successor's record (the rival's own shape plus `arr`, `gone`), `succLive`/`succTick`/`succLeave`, `rv()` returns it while they are here; `allyNow` (the ally from the kneel), `rcDawn`/`rcFollowers`/`rcBeaten` (arch-nemeses recruited, `n.rc`), `afterTargets`/`afterHome` (the cache and camp targets), `thiefText`/`thiefOpts`/`thiefAlly` (EVENTS.thief getters), `apprInqDefect`/`apprInqWave`, `allyPitK`, `ASC_RULES.earlyrival` with `rivalAt`/`erGold`, `succFix`; `SUCC_ON` is the bots' off-switch
- `game_marks.gd`: R44, the hero's marks: `mkScarNem`/`mkNemScarHeal` (a nemesis's scar, healed by revenge), `mkPitScars` (`m.pitScar`), `mkBand` (each corruption band's spoke), `mkForm` (each form outside combat), `mkRuneGift`/`mkRuneRP` (runes from the Pit, the crypt and arch-nemeses; a duplicate becomes research points), `MARKS_ON` the bots' switch
- `game_deep.gd`: R45, the deep places open outward: `S.dp`, `dpFoldOpen`/`dpFoldClear` (a fold door in a gate), `dpRiftVil`, `dpSigils`, `dpTowerMile`/`dpUpKey`, `dpClimb` (toward the abbey key), `dpTwG`, `dpParDi`/`dpParVil`/`dpExpK`/`dpStudyK` (a par Trial), `dpUnwritten`, `dpHunger`/`dpSiegeEase`, `dpRegRP`; `DEEP_ON` the bots' switch
- `game_dead.gd`: R46, the dead remember: `S.dm`, `dmAncSpirit` (an Elder's own spirit, memorial `sp`), `dmRest` (laying it to rest, `lr`), `dmFall` (what a fall teaches, the death milestones, the journal trim to `DM_TJ`), `dmKinds`/`dmLedgerHTML` (the Memorial's row per kind); `DEAD_ON` the bots' switch
- `game_cuts.gd`: R37 PR A, finished cuts: `KIT_ANSWER`/`cutKits`/`cutAnsK` (the War table's kit intel), `cutHeatTargets`/`cutHeatOdds` (a gate at a difficulty, `t.h`), `cutAbbeyTarget`/`cutAbbeySpoils`, `cutWeekAgain` (`S.rift.wk.x`), `cutRelease` (a body to a spirit), `cutHonourAppr`; `CUTS_ON` the bots' switch
- `game_pacing.gd`: R38 PR A, pacing: `UNLOCK`/`UNLOCK_BY`/`unlocked(id)` (one row per system, each `cond` is the module's own open check, `pre` the step before it), `unlkTick(say)` (S.unlk, the first day each row opened: at dawn and on the way home; a save with no record is seeded quietly), `unlkFix`, `roadRows`/`roadHTML` (the Codex's *The road ahead*); `PACE_ON` and `PACE_BREW_TRO`/`PACE_WS_HELD` live in game_data.gd so earlier modules can read them: `workOpen` (a clear and spare gear or dust), `brewOpen` (game_brew.gd, 4 trophies), the Workshop by a crypt that held 3 raids, the first construct's parts at half (`partTrophies`), `CORR_ELITE`, the forms at 40/65/90, `ABBEY_TOWER` 80; a first game's days: `ORDER`, `S.slow`, `held(id)`, `ready(id)`, `dawn()`, `hurry()`, and the Warren's easing till it is won (`learning()`, `gentle()`, `breath()`)
- `game_guide.gd`: R105, the first hour's guide: `card()` (the welcome, the current tip or a moment tip of its own from `GTIPS`, or the next first step), `POINT`/`STEP_POINT` (the presses each one points at), `fresh()` (the "New" seals, `UNLOCK_TAB`), `state()` (state.guide, translated); R118: `CARDS`, `SIGNS`, `TITLES` and `_look` (the signs, title and line of each card), `first_sentence`; adds the `gintro`, `gstep`, `gagain` actions and wraps `tab` to note opened pages (`S.tips["v:<tab>"]`); the first days (2026-12-25): `OPENS` (the card of each dawn's opening), `_ready_card()` ("Before you go": the one thing left undone), `pressed()` (a ringed press ends its tip)
- `game_fights.gd`: R39, fights one action can't skip: `pgOn`/`fgHold`/`pgLift` (the phase gate in `hurtFoe`, lifted when the boss acts; `e.pgAt` its line), the Grand Inquisitor's two gates in the Purge (`GI_GATES`, `lastRite`), `rankSplit`/`rankIn`/`rankTurn`/`rankHeld` (siege waves in two ranks from tier 3; `roomWon` waits for the second rank), the Relic banner, `courtSetup` (a Brutal boss's court on turn 2), `purgeSetup`/`purgeWave` (`PURGE_TBL`, 3 waves), `crInit` (the crypt's initiative), `pitStep`/`pitStepView`/`pitStepAll` (`S.pit.step`; `pitSim` takes one order a turn and `upto`); `PGATE_ON`/`RANKS_ON` are the bots' `pgate`/`ranks`; `opts.gd` in the balance tool runs a tuning probe
- `game_turns.gd` (`L_GameTurns`): every fighter has its turn: `want` is the switch, `on` whether this fight has turns (`begin`: heard when a fight starts, in every place; the Bone Pit has rules of its own). `field()` says which of your dead stand in the fight, `behind()` who waits: rules of a fight ask it, never `S.army`, which stays whole. `view()` (who is up, the order, the moves and whom they reach) and `press(who, move, target, by)` for the screen (action `turn`), `act` (your turn; `L_GameRuns.act` goes there), `act_round` (tests and bots), `line_up`, `weigh` with `ROUNDS` and `TRIAL` (foes weighed for rounds, those past four into `rank2`), `rec` and `rec_note` (records counted in turns, old rules and new kept apart); the run's marks are in `r.rnd`
- `game_wake.gd` (`L_GameWake`): late rooms that last: `can(r)`, `round_of(n)` (your damage in a turn), `wake(r, list, boss)` (called by `spawnRoom`, sets `r.rank2`, which `game_fights.gd` brings in), `lead(late)` (its leaders gather as they arrive), `wail(e)`
- `game_collection.gd`: R16: title families `famOf`, inscriptions `S.insc`/`titleInscribe` and their perks `insc*`, milestones `S.coll`/`collCheck`, hidden title hints; cosmetics `COS`/`cosWear`/`cosOf`, worn looks in `S.cos`

## Page files

- `scenes.gd`: which music plays: `THEMES` per gate, town dread, Tower band and Rift, `BOSS_THEME`, `musicScene`/`themeOf` (R17; `godot/scripts/sound.gd` plays it), and the view settings `VIEW`
- `fx.gd`: `fxe`, what the rules tell the screen about a fight as it happens; `godot/scripts/arena.gd` draws it
- `fx_cues.gd`: R17: the tables the stage and cards read to show what happened: `DT_FX` damage types, `KIT_FX` kit glyphs and moments, `BOSS_CUE` every boss move's pose and targets with `threatKeys`/`threatMap`, `evoLook` evolution looks; a new `BOSS_ABIL` move needs a `BOSS_CUE` entry
- `tr.gd`: the Turkish tables `TR_DICT` and `TR_RX`
- `ui_view.gd`: Turkish lookup, view settings, save files
- `ui_icons.gd`: all icons and painted bosses
- `ui_signs.gd` (`L_UiSigns`): what every symbol says under the pointer, its name and one short line, in the player's language
- `ui_panels.gd`: item cards, `swap` (what wearing a piece would change, sets included: the won room, the bag and the market), the rail: status, What next, the Board's rail, notices; saves, the New Game+ pickers, Codex helpers of its systems
- `ui_codex.gd`: the Codex only
- `ui_map.gd`: R19: the Valley map page (the 3D map is `godot/scripts/world.gd`), its node cards, dug bodies and Codex page
- `ui_rival_trials.gd`: the rival's icon and arena, Rival records, their Codex pages
- `ui_progression.gd`: Skills mastery paths, New Game+ pact picker

R40 gave each home its own page file:

- `ui_valley.gd`: the gates page, gate cards, the Tower, the Rift, the Trials, the War table
- `ui_army.gd`: the army and the Reserve, charms, the Flesh Pit, the Workshop, the garden
- `ui_town.gd`: buildings and their cards, the market and black market, the Board and the dawn page, the Pit, the crypt, the Library and research, the Temple, the siege lines
- `ui_hero.gd`: skills, loadouts, the bag, the Heartforge, brewing, scars, the form, the Purse
- `ui_ledger.gd`: story, Memorial, Collection, Records, History, Bestiary, How to play
- `ui_screens.gd`: the home shell: HOMES, HOME_PANEL, tabGo; battle, raise, doors, events, spoils, defeat and its recap, shortcuts
- `ui_input.gd`: render, actions, input, startup

## The client (`godot/scripts/`)

- `bridge.gd` (autoload `Bridge`): starts the rules in-process and passes the client's commands to `inside.gd`, unchanged.
- `main.gd`: the title screen, the top bar, the sheet and rail where pages and native screens are drawn, the fight bar,
  the log, banners, the inspect card, the Options panel, the formation board, and the test modes (`--smoke`, `--shot`,
  `--hunt`, `--listen`).
- `arena.gd`: the 3D field: fights, the yard at night, each gate's room, the Tower, the Rift, sieges; blows, missiles,
  impacts, weather, ambience, the boss's entrance, the fallen on the floor, the title's camp.
- `raising.gd`: one of the dead gets up (R117), by day for `arena.gd` and at night for `night_place.gd`: its beats, what is seen and heard of each.
- `report.gd`: "Report a problem": what goes into the zip, and the names taken out of it.
- `fog_bank.gd`: the fog round a fight, over the empty space beyond its floor.
- `world.gd`: the valley map and the town plan in 3D, daylight by the watches; `LANDMARK`/`_landmark_kit`: each gate's model, standing or fallen (R120, made in `godot/dev/blender/landmarks.py`).
- `valley_mist.gd`: R120: the mist the valley fades into, and the patch over a place not found yet.
- `pad.gd`: the controller: what can be chosen, the way from one to the next, its buttons, the letters on the screen and the signs it draws (tested by `dev/padcheck.gd`)
- `folk.gd`, `dress.gd`: R112: who moves about on those two maps, and the still pieces that show level, damage and trade.
- `tale.gd`, `tale_place.gd`, `tale_body.gd`: the scenes of your own story (opening, a memory for each gate, the red book): words, places, people. `night_small.gd`: Linnet in the nights.
- `ending.gd`, `ending_place.gd`: the last page as a scene: its words and buttons, and the hall in 3D.
- `figure.gd`: one fighter on the field: HP bar with its ghost, intent and condition signs, threat, hover.
- `model.gd`: a fighter's body: a KayKit or Quaternius model when one fits, otherwise built from the packs' pieces or
  from primitives; poses, attacks, hits, deaths, walking, gear on the necromancer.
- `kaykit.gd`: which body, weapons and animation library a creature uses, and the sign your raised dead wear (`SIGNS`); props for the rooms.
- `screens_climb.gd`: the Hell Tower and the Rift as pictures (data: `game/screens_climb.gd`); `night_signs.gd`: the signs of a night's choices.
- `screens.gd`: draws the native screens and the fight's command bar; `screens_army.gd`, `screens_hero.gd`, `screens_ledger.gd`
  and `screens_houses.gd` draw the army's, the hero's, the Ledger's and the town houses' pages.
- `page.gd`: lays out a page from its layout tree (rows, grids, frames, folds, icons, buttons), in steps.
- `hud.gd`: the hero plate and the top chips (day, candles, gold, weather).
- `gothic.gd`: the theme: palette, plates, fonts.
- `sound.gd` (autoload `Sound`): effects, music and ambience: recorded CC0 files in `godot/audio` (A6, `track_for`), synthesized where none exists.
- `vfx.gd`: flipbook effects from the sprite sheets in `godot/art/vfx` (A6), and the soul-light of a raising, drawn by shader (R117).
