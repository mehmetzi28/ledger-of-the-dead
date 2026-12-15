# Translated from src/game-town2.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameTown2
extends RefCounted

static var B4_LOCK = null
static var YARD_XP = null
static var YARD_GAP = null
static var YARD_SELL = null
static var LIB_STUDY = null
static var RESPEC_GOLD = null
static var RESPEC_DUST = null
static var RESPEC_DAYS = null
static var EMB_DAYS = null
static var EMB_RAISE = null
static var APO_POT = null
static var APO_BREW = null
static var WAR_ODDS = null
static var TEMPLE_DEV = null
static var TEMPLE_BUFF = null
static var SIEGE_BELL = null
static var SIEGE_LIB = null
static var SIEGE_APO = null
static var SIEGE_WAR = null
static var SIEGE_YARD = null
static var SPEC = null
static var EMB_RAISING = null

static func _top():
	B4_LOCK = 3.0
	YARD_XP = 0.04
	YARD_GAP = 2.0
	YARD_SELL = 150.0
	LIB_STUDY = 20.0
	RESPEC_GOLD = 500.0
	RESPEC_DUST = 20.0
	RESPEC_DAYS = 7.0
	EMB_DAYS = 3.0
	EMB_RAISE = 5.0
	APO_POT = 0.1
	APO_BREW = 0.1
	WAR_ODDS = 0.02
	TEMPLE_DEV = 0.1
	TEMPLE_BUFF = 0.25
	SIEGE_BELL = 0.03
	SIEGE_LIB = 0.03
	SIEGE_APO = 0.04
	SIEGE_WAR = 0.04
	SIEGE_YARD = 0.05
	var _f1 = func():
		return L_GamePhasesTown.townOpen()
	var _f2 = func(n = null):
		return (("the Reserve gains " + J.s(L_GamePhasesTown.b100((J.n(YARD_XP) * J.n(n))))) + "% of a level each dawn")
	var _f3 = func():
		return J.ge(clearsN(), 3.0)
	var _f4 = func(n_1 = null):
		return ((J.s((J.n(LIB_STUDY) * J.n(n_1))) + "% of kills count twice for study") + (", stat respec" if J.ge(n_1, 2.0) else ""))
	var _f5 = func():
		return J.ge(clearsN(), 4.0)
	var _f6 = func(n_2 = null):
		return (((("keeps a body " + J.s(embDays(n_2))) + " days, +") + J.s((J.n(EMB_RAISE) * J.n(n_2)))) + "% to raise it")
	var _f7 = func():
		return J.gt(L_GamePlayer.T_("siegeWarned"), 0.0)
	var _f8 = func(n_3 = null):
		return (((("sieges warned " + J.s((1.0 + J.m_floor(J.div(J.n(n_3), 2.0))))) + " dawn") + ("s" if J.t(J.m_floor(J.div(J.n(n_3), 2.0))) else "")) + " ahead")
	var _f9 = func():
		return J.ge(L_GamePhasesTown.blRaw("forge"), 2.0)
	var _f10 = func(n_4 = null):
		return ((((("potions " + J.s(L_GamePhasesTown.b100((J.n(APO_POT) * J.n(n_4))))) + "% and brewing ") + J.s(L_GamePhasesTown.b100((J.n(APO_BREW) * J.n(n_4))))) + "% cheaper") + (", one more on the belt" if J.ge(n_4, 3.0) else ""))
	var _f11 = func():
		return J.gt(L_GamePlayer.T_("raidsSent"), 0.0)
	var _f12 = func(n_5 = null):
		return (((("+" + J.s(warSquad(n_5))) + " squad, raids +") + J.s(L_GamePhasesTown.b100((J.n(WAR_ODDS) * J.n(n_5))))) + "%")
	var _f13 = func():
		return (not not J.t(L_GamePantheon.faithOf()))
	var _f14 = func(n_6 = null):
		return (((("devotion " + J.s(L_GamePhasesTown.b100((J.n(TEMPLE_DEV) * J.n(n_6))))) + "% faster") + (((", gifts +" + J.s(L_GamePhasesTown.b100(TEMPLE_BUFF))) + "%") if J.ge(n_6, 3.0) else "")) + (", a weekly omen" if J.ge(n_6, 5.0) else ""))
	J.call_static("Object", "assign", [L_GamePhasesTown.BUILD, {"yard": {"name": "Charnel Yard", "open": _f1, "desc": (((("Each dawn your Reserve minions train: " + J.s(L_GamePhasesTown.b100(YARD_XP))) + "% of a level per Yard level, never past your army's highest level -") + J.s(YARD_GAP)) + "."), "now": _f2}, "library": {"name": "Library", "open": _f3, "desc": (("Every kill has a " + J.s(LIB_STUDY)) + "% chance per level to count twice toward studying and mastering its kind. From level 2 you can buy a stat respec."), "now": _f4}, "embalm": {"name": "Embalmery", "open": _f5, "desc": (((("Keep one untried body from each gate run and raise it in town later, +" + J.s(EMB_RAISE)) + "% raise chance per level. Bodies keep for ") + J.s(EMB_DAYS)) + " days and a day more per level."), "now": _f6}, "bell": {"name": "Bell Tower", "open": _f7, "desc": "The siege warning comes one dawn earlier for every two levels.", "now": _f8}, "apoth": {"name": "Apothecary", "open": _f9, "desc": (((("Potions cost " + J.s(L_GamePhasesTown.b100(APO_POT))) + "% less and brewing ") + J.s(L_GamePhasesTown.b100(APO_BREW))) + "% less gold per level. At level 3 the belt holds one more of each."), "now": _f10}, "war": {"name": "War table", "open": _f11, "desc": (("A Commander leads one more follower at levels 1, 3 and 5, and raids are " + J.s(L_GamePhasesTown.b100(WAR_ODDS))) + "% likelier to win per level."), "now": _f12}, "temple": {"name": "Temple", "open": _f13, "desc": (((("Devotion grows " + J.s(L_GamePhasesTown.b100(TEMPLE_DEV))) + "% faster per level. At level 3 your oath's gifts are ") + J.s(L_GamePhasesTown.b100(TEMPLE_BUFF))) + "% stronger and your god's chapel opens; at level 5 you can call a new omen once a week, today's or, through your god, tomorrow's."), "now": _f14}}])
	SPEC = J.data("game_town2", "SPEC")
	var _f15 = func(n_7 = null):
		return (("Reserve minions on the wall have +" + J.s(L_GamePhasesTown.b100((J.n(SIEGE_YARD) * J.n(n_7))))) + "% max HP")
	var _f16 = func(n_8 = null):
		return (("the Inquisitor Captain has " + J.s(L_GamePhasesTown.b100((J.n(SIEGE_LIB) * J.n(n_8))))) + "% less HP")
	var _f17 = func():
		return "one fallen attacker is kept as a body when the siege is won"
	var _f18 = func(n_9 = null):
		return (("attackers have " + J.s(L_GamePhasesTown.b100((J.n(SIEGE_BELL) * J.n(n_9))))) + "% less HP")
	var _f19 = func(n_10 = null):
		return (("waves 2 and 3 mend you for " + J.s(L_GamePhasesTown.b100((J.n(SIEGE_APO) * J.n(n_10))))) + "% of max HP")
	var _f20 = func(n_11 = null):
		return (("sieges pay " + J.s(L_GamePhasesTown.b100((J.n(SIEGE_WAR) * J.n(n_11))))) + "% more gold")
	J.call_static("Object", "assign", [L_GamePhasesTown.SIEGE_PERK, {"yard": {"t": _f15, "d": (("Reserve minions on the wall have +" + J.s(L_GamePhasesTown.b100(SIEGE_YARD))) + "% max HP per level.")}, "library": {"t": _f16, "d": (("The Inquisitor Captain has " + J.s(L_GamePhasesTown.b100(SIEGE_LIB))) + "% less HP per level.")}, "embalm": {"t": _f17, "d": "When a siege is won, one fallen attacker is kept in the Embalmery, if there is room."}, "bell": {"t": _f18, "d": (("Attackers have " + J.s(L_GamePhasesTown.b100(SIEGE_BELL))) + "% less HP per level.")}, "apoth": {"t": _f19, "d": (("Waves 2 and 3 mend you for " + J.s(L_GamePhasesTown.b100(SIEGE_APO))) + "% of your max HP per level.")}, "war": {"t": _f20, "d": (("Sieges pay " + J.s(L_GamePhasesTown.b100(SIEGE_WAR))) + "% more gold per level.")}}])
	EMB_RAISING = false

