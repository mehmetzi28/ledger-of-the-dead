# Translated from src/game-runs.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameRuns
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameAsc = preload("res://game/game_asc.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameBossKits = preload("res://game/game_boss_kits.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameBuilds = preload("res://game/game_builds.gd")
const L_GameCollection = preload("res://game/game_collection.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDead = preload("res://game/game_dead.gd")
const L_GameDeep = preload("res://game/game_deep.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameExp = preload("res://game/game_exp.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameFights = preload("res://game/game_fights.gd")
const L_GameForge = preload("res://game/game_forge.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKeep = preload("res://game/game_keep.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GameLines = preload("res://game/game_lines.gd")
const L_GameLost = preload("res://game/game_lost.gd")
const L_GameMakes = preload("res://game/game_makes.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GameModes = preload("res://game/game_modes.gd")
const L_GameNemesis = preload("res://game/game_nemesis.gd")
const L_GameNight = preload("res://game/game_night.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePacing = preload("res://game/game_pacing.gd")
const L_GamePack = preload("res://game/game_pack.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePhyl = preload("res://game/game_phyl.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameProgression = preload("res://game/game_progression.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameRift = preload("res://game/game_rift.gd")
const L_GameRivalArc = preload("res://game/game_rival_arc.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameScars = preload("res://game/game_scars.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameSpirit = preload("res://game/game_spirit.gd")
const L_GameSpokes = preload("res://game/game_spokes.gd")
const L_GameStory = preload("res://game/game_story.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_GameValley = preload("res://game/game_valley.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_GameWake = preload("res://game/game_wake.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_Scenes = preload("res://game/scenes.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var TW_XP_FADE = 10.0
static var TW_XP_MIN = 0.25
static var BLOW = null
static var ROOM0 = null
static var KILL = null
static var SAP = null
static var HITTER = null
static var SKILLHIT = null
static var SOUL_BOUND = null
static var SALT_BONUS = null
static var SALT_MAX = null
static var RAISE_BASE = null
static var RAISE_WILL = null
static var RAISE_MIN = null
static var RAISE_MAX = null
static var SALT_CAP = null
static var RAISE_BOSS_EACH = null
static var RAISE_LV = null
static var RAISE_ELITE = null
static var RAISE_BOSS = null
static var SHATTER_BASE = null
static var SHATTER_WILL = null
static var SHATTER_MIN = null
static var BIND_HP = null
static var log_ = L_GameRuns.log___f
static var hit = L_GameRuns.hit__f

static func _top():
	BLOW = null
	ROOM0 = null
	KILL = null
	SAP = false
	HITTER = null
	SKILLHIT = null
	SOUL_BOUND = "A boss is one soul: while one of its bodies serves you, in the army, the Reserve or on a raid, another will not rise."
	SALT_BONUS = 20.0
	SALT_MAX = 3.0
	RAISE_BASE = 18.0
	RAISE_WILL = 1.1
	RAISE_MIN = 1.0
	RAISE_MAX = 80.0
	SALT_CAP = 95.0
	RAISE_BOSS_EACH = 10.0
	RAISE_LV = 3.0
	RAISE_ELITE = 10.0
	RAISE_BOSS = 15.0
	SHATTER_BASE = 50.0
	SHATTER_WILL = 1.0
	SHATTER_MIN = 20.0
	BIND_HP = 0.4

static func log___f(m = null, c = null):
	var r = L_GameData.S.get("run")
	J.mc_unshift((r.get("log") if r is Dictionary else J.g(r, "log")), {"m": m, "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "")})
	J.set_len((r.get("log") if r is Dictionary else J.g(r, "log")), J.m_min_v([J.length_((r.get("log") if r is Dictionary else J.g(r, "log"))), 10.0]))
	L_GameLost.tjLog(r, m, c)

static func makeEnemy(di = null, lvl = null, boss = null):
	var D_ = J.gi(L_GameData.DUNGEONS, di)
	var name = null
	var role = null
	var hf = 1.0
	var af = 1.0
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		name = J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)
		role = J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 1.0)
	else:
		var t = L_GameData.pick((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")))
		name = (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))
		role = (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0))
		hf = (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0))
		af = (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))
	var er = (1.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else J.m_random())
	var elite = J.lt(er, L_GameGateRules.eliteChance())
	var s = L_GameMakes.foe(L_GamePlayer.mobStats(di, lvl, hf, af, boss, elite), L_GameMakes.gate_k(di))
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": (((J.s(L_GameData.pick(L_GameData.ELITE)) + " ") if (elite is Array or elite is Dictionary or (elite and elite == elite)) else "") + J.s(name)), "base": name, "role": role, "rankI": di, "lvl": lvl, "hf": hf, "af": af, "boss": boss, "elite": elite, "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}
	if ((elite is Array or elite is Dictionary or (elite and elite == elite)) and J.ge(er, L_GameGateRules.eliteBase())):
		if e is Dictionary: e["hx"] = 1.0
		else: J.sk(e, "hx", 1.0)
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		if J.eq(di, L_GameData.ABBEY):
			L_GameAbbey.hungerSetup(e)
		else:
			L_GameGateRules.giveAbility(e, J.gi(L_GameGateRules.GATE_ABIL, di))
			L_GameBossKits.giveKit(e)
	return e

static func makeSecret(di = null, lvl = null):
	var e = makeEnemy(di, J.m_max_v([J.add(lvl, 2.0), J.add(J.g(L_GameData.S.get("player"), "lvl"), L_GameData.SB_LV)]), true)
	var B = J.gi(L_GameData.SECRET, di)
	var _t1 = (B.get("name") if B is Dictionary else J.g(B, "name"))
	if e is Dictionary: e["base"] = _t1
	else: J.sk(e, "base", _t1)
	if e is Dictionary: e["name"] = _t1
	else: J.sk(e, "name", _t1)
	if e is Dictionary: e["secret"] = true
	else: J.sk(e, "secret", true)
	var sg_ = J.m_max_v([di, L_GamePhasesTown.topGate()])
	if J.gt(sg_, di):
		var st = L_GamePlayer.mobStats(sg_, (e.get("lvl") if e is Dictionary else J.g(e, "lvl")), 1.0, 1.0, true, false)
		var _t2 = (st.get("hp") if st is Dictionary else J.g(st, "hp"))
		if e is Dictionary: e["hp"] = _t2
		else: J.sk(e, "hp", _t2)
		if e is Dictionary: e["maxHp"] = _t2
		else: J.sk(e, "maxHp", _t2)
		if e is Dictionary: e["atk"] = (st.get("atk") if st is Dictionary else J.g(st, "atk"))
		else: J.sk(e, "atk", (st.get("atk") if st is Dictionary else J.g(st, "atk")))
	var grow = (1.0 + (J.n(L_GameData.SB_GROW) * J.m_max_v([0.0, (J.n(J.g(L_GameData.S.get("player"), "lvl")) - J.n(L_GameData.sbFloor(sg_)))])))
	L_GameGateRules.giveAbility(e, J.gi(L_GameGateRules.GATE_ABIL, di))
	L_GameBossKits.giveMasterKit(e)
	var _t3 = J.m_round((((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(L_GameData.SB_HP)) * J.n(grow)) * J.n(L_GameAsc.ascSecretHp())))
	if e is Dictionary: e["hp"] = _t3
	else: J.sk(e, "hp", _t3)
	if e is Dictionary: e["maxHp"] = _t3
	else: J.sk(e, "maxHp", _t3)
	if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameData.SB_ATK)))])
	else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameData.SB_ATK)))]))
	if e is Dictionary: e["phase2"] = true
	else: J.sk(e, "phase2", true)
	if e is Dictionary: e["alt"] = true
	else: J.sk(e, "alt", true)
	if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
	else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
	if e is Dictionary: e["abilT"] = 2.0
	else: J.sk(e, "abilT", 2.0)
	L_GamePlayer.tally("secretMet")
	return e

static func slaySecret(e = null, r = null):
	L_GamePlayer.tally(("secret_" + J.s((e.get("rankI") if e is Dictionary else J.g(e, "rankI")))))
	if r is Dictionary: r["secret"] = (e.get("name") if e is Dictionary else J.g(e, "name"))
	else: J.sk(r, "secret", (e.get("name") if e is Dictionary else J.g(e, "name")))
	L_GameData.S["rec"] = (L_GameData.S.get("rec") if J.t(L_GameData.S.get("rec")) else {})
	var _t1 = (J.g(L_GameData.S.get("rec"), "sec") if J.t(J.g(L_GameData.S.get("rec"), "sec")) else {})
	J.sk(L_GameData.S.get("rec"), "sec", _t1)
	var first = _t1
	if not J.t(J.gi(first, (e.get("rankI") if e is Dictionary else J.g(e, "rankI")))):
		J.si(first, (e.get("rankI") if e is Dictionary else J.g(e, "rankI")), L_GameData.S.get("day"))
	L_GamePlayer.moment((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " is slain"), "gold")
	J.fcall(log_, ["You have slain a secret master of the gate. The Ledger writes its name in red.", "story"])

static func spawnOne(list = null, di = null, lvl = null):
	var e = null
	var i = 0.0
	while i < 40.0:
		e = makeEnemy(di, lvl, false)
		var _f2 = func(x = null):
			return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "mender")
		if not (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") and J.mc_some(list, _f2)):
			break
		i += 1.0
	var _f3 = func(x_1 = null):
		return J.eq((x_1.get("role") if x_1 is Dictionary else J.g(x_1, "role")), "mender")
	if (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") and J.mc_some(list, _f3)):
		var _f4 = func(m = null):
			return (not J.eq((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "mender"))
		var t = J.mc_filter(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f4)
		var pk = L_GameData.pick(t)
		e = makeEnemy(di, lvl, false)
		var _t5 = (pk[0] if pk is Array and pk.size() > 0 else J.gi(pk, 0.0))
		if e is Dictionary: e["base"] = _t5
		else: J.sk(e, "base", _t5)
		if e is Dictionary: e["name"] = _t5
		else: J.sk(e, "name", _t5)
		if e is Dictionary: e["role"] = (pk[1] if pk is Array and pk.size() > 1 else J.gi(pk, 1.0))
		else: J.sk(e, "role", (pk[1] if pk is Array and pk.size() > 1 else J.gi(pk, 1.0)))
		if e is Dictionary: e["hf"] = (pk[2] if pk is Array and pk.size() > 2 else J.gi(pk, 2.0))
		else: J.sk(e, "hf", (pk[2] if pk is Array and pk.size() > 2 else J.gi(pk, 2.0)))
		if e is Dictionary: e["af"] = (pk[3] if pk is Array and pk.size() > 3 else J.gi(pk, 3.0))
		else: J.sk(e, "af", (pk[3] if pk is Array and pk.size() > 3 else J.gi(pk, 3.0)))
		var st = L_GamePlayer.mobStats(di, lvl, (pk[2] if pk is Array and pk.size() > 2 else J.gi(pk, 2.0)), (pk[3] if pk is Array and pk.size() > 3 else J.gi(pk, 3.0)), false, false)
		var _t6 = (st.get("hp") if st is Dictionary else J.g(st, "hp"))
		if e is Dictionary: e["hp"] = _t6
		else: J.sk(e, "hp", _t6)
		if e is Dictionary: e["maxHp"] = _t6
		else: J.sk(e, "maxHp", _t6)
		if e is Dictionary: e["atk"] = (st.get("atk") if st is Dictionary else J.g(st, "atk"))
		else: J.sk(e, "atk", (st.get("atk") if st is Dictionary else J.g(st, "atk")))
		if e is Dictionary: e["elite"] = false
		else: J.sk(e, "elite", false)
	J.mc_push(list, e)

static func buildRoom(room = null, kind = null):
	var r = L_GameData.S.get("run")
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var boss = L_GameRift.roomBoss(r, room)
	var lvl = (J.add(J.add((r.get("tlv") if r is Dictionary else J.g(r, "tlv")), J.m_floor(J.div(J.n(room), 2.0))), (2.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else 0.0)) if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else J.add(J.add(J.add((L_GameSkillsMarket.riftLvl((r.get("rift") if r is Dictionary else J.g(r, "rift"))) if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else J.g(J.gi(L_GameData.RK, di), "lv")), J.m_floor(J.div(J.n((2.0 if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))) else room)), 2.0))), (2.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else 0.0)), L_GameGateRules.curseRise(di)))
	var list = []
	var extra = J.add(J.add((1.0 if J.t(L_GameGateRules.hasRunMod("horde")) else 0.0), L_GameRift.sigHands()), L_GameAsc.ascExtra())
	var R0 = J.g(J.builtin("Math"), "random")
	if (J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) or J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))):
		J.sk(J.builtin("Math"), "random", L_GameRivalTrials.trialRng((r.get("tseed") if r is Dictionary else J.g(r, "tseed")), room))
	else:
		if J.t(L_GamePlaylog.chOn()):
			J.sk(J.builtin("Math"), "random", L_GamePlaylog.chRng((L_GamePlaylog.CH_SYS.get("room") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "room")), L_GameData.S.get("day"), di, room, J.bor(J.gi(L_GamePlaylog.CH_KIND, kind), 0.0), J.bor((r.get("rift") if r is Dictionary else J.g(r, "rift")), 0.0)))
	var _xs1 = J.exc_save()
	if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))):
		L_GameRoads.svRoom(list, r, room)
	else:
		if J.t((r.get("rg") if r is Dictionary else J.g(r, "rg"))):
			L_GameRivalArc.rgRoom(list, di, room, lvl)
		else:
			if J.t((r.get("rk") if r is Dictionary else J.g(r, "rk"))):
				L_GameRivalArc.reckRoom(list, di, lvl)
			else:
				if (boss is Array or boss is Dictionary or (boss and boss == boss)):
					if J.t(L_GameRivalTrials.rivalHere(di)):
						L_GameRivalTrials.rivalRoom(list, di, lvl)
					else:
						J.mc_push(list, (L_GameRift.makeGuardian(di, lvl, (r.get("rift") if r is Dictionary else J.g(r, "rift"))) if (J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) and J.t(L_GameRift.guardAt((r.get("rift") if r is Dictionary else J.g(r, "rift"))))) else (makeSecret(di, lvl) if (not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) and J.t(J.fcall(L_GameData.secretRoll, [di]))) else makeEnemy(di, lvl, true))))
						var adds = J.add((2.0 if (di is float and di == 0.0) else 3.0), extra)
						var i = 0.0
						while J.lt(i, adds):
							spawnOne(list, di, (J.n(lvl) - 1.0))
							i += 1.0
				else:
					var n = J.add((2.0 if (room is float and room == 0.0) else (3.0 if (room is float and room == 1.0) else (3.0 + J.m_round(J.m_random())))), extra)
					var i_1 = 0.0
					while J.lt(i_1, n):
						spawnOne(list, di, lvl)
						i_1 += 1.0
	if J.exc == null:
		if (kind is String and kind == "nem"):
			L_GameNemesis.nemRoom(list, di, lvl)
		if J.exc == null:
			L_GameAppr.turncoatRoom(list, di, room, lvl)
			if J.exc == null:
				L_GameWx.wxVariants(list, di, room)
				if J.exc == null:
					L_GameValley.mirrorRoom(list)
					if J.exc == null:
						L_GameGateRules.heatRoom(list, di)
						if J.exc == null:
							L_GameAbbey.ledgerRoom(list, di)
							if J.exc == null:
								L_GameAsc.rwRoom(list, di)
								if J.exc == null:
									L_GameAsc.ascKits(list)
									if J.exc == null:
										L_GameAsc.ascRoom(list)
										if J.exc == null:
											L_GameBrew.brewRoom(r)
											if J.exc == null:
												L_GameData.foeScale(list, L_GameGateRules.foeAtkMul(L_GameRivalTrials.powGate(r, di)), (1.0 if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else L_GameData.ngpGate(di)))
												if J.exc == null:
													if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))):
														L_GameRivalTrials.trialPow(list, di)
													if J.exc == null:
														L_GameGateRules.bulwark(list)
														if J.exc == null:
															L_GameSkillsMarket.riftScale(list)
															if J.exc == null:
																if ((boss is Array or boss is Dictionary or (boss and boss == boss)) and J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))):
																	L_GameRift.sigNamed(list)
																if J.exc == null:
																	L_GameGateRules.heatScale(list)
																	if J.exc == null:
																		if (not (boss is Array or boss is Dictionary or (boss and boss == boss)) and (kind is String and kind == "elite")):
																			for e in J.iter(list):
																				var _t4 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(L_GameGateRules.ELITE_ROOM)))
																				if e is Dictionary: e["hp"] = _t4
																				else: J.sk(e, "hp", _t4)
																				if e is Dictionary: e["maxHp"] = _t4
																				else: J.sk(e, "maxHp", _t4)
																				if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameGateRules.ELITE_ROOM)))])
																				else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameGateRules.ELITE_ROOM)))]))
																		if J.exc == null:
																			L_GamePhasesTown.affixAll(list)
																			L_GamePacing.gentle(list, di)
	J.sk(J.builtin("Math"), "random", R0)
	J.exc_restore(_xs1)
	return list

