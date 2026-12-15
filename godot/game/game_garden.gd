# Translated from src/game-garden.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameGarden
extends RefCounted

static var GARDEN_ON = null
static var GARDEN_ROT = null
static var GARDEN_SALT_MAX = null
static var GARDEN_MEAL = null
static var GARDEN_BLOOD = null
static var GRAFT_TRO = null
static var GRAFT_K = null
static var GARDEN_CH = null
static var GARDEN_RISE = null
static var GARDEN_RAISING = null

static func _top():
	GARDEN_ON = true
	GARDEN_ROT = 8.0
	GARDEN_SALT_MAX = 3.0
	GARDEN_MEAL = 50.0
	GARDEN_BLOOD = 3.0
	GRAFT_TRO = 3.0
	GRAFT_K = 0.6
	GARDEN_CH = [10.0, 20.0, 30.0]
	GARDEN_RISE = null
	GARDEN_RAISING = 0.0
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("gardenRaised"), 20.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("overripe"), 1.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("graftRaised"), 10.0)
	var _f4 = func(_p0 = null):
		var id = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k in J.keys(b):
			J.si(b, k, J.m_max_v([J.gi(b, k), J.m_round((J.n(J.gi(b, k)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id, r)
		var t = {"id": id, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id, t)
	J.mc_forEach([["gd_thumb", "Green Thumb", "Raise twenty bodies from the grave garden.", _f1, {"xpp": 4.0}, 3.0], ["gd_ripe", "Over-Ripe", "Let a body rot in the grave garden.", _f2, {"goldp": 2.0}, 2.0], ["gd_fruit", "Strange Fruit", "Raise ten grafted bodies.", _f3, {"mpow": 4.0}, 4.0]], _f4)
	var _f5 = func():
		var _t6 = (gardenOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t7 = ((J.length_(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])) > 0.0) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		return ((not J.t(J.length_(gardenL()))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "garden", "t": "The grave garden", "m": "The Embalmery has a garden. Plant a kept body in a plot and let it grow: after three days it rises higher, after five a whole stage higher. Past a week it rots. Fertilizers and grafts change what comes up.", "when": _f5})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["garden"] = ["sys", "town"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "garden", ["sys", "town"])

static func gardenOpen():
	return (J.ge(L_GamePhasesTown.bl("embalm"), 1.0) if (GARDEN_ON is Array or GARDEN_ON is Dictionary or (GARDEN_ON and GARDEN_ON == GARDEN_ON)) else GARDEN_ON)

static func gardenPlots():
	return (J.add(1.0, L_GamePhasesTown.bl("embalm")) if J.t(gardenOpen()) else 0.0)

static func gardenL():
	return ((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")) if J.call_static("Array", "isArray", [(L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden"))]) else [])

static func gDays(p = null):
	return J.m_max_v([0.0, (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0))])

static func gRotAt(p = null):
	return J.add(GARDEN_ROT, J.m_min_v([GARDEN_SALT_MAX, J.bor((J.g((p.get("f") if p is Dictionary else J.g(p, "f")), "salt") if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else (p.get("f") if p is Dictionary else J.g(p, "f"))), 0.0)]))

static func gRotten(p = null):
	var _t1 = (not J.t(L_GamePantheon.iceHouse()))
	return (J.ge(gDays(p), gRotAt(p)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func gGrowth(p = null):
	var d = gDays(p)
	var dg = J.add(J.add(J.add(d, L_GameWx.wxGarden(d)), L_GameStory.stGardenDay(p)), L_GamePantheon.godGarden())
	var f = ((p.get("f") if p is Dictionary else J.g(p, "f")) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else {})
	var lv = 0.0
	var st = 0.0
	var ch = (GARDEN_CH[0] if GARDEN_CH is Array and GARDEN_CH.size() > 0 else J.gi(GARDEN_CH, 0.0))
	if J.ge(dg, 5.0):
		lv = 2.0
		st = 1.0
		ch = (GARDEN_CH[2] if GARDEN_CH is Array and GARDEN_CH.size() > 2 else J.gi(GARDEN_CH, 2.0))
		pass
	else:
		if J.ge(dg, 3.0):
			lv = (J.n(dg) - 2.0)
			ch = (GARDEN_CH[1] if GARDEN_CH is Array and GARDEN_CH.size() > 1 else J.gi(GARDEN_CH, 1.0))
			pass
	if J.t((f.get("meal") if f is Dictionary else J.g(f, "meal"))):
		lv = J.n(lv) + 1.0
		pass
	if J.t((f.get("moon") if f is Dictionary else J.g(f, "moon"))):
		st = J.n(st) + 1.0
		pass
	return {"d": d, "lv": lv, "st": J.m_min_v([2.0, st]), "ch": ch, "rot": gRotten(p)}

static func plant(i = null):
	var x = J.gi(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), i)
	if ((((not J.t(gardenOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (x is Array or x is Dictionary or (x and x == x))) or not J.t((x.get("c") if x is Dictionary else J.g(x, "c")))) or J.ge(J.length_(gardenL()), gardenPlots())):
		return false
		pass
	J.mc_splice((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), i, 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["garden"] = J.mc_concat(gardenL(), [{"c": (x.get("c") if x is Dictionary else J.g(x, "c")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}])
	else: J.sk(L_GameData.S, "garden", J.mc_concat(gardenL(), [{"c": (x.get("c") if x is Dictionary else J.g(x, "c")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}]))
	L_GamePlayer.tally("planted")
	return true

static func menderTrophies():
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t4 = ((J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) > 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t5 = _t4
		if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
			var _t6 = L_GameWorkshop.kindInfo(J.mc_replace(k, _RE0, ""))
			_t5 = J.eq(J.g((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else {}), "role"), "mender")
		return _t5
	return J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1)

static func fertCan(p = null, k = null):
	if ((not (p is Array or p is Dictionary or (p and p == p)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(gardenOpen())):
		return false
		pass
	var f = ((p.get("f") if p is Dictionary else J.g(p, "f")) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else {})
	if (k is String and k == "meal"):
		return (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), GARDEN_MEAL) if J.t((not J.t((f.get("meal") if f is Dictionary else J.g(f, "meal"))))) else (not J.t((f.get("meal") if f is Dictionary else J.g(f, "meal")))))
		pass
	if (k is String and k == "salt"):
		return (J.gt(((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")) if J.t((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts"))) else 0.0), 0.0) if J.t(J.lt(J.bor((f.get("salt") if f is Dictionary else J.g(f, "salt")), 0.0), GARDEN_SALT_MAX)) else J.lt(J.bor((f.get("salt") if f is Dictionary else J.g(f, "salt")), 0.0), GARDEN_SALT_MAX))
		pass
	if (k is String and k == "blood"):
		var _f1 = func(a = null, x = null):
			return J.add(a, J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x), 0.0))
		return (J.ge(J.mc_reduce(menderTrophies(), _f1, 0.0), GARDEN_BLOOD) if J.t((not J.t((f.get("blood") if f is Dictionary else J.g(f, "blood"))))) else (not J.t((f.get("blood") if f is Dictionary else J.g(f, "blood")))))
		pass
	if (k is String and k == "moon"):
		return (J.eq(L_GameGateRules.omen(), "paletide") if J.t((not J.t((f.get("moon") if f is Dictionary else J.g(f, "moon"))))) else (not J.t((f.get("moon") if f is Dictionary else J.g(f, "moon")))))
		pass
	return L_GamePurse.psFertCan(p, k)

static func fertilize(i = null, k = null):
	var p = J.gi(gardenL(), i)
	if not J.t(fertCan(p, k)):
		return false
		pass
	if p is Dictionary: p["f"] = ((p.get("f") if p is Dictionary else J.g(p, "f")) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else {})
	else: J.sk(p, "f", ((p.get("f") if p is Dictionary else J.g(p, "f")) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else {}))
	if (k is String and k == "meal"):
		var _o1 = L_GameData.S
		var _t2 = (J.n((_o1.get("dust") if _o1 is Dictionary else J.g(_o1, "dust"))) - J.n(GARDEN_MEAL))
		if _o1 is Dictionary: _o1["dust"] = _t2
		else: J.sk(_o1, "dust", _t2)
		J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "meal", 1.0)
		pass
	if (k is String and k == "salt"):
		var _o3 = L_GameData.S
		var _t4 = J.n((_o3.get("salts") if _o3 is Dictionary else J.g(_o3, "salts")))
		if _o3 is Dictionary: _o3["salts"] = _t4 + -1.0
		else: J.sk(_o3, "salts", _t4 + -1.0)
		J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "salt", (J.bor(J.g((p.get("f") if p is Dictionary else J.g(p, "f")), "salt"), 0.0) + 1.0))
		pass
	if (k is String and k == "blood"):
		var n = GARDEN_BLOOD
		var _f5 = func(a = null, b = null):
			return (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), b)) - J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), a)))
		for x in J.iter(J.mc_sort(menderTrophies(), _f5)):
			var t = J.m_min_v([n, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)])
			var _o6 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k7 = x
			var _t8 = (J.n(J.gi(_o6, _k7)) - J.n(t))
			J.si(_o6, _k7, _t8)
			n = (J.n(n) - J.n(t))
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)
				pass
			if not (n is Array or n is Dictionary or (n and n == n)):
				break
				pass
			pass
		J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "blood", 1.0)
		pass
	if (k is String and k == "moon"):
		J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "moon", 1.0)
		pass
	L_GamePurse.psFert(p, k)
	L_GamePlayer.tally("fertilized")
	return true

