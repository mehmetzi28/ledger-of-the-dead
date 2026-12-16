# Translated from src/game-map.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameMap
extends RefCounted

static var MAP_STEP = null
static var MAP_GY_REST = null
static var MAP_GY_N = null
static var MAP_BF_N = null
static var MAP_OLD = null
static var MAP_FRESH = null
static var MAP_BODIES = null
static var MAP_ON = null
static var VALLEY_NODES = null
static var VALLEY_ROADS = null
static var MAP_IDS = null
static var MAP_START = null
static var VALLEY_ADJ = null

static func _top():
	MAP_STEP = 3.0
	MAP_GY_REST = 5.0
	MAP_GY_N = [2.0, 4.0]
	MAP_BF_N = [3.0, 6.0]
	MAP_OLD = 10.0
	MAP_FRESH = 10.0
	MAP_BODIES = 8.0
	MAP_ON = true
	VALLEY_NODES = J.data("game_map", "VALLEY_NODES")
	VALLEY_ROADS = J.data("game_map", "VALLEY_ROADS")
	MAP_IDS = J.call_static("Object", "keys", [VALLEY_NODES])
	MAP_START = ["T", "g0", "g1"]
	var _f1 = func():
		var a = {}
		for id in J.iter(MAP_IDS):
			J.si(a, id, [])
			pass
		for _it2 in J.iter(VALLEY_ROADS):
			var p = (_it2[0] if _it2 is Array and _it2.size() > 0 else J.gi(_it2, 0.0))
			var q = (_it2[1] if _it2 is Array and _it2.size() > 1 else J.gi(_it2, 1.0))
			var n = (_it2[2] if _it2 is Array and _it2.size() > 2 else J.gi(_it2, 2.0))
			J.mc_push(J.gi(a, p), [q, n])
			J.mc_push(J.gi(a, q), [p, n])
			pass
		return a
	VALLEY_ADJ = J.fcall(_f1, [])
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("mapDug"), 100.0)
	var _f4 = func():
		var _t5 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "steps") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
		return J.ge((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else 0.0), 300.0)
	var _f6 = func(_p0 = null):
		var id_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k in J.keys(b):
			J.si(b, k, J.m_max_v([J.gi(b, k), J.m_round((J.n(J.gi(b, k)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id_1, r)
		var t = {"id": id_1, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id_1, t)
	J.mc_forEach([["v_dig", "Grave Digger", "Dig 100 bodies out of the valley's old graveyards.", _f3, {"hpp": 3.0}, 3.0], ["v_walk", "Wayfarer", "Walk 300 steps on the valley's roads.", _f4, {"goldp": 3.0}, 2.0]], _f6)
	var _f7 = func():
		var _t8 = (MAP_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "valley", "t": "The valley", "m": (("The Gates page has a Valley map. A run from where you stand is free; walking to another gate costs steps, and every " + J.s(MAP_STEP)) + " steps spend a watch. Old graveyards and battlefields between the gates hold bodies to dig and raise in town before dawn."), "when": _f7})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["valley"] = ["sys", "valley"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "valley", ["sys", "valley"])

static func nodeName(id = null):
	var n = J.gi(VALLEY_NODES, id)
	var _t4 = null
	if not (n is Array or n is Dictionary or (n and n == n)):
		_t4 = ""
	else:
		var _t6 = null
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "gate"):
			var _t7 = J.g((J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))) if J.t(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g")))) else {}), "name")
			_t6 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "")
		else:
			_t6 = (n.get("name") if n is Dictionary else J.g(n, "name"))
		_t4 = _t6
	return _t4

static func gateNode(di = null):
	return ("g" + J.s(di))

static func mapSt():
	if (not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) or (not J.eq(J.typeof_((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))), "object"))):
		if L_GameData.S is Dictionary: L_GameData.S["map"] = {"pos": "T", "st": 0.0, "seen": {}, "sites": {}, "steps": 0.0, "dug": 0.0, "bodies": []}
		else: J.sk(L_GameData.S, "map", {"pos": "T", "st": 0.0, "seen": {}, "sites": {}, "steps": 0.0, "dug": 0.0, "bodies": []})
		pass
	return (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))