static func spawnRoom():
	if J.t(J.g(L_GameData.S.get("run"), "tw")):
		L_GamePlaylog.plogEnter("floor")
		return L_GamePlaylog.chSeeded(J.fv(L_GameData.spawnFloor), (L_GamePlaylog.CH_SYS.get("floor") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "floor")), J.g(L_GameData.S.get("run"), "tw"))
	var r = L_GameData.S.get("run")
	var room = (r.get("room") if r is Dictionary else J.g(r, "room"))
	var boss = L_GameRift.roomBoss(r, room)
	var _t1 = (J.gi((r.get("pre") if r is Dictionary else J.g(r, "pre")), (r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))) if J.t(((r.get("pre") if r is Dictionary else J.g(r, "pre")) if J.t((not (boss is Array or boss is Dictionary or (boss and boss == boss)))) else (not (boss is Array or boss is Dictionary or (boss and boss == boss))))) else ((r.get("pre") if r is Dictionary else J.g(r, "pre")) if J.t((not (boss is Array or boss is Dictionary or (boss and boss == boss)))) else (not (boss is Array or boss is Dictionary or (boss and boss == boss)))))
	var list = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else buildRoom(room, (r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))))
	if r is Dictionary: r["pre"] = null
	else: J.sk(r, "pre", null)
	L_GameTurns.begin(r)
	if L_GameTurns.on: L_GameTurns.weigh(r, list)
	else: L_GameWake.wake(r, list, boss)
	L_GameFights.courtSetup(r, boss)
	if r is Dictionary: r["enemies"] = list
	else: J.sk(r, "enemies", list)
	if r is Dictionary: r["corpses"] = []
	else: J.sk(r, "corpses", [])
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	if r is Dictionary: r["turn"] = 1.0
	else: J.sk(r, "turn", 1.0)
	if r is Dictionary: r["tj"] = []
	else: J.sk(r, "tj", [])
	if r is Dictionary: r["tjh"] = {}
	else: J.sk(r, "tjh", {})
	if r is Dictionary: r["fx"] = {}
	else: J.sk(r, "fx", {})
	if r is Dictionary: r["target"] = J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id")
	else: J.sk(r, "target", J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id"))
	if r is Dictionary: r["loot"] = []
	else: J.sk(r, "loot", [])
	if r is Dictionary: r["spoils"] = []
	else: J.sk(r, "spoils", [])
	if r is Dictionary: r["lostLoot"] = []
	else: J.sk(r, "lostLoot", [])
	if r is Dictionary: r["cmd"] = {}
	else: J.sk(r, "cmd", {})
	if r is Dictionary: r["taunt"] = 0.0
	else: J.sk(r, "taunt", 0.0)
	if r is Dictionary: r["quiet"] = null
	else: J.sk(r, "quiet", null)
	L_GameValley.curseRoom(r)
	L_GameGateRules.roomStart(list)
	if L_GameTurns.on: L_GameWake.lead(list)
	L_GameScars.scarRoom(r)
	L_GamePlaylog.plogEnter((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")), L_GamePlaylog.PLOG_OF)
	L_GamePlaylog.PLOG_OF = null
	J.fcall(log_, [(((J.s(J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "name")) + " stands where the master should be, with their own dead around them.") if J.t(J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "rival")) else ("The air turns wrong. This is not the master you came for." if J.t(J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "secret")) else "The air thickens. Something large waits ahead.")) if (boss is Array or boss is Dictionary or (boss and boss == boss)) else ((((("Trial, room " if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else "Room ") + J.s(J.add(room, 1.0))) + " of ") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + (", behind the bloodied arch. These foes are stronger." if J.eq((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")), "elite") else ".")))])
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		L_GameFaithStory.bossSpeaks((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "hi")
		L_Fx.fxe("boss", (list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)))
	if J.t(L_GameData.hasFlag("infernal")):
		L_GameData.infernalWard()
	snapRoom()

static func startTower(f = null):
	f = J.n(f)
	if (((((not J.eq(L_GameData.S.get("mode"), "town")) or J.le(L_GameData.S.get("watches"), 0.0)) or not J.t(L_GamePhasesTown.towerOpen())) or not J.mc_includes(L_GameData.towerStarts(), f)) or not J.t(L_GameMap.mapCan("tw"))):
		return null
	L_GameMap.mapGo("tw")
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	L_GamePlayer.tally("twRuns")
	L_GameData.S["notices"] = []
	L_GameData.S["run"] = {"tw": f, "tw0": f, "di": 5.0, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": []}
	L_GameData.S["mode"] = "battle"
	L_GamePantheon.titheSouls()
	J.fcall(log_, ["You step into the Hell Tower."])
	L_GameData.spawnFloor()

static func startRun(di = null):
	if (((((not J.eq(L_GameData.S.get("mode"), "town")) or J.le(L_GameData.S.get("watches"), 0.0)) or not J.t(J.gi(L_GameData.RK, di))) or not L_GameNights.run_open(di)) or not J.t(L_GameMap.mapCan(L_GameMap.gateNode(di)))):
		return null
	L_GameMap.mapGo(L_GameMap.gateNode(di))
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	L_GameData.S["notices"] = []
	L_GamePhyl.hungerLeave()
	L_GameData.S["run"] = {"di": di, "room": 0.0, "rooms": (L_GameAbbey.ABBEY_ROOMS if J.eq(di, L_GameData.ABBEY) else 4.0), "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": L_GameGateRules.gateMod(di), "heat": L_GameGateRules.heatOf(di)}
	var _o5 = L_GameData.S.get("run")
	var _t6 = J.add((_o5.get("rooms") if _o5 is Dictionary else J.g(_o5, "rooms")), (L_GameValley.longRooms([J.g(L_GameData.S.get("run"), "mod")]) if (J.t(J.g(L_GameData.S.get("run"), "mod")) and (not J.eq(di, L_GameData.ABBEY))) else 0.0))
	if _o5 is Dictionary: _o5["rooms"] = _t6
	else: J.sk(_o5, "rooms", _t6)
	L_GameData.S["mode"] = "battle"
	L_GamePantheon.titheSouls()
	L_GameBrew.prepTake(L_GameData.S.get("run"))
	L_GameBrew.prepSoul(L_GameData.S.get("run"))
	L_GameTown2.townStart(L_GameData.S.get("run"))
	L_GameWx.wxRunStart(L_GameData.S.get("run"))
	L_GameVillages.knightJoin(L_GameData.S.get("run"))
	L_GameAsc.ascRead(L_GameData.S.get("run"))
	L_GameAsc.rwEnter(L_GameData.S.get("run"))
	J.fcall(log_, [((("You step through the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + " gate.") + (((" It is cursed today: " + J.s(J.g(J.gi(L_GameGateRules.MODS, J.g(L_GameData.S.get("run"), "mod")), "name"))) + ".") if J.t(J.g(L_GameData.S.get("run"), "mod")) else ""))])
	if J.eq(di, L_GameData.ABBEY):
		L_GameFaithStory.unlockStory("abbey3", L_GameData.S.get("run"))
	spawnRoom()

static func nameOf(u = null):
	return ("You" if J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p") else ((u.get("nick") if u is Dictionary else J.g(u, "nick")) if J.t((u.get("nick") if u is Dictionary else J.g(u, "nick"))) else (u.get("name") if u is Dictionary else J.g(u, "name"))))

static func allies() -> Array:   # you, then your army
	var out := [L_GameData.S["player"]]
	out.append_array(L_GameTurns.field())
	return out

static func liveFoes() -> Array:   # every foe still standing
	return J.g(L_GameData.S.get("run"), "enemies").filter(func(e): return J.gt(e.get("hp"), 0.0))

static func fxKey(u = null):   # the key a fighter goes by on the field: its id, or "m" and the minion's number
	if u == null or u is String: return u
	if u.get("id") != null: return u["id"]
	return "m" + J.s(u["uid"]) if u.get("uid") != null else null

static func mark(u = null, d = null, h = null):
	var id = fxKey(u)
	if (id == null):
		return null
	var _t2 = J.gi(J.g(L_GameData.S.get("run"), "fx"), id)
	if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = {"d": 0.0, "h": 0.0}
		J.si(J.g(L_GameData.S.get("run"), "fx"), id, _t3)
		_t2 = _t3
	var f = _t2
	var _o4 = f
	var _t5 = J.add((_o4.get("d") if _o4 is Dictionary else J.g(_o4, "d")), d)
	if _o4 is Dictionary: _o4["d"] = _t5
	else: J.sk(_o4, "d", _t5)
	var _o6 = f
	var _t7 = J.add((_o6.get("h") if _o6 is Dictionary else J.g(_o6, "h")), h)
	if _o6 is Dictionary: _o6["h"] = _t7
	else: J.sk(_o6, "h", _t7)
	if ((id is String and id == "p") and J.gt(d, 0.0)):
		J.sk(L_GameData.S.get("run"), "dt", J.add((J.g(L_GameData.S.get("run"), "dt") if J.t(J.g(L_GameData.S.get("run"), "dt")) else 0.0), d))

static func markType(u = null, d = null, ty = null, rs = null):
	var f = J.gi(J.g(L_GameData.S.get("run"), "fx"), fxKey(u))
	if (not (f is Array or f is Dictionary or (f and f == f)) or not J.gt(d, 0.0)):
		return null
	if (J.t(J.gi(L_GameData.DTYPE, ty)) and J.ge(d, J.bor((f.get("td") if f is Dictionary else J.g(f, "td")), 0.0))):
		if f is Dictionary: f["ty"] = ty
		else: J.sk(f, "ty", ty)
		if f is Dictionary: f["td"] = d
		else: J.sk(f, "td", d)
	if J.lt(rs, 0.0):
		if f is Dictionary: f["w"] = "weak"
		else: J.sk(f, "w", "weak")
	else:
		if (J.gt(rs, 0.0) and (not J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "weak"))):
			if f is Dictionary: f["w"] = "res"
			else: J.sk(f, "w", "res")
	if ((KILL is String and KILL == "exec") and J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)):
		if f is Dictionary: f["x"] = 1.0
		else: J.sk(f, "x", 1.0)

static func hit__f(b = null):
	return J.m_max_v([1.0, J.m_round((J.n(b) * J.n(L_GameData.rnd(0.85, 1.15))))])

static func hurtFoe(e = null, dmg = null, type = null):   # a blow on a foe: every multiplier in turn, then its shield, then its HP
	if J.t(L_GameAbbey.abbeyMiss(e)): return
	var d := J.n(dmg)
	var ty = L_GameAbbey.MARGIN
	if not J.t(ty): ty = type if J.t(L_GameData.DTYPE.get(type)) else "phys"
	if J.t(e.get("curse")): d = J.m_round(d * J.n(e["curse"].get("mul")))
	var known = L_GameData.masteryDmg(e.get("base"))
	if J.t(known): d = J.m_round(d * (1.0 + J.n(known) / 100.0))
	if J.gt(e.get("stun"), 0.0):
		if J.t(L_GameFaithStory.hasMod("chill", "b")): d = J.m_round(d * 1.25)
		if J.t(L_GameProgression.capOn("frost1")): d = J.m_round(d * J.n(L_GameProgression.CAP_RIME))
	var faith := J.n(L_GamePantheon.faithHit(e))
	if faith != 1.0: d = J.m_round(d * faith)
	if L_GameGateRules.hasSt(e, "sundered"): d = J.m_round(d * J.n(L_GameGateRules.SUNDER_MUL))
	if L_GameGateRules.hasSt(e, "chilled"): d = J.m_round(d * J.n(L_GameGateRules.CHILL_MUL))
	if J.gt(e.get("doom"), 0.0) and d > 0.0:
		d = J.m_round(d * (J.n(e["doomK"]) if J.t(e.get("doomK")) else 1.0))
		e["doom"] = J.n(e["doom"]) - 1.0
	var rs := L_GameData.foeRes(e, ty)
	var k := (1.0 - rs) * J.n(L_GameResearch.rsWeak(rs)) * J.n(L_GameData.typeDmg(ty)) * J.n(L_GameBrew.oilK(e, ty)) * J.n(L_GameTown2.archiveK(e))
	k = k * J.n(L_GameExp.rallyK()) * J.n(L_GameRift.widenK()) * J.n(L_GameRift.rbDescent()) * J.n(L_GamePhyl.formDmgK(ty))
	if k != 1.0: d = maxf(1.0, J.m_round(d * k))
	e["lt"] = ty
	var ink := J.n(L_GameCollection.inscDmgK())
	if ink != 1.0: d = J.m_round(d * ink)
	d = J.n(L_GameBossKits.bossTaken(e, L_GameKits.kitTaken(e, d)))
	if J.gt(e.get("shield"), 0.0):
		var held := minf(J.n(e["shield"]), d)
		e["shield"] = J.n(e["shield"]) - held
		d -= held
		if d <= 0.0:
			mark(e, 0.0, 0.0)
			return
	d = J.n(L_GameFights.fgHold(e, d))
	if d <= 0.0:
		mark(e, 0.0, 0.0)
		return
	var hp := J.n(e.get("hp"))
	if hp > 0.0 and d >= hp:
		e["cd"] = L_GameGateRules.deathCond(e, d)
		e["kb"] = d
	L_GameGateRules.recBest("hit", d)
	d = minf(d, hp)
	e["hp"] = hp - d
	mark(e, d, 0.0)
	markType(e, d, ty, rs)
	if not J.eq(ty, "phys") or rs != 0.0: L_Fx.fxe("typed", e, {"ty": ty, "w": -signf(rs) if rs != 0.0 else 0.0})
	L_GameSiege2.siegeHurt(e)
	L_GameKits.kitHurt(e)
	L_GameNemesis.nemHurt(e)
	L_GameBossKits.bossHurt(e, d, ty)
	var r: Dictionary = L_GameData.S["run"]
	r["dd"] = (J.n(r["dd"]) if J.t(r.get("dd")) else 0.0) + d
	if d > (J.n(r["mh"]) if J.t(r.get("mh")) else 0.0): r["mh"] = d

## What a blow of d becomes on its way to a: first what makes it worse, then what softens it (hurtAlly). The numbers over
## the foes ask blowOn, so that they count the same things.
static func _worse(a, d):
	d = L_GameSiege2.siegeTaken(a, d)
	var r = L_GameData.S.get("run")
	if J.t(r) and J.t(J.g(r, "widen")):
		d = J.m_round(J.n(d) * J.n(L_GameRift.widenK()))
	if J.t(r) and J.eq(J.g(a, "id"), "p") and J.t(J.g(r, "conf")):
		d = J.m_round(J.n(d) * J.n(L_GameBossKits.BK_CONFESS))
	return d

static func _softer(a, d, ty):
	d = allyDr(a, d)
	var ik: float = J.n(L_GameBrew.brewDr(a))
	if ik != 1.0:
		d = J.m_round(J.n(d) * ik)
	var rs: float = J.n(L_GameData.allyRes(a, ty)) + J.n(L_GameWx.wxRes(ty))
	return J.m_max_v([1.0, J.m_round(J.n(d) * (1.0 - rs))]) if rs != 0.0 else d

static func blowOn(a, d, ty = null):
	return _softer(a, _worse(a, d), ty)

static func hurtAlly(a = null, d = null, ty = null):
	d = _worse(a, d)
	d = L_GameResearch.rsDoctrine(d)
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and (BLOW is Array or BLOW is Dictionary or (BLOW and BLOW == BLOW))):
		var v = L_GameFaithStory.guardBlow(a, d)
		if (v is Array or v is Dictionary or (v and v == v)):
			return hurtAlly(v, J.m_round((J.n(d) * J.n(L_GameFaithStory.SB_TAKE))), ty)
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.t(L_GameData.S.get("run"))):
		J.sk(L_GameData.S.get("run"), "blow", (blowNote((J.call_static("Object", "assign", [{}, BLOW, {"ty": ty}]) if ((ty is Array or ty is Dictionary or (ty and ty == ty)) and (not (ty is String and ty == "phys"))) else BLOW)) if (BLOW is Array or BLOW is Dictionary or (BLOW and BLOW == BLOW)) else null))
		L_GamePlaylog.plogHit(a)
	L_GameForge.hfScales(a, d)
	d = _softer(a, d, ty)
	if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
		var sk_ = (L_GameKits.KIT_SAP if (SAP is Array or SAP is Dictionary or (SAP and SAP == SAP)) else 1.0)
		var s = J.m_min_v([J.g(L_GameData.S.get("player"), "shield"), (J.n(d) * J.n(sk_))])
		var _o1 = L_GameData.S.get("player")
		var _t2 = (J.n((_o1.get("shield") if _o1 is Dictionary else J.g(_o1, "shield"))) - J.n(s))
		if _o1 is Dictionary: _o1["shield"] = _t2
		else: J.sk(_o1, "shield", _t2)
		d = (J.n(d) - J.m_round(J.div(J.n(s), J.n(sk_))))
		if ((BLOW is Array or BLOW is Dictionary or (BLOW and BLOW == BLOW)) and J.gt(d, 0.0)):
			d = L_GameFaithStory.tetherBlow(d)
	else:
		if J.gt((a.get("mw") if a is Dictionary else J.g(a, "mw")), 0.0):
			var sk__1 = (L_GameKits.KIT_SAP if (SAP is Array or SAP is Dictionary or (SAP and SAP == SAP)) else 1.0)
			var s_1 = J.m_min_v([(a.get("mw") if a is Dictionary else J.g(a, "mw")), (J.n(d) * J.n(sk__1))])
			var _o3 = a
			var _t4 = (J.n((_o3.get("mw") if _o3 is Dictionary else J.g(_o3, "mw"))) - J.n(s_1))
			if _o3 is Dictionary: _o3["mw"] = _t4
			else: J.sk(_o3, "mw", _t4)
			d = (J.n(d) - J.m_round(J.div(J.n(s_1), J.n(sk__1))))
	d = J.m_min_v([d, (a.get("hp") if a is Dictionary else J.g(a, "hp"))])
	var _o5 = a
	var _t6 = (J.n((_o5.get("hp") if _o5 is Dictionary else J.g(_o5, "hp"))) - J.n(d))
	if _o5 is Dictionary: _o5["hp"] = _t6
	else: J.sk(_o5, "hp", _t6)
	if J.gt(d, 0.0):
		mark(a, d, 0.0)
		markType(a, d, ty, 0.0)
		L_GameWorkshop.consWings(a)
	if ((J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.gt(d, 0.0)) and J.t(L_GameData.S.get("run"))):
		J.sk(L_GameData.S.get("run"), "hurt", true)
	if (((((((J.gt(d, 0.0) and J.le((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) and (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))) and not J.t(L_GameArmy.mfSave(a))) and not J.t(L_GameKits.echoCall(a))) and not J.t(L_GameGateRules.stitchUp(a))) and not J.t(L_GamePantheon.faithSave(a))) and not J.t(L_GamePhyl.formWard(a))) and not L_GameMakes.hold(a):
		L_Fx.fxe("death", a)
		L_GameKeep.fell(a)
		L_GameKits.echoBomb(a)
		L_GameAbbey.chainSpear()
	return d

static func allyDr(a = null, d = null):
	if ((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) and J.t(L_GameData.hasFlag("swarmguard"))):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * 0.75))])
	if ((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) and J.t(L_GameSkillsMarket.hasTrait(a, "stalwart"))):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * 0.8))])
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.t(L_GamePlayer.pDr())):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0))))])
	if ((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) and J.t(L_GameFaithStory.hasMod("gravepact", "b"))):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * 0.9))])
	if J.t(L_GameGateRules.hasSt(a, "sundered")):
		d = J.m_round((J.n(d) * J.n(L_GameGateRules.SUNDER_MUL)))
	if J.t(L_GameGateRules.hasSt(a, "chilled")):
		d = J.m_round((J.n(d) * J.n(L_GameGateRules.CHILL_MUL)))
	if (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")):
		d = L_GameArmy.mfDr(a, L_GameKits.echoDr(a, d))
	if (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")):
		d = L_GameWorkshop.consDr(a, L_GameRift.rbBulwark(d))
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.t(L_GameFaithStory.hasMod("deathless", "b"))):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * J.n((L_GameFaithStory.IRON_WILL if J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), (J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.IRON_LOW))) else L_GameFaithStory.IRON_BASE))))])
	if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
		d = L_GamePhyl.formDr(d)
	d = L_GameSpirit.soDr(a, d)
	return L_GameMakes.taken(a, d)

