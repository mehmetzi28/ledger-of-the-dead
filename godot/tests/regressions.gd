# Translated from src/groups/regressions.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Regressions
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var _finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var _fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var _BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var _cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var _mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var _eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var _cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				var b = J.fcall(bossFight, [0.0])
				var m = J.fcall(foe, [{"role": "mender", "name": "Marrow Mite", "base": "Marrow Mite"}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), m)
				J.fcall(seed_, [7.0])
				var i = 0.0
				var _first5 = true
				while true:
					if not _first5:
						i = J.n(i) + 1.0
						pass
					_first5 = false
					if not (J.lt(i, 40.0)):
						break
					if b is Dictionary: b["summoned"] = 0.0
					else: J.sk(b, "summoned", 0.0)
					var _f6 = func(e = null):
						return (J.eq(e, b) if J.t(J.eq(e, b)) else J.eq(e, m))
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f6))
					L_GameGateRules.summonAdd(b)
					var _f7 = func(e_1 = null):
						return (J.gt((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp")), 0.0) if J.t(J.eq((e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role")), "mender")) else J.eq((e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role")), "mender"))
					J.fcall(ok, [(J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f7)) <= 1.0), ("try " + J.s(i))])
					pass
			var _f8 = func():
				L_GamePlayer.notify("old news")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.fcall(eq, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 0.0, "old notes gone"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.set_len(L_GamePlayer.MOMENTS, 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 1.0)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 1.0)
				L_GamePlayer.checkTitles()
				var _f9 = func(x = null):
					return J.mc_test(_RE0, (x.get("m") if x is Dictionary else J.g(x, "m")))
				var n = J.mc_filter((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f9)
				J.fcall(eq, [(float(n.size()) if n is Array else J.length_(n)), 1.0, "one note"])
				J.fcall(ok, [J.mc_test(_RE1, J.g((n[0] if n is Array and n.size() > 0 else J.gi(n, 0.0)), "m"))])
				var _f10 = func(x_1 = null):
					return J.mc_test(_RE2, (x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t")))
				J.fcall(ok, [J.mc_some(L_GamePlayer.MOMENTS, _f10)])
			var _f11 = func():
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 2.0)
				var h = J.fcall(renderAll, ["strip"])
				var _t12 = J.mc_test(_RE3, h)
				J.fcall(ok, [(J.mc_test(_RE4, h) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
				J.fcall(ok, [J.mc_test(_RE5, J.fcall(renderAll, ["sp"]))])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
				J.fcall(ok, [(not J.mc_test(_RE6, J.fcall(renderAll, ["none"])))])
				var m_1 = J.fcall(mkMinion, [{"role": "mender"}])
				if m_1 is Dictionary: m_1["hp"] = 1.0
				else: J.sk(m_1, "hp", 1.0)
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0, "atk": 1.0}])]])
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				var _f13 = func(l = null):
					return J.mc_test(_RE7, (l.get("m") if l is Dictionary else J.g(l, "m")))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f13), "mends itself"])
				L_GameRuns.flee()
				J.fcall(raiseScene, [[J.fcall(corpse, [{"elite": true, "aff": ["warded", "vampiric"]}])], 5.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				h = J.fcall(renderAll, ["raise"])
				var _t14 = J.mc_test(_RE8, h)
				J.fcall(ok, [(J.mc_test(_RE9, h) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)])
				J.fcall(ok, [J.mc_test(_RE10, h)])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(ok, [J.mc_test(_RE11, J.fcall(renderAll, ["fold labels"]))])
			return J.fcall(J.get_global("steps"), [["Call the Swarm never adds a second enemy mender (bug found in play-testing)", _f4], ["notes clear when a run starts, and titles earned together make one note and a banner", _f8], ["on phones the point buttons sit at the top while points wait; wording fixes", _f11]])
		J.fcall(test, ["Play-test: Call the Swarm never adds a second enemy mender (bug found in play-testing) (and 2 more)", _f3])
		var _f15 = func():
			var _f16 = func():
				var h_1 = J.fcall(renderAll, ["rail"])
				var r = J.mc_slice(h_1, J.mc_indexOf(h_1, "class=\"rail\""))
				var _t17 = (J.mc_indexOf(r, "h-quest") > (-1.0))
				J.fcall(ok, [((J.mc_indexOf(r, "h-quest") < J.mc_indexOf(r, "h-status")) if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else _t17), "quest above status"])
				L_GamePlayer.newGame()
				J.fcall(ok, [(L_GamePlayer.OPEN_HELP.get("on") if L_GamePlayer.OPEN_HELP is Dictionary else J.g(L_GamePlayer.OPEN_HELP, "on")), "a new game is marked new"])
				if L_GamePlayer.OPEN_HELP is Dictionary: L_GamePlayer.OPEN_HELP["on"] = false
				else: J.sk(L_GamePlayer.OPEN_HELP, "on", false)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
				else: J.sk(L_UiIcons.ui, "confirm", "new")
				J.mcall(L_UiInput.ACTIONS, "newgame", [])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
				J.fcall(ok, [J.mc_test(_RE12, J.fcall(renderAll, ["gates"])), "guide link"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "help"
				else: J.sk(L_UiIcons.ui, "tab", "help")
				J.fcall(ok, [J.mc_test(_RE13, J.fcall(renderAll, ["guide"])), "the guide keeps its button"])
			var _f18 = func():
				J.fcall(eq, [J.g((L_GamePhasesTown.BOUNTIES.get("kills") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "kills")), "n"), 50.0])
				J.fcall(eq, [J.g((L_GamePhasesTown.BOUNTIES.get("elites") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "elites")), "n"), 4.0])
				J.fcall(eq, [J.g((L_GamePhasesTown.BOUNTIES.get("rooms") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "rooms")), "n"), 12.0])
				J.fcall(eq, [J.g((L_GamePhasesTown.BOUNTIES.get("bosses") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "bosses")), "n"), 3.0])
				J.fcall(eq, [J.g((L_GamePhasesTown.BOUNTIES.get("poison") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "poison")), "n"), 30.0])
			return J.fcall(J.get_global("steps"), [["the daily quest sits at the top of the side panel, and a new game opens on the Gates tab with a link to How to play", _f16], ["bounties ask for more", _f18]])
		J.fcall(test, ["Requests: the daily quest sits at the top of the side panel, and a new game opens on the Gates tab with a link to How to play; bounties ask for more", _f15])
	J.fcall(_f1, [])
	var _f19 = func():
		var _d20 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d20.get("test") if _d20 is Dictionary else J.g(_d20, "test"))
		var ok_1 = (_d20.get("ok") if _d20 is Dictionary else J.g(_d20, "ok"))
		var eq_1 = (_d20.get("eq") if _d20 is Dictionary else J.g(_d20, "eq"))
		var fresh_1 = (_d20.get("fresh") if _d20 is Dictionary else J.g(_d20, "fresh"))
		var foe_1 = (_d20.get("foe") if _d20 is Dictionary else J.g(_d20, "foe"))
		var arena_1 = (_d20.get("arena") if _d20 is Dictionary else J.g(_d20, "arena"))
		var renderAll_1 = (_d20.get("renderAll") if _d20 is Dictionary else J.g(_d20, "renderAll"))
		var _f21 = func(s = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs22 = J.exc_save()
			var _rv23 = L_UiView.trText(s)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv23
		var tr_ = _f21
		var _f24 = func():
			var _f25 = func():
				J.fcall(fresh_1, [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
				else: J.sk(L_UiIcons.ui, "title", false)
				var fakeTop = {"outerHTML": ""}
				var m_2 = {"innerHTML": ""}
				var r_1 = {"children": [], "innerHTML": ""}
				var q = (L_UiIcons.app.get("querySelector") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelector"))
				if L_UiIcons.app is Dictionary: L_UiIcons.app["firstElementChild"] = fakeTop
				else: J.sk(L_UiIcons.app, "firstElementChild", fakeTop)
				var _f26 = func(s_1 = null):
					return (m_2 if (s_1 is String and s_1 == ".main") else (r_1 if (s_1 is String and s_1 == ".rail") else null))
				if L_UiIcons.app is Dictionary: L_UiIcons.app["querySelector"] = _f26
				else: J.sk(L_UiIcons.app, "querySelector", _f26)
				var _xs27 = J.exc_save()
				J.call_static("Object", "assign", [L_UiInput.PAINTED, {"top": fakeTop, "hdr": "", "main": "TITLE", "rail": [], "tail": "", "lang": (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang"))}])
				pass
				if J.exc == null:
					if L_UiIcons.app is Dictionary: L_UiIcons.app["innerHTML"] = ""
					else: J.sk(L_UiIcons.app, "innerHTML", "")
					pass
					if J.exc == null:
						L_UiInput.paintApp("<header class=\"top\">H</header>", "<p>GATES</p>", ["<div>R</div>"], "")
						pass
						if J.exc == null:
							var _t28 = J.mc_includes((L_UiIcons.app.get("innerHTML") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "innerHTML")), "<header class=\"top\">")
							J.fcall(ok_1, [(J.mc_includes((L_UiIcons.app.get("innerHTML") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "innerHTML")), "GATES") if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else _t28), "a full repaint: header, main column and rails"])
							pass
							if J.exc == null:
								J.fcall(eq_1, [(fakeTop.get("outerHTML") if fakeTop is Dictionary else J.g(fakeTop, "outerHTML")), "", "the old shell was not swapped for the header"])
								pass
				J.del(L_UiIcons.app, "firstElementChild")
				if L_UiIcons.app is Dictionary: L_UiIcons.app["querySelector"] = q
				else: J.sk(L_UiIcons.app, "querySelector", q)
				for k in J.keys(L_UiInput.PAINTED):
					J.del(L_UiInput.PAINTED, k)
					pass
				J.exc_restore(_xs27)
			var _f29 = func():
				J.fcall(fresh_1, [5.0])
				var r_2 = J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1.0, "maxHp": 1.0}])]])
				if r_2 is Dictionary: r_2["tt"] = 0.0
				else: J.sk(r_2, "tt", 0.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(eq_1, [(r_2.get("tt") if r_2 is Dictionary else J.g(r_2, "tt")), 1.0, "one turn, one room"])
				J.fcall(fresh_1, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["rec"] = {}
				else: J.sk(L_GameData.S, "rec", {})
				var r2 = J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1.0, "maxHp": 1.0}])]])
				if r2 is Dictionary: r2["tt"] = 4.0
				else: J.sk(r2, "tt", 4.0)
				if r2 is Dictionary: r2["cleared"] = true
				else: J.sk(r2, "cleared", true)
				if r2 is Dictionary: r2["sweep"] = 1.0
				else: J.sk(r2, "sweep", 1.0)
				L_GameGateRules.recRun(r2, "cleared")
				J.fcall(ok_1, [(not (J.t(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast")) and J.t(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), 0.0)))), "no record from a sweep"])
				J.del(r2, "sweep")
				L_GameGateRules.recRun(r2, "cleared")
				J.fcall(eq_1, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), 0.0), "t"), 4.0])
			var _f30 = func():
				J.fcall(fresh_1, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})
				else: J.sk(L_GameData.S, "build", ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {}))
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "altar", 3.0)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"altar": {"3": "a"}}
				else: J.sk(L_GameData.S, "spec", {"altar": {"3": "a"}})
				J.fcall(eq_1, [L_GameTown2.skillK(), 0.95, "the Blood Altar discount"])
				var _f31 = func(x_2 = null):
					return (x_2.get("cost") if x_2 is Dictionary else J.g(x_2, "cost"))
				for s_2 in J.iter(J.mc_filter(L_GameSkillsMarket.SKILLS, _f31)):
					var c = L_GameFaithStory.skCost(s_2)
					J.fcall(eq_1, [c, J.m_round(c), (J.s((s_2.get("name") if s_2 is Dictionary else J.g(s_2, "name"))) + " costs whole mana")])
					pass
			return J.fcall(J.get_global("steps"), [["leaving the title screen paints the whole game, not only the header", _f25], ["the fastest-clear record counts the turn that wins each room, and a sweep sets none", _f29], ["skill mana costs are whole numbers", _f30]])
		J.fcall(test_1, ["Bug hunt: leaving the title screen paints the whole game, not only the header (and 2 more)", _f24])
		var _f32 = func():
			var _f33 = func():
				J.fcall(fresh_1, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["rec"] = {"fast": {"0": {"t": 1.0, "day": 1.0, "heat": 0.0}}}
				else: J.sk(L_GameData.S, "rec", {"fast": {"0": {"t": 1.0, "day": 1.0, "heat": 0.0}}})
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_2 = J.fcall(renderAll_1, ["best 1 turn"])
				J.fcall(ok_1, [J.mc_includes(h_2, "Best 1 turn<"), "Best 1 turn"])
				J.fcall(ok_1, [(not J.mc_includes(h_2, "1 turns"))])
				J.fcall(eq_1, [L_GameSkillsMarket.theName("The Rat King"), "the Rat King"])
			var _f34 = func():
				J.fcall(eq_1, [L_UiView.trSuffix("%20'i"), "%20'si"])
				J.fcall(eq_1, [L_UiView.trSuffix("%30'ini"), "%30'unu"])
				J.fcall(eq_1, [L_UiView.trSuffix("%40'ine"), "%40'ına"])
				J.fcall(eq_1, [L_UiView.trSuffix("%25'inde"), "%25'inde"])
				J.fcall(eq_1, [L_UiView.trSuffix("%7'luk"), "%7'lik"])
				J.fcall(eq_1, [L_UiView.trSuffix("kat 30'de"), "kat 30'da"])
				J.fcall(eq_1, [L_UiView.trSuffix("seviye 40'den"), "seviye 40'tan"])
				J.fcall(eq_1, [L_UiView.trSuffix("20'yi"), "20'yi"])
				J.fcall(eq_1, [L_UiView.trSuffix("3'te"), "3'te"])
				J.fcall(eq_1, [L_UiView.trSuffix("%12.5'i"), "%12.5'i"])
				J.fcall(eq_1, [L_UiView.trSuffix("x2'den"), "x2'den"])
				J.fcall(ok_1, [J.mc_includes(J.fcall(tr_, ["Rank 2: Deal 50% of your Siphon and freeze your target for 1 turn. Bosses resist 40% of the time."]), "%50'si"), "a rank line: label and sentence"])
				J.fcall(ok_1, [J.mc_startsWith(J.fcall(tr_, ["Petrified: Enemy crits cannot crit you: they land as plain hits and open no wound."]), "Taşlaşmış: Düşman"), "a label before a sentence with a colon"])
				J.fcall(ok_1, [(not J.mc_test(_RE14, J.fcall(tr_, ["Clear the Throne of Ash to unlock New Game+ 1. You start again at level 1 with your titles, your bestiary and one unique, against foes with 15% more HP and attack that pay 25% more XP and gold."]))), "the New Game+ note"])
				J.fcall(ok_1, [J.mc_startsWith(J.fcall(tr_, ["“Write your own name, and let the rest rest.”"]), "“Kendi"), "a quoted line"])
				J.fcall(eq_1, [J.fcall(tr_, ["Best 1 turn"]), "En iyi 1 tur"])
			return J.fcall(J.get_global("steps"), [["plurals read \"Best 1 turn\"; a boss name mid-sentence reads \"the Rat King\"", _f33], ["Turkish endings follow the number (\"%20'si\", \"%30'u\", \"kat 30'da\")", _f34]])
		J.fcall(test_1, ["Bug hunt: plurals read \"Best 1 turn\"; a boss name mid-sentence reads \"the Rat King\"; Turkish endings follow the number (\"%20'si\", \"%30'u\", \"kat 30'da\")", _f32])
		var _f35 = func():
			var _f36 = func():
				J.fcall(fresh_1, [])
				L_GameModes.newGameMode("story")
				J.fcall(eq_1, [L_GameModes.modeLabel(L_GameData.S), "Story"])
				J.fcall(fresh_1, [])
				L_GameModes.newGameMode("hardened")
				J.fcall(eq_1, [L_GameModes.modeLabel(L_GameData.S), "Hardened"])
				J.fcall(fresh_1, [])
				L_GameModes.newGameMode("custom", {"foeHp": 80.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 100.0})
				J.fcall(eq_1, [L_GameModes.modeLabel(L_GameData.S), "Custom"])
				J.fcall(ok_1, [J.mc_test(_RE15, J.mcall((L_GamePhasesTown.SIEGE_PERK.get("ossuary") if L_GamePhasesTown.SIEGE_PERK is Dictionary else J.g(L_GamePhasesTown.SIEGE_PERK, "ossuary")), "t", [J.add(L_GamePhasesTown.SIEGE_OSS_REF, 1.0)])), "no \"level -0\""])
				J.fcall(ok_1, [J.mc_test(_RE16, J.mcall((L_GamePhasesTown.SIEGE_PERK.get("ossuary") if L_GamePhasesTown.SIEGE_PERK is Dictionary else J.g(L_GamePhasesTown.SIEGE_PERK, "ossuary")), "t", [1.0]))])
			var _f37 = func():
				J.fcall(fresh_1, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})
				else: J.sk(L_GameData.S, "build", ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {}))
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
				else: J.sk(L_GameData.S, "watches", 1.0)
				var d0 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				J.fcall(ok_1, [(not J.t(L_GameResearch.rsStudyWhy())), "can study"])
				L_GameResearch.rsStudy()
				J.fcall(ok_1, [(J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(d0, 1.0)) if J.t(J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(d0, 1.0))) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")), "the day closed"])
				J.fcall(ok_1, [(J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if J.t(J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"))])
				J.fcall(fresh_1, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 2.0
				else: J.sk(L_GameData.S, "watches", 2.0)
				var d1 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 1.0)
				L_GameResearch.rsStudy()
				J.fcall(eq_1, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), d1, "a watch left: the same day"])
				J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0])
			var _f38 = func():
				for k_1 in J.iter(J.new_obj("Set", [J.call_static("Object", "values", [L_GameKits.KIT_OF])])):
					J.fcall(ok_1, [(J.g(J.gi(L_GameSpirit.SPELL, k_1), "d") if J.t(J.gi(L_GameSpirit.SPELL, k_1)) else J.gi(L_GameSpirit.SPELL, k_1)), ("a spell for " + J.s(k_1))])
					J.fcall(ok_1, [J.gi(L_GameSpirit.WISP_TXT, J.gi(L_GameSpirit.WISP_OF, k_1)), ("a wisp blessing for " + J.s(k_1))])
					pass
				J.fcall(fresh_1, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["spells"] = ["Chained Lector|5", "Ink Wraith|5"]
				else: J.sk(L_GameData.S, "spells", ["Chained Lector|5", "Ink Wraith|5"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "spirits"
				else: J.sk(L_UiIcons.ui, "mk", "spirits")
				var h_3 = J.fcall(renderAll_1, ["spirit spells from the abbey"])
				J.fcall(ok_1, [J.mc_includes(h_3, "Hexes and sunders the target"), "the Lector's spell is listed"])
			return J.fcall(J.get_global("steps"), [["the Story preset reads as Story; the Ossuary at its top level says \"its own level\"", _f36], ["studying at the Library or standing watch in the Crypt on the last watch closes the day (a reload used to)", _f37], ["every foe kit has a spirit spell (the abbey's Ink Wraith and Chained Lector broke the Market)", _f38]])
		J.fcall(test_1, ["Bug hunt: the Story preset reads as Story; the Ossuary at its top level says \"its own level\" (and 2 more)", _f35])
	J.fcall(_f19, [])
	var _f39 = func():
		var _d40 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d40.get("test") if _d40 is Dictionary else J.g(_d40, "test"))
		var ok_2 = (_d40.get("ok") if _d40 is Dictionary else J.g(_d40, "ok"))
		var eq_2 = (_d40.get("eq") if _d40 is Dictionary else J.g(_d40, "eq"))
		var fresh_2 = (_d40.get("fresh") if _d40 is Dictionary else J.g(_d40, "fresh"))
		var _f41 = func(s_3 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs42 = J.exc_save()
			var _rv43 = L_UiView.trText(s_3)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv43
		var tr_1 = _f41
		var _f44 = func():
			var _f45 = func():
				J.fcall(fresh_2, [])
				var raw = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				if raw is Dictionary: raw["garden"] = [{"c": {"name": "Tunnel Rat"}, "d": 2.0, "f": {"ess": 1.0, "meal": 1.0, "junk": 5.0}}]
				else: J.sk(raw, "garden", [{"c": {"name": "Tunnel Rat"}, "d": 2.0, "f": {"ess": 1.0, "meal": 1.0, "junk": 5.0}}])
				var g = L_GamePlayer.normalizeSave(raw)
				J.fcall(eq_2, [J.g(J.g(J.gi((g.get("garden") if g is Dictionary else J.g(g, "garden")), 0.0), "f"), "ess"), 1.0, "the essence mark stays (once a plot)"])
				J.fcall(eq_2, [J.g(J.g(J.gi((g.get("garden") if g is Dictionary else J.g(g, "garden")), 0.0), "f"), "meal"), 1.0])
				J.fcall(ok_2, [(not J.has_key(J.g(J.gi((g.get("garden") if g is Dictionary else J.g(g, "garden")), 0.0), "f"), "junk")), "unknown marks still go"])
			var _f46 = func():
				var w = "taken from the Ford, its body pious"
				J.fcall(ok_2, [J.mc_test(_RE17, w)])
				J.fcall(eq_2, [J.mc_startsWith(J.fcall(tr_1, ["Warded (taken from The Hill Road field, its body pious)"]), "Warded ("), true])
				J.fcall(ok_2, [(not J.mc_test(_RE18, J.fcall(tr_1, ["Grave-bound (from evolution or fusion)"]))), "Turkish"])
			var _f47 = func():
				J.fcall(fresh_2, [])
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
				else: J.sk(L_GameData.S, "reserve", [])
				var i_1 = 0.0
				var _first48 = true
				while true:
					if not _first48:
						i_1 = J.n(i_1) + 1.0
						pass
					_first48 = false
					if not (J.lt(i_1, 8.0)):
						break
					J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), {"uid": J.add(900.0, i_1), "nick": ("R" + J.s(i_1)), "name": "Tunnel Rat", "lvl": 1.0, "role": "striker", "hp": 1.0, "maxHp": 1.0, "atk": 1.0})
					pass
				var h_4 = L_UiTown.townPlanHTML()
				var _f49 = func(m_3 = null):
					return [J.n((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0))), J.n((m_3[2] if m_3 is Array and m_3.size() > 2 else J.gi(m_3, 2.0)))]
				var xs = J.mc_map(J.concat_all([J.to_array(J.mc_matchAll(h_4, J.re("class=\"tp-dot rs\" cx=\"([\\d.]+)\" cy=\"([\\d.]+)\"", "g")))]), _f49)
				if J.t((float(xs.size()) if xs is Array else J.length_(xs))):
					var _f50 = func(_p0 = null):
						var x_3 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
						var _y = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
						return (J.gt(x_3, 6.5) if J.t(J.lt(x_3, (J.n(J.gi((L_UiTown.TOWN_PLAN.get("yard") if L_UiTown.TOWN_PLAN is Dictionary else J.g(L_UiTown.TOWN_PLAN, "yard")), 0.0)) - 5.0))) else J.lt(x_3, (J.n(J.gi((L_UiTown.TOWN_PLAN.get("yard") if L_UiTown.TOWN_PLAN is Dictionary else J.g(L_UiTown.TOWN_PLAN, "yard")), 0.0)) - 5.0)))
					J.fcall(ok_2, [J.mc_every(xs, _f50), "the Reserve stands beside the Yard, inside the wall"])
					var _f51 = func(_p0 = null):
						var _x_4 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
						var y_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
						return J.gt(y_1, J.add(J.gi((L_UiTown.TOWN_PLAN.get("war") if L_UiTown.TOWN_PLAN is Dictionary else J.g(L_UiTown.TOWN_PLAN, "war")), 1.0), 9.0))
					J.fcall(ok_2, [J.mc_every(xs, _f51), "below the War table's name"])
					pass
				J.fcall(ok_2, [J.mc_test(_RE19, h_4), "the road stops short of the gate names"])
			var _f52 = func():
				J.fcall(fresh_2, [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "ask"
				else: J.sk(L_UiIcons.ui, "cx", "ask")
				var h_5 = L_UiCodex.codexHTML()
				var _t53 = (J.mc_indexOf(h_5, "cx-ask") >= 0.0)
				J.fcall(ok_2, [((J.mc_indexOf(h_5, "cx-ask") < J.mc_indexOf(h_5, "cx-nav")) if (_t53 is Array or _t53 is Dictionary or (_t53 and _t53 == _t53)) else _t53), "questions first"])
				J.fcall(ok_2, [(not J.mc_test(_RE20, h_5)), "no note that only repeats the page name"])
				var t = L_UiCodex.codexSection("town")
				var _t54 = (not J.mc_test(_RE21, t))
				J.fcall(ok_2, [(J.mc_test(_RE22, t) if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else _t54), "each level its own row"])
				J.fcall(ok_2, [(not J.mc_test(_RE23, t)), "specializations: one level a line"])
			return J.fcall(J.get_global("steps"), [["a garden plot keeps its Soul Essence mark through a save and load", _f45], ["a trait reads where it came from without \"from taken from\"", _f46], ["the town plan keeps its dots and the gate names clear of the labels and the road", _f47], ["the Codex shows its questions before the page list, and town costs one level a row", _f52]])
		J.fcall(test_2, ["Bug hunt 2: a garden plot keeps its Soul Essence mark through a save and load; a trait reads where it came from without \"from taken from\" (and 2 more)", _f44])
		var _f55 = func():
			J.fcall(eq_2, [J.fcall(tr_1, ["11,397 gold"]), "11,397 altın"])
			J.fcall(eq_2, [J.fcall(tr_1, ["Turn 2: Dusk crits Grove Shepherd for 5665"]), "Tur 2: Dusk → Grove Shepherd: 5665 hasar (kritik)"])
			J.fcall(eq_2, [J.fcall(tr_1, ["Mire hits The Ember Knight for 300 and poisons it and cleaves Barrow Champion for 120."]), "Mire → The Ember Knight: 300 hasar, zehirlendi, yarma: Barrow Champion 120 hasar."])
			J.fcall(eq_2, [J.fcall(tr_1, ["Headsman: Strike deals 20% more damage to foes below 30% HP."]), "Cellat: Vuruş %20 daha fazla hasar verir, canı %30'un altındaki düşmanlara.", "numbers keep their order"])
			J.fcall(ok_2, [(not J.mc_test(_RE24, J.fcall(tr_1, ["Shatterpoint (A frozen target takes the lance at x1.5.) or Rime Spread (Also freezes one foe beside it (not a boss).)"]))), "two choices with a nested bracket"])
			J.fcall(eq_2, [J.fcall(tr_1, ["From the Sunken Crypt"]), "Sunken Crypt kaynaklı"])
			J.fcall(ok_2, [(not J.mc_test(_RE25, J.fcall(tr_1, ["From level 40, the path with the most skill points (at least 10; a tie goes to the path you chose) gives its signature: one more active, 8 mana, once a room, and it does not use your turn (key T). Forget your skills and lean another way to change it."]))), "\"From\" only for a short label"])
			J.fcall(ok_2, [(not J.mc_test(_RE26, J.call_static("JSON", "stringify", [J.concat_all([J.to_array(J.mc_values(L_Tr.TR_DICT))])]))), "no garbled letters"])
		J.fcall(test_2, ["Bug hunt 2: Turkish reads big numbers, labelled patterns, three choices and a blow with its tail", _f55])
	J.fcall(_f39, [])
	var _f56 = func():
		var _d57 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d57.get("test") if _d57 is Dictionary else J.g(_d57, "test"))
		var ok_3 = (_d57.get("ok") if _d57 is Dictionary else J.g(_d57, "ok"))
		var eq_3 = (_d57.get("eq") if _d57 is Dictionary else J.g(_d57, "eq"))
		var near_1 = (_d57.get("near") if _d57 is Dictionary else J.g(_d57, "near"))
		var fix_1 = (_d57.get("fix") if _d57 is Dictionary else J.g(_d57, "fix"))
		var seq_1 = (_d57.get("seq") if _d57 is Dictionary else J.g(_d57, "seq"))
		var H_1 = (_d57.get("H") if _d57 is Dictionary else J.g(_d57, "H"))
		var setLvl_1 = (_d57.get("setLvl") if _d57 is Dictionary else J.g(_d57, "setLvl"))
		var foe_2 = (_d57.get("foe") if _d57 is Dictionary else J.g(_d57, "foe"))
		var arena_2 = (_d57.get("arena") if _d57 is Dictionary else J.g(_d57, "arena"))
		var _mkMinion_1 = (_d57.get("mkMinion") if _d57 is Dictionary else J.g(_d57, "mkMinion"))
		var renderAll_2 = (_d57.get("renderAll") if _d57 is Dictionary else J.g(_d57, "renderAll"))
		var eventScene_1 = (_d57.get("eventScene") if _d57 is Dictionary else J.g(_d57, "eventScene"))
		var _f58 = func():
			var _f59 = func():
				J.fcall(setLvl_1, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["sbPity"] = {}
				else: J.sk(L_GameData.S, "sbPity", {})
				J.fcall(eq_3, [L_GameData.secretChance(0.0), L_GameData.SECRET_CHANCE])
				J.fcall(fix_1, [0.9])
				J.fcall(ok_3, [(not J.t(J.fcall(L_GameData.secretRoll, [0.0])))])
				J.fcall(ok_3, [(not J.t(J.fcall(L_GameData.secretRoll, [0.0])))])
				J.fcall(eq_3, [J.gi((L_GameData.S.get("sbPity") if L_GameData.S is Dictionary else J.g(L_GameData.S, "sbPity")), 0.0), 2.0])
				J.fcall(near_1, [L_GameData.secretChance(0.0), J.add(L_GameData.SECRET_CHANCE, (2.0 * J.n(L_GameData.SECRET_PITY))), 1.0e-9])
				J.fcall(fix_1, [J.add(L_GameData.SECRET_CHANCE, L_GameData.SECRET_PITY)])
				J.fcall(ok_3, [J.fcall(L_GameData.secretRoll, [0.0]), "the extra chance counts"])
				J.fcall(eq_3, [J.gi((L_GameData.S.get("sbPity") if L_GameData.S is Dictionary else J.g(L_GameData.S, "sbPity")), 0.0), null, "reset"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
				J.fcall(fix_1, [0.0])
				J.fcall(ok_3, [(not J.t(J.fcall(L_GameData.secretRoll, [1.0]))), "never in an uncleared gate"])
				J.fcall(eq_3, [J.gi((L_GameData.S.get("sbPity") if L_GameData.S is Dictionary else J.g(L_GameData.S, "sbPity")), 1.0), null])
				J.fcall(eq_3, [J.call_static("JSON", "stringify", [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "sbPity": {"0": 3.0, "9": 2.0, "1": "x", "2": (-1.0)}}), "sbPity")]), J.call_static("JSON", "stringify", [{"0": 3.0}])])
				J.fcall(eq_3, [J.has_key(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "sbPity": 5.0}), "sbPity"), false])
			var _f60 = func():
				J.fcall(setLvl_1, [48.0])
				var e_2 = L_GameRuns.makeSecret(0.0, 5.0)
				J.fcall(ok_3, [J.ge((e_2.get("lvl") if e_2 is Dictionary else J.g(e_2, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GameData.SB_LV)), ("at least your level +" + J.s(L_GameData.SB_LV))])
				J.fcall(eq_3, [(e_2.get("rankI") if e_2 is Dictionary else J.g(e_2, "rankI")), 0.0, "still the Warren master"])
				var plain = L_GameRuns.makeEnemy(0.0, (e_2.get("lvl") if e_2 is Dictionary else J.g(e_2, "lvl")), true)
				var top = L_GamePhasesTown.topGate()
				J.fcall(ok_3, [J.gt(top, 0.0)])
				var st = L_GamePlayer.mobStats(top, (e_2.get("lvl") if e_2 is Dictionary else J.g(e_2, "lvl")), 1.0, 1.0, true, false)
				J.fcall(near_1, [(e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp")), ((J.n((st.get("hp") if st is Dictionary else J.g(st, "hp"))) * J.n(L_GameData.SB_HP)) * (1.0 + (J.n(L_GameData.SB_GROW) * J.m_max_v([0.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - J.n(J.gi(L_GameData.SAFE, top)))])))), 3.0, "HP from the hardest open gate, grown with your lead over it"])
				J.fcall(ok_3, [J.gt((e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp")), (J.n((plain.get("maxHp") if plain is Dictionary else J.g(plain, "maxHp"))) * J.n(L_GameData.SB_HP))), "tougher than the Warren boss would be"])
			return J.fcall(J.get_global("steps"), [["each boss room without the secret master makes the next likelier; meeting it resets the count", _f59], ["a master never falls below your level, and fights with the strength of your hardest open gate", _f60]])
		J.fcall(test_3, ["Secrets: each boss room without the secret master makes the next likelier; meeting it resets the count (and 1 more)", _f58])
		var _f61 = func():
			J.fcall(setLvl_1, [25.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePhasesTown.chooseUlt("toll")
			var a = J.fcall(foe_2, [{"hp": 1000000.0}])
			var w_1 = J.fcall(foe_2, [{"hp": 1000.0}])
			J.fcall(arena_2, [[a, w_1]])
			J.fcall(fix_1, [0.5])
			if w_1 is Dictionary: w_1["hp"] = J.m_round(J.div(J.n(J.fcall(H_1, [((J.n(L_GamePlayer.pSiph()) * J.n(L_GamePhasesTown.TOLL_MUL)) * J.n(L_GameData.pierceMul(1.0)))])), (1.0 - (J.n(L_GamePhasesTown.TOLL_EXEC) * 0.9))))
			else: J.sk(w_1, "hp", J.m_round(J.div(J.n(J.fcall(H_1, [((J.n(L_GamePlayer.pSiph()) * J.n(L_GamePhasesTown.TOLL_MUL)) * J.n(L_GameData.pierceMul(1.0)))])), (1.0 - (J.n(L_GamePhasesTown.TOLL_EXEC) * 0.9)))))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
			var before = (a.get("hp") if a is Dictionary else J.g(a, "hp"))
			L_GamePhasesTown.useUlt(a)
			J.fcall(eq_3, [(J.n(before) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp")))), J.fcall(H_1, [((J.n(L_GamePlayer.pSiph()) * J.n(L_GamePhasesTown.TOLL_MUL)) * J.n(L_GameData.pierceMul(1.0)))])])
			J.fcall(eq_3, [(w_1.get("hp") if w_1 is Dictionary else J.g(w_1, "hp")), 0.0, "executed"])
			J.fcall(ok_3, [J.mc_includes(J.g((L_GamePhasesTown.ULTS.get("toll") if L_GamePhasesTown.ULTS is Dictionary else J.g(L_GamePhasesTown.ULTS, "toll")), "desc"), (J.s((J.n(L_GamePhasesTown.TOLL_MUL) * 100.0)) + "%"))])
		J.fcall(test_3, [("Ultimates: Death's Toll hits for " + "its multiplier and finishes foes below the execute line"), _f61])
		var _f62 = func():
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", null)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN5", 13.0)
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 34.0)
			J.fcall(eq_3, [J.call_static("JSON", "stringify", [L_GamePlayer.titleProg((L_GamePlayer.TITLE.get("m5") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "m5")))]), J.call_static("JSON", "stringify", [{"v": 13.0, "n": 25.0}])])
			J.fcall(eq_3, [J.call_static("JSON", "stringify", [L_GamePlayer.titleProg((L_GamePlayer.TITLE.get("t50") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "t50")))]), J.call_static("JSON", "stringify", [{"v": 34.0, "n": 50.0}])])
			J.fcall(eq_3, [L_GamePlayer.titleProg((L_GamePlayer.TITLE.get("g0") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "g0"))), null, "a one-off has no bar"])
			J.fcall(eq_3, [L_GamePlayer.titleProg((L_GamePlayer.TITLE.get("d_raise1") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_raise1"))), null])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN5", 99.0)
			J.fcall(eq_3, [J.g(L_GamePlayer.titleProg((L_GamePlayer.TITLE.get("m5") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "m5"))), "v"), 25.0, "capped"])
			var _f63 = func(t_1 = null):
				return (t_1.get("prog") if t_1 is Dictionary else J.g(t_1, "prog"))
			J.fcall(ok_3, [(J.length_(J.mc_filter(L_GamePlayer.TITLES, _f63)) >= 50.0)])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN5", 13.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN0", 6.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "close"
			else: J.sk(L_UiIcons.ui, "ttf", "close")
			var h_6 = J.fcall(renderAll_2, ["close"])
			var _t64 = J.mc_includes(h_6, "Warren-Born")
			J.fcall(ok_3, [(J.mc_includes(h_6, "6/10") if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64), "6/10 is close"])
			J.fcall(ok_3, [(not J.mc_includes(h_6, "Throne-Breaker")), "hidden titles stay hidden"])
			J.fcall(ok_3, [(not J.mc_includes(h_6, "First Whisper"))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "r0"
			else: J.sk(L_UiIcons.ui, "ttf", "r0")
			h_6 = J.fcall(renderAll_2, ["common"])
			J.fcall(ok_3, [J.mc_includes(h_6, "First Whisper")])
			J.fcall(ok_3, [(not J.mc_includes(h_6, "Warren-Born"))])
			J.mcall(L_UiInput.ACTIONS, "ttf", ["bogus"])
			J.fcall(eq_3, [(L_UiIcons.ui.get("ttf") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ttf")), "all"])
			J.mcall(L_UiInput.ACTIONS, "ttf", ["r5"])
			J.fcall(eq_3, [(L_UiIcons.ui.get("ttf") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ttf")), "r5"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "all"
			else: J.sk(L_UiIcons.ui, "ttf", "all")
		J.fcall(test_3, ["Titles: count titles show progress, and the filters find what is close", _f62])
		var _f65 = func():
			var _f66 = func(id = null):
				var _f67 = func(t_2 = null):
					return J.eq((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")), id)
				return J.mc_find(L_GameSkillsMarket.TIPS, _f67)
			var tip = _f66
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(setLvl_1, [19.0])
			J.fcall(ok_3, [(not J.t(J.mcall(J.fcall(tip, ["ult"]), "when", [])))])
			J.fcall(setLvl_1, [20.0])
			J.fcall(ok_3, [J.mcall(J.fcall(tip, ["ult"]), "when", [])])
			L_GamePhasesTown.chooseUlt("rise")
			J.fcall(ok_3, [(not J.t(J.mcall(J.fcall(tip, ["ult"]), "when", [])))])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			J.fcall(ok_3, [(not J.t(J.mcall(J.fcall(tip, ["heat"]), "when", [])))])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			J.fcall(ok_3, [J.mcall(J.fcall(tip, ["heat"]), "when", [])])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "heat1", 1.0)
			J.fcall(ok_3, [(not J.t(J.mcall(J.fcall(tip, ["heat"]), "when", []))), "gone after a Hard clear"])
		J.fcall(test_3, ["Tips: ultimates at level 20, and harder difficulty once a gate is cleared", _f65])
		var _f68 = func():
			J.fcall(setLvl_1, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"2": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"2": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_3, [L_GameGateRules.setHeat(2.0, 3.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 2.0, "id": "fury"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 2.0, "id": "fury"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			J.fcall(fix_1, [0.5])
			L_GameRuns.startRun(2.0)
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat"), 3.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_2, [{"hp": 0.0, "dead": true}])])
			L_GameRuns.roomWon()
			J.fcall(eq_3, [L_GamePlayer.T_("nm2"), 1.0])
			J.fcall(eq_3, [L_GamePlayer.T_("damned3"), 1.0])
			L_GamePlayer.checkTitles()
			J.fcall(ok_3, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "dm3") if J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm2")) else J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm2"))])
			J.fcall(eq_3, [J.g((L_GamePlayer.TITLE.get("dm3") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "dm3")), "r"), 5.0])
			L_GameRuns.returnTown()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_3, [J.mc_test(_RE27, J.fcall(renderAll_2, ["nm mark"]))])
		J.fcall(test_3, ["Nightmare: clearing on Nightmare earns that gate's title and a mark on its card; cursed too earns The Damned", _f68])
		var _f69 = func():
			J.fcall(setLvl_1, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = null
			else: J.sk(L_GameData.S, "faith", null)
			J.del(L_GameData.S, "faith")
			J.fcall(fix_1, [0.0])
			var i_2 = 0.0
			var _first70 = true
			while true:
				if not _first70:
					i_2 = J.n(i_2) + 1.0
					pass
				_first70 = false
				if not (J.lt(i_2, 20.0)):
					break
				J.fcall(ok_3, [(not J.t(J.g(J.gi(L_GameGateRules.EVENTS, J.g(L_GameGateRules.rollEvent(), "id")), "faith"))), "no faith events unsworn"])
				pass
			L_GamePantheon.swear("hon")
			J.fcall(seq_1, [[0.1, 0.9]])
			J.fcall(eq_3, [J.g(L_GameGateRules.rollEvent(), "id"), "oldgods"])
			J.fcall(fix_1, [0.9])
			J.fcall(ok_3, [(not J.t(J.g(J.gi(L_GameGateRules.EVENTS, J.g(L_GameGateRules.rollEvent(), "id")), "faith")))])
			J.fcall(seq_1, [[0.1, 0.1, 0.0]])
			var ge = L_GameGateRules.rollEvent()
			J.fcall(eq_3, [(ge.get("id") if ge is Dictionary else J.g(ge, "id")), "godshrine"])
			J.fcall(ok_3, [((not J.eq((ge.get("g") if ge is Dictionary else J.g(ge, "g")), "hon")) if J.t((ge.get("g") if ge is Dictionary else J.g(ge, "g"))) else (ge.get("g") if ge is Dictionary else J.g(ge, "g")))])
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(eventScene_1, ["oldgods"])
			if P_ is Dictionary: P_["hp"] = J.m_round(J.div(J.n(L_GamePlayer.pMax()), 2.0))
			else: J.sk(P_, "hp", J.m_round(J.div(J.n(L_GamePlayer.pMax()), 2.0)))
			if P_ is Dictionary: P_["mana"] = 0.0
			else: J.sk(P_, "mana", 0.0)
			var d0_1 = L_GamePantheon.faithDev()
			J.fcall(ok_3, [L_GameGateRules.resolveEvent("pray")])
			J.fcall(eq_3, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()])
			J.fcall(ok_3, [J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.div(J.n(L_GamePlayer.pMax()), 2.0))])
			J.fcall(eq_3, [(J.n(L_GamePantheon.faithDev()) - J.n(d0_1)), L_GamePantheon.DEV_SHRINE])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_3, [L_GamePantheon.renounce()])
			J.sk_acc(L_GameData.S, "gold", 0.0)
			L_GamePantheon.swear("dis")
			J.fcall(seq_1, [[0.1, 0.9]])
			J.fcall(eq_3, [J.g(L_GameGateRules.rollEvent(), "id"), "defiled"])
			J.fcall(eventScene_1, ["defiled"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
			var g0 = J.g(L_GameData.S, "gold")
			var h0 = (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))
			J.fcall(ok_3, [L_GameGateRules.resolveEvent("take")])
			J.fcall(ok_3, [J.gt(J.g(L_GameData.S, "gold"), g0)])
			J.fcall(ok_3, [J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), h0)])
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0])
			J.fcall(eq_3, [L_GamePantheon.faithDev(), L_GamePantheon.DEV_SHRINE])
		J.fcall(test_3, ["Faith events: the sworn sometimes meet their own god's shrine, or another god's; prayer adds devotion", _f69])
		var _f71 = func():
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
			var e_3 = L_GameRuns.makeSecret(0.0, 5.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [e_3])
			if e_3 is Dictionary: e_3["hp"] = 0.0
			else: J.sk(e_3, "hp", 0.0)
			L_GameRuns.checkDeaths()
			L_GameRuns.returnTown()
			var h_7 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
			J.fcall(eq_3, [(h_7.get("sec") if h_7 is Dictionary else J.g(h_7, "sec")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			var x_5 = J.fcall(renderAll_2, ["history"])
			var _t72 = J.mc_includes(x_5, "sec-k")
			var _t73 = (J.mc_includes(x_5, (J.s(J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")) + " slain")) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72)
			J.fcall(ok_3, [(J.mc_test(_RE28, x_5) if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73)])
			var g_1 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "hist": [{"d": 1.0, "g": 0.0, "res": "cleared", "sec": "Bogus"}, {"d": 2.0, "g": 1.0, "res": "cleared", "sec": J.g((L_GameData.SECRET[1] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 1 else J.gi(L_GameData.SECRET, 1.0)), "name"), "heat": 9.0}]})
			J.fcall(eq_3, [J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "sec"), false])
			J.fcall(eq_3, [J.g(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 1.0), "sec"), J.g((L_GameData.SECRET[1] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 1 else J.gi(L_GameData.SECRET, 1.0)), "name")])
			J.fcall(eq_3, [J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 1.0), "heat"), false])
		J.fcall(test_3, ["History: a slain secret master is written in red in the run history and the list of masters", _f71])
		var _f74 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			J.fcall(ok_3, [J.mc_test(_RE29, J.fcall(renderAll_2, ["settings"]))])
			J.mcall(L_UiInput.ACTIONS, "view", ["nobg"])
			J.fcall(ok_3, [(L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))])
			J.fcall(ok_3, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["nobg"])])
			J.mcall(L_UiInput.ACTIONS, "view", ["nobg"])
			J.fcall(ok_3, [(not J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))))])
		J.fcall(test_3, ["Display: boss backgrounds have their own switch", _f74])
		J.fcall(test_3, ["Bug hunt 3 (bot playthroughs): a body found on a gate's road reads where it came from; today's Pit bet and a raid's apprentice survive a load; the abbey's echo-less kinds make no charm", func():
			var line = J.s(L_GameStory.stLine([3.0, "rv", "g1"]))
			J.fcall(ok_3, [not line.contains("undefined") and line.contains(J.s(J.g(J.gi(L_GameData.DUNGEONS, 1.0), "name"))), line])
			J.fcall(eq_3, [L_GameStory.stPlace("gy0"), "Potter's Field"])
			var g = J.json_parse(J.s(J.json_stringify(L_GameData.S)))
			g["pit"] = {"rank": 1.0, "exD": g.get("day"), "ex": {"a": 0.0, "b": 1.0, "side": 1.0, "won": false, "bet": 40.0, "d": -40.0}}
			var n = L_GamePlayer.normalizeSave(g)
			J.fcall(eq_3, [J.json_stringify(J.g(J.g(n, "pit"), "ex")), J.json_stringify(g.pit.ex), "the exhibition result is kept"])
			g["memorial"] = [{"nick": "Grist", "name": "Tunnel Rat", "kind": "Tunnel Rat", "raid": 0.0, "appr": "Halvard"}]
			J.fcall(eq_3, [J.g(J.gi(J.g(L_GamePlayer.normalizeSave(g), "memorial"), 0.0), "appr"), "Halvard", "the apprentice who led the raid is kept"])
			J.fcall(ok_3, [not L_GameArmy.charmKinds().has("Ink Wraith"), "no charm without an echo"])
			J.fcall(eq_3, [L_GameArmy.craftWhy("Ink Wraith"), "No charm comes from it."])
			J.fcall(ok_3, [L_GameArmy.charmKinds().has("Tunnel Rat") or L_GameArmy.charmKinds().size() > 10, "other charms stay"])
			var nm = {"name": "Gutter Saint", "g": 3.0, "node": "cr", "sg": 1.0, "lr": 1.0}
			L_GameData.S["nem"] = [nm]
			L_GameSpokes.spkSiegeEnd()
			J.fcall(ok_3, [not nm.has("node") and L_GameSpokes.nemNode(nm) == "g3", "a nemesis back from a siege is home the way a load reads it"])
		])
		J.fcall(test_3, ["Bug hunt 3 (bot playthroughs): deepening a scar that costs mana leaves the mana bar inside its new top", func():
			var P_ = L_GameData.S.player
			P_["scars"] = [{"k": "frostbitten", "d": 1.0}]
			L_GameData.S["faith"] = {"id": "choir", "dev": 0.0}
			L_GameData.S["build"] = J.call_static("Object", "assign", [L_GameData.S.get("build") if L_GameData.S.get("build") is Dictionary else {}, {"apoth": 1.0}])
			L_GamePlayer.tally("deaths", 10.0)
			P_["mana"] = L_GamePlayer.pMana()
			J.fcall(eq_3, [L_GameScars.scarDeepWhy(0.0), "", "the scar can be deepened"])
			J.mcall(L_UiInput.ACTIONS, "scdp", ["0"])
			J.fcall(ok_3, [J.t(J.g(P_.scars[0], "deep")), "deepened"])
			J.fcall(ok_3, [J.n(P_.mana) <= J.n(L_GamePlayer.pMana()), "mana %s of %s" % [P_.mana, L_GamePlayer.pMana()]])
		])
		J.fcall(test_3, ["Bug hunt 4 (Dec 19 build): the Library's apprentice candidate survives a load before the first apprentice is taken", func():
			var g = J.json_parse(J.s(J.json_stringify(L_GameData.S)))
			g.erase("appr")
			g["apprCand"] = {"n": "Maudlin", "t": "cruel", "o": 4.0, "day": g.get("day")}
			var n = L_GamePlayer.normalizeSave(g)
			J.fcall(eq_3, [J.json_stringify(J.g(n, "apprCand")), J.json_stringify(g.apprCand), "the candidate is kept"])
			g["apprCand"] = {"n": "Maudlin", "t": "no such temper"}
			J.fcall(ok_3, [not J.has_key(L_GamePlayer.normalizeSave(g), "apprCand"), "a broken candidate is still dropped"])
		])
		J.fcall(test_3, ["Bug hunt 5 (Dec 22 build): a loaded save shows its true max HP at once; long numbers are grouped; Turkish keeps a memorial's steps apart", func():
			L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))))
			L_Inside._loaded()   # as the client opens a save
			J.fcall(eq_3, [L_GameData.S.day, 101.0])
			var at_load = L_GamePlayer.pMax()
			L_GamePlayer.cmdSync()
			J.fcall(eq_3, [at_load, L_GamePlayer.pMax(), "max HP on load"])
			var G = load("res://scripts/gothic.gd")
			J.fcall(eq_3, [G.thousands("11397 gold, day 101"), "11,397 gold, day 101", "grouped"])
			J.fcall(eq_3, [G.thousands("6,400 altın · 11397", true), "6.400 altın · 11.397", "grouped the Turkish way"])
			for x in [["The Hero · 1", "Kahraman · 1"], ["Heart of The Bishop of Teeth 0/1", "The Bishop of Teeth Kalbi 0/1"],
				["Raised in the Iron Orchard · Bonded with Ivo", "Iron Orchard içinde diriltildi · Ivo ile bağ kurdu"],
				["+10% Minion power; The Choir: each skill you cast heals every minion for 4% of its max HP", "+%10 Hizmetkâr gücü; Koro: kullandığın her yetenek her hizmetkârı azami canının %4'ü kadar iyileştirir"]]:
				J.fcall(eq_3, [L_UiView.trText(x[0]), x[1], x[0]])
		])
		J.fcall(test_3, ["Bug hunt 5 (Dec 22 build): every creature body's skin is tied to its bones, so it moves", func():
			var M = load("res://scripts/model.gd")
			for q in M.CREATURES:
				var n = load("res://art/own/%s.glb" % q).instantiate()
				for mi in n.find_children("*", "MeshInstance3D", true, false):
					J.fcall(ok_3, [mi.skin != null and mi.get_node_or_null(mi.skeleton) != null, q])
				var ap = n.find_child("AnimationPlayer", true, false)
				for c in ["idle", "walk", "attack", "attack2", "hit", "death"]:
					J.fcall(ok_3, [ap.has_animation(c), q + " " + c])
				n.free()
		])
		J.fcall(test_3, ["Bug hunt 6 (Dec 22 rebuilds): a Crypt that burns or goes unpaid leaves no one over the army's limit, squads out counted", func():
			var day101 = func():
				L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))))
				J.fcall(eq_3, [L_GameSkillsMarket.armyUsed(), 13.0, "ten at home and three on a raid"])
			var fits = func(how):
				J.fcall(eq_3, [L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots(), how])
			day101.call()
			var all_ = func(): return L_GameData.S.army.size() + L_GameData.S.reserve.size() + (L_GameData.S.waiting.size() if L_GameData.S.get("waiting") else 0)
			var n = all_.call()
			L_GameData.S["gold"] = 0.0
			L_GameDread.upkeepDawn()
			J.fcall(ok_3, [J.t(L_GameData.S.unpaid.get("crypt")), "the Crypt went unpaid"])
			fits.call("unpaid")
			J.fcall(eq_3, [all_.call(), n, "nobody is lost"])
			day101.call()
			L_GameData.S.siege["dmg"] = "crypt"
			L_GamePhasesTown.armyOverflow("The Crypt burned: ")
			fits.call("burned")
		])
		J.fcall(test_3, ["Bug hunt 6 (Dec 22 rebuilds): the Successor's count of challenges survives a load; the crypt's rooms read with the right article", func():
			LT_GameTests.fresh(30.0)
			var g = L_GameAfter.succNew(1.0)
			g["met"] = 5.0
			g["arc"]["f"] = 2.0
			J.fcall(eq_3, [L_GameAfter.succFix(g, L_GameRivalTrials.rv()).arc.f, 2.0])
			J.fcall(eq_3, [L_UiView.trText("Make it an Ossuary hall · 500 gold"), L_UiView.trText("Make it a Ossuary hall · 500 gold")])
			J.fcall(eq_3, [L_GameSkillsMarket.withArticle("Ossuary hall"), "an Ossuary hall"])
		])
		J.fcall(test_3, ["Bug hunt 6 (Dec 22 rebuilds): a squad out for two nights keeps what it met on the road through a load", func():
			LT_GameTests.fresh(30.0)
			var x = {"t": {"k": "gate", "di": 2.0, "h": 0.0}, "nights": 2.0, "night": 1.0, "log": [{"n": 1.0, "roll": {}, "ok": true, "lost": [], "saved": null, "half": false, "ev": "camp", "evm": "An old camp."}, {"n": 2.0, "roll": {}, "ok": true, "lost": [], "saved": null, "half": false}]}
			var log = L_GameExp.expFix(x).log
			J.fcall(eq_3, [log[0].ev, "camp"])
			J.fcall(eq_3, [log[0].evm, "An old camp."])
			J.fcall(ok_3, [not log[1].has("ev"), "a quiet night stays quiet"])
		])
		J.fcall(test_3, ["Bug hunt 6 (Dec 22 rebuilds): every Turkish entry can be found by the reader (one filed under a number, or with its full stop, used to stay English)", func():
			var digit := RegEx.create_from_string("\\d")
			for k in J.to_array(J.mcall(L_Tr.TR_DICT, "keys", [])):
				if digit.search(J.s(k)) != null: J.fcall(ok_3, [false, k])
				var q: String = J.s(k).replace("#", "7")
				if J.s(J.mc_get(L_Tr.TR_DICT, k)) != J.s(k) and L_UiView.trText(q) == q: J.fcall(ok_3, [false, k])
		])
		J.fcall(test_3, ["Bug hunt 6 (Dec 22 rebuilds): a Turkish line that opens with the place keeps the sign on its number; a move's sentences and a trait's brackets are read whole", func():
			for x in [["+10% damage in the Sunken Crypt", "Sunken Crypt'te +%10 hasar"], ["-5% max mana", "-%5 azami mana"],
				["Release your weakest, Wick (Lv 13 hexer)", "En zayıfını bırak: Wick (Sv 13 lanetçi)"], ["Greater; next at Lv 34 (Elder: +10% HP, +20% ATK)", "Büyük; sıradaki Sv 34 (Kadim: +%10 Can, +%20 SAL)"],
				["Takes 20% of your max mana and mends itself for 8% of its max HP. Every 4 turns", "Azami mananın %20'sini alır ve kendini azami canının %8'i kadar onarır. Her 4 turda bir"],
				["Necrotic (raised in the Throne of Ash, its body rotten), Commander (from its evolution)", "Necrotic (Throne of Ash içinde diriltildi, bedeni çürük), Commander (evriminden)"],
				["Juniper hits Plague Rat for 38 and poisons it and drains Bat for 12, then strikes again for 9.", "Juniper → Plague Rat: 38 hasar, zehirlendi, Bat hedefinden 12 emdi, sonra yeniden vuruyor: 9."],
				["The Bishop of Teeth is frozen. The frost breaks its focus and Tithe of Teeth is lost.", "The Bishop of Teeth dondu. Ayaz odağını bozuyor ve Tithe of Teeth boşa gidiyor."],
				["The Orchard Mother scatters Seedfall. Every foe mends and Sap Weaver sprouts from the ground.", "The Orchard Mother Tohum Yağmuru saçıyor. Her düşman onarılıyor ve topraktan Sap Weaver filizleniyor."],
				["Frost-wight Ash Praetorian falls.", "Ayaz Hortlağı Ash Praetorian düşüyor."], ["Dusk leads 2 on the Throne of Ash (Hard) tonight", "Dusk bu gece 2 kişiyle yürüyor: Throne of Ash (Zor)"],
				["Dusk is back from the Throne of Ash (Hard): +2848 gold.", "Dusk döndü (Throne of Ash (Zor)): +2848 altın."],
				["Marker: Every third turn it marks one of your minions instead of attacking: next turn every foe that can reach it strikes it.", "İşaretçi: Her üç turda bir saldırmak yerine hizmetkârlarından birini işaretler: sonraki tur ona ulaşabilen her düşman ona vurur."],
				["Orrin will march on the Iron Orchard tonight with 1 at its back. They fight beside you until nightfall.", "Orrin bu gece arkasında 1 kişiyle yürüyecek: Iron Orchard. Gece çökene dek yanında savaşırlar."],
				["Old Tom (a, b", "Old Tom (a, b"]]:   # a bracket that never closes once sent the reader round for ever
				J.fcall(eq_3, [L_UiView.trText(x[0]), x[1], x[0]])
		])
		J.fcall(test_3, ["Every boss has a body of its own (O7b): the body and weapons it names exist", func():
			var K = load("res://scripts/kaykit.gd")
			for q in K.BOSSES:
				for part in K.BOSSES[q]:
					J.fcall(ok_3, [part == "" or ResourceLoader.exists("res://art/own/%s.glb" % K.OWN_GEAR.get(part, part)), "%s: %s" % [q, part]])
		])
		J.fcall(test_3, ["Our own clips (O8): every one the fights time a blow or a step by is there, and lands before it ends", func():
			var K = load("res://scripts/kaykit.gd")
			var M = load("res://scripts/model.gd")
			var lib = K.library()
			for c in K.LOOPS + M.LAND.keys() + M.STEP.keys():
				J.fcall(ok_3, [lib.has_animation(c), c])
			for c in M.LAND:
				J.fcall(ok_3, [M.LAND[c] < lib.get_animation(c).length, c + " lands"])
			for q in K.BOSSES:   # and every body has the bones the clips move
				if M.CREATURES.has(K.BOSSES[q][0]) or K.BOSSES[q][0] in ["gate_hound", "cinder_wyrm"]:
					continue
				var n = K.character(K.BOSSES[q][0])
				J.fcall(ok_3, [n != null and n.has_node("Rig/Skeleton3D"), q])
				if n: n.free()
		])
		J.fcall(test_3, ["Our own pictures (O10): every creature and item on a card has its photograph, and every kind of foe the head it wears on the field", func():
			var K = load("res://scripts/kaykit.gd")
			var P = load("res://scripts/pics.gd")
			for k in L_UiIcons.IC:
				if k == "?" or k == "Necromancer":
					continue
				J.fcall(ok_3, [ResourceLoader.exists(P.file_of(str(k))), "a picture of " + str(k)])
			for b in L_Scenes.VB_SHAPE:   # a building on the town page
				J.fcall(ok_3, [ResourceLoader.exists(P.file_of("b_" + str(b))), "a picture of the " + str(b)])
			for r in [""] + L_GameCollection.COS.robe.keys():
				for st in [""] + L_GameCollection.COS.staff.keys():
					J.fcall(ok_3, [ResourceLoader.exists(P.file_of(L_UiIcons.picOf("Necromancer", {"robe": r, "staff": st}, true))), "robe %s, staff %s" % [r, st]])
			for q in K.WHO:
				var w: Array = K.WHO[q]
				J.fcall(ok_3, [ResourceLoader.exists("res://art/own/%s%s.glb" % [w[0], "_" if w[1] != "" else ""]), q])
				J.fcall(ok_3, [w[1] == "" or ResourceLoader.exists("res://art/own/head_%s.glb" % w[1]), q + " head"])
				J.fcall(ok_3, [w[2] == "" or ResourceLoader.exists("res://art/own/chest_%s.glb" % w[2]), q + " chest"])
			var svg: String = L_Inside.iconSVG("Rust Knight", 2.0, {"boss": true, "stage": 2.0})
			J.fcall(ok_3, [svg.contains("data-pic=\"Rust Knight\"") and P.texture(svg, 64) != null, "the mark reaches the client"])
		])
		J.fcall(test_3, ["Bug hunt 7 (Dec 23): the Ledger's New game page starts New Game+ and a new game in the mode you pick", func():
			var was: bool = L_Screens.native
			L_Screens.native = true
			var press = func(a, k = null): J.fcall(L_UiInput.ACTIONS[a], [k])
			var load_ = func(): L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))))
			load_.call()
			press.call("tab", "cycle")
			var html: String = J.s(L_UiScreens.HOME_PANEL["cycle"].call())
			for a in ["ngp", "ngppick", "ascpick", "newgame"]:
				J.fcall(ok_3, [html.contains("data-a=\"%s\"" % a), "the page offers " + a])
			press.call("newgame")
			press.call("ngmode", "iron")
			J.fcall(eq_3, [L_GameData.S.day, 101.0, "one press starts nothing"])
			press.call("newgame")
			J.fcall(ok_3, [L_GameData.S.day == 1.0 and J.t(L_GameData.S.get("iron")), "an Ironman game from day 1"])
			load_.call()
			press.call("tab", "cycle")
			press.call("ngp")
			press.call("ngp")
			J.fcall(ok_3, [L_GameData.S.day == 1.0 and L_GameData.S.ngp == 1.0, "New Game+ 1, day 1"])
			L_Screens.native = was
		])
		J.fcall(test_3, ["Bug hunt 7 (Dec 23): a long expedition keeps its nights through a save; Raise the best is off when no body can be raised; a gate's tip points at the gates from any page", func():
			var g = J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))
			g["raidLog"] = [{"day": 90.0, "di": 2.0, "won": true, "nick": "Moth", "lost": 0.0, "k": L_GameExp.EXP_TARGETS[0], "nights": 4.0}, {"day": 90.0, "di": 2.0, "won": true, "nick": "Moth", "lost": 0.0, "k": L_GameExp.EXP_TARGETS[0], "nights": "x"}]
			J.fcall(eq_3, [J.json_stringify(L_GamePlayer.normalizeSave(g).raidLog.map(func(x): return x.nights)), "[4,1]", "nights out"])
			LT_GameTests.fresh()
			LT_GameTests.raiseScene([LT_GameTests.corpse(), LT_GameTests.corpse()])
			var off = func(): return J.s(L_UiScreens.raiseHTML()).get_slice("data-a=\"raisebest\"", 1).get_slice(">", 0).contains(" disabled")
			J.fcall(eq_3, [off.call(), false, "with mana"])
			L_GameData.S.player["mana"] = 0.0
			J.fcall(eq_3, [off.call(), true, "without"])
			J.fcall(ok_3, [L_GameGuide.POINT["g_watch"].has("tab:gates")])
		])
		J.fcall(test_3, ["Bug hunt 7 (Dec 23): the play log and what else is kept outside a save are there after a restart", func():
			var path := "user://notes-test-%d.json" % OS.get_process_id()
			var kept = J.store.get("lotd-codes")
			var run = func():
				var b = load("res://scripts/bridge.gd").new()
				b._gd = J
				b.ready_ok = true
				b.notes_path = path
				return b
			var one = run.call()
			J.store["lotd-codes"] = "[1]"
			one.keep_notes()
			J.store.erase("lotd-codes")
			var two = run.call()
			two._load_notes()
			J.fcall(eq_3, [J.store.get("lotd-codes"), "[1]"])
			if kept == null: J.store.erase("lotd-codes")
			else: J.store["lotd-codes"] = kept
			one.free()
			two.free()
			DirAccess.remove_absolute(path)
		])
		J.fcall(test_3, ["Bug hunt 7 (Dec 23): lines left half in English are whole in Turkish", func():
			for x in [["The Ledger is open. Spend your 3 points, then enter the Rat Warren. Raise what you kill.", "Defter açık. 3 puanını harca, sonra Rat Warren'a gir. Öldürdüğünü dirilt."],
				["Shiv Cutpurse hits you for 9 (crit, bleeding).", "Shiv Cutpurse sana 9 vuruyor (kritik, kanama)."],
				["The Bone Queen won. Your bet was lost.", "The Bone Queen kazandı. Bahsin kaybedildi."],
				["Sable (Striker, day 64, on its headstone)", "Sable (Vurucu, 64. gün, mezar taşında)"],
				["New Game+ 1 begins. Foes have 15% more HP and attack, and pay 20% more XP and gold.", "Yeni Oyun+ 1 başlıyor. Düşmanların canı ve saldırısı %15 daha yüksek, ödedikleri TP ve altın %20 daha fazla."]]:
				J.fcall(eq_3, [L_UiView.trText(x[0]), x[1], x[0]])
		])
		J.fcall(test_3, ["Bug hunt 8 (Dec 23): Ledger Accounts pays 10% more for trophies; the Sell shelf's prices are what you get", func():
			LT_GameTests.fresh()
			var S_ = L_GameData.S
			var heart = "b:The Rat King"
			var value: float = L_GameSkillsMarket.TROPHY[heart].value
			for known in [false, true]:
				S_["research"] = {"ledger": 1.0} if known else {}
				S_["trophies"] = {heart: 10.0}
				S_["gold"] = 0.0
				var o := {}
				L_Screens._market_sell(o)
				J.fcall(eq_3, [o.trophies_total, J.m_round(value * (11.0 if known else 10.0)), "shown"])
				J.fcall(eq_3, [L_GameSkillsMarket.sellAllTrophies(), o.trophies_total, "said"])
				J.fcall(eq_3, [S_.gold, o.trophies_total, "paid"])
			for id in L_GameData.ITEM:   # hearts a unique still needs are not sold, so they are not in the price
				if J.t(L_GameData.ITEM[id].get("uq")) and J.t(L_GameSkillsMarket.TROPHY.get(L_GamePhasesTown.uniqHeart(id))):
					heart = L_GamePhasesTown.uniqHeart(id)
					LT_GameTests.give(id)
					break
			S_["trophies"] = {heart: 1.0, "Tunnel Rat": 2.0}
			var o2 := {}
			L_Screens._market_sell(o2)
			J.fcall(eq_3, [o2.trophies_total, L_GameSkillsMarket.sellAllTrophies(), "a kept heart is not in the price"])
			J.fcall(eq_3, [J.json_stringify(S_.trophies.keys()), J.json_stringify([heart]), "and stays"])
		])
		J.fcall(test_3, ["Bug hunt 8 (Dec 23): a fall in an Ironman game is kept, so quitting on the defeat page does not undo it", func():
			for iron in [false, true]:
				LT_GameTests.fresh()
				if iron: L_GameData.S["iron"] = true
				LT_GameTests.arena([LT_GameTests.foe()])
				L_GameData.S["gold"] = 500.0
				L_GameData.S.run["goldTot"] = 200.0
				J.fcall(eq_3, [L_Inside.state().get("keep", false), false, "not in a fight"])
				L_GameRuns.defeat()
				J.fcall(eq_3, [L_Inside.state().get("keep", false), iron, "after the fall"])
			J.fcall(eq_3, [L_GamePlayer.snapshot().gold, 300.0, "the loss is in what is kept"])
			J.fcall(eq_3, [L_GamePlayer.snapshot().mode, "town"])
		])
		J.fcall(test_3, ["Bug hunt 8 (Dec 23): \"press again\" is called off by any other press", func():
			LT_GameTests.fresh()
			L_GameData.S["faith"] = {"id": "hon", "day": 1.0, "dev": 5.0, "cv": 0.0}
			L_GameData.S["gold"] = 9999.0
			var press = func(a, k = null): L_Inside.press(a, k)
			press.call("renounce")
			J.fcall(eq_3, [L_UiIcons.ui.confirm, "renounce", "asked"])
			press.call("tab", "army")
			J.fcall(eq_3, [L_UiIcons.ui.confirm, null, "called off"])
			press.call("renounce")
			J.fcall(ok_3, [J.t(L_GameData.S.get("faith")), "it asks again"])
			press.call("renounce")
			J.fcall(ok_3, [not J.t(L_GameData.S.get("faith")), "and the second press does it"])
		])
		J.fcall(test_3, ["Bug hunt 8 (Dec 23): an answer the open page does not show is said by the client, once", func():
			var was: bool = L_Screens.native
			L_Screens.native = true
			LT_GameTests.fresh()
			L_GameData.S["faith"] = {"id": "ulm", "day": 1.0, "dev": 5.0, "cv": 0.0}
			L_GameData.S["trophies"] = {"Tunnel Rat": 2.0}
			L_Inside.press("tab", "market")
			J.fcall(eq_3, [L_Inside.state().get("say"), null, "nothing to say"])
			L_Inside.press("selltro", "Tunnel Rat")
			J.fcall(eq_3, [L_Inside.state().get("say", {}).get("m"), "Selling a trophy breaks your vow to Ulm. Press again to sell anyway.", "the vow asks"])
			J.fcall(eq_3, [L_Inside.state().get("say"), null, "once"])
			L_Inside.press("mk", "sell")
			L_Inside.press("selltro", "Tunnel Rat")
			J.fcall(eq_3, [L_GameData.S.trophies["Tunnel Rat"], 1.0, "sold"])
			J.fcall(eq_3, [L_Inside.state().get("say"), null, "the market page shows this one itself"])
			L_Screens.native = was
		])
	J.fcall(_f56, [])

