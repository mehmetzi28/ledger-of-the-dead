# Translated from src/groups/codex-history-bestiary.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_CodexHistoryBestiary
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0}])]])
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				L_GameRuns.returnTown()
				var h = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
				J.fcall(eq, [(h.get("res") if h is Dictionary else J.g(h, "res")), "left"])
				J.fcall(eq, [(h.get("rooms") if h is Dictionary else J.g(h, "rooms")), 1.0])
				J.fcall(eq, [(h.get("kills") if h is Dictionary else J.g(h, "kills")), 1.0])
				J.fcall(ok, [(J.gt(J.g(h, "gold"), 0.0) if J.t(J.gt((h.get("xp") if h is Dictionary else J.g(h, "xp")), 0.0)) else J.gt((h.get("xp") if h is Dictionary else J.g(h, "xp")), 0.0))])
				J.fcall(eq, [(h.get("g") if h is Dictionary else J.g(h, "g")), 0.0])
				J.fcall(arena, [[J.fcall(foe, [])]])
				L_GameRuns.flee()
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0)), "res"), "fled"])
				J.fcall(arena, [[J.fcall(foe, [{"atk": 1000000.0}])]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				L_GameRuns.act("strike")
				L_GameRuns.returnTown()
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0)), "res"), "fell"])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "strength", 400.0)
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution", 300.0)
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				var n = 0.0
				while true:
					var _t6 = J.n(n)
					n = _t6 + 1.0
					if not (((_t6 < 300.0) and not (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))))):
						break
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
						L_GameRuns.act("strike")
						pass
					else:
						L_GameRuns.descend()
						pass
					pass
				L_GameRuns.returnTown()
				h = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
				J.fcall(eq, [(h.get("res") if h is Dictionary else J.g(h, "res")), "cleared"])
				J.fcall(eq, [(h.get("rooms") if h is Dictionary else J.g(h, "rooms")), 4.0])
				var L_ = (L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life"))
				J.fcall(eq, [(L_.get("runs") if L_ is Dictionary else J.g(L_, "runs")), 4.0])
				J.fcall(eq, [(L_.get("clears") if L_ is Dictionary else J.g(L_, "clears")), 1.0])
				J.fcall(eq, [(L_.get("deaths") if L_ is Dictionary else J.g(L_, "deaths")), 1.0])
				J.fcall(eq, [(L_.get("fled") if L_ is Dictionary else J.g(L_, "fled")), 1.0])
				J.fcall(eq, [(L_.get("rooms") if L_ is Dictionary else J.g(L_, "rooms")), 5.0])
				J.fcall(ok, [J.ge((L_.get("kills") if L_ is Dictionary else J.g(L_, "kills")), 5.0)])
				var _f7 = func(a = null, x = null):
					return J.add(a, J.g(x, "gold"))
				J.fcall(eq, [J.g(L_, "gold"), J.mc_reduce((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), _f7, 0.0)])
			var _f8 = func():
				J.fcall(setLvl, [30.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 20.0)
				L_GameRuns.startTower(11.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				L_GameRuns.descend()
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				L_GameRuns.returnTown()
				var h_1 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), 0.0)
				J.fcall(eq, [(h_1.get("g") if h_1 is Dictionary else J.g(h_1, "g")), (-1.0)])
				J.fcall(eq, [(h_1.get("f0") if h_1 is Dictionary else J.g(h_1, "f0")), 11.0])
				J.fcall(eq, [(h_1.get("f1") if h_1 is Dictionary else J.g(h_1, "f1")), 12.0])
				J.fcall(eq, [(h_1.get("rooms") if h_1 is Dictionary else J.g(h_1, "rooms")), 2.0])
				var i = 0.0
				var _first9 = true
				while true:
					if not _first9:
						i = J.n(i) + 1.0
						pass
					_first9 = false
					if not (J.lt(i, 30.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
					else: J.sk(L_GameData.S, "watches", 3.0)
					L_GameRuns.startRun(0.0)
					L_GameRuns.flee()
					pass
				J.fcall(eq, [J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))), L_GameGateRules.HIST_N])
				J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "runs"), 31.0])
			var _f10 = func():
				L_GameRuns.startRun(0.0)
				var snap = L_GamePlayer.snapshot()
				J.fcall(eq, [J.length_((snap.get("hist") if snap is Dictionary else J.g(snap, "hist"))), 1.0])
				J.fcall(eq, [J.g((snap.get("life") if snap is Dictionary else J.g(snap, "life")), "runs"), 1.0])
				J.fcall(eq, [J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))), 0.0, "live game untouched"])
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq, [J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))), 1.0])
				J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "runs"), 1.0])
			var _f11 = func():
				J.sk((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "runs", 50.0)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
				J.fcall(ok, [L_GamePlayer.startNGP()])
				J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "runs"), 50.0])
				J.fcall(eq, [J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))), 0.0])
				var g = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 2.0}, "hist": [{"d": 1.0, "g": 0.0, "res": "left"}, null, "x", {"d": "a"}], "life": {"runs": "x", "kills": 5.0, "bogus": 9.0}})
				J.fcall(eq, [J.length_((g.get("hist") if g is Dictionary else J.g(g, "hist"))), 1.0])
				J.fcall(eq, [J.g((g.get("life") if g is Dictionary else J.g(g, "life")), "runs"), 0.0])
				J.fcall(eq, [J.g((g.get("life") if g is Dictionary else J.g(g, "life")), "kills"), 5.0])
				J.fcall(eq, [J.g((g.get("life") if g is Dictionary else J.g(g, "life")), "bogus"), null])
			return J.fcall(J.get_global("steps"), [["every way out of a run is recorded with its numbers", _f4], ["Tower runs record their floors; only the last 20 runs are kept", _f8], ["closing the tab mid-run records it in the save, not twice", _f10], ["lifetime totals survive New Game+, damaged history is cleaned", _f11]])
		J.fcall(test, ["History: every way out of a run is recorded with its numbers; Tower runs record their floors; only the last 20 runs are kept (and 2 more)", _f3])
		var _f12 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			J.fcall(ok, [J.mc_test(_RE0, J.fcall(renderAll, ["empty history"]))])
			J.fcall(richState, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			var h_2 = J.fcall(renderAll, ["full history"])
			var _t13 = J.mc_test(_RE1, h_2)
			J.fcall(ok, [(J.mc_test(_RE2, h_2) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13)])
		J.fcall(test, ["History: the History tab renders", _f12])
		var _f14 = func():
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "strength", 400.0)
			J.sk((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "constitution", 300.0)
			if P__1 is Dictionary: P__1["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__1, "hp", L_GamePlayer.pMax())
			J.fcall(mkMinion, [{"nick": "Gnaw", "lvl": 7.0, "hf": 40.0}])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			var n_1 = 0.0
			while true:
				var _t16 = J.n(n_1)
				n_1 = _t16 + 1.0
				if not (((_t16 < 300.0) and not (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))))):
					break
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					L_GameRuns.act("strike")
					pass
				else:
					L_GameRuns.descend()
					pass
				pass
			var tt = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt")
			L_GameRuns.returnTown()
			var h_3 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
			J.fcall(eq, [(h_3.get("res") if h_3 is Dictionary else J.g(h_3, "res")), "cleared"])
			J.fcall(eq, [(h_3.get("tt") if h_3 is Dictionary else J.g(h_3, "tt")), tt])
			J.fcall(ok, [J.gt((h_3.get("tt") if h_3 is Dictionary else J.g(h_3, "tt")), 0.0)])
			J.fcall(ok, [J.mc_includes(J.gi((h_3.get("bo") if h_3 is Dictionary else J.g(h_3, "bo")), 0.0), J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0)), J.gi((h_3.get("bo") if h_3 is Dictionary else J.g(h_3, "bo")), 0.0)])
			J.fcall(eq, [J.gi((h_3.get("bo") if h_3 is Dictionary else J.g(h_3, "bo")), 1.0), 1.0, "the boss fell"])
			J.fcall(eq, [J.gi((h_3.get("mvp") if h_3 is Dictionary else J.g(h_3, "mvp")), 0.0), "Gnaw"])
			J.fcall(eq, [(h_3.get("lv") if h_3 is Dictionary else J.g(h_3, "lv")), (P__1.get("lvl") if P__1 is Dictionary else J.g(P__1, "lvl"))])
			var _t17 = (J.gt((h_3.get("mh") if h_3 is Dictionary else J.g(h_3, "mh")), 0.0) if J.t(J.gt((h_3.get("dd") if h_3 is Dictionary else J.g(h_3, "dd")), 0.0)) else J.gt((h_3.get("dd") if h_3 is Dictionary else J.g(h_3, "dd")), 0.0))
			J.fcall(ok, [(J.le((h_3.get("mh") if h_3 is Dictionary else J.g(h_3, "mh")), (h_3.get("dd") if h_3 is Dictionary else J.g(h_3, "dd"))) if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else _t17)])
			J.fcall(eq, [(h_3.get("om") if h_3 is Dictionary else J.g(h_3, "om")), "paletide"])
			var L__1 = (L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life"))
			J.fcall(eq, [(L__1.get("wn") if L__1 is Dictionary else J.g(L__1, "wn")), 1.0])
			J.fcall(eq, [(L__1.get("wt") if L__1 is Dictionary else J.g(L__1, "wt")), 1.0])
			J.fcall(eq, [(L__1.get("stk") if L__1 is Dictionary else J.g(L__1, "stk")), 1.0])
			J.fcall(eq, [(L__1.get("cn") if L__1 is Dictionary else J.g(L__1, "cn")), 1.0])
			J.fcall(eq, [(L__1.get("ct") if L__1 is Dictionary else J.g(L__1, "ct")), tt])
			J.fcall(arena, [[J.fcall(foe, [])]])
			L_GameRuns.flee()
			J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "stk"), 0.0, "a flight breaks the streak"])
			J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "wt"), 2.0])
			J.mc_push((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), {"d": 1.0, "g": 1.0, "f0": 0.0, "f1": 0.0, "rooms": 2.0, "kills": 3.0, "xp": 5.0, "gold": 6.0, "items": 0.0, "raised": 0.0, "mod": "drought", "res": "left"})
			J.sk((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "souls", 4.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			var html = J.fcall(renderAll, ["history details"])
			var _t18 = J.mc_includes(html, "Lifetime analytics")
			var _t19 = (J.mc_includes(html, "Win rate") if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else _t18)
			var _t20 = (J.mc_includes(html, "Souls harvested") if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19)
			J.fcall(ok, [(J.mc_includes(html, "h-det") if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else _t20)])
			var _t21 = J.mc_includes(html, "Favorite gate")
			J.fcall(ok, [(J.mc_includes(html, J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name")) if (_t21 is Array or _t21 is Dictionary or (_t21 and _t21 == _t21)) else _t21)])
			J.fcall(eq, [(not J.eq(L_UiView.trText("Lifetime analytics"), "Lifetime analytics")), true])
			var g_1 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 2.0}, "hist": [{"d": 1.0, "g": 0.0, "res": "left", "bo": "x", "mvp": [3.0], "om": 5.0, "tt": (-1.0), "dd": "a"}, {"d": 2.0, "g": 0.0, "res": "cleared", "bo": ["Rat King", 1.0], "tt": 9.0}]})
			J.fcall(eq, [J.length_((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist"))), 2.0])
			var _t22 = ((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "mvp")) if J.t((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "bo"))) else (not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "bo")))
			var _t23 = ((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "tt")) if J.t(((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "om")) if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else _t22)) else ((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "om")) if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else _t22))
			J.fcall(ok, [((not J.has_key(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 0.0), "dd")) if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23), "damaged details dropped"])
			J.fcall(eq, [J.g(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 1.0), "tt"), 9.0])
			J.fcall(eq, [J.gi(J.g(J.gi((g_1.get("hist") if g_1 is Dictionary else J.g(g_1, "hist")), 1.0), "bo"), 0.0), "Rat King"])
			var old = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 2.0}, "life": {"runs": 5.0, "clears": 2.0}})
			J.fcall(eq, [J.g((old.get("life") if old is Dictionary else J.g(old, "life")), "wn"), 0.0])
			J.fcall(eq, [J.g((old.get("life") if old is Dictionary else J.g(old, "life")), "souls"), 0.0])
		J.fcall(test, ["History: a run keeps its turns, boss, best minion, level, damage, omen and curse; old runs render without them", _f14])
		J.fcall(test, ["History: a run saved without some numbers shows them as 0 on the native card, never a broken number", func():
			var was := L_Screens.native
			L_Screens.native = true
			L_Screens.reset()
			L_Screens.runs_place([{"d": 3.0, "g": 0.0, "res": "left"}], ["The Rat Warren"], {"left": "Left"})
			var d: Dictionary = L_Screens._lists.get("runs", {})
			L_Screens.native = was
			L_Screens.reset()
			J.fcall(eq, [J.length_(d.get("runs", [])), 1.0])
			for p in d.runs[0].n:
				J.fcall(ok, [typeof(p[1]) == TYPE_FLOAT and not is_nan(p[1]), str(p[0])])])
		var _f24 = func():
			J.fcall(setLvl, [20.0])
			var b = J.fcall(foe, [{"boss": true, "hp": 1000000.0}])
			J.fcall(arena, [[b]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
			L_GamePhasesTown.gainSoul()
			L_GamePhasesTown.gainSoul()
			L_GameRuns.flee()
			var h_4 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
			J.fcall(eq, [J.gi((h_4.get("bo") if h_4 is Dictionary else J.g(h_4, "bo")), 1.0), 0.0, "still standing"])
			J.fcall(eq, [J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "souls"), 2.0])
		J.fcall(test, ["History: souls harvested and a boss left standing are written down", _f24])
	J.fcall(_f1, [])
	var _f25 = func():
		var _d26 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d26.get("test") if _d26 is Dictionary else J.g(_d26, "test"))
		var ok_1 = (_d26.get("ok") if _d26 is Dictionary else J.g(_d26, "ok"))
		var eq_1 = (_d26.get("eq") if _d26 is Dictionary else J.g(_d26, "eq"))
		var near_1 = (_d26.get("near") if _d26 is Dictionary else J.g(_d26, "near"))
		var finite_1 = (_d26.get("finite") if _d26 is Dictionary else J.g(_d26, "finite"))
		var fmt_1 = (_d26.get("fmt") if _d26 is Dictionary else J.g(_d26, "fmt"))
		var BAD_TEXT_1 = (_d26.get("BAD_TEXT") if _d26 is Dictionary else J.g(_d26, "BAD_TEXT"))
		var cleanHTML_1 = (_d26.get("cleanHTML") if _d26 is Dictionary else J.g(_d26, "cleanHTML"))
		var mulberry32_1 = (_d26.get("mulberry32") if _d26 is Dictionary else J.g(_d26, "mulberry32"))
		var seed__1 = (_d26.get("seed") if _d26 is Dictionary else J.g(_d26, "seed"))
		var fix_1 = (_d26.get("fix") if _d26 is Dictionary else J.g(_d26, "fix"))
		var seq_1 = (_d26.get("seq") if _d26 is Dictionary else J.g(_d26, "seq"))
		var H_1 = (_d26.get("H") if _d26 is Dictionary else J.g(_d26, "H"))
		var fresh_1 = (_d26.get("fresh") if _d26 is Dictionary else J.g(_d26, "fresh"))
		var setLvl_1 = (_d26.get("setLvl") if _d26 is Dictionary else J.g(_d26, "setLvl"))
		var foe_1 = (_d26.get("foe") if _d26 is Dictionary else J.g(_d26, "foe"))
		var arena_1 = (_d26.get("arena") if _d26 is Dictionary else J.g(_d26, "arena"))
		var mkMinion_1 = (_d26.get("mkMinion") if _d26 is Dictionary else J.g(_d26, "mkMinion"))
		var corpse_1 = (_d26.get("corpse") if _d26 is Dictionary else J.g(_d26, "corpse"))
		var raiseScene_1 = (_d26.get("raiseScene") if _d26 is Dictionary else J.g(_d26, "raiseScene"))
		var wear_1 = (_d26.get("wear") if _d26 is Dictionary else J.g(_d26, "wear"))
		var give_1 = (_d26.get("give") if _d26 is Dictionary else J.g(_d26, "give"))
		var canon_1 = (_d26.get("canon") if _d26 is Dictionary else J.g(_d26, "canon"))
		var firstDiff_1 = (_d26.get("firstDiff") if _d26 is Dictionary else J.g(_d26, "firstDiff"))
		var renderAll_1 = (_d26.get("renderAll") if _d26 is Dictionary else J.g(_d26, "renderAll"))
		var TABS_1 = (_d26.get("TABS") if _d26 is Dictionary else J.g(_d26, "TABS"))
		var richState_1 = (_d26.get("richState") if _d26 is Dictionary else J.g(_d26, "richState"))
		var invariants_1 = (_d26.get("invariants") if _d26 is Dictionary else J.g(_d26, "invariants"))
		var NODE_1 = (_d26.get("NODE") if _d26 is Dictionary else J.g(_d26, "NODE"))
		var bossFight_1 = (_d26.get("bossFight") if _d26 is Dictionary else J.g(_d26, "bossFight"))
		var earn_1 = (_d26.get("earn") if _d26 is Dictionary else J.g(_d26, "earn"))
		var eventScene_1 = (_d26.get("eventScene") if _d26 is Dictionary else J.g(_d26, "eventScene"))
		var cursedRun_1 = (_d26.get("cursedRun") if _d26 is Dictionary else J.g(_d26, "cursedRun"))
		var wonRoom_1 = (_d26.get("wonRoom") if _d26 is Dictionary else J.g(_d26, "wonRoom"))
		var master_1 = (_d26.get("master") if _d26 is Dictionary else J.g(_d26, "master"))
		var board_1 = (_d26.get("board") if _d26 is Dictionary else J.g(_d26, "board"))
		var cdx_1 = (_d26.get("cdx") if _d26 is Dictionary else J.g(_d26, "cdx"))
		var _f27 = func():
			var _f28 = func():
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_1, [J.mc_test(_RE3, J.fcall(renderAll_1, ["tabs"]))])
				var _f29 = func(c = null):
					return (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))
				J.fcall(eq_1, [J.g(J.new_obj("Set", [J.mc_map(L_UiCodex.CODEX, _f29)]), "size"), (float(L_UiCodex.CODEX.size()) if L_UiCodex.CODEX is Array else J.length_(L_UiCodex.CODEX))])
				for _it30 in J.iter(L_UiCodex.CODEX):
					var k = (_it30[0] if _it30 is Array and _it30.size() > 0 else J.gi(_it30, 0.0))
					var h_5 = J.fcall(cdx_1, [k])
					J.fcall(ok_1, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"cx\" data-k=\"" + J.s(k)) + "\"[^>]*aria-selected=\"true\"")]), h_5), (J.s(k) + " selected")])
					J.fcall(ok_1, [(J.length_(L_UiCodex.codexSection(k)) > 200.0), (J.s(k) + " has content")])
					pass
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "nope"
				else: J.sk(L_UiIcons.ui, "cx", "nope")
				J.fcall(ok_1, [J.mc_test(_RE4, J.fcall(renderAll_1, ["fallback"]))])
			var _f31 = func():
				var _f32 = func(k_1 = null, names = null):
					var h_6 = J.fcall(cdx_1, [k_1])
					var _f33 = func(n_2 = null):
						return J.fcall(ok_1, [J.mc_includes(h_6, n_2), ((J.s(k_1) + " is missing ") + J.s(n_2))])
					J.mc_forEach(names, _f33)
				var has = _f32
				var _f34 = func(r = null):
					return (r.get("label") if r is Dictionary else J.g(r, "label"))
				J.fcall(has, ["roles", J.mc_map(J.call_static("Object", "values", [L_GameData.ROLES]), _f34)])
				var _f35 = func(t = null):
					return J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")
				J.fcall(has, ["traits", J.mc_map(L_GameSkillsMarket.TRAIT_IDS, _f35)])
				var _f36 = func(a_1 = null):
					return J.g(J.gi(L_GamePhasesTown.AFFIX, a_1), "name")
				J.fcall(has, ["affixes", J.mc_map(L_GamePhasesTown.AFFIX_IDS, _f36)])
				var _f37 = func(a_2 = null):
					return (a_2.get("name") if a_2 is Dictionary else J.g(a_2, "name"))
				J.fcall(has, ["bosses", J.mc_map(J.call_static("Object", "values", [L_GameGateRules.BOSS_ABIL]), _f37)])
				var _f38 = func(d = null):
					return (d.get("name") if d is Dictionary else J.g(d, "name"))
				J.fcall(has, ["status", J.mc_map(J.call_static("Object", "values", [L_GameGateRules.DOTS]), _f38)])
				var _f39 = func(x_1 = null):
					return (x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name"))
				var _f40 = func(m = null):
					return J.gi((m.get("a") if m is Dictionary else J.g(m, "a")), 0.0)
				J.fcall(has, ["skills", J.mc_concat(J.mc_map(L_GameSkillsMarket.SKILLS, _f39), J.mc_map(J.call_static("Object", "values", [L_GameFaithStory.SKILL_MODS]), _f40))])
				var _f41 = func(c_1 = null):
					return (c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name"))
				J.fcall(has, ["orders", J.mc_map(J.call_static("Object", "values", [L_GameFaithStory.CMDS]), _f41)])
				var _f42 = func(f = null):
					return J.gi(J.mc_split(f, ":"), 0.0)
				J.fcall(has, ["uniques", J.mc_map(J.call_static("Object", "values", [L_GameData.FLAGS]), _f42)])
				J.fcall(has, ["sets", L_GameGateRules.SET_NAMES])
				J.fcall(has, ["gear", L_GameData.TIERS])
				var _f43 = func(p = null):
					return (p.get("name") if p is Dictionary else J.g(p, "name"))
				J.fcall(has, ["supplies", J.mc_map(J.call_static("Object", "values", [L_GameSkillsMarket.POTIONS]), _f43)])
				var _f44 = func(d_1 = null):
					return (d_1.get("name") if d_1 is Dictionary else J.g(d_1, "name"))
				var _f45 = func(e = null):
					return ((not J.t((e.get("rift") if e is Dictionary else J.g(e, "rift")))) if J.t((not J.t((e.get("chain") if e is Dictionary else J.g(e, "chain"))))) else (not J.t((e.get("chain") if e is Dictionary else J.g(e, "chain")))))
				var _f46 = func(e_1 = null):
					return (e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name"))
				J.fcall(has, ["rooms", J.mc_concat(J.mc_map(J.call_static("Object", "values", [L_GameGateRules.DOORS]), _f44), J.mc_map(J.mc_filter(J.call_static("Object", "values", [L_GameGateRules.EVENTS]), _f45), _f46))])
				var _f47 = func(id = null):
					return J.g(J.gi(L_GameGateRules.EVENTS, id), "name")
				var _f48 = func(p_1 = null):
					return J.g(J.gi(L_GameRift.RB_POW, p_1), "name")
				J.fcall(has, ["rift", J.mc_concat(J.mc_map(L_GameRift.RIFT_EV_IDS, _f47), J.mc_map(L_GameRift.RB_IDS, _f48))])
				var _f49 = func(id_1 = null):
					return J.g(J.gi(L_GameGateRules.EVENTS, id_1), "name")
				J.fcall(has, ["chains", J.mc_map(L_GameFaithStory.CHAIN_IDS, _f49)])
				var _f50 = func(m_1 = null):
					return (m_1.get("name") if m_1 is Dictionary else J.g(m_1, "name"))
				J.fcall(has, ["curses", J.mc_map(J.call_static("Object", "values", [L_GameGateRules.MODS]), _f50)])
				var _f51 = func(b_1 = null):
					return (b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name"))
				J.fcall(has, ["town", J.mc_map(J.call_static("Object", "values", [L_GamePhasesTown.BUILD]), _f51)])
				var _f52 = func(b_2 = null):
					return J.mcall(J.gi(L_GamePhasesTown.BOUNTIES, b_2), "t", [J.g(J.gi(L_GamePhasesTown.BOUNTIES, b_2), "n")])
				J.fcall(has, ["bounties", J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.BOUNTIES]), _f52)])
				var _f53 = func(d_2 = null):
					return (d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name"))
				J.fcall(has, ["gates", J.mc_map(L_GameData.DUNGEONS, _f53)])
			return J.fcall(J.get_global("steps"), [["a tab with a page for every part of the game, each rendering cleanly", _f28], ["lists every role, trait, affix, boss move, status, skill, order, power, set, building, door, event, curse and bounty", _f31]])
		J.fcall(test_1, ["Codex: a tab with a page for every part of the game, each rendering cleanly (and 1 more)", _f27])
		var _f54 = func():
			var _f55 = func():
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
				else: J.sk(L_GameData.S, "kills", {})
				var h_7 = J.fcall(cdx_1, ["gates"])
				var _t56 = (not J.mc_includes(h_7, "Tunnel Rat"))
				var _t57 = ((not J.mc_includes(h_7, "The Rat King")) if (_t56 is Array or _t56 is Dictionary or (_t56 and _t56 == _t56)) else _t56)
				J.fcall(ok_1, [(J.mc_test(_RE5, h_7) if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else _t57)])
				J.fcall(ok_1, [(not J.mc_includes(J.fcall(cdx_1, ["tower"]), (L_GameData.TW_BOSS[1] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 1 else J.gi(L_GameData.TW_BOSS, 1.0))))])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 1.0, "The Rat King": 1.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 1.0, "The Rat King": 1.0})
				h_7 = J.fcall(cdx_1, ["gates"])
				var _t58 = J.mc_includes(h_7, "Tunnel Rat (striker)")
				J.fcall(ok_1, [(J.mc_includes(h_7, "The Rat King, Call the Swarm") if (_t58 is Array or _t58 is Dictionary or (_t58 and _t58 == _t58)) else _t58)])
				J.fcall(ok_1, [(not J.mc_includes(h_7, "Grave Beetle"))])
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["bosses"]), "The Rat King")])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 12.0)
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["tower"]), (L_GameData.TW_BOSS[1] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 1 else J.gi(L_GameData.TW_BOSS, 1.0)))])
			var _f59 = func():
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["status"]), (J.s(J.m_round((J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 3.0)) * 100.0))) + "%"))])
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["town"]), (((J.s(J.gi((L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0)), 0.0)) + " gold + ") + J.s(J.gi((L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0)), 1.0))) + " bone dust"))])
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["skills"]), (("Rank 3 (Lv " + J.s(L_GameSkillsMarket.skReq((L_GameSkillsMarket.SKILL.get("reap") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "reap")), 3.0))) + ")"))])
				var keep = L_GameGateRules.EVENT_CHANCE
				J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["rooms"]), (J.s(J.m_round((J.n(keep) * 100.0))) + "% of gate and Rift rooms"))])
			return J.fcall(J.get_global("steps"), [["creatures you have not met stay hidden until you meet them", _f55], ["numbers come from the game tables, so they follow balance changes", _f59]])
		J.fcall(test_1, ["Codex: creatures you have not met stay hidden until you meet them; numbers come from the game tables, so they follow balance changes", _f54])
		var _f60 = func():
			var _f61 = func(k_2 = null):
				return J.mc_replace(J.fcall(cdx_1, [k_2]), J.re("<[^>]+>", "g"), " ")
			var txt = _f61
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt, ["raising"]), (((J.s(L_GameRuns.RAISE_MAX) + "% (") + J.s(L_GameRuns.SALT_CAP)) + "% with salts)")), "raise caps"])
			var c_2 = {"rankI": 0.0, "lvl": 1.0, "boss": false, "elite": false}
			J.fcall(setLvl_1, [80.0])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 200.0)
			J.fcall(eq_1, [L_GameRuns.raiseChance(c_2), L_GameRuns.RAISE_MAX])
			J.fcall(eq_1, [L_GameRuns.saltChance(c_2), L_GameRuns.SALT_CAP, ("salts really stop at " + J.s(L_GameRuns.SALT_CAP))])
			J.fcall(setLvl_1, [25.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePhasesTown.chooseUlt("rise")
			var m_2 = J.fcall(mkMinion_1, [{}])
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
			L_GamePhasesTown.useUlt()
			var f_1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy")
			J.fcall(ok_1, [J.mc_includes(J.g((L_GamePhasesTown.ULTS.get("rise") if L_GamePhasesTown.ULTS is Dictionary else J.g(L_GamePhasesTown.ULTS, "rise")), "desc"), (J.s(f_1) + " turns")), (("Resurrection lasts " + J.s(f_1)) + " turns, as Unholy Frenzy (3) says")])
			J.fcall(ok_1, [J.mc_includes(J.mcall((L_GameSkillsMarket.SKILL.get("frenzy") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "frenzy")), "desc", [1.0]), "3 turns")])
			L_GameRuns.flee()
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt, ["skills"]), (J.s(J.m_round((J.n(L_GamePhasesTown.SIPHON_HEAL) * 100.0))) + "% of what it drains"))])
			J.fcall(ok_1, [J.mc_test(_RE6, J.fcall(txt, ["curses"]))])
			J.fcall(ok_1, [(not J.mc_test(_RE7, J.fcall(txt, ["traits"]))), "a/an"])
			var _t62 = J.mc_includes(J.fcall(txt, ["titles"]), "Max HP (percent)")
			var _t63 = (J.mc_includes(J.fcall(txt, ["titles"]), "Max HP (flat)") if (_t62 is Array or _t62 is Dictionary or (_t62 and _t62 == _t62)) else _t62)
			J.fcall(ok_1, [((not J.mc_includes(J.fcall(txt, ["titles"]), "Healing received")) if (_t63 is Array or _t63 is Dictionary or (_t63 and _t63 == _t63)) else _t63), "only bonuses titles give"])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
			else: J.sk(L_GameData.S, "kills", {})
			J.fcall(ok_1, [(not J.mc_includes(J.fcall(cdx_1, ["bosses"]), "Secret masters")), "secret until met"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.g((L_GameData.SECRET[1] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 1 else J.gi(L_GameData.SECRET, 1.0)), "name"), 1.0)
			J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["bosses"]), J.g((L_GameData.SECRET[1] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 1 else J.gi(L_GameData.SECRET, 1.0)), "name"))])
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt, ["basics"]), (("level " + J.s(J.g((L_GameData.RK[5] if L_GameData.RK is Array and L_GameData.RK.size() > 5 else J.gi(L_GameData.RK, 5.0)), "unlock"))) + "+"))])
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt, ["basics"]), (J.s(L_GameData.KNOW_AT) + " of one kind"))])
		J.fcall(test_1, ["Codex: the numbers it states match what the game does", _f60])
		var _f64 = func():
			var h_8 = J.fcall(cdx_1, ["basics"])
			var _t65 = J.mc_includes(h_8, "3 + 2.2 per point")
			var _t66 = (J.mc_includes(h_8, (((J.s(L_GamePlayer.STR_CRIT) + "% crit chance per point (up to ") + J.s(L_GamePlayer.STR_CRIT_CAP)) + "%)")) if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65)
			var _t67 = (J.mc_includes(h_8, (((("per " + J.s(L_GamePlayer.STR_PEN)) + " points (up to ") + J.s(L_GamePlayer.STR_PEN_CAP)) + "%)")) if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else _t66)
			J.fcall(ok_1, [(J.mc_includes(h_8, (J.s(L_GamePlayer.STR_MINION) + "% minion attack per point")) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67), "Strength"])
			var _t68 = J.mc_includes(h_8, (("24 + " + J.s(L_GamePlayer.CON_HP)) + " per point"))
			var _t69 = (J.mc_includes(h_8, (((J.s(L_GamePlayer.CON_DR) + "% less damage taken per point (up to ") + J.s(L_GamePlayer.CON_DR_CAP)) + "%)")) if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else _t68)
			var _t70 = (J.mc_includes(h_8, (((J.s(L_GamePlayer.CON_HEAL) + "% more healing received per point (up to ") + J.s(L_GamePlayer.CON_HEAL_CAP)) + "%)")) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)
			J.fcall(ok_1, [(J.mc_includes(h_8, (J.s(L_GamePlayer.CON_MINION) + "% minion max HP per point")) if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70), "Constitution"])
			var _t71 = J.mc_includes(h_8, (("Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), " + J.s(L_GamePlayer.INT_SKILL)) + "% skill damage"))
			J.fcall(ok_1, [(J.mc_includes(h_8, (J.s(L_GamePlayer.INT_MINION) + "% minion attack per point")) if (_t71 is Array or _t71 is Dictionary or (_t71 and _t71 == _t71)) else _t71), "Intelligence"])
			var _t72 = J.mc_includes(h_8, (J.s(L_GameRuns.RAISE_WILL) + "% raise chance per point"))
			J.fcall(ok_1, [((not J.mc_includes(h_8, "2.2% raise")) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72), "Will follows RAISE_WILL"])
			for r_1 in J.iter(["Strike damage: 3 + 2.2 per point + your level + gear. Also 0.5% crit chance per point (up to 15%), 1% of foe armor pierced by Strike per 2 points (up to 25%), and 1.3% minion attack per point.", "Max HP: 24 + 5 per point + 4 per level + gear. Also 0.25% less damage taken per point (up to 8%), 1.5% more healing received per point (up to 20%) and 1% minion max HP per point.", "Mana (6 per point), Soul Siphon (2.8 per point), Bone Ward (3 per point), 2% skill damage per point (Bone Spear, Corpse Explosion, Grave Chill and Reap) and 1.2% minion attack per point."]):
				J.fcall(ok_1, [(not J.mc_test(_RE8, L_UiView.trText(r_1))), L_UiView.trText(r_1)])
				pass
		J.fcall(test_1, ["Codex: the stats list every benefit of each point, from the constants", _f64])
		var _f73 = func(k_3 = null):
			var _f74 = func(s = null):
				return J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(s, J.re("&middot;", "g"), "·"), J.re("&#39;", "g"), "'"), J.re("&amp;", "g"), "&"), J.re("&[a-z#0-9]+;", "gi"), " ")
			var _f75 = func(s_1 = null):
				return J.mc_test(_RE9, s_1)
			return J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(L_UiCodex.codexSection(k_3), J.re("<[^>]+>", "g"), "\u0001"), "\u0001"), _f74), _f75)
		var cxNodes = _f73
		var _f76 = func():
			var _f77 = func():
				for st in J.iter(["fresh", "rich"]):
					if (st is String and st == "rich"):
						J.fcall(richState_1, [])
						pass
					else:
						J.fcall(fresh_1, [])
						pass
					for _it78 in J.iter(L_UiCodex.CODEX):
						var k_4 = (_it78[0] if _it78 is Array and _it78.size() > 0 else J.gi(_it78, 0.0))
						var t_1 = J.mc_join(J.fcall(cxNodes, [k_4]), " ")
						J.fcall(ok_1, [(J.length_(J.mc_trim(J.mc_replace(t_1, J.re("\\s+", "g"), " "))) > 80.0), (((J.s(st) + ": ") + J.s(k_4)) + " has text")])
						pass
					pass
				var _f79 = func(k_5 = null):
					var _f80 = func(c_3 = null):
						return J.eq((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)), k_5)
					return J.fcall(ok_1, [J.mc_some(L_UiCodex.CODEX, _f80), (J.s(k_5) + " is a page")])
				J.mc_forEach(["army", "reserve", "fusion", "records"], _f79)
				var _f81 = func(c_4 = null):
					return J.eq((c_4[0] if c_4 is Array and c_4.size() > 0 else J.gi(c_4, 0.0)), "army")
				var _f82 = func(c_5 = null):
					return J.eq((c_5[0] if c_5 is Array and c_5.size() > 0 else J.gi(c_5, 0.0)), "minions")
				J.fcall(ok_1, [J.eq(J.mc_findIndex(L_UiCodex.CODEX, _f81), (J.mc_findIndex(L_UiCodex.CODEX, _f82) + 1.0)), "Army sits with the minion pages"])
			var _f83 = func():
				J.fcall(richState_1, [])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "eclipse"}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "eclipse"})
				var _f84 = func(D_ = null):
					return (D_.get("name") if D_ is Dictionary else J.g(D_, "name"))
				var _f85 = func(B = null):
					return (B.get("name") if B is Dictionary else J.g(B, "name"))
				var _f86 = func(a_3 = null):
					return (a_3.get("name") if a_3 is Dictionary else J.g(a_3, "name"))
				var _f87 = func(f_2 = null):
					return J.gi(J.mc_split(f_2, ":"), 0.0)
				var _f88 = func(U = null):
					return (U.get("name") if U is Dictionary else J.g(U, "name"))
				var _f89 = func(d_3 = null):
					return (d_3.get("name") if d_3 is Dictionary else J.g(d_3, "name"))
				var _f90 = func(k_6 = null):
					var _f91 = func(c_6 = null):
						return (c_6.get("name") if c_6 is Dictionary else J.g(c_6, "name"))
					return J.mc_map(J.call_static("Object", "values", [J.gi(L_GameCollection.COS, k_6)]), _f91)
				var _f92 = func(a_4 = null, b_3 = null):
					return ((float(b_3.size()) if b_3 is Array else J.length_(b_3)) - (float(a_4.size()) if a_4 is Array else J.length_(a_4)))
				var names_1 = J.mc_sort(J.concat_all([J.to_array(J.new_obj("Set", [J.mcall(L_GamePlayer.allNames(), "concat", J.concat_all([[J.mc_map(L_GameData.DUNGEONS, _f84), J.mc_map(L_GameData.SECRET, _f85), J.mc_map(J.call_static("Object", "values", [L_GameGateRules.BOSS_ABIL]), _f86), J.mc_map(J.call_static("Object", "values", [L_GameData.FLAGS]), _f87), L_GameGateRules.SET_NAMES, J.mc_map(L_GameGateRules.USET, _f88), J.mc_map(J.call_static("Object", "values", [L_GameData.ITEM]), _f89), L_GamePhasesTown.SIEGE_NAMES, J.mc_map(L_GameMap.MAP_IDS, J.fv(L_GameMap.nodeName)), L_GameRoads.BEAST_NAMES], J.to_array(J.mc_map(L_GameCollection.COS_KIND_IDS, _f90))]))]))]), _f92)
				var _f93 = func(s_2 = null):
					return J.mc_replace(J.mc_replace(J.mc_replace(s_2, _RE10, ""), _RE11, ""), J.re("\\d+(?:[.,]\\d+)?", "g"), "#")
				var core = _f93
				var _f94 = func(s_3 = null):
					var t_2 = s_3
					for n_3 in J.iter(names_1):
						t_2 = J.mc_join(J.mc_split(t_2, n_3), " ")
						pass
					return (not J.mc_test(_RE9, J.mc_replace(t_2, J.re("\\b(Lv|HP|ATK|XP)\\b", "g"), " ")))
				var bare = _f94
				for _it95 in J.iter(L_UiCodex.CODEX):
					var k_7 = (_it95[0] if _it95 is Array and _it95.size() > 0 else J.gi(_it95, 0.0))
					var label = (_it95[1] if _it95 is Array and _it95.size() > 1 else J.gi(_it95, 1.0))
					var _t96 = (not J.eq(L_UiView.trText(label), label))
					J.fcall(ok_1, [(_t96 if (_t96 is Array or _t96 is Dictionary or (_t96 and _t96 == _t96)) else J.mc_has(L_Tr.TR_DICT, label)), ("tab name " + J.s(label))])
					for s_4 in J.iter(J.fcall(cxNodes, [k_7])):
						var _t97 = (not J.eq(L_UiView.trText(s_4), s_4))
						var _t98 = (_t97 if (_t97 is Array or _t97 is Dictionary or (_t97 and _t97 == _t97)) else J.mc_has(L_Tr.TR_DICT, J.fcall(core, [s_4])))
						J.fcall(ok_1, [(_t98 if (_t98 is Array or _t98 is Dictionary or (_t98 and _t98 == _t98)) else J.fcall(bare, [s_4])), (((J.s(k_7) + ": no Turkish for \"") + J.s(J.mc_slice(J.mc_trim(s_4), 0.0, 90.0))) + "\"")])
						pass
					pass
			return J.fcall(J.get_global("steps"), [["every page renders real text, on a new save and a late one, and the new pages are listed", _f77], ["every line of every page has Turkish (names stay English)", _f83]])
		J.fcall(test_1, ["Codex: every page renders real text, on a new save and a late one, and the new pages are listed; every line of every page has Turkish (names stay English)", _f76])
		var _f99 = func():
			J.fcall(fresh_1, [])
			var _f100 = func(k_8 = null):
				return J.mc_replace(J.mc_replace(J.mc_replace(J.fcall(cdx_1, [k_8]), J.re("<[^>]+>", "g"), " "), J.re("&middot;", "g"), "·"), J.re("&#39;", "g"), "'")
			var txt_1 = _f100
			var r_2 = J.fcall(txt_1, ["raising"])
			var _t101 = J.mc_includes(r_2, (("Each Will point adds " + J.s(L_GameRuns.RAISE_WILL)) + "%"))
			var _t102 = (J.mc_includes(r_2, (("each level you stand above the body " + J.s(L_GameRuns.RAISE_LV)) + "%")) if (_t101 is Array or _t101 is Dictionary or (_t101 and _t101 == _t101)) else _t101)
			J.fcall(ok_1, [(J.mc_includes(r_2, (((("An elite " + J.s(L_GameRuns.RAISE_ELITE)) + "% more, a boss ") + J.s(L_GameRuns.RAISE_BOSS)) + "%")) if (_t102 is Array or _t102 is Dictionary or (_t102 and _t102 == _t102)) else _t102), "raise terms"])
			var _t103 = J.mc_includes(r_2, (((((((("Grave Salts add " + J.s(L_GameRuns.SALT_BONUS)) + "% (") + J.s(L_GameFaithStory.SENSE_SALT)) + "% with ") + J.s(J.gi(J.g((L_GameFaithStory.SKILL_MODS.get("thrift") if L_GameFaithStory.SKILL_MODS is Dictionary else J.g(L_GameFaithStory.SKILL_MODS, "thrift")), "b"), 0.0))) + ") and may lift it to ") + J.s(L_GameRuns.SALT_CAP)) + "%"))
			J.fcall(ok_1, [(J.mc_includes(r_2, (((("between " + J.s(L_GameRuns.RAISE_MIN)) + "% and ") + J.s(L_GameRuns.RAISE_MAX)) + "%")) if (_t103 is Array or _t103 is Dictionary or (_t103 and _t103 == _t103)) else _t103), "raise caps"])
			J.fcall(ok_1, [J.mc_includes(r_2, (((((("shatters when the room ends " + J.s(L_GameRuns.SHATTER_BASE)) + "% of the time, ") + J.s(L_GameRuns.SHATTER_WILL)) + "% less per Will point (never below ") + J.s(L_GameRuns.SHATTER_MIN)) + "%)")), "shatter"])
			var _f104 = func(t_3 = null):
				return (t_3.get("raise") if t_3 is Dictionary else J.g(t_3, "raise"))
			var _f105 = func(t_4 = null):
				return J.fcall(ok_1, [J.mc_includes(r_2, (((J.s((t_4.get("name") if t_4 is Dictionary else J.g(t_4, "name"))) + " ") + J.s((t_4.get("raise") if t_4 is Dictionary else J.g(t_4, "raise")))) + "%")), ("mastery raise " + J.s((t_4.get("name") if t_4 is Dictionary else J.g(t_4, "name"))))])
			J.mc_forEach(J.mc_filter(L_GameData.MASTERY, _f104), _f105)
			J.fcall(setLvl_1, [10.0])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 20.0)
			var c_7 = J.fcall(corpse_1, [{"rankI": 1.0, "lvl": 8.0, "elite": true}])
			J.fcall(eq_1, [L_GameRuns.raiseChance(c_7), J.m_round(((J.n(J.add(J.add(L_GameRuns.RAISE_BASE, (20.0 * J.n(L_GameRuns.RAISE_WILL))), (2.0 * J.n(L_GameRuns.RAISE_LV)))) - J.n(J.g((L_GameData.RK[1] if L_GameData.RK is Array and L_GameData.RK.size() > 1 else J.gi(L_GameData.RK, 1.0)), "pen"))) - J.n(L_GameRuns.RAISE_ELITE))), "raise formula"])
			var b_4 = J.fcall(txt_1, ["basics"])
			var _f106 = func(t_5 = null):
				var _t107 = J.mc_includes(b_4, (t_5.get("name") if t_5 is Dictionary else J.g(t_5, "name")))
				J.fcall(ok_1, [(J.mc_includes(b_4, (J.s((t_5.get("at") if t_5 is Dictionary else J.g(t_5, "at"))) + " kills")) if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else _t107), ("tier " + J.s((t_5.get("name") if t_5 is Dictionary else J.g(t_5, "name"))))])
				if ((t_5.get("bossAt") if t_5 is Dictionary else J.g(t_5, "bossAt")) != null):
					J.fcall(ok_1, [J.mc_includes(b_4, (J.s((t_5.get("bossAt") if t_5 is Dictionary else J.g(t_5, "bossAt"))) + " for bosses")), ("boss tier " + J.s((t_5.get("name") if t_5 is Dictionary else J.g(t_5, "name"))))])
					pass
				J.fcall(ok_1, [J.mc_includes(b_4, L_GameData.masteryGives(t_5)), ("gives " + J.s((t_5.get("name") if t_5 is Dictionary else J.g(t_5, "name"))))])
			J.mc_forEach(L_GameData.MASTERY, _f106)
			var sk_ = J.fcall(txt_1, ["skills"])
			for s_5 in J.iter(L_GameSkillsMarket.SKILLS):
				var _f108 = func(n_4 = null):
					return J.fcall(ok_1, [J.mc_includes(sk_, J.mc_replace(J.mcall(s_5, "desc", [n_4]), J.re("<[^>]+>", "g"), " ")), ((J.s((s_5.get("name") if s_5 is Dictionary else J.g(s_5, "name"))) + " rank ") + J.s(n_4))])
				J.mc_forEach([1.0, 2.0, 3.0], _f108)
				var M = J.gi(L_GameFaithStory.SKILL_MODS, (s_5.get("id") if s_5 is Dictionary else J.g(s_5, "id")))
				J.fcall(ok_1, [J.mc_includes(sk_, (((((((J.s(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 0.0)) + " (") + J.s(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 1.0))) + ") or ") + J.s(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 0.0))) + " (") + J.s(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 1.0))) + ")")), (J.s((s_5.get("name") if s_5 is Dictionary else J.g(s_5, "name"))) + " upgrades")])
				pass
			var om = J.fcall(txt_1, ["omens"])
			J.fcall(eq_1, [J.length_(J.call_static("Object", "keys", [L_GameGateRules.OMENS])), 13.0])
			J.fcall(eq_1, [(float(L_GameGateRules.OMEN_NAT.size()) if L_GameGateRules.OMEN_NAT is Array else J.length_(L_GameGateRules.OMEN_NAT)), 10.0])
			var _f109 = func(O = null):
				var _t110 = J.mc_includes(om, (O.get("name") if O is Dictionary else J.g(O, "name")))
				return J.fcall(ok_1, [(J.mc_includes(om, (O.get("desc") if O is Dictionary else J.g(O, "desc"))) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110), (O.get("name") if O is Dictionary else J.g(O, "name"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.OMENS]), _f109)
			J.fcall(ok_1, [J.mc_includes(om, (J.s(J.m_round((J.n(L_GameGateRules.OMEN_CHANCE) * 100.0))) + "% of dawns"))])
			var st_1 = J.fcall(txt_1, ["status"])
			var _f111 = func(x_2 = null):
				var _t112 = J.mc_includes(st_1, (x_2.get("name") if x_2 is Dictionary else J.g(x_2, "name")))
				return J.fcall(ok_1, [(J.mc_includes(st_1, (x_2.get("desc") if x_2 is Dictionary else J.g(x_2, "desc"))) if (_t112 is Array or _t112 is Dictionary or (_t112 and _t112 == _t112)) else _t112), (x_2.get("name") if x_2 is Dictionary else J.g(x_2, "name"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.CONDS]), _f111)
			var _f113 = func(x_3 = null):
				return J.fcall(ok_1, [J.mc_includes(st_1, (x_3.get("name") if x_3 is Dictionary else J.g(x_3, "name"))), (x_3.get("name") if x_3 is Dictionary else J.g(x_3, "name"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.DOTS]), _f113)
			var tr = J.fcall(txt_1, ["traits"])
			var _f114 = func(t_6 = null):
				var _t115 = J.mc_includes(tr, J.g(J.gi(L_GameSkillsMarket.TRAITS, t_6), "name"))
				return J.fcall(ok_1, [(J.mc_includes(tr, J.g(J.gi(L_GameSkillsMarket.TRAITS, t_6), "desc")) if (_t115 is Array or _t115 is Dictionary or (_t115 and _t115 == _t115)) else _t115), t_6])
			J.mc_forEach(L_GameSkillsMarket.AFFIX_TRAITS, _f114)
			var af = J.fcall(txt_1, ["affixes"])
			var _f116 = func(a_5 = null):
				return J.fcall(ok_1, [J.mc_includes(af, J.g(J.gi(L_GamePhasesTown.AFFIX, a_5), "name")), a_5])
			J.mc_forEach(L_GamePhasesTown.AFFIX_IDS, _f116)
			var u = J.fcall(txt_1, ["uniques"])
			var _f117 = func(D__1 = null, i_1 = null):
				return J.fcall(ok_1, [J.mc_includes(u, (((((("Boss " + J.s(J.n(J.mc_toFixed(J.gi(L_GameData.UQ, i_1), 4.0)))) + "% per drop · elite ") + J.s(J.n(J.mc_toFixed(((J.n(J.gi(L_GameData.UQ, i_1)) * J.n(L_GameData.UQ_MOB)) * 2.0), 4.0)))) + "% · foe ") + J.s(J.n(J.mc_toFixed((J.n(J.gi(L_GameData.UQ, i_1)) * J.n(L_GameData.UQ_MOB)), 4.0)))) + "%")), (J.s((D__1.get("name") if D__1 is Dictionary else J.g(D__1, "name"))) + " unique odds")])
			J.mc_forEach(L_GameData.DUNGEONS, _f117)
			var f_3 = J.fcall(txt_1, ["fusion"])
			var _t118 = J.mc_includes(f_3, ("until it carries " + J.s(L_GamePhasesTown.FUSE_TRAITS)))
			var _t119 = (J.mc_includes(f_3, (("at most " + J.s(L_GamePhasesTown.FUSE_MAX)) + " fusions")) if (_t118 is Array or _t118 is Dictionary or (_t118 and _t118 == _t118)) else _t118)
			J.fcall(ok_1, [(J.mc_includes(f_3, (J.s(L_GamePhasesTown.FUSE_GOLD) + " gold per level")) if (_t119 is Array or _t119 is Dictionary or (_t119 and _t119 == _t119)) else _t119), "fusion"])
			var a_6 = J.fcall(mkMinion_1, [{"lvl": 5.0}])
			var m2 = J.fcall(mkMinion_1, [{"lvl": 3.0}])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			var g_2 = J.g(L_GameData.S, "gold")
			J.fcall(ok_1, [L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (m2.get("uid") if m2 is Dictionary else J.g(m2, "uid")))])
			J.fcall(eq_1, [(J.n(g_2) - J.n(J.g(L_GameData.S, "gold"))), (8.0 * J.n(L_GamePhasesTown.FUSE_GOLD)), "fusion costs what the Codex says"])
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt_1, ["reserve"]), (((("holds " + J.s(L_GamePlayer.RESERVE_BASE)) + " minions, +") + J.s(L_GamePlayer.RESERVE_CRYPT)) + " per Crypt level")), "reserve"])
			var ar = J.fcall(txt_1, ["army"])
			var _f120 = func(n_5 = null, i_2 = null):
				var _t121 = J.mc_includes(ar, J.mc_trim(n_5))
				return J.fcall(ok_1, [(J.mc_includes(ar, (("+" + J.s(J.gi(L_GameSkillsMarket.EVOLVE_AT, J.add(i_2, 1.0)))) + " levels")) if (_t121 is Array or _t121 is Dictionary or (_t121 and _t121 == _t121)) else _t121), ("stage " + J.s(n_5))])
			J.mc_forEach(J.mc_slice(L_GameSkillsMarket.STAGES, 1.0), _f120)
			J.fcall(ok_1, [J.mc_includes(ar, (("best " + J.s(L_UiScreens.QG_N)) + " pieces")), "quick equip"])
			var rc = J.fcall(txt_1, ["records"])
			var _f122 = func(k_9 = null):
				J.fcall(ok_1, [J.gi(L_UiCodex.CDX_REC, k_9), ("a line for record " + J.s(k_9))])
				J.fcall(ok_1, [J.mc_includes(rc, J.gi(L_UiCodex.CDX_REC, k_9)), k_9])
			J.mc_forEach(L_GameGateRules.REC_NUM, _f122)
			J.fcall(ok_1, [J.mc_includes(rc, (("last " + J.s(L_GameGateRules.HIST_N)) + " runs")), "history"])
			var ti = J.fcall(txt_1, ["titles"])
			var _t123 = J.mc_includes(ti, ("There are " + J.s((float(L_GamePlayer.TITLES.size()) if L_GamePlayer.TITLES is Array else J.length_(L_GamePlayer.TITLES)))))
			J.fcall(ok_1, [(J.mc_includes(ti, "Rift dives") if (_t123 is Array or _t123 is Dictionary or (_t123 and _t123 == _t123)) else _t123), "titles"])
			J.fcall(ok_1, [J.mc_includes(J.fcall(txt_1, ["minions"]), (((J.s(J.m_round((J.n(L_GameData.LV_HP) * 100.0))) + "% HP and ") + J.s(J.m_round((J.n(L_GameData.LV_ATK) * 100.0)))) + "% attack")), "level growth"])
		J.fcall(test_1, ["Codex: raising, mastery, skills, omens, uniques, fusion, the Reserve and records follow the constants", _f99])
	J.fcall(_f25, [])
	var _f124 = func():
		var _d125 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d125.get("test") if _d125 is Dictionary else J.g(_d125, "test"))
		var ok_2 = (_d125.get("ok") if _d125 is Dictionary else J.g(_d125, "ok"))
		var richState_2 = (_d125.get("richState") if _d125 is Dictionary else J.g(_d125, "richState"))
		var CX_DROPPED = ["Year length", "Keep planting", "Unheld walls", "more robbers", "Bone Reading", "Rune Theory", "Omenology", "Foe Manuals", "Fold Sense", "out for the day for a downed", "extra witch-hunter", "Sigil presets"]
		var _f126 = func():
			var _f127 = func(_p0 = null):
				var k_10 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				return [k_10, L_UiCodex.codexSection(k_10)]
			return J.mc_map(L_UiCodex.CODEX, _f127)
		var cxAll = _f126
		var _f128 = func(h_9 = null):
			return J.mc_replace(J.mc_replace(h_9, J.re("<[^>]+>", "g"), " "), J.re("&[a-z#0-9]+;", "g"), " ")
		var textOf = _f128
		var _f129 = func(texts = null):
			var out = []
			for _it130 in J.iter(texts):
				var k_11 = (_it130[0] if _it130 is Array and _it130.size() > 0 else J.gi(_it130, 0.0))
				var t_7 = (_it130[1] if _it130 is Array and _it130.size() > 1 else J.gi(_it130, 1.0))
				for n_6 in J.iter(CX_DROPPED):
					if J.mc_includes(J.mc_toLowerCase(t_7), J.mc_toLowerCase(n_6)):
						J.mc_push(out, ((J.s(k_11) + ": ") + J.s(n_6)))
						pass
					pass
				pass
			return out
		J.sk(J.builtin("window"), "LOTD_CXLINT", {"CX_DROPPED": CX_DROPPED, "cxDead": _f129})
		var _f131 = func():
			var _f132 = func():
				J.fcall(richState_2, [])
				var miss = []
				for _it133 in J.iter(J.fcall(cxAll, [])):
					var k_12 = (_it133[0] if _it133 is Array and _it133.size() > 0 else J.gi(_it133, 0.0))
					var h_10 = (_it133[1] if _it133 is Array and _it133.size() > 1 else J.gi(_it133, 1.0))
					var _t134 = J.mc_match(J.fcall(textOf, [h_10]), J.re("\\b[A-Z][A-Z0-9]*_[A-Z0-9_]+\\b", "g"))
					for m_3 in J.iter((_t134 if (_t134 is Array or _t134 is Dictionary or (_t134 and _t134 == _t134)) else [])):
						var _f135 = func():
							var _xs136 = J.exc_save()
							return (not J.eq(J.fcall(J.get_global("eval"), [("typeof " + J.s(m_3))]), "undefined"))
							pass
							if J.exc != null:
								var e_2 = J.exc_take()
								return false
								pass
							J.exc_restore(_xs136)
						if (J.eq(J.typeof_(J.gi(J.builtin("window"), m_3)), "undefined") and not J.t(J.fcall(_f135, []))):
							J.mc_push(miss, ((J.s(k_12) + ": ") + J.s(m_3)))
							pass
						pass
					pass
				J.fcall(ok_2, [(not J.t((float(miss.size()) if miss is Array else J.length_(miss)))), ("missing: " + J.mc_join(miss, ", "))])
			var _f137 = func():
				J.fcall(richState_2, [])
				var _f138 = func(c_8 = null):
					return (c_8[0] if c_8 is Array and c_8.size() > 0 else J.gi(c_8, 0.0))
				var keys = J.new_obj("Set", [J.mc_map(L_UiCodex.CODEX, _f138)])
				var bad = []
				for _it139 in J.iter(J.fcall(cxAll, [])):
					var k_13 = (_it139[0] if _it139 is Array and _it139.size() > 0 else J.gi(_it139, 0.0))
					var h_11 = (_it139[1] if _it139 is Array and _it139.size() > 1 else J.gi(_it139, 1.0))
					for m_4 in J.iter(J.mc_matchAll(h_11, J.re("data-a=\"cx(?:go)?\" data-k=\"([^\"]*)\"", "g"))):
						if not J.mc_has(keys, (m_4[1] if m_4 is Array and m_4.size() > 1 else J.gi(m_4, 1.0))):
							J.mc_push(bad, ((J.s(k_13) + " -> ") + J.s((m_4[1] if m_4 is Array and m_4.size() > 1 else J.gi(m_4, 1.0)))))
							pass
						pass
					pass
				J.fcall(ok_2, [(not J.t((float(bad.size()) if bad is Array else J.length_(bad)))), ("dead links: " + J.mc_join(bad, ", "))])
			var _f140 = func():
				J.fcall(richState_2, [])
				var L__2 = J.g(J.builtin("window"), "LOTD_CXLINT")
				var _f141 = func(_p0 = null):
					var k_14 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var h_12 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					return [k_14, J.fcall(textOf, [h_12])]
				var _f142 = func(t_8 = null):
					return [("tip " + J.s((t_8.get("id") if t_8 is Dictionary else J.g(t_8, "id")))), ((J.s((t_8.get("t") if t_8 is Dictionary else J.g(t_8, "t"))) + " ") + J.s((t_8.get("m") if t_8 is Dictionary else J.g(t_8, "m"))))]
				var _f143 = func(t_9 = null):
					return [("title " + J.s((t_9.get("id") if t_9 is Dictionary else J.g(t_9, "id")))), ((((J.s((t_9.get("name") if t_9 is Dictionary else J.g(t_9, "name"))) + " ") + J.s((J.g(t_9, "req") if J.t(J.g(t_9, "req")) else ""))) + " ") + J.s(((t_9.get("d") if t_9 is Dictionary else J.g(t_9, "d")) if J.t((t_9.get("d") if t_9 is Dictionary else J.g(t_9, "d"))) else "")))]
				var texts_1 = J.mc_concat(J.mc_map(J.fcall(cxAll, []), _f141), J.mc_map(L_GameSkillsMarket.TIPS, _f142), J.mc_map(L_GamePlayer.TITLES, _f143))
				var dead = J.mcall(L__2, "cxDead", [texts_1])
				J.fcall(ok_2, [(not J.t((float(dead.size()) if dead is Array else J.length_(dead)))), ("dead names: " + J.mc_join(dead, ", "))])
				J.fcall(ok_2, [J.eq(J.length_(J.mcall(L__2, "cxDead", [[["planted", "Your Fold Sense shows the move."]]])), 1.0), "a planted dead name fails the lint"])
			return J.fcall(J.get_global("steps"), [["every constant a page names exists in the game", _f132], ["every Codex link opens a page", _f137], ["dropped features are named nowhere in the Codex, the tips or the titles, and a planted one is caught", _f140]])
		J.fcall(test_2, ["Codex lint: every constant a page names exists in the game; every Codex link opens a page (and 1 more)", _f131])
	J.fcall(_f124, [])
	var _f144 = func():
		var _d145 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d145.get("test") if _d145 is Dictionary else J.g(_d145, "test"))
		var ok_3 = (_d145.get("ok") if _d145 is Dictionary else J.g(_d145, "ok"))
		var eq_2 = (_d145.get("eq") if _d145 is Dictionary else J.g(_d145, "eq"))
		var fix_2 = (_d145.get("fix") if _d145 is Dictionary else J.g(_d145, "fix"))
		var fresh_2 = (_d145.get("fresh") if _d145 is Dictionary else J.g(_d145, "fresh"))
		var setLvl_2 = (_d145.get("setLvl") if _d145 is Dictionary else J.g(_d145, "setLvl"))
		var foe_2 = (_d145.get("foe") if _d145 is Dictionary else J.g(_d145, "foe"))
		var arena_2 = (_d145.get("arena") if _d145 is Dictionary else J.g(_d145, "arena"))
		var mkMinion_2 = (_d145.get("mkMinion") if _d145 is Dictionary else J.g(_d145, "mkMinion"))
		var corpse_2 = (_d145.get("corpse") if _d145 is Dictionary else J.g(_d145, "corpse"))
		var raiseScene_2 = (_d145.get("raiseScene") if _d145 is Dictionary else J.g(_d145, "raiseScene"))
		var renderAll_2 = (_d145.get("renderAll") if _d145 is Dictionary else J.g(_d145, "renderAll"))
		var cdx_2 = (_d145.get("cdx") if _d145 is Dictionary else J.g(_d145, "cdx"))
		var _f146 = func(name = null, k_15 = null):
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), name, k_15)
			var t_10 = L_GameData.masteryOf(name)
			return ((t_10.get("id") if t_10 is Dictionary else J.g(t_10, "id")) if (t_10 is Array or t_10 is Dictionary or (t_10 and t_10 == t_10)) else null)
		var tierAt = _f146
		var _f147 = func():
			J.fcall(fresh_2, [])
			var _f148 = func(id_2 = null):
				var _f149 = func(t_11 = null):
					return J.eq((t_11.get("id") if t_11 is Dictionary else J.g(t_11, "id")), id_2)
				return J.mc_find(L_GameData.MASTERY, _f149)
			var T_ = _f148
			J.fcall(eq_2, [J.g(J.fcall(T_, ["studied"]), "at"), L_GameData.KNOW_AT])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["known"]), "at"), 75.0])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["mastered"]), "at"), 180.0])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["ledgered"]), "at"), 450.0])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["known"]), "bossAt"), 6.0])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["mastered"]), "bossAt"), 15.0])
			J.fcall(eq_2, [J.g(J.fcall(T_, ["ledgered"]), "bossAt"), 35.0])
			var _f150 = func(t_12 = null):
				return (t_12.get("raise") if t_12 is Dictionary else J.g(t_12, "raise"))
			J.fcall(eq_2, [J.mc_join(J.mc_map(L_GameData.MASTERY, _f150)), "0,2,4,5"])
			var _f151 = func(t_13 = null):
				return (t_13.get("dmg") if t_13 is Dictionary else J.g(t_13, "dmg"))
			J.fcall(eq_2, [J.mc_join(J.mc_map(L_GameData.MASTERY, _f151)), "0,0,3,4"])
			var _f152 = func(t_14 = null):
				return (t_14.get("lv") if t_14 is Dictionary else J.g(t_14, "lv"))
			J.fcall(eq_2, [J.mc_join(J.mc_map(L_GameData.MASTERY, _f152)), "0,0,0,1", "a level only on Ledgered"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 0.0]), null])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 24.0]), null])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 25.0]), "studied"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 74.0]), "studied"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 75.0]), "known"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 179.0]), "known"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 180.0]), "mastered"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 449.0]), "mastered"])
			J.fcall(eq_2, [J.fcall(tierAt, ["Tunnel Rat", 450.0]), "ledgered"])
			for b_5 in J.iter([J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0), (L_GameData.TW_BOSS[0] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 0 else J.gi(L_GameData.TW_BOSS, 0.0)), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")]):
				J.fcall(ok_3, [L_GameData.bossKind(b_5), (J.s(b_5) + " is a boss kind")])
				J.fcall(eq_2, [J.fcall(tierAt, [b_5, (J.n(J.g(J.fcall(T_, ["known"]), "bossAt")) - 1.0)]), null, b_5])
				J.fcall(eq_2, [J.fcall(tierAt, [b_5, J.g(J.fcall(T_, ["known"]), "bossAt")]), "known", b_5])
				J.fcall(eq_2, [J.fcall(tierAt, [b_5, J.g(J.fcall(T_, ["mastered"]), "bossAt")]), "mastered", b_5])
				J.fcall(eq_2, [J.fcall(tierAt, [b_5, J.g(J.fcall(T_, ["ledgered"]), "bossAt")]), "ledgered", b_5])
				pass
			J.fcall(ok_3, [(not J.t(L_GameData.bossKind("Tunnel Rat")))])
			J.fcall(eq_2, [L_GameData.masteryNext("Tunnel Rat"), null, "complete at 450"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 80.0)
			J.fcall(eq_2, [J.g(J.g(L_GameData.masteryNext("Tunnel Rat"), "t"), "id"), "mastered"])
			J.fcall(eq_2, [L_GameData.masteryRaise("Tunnel Rat"), 2.0])
			J.fcall(eq_2, [L_GameData.masteryDmg("Tunnel Rat"), 0.0])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 180.0)
			J.fcall(eq_2, [L_GameData.masteryRaise("Tunnel Rat"), 4.0])
			J.fcall(eq_2, [L_GameData.masteryDmg("Tunnel Rat"), 3.0])
			J.fcall(eq_2, [L_GameData.masteryLv("Tunnel Rat"), 0.0])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 450.0)
			J.fcall(eq_2, [L_GameData.masteryLv("Tunnel Rat"), 1.0])
			J.fcall(eq_2, [L_GameData.masteryRaise("Tunnel Rat"), 5.0])
			J.fcall(eq_2, [L_GameData.masteryDmg("Tunnel Rat"), 4.0])
			J.fcall(eq_2, [L_GameData.masteryRaise("Nobody"), 0.0])
		J.fcall(test_3, ["Mastery: tier boundaries for an ordinary foe and for bosses, wardens and secret masters", _f147])
		var _f153 = func():
			var _f154 = func():
				J.fcall(fresh_2, [5.0])
				var c_9 = J.fcall(corpse_2, [{"lvl": 5.0}])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
				else: J.sk(L_GameData.S, "kills", {})
				var base = L_GameRuns.raiseChance(c_9)
				J.fcall(ok_3, [(J.lt(J.add(base, 8.0), L_GameRuns.RAISE_MAX) if J.t(J.gt(base, L_GameRuns.RAISE_MIN)) else J.gt(base, L_GameRuns.RAISE_MIN)), ("room to move: " + J.s(base))])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 75.0)
				J.fcall(eq_2, [L_GameRuns.raiseChance(c_9), J.add(base, 2.0)])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 180.0)
				J.fcall(eq_2, [L_GameRuns.raiseChance(c_9), J.add(base, 4.0)])
				J.fcall(eq_2, [L_GameRuns.saltChance(c_9), J.m_min_v([L_GameRuns.SALT_CAP, J.add(J.add(base, 4.0), L_GameRuns.SALT_BONUS)])])
				var el = J.fcall(corpse_2, [{"lvl": 5.0, "elite": true, "name": "Savage Tunnel Rat"}])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 0.0)
				var eb = L_GameRuns.raiseChance(el)
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 180.0)
				J.fcall(eq_2, [L_GameRuns.raiseChance(el), J.add(eb, 4.0), "an elite body counts as its base kind"])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 200.0)
				J.fcall(eq_2, [L_GameRuns.raiseChance(c_9), L_GameRuns.RAISE_MAX, "the clamp"])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 1.0
				else: J.sk(L_GameData.S, "firstRaise", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {}
				else: J.sk(L_GameData.S, "ti", {})
				J.fcall(eq_2, [L_GameRuns.raiseChance(c_9), 100.0, "the first raise always answers"])
				if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 0.0
				else: J.sk(L_GameData.S, "firstRaise", 0.0)
			var _f155 = func():
				var _f156 = func(k_16 = null):
					J.fcall(fresh_2, [10.0])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": k_16}
					else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": k_16})
					var e_3 = J.fcall(foe_2, [{"hp": 100000.0}])
					J.fcall(arena_2, [[e_3]])
					J.fcall(setLvl_2, [10.0])
					J.fcall(fix_2, [0.5])
					L_GameRuns.act("strike")
					return (100000.0 - J.n((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp"))))
				var strike = _f156
				var d0 = J.fcall(strike, [0.0])
				var d1 = J.fcall(strike, [180.0])
				var d2 = J.fcall(strike, [75.0])
				J.fcall(ok_3, [J.gt(d0, 1.0)])
				J.fcall(eq_2, [d1, J.m_round((J.n(d0) * 1.03))])
				J.fcall(eq_2, [d2, d0, "Known gives no damage"])
				var _f157 = func(k_17 = null):
					J.fcall(fresh_2, [10.0])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					J.fcall(mkMinion_2, [{"lvl": 10.0, "role": "striker"}])
					if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": k_17}
					else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": k_17})
					var e_4 = J.fcall(foe_2, [{"hp": 100000.0}])
					J.fcall(arena_2, [[e_4]])
					J.fcall(setLvl_2, [10.0])
					J.fcall(fix_2, [0.5])
					L_GameRuns.act("ward")
					return (100000.0 - J.n((e_4.get("hp") if e_4 is Dictionary else J.g(e_4, "hp"))))
				var minion = _f157
				var m0 = J.fcall(minion, [0.0])
				var m1 = J.fcall(minion, [450.0])
				J.fcall(ok_3, [J.gt(m0, 1.0)])
				J.fcall(eq_2, [m1, J.m_round((J.n(m0) * 1.04)), "Ledgered: +4%"])
				var _f158 = func(k_18 = null):
					J.fcall(fresh_2, [10.0])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": k_18}
					else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": k_18})
					var e_5 = J.fcall(foe_2, [{"hp": 100000.0, "elite": true, "name": "Savage Tunnel Rat"}])
					J.fcall(arena_2, [[e_5]])
					J.fcall(setLvl_2, [10.0])
					J.fcall(fix_2, [0.5])
					L_GameRuns.act("strike")
					return (100000.0 - J.n((e_5.get("hp") if e_5 is Dictionary else J.g(e_5, "hp"))))
				var el_1 = _f158
				J.fcall(eq_2, [J.fcall(el_1, [180.0]), J.m_round((J.n(J.fcall(el_1, [0.0])) * 1.03)), "elites count as their base kind"])
			return J.fcall(J.get_global("steps"), [["raise chance with and without mastery; the first-raise rule and the clamp still win", _f154], ["+3% damage from the player and from a minion on a Mastered kind, once", _f155]])
		J.fcall(test_3, ["Mastery: raise chance with and without mastery; the first-raise rule and the clamp still win; +3% damage from the player and from a minion on a Mastered kind, once", _f153])
		var _f159 = func():
			var _f160 = func():
				var _f161 = func(k_19 = null, lvl = null, pl = null):
					J.fcall(fresh_2, [pl])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": k_19}
					else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": k_19})
					var c_10 = J.fcall(corpse_2, [{"lvl": lvl}])
					J.fcall(raiseScene_2, [[c_10], pl])
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())
					J.fcall(fix_2, [0.0])
					L_GameRuns.tryRaise((c_10.get("id") if c_10 is Dictionary else J.g(c_10, "id")))
					J.fcall(eq_2, [(c_10.get("result") if c_10 is Dictionary else J.g(c_10, "result")), "raised"])
					return J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0)), "lvl")
				var rise = _f161
				J.fcall(eq_2, [J.fcall(rise, [0.0, 5.0, 10.0]), 5.0])
				J.fcall(eq_2, [J.fcall(rise, [180.0, 5.0, 10.0]), 5.0, "Mastered: no level"])
				J.fcall(eq_2, [J.fcall(rise, [450.0, 5.0, 10.0]), 6.0])
				J.fcall(eq_2, [J.fcall(rise, [450.0, 11.0, 10.0]), 12.0])
				J.fcall(eq_2, [J.fcall(rise, [450.0, 12.0, 10.0]), 12.0, "capped at level + 2"])
				J.fcall(eq_2, [J.fcall(rise, [450.0, 14.0, 10.0]), 14.0, "never lowered"])
			var _f162 = func():
				J.fcall(fresh_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 74.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 74.0})
				var e_6 = J.fcall(foe_2, [{"hp": 1.0, "elite": true, "name": "Savage Tunnel Rat"}])
				J.fcall(arena_2, [[e_6, J.fcall(foe_2, [])]])
				J.fcall(setLvl_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				L_GameRuns.act("strike")
				J.fcall(eq_2, [J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), 75.0])
				J.fcall(ok_3, [(not J.t(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Savage Tunnel Rat")))])
				var _f163 = func(n_7 = null):
					return J.eq((n_7.get("m") if n_7 is Dictionary else J.g(n_7, "m")), "Mastery: Tunnel Rat is now Known. +2% raise chance on its bodies.")
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f163), J.call_static("JSON", "stringify", [(L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))])])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 178.0)
				L_GameRuns.studyFoe("Tunnel Rat")
				J.fcall(eq_2, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 0.0])
				L_GameRuns.studyFoe("Tunnel Rat")
				J.fcall(eq_2, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 1.0])
				J.fcall(ok_3, [J.mc_test(_RE12, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"))])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 449.0)
				L_GameRuns.studyFoe("Tunnel Rat")
				J.fcall(ok_3, [J.mc_test(_RE13, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"))])
				L_GameRuns.studyFoe("Tunnel Rat")
				J.fcall(eq_2, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 1.0, "no repeat"])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 24.0)
				L_GameRuns.studyFoe("Tunnel Rat")
				J.fcall(eq_2, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 1.0])
				J.fcall(ok_3, [J.mc_test(_RE14, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m")), "studying keeps its own notice"])
				var B_1 = J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), B_1, 5.0)
				L_GameRuns.studyFoe(B_1)
				J.fcall(ok_3, [J.mc_startsWith(J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"), (("Mastery: " + J.s(B_1)) + " is now Known."))])
			return J.fcall(J.get_global("steps"), [["a Ledgered body rises one level higher, never past your level + 2", _f160], ["kills of an elite count for its base kind, and each new tier sends one notice", _f162]])
		J.fcall(test_3, ["Mastery: a Ledgered body rises one level higher, never past your level + 2; kills of an elite count for its base kind, and each new tier sends one notice", _f159])
		var _f164 = func():
			var _f165 = func():
				J.fcall(fresh_2, [])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 80.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 80.0})
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				var h_13 = J.fcall(renderAll_2, ["bestiary mastery"])
				J.fcall(ok_3, [J.mc_includes(h_13, "Mastery: Known &middot; 80 kills &middot; 80/180 to Mastered")])
				J.fcall(ok_3, [J.mc_includes(h_13, "+2% raise chance on its bodies.")])
				var _t166 = J.mc_match(h_13, J.re("bes-mastery", "g"))
				J.fcall(eq_2, [J.length_((_t166 if (_t166 is Array or _t166 is Dictionary or (_t166 and _t166 == _t166)) else [])), 1.0, "only the met kind"])
				J.fcall(ok_3, [J.mc_includes(h_13, "???")])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 450.0, "The Gate Hound": 6.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 450.0, "The Gate Hound": 6.0})
				h_13 = J.fcall(renderAll_2, ["bestiary ledgered"])
				J.fcall(ok_3, [J.mc_includes(h_13, "Mastery: Ledgered &middot; 450 kills &middot; Mastery complete")])
				J.fcall(ok_3, [J.mc_includes(h_13, "and its bodies rise 1 level higher.")])
				J.fcall(ok_3, [J.mc_includes(h_13, "Mastery: Known &middot; 6 kills &middot; 6/15 to Mastered"), "a warden uses the boss ladder"])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 3.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 3.0})
				h_13 = J.fcall(renderAll_2, ["bestiary none"])
				J.fcall(ok_3, [J.mc_includes(h_13, "Mastery: None yet &middot; 3 kills &middot; 3/25 to Studied")])
			var _f167 = func():
				J.fcall(fresh_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 75.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 75.0})
				J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 500.0}])]])
				J.fcall(setLvl_2, [10.0])
				var h_14 = J.fcall(renderAll_2, ["battle known"])
				J.fcall(ok_3, [(not J.mc_includes(h_14, "class=\"mst")), "Known: no marker"])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 180.0)
				h_14 = J.fcall(renderAll_2, ["battle mastered"])
				J.fcall(ok_3, [J.mc_test(_RE15, h_14)])
				J.fcall(raiseScene_2, [[J.fcall(corpse_2, [{"lvl": 3.0}])], 10.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 450.0)
				h_14 = J.fcall(renderAll_2, ["raise ledgered"])
				J.fcall(ok_3, [J.mc_test(_RE16, h_14)])
			return J.fcall(J.get_global("steps"), [["the bestiary shows tier, kills, progress and what it gives; unmet kinds stay hidden", _f165], ["foe cards and bodies of a Mastered or Ledgered kind carry a small marker", _f167]])
		J.fcall(test_3, ["Mastery: the bestiary shows tier, kills, progress and what it gives; unmet kinds stay hidden; foe cards and bodies of a Mastered or Ledgered kind carry a small marker", _f164])
		var _f168 = func():
			J.fcall(fresh_2, [])
			var h_15 = J.fcall(cdx_2, ["basics"])
			J.fcall(ok_3, [J.mc_includes(h_15, "<p class=\"group-h\">Mastery</p>")])
			J.fcall(ok_3, [J.mc_includes(h_15, "180 kills (15 for bosses, Tower wardens and secret masters)")])
			J.fcall(ok_3, [J.mc_includes(h_15, "mastery carries over")])
			J.fcall(fresh_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 150.0, "The Rat King": 20.0}
			else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 150.0, "The Rat King": 20.0})
			J.fcall(L_GamePlayer.save, [])
			L_GameData.S = null
			L_GamePlayer.loadGame()
			J.fcall(eq_2, [J.g(L_GameData.masteryOf("Tunnel Rat"), "id"), "known", "an old count under the new ladder just recomputes"])
			J.fcall(eq_2, [J.g(L_GameData.masteryOf("The Rat King"), "id"), "mastered"])
			var g_3 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}})
			J.fcall(ok_3, [g_3])
			L_GameData.S = null
			L_GamePlayer.loadGame()
			J.fcall(ok_3, [L_GameData.masteryOf("Tunnel Rat")])
		J.fcall(test_3, ["Mastery: the Codex explains it from the constants, and an old save without new fields keeps working", _f168])
	J.fcall(_f144, [])