static func clearsN():
	var _t1 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var _f2 = func(k = null):
		return J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), k)
	return J.length_(J.mc_filter(J.call_static("Object", "keys", [(_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {})]), _f2))

static func bOpen(k = null):
	var _t2 = (not not J.t(J.gi(L_GamePhasesTown.BUILD, k)))
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = ((not J.t(J.g(J.gi(L_GamePhasesTown.BUILD, k), "open"))) or J.gt(L_GamePhasesTown.blRaw(k), 0.0))
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mcall(J.gi(L_GamePhasesTown.BUILD, k), "open", []))
	return _t2

static func embDays(n = null):
	return (1000000.0 if J.t(L_GamePantheon.iceHouse()) else J.add(J.add(J.add(J.add(J.add(EMB_DAYS, L_GameResearch.rsEmb()), n), (3.0 if J.t(hasSpec("embalm", 3.0, "a")) else 0.0)), L_GameVillages.vilEmbDays()), L_GameWx.wxEmb()))

static func warSquad(n = null):
	return (((1.0 if J.ge(n, 1.0) else 0.0) + (1.0 if J.ge(n, 3.0) else 0.0)) + (1.0 if J.ge(n, 5.0) else 0.0))

static func buildReady(k = null):
	var _t1 = J.lt(L_GamePhasesTown.blRaw(k), B4_LOCK)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else L_GameAbbey.throneDown())