static func mapPos():
	return (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos") if (((MAP_ON is Array or MAP_ON is Dictionary or (MAP_ON and MAP_ON == MAP_ON)) and J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))) and J.t(J.gi(VALLEY_NODES, J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos")))) else "T")

static var _path_memo := {}

static func mapPath(a = null, b = null):   # R85: the valley's roads are fixed, so each path is worked out once
	var mk := str(a) + "|" + str(b)
	if not _path_memo.has(mk):
		_path_memo[mk] = _mapPath(a, b)
	var r: Dictionary = _path_memo[mk]
	return {"d": r.d, "path": r.path.duplicate()}

static func _mapPath(a = null, b = null):
	if (not J.t(J.gi(VALLEY_NODES, a)) or not J.t(J.gi(VALLEY_NODES, b))):
		return {"d": INF, "path": []}
		pass
	if J.eq(a, b):
		return {"d": 0.0, "path": [a]}
		pass
	var d = {J.key(a): 0.0}
	var from = {}
	var done = J.new_obj("Set", [])
	var _first1 = true
	while true:
		_first1 = false
		var u = null
		for k in J.keys(d):
			if (not J.mc_has(done, k) and ((u == null) or J.lt(J.gi(d, k), J.gi(d, u)))):
				u = k
				pass
			pass
		if (u == null):
			return {"d": INF, "path": []}
			pass
		if J.eq(u, b):
			var p = [b]
			while (not J.eq((p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0)), a)):
				J.mc_unshift(p, J.gi(from, (p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0))))
				pass
			return {"d": J.gi(d, u), "path": p}
			pass
		J.mc_add(done, u)
		for _it2 in J.iter(J.gi(VALLEY_ADJ, u)):
			var v = (_it2[0] if _it2 is Array and _it2.size() > 0 else J.gi(_it2, 0.0))
			var n = (_it2[1] if _it2 is Array and _it2.size() > 1 else J.gi(_it2, 1.0))
			if ((J.gi(d, v) == null) or J.lt(J.add(J.gi(d, u), n), J.gi(d, v))):
				J.si(d, v, J.add(J.gi(d, u), n))
				J.si(from, v, u)
				pass
			pass
		pass

static func mapDist(a = null, b = null):
	return J.g(mapPath(a, b), "d")

static func roadIx(a = null, b = null):
	var _f1 = func(_p0 = null):
		var p = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var q = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return ((J.eq(q, b) if J.t(J.eq(p, a)) else J.eq(p, a)) if J.t((J.eq(q, b) if J.t(J.eq(p, a)) else J.eq(p, a))) else (J.eq(q, a) if J.t(J.eq(p, b)) else J.eq(p, b)))
	return J.mc_findIndex(VALLEY_ROADS, _f1)

static func mapSeen(id = null):
	var n = J.gi(VALLEY_NODES, id)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return false
		pass
	if ((J.mc_includes(MAP_START, id) or J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "village")) or ((J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"))) and J.t(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), id)))):
		return true
		pass
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "gate") and not J.t(L_GameAbbey.gateLocked((n.get("g") if n is Dictionary else J.g(n, "g"))))):
		return true
		pass
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "tower") and J.t(L_GamePhasesTown.towerOpen())):
		return true
		pass
	var _t1 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var clr = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {})
	var _f2 = func(_p0 = null):
		var v = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return (J.gi(clr, J.g(J.gi(VALLEY_NODES, v), "g")) if J.t(J.eq(J.g(J.gi(VALLEY_NODES, v), "k"), "gate")) else J.eq(J.g(J.gi(VALLEY_NODES, v), "k"), "gate"))
	return J.mc_some(J.gi(VALLEY_ADJ, id), _f2)

