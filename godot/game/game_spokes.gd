# Translated from src/game-spokes.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameSpokes
extends RefCounted

static var SPOKES_ON = null
static var SPK_KINDS = null
static var SPK_VIL = null
static var SPK_VIL_WK = null
static var SPK_SLAIN = null
static var SPK_ARCH_GAP = null
static var SPK_VB_AT = null
static var SPK_VB_GAP = null
static var SPK_VB_ST = null
static var SPK_FLOOR = null
static var SPK_FLOOR_LOY = null
static var SPK_POST_K = null
static var SPK_EXP_K = null
static var SPK_EXP_MAX = null
static var SPK_PIT_TOK = null
static var SPK_PIT_LOY = null
static var SPK_FROM = null
static var SPK_SRC = null
static var SPK_VB = null
static var SPK_VIL_PIT = null
static var SPK_PIT_HOSTILE = null
static var SPK_PIT_SHAME = null
static var SPK_PIT_NEM_MAX = null
static var SPK_PIT_NEM_TOK = null
static var SPK_PIT_NEM_W = null
static var SPK_PIT_NEM_DAY = null
static var SPK_CRYPT_PIT = null
static var SPK_TOUR_DREAD = null
static var SPK_HUNT = null
static var SPK_AVENGE_LOY = null
static var spkUse = L_GameSpokes.spkUse__f

static func _top():
	SPOKES_ON = true
	SPK_KINDS = ["meet", "arch", "vband", "bf", "tpl", "pitnem", "apnem"]
	SPK_VIL = 1.0
	SPK_VIL_WK = 7.0
	SPK_SLAIN = 10.0
	SPK_ARCH_GAP = 28.0
	SPK_VB_AT = (-30.0)
	SPK_VB_GAP = 14.0
	SPK_VB_ST = 5.0
	SPK_FLOOR = (-30.0)
	SPK_FLOOR_LOY = 50.0
	SPK_POST_K = 0.05
	SPK_EXP_K = 0.1
	SPK_EXP_MAX = 0.3
	SPK_PIT_TOK = 0.5
	SPK_PIT_LOY = 2.0
	SPK_FROM = {"0": "aldric", "1": "grey", "4": "mill"}
	SPK_SRC = {"robbers": "cr", "hunters": "cr", "thieves": "cr", "templars": "sh0", "delvers": "mn"}
	SPK_VB = J.data("game_spokes", "SPK_VB")
	if L_GameCrypt.CR_BAND is Dictionary: L_GameCrypt.CR_BAND["village"] = {"name": "Villagers", "pow": 0.85, "who": J.g((SPK_VB.get("mill") if SPK_VB is Dictionary else J.g(SPK_VB, "mill")), "who")}
	else: J.sk(L_GameCrypt.CR_BAND, "village", {"name": "Villagers", "pow": 0.85, "who": J.g((SPK_VB.get("mill") if SPK_VB is Dictionary else J.g(SPK_VB, "mill")), "who")})
	SPK_VIL_PIT = 30.0
	SPK_PIT_HOSTILE = 1.2
	SPK_PIT_SHAME = 3.0
	SPK_PIT_NEM_MAX = 2.0
	SPK_PIT_NEM_TOK = 2.0
	SPK_PIT_NEM_W = 3.0
	SPK_PIT_NEM_DAY = 3.0
	SPK_CRYPT_PIT = 0.1
	SPK_TOUR_DREAD = 5.0
	SPK_HUNT = 0.9
	SPK_AVENGE_LOY = 10.0
	var _f1 = func():
		var _t2 = (spkOn() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t3 = (L_GameMap.MAP_ON if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.mc_some(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), J.fv(nemOut)) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "spokes", "t": "The valley's people", "m": "Nemeses do not stay in their gates now. Each week one walks a road toward the town: meet it on the road, or let it reach the town's edge and join the next siege. A village that fears you sends its own people to rob your crypt, and an apprentice born there can speak for you.", "when": _f1})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["spokes"] = ["sys", "valleypeople"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "spokes", ["sys", "valleypeople"])

static func spkOn():
	return ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (SPOKES_ON is Array or SPOKES_ON is Dictionary or (SPOKES_ON and SPOKES_ON == SPOKES_ON)) else SPOKES_ON)

static func spkWeek():
	return J.m_floor(J.div(J.m_max_v([0.0, (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)]), 7.0))

static func spkFree(k = null):
	var _t1 = spkOn()
	return ((not (J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) and J.eq(J.gi((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")), k), spkWeek()))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func spkUse__f(k = null):
	if L_GameData.S is Dictionary: L_GameData.S["spk"] = ((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")) if J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) else {})
	else: J.sk(L_GameData.S, "spk", ((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")) if J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) else {}))
	J.si((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")), k, spkWeek())

static func spkNote(m = null, c = null):
	var d = (L_GameBoard.DAWN if ((not J.eq(J.typeof_(L_GameBoard.DAWN), "undefined")) and (L_GameBoard.DAWN is Array or L_GameBoard.DAWN is Dictionary or (L_GameBoard.DAWN and L_GameBoard.DAWN == L_GameBoard.DAWN))) else null)
	var k = ((d.get("sys") if d is Dictionary else J.g(d, "sys")) if (d is Array or d is Dictionary or (d and d == d)) else null)
	if (d is Array or d is Dictionary or (d and d == d)):
		if d is Dictionary: d["sys"] = "valley"
		else: J.sk(d, "sys", "valley")
		pass
	L_GamePlayer.notify(m, (c if (c is Array or c is Dictionary or (c and c == c)) else "info"))
	if (d is Array or d is Dictionary or (d and d == d)):
		if d is Dictionary: d["sys"] = k
		else: J.sk(d, "sys", k)
		pass
	L_GamePlayer.tally("spkEvents")

static func nemHome(n = null):
	return L_GameMap.gateNode((n.get("g") if n is Dictionary else J.g(n, "g")))

static func nemNode(n = null):
	return ((n.get("node") if n is Dictionary else J.g(n, "node")) if ((n is Array or n is Dictionary or (n and n == n)) and J.t(J.gi(L_GameMap.VALLEY_NODES, (n.get("node") if n is Dictionary else J.g(n, "node"))))) else nemHome(n))

static func nemOut(n = null):
	var _t1 = spkOn()
	var _t2 = (L_GameMap.MAP_ON if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not not (n is Array or n is Dictionary or (n and n == n))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return ((not J.eq(nemNode(n), nemHome(n))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func nemEdge(n = null):
	var _f1 = func(_p0 = null):
		var v = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return (v is String and v == "T")
	var _t2 = nemOut(n)
	return (J.mc_some(J.gi(L_GameMap.VALLEY_ADJ, nemNode(n)), _f1) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func nemVilOf(n = null):
	var id = nemNode(n)
	var _f1 = func(v = null):
		var _f2 = func(_p0 = null):
			var x = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			return J.eq(x, J.g(J.gi(L_GameVillages.VILLAGES, v), "node"))
		return J.mc_some(J.gi(L_GameMap.VALLEY_ADJ, id), _f2)
	return J.mc_filter(L_GameVillages.VIL_IDS, _f1)

static func nemWalk():
	if ((not J.t(spkOn()) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))) or J.t(L_GameWx.wxK("nem", "stay"))):
		return null
		pass
	var steps = (2.0 if (J.t(L_GameWx.wxK("nem", "walk2")) and J.le(L_GameWx.seasonDay(), 7.0)) else 1.0)
	var st = 0.0
	var _first1 = true
	while true:
		if not _first1:
			st = J.n(st) + 1.0
			pass
		_first1 = false
		if not (J.lt(st, steps)):
			break
		for n in J.iter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])):
			var at = nemNode(n)
			var d = L_GameMap.mapDist(at, "T")
			var _f2 = func(_p0 = null):
				var v = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				return v
			var _f3 = func(v_1 = null):
				return (J.lt(L_GameMap.mapDist(v_1, "T"), d) if J.t((not (v_1 is String and v_1 == "T"))) else (not (v_1 is String and v_1 == "T")))
			var _f4 = func(a = null, b = null):
				var _t5 = (J.n(L_GameMap.mapDist(a, "T")) - J.n(L_GameMap.mapDist(b, "T")))
				return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else ((-1.0) if J.lt(a, b) else 1.0))
			var L_ = J.mc_sort(J.mc_filter(J.mc_map(J.gi(L_GameMap.VALLEY_ADJ, at), _f2), _f3), _f4)
			if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
				continue
				pass
			if n is Dictionary: n["node"] = (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))
			else: J.sk(n, "node", (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))
			J.del(n, "lr")
			L_GamePlayer.tally("nemSteps")
			spkNote(((((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " walks out of the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " toward the town. It stands at ") + J.s(L_GameMap.nodeName((n.get("node") if n is Dictionary else J.g(n, "node"))))) + " now") + (", at the town's edge: it will join the next siege." if J.t(nemEdge(n)) else ".")), "bad")
			pass
		pass

static func nemMeet(path = null):
	var M = L_GameMap.mapSt()
	if ((not J.t(spkFree("meet")) or J.t((M.get("enc") if M is Dictionary else J.g(M, "enc")))) or not J.call_static("Array", "isArray", [path])):
		return false
		pass
	for id in J.iter(path):
		var _f1 = func(x = null):
			var _t2 = nemOut(x)
			return (J.eq(nemNode(x), id) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var n = J.mc_find(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
		if not (n is Array or n is Dictionary or (n and n == n)):
			continue
			pass
		if M is Dictionary: M["enc"] = {"k": "nem", "s": id, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (n.get("id") if n is Dictionary else J.g(n, "id"))}
		else: J.sk(M, "enc", {"k": "nem", "s": id, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (n.get("id") if n is Dictionary else J.g(n, "id"))})
		J.fcall(spkUse, ["meet"])
		L_GamePlayer.tally("nemMet")
		spkNote((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " bars the road at ") + J.s(L_GameMap.nodeName(id))) + ". It waits on the Valley map until dawn."), "bad")
		return true
		pass
	return false

static func nemEncN(E_ = null):
	return (L_GameNemesis.nemById((E_.get("id") if E_ is Dictionary else J.g(E_, "id"))) if ((E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) and J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "nem")) else null)

static func nemRoad(list = null, r = null):
	var n = L_GameNemesis.nemById((r.get("svN") if r is Dictionary else J.g(r, "svN")))
	if not (n is Array or n is Dictionary or (n and n == n)):
		return false
		pass
	var g = (n.get("g") if n is Dictionary else J.g(n, "g"))
	var M = J.g(J.gi(L_GameData.DUNGEONS, g), "mobs")
	var lv = J.add(J.g(J.gi(L_GameData.RK, g), "lv"), 2.0)
	J.mc_push(list, L_GameNemesis.nemFoe(n, g, lv))
	spkChUse(n)
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 2.0)):
			break
		var a = J.gi(M, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (n.get("id") if n is Dictionary else J.g(n, "id")), i, 1505.0), (float(M.size()) if M is Array else J.length_(M))))
		J.mc_push(list, L_GameRoads.svFoe((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)), (a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0)), (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)), (a[3] if a is Array and a.size() > 3 else J.gi(a, 3.0)), g, (J.n(lv) - 1.0)))
		pass
	return true

static func nemLair(r = null):
	if (not J.t(spkOn()) or not J.t(L_GameNemesis.nemOn(r))):
		return null
		pass
	var _f1 = func(x = null):
		var _t2 = (nemOut(x) if J.t(J.eq((x.get("g") if x is Dictionary else J.g(x, "g")), (r.get("di") if r is Dictionary else J.g(r, "di")))) else J.eq((x.get("g") if x is Dictionary else J.g(x, "g")), (r.get("di") if r is Dictionary else J.g(r, "di"))))
		return ((not J.t((x.get("lr") if x is Dictionary else J.g(x, "lr")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var n = J.mc_find(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	if n is Dictionary: n["lr"] = 1.0
	else: J.sk(n, "lr", 1.0)
	var row = L_GameData.pickRow(L_GameData.tableFor((r.get("di") if r is Dictionary else J.g(r, "di")), ("striker" if J.eq((n.get("role") if n is Dictionary else J.g(n, "role")), "hexer") else (n.get("role") if n is Dictionary else J.g(n, "role"))), false, false))
	var it = (L_GameRuns.addItem(row) if (row is Array or row is Dictionary or (row and row == row)) else row)
	if (it is Array or it is Dictionary or (it and it == it)):
		var _t3 = ((r.get("spoils") if r is Dictionary else J.g(r, "spoils")) if J.t((r.get("spoils") if r is Dictionary else J.g(r, "spoils"))) else [])
		if r is Dictionary: r["spoils"] = _t3
		else: J.sk(r, "spoils", _t3)
		J.mc_push(_t3, (it.get("u") if it is Dictionary else J.g(it, "u")))
		if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
		else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		L_GamePlayer.tally("nemLairs")
		J.fcall(L_GameRuns.log_, [(((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " is out on the roads. Its lair lies open: you take a piece of ") + ((J.s(J.g(J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0), "n")) + "'s") if J.t(J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0)) else "its victims'")) + " gear."), "ok"])
		pass

static func nemSiegeJoin(r = null):
	if not J.t(spkOn()):
		return null
		pass
	var _f1 = func(a = null, b = null):
		return (J.n(L_GameNemesis.nemUp(b)) - J.n(L_GameNemesis.nemUp(a)))
	var n = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), J.fv(nemEdge)), _f1), 0.0)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	if r is Dictionary: r["nemSg"] = (n.get("id") if n is Dictionary else J.g(n, "id"))
	else: J.sk(r, "nemSg", (n.get("id") if n is Dictionary else J.g(n, "id")))
	if n is Dictionary: n["sg"] = 1.0
	else: J.sk(n, "sg", 1.0)
	L_GamePlayer.tally("nemSieges")
	J.fcall(L_GameRuns.log_, [(J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " has come down the road with the living. It waits for the last wave."), "bad"])

static func spkSiegeWave(list = null, r = null, lvl = null, di = null):
	if not J.t(spkOn()):
		return null
		pass
	var g = L_GamePhasesTown.sg()
	var _t1 = J.gi(L_GameSiege2.STIER_K, (J.n(((r.get("tier") if r is Dictionary else J.g(r, "tier")) if J.t((r.get("tier") if r is Dictionary else J.g(r, "tier"))) else 1.0)) - 1.0))
	var K = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 1.0)
	if (J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) and (J.eq((g.get("cr") if g is Dictionary else J.g(g, "cr")), 1.0) or J.eq((g.get("cr") if g is Dictionary else J.g(g, "cr")), (-1.0)))):
		if r is Dictionary: r["cr"] = (g.get("cr") if g is Dictionary else J.g(g, "cr"))
		else: J.sk(r, "cr", (g.get("cr") if g is Dictionary else J.g(g, "cr")))
		J.del(g, "cr")
		if J.gt((r.get("cr") if r is Dictionary else J.g(r, "cr")), 0.0):
			var e = L_GameSiege2.siegeFoe2("vanguard", lvl, di, ((r.get("tier") if r is Dictionary else J.g(r, "tier")) if J.t((r.get("tier") if r is Dictionary else J.g(r, "tier"))) else 1.0))
			var _t2 = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(K)))])
			if e is Dictionary: e["hp"] = _t2
			else: J.sk(e, "hp", _t2)
			if e is Dictionary: e["maxHp"] = _t2
			else: J.sk(e, "maxHp", _t2)
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(K)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(K)))]))
			J.mc_push(list, e)
			J.fcall(L_GameRuns.log_, ["The templars who fled your crypt bring a friend to the walls.", "bad"])
			pass
		else:
			if ((float(list.size()) if list is Array else J.length_(list)) > 1.0):
				var _f3 = func(e_1 = null):
					return (not J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))))
				var j = J.mc_lastIndexOf(J.mc_map(list, _f3), true)
				if J.ge(j, 0.0):
					J.mc_splice(list, j, 1.0)
					J.fcall(L_GameRuns.log_, ["The templars who should have led this wave lie dead in your crypt.", "ok"])
					pass
				pass
		pass
	if (J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)) and J.t((r.get("nemSg") if r is Dictionary else J.g(r, "nemSg")))):
		var n = L_GameNemesis.nemById((r.get("nemSg") if r is Dictionary else J.g(r, "nemSg")))
		if (n is Array or n is Dictionary or (n and n == n)):
			var _f4 = func(m = null):
				return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (n.get("base") if n is Dictionary else J.g(n, "base")))
			var _t5 = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "mobs"), _f4)
			var row = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "mobs"), 0.0))
			var e_2 = L_GameNemesis.nemFoe(n, (n.get("g") if n is Dictionary else J.g(n, "g")), lvl)
			var s = L_GamePlayer.mobStats(di, (e_2.get("lvl") if e_2 is Dictionary else J.g(e_2, "lvl")), (row[2] if row is Array and row.size() > 2 else J.gi(row, 2.0)), (row[3] if row is Array and row.size() > 3 else J.gi(row, 3.0)), false, true)
			var _t6 = J.m_max_v([1.0, J.m_round(((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(L_GamePhasesTown.SIEGE_HP)) * J.n(K)))])
			if e_2 is Dictionary: e_2["hp"] = _t6
			else: J.sk(e_2, "hp", _t6)
			if e_2 is Dictionary: e_2["maxHp"] = _t6
			else: J.sk(e_2, "maxHp", _t6)
			if e_2 is Dictionary: e_2["atk"] = J.m_max_v([1.0, J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(L_GamePhasesTown.SIEGE_ATK)) * J.n(K)))])
			else: J.sk(e_2, "atk", J.m_max_v([1.0, J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(L_GamePhasesTown.SIEGE_ATK)) * J.n(K)))]))
			if e_2 is Dictionary: e_2["living"] = true
			else: J.sk(e_2, "living", true)
			J.mc_push(list, e_2)
			J.fcall(L_GameRuns.log_, [(J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " climbs the wall with the last of the living."), "bad"])
			pass
		pass