static func hasSpec(k = null, lv = null, c = null):
	return (not not ((((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")))) and J.t(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k))) and J.eq(J.gi(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), lv), c)) and J.ge(L_GamePhasesTown.blRaw(k), lv)) and J.ge(L_GamePhasesTown.bl(k), lv)))

static func specPend(k = null):
	var _f1 = func(lv = null):
		var _t2 = J.ge(L_GamePhasesTown.blRaw(k), lv)
		return ((not ((J.t((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec"))) and J.t(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k))) and J.t(J.gi(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), lv)))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.mc_filter([3.0, 5.0], _f1) if J.t(J.gi(SPEC, k)) else [])

static func specName(k = null, lv = null, c = null):
	return (J.gi(J.gi(J.gi(J.gi(SPEC, k), lv), (0.0 if (c is String and c == "a") else 1.0)), 0.0) if (J.t(J.gi(SPEC, k)) and J.t(J.gi(J.gi(SPEC, k), lv))) else "")

static func chooseSpec(k = null, lv = null, c = null):
	if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(SPEC, k))) or not J.t(J.gi(J.gi(SPEC, k), lv))) or ((not (c is String and c == "a")) and (not (c is String and c == "b")))) or not J.mc_includes(specPend(k), lv)):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["spec"] = ((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")) if J.t((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec"))) else {})
	else: J.sk(L_GameData.S, "spec", ((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")) if J.t((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec"))) else {}))
	J.si((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k, J.call_static("Object", "assign", [{}, J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), {J.key(lv): c}]))
	L_GamePlayer.tally("specs")
	if (((k is String and k == "library") and (lv is float and lv == 3.0)) and (c is String and c == "a")):
		var _o1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var _t2 = J.n((_o1.get("pts") if _o1 is Dictionary else J.g(_o1, "pts")))
		if _o1 is Dictionary: _o1["pts"] = _t2 + 1.0
		else: J.sk(_o1, "pts", _t2 + 1.0)
		pass
	if (((k is String and k == "library") and (lv is float and lv == 5.0)) and (c is String and c == "a")):
		J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", J.add((J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp")) else 0.0), 1.0))
		pass
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func cryptSlot():
	return (1.0 if J.t(hasSpec("crypt", 5.0, "b")) else 0.0)

static func reserveSpec():
	return (4.0 if J.t(hasSpec("crypt", 3.0, "a")) else 0.0)

static func townHpK(m = null):
	return ((1.05 if J.t(hasSpec("crypt", 3.0, "b")) else 1.0) * ((1.0 + (J.n(SIEGE_YARD) * J.n(L_GameSiege2.sbl("yard")))) if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) else 1.0))

static func smithK():
	return (0.1 if J.t(hasSpec("forge", 3.0, "a")) else 0.0)

static func temperK():
	return (0.75 if J.t(hasSpec("forge", 3.0, "b")) else 1.0)

static func temperStep():
	return (2.0 if J.t(hasSpec("forge", 5.0, "b")) else 1.0)

static func hfTownK():
	return (0.75 if J.t(hasSpec("forge", 5.0, "a")) else 1.0)

