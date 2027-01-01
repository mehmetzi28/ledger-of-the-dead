# Translated from src/groups/guidance.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Guidance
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
		var _seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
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
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "stats"])
				L_GameSkillsMarket.dismissTip("stats")
				J.fcall(eq, [L_GameSkillsMarket.currentTip(), null])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "skill"])
				J.sk((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off", 1.0)
				J.fcall(eq, [L_GameSkillsMarket.currentTip(), null])
				J.del((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")
				L_GameSkillsMarket.dismissTip("skill")
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "battle"])
			var _f5 = func():
				var _f6 = func():
					var _f7 = func(t = null):
						J.mcall(t, "when", [])
					return J.mc_forEach(L_GameSkillsMarket.TIPS, _f7)
				var all = _f6
				J.fcall(all, [])
				J.fcall(arena, [[J.fcall(foe, [])], 3.0])
				J.fcall(all, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
				else: J.sk(L_GameData.S, "mode", "raise")
				J.fcall(all, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "defeat"
				else: J.sk(L_GameData.S, "mode", "defeat")
				J.fcall(all, [])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 12.0)
				J.fcall(all, [])
			return J.fcall(J.get_global("steps"), [["shown one at a time, the first time they apply", _f4], ["no tip throws in any screen", _f5]])
		J.fcall(test, ["Tips: shown one at a time, the first time they apply; no tip throws in any screen", _f3])
		var _f8 = func():
			var _f9 = func():
				var _f10 = func(h = null):
					var _t11 = J.mc_match(h, J.re("class=\"tip\"", "g"))
					return J.length_((_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else []))
				var tips = _f10
				L_GamePlayer.newGame()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_1 = J.fcall(renderAll, ["fresh game"])
				J.fcall(ok, [LT_GameTests.says(h_1, ["Spend your 3 points"]), "the stats tip"])
				J.fcall(ok, [(not J.mc_test(_RE1, h_1)), "the intro story note waits"])
				J.fcall(ok, [J.mc_test(_RE2, h_1), "the real notice still shows"])
				J.mcall(L_UiInput.ACTIONS, "dismiss", [])
				var _f12 = func(n = null):
					return J.eq((n.get("c") if n is Dictionary else J.g(n, "c")), "story")
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f12), "Dismiss keeps the note it hid"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				h_1 = J.fcall(renderAll, ["points spent"])
				J.fcall(eq, [J.fcall(tips, [h_1]), 0.0])
				J.fcall(ok, [J.mc_test(_RE1, h_1), "then the story note shows"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				h_1 = J.fcall(renderAll, ["first fight"])
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "battle", "before the first fight: how a fight works"])
				J.mcall(L_UiInput.ACTIONS, "tip", ["battle"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
				else: J.sk(L_GameData.S, "mode", "raise")
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse, [])])
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "raise", "then raising"])
				J.fcall(mkMinion, [{"traits": [J.gi(J.call_static("Object", "keys", [L_GameSkillsMarket.TRAITS]), 0.0)]}])
				J.mcall(L_UiInput.ACTIONS, "tip", ["raise"])
				J.fcall(eq, [J.g(L_GameSkillsMarket.currentTip(), "id"), "trait", "after the first raise: its trait"])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), {"m": "From the Ledger, \"x\": y", "c": "story"})
				J.fcall(eq, [L_GameSkillsMarket.currentTip(), null, "a room log with a story note holds the tip for the next screen"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events", [])
				J.mcall(L_UiInput.ACTIONS, "tipsoff", [])
				J.fcall(eq, [L_GameSkillsMarket.currentTip(), null])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 3.0)
				L_GamePlayer.notify("From the Ledger, \"x\": y", "story")
				h_1 = J.fcall(renderAll, ["tips off"])
				J.fcall(eq, [J.fcall(tips, [h_1]), 0.0, "Stop showing tips stops all"])
				J.fcall(ok, [J.mc_test(_RE1, h_1), "story with tips off"])
			var _f13 = func():
				J.fcall(fresh, [])
				var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				if old is Dictionary: old["tips"] = {"stats": 1.0, "battle": 1.0, "gone_tip": 1.0}
				else: J.sk(old, "tips", {"stats": 1.0, "battle": 1.0, "gone_tip": 1.0})
				var g = L_GamePlayer.normalizeSave(old)
				J.fcall(ok, [(J.g((g.get("tips") if g is Dictionary else J.g(g, "tips")), "gone_tip") if J.t((J.g((g.get("tips") if g is Dictionary else J.g(g, "tips")), "stats") if (g is Array or g is Dictionary or (g and g == g)) else g)) else (J.g((g.get("tips") if g is Dictionary else J.g(g, "tips")), "stats") if (g is Array or g is Dictionary or (g and g == g)) else g))])
				L_GamePlayer.adoptSave(g)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 3.0)
				J.fcall(eq, [L_GameSkillsMarket.currentTip(), null, "stats seen"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				var _t14 = (not J.t(L_GameSkillsMarket.currentTip()))
				J.fcall(ok, [(_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else (not J.eq(J.g(L_GameSkillsMarket.currentTip(), "id"), "battle"))), "battle seen"])
			return J.fcall(J.get_global("steps"), [["one guidance box at a time; a story note waits under a tip, the next tip follows what you did", _f9], ["an old save with seen tips (and an unknown one) loads and skips them", _f13]])
		J.fcall(test, ["Tips: one guidance box at a time; a story note waits under a tip, the next tip follows what you did; an old save with seen tips (and an unknown one) loads and skips them", _f8])
	J.fcall(_f1, [])
	var _f15 = func():
		var test_1 = [null]
		var ok_1 = [null]
		var eq_1 = [null]
		var fix_1 = [null]
		var fresh_1 = [null]
		var setLvl_1 = [null]
		var foe_1 = [null]
		var arena_1 = [null]
		var corpse_1 = [null]
		var raiseScene_1 = [null]
		var renderAll_1 = [null]
		var cdx_1 = [null]
		var card = [null]
		var tuned = [null]
		var _fn16 = func(fn = null):
			var keep = J.call_static("JSON", "stringify", [{"armor": (L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), "foeAtk": (L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), "gate": (L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate"))}])
			var _f17 = func(r = null):
				return (r.get("lv") if r is Dictionary else J.g(r, "lv"))
			var lv = J.mc_map(L_GameData.RK, _f17)
			var _xs18 = J.exc_save()
			J.fcall(fn, [])
			pass
			var k = J.call_static("JSON", "parse", [keep])
			if L_GameData.DIFF is Dictionary: L_GameData.DIFF["armor"] = (k.get("armor") if k is Dictionary else J.g(k, "armor"))
			else: J.sk(L_GameData.DIFF, "armor", (k.get("armor") if k is Dictionary else J.g(k, "armor")))
			if L_GameData.DIFF is Dictionary: L_GameData.DIFF["foeAtk"] = (k.get("foeAtk") if k is Dictionary else J.g(k, "foeAtk"))
			else: J.sk(L_GameData.DIFF, "foeAtk", (k.get("foeAtk") if k is Dictionary else J.g(k, "foeAtk")))
			if L_GameData.DIFF is Dictionary: L_GameData.DIFF["gate"] = (k.get("gate") if k is Dictionary else J.g(k, "gate"))
			else: J.sk(L_GameData.DIFF, "gate", (k.get("gate") if k is Dictionary else J.g(k, "gate")))
			var _f19 = func(r_1 = null, i = null):
				if r_1 is Dictionary: r_1["lv"] = J.gi(lv, i)
				else: J.sk(r_1, "lv", J.gi(lv, i))
			J.mc_forEach(L_GameData.RK, _f19)
			J.exc_restore(_xs18)
		tuned[0] = _fn16
		var _d20 = J.g(J.builtin("window"), "LOTD_T")
		test_1[0] = (_d20.get("test") if _d20 is Dictionary else J.g(_d20, "test"))
		ok_1[0] = (_d20.get("ok") if _d20 is Dictionary else J.g(_d20, "ok"))
		eq_1[0] = (_d20.get("eq") if _d20 is Dictionary else J.g(_d20, "eq"))
		fix_1[0] = (_d20.get("fix") if _d20 is Dictionary else J.g(_d20, "fix"))
		fresh_1[0] = (_d20.get("fresh") if _d20 is Dictionary else J.g(_d20, "fresh"))
		setLvl_1[0] = (_d20.get("setLvl") if _d20 is Dictionary else J.g(_d20, "setLvl"))
		foe_1[0] = (_d20.get("foe") if _d20 is Dictionary else J.g(_d20, "foe"))
		arena_1[0] = (_d20.get("arena") if _d20 is Dictionary else J.g(_d20, "arena"))
		corpse_1[0] = (_d20.get("corpse") if _d20 is Dictionary else J.g(_d20, "corpse"))
		raiseScene_1[0] = (_d20.get("raiseScene") if _d20 is Dictionary else J.g(_d20, "raiseScene"))
		renderAll_1[0] = (_d20.get("renderAll") if _d20 is Dictionary else J.g(_d20, "renderAll"))
		cdx_1[0] = (_d20.get("cdx") if _d20 is Dictionary else J.g(_d20, "cdx"))
		var _f21 = func(h_2 = null, name = null):
			for g in L_Screens.data()["gboard"].tiles:
				if g.name == name: return g.tip + " · " + g.shutw
			return ""
		card[0] = _f21
		var _f22 = func():
			var _f23 = func():
				J.fcall(eq_1[0], [J.mc_join(L_GameData.REC_BASE), "1,5,10,15,20,25,31", "measured with the market bot (byLvl, R31); re-measure before changing"])
				var _f24 = func():
					var _f25 = func(a = null, i_2 = null):
						J.si((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), i_2, (a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)))
						J.si((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), i_2, (a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0)))
						J.si((L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate")), i_2, (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)))
						J.sk(J.gi(L_GameData.RK, i_2), "lv", (a[3] if a is Array and a.size() > 3 else J.gi(a, 3.0)))
					J.mc_forEach(L_GameData.REC_AT, _f25)
					var i_3 = 0.0
					var _first26 = true
					while true:
						if not _first26:
							i_3 = J.n(i_3) + 1.0
							pass
						_first26 = false
						if not (J.lt(i_3, 7.0)):
							break
						J.fcall(eq_1[0], [L_GameData.gateRec(i_3), J.gi(L_GameData.REC_BASE, i_3), (J.s(J.gi(L_GameData.RANKS, i_3)) + " at the measured tuning")])
						pass
				J.fcall(tuned[0], [_f24])
				var i_4 = 0.0
				var _first27 = true
				while true:
					if not _first27:
						i_4 = J.n(i_4) + 1.0
						pass
					_first27 = false
					if not (J.lt(i_4, 7.0)):
						break
					J.fcall(ok_1[0], [J.ge(L_GameData.gateRec(i_4), J.g(J.gi(L_GameData.RK, i_4), "unlock")), (J.s(J.gi(L_GameData.RANKS, i_4)) + " recommendation below its unlock level")])
					J.fcall(ok_1[0], [J.le(J.m_abs(L_GameData.recShift(i_4)), L_GameData.REC_DRIFT), (((J.s(J.gi(L_GameData.RANKS, i_4)) + " tuning moved the advice ") + J.mc_toFixed(L_GameData.recShift(i_4), 1.0)) + " levels: re-measure with node tests/run-balance.js '{\"byLvl\":true}' and update REC_BASE and REC_AT")])
					pass
			var _f28 = func():
				var _f29 = func():
					J.si((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 1.0, 0.74)
					J.si((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), 1.0, 1.4)
					J.fcall(eq_1[0], [L_GameData.gateRec(1.0), 8.0, "more armor and harder hits"])
					J.si((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 1.0, 0.5)
					J.si((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), 1.0, 0.85)
					J.fcall(ok_1[0], [J.lt(L_GameData.gateRec(1.0), 5.0), "less armor, easier"])
					J.si((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), 2.0, 2.0)
					J.fcall(ok_1[0], [J.gt(L_GameData.gateRec(2.0), 10.0), "harder hits"])
					var _o30 = (L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate"))
					var _k31 = 3.0
					var _t32 = (J.n(J.gi(_o30, _k31)) * 1.2)
					J.si(_o30, _k31, _t32)
					J.fcall(ok_1[0], [J.gt(L_GameData.gateRec(3.0), 15.0), "stronger foes"])
					var _o33 = (L_GameData.RK[4] if L_GameData.RK is Array and L_GameData.RK.size() > 4 else J.gi(L_GameData.RK, 4.0))
					var _t34 = J.add((_o33.get("lv") if _o33 is Dictionary else J.g(_o33, "lv")), 2.0)
					if _o33 is Dictionary: _o33["lv"] = _t34
					else: J.sk(_o33, "lv", _t34)
					J.fcall(eq_1[0], [L_GameData.gateRec(4.0), 22.0, "two foe levels, two hero levels"])
					J.fcall(eq_1[0], [L_GameData.gateRec(0.0), 1.0, "other gates untouched"])
					J.fcall(eq_1[0], [L_GameData.gateRec(5.0), 25.0])
				return J.fcall(tuned[0], [_f29])
			return J.fcall(J.get_global("steps"), [["measured per gate, at or above its unlock, and not drifted far from the measurement", _f23], ["follows a gate's armor, foe attack, gate multiplier and foe level", _f28]])
		J.fcall(test_1[0], ["Recommended level: measured per gate, at or above its unlock, and not drifted far from the measurement; follows a gate's armor, foe attack, gate multiplier and foe level", _f22])
		var _f35 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			var c = J.fcall(card[0], [J.fcall(renderAll_1[0], ["locked"]), "Sunken Crypt"])
			J.fcall(ok_1[0], [LT_GameTests.says(c, ["Sealed · Lv 4"])])
			J.fcall(ok_1[0], [J.eq(L_Screens._danger(1)[1], 5.0)])
			J.fcall(ok_1[0], [(not J.mc_test(_RE5, c)), "old band gone"])
			var _f36 = func(l = null):
				J.fcall(setLvl_1[0], [l])
				return J.s(L_Screens._danger(1)[0]).to_lower()
			var lab = _f36
			J.fcall(eq_1[0], [J.fcall(lab, [4.0]), "hard"])
			J.fcall(eq_1[0], [J.fcall(lab, [5.0]), "fair"])
			J.fcall(eq_1[0], [J.fcall(lab, [8.0]), "fair"])
			J.fcall(eq_1[0], [J.fcall(lab, [9.0]), "easy"])
			var _f38 = func():
				J.si((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 1.0, 0.5)
				J.fcall(eq_1[0], [J.fcall(lab, [4.0]), "fair", "the label follows the tuning"])
				J.fcall(ok_1[0], [J.mc_test(_RE7, J.fcall(card[0], [J.fcall(renderAll_1[0], ["tuned"]), "Sunken Crypt"]))])
			J.fcall(tuned[0], [_f38])
			J.fcall(ok_1[0], [J.mc_test(_RE8, J.fcall(cdx_1[0], ["gates"])), "Codex"])
			J.fcall(eq_1[0], [L_UiView.trText("Recommended Lv 7+"), "Önerilen Sv 7+"])
			J.fcall(eq_1[0], [L_UiView.trText("Opens at level 4, recommended from level 7. Armor 66%. Clear bonus 90 XP."), "4 seviyede açılır, önerilen seviye 7. Zırh %66. Temizleme ödülü 90 TP."])
		J.fcall(test_1[0], ["Recommended level: the gate card states it apart from the label it drives, locked or not, in Turkish too", _f35])
		var _f39 = func():
			J.fcall(eq_1[0], [J.mc_join(L_GameData.REC_TIER), "1,0.2,0.18,0.13", "measured with the tier probe (re-measured 2026-11-26 after the Soul Tether); re-measure before changing"])
			J.fcall(eq_1[0], [J.mc_join(L_GameData.REC_TIER_GATE[3]), "1,0.25,0.265,0.2", "the B gate's own shares (B11, tier probe 2026-12-17); re-measure before changing"])
			var _f40 = func(h_3 = null):
				return (h_3.get("foe") if h_3 is Dictionary else J.g(h_3, "foe"))
			J.fcall(eq_1[0], [J.mc_join(L_GameData.REC_TIER_F), J.mc_join(J.mc_map(L_GameGateRules.HEAT, _f40)), "HEAT foe values at the measurement"])
			var i_5 = 0.0
			var _first41 = true
			while true:
				if not _first41:
					i_5 = J.n(i_5) + 1.0
					pass
				_first41 = false
				if not (J.lt(i_5, 6.0)):
					break
				J.fcall(eq_1[0], [L_GameData.tierRec(i_5, 0.0), L_GameData.gateRec(i_5), (J.s(J.gi(L_GameData.RANKS, i_5)) + " Normal is the gate advice")])
				var h_4 = 1.0
				var _first42 = true
				while true:
					if not _first42:
						h_4 = J.n(h_4) + 1.0
						pass
					_first42 = false
					if not (J.lt(h_4, (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)))):
						break
					J.fcall(ok_1[0], [J.gt(L_GameData.tierRec(i_5, h_4), L_GameData.tierRec(i_5, (J.n(h_4) - 1.0))), ((((J.s(J.gi(L_GameData.RANKS, i_5)) + " ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, h_4), "name"))) + " above ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, (J.n(h_4) - 1.0)), "name")))])
					J.fcall(ok_1[0], [J.le(J.m_abs((J.n(L_GameData.tierRaw(i_5, h_4, J.g(J.gi(L_GameGateRules.HEAT, h_4), "foe"))) - J.n(L_GameData.tierRaw(i_5, h_4, J.gi(L_GameData.REC_TIER_F, h_4))))), L_GameData.REC_DRIFT), (((J.s(J.gi(L_GameData.RANKS, i_5)) + " ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, h_4), "name"))) + ": HEAT moved the advice: re-measure with the tiers probe")])
					pass
				pass
			var _f43 = func(i_6 = null):
				var _f44 = func(h_5 = null):
					return L_GameData.tierRec(i_6, h_5)
				return J.mc_join(J.mc_map([1.0, 2.0, 3.0], _f44), "/")
			J.fcall(eq_1[0], [J.mc_join(J.mc_map([2.0, 3.0, 4.0, 5.0], _f43), " "), "13/14/15 19/23/26 24/27/29 30/33/36", "C to S as modeled (probe 2026-11-26 after the Soul Tether, market, first ~75%: Hard/Brutal/Nightmare C 13/14/16, A 24/26/28, S 28/30/34; B on its own shares, probe R41: B Brutal 57% at 22, 91% at 24, Nightmare 41% at 24, 85% at 26)"])
		J.fcall(test_1[0], ["Recommended level per difficulty: rises with the tier, measured shares, and not drifted from the measured HEAT", _f39])
		var _f45 = func():
			var keep_1 = J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe")
			var _xs46 = J.exc_save()
			var a_1 = L_GameData.tierRec(3.0, 1.0)
			pass
			if J.exc == null:
				J.sk((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe", J.add(keep_1, 0.4))
				pass
				if J.exc == null:
					J.fcall(ok_1[0], [J.gt(L_GameData.tierRec(3.0, 1.0), a_1), "harder Hard, higher advice"])
					pass
					if J.exc == null:
						J.sk((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe", 1.1)
						pass
						if J.exc == null:
							J.fcall(ok_1[0], [J.le(L_GameData.tierRec(3.0, 1.0), a_1), "softer Hard, lower"])
							pass
							if J.exc == null:
								J.fcall(ok_1[0], [J.gt(L_GameData.tierRec(3.0, 1.0), L_GameData.gateRec(3.0)), "still above Normal"])
								pass
			J.sk((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe", keep_1)
			J.exc_restore(_xs46)
			J.fcall(fresh_1[0], [12.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"1": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"1": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"1": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var _f47 = func(n_1 = null):
				var h_6 = J.fcall(renderAll_1[0], [n_1])
				var i_7 = J.mc_indexOf(h_6, "<h3>Sunken Crypt</h3>")
				return J.mc_slice(h_6, i_7, J.mc_indexOf(h_6, "data-a=\"enter\"", i_7))
			var whole = _f47
			var c_1 = J.fcall(whole, ["chips"])
			var h_7 = 0.0
			var _first48 = true
			while true:
				if not _first48:
					h_7 = J.n(h_7) + 1.0
					pass
				_first48 = false
				if not (J.lt(h_7, 4.0)):
					break
				pass
			var _f49 = func():
				return J.s(L_Screens._danger(1)[0]).to_lower()
			var lab_1 = _f49
			J.fcall(eq_1[0], [J.fcall(lab_1, []), "easy", "Normal at 12"])
			J.fcall(ok_1[0], [J.mc_test(_RE4, J.fcall(card[0], [J.fcall(renderAll_1[0], ["n"]), "Sunken Crypt"]))])
			J.fcall(ok_1[0], [L_GameGateRules.setHeat(1.0, 3.0)])
			J.fcall(eq_1[0], [L_GameGateRules.heatOf(1.0), 3.0])
			J.fcall(eq_1[0], [J.fcall(lab_1, []), "fair", (("Nightmare at 12 (advice " + J.s(L_GameData.tierRec(1.0, 3.0))) + ")")])
			J.fcall(setLvl_1[0], [6.0])
			J.fcall(eq_1[0], [J.fcall(lab_1, []), "deadly", "Nightmare at 6"])
			J.fcall(setLvl_1[0], [12.0])
			c_1 = J.fcall(whole, ["nm"])
			J.fcall(ok_1[0], [J.eq(L_Screens._danger(1)[1], L_GameData.tierRec(1.0, 3.0)), "meta follows the tier"])
			L_GameGateRules.setHeat(1.0, 2.0)
			J.fcall(eq_1[0], [J.fcall(lab_1, []), "easy", (("Brutal at 12 (advice " + J.s(L_GameData.tierRec(1.0, 2.0))) + ")")])
			J.fcall(setLvl_1[0], [L_GameData.tierRec(1.0, 2.0)])
			J.fcall(eq_1[0], [J.fcall(lab_1, []), "fair", "Brutal at its advice"])
			J.fcall(setLvl_1[0], [12.0])
			J.fcall(ok_1[0], [J.mc_test(_RE10, J.fcall(cdx_1[0], ["gates"])), "Codex"])
			J.fcall(eq_1[0], [L_UiView.trText("Most necromancers clear this gate on Hard from this hero level"), "Çoğu ölüçağıran bu kapıyı Zor'da bu kahraman seviyesinden itibaren temizler"])
			J.fcall(ok_1[0], [J.mc_test(_RE11, L_UiView.trText("Each difficulty chip shows the hero level from which most necromancers clear the gate on it (Hard/Brutal/Nightmare: E 3/5/11, D 10/13/20, C 15/18/28, B 20/25/37, A 26/31/46, S 32/39/58)."))])
		J.fcall(test_1[0], ["Recommended level per difficulty: follows HEAT.foe, shows on each chip, and the label follows the picked tier", _f45])
		var _f51 = func():
			var said = _RE12
			J.fcall(setLvl_1[0], [7.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_1[0], [L_Screens._danger(1)[0] == "Fair", "gate card"])
			J.fcall(arena_1[0], [[J.fcall(foe_1[0], [])], 1.0])
			J.fcall(ok_1[0], [J.mc_test(said, J.fcall(renderAll_1[0], ["battle"])), "battle"])
			J.fcall(ok_1[0], [J.mc_test(_RE13, L_UiView.trText("Foes shrug off 30% of every hit you and your minions land. Piercing skills such as Bone Spear ignore part of it."))])
		J.fcall(test_1[0], ["Armor: the gate card and the battle screen say what it does, in words a screen reader gets too", _f51])
		var _f52 = func():
			var _f53 = func():
				L_GamePlayer.newGame()
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.fcall(ok_1[0], [L_GameRuns.firstRaise()])
				var a_2 = J.fcall(corpse_1[0], [])
				var b = J.fcall(corpse_1[0], [])
				J.fcall(raiseScene_1[0], [[a_2, b]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				J.fcall(fix_1[0], [0.99])
				J.fcall(eq_1[0], [L_GameRuns.raiseChance(a_2), 100.0])
				J.fcall(eq_1[0], [L_GameRuns.saltChance(a_2), 100.0])
				var h_8 = J.fcall(renderAll_1[0], ["raise"])
				J.fcall(ok_1[0], [LT_GameTests.says(h_8, ["Raise", "100%"]), "the button tells the truth"])
				var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
				var cost = L_GameRuns.raiseCost(a_2)
				L_GameRuns.tryRaise((a_2.get("id") if a_2 is Dictionary else J.g(a_2, "id")))
				J.fcall(eq_1[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.fcall(eq_1[0], [(a_2.get("result") if a_2 is Dictionary else J.g(a_2, "result")), "raised"])
				J.fcall(eq_1[0], [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), (J.n(mana) - J.n(cost)), "costs its mana as usual"])
				J.fcall(ok_1[0], [(not J.t(L_GameRuns.firstRaise()))])
				J.fcall(eq_1[0], [(L_GameData.S.get("firstRaise") if L_GameData.S is Dictionary else J.g(L_GameData.S, "firstRaise")), 0.0])
				J.fcall(ok_1[0], [J.lt(L_GameRuns.raiseChance(b), 100.0)])
				L_GameRuns.tryRaise((b.get("id") if b is Dictionary else J.g(b, "id")))
				J.fcall(eq_1[0], [(b.get("result") if b is Dictionary else J.g(b, "result")), "failed", "the second one rolls"])
				J.fcall(eq_1[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.fcall(eq_1[0], [L_UiView.trText("Your first raise always answers"), "İlk diriltmen her zaman karşılık bulur"])
			var _f54 = func():
				L_GamePlayer.newGame()
				var e = J.fcall(corpse_1[0], [{"elite": true, "lvl": 3.0}])
				J.fcall(raiseScene_1[0], [[e]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				J.fcall(fix_1[0], [0.99])
				J.fcall(eq_1[0], [L_GameRuns.raiseChance(e), 100.0])
				L_GameRuns.tryRaise((e.get("id") if e is Dictionary else J.g(e, "id")))
				J.fcall(eq_1[0], [(e.get("result") if e is Dictionary else J.g(e, "result")), "raised"])
				var _f55 = func(t_1 = null):
					return J.eq((t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")), "raise")
				J.fcall(ok_1[0], [J.mc_test(_RE15, J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f55), "m"))])
				J.fcall(ok_1[0], [J.mc_test(_RE16, J.gi((L_UiPanels.FIRST_STEPS[1] if L_UiPanels.FIRST_STEPS is Array and L_UiPanels.FIRST_STEPS.size() > 1 else J.gi(L_UiPanels.FIRST_STEPS, 1.0)), 2.0))])
			return J.fcall(J.get_global("steps"), [["a new save's first raise always answers, shown as 100%, then odds go back to normal", _f53], ["a failed raise never happens before it, an elite or boss counts, and the tips say so", _f54]])
		J.fcall(test_1[0], ["First raise: a new save's first raise always answers, shown as 100%, then odds go back to normal (and 1 more)", _f52])
		var _f56 = func():
			var _f57 = func():
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 3.0}}), "firstRaise"), 0.0, "progress"])
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "day": 2.0}), "firstRaise"), 0.0, "a later day"])
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "army": [{"role": "striker", "rankI": 0.0, "lvl": 1.0}]}), "firstRaise"), 0.0, "an army"])
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "runs": 1.0}), "firstRaise"), 0.0, "history"])
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "ti": {"raised": 2.0}}), "firstRaise"), 0.0, "raised before"])
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}}), "firstRaise"), 1.0, "an untouched day-1 save"])
				L_GamePlayer.newGame()
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 4.0
				else: J.sk(L_GameData.S, "day", 4.0)
				if L_GameData.S is Dictionary: L_GameData.S["runs"] = 6.0
				else: J.sk(L_GameData.S, "runs", 6.0)
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "firstRaise"), 1.0, "a new save that has not raised yet keeps the promise"])
				if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 0.0
				else: J.sk(L_GameData.S, "firstRaise", 0.0)
				J.fcall(eq_1[0], [J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "firstRaise"), 0.0])
			var _f58 = func():
				J.fcall(fresh_1[0], [])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}, "raised": 12.0}
				else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}, "raised": 12.0})
				J.fcall(ok_1[0], [L_GamePlayer.startNGP()])
				J.fcall(eq_1[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
				J.fcall(eq_1[0], [(L_GameData.S.get("firstRaise") if L_GameData.S is Dictionary else J.g(L_GameData.S, "firstRaise")), 1.0])
				J.fcall(ok_1[0], [(not J.t(L_GameRuns.firstRaise()))])
				var c_2 = J.fcall(corpse_1[0], [])
				J.fcall(raiseScene_1[0], [[c_2]])
				J.fcall(ok_1[0], [J.lt(L_GameRuns.raiseChance(c_2), 100.0)])
			return J.fcall(J.get_global("steps"), [["old saves with an army, history or progress count as having raised; a new save keeps it across reloads", _f57], ["New Game+ keeps its lifetime raise count, so it does not get the sure raise again", _f58]])
		J.fcall(test_1[0], ["First raise: old saves with an army, history or progress count as having raised; a new save keeps it across reloads (and 1 more)", _f56])
		var _f59 = func():
			L_GamePlayer.newGame()
			if L_GamePlayer.OPEN_HELP is Dictionary: L_GamePlayer.OPEN_HELP["on"] = false
			else: J.sk(L_GamePlayer.OPEN_HELP, "on", false)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
			else: J.sk(L_UiIcons.ui, "confirm", "new")
			J.mcall(L_UiInput.ACTIONS, "newgame", [])
			J.fcall(eq_1[0], [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
			var link = _RE17
			var m = J.mc_match(J.fcall(renderAll_1[0], ["new game"]), link)
			J.fcall(ok_1[0], [m, "link shown"])
			J.fcall(eq_1[0], [(m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "0"])
			J.mcall(L_UiInput.ACTIONS, "tab", ["help"])
			J.fcall(eq_1[0], [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex", "How to play is a page of the Codex"])
			J.fcall(eq_1[0], [L_UiIcons.ui.get("cx"), "help"])
			J.fcall(ok_1[0], [J.mc_test(_RE18, J.fcall(renderAll_1[0], ["guide"]))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.sk((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off", 1.0)
			J.fcall(ok_1[0], [(not J.mc_test(link, J.fcall(renderAll_1[0], ["tips off"]))), "hidden with tips off"])
			J.del((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")
			var _f60 = func(x = null):
				return (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))
			var keep_2 = J.mc_map(L_UiPanels.FIRST_STEPS, _f60)
			var _xs61 = J.exc_save()
			var _f62 = func(x_1 = null):
				var _f63 = func():
					return true
				J.si(x_1, 1.0, _f63)
			J.mc_forEach(L_UiPanels.FIRST_STEPS, _f62)
			pass
			if J.exc == null:
				J.fcall(ok_1[0], [(not J.mc_test(link, J.fcall(renderAll_1[0], ["all done"]))), "hidden once every step is done"])
				pass
			var _f64 = func(x_2 = null, i_8 = null):
				J.si(x_2, 1.0, J.gi(keep_2, i_8))
			J.mc_forEach(L_UiPanels.FIRST_STEPS, _f64)
			J.exc_restore(_xs61)
			J.fcall(eq_1[0], [L_UiView.trText("How to play · first steps 0/9"), "Nasıl oynanır · ilk adımlar 0/9"])
		J.fcall(test_1[0], ["First screen: a new game opens on the Gates tab with a link to How to play that goes once the steps are done or tips are off", _f59])
		var _f65 = func():
			J.fcall(fresh_1[0], [])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
			else: J.sk(L_GameData.S, "kills", {})
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {}}
			else: J.sk(L_GameData.S, "ti", {"clr": {}})
			var B = J.gi(J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "boss"), 0.0)
			var h_9 = LT_GameTests.shown(L_UiValley.gateHTML(1.0))
			J.fcall(ok_1[0], [L_Screens._gate_look(1).boss == "???", "unmet: hidden"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), B, 1.0)
			h_9 = LT_GameTests.shown(L_UiValley.gateHTML(1.0))
			J.fcall(ok_1[0], [L_Screens._gate_look(1).boss == B, "met"])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
			else: J.sk(L_GameData.S, "kills", {})
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"1": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"1": 1.0}})
			J.fcall(ok_1[0], [L_Screens._gate_look(1).boss == B, "cleared (an old save without kills) counts too"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {}}
			else: J.sk(L_GameData.S, "ti", {"clr": {}})
			J.fcall(ok_1[0], [(not J.mc_includes(LT_GameTests.shown(L_UiValley.gateHTML(0.0)), J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0))), "the first gate too"])
		J.fcall(test_1[0], ["Gate cards: the boss stays ??? until you have met or beaten it", _f65])
	J.fcall(_f15, [])
	var _f67 = func():
		var _d68 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d68.get("test") if _d68 is Dictionary else J.g(_d68, "test"))
		var ok_2 = (_d68.get("ok") if _d68 is Dictionary else J.g(_d68, "ok"))
		var eq_2 = (_d68.get("eq") if _d68 is Dictionary else J.g(_d68, "eq"))
		var fresh_2 = (_d68.get("fresh") if _d68 is Dictionary else J.g(_d68, "fresh"))
		var setLvl_2 = (_d68.get("setLvl") if _d68 is Dictionary else J.g(_d68, "setLvl"))
		var foe_2 = (_d68.get("foe") if _d68 is Dictionary else J.g(_d68, "foe"))
		var arena_2 = (_d68.get("arena") if _d68 is Dictionary else J.g(_d68, "arena"))
		var give_1 = (_d68.get("give") if _d68 is Dictionary else J.g(_d68, "give"))
		var wear_1 = (_d68.get("wear") if _d68 is Dictionary else J.g(_d68, "wear"))
		var renderAll_2 = (_d68.get("renderAll") if _d68 is Dictionary else J.g(_d68, "renderAll"))
		var richState_1 = (_d68.get("richState") if _d68 is Dictionary else J.g(_d68, "richState"))
		var _f69 = func():
			var _f70 = func(g_1 = null):
				return (g_1.get("k") if g_1 is Dictionary else J.g(g_1, "k"))
			return J.mc_map(L_UiPanels.goals(), _f70)
		var kinds = _f69
		var _f71 = func():
			J.fcall(fresh_2, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
			J.fcall(eq_2, [J.mc_join(J.fcall(kinds, [])), "", "a new game: no side goals"])
			J.fcall(eq_2, [J.g(L_UiPanels.nextObjective(), "k"), "gates|open", "the objective: the first gate"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 3.0, "1": 3.0, "2": 3.0, "3": 3.0, "4": 3.0, "5": 3.0}
			else: J.sk(L_GameData.S, "heatMax", {"0": 3.0, "1": 3.0, "2": 3.0, "3": 3.0, "4": 3.0, "5": 3.0})
			var _o72 = L_GameRivalTrials.tri()
			var _t73 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if _o72 is Dictionary: _o72["day"] = _t73
			else: J.sk(_o72, "day", _t73)
			J.fcall(eq_2, [J.length_(L_UiPanels.goals()), 0.0, "nothing to do"])
			J.fcall(eq_2, [L_UiPanels.nextObjective(), null, "no objective either"])
			J.fcall(ok_2, [(not J.mc_includes(J.fcall(renderAll_2, ["town"]), "h-goal")), "panel hidden"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 2.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
			var g_2 = L_UiPanels.goals()
			J.fcall(eq_2, [J.g((g_2[0] if g_2 is Array and g_2.size() > 0 else J.gi(g_2, 0.0)), "k"), "||status"])
			J.fcall(eq_2, [J.g((g_2[1] if g_2 is Array and g_2.size() > 1 else J.gi(g_2, 1.0)), "k"), "skills"])
			J.fcall(ok_2, [J.mc_includes(J.g((g_2[0] if g_2 is Array and g_2.size() > 0 else J.gi(g_2, 0.0)), "t"), "2 stat points"), J.g((g_2[0] if g_2 is Array and g_2.size() > 0 else J.gi(g_2, 0.0)), "t")])
			var h_10 = J.fcall(renderAll_2, ["town"])
			var _t74 = J.mc_includes(h_10, "id=\"h-goal\"")
			J.fcall(ok_2, [(J.mc_includes(h_10, "What next") if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74), "panel shown"])
			J.fcall(richState_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_2, [J.le(J.length_(L_UiPanels.goals()), L_UiPanels.GOAL_N), ("never more than " + J.s(L_UiPanels.GOAL_N))])
		J.fcall(test_2, ["Goals: a fresh game has no goals and no panel; points show up first, at most three", _f71])
		var _f75 = func():
			var _f76 = func():
				J.fcall(fresh_2, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
				J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills", (L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills")))
				J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "rooms", (L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms")))
				J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "clears", (L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears")))
				J.fcall(ok_2, [J.mc_includes(J.fcall(kinds, []), "||quest"), "quest claim"])
				J.sk((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed", true)
				J.fcall(ok_2, [(not J.mc_includes(J.fcall(kinds, []), "||quest")), "claimed quest gone"])
				J.fcall(wear_1, ["0-wa"])
				J.fcall(give_1, ["1-wa"])
				J.fcall(ok_2, [J.mc_includes(J.fcall(kinds, []), "gear"), "a higher tier weapon in the bag"])
				J.fcall(fresh_2, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", L_GameSkillsMarket.SK_MAX)
				var _f77 = func(g_3 = null):
					return J.mc_includes((g_3.get("t") if g_3 is Dictionary else J.g(g_3, "t")), "rank 3")
				J.fcall(ok_2, [J.mc_some(L_UiPanels.goals(), _f77), "a rank 3 choice waits"])
				L_GameFaithStory.chooseMod("spear", "a")
				var _f78 = func(g_4 = null):
					return J.mc_includes((g_4.get("t") if g_4 is Dictionary else J.g(g_4, "t")), "rank 3")
				J.fcall(ok_2, [(not J.mc_some(L_UiPanels.goals(), _f78)), "chosen: gone"])
				J.fcall(fresh_2, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
				J.fcall(setLvl_2, [L_GameData.tierRec(0.0, 0.0)])
				var g_5 = L_UiPanels.nextObjective()
				J.fcall(ok_2, [(J.mc_includes((g_5.get("t") if g_5 is Dictionary else J.g(g_5, "t")), J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name")) if J.t(J.eq((g_5.get("k") if g_5 is Dictionary else J.g(g_5, "k")), "gates|open")) else J.eq((g_5.get("k") if g_5 is Dictionary else J.g(g_5, "k")), "gates|open")), "the first gate is the objective"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				J.fcall(setLvl_2, [L_GameData.tierRec(0.0, 1.0)])
				J.fcall(eq_2, [J.g(L_UiPanels.nextObjective(), "k"), "gates|open", "cleared: the next gate or a harder tier is suggested"])
				J.fcall(fresh_2, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
				J.fcall(setLvl_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0}})
				J.sk_acc(L_GameData.S, "gold", J.gi((L_GamePhasesTown.BUILD_COST[0] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 0 else J.gi(L_GamePhasesTown.BUILD_COST, 0.0)), 0.0))
				J.fcall(ok_2, [J.mc_includes(J.fcall(kinds, []), "town"), "a building is affordable"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(eq_2, [J.length_(L_UiPanels.goals()), 0.0, "no goals outside town"])
			var _f79 = func():
				J.fcall(fresh_2, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				J.mcall(L_UiInput.ACTIONS, "goal", ["skills"])
				J.fcall(eq_2, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "skills"])
				J.mcall(L_UiInput.ACTIONS, "goal", ["gates|war"])
				J.fcall(eq_2, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates", "R40: the War table is closed in a new game"])
				J.sk((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), "bounty", true)
				J.mcall(L_UiInput.ACTIONS, "goal", ["||bounty"])
				J.fcall(ok_2, [J.t(L_UiIcons.ui.get("board")), "the Board opens over the page"])
				J.fcall(ok_2, [J.s(LT_GameTests.shown(L_UiPanels.goalsHTML())).length() > 0 and not J.t(L_UiIcons.ui.get("goto")), "nothing left to scroll to"])
				J.fcall(L_UiInput.render, [])
				J.fcall(ok_2, [(not J.t((L_UiIcons.ui.get("goto") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "goto")))), "scroll target used once"])
				J.mcall(L_UiInput.ACTIONS, "fold", ["goal"])
				J.fcall(ok_2, [J.g((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), "goal"), "folds"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
				J.fcall(ok_2, [J.mc_includes(J.fcall(renderAll_2, ["town"]), "goals folded"), "folded class"])
				J.mcall(L_UiInput.ACTIONS, "fold", ["goal"])
				J.fcall(ok_2, [(not J.t(J.g((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), "goal"))), "unfolds"])
			return J.fcall(J.get_global("steps"), [["claims, upgrades, gear, gates, buildings and the Memorial", _f76], ["each button takes you there, and the panel folds like the others", _f79]])
		J.fcall(test_2, ["Goals: claims, upgrades, gear, gates, buildings and the Memorial; each button takes you there, and the panel folds like the others", _f75])
		var _f80 = func():
			J.fcall(fresh_2, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "poison"
			else: J.sk(L_UiIcons.ui, "cxq", "poison")
			var h_11 = J.fcall(renderAll_2, ["codex"])
			J.fcall(ok_2, [LT_GameTests.says(h_11, ["Killed by poison"]), "English finds poison"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs82 = J.exc_save()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "zehir"
			else: J.sk(L_UiIcons.ui, "cxq", "zehir")
			pass
			if J.exc == null:
				h_11 = J.fcall(renderAll_2, ["codex tr"])
				pass
				if J.exc == null:
					J.fcall(ok_2, [LT_GameTests.says(h_11, ["Zehirle öldü"]), "Turkish word finds the Turkish text"])
					pass
					if J.exc == null:
						if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "ZEHİR"
						else: J.sk(L_UiIcons.ui, "cxq", "ZEHİR")
						pass
						if J.exc == null:
							J.fcall(ok_2, [J.eq(L_UiCodex.cxQuery(), "zehir"), "Turkish casing: İ lowers to i"])
							pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = ""
			else: J.sk(L_UiIcons.ui, "cxq", "")
			J.exc_restore(_xs82)
		J.fcall(test_2, ["Codex search: matches the text as shown, in Turkish too", _f80])
		var _f83 = func():
			J.fcall(fresh_2, [])
			J.call_static("localStorage", "removeItem", [L_UiCodex.CX_SEEN_KEY])
			if L_UiCodex.CXS is Dictionary: L_UiCodex.CXS["v"] = null
			else: J.sk(L_UiCodex.CXS, "v", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "basics"
			else: J.sk(L_UiIcons.ui, "cx", "basics")
			J.fcall(ok_2, [(not J.mc_includes(J.fcall(renderAll_2, ["codex"]), "cx-new")), "first visit marks nothing"])
			J.sk((L_UiCodex.CXS.get("v") if L_UiCodex.CXS is Dictionary else J.g(L_UiCodex.CXS, "v")), "bosses", "stale")
			var h_12 = J.fcall(renderAll_2, ["codex"])
			J.fcall(ok_2, [J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", [L_UiCodex.CX_SEEN_KEY])]), "basics"), "hashes kept in the browser, not the save"])
			J.fcall(ok_2, [(not J.mc_includes(J.call_static("JSON", "stringify", [L_GameData.S]), "cx-seen")), "not in the save"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "bosses"
			else: J.sk(L_UiIcons.ui, "cx", "bosses")
			J.fcall(renderAll_2, ["codex"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "basics"
			else: J.sk(L_UiIcons.ui, "cx", "basics")
			J.fcall(ok_2, [(not J.mc_includes(J.fcall(renderAll_2, ["codex"]), "cx-new")), "opened: no longer new"])
			J.fcall(eq_2, [L_UiCodex.cxHash("basics"), L_UiCodex.cxHash("basics"), "stable hash"])
		J.fcall(test_2, ["Codex: a page whose text changed since it was last opened is marked new, and opening it clears the mark", _f83])
		var _f84 = func():
			J.fcall(eq_2, [(float(L_UiPanels.TIER_MARK.size()) if L_UiPanels.TIER_MARK is Array else J.length_(L_UiPanels.TIER_MARK)), (float(L_GameData.TIERS.size()) if L_GameData.TIERS is Array else J.length_(L_GameData.TIERS))])
			var t_2 = 0.0
			var _first85 = true
			while true:
				if not _first85:
					t_2 = J.n(t_2) + 1.0
					pass
				_first85 = false
				if not (J.lt(t_2, 5.0)):
					break
				var _t86 = J.mc_match(J.gi(L_UiPanels.TIER_MARK, t_2), J.re("<path", "g"))
				J.fcall(eq_2, [J.length_((_t86 if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else [])), J.add(t_2, 1.0), (("tier " + J.s(t_2)) + " diamonds")])
				pass
			var _t87 = J.mc_includes((L_UiPanels.TIER_MARK[5] if L_UiPanels.TIER_MARK is Array and L_UiPanels.TIER_MARK.size() > 5 else J.gi(L_UiPanels.TIER_MARK, 5.0)), "<path")
			J.fcall(ok_2, [((not J.mc_test(_RE21, (L_UiPanels.TIER_MARK[5] if L_UiPanels.TIER_MARK is Array and L_UiPanels.TIER_MARK.size() > 5 else J.gi(L_UiPanels.TIER_MARK, 5.0)))) if (_t87 is Array or _t87 is Dictionary or (_t87 and _t87 == _t87)) else _t87), "unique: a star, no letter"])
			var _t88 = J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "2-wa")), "class=\"tmark\"")
			J.fcall(ok_2, [(J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "2-wa")), "class=\"rb gl") if (_t88 is Array or _t88 is Dictionary or (_t88 and _t88 == _t88)) else _t88), "both marks on a set piece"])
			J.fcall(ok_2, [J.mc_includes(L_UiPanels.iico((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0"))), "class=\"tmark\""), "unique has a mark"])
		J.fcall(test_2, ["Tier marks: item icons show their tier as a shape, distinct from the set rank letter", _f84])
		var _f89 = func():
			var all_1 = J.mc_concat(J.call_static("Object", "keys", [L_GameGateRules.DOTS]), J.call_static("Object", "keys", [L_GameGateRules.CONDS]), ["frozen", "cursed", "shield"])
			var _f90 = func(k_1 = null):
				return J.fcall(ok_2, [J.gi(L_UiScreens.ST_GLYPH, k_1), ("glyph for " + J.s(k_1))])
			J.mc_forEach(all_1, _f90)
			var _f91 = func(k_2 = null):
				return J.gi(L_UiScreens.ST_GLYPH, k_2)
			J.fcall(eq_2, [J.g(J.new_obj("Set", [J.mc_map(all_1, _f91)]), "size"), (float(all_1.size()) if all_1 is Array else J.length_(all_1)), "all different"])
			J.fcall(fresh_2, [])
			var e_1 = J.fcall(foe_2, [{}])
			J.fcall(arena_2, [[e_1]])
			if e_1 is Dictionary: e_1["dots"] = {"poison": {"d": 3.0, "t": 2.0}}
			else: J.sk(e_1, "dots", {"poison": {"d": 3.0, "t": 2.0}})
			if e_1 is Dictionary: e_1["st"] = {"hexed": 2.0}
			else: J.sk(e_1, "st", {"hexed": 2.0})
			if e_1 is Dictionary: e_1["stun"] = 1.0
			else: J.sk(e_1, "stun", 1.0)
			if e_1 is Dictionary: e_1["curse"] = {"t": 2.0, "mul": 1.2}
			else: J.sk(e_1, "curse", {"t": 2.0, "mul": 1.2})
			if e_1 is Dictionary: e_1["shield"] = 5.0
			else: J.sk(e_1, "shield", 5.0)
			var h_13 = L_UiScreens.stPills(e_1)
			var _f92 = func(c_3 = null):
				return J.fcall(ok_2, [J.mc_test(J.new_obj("RegExp", [(("class=\"pill " + J.s(c_3)) + "\"[^>]*><svg class=\"pg\"")]), h_13), (J.s(c_3) + " has a glyph")])
			J.mc_forEach(["p-poison", "p-hexed", "p-frozen", "p-cursed", "p-shield"], _f92)
		J.fcall(test_2, ["Status pills: every status carries its own glyph", _f89])
	J.fcall(_f67, [])
	var _f93 = func():
		var _d94 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d94.get("test") if _d94 is Dictionary else J.g(_d94, "test"))
		var ok_3 = (_d94.get("ok") if _d94 is Dictionary else J.g(_d94, "ok"))
		var eq_3 = (_d94.get("eq") if _d94 is Dictionary else J.g(_d94, "eq"))
		var _fresh_3 = (_d94.get("fresh") if _d94 is Dictionary else J.g(_d94, "fresh"))
		var setLvl_3 = (_d94.get("setLvl") if _d94 is Dictionary else J.g(_d94, "setLvl"))
		var renderAll_3 = (_d94.get("renderAll") if _d94 is Dictionary else J.g(_d94, "renderAll"))
		var cdx_2 = (_d94.get("cdx") if _d94 is Dictionary else J.g(_d94, "cdx"))
		var mkMinion_1 = (_d94.get("mkMinion") if _d94 is Dictionary else J.g(_d94, "mkMinion"))
		var _f95 = func(n_2 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			var i_9 = 0.0
			var _first96 = true
			while true:
				if not _first96:
					i_9 = J.n(i_9) + 1.0
					pass
				_first96 = false
				if not (J.lt(i_9, n_2)):
					break
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_9, 1.0)
				pass
		var clears = _f95
		var _f97 = func():
			var _f98 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var n_3 = L_UiPanels.nextObjective()
				J.fcall(eq_3, [(n_3.get("k") if n_3 is Dictionary else J.g(n_3, "k")), "gates|open"])
				J.fcall(ok_3, [J.mc_startsWith((n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t")), (("Clear the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name"))) + " (recommended Lv ")), (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))])
				var h_14 = J.fcall(renderAll_3, ["objective"])
				J.fcall(ok_3, [LT_GameTests.says(h_14, ["Next objective", "Clear the Rat Warren"]), "the callout"])
				var _t100 = (J.mc_indexOf(h_14, "next-obj") < J.mc_indexOf(h_14, "goal-list"))
				J.fcall(ok_3, [(_t100 if (_t100 is Array or _t100 is Dictionary or (_t100 and _t100 == _t100)) else (not J.mc_test(_RE24, h_14))), "on top of the other goals"])
				J.fcall(clears, [1.0])
				var rec = J.m_max_v([J.g((L_GameData.RK[1] if L_GameData.RK is Array and L_GameData.RK.size() > 1 else J.gi(L_GameData.RK, 1.0)), "unlock"), L_GameData.tierRec(1.0, 0.0)])
				J.fcall(setLvl_3, [rec])
				n_3 = L_UiPanels.nextObjective()
				var _t101 = J.mc_includes((n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t")), J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "name"))
				J.fcall(ok_3, [(J.mc_includes((n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t")), ("Lv " + J.s(rec))) if (_t101 is Array or _t101 is Dictionary or (_t101 and _t101 == _t101)) else _t101), (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))])
				J.fcall(setLvl_3, [L_GameData.tierRec(0.0, 1.0)])
				J.fcall(ok_3, [J.lt(L_GameData.tierRec(0.0, 1.0), rec)])
				n_3 = L_UiPanels.nextObjective()
				var _t102 = J.mc_startsWith((n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t")), ("Grow stronger for the " + J.s(J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "name"))))
				J.fcall(ok_3, [(J.mc_endsWith((n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t")), (("take on the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name"))) + " on Hard.")) if (_t102 is Array or _t102 is Dictionary or (_t102 and _t102 == _t102)) else _t102), (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"0": 3.0})
				n_3 = L_UiPanels.nextObjective()
				J.fcall(ok_3, [J.mc_test(_RE25, (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))), "room in the army: raise"])
				while J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
					J.fcall(mkMinion_1, [{}])
					pass
				n_3 = L_UiPanels.nextObjective()
				J.fcall(ok_3, [J.mc_test(_RE26, (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))), (n_3.get("t") if n_3 is Dictionary else J.g(n_3, "t"))])
				J.fcall(clears, [5.0])
				J.fcall(setLvl_3, [(L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock"))])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 3.0, "1": 3.0, "2": 3.0, "3": 3.0, "4": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"0": 3.0, "1": 3.0, "2": 3.0, "3": 3.0, "4": 3.0})
				n_3 = L_UiPanels.nextObjective()
				J.fcall(eq_3, [(n_3.get("k") if n_3 is Dictionary else J.g(n_3, "k")), "tower", "under level: the Tower"])
				J.mcall(L_UiInput.ACTIONS, "goal", [(n_3.get("k") if n_3 is Dictionary else J.g(n_3, "k"))])
				J.fcall(eq_3, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower", "the button goes there"])
			var _f103 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(clears, [6.0])
				J.fcall(setLvl_3, [60.0])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"5": 0.0}
				else: J.sk(L_GameData.S, "heatMax", {"5": 0.0})
				var n_4 = L_UiPanels.nextObjective()
				J.fcall(ok_3, [J.mc_startsWith((n_4.get("t") if n_4 is Dictionary else J.g(n_4, "t")), (("Break the " + J.s(J.g((L_GameData.DUNGEONS[5] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 5 else J.gi(L_GameData.DUNGEONS, 5.0)), "name"))) + " on Hard")), (n_4.get("t") if n_4 is Dictionary else J.g(n_4, "t"))])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"5": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"5": 3.0})
				J.fcall(setLvl_3, [L_GameSkillsMarket.RIFT_LV])
				n_4 = L_UiPanels.nextObjective()
				J.fcall(eq_3, [(n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k")), "gates|rift"])
				J.fcall(ok_3, [J.mc_includes((n_4.get("t") if n_4 is Dictionary else J.g(n_4, "t")), ("depth " + J.s(J.add(L_GameSkillsMarket.riftBest(), 1.0))))])
				J.fcall(setLvl_3, [30.0])
				n_4 = L_UiPanels.nextObjective()
				J.fcall(eq_3, [(n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k")), "tower"])
				J.fcall(ok_3, [J.mc_includes((n_4.get("t") if n_4 is Dictionary else J.g(n_4, "t")), ("The Rift opens at level " + J.s(L_GameSkillsMarket.RIFT_LV))), (n_4.get("t") if n_4 is Dictionary else J.g(n_4, "t"))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(eq_3, [L_UiPanels.nextObjective(), null, "town only"])
			return J.fcall(J.get_global("steps"), [["the Next objective points at the first uncleared gate, or at the best way to grow strong enough for it", _f98], ["after the Throne of Ash the objective is its next difficulty, then the Rift, then the Tower", _f103]])
		J.fcall(test_3, ["Hub: the Next objective points at the first uncleared gate, or at the best way to grow strong enough for it (and 1 more)", _f97])
		var _f104 = func():
			var _f105 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}})
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P_ is Dictionary: P_["xp"] = 30.0
				else: J.sk(P_, "xp", 30.0)
				var hp = L_GamePlayer.pMax()
				L_GamePlayer.endDay()
				J.fcall(eq_3, [(P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), 30.0])
				J.fcall(eq_3, [L_GamePlayer.pMax(), hp])
				var _f106 = func(n_5 = null):
					return J.eq((n_5.get("c") if n_5 is Dictionary else J.g(n_5, "c")), "bad")
				J.fcall(ok_3, [(not J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f106))])
				var c_4 = J.fcall(cdx_2, ["basics"])
				var _t107 = J.mc_test(_RE27, c_4)
				J.fcall(ok_3, [((not J.mc_test(_RE28, c_4)) if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else _t107)])
			var _f108 = func():
				J.fcall(setLvl_3, [60.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(clears, [1.0])
				var _t109 = (not J.t(L_GamePhasesTown.townOpen()))
				var _t110 = ((not J.t(L_GamePhasesTown.faithOpen())) if (_t109 is Array or _t109 is Dictionary or (_t109 and _t109 == _t109)) else _t109)
				var _t111 = ((not J.t(L_GamePhasesTown.towerOpen())) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110)
				var _t112 = ((not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))) if (_t111 is Array or _t111 is Dictionary or (_t111 and _t111 == _t111)) else _t111)
				J.fcall(ok_3, [((not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))) if (_t112 is Array or _t112 is Dictionary or (_t112 and _t112 == _t112)) else _t112), "one clear"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_15 = J.fcall(renderAll_3, ["one clear"])
				var _t113 = (not J.mc_test(_RE30, h_15))
				var _t114 = ((not J.mc_test(_RE31, h_15)) if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else _t113)
				J.fcall(ok_3, [_t114, "no tabs, no board"])
				J.fcall(clears, [2.0])
				var _t115 = L_GamePhasesTown.townOpen()
				var _t116 = ((not J.t(L_GamePhasesTown.faithOpen())) if (_t115 is Array or _t115 is Dictionary or (_t115 and _t115 == _t115)) else _t115)
				J.fcall(ok_3, [((not J.t(L_GamePhasesTown.towerOpen())) if (_t116 is Array or _t116 is Dictionary or (_t116 and _t116 == _t116)) else _t116)])
				h_15 = J.fcall(renderAll_3, ["two"])
				J.fcall(ok_3, [J.mc_test(_RE32, h_15)])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				J.fcall(ok_3, [J.mc_test(J.re("data-k=\"h-necro\"", ""), J.fcall(renderAll_3, ["two, the Town page"]))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(clears, [3.0])
				var _t117 = L_GamePhasesTown.faithOpen()
				var _t118 = (L_GamePhasesTown.towerOpen() if (_t117 is Array or _t117 is Dictionary or (_t117 and _t117 == _t117)) else _t117)
				J.fcall(ok_3, [((not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))) if (_t118 is Array or _t118 is Dictionary or (_t118 and _t118 == _t118)) else _t118)])
				h_15 = J.fcall(renderAll_3, ["three"])
				J.fcall(ok_3, [J.mc_test(_RE31, h_15), "R40: the Tower is a Valley page"])
				var _f119 = func(m_1 = null):
					return J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))
				var keys = J.mc_map(J.concat_all([J.to_array(J.mc_matchAll(h_15, J.re("aria-keyshortcuts=\"(\\d)\"", "g")))]), _f119)
				var _f120 = func(_x_3 = null, i_10 = null):
					return J.add(i_10, 1.0)
				J.fcall(eq_3, [J.mc_join(keys), J.mc_join(J.mc_map(keys, _f120)), "number keys run 1, 2, 3... over the shown tabs"])
				J.fcall(clears, [4.0])
				J.fcall(ok_3, [J.fcall(L_GameRivalTrials.rivalOpen, [])])
				J.fcall(setLvl_3, [9.0])
				J.fcall(clears, [3.0])
				var _t121 = (not J.t(L_GamePhasesTown.towerOpen()))
				J.fcall(ok_3, [(L_GamePhasesTown.faithOpen() if (_t121 is Array or _t121 is Dictionary or (_t121 and _t121 == _t121)) else _t121), "the Tower keeps its level 10 rule, the shrine its level 8"])
				J.fcall(setLvl_3, [7.0])
				var _t122 = (not J.t(L_GamePhasesTown.faithOpen()))
				J.fcall(ok_3, [((not J.t(L_GamePantheon.swear("hon"))) if (_t122 is Array or _t122 is Dictionary or (_t122 and _t122 == _t122)) else _t122)])
			return J.fcall(J.get_global("steps"), [["an unfinished daily quest costs nothing at dawn, and the Codex says so", _f105], ["the town opens after the 2nd clear, the shrine and the Tower after the 3rd, the rival after the 4th, whatever the level", _f108]])
		J.fcall(test_3, ["Hub: an unfinished daily quest costs nothing at dawn, and the Codex says so (and 1 more)", _f104])
		var _f123 = func():
			var _f124 = func():
				J.fcall(setLvl_3, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(clears, [0.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 1.0})
				J.fcall(ok_3, [L_GamePhasesTown.townOpen(), "buildings"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [J.fcall(mkMinion_1, [{}])]
				else: J.sk(L_GameData.S, "reserve", [J.fcall(mkMinion_1, [{}])])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(ok_3, [L_GamePhasesTown.townOpen(), "a benched minion"])
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
				else: J.sk(L_GameData.S, "reserve", [])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "day": 1.0}
				else: J.sk(L_GameData.S, "faith", {"id": "hon", "day": 1.0})
				var _t125 = L_GamePhasesTown.faithOpen()
				J.fcall(ok_3, [(L_GamePhasesTown.townOpen() if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else _t125), "an oath"])
				J.del(L_GameData.S, "faith")
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 3.0)
				J.fcall(ok_3, [L_GamePhasesTown.towerOpen(), "a Tower floor"])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 0.0)
				J.fcall(clears, [3.0])
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met", 1.0)
				J.fcall(ok_3, [J.fcall(L_GameRivalTrials.rivalOpen, []), "a rival met under the old three-clear rule"])
				J.fcall(clears, [2.0])
				J.fcall(ok_3, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])))])
				var g_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"build": {"forge": 2.0}}])])]))
				J.fcall(ok_3, [((not J.has_key(g_6, "unlocked")) if J.t((not J.has_key(g_6, "open"))) else (not J.has_key(g_6, "open"))), "nothing stored"])
			var _f126 = func():
				J.fcall(setLvl_3, [(L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock"))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(clears, [2.0])
				if L_GameData.S is Dictionary: L_GameData.S["story"] = {"intro": 1.0}
				else: J.sk(L_GameData.S, "story", {"intro": 1.0})
				L_GameFaithStory.loreCheck()
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "tower0")))])
				var _f127 = func(t_3 = null):
					return J.eq((t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id")), "tower")
				J.fcall(ok_3, [(not J.t(J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f127), "when", [])))])
				J.fcall(clears, [3.0])
				L_GameFaithStory.loreCheck()
				J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "tower0"), "the Tower passage"])
				var _f128 = func(t_4 = null):
					return J.eq((t_4.get("id") if t_4 is Dictionary else J.g(t_4, "id")), "tower")
				var _f129 = func(t_5 = null):
					return J.eq((t_5.get("id") if t_5 is Dictionary else J.g(t_5, "id")), "faith")
				var _t130 = J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f128), "when", [])
				J.fcall(ok_3, [(J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f129), "when", []) if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else _t130)])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "help"
				else: J.sk(L_UiIcons.ui, "tab", "help")
				var h_16 = J.fcall(renderAll_3, ["help"])
				var _t131 = J.mc_includes(h_16, ((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared, from level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))))
				J.fcall(ok_3, [(J.mc_includes(h_16, (("Win " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " gates")) if (_t131 is Array or _t131 is Dictionary or (_t131 and _t131 == _t131)) else _t131)])
				var _t132 = J.mc_includes(J.fcall(cdx_2, ["tower"]), (("Opens once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared"))
				J.fcall(ok_3, [(J.mc_includes(J.fcall(cdx_2, ["town"]), (("open once " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " gates are cleared")) if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else _t132)])
			return J.fcall(J.get_global("steps"), [["a save that already used a feature keeps it", _f124], ["the story and tips announce the Tower and the shrine when they open", _f126]])
		J.fcall(test_3, ["Hub: a save that already used a feature keeps it; the story and tips announce the Tower and the shrine when they open", _f123])
		var _f133 = func():
			var _f134 = func():
				J.fcall(clears, [2.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var L_ = L_GamePhasesTown.bounties()
				J.fcall(eq_3, [(float(L_.size()) if L_ is Array else J.length_(L_)), L_GamePhasesTown.BOUNTY_N, "starts full"])
				L_GamePlayer.endDay()
				var L2 = L_GamePhasesTown.bounties()
				J.fcall(eq_3, [(float(L2.size()) if L2 is Array else J.length_(L2)), L_GamePhasesTown.BOUNTY_N, "full: nothing new"])
				var _f135 = func(b_1 = null):
					return J.add((b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id")), (b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base")))
				var _f136 = func(b_2 = null):
					return J.add((b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id")), (b_2.get("base") if b_2 is Dictionary else J.g(b_2, "base")))
				J.fcall(eq_3, [J.mc_join(J.mc_map(L2, _f135)), J.mc_join(J.mc_map(L_, _f136)), "kept as they were"])
				J.sk((L2[0] if L2 is Array and L2.size() > 0 else J.gi(L2, 0.0)), "claimed", true)
				J.sk((L2[1] if L2 is Array and L2.size() > 1 else J.gi(L2, 1.0)), "claimed", true)
				J.fcall(eq_3, [J.length_(L_GamePhasesTown.bounties()), 3.0, "claimed ones stay until dawn"])
				L_GamePlayer.endDay()
				var L3 = L_GamePhasesTown.bounties()
				J.fcall(eq_3, [(float(L3.size()) if L3 is Array else J.length_(L3)), 2.0, "one left plus one new"])
				var _f137 = func(b_3 = null):
					return (not J.t((b_3.get("claimed") if b_3 is Dictionary else J.g(b_3, "claimed"))))
				J.fcall(ok_3, [J.mc_every(L3, _f137)])
				var _f138 = func(b_4 = null):
					return (b_4.get("id") if b_4 is Dictionary else J.g(b_4, "id"))
				J.fcall(eq_3, [J.g(J.new_obj("Set", [J.mc_map(L3, _f138)]), "size"), 2.0, "no two alike"])
				var _f139 = func(b_5 = null):
					if b_5 is Dictionary: b_5["claimed"] = true
					else: J.sk(b_5, "claimed", true)
					return true
				J.mc_forEach(L3, _f139)
				L_GamePlayer.endDay()
				J.fcall(eq_3, [J.length_(L_GamePhasesTown.bounties()), 1.0, "one a dawn, not a refill"])
				J.sk(J.gi(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), 0.0), "claimed", true)
				var _o140 = L_GameData.S
				var _t141 = J.add((_o140.get("day") if _o140 is Dictionary else J.g(_o140, "day")), 3.0)
				if _o140 is Dictionary: _o140["day"] = _t141
				else: J.sk(_o140, "day", _t141)
				J.fcall(eq_3, [J.length_(L_GamePhasesTown.bounties()), 3.0, "missed dawns each post one, up to three"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_3, [LT_GameTests.says(LT_GameTests.board_page(), ["The Board"])])
			var _f142 = func():
				J.fcall(clears, [2.0])
				var g_7 = L_GamePlayer.normalizeSave({"v": 2.0, "day": 5.0, "player": {"lvl": 6.0}, "bounty": {"day": 4.0, "list": [{"id": "kills", "n": 50.0, "base": 10.0, "rw": {"g": 60.0}, "claimed": false}, {"id": "raise", "n": 6.0, "base": 0.0, "rw": {"dust": 3.0}, "claimed": true}, {"id": "rooms", "n": 12.0, "base": 2.0, "rw": {"g": 60.0}, "claimed": false}]}})
				if L_GameData.S is Dictionary: L_GameData.S["bounty"] = (g_7.get("bounty") if g_7 is Dictionary else J.g(g_7, "bounty"))
				else: J.sk(L_GameData.S, "bounty", (g_7.get("bounty") if g_7 is Dictionary else J.g(g_7, "bounty")))
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
				else: J.sk(L_GameData.S, "day", 5.0)
				var L__1 = L_GamePhasesTown.bounties()
				J.fcall(eq_3, [(float(L__1.size()) if L__1 is Array else J.length_(L__1)), 3.0])
				J.fcall(eq_3, [J.add(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "id"), J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "base")), "kills10"])
				J.fcall(eq_3, [J.g((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)), "id"), "rooms"])
				var _f143 = func(b_6 = null):
					return (b_6.get("claimed") if b_6 is Dictionary else J.g(b_6, "claimed"))
				J.fcall(ok_3, [(not J.mc_some(L__1, _f143))])
				J.fcall(eq_3, [J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "day"), 5.0])
			return J.fcall(J.get_global("steps"), [["the bounty board banks up to three, posts one each dawn while there is room, never expires", _f134], ["an old board from yesterday migrates: unclaimed contracts stay, claimed ones leave, one new is posted", _f142]])
		J.fcall(test_3, ["Hub: the bounty board banks up to three, posts one each dawn while there is room, never expires (and 1 more)", _f133])
	J.fcall(_f93, [])
	var _f144 = func():
		var _d145 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d145.get("test") if _d145 is Dictionary else J.g(_d145, "test"))
		var ok_4 = (_d145.get("ok") if _d145 is Dictionary else J.g(_d145, "ok"))
		var eq_4 = (_d145.get("eq") if _d145 is Dictionary else J.g(_d145, "eq"))
		var fresh_4 = (_d145.get("fresh") if _d145 is Dictionary else J.g(_d145, "fresh"))
		var richState_2 = (_d145.get("richState") if _d145 is Dictionary else J.g(_d145, "richState"))
		var give_2 = (_d145.get("give") if _d145 is Dictionary else J.g(_d145, "give"))
		var _setLvl_4 = (_d145.get("setLvl") if _d145 is Dictionary else J.g(_d145, "setLvl"))
		var _f146 = func():
			return L_GamePhasesTown.workOpen()
		var _f147 = func():
			return L_GameBrew.brewOpen()
		var _f148 = func():
			return L_GamePhasesTown.townOpen()
		var _f149 = func():
			return L_GameDread.ordersOn()
		var _f150 = func():
			return J.fcall(L_GameRivalTrials.rivalOpen, [])
		var _f151 = func():
			return L_GamePhasesTown.faithOpen()
		var _f152 = func():
			return L_GamePhasesTown.towerOpen()
		var _f153 = func():
			return J.fcall(L_GamePhasesTown.siegeOpen, [])
		var _f154 = func():
			return L_GamePit.pitOpen()
		var _f155 = func():
			return L_GameAppr.apprOpen()
		var _f156 = func():
			return L_GameGarden.gardenOpen()
		var _f157 = func():
			return L_GameCrypt.cryptOpen()
		var _f158 = func():
			return L_GameWorkshop.consOpen()
		var _f159 = func():
			return L_GameRivalTrials.trialOpen()
		var _f160 = func():
			return L_GameSkillsMarket.riftOpen()
		var _f161 = func():
			return L_GameAbbey.abbeyOpen()
		var _f162 = func():
			return L_GamePlayer.canNGP()
		var MOD = {"work": _f146, "brew": _f147, "town": _f148, "orders": _f149, "rival": _f150, "faith": _f151, "tower": _f152, "sieges": _f153, "pit": _f154, "appr": _f155, "garden": _f156, "crypt": _f157, "cons": _f158, "trials": _f159, "rift": _f160, "abbey": _f161, "ngp": _f162}
		var _f163 = func():
			var _f164 = func():
				var _f165 = func(u = null):
					return (u.get("id") if u is Dictionary else J.g(u, "id"))
				J.fcall(eq_4, [J.g(J.new_obj("Set", [J.mc_map(L_GamePacing.UNLOCK, _f165)]), "size"), (float(L_GamePacing.UNLOCK.size()) if L_GamePacing.UNLOCK is Array else J.length_(L_GamePacing.UNLOCK))])
				J.fcall(ok_4, [((float(L_GamePacing.UNLOCK.size()) if L_GamePacing.UNLOCK is Array else J.length_(L_GamePacing.UNLOCK)) >= 20.0)])
				var _f166 = func(u_1 = null):
					var _t167 = ((J.eq((u_1.get("id") if u_1 is Dictionary else J.g(u_1, "id")), "gates") if J.t(J.eq((u_1.get("id") if u_1 is Dictionary else J.g(u_1, "id")), "gates")) else (u_1.get("hint") if u_1 is Dictionary else J.g(u_1, "hint"))) if J.t((u_1.get("name") if u_1 is Dictionary else J.g(u_1, "name"))) else (u_1.get("name") if u_1 is Dictionary else J.g(u_1, "name")))
					var _t168 = (J.mc_includes(["core", "web", "late"], (u_1.get("ph") if u_1 is Dictionary else J.g(u_1, "ph"))) if (_t167 is Array or _t167 is Dictionary or (_t167 and _t167 == _t167)) else _t167)
					return J.fcall(ok_4, [(((not J.t((u_1.get("pre") if u_1 is Dictionary else J.g(u_1, "pre")))) if J.t((not J.t((u_1.get("pre") if u_1 is Dictionary else J.g(u_1, "pre"))))) else J.gi(L_GamePacing.UNLOCK_BY, (u_1.get("pre") if u_1 is Dictionary else J.g(u_1, "pre")))) if (_t168 is Array or _t168 is Dictionary or (_t168 and _t168 == _t168)) else _t168), (u_1.get("id") if u_1 is Dictionary else J.g(u_1, "id"))])
				J.mc_forEach(L_GamePacing.UNLOCK, _f166)
				for st in J.iter(["fresh", "rich", "mid"]):
					if (st is String and st == "rich"):
						J.fcall(richState_2, [])
						pass
					else:
						if (st is String and st == "fresh"):
							J.fcall(fresh_4, [])
							pass
						else:
							J.fcall(fresh_4, [12.0])
							if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
							else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
							J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
							if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "library": 2.0}
							else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "library": 2.0})
							pass
					for k_3 in J.keys(MOD):
						J.fcall(eq_4, [L_GamePacing.unlocked(k_3), (not not J.t(J.mcall(MOD, J.key(k_3), []))), ((J.s(st) + ": ") + J.s(k_3))])
						pass
					pass
			var _f169 = func():
				J.fcall(fresh_4, [])
				var _f170 = func(u_2 = null):
					return L_GamePacing.unlocked((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")))
				var _f171 = func(u_3 = null):
					return (u_3.get("id") if u_3 is Dictionary else J.g(u_3, "id"))
				var open = J.mc_map(J.mc_filter(L_GamePacing.UNLOCK, _f170), _f171)
				J.fcall(eq_4, [J.mc_join(open), "gates"])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 5.0
				else: J.sk(L_GameData.S, "dust", 5.0)
				J.fcall(ok_4, [(not J.t(L_GamePhasesTown.workOpen())), "dust alone, before a clear"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				J.fcall(ok_4, [L_GamePhasesTown.workOpen(), "a clear and dust"])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 0.0
				else: J.sk(L_GameData.S, "dust", 0.0)
				J.fcall(ok_4, [(not J.t(L_GamePhasesTown.workOpen()))])
				J.fcall(give_2, ["2-wa"])
				J.fcall(ok_4, [L_GamePhasesTown.workOpen(), "a clear and spare gear"])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewOpen()))])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": L_GameData.PACE_BREW_TRO}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": L_GameData.PACE_BREW_TRO})
				J.fcall(ok_4, [L_GameBrew.brewOpen()])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "brewed", 1.0)
				J.fcall(ok_4, [L_GameBrew.brewOpen(), "kept once used"])
				L_GameData.PACE_ON = false
				var _xs172 = J.exc_save()
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "brewed", 0.0)
				pass
				if J.exc == null:
					J.fcall(ok_4, [L_GameBrew.brewOpen()])
					pass
				L_GameData.PACE_ON = true
				J.exc_restore(_xs172)
			var _f173 = func():
				J.fcall(fresh_4, [])
				J.del(L_GameData.S, "unlk")
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.fcall(eq_4, [J.length_(L_GamePacing.unlkTick(true)), 0.0, "a new record is seeded quietly"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), "gates"), 1.0])
				J.fcall(eq_4, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 4.0
				else: J.sk(L_GameData.S, "day", 4.0)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
				var _f174 = func(u_4 = null):
					return (u_4.get("id") if u_4 is Dictionary else J.g(u_4, "id"))
				var f = J.mc_map(L_GamePacing.unlkTick(true), _f174)
				J.fcall(ok_4, [J.mc_includes(f, "town")])
				J.fcall(eq_4, [J.g((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), "town"), 4.0])
				var _f175 = func(n_6 = null):
					return J.mc_test(_RE34, (n_6.get("m") if n_6 is Dictionary else J.g(n_6, "m")))
				J.fcall(ok_4, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f175)])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				L_GamePacing.unlkTick(true)
				J.fcall(eq_4, [J.g((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), "town"), 4.0, "the first day stays"])
				J.sk((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), "junk", 3.0)
				J.sk((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), "faith", (-1.0))
				var o = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_4, [J.g((o.get("unlk") if o is Dictionary else J.g(o, "unlk")), "town"), 4.0])
				J.fcall(ok_4, [((not J.has_key((o.get("unlk") if o is Dictionary else J.g(o, "unlk")), "faith")) if J.t((not J.has_key((o.get("unlk") if o is Dictionary else J.g(o, "unlk")), "junk"))) else (not J.has_key((o.get("unlk") if o is Dictionary else J.g(o, "unlk")), "junk")))])
				if L_GameData.S is Dictionary: L_GameData.S["unlk"] = [1.0]
				else: J.sk(L_GameData.S, "unlk", [1.0])
				J.fcall(ok_4, [(not J.has_key(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "unlk"))])
			return J.fcall(J.get_global("steps"), [["every system has an unlock row, and each row answers as its module does", _f164], ["day one opens the gates alone; the workbench and brewing wait for the gear and trophies that want them", _f169], ["S.unlk keeps the first day each system opened, says \"New:\" at dawn, and survives a save", _f173]])
		J.fcall(test_4, ["Pacing: every system has an unlock row, and each row answers as its module does (and 2 more)", _f163])
		var _f176 = func():
			var _f177 = func():
				J.fcall(richState_2, [])
				J.del(L_GameData.S, "unlk")
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				L_GamePacing.unlkTick(true)
				J.fcall(eq_4, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 0.0])
				var _f178 = func(u_5 = null):
					return L_GamePacing.unlocked((u_5.get("id") if u_5 is Dictionary else J.g(u_5, "id")))
				var _f179 = func(u_6 = null):
					return J.fcall(eq_4, [J.gi((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")), (u_6.get("id") if u_6 is Dictionary else J.g(u_6, "id"))), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (u_6.get("id") if u_6 is Dictionary else J.g(u_6, "id"))])
				J.mc_forEach(J.mc_filter(L_GamePacing.UNLOCK, _f178), _f179)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 1.0)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 1.0)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "crRepelled", 0.0)
				J.fcall(ok_4, [L_GamePacing.unlocked("workshop"), "a Workshop already built stays open"])
			var _f180 = func():
				J.fcall(fresh_4, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.fcall(ok_4, [(not J.t(J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", [])))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "crRepelled", L_GameData.PACE_WS_HELD)
				J.fcall(ok_4, [J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", [])])
				L_GameData.PACE_ON = false
				var _xs181 = J.exc_save()
				J.fcall(ok_4, [(not J.t(J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", [])))])
				pass
				L_GameData.PACE_ON = true
				J.exc_restore(_xs181)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "constructs", 0.0)
				var p = L_GameWorkshop.partTrophies()
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "constructs", 1.0)
				J.fcall(ok_4, [J.gt(L_GameWorkshop.partTrophies(), p)])
				if (not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")):
					L_GamePhyl.PHYL_ON = true
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
					L_GamePhyl.corrRaised({"elite": true})
					J.fcall(ok_4, [J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 0.0), "an elite raised"])
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
					L_GamePhyl.corrRaised({})
					J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 0.0])
					pass
				var _t182 = (J.lt(L_GamePhyl.FM_FORM_S2, 75.0) if J.t(J.lt(L_GamePhyl.FM_FORM_AT, 50.0)) else J.lt(L_GamePhyl.FM_FORM_AT, 50.0))
				J.fcall(ok_4, [(J.lt(L_GamePhyl.FM_FORM_S3, 100.0) if (_t182 is Array or _t182 is Dictionary or (_t182 and _t182 == _t182)) else _t182)])
				J.fcall(ok_4, [J.le(L_GameAbbey.ABBEY_TOWER, 86.0)])
			var _f183 = func():
				J.fcall(fresh_4, [])
				var R = L_GamePacing.roadRows()
				J.fcall(eq_4, [(float(R.size()) if R is Array else J.length_(R)), (float(L_GamePacing.UNLOCK.size()) if L_GamePacing.UNLOCK is Array else J.length_(L_GamePacing.UNLOCK))])
				var h_17 = L_UiCodex.codexSection("road")
				var _f184 = func(u_7 = null):
					return J.fcall(ok_4, [J.mc_includes(h_17, (u_7.get("name") if u_7 is Dictionary else J.g(u_7, "name"))), (u_7.get("name") if u_7 is Dictionary else J.g(u_7, "name"))])
				J.mc_forEach(L_GamePacing.UNLOCK, _f184)
				var _f185 = func(r_2 = null):
					var _t186 = ((not J.eq((r_2.get("st") if r_2 is Dictionary else J.g(r_2, "st")), "next")) if J.t((not J.eq((r_2.get("st") if r_2 is Dictionary else J.g(r_2, "st")), "next"))) else (not J.t(J.g((r_2.get("u") if r_2 is Dictionary else J.g(r_2, "u")), "pre"))))
					return (_t186 if (_t186 is Array or _t186 is Dictionary or (_t186 and _t186 == _t186)) else L_GamePacing.unlocked(J.g((r_2.get("u") if r_2 is Dictionary else J.g(r_2, "u")), "pre")))
				J.fcall(ok_4, [J.mc_every(R, _f185), "a hint only one step ahead"])
				var _f187 = func(r_3 = null):
					return J.eq((r_3.get("st") if r_3 is Dictionary else J.g(r_3, "st")), "later")
				J.fcall(ok_4, [J.mc_some(R, _f187)])
				J.fcall(ok_4, [(not J.mc_includes(h_17, J.g((L_GamePacing.UNLOCK_BY.get("rift") if L_GamePacing.UNLOCK_BY is Dictionary else J.g(L_GamePacing.UNLOCK_BY, "rift")), "hint"))), "the Rift is Later on day one"])
				J.fcall(richState_2, [])
				var _f188 = func(u_8 = null):
					return L_GamePacing.unlocked((u_8.get("id") if u_8 is Dictionary else J.g(u_8, "id")))
				var _t189 = J.mc_test(_RE35, L_UiCodex.codexSection("road"))
				J.fcall(ok_4, [(_t189 if (_t189 is Array or _t189 is Dictionary or (_t189 and _t189 == _t189)) else J.mc_some(L_GamePacing.UNLOCK, _f188))])
			return J.fcall(J.get_global("steps"), [["an old save keeps every system it had open, and is seeded without a flood of \"New:\"", _f177], ["the late kit comes sooner: the Workshop by a crypt that held, half-price first parts, corruption from elites, earlier forms", _f180], ["the road ahead lists every row; a closed one gives its next step, or Later, never further", _f183]])
		J.fcall(test_4, ["Pacing: an old save keeps every system it had open, and is seeded without a flood of \"New:\" (and 2 more)", _f176])
	J.fcall(_f144, [])
	var _f190 = func():
		var _d191 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d191.get("test") if _d191 is Dictionary else J.g(_d191, "test"))
		var ok_5 = (_d191.get("ok") if _d191 is Dictionary else J.g(_d191, "ok"))
		var eq_5 = (_d191.get("eq") if _d191 is Dictionary else J.g(_d191, "eq"))
		var fix_2 = (_d191.get("fix") if _d191 is Dictionary else J.g(_d191, "fix"))
		var fresh_5 = (_d191.get("fresh") if _d191 is Dictionary else J.g(_d191, "fresh"))
		var _setLvl_5 = (_d191.get("setLvl") if _d191 is Dictionary else J.g(_d191, "setLvl"))
		var foe_3 = (_d191.get("foe") if _d191 is Dictionary else J.g(_d191, "foe"))
		var arena_3 = (_d191.get("arena") if _d191 is Dictionary else J.g(_d191, "arena"))
		var _mkMinion_2 = (_d191.get("mkMinion") if _d191 is Dictionary else J.g(_d191, "mkMinion"))
		var _give_3 = (_d191.get("give") if _d191 is Dictionary else J.g(_d191, "give"))
		var renderAll_4 = (_d191.get("renderAll") if _d191 is Dictionary else J.g(_d191, "renderAll"))
		var TABS_1 = (_d191.get("TABS") if _d191 is Dictionary else J.g(_d191, "TABS"))
		var richState_3 = (_d191.get("richState") if _d191 is Dictionary else J.g(_d191, "richState"))
		var invariants_1 = (_d191.get("invariants") if _d191 is Dictionary else J.g(_d191, "invariants"))
		var _f192 = func(s = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs193 = J.exc_save()
			var _rv194 = L_UiView.trText(s)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv194
		var _tr = _f192
		var _f195 = func():
			var _f196 = func(c_5 = null):
				return (c_5[0] if c_5 is Array and c_5.size() > 0 else J.gi(c_5, 0.0))
			return J.new_obj("Set", [J.mc_map(L_UiCodex.CODEX, _f196)])
		var cxIds = _f195
		var _f197 = func():
			var _f198 = func():
				J.fcall(fresh_5, [1.0])
				var ids = J.fcall(cxIds, [])
				for t_6 in J.iter(L_GameSkillsMarket.TIPS):
					J.fcall(ok_5, [J.mc_includes(["core", "ctx", "sys"], L_GameSkillsMarket.tipKind(t_6)), ("kind of " + J.s((t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id"))))])
					J.fcall(ok_5, [J.mc_has(ids, L_GameSkillsMarket.tipCx(t_6)), ((("Codex page of " + J.s((t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id")))) + ": ") + J.s(L_GameSkillsMarket.tipCx(t_6)))])
					J.fcall(ok_5, [J.gi(L_GameSkillsMarket.TIP_META, (t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id"))), ("listed in TIP_META: " + J.s((t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id"))))])
					for m_2 in J.iter(["town", "battle", "raise", "defeat"]):
						if L_GameData.S is Dictionary: L_GameData.S["mode"] = m_2
						else: J.sk(L_GameData.S, "mode", m_2)
						var _xs199 = J.exc_save()
						J.mcall(t_6, "when", [])
						pass
						if J.exc != null:
							var e_2 = J.exc_take()
							J.fcall(ok_5, [false, ((((J.s((t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id"))) + " in ") + J.s(m_2)) + ": ") + J.s((e_2.get("message") if e_2 is Dictionary else J.g(e_2, "message"))))])
							pass
						J.exc_restore(_xs199)
						pass
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
					else: J.sk(L_GameData.S, "mode", "town")
					pass
				var _f200 = func(t_7 = null):
					return (t_7.get("m") if t_7 is Dictionary else J.g(t_7, "m"))
				var all_2 = J.mc_join(J.mc_map(L_GameSkillsMarket.TIPS, _f200), " ")
				J.fcall(ok_5, [(not J.mc_test(_RE36, all_2)), "five gods"])
				var _f201 = func(t_8 = null):
					return J.eq((t_8.get("id") if t_8 is Dictionary else J.g(t_8, "id")), "trait")
				J.fcall(ok_5, [J.mc_test(_RE37, J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f201), "m")), "every evolution step"])
				var _f202 = func(t_9 = null):
					return J.eq((t_9.get("id") if t_9 is Dictionary else J.g(t_9, "id")), "phase")
				J.fcall(ok_5, [J.mc_test(_RE38, J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f202), "m"))])
				J.fcall(eq_5, [(float(L_GamePantheon.GODS.size()) if L_GamePantheon.GODS is Array else J.length_(L_GamePantheon.GODS)), 5.0])
				var _f203 = func(id = null):
					var _f204 = func(t_10 = null):
						return J.eq((t_10.get("id") if t_10 is Dictionary else J.g(t_10, "id")), id)
					return J.fcall(ok_5, [J.mc_some(L_GameSkillsMarket.TIPS, _f204), ("a tip for " + J.s(id))])
				J.mc_forEach(["heart", "brews", "orders", "dread", "nemesis", "mark", "awaken", "bmarket", "insc", "cosmetic"], _f203)
			var _f205 = func():
				J.fcall(fresh_5, [1.0])
				if L_GameData.S is Dictionary: L_GameData.S["tips"] = {}
				else: J.sk(L_GameData.S, "tips", {})
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var _f206 = func(t_11 = null):
					return J.eq(L_GameSkillsMarket.tipKind(t_11), "sys")
				var sys = J.mc_filter(L_GameSkillsMarket.TIPS, _f206)
				var A_ = (sys[0] if sys is Array and sys.size() > 0 else J.gi(sys, 0.0))
				var B_1 = (sys[1] if sys is Array and sys.size() > 1 else J.gi(sys, 1.0))
				var wA = (A_.get("when") if A_ is Dictionary else J.g(A_, "when"))
				var wB = (B_1.get("when") if B_1 is Dictionary else J.g(B_1, "when"))
				var _xs207 = J.exc_save()
				var _f208 = func():
					return J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
				if A_ is Dictionary: A_["when"] = _f208
				else: J.sk(A_, "when", _f208)
				pass
				if J.exc == null:
					var _f209 = func():
						return J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
					if B_1 is Dictionary: B_1["when"] = _f209
					else: J.sk(B_1, "when", _f209)
					pass
					if J.exc == null:
						var _f210 = func(t_12 = null):
							if ((not J.eq(t_12, A_)) and (not J.eq(t_12, B_1))):
								J.si((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), (t_12.get("id") if t_12 is Dictionary else J.g(t_12, "id")), 1.0)
								pass
						J.mc_forEach(L_GameSkillsMarket.TIPS, _f210)
						pass
						if J.exc == null:
							J.fcall(eq_5, [J.g(L_GameSkillsMarket.currentTip(), "id"), (A_.get("id") if A_ is Dictionary else J.g(A_, "id"))])
							pass
							if J.exc == null:
								L_GameSkillsMarket.dismissTip((A_.get("id") if A_ is Dictionary else J.g(A_, "id")))
								pass
								if J.exc == null:
									J.fcall(eq_5, [L_GameSkillsMarket.currentTip(), null, "the second system waits"])
									pass
									if J.exc == null:
										J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "pace"), "sys"), 1.0])
										pass
										if J.exc == null:
											J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 3.0)
											pass
											if J.exc == null:
												J.del((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "stats")
												pass
												if J.exc == null:
													J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 1.0)
													pass
													if J.exc == null:
														J.fcall(eq_5, [J.g(L_GameSkillsMarket.currentTip(), "id"), "stats", "a core tip still shows"])
														pass
														if J.exc == null:
															L_GameSkillsMarket.dismissTip("stats")
															pass
															if J.exc == null:
																L_GameSkillsMarket.dismissTip((A_.get("id") if A_ is Dictionary else J.g(A_, "id")))
																pass
																if J.exc == null:
																	J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "pace"), "sys"), 1.0, "dismissing twice counts once"])
																	pass
																	if J.exc == null:
																		var g_8 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
																		pass
																		if J.exc == null:
																			J.fcall(eq_5, [J.call_static("JSON", "stringify", [J.g((g_8.get("tips") if g_8 is Dictionary else J.g(g_8, "tips")), "pace")]), J.call_static("JSON", "stringify", [J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "pace")]), "kept by a save"])
																			pass
																			if J.exc == null:
																				var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
																				pass
																				if J.exc == null:
																					J.sk((bad.get("tips") if bad is Dictionary else J.g(bad, "tips")), "pace", "x")
																					pass
																					if J.exc == null:
																						J.fcall(ok_5, [(not J.has_key(J.g(L_GamePlayer.normalizeSave(bad), "tips"), "pace")), "a bad pace is dropped"])
																						pass
																						if J.exc == null:
																							var _o211 = L_GameData.S
																							var _t212 = J.n((_o211.get("day") if _o211 is Dictionary else J.g(_o211, "day")))
																							if _o211 is Dictionary: _o211["day"] = _t212 + 1.0
																							else: J.sk(_o211, "day", _t212 + 1.0)
																							pass
																							if J.exc == null:
																								J.fcall(eq_5, [J.g(L_GameSkillsMarket.currentTip(), "id"), (B_1.get("id") if B_1 is Dictionary else J.g(B_1, "id")), "the next dawn brings it"])
																								pass
				if A_ is Dictionary: A_["when"] = wA
				else: J.sk(A_, "when", wA)
				if B_1 is Dictionary: B_1["when"] = wB
				else: J.sk(B_1, "when", wB)
				J.exc_restore(_xs207)
			return J.fcall(J.get_global("steps"), [["each has a kind and a Codex page that exists; every moment reads without error; nothing stale", _f198], ["at most one new system a day; core and moment tips are never held; the pace survives a save", _f205]])
		J.fcall(test_5, ["Tips: each has a kind and a Codex page that exists; every moment reads without error; nothing stale (and 1 more)", _f197])
		var _f213 = func():
			J.fcall(fresh_5, [1.0])
			if L_GameData.S is Dictionary: L_GameData.S["tips"] = {}
			else: J.sk(L_GameData.S, "tips", {})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 3.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_18 = J.fcall(renderAll_4, ["tip in town"])
			var _f214 = func(t_13 = null):
				return J.eq((t_13.get("id") if t_13 is Dictionary else J.g(t_13, "id")), "stats")
			J.mcall(L_UiInput.ACTIONS, "cxgo", ["basics"])
			J.fcall(eq_5, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex"])
			J.fcall(eq_5, [(L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")), "basics"])
			L_GameSkillsMarket.dismissTip("stats")
			J.fcall(arena_3, [[J.fcall(foe_3, [])]])
			h_18 = J.fcall(renderAll_4, ["tip in battle"])
		J.fcall(test_5, ["Tips: the box links its Codex page in town, not in a fight", _f213])
		var _f216 = func():
			J.fcall(richState_3, [])
			var ids_1 = J.fcall(cxIds, [])
			var seen = J.new_obj("Set", [])
			var heads = 0.0
			for t_14 in J.iter(TABS_1):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t_14
				else: J.sk(L_UiIcons.ui, "tab", t_14)
				var h_19 = J.fcall(renderAll_4, [("tab " + J.s(t_14))])
				for m_3 in J.iter(J.mc_matchAll(h_19, J.re("data-a=\"cxgo\" data-k=\"([^\"]+)\"", "g"))):
					J.fcall(ok_5, [J.mc_has(ids_1, (m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0))), ((("tab " + J.s(t_14)) + " links ") + J.s((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0))))])
					J.mc_add(seen, (m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0)))
					pass
				var _t217 = J.mc_match(h_19, J.re("class=\"cx-ln\"", "g"))
				heads = J.add(heads, J.length_((_t217 if (_t217 is Array or _t217 is Dictionary or (_t217 and _t217 == _t217)) else [])))
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			J.fcall(ok_5, [(not J.mc_test(_RE41, J.fcall(renderAll_4, ["codex"]))), "not inside the Codex itself"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_20 = J.fcall(renderAll_4, ["fold"])
			var _t218 = J.mc_test(_RE42, h_20)
			J.fcall(ok_5, [(_t218 if (_t218 is Array or _t218 is Dictionary or (_t218 and _t218 == _t218)) else (not J.mc_test(_RE43, h_20))), "unmapped headings untouched"])
		J.fcall(test_5, ["Codex links: every cxgo on every town tab opens a page that exists; panel headings carry a \"?\"", _f216])
		var _f219 = func():
			J.fcall(fresh_5, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 0.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = [{"id": "n1", "name": "Grubjaw", "g": 0.0, "lvl": 5.0, "k": 1.0, "v": [{"n": "Bob", "d": 1.0}]}]
			else: J.sk(L_GameData.S, "nem", [{"id": "n1", "name": "Grubjaw", "g": 0.0, "lvl": 5.0, "k": 1.0, "v": [{"n": "Bob", "d": 1.0}]}])
			var _f220 = func(x_4 = null):
				return J.mc_test(_RE44, (x_4.get("t") if x_4 is Dictionary else J.g(x_4, "t")))
			J.fcall(ok_5, [J.mc_some(L_UiPanels.goalsAll(), _f220), "a nemesis"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", {})
			var i_11 = 0.0
			for t_15 in J.iter(L_GamePlayer.TITLES):
				var _t221 = J.n(i_11)
				i_11 = _t221 + 1.0
				if (_t221 >= 40.0):
					break
					pass
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_15.get("id") if t_15 is Dictionary else J.g(t_15, "id")), 1.0)
				pass
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = []
			else: J.sk(L_GameData.S, "insc", [])
			var _f222 = func(x_5 = null):
				var _t223 = J.mc_test(_RE45, (x_5.get("t") if x_5 is Dictionary else J.g(x_5, "t")))
				return (J.eq((x_5.get("k") if x_5 is Dictionary else J.g(x_5, "k")), "titles") if (_t223 is Array or _t223 is Dictionary or (_t223 and _t223 == _t223)) else _t223)
			J.fcall(ok_5, [J.mc_some(L_UiPanels.goalsAll(), _f222), "an inscription"])
			var b_7 = J.gi(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["town"] = ((L_GameData.S.get("town") if L_GameData.S is Dictionary else J.g(L_GameData.S, "town")) if J.t((L_GameData.S.get("town") if L_GameData.S is Dictionary else J.g(L_GameData.S, "town"))) else {})
			else: J.sk(L_GameData.S, "town", ((L_GameData.S.get("town") if L_GameData.S is Dictionary else J.g(L_GameData.S, "town")) if J.t((L_GameData.S.get("town") if L_GameData.S is Dictionary else J.g(L_GameData.S, "town"))) else {}))
			J.si((L_GameData.S.get("town") if L_GameData.S is Dictionary else J.g(L_GameData.S, "town")), b_7, 1.0)
			if J.t(L_GameDread.ordersOn()):
				L_GameDread.orders()
				var _f224 = func(x_6 = null):
					return J.mc_test(_RE46, (x_6.get("t") if x_6 is Dictionary else J.g(x_6, "t")))
				J.fcall(ok_5, [J.mc_some(L_UiPanels.goalsAll(), _f224), "orders"])
				L_GameDread.pickOrder(0.0)
				var _f225 = func(x_7 = null):
					return J.mc_test(_RE46, (x_7.get("t") if x_7 is Dictionary else J.g(x_7, "t")))
				J.fcall(ok_5, [(not J.mc_some(L_UiPanels.goalsAll(), _f225)), "taken"])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
			else: J.sk(L_GameData.S, "day", 14.0)
			var _f226 = func(x_8 = null):
				return J.mc_test(_RE47, (x_8.get("t") if x_8 is Dictionary else J.g(x_8, "t")))
			J.fcall(ok_5, [J.eq(J.mc_some(L_UiPanels.goalsAll(), _f226), L_GameBrew.bmOpen()), "the black market on its day"])
			J.fcall(eq_5, [J.le(J.length_(L_UiPanels.goals()), L_UiPanels.GOAL_N), true, (("still at most " + J.s(L_UiPanels.GOAL_N)) + " shown")])
		J.fcall(test_5, ["What next: orders, a nemesis, a free inscription, a heart to forge, a siege and the black market", _f219])
		var _f227 = func():
			J.fcall(fresh_5, [5.0])
			var e_3 = J.fcall(foe_3, [{"atk": 9999.0, "name": "Tunnel Rat"}])
			var r_4 = J.fcall(arena_3, [[e_3]])
			if r_4 is Dictionary: r_4["tj"] = []
			else: J.sk(r_4, "tj", [])
			if r_4 is Dictionary: r_4["tjh"] = {}
			else: J.sk(r_4, "tjh", {})
			J.fcall(fix_2, [0.5])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			var _P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			L_GameRuns.act("strike")
			J.fcall(eq_5, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			var x_9 = J.gi((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), 0.0)
			J.fcall(ok_5, [x_9, "recorded"])
			J.fcall(eq_5, [(x_9.get("d") if x_9 is Dictionary else J.g(x_9, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq_5, [(x_9.get("g") if x_9 is Dictionary else J.g(x_9, "g")), 0.0])
			J.fcall(ok_5, [(J.length_((x_9.get("turns") if x_9 is Dictionary else J.g(x_9, "turns"))) > 0.0), "lines"])
			var _f228 = func(t_16 = null):
				return J.eq((t_16[0] if t_16 is Array and t_16.size() > 0 else J.gi(t_16, 0.0)), 1.0)
			J.fcall(ok_5, [J.mc_every((x_9.get("turns") if x_9 is Dictionary else J.g(x_9, "turns")), _f228), "turn 1"])
			J.fcall(ok_5, [(J.eq(J.g((x_9.get("fb") if x_9 is Dictionary else J.g(x_9, "fb")), "n"), "Tunnel Rat") if J.t((x_9.get("fb") if x_9 is Dictionary else J.g(x_9, "fb"))) else (x_9.get("fb") if x_9 is Dictionary else J.g(x_9, "fb"))), "the blow"])
			J.fcall(ok_5, [(J.eq(J.gi(J.gi((x_9.get("hp") if x_9 is Dictionary else J.g(x_9, "hp")), 1.0), 0.0), 0.0) if J.t(J.gi((x_9.get("hp") if x_9 is Dictionary else J.g(x_9, "hp")), 1.0)) else J.gi((x_9.get("hp") if x_9 is Dictionary else J.g(x_9, "hp")), 1.0)), "where you stood"])
			var _f229 = func(f_1 = null):
				return J.eq((f_1.get("n") if f_1 is Dictionary else J.g(f_1, "n")), "Tunnel Rat")
			J.fcall(ok_5, [J.mc_some((x_9.get("foes") if x_9 is Dictionary else J.g(x_9, "foes")), _f229), "still standing"])
			J.fcall(ok_5, [J.eq(J.typeof_((x_9.get("kn") if x_9 is Dictionary else J.g(x_9, "kn"))), "number"), "what the bestiary knew"])
			var _t230 = L_GameLost.lostShown(x_9)
			J.fcall(ok_5, [(J.mc_test(_RE48, L_GameLost.lostShown(x_9)) if (_t230 is Array or _t230 is Dictionary or (_t230 and _t230 == _t230)) else _t230)])
			var h_21 = J.fcall(renderAll_4, ["defeat"])
			var _t231 = J.mc_test(_RE49, h_21)
			J.fcall(ok_5, [(J.mc_test(_RE50, h_21) if (_t231 is Array or _t231 is Dictionary or (_t231 and _t231 == _t231)) else _t231), "the defeat link"])
			J.mcall(L_UiInput.ACTIONS, "lostv", ["0"])
			h_21 = J.fcall(renderAll_4, ["defeat open"])
			var _t232 = J.mc_test(_RE51, h_21)
			var _t233 = (J.mc_test(_RE52, h_21) if (_t232 is Array or _t232 is Dictionary or (_t232 and _t232 == _t232)) else _t232)
			var _t234 = (J.mc_test(_RE53, h_21) if (_t233 is Array or _t233 is Dictionary or (_t233 and _t233 == _t233)) else _t233)
			J.fcall(ok_5, [(J.mc_test(_RE54, h_21) if (_t234 is Array or _t234 is Dictionary or (_t234 and _t234 == _t234)) else _t234), "the room on the defeat screen"])
			J.mcall(L_UiInput.ACTIONS, "lostv", ["0"])
			J.fcall(eq_5, [(L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), null])
			L_GameRuns.returnTown()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			h_21 = J.fcall(renderAll_4, ["history"])
			J.mcall(L_UiInput.ACTIONS, "lostv", ["0"])
			var i_12 = 0.0
			var _first236 = true
			while true:
				if not _first236:
					i_12 = J.n(i_12) + 1.0
					pass
				_first236 = false
				if not (J.lt(i_12, 4.0)):
					break
				var _r2 = J.fcall(arena_3, [[J.fcall(foe_3, [{"atk": 9999.0}])]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				L_GameRuns.act("strike")
				L_GameRuns.returnTown()
				pass
			J.fcall(eq_5, [J.length_((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))), L_GameLost.LOST_N, ("the last " + J.s(L_GameLost.LOST_N))])
			var g_9 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [(g_9.get("lost") if g_9 is Dictionary else J.g(g_9, "lost"))]), J.call_static("JSON", "stringify", [(L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))]), "kept by a save"])
			var bad_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad_1 is Dictionary: bad_1["lost"] = [{"d": 1.0, "g": 0.0, "turns": [[1.0, "<b>x</b>"], ["y", 2.0]], "hp": null}, {"x": 1.0}, 5.0]
			else: J.sk(bad_1, "lost", [{"d": 1.0, "g": 0.0, "turns": [[1.0, "<b>x</b>"], ["y", 2.0]], "hp": null}, {"x": 1.0}, 5.0])
			var n_7 = J.g(L_GamePlayer.normalizeSave(bad_1), "lost")
			J.fcall(eq_5, [(float(n_7.size()) if n_7 is Array else J.length_(n_7)), 1.0])
			J.fcall(eq_5, [J.length_(J.g((n_7[0] if n_7 is Array and n_7.size() > 0 else J.gi(n_7, 0.0)), "turns")), 1.0])
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [J.g((n_7[0] if n_7 is Array and n_7.size() > 0 else J.gi(n_7, 0.0)), "hp")]), "{}"])
			if L_GameData.S is Dictionary: L_GameData.S["lost"] = n_7
			else: J.sk(L_GameData.S, "lost", n_7)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lostV"] = 0.0
			else: J.sk(L_UiIcons.ui, "lostV", 0.0)
			h_21 = J.fcall(renderAll_4, ["escaped"])
			var _before = J.length_((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_5, [L_GamePlayer.startNGP(null, [])])
			J.fcall(ok_5, [((not J.t((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")))) if J.t((not J.t((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))))) else J.eq(J.length_((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))), 0.0)), "New Game+ starts a clean book"])
			J.fcall(invariants_1, ["lost"])
		J.fcall(test_5, ["Why did I lose: the room is kept turn by turn with the blow, the answers and the bestiary; the defeat screen and History show it", _f227])
		var _f238 = func():
			var x_10 = {"d": 1.0, "g": 0.0, "room": 3.0, "lv": 9.0, "turns": [], "hp": {}, "foes": [], "fb": {"n": "The Rat King", "k": "sig", "mv": "sunder", "w": 1.0}}
			J.fcall(ok_5, [J.mc_test(_RE57, L_GameLost.lostShown(x_10))])
			var _f239 = func(a_3 = null):
				return J.mc_test(_RE58, a_3)
			J.fcall(ok_5, [J.mc_some(L_GameLost.lostAnswers(x_10), _f239)])
			var d = {"d": 1.0, "g": 0.0, "room": 0.0, "lv": 3.0, "turns": [], "hp": {}, "foes": [], "fb": {"k": "dot", "dot": "bleed"}}
			J.fcall(ok_5, [J.mc_test(_RE59, L_GameLost.lostShown(d))])
			var _f240 = func(a_4 = null):
				return J.mc_test(_RE60, a_4)
			J.fcall(ok_5, [J.mc_some(L_GameLost.lostAnswers(d), _f240)])
			J.fcall(eq_5, [L_GameLost.lostKnew(d), null])
			var k_5 = {"d": 1.0, "g": 0.0, "room": 0.0, "lv": 3.0, "turns": [], "hp": {}, "foes": [], "fb": {"n": "Tunnel Rat", "k": "hit"}, "kit": "pack", "kn": 0.0, "kills": 3.0}
			J.fcall(ok_5, [J.mc_test(_RE61, L_GameLost.lostKnew(k_5))])
			var _f241 = func(a_5 = null):
				return J.mc_startsWith(a_5, J.g((L_GameKits.KITS.get("pack") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "pack")), "name"))
			J.fcall(ok_5, [J.mc_some(L_GameLost.lostAnswers(k_5), _f241)])
		J.fcall(test_5, ["Why did I lose: a boss move names its warning and its answer; a wound names its cure", _f238])
	J.fcall(_f190, [])
	var _f242 = func():
		var _d243 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d243.get("test") if _d243 is Dictionary else J.g(_d243, "test"))
		var ok_6 = (_d243.get("ok") if _d243 is Dictionary else J.g(_d243, "ok"))
		var eq_6 = (_d243.get("eq") if _d243 is Dictionary else J.g(_d243, "eq"))
		var _fix_3 = (_d243.get("fix") if _d243 is Dictionary else J.g(_d243, "fix"))
		var setLvl_6 = (_d243.get("setLvl") if _d243 is Dictionary else J.g(_d243, "setLvl"))
		var foe_4 = (_d243.get("foe") if _d243 is Dictionary else J.g(_d243, "foe"))
		var arena_4 = (_d243.get("arena") if _d243 is Dictionary else J.g(_d243, "arena"))
		var mkMinion_3 = (_d243.get("mkMinion") if _d243 is Dictionary else J.g(_d243, "mkMinion"))
		var renderAll_5 = (_d243.get("renderAll") if _d243 is Dictionary else J.g(_d243, "renderAll"))
		var _wonRoom_1 = (_d243.get("wonRoom") if _d243 is Dictionary else J.g(_d243, "wonRoom"))
		var _f244 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "help"
			else: J.sk(L_UiIcons.ui, "tab", "help")
			var h_22 = J.fcall(renderAll_5, ["help"])
			J.fcall(ok_6, [J.mc_includes(h_22, (("last " + J.s(L_GamePlayer.BAK_N)) + " days")), "backup days"])
			J.fcall(ok_6, [J.mc_includes(h_22, ("level " + J.s(L_GamePhasesTown.ULT_LV)))])
			J.fcall(ok_6, [J.mc_includes(h_22, ("level " + J.s(L_GamePantheon.FAITH_LV)))])
			J.fcall(ok_6, [J.mc_includes(h_22, ("level " + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))))])
			var _f245 = func(r_5 = null):
				return J.g(J.gi(L_GameFaithStory.CMDS, r_5), "name")
			J.fcall(ok_6, [J.mc_includes(h_22, J.mc_join(J.mc_map(J.call_static("Object", "values", [L_UiScreens.ORDER_KEYS]), _f245), ", ")), "order names in key order"])
			J.fcall(ok_6, [J.mc_test(_RE62, h_22)])
			J.fcall(ok_6, [(not J.mc_test(_RE63, h_22)), "cursed gates rise to just below your level"])
			J.fcall(eq_6, [J.length_(L_UiPanels.HELP_LATER()), 12.0])
			J.fcall(setLvl_6, [25.0])
			var _f246 = func(x_11 = null):
				return J.eq((x_11[0] if x_11 is Array and x_11.size() > 0 else J.gi(x_11, 0.0)), "Ultimates")
			J.fcall(ok_6, [J.gi(J.mc_find(L_UiPanels.HELP_LATER(), _f246), 2.0), "marked open"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var st_1 = J.fcall(renderAll_5, ["settings"])
			var _t247 = J.mc_test(_RE64, st_1)
			J.fcall(ok_6, [((not J.mc_test(_RE65, st_1)) if (_t247 is Array or _t247 is Dictionary or (_t247 and _t247 == _t247)) else _t247)])
			J.fcall(ok_6, [J.mc_test(_RE66, st_1), "music text is current"])
		J.fcall(test_6, ["Help: How to play reads its numbers from the game and lists what opens later", _f244])
		var _f248 = func():
			var names = [["Strike", "action"], ["Soul Siphon", "action"], ["Bone Ward", "action"]]
			var _f249 = func(M = null):
				J.mc_push(names, [J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 0.0), "upgrade"], [J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 0.0), "upgrade"])
			J.mc_forEach(J.call_static("Object", "values", [L_GameFaithStory.SKILL_MODS]), _f249)
			var _f250 = func(f_2 = null):
				return J.mc_push(names, [J.mc_slice(f_2, 0.0, J.mc_indexOf(f_2, ":")), "power"])
			J.mc_forEach(J.call_static("Object", "values", [L_GameData.FLAGS]), _f250)
			var _f251 = func(c_6 = null):
				return J.mc_push(names, [(c_6.get("name") if c_6 is Dictionary else J.g(c_6, "name")), "order"])
			J.mc_forEach(J.call_static("Object", "values", [L_GameFaithStory.CMDS]), _f251)
			var _f252 = func(a_6 = null):
				return J.mc_push(names, [(a_6.get("name") if a_6 is Dictionary else J.g(a_6, "name")), "affix"])
			J.mc_forEach(J.call_static("Object", "values", [L_GamePhasesTown.AFFIX]), _f252)
			var _f253 = func(s_1 = null):
				return J.mc_push(names, [(s_1.get("name") if s_1 is Dictionary else J.g(s_1, "name")), "skill"])
			J.mc_forEach(L_GameSkillsMarket.SKILLS, _f253)
			var _f254 = func(u_9 = null):
				return J.mc_push(names, [(u_9.get("name") if u_9 is Dictionary else J.g(u_9, "name")), "ultimate"])
			J.mc_forEach(J.call_static("Object", "values", [L_GamePhasesTown.ULTS]), _f254)
			var seen_1 = {}
			for _it255 in J.iter(names):
				var n_8 = (_it255[0] if _it255 is Array and _it255.size() > 0 else J.gi(_it255, 0.0))
				var k_6 = (_it255[1] if _it255 is Array and _it255.size() > 1 else J.gi(_it255, 1.0))
				J.fcall(ok_6, [(not J.t(J.gi(seen_1, n_8))), ((((J.s(n_8) + " is both ") + J.s(J.gi(seen_1, n_8))) + " and ") + J.s(k_6))])
				J.si(seen_1, n_8, k_6)
				pass
		J.fcall(test_6, ["Names: no skill upgrade, unique power, order, affix or basic action shares a name with another", _f248])
		var _f256 = func():
			var _f257 = func():
				J.fcall(setLvl_6, [30.0])
				var t_17 = J.fcall(foe_4, [{"hp": 1000000.0}])
				J.fcall(arena_4, [[t_17]])
				L_GameRuns.hurtFoe(t_17, 1234.0)
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "hit"), "v"), 1234.0])
				L_GameRuns.hurtFoe(t_17, 50.0)
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "hit"), "v"), 1234.0, "only a bigger hit counts"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 17.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kills", 9.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "goldTot", 321.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", true)
				L_GameRuns.returnTown()
				J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), 0.0), "t"), 17.0])
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "kills"), "v"), 9.0])
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "gold"), "v"), 321.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 25.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", true)
				L_GameRuns.returnTown()
				J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), 0.0), "t"), 17.0, "slower does not replace"])
				J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 37.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 5.0)
				L_GameRuns.roomWon()
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "floor"), "v"), 37.0])
				L_GameRuns.returnTown()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
				else: J.sk(L_UiIcons.ui, "tab", "rec")
				var h_23 = J.fcall(renderAll_5, ["records"])
				J.fcall(ok_6, [LT_GameTests.says(h_23, ["Deepest Tower floor", "37"])])
				var keep_3 = J.call_static("JSON", "stringify", [(L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if (J.eq(J.typeof_(J.fv(L_GamePlayer.canNGP)), "function") and J.t(L_GamePlayer.canNGP())):
					L_GamePlayer.startNGP(null)
					J.fcall(eq_6, [J.call_static("JSON", "stringify", [(L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))]), keep_3, "kept through New Game+"])
					pass
				var g_10 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "rec": {"hit": {"v": 5.0, "day": 1.0}, "kills": {"v": (-1.0), "day": 1.0}, "fast": {"0": {"t": 9.0, "day": 2.0}, "9": {"t": 1.0, "day": 1.0}}, "sec": {"1": 4.0, "8": 2.0}, "junk": 1.0}})
				J.fcall(eq_6, [J.g(J.g((g_10.get("rec") if g_10 is Dictionary else J.g(g_10, "rec")), "hit"), "v"), 5.0])
				J.fcall(eq_6, [J.has_key((g_10.get("rec") if g_10 is Dictionary else J.g(g_10, "rec")), "kills"), false])
				J.fcall(eq_6, [J.mc_join(J.call_static("Object", "keys", [J.g((g_10.get("rec") if g_10 is Dictionary else J.g(g_10, "rec")), "fast")])), "0"])
				J.fcall(eq_6, [J.mc_join(J.call_static("Object", "keys", [J.g((g_10.get("rec") if g_10 is Dictionary else J.g(g_10, "rec")), "sec")])), "1"])
				J.fcall(eq_6, [J.has_key((g_10.get("rec") if g_10 is Dictionary else J.g(g_10, "rec")), "junk"), false])
				J.fcall(eq_6, [J.has_key(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "rec": 7.0}), "rec"), false])
			var _f261 = func():
				J.fcall(setLvl_6, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				var r_6 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				L_GameSkillsMarket.skillTick()
				L_GameSkillsMarket.skillTick()
				J.fcall(eq_6, [(r_6.get("tt") if r_6 is Dictionary else J.g(r_6, "tt")), 2.0])
				var e_4 = L_GameRuns.makeSecret(0.0, 5.0)
				if r_6 is Dictionary: r_6["enemies"] = [e_4]
				else: J.sk(r_6, "enemies", [e_4])
				if e_4 is Dictionary: e_4["hp"] = 0.0
				else: J.sk(e_4, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq_6, [J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "sec"), 0.0), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				L_GameRuns.flee()
			return J.fcall(J.get_global("steps"), [["biggest hit, fastest clear, most kills and gold, deepest floor; kept through New Game+ and repaired on load", _f257], ["a turn counter runs through the whole gate, and a slain secret master notes its day", _f261]])
		J.fcall(test_6, ["Records: biggest hit, fastest clear, most kills and gold, deepest floor; kept through New Game+ and repaired on load (and 1 more)", _f256])
		var _f262 = func():
			J.fcall(setLvl_6, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_6, [L_GamePantheon.swear("hon")])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (J.n(L_GamePantheon.DEV_RANKS) * J.n(L_GamePantheon.DEV_STEP)))
			J.fcall(ok_6, [L_GamePantheon.blessed("hon")])
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])]])
			var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 5.0)
			if P__2 is Dictionary: P__2["hp"] = 0.0
			else: J.sk(P__2, "hp", 0.0)
			J.fcall(ok_6, [L_GameGateRules.playerFalls(), "no Grace in the Tower"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])]])
			if P__2 is Dictionary: P__2["hp"] = 0.0
			else: J.sk(P__2, "hp", 0.0)
			J.fcall(ok_6, [(not J.t(L_GameGateRules.playerFalls())), "saved"])
			J.fcall(eq_6, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GamePantheon.GRACE_HP)))])
			if P__2 is Dictionary: P__2["hp"] = 0.0
			else: J.sk(P__2, "hp", 0.0)
			J.fcall(ok_6, [L_GameGateRules.playerFalls(), "only once a run"])
			L_GameRuns.returnTown()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_6, [L_GamePantheon.renounce()])
			J.fcall(ok_6, [L_GamePantheon.swear("dis")])
			J.fcall(ok_6, [(not J.t(L_GamePantheon.blessed("dis"))), "devotion starts over"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_6, [(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0), 0.0])
			L_GameRuns.flee()
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (J.n(L_GamePantheon.DEV_RANKS) * J.n(L_GamePantheon.DEV_STEP)))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), L_GamePantheon.TITHE_SOULS])
			L_GameRuns.flee()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "pantheon"
			else: J.sk(L_UiIcons.ui, "tab", "pantheon")
			J.fcall(ok_6, [J.mc_includes(J.fcall(renderAll_5, ["shrine"]), "Tithe of Souls")])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "faith"
			else: J.sk(L_UiIcons.ui, "cx", "faith")
			J.fcall(ok_6, [J.mc_includes(J.fcall(renderAll_5, ["cx faith"]), "Grace: once a gate run")])
		J.fcall(test_6, ["Faith: rank 5 grants the last boon — Grace saves Morrow's faithful, the Tithe starts the Profane with Souls", _f262])
		var _f263 = func():
			J.fcall(setLvl_6, [(L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock"))])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.mcall(L_UiInput.ACTIONS, "tab", ["tower"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
			else: J.sk(L_UiIcons.ui, "tab", "tower")
			var h_24 = J.fcall(renderAll_5, ["closed"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates", "falls back"])
			J.fcall(ok_6, [(not J.mc_test(_RE67, h_24)), "no tab"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			J.mcall(L_UiInput.ACTIONS, "tab", ["tower"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower"])
			J.fcall(ok_6, [J.mc_test(_RE67, J.fcall(renderAll_5, ["open"]))])
		J.fcall(test_6, ["Tower tab: not shown at all until the Tower opens (three gate clears and level 10)", _f263])
		var _f264 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "titles"
			else: J.sk(L_UiIcons.ui, "tab", "titles")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "all"
			else: J.sk(L_UiIcons.ui, "ttf", "all")
			var h_25 = J.fcall(renderAll_5, ["titles"])
			J.mcall(L_UiInput.ACTIONS, "ttf", ["r2"])
			h_25 = J.fcall(renderAll_5, ["rare"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "all"
			else: J.sk(L_UiIcons.ui, "ttf", "all")
			J.fcall(arena_4, [[J.fcall(foe_4, [])]])
			J.fcall(ok_6, [(not J.mc_test(_RE71, J.fcall(renderAll_5, ["battle"])))])
		J.fcall(test_6, ["Titles: rarity is one dropdown, and the log is not a live region", _f264])
		var _f265 = func():
			J.fcall(setLvl_6, [30.0])
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 20.0)
			L_GameRuns.startTower(1.0)
			var r_7 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var f_3 = 0.0
			var _first266 = true
			while true:
				if not _first266:
					f_3 = J.n(f_3) + 1.0
					pass
				_first266 = false
				if not (J.lt(f_3, 11.0)):
					break
				if r_7 is Dictionary: r_7["tt"] = J.add(((r_7.get("tt") if r_7 is Dictionary else J.g(r_7, "tt")) if J.t((r_7.get("tt") if r_7 is Dictionary else J.g(r_7, "tt"))) else 0.0), 5.0)
				else: J.sk(r_7, "tt", J.add(((r_7.get("tt") if r_7 is Dictionary else J.g(r_7, "tt")) if J.t((r_7.get("tt") if r_7 is Dictionary else J.g(r_7, "tt"))) else 0.0), 5.0))
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_4, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				if J.lt(f_3, 10.0):
					L_GameRuns.descend()
					pass
				pass
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "tw10"), "v"), 50.0, "ten floors at five turns each"])
			L_GameRuns.returnTown()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "streak"), "v"), 1.0, "a Tower climb with floors won counts as a win"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "dt", 321.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", true)
			L_GameRuns.returnTown()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "taken"), "v"), 321.0])
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "streak"), "v"), 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "dt", 9999.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "defeat"
			else: J.sk(L_GameData.S, "mode", "defeat")
			L_GameRuns.returnTown()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "taken"), "v"), 321.0, "a fall does not count"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			J.fcall(mkMinion_3, [{"lvl": 23.0}])
			J.sk_acc(L_GameData.S, "gold", 4321.0)
			L_GamePlayer.checkTitles()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "mlv"), "v"), 23.0])
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "held"), "v"), 4321.0])
			J.sk_acc(L_GameData.S, "gold", 10.0)
			L_GamePlayer.checkTitles()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "held"), "v"), 4321.0, "the most held stays"])
			L_GameGateRules.riftFast({"rift": 12.0, "tt": 30.0})
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF"), 10.0), "t"), 30.0])
			L_GameGateRules.riftFast({"rift": 13.0, "tt": 40.0})
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF"), 10.0), "t"), 30.0, "slower does not replace"])
			J.fcall(eq_6, [L_GameGateRules.riftFastBest(10.0), 30.0])
			J.fcall(eq_6, [L_GameGateRules.riftFastBest(15.0), INF])
			L_GameGateRules.riftFast({"rift": 4.0, "tt": 2.0})
			J.fcall(eq_6, [J.mc_join(J.call_static("Object", "keys", [J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF")])), "10", "below the first band: no record"])
			var a_7 = J.fcall(mkMinion_3, [{"traits": ["thick"]}])
			var b_8 = J.fcall(mkMinion_3, [{"traits": ["vicious"]}])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if J.t(L_GamePhasesTown.fuse((a_7.get("uid") if a_7 is Dictionary else J.g(a_7, "uid")), (b_8.get("uid") if b_8 is Dictionary else J.g(b_8, "uid")))):
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "ftr"), "v"), 2.0])
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_26 = J.fcall(renderAll_5, ["records"])
			var _t267 = J.mc_includes(h_26, "Longest win streak")
			var _t268 = (J.mc_includes(h_26, "Highest minion level") if (_t267 is Array or _t267 is Dictionary or (_t267 and _t267 == _t267)) else _t267)
			var _t269 = (J.mc_includes(h_26, "Most gold held at once") if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268)
			var _t270 = (J.mc_includes(h_26, "50 turns") if (_t269 is Array or _t269 is Dictionary or (_t269 and _t269 == _t269)) else _t269)
			J.fcall(ok_6, [(J.mc_includes(h_26, "The Rift, depth 10") if (_t270 is Array or _t270 is Dictionary or (_t270 and _t270 == _t270)) else _t270)])
			var keep_4 = J.call_static("JSON", "stringify", [(L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_6, [L_GamePlayer.startNGP(null)])
			J.fcall(eq_6, [J.call_static("JSON", "stringify", [(L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))]), keep_4, "kept through New Game+"])
			J.fcall(L_GamePlayer.save, [])
			L_GameData.S = null
			L_GamePlayer.loadGame()
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "tw10"), "v"), 50.0])
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF"), 10.0), "t"), 30.0])
			J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "streak"), "v"), 2.0])
			var g_11 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "rec": {"tw10": {"v": (-3.0), "day": 1.0}, "held": {"v": 9.0, "day": 2.0}, "riftF": {"10": {"t": 5.0, "day": 1.0, "d": 12.0}, "x": {"t": 1.0, "day": 1.0, "d": 1.0}, "15": {"t": 0.0, "day": 1.0, "d": 15.0}}}})
			J.fcall(ok_6, [(not J.has_key((g_11.get("rec") if g_11 is Dictionary else J.g(g_11, "rec")), "tw10"))])
			J.fcall(eq_6, [J.g(J.g((g_11.get("rec") if g_11 is Dictionary else J.g(g_11, "rec")), "held"), "v"), 9.0])
			J.fcall(eq_6, [J.mc_join(J.call_static("Object", "keys", [J.g((g_11.get("rec") if g_11 is Dictionary else J.g(g_11, "rec")), "riftF")])), "10"])
		J.fcall(test_6, ["Records: Tower and Rift splits, win streak, damage survived, minion level, fused traits and gold held; kept through New Game+", _f265])
	J.fcall(_f242, [])
	LT_GameTests.test("The fight's keys are the ones the tips name: skills from 4, Q and W the potions, none on Flee", func():
		LT_GameTests.fresh()
		L_GameData.S.player["skills"] = {"spear": 1.0}
		L_GameData.S["belt"] = {"hp": 1.0, "mp": 1.0}
		LT_GameTests.arena([LT_GameTests.foe(), LT_GameTests.foe()])
		var bar := L_Screens.cmdbar([["act", "strike"], ["act", "siphon"], ["act", "ward"], ["flee", null], ["act", "sk:spear"], ["act", "pot:hp"], ["act", "pot:mp"], ["cmd", "vanguard"]].map(func(x): return {"a": x[0], "k": x[1], "label": str(x[1]), "on": true, "tip": ""}))
		var keys := {}
		for g in bar.groups:
			for t in g.tiles:
				keys["%s:%s" % [t.a, t.k]] = t.key
		LT_GameTests.eq(JSON.stringify(keys.values()), JSON.stringify(["1", "2", "3", "", "4", "Z", "Q", "W"]), "each button's key"))
	LT_GameTests.test("A foe's blow shows its number only once you know its kind (R115)", func():
		LT_GameTests.fresh()
		LT_GameTests.arena([LT_GameTests.foe(), LT_GameTests.foe()])
		var know = L_GameGateRules.foeKnow
		var e = J.gi(J.g(J.g(L_GameData.S, "run"), "enemies"), 0)
		var seen := []
		for told in [{"lv": 0.0}, {"lv": 1.0, "dmg": 12.0}]:
			L_GameGateRules.foeKnow = func(_e = null): return told
			seen.append(L_Inside.foeUnit(e).get("dmg"))
		L_GameGateRules.foeKnow = know
		LT_GameTests.eq(seen[0], null, "unknown: the sign alone")
		LT_GameTests.eq(seen[1], 12.0, "known: the number too"))
	LT_GameTests.test("The Gates page shows every gate at once and opens the one you pick (B1)", func():
		LT_GameTests.fresh()
		var sel = J.g(L_UiIcons.ui, "gtsel")
		L_GameData.S.player["lvl"] = 14.0
		var pics := []
		for i in [0, 1]:
			J.fcall(L_UiInput.ACTIONS["gpick"], [str(i)])
			LT_GameTests.shown(L_UiValley.gatesPageHTML())
			pics.append(L_Screens.data())
		L_UiIcons.ui["gtsel"] = sel
		LT_GameTests.eq(pics[0]["gboard"].tiles.size(), 6, "a doorway for every gate (the abbey stays hidden)")
		for i in [0, 1]:
			LT_GameTests.eq(pics[i]["gpan"].i, i, "the picked gate is the open one")
			LT_GameTests.eq(str(pics[i]["gpan"].enter.k), str(i), "and Enter goes there"))
	LT_GameTests.test("The town shows every building with the picked one open and the siege folded; the market's shelves open what you pick; the shut black market still shows its trades (B2)", func():
		LT_GameTests.fresh()
		var ui: Dictionary = {}
		for k in ["bsel", "sgo", "mk", "mkp"]:
			ui[k] = J.g(L_UiIcons.ui, k)
		L_GameData.S.player["lvl"] = 14.0
		var siege_was = L_GamePhasesTown.siegeOpen
		L_GamePhasesTown.siegeOpen = func(): return true
		var draw := func(page: Callable, key: String) -> Dictionary:
			page.call()
			return L_Screens.data()[key]
		L_UiIcons.ui["sgo"] = false
		J.fcall(L_UiInput.ACTIONS["bsel"], ["ossuary"])
		var town: Dictionary = draw.call(L_UiTown.buildHTML, "town")
		J.fcall(L_UiInput.ACTIONS["sgopen"], [null])
		var open: Dictionary = draw.call(L_UiTown.buildHTML, "town")
		L_UiIcons.ui["mk"] = "buy"
		L_GameSkillsMarket.shopStock()
		var first: Dictionary = L_Screens.market()
		J.fcall(L_UiInput.ACTIONS["mkpick"], [str(first.wares[1].k)])
		var second: Dictionary = L_Screens.market()
		L_GameData.S["day"] = 2.0
		var bm: Dictionary = draw.call(L_Screens.bm_html, "bmarket")
		L_GamePhasesTown.siegeOpen = siege_was
		for k in ui:
			L_UiIcons.ui[k] = ui[k]
		LT_GameTests.eq(town.pan.id, "ossuary", "the picked building's card is the open one")
		LT_GameTests.ok(town.tiles.size() == J.to_array(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])).filter(func(k): return J.t(L_GameTown2.bOpen(k))).size() and town.tiles.filter(func(t): return t.sel).size() == 1, "every open building a tile, one of them picked")
		LT_GameTests.eq(town.siege.open, false, "the siege is one folded line")
		LT_GameTests.eq(open.siege.open, true, "that opens when pressed")
		LT_GameTests.eq(first.wares[0].sel, true, "the first ware starts picked")
		LT_GameTests.eq(second.wares[1].sel, true, "a press picks another")
		LT_GameTests.eq(second.pick.name, second.wares[1].name, "and its card is the one shown")
		LT_GameTests.ok(not bm.open and bm.has("shut") and bm.trades.size() >= 4, "the shut stall shows what it will trade"))
	LT_GameTests.test("The army's pages are boards: a minion opens its card and an order moves it, the Flesh Pit takes two bodies of a role, a charm and a plot open where picked (B3)", func():
		LT_GameTests.fresh()
		var ui: Dictionary = {}
		for k in ["asel", "fuse", "fuse2", "mkp", "gplot", "confirm", "rename", "swap", "mtab"]:
			ui[k] = J.g(L_UiIcons.ui, k)
			L_UiIcons.ui[k] = null
		L_GameData.S = L_GamePlayer.normalizeSave(JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json")))
		var A: Dictionary = L_UiInput.ACTIONS
		var draw := func(page: Callable, key: String) -> Dictionary:
			page.call()
			return L_Screens.data()[key]
		var army := func() -> Dictionary: return draw.call(L_UiArmy.armyTabHTML, "aboard")
		var lane := func(b: Dictionary, uid: String) -> String: return str(b.lanes.filter(func(l): return l.tiles.any(func(t): return t.uid == uid))[0].id)
		var first: Dictionary = army.call()
		J.fcall(A["apick"], ["3903"])
		var picked: Dictionary = army.call()
		J.fcall(A["mrow"], ["3903"])
		var moved: Dictionary = army.call()
		J.fcall(A["mtab"], ["charm"])
		var pouch: Dictionary = army.call()
		J.fcall(A["pick"], ["3903|weapon"])
		var shut: Dictionary = army.call()
		var spare: String = first.lanes[2].tiles[0].uid
		J.fcall(A["apick"], [spare])
		J.fcall(A["swapo"], [spare])
		var trade: Dictionary = army.call()
		J.fcall(A["swapo"], [spare])
		J.fcall(A["mkpick"], ["army|tools"])
		var sorting: Dictionary = army.call()
		J.fcall(A["mkpick"], ["army|"])
		J.fcall(A["fusepick"], ["4683"])
		var one: Dictionary = draw.call(L_UiArmy.fleshPitHTML, "fleshpit")
		J.fcall(A["fuse2"], ["5297"])
		var two: Dictionary = draw.call(L_UiArmy.fleshPitHTML, "fleshpit")
		J.fcall(A["mkpick"], ["charm|w:3517"])
		var charms: Dictionary = draw.call(L_ScreensArmy.charms_html, "cboard")
		J.fcall(A["gplot"], ["1"])
		var garden: Dictionary = draw.call(L_ScreensArmy.garden_html, "garden")
		L_GameData.S.gold = 1e6
		var fused = L_GamePhasesTown.fuse(4683.0, 5297.0)
		for k in ui:
			L_UiIcons.ui[k] = ui[k]
		LT_GameTests.eq("".join(PackedStringArray(first.lanes.map(func(l): return l.id))), "fbr", "a lane for each row and one for the Reserve")
		LT_GameTests.eq(first.pan.uid, first.lanes[0].tiles[0].uid, "a card is open from the start")
		LT_GameTests.eq(picked.pan.uid, "3903", "a press opens another's")
		LT_GameTests.ok(picked.pan.orders.any(func(o): return o.a == "mrow" and o.on), "its orders are on the card")
		LT_GameTests.ok(lane.call(picked, "3903") != lane.call(moved, "3903"), "and move it to the other row")
		LT_GameTests.ok(pouch.pan.charm.open and not shut.pan.charm.open, "a card's charm place opens the pouch, and another drawer shuts it")
		LT_GameTests.eq(trade.lanes[0].tiles[0].a + ":" + trade.lanes[0].tiles[0].k, "swap:" + str(first.lanes[0].tiles[0].uid) + "|" + spare, "a Reserve minion that asks to swap makes the army's faces the ones to press")
		LT_GameTests.ok(first.tools.sorts.is_empty() and sorting.tools.sorts.size() == 2, "the orders for the army and the Reserve wait behind Sort")
		LT_GameTests.ok(one.has("a") and not one.has("out"), "one body waits for a second")
		LT_GameTests.ok(two.has("b") and two.out.btn.a == "fuse", "two of a role show what climbs out, and Fuse")
		LT_GameTests.eq(str(["lvl", "maxHp", "title"].map(func(k): return two.out[k])), str(["lvl", "maxHp", "title"].map(func(k): return L_ScreensArmy._face(fused)[k])), "and it climbs out as shown")
		LT_GameTests.eq(charms.pan.who[0].uid, "3517", "a worn charm shows who wears it")
		LT_GameTests.eq(str(garden.plots.map(func(t): return t.sel)), str([false, true, false]), "the picked plot is the open one"))
	# B4: the hero's boards (game/screens_hero.gd)
	LT_GameTests.test("Hero boards (B4): the open skill's card learns it, a bag piece put on keeps its card, a kept loadout shows its gear, the forge fills its sockets", func():
		var ui := {}
		for k in ["mkp", "confirm", "sort", "ench", "hfsw", "lren", "hfB", "hfS", "hfL"]:
			ui[k] = J.g(L_UiIcons.ui, k)
			L_UiIcons.ui[k] = null
		var bag = J.g(L_Scenes.VIEW, "bag")
		L_Scenes.VIEW["bag"] = "all"
		L_GameData.S = L_GamePlayer.normalizeSave(JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json")))
		var A: Dictionary = L_UiInput.ACTIONS
		var draw := func(page: Callable, key: String) -> Dictionary:
			page.call()
			return L_Screens.data()[key]
		var sk: Dictionary = draw.call(L_ScreensHero.skills_html, "skboard")
		J.fcall(A["learn"], [sk.pan.btn.k])
		var sk2: Dictionary = draw.call(L_ScreensHero.skills_html, "skboard")
		J.fcall(A["mkpick"], ["skill|cap:rot2"])
		var cap: Dictionary = draw.call(L_ScreensHero.skills_html, "skboard")
		var g0: Dictionary = draw.call(L_ScreensHero.gear_html, "gearb")
		var u: String = g0.bag.filter(func(t): return t.slot == "weapon")[0].u
		J.fcall(A["mkpick"], ["gear|b:" + u])
		var g1: Dictionary = draw.call(L_ScreensHero.gear_html, "gearb")
		J.fcall(A["equip"], [u])
		var g2: Dictionary = draw.call(L_ScreensHero.gear_html, "gearb")
		J.fcall(A["losave"], ["0"])
		J.fcall(A["mkpick"], ["gear|l:0"])
		var g3: Dictionary = draw.call(L_ScreensHero.gear_html, "gearb")
		L_GameData.S.trophies["b:The Pale Sovereign"] = 1.0
		var hf: Dictionary = draw.call(L_ScreensHero.forge_html, "hfboard")
		if hf.has("anvil"): J.fcall(A["hfl"], [hf.steps[2].tiles[0].k])
		var hf2: Dictionary = draw.call(L_ScreensHero.forge_html, "hfboard")
		for k in ui:
			L_UiIcons.ui[k] = ui[k]
		L_Scenes.VIEW["bag"] = bag
		var G2 = LT_GameTests
		G2.eq(str(sk.paths.map(func(p): return p.skills.size())), str([5, 5, 5, 5]), "four paths of five skills")
		G2.ok(sk.pan.btn.a == "learn" and sk.pan.btn.on, "the first card is one you can learn")
		G2.eq(sk2.sp, sk.sp - 1, "and its button spends the point")
		G2.eq(cap.pan.kind + cap.pan.id, "caprot2", "a capstone opens its own card")
		G2.ok(g1.pan.btns[0].a == "equip" and g1.pan.has("lock"), "a bag piece can be worn or locked from its card")
		G2.eq(g2.worn[0].k, "gear|w:weapon", "the weapon's place")
		G2.ok(g2.worn[0].sel and g2.pan.btns[0].a == "unequip", "keeps the card of the piece put on it")
		G2.eq(g3.pan.gear.filter(func(x): return x.has("ic")).size(), 3, "a kept loadout shows its three pieces")
		G2.eq(hf2.anvil.socks.size(), 1, "a picked line fills a socket"))
	LT_GameTests.test("Fewer presses (B7): the Board opens over the page and an order is taken on it, a squad is suggested and remembered, one press fills the belt", func():
		var ui := {}
		for k in ["board", "dawn", "rsq", "lsq", "rc", "rt", "msg", "confirm"]:
			ui[k] = J.g(L_UiIcons.ui, k)
			L_UiIcons.ui[k] = null
		L_GameData.S = L_GamePlayer.normalizeSave(JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json")))
		var A: Dictionary = L_UiInput.ACTIONS
		var S = L_GameData.S
		J.fcall(A["goal"], ["||quest"])
		L_Screens.board_place()
		var rows: Array = L_Screens._lists["board"].rows
		var takes := rows.filter(func(r): return r.btns.any(func(b): return b.a == "ord"))
		J.fcall(A["ord"], [takes[0].btns[0].k])
		L_Screens.board_place()
		var held: Array = L_Screens._lists["board"].rows.filter(func(r): return r.tag.contains("in hand"))
		J.fcall(A["tab"], ["h-army"])
		var left := L_Screens.board_place()
		var lead = L_Screens._war_lead()
		var squad: Array = L_Screens.squad_now(lead)
		var mine := [squad[-1]]
		J.fcall(A["tab"], ["war"])
		for u in squad.slice(0, -1): J.fcall(A["rsq"], [u])   # all but one stay home
		J.fcall(A["raid"], [null])
		var sent := J.to_array(L_GameSkillsMarket.raidOrders()).size()
		S.raidOrders = []
		var again: Array = L_Screens.squad_now(L_Screens._war_lead())
		S.belt.hp = 0.0
		S.gold = 1e6
		J.fcall(A["buypot"], ["hp|max"])
		var full := J.n(S.belt.hp)
		for k in ui: L_UiIcons.ui[k] = ui[k]
		var G2 = LT_GameTests
		G2.ok(rows.size() > 6 and takes.size() > 1, "the Board lists the day's contracts, orders among them")
		G2.eq(held.size(), 1, "an order pressed is in hand")
		G2.eq(left, "", "another page closes the Board")
		G2.ok(squad.size() > 1, "a squad is suggested")
		G2.eq(sent, 1, "and marches without a press more")
		G2.eq(str(again), str(mine), "the next order starts from the squad last sent")
		G2.eq(full, J.n(L_GameBrew.beltMax()), "one press fills the belt"))
	# B6: the town houses' boards and the dawn (game/screens_houses.gd)
	LT_GameTests.test("Town house boards (B6): the Pit takes fighters and an order, the crypt opens a room or a place to dig, the Library changes a post, a god's altar opens, the dawn's plan fills and empties", func():
		var ui := {}
		for k in ["mkp", "confirm", "crSel", "pitSel", "pitTac", "pitBet", "apsel"]:
			ui[k] = J.g(L_UiIcons.ui, k)
			L_UiIcons.ui[k] = null
		var save: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))
		save.pit.rank = 20.0
		save.pit.beat = range(20).map(func(i): return float(i))
		save.faith = null
		L_GameData.S = L_GamePlayer.normalizeSave(save)
		var A: Dictionary = L_UiInput.ACTIONS
		var draw := func(page: Callable, key: String) -> Dictionary:
			page.call()
			return L_Screens.data()[key]
		var p0: Dictionary = draw.call(L_ScreensHouses.pit_html, "ptboard")
		for t in p0.bout.pool.slice(0, 3):
			J.fcall(A[t.a], [t.k])
		J.fcall(A["pittac"], ["fury"])
		var p1: Dictionary = draw.call(L_ScreensHouses.pit_html, "ptboard")
		var c0: Dictionary = draw.call(L_ScreensHouses.crypt_html, "crboard")
		L_GameData.S.crypt.rooms[0].tr = []
		var wx0 = L_GameWx.WX_ON
		L_GameWx.WX_ON = true   # day 101 is a thaw: soft ground, traps cost less
		var tag: Dictionary = draw.call(L_ScreensHouses.crypt_html, "crboard").pan.traps.filter(func(t): return t.a == "crtrap" and t.on)[0]
		var purse: float = L_GameData.S.gold
		J.fcall(A.crtrap, [tag.k])
		var trap_paid: float = purse - L_GameData.S.gold
		L_GameWx.WX_ON = wx0
		J.fcall(A["crsel"], [c0.dig.k])
		var c1: Dictionary = draw.call(L_ScreensHouses.crypt_html, "crboard")
		J.fcall(A["apset"], ["0|rest"])
		var l1: Dictionary = draw.call(L_ScreensHouses.library_html, "lbboard")
		J.fcall(A["mkpick"], ["god|vesh"])
		var g1: Dictionary = draw.call(L_ScreensHouses.temple_html, "tpboard")
		var d0: Dictionary = draw.call(L_ScreensHouses.dawn_html, "dnboard")
		J.fcall(A[d0.opts[0].a], [d0.opts[0].k])
		var d1: Dictionary = draw.call(L_ScreensHouses.dawn_html, "dnboard")
		J.fcall(A[d1.watches[0].a], [d1.watches[0].k])
		var d2: Dictionary = draw.call(L_ScreensHouses.dawn_html, "dnboard")
		for k in ui:
			L_UiIcons.ui[k] = ui[k]
		var G3 = LT_GameTests
		var chosen := func(l: Array) -> int: return l.filter(func(t): return t.get("sel", false)).size()
		G3.eq(chosen.call(p0.bout.pool), 0, "no one is picked for the bout yet")
		G3.eq(chosen.call(p1.bout.pool), 3, "three presses pick three fighters")
		G3.eq(p1.bout.tacs.filter(func(t): return t.sel)[0].g, "fury", "and an order")
		G3.eq(c0.pan.i, 0, "the crypt opens on its first room")
		G3.eq(trap_paid, tag.gold, "a trap costs what its tile says, in a thaw too")
		G3.ok(c1.dig.sel and c1.pan.dig and c1.pan.kinds.size() == 6, "the bare rock opens the six kinds of room")
		G3.eq(l1.jobs.posts.filter(func(t): return t.sel)[0].g, "rest", "the apprentice rests")
		G3.eq(g1.god.id, "vesh", "the altar's god is on the card")
		G3.ok(not d0.watches[0].get("g", "") and d1.watches[0].get("g", "") and not d2.watches[0].get("g", ""), "a plan fills the first watch, pressed again it is empty"))
	LT_GameTests.test("Ledger and Codex (B5): the folded tabs open their views, every page fills on a new game and a long one, a typed word finds its cards, no Codex word is lost", func():
		var ui := {}
		for k in ["mkp", "tab", "cx", "cxq", "coll"]: ui[k] = J.g(L_UiIcons.ui, k)
		var G2 = LT_GameTests
		var L = L_ScreensLedger
		var hooks := [L_GameRuns.log_, L_Scenes.sfx, L_Fx.spy]
		L_Inside._top()   # the page reader's tables and the client's commands; its hooks on the log, the sounds and the drawing are taken off again
		L_GameRuns.log_ = hooks[0]
		L_Scenes.sfx = hooks[1]
		L_Fx.spy = hooks[2]
		var pages := {"lstory": L.story_html, "lmem": L.mem_html, "lcoll": L.coll_html, "lrec": L.rec_html, "lbes": L.bes_html, "lcodex": L.codex_html}
		G2.eq(L.fold("hist"), "rec", "History is in the Records")
		G2.eq(L.fold("play"), "rec", "and so is How I play")
		G2.eq(L.fold("help"), "codex", "How to play is a page of the Codex")
		G2.eq(J.g(L_UiIcons.ui, "cx"), "help", "and opens on it")
		for sv in ["", "day101"]:
			G2.fresh()
			if sv != "": L_GameData.S = L_GamePlayer.normalizeSave(JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/%s.json" % sv)))
			L_UiIcons.ui["cxq"] = ""
			for k in pages:
				L_Screens.reset()
				pages[k].call()
				var d = L_Screens._lists.get(k)
				G2.ok(d is Dictionary, k + " is drawn")
				G2.ok(not JSON.stringify(d).contains("-922337"), k + " shows no broken number")
		J.fcall(L_Inside.CMDS["type"], [{"cmd": "type", "id": 7.0, "el": "cxq", "value": "poison"}])
		L_Screens.reset()
		L.codex_html()
		var found: Dictionary = L_Screens._lists["lcodex"]
		var bare := func(s): return L_PageReader._re("[^A-Za-z0-9]").sub(L_PageReader._re("<[^>]*>|&[a-z#0-9]+;").sub(str(s), "", true), "", true)
		var lost := []
		for c in L_UiCodex.CODEX:
			if c[0] == "ask": continue
			var words := ""
			for b in L._blocks(str(L_UiCodex.codexSection(c[0]))):
				words += str(b.get("h", "")) + str(b.get("p", ""))
				for x in b.get("btns", []): words += str(x.label)
				for x in b.get("cards", []): words += str(x.name) + str(x.tag) + str(x.text)
			if bare.call(words) != bare.call(L_UiCodex.codexSection(c[0])): lost.append(c[0])
		var falls := {}   # bug hunt 6: rot leaves no foe to name; the fall and its lost room are still one, with a name
		L._falls(falls, [{"day": 48.0, "g": 5.0, "room": 3.0, "by": "Blighted", "b": "dot"}], [{"d": 48.0, "g": 5.0, "r": 3.0, "fb": null}])
		G2.eq(str([falls.falls.size(), falls.falls[0].name, falls.falls[0].room]), str([1, "Blighted", true]), "a fall to rot is one fall")
		L._falls(falls, [], [{"d": 47.0, "g": 5.0, "r": 3.0}])
		G2.ok(not str(falls.falls).contains("undefined") and falls.falls[0].name != "", "a lost room without a killer has a name")
		for k in ui: L_UiIcons.ui[k] = ui[k]
		G2.eq(found.typed, "poison", "the search field reaches the rules")
		G2.ok(JSON.stringify(found.hits).to_lower().contains("poison"), "and finds cards")
		G2.eq(str(lost), "[]", "Codex pages with words missing"))
	# R105: the first hour's guide (game/game_guide.gd): the welcome, cards and their pointers, the first steps, the seals
	var G = LT_GameTests
	G.test("Guide (R105): the welcome on a fresh game, tips with pointers, the first steps, Turkish, restarting, and New seals on opened systems", func():
		G.fresh()
		var A: Dictionary = L_UiInput.ACTIONS
		G.eq(L_GameGuide.card().get("kind"), "intro", "a fresh game opens on the welcome")
		J.fcall(A.gintro, ["on"])
		var c := L_GameGuide.card()
		G.eq(c.get("id"), "stats", "then the stat tip")
		G.eq(c.point[0], "alloc:constitution", "pointing at Constitution's +")
		var hud = load("res://scripts/turns_hud.gd")   # the tiles of one of your dead are the fight screen's own
		var tiles: Array = hud.KEYS.keys().map(func(k): return "%s:%s" % [hud.ACT, k])
		for t in L_GameSkillsMarket.TIPS + L_GameGuide.GTIPS:
			var ps: Array = L_GameGuide.POINT.get(str(J.g(t, "id")), [])
			for pt in ps:
				G.ok(str(pt).contains(":") and (A.has(str(pt).get_slice(":", 0)) or str(pt).begins_with("nightpick:") or tiles.has(str(pt))), "%s points at %s, a press the game has" % [J.g(t, "id"), pt])
		for id in L_GameGuide.POINT:
			G.ok((L_GameSkillsMarket.TIPS + L_GameGuide.GTIPS).any(func(t): return str(J.g(t, "id")) == id), "a pointer for a tip that exists: " + id)
		for st in L_GameGuide.STEP_POINT:
			for pt in st:
				G.ok(A.has(str(pt).get_slice(":", 0)) or str(pt).begins_with("nightpick:"), "a first step points at a press the game has: " + str(pt))
		L_GamePlayer.alloc("constitution")
		L_GamePlayer.alloc("constitution")
		L_GamePlayer.alloc("will")
		c = L_GameGuide.card()
		G.eq(str(c.get("kind")) + str(c.get("i")), "step1", "points spent: the next first step (raise a minion)")
		J.fcall(A.gstep, ["1"])
		G.eq(L_GameGuide.card().get("id"), "s:2", "Later puts that step away and the next one shows")
		G.eq(L_GameGuide.STEP_POINT.size(), L_UiPanels.FIRST_STEPS.size(), "every first step has somewhere to point")
		for i in 6:
			J.fcall(A.gstep, [str(i)])
		G.eq(L_GameGuide.card().get("id"), "s:6", "the later steps show too")
		G.eq(L_GameGuide.card().point[0], "enter:0", "and point at the first gate not cleared")
		for i in [6, 7]:
			J.fcall(A.gstep, [str(i)])
		G.eq(L_GameGuide.card().get("id"), "s:8", "down to the last gate")
		var kept = L_GameData.S.get("kept")
		var ti = L_GameData.S.get("ti")
		L_GameData.S.erase("kept")   # Ironman has no nights
		L_GameData.S["ti"] = {"clr": {"0": 1.0}}
		L_GameData.S.player.lvl = 3.0
		G.eq(L_GameGuide._step().point[0], "enter:0", "Ironman: not at a gate above your level")
		G.ok(str(L_GameGuide._step().m).contains("asks for level"), "and it says what the gate asks")
		L_GameData.S.player.lvl = 30.0
		G.eq(L_GameGuide._step().point[0], "enter:1")
		L_GameData.S.player.lvl = 1.0
		if ti != null: L_GameData.S["ti"] = ti
		else: L_GameData.S.erase("ti")
		if kept != null: L_GameData.S["kept"] = kept
		# every moment tip reads and checks in town, in a fight and on the raise screen without breaking
		for g in L_GameGuide.GTIPS:
			G.ok(str(g.m.call() if g.m is Callable else g.m).length() > 20 and not str(g.m.call() if g.m is Callable else g.m).contains(": "), g.id + " has words (and no colon a translation would split on)")
		G.arena([G.foe(), G.foe()])
		L_GameData.S.run["turn"] = 1.0
		for g in L_GameGuide.GTIPS:
			g.when.call()
		G.eq(L_GameGuide.card().get("id"), "battle", "a fight: the fight tip first")
		J.fcall(A.tip, ["battle"])
		L_GameData.S.run["turn"] = 2.0
		G.eq(L_GameGuide.card().get("id"), "g_siphon", "then Soul Siphon heals, with its numbers")
		L_GameData.S.player["hp"] = 1.0
		G.eq(L_GameGuide.card().get("id"), "g_lowhp", "badly hurt comes first in a fight")
		L_Scenes.VIEW["lang"] = "tr"
		for g in L_GameGuide.GTIPS:
			var en := str(g.m.call() if g.m is Callable else g.m)
			G.ok(str(L_Inside.tx(en)) != en and str(L_Inside.tx(g.t)) != g.t, g.id + " reads in Turkish")
		for l in L_GameGuide.intro_lines():
			G.ok(str(L_Inside.tx(l[2])) != l[2], "the welcome reads in Turkish: " + l[1])
		L_Scenes.VIEW["lang"] = "en"
		# I know the way: no cards, no seals; Start the guide again: the welcome once more
		G.fresh()
		J.fcall(A.gintro, ["off"])
		G.ok(L_GameGuide.card().is_empty() and L_GameGuide.off(), "I know the way turns the guide off")
		J.fcall(A.gagain, [null])
		G.eq(L_GameGuide.card().get("kind"), "intro", "Start the guide again shows the welcome")
		# New seals: only systems that opened since the guide first looked, until their page is opened
		G.fresh()
		L_GameGuide.card()
		L_GameData.S["unlk"] = {"town": 2.0}
		G.ok(L_GameGuide.fresh().has("town") and L_GameGuide.fresh().has("h-necro"), "the town opened: its tab and home wear the seal")
		J.fcall(A.tab, ["town"])
		G.ok(not L_GameGuide.fresh().has("town"), "opening it takes the seal off")
		G.fresh()
		L_GameData.S["day"] = 40.0
		L_GameData.S["runs"] = 60.0
		L_GameData.S["unlk"] = {"tower": 12.0}
		L_GameGuide.card()
		G.ok(L_GameGuide.fresh().is_empty(), "an old save: what opened before the guide came wears no seal")
	)
	G.test("Guide: Raise the dead waits for a body that can be raised, and the low-health card names a draught only when one is on the belt", func():
		G.fresh(30.0)
		var S_: Dictionary = L_GameData.S
		G.raiseScene([G.corpse()])
		S_["tips"] = {"intro": 1.0}
		S_.player.mana = 999.0
		var id := func(): return str(L_GameGuide.card().get("id", ""))
		G.eq(id.call(), "raise")
		S_.player.mana = 0.0
		G.ok(id.call() != "raise", "no mana")
		S_.player.mana = 999.0
		while L_GameSkillsMarket.armyUsed() < L_GamePlayer.slots(): G.mkMinion({})
		while J.t(L_GamePhasesTown.reserveRoom()): S_.reserve.append(S_.army[0].duplicate(true))
		G.ok(id.call() != "raise", "no room anywhere")
		G.arena([G.foe({})])
		S_.player.hp = 1.0
		for n in [1.0, 0.0]:
			S_.belt["hp"] = n
			var c: Dictionary = L_GameGuide.state().card
			G.eq(str([c.id, c.m.contains("Healing Draught"), c.s]), str(["g_lowhp", n > 0.0, "Both heal you." if n > 0.0 else "It hits, and it heals you."])))
	G.test("Guide (R118): a card is a strip of signs, a title of four words and a line of twelve; the other tips show the sign of their page and their first sentence", func():
		G.fresh()
		var n := func(s): return str(s).split(" ", false).size()
		var signs := func(id: String, pics: Array) -> void:
			var kinds := pics.filter(func(x): return x is Array)
			G.ok(kinds.size() >= 1 and kinds.size() <= 3 and pics.size() == kinds.size() * 2 - 1, id + ": one to three signs with a joint between")
			for i in pics.size():
				if i % 2: G.ok(pics[i] in ["->", "+", ","], id + ": a joint")
				else: G.ok(pics[i].size() == 2 and pics[i][0] in ["rec", "cb", "coin", "vessel", "own", "crypt", "page", "key", "mark", "pack", "art"], id + ": a sign")
		for id in L_GameGuide.CARDS:
			var c: Array = L_GameGuide.CARDS[id]
			signs.call(id, c[0])
			G.ok(n.call(c[1]) <= 12, id + ": " + c[1])
			if c.size() > 2: G.ok(n.call(c[2]) <= 4, id + ": " + c[2])
		for t in L_GameSkillsMarket.TIPS + L_GameGuide.GTIPS:
			var id := str(J.g(t, "id"))
			G.ok(n.call(L_GameGuide._title({"id": id, "t": t.t})) <= 4, id + " has a short title")
			if not L_GameGuide.CARDS.has(id) and id != "g_move":
				signs.call(id, [L_GameGuide._sign_of(id)])
				G.ok(L_GameGuide._sign_of(id) != ["own", "help"], id + " has a sign of its own")
		for id in L_GameGuide.OPENS: G.ok(L_GameGuide.CARDS.has("o:" + id), id)
		for r in L_GameGuide.ROLE_WORDS: G.ok(L_GameGuide.CARDS.has("g_move:" + r), r)
		for i in L_UiPanels.FIRST_STEPS.size():
			G.ok(L_GameGuide.CARDS.has("s:%d" % i) and n.call(L_GameGuide._title({"id": "s:%d" % i, "t": L_UiPanels.FIRST_STEPS[i][0]})) <= 4, "step %d" % i)
		G.eq(L_GameGuide.first_sentence("One or two. Three."), "One or two.")
		G.eq(L_GameGuide.first_sentence("Kulenin 3. katı açık. Git."), "Kulenin 3. katı açık.")
		G.eq(L_GameGuide.first_sentence("It can be one of two: this, or that. So."), "It can be one of two.")
		J.fcall(L_UiInput.ACTIONS.gintro, ["on"])
		var c: Dictionary = L_GameGuide.state().card
		G.eq(c.s, L_GameGuide.CARDS.stats[1])
		G.ok(str(c.m).begins_with("Strength: ") and str(c.pics) == str(L_GameGuide.CARDS.stats[0]), "the full text is still there for hover")
		c = {"kind": "step", "id": "s:6", "face": "sealed", "ask": 8, "t": "", "m": ""}
		G.eq(L_GameGuide._look(c).s, "It asks for level 8."))
	G.test("First days: the title's new game has nights and opens one thing each dawn, in order, and I know the way opens all", func():
		L_GameModes.newGameMode("normal")   # what the title's new game calls
		var S_: Dictionary = L_GameData.S
		G.ok(S_.get("kept") is Dictionary and S_.get("slow") is Dictionary, "nights from the first day, and nothing open yet")
		G.eq(L_GameRuns.raiseCost({"lvl": 1.0, "rankI": 0.0}), 0.0, "the first raise asks no mana")
		S_["firstRaise"] = 0.0
		S_.player["lvl"] = 12.0
		S_["day"] = 9.0
		S_["troph"] = {"dust": 9.0}
		S_["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}
		S_["kept"] = {"0": 1.0, "1": 1.0, "2": 1.0}
		G.ok(not J.t(L_GamePhasesTown.townOpen()) and not J.t(L_GamePhasesTown.towerOpen()) and not J.t(L_GamePhasesTown.faithOpen()), "earned, but no dawn has opened them")
		var seen := []
		for i in 12:
			S_["day"] = J.n(S_["day"]) + 1.0
			var id := L_GamePacing.dawn()
			if id != "": seen.append(id)
		G.eq(str(seen), str(L_GamePacing.ORDER.filter(func(x): return seen.has(x))), "one a dawn, in order")
		G.eq(seen[0], "town", "the town first")
		G.ok(seen.has("tower") and J.t(L_GamePhasesTown.towerOpen()) and J.t(L_GamePhasesTown.townOpen()), "and all that is earned opens")
		var back = L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_)))
		G.eq(str(back.slow.keys()), str(S_.slow.keys()), "a save keeps what has opened")
		L_GameModes.newGameMode("normal")
		L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}
		J.fcall(L_UiInput.ACTIONS.gintro, ["off"])
		G.ok(not L_GameData.S.has("slow") and J.t(L_GamePhasesTown.townOpen()), "I know the way: open as soon as earned")
		var old = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 3.0}})
		G.ok(not old.has("slow"), "an older save holds nothing back")
	)
	G.test("Guide: the ringed press ends its tip, and before the next gate it names what you left undone", func():
		L_GameModes.newGameMode("normal")
		var S_: Dictionary = L_GameData.S
		J.fcall(L_UiInput.ACTIONS.gintro, ["on"])
		S_["run"] = null
		S_["tips"] = {"intro": 1.0}
		for t in L_GameSkillsMarket.TIPS + L_GameGuide.GTIPS: S_.tips[J.g(t, "id")] = 1.0
		for i in 5: S_.tips["s:%d" % i] = 1.0
		S_.player["pts"] = 0.0
		S_.player["lvl"] = 5.0
		S_.player["sp"] = 1.0
		var c := L_GameGuide.card()
		G.eq(str(c.get("id")) + " " + c.point[0], "ready learn:spear", "a skill point waits")
		S_.player["sp"] = 0.0
		S_["gold"] = 500.0
		G.eq(L_GameGuide.card().point[0], "buypot:hp", "gold and no draught")
		L_GameSkillsMarket.buyPotion("hp")
		c = L_GameGuide.card()
		G.eq(str(c.get("id")) + " " + c.point[0], "s:5 nightpick:0", "ready: the night")
		S_.player["sp"] = 1.0
		J.fcall(L_UiInput.ACTIONS.tip, ["ready"])
		G.eq(L_GameGuide.card().get("id"), "s:5", "Got it puts it away")
		S_["day"] = 2.0
		G.eq(L_GameGuide.card().get("id"), "ready", "till tomorrow")
		S_["watches"] = 0.0
		S_.player["sp"] = 0.0
		G.eq(L_GameGuide.card().point[0], "rest:*", "no watch left: end the day")
		S_.tips.erase("g_lvlup")
		S_.player["pts"] = 1.0
		L_GameGuide.pressed("alloc", "constitution")
		G.ok(J.t(S_.tips.get("g_lvlup")), "the ringed press ended the tip")
	)