static func spkSiegeEnd():
	for n in J.iter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])):
		if J.t((n.get("sg") if n is Dictionary else J.g(n, "sg"))):
			J.del(n, "sg")
			if n is Dictionary: n["node"] = nemHome(n)
			else: J.sk(n, "node", nemHome(n))
			J.del(n, "lr")
			spkNote((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " goes back to the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " after the siege."), "info")
			pass
		pass

static func spkDawn():
	if (((not J.t(spkOn()) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return null
		pass
	var w = spkWeek()
	for n in J.iter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])):
		for v in J.iter(nemVilOf(n)):
			if J.t(L_GameVillages.vilGone(v)):
				continue
				pass
			if (not J.t((n.get("pw") if n is Dictionary else J.g(n, "pw"))) or (not J.eq(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "w"), w))):
				if n is Dictionary: n["pw"] = {"w": w, "n": 0.0}
				else: J.sk(n, "pw", {"w": w, "n": 0.0})
				pass
			if J.ge(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "n"), SPK_VIL_WK):
				continue
				pass
			var first = (not J.eq((n.get("pv") if n is Dictionary else J.g(n, "pv")), v))
			var _o1 = (n.get("pw") if n is Dictionary else J.g(n, "pw"))
			var _t2 = J.add((_o1.get("n") if _o1 is Dictionary else J.g(_o1, "n")), SPK_VIL)
			if _o1 is Dictionary: _o1["n"] = _t2
			else: J.sk(_o1, "n", _t2)
			if n is Dictionary: n["pv"] = v
			else: J.sk(n, "pv", v)
			L_GameVillages.stand(v, (-J.n(SPK_VIL)), (("you let " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " prey on them"))
			L_GamePlayer.tally("nemPrey")
			if (first is Array or first is Dictionary or (first and first == first)):
				spkNote((((((J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name")) + " says you let ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " prey on them: standing -") + J.s(SPK_VIL)) + " a day while it stands next to the village."), "bad")
				pass
			pass
		pass

static func spkSlain(n = null, where = J.NA, r = null):
	var where__u = J.is_na(where)
	if where__u: where = null
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t(spkOn())):
		L_GamePlayer.tally(("nemRoad" if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) else ("nemSiegeSlain" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else "nemGate")))
		pass
	if ((J.t(spkOn()) and J.t((n.get("ap") if n is Dictionary else J.g(n, "ap")))) and J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function")):
		var _f1 = func(x = null):
			return J.eq((x.get("n") if x is Dictionary else J.g(x, "n")), (n.get("ap") if n is Dictionary else J.g(n, "ap")))
		var ap = J.mc_find(L_GameAppr.apprL(), _f1)
		if (ap is Array or ap is Dictionary or (ap and ap == ap)):
			L_GameAppr.apprLoy(ap, SPK_AVENGE_LOY)
			spkNote((((((J.s((ap.get("n") if ap is Dictionary else J.g(ap, "n"))) + " thanks you: ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " hunted them (loyalty +") + J.s(SPK_AVENGE_LOY)) + ")."), "ok")
			pass
		pass
	if ((not J.t(spkOn()) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return null
		pass
	var _f2 = func(v = null):
		return (not J.t(L_GameVillages.vilGone(v)))
	var vs = J.mc_filter(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_concat(nemVilOf(n), ([(n.get("pv") if n is Dictionary else J.g(n, "pv"))] if (J.t((n.get("pv") if n is Dictionary else J.g(n, "pv"))) and J.t(J.gi(L_GameVillages.VILLAGES, (n.get("pv") if n is Dictionary else J.g(n, "pv"))))) else []))]))]), _f2)
	for v_1 in J.iter(vs):
		L_GameVillages.stand(v_1, SPK_SLAIN, (J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " is dead"))
		var _o3 = L_GameVillages.vil(v_1)
		var _t4 = 1.0
		if _o3 is Dictionary: _o3["dbl"] = _t4
		else: J.sk(_o3, "dbl", _t4)
		spkNote((((((J.s(J.g(J.gi(L_GameVillages.VILLAGES, v_1), "name")) + " hears that ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " is dead: standing +") + J.s(SPK_SLAIN)) + ", and its next favor pays double."), "ok")
		pass
	var at = (nemNode(n) if where__u else where)
	if (((at is Array or at is Dictionary or (at and at == at)) and (not J.eq(at, nemHome(n)))) and J.t(J.gi(L_GameMap.VALLEY_NODES, at))):
		for v_2 in J.iter((n.get("v") if n is Dictionary else J.g(n, "v"))):
			var _f5 = func(x_1 = null):
				return (J.eq((x_1.get("av") if x_1 is Dictionary else J.g(x_1, "av")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if J.t(J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v_2.get("n") if v_2 is Dictionary else J.g(v_2, "n")))) else J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v_2.get("n") if v_2 is Dictionary else J.g(v_2, "n"))))
			var h = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f5)
			if (h is Array or h is Dictionary or (h and h == h)):
				if h is Dictionary: h["avw"] = L_GameMap.nodeName(at)
				else: J.sk(h, "avw", L_GameMap.nodeName(at))
				pass
			pass
		pass

static func spkFavK(v = null):
	var x = (J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))
	if (not (x is Array or x is Dictionary or (x and x == x)) or not J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl")))):
		return 1.0
		pass
	J.del(x, "dbl")
	return 2.0

static func spkFloor(v = null, st0 = null, st = null):
	if (((not J.t(spkOn()) or J.ge(st, st0)) or J.ge(st, SPK_FLOOR)) or not J.t(spkSpeaker(v))):
		return st
		pass
	return J.m_max_v([st, J.m_min_v([st0, SPK_FLOOR])])

static func spkSpeaker(v = null):
	var _f1 = func(a = null):
		return (J.ge((a.get("loy") if a is Dictionary else J.g(a, "loy")), SPK_FLOOR_LOY) if J.t(J.eq(J.gi(SPK_FROM, (a.get("o") if a is Dictionary else J.g(a, "o"))), v)) else J.eq(J.gi(SPK_FROM, (a.get("o") if a is Dictionary else J.g(a, "o"))), v))
	var _t3 = null
	if (J.t(spkOn()) and J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function")):
		var _f4 = func(a_1 = null):
			return (J.eq(J.gi(SPK_FROM, (a_1.get("o") if a_1 is Dictionary else J.g(a_1, "o"))), v) and J.ge((a_1.get("loy") if a_1 is Dictionary else J.g(a_1, "loy")), SPK_FLOOR_LOY))
		var _t5 = J.mc_find(L_GameAppr.apprL(), _f4)
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)
	else:
		_t3 = null
	return _t3

static func spkVilBand():
	if (((not J.t(spkOn()) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) or not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))):
		return null
		pass
	var _f1 = func(v = null):
		var _t2 = (not J.t(L_GameVillages.vilGone(v)))
		var _t3 = (J.le(L_GameVillages.vilSt(v), SPK_VB_AT) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return ((not J.t(spkSpeaker(v))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(a = null, b = null):
		var _t5 = (J.n(L_GameVillages.vilSt(a)) - J.n(L_GameVillages.vilSt(b)))
		return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else ((-1.0) if J.lt(a, b) else 1.0))
	var L_ = J.mc_sort(J.mc_filter(L_GameVillages.VIL_IDS, _f1), _f4)
	return ((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)) if J.t((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))) else null)

static func spkVbOpen(day = null):
	var v = spkVilBand()
	return (v if (((v is Array or v is Dictionary or (v and v == v)) and J.t(spkFree("vband"))) and not ((J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) and J.is_finite_(J.g((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")), "vbd"))) and J.lt((J.n(day) - J.n(J.g((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")), "vbd"))), SPK_VB_GAP))) else null)

static func spkVbSet(v = null):
	var B = (L_GameCrypt.CR_BAND.get("village") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "village"))
	var V = (J.gi(SPK_VB, v) if J.t(J.gi(SPK_VB, v)) else (SPK_VB.get("mill") if SPK_VB is Dictionary else J.g(SPK_VB, "mill")))
	if B is Dictionary: B["who"] = (V.get("who") if V is Dictionary else J.g(V, "who"))
	else: J.sk(B, "who", (V.get("who") if V is Dictionary else J.g(V, "who")))
	if B is Dictionary: B["name"] = (V.get("name") if V is Dictionary else J.g(V, "name"))
	else: J.sk(B, "name", (V.get("name") if V is Dictionary else J.g(V, "name")))

static func spkArchNext(day = null):
	var _f1 = func(n = null):
		return ((not (J.is_finite_((n.get("cr") if n is Dictionary else J.g(n, "cr"))) and J.lt((J.n(day) - J.n((n.get("cr") if n is Dictionary else J.g(n, "cr")))), SPK_ARCH_GAP))) if J.t(((not J.t((n.get("sg") if n is Dictionary else J.g(n, "sg")))) if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))) else (n.get("arch") if n is Dictionary else J.g(n, "arch")))) else ((not J.t((n.get("sg") if n is Dictionary else J.g(n, "sg")))) if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))) else (n.get("arch") if n is Dictionary else J.g(n, "arch"))))
	var _f2 = func(a = null, b = null):
		return (J.n(L_GameNemesis.nemUp(b)) - J.n(L_GameNemesis.nemUp(a)))
	var _t4 = null
	if J.t(spkOn()):
		var _f5 = func(n_1 = null):
			return ((not (J.is_finite_((n_1.get("cr") if n_1 is Dictionary else J.g(n_1, "cr"))) and J.lt((J.n(day) - J.n((n_1.get("cr") if n_1 is Dictionary else J.g(n_1, "cr")))), SPK_ARCH_GAP))) if J.t(((not J.t((n_1.get("sg") if n_1 is Dictionary else J.g(n_1, "sg")))) if J.t((n_1.get("arch") if n_1 is Dictionary else J.g(n_1, "arch"))) else (n_1.get("arch") if n_1 is Dictionary else J.g(n_1, "arch")))) else ((not J.t((n_1.get("sg") if n_1 is Dictionary else J.g(n_1, "sg")))) if J.t((n_1.get("arch") if n_1 is Dictionary else J.g(n_1, "arch"))) else (n_1.get("arch") if n_1 is Dictionary else J.g(n_1, "arch"))))
		var _f6 = func(a_1 = null, b_1 = null):
			return (J.n(L_GameNemesis.nemUp(b_1)) - J.n(L_GameNemesis.nemUp(a_1)))
		var _t7 = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f5), _f6), 0.0)
		_t4 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else null)
	else:
		_t4 = null
	return _t4