static func townRaise(c = null):
	var n = 0.0
	if (J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) and J.t(hasSpec("ossuary", 3.0, "a"))):
		n = J.add(n, 10.0)
		pass
	if (J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) and J.t(hasSpec("ossuary", 5.0, "a"))):
		n = J.add(n, 10.0)
		pass
	if J.t(hasSpec("ossuary", 5.0, "b")):
		n = J.add(n, 5.0)
		pass
	n = J.add(n, L_GameDread.cleanRaise())
	if (EMB_RAISING is Array or EMB_RAISING is Dictionary or (EMB_RAISING and EMB_RAISING == EMB_RAISING)):
		n = J.add(n, ((J.n(EMB_RAISE) * J.n(L_GamePhasesTown.bl("embalm"))) + (15.0 if J.t(hasSpec("embalm", 5.0, "a")) else 0.0)))
		pass
	n = J.add(n, L_GameGarden.GARDEN_RAISING)
	return n

static func skillK():
	return (0.95 if J.t(hasSpec("altar", 3.0, "a")) else 1.0)

static func empowerK():
	return (0.75 if J.t(hasSpec("altar", 3.0, "b")) else 1.0)

static func manaK():
	return (1.1 if J.t(hasSpec("altar", 5.0, "a")) else 1.0)

static func townStart(r = null):
	if ((J.t(hasSpec("ossuary", 3.0, "b")) and not (L_GameBrew.PREP_SKIP is Array or L_GameBrew.PREP_SKIP is Dictionary or (L_GameBrew.PREP_SKIP and L_GameBrew.PREP_SKIP == L_GameBrew.PREP_SKIP))) and J.t(L_GamePhasesTown.gainSoul())):
		J.fcall(L_GameRuns.log_, ["The Soul Well gives you a Soul for the road.", "ok"])
		pass

static func townKill(e = null):
	if (((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and J.t(hasSpec("altar", 5.0, "b"))) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		L_GamePhasesTown.gainSoul()
		pass

static func libStudy():
	return J.add(((J.n(LIB_STUDY) * J.n(L_GamePhasesTown.bl("library"))) * (1.5 if J.t(hasSpec("library", 3.0, "b")) else 1.0)), L_GameResearch.rsStudyK())

static func archiveK(e = null):
	return (1.05 if ((J.t(hasSpec("library", 5.0, "b")) and J.t(L_GameData.masteryOf((e.get("base") if e is Dictionary else J.g(e, "base"))))) and J.eq(J.g(L_GameData.masteryOf((e.get("base") if e is Dictionary else J.g(e, "base"))), "id"), "ledgered")) else 1.0)

static func bellAhead():
	return J.m_floor(J.div(J.n(L_GamePhasesTown.bl("bell")), 2.0))

static func apoPotK():
	return (1.0 - (J.n(APO_POT) * J.n(L_GamePhasesTown.bl("apoth"))))

static func apoBrewK():
	return (1.0 - (J.n(APO_BREW) * J.n(L_GamePhasesTown.bl("apoth"))))

static func apoBelt():
	return (1.0 if J.ge(L_GamePhasesTown.bl("apoth"), 3.0) else 0.0)

static func brewTwice():
	return hasSpec("apoth", 3.0, "a")

static func censerK():
	return (2.0 if J.t(hasSpec("apoth", 3.0, "b")) else 1.0)

static func freeBrew():
	var _t1 = hasSpec("apoth", 5.0, "a")
	var _t2 = ((not J.eq((L_GameData.S.get("freeBrew") if L_GameData.S is Dictionary else J.g(L_GameData.S, "freeBrew")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else L_GameCollection.collBrew())

static func kitchenHeal():
	return hasSpec("apoth", 5.0, "b")

static func warSquadN():
	return warSquad(L_GamePhasesTown.bl("war"))

static func warOdds():
	return ((J.n(WAR_ODDS) * J.n(L_GamePhasesTown.bl("war"))) + (0.05 if J.t(hasSpec("war", 5.0, "a")) else 0.0))

static func warGold():
	return (1.25 if J.t(hasSpec("war", 3.0, "a")) else 1.0)

static func bannerFree():
	return hasSpec("war", 3.0, "b")

static func spyK():
	return (2.0 if J.t(hasSpec("war", 5.0, "b")) else 1.0)

static func templeDev():
	return (1.0 + (J.n(TEMPLE_DEV) * J.n(L_GamePhasesTown.bl("temple"))))

static func templeBuff():
	return (J.add(1.0, TEMPLE_BUFF) if J.ge(L_GamePhasesTown.bl("temple"), 3.0) else 1.0)

static func townSiegeWave(list = null, r = null):
	var hpK = (1.0 - (J.n(SIEGE_BELL) * J.n(L_GameSiege2.sbl("bell"))))
	var atkK = (0.95 if J.t(hasSpec("bell", 3.0, "a")) else 1.0)
	L_GameDread.dreadWave(list, r)
	for e in J.iter(list):
		var k = hpK
		if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))):
			k = (J.n(k) * ((1.0 - (J.n(SIEGE_LIB) * J.n(L_GameSiege2.sbl("library")))) * (0.85 if J.t(hasSpec("bell", 5.0, "b")) else 1.0)))
			pass
		if (not (k is float and k == 1.0)):
			var _t1 = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(k)))])
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			pass
		if (not (atkK is float and atkK == 1.0)):
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(atkK)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(atkK)))]))
			pass
		pass
	L_GameDread.bellDefense(list, r)
	L_GameSiege2.worksWave(list, r)
	L_GamePantheon.godSiegeWave(list, r)
	L_GameVillages.vilMobs(list, r)
	L_GamePhyl.phylWave(list, r)
	if (J.t((r.get("room") if r is Dictionary else J.g(r, "room"))) and J.t(L_GameSiege2.sbl("apoth"))):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var h = L_GameRuns.healAlly(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * J.n(SIEGE_APO)) * J.n(L_GameSiege2.sbl("apoth")))))
		if (h is Array or h is Dictionary or (h and h == h)):
			J.fcall(L_GameRuns.log_, [(("The Apothecary's salves: +" + J.s(h)) + " HP."), "ok"])
			pass
		pass