static func healAlly(a = null, h = null):
	if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
		var hp = J.add(L_GameFaithStory.xb("healp"), L_GamePlayer.conHeal())
		if (hp is Array or hp is Dictionary or (hp and hp == hp)):
			h = J.m_max_v([0.0, J.m_round((J.n(h) * (1.0 + J.div(J.n(hp), 100.0))))])
		h = J.m_round((J.n(h) * J.n(L_GamePhyl.formHealK())))
	else:
		h = L_GameMakes.mended(h)
	if (J.t((a.get("dots") if a is Dictionary else J.g(a, "dots"))) and J.t(J.g((a.get("dots") if a is Dictionary else J.g(a, "dots")), "blight"))):
		h = J.m_round((J.n(h) * J.n(L_GameGateRules.BLIGHT_HEAL)))
	if (J.t(L_GameData.S.get("run")) and J.t(J.g(L_GameData.S.get("run"), "rift"))):
		h = J.m_round((J.n(h) * J.n(L_GameRift.sigHeal())))
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.t(L_GameProgression.pactOn("bitter"))):
		h = J.m_round((J.n(h) * (1.0 - J.n(L_GameProgression.PACT_BITTER))))
	var max_ = (L_GamePlayer.pMax() if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))
	var over = (J.n(h) - (J.n(max_) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp")))))
	if (((J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.gt(over, 0.0)) and J.t(L_GameFaithStory.hasMod("sanguine", "a"))) and J.t(L_GameData.S.get("run"))):
		var P_ = L_GameData.S.get("player")
		if P_ is Dictionary: P_["shield"] = J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_min_v([J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), over), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.FEAST_CAP)))])])
		else: J.sk(P_, "shield", J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_min_v([J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), over), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.FEAST_CAP)))])]))
	if ((J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.gt(over, 0.0)) and J.t(L_GameData.S.get("run"))):
		L_GameProgression.capOverheal(over)
	h = J.m_min_v([h, (J.n(max_) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))))])
	if J.le(h, 0.0):
		return 0.0
	L_GamePantheon.faithHealed(a, (a.get("hp") if a is Dictionary else J.g(a, "hp")), h)
	var _o1 = a
	var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), h)
	if _o1 is Dictionary: _o1["hp"] = _t2
	else: J.sk(_o1, "hp", _t2)
	mark(a, 0.0, h)
	if (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.t(L_GameFaithStory.hasMod("sanguine", "b"))):
		if a is Dictionary: a["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((a.get("mana") if a is Dictionary else J.g(a, "mana")), J.m_round((J.n(h) * J.n(L_GameFaithStory.CLEAR_MIND))))])
		else: J.sk(a, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((a.get("mana") if a is Dictionary else J.g(a, "mana")), J.m_round((J.n(h) * J.n(L_GameFaithStory.CLEAR_MIND))))]))
	return h

# B16: the Tower's floor bonus to XP fades on foes below the hero's level (full TW_XP_FADE levels under: TW_XP_MIN).
static func twXpK(e = null):
	var gap = J.n(J.g(L_GameData.S.get("player"), "lvl")) - J.n((e.get("lvl") if e is Dictionary else J.g(e, "lvl")))
	return clampf(1.0 - maxf(0.0, gap) / TW_XP_FADE, TW_XP_MIN, 1.0)

static func killXp(e = null):
	return J.m_round((((((((((((((((4.0 + (J.n((e.get("lvl") if e is Dictionary else J.g(e, "lvl"))) * 2.5)) * J.n(J.g(J.gi(L_GameData.RK, (e.get("rankI") if e is Dictionary else J.g(e, "rankI"))), "xp"))) * ((2.5 * J.n((L_GameGateRules.OMEN_BOSS_XP if J.eq(L_GameGateRules.omen(), "ashfall") else 1.0))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else 1.0)) * (1.5 if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else 1.0)) * ((1.0 + (J.div(J.n((e.get("tw") if e is Dictionary else J.g(e, "tw"))), 12.0) * twXpK(e))) if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else 1.0)) * J.n((L_GameData.SB_REWARD if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else 1.0))) * J.n((L_GameRivalTrials.RIVAL_GOLD if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))) else 1.0))) * J.n(L_GameData.ngpReward())) * J.n((L_GameGateRules.MOD_XP if J.t(L_GameGateRules.runMod()) else 1.0))) * J.n(L_GameGateRules.heatK("xp"))) * J.n((L_GameRift.riftRew() if (J.t(L_GameData.S.get("run")) and J.t(J.g(L_GameData.S.get("run"), "rift"))) else 1.0))) * (1.0 + J.div(J.n(L_GameFaithStory.xb("xpp")), 100.0))) * J.n((L_GamePhasesTown.SIEGE_XP if J.t((e.get("living") if e is Dictionary else J.g(e, "living"))) else 1.0))) * J.n((L_GameFaithStory.INSIGHT if ((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.t((e.get("elite") if e is Dictionary else J.g(e, "elite")))) and J.t(L_GameFaithStory.hasMod("scholar", "a"))) else 1.0))) * J.n((L_GameKits.SWEEP_XP if (J.t(L_GameData.S.get("run")) and J.t(J.g(L_GameData.S.get("run"), "sweep"))) else 1.0))))

static func studyFoe(name = null, x = null):
	var _t1 = L_GameFaithStory.hasMod("scholar", "b")
	var _t2 = _t1
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		L_GamePlayer.tally("notes")
		_t2 = J.eq(J.mod(L_GamePlayer.T_("notes"), 2.0), 0.0)
	var notes = _t2
	var n0 = (J.gi(L_GameData.S.get("kills"), name) if J.t(J.gi(L_GameData.S.get("kills"), name)) else 0.0)
	var _t3 = J.add(J.add(J.add(J.add(n0, (2.0 if (notes is Array or notes is Dictionary or (notes and notes == notes)) else 1.0)), J.bor(x, 0.0)), (1.0 if J.lt((J.m_random() * 100.0), L_GameFaithStory.xb("studyp")) else 0.0)), (1.0 if (J.gt(L_GameTown2.libStudy(), 0.0) and J.lt((J.m_random() * 100.0), L_GameTown2.libStudy())) else 0.0))
	J.si(L_GameData.S.get("kills"), name, _t3)
	var n = _t3
	var _f4 = func(at = null):
		return (J.ge(n, at) if J.t(J.lt(n0, at)) else J.lt(n0, at))
	var hit_ = _f4
	if J.t(J.fcall(hit_, [L_GameData.KNOW_AT])):
		L_GamePlayer.notify((("Bestiary: you have studied " + J.s(name)) + ". Its drop table is now known."), "ok")
	for x_1 in J.iter(L_GameData.masteryRungs(name)):
		if (J.eq(J.g((x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t")), "id"), "ledgered") and J.t(J.fcall(hit_, [(x_1.get("at") if x_1 is Dictionary else J.g(x_1, "at"))]))):
			L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("ledger") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "ledger")), "a page Ledgered")
	for x_2 in J.iter(L_GameData.masteryRungs(name)):
		if ((not J.eq(J.g((x_2.get("t") if x_2 is Dictionary else J.g(x_2, "t")), "id"), "studied")) and J.t(J.fcall(hit_, [(x_2.get("at") if x_2 is Dictionary else J.g(x_2, "at"))]))):
			L_GamePlayer.notify((((((("Mastery: " + J.s(name)) + " is now ") + J.s(J.g((x_2.get("t") if x_2 is Dictionary else J.g(x_2, "t")), "name"))) + ". ") + J.s(L_GameData.masteryGives((x_2.get("t") if x_2 is Dictionary else J.g(x_2, "t"))))) + "."), "ok")

static func killPowers():
	var P_ = L_GameData.S.get("player")
	if J.t(L_GameData.hasFlag("soulharvest")):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 10.0)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 10.0)]))
		L_GameMakes.refund()
	if J.t(L_GameData.hasFlag("censer")):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 10.0)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 10.0)]))
		healAlly(P_, J.m_round((J.n(L_GamePlayer.pMax()) * 0.05)))

static func checkDeaths():
	var r = L_GameData.S.get("run")
	for e in J.iter((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))):
		if (not J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) or J.t((e.get("dead") if e is Dictionary else J.g(e, "dead")))):
			continue
		if J.t((e.get("echo") if e is Dictionary else J.g(e, "echo"))):
			L_GameAbbey.echoFades(e)
			continue
		if J.t((e.get("risen") if e is Dictionary else J.g(e, "risen"))):
			if e is Dictionary: e["dead"] = true
			else: J.sk(e, "dead", true)
			L_GameKits.kitDeath(e)
			L_GameBossKits.bossFoeDies(e)
			J.mc_push((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), L_GameGateRules.corpseOf(e))
			J.fcall(log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " falls again.")])
			L_Fx.fxe("death", e)
			continue
		if e is Dictionary: e["dead"] = true
		else: J.sk(e, "dead", true)
		var _o1 = r
		var _t2 = J.n((_o1.get("kills") if _o1 is Dictionary else J.g(_o1, "kills")))
		if _o1 is Dictionary: _o1["kills"] = _t2 + 1.0
		else: J.sk(_o1, "kills", _t2 + 1.0)
		var _o3 = L_GameData.S.get("quest")
		var _t4 = J.n((_o3.get("kills") if _o3 is Dictionary else J.g(_o3, "kills")))
		if _o3 is Dictionary: _o3["kills"] = _t4 + 1.0
		else: J.sk(_o3, "kills", _t4 + 1.0)
		L_GameArmy.minionKill(HITTER, e)
		L_GameKits.kitDeath(e)
		L_GameBossKits.bossFoeDies(e)
		L_GameBuilds.pestDeath(e)
		L_GamePhyl.formDeath(e)
		if (J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.t((e.get("elite") if e is Dictionary else J.g(e, "elite")))):
			L_GamePhasesTown.gainSoul()
		if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))):
			L_GamePlayer.tally("bosses")
			if r is Dictionary: r["bossK"] = (e.get("name") if e is Dictionary else J.g(e, "name"))
			else: J.sk(r, "bossK", (e.get("name") if e is Dictionary else J.g(e, "name")))
		if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))):
			L_GamePlayer.tally("elites")
		studyFoe((e.get("base") if e is Dictionary else J.g(e, "base")), L_GameAsc.ascStudy(e))
		var _o5 = r
		var _t6 = J.add((_o5.get("pending") if _o5 is Dictionary else J.g(_o5, "pending")), J.m_round((J.n(killXp(e)) * J.n(L_GameCollection.inscBossXp(e)))))
		if _o5 is Dictionary: _o5["pending"] = _t6
		else: J.sk(_o5, "pending", _t6)
		if not J.t((e.get("stash") if e is Dictionary else J.g(e, "stash"))):
			J.mcall((r.get("loot") if r is Dictionary else J.g(r, "loot")), "push", J.concat_all([J.to_array(L_GameData.rollDrops(e))]))
		L_GameSkillsMarket.killLoot(e, r)
		killPowers()
		L_GameProgression.capKill(e)
		L_GamePantheon.faithKill(e, r)
		L_GameBuilds.runeDrop(e, r)
		L_GameNemesis.nemSlain(e, r)
		if ((not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))) and not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) and J.t(L_GameRift.sigBody())):
			var c = L_GameGateRules.corpseOf(e)
			if J.t((e.get("stash") if e is Dictionary else J.g(e, "stash"))):
				L_GameRivalTrials.rivalReclaim(e, c)
			J.mc_push((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), c)
			L_GameBuilds.longNameRise(e, r)
		if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))):
			L_GameFaithStory.bossSpeaks(e, "bye")
		J.fcall(log_, [((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " is beaten.") if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " falls."))])
		J.fcall(L_Scenes.sfx, ["kill"])
		L_Fx.fxe("death", e)
		var page = ("secret" if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else (("warden" if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else "boss") if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else ("elite" if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else null)))
		if (((page is Array or page is Dictionary or (page and page == page)) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))):
			L_GameFaithStory.findPage(page, r)
		if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))):
			slaySecret(e, r)
		if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))):
			if J.t((e.get("rsiege") if e is Dictionary else J.g(e, "rsiege"))):
				L_GameRivalArc.rivalSiegeDown(e, r)
			else:
				if J.t((e.get("reck") if e is Dictionary else J.g(e, "reck"))):
					L_GameRivalArc.reckDown(e, r)
				else:
					L_GameRivalTrials.rivalBeaten(e, r)
		if J.t(L_GameGateRules.hasRunMod("volatile")):
			L_GameGateRules.volatileBurst(e)
		if J.t(L_GamePhasesTown.hasAff(e, "splitting")):
			L_GamePhasesTown.splitFoe(e)

static func _trait(m, t: String) -> bool:
	return J.t(L_GameSkillsMarket.hasTrait(m, t))

static func _wounded(u: Dictionary, k: String) -> bool:   # does it bleed wound k?
	return J.t(u.get("dots")) and J.t(u["dots"].get(k))

static func minionOnHit(m = null, tg = null) -> String:   # what a minion's traits do with a hit, in words for the log (the rolls keep this order)
	var up := J.gt(tg.get("hp"), 0.0)
	var x := ""
	if not up:
		if _trait(m, "plaguebearer"): x = J.s(plagueJump(tg))
		if _trait(m, "shatterwrought"): m["swt"] = not J.t(m.get("swt"))
		return x
	var atk := J.n(m.get("atk"))
	if _trait(m, "venom"):
		L_GameGateRules.addDot(tg, "poison", atk * 0.15 * L_GameData.pierceMul(0.5), 3.0)
		L_GamePlayer.tally("poisoned")
		x += " and poisons it"
	if _trait(m, "necrotic"):
		L_GameGateRules.addDot(tg, "blight", atk * 0.1 * L_GameData.pierceMul(0.5), 2.0)
		if _wounded(tg, "blight"): x += " and blights it"
	var chance := J.n(L_GameGateRules.ST_CH) if _trait(m, "crushing") else 0.0
	if J.eq(m.get("role"), "vanguard"): chance += J.n(L_GameGateRules.VAN_SUNDER)
	if _trait(m, "glaciermaul") and L_GameGateRules.hasSt(tg, "chilled") or chance != 0.0 and J.m_random() < chance:
		if L_GameGateRules.addSt(tg, "sundered", 2.0): x += " and sunders it"
	if _trait(m, "hexing") and J.m_random() < J.n(L_GameGateRules.ST_CH) and L_GameGateRules.addSt(tg, "hexed", 2.0): x += " and hexes it"
	if _trait(m, "witchrot"):
		if L_GameGateRules.hasSt(tg, "hexed"): L_GameGateRules.addDot(tg, "blight", atk * 0.1 * L_GameData.pierceMul(0.5), 2.0)
		elif _wounded(tg, "blight") and L_GameGateRules.addSt(tg, "hexed", 2.0): x += " and hexes it"
	var frost := false   # shatterwrought takes turns: frost, then fire, with no roll
	var turns := _trait(m, "shatterwrought")
	if turns:
		frost = not J.t(m.get("swt"))
		m["swt"] = frost
	if _trait(m, "rimeborn") and (frost if turns else J.m_random() < J.n(L_GameGateRules.RIME_CH)):
		if L_GameGateRules.addSt(tg, "chilled", 2.0): x += " and chills it"
	if _trait(m, "cinderborn"):
		var burns: bool = not frost if turns else J.m_random() < J.n(L_GameGateRules.CINDER_CH)
		if burns or _trait(m, "pyreheart") and J.n(m.get("hp")) < J.n(m.get("maxHp")) / 2.0:
			L_GameGateRules.addDot(tg, "burn", atk * J.n(L_GameGateRules.CINDER_K) * L_GameData.pierceMul(0.5), 2.0)
			if _wounded(tg, "burn"): x += " and burns it"
	return x

static func plagueJump(tg = null):
	var d = ((tg.get("dots") if tg is Dictionary else J.g(tg, "dots")) if J.t((tg.get("dots") if tg is Dictionary else J.g(tg, "dots"))) else {})
	var _f1 = func(x = null):
		return (not J.eq(x, tg))
	var o = J.mc_filter(liveFoes(), _f1)
	if (not J.t((float(o.size()) if o is Array else J.length_(o))) or not (J.t((d.get("poison") if d is Dictionary else J.g(d, "poison"))) or J.t((d.get("blight") if d is Dictionary else J.g(d, "blight"))))):
		return ""
	var to = L_GameData.pick(o)
	for k in J.iter(["poison", "blight"]):
		if J.t(J.gi(d, k)):
			L_GameGateRules.addDot(to, k, J.g(J.gi(d, k), "d"), J.g(J.gi(d, k), "t"))
	return (" and its plague jumps to " + J.s((to.get("name") if to is Dictionary else J.g(to, "name"))))

static func breakK(m = null, tg = null):
	return ((1.25 if (J.t(L_GameSkillsMarket.hasTrait(m, "bonebreaker")) and J.t(L_GameGateRules.hasSt(tg, "sundered"))) else 1.0) * J.n(L_GameAbbey.bondEchoK(m, tg)) * L_GameMakes.hit_k(m, tg) * L_GameKeep.hit_k(m))

static func mCritCh(m = null):
	return J.add(J.add(J.add((0.25 if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "striker") else 0.0), L_GameValley.mistCrit()), (L_GameFaithStory.BLOOD_OATH if J.t(L_GameFaithStory.hasMod("gravepact", "a")) else 0.0)), L_GameSkillsMarket.markV(m, "marksman"))

static func blurCrit(m = null):
	var _t1 = L_GameSkillsMarket.hasTrait(m, "blur")
	return (J.lt(J.m_random(), mCritCh(m)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func currentTarget():
	var r = L_GameData.S.get("run")
	var _f1 = func(e = null):
		return (L_GameKits.reachable(e) if J.t(J.eq((e.get("id") if e is Dictionary else J.g(e, "id")), (r.get("target") if r is Dictionary else J.g(r, "target")))) else J.eq((e.get("id") if e is Dictionary else J.g(e, "id")), (r.get("target") if r is Dictionary else J.g(r, "target"))))
	var t = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)
	if not (t is Array or t is Dictionary or (t and t == t)):
		var _t2 = J.mc_find(liveFoes(), J.fv(L_GameKits.reachable))
		t = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.gi(liveFoes(), 0.0))
		if r is Dictionary: r["target"] = ((t.get("id") if t is Dictionary else J.g(t, "id")) if (t is Array or t is Dictionary or (t and t == t)) else null)
		else: J.sk(r, "target", ((t.get("id") if t is Dictionary else J.g(t, "id")) if (t is Array or t is Dictionary or (t and t == t)) else null))
	return (t if (t is Array or t is Dictionary or (t and t == t)) else null)

static func setTarget(id = null):
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id)
	var e = (J.mc_find(J.g(L_GameData.S.get("run"), "enemies"), _f1) if J.t(L_GameData.S.get("run")) else L_GameData.S.get("run"))
	if ((e is Array or e is Dictionary or (e and e == e)) and J.t(L_GameKits.reachable(e))):
		J.sk(L_GameData.S.get("run"), "target", id)

## A press in a fight: your blow, then the army, then the foes, then the end of the round.
static func act(kind = null):
	if (not J.eq(L_GameData.S.get("mode"), "battle")):
		return null
	if L_GameTurns.on:
		return L_GameTurns.act(kind)
	L_GamePlaylog.plogAct(kind)
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	if r is Dictionary: r["fx"] = {}
	else: J.sk(r, "fx", {})
	if not your_turn(kind) or not army_turns():
		return null
	L_GamePhasesTown.checkPhase()
	L_GameBossKits.bossRoomTurn()
	var hpBefore = (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))
	if foes_turns():
		round_end(hpBefore)