static func spkArch(band = null, day = null):
	if not J.t(spkFree("arch")):
		return null
		pass
	var n = spkArchNext(day)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	var I = L_GamePit.pitKindInfo((n.get("base") if n is Dictionary else J.g(n, "base")))
	var B = (J.gi(L_GameCrypt.CR_BAND, band) if J.t(J.gi(L_GameCrypt.CR_BAND, band)) else (L_GameCrypt.CR_BAND.get("robbers") if L_GameCrypt.CR_BAND is Dictionary else J.g(L_GameCrypt.CR_BAND, "robbers")))
	var s = L_GamePlayer.mobStats(L_GamePhasesTown.topGate(), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GameNemesis.nemUp(n)), (I.get("hf") if I is Dictionary else J.g(I, "hf")), (I.get("af") if I is Dictionary else J.g(I, "af")), false, true)
	var hp = J.m_round((((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n((B.get("pow") if B is Dictionary else J.g(B, "pow")))) * J.n(L_GameCrypt.CR_POW)) * 1.2))
	if n is Dictionary: n["cr"] = day
	else: J.sk(n, "cr", day)
	J.fcall(spkUse, ["arch"])
	L_GamePlayer.tally("nemRaids")
	return {"n": (n.get("name") if n is Dictionary else J.g(n, "name")), "kind": (n.get("base") if n is Dictionary else J.g(n, "base")), "role": ("striker" if J.eq((n.get("role") if n is Dictionary else J.g(n, "role")), "mender") else (n.get("role") if n is Dictionary else J.g(n, "role"))), "hp": hp, "maxHp": hp, "atk": J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n((B.get("pow") if B is Dictionary else J.g(B, "pow")))) * J.n(L_GameCrypt.CR_POW))), "side": "f", "j": 8.0, "nem": (n.get("id") if n is Dictionary else J.g(n, "id")), "arch": 1.0}

static func spkWind(t = null, ri = null, lines = null):
	if (((not J.t((t.get("arch") if t is Dictionary else J.g(t, "arch"))) or J.t((t.get("archU") if t is Dictionary else J.g(t, "archU")))) or not J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)) or J.ge((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 0.5))):
		return null
		pass
	if t is Dictionary: t["archU"] = 1.0
	else: J.sk(t, "archU", 1.0)
	var h = J.m_round((J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * J.n(L_GameNemesis.NEM_ARCH_HEAL)))
	if t is Dictionary: t["hp"] = J.m_min_v([(t.get("maxHp") if t is Dictionary else J.g(t, "maxHp")), J.add((t.get("hp") if t is Dictionary else J.g(t, "hp")), h)])
	else: J.sk(t, "hp", J.m_min_v([(t.get("maxHp") if t is Dictionary else J.g(t, "maxHp")), J.add((t.get("hp") if t is Dictionary else J.g(t, "hp")), h)]))
	J.mc_push(lines, [ri, (J.s((t.get("n") if t is Dictionary else J.g(t, "n"))) + " devours what it stole from your dead and rises again.")])

static func spkArchAfter(L_ = null, res = null, party = null):
	var _f1 = func(x = null):
		return (x.get("nem") if x is Dictionary else J.g(x, "nem"))
	var u = J.mc_find(party, _f1)
	if not (u is Array or u is Dictionary or (u and u == u)):
		return null
		pass
	var n = L_GameNemesis.nemById((u.get("nem") if u is Dictionary else J.g(u, "nem")))
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	if L_ is Dictionary: L_["nem"] = (n.get("name") if n is Dictionary else J.g(n, "name"))
	else: J.sk(L_, "nem", (n.get("name") if n is Dictionary else J.g(n, "name")))
	if J.mc_includes((res.get("fallen") if res is Dictionary else J.g(res, "fallen")), u):
		var _f2 = func(x_1 = null):
			return (not J.eq(x_1, n))
		if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f2)
		else: J.sk(L_GameData.S, "nem", J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f2))
		L_GamePlayer.tally("nemSlain")
		L_GamePlayer.tally("nemCrypt")
		L_GamePurse.psNemesis(n)
		if J.ge((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((n.get("born") if n is Dictionary else J.g(n, "born")))), L_GameNemesis.NEM_OLD):
			L_GamePlayer.tally("nemOld")
			pass
		if J.t(J.gi(L_GameSkillsMarket.TROPHY, (n.get("base") if n is Dictionary else J.g(n, "base")))):
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
			else: J.sk(L_GameData.S, "trophies", ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}))
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (n.get("base") if n is Dictionary else J.g(n, "base")), J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (n.get("base") if n is Dictionary else J.g(n, "base"))) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (n.get("base") if n is Dictionary else J.g(n, "base")))) else 0.0), L_GameNemesis.NEM_TRO))
			pass
		for v in J.iter((n.get("v") if n is Dictionary else J.g(n, "v"))):
			var _f3 = func(x_2 = null):
				return ((not J.t((x_2.get("av") if x_2 is Dictionary else J.g(x_2, "av")))) if J.t(J.eq((x_2.get("nick") if x_2 is Dictionary else J.g(x_2, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n")))) else J.eq((x_2.get("nick") if x_2 is Dictionary else J.g(x_2, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n"))))
			var h = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f3)
			if (h is Array or h is Dictionary or (h and h == h)):
				if h is Dictionary: h["av"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				else: J.sk(h, "av", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				if h is Dictionary: h["avw"] = "your crypt"
				else: J.sk(h, "avw", "your crypt")
				pass
			pass
		if u is Dictionary: u["avg"] = ((n.get("tr") if n is Dictionary else J.g(n, "tr")) if J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) else "+")
		else: J.sk(u, "avg", ((n.get("tr") if n is Dictionary else J.g(n, "tr")) if J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) else "+"))
		spkSlain(n, false)
		if L_ is Dictionary: L_["nemD"] = 1.0
		else: J.sk(L_, "nemD", 1.0)
		L_GamePlayer.moment((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " is avenged"), "gold")
		pass
	else:
		if n is Dictionary: n["wk"] = (J.bor((n.get("wk") if n is Dictionary else J.g(n, "wk")), 0.0) + 1.0)
		else: J.sk(n, "wk", (J.bor((n.get("wk") if n is Dictionary else J.g(n, "wk")), 0.0) + 1.0))
		pass