static var _RE1 = J.re("From the Ledger", "")
static var _RE2 = J.re("The Ledger is open", "")
static var _RE4 = J.re("Recommended Lv 5\\+", "")
static var _RE5 = J.re("Lv 6&ndash;9", "")
static var _RE7 = J.re("Recommended Lv [1-4]\\+", "")
static var _RE8 = J.re("recommended from level 5\\.", "")
static var _RE10 = J.re("Hard\\/Brutal\\/Nightmare: E \\d+\\/\\d+\\/\\d+, D 7\\/8\\/9", "")
static var _RE11 = J.re("^Her zorluk çipi", "")
static var _RE12 = J.re("title=\"Foes shrug off 66% of every hit you and your minions land\\. Piercing skills such as Bone Spear ignore part of it\\.\">armor 66%<span class=\"sr-only\">", "")
static var _RE13 = J.re("^Düşmanlar senin ve hizmetkârlarının her vuruşunun %30", "")
static var _RE15 = J.re("Your first always answers", "")
static var _RE16 = J.re("Your first raise always answers", "")
static var _RE17 = J.re("<p class=\"q-note guide-link\"><button class=\"linkbtn\" data-a=\"tab\" data-k=\"help\">How to play &middot; first steps (\\d)\\/9<\\/button><\\/p>", "")
static var _RE18 = J.re("Begin: to the gates", "")
static var _RE21 = J.re("[A-Z]<", "")
static var _RE24 = J.re("goal-list", "")
static var _RE25 = J.re("raise more of the dead", "")
static var _RE26 = J.re("clear the gates you know again", "")
static var _RE27 = J.re("simply lapses at dawn, at no cost", "")
static var _RE28 = J.re("dawn costs", "")
static var _RE30 = J.re("data-k=\"town\"", "")
static var _RE31 = J.re("data-k=\"tower\"", "")
static var _RE32 = J.re("The Board", "")
static var _RE34 = J.re("^New: The town and the Reserve", "")
static var _RE35 = J.re("Open since day", "")
static var _RE36 = J.re("four Old Gods", "")
static var _RE37 = J.re("5, 10, 18 and 28", "")
static var _RE38 = J.re("twist", "")
static var _RE41 = J.re("class=\"cx-ln\"", "")
static var _RE42 = J.re("<h2 class=\"win-h\" id=\"h-goal\">What next<span class=\"fold-sum\">", "")
static var _RE43 = J.re("id=\"h-goal\"", "")
static var _RE44 = J.re("Grubjaw waits for you in the Rat Warren", "")
static var _RE45 = J.re("inscription slot", "")
static var _RE46 = J.re("orders are posted", "")
static var _RE47 = J.re("black market", "")
static var _RE48 = J.re("card showed", "")
static var _RE49 = J.re("data-a=\"lostv\" data-k=\"0\"", "")
static var _RE50 = J.re("Why did I fall", "")
static var _RE51 = J.re("class=\"lost\"", "")
static var _RE52 = J.re("Turn 1", "")
static var _RE53 = J.re("Was it shown\\?", "")
static var _RE54 = J.re("The bestiary", "")
static var _RE57 = J.re("announced 1 turn ahead", "")
static var _RE58 = J.re("Taunt it onto a vanguard", "")
static var _RE59 = J.re("go past your ward", "")
static var _RE60 = J.re("Healing Draught", "")
static var _RE61 = J.re("not studied its kind \\(3 of 25 kills\\)", "")
static var _RE62 = J.re("saves itself after every action", "")
static var _RE63 = J.re("rise to your level", "")
static var _RE64 = J.re("after every action", "")
static var _RE65 = J.re("every time you are in town", "")
static var _RE66 = J.re("each gate, the Tower, the Rift", "")
static var _RE67 = J.re("data-a=\"tab\" data-k=\"tower\"", "")
static var _RE71 = J.re("class=\"log\" aria-live", "")