static func siegePayK():
	return ((((1.0 + (J.n(SIEGE_WAR) * J.n(L_GameSiege2.sbl("war")))) * (1.2 if J.t(hasSpec("bell", 3.0, "b")) else 1.0)) * J.n(L_GameDread.dreadPayK())) * J.n(L_GamePantheon.godPayK()))

static func siegeDustK():
	return (2.0 if J.t(hasSpec("bell", 5.0, "a")) else 1.0)

static func townSiegeWon(r = null):
	L_GameDread.dread(((-J.n(L_GameDread.DREAD_SIEGE_WON)) * J.n(L_GameDread.tollK())))
	if ((not J.t(L_GameSiege2.sbl("embalm")) or not J.t((r.get("fallen") if r is Dictionary else J.g(r, "fallen")))) or not J.t(J.length_((r.get("fallen") if r is Dictionary else J.g(r, "fallen"))))):
		return null
		pass
	var _f1 = func(x = null):
		return ((not J.t((x.get("boss") if x is Dictionary else J.g(x, "boss")))) if (x is Array or x is Dictionary or (x and x == x)) else x)
	var c = L_GameData.pick(J.mc_filter(J.mc_concat((r.get("fallen") if r is Dictionary else J.g(r, "fallen")), ((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else [])), _f1))
	if ((c is Array or c is Dictionary or (c and c == c)) and J.t(embKeep(c, true))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("The Embalmery takes in " + J.s(L_GameSkillsMarket.withArticle(((c.get("base") if c is Dictionary else J.g(c, "base")) if J.t((c.get("base") if c is Dictionary else J.g(c, "base"))) else (c.get("name") if c is Dictionary else J.g(c, "name")))))) + " from the walls."), "c": "ok"})
		pass

