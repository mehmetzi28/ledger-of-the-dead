# Translated from src/game-modes.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameModes
extends RefCounted

static var CUSTOM_KEYS = null
static var CUSTOM_IDS = null
static var CUSTOM_PRESETS = null
static var NG_MODES = null
static var IRON_TITLES = null

static func _top():
	CUSTOM_KEYS = {"foeHp": [50.0, 200.0, 10.0, "Foe HP"], "foeAtk": [50.0, 200.0, 10.0, "Foe attack"], "raise": [50.0, 150.0, 10.0, "Raise chance"], "gold": [50.0, 200.0, 10.0, "Gold"], "siege": [0.0, 150.0, 10.0, "Siege frequency"]}
	CUSTOM_IDS = J.call_static("Object", "keys", [CUSTOM_KEYS])
	CUSTOM_PRESETS = J.data("game_modes", "CUSTOM_PRESETS")
	NG_MODES = {"normal": {"name": "Normal", "desc": "The game as it is meant: every rule as written."}, "iron": {"name": "Ironman", "desc": "One life for the run: no Instant Retry and no save slots. A lost room costs the whole run's spoils and one minion that fell in it shatters. Cannot be turned off."}, "story": (CUSTOM_PRESETS.get("story") if CUSTOM_PRESETS is Dictionary else J.g(CUSTOM_PRESETS, "story")), "hardened": (CUSTOM_PRESETS.get("hardened") if CUSTOM_PRESETS is Dictionary else J.g(CUSTOM_PRESETS, "hardened")), "custom": {"name": "Custom", "desc": "Set foe HP and attack, raise chance, gold and siege frequency yourself. Easing any of them marks the save Custom: no titles."}, "code": {"name": "Challenge code", "desc": "The same valley as everyone who plays this code: the same dawns, curses, market stock and rooms, day by day. The code carries its own rules."}}
	IRON_TITLES = ["i_keeper", "i_book", "i_climb"]

static func custOf():
	return ((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")) if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")))) and J.eq(J.typeof_((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))), "object")) else null)

static func custK(k = null):
	var c = custOf()
	return (J.div(J.n(J.gi(c, k)), 100.0) if ((c is Array or c is Dictionary or (c and c == c)) and J.is_finite_(J.gi(c, k))) else 1.0)

static func custEasy(c = null):
	c = (custOf() if (c == null) else c)
	var _t3 = (not not (c is Array or c is Dictionary or (c and c == c)))
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _t4 = ((J.lt((c.get("foeHp") if c is Dictionary else J.g(c, "foeHp")), 100.0) or J.lt((c.get("foeAtk") if c is Dictionary else J.g(c, "foeAtk")), 100.0)) if J.t((J.lt((c.get("foeHp") if c is Dictionary else J.g(c, "foeHp")), 100.0) or J.lt((c.get("foeAtk") if c is Dictionary else J.g(c, "foeAtk")), 100.0))) else J.gt((c.get("raise") if c is Dictionary else J.g(c, "raise")), 100.0))
		_t3 = ((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else J.gt(J.g(c, "gold"), 100.0)) if J.t((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else J.gt(J.g(c, "gold"), 100.0))) else J.lt((c.get("siege") if c is Dictionary else J.g(c, "siege")), 100.0))
	return _t3

static func custClamp(c = null):
	var _f1 = func(k = null):
		var _d2 = J.gi(CUSTOM_KEYS, k)
		var lo = (_d2[0] if _d2 is Array and _d2.size() > 0 else J.gi(_d2, 0.0))
		var hi = (_d2[1] if _d2 is Array and _d2.size() > 1 else J.gi(_d2, 1.0))
		var st = (_d2[2] if _d2 is Array and _d2.size() > 2 else J.gi(_d2, 2.0))
		var v = (J.m_round(J.div(J.n(L_GamePlayer.num((J.gi(c, k) if (c is Array or c is Dictionary or (c and c == c)) else c), 100.0)), J.n(st))) * J.n(st))
		if (((k is String and k == "siege") and J.gt(v, 0.0)) and J.lt(v, 50.0)):
			v = 50.0
			pass
		return [k, L_GameData.clamp_(v, lo, hi)]
	return J.call_static("Object", "fromEntries", [J.mc_map(CUSTOM_IDS, _f1)])

