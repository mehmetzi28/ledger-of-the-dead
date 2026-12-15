# Translated from src/groups/faith-corruption-spirits.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_FaithCorruptionSpirits
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var K0 = J.call_static("Object", "assign", [{}, L_GamePantheon.DEED_K])
		var _f3 = func(id = null, rank = null):
			var _f4 = func(g = null):
				J.si(L_GamePantheon.DEED_K, g, 1.0)
			J.mc_forEach(L_GamePantheon.GODS, _f4)
			J.fcall(fresh, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok, [L_GamePantheon.swear(id), ("swear " + J.s(id))])
			if (rank is Array or rank is Dictionary or (rank and rank == rank)):
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (J.n(rank) * J.n(L_GamePantheon.DEV_STEP)))
				pass
			L_GamePlayer.syncArmy()
			return (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))
		var sworn = _f3
		var _f5 = func():
			return L_GamePantheon.faithDev()
		var dev = _f5
		var _f6 = func():
			J.fcall(sworn, ["hon"])
			var e = J.fcall(foe, [{"hp": 10.0}])
			J.fcall(arena, [[e, J.fcall(foe, [])]])
			L_GameRuns.hurtFoe(e, 50.0, "fire")
			J.fcall(fix, [0.99])
			L_GameRuns.checkDeaths()
			J.fcall(eq, [J.fcall(dev, []), 1.0, "fire kill"])
			var m = J.fcall(mkMinion, [{"lvl": 10.0}])
			if m is Dictionary: m["hp"] = 1.0
			else: J.sk(m, "hp", 1.0)
			L_GameRuns.healAlly(m, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.5)))
			J.fcall(eq, [J.fcall(dev, []), 3.0, "healed from under 25%"])
			L_GameRuns.healAlly(m, 5.0)
			J.fcall(eq, [J.fcall(dev, []), 3.0, "only from low"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lostN", 0.0)
			L_GameRuns.gateCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq, [J.fcall(dev, []), 13.0, "a clean clear"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lostN", 1.0)
			L_GameRuns.gateCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq, [J.fcall(dev, []), 13.0])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 250.0)
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dd", 0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "raised", L_GamePantheon.MORROW_RAISE)
			J.fcall(ok, [L_GamePantheon.vowWarn("raise"), "the game warns first"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse, [])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			J.fcall(fix, [0.0])
			if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 1.0
			else: J.sk(L_GameData.S, "firstRaise", 1.0)
			L_GameRuns.tryRaise(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "id"))
			J.fcall(ok, [J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "raised"), L_GamePantheon.MORROW_RAISE)])
			J.fcall(eq, [J.fcall(dev, []), 150.0, "a rank lost"])
			J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq, [L_GamePlayer.T_("vowsBroken"), 1.0])
			J.fcall(ok, [(not J.t(L_GamePantheon.vowBreak("hon"))), "once a day"])
		J.fcall(test, ["Pantheon: Morrow's deeds: a fire kill, a minion healed from low, a clean clear; the vow breaks on the eleventh raise", _f6])
		var _f7 = func():
			J.fcall(sworn, ["vesh"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			var t = J.fcall(foe, [{"hp": 1000000.0}])
			J.fcall(arena, [[t]])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "chill", 1.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			J.fcall(fix, [0.0])
			L_GameSkillsMarket.useSkill("chill", t)
			J.fcall(eq, [J.fcall(dev, []), 1.0, "a freeze"])
			var b = J.fcall(foe, [{"hp": 1000000.0, "boss": true}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [b])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			J.fcall(fix, [0.0])
			L_GameSkillsMarket.useSkill("chill", b)
			J.fcall(eq, [J.fcall(dev, []), 6.0, "a boss frozen"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse, [{"cd": "preserved"}])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			J.fcall(fix, [0.0])
			if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 1.0
			else: J.sk(L_GameData.S, "firstRaise", 1.0)
			L_GameRuns.tryRaise(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "id"))
			J.fcall(eq, [J.fcall(dev, []), 11.0, "a Preserved body raised"])
			var r = J.fcall(foe, [{"hp": 5.0}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [r, J.fcall(foe, [])])
			L_GameGateRules.addDot(r, "blight", 50.0, 2.0)
			L_GameRuns.KILL = "blight"
			L_GameRuns.hurtFoe(r, 50.0, "rot")
			L_GameRuns.KILL = null
			J.fcall(fix, [0.99])
			L_GameRuns.checkDeaths()
			J.fcall(ok, [(not J.eq(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))), "one Rotten body is forgiven"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "vrot", (J.n(L_GamePantheon.VESH_ROT) - 1.0))
			var r2 = J.fcall(foe, [{"hp": 5.0}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [r2, J.fcall(foe, [])])
			L_GameGateRules.addDot(r2, "blight", 50.0, 2.0)
			L_GameRuns.KILL = "blight"
			L_GameRuns.hurtFoe(r2, 50.0, "rot")
			L_GameRuns.KILL = null
			L_GameRuns.checkDeaths()
			J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "bodies rotted"])
			J.fcall(eq, [J.fcall(dev, []), 0.0])
			J.fcall(sworn, ["ulm"])
			J.fcall(arena, [[J.fcall(foe, [])]])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "blast", 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse, [])])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			L_GameSkillsMarket.useSkill("blast", J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
			J.fcall(eq, [J.fcall(dev, []), 2.0, "a body exploded"])
			L_GamePantheon.faithUsed(3.0)
			J.fcall(eq, [J.fcall(dev, []), 5.0, "trophies used"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 3.0})
			J.fcall(ok, [L_GamePantheon.vowWarn("sell")])
			L_GameSkillsMarket.sellTrophy("Tunnel Rat", false)
			J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "a trophy sold"])
			J.fcall(sworn, ["choir"])
			J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			L_GameRuns.act("siphon")
			J.fcall(eq, [J.fcall(dev, []), 1.0, "Soul Siphon"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk_acc(L_GameData.S, "gold", 1000000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}])
			J.fcall(ok, [L_GamePhasesTown.carveHead(0.0)])
			J.fcall(eq, [J.fcall(dev, []), 11.0, "a headstone"])
			J.fcall(ok, [L_GamePhasesTown.honour(0.0)])
			J.fcall(eq, [J.fcall(dev, []), 16.0, "an honour"])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 300.0)
			var el = J.fcall(mkMinion, [{"lvl": 20.0, "stage": 2.0}])
			L_GamePhasesTown.memorialize(el, {"g": 0.0})
			J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "a named minion lost"])
			J.fcall(ok, [J.le(J.fcall(dev, []), 200.0)])
			J.fcall(sworn, ["dis"])
			J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0, "elite": true}]), J.fcall(foe, [])]])
			L_GameRuns.hurtFoe(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), 10.0)
			J.fcall(fix, [0.99])
			L_GameRuns.checkDeaths()
			J.fcall(eq, [J.fcall(dev, []), 2.0, "an elite"])
			J.fcall(ok, [(not J.t(L_GamePantheon.vowBreak("dis"))), "no vow"])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 12.0)
			L_GamePantheon.faithDawn()
			J.fcall(eq, [J.fcall(dev, []), (12.0 - J.n(L_GamePantheon.PROFANE_DECAY)), "devotion fades"])
			J.fcall(invariants, ["deeds"])
		J.fcall(test, ["Pantheon: Vesh, Ulm, the Choir and the Profane earn by their deeds; their vows break", _f7])
		var _f8 = func():
			var _f9 = func():
				J.fcall(sworn, ["hon", 3.0])
				var a = J.fcall(foe, [{"hp": 100000.0}])
				var b_1 = J.fcall(foe, [{"hp": 10.0}])
				var c = J.fcall(foe, [{"hp": 100000.0}])
				J.fcall(arena, [[a, b_1, c]])
				L_GameRuns.hurtFoe(b_1, 1000.0, "fire")
				J.fcall(fix, [0.99])
				L_GameRuns.checkDeaths()
				J.fcall(ok, [(J.ge((a.get("hp") if a is Dictionary else J.g(a, "hp")), (100000.0 - 1000.0)) if J.t(J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 100000.0)) else J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 100000.0)), ("scorched: " + J.s((a.get("hp") if a is Dictionary else J.g(a, "hp"))))])
				J.fcall(eq, [(c.get("hp") if c is Dictionary else J.g(c, "hp")), (a.get("hp") if a is Dictionary else J.g(a, "hp"))])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (4.0 * J.n(L_GamePantheon.DEV_STEP)))
				var m_1 = J.fcall(mkMinion, [{"lvl": 10.0}])
				var n = J.fcall(mkMinion, [{"lvl": 10.0}])
				L_GameRuns.hurtAlly(m_1, 1000000.0)
				J.fcall(eq, [(m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), J.m_max_v([1.0, J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GamePantheon.MORROW_STAND)))]), "stands"])
				L_GameRuns.hurtAlly(n, 1000000.0)
				J.fcall(eq, [(n.get("hp") if n is Dictionary else J.g(n, "hp")), 0.0, "once a room"])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (5.0 * J.n(L_GamePantheon.DEV_STEP)))
				if n is Dictionary: n["hp"] = (n.get("maxHp") if n is Dictionary else J.g(n, "maxHp"))
				else: J.sk(n, "hp", (n.get("maxHp") if n is Dictionary else J.g(n, "maxHp")))
				L_GameRuns.hurtAlly(n, 1000000.0)
				J.fcall(eq, [(n.get("hp") if n is Dictionary else J.g(n, "hp")), J.m_max_v([1.0, J.m_round((J.n((n.get("maxHp") if n is Dictionary else J.g(n, "maxHp"))) * J.n(L_GamePantheon.MORROW_RISE)))]), "rises at rank 5"])
				if n is Dictionary: n["hp"] = (n.get("maxHp") if n is Dictionary else J.g(n, "maxHp"))
				else: J.sk(n, "hp", (n.get("maxHp") if n is Dictionary else J.g(n, "maxHp")))
				L_GameRuns.hurtAlly(n, 1000000.0)
				J.fcall(eq, [(n.get("hp") if n is Dictionary else J.g(n, "hp")), 0.0, "once a run"])
				J.fcall(ok, [L_GamePantheon.blessed("hon")])
			var _f10 = func():
				J.fcall(sworn, ["vesh"])
				var c0 = L_GameFaithStory.skCost((L_GameSkillsMarket.SKILL.get("chill") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "chill")))
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", L_GamePantheon.DEV_STEP)
				J.fcall(eq, [L_GameFaithStory.skCost((L_GameSkillsMarket.SKILL.get("chill") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "chill"))), J.m_max_v([0.0, (J.n(c0) - J.n(L_GamePantheon.VESH_CHILL))])])
				var e_1 = J.fcall(foe, [{"hp": 1000000.0}])
				J.fcall(arena, [[e_1]])
				if e_1 is Dictionary: e_1["stun"] = 1.0
				else: J.sk(e_1, "stun", 1.0)
				var h0 = (e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))
				L_GameRuns.hurtFoe(e_1, 100.0, "phys")
				var d1 = (J.n(h0) - J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))))
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (2.0 * J.n(L_GamePantheon.DEV_STEP)))
				var h1 = (e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))
				L_GameRuns.hurtFoe(e_1, 100.0, "phys")
				J.fcall(ok, [J.gt((J.n(h1) - J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp")))), d1), "frozen foes take more at rank 2"])
				var pc_ = J.fcall(corpse, [{"cd": "preserved"}])
				var base = L_GameRuns.raiseChance(pc_)
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (3.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.fcall(eq, [L_GameRuns.raiseChance(pc_), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(base, L_GamePantheon.VESH_PRES)])])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (4.0 * J.n(L_GamePantheon.DEV_STEP)))
				var t_1 = J.fcall(foe, [{"hp": 1000000.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [t_1])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "chill", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
				J.fcall(fix, [0.0])
				L_GameSkillsMarket.useSkill("chill", t_1)
				J.fcall(eq, [(t_1.get("stun") if t_1 is Dictionary else J.g(t_1, "stun")), 2.0, "one turn longer"])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (5.0 * J.n(L_GamePantheon.DEV_STEP)))
				var bo = J.fcall(foe, [{"hp": 100.0, "maxHp": 1000.0, "boss": true, "abil": "sunder", "rankI": 2.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [bo])
				if bo is Dictionary: bo["stun"] = 1.0
				else: J.sk(bo, "stun", 1.0)
				L_GamePhasesTown.checkPhase()
				J.fcall(ok, [(not J.t((bo.get("phase2") if bo is Dictionary else J.g(bo, "phase2")))), "Hibernation"])
				if bo is Dictionary: bo["stun"] = 0.0
				else: J.sk(bo, "stun", 0.0)
				L_GamePhasesTown.checkPhase()
				J.fcall(ok, [(bo.get("phase2") if bo is Dictionary else J.g(bo, "phase2"))])
			return J.fcall(J.get_global("steps"), [["Morrow's boons: fire scorches the foes beside, the first minion stands at 10%, a fallen one rises once a run", _f9], ["Vesh's boons: cheaper Chill, frozen foes take more, Preserved bodies rise easier, longer freezes, Hibernation", _f10]])
		J.fcall(test, ["Pantheon: Morrow's boons: fire scorches the foes beside, the first minion stands at 10%, a fallen one rises once a run (and 1 more)", _f8])
		var _f11 = func():
			var _f12 = func():
				J.fcall(sworn, ["ulm", 3.0])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0}]), J.fcall(foe, [{"hp": 1000000.0}])]])
				L_GameRuns.hurtFoe(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), 10.0)
				J.fcall(fix, [0.99])
				L_GameRuns.checkDeaths()
				J.fcall(ok, [(J.g(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "dots"), "blight") if J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "dots")) else J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "dots")), "rot left behind"])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (4.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "blast", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse, [])])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
				L_GameSkillsMarket.useSkill("blast", J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0))
				J.fcall(eq, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd"), "blast"), J.g((L_GameSkillsMarket.SKILL.get("blast") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "blast")), "cd")])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (5.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {"Tunnel Rat": 2.0})
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events", [])
				L_GameRuns.gateCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				J.fcall(eq, [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), "Tunnel Rat"), 4.0, "Harvest Home"])
				J.fcall(eq, [L_GamePantheon.faithTro(), L_GamePantheon.ULM_TRO])
				J.fcall(eq, [L_GamePantheon.faithRot(), L_GamePantheon.ULM_ROT])
			var _f13 = func():
				J.fcall(sworn, ["choir", 1.0])
				var i = 0.0
				var _first14 = true
				while true:
					if not _first14:
						i = J.n(i) + 1.0
						pass
					_first14 = false
					if not (J.lt(i, 4.0)):
						break
					J.fcall(mkMinion, [{"lvl": 60.0}])
					pass
				J.fcall(near, [L_GamePantheon.faithSiph(), (1.0 + (J.n(L_GamePantheon.CHOIR_SIPH) * 4.0)), 1.0e-9])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (2.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.fcall(eq, [L_GamePantheon.silenceT(3.0), 2.0])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (3.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.sk_acc(L_GameData.S, "gold", 1000000000.0)
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0, "hs": 1.0}, {"nick": "B", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}]
				else: J.sk(L_GameData.S, "memorial", [{"nick": "A", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0, "hs": 1.0}, {"nick": "B", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 1.0, "tr": [], "role": "striker", "day": 1.0}])
				J.fcall(ok, [L_GamePhasesTown.honour(0.0)])
				var _o15 = L_GameData.S
				var _t16 = J.n((_o15.get("day") if _o15 is Dictionary else J.g(_o15, "day")))
				if _o15 is Dictionary: _o15["day"] = _t16 + 1.0
				else: J.sk(_o15, "day", _t16 + 1.0)
				J.fcall(ok, [L_GamePhasesTown.remembered(), "two days"])
				var _o17 = L_GameData.S
				var _t18 = J.n((_o17.get("day") if _o17 is Dictionary else J.g(_o17, "day")))
				if _o17 is Dictionary: _o17["day"] = _t18 + 1.0
				else: J.sk(_o17, "day", _t18 + 1.0)
				J.fcall(ok, [(not J.t(L_GamePhasesTown.remembered()))])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (5.0 * J.n(L_GamePantheon.DEV_STEP)))
				J.fcall(near, [L_GamePantheon.choirK(), J.add(J.add(1.0, L_GamePantheon.CHOIR_STONE), (J.n(L_GamePantheon.CHOIR_REQ) * 2.0)), 1.0e-9])
				L_GamePlayer.syncArmy()
				var m_2 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				var a0 = (m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk"))
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 0.0)
				L_GamePlayer.syncArmy()
				J.fcall(ok, [J.lt((m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk")), a0), "army damage"])
				J.fcall(sworn, ["dis", 3.0])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
				var i_1 = 0.0
				var _first19 = true
				while true:
					if not _first19:
						i_1 = J.n(i_1) + 1.0
						pass
					_first19 = false
					if not (J.lt(i_1, 9.0)):
						break
					L_GamePhasesTown.gainSoul()
					pass
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), J.add(L_GamePhasesTown.SOUL_MAX, 1.0)])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", J.m_max_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePhasesTown.ULT_LV]))
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult", J.gi(J.call_static("Object", "keys", [L_GamePhasesTown.ULTS]), 0.0))
				J.fcall(ok, [L_GamePhasesTown.useUlt(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0, "one Soul kept past the ultimate"])
			return J.fcall(J.get_global("steps"), [["Ulm's boons: more trophies, harder blight, rot left behind, a faster Corpse Explosion, Harvest Home", _f12], ["the Choir's and the Profane's boons", _f13]])
		J.fcall(test, ["Pantheon: Ulm's boons: more trophies, harder blight, rot left behind, a faster Corpse Explosion, Harvest Home; the Choir's and the Profane's boons", _f11])
		var _f20 = func():
			var _f21 = func():
				J.fcall(sworn, ["hon", 3.0])
				J.fcall(eventScene, ["godshrine"])
				J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "g", "vesh")
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("desecrate"))), "the Profane only"])
				J.fcall(ok, [L_GameGateRules.resolveEvent("convert")])
				J.fcall(eq, [L_GamePantheon.faithOf(), "vesh"])
				J.fcall(eq, [J.fcall(dev, []), 150.0])
				J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "cv"), 1.0])
				J.fcall(eq, [L_GamePlayer.T_("converted"), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				L_GamePantheon.renounce()
				L_GamePantheon.swear("dis")
				J.fcall(eventScene, ["godshrine"])
				J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "g", "ulm")
				var g0 = J.g(L_GameData.S, "gold")
				J.fcall(ok, [L_GameGateRules.resolveEvent("desecrate")])
				J.fcall(ok, [J.gt(J.g(L_GameData.S, "gold"), g0)])
				J.fcall(eq, [J.fcall(dev, []), 10.0])
				J.fcall(eq, [L_GamePlayer.T_("desecrated"), 1.0])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "converted", 3.0)
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "f_turncoat")])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				J.fcall(ok, [L_GamePlayer.startNGP()])
				J.fcall(eq, [L_GamePlayer.T_("godless"), 1.0])
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "f_godless")])
			var _f22 = func():
				J.fcall(sworn, ["ulm"])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (J.n(L_GamePantheon.DEV_STEP) - 1.0))
				L_GamePantheon.deed("ulm", 1.0)
				J.fcall(eq, [L_GamePantheon.faithRank(), 1.0])
				var _f23 = func(n_1 = null):
					return J.mc_test(_RE0, (n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f23)])
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "g_ulm1")])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", ((5.0 * J.n(L_GamePantheon.DEV_STEP)) - 1.0))
				L_GamePantheon.deed("ulm", 1.0)
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "g_ulm5")])
				J.fcall(eq, [L_GamePlayer.T_("r5_ulm"), 1.0])
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "f_ulm")])
				var t0 = L_GameTown2.templeDev()
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 2.0}
				else: J.sk(L_GameData.S, "build", {"temple": 2.0})
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 0.0)
				L_GamePantheon.deed("ulm", 10.0)
				J.fcall(near, [J.fcall(dev, []), (10.0 * J.n(L_GameTown2.templeDev())), 1.0e-9])
				J.fcall(ok, [J.gt(L_GameTown2.templeDev(), t0), "the Temple speeds devotion"])
			return J.fcall(J.get_global("steps"), [["another god's shrine converts with half the devotion; the Profane may desecrate it; Turncoat and Godless", _f21], ["rank-ups say so, write a passage at ranks 1 and 5, and earn the god's title", _f22]])
		J.fcall(test, ["Pantheon: another god's shrine converts with half the devotion; the Profane may desecrate it; Turncoat and Godless (and 1 more)", _f20])
		var _f24 = func():
			J.fcall(sworn, ["choir", 2.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "pantheon"
			else: J.sk(L_UiIcons.ui, "tab", "pantheon")
			var h = J.fcall(renderAll, ["pantheon"])
			var _t25 = J.mc_test(_RE1, h)
			var _t26 = (J.mc_test(_RE2, h) if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else _t25)
			J.fcall(ok, [(J.mc_includes(h, J.g((L_GamePantheon.FAITH.get("choir") if L_GamePantheon.FAITH is Dictionary else J.g(L_GamePantheon.FAITH, "choir")), "vow")) if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)) else _t26)])
			J.fcall(ok, [J.mc_test(_RE3, h)])
			var c_1 = J.fcall(cdx, ["faith"])
			var _f27 = func(k = null):
				return J.fcall(ok, [J.mc_includes(c_1, J.g(J.gi(L_GamePantheon.FAITH, k), "name")), k])
			J.mc_forEach(L_GamePantheon.GODS, _f27)
			J.fcall(ok, [J.mc_includes(c_1, "Requiem Chorus")])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs28 = J.exc_save()
			var _f29 = func(s = null):
				return J.fcall(ok, [(not J.eq(L_UiView.trText(s), s)), ("untranslated: " + J.s(s))])
			J.mc_forEach(["Morrow grants you rank 3: Fire kills scorch the foes beside them for 20% of the blow.", "You broke your vow to Ulm (a trophy sold). You lose a rank of devotion and today's.", "120 of 200 devotion for rank 2.", "Raising another body breaks your vow to Morrow (no more than 10 in a run). Press again to raise anyway.", "Selling a trophy breaks your vow to Ulm. Press again to sell anyway."], _f29)
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs28)
		J.fcall(test, ["Pantheon: the Codex, the Pantheon screen and Turkish", _f24])
		var _f30 = func():
			J.fcall(fresh, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.closeDay()
			J.fcall(ok, [(not J.t((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")))), "no oath, no forecast"])
			J.fcall(sworn, ["vesh", 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(seed_, [3.0])
			L_GamePlayer.closeDay()
			var f = L_GamePantheon.forecast()
			J.fcall(ok, [((((f.get("id") if f is Dictionary else J.g(f, "id")) == null) if J.t(((f.get("id") if f is Dictionary else J.g(f, "id")) == null)) else J.mc_includes(L_GameGateRules.OMEN_NAT, (f.get("id") if f is Dictionary else J.g(f, "id")))) if J.t((J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) if (f is Array or f is Dictionary or (f and f == f)) else f)) else (J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) if (f is Array or f is Dictionary or (f and f == f)) else f)), "foreseen"])
			J.fcall(ok, [(not J.t(L_GamePantheon.canCall("paletide"))), "not Vesh's"])
			J.fcall(ok, [L_GamePantheon.callGodOmen("longnight")])
			J.fcall(eq, [J.g(L_GamePantheon.forecast(), "id"), "longnight"])
			J.fcall(eq, [J.fcall(dev, []), L_GamePantheon.DEV_STEP, "a rank spent"])
			J.fcall(eq, [L_GamePantheon.faithRank(), 1.0])
			J.fcall(ok, [(not J.t(L_GamePantheon.callGodOmen("soulstorm"))), "once a day"])
			J.fcall(ok, [(not J.t(L_GamePantheon.wardOmen())), "once a day"])
			J.fcall(eq, [L_GamePlayer.T_("godCalls"), 1.0])
			var w0 = (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch()))
			L_GamePlayer.closeDay()
			J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), J.add(w0, 1.0), "Long Night: a watch more"])
			J.fcall(eq, [L_GameGateRules.omen(), "longnight"])
			J.fcall(ok, [J.mc_test(_RE4, J.fcall(renderAll, ["gates"]))])
			var e_2 = J.fcall(foe, [{"hp": 1000.0}])
			if e_2 is Dictionary: e_2["maxHp"] = 1000.0
			else: J.sk(e_2, "maxHp", 1000.0)
			J.fcall(arena, [[e_2]])
			L_GameGateRules.foeRise([e_2])
			J.fcall(eq, [(e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp")), J.m_round((1000.0 * J.n(L_GamePantheon.LONG_HP))), "foes 10% hardier"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (2.0 * J.n(L_GamePantheon.DEV_STEP)))
			J.sk((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "id", "soulstorm")
			J.fcall(ok, [L_GamePantheon.canWard()])
			J.fcall(ok, [L_GamePantheon.wardOmen()])
			J.fcall(eq, [J.g(L_GamePantheon.forecast(), "id"), null])
			J.fcall(eq, [J.g(L_GamePantheon.forecast(), "ward"), "soulstorm"])
			J.fcall(eq, [J.fcall(dev, []), L_GamePantheon.DEV_STEP])
			J.fcall(eq, [L_GamePlayer.T_("wards"), 1.0])
			var _o31 = L_GameData.S
			var _t32 = J.n((_o31.get("day") if _o31 is Dictionary else J.g(_o31, "day")))
			if _o31 is Dictionary: _o31["day"] = _t32 + 1.0
			else: J.sk(_o31, "day", _t32 + 1.0)
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 5.0}
			else: J.sk(L_GameData.S, "build", {"temple": 5.0})
			if L_GameData.S is Dictionary: L_GameData.S["omenCall"] = 0.0
			else: J.sk(L_GameData.S, "omenCall", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null})
			J.fcall(ok, [L_GamePantheon.freeCall()])
			J.fcall(ok, [L_GamePantheon.callGodOmen("soulstorm"), "the Temple's free call"])
			J.fcall(eq, [J.fcall(dev, []), 5.0])
			J.fcall(eq, [(L_GameData.S.get("omenCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenCall")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			var _o33 = L_GameData.S
			var _t34 = J.n((_o33.get("day") if _o33 is Dictionary else J.g(_o33, "day")))
			if _o33 is Dictionary: _o33["day"] = _t34 + 1.0
			else: J.sk(_o33, "day", _t34 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null})
			J.fcall(ok, [(not J.t(L_GamePantheon.canCall("soulstorm"))), "no rank, no free call"])
			J.fcall(sworn, ["dis", 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": "paletide"}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": "paletide"})
			J.fcall(ok, [(not J.t(L_GamePantheon.canWard())), "the Profane cannot ward"])
			var o = L_GamePantheon.callGodOmen()
			J.fcall(ok, [(J.gi(L_GameGateRules.OMENS, o) if J.t(((not (o is String and o == "paletide")) if (o is Array or o is Dictionary or (o and o == o)) else o)) else ((not (o is String and o == "paletide")) if (o is Array or o is Dictionary or (o and o == o)) else o))])
			J.fcall(eq, [J.fcall(dev, []), L_GamePantheon.DEV_STEP, "free"])
			var _o35 = L_GameData.S
			var _t36 = J.n((_o35.get("day") if _o35 is Dictionary else J.g(_o35, "day")))
			if _o35 is Dictionary: _o35["day"] = _t36 + 1.0
			else: J.sk(_o35, "day", _t36 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null})
			J.fcall(ok, [(not J.t(L_GamePantheon.canCall())), "once a week"])
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq, [J.g((g_1.get("omenNext") if g_1 is Dictionary else J.g(g_1, "omenNext")), "day"), J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "day"), "saved"])
			J.fcall(eq, [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "omenNext": {"day": 2.0, "id": "nope"}}), "omenNext"), null])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "godCalls", 20.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "f_weather"), "Weather-Maker"])
			J.fcall(invariants, ["omen calls"])
		J.fcall(test, ["Omens of the gods: a sworn necromancer sees tomorrow, calls one of their god's omens or wards it; once a day", _f30])
		var _f37 = func():
			J.fcall(sworn, ["ulm"])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "rotbloom"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "rotbloom"})
			var e_3 = J.fcall(foe, [{"hp": 1000.0}])
			J.fcall(arena, [[e_3]])
			L_GameGateRules.foeRise([e_3])
			J.fcall(ok, [(J.g((e_3.get("dots") if e_3 is Dictionary else J.g(e_3, "dots")), "blight") if J.t((e_3.get("dots") if e_3 is Dictionary else J.g(e_3, "dots"))) else (e_3.get("dots") if e_3 is Dictionary else J.g(e_3, "dots"))), "Blighted"])
			L_GameRuns.hurtFoe(e_3, 1000000.0)
			J.fcall(eq, [(e_3.get("cd") if e_3 is Dictionary else J.g(e_3, "cd")), "rot", "the body rots"])
			J.fcall(sworn, ["choir"])
			J.fcall(mkMinion, [{"lvl": 60.0}])
			L_GamePlayer.syncArmy()
			var a0_1 = J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "atk")
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "choirnight"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "choirnight"})
			L_GamePlayer.syncArmy()
			J.fcall(near, [J.div(J.n(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "atk")), J.n(a0_1)), L_GamePantheon.CHOIR_NIGHT, 0.02, "minions +15%"])
			var b_2 = J.fcall(foe, [{"hp": 1000000.0, "boss": true, "abil": "sunder", "rankI": 2.0}])
			J.fcall(arena, [[b_2]])
			if b_2 is Dictionary: b_2["abilT"] = 3.0
			else: J.sk(b_2, "abilT", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence", 0.0)
			L_GameGateRules.roomStart([b_2])
			J.fcall(ok, [J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 0.0), "silenced"])
			J.fcall(eq, [(b_2.get("abilT") if b_2 is Dictionary else J.g(b_2, "abilT")), 4.0, "the boss waits a turn"])
		J.fcall(test, ["Omens of the gods: Rot Bloom blights every foe, Choir Night silences the room and lifts the minions", _f37])
		var _f38 = func():
			J.fcall(sworn, ["hon"])
			var m_3 = J.fcall(mkMinion, [{"lvl": 10.0}])
			var s0 = L_GameRuns.shatterOdds(m_3)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 3.0}
			else: J.sk(L_GameData.S, "build", {"temple": 3.0})
			J.fcall(eq, [L_GameRuns.shatterOdds(m_3), (J.n(s0) - J.n(L_GamePantheon.HOSPICE_SHATTER)), "Hospice"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "pantheon"
			else: J.sk(L_UiIcons.ui, "tab", "pantheon")
			J.fcall(ok, [J.mc_test(_RE5, J.fcall(renderAll, ["chapel"])), "the chapel on the Pantheon"])
			J.fcall(sworn, ["vesh"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 3.0, "embalm": 1.0}
			else: J.sk(L_GameData.S, "build", {"temple": 3.0, "embalm": 1.0})
			J.fcall(ok, [J.gt(L_GameTown2.embDays(1.0), 1000.0), "Ice House"])
			J.fcall(sworn, ["ulm"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 3.0}
			else: J.sk(L_GameData.S, "build", {"temple": 3.0})
			var _f39 = func(x = null):
				var _f40 = func(n_2 = null):
					return J.gt(n_2, 1.0)
				return (J.mc_some(J.call_static("Object", "values", [(x.get("parts") if x is Dictionary else J.g(x, "parts"))]), _f40) if J.t((x.get("parts") if x is Dictionary else J.g(x, "parts"))) else (x.get("parts") if x is Dictionary else J.g(x, "parts")))
			var B = J.mc_find(J.call_static("Object", "values", [L_GameBrew.BREWS]), _f39)
			var P_ = L_GamePantheon.granary(B)
			var _f41 = func(a_1 = null, n_3 = null):
				return J.add(a_1, n_3)
			var _f42 = func(a_2 = null, n_4 = null):
				return J.add(a_2, n_4)
			J.fcall(eq, [J.mc_reduce(J.call_static("Object", "values", [P_]), _f41, 0.0), (J.n(J.mc_reduce(J.call_static("Object", "values", [(B.get("parts") if B is Dictionary else J.g(B, "parts"))]), _f42, 0.0)) - 1.0), "Granary"])
			var c_2 = {"k": "min", "st": 1.0}
			var p1 = J.g(L_GameBrew.commPay(c_2), "g")
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "hon")
			J.fcall(eq, [J.m_round((J.n(J.g(L_GameBrew.commPay(c_2), "g")) * J.n(L_GamePantheon.ULM_COMM))), p1, "Ulm: commissions +20%"])
			J.fcall(sworn, ["choir"])
			var e_4 = {"hs": 0.0}
			var h0_1 = L_GamePhasesTown.headCost(e_4)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 3.0}
			else: J.sk(L_GameData.S, "build", {"temple": 3.0})
			J.fcall(eq, [L_GamePhasesTown.headCost(e_4), J.m_round((J.n(h0_1) * J.n(L_GamePantheon.BELL_CHOIR))), "Bell Choir"])
			var k0 = L_GameTown2.siegePayK()
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "hon")
			J.fcall(near, [(J.n(L_GameTown2.siegePayK()) * J.n(L_GamePantheon.CHOIR_PAY)), k0, 1.0e-9, "the Choir: sieges pay more"])
			J.fcall(sworn, ["dis", 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 3.0}
			else: J.sk(L_GameData.S, "build", {"temple": 3.0})
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", 50.0)
			L_GamePantheon.faithDawn()
			J.fcall(eq, [J.fcall(dev, []), (50.0 - J.div(J.n(L_GamePantheon.PROFANE_DECAY), 2.0)), "Black Chapel"])
			J.fcall(eq, [L_GamePantheon.dreadRest(), J.add(L_GameDread.DREAD_REST, L_GamePantheon.PROFANE_DREAD)])
			J.fcall(sworn, ["hon"])
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			var so = L_GamePhasesTown.siegeOpen
			var _f43 = func():
				return true
			L_GamePhasesTown.siegeOpen = _f43
			var _xs44 = J.exc_save()
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 60.0
			else: J.sk(L_GameData.S, "dread", 60.0)
			pass
			if J.exc == null:
				L_GamePantheon.godDreadDawn()
				pass
				if J.exc == null:
					J.fcall(eq, [(L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")), (60.0 - J.n(L_GamePantheon.MORROW_DREAD)), "Morrow eases the dread"])
					pass
			L_GamePhasesTown.siegeOpen = so
			J.exc_restore(_xs44)
			J.fcall(ok, [J.mc_test(_RE6, L_GamePantheon.captainLine())])
			J.fcall(sworn, ["vesh"])
			var w = [J.fcall(foe, []), J.fcall(foe, [])]
			J.fcall(arena, [w])
			L_GamePantheon.godSiegeWave(w, {"room": 2.0})
			var _f45 = func(x_1 = null):
				return J.ge((x_1.get("stun") if x_1 is Dictionary else J.g(x_1, "stun")), 1.0)
			J.fcall(ok, [J.mc_every(w, _f45), "the third wave frozen"])
			var w2 = [J.fcall(foe, [])]
			L_GamePantheon.godSiegeWave(w2, {"room": 1.0})
			J.fcall(ok, [(not J.t(J.g((w2[0] if w2 is Array and w2.size() > 0 else J.gi(w2, 0.0)), "stun")))])
		J.fcall(test, ["The Temple's chapels and the town: each god changes something at home", _f38])
		var _f46 = func():
			J.fcall(sworn, ["choir", 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": "bloodmoon"}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": "bloodmoon"})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "pantheon"
			else: J.sk(L_UiIcons.ui, "tab", "pantheon")
			var h_1 = J.fcall(renderAll, ["calls"])
			var _t47 = J.mc_test(_RE7, h_1)
			var _t48 = (J.mc_test(_RE8, h_1) if (_t47 is Array or _t47 is Dictionary or (_t47 and _t47 == _t47)) else _t47)
			J.fcall(ok, [(J.mc_test(_RE9, h_1) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)])
			J.fcall(ok, [J.mc_includes(h_1, "Blood Moon")])
			J.mcall(L_UiInput.ACTIONS, "gcall", ["choirnight"])
			J.fcall(eq, [J.g(L_GamePantheon.forecast(), "id"), "choirnight"])
			var o_1 = J.fcall(cdx, ["omens"])
			var _t49 = J.mc_includes(o_1, "Choir Night")
			J.fcall(ok, [(J.mc_includes(o_1, "ward off") if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)])
			J.fcall(ok, [J.mc_includes(J.fcall(cdx, ["faith"]), "Bell Choir")])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs50 = J.exc_save()
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "ulm")
			var _f51 = func(s_1 = null):
				var _t52 = (not J.eq(L_UiView.trText(s_1), s_1))
				return J.fcall(ok, [((not J.mc_test(_RE10, L_UiView.trText(s_1))) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52), J.mc_slice(s_1, 0.0, 50.0)])
			J.mc_forEach([J.g((L_GameGateRules.OMENS.get("longnight") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "longnight")), "name"), J.g((L_GameGateRules.OMENS.get("rotbloom") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "rotbloom")), "desc"), J.g((L_GameGateRules.OMENS.get("choirnight") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "choirnight")), "desc"), ((J.s(J.g((L_GamePantheon.CHAPELS.get("vesh") if L_GamePantheon.CHAPELS is Dictionary else J.g(L_GamePantheon.CHAPELS, "vesh")), "name")) + ": ") + J.s(J.g((L_GamePantheon.CHAPELS.get("vesh") if L_GamePantheon.CHAPELS is Dictionary else J.g(L_GamePantheon.CHAPELS, "vesh")), "d"))), (L_GamePantheon.GOD_TOWN.get("dis") if L_GamePantheon.GOD_TOWN is Dictionary else J.g(L_GamePantheon.GOD_TOWN, "dis")), "Tomorrow: Rot Bloom (foreseen by Ulm).", "Day 4 begins. You have 3 watches. Vesh shows you tomorrow: Long Night.", ("Siege, wave 3 of 3. The Inquisitor Captain comes through the smoke." + J.s(L_GamePantheon.captainLine())), "Call Rot Bloom · 100 devotion", "Ward it off · 100 devotion", "Your god calls tomorrow's omen: Choir Night.", "Vesh breathes on the third wave. It stands frozen for a turn."], _f51)
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs50)
		J.fcall(test, ["Omens of the gods: the Pantheon screen, the Codex and Turkish", _f46])
		var _f53 = func():
			J.call_static("Object", "assign", [L_GamePantheon.DEED_K, K0])
			J.fcall(sworn, ["choir"])
			J.call_static("Object", "assign", [L_GamePantheon.DEED_K, K0])
			L_GamePantheon.deed("choir", 10.0)
			J.fcall(near, [J.fcall(dev, []), ((10.0 * J.n((K0.get("choir") if K0 is Dictionary else J.g(K0, "choir")))) * J.n(L_GameTown2.templeDev())), 0.000001])
			J.call_static("Object", "assign", [L_GamePantheon.DEED_K, K0])
		J.fcall(test, ["Pantheon: each god's pace (DEED_K) scales its deeds", _f53])
	J.fcall(_f1, [])
	var _f54 = func():
		var _d55 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d55.get("test") if _d55 is Dictionary else J.g(_d55, "test"))
		var ok_1 = (_d55.get("ok") if _d55 is Dictionary else J.g(_d55, "ok"))
		var eq_1 = (_d55.get("eq") if _d55 is Dictionary else J.g(_d55, "eq"))
		var near_1 = (_d55.get("near") if _d55 is Dictionary else J.g(_d55, "near"))
		var fresh_1 = (_d55.get("fresh") if _d55 is Dictionary else J.g(_d55, "fresh"))
		var mkMinion_1 = (_d55.get("mkMinion") if _d55 is Dictionary else J.g(_d55, "mkMinion"))
		var fix_1 = (_d55.get("fix") if _d55 is Dictionary else J.g(_d55, "fix"))
		var _f56 = func(id_1 = null, rank_1 = null):
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": id_1, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": (J.bor(rank_1, 0.0) * J.n(L_GamePantheon.DEV_STEP)), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": id_1, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dev": (J.bor(rank_1, 0.0) * J.n(L_GamePantheon.DEV_STEP)), "dd": 0.0, "dday": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "vb": 0.0, "cv": 0.0})
		var sworn_1 = _f56
		var dev_1 = [null]
		var _f57 = func():
			return (J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev") if J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))) else 0.0)
		dev_1[0] = _f57
		var _f58 = func():
			var _f59 = func():
				J.fcall(fresh_1, [])
				var SYS = J.call_static("Object", "keys", [L_GamePantheon.DEEDS_SPOKE])
				J.fcall(eq_1, [(float(SYS.size()) if SYS is Array else J.length_(SYS)), 7.0])
				for g_2 in J.iter(L_GamePantheon.GODS):
					for s_2 in J.iter(SYS):
						var R = J.gi(J.gi(L_GamePantheon.DEEDS_SPOKE, s_2), g_2)
						var _t60 = (J.gt((R[1] if R is Array and R.size() > 1 else J.gi(R, 1.0)), 0.0) if J.t(((R[0] if R is Array and R.size() > 0 else J.gi(R, 0.0)) if (R is Array or R is Dictionary or (R and R == R)) else R)) else ((R[0] if R is Array and R.size() > 0 else J.gi(R, 0.0)) if (R is Array or R is Dictionary or (R and R == R)) else R))
						J.fcall(ok_1, [((R[2] if R is Array and R.size() > 2 else J.gi(R, 2.0)) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60), ((J.s(s_2) + "/") + J.s(g_2))])
						J.fcall(sworn_1, [g_2, 0.0])
						var d0 = J.fcall(dev_1[0], [])
						var p = L_GamePantheon.deedAt(s_2, (R[0] if R is Array and R.size() > 0 else J.gi(R, 0.0)))
						J.fcall(near_1, [(J.n(J.fcall(dev_1[0], [])) - J.n(d0)), ((((J.n((R[1] if R is Array and R.size() > 1 else J.gi(R, 1.0))) * J.n(J.gi(L_GamePantheon.DEED_K, g_2))) * J.n(L_GameTown2.templeDev())) * J.n(L_GameCollection.inscFaith())) * J.n(L_GameWx.wxDeed(g_2))), 1.0e-9, ((J.s(s_2) + "/") + J.s(g_2))])
						J.fcall(ok_1, [J.gt(p, 0.0)])
						for h_2 in J.iter(L_GamePantheon.GODS):
							if J.eq(h_2, g_2):
								continue
								pass
							var E_ = J.gi(J.gi(J.gi(L_GamePantheon.DEEDS_SPOKE, s_2), h_2), 0.0)
							if J.eq(E_, (R[0] if R is Array and R.size() > 0 else J.gi(R, 0.0))):
								continue
								pass
							var d1_1 = J.fcall(dev_1[0], [])
							L_GamePantheon.deedAt(s_2, E_)
							J.fcall(eq_1, [J.fcall(dev_1[0], []), d1_1, (((((J.s(s_2) + ": ") + J.s(h_2)) + "'s deed is not ") + J.s(g_2)) + "'s")])
							pass
						pass
					pass
				J.fcall(sworn_1, ["ulm", 0.0])
				var a_3 = J.fcall(dev_1[0], [])
				L_GamePantheon.deedAt("workshop", "sew", 6.0)
				J.fcall(near_1, [(J.n(J.fcall(dev_1[0], [])) - J.n(a_3)), ((((6.0 * J.n((L_GamePantheon.DEED_K.get("ulm") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "ulm")))) * J.n(L_GameTown2.templeDev())) * J.n(L_GameCollection.inscFaith())) * J.n(L_GameWx.wxDeed("ulm"))), 1.0e-9, "a deed per trophy"])
			var _f61 = func():
				J.fcall(fresh_1, [])
				J.del(L_GameData.S, "faith")
				for s_3 in J.keys(L_GamePantheon.DEEDS_SPOKE):
					for g_3 in J.iter(L_GamePantheon.GODS):
						J.fcall(eq_1, [L_GamePantheon.deedAt(s_3, J.gi(J.gi(J.gi(L_GamePantheon.DEEDS_SPOKE, s_3), g_3), 0.0)), 0.0])
						pass
					pass
				J.fcall(eq_1, [L_GamePantheon.godPartK(), 0.0])
				J.fcall(eq_1, [L_GamePantheon.godGarden(), 0.0])
				J.fcall(eq_1, [L_GamePantheon.godHouse(), L_GamePit.PIT_HOUSE])
				J.fcall(eq_1, [L_GamePantheon.godNemTro(), 1.0])
				J.fcall(eq_1, [L_GamePantheon.godLineTr(), 1.0])
				J.fcall(ok_1, [(not J.t(L_GamePantheon.godVaultFreeze()))])
				J.fcall(ok_1, [(not J.t(L_GamePantheon.godExpSave()))])
				J.fcall(eq_1, [L_GamePantheon.vowSpoke("raise"), false])
				J.fcall(sworn_1, ["ulm", 5.0])
				L_GamePantheon.GODS_REACH_ON = false
				var _xs62 = J.exc_save()
				J.fcall(eq_1, [L_GamePantheon.godPartK(), 0.0])
				pass
				if J.exc == null:
					J.fcall(eq_1, [L_GamePantheon.deedAt("workshop", "sew"), 0.0])
					pass
				L_GamePantheon.GODS_REACH_ON = true
				J.exc_restore(_xs62)
				J.fcall(eq_1, [L_GamePantheon.godPartK(), (-1.0)])
			return J.fcall(J.get_global("steps"), [["every cell of the deed table fires for its god only, at its points times the god's pace", _f59], ["with no oath, or the switch off, nothing fires", _f61]])
		J.fcall(test_1, ["Gods reach: every cell of the deed table fires for its god only, at its points times the god's pace; with no oath, or the switch off, nothing fires", _f58])
		var _f63 = func():
			var _f64 = func():
				J.fcall(fresh_1, [])
				J.fcall(sworn_1, ["ulm", 2.0])
				J.fcall(eq_1, [L_GamePantheon.godPartK(), 0.0])
				J.fcall(sworn_1, ["ulm", 3.0])
				J.fcall(eq_1, [L_GamePantheon.godPartK(), (-1.0)])
				J.fcall(eq_1, [L_GamePantheon.godGarden(), 0.0])
				J.fcall(sworn_1, ["ulm", 5.0])
				J.fcall(eq_1, [L_GamePantheon.godGarden(), 1.0])
				J.fcall(sworn_1, ["vesh", 5.0])
				J.fcall(eq_1, [L_GamePantheon.godPartK(), 0.0])
				J.fcall(ok_1, [L_GamePantheon.godVaultFreeze()])
				J.fcall(eq_1, [L_GamePantheon.godLineTr(), 2.0])
				J.fcall(sworn_1, ["vesh", 2.0])
				J.fcall(ok_1, [(not J.t(L_GamePantheon.godVaultFreeze()))])
				J.fcall(sworn_1, ["dis", 3.0])
				J.fcall(eq_1, [L_GamePantheon.godNemTro(), 1.5])
				J.fcall(eq_1, [L_GamePantheon.godHouse(), L_GamePit.PIT_HOUSE])
				J.fcall(sworn_1, ["dis", 5.0])
				J.fcall(eq_1, [L_GamePantheon.godHouse(), 0.0])
				J.fcall(near_1, [L_GamePit.pitPay(100.0, 0.5), 200.0, 1.0e-9])
				J.fcall(sworn_1, ["choir", 3.0])
				var m_4 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
				J.fcall(eq_1, [L_GamePantheon.godPitNamed(m_4), (1.1 if J.t(L_GamePantheon.named(m_4)) else 1.0)])
				if m_4 is Dictionary: m_4["stage"] = 2.0
				else: J.sk(m_4, "stage", 2.0)
				J.fcall(eq_1, [L_GamePantheon.godPitNamed(m_4), 1.1])
				J.fcall(sworn_1, ["choir", 5.0])
				if L_GameData.S is Dictionary: L_GameData.S["lines"] = {"Tunnel Rat": [{"n": "Old Bob", "d": 1.0, "st": 2.0}, {"n": "Plain", "d": 1.0, "st": 2.0}]}
				else: J.sk(L_GameData.S, "lines", {"Tunnel Rat": [{"n": "Old Bob", "d": 1.0, "st": 2.0}, {"n": "Plain", "d": 1.0, "st": 2.0}]})
				if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = [{"name": "Old Bob", "role": "striker", "day": 1.0}]
				else: J.sk(L_GameData.S, "nameLines", [{"name": "Old Bob", "role": "striker", "day": 1.0}])
				J.fcall(eq_1, [L_GameLines.lineN("Tunnel Rat"), 3.0])
				J.fcall(sworn_1, ["choir", 4.0])
				J.fcall(eq_1, [L_GameLines.lineN("Tunnel Rat"), 2.0])
				J.fcall(sworn_1, ["hon", 5.0])
				var n_5 = {"k": 4.0, "wk": 0.0}
				L_GamePantheon.godNemHalf(n_5)
				J.fcall(eq_1, [(n_5.get("hm") if n_5 is Dictionary else J.g(n_5, "hm")), 1.0])
				J.fcall(eq_1, [L_GameNemesis.nemUp(n_5), 2.0])
				J.fcall(sworn_1, ["hon", 4.0])
				var n2 = {"k": 4.0, "wk": 0.0}
				L_GamePantheon.godNemHalf(n2)
				J.fcall(ok_1, [(not J.t((n2.get("hm") if n2 is Dictionary else J.g(n2, "hm"))))])
				J.fcall(sworn_1, ["hon", 3.0])
				J.fcall(ok_1, [L_GamePantheon.godExpSave(), "once a week"])
				J.fcall(ok_1, [(not J.t(L_GamePantheon.godExpSave()))])
				var _o65 = L_GameData.S
				var _t66 = J.add((_o65.get("day") if _o65 is Dictionary else J.g(_o65, "day")), 7.0)
				if _o65 is Dictionary: _o65["day"] = _t66
				else: J.sk(_o65, "day", _t66)
				J.fcall(ok_1, [L_GamePantheon.godExpSave()])
			var _f67 = func():
				J.fcall(fresh_1, [])
				var _f68 = func():
					return [{"n": "R", "kind": "Tunnel Rat", "role": "striker", "hp": 100.0, "maxHp": 100.0, "atk": 5.0, "side": "f", "j": 0.0}]
				var party = _f68
				var post = {"nick": "P", "uid": 1.0, "role": "vanguard", "maxHp": 50.0, "atk": 1.0}
				J.fcall(sworn_1, ["vesh", 3.0])
				var r_1 = L_GameCrypt.crSim([{"t": "vault", "tr": [], "posts": [post]}], J.fcall(party, []), false, 1.0)
				var _f69 = func(l = null):
					return J.mc_test(_RE11, (l[1] if l is Array and l.size() > 1 else J.gi(l, 1.0)))
				J.fcall(ok_1, [J.mc_some((r_1.get("lines") if r_1 is Dictionary else J.g(r_1, "lines")), _f69)])
				J.fcall(sworn_1, ["vesh", 2.0])
				r_1 = L_GameCrypt.crSim([{"t": "vault", "tr": [], "posts": [post]}], J.fcall(party, []), false, 1.0)
				var _f70 = func(l_1 = null):
					return J.mc_test(_RE11, (l_1[1] if l_1 is Array and l_1.size() > 1 else J.gi(l_1, 1.0)))
				J.fcall(ok_1, [(not J.mc_some((r_1.get("lines") if r_1 is Dictionary else J.g(r_1, "lines")), _f70))])
			return J.fcall(J.get_global("steps"), [["the second lines hold only at their rank, for their god", _f64], ["Vesh freezes the vault's first intruder; the crypt as before without her", _f67]])
		J.fcall(test_1, ["Gods reach: the second lines hold only at their rank, for their god; Vesh freezes the vault's first intruder; the crypt as before without her", _f63])
		var _f71 = func():
			var _f72 = func():
				J.fcall(fresh_1, [])
				J.fcall(sworn_1, ["hon", 3.0])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var i_2 = 0.0
				var _first73 = true
				while true:
					if not _first73:
						i_2 = J.n(i_2) + 1.0
						pass
					_first73 = false
					if not (J.lt(i_2, L_GamePantheon.MORROW_RAISE)):
						break
					J.fcall(eq_1, [L_GamePantheon.vowSpoke("raise"), false])
					pass
				J.fcall(eq_1, [L_GamePantheon.vowSpoke("raise"), true, "the eleventh"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "vb"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				J.fcall(ok_1, [J.lt(J.fcall(dev_1[0], []), (3.0 * J.n(L_GamePantheon.DEV_STEP)))])
				var _o74 = L_GameData.S
				var _t75 = J.n((_o74.get("day") if _o74 is Dictionary else J.g(_o74, "day")))
				if _o74 is Dictionary: _o74["day"] = _t75 + 1.0
				else: J.sk(_o74, "day", _t75 + 1.0)
				J.fcall(eq_1, [L_GamePantheon.vowSpoke("raise"), false, "a new day, a new count"])
				J.fcall(fresh_1, [])
				J.fcall(sworn_1, ["dis", 3.0])
				J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "rd", (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")))
				var d0_1 = J.fcall(dev_1[0], [])
				L_GamePantheon.faithDawn()
				J.fcall(near_1, [(J.n(d0_1) - J.n(J.fcall(dev_1[0], []))), (J.n(L_GamePantheon.profDecay()) * 2.0), 1.0e-9])
				var _o76 = L_GameData.S
				var _t77 = J.n((_o76.get("runs") if _o76 is Dictionary else J.g(_o76, "runs")))
				if _o76 is Dictionary: _o76["runs"] = _t77 + 1.0
				else: J.sk(_o76, "runs", _t77 + 1.0)
				var d1_2 = J.fcall(dev_1[0], [])
				L_GamePantheon.faithDawn()
				J.fcall(near_1, [(J.n(d1_2) - J.n(J.fcall(dev_1[0], []))), L_GamePantheon.profDecay(), 1.0e-9])
				var o_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_1, [J.g((o_2.get("faith") if o_2 is Dictionary else J.g(o_2, "faith")), "rd"), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs"))])
			var _f78 = func():
				J.fcall(fresh_1, [])
				for g_4 in J.iter(L_GamePantheon.GODS):
					var h_3 = L_GamePantheon.godsReachHTML(g_4)
					for s_4 in J.keys(L_GamePantheon.DEEDS_SPOKE):
						J.fcall(ok_1, [J.mc_includes(h_3, J.gi(J.gi(J.gi(L_GamePantheon.DEEDS_SPOKE, s_4), g_4), 2.0)), ((J.s(g_4) + " ") + J.s(s_4))])
						pass
					var _t79 = J.mc_includes(h_3, J.gi(J.gi(L_GamePantheon.BOONS2, g_4), 1.0))
					J.fcall(ok_1, [(J.mc_includes(h_3, J.gi(J.gi(L_GamePantheon.BOONS2, g_4), 3.0)) if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else _t79)])
					pass
				var c_3 = L_GamePantheon.godsReachCx()
				var _t80 = J.mc_test(_RE12, c_3)
				J.fcall(ok_1, [(J.mc_test(_RE13, c_3) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)])
			var _f81 = func():
				J.fcall(fresh_1, [30.0])
				J.fcall(sworn_1, ["ulm", 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"workshop": 1.0}])
				else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"workshop": 1.0}]))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if J.t(L_GameWorkshop.consOpen()):
					J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", L_GameWorkshop.partTrophies())
					var d0_2 = J.fcall(dev_1[0], [])
					J.fcall(ok_1, [L_GameWorkshop.sewPart("Tunnel Rat")])
					J.fcall(near_1, [(J.n(J.fcall(dev_1[0], [])) - J.n(d0_2)), ((((J.n(L_GameWorkshop.partTrophies()) * J.n((L_GamePantheon.DEED_K.get("ulm") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "ulm")))) * J.n(L_GameTown2.templeDev())) * J.n(L_GameCollection.inscFaith())) * J.n(L_GameWx.wxDeed("ulm"))), 1.0e-9, "Ulm: one a trophy"])
					pass
				if (not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")):
					L_GameResearch.RESEARCH_ON = true
					J.fcall(sworn_1, ["hon", 0.0])
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
					else: J.sk(L_GameData.S, "mode", "town")
					var _f82 = func(x_2 = null):
						return (J.eq(J.g(J.gi(L_GameResearch.RS_NODE, x_2), "t"), 1.0) if J.t(J.eq(J.g(J.gi(L_GameResearch.RS_NODE, x_2), "br"), "anatomy")) else J.eq(J.g(J.gi(L_GameResearch.RS_NODE, x_2), "br"), "anatomy"))
					var id_2 = J.mc_find(L_GameResearch.RS_IDS, _f82)
					if L_GameData.S is Dictionary: L_GameData.S["rp"] = 999.0
					else: J.sk(L_GameData.S, "rp", 999.0)
					var d0_3 = J.fcall(dev_1[0], [])
					J.fcall(ok_1, [L_GameResearch.rsLearn(id_2)])
					J.fcall(ok_1, [J.gt(J.fcall(dev_1[0], []), d0_3), "Anatomy for Morrow"])
					pass
			return J.fcall(J.get_global("steps"), [["Morrow counts the garden's and the Pit's raises toward the ten; the Profane fades twice on a day in town", _f72], ["the Temple card and the Codex show every god's deed in every spoke", _f78], ["the hooks fire in play (a sewn part, a repair, a research node, a Pit bet)", _f81]])
		J.fcall(test_1, ["Gods reach: Morrow counts the garden's and the Pit's raises toward the ten; the Profane fades twice on a day in town (and 2 more)", _f71])
	J.fcall(_f54, [])
	var _f83 = func():
		var _d84 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d84.get("test") if _d84 is Dictionary else J.g(_d84, "test"))
		var ok_2 = (_d84.get("ok") if _d84 is Dictionary else J.g(_d84, "ok"))
		var eq_2 = (_d84.get("eq") if _d84 is Dictionary else J.g(_d84, "eq"))
		var fresh_2 = (_d84.get("fresh") if _d84 is Dictionary else J.g(_d84, "fresh"))
		var arena_1 = (_d84.get("arena") if _d84 is Dictionary else J.g(_d84, "arena"))
		var foe_1 = (_d84.get("foe") if _d84 is Dictionary else J.g(_d84, "foe"))
		var renderAll_1 = (_d84.get("renderAll") if _d84 is Dictionary else J.g(_d84, "renderAll"))
		var invariants_1 = (_d84.get("invariants") if _d84 is Dictionary else J.g(_d84, "invariants"))
		var canon = (_d84.get("canon") if _d84 is Dictionary else J.g(_d84, "canon"))
		var _f85 = func(s_5 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs86 = J.exc_save()
			var _rv87 = L_UiView.trText(s_5)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv87
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs86)
		var tr = _f85
		var _f88 = func(lv = null):
			J.fcall(fresh_2, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl")
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named")
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP")
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun")
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = L_GameDread.DREAD_START
			else: J.sk(L_GameData.S, "dread", L_GameDread.DREAD_START)
		var base_1 = _f88
		var _f89 = func():
			return {"room": 0.0, "log": [], "events": [], "enemies": []}
		var rm = _f89
		var _f90 = func(nick_ = null):
			var _o91 = L_GameData.S
			var _t92 = J.n((_o91.get("uid") if _o91 is Dictionary else J.g(_o91, "uid")))
			if _o91 is Dictionary: _o91["uid"] = _t92 + 1.0
			else: J.sk(_o91, "uid", _t92 + 1.0)
			return {"uid": (_t92 + 1.0), "nick": nick_, "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 3.0, "xp": 0.0, "hf": 1.0, "af": 1.0, "hp": 10.0, "maxHp": 10.0, "atk": 2.0, "traits": [], "stage": 0.0}
		var res = _f90
		var _f93 = func():
			J.fcall(base_1, [])
			J.fcall(eq_2, [J.g(L_GamePhyl.corrBand(), "name"), "Clean"])
			L_GamePhyl.corrAdd(500.0)
			J.fcall(eq_2, [L_GamePhyl.corr(), 100.0])
			J.fcall(eq_2, [J.g(L_GamePhyl.corrBand(), "name"), "Named"])
			L_GamePhyl.corrAdd((-500.0))
			J.fcall(eq_2, [L_GamePhyl.corr(), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 24.0)
			L_GamePhyl.corrAdd(1.0, "a test")
			var _f94 = func(n_6 = null):
				return J.mc_test(_RE14, (n_6.get("m") if n_6 is Dictionary else J.g(n_6, "m")))
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f94), "announced"])
			var _f95 = func(b_3 = null):
				return (b_3.get("min") if b_3 is Dictionary else J.g(b_3, "min"))
			J.fcall(eq_2, [J.mc_join(J.mc_map(L_GamePhyl.CORR_BANDS, _f95)), "0,25,50,75,100"])
			L_GamePhyl.PHYL_ON = false
			var _xs96 = J.exc_save()
			J.fcall(eq_2, [L_GamePhyl.corrAdd(10.0), 0.0])
			pass
			if J.exc == null:
				J.fcall(eq_2, [L_GamePhyl.corr(), 0.0, "reads 0 while off"])
				pass
				if J.exc == null:
					J.fcall(ok_2, [(not J.t(L_GamePhyl.phylCan()))])
					pass
			L_GamePhyl.PHYL_ON = true
			J.exc_restore(_xs96)
		J.fcall(test_2, ["Corruption: clamped to 0..100, five bands, a new band is announced; nothing moves while it is off", _f93])
		var _f97 = func():
			J.fcall(base_1, [])
			L_GamePhyl.corrRaised({"boss": true})
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.CORR_BOSS])
			L_GamePhyl.corrRaised({"boss": false})
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.CORR_BOSS, "an ordinary raise adds nothing"])
			J.fcall(eq_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "but counts as raising today"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
			L_GamePhyl.corrSkill("blast")
			L_GamePhyl.corrSkill("reap")
			L_GamePhyl.corrSkill("spear")
			J.fcall(eq_2, [L_GamePhyl.corr(), 0.4])
			L_GamePhyl.corrExec()
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.CORR_DARK_DAY, "the order, up to the cap"])
			var i_3 = 0.0
			var _first98 = true
			while true:
				if not _first98:
					i_3 = J.n(i_3) + 1.0
					pass
				_first98 = false
				if not (J.lt(i_3, 20.0)):
					break
				L_GamePhyl.corrSkill("reap")
				pass
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.CORR_DARK_DAY, "at most the cap a day"])
			var _o99 = L_GameData.S
			var _t100 = J.n((_o99.get("day") if _o99 is Dictionary else J.g(_o99, "day")))
			if _o99 is Dictionary: _o99["day"] = _t100 + 1.0
			else: J.sk(_o99, "day", _t100 + 1.0)
			L_GamePhyl.corrSkill("reap")
			J.fcall(eq_2, [L_GamePhyl.corr(), J.add(L_GamePhyl.CORR_DARK_DAY, L_GamePhyl.CORR_DARK), "a new day"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
			L_GamePhyl.corrAltar()
			L_GamePhyl.corrEternal()
			L_GamePhyl.corrRaid()
			J.fcall(eq_2, [L_GamePhyl.corr(), J.add(J.add(L_GamePhyl.CORR_ALTAR, L_GamePhyl.CORR_ETERNAL), L_GamePhyl.CORR_RAID)])
			J.fcall(ok_2, [J.mc_test(_RE15, "function tryRaise(id,salt,bench){   // bench: raise to the Reserve, only when the army is full and the Reserve has room\n  if(S.mode!=='raise') return;\n  const r=S.run, P=S.player, c=r.corpses.find(x=>x.id===id); if(!c||c.tried) return;\n  r.events=[];\n  if(soulBound(c)){ r.events.push({m:c.name+'\\'s soul is already bound to you.',c:'bad'}); return; }\n  if(quietLocked()){ r.events.push({m:'The Ledger is quiet. Nothing rises until your first gate clear of this cycle.',c:'bad'}); return; }   /* the Quiet Valley (game-abbey.js) */\n  const toRes=!!bench&&armyUsed()>=slots()&&reserveRoom();\n  if(armyUsed()>=slots()&&!toRes){ r.events.push({m:'Your army is full. Release someone first.',c:'bad'}); return; }\n  if(c.boss&&pactOn('deaf')&&!((r.souls||0)>0)){ r.events.push({m:'Deaf Graves: a boss\\'s body needs a Soul to answer. You have none.',c:'bad'}); return; }   /* the Pact of Deaf Graves */\n  const cost=raiseCost(c);\n  if(P.mana<cost){ r.events.push({m:'Not enough mana. You need '+cost+'.',c:'bad'}); return; }\n  const salted=!!(salt&&S.salts>0);\n  P.mana-=cost; c.tried=true; if(salted) S.salts--; if(c.boss&&pactOn('deaf')) r.souls--;\n  if(Math.random()*100<(salted?saltChance(c):raiseChance(c))){\n    const m={uid:++S.uid,armed:!!c.armed,eq:c.armed?{weapon:null,armor:null,relic:null}:null,nick:c.mem&&!S.army.concat(S.reserve).some(x=>x.nick===c.mem)?c.mem:freeNick(),name:c.name,kind:c.base,role:c.role,rankI:c.rankI,lvl:c.lvl,xp:0,boss:c.boss,elite:c.elite,hf:c.hf,af:c.af,tw:c.tw,hp:1,maxHp:null,atk:0};\n    if(hasFlag('bindsouls')) m.lvl=Math.min(S.player.lvl+2,m.lvl+2);\n    if(hasMod('mastery','a')) m.lvl=Math.max(m.lvl,Math.min(S.player.lvl+2,m.lvl+GRAVECALLER));   // Gravecaller\n    { const ml=masteryLv(c.base); if(ml) m.lvl=Math.max(m.lvl,Math.min(S.player.lvl+2,m.lvl+ml)); }   // a Ledgered kind rises higher, never past your level + 2\n    m.lvl0=m.lvl; m.stage=0; m.traits=[nemTrait(c)||(c.cd&&CORPSE_CONDS[c.cd]?CORPSE_CONDS[c.cd].trait:rollTrait([]))]; if(c.avg){ tally('avengedRaised'); deedAt('nem','raised'); } cantorStage(c,m); if(c.boss) m.traits.push(rollTrait(m.traits)); if(c.cd&&CORPSE_CONDS[c.cd]) m.cd=c.cd; if(c.recl){ m.recl=1; tally('reclaimed'); }   // bosses rise with two traits; how the body died replaces the random one\n    if(c.aff&&c.aff.length){ const t=AFFIX[pick(c.aff)].trait; if(!m.traits.includes(t)) m.traits.push(t); }   // an elite keeps one of its affixes\n    { const ct=carryTrait(m); if(ct) r.events.push({m:m.nick+' rises with the trait you carried: '+TRAITS[ct].name+'.',c:'ok'}); }   /* a carried trait (game-asc.js) */\n    { const li=lineRise(m); if(li) r.events.push({m:m.nick+' rises from a line of '+li.n+(li.t?', with an ancestor\\'s '+TRAITS[li.t].name:'')+'.',c:'ok'}); }   /* bloodlines (game-lines.js) */\n    gardenRise(m); wxRaised(); stRaise(m,c,r);   /* the story begins (game-story.js) */   /* the grave garden (game-garden.js); blood rain (game-wx.js) */\n    if(rollCommand(m)) tally('commanders');\n    syncMinion(m); m.hp=m.maxHp; if(toRes){ S.reserve.push(m); c.res=1; } else S.army.push(m); r.raised++; faithRaised(c); if(faithOf()==='hon'&&r.raised>MORROW_RAISE) vowBreak('hon','body '+r.raised+' raised in one run'); S.firstRaise=0; S.ti=S.ti||{}; S.ti.raised=(S.ti.raised||0)+1; if(m.armed) S.ti.armed=(S.ti.armed||0)+1;\n    if(!r.siege){ dread(DREAD_RAISE); orderEv('raise',c); } if(c.free) tally('straggler'); if(c.boss) tally('raisedBoss'); corrRaised(c); c.result='raised'; if(c.boss||c.elite) moment(m.nick+' rises: '+(c.boss?'a boss':'an elite')+' serves you','ok'); c.minion=m.nick+' ('+m.traits.map(t=>TRAITS[t].name).join(', ')+')'; sfx('raise'); fxe('raise',c);\n  }else{ c.result='failed'; sfx('fail'); fxe('rfail',c); spiritFrom(c);   /* a spirit (game-spirit.js) */ if(hasMod('thrift','a')&&cost>0){ const back=Math.floor(cost*FRUGAL); P.mana=Math.min(pMana(),P.mana+back); r.events.push({m:'Frugal Rites: '+back+' mana comes back.',c:'ok'}); } }   // Frugal Rites\n}"), "tryRaise"])
			J.fcall(ok_2, [J.mc_test(_RE16, "function useSkill(id,t){\n  if(!canUse(id)) return false;\n  const s=SKILL[id], rk=sk(id), r=S.run, P=S.player;\n  const mg=marginReady(), fl=rbFirst(r); P.mana-=fl?0:skCost(s); r.soS=1; marginSkill(r,t,mg); hfSkill(); r.naveU=1; r.lastSk=id; sigMirror(r); r.cd=r.cd||{}; r.cd[id]=fl>1?0:rsCd(s.cd+1-(id==='blast'?faithBlastCd():0));   /* First Light (game-rift.js) */ tally('sk_'+id); corrSkill(id); if(id==='blast') formBlast();   // +1: the end-of-turn tick runs this same turn\n  if(id==='spear'){ const fb=frozenChilled(t), d=hit((pAtk()+pSiph())*(.7+.15*rk)*pierceMul(hasMod('spear','a')?1:.5)*skMul()*(fb?FROSTBREAK:1)); hurtFoe(t,d,'phys'); log('Bone Spear impales '+t.name+' for '+d+'.'); fxe('spear',t); if(fb&&t.hp>0) frostbreak(t);\n    if(hasRune('spear','a')&&!(t.hp>0)){ P.mana=Math.min(pMana(),P.mana+Math.round(skCost(s)/2)); log('Marrow: the kill gives back '+Math.round(skCost(s)/2)+' mana.','ok'); } if(hasRune('spear','b')&&t.hp>0) addSt(t,'sundered',2);   /* runes (game-builds.js) */\n    if(hasMod('spear','b')){ const o=liveFoes().filter(x=>x!==t); if(o.length){ const o2=pick(o), d2=Math.round(d*.5); hurtFoe(o2,d2,'phys'); log('A splinter tears into '+o2.name+' for '+d2+'.'); } } }\n  else if(id==='blast'){ const c=freeCorpse(); c.tried=true; c.result='exploded'; const base=pSiph()*(.6+.2*rk)*pierceMul(1)*(hasMod('blast','a')?1.3:1)*skMul()*shadowK()*soCE(); let tot=0;\n    const rot=Math.max(c.bl||0,...liveFoes().map(o=>o.dots&&o.dots.blight?o.dots.blight.d:0)), spread=[];   // Spreading Rot: a blighted body, or blight already in the room\n    for(const o of liveFoes()){ const d=hit(base); hurtFoe(o,d,'rot'); fxe('burst',o); tot+=d; if(hasRune('blast','b')&&o.hp>0) addDot(o,'bleed',pSiph()*.15,2); if(rot&&o.hp>0&&!(o.dots&&o.dots.blight)){ addDot(o,'blight',rot,2); if(o.dots&&o.dots.blight) spread.push(o); } if(hasMod('blast','a')) addSt(o,'sundered',2); if(hasMod('blast','b')){ addDot(o,'poison',pSiph()*.15,3); addDot(o,'blight',pSiph()*.1,3); } } log('The body of '+c.name+' bursts apart, dealing '+tot+' damage across the room.');\n    if(hasRune('blast','a')){ const c2=freeCorpse(); if(c2){ c2.tried=true; c2.result='exploded'; let t2=0; for(const o of liveFoes()){ const d=hit(base*RUNE_CHAIN); hurtFoe(o,d,'rot'); t2+=d; } log('Chain: a second body bursts for '+t2+' in all.','ok'); } }   /* runes (game-builds.js) */\n    deed('ulm',2); if(spread.length) combo('rot',spread,'Spreading Rot: the blight spreads to '+spread.length+' foe'+(spread.length>1?'s':'')+'.'); }\n  else if(id==='mend'){\n    let tot=0;\n    const cured=allies().some(a=>a.dots);\n    let up=null; if(hasMod('mend','a')){ up=S.army.filter(m=>m.hp<=0).sort((a,b)=>mPower(b)-mPower(a))[0]||null; if(up){ up.hp=Math.max(1,Math.round(up.maxHp*MEND_REVIVE)); mark(up,0,up.hp); log('Deep Mending pulls '+up.nick+' back up at '+up.hp+' HP.','ok'); } }   // Deep Mending: one downed minion stands again\n    for(const m of S.army) if(m.hp>0&&m!==up){ const hv=Math.round(m.maxHp*(.15+.08*rk)), over=hv-(m.maxHp-m.hp); tot+=healAlly(m,hv); if(over>0&&hasRune('mend','b')) m.mw=Math.min(Math.round(m.maxHp*RUNE_OVER),(m.mw||0)+over); }   /* Overgrowth (game-builds.js) */\n    if(hasMod('mend','b')) tot+=healAlly(P,Math.round(pMax()*.15));\n    if(cured) tally('cures');\n    allies().forEach(clearDots); if(hasRune('mend','a')) allies().forEach(a=>{ delete a.st; });   /* Stitchwork */\n    fxe('mend',P);\n    if(pactOn('bitter')&&S.run){ const fs=liveFoes(); fs.forEach(o=>{ const h=Math.min(o.maxHp-o.hp,Math.round(o.maxHp*PACT_MEND*blightK(o))); if(h>0){ o.hp+=h; mark(o,0,h); } }); if(fs.length) log('Bitter Blood: the foes drink from your mending too.','bad'); }   /* the Pact of Bitter Blood */\n    log('Dark Mending knits your army back together for '+tot+' HP'+(cured?' and cures every wound and burn':'')+'.','ok');\n  }\n  else if(id==='curse'){ const turns=(hasMod('curse','a')?5:3)+soCurse(), bonus=.15+.1*rk;\n    if(hasMod('curse','b')){ for(const o of liveFoes()){ o.curse={mul:1+bonus*.8,t:turns}; mark(o,0,0); } log('Every foe is cursed and takes '+Math.round(bonus*80)+'% more damage.'); }\n    else { t.curse={mul:1+bonus,t:turns}; mark(t,0,0); log(t.name+' is cursed and takes '+Math.round(bonus*100)+'% more damage.'); if(hasRune('curse','a')){ const n=foeNbrs(t).find(o=>!o.curse); if(n){ n.curse={mul:1+bonus*RUNE_SPREAD,t:turns}; mark(n,0,0); log('Spread: '+n.name+' is cursed too.'); } } }\n    if(hasRune('curse','b')){ t.resD=RUNE_DEEP; log('Deep Curse: '+t.name+'\\'s resistances crumble.'); }   /* runes (game-builds.js) */\n    if(rk>=3) for(const o of (hasMod('curse','b')?liveFoes():[t])) addSt(o,'hexed',2); }   // rank 3: the curse also hexes\n  else if(id==='chill'){ const d=hit(pSiph()*.5*dmgMul()*skMul()*shadowK()); hurtFoe(t,d,'frost'); fxe('ward',t); const held=!t.boss||Math.random()*100<40+10*rk+(hasMod('chill','a')?20:0);\n    if(rk>=2&&t.hp>0) addSt(t,'chilled',2);   // rank 2: Chilled, resisted or not\n    if(hasRune('chill','a')) for(const o of liveFoes()) if(o!==t){ hurtFoe(o,Math.round(d*RUNE_AVAL),'frost'); }   /* Avalanche */\n    if(held&&t.hp>0){ t.stun=(rk>=3?2:1)+faithFrozen(t)+(hasRune('chill','b')&&!t.boss?1:0); tally('frozen'); log('Grave Chill hits '+t.name+' for '+d+' and freezes it solid.'); } else log('Grave Chill hits '+t.name+' for '+d+', but it shakes off the frost.'); }\n  else if(id==='frenzy'){ r.frenzy=(hasMod('frenzy','a')?5:3)+(hasRune('frenzy','b')?1:0)+soFrenzy(); if(hasRune('frenzy','b')) P.hp=Math.max(1,P.hp-Math.round(P.hp*.1));   /* Last Frenzy */ r.frenzyMul=1+(.2+.15*rk); if(hasMod('frenzy','b')) for(const m of S.army) if(m.hp>0) healAlly(m,Math.round(m.maxHp*.15)); if(rk>=3) for(const m of S.army) if(m.hp>0) addSt(m,'hasted',2); log('Unholy Frenzy: your army surges with '+Math.round((r.frenzyMul-1)*100)+'% more damage.','ok'); }\n  else if(id==='reap'){ const low=t.hp<t.maxHp*reapLow(); let d=hit(pSiph()*(1.2+.3*rk)*pierceMul(1)*skMul()*shadowK()); if(low) d*=2; else if(hasMod('reap','a')) d=Math.round(d*MOON_HIGH); const fb=frozenChilled(t); if(fb) d=Math.round(d*FROSTBREAK); KILL='reap'; hurtFoe(t,d,'shad'); KILL=null; fxe('strike',t,{crit:1});\n    if(hasMod('reap','b')){ healAlly(P,Math.round(d*SOUL_REAP_HEAL)); if(t.hp<=0) P.mana=Math.min(pMana(),P.mana+SOUL_REAP_MANA); }   // Soul Reap\n    log('You reap '+t.name+' for '+d+(low?' (harvest)':'')+'.'); if(fb&&t.hp>0) frostbreak(t);\n    if(!(t.hp>0)){ if(hasRune('reap','a')&&!r.reapRs){ r.reapRs=1; r.cd.reap=0; log('Second Harvest: Reap is ready again.','ok'); } if(hasRune('reap','b')&&gainSoul()) log('Soul Harvest: a Soul ('+r.souls+'/'+ultCost()+').','ok'); } }   /* runes (game-builds.js) */\n  else if(id==='lance') useLance(t,rk);   /* Hoarfrost Lance (game-builds.js) */\n  MARGIN=null; return true;\n}"), "useSkill"])
			J.fcall(ok_2, [J.mc_test(_RE17, "function raidWon(r){   // svCleared: its people as bodies, gold and goods; standing, the dread and the Inquisition pay for it\n  const v=r.svV, V=VILLAGES[v], x=vil(v), P=VIL_PEOPLE[v], M=mapSt(), sg=r.di, n=VIL_RAID_N[0]+Math.floor(Math.random()*(VIL_RAID_N[1]-VIL_RAID_N[0]+1)), take=Math.min(n,Math.max(0,x.pop));\n  for(let i=0;i<take;i++){ const p=P.p[i%P.p.length], f=SIEGE_FOES[p[1]]; mapBody({name:p[0],base:f[0],role:p[1],rankI:sg,lvl:Math.max(1,S.player.lvl-2),hf:f[1],af:f[2],boss:false,elite:false,cd:P.cd},V.node); }\n  const g=Math.round(VIL_RAID_GOLD*priceK()*(1+sg*.1)); S.gold+=g; let goods='';\n  if(v==='mill'){ const s=vilAll(); s.salt=Math.min(VIL_SALT_MAX,(s.salt|0)+2); goods=', two sacks of grain-salt'; }\n  if(v==='grey'){ M.ore=Math.min(ORE_HOLD,(M.ore|0)+2); goods=', two lumps of ore'; }\n  if(v==='aldric'&&faithOf()==='dis'){ deed('dis',DEV_SHRINE/DEED_K.dis); goods=', and the Dissonance drinks the bells\\' silence'; }\n  const lost=VIL_RAID_POP[0]+Math.floor(Math.random()*(VIL_RAID_POP[1]-VIL_RAID_POP[0]+1)); x.pop=Math.max(0,x.pop-lost); tally('raidsV'); tally('raid_'+v);\n  stand(v,-VIL_RAID_ST,'a raid'); VIL_IDS.filter(o=>o!==v).forEach(o=>stand(o,-VIL_RAID_ALL,'a raid on '+V.name)); dread(VIL_RAID_DREAD); corrRaid(); const inq=raidInquisition();\n  r.events.push({m:'You take '+take+' of '+V.name+'\\'s people (to raise before dawn), '+g+' gold'+goods+'. '+x.pop+' souls are left there.',c:'ok'});\n  if(inq) r.events.push({m:inq,c:'bad'});\n  if(x.pop<=0){ x.gone=1; delete x.fav; tally('abandoned'); if(v==='aldric') delete vilAll().knight; unlockStory('vil_'+v+'3',r); r.events.push({m:V.name+' is abandoned. No one will trade or ask favors there again; its graveyard at '+VALLEY_NODES[V.gy].name+' lies open and deep.',c:'bad'}); }\n  return Math.round(RK[r.di].clear*.5);\n}"), "raidWon"])
			J.fcall(ok_2, [J.mc_test(_RE18, "function siteChoice(id,k,dry){   // the choice itself; dry: only say whether it can be done (null: no)\n  const n=VALLEY_NODES[id], P=S.player, f=faithOf();\n  if(k==='pray'){ if(f!==n.g) return null; if(!dry){ deed(n.g,DEV_SHRINE/DEED_K[n.g]); favHook('shrine'); } return 'You pray at '+n.name+'. '+FAITH[n.g].name+' hears you.'; }\n  if(k==='swear'){ if(f||!faithOpen()) return null; if(!dry){ if(!swear(n.g)) return null; favHook('shrine'); } return 'You swear your oath to '+FAITH[n.g].name+' at '+n.name+'.'; }\n  if(k==='convert'){ if(!f||f===n.g) return null; if(!dry){ if(!convert(n.g)) return null; favHook('shrine'); } return 'You kneel to '+FAITH[n.g].name+' at '+n.name+'. Half your devotion comes with you.'; }\n  if(k==='desecrate'){ if(f!=='dis'||n.g==='dis') return null; const g=Math.round((10+P.lvl*3)*(1+topGate())*ngpReward()); if(!dry){ S.gold+=g; deed('dis',10/DEED_K.dis); deedAt('map','desecrate'); tally('desecrated'); stand('aldric',-VIL_DESECRATE,'a shrine broken'); corrAltar('a shrine broken'); } return 'You break '+n.name+' and take '+g+' gold from its offerings.'; }\n  if(k==='pedlar'){ if(crossOffer(id)!=='pedlar') return null; const p=crossPot(id), c=Math.ceil(POTIONS[p].price()/2); if(S.gold<c||S.belt[p]>=beltMax()) return null; if(!dry){ S.gold-=c; S.belt[p]++; } return 'A pedlar at the crossroads sells you a '+POTIONS[p].name+' for '+c+' gold.'; }\n  if(k==='bounty'){ if(crossOffer(id)!=='bounty') return null; const t=bountyKind(), g=BOUNTY_GOLD*priceK(); if(!t) return null; if(!dry){ S.trophies[t]-=BOUNTY_TRO; if(!S.trophies[t]) delete S.trophies[t]; S.gold+=g; tally('bountyCross'); } return 'A bounty-man pays '+g+' gold for '+BOUNTY_TRO+' trophies.'; }\n  if(k==='raven'){ if(crossOffer(id)!=='stranger'||S.gold<RAVEN_GOLD) return null; if(!dry){ S.gold-=RAVEN_GOLD; mapSt().raven=1; tally('raven'); } return 'A stranger in grey sells you a raven. It will scout the roads at dawn and watch the nemeses for you.'; }\n  if(k==='mapsell'){ if(crossOffer(id)!=='mapsell'||S.gold<MAPSELL_GOLD||!scoutable().length) return null; const L=scoutable().slice(0,2); if(!dry){ S.gold-=MAPSELL_GOLD; L.forEach(x=>{ mapSt().seen[x]=true; }); } return 'A map-seller marks '+L.map(nodeName).join(' and ')+' on your map.'; }\n  if(k==='page'){ const t=hermitKind(); if(!t||nextPage()<0) return null; if(!dry){ S.trophies[t]-=HERMIT_TRO; if(!S.trophies[t]) delete S.trophies[t]; const i=S.pages|0; S.pages=i+1; rsGain(RS_SRC.page,'a page'); tally('pages'); moment('Torn page '+(i+1)+'/'+LORE_PAGES.length,'gold'); return 'The hermit gives you a torn page of the Ledger ('+(i+1)+'/'+LORE_PAGES.length+'): \"'+LORE_PAGES[i].t+'\". Read it on the Story page (the Ledger).'; } return ''; }\n  if(k==='lesson'){ const t=hermitKind(), l=lessonKind(); if(!t||!l) return null; if(!dry){ S.trophies[t]-=HERMIT_TRO; if(!S.trophies[t]) delete S.trophies[t]; S.kills[l]=KNOW_AT; tally('lessons'); } return 'The hermit tells you all he knows of '+l+'. You have studied its kind.'; }\n  if(k==='cut'){ const b=gallowsBody(id); if(!b) return null; if(!dry){ const m=b.m; mapBody({name:m[0],base:m[0],role:m[1],rankI:b.g,lvl:siteLvl(b.g),hf:m[2]||1,af:m[3]||1,boss:false,elite:false,old:1},id); } return 'You cut down the hanged '+b.m[0]+'. Its body waits to be raised before dawn.'; }\n  if(k==='sing'){ if(!dry){ deedAt('map','sing'); if(f==='choir') deed('choir',DEV_SHRINE/DEED_K.choir); else dread(-GALLOWS_DREAD); favHook('shrine'); } return f==='choir'?'You sing for the hanged, and the Choir sings with you.':'You sing for the hanged. The living hear of it, and the town breathes easier.'; }\n  if(k.startsWith('call:')){ const o=k.slice(5); if(!stoneOmens(id).includes(o)) return null; if(!dry){ S.omenNext={day:S.day+1,id:o,by:'stones'}; tally('stoneCalls'); } return 'You call '+OMENS[o].name+' at the Nine Stones. Tomorrow belongs to it.'; }\n  if(k==='toll'){ const c=FORD_TOLL*priceK(); if(S.gold<c||(S.map&&S.map.ford===S.day)) return null; if(!dry){ S.gold-=c; mapSt().ford=S.day; tally('mapFord'); } return 'The ferryman will carry you: a step less on every longer walk today.'; }\n  if(k==='search'){ if(!dry){ const g=nearGate(id), m=pick(DUNGEONS[g].mobs.filter(x=>x[1]!=='hexer')); mapBody({name:m[0],base:m[0],role:m[1],rankI:g,lvl:siteLvl(g),hf:m[2]||1,af:m[3]||1,boss:false,elite:false,cd:'preserved'},id); tally('mapFord'); favHook('ford'); } return 'You pull a drowned body from the shallows, cold and whole (Preserved).'; }\n  return null;\n}"), "desecrate"])
			J.fcall(base_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})]))
			J.fcall(ok_2, [L_GameDread.dreadOn(), "sieges open"])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 95.0
			else: J.sk(L_GameData.S, "dread", 95.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var _o101 = L_GameData.S
			var _t102 = J.n((_o101.get("day") if _o101 is Dictionary else J.g(_o101, "day")))
			if _o101 is Dictionary: _o101["day"] = _t102 + 1.0
			else: J.sk(_o101, "day", _t102 + 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
			L_GamePhyl.corrDawn()
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.CORR_TERROR, "a day at Terror"])
		J.fcall(test_2, ["Corruption rises with dark power: a boss raised, Corpse Explosion, Reap, Execute, the altar, a broken shrine, an Eternal, a raid, a Terror day", _f97])
		var _f103 = func():
			J.fcall(base_1, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 40.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var _o104 = L_GameData.S
			var _t105 = J.n((_o104.get("day") if _o104 is Dictionary else J.g(_o104, "day")))
			if _o104 is Dictionary: _o104["day"] = _t105 + 1.0
			else: J.sk(_o104, "day", _t105 + 1.0)
			L_GamePhyl.corrDawn()
			J.fcall(eq_2, [L_GamePhyl.corr(), 40.0, "raised yesterday"])
			var _o106 = L_GameData.S
			var _t107 = J.n((_o106.get("day") if _o106 is Dictionary else J.g(_o106, "day")))
			if _o106 is Dictionary: _o106["day"] = _t107 + 1.0
			else: J.sk(_o106, "day", _t107 + 1.0)
			L_GamePhyl.corrDawn()
			J.fcall(eq_2, [L_GamePhyl.corr(), (40.0 - J.n(L_GamePhyl.CORR_CLEAN)), "a clean day"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 40.0)
			L_GamePhyl.corrBury(4.0)
			J.fcall(eq_2, [L_GamePhyl.corr(), (40.0 - (4.0 * J.n(L_GamePhyl.CORR_BURY)))])
			L_GamePhyl.corrMem()
			J.fcall(eq_2, [L_GamePhyl.corr(), ((40.0 - (4.0 * J.n(L_GamePhyl.CORR_BURY))) - J.n(L_GamePhyl.CORR_MEM))])
			J.fcall(ok_2, [J.mc_test(_RE19, "function buryField(id){   // walk a fresh battlefield and bury its dead: no bodies, the favor done\n  if(!buryOpen(id)||S.mode!=='town'||!mapGo(id,1)) return null; siteUnfresh(id); tally('buried'); tally('mapSites'); deedAt('map','bury'); corrBury(Math.round((MAP_BF_N[0]+MAP_BF_N[1])/2));\n  const m='You bury the fallen at '+VALLEY_NODES[id].name+' as Saint Aldric\\'s asked. '+favDone('aldric'); return m;\n}"), "buryField"])
			J.fcall(ok_2, [J.mc_test(_RE20, "function honour(i){\n  const e=(S.memorial||[])[i]; if(!canHonour(e)) return false;\n  S.gold-=honourCost(e); S.honor={day:S.day,nick:e.nick}; wxNames(); deed('choir',5); cutHonourAppr();   /* the apprentices learn (game-cuts.js) */ corrMem(); syncArmy(); S.army.concat(S.reserve||[]).forEach(m=>{ m.hp=Math.min(m.hp,m.maxHp); }); sfx('raise'); return true;\n}"), "honour"])
			for g_5 in J.iter(["hon", "choir", "ulm", "dis"]):
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": g_5, "dev": 1000000.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
				else: J.sk(L_GameData.S, "faith", {"id": g_5, "dev": 1000000.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 40.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				var _o108 = L_GameData.S
				var _t109 = J.n((_o108.get("day") if _o108 is Dictionary else J.g(_o108, "day")))
				if _o108 is Dictionary: _o108["day"] = _t109 + 1.0
				else: J.sk(_o108, "day", _t109 + 1.0)
				L_GamePhyl.corrDawn()
				J.fcall(eq_2, [L_GamePhyl.corr(), ((40.0 - J.n(L_GamePhyl.CORR_GOD)) if ((g_5 is String and g_5 == "hon") or (g_5 is String and g_5 == "choir")) else 40.0), g_5])
				pass
		J.fcall(test_2, ["Corruption falls with restraint: a day without raising, the dead buried, the Memorial honoured, Morrow or the Choir at rank 5", _f103])
		var _f110 = func():
			J.fcall(base_1, [29.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 30.0)
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylCan())), "level 29"])
			J.fcall(base_1, [30.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 24.0)
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylCan())), "corruption 24"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 25.0)
			J.fcall(ok_2, [L_GamePhyl.phylCan()])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hero"
			else: J.sk(L_UiIcons.ui, "tab", "hero")
			var h_4 = J.fcall(renderAll_1, ["offer"])
			J.fcall(ok_2, [J.mc_includes(h_4, "data-a=\"phylbind\""), "the offer shows"])
			J.fcall(eq_2, [(float(L_GamePhyl.VESSEL_IDS.size()) if L_GamePhyl.VESSEL_IDS is Array else J.length_(L_GamePhyl.VESSEL_IDS)), 3.0])
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylBind("nope"))), "a real vessel"])
			J.fcall(ok_2, [L_GamePhyl.phylBind("lantern")])
			J.fcall(ok_2, [L_GamePhyl.phylOn()])
			J.fcall(eq_2, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"), "v"), "lantern"])
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylCan())), "once"])
			J.fcall(ok_2, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "phyl_bound") != null), "The vessel"])
			L_GamePhyl.corrAdd((-100.0))
			J.fcall(eq_2, [L_GamePhyl.corr(), L_GamePhyl.PHYL_FLOOR, "the floor"])
			h_4 = J.fcall(renderAll_1, ["bound"])
			J.fcall(ok_2, [J.mc_includes(h_4, "A skull lantern"), "the vessel on the card"])
			J.fcall(ok_2, [(not J.mc_includes(h_4, "data-a=\"phylbind\""))])
		J.fcall(test_2, ["The phylactery: offered at level 30 and corruption 25, three vessels, binding sets the floor at 25", _f110])
		var _f111 = func():
			J.fcall(base_1, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 30.0)
			L_GamePhyl.phylBind("ring")
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__1 is Dictionary: P__1["hp"] = 0.0
			else: J.sk(P__1, "hp", 0.0)
			J.fcall(ok_2, [(not J.t(L_GameGateRules.playerFalls())), "held"])
			J.fcall(eq_2, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), 1.0])
			J.fcall(eq_2, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"), "cr"), 1.0])
			J.fcall(eq_2, [L_GamePlayer.T_("door"), 1.0])
			if P__1 is Dictionary: P__1["hp"] = 0.0
			else: J.sk(P__1, "hp", 0.0)
			J.fcall(ok_2, [L_GameGateRules.playerFalls(), "only once a day"])
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var _o112 = L_GameData.S
			var _t113 = J.n((_o112.get("day") if _o112 is Dictionary else J.g(_o112, "day")))
			if _o112 is Dictionary: _o112["day"] = _t113 + 1.0
			else: J.sk(_o112, "day", _t113 + 1.0)
			L_GamePhyl.corrDawn()
			J.fcall(eq_2, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"), "cr"), 0.0, "mended"])
			J.fcall(base_1, [])
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			J.fcall(ok_2, [L_GameGateRules.playerFalls(), "unbound: no door"])
		J.fcall(test_2, ["Death's Door: once a day a killing blow leaves the hero at 1 HP; the vessel mends at dawn", _f111])
		var _f114 = func():
			J.fcall(base_1, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 60.0)
			L_GamePhyl.phylBind("clasp")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 0.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 0.0}]))
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylShatterReady())), "needs the Temple"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "temple", 1.0)
			J.sk_acc(L_GameData.S, "gold", (J.n(L_GamePhyl.PHYL_SHATTER) - 1.0))
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylShatter())), "needs the gold"])
			J.sk_acc(L_GameData.S, "gold", L_GamePhyl.PHYL_SHATTER)
			J.fcall(ok_2, [L_GamePhyl.phylShatter()])
			J.fcall(eq_2, [J.g(L_GameData.S, "gold"), 0.0])
			J.fcall(eq_2, [L_GamePhyl.corr(), 0.0])
			J.fcall(ok_2, [(not J.t(L_GamePhyl.phylOn()))])
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named")))])
			L_GamePlayer.checkTitles()
			J.fcall(ok_2, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ph_mortal"), "Mortal Again"])
			J.fcall(ok_2, [J.mc_includes(L_UiInput.CONFIRM_ACTS, "phylshatter"), "two presses"])
		J.fcall(test_2, ["Shattering at the Temple: 20,000 gold, corruption to 0, the vessel and the name gone, Mortal Again", _f114])
		var _f115 = func():
			J.fcall(base_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = J.fcall(rm, [])
			else: J.sk(L_GameData.S, "run", J.fcall(rm, []))
			var _f116 = func():
				return [{"id": "a", "name": "Militia Spearman", "role": "striker", "boss": false, "hp": 10.0, "maxHp": 10.0, "atk": 2.0}, {"id": "b", "name": "Captain", "role": "vanguard", "boss": true, "hp": 100.0, "maxHp": 100.0, "atk": 10.0}]
			var L_ = _f116
			var l_2 = J.fcall(L_, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 49.0)
			L_GamePhyl.phylWave(l_2, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_2, [(float(l_2.size()) if l_2 is Array else J.length_(l_2)), 2.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 50.0)
			l_2 = J.fcall(L_, [])
			L_GamePhyl.phylWave(l_2, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_2, [(float(l_2.size()) if l_2 is Array else J.length_(l_2)), 3.0])
			J.fcall(ok_2, [((not J.t(J.g((l_2[2] if l_2 is Array and l_2.size() > 2 else J.gi(l_2, 2.0)), "boss"))) if J.t((not J.eq(J.g((l_2[2] if l_2 is Array and l_2.size() > 2 else J.gi(l_2, 2.0)), "id"), "a"))) else (not J.eq(J.g((l_2[2] if l_2 is Array and l_2.size() > 2 else J.gi(l_2, 2.0)), "id"), "a"))), "a new foe"])
			J.fcall(ok_2, [J.mc_test(_RE21, "function townSiegeWave(list,r){   // spawnSiege, after scaling\n  const hpK=(1-SIEGE_BELL*sbl('bell')), atkK=hasSpec('bell',3,'a')?.95:1;\n  dreadWave(list,r); for(const e of list){ let k=hpK; if(e.boss) k*=(1-SIEGE_LIB*sbl('library'))*(hasSpec('bell',5,'b')?.85:1); if(k!==1){ e.maxHp=e.hp=Math.max(1,Math.round(e.maxHp*k)); } if(atkK!==1) e.atk=Math.max(1,Math.round(e.atk*atkK)); }\n  bellDefense(list,r); worksWave(list,r); godSiegeWave(list,r); vilMobs(list,r); phylWave(list,r);   /* the hating villages' mobs (game-villages.js) */   /* siege works (game-siege2.js) */ if(r.room&&sbl('apoth')){ const P=S.player, h=healAlly(P,Math.round(pMax()*SIEGE_APO*sbl('apoth'))); if(h) log('The Apothecary\\'s salves: +'+h+' HP.','ok'); }\n}"), "every wave"])
			L_GameVillages.vilAll()
			var st = L_GameVillages.vilSt("mill")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var _o117 = L_GameData.S
			var _t118 = J.n((_o117.get("day") if _o117 is Dictionary else J.g(_o117, "day")))
			if _o117 is Dictionary: _o117["day"] = _t118 + 1.0
			else: J.sk(_o117, "day", _t118 + 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
			L_GamePhyl.corrDawn()
			J.fcall(eq_2, [L_GameVillages.vilSt("mill"), (J.n(st) - 1.0)])
		J.fcall(test_2, ["Corruption 50: one more foe each siege wave, the villages cool a step a day", _f115])
		var _f119 = func():
			J.fcall(base_1, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 80.0)
			var n_7 = 0.0
			var i_4 = 0.0
			var _first120 = true
			while true:
				if not _first120:
					i_4 = J.n(i_4) + 1.0
					pass
				_first120 = false
				if not (J.lt(i_4, 400.0)):
					break
				J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP")
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				var _o121 = L_GameData.S
				var _t122 = J.n((_o121.get("day") if _o121 is Dictionary else J.g(_o121, "day")))
				if _o121 is Dictionary: _o121["day"] = _t122 + 1.0
				else: J.sk(_o121, "day", _t122 + 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 80.0)
				L_GamePhyl.corrDawn()
				if J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
					n_7 = J.n(n_7) + 1.0
					pass
				pass
			J.fcall(ok_2, [(J.lt(n_7, 70.0) if J.t(J.gt(n_7, 15.0)) else J.gt(n_7, 15.0)), ("about one dawn in ten: " + J.s(n_7))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
			J.fcall(ok_2, [L_GamePhyl.hungerOpen()])
			J.fcall(eq_2, [L_GamePhyl.hungerAnswer(true), null, "nothing to give"])
			var m_5 = J.fcall(res, ["Bob"])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [m_5]
			else: J.sk(L_GameData.S, "reserve", [m_5])
			var d0_4 = L_GameData.dmgMul()
			J.fcall(ok_2, [J.mc_test(_RE22, L_GamePhyl.hungerAnswer(true))])
			J.fcall(eq_2, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0])
			J.fcall(ok_2, [(J.m_abs((J.div(J.n(L_GameData.dmgMul()), J.n(d0_4)) - 1.05)) < 1.0e-9), "+5% damage"])
			J.fcall(ok_2, [(not J.t(L_GamePhyl.hungerOpen()))])
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun")
			var h0_2 = L_GamePlayer.pMax()
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			L_GamePhyl.hungerAnswer(false)
			var _t123 = J.m_round((J.n(h0_2) * 0.95))
			J.fcall(eq_2, [L_GamePlayer.pMax(), (_t123 if (_t123 is Array or _t123 is Dictionary or (_t123 and _t123 == _t123)) else L_GamePlayer.pMax()), "-5% HP"])
			J.fcall(ok_2, [J.lt(L_GamePlayer.pMax(), h0_2)])
			var _o124 = L_GameData.S
			var _t125 = J.n((_o124.get("day") if _o124 is Dictionary else J.g(_o124, "day")))
			if _o124 is Dictionary: _o124["day"] = _t125 + 1.0
			else: J.sk(_o124, "day", _t125 + 1.0)
			J.fcall(eq_2, [L_GamePlayer.pMax(), h0_2, "until dawn"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			L_GamePhyl.hungerLeave()
			J.fcall(eq_2, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"), "k"), "hp", "a run refuses"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 0.0)
			L_GamePhyl.corrDawn()
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP"))), "an old one lapses"])
		J.fcall(test_2, ["Corruption 75: the Hunger at dawn asks for a Reserve minion (+5% damage) or takes 5% max HP; it lapses and a run refuses it", _f119])
		var _f126 = func():
			J.fcall(base_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GamePhyl.corrAdd(100.0)
			J.fcall(ok_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named")])
			J.fcall(ok_2, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "phyl_named") != null)])
			L_GamePhyl.corrAdd((-60.0))
			J.fcall(ok_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named"), "stays named"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = J.fcall(rm, [])
			else: J.sk(L_GameData.S, "run", J.fcall(rm, []))
			var b_4 = {"id": "b", "name": "Captain", "role": "vanguard", "boss": true, "hp": 100.0, "maxHp": 100.0, "atk": 10.0}
			L_GamePhyl.phylWave([b_4], (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_2, [(b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp")), J.m_round((100.0 * J.n(L_GamePhyl.NAMED_BOSS)))])
			J.fcall(ok_2, [J.mc_test(_RE23, "function callEchoes(e){\n  const r=S.run, used=new Set(r.enemies.filter(o=>o.echo).map(o=>o.name)), cap=echoCap(), got=[];\n  for(const en of echoEntries()){\n    if((e.echoN||0)>=cap||liveFoes().length>=6) break;\n    if(r.crossed&&en.nick===r.crossed.nick||(!en.stand&&used.has('Echo of '+en.nick))) continue;\n    const a=makeEcho(e,en); if(a.role==='mender'&&liveFoes().some(x=>x.role==='mender')) a.role='striker';\n    foeScale([a],foeAtkMul(ABBEY)); heatScale([a]); foeRise([a]); r.enemies.push(a); e.echoN=(e.echoN||0)+1; used.add(a.name); got.push(a);\n  }\n  phylEcho(e);   /* named: your own echo (game-phyl.js) */\n  log(got.length?e.name+' reads from your Memorial: '+got.map(x=>x.name.replace(/^Echo of /,'')).join(', ')+' stand'+(got.length>1?'':'s')+' again, in gold ink.':e.name+' reaches into the Memorial, but no one more answers.','bad');\n}"), "callEchoes"])
		J.fcall(test_2, ["Corruption 100: named for good; siege captains come harder; the Hunger reads your own echo once", _f126])
		var _f127 = func():
			J.fcall(base_1, [])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 70.0)
			L_GamePhyl.phylBind("ring")
			var old = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if L_GameData.S is Dictionary: L_GameData.S["player"] = {"lvl": 1.0}
			else: J.sk(L_GameData.S, "player", {"lvl": 1.0})
			L_GamePhyl.phylNgp(old)
			J.fcall(eq_2, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"), "v"), "ring"])
			J.fcall(eq_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), L_GamePhyl.PHYL_FLOOR])
			if L_GameData.S is Dictionary: L_GameData.S["player"] = old
			else: J.sk(L_GameData.S, "player", old)
			var P__2 = {"corr": "x", "phyl": {"v": "bad"}, "named": "yes", "hunP": (-1.0), "hun": {"d": "z"}}
			L_GamePhyl.phylFix(P__2)
			J.fcall(eq_2, [(P__2.get("corr") if P__2 is Dictionary else J.g(P__2, "corr")), 0.0])
			J.fcall(ok_2, [(not J.t((P__2.get("phyl") if P__2 is Dictionary else J.g(P__2, "phyl"))))])
			J.fcall(eq_2, [(P__2.get("named") if P__2 is Dictionary else J.g(P__2, "named")), 1.0])
			J.fcall(ok_2, [(not J.has_key(P__2, "hunP"))])
			J.fcall(ok_2, [(not J.t((P__2.get("hun") if P__2 is Dictionary else J.g(P__2, "hun"))))])
			var Q = {"corr": 3.0, "phyl": {"v": "clasp", "cr": 5.0}}
			L_GamePhyl.phylFix(Q)
			J.fcall(eq_2, [(Q.get("corr") if Q is Dictionary else J.g(Q, "corr")), L_GamePhyl.PHYL_FLOOR, "the floor holds in a save"])
			J.fcall(eq_2, [J.g((Q.get("phyl") if Q is Dictionary else J.g(Q, "phyl")), "cr"), 1.0])
			var s_6 = J.fcall(canon, [])
			var g_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_2, [(J.eq(J.g(J.g((g_6.get("player") if g_6 is Dictionary else J.g(g_6, "player")), "phyl"), "v"), "ring") if J.t((J.g((g_6.get("player") if g_6 is Dictionary else J.g(g_6, "player")), "phyl") if (g_6 is Array or g_6 is Dictionary or (g_6 and g_6 == g_6)) else g_6)) else (J.g((g_6.get("player") if g_6 is Dictionary else J.g(g_6, "player")), "phyl") if (g_6 is Array or g_6 is Dictionary or (g_6 and g_6 == g_6)) else g_6)), "round trip"])
			J.fcall(ok_2, [J.mc_startsWith(J.fcall(tr, ["Corruption 30: Stained (a boss raised)"]), "Yozlaşma 30"), "tr band"])
			J.fcall(ok_2, [(not J.eq(J.fcall(tr, ["Mortal Again"]), "Mortal Again"))])
			J.fcall(ok_2, [(not J.eq(J.fcall(tr, ["The phylactery"]), "The phylactery"))])
			var _f128 = func(t_2 = null):
				return J.eq((t_2[0] if t_2 is Array and t_2.size() > 0 else J.gi(t_2, 0.0)), "phyl")
			J.fcall(ok_2, [J.mc_some(L_UiCodex.CODEX, _f128), "Codex tab"])
			J.fcall(ok_2, [J.mc_includes(L_UiPanels.cxPhylHTML(), "What raises it")])
			var _f129 = func(t_3 = null):
				return J.eq((t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id")), "phyl")
			J.fcall(ok_2, [J.mc_some(L_GameSkillsMarket.TIPS, _f129)])
			J.fcall(eq_2, [J.g((L_GamePlayer.TITLE.get("ph_mortal") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "ph_mortal")), "r"), 4.0])
			J.fcall(invariants_1, [])
		J.fcall(test_2, ["New Game+ keeps the soul bound at the floor; the save repairs bad state; Turkish, the Codex, the tip and the title", _f127])
	J.fcall(_f83, [])
	var _f130 = func():
		var _d131 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d131.get("test") if _d131 is Dictionary else J.g(_d131, "test"))
		var ok_3 = (_d131.get("ok") if _d131 is Dictionary else J.g(_d131, "ok"))
		var eq_3 = (_d131.get("eq") if _d131 is Dictionary else J.g(_d131, "eq"))
		var near_2 = (_d131.get("near") if _d131 is Dictionary else J.g(_d131, "near"))
		var fresh_3 = (_d131.get("fresh") if _d131 is Dictionary else J.g(_d131, "fresh"))
		var foe_2 = (_d131.get("foe") if _d131 is Dictionary else J.g(_d131, "foe"))
		var arena_2 = (_d131.get("arena") if _d131 is Dictionary else J.g(_d131, "arena"))
		var mkMinion_2 = (_d131.get("mkMinion") if _d131 is Dictionary else J.g(_d131, "mkMinion"))
		var renderAll_2 = (_d131.get("renderAll") if _d131 is Dictionary else J.g(_d131, "renderAll"))
		var invariants_2 = (_d131.get("invariants") if _d131 is Dictionary else J.g(_d131, "invariants"))
		var cdx_1 = (_d131.get("cdx") if _d131 is Dictionary else J.g(_d131, "cdx"))
		var _f132 = func(s_7 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs133 = J.exc_save()
			var _rv134 = L_UiView.trText(s_7)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv134
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs133)
		var tr_1 = _f132
		var _f135 = func(blow = null, list = null, di = null):
			var r_2 = J.fcall(arena_2, [(list if (list is Array or list is Dictionary or (list and list == list)) else [J.fcall(foe_2, [{"name": "Gate Brute"}])]), di])
			if r_2 is Dictionary: r_2["blow"] = blow
			else: J.sk(r_2, "blow", blow)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			L_GameRuns.defeat()
			return r_2
		var fall = _f135
		var _f136 = func():
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
		var force = _f136
		var _f137 = func(r0 = null):
			var d = 1.0
			var _first138 = true
			while true:
				if not _first138:
					d = J.n(d) + 1.0
					pass
				_first138 = false
				if not (J.lt(d, 400.0)):
					break
				if (J.mod(L_GameRivalTrials.dayHash(d, J.add(L_GamePlayer.T_("deaths"), 1.0), 0.0, 23714.0), 1000.0) < (J.n(L_GameScars.SCAR_CH) * 1000.0)):
					return d
					pass
				pass
			return 1.0
		var scarDay = _f137
		var _f139 = func():
			J.fcall(fresh_3, [20.0])
			var rk = J.fcall(foe_2, [{"name": "The Rat King", "base": "The Rat King", "boss": true}])
			var r_3 = J.fcall(arena_2, [[rk]])
			if r_3 is Dictionary: r_3["blow"] = {"n": "The Rat King", "k": "hit"}
			else: J.sk(r_3, "blow", {"n": "The Rat King", "k": "hit"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "gnawed"])
			if r_3 is Dictionary: r_3["enemies"] = [J.fcall(foe_2, [{"name": "The Rootking", "base": "The Rootking", "boss": true, "secret": true}])]
			else: J.sk(r_3, "enemies", [J.fcall(foe_2, [{"name": "The Rootking", "base": "The Rootking", "boss": true, "secret": true}])])
			if r_3 is Dictionary: r_3["blow"] = {"n": "The Rootking", "k": "sig", "mv": "x"}
			else: J.sk(r_3, "blow", {"n": "The Rootking", "k": "sig", "mv": "x"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "rooted"])
			if r_3 is Dictionary: r_3["enemies"] = [J.fcall(foe_2, [{"name": "Gnash the Old", "nem": "n1"}])]
			else: J.sk(r_3, "enemies", [J.fcall(foe_2, [{"name": "Gnash the Old", "nem": "n1"}])])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Gnash the Old", "k": "hit"}
			else: J.sk(r_3, "blow", {"n": "Gnash the Old", "k": "hit"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "hunted"])
			if r_3 is Dictionary: r_3["enemies"] = [J.fcall(foe_2, [{"name": "Rival Thing", "rival": true}])]
			else: J.sk(r_3, "enemies", [J.fcall(foe_2, [{"name": "Rival Thing", "rival": true}])])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Rival Thing", "k": "hit"}
			else: J.sk(r_3, "blow", {"n": "Rival Thing", "k": "hit"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "bested"])
			if r_3 is Dictionary: r_3["enemies"] = [J.fcall(foe_2, [{"name": "Ash"}])]
			else: J.sk(r_3, "enemies", [J.fcall(foe_2, [{"name": "Ash"}])])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Ash", "k": "hit", "ty": "fire"}
			else: J.sk(r_3, "blow", {"n": "Ash", "k": "hit", "ty": "fire"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "burned"])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Ash", "k": "crit"}
			else: J.sk(r_3, "blow", {"n": "Ash", "k": "crit"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "broken"])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Ash", "k": "hit"}
			else: J.sk(r_3, "blow", {"n": "Ash", "k": "hit"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "battered"])
			if r_3 is Dictionary: r_3["blow"] = {"k": "dot", "dot": "poison"}
			else: J.sk(r_3, "blow", {"k": "dot", "dot": "poison"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "rotted"])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Ash", "k": "hit", "ty": "shad"}
			else: J.sk(r_3, "blow", {"n": "Ash", "k": "hit", "ty": "shad"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "hollowed"])
			if r_3 is Dictionary: r_3["blow"] = {"n": "Ash", "k": "hit", "ty": "frost"}
			else: J.sk(r_3, "blow", {"n": "Ash", "k": "hit", "ty": "frost"})
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "frostbitten"])
			if r_3 is Dictionary: r_3["tw"] = 3.0
			else: J.sk(r_3, "tw", 3.0)
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "hellmarked"])
			J.del(r_3, "tw")
			if r_3 is Dictionary: r_3["siege"] = 1.0
			else: J.sk(r_3, "siege", 1.0)
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "branded"])
			J.del(r_3, "siege")
			if r_3 is Dictionary: r_3["rift"] = 2.0
			else: J.sk(r_3, "rift", 2.0)
			J.fcall(eq_3, [L_GameScars.scarSrc(r_3), "riftworn"])
			J.fcall(eq_3, [(float(L_GameScars.SCAR_IDS.size()) if L_GameScars.SCAR_IDS is Array else J.length_(L_GameScars.SCAR_IDS)), 24.0, "24 scars"])
			for k_1 in J.iter(L_GameScars.SCAR_IDS):
				J.fcall(ok_3, [(J.length_(J.g(J.gi(L_GameScars.SCARS, k_1), "boon")) if J.t(J.length_(J.g(J.gi(L_GameScars.SCARS, k_1), "bane"))) else J.length_(J.g(J.gi(L_GameScars.SCARS, k_1), "bane"))), k_1])
				for _it140 in J.iter(J.mc_concat(J.g(J.gi(L_GameScars.SCARS, k_1), "bane"), J.g(J.gi(L_GameScars.SCARS, k_1), "boon"))):
					var e_5 = (_it140[0] if _it140 is Array and _it140.size() > 0 else J.gi(_it140, 0.0))
					J.fcall(ok_3, [J.gi(L_GameScars.SCAR_KEYN, e_5), ("a named effect: " + J.s(e_5))])
					pass
				pass
			for D_ in J.iter(L_GameData.DUNGEONS):
				var _f141 = func(k_2 = null):
					return J.eq(J.g(J.gi(L_GameScars.SCARS, k_2), "boss"), J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))
				J.fcall(ok_3, [J.mc_some(L_GameScars.SCAR_IDS, _f141), ("a scar for " + J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)))])
				pass
			for B_1 in J.iter(L_GameData.SECRET):
				var _f142 = func(k_3 = null):
					return J.eq(J.g(J.gi(L_GameScars.SCARS, k_3), "boss"), (B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name")))
				J.fcall(ok_3, [J.mc_some(L_GameScars.SCAR_IDS, _f142), ("a scar for " + J.s((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name"))))])
				pass
			r_3 = J.fcall(arena_2, [[J.fcall(foe_2, [{"name": "Ash"}])]])
			L_GameRuns.BLOW = {"n": "Ash", "k": "hit"}
			L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1.0, "frost")
			L_GameRuns.BLOW = null
			J.fcall(eq_3, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "blow"), "ty"), "frost"])
		J.fcall(test_3, ["The source: a boss by name, a nemesis, the rival, the Tower, a siege, then the blow's type (a crit for physical)", _f139])
		var _f143 = func():
			J.fcall(fresh_3, [20.0])
			var _f144 = func():
				return J.fcall(foe_2, [{"name": "The Rat King", "base": "The Rat King", "boss": true}])
			var rk_1 = _f144
			var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(fall, [{"n": "The Rat King", "k": "hit"}, [J.fcall(rk_1, [])]])
			J.fcall(eq_3, [J.length_(((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars")) if J.t((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars"))) else [])), 1.0])
			J.fcall(eq_3, [J.g(J.gi((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars")), 0.0), "k"), "gnawed"])
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "scar"), "gnawed"])
			J.fcall(eq_3, [L_GamePlayer.T_("scb_gnawed"), 1.0])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))), 1.0])
			J.fcall(eq_3, [J.g(J.gi((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), 0.0), "by"), "The Rat King"])
			J.fcall(eq_3, [J.g(J.gi((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), 0.0), "sc"), "gnawed"])
			J.fcall(ok_3, [J.mc_includes(J.fcall(renderAll_2, ["defeat"]), "The fall left a scar"), "the defeat screen"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var n_8 = 0.0
			var i_5 = 0.0
			var _first145 = true
			while true:
				if not _first145:
					i_5 = J.n(i_5) + 1.0
					pass
				_first145 = false
				if not (J.lt(i_5, 40.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(100.0, i_5)
				else: J.sk(L_GameData.S, "day", J.add(100.0, i_5))
				var before = J.length_(((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars")) if J.t((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars"))) else []))
				J.fcall(fall, [{"n": "Gate Brute", "k": "hit"}])
				if J.gt(J.length_(((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars")) if J.t((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars"))) else [])), before):
					n_8 = J.n(n_8) + 1.0
					pass
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				pass
			J.fcall(ok_3, [J.le(J.length_((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars"))), L_GameScars.SCAR_MAX)])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))), 41.0])
			var _f146 = func(e_6 = null):
				var _t147 = ((not J.t((e_6.get("sc") if e_6 is Dictionary else J.g(e_6, "sc")))) if J.t((not J.t((e_6.get("sc") if e_6 is Dictionary else J.g(e_6, "sc"))))) else J.eq((e_6.get("sc") if e_6 is Dictionary else J.g(e_6, "sc")), "battered"))
				return (_t147 if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else J.eq((e_6.get("sc") if e_6 is Dictionary else J.g(e_6, "sc")), "reopened"))
			J.fcall(ok_3, [J.mc_every(J.mc_slice((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), 1.0), _f146), "battered only, then reopened"])
			var _f148 = func(s_8 = null):
				return J.eq((s_8.get("k") if s_8 is Dictionary else J.g(s_8, "k")), "battered")
			J.fcall(ok_3, [(J.length_(J.mc_filter((P__3.get("scars") if P__3 is Dictionary else J.g(P__3, "scars")), _f148)) <= 1.0), "never twice"])
			var _f149 = func(x_3 = null, i_6 = null):
				return (J.mod(L_GameRivalTrials.dayHash(i_6, 7.0, 0.0, 23714.0), 1000.0) < (J.n(L_GameScars.SCAR_CH) * 1000.0))
			var rolls = J.length_(J.mc_filter(J.call_static("Array", "from", [{"length": 1000.0}, _f149]), J.builtin("Boolean")))
			J.fcall(ok_3, [(J.lt(rolls, 360.0) if J.t(J.gt(rolls, 240.0)) else J.gt(rolls, 240.0)), ("about 30%: " + J.s(rolls))])
			J.fcall(invariants_2, ["falls"])
		J.fcall(test_3, ["A fall: always a scar from a boss the first time, 30% otherwise; the ledger keeps every death; the same scar never opens twice", _f143])
		var _f150 = func():
			J.fcall(fresh_3, [20.0])
			var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f151 = func(k_4 = null):
				return {"k": k_4, "deep": 0.0, "rit": 0.0, "day": 1.0}
			if P__4 is Dictionary: P__4["scars"] = J.mc_map(["broken", "burned", "rotted", "hollowed"], _f151)
			else: J.sk(P__4, "scars", J.mc_map(["broken", "burned", "rotted", "hollowed"], _f151))
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.fcall(fall, [{"n": "The Rat King", "k": "hit"}, [J.fcall(foe_2, [{"name": "The Rat King", "base": "The Rat King", "boss": true}])]])
			J.fcall(eq_3, [J.length_((P__4.get("scars") if P__4 is Dictionary else J.g(P__4, "scars"))), 5.0])
			J.fcall(eq_3, [L_GamePlayer.T_("scar5"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(fall, [{"n": "The Crypt Warden", "k": "hit"}, [J.fcall(foe_2, [{"name": "The Crypt Warden", "base": "The Crypt Warden", "boss": true}])], 1.0])
			J.fcall(eq_3, [J.length_((P__4.get("scars") if P__4 is Dictionary else J.g(P__4, "scars"))), 5.0])
			J.fcall(eq_3, [J.g((P__4.get("scarP") if P__4 is Dictionary else J.g(P__4, "scarP")), "k"), "drowned"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "scars"
			else: J.sk(L_UiIcons.ui, "tab", "scars")
			var h_5 = J.fcall(renderAll_2, ["gear"])
			var _t152 = J.mc_includes(h_5, "A sixth scar waits")
			var _t153 = (J.mc_includes(h_5, "data-a=\"scrp\"") if (_t152 is Array or _t152 is Dictionary or (_t152 and _t152 == _t152)) else _t152)
			J.fcall(ok_3, [(J.mc_includes(h_5, "data-a=\"scfd\"") if (_t153 is Array or _t153 is Dictionary or (_t153 and _t153 == _t153)) else _t153), "the replace dialog"])
			J.fcall(ok_3, [L_GameScars.scarReplace(0.0)])
			J.fcall(eq_3, [J.g(J.gi((P__4.get("scars") if P__4 is Dictionary else J.g(P__4, "scars")), 0.0), "k"), "drowned"])
			J.fcall(ok_3, [(not J.t((P__4.get("scarP") if P__4 is Dictionary else J.g(P__4, "scarP"))))])
			if P__4 is Dictionary: P__4["scarP"] = {"k": "seared", "day": 2.0}
			else: J.sk(P__4, "scarP", {"k": "seared", "day": 2.0})
			J.fcall(ok_3, [L_GameScars.scarFade()])
			J.fcall(ok_3, [(not J.t((P__4.get("scarP") if P__4 is Dictionary else J.g(P__4, "scarP"))))])
			J.fcall(eq_3, [J.length_((P__4.get("scars") if P__4 is Dictionary else J.g(P__4, "scars"))), 5.0])
			L_GamePlayer.checkTitles()
			J.fcall(ok_3, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sc_five") if J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sc_scarred")) else J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sc_scarred")), "titles"])
		J.fcall(test_3, ["The cap: a sixth scar waits; replace one or let it fade; Five Scars, Scarred", _f150])
		var _f154 = func():
			J.fcall(fresh_3, [30.0])
			var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var h0_3 = L_GamePlayer.pMax()
			if P__5 is Dictionary: P__5["scars"] = [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.fcall(ok_3, [J.lt(L_GamePlayer.pMax(), h0_3), "-5% max HP"])
			J.fcall(near_2, [L_GameScars.scarV("hpp"), (-5.0), 1.0e-9])
			J.fcall(near_2, [L_GameData.allyRes(P__5, "rot"), (J.m_min_v([L_GameData.RES_CAP, J.div(J.n(J.fcall(L_GameData.G, ["rres"])), 100.0)]) + 0.1), 1.0e-9, "rot resistance"])
			J.fcall(eq_3, [L_GameScars.scarV("dmgp"), 0.0, "the gate boon is off in town"])
			J.fcall(arena_2, [[J.fcall(foe_2, [])], 0.0])
			J.fcall(eq_3, [L_GameScars.scarV("dmgp"), 10.0, "in the Rat Warren"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if P__5 is Dictionary: P__5["scars"] = [{"k": "thorned", "deep": 1.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "thorned", "deep": 1.0, "rit": 0.0, "day": 1.0}])
			J.fcall(near_2, [L_GameScars.scarV("hpp"), (-4.5), 1.0e-9, "deepened: +50%"])
			J.fcall(near_2, [L_GameScars.scarThorn(), 0.075, 1.0e-9])
			if P__5 is Dictionary: P__5["scars"] = [{"k": "decreed", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "decreed", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			var s0_1 = L_GamePlayer.slots()
			var v0 = L_GameScars.scarV("slot")
			if P__5 is Dictionary: P__5["scars"] = []
			else: J.sk(P__5, "scars", [])
			J.fcall(eq_3, [s0_1, J.add(L_GamePlayer.slots(), 1.0), ((((("+1 army slot " + J.s(v0)) + " ") + J.s(s0_1)) + " ") + J.s(L_GamePlayer.slots()))])
			if P__5 is Dictionary: P__5["scars"] = [{"k": "hollowed", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "hollowed", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.fcall(near_2, [L_GameScars.scarDmg("shad"), 1.1, 1.0e-9])
			J.fcall(near_2, [L_GameScars.scarSiph(), 0.9, 1.0e-9])
			if P__5 is Dictionary: P__5["scars"] = [{"k": "broken", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "broken", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.fcall(near_2, [L_GameScars.scarCrit(), 0.15, 1.0e-9])
			J.fcall(eq_3, [L_GameScars.scarV("drp"), (-4.0)])
			if P__5 is Dictionary: P__5["form"] = {"k": "colossus"}
			else: J.sk(P__5, "form", {"k": "colossus"})
			if P__5 is Dictionary: P__5["phyl"] = ((P__5.get("phyl") if P__5 is Dictionary else J.g(P__5, "phyl")) if J.t((P__5.get("phyl") if P__5 is Dictionary else J.g(P__5, "phyl"))) else {})
			else: J.sk(P__5, "phyl", ((P__5.get("phyl") if P__5 is Dictionary else J.g(P__5, "phyl")) if J.t((P__5.get("phyl") if P__5 is Dictionary else J.g(P__5, "phyl"))) else {}))
			if (J.eq(J.typeof_(J.fv(L_GamePhyl.formIs)), "function") and J.t(L_GamePhyl.formIs("colossus"))):
				J.fcall(eq_3, [L_GameScars.scarV("drp"), 4.0, "the Colossus"])
				pass
			J.del(P__5, "form")
			if P__5 is Dictionary: P__5["scars"] = [{"k": "silenced", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "silenced", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.fcall(near_2, [J.div(J.n(L_GamePlayer.skMul()), (1.0 + J.div(J.n(L_GamePlayer.intSkill()), 100.0))), 1.1, 1.0e-9])
			J.fcall(arena_2, [[J.fcall(foe_2, [])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS", 0.0)
			J.fcall(eq_3, [L_GameScars.scarSk1(), 2.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS", 1.0)
			J.fcall(eq_3, [L_GameScars.scarSk1(), 0.0])
			if P__5 is Dictionary: P__5["scars"] = [{"k": "rotted", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "rotted", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			L_GameGateRules.addDot(P__5, "poison", 5.0, 2.0)
			J.fcall(eq_3, [J.g(J.g((P__5.get("dots") if P__5 is Dictionary else J.g(P__5, "dots")), "poison"), "t"), 3.0, "a turn longer"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if P__5 is Dictionary: P__5["scars"] = [{"k": "branded", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "branded", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.fcall(near_2, [L_GameScars.scarPay(), 1.15, 1.0e-9])
			if P__5 is Dictionary: P__5["scars"] = [{"k": "decreed", "deep": 0.0, "rit": 1.0, "day": 1.0}]
			else: J.sk(P__5, "scars", [{"k": "decreed", "deep": 0.0, "rit": 1.0, "day": 1.0}])
			J.fcall(eq_3, [L_GameScars.scarV("drp"), 0.0, "a Mark of Survival has no bane"])
			L_GameScars.SCAR_ON = false
			J.fcall(eq_3, [L_GameScars.scarV("slot"), 0.0])
			L_GameScars.SCAR_ON = true
			if P__5 is Dictionary: P__5["scars"] = []
			else: J.sk(P__5, "scars", [])
			J.fcall(invariants_2, ["effects"])
		J.fcall(test_3, ["Effects apply where they say: max HP, resistance, typed damage, crits, skills, slots, rot wounds, a gate only, siege pay; the Colossus flips armor banes", _f154])
		var _f155 = func():
			J.fcall(fresh_3, [30.0])
			var P__6 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if P__6 is Dictionary: P__6["scars"] = [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 1.0}, {"k": "burned", "deep": 0.0, "rit": 0.0, "day": 1.0}]
			else: J.sk(P__6, "scars", [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 1.0}, {"k": "burned", "deep": 0.0, "rit": 0.0, "day": 1.0}])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 0.0, "apoth": 0.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 0.0, "apoth": 0.0}]))
			J.fcall(ok_3, [J.mc_includes(L_GameScars.scarHealWhy(1.0), "Temple"), "h1"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "temple", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "dev": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "hon", "dev": 0.0})
			var g0_1 = J.g(L_GameData.S, "gold")
			if not J.t(L_GameScars.scarHealWhy(1.0)):
				J.fcall(ok_3, [L_GameScars.scarHeal(1.0), "h2"])
				J.fcall(eq_3, [J.g(L_GameData.S, "gold"), (J.n(g0_1) - (J.n(L_GameScars.SCAR_HEAL_G) * J.n((P__6.get("lvl") if P__6 is Dictionary else J.g(P__6, "lvl")))))])
				J.fcall(eq_3, [J.length_((P__6.get("scars") if P__6 is Dictionary else J.g(P__6, "scars"))), 1.0])
				pass
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 9.0)
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 1.0)
			J.fcall(ok_3, [J.mc_includes(L_GameScars.scarDeepWhy(0.0), "10 deaths"), "h3"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 10.0)
			J.fcall(ok_3, [J.mc_includes(L_GameScars.scarDeepWhy(0.0), "trophies"), "h4"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 6.0, "Grave Beetle": 6.0, "Skeleton Guard": 20.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 6.0, "Grave Beetle": 6.0, "Skeleton Guard": 20.0})
			J.fcall(ok_3, [(not J.t(L_GameScars.scarDeepWhy(0.0))), "h5"])
			J.fcall(ok_3, [L_GameScars.scarDeep(0.0), "h6"])
			J.fcall(eq_3, [J.g(J.gi((P__6.get("scars") if P__6 is Dictionary else J.g(P__6, "scars")), 0.0), "deep"), 1.0])
			J.fcall(eq_3, [(J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), 0.0) + J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Grave Beetle"), 0.0)), 2.0, "ten from the Warren"])
			J.fcall(eq_3, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Skeleton Guard"), 20.0])
			J.fcall(ok_3, [J.mc_includes(L_GameScars.scarRitWhy(0.0), "25 deaths"), "h7"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 25.0)
			J.fcall(ok_3, [J.mc_includes(J.mc_toLowerCase(L_GameScars.scarRitWhy(0.0)), "heart"), "h8"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King", J.add(1.0, L_GamePhasesTown.heartsKept("b:The Rat King")))
			J.fcall(ok_3, [(not J.t(L_GameScars.scarRitWhy(0.0))), "h9"])
			J.fcall(ok_3, [L_GameScars.scarRit(0.0), "h10"])
			J.fcall(eq_3, [J.g(J.gi((P__6.get("scars") if P__6 is Dictionary else J.g(P__6, "scars")), 0.0), "rit"), 1.0])
			J.fcall(eq_3, [L_GamePlayer.T_("scarRit"), 1.0])
			L_GamePlayer.checkTitles()
			J.fcall(ok_3, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sc_mark"), "Mark of Survival"])
			J.mc_push((P__6.get("scars") if P__6 is Dictionary else J.g(P__6, "scars")), {"k": "rotted", "deep": 0.0, "rit": 0.0, "day": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "choir", "dev": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "choir", "dev": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			if (J.eq(J.typeof_(J.fv(L_GamePantheon.faithOf)), "function") and J.eq(L_GamePantheon.faithOf(), "choir")):
				J.fcall(ok_3, [(not J.t(L_GameScars.scarDeepWhy(1.0))), "the Choir deepens for free"])
				J.fcall(ok_3, [L_GameScars.scarDeep(1.0), "h11"])
				pass
			var h_6 = L_GamePlayer.pMax()
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 50.0)
			J.fcall(ok_3, [J.gt(L_GamePlayer.pMax(), h_6), "Death Knows Your Name"])
			L_GamePlayer.checkTitles()
			J.fcall(ok_3, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sc_hard"), "Hard to Kill"])
			J.fcall(invariants_2, ["temple"])
		J.fcall(test_3, ["Heal at the Temple (Morrow at rank 3 for half), deepen at the Apothecary from 10 deaths, a ritual from 25 with a heart; Death Knows Your Name at 50", _f155])
		var _f156 = func():
			J.fcall(fresh_3, [20.0])
			var P__7 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__7 is Dictionary: P__7["scars"] = [{"k": "gnawed", "deep": 1.0, "rit": 1.0, "day": 3.0}, {"k": "gnawed"}, {"k": "nope"}, {"k": "burned", "rit": 1.0}]
			else: J.sk(P__7, "scars", [{"k": "gnawed", "deep": 1.0, "rit": 1.0, "day": 3.0}, {"k": "gnawed"}, {"k": "nope"}, {"k": "burned", "rit": 1.0}])
			if P__7 is Dictionary: P__7["scarP"] = {"k": "gnawed"}
			else: J.sk(P__7, "scarP", {"k": "gnawed"})
			var _f157 = func(x_4 = null, i_7 = null):
				return {"day": i_7, "g": 0.0, "room": 1.0, "by": "X", "b": "hit"}
			if L_GameData.S is Dictionary: L_GameData.S["deaths"] = J.call_static("Array", "from", [{"length": 230.0}, _f157])
			else: J.sk(L_GameData.S, "deaths", J.call_static("Array", "from", [{"length": 230.0}, _f157]))
			J.mc_push((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), {"junk": 1.0})
			var j = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_3, [J.length_(J.g((j.get("player") if j is Dictionary else J.g(j, "player")), "scars")), 2.0])
			J.fcall(eq_3, [J.g(J.gi(J.g((j.get("player") if j is Dictionary else J.g(j, "player")), "scars"), 1.0), "rit"), 0.0, "no ritual without a deepening and a boss"])
			J.fcall(ok_3, [(not J.t(J.g((j.get("player") if j is Dictionary else J.g(j, "player")), "scarP"))), "a pending duplicate is dropped"])
			J.fcall(eq_3, [J.length_((j.get("deaths") if j is Dictionary else J.g(j, "deaths"))), L_GameScars.DEATH_N])
			J.fcall(eq_3, [(j.get("deathsOld") if j is Dictionary else J.g(j, "deathsOld")), 30.0])
			J.fcall(eq_3, [J.g(J.gi((j.get("deaths") if j is Dictionary else J.g(j, "deaths")), 0.0), "day"), 30.0])
			if L_GameData.S is Dictionary: L_GameData.S["deaths"] = [{"day": 4.0, "g": 0.0, "room": 2.0, "by": "The Rat King", "b": "hit", "sc": "gnawed"}]
			else: J.sk(L_GameData.S, "deaths", [{"day": 4.0, "g": 0.0, "room": 2.0, "by": "The Rat King", "b": "hit", "sc": "gnawed"}])
			if P__7 is Dictionary: P__7["scars"] = [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 4.0}]
			else: J.sk(P__7, "scars", [{"k": "gnawed", "deep": 0.0, "rit": 0.0, "day": 4.0}])
			J.del(P__7, "scarP")
			if P__7 is Dictionary: P__7["hp"] = J.m_min_v([(P__7.get("hp") if P__7 is Dictionary else J.g(P__7, "hp")), L_GamePlayer.pMax()])
			else: J.sk(P__7, "hp", J.m_min_v([(P__7.get("hp") if P__7 is Dictionary else J.g(P__7, "hp")), L_GamePlayer.pMax()]))
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths", 1.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_7 = J.fcall(renderAll_2, ["rec"])
			var _t158 = J.mc_includes(h_7, "The death ledger")
			var _t159 = (J.mc_includes(h_7, "The Rat King") if (_t158 is Array or _t158 is Dictionary or (_t158 and _t158 == _t158)) else _t158)
			J.fcall(ok_3, [(J.mc_includes(h_7, "Gnawed") if (_t159 is Array or _t159 is Dictionary or (_t159 and _t159 == _t159)) else _t159), "the ledger page"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "scars"
			else: J.sk(L_UiIcons.ui, "tab", "scars")
			h_7 = J.fcall(renderAll_2, ["gear"])
			var _t160 = J.mc_includes(h_7, "Scars")
			var _t161 = (J.mc_includes(h_7, "data-a=\"schl\"") if (_t160 is Array or _t160 is Dictionary or (_t160 and _t160 == _t160)) else _t160)
			var _t162 = (J.mc_includes(h_7, "data-a=\"scdp\"") if (_t161 is Array or _t161 is Dictionary or (_t161 and _t161 == _t161)) else _t161)
			J.fcall(ok_3, [(J.mc_includes(h_7, "data-a=\"scrt\"") if (_t162 is Array or _t162 is Dictionary or (_t162 and _t162 == _t162)) else _t162), "the Gear tab"])
			var c_4 = J.fcall(cdx_1, ["scars"])
			var _t163 = J.mc_includes(c_4, "Deepening and rituals")
			var _t164 = (J.mc_includes(c_4, "The death ledger") if (_t163 is Array or _t163 is Dictionary or (_t163 and _t163 == _t163)) else _t163)
			J.fcall(ok_3, [(J.mc_includes(c_4, "Gnawed") if (_t164 is Array or _t164 is Dictionary or (_t164 and _t164 == _t164)) else _t164), "codex"])
			for x_5 in J.iter(["Scars", "The death ledger", "Gnawed", "Mark of Survival", "Death Knows Your Name", "Bane: -5% max HP", "Boon: +10% damage in the Rat Warren, +10% rot resistance", "Carry your first scar.", "Heal · 2000 gold", "The fall leaves a scar: Gnawed (-5% max HP; +10% damage in the Rat Warren, +10% rot resistance)."]):
				J.fcall(ok_3, [(not J.eq(J.fcall(tr_1, [x_5]), x_5)), ("Turkish: " + J.s(x_5))])
				pass
			J.fcall(invariants_2, ["save"])
		J.fcall(test_3, ["The save keeps and cleans scars and the ledger; the ledger caps at 200; the pages, the Codex and Turkish", _f156])
		var _f165 = func():
			J.fcall(fresh_3, [20.0])
			L_GameScars.SCAR_ON = false
			var _xs166 = J.exc_save()
			J.fcall(fall, [{"n": "The Rat King", "k": "hit"}, [J.fcall(foe_2, [{"name": "The Rat King", "base": "The Rat King", "boss": true}])]])
			pass
			if J.exc == null:
				J.fcall(ok_3, [(not J.t(J.length_((J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")) else []))))])
				pass
				if J.exc == null:
					J.fcall(ok_3, [(not J.t(J.length_(((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")) if J.t((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))) else []))))])
					pass
					if J.exc == null:
						J.fcall(eq_3, [L_GamePlayer.T_("deaths"), 1.0])
						pass
						if J.exc == null:
							J.fcall(eq_3, [L_GameScars.scarV("hpp"), 0.0])
							pass
			L_GameScars.SCAR_ON = true
			J.exc_restore(_xs166)
		J.fcall(test_3, ["Off: no scars, no ledger, no effects; a death still counts", _f165])
	J.fcall(_f130, [])
	var _f167 = func():
		var _d168 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d168.get("test") if _d168 is Dictionary else J.g(_d168, "test"))
		var ok_4 = (_d168.get("ok") if _d168 is Dictionary else J.g(_d168, "ok"))
		var eq_4 = (_d168.get("eq") if _d168 is Dictionary else J.g(_d168, "eq"))
		var near_3 = (_d168.get("near") if _d168 is Dictionary else J.g(_d168, "near"))
		var fresh_4 = (_d168.get("fresh") if _d168 is Dictionary else J.g(_d168, "fresh"))
		var foe_3 = (_d168.get("foe") if _d168 is Dictionary else J.g(_d168, "foe"))
		var arena_3 = (_d168.get("arena") if _d168 is Dictionary else J.g(_d168, "arena"))
		var mkMinion_3 = (_d168.get("mkMinion") if _d168 is Dictionary else J.g(_d168, "mkMinion"))
		var corpse_1 = (_d168.get("corpse") if _d168 is Dictionary else J.g(_d168, "corpse"))
		var raiseScene = (_d168.get("raiseScene") if _d168 is Dictionary else J.g(_d168, "raiseScene"))
		var wear = (_d168.get("wear") if _d168 is Dictionary else J.g(_d168, "wear"))
		var give = (_d168.get("give") if _d168 is Dictionary else J.g(_d168, "give"))
		var renderAll_3 = (_d168.get("renderAll") if _d168 is Dictionary else J.g(_d168, "renderAll"))
		var invariants_3 = (_d168.get("invariants") if _d168 is Dictionary else J.g(_d168, "invariants"))
		var cdx_2 = (_d168.get("cdx") if _d168 is Dictionary else J.g(_d168, "cdx"))
		var _f169 = func(s_9 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs170 = J.exc_save()
			var _rv171 = L_UiView.trText(s_9)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv171
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs170)
		var tr_2 = _f169
		var _f172 = func(v = null, f_1 = null):
			var r_4 = J.g(J.builtin("Math"), "random")
			var _f173 = func():
				return v
			J.sk(J.builtin("Math"), "random", _f173)
			var _xs174 = J.exc_save()
			var _rv175 = J.fcall(f_1, [])
			J.sk(J.builtin("Math"), "random", r_4)
			return _rv175
			pass
			J.sk(J.builtin("Math"), "random", r_4)
			J.exc_restore(_xs174)
		var R_1 = _f172
		var _f176 = func():
			J.fcall(fresh_4, [20.0])
			var a_4 = J.fcall(corpse_1, [{}])
			J.fcall(raiseScene, [[a_4], 20.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			var r_5 = J.g(J.builtin("Math"), "random")
			var n_9 = [null]
			n_9[0] = 0.0
			var _f177 = func():
				var _t178 = J.n(n_9[0])
				n_9[0] = _t178 + 1.0
				return (0.999 if (_t178 is float and _t178 == 0.0) else 0.39)
			J.sk(J.builtin("Math"), "random", _f177)
			var _xs179 = J.exc_save()
			L_GameRuns.tryRaise((a_4.get("id") if a_4 is Dictionary else J.g(a_4, "id")))
			pass
			J.sk(J.builtin("Math"), "random", r_5)
			J.exc_restore(_xs179)
			J.fcall(eq_4, [(a_4.get("result") if a_4 is Dictionary else J.g(a_4, "result")), "failed"])
			J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern")), 1.0])
			J.fcall(eq_4, [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern"), 0.0), "Tunnel Rat|0"])
			J.fcall(eq_4, [L_GamePlayer.T_("spirits"), 1.0])
			var b_5 = J.fcall(corpse_1, [{}])
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), b_5)
			var r_6 = J.g(J.builtin("Math"), "random")
			var n_10 = [null]
			n_10[0] = 0.0
			var _f180 = func():
				var _t181 = J.n(n_10[0])
				n_10[0] = _t181 + 1.0
				return (0.999 if (_t181 is float and _t181 == 0.0) else 0.41)
			J.sk(J.builtin("Math"), "random", _f180)
			var _xs182 = J.exc_save()
			L_GameRuns.tryRaise((b_5.get("id") if b_5 is Dictionary else J.g(b_5, "id")))
			pass
			J.sk(J.builtin("Math"), "random", r_6)
			J.exc_restore(_xs182)
			J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern")), 1.0, "41: none"])
			J.fcall(near_3, [L_GameSpirit.spiritCh(J.fcall(corpse_1, [{"elite": true}])), L_GameSpirit.SPIRIT_CH_ELITE, 1.0e-9])
			J.fcall(eq_4, [L_GameSpirit.spiritCh(J.fcall(corpse_1, [{"boss": true, "base": "The Rat King"}])), 1.0])
			J.fcall(ok_4, [(not J.t(L_GameSpirit.spiritOk("Nobody In Particular"))), "no kit, no spirit"])
			J.fcall(ok_4, [L_GameSpirit.spiritOk("The Rat King")])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", J.mc_fill(J.new_array(L_GameSpirit.LANTERN), "Tunnel Rat|0"))
			var _f183 = func():
				return L_GameSpirit.spiritFrom(J.fcall(corpse_1, [{}]))
			J.fcall(ok_4, [(not J.t(J.fcall(R_1, [0.0, _f183]))), "full"])
			J.fcall(eq_4, [L_GameSpirit.lanternCap(), L_GameSpirit.LANTERN])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": L_GameSpirit.LANTERN_ALT_LV}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": L_GameSpirit.LANTERN_ALT_LV}]))
			J.fcall(eq_4, [L_GameSpirit.lanternCap(), J.add(L_GameSpirit.LANTERN, L_GameSpirit.LANTERN_ALT)])
			var _f184 = func():
				return L_GameSpirit.spiritFrom(J.fcall(corpse_1, [{}]))
			J.fcall(ok_4, [J.fcall(R_1, [0.0, _f184])])
			J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern")), J.add(L_GameSpirit.LANTERN, 1.0)])
			L_GameSpirit.SPIRIT_ON = false
			var _f185 = func():
				return L_GameSpirit.spiritFrom(J.fcall(corpse_1, [{}]))
			J.fcall(ok_4, [(not J.t(J.fcall(R_1, [0.0, _f185])))])
			L_GameSpirit.SPIRIT_ON = true
		J.fcall(test_4, ["Spirits: a failed raise leaves one (40%, elites 60%, bosses always), only of kinds with a kit; the lantern holds 6, 8 with the Altar at 4", _f176])
		var _f186 = func():
			J.fcall(fresh_4, [20.0])
			J.fcall(arena_3, [[J.fcall(foe_3, [])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", ["Tunnel Rat|0", "Tunnel Rat|0", "The Rat King|0"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", true)
			var m_6 = L_GameSpirit.spiritBank((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")
			J.fcall(ok_4, [J.mc_includes(m_6, "3 spirits banked")])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|0"), 2.0])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "The Rat King|0"), 1.0])
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 1.0, "three Souls, one essence"])
			J.fcall(eq_4, [L_GamePlayer.T_("essence"), 1.0])
			J.fcall(ok_4, [(not J.has_key(L_GameData.S, "soulB"))])
			J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern")), 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 2.0)
			L_GameSpirit.spiritBank((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "left")
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 1.0])
			J.fcall(eq_4, [(L_GameData.S.get("soulB") if L_GameData.S is Dictionary else J.g(L_GameData.S, "soulB")), 2.0, "two toward the next"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", ["Tunnel Rat|0"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 2.0)
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.spiritBank((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fell"), "lost")])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|0"), 2.0])
			J.fcall(eq_4, [(L_GameData.S.get("soulB") if L_GameData.S is Dictionary else J.g(L_GameData.S, "soulB")), 2.0, "no Souls from a fall"])
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "vesh", "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "vesh", "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", ["Tunnel Rat|0"])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.spiritBank((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fell"), "Vesh")])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|0"), 3.0])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "choir")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 2.0)
			L_GameSpirit.spiritBank((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "left")
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 3.0, "the Choir counts each twice: 2+4=6"])
			J.fcall(ok_4, [(not J.has_key(L_GameData.S, "soulB"))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", ["Tunnel Rat|1"])
			L_GameRuns.returnTown()
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|1"), 1.0, "returnTown banks"])
			J.fcall(invariants_3, [])
		J.fcall(test_4, ["Banking: home banks the lantern and unspent Souls as essence; a fall loses both, Vesh keeps the lantern, the Choir doubles essence", _f186])
		var _f187 = func():
			J.fcall(fresh_4, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Skeleton Guard|0": 2.0, "Tunnel Rat|5": 1.0, "The Rat King|0": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Skeleton Guard|0": 2.0, "Tunnel Rat|5": 1.0, "The Rat King|0": 1.0})
			J.fcall(wear, ["0-wa"])
			J.fcall(wear, ["0-aa"])
			J.fcall(wear, ["0-ta"])
			for K in J.iter(L_GameKits.KIT_IDS):
				var _t188 = (J.has_key(J.gi(L_GameSpirit.SOCK, K), "w") if J.t(J.gi(L_GameSpirit.SOCK, K)) else J.gi(L_GameSpirit.SOCK, K))
				J.fcall(ok_4, [(J.has_key(J.gi(L_GameSpirit.SOCK, K), "r") if J.t((J.has_key(J.gi(L_GameSpirit.SOCK, K), "a") if (_t188 is Array or _t188 is Dictionary or (_t188 and _t188 == _t188)) else _t188)) else (J.has_key(J.gi(L_GameSpirit.SOCK, K), "a") if (_t188 is Array or _t188 is Dictionary or (_t188 and _t188 == _t188)) else _t188)), ("all three slots: " + J.s(K))])
				pass
			J.fcall(eq_4, [(float(L_GameKits.KIT_IDS.size()) if L_GameKits.KIT_IDS is Array else J.length_(L_GameKits.KIT_IDS)), 16.0])
			var _f189 = func(K_1 = null):
				var _f190 = func(s_10 = null):
					return J.gi(J.gi(L_GameSpirit.SOCK, K_1), s_10)
				return J.mc_some(["w", "a", "r"], _f190)
			J.fcall(ok_4, [J.mc_every(L_GameKits.KIT_IDS, _f189), "every kit binds somewhere"])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.soBindWhy("Skeleton Guard|0", J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor")), "Altar")])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}]))
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.soBindWhy("Skeleton Guard|0", J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon")), "no power"), "a shield-bearer has no weapon power"])
			J.fcall(ok_4, [(not J.t(L_GameSpirit.soBind("Skeleton Guard|0", J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "u"))))])
			J.fcall(ok_4, [L_GameSpirit.soBind("Skeleton Guard|0", J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "u"))])
			J.fcall(eq_4, [J.g(J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "so"), "n"), "Skeleton Guard"])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Skeleton Guard|0"), 1.0])
			J.fcall(near_3, [L_GameSpirit.soV("ward"), (J.n(J.g(J.g((L_GameSpirit.SOCK.get("shield") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "shield")), "a"), "v")) * 0.6), 1.0e-9, "gate E: 60%"])
			J.fcall(ok_4, [L_GameSpirit.soBind("Skeleton Guard|0", J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "u"))])
			J.fcall(ok_4, [(not J.has_key((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Skeleton Guard|0")), "the pouch empties"])
			J.fcall(near_3, [L_GameSpirit.soV("mguard"), (J.n(J.g(J.g((L_GameSpirit.SOCK.get("shield") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "shield")), "r"), "v")) * 0.6), 1.0e-9])
			J.fcall(ok_4, [L_GameSpirit.soBind("Tunnel Rat|5", J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "u"))])
			J.fcall(eq_4, [J.g(J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "so"), "n"), "Tunnel Rat", "rebound"])
			J.fcall(eq_4, [L_GameSpirit.soV("mguard"), 0.0, "the old spirit is gone"])
			J.fcall(eq_4, [J.g(J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "so"), "t"), 5.0])
			var _f191 = func():
				var s_11 = J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "so")
				J.del(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "so")
				var v_1 = J.fcall(L_GameData.G, ["mpow"])
				J.sk(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "so", s_11)
				return v_1
			var g0_2 = J.fcall(_f191, [])
			J.fcall(ok_4, [J.gt(J.fcall(L_GameData.G, ["mpow"]), g0_2), "pack relic: a Minion power line"])
			J.fcall(eq_4, [L_GameSpirit.soStat(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), "mpow"), J.m_max_v([1.0, J.m_round((((J.n((L_GameData.ROLL_KEYS.get("mpow") if L_GameData.ROLL_KEYS is Dictionary else J.g(L_GameData.ROLL_KEYS, "mpow"))) * J.n((L_GameData.TM[0] if L_GameData.TM is Array and L_GameData.TM.size() > 0 else J.gi(L_GameData.TM, 0.0)))) * 1.0) * 1.0))])])
			J.fcall(ok_4, [L_GameSpirit.soBind("The Rat King|0", J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "u"))])
			J.fcall(eq_4, [L_GamePlayer.T_("bossSocket"), 1.0])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.soDesc(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon")), "echo")])
			var bag = J.fcall(give, ["1-wa"])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.soBindWhy("Tunnel Rat|0", bag), "No such spirit")])
			J.fcall(eq_4, [L_GamePlayer.T_("soKitN"), 2.0, "shield and pack"])
			J.fcall(eq_4, [L_GamePlayer.T_("socketed"), 4.0])
		J.fcall(test_4, ["Binding: each kit's power by slot, none where the kit has none; rebinding destroys the old spirit; a stat line adds to your stats", _f187])
		var _f192 = func():
			J.fcall(fresh_4, [20.0])
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 0.0}), 0.6, 1.0e-9])
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 5.0}), 1.0, 1.0e-9])
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 6.0}), 1.0, 1.0e-9])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", J.g((L_GameData.MASTERY[3] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 3 else J.gi(L_GameData.MASTERY, 3.0)), "at"))
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 5.0}), 1.5, 1.0e-9, "Ledgered"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", J.g((L_GameData.MASTERY[1] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 1 else J.gi(L_GameData.MASTERY, 1.0)), "at"))
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 5.0}), 1.1, 1.0e-9])
			J.fcall(near_3, [L_GameSpirit.soK({"n": "Tunnel Rat", "t": 5.0, "emp": 5.0}), (1.1 * 1.5), 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(wear, ["0-wa"])
			var it = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon")
			if it is Dictionary: it["so"] = {"n": "Tunnel Rat", "t": 0.0, "emp": 0.0}
			else: J.sk(it, "so", {"n": "Tunnel Rat", "t": 0.0, "emp": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 100.0
			else: J.sk(L_GameData.S, "essence", 100.0)
			var cs = []
			var i_8 = 0.0
			var _first193 = true
			while true:
				if not _first193:
					i_8 = J.n(i_8) + 1.0
					pass
				_first193 = false
				if not (J.lt(i_8, 6.0)):
					break
				var c_5 = L_GameSpirit.soEmpCost(it)
				J.mc_push(cs, c_5)
				if (c_5 != null):
					J.fcall(ok_4, [L_GameSpirit.soEmpower((it.get("u") if it is Dictionary else J.g(it, "u")))])
					pass
				else:
					J.fcall(ok_4, [(not J.t(L_GameSpirit.soEmpower((it.get("u") if it is Dictionary else J.g(it, "u")))))])
					pass
				pass
			J.fcall(eq_4, [J.mc_join(cs, ","), "3,5,7,9,11,"])
			J.fcall(eq_4, [J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 5.0])
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), (100.0 - 35.0)])
		J.fcall(test_4, ["Strength: gate, mastery and essence; empowering costs 3, 5, 7, 9, 11 and stops at 5", _f192])
		var _f194 = func():
			J.fcall(fresh_4, [20.0])
			J.fcall(wear, ["0-wa"])
			J.fcall(wear, ["0-aa"])
			J.fcall(wear, ["0-ta"])
			var W = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon")
			var A_ = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor")
			var Rl = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic")
			if W is Dictionary: W["so"] = {"n": "Shiv Cutpurse", "t": 5.0, "emp": 0.0}
			else: J.sk(W, "so", {"n": "Shiv Cutpurse", "t": 5.0, "emp": 0.0})
			J.fcall(arena_3, [[J.fcall(foe_3, []), J.fcall(foe_3, [])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soA", 0.0)
			var t_4 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			J.fcall(near_3, [L_GameSpirit.soStrikeK(t_4), J.add(1.0, J.g(J.g((L_GameSpirit.SOCK.get("ambush") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "ambush")), "w"), "v")), 1.0e-9])
			J.fcall(eq_4, [L_GameSpirit.soStrikeK(t_4), 1.0, "the first Strike only"])
			if W is Dictionary: W["so"] = {"n": "Tunnel Rat", "t": 5.0, "emp": 0.0}
			else: J.sk(W, "so", {"n": "Tunnel Rat", "t": 5.0, "emp": 0.0})
			J.fcall(mkMinion_3, [])
			J.fcall(mkMinion_3, [])
			J.fcall(near_3, [L_GameSpirit.soStrikeK(t_4), (1.0 + (J.n(J.g(J.g((L_GameSpirit.SOCK.get("pack") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "pack")), "w"), "v")) * 2.0)), 1.0e-9])
			if W is Dictionary: W["so"] = {"n": "Crypt Ghoul", "t": 5.0, "emp": 0.0}
			else: J.sk(W, "so", {"n": "Crypt Ghoul", "t": 5.0, "emp": 0.0})
			J.sk(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "dead", true)
			J.sk(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "hp", 0.0)
			J.fcall(near_3, [L_GameSpirit.soStrikeK(t_4), J.add(1.0, J.g(J.g((L_GameSpirit.SOCK.get("frenzy") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "frenzy")), "w"), "v")), 1.0e-9])
			if A_ is Dictionary: A_["so"] = {"n": "Skeleton Guard", "t": 5.0, "emp": 0.0}
			else: J.sk(A_, "so", {"n": "Skeleton Guard", "t": 5.0, "emp": 0.0})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
			L_GameSpirit.soRoom((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(J.g(J.g((L_GameSpirit.SOCK.get("shield") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "shield")), "a"), "v"))))])
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soA"), 0.0])
			if A_ is Dictionary: A_["so"] = {"n": "Thorn Troll", "t": 5.0, "emp": 0.0}
			else: J.sk(A_, "so", {"n": "Thorn Troll", "t": 5.0, "emp": 0.0})
			J.fcall(near_3, [L_GameSpirit.soReflect(), J.g(J.g((L_GameSpirit.SOCK.get("thorns") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "thorns")), "a"), "v"), 1.0e-9])
			if A_ is Dictionary: A_["so"] = {"n": "Tunnel Rat", "t": 5.0, "emp": 0.0}
			else: J.sk(A_, "so", {"n": "Tunnel Rat", "t": 5.0, "emp": 0.0})
			var d_1 = L_GameSpirit.soDr((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1000.0)
			J.fcall(eq_4, [d_1, J.m_round((1000.0 * (1.0 - (J.n(J.g(J.g((L_GameSpirit.SOCK.get("pack") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "pack")), "a"), "v")) * 2.0))))])
			if A_ is Dictionary: A_["so"] = {"n": "Warren Bandit", "t": 5.0, "emp": 0.0}
			else: J.sk(A_, "so", {"n": "Warren Bandit", "t": 5.0, "emp": 0.0})
			J.fcall(near_3, [L_GameSpirit.soDrain(), (1.0 - J.n(J.g(J.g((L_GameSpirit.SOCK.get("thief") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "thief")), "a"), "v"))), 1.0e-9])
			if Rl is Dictionary: Rl["so"] = {"n": "Shiv Cutpurse", "t": 5.0, "emp": 0.0}
			else: J.sk(Rl, "so", {"n": "Shiv Cutpurse", "t": 5.0, "emp": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS", 0.0)
			var s_12 = ((L_GameSkillsMarket.SKILL.get("blast") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "blast")) if J.t((L_GameSkillsMarket.SKILL.get("blast") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "blast"))) else (L_GameSkillsMarket.SKILLS[0] if L_GameSkillsMarket.SKILLS is Array and L_GameSkillsMarket.SKILLS.size() > 0 else J.gi(L_GameSkillsMarket.SKILLS, 0.0)))
			var c1 = L_GameFaithStory.skCost(s_12)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS", 1.0)
			var c2 = L_GameFaithStory.skCost(s_12)
			J.fcall(near_3, [c1, (J.n(c2) * (1.0 - J.n(J.g(J.g((L_GameSpirit.SOCK.get("ambush") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "ambush")), "r"), "v")))), 1.0e-9])
			if Rl is Dictionary: Rl["so"] = {"n": "Tide Acolyte", "t": 5.0, "emp": 0.0}
			else: J.sk(Rl, "so", {"n": "Tide Acolyte", "t": 5.0, "emp": 0.0})
			J.fcall(eq_4, [L_GameSpirit.soCurse(), 1.0])
			if Rl is Dictionary: Rl["so"] = {"n": "Crypt Ghoul", "t": 5.0, "emp": 0.0}
			else: J.sk(Rl, "so", {"n": "Crypt Ghoul", "t": 5.0, "emp": 0.0})
			J.fcall(eq_4, [L_GameSpirit.soFrenzy(), 1.0])
			if Rl is Dictionary: Rl["so"] = {"n": "Ash Husk", "t": 5.0, "emp": 0.0}
			else: J.sk(Rl, "so", {"n": "Ash Husk", "t": 5.0, "emp": 0.0})
			J.fcall(near_3, [L_GameSpirit.soCE(), J.add(1.0, J.g(J.g((L_GameSpirit.SOCK.get("bomb") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "bomb")), "r"), "v")), 1.0e-9])
			L_GameSpirit.SPIRIT_ON = false
			J.fcall(eq_4, [L_GameSpirit.soStrikeK(t_4), 1.0])
			J.fcall(eq_4, [L_GameSpirit.soDr((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1000.0), 1000.0])
			J.fcall(eq_4, [J.fcall(L_GameData.G, ["mpow"]), J.fcall(L_GameData.G, ["mpow"])])
			L_GameSpirit.SPIRIT_ON = true
		J.fcall(test_4, ["The rules: the first Strike, pack and frenzy, the ward at room start, damage taken, a skill's cost, drains, curses and frenzy turns", _f194])
		var _f195 = func():
			J.fcall(fresh_4, [20.0])
			J.fcall(wear, ["0-wa"])
			J.sk(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "so", {"n": "Warren Bandit", "t": 5.0, "emp": 0.0})
			J.fcall(arena_3, [[J.fcall(foe_3, [{"hp": 5.0}]), J.fcall(foe_3, [])], 0.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			L_GameSpirit.soStrikeAfter(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), 1.0)
			J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), J.m_round(J.g(J.g((L_GameSpirit.SOCK.get("thief") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "thief")), "w"), "v"))])
			J.sk(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "so", {"n": "Tallow Chandler", "t": 5.0, "emp": 0.0})
			J.fcall(arena_3, [[J.fcall(foe_3, [{"hp": 5.0}]), J.fcall(foe_3, [])], 0.0])
			var o_3 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0)
			var h0_4 = (o_3.get("hp") if o_3 is Dictionary else J.g(o_3, "hp"))
			L_GameRuns.act("strike")
			J.fcall(ok_4, [J.lt((o_3.get("hp") if o_3 is Dictionary else J.g(o_3, "hp")), h0_4), "the burst"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|0": 2.0, "Nope|0": 1.0, "Tunnel Rat|x": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|0": 2.0, "Nope|0": 1.0, "Tunnel Rat|x": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 4.0
			else: J.sk(L_GameData.S, "essence", 4.0)
			if L_GameData.S is Dictionary: L_GameData.S["soulB"] = 7.0
			else: J.sk(L_GameData.S, "soulB", 7.0)
			var _o196 = J.fcall(give, ["1-wa"])
			var _t197 = {"n": "Bad", "t": 0.0}
			if _o196 is Dictionary: _o196["so"] = _t197
			else: J.sk(_o196, "so", _t197)
			var _o198 = L_GameData.S
			var _t199 = J.n((_o198.get("uid") if _o198 is Dictionary else J.g(_o198, "uid")))
			if _o198 is Dictionary: _o198["uid"] = _t199 + 1.0
			else: J.sk(_o198, "uid", _t199 + 1.0)
			J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), {"u": (_t199 + 1.0), "id": "1-aa", "so": {"n": "Tunnel Rat", "t": 99.0, "emp": (-3.0)}})
			var j_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.gi((j_1.get("spirits") if j_1 is Dictionary else J.g(j_1, "spirits")), "Tunnel Rat|0"), 3.0, "the bad tier reads as 0"])
			J.fcall(ok_4, [(not J.has_key((j_1.get("spirits") if j_1 is Dictionary else J.g(j_1, "spirits")), "Nope|0"))])
			J.fcall(eq_4, [(j_1.get("essence") if j_1 is Dictionary else J.g(j_1, "essence")), 4.0])
			J.fcall(ok_4, [(not J.has_key(j_1, "soulB")), "out of range"])
			var _f200 = func(it_1 = null):
				return (J.eq(J.g((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so")), "n"), "Bad") if J.t((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so"))) else (it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so")))
			J.fcall(ok_4, [(not J.mc_some((j_1.get("inv") if j_1 is Dictionary else J.g(j_1, "inv")), _f200))])
			var _f201 = func(x_6 = null):
				return (x_6.get("so") if x_6 is Dictionary else J.g(x_6, "so"))
			var it_2 = J.mc_find((j_1.get("inv") if j_1 is Dictionary else J.g(j_1, "inv")), _f201)
			J.fcall(eq_4, [J.g((it_2.get("so") if it_2 is Dictionary else J.g(it_2, "so")), "t"), ((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0)])
			J.fcall(eq_4, [J.g((it_2.get("so") if it_2 is Dictionary else J.g(it_2, "so")), "emp"), 0.0])
			var g_7 = {}
			L_GameSpirit.spiritFix(g_7)
			J.fcall(ok_4, [((not J.has_key(g_7, "essence")) if J.t((not J.has_key(g_7, "spirits"))) else (not J.has_key(g_7, "spirits"))), "a new game has none"])
		J.fcall(test_4, ["A Strike with a bound spirit: mana, a burst on a kill; the save keeps and cleans spirits, essence and sockets", _f195])
		var _f202 = func():
			J.fcall(fresh_4, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|2": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 9.0
			else: J.sk(L_GameData.S, "essence", 9.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
			else: J.sk(L_UiIcons.ui, "tab", "market")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "spirits"
			else: J.sk(L_UiIcons.ui, "mk", "spirits")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = "Tunnel Rat|2"
			else: J.sk(L_UiIcons.ui, "spk", "Tunnel Rat|2")
			J.fcall(wear, ["0-wa"])
			J.sk(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "so", {"n": "The Rat King", "t": 0.0, "emp": 1.0})
			var h_8 = J.fcall(renderAll_3, ["spirits"])
			var _f203 = func(x_7 = null):
				return (not J.mc_includes(h_8, x_7))
			var miss = J.mc_filter(["Spirit Ledger", "9 Soul Essence", "data-a=\"sobind\"", "Soul socket", "data-a=\"soemp\""], _f203)
			J.fcall(eq_4, [J.mc_join(miss, ","), ""])
			J.fcall(arena_3, [[J.fcall(foe_3, [])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern", ["Tunnel Rat|0"])
			J.fcall(ok_4, [J.mc_includes(J.fcall(renderAll_3, ["battle"]), "Lantern 1/"), "the lantern"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var c_6 = J.fcall(cdx_2, ["kits"])
			var _t204 = J.mc_includes(c_6, "Soulbinding")
			var _t205 = (J.mc_includes(c_6, "Soul Essence") if (_t204 is Array or _t204 is Dictionary or (_t204 and _t204 == _t204)) else _t204)
			J.fcall(ok_4, [(J.mc_includes(c_6, "Banner-bearer") if (_t205 is Array or _t205 is Dictionary or (_t205 and _t205 == _t205)) else _t205), "codex"])
			for x_8 in J.iter(["Spirit Ledger", "Soul Essence", "Tunnel Rat's spirit drifts into your lantern (2/6).", "3 spirits banked in the Spirit Ledger.", "4 unspent Souls banked: +1 Soul Essence (1/3 toward the next).", "2 unspent Souls banked (2/3 toward the next).", "Your lantern went out when you fell: 2 spirits lost.", "Lantern Bearer", "King in a Gem", "Hoarder of Souls", "Bound Sixteen", "Minion power line", "Lantern 2/6", J.mcall(J.g((L_GameSpirit.SOCK.get("shield") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "shield")), "a"), "d", [0.05]), J.mcall(J.g((L_GameSpirit.SOCK.get("frenzy") if L_GameSpirit.SOCK is Dictionary else J.g(L_GameSpirit.SOCK, "frenzy")), "w"), "d", [0.05])]):
				J.fcall(ok_4, [(not J.eq(J.fcall(tr_2, [x_8]), x_8)), ("Turkish: " + J.s(x_8))])
				pass
			J.fcall(invariants_3, [])
		J.fcall(test_4, ["Spirits UI: the Spirit Ledger, the socket on the card, the lantern in battle, the Codex, titles and Turkish", _f202])
		var _f206 = func():
			J.fcall(fresh_4, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|0": 2.0, "Skeleton Guard|0": 1.0, "Ash Husk|0": 1.0, "Warren Bandit|0": 1.0, "The Rat King|0": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|0": 2.0, "Skeleton Guard|0": 1.0, "Ash Husk|0": 1.0, "Warren Bandit|0": 1.0, "The Rat King|0": 1.0})
			for K_2 in J.iter(L_GameKits.KIT_IDS):
				J.fcall(ok_4, [(J.g(J.gi(L_GameSpirit.SPELL, K_2), "d") if J.t(J.gi(L_GameSpirit.SPELL, K_2)) else J.gi(L_GameSpirit.SPELL, K_2)), ("a spell: " + J.s(K_2))])
				pass
			J.fcall(ok_4, [(L_GameSpirit.SPELL.get("B") if L_GameSpirit.SPELL is Dictionary else J.g(L_GameSpirit.SPELL, "B"))])
			J.fcall(ok_4, [L_GameSpirit.spellSlot("Tunnel Rat|0")])
			J.fcall(ok_4, [L_GameSpirit.spellSlot("Skeleton Guard|0")])
			J.fcall(ok_4, [L_GameSpirit.spellSlot("Ash Husk|0")])
			J.fcall(ok_4, [(not J.t(L_GameSpirit.spellSlot("Warren Bandit|0"))), "three"])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|0"), 1.0])
			J.fcall(ok_4, [(not J.has_key((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Skeleton Guard|0"))])
			J.fcall(ok_4, [L_GameSpirit.spellUnslot(0.0)])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Tunnel Rat|0"), 2.0])
			J.fcall(eq_4, [J.length_(L_GameSpirit.spellsL()), 2.0])
			J.fcall(ok_4, [L_GameSpirit.spellSlot("The Rat King|0")])
			var m_7 = J.fcall(mkMinion_3, [])
			J.fcall(arena_3, [[J.fcall(foe_3, []), J.fcall(foe_3, [])], 0.0])
			var a_5 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
			if a_5 is Dictionary: a_5["hp"] = J.m_round(J.div(J.n((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp"))), 2.0))
			else: J.sk(a_5, "hp", J.m_round(J.div(J.n((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp"))), 2.0)))
			var t0_1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
			var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			J.fcall(ok_4, [L_GameSpirit.castSpell(0.0)])
			J.fcall(ok_4, [J.ge((a_5.get("mw") if a_5 is Dictionary else J.g(a_5, "mw")), J.m_round((J.n((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp"))) * 0.25))), "the shield-bearer wards"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t0_1, "no turn"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), mana, "no mana"])
			J.fcall(eq_4, [J.length_(L_GameSpirit.spellsL()), 2.0, "spent"])
			J.fcall(ok_4, [(not J.t(L_GameSpirit.castSpell(0.0))), "one a room"])
			J.fcall(eq_4, [L_GameSpirit.spellWhy(), "One spirit spell a room."])
			L_GameSpirit.soRoom((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			var e_7 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			var o_4 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0)
			var h0_5 = (e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp"))
			var h1_1 = (o_4.get("hp") if o_4 is Dictionary else J.g(o_4, "hp"))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (e_7.get("id") if e_7 is Dictionary else J.g(e_7, "id")))
			J.fcall(ok_4, [L_GameSpirit.castSpell(0.0)])
			J.fcall(ok_4, [(J.lt((o_4.get("hp") if o_4 is Dictionary else J.g(o_4, "hp")), h1_1) if J.t(J.lt((e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp")), h0_5)) else J.lt((e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp")), h0_5)), "the bomber bursts"])
			L_GameSpirit.soRoom((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			var h2 = (e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp"))
			J.fcall(ok_4, [L_GameSpirit.castSpell(0.0)])
			J.fcall(ok_4, [J.lt((e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp")), h2), "the boss echo"])
			J.fcall(ok_4, [(not J.has_key(L_GameData.S, "spells")), "all spent"])
			J.fcall(eq_4, [L_GamePlayer.T_("spells"), 3.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spSt", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
			J.fcall(eq_4, [L_GameSpirit.soDr((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1000.0), J.m_round((1000.0 * J.n(L_GameSpirit.SPELL_STANCE)))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spTh", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
			J.fcall(ok_4, [J.ge(L_GameSpirit.soReflect(), L_GameSpirit.SPELL_THORN)])
			var r_7 = J.fcall(renderAll_3, ["battle"])
			J.fcall(ok_4, [J.mc_includes(r_7, "Lantern")])
		J.fcall(test_4, ["Spirit spells (PR B): three slotted from the Ledger, one a room for free, each kit fires once; unslotting gives it back", _f206])
		var _f207 = func():
			J.fcall(fresh_4, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|0": 12.0, "Skeleton Guard|0": 1.0, "The Rat King|0": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|0": 12.0, "Skeleton Guard|0": 1.0, "The Rat King|0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 100.0
			else: J.sk(L_GameData.S, "essence", 100.0)
			var mp = J.fcall(L_GameData.G, ["mpow"])
			var dr = L_GameFaithStory.xb("drp")
			J.fcall(ok_4, [L_GameSpirit.wispFree("Tunnel Rat|0")])
			J.fcall(eq_4, [J.g((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), "pack"), 1.0])
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 97.0])
			J.fcall(eq_4, [J.fcall(L_GameData.G, ["mpow"]), J.add(mp, 1.0), "+1% minion power"])
			J.fcall(ok_4, [L_GameSpirit.wispFree("Skeleton Guard|0")])
			J.fcall(eq_4, [L_GameFaithStory.xb("drp"), J.add(dr, 1.0)])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.wispWhy("The Rat King|0"), "boss")])
			var i_9 = 0.0
			var _first208 = true
			while true:
				if not _first208:
					i_9 = J.n(i_9) + 1.0
					pass
				_first208 = false
				if not (J.lt(i_9, 8.0)):
					break
				J.fcall(ok_4, [L_GameSpirit.wispFree("Tunnel Rat|0")])
				pass
			J.fcall(eq_4, [L_GameSpirit.wispN(), L_GameSpirit.WISP_MAX])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.wispWhy("Tunnel Rat|0"), "Ten")])
			J.fcall(eq_4, [L_GamePlayer.T_("wisps"), 10.0])
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.bossCallWhy("The Rat King"), "Ledgered")])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Rat King", J.g((L_GameData.MASTERY[3] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 3 else J.gi(L_GameData.MASTERY, 3.0)), "bossAt"))
			J.fcall(ok_4, [J.mc_includes(L_GameSpirit.bossCallable(), "The Rat King")])
			J.fcall(ok_4, [L_GameSpirit.bossCall("The Rat King")])
			J.fcall(eq_4, [J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "The Rat King|0"), 2.0])
			J.fcall(eq_4, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), ((100.0 - 30.0) - 20.0)])
			if L_GameData.S is Dictionary: L_GameData.S["spells"] = ["Tunnel Rat|0", "Bad|0", "Tunnel Rat|1", "Tunnel Rat|2", "Tunnel Rat|3"]
			else: J.sk(L_GameData.S, "spells", ["Tunnel Rat|0", "Bad|0", "Tunnel Rat|1", "Tunnel Rat|2", "Tunnel Rat|3"])
			J.sk((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), "pack", 50.0)
			var j_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.length_((j_2.get("spells") if j_2 is Dictionary else J.g(j_2, "spells"))), L_GameSpirit.SPELL_MAX])
			J.fcall(ok_4, [(not J.mc_includes((j_2.get("spells") if j_2 is Dictionary else J.g(j_2, "spells")), "Bad|0"))])
			var _f209 = func(a_6 = null, b_6 = null):
				return J.add(a_6, b_6)
			J.fcall(eq_4, [J.mc_reduce(J.call_static("Object", "values", [(j_2.get("wisps") if j_2 is Dictionary else J.g(j_2, "wisps"))]), _f209, 0.0), L_GameSpirit.WISP_MAX])
			var g_8 = {}
			L_GameSpirit.spellFix(g_8)
			J.fcall(ok_4, [((not J.has_key(g_8, "wisps")) if J.t((not J.has_key(g_8, "spells"))) else (not J.has_key(g_8, "spells")))])
			L_GameSpirit.SPIRIT_ON = false
			J.fcall(eq_4, [L_GameSpirit.wispB("mpow"), 0.0])
			L_GameSpirit.SPIRIT_ON = true
		J.fcall(test_4, ["Wisps (PR B): a spirit and 3 essence, a buff by kit, ten in all; a Ledgered boss called back for 20 essence; the save", _f207])
		var _f210 = func():
			J.fcall(fresh_4, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"altar": 1.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|0": 2.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|0": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 50.0
			else: J.sk(L_GameData.S, "essence", 50.0)
			if L_GameData.S is Dictionary: L_GameData.S["wisps"] = {"pack": 2.0}
			else: J.sk(L_GameData.S, "wisps", {"pack": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["spells"] = ["Tunnel Rat|0"]
			else: J.sk(L_GameData.S, "spells", ["Tunnel Rat|0"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Rat King", J.g((L_GameData.MASTERY[3] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 3 else J.gi(L_GameData.MASTERY, 3.0)), "bossAt"))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
			else: J.sk(L_UiIcons.ui, "tab", "market")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "spirits"
			else: J.sk(L_UiIcons.ui, "mk", "spirits")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = "Tunnel Rat|0"
			else: J.sk(L_UiIcons.ui, "spk", "Tunnel Rat|0")
			var h_9 = J.fcall(renderAll_3, ["ledger"])
			var _f211 = func(x_9 = null):
				return (not J.mc_includes(h_9, x_9))
			var miss_1 = J.mc_filter(["data-a=\"spslot\"", "data-a=\"wisp\"", "data-a=\"spun\"", "Wisps", "data-a=\"bcall\"", "+2% minion power"], _f211)
			J.fcall(eq_4, [J.mc_join(miss_1, ","), ""])
			J.fcall(arena_3, [[J.fcall(foe_3, [])], 0.0])
			J.fcall(ok_4, [J.mc_includes(J.fcall(renderAll_3, ["battle"]), "data-a=\"spell\"")])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var c_7 = J.fcall(cdx_2, ["kits"])
			var _t212 = J.mc_includes(c_7, "Spirit spells")
			J.fcall(ok_4, [(J.mc_includes(c_7, "Wisps") if (_t212 is Array or _t212 is Dictionary or (_t212 and _t212 == _t212)) else _t212), "codex"])
			for x_10 in J.iter(["Spirit spells", "Wisps", "Will-o'-Wisp", "Spirit spell: Tunnel Rat's spirit is spent, your army surges.", "Slot as a spell (1/3)", "Free as a wisp (+1% minion power) · 3 essence", "Call a boss back · 20 essence", J.g((L_GameSpirit.SPELL.get("stance") if L_GameSpirit.SPELL is Dictionary else J.g(L_GameSpirit.SPELL, "stance")), "d"), J.g((L_GameSpirit.SPELL.get("B") if L_GameSpirit.SPELL is Dictionary else J.g(L_GameSpirit.SPELL, "B")), "d")]):
				J.fcall(ok_4, [(not J.eq(J.fcall(tr_2, [x_10]), x_10)), ("Turkish: " + J.s(x_10))])
				pass
			J.fcall(invariants_3, [])
		J.fcall(test_4, ["Spirits UI (PR B): slotting, wisps and calling a boss in the Ledger; spells in battle; the Codex and Turkish", _f210])
	J.fcall(_f167, [])
	var _f213 = func():
		var _d214 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d214.get("test") if _d214 is Dictionary else J.g(_d214, "test"))
		var ok_5 = (_d214.get("ok") if _d214 is Dictionary else J.g(_d214, "ok"))
		var eq_5 = (_d214.get("eq") if _d214 is Dictionary else J.g(_d214, "eq"))
		var near_4 = (_d214.get("near") if _d214 is Dictionary else J.g(_d214, "near"))
		var fix_2 = (_d214.get("fix") if _d214 is Dictionary else J.g(_d214, "fix"))
		var seq_1 = (_d214.get("seq") if _d214 is Dictionary else J.g(_d214, "seq"))
		var fresh_5 = (_d214.get("fresh") if _d214 is Dictionary else J.g(_d214, "fresh"))
		var setLvl_1 = (_d214.get("setLvl") if _d214 is Dictionary else J.g(_d214, "setLvl"))
		var foe_4 = (_d214.get("foe") if _d214 is Dictionary else J.g(_d214, "foe"))
		var arena_4 = (_d214.get("arena") if _d214 is Dictionary else J.g(_d214, "arena"))
		var mkMinion_4 = (_d214.get("mkMinion") if _d214 is Dictionary else J.g(_d214, "mkMinion"))
		var renderAll_4 = (_d214.get("renderAll") if _d214 is Dictionary else J.g(_d214, "renderAll"))
		var cdx_3 = (_d214.get("cdx") if _d214 is Dictionary else J.g(_d214, "cdx"))
		var invariants_4 = (_d214.get("invariants") if _d214 is Dictionary else J.g(_d214, "invariants"))
		var eventScene_1 = (_d214.get("eventScene") if _d214 is Dictionary else J.g(_d214, "eventScene"))
		var _f215 = func(n_11 = null):
			var i_10 = 0.0
			var _first216 = true
			while true:
				if not _first216:
					i_10 = J.n(i_10) + 1.0
					pass
				_first216 = false
				if not (J.lt(i_10, n_11)):
					break
				J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
				J.fcall(fix_2, [0.99])
				L_GameRuns.roomWon()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				pass
		var win = _f215
		var _f217 = func():
			J.fcall(setLvl_1, [10.0])
			var a_7 = J.fcall(mkMinion_4, [{"nick": "Thane", "lvl": 10.0}])
			var b_7 = J.fcall(mkMinion_4, [{"nick": "Brine", "lvl": 10.0}])
			return [a_7, b_7]
		var pair = _f217
		var _f218 = func():
			var _d219 = J.fcall(pair, [])
			var a_8 = (_d219[0] if _d219 is Array and _d219.size() > 0 else J.gi(_d219, 0.0))
			var b_8 = (_d219[1] if _d219 is Array and _d219.size() > 1 else J.gi(_d219, 1.0))
			J.fcall(win, [L_GameFaithStory.BOND_ROOMS])
			return [a_8, b_8]
		var bonded = _f218
		var _f220 = func():
			var _f221 = func():
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
				else: J.sk(L_Scenes.VIEW, "army", "cards")
				var _d222 = J.fcall(pair, [])
				var a_9 = (_d222[0] if _d222 is Array and _d222.size() > 0 else J.gi(_d222, 0.0))
				var b_9 = (_d222[1] if _d222 is Array and _d222.size() > 1 else J.gi(_d222, 1.0))
				var atk = (a_9.get("atk") if a_9 is Dictionary else J.g(a_9, "atk"))
				J.fcall(win, [(J.n(L_GameFaithStory.BOND_ROOMS) - 1.0)])
				J.fcall(ok_5, [((not J.t((b_9.get("bond") if b_9 is Dictionary else J.g(b_9, "bond")))) if J.t((not J.t((a_9.get("bond") if a_9 is Dictionary else J.g(a_9, "bond"))))) else (not J.t((a_9.get("bond") if a_9 is Dictionary else J.g(a_9, "bond"))))), "not yet"])
				J.fcall(eq_5, [J.gi((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT")), L_GameFaithStory.bondKey((a_9.get("uid") if a_9 is Dictionary else J.g(a_9, "uid")), (b_9.get("uid") if b_9 is Dictionary else J.g(b_9, "uid")))), (J.n(L_GameFaithStory.BOND_ROOMS) - 1.0)])
				J.fcall(win, [1.0])
				J.fcall(eq_5, [J.g((a_9.get("bond") if a_9 is Dictionary else J.g(a_9, "bond")), "u"), (b_9.get("uid") if b_9 is Dictionary else J.g(b_9, "uid"))])
				J.fcall(eq_5, [J.g((b_9.get("bond") if b_9 is Dictionary else J.g(b_9, "bond")), "u"), (a_9.get("uid") if a_9 is Dictionary else J.g(a_9, "uid"))])
				var c_8 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [a_9])])
				J.del(c_8, "bond")
				L_GamePlayer.syncMinion(c_8)
				J.fcall(near_4, [(a_9.get("atk") if a_9 is Dictionary else J.g(a_9, "atk")), (J.n((c_8.get("atk") if c_8 is Dictionary else J.g(c_8, "atk"))) * J.n(J.add(1.0, L_GameFaithStory.BOND_ATK))), 1.0])
				var _t223 = J.gt(L_GameFaithStory.bondMul(a_9), 1.0)
				J.fcall(ok_5, [(J.eq(L_GameFaithStory.bondMul(c_8), 1.0) if (_t223 is Array or _t223 is Dictionary or (_t223 and _t223 == _t223)) else _t223), "stronger"])
				J.fcall(invariants_4, ["bonded"])
				var c_9 = J.fcall(mkMinion_4, [{"nick": "Third"}])
				J.fcall(win, [J.add(L_GameFaithStory.BOND_ROOMS, 2.0)])
				J.fcall(ok_5, [(not J.t((c_9.get("bond") if c_9 is Dictionary else J.g(c_9, "bond")))), "no free partner: one bond each"])
				J.fcall(eq_5, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT"))])), 0.0, "pairs with a bonded minion are not counted"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
				else: J.sk(L_UiIcons.ui, "tab", "army")
				var h_10 = J.fcall(renderAll_4, ["army with bonds"])
				var _t224 = J.mc_includes(h_10, "Bonded: Brine")
				J.fcall(ok_5, [(J.mc_includes(h_10, "Bonded: Thane") if (_t224 is Array or _t224 is Dictionary or (_t224 and _t224 == _t224)) else _t224), "chips"])
				var _t225 = J.mc_test(_RE24, h_10)
				J.fcall(ok_5, [(J.mc_includes(h_10, "Thane &amp; Brine") if (_t225 is Array or _t225 is Dictionary or (_t225 and _t225 == _t225)) else _t225), "Army tab section"])
				var d_2 = J.fcall(mkMinion_4, [{"nick": "Dusk"}])
				J.fcall(win, [3.0])
				J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_4, ["near"]), (("Third &amp; Dusk: 3/" + J.s(L_GameFaithStory.BOND_ROOMS)) + " rooms together")), "closest pairs"])
			var _f226 = func():
				var _d227 = J.fcall(pair, [])
				var a_10 = (_d227[0] if _d227 is Array and _d227.size() > 0 else J.gi(_d227, 0.0))
				var b_10 = (_d227[1] if _d227 is Array and _d227.size() > 1 else J.gi(_d227, 1.0))
				J.fcall(win, [5.0])
				if a_10 is Dictionary: a_10["hp"] = 0.0
				else: J.sk(a_10, "hp", 0.0)
				J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
				if a_10 is Dictionary: a_10["hp"] = 0.0
				else: J.sk(a_10, "hp", 0.0)
				J.fcall(fix_2, [0.99])
				L_GameRuns.roomWon()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(eq_5, [J.gi((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT")), L_GameFaithStory.bondKey((a_10.get("uid") if a_10 is Dictionary else J.g(a_10, "uid")), (b_10.get("uid") if b_10 is Dictionary else J.g(b_10, "uid")))), 5.0, "a downed minion shares nothing"])
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [a_10]
				else: J.sk(L_GameData.S, "reserve", [a_10])
				var _f228 = func(m_8 = null):
					return (not J.eq(m_8, a_10))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f228)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f228))
				J.fcall(win, [4.0])
				J.fcall(eq_5, [J.gi((L_GameData.S.get("bondT") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bondT")), L_GameFaithStory.bondKey((a_10.get("uid") if a_10 is Dictionary else J.g(a_10, "uid")), (b_10.get("uid") if b_10 is Dictionary else J.g(b_10, "uid")))), 5.0, "paused, not lost, in the Reserve"])
			return J.fcall(J.get_global("steps"), [["two minions standing together for 25 won rooms bond, one partner each, +5% attack, shown on cards and the Army tab", _f221], ["downed, benched or raiding minions do not count; the Reserve pauses the count", _f226]])
		J.fcall(test_5, ["Bonds: two minions standing together for 25 won rooms bond, one partner each, +5% attack, shown on cards and the Army tab (and 1 more)", _f220])
		var _f229 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			var _d230 = J.fcall(bonded, [])
			var a_11 = (_d230[0] if _d230 is Array and _d230.size() > 0 else J.gi(_d230, 0.0))
			var b_11 = (_d230[1] if _d230 is Array and _d230.size() > 1 else J.gi(_d230, 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 7.0
			else: J.sk(L_GameData.S, "day", 7.0)
			var base_2 = J.div(J.n((b_11.get("atk") if b_11 is Dictionary else J.g(b_11, "atk"))), J.n(J.add(1.0, L_GameFaithStory.BOND_ATK)))
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
			if a_11 is Dictionary: a_11["hp"] = 0.0
			else: J.sk(a_11, "hp", 0.0)
			J.fcall(fix_2, [0.0])
			L_GameRuns.roomWon()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ok_5, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_11))])
			J.fcall(eq_5, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "bd"), "Brine"])
			J.fcall(ok_5, [(not J.t((b_11.get("bond") if b_11 is Dictionary else J.g(b_11, "bond")))), "free to bond again"])
			J.fcall(eq_5, [J.g((b_11.get("mood") if b_11 is Dictionary else J.g(b_11, "mood")), "k"), "v"])
			J.fcall(near_4, [(b_11.get("atk") if b_11 is Dictionary else J.g(b_11, "atk")), (J.n(base_2) * J.n(J.add(1.0, L_GameFaithStory.BOND_VENGE))), 2.0])
			var _f231 = func(n_12 = null):
				return J.eq((n_12.get("m") if n_12 is Dictionary else J.g(n_12, "m")), "Brine saw Thane fall and is Vengeful until dawn.")
			J.fcall(ok_5, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f231)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_4, ["vengeful"]), "Vengeful: Thane")])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_4, ["memorial"]), "Bonded to Brine")])
			J.fcall(invariants_4, ["vengeful"])
			L_GamePlayer.endDay()
			J.fcall(ok_5, [(not J.t((b_11.get("mood") if b_11 is Dictionary else J.g(b_11, "mood")))), "gone at dawn"])
			J.fcall(near_4, [(b_11.get("atk") if b_11 is Dictionary else J.g(b_11, "atk")), base_2, 2.0])
			J.fcall(invariants_4, ["dawn"])
		J.fcall(test_5, ["Bonds: a partner lost in the same fight makes the survivor Vengeful until dawn; the Memorial names the bond", _f229])
		var _f232 = func():
			var _d233 = J.fcall(bonded, [])
			var a_12 = [(_d233[0] if _d233 is Array and _d233.size() > 0 else J.gi(_d233, 0.0))]
			var b_12 = [(_d233[1] if _d233 is Array and _d233.size() > 1 else J.gi(_d233, 1.0))]
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 4.0
			else: J.sk(L_GameData.S, "day", 4.0)
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [b_12[0]]
			else: J.sk(L_GameData.S, "reserve", [b_12[0]])
			var _f234 = func(m_9 = null):
				return (not J.eq(m_9, b_12[0]))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f234)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f234))
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
			J.sk(a_12[0], "hp", 0.0)
			J.fcall(fix_2, [0.0])
			L_GameRuns.roomWon()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(eq_5, [J.g(J.g(b_12[0], "mood"), "k"), "g"])
			J.fcall(eq_5, [J.g(J.g(b_12[0], "mood"), "u"), 5.0, "through tomorrow"])
			L_GamePlayer.endDay()
			J.fcall(eq_5, [(J.g(J.g(b_12[0], "mood"), "k") if J.t(J.g(b_12[0], "mood")) else J.g(b_12[0], "mood")), "g", "still grieving on day 5"])
			L_GamePlayer.endDay()
			J.fcall(ok_5, [(not J.t(J.g(b_12[0], "mood"))), "over on day 6"])
			J.fcall(fresh_5, [])
			var _t235 = J.fcall(bonded, [])
			a_12[0] = (_t235[0] if _t235 is Array and _t235.size() > 0 else J.gi(_t235, 0.0))
			b_12[0] = (_t235[1] if _t235 is Array and _t235.size() > 1 else J.gi(_t235, 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"2": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"2": 1.0}})
			var _f236 = func(m_10 = null):
				return ((not J.eq(m_10, b_12[0])) if J.t((not J.eq(m_10, a_12[0]))) else (not J.eq(m_10, a_12[0])))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f236)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f236))
			var c_10 = J.fcall(mkMinion_4, [{"elite": true, "traits": ["commander"], "lvl": 10.0}])
			var _f237 = func(m_11 = null):
				return (not J.eq(m_11, c_10))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f237)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f237))
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c_10, a_12[0]], "odds": 0.5, "res": [], "saved": 1.0}]
			else: J.sk(L_GameData.S, "raids", [{"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c_10, a_12[0]], "odds": 0.5, "res": [], "saved": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [b_12[0]]
			else: J.sk(L_GameData.S, "reserve", [b_12[0]])
			J.fcall(seq_1, [[0.0, 0.99, 0.0], 0.0])
			L_GamePlayer.endDay()
			var _f238 = func(e_8 = null):
				return (J.eq((e_8.get("bd") if e_8 is Dictionary else J.g(e_8, "bd")), "Brine") if J.t(J.eq((e_8.get("nick") if e_8 is Dictionary else J.g(e_8, "nick")), "Thane")) else J.eq((e_8.get("nick") if e_8 is Dictionary else J.g(e_8, "nick")), "Thane"))
			J.fcall(ok_5, [J.mc_some((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f238), "on the raid"])
			J.fcall(eq_5, [(J.g(J.g(b_12[0], "mood"), "k") if J.t(J.g(b_12[0], "mood")) else J.g(b_12[0], "mood")), "g"])
			J.fcall(eq_5, [J.g(J.g(b_12[0], "mood"), "u"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "news at dawn: grieves through the day that begins"])
			J.fcall(ok_5, [(not J.t(J.g(b_12[0], "bond")))])
			J.fcall(fresh_5, [])
			var _t239 = J.fcall(bonded, [])
			a_12[0] = (_t239[0] if _t239 is Array and _t239.size() > 0 else J.gi(_t239, 0.0))
			b_12[0] = (_t239[1] if _t239 is Array and _t239.size() > 1 else J.gi(_t239, 1.0))
			var _f240 = func(m_12 = null):
				return ((not J.eq(m_12, b_12[0])) if J.t((not J.eq(m_12, a_12[0]))) else (not J.eq(m_12, a_12[0])))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f240)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f240))
			var c2_1 = J.fcall(mkMinion_4, [{"elite": true, "traits": ["commander"], "lvl": 10.0}])
			var _f241 = func(m_13 = null):
				return (not J.eq(m_13, c2_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f241)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f241))
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c2_1, a_12[0]], "odds": 0.5, "res": [], "saved": 1.0}, {"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [b_12[0]], "odds": 1.0, "res": []}]
			else: J.sk(L_GameData.S, "raids", [{"di": 2.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [c2_1, a_12[0]], "odds": 0.5, "res": [], "saved": 1.0}, {"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [b_12[0]], "odds": 1.0, "res": []}])
			J.fcall(seq_1, [[0.0, 0.99, 0.0], 0.0])
			L_GamePlayer.endDay()
			J.fcall(ok_5, [J.mc_includes(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), b_12[0])])
			J.fcall(eq_5, [(J.g(J.g(b_12[0], "mood"), "k") if J.t(J.g(b_12[0], "mood")) else J.g(b_12[0], "mood")), "g", "grieves on its return"])
			J.fcall(invariants_4, ["raid grief"])
		J.fcall(test_5, ["Bonds: a partner lost elsewhere (benched, or on a raid) leaves the survivor Grieving for a day", _f232])
		var _f242 = func():
			var _d243 = J.fcall(bonded, [])
			var a_13 = (_d243[0] if _d243 is Array and _d243.size() > 0 else J.gi(_d243, 0.0))
			var b_13 = (_d243[1] if _d243 is Array and _d243.size() > 1 else J.gi(_d243, 1.0))
			L_GameRuns.release((a_13.get("uid") if a_13 is Dictionary else J.g(a_13, "uid")))
			J.fcall(ok_5, [(not J.t((b_13.get("bond") if b_13 is Dictionary else J.g(b_13, "bond")))), "release"])
			J.fcall(invariants_4, ["released"])
			J.fcall(fresh_5, [])
			var _t244 = J.fcall(bonded, [])
			a_13 = (_t244[0] if _t244 is Array and _t244.size() > 0 else J.gi(_t244, 0.0))
			b_13 = (_t244[1] if _t244 is Array and _t244.size() > 1 else J.gi(_t244, 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			var k_5 = L_GamePhasesTown.fuse((a_13.get("uid") if a_13 is Dictionary else J.g(a_13, "uid")), (b_13.get("uid") if b_13 is Dictionary else J.g(b_13, "uid")))
			J.fcall(ok_5, [((not J.t((k_5.get("bond") if k_5 is Dictionary else J.g(k_5, "bond")))) if (k_5 is Array or k_5 is Dictionary or (k_5 and k_5 == k_5)) else k_5), "fused into one: no bond"])
			J.fcall(invariants_4, ["fused"])
			J.fcall(fresh_5, [])
			var _t245 = J.fcall(bonded, [])
			a_13 = (_t245[0] if _t245 is Array and _t245.size() > 0 else J.gi(_t245, 0.0))
			b_13 = (_t245[1] if _t245 is Array and _t245.size() > 1 else J.gi(_t245, 1.0))
			var g_9 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_5, [J.g(J.g(J.gi((g_9.get("army") if g_9 is Dictionary else J.g(g_9, "army")), 0.0), "bond"), "u"), (b_13.get("uid") if b_13 is Dictionary else J.g(b_13, "uid"))])
			J.fcall(eq_5, [J.g(J.g(J.gi((g_9.get("army") if g_9 is Dictionary else J.g(g_9, "army")), 1.0), "bond"), "u"), (a_13.get("uid") if a_13 is Dictionary else J.g(a_13, "uid"))])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.sk(J.gi((bad.get("army") if bad is Dictionary else J.g(bad, "army")), 0.0), "bond", {"u": 999.0})
			J.sk(J.gi((bad.get("army") if bad is Dictionary else J.g(bad, "army")), 1.0), "mood", {"k": "x", "u": "y"})
			if bad is Dictionary: bad["bondT"] = {"1-2": 5.0, "nope": 3.0, "3-4": (-1.0)}
			else: J.sk(bad, "bondT", {"1-2": 5.0, "nope": 3.0, "3-4": (-1.0)})
			if bad is Dictionary: bad["chains"] = {"priest": {"s": "spared", "d": "x"}, "deserter": {"s": "end"}, "bogus": {"s": "end"}}
			else: J.sk(bad, "chains", {"priest": {"s": "spared", "d": "x"}, "deserter": {"s": "end"}, "bogus": {"s": "end"}})
			var h_11 = L_GamePlayer.normalizeSave(bad)
			J.fcall(ok_5, [((not J.t(J.g(J.gi((h_11.get("army") if h_11 is Dictionary else J.g(h_11, "army")), 1.0), "bond"))) if J.t((not J.t(J.g(J.gi((h_11.get("army") if h_11 is Dictionary else J.g(h_11, "army")), 0.0), "bond")))) else (not J.t(J.g(J.gi((h_11.get("army") if h_11 is Dictionary else J.g(h_11, "army")), 0.0), "bond")))), "a one-sided bond is dropped on both"])
			J.fcall(ok_5, [(not J.t(J.g(J.gi((h_11.get("army") if h_11 is Dictionary else J.g(h_11, "army")), 1.0), "mood")))])
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [(h_11.get("bondT") if h_11 is Dictionary else J.g(h_11, "bondT"))]), "{\"1-2\":5}"])
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [(h_11.get("chains") if h_11 is Dictionary else J.g(h_11, "chains"))]), "{\"deserter\":{\"s\":\"end\"}}"])
			var old_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			var _f246 = func(m_14 = null):
				J.del(m_14, "bond")
			J.mc_forEach((old_1.get("army") if old_1 is Dictionary else J.g(old_1, "army")), _f246)
			J.del(old_1, "bondT")
			var o_5 = L_GamePlayer.normalizeSave(old_1)
			J.fcall(ok_5, [((not J.has_key(o_5, "chains")) if J.t((not J.has_key(o_5, "bondT"))) else (not J.has_key(o_5, "bondT"))), "old saves load unchanged"])
			var met = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if met is Dictionary: met["chains"] = {"deserter": {"s": "paid", "d": 5.0}, "priest": {"s": "end"}, "reliquary": {"s": "looted", "d": 4.0}}
			else: J.sk(met, "chains", {"deserter": {"s": "paid", "d": 5.0}, "priest": {"s": "end"}, "reliquary": {"s": "looted", "d": 4.0}})
			var js = J.call_static("JSON", "stringify", [(met.get("chains") if met is Dictionary else J.g(met, "chains"))])
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [J.g(L_GamePlayer.normalizeSave(met), "chains")]), js, "chains met out of CHAIN_IDS order keep their order through a reload"])
		J.fcall(test_5, ["Bonds: a release or a fusion breaks the bond; saves repair bond data and keep it", _f242])
		var _f247 = func():
			J.fcall(setLvl_1, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 3.0
			else: J.sk(L_GameData.S, "day", 3.0)
			J.fcall(eventScene_1, ["priest", 10.0])
			J.fcall(ok_5, [L_GameGateRules.resolveEvent("pass")])
			J.fcall(ok_5, [((not J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")))) if J.t((not J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))))) else (not J.t(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest")))), "walking past starts nothing"])
			J.fcall(eventScene_1, ["priest", 10.0])
			var _t248 = L_GamePlayer.pMax()
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", _t248)
			var hp = _t248
			J.fcall(ok_5, [L_GameGateRules.resolveEvent("spare")])
			J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest"), "s"), "spared"])
			J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest"), "d"), J.add(3.0, L_GameFaithStory.CHAIN_DAYS)])
			J.fcall(ok_5, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp)])
			var i_11 = [null]
			i_11[0] = 0.0
			var _first249 = true
			while true:
				if not _first249:
					i_11[0] = J.n(i_11[0]) + 1.0
					pass
				_first249 = false
				if not (J.lt(i_11[0], 30.0)):
					break
				var _f250 = func():
					return J.div(J.n(i_11[0]), 30.0)
				J.sk(J.builtin("Math"), "random", _f250)
				var id_3 = J.g(L_GameGateRules.rollEvent(), "id")
				J.fcall(ok_5, [((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, id_3), "chain"))) if J.t((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, id_3), "chain")))) else J.g(J.gi(L_GameGateRules.EVENTS, id_3), "start")), "no follow-up before its day"])
				pass
			var i_12 = [null]
			i_12[0] = 0.0
			var _first251 = true
			while true:
				if not _first251:
					i_12[0] = J.n(i_12[0]) + 1.0
					pass
				_first251 = false
				if not (J.lt(i_12[0], 30.0)):
					break
				var _f252 = func():
					return J.div(J.n(i_12[0]), 30.0)
				J.sk(J.builtin("Math"), "random", _f252)
				J.fcall(ok_5, [(not J.eq(J.g(L_GameGateRules.rollEvent(), "id"), "priest")), "a chosen first meeting does not come again"])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(3.0, L_GameFaithStory.CHAIN_DAYS)
			else: J.sk(L_GameData.S, "day", J.add(3.0, L_GameFaithStory.CHAIN_DAYS))
			J.fcall(fix_2, [0.0])
			J.fcall(eq_5, [L_GameFaithStory.chainDue(), "priest_back"])
			J.fcall(fix_2, [0.99])
			J.fcall(eq_5, [L_GameFaithStory.chainDue(), null, "only in some events"])
			J.fcall(eventScene_1, ["priest_back", 10.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", {"id": "priest_back"})
			J.fcall(ok_5, [L_GameGateRules.resolveEvent("pass")])
			J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest"), "s"), "spared", "a follow-up walked past keeps waiting"])
			J.fcall(eventScene_1, ["priest_back", 10.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", {"id": "priest_back"})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			J.fcall(ok_5, [L_GameGateRules.resolveEvent("bless")])
			J.fcall(eq_5, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax()])
			J.fcall(ok_5, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "bless")])
			J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest"), "s"), "end"])
			var _o253 = L_GameData.S
			var _t254 = J.add((_o253.get("day") if _o253 is Dictionary else J.g(_o253, "day")), 5.0)
			if _o253 is Dictionary: _o253["day"] = _t254
			else: J.sk(_o253, "day", _t254)
			J.fcall(fix_2, [0.0])
			J.fcall(eq_5, [L_GameFaithStory.chainDue(), null, "ended"])
			J.fcall(ok_5, [(not J.eq(J.g(L_GameGateRules.rollEvent(), "id"), "priest_back"))])
		J.fcall(test_5, ["Event chains: a first meeting chosen comes back days later as its follow-up, once, and ends; walking past starts nothing", _f247])
		var _f255 = func():
			var _f256 = func():
				J.fcall(setLvl_1, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 1.0
				else: J.sk(L_GameData.S, "day", 1.0)
				J.fcall(eventScene_1, ["reliquary", 10.0])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_5, [(not J.t(L_GameGateRules.resolveEvent("offer"))), "too poor"])
				J.fcall(ok_5, [J.mc_test(_RE25, J.gi(J.mc_match(J.fcall(renderAll_4, ["poor offer"]), _RE26), 0.0))])
				J.fcall(ok_5, [L_GameGateRules.resolveEvent("loot")])
				J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "reliquary"), "s"), "looted"])
				J.fcall(ok_5, [J.gt(J.g(L_GameData.S, "gold"), 0.0)])
				J.fcall(eventScene_1, ["deserter", 10.0])
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				J.fcall(ok_5, [L_GameGateRules.resolveEvent("pay")])
				J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "deserter"), "s"), "paid"])
				J.fcall(eventScene_1, ["priest", 10.0])
				J.fcall(ok_5, [L_GameGateRules.resolveEvent("finish")])
				J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), "priest"), "s"), "slain"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 10.0
				else: J.sk(L_GameData.S, "day", 10.0)
				var want = {"relic_curse": 1.0, "deserter_true": 1.0, "priest_kin": 1.0}
				var seen = {}
				var i_13 = [null]
				i_13[0] = 0.0
				var _first257 = true
				while true:
					if not _first257:
						i_13[0] = J.n(i_13[0]) + 1.0
						pass
					_first257 = false
					if not (J.lt(i_13[0], 60.0)):
						break
					var _f258 = func():
						var n_13 = [null]
						n_13[0] = 0.0
						var _f259 = func():
							var _t260 = J.n(n_13[0])
							n_13[0] = _t260 + 1.0
							var _t261 = J.gi([0.0, J.div(J.n(i_13[0]), 60.0)], _t260)
							return (_t261 if (_t261 is Array or _t261 is Dictionary or (_t261 and _t261 == _t261)) else 0.0)
						return _f259
					J.sk(J.builtin("Math"), "random", J.fcall(_f258, []))
					var id_4 = L_GameFaithStory.chainDue()
					if (id_4 is Array or id_4 is Dictionary or (id_4 and id_4 == id_4)):
						J.si(seen, id_4, 1.0)
						pass
					pass
				J.fcall(eq_5, [J.mc_join(J.mc_sort(J.call_static("Object", "keys", [seen]))), J.mc_join(J.mc_sort(J.call_static("Object", "keys", [want])))])
				for _it262 in J.iter([["relic_curse", "endure"], ["deserter_true", "take"], ["priest_kin", "pay"]]):
					var id_5 = (_it262[0] if _it262 is Array and _it262.size() > 0 else J.gi(_it262, 0.0))
					var ch = (_it262[1] if _it262 is Array and _it262.size() > 1 else J.gi(_it262, 1.0))
					J.fcall(eventScene_1, [id_5, 10.0])
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", {"id": id_5})
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
					J.fcall(ok_5, [L_GameGateRules.resolveEvent(ch), id_5])
					J.fcall(ok_5, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "done")])
					pass
				var _f263 = func(id_6 = null):
					return J.eq(J.g(J.gi((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")), id_6), "s"), "end")
				J.fcall(ok_5, [J.mc_every(["priest", "reliquary", "deserter"], _f263), "all three ended"])
				J.fcall(eq_5, [L_GameFaithStory.chainDue(), null])
				J.fcall(invariants_4, ["chains"])
				if L_GameData.S is Dictionary: L_GameData.S["chains"] = {"deserter": {"s": "fedFalse", "d": 1.0}}
				else: J.sk(L_GameData.S, "chains", {"deserter": {"s": "fedFalse", "d": 1.0}})
				J.fcall(eventScene_1, ["deserter_false", 10.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", {"id": "deserter_false"})
				var _t264 = L_GamePlayer.pMax()
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", _t264)
				var hp_1 = _t264
				J.fcall(ok_5, [L_GameGateRules.resolveEvent("fight")])
				J.fcall(ok_5, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp_1)])
			var _f265 = func():
				var h_12 = J.fcall(cdx_3, ["chains"])
				var _f266 = func(id_7 = null):
					return J.fcall(ok_5, [J.mc_includes(h_12, J.g(J.gi(L_GameGateRules.EVENTS, id_7), "name")), id_7])
				J.mc_forEach(L_GameFaithStory.CHAIN_IDS, _f266)
				J.fcall(ok_5, [J.mc_includes(h_12, "Not begun")])
				var _f267 = func(id_8 = null):
					J.fcall(ok_5, [(not J.mc_includes(h_12, J.g(J.gi(L_GameGateRules.EVENTS, id_8), "name"))), ("no spoiler " + J.s(id_8))])
					J.fcall(ok_5, [(not J.mc_includes(J.fcall(cdx_3, ["rooms"]), J.g(J.gi(L_GameGateRules.EVENTS, id_8), "name")))])
				J.mc_forEach(["priest_back", "priest_kin", "relic_curse", "relic_gift", "deserter_true", "deserter_false"], _f267)
				if L_GameData.S is Dictionary: L_GameData.S["chains"] = {"priest": {"s": "end"}, "deserter": {"s": "paid", "d": 9.0}}
				else: J.sk(L_GameData.S, "chains", {"priest": {"s": "end"}, "deserter": {"s": "paid", "d": 9.0}})
				var k_6 = J.fcall(cdx_3, ["chains"])
				var _t268 = J.mc_includes(k_6, "Ended")
				J.fcall(ok_5, [(J.mc_includes(k_6, "Waiting") if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268)])
				J.fcall(ok_5, [J.mc_includes(J.fcall(cdx_3, ["bonds"]), (J.s(L_GameFaithStory.BOND_ROOMS) + " won rooms"))])
			return J.fcall(J.get_global("steps"), [["each choice leads to its own follow-up, and paid choices need the gold", _f256], ["the Codex has a page that names the first meetings and their state, never the outcomes; the Doors page leaves chains out", _f265]])
		J.fcall(test_5, ["Event chains: each choice leads to its own follow-up, and paid choices need the gold (and 1 more)", _f255])
		var _f269 = func():
			J.fcall(setLvl_1, [20.0])
			var _f270 = func(x_11 = null, i_14 = null):
				return {"nick": ("N" + J.s(i_14)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "g": 0.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": 7.0}, _f270])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": 7.0}, _f270]))
			var m_15 = J.fcall(mkMinion_4, [{"nick": "Live", "lvl": 20.0}])
			var hp_2 = (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp"))
			var atk_1 = (m_15.get("atk") if m_15 is Dictionary else J.g(m_15, "atk"))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", (J.n((L_GameFaithStory.MAUS_COST[0] if L_GameFaithStory.MAUS_COST is Array and L_GameFaithStory.MAUS_COST.size() > 0 else J.gi(L_GameFaithStory.MAUS_COST, 0.0))) - 1.0))
			J.fcall(ok_5, [(not J.t(L_GameFaithStory.raiseMaus(0.0))), "too poor"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			J.fcall(ok_5, [J.mc_test(_RE27, J.fcall(renderAll_4, ["poor maus"])), "a disabled button"])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_5, [L_GameFaithStory.raiseMaus(0.0)])
			J.fcall(eq_5, [J.g(L_GameData.S, "gold"), (1000000.0 - J.n((L_GameFaithStory.MAUS_COST[0] if L_GameFaithStory.MAUS_COST is Array and L_GameFaithStory.MAUS_COST.size() > 0 else J.gi(L_GameFaithStory.MAUS_COST, 0.0))))])
			J.fcall(ok_5, [(not J.t(L_GameFaithStory.raiseMaus(0.0))), "one per name"])
			J.fcall(eq_5, [L_GameFaithStory.mausN(), 1.0])
			J.fcall(near_4, [(m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp")), (J.n(hp_2) * J.n(J.add(1.0, L_GameFaithStory.MAUS_K))), 1.0])
			J.fcall(ok_5, [J.gt((m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp")), hp_2), "stronger"])
			J.fcall(near_4, [(m_15.get("atk") if m_15 is Dictionary else J.g(m_15, "atk")), (J.n(atk_1) * J.n(J.add(1.0, L_GameFaithStory.MAUS_K))), 1.0])
			var i_15 = 1.0
			var _first271 = true
			while true:
				if not _first271:
					i_15 = J.n(i_15) + 1.0
					pass
				_first271 = false
				if not (J.lt(i_15, 7.0)):
					break
				L_GameFaithStory.raiseMaus(i_15)
				pass
			J.fcall(eq_5, [L_GameFaithStory.mausN(), L_GameFaithStory.MAUS_MAX])
			var _f272 = func(a_14 = null, b_14 = null):
				return J.add(a_14, b_14)
			J.fcall(eq_5, [J.g(L_GameData.S, "gold"), (1000000.0 - J.n(J.mc_reduce(L_GameFaithStory.MAUS_COST, _f272, 0.0)))])
			J.fcall(invariants_4, ["mausoleums"])
			J.mcall(L_UiInput.ACTIONS, "maus", ["6"])
			J.fcall(eq_5, [L_GameFaithStory.mausN(), L_GameFaithStory.MAUS_MAX])
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_4, ["maus"]), "Rests in a mausoleum"), "rests"])
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_4, ["maus"]), "Mausoleums: 5/5"), "note"])
			var _f273 = func(x_12 = null, i_16 = null):
				return {"nick": ("Z" + J.s(i_16)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "g": 0.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_slice(J.mc_concat((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f273])), 0.0, L_GamePhasesTown.MEM_MAX)
			else: J.sk(L_GameData.S, "memorial", J.mc_slice(J.mc_concat((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f273])), 0.0, L_GamePhasesTown.MEM_MAX))
			var x_13 = J.fcall(mkMinion_4, [{"nick": "Last"}])
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
			if x_13 is Dictionary: x_13["hp"] = 0.0
			else: J.sk(x_13, "hp", 0.0)
			J.fcall(fix_2, [0.0])
			L_GameRuns.roomWon()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(eq_5, [J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), L_GamePhasesTown.MEM_MAX])
			J.fcall(eq_5, [L_GameFaithStory.mausN(), L_GameFaithStory.MAUS_MAX, "a mausoleum name is never dropped"])
			var _f274 = func(e_9 = null):
				return (e_9.get("maus") if e_9 is Dictionary else J.g(e_9, "maus"))
			J.fcall(eq_5, [J.length_(J.mc_filter(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "memorial"), _f274)), L_GameFaithStory.MAUS_MAX])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			J.fcall(ok_5, [L_GamePlayer.startNGP(), "ngp"])
			J.fcall(eq_5, [L_GameFaithStory.mausN(), L_GameFaithStory.MAUS_MAX, "kept through New Game+"])
		J.fcall(test_5, ["Mausoleums: raised over a Memorial name in town, climbing costs, +2% minion HP and attack each, at most 5, kept through New Game+", _f269])
	J.fcall(_f213, [])

static var _RE0 = J.re("grants you rank 1", "")
static var _RE1 = J.re("rank 2\\/5", "")
static var _RE2 = J.re("dev-bar", "")
static var _RE3 = J.re("faith-l choir", "")
static var _RE4 = J.re("Long Night", "")
static var _RE5 = J.re("Hospice", "")
static var _RE6 = J.re("Last Light is a candle", "")
static var _RE7 = J.re("data-a=\"gcall\" data-k=\"eclipse\"", "")
static var _RE8 = J.re("data-a=\"gcall\" data-k=\"choirnight\"", "")
static var _RE9 = J.re("data-a=\"gward\"", "")
static var _RE10 = J.re("Captain:|shows you|foreseen", "")
static var _RE11 = J.re("Vesh's frost", "")
static var _RE12 = J.re("The gods in every house", "")
static var _RE13 = J.re("Second lines", "")
static var _RE14 = J.re("^Corruption 25: Stained \\(a test\\)", "")
static var _RE15 = J.re("corrRaised\\(c\\)", "")
static var _RE16 = J.re("corrSkill\\(id\\)", "")
static var _RE17 = J.re("corrRaid\\(\\)", "")
static var _RE18 = J.re("corrAltar", "")
static var _RE19 = J.re("corrBury", "")
static var _RE20 = J.re("corrMem\\(\\)", "")
static var _RE21 = J.re("phylWave\\(list,r\\)", "")
static var _RE22 = J.re("Bob", "")
static var _RE23 = J.re("phylEcho\\(e\\)", "")
static var _RE24 = J.re("id=\"h-bonds\"", "")
static var _RE25 = J.re("disabled", "")
static var _RE26 = J.re("data-k=\"offer\"[^>]*", "")
static var _RE27 = J.re("data-a=\"maus\"[^>]*disabled", "")