static func tripSteps(id = null):
	if not (MAP_ON is Array or MAP_ON is Dictionary or (MAP_ON and MAP_ON == MAP_ON)):
		return 0.0
		pass
	var d = mapDist(mapPos(), id)
	return J.m_max_v([0.0, (J.n(J.add(((J.n(d) - 1.0) if ((J.ge(d, 2.0) and J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))) and J.eq(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ford"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else d), L_GameWx.wxLong(d))) - J.n((L_GamePurse.rsSalted(id) if J.ge(d, 1.0) else 0.0)))])

static func mapStep():
	return J.add(J.add(MAP_STEP, L_GameWx.wxStep()), L_GameResearch.rsStep())

static func mapCan(id = null, need_ = null):
	if not (MAP_ON is Array or MAP_ON is Dictionary or (MAP_ON and MAP_ON == MAP_ON)):
		return true
		pass
	if (not J.t(J.gi(VALLEY_NODES, id)) or not J.t(mapSeen(id))):
		return false
		pass
	var _t1 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var w = J.m_floor(J.div(J.n(J.add((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0), tripSteps(id))), J.n(mapStep())))
	return (J.ge((J.n((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))) - J.n(w)), (1.0 if (need_ == null) else need_)) if J.t(J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) else J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0))

static func mapGo(id = null, need_ = null):
	if not (MAP_ON is Array or MAP_ON is Dictionary or (MAP_ON and MAP_ON == MAP_ON)):
		return true
		pass
	if not J.t(mapCan(id, need_)):
		return false
		pass
	var M = mapSt()
	var d = tripSteps(id)
	if not (d is Array or d is Dictionary or (d and d == d)):
		if M is Dictionary: M["pos"] = id
		else: J.sk(M, "pos", id)
		return true
		pass
	var p = J.g(mapPath(mapPos(), id), "path")
	if M is Dictionary: M["rw"] = ((M.get("rw") if M is Dictionary else J.g(M, "rw")) if J.call_static("Array", "isArray", [(M.get("rw") if M is Dictionary else J.g(M, "rw"))]) else [])
	else: J.sk(M, "rw", ((M.get("rw") if M is Dictionary else J.g(M, "rw")) if J.call_static("Array", "isArray", [(M.get("rw") if M is Dictionary else J.g(M, "rw"))]) else []))
	var i = 1.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(p.size()) if p is Array else J.length_(p)))):
			break
		var j = roadIx(J.gi(p, (J.n(i) - 1.0)), J.gi(p, i))
		if (J.ge(j, 0.0) and not J.mc_includes((M.get("rw") if M is Dictionary else J.g(M, "rw")), j)):
			J.mc_push((M.get("rw") if M is Dictionary else J.g(M, "rw")), j)
			pass
		pass
	var _f2 = func(a = null, b = null):
		return (J.n(a) - J.n(b))
	J.mc_sort((M.get("rw") if M is Dictionary else J.g(M, "rw")), _f2)
	if M is Dictionary: M["st"] = J.add(((M.get("st") if M is Dictionary else J.g(M, "st")) if J.t((M.get("st") if M is Dictionary else J.g(M, "st"))) else 0.0), d)
	else: J.sk(M, "st", J.add(((M.get("st") if M is Dictionary else J.g(M, "st")) if J.t((M.get("st") if M is Dictionary else J.g(M, "st"))) else 0.0), d))
	if M is Dictionary: M["steps"] = J.add(((M.get("steps") if M is Dictionary else J.g(M, "steps")) if J.t((M.get("steps") if M is Dictionary else J.g(M, "steps"))) else 0.0), d)
	else: J.sk(M, "steps", J.add(((M.get("steps") if M is Dictionary else J.g(M, "steps")) if J.t((M.get("steps") if M is Dictionary else J.g(M, "steps"))) else 0.0), d))
	while J.ge((M.get("st") if M is Dictionary else J.g(M, "st")), mapStep()):
		var _o3 = M
		var _t4 = (J.n((_o3.get("st") if _o3 is Dictionary else J.g(_o3, "st"))) - J.n(mapStep()))
		if _o3 is Dictionary: _o3["st"] = _t4
		else: J.sk(_o3, "st", _t4)
		var _o5 = L_GameData.S
		var _t6 = J.n((_o5.get("watches") if _o5 is Dictionary else J.g(_o5, "watches")))
		if _o5 is Dictionary: _o5["watches"] = _t6 + -1.0
		else: J.sk(_o5, "watches", _t6 + -1.0)
		L_GamePlayer.tally("mapW")
		pass
	if M is Dictionary: M["pos"] = id
	else: J.sk(M, "pos", id)
	L_GamePlayer.tally("mapSteps", d)
	if (J.gt(d, 0.0) and J.t(L_GameWx.wxIs("snow"))):
		L_GamePantheon.deedAt("map", "snow")
		pass
	L_GameSpokes.nemMeet(p)
	L_GameRoads.encRoll(d, p)
	return true

static func mapDawn():
	if not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))):
		return null
		pass
	var M = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
	var keep = L_GameVillages.vilSalt(M)
	var lost = (J.length_(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else [])) - (float(keep.size()) if keep is Array else J.length_(keep)))
	if M is Dictionary: M["pos"] = "T"
	else: J.sk(M, "pos", "T")
	if M is Dictionary: M["st"] = 0.0
	else: J.sk(M, "st", 0.0)
	if M is Dictionary: M["bodies"] = keep
	else: J.sk(M, "bodies", keep)
	J.del(M, "enc")
	if (lost is Array or lost is Dictionary or (lost and lost == lost)):
		L_GamePlayer.notify((((J.s(lost) + " dug bod") + ("ies" if J.gt(lost, 1.0) else "y")) + " crumbled back into the earth at dawn."), "info")
		pass