static func graftOpts(p = null):
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		return (J.ge(J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0), GRAFT_TRO) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(k_1 = null):
		return J.mc_replace(k_1, _RE0, "")
	var _f4 = func(n = null, i = null, a = null):
		var _t5 = J.eq(J.mc_indexOf(a, n), i)
		var _t6 = (J.gi(L_GameKits.KIT_OF, n) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		var _t7 = ((not J.eq(n, J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "base"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		return (L_GameWorkshop.kindInfo(n) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	return ([] if not (p is Array or p is Dictionary or (p and p == p)) else J.mc_filter(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f3), _f4))

static func graft(i = null, kind = null):
	var p = J.gi(gardenL(), i)
	if ((((not (p is Array or p is Dictionary or (p and p == p)) or J.t((p.get("g") if p is Dictionary else J.g(p, "g")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(gardenOpen())) or not J.mc_includes(graftOpts(p), kind)):
		return false
		pass
	var key = (("t:" if J.t(J.g(L_GameWorkshop.kindInfo(kind), "tw")) else "") + J.s(kind))
	var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k2 = key
	var _t3 = (J.n(J.gi(_o1, _k2)) - J.n(GRAFT_TRO))
	J.si(_o1, _k2, _t3)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)
		pass
	if p is Dictionary: p["g"] = kind
	else: J.sk(p, "g", kind)
	L_GamePlayer.tally("grafted")
	return true

static func gardenRaise(i = null):
	var L_ = gardenL()
	var p = J.gi(L_, i)
	if ((not (p is Array or p is Dictionary or (p and p == p)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(gardenOpen())):
		return null
		pass
	var G_ = gGrowth(p)
	var c = J.call_static("Object", "assign", [{"id": ("gdn" + J.s(i)), "tried": false}, (p.get("c") if p is Dictionary else J.g(p, "c"))])
	if c is Dictionary: c["lvl"] = J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add(J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), (G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")))])
	else: J.sk(c, "lvl", J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add(J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), (G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")))]))
	if J.t((G_.get("rot") if G_ is Dictionary else J.g(G_, "rot"))):
		if c is Dictionary: c["cd"] = "rot"
		else: J.sk(c, "cd", "rot")
		pass
	var run0 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var mode0 = (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))
	var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
	var res = null
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"corpses": [c], "events": [], "raised": 0.0, "di": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "enemies": [], "log": []}
	else: J.sk(L_GameData.S, "run", {"corpses": [c], "events": [], "raised": 0.0, "di": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "enemies": [], "log": []})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	var _f1 = func(k = null):
		return (J.gi((p.get("f") if p is Dictionary else J.g(p, "f")), k) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else (p.get("f") if p is Dictionary else J.g(p, "f")))
	var _t2 = J.mc_find(["blood", "moon", "meal", "salt"], _f1)
	GARDEN_RISE = {"st": (G_.get("st") if G_ is Dictionary else J.g(G_, "st")), "blood": (not not (J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) and J.t(J.g((p.get("f") if p is Dictionary else J.g(p, "f")), "blood")))), "g": ((p.get("g") if p is Dictionary else J.g(p, "g")) if J.t((p.get("g") if p is Dictionary else J.g(p, "g"))) else null), "f": (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)}
	GARDEN_RAISING = (G_.get("ch") if G_ is Dictionary else J.g(G_, "ch"))
	var _xs3 = J.exc_save()
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", J.m_max_v([mana, L_GameRuns.raiseCost(c)]))
	pass
	if J.exc == null:
		L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")), false, true)
		pass
		if J.exc == null:
			if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
				var _t4 = J.g((J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0) if J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0)) else {}), "m")
				res = {"ok": J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "raised"), "m": (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null), "minion": (c.get("minion") if c is Dictionary else J.g(c, "minion"))}
				pass
			pass
	GARDEN_RISE = null
	GARDEN_RAISING = 0.0
	if L_GameData.S is Dictionary: L_GameData.S["run"] = run0
	else: J.sk(L_GameData.S, "run", run0)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = mode0
	else: J.sk(L_GameData.S, "mode", mode0)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", mana)
	J.exc_restore(_xs3)
	if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
		J.mc_splice(L_, i, 1.0)
		if ((res is Array or res is Dictionary or (res and res == res)) and J.t((res.get("ok") if res is Dictionary else J.g(res, "ok")))):
			L_GamePlayer.tally("gardenRaised")
			if J.t((p.get("g") if p is Dictionary else J.g(p, "g"))):
				L_GamePlayer.tally("graftRaised")
				pass
			if J.ge(L_GameLines.lineN(((c.get("base") if c is Dictionary else J.g(c, "base")) if J.t((c.get("base") if c is Dictionary else J.g(c, "base"))) else (c.get("name") if c is Dictionary else J.g(c, "name")))), 3.0):
				L_GamePantheon.deedAt("lines", "garden")
				pass
			L_GamePantheon.vowSpoke("raise")
			pass
		pass
	return res

static func gardenRise(m = null):
	var R = GARDEN_RISE
	if (not (R is Array or R is Dictionary or (R and R == R)) or not (m is Array or m is Dictionary or (m and m == m))):
		return null
		pass
	var s = 0.0
	var _first1 = true
	while true:
		if not _first1:
			s = J.n(s) + 1.0
			pass
		_first1 = false
		if not ((J.lt(s, (R.get("st") if R is Dictionary else J.g(R, "st"))) and J.lt(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), L_GameSkillsMarket.STAGE_MAX))):
			break
		if m is Dictionary: m["stage"] = J.add(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 1.0)
		else: J.sk(m, "stage", J.add(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 1.0))
		var t = L_GameSkillsMarket.rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits")))
		if (t is Array or t is Dictionary or (t and t == t)):
			J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), t)
			pass
		pass
	if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))):
		if m is Dictionary: m["lvl0"] = (J.n((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))) - J.n(J.gi(L_GameSkillsMarket.EVOLVE_AT, (m.get("stage") if m is Dictionary else J.g(m, "stage")))))
		else: J.sk(m, "lvl0", (J.n((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))) - J.n(J.gi(L_GameSkillsMarket.EVOLVE_AT, (m.get("stage") if m is Dictionary else J.g(m, "stage"))))))
		pass
	if (J.t((R.get("blood") if R is Dictionary else J.g(R, "blood"))) and not J.mc_includes((m.get("traits") if m is Dictionary else J.g(m, "traits")), "warded")):
		J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), "warded")
		pass
	if J.t((R.get("g") if R is Dictionary else J.g(R, "g"))):
		if m is Dictionary: m["graft"] = (R.get("g") if R is Dictionary else J.g(R, "g"))
		else: J.sk(m, "graft", (R.get("g") if R is Dictionary else J.g(R, "g")))
		pass