## Your blow: whatever you press. False when it could not be done, or nobody is left to fight.
static func your_turn(kind) -> bool:
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	var t = currentTarget()
	if not (t is Array or t is Dictionary or (t and t == t)):
		return false
	HITTER = P_
	if (kind is String and kind == "strike"):
		var d = J.fcall(hit, [((((J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.pierceMul(L_GamePlayer.strPen()))) * (1.0 + (0.1 * J.n(L_GameData.sk("edge"))))) * J.n(L_GameGateRules.hexK(P_))) * J.n(L_GameCollection.inscHero()))])
		var crit = J.lt(J.m_random(), L_GamePlayer.critChance())
		if (crit is Array or crit is Dictionary or (crit and crit == crit)):
			d = J.m_round((J.n(d) * J.n(J.add(1.8, L_GameScars.scarCrit()))))
			L_GamePlayer.tally("crits")
		if (J.t(L_GameData.hasFlag("execute")) and J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 0.35))):
			d = J.m_round((J.n(d) * 1.5))
		var fb = L_GameGateRules.frozenChilled(t)
		if (fb is Array or fb is Dictionary or (fb and fb == fb)):
			d = J.m_round((J.n(d) * J.n(L_GameGateRules.FROSTBREAK)))
		var sk_ = L_GameSpirit.soStrikeK(t)
		if (not (sk_ is float and sk_ == 1.0)):
			d = J.m_round((J.n(d) * J.n(sk_)))
		hurtFoe(t, d)
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add(J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 3.0), L_GameResearch.rsStrikeMana())])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add(J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 3.0), L_GameResearch.rsStrikeMana())]))
		L_GameSpirit.soStrikeAfter(t, d)
		if J.t(L_GameFaithStory.hasMod("edge", "b")):
			healAlly(P_, J.m_round((J.n(d) * 0.1)))
			L_GameGateRules.addDot(t, "bleed", (J.n(d) * J.n(L_GameFaithStory.BLOODLET)), 2.0)
		if ((crit is Array or crit is Dictionary or (crit and crit == crit)) and J.t(L_GameFaithStory.hasMod("edge", "a"))):
			L_GameGateRules.addSt(t, "sundered", 2.0)
		J.fcall(log_, [((((("You strike " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d)) + (" (crit)" if (crit is Array or crit is Dictionary or (crit and crit == crit)) else "")) + ". +3 mana.")])
		L_Fx.fxe("strike", t, ({"crit": 1.0} if (crit is Array or crit is Dictionary or (crit and crit == crit)) else null))
		if ((fb is Array or fb is Dictionary or (fb and fb == fb)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
			L_GameGateRules.frostbreak(t)
		L_GamePhyl.formStrike(t, d)
		if J.t(L_GameData.hasFlag("echo")): L_GameMakes.echo(t)
		if J.t(L_GameData.hasFlag("hellfire")):
			for o in J.iter(liveFoes()):
				if (not J.eq(o, t)):
					hurtFoe(o, J.m_round((J.n(d) * 0.4)))
		else:
			if J.t(L_GameData.hasFlag("cleave")):
				var _f1 = func(x = null):
					return (not J.eq(x, t))
				var o_1 = J.mc_filter(liveFoes(), _f1)
				if J.t((float(o_1.size()) if o_1 is Array else J.length_(o_1))):
					var arc = L_GameData.pick(o_1)
					hurtFoe(arc, J.m_round((J.n(d) * 0.6)))
					L_GameMakes.struck(arc)
		L_GameMakes.struck(t, true)
	else:
		if (kind is String and kind == "siphon"):
			if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameFaithStory.siphonCost()):
				return false
			var _o2 = P_
			var _t3 = (J.n((_o2.get("mana") if _o2 is Dictionary else J.g(_o2, "mana"))) - J.n(L_GameFaithStory.siphonCost()))
			if _o2 is Dictionary: _o2["mana"] = _t3
			else: J.sk(_o2, "mana", _t3)
			var sb = J.m_round((J.n(L_GameFaithStory.siphonCost()) * J.n(L_GameSpirit.soSiph())))
			if J.gt(sb, 0.0):
				if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), sb)])
				else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), sb)]))
			var low = J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * J.n(L_GamePhasesTown.SIPHON_LOW)))
			var d_1 = J.fcall(hit, [(((((((J.n(L_GamePlayer.pSiph()) * J.n(L_GameData.pierceMul(L_GamePhasesTown.SIPHON_PIERCE))) * J.n(L_GameGateRules.hexK(P_))) * J.n(L_GameGateRules.shadowK())) * J.n(L_GamePantheon.faithSiph())) * J.n(L_GameCollection.inscHero())) * J.n(L_GamePhyl.formSiphK())) * J.n(L_GameResearch.rsSiph()))])
			if (low is Array or low is Dictionary or (low and low == low)):
				d_1 = (J.n(d_1) * 2.0)
			L_GamePantheon.deed("choir", 1.0)
			L_GameAbbey.SIPHONING = true
			hurtFoe(t, d_1, "shad")
			L_GameAbbey.SIPHONING = false
			L_GamePhyl.formSiphon(t, d_1)
			if J.t(L_GameData.hasFlag("echo")): L_GameMakes.echo(t)
			if J.t(L_GameData.hasFlag("chorus")):
				for o_2 in J.iter(liveFoes()):
					if (not J.eq(o_2, t)):
						hurtFoe(o_2, J.m_round((J.n(d_1) * 0.5)), "shad")
			var h = healAlly(P_, J.m_round(((J.n(d_1) * J.n((L_GamePhasesTown.SIPHON_HEAL_LD if J.t(L_GameData.hasFlag("lifedrain")) else L_GamePhasesTown.SIPHON_HEAL))) * J.n(L_GameScars.scarSiph()))))
			var got = L_GamePhasesTown.gainSoul()
			J.fcall(log_, [((((((("Soul Siphon " + ("devours " if (low is Array or low is Dictionary or (low and low == low)) else "drains ")) + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d_1)) + ((", you recover " + J.s(h)) if (h is Array or h is Dictionary or (h and h == h)) else "")) + (((((" and harvest a Soul (" + J.s(J.g(L_GameData.S.get("run"), "souls"))) + "/") + J.s(L_GameAsc.ultCost())) + ")") if (got is Array or got is Dictionary or (got and got == got)) else "")) + ".")])
			L_Fx.fxe("siphon", t)
		else:
			if (kind is String and kind == "ward"):
				if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0):
					return false
				var _o4 = P_
				var _t5 = (J.n((_o4.get("mana") if _o4 is Dictionary else J.g(_o4, "mana"))) - 6.0)
				if _o4 is Dictionary: _o4["mana"] = _t5
				else: J.sk(_o4, "mana", _t5)
				J.del(r, "conf")
				r["warded"] = r.get("turn")
				var w = J.m_round((J.n(L_GamePlayer.pWard()) * J.n(L_GameBossKits.smokeK())))
				if P_ is Dictionary: P_["shield"] = J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)])
				else: J.sk(P_, "shield", J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)]))
				mark("p", 0.0, 0.0)
				J.fcall(log_, [(("Bone Ward raised. You hold " + J.s((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")))) + " ward.")])
				L_GameMakes.warded()
				L_Fx.fxe("ward", P_)
			else:
				if J.mc_startsWith(kind, "sk:"):
					SKILLHIT = 1.0
					var done = L_GameSkillsMarket.useSkill(J.mc_slice(kind, 3.0), t)
					SKILLHIT = null
					if not (done is Array or done is Dictionary or (done and done == done)):
						return false
				else:
					if (kind is String and kind == "ult"):
						if not J.t(L_GamePhasesTown.useUlt(t)):
							return false
					else:
						if (kind is String and kind == "apo"):
							if not J.t(L_GamePhyl.useApo()):
								return false
						else:
							if J.mc_startsWith(kind, "ma:"):
								var res = L_GameArmy.useActive(J.n(J.mc_slice(kind, 3.0)))
								if not (res is Array or res is Dictionary or (res and res == res)):
									return false
								if (res is String and res == "free"):
									if (J.eq(L_GameData.S.get("mode"), "battle") and not J.t(J.length_(liveFoes()))):
										roomWon()
									return false
							else:
								if J.mc_startsWith(kind, "pot:"):
									if not J.t(L_GameSkillsMarket.drink(J.mc_slice(kind, 4.0))):
										return false
								else:
									if (kind is String and kind == "guard"):
										if not J.t(L_GameFaithStory.guard()):
											return false
									else:
										return false
	J.fcall(L_Scenes.sfx, [("strike" if (kind is String and kind == "strike") else ("guard" if (kind is String and kind == "guard") else ("heal" if J.mc_startsWith(kind, "pot:") else "skill")))])
	L_GameAbbey.hungerAct()
	checkDeaths()
	if J.mc_startsWith(kind, "sk:"): L_GameKeep.cast()
	if _all_down(r): return false
	return true

## All of your dead, in the order of the army. False when nobody is left to fight.
static func army_turns() -> bool:
	var r = L_GameData.S.get("run")
	for m in J.iter(L_GameData.S.get("army")):
		if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			continue
		if not J.t(J.length_(liveFoes())):
			break
		if not minion_turn(m):
			break
	if r is Dictionary: r["focus"] = false
	else: J.sk(r, "focus", false)
	if r is Dictionary: r["execute"] = false
	else: J.sk(r, "execute", false)
	HITTER = null
	if _all_down(r): return false
	return true

## One of your dead takes its turn. False when it finds nobody to strike, so no other would.
## heal, by (L_GameTurns only): whom a mender mends (false: nobody), and who strikes for the wearer of the Pale circlet.
static func minion_turn(m, heal = null, by = null) -> bool:
	var r = L_GameData.S.get("run")
	if J.t(L_GameBossKits.lockedNow(m)):
		return true
	HITTER = m
	if not (L_GameTurns.on and (J.t(r.get("focus")) or J.t(r.get("execute")))) and L_GameKeep.order(m, by):
		return true
	if (J.gt((r.get("cloud") if r is Dictionary else J.g(r, "cloud")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) and J.lt(J.m_random(), L_GameBossKits.BK_CLOUD)):
		J.fcall(log_, [(J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " swings blind in the Swarm Cloud.")])
		return true
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "mender"):
		var _f6 = func(a = null):
			return (J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), (J.n((L_GamePlayer.pMax() if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) * 0.85)) if J.t(J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) else J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0))
		var _f7 = func(a_1 = null, b = null):
			return (J.div(J.n((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp"))), J.n((L_GamePlayer.pMax() if J.eq((a_1.get("id") if a_1 is Dictionary else J.g(a_1, "id")), "p") else (a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((L_GamePlayer.pMax() if J.eq((b.get("id") if b is Dictionary else J.g(b, "id")), "p") else (b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))))))
		var hurt = J.gi(J.mc_sort(J.mc_filter(allies(), _f6), _f7), 0.0) if heal == null else (heal if heal is Dictionary else null)
		if (hurt is Array or hurt is Dictionary or (hurt and hurt == hurt)):
			var h_1 = healAlly(hurt, J.m_round((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * 0.9) * J.n(L_GameData.rnd(0.9, 1.1))) * J.n(L_GameArmy.healK(m)))))
			L_GameArmy.specHeal(m, hurt)
			J.fcall(log_, [(((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " mends ") + J.s(("you" if J.eq((hurt.get("id") if hurt is Dictionary else J.g(hurt, "id")), "p") else ("itself" if J.eq(hurt, m) else nameOf(hurt))))) + " for ") + J.s(h_1)) + "."), "ok"])
			L_GameSkillsMarket.markHeal(m, hurt, h_1)
			return true
	var tg = L_GameGateRules.minionTarget(m)
	if not (tg is Array or tg is Dictionary or (tg and tg == tg)):
		return false
	var _t8 = ((r.get("execute") if r is Dictionary else J.g(r, "execute")) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper")) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper"))
	var _t9 = (L_GameGateRules.hasSt(tg, "sundered") if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	var breach = (J.gt(L_GameData.foeArmor(), 0.0) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
	var d_2 = J.fcall(hit, [(((((((((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameWx.wxSun(m))) * J.n((L_GameData.pierceMul(1.0) if (breach is Array or breach is Dictionary or (breach and breach == breach)) else L_GameData.dmgMul()))) * J.n(((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0) else 1.0))) * (2.0 if ((J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper") and J.t((r.get("execute") if r is Dictionary else J.g(r, "execute")))) and (J.lt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), (J.n((tg.get("maxHp") if tg is Dictionary else J.g(tg, "maxHp"))) * J.n(L_GameArmy.execAt(m)))) or (L_GameTurns.on and L_GameGateRules.hasSt(tg, "sundered")))) else 1.0)) * (1.4 if (J.t(L_GameSkillsMarket.hasTrait(m, "wrathful")) and J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.div(J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))), 2.0))) else 1.0)) * J.n(L_GameGateRules.hexK(m))) * J.n(L_GameGateRules.rowK(m))) * J.n((J.add(1.0, L_GameSkillsMarket.markV(m, "butcher")) if J.lt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), (J.n((tg.get("maxHp") if tg is Dictionary else J.g(tg, "maxHp"))) * J.n(L_GameSkillsMarket.BUTCHER_LOW))) else 1.0))) * J.n(breakK(m, tg))) * J.n(L_GameKits.echoDmg(m, tg))) * J.n(L_GameArmy.mfDmg(m, tg)))])
	var cc = J.add(mCritCh(m), L_GameArmy.duelK(m, tg))
	var _t10 = ((r.get("focus") if r is Dictionary else J.g(r, "focus")) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "striker")) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "striker"))
	if J.t(_t10) and not L_GameTurns.sure(tg): _t10 = false
	var crit_1 = (_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else (J.lt(J.m_random(), cc) if J.t(J.gt(cc, 0.0)) else J.gt(cc, 0.0)))
	if (crit_1 is Array or crit_1 is Dictionary or (crit_1 and crit_1 == crit_1)):
		d_2 = J.m_round((J.n(d_2) * 1.8))
		L_GamePlayer.tally("crits")
	d_2 = L_GameKeep.share(m, d_2)
	var mt = L_GameData.minionType(m)
	KILL = ("exec" if (J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper") and J.t((r.get("execute") if r is Dictionary else J.g(r, "execute")))) else null)
	hurtFoe(tg, d_2, mt)
	KILL = null
	L_GameBuilds.runeLeech(m, d_2)
	L_Fx.fxe("mhit", tg, {"by": fxKey(m)})
	if ((((crit_1 is Array or crit_1 is Dictionary or (crit_1 and crit_1 == crit_1)) and J.t((r.get("focus") if r is Dictionary else J.g(r, "focus")))) and J.t((tg.get("charging") if tg is Dictionary else J.g(tg, "charging")))) and J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)) and L_GameTurns.breaks(m):
		L_GamePhasesTown.breakCharge(tg, (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + "'s focused strike breaks ") + J.s(L_GameSkillsMarket.theName((tg.get("name") if tg is Dictionary else J.g(tg, "name"))))) + "'s focus."))
	var extra = (J.s(J.add(J.add(J.add(minionOnHit(m, tg), L_GameKits.echoHit(m, tg)), L_GameArmy.mfHit(m, tg, d_2, mt)), L_GameArmy.specHit(m, tg, d_2, mt))) + J.mc_replace(L_GameKits.kitReflect(tg, m, d_2), J.re("( and \\w+ it)(.*?)\\1", "g"), "$1$2"))
	if (J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper") and J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) and not (L_GameTurns.on and J.t(r.get("execute"))):
		var _f11 = func(x_1 = null):
			return (L_GameKits.reachable(x_1) if J.t((not J.eq(x_1, tg))) else (not J.eq(x_1, tg)))
		var o_3 = J.mc_filter(liveFoes(), _f11)
		if J.t((float(o_3.size()) if o_3 is Array else J.length_(o_3))):
			var o2 = L_GameData.pick(o_3)
			var d2_1 = J.m_round((J.n(d_2) * 0.5))
			hurtFoe(o2, d2_1, mt)
			extra = (J.s(extra) + (((" and cleaves " + J.s((o2.get("name") if o2 is Dictionary else J.g(o2, "name")))) + " for ") + J.s(d2_1)))
	if (((J.t(L_GameSkillsMarket.hasTrait(m, "frenzied")) and J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)) and J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) and (J.m_random() < 0.2)):
		var d3 = J.fcall(hit, [((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameData.dmgMul())) * J.n(((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0) else 1.0))) * J.n(L_GameGateRules.rowK(m))) * J.n(breakK(m, tg)))])
		var c3 = blurCrit(m)
		if (c3 is Array or c3 is Dictionary or (c3 and c3 == c3)):
			d3 = J.m_round((J.n(d3) * 1.8))
		hurtFoe(tg, d3, mt)
		d_2 = J.add(d_2, d3)
		extra = (J.s(extra) + ((", then strikes again for " + J.s(d3)) + (" (crit)" if (c3 is Array or c3 is Dictionary or (c3 and c3 == c3)) else "")))
		if J.t(L_GameSkillsMarket.hasTrait(m, "blur")):
			extra = J.add(extra, minionOnHit(m, tg))
	if J.t(L_GameSkillsMarket.hasTrait(m, "leech")):
		var h_2 = healAlly(m, J.m_round((J.n(d_2) * ((0.5 * J.n(L_GamePhyl.formFiendK())) if (J.t(L_GameSkillsMarket.hasTrait(m, "bloodfiend")) and J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.div(J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))), 2.0))) else 0.25))))
		if (h_2 is Array or h_2 is Dictionary or (h_2 and h_2 == h_2)):
			extra = (J.s(extra) + ((" and drinks " + J.s(h_2)) + " HP"))
	J.fcall(log_, [(((((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " hits ") + J.s((tg.get("name") if tg is Dictionary else J.g(tg, "name")))) + " for ") + J.s(d_2)) + (" (crit)" if (crit_1 is Array or crit_1 is Dictionary or (crit_1 and crit_1 == crit_1)) else "")) + J.s(extra)) + ".")])
	if (breach is Array or breach is Dictionary or (breach and breach == breach)):
		L_GameGateRules.combo("breach", tg, (("Breach: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " cuts through the cracked armor."))
	L_GameSkillsMarket.markHit(m, tg, d_2)
	L_GameKeep.landed(m, tg, d_2, mt)
	checkDeaths()
	L_GameKeep.again(m, tg)
	return true

const NEXT := 0   # what foe_turn answers: the next one acts
const STOP := 1   # there is nobody it could strike
const OVER := 2   # you have fallen

## All the foes, as they stand. False when you have fallen.
static func foes_turns() -> bool:
	for e in J.iter(liveFoes()):
		if J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0):
			continue
		var how := foe_turn(e)
		if how == OVER: return false
		if how == STOP: break
	return true

## One foe takes its turn.
static func foe_turn(e) -> int:
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	HITTER = null
	L_GameFights.pgLift(e)
	var alive = J.mc_filter(allies(), J.fv(L_GameBossKits.hittable))
	if not J.t((float(alive.size()) if alive is Array else J.length_(alive))):
		return STOP
	if J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0):
		J.del(e, "it")
		J.del(e, "burrow")
		var _o12 = e
		var _t13 = J.n((_o12.get("stun") if _o12 is Dictionary else J.g(_o12, "stun")))
		if _o12 is Dictionary: _o12["stun"] = _t13 + -1.0
		else: J.sk(_o12, "stun", _t13 + -1.0)
		if e is Dictionary: e["froze"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
		else: J.sk(e, "froze", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
		if J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))):
			L_GamePhasesTown.breakCharge(e, (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " is frozen. The frost breaks its focus and"))
		else:
			J.fcall(log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " is frozen and cannot act."), "ok"])
		return NEXT
	if (J.t((e.get("abil") if e is Dictionary else J.g(e, "abil"))) and J.t(L_GameGateRules.bossTurn(e))):
		if (J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) and J.t(L_GameGateRules.playerFalls())):
			return OVER
		checkDeaths()
		return NEXT
	if not J.t(L_GameGateRules.intentOk(e)):
		L_GameGateRules.rollIntent(e)
	var it = (e.get("it") if e is Dictionary else J.g(e, "it"))
	J.del(e, "it")
	if not (it is Array or it is Dictionary or (it and it == it)):
		return NEXT
	if J.t(L_GameKits.kitAct(e, it)):
		checkDeaths()
		return NEXT
	if J.t((it.get("sf") if it is Dictionary else J.g(it, "sf"))):
		J.del(e, "burrow")
		J.fcall(log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " surfaces."), "bad"])
	if J.t((it.get("amb") if it is Dictionary else J.g(it, "amb"))):
		if e is Dictionary: e["ambU"] = 1.0
		else: J.sk(e, "ambU", 1.0)
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "heal"):
		var _f14 = func(x_2 = null):
			return J.eq((x_2.get("id") if x_2 is Dictionary else J.g(x_2, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var hurt_1 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f14)
		if (hurt_1 is Array or hurt_1 is Dictionary or (hurt_1 and hurt_1 == hurt_1)):
			var h_3 = J.m_min_v([J.m_round((((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.9) * (1.0 - J.n(L_GameData.foeArmor()))) * J.n(L_GameGateRules.blightK(hurt_1))) * L_GameTurns.weary()), (J.n((hurt_1.get("maxHp") if hurt_1 is Dictionary else J.g(hurt_1, "maxHp"))) - J.n((hurt_1.get("hp") if hurt_1 is Dictionary else J.g(hurt_1, "hp"))))])
			var _o15 = hurt_1
			var _t16 = J.add((_o15.get("hp") if _o15 is Dictionary else J.g(_o15, "hp")), h_3)
			if _o15 is Dictionary: _o15["hp"] = _t16
			else: J.sk(_o15, "hp", _t16)
			if (J.t(L_GameProgression.pactOn("regen")) and (J.t((hurt_1.get("dots") if hurt_1 is Dictionary else J.g(hurt_1, "dots"))) or J.t((hurt_1.get("st") if hurt_1 is Dictionary else J.g(hurt_1, "st"))))):
				J.del(hurt_1, "dots")
				J.del(hurt_1, "st")
				J.fcall(log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " mends ") + J.s((hurt_1.get("name") if hurt_1 is Dictionary else J.g(hurt_1, "name")))) + " and knits its wounds shut.")])
				return NEXT
			J.fcall(log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " mends ") + J.s((hurt_1.get("name") if hurt_1 is Dictionary else J.g(hurt_1, "name")))) + ".")])
			return NEXT
	var _f17 = func(a_2 = null):
		return J.eq(fxKey(a_2), (it.get("t") if it is Dictionary else J.g(it, "t")))
	var _t18 = J.mc_find(alive, _f17)
	var tg_1 = (_t18 if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else L_GameGateRules.foeTarget(L_GameGateRules.foeReach(e, alive)))
	if (J.t((it.get("bw") if it is Dictionary else J.g(it, "bw"))) and J.eq(fxKey(tg_1), (it.get("t") if it is Dictionary else J.g(it, "t")))):
		J.fcall(log_, [(((("Bulwark: " + J.s((tg_1.get("nick") if tg_1 is Dictionary else J.g(tg_1, "nick")))) + " intercepts ") + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + "'s blow."), "ok"])
	if (J.eq(L_GameGateRules.omen(), "eclipse") and J.lt(J.m_random(), L_GameGateRules.ECLIPSE_MISS)):
		J.fcall(log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " misses ") + J.s(("you" if J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") else nameOf(tg_1)))) + " in the dark."), "ok"])
		return NEXT
	var d_3 = J.fcall(hit, [((((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameData.enrage(e))) * (1.6 if (J.t(L_GamePhasesTown.hasAff(e, "enraged")) and J.lt((e.get("hp") if e is Dictionary else J.g(e, "hp")), J.div(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))), 2.0))) else 1.0)) * J.n(L_GameGateRules.hexK(e))) * J.n(L_GameKits.kitAtk(e, it)))])
	var crit_2 = (J.lt(J.m_random(), L_GameGateRules.foeCrit()) if J.t(J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker")) else J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker"))
	if ((crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)) and J.t(L_GameGateRules.hasSt(e, "hexed"))):
		crit_2 = false
		L_GameGateRules.combo("fizzle", e, (("Fizzle: the hex spoils " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + "'s killing blow."))
	if (((crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)) and J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p")) and J.t(L_GameFaithStory.hasMod("calcify", "a"))):
		crit_2 = false
	if (crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)):
		d_3 = J.m_round((J.n(d_3) * 1.8))
	var gv = L_GameFaithStory.guardBlow(tg_1, d_3)
	if (gv is Array or gv is Dictionary or (gv and gv == gv)):
		tg_1 = gv
		d_3 = J.m_round((J.n(d_3) * J.n(L_GameFaithStory.SB_TAKE)))
	var kb := L_GameKeep.blow(e, tg_1, d_3)
	tg_1 = kb[0]
	d_3 = kb[1]
	BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": ("crit" if (crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)) else "hit")}
	SAP = L_GameKits.hasKit(e, "sapper")
	var felt = blowOn(tg_1, d_3, L_GameData.foeHitType(e))   # what the log says: the blow as it lands, before a ward
	var had := J.n(J.g(tg_1, "hp"))
	hurtAlly(tg_1, d_3, L_GameData.foeHitType(e))
	SAP = false
	BLOW = null
	L_Fx.fxe("hurt", tg_1, {"crit": (1.0 if (crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)) else 0.0), "by": (e.get("id") if e is Dictionary else J.g(e, "id"))})
	if (crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)):
		L_GameGateRules.addDot(tg_1, "bleed", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n((L_GameProgression.PACT_CLAW_BLEED if J.t(L_GameProgression.pactOn("claws")) else 0.3))), (L_GameProgression.PACT_CLAW_T if J.t(L_GameProgression.pactOn("claws")) else 2.0))
	if J.t(L_GamePhasesTown.hasAff(e, "vampiric")):
		var h_4 = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n(d_3) * 0.4) * J.n(L_GameGateRules.blightK(e))))])
		if J.gt(h_4, 0.0):
			var _o19 = e
			var _t20 = J.add((_o19.get("hp") if _o19 is Dictionary else J.g(_o19, "hp")), h_4)
			if _o19 is Dictionary: _o19["hp"] = _t20
			else: J.sk(_o19, "hp", _t20)
			mark(e, 0.0, h_4)
	if J.gt(J.g(e, "never"), 1.0): d_3 = minf(J.n(d_3), had)   # from here on d_3 is only what returns to him: in his shortened fight no more than the health it found
	var ex = J.add(J.add(L_GameGateRules.foeOnHit(e, tg_1), L_GameKits.echoThorns(e, tg_1, d_3)), L_GameArmy.mfThorns(e, tg_1, d_3))
	J.fcall(log_, [(((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " hits ") + J.s(("you" if J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") else nameOf(tg_1)))) + " for ") + J.s(felt)) + (((" (crit" + (", bleeding" if ((J.gt((tg_1.get("hp") if tg_1 is Dictionary else J.g(tg_1, "hp")), 0.0) and J.t((tg_1.get("dots") if tg_1 is Dictionary else J.g(tg_1, "dots")))) and J.t(J.g((tg_1.get("dots") if tg_1 is Dictionary else J.g(tg_1, "dots")), "bleed"))) else "")) + ")") if (crit_2 is Array or crit_2 is Dictionary or (crit_2 and crit_2 == crit_2)) else "")) + J.s(ex)) + "."), "bad"])
	if ((J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") and J.t(L_GameData.hasFlag("thorns"))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		hurtFoe(e, J.m_max_v([1.0, J.m_round(((J.n(d_3) * 0.2) * (1.0 - J.n(L_GameData.foeArmor()))))]))
	if ((J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) and J.gt(J.add(L_GameSpirit.soReflect(), L_GameScars.scarThorn()), 0.0)):
		hurtFoe(e, J.m_max_v([1.0, J.m_round((J.n(d_3) * J.n(J.add(L_GameSpirit.soReflect(), L_GameScars.scarThorn()))))]))
	if ((J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") and J.t(L_GameFaithStory.hasMod("calcify", "b"))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		hurtFoe(e, J.m_max_v([1.0, J.m_round(((J.n(d_3) * J.n(L_GameFaithStory.BARBS)) * (1.0 - J.n(L_GameData.foeArmor()))))]))
	if (((not J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p")) and J.t(L_GameSkillsMarket.markV(tg_1, "spiked"))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		hurtFoe(e, J.m_max_v([1.0, J.m_round(((J.n(d_3) * J.n(L_GameSkillsMarket.markV(tg_1, "spiked"))) * (1.0 - J.n(L_GameData.foeArmor()))))]))
	L_GameMakes.thorns(e, tg_1, d_3)
	L_GameKeep.back(e)
	if (J.le((tg_1.get("hp") if tg_1 is Dictionary else J.g(tg_1, "hp")), 0.0) and (not J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p"))):
		J.fcall(log_, [(J.s((tg_1.get("nick") if tg_1 is Dictionary else J.g(tg_1, "nick"))) + " is down."), "bad"])
		L_GameNemesis.nemDown(e, tg_1)
		L_GameStory.stDown(e, tg_1)
	if (J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) and J.t(L_GameGateRules.playerFalls())):
		return OVER
	return NEXT

## The end of the round: the extra blows, poison and the like, mana, cooldowns, and what the foes mean to do next.
static func round_end(hp_before) -> void:
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	L_GameBoard.inqHp(r)
	if not L_GameTurns.on: L_GameGateRules.hasteStrikes()   # there, each right after its own turn
	L_GameBuilds.requiemStrikes()
	if (J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) and J.t(L_GameGateRules.playerFalls())):
		return
	checkDeaths()
	if _all_down(r): return
	L_GameGateRules.tickDots()
	if (J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) and J.t(L_GameGateRules.playerFalls())):
		return
	L_GameBoard.inqHp(r)
	if J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), hp_before):
		J.fcall(L_Scenes.sfx, ["hurt"])
	checkDeaths()
	if _all_down(r): return
	L_GameLost.tjTurn(r)
	var _o21 = r
	var _t22 = J.n((_o21.get("turn") if _o21 is Dictionary else J.g(_o21, "turn")))
	if _o21 is Dictionary: _o21["turn"] = _t22 + 1.0
	else: J.sk(_o21, "turn", _t22 + 1.0)
	L_GameFights.rankTurn(r)
	if not J.t(L_GameGateRules.hasRunMod("drought")):
		var g = J.add(J.add(J.add(1.0, J.fcall(L_GameData.G, ["regen"])), L_GameData.sk("soulwell")), (L_GameFaithStory.DEEP_REGEN if J.t(L_GameFaithStory.hasMod("deathless", "a")) else 0.0))
		g = L_GameRift.rbLungs(L_GameRift.sigRegen(g))
		if J.eq(L_GameGateRules.omen(), "soulstorm"):
			if r is Dictionary: r["mf"] = J.add(((r.get("mf") if r is Dictionary else J.g(r, "mf")) if J.t((r.get("mf") if r is Dictionary else J.g(r, "mf"))) else 0.0), (J.n(g) * J.n(L_GameGateRules.STORM_REGEN)))
			else: J.sk(r, "mf", J.add(((r.get("mf") if r is Dictionary else J.g(r, "mf")) if J.t((r.get("mf") if r is Dictionary else J.g(r, "mf"))) else 0.0), (J.n(g) * J.n(L_GameGateRules.STORM_REGEN))))
			var x_3 = J.m_floor((r.get("mf") if r is Dictionary else J.g(r, "mf")))
			var _o23 = r
			var _t24 = (J.n((_o23.get("mf") if _o23 is Dictionary else J.g(_o23, "mf"))) - J.n(x_3))
			if _o23 is Dictionary: _o23["mf"] = _t24
			else: J.sk(_o23, "mf", _t24)
			g = J.add(g, x_3)
		g = L_GameWx.wxRegen(r, g)
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), g)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), g)]))
	L_GameSkillsMarket.skillTick()
	L_GameWx.wxStorm(r)
	L_GameKits.echoTurn()
	L_GameArmy.mfTurn()
	L_GameBossKits.bossEndTurn()
	L_GameForge.hfTurn()
	if not J.t(J.length_(liveFoes())):
		checkDeaths()
		if (J.eq(L_GameData.S.get("mode"), "battle") and not J.t(J.length_(liveFoes()))):
			roomWon()
			return
	if J.t(L_GameData.hasFlag("halo")):
		var _f25 = func(a_3 = null):
			if J.gt((a_3.get("hp") if a_3 is Dictionary else J.g(a_3, "hp")), 0.0):
				healAlly(a_3, J.m_round((J.n((L_GamePlayer.pMax() if J.eq((a_3.get("id") if a_3 is Dictionary else J.g(a_3, "id")), "p") else (a_3.get("maxHp") if a_3 is Dictionary else J.g(a_3, "maxHp")))) * 0.04)))
		J.mc_forEach(allies(), _f25)
	var _f26 = func(e_1 = null):
		return ((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss")) if J.t((e_1.get("tw") if e_1 is Dictionary else J.g(e_1, "tw"))) else (e_1.get("tw") if e_1 is Dictionary else J.g(e_1, "tw")))
	if (J.eq((r.get("turn") if r is Dictionary else J.g(r, "turn")), 9.0) and J.mc_some(liveFoes(), _f26)):
		J.fcall(log_, ["Wrath: the warden is enraged and hits harder every turn.", "bad"])
	if liveFoes().any(func(e): return e.has("never") and J.eq(r.get("turn"), L_GameNights.rage_from(J.n(e.never)))):
		J.fcall(log_, ["Every blow falls harder than the last. This is not a fight for strength alone.", "bad"])
	L_GameGateRules.planFoes()

## No foe is left standing: the room is won.
static func _all_down(r) -> bool:
	if J.t(J.length_(liveFoes())):
		return false
	if r is Dictionary: r["tt"] = J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), 1.0)
	else: J.sk(r, "tt", J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), 1.0))
	roomWon()
	return true

static func gateCleared(r = null):
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var fk = L_GameGateRules.runFarm()
	var won: bool = J.eq(di, 0.0) or J.t(J.g(r, "night")) or L_GameNights.kept(di)   # past the Warren only a night wins a gate: its page, and all that asks for a cleared gate, wait for it
	if won: L_GameFaithStory.unlockStory(("g" + J.s(di)), r)
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	var _o1 = L_GameData.S.get("quest")
	var _t2 = J.n((_o1.get("clears") if _o1 is Dictionary else J.g(_o1, "clears")))
	if _o1 is Dictionary: _o1["clears"] = _t2 + 1.0
	else: J.sk(_o1, "clears", _t2 + 1.0)
	L_GameData.S["ti"] = (L_GameData.S.get("ti") if J.t(L_GameData.S.get("ti")) else {})
	J.sk(L_GameData.S.get("ti"), "clr", (J.g(L_GameData.S.get("ti"), "clr") if J.t(J.g(L_GameData.S.get("ti"), "clr")) else {}))
	if won: J.si(J.g(L_GameData.S.get("ti"), "clr"), di, 1.0)
	var shut := not L_GameNights.open(di)
	L_GamePlayer.tally(("clrN" + J.s(di)))
	if not (J.t(J.g(r, "night")) or J.t(J.g(r, "sweep")) or J.t(J.g(r, "sweepStop"))):   # the gate's own supply is for those who walk it by day
		L_GamePack.on(L_GameData.S, "run" + J.s(di))
	if shut and L_GameNights.open(di):
		L_GamePlayer.notify("The way down into the " + J.s(L_GameData.DUNGEONS[int(J.n(di))].name).trim_prefix("The ") + " by night is open.", "ok")
	if won and J.eq(di, 5.0) and not J.t(r.get("tw") if r is Dictionary else null):
		L_GameSiege2.stierNotice("throne")
	if ((L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) and J.t(L_GameWx.wxIs("snow"))):
		L_GamePlayer.tally("snowWins")
	L_GameDread.orderEv("clear", di)
	L_GameAsc.rwCleared(r)
	if (J.eq(L_GamePlayer.T_(("clrN" + J.s(di))), L_GameData.SECRET_HINT) and J.t(L_GameData.secretHinted(di))):
		L_GamePlayer.notify(("A torn page in the Ledger: " + J.s(J.g(J.gi(L_GameData.SECRET, di), "hint"))), "")
	if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))):
		L_GameData.S["heatMax"] = (L_GameData.S.get("heatMax") if J.t(L_GameData.S.get("heatMax")) else {})
		J.si(L_GameData.S.get("heatMax"), di, J.m_max_v([(J.gi(L_GameData.S.get("heatMax"), di) if J.t(J.gi(L_GameData.S.get("heatMax"), di)) else 0.0), (r.get("heat") if r is Dictionary else J.g(r, "heat"))]))
		L_GamePlayer.tally(("heat" + J.s((r.get("heat") if r is Dictionary else J.g(r, "heat")))))
		if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))):
			L_GamePlayer.tally("damned")
		if J.eq((r.get("heat") if r is Dictionary else J.g(r, "heat")), 3.0):
			L_GamePlayer.tally(("nm" + J.s(di)))
			if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))):
				L_GamePlayer.tally("damned3")
	if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))):
		L_GamePlayer.tally(("cur_" + J.s((r.get("mod") if r is Dictionary else J.g(r, "mod")))))
		L_GamePlayer.tally("cursed")
	if not J.t((r.get("hurt") if r is Dictionary else J.g(r, "hurt"))):
		L_GamePlayer.tally("flawless")
	if not J.t((r.get("lostN") if r is Dictionary else J.g(r, "lostN"))):
		L_GamePantheon.deed("hon", 10.0)
	L_GamePantheon.faithHarvest(r)
	L_GameDeep.dpFoldClear(r)
	L_GameDeep.dpHunger(r)
	return J.m_round((J.n(J.g(J.gi(L_GameData.RK, di), "clear")) * J.n(fk)))