static func siteState(id = null):
	var M = mapSt()
	if M is Dictionary: M["sites"] = ((M.get("sites") if M is Dictionary else J.g(M, "sites")) if J.t((M.get("sites") if M is Dictionary else J.g(M, "sites"))) else {})
	else: J.sk(M, "sites", ((M.get("sites") if M is Dictionary else J.g(M, "sites")) if J.t((M.get("sites") if M is Dictionary else J.g(M, "sites"))) else {}))
	var _t1 = (J.gi((M.get("sites") if M is Dictionary else J.g(M, "sites")), id) if J.t(J.gi((M.get("sites") if M is Dictionary else J.g(M, "sites")), id)) else {})
	J.si((M.get("sites") if M is Dictionary else J.g(M, "sites")), id, _t1)
	return _t1

static func siteUnfresh(id = null):
	var M = mapSt()
	var st = siteState(id)
	J.del(st, "fresh")
	J.del(st, "b")
	if not J.t(J.length_(J.call_static("Object", "keys", [st]))):
		J.del((M.get("sites") if M is Dictionary else J.g(M, "sites")), id)
		pass

static func siteRest(id = null):
	var _t1 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var _t2 = (J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id), "rest") if J.t((J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return J.m_max_v([0.0, (J.n((_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0)) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))])

static func siteReady(id = null):
	var n = J.gi(VALLEY_NODES, id)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return false
		pass
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "ford") and J.t(L_GameWx.wxFord())):
		return false
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave"):
		return J.eq(siteRest(id), 0.0)
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "field"):
		return (not not (((J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"))) and J.t(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id))) and J.t(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id), "fresh"))))
		pass
	return (J.eq(siteRest(id), 0.0) if J.t(J.gi(L_GameRoads.SITE_REST, (n.get("k") if n is Dictionary else J.g(n, "k")))) else false)

static func nearGate(id = null):
	var best = 0.0
	var bd = INF
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.GATE_N)):
			break
		var d = mapDist(id, gateNode(i))
		if (J.lt(d, bd) or (J.eq(d, bd) and J.gt(i, best))):
			bd = d
			best = i
			pass
		pass
	return J.m_min_v([best, J.m_max_v([0.0, L_GamePhasesTown.topGate()])])

static func siteLvl(g = null):
	return J.m_max_v([1.0, J.m_min_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GameData.tierRec(g, 0.0)])])