static func spkVbAfter(L_ = null, won = null):
	var v = (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))
	if not J.t(J.gi(L_GameVillages.VILLAGES, v)):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["spk"] = ((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")) if J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) else {})
	else: J.sk(L_GameData.S, "spk", ((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")) if J.t((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk"))) else {}))
	J.sk((L_GameData.S.get("spk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spk")), "vbd", (L_.get("day") if L_ is Dictionary else J.g(L_, "day")))
	J.fcall(spkUse, ["vband"])
	L_GamePlayer.tally("vilBands")
	if (won is Array or won is Dictionary or (won and won == won)):
		L_GameVillages.stand(v, (-J.n(SPK_VB_ST)), "you killed our sons")
		pass
	else:
		L_GameVillages.stand(v, SPK_VB_ST, "we took back what was ours")
		pass

static func spkTemplars(party = null, won = null):
	if (not J.t(spkFree("tpl")) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))):
		return ""
		pass
	var g = L_GamePhasesTown.sg()
	if J.t((g.get("cr") if g is Dictionary else J.g(g, "cr"))):
		return ""
		pass
	var _f1 = func(u = null):
		return ((not J.t((u.get("nem") if u is Dictionary else J.g(u, "nem")))) if J.t(J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) else J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0))
	var fled = J.mc_some(party, _f1)
	if g is Dictionary: g["cr"] = (1.0 if (fled is Array or fled is Dictionary or (fled and fled == fled)) else (-1.0))
	else: J.sk(g, "cr", (1.0 if (fled is Array or fled is Dictionary or (fled and fled == fled)) else (-1.0)))
	J.fcall(spkUse, ["tpl"])
	L_GamePlayer.tally(("tplFled" if (fled is Array or fled is Dictionary or (fled and fled == fled)) else "tplFell"))
	return ("A templar got away: the next siege brings one more foe in its first wave." if (fled is Array or fled is Dictionary or (fled and fled == fled)) else "No templar got away: the next siege's first wave is one foe short.")

static func spkField(L_ = null, band = null, res = null, risen = null):
	if ((not J.t(spkOn()) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))) or not J.t(spkFree("bf"))):
		return null
		pass
	var src = (J.g((J.gi(L_GameVillages.VILLAGES, (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))) if J.t(J.gi(L_GameVillages.VILLAGES, (L_.get("v") if L_ is Dictionary else J.g(L_, "v")))) else {}), "node") if (band is String and band == "village") else J.gi(SPK_SRC, band))
	if not J.t(J.gi(L_GameMap.VALLEY_NODES, src)):
		return null
		pass
	var _f1 = func(id = null):
		return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"), "field")
	var _f2 = func(a = null, b = null):
		var _t3 = (J.n(L_GameMap.mapDist(src, a)) - J.n(L_GameMap.mapDist(src, b)))
		return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else ((-1.0) if J.lt(a, b) else 1.0))
	var F = J.gi(J.mc_sort(J.mc_filter(L_GameMap.MAP_IDS, _f1), _f2), 0.0)
	if not (F is Array or F is Dictionary or (F and F == F)):
		return null
		pass
	var cd = (J.g((J.gi(L_GameVillages.VIL_PEOPLE, (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))) if J.t(J.gi(L_GameVillages.VIL_PEOPLE, (L_.get("v") if L_ is Dictionary else J.g(L_, "v")))) else {}), "cd") if (band is String and band == "village") else null)
	var _f4 = func(u = null):
		return ((not J.t((u.get("nem") if u is Dictionary else J.g(u, "nem")))) if J.t((not J.eq(u, risen))) else (not J.eq(u, risen)))
	var _f5 = func(u_1 = null):
		return ({"k": (u_1.get("kind") if u_1 is Dictionary else J.g(u_1, "kind")), "cd": cd} if (cd is Array or cd is Dictionary or (cd and cd == cd)) else {"k": (u_1.get("kind") if u_1 is Dictionary else J.g(u_1, "kind"))})
	var b_1 = J.mc_map(J.mc_slice(J.mc_filter((res.get("fallen") if res is Dictionary else J.g(res, "fallen")), _f4), 0.0, (L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0))), _f5)
	if not J.t((float(b_1.size()) if b_1 is Array else J.length_(b_1))):
		return null
		pass
	var st = L_GameMap.siteState(F)
	if st is Dictionary: st["fresh"] = 1.0
	else: J.sk(st, "fresh", 1.0)
	if st is Dictionary: st["b"] = b_1
	else: J.sk(st, "b", b_1)
	J.fcall(spkUse, ["bf"])
	L_GamePlayer.tally("crFields")
	if L_ is Dictionary: L_["bf"] = L_GameMap.nodeName(F)
	else: J.sk(L_, "bf", L_GameMap.nodeName(F))

static func spkFieldBodies(id = null):
	var _t1 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var st = (J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if ((not (st is Array or st is Dictionary or (st and st == st)) or not J.call_static("Array", "isArray", [(st.get("b") if st is Dictionary else J.g(st, "b"))])) or not J.t(J.length_((st.get("b") if st is Dictionary else J.g(st, "b"))))):
		return null
		pass
	var g = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
	var _f2 = func(x = null):
		var I = L_GamePit.pitKindInfo((x.get("k") if x is Dictionary else J.g(x, "k")))
		var c = {"name": (x.get("k") if x is Dictionary else J.g(x, "k")), "base": (x.get("k") if x is Dictionary else J.g(x, "k")), "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "rankI": g, "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": (I.get("hf") if I is Dictionary else J.g(I, "hf")), "af": (I.get("af") if I is Dictionary else J.g(I, "af")), "boss": false, "elite": false, "fresh": 1.0}
		if (J.t((x.get("cd") if x is Dictionary else J.g(x, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (x.get("cd") if x is Dictionary else J.g(x, "cd"))))):
			if c is Dictionary: c["cd"] = (x.get("cd") if x is Dictionary else J.g(x, "cd"))
			else: J.sk(c, "cd", (x.get("cd") if x is Dictionary else J.g(x, "cd")))
			pass
		return c
	return J.mc_map((st.get("b") if st is Dictionary else J.g(st, "b")), _f2)

static func spkRisen(m = null, best = null, L_ = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or not (best is Array or best is Dictionary or (best and best == best))):
		return null
		pass
	if ((J.t((best.get("nem") if best is Dictionary else J.g(best, "nem"))) and J.t((best.get("avg") if best is Dictionary else J.g(best, "avg")))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (best.get("avg") if best is Dictionary else J.g(best, "avg"))))):
		if m is Dictionary: m["traits"] = [(best.get("avg") if best is Dictionary else J.g(best, "avg"))]
		else: J.sk(m, "traits", [(best.get("avg") if best is Dictionary else J.g(best, "avg"))])
		pass
	else:
		if J.eq((L_.get("band") if L_ is Dictionary else J.g(L_, "band")), "village"):
			var c = J.gi(L_GameGateRules.CORPSE_CONDS, J.g((J.gi(L_GameVillages.VIL_PEOPLE, (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))) if J.t(J.gi(L_GameVillages.VIL_PEOPLE, (L_.get("v") if L_ is Dictionary else J.g(L_, "v")))) else {}), "cd"))
			if ((c is Array or c is Dictionary or (c and c == c)) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (c.get("trait") if c is Dictionary else J.g(c, "trait"))))):
				if m is Dictionary: m["traits"] = [(c.get("trait") if c is Dictionary else J.g(c, "trait"))]
				else: J.sk(m, "traits", [(c.get("trait") if c is Dictionary else J.g(c, "trait"))])
				pass
			pass

