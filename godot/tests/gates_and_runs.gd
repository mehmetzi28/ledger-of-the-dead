# Translated from src/groups/gates-and-runs.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_GatesAndRuns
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
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var _mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var _renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var _bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var _cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])]])
				J.fcall(fix, [0.0])
				L_GameRuns.roomWon()
				J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "event after room 1"])
				J.fcall(ok, [J.gi(L_GameGateRules.EVENTS, J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "id"))])
				L_GameRuns.descend()
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), null, "gone when you move on"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), null, "not after the boss"])
				J.fcall(fresh, [])
				J.fcall(setLvl, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				J.fcall(fix, [0.0])
				L_GameRuns.roomWon()
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), null, "not in the Tower"])
				J.fcall(fresh, [])
				J.fcall(seed_, [31.0])
				var n = 0.0
				var i = 0.0
				var _first5 = true
				while true:
					if not _first5:
						i = J.n(i) + 1.0
						pass
					_first5 = false
					if not (J.lt(i, 1000.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
					else: J.sk(L_GameData.S, "mode", "town")
					if L_GameData.S is Dictionary: L_GameData.S["run"] = null
					else: J.sk(L_GameData.S, "run", null)
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
					else: J.sk(L_GameData.S, "watches", 3.0)
					L_GameRuns.startRun(0.0)
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
					L_GameRuns.roomWon()
					if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event")):
						n = J.n(n) + 1.0
						pass
					pass
				J.fcall(near, [J.div(J.n(n), 1000.0), L_GameGateRules.EVENT_CHANCE, 0.04])
			var _f6 = func():
				var r = J.fcall(eventScene, ["shrine"])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				var m = L_GameData.dmgMul()
				J.fcall(ok, [L_GameGateRules.resolveEvent("bleed")])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) - J.m_round((J.n(L_GamePlayer.pMax()) * 0.2)))])
				J.fcall(ok, [(r.get("bless") if r is Dictionary else J.g(r, "bless"))])
				J.fcall(near, [L_GameData.dmgMul(), (J.n(m) * 1.15), 1.0e-9])
				J.fcall(ok, [J.g((r.get("event") if r is Dictionary else J.g(r, "event")), "done")])
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("bleed"))), "only once"])
				L_GameRuns.descend()
				J.fcall(near, [L_GameData.dmgMul(), (J.n(m) * 1.15), 1.0e-9, "lasts all gate"])
				L_GameRuns.flee()
				J.fcall(eq, [L_GameData.foeArmor(), 0.0])
				J.fcall(eventScene, ["shrine"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("bleed"))), "no blood to spare"])
				J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "bless")))])
			var _f7 = func():
				J.fcall(eventScene, ["pedlar"])
				var ev = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event")
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("buy"))), "too poor"])
				J.sk_acc(L_GameData.S, "gold", 100.0)
				J.fcall(ok, [L_GameGateRules.resolveEvent("buy")])
				J.fcall(eq, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 1.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (100.0 - J.n((ev.get("price") if ev is Dictionary else J.g(ev, "price"))))])
				J.fcall(eq, [(ev.get("price") if ev is Dictionary else J.g(ev, "price")), J.m_ceil(J.div(J.n(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])), 2.0))])
				J.fcall(eventScene, ["pedlar"])
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", L_GameSkillsMarket.BELT_MAX)
				J.sk_acc(L_GameData.S, "gold", 100.0)
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("buy"))), "belt full"])
				J.fcall(ok, [L_GameGateRules.resolveEvent("pass")])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 100.0])
			return J.fcall(J.get_global("steps"), [["rolled after some gate rooms, never after the last room or in the Tower", _f4], ["the blood shrine trades 20% max HP for 15% more damage this gate", _f6], ["the pedlar sells a potion at half price", _f7]])
		J.fcall(test, ["Events: rolled after some gate rooms, never after the last room or in the Tower; the blood shrine trades 20% max HP for 15% more damage this gate (and 1 more)", _f3])
		var _f8 = func():
			var _f9 = func():
				J.fcall(eventScene, ["coffer"])
				J.fcall(fix, [0.0])
				var g = J.g(L_GameData.S, "gold")
				J.fcall(ok, [L_GameGateRules.resolveEvent("open")])
				J.fcall(ok, [J.gt(J.g(L_GameData.S, "gold"), g)])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spoils")), 1.0])
				J.fcall(ok, [J.mc_test(_RE0, J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "done"))])
				J.fcall(eventScene, ["coffer"])
				J.fcall(fix, [0.99])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.fcall(ok, [L_GameGateRules.resolveEvent("open")])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), (J.n(L_GamePlayer.pMax()) - J.m_round((J.n(L_GamePlayer.pMax()) * 0.25)))])
				J.fcall(eventScene, ["coffer"])
				J.fcall(fix, [0.99])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 3.0)
				L_GameGateRules.resolveEvent("open")
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 1.0, "the trap leaves you at 1 HP at worst"])
			var _f10 = func():
				J.fcall(eventScene, ["straggler", 3.0])
				var n_1 = J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"))
				J.fcall(fix, [0.5])
				J.fcall(ok, [L_GameGateRules.resolveEvent("raise")])
				var c = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), n_1)
				J.fcall(ok, [((c.get("free") if c is Dictionary else J.g(c, "free")) if (c is Array or c is Dictionary or (c and c == c)) else c)])
				J.fcall(eq, [L_GameRuns.raiseCost(c), 0.0])
				J.fcall(eq, [L_GameRuns.raiseChance(c), J.add(L_GameRuns.raiseChance(J.call_static("Object", "assign", [{}, c, {"free": false}])), L_GameGateRules.STRAGGLER_BONUS)])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				J.fcall(fix, [0.0])
				L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")))
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0, "raised with no mana"])
				J.fcall(eventScene, ["straggler", 3.0])
				var xp = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
				var lv = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
				J.fcall(ok, [L_GameGateRules.resolveEvent("finish")])
				J.fcall(ok, [(J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), xp) if J.t(J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), xp)) else J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), lv))])
				J.fcall(ok, [J.mc_test(_RE1, J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "done"))])
			var _f11 = func():
				var r_1 = J.fcall(eventScene, ["coffer"])
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("dance")))])
				J.fcall(ok, [(not J.t(J.g((r_1.get("event") if r_1 is Dictionary else J.g(r_1, "event")), "done")))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("open")))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
				else: J.sk(L_GameData.S, "mode", "raise")
				if r_1 is Dictionary: r_1["event"] = null
				else: J.sk(r_1, "event", null)
				J.fcall(ok, [(not J.t(L_GameGateRules.resolveEvent("pass")))])
			return J.fcall(J.get_global("steps"), [["a coffer holds gold and gear, or a trap that never kills", _f9], ["a straggler can be raised for free or finished for XP", _f10], ["only on the raise screen, and unknown choices do nothing", _f11]])
		J.fcall(test, ["Events: a coffer holds gold and gear, or a trap that never kills; a straggler can be raised for free or finished for XP (and 1 more)", _f8])
	J.fcall(_f1, [])
	var _f12 = func():
		var _d13 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d13.get("test") if _d13 is Dictionary else J.g(_d13, "test"))
		var ok_1 = (_d13.get("ok") if _d13 is Dictionary else J.g(_d13, "ok"))
		var eq_1 = (_d13.get("eq") if _d13 is Dictionary else J.g(_d13, "eq"))
		var near_1 = (_d13.get("near") if _d13 is Dictionary else J.g(_d13, "near"))
		var _finite_1 = (_d13.get("finite") if _d13 is Dictionary else J.g(_d13, "finite"))
		var _fmt_1 = (_d13.get("fmt") if _d13 is Dictionary else J.g(_d13, "fmt"))
		var _BAD_TEXT_1 = (_d13.get("BAD_TEXT") if _d13 is Dictionary else J.g(_d13, "BAD_TEXT"))
		var _cleanHTML_1 = (_d13.get("cleanHTML") if _d13 is Dictionary else J.g(_d13, "cleanHTML"))
		var _mulberry32_1 = (_d13.get("mulberry32") if _d13 is Dictionary else J.g(_d13, "mulberry32"))
		var seed__1 = (_d13.get("seed") if _d13 is Dictionary else J.g(_d13, "seed"))
		var fix_1 = (_d13.get("fix") if _d13 is Dictionary else J.g(_d13, "fix"))
		var _seq_1 = (_d13.get("seq") if _d13 is Dictionary else J.g(_d13, "seq"))
		var _H_1 = (_d13.get("H") if _d13 is Dictionary else J.g(_d13, "H"))
		var fresh_1 = (_d13.get("fresh") if _d13 is Dictionary else J.g(_d13, "fresh"))
		var setLvl_1 = (_d13.get("setLvl") if _d13 is Dictionary else J.g(_d13, "setLvl"))
		var foe_1 = (_d13.get("foe") if _d13 is Dictionary else J.g(_d13, "foe"))
		var _arena_1 = (_d13.get("arena") if _d13 is Dictionary else J.g(_d13, "arena"))
		var _mkMinion_1 = (_d13.get("mkMinion") if _d13 is Dictionary else J.g(_d13, "mkMinion"))
		var _corpse_1 = (_d13.get("corpse") if _d13 is Dictionary else J.g(_d13, "corpse"))
		var _raiseScene_1 = (_d13.get("raiseScene") if _d13 is Dictionary else J.g(_d13, "raiseScene"))
		var _wear_1 = (_d13.get("wear") if _d13 is Dictionary else J.g(_d13, "wear"))
		var _give_1 = (_d13.get("give") if _d13 is Dictionary else J.g(_d13, "give"))
		var _canon_1 = (_d13.get("canon") if _d13 is Dictionary else J.g(_d13, "canon"))
		var _firstDiff_1 = (_d13.get("firstDiff") if _d13 is Dictionary else J.g(_d13, "firstDiff"))
		var _renderAll_1 = (_d13.get("renderAll") if _d13 is Dictionary else J.g(_d13, "renderAll"))
		var _TABS_1 = (_d13.get("TABS") if _d13 is Dictionary else J.g(_d13, "TABS"))
		var _richState_1 = (_d13.get("richState") if _d13 is Dictionary else J.g(_d13, "richState"))
		var _invariants_1 = (_d13.get("invariants") if _d13 is Dictionary else J.g(_d13, "invariants"))
		var _NODE_1 = (_d13.get("NODE") if _d13 is Dictionary else J.g(_d13, "NODE"))
		var _bossFight_1 = (_d13.get("bossFight") if _d13 is Dictionary else J.g(_d13, "bossFight"))
		var _earn_1 = (_d13.get("earn") if _d13 is Dictionary else J.g(_d13, "earn"))
		var _eventScene_1 = (_d13.get("eventScene") if _d13 is Dictionary else J.g(_d13, "eventScene"))
		var cursedRun_1 = (_d13.get("cursedRun") if _d13 is Dictionary else J.g(_d13, "cursedRun"))
		var _wonRoom_1 = (_d13.get("wonRoom") if _d13 is Dictionary else J.g(_d13, "wonRoom"))
		var _master_1 = (_d13.get("master") if _d13 is Dictionary else J.g(_d13, "master"))
		var _board_1 = (_d13.get("board") if _d13 is Dictionary else J.g(_d13, "board"))
		var _cdx_1 = (_d13.get("cdx") if _d13 is Dictionary else J.g(_d13, "cdx"))
		var _f14 = func():
			var _f15 = func():
				J.fcall(eq_1, [J.g(L_GameGateRules.dayMod(), "gi"), (-1.0)])
				J.fcall(eq_1, [L_GameGateRules.gateMod(0.0), null])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				J.fcall(eq_1, [J.g(L_GameGateRules.dayMod(), "gi"), (-1.0), "already decided for today"])
				L_GamePlayer.endDay()
				var m_1 = L_GameGateRules.dayMod()
				J.fcall(eq_1, [(m_1.get("gi") if m_1 is Dictionary else J.g(m_1, "gi")), 0.0])
				J.fcall(ok_1, [J.gi(L_GameGateRules.MODS, (m_1.get("id") if m_1 is Dictionary else J.g(m_1, "id")))])
				J.fcall(eq_1, [L_GameGateRules.gateMod(0.0), (m_1.get("id") if m_1 is Dictionary else J.g(m_1, "id"))])
				var again = L_GameGateRules.dayMod()
				J.fcall(ok_1, [J.eq(again, m_1), "same all day"])
				J.fcall(setLvl_1, [30.0])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "5": 1.0})
				J.fcall(seed__1, [3.0])
				var seen = J.new_obj("Set", [])
				var d = 0.0
				var _first16 = true
				while true:
					if not _first16:
						d = J.n(d) + 1.0
						pass
					_first16 = false
					if not (J.lt(d, 60.0)):
						break
					var _o17 = L_GameData.S
					var _t18 = J.n((_o17.get("day") if _o17 is Dictionary else J.g(_o17, "day")))
					if _o17 is Dictionary: _o17["day"] = _t18 + 1.0
					else: J.sk(_o17, "day", _t18 + 1.0)
					J.mc_add(seen, J.g(L_GameGateRules.dayMod(), "gi"))
					pass
				var _f19 = func(g_1 = null):
					return J.mc_includes([0.0, 1.0, 5.0], g_1)
				J.fcall(ok_1, [J.mc_every(J.concat_all([J.to_array(seen)]), _f19)])
				J.fcall(eq_1, [(seen.get("size") if seen is Dictionary else J.g(seen, "size")), 3.0])
			var _f20 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "3": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "3": 1.0}})
				J.fcall(setLvl_1, [5.0])
				var d_1 = 0.0
				var _first21 = true
				while true:
					if not _first21:
						d_1 = J.n(d_1) + 1.0
						pass
					_first21 = false
					if not (J.lt(d_1, 40.0)):
						break
					var _o22 = L_GameData.S
					var _t23 = J.n((_o22.get("day") if _o22 is Dictionary else J.g(_o22, "day")))
					if _o22 is Dictionary: _o22["day"] = _t23 + 1.0
					else: J.sk(_o22, "day", _t23 + 1.0)
					J.fcall(ok_1, [(not J.eq(J.g(L_GameGateRules.dayMod(), "gi"), 3.0))])
					pass
			var _f24 = func():
				J.fcall(cursedRun_1, ["horde"])
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				L_GameRuns.spawnRoom()
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 4.0])
				J.fcall(fresh_1, [])
				J.fcall(seed__1, [4.0])
				L_GameRuns.startRun(0.0)
				var _f25 = func(e = null):
					return [(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), (e.get("atk") if e is Dictionary else J.g(e, "atk"))]
				var base = J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f25)
				J.fcall(fresh_1, [])
				J.fcall(seed__1, [4.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": 1.0, "gi": 0.0, "id": "bulwark"}
				else: J.sk(L_GameData.S, "mod", {"day": 1.0, "gi": 0.0, "id": "bulwark"})
				L_GameRuns.startRun(0.0)
				var _f26 = func(e_1 = null, i_1 = null):
					J.fcall(near_1, [(e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp")), ((J.n(J.gi(J.gi(base, i_1), 0.0)) * 1.3) * J.n(L_GameGateRules.CURSE_FOE)), 2.0])
					J.fcall(near_1, [(e_1.get("atk") if e_1 is Dictionary else J.g(e_1, "atk")), (J.n(J.gi(J.gi(base, i_1), 1.0)) * J.n(L_GameGateRules.CURSE_FOE)), 1.0])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f26)
				J.fcall(fresh_1, [])
				J.fcall(seed__1, [4.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": 1.0, "gi": 0.0, "id": "fury"}
				else: J.sk(L_GameData.S, "mod", {"day": 1.0, "gi": 0.0, "id": "fury"})
				L_GameRuns.startRun(0.0)
				var _f27 = func(e_2 = null, i_2 = null):
					J.fcall(near_1, [(e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp")), (J.n(J.gi(J.gi(base, i_2), 0.0)) * J.n(L_GameGateRules.CURSE_FOE)), 1.0])
					J.fcall(ok_1, [J.ge((e_2.get("atk") if e_2 is Dictionary else J.g(e_2, "atk")), (J.m_round(((J.n(J.gi(J.gi(base, i_2), 1.0)) * 1.25) * J.n(L_GameGateRules.CURSE_FOE))) - 1.0))])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f27)
			var _f28 = func():
				J.fcall(cursedRun_1, ["drought"])
				var t = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [t])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (t.get("id") if t is Dictionary else J.g(t, "id")))
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), 3.0])
			return J.fcall(J.get_global("steps"), [["none until you clear a gate; then one cleared gate is cursed all day", _f15], ["never on a gate you are too low for", _f20], ["Horde adds a foe to every room, Bulwark adds 30% HP, Fury 25% attack", _f24], ["Drought stops mana coming back at the end of a turn", _f28]])
		J.fcall(test_1, ["Curses: none until you clear a gate; then one cleared gate is cursed all day; never on a gate you are too low for (and 2 more)", _f14])
		var _f29 = func():
			var _f30 = func():
				J.fcall(cursedRun_1, ["volatile"])
				var a = J.fcall(foe_1, [{"hp": 1.0, "atk": 40.0}])
				var b = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [a, b])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (a.get("id") if a is Dictionary else J.g(a, "id")))
				J.fcall(fix_1, [0.5])
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__1 is Dictionary: P__1["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__1, "hp", L_GamePlayer.pMax())
				L_GameRuns.act("strike")
				J.fcall(ok_1, [(a.get("dead") if a is Dictionary else J.g(a, "dead"))])
				var B = J.m_round(J.m_min_v([(40.0 * J.n(L_GameGateRules.VOLATILE_K)), (J.n(L_GamePlayer.pMax()) * J.n(L_GameGateRules.VOLATILE_CAP))]))
				J.fcall(eq_1, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), ((J.n(L_GamePlayer.pMax()) - J.n(B)) - 1.0), "the burst (capped by your max HP), and 1 from the other foe"])
				var c_1 = J.fcall(foe_1, [{"hp": 1.0, "atk": 40.0}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), c_1)
				L_GameRuns.setTarget((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")))
				if P__1 is Dictionary: P__1["shield"] = 2.0
				else: J.sk(P__1, "shield", 2.0)
				if P__1 is Dictionary: P__1["hp"] = 50.0
				else: J.sk(P__1, "hp", 50.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), ((50.0 - (J.n(B) - 2.0)) - 1.0)])
				J.fcall(eq_1, [(P__1.get("shield") if P__1 is Dictionary else J.g(P__1, "shield")), 0.0])
				var d_2 = J.fcall(foe_1, [{"hp": 1.0, "atk": 400.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [d_2])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (d_2.get("id") if d_2 is Dictionary else J.g(d_2, "id")))
				if P__1 is Dictionary: P__1["hp"] = 3.0
				else: J.sk(P__1, "hp", 3.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), 1.0, "a burst alone never kills"])
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			var _f31 = func():
				var r_2 = J.fcall(cursedRun_1, ["fury"])
				var e_3 = J.fcall(foe_1, [{"lvl": 4.0}])
				var x = L_GameRuns.killXp(e_3)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", null)
				J.fcall(eq_1, [x, J.m_round((J.n(L_GameRuns.killXp(e_3)) * J.n(L_GameGateRules.MOD_XP)))])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", "fury")
				J.fcall(fix_1, [0.5])
				L_GameSkillsMarket.killLoot(J.fcall(foe_1, [{"elite": true}]), r_2)
				J.fcall(eq_1, [J.gi((r_2.get("troph") if r_2 is Dictionary else J.g(r_2, "troph")), "Tunnel Rat"), 4.0, "elite trophies doubled"])
				J.fcall(seed__1, [6.0])
				var n_2 = 0.0
				var i_3 = 0.0
				var _first32 = true
				while true:
					if not _first32:
						i_3 = J.n(i_3) + 1.0
						pass
					_first32 = false
					if not (J.lt(i_3, 4000.0)):
						break
					n_2 = J.add(n_2, J.length_(L_GameData.rollDrops(J.fcall(foe_1, [{"base": "Tunnel Rat", "role": "striker"}]))))
					pass
				J.fcall(near_1, [J.div(J.n(n_2), 4000.0), (0.28 * J.n(L_GameGateRules.MOD_DROP)), 0.03])
			var _f33 = func():
				J.fcall(setLvl_1, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": 1.0, "gi": 5.0, "id": "horde"}
				else: J.sk(L_GameData.S, "mod", {"day": 1.0, "gi": 5.0, "id": "horde"})
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.fcall(eq_1, [L_GameGateRules.runMod(), null])
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
			return J.fcall(J.get_global("steps"), [["Volatile dead burst on death, soaked by ward, never below 1 HP", _f30], ["cursed runs pay double gold and trophies, more XP and more gear", _f31], ["the Tower is never cursed", _f33]])
		J.fcall(test_1, ["Curses: Volatile dead burst on death, soaked by ward, never below 1 HP; cursed runs pay double gold and trophies, more XP and more gear; the Tower is never cursed", _f29])
	J.fcall(_f12, [])
	var _f34 = func():
		var _d35 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d35.get("test") if _d35 is Dictionary else J.g(_d35, "test"))
		var ok_2 = (_d35.get("ok") if _d35 is Dictionary else J.g(_d35, "ok"))
		var eq_2 = (_d35.get("eq") if _d35 is Dictionary else J.g(_d35, "eq"))
		var near_2 = (_d35.get("near") if _d35 is Dictionary else J.g(_d35, "near"))
		var _finite_2 = (_d35.get("finite") if _d35 is Dictionary else J.g(_d35, "finite"))
		var _fmt_2 = (_d35.get("fmt") if _d35 is Dictionary else J.g(_d35, "fmt"))
		var _BAD_TEXT_2 = (_d35.get("BAD_TEXT") if _d35 is Dictionary else J.g(_d35, "BAD_TEXT"))
		var _cleanHTML_2 = (_d35.get("cleanHTML") if _d35 is Dictionary else J.g(_d35, "cleanHTML"))
		var _mulberry32_2 = (_d35.get("mulberry32") if _d35 is Dictionary else J.g(_d35, "mulberry32"))
		var seed__2 = (_d35.get("seed") if _d35 is Dictionary else J.g(_d35, "seed"))
		var fix_2 = (_d35.get("fix") if _d35 is Dictionary else J.g(_d35, "fix"))
		var _seq_2 = (_d35.get("seq") if _d35 is Dictionary else J.g(_d35, "seq"))
		var _H_2 = (_d35.get("H") if _d35 is Dictionary else J.g(_d35, "H"))
		var fresh_2 = (_d35.get("fresh") if _d35 is Dictionary else J.g(_d35, "fresh"))
		var setLvl_2 = (_d35.get("setLvl") if _d35 is Dictionary else J.g(_d35, "setLvl"))
		var foe_2 = (_d35.get("foe") if _d35 is Dictionary else J.g(_d35, "foe"))
		var _arena_2 = (_d35.get("arena") if _d35 is Dictionary else J.g(_d35, "arena"))
		var mkMinion_2 = (_d35.get("mkMinion") if _d35 is Dictionary else J.g(_d35, "mkMinion"))
		var _corpse_2 = (_d35.get("corpse") if _d35 is Dictionary else J.g(_d35, "corpse"))
		var _raiseScene_2 = (_d35.get("raiseScene") if _d35 is Dictionary else J.g(_d35, "raiseScene"))
		var _wear_2 = (_d35.get("wear") if _d35 is Dictionary else J.g(_d35, "wear"))
		var _give_2 = (_d35.get("give") if _d35 is Dictionary else J.g(_d35, "give"))
		var _canon_2 = (_d35.get("canon") if _d35 is Dictionary else J.g(_d35, "canon"))
		var _firstDiff_2 = (_d35.get("firstDiff") if _d35 is Dictionary else J.g(_d35, "firstDiff"))
		var renderAll_2 = (_d35.get("renderAll") if _d35 is Dictionary else J.g(_d35, "renderAll"))
		var _TABS_2 = (_d35.get("TABS") if _d35 is Dictionary else J.g(_d35, "TABS"))
		var _richState_2 = (_d35.get("richState") if _d35 is Dictionary else J.g(_d35, "richState"))
		var _invariants_2 = (_d35.get("invariants") if _d35 is Dictionary else J.g(_d35, "invariants"))
		var _NODE_2 = (_d35.get("NODE") if _d35 is Dictionary else J.g(_d35, "NODE"))
		var _bossFight_2 = (_d35.get("bossFight") if _d35 is Dictionary else J.g(_d35, "bossFight"))
		var _earn_2 = (_d35.get("earn") if _d35 is Dictionary else J.g(_d35, "earn"))
		var _eventScene_2 = (_d35.get("eventScene") if _d35 is Dictionary else J.g(_d35, "eventScene"))
		var _cursedRun_2 = (_d35.get("cursedRun") if _d35 is Dictionary else J.g(_d35, "cursedRun"))
		var wonRoom_2 = (_d35.get("wonRoom") if _d35 is Dictionary else J.g(_d35, "wonRoom"))
		var _master_2 = (_d35.get("master") if _d35 is Dictionary else J.g(_d35, "master"))
		var _board_2 = (_d35.get("board") if _d35 is Dictionary else J.g(_d35, "board"))
		var _cdx_2 = (_d35.get("cdx") if _d35 is Dictionary else J.g(_d35, "cdx"))
		var _f36 = func():
			var _f37 = func():
				J.fcall(seed__2, [12.0])
				var i_4 = 0.0
				var _first38 = true
				while true:
					if not _first38:
						i_4 = J.n(i_4) + 1.0
						pass
					_first38 = false
					if not (J.lt(i_4, 200.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
					else: J.sk(L_GameData.S, "mode", "battle")
					var r_3 = J.fcall(wonRoom_2, [J.mod(i_4, 2.0)])
					J.fcall(ok_2, [((J.length_((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors"))) <= 3.0) if J.t((J.length_((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors"))) >= 2.0)) else (J.length_((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors"))) >= 2.0))])
					J.fcall(eq_2, [J.gi((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors")), 0.0), "fight"])
					J.fcall(eq_2, [J.g(J.new_obj("Set", [(r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors"))]), "size"), J.length_((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors")))])
					var _f39 = func(k = null):
						return J.fcall(ok_2, [J.gi(L_GameGateRules.DOORS, k)])
					J.mc_forEach((r_3.get("doors") if r_3 is Dictionary else J.g(r_3, "doors")), _f39)
					J.fcall(fresh_2, [])
					pass
				var r_4 = J.fcall(wonRoom_2, [2.0])
				J.fcall(eq_2, [J.mc_join((r_4.get("doors") if r_4 is Dictionary else J.g(r_4, "doors"))), "boss"])
				var b_1 = J.fcall(wonRoom_2, [3.0])
				J.fcall(ok_2, [(b_1.get("cleared") if b_1 is Dictionary else J.g(b_1, "cleared"))])
				J.fcall(eq_2, [(b_1.get("doors") if b_1 is Dictionary else J.g(b_1, "doors")), null, "none after the boss"])
				J.fcall(fresh_2, [])
				J.fcall(setLvl_2, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_2, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors"), null, "not in the Tower"])
				J.fcall(fix_2, [0.0])
				J.fcall(eq_2, [J.length_(L_GameGateRules.rollDoors({"room": 0.0, "rooms": 4.0})), 3.0, "never loops even with fixed randomness"])
			var _f40 = func():
				var r_5 = J.fcall(wonRoom_2, [0.0])
				if r_5 is Dictionary: r_5["doors"] = ["fight", "rest"]
				else: J.sk(r_5, "doors", ["fight", "rest"])
				J.fcall(ok_2, [(not J.t(L_GameRuns.descend("treasure")))])
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(ok_2, [L_GameRuns.descend()])
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq_2, [(r_5.get("room") if r_5 is Dictionary else J.g(r_5, "room")), 1.0])
				J.fcall(eq_2, [(r_5.get("roomKind") if r_5 is Dictionary else J.g(r_5, "roomKind")), "fight"])
			var _f41 = func():
				J.fcall(seed__2, [9.0])
				var r_6 = J.fcall(wonRoom_2, [0.0])
				if r_6 is Dictionary: r_6["doors"] = ["fight", "elite"]
				else: J.sk(r_6, "doors", ["fight", "elite"])
				if r_6 is Dictionary: r_6["pre"] = null
				else: J.sk(r_6, "pre", null)
				J.fcall(seed__2, [9.0])
				var keep = J.call_static("JSON", "stringify", [L_GameData.S])
				L_GameRuns.descend("fight")
				var _f42 = func(e_4 = null):
					return [(e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp")), (e_4.get("atk") if e_4 is Dictionary else J.g(e_4, "atk"))]
				var plain = J.mc_map((r_6.get("enemies") if r_6 is Dictionary else J.g(r_6, "enemies")), _f42)
				L_GameData.S = J.call_static("JSON", "parse", [keep])
				J.fcall(seed__2, [9.0])
				L_GameRuns.descend("elite")
				var _f43 = func(e_5 = null, i_5 = null):
					J.fcall(eq_2, [(e_5.get("maxHp") if e_5 is Dictionary else J.g(e_5, "maxHp")), J.m_round((J.n(J.gi(J.gi(plain, i_5), 0.0)) * J.n(L_GameGateRules.ELITE_ROOM)))])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f43)
				J.fcall(seed__2, [6.0])
				var n_3 = 0.0
				var i_6 = 0.0
				var _first44 = true
				while true:
					if not _first44:
						i_6 = J.n(i_6) + 1.0
						pass
					_first44 = false
					if not (J.lt(i_6, 4000.0)):
						break
					n_3 = J.add(n_3, J.length_(L_GameData.rollDrops(J.fcall(foe_2, [{"base": "Tunnel Rat", "role": "striker"}]))))
					pass
				J.fcall(near_2, [J.div(J.n(n_3), 4000.0), (0.28 * J.n(L_GameGateRules.ELITE_DROP)), 0.03])
				J.fcall(fix_2, [0.5])
				var a_1 = {}
				L_GameSkillsMarket.killLoot(J.fcall(foe_2, [{"lvl": 10.0}]), a_1)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "roomKind", null)
				var b_2 = {}
				L_GameSkillsMarket.killLoot(J.fcall(foe_2, [{"lvl": 10.0}]), b_2)
				J.fcall(eq_2, [J.g(a_1, "gold"), J.m_round((J.n(J.g(b_2, "gold")) * J.n(L_GameGateRules.ELITE_GOLD)))])
			return J.fcall(J.get_global("steps"), [["after a gate room you choose from 2-3 doors, the first always a fight; before the boss only the boss", _f37], ["descending with no choice takes the first door; a door that is not offered is refused", _f40], ["an elite room has stronger foes and pays more", _f41]])
		J.fcall(test_2, ["Doors: after a gate room you choose from 2-3 doors, the first always a fight; before the boss only the boss (and 2 more)", _f36])
		var _f45 = func():
			var _f46 = func():
				var r_7 = J.fcall(wonRoom_2, [1.0])
				if r_7 is Dictionary: r_7["doors"] = ["fight", "rest"]
				else: J.sk(r_7, "doors", ["fight", "rest"])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__2 is Dictionary: P__2["hp"] = 10.0
				else: J.sk(P__2, "hp", 10.0)
				if P__2 is Dictionary: P__2["mana"] = 0.0
				else: J.sk(P__2, "mana", 0.0)
				var m_2 = J.fcall(mkMinion_2, [{}])
				if m_2 is Dictionary: m_2["hp"] = 1.0
				else: J.sk(m_2, "hp", 1.0)
				J.fcall(ok_2, [L_GameRuns.descend("rest")])
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(eq_2, [(r_7.get("room") if r_7 is Dictionary else J.g(r_7, "room")), 2.0])
				J.fcall(eq_2, [(r_7.get("quiet") if r_7 is Dictionary else J.g(r_7, "quiet")), "rest"])
				J.fcall(eq_2, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), J.m_min_v([L_GamePlayer.pMax(), ((10.0 + J.m_round((J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal")))))) + J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameGateRules.REST_HEAL))))])])
				J.fcall(ok_2, [J.gt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 1.0)])
				J.fcall(eq_2, [J.mc_join((r_7.get("doors") if r_7 is Dictionary else J.g(r_7, "doors"))), "boss", "next is the boss"])
				J.fcall(eq_2, [J.length_((r_7.get("corpses") if r_7 is Dictionary else J.g(r_7, "corpses"))), 0.0])
				J.fcall(ok_2, [J.mc_test(_RE2, J.g(J.gi((r_7.get("events") if r_7 is Dictionary else J.g(r_7, "events")), 0.0), "m"))])
				J.fcall(renderAll_2, ["rest room"])
				J.fcall(ok_2, [L_GameRuns.descend()])
				J.fcall(eq_2, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "boss"), true])
			var _f47 = func():
				var r_8 = J.fcall(wonRoom_2, [0.0])
				if r_8 is Dictionary: r_8["doors"] = ["fight", "treasure"]
				else: J.sk(r_8, "doors", ["fight", "treasure"])
				var g_2 = J.g(L_GameData.S, "gold")
				J.fcall(ok_2, [L_GameRuns.descend("treasure")])
				J.fcall(ok_2, [J.gt(J.g(L_GameData.S, "gold"), g_2)])
				J.fcall(eq_2, [J.length_((r_8.get("spoils") if r_8 is Dictionary else J.g(r_8, "spoils"))), 1.0])
				J.fcall(eq_2, [(r_8.get("quiet") if r_8 is Dictionary else J.g(r_8, "quiet")), "treasure"])
				J.fcall(ok_2, [J.gt((r_8.get("goldTot") if r_8 is Dictionary else J.g(r_8, "goldTot")), 0.0)])
				J.fcall(renderAll_2, ["vault"])
			var _f48 = func():
				var r_9 = J.fcall(wonRoom_2, [0.0])
				if r_9 is Dictionary: r_9["doors"] = ["fight", "elite", "rest"]
				else: J.sk(r_9, "doors", ["fight", "elite", "rest"])
				var h = J.fcall(renderAll_2, ["doors"])
				J.fcall(ok_2, [J.mc_test(_RE3, h)])
				J.mcall(L_UiInput.ACTIONS, "door", ["rest"])
				J.fcall(eq_2, [(r_9.get("quiet") if r_9 is Dictionary else J.g(r_9, "quiet")), "rest"])
			return J.fcall(J.get_global("steps"), [["a rest room heals without a fight, then offers doors again", _f46], ["a vault gives gold and gear without a fight", _f47], ["door buttons render and work through clicks", _f48]])
		J.fcall(test_2, ["Doors: a rest room heals without a fight, then offers doors again; a vault gives gold and gear without a fight; door buttons render and work through clicks", _f45])
	J.fcall(_f34, [])
	var _f49 = func():
		var test_3 = [null]
		var ok_3 = [null]
		var eq_3 = [null]
		var near_3 = [null]
		var seed__3 = [null]
		var fresh_3 = [null]
		var foe_3 = [null]
		var arena_3 = [null]
		var renderAll_3 = [null]
		var kills = [null]
		var mobs = [null]
		var doorHtml = [null]
		var sig = [null]
		var won = [null]
		var _fn50 = func(room = null, doors = null):
			J.fcall(fresh_3[0], [])
			J.fcall(arena_3[0], [[J.fcall(foe_3[0], [{"hp": 0.0, "dead": true}])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", room)
			L_GameRuns.roomWon()
			if (doors is Array or doors is Dictionary or (doors and doors == doors)):
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors", doors)
				L_GameGateRules.preRooms((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				pass
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		won[0] = _fn50
		var _d51 = J.g(J.builtin("window"), "LOTD_T")
		test_3[0] = (_d51.get("test") if _d51 is Dictionary else J.g(_d51, "test"))
		ok_3[0] = (_d51.get("ok") if _d51 is Dictionary else J.g(_d51, "ok"))
		eq_3[0] = (_d51.get("eq") if _d51 is Dictionary else J.g(_d51, "eq"))
		near_3[0] = (_d51.get("near") if _d51 is Dictionary else J.g(_d51, "near"))
		seed__3[0] = (_d51.get("seed") if _d51 is Dictionary else J.g(_d51, "seed"))
		fresh_3[0] = (_d51.get("fresh") if _d51 is Dictionary else J.g(_d51, "fresh"))
		foe_3[0] = (_d51.get("foe") if _d51 is Dictionary else J.g(_d51, "foe"))
		arena_3[0] = (_d51.get("arena") if _d51 is Dictionary else J.g(_d51, "arena"))
		renderAll_3[0] = (_d51.get("renderAll") if _d51 is Dictionary else J.g(_d51, "renderAll"))
		var _f52 = func(name = null, n_4 = null):
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})
			else: J.sk(L_GameData.S, "kills", ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {}))
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), name, n_4)
		kills[0] = _f52
		var _f53 = func(di = null):
			var _f54 = func(m_3 = null):
				return (m_3[0] if m_3 is Array and m_3.size() > 0 else J.gi(m_3, 0.0))
			return J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f54)
		mobs[0] = _f53
		var _f55 = func(k_1 = null):
			var h_1 = J.fcall(renderAll_3[0], ["doors"])
			var i_7 = J.mc_indexOf(h_1, (("data-k=\"" + J.s(k_1)) + "\""))
			J.fcall(ok_3[0], [J.ge(i_7, 0.0), (("door " + J.s(k_1)) + " drawn")])
			return J.mc_slice(h_1, i_7, J.mc_indexOf(h_1, "</button>", i_7))
		doorHtml[0] = _f55
		var _f56 = func(L_ = null):
			var _f57 = func(e_6 = null):
				return [(e_6.get("name") if e_6 is Dictionary else J.g(e_6, "name")), (e_6.get("base") if e_6 is Dictionary else J.g(e_6, "base")), (e_6.get("role") if e_6 is Dictionary else J.g(e_6, "role")), (e_6.get("lvl") if e_6 is Dictionary else J.g(e_6, "lvl")), (e_6.get("elite") if e_6 is Dictionary else J.g(e_6, "elite")), ((e_6.get("aff") if e_6 is Dictionary else J.g(e_6, "aff")) if J.t((e_6.get("aff") if e_6 is Dictionary else J.g(e_6, "aff"))) else null), (e_6.get("maxHp") if e_6 is Dictionary else J.g(e_6, "maxHp")), (e_6.get("atk") if e_6 is Dictionary else J.g(e_6, "atk"))]
			return J.call_static("JSON", "stringify", [J.mc_map(L_, _f57)])
		sig[0] = _f56
		var _f58 = func():
			var _f59 = func():
				var s = 1.0
				var _first60 = true
				while true:
					if not _first60:
						s = J.n(s) + 1.0
						pass
					_first60 = false
					if not (J.le(s, 30.0)):
						break
					J.fcall(seed__3[0], [s])
					var r_10 = J.fcall(won[0], [J.mod(s, 2.0)])
					J.fcall(ok_3[0], [(J.g((r_10.get("pre") if r_10 is Dictionary else J.g(r_10, "pre")), "fight") if J.t((r_10.get("pre") if r_10 is Dictionary else J.g(r_10, "pre"))) else (r_10.get("pre") if r_10 is Dictionary else J.g(r_10, "pre"))), "a fight door has its room"])
					for k_2 in J.iter(J.mc_slice((r_10.get("doors") if r_10 is Dictionary else J.g(r_10, "doors")))):
						if ((not (k_2 is String and k_2 == "fight")) and (not (k_2 is String and k_2 == "elite"))):
							J.fcall(ok_3[0], [(not J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "pre"), k_2))), ("no room behind " + J.s(k_2))])
							continue
							pass
						var want = J.fcall(sig[0], [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "pre"), k_2)])
						var keep_1 = J.call_static("JSON", "stringify", [L_GameData.S])
						J.fcall(ok_3[0], [L_GameRuns.descend(k_2)])
						J.fcall(eq_3[0], [J.fcall(sig[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")]), want, ((("door " + J.s(k_2)) + " seed ") + J.s(s))])
						J.fcall(eq_3[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "pre"), null, "cleared on entry"])
						L_GameData.S = J.call_static("JSON", "parse", [keep_1])
						pass
					pass
				var b_3 = J.fcall(won[0], [2.0])
				J.fcall(eq_3[0], [J.mc_join((b_3.get("doors") if b_3 is Dictionary else J.g(b_3, "doors"))), "boss"])
				J.fcall(eq_3[0], [(b_3.get("pre") if b_3 is Dictionary else J.g(b_3, "pre")), null, "nothing pre-rolled for the boss"])
				var q = J.fcall(won[0], [1.0, ["fight", "rest"]])
				J.fcall(ok_3[0], [L_GameRuns.descend("rest")])
				J.fcall(eq_3[0], [J.mc_join((q.get("doors") if q is Dictionary else J.g(q, "doors"))), "boss"])
				J.fcall(eq_3[0], [(q.get("pre") if q is Dictionary else J.g(q, "pre")), null, "a rest room rolls doors and rooms again"])
			var _f61 = func():
				J.fcall(seed__3[0], [77.0])
				var foes = 0.0
				var el = 0.0
				var n2 = 0.0
				var cnt = 0.0
				var i_8 = 0.0
				var _first62 = true
				while true:
					if not _first62:
						i_8 = J.n(i_8) + 1.0
						pass
					_first62 = false
					if not (J.lt(i_8, 400.0)):
						break
					var r_11 = J.fcall(won[0], [1.0, ["fight", "elite"]])
					var L__1 = J.g((r_11.get("pre") if r_11 is Dictionary else J.g(r_11, "pre")), "fight")
					foes = J.add(foes, (float(L__1.size()) if L__1 is Array else J.length_(L__1)))
					var _f63 = func(e_7 = null):
						return (e_7.get("elite") if e_7 is Dictionary else J.g(e_7, "elite"))
					el = J.add(el, J.length_(J.mc_filter(L__1, _f63)))
					n2 = J.add(n2, (float(L__1.size()) if L__1 is Array else J.length_(L__1)))
					cnt = J.n(cnt) + 1.0
					var E_ = J.g((r_11.get("pre") if r_11 is Dictionary else J.g(r_11, "pre")), "elite")
					var _f64 = func(e_8 = null):
						return J.eq((e_8.get("lvl") if e_8 is Dictionary else J.g(e_8, "lvl")), J.add(J.g((L_GameData.RK[0] if L_GameData.RK is Array and L_GameData.RK.size() > 0 else J.gi(L_GameData.RK, 0.0)), "lv"), 1.0))
					J.fcall(ok_3[0], [J.mc_every(E_, _f64), "room 2 level"])
					pass
				J.fcall(near_3[0], [J.div(J.n(n2), J.n(cnt)), 3.5, 0.12, "room 3 holds 3 or 4 foes"])
				J.fcall(near_3[0], [J.div(J.n(el), J.n(foes)), L_GameGateRules.eliteChance(), 0.03, "elite share"])
				J.fcall(won[0], [0.0])
				J.fcall(seed__3[0], [8.0])
				var a_2 = L_GameRuns.buildRoom(1.0, "fight")
				J.fcall(seed__3[0], [8.0])
				var b_4 = L_GameRuns.buildRoom(1.0, "elite")
				var _f65 = func(e_9 = null, i_9 = null):
					return J.fcall(eq_3[0], [J.g(J.gi(b_4, i_9), "maxHp"), J.m_round((J.n((e_9.get("maxHp") if e_9 is Dictionary else J.g(e_9, "maxHp"))) * J.n(L_GameGateRules.ELITE_ROOM))), "elite door +25% HP"])
				J.mc_forEach(a_2, _f65)
			return J.fcall(J.get_global("steps"), [["the room behind a fight or elite door is rolled with the doors and is what spawns", _f59], ["the odds of pre-rolled rooms are unchanged (sample)", _f61]])
		J.fcall(test_3[0], ["Door knowledge: the room behind a fight or elite door is rolled with the doors and is what spawns; the odds of pre-rolled rooms are unchanged (sample)", _f58])
		var _f66 = func():
			J.fcall(seed__3[0], [5.0])
			var r_12 = J.fcall(won[0], [0.0, ["fight", "elite"]])
			var ms = J.fcall(mobs[0], [0.0])
			var _f67 = func(m_4 = null):
				return J.fcall(kills[0], [m_4, 0.0])
			J.mc_forEach(ms, _f67)
			var h_2 = [null]
			h_2[0] = J.fcall(doorHtml[0], ["fight"])
			J.fcall(ok_3[0], [(not J.mc_includes(h_2[0], "class=\"dl\"")), "nothing when unstudied"])
			J.fcall(ok_3[0], [J.mc_includes(h_2[0], J.g((L_GameGateRules.DOORS.get("fight") if L_GameGateRules.DOORS is Dictionary else J.g(L_GameGateRules.DOORS, "fight")), "desc"))])
			J.fcall(kills[0], [(ms[0] if ms is Array and ms.size() > 0 else J.gi(ms, 0.0)), 25.0])
			h_2[0] = J.fcall(doorHtml[0], ["fight"])
			J.fcall(ok_3[0], [(not J.mc_includes(h_2[0], "class=\"dl\"")), "one kind is not most"])
			J.fcall(eq_3[0], [L_GameGateRules.doorSight(0.0), 0.0])
			J.fcall(kills[0], [(ms[1] if ms is Array and ms.size() > 1 else J.gi(ms, 1.0)), 30.0])
			J.fcall(eq_3[0], [L_GameGateRules.doorSight(0.0), 1.0])
			var e_10 = J.gi(J.g((r_12.get("pre") if r_12 is Dictionary else J.g(r_12, "pre")), "fight"), 0.0)
			J.call_static("Object", "assign", [e_10, {"elite": true, "name": ("Frenzied " + J.s((e_10.get("base") if e_10 is Dictionary else J.g(e_10, "base")))), "aff": ["shielded"]}])
			h_2[0] = J.fcall(doorHtml[0], ["fight"])
			J.fcall(ok_3[0], [J.mc_includes(h_2[0], "Behind it")])
			var _f68 = func(x_1 = null):
				return J.fcall(ok_3[0], [J.mc_includes(h_2[0], (x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name"))), ("names " + J.s((x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name"))))])
			J.mc_forEach(J.g((r_12.get("pre") if r_12 is Dictionary else J.g(r_12, "pre")), "fight"), _f68)
			var _t69 = J.mc_includes(h_2[0], "class=\"df el\"")
			J.fcall(ok_3[0], [(J.mc_includes(h_2[0], "Shielded") if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69), "elite and affix"])
			var _t70 = (not J.mc_test(_RE4, h_2[0]))
			var _t71 = ((not J.mc_includes(h_2[0], "<small>Front</small>")) if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)
			J.fcall(ok_3[0], [((not J.mc_includes(h_2[0], "<small>Back</small>")) if (_t71 is Array or _t71 is Dictionary or (_t71 and _t71 == _t71)) else _t71), "no rows or levels yet"])
			J.fcall(ok_3[0], [J.mc_includes(J.fcall(doorHtml[0], ["elite"]), J.g(J.gi(J.g((r_12.get("pre") if r_12 is Dictionary else J.g(r_12, "pre")), "elite"), 0.0), "name")), "the elite door too"])
			J.fcall(kills[0], [(ms[0] if ms is Array and ms.size() > 0 else J.gi(ms, 0.0)), 75.0])
			J.fcall(eq_3[0], [L_GameGateRules.doorSight(0.0), 1.0, "one Known is not most"])
			J.fcall(kills[0], [(ms[1] if ms is Array and ms.size() > 1 else J.gi(ms, 1.0)), 75.0])
			J.fcall(eq_3[0], [L_GameGateRules.doorSight(0.0), 2.0])
			h_2[0] = J.fcall(doorHtml[0], ["fight"])
			var _f72 = func(x_2 = null):
				return J.fcall(ok_3[0], [J.mc_includes(h_2[0], (("<small>Lv " + J.s((x_2.get("lvl") if x_2 is Dictionary else J.g(x_2, "lvl")))) + "</small>")), "level"])
			J.mc_forEach(J.g((r_12.get("pre") if r_12 is Dictionary else J.g(r_12, "pre")), "fight"), _f72)
			J.fcall(ok_3[0], [J.mc_includes(h_2[0], (("<small>" + ("Front" if J.eq(L_GameGateRules.rowOf(e_10), "f") else "Back")) + "</small>")), "row"])
			J.fcall(ok_3[0], [J.mc_includes(h_2[0], "title=\"Elite &middot; Shielded &middot; "), "tooltip detail"])
			J.fcall(won[0], [1.0, ["fight", "rest"]])
			J.fcall(ok_3[0], [(not J.mc_includes(J.fcall(doorHtml[0], ["rest"]), "class=\"dl\"")), "rest doors unchanged"])
		J.fcall(test_3[0], ["Door knowledge: unstudied shows only the old text; Studied names foes, elite and affix; Known adds rows and levels", _f66])
		var _f73 = func():
			var _f74 = func():
				var _r_13 = J.fcall(won[0], [2.0])
				var B_1 = J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0)
				J.fcall(kills[0], [B_1, 34.0])
				J.fcall(ok_3[0], [(not J.mc_includes(J.fcall(doorHtml[0], ["boss"]), "class=\"dl\"")), "Mastered is not enough"])
				J.fcall(eq_3[0], [L_GameGateRules.doorBoss(0.0), null])
				J.fcall(kills[0], [B_1, 35.0])
				var h_3 = J.fcall(doorHtml[0], ["boss"])
				var _t75 = J.mc_includes(h_3, "Call the Swarm")
				J.fcall(ok_3[0], [(J.mc_includes(h_3, (("At most " + J.s(L_GameGateRules.SUMMON_CAP)) + " answer it in one fight")) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75), h_3])
				J.fcall(kills[0], [J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "boss"), 0.0), 35.0])
				var c_2 = L_GameGateRules.doorBoss(2.0)
				J.fcall(eq_3[0], [(c_2.get("name") if c_2 is Dictionary else J.g(c_2, "name")), "Cinder Wave · Burning Ground · Ember Lance"])
				var _t76 = J.mc_includes((c_2.get("tip") if c_2 is Dictionary else J.g(c_2, "tip")), "Cinder Wave: Ward or freeze it")
				J.fcall(ok_3[0], [(J.mc_includes((c_2.get("tip") if c_2 is Dictionary else J.g(c_2, "tip")), "Hazard: Smoke") if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else _t76), (c_2.get("tip") if c_2 is Dictionary else J.g(c_2, "tip"))])
				J.fcall(kills[0], [J.gi(J.g((L_GameData.DUNGEONS[3] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 3 else J.gi(L_GameData.DUNGEONS, 3.0)), "boss"), 0.0), 35.0])
				J.fcall(ok_3[0], [J.mc_startsWith(J.g(L_GameGateRules.doorBoss(3.0), "tip"), "Hymn of Silence: Freeze it or Focus-crit it")])
				L_GameBossKits.BOSS_KITS_ON = false
				J.fcall(eq_3[0], [J.g(L_GameGateRules.doorBoss(2.0), "name"), "Cinder Wave", "the single move with the kits off"])
				J.fcall(eq_3[0], [J.g(L_GameGateRules.doorBoss(2.0), "tip"), "Ward or freeze it"])
				L_GameBossKits.BOSS_KITS_ON = true
				var di_1 = 0.0
				var _first77 = true
				while true:
					if not _first77:
						di_1 = J.n(di_1) + 1.0
						pass
					_first77 = false
					if not (J.lt(di_1, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
						break
					J.fcall(kills[0], [J.gi(J.g(J.gi(L_GameData.DUNGEONS, di_1), "boss"), 0.0), 35.0])
					var d_3 = L_GameGateRules.doorBoss(di_1)
					J.fcall(ok_3[0], [((d_3.get("tip") if d_3 is Dictionary else J.g(d_3, "tip")) if J.t(((d_3.get("name") if d_3 is Dictionary else J.g(d_3, "name")) if (d_3 is Array or d_3 is Dictionary or (d_3 and d_3 == d_3)) else d_3)) else ((d_3.get("name") if d_3 is Dictionary else J.g(d_3, "name")) if (d_3 is Array or d_3 is Dictionary or (d_3 and d_3 == d_3)) else d_3)), ("gate " + J.s(di_1))])
					pass
			var _f78 = func():
				J.fcall(seed__3[0], [11.0])
				var r_14 = J.fcall(won[0], [0.0, ["fight", "elite"]])
				J.fcall(ok_3[0], [(J.length_(J.g((r_14.get("pre") if r_14 is Dictionary else J.g(r_14, "pre")), "elite")) > 0.0)])
				J.fcall(L_GamePlayer.save, [])
				J.fcall(ok_3[0], [(J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])]), "run") == null), "a save holds no run"])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq_3[0], [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(eq_3[0], [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), null, "a load ends the run, as before"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRuns.startRun(0.0)
				J.fcall(eq_3[0], [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(ok_3[0], [(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")) > 0.0)])
				var o = J.fcall(won[0], [0.0])
				J.del(o, "pre")
				J.fcall(ok_3[0], [L_GameRuns.descend("fight"), "a run without pre-rolled rooms still spawns"])
				J.fcall(ok_3[0], [(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")) > 0.0)])
			return J.fcall(J.get_global("steps"), [["the boss door names the signature move and its answer once the master is Ledgered", _f74], ["saving with pre-rolled doors works, a load ends the run as before, and a run without them still spawns", _f78]])
		J.fcall(test_3[0], ["Door knowledge: the boss door names the signature move and its answer once the master is Ledgered (and 1 more)", _f73])
		var _f79 = func():
			J.fcall(seed__3[0], [4.0])
			var _r_15 = J.fcall(won[0], [0.0, ["fight", "elite", "rest"]])
			var _f80 = func(m_5 = null):
				return J.fcall(kills[0], [m_5, 80.0])
			J.mc_forEach(J.fcall(mobs[0], [0.0]), _f80)
			var keep_2 = J.call_static("JSON", "stringify", [L_GameData.S])
			var R = J.g(J.builtin("Math"), "random")
			var _f81 = func():
				J.throw_(J.new_obj("Error", ["random while drawing doors"]))
				return null
			J.sk(J.builtin("Math"), "random", _f81)
			var h_4 = null
			var _xs82 = J.exc_save()
			h_4 = L_UiScreens.doorsHTML()
			pass
			J.sk(J.builtin("Math"), "random", R)
			J.exc_restore(_xs82)
			J.fcall(ok_3[0], [J.mc_includes(h_4, "Behind it")])
			J.fcall(eq_3[0], [J.call_static("JSON", "stringify", [L_GameData.S]), keep_2, "state untouched"])
			J.fcall(won[0], [2.0])
			J.fcall(kills[0], [J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0), 35.0])
			var k2 = J.call_static("JSON", "stringify", [L_GameData.S])
			var _f83 = func():
				J.throw_(J.new_obj("Error", ["random while drawing the boss door"]))
				return null
			J.sk(J.builtin("Math"), "random", _f83)
			var _xs84 = J.exc_save()
			h_4 = L_UiScreens.doorsHTML()
			pass
			J.sk(J.builtin("Math"), "random", R)
			J.exc_restore(_xs84)
			J.fcall(ok_3[0], [J.mc_includes(h_4, "Call the Swarm")])
			J.fcall(eq_3[0], [J.call_static("JSON", "stringify", [L_GameData.S]), k2, "state untouched at the boss door"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs85 = J.exc_save()
			J.fcall(eq_3[0], [L_UiView.trText("Behind it"), "Ardında"])
			pass
			if J.exc == null:
				for x_3 in J.iter(["Front", "Back", "Lv 7", "Shielded, Vampiric", "Ward or freeze it"]):
					J.fcall(ok_3[0], [(not J.eq(L_UiView.trText(x_3), x_3)), ("Turkish: " + J.s(x_3))])
					pass
				pass
				if J.exc == null:
					J.fcall(eq_3[0], [L_UiView.trText("Elite · Shielded · Front row · Lv 7"), "Seçkin · Kalkanlı · Ön sıra · Sv 7"])
					pass
					if J.exc == null:
						for s_1 in J.iter(J.call_static("Object", "values", [L_GameGateRules.DOOR_TIP])):
							J.fcall(ok_3[0], [(not J.eq(L_UiView.trText(s_1), s_1)), ("Turkish: " + J.s(s_1))])
							pass
						pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs85)
		J.fcall(test_3[0], ["Door knowledge: drawing the doors uses no randomness and changes no state; Turkish", _f79])
	J.fcall(_f49, [])
	var _f86 = func():
		var _d87 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d87.get("test") if _d87 is Dictionary else J.g(_d87, "test"))
		var ok_4 = (_d87.get("ok") if _d87 is Dictionary else J.g(_d87, "ok"))
		var eq_4 = (_d87.get("eq") if _d87 is Dictionary else J.g(_d87, "eq"))
		var near_4 = (_d87.get("near") if _d87 is Dictionary else J.g(_d87, "near"))
		var _finite_3 = (_d87.get("finite") if _d87 is Dictionary else J.g(_d87, "finite"))
		var _fmt_3 = (_d87.get("fmt") if _d87 is Dictionary else J.g(_d87, "fmt"))
		var _BAD_TEXT_3 = (_d87.get("BAD_TEXT") if _d87 is Dictionary else J.g(_d87, "BAD_TEXT"))
		var _cleanHTML_3 = (_d87.get("cleanHTML") if _d87 is Dictionary else J.g(_d87, "cleanHTML"))
		var _mulberry32_3 = (_d87.get("mulberry32") if _d87 is Dictionary else J.g(_d87, "mulberry32"))
		var seed__4 = (_d87.get("seed") if _d87 is Dictionary else J.g(_d87, "seed"))
		var fix_3 = (_d87.get("fix") if _d87 is Dictionary else J.g(_d87, "fix"))
		var _seq_3 = (_d87.get("seq") if _d87 is Dictionary else J.g(_d87, "seq"))
		var H_3 = (_d87.get("H") if _d87 is Dictionary else J.g(_d87, "H"))
		var fresh_4 = (_d87.get("fresh") if _d87 is Dictionary else J.g(_d87, "fresh"))
		var setLvl_3 = (_d87.get("setLvl") if _d87 is Dictionary else J.g(_d87, "setLvl"))
		var foe_4 = (_d87.get("foe") if _d87 is Dictionary else J.g(_d87, "foe"))
		var arena_4 = (_d87.get("arena") if _d87 is Dictionary else J.g(_d87, "arena"))
		var mkMinion_3 = (_d87.get("mkMinion") if _d87 is Dictionary else J.g(_d87, "mkMinion"))
		var _corpse_3 = (_d87.get("corpse") if _d87 is Dictionary else J.g(_d87, "corpse"))
		var _raiseScene_3 = (_d87.get("raiseScene") if _d87 is Dictionary else J.g(_d87, "raiseScene"))
		var _wear_3 = (_d87.get("wear") if _d87 is Dictionary else J.g(_d87, "wear"))
		var _give_3 = (_d87.get("give") if _d87 is Dictionary else J.g(_d87, "give"))
		var _canon_3 = (_d87.get("canon") if _d87 is Dictionary else J.g(_d87, "canon"))
		var _firstDiff_3 = (_d87.get("firstDiff") if _d87 is Dictionary else J.g(_d87, "firstDiff"))
		var renderAll_4 = (_d87.get("renderAll") if _d87 is Dictionary else J.g(_d87, "renderAll"))
		var _TABS_3 = (_d87.get("TABS") if _d87 is Dictionary else J.g(_d87, "TABS"))
		var _richState_3 = (_d87.get("richState") if _d87 is Dictionary else J.g(_d87, "richState"))
		var invariants_3 = (_d87.get("invariants") if _d87 is Dictionary else J.g(_d87, "invariants"))
		var _NODE_3 = (_d87.get("NODE") if _d87 is Dictionary else J.g(_d87, "NODE"))
		var bossFight_3 = (_d87.get("bossFight") if _d87 is Dictionary else J.g(_d87, "bossFight"))
		var _earn_3 = (_d87.get("earn") if _d87 is Dictionary else J.g(_d87, "earn"))
		var _eventScene_3 = (_d87.get("eventScene") if _d87 is Dictionary else J.g(_d87, "eventScene"))
		var _cursedRun_3 = (_d87.get("cursedRun") if _d87 is Dictionary else J.g(_d87, "cursedRun"))
		var wonRoom_3 = (_d87.get("wonRoom") if _d87 is Dictionary else J.g(_d87, "wonRoom"))
		var _master_3 = (_d87.get("master") if _d87 is Dictionary else J.g(_d87, "master"))
		var _board_3 = (_d87.get("board") if _d87 is Dictionary else J.g(_d87, "board"))
		var _cdx_3 = (_d87.get("cdx") if _d87 is Dictionary else J.g(_d87, "cdx"))
		var _f88 = func():
			var _f89 = func():
				J.fcall(eq_4, [L_GameGateRules.heatMax(0.0), 0.0, "not cleared"])
				J.fcall(ok_4, [(not J.t(L_GameGateRules.setHeat(0.0, 1.0)))])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				J.fcall(eq_4, [L_GameGateRules.heatMax(0.0), 1.0])
				J.fcall(ok_4, [L_GameGateRules.setHeat(0.0, 1.0)])
				J.fcall(ok_4, [(not J.t(L_GameGateRules.setHeat(0.0, 2.0))), "Brutal needs a Hard clear"])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 1.0}
				else: J.sk(L_GameData.S, "heatMax", {"0": 1.0})
				J.fcall(eq_4, [L_GameGateRules.heatMax(0.0), 2.0])
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"0": 3.0})
				J.fcall(eq_4, [L_GameGateRules.heatMax(0.0), 3.0, "Nightmare is the top"])
				J.fcall(ok_4, [L_GameGateRules.setHeat(0.0, 3.0)])
				J.fcall(eq_4, [L_GameGateRules.heatOf(0.0), 3.0])
				J.fcall(ok_4, [L_GameGateRules.setHeat(0.0, 0.0)])
				J.fcall(eq_4, [L_GameGateRules.heatOf(0.0), 0.0])
				J.fcall(arena_4, [[J.fcall(foe_4, [])]])
				J.fcall(ok_4, [(not J.t(L_GameGateRules.setHeat(0.0, 1.0))), "not mid-run"])
			var _f90 = func():
				J.fcall(setLvl_3, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 3.0, "id": "fury"}
				else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 3.0, "id": "fury"})
				J.fcall(fix_3, [0.5])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				var _f91 = func(e_11 = null):
					return [(e_11.get("maxHp") if e_11 is Dictionary else J.g(e_11, "maxHp")), (e_11.get("atk") if e_11 is Dictionary else J.g(e_11, "atk"))]
				var base_1 = J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f91)
				var x0 = L_GameRuns.killXp(J.fcall(foe_4, [{"lvl": 5.0}]))
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 1.0}
				else: J.sk(L_GameData.S, "heatMax", {"0": 1.0})
				J.fcall(ok_4, [L_GameGateRules.setHeat(0.0, 2.0)])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(fix_3, [0.5])
				L_GameRuns.startRun(0.0)
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat"), 2.0])
				var _f92 = func(e_12 = null, i_10 = null):
					J.fcall(near_4, [(e_12.get("maxHp") if e_12 is Dictionary else J.g(e_12, "maxHp")), (J.n(J.gi(J.gi(base_1, i_10), 0.0)) * J.n(J.g((L_GameGateRules.HEAT[2] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 2 else J.gi(L_GameGateRules.HEAT, 2.0)), "foe"))), 1.5, "foe HP x2"])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f92)
				J.fcall(near_4, [L_GameRuns.killXp(J.fcall(foe_4, [{"lvl": 5.0}])), (J.n(x0) * J.n(J.g((L_GameGateRules.HEAT[2] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 2 else J.gi(L_GameGateRules.HEAT, 2.0)), "xp"))), 1.5, "XP x1.7"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"}
				else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"})
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(fix_3, [0.5])
				L_GameRuns.startRun(0.0)
				J.fcall(near_4, [L_GameGateRules.heatK("foe"), (J.n(J.g((L_GameGateRules.HEAT[2] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 2 else J.gi(L_GameGateRules.HEAT, 2.0)), "foe")) * J.n(L_GameGateRules.DAMNED_FOE)), 1.0e-9, "damned"])
				J.fcall(near_4, [L_GameGateRules.heatK("gold"), (J.n(J.g((L_GameGateRules.HEAT[2] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 2 else J.gi(L_GameGateRules.HEAT, 2.0)), "gold")) * J.n(L_GameGateRules.DAMNED)), 1.0e-9, "rewards unchanged"])
				J.fcall(ok_4, [J.mc_test(_RE5, J.fcall(renderAll_4, ["damned battle"]))])
				L_GameRuns.flee()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_4, [J.mc_test(_RE6, J.fcall(renderAll_4, ["card"]))])
			return J.fcall(J.get_global("steps"), [["Hard opens after a clear, each level after clearing the one below, never past Nightmare", _f89], ["foes grow and rewards follow; a cursed day stacks x1.5 on foes and x1.3 on rewards", _f90]])
		J.fcall(test_4, ["Difficulty: Hard opens after a clear, each level after clearing the one below, never past Nightmare (and 1 more)", _f88])
		var _f93 = func():
			J.fcall(setLvl_3, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			L_GameGateRules.setHeat(0.0, 1.0)
			var r_16 = J.fcall(wonRoom_3, [3.0])
			J.fcall(ok_4, [((not J.t((r_16.get("cleared") if r_16 is Dictionary else J.g(r_16, "cleared")))) if J.t((not J.t((r_16.get("cleared") if r_16 is Dictionary else J.g(r_16, "cleared"))))) else true)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 1.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_4, [{"hp": 0.0, "dead": true}])])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", false)
			L_GameRuns.roomWon()
			J.fcall(eq_4, [J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), 0.0), 1.0])
			J.fcall(eq_4, [L_GameGateRules.heatMax(0.0), 2.0])
			var g_3 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 3.0}, "heat": {"0": 2.0, "9": 1.0, "1": "x"}, "heatMax": {"0": 7.0, "2": (-1.0)}})
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [(g_3.get("heat") if g_3 is Dictionary else J.g(g_3, "heat"))]), "{\"0\":2}"])
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [(g_3.get("heatMax") if g_3 is Dictionary else J.g(g_3, "heatMax"))]), "{\"0\":3}"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ok_4, [J.mc_test(_RE7, J.fcall(renderAll_4, ["picker"]))])
		J.fcall(test_4, ["Difficulty: a clear on a level opens the next, and saves keep only sane levels", _f93])
		var _f94 = func():
			var _f95 = func():
				J.fcall(setLvl_3, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.fcall(fix_3, [0.0])
				L_GameRuns.spawnRoom()
				J.fcall(ok_4, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "secret"))), "not before a clear"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.fcall(fix_3, [0.5])
				L_GameRuns.spawnRoom()
				J.fcall(ok_4, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "secret"))), "50% roll: the usual boss"])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
				J.fcall(fix_3, [0.01])
				L_GameRuns.spawnRoom()
				var b_5 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
				J.fcall(ok_4, [(b_5.get("secret") if b_5 is Dictionary else J.g(b_5, "secret"))])
				J.fcall(eq_4, [(b_5.get("name") if b_5 is Dictionary else J.g(b_5, "name")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")])
				J.fcall(ok_4, [(b_5.get("phase2") if b_5 is Dictionary else J.g(b_5, "phase2")), "second phase from the start"])
				var _f96 = func(l = null):
					return J.mc_test(_RE8, (l.get("m") if l is Dictionary else J.g(l, "m")))
				var _f97 = func(l_1 = null):
					return J.mc_test(_RE9, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")))
				var _t98 = J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f96)
				J.fcall(ok_4, [(J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f97) if (_t98 is Array or _t98 is Dictionary or (_t98 and _t98 == _t98)) else _t98)])
				var plain_1 = L_GameRuns.makeEnemy(0.0, (b_5.get("lvl") if b_5 is Dictionary else J.g(b_5, "lvl")), true)
				J.fcall(ok_4, [J.ge((b_5.get("maxHp") if b_5 is Dictionary else J.g(b_5, "maxHp")), (J.n((plain_1.get("maxHp") if plain_1 is Dictionary else J.g(plain_1, "maxHp"))) * 3.0)), "far tougher"])
				J.fcall(ok_4, [J.mc_test(_RE10, J.fcall(renderAll_4, ["secret"]))])
			var _f99 = func():
				J.fcall(setLvl_3, [30.0])
				J.fcall(arena_4, [[J.fcall(foe_4, [])], 0.0])
				var e_13 = L_GameRuns.makeSecret(0.0, 5.0)
				var x_4 = L_GameRuns.killXp(e_13)
				if e_13 is Dictionary: e_13["secret"] = false
				else: J.sk(e_13, "secret", false)
				var x0_1 = L_GameRuns.killXp(e_13)
				if e_13 is Dictionary: e_13["secret"] = true
				else: J.sk(e_13, "secret", true)
				J.fcall(near_4, [x_4, (J.n(x0_1) * J.n(L_GameData.SB_REWARD)), L_GameData.SB_REWARD, "XP x4"])
				J.fcall(fix_3, [0.5])
				var d_4 = L_GameData.rollDrops(e_13)
				var _f100 = func(id = null):
					return J.eq(J.g(J.gi(L_GameData.ITEM, id), "tier"), 4.0)
				J.fcall(eq_4, [(J.length_(J.mc_filter(d_4, _f100)) >= 2.0), true, "two legendaries"])
				J.fcall(ok_4, [J.ge(J.g(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")))), "value"), (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, "b:The Rat King"), "value")) * 4.0))])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [e_13])
				if e_13 is Dictionary: e_13["hp"] = 0.0
				else: J.sk(e_13, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq_4, [L_GamePlayer.T_("secret_0"), 1.0])
				var _f101 = func(m_6 = null):
					return J.mc_test(_RE11, (m_6.get("t") if m_6 is Dictionary else J.g(m_6, "t")))
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f101)])
				L_GamePlayer.checkTitles()
				J.fcall(ok_4, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "sb0")])
				J.fcall(eq_4, [J.g((L_GamePlayer.TITLE.get("sb0") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "sb0")), "r"), 5.0])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				J.fcall(ok_4, [J.mc_includes(J.fcall(renderAll_4, ["bestiary"]), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")), "in the bestiary once met"])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"), 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.fcall(ok_4, [(not J.mc_includes(J.fcall(renderAll_4, ["unmet"]), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))), "hidden before"])
			return J.fcall(J.get_global("steps"), [["a cleared gate very rarely holds its secret master instead of the boss; never before the first clear", _f95], ["slaying one pays four times, leaves two legendaries and a heart, and earns a hidden unique title", _f99]])
		J.fcall(test_4, ["Secrets: a cleared gate very rarely holds its secret master instead of the boss; never before the first clear (and 1 more)", _f94])
		var _f102 = func():
			var t_1 = J.fcall(foe_4, [{"hp": 10000.0}])
			J.fcall(arena_4, [[t_1], 3.0])
			J.fcall(fix_3, [0.5])
			var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__3 is Dictionary: P__3["mana"] = 200.0
			else: J.sk(P__3, "mana", 200.0)
			J.sk((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), "constitution", 300.0)
			if P__3 is Dictionary: P__3["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__3, "hp", L_GamePlayer.pMax())
			J.fcall(ok_4, [J.gt(L_GameData.pierceMul(L_GamePhasesTown.SIPHON_PIERCE), L_GameData.dmgMul()), "pierces armor"])
			L_GameRuns.act("siphon")
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0])
			if t_1 is Dictionary: t_1["hp"] = 2000.0
			else: J.sk(t_1, "hp", 2000.0)
			var before = (t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp"))
			var d_5 = J.m_round(((J.n(J.fcall(H_3, [(J.n(L_GamePlayer.pSiph()) * J.n(L_GameData.pierceMul(L_GamePhasesTown.SIPHON_PIERCE)))])) * 2.0) * (1.0 - J.n(L_GameData.foeRes(t_1, "shad")))))
			L_GameRuns.act("siphon")
			J.fcall(eq_4, [(J.n(before) - J.n((t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")))), d_5, "devours"])
			var _f103 = func(l_2 = null):
				return J.mc_test(_RE12, (l_2.get("m") if l_2 is Dictionary else J.g(l_2, "m")))
			J.fcall(ok_4, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f103)])
			var i_11 = 0.0
			var _first104 = true
			while true:
				if not _first104:
					i_11 = J.n(i_11) + 1.0
					pass
				_first104 = false
				if not (J.lt(i_11, 6.0)):
					break
				if P__3 is Dictionary: P__3["mana"] = 200.0
				else: J.sk(P__3, "mana", 200.0)
				L_GameRuns.act("siphon")
				pass
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), L_GamePhasesTown.SOUL_MAX, "capped"])
			var e_14 = J.fcall(foe_4, [{"elite": true, "hp": 1.0}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), e_14)
			if e_14 is Dictionary: e_14["hp"] = 0.0
			else: J.sk(e_14, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0, "an elite gives a Soul"])
		J.fcall(test_4, ["Siphon: pierces a quarter of armor, devours a foe below 30% HP for double, and harvests a Soul (up to five)", _f102])
		var _f105 = func():
			var _f106 = func():
				J.fcall(ok_4, [(not J.t(L_GamePhasesTown.chooseUlt("toll"))), "too low"])
				J.fcall(setLvl_3, [20.0])
				J.fcall(ok_4, [L_GamePhasesTown.chooseUlt("toll")])
				J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"), "toll"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "skills"
				else: J.sk(L_UiIcons.ui, "tab", "skills")
				var _t107 = J.mc_test(_RE13, J.fcall(renderAll_4, ["skills"]))
				J.fcall(ok_4, [(J.mc_test(_RE14, J.fcall(renderAll_4, ["skills2"])) if (_t107 is Array or _t107 is Dictionary or (_t107 and _t107 == _t107)) else _t107)])
				var a_3 = J.fcall(foe_4, [{"hp": 1000.0}])
				var b_6 = J.fcall(foe_4, [{"hp": 1000.0}])
				J.fcall(arena_4, [[a_3, b_6]])
				J.fcall(ok_4, [(not J.t(L_GamePhasesTown.canUlt())), "no Souls"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
				J.fcall(ok_4, [L_GamePhasesTown.canUlt()])
				J.fcall(ok_4, [J.mc_test(_RE15, J.fcall(renderAll_4, ["battle"]))])
				J.fcall(fix_3, [0.5])
				L_GameRuns.act("ult")
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 0.0])
				J.fcall(ok_4, [(J.lt((b_6.get("hp") if b_6 is Dictionary else J.g(b_6, "hp")), 1000.0) if J.t(J.lt((a_3.get("hp") if a_3 is Dictionary else J.g(a_3, "hp")), 1000.0)) else J.lt((a_3.get("hp") if a_3 is Dictionary else J.g(a_3, "hp")), 1000.0)), "every foe hit"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0, "uses the turn"])
				var _f108 = func(m_7 = null):
					return J.mc_test(_RE16, (m_7.get("t") if m_7 is Dictionary else J.g(m_7, "t")))
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f108)])
				var g_4 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 30.0, "ult": "bogus"}})
				J.fcall(eq_4, [J.has_key((g_4.get("player") if g_4 is Dictionary else J.g(g_4, "player")), "ult"), false])
				J.fcall(eq_4, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 30.0, "ult": "rise"}}), "player"), "ult"), "rise"])
			var _f109 = func():
				J.fcall(setLvl_3, [25.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				L_GamePhasesTown.chooseUlt("toll")
				var w = J.fcall(foe_4, [{"hp": 1000.0}])
				var bo = J.fcall(foe_4, [{"hp": 1000000.0, "boss": true}])
				J.fcall(arena_4, [[w, bo]])
				J.fcall(fix_3, [0.5])
				if w is Dictionary: w["hp"] = J.m_round((((J.n(L_GamePlayer.pSiph()) * 3.0) * J.n(L_GameData.pierceMul(1.0))) * 1.1))
				else: J.sk(w, "hp", J.m_round((((J.n(L_GamePlayer.pSiph()) * 3.0) * J.n(L_GameData.pierceMul(1.0))) * 1.1)))
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
				L_GamePhasesTown.useUlt(w)
				J.fcall(eq_4, [(w.get("hp") if w is Dictionary else J.g(w, "hp")), 0.0, "finished below 15%"])
				J.fcall(ok_4, [J.gt((bo.get("hp") if bo is Dictionary else J.g(bo, "hp")), 0.0), "bosses are spared the execute"])
				L_GameRuns.flee()
				L_GamePhasesTown.chooseUlt("rise")
				var m_8 = J.fcall(mkMinion_3, [{}])
				var n_5 = J.fcall(mkMinion_3, [{}])
				J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])]])
				if m_8 is Dictionary: m_8["hp"] = 0.0
				else: J.sk(m_8, "hp", 0.0)
				if n_5 is Dictionary: n_5["hp"] = 1.0
				else: J.sk(n_5, "hp", 1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
				L_GamePhasesTown.useUlt()
				J.fcall(eq_4, [(m_8.get("hp") if m_8 is Dictionary else J.g(m_8, "hp")), (m_8.get("maxHp") if m_8 is Dictionary else J.g(m_8, "maxHp")), "risen"])
				J.fcall(eq_4, [(n_5.get("hp") if n_5 is Dictionary else J.g(n_5, "hp")), (n_5.get("maxHp") if n_5 is Dictionary else J.g(n_5, "maxHp"))])
				J.fcall(ok_4, [(J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzyMul"), 1.5) if J.t(J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy"), 2.0)) else J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy"), 2.0))])
				L_GameRuns.flee()
				L_GamePhasesTown.chooseUlt("prison")
				var f1 = J.fcall(foe_4, [{"hp": 1000000.0}])
				var f2 = J.fcall(foe_4, [{"hp": 1000000.0, "boss": true, "charging": true, "abil": "decree", "move": "decree"}])
				J.fcall(arena_4, [[f1, f2]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", L_GamePhasesTown.SOUL_MAX)
				L_GamePhasesTown.useUlt()
				J.fcall(eq_4, [(f1.get("stun") if f1 is Dictionary else J.g(f1, "stun")), 2.0])
				J.fcall(eq_4, [(f2.get("stun") if f2 is Dictionary else J.g(f2, "stun")), 1.0])
				J.fcall(eq_4, [J.g((f1.get("curse") if f1 is Dictionary else J.g(f1, "curse")), "mul"), 1.3])
			return J.fcall(J.get_global("steps"), [["open at level 20, chosen in town, cost five Souls and use the turn", _f106], ["Death's Toll finishes the weak, Resurrection raises the fallen, Soul Prison freezes and curses", _f109]])
		J.fcall(test_4, ["Ultimates: open at level 20, chosen in town, cost five Souls and use the turn (and 1 more)", _f105])
		var _f110 = func():
			J.fcall(ok_4, [(not J.t(L_GamePantheon.swear("hon"))), "too low"])
			J.fcall(setLvl_3, [8.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			J.fcall(ok_4, [(not J.t(L_GamePantheon.swear("hon"))), "two clears"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 2.0, 1.0)
			var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var hp = L_GamePlayer.pMax()
			J.fcall(ok_4, [L_GamePantheon.swear("hon")])
			J.fcall(eq_4, [L_GamePantheon.faithOf(), "hon"])
			J.fcall(ok_4, [(not J.t(L_GamePantheon.swear("dis"))), "one oath at a time"])
			J.fcall(eq_4, [L_GamePantheon.faithRank(), 0.0])
			J.fcall(eq_4, [L_GamePlayer.pMax(), hp, "rank 0 gives nothing"])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", L_GamePantheon.DEV_STEP)
			J.fcall(eq_4, [L_GamePantheon.faithRank(), 1.0])
			J.fcall(eq_4, [J.g(L_GamePantheon.faithBuff("hon"), "healp"), 15.0])
			J.sk((P__4.get("stats") if P__4 is Dictionary else J.g(P__4, "stats")), "constitution", 300.0)
			J.fcall(arena_4, [[J.fcall(foe_4, [])]])
			if P__4 is Dictionary: P__4["hp"] = 10.0
			else: J.sk(P__4, "hp", 10.0)
			J.fcall(eq_4, [L_GameRuns.healAlly(P__4, 100.0), J.m_round((100.0 * (1.0 + J.div(J.n(J.add(15.0, L_GamePlayer.conHeal())), 100.0)))), "heals 15% more (on top of Constitution)"])
			L_GameRuns.flee()
			var hp1 = L_GamePlayer.pMax()
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (2.0 * J.n(L_GamePantheon.DEV_STEP)))
			J.fcall(ok_4, [(J.m_abs((J.n(L_GamePlayer.pMax()) - (J.n(hp1) * 1.08))) <= 2.0), "+8% max HP at rank 2"])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (99.0 * J.n(L_GamePantheon.DEV_STEP)))
			J.fcall(eq_4, [L_GamePantheon.faithRank(), L_GamePantheon.DEV_RANKS, "five ranks at most"])
			J.sk_acc(L_GameData.S, "gold", 0.0)
			J.fcall(ok_4, [(not J.t(L_GamePantheon.renounce())), "costs gold"])
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			J.fcall(ok_4, [L_GamePantheon.renounce()])
			J.fcall(eq_4, [L_GamePantheon.faithOf(), null])
			J.fcall(eq_4, [J.g(L_GameData.S, "gold"), (10000.0 - J.n(L_GamePantheon.renounceCost()))])
			J.fcall(ok_4, [L_GamePantheon.swear("dis")])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (4.0 * J.n(L_GamePantheon.DEV_STEP)))
			J.fcall(eq_4, [L_GamePantheon.faithB("dmgp"), 20.0])
			J.fcall(eq_4, [L_GamePantheon.faithB("hpp"), (-10.0)])
			J.fcall(eq_4, [L_GamePantheon.faithB("goldp"), 15.0])
			if P__4 is Dictionary: P__4["hp"] = J.m_min_v([(P__4.get("hp") if P__4 is Dictionary else J.g(P__4, "hp")), L_GamePlayer.pMax()])
			else: J.sk(P__4, "hp", J.m_min_v([(P__4.get("hp") if P__4 is Dictionary else J.g(P__4, "hp")), L_GamePlayer.pMax()]))
			J.fcall(invariants_3, ["faith"])
		J.fcall(test_4, ["Faith: an oath from level 8, one god at a time; devotion ranks open boons (Morrow: healing, then HP)", _f110])
		var _f111 = func():
			J.fcall(setLvl_3, [8.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "pantheon"
			else: J.sk(L_UiIcons.ui, "tab", "pantheon")
			var h_5 = [null]
			h_5[0] = J.fcall(renderAll_4, ["shrine"])
			J.fcall(ok_4, [J.mc_test(_RE17, h_5[0])])
			var _f112 = func(k_3 = null):
				return J.fcall(ok_4, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"swear\" data-k=\"" + J.s(k_3)) + "\"")]), h_5[0]), k_3])
			J.mc_forEach(L_GamePantheon.GODS, _f112)
			J.fcall(ok_4, [J.mc_includes(h_5[0], J.g((L_GamePantheon.FAITH.get("ulm") if L_GamePantheon.FAITH is Dictionary else J.g(L_GamePantheon.FAITH, "ulm")), "vow"))])
			J.mcall(L_UiInput.ACTIONS, "swear", ["dis"])
			J.fcall(eq_4, [L_GamePantheon.faithOf(), null, "asks first"])
			J.mcall(L_UiInput.ACTIONS, "swear", ["dis"])
			J.fcall(eq_4, [L_GamePantheon.faithOf(), "dis"])
			h_5[0] = J.fcall(renderAll_4, ["sworn"])
			var _t113 = J.mc_test(_RE18, h_5[0])
			var _t114 = (J.mc_test(_RE19, h_5[0]) if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else _t113)
			J.fcall(ok_4, [(J.mc_test(_RE20, h_5[0]) if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114)])
			J.fcall(eq_4, [L_GamePlayer.buffTxt({"drp": (-3.0)}), "+3% Damage taken"])
			J.fcall(eq_4, [L_GamePlayer.buffTxt({"drp": 3.0}), "&minus;3% Damage taken"])
			var _f115 = func(t_2 = null):
				return J.eq((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")), "faith")
			J.fcall(ok_4, [J.mc_includes(J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f115), "m"), "Pantheon"), "tip names the Pantheon"])
			var g_5 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 9.0}, "faith": {"id": "nope", "day": 1.0}})
			J.fcall(eq_4, [J.has_key(g_5, "faith"), false])
			J.fcall(eq_4, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 9.0}, "faith": {"id": "hon", "day": 3.0}}), "faith"), "id"), "hon"])
			J.fcall(eq_4, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "day": 40.0, "player": {"lvl": 9.0}, "faith": {"id": "hon", "day": 3.0}}), "faith"), "dev"), (4.0 * J.n(L_GamePantheon.DEV_STEP)), "25+ days: rank 4"])
			J.fcall(eq_4, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "day": 20.0, "player": {"lvl": 9.0}, "faith": {"id": "dis", "day": 3.0}}), "faith"), "dev"), (2.0 * J.n(L_GamePantheon.DEV_STEP)), "10+ days: rank 2"])
			J.fcall(eq_4, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "day": 20.0, "player": {"lvl": 9.0}, "faith": {"id": "vesh", "day": 3.0, "dev": 150.0, "vb": 2.0}}), "faith"), "dev"), 150.0])
		J.fcall(test_4, ["Faith: the Pantheon on the Town tab, five gods with vows and boons; saves keep only a real oath and old oaths convert", _f111])
		var _f116 = func():
			var _f117 = func(D_ = null):
				return J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)
			var _f118 = func(x_5 = null):
				return (x_5.get("name") if x_5 is Dictionary else J.g(x_5, "name"))
			var bosses = J.mc_concat(J.mc_map(L_GameData.DUNGEONS, _f117), L_GameData.TW_BOSS, J.mc_map(L_GameData.SECRET, _f118))
			var _f119 = func(n_6 = null):
				J.fcall(ok_4, [(J.gi(L_Scenes.MODES, J.gi(J.gi(L_Scenes.BOSS_THEME, n_6), 1.0)) if J.t(J.gi(L_Scenes.BOSS_THEME, n_6)) else J.gi(L_Scenes.BOSS_THEME, n_6)), (J.s(n_6) + " theme")])
				J.fcall(ok_4, [(J.mc_includes(["rays", "rings", "drip", "mist"], J.gi(J.gi(L_Scenes.BOSS_LOOK, n_6), 2.0)) if J.t(J.gi(L_Scenes.BOSS_LOOK, n_6)) else J.gi(L_Scenes.BOSS_LOOK, n_6)), (J.s(n_6) + " look")])
			J.mc_forEach(bosses, _f119)
			var _f120 = func(n_7 = null):
				return J.mc_join(J.gi(L_Scenes.BOSS_THEME, n_7))
			J.fcall(eq_4, [J.g(J.new_obj("Set", [J.mc_map(bosses, _f120)]), "size"), (float(bosses.size()) if bosses is Array else J.length_(bosses)), "no two themes alike"])
			var _f121 = func(h_6 = null):
				var r_17 = J.div(J.parse_int(J.mc_slice(h_6, 1.0, 3.0), 16.0), 255.0)
				var g_6 = J.div(J.parse_int(J.mc_slice(h_6, 3.0, 5.0), 16.0), 255.0)
				var b_7 = J.div(J.parse_int(J.mc_slice(h_6, 5.0, 7.0), 16.0), 255.0)
				var mx = J.m_max_v([r_17, g_6, b_7])
				var mn = J.m_min_v([r_17, g_6, b_7])
				var d_6 = (J.n(mx) - J.n(mn))
				if J.lt(d_6, 0.08):
					return (-1.0)
				var x_6 = (J.mod(J.div((J.n(g_6) - J.n(b_7)), J.n(d_6)), 6.0) if J.eq(mx, r_17) else ((J.div((J.n(b_7) - J.n(r_17)), J.n(d_6)) + 2.0) if J.eq(mx, g_6) else (J.div((J.n(r_17) - J.n(g_6)), J.n(d_6)) + 4.0)))
				return J.mod(((J.n(x_6) * 60.0) + 360.0), 360.0)
			var hue = _f121
			var _f122 = func(n_8 = null):
				var _f123 = func(c_3 = null):
					var h_7 = J.fcall(hue, [c_3])
					J.fcall(ok_4, [((J.lt(h_7, 0.0) if J.t(J.lt(h_7, 0.0)) else J.lt(h_7, 190.0)) if J.t((J.lt(h_7, 0.0) if J.t(J.lt(h_7, 0.0)) else J.lt(h_7, 190.0))) else J.gt(h_7, 320.0)), (((J.s(n_8) + " colour ") + J.s(c_3)) + " is blue or purple")])
				return J.mc_forEach(J.mc_slice(J.gi(L_Scenes.BOSS_LOOK, n_8), 0.0, 2.0), _f123)
			J.mc_forEach(bosses, _f122)
			J.fcall(arena_4, [[J.fcall(foe_4, [])]])
			J.fcall(eq_4, [L_Scenes.musicScene(), "g0"])
			L_GameRuns.flee()
			var b_8 = J.fcall(bossFight_3, [2.0])
			J.fcall(eq_4, [L_Scenes.musicScene(), "boss:The Ember Knight"])
			J.fcall(eq_4, [J.g(J.fcall(L_Scenes.sceneOf, [L_Scenes.musicScene()]), "mode"), "hm"])
			if b_8 is Dictionary: b_8["hp"] = 0.0
			else: J.sk(b_8, "hp", 0.0)
			J.fcall(ok_4, [J.mc_test(_RE21, L_Scenes.musicScene())])
			var _f124 = func(k_4 = null):
				return J.fcall(ok_4, [J.gi(L_Scenes.MODES, J.g(J.gi(L_Scenes.THEMES, k_4), "mode")), k_4])
			J.mc_forEach(J.call_static("Object", "keys", [L_Scenes.THEMES]), _f124)
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["on"] = false
			else: J.sk(L_Scenes.MUSIC, "on", false)
			L_Scenes.music()
		J.fcall(test_4, ["Music and looks: every boss (secret ones too) has its own theme and background, with no blue or purple", _f116])
		var _f125 = func():
			J.fcall(setLvl_3, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
			else: J.sk(L_GameData.S, "kills", {})
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {}
			else: J.sk(L_GameData.S, "heatMax", {})
			if L_GameData.S is Dictionary: L_GameData.S["rec"] = {}
			else: J.sk(L_GameData.S, "rec", {})
			var g_7 = L_UiValley.gateHTML(0.0)
			var _t126 = J.mc_test(_RE22, g_7)
			var _t127 = ((not J.mc_includes(g_7, "gate-mark")) if (_t126 is Array or _t126 is Dictionary or (_t126 and _t126 == _t126)) else _t126)
			J.fcall(ok_4, [((not J.mc_includes(g_7, "The Rat King")) if (_t127 is Array or _t127 is Dictionary or (_t127 and _t127 == _t127)) else _t127), "boss unknown: no name, no painting"])
			var _t128 = J.mc_test(_RE23, L_UiValley.gateDetHTML(0.0))
			J.fcall(ok_4, [((not J.mc_includes(L_UiValley.gateDetHTML(0.0), "The Rat King")) if (_t128 is Array or _t128 is Dictionary or (_t128 and _t128 == _t128)) else _t128)])
			J.fcall(ok_4, [(not J.mc_test(_RE24, g_7))])
			J.fcall(eq_4, [J.mc_join(L_UiPanels.gateStars(0.0)), "false,false,false,false"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Rat King", 1.0)
			g_7 = L_UiValley.gateHTML(0.0)
			var _t129 = J.mc_includes(g_7, "gate-mark")
			J.fcall(ok_4, [(J.mc_includes(g_7, "Boss: <b>The Rat King</b>") if (_t129 is Array or _t129 is Dictionary or (_t129 and _t129 == _t129)) else _t129), "met"])
			J.fcall(ok_4, [J.mc_includes(L_UiValley.gateDetHTML(0.0), "Met, not yet beaten")])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"0": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["rec"] = {"fast": {"0": {"t": 14.0, "day": 3.0, "heat": 1.0}}}
			else: J.sk(L_GameData.S, "rec", {"fast": {"0": {"t": 14.0, "day": 3.0, "heat": 1.0}}})
			J.fcall(eq_4, [J.mc_join(L_UiPanels.gateStars(0.0)), "true,true,true,false"])
			g_7 = L_UiValley.gateHTML(0.0)
			var _t130 = J.mc_match(g_7, J.re("class=\"g-star h\\d on\"", "g"))
			J.fcall(eq_4, [J.length_((_t130 if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else [])), 3.0, "three of four stars"])
			J.fcall(ok_4, [J.mc_includes(g_7, "Best 14 turns"), "best run"])
			J.fcall(ok_4, [J.mc_test(_RE25, L_UiValley.gateDetHTML(0.0))])
			var _t131 = J.mc_includes(L_UiValley.gateDetHTML(0.0), (("0/" + J.s((J.length_(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs")) + 1.0))) + " foes"))
			J.fcall(ok_4, [(J.mc_test(_RE26, L_UiValley.gateDetHTML(0.0)) if (_t131 is Array or _t131 is Dictionary or (_t131 and _t131 == _t131)) else _t131)])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", L_GameData.KNOW_AT)
			var _t132 = J.mc_includes(L_UiValley.gateDetHTML(0.0), (("1/" + J.s((J.length_(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs")) + 1.0))) + " foes"))
			J.fcall(ok_4, [(J.mc_includes(L_UiValley.gateDetHTML(0.0), "Common 78%") if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else _t132), "studied foes reveal the tier mix"])
			var _t133 = (not J.t(L_UiPanels.bossMet(1.0)))
			J.fcall(ok_4, [(J.mc_test(_RE22, L_UiValley.gateHTML(1.0)) if (_t133 is Array or _t133 is Dictionary or (_t133 and _t133 == _t133)) else _t133), "another gate stays hidden"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_8 = J.fcall(renderAll_4, ["cards"])
			J.fcall(ok_4, [(not J.mc_test(_RE27, h_8))])
			J.mcall(L_UiInput.ACTIONS, "gdet", ["0"])
			h_8 = J.fcall(renderAll_4, ["details"])
			var _t134 = J.mc_test(_RE27, h_8)
			J.fcall(ok_4, [(J.mc_test(_RE28, h_8) if (_t134 is Array or _t134 is Dictionary or (_t134 and _t134 == _t134)) else _t134)])
			J.mcall(L_UiInput.ACTIONS, "gdet", ["0"])
			J.fcall(eq_4, [(L_UiIcons.ui.get("gdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gdet")), null])
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "volatile"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "volatile"})
			J.fcall(ok_4, [J.mc_test(_RE29, L_UiValley.gateHTML(0.0)), "curse banner"])
			var _t135 = J.mc_test(_RE30, g_7)
			J.fcall(ok_4, [(J.mc_test(_RE31, g_7) if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else _t135), "a tile: the painted place and the boss portrait, hidden from screen readers"])
			var _t136 = J.mc_test(_RE32, L_UiValley.gateHTML(1.0))
			J.fcall(ok_4, [((not J.mc_test(_RE33, L_UiValley.gateHTML(1.0))) if (_t136 is Array or _t136 is Dictionary or (_t136 and _t136 == _t136)) else _t136), "an open gate with its boss unmet: the hooded shape"])
			J.fcall(setLvl_3, [1.0])
			var _t137 = J.mc_test(_RE33, L_UiValley.gateHTML(5.0))
			var _t138 = (J.mc_includes(L_UiValley.gateHTML(5.0), ("Sealed &middot; Lv " + J.s(J.g((L_GameData.RK[5] if L_GameData.RK is Array and L_GameData.RK.size() > 5 else J.gi(L_GameData.RK, 5.0)), "unlock")))) if (_t137 is Array or _t137 is Dictionary or (_t137 and _t137 == _t137)) else _t137)
			J.fcall(ok_4, [(J.mc_test(_RE34, L_UiValley.gateHTML(5.0)) if (_t138 is Array or _t138 is Dictionary or (_t138 and _t138 == _t138)) else _t138), "a sealed gate: chains, its level, Enter disabled"])
			J.fcall(setLvl_3, [10.0])
			var _t139 = J.mc_match(L_UiValley.heatHTML(0.0), J.re("<i class=\"hm h(\\d)\"", "g"))
			J.fcall(eq_4, [J.length_((_t139 if (_t139 is Array or _t139 is Dictionary or (_t139 and _t139 == _t139)) else [])), (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)), "a skull mark on every difficulty chip"])
			J.fcall(ok_4, [J.mc_includes(L_UiValley.heatHTML(0.0), (("<i class=\"hm h3\" aria-hidden=\"true\">" + J.mc_repeat(L_UiPanels.HEAT_SKULL, 4.0)) + "</i>")), "four on Nightmare"])
			J.fcall(eq_4, [L_UiView.trText("Best 14 turns"), "En iyi 14 tur"])
			J.fcall(eq_4, [L_UiView.trText("1/4 foes"), "1/4 düşman"])
			J.fcall(eq_4, [L_UiView.trText("Met, not yet beaten"), "Karşılaşıldı, henüz yenilmedi"])
		J.fcall(test_4, ["Gates: a card shows clears by difficulty, the best run, study and rewards, and keeps the boss hidden until met", _f125])
		var _f140 = func():
			var _f141 = func():
				J.fcall(setLvl_3, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"2": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"2": 3.0})
				J.fcall(arena_4, [[J.fcall(foe_4, [])], 2.0])
				J.fcall(near_4, [L_GameGateRules.eliteChance(), 0.1, 1.0e-9])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 1.0)
				J.fcall(near_4, [L_GameGateRules.eliteChance(), 0.2, 1.0e-9])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "bloodmoon"}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "bloodmoon"})
				J.fcall(near_4, [L_GameGateRules.eliteChance(), 0.4, 1.0e-9])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
				J.fcall(fix_3, [0.15])
				var e_15 = L_GameRuns.makeEnemy(2.0, 20.0, false)
				J.fcall(ok_4, [((e_15.get("hx") if e_15 is Dictionary else J.g(e_15, "hx")) if J.t((e_15.get("elite") if e_15 is Dictionary else J.g(e_15, "elite"))) else (e_15.get("elite") if e_15 is Dictionary else J.g(e_15, "elite"))), "an elite of the rule"])
				J.fcall(fix_3, [0.05])
				e_15 = L_GameRuns.makeEnemy(2.0, 20.0, false)
				J.fcall(ok_4, [((not J.t((e_15.get("hx") if e_15 is Dictionary else J.g(e_15, "hx")))) if J.t((e_15.get("elite") if e_15 is Dictionary else J.g(e_15, "elite"))) else (e_15.get("elite") if e_15 is Dictionary else J.g(e_15, "elite"))), "an elite of the normal roll"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 0.0)
				J.fcall(fix_3, [0.15])
				J.fcall(ok_4, [(not J.t(J.g(L_GameRuns.makeEnemy(2.0, 20.0, false), "elite"))), "Normal: no elite"])
				var _f142 = func(t_3 = null):
					var _f143 = func(r_18 = null):
						return J.eq((r_18.get("id") if r_18 is Dictionary else J.g(r_18, "id")), "u2")
					return J.g(J.mc_find(t_3, _f143), "p")
				var uq = _f142
				J.fcall(near_4, [J.fcall(uq, [L_GameData.tableFor(2.0, "striker", false, true, null, true)]), J.fcall(uq, [L_GameData.tableFor(2.0, "striker", false, false)]), 1.0e-12, "ordinary unique odds"])
				J.fcall(ok_4, [J.gt(J.fcall(uq, [L_GameData.tableFor(2.0, "striker", false, true)]), J.fcall(uq, [L_GameData.tableFor(2.0, "striker", false, true, null, true)])), "a rolled elite keeps elite odds"])
			var _f144 = func():
				J.fcall(setLvl_3, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"2": 3.0}
				else: J.sk(L_GameData.S, "heatMax", {"2": 3.0})
				J.fcall(ok_4, [L_GameGateRules.setHeat(2.0, 2.0)])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				J.fcall(seed__4, [31.0])
				L_GameRuns.startRun(2.0)
				var _f145 = func(e_16 = null):
					J.fcall(eq_4, [(not not (J.t((e_16.get("aff") if e_16 is Dictionary else J.g(e_16, "aff"))) and J.t(J.length_((e_16.get("aff") if e_16 is Dictionary else J.g(e_16, "aff")))))), ((e_16.get("elite") if e_16 is Dictionary else J.g(e_16, "elite")) if J.t((e_16.get("elite") if e_16 is Dictionary else J.g(e_16, "elite"))) else J.eq(L_GameGateRules.rowOf(e_16), "f")), (((J.s((e_16.get("name") if e_16 is Dictionary else J.g(e_16, "name"))) + " (") + J.s((e_16.get("role") if e_16 is Dictionary else J.g(e_16, "role")))) + ")")])
					if (not J.t((e_16.get("elite") if e_16 is Dictionary else J.g(e_16, "elite"))) and J.t((e_16.get("aff") if e_16 is Dictionary else J.g(e_16, "aff")))):
						J.fcall(eq_4, [J.length_((e_16.get("aff") if e_16 is Dictionary else J.g(e_16, "aff"))), 1.0])
						pass
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f145)
				var b_9 = J.fcall(bossFight_3, [0.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 1.0)
				if b_9 is Dictionary: b_9["hp"] = (J.n((b_9.get("maxHp") if b_9 is Dictionary else J.g(b_9, "maxHp"))) * 0.6)
				else: J.sk(b_9, "hp", (J.n((b_9.get("maxHp") if b_9 is Dictionary else J.g(b_9, "maxHp"))) * 0.6))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_4, [(not J.t((b_9.get("phase2") if b_9 is Dictionary else J.g(b_9, "phase2")))), "Hard: still 50%"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat", 2.0)
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_4, [(b_9.get("phase2") if b_9 is Dictionary else J.g(b_9, "phase2")), "Brutal: 65%, the Rat King too"])
			return J.fcall(J.get_global("steps"), [["Hard doubles elites (stacking with the Blood Moon); the extra elites carry the unique at ordinary odds", _f141], ["Brutal puts an affix on every front-row foe without elite stats and moves the second phase to 65%", _f144]])
		J.fcall(test_4, ["Difficulty rules: Hard doubles elites (stacking with the Blood Moon); the extra elites carry the unique at ordinary odds (and 1 more)", _f140])
		var _f146 = func():
			J.fcall(setLvl_3, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"2": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"2": 3.0}
			else: J.sk(L_GameData.S, "heatMax", {"2": 3.0})
			J.fcall(ok_4, [L_GameGateRules.setHeat(2.0, 3.0)])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			J.fcall(fix_3, [0.99])
			L_GameRuns.startRun(2.0)
			var _f147 = func(e_17 = null):
				return (e_17.get("elite") if e_17 is Dictionary else J.g(e_17, "elite"))
			var L__2 = J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f147)
			J.fcall(eq_4, [(float(L__2.size()) if L__2 is Array else J.length_(L__2)), 1.0, "one made elite"])
			J.fcall(ok_4, [((not J.eq(J.g((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "name"), J.g((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "base"))) if J.t(J.g((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "hx")) else J.g((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "hx"))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			L_GameRuns.spawnRoom()
			var _f148 = func(e_18 = null):
				return (e_18.get("boss") if e_18 is Dictionary else J.g(e_18, "boss"))
			J.fcall(ok_4, [J.g(J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f148), "phase2"), "the boss starts in phase 2"])
			var _f149 = func(e_19 = null):
				return (e_19.get("elite") if e_19 is Dictionary else J.g(e_19, "elite"))
			J.fcall(ok_4, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f149)])
			L_GameRuns.flee()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gdet"] = 2.0
			else: J.sk(L_UiIcons.ui, "gdet", 2.0)
			var h_9 = J.fcall(renderAll_4, ["rules"])
			J.fcall(ok_4, [J.mc_includes(h_9, (("title=\"" + J.mc_join(L_GameGateRules.heatRules(3.0), " ")) + "\"")), "chip tooltip"])
			var _t150 = J.mc_includes(h_9, "class=\"g-rules\"")
			J.fcall(ok_4, [(J.mc_includes(h_9, J.g((L_GameGateRules.HEAT[3] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 3 else J.gi(L_GameGateRules.HEAT, 3.0)), "rule")) if (_t150 is Array or _t150 is Dictionary or (_t150 and _t150 == _t150)) else _t150), "Details"])
			var cx = L_UiCodex.codexSection("gates")
			var _f151 = func(x_7 = null):
				return J.fcall(ok_4, [J.mc_includes(cx, (x_7.get("rule") if x_7 is Dictionary else J.g(x_7, "rule")))])
			J.mc_forEach(J.mc_slice(L_GameGateRules.HEAT, 1.0), _f151)
			var _f152 = func(x_8 = null):
				return (x_8.get("rule") if x_8 is Dictionary else J.g(x_8, "rule"))
			var _f153 = func(t_4 = null):
				return J.fcall(ok_4, [(not J.eq(L_UiView.trText(t_4), t_4)), ("untranslated: " + J.s(t_4))])
			J.mc_forEach(J.mc_concat(J.mc_map(J.mc_slice(L_GameGateRules.HEAT, 1.0), _f152), ["Rules", J.mc_join(L_GameGateRules.heatRules(3.0), " "), "Each harder difficulty also adds a rule and keeps the rules below it. Elites the rules add drop as elites, but carry the gate's unique only at an ordinary foe's odds."]), _f153)
		J.fcall(test_4, ["Difficulty rules: Nightmare puts an elite in every room and starts bosses in their second phase; all of it is shown, in Turkish too", _f146])
		var _f154 = func():
			J.fcall(fresh_4, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"0": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null})
			L_GameGateRules.setHeat(0.0, 3.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(fix_3, [0.5])
			L_GameRuns.startRun(0.0)
			var room_1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			var b_10 = L_GameRuns.makeEnemy(0.0, J.add((room_1.get("lvl") if room_1 is Dictionary else J.g(room_1, "lvl")), 2.0), true)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [room_1, b_10])
			var a_4 = L_GameGateRules.summonAdd(b_10)
			J.fcall(eq_4, [(a_4.get("base") if a_4 is Dictionary else J.g(a_4, "base")), (room_1.get("base") if room_1 is Dictionary else J.g(room_1, "base"))])
			J.fcall(eq_4, [(a_4.get("lvl") if a_4 is Dictionary else J.g(a_4, "lvl")), (room_1.get("lvl") if room_1 is Dictionary else J.g(room_1, "lvl"))])
			J.fcall(eq_4, [(a_4.get("maxHp") if a_4 is Dictionary else J.g(a_4, "maxHp")), (room_1.get("maxHp") if room_1 is Dictionary else J.g(room_1, "maxHp")), "Nightmare scales the add like the room"])
			var _f155 = func(what = null):
				var room_2 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
				var b_11 = L_GameRuns.makeEnemy(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), J.add((room_2.get("lvl") if room_2 is Dictionary else J.g(room_2, "lvl")), 2.0), true)
				if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift")):
					L_GameSkillsMarket.riftScale([b_11])
					pass
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [room_2, b_11])
				var a_5 = L_GameGateRules.summonAdd(b_11)
				J.fcall(eq_4, [(a_5.get("base") if a_5 is Dictionary else J.g(a_5, "base")), (room_2.get("base") if room_2 is Dictionary else J.g(room_2, "base")), (J.s(what) + ": the room's own roster")])
				J.fcall(eq_4, [(a_5.get("lvl") if a_5 is Dictionary else J.g(a_5, "lvl")), (room_2.get("lvl") if room_2 is Dictionary else J.g(room_2, "lvl")), what])
				J.fcall(eq_4, [(a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp")), (room_2.get("maxHp") if room_2 is Dictionary else J.g(room_2, "maxHp")), (J.s(what) + " scales the add like the room")])
				J.fcall(eq_4, [(a_5.get("atk") if a_5 is Dictionary else J.g(a_5, "atk")), (room_2.get("atk") if room_2 is Dictionary else J.g(room_2, "atk")), what])
			var same = _f155
			J.fcall(fresh_4, [])
			J.fcall(setLvl_3, [60.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(fix_3, [0.5])
			L_GameRuns.startRun(0.0)
			J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod"), "fury"])
			J.fcall(ok_4, [J.gt(L_GameGateRules.curseRise(0.0), 0.0)])
			J.fcall(same, ["a cursed gate"])
			J.fcall(fresh_4, [])
			J.fcall(setLvl_3, [45.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 2.0}
			else: J.sk(L_GameData.S, "rift", {"best": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(fix_3, [0.5])
			J.fcall(ok_4, [L_GameSkillsMarket.startRift(3.0)])
			J.fcall(ok_4, [J.lt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), 5.0), "a Rift over a lower gate"])
			J.fcall(same, ["the Rift"])
		J.fcall(test_4, ["Difficulty: adds a boss calls in are as strong as the room around them (Hard and up, curses, the Rift)", _f154])
	J.fcall(_f86, [])
	var _f156 = func():
		var _d157 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d157.get("test") if _d157 is Dictionary else J.g(_d157, "test"))
		var ok_5 = (_d157.get("ok") if _d157 is Dictionary else J.g(_d157, "ok"))
		var eq_5 = (_d157.get("eq") if _d157 is Dictionary else J.g(_d157, "eq"))
		var near_5 = (_d157.get("near") if _d157 is Dictionary else J.g(_d157, "near"))
		var seed__5 = (_d157.get("seed") if _d157 is Dictionary else J.g(_d157, "seed"))
		var seq_4 = (_d157.get("seq") if _d157 is Dictionary else J.g(_d157, "seq"))
		var fix_4 = (_d157.get("fix") if _d157 is Dictionary else J.g(_d157, "fix"))
		var setLvl_4 = (_d157.get("setLvl") if _d157 is Dictionary else J.g(_d157, "setLvl"))
		var foe_5 = (_d157.get("foe") if _d157 is Dictionary else J.g(_d157, "foe"))
		var arena_5 = (_d157.get("arena") if _d157 is Dictionary else J.g(_d157, "arena"))
		var renderAll_5 = (_d157.get("renderAll") if _d157 is Dictionary else J.g(_d157, "renderAll"))
		var _wonRoom_4 = (_d157.get("wonRoom") if _d157 is Dictionary else J.g(_d157, "wonRoom"))
		var cdx_4 = (_d157.get("cdx") if _d157 is Dictionary else J.g(_d157, "cdx"))
		var _f158 = func():
			var _f159 = func():
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = null
				else: J.sk(L_GameData.S, "omen", null)
				J.del(L_GameData.S, "omen")
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
				J.fcall(fix_4, [0.0])
				J.fcall(eq_5, [L_GameGateRules.omen(), null, "no omens before a clear"])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = null
				else: J.sk(L_GameData.S, "omen", null)
				J.del(L_GameData.S, "omen")
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				J.fcall(fix_4, [0.9])
				J.fcall(eq_5, [L_GameGateRules.omen(), null])
				var _o160 = L_GameData.S
				var _t161 = J.n((_o160.get("day") if _o160 is Dictionary else J.g(_o160, "day")))
				if _o160 is Dictionary: _o160["day"] = _t161 + 1.0
				else: J.sk(_o160, "day", _t161 + 1.0)
				J.fcall(fix_4, [0.1])
				J.fcall(ok_5, [J.gi(L_GameGateRules.OMENS, L_GameGateRules.omen()), "an omen"])
				var id_1 = L_GameGateRules.omen()
				J.fcall(fix_4, [0.99])
				J.fcall(eq_5, [L_GameGateRules.omen(), id_1, "it lasts the day"])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "bloodmoon"}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "bloodmoon"})
				J.fcall(eq_5, [L_GameGateRules.eliteChance(), 0.2])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				J.fcall(eq_5, [L_GameGateRules.eliteChance(), 0.1])
				J.fcall(setLvl_4, [20.0])
				var c_4 = {"rankI": 0.0, "lvl": 1.0, "boss": false, "elite": false}
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 0.0)
				var r0 = L_GameRuns.raiseChance(c_4)
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "paletide")
				J.fcall(eq_5, [L_GameRuns.raiseChance(c_4), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(r0, L_GameGateRules.OMEN_RAISE)])])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				var b_12 = J.fcall(foe_5, [{"boss": true, "lvl": 10.0}])
				var x0_2 = L_GameRuns.killXp(b_12)
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "ashfall")
				J.fcall(ok_5, [(J.m_abs((J.n(L_GameRuns.killXp(b_12)) - (J.n(x0_2) * J.n(L_GameGateRules.OMEN_BOSS_XP)))) <= 1.0), "bosses pay more"])
				J.fcall(eq_5, [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "omen": {"day": 3.0, "id": "bogus"}}), "omen"), null])
				J.fcall(eq_5, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "omen": {"day": 3.0, "id": "ashfall"}}), "omen"), "id"), "ashfall"])
			var _f162 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"})
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_5, [J.mc_test(_RE35, J.fcall(renderAll_5, ["gates omen"]))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
				else: J.sk(L_UiIcons.ui, "tab", "codex")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "omens"
				else: J.sk(L_UiIcons.ui, "cx", "omens")
				var h_10 = J.fcall(renderAll_5, ["cx omens"])
				var _t163 = J.mc_includes(h_10, "Blood Moon")
				var _t164 = (J.mc_includes(h_10, "Ashfall") if (_t163 is Array or _t163 is Dictionary or (_t163 and _t163 == _t163)) else _t163)
				J.fcall(ok_5, [(J.mc_test(_RE36, h_10) if (_t164 is Array or _t164 is Dictionary or (_t164 and _t164 == _t164)) else _t164)])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_5, [(not J.mc_includes(J.fcall(renderAll_5, ["no omen"]), "omen-line"))])
			return J.fcall(J.get_global("steps"), [["none before a first clear; a quarter of dawns after; each one does what it says", _f159], ["shown above the gates and in the Codex", _f162]])
		J.fcall(test_5, ["Omens: none before a first clear; a quarter of dawns after; each one does what it says; shown above the gates and in the Codex", _f158])
		var _f165 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "basics"
			else: J.sk(L_UiIcons.ui, "cx", "basics")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "lifedrain"
			else: J.sk(L_UiIcons.ui, "cxq", "lifedrain")
			var h_11 = J.fcall(renderAll_5, ["search"])
			var _t166 = J.mc_test(_RE37, h_11)
			var _t167 = (J.mc_includes(h_11, "Unique powers") if (_t166 is Array or _t166 is Dictionary or (_t166 and _t166 == _t166)) else _t166)
			J.fcall(ok_5, [(J.mc_includes(h_11, "Lifedrain") if (_t167 is Array or _t167 is Dictionary or (_t167 and _t167 == _t167)) else _t167), "finds the unique power"])
			J.fcall(ok_5, [(not J.mc_includes(h_11, "cx-nav")), "pages hidden while searching"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "zzqx"
			else: J.sk(L_UiIcons.ui, "cxq", "zzqx")
			h_11 = J.fcall(renderAll_5, ["none"])
			J.fcall(ok_5, [J.mc_test(_RE38, h_11)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "a"
			else: J.sk(L_UiIcons.ui, "cxq", "a")
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_5, ["short"]), "cx-nav"), "one letter is not a search"])
			J.mcall(L_UiInput.ACTIONS, "cxclear", [])
			J.fcall(eq_5, [(L_UiIcons.ui.get("cxq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxq")), ""])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = "<b>\""
			else: J.sk(L_UiIcons.ui, "cxq", "<b>\"")
			J.fcall(ok_5, [(not J.mc_includes(J.fcall(renderAll_5, ["escape"]), "value=\"<b>")), "the box escapes what you type"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = ""
			else: J.sk(L_UiIcons.ui, "cxq", "")
		J.fcall(test_5, ["Codex search: finds rows and paragraphs on every page, groups them, and clears", _f165])
		var _f168 = func():
			J.fcall(setLvl_4, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clrN0", (J.n(L_GameData.SECRET_HINT) - 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {}
			else: J.sk(L_GameData.S, "kills", {})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_5, [{"hp": 0.0, "dead": true}])])
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GameRuns.roomWon()
			var _f169 = func(n_9 = null):
				return J.mc_includes((n_9.get("m") if n_9 is Dictionary else J.g(n_9, "m")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "hint"))
			J.fcall(ok_5, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f169), "torn page"])
			var _f170 = func(n_10 = null):
				return J.mc_includes((n_10.get("m") if n_10 is Dictionary else J.g(n_10, "m")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))
			J.fcall(ok_5, [(not J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f170)), "no name"])
			L_GameRuns.returnTown()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = "gates"
			else: J.sk(L_UiIcons.ui, "cx", "gates")
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_5, ["hint"]), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "hint"))])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"), 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			J.fcall(ok_5, [(not J.mc_includes(J.fcall(renderAll_5, ["met"]), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "hint"))), "gone once met"])
			var _f171 = func(B_2 = null):
				J.fcall(ok_5, [((not J.mc_includes((B_2.get("hint") if B_2 is Dictionary else J.g(B_2, "hint")), J.mc_replace((B_2.get("name") if B_2 is Dictionary else J.g(B_2, "name")), _RE39, ""))) if J.t((B_2.get("hint") if B_2 is Dictionary else J.g(B_2, "hint"))) else (B_2.get("hint") if B_2 is Dictionary else J.g(B_2, "hint"))), (J.s((B_2.get("name") if B_2 is Dictionary else J.g(B_2, "name"))) + " hint keeps the secret")])
			J.mc_forEach(L_GameData.SECRET, _f171)
		J.fcall(test_5, ["Secret hints: after ten clears of a gate a torn page hints at its master, never naming it, and stops once met", _f168])
		var _f172 = func():
			J.fcall(setLvl_4, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["rec"] = {}
			else: J.sk(L_GameData.S, "rec", {})
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			var t_5 = J.fcall(foe_5, [{"hp": 10000000.0}])
			J.fcall(arena_5, [[t_5]])
			L_GameRuns.hurtFoe(t_5, 100.0)
			J.fcall(eq_5, [(float(L_GamePlayer.MOMENTS.size()) if L_GamePlayer.MOMENTS is Array else J.length_(L_GamePlayer.MOMENTS)), 0.0, "first record is quiet"])
			L_GameRuns.hurtFoe(t_5, 200.0)
			var _f173 = func(m_9 = null):
				return J.mc_test(_RE40, (m_9.get("t") if m_9 is Dictionary else J.g(m_9, "t")))
			J.fcall(ok_5, [J.mc_some(L_GamePlayer.MOMENTS, _f173)])
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			L_GameRuns.hurtFoe(t_5, 300.0)
			J.fcall(eq_5, [(float(L_GamePlayer.MOMENTS.size()) if L_GamePlayer.MOMENTS is Array else J.length_(L_GamePlayer.MOMENTS)), 0.0, "once per run"])
			J.fcall(eq_5, [J.g(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "hit"), "v"), 300.0])
			L_GameRuns.flee()
			J.sk((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast", {"0": {"t": 30.0, "day": 1.0}})
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 12.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared", true)
			L_GameRuns.returnTown()
			var _f174 = func(m_10 = null):
				return J.mc_test(_RE41, (m_10.get("t") if m_10 is Dictionary else J.g(m_10, "t")))
			J.fcall(ok_5, [J.mc_some(L_GamePlayer.MOMENTS, _f174)])
		J.fcall(test_5, ["Records: beating a record flashes once a run; a first record stays quiet", _f172])
		var _f175 = func():
			var _f176 = func(id_2 = null):
				var _f177 = func(t_6 = null):
					return J.eq((t_6.get("id") if t_6 is Dictionary else J.g(t_6, "id")), id_2)
				return J.mc_find(L_GameSkillsMarket.TIPS, _f177)
			var tip = _f176
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var _t178 = J.fcall(tip, ["bless"])
			var _t179 = (J.fcall(tip, ["records"]) if (_t178 is Array or _t178 is Dictionary or (_t178 and _t178 == _t178)) else _t178)
			var _t180 = (J.fcall(tip, ["nightmare"]) if (_t179 is Array or _t179 is Dictionary or (_t179 and _t179 == _t179)) else _t179)
			J.fcall(ok_5, [(J.fcall(tip, ["omen"]) if (_t180 is Array or _t180 is Dictionary or (_t180 and _t180 == _t180)) else _t180)])
			if L_GameData.S is Dictionary: L_GameData.S["runs"] = 9.0
			else: J.sk(L_GameData.S, "runs", 9.0)
			J.fcall(ok_5, [(not J.t(J.mcall(J.fcall(tip, ["records"]), "when", [])))])
			if L_GameData.S is Dictionary: L_GameData.S["runs"] = 10.0
			else: J.sk(L_GameData.S, "runs", 10.0)
			J.fcall(ok_5, [J.mcall(J.fcall(tip, ["records"]), "when", [])])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {}
			else: J.sk(L_GameData.S, "heatMax", {})
			J.fcall(ok_5, [(not J.t(J.mcall(J.fcall(tip, ["nightmare"]), "when", [])))])
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = {"0": 2.0}
			else: J.sk(L_GameData.S, "heatMax", {"0": 2.0})
			J.fcall(ok_5, [J.mcall(J.fcall(tip, ["nightmare"]), "when", [])])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			J.fcall(ok_5, [(not J.t(J.mcall(J.fcall(tip, ["omen"]), "when", [])))])
			J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "ashfall")
			J.fcall(ok_5, [J.mcall(J.fcall(tip, ["omen"]), "when", [])])
			J.fcall(setLvl_4, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.del(L_GameData.S, "faith")
			J.fcall(ok_5, [(not J.t(J.mcall(J.fcall(tip, ["bless"]), "when", [])))])
			L_GamePantheon.swear("dis")
			J.fcall(ok_5, [(not J.t(J.mcall(J.fcall(tip, ["bless"]), "when", [])))])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", (J.n(L_GamePantheon.DEV_RANKS) * J.n(L_GamePantheon.DEV_STEP)))
			J.fcall(ok_5, [J.mcall(J.fcall(tip, ["bless"]), "when", [])])
		J.fcall(test_5, ["Tips: full devotion, Records, Nightmare and omens", _f175])
		var _f181 = func():
			var _f182 = func():
				var _f183 = func(k_5 = null):
					var _t184 = (J.g(J.gi(L_GameGateRules.OMENS, k_5), "name") if J.t(J.gi(L_GameGateRules.OMENS, k_5)) else J.gi(L_GameGateRules.OMENS, k_5))
					return J.fcall(ok_5, [(J.g(J.gi(L_GameGateRules.OMENS, k_5), "desc") if (_t184 is Array or _t184 is Dictionary or (_t184 and _t184 == _t184)) else _t184), k_5])
				J.mc_forEach(["bloodmoon", "paletide", "ashfall", "eclipse", "boneharvest", "ironrain", "soulstorm"], _f183)
				J.fcall(eq_5, [J.length_(J.call_static("Object", "keys", [L_GameGateRules.OMENS])), 13.0])
				J.fcall(eq_5, [(float(L_GameGateRules.OMEN_NAT.size()) if L_GameGateRules.OMEN_NAT is Array else J.length_(L_GameGateRules.OMEN_NAT)), 10.0, "three come only by a call"])
				J.fcall(eq_5, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "omen": {"day": 3.0, "id": "soulstorm"}}), "omen"), "id"), "soulstorm"])
				J.fcall(eq_5, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "omen": {"day": 3.0, "id": "paletide"}}), "omen"), "id"), "paletide"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				var seen_1 = J.new_obj("Set", [])
				var i_12 = 0.0
				var _first185 = true
				while true:
					if not _first185:
						i_12 = J.n(i_12) + 1.0
						pass
					_first185 = false
					if not (J.lt(i_12, 200.0)):
						break
					var _o186 = L_GameData.S
					var _t187 = J.n((_o186.get("day") if _o186 is Dictionary else J.g(_o186, "day")))
					if _o186 is Dictionary: _o186["day"] = _t187 + 1.0
					else: J.sk(_o186, "day", _t187 + 1.0)
					J.fcall(seed__5, [i_12])
					var o_1 = L_GameGateRules.omen()
					if (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)):
						J.mc_add(seen_1, o_1)
						pass
					pass
				J.fcall(eq_5, [(seen_1.get("size") if seen_1 is Dictionary else J.g(seen_1, "size")), (float(L_GameGateRules.OMEN_NAT.size()) if L_GameGateRules.OMEN_NAT is Array else J.length_(L_GameGateRules.OMEN_NAT)), "every dawn omen comes up"])
				var _f188 = func(k_6 = null):
					return J.mc_has(seen_1, k_6)
				J.fcall(ok_5, [(not J.mc_some(["longnight", "rotbloom", "choirnight"], _f188)), "never a god's own"])
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
				var h_12 = J.fcall(cdx_4, ["omens"])
				var _f189 = func(O = null):
					J.fcall(ok_5, [J.mc_includes(h_12, (O.get("name") if O is Dictionary else J.g(O, "name"))), (O.get("name") if O is Dictionary else J.g(O, "name"))])
					var _t190 = (not J.eq(L_UiView.trText((O.get("name") if O is Dictionary else J.g(O, "name"))), (O.get("name") if O is Dictionary else J.g(O, "name"))))
					J.fcall(ok_5, [((not J.eq(L_UiView.trText((O.get("desc") if O is Dictionary else J.g(O, "desc"))), (O.get("desc") if O is Dictionary else J.g(O, "desc")))) if (_t190 is Array or _t190 is Dictionary or (_t190 and _t190 == _t190)) else _t190), ("Turkish " + J.s((O.get("name") if O is Dictionary else J.g(O, "name"))))])
				J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.OMENS]), _f189)
			var _f191 = func():
				var t_7 = J.fcall(foe_5, [{"hp": 1000000.0}])
				J.fcall(arena_5, [[t_7]])
				var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__5 is Dictionary: P__5["mana"] = 99.0
				else: J.sk(P__5, "mana", 99.0)
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("siphon")
				var d0 = (1000000.0 - J.n((t_7.get("hp") if t_7 is Dictionary else J.g(t_7, "hp"))))
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "eclipse")
				if t_7 is Dictionary: t_7["hp"] = 1000000.0
				else: J.sk(t_7, "hp", 1000000.0)
				if P__5 is Dictionary: P__5["mana"] = 99.0
				else: J.sk(P__5, "mana", 99.0)
				L_GameRuns.act("siphon")
				J.fcall(near_5, [(1000000.0 - J.n((t_7.get("hp") if t_7 is Dictionary else J.g(t_7, "hp")))), (J.n(d0) * J.n(L_GameGateRules.ECLIPSE_SHADOW)), 2.0])
				J.fcall(eq_5, [L_GameGateRules.foeCrit(), (0.25 - J.n(L_GameGateRules.ECLIPSE_CRIT))])
				J.fcall(eq_5, [L_GameGateRules.shadowK(), L_GameGateRules.ECLIPSE_SHADOW])
				var e_20 = J.fcall(foe_5, [{"atk": 50.0, "hp": 1000000.0}])
				J.fcall(arena_5, [[e_20]])
				if P__5 is Dictionary: P__5["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__5, "hp", L_GamePlayer.pMax())
				J.fcall(seq_4, [[0.5, 0.5, 0.5, 0.05], 0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_5, [(P__5.get("hp") if P__5 is Dictionary else J.g(P__5, "hp")), L_GamePlayer.pMax(), "the blow misses"])
				var _f192 = func(l_3 = null):
					return J.mc_test(_RE42, (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m")))
				J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f192)])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				J.fcall(eq_5, [L_GameGateRules.foeCrit(), 0.25])
				J.fcall(eq_5, [L_GameGateRules.shadowK(), 1.0])
			return J.fcall(J.get_global("steps"), [["seven at dawn and three the gods call, the old three kept; new ids load, bogus ones are dropped", _f182], ["Black Eclipse feeds Siphon and shadow, blunts foe crits and makes them miss", _f191]])
		J.fcall(test_5, ["Omens: seven at dawn and three the gods call, the old three kept; new ids load, bogus ones are dropped (and 1 more)", _f181])
		var _f193 = func():
			var _f194 = func():
				J.fcall(arena_5, [[J.fcall(foe_5, [])]])
				var r_19 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "boneharvest")
				if r_19 is Dictionary: r_19["troph"] = {}
				else: J.sk(r_19, "troph", {})
				if r_19 is Dictionary: r_19["bdust"] = 0.0
				else: J.sk(r_19, "bdust", 0.0)
				J.fcall(fix_4, [0.7])
				L_GameSkillsMarket.killLoot(J.fcall(foe_5, [{"lvl": 3.0}]), r_19)
				J.fcall(eq_5, [J.gi((r_19.get("troph") if r_19 is Dictionary else J.g(r_19, "troph")), "Tunnel Rat"), 1.0, "a trophy at 70%"])
				J.fcall(eq_5, [((r_19.get("bdust") if r_19 is Dictionary else J.g(r_19, "bdust")) if J.t((r_19.get("bdust") if r_19 is Dictionary else J.g(r_19, "bdust"))) else 0.0), 0.0, "no dust at 70%"])
				J.fcall(fix_4, [0.1])
				L_GameSkillsMarket.killLoot(J.fcall(foe_5, [{"elite": true, "lvl": 3.0}]), r_19)
				J.fcall(eq_5, [J.gi((r_19.get("troph") if r_19 is Dictionary else J.g(r_19, "troph")), "Tunnel Rat"), (1.0 + 3.0), "an elite drops one more"])
				J.fcall(eq_5, [(r_19.get("bdust") if r_19 is Dictionary else J.g(r_19, "bdust")), 1.0])
				var d0_1 = ((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)
				if r_19 is Dictionary: r_19["events"] = []
				else: J.sk(r_19, "events", [])
				L_GameSkillsMarket.bankLoot(r_19)
				J.fcall(eq_5, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), J.add(d0_1, 1.0), "banked with the room"])
				J.fcall(eq_5, [(r_19.get("bdust") if r_19 is Dictionary else J.g(r_19, "bdust")), 0.0])
				var _f195 = func(x_9 = null):
					return J.mc_test(_RE43, (x_9.get("m") if x_9 is Dictionary else J.g(x_9, "m")))
				J.fcall(ok_5, [J.mc_some((r_19.get("events") if r_19 is Dictionary else J.g(r_19, "events")), _f195)])
				J.fcall(eq_5, [L_UiView.trText("Bone Harvest: +1 bone dust."), "Kemik Hasadı: +1 kemik tozu."])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				if r_19 is Dictionary: r_19["troph"] = {}
				else: J.sk(r_19, "troph", {})
				J.fcall(fix_4, [0.7])
				L_GameSkillsMarket.killLoot(J.fcall(foe_5, [{"lvl": 3.0}]), r_19)
				J.fcall(eq_5, [J.gi((r_19.get("troph") if r_19 is Dictionary else J.g(r_19, "troph")), "Tunnel Rat"), null])
			var _f196 = func():
				J.fcall(arena_5, [[J.fcall(foe_5, [])], 1.0])
				var a0 = L_GameData.foeArmor()
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "ironrain")
				J.fcall(near_5, [(1.0 - J.n(L_GameData.foeArmor())), J.div((1.0 - J.n(a0)), J.n(L_GameGateRules.IRON_ARMOR)), 1.0e-9])
				J.fcall(ok_5, [J.lt(L_GameData.foeArmor(), 1.0)])
				J.fcall(fix_4, [0.0])
				var it = L_GameData.rollItem("1-wa")
				J.fcall(eq_5, [(float(it.size()) if it is Array else J.length_(it)), J.gi((L_GameData.ROLL_LINES[2] if L_GameData.ROLL_LINES is Array and L_GameData.ROLL_LINES.size() > 2 else J.gi(L_GameData.ROLL_LINES, 2.0)), 0.0), "an uncommon rolls like a rare"])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				J.fcall(eq_5, [J.length_(L_GameData.rollItem("1-wa")), J.gi((L_GameData.ROLL_LINES[1] if L_GameData.ROLL_LINES is Array and L_GameData.ROLL_LINES.size() > 1 else J.gi(L_GameData.ROLL_LINES, 1.0)), 0.0)])
				J.fcall(fix_4, [0.3])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", "ironrain")
				J.fcall(eq_5, [J.length_(L_GameData.rollDrops(J.fcall(foe_5, [{"lvl": 3.0}]))), 1.0, "a drop at 30%: only under the rain"])
				J.fcall(fix_4, [0.3])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				J.fcall(eq_5, [J.length_(L_GameData.rollDrops(J.fcall(foe_5, [{"lvl": 3.0}]))), 0.0])
			var _f197 = func():
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "soulstorm"}
				else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "soulstorm"})
				if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null}
				else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null})
				J.fcall(setLvl_4, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.fcall(eq_5, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0])
				var e_21 = J.fcall(foe_5, [{"atk": 100.0}])
				L_GameGateRules.foeRise([e_21])
				J.fcall(eq_5, [(e_21.get("atk") if e_21 is Dictionary else J.g(e_21, "atk")), J.m_round((100.0 * J.n(L_GameGateRules.STORM_ATK)))])
				var t_8 = J.fcall(foe_5, [{"hp": 1000000.0}])
				J.fcall(arena_5, [[t_8]])
				var P__6 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
				if P__6 is Dictionary: P__6["mana"] = 0.0
				else: J.sk(P__6, "mana", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(fix_4, [0.5])
				var got = 0.0
				var i_13 = 0.0
				var _first198 = true
				while true:
					if not _first198:
						i_13 = J.n(i_13) + 1.0
						pass
					_first198 = false
					if not (J.lt(i_13, 5.0)):
						break
					var m0 = (P__6.get("mana") if P__6 is Dictionary else J.g(P__6, "mana"))
					L_GameRuns.act("strike")
					got = J.add(got, ((J.n((P__6.get("mana") if P__6 is Dictionary else J.g(P__6, "mana"))) - J.n(m0)) - 3.0))
					pass
				var base_2 = J.add(J.add(1.0, J.fcall(L_GameData.G, ["regen"])), L_GameData.sk("soulwell"))
				J.fcall(eq_5, [got, J.m_floor((((J.n(base_2) * 5.0) * J.n(J.add(1.0, L_GameGateRules.STORM_REGEN))) + 1.0e-9)), "+20% regen, fractions carried"])
				J.sk((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "id", null)
				L_GameRuns.flee()
			return J.fcall(J.get_global("steps"), [["Bone Harvest pays more trophies, elites one more, and bone dust", _f194], ["Iron Rain drops more gear with richer lines, and foes wear heavier armor", _f196], ["Soul Storm starts each room with a Soul and more mana, and foes hit 25% harder", _f197]])
		J.fcall(test_5, ["Omens: Bone Harvest pays more trophies, elites one more, and bone dust; Iron Rain drops more gear with richer lines, and foes wear heavier armor (and 1 more)", _f193])
	J.fcall(_f156, [])
	var _f199 = func():
		var _d200 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d200.get("test") if _d200 is Dictionary else J.g(_d200, "test"))
		var ok_6 = (_d200.get("ok") if _d200 is Dictionary else J.g(_d200, "ok"))
		var eq_6 = (_d200.get("eq") if _d200 is Dictionary else J.g(_d200, "eq"))
		var fix_5 = (_d200.get("fix") if _d200 is Dictionary else J.g(_d200, "fix"))
		var fresh_5 = (_d200.get("fresh") if _d200 is Dictionary else J.g(_d200, "fresh"))
		var setLvl_5 = (_d200.get("setLvl") if _d200 is Dictionary else J.g(_d200, "setLvl"))
		var foe_6 = (_d200.get("foe") if _d200 is Dictionary else J.g(_d200, "foe"))
		var arena_6 = (_d200.get("arena") if _d200 is Dictionary else J.g(_d200, "arena"))
		var mkMinion_4 = (_d200.get("mkMinion") if _d200 is Dictionary else J.g(_d200, "mkMinion"))
		var renderAll_6 = (_d200.get("renderAll") if _d200 is Dictionary else J.g(_d200, "renderAll"))
		var bossFight_4 = (_d200.get("bossFight") if _d200 is Dictionary else J.g(_d200, "bossFight"))
		var cdx_5 = (_d200.get("cdx") if _d200 is Dictionary else J.g(_d200, "cdx"))
		var NODE_4 = (_d200.get("NODE") if _d200 is Dictionary else J.g(_d200, "NODE"))
		var wear_4 = (_d200.get("wear") if _d200 is Dictionary else J.g(_d200, "wear"))
		var invariants_4 = (_d200.get("invariants") if _d200 is Dictionary else J.g(_d200, "invariants"))
		var _f201 = func():
			var P__7 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__7 is Dictionary: P__7["hp"] = 1.0
			else: J.sk(P__7, "hp", 1.0)
			if P__7 is Dictionary: P__7["shield"] = 0.0
			else: J.sk(P__7, "shield", 0.0)
		var doomed = _f201
		var _f202 = func():
			var _f203 = func():
				J.fcall(fresh_5, [])
				var a_6 = J.fcall(foe_6, [{"name": "Grim Biter", "hp": 1000000.0, "atk": 50.0, "role": "striker"}])
				J.fcall(arena_6, [[a_6]])
				J.fcall(mkMinion_4, [{"role": "vanguard"}])
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				if a_6 is Dictionary: a_6["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_6, "it", {"k": "atk", "t": "p"})
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				var b_13 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled")
				J.fcall(ok_6, [b_13, "the blow is kept"])
				J.fcall(eq_6, [(b_13.get("n") if b_13 is Dictionary else J.g(b_13, "n")), "Grim Biter"])
				J.fcall(eq_6, [(b_13.get("k") if b_13 is Dictionary else J.g(b_13, "k")), "hit"])
				J.fcall(eq_6, [J.s((b_13.get("c") if b_13 is Dictionary else J.g(b_13, "c"))), "taunt,guard,ward", ("only answers that apply: " + J.call_static("JSON", "stringify", [b_13]))])
				var h_13 = J.fcall(renderAll_6, ["defeat recap"])
				var _t204 = J.mc_includes(h_13, "Felled by Grim Biter's blow.")
				J.fcall(ok_6, [(J.mc_includes(h_13, "Taunt was not used. Guard was not used. Bone Ward was down.") if (_t204 is Array or _t204 is Dictionary or (_t204 and _t204 == _t204)) else _t204), "shown on the defeat screen"])
			var _f205 = func():
				var run = [null]
				var _f206 = func(prep = null):
					J.fcall(fresh_5, [])
					var a_7 = J.fcall(foe_6, [{"name": "Grim Biter", "hp": 1000000.0, "atk": 500.0, "role": "striker"}])
					J.fcall(arena_6, [[a_7]])
					J.fcall(fix_5, [0.99])
					J.fcall(doomed, [])
					if a_7 is Dictionary: a_7["it"] = {"k": "atk", "t": "p"}
					else: J.sk(a_7, "it", {"k": "atk", "t": "p"})
					J.fcall(prep, [a_7])
					L_GameRuns.act("strike")
					return J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled")
				run[0] = _f206
				var _f207 = func():
					pass
				var _t208 = J.g(J.fcall(run[0], [_f207]), "c")
				J.fcall(ok_6, [(not J.mc_includes((_t208 if (_t208 is Array or _t208 is Dictionary or (_t208 and _t208 == _t208)) else []), "taunt")), "no vanguard: no Taunt"])
				var _f209 = func():
					var _o210 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
					var _t211 = 0.0
					if _o210 is Dictionary: _o210["hp"] = _t211
					else: J.sk(_o210, "hp", _t211)
				var v = J.fcall(run[0], [_f209])
				J.fcall(ok_6, [(not J.mc_includes(((v.get("c") if v is Dictionary else J.g(v, "c")) if J.t((v.get("c") if v is Dictionary else J.g(v, "c"))) else []), "taunt")), "a downed vanguard cannot take a Taunt"])
				var _f212 = func():
					J.fcall(mkMinion_4, [{"role": "vanguard"}])
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd", {"vanguard": true})
				var g_8 = J.fcall(run[0], [_f212])
				J.fcall(ok_6, [(not J.mc_includes(((g_8.get("c") if g_8 is Dictionary else J.g(g_8, "c")) if J.t((g_8.get("c") if g_8 is Dictionary else J.g(g_8, "c"))) else []), "taunt")), "Taunt already given this room"])
				var _f213 = func():
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 1.0)
				var w_1 = J.fcall(run[0], [_f213])
				J.fcall(ok_6, [(not J.mc_includes(((w_1.get("c") if w_1 is Dictionary else J.g(w_1, "c")) if J.t((w_1.get("c") if w_1 is Dictionary else J.g(w_1, "c"))) else []), "ward")), "a ward was up"])
				J.fcall(fresh_5, [])
				var a_8 = J.fcall(foe_6, [{"hp": 1000000.0, "atk": 5.0, "role": "striker"}])
				J.fcall(arena_6, [[a_8]])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "chill", 1.0)
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				if a_8 is Dictionary: a_8["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_8, "it", {"k": "atk", "t": "p"})
				L_GameRuns.act("strike")
				J.fcall(ok_6, [J.mc_includes(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"), "chill"), "Grave Chill learned and ready"])
				J.fcall(fresh_5, [])
				var c_5 = J.fcall(foe_6, [{"hp": 1000000.0, "atk": 5.0, "role": "striker"}])
				J.fcall(arena_6, [[c_5]])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "chill", 1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {"chill": 3.0})
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				if c_5 is Dictionary: c_5["it"] = {"k": "atk", "t": "p"}
				else: J.sk(c_5, "it", {"k": "atk", "t": "p"})
				L_GameRuns.act("strike")
				J.fcall(ok_6, [(not J.mc_includes(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"), "chill")), "on cooldown: not listed"])
			return J.fcall(J.get_global("steps"), [["a foe blow names the attacker, and lists Taunt (vanguard standing) and Bone Ward (no ward)", _f203], ["Taunt in force or already given, a ward up, or no vanguard: none of them are listed", _f205]])
		J.fcall(test_6, ["Defeat recap: a foe blow names the attacker, and lists Taunt (vanguard standing) and Bone Ward (no ward) (and 1 more)", _f202])
		var _f214 = func():
			var _f215 = func():
				J.fcall(fresh_5, [])
				var b_14 = J.fcall(bossFight_4, [5.0])
				var _f216 = func(e_22 = null):
					if (not J.eq(e_22, b_14)):
						if e_22 is Dictionary: e_22["hp"] = 1000000.0
						else: J.sk(e_22, "hp", 1000000.0)
						if e_22 is Dictionary: e_22["maxHp"] = 1000000.0
						else: J.sk(e_22, "maxHp", 1000000.0)
						if e_22 is Dictionary: e_22["stun"] = 5.0
						else: J.sk(e_22, "stun", 5.0)
						pass
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f216)
				if b_14 is Dictionary: b_14["maxHp"] = 10000000.0
				else: J.sk(b_14, "maxHp", 10000000.0)
				if b_14 is Dictionary: b_14["hp"] = 10000000.0
				else: J.sk(b_14, "hp", 10000000.0)
				if b_14 is Dictionary: b_14["charging"] = true
				else: J.sk(b_14, "charging", true)
				if b_14 is Dictionary: b_14["move"] = "decree"
				else: J.sk(b_14, "move", "decree")
				J.fcall(mkMinion_4, [{"role": "striker"}])
				J.fcall(mkMinion_4, [{"role": "vanguard"}])
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				var f = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled")
				J.fcall(eq_6, [(f.get("k") if f is Dictionary else J.g(f, "k")), "sig"])
				J.fcall(eq_6, [(f.get("mv") if f is Dictionary else J.g(f, "mv")), "decree"])
				J.fcall(eq_6, [(f.get("w") if f is Dictionary else J.g(f, "w")), 1.0])
				J.fcall(eq_6, [J.s((f.get("c") if f is Dictionary else J.g(f, "c"))), "guard,ward,focus", ("Decree cannot be Taunted, but Guard covers it: " + J.call_static("JSON", "stringify", [f]))])
				J.fcall(ok_6, [J.mc_includes(J.fcall(renderAll_6, ["decree"]), (("Felled by " + J.s((b_14.get("name") if b_14 is Dictionary else J.g(b_14, "name")))) + "'s Royal Decree, telegraphed 1 turn ahead."))])
				J.fcall(fresh_5, [])
				var s_2 = J.fcall(bossFight_4, [5.0])
				var _f217 = func(e_23 = null):
					if (not J.eq(e_23, s_2)):
						if e_23 is Dictionary: e_23["hp"] = 1000000.0
						else: J.sk(e_23, "hp", 1000000.0)
						if e_23 is Dictionary: e_23["maxHp"] = 1000000.0
						else: J.sk(e_23, "maxHp", 1000000.0)
						if e_23 is Dictionary: e_23["stun"] = 5.0
						else: J.sk(e_23, "stun", 5.0)
						pass
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f217)
				if s_2 is Dictionary: s_2["maxHp"] = 10000000.0
				else: J.sk(s_2, "maxHp", 10000000.0)
				if s_2 is Dictionary: s_2["hp"] = 10000000.0
				else: J.sk(s_2, "hp", 10000000.0)
				if s_2 is Dictionary: s_2["charging"] = true
				else: J.sk(s_2, "charging", true)
				if s_2 is Dictionary: s_2["move"] = "sunder"
				else: J.sk(s_2, "move", "sunder")
				J.fcall(mkMinion_4, [{"role": "vanguard"}])
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				L_GameRuns.act("strike")
				J.fcall(ok_6, [J.mc_includes(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"), "taunt"), "a Sundering Blow could have gone to the vanguard"])
			var _f218 = func():
				J.fcall(fresh_5, [])
				var a_9 = J.fcall(foe_6, [{"hp": 1000000.0, "atk": 5.0, "stun": 3.0}])
				J.fcall(arena_6, [[a_9]])
				J.fcall(fix_5, [0.99])
				J.fcall(doomed, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots", {"bleed": {"d": 9.0, "t": 2.0}})
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "k"), "dot"])
				J.fcall(eq_6, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "dot"), "bleed"])
				J.fcall(ok_6, [(not J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c")))])
				var h_14 = J.fcall(renderAll_6, ["dot"])
				var _t219 = J.mc_includes(h_14, "Felled by bleeding.")
				J.fcall(ok_6, [((not J.mc_includes(h_14, "was not used")) if (_t219 is Array or _t219 is Dictionary or (_t219 and _t219 == _t219)) else _t219)])
				L_GameRuns.returnTown()
				var e_24 = J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0))
				J.fcall(eq_6, [(e_24.get("res") if e_24 is Dictionary else J.g(e_24, "res")), "fell"])
				J.fcall(eq_6, [J.g((e_24.get("fb") if e_24 is Dictionary else J.g(e_24, "fb")), "k"), "dot", "the History keeps it"])
				J.mc_push((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), J.call_static("Object", "assign", [{}, e_24, {"fb": 5.0}]))
				var g_9 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_6, [(not J.has_key(J.gi((g_9.get("hist") if g_9 is Dictionary else J.g(g_9, "hist")), (J.length_((g_9.get("hist") if g_9 is Dictionary else J.g(g_9, "hist"))) - 1.0)), "fb")), "a broken fb is dropped"])
				J.fcall(ok_6, [J.g(J.gi((g_9.get("hist") if g_9 is Dictionary else J.g(g_9, "hist")), (J.length_((g_9.get("hist") if g_9 is Dictionary else J.g(g_9, "hist"))) - 2.0)), "fb"), "a good one stays"])
			return J.fcall(J.get_global("steps"), [["a telegraphed boss move says so, and lists Focus with strikers standing; Taunt only for Sundering Blow", _f215], ["a wound that ticks you down names the wound and claims no answers", _f218]])
		J.fcall(test_6, ["Defeat recap: a telegraphed boss move says so, and lists Focus with strikers standing; Taunt only for Sundering Blow (and 1 more)", _f214])
		var _f220 = func():
			J.fcall(fresh_5, [10.0])
			var a_10 = J.fcall(foe_6, [{"name": "Gate Brute", "hp": 1000000.0, "atk": 30.0, "role": "striker"}])
			var b_15 = J.fcall(foe_6, [{"name": "Gate Hag", "hp": 900.0, "atk": 30.0, "role": "mender"}])
			J.fcall(arena_6, [[a_10, b_15]])
			var m_11 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
			if m_11 is Dictionary: m_11["hp"] = J.m_round((J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) * 0.7))
			else: J.sk(m_11, "hp", J.m_round((J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) * 0.7)))
			var P__8 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__8 is Dictionary: P__8["hp"] = 80.0
			else: J.sk(P__8, "hp", 80.0)
			if P__8 is Dictionary: P__8["mana"] = 20.0
			else: J.sk(P__8, "mana", 20.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {"spear": 2.0})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp", J.div(J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])), 2.0))
			L_GameRuns.snapRoom()
			var w_2 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			var xp0 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
			var mhp = (m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp"))
			if a_10 is Dictionary: a_10["hp"] = 5000.0
			else: J.sk(a_10, "hp", 5000.0)
			if b_15 is Dictionary: b_15["hp"] = 10.0
			else: J.sk(b_15, "hp", 10.0)
			if m_11 is Dictionary: m_11["hp"] = 0.0
			else: J.sk(m_11, "hp", 0.0)
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), J.fcall(foe_6, [{"name": "Called Add"}]))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 7.0)
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), {"id": "cx"})
			if P__8 is Dictionary: P__8["mana"] = 0.0
			else: J.sk(P__8, "mana", 0.0)
			if P__8 is Dictionary: P__8["hp"] = 1.0
			else: J.sk(P__8, "hp", 1.0)
			if P__8 is Dictionary: P__8["shield"] = 0.0
			else: J.sk(P__8, "shield", 0.0)
			if a_10 is Dictionary: a_10["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_10, "it", {"k": "atk", "t": "p"})
			J.fcall(fix_5, [0.99])
			L_GameRuns.act("strike")
			J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			J.fcall(ok_6, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), xp0), "the XP loss is charged"])
			var xp1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
			J.fcall(ok_6, [L_GameRuns.canRetry()])
			var h_15 = J.fcall(renderAll_6, ["retry"])
			var _t221 = J.mc_includes(h_15, "data-a=\"retry\"")
			J.fcall(ok_6, [(J.mc_includes(h_15, "Retry the room") if (_t221 is Array or _t221 is Dictionary or (_t221 and _t221 == _t221)) else _t221)])
			J.fcall(ok_6, [L_GameRuns.retryRoom()])
			J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_6, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), w_2, "no watch"])
			J.fcall(eq_6, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), xp1, "the XP loss stands"])
			var r_20 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var _f222 = func(e_25 = null):
				return (e_25.get("name") if e_25 is Dictionary else J.g(e_25, "name"))
			J.fcall(eq_6, [J.mc_join(J.mc_map((r_20.get("enemies") if r_20 is Dictionary else J.g(r_20, "enemies")), _f222)), "Gate Brute,Gate Hag", "the same foes, no called adds"])
			J.fcall(eq_6, [J.g(J.gi((r_20.get("enemies") if r_20 is Dictionary else J.g(r_20, "enemies")), 0.0), "id"), (a_10.get("id") if a_10 is Dictionary else J.g(a_10, "id"))])
			J.fcall(eq_6, [J.g(J.gi((r_20.get("enemies") if r_20 is Dictionary else J.g(r_20, "enemies")), 0.0), "hp"), 1000000.0])
			J.fcall(eq_6, [J.g(J.gi((r_20.get("enemies") if r_20 is Dictionary else J.g(r_20, "enemies")), 1.0), "hp"), 900.0])
			J.fcall(eq_6, [(r_20.get("turn") if r_20 is Dictionary else J.g(r_20, "turn")), 1.0])
			J.fcall(eq_6, [J.length_((r_20.get("corpses") if r_20 is Dictionary else J.g(r_20, "corpses"))), 0.0])
			J.fcall(eq_6, [J.g((r_20.get("cd") if r_20 is Dictionary else J.g(r_20, "cd")), "spear"), 2.0])
			J.fcall(eq_6, [(P__8.get("hp") if P__8 is Dictionary else J.g(P__8, "hp")), 80.0])
			J.fcall(eq_6, [(P__8.get("mana") if P__8 is Dictionary else J.g(P__8, "mana")), 20.0])
			J.fcall(eq_6, [(m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), mhp, "the minion stands again at its room-start HP"])
			J.fcall(eq_6, [(r_20.get("retries") if r_20 is Dictionary else J.g(r_20, "retries")), 1.0])
			J.fcall(ok_6, [(not J.t((r_20.get("felled") if r_20 is Dictionary else J.g(r_20, "felled"))))])
			J.fcall(ok_6, [(not J.t(L_GameRuns.canRetry())), "only from the defeat screen"])
			L_GameRuns.act("strike")
			J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0, "a real fight again"])
		J.fcall(test_6, ["Retry: the room starts over as it began, no watch spent, the XP loss stands, nothing rerolled", _f220])
		var _f223 = func():
			J.fcall(fresh_5, [10.0])
			var a_11 = J.fcall(foe_6, [{"hp": 1000000.0, "atk": 10000.0, "role": "striker"}])
			J.fcall(arena_6, [[a_11]])
			var m_12 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
			var P__9 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f224 = func(sl = null, f_1 = null):
				var _f225 = func(d_7 = null):
					return J.eq((d_7.get("slot") if d_7 is Dictionary else J.g(d_7, "slot")), sl)
				var _f226 = func(b_16 = null, d_8 = null):
					var _o227 = L_GameData.S
					var _t228 = J.n((_o227.get("uid") if _o227 is Dictionary else J.g(_o227, "uid")))
					if _o227 is Dictionary: _o227["uid"] = _t228 + 1.0
					else: J.sk(_o227, "uid", _t228 + 1.0)
					J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl, {"u": (_t228 + 1.0), "id": (d_8.get("id") if d_8 is Dictionary else J.g(d_8, "id"))})
					L_GamePlayer.syncArmy()
					var v_1 = J.fcall(f_1, [])
					J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl, null)
					L_GamePlayer.syncArmy()
					return ({"v": v_1, "id": (d_8.get("id") if d_8 is Dictionary else J.g(d_8, "id"))} if J.gt(v_1, (b_16.get("v") if b_16 is Dictionary else J.g(b_16, "v"))) else b_16)
				return J.g(J.mc_reduce(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f225), _f226, {"v": (-1000000000.0)}), "id")
			var best = _f224
			var _f229 = func():
				return L_GamePlayer.pMana()
			var _f230 = func():
				return L_GamePlayer.pMax()
			var _f231 = func():
				return (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp"))
			var pick_ = {"weapon": J.fcall(best, ["weapon", _f229]), "armor": J.fcall(best, ["armor", _f230]), "relic": J.fcall(best, ["relic", _f231])}
			for sl_1 in J.iter(L_GameData.GEAR_SLOTS):
				J.fcall(wear_4, [J.gi(pick_, sl_1)])
				pass
			L_GamePlayer.syncArmy()
			if P__9 is Dictionary: P__9["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__9, "hp", L_GamePlayer.pMax())
			if P__9 is Dictionary: P__9["mana"] = L_GamePlayer.pMana()
			else: J.sk(P__9, "mana", L_GamePlayer.pMana())
			if m_12 is Dictionary: m_12["hp"] = (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp"))
			else: J.sk(m_12, "hp", (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp")))
			L_GameRuns.snapRoom()
			var h0 = L_GamePlayer.pMax()
			var m0_1 = L_GamePlayer.pMana()
			var mm0 = (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp"))
			if P__9 is Dictionary: P__9["hp"] = 0.0
			else: J.sk(P__9, "hp", 0.0)
			L_GameRuns.defeat()
			J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			for sl_2 in J.iter(L_GameData.GEAR_SLOTS):
				L_GameRuns.unequip(sl_2)
				pass
			var _t232 = J.lt(L_GamePlayer.pMax(), h0)
			var _t233 = (J.lt(L_GamePlayer.pMana(), m0_1) if (_t232 is Array or _t232 is Dictionary or (_t232 and _t232 == _t232)) else _t232)
			J.fcall(ok_6, [(J.lt((m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp")), mm0) if (_t233 is Array or _t233 is Dictionary or (_t233 and _t233 == _t233)) else _t233), "taking the gear off lowers all three"])
			J.fcall(ok_6, [L_GameRuns.retryRoom()])
			J.fcall(eq_6, [(P__9.get("hp") if P__9 is Dictionary else J.g(P__9, "hp")), L_GamePlayer.pMax(), "HP capped"])
			J.fcall(eq_6, [(P__9.get("mana") if P__9 is Dictionary else J.g(P__9, "mana")), L_GamePlayer.pMana(), "mana capped"])
			J.fcall(eq_6, [(m_12.get("hp") if m_12 is Dictionary else J.g(m_12, "hp")), (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp")), "minion HP capped"])
			J.fcall(invariants_4, ["retry after unequip"])
		J.fcall(test_6, ["Retry: gear taken off on the defeat screen caps the restored HP, mana and minion HP at the new maximums", _f223])
		var _f234 = func():
			J.fcall(fresh_5, [])
			J.fcall(setLvl_5, [(L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock"))])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startTower(1.0)
			var a_12 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			if a_12 is Dictionary: a_12["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_12, "it", {"k": "atk", "t": "p"})
			if a_12 is Dictionary: a_12["atk"] = 100000.0
			else: J.sk(a_12, "atk", 100000.0)
			var _f235 = func(e_26 = null):
				if e_26 is Dictionary: e_26["maxHp"] = 10000000.0
				else: J.sk(e_26, "maxHp", 10000000.0)
				if e_26 is Dictionary: e_26["hp"] = 10000000.0
				else: J.sk(e_26, "hp", 10000000.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f235)
			if a_12 is Dictionary: a_12["role"] = "striker"
			else: J.sk(a_12, "role", "striker")
			J.fcall(fix_5, [0.99])
			J.fcall(doomed, [])
			L_GameRuns.act("strike")
			J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			J.fcall(ok_6, [L_GameRuns.canRetry(), "a Tower floor"])
			var n_11 = J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))
			J.fcall(ok_6, [L_GameRuns.retryRoom()])
			J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"), 1.0])
			J.fcall(eq_6, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), n_11])
			var _f236 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "defeat"
				else: J.sk(L_GameData.S, "mode", "defeat")
			var fall = _f236
			J.fcall(fresh_5, [])
			J.fcall(arena_6, [[J.fcall(foe_6, [])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial", 1.0)
			L_GameRuns.snapRoom()
			J.fcall(fall, [])
			J.fcall(ok_6, [(not J.t(L_GameRuns.canRetry())), "a Trial"])
			J.fcall(ok_6, [J.mc_includes(J.fcall(renderAll_6, ["trial"]), "A Trial room cannot be retried")])
			J.fcall(fresh_5, [])
			J.fcall(arena_6, [[J.fcall(foe_6, [{"rival": true}])]])
			L_GameRuns.snapRoom()
			J.fcall(fall, [])
			J.fcall(ok_6, [(not J.t(L_GameRuns.canRetry())), "a rival room"])
			J.fcall(fresh_5, [])
			J.fcall(arena_6, [[J.fcall(foe_6, [])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", 1.0)
			L_GameRuns.snapRoom()
			J.fcall(fall, [])
			J.fcall(ok_6, [(not J.t(L_GameRuns.canRetry())), "a siege"])
			J.fcall(fresh_5, [])
			J.fcall(arena_6, [[J.fcall(foe_6, [])]])
			L_GameRuns.snapRoom()
			if L_GameData.S is Dictionary: L_GameData.S["run"] = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))])])
			else: J.sk(L_GameData.S, "run", J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))])]))
			J.fcall(fall, [])
			J.fcall(ok_6, [(not J.t(L_GameRuns.canRetry())), "after a reload"])
			J.fcall(ok_6, [(not J.mc_includes(J.fcall(renderAll_6, ["reload"]), "data-a=\"retry\""))])
		J.fcall(test_6, ["Retry: Tower floors and the Rift can retry; sieges, Trials, rival rooms and a reload cannot", _f234])
		var _f237 = func():
			var _f238 = func():
				if (NODE_4 is Array or NODE_4 is Dictionary or (NODE_4 and NODE_4 == NODE_4)):
					J.fcall(fresh_5, [])
					var a_13 = J.fcall(foe_6, [{"hp": 1000000.0, "atk": 10000.0, "role": "striker"}])
					J.fcall(arena_6, [[a_13]])
					L_GameRuns.snapRoom()
					J.fcall(fix_5, [0.99])
					J.fcall(doomed, [])
					if a_13 is Dictionary: a_13["it"] = {"k": "atk", "t": "p"}
					else: J.sk(a_13, "it", {"k": "atk", "t": "p"})
					L_GameRuns.act("strike")
					J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
					var _f239 = func():
						pass
					J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), J.key(0.0), [{"key": "r", "preventDefault": _f239, "target": {}}])
					J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "R retries"])
					pass
				J.fcall(ok_6, [J.mc_includes(L_UiScreens.keysHTML(), "Retry the room"), "keys sheet"])
				J.fcall(fresh_5, [])
				J.fcall(ok_6, [J.mc_includes(J.fcall(cdx_5, ["basics"]), "Retry on the defeat screen"), "codex"])
				J.fcall(ok_6, [J.eq(L_UiView.trText("Felled by Rat King's Royal Decree, telegraphed 1 turn ahead."), "Seni deviren: Rat King, Royal Decree (1 tur önceden belliydi)."), "tr move"])
				J.fcall(ok_6, [J.mc_includes(L_UiView.trText("Felled by Rat King's critical hit."), "Rat King"), "tr crit"])
				J.fcall(ok_6, [J.mc_includes(L_UiView.trText("Taunt was not used. Bone Ward was down."), "Kışkırt"), "tr counters"])
				J.fcall(eq_6, [L_UiView.trText("Felled by bleeding."), "Seni kanama devirdi."])
				for s_3 in J.iter(["Retry the room", "After a fall", "You stand at the threshold again. The room waits as it was", "A Trial room cannot be retried: its score counts every attempt"]):
					J.fcall(ok_6, [J.mc_has(L_Tr.TR_DICT, s_3), s_3])
					pass
			var _f240 = func():
				J.fcall(fresh_5, [10.0])
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 1000000.0, "atk": 30.0, "role": "striker"}])]])
				var m_13 = J.fcall(mkMinion_4, [{"role": "vanguard", "traits": ["stitched"]}])
				L_GameRuns.snapRoom()
				if m_13 is Dictionary: m_13["sx"] = 1.0
				else: J.sk(m_13, "sx", 1.0)
				if m_13 is Dictionary: m_13["mw"] = 50.0
				else: J.sk(m_13, "mw", 50.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				L_GameRuns.defeat()
				J.fcall(ok_6, [L_GameRuns.retryRoom()])
				J.fcall(ok_6, [(not J.t((m_13.get("sx") if m_13 is Dictionary else J.g(m_13, "sx")))), "Stitched unused, as the room began"])
				J.fcall(ok_6, [(not J.t((m_13.get("mw") if m_13 is Dictionary else J.g(m_13, "mw")))), "no leftover ward"])
			var _f241 = func():
				J.fcall(fresh_5, [10.0])
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 1000000.0, "atk": 30.0, "role": "striker"}])]])
				L_GameRuns.snapRoom()
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "grace", true)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "revives", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				L_GameRuns.defeat()
				J.fcall(ok_6, [L_GameRuns.retryRoom()])
				J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "grace"), true, "Grace not given back"])
				J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "revives"), 1.0, "armor revive not given back"])
			return J.fcall(J.get_global("steps"), [["R on the defeat screen, the shortcut sheet, the Codex and Turkish", _f238], ["a Stitched minion may rise again and a Warden ward from the fall is gone", _f240], ["Grace and armor revives spent in the fall stay spent, like potions", _f241]])
		J.fcall(test_6, ["Retry: R on the defeat screen, the shortcut sheet, the Codex and Turkish; a Stitched minion may rise again and a Warden ward from the fall is gone (and 1 more)", _f237])
	J.fcall(_f199, [])
	var _f242 = func():
		var _d243 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d243.get("test") if _d243 is Dictionary else J.g(_d243, "test"))
		var ok_7 = (_d243.get("ok") if _d243 is Dictionary else J.g(_d243, "ok"))
		var eq_7 = (_d243.get("eq") if _d243 is Dictionary else J.g(_d243, "eq"))
		var near_6 = (_d243.get("near") if _d243 is Dictionary else J.g(_d243, "near"))
		var fix_6 = (_d243.get("fix") if _d243 is Dictionary else J.g(_d243, "fix"))
		var seed__6 = (_d243.get("seed") if _d243 is Dictionary else J.g(_d243, "seed"))
		var fresh_6 = (_d243.get("fresh") if _d243 is Dictionary else J.g(_d243, "fresh"))
		var setLvl_6 = (_d243.get("setLvl") if _d243 is Dictionary else J.g(_d243, "setLvl"))
		var _foe_7 = (_d243.get("foe") if _d243 is Dictionary else J.g(_d243, "foe"))
		var mkMinion_5 = (_d243.get("mkMinion") if _d243 is Dictionary else J.g(_d243, "mkMinion"))
		var renderAll_7 = (_d243.get("renderAll") if _d243 is Dictionary else J.g(_d243, "renderAll"))
		var cdx_6 = (_d243.get("cdx") if _d243 is Dictionary else J.g(_d243, "cdx"))
		var invariants_5 = (_d243.get("invariants") if _d243 is Dictionary else J.g(_d243, "invariants"))
		var canon_4 = (_d243.get("canon") if _d243 is Dictionary else J.g(_d243, "canon"))
		var _f244 = func(lv_1 = null, day = null):
			J.fcall(setLvl_6, [(lv_1 if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else 50.0)])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}, "clrN5": 1.0}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}, "clrN5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (day if (day is Array or day is Dictionary or (day and day == day)) else 1.0)
			else: J.sk(L_GameData.S, "day", (day if (day is Array or day is Dictionary or (day and day == day)) else 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			return L_GameRivalTrials.trialPlan()
		var open = _f244
		var _f245 = func():
			var _f246 = func(e_27 = null):
				if e_27 is Dictionary: e_27["hp"] = 0.0
				else: J.sk(e_27, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f246)
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
		var killRoom = _f245
		var _f247 = func():
			var _f248 = func(e_28 = null):
				return J.mc_join([(e_28.get("base") if e_28 is Dictionary else J.g(e_28, "base")), (e_28.get("lvl") if e_28 is Dictionary else J.g(e_28, "lvl")), (e_28.get("maxHp") if e_28 is Dictionary else J.g(e_28, "maxHp")), (e_28.get("atk") if e_28 is Dictionary else J.g(e_28, "atk")), (1.0 if J.t((e_28.get("elite") if e_28 is Dictionary else J.g(e_28, "elite"))) else 0.0), J.mc_join(((e_28.get("aff") if e_28 is Dictionary else J.g(e_28, "aff")) if J.t((e_28.get("aff") if e_28 is Dictionary else J.g(e_28, "aff"))) else []), "+")], ":")
			return J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f248), "|")
		var sig_1 = _f247
		var _f249 = func():
			var out = []
			var i_14 = 0.0
			var _first250 = true
			while true:
				if not _first250:
					i_14 = J.n(i_14) + 1.0
					pass
				_first250 = false
				if not (J.lt(i_14, L_GameRivalTrials.TRIAL_ROOMS)):
					break
				J.mc_push(out, J.fcall(sig_1, []))
				J.fcall(killRoom, [])
				if J.lt(i_14, (J.n(L_GameRivalTrials.TRIAL_ROOMS) - 1.0)):
					J.fcall(ok_7, [L_GameRuns.descend(), ("on to room " + J.s(J.add(i_14, 2.0)))])
					pass
				pass
			return out
		var allRooms = _f249
		var _f251 = func():
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var _o252 = L_GameData.S
			var _t253 = J.n((_o252.get("day") if _o252 is Dictionary else J.g(_o252, "day")))
			if _o252 is Dictionary: _o252["day"] = _t253 + 1.0
			else: J.sk(_o252, "day", _t253 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
		var nextDay = _f251
		var _f254 = func():
			var _f255 = func():
				J.fcall(setLvl_6, [50.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}})
				var _t256 = (not J.t(L_GameRivalTrials.trialOpen()))
				J.fcall(ok_7, [((not J.t(L_GameRivalTrials.trialPlan())) if (_t256 is Array or _t256 is Dictionary or (_t256 and _t256 == _t256)) else _t256), "not before the Throne"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_7, [(not J.mc_test(_RE44, J.fcall(renderAll_7, ["gates"])))])
				var p = J.fcall(open, [])
				var _t257 = L_GameRivalTrials.trialOpen()
				J.fcall(ok_7, [(p if (_t257 is Array or _t257 is Dictionary or (_t257 and _t257 == _t257)) else _t257), "open"])
				J.fcall(ok_7, [J.mc_test(_RE45, J.fcall(renderAll_7, ["gates"])), "a sub-tab"])
				var _f258 = func(t_9 = null):
					return J.eq((t_9.get("id") if t_9 is Dictionary else J.g(t_9, "id")), "trial")
				J.fcall(ok_7, [J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f258), "when", []), "the tip"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
				var _o259 = L_GameRivalTrials.tri()
				var _t260 = null
				if _o259 is Dictionary: _o259["cur"] = _t260
				else: J.sk(_o259, "cur", _t260)
				J.fcall(ok_7, [L_GameRivalTrials.trialOpen(), "a past Throne clear keeps it open"])
				J.fcall(ok_7, [(not J.t(L_GameRivalTrials.trialPlan())), "but a gate must be cleared in this book"])
			var _f261 = func():
				var _f262 = func(d_9 = null):
					if L_GameData.S is Dictionary: L_GameData.S["day"] = d_9
					else: J.sk(L_GameData.S, "day", d_9)
					return L_GameRivalTrials.trialWeek()
				J.fcall(eq_7, [J.mc_join(J.mc_map([1.0, 7.0, 8.0, 14.0, 15.0], _f262)), "1,1,2,2,3"])
				var r_21 = J.g(J.builtin("Math"), "random")
				var _f263 = func():
					J.throw_(J.new_obj("Error", ["the week must not use Math.random"]))
					return null
				J.sk(J.builtin("Math"), "random", _f263)
				var plans = []
				var _xs264 = J.exc_save()
				var w_3 = 1.0
				var _first265 = true
				while true:
					if not _first265:
						w_3 = J.n(w_3) + 1.0
						pass
					_first265 = false
					if not (J.le(w_3, 40.0)):
						break
					J.fcall(open, [50.0, (((J.n(w_3) - 1.0) * 7.0) + 1.0)])
					J.mc_push(plans, L_GameRivalTrials.trialPlan())
					pass
				pass
				J.sk(J.builtin("Math"), "random", r_21)
				J.exc_restore(_xs264)
				var _f266 = func(p_1 = null):
					var _t267 = (J.ge((p_1.get("tier") if p_1 is Dictionary else J.g(p_1, "tier")), 0.0) if J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), (p_1.get("di") if p_1 is Dictionary else J.g(p_1, "di")))) else J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), (p_1.get("di") if p_1 is Dictionary else J.g(p_1, "di"))))
					var _t268 = (J.lt((p_1.get("tier") if p_1 is Dictionary else J.g(p_1, "tier")), L_GameRivalTrials.TRIAL_TIERS) if (_t267 is Array or _t267 is Dictionary or (_t267 and _t267 == _t267)) else _t267)
					var _f269 = func(k_7 = null):
						return J.gi(L_GameGateRules.MODS, k_7)
					var _t270 = ((J.length_((p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods"))) <= 2.0) if J.t(((J.length_((p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods"))) >= 1.0) if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268)) else ((J.length_((p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods"))) >= 1.0) if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268))
					var _t271 = (J.mc_every((p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods")), _f269) if (_t270 is Array or _t270 is Dictionary or (_t270 and _t270 == _t270)) else _t270)
					return (J.eq(J.g(J.new_obj("Set", [(p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods"))]), "size"), J.length_((p_1.get("mods") if p_1 is Dictionary else J.g(p_1, "mods")))) if (_t271 is Array or _t271 is Dictionary or (_t271 and _t271 == _t271)) else _t271)
				J.fcall(ok_7, [J.mc_every(plans, _f266), "valid plans"])
				var _f272 = func(p_2 = null):
					return (p_2.get("di") if p_2 is Dictionary else J.g(p_2, "di"))
				var _f273 = func(p_3 = null):
					return (p_3.get("tier") if p_3 is Dictionary else J.g(p_3, "tier"))
				var _t274 = J.ge(J.g(J.new_obj("Set", [J.mc_map(plans, _f272)]), "size"), 4.0)
				var _f275 = func(p_4 = null):
					return J.eq(J.length_((p_4.get("mods") if p_4 is Dictionary else J.g(p_4, "mods"))), 2.0)
				var _t276 = (J.eq(J.g(J.new_obj("Set", [J.mc_map(plans, _f273)]), "size"), 3.0) if (_t274 is Array or _t274 is Dictionary or (_t274 and _t274 == _t274)) else _t274)
				var _f277 = func(p_5 = null):
					return J.eq(J.length_((p_5.get("mods") if p_5 is Dictionary else J.g(p_5, "mods"))), 1.0)
				var _t278 = (J.mc_some(plans, _f275) if (_t276 is Array or _t276 is Dictionary or (_t276 and _t276 == _t276)) else _t276)
				J.fcall(ok_7, [(J.mc_some(plans, _f277) if (_t278 is Array or _t278 is Dictionary or (_t278 and _t278 == _t278)) else _t278), "variety over 40 weeks"])
				J.fcall(fresh_6, [])
				var a_14 = J.fcall(open, [50.0, 8.0])
				J.fcall(fresh_6, [])
				J.fcall(eq_7, [J.fcall(canon_4, [J.fcall(open, [50.0, 10.0])]), J.fcall(canon_4, [a_14]), "the same week gives the same Trial"])
				var lv_2 = (a_14.get("lv") if a_14 is Dictionary else J.g(a_14, "lv"))
				J.fcall(setLvl_6, [60.0])
				J.fcall(eq_7, [J.g(L_GameRivalTrials.trialPlan(), "lv"), lv_2, "fixed for the week once picked"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 15.0
				else: J.sk(L_GameData.S, "day", 15.0)
				J.fcall(ok_7, [J.eq(J.g(L_GameRivalTrials.trialPlan(), "w"), 3.0), "a new week picks again"])
			return J.fcall(J.get_global("steps"), [["open once the Throne of Ash has fallen (kept through New Game+), with a Gates sub-tab and a tip", _f255], ["each week (days 1-7, 8-14, ...) picks one cleared gate, a tier and one or two curses from a hash of the week, fixed once picked", _f261]])
		J.fcall(test_7, ["Trials: open once the Throne of Ash has fallen (kept through New Game+), with a Gates sub-tab and a tip (and 1 more)", _f254])
		var _f279 = func():
			var _f280 = func():
				J.fcall(open, [50.0, 2.0])
				J.fcall(seed__6, [1.0])
				J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
				var a_15 = J.fcall(allRooms, [])
				J.fcall(ok_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
				J.fcall(nextDay, [])
				J.fcall(seed__6, [999.0])
				J.fcall(fix_6, [0.3])
				J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
				var b_17 = J.fcall(allRooms, [])
				J.fcall(eq_7, [J.mc_join(b_17, "/"), J.mc_join(a_15, "/"), "same rooms"])
				var seed1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tseed")
				J.fcall(nextDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				J.fcall(seed__6, [5.0])
				J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
				J.fcall(ok_7, [(not J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tseed"), seed1)), "a new week, new rooms"])
				J.fcall(fresh_6, [])
				J.fcall(open, [50.0, 3.0])
				var _f281 = func():
					return 0.42
				var f_2 = _f281
				J.sk(J.builtin("Math"), "random", f_2)
				L_GameRivalTrials.startTrial()
				J.fcall(ok_7, [J.eq(J.g(J.builtin("Math"), "random"), f_2), "the game's dice are given back after a Trial room"])
			var _f282 = func():
				var p_6 = J.fcall(open, [50.0, 4.0])
				var w_4 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
				J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
				J.fcall(eq_7, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w_4) - 1.0)])
				J.fcall(eq_7, [J.g(L_GameRivalTrials.tri(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				J.fcall(eq_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms"), 4.0])
				J.fcall(eq_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat"), (p_6.get("tier") if p_6 is Dictionary else J.g(p_6, "tier"))])
				J.fcall(eq_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod"), J.gi((p_6.get("mods") if p_6 is Dictionary else J.g(p_6, "mods")), 0.0)])
				J.fcall(eq_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod2"), (J.gi((p_6.get("mods") if p_6 is Dictionary else J.g(p_6, "mods")), 1.0) if J.t(J.gi((p_6.get("mods") if p_6 is Dictionary else J.g(p_6, "mods")), 1.0)) else null)])
				var _f283 = func(k_8 = null):
					return J.fcall(ok_7, [L_GameGateRules.hasRunMod(k_8), ("curse " + J.s(k_8))])
				J.mc_forEach((p_6.get("mods") if p_6 is Dictionary else J.g(p_6, "mods")), _f283)
				J.fcall(ok_7, [(not J.t(L_GameGateRules.omen())), "no omen reaches a Trial"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(ok_7, [J.mc_test(_RE46, J.fcall(renderAll_7, ["battle"])), "battle header"])
				var gold_ = J.g(L_GameData.S, "gold")
				J.fcall(killRoom, [])
				var r_22 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(ok_7, [((not J.t((r_22.get("event") if r_22 is Dictionary else J.g(r_22, "event")))) if J.t((not J.t((r_22.get("doors") if r_22 is Dictionary else J.g(r_22, "doors"))))) else (not J.t((r_22.get("doors") if r_22 is Dictionary else J.g(r_22, "doors"))))), "no doors, no events"])
				J.fcall(eq_7, [J.length_((r_22.get("corpses") if r_22 is Dictionary else J.g(r_22, "corpses"))), 0.0, "no bodies"])
				J.fcall(eq_7, [J.length_((r_22.get("spoils") if r_22 is Dictionary else J.g(r_22, "spoils"))), 0.0, "no gear"])
				J.fcall(eq_7, [J.g(L_GameData.S, "gold"), gold_, "no gold"])
				J.fcall(invariants_5, ["trial raise"])
				var h_16 = J.fcall(renderAll_7, ["trial raise"])
				var _t284 = J.mc_test(_RE47, h_16)
				var _t285 = (J.mc_test(_RE48, h_16) if (_t284 is Array or _t284 is Dictionary or (_t284 and _t284 == _t284)) else _t284)
				var _t286 = (J.mc_test(_RE49, h_16) if (_t285 is Array or _t285 is Dictionary or (_t285 and _t285 == _t285)) else _t285)
				J.fcall(ok_7, [((not J.mc_test(_RE50, h_16)) if (_t286 is Array or _t286 is Dictionary or (_t286 and _t286 == _t286)) else _t286)])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(ok_7, [(not J.t(L_GameRivalTrials.startTrial())), "once a day"])
				var _o287 = L_GameData.S
				var _t288 = J.n((_o287.get("day") if _o287 is Dictionary else J.g(_o287, "day")))
				if _o287 is Dictionary: _o287["day"] = _t288 + 1.0
				else: J.sk(_o287, "day", _t288 + 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				J.fcall(ok_7, [(not J.t(L_GameRivalTrials.startTrial())), "needs a watch"])
				J.fcall(fresh_6, [])
				J.fcall(open, [50.0, 4.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 1.0)
				J.fcall(ok_7, [(not J.t(L_GameRivalTrials.trialReady())), "the gate must be open to you"])
			return J.fcall(J.get_global("steps"), [["every attempt in a week faces the same rooms and foes, whatever the dice did before; other systems keep their own dice", _f280], ["one watch, at most once a day; four straight rooms with no doors, events, raising, gear or gold; both curses work", _f282]])
		J.fcall(test_7, ["Trials: every attempt in a week faces the same rooms and foes, whatever the dice did before; other systems keep their own dice (and 1 more)", _f279])
		var _f289 = func():
			var p_7 = J.fcall(open, [50.0, 1.0])
			var m_14 = J.fcall(mkMinion_5, [{"lvl": 40.0}])
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_15 = 0.0
			var _first290 = true
			while true:
				if not _first290:
					i_15 = J.n(i_15) + 1.0
					pass
				_first290 = false
				if not (J.lt(i_15, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 37.0)
			if m_14 is Dictionary: m_14["hp"] = 0.0
			else: J.sk(m_14, "hp", 0.0)
			var gold__1 = J.g(L_GameData.S, "gold")
			var dust_ = ((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)
			J.fcall(killRoom, [])
			var r_23 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(ok_7, [(r_23.get("cleared") if r_23 is Dictionary else J.g(r_23, "cleared"))])
			J.fcall(eq_7, [(r_23.get("downs") if r_23 is Dictionary else J.g(r_23, "downs")), 1.0])
			J.fcall(eq_7, [J.g((r_23.get("trialRes") if r_23 is Dictionary else J.g(r_23, "trialRes")), "s"), J.add(37.0, L_GameRivalTrials.TRIAL_DOWN)])
			J.fcall(eq_7, [L_GameRivalTrials.trialScore(r_23), 42.0])
			J.fcall(eq_7, [(J.n(J.g(L_GameData.S, "gold")) - J.n(gold__1)), L_GameRivalTrials.clearGold((p_7.get("di") if p_7 is Dictionary else J.g(p_7, "di"))), "gold like one clear"])
			J.fcall(eq_7, [(J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n(dust_)), L_GameRivalTrials.clearDust((p_7.get("di") if p_7 is Dictionary else J.g(p_7, "di"))), "bone dust like one clear"])
			var h_17 = J.fcall(renderAll_7, ["result"])
			var _t291 = J.mc_test(_RE51, h_17)
			var _t292 = (J.mc_test(_RE52, h_17) if (_t291 is Array or _t291 is Dictionary or (_t291 and _t291 == _t291)) else _t291)
			var _t293 = (J.mc_test(_RE53, h_17) if (_t292 is Array or _t292 is Dictionary or (_t292 and _t292 == _t292)) else _t292)
			J.fcall(ok_7, [(J.mc_test(_RE54, h_17) if (_t293 is Array or _t293 is Dictionary or (_t293 and _t293 == _t293)) else _t293), "the breakdown"])
			var T_ = L_GameRivalTrials.tri()
			J.fcall(eq_7, [J.length_((T_.get("log") if T_ is Dictionary else J.g(T_, "log"))), 1.0])
			J.fcall(eq_7, [J.g(J.gi((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0), "s"), 42.0])
			J.fcall(eq_7, [J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "s"), 42.0])
			J.fcall(eq_7, [J.g(J.gi((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0), "paid"), 1.0])
			L_GameRuns.returnTown()
			J.fcall(invariants_5, ["done"])
			var _o294 = L_GameData.S
			var _t295 = J.n((_o294.get("day") if _o294 is Dictionary else J.g(_o294, "day")))
			if _o294 is Dictionary: _o294["day"] = _t295 + 1.0
			else: J.sk(_o294, "day", _t295 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_16 = 0.0
			var _first296 = true
			while true:
				if not _first296:
					i_16 = J.n(i_16) + 1.0
					pass
				_first296 = false
				if not (J.lt(i_16, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 20.0)
			var g2 = J.g(L_GameData.S, "gold")
			J.fcall(killRoom, [])
			J.fcall(eq_7, [J.g(L_GameData.S, "gold"), g2, "nothing for a repeat"])
			J.fcall(eq_7, [J.g(J.gi((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0), "s"), 20.0, "a better score replaces the week's best"])
			J.fcall(eq_7, [J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "s"), 20.0])
			J.fcall(ok_7, [(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trialRes"), "better") if J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trialRes"), "better")) else J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trialRes"), "record"))])
			L_GameRuns.returnTown()
			var _o297 = L_GameData.S
			var _t298 = J.n((_o297.get("day") if _o297 is Dictionary else J.g(_o297, "day")))
			if _o297 is Dictionary: _o297["day"] = _t298 + 1.0
			else: J.sk(_o297, "day", _t298 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			L_GameRuns.defeat()
			J.fcall(eq_7, [J.g(J.gi((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0), "s"), 20.0, "a fall scores nothing"])
			J.fcall(eq_7, [J.length_((T_.get("log") if T_ is Dictionary else J.g(T_, "log"))), 1.0])
			L_GameRuns.returnTown()
			var _o299 = L_GameData.S
			var _t300 = J.n((_o299.get("day") if _o299 is Dictionary else J.g(_o299, "day")))
			if _o299 is Dictionary: _o299["day"] = _t300 + 1.0
			else: J.sk(_o299, "day", _t300 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_17 = 0.0
			var _first301 = true
			while true:
				if not _first301:
					i_17 = J.n(i_17) + 1.0
					pass
				_first301 = false
				if not (J.lt(i_17, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 60.0)
			J.fcall(killRoom, [])
			J.fcall(eq_7, [J.g(J.gi((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0), "s"), 20.0, "a worse score does not replace it"])
			L_GameRuns.returnTown()
			var _f302 = func(x_10 = null):
				return J.eq((x_10.get("trial") if x_10 is Dictionary else J.g(x_10, "trial")), 1.0)
			J.fcall(ok_7, [J.mc_some((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), _f302), "the history marks Trial runs"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hist"
			else: J.sk(L_UiIcons.ui, "tab", "hist")
			J.fcall(ok_7, [J.mc_test(_RE55, J.fcall(renderAll_7, ["hist"]))])
			J.fcall(ok_7, [(not (J.t(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast")) and J.t(J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), (p_7.get("di") if p_7 is Dictionary else J.g(p_7, "di")))))), "a Trial is not a fastest clear"])
		J.fcall(test_7, ["Trials: score is turns plus 5 per minion downed; a fall scores nothing; first completion each week pays once", _f289])
		var _f303 = func():
			var p_8 = J.fcall(open, [50.0, 6.0])
			var T__1 = L_GameRivalTrials.tri()
			if T__1 is Dictionary: T__1["log"] = [{"w": 1.0, "di": (p_8.get("di") if p_8 is Dictionary else J.g(p_8, "di")), "t": (p_8.get("tier") if p_8 is Dictionary else J.g(p_8, "tier")), "s": 31.0, "day": 6.0, "paid": 1.0}]
			else: J.sk(T__1, "log", [{"w": 1.0, "di": (p_8.get("di") if p_8 is Dictionary else J.g(p_8, "di")), "t": (p_8.get("tier") if p_8 is Dictionary else J.g(p_8, "tier")), "s": 31.0, "day": 6.0, "paid": 1.0}])
			if T__1 is Dictionary: T__1["best"] = {"s": 31.0, "day": 6.0, "w": 1.0, "di": (p_8.get("di") if p_8 is Dictionary else J.g(p_8, "di")), "t": (p_8.get("tier") if p_8 is Dictionary else J.g(p_8, "tier"))}
			else: J.sk(T__1, "best", {"s": 31.0, "day": 6.0, "w": 1.0, "di": (p_8.get("di") if p_8 is Dictionary else J.g(p_8, "di")), "t": (p_8.get("tier") if p_8 is Dictionary else J.g(p_8, "tier"))})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_18 = J.fcall(renderAll_7, ["rec"])
			var _t304 = J.mc_test(_RE56, h_18)
			var _t305 = (J.mc_test(_RE57, h_18) if (_t304 is Array or _t304 is Dictionary or (_t304 and _t304 == _t304)) else _t304)
			var _t306 = (J.mc_test(_RE58, h_18) if (_t305 is Array or _t305 is Dictionary or (_t305 and _t305 == _t305)) else _t305)
			J.fcall(ok_7, [(J.mc_test(_RE59, h_18) if (_t306 is Array or _t306 is Dictionary or (_t306 and _t306 == _t306)) else _t306)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(L_GamePlayer.save, [])
			L_GameData.S = null
			L_GamePlayer.loadGame()
			J.fcall(eq_7, [J.g(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "best"), "s"), 31.0])
			J.fcall(eq_7, [J.length_(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "log")), 1.0])
			var bad = L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"trials": {"cur": {"w": 1.0, "di": 9.0}, "day": "x", "log": [{"w": 1.0, "di": 0.0, "t": 9.0, "s": 3.0, "day": 1.0}, 5.0, {"w": 2.0, "di": 1.0, "t": 1.0, "s": 7.0, "day": 9.0, "paid": "yes"}], "best": {"s": (-1.0)}}}]))
			J.fcall(eq_7, [J.g((bad.get("trials") if bad is Dictionary else J.g(bad, "trials")), "cur"), null])
			J.fcall(eq_7, [J.g((bad.get("trials") if bad is Dictionary else J.g(bad, "trials")), "day"), 0.0])
			J.fcall(eq_7, [J.length_(J.g((bad.get("trials") if bad is Dictionary else J.g(bad, "trials")), "log")), 1.0])
			J.fcall(eq_7, [J.g(J.gi(J.g((bad.get("trials") if bad is Dictionary else J.g(bad, "trials")), "log"), 0.0), "paid"), 1.0])
			J.fcall(eq_7, [J.g((bad.get("trials") if bad is Dictionary else J.g(bad, "trials")), "best"), null])
			var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del(old, "trials")
			J.fcall(eq_7, [J.fcall(canon_4, [J.g(L_GamePlayer.normalizeSave(old), "trials")]), J.fcall(canon_4, [L_GameRivalTrials.trialDef()])])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_7, [L_GamePlayer.startNGP()])
			J.fcall(eq_7, [J.g(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "best"), "s"), 31.0, "kept through New Game+"])
			J.fcall(eq_7, [J.length_(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "log")), 1.0])
			J.fcall(eq_7, [J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "cur"), null])
			J.fcall(eq_7, [J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "day"), 0.0])
			J.fcall(invariants_5, ["ngp"])
		J.fcall(test_7, ["Trials: records on the Records page, kept through New Game+; saves repair bad Trial data", _f303])
		var _f307 = func():
			var p_9 = J.fcall(open, [50.0, 3.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "trial"
			else: J.sk(L_UiIcons.ui, "gsub", "trial")
			var h_19 = [null]
			h_19[0] = J.fcall(renderAll_7, ["trial card"])
			var _t308 = J.mc_test(_RE60, h_19[0])
			var _t309 = (J.mc_test(_RE61, h_19[0]) if (_t308 is Array or _t308 is Dictionary or (_t308 and _t308 == _t308)) else _t308)
			var _t310 = (J.mc_includes(h_19[0], J.g(J.gi(L_GameData.DUNGEONS, (p_9.get("di") if p_9 is Dictionary else J.g(p_9, "di"))), "name")) if (_t309 is Array or _t309 is Dictionary or (_t309 and _t309 == _t309)) else _t309)
			var _f311 = func(k_9 = null):
				return J.mc_includes(h_19[0], J.g(J.gi(L_GameGateRules.MODS, k_9), "name"))
			var _t312 = (J.mc_includes(h_19[0], J.g(J.gi(L_GameGateRules.HEAT, (p_9.get("tier") if p_9 is Dictionary else J.g(p_9, "tier"))), "name")) if (_t310 is Array or _t310 is Dictionary or (_t310 and _t310 == _t310)) else _t310)
			J.fcall(ok_7, [(J.mc_every((p_9.get("mods") if p_9 is Dictionary else J.g(p_9, "mods")), _f311) if (_t312 is Array or _t312 is Dictionary or (_t312 and _t312 == _t312)) else _t312), "gate, tier and curses"])
			var _t313 = J.mc_test(_RE62, h_19[0])
			var _t314 = (J.mc_test(_RE63, h_19[0]) if (_t313 is Array or _t313 is Dictionary or (_t313 and _t313 == _t313)) else _t313)
			var _t315 = (J.mc_test(_RE64, h_19[0]) if (_t314 is Array or _t314 is Dictionary or (_t314 and _t314 == _t314)) else _t314)
			J.fcall(ok_7, [((not J.mc_test(_RE65, h_19[0])) if (_t315 is Array or _t315 is Dictionary or (_t315 and _t315 == _t315)) else _t315), "records and Enter"])
			J.mcall(L_UiInput.ACTIONS, "trial", [])
			J.fcall(eq_7, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(ok_7, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial")])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "trial"
			else: J.sk(L_UiIcons.ui, "gsub", "trial")
			h_19[0] = J.fcall(renderAll_7, ["tried"])
			var _t316 = J.mc_test(_RE65, h_19[0])
			J.fcall(ok_7, [(J.mc_test(_RE66, h_19[0]) if (_t316 is Array or _t316 is Dictionary or (_t316 and _t316 == _t316)) else _t316)])
			J.mcall(L_UiInput.ACTIONS, "gsub", ["trial"])
			J.fcall(eq_7, [(L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")), "trial"])
			var c_6 = J.fcall(cdx_6, ["trials"])
			var _t317 = J.mc_test(_RE67, c_6)
			J.fcall(ok_7, [(J.mc_test(_RE68, c_6) if (_t317 is Array or _t317 is Dictionary or (_t317 and _t317 == _t317)) else _t317)])
			var _f318 = func(x_11 = null):
				return J.eq((x_11[0] if x_11 is Array and x_11.size() > 0 else J.gi(x_11, 0.0)), "Trials")
			J.fcall(ok_7, [J.gi(J.mc_find(L_UiPanels.HELP_LATER(), _f318), 2.0)])
			for s_4 in J.iter(["Trial", "Your best this week", "Enter the Trial", "Trial complete: 33 turns, 2 minions downed", "The Trial of week 3 begins in the Rat Warren.", "Trial, week 2", "Room 2/4 cleared", "No bodies rise in a Trial. On to the next room."]):
				J.fcall(ok_7, [(not J.eq(L_UiView.trText(s_4), s_4)), ("Turkish for: " + J.s(s_4))])
				pass
		J.fcall(test_7, ["Trials: the Gates card, Codex page, How to play line and Turkish", _f307])
		var _f319 = func():
			var a_16 = L_GamePlayer.mobStats(5.0, 1.0, 1.0, 1.0, false, false)
			var b_18 = L_GamePlayer.mobStats(1.0, 1.0, 1.0, 1.0, false, false)
			var L__3 = [{"maxHp": 1000.0, "hp": 1000.0, "atk": 100.0}]
			L_GameRivalTrials.trialPow(L__3, 1.0)
			J.fcall(eq_7, [J.g((L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0)), "maxHp"), J.m_round(J.div((1000.0 * J.n((a_16.get("hp") if a_16 is Dictionary else J.g(a_16, "hp")))), J.n((b_18.get("hp") if b_18 is Dictionary else J.g(b_18, "hp"))))), "HP like the Throne"])
			J.fcall(eq_7, [J.g((L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0)), "atk"), J.m_round(J.div((J.div((100.0 * J.n((a_16.get("atk") if a_16 is Dictionary else J.g(a_16, "atk")))), J.n((b_18.get("atk") if b_18 is Dictionary else J.g(b_18, "atk")))) * J.n(J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), 5.0))), J.n(J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), 1.0)))), "attack like the Throne"])
			J.fcall(eq_7, [J.g((L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0)), "hp"), J.g((L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0)), "maxHp")])
			var T5 = [{"maxHp": 1000.0, "hp": 1000.0, "atk": 100.0}]
			L_GameRivalTrials.trialPow(T5, 5.0)
			J.fcall(eq_7, [J.g((T5[0] if T5 is Array and T5.size() > 0 else J.gi(T5, 0.0)), "maxHp"), 1000.0, "the Throne itself is unchanged"])
			J.fcall(setLvl_6, [50.0])
			var t_10 = 0.0
			var _first320 = true
			while true:
				if not _first320:
					t_10 = J.n(t_10) + 1.0
					pass
				_first320 = false
				if not (J.lt(t_10, L_GameRivalTrials.TRIAL_TIERS)):
					break
				J.fcall(eq_7, [L_GameRivalTrials.trialLv(0.0, t_10), J.m_max_v([J.g((L_GameData.RK[0] if L_GameData.RK is Array and L_GameData.RK.size() > 0 else J.gi(L_GameData.RK, 0.0)), "lv"), (50.0 - (J.n(L_GameData.tierRec(5.0, t_10)) - J.n(J.g((L_GameData.RK[5] if L_GameData.RK is Array and L_GameData.RK.size() > 5 else J.gi(L_GameData.RK, 5.0)), "lv"))))]), ("tier " + J.s(t_10))])
				pass
			J.fcall(ok_7, [J.gt(L_GameRivalTrials.trialLv(2.0, 0.0), L_GameRivalTrials.trialLv(2.0, 2.0)), "a harder tier stands lower"])
			J.fcall(setLvl_6, [3.0])
			J.fcall(eq_7, [L_GameRivalTrials.trialLv(3.0, 0.0), J.g((L_GameData.RK[3] if L_GameData.RK is Array and L_GameData.RK.size() > 3 else J.gi(L_GameData.RK, 3.0)), "lv"), "never below the gate's own level"])
			var p_10 = J.fcall(open, [50.0, 1.0])
			if p_10 is Dictionary: p_10["mods"] = ["fury"]
			else: J.sk(p_10, "mods", ["fury"])
			if p_10 is Dictionary: p_10["tier"] = 1.0
			else: J.sk(p_10, "tier", 1.0)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			J.fcall(eq_7, [L_GameData.foeArmor(), J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 5.0), "the Throne's armor"])
			J.fcall(eq_7, [L_GameGateRules.foeHeat(), J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe"), "the curse adds no multiplier"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": 1.0, "mod": "fury", "heat": 1.0, "rooms": 4.0}
			else: J.sk(L_GameData.S, "run", {"di": 1.0, "mod": "fury", "heat": 1.0, "rooms": 4.0})
			J.fcall(near_6, [L_GameGateRules.foeHeat(), (J.n(J.g((L_GameGateRules.HEAT[1] if L_GameGateRules.HEAT is Array and L_GameGateRules.HEAT.size() > 1 else J.gi(L_GameGateRules.HEAT, 1.0)), "foe")) * J.n(L_GameGateRules.DAMNED_FOE)), 1.0e-9, "a cursed gate run still does"])
			var _f321 = func(lv_3 = null):
				var o_2 = J.new_obj("Set", [])
				var w_5 = 1.0
				var _first322 = true
				while true:
					if not _first322:
						w_5 = J.n(w_5) + 1.0
						pass
					_first322 = false
					if not (J.le(w_5, 40.0)):
						break
					J.fcall(fresh_6, [])
					J.mc_add(o_2, J.g(J.fcall(open, [lv_3, (((J.n(w_5) - 1.0) * 7.0) + 1.0)]), "tier"))
					pass
				return o_2
			var tiers = _f321
			var o_3 = J.fcall(tiers, [(J.n(L_GameData.tierRec(5.0, 1.0)) - 1.0)])
			J.fcall(eq_7, [J.mc_join(J.concat_all([J.to_array(o_3)])), "0", "below the Throne's Hard advice: Normal only"])
			o_3 = J.fcall(tiers, [(J.n(L_GameData.tierRec(5.0, 2.0)) - 1.0)])
			var _t323 = J.mc_has(o_3, 1.0)
			J.fcall(ok_7, [((not J.mc_has(o_3, 2.0)) if (_t323 is Array or _t323 is Dictionary or (_t323 and _t323 == _t323)) else _t323), "Hard, not yet Brutal"])
		J.fcall(test_7, ["Trials: foes fight at the Throne of Ash's strength, at a fair level for the tier; never above the tier your level is advised; curses add no foe multiplier", _f319])
		var _f324 = func():
			var p_11 = J.fcall(open, [50.0, 1.0])
			var key = L_GameRivalTrials.trialHeartKey((p_11.get("di") if p_11 is Dictionary else J.g(p_11, "di")))
			var n_12 = L_GameRivalTrials.trialHearts((p_11.get("tier") if p_11 is Dictionary else J.g(p_11, "tier")))
			J.fcall(eq_7, [key, ("b:" + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (p_11.get("di") if p_11 is Dictionary else J.g(p_11, "di"))), "boss"), 0.0)))])
			J.fcall(eq_7, [J.mc_join(J.mc_map([0.0, 1.0, 2.0], J.fv(L_GameRivalTrials.trialHearts))), "1,2,3"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "trial"
			else: J.sk(L_UiIcons.ui, "gsub", "trial")
			var h_20 = J.fcall(renderAll_7, ["card"])
			J.fcall(ok_7, [J.mc_includes(h_20, (((("Par " + J.s(L_GameRivalTrials.TRIAL_PAR)) + ": the first score at or under it this week also pays ") + J.s(n_12)) + " Heart")), "the card"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_18 = 0.0
			var _first325 = true
			while true:
				if not _first325:
					i_18 = J.n(i_18) + 1.0
					pass
				_first325 = false
				if not (J.lt(i_18, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", J.add(L_GameRivalTrials.TRIAL_PAR, 1.0))
			J.fcall(killRoom, [])
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key), null, "over par: no hearts"])
			J.fcall(ok_7, [J.mc_test(_RE69, J.fcall(renderAll_7, ["over"])), "told the par"])
			L_GameRuns.returnTown()
			var _o326 = L_GameData.S
			var _t327 = J.n((_o326.get("day") if _o326 is Dictionary else J.g(_o326, "day")))
			if _o326 is Dictionary: _o326["day"] = _t327 + 1.0
			else: J.sk(_o326, "day", _t327 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_19 = 0.0
			var _first328 = true
			while true:
				if not _first328:
					i_19 = J.n(i_19) + 1.0
					pass
				_first328 = false
				if not (J.lt(i_19, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", L_GameRivalTrials.TRIAL_PAR)
			J.fcall(killRoom, [])
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key), n_12, "at par: the hearts"])
			J.fcall(eq_7, [J.g(J.gi(J.g(L_GameRivalTrials.tri(), "log"), 0.0), "hp"), 1.0])
			J.fcall(eq_7, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trialRes"), "h"), n_12])
			J.fcall(eq_7, [L_GamePlayer.T_("trialHearts"), n_12, "counted"])
			var _f329 = func(e_29 = null):
				return J.eq((e_29.get("m") if e_29 is Dictionary else J.g(e_29, "m")), (((((((("Par " + J.s(L_GameRivalTrials.TRIAL_PAR)) + " beaten: +") + J.s(n_12)) + " Heart") + ("" if (n_12 is float and n_12 == 1.0) else "s")) + " of ") + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (p_11.get("di") if p_11 is Dictionary else J.g(p_11, "di"))), "boss"), 0.0))) + "."))
			J.fcall(ok_7, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f329), "logged"])
			h_20 = J.fcall(renderAll_7, ["par"])
			J.fcall(ok_7, [J.mc_includes(h_20, (("Par " + J.s(L_GameRivalTrials.TRIAL_PAR)) + " beaten")), "the result"])
			L_GameRuns.returnTown()
			h_20 = J.fcall(renderAll_7, ["paid"])
			J.fcall(ok_7, [J.mc_test(_RE70, h_20), "the card says paid"])
			var _o330 = L_GameData.S
			var _t331 = J.n((_o330.get("day") if _o330 is Dictionary else J.g(_o330, "day")))
			if _o330 is Dictionary: _o330["day"] = _t331 + 1.0
			else: J.sk(_o330, "day", _t331 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_7, [L_GameRivalTrials.startTrial()])
			var i_20 = 0.0
			var _first332 = true
			while true:
				if not _first332:
					i_20 = J.n(i_20) + 1.0
					pass
				_first332 = false
				if not (J.lt(i_20, 3.0)):
					break
				J.fcall(killRoom, [])
				L_GameRuns.descend()
				pass
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tt", 1.0)
			J.fcall(killRoom, [])
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key), n_12, "once a week"])
			L_GameRuns.returnTown()
			var g_10 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_7, [J.g(J.gi(J.g((g_10.get("trials") if g_10 is Dictionary else J.g(g_10, "trials")), "log"), 0.0), "hp"), 1.0, "kept by saves"])
			J.sk(J.gi(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "log"), 0.0), "hp", "x")
			J.fcall(eq_7, [J.g(J.gi(J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "trials"), "log"), 0.0), "hp"), 1.0, "truthy junk reads as paid"])
			J.sk(J.gi(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "log"), 0.0), "hp", 0.0)
			J.fcall(eq_7, [J.g(J.gi(J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "trials"), "log"), 0.0), "hp"), 0.0])
			var c_7 = J.fcall(cdx_6, ["trials"])
			var _t333 = J.mc_includes(c_7, (("The first score at or under " + J.s(L_GameRivalTrials.TRIAL_PAR)) + " each week pays Hearts"))
			J.fcall(ok_7, [(J.mc_includes(c_7, "fight as hard as the Throne of Ash") if (_t333 is Array or _t333 is Dictionary or (_t333 and _t333 == _t333)) else _t333), "Codex"])
			J.fcall(ok_7, [J.mc_startsWith(L_UiView.trText("Par 8 beaten: +2 Hearts of The Crypt Warden."), "Hedef puan 8 geçildi"), "Turkish log"])
			J.fcall(ok_7, [J.mc_startsWith(L_UiView.trText("Par 8: the first score at or under it this week also pays 1 Heart of The Rat King (for Awakening)."), "Hedef puan 8:"), "Turkish card"])
		J.fcall(test_7, ["Trials: par pays the gate boss's hearts once a week (more on harder tiers), shown on the card, the result, the log and the Codex; saves keep it", _f324])
	J.fcall(_f242, [])

static var _RE0 = J.re("Inside", "")
static var _RE1 = J.re("XP", "")
static var _RE2 = J.re("rest", "")
static var _RE3 = J.re("data-a=\"door\" data-k=\"elite\"", "")
static var _RE4 = J.re("<small>Lv \\d+<\\/small>", "")
static var _RE5 = J.re("the curse feeds on it", "")
static var _RE6 = J.re("Cursed and Brutal: the curse feeds on it", "")
static var _RE7 = J.re("data-a=\"heat\" data-k=\"0\\|2\"", "")
static var _RE8 = J.re("not the master you came for", "")
static var _RE9 = J.re("children ate", "")
static var _RE10 = J.re("class=\"ico r0 boss secret", "")
static var _RE11 = J.re("is slain", "")
static var _RE12 = J.re("devours", "")
static var _RE13 = J.re("Death&#39;s Toll|Death's Toll", "")
static var _RE14 = J.re("data-a=\"ult\" data-k=\"rise\"", "")
static var _RE15 = J.re("data-a=\"act\" data-k=\"ult\"", "")
static var _RE16 = J.re("Death's Toll", "")
static var _RE17 = J.re("The Pantheon", "")
static var _RE18 = J.re("The Profane", "")
static var _RE19 = J.re("rank 0\\/5", "")
static var _RE20 = J.re("faith-l dis", "")
static var _RE21 = J.re("^g\\d|boss", "")
static var _RE22 = J.re("Boss: <b>\\?\\?\\?<\\/b>", "")
static var _RE23 = J.re("g-boss unknown", "")
static var _RE24 = J.re("Best \\d+ turns", "")
static var _RE25 = J.re("Beaten", "")
static var _RE26 = J.re("Tier mix unknown", "")
static var _RE27 = J.re("class=\"g-det\"", "")
static var _RE28 = J.re("data-a=\"gdet\" data-k=\"0\" aria-expanded=\"true\"", "")
static var _RE29 = J.re("class=\"curse-line\" title=\"Cursed: Volatile dead\\. [^\"]+\"><b class=\"curse-tag\"><i aria-hidden=\"true\">&#9760;<\\/i> Volatile dead<\\/b> Foes \\+15% &middot; gold x2", "")
static var _RE30 = J.re("class=\"g-head gs-g0\" aria-hidden=\"true\">", "")
static var _RE31 = J.re("g-por gate-mark", "")
static var _RE32 = J.re("g-por unknown", "")
static var _RE33 = J.re("g-seal", "")
static var _RE34 = J.re("data-a=\"enter\" data-k=\"5\" disabled", "")
static var _RE35 = J.re("omen-line[\\s\\S]*Pale Tide", "")
static var _RE36 = J.re("Today", "")
static var _RE37 = J.re("match", "")
static var _RE38 = J.re("Nothing in the Codex mentions", "")
static var _RE39 = J.re("^The ", "")
static var _RE40 = J.re("New record: biggest hit, 200", "")
static var _RE41 = J.re("Rat Warren in 12 turns", "")
static var _RE42 = J.re("misses you in the dark", "")
static var _RE43 = J.re("Bone Harvest: \\+1 bone dust", "")
static var _RE44 = J.re("data-k=\"trial\"", "")
static var _RE45 = J.re("data-a=\"tab\" data-k=\"trial\"", "")
static var _RE46 = J.re("Trial &middot; Room 1\\/4 &middot; Turn 1", "")
static var _RE47 = J.re("Trial &middot; ", "")
static var _RE48 = J.re("No bodies rise in a Trial", "")
static var _RE49 = J.re("Leave the Trial", "")
static var _RE50 = J.re("data-a=\"door\"", "")
static var _RE51 = J.re("Turns taken", "")
static var _RE52 = J.re("Minions downed", "")
static var _RE53 = J.re("<b>42<\\/b>", "")
static var _RE54 = J.re("First completion this week", "")
static var _RE55 = J.re("Trial, week 1", "")
static var _RE56 = J.re("<p class=\"group-h\">Trials<\\/p>", "")
static var _RE57 = J.re("Best ever", "")
static var _RE58 = J.re("Week 1", "")
static var _RE59 = J.re("<b>31<\\/b>", "")
static var _RE60 = J.re("class=\"win trial-w\"", "")
static var _RE61 = J.re("Trial &middot; Week 1", "")
static var _RE62 = J.re("Your best this week", "")
static var _RE63 = J.re("Your best ever", "")
static var _RE64 = J.re("data-a=\"trial\"", "")
static var _RE65 = J.re("data-a=\"trial\" disabled", "")
static var _RE66 = J.re("You have tried the Trial today", "")
static var _RE67 = J.re("Codex &middot; Trials", "")
static var _RE68 = J.re("plus 5 for each minion downed", "")
static var _RE69 = J.re("Par is \\d+\\. Beat it", "")
static var _RE70 = J.re("Paid this week", "")