static func yardDawn():
	var n = L_GamePhasesTown.bl("yard")
	if not (n is Array or n is Dictionary or (n and n == n)):
		return 0.0
		pass
	var _f1 = func(m = null):
		return (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
	var top = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))]))
	if not (top is Array or top is Dictionary or (top and top == top)):
		return 0.0
		pass
	var k = (((J.n(YARD_XP) * J.n(n)) * (1.5 if J.t(hasSpec("yard", 3.0, "a")) else 1.0)) * (2.0 if J.t(hasSpec("crypt", 5.0, "a")) else 1.0))
	var cap = (J.n(top) - J.n((0.0 if J.t(hasSpec("yard", 3.0, "b")) else YARD_GAP)))
	var pupils = J.mc_slice(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
	if J.t(hasSpec("yard", 5.0, "a")):
		var _f2 = func(m_1 = null):
			return ((not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))) if J.t((not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall"))))) else (not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall")))))
		var _f3 = func(a = null, b = null):
			return (J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) - J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))))
		J.mcall(pupils, "push", J.concat_all([J.to_array(J.mc_slice(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2), _f3), 0.0, 3.0))]))
		pass
	var ups = 0.0
	for m_2 in J.iter(pupils):
		var c = ((J.n(top) - J.n(YARD_GAP)) if J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_2) else cap)
		var gain = J.m_round((J.n(L_GameData.mneed((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")))) * J.n(k)))
		while ((J.gt(gain, 0.0) and J.lt((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")), c)) and J.lt((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))):
			var step = J.m_min_v([gain, J.m_max_v([1.0, (J.n(L_GameData.mneed((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")))) - J.n((m_2.get("xp") if m_2 is Dictionary else J.g(m_2, "xp"))))])])
			gain = (J.n(gain) - J.n(step))
			ups = J.add(ups, L_GamePlayer.minionXp(m_2, step))
			pass
		pass
	if (ups is Array or ups is Dictionary or (ups and ups == ups)):
		L_GamePlayer.tally("yardUps", ups)
		pass
	return ups

static func yardSell(uid = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(hasSpec("yard", 5.0, "b"))):
		return 0.0
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) or J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))):
		return 0.0
		pass
	var g = yardPrice(m)
	L_GameRuns.returnGear(m)
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2)
	else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2))
	L_GameFaithStory.bondsClean()
	var _o3 = L_GameData.S
	var _t4 = J.add(J.g(_o3, "gold"), g)
	J.sk_acc(_o3, "gold", _t4)
	L_GamePlayer.tally("yardSold")
	J.fcall(L_Scenes.sfx, ["coin"])
	return g

static func yardPrice(m = null):
	return (((J.n(YARD_SELL) * J.n((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) * J.n(J.add(1.0, ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)))) * (3.0 if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else (1.5 if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else 1.0)))

static func respecCost():
	return ({"g": 0.0, "d": 0.0} if not J.t(L_GamePlayer.T_("respecs")) else {"g": (J.n(RESPEC_GOLD) * J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))), "d": RESPEC_DUST})

static func respecReady():
	var _t1 = J.ge(L_GamePhasesTown.bl("library"), 2.0)
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not (J.t((L_GameData.S.get("respecDay") if L_GameData.S is Dictionary else J.g(L_GameData.S, "respecDay"))) and J.lt((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((L_GameData.S.get("respecDay") if L_GameData.S is Dictionary else J.g(L_GameData.S, "respecDay")))), RESPEC_DAYS))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func respec():
	if not J.t(respecReady()):
		return false
		pass
	var c = respecCost()
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (J.lt(J.g(L_GameData.S, "gold"), (c.get("g") if c is Dictionary else J.g(c, "g"))) or J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d")))):
		return false
		pass
	var base = J.g(J.g(L_GamePlayer.freshState(), "player"), "stats")
	var back = [null]
	back[0] = 0.0
	for k in J.keys((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))):
		var b = (J.gi(base, k) if J.t(J.gi(base, k)) else 0.0)
		if J.gt(J.gi((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k), b):
			back[0] = J.add(back[0], (J.n(J.gi((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k)) - J.n(b)))
			pass
		pass
	if not J.t(back[0]):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n((c.get("g") if c is Dictionary else J.g(c, "g"))))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c.get("d") if c is Dictionary else J.g(c, "d"))))
	else: J.sk(L_GameData.S, "dust", (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c.get("d") if c is Dictionary else J.g(c, "d")))))
	var _f3 = func():
		for k_1 in J.keys((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))):
			J.si((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k_1, J.m_min_v([J.gi((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), k_1), (J.gi(base, k_1) if J.t(J.gi(base, k_1)) else 0.0)]))
			pass
		var _o4 = P_
		var _t5 = J.add((_o4.get("pts") if _o4 is Dictionary else J.g(_o4, "pts")), back[0])
		if _o4 is Dictionary: _o4["pts"] = _t5
		else: J.sk(_o4, "pts", _t5)
	L_GameRuns.vitals(_f3)
	if L_GameData.S is Dictionary: L_GameData.S["respecDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(L_GameData.S, "respecDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("respecs")
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["level"])
	return back[0]

static func embCap():
	return ((1.0 + (1.0 if J.t(hasSpec("embalm", 3.0, "b")) else 0.0)) if J.t(L_GamePhasesTown.bl("embalm")) else 0.0)

static func embHold():
	return (J.add(2.0, L_GamePhasesTown.bl("embalm")) if J.t(L_GamePhasesTown.bl("embalm")) else 0.0)

static func embKeep(c = null, siege = null):
	if ((not J.t(L_GamePhasesTown.bl("embalm")) or not (c is Array or c is Dictionary or (c and c == c))) or J.ge(J.length_(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])), embHold())):
		return false
		pass
	if not (siege is Array or siege is Dictionary or (siege and siege == siege)):
		var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))) or J.t(L_GameRuns.soulBound(c))) or J.ge(((r.get("kept") if r is Dictionary else J.g(r, "kept")) if J.t((r.get("kept") if r is Dictionary else J.g(r, "kept"))) else 0.0), embCap())):
			return false
			pass
		if r is Dictionary: r["kept"] = J.add(((r.get("kept") if r is Dictionary else J.g(r, "kept")) if J.t((r.get("kept") if r is Dictionary else J.g(r, "kept"))) else 0.0), 1.0)
		else: J.sk(r, "kept", J.add(((r.get("kept") if r is Dictionary else J.g(r, "kept")) if J.t((r.get("kept") if r is Dictionary else J.g(r, "kept"))) else 0.0), 1.0))
		if c is Dictionary: c["tried"] = true
		else: J.sk(c, "tried", true)
		if c is Dictionary: c["result"] = "kept"
		else: J.sk(c, "result", "kept")
		pass
	var b = {}
	for k in J.iter(["name", "base", "role", "rankI", "lvl", "boss", "elite", "hf", "af", "tw", "cd", "armed", "aff"]):
		if (J.gi(c, k) != null):
			J.si(b, k, J.gi(c, k))
			pass
		pass
	if L_GameData.S is Dictionary: L_GameData.S["embalm"] = J.mc_concat(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), [{"c": b, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
	else: J.sk(L_GameData.S, "embalm", J.mc_concat(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), [{"c": b, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]))
	L_GamePlayer.tally("embalmed")
	return true

static func embCan(c = null):
	return (not not (((((((J.t(L_GamePhasesTown.bl("embalm")) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and (c is Array or c is Dictionary or (c and c == c))) and not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))) and not J.t(L_GameRuns.soulBound(c))) and J.lt((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kept") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kept")) else 0.0), embCap())) and J.lt(J.length_(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])), embHold())))