static func roomWon():
	if L_GameTurns.on and J.t(L_GameFights.rankHeld(L_GameData.S.get("run"))):
		return null
	if L_GameNight.on:   # the trial night has its own ending to a fight
		L_GameNight.over("won")
		return null
	if J.t(L_GameFights.rankHeld(L_GameData.S.get("run"))):
		return null
	L_GameFights.fgWaveDone(L_GameData.S.get("run"))
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	if r is Dictionary: r["focus"] = false
	else: J.sk(r, "focus", false)
	if r is Dictionary: r["execute"] = false
	else: J.sk(r, "execute", false)
	L_GameValley.thinRoom(r)
	J.fcall(L_GameFaithStory.bondsRoom, [])
	L_GameBuilds.lnClear()
	if (J.ge((r.get("turn") if r is Dictionary else J.g(r, "turn")), L_GameData.LONG_HAUL) and not J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep")))):
		L_GamePlayer.tally("longHaul")
	var xp = (0.0 if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))) else (r.get("pending") if r is Dictionary else J.g(r, "pending")))
	if r is Dictionary: r["pending"] = 0.0
	else: J.sk(r, "pending", 0.0)
	var dn0 = ((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0)
	var last = J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0))
	var share = J.m_round((J.n(xp) * 0.5))
	var downs = []
	var bound = []
	for m in J.iter(J.mc_slice(L_GameData.S.get("army"))):
		if J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))):
			continue
		if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			if r is Dictionary: r["downs"] = J.add(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), 1.0)
			else: J.sk(r, "downs", J.add(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), 1.0))
		if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			if J.t(L_GamePlayer.minionXp(m, J.m_round((J.n(share) * J.n(L_GameAsc.ascReadXp(r, m)))))):
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " reaches level ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "."), "c": "ok"})
			continue
		var ch = (0.0 if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))) else shatterOdds(m))
		if ((J.lt((J.m_random() * 100.0), ch) and not J.t(L_GameRivalArc.secondHand(m, r))) and not J.t(L_GameWorkshop.consBreak(m, r))):
			if r is Dictionary: r["lostN"] = J.add(((r.get("lostN") if r is Dictionary else J.g(r, "lostN")) if J.t((r.get("lostN") if r is Dictionary else J.g(r, "lostN"))) else 0.0), 1.0)
			else: J.sk(r, "lostN", J.add(((r.get("lostN") if r is Dictionary else J.g(r, "lostN")) if J.t((r.get("lostN") if r is Dictionary else J.g(r, "lostN"))) else 0.0), 1.0))
			returnGear(m)
			var _f1 = func(x = null):
				return (not J.eq(x, m))
			L_GameData.S["army"] = J.mc_filter(L_GameData.S.get("army"), _f1)
			J.mc_push(downs, {"m": (((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + ", ") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + ", shattered and is gone (") + J.s(ch)) + "% chance)."), "c": "bad"})
			L_GamePhasesTown.memorialize(m, ({"f": (r.get("tw") if r is Dictionary else J.g(r, "tw"))} if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ({"rd": (r.get("rift") if r is Dictionary else J.g(r, "rift"))} if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else {"g": (r.get("di") if r is Dictionary else J.g(r, "di"))})))
		else:
			if m is Dictionary: m["hp"] = J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind())))
			else: J.sk(m, "hp", J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind()))))
			J.mc_push(bound, m)
	if J.t((float(bound.size()) if bound is Array else J.length_(bound))):
		var ch_1 = J.m_max_v(J.concat_all([J.to_array(J.mc_map(bound, J.fv(shatterOdds)))]))
		var _f2 = func(m_1 = null):
			return (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))
		J.mc_push(downs, {"m": ((((("Downed but bound back together at " + J.s(J.m_round((J.n(L_GameAsc.ascBind()) * 100.0)))) + "% HP: ") + J.mc_join(J.mc_map(bound, _f2), ", ")) + ". ") + ((("The chance to shatter was " + J.s(ch_1)) + "%.") if (ch_1 is Array or ch_1 is Dictionary or (ch_1 and ch_1 == ch_1)) else "None of them could shatter.")), "c": "down"})
	J.mcall((r.get("events") if r is Dictionary else J.g(r, "events")), "unshift", J.concat_all([J.to_array(downs)]))
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		var f = (r.get("tw") if r is Dictionary else J.g(r, "tw"))
		L_GameDeep.dpTowerMile(J.g(L_GameData.S.get("tower"), "best"), f)
		J.sk(L_GameData.S.get("tower"), "best", J.m_max_v([J.g(L_GameData.S.get("tower"), "best"), f]))
		L_GameGateRules.recBest("floor", f)
		L_GameGateRules.towerSplit(r)
		for k in J.iter([10.0, 25.0, 40.0, 50.0, 60.0, 75.0, 90.0, 100.0]):
			if J.ge(J.g(L_GameData.S.get("tower"), "best"), k):
				L_GameFaithStory.unlockStory(("t" + J.s(k)), r)
		if J.eq(J.mod(f, 10.0), 0.0):
			xp = J.add(xp, (120.0 * J.n(f)))
			var _o3 = L_GameData.S.get("quest")
			var _t4 = J.n((_o3.get("clears") if _o3 is Dictionary else J.g(_o3, "clears")))
			if _o3 is Dictionary: _o3["clears"] = _t4 + 1.0
			else: J.sk(_o3, "clears", _t4 + 1.0)
			L_GameData.towerBossLoot(f, r)
		if (f is float and f == 100.0):
			if r is Dictionary: r["cleared"] = true
			else: J.sk(r, "cleared", true)
	else:
		if (last is Array or last is Dictionary or (last and last == last)):
			xp = J.add(xp, (L_GamePhasesTown.siegeWon(r) if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (L_GameSkillsMarket.riftCleared(r) if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else (L_GameRivalTrials.trialCleared(r) if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else (L_GameRivalArc.rgCleared(r) if J.t((r.get("rg") if r is Dictionary else J.g(r, "rg"))) else (L_GameRivalArc.reckCleared(r) if J.t((r.get("rk") if r is Dictionary else J.g(r, "rk"))) else (L_GameRoads.svCleared(r) if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) else gateCleared(r))))))))
			if (((((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))):
				L_GameRivalTrials.rivalMeet(r)
	if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))):
		if r is Dictionary: r["loot"] = []
		else: J.sk(r, "loot", [])
		J.sk_acc(r, "gold", 0.0)
		if r is Dictionary: r["troph"] = {}
		else: J.sk(r, "troph", {})
		if r is Dictionary: r["corpses"] = []
		else: J.sk(r, "corpses", [])
	if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))):
		if r is Dictionary: r["loot"] = []
		else: J.sk(r, "loot", [])
		J.sk_acc(r, "gold", 0.0)
		if r is Dictionary: r["troph"] = {}
		else: J.sk(r, "troph", {})
		if r is Dictionary: r["bdust"] = 0.0
		else: J.sk(r, "bdust", 0.0)
	for id in J.iter((r.get("loot") if r is Dictionary else J.g(r, "loot"))):
		var it = addItem(id)
		if (it is Array or it is Dictionary or (it and it == it)):
			J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
			if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
			else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		else:
			leave_behind(id)
			J.mc_push((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")), J.g(J.gi(L_GameData.ITEM, id), "name"))
	if r is Dictionary: r["loot"] = []
	else: J.sk(r, "loot", [])
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))):
			L_GameRift.weekRoom(r)
		L_GameRift.rbDrop(r, last)
	L_GameSkillsMarket.bankLoot(r)
	if r is Dictionary: r["won"] = J.add(((r.get("won") if r is Dictionary else J.g(r, "won")) if J.t((r.get("won") if r is Dictionary else J.g(r, "won"))) else 0.0), 1.0)
	else: J.sk(r, "won", J.add(((r.get("won") if r is Dictionary else J.g(r, "won")) if J.t((r.get("won") if r is Dictionary else J.g(r, "won"))) else 0.0), 1.0))
	J.sk(L_GameData.S.get("quest"), "rooms", J.add((J.g(L_GameData.S.get("quest"), "rooms") if J.t(J.g(L_GameData.S.get("quest"), "rooms")) else 0.0), 1.0))
	L_GamePlayer.tally("rooms")
	if ((L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) and J.t(L_GameWx.wxIs("storm"))):
		L_GamePlayer.tally("stormWins")
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		L_GamePlayer.tally("floors")
		if fmod(J.n(r.tw), 10.0) == 0.0:
			L_GamePack.on(L_GameData.S, "twWarden")
			L_GameKeep.on("twWarden")
		L_GameDread.orderEv("floor")
	else:
		if (((((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))):
			L_GameDread.orderEv("room", {"ok": J.eq(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), dn0), "di": (r.get("di") if r is Dictionary else J.g(r, "di"))})
	if (J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 0.0) and J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.1))):
		L_GamePlayer.tally("lastBreath")
	L_GamePlaylog.plogWon()
	var _f5 = func():
		if r is Dictionary: r["event"] = (L_GameGateRules.rollEvent() if ((((((((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and not (last is Array or last is Dictionary or (last and last == last))) and J.lt(J.m_random(), L_GameGateRules.EVENT_CHANCE)) else null)
		else: J.sk(r, "event", (L_GameGateRules.rollEvent() if ((((((((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and not (last is Array or last is Dictionary or (last and last == last))) and J.lt(J.m_random(), L_GameGateRules.EVENT_CHANCE)) else null))
		if r is Dictionary: r["doors"] = (L_GameGateRules.rollDoors(r) if (((((((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and not (last is Array or last is Dictionary or (last and last == last))) else null)
		else: J.sk(r, "doors", (L_GameGateRules.rollDoors(r) if (((((((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) and not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and not (last is Array or last is Dictionary or (last and last == last))) else null))
	L_GamePlaylog.chSeeded(_f5, (L_GamePlaylog.CH_SYS.get("doors") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "doors")), L_GameData.S.get("day"), J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), (r.get("room") if r is Dictionary else J.g(r, "room")), J.bor((r.get("rift") if r is Dictionary else J.g(r, "rift")), 0.0))
	var _o6 = r
	var _t7 = J.add((_o6.get("gained") if _o6 is Dictionary else J.g(_o6, "gained")), xp)
	if _o6 is Dictionary: _o6["gained"] = _t7
	else: J.sk(_o6, "gained", _t7)
	if r is Dictionary: r["lastXp"] = xp
	else: J.sk(r, "lastXp", xp)
	var _o8 = r
	var _t9 = J.add((_o8.get("ups") if _o8 is Dictionary else J.g(_o8, "ups")), L_GamePlayer.addXp(xp))
	if _o8 is Dictionary: _o8["ups"] = _t9
	else: J.sk(_o8, "ups", _t9)
	L_GameGateRules.preRooms(r)
	if (J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) and not (last is Array or last is Dictionary or (last and last == last))):
		L_GamePhasesTown.nextWave()
		return null
	L_GameRivalTrials.rivalTheft(r)
	L_GameData.S["mode"] = "raise"

static func defeat():
	if L_GameNight.on:
		L_GameNight.over("fell")
		return null
	J.fcall(L_Scenes.sfx, ["death"])
	var r = L_GameData.S.get("run")
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		if r is Dictionary: r["pending"] = 0.0
		else: J.sk(r, "pending", 0.0)
		if r is Dictionary: r["loot"] = []
		else: J.sk(r, "loot", [])
		L_GameData.S["mode"] = "defeat"
		var _f1 = func(m = null):
			if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				if m is Dictionary: m["hp"] = J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind())))
				else: J.sk(m, "hp", J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind()))))
		J.mc_forEach(L_GameData.S.get("army"), _f1)
		L_GameScars.scarFall(r)
		L_GamePhasesTown.siegeLost(false)
		return null
	L_GameData.S["ti"] = (L_GameData.S.get("ti") if J.t(L_GameData.S.get("ti")) else {})
	J.sk(L_GameData.S.get("ti"), "deaths", J.add((J.g(L_GameData.S.get("ti"), "deaths") if J.t(J.g(L_GameData.S.get("ti"), "deaths")) else 0.0), 1.0))
	if r is Dictionary: r["pending"] = 0.0
	else: J.sk(r, "pending", 0.0)
	J.sk_acc(r, "gold", 0.0)
	if r is Dictionary: r["troph"] = {}
	else: J.sk(r, "troph", {})
	if r is Dictionary: r["bdust"] = 0.0
	else: J.sk(r, "bdust", 0.0)
	L_GameData.S["mode"] = "defeat"
	if not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))):
		J.sk(L_GameData.S.get("player"), "xp", J.m_max_v([0.0, (J.n(J.g(L_GameData.S.get("player"), "xp")) - J.m_round((J.n(J.fcall(L_GameData.need, [J.g(L_GameData.S.get("player"), "lvl")])) * J.n(L_GameData.DIFF.get("deathXp")))))]))
	L_GameModes.ironFall(r)
	var _f2 = func(m_1 = null):
		if J.le((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0):
			if m_1 is Dictionary: m_1["hp"] = J.m_ceil((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GameAsc.ascBind())))
			else: J.sk(m_1, "hp", J.m_ceil((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GameAsc.ascBind()))))
	J.mc_forEach(L_GameData.S.get("army"), _f2)
	if J.t(L_GameRivalTrials.rivalStanding(r)):
		L_GameRivalTrials.rivalLost(r)
	if J.t(L_GameRivalArc.reckStanding(r)):
		L_GameRivalArc.reckLost(r)
	L_GameNemesis.nemBirth(r)
	if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))):
		if r is Dictionary: r["felled"] = (r.get("blow") if r is Dictionary else J.g(r, "blow"))
		else: J.sk(r, "felled", (r.get("blow") if r is Dictionary else J.g(r, "blow")))
	L_GameScars.scarFall(r)
	L_GamePlaylog.plogDeath(r)
	L_GameDead.dmFall(r, L_GameLost.lostRecord(r))
	if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))):
		L_GamePlayer.notify((("The weekly dive ends at depth " + J.s(((r.get("wkD") if r is Dictionary else J.g(r, "wkD")) if J.t((r.get("wkD") if r is Dictionary else J.g(r, "wkD"))) else 0.0))) + ". It costs you no XP."), "bad")
	else:
		L_GamePlayer.notify((((("You were dragged out of " + J.s((("the Hell Tower on floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else (L_GameRoads.svWhere(r) if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) else ("the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "name"))))))) + ". That room's spoils are lost, and you lose ") + J.s(J.m_round((J.n(L_GameData.DIFF.get("deathXp")) * 100.0)))) + "% of a level in XP."), "bad")

static func blowNote(b = null):
	var n = J.call_static("Object", "assign", [{}, b])
	var c = blowCounters(b)
	if J.t((float(c.size()) if c is Array else J.length_(c))):
		if n is Dictionary: n["c"] = c
		else: J.sk(n, "c", c)
	return n

static func blowCounters(b = null):
	var r = L_GameData.S.get("run")
	var c = []
	var _f1 = func(role = null):
		var _f2 = func(m = null):
			return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role)) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), role))
		var _t3 = J.mc_some(L_GameTurns.field(), _f2)
		return ((not (J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) and J.t(J.gi((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), role)))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var up = _f1
	if ((((not J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "sig")) or J.eq((b.get("mv") if b is Dictionary else J.g(b, "mv")), "sunder")) and not J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0)) and J.t(J.fcall(up, ["vanguard"]))):
		J.mc_push(c, "taunt")
	if (not (J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) and J.t(J.g((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), "guard"))) and J.t(L_GameFaithStory.guardFront())):
		J.mc_push(c, "guard")
	if not J.gt(J.g(L_GameData.S.get("player"), "shield"), 0.0):
		J.mc_push(c, "ward")
	if ((J.t(L_GameData.sk("chill")) and not J.gt((r.get("silence") if r is Dictionary else J.g(r, "silence")), 0.0)) and not J.t(L_GameSkillsMarket.skCd("chill"))):
		J.mc_push(c, "chill")
	if (J.t((b.get("w") if b is Dictionary else J.g(b, "w"))) and J.t(J.fcall(up, ["striker"]))):
		J.mc_push(c, "focus")
	return c