static func custNorm(c = null):
	var _f1 = func(k = null):
		return J.eq(J.gi(c, k), 100.0)
	return J.mc_every(CUSTOM_IDS, _f1)

static func ironOn():
	return (not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron")))))

# An Ironman fall stays: it is saved on the defeat page, so quitting there does not bring back the town before the run.
static func fallKept() -> bool:
	return ironOn() and L_GameData.S.get("mode") == "defeat" and not J.t(J.g(L_GameData.S.get("run"), "siege"))

static func newGameMode(mode = null, custom = null):
	L_GamePlayer.newGame()
	if (mode is String and mode == "iron"):
		if L_GameData.S is Dictionary: L_GameData.S["iron"] = true
		else: J.sk(L_GameData.S, "iron", true)
		if L_GameData.S is Dictionary: L_GameData.S["ironDeaths"] = 0.0
		else: J.sk(L_GameData.S, "ironDeaths", 0.0)
		pass
	var c = (custClamp(custom) if (mode is String and mode == "custom") else (custClamp(J.g(J.gi(CUSTOM_PRESETS, mode), "c")) if J.t(J.gi(CUSTOM_PRESETS, mode)) else null))
	if ((c is Array or c is Dictionary or (c and c == c)) and not J.t(custNorm(c))):
		if L_GameData.S is Dictionary: L_GameData.S["custom"] = c
		else: J.sk(L_GameData.S, "custom", c)
		pass
	if J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))):
		L_GamePlayer.notify("Ironman: one life for each run. There is no Retry, and a fall costs the run's spoils and one of the fallen.", "bad")
		pass
	if J.t(custEasy()):
		L_GamePlayer.notify("Custom difficulty: titles are not earned in this game.", "")
		pass
	return true

static func ironFall(r = null):
	if (((not J.t(ironOn()) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		return null
	if L_GameData.S is Dictionary: L_GameData.S["ironDeaths"] = (J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0) + 1.0)
	else: J.sk(L_GameData.S, "ironDeaths", (J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0) + 1.0))
	var lost = []
	var g = J.m_min_v([J.g(L_GameData.S, "gold"), ((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0)])
	if J.gt(g, 0.0):
		var _o1 = L_GameData.S
		var _t2 = (J.n(J.g(_o1, "gold")) - J.n(g))
		J.sk_acc(_o1, "gold", _t2)
		J.mc_push(lost, (J.s(g) + " gold"))
		pass
	var tn = 0.0
	for k in J.keys(((r.get("trTot") if r is Dictionary else J.g(r, "trTot")) if J.t((r.get("trTot") if r is Dictionary else J.g(r, "trTot"))) else {})):
		var n = J.m_min_v([(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), J.gi((r.get("trTot") if r is Dictionary else J.g(r, "trTot")), k)])
		if J.gt(n, 0.0):
			var _o3 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k4 = k
			var _t5 = (J.n(J.gi(_o3, _k4)) - J.n(n))
			J.si(_o3, _k4, _t5)
			tn = J.add(tn, n)
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
				pass
			pass
		pass
	if (tn is Array or tn is Dictionary or (tn and tn == tn)):
		J.mc_push(lost, (J.s(tn) + " trophies"))
		pass
	var _f6 = func(u = null):
		var _f7 = func(it = null):
			return J.eq((it.get("u") if it is Dictionary else J.g(it, "u")), u)
		return J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f7)
	var items = J.mc_filter(J.mc_map(((r.get("spoils") if r is Dictionary else J.g(r, "spoils")) if J.t((r.get("spoils") if r is Dictionary else J.g(r, "spoils"))) else []), _f6), J.builtin("Boolean"))
	if J.t((float(items.size()) if items is Array else J.length_(items))):
		var _f8 = func(it_1 = null):
			return (not J.mc_includes(items, it_1))
		if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f8)
		else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f8))
		J.mc_push(lost, (((J.s((float(items.size()) if items is Array else J.length_(items))) + " piece") + ("s" if ((float(items.size()) if items is Array else J.length_(items)) > 1.0) else "")) + " of gear"))
		pass
	var _f9 = func(m = null):
		var _t10 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t(J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
	var down = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f9)
	if J.t((float(down.size()) if down is Array else J.length_(down))):
		var m_1 = J.gi(down, J.m_floor((J.m_random() * (float(down.size()) if down is Array else J.length_(down)))))
		if J.t(L_GameWorkshop.consBreak(m_1, r)):
			J.mc_push(lost, (J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + ", who broke"))
			pass
		else:
			L_GameRuns.returnGear(m_1)
			var _f11 = func(x = null):
				return (not J.eq(x, m_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f11)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f11))
			L_GamePhasesTown.memorialize(m_1, ({"f": (r.get("tw") if r is Dictionary else J.g(r, "tw"))} if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ({"rd": (r.get("rift") if r is Dictionary else J.g(r, "rift"))} if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else {"g": (r.get("di") if r is Dictionary else J.g(r, "di"))})))
			J.mc_push(lost, (J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + ", who shattered"))
			J.fcall(L_GameRuns.log_, [(J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + " shatters as you fall. Ironman takes one of the fallen."), "bad"])
			pass
		pass
	if r is Dictionary: r["ironLost"] = lost
	else: J.sk(r, "ironLost", lost)
	if J.t((float(lost.size()) if lost is Array else J.length_(lost))):
		L_GamePlayer.notify((("Ironman: the fall costs " + J.mc_join(lost, ", ")) + "."), "bad")
		pass