static var _RE0 = J.re("title", "i")
static var _RE1 = J.re("2 titles earned|titles earned", "")
static var _RE2 = J.re("titles earned", "")
static var _RE3 = J.re("class=\"spend-strip\"", "")
static var _RE4 = J.re("data-a=\"alloc\" data-k=\"will\"[^>]*>\\+ Will", "")
static var _RE5 = J.re("1 skill point: open Skills", "")
static var _RE6 = J.re("spend-strip", "")
static var _RE7 = J.re("mends itself", "")
static var _RE8 = J.re("keeps Warded", "")
static var _RE9 = J.re("Vampiric &rarr; Leeching", "")
static var _RE10 = J.re("Room 1 cleared", "")
static var _RE11 = J.re("aria-label=\"(Hide|Show) Daily quest\"", "")
static var _RE12 = J.re("data-a=\"tab\" data-k=\"help\">How to play &middot; first steps 0\\/9<", "")
static var _RE13 = J.re("Begin: to the gates", "")
static var _RE14 = J.re("Throne of Ash to unlock", "")
static var _RE15 = J.re("own level$", "")
static var _RE16 = J.re("level -\\d+$", "")
static var _RE17 = J.re("^(taken|raised|rose|built|grown|bought|reclaimed) ", "")
static var _RE18 = J.re("from evolution", "")
static var _RE19 = J.re("class=\"tp-road\" d=\"M50 7V111.5", "")
static var _RE20 = J.re("<span class=\"u-sub\">sets<\\/span>", "")
static var _RE21 = J.re("level 2: \\d+ gold", "")
static var _RE22 = J.re("Level 2", "")
static var _RE23 = J.re("\\. Level 5:", "")
static var _RE24 = J.re("[A-Za-z]{4} (or|the) ", "")
static var _RE25 = J.re("kaynaklı", "")
static var _RE26 = J.re("sayfasÄ", "")
static var _RE27 = J.re("nm-mark", "")
static var _RE28 = J.re("Secret masters slain", "")
static var _RE29 = J.re("data-k=\"nobg\"", "")
