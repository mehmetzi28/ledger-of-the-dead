# Translated from src/groups/raids-and-expeditions.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_RaidsAndExpeditions
extends RefCounted

static func _top():
	var _f1 = func():
		var test = [null]
		var ok = [null]
		var eq = [null]
		var near = [null]
		var fix = [null]
		var seq = [null]
		var setLvl = [null]
		var foe = [null]
		var arena = [null]
		var mkMinion = [null]
		var corpse = [null]
		var raiseScene = [null]
		var give = [null]
		var renderAll = [null]
		var cdx = [null]
		var invariants = [null]
		var bossFight = [null]
		var cmdr = [null]
		var wonRoomDoors = [null]
		var _fn2 = func():
			J.fcall(arena[0], [[J.fcall(foe[0], [{"hp": 0.0, "dead": true}])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 0.0)
			J.fcall(fix[0], [0.99])
			L_GameRuns.roomWon()
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors", ["fight", "elite"])
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		wonRoomDoors[0] = _fn2
		var _d3 = J.g(J.builtin("window"), "LOTD_T")
		test[0] = (_d3.get("test") if _d3 is Dictionary else J.g(_d3, "test"))
		ok[0] = (_d3.get("ok") if _d3 is Dictionary else J.g(_d3, "ok"))
		eq[0] = (_d3.get("eq") if _d3 is Dictionary else J.g(_d3, "eq"))
		near[0] = (_d3.get("near") if _d3 is Dictionary else J.g(_d3, "near"))
		fix[0] = (_d3.get("fix") if _d3 is Dictionary else J.g(_d3, "fix"))
		seq[0] = (_d3.get("seq") if _d3 is Dictionary else J.g(_d3, "seq"))
		setLvl[0] = (_d3.get("setLvl") if _d3 is Dictionary else J.g(_d3, "setLvl"))
		foe[0] = (_d3.get("foe") if _d3 is Dictionary else J.g(_d3, "foe"))
		arena[0] = (_d3.get("arena") if _d3 is Dictionary else J.g(_d3, "arena"))
		mkMinion[0] = (_d3.get("mkMinion") if _d3 is Dictionary else J.g(_d3, "mkMinion"))
		corpse[0] = (_d3.get("corpse") if _d3 is Dictionary else J.g(_d3, "corpse"))
		raiseScene[0] = (_d3.get("raiseScene") if _d3 is Dictionary else J.g(_d3, "raiseScene"))
		give[0] = (_d3.get("give") if _d3 is Dictionary else J.g(_d3, "give"))
		renderAll[0] = (_d3.get("renderAll") if _d3 is Dictionary else J.g(_d3, "renderAll"))
		cdx[0] = (_d3.get("cdx") if _d3 is Dictionary else J.g(_d3, "cdx"))
		invariants[0] = (_d3.get("invariants") if _d3 is Dictionary else J.g(_d3, "invariants"))
		bossFight[0] = (_d3.get("bossFight") if _d3 is Dictionary else J.g(_d3, "bossFight"))
		var _f4 = func(o = null):
			return J.fcall(mkMinion[0], [J.call_static("Object", "assign", [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0}, o])])
		cmdr[0] = _f4
		var _f5 = func():
			var c = J.fcall(raiseScene[0], [[J.fcall(corpse[0], [{"elite": true}]), J.fcall(corpse[0], [{}])], 5.0])
			J.fcall(fix[0], [0.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
			L_GameRuns.tryRaise(J.g(J.gi((c.get("corpses") if c is Dictionary else J.g(c, "corpses")), 0.0), "id"))
			J.fcall(ok[0], [L_GameSkillsMarket.hasTrait(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "commander"), (("an elite rose leading (roll 0 < " + J.s(L_GameSkillsMarket.CMD_ELITE)) + ")")])
			L_GameRuns.tryRaise(J.g(J.gi((c.get("corpses") if c is Dictionary else J.g(c, "corpses")), 1.0), "id"))
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.hasTrait(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0), "commander"))), "an ordinary body never leads"])
			J.fcall(ok[0], [(not J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, "commander")), "never an ordinary trait roll"])
			var lead = J.fcall(mkMinion[0], [{"elite": true, "traits": ["commander", "thick"], "lvl": 10.0, "role": "striker"}])
			var plain = J.fcall(mkMinion[0], [{"traits": ["vicious"], "lvl": 12.0, "role": "striker"}])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var k = L_GamePhasesTown.fuse((lead.get("uid") if lead is Dictionary else J.g(lead, "uid")), (plain.get("uid") if plain is Dictionary else J.g(plain, "uid")))
			J.fcall(ok[0], [J.eq(k, plain), "the higher level one is kept"])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.hasTrait(k, "commander"))), "fusion never hands Commander to a plain minion"])
			var g = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"army": [{"role": "striker", "lvl": 3.0, "rankI": 0.0, "name": "Imp", "traits": ["commander", "vicious"]}, {"role": "striker", "lvl": 3.0, "rankI": 0.0, "name": "Imp", "elite": true, "traits": ["commander"]}]}])])]))
			J.fcall(eq[0], [J.mc_join(J.g(J.gi((g.get("army") if g is Dictionary else J.g(g, "army")), 0.0), "traits")), "vicious"])
			J.fcall(eq[0], [J.mc_join(J.g(J.gi((g.get("army") if g is Dictionary else J.g(g, "army")), 1.0), "traits")), "commander"])
		J.fcall(test[0], ["Commanders: only elites and bosses lead; raises, evolutions, fusion and saves keep it that way", _f5])
		var _f6 = func():
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			var c_1 = J.fcall(cmdr[0], [])
			var a = J.fcall(mkMinion[0], [{"lvl": 12.0}])
			var b = J.fcall(mkMinion[0], [{"lvl": 12.0}])
			var d = J.fcall(mkMinion[0], [{"lvl": 12.0}])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 3.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid"))]))), "never an uncleared gate"])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, []))), "never alone"])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((a.get("uid") if a is Dictionary else J.g(a, "uid")), 1.0, [(b.get("uid") if b is Dictionary else J.g(b, "uid"))]))), "only a Commander leads"])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid")), (b.get("uid") if b is Dictionary else J.g(b, "uid")), (d.get("uid") if d is Dictionary else J.g(d, "uid"))]))), (("squad size: " + J.s((J.n(L_GameSkillsMarket.squadMax(c_1)) - 1.0))) + " followers for a base-form elite")])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid")), (b.get("uid") if b is Dictionary else J.g(b, "uid"))])])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 4.0, "nobody leaves before nightfall"])
			J.fcall(eq[0], [L_GameSkillsMarket.raidN(), 0.0])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))), 1.0])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 0.0, [(d.get("uid") if d is Dictionary else J.g(d, "uid"))]))), "one squad per Commander"])
			var c2 = J.fcall(cmdr[0], [])
			J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.sendRaid((c2.get("uid") if c2 is Dictionary else J.g(c2, "uid")), 0.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid"))]))), "a promised follower cannot march twice"])
			var _f7 = func(m = null):
				return (not J.eq(m, c2))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok[0], [J.mc_test(_RE0, J.fcall(renderAll[0], ["sub-tabs"])), "War table sub-tab"])
			J.fcall(ok[0], [(not J.mc_test(_RE1, J.fcall(renderAll[0], ["gates only"]))), "not on the gates list"])
			J.mcall(L_UiInput.ACTIONS, "gsub", ["war"])
			var h = J.fcall(renderAll[0], ["war table"])
			var _t8 = J.mc_test(_RE2, h)
			var _t9 = (J.mc_test(_RE3, h) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
			var _t10 = (J.mc_test(_RE4, h) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
			var _t11 = (J.mc_test(_RE5, h) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
			J.fcall(ok[0], [(J.mc_test(_RE6, h) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)])
			var _t12 = J.mc_test(J.new_obj("RegExp", [(J.s(J.m_round((J.n(L_GameExp.expNightOdds(L_GameSkillsMarket.orderSquad(J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), 0.0)), J.g(J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), 0.0), "t"), J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), 0.0))) * 100.0))) + "% a night now")]), h)
			J.fcall(ok[0], [((not J.mc_test(_RE7, h)) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12), "odds shown as a percent"])
			var _f13 = func():
				var _o14 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats")
				var _t15 = J.add((_o14.get("will") if _o14 is Dictionary else J.g(_o14, "will")), 20.0)
				if _o14 is Dictionary: _o14["will"] = _t15
				else: J.sk(_o14, "will", _t15)
			L_GameRuns.vitals(_f13)
			J.fcall(ok[0], [L_GameSkillsMarket.recallRaid(0.0)])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))), 0.0])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 4.0, "cancelled at no cost"])
			J.fcall(invariants[0], ["cancelled after Will changed"])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid")), (b.get("uid") if b is Dictionary else J.g(b, "uid"))])])
			var used = L_GameSkillsMarket.armyUsed()
			L_GameSkillsMarket.marchRaids()
			J.fcall(eq[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
			J.fcall(eq[0], [L_GameSkillsMarket.armyUsed(), used, "raiders keep their army places while away"])
			J.fcall(eq[0], [L_GameSkillsMarket.raidN(), 3.0])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))), 0.0])
			J.fcall(ok[0], [J.gt(J.g(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "odds"), 0.0), "odds taken as they march"])
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = []
			else: J.sk(L_GameData.S, "raids", [])
			J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_1, a, b)
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(a.get("uid") if a is Dictionary else J.g(a, "uid")), (b.get("uid") if b is Dictionary else J.g(b, "uid"))])])
			L_GameRuns.release((a.get("uid") if a is Dictionary else J.g(a, "uid")))
			L_GameSkillsMarket.marchRaids()
			J.fcall(eq[0], [J.length_(J.g(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "units")), 2.0, "a released follower is simply not in the squad"])
			J.mcall((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), "push", J.concat_all([J.to_array(J.g(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "units"))]))
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = []
			else: J.sk(L_GameData.S, "raids", [])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_1.get("uid") if c_1 is Dictionary else J.g(c_1, "uid")), 1.0, [(b.get("uid") if b is Dictionary else J.g(b, "uid"))])])
			var _f16 = func(m_1 = null):
				return (not J.eq(m_1, c_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f16)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f16))
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GameSkillsMarket.marchRaids()
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 0.0, "no Commander: the order lapses"])
			J.fcall(ok[0], [J.mc_test(_RE8, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"))])
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b), "the follower stays home"])
			var big = J.fcall(mkMinion[0], [{"boss": true, "traits": ["commander"], "stage": 2.0, "lvl": 12.0}])
			J.fcall(eq[0], [L_GameSkillsMarket.squadMax(big), J.add(J.add(J.add(1.0, L_GameSkillsMarket.RAID_SQUAD), 2.0), 1.0)])
		J.fcall(test[0], ["Raids: a Commander orders a raid for tonight; the squad fights on all day, marches at nightfall and keeps its places while away", _f6])
		var _f17 = func():
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			var c_2 = J.fcall(cmdr[0], [{"lvl": 10.0, "rankI": 0.0}])
			var a_1 = J.fcall(mkMinion[0], [{"lvl": 10.0}])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
			else: J.sk(L_GameData.S, "watches", 1.0)
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_2.get("uid") if c_2 is Dictionary else J.g(c_2, "uid")), 0.0, [(a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid"))])])
			L_GameRuns.startRun(0.0)
			var _t18 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_2)
			J.fcall(ok[0], [(J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_1) if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else _t18), "still fighting with you"])
			J.fcall(fix[0], [0.0])
			L_GameRuns.flee()
			J.fcall(eq[0], [(J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0) if J.t(J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) else (J.length_((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) > 0.0)), true])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))), 1.0, "marched when the last watch ended the day"])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))), 0.0])
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_2), "home at dawn"])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_2.get("uid") if c_2 is Dictionary else J.g(c_2, "uid")), 0.0, [(a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid"))])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.restDay()
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))), 2.0, "Rest until dawn marches it too"])
		J.fcall(test[0], ["Raids: the squad fights the rest of the day; the day ending (last watch or Rest until dawn) sends it, and it is home at dawn", _f17])
		var _f19 = func():
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			var c_3 = J.fcall(cmdr[0], [])
			var _f20 = func():
				return J.fcall(mkMinion[0], [{"lvl": 12.0, "rankI": 2.0}])
			var f = J.mc_map([1.0, 2.0, 3.0], _f20)
			var o1 = L_GameSkillsMarket.raidOdds([c_3], 2.0)
			var o3 = L_GameSkillsMarket.raidOdds(J.mc_concat([c_3], f), 2.0)
			J.fcall(ok[0], [J.gt(o3, o1), ((("more hands " + J.s(o1)) + " ") + J.s(o3))])
			J.fcall(ok[0], [(J.le(o3, L_GameSkillsMarket.RAID_MAX) if J.t(J.ge(o1, L_GameSkillsMarket.RAID_MIN)) else J.ge(o1, L_GameSkillsMarket.RAID_MIN)), "bounds"])
			var e = J.fcall(mkMinion[0], [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0, "stage": 2.0}])
			J.fcall(ok[0], [J.gt(L_GameSkillsMarket.raidOdds(J.mc_concat([e], f), 2.0), L_GameSkillsMarket.raidOdds(J.mc_concat([c_3], f), 2.0)), "an evolved Commander leads better"])
			var _f21 = func(m_2 = null):
				return (not J.eq(m_2, e))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f21)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f21))
			var _f22 = func(m_3 = null):
				return (m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")), 2.0, J.mc_map(J.mc_slice(f, 0.0, 2.0), _f22)), "send"])
			var g0 = J.g(L_GameData.S, "gold")
			var inv0 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
			var xp0 = J.add(J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "xp"), (J.n(J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "lvl")) * 1000000.0))
			J.fcall(fix[0], [0.0])
			L_GamePlayer.endDay()
			J.fcall(ok[0], [J.gt(J.g(L_GameData.S, "gold"), g0), ((("gold " + J.s(J.g(L_GameData.S, "gold"))) + " ") + J.s(g0))])
			J.fcall(ok[0], [J.gt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), inv0), "gear"])
			J.fcall(ok[0], [J.gt(J.add(J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "xp"), (J.n(J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "lvl")) * 1000000.0)), xp0), "XP"])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 0.0])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 4.0, "everyone home"])
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "won"), true])
			J.fcall(eq[0], [L_GamePlayer.T_("raidWins"), 1.0])
			var _f23 = func(it = null):
				return (not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")))
			J.fcall(ok[0], [J.mc_every((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f23), "never a unique"])
			var gb = J.fcall(mkMinion[0], [{"lvl": 12.0, "rankI": 2.0, "traits": ["gravebound"]}])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")), 2.0, [J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "uid"), (gb.get("uid") if gb is Dictionary else J.g(gb, "uid"))])])
			J.fcall(fix[0], [0.99])
			L_GamePlayer.endDay()
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "won"), false])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 5.0, "the Approach failed: the night is lost, nobody falls"])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")), 2.0, [J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "uid"), (gb.get("uid") if gb is Dictionary else J.g(gb, "uid"))])])
			J.fcall(seq[0], [[0.0, 0.99, 0.0], 0.0])
			L_GamePlayer.endDay()
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "won"), false])
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "lost"), 0.0, "the Commander shields the first who would fall"])
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")), 2.0, [J.g((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "uid"), (gb.get("uid") if gb is Dictionary else J.g(gb, "uid"))])])
			L_GameSkillsMarket.marchRaids()
			J.sk(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "saved", 1.0)
			J.fcall(seq[0], [[0.0, 0.99, 0.0], 0.0])
			L_GamePlayer.endDay()
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "won"), false])
			J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")), 0.0), "lost"), 1.0])
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_3), "the Commander always comes home"])
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), gb), "Grave-bound never fall"])
			J.fcall(ok[0], [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))), "the other follower fell"])
			J.fcall(invariants[0], ["after raids"])
		J.fcall(test[0], ["Raids: odds grow with the squad and its Commander; a win pays gold, gear and XP, a loss can cost followers", _f19])
		var _f24 = func():
			J.fcall(eq[0], [J.mc_join([L_GameSkillsMarket.RAID_GOLD, L_GameSkillsMarket.RAID_XP, L_GameSkillsMarket.RAID_ITEM3, L_GameSkillsMarket.RAID_LOSS, L_GameSkillsMarket.RAID_K]), "3,0.5,0.5,0.3,0.6", "rewards pulled back 2026-11-19 for the full heat:0 guard rail; odds and losses untouched"])
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
			var c_4 = J.fcall(cmdr[0], [])
			var f_1 = J.fcall(mkMinion[0], [{"lvl": 12.0, "rankI": 2.0}])
			var _f25 = func(m_4 = null):
				return ((not J.eq(m_4, f_1)) if J.t((not J.eq(m_4, c_4))) else (not J.eq(m_4, c_4)))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25))
			var need_ = L_GameData.mneed((f_1.get("lvl") if f_1 is Dictionary else J.g(f_1, "lvl")))
			var xp0_1 = (f_1.get("xp") if f_1 is Dictionary else J.g(f_1, "xp"))
			var g0_1 = J.g(L_GameData.S, "gold")
			var inv0_1 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
			J.fcall(fix[0], [0.0])
			if f_1 is Dictionary: f_1["role"] = "mender"
			else: J.sk(f_1, "role", "mender")
			L_GameExp.resolveRaid({"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c_4, f_1]})
			J.fcall(eq[0], [(J.n(J.g(L_GameData.S, "gold")) - J.n(g0_1)), J.m_round(((((15.0 + (20.0 * 4.0)) * 3.0) * J.n(L_GameSkillsMarket.RAID_GOLD)) * J.n(L_GameData.ngpReward())))])
			J.fcall(eq[0], [(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) - J.n(inv0_1)), 3.0, "a roll under RAID_ITEM3 brings the third piece"])
			J.fcall(ok[0], [(J.gt((f_1.get("lvl") if f_1 is Dictionary else J.g(f_1, "lvl")), 12.0) if J.t(J.gt((f_1.get("lvl") if f_1 is Dictionary else J.g(f_1, "lvl")), 12.0)) else J.eq((J.n((f_1.get("xp") if f_1 is Dictionary else J.g(f_1, "xp"))) - J.n(xp0_1)), J.m_round((J.n(need_) * J.n(L_GameSkillsMarket.RAID_XP))))), "half a level"])
			J.fcall(ok[0], [J.mc_test(_RE9, J.fcall(cdx[0], ["raids"])), "Codex"])
			J.fcall(eq[0], [L_UiView.trText("3x a gate's gold, two or three pieces of gear from its table (never a unique) and half of a level of XP for each member."), "Bir kapının altınının x3'i, tablosundan iki ya da üç parça teçhizat (asla eşsiz değil) ve her üyeye yarım seviyelik TP."])
		J.fcall(test[0], ["Raids: measured pay, 3x a gate's gold and half a level of XP, stated in the Codex", _f24])
		var _f26 = func():
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			var c_5 = J.fcall(cmdr[0], [{"lvl": 10.0, "rankI": 0.0}])
			var a_2 = J.fcall(mkMinion[0], [{"lvl": 10.0}])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((c_5.get("uid") if c_5 is Dictionary else J.g(c_5, "uid")), 0.0, [(a_2.get("uid") if a_2 is Dictionary else J.g(a_2, "uid"))])])
			var o_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq[0], [J.length_((o_1.get("raidOrders") if o_1 is Dictionary else J.g(o_1, "raidOrders"))), 1.0])
			J.fcall(eq[0], [J.g(J.gi((o_1.get("raidOrders") if o_1 is Dictionary else J.g(o_1, "raidOrders")), 0.0), "cu"), (c_5.get("uid") if c_5 is Dictionary else J.g(c_5, "uid"))])
			J.fcall(eq[0], [J.length_((o_1.get("army") if o_1 is Dictionary else J.g(o_1, "army"))), 2.0, "an order keeps its squad in the army"])
			J.fcall(eq[0], [J.length_(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"raidOrders": [{"di": 99.0, "cu": 1.0, "uids": []}, "x", {"di": 0.0}]}])])])), "raidOrders")), 0.0, "bad orders dropped"])
			J.del(L_GameData.S, "raidOrders")
			J.fcall(eq[0], [J.length_(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "raidOrders")), 0.0, "old saves: no orders"])
			if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = (o_1.get("raidOrders") if o_1 is Dictionary else J.g(o_1, "raidOrders"))
			else: J.sk(L_GameData.S, "raidOrders", (o_1.get("raidOrders") if o_1 is Dictionary else J.g(o_1, "raidOrders")))
			L_GameSkillsMarket.marchRaids()
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq[0], [J.length_((g_1.get("raids") if g_1 is Dictionary else J.g(g_1, "raids"))), 1.0])
			J.fcall(eq[0], [J.length_(J.g(J.gi((g_1.get("raids") if g_1 is Dictionary else J.g(g_1, "raids")), 0.0), "units")), 2.0])
			J.fcall(eq[0], [J.g(J.gi(J.g(J.gi((g_1.get("raids") if g_1 is Dictionary else J.g(g_1, "raids")), 0.0), "units"), 0.0), "nick"), (c_5.get("nick") if c_5 is Dictionary else J.g(c_5, "nick"))])
			J.fcall(eq[0], [J.length_((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army"))), 0.0])
			J.fcall(eq[0], [J.g(J.gi((g_1.get("raids") if g_1 is Dictionary else J.g(g_1, "raids")), 0.0), "odds"), J.g(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "odds"), "the odds they marched with"])
			var _f27 = func(m_5 = null):
				return (m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid"))
			var ids = J.mc_map(J.g(J.gi((g_1.get("raids") if g_1 is Dictionary else J.g(g_1, "raids")), 0.0), "units"), _f27)
			var _f28 = func(u = null):
				return J.le(u, (g_1.get("uid") if g_1 is Dictionary else J.g(g_1, "uid")))
			J.fcall(ok[0], [J.mc_every(ids, _f28), "ids stay below the counter"])
			var bad = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"raids": [{"di": 99.0, "units": []}, "x", {"di": 0.0, "units": [{"nope": 1.0}]}]}])])]))
			J.fcall(eq[0], [J.length_((bad.get("raids") if bad is Dictionary else J.g(bad, "raids"))), 0.0])
			J.fcall(fix[0], [0.0])
			L_GamePlayer.endDay()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
			else: J.sk(L_UiIcons.ui, "gsub", "war")
			J.fcall(ok[0], [J.mc_test(_RE10, J.fcall(renderAll[0], ["raid log"]))])
		J.fcall(test[0], ["Raids: orders and marched squads survive a save and a reload; the War table shows the last raids", _f26])
		var _f29 = func():
			var _f30 = func():
				J.fcall(setLvl[0], [39.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
				J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.riftOpen()))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "rift"
				else: J.sk(L_UiIcons.ui, "gsub", "rift")
				J.fcall(ok[0], [J.mc_test(_RE11, J.fcall(renderAll[0], ["rift locked"]))])
				J.fcall(setLvl[0], [45.0])
				J.fcall(ok[0], [L_GameSkillsMarket.riftOpen()])
				J.fcall(ok[0], [(not J.t(L_GameSkillsMarket.startRift(2.0))), "only one deeper than your best"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(fix[0], [0.5])
				J.fcall(ok[0], [L_GameSkillsMarket.startRift(1.0)])
				J.fcall(eq[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift"), 1.0])
				J.fcall(eq[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms"), L_GameSkillsMarket.RIFT_ROOMS])
				J.fcall(eq[0], [L_Scenes.musicScene(), "rift"])
				J.fcall(ok[0], [J.gt(J.g(J.fcall(L_Scenes.sceneOf, ["rift"]), "bpm"), 0.0)])
				var _f31 = func(e_1 = null):
					return (J.ge((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")), L_GameSkillsMarket.riftLvl(1.0)) if J.t(J.eq((e_1.get("rankI") if e_1 is Dictionary else J.g(e_1, "rankI")), 5.0)) else J.eq((e_1.get("rankI") if e_1 is Dictionary else J.g(e_1, "rankI")), 5.0))
				J.fcall(ok[0], [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f31), "foes at your level, deepest-gate strength"])
				var h1 = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "maxHp")
				J.fcall(ok[0], [J.mc_test(_RE12, J.fcall(renderAll[0], ["rift battle"]))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 9.0}
				else: J.sk(L_GameData.S, "rift", {"best": 9.0})
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(fix[0], [0.5])
				J.fcall(ok[0], [L_GameSkillsMarket.startRift(10.0)])
				J.fcall(near[0], [J.div(J.n(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "maxHp")), J.n(h1)), J.div((J.n(L_GameSkillsMarket.riftMul(10.0)) * J.n(J.g(L_GamePlayer.mobStats(5.0, L_GameSkillsMarket.riftLvl(10.0), 1.0, 1.0), "hp"))), J.n(J.g(L_GamePlayer.mobStats(5.0, L_GameSkillsMarket.riftLvl(1.0), 1.0, 1.0), "hp"))), 0.2, "depth hardens foes"])
			var _f32 = func():
				J.fcall(setLvl[0], [45.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(fix[0], [0.5])
				L_GameSkillsMarket.startRift(1.0)
				var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				if r is Dictionary: r["room"] = (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)
				else: J.sk(r, "room", (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0))
				if r is Dictionary: r["enemies"] = [J.fcall(foe[0], [{"hp": 0.0, "dead": true}])]
				else: J.sk(r, "enemies", [J.fcall(foe[0], [{"hp": 0.0, "dead": true}])])
				if r is Dictionary: r["loot"] = []
				else: J.sk(r, "loot", [])
				J.fcall(fix[0], [0.99])
				L_GameRuns.roomWon()
				J.fcall(ok[0], [(r.get("cleared") if r is Dictionary else J.g(r, "cleared"))])
				J.fcall(eq[0], [L_GameSkillsMarket.riftBest(), 1.0])
				var _f33 = func(u_1 = null):
					var _f34 = func(x = null):
						return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u_1)
					var it_1 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f34)
					return (J.eq(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "tier"), 4.0) if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)) else it_1)
				J.fcall(ok[0], [J.mc_some((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), _f33), "a legendary"])
				J.fcall(eq[0], [L_GamePlayer.T_("rifts"), 1.0])
				L_GameRuns.returnTown()
				J.fcall(eq[0], [J.g(J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0)), "rift"), 1.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
				else: J.sk(L_UiIcons.ui, "tab", "hist")
				J.fcall(ok[0], [J.mc_test(_RE13, J.fcall(renderAll[0], ["history"]))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "rift"
				else: J.sk(L_UiIcons.ui, "gsub", "rift")
				J.fcall(ok[0], [J.mc_test(_RE14, J.fcall(renderAll[0], ["rift card"]))])
				J.fcall(ok[0], [(not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 0.0))), "a rift clear is not a gate clear"])
				var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq[0], [J.g((g_2.get("rift") if g_2 is Dictionary else J.g(g_2, "rift")), "best"), 1.0])
			return J.fcall(J.get_global("steps"), [["opens at level 40 after the Throne falls; depths open one at a time and grow harder", _f30], ["clearing your deepest depth opens the next, records it and leaves an extra legendary", _f32]])
		J.fcall(test[0], ["The Rift: opens at level 40 after the Throne falls; depths open one at a time and grow harder (and 1 more)", _f29])
		var _f35 = func():
			J.fcall(setLvl[0], [40.0])
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var g0_2 = L_GameFaithStory.xb("goldp")
			var x0 = L_GameFaithStory.xb("xpp")
			var d0 = L_GameFaithStory.xb("drp")
			var h0 = L_GameFaithStory.xb("healp")
			var m0 = L_GamePlayer.pMana()
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "robber", 3.0)
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "scholar", 2.0)
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "calcify", 1.0)
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "sanguine", 1.0)
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "deathless", 2.0)
			J.fcall(eq[0], [(J.n(L_GameFaithStory.xb("goldp")) - J.n(g0_2)), 15.0])
			J.fcall(eq[0], [(J.n(L_GameFaithStory.xb("xpp")) - J.n(x0)), 8.0])
			J.fcall(eq[0], [(J.n(L_GameFaithStory.xb("drp")) - J.n(d0)), 2.0])
			J.fcall(eq[0], [(J.n(L_GameFaithStory.xb("healp")) - J.n(h0)), 8.0])
			J.fcall(ok[0], [J.gt(L_GamePlayer.pMana(), m0)])
			var c_6 = J.fcall(corpse[0], [{"rankI": 3.0}])
			var c0 = L_GameRuns.raiseCost(c_6)
			J.sk((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), "thrift", 3.0)
			J.fcall(ok[0], [J.lt(L_GameRuns.raiseCost(c_6), c0)])
			var _f36 = func(id = null):
				J.fcall(ok[0], [(J.gi(L_GameFaithStory.SKILL_MODS, id) if J.t(J.eq(J.g(J.gi(L_GameSkillsMarket.SKILL, id), "type"), "passive")) else J.eq(J.g(J.gi(L_GameSkillsMarket.SKILL, id), "type"), "passive")), id])
			J.mc_forEach(["robber", "scholar", "calcify", "sanguine", "thrift", "deathless"], _f36)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "skills"
			else: J.sk(L_UiIcons.ui, "tab", "skills")
			J.fcall(ok[0], [J.mc_test(_RE15, J.fcall(renderAll[0], ["skills"]))])
		J.fcall(test[0], ["Passives: six small passives feed gold, XP, damage taken, healing, mana and raise cost", _f35])
		var _f37 = func():
			J.fcall(setLvl[0], [30.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 1.0)
			var r1 = J.fcall(give[0], ["2-wa"])
			var r2 = J.fcall(give[0], ["2-aa"])
			var e1 = J.fcall(give[0], ["3-wa"])
			var l1 = J.fcall(give[0], ["4-wa"])
			var lk = J.fcall(give[0], ["4-aa"])
			if lk is Dictionary: lk["lk"] = true
			else: J.sk(lk, "lk", true)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
			else: J.sk(L_UiIcons.ui, "tab", "market")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "sell"
			else: J.sk(L_UiIcons.ui, "mk", "sell")
			var h_1 = J.fcall(renderAll[0], ["market sell"])
			var _t38 = J.mc_test(_RE16, h_1)
			var _t39 = (J.mc_test(_RE17, h_1) if (_t38 is Array or _t38 is Dictionary or (_t38 and _t38 == _t38)) else _t38)
			J.fcall(ok[0], [(J.mc_test(_RE18, h_1) if (_t39 is Array or _t39 is Dictionary or (_t39 and _t39 == _t39)) else _t39), "three buttons"])
			var g0_3 = J.g(L_GameData.S, "gold")
			J.mcall(L_UiInput.ACTIONS, "selltier", ["2"])
			J.fcall(eq[0], [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 5.0, "first press asks"])
			J.mcall(L_UiInput.ACTIONS, "selltier", ["2"])
			var _t40 = (not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), r1))
			J.fcall(ok[0], [((not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), r2)) if (_t40 is Array or _t40 is Dictionary or (_t40 and _t40 == _t40)) else _t40)])
			J.fcall(ok[0], [J.gt(J.g(L_GameData.S, "gold"), g0_3)])
			if J.t(L_GamePhasesTown.workOpen()):
				var d0_1 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
				J.mcall(L_UiInput.ACTIONS, "salvtier", ["4"])
				J.mcall(L_UiInput.ACTIONS, "salvtier", ["4"])
				J.fcall(ok[0], [(not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), l1))])
				J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), lk), "locked stays"])
				J.fcall(ok[0], [J.gt((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), d0_1)])
				pass
			J.fcall(ok[0], [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), e1)])
			J.fcall(eq[0], [L_GameGateRules.sellTier(1.0), null, "only Rare and up"])
			J.fcall(invariants[0], ["bulk"])
		J.fcall(test[0], ["Bag tools: sell or salvage every Rare, Epic or Legendary at once, each with its own button; locked pieces stay", _f37])
		var _f41 = func():
			var r_1 = J.fcall(wonRoomDoors[0], [])
			var k_1 = J.gi((r_1.get("doors") if r_1 is Dictionary else J.g(r_1, "doors")), 1.0)
			var _f42 = func():
				pass
			var ev = {"key": "2", "target": {"tagName": "BODY"}, "preventDefault": _f42, "ctrlKey": false, "metaKey": false, "altKey": false}
			var _f43 = func(f_2 = null):
				return J.fcall(f_2, [ev])
			J.mc_forEach(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), _f43)
			J.fcall(eq[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "roomKind"), k_1])
			J.fcall(ok[0], [J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 1.0)])
		J.fcall(test[0], ["Doors: number keys pick a door between rooms", _f41])
		var _f44 = func():
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 1.0, "The Rat King": 1.0}
			else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 1.0, "The Rat King": 1.0})
			var h_2 = J.fcall(cdx[0], ["minions"])
			var _t45 = J.mc_test(_RE19, h_2)
			var _t46 = (J.mc_test(_RE20, h_2) if (_t45 is Array or _t45 is Dictionary or (_t45 and _t45 == _t45)) else _t45)
			J.fcall(ok[0], [(J.mc_test(_RE21, h_2) if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)) else _t46)])
			var st = L_GamePlayer.mobStats(0.0, J.g((L_GameData.RK[0] if L_GameData.RK is Array and L_GameData.RK.size() > 0 else J.gi(L_GameData.RK, 0.0)), "lv"), 0.85, 1.1, false, false)
			J.fcall(ok[0], [J.mc_includes(h_2, ((("HP " + J.s((st.get("hp") if st is Dictionary else J.g(st, "hp")))) + " &middot; ATK ") + J.s((st.get("atk") if st is Dictionary else J.g(st, "atk"))))), "the numbers match the game"])
			var _t47 = J.mc_test(_RE22, J.fcall(cdx[0], ["traits"]))
			J.fcall(ok[0], [(J.mc_test(_RE23, J.fcall(cdx[0], ["traits"])) if (_t47 is Array or _t47 is Dictionary or (_t47 and _t47 == _t47)) else _t47)])
			J.fcall(ok[0], [J.mc_test(_RE2, J.fcall(cdx[0], ["raids"]))])
			J.fcall(ok[0], [J.mc_test(_RE24, J.fcall(cdx[0], ["rift"]))])
		J.fcall(test[0], ["Codex: minion stats for every body you have met; minion details show base stats and evolution buffs", _f44])
		var _f48 = func():
			J.fcall(setLvl[0], [10.0])
			J.fcall(mkMinion[0], [{}])
			J.fcall(mkMinion[0], [{}])
			J.fcall(arena[0], [[J.fcall(foe[0], [])]])
			var h_3 = J.fcall(renderAll[0], ["battle"])
			var _t49 = J.mc_match(h_3, J.re("unit ally mini", "g"))
			J.fcall(eq[0], [J.length_((_t49 if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else [])), 2.0])
			J.fcall(ok[0], [J.mc_test(_RE25, h_3)])
		J.fcall(test[0], ["Battle: minions get compact cards", _f48])
		var _f50 = func():
			J.fcall(eq[0], [L_UiView.trText("Lv 12 · ATK 40"), "Sv 12 · SAL 40"])
			J.fcall(eq[0], [L_UiView.trText("Rest until dawn"), "Şafağa kadar dinlen"])
			J.fcall(eq[0], [L_UiView.trText("+5 Strength"), "+5 Güç"])
			J.fcall(eq[0], [L_UiView.trText(" Room 2 of 4. "), " Oda 2 / 4. "])
			J.fcall(eq[0], [L_UiView.trText("Rare · Relic"), "Nadir · Emanet"])
			J.fcall(eq[0], [L_UiView.trText("Tunnel Rat"), "Tunnel Rat", "names stay"])
			J.fcall(eq[0], [L_UiView.trText("A sentence nobody wrote down"), "A sentence nobody wrote down"])
			for s in J.iter(["weapon", "armor", "relic"]):
				J.fcall(ok[0], [(not J.mc_test(_RE26, L_UiView.trText((("No " + J.s(s)) + " equipped.")))), (J.s(s) + " slot empty")])
				pass
			J.fcall(ok[0], [(not J.mc_test(_RE27, L_UiView.trText("Reach floor 11 to learn what waits here.")))])
			J.fcall(ok[0], [(not J.mc_test(_RE28, L_UiView.trText("Beyond floor 100 lies the Abyss, a climb with no top.")))])
			for D_ in J.iter(L_GameData.DUNGEONS):
				J.fcall(ok[0], [(not J.eq(L_UiView.trText((D_.get("blurb") if D_ is Dictionary else J.g(D_, "blurb"))), (D_.get("blurb") if D_ is Dictionary else J.g(D_, "blurb")))), (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + " blurb")])
				pass
			J.fcall(eq[0], [L_UiView.trText("Hidden"), "Gizli"])
			J.fcall(eq[0], [L_UiView.trText("Chosen"), "Seçildi"])
			for t in J.iter(L_GameData.TIERS):
				J.fcall(ok[0], [J.mc_test(_RE29, L_UiView.trText((("A hidden " + J.mc_toLowerCase(t)) + " title. Keep playing to discover it."))), ("hidden " + J.s(t))])
				pass
			J.fcall(eq[0], [L_UiView.trText("When worn: −3% Damage taken"), "Giyilince: −%3 Alınan hasar", "minus sign"])
			J.fcall(eq[0], [L_UiView.trText("3: −5% Damage taken"), "3: −%5 Alınan hasar"])
			J.fcall(eq[0], [L_UiView.trText("costs −8% Damage dealt, −15% Gold from kills"), "bedeli: −%8 Verilen hasar, −%15 öldürmeden altın"])
			J.fcall(eq[0], [L_UiView.trText("1 point to spend:"), "Harcanacak 1 puan:"])
			J.fcall(eq[0], [L_UiView.trText("3 points to spend:"), "Harcanacak 3 puan:"])
			J.fcall(eq[0], [L_UiView.trText("1 unspent point"), "1 harcanmamış puan"])
			J.fcall(eq[0], [L_UiView.trText("4 unspent points"), "4 harcanmamış puan"])
			J.fcall(ok[0], [(not J.eq(L_UiView.trText("Equip it from your bag. Gear returns to the bag if it is released or shattered."), "Equip it from your bag. Gear returns to the bag if it is released or shattered.")), "gear-bearer hint"])
			J.fcall(eq[0], [L_UiView.trText("Your devotion is complete."), "Bağlılığın tamamlandı."])
			J.fcall(eq[0], [L_UiView.trText(" (3/3 worn) · "), " (3/3 giyili) · "])
			J.fcall(eq[0], [L_UiView.trText("Ember Rite set (2/3 worn): "), "Ember Rite takımı (2/3 giyili): "])
			J.fcall(eq[0], [L_UiView.trText("devotion 3/3"), "bağlılık 3/3"])
			J.fcall(eq[0], [L_UiView.trText("Renounce · "), "Vazgeç · "])
			J.fcall(eq[0], [L_UiView.trText("Confirm: renounce for 120 gold"), "Onayla: 120 altına vazgeç"])
			for _it51 in J.iter(L_Tr.TR_DICT):
				var k_2 = (_it51[0] if _it51 is Array and _it51.size() > 0 else J.gi(_it51, 0.0))
				var v = (_it51[1] if _it51 is Array and _it51.size() > 1 else J.gi(_it51, 1.0))
				var _t52 = J.mc_match(k_2, J.re("#", "g"))
				var _t53 = J.mc_match(v, J.re("#", "g"))
				J.fcall(eq[0], [J.length_((_t52 if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else [])), J.length_((_t53 if (_t53 is Array or _t53 is Dictionary or (_t53 and _t53 == _t53)) else [])), ("numbers in " + J.s(k_2))])
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_4 = J.fcall(renderAll[0], ["settings"])
			var _t54 = J.mc_test(_RE30, h_4)
			J.fcall(ok[0], [(J.mc_test(_RE31, h_4) if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else _t54)])
			J.mcall(L_UiInput.ACTIONS, "view", ["lang|tr"])
			J.fcall(eq[0], [(L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr"])
			J.mcall(L_UiInput.ACTIONS, "view", ["lang|xx"])
			J.fcall(eq[0], [(L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr"])
			J.mcall(L_UiInput.ACTIONS, "view", ["lang|en"])
			J.fcall(eq[0], [(L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "en"])
		J.fcall(test[0], ["Language: Turkish lays over the English text, numbers and names kept; unknown text stays English", _f50])
		var _f55 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var _t56 = (not J.mc_test(_RE32, J.fcall(renderAll[0], ["fresh"])))
			J.fcall(ok[0], [(J.mc_test(_RE33, J.fcall(renderAll[0], ["fresh"])) if (_t56 is Array or _t56 is Dictionary or (_t56 and _t56 == _t56)) else _t56), "a new game: only the gates and the Valley map"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(setLvl[0], [30.0])
			var h_5 = J.fcall(renderAll[0], ["rift teaser"])
			var _t57 = J.mc_test(_RE34, h_5)
			J.fcall(ok[0], [(J.mc_test(_RE35, h_5) if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else _t57)])
			J.fcall(ok[0], [(not J.mc_test(_RE0, h_5))])
			J.mcall(L_UiInput.ACTIONS, "gsub", ["rift"])
			h_5 = J.fcall(renderAll[0], ["rift tab"])
			var _t58 = J.mc_test(_RE11, h_5)
			J.fcall(ok[0], [((not J.mc_test(_RE36, h_5)) if (_t58 is Array or _t58 is Dictionary or (_t58 and _t58 == _t58)) else _t58), "only the Rift"])
			J.mcall(L_UiInput.ACTIONS, "gsub", ["nonsense"])
			J.fcall(eq[0], [(L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")), "open"])
			J.fcall(ok[0], [J.mc_test(_RE36, J.fcall(renderAll[0], ["back to gates"]))])
		J.fcall(test[0], ["Gates tab: the War table and the Rift are sub-tabs, shown once they exist", _f55])
		var _f59 = func():
			J.fcall(eq[0], [J.mc_join(J.mc_sort(J.call_static("Object", "keys", [L_Scenes.BACKDROPS]))), J.mc_join(J.mc_sort(["g0", "g1", "g2", "g3", "g4", "g5", "g6", "rift", "tower", "town"]))])
			for k_3 in J.keys(L_Scenes.BACKDROPS):
				var h_6 = J.mcall(L_Scenes.BACKDROPS, J.key(k_3), [])
				J.fcall(ok[0], [((not J.mc_test(_RE37, h_6)) if J.t(((float(h_6.size()) if h_6 is Array else J.length_(h_6)) > 500.0)) else ((float(h_6.size()) if h_6 is Array else J.length_(h_6)) > 500.0)), (J.s(k_3) + " draws cleanly")])
				J.fcall(eq[0], [J.mcall(L_Scenes.BACKDROPS, J.key(k_3), []), h_6, (J.s(k_3) + " is the same every time")])
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(eq[0], [L_Scenes.sceneKey(), "town"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
			else: J.sk(L_UiIcons.ui, "tab", "tower")
			J.fcall(eq[0], [L_Scenes.sceneKey(), "tower"])
			var _t60 = J.mc_test(_RE38, L_Scenes.scAtmos("tower"))
			J.fcall(ok[0], [((not J.mc_test(_RE37, L_Scenes.scAtmos("b:The Rat King"))) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60), "shared atmosphere"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(3.0)
			J.fcall(eq[0], [L_Scenes.sceneKey(), "g3"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = true
			else: J.sk(L_Scenes.VIEW, "nobg", true)
			J.fcall(eq[0], [L_Scenes.sceneKey(), ""])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = false
			else: J.sk(L_Scenes.VIEW, "nobg", false)
			J.fcall(setLvl[0], [45.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameSkillsMarket.startRift(1.0)
			J.fcall(eq[0], [L_Scenes.sceneKey(), "rift"])
		J.fcall(test[0], ["Backdrops: a painted scene for the town, every gate, the Rift and the Tower; none with backgrounds off", _f59])
		var _f61 = func():
			var calm = (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))
			var _xs62 = J.exc_save()
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = false
			else: J.sk(L_Scenes.VIEW, "calm", false)
			pass
			if J.exc == null:
				for k_4 in J.keys(L_Scenes.BACKDROPS):
					var h_7 = J.mcall(L_Scenes.BACKDROPS, J.key(k_4), [])
					J.fcall(ok[0], [((float(h_7.size()) if h_7 is Array else J.length_(h_7)) < 90000.0), (((J.s(k_4) + " markup stays small (") + J.s((float(h_7.size()) if h_7 is Array else J.length_(h_7)))) + ")")])
					var _t63 = J.mc_match(h_7, J.re("<g[ >]", "g"))
					var _t64 = J.mc_match(h_7, J.re("<\\/g>", "g"))
					J.fcall(eq[0], [J.length_((_t63 if (_t63 is Array or _t63 is Dictionary or (_t63 and _t63 == _t63)) else [])), J.length_((_t64 if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else [])), (J.s(k_4) + " groups are closed")])
					J.fcall(ok[0], [(not J.mc_test(_RE39, h_7)), (J.s(k_4) + " is only shapes")])
					var _t65 = J.mc_match(h_7, J.re(" id=\"[^\"]+\"", "g"))
					var ids_1 = J.mc_concat((_t65 if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else []), [" id=\"scB\"", " id=\"scB2\"", " id=\"scV\"", " id=\"atR\"", " id=\"atG\""])
					J.fcall(eq[0], [J.g(J.new_obj("Set", [ids_1]), "size"), (float(ids_1.size()) if ids_1 is Array else J.length_(ids_1)), (J.s(k_4) + " ids are unique in the page")])
					var _t66 = J.mc_match(h_7, J.re("class=\"sc-", "g"))
					var anim = J.length_((_t66 if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else []))
					J.fcall(ok[0], [(J.le(anim, 60.0) if J.t(J.gt(anim, 0.0)) else J.gt(anim, 0.0)), (((J.s(k_4) + " moves in a few groups (") + J.s(anim)) + ")")])
					J.fcall(ok[0], [J.mc_test(_RE40, h_7), (J.s(k_4) + " has a drifting depth layer")])
					if (not (k_4 is String and k_4 == "rift")):
						J.fcall(ok[0], [J.mc_test(_RE41, h_7), (J.s(k_4) + " has something hanging that stirs")])
						pass
					J.fcall(ok[0], [J.mc_test(_RE42, h_7), (J.s(k_4) + " has motes or embers")])
					pass
				pass
				if J.exc == null:
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = true
					else: J.sk(L_Scenes.VIEW, "calm", true)
					pass
					if J.exc == null:
						for k_5 in J.keys(L_Scenes.BACKDROPS):
							var h_8 = J.mcall(L_Scenes.BACKDROPS, J.key(k_5), [])
							var _t67 = (not J.mc_test(_RE43, h_8))
							J.fcall(ok[0], [(((float(h_8.size()) if h_8 is Array else J.length_(h_8)) > 500.0) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67), (J.s(k_5) + " is still and drawn with motion reduced")])
							J.fcall(eq[0], [J.mcall(L_Scenes.BACKDROPS, J.key(k_5), []), h_8])
							pass
						pass
						if J.exc == null:
							J.fcall(ok[0], [(not J.mc_test(_RE44, L_Scenes.scCalm(L_Scenes.scAtmos("town")))), "the shared atmosphere stands still too"])
							pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = calm
			else: J.sk(L_Scenes.VIEW, "calm", calm)
			J.exc_restore(_xs62)
		J.fcall(test[0], ["Backdrops: layered depth stays modest and well formed; reduced motion draws them still", _f61])
		var _f68 = func():
			var _f69 = func(D__1 = null):
				return J.gi((D__1.get("boss") if D__1 is Dictionary else J.g(D__1, "boss")), 0.0)
			var _f70 = func(B = null):
				return (B.get("name") if B is Dictionary else J.g(B, "name"))
			var all = J.mc_concat(J.mc_map(L_GameData.DUNGEONS, _f69), L_GameData.TW_BOSS, J.mc_map(L_GameData.SECRET, _f70))
			J.fcall(eq[0], [(float(all.size()) if all is Array else J.length_(all)), 23.0])
			var _f71 = func(n = null):
				J.fcall(ok[0], [J.gi(L_Scenes.ARENAS, n), (J.s(n) + " has an arena")])
				var h_9 = J.mcall(L_Scenes.ARENAS, J.key(n), [L_Scenes.scRand(5.0)])
				J.fcall(ok[0], [((not J.mc_test(_RE37, h_9)) if J.t(((float(h_9.size()) if h_9 is Array else J.length_(h_9)) > 800.0)) else ((float(h_9.size()) if h_9 is Array else J.length_(h_9)) > 800.0)), (J.s(n) + " draws cleanly")])
			J.mc_forEach(all, _f71)
			var b_1 = J.fcall(bossFight[0], [2.0])
			J.fcall(eq[0], [L_Scenes.sceneKey(), ("b:" + J.s((b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base")))), "the boss arena"])
			if b_1 is Dictionary: b_1["hp"] = 0.0
			else: J.sk(b_1, "hp", 0.0)
			J.fcall(eq[0], [L_Scenes.sceneKey(), "g2", "the gate returns when it falls"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = true
			else: J.sk(L_Scenes.VIEW, "nobg", true)
			if b_1 is Dictionary: b_1["hp"] = 10.0
			else: J.sk(b_1, "hp", 10.0)
			J.fcall(eq[0], [L_Scenes.sceneKey(), "", " off in Settings"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = false
			else: J.sk(L_Scenes.VIEW, "nobg", false)
		J.fcall(test[0], ["Boss arenas: every gate boss, Tower warden and secret master has its own, shown while it lives", _f68])
		var _f72 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_10 = J.fcall(renderAll[0], ["settings"])
			var _t73 = J.mc_test(_RE45, h_10)
			J.fcall(ok[0], [(J.mc_test(_RE46, h_10) if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73)])
			J.mcall(L_UiInput.ACTIONS, "view", ["fx|light"])
			J.fcall(eq[0], [(L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "light"])
			J.fcall(ok[0], [L_Scenes.fxLight()])
			J.fcall(ok[0], [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["lite"])])
			J.mcall(L_UiInput.ACTIONS, "view", ["fx|full"])
			J.fcall(ok[0], [(not J.t(L_Scenes.fxLight()))])
			J.fcall(ok[0], [(not J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["lite"])))])
			J.mcall(L_UiInput.ACTIONS, "view", ["fx|bogus"])
			J.fcall(eq[0], [(L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "full"])
			J.mcall(L_UiInput.ACTIONS, "view", ["fx|auto"])
		J.fcall(test[0], ["Effects: Auto, Full or Light; Light swaps in the cheap icon shading and still backgrounds", _f72])
		var _f74 = func():
			J.fcall(setLvl[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			var c_7 = J.fcall(cmdr[0], [{"lvl": 12.0, "rankI": 1.0}])
			J.fcall(mkMinion[0], [{"lvl": 12.0}])
			J.fcall(mkMinion[0], [{"lvl": 12.0}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			var sq = L_GameSkillsMarket.bestSquad()
			J.fcall(eq[0], [(sq[0] if sq is Array and sq.size() > 0 else J.gi(sq, 0.0)), c_7])
			J.fcall(ok[0], [J.mc_test(J.new_obj("RegExp", [(("Raid odds " + J.s(J.m_round((J.n(L_GameSkillsMarket.raidOdds(sq, 1.0)) * 100.0)))) + "%")]), J.fcall(renderAll[0], ["gate cards"]))])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
			J.fcall(setLvl[0], [45.0])
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 3.0}
			else: J.sk(L_GameData.S, "rift", {"best": 3.0})
			J.fcall(ok[0], [J.mc_test(_RE47, J.fcall(renderAll[0], ["rift tab"]))])
			var r_2 = J.fcall(raiseScene[0], [[J.fcall(corpse[0], [{}]), J.fcall(corpse[0], [{}])], 20.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 200.0)
			var _f75 = func():
				pass
			var ev_1 = {"key": " ", "target": {"tagName": "BODY"}, "preventDefault": _f75, "ctrlKey": false, "metaKey": false, "altKey": false}
			var _f76 = func(f_3 = null):
				return J.fcall(f_3, [ev_1])
			J.mc_forEach(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), _f76)
			var _f77 = func(x_1 = null):
				return (x_1.get("tried") if x_1 is Dictionary else J.g(x_1, "tried"))
			J.fcall(ok[0], [J.mc_every((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses")), _f77), "Space tried every body"])
			J.fcall(eq[0], [L_UiView.trText("The Rat King: \"My court! To me, all of you, to me!\""), "The Rat King: \"Sarayım! Bana, hepiniz, bana!\""])
			var _f78 = func(l = null):
				return (not J.eq(L_UiView.trText(l), l))
			J.fcall(ok[0], [J.mc_every(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_concat(J.mc_flat(J.call_static("Object", "values", [L_GameFaithStory.BOSS_LINES])), J.call_static("Object", "values", [L_GamePhasesTown.PHASE_LINES]))]))]), _f78), "every boss line has Turkish"])
		J.fcall(test[0], ["Small touches: raid odds on gate cards, Rift records, Space raises the best, boss lines in Turkish", _f74])
		var _f79 = func():
			J.fcall(eq[0], [J.g((L_GameGateRules.HEAT[3] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 3 else J.gi(L_GameGateRules.HEAT, 3.0)), "foe"), 3.6])
			J.fcall(eq[0], [J.g((L_GameGateRules.HEAT[3] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 3 else J.gi(L_GameGateRules.HEAT, 3.0)), "gold"), 3.0])
			J.fcall(eq[0], [J.g((L_GameGateRules.HEAT[3] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 3 else J.gi(L_GameGateRules.HEAT, 3.0)), "xp"), 2.3])
			J.fcall(setLvl[0], [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "drought"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "drought"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(near[0], [L_GameGateRules.foeHeat(), L_GameGateRules.CURSE_FOE, 1.0e-9])
			J.fcall(eq[0], [L_GameGateRules.heatK("gold"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"0": 2.0})
			L_GameGateRules.setHeat(0.0, 3.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(near[0], [L_GameGateRules.foeHeat(), (3.6 * J.n(L_GameGateRules.DAMNED_FOE)), 1.0e-9])
			J.fcall(near[0], [L_GameGateRules.heatK("xp"), (2.3 * J.n(L_GameGateRules.DAMNED)), 1.0e-9])
			J.fcall(eq[0], [L_GameData.UQ_MOB, 0.01])
			J.fcall(eq[0], [J.gt(L_GameRuns.raiseCost(J.fcall(corpse[0], [{}])), 0.0), true])
			J.fcall(eq[0], [J.mc_join(L_GamePhasesTown.DUST_TIER), "1,1,2,4,7"])
		J.fcall(test[0], ["Tuning: cursed foes x1.15 on Normal, x1.5 with a difficulty; Nightmare foes x3.6; rewards untouched", _f79])
		var _f80 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_11 = J.fcall(renderAll[0], ["tabs"])
			var _t81 = J.mc_test(_RE48, h_11)
			J.fcall(ok[0], [(J.mc_test(_RE49, h_11) if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else _t81), "tab keys and ? button"])
			J.fcall(ok[0], [J.mc_test(_RE50, h_11), "the tab hint stays out of the name"])
			J.fcall(ok[0], [J.mc_test(_RE51, h_11), "R40: Shift+digits on the pages"])
			J.mc_keys(L_UiInput.ACTIONS)
			h_11 = J.fcall(renderAll[0], ["keys"])
			var _t82 = J.mc_test(_RE52, h_11)
			var _t83 = (J.mc_test(_RE53, h_11) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82)
			J.fcall(ok[0], [(J.mc_test(_RE54, h_11) if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else _t83), "sheet lists the keys"])
			J.mc_keys(L_UiInput.ACTIONS)
			J.fcall(ok[0], [(not J.mc_test(_RE52, J.fcall(renderAll[0], ["closed"])))])
			J.fcall(eq[0], [L_GameSkillsMarket.raidDayLine([]), ""])
			J.fcall(eq[0], [L_GameSkillsMarket.raidDayLine([{"won": true, "lost": 0.0}, {"won": false, "lost": 2.0}]), " Raids: 1 won, 1 thrown back, 2 fallen."])
			J.fcall(ok[0], [J.call_static("Array", "isArray", [L_GameExp.resolveRaids()]), "resolveRaids returns results"])
		J.fcall(test[0], ["Keys: town tabs carry number keys, ? opens the shortcut sheet, and the new-day line sums up raids", _f80])
		var _f84 = func():
			var _f85 = func(a_3 = null):
				return J.fcall(ok[0], [J.mc_includes(L_UiInput.CONFIRM_ACTS, a_3), a_3])
			J.mc_forEach(["selltier", "salvtier", "junk", "sjunk", "fuse", "discard"], _f85)
			var _f86 = func(_p0 = null):
				var _k_6 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var f_4 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return J.mc_test(_RE55, J.s(f_4))
			var _f87 = func(_p0 = null):
				var k_7 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				return k_7
			var src = J.mc_map(J.mc_filter(J.call_static("Object", "entries", [L_UiInput.ACTIONS]), _f86), _f87)
			var _f88 = func(k_8 = null):
				return J.fcall(ok[0], [J.mc_includes(L_UiInput.CONFIRM_ACTS, k_8), (J.s(k_8) + " sets a confirm but a click would clear it")])
			J.mc_forEach(src, _f88)
		J.fcall(test[0], ["Bulk: every two-press action keeps its pending confirm on the second click", _f84])
		var _f89 = func():
			J.fcall(eq[0], [L_GameData.farmK(5.0, J.add((L_GameData.SAFE[5] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 5 else J.gi(L_GameData.SAFE, 5.0)), (L_GameData.DIFF.get("farmFrom") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "farmFrom")))), 1.0])
			J.fcall(eq[0], [L_GameData.farmK(5.0, (L_GameData.SAFE[5] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 5 else J.gi(L_GameData.SAFE, 5.0))), 1.0])
			J.fcall(near[0], [L_GameData.farmK(5.0, J.add((L_GameData.SAFE[5] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 5 else J.gi(L_GameData.SAFE, 5.0)), 14.0)), 0.75, 1.0e-9])
			J.fcall(eq[0], [L_GameData.farmK(5.0, J.add((L_GameData.SAFE[5] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 5 else J.gi(L_GameData.SAFE, 5.0)), 20.0)), 0.5])
			J.fcall(eq[0], [L_GameData.farmK(2.0, J.add((L_GameData.SAFE[2] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 2 else J.gi(L_GameData.SAFE, 2.0)), 40.0)), (L_GameData.DIFF.get("farmMin") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "farmMin"))])
			J.fcall(ok[0], [J.lt(L_GameData.farmK(3.0, J.add((L_GameData.SAFE[3] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 3 else J.gi(L_GameData.SAFE, 3.0)), 12.0)), L_GameData.farmK(3.0, J.add((L_GameData.SAFE[3] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 3 else J.gi(L_GameData.SAFE, 3.0)), 11.0))), "smooth, one level at a time"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			J.fcall(setLvl[0], [J.add((L_GameData.SAFE[1] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 1 else J.gi(L_GameData.SAFE, 1.0)), 20.0)])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(1.0)
			J.fcall(eq[0], [L_GameGateRules.runFarm(), 1.0, "first clear pays in full"])
			J.fcall(eq[0], [L_GameRuns.gateCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), J.g((L_GameData.RK[1] if L_GameData.RK is Array and L_GameData.RK.size() > 1 else J.gi(L_GameData.RK, 1.0)), "clear"), "first clear bonus in full"])
			J.fcall(near[0], [L_GameGateRules.runFarm(), 0.5, 1.0e-9])
			J.fcall(eq[0], [L_GameGateRules.heatK("xp"), 0.5])
			J.fcall(eq[0], [L_GameGateRules.heatK("gold"), 0.5])
			J.fcall(eq[0], [L_GameGateRules.heatK("drop"), 1.0, "drops never shrink"])
			J.fcall(eq[0], [L_GameRuns.gateCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), J.m_round((J.n(J.g((L_GameData.RK[1] if L_GameData.RK is Array and L_GameData.RK.size() > 1 else J.gi(L_GameData.RK, 1.0)), "clear")) * 0.5)), "a later clear bonus is halved"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 1.0)
			J.fcall(eq[0], [L_GameGateRules.runFarm(), 1.0, "Hard"])
			J.fcall(eq[0], [L_GameGateRules.heatK("xp"), J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "xp")])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", J.gi(J.call_static("Object", "keys", [L_GameGateRules.MODS]), 0.0))
			J.fcall(eq[0], [L_GameGateRules.runFarm(), 1.0, "cursed"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", null)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift", 1.0)
			J.fcall(eq[0], [L_GameGateRules.runFarm(), 1.0, "the Rift"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(eq[0], [L_GameGateRules.runFarm(), 1.0, "no run"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			if L_GameData.S is Dictionary: L_GameData.S["heat"] = {}
			else: J.sk(L_GameData.S, "heat", {})
			var h_12 = J.fcall(renderAll[0], ["farm line"])
			J.fcall(ok[0], [J.mc_test(_RE56, h_12), "card line"])
			L_GameGateRules.setHeat(1.0, 1.0)
			h_12 = J.fcall(renderAll[0], ["hard"])
			J.fcall(ok[0], [(not J.mc_test(_RE57, h_12)), "no line on Hard"])
			L_GameGateRules.setHeat(1.0, 0.0)
			J.fcall(setLvl[0], [J.add((L_GameData.SAFE[1] if L_GameData.SAFE is Array and L_GameData.SAFE.size() > 1 else J.gi(L_GameData.SAFE, 1.0)), 3.0)])
			J.fcall(ok[0], [(not J.mc_test(_RE57, J.fcall(renderAll[0], ["fair"]))), "no line near the safe level"])
		J.fcall(test[0], ["Farming: a gate far below you pays less on Normal, ramping from 8 to 20 levels past its safe level down to half", _f89])
		var _f90 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			if L_GameData.S is Dictionary: L_GameData.S["waiting"] = []
			else: J.sk(L_GameData.S, "waiting", [])
			if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = []
			else: J.sk(L_GameData.S, "raidOrders", [])
			J.fcall(ok[0], [(not J.mc_test(_RE58, J.fcall(renderAll[0], ["no army"]))), "nothing with no army"])
			J.fcall(setLvl[0], [20.0])
			var a_4 = J.fcall(mkMinion[0], [{"lvl": 5.0}])
			var b_2 = J.fcall(mkMinion[0], [{"lvl": 5.0}])
			var c_8 = J.fcall(mkMinion[0], [{"lvl": 5.0}])
			if b_2 is Dictionary: b_2["hp"] = J.m_ceil(J.div(J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))), 2.0))
			else: J.sk(b_2, "hp", J.m_ceil(J.div(J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))), 2.0)))
			if c_8 is Dictionary: c_8["hp"] = 0.0
			else: J.sk(c_8, "hp", 0.0)
			var _f91 = func(x_2 = null, m_6 = null):
				return J.add(x_2, J.m_max_v([0.0, (m_6.get("hp") if m_6 is Dictionary else J.g(m_6, "hp"))]))
			var hp = J.mc_reduce((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f91, 0.0)
			var _f92 = func(x_3 = null, m_7 = null):
				return J.add(x_3, (m_7.get("maxHp") if m_7 is Dictionary else J.g(m_7, "maxHp")))
			var mx = J.mc_reduce((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f92, 0.0)
			var h_13 = J.fcall(renderAll[0], ["strip"])
			var _t93 = J.mc_match(h_13, _RE59)
			var g_3 = J.gi((_t93 if (_t93 is Array or _t93 is Dictionary or (_t93 and _t93 == _t93)) else [""]), 0.0)
			J.fcall(ok[0], [((J.mc_indexOf(h_13, "gate-army") < J.mc_indexOf(h_13, "class=\"gates\"")) if (g_3 is Array or g_3 is Dictionary or (g_3 and g_3 == g_3)) else g_3), "above the gate list"])
			J.fcall(ok[0], [J.mc_includes(g_3, ((((">" + J.s(L_GameSkillsMarket.armyUsed())) + "/") + J.s(L_GamePlayer.slots())) + "<")), "army count and slots"])
			var _t94 = J.mc_includes(g_3, (J.s(J.m_round((J.div(J.n(hp), J.n(mx)) * 100.0))) + "%"))
			J.fcall(ok[0], [(J.mc_includes(g_3, ((J.s(hp) + "/") + J.s(mx))) if (_t94 is Array or _t94 is Dictionary or (_t94 and _t94 == _t94)) else _t94), "health now and max"])
			var _t95 = J.mc_test(_RE60, g_3)
			J.fcall(ok[0], [(J.mc_test(_RE61, g_3) if (_t95 is Array or _t95 is Dictionary or (_t95 and _t95 == _t95)) else _t95), "one down, one wounded"])
			J.fcall(ok[0], [J.mc_test(_RE62, g_3), "links to the Army tab"])
			J.fcall(ok[0], [(not J.mc_test(_RE63, g_3))])
			if a_4 is Dictionary: a_4["hp"] = (a_4.get("maxHp") if a_4 is Dictionary else J.g(a_4, "maxHp"))
			else: J.sk(a_4, "hp", (a_4.get("maxHp") if a_4 is Dictionary else J.g(a_4, "maxHp")))
			if b_2 is Dictionary: b_2["hp"] = (b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))
			else: J.sk(b_2, "hp", (b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp")))
			if c_8 is Dictionary: c_8["hp"] = (c_8.get("maxHp") if c_8 is Dictionary else J.g(c_8, "maxHp"))
			else: J.sk(c_8, "hp", (c_8.get("maxHp") if c_8 is Dictionary else J.g(c_8, "maxHp")))
			J.fcall(ok[0], [J.mc_test(_RE64, J.fcall(renderAll[0], ["whole"]))])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [{}, J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), {"0": 1.0}]))
			var k_9 = J.fcall(cmdr[0], [])
			J.fcall(ok[0], [L_GameSkillsMarket.sendRaid((k_9.get("uid") if k_9 is Dictionary else J.g(k_9, "uid")), 0.0, [(a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid"))]), "raid ordered"])
			var _t96 = J.mc_test(_RE65, J.fcall(renderAll[0], ["raid"]))
			J.fcall(ok[0], [(J.mc_includes(J.fcall(renderAll[0], ["raid"]), J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name")) if (_t96 is Array or _t96 is Dictionary or (_t96 and _t96 == _t96)) else _t96)])
			var _o97 = L_GameData.S
			var _t98 = J.n((_o97.get("uid") if _o97 is Dictionary else J.g(_o97, "uid")))
			if _o97 is Dictionary: _o97["uid"] = _t98 + 1.0
			else: J.sk(_o97, "uid", _t98 + 1.0)
			var _o99 = L_GameData.S
			var _t100 = J.n((_o99.get("uid") if _o99 is Dictionary else J.g(_o99, "uid")))
			if _o99 is Dictionary: _o99["uid"] = _t100 + 1.0
			else: J.sk(_o99, "uid", _t100 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["waiting"] = [J.call_static("Object", "assign", [{}, a_4, {"uid": (_t98 + 1.0)}]), J.call_static("Object", "assign", [{}, b_2, {"uid": (_t100 + 1.0)}])]
			else: J.sk(L_GameData.S, "waiting", [J.call_static("Object", "assign", [{}, a_4, {"uid": (_t98 + 1.0)}]), J.call_static("Object", "assign", [{}, b_2, {"uid": (_t100 + 1.0)}])])
			J.fcall(ok[0], [J.mc_test(_RE66, J.fcall(renderAll[0], ["waiting"]))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
			else: J.sk(L_UiIcons.ui, "gsub", "war")
			J.fcall(ok[0], [(not J.mc_test(_RE58, J.fcall(renderAll[0], ["war table"]))), "only on the gates list"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(eq[0], [L_UiView.trText("2 raiders waiting at the gate"), "Kapıda bekleyen 2 akıncı"])
			J.fcall(eq[0], [L_UiView.trText("1 down"), "1 düştü"])
			J.fcall(eq[0], [L_UiView.trText("Army page"), "Ordu sayfası"])
			J.fcall(ok[0], [J.mc_test(_RE67, L_UiView.trText(("Raid tonight: Mn1 to the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name"))))), "Turkish"])
			if L_GameData.S is Dictionary: L_GameData.S["waiting"] = []
			else: J.sk(L_GameData.S, "waiting", [])
			if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = []
			else: J.sk(L_GameData.S, "raidOrders", [])
		J.fcall(test[0], ["Gates tab: a one-line army strip with health, the fallen and hurt, tonight's raid and raiders at the gate", _f90])
	J.fcall(_f1, [])
	var _f101 = func():
		var _d102 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d102.get("test") if _d102 is Dictionary else J.g(_d102, "test"))
		var ok_1 = (_d102.get("ok") if _d102 is Dictionary else J.g(_d102, "ok"))
		var eq_1 = (_d102.get("eq") if _d102 is Dictionary else J.g(_d102, "eq"))
		var near_1 = (_d102.get("near") if _d102 is Dictionary else J.g(_d102, "near"))
		var fresh = (_d102.get("fresh") if _d102 is Dictionary else J.g(_d102, "fresh"))
		var _setLvl_1 = (_d102.get("setLvl") if _d102 is Dictionary else J.g(_d102, "setLvl"))
		var fix_1 = (_d102.get("fix") if _d102 is Dictionary else J.g(_d102, "fix"))
		var seq_1 = (_d102.get("seq") if _d102 is Dictionary else J.g(_d102, "seq"))
		var mkMinion_1 = (_d102.get("mkMinion") if _d102 is Dictionary else J.g(_d102, "mkMinion"))
		var renderAll_1 = (_d102.get("renderAll") if _d102 is Dictionary else J.g(_d102, "renderAll"))
		var invariants_1 = (_d102.get("invariants") if _d102 is Dictionary else J.g(_d102, "invariants"))
		var _f103 = func(o_2 = null):
			return J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"elite": true, "traits": ["commander"], "lvl": 20.0, "rankI": 2.0, "role": "vanguard"}, o_2])])
		var cmdr_1 = _f103
		var _f104 = func(lv = null):
			J.fcall(fresh, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			return L_GameData.S
		var war = _f104
		var _f105 = func():
			var c_9 = J.fcall(cmdr_1, [])
			var s_1 = J.fcall(mkMinion_1, [{"lvl": 20.0, "role": "striker"}])
			var m_8 = J.fcall(mkMinion_1, [{"lvl": 20.0, "role": "mender"}])
			return [c_9, s_1, m_8]
		var squad = _f105
		var _f106 = func(units = null, t_1 = null, nights = null, o_3 = null):
			return J.call_static("Object", "assign", [{"cu": J.g((units[0] if units is Array and units.size() > 0 else J.gi(units, 0.0)), "uid"), "units": units, "t": t_1, "nights": (nights if (nights is Array or nights is Dictionary or (nights and nights == nights)) else 1.0), "night": 0.0, "odds": 0.6}, (o_3 if (o_3 is Array or o_3 is Dictionary or (o_3 and o_3 == o_3)) else {})])
		var out = _f106
		var _f107 = func():
			J.fcall(war, [30.0])
			var T_ = L_GameExp.expTargets()
			var _f108 = func(t_2 = null):
				return J.eq((t_2.get("k") if t_2 is Dictionary else J.g(t_2, "k")), "gate")
			J.fcall(eq_1, [J.length_(J.mc_filter(T_, _f108)), J.length_(L_GameSkillsMarket.raidGates())])
			var _f109 = func(t_3 = null):
				return J.eq((t_3.get("k") if t_3 is Dictionary else J.g(t_3, "k")), "scav")
			J.fcall(ok_1, [J.mc_some(T_, _f109)])
			var _f110 = func(t_4 = null):
				return J.eq((t_4.get("k") if t_4 is Dictionary else J.g(t_4, "k")), "band")
			J.fcall(ok_1, [(not J.mc_some(T_, _f110)), ("no band before floor " + J.s(L_GameExp.EXP_BAND_AT))])
			var _f111 = func(t_5 = null):
				return J.eq((t_5.get("k") if t_5 is Dictionary else J.g(t_5, "k")), "hunt")
			J.fcall(ok_1, [(not J.mc_some(T_, _f111)), "no mastery, no hunt"])
			if L_GameData.S is Dictionary: L_GameData.S["tower"] = ((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {})
			else: J.sk(L_GameData.S, "tower", ((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {}))
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 45.0)
			var _f112 = func(t_6 = null):
				return J.eq((t_6.get("k") if t_6 is Dictionary else J.g(t_6, "k")), "band")
			var b_3 = J.mc_find(L_GameExp.expTargets(), _f112)
			J.fcall(ok_1, [b_3])
			J.fcall(eq_1, [(b_3.get("f") if b_3 is Dictionary else J.g(b_3, "f")), 30.0, "the band below your best"])
			J.fcall(eq_1, [J.mc_join(L_GameExp.expNights("band")), "2"])
			var kind = J.gi(J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs"), 0.0), 0.0)
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), kind, 100000.0)
			var _f113 = func(t_7 = null):
				return (J.eq((t_7.get("kind") if t_7 is Dictionary else J.g(t_7, "kind")), kind) if J.t(J.eq((t_7.get("k") if t_7 is Dictionary else J.g(t_7, "k")), "hunt")) else J.eq((t_7.get("k") if t_7 is Dictionary else J.g(t_7, "k")), "hunt"))
			J.fcall(ok_1, [J.mc_some(L_GameExp.expTargets(), _f113), "a hunt once mastered"])
			J.fcall(ok_1, [L_GameExp.tValid({"k": "gate", "di": 0.0})])
			J.fcall(ok_1, [(not J.t(L_GameExp.tValid({"k": "gate", "di": 5.0}))), "an uncleared gate"])
			J.fcall(ok_1, [(not J.t(L_GameExp.tValid({"k": "band", "di": 5.0, "f": 90.0}))), "a band you have not reached"])
			J.fcall(ok_1, [(not J.t(L_GameExp.tValid({"k": "nope", "di": 0.0})))])
			J.fcall(eq_1, [L_GameExp.tName({"k": "gate", "di": 0.0}), ("the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name")))])
			J.fcall(ok_1, [J.mc_test(_RE68, L_GameExp.tName({"k": "hunt", "di": 0.0, "kind": kind}))])
		J.fcall(test_1, ["Expeditions: the War table offers gates, today's cursed gate, a Tower band, hunts for mastered kinds and a scavenge", _f107])
		var _f114 = func():
			J.fcall(war, [30.0])
			var _d115 = J.fcall(squad, [])
			var c_10 = (_d115[0] if _d115 is Array and _d115.size() > 0 else J.gi(_d115, 0.0))
			var s_2 = (_d115[1] if _d115 is Array and _d115.size() > 1 else J.gi(_d115, 1.0))
			var m_9 = (_d115[2] if _d115 is Array and _d115.size() > 2 else J.gi(_d115, 2.0))
			var t_8 = {"k": "gate", "di": 1.0}
			var b_4 = J.m_cbrt(0.6)
			var o_4 = {"odds": 0.6}
			var p = L_GameExp.expOdds([c_10, s_2, m_9], t_8, o_4)
			J.fcall(near_1, [(p.get("approach") if p is Dictionary else J.g(p, "approach")), b_4, 1.0e-9])
			J.fcall(near_1, [(p.get("haul") if p is Dictionary else J.g(p, "haul")), b_4, 1.0e-9])
			J.fcall(ok_1, [J.gt((p.get("fight") if p is Dictionary else J.g(p, "fight")), (J.n(b_4) - 1.0e-9)), "a striker covers the Fight"])
			if c_10 is Dictionary: c_10["role"] = "striker"
			else: J.sk(c_10, "role", "striker")
			p = L_GameExp.expOdds([c_10, s_2, m_9], t_8, o_4)
			J.fcall(near_1, [(p.get("approach") if p is Dictionary else J.g(p, "approach")), (J.n(b_4) - J.n(L_GameExp.EXP_NO_VAN)), 1.0e-9, "no vanguard"])
			if c_10 is Dictionary: c_10["role"] = "vanguard"
			else: J.sk(c_10, "role", "vanguard")
			if s_2 is Dictionary: s_2["role"] = "mender"
			else: J.sk(s_2, "role", "mender")
			p = L_GameExp.expOdds([c_10, s_2, m_9], t_8, o_4)
			var _t116 = J.lt((p.get("fight") if p is Dictionary else J.g(p, "fight")), J.add(J.add((J.n(b_4) - J.n(L_GameExp.EXP_NO_FIGHT)), L_GameExp.EXP_FIGHT_MAX), 1.0e-9))
			J.fcall(ok_1, [(J.lt((p.get("fight") if p is Dictionary else J.g(p, "fight")), b_4) if (_t116 is Array or _t116 is Dictionary or (_t116 and _t116 == _t116)) else _t116), "no striker or reaper"])
			if s_2 is Dictionary: s_2["role"] = "striker"
			else: J.sk(s_2, "role", "striker")
			J.fcall(eq_1, [J.g(L_GameExp.expOdds([c_10, s_2, m_9], t_8, J.call_static("Object", "assign", [{"risky": 1.0}, o_4])), "approach"), 1.0])
			J.fcall(eq_1, [J.g(L_GameExp.expOdds([c_10, s_2, m_9], {"k": "scav", "di": 1.0}, o_4), "fight"), 1.0])
			J.fcall(near_1, [J.g(L_GameExp.expOdds([c_10, s_2, m_9], {"k": "curse", "di": 1.0}, o_4), "haul"), (J.n(b_4) - J.n(L_GameExp.EXP_CURSE)), 1.0e-9, "a cursed gate is harder"])
			J.fcall(near_1, [J.g(L_GameExp.expOdds([c_10, s_2, m_9], t_8, J.call_static("Object", "assign", [{"pressed": 2.0}, o_4])), "haul"), (J.n(b_4) - (2.0 * J.n(L_GameExp.EXP_PRESS))), 1.0e-9, "pressing on"])
			var lo = L_GameExp.expOdds([c_10, s_2, m_9], t_8, {"odds": 0.0001})
			J.fcall(ok_1, [(J.ge((lo.get("approach") if lo is Dictionary else J.g(lo, "approach")), L_GameExp.EXP_STEP_MIN) if J.t(J.ge((lo.get("haul") if lo is Dictionary else J.g(lo, "haul")), L_GameExp.EXP_STEP_MIN)) else J.ge((lo.get("haul") if lo is Dictionary else J.g(lo, "haul")), L_GameExp.EXP_STEP_MIN)), "clamped"])
			var q = L_GameExp.expOdds([c_10, s_2, m_9], t_8, o_4)
			J.fcall(near_1, [L_GameExp.expNightOdds([c_10, s_2, m_9], t_8, o_4), (J.n(q.get("approach")) * J.n(q.get("fight"))), 1.0e-9, "a night holds on the Approach and the Fight; the Haul only halves the spoils"])
		J.fcall(test_1, ["Expeditions: each step is the cube root of the odds, then its cover; the risky path skips the Approach, a scavenge the Fight", _f114])
		var _fwar = func():
			J.fcall(war, [30.0])
			var u = J.fcall(squad, [])
			var t = {"k": "gate", "di": 1.0}
			var keep = L_GamePhasesTown.siegeOpen
			L_GamePhasesTown.siegeOpen = func(): return true
			var g = L_GamePhasesTown.sg()
			var a1 = J.n(L_GameExp.expOdds(u, t, {"odds": 0.5}).get("approach"))
			g["tier"] = 3.0
			J.fcall(near_1, [L_GameExp.expPatrol(), 2.0 * J.n(L_GameExp.EXP_PATROL), 1.0e-9, "two tiers above the first"])
			J.fcall(near_1, [J.n(L_GameExp.expOdds(u, t, {"odds": 0.5}).get("approach")), a1 - 2.0 * J.n(L_GameExp.EXP_PATROL), 1.0e-9, "the patrols make the Approach harder"])
			J.fcall(ok_1, [J.s(L_UiValley.raidHTML()).contains("Inquisition patrols the roads"), "the order panel says so"])
			L_GamePhasesTown.siegeOpen = keep
		J.fcall(test_1, ["Expeditions: the Inquisition patrols the roads: the Approach is harder per siege tier, and the order panel says so", _fwar])
		var _f117 = func():
			var _f118 = func():
				J.fcall(war, [30.0])
				var _d119 = J.fcall(squad, [])
				var c_11 = (_d119[0] if _d119 is Array and _d119.size() > 0 else J.gi(_d119, 0.0))
				var s_3 = (_d119[1] if _d119 is Array and _d119.size() > 1 else J.gi(_d119, 1.0))
				var m_10 = (_d119[2] if _d119 is Array and _d119.size() > 2 else J.gi(_d119, 2.0))
				var g0_4 = J.g(L_GameData.S, "gold")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(seq_1, [[0.999], 0.0])
				var r_3 = L_GameExp.resolveRaid(J.fcall(out, [[c_11, s_3, m_10], {"k": "gate", "di": 1.0}]))
				J.fcall(ok_1, [(r_3.get("home") if r_3 is Dictionary else J.g(r_3, "home"))])
				J.fcall(eq_1, [(r_3.get("won") if r_3 is Dictionary else J.g(r_3, "won")), false])
				J.fcall(eq_1, [(r_3.get("lost") if r_3 is Dictionary else J.g(r_3, "lost")), 0.0, "no losses on a failed Approach"])
				J.fcall(eq_1, [J.g(L_GameData.S, "gold"), g0_4, "no spoils"])
				J.fcall(eq_1, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 3.0, "everyone home"])
				J.fcall(war, [30.0])
				var _t120 = J.fcall(squad, [])
				c_11 = (_t120[0] if _t120 is Array and _t120.size() > 0 else J.gi(_t120, 0.0))
				s_3 = (_t120[1] if _t120 is Array and _t120.size() > 1 else J.gi(_t120, 1.0))
				m_10 = (_t120[2] if _t120 is Array and _t120.size() > 2 else J.gi(_t120, 2.0))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(seq_1, [[0.0, 0.999, 0.0, 0.0], 0.0])
				var x_4 = J.fcall(out, [[c_11, s_3, m_10], {"k": "gate", "di": 1.0}])
				r_3 = L_GameExp.resolveRaid(x_4)
				J.fcall(eq_1, [(r_3.get("lost") if r_3 is Dictionary else J.g(r_3, "lost")), 1.0, "one falls, the other is shielded"])
				J.fcall(eq_1, [(x_4.get("saved") if x_4 is Dictionary else J.g(x_4, "saved")), 1.0])
				J.fcall(war, [30.0])
				var _t121 = J.fcall(squad, [])
				c_11 = (_t121[0] if _t121 is Array and _t121.size() > 0 else J.gi(_t121, 0.0))
				s_3 = (_t121[1] if _t121 is Array and _t121.size() > 1 else J.gi(_t121, 1.0))
				m_10 = (_t121[2] if _t121 is Array and _t121.size() > 2 else J.gi(_t121, 2.0))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				if s_3 is Dictionary: s_3["atk"] = 1.0
				else: J.sk(s_3, "atk", 1.0)
				J.fcall(seq_1, [[0.999], 0.0])
				var y = J.fcall(out, [[c_11, s_3, m_10], {"k": "gate", "di": 1.0}, 2.0, {"pick": "risky", "night": 1.0, "won": 1.0, "pressed": 1.0, "sp": {"g": 10.0, "items": [], "tro": {}, "dust": 0.0}}])
				r_3 = L_GameExp.resolveRaid(y)
				J.fcall(eq_1, [(r_3.get("lost") if r_3 is Dictionary else J.g(r_3, "lost")), 1.0])
				var _t122 = (not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), s_3))
				J.fcall(ok_1, [((not J.mc_includes((y.get("units") if y is Dictionary else J.g(y, "units")), s_3)) if (_t122 is Array or _t122 is Dictionary or (_t122 and _t122 == _t122)) else _t122), "the risky path takes the weakest outright"])
				J.fcall(invariants_1, ["expedition losses"])
			var _f123 = func():
				J.fcall(war, [30.0])
				var _d124 = J.fcall(squad, [])
				var c_12 = (_d124[0] if _d124 is Array and _d124.size() > 0 else J.gi(_d124, 0.0))
				var s_4 = (_d124[1] if _d124 is Array and _d124.size() > 1 else J.gi(_d124, 1.0))
				var m_11 = (_d124[2] if _d124 is Array and _d124.size() > 2 else J.gi(_d124, 2.0))
				J.fcall(ok_1, [L_GameSkillsMarket.sendRaid((c_12.get("uid") if c_12 is Dictionary else J.g(c_12, "uid")), 1.0, [(s_4.get("uid") if s_4 is Dictionary else J.g(s_4, "uid")), (m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid"))], {"k": "gate", "di": 1.0}, 2.0)])
				J.fcall(eq_1, [J.g(J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), 0.0), "nights"), 2.0])
				L_GameSkillsMarket.marchRaids()
				J.fcall(eq_1, [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 1.0])
				J.fcall(fix_1, [0.0])
				L_GameExp.resolveRaids()
				J.fcall(eq_1, [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 1.0, "still out after night 1"])
				var x_5 = J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0)
				J.fcall(eq_1, [(x_5.get("night") if x_5 is Dictionary else J.g(x_5, "night")), 1.0])
				J.fcall(ok_1, [J.gt(J.g((x_5.get("sp") if x_5 is Dictionary else J.g(x_5, "sp")), "g"), 0.0), "carrying"])
				J.fcall(eq_1, [J.length_(L_GameExp.expOut()), 1.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
				else: J.sk(L_UiIcons.ui, "gsub", "war")
				J.fcall(ok_1, [J.mc_test(_RE69, J.fcall(renderAll_1, ["war"])), "the dawn buttons"])
				var g1 = J.g((x_5.get("sp") if x_5 is Dictionary else J.g(x_5, "sp")), "g")
				var g0_5 = J.g(L_GameData.S, "gold")
				J.fcall(ok_1, [L_GameExp.expChoose(0.0, "home")])
				J.fcall(eq_1, [J.length_((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))), 0.0])
				J.fcall(eq_1, [(J.n(J.g(L_GameData.S, "gold")) - J.n(g0_5)), g1, "banked at once"])
				J.fcall(ok_1, [(not J.t(L_GameExp.expChoose(0.0, "press"))), "nothing left out"])
				J.fcall(war, [30.0])
				var u_2 = J.fcall(squad, [])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(fix_1, [0.0])
				var y_1 = J.fcall(out, [u_2, {"k": "gate", "di": 1.0}, 2.0])
				L_GameExp.resolveRaid(y_1)
				var one = J.g((y_1.get("sp") if y_1 is Dictionary else J.g(y_1, "sp")), "g")
				L_GameExp.resolveRaid(y_1)
				J.fcall(ok_1, [J.ge(J.g((y_1.get("sp") if y_1 is Dictionary else J.g(y_1, "sp")), "g"), (J.n(one) * 2.4)), "the pressed night pays +50%"])
				J.fcall(eq_1, [L_GamePlayer.T_("expLong"), 1.0, "Long Road counted"])
				J.fcall(eq_1, [L_GamePlayer.T_("expClean"), 1.0])
				J.fcall(ok_1, [(not J.t(L_GameExp.expChoose(0.0, "nope")))])
			return J.fcall(J.get_global("steps"), [["a failed Approach loses the night and nothing else; a failed Fight costs followers, the Commander shielding the first once", _f118], ["two nights carry spoils home; pressing on pays more; the dawn choice brings a squad home with what it carries", _f123]])
		J.fcall(test_1, ["Expeditions: a failed Approach loses the night and nothing else; a failed Fight costs followers, the Commander shielding the first once (and 1 more)", _f117])
		var _f125 = func():
			var _f126 = func():
				var _f127 = func(roles = null, rolls = null):
					J.fcall(war, [30.0])
					var c_13 = J.fcall(cmdr_1, [])
					var a_5 = J.fcall(mkMinion_1, [{"lvl": 20.0, "role": (roles[0] if roles is Array and roles.size() > 0 else J.gi(roles, 0.0))}])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					J.fcall(seq_1, [rolls, 0.0])
					var x_6 = J.fcall(out, [[c_13, a_5], {"k": "gate", "di": 1.0}, 2.0, {"night": 1.0, "won": 1.0, "pressed": 1.0, "sp": {"g": 1000.0, "items": [], "tro": {}, "dust": 0.0}}])
					L_GameExp.expNight(x_6)
					return J.g((x_6.get("sp") if x_6 is Dictionary else J.g(x_6, "sp")), "g")
				var take = _f127
				var full = J.fcall(take, [["mender"], [0.0, 0.0, 0.0, 1.0, 1.0]])
				var noM = J.fcall(take, [["striker"], [0.0, 0.0, 0.0, 1.0, 1.0]])
				var hf = J.fcall(take, [["mender"], [0.0, 0.0, 0.999, 1.0, 1.0]])
				J.fcall(ok_1, [J.lt(noM, full), "no mender: less"])
				J.fcall(ok_1, [(J.lt(hf, (1000.0 + (J.n(full) - 1000.0))) if J.t(J.lt(hf, full)) else J.lt(hf, full)), "a failed Haul halves the 1000 carried"])
				J.fcall(ok_1, [J.ge(hf, 500.0), "half of it is kept"])
			var _f128 = func():
				J.fcall(war, [40.0])
				var kind_1 = J.gi(J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs"), 0.0), 0.0)
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), kind_1, 100000.0)
				var x_7 = {"t": {"k": "hunt", "di": 0.0, "kind": kind_1}, "units": J.fcall(squad, [])}
				J.fcall(fix_1, [0.5])
				var sp = L_GameExp.expSpoils(x_7, 1.0)
				J.fcall(eq_1, [J.gi((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), kind_1), L_GameExp.EXP_HUNT_TRO])
				J.fcall(eq_1, [J.length_((sp.get("items") if sp is Dictionary else J.g(sp, "items"))), 0.0])
				var sc = L_GameExp.expSpoils({"t": {"k": "scav", "di": 1.0}, "units": (x_7.get("units") if x_7 is Dictionary else J.g(x_7, "units"))}, 1.0)
				J.fcall(ok_1, [((not J.t((sc.get("g") if sc is Dictionary else J.g(sc, "g")))) if J.t(J.gt((sc.get("dust") if sc is Dictionary else J.g(sc, "dust")), 0.0)) else J.gt((sc.get("dust") if sc is Dictionary else J.g(sc, "dust")), 0.0))])
				var bd = L_GameExp.expSpoils({"t": {"k": "band", "di": 5.0, "f": 20.0}, "units": (x_7.get("units") if x_7 is Dictionary else J.g(x_7, "units"))}, 1.0)
				var _f129 = func(k_10 = null):
					return J.mc_test(_RE70, k_10)
				J.fcall(ok_1, [J.mc_every(J.call_static("Object", "keys", [(bd.get("tro") if bd is Dictionary else J.g(bd, "tro"))]), _f129)])
				var h_14 = J.mcall(J.g(J.builtin("window"), "LOTD_T"), "cdx", ["raids"])
				var _t130 = J.mc_test(_RE71, h_14)
				var _t131 = (J.mc_test(_RE72, h_14) if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else _t130)
				var _t132 = (J.mc_test(_RE73, h_14) if (_t131 is Array or _t131 is Dictionary or (_t131 and _t131 == _t131)) else _t131)
				J.fcall(ok_1, [(J.mc_test(_RE74, h_14) if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else _t132)])
			return J.fcall(J.get_global("steps"), [["no mender halves each night's take; a failed Haul halves what is carried", _f126], ["hunts bring trophies, a band Tower trophies, a scavenge bone dust; the Codex states the rules", _f128]])
		J.fcall(test_1, ["Expeditions: no mender halves each night's take; a failed Haul halves what is carried (and 1 more)", _f125])
		var _f133 = func():
			J.fcall(war, [30.0])
			var u_3 = J.fcall(squad, [])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			J.fcall(seq_1, [[0.0, 0.0, 0.0, 0.0, 0.5], 0.0])
			var x_8 = J.fcall(out, [u_3, {"k": "gate", "di": 1.0}, 2.0])
			var r_4 = L_GameExp.expNight(x_8)
			J.fcall(ok_1, [(J.mc_includes(["patrol", "camp", "keeper"], (r_4.get("ev") if r_4 is Dictionary else J.g(r_4, "ev"))) if J.t((r_4.get("ev") if r_4 is Dictionary else J.g(r_4, "ev"))) else (r_4.get("ev") if r_4 is Dictionary else J.g(r_4, "ev"))), "an event"])
			J.fcall(ok_1, [((J.length_((r_4.get("evm") if r_4 is Dictionary else J.g(r_4, "evm"))) > 10.0) if J.t(J.eq(J.typeof_((r_4.get("evm") if r_4 is Dictionary else J.g(r_4, "evm"))), "string")) else J.eq(J.typeof_((r_4.get("evm") if r_4 is Dictionary else J.g(r_4, "evm"))), "string"))])
			J.fcall(war, [30.0])
			var v_1 = J.fcall(squad, [])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var n_1 = 0.0
			var i = 0.0
			var _first134 = true
			while true:
				if not _first134:
					i = J.n(i) + 1.0
					pass
				_first134 = false
				if not (J.lt(i, 5.0)):
					break
				J.fcall(seq_1, [[0.0, 0.0, 0.0, 0.99], 0.0])
				var y_2 = J.fcall(out, [v_1, {"k": "gate", "di": 1.0}])
				if y_2 is Dictionary: y_2["units"] = J.mc_slice(v_1)
				else: J.sk(y_2, "units", J.mc_slice(v_1))
				if J.t(J.g(L_GameExp.expNight(y_2), "ev")):
					n_1 = J.n(n_1) + 1.0
					pass
				pass
			J.fcall(eq_1, [n_1, 0.0, ("none above " + J.s(L_GameExp.EXP_EVENT))])
			J.fcall(war, [30.0])
			var w = J.fcall(squad, [])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var camp = J.fcall(out, [w, {"k": "gate", "di": 1.0}, 2.0])
			J.fcall(fix_1, [0.0])
			var i_1 = [null]
			i_1[0] = 0.0
			var _first135 = true
			while true:
				if not _first135:
					i_1[0] = J.n(i_1[0]) + 1.0
					pass
				_first135 = false
				var _f136 = func(r_5 = null):
					return J.eq((r_5.get("ev") if r_5 is Dictionary else J.g(r_5, "ev")), "camp")
				if not ((J.lt(i_1[0], 40.0) and not J.mc_some(((camp.get("log") if camp is Dictionary else J.g(camp, "log")) if J.t((camp.get("log") if camp is Dictionary else J.g(camp, "log"))) else []), _f136))):
					break
				if camp is Dictionary: camp["night"] = 0.0
				else: J.sk(camp, "night", 0.0)
				if camp is Dictionary: camp["units"] = J.mc_slice(w)
				else: J.sk(camp, "units", J.mc_slice(w))
				if camp is Dictionary: camp["sp"] = {"g": 0.0, "items": [], "tro": {}, "dust": 0.0}
				else: J.sk(camp, "sp", {"g": 0.0, "items": [], "tro": {}, "dust": 0.0})
				var _f137 = func():
					var k_11 = [null]
					k_11[0] = 0.0
					var L_ = [0.0, 0.0, 0.0, 0.0, (J.div(J.mod(i_1[0], 3.0), 3.0) + 0.01)]
					var _f138 = func():
						var _t140 = null
						if J.lt(k_11[0], (float(L_.size()) if L_ is Array else J.length_(L_))):
							var _t141 = J.n(k_11[0])
							k_11[0] = _t141 + 1.0
							_t140 = J.gi(L_, _t141)
						else:
							_t140 = 0.0
						return _t140
					return _f138
				J.sk(J.builtin("Math"), "random", J.fcall(_f137, []))
				L_GameExp.expNight(camp)
				pass
			var _f142 = func(r_6 = null):
				return J.eq((r_6.get("ev") if r_6 is Dictionary else J.g(r_6, "ev")), "camp")
			J.fcall(ok_1, [J.mc_some(((camp.get("log") if camp is Dictionary else J.g(camp, "log")) if J.t((camp.get("log") if camp is Dictionary else J.g(camp, "log"))) else []), _f142), "an old camp turns up"])
			J.fcall(ok_1, [J.gt(J.g((camp.get("sp") if camp is Dictionary else J.g(camp, "sp")), "dust"), 0.0), "its bone dust is carried"])
		J.fcall(test_1, ["Expeditions: one night in ten brings a road event: a patrol, an old camp or another keeper's squad", _f133])
		var _f143 = func():
			var _f144 = func():
				J.fcall(war, [30.0])
				var u_4 = J.fcall(squad, [])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_slice(u_4)
				else: J.sk(L_GameData.S, "army", J.mc_slice(u_4))
				J.fcall(ok_1, [L_GameSkillsMarket.sendRaid(J.g((u_4[0] if u_4 is Array and u_4.size() > 0 else J.gi(u_4, 0.0)), "uid"), 1.0, [J.g((u_4[1] if u_4 is Array and u_4.size() > 1 else J.gi(u_4, 1.0)), "uid")], {"k": "gate", "di": 1.0}, 2.0)])
				L_GameSkillsMarket.marchRaids()
				J.fcall(fix_1, [0.0])
				L_GameExp.resolveRaids()
				var g_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_1, [J.length_((g_4.get("raids") if g_4 is Dictionary else J.g(g_4, "raids"))), 1.0])
				J.fcall(eq_1, [J.g(J.gi((g_4.get("raids") if g_4 is Dictionary else J.g(g_4, "raids")), 0.0), "nights"), 2.0])
				J.fcall(eq_1, [J.g(J.gi((g_4.get("raids") if g_4 is Dictionary else J.g(g_4, "raids")), 0.0), "night"), 1.0])
				J.fcall(eq_1, [J.g(J.g(J.gi((g_4.get("raids") if g_4 is Dictionary else J.g(g_4, "raids")), 0.0), "t"), "k"), "gate"])
				J.fcall(eq_1, [J.g(J.g(J.gi((g_4.get("raids") if g_4 is Dictionary else J.g(g_4, "raids")), 0.0), "sp"), "g"), J.g(J.g(J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), 0.0), "sp"), "g")])
				var f_5 = L_GameExp.expFix({"di": 2.0})
				J.fcall(eq_1, [J.g((f_5.get("t") if f_5 is Dictionary else J.g(f_5, "t")), "k"), "gate"])
				J.fcall(eq_1, [J.g((f_5.get("t") if f_5 is Dictionary else J.g(f_5, "t")), "di"), 2.0])
				J.fcall(eq_1, [(f_5.get("nights") if f_5 is Dictionary else J.g(f_5, "nights")), 1.0])
				var h_15 = L_GameExp.expFix({"t": {"k": "hunt", "di": 0.0, "kind": "Nobody"}, "nights": 9.0, "night": (-4.0), "sp": {"g": "x", "items": ["nope"], "tro": {"zz": 3.0}, "dust": (-1.0)}, "log": [null, {"n": "2", "roll": {"fight": 1.0, "bogus": 1.0}, "lost": [5.0]}]})
				J.fcall(eq_1, [J.g((h_15.get("t") if h_15 is Dictionary else J.g(h_15, "t")), "k"), "gate", "an unknown kind"])
				J.fcall(eq_1, [(h_15.get("nights") if h_15 is Dictionary else J.g(h_15, "nights")), 1.0])
				J.fcall(eq_1, [(h_15.get("night") if h_15 is Dictionary else J.g(h_15, "night")), 0.0])
				J.fcall(eq_1, [J.g((h_15.get("sp") if h_15 is Dictionary else J.g(h_15, "sp")), "g"), 0.0])
				J.fcall(eq_1, [J.length_(J.g((h_15.get("sp") if h_15 is Dictionary else J.g(h_15, "sp")), "items")), 0.0])
				J.fcall(eq_1, [J.length_(J.call_static("Object", "keys", [J.g((h_15.get("sp") if h_15 is Dictionary else J.g(h_15, "sp")), "tro")])), 0.0])
				J.fcall(eq_1, [J.length_((h_15.get("log") if h_15 is Dictionary else J.g(h_15, "log"))), 1.0])
				J.fcall(eq_1, [J.mc_join(J.call_static("Object", "keys", [J.g(J.gi((h_15.get("log") if h_15 is Dictionary else J.g(h_15, "log")), 0.0), "roll")])), "fight"])
				J.fcall(eq_1, [J.call_static("JSON", "stringify", [L_GameExp.expOrderFix({"t": {"k": "band", "di": 5.0, "f": 37.0}, "nights": 1.0})]), J.call_static("JSON", "stringify", [{"t": {"k": "band", "di": 5.0, "f": 30.0}, "nights": 2.0}])])
			var _f145 = func():
				J.fcall(war, [30.0])
				var u_5 = J.fcall(squad, [])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_slice(u_5)
				else: J.sk(L_GameData.S, "army", J.mc_slice(u_5))
				if L_GameData.S is Dictionary: L_GameData.S["tower"] = ((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {})
				else: J.sk(L_GameData.S, "tower", ((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {}))
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 30.0)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
				else: J.sk(L_UiIcons.ui, "gsub", "war")
				var h_16 = J.fcall(renderAll_1, ["war table"])
				var _t146 = J.mc_test(_RE75, h_16)
				var _t147 = (J.mc_test(_RE76, h_16) if (_t146 is Array or _t146 is Dictionary or (_t146 and _t146 == _t146)) else _t146)
				J.fcall(ok_1, [(J.mc_test(_RE77, h_16) if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else _t147)])
				J.mcall(L_UiInput.ACTIONS, "rtgt", ["band:5:20:"])
				J.fcall(eq_1, [(L_UiIcons.ui.get("rt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rt")), "band:5:20:"])
				h_16 = J.fcall(renderAll_1, ["band"])
				J.fcall(ok_1, [J.mc_test(_RE78, h_16)])
				J.mcall(L_UiInput.ACTIONS, "rtgt", ["gate:1:0:"])
				J.mcall(L_UiInput.ACTIONS, "rnight", ["2"])
				J.fcall(eq_1, [(L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")), 2.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rsq"] = [J.g((u_5[1] if u_5 is Array and u_5.size() > 1 else J.gi(u_5, 1.0)), "uid")]
				else: J.sk(L_UiIcons.ui, "rsq", [J.g((u_5[1] if u_5 is Array and u_5.size() > 1 else J.gi(u_5, 1.0)), "uid")])
				J.mcall(L_UiInput.ACTIONS, "raid", [])
				J.fcall(eq_1, [J.length_(((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")) if J.t((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))) else [])), 1.0])
				J.fcall(eq_1, [J.g(J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), 0.0), "nights"), 2.0])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _xs148 = J.exc_save()
				var _f149 = func(s_5 = null):
					return J.fcall(ok_1, [(not J.eq(L_UiView.trText(s_5), s_5)), ("untranslated: " + J.s(s_5))])
				J.mc_forEach(["Press on", "Risky path", "Come home", "Last expeditions", "Approach held", "Haul failed", "Long Road", "Rally your dead 100 times.", "Mn1 is back from the Rat Warren with nothing.", "An old camp on the road: 20 bone dust in its ashes."], _f149)
				pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
				J.exc_restore(_xs148)
			return J.fcall(J.get_global("steps"), [["saves keep squads in the field and fix bad ones; old raids become one-night gate expeditions", _f144], ["the War table picks targets and nights; Turkish for the new words", _f145]])
		J.fcall(test_1, ["Expeditions: saves keep squads in the field and fix bad ones; old raids become one-night gate expeditions (and 1 more)", _f143])
	J.fcall(_f101, [])
	var _f150 = func():
		var _d151 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d151.get("test") if _d151 is Dictionary else J.g(_d151, "test"))
		var ok_2 = (_d151.get("ok") if _d151 is Dictionary else J.g(_d151, "ok"))
		var eq_2 = (_d151.get("eq") if _d151 is Dictionary else J.g(_d151, "eq"))
		var near_2 = (_d151.get("near") if _d151 is Dictionary else J.g(_d151, "near"))
		var fresh_1 = (_d151.get("fresh") if _d151 is Dictionary else J.g(_d151, "fresh"))
		var mkMinion_2 = (_d151.get("mkMinion") if _d151 is Dictionary else J.g(_d151, "mkMinion"))
		var corpse_1 = (_d151.get("corpse") if _d151 is Dictionary else J.g(_d151, "corpse"))
		var raiseScene_1 = (_d151.get("raiseScene") if _d151 is Dictionary else J.g(_d151, "raiseScene"))
		var clr = [null]
		var _f152 = func(n_2 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			var i_2 = 0.0
			var _first153 = true
			while true:
				if not _first153:
					i_2 = J.n(i_2) + 1.0
					pass
				_first153 = false
				if not (J.lt(i_2, n_2)):
					break
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_2, 1.0)
				pass
		clr[0] = _f152
		var _f154 = func():
			var _f155 = func():
				J.fcall(fresh_1, [20.0])
				J.fcall(clr[0], [3.0])
				var di = 0.0
				var _f156 = func(m_12 = null):
					J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), (m_12[0] if m_12 is Array and m_12.size() > 0 else J.gi(m_12, 0.0)), 1.0)
				J.mc_forEach(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f156)
				var ks = L_GameCuts.cutKits(di)
				J.fcall(ok_2, [(((float(ks.size()) if ks is Array else J.length_(ks)) <= 2.0) if J.t(((float(ks.size()) if ks is Array else J.length_(ks)) >= 1.0)) else ((float(ks.size()) if ks is Array else J.length_(ks)) >= 1.0))])
				var _f157 = func(k_12 = null):
					return J.gi(L_GameKits.KITS, k_12)
				J.fcall(ok_2, [J.mc_every(ks, _f157)])
				var ans = J.gi(L_GameCuts.KIT_ANSWER, (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)))
				var _f158 = func(r_7 = null):
					var _f159 = func(k_13 = null):
						return J.eq(J.gi(L_GameCuts.KIT_ANSWER, k_13), r_7)
					return (not J.mc_some(ks, _f159))
				var other = J.mc_find(J.call_static("Object", "keys", [L_GameData.ROLES]), _f158)
				var a_6 = J.fcall(mkMinion_2, [{"role": ans}])
				var b_5 = J.fcall(mkMinion_2, [{"role": other}])
				J.fcall(eq_2, [L_GameCuts.cutAnsK([a_6], {"k": "gate", "di": di}), L_GameCuts.CUT_ANS])
				J.fcall(eq_2, [L_GameCuts.cutAnsK([b_5], {"k": "gate", "di": di}), 0.0])
				J.fcall(eq_2, [L_GameCuts.cutAnsK([a_6], {"k": "band", "di": 5.0}), 0.0])
				var p1 = J.g(L_GameExp.expOdds([a_6], {"k": "gate", "di": di}, {}), "fight")
				L_GameCuts.CUTS_ON = false
				var p0 = J.g(L_GameExp.expOdds([a_6], {"k": "gate", "di": di}, {}), "fight")
				L_GameCuts.CUTS_ON = true
				J.fcall(ok_2, [J.ge(p1, p0)])
				var _t160 = J.mc_test(_RE79, L_GameCuts.cutIntelHTML({"k": "gate", "di": di}, [a_6]))
				J.fcall(ok_2, [(J.mc_test(_RE80, L_GameCuts.cutIntelHTML({"k": "gate", "di": di}, [a_6])) if (_t160 is Array or _t160 is Dictionary or (_t160 and _t160 == _t160)) else _t160)])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
				else: J.sk(L_GameData.S, "kills", {})
				J.fcall(eq_2, [J.length_(L_GameCuts.cutKits(di)), 0.0, "an unmet kind tells nothing"])
			var _f161 = func():
				J.fcall(fresh_1, [30.0])
				J.fcall(clr[0], [3.0])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"1": 2.0}
				else: J.sk(L_GameData.S, "heatMax", {"1": 2.0})
				var T__1 = L_GameExp.expTargets()
				var _f162 = func(t_9 = null):
					var _t163 = (J.eq((t_9.get("di") if t_9 is Dictionary else J.g(t_9, "di")), 1.0) if J.t(J.eq((t_9.get("k") if t_9 is Dictionary else J.g(t_9, "k")), "gate")) else J.eq((t_9.get("k") if t_9 is Dictionary else J.g(t_9, "k")), "gate"))
					return (J.eq((t_9.get("h") if t_9 is Dictionary else J.g(t_9, "h")), 2.0) if (_t163 is Array or _t163 is Dictionary or (_t163 and _t163 == _t163)) else _t163)
				J.fcall(ok_2, [J.mc_some(T__1, _f162)])
				var _f164 = func(t_10 = null):
					return (J.eq((t_10.get("h") if t_10 is Dictionary else J.g(t_10, "h")), 3.0) if J.t(J.eq((t_10.get("di") if t_10 is Dictionary else J.g(t_10, "di")), 1.0)) else J.eq((t_10.get("di") if t_10 is Dictionary else J.g(t_10, "di")), 1.0))
				J.fcall(ok_2, [(not J.mc_some(T__1, _f164))])
				var _f165 = func(t_11 = null):
					return ((t_11.get("h") if t_11 is Dictionary else J.g(t_11, "h")) if J.t(J.eq((t_11.get("di") if t_11 is Dictionary else J.g(t_11, "di")), 0.0)) else J.eq((t_11.get("di") if t_11 is Dictionary else J.g(t_11, "di")), 0.0))
				J.fcall(ok_2, [(not J.mc_some(T__1, _f165))])
				J.fcall(near_2, [L_GameCuts.cutHeatOdds(0.5, {"k": "gate", "di": 1.0, "h": 1.0}), J.div(J.div(1.0, J.n(J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe"))), (1.0 + J.div(1.0, J.n(J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe"))))), 1.0e-9])
				J.fcall(eq_2, [L_GameCuts.cutHeatPay({"k": "gate", "h": 2.0}), J.g((L_GameGateRules.HEAT[2] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 2 else J.gi(L_GameGateRules.HEAT, 2.0)), "gold")])
				J.fcall(ok_2, [J.mc_test(_RE81, L_GameExp.tName({"k": "gate", "di": 1.0, "h": 2.0}))])
				J.fcall(ok_2, [(not J.eq(L_GameExp.tKey({"k": "gate", "di": 1.0, "h": 2.0}), L_GameExp.tKey({"k": "gate", "di": 1.0})))])
				var o_5 = L_GameExp.expOrderFix({"t": {"k": "gate", "di": 1.0, "h": 2.0}, "nights": 1.0})
				J.fcall(eq_2, [J.g((o_5.get("t") if o_5 is Dictionary else J.g(o_5, "t")), "h"), 2.0])
				var x_9 = L_GameExp.expFix({"t": {"k": "gate", "di": 1.0, "h": 2.0}, "nights": 1.0, "night": 0.0})
				J.fcall(eq_2, [J.g((x_9.get("t") if x_9 is Dictionary else J.g(x_9, "t")), "h"), 2.0])
				L_GameCuts.CUTS_ON = false
				var _xs166 = J.exc_save()
				var _f167 = func(t_12 = null):
					return (t_12.get("h") if t_12 is Dictionary else J.g(t_12, "h"))
				J.fcall(ok_2, [(not J.mc_some(L_GameExp.expTargets(), _f167))])
				pass
				L_GameCuts.CUTS_ON = true
				J.exc_restore(_xs166)
			return J.fcall(J.get_global("steps"), [["the War table names the target's two kits and their answers; an answering role adds 3% to the Fight", _f155], ["a gate at a cleared difficulty is a target, harder and better paid; it keeps its difficulty through a save", _f161]])
		J.fcall(test_2, ["Cuts: the War table names the target's two kits and their answers; an answering role adds 3% to the Fight (and 1 more)", _f154])
		var _f168 = func():
			var _f169 = func():
				J.fcall(fresh_1, [40.0])
				J.fcall(clr[0], [6.0])
				var _f170 = func(t_13 = null):
					return J.eq((t_13.get("k") if t_13 is Dictionary else J.g(t_13, "k")), "abbey")
				J.fcall(ok_2, [(not J.mc_some(L_GameExp.expTargets(), _f170))])
				var _o171 = L_GameAbbey.abbeyState()
				var _t172 = 1.0
				if _o171 is Dictionary: _o171["open"] = _t172
				else: J.sk(_o171, "open", _t172)
				var _f173 = func(x_10 = null):
					return J.eq((x_10.get("k") if x_10 is Dictionary else J.g(x_10, "k")), "abbey")
				var t_14 = J.mc_find(L_GameExp.expTargets(), _f173)
				J.fcall(ok_2, [t_14])
				J.fcall(eq_2, [J.gi(L_GameExp.expNights("abbey", 0.0), 0.0), L_GameCuts.CUT_ABBEY_NIGHTS])
				J.fcall(eq_2, [L_GameExp.tName(t_14), "Vane Abbey"])
				var reg = 0.0
				var i_3 = 0.0
				var _first174 = true
				while true:
					if not _first174:
						i_3 = J.n(i_3) + 1.0
						pass
					_first174 = false
					if not (J.lt(i_3, 200.0)):
						break
					var sp_1 = L_GameExp.expSpoils({"t": t_14, "units": []}, 1.0)
					J.fcall(ok_2, [J.gt((sp_1.get("g") if sp_1 is Dictionary else J.g(sp_1, "g")), 0.0)])
					J.fcall(ok_2, [(J.length_(J.call_static("Object", "keys", [(sp_1.get("tro") if sp_1 is Dictionary else J.g(sp_1, "tro"))])) > 0.0)])
					if J.t(J.length_((sp_1.get("items") if sp_1 is Dictionary else J.g(sp_1, "items")))):
						reg = J.n(reg) + 1.0
						pass
					pass
				J.fcall(ok_2, [(J.lt(reg, 40.0) if J.t(J.gt(reg, 0.0)) else J.gt(reg, 0.0)), ("about 5%: " + J.s(reg))])
			var _f175 = func():
				J.fcall(fresh_1, [40.0])
				J.fcall(clr[0], [6.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 30.0, "shards": 12.0}
				else: J.sk(L_GameData.S, "rift", {"best": 30.0, "shards": 12.0})
				if not J.t(L_GameSkillsMarket.riftOpen()):
					return null
				J.fcall(eq_2, [L_GameCuts.cutWeekBtn(), ""])
				J.fcall(ok_2, [L_GameRift.startWeek()])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_2, [(not J.t(L_GameRift.weekReady()))])
				J.fcall(ok_2, [J.mc_test(_RE82, L_GameCuts.cutWeekBtn())])
				J.fcall(ok_2, [L_GameCuts.cutWeekAgain()])
				J.fcall(eq_2, [L_GameRift.riftShards(), (12.0 - J.n(L_GameCuts.CUT_WK_SHARDS))])
				J.fcall(ok_2, [L_GameRift.weekReady()])
				J.fcall(ok_2, [L_GameRift.startWeek()])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_2, [(not J.t(L_GameCuts.cutWeekAgain())), "once a week"])
				J.fcall(eq_2, [L_GameCuts.cutWeekBtn(), ""])
				var o_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_2, [J.g(J.g((o_6.get("rift") if o_6 is Dictionary else J.g(o_6, "rift")), "wk"), "x"), 1.0])
			var _f176 = func():
				J.fcall(fresh_1, [10.0])
				L_GameSpirit.SPIRIT_ON = true
				var _f177 = func(k_14 = null):
					return (not J.t(L_GameSpirit.spiritBoss(k_14)))
				var n_3 = J.mc_find(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f177)
				var c_14 = J.fcall(corpse_1, [{"name": n_3, "base": n_3}])
				var r_8 = J.fcall(raiseScene_1, [[c_14], 10.0])
				if r_8 is Dictionary: r_8["lantern"] = []
				else: J.sk(r_8, "lantern", [])
				J.fcall(ok_2, [J.mc_test(_RE83, L_GameCuts.cutRelBtn(c_14))])
				J.mcall(L_UiInput.ACTIONS, "cutrel", [J.s(c_14.get("id") if c_14 is Dictionary else J.g(c_14, "id"))])   # the button's own action spends it (it used to reach the army's release)
				J.fcall(eq_2, [(c_14.get("result") if c_14 is Dictionary else J.g(c_14, "result")), "released"])
				J.fcall(ok_2, [(c_14.get("tried") if c_14 is Dictionary else J.g(c_14, "tried"))])
				J.fcall(eq_2, [J.length_((r_8.get("lantern") if r_8 is Dictionary else J.g(r_8, "lantern"))), 1.0])
				J.fcall(ok_2, [(not J.t(L_GameCuts.cutRelease((c_14.get("id") if c_14 is Dictionary else J.g(c_14, "id"))))), "spent"])
				var d_1 = J.fcall(corpse_1, [{"name": n_3, "base": n_3}])
				J.mc_push((r_8.get("corpses") if r_8 is Dictionary else J.g(r_8, "corpses")), d_1)
				if r_8 is Dictionary: r_8["lantern"] = J.mc_fill(J.new_obj("Array", [L_GameSpirit.lanternCap()]), J.gi((r_8.get("lantern") if r_8 is Dictionary else J.g(r_8, "lantern")), 0.0))
				else: J.sk(r_8, "lantern", J.mc_fill(J.new_obj("Array", [L_GameSpirit.lanternCap()]), J.gi((r_8.get("lantern") if r_8 is Dictionary else J.g(r_8, "lantern")), 0.0)))
				if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {}
				else: J.sk(L_GameData.S, "spirits", {})
				J.fcall(ok_2, [L_GameCuts.cutRelease((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")))])
				var _f178 = func(a_7 = null, b_6 = null):
					return J.add(a_7, b_6)
				J.fcall(eq_2, [J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))]), _f178, 0.0), 1.0, "banked when the lantern is full"])
			return J.fcall(J.get_global("steps"), [["Vane Abbey is a three-night target once it opens, paying its trophies and sometimes the Regalia", _f169], ["once a week, 5 shards buy a second weekly dive the same day", _f175], ["a body released goes to the lantern as a spirit (or the Spirit Ledger), and is spent", _f176]])
		J.fcall(test_2, ["Cuts: Vane Abbey is a three-night target once it opens, paying its trophies and sometimes the Regalia (and 2 more)", _f168])
		var _f179 = func():
			J.fcall(fresh_1, [30.0])
			if (not J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function")):
				return null
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "Ada", "lvl": 5.0, "xp": 0.0, "loy": 50.0, "t": "bookish", "p": ""}]
			else: J.sk(L_GameData.S, "appr", [{"n": "Ada", "lvl": 5.0, "xp": 0.0, "loy": 50.0, "t": "bookish", "p": ""}])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Old", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Old", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_2, [L_GamePhasesTown.honour(0.0)])
			J.fcall(eq_2, [J.g(J.gi((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0), "loy"), 52.0])
			J.fcall(eq_2, [J.g(J.gi((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0), "xp"), J.m_round((J.n(L_GameAppr.apprNeed(5.0)) * J.n(L_GameCuts.CUT_HON_LV)))])
		J.fcall(test_2, ["Cuts: honouring a name gives every apprentice a quarter level and +2 loyalty", _f179])
		var _f180 = func():
			var _f181 = func():
				J.fcall(fresh_1, [10.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars", [])
				J.fcall(eq_2, [L_GameCuts.cutScarArt(), ""])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars", [{"k": "burned", "deep": 0.0, "rit": 0.0, "day": 1.0}, {"k": "decreed", "deep": 0.0, "rit": 0.0, "day": 1.0}, {"k": "cut", "deep": 0.0, "rit": 0.0, "day": 1.0}, {"k": "seared", "deep": 0.0, "rit": 0.0, "day": 1.0}])
				var h_17 = L_GameCuts.cutScarArt()
				var _t182 = J.mc_includes(h_17, (L_GameCuts.CUT_SCAR_ART.get("burn") if L_GameCuts.CUT_SCAR_ART is Dictionary else J.g(L_GameCuts.CUT_SCAR_ART, "burn")))
				var _t183 = (J.mc_includes(h_17, (L_GameCuts.CUT_SCAR_ART.get("brand") if L_GameCuts.CUT_SCAR_ART is Dictionary else J.g(L_GameCuts.CUT_SCAR_ART, "brand"))) if (_t182 is Array or _t182 is Dictionary or (_t182 and _t182 == _t182)) else _t182)
				J.fcall(ok_2, [(J.mc_includes(h_17, (L_GameCuts.CUT_SCAR_ART.get("slash") if L_GameCuts.CUT_SCAR_ART is Dictionary else J.g(L_GameCuts.CUT_SCAR_ART, "slash"))) if (_t183 is Array or _t183 is Dictionary or (_t183 and _t183 == _t183)) else _t183)])
				J.fcall(eq_2, [J.length_(J.mc_split(h_17, "<ellipse")), 2.0, "one burn mark"])
				J.fcall(ok_2, [J.mc_includes(L_UiIcons.heroArt({}), (L_GameCuts.CUT_SCAR_ART.get("burn") if L_GameCuts.CUT_SCAR_ART is Dictionary else J.g(L_GameCuts.CUT_SCAR_ART, "burn")))])
				J.fcall(ok_2, [(not J.mc_includes(L_UiIcons.heroArt({"plain": 1.0}), (L_GameCuts.CUT_SCAR_ART.get("burn") if L_GameCuts.CUT_SCAR_ART is Dictionary else J.g(L_GameCuts.CUT_SCAR_ART, "burn"))))])
				L_GameCuts.CUTS_ON = false
				var _xs184 = J.exc_save()
				J.fcall(eq_2, [L_GameCuts.cutScarArt(), ""])
				pass
				L_GameCuts.CUTS_ON = true
				J.exc_restore(_xs184)
			var _f185 = func():
				J.fcall(fresh_1, [10.0])
				if J.eq(J.typeof_(L_GameWx.WX_ON), "undefined"):
					return null
				L_GameWx.WX_ON = true
				var d_2 = 0.0
				var _first186 = true
				while true:
					if not _first186:
						d_2 = J.n(d_2) + 1.0
						pass
					_first186 = false
					if not ((J.lt(d_2, 400.0) and J.eq(L_GameWx.wxOf(d_2), "clear"))):
						break
					pass
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_2
				else: J.sk(L_GameData.S, "day", d_2)
				var w_1 = L_GameWx.wxNow()
				J.fcall(ok_2, [(not (w_1 is String and w_1 == "clear"))])
				J.fcall(ok_2, [J.mc_includes(L_GameCuts.cutWxCls(), (" wx-" + J.s(w_1)))])
				var c_15 = (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = true
				else: J.sk(L_Scenes.VIEW, "calm", true)
				var _xs187 = J.exc_save()
				J.fcall(ok_2, [J.mc_test(_RE84, L_GameCuts.cutWxCls())])
				pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = c_15
				else: J.sk(L_Scenes.VIEW, "calm", c_15)
				J.exc_restore(_xs187)
				var e_2 = 0.0
				var _first188 = true
				while true:
					if not _first188:
						e_2 = J.n(e_2) + 1.0
						pass
					_first188 = false
					if not ((J.lt(e_2, 400.0) and (not J.eq(L_GameWx.wxOf(e_2), "clear")))):
						break
					pass
				if L_GameData.S is Dictionary: L_GameData.S["day"] = e_2
				else: J.sk(L_GameData.S, "day", e_2)
				J.fcall(eq_2, [L_GameCuts.cutWxCls(), ""])
				L_GameWx.WX_ON = false
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_2
				else: J.sk(L_GameData.S, "day", d_2)
				J.fcall(eq_2, [L_GameCuts.cutWxCls(), ""])
				L_GameWx.WX_ON = true
			var _f189 = func():
				J.fcall(fresh_1, [10.0])
				var st_1 = (L_GameFaithStory.STORY_BY.get("intro") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "intro"))
				J.fcall(ok_2, [(not J.mc_test(_RE85, L_GameCuts.storyM(st_1)))])
				if L_GameData.S is Dictionary: L_GameData.S["cycle"] = "quiet"
				else: J.sk(L_GameData.S, "cycle", "quiet")
				J.fcall(ok_2, [J.mc_includes(L_GameCuts.storyM(st_1), (L_GameCuts.CUT_SECOND.get("intro") if L_GameCuts.CUT_SECOND is Dictionary else J.g(L_GameCuts.CUT_SECOND, "intro")))])
				J.fcall(ok_2, [(not J.mc_test(_RE85, L_GameCuts.storyM(((L_GameFaithStory.STORY_BY.get("t25") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "t25")) if J.t((L_GameFaithStory.STORY_BY.get("t25") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "t25"))) else {"id": "x", "act": 3.0, "m": "m"}))))])
				if L_GameData.S is Dictionary: L_GameData.S["cycle"] = null
				else: J.sk(L_GameData.S, "cycle", null)
				var g6 = {"act": 6.0, "id": "g6", "m": "The end."}
				if L_GameData.S is Dictionary: L_GameData.S["rival"] = ((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {})
				else: J.sk(L_GameData.S, "rival", ((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}))
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name", "Corvin")
				J.fcall(eq_2, [L_GameCuts.cutRivalVoice(), ""])
				J.fcall(ok_2, [(not J.mc_test(_RE85, L_GameCuts.storyM(g6)))])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalEnded", 1.0)
				J.fcall(ok_2, [J.mc_test(_RE86, L_GameCuts.storyM(g6))])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalSpared", 1.0)
				J.fcall(ok_2, [J.mc_test(_RE87, L_GameCuts.cutRivalVoice())])
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ", {"gone": 5.0})
				J.fcall(ok_2, [J.mc_test(_RE88, L_GameCuts.cutRivalVoice())])
				var _f190 = func(k_15 = null):
					return J.fcall(ok_2, [(J.eq(J.g(J.gi(L_GameFaithStory.STORY_BY, k_15), "act"), 1.0) if J.t(J.gi(L_GameFaithStory.STORY_BY, k_15)) else J.gi(L_GameFaithStory.STORY_BY, k_15)), (J.s(k_15) + " is an Act I passage")])
				J.mc_forEach(J.call_static("Object", "keys", [L_GameCuts.CUT_SECOND]), _f190)
			return J.fcall(J.get_global("steps"), [["the hero's figure wears up to three scars by kind; the plain figure and the off-switch wear none", _f181], ["the day's weather tints the stage and the map, and stills with calm effects", _f185], ["Act I reads twice in a Quiet Valley cycle, and the rival speaks in the last entry", _f189]])
		J.fcall(test_2, ["Cuts B: the hero's figure wears up to three scars by kind; the plain figure and the off-switch wear none (and 2 more)", _f180])
		var _f191 = func():
			var _f192 = func():
				J.fcall(fresh_1, [20.0])
				var p_1 = J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0)
				var r_9 = {"events": [], "di": 0.0}
				var _t193 = L_GameCuts.cutRwPage(r_9)
				J.fcall(ok_2, [(_t193 if (_t193 is Array or _t193 is Dictionary or (_t193 and _t193 == _t193)) else (J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0) >= (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))))])
				if (J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0) <= (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))):
					J.fcall(eq_2, [J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0), J.m_min_v([(float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)), J.add(p_1, 1.0)])])
					pass
				J.fcall(ok_2, [(J.eq(J.g(J.g((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner")), "paid"), "name"), "Paid in Full") if J.t(J.g((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner")), "paid")) else J.g((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner")), "paid"))])
			var _f194 = func():
				J.fcall(fresh_1, [30.0])
				if (not J.eq(J.typeof_(J.fv(L_GameCrypt.crSt)), "function")):
					return null
				J.fcall(ok_2, [(not J.t(L_GameCuts.cutDrop("crpost:1", "x"))), "no room"])
				J.fcall(ok_2, [(not J.t(L_GameCuts.cutDrop("nope:1", 0.0)))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var trap = J.gi(J.call_static("Object", "keys", [L_GameCrypt.CR_TRAP]), 0.0)
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
				else: J.sk(L_GameData.S, "dust", 10000.0)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 1.0)
				J.fcall(ok_2, [L_GameCrypt.cryptOpen()])
				var n_4 = J.length_(J.g(J.gi(J.g(L_GameCrypt.crSt(), "rooms"), 0.0), "tr"))
				J.fcall(ok_2, [L_GameCuts.cutDrop(("crtrap:" + J.s(trap)), 0.0)])
				J.fcall(eq_2, [J.length_(J.g(J.gi(J.g(L_GameCrypt.crSt(), "rooms"), 0.0), "tr")), J.add(n_4, 1.0)])
			return J.fcall(J.get_global("steps"), [["a rewritten gate's boss leaves a written-over page; Paid in Full has a banner", _f192], ["dragging a Reserve minion or a trap onto a crypt room posts it or sets it, as the buttons do", _f194]])
		J.fcall(test_2, ["Cuts B: a rewritten gate's boss leaves a written-over page; Paid in Full has a banner (and 1 more)", _f191])
	J.fcall(_f150, [])

static var _RE0 = J.re("data-k=\"war\"", "")
static var _RE1 = J.re("h-raid", "")
static var _RE2 = J.re("War table", "")
static var _RE3 = J.re("tonight", "")
static var _RE4 = J.re("marches at nightfall", "")
static var _RE5 = J.re("data-a=\"recall\"", "")
static var _RE6 = J.re("Cancel", "")
static var _RE7 = J.re(" 0% odds", "")
static var _RE8 = J.re("lapses", "")
static var _RE9 = J.re("3x a gate's gold, two or three pieces of gear from its table \\(never a unique\\) and half of a level of XP", "")
static var _RE10 = J.re("Last expeditions", "")
static var _RE11 = J.re("opens at level 40", "")
static var _RE12 = J.re("The Rift &middot; Depth 1", "")
static var _RE13 = J.re("The Rift, depth 1", "")
static var _RE14 = J.re("deepest 1", "")
static var _RE15 = J.re("Grave Robber", "")
static var _RE16 = J.re("Sell Rare \\(2\\)", "")
static var _RE17 = J.re("Sell Epic \\(1\\)", "")
static var _RE18 = J.re("Sell Legendary \\(1\\)", "")
static var _RE19 = J.re("Tunnel Rat", "")
static var _RE20 = J.re("The Rat King", "")
static var _RE21 = J.re("\\?\\?\\?", "")
static var _RE22 = J.re("Ancient", "")
static var _RE23 = J.re("Commander", "")
static var _RE24 = J.re("level 40", "")
static var _RE25 = J.re("class=\"row minis side\"", "")
static var _RE26 = J.re("equipped", "")
static var _RE27 = J.re("Reach floor", "")
static var _RE28 = J.re("Beyond", "")
static var _RE29 = J.re("^Gizli bir ", "")
static var _RE30 = J.re("data-k=\"lang\\|tr\"", "")
static var _RE31 = J.re("Türkçe", "")
static var _RE32 = J.re("data-a=\"tab\" data-k=\"(war|rift|trial)\"", "")
static var _RE33 = J.re("data-a=\"tab\" data-k=\"vmap\"", "")
static var _RE34 = J.re("data-k=\"rift\"", "")
static var _RE35 = J.re("The Rift &middot; Lv 40", "")
static var _RE36 = J.re("h-gates", "")
static var _RE37 = J.re("NaN|undefined", "")
static var _RE38 = J.re("sc-ray", "")
static var _RE39 = J.re("<script|on\\w+=", "i")
static var _RE40 = J.re("sc-par", "")
static var _RE41 = J.re("sc-sway", "")
static var _RE42 = J.re("sc-amb", "")
static var _RE43 = J.re("class=\"sc-|sc-amb", "")
static var _RE44 = J.re("class=\"sc-", "")
static var _RE45 = J.re("data-k=\"fx\\|light\"", "")
static var _RE46 = J.re("Effects", "")
static var _RE47 = J.re("The Rift &middot; next 4", "")
static var _RE48 = J.re("data-k=\"h-valley\" aria-keyshortcuts=\"1\"", "")
static var _RE49 = J.re("data-a=\"keys\"", "")
static var _RE50 = J.re("The Necropolis<kbd aria-hidden=\"true\">3<\\/kbd>", "")
static var _RE51 = J.re("aria-keyshortcuts=\"Shift\\+2\"", "")
static var _RE52 = J.re("keys-ov", "")
static var _RE53 = J.re("Switch homes", "")
static var _RE54 = J.re("Raise the best", "")
static var _RE55 = J.re("ui\\.confirm\\s*=\\s*'", "")
static var _RE56 = J.re("Rewards here 50% on Normal at your level; Hard and up pay in full\\.", "")
static var _RE57 = J.re("Rewards here", "")
static var _RE58 = J.re("gate-army", "")
static var _RE59 = J.re("<div class=\"gate-army\"[\\s\\S]*?<\\/div>", "")
static var _RE60 = J.re(">1 down<", "")
static var _RE61 = J.re(">1 wounded<", "")
static var _RE62 = J.re("data-a=\"tab\" data-k=\"army\"", "")
static var _RE63 = J.re("waiting|Raid tonight", "")
static var _RE64 = J.re("All whole", "")
static var _RE65 = J.re("Raid tonight: ", "")
static var _RE66 = J.re("2 raiders waiting at the gate", "")
static var _RE67 = J.re("^Bu gece akın: ", "")
static var _RE68 = J.re("^a hunt for ", "")
static var _RE69 = J.re("data-a=\"expc\"", "")
static var _RE70 = J.re("^[tb]:", "")
static var _RE71 = J.re("three steps", "")
static var _RE72 = J.re("risky path", "")
static var _RE73 = J.re("Rally", "")
static var _RE74 = J.re("hunt for a kind you have mastered", "")
static var _RE75 = J.re("data-a=\"rtgt\"", "")
static var _RE76 = J.re("data-a=\"rnight\"", "")
static var _RE77 = J.re("Approach \\d+%", "")
static var _RE78 = J.re("Send on Tower floors 20-29", "")
static var _RE79 = J.re("exp-intel", "")
static var _RE80 = J.re("Fight \\+3%", "")
static var _RE81 = J.re("\\(Brutal\\)|\\(Hard\\)", "")
static var _RE82 = J.re("data-a=\"wagain\"", "")
static var _RE83 = J.re("data-a=\"cutrel\"", "")
static var _RE84 = J.re("wx-still", "")
static var _RE85 = J.re("lore-2", "")
static var _RE86 = J.re("Write me down properly", "")
static var _RE87 = J.re("You let me live", "")
static var _RE88 = J.re("Only one of us kept the dead", "")