static func graftV(m = null, k = null):
	return (GRAFT_K if ((((GARDEN_ON is Array or GARDEN_ON is Dictionary or (GARDEN_ON and GARDEN_ON == GARDEN_ON)) and (m is Array or m is Dictionary or (m and m == m))) and J.t((m.get("graft") if m is Dictionary else J.g(m, "graft")))) and J.eq(J.gi(L_GameKits.KIT_OF, (m.get("graft") if m is Dictionary else J.g(m, "graft"))), k)) else 0.0)

static func graftKits(m = null):
	return ([J.gi(L_GameKits.KIT_OF, (m.get("graft") if m is Dictionary else J.g(m, "graft")))] if ((((GARDEN_ON is Array or GARDEN_ON is Dictionary or (GARDEN_ON and GARDEN_ON == GARDEN_ON)) and (m is Array or m is Dictionary or (m and m == m))) and J.t((m.get("graft") if m is Dictionary else J.g(m, "graft")))) and J.t(J.gi(L_GameKits.KIT_OF, (m.get("graft") if m is Dictionary else J.g(m, "graft"))))) else [])

static func gardenDawn():
	L_GameMarks.mkHeraldDawn()
	if (J.t(L_GameWx.wxK("garden", "age")) and J.t(J.length_(gardenL()))):
		var _f1 = func(p = null):
			if p is Dictionary: p["d"] = (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0)
			else: J.sk(p, "d", (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0))
		J.mc_forEach(gardenL(), _f1)
		L_GamePlayer.tally("wxGardenAge")
		pass
	for p_1 in J.iter(gardenL()):
		if (J.t(gRotten(p_1)) and not J.t((p_1.get("rot") if p_1 is Dictionary else J.g(p_1, "rot")))):
			if p_1 is Dictionary: p_1["rot"] = 1.0
			else: J.sk(p_1, "rot", 1.0)
			L_GamePlayer.tally("overripe")
			L_GamePlayer.notify((J.s(J.g((p_1.get("c") if p_1 is Dictionary else J.g(p_1, "c")), "name")) + " has gone over-ripe in the grave garden: it will rise Rotten."), "bad")
			pass
		pass