static func embKeepId(id = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id)
	var c = (J.mc_find((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1) if (r is Array or r is Dictionary or (r and r == r)) else r)
	return embKeep(c)

static func embDawn():
	if (not J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) or not J.t(J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))))):
		return null
		pass
	var n = J.m_max_v([1.0, L_GamePhasesTown.bl("embalm")])
	var _f1 = func(x = null):
		return J.lt((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((x.get("day") if x is Dictionary else J.g(x, "day")))), embDays(n))
	var keep = J.mc_filter((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), _f1)
	var lost = (J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) - (float(keep.size()) if keep is Array else J.length_(keep)))
	if L_GameData.S is Dictionary: L_GameData.S["embalm"] = keep
	else: J.sk(L_GameData.S, "embalm", keep)
	if (lost is Array or lost is Dictionary or (lost and lost == lost)):
		L_GamePlayer.notify((((J.s(lost) + " kept bod") + ("ies" if J.gt(lost, 1.0) else "y")) + " in the Embalmery spoiled."), "bad")
		pass

static func embRaise(i = null):
	var x = J.gi(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), i)
	if ((not (x is Array or x is Dictionary or (x and x == x)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GamePhasesTown.bl("embalm"))):
		return null
		pass
	var c = J.call_static("Object", "assign", [{"id": ("emb" + J.s(i)), "tried": false}, (x.get("c") if x is Dictionary else J.g(x, "c"))])
	if J.t(hasSpec("embalm", 5.0, "b")):
		if c is Dictionary: c["lvl"] = J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 3.0)])
		else: J.sk(c, "lvl", J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 3.0)]))
		pass
	var run0 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var mode0 = (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))
	var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"corpses": [c], "events": [], "raised": 0.0, "di": 0.0, "enemies": [], "log": []}
	else: J.sk(L_GameData.S, "run", {"corpses": [c], "events": [], "raised": 0.0, "di": 0.0, "enemies": [], "log": []})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	EMB_RAISING = true
	var res = null
	var _xs1 = J.exc_save()
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", J.m_max_v([mana, L_GameRuns.raiseCost(c)]))
	pass
	if J.exc == null:
		L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")), false, true)
		pass
		if J.exc == null:
			if not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
				res = null
				pass
			else:
				var _t2 = J.g((J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0) if J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0)) else {}), "m")
				res = {"ok": J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "raised"), "m": (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null), "minion": (c.get("minion") if c is Dictionary else J.g(c, "minion"))}
				pass
			pass
	EMB_RAISING = false
	if L_GameData.S is Dictionary: L_GameData.S["run"] = run0
	else: J.sk(L_GameData.S, "run", run0)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = mode0
	else: J.sk(L_GameData.S, "mode", mode0)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", mana)
	J.exc_restore(_xs1)
	if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
		J.mc_splice((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), i, 1.0)
		L_GamePlayer.tally("embRaised")
		pass
	return res