static func spkBest(res = null):
	var _f1 = func(u = null):
		return (u.get("nem") if u is Dictionary else J.g(u, "nem"))
	var _t2 = J.mc_find((res.get("fallen") if res is Dictionary else J.g(res, "fallen")), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func spkCryptLine(L_ = null):
	var bits = []
	if J.t((L_.get("nem") if L_ is Dictionary else J.g(L_, "nem"))):
		J.mc_push(bits, ((J.s((L_.get("nem") if L_ is Dictionary else J.g(L_, "nem"))) + " led them and fell: avenged.") if J.t((L_.get("nemD") if L_ is Dictionary else J.g(L_, "nemD"))) else (J.s((L_.get("nem") if L_ is Dictionary else J.g(L_, "nem"))) + " led them and got away, stronger.")))
		pass
	if J.t((L_.get("bf") if L_ is Dictionary else J.g(L_, "bf"))):
		J.mc_push(bits, (("Their dead lie on " + J.s((L_.get("bf") if L_ is Dictionary else J.g(L_, "bf")))) + "."))
		pass
	if J.t((L_.get("tpl") if L_ is Dictionary else J.g(L_, "tpl"))):
		J.mc_push(bits, (L_.get("tpl") if L_ is Dictionary else J.g(L_, "tpl")))
		pass
	if J.t((L_.get("ap") if L_ is Dictionary else J.g(L_, "ap"))):
		J.mc_push(bits, (J.mc_join((L_.get("ap") if L_ is Dictionary else J.g(L_, "ap")), " and ") + " held a room with their dead."))
		pass
	return ((" " + J.mc_join(bits, " ")) if J.t((float(bits.size()) if bits is Array else J.length_(bits))) else "")

static func spkApprArmy(a = null):
	var _f1 = func(m = null):
		return J.gt((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), 0.0)
	var _f2 = func(x = null, y = null):
		return (J.n(L_GamePhasesTown.mPower(y)) - J.n(L_GamePhasesTown.mPower(x)))
	return J.mc_sort(J.mc_slice(J.mc_filter(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f1)), _f2)

static func spkApprPost(rooms = null):
	if (not J.t(spkOn()) or (not J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function"))):
		return []
		pass
	var out = []
	var _f1 = func(x = null):
		return (J.eq(J.g((x.get("task") if x is Dictionary else J.g(x, "task")), "k"), "crypt") if J.t((x.get("task") if x is Dictionary else J.g(x, "task"))) else (x.get("task") if x is Dictionary else J.g(x, "task")))
	for a in J.iter(J.mc_filter(L_GameAppr.apprL(), _f1)):
		var U = J.mc_slice(spkApprArmy(a), 0.0, L_GameCrypt.CR_POST)
		if not J.t((float(U.size()) if U is Array else J.length_(U))):
			continue
			pass
		var _f2 = func(R = null):
			return ((not J.t(J.length_((R.get("posts") if R is Dictionary else J.g(R, "posts"))))) if J.t((not J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "treasure"))) else (not J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "treasure")))
		var i = J.mc_findIndex(rooms, _f2)
		if J.lt(i, 0.0):
			var _f3 = func(R_1 = null, j = null):
				return [j, J.length_((R_1.get("posts") if R_1 is Dictionary else J.g(R_1, "posts")))]
			var _f4 = func(x_1 = null, y = null):
				return ((J.n((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))) - J.n((y[1] if y is Array and y.size() > 1 else J.gi(y, 1.0)))) if J.t((J.n((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))) - J.n((y[1] if y is Array and y.size() > 1 else J.gi(y, 1.0))))) else (J.n((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0))) - J.n((y[0] if y is Array and y.size() > 0 else J.gi(y, 0.0)))))
			i = J.gi(J.gi(J.mc_sort(J.mc_map(rooms, _f3), _f4), 0.0), 0.0)
			pass
		var k = (1.0 + (J.n(SPK_POST_K) * J.m_floor(J.div(J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0), 10.0))))
		var _f5 = func(m = null):
			return {"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "maxHp": J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(k))), "atk": J.m_round((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(k))), "hp": 1.0, "cons": (m.get("cons") if m is Dictionary else J.g(m, "cons")), "ap": 1.0}
		J.sk(J.gi(rooms, i), "posts", J.mc_concat(J.g(J.gi(rooms, i), "posts"), J.mc_map(U, _f5)))
		J.mc_push(out, (a.get("n") if a is Dictionary else J.g(a, "n")))
		pass
	return out

static func spkApprWhy(k = null, o = null):
	if not J.t(spkOn()):
		return "No such task."
		pass
	if (k is String and k == "crypt"):
		return ("" if J.t(L_GameCrypt.cryptOpen()) else "The crypt beneath.")
		pass
	if (k is String and k == "pit"):
		return ("" if J.t(L_GamePit.pitOpen()) else "The Bone Pit.")
		pass
	if (k is String and k == "exp"):
		return ("" if J.mc_includes(L_GameSkillsMarket.raidGates(), (o.get("di") if o is Dictionary else J.g(o, "di"))) else "A gate your squads can reach.")
		pass
	return ""

static func spkExpT(di = null):
	return {"k": "gate", "di": di}

static func spkExpOdds(a = null, di = null):
	var U = L_GameAppr.apprUnits(a)
	var t = spkExpT(di)
	var lead = J.m_min_v([SPK_EXP_MAX, (J.n(SPK_EXP_K) * J.m_floor(J.div(J.m_max_v([0.0, (J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0) - J.n(J.g(J.gi(L_GameData.RK, di), "lv")))]), 10.0)))])
	return L_GameData.clamp_((J.n(J.add(L_GameExp.expNightOdds(U, t, {}), lead)) * J.n(spkHuntK(a, di))), L_GameSkillsMarket.RAID_MIN, L_GameSkillsMarket.RAID_MAX)

static func expCommander(x = null):
	var _t4 = null
	if ((x is Array or x is Dictionary or (x and x == x)) and ((x.get("appr") if x is Dictionary else J.g(x, "appr")) != null)):
		_t4 = {"appr": (x.get("appr") if x is Dictionary else J.g(x, "appr"))}
	else:
		var _t6 = null
		if ((x is Array or x is Dictionary or (x and x == x)) and J.t((x.get("units") if x is Dictionary else J.g(x, "units")))):
			var _t7 = J.mc_find((x.get("units") if x is Dictionary else J.g(x, "units")), J.fv(L_GameSkillsMarket.isCommander))
			_t6 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else null)
		else:
			_t6 = null
		_t4 = _t6
	return _t4

static func spkApprPitOdds(a = null):
	var i = L_GamePit.pitNext()
	if (i == null):
		return 0.0
		pass
	var U = J.mc_slice(spkApprArmy(a), 0.0, L_GamePit.pitSize(i))
	if not J.t((float(U.size()) if U is Array else J.length_(U))):
		return 0.0
		pass
	return L_GamePit.pitOdds(spkPitMine(U), L_GamePit.pitChamp(i), "none", J.add(i, 160.0))

static func spkPitMine(U = null):
	var _f1 = func(m = null, j = null):
		return {"n": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "kind": (m.get("kind") if m is Dictionary else J.g(m, "kind")), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "hp": (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), "maxHp": (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), "atk": (m.get("atk") if m is Dictionary else J.g(m, "atk")), "tr": ("stalwart" if J.t(L_GameSkillsMarket.hasTrait(m, "stalwart")) else ("venom" if J.t(L_GameSkillsMarket.hasTrait(m, "venom")) else "")), "side": "p", "j": j}
	return J.mc_map(U, _f1)