static func modesFix(g = null):
	if J.t((g.get("iron") if g is Dictionary else J.g(g, "iron"))):
		if g is Dictionary: g["iron"] = true
		else: J.sk(g, "iron", true)
		if g is Dictionary: g["ironDeaths"] = J.m_max_v([0.0, J.m_floor(L_GamePlayer.num((g.get("ironDeaths") if g is Dictionary else J.g(g, "ironDeaths")), 0.0))])
		else: J.sk(g, "ironDeaths", J.m_max_v([0.0, J.m_floor(L_GamePlayer.num((g.get("ironDeaths") if g is Dictionary else J.g(g, "ironDeaths")), 0.0))]))
		pass
	else:
		J.del(g, "iron")
		J.del(g, "ironDeaths")
		pass
	if J.has_key(g, "custom"):
		var c = (custClamp((g.get("custom") if g is Dictionary else J.g(g, "custom"))) if (J.t((g.get("custom") if g is Dictionary else J.g(g, "custom"))) and J.eq(J.typeof_((g.get("custom") if g is Dictionary else J.g(g, "custom"))), "object")) else null)
		if ((c is Array or c is Dictionary or (c and c == c)) and not J.t(custNorm(c))):
			if g is Dictionary: g["custom"] = L_GameNemesis.keepOrder((g.get("custom") if g is Dictionary else J.g(g, "custom")), c)
			else: J.sk(g, "custom", L_GameNemesis.keepOrder((g.get("custom") if g is Dictionary else J.g(g, "custom")), c))
			pass
		else:
			J.del(g, "custom")
			pass
		pass

static func modeLabel(d = null):
	var t = []
	if ((d is Array or d is Dictionary or (d and d == d)) and J.t((d.get("iron") if d is Dictionary else J.g(d, "iron")))):
		J.mc_push(t, ((("Ironman, " + J.s(J.bor((d.get("ironDeaths") if d is Dictionary else J.g(d, "ironDeaths")), 0.0))) + " fall") + ("" if J.eq(J.bor((d.get("ironDeaths") if d is Dictionary else J.g(d, "ironDeaths")), 0.0), 1.0) else "s")))
		pass
	if ((d is Array or d is Dictionary or (d and d == d)) and J.t((d.get("custom") if d is Dictionary else J.g(d, "custom")))):
		var _f1 = func(P_ = null):
			var _f2 = func(k = null):
				return J.eq(J.gi((P_.get("c") if P_ is Dictionary else J.g(P_, "c")), k), J.gi((d.get("custom") if d is Dictionary else J.g(d, "custom")), k))
			return J.mc_every(CUSTOM_IDS, _f2)
		var pr = J.mc_find(J.call_static("Object", "values", [CUSTOM_PRESETS]), _f1)
		J.mc_push(t, ((pr.get("name") if pr is Dictionary else J.g(pr, "name")) if (pr is Array or pr is Dictionary or (pr and pr == pr)) else ("Custom" if J.t(custEasy((d.get("custom") if d is Dictionary else J.g(d, "custom")))) else "Hardened")))
		pass
	return J.mc_join(t, " &middot; ")