static var _RE0 = J.re("No runs yet", "")
static var _RE1 = J.re("Hell Tower, floor", "")
static var _RE2 = J.re("Drought", "")
static var _RE3 = J.re("data-a=\"tab\" data-k=\"h-ledger\"", "")
static var _RE4 = J.re("Codex &middot; Questions", "")
static var _RE5 = J.re("\\?\\?\\?", "")
static var _RE6 = J.re("rise to \\d+ levels below yours", "")
static var _RE7 = J.re("Kept from a [AEIOU]", "")
static var _RE8 = J.re("per point", "")
static var _RE9 = J.re("[A-Za-z]{2}", "")
static var _RE10 = J.re("^[\\s·.,:;+\\-−–]*", "")
static var _RE11 = J.re("[\\s·.,:;!?\\-–]*$", "")
static var _RE12 = J.re("is now Mastered\\. \\+4% raise chance on its bodies, you and your minions deal \\+3% damage to it\\.$", "")
static var _RE13 = J.re("is now Ledgered\\..*rise 1 level higher\\.$", "")
static var _RE14 = J.re("studied Tunnel Rat", "")
static var _RE15 = J.re("<span class=\"mst dim\" title=\"Mastered in your bestiary: [^\"]+\">Mastered<\\/span>", "")
static var _RE16 = J.re("class=\"mst dim\" title=\"Ledgered in your bestiary: [^\"]*rise 1 level higher\">Ledgered<", "")