static func siteBodies(id = null):
	var n = J.gi(VALLEY_NODES, id)
	var out = []
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave"):
		var g = nearGate(id)
		var N = (J.n(J.add((MAP_GY_N[0] if MAP_GY_N is Array and MAP_GY_N.size() > 0 else J.gi(MAP_GY_N, 0.0)), J.m_floor((J.m_random() * ((J.n((MAP_GY_N[1] if MAP_GY_N is Array and MAP_GY_N.size() > 1 else J.gi(MAP_GY_N, 1.0))) - J.n((MAP_GY_N[0] if MAP_GY_N is Array and MAP_GY_N.size() > 0 else J.gi(MAP_GY_N, 0.0)))) + 1.0))))) * J.n(L_GameVillages.vilGyK(id)))
		var i = 0.0
		var _first1 = true
		while true:
			if not _first1:
				i = J.n(i) + 1.0
				pass
			_first1 = false
			if not (J.lt(i, N)):
				break
			var m = L_GameData.pick(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"))
			J.mc_push(out, {"name": (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), "base": (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), "role": (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "rankI": g, "lvl": siteLvl(g), "hf": ((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)) if J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))) else 1.0), "af": ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else 1.0), "boss": false, "elite": false, "old": 1.0})
			pass
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "field"):
		var own = L_GameSpokes.spkFieldBodies(id)
		if (own is Array or own is Dictionary or (own and own == own)):
			return own
			pass
		var g_1 = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
		var N_1 = J.add((MAP_BF_N[0] if MAP_BF_N is Array and MAP_BF_N.size() > 0 else J.gi(MAP_BF_N, 0.0)), J.m_floor((J.m_random() * ((J.n((MAP_BF_N[1] if MAP_BF_N is Array and MAP_BF_N.size() > 1 else J.gi(MAP_BF_N, 1.0))) - J.n((MAP_BF_N[0] if MAP_BF_N is Array and MAP_BF_N.size() > 0 else J.gi(MAP_BF_N, 0.0)))) + 1.0))))
		var roles = ["vanguard", "striker", "mender", "vanguard", "striker"]
		var i_1 = 0.0
		var _first2 = true
		while true:
			if not _first2:
				i_1 = J.n(i_1) + 1.0
				pass
			_first2 = false
			if not (J.lt(i_1, N_1)):
				break
			var r = J.gi(roles, J.mod(i_1, (float(roles.size()) if roles is Array else J.length_(roles))))
			var f = J.gi(L_GamePhasesTown.SIEGE_FOES, r)
			J.mc_push(out, {"name": (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "base": (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "role": r, "rankI": g_1, "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": (f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0)), "af": (f[2] if f is Array and f.size() > 2 else J.gi(f, 2.0)), "boss": false, "elite": false, "fresh": 1.0})
			pass
		pass
	return out

static func siteVisit(id = null):
	var n = J.gi(VALLEY_NODES, id)
	if ((((not (n is Array or n is Dictionary or (n and n == n)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.mc_includes(["grave", "field"], (n.get("k") if n is Dictionary else J.g(n, "k")))) or not J.t(siteReady(id))) or not J.t(mapGo(id, 1.0))):
		return null
		pass
	var M = mapSt()
	var b = siteBodies(id)
	var st = siteState(id)
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave"):
		if st is Dictionary: st["rest"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), MAP_GY_REST)
		else: J.sk(st, "rest", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), MAP_GY_REST))
		pass
	else:
		siteUnfresh(id)
		pass
	var _f1 = func(c = null):
		return {"c": c, "s": id}
	if M is Dictionary: M["bodies"] = J.mc_slice(J.mc_concat(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else []), J.mc_map(b, _f1)), (-J.n(MAP_BODIES)))
	else: J.sk(M, "bodies", J.mc_slice(J.mc_concat(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else []), J.mc_map(b, _f1)), (-J.n(MAP_BODIES))))
	if M is Dictionary: M["dug"] = J.add(((M.get("dug") if M is Dictionary else J.g(M, "dug")) if J.t((M.get("dug") if M is Dictionary else J.g(M, "dug"))) else 0.0), (float(b.size()) if b is Array else J.length_(b)))
	else: J.sk(M, "dug", J.add(((M.get("dug") if M is Dictionary else J.g(M, "dug")) if J.t((M.get("dug") if M is Dictionary else J.g(M, "dug"))) else 0.0), (float(b.size()) if b is Array else J.length_(b))))
	L_GamePlayer.tally(("mapDug" if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave") else "mapField"), (float(b.size()) if b is Array else J.length_(b)))
	L_GamePlayer.tally("mapSites")
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave"):
		L_GamePantheon.deedAt("map", "dig")
		pass
	L_GamePlayer.notify(((((((("You dig at " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + ": ") if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave") else (("You walk " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + ": ")) + J.s((float(b.size()) if b is Array else J.length_(b)))) + " bod") + ("ies" if ((float(b.size()) if b is Array else J.length_(b)) > 1.0) else "y")) + " to raise before dawn."), "ok")
	return b

static func siteRaise(i = null):
	var M = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
	var x = (J.gi(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else []), i) if (M is Array or M is Dictionary or (M and M == M)) else M)
	if (not (x is Array or x is Dictionary or (x and x == x)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return null
		pass
	var c = J.call_static("Object", "assign", [{"id": ("map" + J.s(i)), "tried": false}, (x.get("c") if x is Dictionary else J.g(x, "c"))])
	var run0 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var mode0 = (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))
	var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
	var res = null
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"corpses": [c], "events": [], "raised": 0.0, "di": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "enemies": [], "log": []}
	else: J.sk(L_GameData.S, "run", {"corpses": [c], "events": [], "raised": 0.0, "di": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "enemies": [], "log": []})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	L_GameStory.ST_FROM = (x.get("s") if x is Dictionary else J.g(x, "s"))
	var _xs1 = J.exc_save()
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", J.m_max_v([mana, L_GameRuns.raiseCost(c)]))
	pass
	if J.exc == null:
		L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")), false, true)
		pass
		if J.exc == null:
			if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
				var _t2 = J.g((J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0) if J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0)) else {}), "m")
				res = {"ok": J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "raised"), "m": (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null), "minion": (c.get("minion") if c is Dictionary else J.g(c, "minion"))}
				pass
			pass
	L_GameStory.ST_FROM = null
	if L_GameData.S is Dictionary: L_GameData.S["run"] = run0
	else: J.sk(L_GameData.S, "run", run0)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = mode0
	else: J.sk(L_GameData.S, "mode", mode0)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", mana)
	J.exc_restore(_xs1)
	if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
		J.mc_splice((M.get("bodies") if M is Dictionary else J.g(M, "bodies")), i, 1.0)
		if ((res is Array or res is Dictionary or (res and res == res)) and J.t((res.get("ok") if res is Dictionary else J.g(res, "ok")))):
			L_GamePlayer.tally("mapRaised")
			L_GameVillages.vilGrave((x.get("s") if x is Dictionary else J.g(x, "s")))
			pass
		pass
	return res

static func mapRaise(c = null):
	return ((-J.n(MAP_OLD)) if ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("old") if c is Dictionary else J.g(c, "old")))) else (MAP_FRESH if ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("fresh") if c is Dictionary else J.g(c, "fresh")))) else 0.0))

