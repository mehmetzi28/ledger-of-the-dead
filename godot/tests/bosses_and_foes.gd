# Translated from src/groups/bosses-and-foes.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_BossesAndFoes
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
				var di = 0.0
				var _first5 = true
				while true:
					if not _first5:
						di = J.n(di) + 1.0
						pass
					_first5 = false
					if not (J.lt(di, 6.0)):
						break
					J.fcall(setLvl, [30.0])
					var b = L_GameRuns.makeEnemy(di, 10.0, true)
					J.fcall(eq, [(b.get("abil") if b is Dictionary else J.g(b, "abil")), J.gi(L_GameGateRules.GATE_ABIL, di)])
					J.fcall(eq, [(b.get("abilT") if b is Dictionary else J.g(b, "abilT")), J.g(J.gi(L_GameGateRules.BOSS_ABIL, J.gi(L_GameGateRules.GATE_ABIL, di)), "every")])
					pass
			var _f6 = func():
				var b_1 = J.fcall(bossFight, [0.0])
				J.fcall(eq, [L_GameGateRules.bossTurn(b_1), false])
				J.fcall(eq, [L_GameGateRules.bossTurn(b_1), false])
				J.fcall(eq, [L_GameGateRules.bossTurn(b_1), true])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
				var i = 0.0
				var _first7 = true
				while true:
					if not _first7:
						i = J.n(i) + 1.0
						pass
					_first7 = false
					if not (J.lt(i, 5.0)):
						break
					L_GameGateRules.fireAbility(b_1, "swarm")
					pass
				J.fcall(eq, [(b_1.get("summoned") if b_1 is Dictionary else J.g(b_1, "summoned")), L_GameGateRules.SUMMON_CAP])
				J.fcall(ok, [(J.length_(L_GameRuns.liveFoes()) <= 5.0)])
				var _f8 = func(e = null):
					return J.fcall(ok, [(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if J.t(J.gt((e.get("atk") if e is Dictionary else J.g(e, "atk")), 0.0)) else J.gt((e.get("atk") if e is Dictionary else J.g(e, "atk")), 0.0))])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f8)
			var _f9 = func():
				var b_2 = J.fcall(bossFight, [1.0])
				var x = J.fcall(foe, [{"hp": 100.0}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), x)
				L_GameGateRules.fireAbility(b_2)
				J.fcall(eq, [(x.get("shield") if x is Dictionary else J.g(x, "shield")), 20.0])
				L_GameGateRules.fireAbility(b_2)
				L_GameGateRules.fireAbility(b_2)
				J.fcall(eq, [(x.get("shield") if x is Dictionary else J.g(x, "shield")), 40.0])
			var _f10 = func():
				var b_3 = J.fcall(bossFight, [2.0])
				var m = J.fcall(mkMinion, [{}])
				if m is Dictionary: m["maxHp"] = 100000.0
				else: J.sk(m, "maxHp", 100000.0)
				if m is Dictionary: m["hp"] = 100000.0
				else: J.sk(m, "hp", 100000.0)
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution", 1000.0)
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				var h = (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))
				L_GameGateRules.bossTurn(b_3)
				L_GameGateRules.bossTurn(b_3)
				J.fcall(eq, [L_GameGateRules.bossTurn(b_3), true])
				J.fcall(ok, [(b_3.get("charging") if b_3 is Dictionary else J.g(b_3, "charging"))])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), h, "warning only"])
				J.fcall(eq, [L_GameGateRules.bossTurn(b_3), true])
				J.fcall(ok, [(not J.t((b_3.get("charging") if b_3 is Dictionary else J.g(b_3, "charging"))))])
				J.fcall(ok, [J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), h)])
				J.fcall(ok, [J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 100000.0)])
				J.fcall(eq, [(b_3.get("abilT") if b_3 is Dictionary else J.g(b_3, "abilT")), J.g((L_GameGateRules.BOSS_ABIL.get("cinder") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "cinder")), "every")])
			var _f11 = func():
				var b_4 = J.fcall(bossFight, [3.0])
				if b_4 is Dictionary: b_4["hp"] = J.div(J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))), 2.0)
				else: J.sk(b_4, "hp", J.div(J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))), 2.0))
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				L_GameGateRules.fireAbility(b_4)
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 3.0])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.canUse("spear")))])
				J.fcall(eq, [(b_4.get("hp") if b_4 is Dictionary else J.g(b_4, "hp")), (J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))) * 0.6)])
				L_GameSkillsMarket.skillTick()
				L_GameSkillsMarket.skillTick()
				L_GameSkillsMarket.skillTick()
				J.fcall(ok, [L_GameSkillsMarket.canUse("spear"), "silence fades"])
			return J.fcall(J.get_global("steps"), [["each gate boss has its own move", _f4], ["Call the Swarm adds two foes, at most 4 per fight and 5 alive", _f6], ["Bone Wall shields every foe, capped at 40% of HP", _f9], ["Cinder Wave is telegraphed, then burns you and every minion", _f10], ["Hymn of Silence silences skills for 2 turns and mends foes", _f11]])
		J.fcall(test, ["Bosses: each gate boss has its own move; Call the Swarm adds two foes, at most 4 per fight and 5 alive (and 3 more)", _f3])
		var _f12 = func():
			var _f13 = func():
				var b_5 = J.fcall(bossFight, [4.0])
				if b_5 is Dictionary: b_5["hp"] = J.div(J.n((b_5.get("maxHp") if b_5 is Dictionary else J.g(b_5, "maxHp"))), 2.0)
				else: J.sk(b_5, "hp", J.div(J.n((b_5.get("maxHp") if b_5 is Dictionary else J.g(b_5, "maxHp"))), 2.0))
				L_GameGateRules.fireAbility(b_5)
				J.fcall(eq, [(b_5.get("hp") if b_5 is Dictionary else J.g(b_5, "hp")), (J.n((b_5.get("maxHp") if b_5 is Dictionary else J.g(b_5, "maxHp"))) * 0.65)])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 2.0])
			var _f14 = func():
				var b_6 = J.fcall(bossFight, [5.0])
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__1 is Dictionary: P__1["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__1, "hp", L_GamePlayer.pMax())
				L_GameGateRules.fireAbility(b_6)
				J.fcall(eq, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), (J.n(L_GamePlayer.pMax()) - J.m_round((J.m_round((J.n(L_GamePlayer.pMax()) * 0.45)) * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0))))), "Constitution trims it"])
				if P__1 is Dictionary: P__1["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__1, "hp", L_GamePlayer.pMax())
				if P__1 is Dictionary: P__1["shield"] = 100000.0
				else: J.sk(P__1, "shield", 100000.0)
				L_GameGateRules.fireAbility(b_6)
				J.fcall(eq, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), L_GamePlayer.pMax()])
			var _f15 = func():
				var b_7 = J.fcall(bossFight, [5.0])
				if b_7 is Dictionary: b_7["atk"] = 1000000.0
				else: J.sk(b_7, "atk", 1000000.0)
				if b_7 is Dictionary: b_7["abilT"] = 1.0
				else: J.sk(b_7, "abilT", 1.0)
				J.fcall(fix, [0.5])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__2.get("stats") if P__2 is Dictionary else J.g(P__2, "stats")), "constitution", 500.0)
				if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__2, "hp", L_GamePlayer.pMax())
				L_GameRuns.act("strike")
				J.fcall(ok, [(b_7.get("charging") if b_7 is Dictionary else J.g(b_7, "charging"))])
				J.fcall(eq, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), L_GamePlayer.pMax()])
			return J.fcall(J.get_global("steps"), [["Seedfall mends every foe and sprouts a new one", _f13], ["Royal Decree hits for 45% of max HP, and Bone Ward soaks it", _f14], ["a boss spends its turn charging instead of hitting", _f15]])
		J.fcall(test, ["Bosses: Seedfall mends every foe and sprouts a new one; Royal Decree hits for 45% of max HP, and Bone Ward soaks it; a boss spends its turn charging instead of hitting", _f12])
	J.fcall(_f1, [])
	var _f16 = func():
		var _d17 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d17.get("test") if _d17 is Dictionary else J.g(_d17, "test"))
		var ok_1 = (_d17.get("ok") if _d17 is Dictionary else J.g(_d17, "ok"))
		var eq_1 = (_d17.get("eq") if _d17 is Dictionary else J.g(_d17, "eq"))
		var near_1 = (_d17.get("near") if _d17 is Dictionary else J.g(_d17, "near"))
		var finite_1 = (_d17.get("finite") if _d17 is Dictionary else J.g(_d17, "finite"))
		var fmt_1 = (_d17.get("fmt") if _d17 is Dictionary else J.g(_d17, "fmt"))
		var BAD_TEXT_1 = (_d17.get("BAD_TEXT") if _d17 is Dictionary else J.g(_d17, "BAD_TEXT"))
		var cleanHTML_1 = (_d17.get("cleanHTML") if _d17 is Dictionary else J.g(_d17, "cleanHTML"))
		var mulberry32_1 = (_d17.get("mulberry32") if _d17 is Dictionary else J.g(_d17, "mulberry32"))
		var seed__1 = (_d17.get("seed") if _d17 is Dictionary else J.g(_d17, "seed"))
		var fix_1 = (_d17.get("fix") if _d17 is Dictionary else J.g(_d17, "fix"))
		var seq_1 = (_d17.get("seq") if _d17 is Dictionary else J.g(_d17, "seq"))
		var H_1 = (_d17.get("H") if _d17 is Dictionary else J.g(_d17, "H"))
		var fresh_1 = (_d17.get("fresh") if _d17 is Dictionary else J.g(_d17, "fresh"))
		var setLvl_1 = (_d17.get("setLvl") if _d17 is Dictionary else J.g(_d17, "setLvl"))
		var foe_1 = (_d17.get("foe") if _d17 is Dictionary else J.g(_d17, "foe"))
		var arena_1 = (_d17.get("arena") if _d17 is Dictionary else J.g(_d17, "arena"))
		var mkMinion_1 = (_d17.get("mkMinion") if _d17 is Dictionary else J.g(_d17, "mkMinion"))
		var corpse_1 = (_d17.get("corpse") if _d17 is Dictionary else J.g(_d17, "corpse"))
		var raiseScene_1 = (_d17.get("raiseScene") if _d17 is Dictionary else J.g(_d17, "raiseScene"))
		var wear_1 = (_d17.get("wear") if _d17 is Dictionary else J.g(_d17, "wear"))
		var give_1 = (_d17.get("give") if _d17 is Dictionary else J.g(_d17, "give"))
		var canon_1 = (_d17.get("canon") if _d17 is Dictionary else J.g(_d17, "canon"))
		var firstDiff_1 = (_d17.get("firstDiff") if _d17 is Dictionary else J.g(_d17, "firstDiff"))
		var renderAll_1 = (_d17.get("renderAll") if _d17 is Dictionary else J.g(_d17, "renderAll"))
		var TABS_1 = (_d17.get("TABS") if _d17 is Dictionary else J.g(_d17, "TABS"))
		var richState_1 = (_d17.get("richState") if _d17 is Dictionary else J.g(_d17, "richState"))
		var invariants_1 = (_d17.get("invariants") if _d17 is Dictionary else J.g(_d17, "invariants"))
		var NODE_1 = (_d17.get("NODE") if _d17 is Dictionary else J.g(_d17, "NODE"))
		var bossFight_1 = (_d17.get("bossFight") if _d17 is Dictionary else J.g(_d17, "bossFight"))
		var earn_1 = (_d17.get("earn") if _d17 is Dictionary else J.g(_d17, "earn"))
		var eventScene_1 = (_d17.get("eventScene") if _d17 is Dictionary else J.g(_d17, "eventScene"))
		var cursedRun_1 = (_d17.get("cursedRun") if _d17 is Dictionary else J.g(_d17, "cursedRun"))
		var wonRoom_1 = (_d17.get("wonRoom") if _d17 is Dictionary else J.g(_d17, "wonRoom"))
		var master_1 = (_d17.get("master") if _d17 is Dictionary else J.g(_d17, "master"))
		var board_1 = (_d17.get("board") if _d17 is Dictionary else J.g(_d17, "board"))
		var cdx_1 = (_d17.get("cdx") if _d17 is Dictionary else J.g(_d17, "cdx"))
		var _f18 = func():
			var _f19 = func():
				J.fcall(setLvl_1, [40.0])
				J.fcall(arena_1, [[J.fcall(foe_1, [])], 0.0])
				var e_1 = J.fcall(foe_1, [{"elite": true}])
				L_GamePhasesTown.affixAll([e_1])
				J.fcall(eq_1, [J.length_((e_1.get("aff") if e_1 is Dictionary else J.g(e_1, "aff"))), 1.0])
				J.fcall(ok_1, [J.gi(L_GamePhasesTown.AFFIX, J.gi((e_1.get("aff") if e_1 is Dictionary else J.g(e_1, "aff")), 0.0))])
				var n = J.fcall(foe_1, [])
				L_GamePhasesTown.affixAll([n])
				J.fcall(eq_1, [(n.get("aff") if n is Dictionary else J.g(n, "aff")), null, "ordinary foes have none"])
				L_GameRuns.flee()
				J.fcall(arena_1, [[J.fcall(foe_1, [])], 3.0])
				var d = J.fcall(foe_1, [{"elite": true}])
				L_GamePhasesTown.affixAll([d])
				J.fcall(eq_1, [J.length_((d.get("aff") if d is Dictionary else J.g(d, "aff"))), 2.0])
				J.fcall(ok_1, [(not J.eq(J.gi((d.get("aff") if d is Dictionary else J.g(d, "aff")), 0.0), J.gi((d.get("aff") if d is Dictionary else J.g(d, "aff")), 1.0)))])
				J.fcall(fix_1, [0.0])
				var s = J.fcall(foe_1, [{"elite": true, "hp": 1000.0}])
				L_GamePhasesTown.giveAffixes(s, 1.0)
				J.fcall(eq_1, [J.gi((s.get("aff") if s is Dictionary else J.g(s, "aff")), 0.0), "shielded"])
				J.fcall(eq_1, [(s.get("shield") if s is Dictionary else J.g(s, "shield")), 300.0])
				L_GameRuns.flee()
				J.fcall(fix_1, [0.05])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				var _f20 = func(x_1 = null):
					return (J.eq(J.length_((x_1.get("aff") if x_1 is Dictionary else J.g(x_1, "aff"))), 1.0) if J.t(((x_1.get("aff") if x_1 is Dictionary else J.g(x_1, "aff")) if J.t((x_1.get("elite") if x_1 is Dictionary else J.g(x_1, "elite"))) else (x_1.get("elite") if x_1 is Dictionary else J.g(x_1, "elite")))) else ((x_1.get("aff") if x_1 is Dictionary else J.g(x_1, "aff")) if J.t((x_1.get("elite") if x_1 is Dictionary else J.g(x_1, "elite"))) else (x_1.get("elite") if x_1 is Dictionary else J.g(x_1, "elite"))))
				J.fcall(ok_1, [(J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f20) if J.t(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))) else J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))), "spawned elites carry affixes"])
			var _f21 = func():
				var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), "constitution", 500.0)
				if P__3 is Dictionary: P__3["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__3, "hp", L_GamePlayer.pMax())
				var sp = J.fcall(foe_1, [{"elite": true, "aff": ["splitting"], "hp": 100.0, "atk": 10.0}])
				J.fcall(arena_1, [[sp, J.fcall(foe_1, [])]])
				if sp is Dictionary: sp["hp"] = 0.0
				else: J.sk(sp, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 4.0])
				var kids = J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 2.0)
				var _f22 = func(k = null):
					J.fcall(eq_1, [(k.get("maxHp") if k is Dictionary else J.g(k, "maxHp")), 35.0])
					J.fcall(eq_1, [(k.get("atk") if k is Dictionary else J.g(k, "atk")), 5.0])
					J.fcall(ok_1, [((not J.t((k.get("elite") if k is Dictionary else J.g(k, "elite")))) if J.t((k.get("split") if k is Dictionary else J.g(k, "split"))) else (k.get("split") if k is Dictionary else J.g(k, "split")))])
				J.mc_forEach(kids, _f22)
				var _f23 = func(k_1 = null):
					if k_1 is Dictionary: k_1["hp"] = 0.0
					else: J.sk(k_1, "hp", 0.0)
					return 0.0
				J.mc_forEach(kids, _f23)
				L_GameRuns.checkDeaths()
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 4.0, "copies do not split again"])
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")), 3.0])
				L_GameRuns.flee()
				var v = J.fcall(foe_1, [{"aff": ["vampiric"], "atk": 100.0, "hp": 100000.0}])
				J.fcall(arena_1, [[v]])
				if v is Dictionary: v["hp"] = J.div(J.n((v.get("maxHp") if v is Dictionary else J.g(v, "maxHp"))), 2.0)
				else: J.sk(v, "hp", J.div(J.n((v.get("maxHp") if v is Dictionary else J.g(v, "maxHp"))), 2.0))
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (v.get("id") if v is Dictionary else J.g(v, "id"))), "h"), 40.0, "heals 40% of a 100 hit"])
				L_GameRuns.flee()
				if P__3 is Dictionary: P__3["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__3, "hp", L_GamePlayer.pMax())
				var en = J.fcall(foe_1, [{"aff": ["enraged"], "atk": 100.0, "hp": 100000.0}])
				J.fcall(arena_1, [[en]])
				if en is Dictionary: en["hp"] = (J.n((en.get("maxHp") if en is Dictionary else J.g(en, "maxHp"))) * 0.4)
				else: J.sk(en, "hp", (J.n((en.get("maxHp") if en is Dictionary else J.g(en, "maxHp"))) * 0.4))
				var h_1 = (P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp"))
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(J.n(h_1) - J.n((P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")))), J.m_round((160.0 * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0)))), "60% harder below half (less your damage reduction)"])
				var w = J.fcall(foe_1, [{"aff": ["warded"]}])
				L_GameGateRules.addDot(w, "poison", 10.0, 3.0)
				J.fcall(eq_1, [(w.get("dots") if w is Dictionary else J.g(w, "dots")), null])
				var m_1 = J.fcall(mkMinion_1, [{"traits": ["warded"]}])
				L_GameGateRules.addDot(m_1, "bleed", 10.0, 2.0)
				J.fcall(eq_1, [(m_1.get("dots") if m_1 is Dictionary else J.g(m_1, "dots")), null])
				var o = J.fcall(foe_1, [])
				L_GameGateRules.addDot(o, "burn", 10.0, 2.0)
				J.fcall(ok_1, [(J.g((o.get("dots") if o is Dictionary else J.g(o, "dots")), "burn") if J.t((o.get("dots") if o is Dictionary else J.g(o, "dots"))) else (o.get("dots") if o is Dictionary else J.g(o, "dots")))])
			return J.fcall(J.get_global("steps"), [["every elite gets one (two deeper), and a shield matches its final HP", _f19], ["Splitting, Vampiric, Enraged and Warded do what they say", _f21]])
		J.fcall(test_1, ["Affixes: every elite gets one (two deeper), and a shield matches its final HP; Splitting, Vampiric, Enraged and Warded do what they say", _f18])
		var _f24 = func():
			var _f25 = func():
				var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__4.get("stats") if P__4 is Dictionary else J.g(P__4, "stats")), "constitution", 500.0)
				if P__4 is Dictionary: P__4["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__4, "hp", L_GamePlayer.pMax())
				J.fcall(arena_1, [[J.fcall(foe_1, [{"role": "striker", "atk": 10.0}])]])
				var m_2 = J.fcall(mkMinion_1, [{"role": "vanguard", "traits": ["warded"]}])
				if m_2 is Dictionary: m_2["maxHp"] = 100000.0
				else: J.sk(m_2, "maxHp", 100000.0)
				if m_2 is Dictionary: m_2["hp"] = 100000.0
				else: J.sk(m_2, "hp", 100000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
				J.fcall(fix_1, [0.1])
				L_GameRuns.act("strike")
				var _f26 = func(x_2 = null):
					return J.mc_test(_RE0, (x_2.get("m") if x_2 is Dictionary else J.g(x_2, "m")))
				var l = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f26)
				J.fcall(ok_1, [(J.mc_test(_RE1, (l.get("m") if l is Dictionary else J.g(l, "m"))) if (l is Array or l is Dictionary or (l and l == l)) else l), "a crit landed"])
				J.fcall(ok_1, [(not J.mc_test(_RE2, (l.get("m") if l is Dictionary else J.g(l, "m"))))])
				J.fcall(eq_1, [(m_2.get("dots") if m_2 is Dictionary else J.g(m_2, "dots")), null])
			var _f27 = func():
				var e_2 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[e_2]])
				var m_3 = J.fcall(mkMinion_1, [{"role": "vanguard", "traits": ["wrathful"], "lvl": 10.0}])
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var d1 = (J.n((e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp"))) - J.n((e_2.get("hp") if e_2 is Dictionary else J.g(e_2, "hp"))))
				if e_2 is Dictionary: e_2["hp"] = (e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp"))
				else: J.sk(e_2, "hp", (e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp")))
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
				if m_3 is Dictionary: m_3["hp"] = J.m_floor((J.n((m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))) * 0.4))
				else: J.sk(m_3, "hp", J.m_floor((J.n((m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))) * 0.4)))
				L_GameRuns.act("strike")
				var d2 = (J.n((e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp"))) - J.n((e_2.get("hp") if e_2 is Dictionary else J.g(e_2, "hp"))))
				J.fcall(ok_1, [J.gt(d2, d1), ((("wounded " + J.s(d2)) + " vs ") + J.s(d1))])
			var _f28 = func():
				var c = J.fcall(corpse_1, [{"elite": true, "aff": ["vampiric"]}])
				J.fcall(raiseScene_1, [[c], 20.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				J.fcall(ok_1, [J.mc_test(_RE3, J.fcall(renderAll_1, ["corpse"]))])
				J.fcall(fix_1, [0.0])
				L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")))
				J.fcall(eq_1, [(c.get("result") if c is Dictionary else J.g(c, "result")), "raised"])
				var m_4 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				var _t29 = J.mc_includes((m_4.get("traits") if m_4 is Dictionary else J.g(m_4, "traits")), "leech")
				J.fcall(ok_1, [(J.mc_includes((m_4.get("traits") if m_4 is Dictionary else J.g(m_4, "traits")), "thick") if (_t29 is Array or _t29 is Dictionary or (_t29 and _t29 == _t29)) else _t29), J.mc_join((m_4.get("traits") if m_4 is Dictionary else J.g(m_4, "traits")))])
				L_GameRuns.returnTown()
				J.fcall(arena_1, [[J.fcall(foe_1, [{"elite": true, "aff": ["enraged", "warded"]}])]])
				var h_2 = J.fcall(renderAll_1, ["elite"])
				var _t30 = J.mc_test(_RE4, h_2)
				J.fcall(ok_1, [(J.mc_test(_RE5, h_2) if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else _t30)])
				J.fcall(eq_1, [J.gi(J.g(L_GameGateRules.corpseOf(J.fcall(foe_1, [{"aff": ["warded"]}])), "aff"), 0.0), "warded"])
				J.fcall(eq_1, [J.g(L_GameGateRules.corpseOf(J.fcall(foe_1, [])), "aff"), null])
			var _f31 = func():
				var _f32 = func(a = null):
					J.fcall(ok_1, [J.mc_includes(L_GamePhasesTown.AFFIX_IDS, a), a])
					J.fcall(ok_1, [J.mc_includes(L_GameSkillsMarket.AFFIX_TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a), "trait")), a])
				J.mc_forEach(["plague", "sundering", "hexing", "swift"], _f32)
				var c_1 = J.fcall(corpse_1, [{"elite": true, "aff": ["plague"]}])
				J.fcall(raiseScene_1, [[c_1], 20.0])
				J.fcall(fix_1, [0.0])
				L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")))
				J.fcall(ok_1, [L_GameSkillsMarket.hasTrait(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0)), "necrotic")])
			return J.fcall(J.get_global("steps"), [["a Warded minion hit by a crit does not bleed, and the log does not claim it does", _f25], ["Wrathful minions hit harder while wounded", _f27], ["a raised elite keeps one of its affixes as a trait, and cards show them", _f28], ["Plaguebearer, Sundering, Hexing and Swift; raised, each becomes its own trait", _f31]])
		J.fcall(test_1, ["Affixes: a Warded minion hit by a crit does not bleed, and the log does not claim it does; Wrathful minions hit harder while wounded (and 2 more)", _f24])
	J.fcall(_f16, [])
	var _f33 = func():
		var test_2 = [null]
		var ok_2 = [null]
		var eq_2 = [null]
		var near_2 = [null]
		var finite_2 = [null]
		var fmt_2 = [null]
		var BAD_TEXT_2 = [null]
		var cleanHTML_2 = [null]
		var mulberry32_2 = [null]
		var seed__2 = [null]
		var fix_2 = [null]
		var seq_2 = [null]
		var H_2 = [null]
		var fresh_2 = [null]
		var setLvl_2 = [null]
		var foe_2 = [null]
		var arena_2 = [null]
		var mkMinion_2 = [null]
		var corpse_2 = [null]
		var raiseScene_2 = [null]
		var wear_2 = [null]
		var give_2 = [null]
		var canon_2 = [null]
		var firstDiff_2 = [null]
		var renderAll_2 = [null]
		var TABS_2 = [null]
		var richState_2 = [null]
		var invariants_2 = [null]
		var NODE_2 = [null]
		var bossFight_2 = [null]
		var earn_2 = [null]
		var eventScene_2 = [null]
		var cursedRun_2 = [null]
		var wonRoom_2 = [null]
		var master_2 = [null]
		var board_2 = [null]
		var cdx_2 = [null]
		var card = [null]
		var srEl = [null]
		var _fn34 = func(fn = null):
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["srCh"] = ""
			else: J.sk(L_GamePlayer.TAB, "srCh", "")
			var real = J.call_static("document", "getElementById", ["sr-live"])
			if (real is Array or real is Dictionary or (real and real == real)):
				return J.fcall(fn, [real])
				pass
			var el = {"textContent": ""}
			var g = J.g(J.builtin("document"), "getElementById")
			var _f35 = func(id = null):
				return (el if (id is String and id == "sr-live") else J.fcall(g, [id]))
			J.sk(J.builtin("document"), "getElementById", _f35)
			var _xs36 = J.exc_save()
			var _rv37 = J.fcall(fn, [el])
			J.sk(J.builtin("document"), "getElementById", g)
			return _rv37
			pass
			J.sk(J.builtin("document"), "getElementById", g)
			J.exc_restore(_xs36)
		srEl[0] = _fn34
		var _d38 = J.g(J.builtin("window"), "LOTD_T")
		test_2[0] = (_d38.get("test") if _d38 is Dictionary else J.g(_d38, "test"))
		ok_2[0] = (_d38.get("ok") if _d38 is Dictionary else J.g(_d38, "ok"))
		eq_2[0] = (_d38.get("eq") if _d38 is Dictionary else J.g(_d38, "eq"))
		near_2[0] = (_d38.get("near") if _d38 is Dictionary else J.g(_d38, "near"))
		finite_2[0] = (_d38.get("finite") if _d38 is Dictionary else J.g(_d38, "finite"))
		fmt_2[0] = (_d38.get("fmt") if _d38 is Dictionary else J.g(_d38, "fmt"))
		BAD_TEXT_2[0] = (_d38.get("BAD_TEXT") if _d38 is Dictionary else J.g(_d38, "BAD_TEXT"))
		cleanHTML_2[0] = (_d38.get("cleanHTML") if _d38 is Dictionary else J.g(_d38, "cleanHTML"))
		mulberry32_2[0] = (_d38.get("mulberry32") if _d38 is Dictionary else J.g(_d38, "mulberry32"))
		seed__2[0] = (_d38.get("seed") if _d38 is Dictionary else J.g(_d38, "seed"))
		fix_2[0] = (_d38.get("fix") if _d38 is Dictionary else J.g(_d38, "fix"))
		seq_2[0] = (_d38.get("seq") if _d38 is Dictionary else J.g(_d38, "seq"))
		H_2[0] = (_d38.get("H") if _d38 is Dictionary else J.g(_d38, "H"))
		fresh_2[0] = (_d38.get("fresh") if _d38 is Dictionary else J.g(_d38, "fresh"))
		setLvl_2[0] = (_d38.get("setLvl") if _d38 is Dictionary else J.g(_d38, "setLvl"))
		foe_2[0] = (_d38.get("foe") if _d38 is Dictionary else J.g(_d38, "foe"))
		arena_2[0] = (_d38.get("arena") if _d38 is Dictionary else J.g(_d38, "arena"))
		mkMinion_2[0] = (_d38.get("mkMinion") if _d38 is Dictionary else J.g(_d38, "mkMinion"))
		corpse_2[0] = (_d38.get("corpse") if _d38 is Dictionary else J.g(_d38, "corpse"))
		raiseScene_2[0] = (_d38.get("raiseScene") if _d38 is Dictionary else J.g(_d38, "raiseScene"))
		wear_2[0] = (_d38.get("wear") if _d38 is Dictionary else J.g(_d38, "wear"))
		give_2[0] = (_d38.get("give") if _d38 is Dictionary else J.g(_d38, "give"))
		canon_2[0] = (_d38.get("canon") if _d38 is Dictionary else J.g(_d38, "canon"))
		firstDiff_2[0] = (_d38.get("firstDiff") if _d38 is Dictionary else J.g(_d38, "firstDiff"))
		renderAll_2[0] = (_d38.get("renderAll") if _d38 is Dictionary else J.g(_d38, "renderAll"))
		TABS_2[0] = (_d38.get("TABS") if _d38 is Dictionary else J.g(_d38, "TABS"))
		richState_2[0] = (_d38.get("richState") if _d38 is Dictionary else J.g(_d38, "richState"))
		invariants_2[0] = (_d38.get("invariants") if _d38 is Dictionary else J.g(_d38, "invariants"))
		NODE_2[0] = (_d38.get("NODE") if _d38 is Dictionary else J.g(_d38, "NODE"))
		bossFight_2[0] = (_d38.get("bossFight") if _d38 is Dictionary else J.g(_d38, "bossFight"))
		earn_2[0] = (_d38.get("earn") if _d38 is Dictionary else J.g(_d38, "earn"))
		eventScene_2[0] = (_d38.get("eventScene") if _d38 is Dictionary else J.g(_d38, "eventScene"))
		cursedRun_2[0] = (_d38.get("cursedRun") if _d38 is Dictionary else J.g(_d38, "cursedRun"))
		wonRoom_2[0] = (_d38.get("wonRoom") if _d38 is Dictionary else J.g(_d38, "wonRoom"))
		master_2[0] = (_d38.get("master") if _d38 is Dictionary else J.g(_d38, "master"))
		board_2[0] = (_d38.get("board") if _d38 is Dictionary else J.g(_d38, "board"))
		cdx_2[0] = (_d38.get("cdx") if _d38 is Dictionary else J.g(_d38, "cdx"))
		var _f39 = func():
			var _f40 = func():
				var rk = J.fcall(bossFight_2[0], [0.0])
				if rk is Dictionary: rk["hp"] = (J.n((rk.get("maxHp") if rk is Dictionary else J.g(rk, "maxHp"))) * 0.3)
				else: J.sk(rk, "hp", (J.n((rk.get("maxHp") if rk is Dictionary else J.g(rk, "maxHp"))) * 0.3))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_2[0], [(not J.t((rk.get("phase2") if rk is Dictionary else J.g(rk, "phase2")))), "the Rat King, a first boss, keeps one phase"])
				L_GameRuns.flee()
				var b_8 = J.fcall(bossFight_2[0], [1.0])
				if b_8 is Dictionary: b_8["hp"] = (J.n((b_8.get("maxHp") if b_8 is Dictionary else J.g(b_8, "maxHp"))) * 0.6)
				else: J.sk(b_8, "hp", (J.n((b_8.get("maxHp") if b_8 is Dictionary else J.g(b_8, "maxHp"))) * 0.6))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_2[0], [(not J.t((b_8.get("phase2") if b_8 is Dictionary else J.g(b_8, "phase2"))))])
				if b_8 is Dictionary: b_8["hp"] = (J.n((b_8.get("maxHp") if b_8 is Dictionary else J.g(b_8, "maxHp"))) * 0.5)
				else: J.sk(b_8, "hp", (J.n((b_8.get("maxHp") if b_8 is Dictionary else J.g(b_8, "maxHp"))) * 0.5))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_2[0], [(b_8.get("phase2") if b_8 is Dictionary else J.g(b_8, "phase2"))])
				J.fcall(eq_2[0], [(b_8.get("fast") if b_8 is Dictionary else J.g(b_8, "fast")), 1.0])
				J.fcall(ok_2[0], [J.le((b_8.get("abilT") if b_8 is Dictionary else J.g(b_8, "abilT")), 2.0)])
				var _f41 = func(l_1 = null):
					return J.mc_test(_RE6, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")))
				var _f42 = func(l_2 = null):
					return J.mc_test(_RE7, (l_2.get("m") if l_2 is Dictionary else J.g(l_2, "m")))
				var _t43 = J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f41)
				J.fcall(ok_2[0], [(J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f42) if (_t43 is Array or _t43 is Dictionary or (_t43 and _t43 == _t43)) else _t43)])
				J.fcall(eq_2[0], [L_GamePlayer.T_("phases"), 1.0])
				L_GamePhasesTown.checkPhase()
				J.fcall(eq_2[0], [L_GamePlayer.T_("phases"), 1.0, "only once"])
				var x_3 = J.fcall(foe_2[0], [{"hp": 10.0}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), x_3)
				if x_3 is Dictionary: x_3["hp"] = 1.0
				else: J.sk(x_3, "hp", 1.0)
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_2[0], [(not J.t((x_3.get("phase2") if x_3 is Dictionary else J.g(x_3, "phase2")))), "only bosses"])
			var _f44 = func():
				var b_9 = J.fcall(bossFight_2[0], [1.0])
				var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				L_GameGateRules.giveAbility(b_9, "bonewall")
				J.sk((P__5.get("stats") if P__5 is Dictionary else J.g(P__5, "stats")), "constitution", 900.0)
				if P__5 is Dictionary: P__5["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__5, "hp", L_GamePlayer.pMax())
				if b_9 is Dictionary: b_9["hp"] = J.div(J.n((b_9.get("maxHp") if b_9 is Dictionary else J.g(b_9, "maxHp"))), 2.0)
				else: J.sk(b_9, "hp", J.div(J.n((b_9.get("maxHp") if b_9 is Dictionary else J.g(b_9, "maxHp"))), 2.0))
				L_GamePhasesTown.checkPhase()
				if b_9 is Dictionary: b_9["abilT"] = 1.0
				else: J.sk(b_9, "abilT", 1.0)
				J.fcall(ok_2[0], [L_GameGateRules.bossTurn(b_9)])
				J.fcall(ok_2[0], [(b_9.get("charging") if b_9 is Dictionary else J.g(b_9, "charging"))])
				J.fcall(eq_2[0], [(b_9.get("move") if b_9 is Dictionary else J.g(b_9, "move")), "sunder"])
				J.fcall(eq_2[0], [(P__5.get("hp") if P__5 is Dictionary else J.g(P__5, "hp")), L_GamePlayer.pMax(), "warning only"])
				J.fcall(ok_2[0], [L_GameGateRules.bossTurn(b_9)])
				J.fcall(ok_2[0], [(not J.t((b_9.get("charging") if b_9 is Dictionary else J.g(b_9, "charging"))))])
				J.fcall(eq_2[0], [(P__5.get("hp") if P__5 is Dictionary else J.g(P__5, "hp")), (J.n(L_GamePlayer.pMax()) - J.m_round((J.m_round((J.n(L_GamePlayer.pMax()) * 0.35)) * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0)))))])
				J.fcall(eq_2[0], [(b_9.get("abilT") if b_9 is Dictionary else J.g(b_9, "abilT")), 2.0])
				J.fcall(eq_2[0], [L_GameGateRules.bossTurn(b_9), false])
				J.fcall(ok_2[0], [L_GameGateRules.bossTurn(b_9)])
				J.fcall(ok_2[0], [(b_9.get("charging") if b_9 is Dictionary else J.g(b_9, "charging"))])
				J.fcall(eq_2[0], [(b_9.get("move") if b_9 is Dictionary else J.g(b_9, "move")), "bonewall", "its own move, now telegraphed"])
				J.fcall(ok_2[0], [L_GameGateRules.bossTurn(b_9)])
				J.fcall(ok_2[0], [J.gt((b_9.get("shield") if b_9 is Dictionary else J.g(b_9, "shield")), 0.0)])
			return J.fcall(J.get_global("steps"), [["at half HP a boss enters its second phase once, and speaks", _f40], ["every second-phase move is announced; a boss without a move set alternates with Sundering Blow", _f44]])
		J.fcall(test_2[0], ["Phases: at half HP a boss enters its second phase once, and speaks; every second-phase move is announced; a boss without a move set alternates with Sundering Blow", _f39])
		var _f45 = func():
			var _f46 = func():
				var b_10 = J.fcall(bossFight_2[0], [2.0])
				var P__6 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__6.get("stats") if P__6 is Dictionary else J.g(P__6, "stats")), "constitution", 900.0)
				if P__6 is Dictionary: P__6["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__6, "hp", L_GamePlayer.pMax())
				var v_1 = J.fcall(mkMinion_2[0], [{"role": "vanguard"}])
				if v_1 is Dictionary: v_1["maxHp"] = 1000000.0
				else: J.sk(v_1, "maxHp", 1000000.0)
				if v_1 is Dictionary: v_1["hp"] = 1000000.0
				else: J.sk(v_1, "hp", 1000000.0)
				J.fcall(fix_2[0], [0.5])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
				L_GameGateRules.fireAbility(b_10, "sunder")
				J.fcall(eq_2[0], [(P__6.get("hp") if P__6 is Dictionary else J.g(P__6, "hp")), L_GamePlayer.pMax()])
				J.fcall(eq_2[0], [(v_1.get("hp") if v_1 is Dictionary else J.g(v_1, "hp")), (1000000.0 - J.n(J.fcall(H_2[0], [(J.n((b_10.get("atk") if b_10 is Dictionary else J.g(b_10, "atk"))) * 2.2)])))])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 0.0)
				L_GameGateRules.fireAbility(b_10, "sunder")
				J.fcall(eq_2[0], [(P__6.get("hp") if P__6 is Dictionary else J.g(P__6, "hp")), (J.n(L_GamePlayer.pMax()) - J.m_round((J.m_round((J.n(L_GamePlayer.pMax()) * 0.35)) * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0)))))])
				if P__6 is Dictionary: P__6["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__6, "hp", L_GamePlayer.pMax())
				J.fcall(mkMinion_2[0], [{"role": "striker"}])
				if b_10 is Dictionary: b_10["charging"] = true
				else: J.sk(b_10, "charging", true)
				if b_10 is Dictionary: b_10["move"] = "sunder"
				else: J.sk(b_10, "move", "sunder")
				J.fcall(ok_2[0], [L_GameFaithStory.command("striker")])
				L_GameRuns.act("strike")
				J.fcall(ok_2[0], [(not J.t((b_10.get("charging") if b_10 is Dictionary else J.g(b_10, "charging")))), "focus broke it"])
				var _f47 = func(l_3 = null):
					var _t48 = J.mc_test(_RE8, (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m")))
					return (J.mc_test(_RE9, (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m"))) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)
				J.fcall(ok_2[0], [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f47)])
				if b_10 is Dictionary: b_10["charging"] = true
				else: J.sk(b_10, "charging", true)
				if b_10 is Dictionary: b_10["move"] = "sunder"
				else: J.sk(b_10, "move", "sunder")
				if b_10 is Dictionary: b_10["stun"] = 1.0
				else: J.sk(b_10, "stun", 1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd", {})
				L_GameRuns.act("strike")
				J.fcall(ok_2[0], [(not J.t((b_10.get("charging") if b_10 is Dictionary else J.g(b_10, "charging"))))])
				var _f49 = func(l_4 = null):
					var _t50 = J.mc_test(_RE10, (l_4.get("m") if l_4 is Dictionary else J.g(l_4, "m")))
					return (J.mc_test(_RE9, (l_4.get("m") if l_4 is Dictionary else J.g(l_4, "m"))) if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50)
				J.fcall(ok_2[0], [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f49)])
			var _f51 = func():
				var b_11 = J.fcall(bossFight_2[0], [3.0])
				if b_11 is Dictionary: b_11["phase2"] = true
				else: J.sk(b_11, "phase2", true)
				if b_11 is Dictionary: b_11["charging"] = true
				else: J.sk(b_11, "charging", true)
				if b_11 is Dictionary: b_11["move"] = "sunder"
				else: J.sk(b_11, "move", "sunder")
				var h_3 = J.fcall(renderAll_2[0], ["phase"])
				var _t52 = J.mc_test(_RE11, h_3)
				J.fcall(ok_2[0], [(J.mc_test(_RE12, h_3) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52)])
			return J.fcall(J.get_global("steps"), [["Taunt turns Sundering Blow onto a vanguard; Focus crits and Grave Chill break a charge", _f46], ["the boss card shows its phase and the move it is charging", _f51]])
		J.fcall(test_2[0], ["Phases: Taunt turns Sundering Blow onto a vanguard; Focus crits and Grave Chill break a charge; the boss card shows its phase and the move it is charging", _f45])
		var _f53 = func(h_4 = null, id_1 = null):
			var i_1 = J.mc_indexOf(h_4, (("data-u=\"" + J.s(id_1)) + "\""))
			return ("" if J.lt(i_1, 0.0) else J.mc_slice(h_4, J.mc_lastIndexOf(h_4, "<button", i_1), J.mc_indexOf(h_4, "</button>", i_1)))
		card[0] = _f53
		var _f54 = func():
			var b_12 = J.fcall(bossFight_2[0], [5.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
			var h_5 = J.fcall(renderAll_2[0], ["calm boss"])
			var c_2 = J.fcall(card[0], [h_5, (b_12.get("id") if b_12 is Dictionary else J.g(b_12, "id"))])
			var _t55 = ((not J.mc_test(_RE13, c_2)) if (c_2 is Array or c_2 is Dictionary or (c_2 and c_2 == c_2)) else c_2)
			J.fcall(ok_2[0], [((not J.mc_test(_RE14, c_2)) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55), "no banner without a charge"])
			J.fcall(ok_2[0], [(not J.mc_test(_RE15, h_5)), "no answer marks either"])
			J.fcall(eq_2[0], [L_GameGateRules.chargeInfo(b_12), null])
			if b_12 is Dictionary: b_12["charging"] = true
			else: J.sk(b_12, "charging", true)
			if b_12 is Dictionary: b_12["move"] = "decree"
			else: J.sk(b_12, "move", "decree")
			h_5 = J.fcall(renderAll_2[0], ["decree"])
			c_2 = J.fcall(card[0], [h_5, (b_12.get("id") if b_12 is Dictionary else J.g(b_12, "id"))])
			J.fcall(ok_2[0], [J.mc_test(_RE16, c_2), "ember frame class"])
			J.fcall(ok_2[0], [J.mc_test(_RE17, c_2), "banner and answer"])
			J.fcall(ok_2[0], [J.mc_test(_RE18, h_5), "Bone Ward is marked"])
			J.fcall(eq_2[0], [J.mc_join(J.g(L_GameGateRules.chargeInfo(b_12), "ans")), "ward,chill,striker"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			var _t56 = (not J.mc_test(_RE19, J.fcall(renderAll_2[0], ["no mana"])))
			J.fcall(ok_2[0], [((not J.mc_test(_RE20, J.fcall(renderAll_2[0], ["no mana"]))) if (_t56 is Array or _t56 is Dictionary or (_t56 and _t56 == _t56)) else _t56), "no mark on a ward you cannot cast"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
			if b_12 is Dictionary: b_12["move"] = "sunder"
			else: J.sk(b_12, "move", "sunder")
			if b_12 is Dictionary: b_12["phase2"] = true
			else: J.sk(b_12, "phase2", true)
			J.fcall(mkMinion_2[0], [{"role": "vanguard"}])
			h_5 = J.fcall(renderAll_2[0], ["sunder"])
			c_2 = J.fcall(card[0], [h_5, (b_12.get("id") if b_12 is Dictionary else J.g(b_12, "id"))])
			J.fcall(ok_2[0], [J.mc_test(_RE21, c_2), "Sundering Blow answer"])
			J.fcall(ok_2[0], [J.mc_test(_RE22, h_5), "Taunt order is marked"])
			J.fcall(ok_2[0], [(not J.mc_test(_RE20, h_5)), "a ward does not answer it"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd", {"vanguard": 1.0})
			J.fcall(ok_2[0], [(not J.mc_test(_RE23, J.fcall(renderAll_2[0], ["taunt given"]))), "a given order is not marked"])
			if b_12 is Dictionary: b_12["move"] = "hymn"
			else: J.sk(b_12, "move", "hymn")
			J.fcall(eq_2[0], [J.g(L_GameGateRules.chargeInfo(b_12), "hint"), "Freeze it or Focus-crit it"])
			if b_12 is Dictionary: b_12["hp"] = 0.0
			else: J.sk(b_12, "hp", 0.0)
			J.fcall(eq_2[0], [L_GameGateRules.chargeInfo(b_12), null, "a dead boss charges nothing"])
		J.fcall(test_2[0], ["Telegraphs: a charging boss card carries a banner, the answer and an ember frame; nothing when no charge is pending", _f54])
		var _f57 = func():
			var b_13 = J.fcall(bossFight_2[0], [5.0])
			J.fcall(renderAll_2[0], ["start"])
			var _f58 = func(el_1 = null):
				if b_13 is Dictionary: b_13["charging"] = true
				else: J.sk(b_13, "charging", true)
				if b_13 is Dictionary: b_13["move"] = "decree"
				else: J.sk(b_13, "move", "decree")
				if el_1 is Dictionary: el_1["textContent"] = ""
				else: J.sk(el_1, "textContent", "")
				L_UiScreens.srAnnounce()
				J.fcall(ok_2[0], [J.mc_test(_RE24, (el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent"))), ("announced: " + J.s((el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent"))))])
				if el_1 is Dictionary: el_1["textContent"] = ""
				else: J.sk(el_1, "textContent", "")
				L_UiScreens.srAnnounce()
				J.fcall(eq_2[0], [(el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent")), "", "only once"])
				if b_13 is Dictionary: b_13["charging"] = false
				else: J.sk(b_13, "charging", false)
				L_UiScreens.srAnnounce()
				if b_13 is Dictionary: b_13["charging"] = true
				else: J.sk(b_13, "charging", true)
				if b_13 is Dictionary: b_13["move"] = "sunder"
				else: J.sk(b_13, "move", "sunder")
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _xs59 = J.exc_save()
				L_UiScreens.srAnnounce()
				pass
				if J.exc == null:
					var _t60 = J.mc_test(_RE25, (el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent")))
					J.fcall(ok_2[0], [(J.mc_test(_RE26, (el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent"))) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60), ("Turkish: " + J.s((el_1.get("textContent") if el_1 is Dictionary else J.g(el_1, "textContent"))))])
					pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
				J.exc_restore(_xs59)
			J.fcall(srEl[0], [_f58])
			J.fcall(eq_2[0], [L_UiView.trText("Ward or freeze it"), "Kalkan kaldır ya da dondur"])
			J.fcall(ok_2[0], [(not J.eq(L_UiView.trText("Freeze it or Focus-crit it"), "Freeze it or Focus-crit it"))])
			J.fcall(ok_2[0], [J.eq(L_UiView.trText("Charging: Royal Decree"), "Güç topluyor: Royal Decree")])
			var c_3 = J.fcall(bossFight_2[0], [5.0])
			if c_3 is Dictionary: c_3["abilT"] = 1.0
			else: J.sk(c_3, "abilT", 1.0)
			var calls = []
			var _f61 = func(k_2 = null, key = null):
				return J.mc_push(calls, ((J.s(k_2) + ":") + J.s(key)))
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f61
			else: J.sk(L_Fx.FXL, "spy", _f61)
			var _xs62 = J.exc_save()
			L_GameGateRules.bossTurn(c_3)
			pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
			else: J.sk(L_Fx.FXL, "spy", null)
			J.exc_restore(_xs62)
			J.fcall(ok_2[0], [(c_3.get("charging") if c_3 is Dictionary else J.g(c_3, "charging")), "charging"])
			J.fcall(ok_2[0], [J.mc_includes(calls, ("charge:" + J.s((c_3.get("id") if c_3 is Dictionary else J.g(c_3, "id"))))), ("charge hook fired: " + J.mc_join(calls))])
			J.fcall(eq_2[0], [J.length_((L_Fx.FXL.get("q") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "q"))), 0.0, "nothing queued with the layer off"])
			var calls2 = []
			var _f63 = func(k_3 = null):
				return J.mc_push(calls2, k_3)
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f63
			else: J.sk(L_Fx.FXL, "spy", _f63)
			var _xs64 = J.exc_save()
			L_GameGateRules.bossTurn(c_3)
			pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
			else: J.sk(L_Fx.FXL, "spy", null)
			J.exc_restore(_xs64)
			J.fcall(ok_2[0], [(not J.mc_includes(calls2, "charge")), "not when the move lands"])
		J.fcall(test_2[0], ["Telegraphs: the charge is announced once in the live region, in Turkish too, and fires the effects hook", _f57])
	J.fcall(_f33, [])
	var _f65 = func():
		var _d66 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d66.get("test") if _d66 is Dictionary else J.g(_d66, "test"))
		var ok_3 = (_d66.get("ok") if _d66 is Dictionary else J.g(_d66, "ok"))
		var eq_3 = (_d66.get("eq") if _d66 is Dictionary else J.g(_d66, "eq"))
		var near_3 = (_d66.get("near") if _d66 is Dictionary else J.g(_d66, "near"))
		var fix_3 = (_d66.get("fix") if _d66 is Dictionary else J.g(_d66, "fix"))
		var H_3 = (_d66.get("H") if _d66 is Dictionary else J.g(_d66, "H"))
		var fresh_3 = (_d66.get("fresh") if _d66 is Dictionary else J.g(_d66, "fresh"))
		var setLvl_3 = (_d66.get("setLvl") if _d66 is Dictionary else J.g(_d66, "setLvl"))
		var foe_3 = (_d66.get("foe") if _d66 is Dictionary else J.g(_d66, "foe"))
		var arena_3 = (_d66.get("arena") if _d66 is Dictionary else J.g(_d66, "arena"))
		var mkMinion_3 = (_d66.get("mkMinion") if _d66 is Dictionary else J.g(_d66, "mkMinion"))
		var corpse_3 = (_d66.get("corpse") if _d66 is Dictionary else J.g(_d66, "corpse"))
		var renderAll_3 = (_d66.get("renderAll") if _d66 is Dictionary else J.g(_d66, "renderAll"))
		var cdx_3 = (_d66.get("cdx") if _d66 is Dictionary else J.g(_d66, "cdx"))
		var _f67 = func(base = null, o_1 = null):
			return J.fcall(foe_3, [J.call_static("Object", "assign", [{"base": base, "name": base, "hp": 1000000.0, "maxHp": 1000000.0, "atk": 100.0}, (o_1 if (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)) else {})])])
		var kf = _f67
		var _f68 = func(e_3 = null, turn = null):
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", turn)
			J.del(e_3, "it")
			return L_GameGateRules.rollIntent(e_3)
		var plan = _f68
		var _f69 = func():
			J.fcall(fresh_3, [])
			J.fcall(eq_3, [(float(L_GameKits.KIT_IDS.size()) if L_GameKits.KIT_IDS is Array else J.length_(L_GameKits.KIT_IDS)), 16.0])
			var _f70 = func(D_ = null):
				var _f71 = func(m_5 = null):
					return J.gi(L_GameKits.KIT_OF, (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0)))
				var ks = J.mc_map((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f71)
				var _f72 = func(k_4 = null):
					return J.gi(L_GameKits.KITS, k_4)
				J.fcall(ok_3, [J.mc_every(ks, _f72), (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + ": every kind")])
				J.fcall(eq_3, [J.g(J.new_obj("Set", [ks]), "size"), (float(ks.size()) if ks is Array else J.length_(ks)), (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + ": no kit twice")])
				J.fcall(ok_3, [(not J.t(J.gi(L_GameKits.KIT_OF, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)))), "no boss kit"])
			J.mc_forEach(L_GameData.DUNGEONS, _f70)
			var _f73 = func(m_6 = null):
				return J.fcall(ok_3, [J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0)))), (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0))])
			J.mc_forEach(L_GameData.TW_MOBS, _f73)
			var _f74 = func(f = null):
				return J.fcall(ok_3, [J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))), (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))])
			J.mc_forEach(J.call_static("Object", "values", [L_GamePhasesTown.SIEGE_FOES]), _f74)
			J.fcall(eq_3, [J.g(J.new_obj("Set", [J.call_static("Object", "values", [L_GameKits.KIT_OF])]), "size"), 18.0, "all sixteen are carried, and the abbey's Unwritten and Recitation"])
			var _t75 = (not J.mc_includes(L_GameKits.KIT_IDS, "unwritten"))
			J.fcall(ok_3, [((not J.mc_includes(L_GameKits.KIT_IDS, "recite")) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75), "outside the Kit-Reader sixteen"])
			var _f76 = func(n_1 = null):
				var _t77 = J.mc_includes(L_GamePlayer.allNames(), n_1)
				var _t78 = (_t77 if (_t77 is Array or _t77 is Dictionary or (_t77 and _t77 == _t77)) else J.mc_includes(L_GamePhasesTown.SIEGE_NAMES, n_1))
				return (_t78 if (_t78 is Array or _t78 is Dictionary or (_t78 and _t78 == _t78)) else J.mc_includes(L_GameRoads.BEAST_NAMES, n_1))
			J.fcall(ok_3, [J.mc_every(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f76), "only real kinds"])
			J.fcall(eq_3, [L_GameKits.kitOf(J.fcall(kf, ["Tunnel Rat"])), "pack"])
			J.fcall(eq_3, [L_GameKits.kitOf(J.fcall(kf, ["Tunnel Rat", {"boss": true}])), null])
			J.fcall(eq_3, [L_GameKits.kitOf(J.fcall(kf, ["Tunnel Rat", {"rival": true}])), null])
			J.fcall(eq_3, [L_GameKits.kitOf(J.fcall(kf, ["Tunnel Rat", {"secret": true}])), null])
			var _f79 = func(K = null):
				return ((K.get("ans") if K is Dictionary else J.g(K, "ans")) if J.t(((K.get("rule") if K is Dictionary else J.g(K, "rule")) if J.t((K.get("name") if K is Dictionary else J.g(K, "name"))) else (K.get("name") if K is Dictionary else J.g(K, "name")))) else ((K.get("rule") if K is Dictionary else J.g(K, "rule")) if J.t((K.get("name") if K is Dictionary else J.g(K, "name"))) else (K.get("name") if K is Dictionary else J.g(K, "name"))))
			J.fcall(ok_3, [J.mc_every(J.call_static("Object", "values", [L_GameKits.KITS]), _f79), "names, rules and answers"])
		J.fcall(test_3, ["Kits: every kind of foe has one; a gate never repeats a kit; all sixteen (and the abbey's two) are carried; bosses, the rival and secret masters have none", _f69])
		var _f80 = func():
			J.fcall(fresh_3, [20.0])
			var s_1 = J.fcall(kf, ["Tannery Brute"])
			var o_2 = J.fcall(kf, ["Grave Beetle"])
			J.fcall(arena_3, [[s_1, o_2], 0.0])
			if o_2 is Dictionary: o_2["hp"] = 500000.0
			else: J.sk(o_2, "hp", 500000.0)
			J.fcall(eq_3, [J.g(J.fcall(plan, [s_1, 1.0]), "k"), "atk", "odd turns: a blow"])
			var it = J.fcall(plan, [s_1, 2.0])
			J.fcall(eq_3, [(it.get("k") if it is Dictionary else J.g(it, "k")), "shield"])
			J.fcall(eq_3, [(it.get("t") if it is Dictionary else J.g(it, "t")), (o_2.get("id") if o_2 is Dictionary else J.g(o_2, "id")), "the most hurt"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 2.0)
			J.fcall(ok_3, [L_GameKits.kitAct(s_1, it)])
			J.fcall(eq_3, [(o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield")), J.m_round((J.n((s_1.get("maxHp") if s_1 is Dictionary else J.g(s_1, "maxHp"))) * J.n(L_GameKits.KIT_SHIELD)))])
			var i_2 = 0.0
			var _first81 = true
			while true:
				if not _first81:
					i_2 = J.n(i_2) + 1.0
					pass
				_first81 = false
				if not (J.lt(i_2, 5.0)):
					break
				L_GameKits.kitAct(s_1, it)
				pass
			J.fcall(eq_3, [(o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield")), J.m_round((J.n((o_2.get("maxHp") if o_2 is Dictionary else J.g(o_2, "maxHp"))) * J.n(L_GameKits.KIT_SHIELD_CAP))), "capped"])
			J.fcall(fresh_3, [20.0])
			var b_14 = J.fcall(kf, ["Orchard Marshal", {"role": "vanguard"}])
			var x_4 = J.fcall(kf, ["Thorn Troll", {"role": "vanguard"}])
			J.fcall(arena_3, [[b_14, x_4], 4.0])
			J.fcall(eq_3, [L_GameGateRules.rowOf(b_14), "b", "a banner vanguard stands back"])
			J.fcall(eq_3, [L_GameGateRules.rowOf(x_4), "f"])
			J.fcall(near_3, [L_GameKits.kitAtk(x_4), J.add(1.0, L_GameKits.KIT_BANNER), 1.0e-9])
			J.fcall(eq_3, [L_GameKits.kitAtk(b_14), 1.0, "not for itself"])
			J.fcall(eq_3, [L_GameKits.kitTaken(x_4, 1000.0), J.m_round((1000.0 * (1.0 - J.n(L_GameKits.KIT_BANNER))))])
			if b_14 is Dictionary: b_14["hp"] = 0.0
			else: J.sk(b_14, "hp", 0.0)
			J.fcall(eq_3, [L_GameKits.kitTaken(x_4, 1000.0), 1000.0, "gone with the banner"])
		J.fcall(test_3, ["Kits: Shieldbearer shields the most hurt foe every second turn; Banner-bearer stands back and lifts the others", _f80])
		var _f82 = func():
			J.fcall(fresh_3, [20.0])
			var a_1 = J.fcall(kf, ["Shiv Cutpurse", {"role": "striker"}])
			J.fcall(arena_3, [[a_1], 0.0])
			var v_2 = J.fcall(mkMinion_3, [{"lvl": 10.0, "role": "vanguard"}])
			var b_15 = J.fcall(mkMinion_3, [{"lvl": 10.0, "role": "mender"}])
			var it_1 = J.fcall(plan, [a_1, 1.0])
			J.fcall(ok_3, [(it_1.get("amb") if it_1 is Dictionary else J.g(it_1, "amb")), "an ambush"])
			J.fcall(eq_3, [(it_1.get("t") if it_1 is Dictionary else J.g(it_1, "t")), L_GameRuns.fxKey(b_15), "the back-row minion"])
			J.fcall(near_3, [L_GameKits.kitAtk(a_1, it_1), L_GameKits.KIT_AMBUSH, 1.0e-9])
			if b_15 is Dictionary: b_15["hp"] = 0.0
			else: J.sk(b_15, "hp", 0.0)
			it_1 = J.fcall(plan, [a_1, 1.0])
			J.fcall(eq_3, [(it_1.get("t") if it_1 is Dictionary else J.g(it_1, "t")), "p", "you, with no minion in the back row"])
			if a_1 is Dictionary: a_1["ambU"] = 1.0
			else: J.sk(a_1, "ambU", 1.0)
			it_1 = J.fcall(plan, [a_1, 1.0])
			J.fcall(ok_3, [(not J.t((it_1.get("amb") if it_1 is Dictionary else J.g(it_1, "amb")))), "once a fight"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
			J.del(a_1, "ambU")
			it_1 = J.fcall(plan, [a_1, 1.0])
			J.fcall(eq_3, [(it_1.get("t") if it_1 is Dictionary else J.g(it_1, "t")), L_GameRuns.fxKey(v_2), "Taunt still pulls it"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 0.0)
			J.fcall(fresh_3, [20.0])
			var t = J.fcall(kf, ["Warren Bandit", {"role": "striker"}])
			J.fcall(arena_3, [[t], 0.0])
			var P__7 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__7 is Dictionary: P__7["mana"] = L_GamePlayer.pMana()
			else: J.sk(P__7, "mana", L_GamePlayer.pMana())
			L_GameGateRules.foeOnHit(t, P__7)
			J.fcall(eq_3, [(P__7.get("mana") if P__7 is Dictionary else J.g(P__7, "mana")), (J.n(L_GamePlayer.pMana()) - J.m_round((J.n(L_GamePlayer.pMana()) * J.n(L_GameKits.KIT_THIEF))))])
			J.fcall(fresh_3, [20.0])
			var sp_1 = J.fcall(kf, ["Cinder Weaver", {"atk": 100.0}])
			J.fcall(arena_3, [[sp_1], 2.0])
			var P2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P2.get("stats") if P2 is Dictionary else J.g(P2, "stats")), "constitution", 300.0)
			if P2 is Dictionary: P2["hp"] = L_GamePlayer.pMax()
			else: J.sk(P2, "hp", L_GamePlayer.pMax())
			if P2 is Dictionary: P2["shield"] = 500.0
			else: J.sk(P2, "shield", 500.0)
			L_GameRuns.hurtAlly(P2, 100.0)
			var L_ = (500.0 - J.n((P2.get("shield") if P2 is Dictionary else J.g(P2, "shield"))))
			if P2 is Dictionary: P2["shield"] = 500.0
			else: J.sk(P2, "shield", 500.0)
			L_GameRuns.SAP = true
			L_GameRuns.hurtAlly(P2, 100.0)
			L_GameRuns.SAP = false
			J.fcall(ok_3, [J.gt(L_, 0.0)])
			J.fcall(eq_3, [(500.0 - J.n((P2.get("shield") if P2 is Dictionary else J.g(P2, "shield")))), (J.n(L_) * J.n(L_GameKits.KIT_SAP)), "the same blow tears twice the ward"])
			J.fcall(eq_3, [(P2.get("hp") if P2 is Dictionary else J.g(P2, "hp")), L_GamePlayer.pMax(), "and none of it gets through"])
		J.fcall(test_3, ["Kits: an Ambusher's first blow ignores rows for 30% more; a Mana thief drains; a Sapper tears ward twice as fast", _f82])
		var _f83 = func():
			J.fcall(fresh_3, [20.0])
			var g_1 = J.fcall(kf, ["Drowned Priest", {"role": "mender"}])
			var d_1 = J.fcall(kf, ["Skeleton Guard", {"hp": 100.0, "maxHp": 100.0}])
			J.fcall(arena_3, [[g_1, d_1], 1.0])
			if g_1 is Dictionary: g_1["hp"] = (g_1.get("maxHp") if g_1 is Dictionary else J.g(g_1, "maxHp"))
			else: J.sk(g_1, "hp", (g_1.get("maxHp") if g_1 is Dictionary else J.g(g_1, "maxHp")))
			if d_1 is Dictionary: d_1["hp"] = 0.0
			else: J.sk(d_1, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(ok_3, [(d_1.get("dead") if d_1 is Dictionary else J.g(d_1, "dead"))])
			var k0 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kills")
			var xp0 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "pending")
			var it_2 = J.fcall(plan, [g_1, 2.0])
			J.fcall(eq_3, [(it_2.get("k") if it_2 is Dictionary else J.g(it_2, "k")), "call"])
			J.fcall(eq_3, [(it_2.get("t") if it_2 is Dictionary else J.g(it_2, "t")), (d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id"))])
			J.fcall(ok_3, [L_GameKits.kitAct(g_1, it_2)])
			J.fcall(ok_3, [(J.eq((d_1.get("hp") if d_1 is Dictionary else J.g(d_1, "hp")), J.m_round((J.n((d_1.get("maxHp") if d_1 is Dictionary else J.g(d_1, "maxHp"))) * J.n(L_GameKits.KIT_CALL)))) if J.t((not J.t((d_1.get("dead") if d_1 is Dictionary else J.g(d_1, "dead"))))) else (not J.t((d_1.get("dead") if d_1 is Dictionary else J.g(d_1, "dead"))))), "back at 40%"])
			J.fcall(ok_3, [(d_1.get("risen") if d_1 is Dictionary else J.g(d_1, "risen"))])
			var _f84 = func(c_4 = null):
				return J.eq((c_4.get("id") if c_4 is Dictionary else J.g(c_4, "id")), ("c" + J.s((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")))))
			J.fcall(ok_3, [(not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f84)), "its body is up"])
			if d_1 is Dictionary: d_1["hp"] = 0.0
			else: J.sk(d_1, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kills"), k0, "no second kill"])
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "pending"), xp0, "no second XP"])
			var _f85 = func(c_5 = null):
				return J.eq((c_5.get("id") if c_5 is Dictionary else J.g(c_5, "id")), ("c" + J.s((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")))))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f85), "a body again"])
			var _t86 = (not J.t(J.fcall(plan, [g_1, 3.0])))
			J.fcall(ok_3, [(_t86 if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else (not J.eq(J.g(J.fcall(plan, [g_1, 3.0]), "k"), "call"))), "once a fight"])
			J.fcall(fresh_3, [20.0])
			var g2 = J.fcall(kf, ["Sap Weaver", {"role": "mender"}])
			var d2_1 = J.fcall(kf, ["Thorn Troll", {"hp": 100.0, "maxHp": 100.0}])
			J.fcall(arena_3, [[g2, d2_1], 4.0])
			if d2_1 is Dictionary: d2_1["hp"] = 0.0
			else: J.sk(d2_1, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.sk(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "tried", true)
			J.sk(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "result", "exploded")
			J.fcall(ok_3, [(not J.eq(J.g(J.fcall(plan, [g2, 2.0]), "k"), "call")), "a burst body cannot rise"])
			var t0 = L_GamePlayer.T_("gcBane")
			if g2 is Dictionary: g2["hp"] = 0.0
			else: J.sk(g2, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_3, [L_GamePlayer.T_("gcBane"), J.add(t0, 1.0), "killed before it called"])
		J.fcall(test_3, ["Kits: a Gravecaller calls a fallen body back once; a burst body cannot be called; the second death pays nothing", _f83])
		var _f87 = func():
			J.fcall(fresh_3, [20.0])
			var p = J.fcall(kf, ["Tunnel Rat", {"role": "striker"}])
			var o1 = J.fcall(kf, ["Grave Beetle"])
			var o2 = J.fcall(kf, ["Marrow Mite", {"role": "mender"}])
			J.fcall(arena_3, [[p, o1, o2], 0.0])
			J.fcall(near_3, [L_GameKits.kitAtk(p), (1.0 + (2.0 * J.n(L_GameKits.KIT_PACK))), 1.0e-9])
			if o2 is Dictionary: o2["hp"] = 0.0
			else: J.sk(o2, "hp", 0.0)
			J.fcall(near_3, [L_GameKits.kitAtk(p), J.add(1.0, L_GameKits.KIT_PACK), 1.0e-9])
			J.fcall(fresh_3, [20.0])
			var f_1 = J.fcall(kf, ["Crypt Ghoul", {"role": "striker"}])
			var v_3 = J.fcall(kf, ["Skeleton Guard", {"hp": 10.0}])
			J.fcall(arena_3, [[f_1, v_3], 1.0])
			if v_3 is Dictionary: v_3["hp"] = 0.0
			else: J.sk(v_3, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_3, [(f_1.get("fz") if f_1 is Dictionary else J.g(f_1, "fz")), 1.0])
			J.fcall(near_3, [L_GameKits.kitAtk(f_1), J.add(1.0, L_GameKits.KIT_FRENZY), 1.0e-9])
			J.fcall(fresh_3, [20.0])
			var bm = J.fcall(kf, ["Tallow Chandler", {"atk": 200.0}])
			J.fcall(arena_3, [[bm, J.fcall(kf, ["Grave Beetle"])], 0.0])
			var m_7 = J.fcall(mkMinion_3, [{"lvl": 30.0, "role": "vanguard"}])
			var bk = J.fcall(mkMinion_3, [{"lvl": 30.0, "role": "mender"}])
			if m_7 is Dictionary: m_7["hp"] = (m_7.get("maxHp") if m_7 is Dictionary else J.g(m_7, "maxHp"))
			else: J.sk(m_7, "hp", (m_7.get("maxHp") if m_7 is Dictionary else J.g(m_7, "maxHp")))
			var h_6 = (m_7.get("hp") if m_7 is Dictionary else J.g(m_7, "hp"))
			var hb = (bk.get("hp") if bk is Dictionary else J.g(bk, "hp"))
			if bm is Dictionary: bm["hp"] = 0.0
			else: J.sk(bm, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(ok_3, [J.lt((m_7.get("hp") if m_7 is Dictionary else J.g(m_7, "hp")), h_6), "the front row burns"])
			J.fcall(eq_3, [(bk.get("hp") if bk is Dictionary else J.g(bk, "hp")), hb, "the back row does not"])
			J.fcall(fresh_3, [20.0])
			var bm2 = J.fcall(kf, ["Tallow Chandler", {"atk": 200.0}])
			J.fcall(arena_3, [[bm2, J.fcall(kf, ["Grave Beetle"])], 0.0])
			var m2 = J.fcall(mkMinion_3, [{"lvl": 30.0, "role": "vanguard"}])
			var h2 = (m2.get("hp") if m2 is Dictionary else J.g(m2, "hp"))
			var d0 = L_GamePlayer.T_("defused")
			if bm2 is Dictionary: bm2["stun"] = 1.0
			else: J.sk(bm2, "stun", 1.0)
			L_GameRuns.hurtFoe(bm2, 2000000.0)
			J.fcall(eq_3, [(bm2.get("cd") if bm2 is Dictionary else J.g(bm2, "cd")), "preserved"])
			L_GameRuns.checkDeaths()
			J.fcall(eq_3, [(m2.get("hp") if m2 is Dictionary else J.g(m2, "hp")), h2, "frozen: no burst"])
			J.fcall(eq_3, [L_GamePlayer.T_("defused"), J.add(d0, 1.0)])
			J.fcall(fresh_3, [20.0])
			var th = J.fcall(kf, ["Thorn Troll"])
			J.fcall(arena_3, [[th], 4.0])
			var mv = J.fcall(mkMinion_3, [{"lvl": 30.0, "role": "vanguard"}])
			var ms = J.fcall(mkMinion_3, [{"lvl": 30.0, "role": "striker"}])
			var hv = (mv.get("hp") if mv is Dictionary else J.g(mv, "hp"))
			var hs = (ms.get("hp") if ms is Dictionary else J.g(ms, "hp"))
			J.fcall(ok_3, [J.mc_test(_RE27, L_GameKits.kitReflect(th, mv, 1000.0))])
			J.fcall(ok_3, [(((J.n(hv) - J.n((mv.get("hp") if mv is Dictionary else J.g(mv, "hp")))) <= J.m_round((1000.0 * J.n(L_GameKits.KIT_THORN)))) if J.t(J.gt(hv, (mv.get("hp") if mv is Dictionary else J.g(mv, "hp")))) else J.gt(hv, (mv.get("hp") if mv is Dictionary else J.g(mv, "hp")))), "up to 15% back"])
			J.fcall(eq_3, [L_GameKits.kitReflect(th, ms, 1000.0), "", "strikers are safe"])
			J.fcall(eq_3, [(ms.get("hp") if ms is Dictionary else J.g(ms, "hp")), hs])
		J.fcall(test_3, ["Kits: Pack hunter and Frenzy grow; a Bomber bursts on your front row unless frozen or reaped; Thorned bites melee back", _f87])
		var _f88 = func():
			var _f89 = func():
				J.fcall(fresh_3, [20.0])
				var s_2 = J.fcall(kf, ["Grave Beetle"])
				J.fcall(arena_3, [[s_2], 0.0])
				var n_2 = L_GameKits.kitNum(s_2)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", (J.mod((2.0 - J.mod(n_2, 2.0)), 2.0) + 2.0))
				J.fcall(ok_3, [L_GameKits.stanceOn(s_2), "braced on its turn"])
				J.fcall(eq_3, [L_GameKits.kitTaken(s_2, 1000.0), 500.0])
				var _o90 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _t91 = J.n((_o90.get("turn") if _o90 is Dictionary else J.g(_o90, "turn")))
				if _o90 is Dictionary: _o90["turn"] = _t91 + 1.0
				else: J.sk(_o90, "turn", _t91 + 1.0)
				J.fcall(ok_3, [(not J.t(L_GameKits.stanceOn(s_2)))])
				J.fcall(eq_3, [L_GameKits.kitTaken(s_2, 1000.0), 1000.0, "open the next"])
				var _o92 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _t93 = J.n((_o92.get("turn") if _o92 is Dictionary else J.g(_o92, "turn")))
				if _o92 is Dictionary: _o92["turn"] = _t93 + -1.0
				else: J.sk(_o92, "turn", _t93 + -1.0)
				L_GameGateRules.addSt(s_2, "sundered", 2.0)
				J.fcall(ok_3, [(not J.t(L_GameKits.stanceOn(s_2))), "Sundered: no stance"])
				J.fcall(fresh_3, [20.0])
				var k_5 = J.fcall(kf, ["Ember Herald", {"role": "vanguard", "hp": 1000.0, "maxHp": 1000.0}])
				J.fcall(arena_3, [[k_5, J.fcall(kf, ["Throne Guard"])], 5.0])
				J.fcall(eq_3, [L_GameGateRules.rowOf(k_5), "f"])
				L_GameRuns.hurtFoe(k_5, 10.0, "frost")
				J.fcall(eq_3, [L_GameGateRules.rowOf(k_5), "f"])
				if k_5 is Dictionary: k_5["hp"] = 600.0
				else: J.sk(k_5, "hp", 600.0)
				L_GameRuns.hurtFoe(k_5, 200.0, "frost")
				J.fcall(ok_3, [(k_5.get("back") if k_5 is Dictionary else J.g(k_5, "back"))])
				J.fcall(eq_3, [L_GameGateRules.rowOf(k_5), "b", "below half: the back row"])
				J.fcall(fresh_3, [20.0])
				var hx = J.fcall(kf, ["Tide Acolyte", {"role": "mender"}])
				J.fcall(arena_3, [[hx], 1.0])
				J.fcall(fix_3, [0.0])
				L_GameGateRules.foeOnHit(hx, (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))
				J.fcall(ok_3, [L_GameGateRules.hasSt((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hexed")])
				var i_3 = 0.0
				var _first94 = true
				while true:
					if not _first94:
						i_3 = J.n(i_3) + 1.0
						pass
					_first94 = false
					if not (J.lt(i_3, 40.0)):
						break
					var e_4 = J.fcall(kf, ["Tide Acolyte"])
					L_GamePhasesTown.giveAffixes(e_4, 2.0)
					J.fcall(ok_3, [(not J.mc_includes((e_4.get("aff") if e_4 is Dictionary else J.g(e_4, "aff")), "hexing")), "a Hexer is never also Hexing"])
					var s2 = J.fcall(kf, ["Skeleton Guard"])
					L_GamePhasesTown.giveAffixes(s2, 2.0)
					J.fcall(ok_3, [(not J.mc_includes((s2.get("aff") if s2 is Dictionary else J.g(s2, "aff")), "shielded"))])
					pass
			var _f95 = func():
				J.fcall(fresh_3, [20.0])
				var mk = J.fcall(kf, ["Tooth Collector", {"role": "striker"}])
				var s_3 = J.fcall(kf, ["Nave Stalker", {"role": "striker"}])
				J.fcall(arena_3, [[mk, s_3], 3.0])
				var a_2 = J.fcall(mkMinion_3, [{"lvl": 10.0, "role": "striker"}])
				var b_16 = J.fcall(mkMinion_3, [{"lvl": 20.0, "role": "vanguard"}])
				var it_3 = J.fcall(plan, [mk, 1.0])
				J.fcall(eq_3, [(it_3.get("k") if it_3 is Dictionary else J.g(it_3, "k")), "mark"])
				J.fcall(eq_3, [(it_3.get("t") if it_3 is Dictionary else J.g(it_3, "t")), L_GameRuns.fxKey(b_16), "the sturdiest minion"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 1.0)
				L_GameKits.kitAct(mk, it_3)
				J.fcall(eq_3, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk"), "turn"), 2.0])
				if s_3 is Dictionary: s_3["ambU"] = 1.0
				else: J.sk(s_3, "ambU", 1.0)
				var i_4 = 0.0
				var _first96 = true
				while true:
					if not _first96:
						i_4 = J.n(i_4) + 1.0
						pass
					_first96 = false
					if not (J.lt(i_4, 10.0)):
						break
					var j = J.fcall(plan, [s_3, 2.0])
					J.fcall(eq_3, [(j.get("t") if j is Dictionary else J.g(j, "t")), L_GameRuns.fxKey(b_16), "drawn to the mark"])
					J.fcall(ok_3, [(j.get("mk") if j is Dictionary else J.g(j, "mk"))])
					pass
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
				var j2 = J.fcall(plan, [s_3, 2.0])
				J.fcall(ok_3, [(not J.t((j2.get("mk") if j2 is Dictionary else J.g(j2, "mk")))), "Taunt overrides the mark"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 0.0)
				J.fcall(fresh_3, [20.0])
				var pu = J.fcall(kf, ["Marrow Mite", {"role": "mender"}])
				var o_3 = J.fcall(kf, ["Grave Beetle"])
				J.fcall(arena_3, [[pu, o_3], 0.0])
				L_GameGateRules.addSt(o_3, "sundered", 2.0)
				L_GameGateRules.addDot(o_3, "poison", 50.0, 3.0)
				var c_6 = J.fcall(plan, [pu, 1.0])
				J.fcall(eq_3, [(c_6.get("k") if c_6 is Dictionary else J.g(c_6, "k")), "cleanse"])
				J.fcall(eq_3, [(c_6.get("t") if c_6 is Dictionary else J.g(c_6, "t")), (o_3.get("id") if o_3 is Dictionary else J.g(o_3, "id"))])
				L_GameKits.kitAct(pu, c_6)
				J.fcall(ok_3, [((not J.t((o_3.get("st") if o_3 is Dictionary else J.g(o_3, "st")))) if J.t((not J.t((o_3.get("dots") if o_3 is Dictionary else J.g(o_3, "dots"))))) else (not J.t((o_3.get("dots") if o_3 is Dictionary else J.g(o_3, "dots"))))), "cleansed"])
			return J.fcall(J.get_global("steps"), [["Bulwark stance braces every other turn (a Sundered foe cannot); a Skirmisher steps back; a Hexer hexes; no kit doubles an affix", _f89], ["a Marker's mark draws every blow that can reach it next turn; Taunt overrides; a Purifier cleanses a stacked foe", _f95]])
		J.fcall(test_3, ["Kits: Bulwark stance braces every other turn (a Sundered foe cannot); a Skirmisher steps back; a Hexer hexes; no kit doubles an affix (and 1 more)", _f88])
		var _f97 = func():
			var _f98 = func():
				J.fcall(fresh_3, [30.0])
				var bw = J.fcall(kf, ["Coffin Crawler", {"role": "striker"}])
				var o_4 = J.fcall(kf, ["Skeleton Guard"])
				J.fcall(arena_3, [[bw, o_4], 1.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (bw.get("id") if bw is Dictionary else J.g(bw, "id")))
				J.fcall(eq_3, [J.g(J.fcall(plan, [bw, 3.0]), "k"), "burrow"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 3.0)
				L_GameKits.kitAct(bw, (bw.get("it") if bw is Dictionary else J.g(bw, "it")))
				J.fcall(ok_3, [(bw.get("burrow") if bw is Dictionary else J.g(bw, "burrow"))])
				J.fcall(eq_3, [L_GameRuns.currentTarget(), o_4, "your target moves to a foe in reach"])
				L_GameRuns.setTarget((bw.get("id") if bw is Dictionary else J.g(bw, "id")))
				J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (o_4.get("id") if o_4 is Dictionary else J.g(o_4, "id")), "cannot pick it"])
				var s_4 = J.fcall(plan, [bw, 4.0])
				J.fcall(ok_3, [(s_4.get("sf") if s_4 is Dictionary else J.g(s_4, "sf"))])
				J.fcall(near_3, [L_GameKits.kitAtk(bw, s_4), L_GameKits.KIT_SURFACE, 1.0e-9])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "blast", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 500.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse_3, [])])
				var h_7 = (bw.get("hp") if bw is Dictionary else J.g(bw, "hp"))
				J.fcall(fix_3, [0.5])
				L_GameRuns.act("sk:blast")
				J.fcall(ok_3, [J.lt((bw.get("hp") if bw is Dictionary else J.g(bw, "hp")), h_7), "room-wide damage reaches it"])
			var _f99 = func():
				J.fcall(fresh_3, [20.0])
				var s_5 = J.fcall(kf, ["Grave Beetle"])
				J.fcall(arena_3, [[s_5], 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
				else: J.sk(L_GameData.S, "kills", {})
				J.fcall(ok_3, [J.mc_test(_RE28, L_GameKits.kitChip(s_5)), ("unknown: " + J.s(L_GameKits.kitChip(s_5)))])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle", L_GameData.KNOW_AT)
				var _t100 = J.mc_includes(L_GameKits.kitChip(s_5), "Bulwark stance")
				J.fcall(ok_3, [(J.mc_includes(L_GameKits.kitChip(s_5), J.mc_slice(J.g((L_GameKits.KITS.get("stance") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "stance")), "rule"), 0.0, 20.0)) if (_t100 is Array or _t100 is Dictionary or (_t100 and _t100 == _t100)) else _t100), ("studied: " + J.s(L_GameKits.kitChip(s_5)))])
				var _f101 = func(t_1 = null):
					return (t_1.get("at") if t_1 is Dictionary else J.g(t_1, "at"))
				var tiers = J.mc_map(L_GameData.MASTERY, _f101)
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle", (tiers[1] if tiers is Array and tiers.size() > 1 else J.gi(tiers, 1.0)))
				J.fcall(ok_3, [J.mc_test(_RE29, L_GameKits.kitChip(s_5)), "Known: its state"])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle", J.gi(tiers, ((float(tiers.size()) if tiers is Array else J.length_(tiers)) - 1.0)))
				J.fcall(ok_3, [J.mc_includes(L_GameKits.kitChip(s_5), ("Answer: " + J.s(J.g((L_GameKits.KITS.get("stance") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "stance")), "ans")))), ("ledgered: " + J.s(L_GameKits.kitChip(s_5)))])
				var t_2 = J.fcall(kf, ["Tannery Brute"])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), t_2)
				if s_5 is Dictionary: s_5["hp"] = 1.0
				else: J.sk(s_5, "hp", 1.0)
				J.fcall(plan, [t_2, 2.0])
				J.fcall(ok_3, [J.mc_test(_RE30, J.g(L_GameGateRules.planTxt(t_2, (t_2.get("it") if t_2 is Dictionary else J.g(t_2, "it"))), "txt")), (("intent: " + J.call_static("JSON", "stringify", [(t_2.get("it") if t_2 is Dictionary else J.g(t_2, "it"))])) + J.s(J.g(L_GameGateRules.planTxt(t_2, (t_2.get("it") if t_2 is Dictionary else J.g(t_2, "it"))), "txt")))])
				var h_8 = J.fcall(renderAll_3, ["battle"])
				J.fcall(ok_3, [J.mc_includes(h_8, "class=\"kit"), "on the card"])
				var _f102 = func(k_6 = null):
					return J.fcall(ok_3, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameKits.KITS, k_6), "name")), J.g(J.gi(L_GameKits.KITS, k_6), "name"))), ("Turkish name " + J.s(k_6))])
				J.mc_forEach(L_GameKits.KIT_IDS, _f102)
				J.fcall(ok_3, [(not J.eq(L_UiView.trText("Kit ?"), "Kit ?")), "tr kit"])
				var _f103 = func(c_7 = null):
					return J.eq((c_7[0] if c_7 is Array and c_7.size() > 0 else J.gi(c_7, 0.0)), "kits")
				J.fcall(ok_3, [J.mc_some(L_UiCodex.CODEX, _f103)])
				var c_8 = L_UiCodex.codexSection("kits")
				var _f104 = func(k_7 = null):
					return J.fcall(ok_3, [J.mc_includes(c_8, J.g(J.gi(L_GameKits.KITS, k_7), "name"))])
				J.mc_forEach(L_GameKits.KIT_IDS, _f104)
			return J.fcall(J.get_global("steps"), [["a Burrower goes under every third turn, out of reach of single blows, and surfaces 50% harder; Corpse Explosion still finds it", _f98], ["the card shows \"Kit ?\" until the kind is studied, then the kit and its rule; Known adds its state; Ledgered the answer; intents read the kit", _f99]])
		J.fcall(test_3, ["Kits: a Burrower goes under every third turn, out of reach of single blows, and surfaces 50% harder; Corpse Explosion still finds it (and 1 more)", _f97])
		var _f105 = func():
			J.fcall(fresh_3, [30.0])
			var e_5 = J.fcall(kf, ["Tunnel Rat", {"hp": 100.0, "maxHp": 100.0}])
			J.fcall(arena_3, [[e_5, J.fcall(kf, ["Grave Beetle"])], 0.0])
			L_GameRuns.hurtFoe(e_5, 500.0, "fire")
			J.fcall(eq_3, [(e_5.get("cd") if e_5 is Dictionary else J.g(e_5, "cd")), "undone"])
			L_GameRuns.checkDeaths()
			var _f106 = func(x_5 = null):
				return J.eq((x_5.get("id") if x_5 is Dictionary else J.g(x_5, "id")), ("c" + J.s((e_5.get("id") if e_5 is Dictionary else J.g(e_5, "id")))))
			var c_9 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f106)
			J.fcall(eq_3, [(c_9.get("cd") if c_9 is Dictionary else J.g(c_9, "cd")), "undone"])
			J.fcall(eq_3, [L_GameGateRules.condRaise(c_9), J.g((L_GameGateRules.CORPSE_CONDS.get("undone") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "undone")), "raise")])
			var e2 = J.fcall(kf, ["Grave Beetle", {"hp": 100.0, "maxHp": 100.0}])
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), e2)
			L_GameRuns.hurtFoe(e2, 500.0, "phys")
			J.fcall(ok_3, [(not J.eq((e2.get("cd") if e2 is Dictionary else J.g(e2, "cd")), "undone")), "no weakness, no Undone"])
			var _t107 = J.mc_includes(L_GameSkillsMarket.DEATH_TRAITS, "undone")
			J.fcall(ok_3, [((L_GameSkillsMarket.TRAITS.get("undone") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "undone")) if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else _t107)])
			var m_8 = J.fcall(mkMinion_3, [{"lvl": 20.0, "kind": "Tunnel Rat", "traits": ["undone"], "rankI": 0.0}])
			J.fcall(eq_3, [L_GameKits.echoOf(m_8), "pack"])
			J.fcall(mkMinion_3, [{"lvl": 20.0, "rankI": 0.0}])
			J.fcall(mkMinion_3, [{"lvl": 20.0, "rankI": 0.0}])
			J.fcall(near_3, [L_GameKits.echoDmg(m_8, null), (1.0 + (J.n((L_GameKits.ECHO.get("pack") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "pack"))) * 2.0)), 1.0e-9])
			var b_17 = J.fcall(mkMinion_3, [{"lvl": 20.0, "kind": "Pyre Witch", "traits": ["undone"], "role": "mender"}])
			J.fcall(near_3, [L_GameKits.echoDmg(m_8, null), ((1.0 + (J.n((L_GameKits.ECHO.get("pack") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "pack"))) * 3.0)) * J.n(J.add(1.0, (L_GameKits.ECHO.get("banner") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "banner"))))), 1.0e-9, "a Banner echo lifts the others"])
			var w_1 = J.fcall(mkMinion_3, [{"lvl": 20.0, "kind": "Warren Bandit", "traits": ["undone"]}])
			J.fcall(near_3, [L_GameKits.echoDmg(w_1, null), J.add(1.0, (L_GameKits.ECHO.get("banner") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "banner"))), 1.0e-9, "a thief echo adds no damage"])
			var t_3 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			L_GameKits.echoHit(w_1, t_3)
			J.fcall(eq_3, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), (L_GameKits.ECHO.get("thief") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "thief")), "a thief echo gives mana"])
			var st = J.fcall(mkMinion_3, [{"lvl": 20.0, "kind": "Grave Beetle", "traits": ["undone"]}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 2.0)
			J.fcall(eq_3, [L_GameKits.echoDr(st, 1000.0), 700.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 3.0)
			J.fcall(eq_3, [L_GameKits.echoDr(st, 1000.0), 1000.0])
			var gc = J.fcall(mkMinion_3, [{"lvl": 20.0, "kind": "Drowned Priest", "traits": ["undone"]}])
			var v_4 = J.fcall(mkMinion_3, [{"lvl": 20.0}])
			if v_4 is Dictionary: v_4["hp"] = 0.0
			else: J.sk(v_4, "hp", 0.0)
			J.fcall(ok_3, [L_GameKits.echoCall(v_4)])
			J.fcall(eq_3, [(v_4.get("hp") if v_4 is Dictionary else J.g(v_4, "hp")), J.m_round((J.n((v_4.get("maxHp") if v_4 is Dictionary else J.g(v_4, "maxHp"))) * J.n((L_GameKits.ECHO.get("call") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "call")))))])
			if v_4 is Dictionary: v_4["hp"] = 0.0
			else: J.sk(v_4, "hp", 0.0)
			J.fcall(ok_3, [(not J.t(L_GameKits.echoCall(v_4))), "once a room"])
			J.fcall(ok_3, [J.mc_test(_RE31, J.fcall(renderAll_3, ["battle"])), "the minion card names its echo (the small card in its title)"])
			J.fcall(ok_3, [(not J.eq(L_UiView.trText("Undone"), "Undone"))])
		J.fcall(test_3, ["Undone: a weakness kill leaves an Undone body that rises with the trait and an echo of its kind's kit", _f105])
		var _f108 = func():
			J.fcall(fresh_3, [])
			J.fcall(setLvl_3, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_3, [(not J.t(L_GameKits.sweepOk(0.0))), "not cleared often enough"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN0", L_GameKits.SWEEP_CLEARS)
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null})
			J.fcall(ok_3, [L_GameKits.sweepOk(0.0)])
			if L_GameData.S is Dictionary: L_GameData.S["heat"] = {"0": 1.0}
			else: J.sk(L_GameData.S, "heat", {"0": 1.0})
			J.fcall(ok_3, [(not J.t(L_GameKits.sweepOk(0.0))), "Normal only"])
			if L_GameData.S is Dictionary: L_GameData.S["heat"] = {}
			else: J.sk(L_GameData.S, "heat", {})
			J.fcall(setLvl_3, [(J.n(J.add(L_GameData.gateRec(0.0), L_GameKits.SWEEP_LV)) - 1.0)])
			J.fcall(ok_3, [(not J.t(L_GameKits.sweepOk(0.0))), "not far enough above"])
			J.fcall(setLvl_3, [40.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_3, [J.mc_test(_RE32, J.fcall(renderAll_3, ["gates"])), "the gate card offers it"])
			var w0 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			var xp0_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
			var k0_1 = J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills")
			var sw0 = L_GamePlayer.T_("sweeps")
			var roll0 = L_GameData.secretRoll
			var _f109 = func():
				return false
			L_GameData.secretRoll = _f109
			J.fcall(ok_3, [L_GameKits.sweep(0.0)])
			J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w0) - 1.0), "one watch"])
			J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			J.fcall(ok_3, [(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sweep") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")) else J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))])
			J.fcall(ok_3, [J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "kills"), 0.0)])
			J.fcall(ok_3, [J.gt(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills"), k0_1), "quest progress"])
			J.fcall(eq_3, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")), 0.0, "nothing to raise"])
			J.fcall(eq_3, [L_GamePlayer.T_("sweeps"), J.add(sw0, 1.0)])
			J.fcall(ok_3, [J.mc_test(_RE33, J.fcall(renderAll_3, ["swept"]))])
			L_GameRuns.returnTown()
			J.fcall(ok_3, [(not ((J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) and J.t(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"))) and J.t(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), 0.0)))), "no fastest-clear record"])
			var e_6 = J.fcall(kf, ["Tunnel Rat", {"lvl": 10.0, "rankI": 0.0}])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"sweep": 1.0}
			else: J.sk(L_GameData.S, "run", {"sweep": 1.0})
			var a_3 = L_GameRuns.killXp(e_6)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {}
			else: J.sk(L_GameData.S, "run", {})
			var b_18 = L_GameRuns.killXp(e_6)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(near_3, [J.div(J.n(a_3), J.n(b_18)), L_GameKits.SWEEP_XP, 0.02, "80% kill XP"])
			J.fcall(fresh_3, [])
			J.fcall(setLvl_3, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}, "clrN0": L_GameKits.SWEEP_CLEARS}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}, "clrN0": L_GameKits.SWEEP_CLEARS})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			var _f110 = func():
				return true
			L_GameData.secretRoll = _f110
			J.fcall(ok_3, [L_GameKits.sweep(0.0)])
			J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "stopped at the master"])
			var _f111 = func(x_6 = null):
				return (x_6.get("secret") if x_6 is Dictionary else J.g(x_6, "secret"))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f111)])
			J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sweep"))), "fought as usual"])
			L_GameData.secretRoll = roll0
			J.fcall(ok_3, [(not J.eq(L_UiView.trText("Sweep"), "Sweep"))])
		J.fcall(test_3, ["Sweep: offered on an outgrown, Normal, uncursed gate cleared 5 times; pays the run at 80% kill XP; a secret master stops it", _f108])
	J.fcall(_f65, [])
	var _f112 = func():
		var _d113 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d113.get("test") if _d113 is Dictionary else J.g(_d113, "test"))
		var ok_4 = (_d113.get("ok") if _d113 is Dictionary else J.g(_d113, "ok"))
		var eq_4 = (_d113.get("eq") if _d113 is Dictionary else J.g(_d113, "eq"))
		var near_4 = (_d113.get("near") if _d113 is Dictionary else J.g(_d113, "near"))
		var fix_4 = (_d113.get("fix") if _d113 is Dictionary else J.g(_d113, "fix"))
		var fresh_4 = (_d113.get("fresh") if _d113 is Dictionary else J.g(_d113, "fresh"))
		var setLvl_4 = (_d113.get("setLvl") if _d113 is Dictionary else J.g(_d113, "setLvl"))
		var foe_4 = (_d113.get("foe") if _d113 is Dictionary else J.g(_d113, "foe"))
		var arena_4 = (_d113.get("arena") if _d113 is Dictionary else J.g(_d113, "arena"))
		var mkMinion_4 = (_d113.get("mkMinion") if _d113 is Dictionary else J.g(_d113, "mkMinion"))
		var bossFight_3 = (_d113.get("bossFight") if _d113 is Dictionary else J.g(_d113, "bossFight"))
		var renderAll_4 = (_d113.get("renderAll") if _d113 is Dictionary else J.g(_d113, "renderAll"))
		var _f114 = func():
			var P__8 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P__8.get("stats") if P__8 is Dictionary else J.g(P__8, "stats")), "constitution", 3000.0)
			if P__8 is Dictionary: P__8["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__8, "hp", L_GamePlayer.pMax())
			return P__8
		var big = _f114
		var _f115 = func(b_19 = null):
			if b_19 is Dictionary: b_19["hp"] = J.m_floor((J.n((b_19.get("maxHp") if b_19 is Dictionary else J.g(b_19, "maxHp"))) * 0.4))
			else: J.sk(b_19, "hp", J.m_floor((J.n((b_19.get("maxHp") if b_19 is Dictionary else J.g(b_19, "maxHp"))) * 0.4)))
			L_GamePhasesTown.checkPhase()
			return b_19
		var toPhase2 = _f115
		var _f116 = func(n_3 = null):
			var t_4 = (L_GameData.MASTERY[1] if L_GameData.MASTERY is Array and L_GameData.MASTERY.size() > 1 else J.gi(L_GameData.MASTERY, 1.0))
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_3, ((t_4.get("bossAt") if t_4 is Dictionary else J.g(t_4, "bossAt")) if J.t((t_4.get("bossAt") if t_4 is Dictionary else J.g(t_4, "bossAt"))) else (t_4.get("at") if t_4 is Dictionary else J.g(t_4, "at"))))
		var knownAt = _f116
		var _f117 = func():
			var _f118 = func():
				J.fcall(fresh_4, [30.0])
				var _f119 = func(D__1 = null, di_1 = null):
					var K_1 = J.gi(L_GameBossKits.BOSS_KIT, J.gi((D__1.get("boss") if D__1 is Dictionary else J.g(D__1, "boss")), 0.0))
					J.fcall(ok_4, [((J.length_((K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves"))) <= 3.0) if J.t(((J.length_((K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves"))) >= 2.0) if (K_1 is Array or K_1 is Dictionary or (K_1 and K_1 == K_1)) else K_1)) else ((J.length_((K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves"))) >= 2.0) if (K_1 is Array or K_1 is Dictionary or (K_1 and K_1 == K_1)) else K_1)), (D__1.get("name") if D__1 is Dictionary else J.g(D__1, "name"))])
					var _f120 = func(m_9 = null):
						return J.gi(L_GameGateRules.BOSS_ABIL, m_9)
					J.fcall(ok_4, [J.mc_every((K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves")), _f120), "known moves"])
					J.fcall(ok_4, [J.gi(L_GameBossKits.TWISTS, (K_1.get("twist") if K_1 is Dictionary else J.g(K_1, "twist"))), "a twist"])
					if J.t((K_1.get("hazard") if K_1 is Dictionary else J.g(K_1, "hazard"))):
						J.fcall(ok_4, [J.gi(L_GameBossKits.HAZARDS, (K_1.get("hazard") if K_1 is Dictionary else J.g(K_1, "hazard")))])
						pass
					var b_20 = J.fcall(bossFight_3, [di_1])
					J.fcall(eq_4, [J.call_static("JSON", "stringify", [(b_20.get("kit") if b_20 is Dictionary else J.g(b_20, "kit"))]), J.call_static("JSON", "stringify", [(K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves"))])])
					J.fcall(eq_4, [(b_20.get("abil") if b_20 is Dictionary else J.g(b_20, "abil")), J.gi((K_1.get("moves") if K_1 is Dictionary else J.g(K_1, "moves")), 0.0)])
					for t_5 in J.keys((K_1.get("res") if K_1 is Dictionary else J.g(K_1, "res"))):
						var _t121 = (not J.eq(L_GameData.foeRes(b_20, t_5), J.gi(L_GameData.placeRes(), t_5)))
						J.fcall(ok_4, [(_t121 if (_t121 is Array or _t121 is Dictionary or (_t121 and _t121 == _t121)) else 0.0), ("its own resistance " + J.s(t_5))])
						pass
				J.mc_forEach(J.mc_slice(L_GameData.DUNGEONS, 0.0, L_GameData.GATE_N), _f119)
				var b_21 = J.fcall(bossFight_3, [2.0])
				var _t122 = J.g(L_GameData.placeRes(), "fire")
				J.fcall(eq_4, [L_GameData.foeRes(b_21, "fire"), J.m_min_v([L_GameData.FOE_RES_MAX, J.add((_t122 if (_t122 is Array or _t122 is Dictionary or (_t122 and _t122 == _t122)) else 0.0), 0.5)])])
				var c_10 = L_GamePhasesTown.siegeFoe("vanguard", 20.0, 5.0, true, false)
				J.fcall(eq_4, [J.call_static("JSON", "stringify", [(c_10.get("kit") if c_10 is Dictionary else J.g(c_10, "kit"))]), J.call_static("JSON", "stringify", [["decree", "purge", "rally"]])])
				L_GameBossKits.BOSS_KITS_ON = false
				var o_5 = J.fcall(bossFight_3, [3.0])
				J.fcall(ok_4, [(J.eq((o_5.get("abil") if o_5 is Dictionary else J.g(o_5, "abil")), "hymn") if J.t((not J.t((o_5.get("kit") if o_5 is Dictionary else J.g(o_5, "kit"))))) else (not J.t((o_5.get("kit") if o_5 is Dictionary else J.g(o_5, "kit")))))])
				L_GameBossKits.BOSS_KITS_ON = true
			var _f123 = func():
				J.fcall(fresh_4, [30.0])
				var b_22 = J.fcall(bossFight_3, [1.0])
				var P__9 = J.fcall(big, [])
				J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "striker"}])
				var seen = []
				var i_5 = 0.0
				var _first124 = true
				while true:
					if not _first124:
						i_5 = J.n(i_5) + 1.0
						pass
					_first124 = false
					if not ((J.lt(i_5, 30.0) and ((float(seen.size()) if seen is Array else J.length_(seen)) < 4.0))):
						break
					var mv_1 = (b_22.get("abil") if b_22 is Dictionary else J.g(b_22, "abil"))
					if (J.t(L_GameGateRules.bossTurn(b_22)) and not J.t((b_22.get("charging") if b_22 is Dictionary else J.g(b_22, "charging")))):
						J.mc_push(seen, mv_1)
						pass
					pass
				J.fcall(eq_4, [J.mc_join(J.mc_slice(seen, 0.0, 3.0)), "bonewall,lock,bash"])
				J.fcall(eq_4, [(seen[3] if seen is Array and seen.size() > 3 else J.gi(seen, 3.0)), "bonewall", "and around again"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_9 = J.fcall(renderAll_4, ["battle"])
				J.fcall(ok_4, [J.mc_includes(h_9, ("Next: " + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b_22.get("abil") if b_22 is Dictionary else J.g(b_22, "abil"))), "name"))))])
				J.fcall(ok_4, [(not J.mc_includes(h_9, " &rarr; ")), "Unknown: the next move only"])
				J.fcall(knownAt, [(b_22.get("base") if b_22 is Dictionary else J.g(b_22, "base"))])
				h_9 = J.fcall(renderAll_4, ["battle"])
				var _t125 = J.mc_includes(h_9, (("Next: " + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b_22.get("abil") if b_22 is Dictionary else J.g(b_22, "abil"))), "name"))) + " &rarr; "))
				J.fcall(ok_4, [(_t125 if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else J.mc_includes(h_9, (("Next: " + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b_22.get("abil") if b_22 is Dictionary else J.g(b_22, "abil"))), "name"))) + " → "))), "Known: the rotation"])
				J.fcall(eq_4, [J.call_static("JSON", "stringify", [L_GameBossKits.bossNext(b_22)]), J.call_static("JSON", "stringify", [J.mc_concat(J.mc_slice((b_22.get("kit") if b_22 is Dictionary else J.g(b_22, "kit")), (b_22.get("kitIx") if b_22 is Dictionary else J.g(b_22, "kitIx"))), J.mc_slice((b_22.get("kit") if b_22 is Dictionary else J.g(b_22, "kit")), 0.0, (b_22.get("kitIx") if b_22 is Dictionary else J.g(b_22, "kitIx"))))])])
			return J.fcall(J.get_global("steps"), [["every gate boss and the Captain carry two or three moves, a twist and a personal resistance; the kits-off switch keeps one move", _f118], ["moves come in rotation, each at its own pace; the card names the next move, and from Known the one after", _f123]])
		J.fcall(test_4, ["Boss kits: every gate boss and the Captain carry two or three moves, a twist and a personal resistance; the kits-off switch keeps one move (and 1 more)", _f117])
		var _f126 = func():
			J.fcall(fresh_4, [30.0])
			var b_23 = J.fcall(bossFight_3, [0.0])
			var P__10 = J.fcall(big, [])
			var v_5 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "vanguard"}])
			var m_10 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "mender"}])
			J.fcall(fix_4, [0.5])
			L_GameGateRules.fireAbility(b_23, "gnaw")
			var _t127 = ((v_5.get("dots") if v_5 is Dictionary else J.g(v_5, "dots")) if J.t(J.lt((v_5.get("hp") if v_5 is Dictionary else J.g(v_5, "hp")), (v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp")))) else J.lt((v_5.get("hp") if v_5 is Dictionary else J.g(v_5, "hp")), (v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp"))))
			J.fcall(ok_4, [(J.g((v_5.get("dots") if v_5 is Dictionary else J.g(v_5, "dots")), "bleed") if (_t127 is Array or _t127 is Dictionary or (_t127 and _t127 == _t127)) else _t127), "the front row bleeds"])
			J.fcall(eq_4, [(P__10.get("hp") if P__10 is Dictionary else J.g(P__10, "hp")), L_GamePlayer.pMax()])
			J.fcall(fresh_4, [30.0])
			b_23 = J.fcall(bossFight_3, [1.0])
			J.fcall(big, [])
			var v2 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "vanguard"}])
			L_GameGateRules.fireAbility(b_23, "bash")
			J.fcall(ok_4, [L_GameGateRules.hasSt(v2, "sundered")])
			J.fcall(fresh_4, [30.0])
			b_23 = J.fcall(bossFight_3, [2.0])
			var P2_1 = J.fcall(big, [])
			var f_2 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "vanguard"}])
			var bk_1 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "mender"}])
			L_GameGateRules.fireAbility(b_23, "burnground")
			J.fcall(ok_4, [(J.eq(J.g(J.g((f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots")), "burn"), "t"), 3.0) if J.t((J.g((f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots")), "burn") if J.t((f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots"))) else (f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots")))) else (J.g((f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots")), "burn") if J.t((f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots"))) else (f_2.get("dots") if f_2 is Dictionary else J.g(f_2, "dots"))))])
			J.fcall(ok_4, [(not (J.t((bk_1.get("dots") if bk_1 is Dictionary else J.g(bk_1, "dots"))) and J.t(J.g((bk_1.get("dots") if bk_1 is Dictionary else J.g(bk_1, "dots")), "burn")))), "the back row does not burn"])
			var h_10 = (bk_1.get("hp") if bk_1 is Dictionary else J.g(bk_1, "hp"))
			L_GameGateRules.fireAbility(b_23, "lance")
			J.fcall(ok_4, [J.lt((bk_1.get("hp") if bk_1 is Dictionary else J.g(bk_1, "hp")), h_10), "the lance finds the back-row minion"])
			if bk_1 is Dictionary: bk_1["hp"] = 0.0
			else: J.sk(bk_1, "hp", 0.0)
			var ph = (P2_1.get("hp") if P2_1 is Dictionary else J.g(P2_1, "hp"))
			L_GameGateRules.fireAbility(b_23, "lance")
			J.fcall(ok_4, [J.lt((P2_1.get("hp") if P2_1 is Dictionary else J.g(P2_1, "hp")), ph), "no minion behind: you"])
			J.fcall(eq_4, [J.g(L_GameGateRules.chargeInfo({"charging": true, "hp": 1.0, "move": "lance"}), "hint"), "Ward or freeze it"])
		J.fcall(test_4, ["Boss kits: Gnaw bleeds, Shield Bash sunders, Burning Ground burns the front row, Ember Lance and Called Shot find the back row", _f126])
		var _f128 = func():
			var _f129 = func():
				J.fcall(fresh_4, [30.0])
				var b_24 = J.fcall(bossFight_3, [1.0])
				J.fcall(big, [])
				var m_11 = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "striker"}])
				var w_2 = J.fcall(mkMinion_4, [{"lvl": 5.0, "role": "vanguard"}])
				if m_11 is Dictionary: m_11["atk"] = (J.n((w_2.get("atk") if w_2 is Dictionary else J.g(w_2, "atk"))) * 10.0)
				else: J.sk(m_11, "atk", (J.n((w_2.get("atk") if w_2 is Dictionary else J.g(w_2, "atk"))) * 10.0))
				var t0_1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
				L_GameGateRules.fireAbility(b_24, "lock")
				J.fcall(eq_4, [(m_11.get("lock") if m_11 is Dictionary else J.g(m_11, "lock")), J.add(t0_1, 3.0)])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", J.add(t0_1, 1.0))
				var _t130 = L_GameBossKits.lockedNow(m_11)
				J.fcall(ok_4, [((not J.t(L_GameBossKits.hittable(m_11))) if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else _t130), "locked"])
				var a_4 = J.fcall(foe_4, [{"hp": 1000000.0, "maxHp": 1000000.0, "atk": 10.0, "role": "striker"}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), a_4)
				var i_6 = 0.0
				var _first131 = true
				while true:
					if not _first131:
						i_6 = J.n(i_6) + 1.0
						pass
					_first131 = false
					if not (J.lt(i_6, 20.0)):
						break
					J.del(a_4, "it")
					L_GameGateRules.rollIntent(a_4)
					J.fcall(ok_4, [(not J.eq(J.g((a_4.get("it") if a_4 is Dictionary else J.g(a_4, "it")), "t"), L_GameRuns.fxKey(m_11))), "never aimed at the locked minion"])
					pass
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", J.add(t0_1, 3.0))
				var _t132 = (not J.t(L_GameBossKits.lockedNow(m_11)))
				J.fcall(ok_4, [(L_GameBossKits.hittable(m_11) if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else _t132), "back after two turns"])
				var o_6 = J.fcall(bossFight_3, [4.0])
				J.fcall(big, [])
				var r = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "striker"}])
				if r is Dictionary: r["atk"] = 100000.0
				else: J.sk(r, "atk", 100000.0)
				L_GameGateRules.fireAbility(o_6, "ironthorns")
				var _t133 = ((r.get("dots") if r is Dictionary else J.g(r, "dots")) if J.t(J.gt((r.get("root") if r is Dictionary else J.g(r, "root")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) else J.gt((r.get("root") if r is Dictionary else J.g(r, "root")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")))
				J.fcall(ok_4, [(J.g((r.get("dots") if r is Dictionary else J.g(r, "dots")), "poison") if (_t133 is Array or _t133 is Dictionary or (_t133 and _t133 == _t133)) else _t133)])
				var _o134 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _t135 = J.n((_o134.get("turn") if _o134 is Dictionary else J.g(_o134, "turn")))
				if _o134 is Dictionary: _o134["turn"] = _t135 + 1.0
				else: J.sk(_o134, "turn", _t135 + 1.0)
				var _t136 = L_GameBossKits.lockedNow(r)
				J.fcall(ok_4, [(L_GameBossKits.hittable(r) if (_t136 is Array or _t136 is Dictionary or (_t136 and _t136 == _t136)) else _t136), "rooted: it cannot act but can be hit"])
				L_GameGateRules.clearAll(r)
				J.fcall(ok_4, [((r.get("root") if r is Dictionary else J.g(r, "root")) == null), "gone when the room ends"])
			var _f137 = func():
				J.fcall(fresh_4, [30.0])
				var b_25 = [null]
				b_25[0] = J.fcall(bossFight_3, [3.0])
				var P__11 = J.fcall(big, [])
				if P__11 is Dictionary: P__11["mana"] = L_GamePlayer.pMana()
				else: J.sk(P__11, "mana", L_GamePlayer.pMana())
				J.sk(b_25[0], "hp", J.div(J.n(J.g(b_25[0], "maxHp")), 2.0))
				var hb_1 = J.g(b_25[0], "hp")
				L_GameGateRules.fireAbility(b_25[0], "tithe")
				J.fcall(eq_4, [(P__11.get("mana") if P__11 is Dictionary else J.g(P__11, "mana")), (J.n(L_GamePlayer.pMana()) - J.m_round((J.n(L_GamePlayer.pMana()) * 0.2)))])
				J.fcall(ok_4, [J.gt(J.g(b_25[0], "hp"), hb_1)])
				var m_12 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "striker"}])
				L_GameGateRules.fireAbility(b_25[0], "bite")
				J.fcall(ok_4, [L_GameGateRules.hasSt(m_12, "hexed")])
				b_25[0] = J.fcall(bossFight_3, [4.0])
				L_GameGateRules.fireAbility(b_25[0], "seedfall")
				var _f138 = func(x_7 = null):
					return (not J.eq(x_7, b_25[0]))
				var s_6 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f138)
				J.fcall(ok_4, [(((s_6.get("seed") if s_6 is Dictionary else J.g(s_6, "seed")) != null) if (s_6 is Array or s_6 is Dictionary or (s_6 and s_6 == s_6)) else s_6), "a seedling"])
				J.sk(b_25[0], "hp", J.div(J.n(J.g(b_25[0], "maxHp")), 2.0))
				var h2_1 = J.g(b_25[0], "hp")
				L_GameGateRules.fireAbility(b_25[0], "graft")
				J.fcall(ok_4, [(not J.mc_includes(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), s_6)), "drunk"])
				J.fcall(ok_4, [J.gt(J.g(b_25[0], "hp"), h2_1)])
				J.sk(b_25[0], "kitIx", 1.0)
				J.sk(b_25[0], "abil", "ironthorns")
				L_GameBossKits.nextMove(b_25[0])
				J.fcall(eq_4, [J.g(b_25[0], "abil"), "seedfall", "no seedling: Graft is skipped"])
				b_25[0] = J.fcall(bossFight_3, [5.0])
				L_GameGateRules.fireAbility(b_25[0], "summons")
				var _f139 = func(x_8 = null):
					return (not J.eq(x_8, b_25[0]))
				var g_2 = J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f139)
				J.fcall(eq_4, [(float(g_2.size()) if g_2 is Array else J.length_(g_2)), 2.0])
				var _f140 = func(x_9 = null):
					return (J.eq(L_GameKits.kitOf(x_9), "shield") if J.t(J.eq((x_9.get("base") if x_9 is Dictionary else J.g(x_9, "base")), "Throne Guard")) else J.eq((x_9.get("base") if x_9 is Dictionary else J.g(x_9, "base")), "Throne Guard"))
				J.fcall(ok_4, [J.mc_every(g_2, _f140)])
			return J.fcall(J.get_global("steps"), [["Keymaster's Lock takes a minion out of the fight for two turns; Iron Thorns roots and rots one; locked minions draw no blows", _f129], ["Tithe of Teeth drains mana and mends; Bite of Faith hexes; Graft drinks a seedling (and is skipped without one); Court Summons calls Throne Guards", _f137]])
		J.fcall(test_4, ["Boss kits: Keymaster's Lock takes a minion out of the fight for two turns; Iron Thorns roots and rots one; locked minions draw no blows (and 1 more)", _f128])
		var _f141 = func():
			J.fcall(fresh_4, [30.0])
			var b_26 = J.fcall(bossFight_3, [5.0])
			J.fcall(big, [])
			var m_13 = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "striker"}])
			if m_13 is Dictionary: m_13["atk"] = 1000000.0
			else: J.sk(m_13, "atk", 1000000.0)
			J.fcall(mkMinion_4, [{"lvl": 10.0, "role": "mender"}])
			if b_26 is Dictionary: b_26["kitIx"] = 2.0
			else: J.sk(b_26, "kitIx", 2.0)
			if b_26 is Dictionary: b_26["abil"] = "edict"
			else: J.sk(b_26, "abil", "edict")
			if b_26 is Dictionary: b_26["abilT"] = 1.0
			else: J.sk(b_26, "abilT", 1.0)
			J.fcall(ok_4, [L_GameGateRules.bossTurn(b_26)])
			J.fcall(ok_4, [(b_26.get("charging") if b_26 is Dictionary else J.g(b_26, "charging"))])
			J.fcall(eq_4, [(b_26.get("edictT") if b_26 is Dictionary else J.g(b_26, "edictT")), L_GameRuns.fxKey(m_13), "the strongest is named"])
			J.fcall(ok_4, [J.mc_test(_RE34, J.g(L_GameGateRules.chargeInfo(b_26), "hint"))])
			J.fcall(ok_4, [J.mc_includes(J.g(L_GameGateRules.chargeInfo(b_26), "ans"), "guard")])
			J.fcall(ok_4, [L_GameGateRules.bossTurn(b_26)])
			J.fcall(eq_4, [(m_13.get("hp") if m_13 is Dictionary else J.g(m_13, "hp")), 0.0, "executed"])
			J.fcall(ok_4, [(not J.t((b_26.get("edictT") if b_26 is Dictionary else J.g(b_26, "edictT"))))])
			J.fcall(eq_4, [(b_26.get("abil") if b_26 is Dictionary else J.g(b_26, "abil")), "decree", "the rotation goes on"])
			b_26 = J.fcall(bossFight_3, [5.0])
			J.fcall(big, [])
			m_13 = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "striker"}])
			if m_13 is Dictionary: m_13["atk"] = 1000000.0
			else: J.sk(m_13, "atk", 1000000.0)
			var v_6 = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "vanguard"}])
			if v_6 is Dictionary: v_6["maxHp"] = 1000000000.0
			else: J.sk(v_6, "maxHp", 1000000000.0)
			if v_6 is Dictionary: v_6["hp"] = 1000000000.0
			else: J.sk(v_6, "hp", 1000000000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
			if b_26 is Dictionary: b_26["edictT"] = L_GameRuns.fxKey(m_13)
			else: J.sk(b_26, "edictT", L_GameRuns.fxKey(m_13))
			L_GameGateRules.fireAbility(b_26, "edict")
			J.fcall(ok_4, [J.gt((m_13.get("hp") if m_13 is Dictionary else J.g(m_13, "hp")), 0.0), "Taunt: a vanguard takes it"])
			J.fcall(ok_4, [J.lt((v_6.get("hp") if v_6 is Dictionary else J.g(v_6, "hp")), 1000000000.0)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 0.0)
			if b_26 is Dictionary: b_26["edictT"] = L_GameRuns.fxKey(m_13)
			else: J.sk(b_26, "edictT", L_GameRuns.fxKey(m_13))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
			L_GameGateRules.fireAbility(b_26, "edict")
			J.fcall(ok_4, [J.gt((m_13.get("hp") if m_13 is Dictionary else J.g(m_13, "hp")), 0.0), "Guard: the vanguard takes it"])
			J.fcall(ok_4, [(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard") == null)])
			if b_26 is Dictionary: b_26["kitIx"] = 2.0
			else: J.sk(b_26, "kitIx", 2.0)
			if b_26 is Dictionary: b_26["abil"] = "edict"
			else: J.sk(b_26, "abil", "edict")
			if b_26 is Dictionary: b_26["abilT"] = 1.0
			else: J.sk(b_26, "abilT", 1.0)
			L_GameGateRules.bossTurn(b_26)
			J.fcall(ok_4, [(b_26.get("charging") if b_26 is Dictionary else J.g(b_26, "charging"))])
			if b_26 is Dictionary: b_26["stun"] = 1.0
			else: J.sk(b_26, "stun", 1.0)
			L_GameRuns.act("strike")
			J.fcall(ok_4, [(J.gt((m_13.get("hp") if m_13 is Dictionary else J.g(m_13, "hp")), 0.0) if J.t((not J.t((b_26.get("charging") if b_26 is Dictionary else J.g(b_26, "charging"))))) else (not J.t((b_26.get("charging") if b_26 is Dictionary else J.g(b_26, "charging"))))), "frozen: the Edict is broken"])
		J.fcall(test_4, ["Boss kits: the Edict of Ash names a minion and executes it unless Guard or Taunt puts another vanguard under it; freezing breaks it", _f141])
		var _f142 = func():
			J.fcall(fresh_4, [30.0])
			J.fcall(setLvl_4, [30.0])
			var b_27 = [null]
			b_27[0] = J.fcall(bossFight_3, [0.0])
			L_GameBossKits.bossTwist(b_27[0])
			J.fcall(eq_4, [J.g(b_27[0], "twist"), "crown"])
			L_GameGateRules.fireAbility(b_27[0], "swarm")
			var _f143 = func(x_10 = null):
				return (not J.eq(x_10, b_27[0]))
			var adds = J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f143)
			J.fcall(eq_4, [(float(adds.size()) if adds is Array else J.length_(adds)), 3.0, "three answer"])
			var _f144 = func(a_5 = null):
				return J.eq(L_GameKits.kitOf(a_5), "pack")
			J.fcall(ok_4, [J.mc_every(adds, _f144), "Pack hunters"])
			b_27[0] = J.fcall(bossFight_3, [1.0])
			J.fcall(big, [])
			J.fcall(toPhase2, [b_27[0]])
			J.fcall(eq_4, [J.g(b_27[0], "twist"), "watch"])
			J.fcall(eq_4, [L_GameGateRules.sigMove(b_27[0]), J.g(b_27[0], "abil"), "no Sundering Blow"])
			J.sk(b_27[0], "abilT", 1.0)
			L_GameGateRules.bossTurn(b_27[0])
			J.fcall(ok_4, [(not J.eq(J.g(b_27[0], "move"), "sunder"))])
			var m_14 = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "vanguard"}])
			if m_14 is Dictionary: m_14["maxHp"] = 1000000.0
			else: J.sk(m_14, "maxHp", 1000000.0)
			if m_14 is Dictionary: m_14["hp"] = 1000000.0
			else: J.sk(m_14, "hp", 1000000.0)
			var x_11 = J.fcall(foe_4, [{"hp": 100.0}])
			if x_11 is Dictionary: x_11["shield"] = 50.0
			else: J.sk(x_11, "shield", 50.0)
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), x_11)
			L_GameRuns.HITTER = m_14
			L_GameRuns.hurtFoe(b_27[0], 1000.0)
			L_GameRuns.HITTER = null
			J.fcall(ok_4, [J.lt((m_14.get("hp") if m_14 is Dictionary else J.g(m_14, "hp")), 1000000.0), "the Last Watch bites back"])
			if x_11 is Dictionary: x_11["shield"] = 0.0
			else: J.sk(x_11, "shield", 0.0)
			J.sk(b_27[0], "shield", 0.0)
			if m_14 is Dictionary: m_14["hp"] = 1000000.0
			else: J.sk(m_14, "hp", 1000000.0)
			L_GameRuns.HITTER = m_14
			L_GameRuns.hurtFoe(b_27[0], 1000.0)
			L_GameRuns.HITTER = null
			J.fcall(eq_4, [(m_14.get("hp") if m_14 is Dictionary else J.g(m_14, "hp")), 1000000.0, "with no shield standing it does not"])
			b_27[0] = J.fcall(bossFight_3, [2.0])
			J.fcall(toPhase2, [b_27[0]])
			J.fcall(eq_4, [J.g(b_27[0], "imm"), "fire"])
			J.fcall(eq_4, [L_GameData.foeRes(b_27[0], "fire"), 1.0])
			var h_11 = J.g(b_27[0], "hp")
			L_GameRuns.hurtFoe(b_27[0], 5000.0, "fire")
			J.fcall(eq_4, [(J.n(h_11) - J.n(J.g(b_27[0], "hp"))), 1.0, "immune to fire"])
			var _f145 = func(k_8 = null):
				return (k_8 is String and k_8 == "cinder")
			J.fcall(eq_4, [J.length_(J.mc_filter(J.g(b_27[0], "kit"), _f145)), 2.0, "Cinder Wave every second move"])
			b_27[0] = J.fcall(bossFight_3, [3.0])
			J.fcall(toPhase2, [b_27[0]])
			var a_6 = J.fcall(foe_4, [{"hp": 1000000.0}])
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), a_6)
			L_GameBossKits.bossRoomTurn()
			J.fcall(ok_4, [(not J.t(L_GameGateRules.hasSt(a_6, "hasted")))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence", 2.0)
			L_GameBossKits.bossRoomTurn()
			J.fcall(ok_4, [L_GameGateRules.hasSt(a_6, "hasted"), "silenced: its adds are Hasted"])
			b_27[0] = J.fcall(bossFight_3, [4.0])
			J.fcall(toPhase2, [b_27[0]])
			L_GameGateRules.fireAbility(b_27[0], "seedfall")
			var _f146 = func(o_7 = null):
				return (((o_7.get("seed") if o_7 is Dictionary else J.g(o_7, "seed")) != null) if J.t((not J.eq(o_7, b_27[0]))) else (not J.eq(o_7, b_27[0])))
			var s_7 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f146)
			J.fcall(ok_4, [s_7])
			var _o147 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var _t148 = J.add((_o147.get("turn") if _o147 is Dictionary else J.g(_o147, "turn")), 2.0)
			if _o147 is Dictionary: _o147["turn"] = _t148
			else: J.sk(_o147, "turn", _t148)
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_4, [(s_7.get("base") if s_7 is Dictionary else J.g(s_7, "base")), "Thorn Troll", "Bloom"])
			J.fcall(ok_4, [((s_7.get("seed") if s_7 is Dictionary else J.g(s_7, "seed")) == null)])
			b_27[0] = J.fcall(bossFight_3, [5.0])
			var P__12 = J.fcall(big, [])
			J.fcall(toPhase2, [b_27[0]])
			J.fcall(eq_4, [J.g(b_27[0], "twist"), "book"])
			var seq_3 = []
			J.sk(b_27[0], "mvN", 0.0)
			var i_7 = 0.0
			var _first149 = true
			while true:
				if not _first149:
					i_7 = J.n(i_7) + 1.0
					pass
				_first149 = false
				if not (J.lt(i_7, 6.0)):
					break
				L_GameBossKits.nextMove(b_27[0])
				J.mc_push(seq_3, J.g(b_27[0], "abil"))
				pass
			var _f150 = func(v_7 = null):
				return (v_7 is String and v_7 == "mirror")
			J.fcall(eq_4, [J.length_(J.mc_filter(seq_3, _f150)), 2.0, "every third move"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastSk", null)
			var hp = (P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp"))
			L_GameBossKits.mirrorLands(b_27[0])
			J.fcall(ok_4, [J.lt((P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp")), hp), "nothing to copy: a Royal Decree"])
			if P__12 is Dictionary: P__12["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__12, "hp", L_GamePlayer.pMax())
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastSk", "spear")
			hp = (P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp"))
			L_GameBossKits.mirrorLands(b_27[0])
			J.fcall(ok_4, [J.lt((P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp")), hp)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastSk", "curse")
			L_GameBossKits.mirrorLands(b_27[0])
			J.fcall(ok_4, [L_GameGateRules.hasSt(P__12, "sundered")])
		J.fcall(test_4, ["Boss kits: each gate boss's second phase has its own twist instead of Sundering Blow", _f142])
		var _f151 = func():
			J.fcall(fresh_4, [30.0])
			var b_28 = J.fcall(bossFight_3, [2.0])
			J.fcall(eq_4, [L_GameBossKits.smokeK(), L_GameBossKits.BK_SMOKE])
			if b_28 is Dictionary: b_28["hp"] = 0.0
			else: J.sk(b_28, "hp", 0.0)
			J.fcall(eq_4, [L_GameBossKits.smokeK(), 1.0, "only while it stands"])
			b_28 = J.fcall(bossFight_3, [3.0])
			var s_8 = (L_GameSkillsMarket.SKILL.get("spear") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "spear"))
			J.fcall(eq_4, [L_GameFaithStory.skCost(s_8), (J.n((s_8.get("cost") if s_8 is Dictionary else J.g(s_8, "cost"))) * 2.0)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "naveU", 1.0)
			J.fcall(eq_4, [L_GameFaithStory.skCost(s_8), (s_8.get("cost") if s_8 is Dictionary else J.g(s_8, "cost")), "only the first skill"])
			b_28 = J.fcall(bossFight_3, [4.0])
			var bk_2 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "mender"}])
			var fr = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "vanguard"}])
			L_GameBossKits.bossEndTurn()
			J.fcall(ok_4, [J.lt((bk_2.get("hp") if bk_2 is Dictionary else J.g(bk_2, "hp")), (bk_2.get("maxHp") if bk_2 is Dictionary else J.g(bk_2, "maxHp"))), "the back row"])
			J.fcall(eq_4, [(fr.get("hp") if fr is Dictionary else J.g(fr, "hp")), (fr.get("maxHp") if fr is Dictionary else J.g(fr, "maxHp")), "not the front"])
			L_GameBossKits.BOSS_KITS_ON = false
			b_28 = J.fcall(bossFight_3, [4.0])
			var bk2 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "mender"}])
			L_GameBossKits.bossEndTurn()
			J.fcall(eq_4, [(bk2.get("hp") if bk2 is Dictionary else J.g(bk2, "hp")), (bk2.get("maxHp") if bk2 is Dictionary else J.g(bk2, "maxHp")), "kits off: no hazard"])
			L_GameBossKits.BOSS_KITS_ON = true
		J.fcall(test_4, ["Boss kits: hazards rule the room while their boss stands: Smoke weakens Bone Ward, the Echoing nave doubles the first skill, Roots bite the back row", _f151])
		var _f152 = func():
			var _f153 = func():
				J.fcall(fresh_4, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["rival"] = J.call_static("Object", "assign", [L_GameRivalTrials.rivalDef(), {"name": "Vex", "met": 1.0, "stash": [{"role": "mender"}, {"role": "mender"}, {"role": "vanguard"}]}])
				else: J.sk(L_GameData.S, "rival", J.call_static("Object", "assign", [L_GameRivalTrials.rivalDef(), {"name": "Vex", "met": 1.0, "stash": [{"role": "mender"}, {"role": "mender"}, {"role": "vanguard"}]}]))
				J.fcall(eq_4, [L_GameBossKits.rivalKitMove(), "mender"])
				J.fcall(eq_4, [L_GameBossKits.rivalKitName(), J.g((L_GameGateRules.BOSS_ABIL.get("blackmass") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "blackmass")), "name")])
				J.fcall(arena_4, [[J.fcall(foe_4, [])], 2.0])
				var r_1 = L_GameRivalTrials.makeRival(2.0, 20.0)
				J.fcall(eq_4, [J.call_static("JSON", "stringify", [(r_1.get("kit") if r_1 is Dictionary else J.g(r_1, "kit"))]), J.call_static("JSON", "stringify", [[L_GameRivalTrials.RIVAL_ABIL, "blackmass"]])])
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "stash", [])
				J.fcall(ok_4, [(not J.t(J.g(L_GameRivalTrials.makeRival(2.0, 20.0), "kit"))), "no bodies: the old single move"])
				var R = J.fcall(foe_4, [{"hp": 1000000.0, "maxHp": 1000000.0, "atk": 100.0}])
				var f1 = J.fcall(foe_4, [{"hp": 50.0, "maxHp": 100.0}])
				J.fcall(arena_4, [[R, f1], 2.0])
				L_GameBossKits.fireKitMove(R, "blackmass")
				J.fcall(eq_4, [(f1.get("hp") if f1 is Dictionary else J.g(f1, "hp")), 65.0])
				L_GameBossKits.fireKitMove(R, "rampart")
				J.fcall(eq_4, [(f1.get("shield") if f1 is Dictionary else J.g(f1, "shield")), 20.0])
				J.fcall(eq_4, [((R.get("shield") if R is Dictionary else J.g(R, "shield")) if J.t((R.get("shield") if R is Dictionary else J.g(R, "shield"))) else 0.0), 0.0, "not itself"])
				var P__13 = J.fcall(big, [])
				var low = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "striker"}])
				if low is Dictionary: low["hp"] = J.m_floor((J.n((low.get("maxHp") if low is Dictionary else J.g(low, "maxHp"))) * 0.2))
				else: J.sk(low, "hp", J.m_floor((J.n((low.get("maxHp") if low is Dictionary else J.g(low, "maxHp"))) * 0.2)))
				L_GameBossKits.fireKitMove(R, "harvest")
				J.fcall(eq_4, [(low.get("hp") if low is Dictionary else J.g(low, "hp")), 0.0, "harvested"])
				var c_11 = L_GamePhasesTown.siegeFoe("vanguard", 20.0, 5.0, true, false)
				var mil = J.fcall(foe_4, [{"atk": 100.0}])
				J.fcall(arena_4, [[c_11, mil], 5.0])
				var ev = J.fcall(mkMinion_4, [{"lvl": 30.0, "role": "vanguard", "stage": 2.0}])
				if ev is Dictionary: ev["mw"] = 50.0
				else: J.sk(ev, "mw", 50.0)
				L_GameBossKits.fireKitMove(c_11, "purge")
				var _t154 = L_GameGateRules.hasSt(ev, "hexed")
				J.fcall(ok_4, [(L_GameGateRules.hasSt(ev, "sundered") if (_t154 is Array or _t154 is Dictionary or (_t154 and _t154 == _t154)) else _t154)])
				J.fcall(ok_4, [(not J.t((ev.get("mw") if ev is Dictionary else J.g(ev, "mw")))), "Bone Shields crumble"])
				var a0 = (mil.get("atk") if mil is Dictionary else J.g(mil, "atk"))
				L_GameBossKits.fireKitMove(c_11, "rally")
				J.fcall(eq_4, [(mil.get("atk") if mil is Dictionary else J.g(mil, "atk")), J.m_round((J.n(a0) * J.n(L_GameBossKits.BK_RALLY)))])
				L_GameBossKits.fireKitMove(c_11, "rally")
				J.fcall(eq_4, [(mil.get("atk") if mil is Dictionary else J.g(mil, "atk")), J.m_round((J.n(a0) * J.n(L_GameBossKits.BK_RALLY))), "once each"])
			var _f155 = func():
				J.fcall(fresh_4, [30.0])
				var c_12 = L_UiCodex.codexSection("bosses")
				var _f156 = func(A_ = null):
					return J.fcall(ok_4, [J.mc_includes(c_12, (A_.get("name") if A_ is Dictionary else J.g(A_, "name"))), (A_.get("name") if A_ is Dictionary else J.g(A_, "name"))])
				J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.BOSS_ABIL]), _f156)
				var _f157 = func(T_ = null):
					return J.fcall(ok_4, [J.mc_includes(c_12, (T_.get("name") if T_ is Dictionary else J.g(T_, "name"))), (T_.get("name") if T_ is Dictionary else J.g(T_, "name"))])
				J.mc_forEach(J.mc_concat(J.call_static("Object", "values", [L_GameBossKits.TWISTS]), J.call_static("Object", "values", [L_GameBossKits.HAZARDS])), _f157)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _f158 = func(A__1 = null):
					return J.fcall(ok_4, [(not J.eq(L_UiView.trText((A__1.get("desc") if A__1 is Dictionary else J.g(A__1, "desc"))), (A__1.get("desc") if A__1 is Dictionary else J.g(A__1, "desc")))), ("Turkish: " + J.s(J.mc_slice((A__1.get("desc") if A__1 is Dictionary else J.g(A__1, "desc")), 0.0, 40.0)))])
				J.mc_forEach(J.mc_concat(J.call_static("Object", "values", [L_GameGateRules.BOSS_ABIL]), J.call_static("Object", "values", [L_GameBossKits.TWISTS]), J.call_static("Object", "values", [L_GameBossKits.HAZARDS])), _f158)
				var _f159 = func(T__1 = null):
					return J.fcall(ok_4, [(not J.eq(L_UiView.trText((T__1.get("name") if T__1 is Dictionary else J.g(T__1, "name"))), (T__1.get("name") if T__1 is Dictionary else J.g(T__1, "name")))), (T__1.get("name") if T__1 is Dictionary else J.g(T__1, "name"))])
				J.mc_forEach(J.mc_concat(J.call_static("Object", "values", [L_GameBossKits.TWISTS]), J.call_static("Object", "values", [L_GameBossKits.HAZARDS])), _f159)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
				J.fcall(ok_4, [J.mc_includes(L_GameBossKits.bossKitTxt("The Ember Knight"), "Hazard: Smoke")])
			return J.fcall(J.get_global("steps"), [["the rival's second move comes from the bodies they stole, and the warning names it; the Captain purges and rallies", _f153], ["the boss door, the Codex and Turkish carry every move, twist and hazard", _f155]])
		J.fcall(test_4, ["Boss kits: the rival's second move comes from the bodies they stole, and the warning names it; the Captain purges and rallies (and 1 more)", _f152])
	J.fcall(_f112, [])
	var _f160 = func():
		var _d161 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d161.get("test") if _d161 is Dictionary else J.g(_d161, "test"))
		var ok_5 = (_d161.get("ok") if _d161 is Dictionary else J.g(_d161, "ok"))
		var eq_5 = (_d161.get("eq") if _d161 is Dictionary else J.g(_d161, "eq"))
		var fix_5 = (_d161.get("fix") if _d161 is Dictionary else J.g(_d161, "fix"))
		var fresh_5 = (_d161.get("fresh") if _d161 is Dictionary else J.g(_d161, "fresh"))
		var setLvl_5 = (_d161.get("setLvl") if _d161 is Dictionary else J.g(_d161, "setLvl"))
		var foe_5 = (_d161.get("foe") if _d161 is Dictionary else J.g(_d161, "foe"))
		var arena_5 = (_d161.get("arena") if _d161 is Dictionary else J.g(_d161, "arena"))
		var mkMinion_5 = (_d161.get("mkMinion") if _d161 is Dictionary else J.g(_d161, "mkMinion"))
		var renderAll_5 = (_d161.get("renderAll") if _d161 is Dictionary else J.g(_d161, "renderAll"))
		var _f162 = func():
			var P__14 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P__14.get("stats") if P__14 is Dictionary else J.g(P__14, "stats")), "constitution", 3000.0)
			if P__14 is Dictionary: P__14["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__14, "hp", L_GamePlayer.pMax())
			return P__14
		var big_1 = _f162
		var _f163 = func(di_2 = null):
			J.fcall(setLvl_5, [40.0])
			J.fcall(arena_5, [[J.fcall(foe_5, [])], di_2])
			var e_7 = L_GameRuns.makeSecret(di_2, 30.0)
			if e_7 is Dictionary: e_7["maxHp"] = 10000000.0
			else: J.sk(e_7, "maxHp", 10000000.0)
			if e_7 is Dictionary: e_7["hp"] = 10000000.0
			else: J.sk(e_7, "hp", 10000000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [e_7])
			return e_7
		var master_3 = _f163
		var _f164 = func(f_3 = null):
			J.fcall(setLvl_5, [60.0])
			J.fcall(arena_5, [[J.fcall(foe_5, [])], 5.0])
			var e_8 = L_GameData.makeTowerEnemy(f_3, true)
			if e_8 is Dictionary: e_8["maxHp"] = 10000000.0
			else: J.sk(e_8, "maxHp", 10000000.0)
			if e_8 is Dictionary: e_8["hp"] = 10000000.0
			else: J.sk(e_8, "hp", 10000000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", f_3)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [e_8])
			return e_8
		var warden = _f164
		var _f165 = func():
			J.fcall(fresh_5, [40.0])
			var _f166 = func(B = null, di_3 = null):
				var e_9 = J.fcall(master_3, [di_3])
				var K_2 = J.gi(L_GameBossKits.BOSS_KIT, (B.get("name") if B is Dictionary else J.g(B, "name")))
				J.fcall(ok_5, [(J.gi(L_GameBossKits.HALVES, (K_2.get("half") if K_2 is Dictionary else J.g(K_2, "half"))) if (K_2 is Array or K_2 is Dictionary or (K_2 and K_2 == K_2)) else K_2), (B.get("name") if B is Dictionary else J.g(B, "name"))])
				J.fcall(eq_5, [J.call_static("JSON", "stringify", [(e_9.get("kit") if e_9 is Dictionary else J.g(e_9, "kit"))]), J.call_static("JSON", "stringify", [(K_2.get("moves") if K_2 is Dictionary else J.g(K_2, "moves"))])])
				J.fcall(ok_5, [(e_9.get("phase2") if e_9 is Dictionary else J.g(e_9, "phase2")), "enters in phase two"])
				J.fcall(ok_5, [(not J.t((e_9.get("half") if e_9 is Dictionary else J.g(e_9, "half"))))])
				if e_9 is Dictionary: e_9["hp"] = (J.n((e_9.get("maxHp") if e_9 is Dictionary else J.g(e_9, "maxHp"))) * 0.4)
				else: J.sk(e_9, "hp", (J.n((e_9.get("maxHp") if e_9 is Dictionary else J.g(e_9, "maxHp"))) * 0.4))
				L_GameBossKits.bossRoomTurn()
				J.fcall(eq_5, [(e_9.get("half") if e_9 is Dictionary else J.g(e_9, "half")), (K_2.get("half") if K_2 is Dictionary else J.g(K_2, "half")), "at half HP"])
			J.mc_forEach(L_GameData.SECRET, _f166)
			var i_8 = 0.0
			var _first167 = true
			while true:
				if not _first167:
					i_8 = J.n(i_8) + 1.0
					pass
				_first167 = false
				if not (J.lt(i_8, 9.0)):
					break
				var f_4 = (J.n(J.add(i_8, 1.0)) * 10.0)
				var k_9 = L_GameBossKits.wardenKit(f_4)
				J.fcall(eq_5, [(k_9[0] if k_9 is Array and k_9.size() > 0 else J.gi(k_9, 0.0)), J.gi(L_GameBossKits.WARDEN_SIG, i_8)])
				J.fcall(eq_5, [(k_9[1] if k_9 is Array and k_9.size() > 1 else J.gi(k_9, 1.0)), J.gi(L_GameGateRules.GATE_ABIL, J.mod(i_8, 6.0))])
				pass
			J.fcall(eq_5, [J.length_(L_GameBossKits.wardenKit(100.0)), 10.0])
			J.fcall(ok_5, [J.mc_includes(L_GameBossKits.wardenKit(100.0), "otherhalf")])
			var a_7 = L_GameBossKits.wardenKit(130.0)
			var _f168 = func(m_15 = null):
				return J.mc_includes(L_GameBossKits.WARDEN_SIG, m_15)
			J.fcall(eq_5, [J.length_(J.mc_filter(a_7, _f168)), 2.0, "abyssal: two signatures"])
			var w_3 = J.fcall(warden, [20.0])
			J.fcall(eq_5, [(w_3.get("abil") if w_3 is Dictionary else J.g(w_3, "abil")), "moth"])
			L_GameBossKits.BOSS_KITS_ON = false
			var o_8 = J.fcall(warden, [20.0])
			J.fcall(ok_5, [(not J.t((o_8.get("kit") if o_8 is Dictionary else J.g(o_8, "kit"))))])
			L_GameBossKits.BOSS_KITS_ON = true
		J.fcall(test_5, ["Masters and wardens: each secret master has its own kit and a rule that wakes at half HP; wardens carry their signature beside a gate move; Abaddon carries all; abyssal wardens two", _f165])
		var _f169 = func():
			J.fcall(fresh_5, [40.0])
			var e_10 = J.fcall(master_3, [0.0])
			var P__15 = J.fcall(big_1, [])
			var m_16 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "vanguard"}])
			L_GameGateRules.fireAbility(e_10, "brood")
			var _f170 = func(x_12 = null):
				return (x_12.get("mite") if x_12 is Dictionary else J.g(x_12, "mite"))
			var mi = J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f170)
			J.fcall(eq_5, [(float(mi.size()) if mi is Array else J.length_(mi)), 2.0])
			L_GameGateRules.addDot(e_10, "poison", 100.0, 3.0)
			J.fcall(ok_5, [(not (J.t((e_10.get("dots") if e_10 is Dictionary else J.g(e_10, "dots"))) and J.t(J.g((e_10.get("dots") if e_10 is Dictionary else J.g(e_10, "dots")), "poison")))), "immune to poison"])
			if e_10 is Dictionary: e_10["half"] = "swarm"
			else: J.sk(e_10, "half", "swarm")
			var a0_1 = (e_10.get("atk") if e_10 is Dictionary else J.g(e_10, "atk"))
			J.sk((mi[0] if mi is Array and mi.size() > 0 else J.gi(mi, 0.0)), "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(ok_5, [(J.g((m_16.get("dots") if m_16 is Dictionary else J.g(m_16, "dots")), "poison") if J.t((m_16.get("dots") if m_16 is Dictionary else J.g(m_16, "dots"))) else (m_16.get("dots") if m_16 is Dictionary else J.g(m_16, "dots"))), "the mite bursts"])
			J.fcall(eq_5, [(e_10.get("atk") if e_10 is Dictionary else J.g(e_10, "atk")), J.m_round((J.n(a0_1) * 1.05)), "the swarm remembers"])
			if e_10 is Dictionary: e_10["hp"] = J.div(J.n((e_10.get("maxHp") if e_10 is Dictionary else J.g(e_10, "maxHp"))), 2.0)
			else: J.sk(e_10, "hp", J.div(J.n((e_10.get("maxHp") if e_10 is Dictionary else J.g(e_10, "maxHp"))), 2.0))
			var h_12 = (e_10.get("hp") if e_10 is Dictionary else J.g(e_10, "hp"))
			L_GameGateRules.fireAbility(e_10, "feed")
			J.fcall(ok_5, [J.gt((e_10.get("hp") if e_10 is Dictionary else J.g(e_10, "hp")), h_12)])
			J.fcall(ok_5, [(not J.mc_includes(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), (mi[1] if mi is Array and mi.size() > 1 else J.gi(mi, 1.0)))), "eaten"])
			e_10 = J.fcall(master_3, [1.0])
			J.fcall(big_1, [])
			var v_8 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "vanguard"}])
			if v_8 is Dictionary: v_8["hp"] = (v_8.get("maxHp") if v_8 is Dictionary else J.g(v_8, "maxHp"))
			else: J.sk(v_8, "hp", (v_8.get("maxHp") if v_8 is Dictionary else J.g(v_8, "maxHp")))
			var i_9 = 0.0
			var _first171 = true
			while true:
				if not _first171:
					i_9 = J.n(i_9) + 1.0
					pass
				_first171 = false
				if not (J.lt(i_9, 4.0)):
					break
				L_GameBossKits.bossRoomTurn()
				pass
			J.fcall(eq_5, [(e_10.get("tide") if e_10 is Dictionary else J.g(e_10, "tide")), 4.0])
			if e_10 is Dictionary: e_10["stun"] = 1.0
			else: J.sk(e_10, "stun", 1.0)
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_5, [(e_10.get("tide") if e_10 is Dictionary else J.g(e_10, "tide")), 0.0, "a freeze resets it"])
			J.del(e_10, "stun")
			var i_10 = 0.0
			var _first172 = true
			while true:
				if not _first172:
					i_10 = J.n(i_10) + 1.0
					pass
				_first172 = false
				if not (J.lt(i_10, 5.0)):
					break
				L_GameBossKits.bossRoomTurn()
				pass
			J.fcall(eq_5, [(e_10.get("tide") if e_10 is Dictionary else J.g(e_10, "tide")), 0.0, "flooded"])
			J.fcall(ok_5, [J.lt((v_8.get("hp") if v_8 is Dictionary else J.g(v_8, "hp")), (v_8.get("maxHp") if v_8 is Dictionary else J.g(v_8, "maxHp")))])
			J.fcall(ok_5, [J.mc_test(_RE35, L_GameBossKits.bossRotChip(e_10))])
			e_10 = J.fcall(master_3, [2.0])
			J.fcall(eq_5, [L_GameData.foeRes(e_10, "fire"), 1.0])
			var mv_2 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "vanguard"}])
			if mv_2 is Dictionary: mv_2["maxHp"] = 1000000.0
			else: J.sk(mv_2, "maxHp", 1000000.0)
			if mv_2 is Dictionary: mv_2["hp"] = 1000000.0
			else: J.sk(mv_2, "hp", 1000000.0)
			L_GameGateRules.fireAbility(e_10, "molten")
			L_GameRuns.HITTER = mv_2
			L_GameRuns.hurtFoe(e_10, 1000.0)
			L_GameRuns.HITTER = null
			J.fcall(ok_5, [J.lt((mv_2.get("hp") if mv_2 is Dictionary else J.g(mv_2, "hp")), 1000000.0), "molten scales burn back"])
			var back = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "mender"}])
			var hb_2 = (back.get("hp") if back is Dictionary else J.g(back, "hp"))
			L_GameGateRules.fireAbility(e_10, "tail")
			J.fcall(ok_5, [J.lt((back.get("hp") if back is Dictionary else J.g(back, "hp")), hb_2)])
		J.fcall(test_5, ["Masters: the Matriarch broods mites that burst into poison and feeds on them; the Abbot's tide floods unless frozen; the Wyrm is fire-immune and molten", _f169])
		var _f173 = func():
			J.fcall(fresh_5, [40.0])
			var e_11 = J.fcall(master_3, [3.0])
			var P__16 = J.fcall(big_1, [])
			L_GameGateRules.fireAbility(e_11, "verse")
			J.fcall(ok_5, [J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 0.0)])
			J.fcall(eq_5, [(e_11.get("verses") if e_11 is Dictionary else J.g(e_11, "verses")), 1.0])
			var h_13 = (P__16.get("hp") if P__16 is Dictionary else J.g(P__16, "hp"))
			L_GameGateRules.fireAbility(e_11, "crescendo")
			J.fcall(ok_5, [J.lt((P__16.get("hp") if P__16 is Dictionary else J.g(P__16, "hp")), h_13)])
			L_GameGateRules.fireAbility(e_11, "echoes")
			var _f174 = func(x_13 = null):
				return J.eq((x_13.get("base") if x_13 is Dictionary else J.g(x_13, "base")), "Hollow Chorister")
			J.fcall(eq_5, [J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f174)), 2.0])
			e_11 = J.fcall(master_3, [4.0])
			if e_11 is Dictionary: e_11["hp"] = J.div(J.n((e_11.get("maxHp") if e_11 is Dictionary else J.g(e_11, "maxHp"))), 2.0)
			else: J.sk(e_11, "hp", J.div(J.n((e_11.get("maxHp") if e_11 is Dictionary else J.g(e_11, "maxHp"))), 2.0))
			var x_14 = (e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp"))
			L_GameBossKits.bossRoomTurn()
			J.fcall(ok_5, [J.gt((e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp")), x_14), "regrows"])
			L_GameGateRules.addDot(e_11, "poison", 10.0, 3.0)
			x_14 = (e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp"))
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_5, [(e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp")), x_14, "not while it rots"])
			L_GameGateRules.fireAbility(e_11, "heartwood")
			var y = (e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp"))
			L_GameRuns.hurtFoe(e_11, 1000.0)
			J.fcall(ok_5, [((J.n(y) - J.n((e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp")))) <= (J.m_round(((1000.0 * (1.0 - J.n(L_GameData.foeRes(e_11, "phys")))) * 0.5)) + 1.0)), "heartwood halves"])
			var m1 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "striker"}])
			var m2_1 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "striker"}])
			L_GameGateRules.fireAbility(e_11, "spread")
			var _t175 = L_GameBossKits.lockedNow(m1)
			J.fcall(ok_5, [(_t175 if (_t175 is Array or _t175 is Dictionary or (_t175 and _t175 == _t175)) else J.gt((m1.get("root") if m1 is Dictionary else J.g(m1, "root")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")))])
			J.fcall(ok_5, [J.gt((m2_1.get("root") if m2_1 is Dictionary else J.g(m2_1, "root")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))])
			e_11 = J.fcall(master_3, [5.0])
			J.fcall(big_1, [])
			var t_6 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "striker", "traits": ["vicious"]}])
			if t_6 is Dictionary: t_6["atk"] = 1000000.0
			else: J.sk(t_6, "atk", 1000000.0)
			J.fcall(ok_5, [L_GameSkillsMarket.hasTrait(t_6, "vicious")])
			L_GameGateRules.fireAbility(e_11, "unwrite")
			J.fcall(ok_5, [(not J.t(L_GameSkillsMarket.hasTrait(t_6, "vicious"))), "forgotten"])
			L_GameGateRules.clearAll(t_6)
			J.fcall(ok_5, [L_GameSkillsMarket.hasTrait(t_6, "vicious"), "back after the fight"])
			var p0 = (P__16.get("hp") if P__16 is Dictionary else J.g(P__16, "hp"))
			L_GameGateRules.fireAbility(e_11, "nothing")
			J.fcall(ok_5, [J.lt((P__16.get("hp") if P__16 is Dictionary else J.g(P__16, "hp")), p0)])
		J.fcall(test_5, ["Masters: the Choir binds and swells; the Rootking regrows unless it rots, and hardens; the Nameless Sovereign unwrites traits", _f173])
		var _f176 = func():
			J.fcall(fresh_5, [60.0])
			var w_4 = J.fcall(warden, [10.0])
			var P__17 = J.fcall(big_1, [])
			J.fcall(fix_5, [0.5])
			var h0 = (P__17.get("hp") if P__17 is Dictionary else J.g(P__17, "hp"))
			L_GameGateRules.fireAbility(w_4, "heads")
			J.fcall(ok_5, [(w_4.get("sigU") if w_4 is Dictionary else J.g(w_4, "sigU")), "its signature is seen"])
			w_4 = J.fcall(warden, [20.0])
			var b_29 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "mender"}])
			J.fcall(eq_5, [L_GameGateRules.rowOf(b_29), "b"])
			L_GameGateRules.fireAbility(w_4, "moth")
			J.fcall(eq_5, [L_GameGateRules.rowOf(b_29), "f", "pulled forward"])
			L_GameGateRules.clearAll(b_29)
			J.fcall(eq_5, [L_GameGateRules.rowOf(b_29), "b", "back after the fight"])
			w_4 = J.fcall(warden, [30.0])
			J.fcall(big_1, [])
			L_GameGateRules.fireAbility(w_4, "confess")
			J.fcall(ok_5, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "conf")])
			var d_2 = L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 100.0)
			var _t177 = J.ge(d_2, (J.m_round((100.0 * J.n(L_GameBossKits.BK_CONFESS))) - 50.0))
			J.fcall(ok_5, [(_t177 if (_t177 is Array or _t177 is Dictionary or (_t177 and _t177 == _t177)) else J.gt(d_2, 0.0))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
			L_GameRuns.act("ward")
			J.fcall(ok_5, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "conf"))), "Bone Ward ends it"])
			w_4 = J.fcall(warden, [40.0])
			L_GameGateRules.fireAbility(w_4, "cloud")
			J.fcall(ok_5, [J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cloud"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))])
			w_4 = J.fcall(warden, [50.0])
			var v_9 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "vanguard"}])
			L_GameGateRules.fireAbility(w_4, "dirge")
			L_GameGateRules.addDot(v_9, "bleed", 10.0, 2.0)
			var hv_1 = (v_9.get("hp") if v_9 is Dictionary else J.g(v_9, "hp"))
			L_GameGateRules.tickDots()
			J.fcall(eq_5, [(J.n(hv_1) - J.n((v_9.get("hp") if v_9 is Dictionary else J.g(v_9, "hp")))), 20.0, "wounds bleed twice as fast"])
			w_4 = J.fcall(warden, [60.0])
			J.fcall(big_1, [])
			var c_13 = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "striker"}])
			if c_13 is Dictionary: c_13["atk"] = 1000000.0
			else: J.sk(c_13, "atk", 1000000.0)
			if c_13 is Dictionary: c_13["maxHp"] = 1000000.0
			else: J.sk(c_13, "maxHp", 1000000.0)
			if c_13 is Dictionary: c_13["hp"] = 1000000.0
			else: J.sk(c_13, "hp", 1000000.0)
			L_GameGateRules.fireAbility(w_4, "chain")
			J.fcall(eq_5, [(w_4.get("chainT") if w_4 is Dictionary else J.g(w_4, "chainT")), L_GameRuns.fxKey(c_13)])
			L_GameRuns.hurtFoe(w_4, 10000.0)
			J.fcall(ok_5, [J.lt((c_13.get("hp") if c_13 is Dictionary else J.g(c_13, "hp")), 1000000.0), "shared"])
			w_4 = J.fcall(warden, [70.0])
			J.fcall(big_1, [])
			var lo = J.fcall(mkMinion_5, [{"lvl": 30.0, "role": "striker"}])
			if lo is Dictionary: lo["hp"] = J.m_floor((J.n((lo.get("maxHp") if lo is Dictionary else J.g(lo, "maxHp"))) * 0.3))
			else: J.sk(lo, "hp", J.m_floor((J.n((lo.get("maxHp") if lo is Dictionary else J.g(lo, "maxHp"))) * 0.3)))
			if w_4 is Dictionary: w_4["abil"] = "block"
			else: J.sk(w_4, "abil", "block")
			if w_4 is Dictionary: w_4["kitIx"] = 0.0
			else: J.sk(w_4, "kitIx", 0.0)
			if w_4 is Dictionary: w_4["abilT"] = 1.0
			else: J.sk(w_4, "abilT", 1.0)
			L_GameGateRules.bossTurn(w_4)
			J.fcall(ok_5, [(w_4.get("charging") if w_4 is Dictionary else J.g(w_4, "charging"))])
			J.fcall(eq_5, [(w_4.get("blockT") if w_4 is Dictionary else J.g(w_4, "blockT")), L_GameRuns.fxKey(lo)])
			L_GameGateRules.bossTurn(w_4)
			J.fcall(eq_5, [(lo.get("hp") if lo is Dictionary else J.g(lo, "hp")), 0.0, "executed under 40%"])
			w_4 = J.fcall(warden, [80.0])
			L_GameGateRules.fireAbility(w_4, "bargain")
			if w_4 is Dictionary: w_4["hp"] = J.div(J.n((w_4.get("maxHp") if w_4 is Dictionary else J.g(w_4, "maxHp"))), 2.0)
			else: J.sk(w_4, "hp", J.div(J.n((w_4.get("maxHp") if w_4 is Dictionary else J.g(w_4, "maxHp"))), 2.0))
			var x_15 = (w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp"))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 5.0)
			L_GameBossKits.bossRoomTurn()
			J.fcall(ok_5, [J.gt((w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp")), x_15), "mends"])
			x_15 = (w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp"))
			if w_4 is Dictionary: w_4["frostT"] = 5.0
			else: J.sk(w_4, "frostT", 5.0)
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_5, [(w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp")), x_15, "not after frost"])
			w_4 = J.fcall(warden, [90.0])
			J.fcall(big_1, [])
			L_GameGateRules.fireAbility(w_4, "halo")
			var ph_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
			L_GameRuns.SKILLHIT = 1.0
			L_GameRuns.hurtFoe(w_4, 10000.0)
			L_GameRuns.SKILLHIT = null
			J.fcall(ok_5, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ph_1), "the Halo burns you"])
			w_4 = J.fcall(warden, [100.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 3.0)
			if w_4 is Dictionary: w_4["hp"] = J.div(J.n((w_4.get("maxHp") if w_4 is Dictionary else J.g(w_4, "maxHp"))), 2.0)
			else: J.sk(w_4, "hp", J.div(J.n((w_4.get("maxHp") if w_4 is Dictionary else J.g(w_4, "maxHp"))), 2.0))
			x_15 = (w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp"))
			L_GameGateRules.fireAbility(w_4, "otherhalf")
			J.fcall(eq_5, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 0.0])
			J.fcall(ok_5, [J.gt((w_4.get("hp") if w_4 is Dictionary else J.g(w_4, "hp")), x_15)])
		J.fcall(test_5, ["Wardens: Three Heads, Moth Light, Confession until you ward, Swarm Cloud, Dirge, Chain, the Block, Infernal Bargain, Halo and the Other Half", _f176])
		var _f178 = func():
			J.fcall(fresh_5, [30.0])
			J.fcall(arena_5, [[J.fcall(foe_5, [])], 2.0])
			var b_30 = L_GameRuns.makeEnemy(2.0, 20.0, true)
			if b_30 is Dictionary: b_30["maxHp"] = 1000.0
			else: J.sk(b_30, "maxHp", 1000.0)
			if b_30 is Dictionary: b_30["hp"] = 1000.0
			else: J.sk(b_30, "hp", 1000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [b_30])
			var m_17 = J.fcall(mkMinion_5, [{"lvl": 20.0, "role": "vanguard"}])
			if b_30 is Dictionary: b_30["hp"] = 400.0
			else: J.sk(b_30, "hp", 400.0)
			L_GamePhasesTown.checkPhase()
			J.fcall(eq_5, [(b_30.get("twist") if b_30 is Dictionary else J.g(b_30, "twist")), "burn"])
			J.fcall(eq_5, [(b_30.get("p2d") if b_30 is Dictionary else J.g(b_30, "p2d")), 0.0])
			var t0_2 = L_GamePlayer.T_("ub_2")
			if b_30 is Dictionary: b_30["hp"] = 0.0
			else: J.sk(b_30, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_5, [L_GamePlayer.T_("ub_2"), J.add(t0_2, 1.0)])
			J.fcall(fresh_5, [30.0])
			J.fcall(arena_5, [[J.fcall(foe_5, [])], 2.0])
			var c_14 = L_GameRuns.makeEnemy(2.0, 20.0, true)
			if c_14 is Dictionary: c_14["maxHp"] = 1000.0
			else: J.sk(c_14, "maxHp", 1000.0)
			if c_14 is Dictionary: c_14["hp"] = 1000.0
			else: J.sk(c_14, "hp", 1000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [c_14])
			var m2_2 = J.fcall(mkMinion_5, [{"lvl": 20.0, "role": "vanguard"}])
			if c_14 is Dictionary: c_14["hp"] = 400.0
			else: J.sk(c_14, "hp", 400.0)
			L_GamePhasesTown.checkPhase()
			if m2_2 is Dictionary: m2_2["hp"] = 0.0
			else: J.sk(m2_2, "hp", 0.0)
			if c_14 is Dictionary: c_14["hp"] = 0.0
			else: J.sk(c_14, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_5, [L_GamePlayer.T_("ub_2"), 0.0, "a minion fell"])
			J.fcall(fresh_5, [60.0])
			var w_5 = J.fcall(warden, [30.0])
			if w_5 is Dictionary: w_5["sigU"] = 1.0
			else: J.sk(w_5, "sigU", 1.0)
			if w_5 is Dictionary: w_5["hp"] = 0.0
			else: J.sk(w_5, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_5, [L_GamePlayer.T_("tf_2"), 1.0])
			var w2 = J.fcall(warden, [40.0])
			if w2 is Dictionary: w2["hp"] = 0.0
			else: J.sk(w2, "hp", 0.0)
			L_GameRuns.checkDeaths()
			var _t179 = L_GamePlayer.T_("tf_3")
			J.fcall(eq_5, [(_t179 if (_t179 is Array or _t179 is Dictionary or (_t179 and _t179 == _t179)) else 0.0), 0.0, "its signature unseen"])
			var _f180 = func(t_7 = null):
				return J.eq((t_7.get("id") if t_7 is Dictionary else J.g(t_7, "id")), "b_ten")
			var _f181 = func(t_8 = null):
				return J.eq((t_8.get("id") if t_8 is Dictionary else J.g(t_8, "id")), "b_ub5")
			var _t182 = J.mc_some(L_GamePlayer.TITLES, _f180)
			J.fcall(ok_5, [(J.mc_some(L_GamePlayer.TITLES, _f181) if (_t182 is Array or _t182 is Dictionary or (_t182 and _t182 == _t182)) else _t182)])
		J.fcall(test_5, ["Boss titles: a gate boss beaten through its twist without a minion falling, and Ten Faces for every warden whose signature you saw", _f178])
		var _f183 = func():
			J.fcall(fresh_5, [40.0])
			var e_12 = J.fcall(master_3, [2.0])
			L_GameGateRules.fireAbility(e_12, "molten")
			J.fcall(ok_5, [J.mc_test(_RE36, L_GameBossKits.bossRotChip(e_12))])
			if e_12 is Dictionary: e_12["half"] = "wyrm"
			else: J.sk(e_12, "half", "wyrm")
			J.fcall(ok_5, [J.mc_includes(L_GameBossKits.bossRotChip(e_12), J.g((L_GameBossKits.HALVES.get("wyrm") if L_GameBossKits.HALVES is Dictionary else J.g(L_GameBossKits.HALVES, "wyrm")), "name"))])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.g((L_GameData.SECRET[2] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 2 else J.gi(L_GameData.SECRET, 2.0)), "name"), 1.0)
			var c_15 = L_UiCodex.codexSection("bosses")
			J.fcall(ok_5, [J.mc_includes(c_15, "Breath Line")])
			var _f184 = func(H_4 = null):
				return J.fcall(ok_5, [J.mc_includes(c_15, (H_4.get("name") if H_4 is Dictionary else J.g(H_4, "name")))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameBossKits.HALVES]), _f184)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f185 = func(H_5 = null):
				J.fcall(ok_5, [(not J.eq(L_UiView.trText((H_5.get("name") if H_5 is Dictionary else J.g(H_5, "name"))), (H_5.get("name") if H_5 is Dictionary else J.g(H_5, "name")))), (H_5.get("name") if H_5 is Dictionary else J.g(H_5, "name"))])
				J.fcall(ok_5, [(not J.eq(L_UiView.trText((H_5.get("desc") if H_5 is Dictionary else J.g(H_5, "desc"))), (H_5.get("desc") if H_5 is Dictionary else J.g(H_5, "desc")))), (H_5.get("desc") if H_5 is Dictionary else J.g(H_5, "desc"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameBossKits.HALVES]), _f185)
			var _f186 = func(m_18 = null):
				return J.fcall(ok_5, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameGateRules.BOSS_ABIL, m_18), "desc")), J.g(J.gi(L_GameGateRules.BOSS_ABIL, m_18), "desc"))), m_18])
			J.mc_forEach(J.mc_concat(L_GameBossKits.WARDEN_SIG, ["otherhalf", "brood", "plague", "feed", "drown", "litany", "breath", "molten", "tail", "verse", "crescendo", "echoes", "spread", "heartwood", "unwrite", "nothing"]), _f186)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_5, ["Masters and wardens: the card shows their state; the Codex lists their kits; Turkish covers them", _f183])
	J.fcall(_f160, [])
	var _f187 = func():
		var _d188 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d188.get("test") if _d188 is Dictionary else J.g(_d188, "test"))
		var ok_6 = (_d188.get("ok") if _d188 is Dictionary else J.g(_d188, "ok"))
		var eq_6 = (_d188.get("eq") if _d188 is Dictionary else J.g(_d188, "eq"))
		var near_5 = (_d188.get("near") if _d188 is Dictionary else J.g(_d188, "near"))
		var fix_6 = (_d188.get("fix") if _d188 is Dictionary else J.g(_d188, "fix"))
		var fresh_6 = (_d188.get("fresh") if _d188 is Dictionary else J.g(_d188, "fresh"))
		var mkMinion_6 = (_d188.get("mkMinion") if _d188 is Dictionary else J.g(_d188, "mkMinion"))
		var bossFight_4 = (_d188.get("bossFight") if _d188 is Dictionary else J.g(_d188, "bossFight"))
		var foe_6 = (_d188.get("foe") if _d188 is Dictionary else J.g(_d188, "foe"))
		var arena_6 = (_d188.get("arena") if _d188 is Dictionary else J.g(_d188, "arena"))
		var _f189 = func(lv = null):
			J.fcall(fresh_6, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "forge": 1.0})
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
		var town = _f189
		var _f190 = func(t_9 = null):
			var g_3 = L_GamePhasesTown.sg()
			if J.gt(t_9, 1.0):
				if g_3 is Dictionary: g_3["tier"] = t_9
				else: J.sk(g_3, "tier", t_9)
				pass
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
		var night = _f190
		var _f191 = func():
			var _f192 = func():
				J.fcall(town, [40.0])
				J.fcall(mkMinion_6, [{"lvl": 40.0}])
				J.fcall(night, [3.0])
				L_GamePhasesTown.beginSiege()
				var r_2 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(ok_6, [((J.length_((r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2"))) >= 1.0) if J.t((r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2"))) else (r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2")))])
				var _f193 = func(e_13 = null):
					return J.eq((e_13.get("rk") if e_13 is Dictionary else J.g(e_13, "rk")), 1.0)
				var _f194 = func(e_14 = null):
					return J.eq((e_14.get("rk") if e_14 is Dictionary else J.g(e_14, "rk")), 2.0)
				var _t195 = J.mc_every((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f193)
				J.fcall(ok_6, [(J.mc_every((r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2")), _f194) if (_t195 is Array or _t195 is Dictionary or (_t195 and _t195 == _t195)) else _t195)])
				J.fcall(ok_6, [J.mc_every((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), J.fv(L_GameFights.RANK_FRONT))])
				var n2 = J.length_((r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2")))
				var w_6 = (r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room"))
				var _f196 = func(e_15 = null):
					if e_15 is Dictionary: e_15["hp"] = 0.0
					else: J.sk(e_15, "hp", 0.0)
				J.mc_forEach((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f196)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				J.fcall(eq_6, [(r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room")), w_6, "the wave is not over"])
				J.fcall(eq_6, [J.length_(L_GameRuns.liveFoes()), n2, "the second rank is here"])
				J.fcall(ok_6, [(not J.t((r_2.get("rank2") if r_2 is Dictionary else J.g(r_2, "rank2"))))])
				var _f197 = func(e_16 = null):
					if e_16 is Dictionary: e_16["hp"] = 0.0
					else: J.sk(e_16, "hp", 0.0)
				J.mc_forEach((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), _f197)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				J.fcall(ok_6, [(J.gt((r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room")), w_6) if J.t(J.gt((r_2.get("room") if r_2 is Dictionary else J.g(r_2, "room")), w_6)) else (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))), "now it is"])
				J.fcall(town, [40.0])
				J.fcall(mkMinion_6, [{"lvl": 40.0}])
				J.fcall(night, [3.0])
				L_GamePhasesTown.beginSiege()
				var r2 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				if r2 is Dictionary: r2["turn"] = 1.0
				else: J.sk(r2, "turn", 1.0)
				L_GameFights.rankTurn(r2)
				J.fcall(ok_6, [(r2.get("rank2") if r2 is Dictionary else J.g(r2, "rank2")), "not yet on turn 1"])
				if r2 is Dictionary: r2["turn"] = 2.0
				else: J.sk(r2, "turn", 2.0)
				L_GameFights.rankTurn(r2)
				J.fcall(ok_6, [(not J.t((r2.get("rank2") if r2 is Dictionary else J.g(r2, "rank2")))), "turn 2 brings it"])
				J.fcall(town, [40.0])
				J.fcall(mkMinion_6, [{"lvl": 40.0}])
				J.fcall(night, [2.0])
				L_GamePhasesTown.beginSiege()
				J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rank2"))), "tier 2 is one rank"])
				L_GameFights.RANKS_ON = false
				var _xs198 = J.exc_save()
				J.fcall(town, [40.0])
				pass
				if J.exc == null:
					J.fcall(mkMinion_6, [{"lvl": 40.0}])
					pass
					if J.exc == null:
						J.fcall(night, [3.0])
						pass
						if J.exc == null:
							L_GamePhasesTown.beginSiege()
							pass
							if J.exc == null:
								J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rank2")))])
								pass
				L_GameFights.RANKS_ON = true
				J.exc_restore(_xs198)
			var _f199 = func():
				var b_31 = J.fcall(bossFight_4, [1.0, 30.0])
				if b_31 is Dictionary: b_31["maxHp"] = 10000.0
				else: J.sk(b_31, "maxHp", 10000.0)
				if b_31 is Dictionary: b_31["hp"] = 10000.0
				else: J.sk(b_31, "hp", 10000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 2.0)
				J.fcall(ok_6, [L_GameFights.pgOn(b_31)])
				var L__1 = J.m_floor((J.n((b_31.get("maxHp") if b_31 is Dictionary else J.g(b_31, "maxHp"))) * J.n(L_GamePhasesTown.phaseAt())))
				L_GameRuns.hurtFoe(b_31, 99999.0, "phys")
				J.fcall(eq_6, [(b_31.get("hp") if b_31 is Dictionary else J.g(b_31, "hp")), L__1, "held at the line"])
				J.fcall(ok_6, [(b_31.get("pgate") if b_31 is Dictionary else J.g(b_31, "pgate"))])
				L_GameRuns.hurtFoe(b_31, 5000.0, "phys")
				J.fcall(eq_6, [(b_31.get("hp") if b_31 is Dictionary else J.g(b_31, "hp")), L__1, "nothing more this action"])
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_6, [(b_31.get("phase2") if b_31 is Dictionary else J.g(b_31, "phase2")), "its twist shows"])
				L_GameFights.pgLift(b_31)
				L_GameRuns.hurtFoe(b_31, 1000.0, "phys")
				J.fcall(eq_6, [(b_31.get("hp") if b_31 is Dictionary else J.g(b_31, "hp")), (J.n(L__1) - 1000.0), "it acted: damage flows"])
				J.fcall(ok_6, [J.ge(L_GamePlayer.T_("pgate"), 1.0)])
				var c_16 = J.fcall(bossFight_4, [1.0, 30.0])
				if c_16 is Dictionary: c_16["maxHp"] = 10000.0
				else: J.sk(c_16, "maxHp", 10000.0)
				if c_16 is Dictionary: c_16["hp"] = 10000.0
				else: J.sk(c_16, "hp", 10000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 1.0)
				J.fcall(ok_6, [(not J.t(L_GameFights.pgOn(c_16)))])
				L_GameRuns.hurtFoe(c_16, 99999.0, "phys")
				J.fcall(ok_6, [J.le((c_16.get("hp") if c_16 is Dictionary else J.g(c_16, "hp")), 0.0), "Hard: no gate"])
				L_GameFights.PGATE_ON = false
				var _xs200 = J.exc_save()
				var d_3 = J.fcall(bossFight_4, [1.0, 30.0])
				pass
				if J.exc == null:
					if d_3 is Dictionary: d_3["maxHp"] = 10000.0
					else: J.sk(d_3, "maxHp", 10000.0)
					if d_3 is Dictionary: d_3["hp"] = 10000.0
					else: J.sk(d_3, "hp", 10000.0)
					pass
					if J.exc == null:
						J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 2.0)
						pass
						if J.exc == null:
							L_GameRuns.hurtFoe(d_3, 99999.0, "phys")
							pass
							if J.exc == null:
								J.fcall(ok_6, [J.le((d_3.get("hp") if d_3 is Dictionary else J.g(d_3, "hp")), 0.0)])
								pass
				L_GameFights.PGATE_ON = true
				J.exc_restore(_xs200)
			return J.fcall(J.get_global("steps"), [["a siege wave from tier 3 comes in two ranks; the second arrives on turn 2 whatever became of the first", _f192], ["the phase gate holds a Brutal boss at its line until it acts; the twist shows; overkill is lost; not on Normal or Hard", _f199]])
		J.fcall(test_6, ["Top fights: a siege wave from tier 3 comes in two ranks; the second arrives on turn 2 whatever became of the first (and 1 more)", _f191])
		var _f201 = func():
			var _f202 = func():
				J.fcall(town, [40.0])
				J.fcall(mkMinion_6, [{"lvl": 40.0}])
				var _o203 = L_GamePhasesTown.sg()
				var _t204 = 1.0
				if _o203 is Dictionary: _o203["pd"] = _t204
				else: J.sk(_o203, "pd", _t204)
				J.fcall(night, [5.0])
				L_GamePhasesTown.beginSiege()
				var r_3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(ok_6, [(r_3.get("purge") if r_3 is Dictionary else J.g(r_3, "purge"))])
				J.fcall(eq_6, [(r_3.get("rooms") if r_3 is Dictionary else J.g(r_3, "rooms")), L_GameFights.PURGE_WAVES])
				while J.lt((r_3.get("room") if r_3 is Dictionary else J.g(r_3, "room")), (J.n((r_3.get("rooms") if r_3 is Dictionary else J.g(r_3, "rooms"))) - 1.0)):
					var i_11 = 0.0
					var _first205 = true
					while true:
						if not _first205:
							i_11 = J.n(i_11) + 1.0
							pass
						_first205 = false
						if not (((J.lt(i_11, 3.0) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq((r_3.get("room") if r_3 is Dictionary else J.g(r_3, "room")), (r_3.get("room") if r_3 is Dictionary else J.g(r_3, "room"))))):
							break
						var w_7 = (r_3.get("room") if r_3 is Dictionary else J.g(r_3, "room"))
						var more = (not not (J.t((r_3.get("rank2") if r_3 is Dictionary else J.g(r_3, "rank2"))) and J.t(J.length_((r_3.get("rank2") if r_3 is Dictionary else J.g(r_3, "rank2"))))))
						var _f206 = func(e_17 = null):
							if e_17 is Dictionary: e_17["hp"] = 0.0
							else: J.sk(e_17, "hp", 0.0)
						J.mc_forEach((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), _f206)
						L_GameRuns.checkDeaths()
						L_GameRuns.roomWon()
						if (not (more is Array or more is Dictionary or (more and more == more)) or (not J.eq((r_3.get("room") if r_3 is Dictionary else J.g(r_3, "room")), w_7))):
							break
							pass
						pass
					pass
				var _f207 = func(e_18 = null):
					return (e_18.get("boss") if e_18 is Dictionary else J.g(e_18, "boss"))
				var G_ = J.mc_find(J.mc_concat((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), ((r_3.get("rank2") if r_3 is Dictionary else J.g(r_3, "rank2")) if J.t((r_3.get("rank2") if r_3 is Dictionary else J.g(r_3, "rank2"))) else [])), _f207)
				J.fcall(eq_6, [(G_.get("base") if G_ is Dictionary else J.g(G_, "base")), "The Grand Inquisitor"])
				J.fcall(ok_6, [(G_.get("gi") if G_ is Dictionary else J.g(G_, "gi"))])
				J.fcall(eq_6, [(G_.get("pgAt") if G_ is Dictionary else J.g(G_, "pgAt")), (L_GameFights.GI_GATES[0] if L_GameFights.GI_GATES is Array and L_GameFights.GI_GATES.size() > 0 else J.gi(L_GameFights.GI_GATES, 0.0))])
				if G_ is Dictionary: G_["maxHp"] = 100000.0
				else: J.sk(G_, "maxHp", 100000.0)
				if G_ is Dictionary: G_["hp"] = 100000.0
				else: J.sk(G_, "hp", 100000.0)
				L_GameRuns.hurtFoe(G_, 10000000.0, "phys")
				J.fcall(eq_6, [(G_.get("hp") if G_ is Dictionary else J.g(G_, "hp")), J.m_floor((J.n((G_.get("maxHp") if G_ is Dictionary else J.g(G_, "maxHp"))) * J.n((L_GameFights.GI_GATES[0] if L_GameFights.GI_GATES is Array and L_GameFights.GI_GATES.size() > 0 else J.gi(L_GameFights.GI_GATES, 0.0)))))])
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_6, [(G_.get("phase2") if G_ is Dictionary else J.g(G_, "phase2"))])
				L_GameFights.pgLift(G_)
				var _f208 = func(e_19 = null):
					return (J.gt((e_19.get("hp") if e_19 is Dictionary else J.g(e_19, "hp")), 0.0) if J.t((not J.eq(e_19, G_))) else (not J.eq(e_19, G_)))
				var o_9 = J.mc_find((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), _f208)
				if (o_9 is Array or o_9 is Dictionary or (o_9 and o_9 == o_9)):
					if o_9 is Dictionary: o_9["hp"] = J.m_round(J.div(J.n((o_9.get("maxHp") if o_9 is Dictionary else J.g(o_9, "maxHp"))), 2.0))
					else: J.sk(o_9, "hp", J.m_round(J.div(J.n((o_9.get("maxHp") if o_9 is Dictionary else J.g(o_9, "maxHp"))), 2.0)))
					pass
				var oh = ((o_9.get("hp") if o_9 is Dictionary else J.g(o_9, "hp")) if (o_9 is Array or o_9 is Dictionary or (o_9 and o_9 == o_9)) else 0.0)
				L_GameRuns.hurtFoe(G_, 10000000.0, "phys")
				J.fcall(eq_6, [(G_.get("hp") if G_ is Dictionary else J.g(G_, "hp")), J.m_floor((J.n((G_.get("maxHp") if G_ is Dictionary else J.g(G_, "maxHp"))) * J.n((L_GameFights.GI_GATES[1] if L_GameFights.GI_GATES is Array and L_GameFights.GI_GATES.size() > 1 else J.gi(L_GameFights.GI_GATES, 1.0))))), "the second gate"])
				J.fcall(ok_6, [(G_.get("lr") if G_ is Dictionary else J.g(G_, "lr"))])
				if (o_9 is Array or o_9 is Dictionary or (o_9 and o_9 == o_9)):
					J.fcall(ok_6, [J.gt((o_9.get("hp") if o_9 is Dictionary else J.g(o_9, "hp")), oh), "the Last Rite mends the rank"])
					pass
				L_GameFights.pgLift(G_)
				L_GameRuns.hurtFoe(G_, 10000000.0, "phys")
				J.fcall(ok_6, [(J.le((G_.get("hp") if G_ is Dictionary else J.g(G_, "hp")), 0.0) if J.t(J.le((G_.get("hp") if G_ is Dictionary else J.g(G_, "hp")), 0.0)) else (G_.get("martyrU") if G_ is Dictionary else J.g(G_, "martyrU"))), "then it can fall"])
			var _f209 = func():
				J.fcall(town, [40.0])
				J.fcall(mkMinion_6, [{"lvl": 40.0}])
				J.fcall(night, [3.0])
				L_GamePhasesTown.beginSiege()
				var r_4 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var f_5 = J.gi((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), 0.0)
				var rb = J.call_static("Object", "assign", [J.fcall(foe_6, [{"hp": 100.0}]), {"base": "Relic Bearer", "name": "Relic Bearer", "rk": (f_5.get("rk") if f_5 is Dictionary else J.g(f_5, "rk"))}])
				J.mc_push((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), rb)
				if f_5 is Dictionary: f_5["hp"] = 50.0
				else: J.sk(f_5, "hp", 50.0)
				L_GameRuns.hurtFoe(f_5, 1000.0, "phys")
				J.fcall(eq_6, [(f_5.get("hp") if f_5 is Dictionary else J.g(f_5, "hp")), 1.0, "held at 1 HP"])
				J.fcall(ok_6, [(f_5.get("bnU") if f_5 is Dictionary else J.g(f_5, "bnU"))])
				L_GameRuns.hurtFoe(f_5, 1000.0, "phys")
				J.fcall(ok_6, [J.le((f_5.get("hp") if f_5 is Dictionary else J.g(f_5, "hp")), 0.0), "once each"])
				var _f210 = func(e_20 = null):
					var _t211 = (J.gt((e_20.get("hp") if e_20 is Dictionary else J.g(e_20, "hp")), 0.0) if J.t(((not J.eq(e_20, rb)) if J.t((not J.eq(e_20, f_5))) else (not J.eq(e_20, f_5)))) else ((not J.eq(e_20, rb)) if J.t((not J.eq(e_20, f_5))) else (not J.eq(e_20, f_5))))
					return ((not J.t((e_20.get("boss") if e_20 is Dictionary else J.g(e_20, "boss")))) if (_t211 is Array or _t211 is Dictionary or (_t211 and _t211 == _t211)) else _t211)
				var _t212 = J.mc_find((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), _f210)
				var g_4 = (_t212 if (_t212 is Array or _t212 is Dictionary or (_t212 and _t212 == _t212)) else J.call_static("Object", "assign", [J.fcall(foe_6, [{"hp": 100.0}]), {"rk": (f_5.get("rk") if f_5 is Dictionary else J.g(f_5, "rk"))}]))
				if not J.mc_includes((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), g_4):
					J.mc_push((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), g_4)
					pass
				if rb is Dictionary: rb["hp"] = 0.0
				else: J.sk(rb, "hp", 0.0)
				if g_4 is Dictionary: g_4["hp"] = 50.0
				else: J.sk(g_4, "hp", 50.0)
				L_GameRuns.hurtFoe(g_4, 1000.0, "phys")
				J.fcall(ok_6, [J.le((g_4.get("hp") if g_4 is Dictionary else J.g(g_4, "hp")), 0.0), "the banner falls with its bearer"])
			return J.fcall(J.get_global("steps"), [["the Purge is three waves of two ranks; the Grand Inquisitor holds at 66% and 33%, the second his Last Rite on the current rank", _f202], ["a Relic Bearer's banner keeps its rank from the first lethal blow while it stands", _f209]])
		J.fcall(test_6, ["Top fights: the Purge is three waves of two ranks; the Grand Inquisitor holds at 66% and 33%, the second his Last Rite on the current rank (and 1 more)", _f201])
		var _f213 = func():
			var _f214 = func():
				J.fcall(fresh_6, [20.0])
				var P__18 = [{"lvl": 10.0, "hp": 1.0}]
				var B_1 = [{"lvl": 5.0, "hp": 1.0}]
				var B2 = [{"lvl": 30.0, "hp": 1.0}]
				J.fcall(ok_6, [L_GameFights.crInit({"t": "vault"}, P__18, B2)])
				J.fcall(ok_6, [L_GameFights.crInit({"t": "stair"}, P__18, B2)])
				J.fcall(ok_6, [L_GameFights.crInit({"t": "hall"}, P__18, B_1), "they outrank the band"])
				J.fcall(ok_6, [(not J.t(L_GameFights.crInit({"t": "hall"}, P__18, B2))), "the band outranks them"])
				L_GameFights.RANKS_ON = false
				var _xs215 = J.exc_save()
				J.fcall(ok_6, [(not J.t(L_GameFights.crInit({"t": "hall"}, P__18, B_1)))])
				pass
				if J.exc == null:
					J.fcall(ok_6, [L_GameFights.crInit({"t": "vault"}, P__18, B2)])
					pass
				L_GameFights.RANKS_ON = true
				J.exc_restore(_xs215)
			var _f216 = func():
				J.fcall(fresh_6, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}])
				else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}]))
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
				var m_19 = J.fcall(mkMinion_6, [{"lvl": 30.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}])
				var a_8 = L_GamePit.pitSim(L_GamePit.pitMine([(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))]), L_GamePit.pitChamp(0.0), "guard", 77.0)
				var b_32 = L_GamePit.pitSim(L_GamePit.pitMine([(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))]), L_GamePit.pitChamp(0.0), ["guard"], 77.0)
				J.fcall(eq_6, [J.call_static("JSON", "stringify", [(a_8.get("log") if a_8 is Dictionary else J.g(a_8, "log"))]), J.call_static("JSON", "stringify", [(b_32.get("log") if b_32 is Dictionary else J.g(b_32, "log"))]), "one order or one a turn"])
				var c_17 = L_GamePit.pitSim(L_GamePit.pitMine([(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))]), L_GamePit.pitChamp(0.0), ["guard", "fury", "focus"], 77.0)
				var d_4 = L_GamePit.pitSim(L_GamePit.pitMine([(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))]), L_GamePit.pitChamp(0.0), ["guard", "fury", "focus"], 77.0, 2.0)
				var _f217 = func(x_16 = null):
					return J.le((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0)), 2.0)
				J.fcall(eq_6, [J.call_static("JSON", "stringify", [J.mc_filter((c_17.get("log") if c_17 is Dictionary else J.g(c_17, "log")), _f217)]), J.call_static("JSON", "stringify", [(d_4.get("log") if d_4 is Dictionary else J.g(d_4, "log"))]), "step by step is the same bout"])
				J.fcall(ok_6, [((not J.t((d_4.get("done") if d_4 is Dictionary else J.g(d_4, "done")))) if J.t((not J.t((d_4.get("done") if d_4 is Dictionary else J.g(d_4, "done"))))) else J.le((c_17.get("turns") if c_17 is Dictionary else J.g(c_17, "turns")), 2.0))])
				if not J.t(L_GamePit.pitOpen()):
					return null
					pass
				J.fcall(ok_6, [L_GameFights.pitStepStart([(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))], 0.0)])
				J.fcall(ok_6, [L_GameFights.pitStepSt()])
				var out = null
				var i_12 = 0.0
				var _first218 = true
				while true:
					if not _first218:
						i_12 = J.n(i_12) + 1.0
						pass
					_first218 = false
					if not ((J.lt(i_12, L_GamePit.PIT_TURNS) and J.t(L_GameFights.pitStepSt()))):
						break
					out = L_GameFights.pitStep("guard")
					pass
				J.fcall(ok_6, [(not J.t(L_GameFights.pitStepSt())), "settled"])
				J.fcall(ok_6, [(((out.get("won") if out is Dictionary else J.g(out, "won")) != null) if (out is Array or out is Dictionary or (out and out == out)) else out)])
				J.fcall(eq_6, [J.g(L_GamePit.pitSt(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "the day's bout is spent"])
				var o_10 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [L_GameData.S, {"pit": J.call_static("Object", "assign", [(L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), {"step": {"u": [(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))], "o": ["guard", "junk"], "b": 0.0}}])}])])]))
				J.fcall(ok_6, [(not J.t(J.g((o_10.get("pit") if o_10 is Dictionary else J.g(o_10, "pit")), "step"))), "a broken step is dropped"])
				J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "step")
			return J.fcall(J.get_global("steps"), [["in the crypt the posts strike first in a vault, on the stairs and where they outrank the band", _f214], ["a Pit bout turn by turn gives the bout at once for the same orders, and settles when it ends", _f216]])
		J.fcall(test_6, ["Top fights: in the crypt the posts strike first in a vault, on the stairs and where they outrank the band (and 1 more)", _f213])
		var _f219 = func():
			var b_33 = J.fcall(bossFight_4, [1.0, 30.0])
			var r_5 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			if r_5 is Dictionary: r_5["heat"] = 2.0
			else: J.sk(r_5, "heat", 2.0)
			L_GameFights.courtSetup(r_5, true)
			J.fcall(ok_6, [(r_5.get("addT") if r_5 is Dictionary else J.g(r_5, "addT"))])
			J.fcall(ok_6, [J.mc_test(_RE37, L_GameFights.fgRankTag(r_5))])
			var n_4 = J.length_(L_GameRuns.liveFoes())
			if r_5 is Dictionary: r_5["turn"] = 2.0
			else: J.sk(r_5, "turn", 2.0)
			L_GameFights.rankTurn(r_5)
			J.fcall(eq_6, [J.length_(L_GameRuns.liveFoes()), J.add(n_4, 1.0)])
			J.fcall(ok_6, [(not J.t((r_5.get("addT") if r_5 is Dictionary else J.g(r_5, "addT"))))])
			if r_5 is Dictionary: r_5["heat"] = 1.0
			else: J.sk(r_5, "heat", 1.0)
			L_GameFights.courtSetup(r_5, true)
			J.fcall(ok_6, [(not J.t((r_5.get("addT") if r_5 is Dictionary else J.g(r_5, "addT")))), "not on Hard"])
			J.fcall(ok_6, [J.mc_test(_RE38, L_GameFights.fgCxHTML())])
		J.fcall(test_6, ["Top fights: at Brutal a gate boss's court joins on turn 2; the battle header says what is coming", _f219])
	J.fcall(_f187, [])

static var _RE0 = J.re("hits Mn", "")
static var _RE1 = J.re("\\(crit\\)", "")
static var _RE2 = J.re("bleeding", "")
static var _RE3 = J.re("Vampiric &rarr; Leeching", "")
static var _RE4 = J.re("class=\"aff\"[^>]*>Enraged", "")
static var _RE5 = J.re("Warded", "")
static var _RE6 = J.re("Two hundred years", "")
static var _RE7 = J.re("second phase", "")
static var _RE8 = J.re("focused strike", "")
static var _RE9 = J.re("Sundering Blow is lost", "")
static var _RE10 = J.re("frozen", "")
static var _RE11 = J.re("Second phase", "")
static var _RE12 = J.re("Charging: Sundering Blow", "")
static var _RE13 = J.re("class=\"charge\"", "")
static var _RE14 = J.re(" charging", "")
static var _RE15 = J.re("class=\"ans-m\"", "")
static var _RE16 = J.re("class=\"unit foe[^\"]* charging", "")
static var _RE17 = J.re("<b>Charging: Royal Decree<\\/b><span class=\"charge-h\">Ward or freeze it<\\/span>", "")
static var _RE18 = J.re("class=\"btn answer\" data-a=\"act\" data-k=\"ward\"", "")
static var _RE19 = J.re("data-k=\"ward\"[^>]*>[^<]*<span class=\"ans-m\"", "")
static var _RE20 = J.re("btn answer\" data-a=\"act\" data-k=\"ward\"", "")
static var _RE21 = J.re("Charging: Sundering Blow<\\/b><span class=\"charge-h\">Taunt it onto a vanguard, or freeze it<", "")
static var _RE22 = J.re("class=\"btn small answer\" data-a=\"cmd\" data-k=\"vanguard\"", "")
static var _RE23 = J.re("answer\" data-a=\"cmd\" data-k=\"vanguard\"", "")
static var _RE24 = J.re("Charging: Royal Decree\\. Ward or freeze it\\.", "")
static var _RE25 = J.re("Güç topluyor: Sundering Blow", "")
static var _RE26 = J.re("Kışkırt ile bir öncüye çevir", "")
static var _RE27 = J.re("thorns bite back", "")
static var _RE28 = J.re("Kit \\?", "")
static var _RE29 = J.re("Braced|Open this turn", "")
static var _RE30 = J.re("Shields", "")
static var _RE31 = J.re("Echo: ", "")
static var _RE32 = J.re("data-a=\"sweep\" data-k=\"0\"", "")
static var _RE33 = J.re("Swept", "")
static var _RE34 = J.re("is named", "")
static var _RE35 = J.re("Tide", "")
static var _RE36 = J.re("Molten", "")
static var _RE37 = J.re("court arrives next turn", "")
static var _RE38 = J.re("Two ranks", "")
