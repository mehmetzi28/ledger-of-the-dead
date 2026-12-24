# Translated from src/groups/pit-and-crypt.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_PitAndCrypt
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func(s = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs4 = J.exc_save()
			var _rv5 = L_UiView.trText(s)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv5
		var tr_ = _f3
		var _f6 = func():
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}]))
			if not J.t(L_GamePhasesTown.townOpen()):
				if L_GameData.S is Dictionary: L_GameData.S["gate"] = J.call_static("Object", "assign", [((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate")) if J.t((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate"))) else {}), {}])
				else: J.sk(L_GameData.S, "gate", J.call_static("Object", "assign", [((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate")) if J.t((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate"))) else {}), {}]))
				pass
		var open = _f6
	J.fcall(_f1, [])
	var _f64 = func():
		var _d65 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d65.get("test") if _d65 is Dictionary else J.g(_d65, "test"))
		var ok_1 = (_d65.get("ok") if _d65 is Dictionary else J.g(_d65, "ok"))
		var eq_1 = (_d65.get("eq") if _d65 is Dictionary else J.g(_d65, "eq"))
		var _near_1 = (_d65.get("near") if _d65 is Dictionary else J.g(_d65, "near"))
		var fresh_1 = (_d65.get("fresh") if _d65 is Dictionary else J.g(_d65, "fresh"))
		var mkMinion_1 = (_d65.get("mkMinion") if _d65 is Dictionary else J.g(_d65, "mkMinion"))
		var renderAll_1 = (_d65.get("renderAll") if _d65 is Dictionary else J.g(_d65, "renderAll"))
		var invariants_1 = (_d65.get("invariants") if _d65 is Dictionary else J.g(_d65, "invariants"))
		var cdx_1 = (_d65.get("cdx") if _d65 is Dictionary else J.g(_d65, "cdx"))
		var _f66 = func(s_1 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs67 = J.exc_save()
			var _rv68 = L_UiView.trText(s_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv68
		var tr_1 = _f66
		var _f69 = func(lvl = null):
			J.fcall(fresh_1, [(lvl if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}]))
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 500.0
			else: J.sk(L_GameData.S, "dust", 500.0)
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
			var _t70 = L_GamePhasesTown.townOpen()
			return (L_GameCrypt.cryptOpen() if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)
		var open_1 = _f69
		var _f71 = func(o = null):
			var m_9 = J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"lvl": 30.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}, (o if (o is Array or o is Dictionary or (o and o == o)) else {})])])
			var _f72 = func(x_3 = null):
				return (not J.eq(x_3, m_9))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f72)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f72))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_9)
			return m_9
		var res = _f71
	J.fcall(_f64, [])

static var _RE0 = J.re(" the (Paladin|Ranger|Priest|Rogue)$", "")
static var _RE1 = J.re("Pit of spikes takes", "")
static var _RE2 = J.re("disarms the Pit of spikes", "")
static var _RE3 = J.re("Grave-gas", "")
static var _RE4 = J.re("haunt", "")
static var _RE5 = J.re("exorcist silences", "")
static var _RE6 = J.re("^Treasure room", "")