static func snapRoom():
	var r = L_GameData.S.get("run")
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
	J.del(r, "blow")
	J.del(r, "felled")
	var _f1 = func(k = null):
		return J.gi(L_GameData.S.get("player"), k)
	var _f2 = func(m = null):
		return [(m.get("uid") if m is Dictionary else J.g(m, "uid")), (m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("st") if m is Dictionary else J.g(m, "st")), (m.get("dots") if m is Dictionary else J.g(m, "dots")), m.get("mw")]
	ROOM0 = (null if (J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) else {"r": r, "j": J.call_static("JSON", "stringify", [r]), "s": J.call_static("JSON", "stringify", [{"p": J.mc_map(["hp", "mana", "shield", "st", "dots"], _f1), "a": J.mc_map(L_GameData.S.get("army"), _f2)}])})

static func canRetry():
	var _t1 = (L_GameAsc.ascRetry() if J.t(J.eq(L_GameData.S.get("mode"), "defeat")) else J.eq(L_GameData.S.get("mode"), "defeat"))
	var _t2 = ((not J.t(L_GameModes.ironOn())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not not (ROOM0 is Array or ROOM0 is Dictionary or (ROOM0 and ROOM0 == ROOM0))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.eq((ROOM0.get("r") if ROOM0 is Dictionary else J.g(ROOM0, "r")), L_GameData.S.get("run")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t(J.g(L_GameData.S.get("run"), "siege"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = ((not J.t(J.g(L_GameData.S.get("run"), "trial"))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _t7 = ((not J.t(J.g(L_GameData.S.get("run"), "wk"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	var _f8 = func(e = null):
		return (e.get("rival") if e is Dictionary else J.g(e, "rival"))
	var _t9 = ((not J.t(J.g(L_GameData.S.get("run"), "rk"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	return ((not J.mc_some(J.g(L_GameData.S.get("run"), "enemies"), _f8)) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)

static func retryRoom():
	if not J.t(canRetry()):
		return false
	var r = L_GameData.S.get("run")
	var o = J.call_static("JSON", "parse", [(ROOM0.get("j") if ROOM0 is Dictionary else J.g(ROOM0, "j"))])
	var s = J.call_static("JSON", "parse", [(ROOM0.get("s") if ROOM0 is Dictionary else J.g(ROOM0, "s"))])
	var P_ = L_GameData.S.get("player")
	L_GameGateRules.clearAll(P_)
	for k in J.iter(["kills", "dt", "dd", "mh", "hurt", "soulT", "tt", "recF", "grace", "revives", "draftU", "xordU", "abbotU"]):
		if (J.gi(r, k) != null):
			J.si(o, k, J.gi(r, k))
		else:
			J.del(o, k)
	if o is Dictionary: o["retries"] = J.add(((r.get("retries") if r is Dictionary else J.g(r, "retries")) if J.t((r.get("retries") if r is Dictionary else J.g(r, "retries"))) else 0.0), 1.0)
	else: J.sk(o, "retries", J.add(((r.get("retries") if r is Dictionary else J.g(r, "retries")) if J.t((r.get("retries") if r is Dictionary else J.g(r, "retries"))) else 0.0), 1.0))
	if ROOM0 is Dictionary: ROOM0["r"] = o
	else: J.sk(ROOM0, "r", o)
	L_GameData.S["run"] = o
	var _f1 = func(k_1 = null, i = null):
		if (J.gi((s.get("p") if s is Dictionary else J.g(s, "p")), i) == null):
			J.del(P_, k_1)
		else:
			J.si(P_, k_1, J.gi((s.get("p") if s is Dictionary else J.g(s, "p")), i))
	J.mc_forEach(["hp", "mana", "shield", "st", "dots"], _f1)
	for m in J.iter(L_GameData.S.get("army")):
		L_GameGateRules.clearAll(m)   # what the lost fight did to it: a locked door, a taken trait, a swapped row
		for k in ["sx", "mkU", "amU"]: m.erase(k)
		var _f2 = func(y = null):
			return J.eq((y[0] if y is Array and y.size() > 0 else J.gi(y, 0.0)), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
		var x = J.mc_find((s.get("a") if s is Dictionary else J.g(s, "a")), _f2)
		if not (x is Array or x is Dictionary or (x and x == x)):
			continue
		if m is Dictionary: m["hp"] = J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))])
		else: J.sk(m, "hp", J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))]))
		if J.t((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0))):
			if m is Dictionary: m["st"] = (x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0))
			else: J.sk(m, "st", (x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)))
		else:
			J.del(m, "st")
		if J.t((x[3] if x is Array and x.size() > 3 else J.gi(x, 3.0))):
			if m is Dictionary: m["dots"] = (x[3] if x is Array and x.size() > 3 else J.gi(x, 3.0))
			else: J.sk(m, "dots", (x[3] if x is Array and x.size() > 3 else J.gi(x, 3.0)))
		else:
			J.del(m, "dots")
		if J.t(J.gi(x, 4.0)): m["mw"] = x[4]   # the ward it came in with
	if P_ is Dictionary: P_["hp"] = J.m_min_v([L_GamePlayer.pMax(), (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))])
	else: J.sk(P_, "hp", J.m_min_v([L_GamePlayer.pMax(), (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), (P_.get("mana") if P_ is Dictionary else J.g(P_, "mana"))])
	else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), (P_.get("mana") if P_ is Dictionary else J.g(P_, "mana"))]))
	L_GameData.S["mode"] = "battle"
	J.fcall(log_, ["You stand at the threshold again. The room waits as it was.", "story"])
	J.fcall(L_Scenes.sfx, ["skill"])
	return true

static func descend(kind = null):
	if ((not J.eq(L_GameData.S.get("mode"), "raise")) or J.t(J.g(L_GameData.S.get("run"), "cleared"))):
		return false
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	if J.t((r.get("doors") if r is Dictionary else J.g(r, "doors"))):
		if (kind == null):
			kind = J.gi((r.get("doors") if r is Dictionary else J.g(r, "doors")), 0.0)
		if not J.mc_includes((r.get("doors") if r is Dictionary else J.g(r, "doors")), kind):
			return false
	else:
		kind = "fight"
	if P_ is Dictionary: P_["hp"] = J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameData.DIFF.get("heal")))))])
	else: J.sk(P_, "hp", J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameData.DIFF.get("heal")))))]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n(L_GameData.DIFF.get("mana")))))])
	else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n(L_GameData.DIFF.get("mana")))))]))
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	var _f1 = func(m = null):
		var _t2 = J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), J.add((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameData.DIFF.get("mheal")))))])
		if m is Dictionary: m["hp"] = _t2
		else: J.sk(m, "hp", _t2)
		return _t2
	J.mc_forEach(L_GameData.S.get("army"), _f1)
	if r is Dictionary: r["cd"] = {}
	else: J.sk(r, "cd", {})
	if r is Dictionary: r["frenzy"] = 0.0
	else: J.sk(r, "frenzy", 0.0)
	if r is Dictionary: r["silence"] = 0.0
	else: J.sk(r, "silence", 0.0)
	if r is Dictionary: r["event"] = null
	else: J.sk(r, "event", null)
	J.mc_forEach(allies(), J.fv(L_GameGateRules.clearAll))
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		var _o3 = r
		var _t4 = J.n((_o3.get("tw") if _o3 is Dictionary else J.g(_o3, "tw")))
		if _o3 is Dictionary: _o3["tw"] = _t4 + 1.0
		else: J.sk(_o3, "tw", _t4 + 1.0)
	var _o5 = r
	var _t6 = J.n((_o5.get("room") if _o5 is Dictionary else J.g(_o5, "room")))
	if _o5 is Dictionary: _o5["room"] = _t6 + 1.0
	else: J.sk(_o5, "room", _t6 + 1.0)
	if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))):
		L_GameRift.weekStep(r)
	if r is Dictionary: r["roomKind"] = kind
	else: J.sk(r, "roomKind", kind)
	L_GamePlaylog.PLOG_OF = (r.get("doors") if r is Dictionary else J.g(r, "doors"))
	if r is Dictionary: r["doors"] = null
	else: J.sk(r, "doors", null)
	if (kind is String and kind == "elite"):
		L_GamePlayer.tally("archs")
	if (kind is String and kind == "nem"):
		if r is Dictionary: r["nemU"] = 1.0
		else: J.sk(r, "nemU", 1.0)
		L_GameSpokes.spkChUse(L_GameNemesis.nemAt((r.get("di") if r is Dictionary else J.g(r, "di"))))
	if (((kind is String and kind == "rest") or (kind is String and kind == "treasure")) or (kind is String and kind == "script")):
		L_GameGateRules.quietRoom(kind)
		return true
	L_GameData.S["mode"] = "battle"
	if J.eq(kind, "boss"): L_GamePacing.breath()
	spawnRoom()
	return true

