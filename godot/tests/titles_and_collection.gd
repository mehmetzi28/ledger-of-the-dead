# Translated from src/groups/titles-and-collection.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_TitlesAndCollection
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
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")])), 0.0])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 1.0)
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "d_raise1")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "d_raise1"])
				J.fcall(eq, [L_GamePlayer.titleName(), "First Whisper"])
				var n = J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")))
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), n, "no second notice"])
			var _f5 = func():
				L_GamePlayer.checkTitles()
				var _f6 = func(t = null):
					var v = J.mcall(t, "ok", [])
					var _t7 = ((J.eq(v, true) if J.t(J.eq(v, true)) else J.eq(v, false)) if J.t((J.eq(v, true) if J.t(J.eq(v, true)) else J.eq(v, false))) else (v == null))
					J.fcall(ok, [(_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else J.eq(J.typeof_(v), "number")), ((("title " + J.s((t.get("id") if t is Dictionary else J.g(t, "id")))) + " returned ") + J.s(v))])
				J.mc_forEach(L_GamePlayer.TITLES, _f6)
			var _f8 = func():
				L_GamePlayer.tally("x")
				L_GamePlayer.tally("x", 4.0)
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "x"), 5.0])
			var _f9 = func():
				J.fcall(eq, [(float(L_GamePlayer.TITLES.size()) if L_GamePlayer.TITLES is Array else J.length_(L_GamePlayer.TITLES)), 285.0])
				var _f10 = func(t_1 = null):
					return (t_1.get("name") if t_1 is Dictionary else J.g(t_1, "name"))
				J.fcall(eq, [J.g(J.new_obj("Set", [J.mc_map(L_GamePlayer.TITLES, _f10)]), "size"), 285.0, "unique names"])
				for t_2 in J.iter(L_GamePlayer.TITLES):
					var ks = J.call_static("Object", "keys", [(t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b"))])
					J.fcall(ok, [(((float(ks.size()) if ks is Array else J.length_(ks)) <= 2.0) if J.t(((float(ks.size()) if ks is Array else J.length_(ks)) >= 1.0)) else ((float(ks.size()) if ks is Array else J.length_(ks)) >= 1.0)), (J.s((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) + " bonus count")])
					var _f11 = func(k = null):
						J.fcall(ok, [(J.gi(L_GamePlayer.TBUFF_L, k) if J.t(J.gi(L_GamePlayer.TBUFF_L, k)) else J.gi(L_GameData.STATL, k)), ((J.s((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) + " unknown bonus ") + J.s(k))])
						J.fcall(ok, [(J.le(J.gi((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b")), k), ((10.0 if J.t(J.gi(L_GamePlayer.TBUFF_L, k)) else 25.0) * J.n(J.gi(L_GamePlayer.RARITY_MUL, (t_2.get("r") if t_2 is Dictionary else J.g(t_2, "r")))))) if J.t(J.gt(J.gi((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b")), k), 0.0)) else J.gt(J.gi((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b")), k), 0.0)), (((J.s((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) + " ") + J.s(k)) + " is not small")])
						J.fcall(ok, [(not (k is String and k == "slot")), (J.s((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) + " gives army slots")])
					J.mc_forEach(ks, _f11)
					var _t12 = L_GamePlayer.buffTxt((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b")))
					J.fcall(ok, [((not J.mc_test(BAD_TEXT, L_GamePlayer.buffTxt((t_2.get("b") if t_2 is Dictionary else J.g(t_2, "b"))))) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12), (J.s((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id"))) + " text")])
					pass
				var _f13 = func(g = null):
					var _f14 = func(t_3 = null):
						return J.eq((t_3.get("grp") if t_3 is Dictionary else J.g(t_3, "grp")), g)
					return J.fcall(ok, [J.mc_some(L_GamePlayer.TITLES, _f14), g])
				J.mc_forEach(["Gates", "Hell Tower", "Curses and events", "Deeds"], _f13)
			var _f15 = func():
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var h = L_GamePlayer.pMax()
				J.fcall(earn, ["g2", "g0"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", null)
				J.fcall(eq, [L_GamePlayer.pMax(), h, "earned but not worn"])
				J.fcall(ok, [L_GamePlayer.wearTitle("g2")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "g2"])
				J.fcall(eq, [L_GamePlayer.pMax(), J.m_round((J.n(h) * 1.03))])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax(), "HP rises with it"])
				J.fcall(ok, [L_GamePlayer.wearTitle("g0")])
				J.fcall(eq, [L_GamePlayer.pMax(), J.add(h, 10.0), "switching swaps the bonus"])
				J.fcall(ok, [L_GamePlayer.wearTitle("g0")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), null])
				J.fcall(eq, [L_GamePlayer.pMax(), h])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), h, "HP drops back to the new max"])
				J.fcall(ok, [(not J.t(L_GamePlayer.wearTitle("t100"))), "not earned"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(ok, [(not J.t(L_GamePlayer.wearTitle("g2"))), "not in battle"])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), null])
			return J.fcall(J.get_global("steps"), [["earned once, worn automatically, with one notice", _f4], ["every condition can be checked on a new game without errors", _f5], ["deed counters add up", _f8], ["210 titles, each with a small, readable bonus", _f9], ["a bonus only applies while that title is worn", _f15]])
		J.fcall(test, ["Titles: earned once, worn automatically, with one notice; every condition can be checked on a new game without errors; deed counters add up (and 2 more)", _f3])
		var _f16 = func():
			var _f17 = func():
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(earn, ["g3", "t20", "d_uq", "d_study", "t50", "d_lv25", "g4", "t30", "t10", "t60", "d_tower1", "d_cancel", "d_kill100"])
				J.fcall(arena, [[J.fcall(foe, [])], 2.0])
				var m = L_GameData.dmgMul()
				J.fv(L_GamePlayer.wearTitle)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				L_GamePlayer.wearTitle("g3")
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(near, [L_GameData.dmgMul(), (J.n(m) * (1.0 + J.div(J.n(J.g(J.g((L_GamePlayer.TITLE.get("g3") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "g3")), "b"), "dmgp")), 100.0))), 1.0e-9, "damage"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				L_GamePlayer.wearTitle("t20")
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				if P__1 is Dictionary: P__1["hp"] = 1000.0
				else: J.sk(P__1, "hp", 1000.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 500.0)
				if P__1 is Dictionary: P__1["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__1, "hp", L_GamePlayer.pMax())
				var hp = (P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp"))
				L_GameRuns.hurtAlly(P__1, 100.0)
				J.fcall(eq, [(J.n(hp) - J.n((P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")))), ((100.0 - J.n(J.g(J.g((L_GamePlayer.TITLE.get("t20") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "t20")), "b"), "drp"))) - J.n(L_GamePlayer.CON_DR_CAP)), "damage taken (plus the capped Constitution part)"])
				var e = J.fcall(foe, [{"lvl": 6.0}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				L_GamePlayer.wearTitle("d_study")
				var x = L_GameRuns.killXp(e)
				L_GamePlayer.wearTitle("d_study")
				J.fcall(eq, [x, J.m_round((J.n(L_GameRuns.killXp(e)) * (1.0 + J.div(J.n(J.g(J.g((L_GamePlayer.TITLE.get("d_study") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_study")), "b"), "xpp")), 100.0)))), "XP"])
				J.fcall(fix, [0.5])
				L_GamePlayer.wearTitle("d_uq")
				var r = {}
				L_GameSkillsMarket.killLoot(J.fcall(foe, [{"lvl": 20.0}]), r)
				L_GamePlayer.wearTitle("d_uq")
				var r2 = {}
				L_GameSkillsMarket.killLoot(J.fcall(foe, [{"lvl": 20.0}]), r2)
				J.fcall(eq, [J.g(r, "gold"), J.m_round((J.n(J.g(r2, "gold")) * (1.0 + J.div(J.n(J.g(J.g((L_GamePlayer.TITLE.get("d_uq") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_uq")), "b"), "goldp")), 100.0)))), "gold"])
				var mana = L_GamePlayer.pMana()
				L_GamePlayer.wearTitle("t50")
				J.fcall(eq, [L_GamePlayer.pMana(), J.m_round((J.n(mana) * (1.0 + J.div(J.n(J.g(J.g((L_GamePlayer.TITLE.get("t50") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "t50")), "b"), "manap")), 100.0)))), "mana %"])
				L_GamePlayer.wearTitle("d_lv25")
				J.fcall(eq, [L_GameData.A("intelligence"), J.add(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "intelligence"), J.g(J.g((L_GamePlayer.TITLE.get("d_lv25") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_lv25")), "b"), "intelligence"))])
				J.fcall(eq, [L_GameData.A("will"), J.add(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will"), J.g(J.g((L_GamePlayer.TITLE.get("d_lv25") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_lv25")), "b"), "will"))])
				var mn = J.fcall(mkMinion, [{"lvl": 20.0, "rankI": 4.0}])
				var a = (mn.get("maxHp") if mn is Dictionary else J.g(mn, "maxHp"))
				L_GamePlayer.wearTitle("g4")
				L_GamePlayer.syncMinion(mn)
				J.fcall(ok, [J.gt((mn.get("maxHp") if mn is Dictionary else J.g(mn, "maxHp")), a), "minion power reaches the army"])
				for id in J.iter(["t10", "t60", "d_tower1", "d_cancel", "d_kill100", "t30"]):
					L_GamePlayer.wearTitle(id)
					var _d18 = J.gi(J.call_static("Object", "entries", [J.g(J.gi(L_GamePlayer.TITLE, id), "b")]), 0.0)
					var k_1 = (_d18[0] if _d18 is Array and _d18.size() > 0 else J.gi(_d18, 0.0))
					var v_1 = (_d18[1] if _d18 is Array and _d18.size() > 1 else J.gi(_d18, 1.0))
					J.fcall(eq, [J.fcall(L_GameData.G, [k_1]), v_1, id])
					pass
			var _f19 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"raised": 1.0}
				else: J.sk(L_GameData.S, "ti", {"raised": 1.0})
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "d_raise1"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 50.0)
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "d_raise50")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "d_raise1", "your choice is kept"])
				var _f20 = func(n_1 = null):
					return J.mc_test(_RE0, (n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f20)])
			return J.fcall(J.get_global("steps"), [["every kind of bonus does what it says", _f17], ["a new title is worn automatically only when you wear none", _f19]])
		J.fcall(test, ["Titles: every kind of bonus does what it says; a new title is worn automatically only when you wear none", _f16])
		var _f21 = func():
			var _f22 = func():
				var m_1 = J.fcall(mkMinion, [{"lvl": 20.0, "rankI": 4.0}])
				var mh = (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"evolved": 1.0}
				else: J.sk(L_GameData.S, "ti", {"evolved": 1.0})
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "d_evolve"])
				var c = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [m_1])])
				L_GamePlayer.syncMinion(c)
				J.fcall(eq, [(m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), (c.get("maxHp") if c is Dictionary else J.g(c, "maxHp")), "army refreshed"])
				J.fcall(ok, [J.gt((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), mh)])
				J.fcall(fresh, [])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var h_1 = L_GamePlayer.pMax()
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"deaths": 1.0}
				else: J.sk(L_GameData.S, "ti", {"deaths": 1.0})
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "d_death"])
				J.fcall(eq, [L_GamePlayer.pMax(), J.add(h_1, 15.0)])
				J.fcall(eq, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), L_GamePlayer.pMax(), "HP rose with the title"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 0.0)
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), null])
				J.fcall(eq, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), h_1, "losing a title never leaves HP above max"])
			var _f23 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"got": {"zz": 1.0}, "sel": "zz"}
				else: J.sk(L_GameData.S, "ti", {"got": {"zz": 1.0}, "sel": "zz"})
				J.fcall(eq, [L_GamePlayer.titleB("hpp"), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"got": {}, "sel": "g2"}
				else: J.sk(L_GameData.S, "ti", {"got": {}, "sel": "g2"})
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				L_GamePlayer.checkTitles()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), null])
				J.fcall(ok, [J.le(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax())])
			var _f24 = func():
				J.fcall(earn, ["g2"])
				L_GamePlayer.wearTitle("g2")
				var h_2 = L_GamePlayer.pMax()
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "g2"])
				J.fcall(eq, [L_GamePlayer.pMax(), h_2])
			return J.fcall(J.get_global("steps"), [["an automatically worn title updates HP, mana and the army at once (bug found by the fuzzer)", _f22], ["a worn title that is somehow unknown gives nothing and is cleared", _f23], ["the worn title survives saving and loading", _f24]])
		J.fcall(test, ["Titles: an automatically worn title updates HP, mana and the army at once (bug found by the fuzzer) (and 2 more)", _f21])
		var _f25 = func():
			var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), "strength", 400.0)
			J.sk((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), "constitution", 300.0)
			if P__3 is Dictionary: P__3["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__3, "hp", L_GamePlayer.pMax())
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": 1.0, "gi": 0.0, "id": "horde"}
			else: J.sk(L_GameData.S, "mod", {"day": 1.0, "gi": 0.0, "id": "horde"})
			J.fcall(fix, [0.05])
			L_GameRuns.startRun(0.0)
			var n_2 = 0.0
			while true:
				var _t27 = J.n(n_2)
				n_2 = _t27 + 1.0
				if not (((_t27 < 300.0) and not (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))))):
					break
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					L_GameRuns.act("strike")
					pass
				else:
					L_GameRuns.descend()
					pass
				pass
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN0"), 1.0])
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cur_horde"), 1.0])
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cursed"), 1.0])
			J.fcall(ok, [J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "crits"), 4.0), "crits counted"])
			J.fcall(ok, [J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "bosses"), 1.0)])
			L_GameRuns.returnTown()
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 1.0, "boss": true, "elite": false}]), J.fcall(foe, [{"hp": 1000000.0, "atk": 5.0}])])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id"))
			L_GameRuns.act("strike")
			J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hurt"), "hurt this run"])
			J.fcall(fresh, [])
			(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp"))
			J.fcall(setLvl, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			L_GameRuns.startTower(1.0)
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "twRuns"), 1.0])
			L_GameRuns.flee()
			J.fcall(eventScene, ["shrine"])
			L_GameGateRules.resolveEvent("bleed")
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "shrine"), 1.0])
			J.fcall(eventScene, ["pedlar"])
			J.sk_acc(L_GameData.S, "gold", 99.0)
			L_GameGateRules.resolveEvent("buy")
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "pedlar"), 1.0])
			J.fcall(eventScene, ["coffer"])
			J.fcall(fix, [0.99])
			L_GameGateRules.resolveEvent("open")
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "coffer"), 1.0])
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "trap"), 1.0])
			J.fcall(eventScene, ["straggler", 3.0])
			J.fcall(fix, [0.5])
			L_GameGateRules.resolveEvent("raise")
			J.fcall(fix, [0.0])
			L_GameRuns.tryRaise(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), (J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")) - 1.0)), "id"))
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "straggler"), 1.0])
			var b = J.fcall(corpse, [{"boss": true, "name": "The Rat King", "base": "The Rat King", "role": "reaper"}])
			J.fcall(raiseScene, [[b], 10.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
			J.fcall(fix, [0.0])
			L_GameRuns.tryRaise((b.get("id") if b is Dictionary else J.g(b, "id")))
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raisedBoss"), 1.0])
			J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
			J.fcall(fix, [0.5])
			if L_GameData.S is Dictionary: L_GameData.S["belt"] = {"hp": 2.0, "mp": 2.0}
			else: J.sk(L_GameData.S, "belt", {"hp": 2.0, "mp": 2.0})
			L_GameGateRules.addDot((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "bleed", 3.0, 3.0)
			L_GameRuns.act("pot:hp")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			L_GameRuns.act("pot:mp")
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "drank"), 2.0])
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cures"), 1.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills", {"spear": 1.0, "chill": 1.0})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 200.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			L_GameRuns.act("sk:spear")
			L_GameRuns.act("sk:chill")
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sk_spear"), 1.0])
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "frozen"), 1.0])
			var v_2 = J.fcall(mkMinion, [{"traits": ["venom"]}])
			if v_2 is Dictionary: v_2["atk"] = 50.0
			else: J.sk(v_2, "atk", 50.0)
			L_GameRuns.act("strike")
			J.fcall(ok, [J.ge(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "poisoned"), 1.0)])
			L_GameRuns.flee()
			var it = J.fcall(give, ["1-wa"])
			L_GameGateRules.sellItem((it.get("u") if it is Dictionary else J.g(it, "u")))
			J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "soldItems"), 1.0])
		J.fcall(test, ["Titles: new deeds are counted as you play", _f25])
		var _f28 = func():
			var _f29 = func():
				var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__4.get("stats") if P__4 is Dictionary else J.g(P__4, "stats")), "strength", 400.0)
				if P__4 is Dictionary: P__4["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__4, "hp", L_GamePlayer.pMax())
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 1.0}])])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id"))
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "flawless"), 1.0])
				J.fcall(fresh, [])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0}])]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 3.0)
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "lastBreath"), 1.0])
				J.fcall(fresh, [])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0}])]])
				L_GameRuns.act("strike")
				J.fcall(eq, [J.g(((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), "lastBreath"), null])
			var _f30 = func():
				J.fcall(earn, ["g2"])
				L_GamePlayer.wearTitle("g2")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
				else: J.sk(L_UiIcons.ui, "tab", "titles")
				var h_3 = J.fcall(renderAll, ["titles"])
				J.fcall(ok, [J.mc_test(_RE1, h_3)])
				J.fcall(ok, [J.mc_test(_RE2, h_3)])
				var _t31 = J.mc_test(_RE3, h_3)
				J.fcall(ok, [(J.mc_test(_RE4, h_3) if (_t31 is Array or _t31 is Dictionary or (_t31 and _t31 == _t31)) else _t31)])
			return J.fcall(J.get_global("steps"), [["flawless clears and last-breath wins are recognised", _f29], ["the Titles page shows every bonus and what you wear", _f30]])
		J.fcall(test, ["Titles: flawless clears and last-breath wins are recognised; the Titles page shows every bonus and what you wear", _f28])
		var _f32 = func():
			var s = J.fcall(richState, [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", null)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 50.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 200.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rewritten", 6.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "longHaul", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sgnCast", 100.0)
			if L_GameData.S is Dictionary: L_GameData.S["runes"] = J.mc_slice(L_GameBuilds.RUNE_IDS)
			else: J.sk(L_GameData.S, "runes", J.mc_slice(L_GameBuilds.RUNE_IDS))
			var _f33 = func(k_2 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("chK_" + J.s(k_2)), 1.0)
				return 1.0
			J.mc_forEach(L_GameKits.KIT_IDS, _f33)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "nameLines", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "nemSlain", 15.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "nemOld", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "paidFull", 1.0)
			var _f34 = func(k_3 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("cur_" + J.s(k_3)), 1.0)
				return 1.0
			J.mc_forEach(["hunger", "mirror", "silent", "long", "thin"], _f34)
			var _f35 = func(_u = null, i = null):
				return {"name": ("N" + J.s(i)), "role": "striker", "day": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = J.call_static("Array", "from", [{"length": 10.0}, _f35])
			else: J.sk(L_GameData.S, "nameLines", J.call_static("Array", "from", [{"length": 10.0}, _f35]))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "actives", 500.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 10.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims", 7.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "cancels", 10.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "master", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "soldTro", 500.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "emp", 25.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "evolved", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "elder", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "ancient", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "eternal", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raidWins", 25.0)
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 30.0}
			else: J.sk(L_GameData.S, "rift", {"best": 30.0})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "armed", 1.0)
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 150.0)
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 10.0
			else: J.sk(L_GameData.S, "ngp", 10.0)
			var _f36 = func(k_4 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("asc_" + J.s(k_4)), 1.0)
				return 1.0
			J.mc_forEach(L_GameAsc.ASC_IDS, _f36)
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["hides", "claws", "regen"]
			else: J.sk(L_GameData.S, "pacts", ["hides", "claws", "regen"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
			var _f37 = func(n_3 = null):
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_3, 2000.0)
				return 2000.0
			J.mc_forEach(L_GamePlayer.allNames(), _f37)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 75.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 500.0)
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 200.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 100.0
			else: J.sk(L_GameData.S, "day", 100.0)
			var i_1 = 0.0
			var _first38 = true
			while true:
				if not _first38:
					i_1 = J.n(i_1) + 1.0
					pass
				_first38 = false
				if not (J.lt(i_1, 6.0)):
					break
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("secret_" + J.s(i_1)), 1.0)
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("nm" + J.s(i_1)), 1.0)
				pass
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "damned3", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "heat2", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "heat1", 1.0)
			var i_2 = 0.0
			var _first39 = true
			while true:
				if not _first39:
					i_2 = J.n(i_2) + 1.0
					pass
				_first39 = false
				if not (J.lt(i_2, 6.0)):
					break
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("clrN" + J.s(i_2)), 25.0)
				pass
			var _f40 = func(m_2 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("cur_" + J.s(m_2)), 1.0)
				return 1.0
			J.mc_forEach(J.call_static("Object", "keys", [L_GameGateRules.MODS]), _f40)
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"twRuns": 50.0, "cursed": 25.0, "shrine": 10.0, "pedlar": 10.0, "coffer": 15.0, "trap": 5.0, "straggler": 10.0, "poisoned": 200.0, "cures": 25.0, "drank": 100.0, "sk_spear": 100.0, "sk_blast": 50.0, "frozen": 50.0, "sk_reap": 100.0, "crits": 1000.0, "flawless": 1.0, "lastBreath": 1.0, "bosses": 25.0, "elites": 100.0, "reforged": 25.0, "soldItems": 100.0, "raisedBoss": 1.0}])
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"flawless": 10.0, "floors": 500.0, "riftRuns": 25.0, "rifts": 50.0, "fused": 10.0, "omenRuns": 1.0, "omenWins": 25.0}])
			var _f41 = func(o = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("om_" + J.s(o)), 1.0)
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("omw_" + J.s(o)), 5.0)
			J.mc_forEach(J.call_static("Object", "keys", [L_GameGateRules.OMENS]), _f41)
			J.sk((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "clears", 100.0)
			if L_GameData.S is Dictionary: L_GameData.S["rec"] = J.call_static("Object", "assign", [((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}), {"fast": {"0": {"t": 16.0, "day": 1.0, "heat": 0.0}}, "streak": {"v": 10.0, "day": 1.0}, "tw10": {"v": 75.0, "day": 1.0}, "ftr": {"v": L_GamePhasesTown.FUSE_TRAITS, "day": 1.0}, "riftF": {"10": {"t": 25.0, "day": 1.0, "d": 10.0}}}])
			else: J.sk(L_GameData.S, "rec", J.call_static("Object", "assign", [((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}), {"fast": {"0": {"t": 16.0, "day": 1.0, "heat": 0.0}}, "streak": {"v": 10.0, "day": 1.0}, "tw10": {"v": 75.0, "day": 1.0}, "ftr": {"v": L_GamePhasesTown.FUSE_TRAITS, "day": 1.0}, "riftF": {"10": {"t": 25.0, "day": 1.0, "d": 10.0}}}]))
			J.sk_acc(L_GameData.S, "gold", 25000.0)
			var _f42 = func(id_1 = null):
				return J.fcall(give, [id_1])
			J.mc_forEach(["u0", "u1", "u2", "u3", "u4", "u5"], _f42)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "fullGear", true)
			J.call_static("Object", "assign", [(L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), {"gold": 50000.0, "items": 200.0, "runs": 100.0, "rooms": 1000.0}])
			var L_ = J.fcall(give, ["4-wa"])
			if L_ is Dictionary: L_["ro"] = [["will", 1.0], ["hp", 9.0], ["crit", 2.0]]
			else: J.sk(L_, "ro", [["will", 1.0], ["hp", 9.0], ["crit", 2.0]])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var _f43 = func(t_4 = null, i_3 = null):
				return J.fcall(mkMinion, [{"traits": [t_4], "stage": (2.0 if J.lt(i_3, 3.0) else 0.0), "lvl": 20.0}])
			J.mc_forEach(L_GameSkillsMarket.TRAIT_IDS, _f43)
			J.fcall(mkMinion, [{"lvl": 50.0}])
			var _f44 = func(r_1 = null):
				return J.fcall(mkMinion, [{"lvl": 30.0, "role": r_1, "stage": 4.0}])
			J.mc_forEach(J.call_static("Object", "keys", [L_GameData.ROLES]), _f44)
			while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
				J.fcall(mkMinion, [{}])
				pass
			var _f45 = func(k_5 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("ks_" + J.s(k_5)), 1.0)
				return 1.0
			J.mc_forEach(L_GameKits.KIT_IDS, _f45)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "weakK", 500.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "defused", 25.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "gcBane", 50.0)
			var i_4 = 0.0
			var _first46 = true
			while true:
				if not _first46:
					i_4 = J.n(i_4) + 1.0
					pass
				_first46 = false
				if not (J.lt(i_4, 10.0)):
					break
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("tf_" + J.s(i_4)), 1.0)
				if J.lt(i_4, 6.0):
					J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("ub_" + J.s(i_4)), 1.0)
					pass
				pass
			if L_GameData.S is Dictionary: L_GameData.S["abbey"] = {"keys": {"deep": 1.0, "secret": 0.0}, "open": 1.0}
			else: J.sk(L_GameData.S, "abbey", {"keys": {"deep": 1.0, "secret": 0.0}, "open": 1.0})
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"scriptor": 1.0, "echoBreak": 1.0, "nm6": 1.0}])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY, 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["endHist"] = [{"k": "closed", "day": 1.0, "cycle": 0.0}, {"k": "kept", "day": 2.0, "cycle": 1.0}]
			else: J.sk(L_GameData.S, "endHist", [{"k": "closed", "day": 1.0, "cycle": 0.0}, {"k": "kept", "day": 2.0, "cycle": 1.0}])
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"expLong": 1.0, "exp_hunt": 10.0, "expClean": 20.0, "rallies": 100.0, "wagerWins": 5.0, "reclaimed": 10.0, "rivalEnded": 1.0, "rivalSpared": 1.0, "arcClean": 1.0, "r5_hon": 1.0, "r5_vesh": 1.0, "r5_ulm": 1.0, "r5_choir": 1.0, "r5_dis": 1.0, "godless": 1.0, "converted": 3.0, "godCalls": 20.0, "sig3_20": 1.0, "weekBests": 10.0, "rb50": 1.0}])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "fr", 4.0)
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"purgeWon": 1.0, "roadNorth": 10.0, "stier5": 2.0, "pyreProof": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["iron"] = true
			else: J.sk(L_GameData.S, "iron", true)
			var _o47 = L_GamePhasesTown.sg()
			var _f48 = func(k_6 = null):
				return [k_6, 1.0]
			var _t49 = J.call_static("Object", "fromEntries", [J.mc_map(L_GameSiege2.WORK_IDS, _f48)])
			if _o47 is Dictionary: _o47["works"] = _t49
			else: J.sk(_o47, "works", _t49)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "mapDug", 100.0)
			var _o50 = L_GameMap.mapSt()
			var _t51 = 300.0
			if _o50 is Dictionary: _o50["steps"] = _t51
			else: J.sk(_o50, "steps", _t51)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "mapFord", 10.0)
			var _f52 = func(id_2 = null):
				var _o53 = J.g(L_GameMap.mapSt(), "seen")
				var _k54 = id_2
				var _t55 = true
				J.si(_o53, _k54, _t55)
			J.mc_forEach(L_GameMap.MAP_IDS, _f52)
			var _o56 = L_GameMap.mapSt()
			var _f57 = func(x_1 = null, i_5 = null):
				return i_5
			var _t58 = J.mc_map(L_GameMap.VALLEY_ROADS, _f57)
			if _o56 is Dictionary: _o56["rw"] = _t58
			else: J.sk(_o56, "rw", _t58)
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Dire Wolf", 30.0)
			L_GameVillages.vilAll()
			var d0 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 100.0
			else: J.sk(L_GameData.S, "day", 100.0)
			var _f59 = func(v_3 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_3), "st", 0.0)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f59)
			L_GamePlayer.checkTitles()
			var _f60 = func(v_4 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_4), "gone", 1.0)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f60)
			L_GamePlayer.checkTitles()
			var _f61 = func(v_5 = null):
				J.del(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_5), "gone")
			J.mc_forEach(L_GameVillages.VIL_IDS, _f61)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = d0
			else: J.sk(L_GameData.S, "day", d0)
			var _f62 = func(v_6 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_6), "st", L_GameVillages.VIL_ALLY)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f62)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "knightJoined", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "shattered", 1.0)
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"form_lich": 1.0, "form_blood": 1.0, "form_colossus": 1.0, "form_saint": 1.0, "form_herald": 1.0, "apo": 1.0}])
			J.call_static("Object", "assign", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), {"constructs": 1.0, "patchwork": 1.0, "heartCores": 1.0, "gatesInOne": 1.0, "consFull": 1.0, "dynasty": 1.0, "retired": 10.0, "gardenRaised": 20.0, "overripe": 1.0, "graftRaised": 10.0, "apprRecruited": 1.0, "apprThree": 1.0, "apprOrdained": 1.0, "bookChanged": 1.0, "apprDefected": 1.0, "seasons": 4.0, "stormWins": 20.0, "snowWins": 10.0, "bloodRaised": 10.0, "nightNames": 1.0, "lanternFull": 1.0, "bossSocket": 1.0, "essence": 500.0, "soKitN": 16.0, "wisps": 10.0, "pitRank0": 1.0, "pitRank1": 1.0, "pitRank2": 1.0, "pitRank3": 1.0, "pitRank4": 1.0, "tourWins": 1.0, "betWins": 20.0, "scars": 1.0, "scar5": 1.0, "scarRit": 1.0, "deaths": 50.0, "cleanThrone": 1.0, "crRepelled": 1.0, "crTen": 1.0, "crDelvers": 1.0, "crypt8": 1.0, "crMirror": 1.0, "crWatch": 10.0, "rsCap_anatomy": 1.0, "rsCap_occult": 1.0, "rsCap_logistics": 1.0, "rsCap_warfare": 1.0, "rsAll": 1.0}])
			L_GamePlayer.checkTitles()
			var _f63 = func(t_5 = null):
				return (not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_5.get("id") if t_5 is Dictionary else J.g(t_5, "id")))))
			var _f64 = func(t_6 = null):
				return (t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id"))
			var miss = J.mc_map(J.mc_filter(L_GamePlayer.TITLES, _f63), _f64)
			J.fcall(eq, [J.mc_join(miss), "", "titles not earned"])
		J.fcall(test, ["Titles: the big deeds unlock", _f32])
		var _f65 = func():
			var _f66 = func(t_7 = null):
				return J.fcall(ok, [(J.gi(L_GamePlayer.TITLE_RARITY, (t_7.get("id") if t_7 is Dictionary else J.g(t_7, "id"))) != null), (J.s((t_7.get("id") if t_7 is Dictionary else J.g(t_7, "id"))) + " has a rarity")])
			J.mc_forEach(L_GamePlayer.TITLES, _f66)
			var r_2 = [null]
			r_2[0] = 0.0
			var _first67 = true
			while true:
				if not _first67:
					r_2[0] = J.n(r_2[0]) + 1.0
					pass
				_first67 = false
				if not (J.lt(r_2[0], 6.0)):
					break
				var _f68 = func(t_8 = null):
					return J.eq((t_8.get("r") if t_8 is Dictionary else J.g(t_8, "r")), r_2[0])
				J.fcall(ok, [J.mc_some(L_GamePlayer.TITLES, _f68), (J.s(J.gi(L_GameData.TIERS, r_2[0])) + " titles exist")])
				pass
			J.fcall(eq, [J.g((L_GamePlayer.TITLE.get("t100") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "t100")), "r"), 4.0])
			J.fcall(eq, [J.g((L_GamePlayer.TITLE.get("tw200") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "tw200")), "r"), 5.0])
			J.fcall(eq, [J.g((L_GamePlayer.TITLE.get("g0") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "g0")), "r"), 0.0])
			J.fcall(ok, [J.ge(J.g(J.g((L_GamePlayer.TITLE.get("tw200") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "tw200")), "b"), "dmgp"), 24.0), "unique: x3"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			var h_4 = J.fcall(renderAll, ["titles"])
			var _t69 = (not J.mc_includes(h_4, "Lord of the Abyss"))
			J.fcall(ok, [((not J.mc_includes(h_4, J.g((L_GamePlayer.TITLE.get("tw200") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "tw200")), "req"))) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69), "hidden"])
			J.fcall(ok, [J.mc_test(_RE5, h_4)])
			J.fcall(ok, [J.mc_includes(h_4, "Ratcatcher"), "common ones show"])
			L_GamePlayer.checkTitles()
			J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "tw200", 1.0)
			J.mcall(L_UiInput.ACTIONS, "ttfam", [L_GameCollection.famOf((L_GamePlayer.TITLE.get("tw200") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "tw200")))])
			h_4 = J.fcall(renderAll, ["earned"])
			J.fcall(ok, [J.mc_includes(h_4, "Lord of the Abyss"), "revealed once earned"])
			J.fcall(ok, [J.mc_test(_RE6, h_4)])
		J.fcall(test, ["Titles: six rarities; rarer ones give bigger bonuses, and Epic and rarer stay hidden until earned", _f65])
		var _f70 = func(n_4 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			var _f71 = func(t_9 = null):
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_9.get("id") if t_9 is Dictionary else J.g(t_9, "id")), 1.0)
				return 1.0
			J.mc_forEach(J.mc_slice(L_GamePlayer.TITLES, 0.0, n_4), _f71)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", null)
		var earnN = _f70
		var _f72 = func():
			var _f73 = func():
				var N = (float(L_GamePlayer.TITLES.size()) if L_GamePlayer.TITLES is Array else J.length_(L_GamePlayer.TITLES))
				J.fcall(eq, [N, 285.0])
				var base = L_GameFaithStory.xb("goldp")
				for _it74 in J.iter([[0.0, 0.0], [9.0, 0.0], [10.0, 1.0], [25.0, 2.0], [99.0, 9.0], [100.0, 10.0], [N, 10.0]]):
					var n_5 = (_it74[0] if _it74 is Array and _it74.size() > 0 else J.gi(_it74, 0.0))
					var b_1 = (_it74[1] if _it74 is Array and _it74.size() > 1 else J.gi(_it74, 1.0))
					J.fcall(earnN, [n_5])
					J.fcall(eq, [L_GamePlayer.titlesGot(), n_5])
					J.fcall(eq, [L_GamePlayer.titleColB(), b_1, (J.s(n_5) + " titles")])
					J.fcall(eq, [L_GameFaithStory.xb("goldp"), J.add(base, b_1), ("goldp at " + J.s(n_5))])
					pass
				J.fcall(earnN, [N])
				J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nonsense", 1.0)
				J.fcall(eq, [L_GamePlayer.titlesGot(), N, "unknown ids do not count"])
				for k_7 in J.iter(["dmgp", "hpp", "drp", "xpp", "crit", "mpow"]):
					J.fcall(eq, [L_GameFaithStory.xb(k_7), 0.0, ("no " + J.s(k_7))])
					pass
				J.fcall(earnN, [0.0])
				J.fcall(eq, [L_GameFaithStory.xb("dmgp"), 0.0])
			var _f75 = func():
				var N_1 = (float(L_GamePlayer.TITLES.size()) if L_GamePlayer.TITLES is Array else J.length_(L_GamePlayer.TITLES))
				var _f76 = func(n_6 = null):
					J.fcall(earnN, [n_6])
					J.fcall(arena, [[J.fcall(foe, [])]])
					var r_3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
					J.fcall(fix, [0.5])
					L_GameSkillsMarket.killLoot(J.fcall(foe, [{"lvl": 400.0, "rankI": 3.0}]), r_3)
					return J.g(r_3, "gold")
				var coin = _f76
				var g0 = J.fcall(coin, [0.0])
				var g10 = J.fcall(coin, [100.0])
				J.fcall(ok, [J.gt(g0, 100.0), ("a sizeable coin: " + J.s(g0))])
				J.fcall(near, [J.div(J.n(g10), J.n(g0)), 1.1, 0.01])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(earnN, [14.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
				else: J.sk(L_UiIcons.ui, "tab", "titles")
				var h_5 = J.fcall(renderAll, ["titles"])
				J.fcall(ok, [J.mc_includes(h_5, (("Collection: 14/" + J.s(N_1)) + " titles &middot; +1% gold from kills &middot; next at 20")), "tab line"])
				J.fcall(ok, [(J.mc_indexOf(h_5, "tt-col") < J.mc_indexOf(h_5, "tt-filter")), "at the top"])
				J.fcall(earnN, [N_1])
				J.fcall(ok, [J.mc_includes(J.fcall(renderAll, ["all titles"]), (((("Collection: " + J.s(N_1)) + "/") + J.s(N_1)) + " titles &middot; +10% gold from kills &middot; full bonus"))])
				J.fcall(earnN, [0.0])
				J.fcall(ok, [J.mc_includes(J.fcall(renderAll, ["no titles"]), (("Collection: 0/" + J.s(N_1)) + " titles &middot; +0% gold from kills &middot; next at 10"))])
				J.fcall(earnN, [25.0])
				var _t77 = J.mc_test(_RE7, J.fcall(cdx, ["titles"]))
				J.fcall(ok, [(J.mc_includes(J.fcall(cdx, ["titles"]), (("Collection: 25/" + J.s(N_1)) + " titles &middot; +2% gold from kills &middot; next at 30")) if (_t77 is Array or _t77 is Dictionary or (_t77 and _t77 == _t77)) else _t77), "Codex"])
				J.fcall(eq, [L_UiView.trText("Collection: 14/122 titles · +1% gold from kills · next at 20"), "Koleksiyon: 14/122 unvan · +%1 öldürmeden altın · sonraki: 20"])
				J.fcall(ok, [(not J.eq(L_UiView.trText("full bonus"), "full bonus"))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				J.fcall(ok, [L_GamePlayer.startNGP()])
				J.fcall(eq, [L_GamePlayer.titlesGot(), 25.0, "titles kept through New Game+"])
				J.fcall(eq, [L_GamePlayer.titleColB(), 2.0])
			return J.fcall(J.get_global("steps"), [["+1% gold from kills per 10 titles earned, capped at +10%, and nothing else", _f73], ["it adds to gold from a kill, survives New Game+, and the tab and Codex say so", _f75]])
		J.fcall(test, ["Titles collection: +1% gold from kills per 10 titles earned, capped at +10%, and nothing else (and 1 more)", _f72])
		var _f78 = func():
			var ids = ["x_clr100", "x_allgates", "x_swift", "x_flaw10", "x_streak10", "x_tw10", "x_floors500", "x_abyss", "x_rift25", "x_rift50", "x_riftfast", "x_fuse10", "x_ftr", "x_mlv50", "x_omen1", "x_omen25", "x_omenall", "x_eclipse", "x_mastered25", "x_ledger10", "x_relics", "x_hoard", "x_titles50", "x_titles100"]
			var _f79 = func(id_3 = null):
				var t_10 = J.gi(L_GamePlayer.TITLE, id_3)
				J.fcall(ok, [t_10, id_3])
				J.fcall(ok, [(not J.eq(L_UiView.trText((t_10.get("name") if t_10 is Dictionary else J.g(t_10, "name"))), (t_10.get("name") if t_10 is Dictionary else J.g(t_10, "name")))), (J.s(id_3) + " name in Turkish")])
				J.fcall(ok, [(not J.eq(L_UiView.trText(J.mc_replace(J.g(t_10, "req"), _RE8, "")), J.mc_replace(J.g(t_10, "req"), _RE8, ""))), ((J.s(id_3) + " req in Turkish: ") + J.s(J.g(t_10, "req")))])
				J.fcall(ok, [(J.gi(L_GamePlayer.TITLE_RARITY, id_3) != null)])
			J.mc_forEach(ids, _f79)
			L_GamePlayer.checkTitles()
			var _f80 = func(id_4 = null):
				return J.fcall(ok, [(not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id_4))), (J.s(id_4) + " not on a new game")])
			J.mc_forEach(ids, _f80)
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "ashfall"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "ashfall"})
			J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])]])
			L_GameRuns.roomWon()
			L_GameRuns.returnTown()
			J.fcall(eq, [L_GamePlayer.T_("omenRuns"), 1.0])
			J.fcall(eq, [L_GamePlayer.T_("om_ashfall"), 1.0])
			L_GamePlayer.checkTitles()
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "x_omen1"), "Omen-Born"])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			J.fcall(arena, [[J.fcall(foe, [])]])
			L_GameRuns.flee()
			J.fcall(eq, [L_GamePlayer.T_("omenRuns"), 1.0, "no omen, no count"])
			var _f81 = func(o_1 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("om_" + J.s(o_1)), 1.0)
			J.mc_forEach(J.call_static("Object", "keys", [L_GameGateRules.OMENS]), _f81)
			L_GamePlayer.checkTitles()
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "x_omenall"), "every omen, whatever omens exist"])
			J.fcall(ok, [(J.mc_test(_RE9, J.g((L_GamePlayer.TITLE.get("x_eclipse") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "x_eclipse")), "req")) if J.t((L_GameGateRules.OMENS.get("eclipse") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "eclipse"))) else (L_GameGateRules.OMENS.get("eclipse") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "eclipse"))), "the stated requirement is the real one"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "omw_eclipse", 4.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok, [(not J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "x_eclipse"))), "4 is not enough"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "omw_eclipse", 5.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "x_eclipse"), "Lord of the Eclipse"])
			if L_GameData.S is Dictionary: L_GameData.S["rec"] = ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {})
			else: J.sk(L_GameData.S, "rec", ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}))
			J.sk((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "ftr", {"v": L_GamePhasesTown.FUSE_TRAITS, "day": 1.0})
			L_GamePlayer.checkTitles()
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "x_ftr")])
			J.fcall(ok, [J.mc_includes(J.g((L_GamePlayer.TITLE.get("x_ftr") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "x_ftr")), "req"), J.s(L_GamePhasesTown.FUSE_TRAITS))])
			for id_5 in J.iter(ids):
				J.fcall(ok, [(J.length_(J.call_static("Object", "keys", [J.g(J.gi(L_GamePlayer.TITLE, id_5), "b")])) if J.t(J.g(J.gi(L_GamePlayer.TITLE, id_5), "b")) else J.g(J.gi(L_GamePlayer.TITLE, id_5), "b")), (J.s(id_5) + " bonus")])
				pass
		J.fcall(test, ["Titles: the new gate, Tower, Rift, army, omen and collection titles unlock and read in Turkish", _f78])
	J.fcall(_f1, [])
	var _f82 = func():
		var _d83 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d83.get("test") if _d83 is Dictionary else J.g(_d83, "test"))
		var ok_1 = (_d83.get("ok") if _d83 is Dictionary else J.g(_d83, "ok"))
		var eq_1 = (_d83.get("eq") if _d83 is Dictionary else J.g(_d83, "eq"))
		var near_1 = (_d83.get("near") if _d83 is Dictionary else J.g(_d83, "near"))
		var fix_1 = (_d83.get("fix") if _d83 is Dictionary else J.g(_d83, "fix"))
		var fresh_1 = (_d83.get("fresh") if _d83 is Dictionary else J.g(_d83, "fresh"))
		var setLvl_1 = (_d83.get("setLvl") if _d83 is Dictionary else J.g(_d83, "setLvl"))
		var foe_1 = (_d83.get("foe") if _d83 is Dictionary else J.g(_d83, "foe"))
		var arena_1 = (_d83.get("arena") if _d83 is Dictionary else J.g(_d83, "arena"))
		var mkMinion_1 = (_d83.get("mkMinion") if _d83 is Dictionary else J.g(_d83, "mkMinion"))
		var give_1 = (_d83.get("give") if _d83 is Dictionary else J.g(_d83, "give"))
		var renderAll_1 = (_d83.get("renderAll") if _d83 is Dictionary else J.g(_d83, "renderAll"))
		var cdx_1 = (_d83.get("cdx") if _d83 is Dictionary else J.g(_d83, "cdx"))
		var invariants_1 = (_d83.get("invariants") if _d83 is Dictionary else J.g(_d83, "invariants"))
		var _f84 = func(s_1 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs85 = J.exc_save()
			var _rv86 = L_UiView.trText(s_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv86
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs85)
		var tr = _f84
		var _f87 = func(n_7 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else {}))
			var i_6 = 0.0
			for t_11 in J.iter(L_GamePlayer.TITLES):
				if J.ge(i_6, n_7):
					break
					pass
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_11.get("id") if t_11 is Dictionary else J.g(t_11, "id")), 1.0)
				i_6 = J.n(i_6) + 1.0
				pass
		var earnN_1 = _f87
		var _f88 = func(f = null, skip = null):
			var _f89 = func(t_12 = null):
				var _t90 = J.eq(L_GameCollection.famOf(t_12), f)
				return ((not J.eq((t_12.get("id") if t_12 is Dictionary else J.g(t_12, "id")), skip)) if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else _t90)
			return J.g(J.mc_find(L_GamePlayer.TITLES, _f89), "id")
		var firstOf = _f88
		var _f91 = func():
			for t_13 in J.iter(L_GamePlayer.TITLES):
				J.fcall(ok_1, [J.gi(L_GameCollection.FAMS, L_GameCollection.famOf(t_13)), ("family for " + J.s((t_13.get("id") if t_13 is Dictionary else J.g(t_13, "id"))))])
				pass
			for f_1 in J.iter(L_GameCollection.FAM_IDS):
				var _f92 = func(t_14 = null):
					return J.eq(L_GameCollection.famOf(t_14), f_1)
				J.fcall(ok_1, [J.mc_some(L_GamePlayer.TITLES, _f92), ("titles in " + J.s(f_1))])
				pass
			J.fcall(eq_1, [L_GameCollection.titleGate((L_GamePlayer.TITLE.get("g2") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "g2"))), 2.0])
			J.fcall(eq_1, [L_GameCollection.titleGate((L_GamePlayer.TITLE.get("nm4") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "nm4"))), 4.0])
			J.fcall(eq_1, [L_GameCollection.titleGate((L_GamePlayer.TITLE.get("d_raise1") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_raise1"))), null])
			J.fcall(eq_1, [L_GameCollection.famOf((L_GamePlayer.TITLE.get("t10") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "t10"))), "endless"])
			J.fcall(eq_1, [L_GameCollection.famOf((L_GamePlayer.TITLE.get("c_fury") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "c_fury"))), "gate"])
			J.fcall(eq_1, [L_GameCollection.famOf((L_GamePlayer.TITLE.get("e_shrine") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "e_shrine"))), "faith"])
		J.fcall(test_1, ["Collection: every title has one of the ten families; gate titles know their gate", _f91])
		var _f93 = func():
			J.fcall(fresh_1, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.fcall(eq_1, [L_GameCollection.inscSlots(), 0.0])
			var a_1 = J.fcall(firstOf, ["army"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), a_1, 1.0)
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe(a_1))), "no slot below 40"])
			J.fcall(earnN_1, [40.0])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), a_1, 1.0)
			J.fcall(eq_1, [L_GameCollection.inscSlots(), 1.0])
			J.fcall(ok_1, [L_GameCollection.titleInscribe(a_1)])
			J.fcall(eq_1, [J.mc_join((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))), a_1])
			var h_6 = J.fcall(firstOf, ["hero"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), h_6, 1.0)
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe(h_6))), "one slot"])
			J.fcall(ok_1, [J.mc_test(_RE10, L_GameCollection.inscWhy(h_6))])
			J.fcall(earnN_1, [120.0])
			J.fcall(eq_1, [L_GameCollection.inscSlots(), 3.0])
			var a2 = J.fcall(firstOf, ["army", a_1])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), a2, 1.0)
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe(a2))), "one a family"])
			J.fcall(ok_1, [J.mc_test(_RE11, L_GameCollection.inscWhy(a2))])
			J.fcall(ok_1, [L_GameCollection.titleInscribe(h_6)])
			var e_1 = J.fcall(firstOf, ["endless"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), e_1, 1.0)
			J.fcall(ok_1, [L_GameCollection.titleInscribe(e_1)])
			J.fcall(eq_1, [J.length_(L_GameCollection.inscList()), 3.0])
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe(J.fcall(firstOf, ["town"])))), "three at most"])
			J.fcall(ok_1, [L_GameCollection.titleInscribe(a_1), "erase"])
			J.fcall(eq_1, [J.length_(L_GameCollection.inscList()), 2.0])
			J.del(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "zz")
			var _f94 = func(t_15 = null):
				return (not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_15.get("id") if t_15 is Dictionary else J.g(t_15, "id")))))
			var lock = J.mc_find(L_GamePlayer.TITLES, _f94)
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe((lock.get("id") if lock is Dictionary else J.g(lock, "id"))))), "not earned"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok_1, [(not J.t(L_GameCollection.titleInscribe(J.fcall(firstOf, ["town"]))))])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_1, [J.mc_join((g_1.get("insc") if g_1 is Dictionary else J.g(g_1, "insc"))), J.mc_join((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))), "kept by a save"])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["insc"] = [h_6, h_6, "nope", a_1, a2]
			else: J.sk(bad, "insc", [h_6, h_6, "nope", a_1, a2])
			var n_8 = L_GamePlayer.normalizeSave(bad)
			J.fcall(eq_1, [J.mc_join((n_8.get("insc") if n_8 is Dictionary else J.g(n_8, "insc"))), J.mc_join([h_6, a_1]), "duplicates, unknowns and a second of a family dropped"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_1, [L_GamePlayer.startNGP(null, [])])
			J.fcall(eq_1, [J.length_((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))), 2.0, "New Game+ keeps inscriptions"])
			J.fcall(invariants_1, ["insc"])
		J.fcall(test_1, ["Inscriptions: slots at 40, 80 and 120 titles; earned only; one a family; erase frees the slot; in town", _f93])
		var _f95 = func():
			J.fcall(fresh_1, [20.0])
			J.fcall(earnN_1, [120.0])
			var _f96 = func(f_2 = null):
				if L_GameData.S is Dictionary: L_GameData.S["insc"] = [J.fcall(firstOf, [f_2])]
				else: J.sk(L_GameData.S, "insc", [J.fcall(firstOf, [f_2])])
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), J.gi((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), 0.0), 1.0)
			var on = _f96
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = []
			else: J.sk(L_GameData.S, "insc", [])
			var m_3 = J.fcall(mkMinion_1, [{"lvl": 20.0}])
			L_GamePlayer.syncArmy()
			var hp0 = (m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))
			J.fcall(on, ["army"])
			L_GamePlayer.syncArmy()
			J.fcall(ok_1, [J.gt((m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp")), hp0), "army max HP"])
			J.fcall(near_1, [J.div(J.n((m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))), J.n(hp0)), 1.01, 0.006])
			J.fcall(on, ["town"])
			var bc = L_GamePhasesTown.buildCost("crypt")
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = []
			else: J.sk(L_GameData.S, "insc", [])
			var bc0 = L_GamePhasesTown.buildCost("crypt")
			J.fcall(eq_1, [(bc[0] if bc is Array and bc.size() > 0 else J.gi(bc, 0.0)), J.m_round((J.n((bc0[0] if bc0 is Array and bc0.size() > 0 else J.gi(bc0, 0.0))) * 0.98)), "buildings 2% cheaper"])
			var cs = {"lvl": 20.0, "rankI": 0.0, "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker"}
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = []
			else: J.sk(L_GameData.S, "insc", [])
			var r0 = L_GameRuns.raiseChance(cs)
			J.fcall(on, ["raise"])
			J.fcall(ok_1, [J.ge(L_GameRuns.raiseChance(cs), r0), "raise chance"])
			var _f97 = func(t_16 = null):
				var _t98 = J.eq(L_GameCollection.famOf(t_16), "gate")
				return (J.eq(L_GameCollection.titleGate(t_16), 0.0) if (_t98 is Array or _t98 is Dictionary or (_t98 and _t98 == _t98)) else _t98)
			var gt = J.g(J.mc_find(L_GamePlayer.TITLES, _f97), "id")
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = [gt]
			else: J.sk(L_GameData.S, "insc", [gt])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), gt, 1.0)
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 0.0)
			J.fcall(near_1, [L_GameCollection.inscDmgK(), 1.01, 1.0e-9, "its gate"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 1.0)
			J.fcall(eq_1, [L_GameCollection.inscDmgK(), 1.0, "not another gate"])
			J.fcall(on, ["endless"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 10.0)
			J.fcall(near_1, [L_GameCollection.inscDmgK(), 1.01, 1.0e-9, "the Tower"])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")
			J.fcall(eq_1, [L_GameCollection.inscDmgK(), 1.0])
			J.fcall(on, ["rival"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", 1.0)
			J.fcall(near_1, [L_GameCollection.inscDmgK(), 1.02, 1.0e-9, "sieges"])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")
			J.fcall(on, ["story"])
			J.fcall(eq_1, [L_GameCollection.inscBossXp({"boss": true}), 1.02])
			J.fcall(eq_1, [L_GameCollection.inscBossXp({}), 1.0])
			J.fcall(on, ["secrets"])
			J.fcall(eq_1, [L_GameCollection.inscDrop(), 1.01])
			J.fcall(on, ["faith"])
			J.fcall(eq_1, [L_GameCollection.inscFaith(), 1.05])
			J.fcall(on, ["hero"])
			J.fcall(eq_1, [L_GameCollection.inscHero(), 1.01])
			L_GameCollection.INSC_ON = false
			J.fcall(eq_1, [L_GameCollection.inscHero(), 1.0, "the bot's off-switch"])
			L_GameCollection.INSC_ON = true
		J.fcall(test_1, ["Inscriptions: each family perk applies where its rule lives, and only once", _f95])
		var _f99 = func():
			J.fcall(fresh_1, [10.0])
			var _f100 = func(_u_1 = null, i_7 = null):
				return {"nick": ("N" + J.s(i_7)), "name": "Tunnel Rat", "kind": "Tunnel Rat", "rk": 0.0, "st": 0.0, "lvl": 1.0, "day": 1.0, "tr": [], "role": "striker"}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": 100.0}, _f100])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": 100.0}, _f100]))
			var e_2 = {"hs": 0.0}
			var hc0 = L_GamePhasesTown.headCost(e_2)
			L_GamePlayer.checkTitles()
			J.fcall(eq_1, [L_GameCollection.msAt("mem"), 2.0, "50 and 100 names"])
			J.fcall(eq_1, [L_GamePhasesTown.headCost(e_2), J.m_round((J.n(hc0) * 0.9)), "headstones 10% cheaper"])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = []
			else: J.sk(L_GameData.S, "memorial", [])
			L_GamePlayer.checkTitles()
			J.fcall(eq_1, [L_GameCollection.msAt("mem"), 2.0, "kept when the list shrinks"])
			if L_GameData.S is Dictionary: L_GameData.S["pages"] = 20.0
			else: J.sk(L_GameData.S, "pages", 20.0)
			L_GamePlayer.checkTitles()
			J.fcall(eq_1, [L_GameCollection.msAt("pages"), 2.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.fcall(earnN_1, [50.0])
			J.fcall(ok_1, [L_GameCollection.hintsOn(), "hints from 50 titles with the Pages milestone"])
			var b0 = L_GameData.bagMax()
			var i_8 = [null]
			i_8[0] = 0.0
			var _first101 = true
			while true:
				if not _first101:
					i_8[0] = J.n(i_8[0]) + 1.0
					pass
				_first101 = false
				if not (J.lt(i_8[0], 4.0)):
					break
				var _f102 = func(d = null):
					var _t103 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t(J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), i_8[0])) else J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), i_8[0]))
					return ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t(((not J.t((d.get("rival") if d is Dictionary else J.g(d, "rival")))) if (_t103 is Array or _t103 is Dictionary or (_t103 and _t103 == _t103)) else _t103)) else ((not J.t((d.get("rival") if d is Dictionary else J.g(d, "rival")))) if (_t103 is Array or _t103 is Dictionary or (_t103 and _t103 == _t103)) else _t103))
				for d_1 in J.iter(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f102)):
					J.fcall(give_1, [(d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id"))])
					pass
				pass
			J.sk((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "sets", 0.0)
			L_GamePlayer.checkTitles()
			J.fcall(eq_1, [L_GameCollection.msAt("sets"), 2.0])
			J.fcall(eq_1, [L_GameData.bagMax(), J.add(b0, L_GameData.BAG_STEP), "a bag row"])
			var _f104 = func(id_6 = null):
				return J.fcall(give_1, [id_6])
			J.mc_forEach(["u0", "u1", "u2", "u3", "u4", "u5"], _f104)
			L_GamePlayer.checkTitles()
			J.fcall(eq_1, [L_GameCollection.msAt("uq"), 1.0])
			J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "u")), 6.0])
			J.sk((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "tro", 2.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
			else: J.sk(L_GameData.S, "day", 8.0)
			J.fcall(ok_1, [L_GameTown2.freeBrew(), "a free brew this week"])
			L_GameCollection.collBrewUse()
			J.fcall(ok_1, [(not J.t(L_GameTown2.freeBrew())), "once a week"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 15.0
			else: J.sk(L_GameData.S, "day", 15.0)
			J.fcall(ok_1, [L_GameTown2.freeBrew(), "and next week"])
			var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [(g_2.get("coll") if g_2 is Dictionary else J.g(g_2, "coll"))]), J.call_static("JSON", "stringify", [(L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))]), "kept by a save"])
			var bad_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad_1 is Dictionary: bad_1["coll"] = {"mem": 9.0, "u": ["u0", "u0", "x"], "zz": 1.0}
			else: J.sk(bad_1, "coll", {"mem": 9.0, "u": ["u0", "u0", "x"], "zz": 1.0})
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [J.g(L_GamePlayer.normalizeSave(bad_1), "coll")]), J.call_static("JSON", "stringify", [{"mem": 3.0, "u": ["u0"]}])])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_1, [L_GamePlayer.startNGP(null, [])])
			J.fcall(eq_1, [L_GameCollection.msAt("mem"), 2.0, "New Game+ keeps milestones"])
			J.fcall(invariants_1, ["coll"])
		J.fcall(test_1, ["Milestones: pay once at their steps, never lost; the middle steps ease a rule", _f99])
		var _f105 = func():
			J.fcall(fresh_1, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			var _f106 = func(t_17 = null):
				return J.ge((t_17.get("r") if t_17 is Dictionary else J.g(t_17, "r")), L_GamePlayer.HIDDEN_FROM)
			var hid = J.mc_find(L_GamePlayer.TITLES, _f106)
			var h_7 = J.fcall(renderAll_1, ["no hints"])
			J.fcall(ok_1, [(not J.mc_test(_RE12, h_7))])
			J.fcall(earnN_1, [101.0])
			J.del(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (hid.get("id") if hid is Dictionary else J.g(hid, "id")))
			J.fcall(ok_1, [L_GameCollection.hintsOn()])
			h_7 = J.fcall(renderAll_1, ["hints"])
			J.fcall(ok_1, [J.mc_test(_RE13, h_7)])
			var m_4 = L_GameCollection.titleHint(hid)
			J.fcall(ok_1, [(J.mc_includes(m_4, "…") if J.t((not J.eq(m_4, J.g(hid, "req")))) else (not J.eq(m_4, J.g(hid, "req")))), ("masked: " + J.s(m_4))])
		J.fcall(test_1, ["Hidden titles: a masked hint after 100 titles, none before", _f105])
		var _f107 = func():
			J.fcall(fresh_1, [10.0])
			J.fcall(earnN_1, [120.0])
			var a_2 = J.fcall(firstOf, ["army"])
			L_GameCollection.titleInscribe(a_2)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			var h_8 = J.fcall(renderAll_1, ["coll"])
			var _t108 = J.mc_test(_RE4, h_8)
			var _t109 = (J.mc_test(_RE14, h_8) if (_t108 is Array or _t108 is Dictionary or (_t108 and _t108 == _t108)) else _t108)
			J.fcall(ok_1, [(J.mc_test(_RE3, h_8) if (_t109 is Array or _t109 is Dictionary or (_t109 and _t109 == _t109)) else _t109), "titles"])
			J.fcall(ok_1, [J.mc_includes(h_8, "insc-l"), "the hero card"])
			J.mcall(L_UiInput.ACTIONS, "collsub", ["ms"])
			h_8 = J.fcall(renderAll_1, ["ms"])
			var _t110 = J.mc_test(_RE15, h_8)
			J.fcall(ok_1, [(J.mc_test(_RE16, h_8) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110)])
			J.mcall(L_UiInput.ACTIONS, "collsub", ["tt"])
			var cx = J.fcall(cdx_1, ["collection"])
			var _t111 = J.mc_test(_RE17, cx)
			J.fcall(ok_1, [(J.mc_test(_RE15, cx) if (_t111 is Array or _t111 is Dictionary or (_t111 and _t111 == _t111)) else _t111)])
			var _f112 = func(s_2 = null):
				var _f113 = func(x_2 = null):
					return J.mc_trim(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(x_2, J.re("&middot;", "g"), "·"), J.re("&#39;", "g"), "'"), J.re("&amp;", "g"), "&"), J.re("&[a-z#0-9]+;", "gi"), " "))
				var _f114 = func(x_3 = null):
					return J.mc_test(_RE18, x_3)
				return J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(s_2, J.re("<[^>]+>", "g"), "\u0001"), "\u0001"), _f113), _f114)
			var strip = _f112
			var _f115 = func(t_18 = null):
				return (t_18.get("name") if t_18 is Dictionary else J.g(t_18, "name"))
			var _f116 = func(k_8 = null):
				var _f117 = func(c_1 = null):
					return (c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name"))
				return J.mc_map(J.call_static("Object", "values", [J.gi(L_GameCollection.COS, k_8)]), _f117)
			var names = J.new_obj("Set", [J.mcall(J.mc_map(L_GamePlayer.TITLES, _f115), "concat", J.concat_all([[L_GameData.TIERS], J.to_array(J.mc_map(L_GameCollection.COS_KIND_IDS, _f116))]))])
			var _f118 = func(f_3 = null):
				return J.g(J.gi(L_GameCollection.FAMS, f_3), "name")
			var _f119 = func(f_4 = null):
				return J.g(J.gi(L_GameCollection.FAMS, f_4), "perk")
			var _f120 = func(k_9 = null):
				return J.g(J.gi(L_GameCollection.MILESTONES, k_9), "name")
			var _f121 = func(k_10 = null):
				return J.g(J.gi(L_GameCollection.MILESTONES, k_10), "unit")
			var _f122 = func(k_11 = null):
				return J.g(J.gi(L_GameCollection.MILESTONES, k_11), "rew")
			var lines = J.mc_concat(J.fcall(strip, [J.add(J.add(L_UiLedger.inscHTML(), L_UiLedger.milestonesHTML()), L_UiCodex.codexSection("collection"))]), J.mc_map(L_GameCollection.FAM_IDS, _f118), J.mc_map(L_GameCollection.FAM_IDS, _f119), J.mc_map(L_GameCollection.MS_IDS, _f120), J.mc_map(L_GameCollection.MS_IDS, _f121), J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(L_GameCollection.MS_IDS, _f122))])))
			for s_3 in J.iter(lines):
				if not J.mc_has(names, s_3):
					var _t123 = (not J.eq(J.fcall(tr, [s_3]), s_3))
					J.fcall(ok_1, [(_t123 if (_t123 is Array or _t123 is Dictionary or (_t123 and _t123 == _t123)) else J.mc_test(_RE19, s_3)), ("Turkish: " + J.s(s_3))])
					pass
				pass
		J.fcall(test_1, ["Collection on screen: titles by family with inscriptions, milestones, the hero card, the Codex; Turkish", _f107])
	J.fcall(_f82, [])
	var _f124 = func():
		var _d125 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d125.get("test") if _d125 is Dictionary else J.g(_d125, "test"))
		var ok_2 = (_d125.get("ok") if _d125 is Dictionary else J.g(_d125, "ok"))
		var eq_2 = (_d125.get("eq") if _d125 is Dictionary else J.g(_d125, "eq"))
		var fix_2 = (_d125.get("fix") if _d125 is Dictionary else J.g(_d125, "fix"))
		var fresh_2 = (_d125.get("fresh") if _d125 is Dictionary else J.g(_d125, "fresh"))
		var setLvl_2 = (_d125.get("setLvl") if _d125 is Dictionary else J.g(_d125, "setLvl"))
		var foe_2 = (_d125.get("foe") if _d125 is Dictionary else J.g(_d125, "foe"))
		var arena_2 = (_d125.get("arena") if _d125 is Dictionary else J.g(_d125, "arena"))
		var renderAll_2 = (_d125.get("renderAll") if _d125 is Dictionary else J.g(_d125, "renderAll"))
		var cdx_2 = (_d125.get("cdx") if _d125 is Dictionary else J.g(_d125, "cdx"))
		var invariants_2 = (_d125.get("invariants") if _d125 is Dictionary else J.g(_d125, "invariants"))
		var _f126 = func(s_4 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs127 = J.exc_save()
			var _rv128 = L_UiView.trText(s_4)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv128
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs127)
		var tr_1 = _f126
		var _f129 = func(f_5 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else {}))
			for t_19 in J.iter(L_GamePlayer.TITLES):
				if J.eq(L_GameCollection.famOf(t_19), f_5):
					J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_19.get("id") if t_19 is Dictionary else J.g(t_19, "id")), 1.0)
					pass
				pass
		var famAll = _f129
		var _f130 = func():
			J.fcall(eq_2, [L_GameCollection.cosTotal(), 28.0])
			for k_12 in J.iter(L_GameCollection.COS_KIND_IDS):
				for id_7 in J.keys(J.gi(L_GameCollection.COS, k_12)):
					var _d131 = J.g(J.gi(J.gi(L_GameCollection.COS, k_12), id_7), "src")
					var w = (_d131[0] if _d131 is Array and _d131.size() > 0 else J.gi(_d131, 0.0))
					var a_3 = (_d131[1] if _d131 is Array and _d131.size() > 1 else J.gi(_d131, 1.0))
					var b_2 = (_d131[2] if _d131 is Array and _d131.size() > 2 else J.gi(_d131, 2.0))
					var _t134 = null
					if (w is String and w == "fam"):
						_t134 = (not not J.t(J.gi(L_GameCollection.FAMS, a_3)))
					else:
						_t134 = ((((not not J.t(J.gi(L_GameCollection.MILESTONES, a_3))) and J.ge(b_2, 1.0)) and J.le(b_2, 3.0)) if (w is String and w == "ms") else ((not not J.t(J.gi(L_GamePlayer.TITLE, a_3))) if (w is String and w == "title") else false))
					J.fcall(ok_2, [_t134, ((("source of " + J.s(k_12)) + " ") + J.s(id_7))])
					J.fcall(ok_2, [(J.length_(L_GameCollection.cosSrc(k_12, id_7)) > 4.0)])
					pass
				pass
			for m_5 in J.iter(L_GameCollection.MS_IDS):
				var r_4 = J.g(J.gi(L_GameCollection.MILESTONES, m_5), "rew")
				var _t135 = J.mc_test(_RE20, (r_4[0] if r_4 is Array and r_4.size() > 0 else J.gi(r_4, 0.0)))
				var _t136 = (J.mc_test(_RE20, (r_4[2] if r_4 is Array and r_4.size() > 2 else J.gi(r_4, 2.0))) if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else _t135)
				J.fcall(ok_2, [((not J.mc_test(_RE20, (r_4[1] if r_4 is Array and r_4.size() > 1 else J.gi(r_4, 1.0)))) if (_t136 is Array or _t136 is Dictionary or (_t136 and _t136 == _t136)) else _t136), ("named: " + J.mc_join(r_4, " / "))])
				pass
			J.fcall(eq_2, [J.gi(J.g((L_GameCollection.MILESTONES.get("ledger") if L_GameCollection.MILESTONES is Dictionary else J.g(L_GameCollection.MILESTONES, "ledger")), "rew"), 0.0), "the Bone banner"])
			J.fcall(eq_2, [J.gi(J.g((L_GameCollection.MILESTONES.get("sets") if L_GameCollection.MILESTONES is Dictionary else J.g(L_GameCollection.MILESTONES, "sets")), "rew"), 0.0), "the Rat Warren night backdrop"])
			J.fcall(fresh_2, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.fcall(eq_2, [L_GameCollection.cosCount(), 0.0])
			J.fcall(ok_2, [(not J.t(L_GameCollection.cosOwned("robe", "drowned")))])
			J.fcall(famAll, ["raise"])
			J.fcall(ok_2, [L_GameCollection.famDone("raise")])
			J.fcall(ok_2, [L_GameCollection.cosOwned("robe", "drowned"), "a finished family"])
			J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm2", 1.0)
			J.fcall(ok_2, [L_GameCollection.cosOwned("stage", "g2"), "a title"])
			if L_GameData.S is Dictionary: L_GameData.S["coll"] = {"mem": 1.0}
			else: J.sk(L_GameData.S, "coll", {"mem": 1.0})
			J.fcall(ok_2, [L_GameCollection.cosOwned("robe", "gravecloth"), "a milestone step"])
			J.fcall(ok_2, [(not J.t(L_GameCollection.cosOwned("cover", "skin"))), "not its last step"])
			var _t137 = (not J.t(L_GameCollection.cosOwned("robe", "nope")))
			J.fcall(ok_2, [((not J.t(L_GameCollection.cosOwned("hat", "x"))) if (_t137 is Array or _t137 is Dictionary or (_t137 and _t137 == _t137)) else _t137), "unknown looks"])
			J.fcall(eq_2, [L_GameCollection.cosCount(), 3.0])
		J.fcall(test_2, ["Cosmetics: 28 looks, each from a family, a milestone step or a title; milestones name theirs", _f130])
		var _f138 = func():
			J.fcall(fresh_2, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.fcall(famAll, ["raise"])
			J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm2", 1.0)
			J.fcall(ok_2, [(not J.t(L_GameCollection.cosWear("robe", "iron"))), "locked"])
			J.fcall(ok_2, [(not J.t((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))))])
			J.fcall(ok_2, [(not J.t(L_GameCollection.cosWear("hat", "x"))), "unknown kind"])
			J.fcall(ok_2, [L_GameCollection.cosWear("robe", "drowned")])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), "drowned"])
			J.fcall(ok_2, [L_GameCollection.cosWear("stage", "g2")])
			J.fcall(eq_2, [L_GameCollection.cosOf("stage"), "g2"])
			J.fcall(ok_2, [L_GameCollection.cosWear("robe", "drowned")])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), null, "wearing it again takes it off"])
			J.fcall(ok_2, [L_GameCollection.cosWear("robe", "drowned")])
			J.fcall(ok_2, [L_GameCollection.cosWear("robe", null)])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), null, "the plain look"])
			J.fcall(ok_2, [L_GameCollection.cosWear("robe", "drowned")])
			var g_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [(g_3.get("cos") if g_3 is Dictionary else J.g(g_3, "cos"))]), J.call_static("JSON", "stringify", [(L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))]), "kept by a save"])
			var bad_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad_2 is Dictionary: bad_2["cos"] = {"robe": "drowned", "staff": 7.0, "banner": "nope", "hat": "x", "cover": "iron"}
			else: J.sk(bad_2, "cos", {"robe": "drowned", "staff": 7.0, "banner": "nope", "hat": "x", "cover": "iron"})
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [J.g(L_GamePlayer.normalizeSave(bad_2), "cos")]), J.call_static("JSON", "stringify", [{"robe": "drowned", "cover": "iron"}]), "unknown dropped, unowned kept for later"])
			if bad_2 is Dictionary: bad_2["cos"] = "junk"
			else: J.sk(bad_2, "cos", "junk")
			J.fcall(ok_2, [(not J.has_key(L_GamePlayer.normalizeSave(bad_2), "cos")), "junk dropped"])
			var _f139 = func(t_20 = null):
				return J.eq(L_GameCollection.famOf(t_20), "raise")
			J.del(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), J.g(J.mc_find(L_GamePlayer.TITLES, _f139), "id"))
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), null, "a look no longer owned is not worn"])
			J.fcall(famAll, ["raise"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_2, [L_GamePlayer.startNGP(null, [])])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), "drowned", "New Game+ keeps the worn look"])
			J.fcall(invariants_2, ["cos"])
		J.fcall(test_2, ["Cosmetics: wear what you own, toggle off, plain again; locked looks refused; saves and New Game+", _f138])
		var _f140 = func():
			J.fcall(fresh_2, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.fcall(famAll, ["raise"])
			J.fcall(famAll, ["hero"])
			J.fcall(famAll, ["army"])
			J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm1", 1.0)
			var plain = L_UiIcons.ico("Necromancer", 0.0)
			J.fcall(ok_2, [J.mc_includes(plain, L_UiIcons.STAFF_SKULL), "the skull staff"])
			L_GameCollection.cosWear("robe", "drowned")
			L_GameCollection.cosWear("staff", "lantern")
			var h0 = L_UiIcons.ico("Necromancer", 0.0)
			J.fcall(ok_2, [J.mc_includes(h0, ("color:" + J.s(J.g(J.g((L_GameCollection.COS.get("robe") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "robe")), "drowned"), "c")))), "robe colour"])
			var _t141 = (not J.mc_includes(h0, L_UiIcons.STAFF_SKULL))
			J.fcall(ok_2, [(J.mc_includes(h0, (L_UiIcons.STAFF_HEAD.get("lantern") if L_UiIcons.STAFF_HEAD is Dictionary else J.g(L_UiIcons.STAFF_HEAD, "lantern"))) if (_t141 is Array or _t141 is Dictionary or (_t141 and _t141 == _t141)) else _t141), "lantern head"])
			J.fcall(ok_2, [J.mc_includes(L_UiIcons.ico("Necromancer", 0.0, {"robe": "iron", "staff": null}), L_UiIcons.STAFF_SKULL), "previews override"])
			J.fcall(ok_2, [(not J.mc_test(_RE21, h0))])
			for id_8 in J.keys((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner"))):
				var b_3 = L_UiPanels.bannerSVG(id_8)
				var _t142 = J.mc_test(_RE22, b_3)
				J.fcall(ok_2, [((not J.mc_test(_RE21, b_3)) if (_t142 is Array or _t142 is Dictionary or (_t142 and _t142 == _t142)) else _t142), ("banner " + J.s(id_8))])
				pass
			J.fcall(eq_2, [L_UiPanels.bannerSVG("nope"), ""])
			J.fcall(eq_2, [L_UiPanels.armyBannerHTML(), ""])
			L_GameCollection.cosWear("banner", "ash")
			J.fcall(ok_2, [J.mc_test(_RE23, L_UiPanels.armyBannerHTML())])
			J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
			J.fcall(ok_2, [J.mc_test(_RE23, J.fcall(renderAll_2, ["battle banner"])), "the banner flies in battle"])
			var g_4 = 0.0
			var _first143 = true
			while true:
				if not _first143:
					g_4 = J.n(g_4) + 1.0
					pass
				_first143 = false
				if not (J.lt(g_4, 6.0)):
					break
				J.fcall(ok_2, [(not J.mc_test(_RE21, L_Scenes.scNight(("g" + J.s(g_4))))), ("night " + J.s(g_4))])
				pass
			L_GameCollection.cosWear("stage", "g1")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 1.0)
			var _f144 = func():
				pass
			var el = {"dataset": {"k": ""}, "innerHTML": "", "classList": {"toggle": _f144}}
			var gid = J.g(J.builtin("document"), "getElementById")
			var _f145 = func(id_9 = null):
				return (el if (id_9 is String and id_9 == "scene") else J.mcall(gid, "call", [J.builtin("document"), id_9]))
			J.sk(J.builtin("document"), "getElementById", _f145)
			var _xs146 = J.exc_save()
			L_Scenes.scene()
			pass
			if J.exc == null:
				var _t147 = J.mc_test(_RE24, J.g((el.get("dataset") if el is Dictionary else J.g(el, "dataset")), "k"))
				J.fcall(ok_2, [(J.mc_test(_RE25, (el.get("innerHTML") if el is Dictionary else J.g(el, "innerHTML"))) if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else _t147), ("gate 2 by night: " + J.s(J.g((el.get("dataset") if el is Dictionary else J.g(el, "dataset")), "k")))])
				pass
				if J.exc == null:
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 0.0)
					pass
					if J.exc == null:
						L_Scenes.scene()
						pass
						if J.exc == null:
							J.fcall(ok_2, [(not J.mc_test(_RE26, J.g((el.get("dataset") if el is Dictionary else J.g(el, "dataset")), "k"))), "other gates by day"])
							pass
			J.sk(J.builtin("document"), "getElementById", gid)
			J.exc_restore(_xs146)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			J.mcall(L_UiInput.ACTIONS, "collsub", ["cos"])
			var h_9 = J.fcall(renderAll_2, ["wardrobe"])
			var _t148 = J.mc_test(_RE27, h_9)
			var _t149 = (J.mc_test(_RE28, h_9) if (_t148 is Array or _t148 is Dictionary or (_t148 and _t148 == _t148)) else _t148)
			J.fcall(ok_2, [(J.mc_test(_RE29, h_9) if (_t149 is Array or _t149 is Dictionary or (_t149 and _t149 == _t149)) else _t149)])
			J.mcall(L_UiInput.ACTIONS, "coswear", ["robe|drowned"])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), null, "take off from the wardrobe"])
			J.mcall(L_UiInput.ACTIONS, "coswear", ["robe|drowned"])
			J.fcall(eq_2, [L_GameCollection.cosOf("robe"), "drowned"])
			J.mcall(L_UiInput.ACTIONS, "collsub", ["tt"])
			var _t150 = J.mc_test(_RE30, L_UiPanels.sealsHTML())
			J.fcall(ok_2, [(J.mc_includes(L_UiPanels.sealsHTML(), "Army family complete") if (_t150 is Array or _t150 is Dictionary or (_t150 and _t150 == _t150)) else _t150), "seals"])
			var cx_1 = J.fcall(cdx_2, ["collection"])
			var _t151 = J.mc_test(_RE31, cx_1)
			var _t152 = (J.mc_test(_RE32, cx_1) if (_t151 is Array or _t151 is Dictionary or (_t151 and _t151 == _t151)) else _t151)
			J.fcall(ok_2, [(J.mc_test(_RE33, cx_1) if (_t152 is Array or _t152 is Dictionary or (_t152 and _t152 == _t152)) else _t152)])
		J.fcall(test_2, ["Cosmetics on screen: the hero's robe and staff, the army banner, night backdrops, covers, seals, wardrobe, Codex", _f140])
	J.fcall(_f124, [])