static func gardenFix(g = null):
	if J.has_key(g, "garden"):
		var _f1 = func(p = null):
			var _t2 = ((p.get("c") if p is Dictionary else J.g(p, "c")) if J.t((J.eq(J.typeof_(p), "object") if (p is Array or p is Dictionary or (p and p == p)) else p)) else (J.eq(J.typeof_(p), "object") if (p is Array or p is Dictionary or (p and p == p)) else p))
			return (J.eq(J.typeof_(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "name")), "string") if J.t((J.eq(J.typeof_((p.get("c") if p is Dictionary else J.g(p, "c"))), "object") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq(J.typeof_((p.get("c") if p is Dictionary else J.g(p, "c"))), "object") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		var _f3 = func(p_1 = null):
			var f = ((p_1.get("f") if p_1 is Dictionary else J.g(p_1, "f")) if (J.t((p_1.get("f") if p_1 is Dictionary else J.g(p_1, "f"))) and J.eq(J.typeof_((p_1.get("f") if p_1 is Dictionary else J.g(p_1, "f"))), "object")) else {})
			var o = {"c": (p_1.get("c") if p_1 is Dictionary else J.g(p_1, "c")), "d": J.bor((p_1.get("d") if p_1 is Dictionary else J.g(p_1, "d")), 0.0), "f": {}}
			if J.t((f.get("meal") if f is Dictionary else J.g(f, "meal"))):
				J.sk((o.get("f") if o is Dictionary else J.g(o, "f")), "meal", 1.0)
				pass
			if J.gt((f.get("salt") if f is Dictionary else J.g(f, "salt")), 0.0):
				J.sk((o.get("f") if o is Dictionary else J.g(o, "f")), "salt", J.m_min_v([GARDEN_SALT_MAX, J.bor((f.get("salt") if f is Dictionary else J.g(f, "salt")), 0.0)]))
				pass
			if J.t((f.get("blood") if f is Dictionary else J.g(f, "blood"))):
				J.sk((o.get("f") if o is Dictionary else J.g(o, "f")), "blood", 1.0)
				pass
			if J.t((f.get("moon") if f is Dictionary else J.g(f, "moon"))):
				J.sk((o.get("f") if o is Dictionary else J.g(o, "f")), "moon", 1.0)
				pass
			if J.t((f.get("ess") if f is Dictionary else J.g(f, "ess"))):
				J.sk((o.get("f") if o is Dictionary else J.g(o, "f")), "ess", 1.0)
				pass
			if (J.t((p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g"))) and J.t(J.gi(L_GameKits.KIT_OF, (p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g"))))):
				if o is Dictionary: o["g"] = (p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g"))
				else: J.sk(o, "g", (p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g")))
				pass
			if J.t((p_1.get("rot") if p_1 is Dictionary else J.g(p_1, "rot"))):
				if o is Dictionary: o["rot"] = 1.0
				else: J.sk(o, "rot", 1.0)
				pass
			return o
		if g is Dictionary: g["garden"] = J.mc_map(J.mc_slice(J.mc_filter(((g.get("garden") if g is Dictionary else J.g(g, "garden")) if J.call_static("Array", "isArray", [(g.get("garden") if g is Dictionary else J.g(g, "garden"))]) else []), _f1), 0.0, 6.0), _f3)
		else: J.sk(g, "garden", J.mc_map(J.mc_slice(J.mc_filter(((g.get("garden") if g is Dictionary else J.g(g, "garden")) if J.call_static("Array", "isArray", [(g.get("garden") if g is Dictionary else J.g(g, "garden"))]) else []), _f1), 0.0, 6.0), _f3))
		pass
	for m in J.iter(J.mc_concat(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else []), ((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else []))):
		if (((m is Array or m is Dictionary or (m and m == m)) and J.has_key(m, "graft")) and not J.t(J.gi(L_GameKits.KIT_OF, (m.get("graft") if m is Dictionary else J.g(m, "graft"))))):
			J.del(m, "graft")
			pass
		pass

static var _RE0 = J.re("^t:", "")