static func returnTown():
	if (J.t(L_GameData.S.get("run")) and J.t(J.g(L_GameData.S.get("run"), "siege"))):
		L_GamePlaylog.plogEnd(L_GameData.S.get("run"))
		L_GamePhasesTown.siegeEnd()
		J.fcall(L_GamePlayer.save, [])
		return null
	var P_ = L_GameData.S.get("player")
	L_GameBuilds.lnClear()
	L_GameVillages.knightLeave()
	if J.t(L_GameData.S.get("run")):
		L_GamePlaylog.plogEnd(L_GameData.S.get("run"))
		L_GameRift.weekEnd(L_GameData.S.get("run"))
		L_GameGateRules.recordRun(L_GameData.S, L_GameData.S.get("run"), L_GameGateRules.runResult(L_GameData.S.get("run")))
		L_GameGateRules.recRun(L_GameData.S.get("run"))
		var sm = L_GameSpirit.spiritBank(L_GameData.S.get("run"), L_GameGateRules.runResult(L_GameData.S.get("run")))
		if (sm is Array or sm is Dictionary or (sm and sm == sm)):
			L_GamePlayer.notify(sm, "ok")
	var _f1 = func(m = null):
		var _t2 = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		if m is Dictionary: m["hp"] = _t2
		else: J.sk(m, "hp", _t2)
		return _t2
	J.mc_forEach(L_GameData.S.get("army"), _f1)
	L_GamePlayer.cmdSync()
	if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
	else: J.sk(P_, "hp", L_GamePlayer.pMax())
	if P_ is Dictionary: P_["mana"] = L_GamePlayer.pMana()
	else: J.sk(P_, "mana", L_GamePlayer.pMana())
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	J.mc_forEach([L_GameData.S.player] + L_GameData.S.army + (L_GameData.S.reserve if L_GameData.S.get("reserve") is Array else []), J.fv(L_GameGateRules.clearAll))   # one sent to the Reserve between rooms, too
	var rd = (J.g(L_GameData.S.get("run"), "read") if J.t(L_GameData.S.get("run")) else L_GameData.S.get("run"))
	L_GameData.S["run"] = null
	L_GameData.S["mode"] = "town"
	if (rd is Array or rd is Dictionary or (rd and rd == rd)):
		L_GamePlayer.syncArmy()
	L_GamePantheon.nightSync()
	L_GamePacing.unlkTick(true)
	if J.le(L_GameData.S.get("watches"), 0.0):
		L_GamePlayer.endDay()
	J.fcall(L_GamePlayer.save, [])

static func flee():
	if L_GameNight.on:
		L_GameNight.over("fled")
		return null
	if (not J.eq(L_GameData.S.get("mode"), "battle")):
		return null
	if J.t(J.g(L_GameData.S.get("run"), "siege")):
		J.sk(L_GameData.S.get("run"), "fled", true)
		J.sk(L_GameData.S.get("run"), "pending", 0.0)
		J.sk(L_GameData.S.get("run"), "loot", [])
		var _f1 = func(m = null):
			if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				if m is Dictionary: m["hp"] = J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind())))
				else: J.sk(m, "hp", J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameAsc.ascBind()))))
		J.mc_forEach(L_GameData.S.get("army"), _f1)
		L_GamePhasesTown.siegeLost(true)
		L_GameData.S["mode"] = "defeat"
		return null
	J.sk(L_GameData.S.get("run"), "fled", true)
	L_GameNemesis.nemBirth(L_GameData.S.get("run"))
	if J.t(L_GameRivalTrials.rivalStanding(L_GameData.S.get("run"))):
		L_GameRivalTrials.rivalLost(L_GameData.S.get("run"))
	if J.t(L_GameRivalArc.reckStanding(L_GameData.S.get("run"))):
		L_GameRivalArc.reckLost(L_GameData.S.get("run"))
	L_GamePlayer.notify("You fled the gate and left the room's spoils behind.", "bad")
	returnTown()

static func addItem(id = null, ro = J.NA):
	var ro__u = J.is_na(ro)
	if ro__u: ro = null
	if (J.ge(J.length_(L_GameData.S.get("inv")), L_GameData.bagMax()) and not J.t(J.g(J.gi(L_GameData.ITEM, id), "uq"))):
		return null
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	var it = {"u": (_t2 + 1.0), "id": id}
	var r = (L_GameData.rollItem(id) if ro__u else ro)
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((float(r.size()) if r is Array else J.length_(r)))):
		if it is Dictionary: it["ro"] = r
		else: J.sk(it, "ro", r)
	J.mc_push(L_GameData.S.get("inv"), it)
	return it

## What the bag had no room for waits in town until it is taken by hand (S.behind, oldest first): {id}, or {id, ro} when its
## lines were already rolled, or {rb: [depth, hash]}, a Riftborn piece that makeRiftborn builds again. Called where addItem came
## back empty, not inside it: some callers pay gold instead. Nothing is rolled here; the lines are when it is taken.
const WAITS := " What did not fit waits in town."

static func leave_behind(id, ro = null, rb = null) -> void:
	if id == null and rb == null: return
	if not L_GameData.S.get("behind") is Array: L_GameData.S["behind"] = []
	L_GameData.S["behind"].append({"rb": rb} if rb != null else ({"id": id, "ro": ro} if ro is Array and not ro.is_empty() else {"id": id}))

static func take_behind(i) -> void:   # i: its place in S.behind
	var l = L_GameData.S.get("behind")
	i = J.n(i)
	if not J.eq(L_GameData.S.get("mode"), "town") or not l is Array or not (i >= 0.0 and i < l.size()): return
	var e: Dictionary = l[int(i)]
	if J.ge(J.length_(L_GameData.S.get("inv")), L_GameData.bagMax()) and not J.t(J.g(J.gi(L_GameData.ITEM, e.get("id")), "uq")):
		L_GamePlayer.refuse("Your bag is full. Make room first.")
		return
	l.remove_at(int(i))
	if e.has("rb"): L_GameRift.makeRiftborn(e.rb[0], e.rb[1])
	elif e.has("ro"): addItem(e.id, e.ro)
	else: addItem(e.id)

static func behind_fix(v) -> Array:   # of a save being read: S is null
	var out := []
	for e in (v if v is Array else []):
		if not e is Dictionary: continue
		var rb = e.get("rb")
		if rb is Array:
			if rb.size() >= 2 and J.t(L_GamePlayer.fin(rb[0])) and J.t(L_GamePlayer.fin(rb[1])): out.append({"rb": [rb[0], rb[1]]})
		elif e.get("id") is String and J.t(J.gi(L_GameData.ITEM, e.id)): out.append({"id": e.id, "ro": e.ro} if e.get("ro") is Array else {"id": e.id})
	return out

static func findItem(u = null):
	var _f1 = func(x = null):
		return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)
	var i = J.mc_find(L_GameData.S.get("inv"), _f1)
	if (i is Array or i is Dictionary or (i and i == i)):
		return i
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		if (J.t(J.gi(L_GameData.S.get("equip"), sl)) and J.eq(J.g(J.gi(L_GameData.S.get("equip"), sl), "u"), u)):
			return J.gi(L_GameData.S.get("equip"), sl)
	return null

static func reforgeCost(it = null):
	return J.m_round(((J.n(L_GameSkillsMarket.buyPrice(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))) * J.n(L_GameData.REFORGE_COST)) * (1.0 - (J.n(L_GamePhasesTown.B_FORGE) * J.n(L_GamePhasesTown.bl("forge"))))))

static func reforge(u = null):
	var it = findItem(u)
	if (not (it is Array or it is Dictionary or (it and it == it)) or (not J.eq(L_GameData.S.get("mode"), "town"))):
		return false
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))):
		return false
	var c = reforgeCost(it)
	if J.lt(J.g(L_GameData.S, "gold"), c):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	var _f3 = func():
		if J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))):
			L_GameForge.hfReroll(it)
			return null
		var _t4 = L_GameData.rollItem((it.get("id") if it is Dictionary else J.g(it, "id")), true)
		if it is Dictionary: it["ro"] = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)
		else: J.sk(it, "ro", (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null))
		if not J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))):
			J.del(it, "ro")
	vitals(_f3)
	L_GamePlayer.tally("reforged")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func vitals(fn = null):
	var a = L_GamePlayer.pMax()
	var b = L_GamePlayer.pMana()
	J.fcall(fn, [])
	var P_ = L_GameData.S.get("player")
	var a2 = L_GamePlayer.pMax()
	var b2 = L_GamePlayer.pMana()
	if P_ is Dictionary: P_["hp"] = J.m_min_v([a2, J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_max_v([0.0, (J.n(a2) - J.n(a))]))])
	else: J.sk(P_, "hp", J.m_min_v([a2, J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_max_v([0.0, (J.n(a2) - J.n(a))]))]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([b2, J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_max_v([0.0, (J.n(b2) - J.n(b))]))])
	else: J.sk(P_, "mana", J.m_min_v([b2, J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_max_v([0.0, (J.n(b2) - J.n(b))]))]))
	L_GamePlayer.syncArmy()

static func equip(u = null):
	if J.eq(L_GameData.S.get("mode"), "battle"):
		return null
	var _f1 = func(x = null):
		return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)
	var i = J.mc_findIndex(L_GameData.S.get("inv"), _f1)
	if J.lt(i, 0.0):
		return null
	var _f2 = func():
		var it = J.gi(L_GameData.S.get("inv"), i)
		var sl = J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")
		var old = J.gi(L_GameData.S.get("equip"), sl)
		J.mc_splice(L_GameData.S.get("inv"), i, 1.0)
		if (old is Array or old is Dictionary or (old and old == old)):
			J.mc_push(L_GameData.S.get("inv"), old)
		J.si(L_GameData.S.get("equip"), sl, it)
	vitals(_f2)

static func unequip(sl = null):
	if (J.eq(L_GameData.S.get("mode"), "battle") or not J.t(J.gi(L_GameData.S.get("equip"), sl))):
		return null
	if (J.ge(J.length_(L_GameData.S.get("inv")), L_GameData.bagMax()) and not J.t(J.g(J.gi(L_GameData.ITEM, J.g(J.gi(L_GameData.S.get("equip"), sl), "id")), "uq"))):
		L_GamePlayer.refuse("Your bag is full. Make room first.")
		return null
	var _f1 = func():
		J.mc_push(L_GameData.S.get("inv"), J.gi(L_GameData.S.get("equip"), sl))
		J.si(L_GameData.S.get("equip"), sl, null)
	vitals(_f1)

static func discard(u = null):
	var _f1 = func(x = null):
		return ((not J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)) if J.t((not J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u))) else (x.get("lk") if x is Dictionary else J.g(x, "lk")))
	L_GameData.S["inv"] = J.mc_filter(L_GameData.S.get("inv"), _f1)

static func firstRaise():
	return ((not J.t(L_GamePlayer.T_("raised"))) if J.t((not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t(L_GameData.S.get("firstRaise"))))) else (not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t(L_GameData.S.get("firstRaise")))))

static func allMinions():
	var _f1 = func(x = null):
		return ((x.get("units") if x is Dictionary else J.g(x, "units")) if J.t((x.get("units") if x is Dictionary else J.g(x, "units"))) else [])
	return J.mcall(L_GameData.S.get("army"), "concat", J.concat_all([[L_GamePhasesTown.benched()], J.to_array(J.mc_map((L_GameData.S.get("raids") if J.t(L_GameData.S.get("raids")) else []), _f1))]))

static func soulBound(c = null):
	var _f1 = func(m = null):
		return (J.eq(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (c.get("base") if c is Dictionary else J.g(c, "base"))) if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else (m.get("boss") if m is Dictionary else J.g(m, "boss")))
	return (J.mc_some(allMinions(), _f1) if J.t((not not ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("boss") if c is Dictionary else J.g(c, "boss")))))) else (not not ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))))))

static func raiseChance(c = null):
	if J.t(soulBound(c)):
		return 0.0
	if J.t(firstRaise()):
		return 100.0
	var ch = (J.n(J.add(J.add(J.add(J.add(J.add(J.add(RAISE_BASE, (J.n(L_GameData.A("will")) * J.n(RAISE_WILL))), J.fcall(L_GameData.G, ["raise"])), (4.0 * J.n(L_GameData.sk("mastery")))), (J.n(L_GamePhasesTown.B_OSS) * J.n(L_GamePhasesTown.bl("ossuary")))), (L_GameGateRules.OMEN_RAISE if J.eq(L_GameGateRules.omen(), "paletide") else 0.0)), ((J.n(J.g(L_GameData.S.get("player"), "lvl")) - J.n((c.get("lvl") if c is Dictionary else J.g(c, "lvl")))) * J.n(RAISE_LV)))) - J.n(J.g(J.gi(L_GameData.RK, (c.get("rankI") if c is Dictionary else J.g(c, "rankI"))), "pen")))
	if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))):
		ch = (J.n(ch) - J.n(RAISE_ELITE))
	if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))):
		var _f1 = func(m = null):
			return (m.get("boss") if m is Dictionary else J.g(m, "boss"))
		ch = (J.n(ch) - J.n(J.add(RAISE_BOSS, (J.n(RAISE_BOSS_EACH) * J.length_(J.mc_filter(J.mc_concat(L_GameData.S.get("army"), L_GamePhasesTown.benched()), _f1))))))
	if J.t((c.get("free") if c is Dictionary else J.g(c, "free"))):
		ch = J.add(ch, L_GameGateRules.STRAGGLER_BONUS)
	ch = J.add(ch, J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add((J.n(L_GameData.masteryRaise((c.get("base") if c is Dictionary else J.g(c, "base")))) - J.n(L_GameProgression.pactRaise())), L_GameGateRules.condRaise(c)), L_GameNemesis.nemRaise(c)), L_GameValley.windRaise()), (L_GameAbbey.INSC_RAISE if J.t(L_GameAbbey.hasInsc("many")) else 0.0)), L_GameBrew.incRaise()), L_GameTown2.townRaise(c)), L_GameRivalArc.rgRaise(c)), L_GameRivalArc.twoBooks()), L_GamePantheon.faithRaiseK(c)), L_GameAsc.ascRaise()))
	ch = J.add(ch, J.add(J.add(L_GameCollection.inscRaise(), L_GameMap.mapRaise(c)), L_GameWx.wxRaise()))
	var k = L_GameModes.custK("raise")
	if (not (k is float and k == 1.0)):
		ch = (J.n(ch) * J.n(k))
	ch = J.add(ch, L_GameResearch.rsRaise())
	if L_GamePacing.learning() and not J.t(J.g(c, "boss")): ch = maxf(J.n(ch), L_GamePacing.GENTLE_RAISE)
	return L_GameData.clamp_(J.m_round(ch), RAISE_MIN, J.add(RAISE_MAX, L_GameResearch.rsRaiseMax()))

static func raiseCost(c = null):
	return (0.0 if (J.t(firstRaise()) and L_GameData.S.get("slow") is Dictionary) or J.t((c.get("free") if c is Dictionary else J.g(c, "free"))) else J.m_ceil(((((((8.0 + (J.n((c.get("rankI") if c is Dictionary else J.g(c, "rankI"))) * 3.0)) + (4.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else 0.0)) * J.n(L_GameAsc.ascRaiseCost())) * (0.5 if J.t(L_GameData.hasFlag("cheapraise")) else 1.0)) * (0.75 if J.t(L_GameFaithStory.hasMod("mastery", "b")) else 1.0)) * (1.0 - (0.06 * J.n(L_GameData.sk("thrift")))))))

