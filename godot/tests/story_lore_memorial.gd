# Translated from src/groups/story-lore-memorial.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_StoryLoreMemorial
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
		var BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var _cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var _mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var _seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var _arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var _mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var _bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var _eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var _cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.fcall(ok, [((float(L_GameFaithStory.STORY.size()) if L_GameFaithStory.STORY is Array else J.length_(L_GameFaithStory.STORY)) >= 40.0)])
				var _f5 = func(s = null):
					return J.fcall(ok, [(J.le((s.get("act") if s is Dictionary else J.g(s, "act")), 6.0) if J.t(J.ge((s.get("act") if s is Dictionary else J.g(s, "act")), 1.0)) else J.ge((s.get("act") if s is Dictionary else J.g(s, "act")), 1.0)), (J.s((s.get("id") if s is Dictionary else J.g(s, "id"))) + " act")])
				J.mc_forEach(L_GameFaithStory.STORY, _f5)
				J.fcall(eq, [(float(L_GameFaithStory.ACTS.size()) if L_GameFaithStory.ACTS is Array else J.length_(L_GameFaithStory.ACTS)), 7.0])
				var _f6 = func(s_1 = null):
					return J.fcall(ok, [((not J.mc_test(BAD_TEXT, (s_1.get("m") if s_1 is Dictionary else J.g(s_1, "m")))) if J.t(((J.length_((s_1.get("m") if s_1 is Dictionary else J.g(s_1, "m"))) > 80.0) if J.t((s_1.get("t") if s_1 is Dictionary else J.g(s_1, "t"))) else (s_1.get("t") if s_1 is Dictionary else J.g(s_1, "t")))) else ((J.length_((s_1.get("m") if s_1 is Dictionary else J.g(s_1, "m"))) > 80.0) if J.t((s_1.get("t") if s_1 is Dictionary else J.g(s_1, "t"))) else (s_1.get("t") if s_1 is Dictionary else J.g(s_1, "t")))), (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id"))])
				J.mc_forEach(L_GameFaithStory.STORY, _f6)
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "intro")])
				L_GamePlayer.newGame()
				var _f7 = func(n = null):
					return (J.mc_test(_RE0, (n.get("m") if n is Dictionary else J.g(n, "m"))) if J.t(J.eq((n.get("c") if n is Dictionary else J.g(n, "c")), "story")) else J.eq((n.get("c") if n is Dictionary else J.g(n, "c")), "story"))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f7)])
			var _f8 = func():
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "strength", 400.0)
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 1.0}])])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id"))
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "g0")])
				var _f9 = func(e = null):
					return (J.mc_test(_RE1, (e.get("m") if e is Dictionary else J.g(e, "m"))) if J.t(J.eq((e.get("c") if e is Dictionary else J.g(e, "c")), "story")) else J.eq((e.get("c") if e is Dictionary else J.g(e, "c")), "story"))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f9)])
				L_GameRuns.returnTown()
				var n_1 = J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))]))
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 1.0}])])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id"))
				L_GameRuns.act("strike")
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))])), n_1])
				var _f10 = func(e_1 = null):
					return J.eq((e_1.get("c") if e_1 is Dictionary else J.g(e_1, "c")), "story")
				J.fcall(ok, [(not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f10))])
			var _f11 = func():
				J.fcall(setLvl, [60.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 49.0)
				L_GameRuns.startTower(41.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 50.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(ok, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t50") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t25")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t25"))])
				J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t75")))])
				L_GameRuns.returnTown()
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t50")])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
				J.fcall(ok, [L_GamePlayer.startNGP()])
				J.fcall(ok, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "ngp") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t50")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t50"))])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "story": {"intro": 3.0, "fake": 1.0, "g0": "x"}}), "story"), "fake"), null])
			var _f12 = func():
				var _f13 = func(n_2 = null):
					var _t14 = J.mc_includes(L_GamePlayer.allNames(), n_2)
					var _t15 = (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else J.ge(L_GameData.secretOf(n_2), 0.0))
					var _t16 = (_t15 if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else J.mc_includes(L_GamePhasesTown.SIEGE_NAMES, n_2))
					var _t17 = (_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else J.eq(n_2, L_GameRivalTrials.RIVAL_KIND))
					return J.fcall(ok, [(_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else (not not J.t(J.gi(L_GameRift.GUARD_BY, n_2)))), n_2])
				J.mc_forEach(J.call_static("Object", "keys", [L_GameFaithStory.BOSS_LINES]), _f13)
				var _f18 = func(D_ = null):
					return J.fcall(ok, [J.gi(L_GameFaithStory.BOSS_LINES, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)), J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)])
				J.mc_forEach(L_GameData.DUNGEONS, _f18)
				var _f19 = func(n_3 = null):
					return J.fcall(ok, [J.gi(L_GameFaithStory.BOSS_LINES, n_3), n_3])
				J.mc_forEach(L_GameData.TW_BOSS, _f19)
				J.fcall(setLvl, [5.0])
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				L_GameRuns.spawnRoom()
				var _f20 = func(l = null):
					return (J.mc_test(_RE2, (l.get("m") if l is Dictionary else J.g(l, "m"))) if J.t(J.eq((l.get("c") if l is Dictionary else J.g(l, "c")), "boss")) else J.eq((l.get("c") if l is Dictionary else J.g(l, "c")), "boss"))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f20)])
				var b = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
				if b is Dictionary: b["hp"] = 0.0
				else: J.sk(b, "hp", 0.0)
				L_GameRuns.checkDeaths()
				var _f21 = func(l_1 = null):
					return (J.mc_test(_RE3, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m"))) if J.t(J.eq((l_1.get("c") if l_1 is Dictionary else J.g(l_1, "c")), "boss")) else J.eq((l_1.get("c") if l_1 is Dictionary else J.g(l_1, "c")), "boss"))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f21)])
			return J.fcall(J.get_global("steps"), [["six acts of passages; the first opens with a new game", _f4], ["the first clear of each gate tells its part, once", _f8], ["Tower milestones and New Game+ have passages, and they survive saves and New Game+", _f11], ["bosses speak when the fight starts and when they fall", _f12]])
		J.fcall(test, ["Story: six acts of passages; the first opens with a new game; the first clear of each gate tells its part, once (and 2 more)", _f3])
		var _f22 = func():
			J.sk((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "g0", 2.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "lore"
			else: J.sk(L_UiIcons.ui, "tab", "lore")
			var h = J.fcall(renderAll, ["lore"])
			J.fcall(ok, [J.mc_test(_RE4, h)])
			J.fcall(ok, [J.mc_test(_RE5, h)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			J.fcall(ok, [J.mc_test(_RE6, J.fcall(renderAll, ["hist"])), "R40: Lore is the Story page"])
		J.fcall(test, ["Story: the Lore page lists what you have read, by act", _f22])
	J.fcall(_f1, [])
	var _f23 = func():
		var _d24 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d24.get("test") if _d24 is Dictionary else J.g(_d24, "test"))
		var ok_1 = (_d24.get("ok") if _d24 is Dictionary else J.g(_d24, "ok"))
		var eq_1 = (_d24.get("eq") if _d24 is Dictionary else J.g(_d24, "eq"))
		var fix_1 = (_d24.get("fix") if _d24 is Dictionary else J.g(_d24, "fix"))
		var setLvl_1 = (_d24.get("setLvl") if _d24 is Dictionary else J.g(_d24, "setLvl"))
		var foe_1 = (_d24.get("foe") if _d24 is Dictionary else J.g(_d24, "foe"))
		var arena_1 = (_d24.get("arena") if _d24 is Dictionary else J.g(_d24, "arena"))
		var renderAll_1 = (_d24.get("renderAll") if _d24 is Dictionary else J.g(_d24, "renderAll"))
		var BAD_TEXT_1 = (_d24.get("BAD_TEXT") if _d24 is Dictionary else J.g(_d24, "BAD_TEXT"))
		var eventScene_1 = (_d24.get("eventScene") if _d24 is Dictionary else J.g(_d24, "eventScene"))
		var _f25 = func():
			var _f26 = func():
				var _f27 = func(s_2 = null):
					return (s_2.get("id") if s_2 is Dictionary else J.g(s_2, "id"))
				J.fcall(eq_1, [J.g(J.new_obj("Set", [J.mc_map(L_GameFaithStory.STORY, _f27)]), "size"), (float(L_GameFaithStory.STORY.size()) if L_GameFaithStory.STORY is Array else J.length_(L_GameFaithStory.STORY))])
				var _f28 = func(s_3 = null):
					return (s_3.get("t") if s_3 is Dictionary else J.g(s_3, "t"))
				J.fcall(eq_1, [J.g(J.new_obj("Set", [J.mc_map(L_GameFaithStory.STORY, _f28)]), "size"), (float(L_GameFaithStory.STORY.size()) if L_GameFaithStory.STORY is Array else J.length_(L_GameFaithStory.STORY)), "titles unique"])
				var _f29 = func(s_4 = null):
					J.fcall(ok_1, [((not J.mc_test(BAD_TEXT_1, (s_4.get("m") if s_4 is Dictionary else J.g(s_4, "m")))) if J.t(((J.length_((s_4.get("m") if s_4 is Dictionary else J.g(s_4, "m"))) > 120.0) if J.t((s_4.get("t") if s_4 is Dictionary else J.g(s_4, "t"))) else (s_4.get("t") if s_4 is Dictionary else J.g(s_4, "t")))) else ((J.length_((s_4.get("m") if s_4 is Dictionary else J.g(s_4, "m"))) > 120.0) if J.t((s_4.get("t") if s_4 is Dictionary else J.g(s_4, "t"))) else (s_4.get("t") if s_4 is Dictionary else J.g(s_4, "t")))), (s_4.get("t") if s_4 is Dictionary else J.g(s_4, "t"))])
				J.mc_forEach(J.mc_concat(L_GameFaithStory.STORY, L_GameFaithStory.LORE_PAGES), _f29)
				var a = [null]
				a[0] = 1.0
				var _first30 = true
				while true:
					if not _first30:
						a[0] = J.n(a[0]) + 1.0
						pass
					_first30 = false
					if not (J.le(a[0], 6.0)):
						break
					var _f31 = func(s_5 = null):
						return J.eq((s_5.get("act") if s_5 is Dictionary else J.g(s_5, "act")), a[0])
					J.fcall(ok_1, [(J.length_(J.mc_filter(L_GameFaithStory.STORY, _f31)) >= 6.0), (("act " + J.s(a[0])) + " has substance")])
					pass
				J.fcall(eq_1, [(float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)), 23.0])
				J.fcall(eq_1, [L_GameAbbey.ABBEY_PAGES, 20.0])
				var i = 1.0
				var _first32 = true
				while true:
					if not _first32:
						i = J.n(i) + 1.0
						pass
					_first32 = false
					if not (J.lt(i, L_GameAbbey.ABBEY_PAGES)):
						break
					J.fcall(ok_1, [J.gt(L_GameFaithStory.PAGE_LV(i), L_GameFaithStory.PAGE_LV((J.n(i) - 1.0)))])
					pass
				var _f33 = func(p = null):
					return (p.get("abbey") if p is Dictionary else J.g(p, "abbey"))
				J.fcall(ok_1, [J.mc_every(J.mc_slice(L_GameFaithStory.LORE_PAGES, L_GameAbbey.ABBEY_PAGES), _f33), "the last three lie in Vane Abbey"])
				J.fcall(ok_1, [J.le(L_GameFaithStory.PAGE_LV((J.n(L_GameAbbey.ABBEY_PAGES) - 1.0)), 45.0), "the abbey's last page waits for a level a first 100 days reaches (~50)"])
				var _f34 = func(B = null):
					var _f35 = func(s_6 = null):
						return J.fcall(ok_1, [(not J.mc_includes((s_6.get("m") if s_6 is Dictionary else J.g(s_6, "m")), (B.get("name") if B is Dictionary else J.g(B, "name")))), (((J.s((s_6.get("t") if s_6 is Dictionary else J.g(s_6, "t"))) + " keeps ") + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + " secret")])
					J.mc_forEach(J.mc_concat(L_GameFaithStory.STORY, L_GameFaithStory.LORE_PAGES), _f35)
				J.mc_forEach(L_GameData.SECRET, _f34)
			var _f36 = func():
				J.fcall(setLvl_1, [1.0])
				if L_GameData.S is Dictionary: L_GameData.S["story"] = {"intro": 1.0}
				else: J.sk(L_GameData.S, "story", {"intro": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 0.0)
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [(not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "raise1")))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "raise1")])
				var _f37 = func(n_4 = null):
					return (J.mc_test(_RE7, (n_4.get("m") if n_4 is Dictionary else J.g(n_4, "m"))) if J.t(J.eq((n_4.get("c") if n_4 is Dictionary else J.g(n_4, "c")), "story")) else J.eq((n_4.get("c") if n_4 is Dictionary else J.g(n_4, "c")), "story"))
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f37)])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				L_GameFaithStory.loreCheck()
				J.fcall(eq_1, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 0.0, "once"])
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])]])
				J.fcall(fix_1, [0.99])
				L_GameRuns.roomWon()
				J.fcall(setLvl_1, [5.0])
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "lv5")])
				var _f38 = func(e_2 = null):
					return (J.mc_test(_RE8, (e_2.get("m") if e_2 is Dictionary else J.g(e_2, "m"))) if J.t(J.eq((e_2.get("c") if e_2 is Dictionary else J.g(e_2, "c")), "story")) else J.eq((e_2.get("c") if e_2 is Dictionary else J.g(e_2, "c")), "story"))
				J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f38), "inside a run it goes to the room"])
				L_GameRuns.flee()
				J.fcall(setLvl_1, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				L_GamePantheon.swear("dis")
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [((not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "oath_hon"))) if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "oath_dis")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "oath_dis"))])
				J.fcall(ok_1, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "ult1") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "tower0")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "tower0"))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "secret_3", 1.0)
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [((not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "secret6"))) if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "secret1")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "secret1"))])
			return J.fcall(J.get_global("steps"), [["every passage and page is written, unique and clean; acts run in order through the game", _f26], ["milestone passages unlock as you reach them, once, and go to the room when you are in one", _f36]])
		J.fcall(test_1, ["Lore: every passage and page is written, unique and clean; acts run in order through the game (and 1 more)", _f25])
		var _f39 = func():
			var _f40 = func():
				J.fcall(setLvl_1, [70.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 59.0)
				if L_GameData.S is Dictionary: L_GameData.S["story"] = {}
				else: J.sk(L_GameData.S, "story", {})
				L_GameRuns.startTower(51.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 60.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_1, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				var _t41 = (J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t25") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t10")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t10"))
				var _t42 = (J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t50") if J.t((J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t40") if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else _t41)) else (J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t40") if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else _t41))
				J.fcall(ok_1, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t60") if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else _t42)])
				J.fcall(ok_1, [(not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t75")))])
				L_GameRuns.returnTown()
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 150.0)
				L_GameFaithStory.loreCheck()
				var _t43 = (J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t150") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t110")) else J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t110"))
				J.fcall(ok_1, [((not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "t200"))) if (_t43 is Array or _t43 is Dictionary or (_t43 and _t43 == _t43)) else _t43)])
			var _f44 = func():
				J.fcall(setLvl_1, [1.0])
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 0.0
				else: J.sk(L_GameData.S, "pages", 0.0)
				J.fcall(fix_1, [0.0])
				J.fcall(ok_1, [(not J.t(L_GameFaithStory.findPage("elite", null))), ("page 1 waits for level " + J.s(L_GameFaithStory.PAGE_LV(0.0)))])
				J.fcall(setLvl_1, [L_GameFaithStory.PAGE_LV(0.0)])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.fcall(ok_1, [L_GameFaithStory.findPage("elite", null)])
				J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 1.0])
				var _f45 = func(n_5 = null):
					var _t46 = J.mc_test(_RE9, (n_5.get("m") if n_5 is Dictionary else J.g(n_5, "m")))
					return (J.mc_includes((n_5.get("m") if n_5 is Dictionary else J.g(n_5, "m")), J.g((L_GameFaithStory.LORE_PAGES[0] if L_GameFaithStory.LORE_PAGES is Array and L_GameFaithStory.LORE_PAGES.size() > 0 else J.gi(L_GameFaithStory.LORE_PAGES, 0.0)), "t")) if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)) else _t46)
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f45)])
				J.fcall(ok_1, [(not J.t(L_GameFaithStory.findPage("boss", null))), "page 2 waits for its level"])
				J.fcall(setLvl_1, [L_GameFaithStory.PAGE_LV(1.0)])
				J.fcall(fix_1, [0.99])
				J.fcall(ok_1, [(not J.t(L_GameFaithStory.findPage("boss", null))), "a miss"])
				J.fcall(fix_1, [0.0])
				J.fcall(ok_1, [L_GameFaithStory.findPage("boss", null)])
				J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 2.0])
				J.fcall(setLvl_1, [80.0])
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1.0, "boss": true}])]])
				J.fcall(fix_1, [0.0])
				var b_1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
				if b_1 is Dictionary: b_1["hp"] = 0.0
				else: J.sk(b_1, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 3.0, "a boss can hold one"])
				L_GameRuns.flee()
				J.fcall(eventScene_1, ["coffer"])
				J.fcall(fix_1, [0.0])
				L_GameGateRules.resolveEvent("open")
				J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 4.0, "a coffer can hold one"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = L_GameAbbey.ABBEY_PAGES
				else: J.sk(L_GameData.S, "pages", L_GameAbbey.ABBEY_PAGES)
				J.fcall(ok_1, [(not J.t(L_GameFaithStory.findPage("secret", null))), "the abbey's pages lie only in the abbey"])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": L_GameData.ABBEY, "events": []}
				else: J.sk(L_GameData.S, "run", {"di": L_GameData.ABBEY, "events": []})
				J.fcall(ok_1, [L_GameFaithStory.findPage("secret", (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), "found there"])
				J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), J.add(L_GameAbbey.ABBEY_PAGES, 1.0)])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))
				else: J.sk(L_GameData.S, "pages", (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))
				J.fcall(ok_1, [(not J.t(L_GameFaithStory.findPage("secret", null))), "none past the last"])
			return J.fcall(J.get_global("steps"), [["more Tower milestones (10, 40, 60, 90) and the Abyss", _f40], ["torn pages come in order, wait for their level, and drop from bosses, wardens, elites, coffers and secret masters", _f44]])
		J.fcall(test_1, ["Lore: more Tower milestones (10, 40, 60, 90) and the Abyss (and 1 more)", _f39])
		var _f47 = func():
			var _f48 = func():
				J.fcall(setLvl_1, [1.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 0.0)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["story"] = {"intro": 1.0, "g0": 2.0}
				else: J.sk(L_GameData.S, "story", {"intro": 1.0, "g0": 2.0})
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 3.0
				else: J.sk(L_GameData.S, "pages", 3.0)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "lore"
				else: J.sk(L_UiIcons.ui, "tab", "lore")
				var h_1 = J.fcall(renderAll_1, ["lore"])
				var _t49 = J.mc_includes(h_1, "h-lore")
				var _t50 = (J.mc_includes(h_1, J.g((L_GameFaithStory.LORE_PAGES[2] if L_GameFaithStory.LORE_PAGES is Array and L_GameFaithStory.LORE_PAGES.size() > 2 else J.gi(L_GameFaithStory.LORE_PAGES, 2.0)), "t")) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)
				J.fcall(ok_1, [((not J.mc_includes(h_1, J.g((L_GameFaithStory.LORE_PAGES[3] if L_GameFaithStory.LORE_PAGES is Array and L_GameFaithStory.LORE_PAGES.size() > 3 else J.gi(L_GameFaithStory.LORE_PAGES, 3.0)), "t"))) if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50)])
				var _t51 = J.mc_test(_RE10, h_1)
				var _t52 = (J.mc_test(_RE11, h_1) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)
				J.fcall(ok_1, [((not J.mc_test(_RE12, h_1)) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52), "later acts stay hidden until the one before has begun"])
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))
				else: J.sk(L_GameData.S, "pages", (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))
				J.sk((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "pages", 1.0)
				h_1 = J.fcall(renderAll_1, ["all"])
				J.fcall(ok_1, [J.mc_test(_RE13, h_1)])
				J.fcall(eq_1, [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "pages": 99.0}), "pages"), (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))])
				J.fcall(eq_1, [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "pages": "x"}), "pages"), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 7.0
				else: J.sk(L_GameData.S, "pages", 7.0)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if J.t(L_GamePlayer.canNGP()):
					L_GamePlayer.startNGP(null)
					J.fcall(eq_1, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 7.0, "kept through New Game+"])
					pass
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
				else: J.sk(L_UiIcons.ui, "tab", "codex")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "basics"
				else: J.sk(L_UiIcons.ui, "cx", "basics")
				J.fcall(ok_1, [J.mc_includes(J.fcall(renderAll_1, ["cx"]), (J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))) + " torn pages"))])
				J.fcall(ok_1, [J.eq(J.gi((L_UiScreens.LEDGER[0] if L_UiScreens.LEDGER is Array and L_UiScreens.LEDGER.size() > 0 else J.gi(L_UiScreens.LEDGER, 0.0)), 0.0), "lore"), "Lore is the first Ledger page"])
			var _f53 = func():
				J.fcall(setLvl_1, [60.0])
				if L_GameData.S is Dictionary: L_GameData.S["story"] = {}
				else: J.sk(L_GameData.S, "story", {})
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = (J.n(L_GameAbbey.ABBEY_PAGES) - 1.0)
				else: J.sk(L_GameData.S, "pages", (J.n(L_GameAbbey.ABBEY_PAGES) - 1.0))
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [(not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "pages")))])
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = L_GameAbbey.ABBEY_PAGES
				else: J.sk(L_GameData.S, "pages", L_GameAbbey.ABBEY_PAGES)
				L_GameFaithStory.loreCheck()
				J.fcall(ok_1, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "pages"), "the twentieth page: the abbey keeps three more"])
			return J.fcall(J.get_global("steps"), [["the Lore page shows acts as you reach them and the pages you hold; pages survive saves and New Game+", _f48], ["the last passage opens only when every page is home", _f53]])
		J.fcall(test_1, ["Lore: the Lore page shows acts as you reach them and the pages you hold; pages survive saves and New Game+; the last passage opens only when every page is home", _f47])
	J.fcall(_f23, [])
	var _f54 = func():
		var test_2 = [null]
		var ok_2 = [null]
		var eq_2 = [null]
		var fix_2 = [null]
		var seq_1 = [null]
		var setLvl_2 = [null]
		var foe_2 = [null]
		var arena_2 = [null]
		var mkMinion_1 = [null]
		var renderAll_2 = [null]
		var cdx_1 = [null]
		var invariants_1 = [null]
		var shatter = [null]
		var near1 = [null]
		var _fn55 = func(a_1 = null, b_2 = null):
			J.fcall(ok_2[0], [(J.m_abs((J.n(a_1) - J.n(b_2))) <= 1.0), ((("expected about " + J.s(b_2)) + ", got ") + J.s(a_1))])
		near1[0] = _fn55
		var _d56 = J.g(J.builtin("window"), "LOTD_T")
		test_2[0] = (_d56.get("test") if _d56 is Dictionary else J.g(_d56, "test"))
		ok_2[0] = (_d56.get("ok") if _d56 is Dictionary else J.g(_d56, "ok"))
		eq_2[0] = (_d56.get("eq") if _d56 is Dictionary else J.g(_d56, "eq"))
		fix_2[0] = (_d56.get("fix") if _d56 is Dictionary else J.g(_d56, "fix"))
		seq_1[0] = (_d56.get("seq") if _d56 is Dictionary else J.g(_d56, "seq"))
		setLvl_2[0] = (_d56.get("setLvl") if _d56 is Dictionary else J.g(_d56, "setLvl"))
		foe_2[0] = (_d56.get("foe") if _d56 is Dictionary else J.g(_d56, "foe"))
		arena_2[0] = (_d56.get("arena") if _d56 is Dictionary else J.g(_d56, "arena"))
		mkMinion_1[0] = (_d56.get("mkMinion") if _d56 is Dictionary else J.g(_d56, "mkMinion"))
		renderAll_2[0] = (_d56.get("renderAll") if _d56 is Dictionary else J.g(_d56, "renderAll"))
		cdx_1[0] = (_d56.get("cdx") if _d56 is Dictionary else J.g(_d56, "cdx"))
		invariants_1[0] = (_d56.get("invariants") if _d56 is Dictionary else J.g(_d56, "invariants"))
		var _f57 = func(m = null):
			J.fcall(arena_2[0], [[J.fcall(foe_2[0], [{"hp": 0.0, "dead": true}])], 0.0])
			if m is Dictionary: m["hp"] = 0.0
			else: J.sk(m, "hp", 0.0)
			J.fcall(fix_2[0], [0.0])
			L_GameRuns.roomWon()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		shatter[0] = _f57
		var _f58 = func():
			var _f59 = func():
				J.fcall(setLvl_2[0], [8.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 12.0
				else: J.sk(L_GameData.S, "day", 12.0)
				var m_1 = J.fcall(mkMinion_1[0], [{"nick": "Brine", "lvl": 7.0, "stage": 1.0, "traits": ["thick", "vicious"], "rankI": 0.0}])
				J.fcall(shatter[0], [m_1])
				J.fcall(ok_2[0], [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_1)), "gone from the army"])
				J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 1.0])
				var e_3 = J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)
				J.fcall(eq_2[0], [J.mc_join([(e_3.get("nick") if e_3 is Dictionary else J.g(e_3, "nick")), (e_3.get("kind") if e_3 is Dictionary else J.g(e_3, "kind")), (e_3.get("name") if e_3 is Dictionary else J.g(e_3, "name")), (e_3.get("rk") if e_3 is Dictionary else J.g(e_3, "rk")), (e_3.get("lvl") if e_3 is Dictionary else J.g(e_3, "lvl")), (e_3.get("st") if e_3 is Dictionary else J.g(e_3, "st")), J.mc_join((e_3.get("tr") if e_3 is Dictionary else J.g(e_3, "tr"))), (e_3.get("day") if e_3 is Dictionary else J.g(e_3, "day")), (e_3.get("g") if e_3 is Dictionary else J.g(e_3, "g"))], "|"), "Brine|Tunnel Rat|Tunnel Rat|0|7|1|thick,vicious|12|0"])
				var _f60 = func(n_6 = null):
					return J.eq((n_6.get("m") if n_6 is Dictionary else J.g(n_6, "m")), "Brine the Greater Tunnel Rat is written into the Memorial.")
				J.fcall(ok_2[0], [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f60), "the notice"])
				J.fcall(eq_2[0], [L_GamePhasesTown.memWhere(e_3), ("Shattered in the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name")))])
				J.fcall(eq_2[0], [L_GamePhasesTown.memWhere({"f": 30.0}), "Shattered in the Hell Tower, floor 30"])
				J.fcall(eq_2[0], [L_GamePhasesTown.memWhere({"rd": 4.0}), "Shattered in the Rift, depth 4"])
				var b_3 = J.fcall(mkMinion_1[0], [{"nick": "Bound", "traits": ["gravebound"]}])
				J.fcall(shatter[0], [b_3])
				J.fcall(ok_2[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_3), "Grave-bound never shatters"])
				J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 1.0])
				J.fcall(invariants_1[0], ["after shatter"])
			var _f61 = func():
				J.fcall(setLvl_2[0], [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var c = J.fcall(mkMinion_1[0], [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0}])
				var f = J.fcall(mkMinion_1[0], [{"nick": "Rook", "lvl": 12.0, "rankI": 2.0}])
				var _f62 = func(m_2 = null):
					return ((not J.eq(m_2, f)) if J.t((not J.eq(m_2, c))) else (not J.eq(m_2, c)))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f62)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f62))
				J.fcall(seq_1[0], [[0.0, 0.99, 0.0], 0.0])
				var r = L_GameExp.resolveRaid({"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c, f], "odds": 0.5, "saved": 1.0})
				J.fcall(eq_2[0], [(r.get("lost") if r is Dictionary else J.g(r, "lost")), 1.0])
				J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 1.0])
				J.fcall(eq_2[0], [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "nick"), "Rook"])
				J.fcall(eq_2[0], [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "raid"), 2.0])
				J.fcall(eq_2[0], [L_GamePhasesTown.memWhere(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)), ("Fell on a raid to the " + J.s(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "name")))])
				var x = J.fcall(mkMinion_1[0], [{"nick": "Freed", "stage": 2.0}])
				L_GameRuns.release((x.get("uid") if x is Dictionary else J.g(x, "uid")))
				J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 1.0, "release is a choice: not recorded"])
			return J.fcall(J.get_global("steps"), [["a shattered minion is written down with its name, kind, rank, level, stage, traits, day and gate, and one notice", _f59], ["a minion fallen on a raid is written down; a released one is not", _f61]])
		J.fcall(test_2[0], ["Memorial: a shattered minion is written down with its name, kind, rank, level, stage, traits, day and gate, and one notice (and 1 more)", _f58])
		var _f63 = func():
			J.fcall(setLvl_2[0], [5.0])
			J.fcall(eq_2[0], [L_GamePhasesTown.MEM_MAX, 200.0])
			var _f64 = func(_x_1 = null, i_1 = null):
				return {"nick": ("N" + J.s(i_1)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "g": 0.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f64])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f64]))
			var m_3 = J.fcall(mkMinion_1[0], [{"nick": "Newest"}])
			J.fcall(shatter[0], [m_3])
			J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), L_GamePhasesTown.MEM_MAX])
			J.fcall(eq_2[0], [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "nick"), "Newest"])
			J.fcall(eq_2[0], [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (J.n(L_GamePhasesTown.MEM_MAX) - 1.0)), "nick"), "N198", "the oldest dropped"])
			var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del(old, "memorial")
			J.del(old, "honor")
			var g = L_GamePlayer.normalizeSave(old)
			var _t65 = J.call_static("Array", "isArray", [(g.get("memorial") if g is Dictionary else J.g(g, "memorial"))])
			J.fcall(ok_2[0], [(J.eq(J.length_((g.get("memorial") if g is Dictionary else J.g(g, "memorial"))), 0.0) if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65)])
			J.fcall(eq_2[0], [(g.get("honor") if g is Dictionary else J.g(g, "honor")), null])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["memorial"] = J.mc_concat([null, {"nick": 5.0}, {"nick": "Ok<b>", "name": "Tunnel Rat", "rk": 99.0, "lvl": (-3.0), "st": 9.0, "tr": ["nope", "thick"], "day": "x", "g": 77.0}], (bad.get("memorial") if bad is Dictionary else J.g(bad, "memorial")))
			else: J.sk(bad, "memorial", J.mc_concat([null, {"nick": 5.0}, {"nick": "Ok<b>", "name": "Tunnel Rat", "rk": 99.0, "lvl": (-3.0), "st": 9.0, "tr": ["nope", "thick"], "day": "x", "g": 77.0}], (bad.get("memorial") if bad is Dictionary else J.g(bad, "memorial"))))
			var h_2 = L_GamePlayer.normalizeSave(bad)
			J.fcall(eq_2[0], [J.length_((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial"))), L_GamePhasesTown.MEM_MAX])
			J.fcall(eq_2[0], [J.g(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "nick"), "Okb"])
			J.fcall(eq_2[0], [J.g(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "rk"), ((float(L_GameData.RANKS.size()) if L_GameData.RANKS is Array else J.length_(L_GameData.RANKS)) - 1.0)])
			J.fcall(eq_2[0], [J.g(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "lvl"), 1.0])
			J.fcall(eq_2[0], [J.g(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "st"), L_GameSkillsMarket.STAGE_MAX])
			J.fcall(eq_2[0], [J.mc_join(J.g(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "tr")), "thick"])
			J.fcall(ok_2[0], [(not J.has_key(J.gi((h_2.get("memorial") if h_2 is Dictionary else J.g(h_2, "memorial")), 0.0), "g"))])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_slice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0, 3.0)
			else: J.sk(L_GameData.S, "memorial", J.mc_slice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0, 3.0))
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_2[0], [L_GamePlayer.startNGP()])
			J.fcall(eq_2[0], [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 3.0, "kept through New Game+"])
			J.fcall(eq_2[0], [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "nick"), "Newest"])
		J.fcall(test_2[0], ["Memorial: newest first, capped at 200, kept through New Game+, and old saves load with an empty one", _f63])
		var _f66 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			var h_3 = J.fcall(renderAll_2[0], ["empty memorial"])
			var _t67 = J.mc_test(_RE14, h_3)
			J.fcall(ok_2[0], [(J.mc_test(_RE15, h_3) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67)])
			J.fcall(ok_2[0], [J.mc_test(_RE16, h_3), "a Ledger sub-tab"])
			J.fcall(setLvl_2[0], [8.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var m_4 = J.fcall(mkMinion_1[0], [{"nick": "Brine", "stage": 1.0, "traits": ["thick"]}])
			J.fcall(shatter[0], [m_4])
			var n_7 = J.fcall(mkMinion_1[0], [{"nick": "Ash"}])
			J.fcall(shatter[0], [n_7])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			h_3 = J.fcall(renderAll_2[0], ["memorial"])
			J.fcall(ok_2[0], [(J.mc_indexOf(h_3, "<b>Ash</b>") < J.mc_indexOf(h_3, "<b>Brine</b>")), "newest first"])
			var _t68 = J.mc_match(h_3, J.re("class=\"mem-row\"", "g"))
			J.fcall(eq_2[0], [J.length_((_t68 if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else [])), 2.0])
			J.fcall(ok_2[0], [J.mc_test(_RE17, h_3), "the army icon"])
			var _t69 = J.mc_test(_RE18, h_3)
			var _t70 = (J.mc_test(_RE19, h_3) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)
			var _t71 = (J.mc_test(_RE20, h_3) if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)
			J.fcall(ok_2[0], [(J.mc_test(_RE21, h_3) if (_t71 is Array or _t71 is Dictionary or (_t71 and _t71 == _t71)) else _t71)])
			var _t72 = J.mc_test(_RE22, J.fcall(cdx_1[0], ["raising"]))
			J.fcall(ok_2[0], [(J.mc_test(_RE23, J.fcall(cdx_1[0], ["raising"])) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72), "Codex"])
		J.fcall(test_2[0], ["Memorial: the Ledger page lists the fallen newest first with icons, and an empty page says one line", _f66])
		var _f73 = func():
			J.fcall(setLvl_2[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var d0 = J.fcall(mkMinion_1[0], [{"nick": "Low", "lvl": 10.0, "stage": 0.0}])
			J.fcall(shatter[0], [d0])
			var d1 = J.fcall(mkMinion_1[0], [{"nick": "High", "lvl": 10.0, "stage": 1.0}])
			J.fcall(shatter[0], [d1])
			var a_2 = J.fcall(mkMinion_1[0], [{"lvl": 10.0}])
			var r_1 = J.fcall(mkMinion_1[0], [{"lvl": 10.0}])
			var _f74 = func(x_2 = null):
				return (not J.eq(x_2, r_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f74)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f74))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_1)
			var hp = (a_2.get("maxHp") if a_2 is Dictionary else J.g(a_2, "maxHp"))
			var rhp = (r_1.get("maxHp") if r_1 is Dictionary else J.g(r_1, "maxHp"))
			J.fcall(eq_2[0], [L_GamePhasesTown.honourCost(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)), J.m_round((J.n(L_GameData.mneed(10.0)) * 0.6))])
			J.sk_acc(L_GameData.S, "gold", 0.0)
			J.fcall(ok_2[0], [(not J.t(L_GamePhasesTown.honour(0.0))), "no gold"])
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			J.fcall(ok_2[0], [(not J.t(L_GamePhasesTown.honour(1.0))), "stage 0 cannot be honoured"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			var h_4 = J.fcall(renderAll_2[0], ["honour"])
			var _t75 = J.mc_includes(h_4, "data-a=\"honour\" data-k=\"0\"")
			J.fcall(ok_2[0], [((not J.mc_includes(h_4, "data-a=\"honour\" data-k=\"1\"")) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75)])
			var g_1 = J.g(L_GameData.S, "gold")
			J.mcall(L_UiInput.ACTIONS, "honour", ["0"])
			J.fcall(eq_2[0], [J.g(L_GameData.S, "gold"), (J.n(g_1) - J.n(L_GamePhasesTown.honourCost(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0))))])
			J.fcall(ok_2[0], [L_GamePhasesTown.remembered()])
			J.fcall(eq_2[0], [(a_2.get("maxHp") if a_2 is Dictionary else J.g(a_2, "maxHp")), J.m_round((J.n(hp) * 1.05)), "+5%"])
			J.fcall(near1[0], [(r_1.get("maxHp") if r_1 is Dictionary else J.g(r_1, "maxHp")), (J.n(rhp) * 1.05)])
			J.fcall(ok_2[0], [(not J.t(L_GamePhasesTown.honour(0.0))), "once a day"])
			h_4 = J.fcall(renderAll_2[0], ["honoured"])
			var _t76 = J.mc_test(_RE24, h_4)
			J.fcall(ok_2[0], [((not J.mc_test(_RE25, h_4)) if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else _t76)])
			J.fcall(ok_2[0], [J.mc_test(_RE26, h_4), "status chip"])
			J.fcall(invariants_1[0], ["remembered"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			J.fcall(ok_2[0], [(not J.t(L_GamePhasesTown.remembered())), "gone at dawn"])
			J.fcall(eq_2[0], [(a_2.get("maxHp") if a_2 is Dictionary else J.g(a_2, "maxHp")), hp])
			J.fcall(eq_2[0], [(a_2.get("hp") if a_2 is Dictionary else J.g(a_2, "hp")), (a_2.get("maxHp") if a_2 is Dictionary else J.g(a_2, "maxHp"))])
			J.fcall(invariants_1[0], ["after dawn"])
			J.fcall(ok_2[0], [L_GamePhasesTown.honour(0.0), "a new day"])
			J.fcall(arena_2[0], [[J.fcall(foe_2[0], [])], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["honor"] = null
			else: J.sk(L_GameData.S, "honor", null)
			J.fcall(ok_2[0], [(not J.t(L_GamePhasesTown.honour(0.0))), "never in a run"])
		J.fcall(test_2[0], ["Memorial: honour once a day in town for about a Bone Altar level; +5% max HP for the living army until dawn", _f73])
	J.fcall(_f54, [])
	var _f77 = func():
		var _d78 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d78.get("test") if _d78 is Dictionary else J.g(_d78, "test"))
		var ok_3 = (_d78.get("ok") if _d78 is Dictionary else J.g(_d78, "ok"))
		var eq_3 = (_d78.get("eq") if _d78 is Dictionary else J.g(_d78, "eq"))
		var near_1 = (_d78.get("near") if _d78 is Dictionary else J.g(_d78, "near"))
		var setLvl_3 = (_d78.get("setLvl") if _d78 is Dictionary else J.g(_d78, "setLvl"))
		var mkMinion_2 = (_d78.get("mkMinion") if _d78 is Dictionary else J.g(_d78, "mkMinion"))
		var renderAll_3 = (_d78.get("renderAll") if _d78 is Dictionary else J.g(_d78, "renderAll"))
		var cdx_2 = (_d78.get("cdx") if _d78 is Dictionary else J.g(_d78, "cdx"))
		var invariants_2 = (_d78.get("invariants") if _d78 is Dictionary else J.g(_d78, "invariants"))
		var _f79 = func(n_8 = null):
			var _f80 = func(_x_3 = null, i_2 = null):
				return {"nick": ("H" + J.s(i_2)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "g": 0.0}
			return J.call_static("Array", "from", [{"length": n_8}, _f80])
		var names = _f79
		var _f81 = func():
			J.fcall(setLvl_3, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.fcall(names, [3.0])
			else: J.sk(L_GameData.S, "memorial", J.fcall(names, [3.0]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var m_5 = J.fcall(mkMinion_2, [{"nick": "Live", "lvl": 20.0}])
			var hp_1 = (m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp"))
			J.fcall(eq_3, [L_GamePhasesTown.headTiers(), 0.0])
			J.fcall(eq_3, [L_GamePhasesTown.headBonus(), 0.0])
			J.fcall(eq_3, [L_GamePhasesTown.headCost(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)), L_GamePhasesTown.HEAD_GOLD])
			J.sk_acc(L_GameData.S, "gold", (J.n(L_GamePhasesTown.HEAD_GOLD) - 1.0))
			J.fcall(ok_3, [(not J.t(L_GamePhasesTown.carveHead(0.0))), "too poor"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			J.fcall(ok_3, [J.mc_test(_RE27, J.fcall(renderAll_3, ["poor head"])), "a disabled button"])
			J.sk_acc(L_GameData.S, "gold", 10000000.0)
			J.fcall(ok_3, [L_GamePhasesTown.carveHead(0.0)])
			J.fcall(eq_3, [J.g(L_GameData.S, "gold"), (10000000.0 - J.n(L_GamePhasesTown.HEAD_GOLD))])
			J.fcall(eq_3, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "hs"), 1.0])
			var _t82 = J.gt(L_GamePhasesTown.headBonus(), 0.0)
			J.fcall(ok_3, [(J.le(L_GamePhasesTown.headBonus(), L_GamePhasesTown.HEAD_K) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82), "about HEAD_K for one tier"])
			J.fcall(near_1, [(m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp")), (J.n(hp_1) * J.n(J.add(1.0, L_GamePhasesTown.headBonus()))), 1.0])
			J.fcall(eq_3, [L_GamePhasesTown.headCost(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)), J.m_round((J.n(L_GamePhasesTown.HEAD_GOLD) * J.n(L_GamePhasesTown.HEAD_GROW))), "the next tier costs more"])
			var g_2 = J.g(L_GameData.S, "gold")
			J.mcall(L_UiInput.ACTIONS, "head", ["0"])
			J.fcall(eq_3, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "hs"), 2.0])
			J.fcall(eq_3, [J.g(L_GameData.S, "gold"), (J.n(g_2) - J.m_round((J.n(L_GamePhasesTown.HEAD_GOLD) * J.n(L_GamePhasesTown.HEAD_GROW))))])
			J.fcall(ok_3, [J.gt(L_GamePlayer.T_("headG"), 0.0), "spend is counted"])
			var h_5 = J.fcall(renderAll_3, ["headstones"])
			var _t83 = J.mc_includes(h_5, "Headstone, tier 2")
			J.fcall(ok_3, [(J.mc_includes(h_5, "Headstones: 2 tiers carved") if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else _t83), "shown"])
			var _t84 = J.mc_includes(h_5, "Raise headstone")
			J.fcall(ok_3, [(J.mc_includes(h_5, "Carve a headstone") if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else _t84), "buttons"])
			J.sk(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 1.0), "hs", L_GamePhasesTown.HEAD_TOP)
			J.sk(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 2.0), "hs", L_GamePhasesTown.HEAD_TOP)
			var _t85 = J.lt(L_GamePhasesTown.headBonus(), L_GamePhasesTown.HEAD_CAP)
			J.fcall(ok_3, [(J.gt(L_GamePhasesTown.headBonus(), (J.n(L_GamePhasesTown.HEAD_CAP) * 0.99)) if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else _t85), "never past the cap"])
			J.fcall(ok_3, [(not J.t(L_GamePhasesTown.carveHead(1.0))), "a top stone cannot rise"])
			L_GamePlayer.syncArmy()
			J.fcall(near_1, [(m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp")), (J.n(hp_1) * J.n(J.add(1.0, L_GamePhasesTown.headBonus()))), 1.0])
			J.fcall(ok_3, [J.gt((m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp")), hp_1), "stronger"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "dungeon"
			else: J.sk(L_GameData.S, "mode", "dungeon")
			J.fcall(ok_3, [(not J.t(L_GamePhasesTown.carveHead(0.0))), "town only"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(invariants_2, ["headstones"])
			J.fcall(ok_3, [J.mc_includes(J.fcall(cdx_2, ["minions"]), "headstone"), "Codex line"])
		J.fcall(test_3, ["Headstones: carving costs gold and raises the minions' max HP; the next tier costs more; the bonus is softly capped", _f81])
		var _f86 = func():
			var _f87 = func():
				J.fcall(setLvl_3, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.fcall(names, [2.0])
				else: J.sk(L_GameData.S, "memorial", J.fcall(names, [2.0]))
				var old_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_3, [(not J.has_key(J.gi((old_1.get("memorial") if old_1 is Dictionary else J.g(old_1, "memorial")), 0.0), "hs")), "none on an old entry"])
				J.fcall(eq_3, [L_GamePhasesTown.headTiers(), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": "x"}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": (-2.0)}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": 3.7}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": 1000000000.0}])]
				else: J.sk(L_GameData.S, "memorial", [J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": "x"}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": (-2.0)}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": 3.7}]), J.call_static("Object", "assign", [J.gi(J.fcall(names, [1.0]), 0.0), {"hs": 1000000000.0}])])
				var g_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_3, [((not J.has_key(J.gi((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial")), 1.0), "hs")) if J.t((not J.has_key(J.gi((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial")), 0.0), "hs"))) else (not J.has_key(J.gi((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial")), 0.0), "hs")))])
				J.fcall(eq_3, [J.g(J.gi((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial")), 2.0), "hs"), 3.0])
				J.fcall(eq_3, [J.g(J.gi((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial")), 3.0), "hs"), L_GamePhasesTown.HEAD_TOP])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.fcall(names, [L_GamePhasesTown.MEM_MAX])
				else: J.sk(L_GameData.S, "memorial", J.fcall(names, [L_GamePhasesTown.MEM_MAX]))
				J.sk(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (J.n(L_GamePhasesTown.MEM_MAX) - 1.0)), "hs", 2.0)
				L_GamePhasesTown.memorialize(J.fcall(mkMinion_2, [{"nick": "Newest"}]))
				J.fcall(eq_3, [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), L_GamePhasesTown.MEM_MAX])
				var _f88 = func(e_4 = null):
					return J.eq((e_4.get("hs") if e_4 is Dictionary else J.g(e_4, "hs")), 2.0)
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f88), "the headstone name stays"])
			var _f89 = func():
				J.fcall(setLvl_3, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = []
				else: J.sk(L_GameData.S, "memorial", [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var x_4 = J.fcall(mkMinion_2, [{"nick": "Freed"}])
				L_GameRuns.release((x_4.get("uid") if x_4 is Dictionary else J.g(x_4, "uid")))
				J.fcall(eq_3, [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), 0.0])
				J.fcall(ok_3, [(not J.t(L_GamePhasesTown.carveHead(0.0))), "nothing to carve"])
				var _f90 = func(s_7 = null):
					return J.fcall(ok_3, [(not J.eq(L_UiView.trText(s_7), s_7)), (("no Turkish for \"" + J.s(s_7)) + "\"")])
				var T_ = _f90
				J.mc_forEach(["Headstone, tier 3", "Carve a headstone · 3000 gold", "Raise headstone · 4500 gold", "Headstones: 4 tiers carved. Your minions have +1.8% max HP for good, at most +6%.", "In town you may carve a headstone over any name here and raise it with gold, tier by tier. Each tier gives your minions a little more max HP for good, at most +6% in all.", "A headstone for N1, tier 2. Your minions have +1.0% max HP for good."], T_)
			return J.fcall(J.get_global("steps"), [["old Memorial entries load without them, bad values are repaired, a headstone keeps its name in a full Memorial", _f87], ["a released minion is not in the Memorial, so it has no headstone; every new line has Turkish", _f89]])
		J.fcall(test_3, ["Headstones: old Memorial entries load without them, bad values are repaired, a headstone keeps its name in a full Memorial (and 1 more)", _f86])
	J.fcall(_f77, [])
	var _f91 = func():
		var _d92 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d92.get("test") if _d92 is Dictionary else J.g(_d92, "test"))
		var ok_4 = (_d92.get("ok") if _d92 is Dictionary else J.g(_d92, "ok"))
		var eq_4 = (_d92.get("eq") if _d92 is Dictionary else J.g(_d92, "eq"))
		var fresh_1 = (_d92.get("fresh") if _d92 is Dictionary else J.g(_d92, "fresh"))
		var mkMinion_3 = (_d92.get("mkMinion") if _d92 is Dictionary else J.g(_d92, "mkMinion"))
		var foe_3 = (_d92.get("foe") if _d92 is Dictionary else J.g(_d92, "foe"))
		var arena_3 = (_d92.get("arena") if _d92 is Dictionary else J.g(_d92, "arena"))
		var fix_3 = (_d92.get("fix") if _d92 is Dictionary else J.g(_d92, "fix"))
		var renderAll_4 = (_d92.get("renderAll") if _d92 is Dictionary else J.g(_d92, "renderAll"))
		var _f93 = func():
			var _f94 = func(n_9 = null):
				return (not J.t(L_GameSpirit.spiritBoss(n_9)))
			return J.mc_find(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f94)
		var kitKind = _f93
		var _f95 = func():
			var _f96 = func():
				J.fcall(fresh_1, [30.0])
				L_GameSpirit.SPIRIT_ON = true
				var n_10 = J.fcall(kitKind, [])
				var k = L_GameSpirit.spiritKey(n_10, 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {}
				else: J.sk(L_GameData.S, "spirits", {})
				var a_3 = J.fcall(mkMinion_3, [{"name": n_10, "kind": n_10, "stage": 2.0, "lvl": 20.0}])
				var e_5 = L_GamePhasesTown.memorialize(a_3)
				J.fcall(eq_4, [(e_5.get("sp") if e_5 is Dictionary else J.g(e_5, "sp")), 1.0])
				J.fcall(eq_4, [L_GameSpirit.spiritHave(k), 1.0])
				J.fcall(eq_4, [L_GamePlayer.T_("dmAncSp"), 1.0])
				var b_4 = J.fcall(mkMinion_3, [{"name": n_10, "kind": n_10, "stage": 1.0, "lvl": 20.0}])
				var e2 = L_GamePhasesTown.memorialize(b_4)
				J.fcall(ok_4, [(not J.t((e2.get("sp") if e2 is Dictionary else J.g(e2, "sp"))))])
				J.fcall(eq_4, [L_GameSpirit.spiritHave(k), 1.0])
				L_GameDead.DEAD_ON = false
				var _xs97 = J.exc_save()
				var c_1 = J.fcall(mkMinion_3, [{"name": n_10, "kind": n_10, "stage": 3.0}])
				pass
				if J.exc == null:
					J.fcall(ok_4, [(not J.t(J.g(L_GamePhasesTown.memorialize(c_1), "sp")))])
					pass
				L_GameDead.DEAD_ON = true
				J.exc_restore(_xs97)
			var _f98 = func():
				J.fcall(fresh_1, [30.0])
				L_GameSpirit.SPIRIT_ON = true
				var n_11 = J.fcall(kitKind, [])
				if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {}
				else: J.sk(L_GameData.S, "spirits", {})
				var a_4 = J.fcall(mkMinion_3, [{"name": n_11, "kind": n_11, "stage": 2.0, "lvl": 20.0, "nick": "Elda"}])
				L_GamePhasesTown.memorialize(a_4)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var _f99 = func(x_5 = null):
					return J.eq((x_5.get("nick") if x_5 is Dictionary else J.g(x_5, "nick")), "Elda")
				var i_3 = J.mc_findIndex((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f99)
				var e_6 = J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), i_3)
				if (not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")):
					L_GamePhyl.PHYL_ON = true
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
					pass
				var _t100 = J.fcall(renderAll_4, ["memorial"])
				var _t101 = J.mc_test(_RE28, (_t100 if (_t100 is Array or _t100 is Dictionary or (_t100 and _t100 == _t100)) else ""))
				J.fcall(ok_4, [(_t101 if (_t101 is Array or _t101 is Dictionary or (_t101 and _t101 == _t101)) else true)])
				var hs = J.bor((e_6.get("hs") if e_6 is Dictionary else J.g(e_6, "hs")), 0.0)
				J.fcall(ok_4, [(not J.t(L_GameDead.dmRestWhy(e_6)))])
				J.fcall(ok_4, [L_GameDead.dmRest(i_3)])
				J.fcall(eq_4, [(e_6.get("hs") if e_6 is Dictionary else J.g(e_6, "hs")), J.add(hs, 1.0)])
				J.fcall(eq_4, [(e_6.get("lr") if e_6 is Dictionary else J.g(e_6, "lr")), 1.0])
				J.fcall(eq_4, [L_GameSpirit.spiritHave(L_GameSpirit.spiritKey(n_11, 0.0)), 0.0])
				if (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON)):
					var _f102 = func(x_6 = null):
						return ((x_6.get("dbl") if x_6 is Dictionary else J.g(x_6, "dbl")) if J.t(J.eq((x_6.get("n") if x_6 is Dictionary else J.g(x_6, "n")), "Elda")) else J.eq((x_6.get("n") if x_6 is Dictionary else J.g(x_6, "n")), "Elda"))
					J.fcall(ok_4, [J.mc_some(L_GameLines.lineOf(n_11), _f102), "a double ancestor"])
					pass
				if (not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")):
					J.fcall(ok_4, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 10.0)])
					pass
				J.fcall(eq_4, [L_GameDead.dmRestWhy(e_6), "Already laid to rest."])
				J.fcall(ok_4, [(not J.t(L_GameDead.dmRest(i_3)))])
				var b_5 = J.fcall(mkMinion_3, [{"name": n_11, "kind": n_11, "stage": 2.0, "nick": "Bo"}])
				L_GamePhasesTown.memorialize(b_5)
				var _f103 = func(x_7 = null):
					return J.eq((x_7.get("nick") if x_7 is Dictionary else J.g(x_7, "nick")), "Bo")
				var j = J.mc_findIndex((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f103)
				if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {}
				else: J.sk(L_GameData.S, "spirits", {})
				J.fcall(ok_4, [J.mc_test(_RE29, L_GameDead.dmRestWhy(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), j)))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(eq_4, [L_GameDead.dmRestBtn(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), j), j), ""])
			return J.fcall(J.get_global("steps"), [["an Elder's fall leaves a spirit of its kind; a younger one, a construct or a thrall doesn't", _f96], ["laying an ancestor to rest spends its spirit for a headstone tier, a double ancestor and less corruption, once", _f98]])
		J.fcall(test_4, ["Dead remember: an Elder's fall leaves a spirit of its kind; a younger one, a construct or a thrall doesn't (and 1 more)", _f95])
		var _f104 = func():
			var _f105 = func():
				J.fcall(fresh_1, [5.0])
				var e_7 = J.fcall(foe_3, [{"atk": 9999.0, "name": "Tunnel Rat"}])
				var r_2 = J.fcall(arena_3, [[e_7]])
				if r_2 is Dictionary: r_2["tj"] = []
				else: J.sk(r_2, "tj", [])
				if r_2 is Dictionary: r_2["tjh"] = {}
				else: J.sk(r_2, "tjh", {})
				var i_4 = 0.0
				var _first106 = true
				while true:
					if not _first106:
						i_4 = J.n(i_4) + 1.0
						pass
					_first106 = false
					if not (J.lt(i_4, 60.0)):
						break
					J.mc_push((r_2.get("tj") if r_2 is Dictionary else J.g(r_2, "tj")), [1.0, ("line " + J.s(i_4)), ""])
					pass
				J.fcall(fix_3, [0.5])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				var k0 = J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), 0.0)
				L_GameRuns.act("strike")
				J.fcall(eq_4, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(ok_4, [J.ge((J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), 0.0) - J.n(k0)), L_GameDead.DM_STUDY), "study"])
				J.fcall(eq_4, [J.length_(J.g(J.gi((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), 0.0), "turns")), L_GameDead.DM_TJ])
				J.fcall(ok_4, [J.gt(J.g(J.gi((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), 0.0), "cut"), 0.0)])
				J.fcall(fresh_1, [30.0])
				L_GameResearch.RESEARCH_ON = true
				var rp = J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0)
				var run = {"felled": {"n": "Boss", "mv": "cleave"}, "enemies": [{"name": "Boss", "base": "Boss", "boss": true}]}
				L_GameDead.dmFall(run, null)
				J.fcall(eq_4, [(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0) - J.n(rp)), L_GameDead.DM_RP])
				L_GameDead.dmFall(run, null)
				J.fcall(eq_4, [(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0) - J.n(rp)), L_GameDead.DM_RP, "once per move"])
			var _f107 = func():
				J.fcall(fresh_1, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "New", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 3.0}, {"nick": "Old", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}]
				else: J.sk(L_GameData.S, "memorial", [{"nick": "New", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 3.0}, {"nick": "Old", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 9.0)
				L_GameDead.dmFall({}, null)
				J.fcall(ok_4, [(not J.t(J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 1.0), "hs")))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 10.0)
				L_GameDead.dmFall({}, null)
				J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 1.0), "hs"), 1.0])
				L_GameDead.dmFall({}, null)
				J.fcall(ok_4, [(not J.t(J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "hs"))), "once"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 25.0)
				L_GameDead.dmFall({}, null)
				J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "hs"), 1.0])
				J.fcall(eq_4, [L_GamePlayer.T_("dmMile"), 2.0])
			return J.fcall(J.get_global("steps"), [["a fall teaches the bestiary and research (once per boss move), and the journal keeps its last 40 lines", _f105], ["10, 25 and 50 falls carve a tier on the oldest bare headstone, once each", _f107]])
		J.fcall(test_4, ["Dead remember: a fall teaches the bestiary and research (once per boss move), and the journal keeps its last 40 lines (and 1 more)", _f104])
		var _f108 = func():
			J.fcall(fresh_1, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 2.0, "tr": [], "role": "striker", "day": 1.0, "hs": 2.0, "sp": 1.0, "lr": 1.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 2.0, "tr": [], "role": "striker", "day": 1.0, "hs": 2.0, "sp": 1.0, "lr": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["deaths"] = [{"day": 1.0, "g": 0.0, "room": 1.0, "by": "Tunnel Rat", "b": "hit"}]
			else: J.sk(L_GameData.S, "deaths", [{"day": 1.0, "g": 0.0, "room": 1.0, "by": "Tunnel Rat", "b": "hit"}])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 7.0}
			else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 7.0})
			var L_ = L_GameDead.dmKinds()
			J.fcall(eq_4, [(float(L_.size()) if L_ is Array else J.length_(L_)), 1.0])
			J.fcall(eq_4, [J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "hs"), 2.0])
			J.fcall(eq_4, [J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "falls"), 1.0])
			J.fcall(eq_4, [J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "kills"), 7.0])
			var h_6 = L_GameDead.dmLedgerHTML()
			var _t109 = J.mc_test(_RE30, h_6)
			var _t110 = (J.mc_test(_RE31, h_6) if (_t109 is Array or _t109 is Dictionary or (_t109 and _t109 == _t109)) else _t109)
			J.fcall(ok_4, [(J.mc_test(_RE32, h_6) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110)])
			if L_GameData.S is Dictionary: L_GameData.S["dm"] = {"bm": ["cleave", 5.0], "cd": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "ms": 10.0, "junk": 1.0}
			else: J.sk(L_GameData.S, "dm", {"bm": ["cleave", 5.0], "cd": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "ms": 10.0, "junk": 1.0})
			var o = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.mc_join(J.g((o.get("dm") if o is Dictionary else J.g(o, "dm")), "bm")), "cleave"])
			J.fcall(eq_4, [J.g((o.get("dm") if o is Dictionary else J.g(o, "dm")), "ms"), 10.0])
			J.fcall(ok_4, [(not J.has_key((o.get("dm") if o is Dictionary else J.g(o, "dm")), "junk"))])
			J.fcall(eq_4, [J.g(J.gi((o.get("memorial") if o is Dictionary else J.g(o, "memorial")), 0.0), "sp"), 1.0])
			J.fcall(eq_4, [J.g(J.gi((o.get("memorial") if o is Dictionary else J.g(o, "memorial")), 0.0), "lr"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["dm"] = 7.0
			else: J.sk(L_GameData.S, "dm", 7.0)
			J.fcall(ok_4, [(not J.has_key(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "dm"))])
		J.fcall(test_4, ["Dead remember: the Ledger of the Dead lists every kind with a memory in one row; the save keeps S.dm and the spirit marks", _f108])
	J.fcall(_f91, [])

static var _RE0 = J.re("drowned chapel", "")
static var _RE1 = J.re("Rat King", "")
static var _RE2 = J.re("Kneel", "")
static var _RE3 = J.re("vats", "")
static var _RE4 = J.re("Act I &middot; The name &middot; 2\\/\\d+", "")
static var _RE5 = J.re("The Rat King", "")
static var _RE6 = J.re("Story page", "")
static var _RE7 = J.re("first to answer", "")
static var _RE8 = J.re("Ink under the nails", "")
static var _RE9 = J.re("torn page of the Ledger \\(1\\/23\\)", "")
static var _RE10 = J.re("Act I", "")
static var _RE11 = J.re("Act II", "")
static var _RE12 = J.re("Act III", "")
static var _RE13 = J.re("Every page is home", "")
static var _RE14 = J.re("h-mem", "")
static var _RE15 = J.re("No name has been lost yet\\.", "")
static var _RE16 = J.re("data-k=\"mem\"[^>]*>Memorial<", "")
static var _RE17 = J.re("mem-row\"><span class=\"ico r0", "")
static var _RE18 = J.re("the Greater Tunnel Rat", "")
static var _RE19 = J.re("Shattered in the ", "")
static var _RE20 = J.re("Day \\d+", "")
static var _RE21 = J.re("Thick", "")
static var _RE22 = J.re("Memorial is written|Shattered|Memorial", "")
static var _RE23 = J.re("written into the Memorial on the Ledger", "")
static var _RE24 = J.re("Honoured today: <b>High<\\/b>", "")
static var _RE25 = J.re("data-a=\"honour\"", "")
static var _RE26 = J.re("Remembered: \\+5% minion max HP until dawn", "")
static var _RE27 = J.re("data-a=\"head\"[^>]*disabled", "")
static var _RE28 = J.re("data-a=\"dmrest\"", "")
static var _RE29 = J.re("no longer", "")
static var _RE30 = J.re("Tunnel Rat", "")
static var _RE31 = J.re("Your falls to it 1", "")
static var _RE32 = J.re("Studied 7\\/25", "")
