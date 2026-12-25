# Translated from src/groups/new-game-plus-and-modes.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_NewGamePlusAndModes
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var _finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var _fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var _BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var _cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var _mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var _renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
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
				J.fcall(ok, [(not J.t(L_GamePlayer.canNGP()))])
				J.fcall(ok, [(not J.t(L_GamePlayer.startNGP()))])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
				J.fcall(ok, [L_GamePlayer.canNGP()])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(ok, [(not J.t(L_GamePlayer.startNGP())), "town only"])
			var _f5 = func():
				J.fcall(setLvl, [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "5": 1.0}, "got": {"g0": 3.0}, "raised": 9.0}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "5": 1.0}, "got": {"g0": 3.0}, "raised": 9.0})
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 30.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 30.0})
				if L_GameData.S is Dictionary: L_GameData.S["tips"] = {"stats": 1.0}
				else: J.sk(L_GameData.S, "tips", {"stats": 1.0})
				J.fcall(give, ["u3"])
				J.fcall(give, ["u1"])
				J.sk_acc(L_GameData.S, "gold", 5000.0)
				J.fcall(mkMinion, [{}])
				J.fcall(ok, [L_GamePlayer.startNGP("u3")])
				J.fcall(eq, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 1.0])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 1.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 0.0])
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
				J.fcall(eq, [J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), 30.0])
				J.fcall(eq, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "g0"), 3.0])
				J.fcall(eq, [J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "stats"), 1.0])
				var _f6 = func(x = null):
					return (x.get("id") if x is Dictionary else J.g(x, "id"))
				J.fcall(eq, [J.mc_join(J.mc_map((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f6)), "u3"])
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")])), 0.0])
				J.fcall(ok, [(not J.t(L_GamePlayer.canNGP()))])
				var _f7 = func(n = null):
					return J.mc_test(_RE0, (n.get("m") if n is Dictionary else J.g(n, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f7)])
			var _f8 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
				else: J.sk(L_GameData.S, "ngp", 1.0)
				J.fcall(ok, [L_GamePlayer.startNGP("w12")])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 0.0])
				J.fcall(eq, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 2.0])
				J.fcall(near, [L_GameData.ngpFoe(), 1.3, 1.0e-9])
				J.fcall(near, [L_GameData.ngpReward(), 1.0 + 2.0 * L_GameData.NGP_REWARD, 1.0e-9])
			var _f9 = func():
				J.fcall(seed_, [4.0])
				L_GameRuns.startRun(0.0)
				var a = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "maxHp")
				J.fcall(fresh, [])
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
				else: J.sk(L_GameData.S, "ngp", 1.0)
				J.fcall(seed_, [4.0])
				L_GameRuns.startRun(0.0)
				J.fcall(eq, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "maxHp"), J.m_round((J.n(a) * L_GameData.ngpFoeAt(L_GameData.ngpGate(0.0))))])
			return J.fcall(J.get_global("steps"), [["locked until the Throne of Ash is cleared", _f4], ["restarts at level 1, keeps titles, bestiary, tips and one unique", _f5], ["a unique you do not own cannot be carried; NG+ stacks", _f8], ["foes in NG+ rooms really are tougher", _f9]])
		J.fcall(test, ["NG+: locked until the Throne of Ash is cleared; restarts at level 1, keeps titles, bestiary, tips and one unique (and 2 more)", _f3])
	J.fcall(_f1, [])
	var _f10 = func():
		var _d11 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d11.get("test") if _d11 is Dictionary else J.g(_d11, "test"))
		var ok_1 = (_d11.get("ok") if _d11 is Dictionary else J.g(_d11, "ok"))
		var eq_1 = (_d11.get("eq") if _d11 is Dictionary else J.g(_d11, "eq"))
		var near_1 = (_d11.get("near") if _d11 is Dictionary else J.g(_d11, "near"))
		var fix_1 = (_d11.get("fix") if _d11 is Dictionary else J.g(_d11, "fix"))
		var seed__1 = (_d11.get("seed") if _d11 is Dictionary else J.g(_d11, "seed"))
		var fresh_1 = (_d11.get("fresh") if _d11 is Dictionary else J.g(_d11, "fresh"))
		var setLvl_1 = (_d11.get("setLvl") if _d11 is Dictionary else J.g(_d11, "setLvl"))
		var foe_1 = (_d11.get("foe") if _d11 is Dictionary else J.g(_d11, "foe"))
		var arena_1 = (_d11.get("arena") if _d11 is Dictionary else J.g(_d11, "arena"))
		var mkMinion_1 = (_d11.get("mkMinion") if _d11 is Dictionary else J.g(_d11, "mkMinion"))
		var renderAll_1 = (_d11.get("renderAll") if _d11 is Dictionary else J.g(_d11, "renderAll"))
		var cdx_1 = (_d11.get("cdx") if _d11 is Dictionary else J.g(_d11, "cdx"))
		var _f12 = func(rule = null, lvl = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_1, [L_GamePlayer.startNGP(null, [], rule), "cycle"])
			if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)):
				J.fcall(setLvl_1, [lvl])
				pass
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			return L_GameData.S
		var cycle = _f12
		var _f13 = func(_rest0 = null, _rest1 = null, _rest2 = null, _rest3 = null, _rest4 = null, _rest5 = null, _rest6 = null, _rest7 = null, _rest8 = null, _rest9 = null, _rest10 = null, _rest11 = null, _rest12 = null, _rest13 = null, _rest14 = null, _rest15 = null):
			var R = J.rest_args([_rest0, _rest1, _rest2, _rest3, _rest4, _rest5, _rest6, _rest7, _rest8, _rest9, _rest10, _rest11, _rest12, _rest13, _rest14, _rest15])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) else {}))
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
			else: J.sk(L_GameData.S, "ngp", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": R}
			else: J.sk(L_GameData.S, "asc", {"rules": R})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			return L_GameData.S
		var withRules = _f13
		var _f14 = func():
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var o = L_GameAsc.ascOffer()
			J.fcall(eq_1, [(float(o.size()) if o is Array else J.length_(o)), 3.0])
			J.fcall(eq_1, [J.g(J.new_obj("Set", [o]), "size"), 3.0])
			J.fcall(eq_1, [J.mc_join(L_GameAsc.ascOffer()), J.mc_join(o), "fixed"])
			J.fcall(cycle, [(o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0))])
			J.fcall(eq_1, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 1.0])
			J.fcall(eq_1, [J.mc_join(L_GameAsc.ascRules()), (o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0))])
			J.fcall(ok_1, [L_GameAsc.ascOn((o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0)))])
			J.fcall(near_1, [L_GameData.ngpFoe(), J.add(1.0, L_GameData.NGP_FOE), 1.0e-9])
			J.fcall(eq_1, [L_GameData.NGP_FOE, 0.15])
			var o2 = L_GameAsc.ascOffer()
			J.fcall(ok_1, [(not J.mc_includes(o2, (o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0)))), "a chosen rule is never offered again"])
			J.fcall(cycle, [(o2[0] if o2 is Array and o2.size() > 0 else J.gi(o2, 0.0))])
			J.fcall(eq_1, [J.mc_join(L_GameAsc.ascRules()), J.mc_join([(o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0)), (o2[0] if o2 is Array and o2.size() > 0 else J.gi(o2, 0.0))]), "rules stack"])
			J.fcall(eq_1, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 2.0])
			J.fcall(cycle, ["nonsense"])
			J.fcall(eq_1, [J.length_(L_GameAsc.ascRules()), 2.0, "only an offered rule can be chosen"])
			J.fcall(cycle, [null])
			J.fcall(eq_1, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 4.0])
			J.fcall(eq_1, [J.length_(L_GameAsc.ascRules()), 2.0, "a rule is optional"])
			var g = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_1, [J.mc_join(J.g((g.get("asc") if g is Dictionary else J.g(g, "asc")), "rules")), J.mc_join(L_GameAsc.ascRules()), "saved"])
			J.del(g, "asc")
			var g2 = L_GamePlayer.normalizeSave(g)
			J.fcall(ok_1, [((not J.t((g2.get("asc") if g2 is Dictionary else J.g(g2, "asc")))) if J.t((not J.t((g2.get("asc") if g2 is Dictionary else J.g(g2, "asc"))))) else (not J.t(J.length_(J.g((g2.get("asc") if g2 is Dictionary else J.g(g2, "asc")), "rules"))))), "an old NG+ save has no rules"])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["twofaces"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["twofaces"]})
			J.fcall(ok_1, [(not J.t(L_GameAsc.ascOn("twofaces"))), "never in a first cycle"])
			var r0 = J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0], J.fv(L_GameData.gateRec))
			J.fcall(eq_1, [L_GameData.ngpRec(3.0), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 3.0
			else: J.sk(L_GameData.S, "ngp", 3.0)
			var r3 = J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0], J.fv(L_GameData.gateRec))
			var rose = true
			for i in range(1, 6): rose = rose and r3[i] > r0[i]
			J.fcall(ok_1, [rose, ((("the advice rises with the level from the Sunken Crypt on: " + J.s(r0)) + " -> ") + J.s(r3))])
			J.fcall(ok_1, [J.ge(r3[0], r0[0]), "the Rat Warren's advice never falls"])
			J.fcall(ok_1, [J.gt(L_GameData.tierRec(5.0, 1.0), L_GameData.gateRec(5.0))])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 0.0
			else: J.sk(L_GameData.S, "ngp", 0.0)
		J.fcall(test_1, ["Ascension: three rules on offer, fixed for the level; the chosen one stays for every later cycle; +15% a level", _f14])
		J.fcall(test_1, ["New Game+: weeks count from one again, so last cycle's Trial and weekly dive do not stand for this one's", func():
			J.fcall(fresh_1, [30.0])
			var S_: Dictionary = L_GameData.S
			S_.day = 99.0
			S_.ti = {"clr": {"5": 1.0}}
			S_.trials = {"cur": null, "day": 99.0, "log": [{"w": 15.0, "di": 4.0, "t": 0.0, "s": 5.0, "day": 99.0, "paid": 1.0, "hp": 1.0}], "best": null}
			S_.rift = {"best": 9.0, "wk": {"w": 15.0, "b": 7.0, "day": 99.0, "top": 7.0}}
			J.fcall(ok_1, [J.t(L_GameRivalTrials.trialBestWeek()) and L_GamePlayer.startNGP(null, [])])
			L_GameData.S.day = 99.0
			J.fcall(ok_1, [not J.t(L_GameRivalTrials.trialBestWeek()), "week 15 comes again, and pays again"])
			var wk: Dictionary = L_GameData.S.rift.wk
			J.fcall(eq_1, [str([wk.b, wk.day, wk.top]), "[0.0, 0.0, 7.0]", "the best dive ever stays"])
		])
		J.fcall(test_1, ["New Game+ growth lies lighter on the first gates, sieges and the rival (NGP_GATE, NGP_MATCH, RIVAL_NGP)", func():
			J.fcall(fresh_1, [30.0])
			L_GameData.S["ngp"] = 5.0
			var full = L_GameData.ngpFoe()
			var mk = func(riv): return {"maxHp": 1000.0, "hp": 1000.0, "atk": 100.0, "rival": riv}
			var L_ = [mk.call(false), mk.call(true)]
			L_GameData.foeScale(L_, 1.0)
			J.fcall(eq_1, [L_[0].maxHp, roundf(1000.0 * full), "a full share elsewhere (the Tower, deep gates)"])
			J.fcall(eq_1, [L_[1].maxHp, roundf(1000.0 * L_GameData.ngpFoeAt(L_GameData.NGP_MATCH)), "a rival takes NGP_MATCH anywhere"])
			var W = [mk.call(false), mk.call(true)]
			L_GameData.foeScale(W, 1.0, L_GameData.ngpGate(0))
			J.fcall(eq_1, [W[0].maxHp, roundf(1000.0 * L_GameData.ngpFoeAt(L_GameData.NGP_GATE[0])), "the Rat Warren takes its share"])
			J.fcall(ok_1, [W[0].maxHp < L_[0].maxHp and W[1].maxHp <= W[0].maxHp, "lighter in the Warren, and a rival there is never heavier"])
			J.fcall(ok_1, [J.le(L_GameData.gateRec(0.0), 2.0), "the Rat Warren's advice stays near level 1 at NG+5 (%s)" % L_GameData.gateRec(0.0)])
			J.fcall(ok_1, [L_GameData.ngpShareTxt().contains("%d%%" % roundi(L_GameData.NGP_GATE[0] * 100.0)), "the notice names the shares"])
			L_Scenes.VIEW["lang"] = "tr"
			var tt = L_UiView.trText(L_GameData.ngpShareTxt().strip_edges())
			L_Scenes.VIEW["lang"] = "en"
			J.fcall(ok_1, [tt.contains("Rat Warren") and not tt.contains("growth"), "in Turkish: " + tt])
			var keep = L_GameData.NGP_MATCH
			L_GameData.NGP_MATCH = 0.4
			L_Scenes.VIEW["lang"] = "tr"
			tt = L_UiView.trText(L_GameData.ngpShareTxt().strip_edges())
			L_Scenes.VIEW["lang"] = "en"
			L_GameData.NGP_MATCH = keep
			J.fcall(ok_1, [tt.contains("%40") and not tt.contains("growth"), "with a share, in Turkish: " + tt])
			var keepR = L_GameRivalTrials.RIVAL_NGP
			J.fcall(ok_1, [keepR < 1.0 or not L_GameData.ngpShareTxt().contains("lighter"), "no word of a lighter rival when it is not"])
			L_GameRivalTrials.RIVAL_NGP = 0.8
			var rn = L_GameRivalTrials.makeRival(1.0, 20.0)
			J.fcall(ok_1, [L_GameData.ngpShareTxt().contains("%d%% lighter" % roundi((1.0 - L_GameRivalTrials.RIVAL_NGP) * 100.0)), "the notice says how much lighter the rival comes"])
			L_Scenes.VIEW["lang"] = "tr"
			tt = L_UiView.trText(L_GameData.ngpShareTxt().strip_edges())
			L_Scenes.VIEW["lang"] = "en"
			J.fcall(ok_1, [not tt.contains("lighter") and not tt.contains("rival"), "the rival's share in Turkish: " + tt])
			L_GameData.S["ngp"] = 0.0
			var r0 = L_GameRivalTrials.makeRival(1.0, 20.0)
			J.fcall(ok_1, [rn.maxHp <= roundf(r0.maxHp * L_GameRivalTrials.RIVAL_NGP) + 1.0 and absf(rn.atk - roundf(r0.atk * L_GameRivalTrials.RIVAL_NGP)) <= 1.0, "a New Game+ rival comes RIVAL_NGP as heavy (HP %s vs %s, attack %s vs %s)" % [rn.maxHp, r0.maxHp, rn.atk, r0.atk]])
			L_GameRivalTrials.RIVAL_NGP = keepR
		])
		var _f16 = func():
			J.fcall(withRules, ["twofaces"])
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			J.fcall(fix_1, [0.99])
			L_GameRuns.spawnRoom()
			var _f17 = func(e = null):
				return ((not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (e.get("boss") if e is Dictionary else J.g(e, "boss")))
			var b = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f17)
			J.fcall(ok_1, [((b.get("asc2") if b is Dictionary else J.g(b, "asc2")) if J.t(((b.get("phase2") if b is Dictionary else J.g(b, "phase2")) if (b is Array or b is Dictionary or (b and b == b)) else b)) else ((b.get("phase2") if b is Dictionary else J.g(b, "phase2")) if (b is Array or b is Dictionary or (b and b == b)) else b)), "phase two from the start"])
			J.fcall(eq_1, [L_GameAsc.ascHearts(b), 1.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
			L_GameSkillsMarket.killLoot(b, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			var n1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), L_GameSkillsMarket.trophyKey(b))
			J.del(b, "asc2")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
			L_GameSkillsMarket.killLoot(b, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(ok_1, [J.gt(n1, J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), L_GameSkillsMarket.trophyKey(b))), ((("one heart more: " + J.s(n1)) + " vs ") + J.s(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), L_GameSkillsMarket.trophyKey(b))))])
			J.fcall(withRules, ["wandering"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			J.fcall(near_1, [L_GameData.secretChance(0.0), (J.n(L_GameData.SECRET_CHANCE) * J.n(L_GameAsc.ASC_SECRET)), 1.0e-9])
			var _f18 = func():
				if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
				else: J.sk(L_GameData.S, "asc", {"rules": []})
				return J.g(L_GameRuns.makeSecret(0.0, 10.0), "maxHp")
			var s0 = J.fcall(_f18, [])
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["wandering"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["wandering"]})
			J.fcall(ok_1, [J.gt(J.g(L_GameRuns.makeSecret(0.0, 10.0), "maxHp"), (J.n(s0) * 1.2)), "stronger"])
			J.fcall(withRules, [])
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(fix_1, [0.5])
			L_GameRuns.startRun(0.0)
			var n0 = J.length_(L_GameRuns.buildRoom(1.0, "fight"))
			J.fcall(withRules, ["crowded"])
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(fix_1, [0.5])
			L_GameRuns.startRun(0.0)
			J.fcall(eq_1, [J.length_(L_GameRuns.buildRoom(1.0, "fight")), J.add(n0, 1.0)])
			J.fcall(near_1, [L_GameAsc.ascDrop(), L_GameAsc.ASC_CROWD_DROP, 1.0e-9])
			J.fcall(withRules, ["elitedoors"])
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(0.0)
			J.fcall(seed__1, [3.0])
			var i_1 = 0.0
			var _first19 = true
			while true:
				if not _first19:
					i_1 = J.n(i_1) + 1.0
					pass
				_first19 = false
				if not (J.lt(i_1, 20.0)):
					break
				var d = L_GameGateRules.rollDoors((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				if not J.mc_includes(d, "boss"):
					J.fcall(ok_1, [J.mc_includes(d, "elite"), ("an elite door: " + J.mc_join(d))])
					pass
				pass
		J.fcall(test_1, ["Ascension: Two Faces, Wandering Masters, Crowded Gates and Elite Doors", _f16])
		var _f20 = func():
			J.fcall(withRules, [])
			var c = {"name": "Tunnel Rat", "base": "Tunnel Rat", "rankI": 2.0, "lvl": 10.0, "boss": false, "elite": false, "role": "striker", "hf": 1.0, "af": 1.0}
			var k0 = L_GameRuns.raiseCost(c)
			var ch0 = L_GameRuns.raiseChance(c)
			J.fcall(withRules, ["hungry"])
			J.fcall(ok_1, [J.gt(L_GameRuns.raiseCost(c), k0)])
			J.fcall(eq_1, [L_GameRuns.raiseChance(c), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(ch0, L_GameAsc.ASC_RAISE)])])
			J.fcall(withRules, ["noretreat"])
			J.fcall(near_1, [L_GameData.ngpReward(), (J.n(J.add(1.0, L_GameData.NGP_REWARD)) * J.n(J.add(1.0, L_GameAsc.ASC_XP))), 1.0e-9])
			J.fcall(ok_1, [(not J.t(L_GameAsc.ascRetry()))])
			J.fcall(withRules, ["deepscars"])
			J.fcall(eq_1, [L_GameAsc.ascBind(), L_GameAsc.ASC_BIND])
			var m = J.fcall(mkMinion_1, [{"lvl": 10.0}])
			var _f21 = func():
				if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
				else: J.sk(L_GameData.S, "asc", {"rules": []})
				return L_GameRuns.shatterOdds(m)
			var s0_1 = J.fcall(_f21, [])
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["deepscars"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["deepscars"]})
			J.fcall(eq_1, [L_GameRuns.shatterOdds(m), J.m_max_v([0.0, (J.n(s0_1) - J.n(L_GameAsc.ASC_SHATTER))])])
			L_GameRuns.startRun(0.0)
			m["hp"] = 0.0
			L_GameRuns.defeat()
			J.fcall(eq_1, [m["hp"], J.m_ceil(m["maxHp"] * L_GameAsc.ASC_BIND), "a lost fight binds the downed back by the same rule"])
			L_GameData.S["run"] = null
			L_GameData.S["mode"] = "town"
			J.fcall(withRules, ["bookhungers"])
			J.fcall(setLvl_1, [30.0])
			var a_1 = J.fcall(mkMinion_1, [{"lvl": 20.0}])
			var _b_1 = J.fcall(mkMinion_1, [{"lvl": 20.0}])
			var atk0 = (a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(0.0)
			var _f22 = func(x_1 = null):
				return J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "read"))
			var rd = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f22)
			J.fcall(ok_1, [rd, "one is read"])
			J.fcall(ok_1, [J.lt((rd.get("atk") if rd is Dictionary else J.g(rd, "atk")), (J.n(atk0) * 0.85)), "it fights weaker"])
			J.fcall(eq_1, [L_GameAsc.ascReadXp((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), rd), 2.0])
			var _f23 = func(e_1 = null):
				if e_1 is Dictionary: e_1["hp"] = 0.0
				else: J.sk(e_1, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f23)
			L_GameRuns.returnTown()
			J.fcall(eq_1, [(rd.get("atk") if rd is Dictionary else J.g(rd, "atk")), atk0, "back to itself in town"])
		J.fcall(test_1, ["Ascension: Hungry Ledger, No Retreat, Deep Scars and the Book Hungers", _f20])
		var _f24 = func():
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
			else: J.sk(L_GameData.S, "asc", {"rules": []})
			var off = L_GameAsc.ascOffer()
			var _f25 = func(k = null):
				return ((not J.mc_includes(off, k)) if J.t((not (k is String and k == "coldtown"))) else (not (k is String and k == "coldtown")))
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": J.mc_slice(J.mc_filter(L_GameAsc.ASC_IDS, _f25), 0.0, 0.0)}
			else: J.sk(L_GameData.S, "asc", {"rules": J.mc_slice(J.mc_filter(L_GameAsc.ASC_IDS, _f25), 0.0, 0.0)})
			J.fcall(withRules, ["coldtown"])
			J.fcall(eq_1, [L_GamePantheon.dreadRest(), J.add(L_GameAsc.ASC_DREAD_REST, (L_GamePantheon.PROFANE_DREAD if J.eq(L_GamePantheon.faithOf(), "dis") else 0.0))])
			J.fcall(eq_1, [L_GameAsc.ascSiege(), L_GameAsc.ASC_SIEGE])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
			else: J.sk(L_GameData.S, "ngp", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["coldtown"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["coldtown"]})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.startNGP(null, [])
			J.fcall(eq_1, [(L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")), L_GameAsc.ASC_DREAD, "the cycle starts frightened"])
			J.fcall(withRules, ["thintether"])
			J.fcall(eq_1, [L_GameAsc.ascTether(), L_GameAsc.ASC_TETHER])
			var m_1 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
			var h1 = (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
			else: J.sk(L_GameData.S, "asc", {"rules": []})
			L_GamePlayer.syncMinion(m_1)
			J.fcall(ok_1, [J.lt((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), h1), "10% more HP with it"])
			J.fcall(withRules, ["blackomens"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			J.fcall(seed__1, [5.0])
			var seen = J.new_obj("Set", [])
			var n_1 = 0.0
			var i_2 = 0.0
			var _first26 = true
			while true:
				if not _first26:
					i_2 = J.n(i_2) + 1.0
					pass
				_first26 = false
				if not (J.lt(i_2, 200.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = null
				else: J.sk(L_GameData.S, "omen", null)
				if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = null
				else: J.sk(L_GameData.S, "omenNext", null)
				var _o27 = L_GameData.S
				var _t28 = J.n((_o27.get("day") if _o27 is Dictionary else J.g(_o27, "day")))
				if _o27 is Dictionary: _o27["day"] = _t28 + 1.0
				else: J.sk(_o27, "day", _t28 + 1.0)
				L_GameGateRules.dayOmen()
				if J.t(J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id")):
					n_1 = J.n(n_1) + 1.0
					J.mc_add(seen, J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id"))
					pass
				pass
			var _f29 = func(k_1 = null):
				return J.mc_includes(L_GameAsc.ASC_HARSH, k_1)
			J.fcall(ok_1, [J.mc_every(J.concat_all([J.to_array(seen)]), _f29), ("only the harsh ones: " + J.s(J.concat_all([J.to_array(seen)])))])
			J.fcall(ok_1, [(J.lt(n_1, 110.0) if J.t(J.gt(n_1, 50.0)) else J.gt(n_1, 50.0)), ("about 40%: " + J.s(n_1))])
			J.fcall(withRules, ["ironmarket"])
			if L_GameData.S is Dictionary: L_GameData.S["shop"] = null
			else: J.sk(L_GameData.S, "shop", null)
			J.fcall(eq_1, [J.length_(L_GameSkillsMarket.shopStock()), L_GameAsc.ASC_STOCK])
			var B = J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0)
			var _f30 = func():
				if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
				else: J.sk(L_GameData.S, "asc", {"rules": []})
				return J.g(L_GameForge.hfCost(B), "g")
			var g0 = J.fcall(_f30, [])
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["ironmarket"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["ironmarket"]})
			J.fcall(eq_1, [J.g(L_GameForge.hfCost(B), "g"), J.m_round((J.n(J.g(L_GameForge.hfInfo(B), "gold")) * J.n(L_GameAsc.ASC_HF)))])
			J.fcall(ok_1, [J.lt(J.g(L_GameForge.hfCost(B), "g"), g0)])
			J.fcall(withRules, ["bloodprice"])
			J.fcall(ok_1, [L_GameSkillsMarket.potTxt("hp").begins_with("Restores 44% ") and L_GameSkillsMarket.potTxt("mp").begins_with("Restores 50% ")])
			var p1 = J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": []}
			else: J.sk(L_GameData.S, "asc", {"rules": []})
			var p0 = J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])
			J.fcall(ok_1, [J.ge(p1, ((J.n(p0) * 2.0) - 1.0)), "twice the price"])
		J.fcall(test_1, ["Ascension: Cold Town, Thin Tether, Black Omens, Iron Market and Blood Price", _f24])
		var _f31 = func():
			var _f32 = func():
				J.fcall(fresh_1, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
				else: J.sk(L_UiIcons.ui, "tab", "settings")
				var h = LT_GameTests.shown(L_UiPanels.ngpHTML())
				var _t33 = J.mc_test(_RE1, h)
				J.fcall(ok_1, [(J.mc_test(_RE2, h) if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else _t33)])
				var o_1 = L_GameAsc.ascOffer()
				J.mcall(L_UiInput.ACTIONS, "ascpick", [(o_1[0] if o_1 is Array and o_1.size() > 0 else J.gi(o_1, 0.0))])
				J.fcall(eq_1, [J.mc_join((L_UiIcons.ui.get("ascPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ascPick"))), (o_1[0] if o_1 is Array and o_1.size() > 0 else J.gi(o_1, 0.0))])
				J.mcall(L_UiInput.ACTIONS, "ngp", [])
				J.mcall(L_UiInput.ACTIONS, "ngp", [])
				J.fcall(eq_1, [(L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 1.0])
				J.fcall(eq_1, [J.mc_join(L_GameAsc.ascRules()), (o_1[0] if o_1 is Array and o_1.size() > 0 else J.gi(o_1, 0.0))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
				else: J.sk(L_UiIcons.ui, "tab", "rec")
				J.fcall(ok_1, [J.mc_test(_RE3, J.fcall(renderAll_1, ["rec"]))])
				var _t34 = J.mc_includes(J.fcall(cdx_1, ["basics"]), "Ascension")
				J.fcall(ok_1, [(_t34 if (_t34 is Array or _t34 is Dictionary or (_t34 and _t34 == _t34)) else true)])
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 10.0
				else: J.sk(L_GameData.S, "ngp", 10.0)
				var _f35 = func(k_2 = null):
					J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("asc_" + J.s(k_2)), 1.0)
					return 1.0
				J.mc_forEach(L_GameAsc.ASC_IDS, _f35)
				L_GamePlayer.checkTitles()
				var _f36 = func(t = null):
					return J.fcall(ok_1, [J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), t), t])
				J.mc_forEach(["as_3", "as_6", "as_10", "as_all"], _f36)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _f37 = func(k_3 = null):
					var R_1 = J.gi(L_GameAsc.ASC_RULES, k_3)
					var _f38 = func(s = null):
						return J.fcall(ok_1, [(not J.eq(L_UiView.trText(s), s)), s])
					J.mc_forEach([(R_1.get("name") if R_1 is Dictionary else J.g(R_1, "name")), (R_1.get("desc") if R_1 is Dictionary else J.g(R_1, "desc")), (R_1.get("rew") if R_1 is Dictionary else J.g(R_1, "rew"))], _f38)
				J.mc_forEach(L_GameAsc.ASC_IDS, _f37)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
			var _f39 = func():
				J.fcall(withRules, ["kitsplus"])
				J.fcall(setLvl_1, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				L_GameRuns.startRun(0.0)
				J.fcall(fix_1, [0.5])
				var L_ = L_GameRuns.buildRoom(1.0, "fight")
				L_GameAsc.ascKits(L_)
				var _f40 = func(e_2 = null):
					return L_GameKits.kitOf(e_2)
				var o_2 = J.mc_filter(L_, _f40)
				var _f41 = func(e_3 = null):
					var _t42 = ((not J.eq((e_3.get("kit2") if e_3 is Dictionary else J.g(e_3, "kit2")), L_GameKits.kitOf(e_3))) if J.t((e_3.get("kit2") if e_3 is Dictionary else J.g(e_3, "kit2"))) else (e_3.get("kit2") if e_3 is Dictionary else J.g(e_3, "kit2")))
					return (J.mc_includes(L_GameAsc.ASC_KIT2, (e_3.get("kit2") if e_3 is Dictionary else J.g(e_3, "kit2"))) if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else _t42)
				var _f43 = func(e_4 = null):
					return ((J.s(L_GameKits.kitOf(e_4)) + "+") + J.s((e_4.get("kit2") if e_4 is Dictionary else J.g(e_4, "kit2"))))
				J.fcall(ok_1, [(J.mc_every(o_2, _f41) if J.t((float(o_2.size()) if o_2 is Array else J.length_(o_2))) else (float(o_2.size()) if o_2 is Array else J.length_(o_2))), ("a second kit: " + J.s(J.mc_map(o_2, _f43)))])
				var e_5 = (o_2[0] if o_2 is Array and o_2.size() > 0 else J.gi(o_2, 0.0))
				var _t44 = L_GameKits.hasKit(e_5, (e_5.get("kit2") if e_5 is Dictionary else J.g(e_5, "kit2")))
				J.fcall(ok_1, [(L_GameKits.hasKit(e_5, L_GameKits.kitOf(e_5)) if (_t44 is Array or _t44 is Dictionary or (_t44 and _t44 == _t44)) else _t44), "both act"])
				J.fcall(ok_1, [J.mc_includes(L_GameKits.kitChip(J.call_static("Object", "assign", [e_5, {"hp": 1.0}])), J.g(J.gi(L_GameKits.KITS, (e_5.get("kit2") if e_5 is Dictionary else J.g(e_5, "kit2"))), "name")), "the card shows it"])
				J.sk((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "kp", 0.0)
				J.fcall(eq_1, [J.add(L_GameAsc.ascStudy(e_5), L_GameAsc.ascStudy(e_5)), 1.0, "every second kill counts twice"])
				J.fcall(withRules, [])
				J.fcall(setLvl_1, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRuns.startRun(0.0)
				var L0 = L_GameRuns.buildRoom(1.0, "fight")
				L_GameAsc.ascKits(L0)
				var _f45 = func(e_6 = null):
					return (not J.t((e_6.get("kit2") if e_6 is Dictionary else J.g(e_6, "kit2"))))
				J.fcall(ok_1, [J.mc_every(L0, _f45), "not without the rule"])
				J.fcall(withRules, ["fewsouls"])
				J.fcall(setLvl_1, [30.0])
				J.fcall(eq_1, [L_GameAsc.ultCost(), J.add(L_GamePhasesTown.SOUL_MAX, 1.0)])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult", "toll")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRuns.startRun(0.0)
				L_GameRuns.spawnRoom()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
				J.fcall(ok_1, [(not J.t(L_GamePhasesTown.canUlt())), "one Soul short"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", J.add(L_GamePhasesTown.SOUL_MAX, 1.0))
				J.fcall(ok_1, [L_GamePhasesTown.canUlt()])
				J.fcall(ok_1, [J.ge(L_GamePantheon.soulCap(), L_GameAsc.ultCost())])
				J.fcall(eq_1, [L_GameAsc.ascUlt(), L_GameAsc.ASC_ULT])
				J.fcall(ok_1, [L_GamePhasesTown.ultTxt("toll").contains(" 500% ") and L_GamePhasesTown.ULTS.toll.desc.contains(" 400% ") and L_GamePhasesTown.ultTxt("longname").begins_with("For 4 "), "and the words say how much"])
				L_GamePhasesTown.useUlt()
				J.fcall(eq_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 0.0, "pays six"])
			return J.fcall(J.get_global("steps"), [["the New Game+ page, Records, Codex, titles and Turkish", _f32], ["Kits Plus gives ordinary gate foes a second kit; Heavy Souls makes ultimates cost a Soul more and hit harder", _f39]])
		J.fcall(test_1, ["Ascension: the New Game+ page, Records, Codex, titles and Turkish (and 1 more)", _f31])
		var _f46 = func():
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			J.fcall(cycle, [null])
			var W = J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw")
			J.fcall(ok_1, [(J.lt((W.get("g") if W is Dictionary else J.g(W, "g")), L_GameData.GATE_N) if J.t((J.ge((W.get("g") if W is Dictionary else J.g(W, "g")), 0.0) if (W is Array or W is Dictionary or (W and W == W)) else W)) else (J.ge((W.get("g") if W is Dictionary else J.g(W, "g")), 0.0) if (W is Array or W is Dictionary or (W and W == W)) else W)), "a gate is rewritten"])
			J.fcall(ok_1, [((not J.eq(J.gi((W.get("foes") if W is Dictionary else J.g(W, "foes")), 0.0), J.gi((W.get("foes") if W is Dictionary else J.g(W, "foes")), 1.0))) if J.t(J.eq(J.length_((W.get("foes") if W is Dictionary else J.g(W, "foes"))), 2.0)) else J.eq(J.length_((W.get("foes") if W is Dictionary else J.g(W, "foes"))), 2.0))])
			var _t47 = J.mc_includes(L_GameGateRules.GATE_ABIL, (W.get("mv") if W is Dictionary else J.g(W, "mv")))
			J.fcall(ok_1, [((not J.eq((W.get("mv") if W is Dictionary else J.g(W, "mv")), J.gi(L_GameGateRules.GATE_ABIL, (W.get("g") if W is Dictionary else J.g(W, "g"))))) if (_t47 is Array or _t47 is Dictionary or (_t47 and _t47 == _t47)) else _t47), "a move from another gate"])
			var _f48 = func(k_4 = null, i_3 = null):
				return J.fcall(ok_1, [(not J.eq(J.gi((W.get("kits") if W is Dictionary else J.g(W, "kits")), i_3), J.gi(L_GameKits.KIT_OF, k_4))), "another kit"])
			J.mc_forEach((W.get("foes") if W is Dictionary else J.g(W, "foes")), _f48)
			var g1 = (W.get("g") if W is Dictionary else J.g(W, "g"))
			J.fcall(cycle, [null])
			J.fcall(ok_1, [(not J.eq(J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g"), g1)), "never the same gate twice in a row"])
			var G_ = J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g")
			J.fcall(setLvl_1, [40.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(G_)
			J.fcall(ok_1, [J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "seen"), "the passage"])
			var _f49 = func(l = null):
				return J.mc_test(_RE4, ((l.get("m") if l is Dictionary else J.g(l, "m")) if J.t((l.get("m") if l is Dictionary else J.g(l, "m"))) else l))
			J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f49), "logged"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			J.fcall(fix_1, [0.99])
			L_GameRuns.spawnRoom()
			var _f50 = func(e_7 = null):
				return ((not J.t((e_7.get("rival") if e_7 is Dictionary else J.g(e_7, "rival")))) if J.t(((not J.t((e_7.get("secret") if e_7 is Dictionary else J.g(e_7, "secret")))) if J.t((e_7.get("boss") if e_7 is Dictionary else J.g(e_7, "boss"))) else (e_7.get("boss") if e_7 is Dictionary else J.g(e_7, "boss")))) else ((not J.t((e_7.get("secret") if e_7 is Dictionary else J.g(e_7, "secret")))) if J.t((e_7.get("boss") if e_7 is Dictionary else J.g(e_7, "boss"))) else (e_7.get("boss") if e_7 is Dictionary else J.g(e_7, "boss"))))
			var b_2 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f50)
			var _t51 = ((b_2.get("ledger") if b_2 is Dictionary else J.g(b_2, "ledger")) if J.t(((b_2.get("rw") if b_2 is Dictionary else J.g(b_2, "rw")) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2)) else ((b_2.get("rw") if b_2 is Dictionary else J.g(b_2, "rw")) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2))
			J.fcall(ok_1, [(J.mc_test(_RE5, (b_2.get("name") if b_2 is Dictionary else J.g(b_2, "name"))) if J.t(((b_2.get("phase2") if b_2 is Dictionary else J.g(b_2, "phase2")) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)) else ((b_2.get("phase2") if b_2 is Dictionary else J.g(b_2, "phase2")) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)), ("Ledger form: " + J.s(((b_2.get("name") if b_2 is Dictionary else J.g(b_2, "name")) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2)))])
			J.fcall(ok_1, [J.mc_includes((b_2.get("kit") if b_2 is Dictionary else J.g(b_2, "kit")), J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "mv")), "the borrowed move"])
			J.fcall(seed__1, [7.0])
			var wet = []
			var i_4 = 0.0
			var _first52 = true
			while true:
				if not _first52:
					i_4 = J.n(i_4) + 1.0
					pass
				_first52 = false
				if not ((J.lt(i_4, 30.0) and not J.t((float(wet.size()) if wet is Array else J.length_(wet))))):
					break
				var v_1 = L_GameRuns.buildRoom(1.0, "fight")
				L_GameAsc.rwRoom(v_1, G_)
				var _f53 = func(e_8 = null):
					return (e_8.get("rwv") if e_8 is Dictionary else J.g(e_8, "rwv"))
				wet = J.mc_filter(v_1, _f53)
				pass
			J.fcall(ok_1, [(float(wet.size()) if wet is Array else J.length_(wet)), "Ink-Wet kinds turn up"])
			var _f54 = func(e_9 = null):
				J.fcall(ok_1, [J.mc_test(_RE6, (e_9.get("name") if e_9 is Dictionary else J.g(e_9, "name")))])
				J.fcall(eq_1, [L_GameKits.kitOf(e_9), J.gi(J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "kits"), J.mc_indexOf(J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "foes"), (e_9.get("base") if e_9 is Dictionary else J.g(e_9, "base"))))])
			J.mc_forEach(wet, _f54)
			J.fcall(eq_1, [L_GameAsc.rwTro({"rwv": 1.0}), L_GameAsc.RW_TRO])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_1, [J.mc_test(_RE7, LT_GameTests.shown(L_UiValley.gateHTML(G_))), "the seal"])
			J.fcall(ok_1, [(not J.mc_test(_RE7, LT_GameTests.shown(L_UiValley.gateHTML(J.mod(J.add(G_, 1.0), L_GameData.GATE_N)))))])
			var t0 = L_GamePlayer.T_("rewritten")
			L_GameAsc.rwCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_1, [L_GamePlayer.T_("rewritten"), J.add(t0, 1.0)])
			L_GameAsc.rwCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_1, [L_GamePlayer.T_("rewritten"), J.add(t0, 1.0), "once a cycle"])
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [J.g((g_1.get("asc") if g_1 is Dictionary else J.g(g_1, "asc")), "rw")]), J.call_static("JSON", "stringify", [J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw")]), "saved"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rewritten", 6.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok_1, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "as_rw"), "Rewritten"])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 1.0
			else: J.sk(L_GameData.S, "lastPage", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameAbbey.chooseEnding("closed")
			var _t55 = (not J.t(J.length_(L_GameAsc.ascOffer())))
			J.fcall(ok_1, [(J.eq(L_GameAsc.ascPicks(), 0.0) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55), "the Quiet Valley draws no rule"])
			J.fcall(eq_1, [L_GameAsc.carryN(), 2.0])
			J.fcall(cycle, [null])
			J.fcall(ok_1, [(not J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"))), "and no gate is rewritten"])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 1.0
			else: J.sk(L_GameData.S, "lastPage", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameAbbey.chooseEnding("kept")
			J.fcall(eq_1, [L_GameAsc.ascPicks(), 2.0])
			var o_3 = L_GameAsc.ascOffer()
			J.fcall(eq_1, [(float(o_3.size()) if o_3 is Array else J.length_(o_3)), 4.0])
			J.fcall(cycle, [[(o_3[0] if o_3 is Array and o_3.size() > 0 else J.gi(o_3, 0.0)), (o_3[2] if o_3 is Array and o_3.size() > 2 else J.gi(o_3, 2.0))]])
			J.fcall(eq_1, [J.mc_join(L_GameAsc.ascRules()), J.mc_join([(o_3[0] if o_3 is Array and o_3.size() > 0 else J.gi(o_3, 0.0)), (o_3[2] if o_3 is Array and o_3.size() > 2 else J.gi(o_3, 2.0))]), "the Keeper's Cycle takes two"])
		J.fcall(test_1, ["Ascension: each cycle rewrites one gate: a Ledger-form boss with a borrowed move, two Ink-Wet kinds, a seal, a passage and a title", _f46])
		var _f56 = func():
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var m_2 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
			if m_2 is Dictionary: m_2["traits"] = ["vicious"]
			else: J.sk(m_2, "traits", ["vicious"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0, "forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 3.0, "forge": 1.0})
			var rb = L_GameRift.makeRiftborn(40.0, 4242.0)
			var _f57 = func(k_5 = null):
				return ((not J.t(J.g(J.gi(L_GameData.ITEM, k_5), "uq"))) if J.t(J.eq(J.g(J.gi(L_GameData.ITEM, k_5), "slot"), "weapon")) else J.eq(J.g(J.gi(L_GameData.ITEM, k_5), "slot"), "weapon"))
			var hf = L_GameRuns.addItem(J.mc_find(J.call_static("Object", "keys", [L_GameData.ITEM]), _f57), [["dmgp", 10.0]])
			if hf is Dictionary: hf["hf"] = J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0)
			else: J.sk(hf, "hf", J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0))
			var _f58 = func(o_4 = null):
				return (o_4.get("k") if o_4 is Dictionary else J.g(o_4, "k"))
			var C = J.mc_map(L_GameAsc.carryOpts(), _f58)
			var _t59 = J.mc_includes(C, "trait:vicious")
			var _t60 = (J.mc_includes(C, "build:crypt") if (_t59 is Array or _t59 is Dictionary or (_t59 and _t59 == _t59)) else _t59)
			var _t61 = ((not J.mc_includes(C, "build:forge")) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60)
			var _t62 = (J.mc_includes(C, ("item:" + J.s((rb.get("u") if rb is Dictionary else J.g(rb, "u"))))) if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61)
			J.fcall(ok_1, [(J.mc_includes(C, ("item:" + J.s((hf.get("u") if hf is Dictionary else J.g(hf, "u"))))) if (_t62 is Array or _t62 is Dictionary or (_t62 and _t62 == _t62)) else _t62), J.mc_join(C)])
			var d_1 = J.g((rb.get("rb") if rb is Dictionary else J.g(rb, "rb")), "d")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_1, [L_GamePlayer.startNGP(null, [], null, [("item:" + J.s((rb.get("u") if rb is Dictionary else J.g(rb, "u")))), "build:crypt"])])
			J.fcall(eq_1, [(J.g((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt") if J.t(J.g((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt")) else 0.0), 0.0, "only one carry outside the Quiet Valley"])
			var _f63 = func(it = null):
				return (it.get("rb") if it is Dictionary else J.g(it, "rb"))
			var r2 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f63)
			J.fcall(ok_1, [(J.eq(J.g((r2.get("rb") if r2 is Dictionary else J.g(r2, "rb")), "d"), J.m_floor((J.n(d_1) * J.n(L_GameAsc.CARRY_RB)))) if (r2 is Array or r2 is Dictionary or (r2 and r2 == r2)) else r2), "half depth"])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var m2 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
			if m2 is Dictionary: m2["traits"] = ["vicious"]
			else: J.sk(m2, "traits", ["vicious"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 3.0})
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 1.0
			else: J.sk(L_GameData.S, "lastPage", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameAbbey.chooseEnding("closed")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_1, [L_GamePlayer.startNGP(null, [], null, ["trait:vicious", "build:crypt"])])
			J.fcall(eq_1, [J.g((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt"), L_GameAsc.CARRY_BUILD, "a building at level 2"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "ct"), "vicious"])
			var nm = J.fcall(mkMinion_1, [{"lvl": 5.0}])
			if nm is Dictionary: nm["traits"] = ["thick"]
			else: J.sk(nm, "traits", ["thick"])
			J.fcall(eq_1, [L_GameAsc.carryTrait(nm), "vicious"])
			var _t64 = J.mc_includes((nm.get("traits") if nm is Dictionary else J.g(nm, "traits")), "vicious")
			J.fcall(ok_1, [((not J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "ct"))) if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64), "the first raise takes it"])
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var _f65 = func(k_6 = null):
				return ((not J.t(J.g(J.gi(L_GameData.ITEM, k_6), "uq"))) if J.t(J.eq(J.g(J.gi(L_GameData.ITEM, k_6), "slot"), "weapon")) else J.eq(J.g(J.gi(L_GameData.ITEM, k_6), "slot"), "weapon"))
			var h2 = L_GameRuns.addItem(J.mc_find(J.call_static("Object", "keys", [L_GameData.ITEM]), _f65), [["dmgp", 10.0]])
			if h2 is Dictionary: h2["hf"] = J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0)
			else: J.sk(h2, "hf", J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.startNGP(null, [], null, [("item:" + J.s((h2.get("u") if h2 is Dictionary else J.g(h2, "u"))))])
			var _f66 = func(it_1 = null):
				return (it_1.get("hf") if it_1 is Dictionary else J.g(it_1, "hf"))
			var h3 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f66)
			J.fcall(ok_1, [(J.eq(J.gi(J.gi((h3.get("ro") if h3 is Dictionary else J.g(h3, "ro")), 0.0), 1.0), 7.0) if (h3 is Array or h3 is Dictionary or (h3 and h3 == h3)) else h3), "lines at 70%"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 2.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 2.0})
			J.fcall(ok_1, [J.mc_test(_RE8, LT_GameTests.shown(L_UiPanels.ngpHTML())), "the page offers carries"])
		J.fcall(test_1, ["Ascension: carries: a trait for the first raise, a building at level 2, a Riftborn piece at half depth, a heartforged piece at 70%", _f56])
		var _f67 = func():
			J.fcall(fresh_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
			else: J.sk(L_GameData.S, "ngp", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["hides"]
			else: J.sk(L_GameData.S, "pacts", ["hides"])
			var t_1 = J.fcall(foe_1, [{"hp": 1000.0}])
			J.fcall(arena_1, [[t_1], 0.0])
			if t_1 is Dictionary: t_1["base"] = "Grave Beetle"
			else: J.sk(t_1, "base", "Grave Beetle")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 1.0)
			J.fcall(ok_1, [L_GameKits.hasKit(t_1, "stance")])
			var odd = (not J.eq(J.mod(J.add(1.0, L_GameKits.kitNum(t_1)), 2.0), 0.0))
			J.fcall(ok_1, [L_GameKits.stanceOn(t_1, 1.0), "braced on the first turn"])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = []
			else: J.sk(L_GameData.S, "pacts", [])
			J.fcall(eq_1, [L_GameKits.stanceOn(t_1, 1.0), (not (odd is Array or odd is Dictionary or (odd and odd == odd)))])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["dry"]
			else: J.sk(L_GameData.S, "pacts", ["dry"])
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 1.0)
			J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.drink("hp")))])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["bitter"]
			else: J.sk(L_GameData.S, "pacts", ["bitter"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			if t_1 is Dictionary: t_1["hp"] = 500.0
			else: J.sk(t_1, "hp", 500.0)
			var m_3 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
			if m_3 is Dictionary: m_3["hp"] = 1.0
			else: J.sk(m_3, "hp", 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 999.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills", (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills")) else {}))
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "mend", 1.0)
			L_GameSkillsMarket.useSkill("mend")
			J.fcall(ok_1, [J.gt((t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")), 500.0), "Dark Mending heals foes too"])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["night"]
			else: J.sk(L_GameData.S, "pacts", ["night"])
			var _f68 = func(n_2 = null):
				return J.ge(n_2, 2.0)
			J.fcall(ok_1, [J.mc_every(L_GameExp.expNights("gate"), _f68), "one night more"])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = []
			else: J.sk(L_GameData.S, "pacts", [])
			J.fcall(eq_1, [J.mc_join(L_GameExp.expNights("gate")), "1,2"])
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["deaf"]
			else: J.sk(L_GameData.S, "pacts", ["deaf"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [{"id": "cx", "name": "The Rat King", "base": "The Rat King", "boss": true, "rankI": 0.0, "lvl": 5.0, "role": "reaper"}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events", [])
			L_GameRuns.tryRaise("cx")
			var _f69 = func(e_10 = null):
				return (e_10.get("m") if e_10 is Dictionary else J.g(e_10, "m"))
			J.fcall(ok_1, [(J.mc_test(_RE9, J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f69))) if J.t((not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "tried")))) else (not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "tried")))), "a boss needs a Soul"])
			# at home there are no Souls to pay with: a body kept in the Embalmery answers, and to the Reserve when the army is full
			var S_: Dictionary = L_GameData.S
			S_["mode"] = "town"; S_["run"] = null
			S_["build"] = {"embalm": 1.0, "crypt": 3.0}
			while J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()): J.fcall(mkMinion_1, [])
			S_["embalm"] = [{"day": S_.day, "c": {"name": "The Rat King", "base": "The Rat King", "boss": true, "rankI": 0.0, "lvl": 5.0, "role": "reaper"}}]
			J.fcall(ok_1, [not L_UiTown.bldExtra("embalm").contains("disabled"), "a full army still leaves the Reserve"])
			J.fcall(ok_1, [J.t(L_GameTown2.embRaise(0.0)) and S_.embalm.is_empty(), "a kept boss answers without a Soul"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f70 = func(k_7 = null):
				return J.fcall(ok_1, [(not J.eq(L_UiView.trText(J.mcall(J.gi(L_GameProgression.PACTS, k_7), "desc", [])), J.mcall(J.gi(L_GameProgression.PACTS, k_7), "desc", []))), J.mcall(J.gi(L_GameProgression.PACTS, k_7), "desc", [])])
			J.mc_forEach(J.call_static("Object", "keys", [L_GameProgression.PACTS]), _f70)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_1, ["Ascension: each pact adds a rule", _f67])
	J.fcall(_f10, [])
	var _f71 = func():
		var _d72 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d72.get("test") if _d72 is Dictionary else J.g(_d72, "test"))
		var ok_2 = (_d72.get("ok") if _d72 is Dictionary else J.g(_d72, "ok"))
		var eq_2 = (_d72.get("eq") if _d72 is Dictionary else J.g(_d72, "eq"))
		var near_2 = (_d72.get("near") if _d72 is Dictionary else J.g(_d72, "near"))
		var _fix_2 = (_d72.get("fix") if _d72 is Dictionary else J.g(_d72, "fix"))
		var fresh_2 = (_d72.get("fresh") if _d72 is Dictionary else J.g(_d72, "fresh"))
		var setLvl_2 = (_d72.get("setLvl") if _d72 is Dictionary else J.g(_d72, "setLvl"))
		var foe_2 = (_d72.get("foe") if _d72 is Dictionary else J.g(_d72, "foe"))
		var arena_2 = (_d72.get("arena") if _d72 is Dictionary else J.g(_d72, "arena"))
		var mkMinion_2 = (_d72.get("mkMinion") if _d72 is Dictionary else J.g(_d72, "mkMinion"))
		var give_1 = (_d72.get("give") if _d72 is Dictionary else J.g(_d72, "give"))
		var renderAll_2 = (_d72.get("renderAll") if _d72 is Dictionary else J.g(_d72, "renderAll"))
		var cdx_2 = (_d72.get("cdx") if _d72 is Dictionary else J.g(_d72, "cdx"))
		var invariants_1 = (_d72.get("invariants") if _d72 is Dictionary else J.g(_d72, "invariants"))
		var _f73 = func(s_1 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs74 = J.exc_save()
			var _rv75 = L_UiView.trText(s_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv75
		var tr_ = _f73
		var _f76 = func():
			var _f77 = func():
				L_GameModes.newGameMode("iron")
				J.fcall(ok_2, [(L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))])
				J.fcall(eq_2, [(L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0])
				J.fcall(ok_2, [(not J.t((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))))])
				J.fcall(setLvl_2, [10.0])
				J.sk_acc(L_GameData.S, "gold", 500.0)
				var a_2 = J.fcall(mkMinion_2, [{"lvl": 10.0}])
				var b_3 = J.fcall(mkMinion_2, [{"lvl": 10.0}])
				var c_1 = J.fcall(mkMinion_2, [{"lvl": 10.0}])
				var r = J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
				var it_2 = J.fcall(give_1, ["0-wa"])
				if r is Dictionary: r["spoils"] = [(it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))]
				else: J.sk(r, "spoils", [(it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))])
				if r is Dictionary: r["goldTot"] = 120.0
				else: J.sk(r, "goldTot", 120.0)
				if r is Dictionary: r["trTot"] = {"Tunnel Rat": 2.0}
				else: J.sk(r, "trTot", {"Tunnel Rat": 2.0})
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", 5.0)
				if a_2 is Dictionary: a_2["hp"] = 0.0
				else: J.sk(a_2, "hp", 0.0)
				if b_3 is Dictionary: b_3["hp"] = 0.0
				else: J.sk(b_3, "hp", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				L_GameRuns.defeat()
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(ok_2, [(not J.t(L_GameRuns.canRetry())), "no Retry"])
				J.fcall(eq_2, [(L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 1.0])
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), 380.0, "the run's gold"])
				J.fcall(eq_2, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), 3.0, "its trophies"])
				J.fcall(ok_2, [(not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_2)), "its gear"])
				J.fcall(eq_2, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 2.0, "one of the fallen shatters"])
				J.fcall(ok_2, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_1), "never one that stood"])
				var _f78 = func(x_2 = null):
					return (J.eq((x_2.get("nick") if x_2 is Dictionary else J.g(x_2, "nick")), (a_2.get("nick") if a_2 is Dictionary else J.g(a_2, "nick"))) if J.t(J.eq((x_2.get("nick") if x_2 is Dictionary else J.g(x_2, "nick")), (a_2.get("nick") if a_2 is Dictionary else J.g(a_2, "nick")))) else J.eq((x_2.get("nick") if x_2 is Dictionary else J.g(x_2, "nick")), (b_3.get("nick") if b_3 is Dictionary else J.g(b_3, "nick"))))
				J.fcall(ok_2, [J.mc_some(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f78), "remembered"])
				L_GameRuns.returnTown()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(eq_2, [L_Inside.state().iron, true, "no save slots"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
				else: J.sk(L_UiIcons.ui, "tab", "settings")
				J.fcall(ok_2, [J.mc_test(_RE10, J.fcall(renderAll_2, ["iron settings"]))])
				var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_2, [(g_2.get("iron") if g_2 is Dictionary else J.g(g_2, "iron"))])
				J.fcall(eq_2, [(g_2.get("ironDeaths") if g_2 is Dictionary else J.g(g_2, "ironDeaths")), 1.0])
				J.fcall(fresh_2, [5.0])
				var n_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_2, [((not J.has_key(n_3, "custom")) if J.t((not J.has_key(n_3, "iron"))) else (not J.has_key(n_3, "iron"))), "a normal save has neither"])
				if L_GameData.S is Dictionary: L_GameData.S["iron"] = true
				else: J.sk(L_GameData.S, "iron", true)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_2, [L_GamePlayer.startNGP(null, []), "New Game+"])
				J.fcall(ok_2, [(L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron")), "Ironman carries into New Game+"])
				J.fcall(invariants_1, ["iron"])
			var _f79 = func():
				J.fcall(fresh_2, [10.0])
				J.sk_acc(L_GameData.S, "gold", 500.0)
				var a_3 = J.fcall(mkMinion_2, [{"lvl": 10.0}])
				var r_1 = J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
				if r_1 is Dictionary: r_1["goldTot"] = 120.0
				else: J.sk(r_1, "goldTot", 120.0)
				if a_3 is Dictionary: a_3["hp"] = 0.0
				else: J.sk(a_3, "hp", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				L_GameRuns.defeat()
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), 500.0])
				J.fcall(ok_2, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_3)])
				L_GameModes.newGameMode("iron")
				J.fcall(setLvl_2, [10.0])
				J.sk_acc(L_GameData.S, "gold", 500.0)
				var r2_1 = J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
				if r2_1 is Dictionary: r2_1["goldTot"] = 120.0
				else: J.sk(r2_1, "goldTot", 120.0)
				if r2_1 is Dictionary: r2_1["wk"] = 1.0
				else: J.sk(r2_1, "wk", 1.0)
				L_GameModes.ironFall(r2_1)
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), 500.0, "not in the weekly dive"])
				J.fcall(eq_2, [J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0), 0.0])
			return J.fcall(J.get_global("steps"), [["chosen at New game; no Retry and no slots; a fall costs the run's spoils and one of the fallen", _f77], ["a fall in a normal game is unchanged; the weekly dive and sieges never cost Ironman spoils", _f79]])
		J.fcall(test_2, ["Ironman: chosen at New game; no Retry and no slots; a fall costs the run's spoils and one of the fallen (and 1 more)", _f76])
		var _f80 = func():
			J.fcall(fresh_2, [10.0])
			var _r0_1 = J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 100.0, "atk": 10.0}])]])
			var L0_1 = [J.fcall(foe_2, [{"hp": 100.0}])]
			J.sk((L0_1[0] if L0_1 is Array and L0_1.size() > 0 else J.gi(L0_1, 0.0)), "hp", 100.0)
			J.sk((L0_1[0] if L0_1 is Array and L0_1.size() > 0 else J.gi(L0_1, 0.0)), "maxHp", 100.0)
			J.sk((L0_1[0] if L0_1 is Array and L0_1.size() > 0 else J.gi(L0_1, 0.0)), "atk", 10.0)
			L_GameData.foeScale(L0_1, 1.0)
			J.fcall(eq_2, [J.g((L0_1[0] if L0_1 is Array and L0_1.size() > 0 else J.gi(L0_1, 0.0)), "maxHp"), 100.0])
			L_GameModes.newGameMode("story")
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [(L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))]), J.call_static("JSON", "stringify", [{"foeHp": 60.0, "foeAtk": 60.0, "raise": 130.0, "gold": 100.0, "siege": 100.0}])])
			J.fcall(ok_2, [L_GameModes.custEasy()])
			var L__1 = [J.fcall(foe_2, [{}])]
			J.sk((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "hp", 100.0)
			J.sk((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "maxHp", 100.0)
			J.sk((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "atk", 10.0)
			L_GameData.foeScale(L__1, 1.0)
			J.fcall(eq_2, [J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "maxHp"), 60.0])
			J.fcall(eq_2, [J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "atk"), 6.0])
			J.fcall(setLvl_2, [10.0])
			var cs = {"lvl": 10.0, "rankI": 0.0, "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker"}
			J.sk((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "raise", 100.0)
			var rc0 = L_GameRuns.raiseChance(cs)
			J.sk((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "raise", 130.0)
			J.fcall(ok_2, [J.ge(L_GameRuns.raiseChance(cs), (J.m_min_v([L_GameRuns.RAISE_MAX, J.m_round((J.n(rc0) * 1.3))]) - 1.0)), "raise x1.3"])
			J.sk_acc((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "gold", 200.0)
			var r_2 = J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1.0}])]])
			J.sk_acc(r_2, "gold", 50.0)
			var g0_1 = J.g(L_GameData.S, "gold")
			L_GameSkillsMarket.bankLoot(r_2)
			J.fcall(eq_2, [(J.n(J.g(L_GameData.S, "gold")) - J.n(g0_1)), 100.0, "gold x2"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			L_GamePlayer.checkTitles()
			J.fcall(eq_2, [J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")])), 0.0, "no titles on a Custom save"])
			L_GameModes.newGameMode("hardened")
			J.fcall(ok_2, [(not J.t(L_GameModes.custEasy())), "Hardened eases nothing"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			L_GamePlayer.checkTitles()
			J.fcall(ok_2, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "g0"), "titles as usual"])
			L_GameModes.newGameMode("custom", {"foeHp": 100.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 0.0})
			J.fcall(ok_2, [L_GameModes.custEasy()])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "forge": 1.0})
			J.fcall(setLvl_2, [10.0])
			J.fcall(ok_2, [(not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))), "sieges off"])
			L_GameModes.newGameMode("custom", {"foeHp": 100.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 50.0})
			L_GamePacing.hurry()   # level 10 on day 1: no dawns to open things
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "forge": 1.0})
			J.fcall(setLvl_2, [10.0])
			J.fcall(ok_2, [J.fcall(L_GamePhasesTown.siegeOpen, [])])
			var gp = L_GamePhasesTown.siegeGap()
			J.sk((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "siege", 100.0)
			var gn = L_GamePhasesTown.siegeGap()
			J.fcall(near_2, [gp, (J.n(gn) * 2.0), 1.0, "half as often"])
			L_GameModes.newGameMode("custom", {"foeHp": 100.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 100.0})
			J.fcall(ok_2, [(not J.t((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")))), "all at 100 is a normal game"])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["custom"] = {"foeHp": 999.0, "foeAtk": "x", "raise": 12.0, "gold": 105.0, "siege": 30.0}
			else: J.sk(bad, "custom", {"foeHp": 999.0, "foeAtk": "x", "raise": 12.0, "gold": 105.0, "siege": 30.0})
			var n_4 = L_GamePlayer.normalizeSave(bad)
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [(n_4.get("custom") if n_4 is Dictionary else J.g(n_4, "custom"))]), J.call_static("JSON", "stringify", [{"foeHp": 200.0, "foeAtk": 100.0, "raise": 50.0, "gold": 110.0, "siege": 50.0}]), "clamped to the steps"])
			J.fcall(invariants_1, ["custom"])
		J.fcall(test_2, ["Custom difficulty: foe HP and attack, raise, gold and siege frequency; easing marks the save and stops titles; Hardened keeps them", _f80])
		var _f81 = func():
			J.fcall(fresh_2, [5.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			var h_1 = J.fcall(renderAll_2, ["chooser"])
			var _t82 = J.mc_test(_RE11, h_1)
			J.fcall(ok_2, [(J.mc_test(_RE12, h_1) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82), "the cards"])
			J.mcall(L_UiInput.ACTIONS, "ngmode", ["custom"])
			J.mcall(L_UiInput.ACTIONS, "ngstep", ["foeHp|1"])
			J.mcall(L_UiInput.ACTIONS, "ngstep", ["siege|-1"])
			var i_5 = 0.0
			var _first83 = true
			while true:
				if not _first83:
					i_5 = J.n(i_5) + 1.0
					pass
				_first83 = false
				if not (J.lt(i_5, 6.0)):
					break
				J.mcall(L_UiInput.ACTIONS, "ngstep", ["siege|-1"])
				pass
			J.fcall(eq_2, [J.g(J.g(L_UiPanels.ngPick(), "c"), "foeHp"), 110.0])
			J.fcall(eq_2, [J.g(J.g(L_UiPanels.ngPick(), "c"), "siege"), 0.0, "siege steps down to off"])
			J.mcall(L_UiInput.ACTIONS, "ngstep", ["siege|1"])
			J.fcall(eq_2, [J.g(J.g(L_UiPanels.ngPick(), "c"), "siege"), 50.0, "and back up to 50%"])
			J.mcall(L_UiInput.ACTIONS, "ngstep", ["raise|1"])
			h_1 = J.fcall(renderAll_2, ["custom"])
			J.fcall(ok_2, [J.mc_test(_RE13, h_1)])
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.fcall(eq_2, [J.g((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "foeHp"), 110.0])
			J.fcall(eq_2, [J.g((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "raise"), 110.0])
			J.fcall(eq_2, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.mcall(L_UiInput.ACTIONS, "ngmode", ["iron"])
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.fcall(ok_2, [(L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))])
			var cx = J.fcall(cdx_2, ["modes"])
			var _t84 = J.mc_test(_RE15, cx)
			var _t85 = (J.mc_test(_RE16, cx) if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else _t84)
			J.fcall(ok_2, [(J.mc_test(_RE17, cx) if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else _t85), "the Codex"])
			var _f86 = func(m_4 = null):
				return (m_4.get("name") if m_4 is Dictionary else J.g(m_4, "name"))
			var _f87 = func(m_5 = null):
				return (m_5.get("desc") if m_5 is Dictionary else J.g(m_5, "desc"))
			var _f88 = func(k_8 = null):
				return J.gi(J.gi(L_GameModes.CUSTOM_KEYS, k_8), 3.0)
			var _f89 = func(id = null):
				return J.g(J.gi(L_GamePlayer.TITLE, id), "name")
			var _f90 = func(id_1 = null):
				return J.g(J.gi(L_GamePlayer.TITLE, id_1), "req")
			var _f91 = func(s_2 = null):
				return (not (s_2 is String and s_2 == "Normal"))
			var _f92 = func(s_3 = null):
				return J.fcall(ok_2, [(not J.eq(J.fcall(tr_, [s_3]), s_3)), ("Turkish: " + J.s(s_3))])
			J.mc_forEach(J.mc_filter(J.mc_concat([], J.mc_map(J.call_static("Object", "values", [L_GameModes.NG_MODES]), _f86), J.mc_map(J.call_static("Object", "values", [L_GameModes.NG_MODES]), _f87), J.mc_map(L_GameModes.CUSTOM_IDS, _f88), J.mc_map(L_GameModes.IRON_TITLES, _f89), J.mc_map(L_GameModes.IRON_TITLES, _f90)), _f91), _f92)
		J.fcall(test_2, ["New game modes on screen: the mode cards, the steps, the save list and the Codex; every line has Turkish", _f81])
	J.fcall(_f71, [])
	var _f93 = func():
		var _d94 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d94.get("test") if _d94 is Dictionary else J.g(_d94, "test"))
		var ok_3 = (_d94.get("ok") if _d94 is Dictionary else J.g(_d94, "ok"))
		var eq_3 = (_d94.get("eq") if _d94 is Dictionary else J.g(_d94, "eq"))
		var _fix_3 = (_d94.get("fix") if _d94 is Dictionary else J.g(_d94, "fix"))
		var fresh_3 = (_d94.get("fresh") if _d94 is Dictionary else J.g(_d94, "fresh"))
		var setLvl_3 = (_d94.get("setLvl") if _d94 is Dictionary else J.g(_d94, "setLvl"))
		var _foe_3 = (_d94.get("foe") if _d94 is Dictionary else J.g(_d94, "foe"))
		var _arena_3 = (_d94.get("arena") if _d94 is Dictionary else J.g(_d94, "arena"))
		var _mkMinion_3 = (_d94.get("mkMinion") if _d94 is Dictionary else J.g(_d94, "mkMinion"))
		var _give_2 = (_d94.get("give") if _d94 is Dictionary else J.g(_d94, "give"))
		var renderAll_3 = (_d94.get("renderAll") if _d94 is Dictionary else J.g(_d94, "renderAll"))
		var cdx_3 = (_d94.get("cdx") if _d94 is Dictionary else J.g(_d94, "cdx"))
		var invariants_2 = (_d94.get("invariants") if _d94 is Dictionary else J.g(_d94, "invariants"))
		var _f95 = func(s_4 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs96 = J.exc_save()
			var _rv97 = L_UiView.trText(s_4)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv97
		var tr_1 = _f95
		var _f98 = func():
			J.call_static("localStorage", "removeItem", [L_GamePlaylog.PLOG_KEY])
			L_GamePlaylog.PLOG = null
			L_GamePlaylog.PLOG_RUN = null
			L_GamePlaylog.PLOG_TAB = null
			L_GamePlaylog.PLOG_OF = null
			L_GamePlaylog.PLOG_HIT = null
		var plogReset = _f98
		var _f99 = func():
			var _f100 = func(e_11 = null):
				return (((((J.s((e_11.get("name") if e_11 is Dictionary else J.g(e_11, "name"))) + "@") + J.s((e_11.get("lvl") if e_11 is Dictionary else J.g(e_11, "lvl")))) + "/") + J.s((e_11.get("maxHp") if e_11 is Dictionary else J.g(e_11, "maxHp")))) + ((":" + J.mc_join((e_11.get("aff") if e_11 is Dictionary else J.g(e_11, "aff")), ",")) if J.t((e_11.get("aff") if e_11 is Dictionary else J.g(e_11, "aff"))) else ""))
			return J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f100), "|")
		var roomSig = _f99
		var _f101 = func():
			var c_2 = L_GamePlaylog.chEncode(123456789.0, false, {"foeHp": 100.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 100.0})
			var d_2 = L_GamePlaylog.chDecode(c_2)
			var _t102 = ((not J.t((d_2.get("iron") if d_2 is Dictionary else J.g(d_2, "iron")))) if J.t((J.eq((d_2.get("s") if d_2 is Dictionary else J.g(d_2, "s")), 123456789.0) if (d_2 is Array or d_2 is Dictionary or (d_2 and d_2 == d_2)) else d_2)) else (J.eq((d_2.get("s") if d_2 is Dictionary else J.g(d_2, "s")), 123456789.0) if (d_2 is Array or d_2 is Dictionary or (d_2 and d_2 == d_2)) else d_2))
			J.fcall(ok_3, [(L_GameModes.custNorm((d_2.get("c") if d_2 is Dictionary else J.g(d_2, "c"))) if (_t102 is Array or _t102 is Dictionary or (_t102 and _t102 == _t102)) else _t102), c_2])
			var ci = L_GamePlaylog.chEncode(4294967295.0, true, {"foeHp": 150.0, "foeAtk": 60.0, "raise": 130.0, "gold": 75.0, "siege": 0.0})
			var di = L_GamePlaylog.chDecode(J.mc_toLowerCase(ci))
			J.fcall(ok_3, [(J.eq((di.get("s") if di is Dictionary else J.g(di, "s")), 4294967295.0) if J.t(((di.get("iron") if di is Dictionary else J.g(di, "iron")) if (di is Array or di is Dictionary or (di and di == di)) else di)) else ((di.get("iron") if di is Dictionary else J.g(di, "iron")) if (di is Array or di is Dictionary or (di and di == di)) else di)), "Ironman, the largest seed, any case"])
			J.fcall(eq_3, [J.call_static("JSON", "stringify", [(di.get("c") if di is Dictionary else J.g(di, "c"))]), J.call_static("JSON", "stringify", [{"foeHp": 150.0, "foeAtk": 60.0, "raise": 130.0, "gold": 80.0, "siege": 0.0}]), "the rules, at their steps"])
			var bad_1 = (J.s(J.mc_slice(c_2, 0.0, (-1.0))) + ("B" if J.eq(J.mc_slice(c_2, (-1.0)), "A") else "A"))
			J.fcall(ok_3, [(not J.t(L_GamePlaylog.chDecode(bad_1))), "a wrong check letter"])
			var _t103 = (not J.t(L_GamePlaylog.chDecode("hello")))
			var _t104 = ((not J.t(L_GamePlaylog.chDecode(""))) if (_t103 is Array or _t103 is Dictionary or (_t103 and _t103 == _t103)) else _t103)
			var _t105 = ((not J.t(L_GamePlaylog.chDecode(null))) if (_t104 is Array or _t104 is Dictionary or (_t104 and _t104 == _t104)) else _t104)
			J.fcall(ok_3, [((not J.t(L_GamePlaylog.chDecode("ZZZZZZZZ-1A"))) if (_t105 is Array or _t105 is Dictionary or (_t105 and _t105 == _t105)) else _t105), "not codes"])
			var r_3 = L_GamePlaylog.chRandom(false)
			J.fcall(ok_3, [L_GamePlaylog.chDecode(r_3), "a random code is valid"])
			J.fcall(ok_3, [L_GamePlaylog.chDecode(((" " + J.mc_toLowerCase(c_2)) + " ")), "spaces and case forgiven"])
		J.fcall(test_3, ["Challenge codes: seed and rules round-trip; a mistyped code fails its check letter", _f101])
		var _f106 = func():
			var code = L_GamePlaylog.chEncode(777.0, false, {})
			var _f107 = func(noise_ = null):
				J.fcall(fresh_3, [1.0])
				L_GamePlaylog.newChallenge(code)
				J.fcall(eq_3, [J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), code])
				J.fcall(setLvl_3, [12.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
				var i_6 = 0.0
				var _first108 = true
				while true:
					if not _first108:
						i_6 = J.n(i_6) + 1.0
						pass
					_first108 = false
					if not (J.lt(i_6, noise_)):
						break
					J.m_random()
					pass
				var shop1 = J.call_static("JSON", "stringify", [L_GameSkillsMarket.shopStock()])
				var mod1 = J.call_static("JSON", "stringify", [L_GameGateRules.dayMod()])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				var room0 = J.fcall(roomSig, [])
				L_GameRuns.flee()
				var i_7 = 0.0
				var _first109 = true
				while true:
					if not _first109:
						i_7 = J.n(i_7) + 1.0
						pass
					_first109 = false
					if not (J.lt(i_7, (J.n(noise_) * 3.0))):
						break
					J.m_random()
					pass
				L_GamePlayer.closeDay()
				var shop2 = J.call_static("JSON", "stringify", [L_GameSkillsMarket.shopStock()])
				var mod2 = J.call_static("JSON", "stringify", [L_GameGateRules.dayMod()])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(1.0)
				var room1 = J.fcall(roomSig, [])
				L_GameRuns.flee()
				var dawn := []
				L_GamePlaylog.chSeeded(func():
					L_GameBoard.dawnStart(); L_GameBoard.dawnSys("raid")
					for x in int(noise_): J.m_random()   # one's raids roll more than another's
					L_GameBoard.dawnSys("appr"); dawn.append(J.m_random()); L_GameBoard.dawnEnd(), 1.0, 9.0)
				return {"shop1": shop1, "mod1": mod1, "room0": room0, "shop2": shop2, "mod2": mod2, "room1": room1, "dawn": J.s(dawn)}
			var play = _f107
			var a_4 = J.fcall(play, [0.0])
			var b_4 = J.fcall(play, [37.0])
			for k_9 in J.keys(a_4):
				J.fcall(eq_3, [J.gi(b_4, k_9), J.gi(a_4, k_9), k_9])
				pass
			var _f110 = func():
				J.fcall(fresh_3, [1.0])
				L_GamePlaylog.newChallenge(L_GamePlaylog.chEncode(778.0, false, {}))
				J.fcall(setLvl_3, [12.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				var _t111 = (J.call_static("JSON", "stringify", [L_GameSkillsMarket.shopStock()]) + "|")
				L_GameRuns.startRun(0.0)
				return (_t111 + J.s(J.fcall(roomSig, [])))
			var other = J.fcall(_f110, [])
			L_GameRuns.flee()
			J.fcall(ok_3, [(not J.eq(other, ((J.s((a_4.get("shop1") if a_4 is Dictionary else J.g(a_4, "shop1"))) + "|") + J.s((a_4.get("room0") if a_4 is Dictionary else J.g(a_4, "room0")))))), "another code, another valley"])
			J.fcall(fresh_3, [12.0])
			var _t112 = (not J.t(L_GamePlaylog.chOn()))
			J.fcall(ok_3, [((not J.has_key(L_GameData.S, "code")) if (_t112 is Array or _t112 is Dictionary or (_t112 and _t112 == _t112)) else _t112)])
			var n_5 = [null]
			n_5[0] = 0.0
			var R0 = J.g(J.builtin("Math"), "random")
			var _f113 = func():
				n_5[0] = J.n(n_5[0]) + 1.0
				return J.fcall(R0, [])
			J.sk(J.builtin("Math"), "random", _f113)
			var _xs114 = J.exc_save()
			L_GameSkillsMarket.shopStock()
			pass
			J.sk(J.builtin("Math"), "random", R0)
			J.exc_restore(_xs114)
			J.fcall(ok_3, [J.gt(n_5[0], 0.0), "a normal game draws from Math.random as before"])
		J.fcall(test_3, ["Challenge codes: the same code makes the same valley, whatever else you do; a normal game is untouched", _f106])
		var _f115 = func():
			J.call_static("localStorage", "removeItem", [L_GamePlaylog.CH_HIST_KEY])
			var code_1 = L_GamePlaylog.chEncode(42.0, true, {"foeHp": 150.0, "foeAtk": 150.0, "raise": 100.0, "gold": 100.0, "siege": 100.0})
			J.fcall(fresh_3, [1.0])
			J.fcall(ok_3, [L_GamePlaylog.newChallenge(code_1)])
			J.fcall(ok_3, [(L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron")), "Ironman"])
			J.fcall(eq_3, [J.g((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")), "foeHp"), 150.0, "its custom rules"])
			J.fcall(ok_3, [(not J.t(L_GameModes.custEasy())), "harder: titles stay"])
			J.fcall(ok_3, [(not J.t(L_GamePlaylog.newChallenge("nope"))), "a bad code starts nothing"])
			var g_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_3, [J.g((g_3.get("code") if g_3 is Dictionary else J.g(g_3, "code")), "c"), code_1])
			J.fcall(eq_3, [J.g((g_3.get("code") if g_3 is Dictionary else J.g(g_3, "code")), "s"), 42.0])
			var bad_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad_2 is Dictionary: bad_2["code"] = {"c": code_1, "s": 43.0}
			else: J.sk(bad_2, "code", {"c": code_1, "s": 43.0})
			J.fcall(ok_3, [(not J.has_key(L_GamePlayer.normalizeSave(bad_2), "code")), "a code that does not match its seed is dropped"])
			if bad_2 is Dictionary: bad_2["code"] = "x"
			else: J.sk(bad_2, "code", "x")
			J.fcall(ok_3, [(not J.has_key(L_GamePlayer.normalizeSave(bad_2), "code"))])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_3, [L_GamePlayer.startNGP(null, [])])
			J.fcall(eq_3, [J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), code_1, "New Game+ keeps the challenge"])
			L_GamePlayer.closeDay()
			var H_1 = L_GamePlaylog.chHist()
			var _t116 = (J.eq(J.g((H_1[0] if H_1 is Array and H_1.size() > 0 else J.gi(H_1, 0.0)), "c"), code_1) if J.t(((float(H_1.size()) if H_1 is Array else J.length_(H_1)) >= 1.0)) else ((float(H_1.size()) if H_1 is Array else J.length_(H_1)) >= 1.0))
			J.fcall(ok_3, [((J.g((H_1[0] if H_1 is Array and H_1.size() > 0 else J.gi(H_1, 0.0)), "iron") != null) if (_t116 is Array or _t116 is Dictionary or (_t116 and _t116 == _t116)) else _t116), "listed with its result"])
			J.fcall(invariants_2, ["code"])
		J.fcall(test_3, ["Challenge codes: the rules come with the code; the save keeps it; New Game+ keeps it; the browser lists the challenges played", _f115])
		var _f117 = func():
			J.fcall(plogReset, [])
			J.fcall(fresh_3, [10.0])
			var n0_1 = J.call_static("JSON", "stringify", [L_GamePlaylog.plogLoad()])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			L_GameRuns.act("strike")
			L_GameRuns.flee()
			J.fcall(eq_3, [J.call_static("JSON", "stringify", [L_GamePlaylog.plogLoad()]), n0_1, "nothing while off"])
			J.mcall(L_UiInput.ACTIONS, "plogon", [])
			J.fcall(ok_3, [L_GamePlaylog.plogOn()])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			L_GameRuns.act("strike")
			L_GameRuns.act("strike")
			var e_12 = L_GamePlaylog.plogRun()
			J.fcall(ok_3, [(J.eq((e_12.get("lv") if e_12 is Dictionary else J.g(e_12, "lv")), 10.0) if J.t((J.eq((e_12.get("g") if e_12 is Dictionary else J.g(e_12, "g")), 0.0) if (e_12 is Array or e_12 is Dictionary or (e_12 and e_12 == e_12)) else e_12)) else (J.eq((e_12.get("g") if e_12 is Dictionary else J.g(e_12, "g")), 0.0) if (e_12 is Array or e_12 is Dictionary or (e_12 and e_12 == e_12)) else e_12)), "the run"])
			J.fcall(eq_3, [J.length_((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms"))), 1.0])
			J.fcall(eq_3, [J.g(J.gi((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms")), 0.0), "acts"), 2.0])
			J.fcall(eq_3, [(e_12.get("acts") if e_12 is Dictionary else J.g(e_12, "acts")), 2.0])
			var _f118 = func(x_3 = null):
				if x_3 is Dictionary: x_3["hp"] = 0.0
				else: J.sk(x_3, "hp", 0.0)
				if x_3 is Dictionary: x_3["dead"] = true
				else: J.sk(x_3, "dead", true)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f118)
			L_GameRuns.roomWon()
			J.fcall(ok_3, [J.g(J.gi((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms")), 0.0), "won"), "the room won"])
			if (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")) and (J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")) > 1.0)):
				L_GameRuns.descend(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors"), 1.0))
				J.fcall(ok_3, [J.g(J.gi((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms")), 1.0), "of"), "the doors it offered"])
				J.fcall(eq_3, [J.g(J.gi((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms")), 1.0), "k"), J.gi(J.g(J.gi((e_12.get("rooms") if e_12 is Dictionary else J.g(e_12, "rooms")), 1.0), "of"), 1.0), "the door taken"])
				pass
			var _r_4 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			L_GameRuns.BLOW = {"n": "Tunnel Rat", "k": "hit"}
			L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1.0)
			L_GameRuns.BLOW = null
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			var _f119 = func(m_6 = null):
				if m_6 is Dictionary: m_6["hp"] = 0.0
				else: J.sk(m_6, "hp", 0.0)
				return 0.0
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f119)
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
				L_GameRuns.defeat()
				pass
			var _t120 = (J.eq(J.g((e_12.get("death") if e_12 is Dictionary else J.g(e_12, "death")), "n"), "Tunnel Rat") if J.t((e_12.get("death") if e_12 is Dictionary else J.g(e_12, "death"))) else (e_12.get("death") if e_12 is Dictionary else J.g(e_12, "death")))
			J.fcall(ok_3, [(J.gt(J.g((e_12.get("death") if e_12 is Dictionary else J.g(e_12, "death")), "hp"), 0.0) if (_t120 is Array or _t120 is Dictionary or (_t120 and _t120 == _t120)) else _t120), "the blow and the HP before it"])
			L_GameRuns.returnTown()
			J.fcall(eq_3, [(e_12.get("out") if e_12 is Dictionary else J.g(e_12, "out")), "death"])
			J.fcall(ok_3, [(not (L_GamePlaylog.PLOG_RUN is Array or L_GamePlaylog.PLOG_RUN is Dictionary or (L_GamePlaylog.PLOG_RUN and L_GamePlaylog.PLOG_RUN == L_GamePlaylog.PLOG_RUN))), "closed"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.mcall(L_UiInput.ACTIONS, "tab", ["market"])
			J.mcall(L_UiInput.ACTIONS, "buypot", ["hp"])
			J.mcall(L_UiInput.ACTIONS, "tab", ["codex"])
			J.mcall(L_UiInput.ACTIONS, "cx", ["modes"])
			var d_3 = L_GamePlaylog.plogDay()
			J.fcall(ok_3, [J.mc_includes((J.g((d_3.get("x") if d_3 is Dictionary else J.g(d_3, "x")), "buy") if J.t(J.g((d_3.get("x") if d_3 is Dictionary else J.g(d_3, "x")), "buy")) else []), "buypot:hp"), "what was bought"])
			var _t121 = J.g(J.g(J.g(L_GamePlaylog.plogLoad(), "seen"), "tabs"), "market")
			J.fcall(ok_3, [(J.g(J.g(J.g(L_GamePlaylog.plogLoad(), "seen"), "cx"), "modes") if (_t121 is Array or _t121 is Dictionary or (_t121 and _t121 == _t121)) else _t121), "what was opened"])
			J.fcall(ok_3, [J.mc_includes(J.g(L_GamePlaylog.plogNever(), "tabs"), "skills"), "never opened: Skills"])
			var ex = J.call_static("JSON", "parse", [L_GamePlaylog.plogExport()])
			J.fcall(eq_3, [(ex.get("kind") if ex is Dictionary else J.g(ex, "kind")), "lotd-play-log"])
			J.fcall(eq_3, [J.length_((ex.get("runs") if ex is Dictionary else J.g(ex, "runs"))), 1.0])
			J.fcall(ok_3, [J.call_static("Array", "isArray", [J.g((ex.get("never") if ex is Dictionary else J.g(ex, "never")), "cx")]), "valid JSON with the systems never opened"])
			L_GamePlaylog.plogFlush(true)
			J.fcall(ok_3, [J.eq(J.length_(J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", [L_GamePlaylog.PLOG_KEY])]), "runs")), 1.0), "kept under its own key, not the save"])
			J.fcall(ok_3, [(not J.mc_includes(J.call_static("JSON", "stringify", [L_GamePlayer.snapshot()]), "lotd-play-log"))])
			var p = L_GamePlaylog.plogLoad()
			var big = J.mc_repeat("x", 5000.0)
			var i_8 = 0.0
			var _first122 = true
			while true:
				if not _first122:
					i_8 = J.n(i_8) + 1.0
					pass
				_first122 = false
				if not (J.lt(i_8, 60.0)):
					break
				J.mc_push((p.get("runs") if p is Dictionary else J.g(p, "runs")), {"key": ("f" + J.s(i_8)), "g": 0.0, "d": 1.0, "lv": 1.0, "h": 0.0, "rooms": [], "acts": 0.0, "ms": 0.0, "out": "left", "pad": big})
				pass
			var j = L_GamePlaylog.plogPrune(p, 100000.0)
			var _t123 = ((J.length_((p.get("runs") if p is Dictionary else J.g(p, "runs"))) < 61.0) if J.t(((float(j.size()) if j is Array else J.length_(j)) <= 100000.0)) else ((float(j.size()) if j is Array else J.length_(j)) <= 100000.0))
			J.fcall(ok_3, [(J.gt((p.get("pruned") if p is Dictionary else J.g(p, "pruned")), 0.0) if (_t123 is Array or _t123 is Dictionary or (_t123 and _t123 == _t123)) else _t123), "the oldest pruned"])
			J.fcall(ok_3, [J.eq(J.g(J.gi((p.get("runs") if p is Dictionary else J.g(p, "runs")), (J.length_((p.get("runs") if p is Dictionary else J.g(p, "runs"))) - 1.0)), "key"), "f59"), "the newest kept"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			J.mcall(L_UiInput.ACTIONS, "plogclr", [])
			J.mcall(L_UiInput.ACTIONS, "plogclr", [])
			J.fcall(eq_3, [J.length_(J.g(L_GamePlaylog.plogLoad(), "runs")), 0.0, "cleared"])
			J.fcall(ok_3, [L_GamePlaylog.plogOn(), "still on"])
			J.mcall(L_UiInput.ACTIONS, "plogoff", [])
			J.fcall(ok_3, [(not J.t(L_GamePlaylog.plogOn()))])
			J.fcall(plogReset, [])
		J.fcall(test_3, ["Play log: off until turned on; records runs, rooms, choices, the fatal blow, town spending and tabs; prunes the oldest", _f117])
		var _f124 = func():
			J.fcall(plogReset, [])
			J.fcall(fresh_3, [8.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "play"
			else: J.sk(L_UiIcons.ui, "tab", "play")
			var h_2 = J.fcall(renderAll_3, ["play off"])
			J.fcall(ok_3, [J.mc_test(_RE18, h_2), "offers to turn it on"])
			J.mcall(L_UiInput.ACTIONS, "plogon", [])
			var p_1 = L_GamePlaylog.plogLoad()
			J.mc_push((p_1.get("runs") if p_1 is Dictionary else J.g(p_1, "runs")), {"key": "a", "g": 0.0, "d": 1.0, "lv": 8.0, "h": 0.0, "rooms": [{"i": 0.0, "k": "fight", "acts": 4.0, "won": 1.0}, {"i": 1.0, "k": "elite", "of": ["fight", "elite"], "acts": 6.0}], "acts": 10.0, "ms": 240000.0, "out": "death", "death": {"rm": 1.0, "n": "Tunnel Rat", "k": "crit", "hp": 12.0, "sh": 0.0}}, {"key": "b", "g": 1.0, "d": 2.0, "lv": 9.0, "h": 0.0, "rooms": [{"i": 0.0, "k": "fight", "acts": 3.0, "won": 1.0}], "acts": 3.0, "ms": 60000.0, "out": "clear"})
			J.mc_push((p_1.get("days") if p_1 is Dictionary else J.g(p_1, "days")), {"d": 1.0, "x": {"buy": ["buyitem:0"]}, "tab": {"market": 120000.0, "gates": 30000.0}})
			h_2 = J.fcall(renderAll_3, ["play"])
			var _t125 = J.mc_test(_RE19, h_2)
			var _t126 = (J.mc_test(_RE20, h_2) if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else _t125)
			var _t127 = (J.mc_test(_RE21, h_2) if (_t126 is Array or _t126 is Dictionary or (_t126 and _t126 == _t126)) else _t126)
			var _t128 = (J.mc_test(_RE22, h_2) if (_t127 is Array or _t127 is Dictionary or (_t127 and _t127 == _t127)) else _t127)
			J.fcall(ok_3, [(J.mc_test(_RE23, h_2) if (_t128 is Array or _t128 is Dictionary or (_t128 and _t128 == _t128)) else _t128), "How I play"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			if L_GameData.S is Dictionary: L_GameData.S["code"] = {"c": L_GamePlaylog.chEncode(5.0, false, {}), "s": 5.0}
			else: J.sk(L_GameData.S, "code", {"c": L_GamePlaylog.chEncode(5.0, false, {}), "s": 5.0})
			J.call_static("localStorage", "setItem", [L_GamePlaylog.CH_HIST_KEY, J.call_static("JSON", "stringify", [[{"c": J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), "day": 3.0, "lvl": 5.0, "gates": 1.0, "tower": 0.0, "iron": null}]])])
			h_2 = J.fcall(renderAll_3, ["rec"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.mcall(L_UiInput.ACTIONS, "ngmode", ["code"])
			h_2 = J.fcall(renderAll_3, ["code card"])
			J.fcall(ok_3, [J.mc_test(_RE25, h_2), "the code box"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngcode"] = "bad"
			else: J.sk(L_UiIcons.ui, "ngcode", "bad")
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.fcall(ok_3, [J.mc_test(_RE26, (J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m") if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))), "a bad code is refused"])
			J.mcall(L_UiInput.ACTIONS, "ngcode", ["iron"])
			J.fcall(ok_3, [J.g(L_GamePlaylog.chDecode((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode"))), "iron"), "a random Ironman code"])
			h_2 = J.fcall(renderAll_3, ["code ok"])
			J.fcall(ok_3, [J.mc_test(_RE27, h_2)])
			var code_2 = (L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode"))
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.fcall(eq_3, [J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), code_2])
			J.fcall(ok_3, [(L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))])
			var cx_1 = J.add(J.fcall(cdx_3, ["codes"]), J.fcall(cdx_3, ["playlog"]))
			var _t130 = J.mc_test(_RE28, cx_1)
			J.fcall(ok_3, [(_t130 if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else J.mc_test(_RE29, cx_1))])
			J.fcall(ok_3, [J.mc_test(_RE30, cx_1)])
			var _f131 = func(s_5 = null):
				var _f132 = func(x_4 = null):
					return J.mc_trim(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(x_4, J.re("&middot;", "g"), "·"), J.re("&#39;", "g"), "'"), J.re("&amp;", "g"), "&"), J.re("&[a-z#0-9]+;", "gi"), " "))
				var _f133 = func(x_5 = null):
					return J.mc_test(_RE31, x_5)
				return J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(s_5, J.re("<[^>]+>", "g"), "\u0001"), "\u0001"), _f132), _f133)
			var strip = _f131
			J.fcall(fresh_3, [8.0])
			if L_GameData.S is Dictionary: L_GameData.S["code"] = {"c": L_GamePlaylog.chEncode(5.0, false, {}), "s": 5.0}
			else: J.sk(L_GameData.S, "code", {"c": L_GamePlaylog.chEncode(5.0, false, {}), "s": 5.0})
			J.mcall(L_UiInput.ACTIONS, "plogon", [])
			var q = L_GamePlaylog.plogLoad()
			J.mc_push((q.get("runs") if q is Dictionary else J.g(q, "runs")), {"key": "a", "g": 0.0, "d": 1.0, "lv": 8.0, "h": 0.0, "rooms": [{"i": 0.0, "k": "fight", "acts": 4.0, "won": 1.0}, {"i": 1.0, "k": "elite", "of": ["fight", "elite"], "acts": 6.0}], "acts": 10.0, "ms": 240000.0, "out": "death", "death": {"rm": 1.0, "n": "Tunnel Rat", "k": "crit", "hp": 12.0, "sh": 0.0}})
			J.mc_push((q.get("days") if q is Dictionary else J.g(q, "days")), {"d": 1.0, "x": {}, "tab": {"market": 120000.0}})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngcode"] = L_GamePlaylog.chEncode(9.0, true, {"foeHp": 60.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 0.0})
			else: J.sk(L_UiIcons.ui, "ngcode", L_GamePlaylog.chEncode(9.0, true, {"foeHp": 60.0, "foeAtk": 100.0, "raise": 100.0, "gold": 100.0, "siege": 0.0}))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ng"] = {"mode": "code"}
			else: J.sk(L_UiIcons.ui, "ng", {"mode": "code"})
			var lines = J.mc_concat(J.fcall(strip, [J.add(J.add(J.add(J.add(J.add(LT_GameTests.shown(L_UiLedger.playHTML()), LT_GameTests.shown(L_UiLedger.challengeRecHTML())), LT_GameTests.shown(L_UiLedger.plogRecHTML())), LT_GameTests.shown(L_UiPanels.ngModesHTML())), L_UiCodex.codexSection("codes")), L_UiCodex.codexSection("playlog"))]), [J.g((L_GameModes.NG_MODES.get("code") if L_GameModes.NG_MODES is Dictionary else J.g(L_GameModes.NG_MODES, "code")), "name"), J.g((L_GameModes.NG_MODES.get("code") if L_GameModes.NG_MODES is Dictionary else J.g(L_GameModes.NG_MODES, "code")), "desc")], L_GamePlaylog.CH_SEEDED)
			var _f134 = func(D_ = null):
				return (D_.get("name") if D_ is Dictionary else J.g(D_, "name"))
			var names = J.mc_concat(["Tunnel Rat", "Normal", J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), (L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode"))], J.mc_map(L_GameData.DUNGEONS, _f134))
			for s_6 in J.iter(lines):
				if not J.mc_includes(names, s_6):
					var _t135 = (not J.eq(J.fcall(tr_1, [s_6]), s_6))
					J.fcall(ok_3, [(_t135 if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else J.mc_test(_RE32, s_6)), ("Turkish: " + J.s(s_6))])
					pass
				pass
			J.mcall(L_UiInput.ACTIONS, "plogoff", [])
			J.fcall(plogReset, [])
			J.call_static("localStorage", "removeItem", [L_GamePlaylog.CH_HIST_KEY])
		J.fcall(test_3, ["Play log on screen: How I play, Records, the challenge card at New game, the Codex; every line has Turkish", _f124])
		var _f136 = func():
			var log_ = {"kind": "lotd-play-log", "game": {"code": null}, "runs": [{"g": 0.0, "lv": 5.0, "h": 0.0, "out": "clear", "rooms": [{"acts": 4.0, "k": "fight"}, {"acts": 3.0, "k": "elite", "of": ["fight", "elite"]}]}, {"g": 0.0, "lv": 6.0, "h": 0.0, "out": "death", "death": {"rm": 2.0, "n": "Tunnel Rat", "k": "hit"}, "rooms": [{"acts": 5.0, "k": "fight"}]}, {"g": 3.0, "lv": 40.0, "h": 0.0, "out": "clear", "rooms": []}, {"g": "t", "lv": 20.0, "out": "left", "rooms": []}], "never": {"tabs": ["skills"], "cx": ["modes"], "bld": []}}
			var bot = [{"g": 0.0, "l": 5.0, "h": 0.0, "c": 1.0, "rm": 4.0, "t": 12.0}, {"g": 0.0, "l": 6.0, "h": 0.0, "c": 1.0, "rm": 4.0, "t": 16.0}, {"g": 0.0, "l": 7.0, "h": 0.0, "c": 1.0, "rm": 4.0, "t": 12.0}, {"g": 0.0, "l": 6.0, "h": 0.0, "c": 0.0, "rm": 2.0, "t": 9.0}]
			var o_5 = J.mcall(LT_ReplayLog.LOTD_REPLAY, "compare", [log_, bot, {"fight": 9.0, "elite": 1.0}, ["E Rat Warren"]])
			J.fcall(eq_3, [(o_5.get("matched") if o_5 is Dictionary else J.g(o_5, "matched")), 2.0])
			J.fcall(eq_3, [(o_5.get("unmatched") if o_5 is Dictionary else J.g(o_5, "unmatched")), 1.0, "no bot ran gate B at level 40"])
			J.fcall(eq_3, [(o_5.get("human") if o_5 is Dictionary else J.g(o_5, "human")), "50%"])
			J.fcall(eq_3, [(o_5.get("bot") if o_5 is Dictionary else J.g(o_5, "bot")), "75%"])
			J.fcall(eq_3, [J.length_((o_5.get("avoided") if o_5 is Dictionary else J.g(o_5, "avoided"))), 1.0, "the bot clears that room 75% of the time"])
			J.fcall(eq_3, [(o_5.get("actsHuman") if o_5 is Dictionary else J.g(o_5, "actsHuman")), 4.0])
			var _f137 = func(d_4 = null):
				var _t138 = (J.eq((d_4.get("human") if d_4 is Dictionary else J.g(d_4, "human")), "100%") if J.t(J.eq((d_4.get("door") if d_4 is Dictionary else J.g(d_4, "door")), "elite")) else J.eq((d_4.get("door") if d_4 is Dictionary else J.g(d_4, "door")), "elite"))
				return (J.eq((d_4.get("bot") if d_4 is Dictionary else J.g(d_4, "bot")), "10%") if (_t138 is Array or _t138 is Dictionary or (_t138 and _t138 == _t138)) else _t138)
			J.fcall(ok_3, [J.mc_some((o_5.get("doors") if o_5 is Dictionary else J.g(o_5, "doors")), _f137), "doors: human and bot"])
			var _f139 = func(l_1 = null):
				return J.mc_test(_RE33, l_1)
			J.fcall(ok_3, [J.mc_some(J.mcall(LT_ReplayLog.LOTD_REPLAY, "lines", [o_5]), _f139)])
			var threw = false
			var _xs140 = J.exc_save()
			J.mcall(LT_ReplayLog.LOTD_REPLAY, "compare", [{"runs": []}, [], {}])
			pass
			if J.exc != null:
				var _e_13 = J.exc_take()
				threw = true
				pass
			J.exc_restore(_xs140)
			J.fcall(ok_3, [threw, "not a play log"])
		J.fcall(test_3, ["Bot replay: a play log set beside the bot at matched gates and levels", _f136])
	J.fcall(_f93, [])

static var _RE0 = J.re("New Game\\+ 1", "")
static var _RE1 = J.re("data-a=\"ascpick\"", "")
static var _RE2 = J.re("Pick a rule for ascension level 1", "")
static var _RE3 = J.re("Ascension", "")
static var _RE4 = J.re("written over", "")
static var _RE5 = J.re("Written Over", "")
static var _RE6 = J.re("^Ink-Wet ", "")
static var _RE7 = J.re("Written over", "")
static var _RE8 = J.re("data-a=\"carrypick\"", "")
static var _RE9 = J.re("Soul", "")
static var _RE10 = J.re("cannot be saved to a slot", "")
static var _RE11 = J.re("data-a=\"ngmode\" data-k=\"iron\"", "")
static var _RE12 = J.re("data-a=\"ngmode\" data-k=\"custom\"", "")
static var _RE13 = J.re("will earn no titles", "")
static var _RE14 = J.re("Custom", "")
static var _RE15 = J.re("Ironman", "")
static var _RE16 = J.re("Siege frequency", "")
static var _RE17 = J.re("Iron Keeper", "")
static var _RE18 = J.re("data-a=\"plogon\"", "")
static var _RE19 = J.re("Deaths by cause", "")
static var _RE20 = J.re("Tunnel Rat", "")
static var _RE21 = J.re("Actions a fight", "")
static var _RE22 = J.re("Doors chosen", "")
static var _RE23 = J.re("Never opened", "")
static var _RE25 = J.re("id=\"ngcode\"", "")
static var _RE26 = J.re("not valid", "")
static var _RE27 = J.re("Rules: Ironman", "")
static var _RE28 = J.re("same valley", "")
static var _RE29 = J.re("everyone with the same code", "")
static var _RE30 = J.re("2 MB", "")
static var _RE31 = J.re("[A-Za-z]{2}", "")
static var _RE32 = J.re("^[\\d\\s·.%:,\\-A-Z]+$", "")
static var _RE33 = J.re("never opened by the human: tabs skills", "")