static func spkApprDo(a = null, t = null):
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "crypt"):
		var C = (L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt"))
		var L_ = (J.gi((C.get("log") if C is Dictionary else J.g(C, "log")), 0.0) if J.t(((C.get("log") if C is Dictionary else J.g(C, "log")) if (C is Array or C is Dictionary or (C and C == C)) else C)) else ((C.get("log") if C is Dictionary else J.g(C, "log")) if (C is Array or C is Dictionary or (C and C == C)) else C))
		if ((not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) or (not J.eq((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)))) or not J.mc_includes(((L_.get("ap") if L_ is Dictionary else J.g(L_, "ap")) if J.t((L_.get("ap") if L_ is Dictionary else J.g(L_, "ap"))) else []), (a.get("n") if a is Dictionary else J.g(a, "n")))):
			return "waits in the crypt. No one came."
			pass
		if J.t((L_.get("won") if L_ is Dictionary else J.g(L_, "won"))):
			L_GameAppr.apprLoy(a, L_GameAppr.APPR_WIN)
			L_GameAppr.apprXp(a, 10.0)
			L_GamePlayer.tally("apprCrypt")
			return "held a room of the crypt: the raiders were repelled."
			pass
		L_GameAppr.apprXp(a, 5.0)
		return "held a room of the crypt, but the raiders got past."
		pass
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "pit"):
		var P_ = L_GamePit.pitSt()
		var i = L_GamePit.pitNext()
		if J.eq((P_.get("day") if P_ is Dictionary else J.g(P_, "day")), (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)):
			return "watched you fight in the Pit."
			pass
		if (i == null):
			return "finds no champion left in the Pit."
			pass
		var U = J.mc_slice(spkApprArmy(a), 0.0, L_GamePit.pitSize(i))
		if not J.t((float(U.size()) if U is Array else J.length_(U))):
			return "has no dead to send into the Pit."
			pass
		var res = L_GamePit.pitSim(spkPitMine(U), L_GamePit.pitChamp(i), "none", L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), i, J.length_((a.get("n") if a is Dictionary else J.g(a, "n"))), 2679.0))
		var rk = L_GamePit.pitRankOf(i)
		var _f1 = func(m = null):
			return L_GamePlayer.minionXp(m, J.m_round((J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) * J.n((L_GamePit.PIT_XP_WIN if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) else L_GamePit.PIT_XP_LOSS)))))
		J.mc_forEach(U, _f1)
		L_GameAppr.apprXp(a, 8.0)
		L_GamePlayer.tally("apprPit")
		if not J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
			var _f2 = func(m_1 = null):
				return (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))
			return (((("sent " + J.mc_join(J.mc_map(U, _f2), ", ")) + " against ") + J.s(J.gi(J.gi(L_GamePit.PIT_CHAMPS, i), 0.0))) + " in the Pit, and lost.")
			pass
		var tk = J.m_max_v([1.0, J.m_round((J.n(J.gi(L_GamePit.PIT_TOK, rk)) * J.n(SPK_PIT_TOK)))])
		if P_ is Dictionary: P_["tok"] = J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tk)
		else: J.sk(P_, "tok", J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tk))
		L_GameAppr.apprLoy(a, SPK_PIT_LOY)
		L_GamePlayer.tally("apprPitW")
		var _f3 = func(m_2 = null):
			return (m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))
		return (((((("sent " + J.mc_join(J.mc_map(U, _f3), ", ")) + " against ") + J.s(J.gi(J.gi(L_GamePit.PIT_CHAMPS, i), 0.0))) + " in the Pit and won: +") + J.s(tk)) + " tokens.")
		pass
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp"):
		var di = (t.get("di") if t is Dictionary else J.g(t, "di"))
		var ok = J.lt(J.m_random(), spkExpOdds(a, di))
		L_GamePlayer.tally("apprExp")
		if not (ok is Array or ok is Dictionary or (ok and ok == ok)):
			var lost = L_GameAppr.apprLosses(a, di)
			L_GameAppr.apprLoy(a, (-J.n(L_GameAppr.APPR_FAIL)))
			L_GameAppr.apprXp(a, 5.0)
			return (((("led their dead to the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + " and were beaten back") + (((": " + J.mc_join(lost, ", ")) + " fell") if J.t((float(lost.size()) if lost is Array else J.length_(lost))) else "")) + ".")
			pass
		var x = {"t": spkExpT(di), "units": L_GameAppr.apprUnits(a)}
		var sp = L_GameExp.expSpoils(x, L_GameAppr.apprPayK(a))
		var items = 0.0
		var _o4 = L_GameData.S
		var _t5 = J.add(J.g(_o4, "gold"), (sp.get("g") if sp is Dictionary else J.g(sp, "g")))
		J.sk_acc(_o4, "gold", _t5)
		if J.t((sp.get("dust") if sp is Dictionary else J.g(sp, "dust"))):
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (sp.get("dust") if sp is Dictionary else J.g(sp, "dust")))
			else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (sp.get("dust") if sp is Dictionary else J.g(sp, "dust"))))
			pass
		for k in J.keys((sp.get("tro") if sp is Dictionary else J.g(sp, "tro"))):
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), J.gi((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), k)))
			pass
		for id in J.iter((sp.get("items") if sp is Dictionary else J.g(sp, "items"))):
			if J.t(L_GameRuns.addItem(id)):
				items = J.n(items) + 1.0
				pass
			pass
		var _f6 = func(m_3 = null):
			return L_GamePlayer.minionXp(m_3, J.m_round((J.n(L_GameData.mneed((m_3.get("lvl") if m_3 is Dictionary else J.g(m_3, "lvl")))) * J.n(L_GameSkillsMarket.RAID_XP))))
		J.mc_forEach(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f6)
		L_GameAppr.apprXp(a, (12.0 + (5.0 * J.n(di))))
		L_GameAppr.apprLoy(a, L_GameAppr.APPR_WIN)
		L_GamePlayer.tally("apprExpW")
		var _f7 = func(p = null, q = null):
			return J.add(p, q)
		var tro = J.mc_reduce(J.call_static("Object", "values", [(sp.get("tro") if sp is Dictionary else J.g(sp, "tro"))]), _f7, 0.0)
		return ((((((("led an expedition to the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + ": +") + J.s((sp.get("g") if sp is Dictionary else J.g(sp, "g")))) + " gold") + ((((", " + J.s(tro)) + " troph") + ("ies" if J.gt(tro, 1.0) else "y")) if (tro is Array or tro is Dictionary or (tro and tro == tro)) else "")) + (((((", " + J.s(items)) + " piece") + ("s" if J.gt(items, 1.0) else "")) + " of gear") if (items is Array or items is Dictionary or (items and items == items)) else "")) + ".")
		pass
	return null

static func spkPitVils():
	var _f1 = func(i = null):
		return [J.n(i), J.gi(L_GamePit.PIT_VIL, i)]
	var _f2 = func(_p0 = null):
		var v = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (not J.t(L_GameVillages.vilGone(v)))
	return (J.mc_filter(J.mc_map(J.call_static("Object", "keys", [L_GamePit.PIT_VIL]), _f1), _f2) if (((J.t(spkOn()) and (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) and (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) and J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) else [])

static func spkPitFriend():
	var _f1 = func(_p0 = null):
		var v = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return J.ge(L_GameVillages.vilSt(v), SPK_VIL_PIT)
	var _f2 = func(_p0 = null):
		var i = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return i
	return J.mc_map(J.mc_filter(spkPitVils(), _f1), _f2)

static func spkPitFoe(i = null):
	var v = J.gi(L_GamePit.PIT_VIL, i)
	var _f1 = func(_p0 = null):
		var j = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return J.eq(j, i)
	return (v if (((J.t(spkOn()) and (v is Array or v is Dictionary or (v and v == v))) and J.mc_some(spkPitVils(), _f1)) and J.le(L_GameVillages.vilSt(v), (-J.n(SPK_VIL_PIT)))) else null)

static func spkPitSides(o = null, mine = null, foes = null):
	if (not J.t(spkOn()) or not (o is Array or o is Dictionary or (o and o == o))):
		return ""
		pass
	var note = ""
	if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "tour"):
		var _f1 = func(i = null):
			return (not J.eq(i, (o.get("i") if o is Dictionary else J.g(o, "i"))))
		var f = J.gi(J.mc_filter(spkPitFriend(), _f1), 0.0)
		if (f != null):
			var C = J.gi(L_GamePit.PIT_CHAMPS, f)
			var O = J.gi(L_GamePit.PIT_CHAMPS, (o.get("i") if o is Dictionary else J.g(o, "i")))
			var I = L_GamePit.pitKindInfo(J.gi(J.gi((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0)), 0.0), 0.0))
			var s = L_GamePlayer.mobStats((I.get("rankI") if I is Dictionary else J.g(I, "rankI")), (O[2] if O is Array and O.size() > 2 else J.gi(O, 2.0)), (I.get("hf") if I is Dictionary else J.g(I, "hf")), (I.get("af") if I is Dictionary else J.g(I, "af")), false, false)
			var k = J.gi(L_GamePit.PIT_K, L_GamePit.pitRankOf((o.get("i") if o is Dictionary else J.g(o, "i"))))
			var hp = J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(k)))
			J.mc_push(mine, {"n": (C[0] if C is Array and C.size() > 0 else J.gi(C, 0.0)), "kind": J.gi(J.gi((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0)), 0.0), 0.0), "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "hp": hp, "maxHp": hp, "atk": J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(k))), "tr": (J.gi(J.gi((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0)), 0.0), 1.0) if J.t(J.gi(J.gi((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0)), 0.0), 1.0)) else ""), "side": "p", "j": (float(mine.size()) if mine is Array else J.length_(mine)), "vil": 1.0})
			L_GamePlayer.tally("pitVilAlly")
			note = (((J.s((C[0] if C is Array and C.size() > 0 else J.gi(C, 0.0))) + " fights beside you for ") + J.s(J.g(J.gi(L_GameVillages.VILLAGES, J.gi(L_GamePit.PIT_VIL, f)), "name"))) + ".")
			pass
		pass
	if ((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem")) and J.t(spkPitFoe((o.get("i") if o is Dictionary else J.g(o, "i"))))):
		for u in J.iter(foes):
			var _t2 = J.m_round((J.n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp"))) * J.n(SPK_PIT_HOSTILE)))
			if u is Dictionary: u["maxHp"] = _t2
			else: J.sk(u, "maxHp", _t2)
			if u is Dictionary: u["hp"] = _t2
			else: J.sk(u, "hp", _t2)
			if u is Dictionary: u["atk"] = J.m_round((J.n((u.get("atk") if u is Dictionary else J.g(u, "atk"))) * J.n(SPK_PIT_HOSTILE)))
			else: J.sk(u, "atk", J.m_round((J.n((u.get("atk") if u is Dictionary else J.g(u, "atk"))) * J.n(SPK_PIT_HOSTILE))))
			pass
		note = ((((J.s(note) + " ") if (note is Array or note is Dictionary or (note and note == note)) else "") + J.s(J.g(J.gi(L_GameVillages.VILLAGES, spkPitFoe((o.get("i") if o is Dictionary else J.g(o, "i")))), "name"))) + "'s champion fights you with hate.")
		pass
	return note

static func spkPitAfter(o = null, res = null, uids = null):
	if (not J.t(spkOn()) or not (o is Array or o is Dictionary or (o and o == o))):
		return ""
		pass
	var note = ""
	var P_ = L_GamePit.pitSt()
	var _f1 = func(u = null):
		var _f2 = func(m = null):
			return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), u)
		return J.mc_some(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
	if P_ is Dictionary: P_["fd"] = J.mc_concat([(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))], J.mc_filter(uids, _f1))
	else: J.sk(P_, "fd", J.mc_concat([(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))], J.mc_filter(uids, _f1)))
	var v = (spkPitFoe((o.get("i") if o is Dictionary else J.g(o, "i"))) if J.t((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem"))) else (not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem")))
	if ((v is Array or v is Dictionary or (v and v == v)) and J.t((res.get("won") if res is Dictionary else J.g(res, "won")))):
		L_GameVillages.stand(v, (-J.n(SPK_PIT_SHAME)), "you shamed their champion")
		note = (((("You shamed " + J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name"))) + "'s champion (standing -") + J.s(SPK_PIT_SHAME)) + ").")
		pass
	if (not J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) and (not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem"))):
		var _f3 = func(x = null):
			return (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))
		var trs = J.new_obj("Set", [J.mc_filter(J.mc_map((J.gi(J.gi(L_GamePit.PIT_CHAMPS, (o.get("i") if o is Dictionary else J.g(o, "i"))), 1.0) if J.t(J.gi(L_GamePit.PIT_CHAMPS, (o.get("i") if o is Dictionary else J.g(o, "i")))) else []), _f3), J.builtin("Boolean"))])
		var _f4 = func(x_1 = null):
			var _t5 = (J.mc_has(trs, (x_1.get("tr") if x_1 is Dictionary else J.g(x_1, "tr"))) if J.t((x_1.get("tr") if x_1 is Dictionary else J.g(x_1, "tr"))) else (x_1.get("tr") if x_1 is Dictionary else J.g(x_1, "tr")))
			return ((not J.t((x_1.get("ch") if x_1 is Dictionary else J.g(x_1, "ch")))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		var n = J.mc_find(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f4)
		if (n is Array or n is Dictionary or (n and n == n)):
			if n is Dictionary: n["ch"] = 1.0
			else: J.sk(n, "ch", 1.0)
			L_GamePlayer.tally("nemChallenged")
			note = (((((J.s(note) + " ") if (note is Array or note is Dictionary or (note and note == note)) else "") + "The champion fought with ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + "'s stolen trait. You know its trick now: it loses its first action against you.")
			pass
		pass
	return note

static func spkChUse(n = null):
	if ((n is Array or n is Dictionary or (n and n == n)) and J.t((n.get("ch") if n is Dictionary else J.g(n, "ch")))):
		J.del(n, "ch")
		return 1.0
		pass
	return 0.0

static func spkPitNems():
	return (J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem") if (J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) and J.call_static("Array", "isArray", [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem")])) else [])

static func spkTake(n = null, r = null):
	if (((((((not J.t(spkOn()) or not J.t(L_GamePit.pitOpen())) or not J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) or not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "take"))) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or not (J.bor((r.get("souls") if r is Dictionary else J.g(r, "souls")), 0.0) > 0.0)) or J.ge(J.length_(spkPitNems()), SPK_PIT_NEM_MAX)):
		return false
		pass
	var _o1 = r
	var _t2 = J.n((_o1.get("souls") if _o1 is Dictionary else J.g(_o1, "souls")))
	if _o1 is Dictionary: _o1["souls"] = _t2 + -1.0
	else: J.sk(_o1, "souls", _t2 + -1.0)
	var _f3 = func(x = null):
		return (not J.eq(x, n))
	if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f3)
	else: J.sk(L_GameData.S, "nem", J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f3))
	var i = (18.0 + J.m_min_v([5.0, J.bor((n.get("g") if n is Dictionary else J.g(n, "g")), 0.0)]))
	L_GamePantheon.deedAt("nem", "taken")
	var _f4 = func(x_1 = null):
		return (x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n"))
	J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem", J.mc_concat(spkPitNems(), [{"name": (n.get("name") if n is Dictionary else J.g(n, "name")), "kind": (n.get("base") if n is Dictionary else J.g(n, "base")), "trait": ((n.get("tr") if n is Dictionary else J.g(n, "tr")) if J.t(J.gi(L_GameSkillsMarket.TRAITS, (n.get("tr") if n is Dictionary else J.g(n, "tr")))) else ""), "lvl": J.add(J.gi(J.gi(L_GamePit.PIT_CHAMPS, i), 2.0), L_GameNemesis.nemUp(n)), "w": 0.0, "g": (n.get("g") if n is Dictionary else J.g(n, "g")), "v": J.mc_slice(J.mc_map((n.get("v") if n is Dictionary else J.g(n, "v")), _f4), 0.0, L_GameNemesis.NEM_VMAX)}]))
	L_GamePlayer.tally("nemTaken")
	J.fcall(L_GameRuns.log_, [(J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " falls to its knees. You bind it with a Soul and send it to the Bone Pit, where it will fight for the crowd until it dies."), "story"])
	L_GamePlayer.moment((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " goes to the Pit"), "gold")
	return true

static func spkPitNemOpp():
	var L_ = spkPitNems()
	if (((not J.t(spkOn()) or not J.t((float(L_.size()) if L_ is Array else J.length_(L_)))) or (not J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), SPK_PIT_NEM_DAY))) or not J.t(spkFree("pitnem"))):
		return null
		pass
	return {"k": "nem", "j": 0.0, "i": (18.0 + J.m_min_v([5.0, J.bor(J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "g"), 0.0)]))}

static func spkPitNemFoes(o = null):
	var N = J.gi(spkPitNems(), (o.get("j") if o is Dictionary else J.g(o, "j")))
	var C = L_GamePit.pitChamp((o.get("i") if o is Dictionary else J.g(o, "i")))
	if (not (N is Array or N is Dictionary or (N and N == N)) or not (C is Array or C is Dictionary or (C and C == C))):
		return C
		pass
	var I = L_GamePit.pitKindInfo((N.get("kind") if N is Dictionary else J.g(N, "kind")))
	var s = L_GamePlayer.mobStats((I.get("rankI") if I is Dictionary else J.g(I, "rankI")), (N.get("lvl") if N is Dictionary else J.g(N, "lvl")), (I.get("hf") if I is Dictionary else J.g(I, "hf")), (I.get("af") if I is Dictionary else J.g(I, "af")), false, true)
	var k = (L_GamePit.PIT_K[3] if L_GamePit.PIT_K is Array and L_GamePit.PIT_K.size() > 3 else J.gi(L_GamePit.PIT_K, 3.0))
	var hp = J.m_round(((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(k)) * 1.3))
	var e = {"n": (N.get("name") if N is Dictionary else J.g(N, "name")), "kind": (N.get("kind") if N is Dictionary else J.g(N, "kind")), "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "hp": hp, "maxHp": hp, "atk": J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(k)) * 1.2)), "tr": ((N.get("trait") if N is Dictionary else J.g(N, "trait")) if J.t(J.gi(L_GamePit.PIT_TR, (N.get("trait") if N is Dictionary else J.g(N, "trait")))) else ""), "side": "f", "j": 0.0, "nem": 1.0}
	var _f1 = func(u = null, j = null):
		return J.call_static("Object", "assign", [u, {"j": J.add(j, 1.0)}])
	return J.mc_concat([e], J.mc_map(J.mc_slice(C, (-2.0)), _f1))

static func spkPitNemAfter(o = null, won = null):
	J.fcall(spkUse, ["pitnem"])
	var P_ = L_GamePit.pitSt()
	var L_ = spkPitNems()
	var N = J.gi(L_, (o.get("j") if o is Dictionary else J.g(o, "j")))
	if not (N is Array or N is Dictionary or (N and N == N)):
		return ""
		pass
	if not (won is Array or won is Dictionary or (won and won == won)):
		return (J.s((N.get("name") if N is Dictionary else J.g(N, "name"))) + " wins this one. The crowd roars for it.")
		pass
	if N is Dictionary: N["w"] = (J.bor((N.get("w") if N is Dictionary else J.g(N, "w")), 0.0) + 1.0)
	else: J.sk(N, "w", (J.bor((N.get("w") if N is Dictionary else J.g(N, "w")), 0.0) + 1.0))
	if L_GameData.S is Dictionary: L_GameData.S["trophies"] = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
	else: J.sk(L_GameData.S, "trophies", ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}))
	if J.t(J.gi(L_GameSkillsMarket.TROPHY, (N.get("kind") if N is Dictionary else J.g(N, "kind")))):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (N.get("kind") if N is Dictionary else J.g(N, "kind")), J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (N.get("kind") if N is Dictionary else J.g(N, "kind"))) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (N.get("kind") if N is Dictionary else J.g(N, "kind")))) else 0.0), L_GameNemesis.NEM_TRO))
		pass
	if P_ is Dictionary: P_["tok"] = J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), SPK_PIT_NEM_TOK)
	else: J.sk(P_, "tok", J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), SPK_PIT_NEM_TOK))
	L_GamePlayer.tally("pitNemWins")
	if J.lt((N.get("w") if N is Dictionary else J.g(N, "w")), SPK_PIT_NEM_W):
		spkNote((((("You beat " + J.s((N.get("name") if N is Dictionary else J.g(N, "name")))) + " in the Pit: its trophies again and ") + J.s(SPK_PIT_NEM_TOK)) + " tokens."), "ok")
		return (((((("You beat " + J.s((N.get("name") if N is Dictionary else J.g(N, "name")))) + " again: +") + J.s(L_GameNemesis.NEM_TRO)) + " trophies, +") + J.s(SPK_PIT_NEM_TOK)) + " tokens.")
		pass
	var _f1 = func(x = null):
		return (not J.eq(x, N))
	if P_ is Dictionary: P_["nem"] = J.mc_filter(L_, _f1)
	else: J.sk(P_, "nem", J.mc_filter(L_, _f1))
	if not J.t(J.length_((P_.get("nem") if P_ is Dictionary else J.g(P_, "nem")))):
		J.del(P_, "nem")
		pass
	L_GamePlayer.tally("nemSlain")
	L_GamePlayer.tally("nemPit")
	for nk in J.iter((N.get("v") if N is Dictionary else J.g(N, "v"))):
		var _f2 = func(x_1 = null):
			return ((not J.t((x_1.get("av") if x_1 is Dictionary else J.g(x_1, "av")))) if J.t(J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), nk)) else J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), nk))
		var h = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f2)
		if (h is Array or h is Dictionary or (h and h == h)):
			if h is Dictionary: h["av"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(h, "av", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if h is Dictionary: h["avw"] = "the Bone Pit"
			else: J.sk(h, "avw", "the Bone Pit")
			pass
		pass
	L_GamePlayer.moment((J.s((N.get("name") if N is Dictionary else J.g(N, "name"))) + " dies in the sand"), "gold")
	var _t4 = (J.s((N.get("name") if N is Dictionary else J.g(N, "name"))) + " dies in the sand of the Pit at its third loss. ")
	var _t5 = J.mc_join((N.get("v") if N is Dictionary else J.g(N, "v")), ", ")
	spkNote(((_t4 + (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "Its victims")) + " are avenged."), "ok")
	return (J.s((N.get("name") if N is Dictionary else J.g(N, "name"))) + " dies in the sand at its third loss: avenged.")

static func spkPitTake(on = null):
	if ((not J.t(spkOn()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GamePit.pitOpen())):
		return false
		pass
	var P_ = L_GamePit.pitSt()
	if (on is Array or on is Dictionary or (on and on == on)):
		if P_ is Dictionary: P_["take"] = 1.0
		else: J.sk(P_, "take", 1.0)
		pass
	else:
		J.del(P_, "take")
		pass
	return true

static func spkCryptPit(rooms = null, day = null):
	var P_ = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
	if (((not J.t(spkOn()) or not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_))) or not J.call_static("Array", "isArray", [(P_.get("fd") if P_ is Dictionary else J.g(P_, "fd"))])) or (not J.eq(J.gi((P_.get("fd") if P_ is Dictionary else J.g(P_, "fd")), 0.0), day))):
		return null
		pass
	var U = J.new_obj("Set", [J.mc_slice((P_.get("fd") if P_ is Dictionary else J.g(P_, "fd")), 1.0)])
	for R in J.iter(rooms):
		var _f1 = func(m = null):
			return ({"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "maxHp": J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(J.add(1.0, SPK_CRYPT_PIT)))), "atk": J.m_round((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(J.add(1.0, SPK_CRYPT_PIT)))), "hp": 1.0, "cons": (m.get("cons") if m is Dictionary else J.g(m, "cons")), "pit": 1.0} if (J.mc_has(U, (m.get("uid") if m is Dictionary else J.g(m, "uid"))) and not J.t((m.get("ap") if m is Dictionary else J.g(m, "ap")))) else m)
		if R is Dictionary: R["posts"] = J.mc_map((R.get("posts") if R is Dictionary else J.g(R, "posts")), _f1)
		else: J.sk(R, "posts", J.mc_map((R.get("posts") if R is Dictionary else J.g(R, "posts")), _f1))
		pass

static func spkTourDread():
	if (not J.t(spkOn()) or not J.t(L_GameDread.dreadOn())):
		return ""
		pass
	var b = J.g(L_GameDread.dreadBand(), "id")
	if ((b is String and b == "calm") or (b is String and b == "uneasy")):
		L_GameDread.dread((-J.n(SPK_TOUR_DREAD)))
		L_GamePlayer.tally("tourCalm")
		return ((" The town loved the spectacle (dread -" + J.s(SPK_TOUR_DREAD)) + ").")
		pass
	L_GameDread.dread(SPK_TOUR_DREAD)
	L_GamePlayer.tally("tourFear")
	return ((" The town saw your strength (dread +" + J.s(SPK_TOUR_DREAD)) + ").")

static func spkApprNem(a = null, m = null, di = null):
	if ((((not J.t(spkOn()) or not (m is Array or m is Dictionary or (m and m == m))) or (J.bor((m.get("stage") if m is Dictionary else J.g(m, "stage")), 0.0) < 1.0)) or not J.t(J.gi(L_GameData.DUNGEONS, di))) or not J.t(spkFree("apnem"))):
		return null
		pass
	var ch = J.add(L_GameNemesis.NEM_CH, (J.n(L_GameNemesis.NEM_STAGE) * J.m_max_v([0.0, (J.bor((m.get("stage") if m is Dictionary else J.g(m, "stage")), 0.0) - 1.0)])))
	if J.ge(J.div(J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((m.get("uid") if m is Dictionary else J.g(m, "uid")), 0.0), di, 1249.0), 1000.0), 1000.0), ch):
		return null
		pass
	var M = J.g(J.gi(L_GameData.DUNGEONS, di), "mobs")
	var row = J.gi(M, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((m.get("uid") if m is Dictionary else J.g(m, "uid")), 0.0), 1250.0), (float(M.size()) if M is Array else J.length_(M))))
	var L_ = (J.gi(L_GameNemesis.NEM_NAMES, di) if J.t(J.gi(L_GameNemesis.NEM_NAMES, di)) else (L_GameNemesis.NEM_NAMES[0] if L_GameNemesis.NEM_NAMES is Array and L_GameNemesis.NEM_NAMES.size() > 0 else J.gi(L_GameNemesis.NEM_NAMES, 0.0)))
	var _f1 = func(n = null):
		return (n.get("name") if n is Dictionary else J.g(n, "name"))
	var used = J.mc_map(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
	var name = J.gi(L_, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), di, 1251.0), (float(L_.size()) if L_ is Array else J.length_(L_))))
	var j = 0.0
	var _first2 = true
	while true:
		if not _first2:
			j = J.n(j) + 1.0
			pass
		_first2 = false
		if not (J.lt(j, (float(L_.size()) if L_ is Array else J.length_(L_)))):
			break
		var x = J.gi(L_, J.mod(J.add(J.mc_indexOf(L_, name), j), (float(L_.size()) if L_ is Array else J.length_(L_))))
		if not J.mc_includes(used, x):
			name = x
			break
			pass
		pass
	var t = L_GameAbbey.topTrait(m)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var n_1 = {"id": (_t4 + 1.0), "name": name, "g": di, "base": (row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0)), "role": (row[1] if row is Array and row.size() > 1 else J.gi(row, 1.0)), "k": 1.0, "v": [{"n": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}], "tr": (t if J.t(J.gi(L_GameSkillsMarket.TRAITS, t)) else ""), "born": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "wk": 0.0, "ap": (a.get("n") if a is Dictionary else J.g(a, "n"))}
	if L_GameData.S is Dictionary: L_GameData.S["nem"] = ((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])
	else: J.sk(L_GameData.S, "nem", ((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))
	if J.ge(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), L_GameNemesis.NEM_MAX):
		var _f5 = func(x_1 = null, y = null):
			return (J.n(L_GameNemesis.nemUp(x_1)) - J.n(L_GameNemesis.nemUp(y)))
		var w = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), _f5), 0.0)
		var _f6 = func(x_2 = null):
			return (not J.eq(x_2, w))
		if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f6)
		else: J.sk(L_GameData.S, "nem", J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f6))
		pass
	J.mc_push((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), n_1)
	J.fcall(spkUse, ["apnem"])
	L_GamePlayer.tally("nemBorn")
	L_GamePlayer.tally("nemAppr")
	spkNote((((((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " fell on ") + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + "'s task. The thing that killed it lives, and the Ledger names it: ") + J.s((n_1.get("name") if n_1 is Dictionary else J.g(n_1, "name")))) + ". It hunts ") + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + " now."), "bad")
	return n_1