static var _RE0 = J.re("Worn, it gives", "")
static var _RE1 = J.re("When worn: \\+3% Max HP", "")
static var _RE2 = J.re("Wearing <b>Ashwalker<\\/b>", "")
static var _RE3 = J.re("Tower and Rift", "")
static var _RE4 = J.re("Inscribed titles", "")
static var _RE5 = J.re("A hidden unique title", "")
static var _RE6 = J.re("t-rar t5\">Unique", "")
static var _RE7 = J.re("Every 10 titles you have earned add 1% gold from kills, up to \\+10%", "")
static var _RE8 = J.re("\\.$", "")
static var _RE9 = J.re("^Win 5 runs under the Eclipse\\.", "")
static var _RE10 = J.re("next slot at 80", "")
static var _RE11 = J.re("Army title is inscribed", "")
static var _RE12 = J.re("Hint:", "")
static var _RE13 = J.re("Hint: <span class=\"t-hint\">", "")
static var _RE14 = J.re("data-a=\"insc\"", "")
static var _RE15 = J.re("Milestones", "")
static var _RE16 = J.re("Bestiary Ledgered", "")
static var _RE17 = J.re("Families", "")
static var _RE18 = J.re("[A-Za-z]{2}", "")
static var _RE19 = J.re("^[\\d\\s·.%:,\\/\\-]+$", "")
static var _RE20 = J.re("^the ", "")
static var _RE21 = J.re("undefined|NaN", "")
static var _RE22 = J.re("^<svg", "")
static var _RE23 = J.re("army-bn", "")
static var _RE24 = J.re("\\|night$", "")
static var _RE25 = J.re("<svg", "")
static var _RE26 = J.re("night", "")
static var _RE27 = J.re("Cosmetics &middot; \\d+\\/28", "")
static var _RE28 = J.re("data-a=\"coswear\"", "")
static var _RE29 = J.re("Locked", "")
static var _RE30 = J.re("class=\"seals\"", "")
static var _RE31 = J.re("Cosmetics", "")
static var _RE32 = J.re("Gravecloth", "")
static var _RE33 = J.re("Night backdrops", "")