static func omenReady():
	var _t1 = J.ge(L_GamePhasesTown.bl("temple"), 5.0)
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not (J.t((L_GameData.S.get("omenCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenCall"))) and ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((L_GameData.S.get("omenCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenCall")))) < 7.0))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func callOmen():
	if not J.t(omenReady()):
		return false
		pass
	var cur = J.g(L_GameGateRules.dayOmen(), "id")
	var _f1 = func(k = null):
		return (not J.eq(k, cur))
	var ids = J.mc_filter(L_GameGateRules.OMEN_NAT, _f1)
	if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": L_GameData.pick(ids)}
	else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": L_GameData.pick(ids)})
	if L_GameData.S is Dictionary: L_GameData.S["omenCall"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(L_GameData.S, "omenCall", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("omensCalled")
	J.fcall(L_Scenes.sfx, ["skill"])
	return J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id")

static func townFix(g = null):
	if J.t((g.get("build") if g is Dictionary else J.g(g, "build"))):
		for k in J.iter(J.call_static("Object", "keys", [(g.get("build") if g is Dictionary else J.g(g, "build"))])):
			J.si((g.get("build") if g is Dictionary else J.g(g, "build")), k, J.m_min_v([L_GamePhasesTown.BUILD_MAX, J.gi((g.get("build") if g is Dictionary else J.g(g, "build")), k)]))
			pass
		pass
	var sp = {}
	if (J.t((g.get("spec") if g is Dictionary else J.g(g, "spec"))) and J.eq(J.typeof_((g.get("spec") if g is Dictionary else J.g(g, "spec"))), "object")):
		for k_1 in J.keys((g.get("spec") if g is Dictionary else J.g(g, "spec"))):
			if (not J.t(J.gi(SPEC, k_1)) or not J.t(J.gi((g.get("spec") if g is Dictionary else J.g(g, "spec")), k_1))):
				continue
				pass
			for lv in J.iter([3.0, 5.0]):
				var c = J.gi(J.gi((g.get("spec") if g is Dictionary else J.g(g, "spec")), k_1), lv)
				if (((c is String and c == "a") or (c is String and c == "b")) and J.ge(((J.gi((g.get("build") if g is Dictionary else J.g(g, "build")), k_1) if J.t((g.get("build") if g is Dictionary else J.g(g, "build"))) else (g.get("build") if g is Dictionary else J.g(g, "build"))) if J.t((J.gi((g.get("build") if g is Dictionary else J.g(g, "build")), k_1) if J.t((g.get("build") if g is Dictionary else J.g(g, "build"))) else (g.get("build") if g is Dictionary else J.g(g, "build")))) else 0.0), lv)):
					J.si(sp, k_1, (J.gi(sp, k_1) if J.t(J.gi(sp, k_1)) else {}))
					J.si(J.gi(sp, k_1), lv, c)
					pass
				pass
			pass
		pass
	if g is Dictionary: g["spec"] = sp
	else: J.sk(g, "spec", sp)
	var _f1 = func(x = null):
		var _t2 = (J.eq(J.typeof_(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "name")), "string") if J.t(((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x)) else ((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x))
		var _t3 = (J.is_finite_((x.get("day") if x is Dictionary else J.g(x, "day"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.gi(L_GameData.RK, J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "rankI")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(x_1 = null):
		return {"c": J.call_static("Object", "assign", [{}, (x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), {"lvl": J.m_max_v([1.0, J.m_floor((J.n(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "lvl")) if J.t(J.n(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "lvl"))) else 1.0))])}]), "day": J.m_floor((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day")))}
	if g is Dictionary: g["embalm"] = (J.mc_map(J.mc_slice(J.mc_filter((g.get("embalm") if g is Dictionary else J.g(g, "embalm")), _f1), 0.0, 8.0), _f4) if J.call_static("Array", "isArray", [(g.get("embalm") if g is Dictionary else J.g(g, "embalm"))]) else [])
	else: J.sk(g, "embalm", (J.mc_map(J.mc_slice(J.mc_filter((g.get("embalm") if g is Dictionary else J.g(g, "embalm")), _f1), 0.0, 8.0), _f4) if J.call_static("Array", "isArray", [(g.get("embalm") if g is Dictionary else J.g(g, "embalm"))]) else []))
	for k_2 in J.iter(["respecDay", "omenCall", "freeBrew"]):
		if ((J.gi(g, k_2) != null) and not J.is_finite_(J.gi(g, k_2))):
			J.del(g, k_2)
			pass
		pass