static func freeNick():
	var _f1 = func(x = null):
		return (x.get("units") if x is Dictionary else J.g(x, "units"))
	var _f2 = func(m = null):
		return (m.get("nick") if m is Dictionary else J.g(m, "nick"))
	var used = J.mc_map(J.mcall(L_GameData.S.get("army"), "concat", J.concat_all([[L_GamePhasesTown.benched(), L_GameAppr.apprMinions(), L_GameNights.away(L_GameData.S)], J.to_array(J.mc_map((L_GameData.S.get("raids") if J.t(L_GameData.S.get("raids")) else []), _f1))])), _f2)
	var _f3 = func(n = null):
		return (not J.mc_includes(used, n))
	var f = J.mc_filter(L_GameData.NICKS, _f3)
	return (L_GameData.pick(f) if J.t((float(f.size()) if f is Array else J.length_(f))) else (J.s(L_GameData.pick(L_GameData.NICKS)) + " II"))

static func saltPrice():
	return J.m_round(((10.0 + (J.n(J.g(L_GameData.S.get("player"), "lvl")) * 3.0)) * J.n(L_GameDread.dreadPriceK())))

static func shatterOdds(m = null):
	if (((J.t(L_GameData.hasFlag("bonebank")) or J.t(L_GameSkillsMarket.hasTrait(m, "gravebound"))) or J.t(L_GameArmy.mfHas(m, "bonebank"))) or (J.t(L_GameData.S.get("run")) and J.t(J.g(L_GameData.S.get("run"), "siege")))):
		return 0.0
	return J.m_max_v([0.0, (((J.m_max_v([SHATTER_MIN, (J.n(SHATTER_BASE) - (J.n(L_GameData.A("will")) * J.n(SHATTER_WILL)))]) - J.n(L_GamePantheon.hospice())) - J.n(L_GameAsc.ascShatter())) - J.n(L_GameResearch.rsShatter(m)))])

static func saltAdd():
	return (L_GameFaithStory.SENSE_SALT if J.t(L_GameFaithStory.hasMod("thrift", "b")) else SALT_BONUS)

static func saltChance(c = null):
	return (0.0 if J.t(soulBound(c)) else (100.0 if J.t(firstRaise()) else L_GameData.clamp_(J.add(raiseChance(c), saltAdd()), RAISE_MIN, SALT_CAP)))

## Pact of Deaf Graves: a boss below costs a Soul to raise. Souls exist only on a run, so a body kept or planted at home rises without one.
static func deaf_boss(c, r) -> bool:
	return J.t(J.g(c, "boss")) and not J.t(J.g(r, "home")) and J.t(L_GameProgression.pactOn("deaf"))

static func _no_raise(r, m: String) -> void:
	J.mc_push(J.g(r, "events"), {"m": m, "c": "bad"})
	L_GamePlayer.refuse(m)

## Why body c can not be raised now (bench: to the Reserve), or "": what a press is told, and what its shut button says.
static func raise_why(c, r, bench = null) -> String:
	if J.t(soulBound(c)): return J.s(J.g(c, "name")) + "'s soul is already bound to you."
	if J.t(L_GameAbbey.quietLocked()): return "The Ledger is quiet. Nothing rises until your first gate clear of this cycle."
	if J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) and not (J.t(bench) and J.t(L_GamePhasesTown.reserveRoom())):
		return "Your army is full. Release someone first."
	if deaf_boss(c, r) and not J.gt(r.get("souls"), 0.0): return "Deaf Graves: a boss's body needs a Soul to answer. You have none."
	if J.lt(L_GameData.S.player.mana, raiseCost(c)): return "Not enough mana. You need " + J.s(raiseCost(c)) + "."
	return ""

static func tryRaise(id = null, salt = null, bench = null):
	if (not J.eq(L_GameData.S.get("mode"), "raise")):
		return null
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id)
	var c = J.mc_find((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1)
	if (not (c is Array or c is Dictionary or (c and c == c)) or J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))):
		return null
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	var why := raise_why(c, r, bench)
	if why != "":
		_no_raise(r, why)
		return null
	var toRes = J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())   # past raise_why the Reserve has room then
	var cost = raiseCost(c)
	var salted = (not not ((salt is Array or salt is Dictionary or (salt and salt == salt)) and J.gt(L_GameData.S.get("salts"), 0.0)))
	var _o3 = P_
	var _t4 = (J.n((_o3.get("mana") if _o3 is Dictionary else J.g(_o3, "mana"))) - J.n(cost))
	if _o3 is Dictionary: _o3["mana"] = _t4
	else: J.sk(_o3, "mana", _t4)
	if c is Dictionary: c["tried"] = true
	else: J.sk(c, "tried", true)
	if (salted is Array or salted is Dictionary or (salted and salted == salted)):
		var _o5 = L_GameData.S
		var _t6 = J.n((_o5.get("salts") if _o5 is Dictionary else J.g(_o5, "salts")))
		if _o5 is Dictionary: _o5["salts"] = _t6 + -1.0
		else: J.sk(_o5, "salts", _t6 + -1.0)
	if (deaf_boss(c, r)):
		var _o7 = r
		var _t8 = J.n((_o7.get("souls") if _o7 is Dictionary else J.g(_o7, "souls")))
		if _o7 is Dictionary: _o7["souls"] = _t8 + -1.0
		else: J.sk(_o7, "souls", _t8 + -1.0)
	if J.lt((J.m_random() * 100.0), (saltChance(c) if (salted is Array or salted is Dictionary or (salted and salted == salted)) else raiseChance(c))):
		var _o9 = L_GameData.S
		var _t10 = J.n((_o9.get("uid") if _o9 is Dictionary else J.g(_o9, "uid")))
		if _o9 is Dictionary: _o9["uid"] = _t10 + 1.0
		else: J.sk(_o9, "uid", _t10 + 1.0)
		var _f11 = func(x_1 = null):
			return J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (c.get("mem") if c is Dictionary else J.g(c, "mem")))
		var m = {"uid": (_t10 + 1.0), "armed": (not not J.t((c.get("armed") if c is Dictionary else J.g(c, "armed")))), "eq": ({"weapon": null, "armor": null, "relic": null} if J.t((c.get("armed") if c is Dictionary else J.g(c, "armed"))) else null), "nick": ((c.get("mem") if c is Dictionary else J.g(c, "mem")) if (J.t((c.get("mem") if c is Dictionary else J.g(c, "mem"))) and not J.mc_some(J.mc_concat(L_GameData.S.get("army"), L_GameData.S.get("reserve")), _f11)) else freeNick()), "name": (c.get("name") if c is Dictionary else J.g(c, "name")), "kind": (c.get("base") if c is Dictionary else J.g(c, "base")), "role": (c.get("role") if c is Dictionary else J.g(c, "role")), "rankI": (c.get("rankI") if c is Dictionary else J.g(c, "rankI")), "lvl": (c.get("lvl") if c is Dictionary else J.g(c, "lvl")), "xp": 0.0, "boss": (c.get("boss") if c is Dictionary else J.g(c, "boss")), "elite": (c.get("elite") if c is Dictionary else J.g(c, "elite")), "hf": (c.get("hf") if c is Dictionary else J.g(c, "hf")), "af": (c.get("af") if c is Dictionary else J.g(c, "af")), "tw": (c.get("tw") if c is Dictionary else J.g(c, "tw")), "hp": 1.0, "maxHp": null, "atk": 0.0}
		if J.t(L_GameData.hasFlag("bindsouls")):
			if m is Dictionary: m["lvl"] = L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 2.0)
			else: J.sk(m, "lvl", L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 2.0))
		if J.t(L_GameFaithStory.hasMod("mastery", "a")):
			if m is Dictionary: m["lvl"] = L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), L_GameFaithStory.GRAVECALLER)
			else: J.sk(m, "lvl", L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), L_GameFaithStory.GRAVECALLER))
		var ml = L_GameData.masteryLv((c.get("base") if c is Dictionary else J.g(c, "base")))
		if (ml is Array or ml is Dictionary or (ml and ml == ml)):
			if m is Dictionary: m["lvl"] = L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), ml)
			else: J.sk(m, "lvl", L_GamePlayer.lvlUp((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), ml))
		if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
		else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
		if m is Dictionary: m["stage"] = 0.0
		else: J.sk(m, "stage", 0.0)
		var _t12 = L_GameNemesis.nemTrait(c)
		if m is Dictionary: m["traits"] = [(_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else (J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))), "trait") if (J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))))) else L_GameSkillsMarket.rollTrait([])))]
		else: J.sk(m, "traits", [(_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else (J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))), "trait") if (J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))))) else L_GameSkillsMarket.rollTrait([])))])
		if J.t((c.get("avg") if c is Dictionary else J.g(c, "avg"))):
			L_GamePlayer.tally("avengedRaised")
			L_GamePantheon.deedAt("nem", "raised")
		L_GameValley.cantorStage(c, m)
		if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))):
			J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), L_GameSkillsMarket.rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits"))))
		if (J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))))):
			if m is Dictionary: m["cd"] = (c.get("cd") if c is Dictionary else J.g(c, "cd"))
			else: J.sk(m, "cd", (c.get("cd") if c is Dictionary else J.g(c, "cd")))
		if J.t((c.get("recl") if c is Dictionary else J.g(c, "recl"))):
			if m is Dictionary: m["recl"] = 1.0
			else: J.sk(m, "recl", 1.0)
			L_GamePlayer.tally("reclaimed")
		if (J.t((c.get("aff") if c is Dictionary else J.g(c, "aff"))) and J.t(J.length_((c.get("aff") if c is Dictionary else J.g(c, "aff"))))):
			var t = J.g(J.gi(L_GamePhasesTown.AFFIX, L_GameData.pick((c.get("aff") if c is Dictionary else J.g(c, "aff")))), "trait")
			if not J.mc_includes((m.get("traits") if m is Dictionary else J.g(m, "traits")), t):
				J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), t)
		var ct = L_GameAsc.carryTrait(m)
		if (ct is Array or ct is Dictionary or (ct and ct == ct)):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " rises with the trait you carried: ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, ct), "name"))) + "."), "c": "ok"})
		var li = L_GameLines.lineRise(m)
		if (li is Array or li is Dictionary or (li and li == li)):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " rises from a line of ") + J.s((li.get("n") if li is Dictionary else J.g(li, "n")))) + ((", with an ancestor's " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (li.get("t") if li is Dictionary else J.g(li, "t"))), "name"))) if J.t((li.get("t") if li is Dictionary else J.g(li, "t"))) else "")) + "."), "c": "ok"})
		L_GameGarden.gardenRise(m)
		L_GameWx.wxRaised()
		L_GameStory.stRaise(m, c, r)
		if J.t(L_GameSkillsMarket.rollCommand(m)):
			L_GamePlayer.tally("commanders")
		L_GamePlayer.syncMinion(m)
		if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		if (toRes is Array or toRes is Dictionary or (toRes and toRes == toRes)):
			J.mc_push(L_GameData.S.get("reserve"), m)
			if c is Dictionary: c["res"] = 1.0
			else: J.sk(c, "res", 1.0)
		else:
			J.mc_push(L_GameData.S.get("army"), m)
		var _o13 = r
		var _t14 = J.n((_o13.get("raised") if _o13 is Dictionary else J.g(_o13, "raised")))
		if _o13 is Dictionary: _o13["raised"] = _t14 + 1.0
		else: J.sk(_o13, "raised", _t14 + 1.0)
		L_GamePantheon.faithRaised(c)
		if (J.eq(L_GamePantheon.faithOf(), "hon") and J.gt((r.get("raised") if r is Dictionary else J.g(r, "raised")), L_GamePantheon.MORROW_RAISE)):
			L_GamePantheon.vowBreak("hon", (("body " + J.s((r.get("raised") if r is Dictionary else J.g(r, "raised")))) + " raised in one run"))
		c["mu"] = m["uid"]   # who it became, for the scene and its card
		if J.t(firstRaise()): c["first"] = 1.0
		L_GameData.S["firstRaise"] = 0.0
		L_GameData.S["ti"] = (L_GameData.S.get("ti") if J.t(L_GameData.S.get("ti")) else {})
		J.sk(L_GameData.S.get("ti"), "raised", J.add((J.g(L_GameData.S.get("ti"), "raised") if J.t(J.g(L_GameData.S.get("ti"), "raised")) else 0.0), 1.0))
		if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))):
			J.sk(L_GameData.S.get("ti"), "armed", J.add((J.g(L_GameData.S.get("ti"), "armed") if J.t(J.g(L_GameData.S.get("ti"), "armed")) else 0.0), 1.0))
		if not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
			L_GameDread.dread(L_GameDread.DREAD_RAISE)
			L_GameDread.orderEv("raise", c)
		if J.t((c.get("free") if c is Dictionary else J.g(c, "free"))):
			L_GamePlayer.tally("straggler")
		if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))):
			L_GamePlayer.tally("raisedBoss")
		L_GamePhyl.corrRaised(c)
		if c is Dictionary: c["result"] = "raised"
		else: J.sk(c, "result", "raised")
		if (J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) or J.t((c.get("elite") if c is Dictionary else J.g(c, "elite")))):
			L_GamePlayer.moment((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " rises: ") + ("a boss" if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else "an elite")) + " serves you"), "ok")
		var _f15 = func(t_1 = null):
			return J.g(J.gi(L_GameSkillsMarket.TRAITS, t_1), "name")
		if c is Dictionary: c["minion"] = (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " (") + J.mc_join(J.mc_map((m.get("traits") if m is Dictionary else J.g(m, "traits")), _f15), ", ")) + ")")
		else: J.sk(c, "minion", (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " (") + J.mc_join(J.mc_map((m.get("traits") if m is Dictionary else J.g(m, "traits")), _f15), ", ")) + ")"))
		J.fcall(L_Scenes.sfx, ["raise"])
		L_Fx.fxe("raise", c)
	else:
		if c is Dictionary: c["result"] = "failed"
		else: J.sk(c, "result", "failed")
		J.fcall(L_Scenes.sfx, ["fail"])
		L_Fx.fxe("rfail", c)
		L_GameSpirit.spiritFrom(c)
		if (J.t(L_GameFaithStory.hasMod("thrift", "a")) and J.gt(cost, 0.0)):
			var back = J.m_floor((J.n(cost) * J.n(L_GameFaithStory.FRUGAL)))
			if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), back)])
			else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), back)]))
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("Frugal Rites: " + J.s(back)) + " mana comes back."), "c": "ok"})

static func bodyValue(c = null):
	return J.add(J.add((((1000.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else 0.0) + (300.0 if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else 0.0)) + (J.n((c.get("rankI") if c is Dictionary else J.g(c, "rankI"))) * 50.0)), (c.get("lvl") if c is Dictionary else J.g(c, "lvl"))), (500.0 if J.t((c.get("free") if c is Dictionary else J.g(c, "free"))) else 0.0))

## Whether "Raise the best" would try any body at all: enough mana for one of them, and nothing that forbids it.
static func canRaiseAny() -> bool:
	if J.t(L_GameAbbey.quietLocked()):
		return false
	var mana := J.n(J.g(J.g(L_GameData.S, "player"), "mana"))
	for c in J.iter(J.g(J.g(L_GameData.S, "run"), "corpses")):
		if not J.t(J.g(c, "tried")) and not J.t(soulBound(c)) and mana >= J.n(raiseCost(c)):
			return true
	return false

static func raiseBest():
	if (not J.eq(L_GameData.S.get("mode"), "raise")):
		return 0.0
	var r = L_GameData.S.get("run")
	var P_ = L_GameData.S.get("player")
	var n = 0.0
	var rose := false
	var _f1 = func(c = null):
		return (not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))))
	var _f2 = func(a = null, b = null):
		return (J.n(bodyValue(b)) - J.n(bodyValue(a)))
	for c_1 in J.iter(J.mc_sort(J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1), _f2)):
		if J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
			break
		if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), raiseCost(c_1)):
			continue
		tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")), (J.gt(L_GameData.S.get("salts"), 0.0) if J.t(((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss")) if J.t((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss"))) else (c_1.get("elite") if c_1 is Dictionary else J.g(c_1, "elite")))) else ((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss")) if J.t((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss"))) else (c_1.get("elite") if c_1 is Dictionary else J.g(c_1, "elite")))))
		rose = rose or J.eq(J.g(c_1, "result"), "raised")
		n = J.n(n) + 1.0
	if rose: L_GamePlayer.refused = null   # one that stayed down is no answer to a press that raised others
	return n

static func weakest():
	var _f1 = func(a = null, b = null):
		return (J.n(L_GamePhasesTown.mPower(a)) - J.n(L_GamePhasesTown.mPower(b)))
	var _t2 = J.gi(J.mc_sort(J.mc_slice(L_GameData.S.get("army")), _f1), 0.0)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func returnGear(m = null):
	L_GameArmy.charmHome(m)
	if not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))):
		return null
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		if J.t(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)):
			J.mc_push(L_GameData.S.get("inv"), J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl))
			J.si((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl, null)

static func release(uid = null):
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(J.mc_concat(L_GameData.S.get("army"), L_GamePhasesTown.benched()), _f1)
	if (m is Array or m is Dictionary or (m and m == m)):
		returnGear(m)
	var _f2 = func(m_1 = null):
		return (not J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), uid))
	L_GameData.S["army"] = J.mc_filter(L_GameData.S.get("army"), _f2)
	if J.t(L_GameData.S.get("reserve")):
		var _f3 = func(m_2 = null):
			return (not J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), uid))
		L_GameData.S["reserve"] = J.mc_filter(L_GameData.S.get("reserve"), _f3)
	if J.t(L_GameData.S.get("waiting")):
		var _f4 = func(m_3 = null):
			return (not J.eq((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid")), uid))
		L_GameData.S["waiting"] = J.mc_filter(L_GameData.S.get("waiting"), _f4)
	L_GameFaithStory.bondsClean()

static func giveGear(uid = null, u = null):
	if J.eq(L_GameData.S.get("mode"), "battle"):
		return null
	var m = L_GamePhasesTown.findMinion(uid)
	var _f1 = func(x = null):
		return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)
	var i = J.mc_findIndex(L_GameData.S.get("inv"), _f1)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("armed") if m is Dictionary else J.g(m, "armed")))) or J.lt(i, 0.0)):
		return null
	var it = J.gi(L_GameData.S.get("inv"), i)
	var sl = J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")
	if m is Dictionary: m["eq"] = ((m.get("eq") if m is Dictionary else J.g(m, "eq")) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else {"weapon": null, "armor": null, "relic": null})
	else: J.sk(m, "eq", ((m.get("eq") if m is Dictionary else J.g(m, "eq")) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else {"weapon": null, "armor": null, "relic": null}))
	J.mc_splice(L_GameData.S.get("inv"), i, 1.0)
	if J.t(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)):
		J.mc_push(L_GameData.S.get("inv"), J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl))
	J.si((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl, it)
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
	else: J.sk(m, "hp", J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))]))

static func takeGear(uid = null, sl = null):
	if J.eq(L_GameData.S.get("mode"), "battle"):
		return null
	var m = L_GamePhasesTown.findMinion(uid)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq")))) or not J.t(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl))):
		return null
	var it = J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)
	if (J.ge(J.length_(L_GameData.S.get("inv")), L_GameData.bagMax()) and not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))):
		L_GamePlayer.refuse("Your bag is full. Make room first.")
		return null
	J.mc_push(L_GameData.S.get("inv"), it)
	J.si((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl, null)
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
	else: J.sk(m, "hp", J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))]))

