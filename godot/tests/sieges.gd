# Translated from src/groups/sieges.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Sieges
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _f3 = func(lv = null, b = null):
			J.fcall(setLvl, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 20.0)])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b if (b is Array or b is Dictionary or (b and b == b)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b if (b is Array or b is Dictionary or (b and b == b)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GamePhasesTown.siegeTick()
			return (L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))
		var town = _f3
		var _f4 = func():
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
		var dueTonight = _f4
		var _f5 = func():
			var _f6 = func(e = null):
				if e is Dictionary: e["hp"] = 0.0
				else: J.sk(e, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f6)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
		var killWave = _f5
		var _f7 = func(o = null):
			return J.fcall(mkMinion, [J.call_static("Object", "assign", [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0}, o])])
		var cmdr = _f7
		var _f8 = func():
			J.fcall(eq, [J.mc_join([L_GamePhasesTown.SIEGE_BUILT, J.mc_join(L_GamePhasesTown.SIEGE_GAP, "-"), L_GamePhasesTown.SIEGE_WAVES]), "2,7-10,3"])
			J.fcall(ok, [(not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))), "a new game"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0})
			J.fcall(setLvl, [5.0])
			var _t9 = L_GamePhasesTown.townOpen()
			J.fcall(ok, [((not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9), "one level is not enough"])
			L_GamePhasesTown.siegeTick()
			J.fcall(eq, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), 0.0, "nothing scheduled"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 1000.0
			else: J.sk(L_GameData.S, "dust", 1000.0)
			var r = J.g(J.builtin("Math"), "random")
			var _f10 = func():
				J.throw_(J.new_obj("Error", ["the siege day must not use Math.random"]))
				return null
			J.sk(J.builtin("Math"), "random", _f10)
			var _xs11 = J.exc_save()
			J.fcall(ok, [L_GamePhasesTown.build("forge")])
			pass
			J.sk(J.builtin("Math"), "random", r)
			J.exc_restore(_xs11)
			J.fcall(ok, [J.fcall(L_GamePhasesTown.siegeOpen, [])])
			var gap = (J.n(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next")) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
			J.fcall(ok, [(J.le(gap, 10.0) if J.t(J.ge(gap, 7.0)) else J.ge(gap, 7.0)), (("scheduled " + J.s(gap)) + " days ahead")])
			var days = J.new_obj("Set", [])
			var d = 1.0
			var _first12 = true
			while true:
				if not _first12:
					d = J.n(d) + 1.0
					pass
				_first12 = false
				if not (J.lt(d, 60.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d
				else: J.sk(L_GameData.S, "day", d)
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", 0.0)
				L_GamePhasesTown.siegeTick()
				J.mc_add(days, (J.n(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next")) - J.n(d)))
				pass
			var _f13 = func(x = null):
				return (J.le(x, 10.0) if J.t(J.ge(x, 7.0)) else J.ge(x, 7.0))
			var _t14 = J.mc_every(J.concat_all([J.to_array(days)]), _f13)
			J.fcall(ok, [(J.ge((days.get("size") if days is Dictionary else J.g(days, "size")), 3.0) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14), ("gaps vary between 7 and 10: " + J.s(J.mc_sort(J.concat_all([J.to_array(days)]))))])
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", 0.0)
			J.fcall(setLvl, [1.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {}
			else: J.sk(L_GameData.S, "ti", {})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"forge": 1.0, "ossuary": 1.0}
			else: J.sk(L_GameData.S, "build", {"forge": 1.0, "ossuary": 1.0})
			J.fcall(ok, [J.fcall(L_GamePhasesTown.siegeOpen, []), "buildings keep the town open"])
			J.fcall(invariants, ["scheduled"])
		J.fcall(test, ["Sieges: they open with the Town tab and two building levels, then come 7 to 10 days ahead, without touching Math.random", _f8])
		var _f15 = func():
			var g = J.fcall(town, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var h = J.fcall(renderAll, ["town early"])
			var _t16 = (not J.mc_test(_RE0, h))
			J.fcall(ok, [((not J.mc_test(_RE1, h)) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16), "no banner, no day shown early"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 2.0)
			else: J.sk(L_GameData.S, "day", (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 2.0))
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0)])
			var _f17 = func(n = null):
				return J.mc_test(_RE3, (n.get("m") if n is Dictionary else J.g(n, "m")))
			J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f17), "a notice at dawn"])
			J.fcall(eq, [(g.get("warned") if g is Dictionary else J.g(g, "warned")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq, [L_GamePlayer.T_("siegeWarned"), 1.0])
			h = J.fcall(renderAll, ["warned"])
			J.fcall(ok, [LT_GameTests.says(h, ["Read about sieges"]), "banner with a Codex link"])
			J.fcall(ok, [J.mc_test(_RE7, h)])
			var _f20 = func(t = null):
				return J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "siege")
			J.fcall(ok, [J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f20), "when", []), "the one-time tip"])
			J.fcall(ok, [J.mcall((L_GameFaithStory.STORY_BY.get("siege0") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "siege0")), "when", []), "first-warning lore"])
			J.mcall(L_UiInput.ACTIONS, "cxgo", ["sieges"])
			J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex"])
			J.fcall(eq, [(L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")), "sieges"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			var before = L_GamePlayer.T_("siegeWarned")
			L_GamePhasesTown.siegeTick()
			J.fcall(eq, [L_GamePlayer.T_("siegeWarned"), before, "one warning per day"])
		J.fcall(test, ["Sieges: the dawn before brings a notice, a tip and a banner on the Town tab; the exact day stays hidden before that", _f15])
		var _f21 = func():
			var g_1 = J.fcall(town, [])
			var c = J.fcall(cmdr, [])
			var a = J.fcall(mkMinion, [{"lvl": 12.0}])
			var b_1 = J.fcall(mkMinion, [{"lvl": 12.0}])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (g_1.get("next") if g_1 is Dictionary else J.g(g_1, "next"))
			else: J.sk(L_GameData.S, "day", (g_1.get("next") if g_1 is Dictionary else J.g(g_1, "next")))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
			else: J.sk(L_UiIcons.ui, "gsub", "war")
			J.fcall(ok, [L_GameSkillsMarket.sendRaid((c.get("uid") if c is Dictionary else J.g(c, "uid")), 1.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid"))])])
			var day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			L_GamePlayer.restDay()
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"])
			J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), day, "dawn waits for the siege"])
			J.fcall(eq, [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 1.0, "the raid marched first"])
			J.fcall(ok, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c)), "the Commander is not on the walls"])
			J.fcall(ok, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_1)])
			J.fcall(ok, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "pending")])
			J.fcall(invariants, ["siege screen"])
			var h_1 = J.fcall(renderAll, ["intro"])
			var _t23 = J.mc_test(_RE10, h_1)
			var _t24 = (J.mc_test(_RE11, h_1) if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23)
			var _t25 = (J.mc_test(_RE12, h_1) if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else _t24)
			J.fcall(ok, [(J.mc_test(_RE13, h_1) if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else _t25)])
			var _t26 = J.mc_test(_RE14, h_1)
			J.fcall(ok, [(J.mc_test(_RE15, h_1) if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)) else _t26), "perks listed"])
			L_GamePlayer.endDay()
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege", "cannot be skipped"])
			var _t27 = (not J.t(L_GameRuns.startRun(0.0)))
			J.fcall(ok, [(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege") if (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)) else _t27), "no runs from the siege screen"])
			J.mcall(L_UiInput.ACTIONS, "siegego", [])
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")])
			J.fcall(invariants, ["wave 1"])
		J.fcall(test, ["Sieges: the day ending (last watch or Rest until dawn) brings the siege after tonight's raids have marched; the War table says so", _f21])
		var _f28 = func():
			var g_2 = J.fcall(town, [])
			var c_1 = J.fcall(cmdr, [])
			var a_1 = J.fcall(mkMinion, [{"lvl": 12.0}])
			while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
				J.fcall(mkMinion, [{"lvl": 12.0}])
				pass
			var r_1 = J.fcall(mkMinion, [{"lvl": 12.0}])
			var _f29 = func(m = null):
				return (not J.eq(m, r_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f29)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f29))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_1)
			var i = 0.0
			var _first30 = true
			while true:
				if not _first30:
					i = J.n(i) + 1.0
					pass
				_first30 = false
				if not (J.lt(i, 5.0)):
					break
				var m_1 = J.fcall(mkMinion, [{"lvl": 6.0}])
				var _f31 = func(x_1 = null):
					return (not J.eq(x_1, m_1))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f31)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f31))
				J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_1)
				pass
			J.fcall(eq, [(J.n(L_GamePhasesTown.reserveMax()) - J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))), 2.0, "two free Reserve places before the march"])
			var all = (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))))
			J.fcall(ok, [L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid")), (r_1.get("uid") if r_1 is Dictionary else J.g(r_1, "uid"))])])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (g_2.get("next") if g_2 is Dictionary else J.g(g_2, "next"))
			else: J.sk(L_GameData.S, "day", (g_2.get("next") if g_2 is Dictionary else J.g(g_2, "next")))
			L_GamePlayer.restDay()
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"])
			J.fcall(eq, [L_GameSkillsMarket.raidN(), 3.0])
			J.fcall(eq, [L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots(), "the army is still full: the raiders keep their places"])
			J.fcall(eq, [J.add(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GameSkillsMarket.raidHeld(true)), 6.0, "and the one from the Reserve keeps its bench place"])
			L_GamePhasesTown.beginSiege()
			J.fcall(fix, [0.99])
			J.fcall(killWave, [])
			J.fcall(killWave, [])
			J.fcall(killWave, [])
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			var cs = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 9999.0)
			J.fcall(fix, [0.0])
			L_GameRuns.tryRaise(J.g((cs[0] if cs is Array and cs.size() > 0 else J.gi(cs, 0.0)), "id"), false, false)
			J.fcall(ok, [(J.mc_test(_RE16, J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "m")) if J.t((not J.t(J.g((cs[0] if cs is Array and cs.size() > 0 else J.gi(cs, 0.0)), "tried")))) else (not J.t(J.g((cs[0] if cs is Array and cs.size() > 0 else J.gi(cs, 0.0)), "tried")))), "no army place to fill"])
			J.fcall(ok, [J.mc_test(_RE17, J.fcall(renderAll, ["raise"])), "Raise to the Reserve offered"])
			L_GameRuns.tryRaise(J.g((cs[0] if cs is Array and cs.size() > 0 else J.gi(cs, 0.0)), "id"), false, true)
			J.fcall(eq, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 6.0, "raised to the Reserve"])
			L_GameRuns.tryRaise(J.g((cs[1] if cs is Array and cs.size() > 1 else J.gi(cs, 1.0)), "id"), false, true)
			J.fcall(eq, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 7.0])
			L_GameRuns.tryRaise(J.g((cs[2] if cs is Array and cs.size() > 2 else J.gi(cs, 2.0)), "id"), false, true)
			J.fcall(eq, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 7.0, "the raider bench place stays free"])
			J.fcall(ok, [(not J.t(J.g((cs[2] if cs is Array and cs.size() > 2 else J.gi(cs, 2.0)), "tried")))])
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GameRuns.returnTown()
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			J.fcall(eq, [L_GameSkillsMarket.raidN(), 0.0])
			J.fcall(eq, [J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), 0.0, "nobody waits at the gate"])
			var _t32 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_1)
			J.fcall(ok, [(J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_1) if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else _t32), "back in the army"])
			J.fcall(ok, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_1), "back on the bench"])
			J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()])
			J.fcall(eq, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 8.0])
			J.fcall(eq, [(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))), J.add(all, 2.0), "everyone, plus the two raised"])
			J.fcall(invariants, ["dawn after a siege with raiders out"])
		J.fcall(test, ["Sieges: raiders keep their places overnight, so the siege raise goes to the Reserve and nobody waits at the gate at dawn", _f28])
		var _f33 = func():
			var _f34 = func():
				J.fcall(town, [20.0])
				var m_2 = J.fcall(mkMinion, [{"lvl": 12.0, "role": "vanguard"}])
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				var r_2 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(eq, [(r_2.get("rooms") if r_2 is Dictionary else J.g(r_2, "rooms")), 3.0])
				J.fcall(eq, [(r_2.get("di") if r_2 is Dictionary else J.g(r_2, "di")), L_GamePhasesTown.siegeGate()])
				var _f35 = func(e_1 = null):
					return ((e_1.get("living") if e_1 is Dictionary else J.g(e_1, "living")) if J.t(J.eq((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")), 19.0)) else J.eq((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")), 19.0))
				J.fcall(ok, [J.mc_every((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f35), "level 19"])
				var _f36 = func(e_2 = null):
					return (e_2.get("base") if e_2 is Dictionary else J.g(e_2, "base"))
				J.fcall(eq, [J.mc_join(J.mc_map((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f36)), "Militia Spearman,Militia Spearman,Crossbowman"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok, [J.mc_test(_RE18, J.fcall(renderAll, ["battle"])), "header"])
				J.fcall(ok, [J.mc_test(_RE19, J.fcall(renderAll, ["flee"]))])
				if P_ is Dictionary: P_["hp"] = 10.0
				else: J.sk(P_, "hp", 10.0)
				if P_ is Dictionary: P_["mana"] = 0.0
				else: J.sk(P_, "mana", 0.0)
				if m_2 is Dictionary: m_2["hp"] = 1.0
				else: J.sk(m_2, "hp", 1.0)
				J.fcall(fix, [0.99])
				J.fcall(killWave, [])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "straight on to wave 2"])
				J.fcall(eq, [(r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room")), 1.0])
				J.fcall(ok, [((not J.t((r_2.get("event") if r_2 is Dictionary else J.g(r_2, "event")))) if J.t((not J.t((r_2.get("doors") if r_2 is Dictionary else J.g(r_2, "doors"))))) else (not J.t((r_2.get("doors") if r_2 is Dictionary else J.g(r_2, "doors"))))), "no doors or events"])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_min_v([L_GamePlayer.pMax(), (10.0 + J.m_round((J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))))]), "the between-room heal"])
				J.fcall(ok, [J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))))))])
				J.fcall(ok, [J.gt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 1.0)])
				var _f37 = func(e_3 = null):
					return ((e_3.get("elite") if e_3 is Dictionary else J.g(e_3, "elite")) if J.t(J.eq((e_3.get("base") if e_3 is Dictionary else J.g(e_3, "base")), "Witch-hunter")) else J.eq((e_3.get("base") if e_3 is Dictionary else J.g(e_3, "base")), "Witch-hunter"))
				J.fcall(ok, [J.mc_some((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f37), "an elite witch-hunter"])
				J.fcall(eq, [J.length_((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses"))), 0.0, "nothing to raise between waves"])
				J.fcall(killWave, [])
				J.fcall(eq, [(r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room")), 2.0])
				var _f38 = func(e_4 = null):
					return (e_4.get("boss") if e_4 is Dictionary else J.g(e_4, "boss"))
				var b_2 = J.mc_find((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f38)
				J.fcall(eq, [(b_2.get("base") if b_2 is Dictionary else J.g(b_2, "base")), L_GamePhasesTown.SIEGE_BOSS])
				J.fcall(eq, [(b_2.get("lvl") if b_2 is Dictionary else J.g(b_2, "lvl")), 20.0])
				J.fcall(eq, [(b_2.get("abil") if b_2 is Dictionary else J.g(b_2, "abil")), L_GamePhasesTown.SIEGE_MOVE])
				J.fcall(ok, [J.g(J.gi(L_GameGateRules.BOSS_ABIL, L_GamePhasesTown.SIEGE_MOVE), "warn"), "a telegraphed move"])
				J.fcall(killWave, [])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(ok, [(r_2.get("cleared") if r_2 is Dictionary else J.g(r_2, "cleared"))])
				J.fcall(ok, [(J.length_((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses"))) >= 4.0), "the raise screen for the last wave"])
				J.fcall(invariants, ["won"])
				var h_2 = J.fcall(renderAll, ["raise"])
				var _t39 = J.mc_test(_RE20, h_2)
				J.fcall(ok, [(J.mc_test(_RE21, h_2) if (_t39 is Array or _t39 is Dictionary or (_t39 and _t39 == _t39)) else _t39)])
			var _f40 = func():
				J.fcall(town, [])
				var m_3 = J.fcall(mkMinion, [{"lvl": 12.0}])
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				if m_3 is Dictionary: m_3["hp"] = 0.0
				else: J.sk(m_3, "hp", 0.0)
				var q = J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills")
				J.fcall(fix, [0.0])
				J.fcall(killWave, [])
				J.fcall(ok, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_3), "home ground"])
				J.fcall(ok, [J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0)])
				J.fcall(ok, [J.gt(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills"), q), "daily quest"])
				J.fcall(ok, [J.ge(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Militia Spearman"), 2.0), "bestiary"])
				J.fcall(ok, [J.eq(J.g(J.gi(L_GameData.masteryRungs(L_GamePhasesTown.SIEGE_BOSS), 0.0), "at"), J.g((L_GameData.MASTERY[1] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 1 else J.gi(L_GameData.MASTERY, 1.0)), "bossAt")), "the captain counts as a boss kind"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				var _t41 = J.mc_test(_RE22, J.fcall(renderAll, ["bestiary"]))
				J.fcall(ok, [(J.mc_test(_RE23, J.fcall(renderAll, ["bes"])) if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else _t41)])
			return J.fcall(J.get_global("steps"), [["three waves with the between-room heal, no doors, events or raising until the last; the living stand at your level -1", _f34], ["downed minions never shatter, and a kill counts for the quest, the bestiary and mastery", _f40]])
		J.fcall(test, ["Sieges: three waves with the between-room heal, no doors, events or raising until the last; the living stand at your level -1 (and 1 more)", _f33])
		var _f42 = func():
			J.fcall(town, [20.0, {"crypt": 2.0, "ossuary": 3.0, "altar": 2.0, "forge": 3.0}])
			var m_4 = J.fcall(mkMinion, [{"lvl": 12.0}])
			var hp0 = (m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp"))
			J.fcall(dueTonight, [])
			L_GamePhasesTown.beginSiege()
			J.fcall(near, [(m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp")), J.m_round((J.n(hp0) * 1.1)), 2.0, "Crypt 2: +10% max HP"])
			J.fcall(invariants, ["crypt perk"])
			J.fcall(near, [L_GameData.foeArmor(), (J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), L_GamePhasesTown.siegeGate())) * (1.0 - 0.15)), 1.0e-9, "Forge 3: 15% less armor"])
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__1 is Dictionary: P__1["mana"] = 0.0
			else: J.sk(P__1, "mana", 0.0)
			J.fcall(fix, [0.99])
			J.fcall(killWave, [])
			var _f43 = func(x_2 = null):
				return (x_2.get("thrall") if x_2 is Dictionary else J.g(x_2, "thrall"))
			J.fcall(ok, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f43), "Ossuary: a fallen attacker rises"])
			var _f44 = func(x_3 = null):
				return (x_3.get("thrall") if x_3 is Dictionary else J.g(x_3, "thrall"))
			var t_1 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f44)
			J.fcall(eq, [(t_1.get("lvl") if t_1 is Dictionary else J.g(t_1, "lvl")), (19.0 - J.n(L_GamePhasesTown.SIEGE_OSS_GAP)), "Ossuary 3: 2 levels below"])
			var _f45 = func(x_4 = null):
				return (not J.t((x_4.get("thrall") if x_4 is Dictionary else J.g(x_4, "thrall"))))
			J.fcall(ok, [J.eq(L_GameSkillsMarket.armyUsed(), J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f45))), "a thrall holds no slot"])
			J.fcall(ok, [J.ge((P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), ((J.m_round((J.n(L_GamePlayer.pMana()) * J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))))) + J.m_round((J.n(L_GamePlayer.pMana()) * 0.2))) - 1.0)), "Altar 2: +20% mana at wave 2"])
			J.fcall(invariants, ["thrall"])
			J.fcall(killWave, [])
			J.fcall(killWave, [])
			L_GameRuns.returnTown()
			var _f46 = func(x_5 = null):
				return (x_5.get("thrall") if x_5 is Dictionary else J.g(x_5, "thrall"))
			J.fcall(ok, [(not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f46)), "thralls are gone at dawn"])
			J.fcall(eq, [(m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp")), hp0, "HP back to normal"])
			J.fcall(invariants, ["after"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = "ossuary"
			else: J.sk(L_UiIcons.ui, "bsel", "ossuary")
			var h_3 = J.fcall(renderAll, ["town"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = null
			else: J.sk(L_UiIcons.ui, "bsel", null)
			J.fcall(ok, [LT_GameTests.says(h_3, ["a fallen attacker rises for you at each wave after the first, at its level -2"])])
		J.fcall(test, ["Sieges: building perks: Crypt HP, Ossuary thralls, Altar mana, Forge armor", _f42])
		var _f47 = func():
			J.fcall(town, [20.0])
			J.fcall(dueTonight, [])
			L_GamePhasesTown.beginSiege()
			var g0 = J.g(L_GameData.S, "gold")
			var d0 = ((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)
			var inv0 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
			var pay = L_GamePhasesTown.siegeGoldPay()
			J.fcall(seed_, [11.0])
			J.fcall(killWave, [])
			J.fcall(killWave, [])
			J.fcall(killWave, [])
			J.fcall(ok, [J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n(g0)), pay), ((("gold " + J.s((J.n(J.g(L_GameData.S, "gold")) - J.n(g0)))) + " >= ") + J.s(pay))])
			J.fcall(ok, [J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d0), "dust"])
			J.fcall(ok, [J.gt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), inv0), "gear"])
			var _f48 = func(x_6 = null):
				var _t49 = J.mc_includes(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spoils"), (x_6.get("u") if x_6 is Dictionary else J.g(x_6, "u")))
				return (J.eq(J.g(J.gi(L_GameData.ITEM, (x_6.get("id") if x_6 is Dictionary else J.g(x_6, "id"))), "name"), J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siegePay"), "item")) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)
			var it = J.mc_pop(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f48))
			J.fcall(ok, [((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) >= 1.0) if J.t(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (it is Array or it is Dictionary or (it and it == it)) else it)) else ((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (it is Array or it is Dictionary or (it and it == it)) else it)), "a bonus line"])
			J.fcall(ok, [(not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")))])
			J.fcall(eq, [L_GamePlayer.T_("sieges"), 1.0])
			J.fcall(eq, [L_GamePlayer.T_("siegeWins"), 1.0])
			J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "pending"))), "settled"])
			var day_1 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			L_GameRuns.returnTown()
			J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(day_1, 1.0), "dawn"])
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			var _t50 = J.ge(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 6.0))
			J.fcall(ok, [(J.le(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 10.0)) if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50), "the next one is scheduled"])
			var h_4 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
			J.fcall(ok, [(J.eq((h_4.get("res") if h_4 is Dictionary else J.g(h_4, "res")), "cleared") if J.t((h_4.get("siege") if h_4 is Dictionary else J.g(h_4, "siege"))) else (h_4.get("siege") if h_4 is Dictionary else J.g(h_4, "siege")))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			J.fcall(ok, [J.mc_test(_RE25, J.fcall(renderAll, ["rec"]))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			var _t51 = J.mc_test(_RE26, J.fcall(renderAll, ["hist"]))
			J.fcall(ok, [(J.mc_test(_RE27, J.fcall(renderAll, ["hist"])) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)])
			J.fcall(ok, [J.mcall((L_GameFaithStory.STORY_BY.get("siege1") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "siege1")), "when", [])])
			var _f52 = func(n_1 = null):
				return J.mc_test(_RE28, (n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m")))
			J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f52)])
			J.fcall(eq, [((((J.n(L_GamePhasesTown.SIEGE_GOLD) * 20.0) * (1.0 + (J.n(J.add(J.g(J.gi(L_GameData.RK, L_GamePhasesTown.siegeGate()), "lv"), 1.0)) * 0.5))) * (1.0 + (J.n(L_GamePhasesTown.siegeGate()) * 0.5))) > 0.0), true])
		J.fcall(test, ["Sieges: victory pays gold, bone dust and gear with a bonus line, and is recorded", _f47])
		var _f53 = func():
			var _f54 = func():
				J.fcall(town, [20.0, {"crypt": 2.0, "forge": 1.0}])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp", 50.0)
				var xp = 50.0
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				J.fcall(fix, [0.99])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				J.fcall(ok, [L_GameGateRules.playerFalls()])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), xp, "no XP lost"])
				var k = J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg")
				J.fcall(ok, [((k is String and k == "crypt") if J.t((k is String and k == "crypt")) else (k is String and k == "forge")), "one built building"])
				J.fcall(eq, [L_GamePhasesTown.bl(k), 0.0, "its effects are off"])
				J.fcall(eq, [L_GamePhasesTown.blRaw(k), (2.0 if (k is String and k == "crypt") else 1.0), "never deleted"])
				J.fcall(eq, [L_GamePhasesTown.buildCost(k), null, "repair before upgrading"])
				var _t55 = J.mc_test(_RE29, J.fcall(renderAll, ["lost"]))
				J.fcall(ok, [(J.mc_test(_RE30, J.fcall(renderAll, ["lost"])) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55)])
				L_GameRuns.returnTown()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(eq, [L_GamePlayer.T_("siegeLosses"), 1.0])
				J.fcall(ok, [J.mcall((L_GameFaithStory.STORY_BY.get("siegeL") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "siegeL")), "when", [])])
				J.fcall(invariants, ["damaged"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
				else: J.sk(L_UiIcons.ui, "tab", "town")
				var h_5 = J.fcall(renderAll, ["damaged"])
				J.fcall(ok, [LT_GameTests.says(h_5, ["No effect until repaired", "Repair"])])
				var c_2 = L_GamePhasesTown.repairCost()
				J.fcall(eq, [c_2, J.m_round((J.n(J.gi(J.gi(L_GamePhasesTown.BUILD_COST, J.m_max_v([0.0, ((J.n(L_GamePhasesTown.blRaw(k)) - 1.0) - J.n((J.g(J.gi(L_GamePhasesTown.BUILD, k), "step") if J.t(J.g(J.gi(L_GamePhasesTown.BUILD, k), "step")) else 0.0)))])), 0.0)) * J.n(L_GamePhasesTown.SIEGE_REPAIR)))])
				J.sk_acc(L_GameData.S, "gold", c_2)
				J.mcall(L_UiInput.ACTIONS, "repair", [])
				J.fcall(eq, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), k, "first press asks"])
				J.fcall(ok, [LT_GameTests.says(J.fcall(renderAll, ["confirm"]), ["Confirm", "Burned in the last siege"])])
				J.mcall(L_UiInput.ACTIONS, "repair", [])
				J.fcall(eq, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), null])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 0.0])
				J.fcall(ok, [J.gt(L_GamePhasesTown.bl(k), 0.0), "works again"])
				J.fcall(invariants, ["repaired"])
			var _f58 = func():
				J.fcall(town, [20.0, {"crypt": 1.0, "forge": 1.0, "ossuary": 1.0}])
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "forge")
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				L_GameRuns.flee()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat", "fleeing is a defeat"])
				J.fcall(eq, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), "forge", "still one"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000.0 - J.m_min_v([100.0, J.m_round(J.div((J.n(L_GamePhasesTown.siegeGoldPay()) * J.n(L_GamePhasesTown.SIEGE_FINE_MAX)), J.n(L_GamePhasesTown.SIEGE_GOLD)))]))])
				L_GameRuns.returnTown()
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0)), "res"), "fled"])
				J.sk_acc(L_GameData.S, "gold", 10000000.0)
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				L_GameGateRules.playerFalls()
				J.fcall(ok, [((10000000.0 - J.n(J.g(L_GameData.S, "gold"))) <= J.m_round(J.div((J.n(L_GamePhasesTown.siegeGoldPay()) * J.n(L_GamePhasesTown.SIEGE_FINE_MAX)), J.n(L_GamePhasesTown.SIEGE_GOLD)))), "capped"])
				J.fcall(invariants, ["fined"])
			return J.fcall(J.get_global("steps"), [["a defeat damages exactly one building (its effects off), costs no XP, and a two-press repair for half its level's gold restores it", _f54], ["a defeat while a building is damaged costs 10% of your gold (capped) and damages nothing more; fleeing counts as a defeat", _f58]])
		J.fcall(test, ["Sieges: a defeat damages exactly one building (its effects off), costs no XP, and a two-press repair for half its level's gold restores it (and 1 more)", _f53])
		var _f59 = func():
			var _f60 = func():
				J.fcall(town, [10.0, {"crypt": 1.0, "forge": 1.0, "ossuary": 1.0}])
				L_GameData.S["ngp"] = 1.0
				L_GameData.S["pacts"] = ["dry"]   # a reward of 1.2 x 1.1: the cap is not a whole number
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "forge")
				var cap = J.div((J.n(L_GamePhasesTown.siegeGoldPay()) * J.n(L_GamePhasesTown.SIEGE_FINE_MAX)), J.n(L_GamePhasesTown.SIEGE_GOLD))
				J.fcall(ok, [J.mod(cap, 1.0), ("a cap that does not divide evenly: " + J.s(cap))])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var g0_1 = J.g(L_GameData.S, "gold")
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				L_GameRuns.flee()
				J.fcall(ok, [J.call_static("Number", "isInteger", [J.g(L_GameData.S, "gold")]), ("gold " + J.s(J.g(L_GameData.S, "gold")))])
				J.fcall(eq, [(J.n(g0_1) - J.n(J.g(L_GameData.S, "gold"))), J.m_round(cap)])
				J.fcall(invariants, ["fine"])
			var _f61 = func():
				J.fcall(town, [20.0, {"ossuary": 2.0}])
				J.fcall(mkMinion, [{"lvl": 12.0}])
				J.fcall(dueTonight, [])
				L_GamePhasesTown.beginSiege()
				J.fcall(fix, [0.99])
				J.fcall(killWave, [])
				var _f62 = func(m_5 = null):
					return (m_5.get("thrall") if m_5 is Dictionary else J.g(m_5, "thrall"))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f62)])
				var snap = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GamePlayer.snapshot()])])
				J.fcall(ok, [J.g((snap.get("siege") if snap is Dictionary else J.g(snap, "siege")), "pending"), "kept pending"])
				var _f63 = func(m_6 = null):
					return (m_6.get("thrall") if m_6 is Dictionary else J.g(m_6, "thrall"))
				J.fcall(ok, [(not J.mc_some((snap.get("army") if snap is Dictionary else J.g(snap, "army")), _f63)), "thralls never saved"])
				J.fcall(eq, [(snap.get("watches") if snap is Dictionary else J.g(snap, "watches")), 0.0])
				var g_3 = L_GamePlayer.normalizeSave(snap)
				L_GamePlayer.applyLoaded(g_3)
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege", "the siege again"])
				J.fcall(eq, [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), null])
				L_GamePhasesTown.beginSiege()
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 0.0, "from wave 1"])
				J.fcall(invariants, ["reloaded"])
				var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"mode": "town", "run": null, "watches": 3.0}])])])
				J.del(old, "siege")
				var o_1 = L_GamePlayer.normalizeSave(old)
				J.fcall(eq, [J.fcall(canon, [(o_1.get("siege") if o_1 is Dictionary else J.g(o_1, "siege"))]), J.fcall(canon, [{"next": 0.0, "pending": false, "dmg": null, "warned": 0.0}]), "safe defaults"])
				L_GamePlayer.applyLoaded(o_1)
				var _t64 = J.ge(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0))
				J.fcall(ok, [(J.le(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 10.0)) if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64), "old saves that meet the unlock get one 7-10 days out"])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"siege": {"next": (-4.0), "pending": "x", "dmg": "castle"}}])), "siege"), "dmg"), null, "repaired"])
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "crypt")
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(ok, [L_GamePlayer.startNGP()])
				J.fcall(eq, [J.fcall(canon, [(L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))]), J.fcall(canon, [{"next": 0.0, "pending": false, "dmg": null, "warned": 0.0}]), "New Game+ resets it with the town"])
				J.fcall(ok, [(not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])))])
			return J.fcall(J.get_global("steps"), [["the fine is a whole number of gold even when the cap is the smaller side", _f60], ["closing the tab mid-siege starts it again from wave 1 on load; old saves get a first siege; New Game+ resets it", _f61]])
		J.fcall(test, ["Sieges: the fine is a whole number of gold even when the cap is the smaller side (and 1 more)", _f59])
		var _f65 = func():
			J.fcall(town, [20.0])
			var keep = L_GamePhasesTown.siegeOpen
			var _xs66 = J.exc_save()
			var _f67 = func():
				return false
			L_GamePhasesTown.siegeOpen = _f67
			pass
			if J.exc == null:
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				pass
				if J.exc == null:
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
					else: J.sk(L_GameData.S, "watches", 0.0)
					pass
					if J.exc == null:
						var d_1 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
						pass
						if J.exc == null:
							L_GamePlayer.endDay()
							pass
							if J.exc == null:
								J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
								pass
								if J.exc == null:
									J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(d_1, 1.0), "straight to dawn"])
									pass
			L_GamePhasesTown.siegeOpen = keep
			J.exc_restore(_xs66)
			var _f68 = func(on = null):
				J.fcall(fresh, [15.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0}})
				if L_GameData.S is Dictionary: L_GameData.S["build"] = ({"ossuary": 1.0, "forge": 1.0} if (on is Array or on is Dictionary or (on and on == on)) else {})
				else: J.sk(L_GameData.S, "build", ({"ossuary": 1.0, "forge": 1.0} if (on is Array or on is Dictionary or (on and on == on)) else {}))
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 5.0) if (on is Array or on is Dictionary or (on and on == on)) else 0.0))
				J.fcall(mkMinion, [{"lvl": 12.0}])
				J.fcall(seed_, [4242.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRuns.startRun(1.0)
				var out = []
				var i_1 = 0.0
				var _first69 = true
				while true:
					if not _first69:
						i_1 = J.n(i_1) + 1.0
						pass
					_first69 = false
					if not ((J.lt(i_1, 60.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
						break
					L_GameRuns.act("strike")
					var _f70 = func(e_5 = null):
						return (e_5.get("hp") if e_5 is Dictionary else J.g(e_5, "hp"))
					J.mc_push(out, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f70)))
					pass
				J.mc_push(out, J.m_random())
				return J.mc_join(out, "|")
			var play = _f68
			var a_2 = J.fcall(play, [false])
			var b_3 = J.fcall(play, [true])
			J.fcall(ok, [((float(a_2.size()) if a_2 is Array else J.length_(a_2)) > 40.0), "a real fight"])
			J.fcall(eq, [a_2, b_3, "the same fight and the same random stream with a siege scheduled"])
		J.fcall(test, ["Sieges: \"off\":[\"siege\"] (the bot switch) keeps the living away; nothing else changes in seeded play without them", _f65])
		var _f71 = func():
			J.fcall(town, [])
			var h_6 = J.fcall(cdx, ["sieges"])
			var _t72 = J.mc_test(_RE35, h_6)
			var _t73 = (J.mc_test(_RE36, h_6) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72)
			var _t74 = (J.mc_test(_RE37, h_6) if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73)
			var _t75 = (J.mc_test(_RE38, h_6) if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74)
			J.fcall(ok, [(J.mc_test(_RE39, h_6) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75), "built from the constants"])
			var _t76 = J.mc_test(_RE40, h_6)
			J.fcall(ok, [(J.mc_test(_RE41, h_6) if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else _t76)])
			var _f77 = func(x_7 = null):
				return ((x_7[2] if x_7 is Array and x_7.size() > 2 else J.gi(x_7, 2.0)) if J.t(J.eq((x_7[0] if x_7 is Array and x_7.size() > 0 else J.gi(x_7, 0.0)), "Sieges")) else J.eq((x_7[0] if x_7 is Array and x_7.size() > 0 else J.gi(x_7, 0.0)), "Sieges"))
			J.fcall(ok, [J.mc_some(L_UiPanels.HELP_LATER(), _f77), "How to play"])
			for s in J.iter(["The living march on the necropolis tomorrow at dusk", "The living are at the walls", "Man the walls", "Siege · Wave 1/3 · Turn 2", "Abandon the walls", "Siege · The walls fell", "Wait for dawn", "Sieges fought / held", "Siege on the necropolis", "Burned in the last siege. Its effects, siege perk included, are lost until it is repaired. Repairs cost gold only", "The living break and run. Their dead are yours", "Siege: in 1 day", "They fired the Crypt: its effects are lost until you repair it in town for 2500 gold", "The Ossuary stirs: Wren, once a Crossbowman, rises to fight for you tonight", "Order the raid for tonight · 60% odds", "War table · 1 tonight", "marches at nightfall, back at dawn", "Tonight's raid on the Rat Warren lapses: its Commander is gone"]):
				J.fcall(ok, [(not J.eq(L_UiView.trText(s), s)), ("Turkish: " + J.s(s))])
				pass
			J.fcall(eq, [L_UiView.trText("Siege: in 1 day"), "Kuşatma: 1 gün sonra"])
			var _f78 = func(s_1 = null):
				return J.mc_test(_RE42, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var _f79 = func(s_2 = null):
				var _t80 = (not J.eq(L_UiView.trText((s_2.get("m") if s_2 is Dictionary else J.g(s_2, "m"))), (s_2.get("m") if s_2 is Dictionary else J.g(s_2, "m"))))
				return ((not J.eq(L_UiView.trText((s_2.get("t") if s_2 is Dictionary else J.g(s_2, "t"))), (s_2.get("t") if s_2 is Dictionary else J.g(s_2, "t")))) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)
			J.fcall(ok, [J.mc_every(J.mc_filter(L_GameFaithStory.STORY, _f78), _f79), "lore in Turkish"])
			var _f81 = func(l = null):
				return (not J.eq(L_UiView.trText(l), l))
			J.fcall(ok, [J.mc_every(J.gi(L_GameFaithStory.BOSS_LINES, L_GamePhasesTown.SIEGE_BOSS), _f81), "the captain speaks Turkish"])
			var _f82 = func(n_2 = null):
				return (J.gi(L_UiIcons.MAT, n_2) if J.t(J.gi(L_UiIcons.IC, n_2)) else J.gi(L_UiIcons.IC, n_2))
			J.fcall(ok, [J.mc_every(L_GamePhasesTown.SIEGE_NAMES, _f82), "each of the living has an icon and colours"])
			var _f83 = func(n_3 = null):
				return (not J.mc_test(_RE43, J.gi(J.gi(L_UiIcons.MAT, n_3), 1.0)))
			J.fcall(ok, [J.mc_every(L_GamePhasesTown.SIEGE_NAMES, _f83), "no blue or purple"])
		J.fcall(test, ["Sieges: the Codex, How to play, the screens and Turkish", _f71])
		var _f84 = func():
			J.fcall(town, [20.0])
			var m_7 = J.fcall(mkMinion, [{"lvl": 12.0, "traits": ["swift", "stitched"]}])
			if m_7 is Dictionary: m_7["sx"] = 1.0
			else: J.sk(m_7, "sx", 1.0)
			J.fcall(dueTonight, [])
			L_GamePhasesTown.beginSiege()
			J.fcall(ok, [L_GameGateRules.hasSt(m_7, "hasted"), "Swift"])
			J.fcall(ok, [(not J.t((m_7.get("sx") if m_7 is Dictionary else J.g(m_7, "sx")))), "Stitched unused"])
			if m_7 is Dictionary: m_7["sx"] = 1.0
			else: J.sk(m_7, "sx", 1.0)
			J.fcall(killWave, [])
			J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 1.0])
			J.fcall(ok, [(not J.t((m_7.get("sx") if m_7 is Dictionary else J.g(m_7, "sx")))), "fresh again at wave 2"])
		J.fcall(test, ["Sieges: every wave starts like a room, so Swift hastes and Stitched is fresh", _f84])
	J.fcall(_f1, [])
	var _f85 = func():
		var _d86 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d86.get("test") if _d86 is Dictionary else J.g(_d86, "test"))
		var ok_1 = (_d86.get("ok") if _d86 is Dictionary else J.g(_d86, "ok"))
		var eq_1 = (_d86.get("eq") if _d86 is Dictionary else J.g(_d86, "eq"))
		var fix_1 = (_d86.get("fix") if _d86 is Dictionary else J.g(_d86, "fix"))
		var setLvl_1 = (_d86.get("setLvl") if _d86 is Dictionary else J.g(_d86, "setLvl"))
		var mkMinion_1 = (_d86.get("mkMinion") if _d86 is Dictionary else J.g(_d86, "mkMinion"))
		var renderAll_1 = (_d86.get("renderAll") if _d86 is Dictionary else J.g(_d86, "renderAll"))
		var _cdx_1 = (_d86.get("cdx") if _d86 is Dictionary else J.g(_d86, "cdx"))
		var invariants_1 = (_d86.get("invariants") if _d86 is Dictionary else J.g(_d86, "invariants"))
		var _f87 = func(b_4 = null):
			J.fcall(setLvl_1, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 3.0, "altar": 2.0}, (b_4 if (b_4 is Array or b_4 is Dictionary or (b_4 and b_4 == b_4)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 3.0, "altar": 2.0}, (b_4 if (b_4 is Array or b_4 is Dictionary or (b_4 and b_4 == b_4)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GamePhasesTown.siegeTick()
			return (L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))
		var town_1 = _f87
		var _f88 = func():
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"])
		var night = _f88
		var _f89 = func(o_2 = null):
			var m_8 = J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"lvl": 12.0, "role": "striker", "row": "b"}, o_2])])
			var _f90 = func(x_8 = null):
				return (not J.eq(x_8, m_8))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f90)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f90))
			var _t91 = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = _t91
			else: J.sk(L_GameData.S, "reserve", _t91)
			J.mc_push(_t91, m_8)
			return m_8
		var bench = _f89
		var _f92 = func():
			J.fcall(fix_1, [0.99])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			J.fcall(ok_1, [L_GameGateRules.playerFalls()])
		var lose = _f92
		var _f93 = func():
			var _f94 = func(e_6 = null):
				if e_6 is Dictionary: e_6["hp"] = 0.0
				else: J.sk(e_6, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f94)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
		var killWave_1 = _f93
		var _f95 = func():
			var _f96 = func():
				J.fcall(town_1, [])
				J.fcall(mkMinion_1, [{"lvl": 12.0}])
				J.fcall(night, [])
				J.fcall(eq_1, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"), "forge", "highest level by default"])
				var h_7 = J.fcall(renderAll_1, ["intro"])
				J.fcall(ok_1, [J.mc_test(_RE44, h_7) and J.mc_test(_RE45, h_7), "a tile for each building"])
				J.fcall(eq_1, [str(L_Screens._lists["siegen"].guards.filter(func(x): return x.sel).map(func(x): return x.k)), str(["forge"]), "the default chosen"])
				J.fcall(ok_1, [(not J.t(L_GamePhasesTown.siegeGuard("ossuary"))), "not built"])
				J.mcall(L_UiInput.ACTIONS, "sguard", ["altar"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"), "altar"])
				L_GamePhasesTown.beginSiege()
				J.fcall(fix_1, [0.99])
				J.fcall(killWave_1, [])
				J.fcall(killWave_1, [])
				J.fcall(killWave_1, [])
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				var _f99 = func(e_7 = null):
					return J.mc_test(_RE47, (e_7.get("m") if e_7 is Dictionary else J.g(e_7, "m")))
				J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f99), "the result names it"])
				L_GameRuns.returnTown()
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(ok_1, [((not J.has_key((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "wall")) if J.t((not J.has_key((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"))) else (not J.has_key((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"))), "cleared at dawn"])
				J.fcall(invariants_1, ["guard won"])
			var _f100 = func():
				J.fcall(mkMinion_1, [{"lvl": 12.0}])
				var i_2 = 0.0
				var _first101 = true
				while true:
					if not _first101:
						i_2 = J.n(i_2) + 1.0
						pass
					_first101 = false
					if not (J.lt(i_2, 30.0)):
						break
					J.fcall(town_1, [])
					J.fcall(night, [])
					L_GamePhasesTown.siegeGuard("forge")
					L_GamePhasesTown.beginSiege()
					if J.t(J.mod(i_2, 2.0)):
						J.fcall(lose, [])
						pass
					else:
						J.mcall(L_UiInput.ACTIONS, "flee", [])
						pass
					J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
					J.fcall(ok_1, [((not J.eq(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), "forge")) if J.t(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg")) else J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg")), ("burned " + J.s(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg")))])
					J.fcall(ok_1, [J.mc_test(_RE48, J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siegeLoss"))])
					L_GameRuns.returnTown()
					J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", null)
					pass
				J.fcall(town_1, [{"crypt": 0.0, "altar": 0.0}])
				J.del((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt")
				J.del((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "altar")
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				J.fcall(night, [])
				J.fcall(eq_1, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"), "forge"])
				L_GamePhasesTown.beginSiege()
				J.fcall(lose, [])
				J.fcall(eq_1, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), null, "nothing burned"])
				J.fcall(ok_1, [J.lt(J.g(L_GameData.S, "gold"), 1000.0), "the fine"])
				J.fcall(ok_1, [J.mc_test(_RE49, J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siegeLoss"))])
				J.fcall(ok_1, [J.mc_test(_RE50, J.fcall(renderAll_1, ["defeat"]))])
				L_GameRuns.returnTown()
				J.fcall(invariants_1, ["fine"])
				J.fcall(town_1, [])
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "altar")
				J.fcall(night, [])
				J.fcall(ok_1, [(not J.mc_test(_RE44, J.fcall(renderAll_1, ["damaged"]))), "no picker while a building lies in ruins"])
			return J.fcall(J.get_global("steps"), [["defaults to the highest-level building, is chosen with chips, and is cleared after the night", _f96], ["a lost or fled siege never burns the guarded building; with nothing else standing it costs the fine", _f100]])
		J.fcall(test_1, ["Siege guard: defaults to the highest-level building, is chosen with chips, and is cleared after the night (and 1 more)", _f95])
		var _f102 = func():
			for end in J.iter(["win", "lose", "flee"]):
				J.fcall(town_1, [])
				while J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
					J.fcall(mkMinion_1, [{"lvl": 12.0}])
					pass
				var a_3 = J.fcall(bench, [{"lvl": 14.0}])
				var b_5 = J.fcall(bench, [{"lvl": 13.0}])
				var c_3 = J.fcall(bench, [{"lvl": 12.0}])
				J.fcall(night, [])
				var h_8 = J.fcall(renderAll_1, ["intro"])
				var chosen := func(): return str(L_Screens._lists["siegen"].pool.filter(func(x): return x.sel).map(func(x): return x.k))
				J.fcall(eq_1, [chosen.call(), str([]), "nobody on the wall yet"])
				J.fcall(ok_1, [J.mc_includes(h_8, (("data-a=\"swall\" data-k=\"" + J.s((a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid")))) + "\""))])
				J.mcall(L_UiInput.ACTIONS, "swall", [J.s((a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid")))])
				J.mcall(L_UiInput.ACTIONS, "swall", [J.s((b_5.get("uid") if b_5 is Dictionary else J.g(b_5, "uid")))])
				J.fcall(ok_1, [(not J.t(L_GamePhasesTown.siegeWallPick((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid"))))), "two at most"])
				J.fcall(ok_1, [J.mc_includes(J.fcall(renderAll_1, ["full"]), (("data-a=\"swall\" data-k=\"" + J.s((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")))) + "\" disabled"))])
				J.fcall(eq_1, [chosen.call(), str([J.s(a_3.uid), J.s(b_5.uid)]), "the two chosen"])
				var nRes = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
				L_GamePhasesTown.beginSiege()
				var _t104 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_3)
				var _t105 = (J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_5) if (_t104 is Array or _t104 is Dictionary or (_t104 and _t104 == _t104)) else _t104)
				J.fcall(ok_1, [((not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), a_3)) if (_t105 is Array or _t105 is Dictionary or (_t105 and _t105 == _t105)) else _t105), "on the wall"])
				var _t106 = (J.eq(L_GameGateRules.rowOf(a_3), "f") if J.t((a_3.get("wall") if a_3 is Dictionary else J.g(a_3, "wall"))) else (a_3.get("wall") if a_3 is Dictionary else J.g(a_3, "wall")))
				J.fcall(ok_1, [(J.eq(L_GameGateRules.rowOf(b_5), "f") if (_t106 is Array or _t106 is Dictionary or (_t106 and _t106 == _t106)) else _t106), "front row"])
				J.fcall(eq_1, [(a_3.get("row") if a_3 is Dictionary else J.g(a_3, "row")), "b", "own row kept"])
				J.fcall(eq_1, [L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots(), "no army place taken"])
				var _t107 = (not J.t(L_GamePhasesTown.reserveRoom()))
				J.fcall(ok_1, [(_t107 if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else J.lt((J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) + 2.0), L_GamePhasesTown.reserveMax())), "their Reserve places stay theirs"])
				J.fcall(eq_1, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), (J.n(nRes) - 2.0)])
				J.fcall(ok_1, [J.mc_test(_RE52, J.fcall(renderAll_1, ["battle"])), "marked on cards"])
				J.fcall(invariants_1, [("wall battle " + J.s(end))])
				if (end is String and end == "win"):
					J.fcall(fix_1, [0.99])
					J.fcall(killWave_1, [])
					J.fcall(killWave_1, [])
					J.fcall(killWave_1, [])
					J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
					pass
				else:
					if (end is String and end == "lose"):
						J.fcall(lose, [])
						pass
					else:
						J.mcall(L_UiInput.ACTIONS, "flee", [])
						pass
				L_GameRuns.returnTown()
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				var _t108 = J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), a_3)
				var _t109 = (J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), b_5) if (_t108 is Array or _t108 is Dictionary or (_t108 and _t108 == _t108)) else _t108)
				J.fcall(ok_1, [((not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_3)) if (_t109 is Array or _t109 is Dictionary or (_t109 and _t109 == _t109)) else _t109), ("back in the Reserve after " + J.s(end))])
				J.fcall(ok_1, [((not J.t((b_5.get("wall") if b_5 is Dictionary else J.g(b_5, "wall")))) if J.t((not J.t((a_3.get("wall") if a_3 is Dictionary else J.g(a_3, "wall"))))) else (not J.t((a_3.get("wall") if a_3 is Dictionary else J.g(a_3, "wall")))))])
				J.fcall(eq_1, [(a_3.get("hp") if a_3 is Dictionary else J.g(a_3, "hp")), (a_3.get("maxHp") if a_3 is Dictionary else J.g(a_3, "maxHp"))])
				J.fcall(eq_1, [L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()])
				J.fcall(invariants_1, [("wall home " + J.s(end))])
				pass
		J.fcall(test_1, ["Siege wall: up to 2 Reserve minions fight in the front row, hold no army place, and go back to the Reserve after a win, a loss or flight", _f102])
		var _f110 = func():
			var _f111 = func():
				J.fcall(town_1, [])
				J.fcall(mkMinion_1, [{"lvl": 12.0}])
				J.fcall(night, [])
				var h_none = J.fcall(renderAll_1, ["no reserve"])
				J.fcall(ok_1, [J.mc_test(_RE53, h_none) and not J.mc_test(_RE54, h_none), "nobody to choose, and it says so"])
				J.fcall(ok_1, [(not J.t(L_GamePhasesTown.siegeWallPick(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "uid")))), "army minions cannot go"])
				L_GameRuns.returnTown()
				J.fcall(town_1, [])
				J.fcall(mkMinion_1, [{"lvl": 12.0}])
				var w = J.fcall(bench, [])
				var _f112 = func(m_9 = null):
					return (not J.eq(m_9, w))
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f112)
				else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f112))
				if L_GameData.S is Dictionary: L_GameData.S["waiting"] = [w]
				else: J.sk(L_GameData.S, "waiting", [w])
				var r_3 = J.fcall(bench, [])
				var _f113 = func(m_10 = null):
					return (not J.eq(m_10, r_3))
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f113)
				else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f113))
				if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 1.0, "units": [r_3], "res": [(r_3.get("uid") if r_3 is Dictionary else J.g(r_3, "uid"))]}]
				else: J.sk(L_GameData.S, "raids", [{"di": 1.0, "units": [r_3], "res": [(r_3.get("uid") if r_3 is Dictionary else J.g(r_3, "uid"))]}])
				J.fcall(night, [])
				var _t114 = (not J.t(L_GamePhasesTown.siegeWallPick((w.get("uid") if w is Dictionary else J.g(w, "uid")))))
				J.fcall(ok_1, [((not J.t(L_GamePhasesTown.siegeWallPick((r_3.get("uid") if r_3 is Dictionary else J.g(r_3, "uid"))))) if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114), "not from the gate or a raid"])
				J.fcall(ok_1, [(not J.mc_test(_RE54, J.fcall(renderAll_1, ["none free"])))])
				J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "wall", [(w.get("uid") if w is Dictionary else J.g(w, "uid"))])
				L_GamePhasesTown.beginSiege()
				J.fcall(ok_1, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), w)), "a stale pick is ignored"])
			var _f115 = func():
				J.fcall(town_1, [])
				J.fcall(mkMinion_1, [{"lvl": 12.0}])
				var a_4 = J.fcall(bench, [])
				J.fcall(night, [])
				L_GamePhasesTown.siegeGuard("altar")
				L_GamePhasesTown.siegeWallPick((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))
				L_GamePhasesTown.beginSiege()
				if a_4 is Dictionary: a_4["hp"] = 1.0
				else: J.sk(a_4, "hp", 1.0)
				var snap_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GamePlayer.snapshot()])])
				var _f116 = func(m_11 = null):
					var _t117 = ((not J.t((m_11.get("wall") if m_11 is Dictionary else J.g(m_11, "wall")))) if J.t(J.eq((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")), (a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))) else J.eq((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")), (a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid"))))
					return (J.eq((m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), (m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) if (_t117 is Array or _t117 is Dictionary or (_t117 and _t117 == _t117)) else _t117)
				J.fcall(ok_1, [J.mc_some((snap_1.get("reserve") if snap_1 is Dictionary else J.g(snap_1, "reserve")), _f116), "saved in the Reserve, healed"])
				var _f118 = func(m_12 = null):
					return J.eq((m_12.get("uid") if m_12 is Dictionary else J.g(m_12, "uid")), (a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))
				J.fcall(ok_1, [(not J.mc_some((snap_1.get("army") if snap_1 is Dictionary else J.g(snap_1, "army")), _f118)), "not saved in the army"])
				J.fcall(ok_1, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_4), "the live game is untouched"])
				L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(snap_1))
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "guard"), "altar"])
				J.fcall(eq_1, [J.mc_join(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "wall")), J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))])
				L_GamePhasesTown.beginSiege()
				var _f119 = func(m_13 = null):
					return ((m_13.get("wall") if m_13 is Dictionary else J.g(m_13, "wall")) if J.t(J.eq((m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid")), (a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))) else J.eq((m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid")), (a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid"))))
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f119), "back on the wall"])
				J.fcall(invariants_1, ["reloaded wall"])
				J.fcall(ok_1, [(not J.has_key(J.g(L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [snap_1])]), {"siege": {"next": 0.0, "pending": false, "guard": "altar", "wall": [1.0]}}])), "siege"), "guard")), "only kept while pending"])
			return J.fcall(J.get_global("steps"), [["raiders and minions waiting at the gate cannot be chosen; an empty Reserve hides the picker", _f111], ["saving mid-siege puts the wall back in the Reserve, keeps tonight's choices, and the siege starts again", _f115]])
		J.fcall(test_1, ["Siege wall: raiders and minions waiting at the gate cannot be chosen; an empty Reserve hides the picker (and 1 more)", _f110])
	J.fcall(_f85, [])
	var _f120 = func():
		var _d121 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d121.get("test") if _d121 is Dictionary else J.g(_d121, "test"))
		var ok_2 = (_d121.get("ok") if _d121 is Dictionary else J.g(_d121, "ok"))
		var eq_2 = (_d121.get("eq") if _d121 is Dictionary else J.g(_d121, "eq"))
		var near_1 = (_d121.get("near") if _d121 is Dictionary else J.g(_d121, "near"))
		var fix_2 = (_d121.get("fix") if _d121 is Dictionary else J.g(_d121, "fix"))
		var fresh_1 = (_d121.get("fresh") if _d121 is Dictionary else J.g(_d121, "fresh"))
		var _setLvl_2 = (_d121.get("setLvl") if _d121 is Dictionary else J.g(_d121, "setLvl"))
		var mkMinion_2 = (_d121.get("mkMinion") if _d121 is Dictionary else J.g(_d121, "mkMinion"))
		var renderAll_2 = (_d121.get("renderAll") if _d121 is Dictionary else J.g(_d121, "renderAll"))
		var cdx_2 = (_d121.get("cdx") if _d121 is Dictionary else J.g(_d121, "cdx"))
		var invariants_2 = (_d121.get("invariants") if _d121 is Dictionary else J.g(_d121, "invariants"))
		var _canon_1 = (_d121.get("canon") if _d121 is Dictionary else J.g(_d121, "canon"))
		var _f122 = func(lv_1 = null, b_6 = null):
			J.fcall(fresh_1, [(lv_1 if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_6 if (b_6 is Array or b_6 is Dictionary or (b_6 and b_6 == b_6)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_6 if (b_6 is Array or b_6 is Dictionary or (b_6 and b_6 == b_6)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
			else: J.sk(L_GameData.S, "dread", 30.0)
			L_GamePhasesTown.siegeTick()
			return (L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))
		var town_2 = _f122
		var _f123 = func(tier = null, road = null):
			var g_4 = L_GamePhasesTown.sg()
			if J.gt(tier, 1.0):
				if g_4 is Dictionary: g_4["tier"] = tier
				else: J.sk(g_4, "tier", tier)
				pass
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			if (road is Array or road is Dictionary or (road and road == road)):
				L_GameSiege2.siegeRoadPick(road)
				pass
		var night_1 = _f123
		var _f124 = func():
			var i_3 = 0.0
			var _first125 = true
			while true:
				if not _first125:
					i_3 = J.n(i_3) + 1.0
					pass
				_first125 = false
				if not (J.lt(i_3, 3.0)):
					break
				var more = (not not ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rank2"))) and J.t(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rank2")))))
				var _f126 = func(e_8 = null):
					if e_8 is Dictionary: e_8["hp"] = 0.0
					else: J.sk(e_8, "hp", 0.0)
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f126)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				if not (more is Array or more is Dictionary or (more and more == more)):
					break
					pass
				pass
		var killWave_2 = _f124
		var _f127 = func(s_3 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs128 = J.exc_save()
			var _rv129 = L_UiView.trText(s_3)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv129
		var tr_ = _f127
		var _f130 = func():
			var g_5 = J.fcall(town_2, [])
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 1.0])
			J.fcall(ok_2, [((not J.has_key(g_5, "streak")) if J.t((not J.has_key(g_5, "tier"))) else (not J.has_key(g_5, "tier"))), "nothing written on a new save"])
			var R0 = J.g(J.builtin("Math"), "random")
			var _f131 = func():
				J.throw_(J.new_obj("Error", ["tiers never roll"]))
				return null
			J.sk(J.builtin("Math"), "random", _f131)
			var _xs132 = J.exc_save()
			L_GameSiege2.stierMove(true)
			pass
			if J.exc == null:
				J.fcall(eq_2, [(g_5.get("streak") if g_5 is Dictionary else J.g(g_5, "streak")), 1.0])
				pass
				if J.exc == null:
					L_GameSiege2.stierMove(true)
					pass
					if J.exc == null:
						J.fcall(eq_2, [(g_5.get("tier") if g_5 is Dictionary else J.g(g_5, "tier")), 2.0])
						pass
						if J.exc == null:
							J.fcall(eq_2, [(g_5.get("streak") if g_5 is Dictionary else J.g(g_5, "streak")), 0.0])
							pass
			J.sk(J.builtin("Math"), "random", R0)
			J.exc_restore(_xs132)
			var _f133 = func(n_4 = null):
				return J.mc_test(_RE55, (n_4.get("m") if n_4 is Dictionary else J.g(n_4, "m")))
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f133), "announced"])
			L_GameSiege2.stierMove(true)
			L_GameSiege2.stierMove(true)
			J.fcall(eq_2, [(g_5.get("tier") if g_5 is Dictionary else J.g(g_5, "tier")), 3.0])
			L_GameSiege2.stierMove(true)
			J.fcall(eq_2, [(g_5.get("streak") if g_5 is Dictionary else J.g(g_5, "streak")), 1.0])
			L_GameSiege2.stierMove(false)
			J.fcall(eq_2, [(g_5.get("tier") if g_5 is Dictionary else J.g(g_5, "tier")), 2.0, "a loss lowers it"])
			J.fcall(eq_2, [(g_5.get("streak") if g_5 is Dictionary else J.g(g_5, "streak")), 0.0, "and breaks the streak"])
			if g_5 is Dictionary: g_5["tier"] = 5.0
			else: J.sk(g_5, "tier", 5.0)
			L_GameSiege2.stierMove(true)
			L_GameSiege2.stierMove(true)
			J.fcall(eq_2, [(g_5.get("tier") if g_5 is Dictionary else J.g(g_5, "tier")), 5.0, "tier 5 is the top"])
			if g_5 is Dictionary: g_5["tier"] = 1.0
			else: J.sk(g_5, "tier", 1.0)
			L_GameSiege2.stierMove(false)
			J.fcall(eq_2, [(g_5.get("tier") if g_5 is Dictionary else J.g(g_5, "tier")), 1.0, "tier 1 is the bottom"])
			if g_5 is Dictionary: g_5["tier"] = 3.0
			else: J.sk(g_5, "tier", 3.0)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
			else: J.sk(L_GameData.S, "dread", 5.0)
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 2.0, "Calm: one lower"])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 90.0
			else: J.sk(L_GameData.S, "dread", 90.0)
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 4.0, "Terror: one higher"])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
			else: J.sk(L_GameData.S, "dread", 30.0)
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 3.0])
			L_GameSiege2.STIERS_ON = false
			var _xs134 = J.exc_save()
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 1.0, "\"off\":[\"siegetiers\"]"])
			pass
			L_GameSiege2.STIERS_ON = true
			J.exc_restore(_xs134)
			J.fcall(eq_2, [J.mc_join(J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0], J.fv(L_GameSiege2.siegeRooms))), "3,3,4,4,5", "waves by tier"])
			var _f135 = func(t_2 = null):
				return L_GameSiege2.siegeBossName(t_2)
			J.fcall(eq_2, [J.mc_join(J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0], _f135)), (((J.s(L_GamePhasesTown.SIEGE_BOSS) + ",") + J.s(L_GamePhasesTown.SIEGE_BOSS)) + ",The Witchfinder General,The Saint of Pyres,The Grand Inquisitor")])
			if g_5 is Dictionary: g_5["streak"] = 1.0
			else: J.sk(g_5, "streak", 1.0)
			var c_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.g((c_4.get("siege") if c_4 is Dictionary else J.g(c_4, "siege")), "tier"), 3.0])
			J.fcall(eq_2, [J.g((c_4.get("siege") if c_4 is Dictionary else J.g(c_4, "siege")), "streak"), 1.0])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["siege"] = {"next": 1.0, "pending": false, "dmg": null, "warned": 0.0, "tier": 9.0, "streak": (-2.0)}
			else: J.sk(bad, "siege", {"next": 1.0, "pending": false, "dmg": null, "warned": 0.0, "tier": 9.0, "streak": (-2.0)})
			var nb = L_GamePlayer.normalizeSave(bad)
			J.fcall(eq_2, [J.g((nb.get("siege") if nb is Dictionary else J.g(nb, "siege")), "tier"), 5.0])
			J.fcall(eq_2, [J.g((nb.get("siege") if nb is Dictionary else J.g(nb, "siege")), "streak"), 0.0, "repaired"])
			var keepO = L_GamePhasesTown.siegeOpen
			L_GamePhasesTown.siegeOpen = func(): return true
			g_5["tier"] = 2.0
			g_5["streak"] = 0.0
			J.fcall(ok_2, [L_GameSiege2.stierNotice("throne"), "the Inquisition hears the Throne of Ash fall"])
			J.fcall(eq_2, [g_5.get("streak"), 1.0, "a great deed counts as a held siege"])
			J.fcall(ok_2, [not L_GameSiege2.stierNotice("throne"), "once"])
			L_GameSiege2.stierNotice("rival")
			J.fcall(eq_2, [g_5.get("tier"), 3.0, "two steps raise the tier"])
			var c_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.mc_join(J.call_static("Object", "keys", [J.g(c_5.get("siege"), "nt")])), "throne,rival", "the save remembers what it heard"])
			L_GamePhasesTown.siegeOpen = keepO
			J.fcall(invariants_2, ["tiers"])
		J.fcall(test_2, ["Siege tiers: two held in a row raise the tier, a loss lowers it, dread shifts the night, great deeds count as held sieges; the save keeps it", _f130])
		var _f136 = func():
			var seen = J.new_obj("Set", [])
			var pay_1 = {}
			for t_3 in J.iter([1.0, 2.0, 3.0, 4.0, 5.0]):
				J.fcall(town_2, [40.0, {"crypt": 2.0, "forge": 2.0}])
				J.fcall(mkMinion_2, [{"lvl": 40.0}])
				J.fcall(night_1, [t_3])
				J.fcall(eq_2, [L_GameSiege2.siegeTier(), t_3])
				J.si(pay_1, t_3, L_GamePhasesTown.siegeGoldPay())
				L_GamePhasesTown.beginSiege()
				var r_4 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(eq_2, [(r_4.get("tier") if r_4 is Dictionary else J.g(r_4, "tier")), t_3])
				J.fcall(eq_2, [(r_4.get("rooms") if r_4 is Dictionary else J.g(r_4, "rooms")), L_GameSiege2.siegeRooms(t_3)])
				var w_1 = 0.0
				var _first137 = true
				while true:
					if not _first137:
						w_1 = J.n(w_1) + 1.0
						pass
					_first137 = false
					if not (J.lt(w_1, (r_4.get("rooms") if r_4 is Dictionary else J.g(r_4, "rooms")))):
						break
					J.fcall(eq_2, [(r_4.get("room") if r_4 is Dictionary else J.g(r_4, "room")), w_1])
					var _f138 = func(e_9 = null):
						return J.mc_add(seen, (e_9.get("base") if e_9 is Dictionary else J.g(e_9, "base")))
					J.mc_forEach(J.mc_concat((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), ((r_4.get("rank2") if r_4 is Dictionary else J.g(r_4, "rank2")) if J.t((r_4.get("rank2") if r_4 is Dictionary else J.g(r_4, "rank2"))) else [])), _f138)
					if ((w_1 is float and w_1 == 0.0) and J.gt(t_3, 1.0)):
						J.fcall(ok_2, [(J.g(J.gi((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), 0.0), "elite") if J.t(J.eq(J.g(J.gi((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), 0.0), "base"), "Templar Shieldwall")) else J.eq(J.g(J.gi((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), 0.0), "base"), "Templar Shieldwall")), (("tier " + J.s(t_3)) + ": a Templar elite leads")])
						pass
					if J.eq(w_1, (J.n((r_4.get("rooms") if r_4 is Dictionary else J.g(r_4, "rooms"))) - 1.0)):
						var _f139 = func(e_10 = null):
							return (e_10.get("boss") if e_10 is Dictionary else J.g(e_10, "boss"))
						J.fcall(eq_2, [J.g(J.mc_find((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), _f139), "base"), L_GameSiege2.siegeBossName(t_3)])
						pass
					if J.ge(t_3, L_GameFights.RANK_TIER):
						J.fcall(ok_2, [(J.length_((r_4.get("rank2") if r_4 is Dictionary else J.g(r_4, "rank2"))) if J.t((r_4.get("rank2") if r_4 is Dictionary else J.g(r_4, "rank2"))) else (r_4.get("rank2") if r_4 is Dictionary else J.g(r_4, "rank2"))), (("tier " + J.s(t_3)) + ": two ranks")])
						pass
					J.fcall(killWave_2, [])
					pass
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise", (J.s(t_3) + " won")])
				L_GameRuns.returnTown()
				pass
			var _f140 = func(f = null):
				J.fcall(ok_2, [J.mc_has(seen, (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))), (J.s((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))) + " comes")])
				J.fcall(ok_2, [J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))), (J.s((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))) + " has a kit")])
			J.mc_forEach(J.call_static("Object", "values", [L_GameSiege2.SIEGE2_FOES]), _f140)
			var _f141 = func(t_4 = null):
				return J.fcall(near_1, [J.div(J.n(J.gi(pay_1, t_4)), J.n((pay_1[1] if pay_1 is Array and pay_1.size() > 1 else J.gi(pay_1, 1.0)))), J.gi(L_GameSiege2.STIER_PAY, (J.n(t_4) - 1.0)), 0.02, ((("tier " + J.s(t_4)) + " pays x") + J.s(J.gi(L_GameSiege2.STIER_PAY, (J.n(t_4) - 1.0))))])
			J.mc_forEach([2.0, 3.0, 4.0, 5.0], _f141)
			J.fcall(invariants_2, ["every tier"])
		J.fcall(test_2, ["Siege tiers: each tier brings its own living with kits, its waves and its pay; the rooms follow the tier", _f136])
		var _f142 = func():
			J.fcall(town_2, [40.0, {"bell": 3.0, "ossuary": 3.0}])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [1.0, "north"])
			J.fcall(eq_2, [J.g(L_GamePhasesTown.sg(), "road"), "north"])
			var pn = L_GamePhasesTown.siegeGoldPay()
			L_GamePhasesTown.beginSiege()
			var r_5 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(eq_2, [(r_5.get("road") if r_5 is Dictionary else J.g(r_5, "road")), "north"])
			J.fcall(eq_2, [J.length_((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies"))), 4.0, "one more foe"])
			var b_7 = J.gi((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), 0.0)
			J.fcall(ok_2, [(J.ge(J.g(J.g((b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots")), "bleed"), "d"), (J.m_round((J.n((b_7.get("maxHp") if b_7 is Dictionary else J.g(b_7, "maxHp"))) * 0.04)) - 1.0)) if J.t((J.g((b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots")), "bleed") if J.t((b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots"))) else (b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots")))) else (J.g((b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots")), "bleed") if J.t((b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots"))) else (b_7.get("dots") if b_7 is Dictionary else J.g(b_7, "dots")))), "Caltrops twice"])
			J.fcall(killWave_2, [])
			J.fcall(killWave_2, [])
			var _f143 = func(e_11 = null):
				return (e_11.get("boss") if e_11 is Dictionary else J.g(e_11, "boss"))
			J.fcall(ok_2, [J.ge(J.g(J.mc_find((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f143), "stun"), 2.0), "the Great bells twice"])
			var _f144 = func(e_12 = null):
				if e_12 is Dictionary: e_12["hp"] = 0.0
				else: J.sk(e_12, "hp", 0.0)
			J.mc_forEach((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f144)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
			L_GameRuns.returnTown()
			J.fcall(town_2, [40.0, {"bell": 3.0, "ossuary": 3.0}])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [1.0])
			var pg = L_GamePhasesTown.siegeGoldPay()
			J.fcall(near_1, [J.div(J.n(pn), J.n(pg)), 1.25, 0.02, "the North road pays 25% more"])
			L_GameSiege2.siegeRoadPick("river")
			var pr = L_GamePhasesTown.siegeGoldPay()
			J.fcall(near_1, [J.div(J.n(pr), J.n(pg)), 1.15, 0.02, "the River gate 15%"])
			L_GamePhasesTown.beginSiege()
			r_5 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(eq_2, [J.length_((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies"))), 2.0])
			var _f145 = func(e_13 = null):
				return (e_13.get("elite") if e_13 is Dictionary else J.g(e_13, "elite"))
			J.fcall(ok_2, [J.mc_every((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f145), "all elites"])
			J.fcall(killWave_2, [])
			J.fcall(killWave_2, [])
			var _f146 = func(e_14 = null):
				return (e_14.get("boss") if e_14 is Dictionary else J.g(e_14, "boss"))
			var B = J.mc_find((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f146)
			var ab = (J.n(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (B.get("abil") if B is Dictionary else J.g(B, "abil"))), "every")) - J.n(((B.get("fast") if B is Dictionary else J.g(B, "fast")) if J.t((B.get("fast") if B is Dictionary else J.g(B, "fast"))) else 0.0)))
			J.fcall(ok_2, [J.ge((B.get("abilT") if B is Dictionary else J.g(B, "abilT")), J.add(ab, 1.0)), "the boss a turn late"])
			J.fcall(killWave_2, [])
			L_GameRuns.returnTown()
			J.fcall(town_2, [40.0, {"ossuary": 3.0}])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [1.0, "grave"])
			J.fcall(ok_2, [(not J.has_key(L_GamePhasesTown.sg(), "road")), "the Graveyard is the usual wall"])
			L_GamePhasesTown.beginSiege()
			J.fcall(fix_2, [0.99])
			J.fcall(killWave_2, [])
			var _f147 = func(m_14 = null):
				return (m_14.get("thrall") if m_14 is Dictionary else J.g(m_14, "thrall"))
			J.fcall(eq_2, [J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f147)), 2.0, "the Ossuary raises two"])
			J.fcall(ok_2, [(not J.t(L_GameSiege2.siegeRoadPick("north"))), "only on the intro screen"])
			L_GameRuns.returnTown()
			J.fcall(ok_2, [(not J.has_key(L_GamePhasesTown.sg(), "road")), "tonight only"])
			J.fcall(invariants_2, ["walls"])
		J.fcall(test_2, ["Siege walls: the North road adds a foe, doubles the Bell Tower and pays more; the River gate thins and hardens; the Graveyard raises two", _f142])
		var _f148 = func():
			J.fcall(town_2, [40.0, {"crypt": 3.0, "forge": 2.0, "altar": 1.0}])
			var m_15 = J.fcall(mkMinion_2, [{"lvl": 40.0}])
			var hp0_1 = (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp"))
			J.fcall(night_1, [4.0])
			L_GamePhasesTown.siegeGuard("forge")
			J.fcall(eq_2, [L_GameSiege2.siegeBurnPick(), "crypt"])
			J.fcall(ok_2, [J.mc_test(_RE56, J.fcall(renderAll_2, ["intro"]))])
			L_GamePhasesTown.siegeGuard("crypt")
			J.fcall(eq_2, [L_GameSiege2.siegeBurnPick(), "forge", "the guard spares it"])
			L_GamePhasesTown.siegeGuard("forge")
			L_GamePhasesTown.beginSiege()
			J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "burnt"), "crypt"])
			J.fcall(eq_2, [(m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp")), hp0_1, "no Crypt HP tonight"])
			J.fcall(near_1, [L_GameData.foeArmor(), (J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), L_GamePhasesTown.siegeGate())) * (1.0 - 0.1)), 1.0e-9, "the Forge still works"])
			L_GameRuns.returnTown()
			J.fcall(town_2, [40.0, {"crypt": 3.0}])
			J.fcall(night_1, [3.0])
			J.fcall(eq_2, [L_GameSiege2.siegeBurnPick(), null, "not below tier 4"])
			J.fcall(invariants_2, ["burnt"])
		J.fcall(test_2, ["Siege tier 4: the crusaders burn the strongest perk you did not guard, for that night only", _f148])
		var _f149 = func():
			J.fcall(town_2, [40.0])
			var _a_5 = J.fcall(mkMinion_2, [{"lvl": 40.0, "role": "vanguard"}])
			var _b_8 = J.fcall(mkMinion_2, [{"lvl": 40.0, "role": "striker"}])
			J.fcall(night_1, [3.0])
			L_GamePhasesTown.beginSiege()
			var r_6 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			while J.lt((r_6.get("room") if r_6 is Dictionary else J.g(r_6, "room")), (J.n((r_6.get("rooms") if r_6 is Dictionary else J.g(r_6, "rooms"))) - 1.0)):
				J.fcall(killWave_2, [])
				pass
			var _f150 = func(e_15 = null):
				return (e_15.get("boss") if e_15 is Dictionary else J.g(e_15, "boss"))
			var W = J.mc_find((r_6.get("enemies") if r_6 is Dictionary else J.g(r_6, "enemies")), _f150)
			J.fcall(eq_2, [(W.get("base") if W is Dictionary else J.g(W, "base")), "The Witchfinder General"])
			var _t151 = ((not J.t(L_GameGateRules.addSt(W, "hexed", 2.0))) if J.t((W.get("faith") if W is Dictionary else J.g(W, "faith"))) else (W.get("faith") if W is Dictionary else J.g(W, "faith")))
			J.fcall(ok_2, [((not J.t(L_GameGateRules.addSt(W, "sundered", 2.0))) if (_t151 is Array or _t151 is Dictionary or (_t151 and _t151 == _t151)) else _t151), "Iron Faith"])
			J.fcall(fix_2, [0.5])
			L_GameGateRules.fireAbility(W, "witchmark")
			var _f152 = func(m_16 = null):
				return J.gt((m_16.get("wmk") if m_16 is Dictionary else J.g(m_16, "wmk")), (r_6.get("turn") if r_6 is Dictionary else J.g(r_6, "turn")))
			var mk = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f152)
			J.fcall(ok_2, [mk, "a minion is marked"])
			var t0 = (mk.get("hp") if mk is Dictionary else J.g(mk, "hp"))
			L_GameRuns.hurtAlly(mk, 100.0, "phys")
			J.fcall(eq_2, [(J.n(t0) - J.n((mk.get("hp") if mk is Dictionary else J.g(mk, "hp")))), J.m_min_v([t0, 150.0]), "+50% damage on the marked"])
			if mk is Dictionary: mk["hp"] = 1000000.0
			else: J.sk(mk, "hp", 1000000.0)
			if mk is Dictionary: mk["maxHp"] = 1000000.0
			else: J.sk(mk, "maxHp", 1000000.0)
			var h1 = (mk.get("hp") if mk is Dictionary else J.g(mk, "hp"))
			L_GameGateRules.fireAbility(W, "pyre")
			J.fcall(ok_2, [(J.g((mk.get("dots") if mk is Dictionary else J.g(mk, "dots")), "burn") if J.t(((mk.get("dots") if mk is Dictionary else J.g(mk, "dots")) if J.t(J.lt((mk.get("hp") if mk is Dictionary else J.g(mk, "hp")), h1)) else J.lt((mk.get("hp") if mk is Dictionary else J.g(mk, "hp")), h1))) else ((mk.get("dots") if mk is Dictionary else J.g(mk, "dots")) if J.t(J.lt((mk.get("hp") if mk is Dictionary else J.g(mk, "hp")), h1)) else J.lt((mk.get("hp") if mk is Dictionary else J.g(mk, "hp")), h1))), "the Pyre Sentence finds the marked"])
			J.fcall(ok_2, [J.g((L_GameGateRules.BOSS_ABIL.get("pyre") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "pyre")), "warn"), "telegraphed"])
			J.mc_forEach(L_GameRuns.allies(), J.fv(L_GameGateRules.clearAll))
			J.fcall(ok_2, [(not J.t((mk.get("wmk") if mk is Dictionary else J.g(mk, "wmk")))), "the mark ends with the wave"])
			L_GameRuns.returnTown()
			J.fcall(town_2, [40.0])
			J.fcall(mkMinion_2, [{"lvl": 40.0, "role": "vanguard"}])
			var _o153 = J.fcall(mkMinion_2, [{"lvl": 40.0, "role": "striker"}])
			var _t154 = "b"
			if _o153 is Dictionary: _o153["row"] = _t154
			else: J.sk(_o153, "row", _t154)
			J.fcall(night_1, [4.0])
			L_GamePhasesTown.beginSiege()
			var r2 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			while J.lt((r2.get("room") if r2 is Dictionary else J.g(r2, "room")), (J.n((r2.get("rooms") if r2 is Dictionary else J.g(r2, "rooms"))) - 1.0)):
				J.fcall(killWave_2, [])
				pass
			var _f155 = func(e_16 = null):
				return (e_16.get("boss") if e_16 is Dictionary else J.g(e_16, "boss"))
			var P__2 = J.mc_find((r2.get("enemies") if r2 is Dictionary else J.g(r2, "enemies")), _f155)
			J.fcall(eq_2, [(P__2.get("base") if P__2 is Dictionary else J.g(P__2, "base")), "The Saint of Pyres"])
			var f0 = L_GameKits.kitAtk(P__2)   # foeBlowK in the old JS file: the foe's blow factor before the Sermon
			L_GameGateRules.fireAbility(P__2, "sermon")
			J.fcall(near_1, [J.div(J.n(L_GameKits.kitAtk(P__2)), J.n(f0)), L_GameSiege2.SERMON_K, 1.0e-9, "the Sermon"])
			var _f156 = func(m_17 = null):
				return (m_17.get("hp") if m_17 is Dictionary else J.g(m_17, "hp"))
			var hs = J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f156)
			L_GameGateRules.fireAbility(P__2, "pillar")
			var _f157 = func(m_18 = null, i_4 = null):
				return J.lt((m_18.get("hp") if m_18 is Dictionary else J.g(m_18, "hp")), J.gi(hs, i_4))
			J.fcall(eq_2, [J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f157)), 2.0, "a column: one front, one back"])
			if P__2 is Dictionary: P__2["phase2"] = true
			else: J.sk(P__2, "phase2", true)
			L_GameRuns.hurtFoe(P__2, J.add((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 10.0), "phys")
			J.fcall(ok_2, [((P__2.get("martyrU") if P__2 is Dictionary else J.g(P__2, "martyrU")) if J.t(J.gt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 0.0)) else J.gt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 0.0)), "the Martyr rises"])
			J.fcall(near_1, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), J.m_round((J.n((P__2.get("maxHp") if P__2 is Dictionary else J.g(P__2, "maxHp"))) * J.n(L_GameSiege2.MARTYR_HP))), 1.0])
			L_GameRuns.hurtFoe(P__2, J.add((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 10.0), "phys")
			J.fcall(ok_2, [J.le((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 0.0), "only once"])
			L_GameRuns.returnTown()
			J.fcall(town_2, [40.0])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [5.0])
			L_GamePhasesTown.beginSiege()
			var r3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(eq_2, [(r3.get("rooms") if r3 is Dictionary else J.g(r3, "rooms")), 5.0])
			while J.lt((r3.get("room") if r3 is Dictionary else J.g(r3, "room")), (J.n((r3.get("rooms") if r3 is Dictionary else J.g(r3, "rooms"))) - 1.0)):
				J.fcall(killWave_2, [])
				pass
			var _f158 = func(e_17 = null):
				return (e_17.get("boss") if e_17 is Dictionary else J.g(e_17, "boss"))
			var G_ = J.mc_find((r3.get("enemies") if r3 is Dictionary else J.g(r3, "enemies")), _f158)
			J.fcall(eq_2, [(G_.get("base") if G_ is Dictionary else J.g(G_, "base")), "The Grand Inquisitor"])
			var _f159 = func(e_18 = null):
				return J.eq((e_18.get("base") if e_18 is Dictionary else J.g(e_18, "base")), "Templar Shieldwall")
			J.fcall(ok_2, [J.mc_some((r3.get("enemies") if r3 is Dictionary else J.g(r3, "enemies")), _f159), "his Templars"])
			var _f160 = func(e_19 = null):
				if (not J.eq(e_19, G_)):
					if e_19 is Dictionary: e_19["hp"] = J.m_round(J.div(J.n((e_19.get("maxHp") if e_19 is Dictionary else J.g(e_19, "maxHp"))), 2.0))
					else: J.sk(e_19, "hp", J.m_round(J.div(J.n((e_19.get("maxHp") if e_19 is Dictionary else J.g(e_19, "maxHp"))), 2.0)))
					pass
			J.mc_forEach((r3.get("enemies") if r3 is Dictionary else J.g(r3, "enemies")), _f160)
			if G_ is Dictionary: G_["hp"] = J.m_round((J.n((G_.get("maxHp") if G_ is Dictionary else J.g(G_, "maxHp"))) * 0.4))
			else: J.sk(G_, "hp", J.m_round((J.n((G_.get("maxHp") if G_ is Dictionary else J.g(G_, "maxHp"))) * 0.4)))
			L_GamePhasesTown.checkPhase()
			J.fcall(eq_2, [(G_.get("twist") if G_ is Dictionary else J.g(G_, "twist")), "absolve"])
			var _f161 = func(e_20 = null):
				return (not J.eq(e_20, G_))
			var _f162 = func(e_21 = null):
				return J.gt((e_21.get("hp") if e_21 is Dictionary else J.g(e_21, "hp")), J.div(J.n((e_21.get("maxHp") if e_21 is Dictionary else J.g(e_21, "maxHp"))), 2.0))
			J.fcall(ok_2, [J.mc_every(J.mc_filter((r3.get("enemies") if r3 is Dictionary else J.g(r3, "enemies")), _f161), _f162), "Absolution heals the living"])
			var g0_2 = (G_.get("hp") if G_ is Dictionary else J.g(G_, "hp"))
			L_GameRuns.hurtFoe(G_, 1000.0, "phys")
			var d1 = (J.n(g0_2) - J.n((G_.get("hp") if G_ is Dictionary else J.g(G_, "hp"))))
			var _f163 = func(e_22 = null):
				if J.eq((e_22.get("base") if e_22 is Dictionary else J.g(e_22, "base")), "Templar Shieldwall"):
					if e_22 is Dictionary: e_22["hp"] = 0.0
					else: J.sk(e_22, "hp", 0.0)
					pass
			J.mc_forEach((r3.get("enemies") if r3 is Dictionary else J.g(r3, "enemies")), _f163)
			var g1 = (G_.get("hp") if G_ is Dictionary else J.g(G_, "hp"))
			L_GameRuns.hurtFoe(G_, 1000.0, "phys")
			J.fcall(ok_2, [((J.n(g1) - J.n((G_.get("hp") if G_ is Dictionary else J.g(G_, "hp")))) > (J.n(d1) * 1.8)), "the shelter falls with the Templars"])
			J.fcall(invariants_2, ["bosses"])
		J.fcall(test_2, ["Siege bosses: the Witchfinder marks and burns and keeps Iron Faith; the Saint preaches, burns a column and rises once; the Grand Inquisitor absolves behind his Templars", _f149])
		var _f164 = func(e_23 = null):
			return L_GameKits.kitAtk(e_23)
		var _foeBlowK = _f164
		var _f165 = func():
			var g_6 = J.fcall(town_2, [40.0, {"bell": 1.0}])
			if g_6 is Dictionary: g_6["tier"] = 3.0
			else: J.sk(g_6, "tier", 3.0)
			L_GamePlayer.tally("sieges")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			J.fcall(ok_2, [LT_GameTests.says(J.fcall(renderAll_2, ["town"]), ["Tier 3: Inquisition"]), "the Town tab"])
			J.fcall(night_1, [3.0])
			var h_9 = J.fcall(renderAll_2, ["intro"])
			var _t166 = J.mc_test(_RE58, h_9)
			J.fcall(ok_2, [(J.mc_test(_RE59, h_9) if (_t166 is Array or _t166 is Dictionary or (_t166 and _t166 == _t166)) else _t166), "the tier"])
			var _t167 = J.mc_test(_RE60, h_9)
			var _t168 = (J.mc_test(_RE61, h_9) if (_t167 is Array or _t167 is Dictionary or (_t167 and _t167 == _t167)) else _t167)
			J.fcall(ok_2, [(J.mc_test(_RE62, h_9) if (_t168 is Array or _t168 is Dictionary or (_t168 and _t168 == _t168)) else _t168), "the walls"])
			J.mcall(L_UiInput.ACTIONS, "sroad", ["river"])
			J.fcall(eq_2, [J.g(L_GamePhasesTown.sg(), "road"), "river"])
			J.fcall(renderAll_2, ["river"])
			J.fcall(eq_2, [str(L_Screens._lists["siegen"].roads.filter(func(x): return x.sel).map(func(x): return x.k)), str(["river"])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var cx = J.fcall(cdx_2, ["sieges"])
			var _t169 = J.mc_test(_RE64, cx)
			var _t170 = (J.mc_test(_RE65, cx) if (_t169 is Array or _t169 is Dictionary or (_t169 and _t169 == _t169)) else _t169)
			var _t171 = (J.mc_test(_RE66, cx) if (_t170 is Array or _t170 is Dictionary or (_t170 and _t170 == _t170)) else _t170)
			J.fcall(ok_2, [(J.mc_test(_RE67, cx) if (_t171 is Array or _t171 is Dictionary or (_t171 and _t171 == _t171)) else _t171), "the Codex"])
			J.fcall(ok_2, [J.mc_test(_RE68, J.fcall(cdx_2, ["bosses"]))])
			var _f172 = func(t_5 = null):
				return (t_5.get("name") if t_5 is Dictionary else J.g(t_5, "name"))
			var _f173 = func(t_6 = null):
				return (t_6.get("rule") if t_6 is Dictionary else J.g(t_6, "rule"))
			var _f174 = func(k_1 = null):
				return J.g(J.gi(L_GameSiege2.ROADS, k_1), "name")
			var _f175 = func(k_2 = null):
				return J.g(J.gi(L_GameSiege2.ROADS, k_2), "desc")
			var _f176 = func(k_3 = null):
				return J.g(J.gi(L_GameGateRules.BOSS_ABIL, k_3), "desc")
			var _f177 = func(n_5 = null):
				return J.gi(L_GameFaithStory.BOSS_LINES, n_5)
			var L_ = J.mcall([], "concat", [J.mc_map(L_GameSiege2.STIERS, _f172), J.mc_map(L_GameSiege2.STIERS, _f173), J.mc_map(L_GameSiege2.ROAD_IDS, _f174), J.mc_map(L_GameSiege2.ROAD_IDS, _f175), J.mc_map(["witchmark", "pyre", "pillar", "sermon"], _f176), [J.g((L_GameBossKits.TWISTS.get("absolve") if L_GameBossKits.TWISTS is Dictionary else J.g(L_GameBossKits.TWISTS, "absolve")), "name"), J.g((L_GameBossKits.TWISTS.get("absolve") if L_GameBossKits.TWISTS is Dictionary else J.g(L_GameBossKits.TWISTS, "absolve")), "desc")], J.mc_flat(J.call_static("Object", "values", [L_GameSiege2.SBOSS_PASSIVE])), J.mc_flat(J.mc_map(J.mc_slice(L_GameSiege2.SIEGE_BOSSES, 1.0), _f177)), [J.gi(L_GamePhasesTown.PHASE_LINES, "The Grand Inquisitor")]])
			var _f178 = func(s_4 = null):
				return J.fcall(ok_2, [(not J.eq(J.fcall(tr_, [s_4]), s_4)), ("Turkish: " + J.s(s_4))])
			J.mc_forEach(L_, _f178)
			var _f179 = func(s_5 = null):
				return J.fcall(ok_2, [(not J.eq(J.fcall(tr_, [s_5]), s_5)), ("Turkish: " + J.s(s_5))])
			J.mc_forEach(["The Witchfinder General brands Ash with the Mark of the Witch: it takes 50% more damage for 3 turns.", "The Saint of Pyres falls, and rises again in a pillar of flame: the Martyr (+120 HP).", "The Inquisition takes your measure: the next sieges come at tier 4, Crusade.", "The crusaders fire the Crypt: its siege perk is lost for the night.", "The Grand Inquisitor comes through the smoke."], _f179)
			var _f180 = func(n_6 = null):
				return (J.gi(L_UiIcons.MAT, n_6) if J.t(J.gi(L_UiIcons.IC, n_6)) else J.gi(L_UiIcons.IC, n_6))
			J.fcall(ok_2, [J.mc_every(L_GamePhasesTown.SIEGE_NAMES, _f180), "icons"])
			var _f181 = func(n_7 = null):
				return L_GameData.bossKind(n_7)
			J.fcall(ok_2, [J.mc_every(L_GameSiege2.SIEGE_BOSSES, _f181), "bosses for mastery"])
		J.fcall(test_2, ["Sieges 2.0 on screen: the intro shows the tier and the walls, the Town tab the tier, the Codex the tiers, and every new line has Turkish", _f165])
		var _f182 = func():
			var g_7 = J.fcall(town_2, [40.0, {"crypt": 1.0, "forge": 1.0}])
			J.sk_acc(L_GameData.S, "gold", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 0.0
			else: J.sk(L_GameData.S, "dust", 0.0)
			J.fcall(ok_2, [(not J.t(L_GameSiege2.buildWork("caltrops"))), "gold first"])
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 500.0
			else: J.sk(L_GameData.S, "dust", 500.0)
			var _f183 = func(k_4 = null):
				return J.fcall(ok_2, [L_GameSiege2.buildWork(k_4), k_4])
			J.mc_forEach(L_GameSiege2.WORK_IDS, _f183)
			J.fcall(ok_2, [(not J.t(L_GameSiege2.buildWork("oil"))), "once"])
			var _f184 = func(a_6 = null, k_5 = null):
				return J.add(a_6, J.g(J.gi(L_GameSiege2.WORKS, k_5), "g"))
			J.fcall(eq_2, [J.g(L_GameData.S, "gold"), (100000.0 - J.n(J.mc_reduce(L_GameSiege2.WORK_IDS, _f184, 0.0)))])
			var _f185 = func(a_7 = null, k_6 = null):
				return J.add(a_7, J.g(J.gi(L_GameSiege2.WORKS, k_6), "d"))
			J.fcall(eq_2, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), (500.0 - J.n(J.mc_reduce(L_GameSiege2.WORK_IDS, _f185, 0.0)))])
			J.fcall(eq_2, [J.length_(J.call_static("Object", "keys", [(g_7.get("works") if g_7 is Dictionary else J.g(g_7, "works"))])), 5.0])
			var c_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [J.g((c_5.get("siege") if c_5 is Dictionary else J.g(c_5, "siege")), "works")]), J.call_static("JSON", "stringify", [(g_7.get("works") if g_7 is Dictionary else J.g(g_7, "works"))]), "saved"])
			var v = J.fcall(mkMinion_2, [{"lvl": 40.0, "role": "vanguard"}])
			J.fcall(night_1, [1.0])
			L_GamePhasesTown.beginSiege()
			var r_7 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var _f186 = func(e_24 = null):
				return (J.g((e_24.get("dots") if e_24 is Dictionary else J.g(e_24, "dots")), "bleed") if J.t((e_24.get("dots") if e_24 is Dictionary else J.g(e_24, "dots"))) else (e_24.get("dots") if e_24 is Dictionary else J.g(e_24, "dots")))
			J.fcall(ok_2, [J.mc_every((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), _f186), "caltrops"])
			var _f187 = func(e_25 = null):
				return J.eq(L_GameGateRules.rowOf(e_25), "f")
			var _f188 = func(e_26 = null):
				return J.lt((e_26.get("hp") if e_26 is Dictionary else J.g(e_26, "hp")), (e_26.get("maxHp") if e_26 is Dictionary else J.g(e_26, "maxHp")))
			J.fcall(ok_2, [J.mc_every(J.mc_filter((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), _f187), _f188), "oil on the front row"])
			J.fcall(ok_2, [J.ge((v.get("mw") if v is Dictionary else J.g(v, "mw")), (J.m_round((J.n((v.get("maxHp") if v is Dictionary else J.g(v, "maxHp"))) * J.n(L_GameSiege2.PALISADE_K))) - 1.0)), "the palisade"])
			J.fcall(fix_2, [0.99])
			var _f189 = func(e_27 = null):
				if e_27 is Dictionary: e_27["hp"] = 0.0
				else: J.sk(e_27, "hp", 0.0)
			J.mc_forEach((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), _f189)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
			var _f190 = func(e_28 = null):
				return J.le((e_28.get("hp") if e_28 is Dictionary else J.g(e_28, "hp")), ((J.n((e_28.get("maxHp") if e_28 is Dictionary else J.g(e_28, "maxHp"))) * (1.0 - J.n(L_GameSiege2.CATAPULT_K))) + 1.0))
			J.fcall(ok_2, [J.mc_every((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), _f190), "the catapult"])
			var b_9 = J.gi((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), 0.0)
			var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var h_10 = (P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp"))
			J.fcall(ok_2, [L_GameSiege2.wardStone(b_9, "decree"), "the stones break a Decree"])
			J.fcall(ok_2, [(not J.t(L_GameSiege2.wardStone(b_9, "decree"))), "once a wave"])
			J.fcall(ok_2, [(not J.t(L_GameSiege2.wardStone(b_9, "purge"))), "not every move"])
			if r_7 is Dictionary: r_7["wsU"] = 0.0
			else: J.sk(r_7, "wsU", 0.0)
			L_GameGateRules.fireAbility(b_9, "decree")
			J.fcall(eq_2, [(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")), h_10, "a broken Decree does nothing"])
			var _f191 = func(e_29 = null):
				if e_29 is Dictionary: e_29["hp"] = 0.0
				else: J.sk(e_29, "hp", 0.0)
			J.mc_forEach((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), _f191)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
			J.fcall(eq_2, [(r_7.get("wsU") if r_7 is Dictionary else J.g(r_7, "wsU")), 0.0, "the stones are whole again next wave"])
			L_GameRuns.returnTown()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var hh = J.fcall(renderAll_2, ["works"])
			var _t192 = J.mc_test(_RE69, hh)
			var _t193 = (J.mc_test(_RE70, hh) if (_t192 is Array or _t192 is Dictionary or (_t192 and _t192 == _t192)) else _t192)
			J.fcall(ok_2, [(J.mc_test(_RE71, hh) if (_t193 is Array or _t193 is Dictionary or (_t193 and _t193 == _t193)) else _t193)])
			J.fcall(invariants_2, ["works"])
		J.fcall(test_2, ["Siege works: built once in town, each serves every siege: caltrops, oil, palisade, catapult and the Ward stones", _f182])
		var _f194 = func():
			var g_8 = J.fcall(town_2, [40.0])
			var i_5 = 0.0
			var _first195 = true
			while true:
				if not _first195:
					i_5 = J.n(i_5) + 1.0
					pass
				_first195 = false
				if not (J.lt(i_5, 8.0)):
					break
				L_GameSiege2.stierMove(true)
				pass
			J.fcall(eq_2, [(g_8.get("tier") if g_8 is Dictionary else J.g(g_8, "tier")), 5.0])
			J.fcall(eq_2, [(g_8.get("arc") if g_8 is Dictionary else J.g(g_8, "arc")), 4.0, "four passages"])
			var _f196 = func(n_8 = null):
				return J.mc_test(_RE72, (n_8.get("m") if n_8 is Dictionary else J.g(n_8, "m")))
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f196), "the arc"])
			J.fcall(eq_2, [(g_8.get("pd") if g_8 is Dictionary else J.g(g_8, "pd")), 1.0, "the Purge is due"])
			J.fcall(eq_2, [L_GamePlayer.T_("stier5"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
			else: J.sk(L_GameData.S, "dread", 5.0)
			J.fcall(eq_2, [L_GameSiege2.siegeTier(), 5.0, "the Purge ignores the dread"])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [5.0])
			J.fcall(eq_2, [L_GameSiege2.siegeRoad(), "all", "every wall"])
			J.fcall(ok_2, [(not J.t(L_GameSiege2.siegeRoadPick("north"))), "no wall to choose"])
			J.fcall(ok_2, [(not J.mc_test(_RE73, J.fcall(renderAll_2, ["purge intro"]))), "no wall chips"])
			L_GamePhasesTown.beginSiege()
			var r_8 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(ok_2, [(r_8.get("purge") if r_8 is Dictionary else J.g(r_8, "purge"))])
			J.fcall(eq_2, [(r_8.get("rooms") if r_8 is Dictionary else J.g(r_8, "rooms")), L_GameFights.PURGE_WAVES])
			var _t197 = ((r_8.get("rank2") if r_8 is Dictionary else J.g(r_8, "rank2")) if J.t((J.length_((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies"))) >= 1.0)) else (J.length_((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies"))) >= 1.0))
			J.fcall(ok_2, [((J.length_((r_8.get("rank2") if r_8 is Dictionary else J.g(r_8, "rank2"))) >= 1.0) if (_t197 is Array or _t197 is Dictionary or (_t197 and _t197 == _t197)) else _t197), "the Purge comes in two ranks"])
			while J.lt((r_8.get("room") if r_8 is Dictionary else J.g(r_8, "room")), (J.n((r_8.get("rooms") if r_8 is Dictionary else J.g(r_8, "rooms"))) - 1.0)):
				J.fcall(killWave_2, [])
				pass
			var _f198 = func(e_30 = null):
				return (e_30.get("boss") if e_30 is Dictionary else J.g(e_30, "boss"))
			J.fcall(eq_2, [J.g(J.mc_find((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies")), _f198), "base"), "The Grand Inquisitor"])
			J.fcall(killWave_2, [])
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			J.fcall(ok_2, [(not J.t((g_8.get("pd") if g_8 is Dictionary else J.g(g_8, "pd"))))])
			J.fcall(eq_2, [(g_8.get("tier") if g_8 is Dictionary else J.g(g_8, "tier")), L_GameSiege2.PURGE_RESET])
			J.fcall(eq_2, [J.g((g_8.get("purge") if g_8 is Dictionary else J.g(g_8, "purge")), "won"), 1.0])
			J.fcall(ok_2, [J.gt(J.g((g_8.get("peace") if g_8 is Dictionary else J.g(g_8, "peace")), "until"), (J.n(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameSiege2.PEACE_DAYS)) - 1.0))])
			J.fcall(eq_2, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Inquisition"), 1.0, "his heart"])
			J.fcall(ok_2, [L_GameForge.hfInfo("The Inquisition"), "the Forge works it"])
			J.fcall(eq_2, [L_GamePlayer.T_("purgeWon"), 1.0])
			L_GameRuns.returnTown()
			J.fcall(ok_2, [J.le(L_GameDread.dreadOf(), J.add(L_GameSiege2.PEACE_DREAD, 1.0)), "Calm (one dawn of drift)"])
			J.fcall(ok_2, [L_GameSiege2.siegePeace()])
			var _o199 = L_GameData.S
			var _t200 = J.add((_o199.get("day") if _o199 is Dictionary else J.g(_o199, "day")), 5.0)
			if _o199 is Dictionary: _o199["day"] = _t200
			else: J.sk(_o199, "day", _t200)
			L_GamePhasesTown.siegeTick()
			J.fcall(eq_2, [(g_8.get("next") if g_8 is Dictionary else J.g(g_8, "next")), 0.0, "no siege in the peace"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			J.fcall(ok_2, [J.mc_test(_RE74, J.fcall(renderAll_2, ["peace"]))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g((g_8.get("peace") if g_8 is Dictionary else J.g(g_8, "peace")), "until")
			else: J.sk(L_GameData.S, "day", J.g((g_8.get("peace") if g_8 is Dictionary else J.g(g_8, "peace")), "until"))
			L_GamePhasesTown.siegeTick()
			J.fcall(ok_2, [J.gt((g_8.get("next") if g_8 is Dictionary else J.g(g_8, "next")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "the sieges return"])
			var c_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [J.g((c_6.get("siege") if c_6 is Dictionary else J.g(c_6, "siege")), "purge")]), J.call_static("JSON", "stringify", [(g_8.get("purge") if g_8 is Dictionary else J.g(g_8, "purge"))])])
			J.fcall(eq_2, [J.g(J.g((c_6.get("siege") if c_6 is Dictionary else J.g(c_6, "siege")), "peace"), "until"), J.g((g_8.get("peace") if g_8 is Dictionary else J.g(g_8, "peace")), "until")])
			g_8 = J.fcall(town_2, [40.0])
			if g_8 is Dictionary: g_8["tier"] = 4.0
			else: J.sk(g_8, "tier", 4.0)
			L_GameSiege2.stierMove(true)
			L_GameSiege2.stierMove(true)
			J.fcall(eq_2, [(g_8.get("pd") if g_8 is Dictionary else J.g(g_8, "pd")), 1.0])
			J.fcall(eq_2, [float(L_Screens.siege_plan().waves.size()), L_GameFights.PURGE_WAVES, "the plan shows the Purge's own waves"])
			J.fcall(mkMinion_2, [{"lvl": 40.0}])
			J.fcall(night_1, [5.0])
			L_GamePhasesTown.beginSiege()
			J.fcall(eq_2, [L_GameData.S.run.rooms, L_GameFights.PURGE_WAVES])
			var _f201 = func(e_31 = null):
				if e_31 is Dictionary: e_31["hp"] = 1000000000.0
				else: J.sk(e_31, "hp", 1000000000.0)
				if e_31 is Dictionary: e_31["maxHp"] = 1000000000.0
				else: J.sk(e_31, "maxHp", 1000000000.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f201)
			var _f202 = func(m_19 = null):
				if m_19 is Dictionary: m_19["hp"] = 0.0
				else: J.sk(m_19, "hp", 0.0)
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f202)
			L_GamePhasesTown.siegeLost(false)
			L_GamePhasesTown.siegeEnd()
			J.fcall(ok_2, [(not J.t((g_8.get("pd") if g_8 is Dictionary else J.g(g_8, "pd")))), "lost"])
			J.fcall(eq_2, [(g_8.get("tier") if g_8 is Dictionary else J.g(g_8, "tier")), L_GameSiege2.PURGE_RESET])
			J.fcall(ok_2, [(not J.t((g_8.get("peace") if g_8 is Dictionary else J.g(g_8, "peace")))), "no peace"])
			J.fcall(invariants_2, ["purge"])
		J.fcall(test_2, ["The Inquisition: a passage at each new tier, then the Purge; breaking it brings the peace and a heart, losing it drops the tier", _f194])
		var _f203 = func():
			var g_9 = J.fcall(town_2, [40.0])
			if g_9 is Dictionary: g_9["tier"] = 3.0
			else: J.sk(g_9, "tier", 3.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.n((g_9.get("next") if g_9 is Dictionary else J.g(g_9, "next"))) - 1.0)
			else: J.sk(L_GameData.S, "day", (J.n((g_9.get("next") if g_9 is Dictionary else J.g(g_9, "next"))) - 1.0))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var h_11 = J.fcall(renderAll_2, ["plan"])
			J.fcall(ok_2, [LT_GameTests.says(h_11, ["Hold a watch for the siege"]), "the waves with kits"])
			J.fcall(ok_2, [L_GameSiege2.siegeRoadPick("north"), "the wall can be picked the day before"])
			J.fcall(eq_2, [J.g(L_GamePhasesTown.sg(), "road"), "north"])
			var _f207 = func(id = null):
				return J.fcall(ok_2, [J.gi(L_GamePlayer.TITLE, id), id])
			J.mc_forEach(["s_unburnt", "s_road", "s_tiers", "s_pyre", "s_works"], _f207)
			if g_9 is Dictionary: g_9["arc"] = 4.0
			else: J.sk(g_9, "arc", 4.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var cx_1 = J.fcall(cdx_2, ["sieges"])
			var _t208 = J.mc_test(_RE69, cx_1)
			J.fcall(ok_2, [(J.mc_test(_RE72, cx_1) if (_t208 is Array or _t208 is Dictionary or (_t208 and _t208 == _t208)) else _t208)])
			var _f209 = func(k_7 = null):
				return J.g(J.gi(L_GameSiege2.WORKS, k_7), "name")
			var _f210 = func(k_8 = null):
				return J.g(J.gi(L_GameSiege2.WORKS, k_8), "desc")
			var _f211 = func(a_8 = null):
				return (a_8.get("name") if a_8 is Dictionary else J.g(a_8, "name"))
			var _f212 = func(a_9 = null):
				return (a_9.get("m") if a_9 is Dictionary else J.g(a_9, "m"))
			var _f213 = func(id_1 = null):
				return J.g(J.gi(L_GamePlayer.TITLE, id_1), "name")
			var _f214 = func(id_2 = null):
				return J.g(J.gi(L_GamePlayer.TITLE, id_2), "req")
			var _f215 = func(s_6 = null):
				return J.fcall(ok_2, [(not J.eq(J.fcall(tr_, [s_6]), s_6)), ("Turkish: " + J.s(s_6))])
			J.mc_forEach(J.mcall([], "concat", [J.mc_map(L_GameSiege2.WORK_IDS, _f209), J.mc_map(L_GameSiege2.WORK_IDS, _f210), J.mc_map(L_GameSiege2.SIEGE_ARC, _f211), J.mc_map(L_GameSiege2.SIEGE_ARC, _f212), [J.g((L_GameSiege2.ROADS.get("all") if L_GameSiege2.ROADS is Dictionary else J.g(L_GameSiege2.ROADS, "all")), "desc")], J.mc_map(["s_unburnt", "s_road", "s_tiers", "s_pyre", "s_works"], _f213), J.mc_map(["s_unburnt", "s_road", "s_tiers", "s_pyre", "s_works"], _f214)]), _f215)
		J.fcall(test_2, ["Sieges 2.0, part two on screen: the planning card once warned, the titles, the Codex and Turkish", _f203])
	J.fcall(_f120, [])
	var G = LT_GameTests
	G.test("Siege night (R118): the town from above with the camp on the chosen road and the guarded building picked, and every action still on the page", func():
		G.fresh(40.0)
		var S_: Dictionary = L_GameData.S
		S_["build"] = {"crypt": 2.0, "forge": 1.0, "altar": 1.0}
		for i in 2: G.mkMinion({"lvl": 20.0})
		S_["reserve"] = [S_.army.pop_back()]
		S_["run"] = null
		S_["mode"] = "town"
		L_UiIcons.ui["tab"] = "gates"
		G.eq(L_Inside.world().scene, "yard", "by day the page decides what the field shows")
		L_GamePhasesTown.startSiege()
		var at := func(sel, road: String) -> void:
			var w = L_Inside.world()
			G.eq(str([w.scene, w.sel, w.get("night"), w.life.land.siege]), str(["town", sel, true, {"in": 0, "road": road}]))
		at.call("crypt", "grave")
		var page = G.renderAll("siege")
		for a in ["siegego", "sroad|north", "sroad|river", "sroad|grave", "sguard|crypt", "sguard|forge", "sguard|altar", "swall|" + J.s(S_.reserve[0].uid), "mdet|" + J.s(S_.army[0].uid)]:
			G.ok(page.contains("data-a=\"%s\"" % a.get_slice("|", 0) + (" data-k=\"%s\"" % a.get_slice("|", 1) if a.contains("|") else "")), a)
		L_Inside.press("sroad", "river")
		L_Inside.press("sguard", "forge")
		at.call("forge", "river")
		L_Inside.press("sguard", "market")
		at.call("forge", "river")   # not a building of yours to guard
		S_.siege["dmg"] = "altar"
		at.call(null, "river")
		L_Inside.press("sguard", "crypt")
		G.eq(S_.siege.guard, "forge", "no choice while one lies in ruins")
		S_.siege["dmg"] = null
		S_.siege["pd"] = 1.0
		at.call("forge", "all"))

static var _RE0 = J.re("siege-warn", "")
static var _RE1 = J.re("siege-line", "")
static var _RE3 = J.re("The living march on the necropolis tomorrow at dusk", "")
static var _RE7 = J.re("Siege: in 1 day", "")
static var _RE10 = J.re("class=\"win siege-intro\"", "")
static var _RE11 = J.re("The living are at the walls", "")
static var _RE12 = J.re("data-a=\"siegego\"", "")
static var _RE13 = J.re("marched on a raid tonight", "")
static var _RE14 = J.re("Crypt: minions have \\+5% max HP", "")
static var _RE15 = J.re("Forge: attackers have 5% less armor", "")
static var _RE16 = J.re("army is full", "")
static var _RE17 = J.re("Raise to the Reserve", "")
static var _RE18 = J.re("Siege &middot; Wave 1\\/3", "")
static var _RE19 = J.re("Abandon the walls", "")
static var _RE20 = J.re("Siege &middot; The necropolis holds", "")
static var _RE21 = J.re("Back to the necropolis", "")
static var _RE22 = J.re("The living", "")
static var _RE23 = J.re("Militia Spearman", "")
static var _RE25 = J.re("Sieges fought \\/ held", "")
static var _RE26 = J.re("Siege on the necropolis", "")
static var _RE27 = J.re("Held", "")
static var _RE28 = J.re("necropolis held", "")
static var _RE29 = J.re("class=\"win siege-lost\"", "")
static var _RE30 = J.re("Wait for dawn", "")
static var _RE35 = J.re("every 7 to 10 days", "")
static var _RE36 = J.re("3 waves on the normal battle screen", "")
static var _RE37 = J.re("Inquisitor Captain", "")
static var _RE38 = J.re("50% of its current level", "")
static var _RE39 = J.re("10% of the gold you carry", "")
static var _RE40 = J.re("Buildings on the walls", "")
static var _RE41 = J.re("Minions have \\+5% max HP per level", "")
static var _RE42 = J.re("^siege", "")
static var _RE43 = J.re("#(2a3a8a|5a3a9a)", "i")
static var _RE44 = J.re("data-a=\"sguard\"", "")
static var _RE45 = J.re("data-a=\"sguard\" data-k=\"altar\"", "")
static var _RE47 = J.re("The Altar stood under your guard all night", "")
static var _RE48 = J.re("The Forge you guarded was spared", "")
static var _RE49 = J.re("With the Forge under guard they took what they could carry instead: \\d+ gold", "")
static var _RE50 = J.re("With the Forge under guard", "")
static var _RE52 = J.re("ATK [0-9]+ &middot; Wall", "")
static var _RE53 = J.re("Nobody waits in the Reserve", "")
static var _RE54 = J.re("data-a=\"swall\"", "")
static var _RE55 = J.re("tier 2, Templars", "")
static var _RE56 = J.re("burnt tonight", "")
static var _RE58 = J.re("Tier 3: Inquisition", "")
static var _RE59 = J.re("4 waves", "")
static var _RE60 = J.re("data-a=\"sroad\" data-k=\"north\"", "")
static var _RE61 = J.re("River gate", "")
static var _RE62 = J.re("On the wall", "")
static var _RE64 = J.re("Siege tiers", "")
static var _RE65 = J.re("Templars", "")
static var _RE66 = J.re("North road", "")
static var _RE67 = J.re("Hound Master", "")
static var _RE68 = J.re("The Grand Inquisitor", "")
static var _RE69 = J.re("Siege works", "")
static var _RE70 = J.re("Corpse catapult", "")
static var _RE71 = J.re("built", "")
static var _RE72 = J.re("The last crusade", "")
static var _RE73 = J.re("data-a=\"sroad\"", "")
static var _RE74 = J.re("The Inquisition's peace", "")