static func mapSiege():
	for id in J.iter(MAP_IDS):
		if J.eq(J.g(J.gi(VALLEY_NODES, id), "k"), "field"):
			var st = siteState(id)
			if st is Dictionary: st["fresh"] = 1.0
			else: J.sk(st, "fresh", 1.0)
			J.del(st, "b")
			pass
		pass

static func mapFix(g = null):
	if not J.has_key(g, "map"):
		return null
		pass
	var q = ((g.get("map") if g is Dictionary else J.g(g, "map")) if (J.t((g.get("map") if g is Dictionary else J.g(g, "map"))) and J.eq(J.typeof_((g.get("map") if g is Dictionary else J.g(g, "map"))), "object")) else {})
	var o = {"pos": ((q.get("pos") if q is Dictionary else J.g(q, "pos")) if J.t(J.gi(VALLEY_NODES, (q.get("pos") if q is Dictionary else J.g(q, "pos")))) else "T"), "st": L_GameData.clamp_(J.m_floor((J.n((q.get("st") if q is Dictionary else J.g(q, "st"))) if J.t(J.n((q.get("st") if q is Dictionary else J.g(q, "st")))) else 0.0)), 0.0, J.add(MAP_STEP, 3.0)), "seen": {}, "sites": {}, "steps": J.m_max_v([0.0, J.m_floor((J.n((q.get("steps") if q is Dictionary else J.g(q, "steps"))) if J.t(J.n((q.get("steps") if q is Dictionary else J.g(q, "steps")))) else 0.0))]), "dug": J.m_max_v([0.0, J.m_floor((J.n((q.get("dug") if q is Dictionary else J.g(q, "dug"))) if J.t(J.n((q.get("dug") if q is Dictionary else J.g(q, "dug")))) else 0.0))]), "bodies": []}
	if (J.t((q.get("seen") if q is Dictionary else J.g(q, "seen"))) and J.eq(J.typeof_((q.get("seen") if q is Dictionary else J.g(q, "seen"))), "object")):
		for id in J.keys((q.get("seen") if q is Dictionary else J.g(q, "seen"))):
			if (J.t(J.gi(VALLEY_NODES, id)) and J.t(J.gi((q.get("seen") if q is Dictionary else J.g(q, "seen")), id))):
				J.si((o.get("seen") if o is Dictionary else J.g(o, "seen")), id, true)
				pass
			pass
		pass
	if (J.t((q.get("sites") if q is Dictionary else J.g(q, "sites"))) and J.eq(J.typeof_((q.get("sites") if q is Dictionary else J.g(q, "sites"))), "object")):
		for id_1 in J.keys((q.get("sites") if q is Dictionary else J.g(q, "sites"))):
			var s = J.gi((q.get("sites") if q is Dictionary else J.g(q, "sites")), id_1)
			if ((not J.t(J.gi(VALLEY_NODES, id_1)) or not (s is Array or s is Dictionary or (s and s == s))) or (not J.eq(J.typeof_(s), "object"))):
				continue
				pass
			var t = {}
			if (J.is_finite_((s.get("rest") if s is Dictionary else J.g(s, "rest"))) and J.gt((s.get("rest") if s is Dictionary else J.g(s, "rest")), 0.0)):
				if t is Dictionary: t["rest"] = J.m_floor((s.get("rest") if s is Dictionary else J.g(s, "rest")))
				else: J.sk(t, "rest", J.m_floor((s.get("rest") if s is Dictionary else J.g(s, "rest"))))
				pass
			if J.t((s.get("fresh") if s is Dictionary else J.g(s, "fresh"))):
				if t is Dictionary: t["fresh"] = 1.0
				else: J.sk(t, "fresh", 1.0)
				pass
			L_GameSpokes.spkSiteFix(s, t)
			if J.t(J.length_(J.call_static("Object", "keys", [t]))):
				J.si((o.get("sites") if o is Dictionary else J.g(o, "sites")), id_1, t)
				pass
			pass
		pass
	if J.call_static("Array", "isArray", [(q.get("bodies") if q is Dictionary else J.g(q, "bodies"))]):
		var _f1 = func(x = null):
			var _t2 = (J.eq(J.typeof_(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "base")), "string") if J.t(((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x)) else ((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x))
			return (J.gi(VALLEY_NODES, (x.get("s") if x is Dictionary else J.g(x, "s"))) if J.t((J.eq(J.typeof_(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "name")), "string") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq(J.typeof_(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "name")), "string") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		var _f3 = func(x_1 = null):
			var c = {}
			for k in J.iter(["name", "base", "role", "rankI", "lvl", "hf", "af", "boss", "elite", "old", "fresh", "cd"]):
				if ((k is String and k == "boss") or (k is String and k == "elite")):
					J.si(c, k, false)
					pass
				else:
					if (J.gi((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), k) != null):
						J.si(c, k, J.gi((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), k))
						pass
				pass
			if c is Dictionary: c["name"] = L_GamePhasesTown.cleanText((c.get("name") if c is Dictionary else J.g(c, "name")))
			else: J.sk(c, "name", L_GamePhasesTown.cleanText((c.get("name") if c is Dictionary else J.g(c, "name"))))
			if c is Dictionary: c["base"] = L_GamePhasesTown.cleanText((c.get("base") if c is Dictionary else J.g(c, "base")))
			else: J.sk(c, "base", L_GamePhasesTown.cleanText((c.get("base") if c is Dictionary else J.g(c, "base"))))
			if c is Dictionary: c["lvl"] = L_GameData.clamp_(J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), 1.0, 999.0)
			else: J.sk(c, "lvl", L_GameData.clamp_(J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), 1.0, 999.0))
			if c is Dictionary: c["rankI"] = L_GameData.clamp_(J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), 0.0, ((float(L_GameData.RANKS.size()) if L_GameData.RANKS is Array else J.length_(L_GameData.RANKS)) - 1.0))
			else: J.sk(c, "rankI", L_GameData.clamp_(J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), 0.0, ((float(L_GameData.RANKS.size()) if L_GameData.RANKS is Array else J.length_(L_GameData.RANKS)) - 1.0)))
			if c is Dictionary: c["hf"] = (J.n((c.get("hf") if c is Dictionary else J.g(c, "hf"))) if (J.is_finite_((c.get("hf") if c is Dictionary else J.g(c, "hf"))) and J.gt((c.get("hf") if c is Dictionary else J.g(c, "hf")), 0.0)) else 1.0)
			else: J.sk(c, "hf", (J.n((c.get("hf") if c is Dictionary else J.g(c, "hf"))) if (J.is_finite_((c.get("hf") if c is Dictionary else J.g(c, "hf"))) and J.gt((c.get("hf") if c is Dictionary else J.g(c, "hf")), 0.0)) else 1.0))
			if c is Dictionary: c["af"] = (J.n((c.get("af") if c is Dictionary else J.g(c, "af"))) if (J.is_finite_((c.get("af") if c is Dictionary else J.g(c, "af"))) and J.gt((c.get("af") if c is Dictionary else J.g(c, "af")), 0.0)) else 1.0)
			else: J.sk(c, "af", (J.n((c.get("af") if c is Dictionary else J.g(c, "af"))) if (J.is_finite_((c.get("af") if c is Dictionary else J.g(c, "af"))) and J.gt((c.get("af") if c is Dictionary else J.g(c, "af")), 0.0)) else 1.0))
			if not J.mc_includes(["vanguard", "striker", "mender", "reaper", "hexer"], (c.get("role") if c is Dictionary else J.g(c, "role"))):
				if c is Dictionary: c["role"] = "striker"
				else: J.sk(c, "role", "striker")
				pass
			if (((c.get("cd") if c is Dictionary else J.g(c, "cd")) != null) and not J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))))):
				J.del(c, "cd")
				pass
			return {"c": c, "s": (x_1.get("s") if x_1 is Dictionary else J.g(x_1, "s"))}
		if o is Dictionary: o["bodies"] = J.mc_map(J.mc_slice(J.mc_filter((q.get("bodies") if q is Dictionary else J.g(q, "bodies")), _f1), 0.0, MAP_BODIES), _f3)
		else: J.sk(o, "bodies", J.mc_map(J.mc_slice(J.mc_filter((q.get("bodies") if q is Dictionary else J.g(q, "bodies")), _f1), 0.0, MAP_BODIES), _f3))
		pass
	L_GameRoads.roadsFix(q, o)
	if g is Dictionary: g["map"] = o
	else: J.sk(g, "map", o)