static func spkHuntK(a = null, di = null):
	var _f1 = func(n = null):
		return (J.eq((n.get("g") if n is Dictionary else J.g(n, "g")), di) if J.t(J.eq((n.get("ap") if n is Dictionary else J.g(n, "ap")), (a.get("n") if a is Dictionary else J.g(a, "n")))) else J.eq((n.get("ap") if n is Dictionary else J.g(n, "ap")), (a.get("n") if a is Dictionary else J.g(a, "n"))))
	return (SPK_HUNT if ((J.t(spkOn()) and (a is Array or a is Dictionary or (a and a == a))) and J.mc_some(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)) else 1.0)

static func spkFix(g = null):
	if J.has_key(g, "spk"):
		var q = ((g.get("spk") if g is Dictionary else J.g(g, "spk")) if (J.t((g.get("spk") if g is Dictionary else J.g(g, "spk"))) and J.eq(J.typeof_((g.get("spk") if g is Dictionary else J.g(g, "spk"))), "object")) else {})
		var o = {}
		for k in J.iter(J.call_static("Object", "keys", [q])):
			if (((J.mc_includes(SPK_KINDS, k) or (k is String and k == "vbd")) and J.is_finite_(J.gi(q, k))) and J.ge(J.gi(q, k), 0.0)):
				J.si(o, k, J.m_floor(J.gi(q, k)))
				pass
			pass
		if J.t(J.length_(J.call_static("Object", "keys", [o]))):
			if g is Dictionary: g["spk"] = o
			else: J.sk(g, "spk", o)
			pass
		else:
			J.del(g, "spk")
			pass
		pass

static func spkNemFix(n = null, o = null):
	if (((J.eq(J.typeof_((n.get("node") if n is Dictionary else J.g(n, "node"))), "string") and J.t(J.gi(L_GameMap.VALLEY_NODES, (n.get("node") if n is Dictionary else J.g(n, "node"))))) and (not J.eq((n.get("node") if n is Dictionary else J.g(n, "node")), "T"))) and (not J.eq((n.get("node") if n is Dictionary else J.g(n, "node")), L_GameMap.gateNode((o.get("g") if o is Dictionary else J.g(o, "g")))))):
		if o is Dictionary: o["node"] = (n.get("node") if n is Dictionary else J.g(n, "node"))
		else: J.sk(o, "node", (n.get("node") if n is Dictionary else J.g(n, "node")))
		pass
	if (J.is_finite_((n.get("cr") if n is Dictionary else J.g(n, "cr"))) and J.gt((n.get("cr") if n is Dictionary else J.g(n, "cr")), 0.0)):
		if o is Dictionary: o["cr"] = J.m_floor((n.get("cr") if n is Dictionary else J.g(n, "cr")))
		else: J.sk(o, "cr", J.m_floor((n.get("cr") if n is Dictionary else J.g(n, "cr"))))
		pass
	if (J.t((n.get("lr") if n is Dictionary else J.g(n, "lr"))) and J.t((o.get("node") if o is Dictionary else J.g(o, "node")))):
		if o is Dictionary: o["lr"] = 1.0
		else: J.sk(o, "lr", 1.0)
		pass
	if (J.t((n.get("sg") if n is Dictionary else J.g(n, "sg"))) and J.t((o.get("node") if o is Dictionary else J.g(o, "node")))):
		if o is Dictionary: o["sg"] = 1.0
		else: J.sk(o, "sg", 1.0)
		pass
	if (J.eq(J.typeof_((n.get("pv") if n is Dictionary else J.g(n, "pv"))), "string") and J.t(J.gi(L_GameVillages.VILLAGES, (n.get("pv") if n is Dictionary else J.g(n, "pv"))))):
		if o is Dictionary: o["pv"] = (n.get("pv") if n is Dictionary else J.g(n, "pv"))
		else: J.sk(o, "pv", (n.get("pv") if n is Dictionary else J.g(n, "pv")))
		pass
	if J.t((n.get("ch") if n is Dictionary else J.g(n, "ch"))):
		if o is Dictionary: o["ch"] = 1.0
		else: J.sk(o, "ch", 1.0)
		pass
	if (J.eq(J.typeof_((n.get("ap") if n is Dictionary else J.g(n, "ap"))), "string") and J.t(L_GamePhasesTown.cleanNick((n.get("ap") if n is Dictionary else J.g(n, "ap"))))):
		if o is Dictionary: o["ap"] = L_GamePhasesTown.cleanNick((n.get("ap") if n is Dictionary else J.g(n, "ap")))
		else: J.sk(o, "ap", L_GamePhasesTown.cleanNick((n.get("ap") if n is Dictionary else J.g(n, "ap"))))
		pass
	if ((((J.t((n.get("pw") if n is Dictionary else J.g(n, "pw"))) and J.eq(J.typeof_((n.get("pw") if n is Dictionary else J.g(n, "pw"))), "object")) and J.is_finite_(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "w"))) and J.is_finite_(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "n"))) and J.gt(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "n"), 0.0)):
		if o is Dictionary: o["pw"] = {"w": J.m_max_v([0.0, J.m_floor(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "w"))]), "n": L_GameData.clamp_(J.m_floor(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "n")), 1.0, SPK_VIL_WK)}
		else: J.sk(o, "pw", {"w": J.m_max_v([0.0, J.m_floor(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "w"))]), "n": L_GameData.clamp_(J.m_floor(J.g((n.get("pw") if n is Dictionary else J.g(n, "pw")), "n")), 1.0, SPK_VIL_WK)})
		pass

static func spkPitFix(p = null, o = null):
	if J.call_static("Array", "isArray", [(p.get("nem") if p is Dictionary else J.g(p, "nem"))]):
		var _f1 = func(x = null):
			return (J.eq(J.typeof_((x.get("kind") if x is Dictionary else J.g(x, "kind"))), "string") if J.t((J.eq(J.typeof_((x.get("name") if x is Dictionary else J.g(x, "name"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x)) else (J.eq(J.typeof_((x.get("name") if x is Dictionary else J.g(x, "name"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x))
		var _f2 = func(x_1 = null):
			var _t3 = J.mc_slice(L_GamePhasesTown.cleanText((x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name"))), 0.0, 40.0)
			var _f4 = func(y = null):
				return J.eq(J.typeof_(y), "string")
			return {"name": (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "Nameless"), "kind": (x_1.get("kind") if x_1 is Dictionary else J.g(x_1, "kind")), "trait": ((x_1.get("trait") if x_1 is Dictionary else J.g(x_1, "trait")) if J.t(J.gi(L_GameSkillsMarket.TRAITS, (x_1.get("trait") if x_1 is Dictionary else J.g(x_1, "trait")))) else ""), "lvl": L_GameData.clamp_(J.m_floor((J.n((x_1.get("lvl") if x_1 is Dictionary else J.g(x_1, "lvl"))) if J.t(J.n((x_1.get("lvl") if x_1 is Dictionary else J.g(x_1, "lvl")))) else 1.0)), 1.0, 999.0), "w": L_GameData.clamp_(J.m_floor((J.n((x_1.get("w") if x_1 is Dictionary else J.g(x_1, "w"))) if J.t(J.n((x_1.get("w") if x_1 is Dictionary else J.g(x_1, "w")))) else 0.0)), 0.0, (J.n(SPK_PIT_NEM_W) - 1.0)), "g": L_GameData.clamp_(J.m_floor((J.n((x_1.get("g") if x_1 is Dictionary else J.g(x_1, "g"))) if J.t(J.n((x_1.get("g") if x_1 is Dictionary else J.g(x_1, "g")))) else 0.0)), 0.0, (J.n(L_GameData.GATE_N) - 1.0)), "v": (J.mc_slice(J.mc_filter(J.mc_map(J.mc_filter((x_1.get("v") if x_1 is Dictionary else J.g(x_1, "v")), _f4), J.fv(L_GamePhasesTown.cleanNick)), J.builtin("Boolean")), 0.0, L_GameNemesis.NEM_VMAX) if J.call_static("Array", "isArray", [(x_1.get("v") if x_1 is Dictionary else J.g(x_1, "v"))]) else [])}
		var L_ = J.mc_map(J.mc_slice(J.mc_filter((p.get("nem") if p is Dictionary else J.g(p, "nem")), _f1), 0.0, SPK_PIT_NEM_MAX), _f2)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			if o is Dictionary: o["nem"] = L_
			else: J.sk(o, "nem", L_)
			pass
		pass
	if J.t((p.get("take") if p is Dictionary else J.g(p, "take"))):
		if o is Dictionary: o["take"] = 1.0
		else: J.sk(o, "take", 1.0)
		pass
	var _f5 = func(x_2 = null):
		return J.call_static("Number", "isInteger", [x_2])
	if ((J.call_static("Array", "isArray", [(p.get("fd") if p is Dictionary else J.g(p, "fd"))]) and (J.length_((p.get("fd") if p is Dictionary else J.g(p, "fd"))) > 1.0)) and J.mc_every((p.get("fd") if p is Dictionary else J.g(p, "fd")), _f5)):
		if o is Dictionary: o["fd"] = J.mc_slice((p.get("fd") if p is Dictionary else J.g(p, "fd")), 0.0, 4.0)
		else: J.sk(o, "fd", J.mc_slice((p.get("fd") if p is Dictionary else J.g(p, "fd")), 0.0, 4.0))
		pass

static func spkSiteFix(s = null, t = null):
	if (J.call_static("Array", "isArray", [(s.get("b") if s is Dictionary else J.g(s, "b"))]) and J.t((t.get("fresh") if t is Dictionary else J.g(t, "fresh")))):
		var _f1 = func(x = null):
			var _f2 = func(D_ = null):
				var _f3 = func(m = null):
					return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (x.get("k") if x is Dictionary else J.g(x, "k")))
				return J.mc_some((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f3)
			return (J.mc_some(L_GameData.DUNGEONS, _f2) if J.t((J.eq(J.typeof_((x.get("k") if x is Dictionary else J.g(x, "k"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x)) else (J.eq(J.typeof_((x.get("k") if x is Dictionary else J.g(x, "k"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x))
		var _f4 = func(x_1 = null):
			return ({"k": (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k")), "cd": (x_1.get("cd") if x_1 is Dictionary else J.g(x_1, "cd"))} if (J.t((x_1.get("cd") if x_1 is Dictionary else J.g(x_1, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (x_1.get("cd") if x_1 is Dictionary else J.g(x_1, "cd"))))) else {"k": (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))})
		var b = J.mc_map(J.mc_slice(J.mc_filter((s.get("b") if s is Dictionary else J.g(s, "b")), _f1), 0.0, (L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0))), _f4)
		if J.t((float(b.size()) if b is Array else J.length_(b))):
			if t is Dictionary: t["b"] = b
			else: J.sk(t, "b", b)
			pass
		pass

