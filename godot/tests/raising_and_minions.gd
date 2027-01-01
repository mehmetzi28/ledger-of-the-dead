# Translated from src/groups/raising-and-minions.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_RaisingAndMinions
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
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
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
				var c = J.fcall(corpse, [{"lvl": 1.0}])
				var base = L_GameRuns.raiseChance(c)
				J.fcall(eq, [base, J.m_round(J.add(L_GameRuns.RAISE_BASE, (4.0 * J.n(L_GameRuns.RAISE_WILL))))])
				J.fcall(eq, [L_GameRuns.RAISE_BASE, 18.0])
				J.fcall(eq, [L_GameRuns.RAISE_WILL, 1.1])
				J.fcall(eq, [L_GameRuns.RAISE_MIN, 1.0])
				J.fcall(eq, [L_GameRuns.RAISE_MAX, 80.0])
				J.fcall(eq, [L_GameRuns.SALT_CAP, 95.0])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 10.0)
				J.fcall(ok, [J.gt(L_GameRuns.raiseChance(c), base)])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 4.0)
				J.fcall(ok, [J.lt(L_GameRuns.raiseChance(J.fcall(corpse, [{"elite": true}])), base)])
				J.fcall(ok, [J.lt(L_GameRuns.raiseChance(J.fcall(corpse, [{"boss": true}])), L_GameRuns.raiseChance(J.fcall(corpse, [{"elite": true}])))])
				var b = J.fcall(corpse, [{"boss": true, "lvl": (-20.0)}])
				var b0 = L_GameRuns.raiseChance(b)
				J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), {"boss": true})
				J.fcall(eq, [L_GameRuns.raiseChance(b), (J.n(b0) - J.n(L_GameRuns.RAISE_BOSS_EACH)), "each boss owned lowers boss raises"])
				J.mc_pop((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				J.fcall(eq, [L_GameRuns.raiseChance(J.fcall(corpse, [{"lvl": 99.0}])), 1.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 99.0)
				J.fcall(eq, [L_GameRuns.raiseChance(c), 80.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 1.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "mastery", 2.0)
				J.fcall(eq, [L_GameRuns.raiseChance(c), J.add(base, 8.0)])
			var _f5 = func():
				var c_1 = J.fcall(corpse, [])
				var b_1 = J.fcall(corpse, [{"boss": true, "name": "The Rat King", "base": "The Rat King", "role": "reaper"}])
				var r = J.fcall(raiseScene, [[c_1, b_1], 5.0])
				J.fcall(fix, [0.0])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P_ is Dictionary: P_["mana"] = 100.0
				else: J.sk(P_, "mana", 100.0)
				L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")))
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.fcall(eq, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), (100.0 - J.n(L_GameRuns.raiseCost(c_1)))])
				J.fcall(eq, [(c_1.get("result") if c_1 is Dictionary else J.g(c_1, "result")), "raised"])
				J.fcall(ok, [(c_1.get("tried") if c_1 is Dictionary else J.g(c_1, "tried"))])
				J.fcall(eq, [J.length_(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "traits")), 1.0])
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "hp"), J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "maxHp")])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised"), 1.0])
				J.fcall(eq, [(r.get("raised") if r is Dictionary else J.g(r, "raised")), 1.0])
				L_GameRuns.tryRaise((b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id")))
				var _f6 = func(t = null):
					return (not (t is String and t == "commander"))
				J.fcall(eq, [J.length_(J.mc_filter(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0), "traits"), _f6)), 2.0])
				J.fcall(ok, [(not J.eq(J.gi(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0), "traits"), 0.0), J.gi(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0), "traits"), 1.0)))])
				J.fcall(ok, [(not J.eq(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "nick"), J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0), "nick"))), "unique names"])
				L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")))
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 2.0, "a body can only be tried once"])
			var _f7 = func():
				var c_2 = J.fcall(corpse, [])
				J.fcall(raiseScene, [[c_2]])
				J.fcall(fix, [0.999])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 50.0)
				L_GameRuns.tryRaise((c_2.get("id") if c_2 is Dictionary else J.g(c_2, "id")))
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
				J.fcall(eq, [(c_2.get("result") if c_2 is Dictionary else J.g(c_2, "result")), "failed"])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), (50.0 - J.n(L_GameRuns.raiseCost(c_2)))])
			return J.fcall(J.get_global("steps"), [["chance rises with Will and level, falls for rank, elites and bosses, clamped 1-80", _f4], ["a success adds a named minion with a trait (bosses two)", _f5], ["a failure still spends the mana", _f7]])
		J.fcall(test, ["Raising: chance rises with Will and level, falls for rank, elites and bosses, clamped 1-80; a success adds a named minion with a trait (bosses two) (and 1 more)", _f3])
		var _f8 = func():
			var _f9 = func():
				var c_3 = J.fcall(corpse, [])
				J.fcall(raiseScene, [[c_3]])
				J.fcall(fix, [0.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				L_GameRuns.tryRaise((c_3.get("id") if c_3 is Dictionary else J.g(c_3, "id")))
				J.fcall(ok, [(not J.t((c_3.get("tried") if c_3 is Dictionary else J.g(c_3, "tried"))))])
				J.fcall(ok, [J.mc_test(_RE0, J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "m"))])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
					J.fcall(mkMinion, [{}])
					pass
				L_GameRuns.tryRaise((c_3.get("id") if c_3 is Dictionary else J.g(c_3, "id")))
				J.fcall(ok, [(not J.t((c_3.get("tried") if c_3 is Dictionary else J.g(c_3, "tried"))))])
				J.fcall(ok, [J.mc_test(_RE1, J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "m"))])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), 100.0])
			var _f10 = func():
				var c_4 = J.fcall(corpse, [])
				J.fcall(raiseScene, [[c_4]])
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = 2.0
				else: J.sk(L_GameData.S, "salts", 2.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				J.fcall(eq, [L_GameRuns.saltChance(c_4), J.add(L_GameRuns.raiseChance(c_4), L_GameRuns.SALT_BONUS)])
				J.fcall(eq, [L_GameRuns.saltChance(J.fcall(corpse, [{"lvl": (-99.0)}])), 95.0])
				J.fcall(fix, [J.div(J.n(J.add(L_GameRuns.raiseChance(c_4), 5.0)), 100.0)])
				L_GameRuns.tryRaise((c_4.get("id") if c_4 is Dictionary else J.g(c_4, "id")), true)
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0, "salt turned a miss into a raise"])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 1.0])
			var _f11 = func():
				var c_5 = J.fcall(corpse, [{"armed": true, "name": "Warren Bandit", "base": "Warren Bandit"}])
				J.fcall(raiseScene, [[c_5]])
				J.fcall(fix, [0.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				L_GameRuns.tryRaise((c_5.get("id") if c_5 is Dictionary else J.g(c_5, "id")))
				var m = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(ok, [(m.get("armed") if m is Dictionary else J.g(m, "armed"))])
				J.fcall(eq, [J.mc_join(J.call_static("Object", "keys", [(m.get("eq") if m is Dictionary else J.g(m, "eq"))])), "weapon,armor,relic"])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "armed"), 1.0])
			var _f12 = func():
				J.fcall(eq, [L_GameRuns.raiseCost(J.fcall(corpse, [])), 8.0])
				J.fcall(eq, [L_GameRuns.raiseCost(J.fcall(corpse, [{"rankI": 2.0}])), 14.0])
				J.fcall(eq, [L_GameRuns.raiseCost(J.fcall(corpse, [{"boss": true}])), 12.0])
			var _f13 = func():
				var c_6 = J.fcall(corpse, [])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [c_6])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				J.fcall(fix, [0.0])
				L_GameRuns.tryRaise((c_6.get("id") if c_6 is Dictionary else J.g(c_6, "id")))
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
			return J.fcall(J.get_global("steps"), [["blocked when the army is full or mana is short", _f9], ["Grave Salts add 20% (up to 95%) and are used up", _f10], ["gear-bearers rise with three empty gear slots", _f11], ["cost depends on rank and boss", _f12], ["only possible on the raise screen", _f13]])
		J.fcall(test, ["Raising: blocked when the army is full or mana is short; Grave Salts add 20% (up to 95%) and are used up (and 3 more)", _f8])
		var _f14 = func():
			var _f15 = func():
				var low = J.fcall(corpse, [{"lvl": 1.0}])
				var boss = J.fcall(corpse, [{"boss": true, "name": "The Rat King", "base": "The Rat King", "role": "reaper", "lvl": 3.0}])
				var el = J.fcall(corpse, [{"elite": true, "lvl": 2.0}])
				J.fcall(raiseScene, [[low, boss, el], 20.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 999.0)
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = 2.0
				else: J.sk(L_GameData.S, "salts", 2.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 4.0)
				var cap = L_GamePlayer.slots()
				J.fcall(fix, [0.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var rh = J.fcall(renderAll, ["raise"])
				J.fcall(ok, [J.mc_test(_RE2, rh)])
				J.fcall(ok, [(not J.mc_test(_RE3, rh)), "no undefined on the raise screen"])
				var n = L_GameRuns.raiseBest()
				J.fcall(ok, [J.ge(n, 1.0)])
				J.fcall(ok, [(J.eq((boss.get("result") if boss is Dictionary else J.g(boss, "result")), "raised") if J.t((boss.get("tried") if boss is Dictionary else J.g(boss, "tried"))) else (boss.get("tried") if boss is Dictionary else J.g(boss, "tried"))), "the boss first"])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), (0.0 if J.ge(cap, 2.0) else 1.0), "salts on the boss and elite"])
				J.fcall(ok, [J.le(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), cap)])
				if J.lt(cap, 3.0):
					J.fcall(ok, [(not J.t((low.get("tried") if low is Dictionary else J.g(low, "tried")))), "stops when full"])
					pass
			var _f16 = func():
				J.fcall(setLvl, [1.0])
				var strong = J.fcall(mkMinion, [{"lvl": 5.0}])
				var weak = J.fcall(mkMinion, [{"lvl": 1.0}])
				while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
					J.fcall(mkMinion, [{"lvl": 3.0}])
					pass
				J.fcall(raiseScene, [[J.fcall(corpse, [{}])], 1.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 1.0)
				var h = J.fcall(renderAll, ["full"])
				J.fcall(ok, [J.mc_test(J.new_obj("RegExp", [((("data-a=\"release\" data-k=\"" + J.s((weak.get("uid") if weak is Dictionary else J.g(weak, "uid")))) + "\"[^<]*Release your weakest, ") + J.s((weak.get("nick") if weak is Dictionary else J.g(weak, "nick"))))]), h)])
				J.mcall(L_UiInput.ACTIONS, "release", [J.s((weak.get("uid") if weak is Dictionary else J.g(weak, "uid")))])
				J.fcall(ok, [J.mc_test(_RE4, J.fcall(renderAll, ["confirm"]))])
				J.mcall(L_UiInput.ACTIONS, "release", [J.s((weak.get("uid") if weak is Dictionary else J.g(weak, "uid")))])
				J.fcall(ok, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), weak))])
				J.fcall(ok, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), strong)])
			return J.fcall(J.get_global("steps"), [["\"Raise the best\" tries bodies most valuable first, salts the boss, and stops when the army is full", _f15], ["a full army offers to release its weakest minion right on the raise screen", _f16]])
		J.fcall(test, ["Raising: \"Raise the best\" tries bodies most valuable first, salts the boss, and stops when the army is full (and 1 more)", _f14])
	J.fcall(_f1, [])
	var _f17 = func():
		var _d18 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d18.get("test") if _d18 is Dictionary else J.g(_d18, "test"))
		var ok_1 = (_d18.get("ok") if _d18 is Dictionary else J.g(_d18, "ok"))
		var eq_1 = (_d18.get("eq") if _d18 is Dictionary else J.g(_d18, "eq"))
		var near_1 = (_d18.get("near") if _d18 is Dictionary else J.g(_d18, "near"))
		var _finite_1 = (_d18.get("finite") if _d18 is Dictionary else J.g(_d18, "finite"))
		var _fmt_1 = (_d18.get("fmt") if _d18 is Dictionary else J.g(_d18, "fmt"))
		var _BAD_TEXT_1 = (_d18.get("BAD_TEXT") if _d18 is Dictionary else J.g(_d18, "BAD_TEXT"))
		var _cleanHTML_1 = (_d18.get("cleanHTML") if _d18 is Dictionary else J.g(_d18, "cleanHTML"))
		var _mulberry32_1 = (_d18.get("mulberry32") if _d18 is Dictionary else J.g(_d18, "mulberry32"))
		var _seed__1 = (_d18.get("seed") if _d18 is Dictionary else J.g(_d18, "seed"))
		var fix_1 = (_d18.get("fix") if _d18 is Dictionary else J.g(_d18, "fix"))
		var seq_1 = (_d18.get("seq") if _d18 is Dictionary else J.g(_d18, "seq"))
		var H_1 = (_d18.get("H") if _d18 is Dictionary else J.g(_d18, "H"))
		var _fresh_1 = (_d18.get("fresh") if _d18 is Dictionary else J.g(_d18, "fresh"))
		var setLvl_1 = (_d18.get("setLvl") if _d18 is Dictionary else J.g(_d18, "setLvl"))
		var foe_1 = (_d18.get("foe") if _d18 is Dictionary else J.g(_d18, "foe"))
		var arena_1 = (_d18.get("arena") if _d18 is Dictionary else J.g(_d18, "arena"))
		var mkMinion_1 = (_d18.get("mkMinion") if _d18 is Dictionary else J.g(_d18, "mkMinion"))
		var _corpse_1 = (_d18.get("corpse") if _d18 is Dictionary else J.g(_d18, "corpse"))
		var _raiseScene_1 = (_d18.get("raiseScene") if _d18 is Dictionary else J.g(_d18, "raiseScene"))
		var wear_1 = (_d18.get("wear") if _d18 is Dictionary else J.g(_d18, "wear"))
		var _give_1 = (_d18.get("give") if _d18 is Dictionary else J.g(_d18, "give"))
		var _canon_1 = (_d18.get("canon") if _d18 is Dictionary else J.g(_d18, "canon"))
		var _firstDiff_1 = (_d18.get("firstDiff") if _d18 is Dictionary else J.g(_d18, "firstDiff"))
		var _renderAll_1 = (_d18.get("renderAll") if _d18 is Dictionary else J.g(_d18, "renderAll"))
		var _TABS_1 = (_d18.get("TABS") if _d18 is Dictionary else J.g(_d18, "TABS"))
		var _richState_1 = (_d18.get("richState") if _d18 is Dictionary else J.g(_d18, "richState"))
		var _invariants_1 = (_d18.get("invariants") if _d18 is Dictionary else J.g(_d18, "invariants"))
		var _NODE_1 = (_d18.get("NODE") if _d18 is Dictionary else J.g(_d18, "NODE"))
		var _bossFight_1 = (_d18.get("bossFight") if _d18 is Dictionary else J.g(_d18, "bossFight"))
		var _earn_1 = (_d18.get("earn") if _d18 is Dictionary else J.g(_d18, "earn"))
		var _eventScene_1 = (_d18.get("eventScene") if _d18 is Dictionary else J.g(_d18, "eventScene"))
		var _cursedRun_1 = (_d18.get("cursedRun") if _d18 is Dictionary else J.g(_d18, "cursedRun"))
		var _wonRoom_1 = (_d18.get("wonRoom") if _d18 is Dictionary else J.g(_d18, "wonRoom"))
		var _master_1 = (_d18.get("master") if _d18 is Dictionary else J.g(_d18, "master"))
		var _board_1 = (_d18.get("board") if _d18 is Dictionary else J.g(_d18, "board"))
		var _cdx_1 = (_d18.get("cdx") if _d18 is Dictionary else J.g(_d18, "cdx"))
		var _f19 = func():
			var _f20 = func():
				J.fcall(setLvl_1, [40.0])
				var o = {"lvl": 40.0, "rankI": 5.0}
				var a = J.fcall(mkMinion_1, [o])
				var b_2 = J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"traits": ["thick"]}, o])])
				var c_7 = J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"traits": ["vicious"]}, o])])
				J.fcall(near_1, [J.div(J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))), 1.25, 0.02])
				J.fcall(near_1, [J.div(J.n((c_7.get("atk") if c_7 is Dictionary else J.g(c_7, "atk"))), J.n((a.get("atk") if a is Dictionary else J.g(a, "atk")))), 1.2, 0.03])
				J.fcall(eq_1, [(c_7.get("maxHp") if c_7 is Dictionary else J.g(c_7, "maxHp")), (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))])
			var _f21 = func():
				var a_1 = J.fcall(mkMinion_1, [{"lvl": 10.0}])
				var h_1 = (a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 20.0)
				L_GamePlayer.syncMinion(a_1)
				J.fcall(ok_1, [J.gt((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), h_1)])
				var h2 = (a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "gravepact", 3.0)
				L_GamePlayer.syncMinion(a_1)
				J.fcall(near_1, [J.div(J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))), J.n(h2)), 1.18, 0.02])
				var h3 = (a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))
				J.fcall(wear_1, ["0-tc"])
				L_GamePlayer.syncMinion(a_1)
				J.fcall(ok_1, [J.gt((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), h3)])
			var _f22 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [])]])
				var a_2 = J.fcall(mkMinion_1, [{"traits": ["stalwart"]}])
				if a_2 is Dictionary: a_2["maxHp"] = 1000.0
				else: J.sk(a_2, "maxHp", 1000.0)
				if a_2 is Dictionary: a_2["hp"] = 1000.0
				else: J.sk(a_2, "hp", 1000.0)
				L_GameRuns.hurtAlly(a_2, 100.0)
				J.fcall(eq_1, [(a_2.get("hp") if a_2 is Dictionary else J.g(a_2, "hp")), 920.0])
				var b_3 = J.fcall(mkMinion_1, [{}])
				if b_3 is Dictionary: b_3["maxHp"] = 1000.0
				else: J.sk(b_3, "maxHp", 1000.0)
				if b_3 is Dictionary: b_3["hp"] = 1000.0
				else: J.sk(b_3, "hp", 1000.0)
				J.fcall(wear_1, ["w4"])
				L_GameRuns.hurtAlly(b_3, 100.0)
				J.fcall(eq_1, [(b_3.get("hp") if b_3 is Dictionary else J.g(b_3, "hp")), 925.0])
			var _f23 = func():
				var t_1 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t_1]])
				var m_1 = J.fcall(mkMinion_1, [{"traits": ["leech", "frenzied"]}])
				if m_1 is Dictionary: m_1["atk"] = 100.0
				else: J.sk(m_1, "atk", 100.0)
				if m_1 is Dictionary: m_1["hp"] = 10.0
				else: J.sk(m_1, "hp", 10.0)
				if m_1 is Dictionary: m_1["maxHp"] = 1000.0
				else: J.sk(m_1, "maxHp", 1000.0)
				J.fcall(seq_1, [[0.5, 0.9, 0.5, 0.5, 0.1, 0.5]])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 10.0), "leech healed"])
				var d = J.fcall(H_1, [(100.0 * J.n(L_GameData.dmgMul()))])
				J.fcall(ok_1, [J.ge((1000000.0 - J.n((t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")))), J.add(J.fcall(H_1, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.dmgMul()))]), d)), "minion hit"])
			var _f24 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])]])
				J.fcall(fix_1, [0.0])
				var a_3 = J.fcall(mkMinion_1, [{}])
				var b_4 = J.fcall(mkMinion_1, [{"traits": ["gravebound"]}])
				if a_3 is Dictionary: a_3["hp"] = 0.0
				else: J.sk(a_3, "hp", 0.0)
				if b_4 is Dictionary: b_4["hp"] = 0.0
				else: J.sk(b_4, "hp", 0.0)
				L_GameRuns.roomWon()
				J.fcall(ok_1, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_3)), "shattered"])
				J.fcall(ok_1, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_4)])
				J.fcall(eq_1, [(b_4.get("hp") if b_4 is Dictionary else J.g(b_4, "hp")), J.m_ceil((J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))) * 0.4))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				var c_8 = J.fcall(mkMinion_1, [{}])
				if c_8 is Dictionary: c_8["hp"] = 0.0
				else: J.sk(c_8, "hp", 0.0)
				J.fcall(wear_1, ["u0"])
				L_GameRuns.roomWon()
				J.fcall(ok_1, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_8), "Bone Bank kept it"])
			return J.fcall(J.get_global("steps"), [["Thick-boned adds 25% HP, Vicious 20% attack", _f20], ["Will, minion power gear and Grave Pact make minions stronger", _f21], ["Stalwart and Swarmguard cut damage taken", _f22], ["Leeching heals, Frenzied can strike twice", _f23], ["downed minions shatter or bind back; Grave-bound and Bone Bank never shatter", _f24]])
		J.fcall(test_1, ["Minions: Thick-boned adds 25% HP, Vicious 20% attack; Will, minion power gear and Grave Pact make minions stronger (and 3 more)", _f19])
		var _f25 = func():
			var _f26 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])]])
				J.fcall(fix_1, [0.0])
				var _o27 = L_GameData.S
				var _t28 = J.n((_o27.get("uid") if _o27 is Dictionary else J.g(_o27, "uid")))
				if _o27 is Dictionary: _o27["uid"] = _t28 + 1.0
				else: J.sk(_o27, "uid", _t28 + 1.0)
				var m_2 = J.fcall(mkMinion_1, [{"armed": true, "eq": {"weapon": {"u": (_t28 + 1.0), "id": "0-wa"}, "armor": null, "relic": null}}])
				if m_2 is Dictionary: m_2["hp"] = 0.0
				else: J.sk(m_2, "hp", 0.0)
				L_GameRuns.roomWon()
				var _f29 = func(it = null):
					return J.eq((it.get("id") if it is Dictionary else J.g(it, "id")), "0-wa")
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f29)])
			var _f30 = func():
				J.fcall(setLvl_1, [30.0])
				var m_3 = J.fcall(mkMinion_1, [{"lvl": 1.0}])
				var _h_2 = (m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))
				if m_3 is Dictionary: m_3["lvl"] = 6.0
				else: J.sk(m_3, "lvl", 6.0)
				L_GameSkillsMarket.checkEvolve(m_3)
				L_GamePlayer.syncMinion(m_3)
				J.fcall(eq_1, [(m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 1.0])
				J.fcall(eq_1, [J.length_((m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))), 1.0])
				J.fcall(eq_1, [L_GameSkillsMarket.mName(m_3), "Greater Tunnel Rat"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "evolved"), 1.0])
				if m_3 is Dictionary: m_3["lvl"] = 11.0
				else: J.sk(m_3, "lvl", 11.0)
				L_GameSkillsMarket.checkEvolve(m_3)
				J.fcall(eq_1, [(m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 2.0])
				J.fcall(eq_1, [J.length_((m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))), 2.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "elder"), 1.0])
				if m_3 is Dictionary: m_3["lvl"] = 18.0
				else: J.sk(m_3, "lvl", 18.0)
				L_GameSkillsMarket.checkEvolve(m_3)
				J.fcall(eq_1, [(m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 2.0, "not Ancient before +18"])
				if m_3 is Dictionary: m_3["lvl"] = 19.0
				else: J.sk(m_3, "lvl", 19.0)
				L_GameSkillsMarket.checkEvolve(m_3)
				J.fcall(eq_1, [(m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 3.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "ancient"), 1.0])
				J.fcall(eq_1, [L_GameSkillsMarket.mName(m_3), "Ancient Tunnel Rat"])
				if m_3 is Dictionary: m_3["lvl"] = 60.0
				else: J.sk(m_3, "lvl", 60.0)
				L_GameSkillsMarket.checkEvolve(m_3)
				J.fcall(eq_1, [(m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")), 4.0, "Eternal is the last stage"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "eternal"), 1.0])
				J.fcall(eq_1, [J.length_((m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))), 4.0])
				var p = J.fcall(mkMinion_1, [{"lvl": 30.0, "rankI": 5.0}])
				var q = J.fcall(mkMinion_1, [{"lvl": 30.0, "rankI": 5.0, "stage": 2.0}])
				var g = J.fcall(mkMinion_1, [{"lvl": 30.0, "rankI": 5.0, "stage": 1.0}])
				J.fcall(near_1, [J.div(J.n((g.get("maxHp") if g is Dictionary else J.g(g, "maxHp"))), J.n((p.get("maxHp") if p is Dictionary else J.g(p, "maxHp")))), 1.2, 0.01, "Greater HP"])
				J.fcall(near_1, [J.div(J.n((g.get("atk") if g is Dictionary else J.g(g, "atk"))), J.n((p.get("atk") if p is Dictionary else J.g(p, "atk")))), 1.1, 0.02, "Greater attack"])
				J.fcall(near_1, [J.div(J.n((q.get("maxHp") if q is Dictionary else J.g(q, "maxHp"))), J.n((p.get("maxHp") if p is Dictionary else J.g(p, "maxHp")))), 1.3, 0.01, "Elder HP"])
				J.fcall(near_1, [J.div(J.n((q.get("atk") if q is Dictionary else J.g(q, "atk"))), J.n((p.get("atk") if p is Dictionary else J.g(p, "atk")))), 1.3, 0.02, "Elder attack"])
				var e = J.fcall(mkMinion_1, [{"lvl": 30.0, "rankI": 5.0, "stage": 4.0}])
				J.fcall(near_1, [J.div(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))), J.n((p.get("maxHp") if p is Dictionary else J.g(p, "maxHp")))), 1.65, 0.01, "Eternal HP"])
				J.fcall(ok_1, [J.mc_test(_RE5, L_UiScreens.minionDetail(q)), "buffs listed by stage"])
				J.fcall(ok_1, [J.mc_test(_RE6, L_UiScreens.minionDetail(q))])
			var _f31 = func():
				J.fcall(setLvl_1, [30.0])
				var m_4 = J.fcall(mkMinion_1, [{"lvl": 1.0}])
				L_GamePlayer.minionXp(m_4, 100000.0)
				J.fcall(eq_1, [(m_4.get("stage") if m_4 is Dictionary else J.g(m_4, "stage")), 4.0])
				var k = J.fcall(mkMinion_1, [{"lvl": 1.0}])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var i = 0.0
				var _first32 = true
				while true:
					if not _first32:
						i = J.n(i) + 1.0
						pass
					_first32 = false
					if not (J.lt(i, 5.0)):
						break
					L_GameSkillsMarket.empower((k.get("uid") if k is Dictionary else J.g(k, "uid")))
					pass
				J.fcall(eq_1, [(k.get("stage") if k is Dictionary else J.g(k, "stage")), 1.0])
			return J.fcall(J.get_global("steps"), [["shattered gear-bearers drop their gear into the bag", _f26], ["evolve at +5, +10, +18 and +28 levels, each stage with its own buff and a trait", _f30], ["evolving through XP or the Bone Altar works too", _f31]])
		J.fcall(test_1, ["Minions: shattered gear-bearers drop their gear into the bag; evolve at +5, +10, +18 and +28 levels, each stage with its own buff and a trait (and 1 more)", _f25])
		var _f33 = func():
			var _f34 = func():
				J.fcall(eq_1, [L_GameSkillsMarket.mName({"name": "The Rat King", "stage": 2.0}), "The Elder Rat King"])
				J.fcall(eq_1, [L_GameSkillsMarket.mName({"name": "Crypt Ghoul", "stage": 1.0}), "Greater Crypt Ghoul"])
				J.fcall(eq_1, [L_GameSkillsMarket.mName({"name": "Imp"}), "Imp"])
				J.fcall(eq_1, [L_GameSkillsMarket.withArticle("Elder Imp"), "an Elder Imp"])
				J.fcall(eq_1, [L_GameSkillsMarket.withArticle("Greater Imp"), "a Greater Imp"])
				J.fcall(eq_1, [L_GameSkillsMarket.withArticle("The Elder Rat King"), "The Elder Rat King"])
				J.fcall(eq_1, [L_GameSkillsMarket.theName("Imp"), "the Imp"])
				J.fcall(eq_1, [L_GameSkillsMarket.theName("The Rat King"), "the Rat King"])
			var _f35 = func():
				var _o36 = L_GameData.S
				var _t37 = J.n((_o36.get("uid") if _o36 is Dictionary else J.g(_o36, "uid")))
				if _o36 is Dictionary: _o36["uid"] = _t37 + 1.0
				else: J.sk(_o36, "uid", _t37 + 1.0)
				var _o38 = L_GameData.S
				var _t39 = J.n((_o38.get("uid") if _o38 is Dictionary else J.g(_o38, "uid")))
				if _o38 is Dictionary: _o38["uid"] = _t39 + 1.0
				else: J.sk(_o38, "uid", _t39 + 1.0)
				var m_5 = J.fcall(mkMinion_1, [{"armed": true, "eq": {"weapon": {"u": (_t37 + 1.0), "id": "0-wa"}, "armor": {"u": (_t39 + 1.0), "id": "0-aa"}, "relic": null}}])
				L_GameRuns.release((m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")))
				J.fcall(eq_1, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
				J.fcall(eq_1, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 2.0])
				var have = []
				var t_2 = null
				while true:
					var _t41 = L_GameSkillsMarket.rollTrait(have)
					t_2 = _t41
					if not ((_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41))):
						break
					J.mc_push(have, t_2)
					pass
				J.fcall(eq_1, [(float(have.size()) if have is Array else J.length_(have)), (float(L_GameSkillsMarket.TRAIT_IDS.size()) if L_GameSkillsMarket.TRAIT_IDS is Array else J.length_(L_GameSkillsMarket.TRAIT_IDS))])
				J.fcall(eq_1, [J.g(J.new_obj("Set", [have]), "size"), (float(have.size()) if have is Array else J.length_(have))])
			return J.fcall(J.get_global("steps"), [["names read naturally", _f34], ["releasing returns gear; trait rolls never repeat", _f35]])
		J.fcall(test_1, ["Minions: names read naturally; releasing returns gear; trait rolls never repeat", _f33])
	J.fcall(_f17, [])
	var _f42 = func():
		var _d43 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d43.get("test") if _d43 is Dictionary else J.g(_d43, "test"))
		var ok_2 = (_d43.get("ok") if _d43 is Dictionary else J.g(_d43, "ok"))
		var eq_2 = (_d43.get("eq") if _d43 is Dictionary else J.g(_d43, "eq"))
		var _near_2 = (_d43.get("near") if _d43 is Dictionary else J.g(_d43, "near"))
		var _finite_2 = (_d43.get("finite") if _d43 is Dictionary else J.g(_d43, "finite"))
		var _fmt_2 = (_d43.get("fmt") if _d43 is Dictionary else J.g(_d43, "fmt"))
		var _BAD_TEXT_2 = (_d43.get("BAD_TEXT") if _d43 is Dictionary else J.g(_d43, "BAD_TEXT"))
		var _cleanHTML_2 = (_d43.get("cleanHTML") if _d43 is Dictionary else J.g(_d43, "cleanHTML"))
		var _mulberry32_2 = (_d43.get("mulberry32") if _d43 is Dictionary else J.g(_d43, "mulberry32"))
		var _seed__2 = (_d43.get("seed") if _d43 is Dictionary else J.g(_d43, "seed"))
		var _fix_2 = (_d43.get("fix") if _d43 is Dictionary else J.g(_d43, "fix"))
		var _seq_2 = (_d43.get("seq") if _d43 is Dictionary else J.g(_d43, "seq"))
		var _H_2 = (_d43.get("H") if _d43 is Dictionary else J.g(_d43, "H"))
		var _fresh_2 = (_d43.get("fresh") if _d43 is Dictionary else J.g(_d43, "fresh"))
		var _setLvl_2 = (_d43.get("setLvl") if _d43 is Dictionary else J.g(_d43, "setLvl"))
		var foe_2 = (_d43.get("foe") if _d43 is Dictionary else J.g(_d43, "foe"))
		var arena_2 = (_d43.get("arena") if _d43 is Dictionary else J.g(_d43, "arena"))
		var mkMinion_2 = (_d43.get("mkMinion") if _d43 is Dictionary else J.g(_d43, "mkMinion"))
		var _corpse_2 = (_d43.get("corpse") if _d43 is Dictionary else J.g(_d43, "corpse"))
		var _raiseScene_2 = (_d43.get("raiseScene") if _d43 is Dictionary else J.g(_d43, "raiseScene"))
		var _wear_2 = (_d43.get("wear") if _d43 is Dictionary else J.g(_d43, "wear"))
		var give_2 = (_d43.get("give") if _d43 is Dictionary else J.g(_d43, "give"))
		var _canon_2 = (_d43.get("canon") if _d43 is Dictionary else J.g(_d43, "canon"))
		var _firstDiff_2 = (_d43.get("firstDiff") if _d43 is Dictionary else J.g(_d43, "firstDiff"))
		var _renderAll_2 = (_d43.get("renderAll") if _d43 is Dictionary else J.g(_d43, "renderAll"))
		var _TABS_2 = (_d43.get("TABS") if _d43 is Dictionary else J.g(_d43, "TABS"))
		var _richState_2 = (_d43.get("richState") if _d43 is Dictionary else J.g(_d43, "richState"))
		var _invariants_2 = (_d43.get("invariants") if _d43 is Dictionary else J.g(_d43, "invariants"))
		var _NODE_2 = (_d43.get("NODE") if _d43 is Dictionary else J.g(_d43, "NODE"))
		var _bossFight_2 = (_d43.get("bossFight") if _d43 is Dictionary else J.g(_d43, "bossFight"))
		var _earn_2 = (_d43.get("earn") if _d43 is Dictionary else J.g(_d43, "earn"))
		var _eventScene_2 = (_d43.get("eventScene") if _d43 is Dictionary else J.g(_d43, "eventScene"))
		var _cursedRun_2 = (_d43.get("cursedRun") if _d43 is Dictionary else J.g(_d43, "cursedRun"))
		var _wonRoom_2 = (_d43.get("wonRoom") if _d43 is Dictionary else J.g(_d43, "wonRoom"))
		var _master_2 = (_d43.get("master") if _d43 is Dictionary else J.g(_d43, "master"))
		var _board_2 = (_d43.get("board") if _d43 is Dictionary else J.g(_d43, "board"))
		var _cdx_2 = (_d43.get("cdx") if _d43 is Dictionary else J.g(_d43, "cdx"))
		var _f44 = func():
			var _f45 = func():
				var m_6 = J.fcall(mkMinion_2, [{"armed": true, "eq": {"weapon": null, "armor": null, "relic": null}, "lvl": 5.0}])
				var a_4 = (m_6.get("atk") if m_6 is Dictionary else J.g(m_6, "atk"))
				var h_3 = (m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp"))
				var w = J.fcall(give_2, ["2-wa"])
				var ar = J.fcall(give_2, ["2-aa"])
				L_GameRuns.giveGear((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), (w.get("u") if w is Dictionary else J.g(w, "u")))
				J.fcall(ok_2, [J.gt((m_6.get("atk") if m_6 is Dictionary else J.g(m_6, "atk")), a_4)])
				L_GameRuns.giveGear((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), (ar.get("u") if ar is Dictionary else J.g(ar, "u")))
				J.fcall(ok_2, [J.gt((m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp")), h_3)])
				J.fcall(eq_2, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 0.0])
				var w2 = J.fcall(give_2, ["3-wa"])
				L_GameRuns.giveGear((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), (w2.get("u") if w2 is Dictionary else J.g(w2, "u")))
				J.fcall(eq_2, [J.g(J.g((m_6.get("eq") if m_6 is Dictionary else J.g(m_6, "eq")), "weapon"), "id"), "3-wa"])
				var _f46 = func(x = null):
					return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), "2-wa")
				J.fcall(ok_2, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f46), "old weapon back in bag"])
				L_GameRuns.takeGear((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), "armor")
				J.fcall(eq_2, [J.g((m_6.get("eq") if m_6 is Dictionary else J.g(m_6, "eq")), "armor"), null])
				J.fcall(eq_2, [(m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp")), J.m_min_v([(m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp")), (m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp"))])])
				J.fcall(ok_2, [J.le((m_6.get("hp") if m_6 is Dictionary else J.g(m_6, "hp")), (m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp")))])
			var _f47 = func():
				var n_1 = J.fcall(mkMinion_2, [{}])
				var it_1 = J.fcall(give_2, ["0-wa"])
				L_GameRuns.giveGear((n_1.get("uid") if n_1 is Dictionary else J.g(n_1, "uid")), (it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))
				J.fcall(eq_2, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 1.0])
				var _o48 = L_GameData.S
				var _t49 = J.n((_o48.get("uid") if _o48 is Dictionary else J.g(_o48, "uid")))
				if _o48 is Dictionary: _o48["uid"] = _t49 + 1.0
				else: J.sk(_o48, "uid", _t49 + 1.0)
				var m_7 = J.fcall(mkMinion_2, [{"armed": true, "eq": {"weapon": {"u": (_t49 + 1.0), "id": "0-wa"}, "armor": null, "relic": null}}])
				while J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
					J.fcall(give_2, ["0-ta"])
					pass
				L_GameRuns.takeGear((m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")), "weapon")
				J.fcall(ok_2, [J.g((m_7.get("eq") if m_7 is Dictionary else J.g(m_7, "eq")), "weapon"), "kept when the bag is full"])
				J.fcall(ok_2, [L_GamePlayer.refused != null and J.mc_test(_RE7, L_GamePlayer.refused.m), "the button says why"])
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = []
				else: J.sk(L_GameData.S, "inv", [])
				J.fcall(arena_2, [[J.fcall(foe_2, [])]])
				L_GameRuns.takeGear((m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")), "weapon")
				J.fcall(ok_2, [J.g((m_7.get("eq") if m_7 is Dictionary else J.g(m_7, "eq")), "weapon"), "not in battle"])
			var _f51 = func():
				var o_1 = L_GamePlayer.gearBonus({"eq": {"weapon": {"id": "0-wa"}, "armor": {"id": "0-aa"}, "relic": {"id": "0-tc"}}})
				var _t52 = (J.gt((o_1.get("hp") if o_1 is Dictionary else J.g(o_1, "hp")), 0.0) if J.t(J.gt((o_1.get("atk") if o_1 is Dictionary else J.g(o_1, "atk")), 0.0)) else J.gt((o_1.get("atk") if o_1 is Dictionary else J.g(o_1, "atk")), 0.0))
				J.fcall(ok_2, [(J.gt((o_1.get("mpow") if o_1 is Dictionary else J.g(o_1, "mpow")), 0.0) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52)])
				J.fcall(eq_2, [J.g(L_GamePlayer.gearBonus({}), "atk"), 0.0])
			return J.fcall(J.get_global("steps"), [["giving gear raises stats, taking it back returns it", _f45], ["ordinary minions cannot hold gear; full bag blocks taking gear; no swaps in battle", _f47], ["gear converts sensibly into minion attack and HP", _f51]])
		J.fcall(test_2, ["Gear-bearers: giving gear raises stats, taking it back returns it; ordinary minions cannot hold gear; full bag blocks taking gear; no swaps in battle (and 1 more)", _f44])
	J.fcall(_f42, [])
	var _f53 = func():
		var _d54 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d54.get("test") if _d54 is Dictionary else J.g(_d54, "test"))
		var ok_3 = (_d54.get("ok") if _d54 is Dictionary else J.g(_d54, "ok"))
		var eq_3 = (_d54.get("eq") if _d54 is Dictionary else J.g(_d54, "eq"))
		var _near_3 = (_d54.get("near") if _d54 is Dictionary else J.g(_d54, "near"))
		var _finite_3 = (_d54.get("finite") if _d54 is Dictionary else J.g(_d54, "finite"))
		var _fmt_3 = (_d54.get("fmt") if _d54 is Dictionary else J.g(_d54, "fmt"))
		var _BAD_TEXT_3 = (_d54.get("BAD_TEXT") if _d54 is Dictionary else J.g(_d54, "BAD_TEXT"))
		var _cleanHTML_3 = (_d54.get("cleanHTML") if _d54 is Dictionary else J.g(_d54, "cleanHTML"))
		var _mulberry32_3 = (_d54.get("mulberry32") if _d54 is Dictionary else J.g(_d54, "mulberry32"))
		var _seed__3 = (_d54.get("seed") if _d54 is Dictionary else J.g(_d54, "seed"))
		var _fix_3 = (_d54.get("fix") if _d54 is Dictionary else J.g(_d54, "fix"))
		var _seq_3 = (_d54.get("seq") if _d54 is Dictionary else J.g(_d54, "seq"))
		var _H_3 = (_d54.get("H") if _d54 is Dictionary else J.g(_d54, "H"))
		var _fresh_3 = (_d54.get("fresh") if _d54 is Dictionary else J.g(_d54, "fresh"))
		var setLvl_3 = (_d54.get("setLvl") if _d54 is Dictionary else J.g(_d54, "setLvl"))
		var foe_3 = (_d54.get("foe") if _d54 is Dictionary else J.g(_d54, "foe"))
		var arena_3 = (_d54.get("arena") if _d54 is Dictionary else J.g(_d54, "arena"))
		var mkMinion_3 = (_d54.get("mkMinion") if _d54 is Dictionary else J.g(_d54, "mkMinion"))
		var _corpse_3 = (_d54.get("corpse") if _d54 is Dictionary else J.g(_d54, "corpse"))
		var _raiseScene_3 = (_d54.get("raiseScene") if _d54 is Dictionary else J.g(_d54, "raiseScene"))
		var _wear_3 = (_d54.get("wear") if _d54 is Dictionary else J.g(_d54, "wear"))
		var _give_3 = (_d54.get("give") if _d54 is Dictionary else J.g(_d54, "give"))
		var _canon_3 = (_d54.get("canon") if _d54 is Dictionary else J.g(_d54, "canon"))
		var _firstDiff_3 = (_d54.get("firstDiff") if _d54 is Dictionary else J.g(_d54, "firstDiff"))
		var renderAll_3 = (_d54.get("renderAll") if _d54 is Dictionary else J.g(_d54, "renderAll"))
		var _TABS_3 = (_d54.get("TABS") if _d54 is Dictionary else J.g(_d54, "TABS"))
		var _richState_3 = (_d54.get("richState") if _d54 is Dictionary else J.g(_d54, "richState"))
		var invariants_3 = (_d54.get("invariants") if _d54 is Dictionary else J.g(_d54, "invariants"))
		var _NODE_3 = (_d54.get("NODE") if _d54 is Dictionary else J.g(_d54, "NODE"))
		var _bossFight_3 = (_d54.get("bossFight") if _d54 is Dictionary else J.g(_d54, "bossFight"))
		var _earn_3 = (_d54.get("earn") if _d54 is Dictionary else J.g(_d54, "earn"))
		var _eventScene_3 = (_d54.get("eventScene") if _d54 is Dictionary else J.g(_d54, "eventScene"))
		var _cursedRun_3 = (_d54.get("cursedRun") if _d54 is Dictionary else J.g(_d54, "cursedRun"))
		var _wonRoom_3 = (_d54.get("wonRoom") if _d54 is Dictionary else J.g(_d54, "wonRoom"))
		var _master_3 = (_d54.get("master") if _d54 is Dictionary else J.g(_d54, "master"))
		var _board_3 = (_d54.get("board") if _d54 is Dictionary else J.g(_d54, "board"))
		var _cdx_3 = (_d54.get("cdx") if _d54 is Dictionary else J.g(_d54, "cdx"))
		var _f55 = func():
			var _f56 = func():
				J.fcall(setLvl_3, [20.0])
				var a_5 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 10.0, "traits": ["thick"]}])
				var b_5 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 12.0, "traits": ["vicious", "thick"], "stage": 1.0}])
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				var c_9 = L_GamePhasesTown.fuseCost(a_5, b_5)
				J.fcall(eq_3, [c_9, ((10.0 + 12.0) * 60.0)])
				var k_1 = L_GamePhasesTown.fuse((a_5.get("uid") if a_5 is Dictionary else J.g(a_5, "uid")), (b_5.get("uid") if b_5 is Dictionary else J.g(b_5, "uid")))
				J.fcall(ok_3, [J.eq(k_1, b_5), "the stronger survives"])
				J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.fcall(eq_3, [(k_1.get("lvl") if k_1 is Dictionary else J.g(k_1, "lvl")), J.add(12.0, L_GamePhasesTown.FUSE_LV)])
				J.fcall(eq_3, [J.mc_join((k_1.get("traits") if k_1 is Dictionary else J.g(k_1, "traits"))), "vicious,thick"])
				J.fcall(eq_3, [J.g(L_GameData.S, "gold"), (10000.0 - J.n(c_9))])
				J.fcall(eq_3, [(k_1.get("hp") if k_1 is Dictionary else J.g(k_1, "hp")), (k_1.get("maxHp") if k_1 is Dictionary else J.g(k_1, "maxHp"))])
				J.fcall(eq_3, [L_GamePlayer.T_("fused"), 1.0])
				J.fcall(invariants_3, ["fused"])
			var _f57 = func():
				J.fcall(setLvl_3, [10.0])
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				var a_6 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 12.0, "traits": ["thick", "vicious", "leech"]}])
				var v = J.fcall(mkMinion_3, [{"role": "vanguard", "lvl": 5.0}])
				J.fcall(eq_3, [L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (v.get("uid") if v is Dictionary else J.g(v, "uid"))), null, "different roles"])
				J.fcall(eq_3, [L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid"))), null, "itself"])
				var _o58 = L_GameData.S
				var _t59 = J.n((_o58.get("uid") if _o58 is Dictionary else J.g(_o58, "uid")))
				if _o58 is Dictionary: _o58["uid"] = _t59 + 1.0
				else: J.sk(_o58, "uid", _t59 + 1.0)
				var b_6 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 11.0, "armed": true, "eq": {"weapon": {"u": (_t59 + 1.0), "id": "1-wa"}, "armor": null, "relic": null}, "traits": ["stalwart", "gravebound", "venom"]}])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(eq_3, [L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (b_6.get("uid") if b_6 is Dictionary else J.g(b_6, "uid"))), null, "no gold"])
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				J.fcall(eq_3, [L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (b_6.get("uid") if b_6 is Dictionary else J.g(b_6, "uid"))), null, "not in battle"])
				L_GameRuns.flee()
				var k_2 = L_GamePhasesTown.fuse((a_6.get("uid") if a_6 is Dictionary else J.g(a_6, "uid")), (b_6.get("uid") if b_6 is Dictionary else J.g(b_6, "uid")))
				J.fcall(ok_3, [J.eq(k_2, a_6)])
				J.fcall(eq_3, [(k_2.get("lvl") if k_2 is Dictionary else J.g(k_2, "lvl")), 12.0, "never past your level + 2"])
				J.fcall(eq_3, [J.length_((k_2.get("traits") if k_2 is Dictionary else J.g(k_2, "traits"))), L_GamePhasesTown.FUSE_TRAITS])
				var _f60 = func(it_2 = null):
					return J.eq((it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id")), "1-wa")
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f60), "gear back in the bag"])
			var _f61 = func():
				J.fcall(setLvl_3, [40.0])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var a_7 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 20.0}])
				var i_1 = 0.0
				var _first62 = true
				while true:
					if not _first62:
						i_1 = J.n(i_1) + 1.0
						pass
					_first62 = false
					if not (J.lt(i_1, L_GamePhasesTown.FUSE_MAX)):
						break
					var b_7 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 10.0}])
					J.fcall(ok_3, [J.eq(L_GamePhasesTown.fuse((a_7.get("uid") if a_7 is Dictionary else J.g(a_7, "uid")), (b_7.get("uid") if b_7 is Dictionary else J.g(b_7, "uid"))), a_7), ("fusion " + J.s(J.add(i_1, 1.0)))])
					pass
				var c_10 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 10.0}])
				J.fcall(ok_3, [(not J.t(L_GamePhasesTown.canFuse(a_7, c_10)))])
				J.fcall(eq_3, [L_GamePhasesTown.fuse((a_7.get("uid") if a_7 is Dictionary else J.g(a_7, "uid")), (c_10.get("uid") if c_10 is Dictionary else J.g(c_10, "uid"))), null])
				J.fcall(eq_3, [(a_7.get("fused") if a_7 is Dictionary else J.g(a_7, "fused")), L_GamePhasesTown.FUSE_MAX])
				var d_1 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 10.0}])
				var e_1 = J.fcall(mkMinion_3, [{"role": "striker", "lvl": 9.0}])
				if e_1 is Dictionary: e_1["fused"] = 1.0
				else: J.sk(e_1, "fused", 1.0)
				J.fcall(ok_3, [L_GamePhasesTown.fuse((d_1.get("uid") if d_1 is Dictionary else J.g(d_1, "uid")), (e_1.get("uid") if e_1 is Dictionary else J.g(e_1, "uid")))])
				J.fcall(eq_3, [(d_1.get("fused") if d_1 is Dictionary else J.g(d_1, "fused")), 2.0, "fusions carry over"])
				J.fcall(ok_3, [(not J.t(L_GamePhasesTown.canFuse(d_1, c_10)))])
			return J.fcall(J.get_global("steps"), [["two minions of one role become one stronger minion", _f56], ["same role, in town, paid for; levels and traits are capped and gear comes back", _f57], ["a minion takes part in at most two fusions", _f61]])
		J.fcall(test_3, ["Fusion: two minions of one role become one stronger minion; same role, in town, paid for; levels and traits are capped and gear comes back (and 1 more)", _f55])
		var _f63 = func():
			J.fcall(setLvl_3, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			var a_8 = J.fcall(mkMinion_3, [{"role": "mender", "lvl": 8.0}])
			var b_8 = J.fcall(mkMinion_3, [{"role": "mender", "lvl": 9.0}])
			J.fcall(mkMinion_3, [{"role": "reaper"}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "fuse"
			else: J.sk(L_UiIcons.ui, "tab", "fuse")
			var h_4 = J.fcall(renderAll_3, ["pit"])
			J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"fusepick\" data-k=\"" + J.s((a_8.get("uid") if a_8 is Dictionary else J.g(a_8, "uid")))) + "\"")]), h_4)])
			J.mcall(L_UiInput.ACTIONS, "fusepick", [J.s((a_8.get("uid") if a_8 is Dictionary else J.g(a_8, "uid")))])
			h_4 = J.fcall(renderAll_3, ["picked"])
			J.fcall(ok_3, [LT_GameTests.says(h_4, ["Mn" + J.s(J.g(b_8, "uid"))])])
			J.mcall(L_UiInput.ACTIONS, "fuse2", [J.s(b_8.uid)])
			J.mcall(L_UiInput.ACTIONS, "fuse", [J.s((b_8.get("uid") if b_8 is Dictionary else J.g(b_8, "uid")))])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 3.0, "asks first"])
			J.fcall(ok_3, [LT_GameTests.says(J.fcall(renderAll_3, ["confirm"]), ["Confirm: one is consumed"])])
			J.mcall(L_UiInput.ACTIONS, "fuse", [J.s((b_8.get("uid") if b_8 is Dictionary else J.g(b_8, "uid")))])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 2.0])
			J.fcall(ok_3, [(J.eq(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c"), "ok") if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
			J.fcall(eq_3, [(L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")), null])
		J.fcall(test_3, ["Fusion: the Flesh Pit on the Town tab asks before it consumes a minion", _f63])
	J.fcall(_f53, [])
	var _f64 = func():
		var _d65 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d65.get("test") if _d65 is Dictionary else J.g(_d65, "test"))
		var ok_4 = (_d65.get("ok") if _d65 is Dictionary else J.g(_d65, "ok"))
		var eq_4 = (_d65.get("eq") if _d65 is Dictionary else J.g(_d65, "eq"))
		var fix_4 = (_d65.get("fix") if _d65 is Dictionary else J.g(_d65, "fix"))
		var fresh_4 = (_d65.get("fresh") if _d65 is Dictionary else J.g(_d65, "fresh"))
		var setLvl_4 = (_d65.get("setLvl") if _d65 is Dictionary else J.g(_d65, "setLvl"))
		var foe_4 = (_d65.get("foe") if _d65 is Dictionary else J.g(_d65, "foe"))
		var arena_4 = (_d65.get("arena") if _d65 is Dictionary else J.g(_d65, "arena"))
		var mkMinion_4 = (_d65.get("mkMinion") if _d65 is Dictionary else J.g(_d65, "mkMinion"))
		var corpse_4 = (_d65.get("corpse") if _d65 is Dictionary else J.g(_d65, "corpse"))
		var raiseScene_4 = (_d65.get("raiseScene") if _d65 is Dictionary else J.g(_d65, "raiseScene"))
		var renderAll_4 = (_d65.get("renderAll") if _d65 is Dictionary else J.g(_d65, "renderAll"))
		var cdx_4 = (_d65.get("cdx") if _d65 is Dictionary else J.g(_d65, "cdx"))
		var _f66 = func():
			return J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), (J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")) - 1.0))
		var body = _f66
		var _f67 = func(e_2 = null, k_3 = null):
			if e_2 is Dictionary: e_2["dots"] = {J.key(k_3): {"d": 50.0, "t": 2.0}}
			else: J.sk(e_2, "dots", {J.key(k_3): {"d": 50.0, "t": 2.0}})
			L_GameGateRules.tickDots()
			L_GameRuns.checkDeaths()
			return J.fcall(body, [])
		var tickKill = _f67
		var _f68 = func():
			var _f69 = func():
				J.fcall(fresh_4, [])
				var a_9 = J.fcall(foe_4, [{"hp": 5.0, "stun": 2.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_4, [J.g(J.fcall(body, []), "cd"), "preserved", "frozen at death"])
				J.fcall(fresh_4, [])
				J.fcall(setLvl_4, [18.0])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "reap", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				a_9 = J.fcall(foe_4, [{"hp": 5.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				L_GameRuns.act("sk:reap")
				J.fcall(eq_4, [J.g(J.fcall(body, []), "cd"), "clean", "Reap"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 1000.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				var m_8 = J.fcall(mkMinion_4, [{"role": "reaper"}])
				if m_8 is Dictionary: m_8["atk"] = 100000.0
				else: J.sk(m_8, "atk", 100000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "execute", true)
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_4, [J.g(J.fcall(body, []), "cd"), "clean", "a reaper under Execute"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 5.0, "maxHp": 1000000.0, "dots": {"blight": {"d": 1.0, "t": 3.0}}}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_4, [J.g(J.fcall(body, []), "cd"), "rot", "died Blighted"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 10.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(eq_4, [J.g(J.fcall(tickKill, [a_9, "poison"]), "cd"), "tainted", "a poison tick"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 10.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(eq_4, [J.g(J.fcall(tickKill, [a_9, "burn"]), "cd"), "charred", "a burn tick"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 1.0, "maxHp": 1.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_4, [J.g(J.fcall(body, []), "cd"), "mangled", "the blow went past HP + max HP"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 5.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(fix_4, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok_4, [(not J.has_key(J.fcall(body, []), "cd")), "a plain blow leaves no condition"])
				J.fcall(fresh_4, [])
				a_9 = J.fcall(foe_4, [{"hp": 10.0, "maxHp": 1000000.0}])
				J.fcall(arena_4, [[a_9]])
				J.fcall(ok_4, [(not J.has_key(J.fcall(tickKill, [a_9, "bleed"]), "cd")), "a bleed tick is a plain death"])
			var _f70 = func():
				var _f71 = func(o_2 = null, k_4 = null, d_2 = null):
					J.fcall(fresh_4, [])
					var e_3 = J.fcall(foe_4, [J.call_static("Object", "assign", [{"hp": 10.0, "maxHp": 5.0}, o_2])])
					J.fcall(arena_4, [[e_3]])
					L_GameRuns.KILL = (k_4 if (k_4 is Array or k_4 is Dictionary or (k_4 and k_4 == k_4)) else null)
					L_GameRuns.hurtFoe(e_3, (d_2 if (d_2 is Array or d_2 is Dictionary or (d_2 and d_2 == d_2)) else 1000.0))
					L_GameRuns.KILL = null
					return J.g(L_GameGateRules.corpseOf(e_3), "cd")
				var kill = _f71
				J.fcall(eq_4, [J.fcall(kill, [{"stun": 1.0}, "reap"]), "preserved"])
				J.fcall(eq_4, [J.fcall(kill, [{"dots": {"blight": {"d": 1.0, "t": 2.0}}}, "reap"]), "clean"])
				J.fcall(eq_4, [J.fcall(kill, [{"dots": {"blight": {"d": 1.0, "t": 2.0}}}, "poison"]), "rot"])
				J.fcall(eq_4, [J.fcall(kill, [{}, "poison"]), "tainted", "a poison kill past max HP is still Tainted"])
				J.fcall(eq_4, [J.fcall(kill, [{}, "burn"]), "charred"])
				J.fcall(eq_4, [J.fcall(kill, [{}, null]), "mangled"])
				J.fcall(eq_4, [J.fcall(kill, [{}, null, 15.0]), null, "overkill of exactly max HP is not Mangled"])
				J.fcall(eq_4, [J.fcall(kill, [{}, "blight"]), "rot", "a blight tick on its last turn"])
			return J.fcall(J.get_global("steps"), [["each condition comes from its cause", _f69], ["first match wins (preserved, clean, rot, tainted, charred, mangled)", _f70]])
		J.fcall(test_4, ["Corpses: each condition comes from its cause; first match wins (preserved, clean, rot, tainted, charred, mangled)", _f68])
		var _f72 = func():
			var _f73 = func():
				for k_5 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS])):
					J.fcall(fresh_4, [])
					var c_11 = J.fcall(corpse_4, [{"cd": k_5}])
					J.fcall(raiseScene_4, [[c_11], 10.0])
					J.fcall(fix_4, [0.0])
					L_GameRuns.tryRaise((c_11.get("id") if c_11 is Dictionary else J.g(c_11, "id")))
					var m_9 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))
					J.fcall(eq_4, [J.s((m_9.get("traits") if m_9 is Dictionary else J.g(m_9, "traits"))), J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_5), "trait"), k_5])
					J.fcall(eq_4, [(m_9.get("cd") if m_9 is Dictionary else J.g(m_9, "cd")), k_5])
					pass
				J.fcall(fresh_4, [])
				var c_12 = J.fcall(corpse_4, [{"cd": "charred", "boss": true}])
				J.fcall(raiseScene_4, [[c_12], 10.0])
				J.fcall(fix_4, [0.0])
				L_GameRuns.tryRaise((c_12.get("id") if c_12 is Dictionary else J.g(c_12, "id")))
				var m_10 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(eq_4, [J.gi((m_10.get("traits") if m_10 is Dictionary else J.g(m_10, "traits")), 0.0), "cinderborn"])
				J.fcall(ok_4, [J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, J.gi((m_10.get("traits") if m_10 is Dictionary else J.g(m_10, "traits")), 1.0)), "a boss rolls a second, common trait"])
				J.fcall(fresh_4, [])
				c_12 = J.fcall(corpse_4, [{"cd": "clean", "elite": true, "aff": ["plague"]}])
				J.fcall(raiseScene_4, [[c_12], 10.0])
				J.fcall(fix_4, [0.0])
				L_GameRuns.tryRaise((c_12.get("id") if c_12 is Dictionary else J.g(c_12, "id")))
				m_10 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(eq_4, [J.gi((m_10.get("traits") if m_10 is Dictionary else J.g(m_10, "traits")), 0.0), "unmarred"])
				J.fcall(ok_4, [J.mc_includes((m_10.get("traits") if m_10 is Dictionary else J.g(m_10, "traits")), J.g((L_GamePhasesTown.AFFIX.get("plague") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "plague")), "trait")), "the elite keeps its affix trait"])
				J.fcall(fresh_4, [])
				c_12 = J.fcall(corpse_4, [])
				J.fcall(raiseScene_4, [[c_12], 10.0])
				J.fcall(fix_4, [0.0])
				L_GameRuns.tryRaise((c_12.get("id") if c_12 is Dictionary else J.g(c_12, "id")))
				m_10 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				var _t74 = J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, J.gi((m_10.get("traits") if m_10 is Dictionary else J.g(m_10, "traits")), 0.0))
				J.fcall(ok_4, [((not J.has_key(m_10, "cd")) if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74), "no condition: random as before"])
				var _f75 = func(t_3 = null):
					return ((not J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, t_3)) if J.t(J.gi(L_GameSkillsMarket.TRAITS, t_3)) else J.gi(L_GameSkillsMarket.TRAITS, t_3))
				J.fcall(ok_4, [J.mc_every(L_GameSkillsMarket.DEATH_TRAITS, _f75), "death traits stay out of TRAIT_IDS (Menagerie)"])
			var _f76 = func():
				J.fcall(fresh_4, [])
				J.fcall(raiseScene_4, [[], 10.0])
				var base_1 = L_GameRuns.raiseChance(J.fcall(corpse_4, []))
				for k_6 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS])):
					J.fcall(eq_4, [(J.n(L_GameRuns.raiseChance(J.fcall(corpse_4, [{"cd": k_6}]))) - J.n(base_1)), J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_6), "raise"), k_6])
					pass
				J.fcall(eq_4, [L_GameRuns.raiseChance(J.fcall(corpse_4, [{"cd": "bogus"}])), base_1, "an unknown key adds nothing"])
				var c_13 = J.fcall(corpse_4, [{"cd": "preserved"}])
				J.fcall(raiseScene_4, [[c_13, J.fcall(corpse_4, [{"cd": "mangled"}])], 10.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				var h_5 = J.fcall(renderAll_4, ["raise conditions"])
				var _t77 = J.mc_includes(h_5, "Preserved +15%")
				var _t78 = (J.mc_includes(h_5, "Rises Rimeborn") if (_t77 is Array or _t77 is Dictionary or (_t77 and _t77 == _t77)) else _t77)
				var _t79 = (J.mc_includes(h_5, "Mangled -8%") if (_t78 is Array or _t78 is Dictionary or (_t78 and _t78 == _t78)) else _t78)
				J.fcall(ok_4, [(J.mc_includes(h_5, "Rises Stitched") if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else _t79), "chips on the raise screen"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var x_2 = J.fcall(cdx_4, ["raising"])
				var _t80 = J.mc_includes(x_2, "How they died")
				var _f81 = func(k_7 = null):
					return J.mc_includes(x_2, J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_7), "name"))
				var _t82 = (J.mc_includes(x_2, "How it died") if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)
				J.fcall(ok_4, [(J.mc_every(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS]), _f81) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82), "the Codex table"])
			return J.fcall(J.get_global("steps"), [["the death trait replaces the random one; a boss rolls one more, an elite keeps its affix", _f73], ["the condition moves the raise chance before the clamp, and the raise screen shows it", _f76]])
		J.fcall(test_4, ["Corpses: the death trait replaces the random one; a boss rolls one more, an elite keeps its affix (and 1 more)", _f72])
		var _f83 = func():
			var _f84 = func():
				J.fcall(fresh_4, [])
				var e_4 = J.fcall(foe_4, [{"hp": 1000000.0}])
				J.fcall(arena_4, [[e_4]])
				var r_1 = J.fcall(mkMinion_4, [{"traits": ["rimeborn"]}])
				var c_14 = J.fcall(mkMinion_4, [{"traits": ["cinderborn"]}])
				J.fcall(fix_4, [0.0])
				var _t85 = J.mc_includes(L_GameRuns.minionOnHit(r_1, e_4), "chills it")
				J.fcall(ok_4, [(L_GameGateRules.hasSt(e_4, "chilled") if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else _t85), "Rimeborn chills"])
				var _t86 = J.mc_includes(L_GameRuns.minionOnHit(c_14, e_4), "burns it")
				J.fcall(ok_4, [(J.eq(J.g(J.g((e_4.get("dots") if e_4 is Dictionary else J.g(e_4, "dots")), "burn"), "d"), J.m_round((J.n((c_14.get("atk") if c_14 is Dictionary else J.g(c_14, "atk"))) * J.n(L_GameGateRules.CINDER_K)))) if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else _t86), "Cinderborn burns, sized like venom"])
				J.fcall(fix_4, [0.9])
				var e2 = J.fcall(foe_4, [{"hp": 1000000.0}])
				L_GameRuns.minionOnHit(r_1, e2)
				L_GameRuns.minionOnHit(c_14, e2)
				var _t87 = (not J.t(L_GameGateRules.hasSt(e2, "chilled")))
				J.fcall(ok_4, [((not J.t((e2.get("dots") if e2 is Dictionary else J.g(e2, "dots")))) if (_t87 is Array or _t87 is Dictionary or (_t87 and _t87 == _t87)) else _t87), "only 1 time in 3"])
				L_GameGateRules.addDot(c_14, "burn", 50.0, 2.0)
				J.fcall(ok_4, [(not J.t((c_14.get("dots") if c_14 is Dictionary else J.g(c_14, "dots")))), "immune to burns"])
				L_GameGateRules.addDot(c_14, "poison", 50.0, 2.0)
				J.fcall(ok_4, [J.g((c_14.get("dots") if c_14 is Dictionary else J.g(c_14, "dots")), "poison"), "but not to poison"])
				var p_1 = J.fcall(mkMinion_4, [{}])
				var u = J.fcall(mkMinion_4, [{"traits": ["unmarred"]}])
				var _t88 = (J.m_abs((J.n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp"))) - (J.n((p_1.get("maxHp") if p_1 is Dictionary else J.g(p_1, "maxHp"))) * 1.15))) <= 1.0)
				J.fcall(ok_4, [((J.m_abs((J.n((u.get("atk") if u is Dictionary else J.g(u, "atk"))) - (J.n((p_1.get("atk") if p_1 is Dictionary else J.g(p_1, "atk"))) * 1.15))) <= 1.0) if (_t88 is Array or _t88 is Dictionary or (_t88 and _t88 == _t88)) else _t88), ((((((("Unmarred +15% HP and attack: " + J.s((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))) + "/") + J.s((p_1.get("maxHp") if p_1 is Dictionary else J.g(p_1, "maxHp")))) + " ") + J.s((u.get("atk") if u is Dictionary else J.g(u, "atk")))) + "/") + J.s((p_1.get("atk") if p_1 is Dictionary else J.g(p_1, "atk"))))])
			var _f89 = func():
				J.fcall(fresh_4, [])
				var e_5 = J.fcall(foe_4, [{"hp": 1000000.0}])
				J.fcall(arena_4, [[e_5]])
				var p_2 = J.fcall(mkMinion_4, [{}])
				var m_11 = J.fcall(mkMinion_4, [{"traits": ["stitched"], "cd": "mangled"}])
				J.fcall(ok_4, [(J.m_abs((J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) - (J.n((p_2.get("maxHp") if p_2 is Dictionary else J.g(p_2, "maxHp"))) * 0.9))) <= 1.0), "-10% max HP"])
				J.fcall(ok_4, [J.mc_includes(J.fcall(renderAll_4, ["stitched ready"]), "Stitched &middot; ready"), "ready on the card"])
				L_GameRuns.hurtAlly(m_11, 1000000.0)
				J.fcall(eq_4, [(m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), J.m_round((J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) * J.n(L_GameGateRules.STITCH_HP))), "gets up again"])
				J.fcall(eq_4, [(m_11.get("sx") if m_11 is Dictionary else J.g(m_11, "sx")), 1.0])
				J.fcall(ok_4, [J.mc_includes(J.fcall(renderAll_4, ["stitched spent"]), "Stitched &middot; spent"), "spent on the card"])
				L_GameRuns.hurtAlly(m_11, 1000000.0)
				J.fcall(eq_4, [(m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), 0.0, "only once a room"])
				L_GameGateRules.roomStart([])
				J.fcall(ok_4, [(not J.t((m_11.get("sx") if m_11 is Dictionary else J.g(m_11, "sx")))), "a new room"])
				if m_11 is Dictionary: m_11["hp"] = 5.0
				else: J.sk(m_11, "hp", 5.0)
				if m_11 is Dictionary: m_11["dots"] = {"bleed": {"d": 50.0, "t": 1.0}}
				else: J.sk(m_11, "dots", {"bleed": {"d": 50.0, "t": 1.0}})
				L_GameGateRules.tickDots()
				J.fcall(eq_4, [(m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), J.m_round((J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp"))) * J.n(L_GameGateRules.STITCH_HP))), "a wound that downs it counts too"])
				J.fcall(ok_4, [J.mc_endsWith(L_UiPanels.traitTip(m_11, "stitched"), J.g((L_GameGateRules.CORPSE_CONDS.get("mangled") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "mangled")), "story")), "the tooltip tells how its body died"])
				J.fcall(ok_4, [(not J.mc_includes(L_UiPanels.traitTip(p_2, "thick"), ":")), "others keep the plain text"])
			return J.fcall(J.get_global("steps"), [["Rimeborn chills, Cinderborn burns and is immune, Unmarred is stronger", _f84], ["Stitched rises once per room at 25% HP, with 10% less max HP, and the card shows it", _f89]])
		J.fcall(test_4, ["Corpses: Rimeborn chills, Cinderborn burns and is immune, Unmarred is stronger; Stitched rises once per room at 25% HP, with 10% less max HP, and the card shows it", _f83])
		var _f90 = func():
			J.fcall(fresh_4, [])
			J.fcall(mkMinion_4, [{"traits": ["rimeborn", "bogus"], "cd": "preserved"}])
			J.fcall(mkMinion_4, [{"traits": ["stitched"], "cd": "weird"}])
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.s(J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 0.0), "traits")), "rimeborn"])
			J.fcall(eq_4, [J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 0.0), "cd"), "preserved"])
			J.fcall(ok_4, [(not J.has_key(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 1.0), "cd")), "an unknown condition is dropped"])
			J.fcall(eq_4, [J.s(J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 1.0), "traits")), "stitched"])
			for k_8 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.CORPSE_CONDS])):
				var _t91 = J.mc_has(L_Tr.TR_DICT, J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_8), "name"))
				var _t92 = (J.mc_has(L_Tr.TR_DICT, J.mc_replace(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_8), "when"), _RE9, "")) if (_t91 is Array or _t91 is Dictionary or (_t91 and _t91 == _t91)) else _t91)
				J.fcall(ok_4, [(J.mc_has(L_Tr.TR_DICT, J.mc_replace(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, k_8), "story"), _RE9, "")) if (_t92 is Array or _t92 is Dictionary or (_t92 and _t92 == _t92)) else _t92), ("tr " + J.s(k_8))])
				pass
			for t_4 in J.iter(L_GameSkillsMarket.DEATH_TRAITS):
				var _t93 = J.mc_has(L_Tr.TR_DICT, J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "name"))
				J.fcall(ok_4, [((not J.eq(L_UiView.trText(J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "desc")), J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "desc"))) if (_t93 is Array or _t93 is Dictionary or (_t93 and _t93 == _t93)) else _t93), ("tr " + J.s(t_4))])
				pass
			var _t94 = (not J.eq(L_UiView.trText("Rises Rimeborn"), "Rises Rimeborn"))
			var _t95 = (J.mc_includes(L_UiView.trText("Preserved +15%"), "+15%") if (_t94 is Array or _t94 is Dictionary or (_t94 and _t94 == _t94)) else _t94)
			J.fcall(ok_4, [((not J.eq(L_UiView.trText("Preserved +15%"), "Preserved +15%")) if (_t95 is Array or _t95 is Dictionary or (_t95 and _t95 == _t95)) else _t95), "tr chips"])
			J.fcall(ok_4, [J.mc_startsWith(L_UiView.trText("Mn3 is Stitched together and gets up again."), "Mn3 "), "tr log"])
		J.fcall(test_4, ["Corpses: save repair keeps good condition keys and drops unknown ones; Turkish is present", _f90])
	J.fcall(_f64, [])
	var _f96 = func():
		var _d97 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d97.get("test") if _d97 is Dictionary else J.g(_d97, "test"))
		var ok_5 = (_d97.get("ok") if _d97 is Dictionary else J.g(_d97, "ok"))
		var eq_5 = (_d97.get("eq") if _d97 is Dictionary else J.g(_d97, "eq"))
		var fresh_5 = (_d97.get("fresh") if _d97 is Dictionary else J.g(_d97, "fresh"))
		var foe_5 = (_d97.get("foe") if _d97 is Dictionary else J.g(_d97, "foe"))
		var arena_5 = (_d97.get("arena") if _d97 is Dictionary else J.g(_d97, "arena"))
		var mkMinion_5 = (_d97.get("mkMinion") if _d97 is Dictionary else J.g(_d97, "mkMinion"))
		var seed__4 = (_d97.get("seed") if _d97 is Dictionary else J.g(_d97, "seed"))
		var renderAll_5 = (_d97.get("renderAll") if _d97 is Dictionary else J.g(_d97, "renderAll"))
		var cdx_5 = (_d97.get("cdx") if _d97 is Dictionary else J.g(_d97, "cdx"))
		var _f98 = func():
			var _f99 = func():
				J.fcall(fresh_5, [])
				for r_2 in J.iter(J.call_static("Object", "keys", [L_GameData.ROLES])):
					J.fcall(eq_5, [J.length_(L_GameSkillsMarket.roleMarks(r_2)), 2.0, r_2])
					pass
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("bulwark") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "bulwark")), "v"), 0.2])
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("spiked") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "spiked")), "v"), 0.1])
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("marksman") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "marksman")), "v"), 0.1])
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("volley") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "volley")), "v"), 0.2])
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("warden") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "warden")), "v"), 0.2])
				J.fcall(eq_5, [J.g((L_GameSkillsMarket.MARK.get("butcher") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "butcher")), "v"), 0.15])
				J.fcall(eq_5, [L_GameSkillsMarket.BUTCHER_LOW, 0.4])
				var m_12 = J.fcall(mkMinion_5, [{"role": "vanguard"}])
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_12), 0.0])
				if m_12 is Dictionary: m_12["stage"] = 1.0
				else: J.sk(m_12, "stage", 1.0)
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_12), 0.0])
				if m_12 is Dictionary: m_12["stage"] = 2.0
				else: J.sk(m_12, "stage", 2.0)
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_12), 1.0])
				if m_12 is Dictionary: m_12["stage"] = 4.0
				else: J.sk(m_12, "stage", 4.0)
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_12), 2.0])
				if m_12 is Dictionary: m_12["thrall"] = true
				else: J.sk(m_12, "thrall", true)
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_12), 0.0, "a siege thrall chooses nothing"])
				J.del(m_12, "thrall")
			var _f100 = func():
				var m_13 = [null]
				var n_2 = [null]
				var b_9 = [null]
				var near2 = [null]
				var _fn101 = func(a_10 = null, x_3 = null):
					J.fcall(ok_5, [(J.m_abs((J.n(a_10) - J.n(x_3))) < 1.0e-9), ((J.s(a_10) + " vs ") + J.s(x_3))])
				near2[0] = _fn101
				J.fcall(fresh_5, [])
				m_13[0] = J.fcall(mkMinion_5, [{"role": "reaper", "stage": 2.0}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_5, [(not J.t(L_GameSkillsMarket.chooseMark(J.g(m_13[0], "uid"), "bulwark"))), "another role's mark is refused"])
				J.fcall(ok_5, [L_GameSkillsMarket.chooseMark(J.g(m_13[0], "uid"), "butcher")])
				J.fcall(eq_5, [J.mc_join(J.g(m_13[0], "marks")), "butcher"])
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(m_13[0]), 0.0])
				J.fcall(ok_5, [(not J.t(L_GameSkillsMarket.chooseMark(J.g(m_13[0], "uid"), "harvester"))), "no second pick before Eternal"])
				J.sk(m_13[0], "stage", 4.0)
				J.fcall(eq_5, [J.mc_join(L_GameSkillsMarket.markOpts(m_13[0])), "butcher,harvester"])
				J.fcall(ok_5, [L_GameSkillsMarket.chooseMark(J.g(m_13[0], "uid"), "butcher")])
				J.fcall(eq_5, [L_GameSkillsMarket.markLv(m_13[0], "butcher"), 2.0])
				J.fcall(near2[0], [L_GameSkillsMarket.markV(m_13[0], "butcher"), 0.3])
				n_2[0] = J.fcall(mkMinion_5, [{"role": "reaper", "stage": 4.0}])
				J.fcall(ok_5, [L_GameSkillsMarket.chooseMark(J.g(n_2[0], "uid"), "harvester")])
				J.fcall(ok_5, [L_GameSkillsMarket.chooseMark(J.g(n_2[0], "uid"), "butcher")])
				J.fcall(eq_5, [L_GameSkillsMarket.markLv(n_2[0], "harvester"), 1.0])
				J.fcall(eq_5, [L_GameSkillsMarket.markLv(n_2[0], "butcher"), 1.0])
				b_9[0] = J.fcall(mkMinion_5, [{"role": "striker", "stage": 2.0}])
				J.fcall(arena_5, [[J.fcall(foe_5, [])]])
				J.fcall(ok_5, [(not J.t(L_GameSkillsMarket.chooseMark(J.g(b_9[0], "uid"), "marksman"))), "not mid-fight"])
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(b_9[0]), 1.0, "it waits"])
			return J.fcall(J.get_global("steps"), [["two per role; a choice is due at Elder and Eternal, worked out from the stage", _f99], ["pick one at Elder, then empower it or take the other at Eternal; out of battle only", _f100]])
		J.fcall(test_5, ["Marks: two per role; a choice is due at Elder and Eternal, worked out from the stage; pick one at Elder, then empower it or take the other at Eternal; out of battle only", _f98])
		var _f102 = func():
			var _f103 = func():
				J.fcall(fresh_5, [])
				var _m_14 = J.fcall(mkMinion_5, [{"role": "mender", "stage": 3.0}])
				var _y = J.fcall(mkMinion_5, [{"role": "mender", "stage": 1.0}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_5, [J.g(J.gi((g_2.get("army") if g_2 is Dictionary else J.g(g_2, "army")), 0.0), "marks"), null])
				J.fcall(eq_5, [L_GameSkillsMarket.markPend(J.gi((g_2.get("army") if g_2 is Dictionary else J.g(g_2, "army")), 0.0)), 1.0, "a free choice"])
				var j = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.sk(J.gi((j.get("army") if j is Dictionary else J.g(j, "army")), 0.0), "marks", ["warden", "bulwark", "purifier"])
				J.sk(J.gi((j.get("army") if j is Dictionary else J.g(j, "army")), 1.0), "marks", ["warden"])
				g_2 = L_GamePlayer.normalizeSave(j)
				J.fcall(eq_5, [J.mc_join(J.g(J.gi((g_2.get("army") if g_2 is Dictionary else J.g(g_2, "army")), 0.0), "marks")), "warden", "off-role dropped, no more than the stage allows"])
				J.fcall(eq_5, [J.g(J.gi((g_2.get("army") if g_2 is Dictionary else J.g(g_2, "army")), 1.0), "marks"), null, "a Greater has no mark yet"])
			var _f104 = func():
				J.fcall(fresh_5, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var a_11 = J.fcall(mkMinion_5, [{"role": "striker", "lvl": 8.0, "stage": 2.0, "marks": ["volley"]}])
				var b_10 = J.fcall(mkMinion_5, [{"role": "striker", "lvl": 5.0, "stage": 2.0, "marks": ["marksman"]}])
				var k_9 = L_GamePhasesTown.fuse((a_11.get("uid") if a_11 is Dictionary else J.g(a_11, "uid")), (b_10.get("uid") if b_10 is Dictionary else J.g(b_10, "uid")))
				J.fcall(eq_5, [k_9, a_11])
				J.fcall(eq_5, [J.mc_join((a_11.get("marks") if a_11 is Dictionary else J.g(a_11, "marks"))), "volley"])
			return J.fcall(J.get_global("steps"), [["old Elders get a free choice on load; junk and extra marks are dropped", _f103], ["fusion keeps the survivor's marks; the absorbed one's are lost", _f104]])
		J.fcall(test_5, ["Marks: old Elders get a free choice on load; junk and extra marks are dropped; fusion keeps the survivor's marks; the absorbed one's are lost", _f102])
		var _f105 = func():
			J.fcall(fresh_5, [])
			var a_12 = J.fcall(foe_5, [{"role": "striker", "hp": 1000000.0, "atk": 30.0}])
			J.fcall(arena_5, [[a_12]])
			var v_1 = J.fcall(mkMinion_5, [{"role": "vanguard", "stage": 4.0, "marks": ["bulwark", "bulwark"]}])
			var _s = J.fcall(mkMinion_5, [{"role": "striker"}])
			if v_1 is Dictionary: v_1["hp"] = 1000000.0
			else: J.sk(v_1, "hp", 1000000.0)
			if v_1 is Dictionary: v_1["maxHp"] = 1000000.0
			else: J.sk(v_1, "maxHp", 1000000.0)
			J.fcall(seed__4, [21.0])
			var n_3 = {"p": 0.0, "v": 0.0, "s": 0.0, "bw": 0.0}
			var i_2 = 0.0
			var _first106 = true
			while true:
				if not _first106:
					i_2 = J.n(i_2) + 1.0
					pass
				_first106 = false
				if not (J.lt(i_2, 3000.0)):
					break
				J.del(a_12, "it")
				L_GameGateRules.rollIntent(a_12)
				var t_5 = J.g((a_12.get("it") if a_12 is Dictionary else J.g(a_12, "it")), "t")
				if J.t(J.g((a_12.get("it") if a_12 is Dictionary else J.g(a_12, "it")), "bw")):
					var _o107 = n_3
					var _t108 = J.n((_o107.get("bw") if _o107 is Dictionary else J.g(_o107, "bw")))
					if _o107 is Dictionary: _o107["bw"] = _t108 + 1.0
					else: J.sk(_o107, "bw", _t108 + 1.0)
					J.fcall(eq_5, [t_5, L_GameRuns.fxKey(v_1), "a Bulwark intent names the Bulwark"])
					pass
				var _o109 = n_3
				var _k110 = ("p" if (t_5 is String and t_5 == "p") else ("v" if J.eq(t_5, L_GameRuns.fxKey(v_1)) else "s"))
				var _t111 = J.n(J.gi(_o109, _k110))
				J.si(_o109, _k110, _t111 + 1.0)
				pass
			var back = J.add((n_3.get("p") if n_3 is Dictionary else J.g(n_3, "p")), (n_3.get("s") if n_3 is Dictionary else J.g(n_3, "s")))
			var aimed = J.add(back, (n_3.get("bw") if n_3 is Dictionary else J.g(n_3, "bw")))
			J.fcall(ok_5, [(J.m_abs((J.div(J.n((n_3.get("bw") if n_3 is Dictionary else J.g(n_3, "bw"))), J.n(aimed)) - 0.4)) < 0.05), ((("about 40% of back-row blows taken: " + J.s((n_3.get("bw") if n_3 is Dictionary else J.g(n_3, "bw")))) + "/") + J.s(aimed))])
			if v_1 is Dictionary: v_1["marks"] = ["spiked"]
			else: J.sk(v_1, "marks", ["spiked"])
			var none = 0.0
			var i_3 = 0.0
			var _first112 = true
			while true:
				if not _first112:
					i_3 = J.n(i_3) + 1.0
					pass
				_first112 = false
				if not (J.lt(i_3, 500.0)):
					break
				J.del(a_12, "it")
				L_GameGateRules.rollIntent(a_12)
				if J.t(J.g((a_12.get("it") if a_12 is Dictionary else J.g(a_12, "it")), "bw")):
					none = J.n(none) + 1.0
					pass
				pass
			J.fcall(eq_5, [none, 0.0, "no Bulwark, no redirect"])
			if v_1 is Dictionary: v_1["marks"] = ["bulwark", "bulwark"]
			else: J.sk(v_1, "marks", ["bulwark", "bulwark"])
			if a_12 is Dictionary: a_12["it"] = {"k": "atk", "t": L_GameRuns.fxKey(v_1), "bw": 1.0}
			else: J.sk(a_12, "it", {"k": "atk", "t": L_GameRuns.fxKey(v_1), "bw": 1.0})
			var info = L_GameGateRules.intentInfo(a_12)
			var _t113 = J.mc_test(_RE10, (info.get("tip") if info is Dictionary else J.g(info, "tip")))
			J.fcall(ok_5, [(J.eq((info.get("txt") if info is Dictionary else J.g(info, "txt")), ("Attacks " + J.s((v_1.get("nick") if v_1 is Dictionary else J.g(v_1, "nick"))))) if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else _t113), ((J.s((info.get("txt") if info is Dictionary else J.g(info, "txt"))) + " / ") + J.s((info.get("tip") if info is Dictionary else J.g(info, "tip"))))])
			var hp = (v_1.get("hp") if v_1 is Dictionary else J.g(v_1, "hp"))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
			L_GameRuns.act("strike")
			J.fcall(ok_5, [J.lt((v_1.get("hp") if v_1 is Dictionary else J.g(v_1, "hp")), hp), "the Bulwark took it"])
			var _f114 = func(l = null):
				return J.eq((l.get("m") if l is Dictionary else J.g(l, "m")), (("Bulwark: " + J.s((v_1.get("nick") if v_1 is Dictionary else J.g(v_1, "nick")))) + " intercepts Test Foe's blow."))
			J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f114), "logged"])
		J.fcall(test_5, ["Marks: Bulwark is planned in the foe's intent, and the blow lands where the card said", _f105])
		var _f115 = func():
			var _f116 = func(marks = null):
				J.fcall(fresh_5, [])
				var a_13 = J.fcall(foe_5, [{"hp": 1000000.0, "atk": 200.0}])
				J.fcall(arena_5, [[a_13]])
				var v_2 = J.fcall(mkMinion_5, [{"role": "vanguard", "stage": 2.0, "marks": marks}])
				if v_2 is Dictionary: v_2["hp"] = 10000000.0
				else: J.sk(v_2, "hp", 10000000.0)
				if v_2 is Dictionary: v_2["maxHp"] = 10000000.0
				else: J.sk(v_2, "maxHp", 10000000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 3.0)
				J.fcall(seed__4, [3.0])
				L_GameRuns.act("strike")
				return (1000000.0 - J.n((a_13.get("hp") if a_13 is Dictionary else J.g(a_13, "hp"))))
			var spike = _f116
			var sp = J.fcall(spike, [["spiked"]])
			var no = J.fcall(spike, [["bulwark"]])
			J.fcall(ok_5, [J.gt(sp, no), ((("spikes: " + J.s(sp)) + " vs ") + J.s(no))])
			var _f117 = func(marks_1 = null):
				J.fcall(fresh_5, [])
				var a_14 = J.fcall(foe_5, [{"hp": 1000000000.0, "atk": 0.0, "stun": 1000000000.0}])
				J.fcall(arena_5, [[a_14]])
				var m_15 = J.fcall(mkMinion_5, [{"role": "striker", "stage": 2.0, "marks": marks_1}])
				if m_15 is Dictionary: m_15["atk"] = 50.0
				else: J.sk(m_15, "atk", 50.0)
				J.fcall(seed__4, [8.0])
				var c0 = L_GamePlayer.T_("crits")
				var i_4 = 0.0
				var _first118 = true
				while true:
					if not _first118:
						i_4 = J.n(i_4) + 1.0
						pass
					_first118 = false
					if not (J.lt(i_4, 300.0)):
						break
					L_GameRuns.act("strike")
					pass
				return (J.n(L_GamePlayer.T_("crits")) - J.n(c0))
			var crits = _f117
			var cm = J.fcall(crits, [["marksman"]])
			var cv = J.fcall(crits, [["volley"]])
			J.fcall(ok_5, [J.gt(cm, J.add(cv, 20.0)), ((("marksman crits " + J.s(cm)) + " vs ") + J.s(cv))])
			var _f119 = func(marks_2 = null):
				J.fcall(fresh_5, [])
				var a_15 = J.fcall(foe_5, [{"hp": 1000000.0, "maxHp": 10000000.0, "atk": 0.0}])
				J.fcall(arena_5, [[a_15]])
				var m_16 = J.fcall(mkMinion_5, [{"role": "reaper", "stage": 2.0, "marks": marks_2}])
				if m_16 is Dictionary: m_16["atk"] = 1000.0
				else: J.sk(m_16, "atk", 1000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "atk", 0.0)
				J.fcall(seed__4, [6.0])
				L_GameRuns.act("strike")
				return (1000000.0 - J.n((a_15.get("hp") if a_15 is Dictionary else J.g(a_15, "hp"))))
			var low_1 = _f119
			var bu = J.fcall(low_1, [["butcher"]])
			var hv = J.fcall(low_1, [["harvester"]])
			J.fcall(ok_5, [(J.lt(bu, (J.n(hv) * 1.35)) if J.t(J.gt(bu, (J.n(hv) * 1.08))) else J.gt(bu, (J.n(hv) * 1.08))), ((("butcher " + J.s(bu)) + " vs ") + J.s(hv))])
			J.fcall(fresh_5, [])
			var f1 = J.fcall(foe_5, [{"name": "First", "hp": 1000000.0, "atk": 0.0}])
			var f2 = J.fcall(foe_5, [{"name": "Second", "hp": 1000000.0, "atk": 0.0}])
			J.fcall(arena_5, [[f1, f2]])
			var s_1 = J.fcall(mkMinion_5, [{"role": "striker", "stage": 2.0, "marks": ["volley"]}])
			if s_1 is Dictionary: s_1["atk"] = 500.0
			else: J.sk(s_1, "atk", 500.0)
			J.fcall(seed__4, [2.0])
			L_GameRuns.act("strike")
			J.fcall(ok_5, [J.lt((f2.get("hp") if f2 is Dictionary else J.g(f2, "hp")), 1000000.0), "the second foe is hit"])
			var _f120 = func(l_1 = null):
				return J.mc_startsWith((l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")), (("Volley: " + J.s((s_1.get("nick") if s_1 is Dictionary else J.g(s_1, "nick")))) + " also hits Second for "))
			J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f120), "logged"])
		J.fcall(test_5, ["Marks: Spiked hurts attackers; Marksman crits more; Butcher hits low foes harder; Volley hits a second foe", _f115])
		var _f121 = func():
			var _f122 = func():
				J.fcall(fresh_5, [])
				var a_16 = J.fcall(foe_5, [{"name": "Wall", "hp": 10000000.0, "atk": 0.0}])
				var b_11 = J.fcall(foe_5, [{"name": "Chaff", "hp": 2.0, "atk": 0.0}])
				J.fcall(arena_5, [[a_16, b_11]])
				var m_17 = J.fcall(mkMinion_5, [{"role": "reaper", "stage": 2.0, "marks": ["harvester"]}])
				if m_17 is Dictionary: m_17["atk"] = 1000.0
				else: J.sk(m_17, "atk", 1000.0)
				J.fcall(seed__4, [4.0])
				var s0 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)
				L_GameRuns.act("strike")
				J.fcall(eq_5, [(b_11.get("dead") if b_11 is Dictionary else J.g(b_11, "dead")), true])
				J.fcall(eq_5, [(J.n((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)) - J.n(s0)), 1.0, "one Soul"])
				var _f123 = func(l_2 = null):
					return J.mc_test(_RE11, (l_2.get("m") if l_2 is Dictionary else J.g(l_2, "m")))
				J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f123)])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), J.fcall(foe_5, [{"name": "Chaff Two", "hp": 2.0, "atk": 0.0}]))
				L_GameRuns.act("strike")
				J.fcall(eq_5, [(J.n((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)) - J.n(s0)), 1.0, "only the first kill each room"])
				if m_17 is Dictionary: m_17["marks"] = ["harvester", "harvester"]
				else: J.sk(m_17, "marks", ["harvester", "harvester"])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), J.fcall(foe_5, [{"name": "Chaff Three", "hp": 2.0, "atk": 0.0}]))
				L_GameRuns.act("strike")
				J.fcall(eq_5, [(J.n((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)) - J.n(s0)), 2.0, "empowered: a second kill counts"])
			var _f124 = func():
				J.fcall(fresh_5, [])
				var a_17 = J.fcall(foe_5, [{"hp": 1000000.0, "atk": 0.0}])
				J.fcall(arena_5, [[a_17]])
				var m_18 = J.fcall(mkMinion_5, [{"role": "mender", "stage": 2.0, "marks": ["warden"]}])
				if m_18 is Dictionary: m_18["atk"] = 100.0
				else: J.sk(m_18, "atk", 100.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", J.m_round((J.n(L_GamePlayer.pMax()) * 0.3)))
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
				J.fcall(seed__4, [5.0])
				L_GameRuns.act("strike")
				J.fcall(ok_5, [J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), 0.0), "you hold a ward"])
				var _f125 = func(l_3 = null):
					return J.mc_test(_RE12, (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m")))
				J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f125)])
				var v_3 = J.fcall(mkMinion_5, [{"role": "vanguard"}])
				if v_3 is Dictionary: v_3["mw"] = 10.0
				else: J.sk(v_3, "mw", 10.0)
				var hp_1 = (v_3.get("hp") if v_3 is Dictionary else J.g(v_3, "hp"))
				L_GameRuns.hurtAlly(v_3, 4.0)
				J.fcall(eq_5, [(v_3.get("hp") if v_3 is Dictionary else J.g(v_3, "hp")), hp_1, "the ward soaks first"])
				J.fcall(eq_5, [(v_3.get("mw") if v_3 is Dictionary else J.g(v_3, "mw")), 6.0])
				L_GameRuns.hurtAlly(v_3, 10.0)
				J.fcall(eq_5, [(v_3.get("hp") if v_3 is Dictionary else J.g(v_3, "hp")), (J.n(hp_1) - 4.0)])
				L_GameGateRules.clearAll(v_3)
				J.fcall(eq_5, [(v_3.get("mw") if v_3 is Dictionary else J.g(v_3, "mw")), null, "gone with the room"])
				J.fcall(fresh_5, [])
				J.fcall(arena_5, [[J.fcall(foe_5, [{"hp": 1000000.0, "atk": 0.0}])]])
				var p_3 = J.fcall(mkMinion_5, [{"role": "mender", "stage": 2.0, "marks": ["purifier"]}])
				if p_3 is Dictionary: p_3["atk"] = 50.0
				else: J.sk(p_3, "atk", 50.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", J.m_round((J.n(L_GamePlayer.pMax()) * 0.3)))
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots", {"bleed": {"d": 1.0, "t": 3.0}, "burn": {"d": 1.0, "t": 3.0}})
				J.fcall(seed__4, [5.0])
				L_GameRuns.act("strike")
				J.fcall(eq_5, [(J.length_(J.call_static("Object", "keys", [(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots")) else {})])) <= 1.0), true, "one wound lifted"])
				var _f126 = func(l_4 = null):
					return J.eq((l_4.get("m") if l_4 is Dictionary else J.g(l_4, "m")), (("Purifier: " + J.s((p_3.get("nick") if p_3 is Dictionary else J.g(p_3, "nick")))) + " cleanses you."))
				J.fcall(ok_5, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f126)])
			return J.fcall(J.get_global("steps"), [["Harvester takes a Soul from its first kill each room (two when empowered)", _f122], ["Warden wards the healed ally (you or a minion, gone with the room); Purifier lifts a wound", _f124]])
		J.fcall(test_5, ["Marks: Harvester takes a Soul from its first kill each room (two when empowered) (and 1 more)", _f121])
		var _f127 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			J.fcall(fresh_5, [])
			var m_19 = J.fcall(mkMinion_5, [{"role": "vanguard", "stage": 2.0}])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			var h_6 = J.fcall(renderAll_5, ["army"])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Ready to choose"])])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Choose a mark"])])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Spiked", "Bulwark"])])
			var _f129 = func(g_3 = null):
				return J.eq((g_3.get("t") if g_3 is Dictionary else J.g(g_3, "t")), "A minion is ready to choose its mark.")
			J.fcall(ok_5, [J.mc_some(L_UiPanels.goals(), _f129), "What next"])
			J.mcall(L_UiInput.ACTIONS, "mark", [(J.s((m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))) + "|bulwark")])
			J.fcall(eq_5, [J.mc_join((m_19.get("marks") if m_19 is Dictionary else J.g(m_19, "marks"))), "bulwark"])
			h_6 = J.fcall(renderAll_5, ["army"])
			var _t130 = (not J.mc_test(_RE14, h_6))
			J.fcall(ok_5, [((not J.mc_test(_RE13, h_6)) if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else _t130)])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Takes 20% of the single blows"]), "a chip with its tooltip"])
			if m_19 is Dictionary: m_19["stage"] = 4.0
			else: J.sk(m_19, "stage", 4.0)
			h_6 = J.fcall(renderAll_5, ["army"])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Empower Bulwark", "Spiked"])])
			J.mcall(L_UiInput.ACTIONS, "mark", [(J.s((m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))) + "|bulwark")])
			var _t132 = J.mc_test(_RE19, J.fcall(renderAll_5, ["army"]))
			J.fcall(ok_5, [(J.mc_test(_RE20, J.fcall(renderAll_5, ["army"])) if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else _t132)])
			var c_15 = J.fcall(cdx_5, ["army"])
			J.fcall(ok_5, [J.mc_test(_RE21, c_15)])
			var _f133 = func(k_10 = null):
				return J.fcall(ok_5, [J.mc_includes(c_15, J.g(J.gi(L_GameSkillsMarket.MARK, k_10), "name")), k_10])
			J.mc_forEach(L_GameSkillsMarket.MARK_IDS, _f133)
			var _xs134 = J.exc_save()
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			pass
			if J.exc == null:
				var T_ = ["Marks", "Ready to choose", "Choose its mark out of battle, on its card on the Army page", "A minion is ready to choose its mark.", "Bulwark (empowered)", "Empower Bulwark", "Take Spiked", "Volley: Rex also hits Rat for 12.", "Harvester: Rex harvests a Soul (2/5).", "Warden: Rex wards you for 9.", "Warden: Rex wards Bob for 9.", "Purifier: Rex cleanses you.", "Purifier: Rex cleanses Bob.", "Bulwark: Rex intercepts Rat's blow.", "Bulwark: Rex steps in front of a blow meant for your back row.", "At Elder a minion takes one of two marks; at Eternal it empowers that mark (its numbers doubled) or takes the other."]
				pass
				if J.exc == null:
					for k_11 in J.iter(L_GameSkillsMarket.MARK_IDS):
						var d_3 = J.gi(L_GameSkillsMarket.MARK, k_11)
						J.mc_push(T_, (d_3.get("name") if d_3 is Dictionary else J.g(d_3, "name")), J.mcall(d_3, "desc", [(d_3.get("v") if d_3 is Dictionary else J.g(d_3, "v"))]), J.mcall(d_3, "desc", [(2.0 * J.n((d_3.get("v") if d_3 is Dictionary else J.g(d_3, "v"))))]), (((J.s(J.mcall(d_3, "desc", [(d_3.get("v") if d_3 is Dictionary else J.g(d_3, "v"))])) + ". Empowered: ") + J.s(J.mcall(d_3, "desc", [(2.0 * J.n((d_3.get("v") if d_3 is Dictionary else J.g(d_3, "v"))))]))) + "."))
						pass
					pass
					if J.exc == null:
						var _f135 = func(t_6 = null):
							return J.fcall(ok_5, [(not J.eq(L_UiView.trText(t_6), t_6)), ((("untranslated: " + J.s(t_6)) + " -> ") + J.s(L_UiView.trText(t_6)))])
						J.mc_forEach(T_, _f135)
						pass
						if J.exc == null:
							var _f136 = func(x_4 = null):
								return J.mc_trim(J.mc_replace(x_4, J.re("&#39;", "g"), "'"))
							var _f137 = func(x_5 = null):
								return J.mc_test(_RE22, x_5)
							var nodes = J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(J.gi(J.mc_split(L_UiCodex.codexSection("army"), "<p class=\"group-h\">Marks</p>"), 1.0), J.re("<[^>]+>", "g"), "|"), "|"), _f136), _f137)
							pass
							if J.exc == null:
								J.fcall(ok_5, [((float(nodes.size()) if nodes is Array else J.length_(nodes)) >= 9.0)])
								pass
								if J.exc == null:
									var _f138 = func(x_6 = null):
										return J.fcall(ok_5, [(not J.eq(L_UiView.trText(x_6), x_6)), ("untranslated: " + J.s(x_6))])
									J.mc_forEach(nodes, _f138)
									pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs134)
		J.fcall(test_5, ["Marks: card chips, the Army tab's Marks section, What next, the Codex, all in Turkish too", _f127])
	J.fcall(_f96, [])
	var _f139 = func():
		var _d140 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d140.get("test") if _d140 is Dictionary else J.g(_d140, "test"))
		var ok_6 = (_d140.get("ok") if _d140 is Dictionary else J.g(_d140, "ok"))
		var eq_6 = (_d140.get("eq") if _d140 is Dictionary else J.g(_d140, "eq"))
		var fix_5 = (_d140.get("fix") if _d140 is Dictionary else J.g(_d140, "fix"))
		var foe_6 = (_d140.get("foe") if _d140 is Dictionary else J.g(_d140, "foe"))
		var arena_6 = (_d140.get("arena") if _d140 is Dictionary else J.g(_d140, "arena"))
		var mkMinion_6 = (_d140.get("mkMinion") if _d140 is Dictionary else J.g(_d140, "mkMinion"))
		var renderAll_6 = (_d140.get("renderAll") if _d140 is Dictionary else J.g(_d140, "renderAll"))
		var _f141 = func():
			var _f142 = func():
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 999.0}])]])
				var m_20 = J.fcall(mkMinion_6, [{}])
				var g_4 = J.fcall(mkMinion_6, [{"traits": ["gravebound"]}])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 0.0)
				J.fcall(eq_6, [L_GameRuns.shatterOdds(m_20), L_GameRuns.SHATTER_BASE])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 4.0)
				J.fcall(eq_6, [L_GameRuns.shatterOdds(m_20), J.m_max_v([L_GameRuns.SHATTER_MIN, (J.n(L_GameRuns.SHATTER_BASE) - (J.n(L_GameData.A("will")) * J.n(L_GameRuns.SHATTER_WILL)))])])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 99.0)
				J.fcall(eq_6, [L_GameRuns.shatterOdds(m_20), L_GameRuns.SHATTER_MIN, "the floor"])
				J.fcall(eq_6, [L_GameRuns.shatterOdds(g_4), 0.0, "Grave-bound"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", true)
				J.fcall(eq_6, [L_GameRuns.shatterOdds(m_20), 0.0, "home ground"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", false)
			var _f143 = func():
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 0.0)
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 0.0, "dead": true}])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
				var a_18 = J.fcall(mkMinion_6, [{"nick": "Grim"}])
				var b_12 = J.fcall(mkMinion_6, [{"nick": "Rattle"}])
				var c_16 = J.fcall(mkMinion_6, [{"nick": "Hale"}])
				if a_18 is Dictionary: a_18["hp"] = 0.0
				else: J.sk(a_18, "hp", 0.0)
				if b_12 is Dictionary: b_12["hp"] = 0.0
				else: J.sk(b_12, "hp", 0.0)
				J.fcall(fix_5, [0.99])
				L_GameRuns.roomWon()
				J.fcall(ok_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"), "the gate is cleared"])
				var _t144 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_18)
				J.fcall(ok_6, [(J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_12) if (_t144 is Array or _t144 is Dictionary or (_t144 and _t144 == _t144)) else _t144), "a 99 roll binds them back"])
				J.fcall(eq_6, [(a_18.get("hp") if a_18 is Dictionary else J.g(a_18, "hp")), J.m_ceil((J.n((a_18.get("maxHp") if a_18 is Dictionary else J.g(a_18, "maxHp"))) * J.n(L_GameRuns.BIND_HP)))])
				J.fcall(ok_6, [J.gt((c_16.get("hp") if c_16 is Dictionary else J.g(c_16, "hp")), 0.0)])
				J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "m"), (("Downed but bound back together at 40% HP: Grim, Rattle. The chance to shatter was " + J.s(L_GameRuns.SHATTER_BASE)) + "%.")])
				J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "c"), "down"])
				var _f145 = func(e_6 = null):
					return J.mc_test(_RE23, (e_6.get("m") if e_6 is Dictionary else J.g(e_6, "m")))
				J.fcall(eq_6, [J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f145)), 1.0, "one line for all of them"])
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 0.0, "dead": true}])]])
				var d_4 = J.fcall(mkMinion_6, [{"nick": "Brine"}])
				if d_4 is Dictionary: d_4["hp"] = 0.0
				else: J.sk(d_4, "hp", 0.0)
				J.fcall(fix_5, [0.0])
				L_GameRuns.roomWon()
				var e_7 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0)
				J.fcall(ok_6, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), d_4))])
				var _t146 = J.mc_startsWith((e_7.get("m") if e_7 is Dictionary else J.g(e_7, "m")), "Brine, ")
				J.fcall(ok_6, [(J.mc_endsWith((e_7.get("m") if e_7 is Dictionary else J.g(e_7, "m")), ((", shattered and is gone (" + J.s(L_GameRuns.SHATTER_BASE)) + "% chance).")) if (_t146 is Array or _t146 is Dictionary or (_t146 and _t146 == _t146)) else _t146), (e_7.get("m") if e_7 is Dictionary else J.g(e_7, "m"))])
				J.fcall(eq_6, [(e_7.get("c") if e_7 is Dictionary else J.g(e_7, "c")), "bad"])
				J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 0.0, "dead": true}])]])
				var g_5 = J.fcall(mkMinion_6, [{"nick": "Bound", "traits": ["gravebound"]}])
				if g_5 is Dictionary: g_5["hp"] = 0.0
				else: J.sk(g_5, "hp", 0.0)
				J.fcall(fix_5, [0.0])
				L_GameRuns.roomWon()
				J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), 0.0), "m"), "Downed but bound back together at 40% HP: Bound. None of them could shatter."])
			return J.fcall(J.get_global("steps"), [["the shatter chance is 25% less 1.5% per Will, never under 5%; Grave-bound, Bone Bank and sieges make it 0", _f142], ["after a won room (the boss room too) the bound-back and the shattered lead the log, with their odds", _f143]])
		J.fcall(test_6, ["Downed minions: the shatter chance is 25% less 1.5% per Will, never under 5%; Grave-bound, Bone Bank and sieges make it 0 (and 1 more)", _f141])
		var _f147 = func():
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 0.0)
			J.fcall(arena_6, [[J.fcall(foe_6, [{"hp": 999.0}])]])
			var m_21 = J.fcall(mkMinion_6, [{"nick": "Grim"}])
			if m_21 is Dictionary: m_21["hp"] = 0.0
			else: J.sk(m_21, "hp", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(renderAll_6, [])
			J.fcall(eq_6, [L_UiView.trText("Down: 25% to shatter after the room"), "Yerde: oda bitince %25 parçalanma şansı"])
			J.fcall(eq_6, [L_UiView.trText("Down: cannot shatter"), "Yerde: parçalanamaz"])
			var _f148 = func(f = null):
				if f is Dictionary: f["hp"] = 0.0
				else: J.sk(f, "hp", 0.0)
				if f is Dictionary: f["dead"] = true
				else: J.sk(f, "dead", true)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f148)
			J.fcall(fix_5, [0.99])
			L_GameRuns.roomWon()
			J.fcall(renderAll_6, [])
			J.fcall(ok_6, [(not J.mc_test(_RE24, L_UiView.trText("Downed but bound back together at 40% HP: Grim, Rattle. The chance to shatter was 25%."))), "Turkish pattern"])
			J.fcall(ok_6, [(not J.mc_test(_RE25, L_UiView.trText("Downed but bound back together at 40% HP: Grim. None of them could shatter.")))])
			J.fcall(ok_6, [(not J.mc_test(_RE26, L_UiView.trText("Brine, the Tunnel Rat, shattered and is gone (25% chance).")))])
		J.fcall(test_6, ["Downed minions: the battle shows a downed minion's odds; the screen after the fight shows the line; Turkish covers both", _f147])
	J.fcall(_f139, [])
	var _f149 = func():
		var _d150 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d150.get("test") if _d150 is Dictionary else J.g(_d150, "test"))
		var ok_7 = (_d150.get("ok") if _d150 is Dictionary else J.g(_d150, "ok"))
		var eq_7 = (_d150.get("eq") if _d150 is Dictionary else J.g(_d150, "eq"))
		var fix_6 = (_d150.get("fix") if _d150 is Dictionary else J.g(_d150, "fix"))
		var setLvl_5 = (_d150.get("setLvl") if _d150 is Dictionary else J.g(_d150, "setLvl"))
		var foe_7 = (_d150.get("foe") if _d150 is Dictionary else J.g(_d150, "foe"))
		var arena_7 = (_d150.get("arena") if _d150 is Dictionary else J.g(_d150, "arena"))
		var mkMinion_7 = (_d150.get("mkMinion") if _d150 is Dictionary else J.g(_d150, "mkMinion"))
		var corpse_5 = (_d150.get("corpse") if _d150 is Dictionary else J.g(_d150, "corpse"))
		var raiseScene_5 = (_d150.get("raiseScene") if _d150 is Dictionary else J.g(_d150, "raiseScene"))
		var give_4 = (_d150.get("give") if _d150 is Dictionary else J.g(_d150, "give"))
		var renderAll_7 = (_d150.get("renderAll") if _d150 is Dictionary else J.g(_d150, "renderAll"))
		var cdx_6 = (_d150.get("cdx") if _d150 is Dictionary else J.g(_d150, "cdx"))
		var invariants_4 = (_d150.get("invariants") if _d150 is Dictionary else J.g(_d150, "invariants"))
		var _f151 = func(o_3 = null):
			var m_22 = J.fcall(mkMinion_7, [o_3])
			var _f152 = func(x_7 = null):
				return (not J.eq(x_7, m_22))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f152)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f152))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_22)
			return m_22
		var bench = _f151
		var _f153 = func(o_4 = null):
			return J.fcall(mkMinion_7, [J.call_static("Object", "assign", [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0}, o_4])])
		var cmdr = _f153
		var _f154 = func():
			while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
				J.fcall(mkMinion_7, [{"lvl": 2.0}])
				pass
		var fill = _f154
		var _f155 = func():
			var _f156 = func():
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
				else: J.sk(L_Scenes.VIEW, "army", "cards")
				J.fcall(eq_7, [J.mc_join([L_GamePlayer.RESERVE_BASE, L_GamePlayer.RESERVE_CRYPT]), "6,2"])
				J.fcall(eq_7, [L_GamePhasesTown.reserveMax(), 6.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 1.0})
				J.fcall(eq_7, [L_GamePhasesTown.reserveMax(), 8.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": L_GamePhasesTown.BUILD_MAX}
				else: J.sk(L_GameData.S, "build", {"crypt": L_GamePhasesTown.BUILD_MAX})
				J.fcall(eq_7, [L_GamePhasesTown.reserveMax(), (6.0 + (2.0 * J.n(L_GamePhasesTown.BUILD_MAX)))])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				var _t157 = (not J.t(L_GamePhasesTown.townOpen()))
				J.fcall(ok_7, [((not J.t(L_GamePhasesTown.reserveOpen())) if (_t157 is Array or _t157 is Dictionary or (_t157 and _t157 == _t157)) else _t157), "level 1, nothing cleared"])
				var a_19 = J.fcall(mkMinion_7, [{}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.toReserve((a_19.get("uid") if a_19 is Dictionary else J.g(a_19, "uid"))))), "locked"])
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
				else: J.sk(L_UiIcons.ui, "tab", "army")
				var h_7 = J.fcall(renderAll_7, ["locked"])
				var _t158 = (not J.mc_test(_RE27, h_7))
				J.fcall(ok_7, [((not J.mc_test(_RE28, h_7)) if (_t158 is Array or _t158 is Dictionary or (_t158 and _t158 == _t158)) else _t158), "no Reserve on screen yet"])
				J.fcall(setLvl_5, [4.0])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.reserveOpen())), "level alone opens nothing"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
				J.fcall(ok_7, [L_GamePhasesTown.reserveOpen()])
				h_7 = J.fcall(renderAll_7, ["open"])
				J.fcall(ok_7, [LT_GameTests.says(h_7, ["Reserve"]), "Reserve 0/6 under the army"])
				J.fcall(ok_7, [J.mc_includes(h_7, (("data-a=\"tores\" data-k=\"" + J.s((a_19.get("uid") if a_19 is Dictionary else J.g(a_19, "uid")))) + "\"")), "To reserve on the army minion"])
			var _f159 = func():
				J.fcall(setLvl_5, [4.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var a_20 = J.fcall(mkMinion_7, [{"lvl": 3.0}])
				var b_13 = J.fcall(mkMinion_7, [{"lvl": 4.0}])
				var g_6 = J.g(L_GameData.S, "gold")
				J.fcall(ok_7, [L_GamePhasesTown.toReserve((a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid")))])
				J.fcall(eq_7, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.fcall(eq_7, [J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), a_20])
				a_20["mw"] = 40.0
				a_20["lock"] = 9.0
				L_GameRuns.returnTown()
				J.fcall(ok_7, [not a_20.has("mw") and not a_20.has("lock"), "what a room did to it is over in the Reserve too"])
				J.fcall(eq_7, [J.g(L_GameData.S, "gold"), g_6, "free"])
				J.fcall(ok_7, [L_GamePhasesTown.toArmy((a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid")))])
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0])
				J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_20)])
				J.fcall(ok_7, [L_GamePhasesTown.toReserve((b_13.get("uid") if b_13 is Dictionary else J.g(b_13, "uid")))])
				J.fcall(ok_7, [L_GamePhasesTown.swapReserve((a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid")), (b_13.get("uid") if b_13 is Dictionary else J.g(b_13, "uid"))), "one press"])
				var _t160 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_13)
				J.fcall(ok_7, [(J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), a_20) if (_t160 is Array or _t160 is Dictionary or (_t160 and _t160 == _t160)) else _t160)])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.swapReserve((a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid")), (b_13.get("uid") if b_13 is Dictionary else J.g(b_13, "uid"))))), "a is no longer in the army"])
				J.fcall(fill, [])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.toArmy((a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid"))))), "army full: the reserve one stays"])
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 1.0])
				while J.lt(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GamePhasesTown.reserveMax()):
					J.fcall(bench, [{}])
					pass
				var x_8 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.toReserve((x_8.get("uid") if x_8 is Dictionary else J.g(x_8, "uid"))))), "Reserve full"])
				J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), x_8)])
				J.fcall(ok_7, [L_GamePhasesTown.swapReserve((x_8.get("uid") if x_8 is Dictionary else J.g(x_8, "uid")), (a_20.get("uid") if a_20 is Dictionary else J.g(a_20, "uid"))), "a swap needs no free place on either side"])
				J.fcall(invariants_4, ["reserve full"])
				J.fcall(arena_7, [[J.fcall(foe_7, [])], 0.0])
				var _t161 = (not J.t(L_GamePhasesTown.toReserve(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "uid"))))
				var _t162 = ((not J.t(L_GamePhasesTown.toArmy(J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "uid")))) if (_t161 is Array or _t161 is Dictionary or (_t161 and _t161 == _t161)) else _t161)
				J.fcall(ok_7, [((not J.t(L_GamePhasesTown.swapReserve(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "uid"), J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "uid")))) if (_t162 is Array or _t162 is Dictionary or (_t162 and _t162 == _t162)) else _t162), "never during a run"])
			return J.fcall(J.get_global("steps"), [["6 places, +2 per Crypt level, and nothing before the Town tab opens", _f156], ["moves and swaps are free and instant in town, refused in a run, and both limits hold", _f159]])
		J.fcall(test_7, ["Reserve: 6 places, +2 per Crypt level, and nothing before the Town tab opens; moves and swaps are free and instant in town, refused in a run, and both limits hold", _f155])
		var _f163 = func():
			J.fcall(setLvl_5, [6.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var a_21 = J.fcall(mkMinion_7, [{"lvl": 3.0}])
			var r_3 = J.fcall(bench, [{"lvl": 3.0, "name": "Warren Bandit", "kind": "Warren Bandit", "armed": true, "eq": {"weapon": null, "armor": null, "relic": null}}])
			var it_3 = J.fcall(give_4, ["1-wa"])
			L_GameRuns.giveGear((r_3.get("uid") if r_3 is Dictionary else J.g(r_3, "uid")), (it_3.get("u") if it_3 is Dictionary else J.g(it_3, "u")))
			J.fcall(eq_7, [J.g((r_3.get("eq") if r_3 is Dictionary else J.g(r_3, "eq")), "weapon"), it_3, "gear goes onto a benched minion"])
			J.fcall(ok_7, [(not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_3))])
			J.fcall(ok_7, [L_GameData.ownsItem("1-wa"), "counts as in use"])
			var atk = (r_3.get("atk") if r_3 is Dictionary else J.g(r_3, "atk"))
			J.fcall(arena_7, [[J.fcall(foe_7, [{"hp": 0.0, "dead": true}])], 0.0])
			J.fcall(ok_7, [(not J.mc_includes(L_GameRuns.allies(), r_3)), "not on the field"])
			J.fcall(ok_7, [J.mc_includes(L_GameRuns.allies(), a_21)])
			if a_21 is Dictionary: a_21["hp"] = 0.0
			else: J.sk(a_21, "hp", 0.0)
			var xp = (r_3.get("xp") if r_3 is Dictionary else J.g(r_3, "xp"))
			var lvl = (r_3.get("lvl") if r_3 is Dictionary else J.g(r_3, "lvl"))
			J.fcall(fix_6, [0.0])
			L_GameRuns.roomWon()
			J.fcall(eq_7, [(r_3.get("xp") if r_3 is Dictionary else J.g(r_3, "xp")), xp])
			J.fcall(eq_7, [(r_3.get("lvl") if r_3 is Dictionary else J.g(r_3, "lvl")), lvl])
			J.fcall(eq_7, [(r_3.get("hp") if r_3 is Dictionary else J.g(r_3, "hp")), (r_3.get("maxHp") if r_3 is Dictionary else J.g(r_3, "maxHp")), "no damage, no shatter"])
			J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_3), "never shattered"])
			J.fcall(eq_7, [(r_3.get("atk") if r_3 is Dictionary else J.g(r_3, "atk")), atk])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRuns.takeGear((r_3.get("uid") if r_3 is Dictionary else J.g(r_3, "uid")), "weapon")
			J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_3), "gear comes off again"])
		J.fcall(test_7, ["Reserve: benched minions take no part in a fight, take no damage, earn no XP and keep their gear", _f163])
		var _f164 = func():
			J.fcall(setLvl_5, [4.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			J.fcall(fill, [])
			var c_17 = J.fcall(raiseScene_5, [[J.fcall(corpse_5, [{}]), J.fcall(corpse_5, [{}])], 4.0])
			if c_17 is Dictionary: c_17["lastXp"] = 0.0
			else: J.sk(c_17, "lastXp", 0.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
			var cost = L_GameRuns.raiseCost(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 0.0))
			var h_8 = J.fcall(renderAll_7, ["raise full"])
			J.fcall(ok_7, [J.mc_test(_RE30, h_8), "the option"])
			J.fcall(ok_7, [J.mc_includes(h_8, (((("Raise to the Reserve &middot; " + J.s(L_GameRuns.raiseChance(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 0.0)))) + "% &middot; ") + J.s(cost)) + " mana")), "odds and cost"])
			J.fcall(ok_7, [J.mc_test(_RE31, h_8)])
			L_GameRuns.tryRaise(J.g(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 0.0), "id"))
			J.fcall(eq_7, [J.g(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 0.0), "tried"), false, "a plain raise is still refused"])
			J.fcall(fix_6, [0.0])
			var n_4 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var m0 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			L_GameRuns.tryRaise(J.g(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 0.0), "id"), false, true)
			J.fcall(eq_7, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), n_4])
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 1.0])
			J.fcall(eq_7, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), (J.n(m0) - J.n(cost))])
			J.fcall(eq_7, [J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "hp"), J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "maxHp")])
			J.fcall(ok_7, [J.mc_test(_RE32, J.fcall(renderAll_7, ["raised"]))])
			while J.lt(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GamePhasesTown.reserveMax()):
				J.fcall(bench, [{}])
				pass
			h_8 = J.fcall(renderAll_7, ["both full"])
			J.fcall(ok_7, [(not J.mc_test(_RE30, h_8)), "both full: as before"])
			J.fcall(ok_7, [J.mc_test(_RE33, h_8)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			J.mc_pop((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var before = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
			J.fcall(fix_6, [0.0])
			L_GameRuns.tryRaise(J.g(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 1.0), "id"), false, true)
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), before, "room in the army: it goes to the army"])
			J.fcall(ok_7, [J.eq(J.g(J.gi((c_17.get("corpses") if c_17 is Dictionary else J.g(c_17, "corpses")), 1.0), "result"), "raised")])
		J.fcall(test_7, ["Reserve: a full army may raise straight to the Reserve, with the real odds and mana cost", _f164])
		var _f165 = func():
			var _f166 = func():
				J.fcall(setLvl_5, [4.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var r_4 = J.fcall(bench, [{"lvl": 1.0}])
				J.fcall(fill, [])
				var _c_18 = J.fcall(raiseScene_5, [[J.fcall(corpse_5, [{}]), J.fcall(corpse_5, [{}])], 4.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				L_GameRuns.raiseBest()
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 1.0, "Raise the best stops at a full army"])
				var _t167 = (not J.eq(L_GameRuns.weakest(), r_4))
				J.fcall(ok_7, [(J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), L_GameRuns.weakest()) if (_t167 is Array or _t167 is Dictionary or (_t167 and _t167 == _t167)) else _t167), "the weakest is from the army"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var before_1 = J.mc_slice((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
				L_GamePhasesTown.sortArmy("level")
				J.fcall(eq_7, [J.mc_join((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), J.mc_join(before_1)])
				L_GameRuns.release(J.g(L_GameRuns.weakest(), "uid"))
				J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_4)])
				J.fcall(bench, [{"lvl": 5.0}])
				J.fcall(ok_7, [L_GamePhasesTown.sortReserve("level")])
				J.fcall(eq_7, [J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "lvl"), 5.0, "the Reserve has its own Order"])
				L_GameRuns.release((r_4.get("uid") if r_4 is Dictionary else J.g(r_4, "uid")))
				J.fcall(ok_7, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_4)), "release works on a benched minion when you pick it"])
			var _f168 = func():
				J.fcall(setLvl_5, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var a_22 = J.fcall(mkMinion_7, [{"lvl": 5.0, "role": "striker"}])
				var r_5 = J.fcall(bench, [{"lvl": 6.0, "role": "striker"}])
				J.fcall(ok_7, [L_GamePhasesTown.renameMinion((r_5.get("uid") if r_5 is Dictionary else J.g(r_5, "uid")), "Benchwarmer")])
				J.fcall(eq_7, [(r_5.get("nick") if r_5 is Dictionary else J.g(r_5, "nick")), "Benchwarmer"])
				var l_5 = (r_5.get("lvl") if r_5 is Dictionary else J.g(r_5, "lvl"))
				J.fcall(ok_7, [L_GameSkillsMarket.empower((r_5.get("uid") if r_5 is Dictionary else J.g(r_5, "uid")))])
				J.fcall(eq_7, [(r_5.get("lvl") if r_5 is Dictionary else J.g(r_5, "lvl")), J.add(l_5, 1.0)])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "fuse"
				else: J.sk(L_UiIcons.ui, "tab", "fuse")
				J.fcall(ok_7, [J.mc_includes(J.fcall(renderAll_7, ["pit"]), (("data-a=\"fusepick\" data-k=\"" + J.s((r_5.get("uid") if r_5 is Dictionary else J.g(r_5, "uid")))) + "\"")), "the Flesh Pit lists the Reserve"])
				var k_12 = L_GamePhasesTown.fuse((a_22.get("uid") if a_22 is Dictionary else J.g(a_22, "uid")), (r_5.get("uid") if r_5 is Dictionary else J.g(r_5, "uid")))
				J.fcall(eq_7, [k_12, r_5, "the higher level one is kept"])
				var _t169 = J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_5)
				J.fcall(ok_7, [((not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_22)) if (_t169 is Array or _t169 is Dictionary or (_t169 and _t169 == _t169)) else _t169), "the keeper stays where it was"])
				J.fcall(invariants_4, ["fused on the bench"])
			return J.fcall(J.get_global("steps"), [["Raise the best, release your weakest, shatter and the army Order never touch it", _f166], ["fusion, the Bone Altar and renaming work on benched minions", _f168]])
		J.fcall(test_7, ["Reserve: Raise the best, release your weakest, shatter and the army Order never touch it; fusion, the Bone Altar and renaming work on benched minions", _f165])
		var _f170 = func():
			J.fcall(setLvl_5, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var c_19 = J.fcall(cmdr, [])
			var a_23 = J.fcall(mkMinion_7, [{"lvl": 12.0}])
			var b_14 = J.fcall(mkMinion_7, [{"lvl": 12.0}])
			var r_6 = J.fcall(bench, [{"lvl": 12.0}])
			J.fcall(ok_7, [L_GameSkillsMarket.sendRaid((c_19.get("uid") if c_19 is Dictionary else J.g(c_19, "uid")), 1.0, J.mc_slice([(a_23.get("uid") if a_23 is Dictionary else J.g(a_23, "uid")), (b_14.get("uid") if b_14 is Dictionary else J.g(b_14, "uid")), (r_6.get("uid") if r_6 is Dictionary else J.g(r_6, "uid"))], 0.0, (J.n(L_GameSkillsMarket.squadMax(c_19)) - 1.0)))])
			L_GameSkillsMarket.marchRaids()
			var away = L_GameSkillsMarket.raidN()
			J.fcall(eq_7, [L_GameSkillsMarket.armyUsed(), 3.0, "army places kept"])
			while J.t(L_GamePhasesTown.armyRoom()):
				J.fcall(mkMinion_7, [{"lvl": 2.0}])
				pass
			J.fcall(eq_7, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), (J.n(L_GamePlayer.slots()) - 3.0), "the home army cannot take them"])
			if J.gt(away, 3.0):
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0])
				while J.t(L_GamePhasesTown.reserveRoom()):
					J.fcall(bench, [{}])
					pass
				J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), (J.n(L_GamePhasesTown.reserveMax()) - 1.0), "the Reserve place is kept too"])
				pass
			J.fcall(fix_6, [0.0])
			L_GamePlayer.endDay()
			var _t171 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_19)
			var _t172 = (J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_23) if (_t171 is Array or _t171 is Dictionary or (_t171 and _t171 == _t171)) else _t171)
			J.fcall(ok_7, [(J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_14) if (_t172 is Array or _t172 is Dictionary or (_t172 and _t172 == _t172)) else _t172), "back in the army"])
			if J.gt(away, 3.0):
				J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_6), "back on the bench"])
				pass
			J.fcall(eq_7, [J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), 0.0, "nobody waits at the gate"])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0, L_GamePlayer.slots())
			else: J.sk(L_GameData.S, "army", J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0, L_GamePlayer.slots()))
			var sq = [J.fcall(mkMinion_7, [{"lvl": 3.0}]), J.fcall(mkMinion_7, [{"lvl": 3.0}]), J.fcall(mkMinion_7, [{"lvl": 3.0}])]
			var _f173 = func(m_23 = null):
				return (not J.mc_includes(sq, m_23))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f173)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f173))
			J.fcall(fill, [])
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": sq}]
			else: J.sk(L_GameData.S, "raids", [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": sq}])
			J.fcall(fix_6, [0.0])
			L_GamePlayer.endDay()
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 3.0, "army full: home to the Reserve"])
			var _f174 = func(n_5 = null):
				return J.mc_test(_RE34, (n_5.get("m") if n_5 is Dictionary else J.g(n_5, "m")))
			J.fcall(ok_7, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f174)])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": sq}]
			else: J.sk(L_GameData.S, "raids", [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": sq}])
			while J.lt(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GamePhasesTown.reserveMax()):
				J.fcall(bench, [{}])
				pass
			J.fcall(fix_6, [0.0])
			L_GamePlayer.endDay()
			J.fcall(eq_7, [J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), 3.0, "both full: they wait at the gate"])
			var _f175 = func(n_6 = null):
				return J.mc_test(_RE35, (n_6.get("m") if n_6 is Dictionary else J.g(n_6, "m")))
			J.fcall(ok_7, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f175)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			var h_9 = J.fcall(renderAll_7, ["gate"])
			J.fcall(ok_7, [LT_GameTests.says(h_9, ["Reserve"]), "release or move choices"])
			J.fcall(ok_7, [(not J.t(L_GamePhasesTown.fromGate(J.g((sq[0] if sq is Array and sq.size() > 0 else J.gi(sq, 0.0)), "uid"), "army"))), "no room yet"])
			L_GameRuns.release(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "uid"))
			J.fcall(ok_7, [L_GamePhasesTown.fromGate(J.g((sq[0] if sq is Array and sq.size() > 0 else J.gi(sq, 0.0)), "uid"), "army")])
			J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (sq[0] if sq is Array and sq.size() > 0 else J.gi(sq, 0.0)))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			J.mcall(L_UiInput.ACTIONS, "release", [J.s(J.g((sq[1] if sq is Array and sq.size() > 1 else J.gi(sq, 1.0)), "uid"))])
			J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), (sq[1] if sq is Array and sq.size() > 1 else J.gi(sq, 1.0))), "two presses"])
			J.mcall(L_UiInput.ACTIONS, "release", [J.s(J.g((sq[1] if sq is Array and sq.size() > 1 else J.gi(sq, 1.0)), "uid"))])
			J.fcall(ok_7, [(not J.mc_includes((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), (sq[1] if sq is Array and sq.size() > 1 else J.gi(sq, 1.0)))), "let go"])
			J.mc_pop((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
			J.fcall(fix_6, [0.5])
			L_GamePlayer.endDay()
			J.fcall(eq_7, [J.length_((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))), 0.0, "dawn places whoever still waits"])
			J.fcall(ok_7, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (sq[2] if sq is Array and sq.size() > 2 else J.gi(sq, 2.0)))])
			J.fcall(invariants_4, ["gate"])
		J.fcall(test_7, ["Reserve: raiders keep their places overnight; with no place left (an old save) they come home to the Reserve or the gate", _f170])
		var _f178 = func():
			J.fcall(setLvl_5, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var c_20 = J.fcall(bench, [{"elite": true, "traits": ["commander"], "lvl": 12.0, "rankI": 2.0}])
			var f_1 = J.fcall(bench, [{"lvl": 12.0}])
			var _a_24 = J.fcall(mkMinion_7, [{"lvl": 12.0}])
			J.fcall(ok_7, [J.mc_includes(L_GameSkillsMarket.raidPool(), c_20)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "war"
			else: J.sk(L_UiIcons.ui, "gsub", "war")
			var h_10 = J.fcall(renderAll_7, ["war"])
			J.fcall(ok_7, [J.mc_test(_RE39, h_10), "the card says so"])
			J.fcall(ok_7, [J.mc_test(_RE40, h_10), "Reserve minions are marked"])
			J.fcall(ok_7, [L_GameSkillsMarket.sendRaid((c_20.get("uid") if c_20 is Dictionary else J.g(c_20, "uid")), 1.0, [(f_1.get("uid") if f_1 is Dictionary else J.g(f_1, "uid"))])])
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 2.0, "an order leaves the bench as it is"])
			L_GameSkillsMarket.marchRaids()
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0])
			J.fcall(eq_7, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
			J.fcall(fix_6, [0.0])
			L_GamePlayer.endDay()
			J.fcall(eq_7, [(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))), 3.0, "home at dawn"])
		J.fcall(test_7, ["Reserve: a squad can be formed from the Reserve, and the War table says it will not leave you short", _f178])
		var _f179 = func():
			J.fcall(setLvl_5, [6.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var r_7 = J.fcall(bench, [{"lvl": 4.0, "traits": ["thick"]}])
			if L_GameData.S is Dictionary: L_GameData.S["waiting"] = [J.fcall(mkMinion_7, [{"lvl": 2.0}])]
			else: J.sk(L_GameData.S, "waiting", [J.fcall(mkMinion_7, [{"lvl": 2.0}])])
			J.mc_pop((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var g_7 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_7, [J.length_((g_7.get("reserve") if g_7 is Dictionary else J.g(g_7, "reserve"))), 1.0])
			J.fcall(eq_7, [J.g(J.gi((g_7.get("reserve") if g_7 is Dictionary else J.g(g_7, "reserve")), 0.0), "nick"), (r_7.get("nick") if r_7 is Dictionary else J.g(r_7, "nick"))])
			J.fcall(eq_7, [J.mc_join(J.g(J.gi((g_7.get("reserve") if g_7 is Dictionary else J.g(g_7, "reserve")), 0.0), "traits")), "thick"])
			J.fcall(eq_7, [J.length_((g_7.get("waiting") if g_7 is Dictionary else J.g(g_7, "waiting"))), 1.0])
			J.fcall(ok_7, [J.le(J.g(J.gi((g_7.get("reserve") if g_7 is Dictionary else J.g(g_7, "reserve")), 0.0), "uid"), (g_7.get("uid") if g_7 is Dictionary else J.g(g_7, "uid")))])
			L_GamePlayer.applyLoaded(g_7)
			J.fcall(eq_7, [J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "hp"), J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "maxHp")])
			J.fcall(invariants_4, ["loaded"])
			var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del(old, "reserve")
			J.del(old, "waiting")
			var o_5 = L_GamePlayer.normalizeSave(old)
			J.fcall(eq_7, [J.call_static("JSON", "stringify", [(o_5.get("reserve") if o_5 is Dictionary else J.g(o_5, "reserve"))]), "[]"])
			J.fcall(eq_7, [J.call_static("JSON", "stringify", [(o_5.get("waiting") if o_5 is Dictionary else J.g(o_5, "waiting"))]), "[]"])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["reserve"] = ["x", null, {"nope": 1.0}, J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0)]
			else: J.sk(bad, "reserve", ["x", null, {"nope": 1.0}, J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0)])
			J.fcall(eq_7, [J.length_(J.g(L_GamePlayer.normalizeSave(bad), "reserve")), 1.0, "only valid minions"])
			var big = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if big is Dictionary: big["reserve"] = []
			else: J.sk(big, "reserve", [])
			var i_5 = 0.0
			var _first180 = true
			while true:
				if not _first180:
					i_5 = J.n(i_5) + 1.0
					pass
				_first180 = false
				if not (J.lt(i_5, 9.0)):
					break
				J.mc_push((big.get("reserve") if big is Dictionary else J.g(big, "reserve")), J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0)])]), {"uid": J.add(5000.0, i_5)}]))
				pass
			var n_7 = L_GamePlayer.normalizeSave(big)
			J.fcall(eq_7, [J.length_((n_7.get("reserve") if n_7 is Dictionary else J.g(n_7, "reserve"))), 9.0, "never trimmed"])
			L_GamePlayer.applyLoaded(n_7)
			J.fcall(ok_7, [(not J.t(L_GamePhasesTown.reserveRoom()))])
			var z = J.fcall(mkMinion_7, [{}])
			J.fcall(ok_7, [(not J.t(L_GamePhasesTown.toReserve((z.get("uid") if z is Dictionary else J.g(z, "uid"))))), "no one new while over the limit"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_7, [L_GamePlayer.startNGP()])
			J.fcall(eq_7, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), 0.0, "New Game+ starts over, like the army"])
		J.fcall(test_7, ["Reserve: saves keep it; old saves load with an empty one; an over-limit Reserve is kept but takes no one new", _f179])
		var _f181 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			J.fcall(setLvl_5, [4.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var a_25 = J.fcall(mkMinion_7, [{"lvl": 3.0}])
			var r_8 = J.fcall(bench, [{"lvl": 2.0}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			var h_11 = J.fcall(renderAll_7, ["cards"])
			J.fcall(ok_7, [LT_GameTests.says(h_11, ["Reserve"])])
			J.mcall(L_UiInput.ACTIONS, "swapo", [J.s((r_8.get("uid") if r_8 is Dictionary else J.g(r_8, "uid")))])
			h_11 = J.fcall(renderAll_7, ["swap"])
			J.mcall(L_UiInput.ACTIONS, "swap", [((J.s((a_25.get("uid") if a_25 is Dictionary else J.g(a_25, "uid"))) + "|") + J.s((r_8.get("uid") if r_8 is Dictionary else J.g(r_8, "uid"))))])
			var _t186 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), r_8)
			var _t187 = (J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), a_25) if (_t186 is Array or _t186 is Dictionary or (_t186 and _t186 == _t186)) else _t186)
			J.fcall(ok_7, [(((L_UiIcons.ui.get("swap") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "swap")) == null) if (_t187 is Array or _t187 is Dictionary or (_t187 and _t187 == _t187)) else _t187)])
			J.fcall(bench, [{"lvl": 5.0}])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "compact"
			else: J.sk(L_Scenes.VIEW, "army", "compact")
			J.mcall(L_UiInput.ACTIONS, "mkpick", ["army|tools"])   # the orders are folded behind Sort
			h_11 = J.fcall(renderAll_7, ["compact"])
			J.mcall(L_UiInput.ACTIONS, "mkpick", ["army|"])
			J.fcall(ok_7, [J.mc_test(_RE45, h_11), "its own Order links"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			var _t189 = J.mc_test(_RE46, J.fcall(cdx_6, ["raising"]))
			J.fcall(ok_7, [(J.mc_test(J.new_obj("RegExp", [(((J.s(L_GamePlayer.RESERVE_BASE) + " places, \\+") + J.s(L_GamePlayer.RESERVE_CRYPT)) + " per Crypt level")]), J.fcall(cdx_6, ["raising"])) if (_t189 is Array or _t189 is Dictionary or (_t189 and _t189 == _t189)) else _t189), "Codex Raising"])
			var _t190 = (not J.mc_test(_RE47, J.fcall(cdx_6, ["raids"])))
			J.fcall(ok_7, [(J.mc_test(_RE48, J.fcall(cdx_6, ["raids"])) if (_t190 is Array or _t190 is Dictionary or (_t190 and _t190 == _t190)) else _t190), "Codex Raids"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "help"
			else: J.sk(L_UiIcons.ui, "tab", "help")
			J.fcall(ok_7, [J.mc_test(_RE49, J.fcall(renderAll_7, ["help"])), "How to play"])
			var _f191 = func(t_7 = null):
				return J.eq((t_7.get("id") if t_7 is Dictionary else J.g(t_7, "id")), "reserve")
			J.fcall(ok_7, [J.mc_some(L_GameSkillsMarket.TIPS, _f191)])
			if L_GameData.S is Dictionary: L_GameData.S["tips"] = {}
			else: J.sk(L_GameData.S, "tips", {})
			var _f192 = func(t_8 = null):
				if (not J.eq((t_8.get("id") if t_8 is Dictionary else J.g(t_8, "id")), "reserve")):
					J.si((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), (t_8.get("id") if t_8 is Dictionary else J.g(t_8, "id")), 1.0)
					pass
			J.mc_forEach(L_GameSkillsMarket.TIPS, _f192)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var _t193 = L_GameSkillsMarket.currentTip()
			J.fcall(eq_7, [(J.g(L_GameSkillsMarket.currentTip(), "id") if (_t193 is Array or _t193 is Dictionary or (_t193 and _t193 == _t193)) else _t193), "reserve"])
			J.fcall(eq_7, [L_UiView.trText("Reserve 2/6"), "Yedek 2/6"])
			J.fcall(eq_7, [L_UiView.trText("To army"), "Orduya"])
			J.fcall(eq_7, [L_UiView.trText("To reserve"), "Yedeğe"])
			J.fcall(eq_7, [L_UiView.trText("Swap…"), "Değiştir…"])
			J.fcall(eq_7, [L_UiView.trText("Raise to the Reserve · 40% · 9 mana"), "Yedeğe dirilt · %40 · 9 mana"])
			J.fcall(eq_7, [L_UiView.trText("Raised to the Reserve as Grim (Vicious)"), "Yedeğe alındı: Grim (Gaddar)"])
			J.fcall(eq_7, [L_UiView.trText("The Reserve"), "Yedek"])
			var _f194 = func(t_9 = null):
				return J.eq((t_9.get("id") if t_9 is Dictionary else J.g(t_9, "id")), "reserve")
			var _f195 = func(t_10 = null):
				return J.eq((t_10.get("id") if t_10 is Dictionary else J.g(t_10, "id")), "reserve")
			J.fcall(ok_7, [(not J.eq(L_UiView.trText(J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f194), "m")), J.g(J.mc_find(L_GameSkillsMarket.TIPS, _f195), "m"))), "tip text"])
			J.fcall(eq_7, [L_UiView.trText("3 went to the Reserve: your army is full."), "3 tanesi Yedeğe gitti: ordun dolu."])
			J.fcall(eq_7, [L_UiView.trText("Waiting"), "Bekliyor"])
			for s_2 in J.iter(["The Reserve is full", "Your army is full", "Order the Reserve", "Swap with an army minion", "Now: +1 army slot, +2 Reserve places", "Your army is full: the minion goes to the Reserve", "A raid is an order for tonight: the squad fights the rest of today's runs with you and marches when the day ends. Odds are taken then, from whoever is left. Cancel any time before nightfall. Reserve minions can march too. Away overnight, each keeps its place in the army or the Reserve", "Back from a raid, with no room in your army or the Reserve. Make room, or let one go", "A bench for minions you keep but do not take along. They do not fight, take damage or earn XP, and keep their gear. Moving one in or out is free, in town"]):
				J.fcall(ok_7, [(not J.eq(L_UiView.trText(s_2), s_2)), ("Turkish: " + J.s(s_2))])
				pass
		J.fcall(test_7, ["Reserve: the screens, the Codex, How to play, the tip and Turkish", _f181])
		var _f196 = func():
			J.fcall(setLvl_5, [60.0])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 100.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var i_6 = 0.0
			var _first197 = true
			while true:
				if not _first197:
					i_6 = J.n(i_6) + 1.0
					pass
				_first197 = false
				if not (J.lt(i_6, 12.0)):
					break
				J.fcall(mkMinion_7, [{}])
				pass
			J.fcall(eq_7, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 12.0])
			J.fcall(eq_7, [L_GamePlayer.slots(), 6.0])
			var best = J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 4.0}])
			L_GameData.S.erase("few")
			L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])))
			var S_ = L_GameData.S
			J.fcall(eq_7, [str([S_.army.size(), S_.reserve.size() + J.to_array(S_.get("waiting")).size()]), str([6, 7]), "six stay, nobody is lost"])
			J.fcall(ok_7, [S_.army.any(func(m): return m.uid == best.uid), "the strongest among them, though it was the last"])
			J.mc_push(S_.army, (S_.reserve if not S_.reserve.is_empty() else S_.waiting).pop_back())
			L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(J.call_static("JSON", "stringify", [S_]))))
			J.fcall(eq_7, [L_GameData.S.army.size(), 7, "once only: after that a load changes nothing"])
			J.fcall(ok_7, [J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()), "counts as full, so raises go to the Reserve or wait"])
		J.fcall(test_7, ["Reserve: an army from before the six keeps its strongest in the ranks, once; the rest wait in the Reserve or at the gate", _f196])
	J.fcall(_f149, [])
	var _f198 = func():
		var _d199 = J.g(J.builtin("window"), "LOTD_T")
		var test_8 = (_d199.get("test") if _d199 is Dictionary else J.g(_d199, "test"))
		var ok_8 = (_d199.get("ok") if _d199 is Dictionary else J.g(_d199, "ok"))
		var eq_8 = (_d199.get("eq") if _d199 is Dictionary else J.g(_d199, "eq"))
		var _near_4 = (_d199.get("near") if _d199 is Dictionary else J.g(_d199, "near"))
		var _finite_4 = (_d199.get("finite") if _d199 is Dictionary else J.g(_d199, "finite"))
		var _fmt_4 = (_d199.get("fmt") if _d199 is Dictionary else J.g(_d199, "fmt"))
		var _BAD_TEXT_4 = (_d199.get("BAD_TEXT") if _d199 is Dictionary else J.g(_d199, "BAD_TEXT"))
		var _cleanHTML_4 = (_d199.get("cleanHTML") if _d199 is Dictionary else J.g(_d199, "cleanHTML"))
		var _mulberry32_4 = (_d199.get("mulberry32") if _d199 is Dictionary else J.g(_d199, "mulberry32"))
		var _seed__5 = (_d199.get("seed") if _d199 is Dictionary else J.g(_d199, "seed"))
		var _fix_7 = (_d199.get("fix") if _d199 is Dictionary else J.g(_d199, "fix"))
		var _seq_4 = (_d199.get("seq") if _d199 is Dictionary else J.g(_d199, "seq"))
		var _H_4 = (_d199.get("H") if _d199 is Dictionary else J.g(_d199, "H"))
		var _fresh_6 = (_d199.get("fresh") if _d199 is Dictionary else J.g(_d199, "fresh"))
		var setLvl_6 = (_d199.get("setLvl") if _d199 is Dictionary else J.g(_d199, "setLvl"))
		var foe_8 = (_d199.get("foe") if _d199 is Dictionary else J.g(_d199, "foe"))
		var arena_8 = (_d199.get("arena") if _d199 is Dictionary else J.g(_d199, "arena"))
		var mkMinion_8 = (_d199.get("mkMinion") if _d199 is Dictionary else J.g(_d199, "mkMinion"))
		var _corpse_6 = (_d199.get("corpse") if _d199 is Dictionary else J.g(_d199, "corpse"))
		var _raiseScene_6 = (_d199.get("raiseScene") if _d199 is Dictionary else J.g(_d199, "raiseScene"))
		var _wear_4 = (_d199.get("wear") if _d199 is Dictionary else J.g(_d199, "wear"))
		var give_5 = (_d199.get("give") if _d199 is Dictionary else J.g(_d199, "give"))
		var _canon_4 = (_d199.get("canon") if _d199 is Dictionary else J.g(_d199, "canon"))
		var _firstDiff_4 = (_d199.get("firstDiff") if _d199 is Dictionary else J.g(_d199, "firstDiff"))
		var renderAll_8 = (_d199.get("renderAll") if _d199 is Dictionary else J.g(_d199, "renderAll"))
		var _TABS_4 = (_d199.get("TABS") if _d199 is Dictionary else J.g(_d199, "TABS"))
		var _richState_4 = (_d199.get("richState") if _d199 is Dictionary else J.g(_d199, "richState"))
		var _invariants_5 = (_d199.get("invariants") if _d199 is Dictionary else J.g(_d199, "invariants"))
		var _NODE_4 = (_d199.get("NODE") if _d199 is Dictionary else J.g(_d199, "NODE"))
		var _bossFight_4 = (_d199.get("bossFight") if _d199 is Dictionary else J.g(_d199, "bossFight"))
		var _earn_4 = (_d199.get("earn") if _d199 is Dictionary else J.g(_d199, "earn"))
		var _eventScene_4 = (_d199.get("eventScene") if _d199 is Dictionary else J.g(_d199, "eventScene"))
		var _cursedRun_4 = (_d199.get("cursedRun") if _d199 is Dictionary else J.g(_d199, "cursedRun"))
		var _wonRoom_4 = (_d199.get("wonRoom") if _d199 is Dictionary else J.g(_d199, "wonRoom"))
		var _master_4 = (_d199.get("master") if _d199 is Dictionary else J.g(_d199, "master"))
		var _board_4 = (_d199.get("board") if _d199 is Dictionary else J.g(_d199, "board"))
		var _cdx_7 = (_d199.get("cdx") if _d199 is Dictionary else J.g(_d199, "cdx"))
		var _f200 = func():
			var _f201 = func():
				var a_26 = J.fcall(give_5, ["0-wa"])
				var b_15 = J.fcall(give_5, ["1-ta"])
				J.fcall(ok_8, [L_GamePhasesTown.lockItem((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u")))])
				J.fcall(ok_8, [(a_26.get("lk") if a_26 is Dictionary else J.g(a_26, "lk"))])
				J.fcall(eq_8, [L_GameGateRules.sellItem((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u"))), 0.0])
				J.fcall(eq_8, [L_GamePhasesTown.salvage((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u"))), 0.0])
				L_GameRuns.discard((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u")))
				J.fcall(ok_8, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), a_26), "still there"])
				var r_9 = L_GameGateRules.sellJunk()
				J.fcall(eq_8, [(r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")), 1.0, "only the unlocked junk"])
				var _t202 = J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), a_26)
				J.fcall(ok_8, [((not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), b_15)) if (_t202 is Array or _t202 is Dictionary or (_t202 and _t202 == _t202)) else _t202)])
				var n_8 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				var _f203 = func(x_9 = null):
					return J.eq((x_9.get("u") if x_9 is Dictionary else J.g(x_9, "u")), (a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u")))
				J.fcall(ok_8, [J.g(J.mc_find((n_8.get("inv") if n_8 is Dictionary else J.g(n_8, "inv")), _f203), "lk")])
				J.fcall(ok_8, [L_GamePhasesTown.lockItem((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u")))])
				J.fcall(eq_8, [(a_26.get("lk") if a_26 is Dictionary else J.g(a_26, "lk")), null, "unlocking removes the mark"])
				J.fcall(ok_8, [J.gt(L_GameGateRules.sellItem((a_26.get("u") if a_26 is Dictionary else J.g(a_26, "u"))), 0.0)])
				var c_21 = J.fcall(give_5, ["0-wa"])
				if c_21 is Dictionary: c_21["lk"] = "yes"
				else: J.sk(c_21, "lk", "yes")
				var _f204 = func(x_10 = null):
					return J.eq((x_10.get("u") if x_10 is Dictionary else J.g(x_10, "u")), (c_21.get("u") if c_21 is Dictionary else J.g(c_21, "u")))
				J.fcall(eq_8, [J.g(J.mc_find(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "inv"), _f204), "lk"), null, "only a real lock loads"])
			var _f205 = func():
				var a_27 = J.fcall(give_5, ["2-wa"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
				else: J.sk(L_UiIcons.ui, "tab", "gear")
				var h_12 = J.fcall(renderAll_8, ["gear"])
				J.fcall(ok_8, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"lock\" data-k=\"" + J.s((a_27.get("u") if a_27 is Dictionary else J.g(a_27, "u")))) + "\"")]), h_12)])
				J.mcall(L_UiInput.ACTIONS, "lock", [J.s((a_27.get("u") if a_27 is Dictionary else J.g(a_27, "u")))])
				h_12 = J.fcall(renderAll_8, ["locked"])
				J.fcall(ok_8, [LT_GameTests.says(h_12, ["Locked"])])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "sell"
				else: J.sk(L_UiIcons.ui, "mk", "sell")
				J.fcall(ok_8, [LT_GameTests.says(J.fcall(renderAll_8, ["market"]), ["Locked"])])
			return J.fcall(J.get_global("steps"), [["a locked piece is never sold, salvaged, discarded or swept up as junk, and the lock survives a save", _f201], ["the Gear tab offers Lock, hides Salvage and Discard on locked pieces, and the market marks them", _f205]])
		J.fcall(test_8, ["Locks: a locked piece is never sold, salvaged, discarded or swept up as junk, and the lock survives a save (and 1 more)", _f200])
		var _f208 = func():
			var _f209 = func():
				var m_24 = J.fcall(mkMinion_8, [{}])
				J.fcall(ok_8, [L_GamePhasesTown.renameMinion((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")), "  Old   Bones ")])
				J.fcall(eq_8, [(m_24.get("nick") if m_24 is Dictionary else J.g(m_24, "nick")), "Old Bones"])
				J.fcall(ok_8, [L_GamePhasesTown.renameMinion((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")), "<img src=x onerror=alert(1)>Rex")])
				J.fcall(ok_8, [(not J.mc_test(_RE52, (m_24.get("nick") if m_24 is Dictionary else J.g(m_24, "nick")))), (m_24.get("nick") if m_24 is Dictionary else J.g(m_24, "nick"))])
				J.fcall(ok_8, [(not J.t(L_GamePhasesTown.renameMinion((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")), "<<>>"))), "nothing left"])
				J.fcall(ok_8, [L_GamePhasesTown.renameMinion((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")), J.mc_repeat("A", 40.0))])
				J.fcall(eq_8, [J.length_((m_24.get("nick") if m_24 is Dictionary else J.g(m_24, "nick"))), L_GamePhasesTown.NICK_MAX])
				J.fcall(arena_8, [[J.fcall(foe_8, [])]])
				J.fcall(ok_8, [(not J.t(L_GamePhasesTown.renameMinion((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")), "Nope"))), "not in battle"])
				L_GameRuns.flee()
				var g_8 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.sk(J.gi((g_8.get("army") if g_8 is Dictionary else J.g(g_8, "army")), 0.0), "nick", "<b>x</b>")
				J.fcall(eq_8, [J.g(J.gi(J.g(L_GamePlayer.normalizeSave(g_8), "army"), 0.0), "nick"), "bxb"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
				else: J.sk(L_UiIcons.ui, "tab", "army")
				J.mcall(L_UiInput.ACTIONS, "renameo", [J.s((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = "Grim O'Hare-Ash"
				else: J.sk(L_UiIcons.ui, "rn", "Grim O'Hare-Ash")
				J.mcall(L_UiInput.ACTIONS, "rename", [J.s((m_24.get("uid") if m_24 is Dictionary else J.g(m_24, "uid")))])
				J.fcall(eq_8, [(m_24.get("nick") if m_24 is Dictionary else J.g(m_24, "nick")), "Grim O'Hare-Ash"])
				J.fcall(eq_8, [(L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")), null])
			var _f210 = func():
				J.fcall(setLvl_6, [30.0])
				var _a_28 = J.fcall(mkMinion_8, [{"role": "mender", "lvl": 5.0}])
				var _b_16 = J.fcall(mkMinion_8, [{"role": "vanguard", "lvl": 20.0}])
				var c_22 = J.fcall(mkMinion_8, [{"role": "striker", "lvl": 12.0, "traits": ["venom"]}])
				J.fcall(ok_8, [L_GamePhasesTown.sortArmy("level")])
				var _f211 = func(m_25 = null):
					return (m_25.get("lvl") if m_25 is Dictionary else J.g(m_25, "lvl"))
				J.fcall(eq_8, [J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f211)), "20,12,5"])
				J.fcall(ok_8, [L_GamePhasesTown.sortArmy("role")])
				var _f212 = func(m_26 = null):
					return (m_26.get("role") if m_26 is Dictionary else J.g(m_26, "role"))
				J.fcall(eq_8, [J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f212)), "vanguard,striker,mender"])
				J.fcall(ok_8, [L_GamePhasesTown.sortArmy("power")])
				J.fcall(ok_8, [J.ge(L_GamePhasesTown.mPower(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)), L_GamePhasesTown.mPower(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 1.0)))])
				J.fcall(ok_8, [(not J.t(L_GamePhasesTown.sortArmy("x")))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
				else: J.sk(L_UiIcons.ui, "tab", "army")
				J.mcall(L_UiInput.ACTIONS, "mkpick", ["army|tools"])   # the orders are folded behind Sort
				var h_13 = J.fcall(renderAll_8, ["army"])
				J.mcall(L_UiInput.ACTIONS, "mkpick", ["army|"])
				J.fcall(ok_8, [J.mc_test(_RE54, h_13)])
				J.mcall(L_UiInput.ACTIONS, "mdet", [J.s((c_22.get("uid") if c_22 is Dictionary else J.g(c_22, "uid")))])
				h_13 = J.fcall(renderAll_8, ["details"])
				J.fcall(ok_8, [LT_GameTests.says(h_13, ["Details"])])
			return J.fcall(J.get_global("steps"), [["rename a minion (only letters, digits, spaces, apostrophes and dashes), and saves clean names too", _f209], ["re-order by strength, role or level, and open a minion's details", _f210]])
		J.fcall(test_8, ["Army: rename a minion (only letters, digits, spaces, apostrophes and dashes), and saves clean names too; re-order by strength, role or level, and open a minion's details", _f208])
		var _f215 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			J.fcall(setLvl_6, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var a_29 = J.fcall(mkMinion_8, [{"role": "mender", "lvl": 5.0}])
			var b_17 = J.fcall(mkMinion_8, [{"role": "vanguard", "lvl": 20.0, "armed": true, "eq": {"weapon": null, "armor": null, "relic": null}}])
			var c_23 = J.fcall(mkMinion_8, [{"role": "striker", "lvl": 12.0}])
			var h_14 = J.fcall(renderAll_8, ["gates"])
			J.fcall(ok_8, [(not J.mc_test(_RE57, h_14)), "no army under the gate list"])
			J.fcall(ok_8, [LT_GameTests.says(h_14, ["Crypt"]), "the Crypt page, key 2"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			J.fcall(ok_8, [(not J.mc_test(_RE57, J.fcall(renderAll_8, ["gear"]))), "none on Gear"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			J.fcall(ok_8, [(not J.mc_test(_RE57, J.fcall(renderAll_8, ["town"]))), "none on Town"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			h_14 = J.fcall(renderAll_8, ["army"])
			var _f217 = func(s_3 = null, m_27 = null):
				return J.add(s_3, L_GamePhasesTown.mPower(m_27))
			J.fcall(ok_8, [J.eq(L_Screens.data()["aboard"].stats[0].v, J.m_round(J.mc_reduce(L_GameData.S.get("army"), _f217, 0.0))), "power, from mPower"])
			J.fcall(ok_8, [J.eq(L_Screens.data()["aboard"].stats[1].v, J.add(b_17.atk, c_23.atk)), "damage per turn leaves the Mender out"])
			var _f218 = func(x_11 = null):
				var lit := {}
				for lane in L_Screens.data()["aboard"].lanes:
					for m in lane.tiles: lit[J.s(m.uid)] = not m.dim
				return str(lit.get(J.s(b_17.uid))) + str(lit.get(J.s(a_29.uid))) + str(lit.get(J.s(c_23.uid)))
			var shown = _f218
			J.mcall(L_UiInput.ACTIONS, "afr", ["vanguard"])
			J.fcall(eq_8, [J.fcall(shown, [J.fcall(renderAll_8, ["role"])]), "truefalsefalse", "role filter"])
			J.mcall(L_UiInput.ACTIONS, "afr", ["vanguard"])
			J.fcall(eq_8, [J.fcall(shown, [J.fcall(renderAll_8, ["all"])]), "truetruetrue", "pressed again: all"])
			J.mcall(L_UiInput.ACTIONS, "agb", [])
			J.fcall(eq_8, [J.fcall(shown, [J.fcall(renderAll_8, ["bearers"])]), "truefalsefalse", "gear-bearers only"])
			J.mcall(L_UiInput.ACTIONS, "agb", [])
			J.mcall(L_UiInput.ACTIONS, "asv", ["level"])
			h_14 = J.fcall(renderAll_8, ["by level"])
			var _t219 = (J.mc_indexOf(h_14, (("data-a=\"apick\" data-k=\"" + J.s((b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid")))) + "\"")) < J.mc_indexOf(h_14, (("data-a=\"apick\" data-k=\"" + J.s((c_23.get("uid") if c_23 is Dictionary else J.g(c_23, "uid")))) + "\"")))
			J.fcall(ok_8, [_t219, "shown by level"])
			var _f220 = func(m_28 = null):
				return (m_28.get("uid") if m_28 is Dictionary else J.g(m_28, "uid"))
			J.fcall(eq_8, [J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f220)), J.mc_join([(a_29.get("uid") if a_29 is Dictionary else J.g(a_29, "uid")), (b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid")), (c_23.get("uid") if c_23 is Dictionary else J.g(c_23, "uid"))]), "the view order leaves the army order alone"])
			J.mcall(L_UiInput.ACTIONS, "asv", ["nonsense"])
			J.fcall(eq_8, [(L_UiIcons.ui.get("asv") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "asv")), ""])
			var it_4 = J.fcall(give_5, ["0-wa"])
			var atk_1 = (b_17.get("atk") if b_17 is Dictionary else J.g(b_17, "atk"))
			J.mcall(L_UiInput.ACTIONS, "aqt", [J.s((b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid")))])
			h_14 = J.fcall(renderAll_8, ["quick equip"])
			var d_5 = L_UiArmy.gearDelta(b_17, it_4)
			var _t221 = (J.eq((b_17.get("atk") if b_17 is Dictionary else J.g(b_17, "atk")), atk_1) if J.t(J.gt((d_5.get("atk") if d_5 is Dictionary else J.g(d_5, "atk")), 0.0)) else J.gt((d_5.get("atk") if d_5 is Dictionary else J.g(d_5, "atk")), 0.0))
			J.fcall(ok_8, [((not J.t(J.g((b_17.get("eq") if b_17 is Dictionary else J.g(b_17, "eq")), "weapon"))) if (_t221 is Array or _t221 is Dictionary or (_t221 and _t221 == _t221)) else _t221), "a dry run: nothing changes"])
			J.mcall(L_UiInput.ACTIONS, "give", [((J.s((b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid"))) + "|") + J.s((it_4.get("u") if it_4 is Dictionary else J.g(it_4, "u"))))])
			J.fcall(eq_8, [(b_17.get("atk") if b_17 is Dictionary else J.g(b_17, "atk")), J.add(atk_1, (d_5.get("atk") if d_5 is Dictionary else J.g(d_5, "atk"))), "the preview matched"])
			J.mcall(L_UiInput.ACTIONS, "aqt", ["p"])
			var _t223 = J.mc_test(_RE60, J.fcall(renderAll_8, ["you"]))
			J.fcall(ok_8, [(_t223 if (_t223 is Array or _t223 is Dictionary or (_t223 and _t223 == _t223)) else (not J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))))))])
			if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = [{"di": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cu": (b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid")), "uids": [(c_23.get("uid") if c_23 is Dictionary else J.g(c_23, "uid"))]}]
			else: J.sk(L_GameData.S, "raidOrders", [{"di": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cu": (b_17.get("uid") if b_17 is Dictionary else J.g(b_17, "uid")), "uids": [(c_23.get("uid") if c_23 is Dictionary else J.g(c_23, "uid"))]}])
			h_14 = J.fcall(renderAll_8, ["raid"])
			J.fcall(ok_8, [LT_GameTests.says(h_14, ["Raids tonight: Rat Warren"]), "tonight's squad"])
			J.mcall(L_UiInput.ACTIONS, "war", [])
			J.fcall(eq_8, [((J.s((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) + "|") + J.s((L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")))), "war|war", "R40: the Valley's War table page"])
			h_14 = J.fcall(renderAll_8, ["war"])
			J.fcall(ok_8, [not J.mc_test(_RE57, h_14) and L_Screens.data().has("warb"), "the War table alone, no second army under it"])
			J.fcall(eq_8, [L_UiView.trText("Damage per turn"), "Tur başına hasar"])
			J.fcall(eq_8, [L_UiView.trText("Greater at Lv 10"), "Büyük: Sv 10"])
			J.fcall(eq_8, [L_UiView.trText("Quick equip"), "Hızlı kuşan"])
			J.fcall(eq_8, [L_UiView.trText("Raid squads"), "Akın bölükleri"])
		J.fcall(test_8, ["Army: its own tab is a command view: power, roles, filters, army beside the Reserve, quick equip, evolution and tonight's raids", _f215])
	J.fcall(_f198, [])
	var _f228 = func():
		var _d229 = J.g(J.builtin("window"), "LOTD_T")
		var test_9 = (_d229.get("test") if _d229 is Dictionary else J.g(_d229, "test"))
		var ok_9 = (_d229.get("ok") if _d229 is Dictionary else J.g(_d229, "ok"))
		var eq_9 = (_d229.get("eq") if _d229 is Dictionary else J.g(_d229, "eq"))
		var near_5 = (_d229.get("near") if _d229 is Dictionary else J.g(_d229, "near"))
		var _fix_8 = (_d229.get("fix") if _d229 is Dictionary else J.g(_d229, "fix"))
		var _seed__6 = (_d229.get("seed") if _d229 is Dictionary else J.g(_d229, "seed"))
		var fresh_7 = (_d229.get("fresh") if _d229 is Dictionary else J.g(_d229, "fresh"))
		var _setLvl_7 = (_d229.get("setLvl") if _d229 is Dictionary else J.g(_d229, "setLvl"))
		var foe_9 = (_d229.get("foe") if _d229 is Dictionary else J.g(_d229, "foe"))
		var arena_9 = (_d229.get("arena") if _d229 is Dictionary else J.g(_d229, "arena"))
		var mkMinion_9 = (_d229.get("mkMinion") if _d229 is Dictionary else J.g(_d229, "mkMinion"))
		var give_6 = (_d229.get("give") if _d229 is Dictionary else J.g(_d229, "give"))
		var renderAll_9 = (_d229.get("renderAll") if _d229 is Dictionary else J.g(_d229, "renderAll"))
		var cdx_8 = (_d229.get("cdx") if _d229 is Dictionary else J.g(_d229, "cdx"))
		var _f230 = func(n_9 = null):
			var _f231 = func(x_12 = null):
				return J.eq(J.g((x_12.get("t") if x_12 is Dictionary else J.g(x_12, "t")), "id"), "known")
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_9, J.g(J.mc_find(L_GameData.masteryRungs(n_9), _f231), "at"))
		var know = _f230
		var _f232 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var n_10 = "Tunnel Rat"
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), n_10, L_GameArmy.CHARM_TROPHIES)
			J.sk_acc(L_GameData.S, "gold", 1000.0)
			if L_GameData.S is Dictionary: L_GameData.S["charms"] = []
			else: J.sk(L_GameData.S, "charms", [])
			J.fcall(ok_9, [J.mc_includes(L_GameArmy.craftWhy(n_10), "Know"), "Known first"])
			J.fcall(ok_9, [(not J.t(L_GameArmy.craftCharm(n_10)))])
			J.fcall(know, [n_10])
			J.fcall(eq_9, [L_GameArmy.craftWhy(n_10), ""])
			var c_24 = L_GameArmy.craftCharm(n_10)
			J.fcall(ok_9, [c_24])
			J.fcall(eq_9, [(c_24.get("k") if c_24 is Dictionary else J.g(c_24, "k")), J.gi(L_GameKits.KIT_OF, n_10)])
			J.fcall(eq_9, [J.g(L_GameData.S, "gold"), (1000.0 - J.n(L_GameArmy.charmCost(n_10)))])
			J.fcall(ok_9, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), n_10))), "trophies spent"])
			J.fcall(eq_9, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 1.0])
			J.fcall(ok_9, [J.mc_includes(L_GameArmy.craftWhy(n_10), "trophies"), "needs trophies again"])
			J.fcall(eq_9, [L_GameArmy.charmCost("Throne Guard"), (J.n(L_GameArmy.CHARM_GOLD) * 6.0), "priced by the gate tier"])
			var m_29 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			var o_6 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			J.fcall(ok_9, [L_GameArmy.giveCharm((m_29.get("uid") if m_29 is Dictionary else J.g(m_29, "uid")), 0.0)])
			J.fcall(eq_9, [J.g((m_29.get("charm") if m_29 is Dictionary else J.g(m_29, "charm")), "k"), "pack"])
			J.fcall(eq_9, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 0.0])
			J.fcall(eq_9, [J.gi(L_GameKits.echoKits(m_29), 0.0), "pack"])
			J.fcall(eq_9, [L_GameKits.echoV(m_29, "pack"), L_GameArmy.CHARM_K])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Skeleton Guard", 6.0)
			J.fcall(know, ["Skeleton Guard"])
			L_GameArmy.craftCharm("Skeleton Guard")
			J.fcall(ok_9, [L_GameArmy.giveCharm((m_29.get("uid") if m_29 is Dictionary else J.g(m_29, "uid")), 0.0)])
			J.fcall(eq_9, [J.g((m_29.get("charm") if m_29 is Dictionary else J.g(m_29, "charm")), "k"), "shield"])
			J.fcall(eq_9, [J.g(J.gi((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), 0.0), "k"), "pack", "the old charm goes back"])
			J.fcall(ok_9, [L_GameArmy.takeCharm((m_29.get("uid") if m_29 is Dictionary else J.g(m_29, "uid")))])
			J.fcall(ok_9, [(not J.t((m_29.get("charm") if m_29 is Dictionary else J.g(m_29, "charm"))))])
			J.fcall(eq_9, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 2.0])
			L_GameArmy.giveCharm((o_6.get("uid") if o_6 is Dictionary else J.g(o_6, "uid")), 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok_9, [(not J.t(L_GameArmy.giveCharm((m_29.get("uid") if m_29 is Dictionary else J.g(m_29, "uid")), 0.0))), "town only"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameRuns.release((o_6.get("uid") if o_6 is Dictionary else J.g(o_6, "uid")))
			J.fcall(eq_9, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 2.0, "a released minion leaves its charm"])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_10, 5000.0)
			J.fcall(eq_9, [L_GameArmy.charmV({"k": "pack", "src": n_10}), (J.n(L_GameArmy.CHARM_K) * J.n(J.add(1.0, L_GameArmy.CHARM_LEDGER))), "a Ledgered kind: x1.5"])
		J.fcall(test_9, ["Charms: made from six trophies of a Known kind and gold, in town; one a minion, moved freely, home when it leaves", _f232])
		var _f233 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var a_30 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			var b_18 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if a_30 is Dictionary: a_30["charm"] = {"k": "pack", "src": "Tunnel Rat"}
			else: J.sk(a_30, "charm", {"k": "pack", "src": "Tunnel Rat"})
			if b_18 is Dictionary: b_18["charm"] = {"k": "banner", "src": "Pyre Witch"}
			else: J.sk(b_18, "charm", {"k": "banner", "src": "Pyre Witch"})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Pyre Witch", 5000.0)
			if L_GameData.S is Dictionary: L_GameData.S["charms"] = []
			else: J.sk(L_GameData.S, "charms", [])
			L_GameArmy.charmFuse(a_30, b_18)
			J.fcall(eq_9, [J.g((a_30.get("charm") if a_30 is Dictionary else J.g(a_30, "charm")), "k"), "banner"])
			J.fcall(eq_9, [J.g((b_18.get("charm") if b_18 is Dictionary else J.g(b_18, "charm")), "k"), "pack"])
			L_GameRuns.returnGear(b_18)
			J.fcall(eq_9, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 1.0])
			var _f234 = func(k_13 = null):
				J.fcall(ok_9, [(J.gi(L_GameKits.ECHO, k_13) != null), ("echo for " + J.s(k_13))])
				J.fcall(ok_9, [L_GameKits.echoTxt(k_13), ("text for " + J.s(k_13))])
			J.mc_forEach(L_GameKits.KIT_IDS, _f234)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0}])]])
			var m_30 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if m_30 is Dictionary: m_30["charm"] = {"k": "ambush", "src": "Shiv Cutpurse"}
			else: J.sk(m_30, "charm", {"k": "ambush", "src": "Shiv Cutpurse"})
			J.fcall(near_5, [L_GameKits.echoDmg(m_30, null), (1.0 + (J.n((L_GameKits.ECHO.get("ambush") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "ambush"))) * J.n(L_GameArmy.CHARM_K))), 1.0e-9])
			J.fcall(near_5, [L_GameKits.echoDmg(m_30, null), 1.0, 1.0e-9, "first blow only"])
			if m_30 is Dictionary: m_30["charm"] = {"k": "hexer", "src": "Tide Acolyte"}
			else: J.sk(m_30, "charm", {"k": "hexer", "src": "Tide Acolyte"})
			var t_11 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t_11]])
			L_GameKits.echoHit(m_30, t_11)
			L_GameKits.echoHit(m_30, t_11)
			L_GameKits.echoHit(m_30, t_11)
			J.fcall(ok_9, [(not J.t(L_GameGateRules.hasSt(t_11, "hexed")))])
			L_GameKits.echoHit(m_30, t_11)
			J.fcall(ok_9, [L_GameGateRules.hasSt(t_11, "hexed"), "every fourth blow on a charm (every third on an Undone body)"])
			if m_30 is Dictionary: m_30["charm"] = {"k": "burrow", "src": "Coffin Crawler"}
			else: J.sk(m_30, "charm", {"k": "burrow", "src": "Coffin Crawler"})
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 1.0)
			J.fcall(eq_9, [L_GameKits.echoDr(m_30, 1000.0), J.m_round((1000.0 * (1.0 - (0.5 * J.n(L_GameArmy.CHARM_K)))))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 2.0)
			J.fcall(eq_9, [L_GameKits.echoDr(m_30, 1000.0), 1000.0])
			if m_30 is Dictionary: m_30["charm"] = {"k": "skirm", "src": "Ember Herald"}
			else: J.sk(m_30, "charm", {"k": "skirm", "src": "Ember Herald"})
			if m_30 is Dictionary: m_30["hp"] = (m_30.get("maxHp") if m_30 is Dictionary else J.g(m_30, "maxHp"))
			else: J.sk(m_30, "hp", (m_30.get("maxHp") if m_30 is Dictionary else J.g(m_30, "maxHp")))
			J.fcall(eq_9, [L_GameKits.echoDr(m_30, 1000.0), 1000.0])
			if m_30 is Dictionary: m_30["hp"] = 1.0
			else: J.sk(m_30, "hp", 1.0)
			J.fcall(eq_9, [L_GameKits.echoDr(m_30, 1000.0), J.m_round((1000.0 * (1.0 - (0.3 * J.n(L_GameArmy.CHARM_K)))))])
			if m_30 is Dictionary: m_30["charm"] = {"k": "purify", "src": "Marrow Mite"}
			else: J.sk(m_30, "charm", {"k": "purify", "src": "Marrow Mite"})
			if m_30 is Dictionary: m_30["hp"] = (m_30.get("maxHp") if m_30 is Dictionary else J.g(m_30, "maxHp"))
			else: J.sk(m_30, "hp", (m_30.get("maxHp") if m_30 is Dictionary else J.g(m_30, "maxHp")))
			if m_30 is Dictionary: m_30["st"] = {"hexed": 2.0}
			else: J.sk(m_30, "st", {"hexed": 2.0})
			L_GameKits.echoTurn()
			J.fcall(ok_9, [(not J.t(L_GameGateRules.hasSt(m_30, "hexed"))), "sheds a condition"])
			var e_8 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[e_8, J.fcall(foe_9, [{"hp": 1000000.0}])]])
			var bm = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if bm is Dictionary: bm["charm"] = {"k": "bomb", "src": "Ash Husk"}
			else: J.sk(bm, "charm", {"k": "bomb", "src": "Ash Husk"})
			L_GameRuns.hurtAlly(bm, 1000000000.0)
			J.fcall(ok_9, [J.lt((e_8.get("hp") if e_8 is Dictionary else J.g(e_8, "hp")), 1000000.0), "the bomber echo bursts"])
			var s_4 = J.fcall(foe_9, [{"hp": 1000000.0}])
			if s_4 is Dictionary: s_4["shield"] = 1000.0
			else: J.sk(s_4, "shield", 1000.0)
			var sp_1 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if sp_1 is Dictionary: sp_1["charm"] = {"k": "sapper", "src": "Cinder Weaver"}
			else: J.sk(sp_1, "charm", {"k": "sapper", "src": "Cinder Weaver"})
			L_GameKits.echoHit(sp_1, s_4)
			J.fcall(eq_9, [(s_4.get("shield") if s_4 is Dictionary else J.g(s_4, "shield")), J.m_round((1000.0 * (1.0 - (0.5 * J.n(L_GameArmy.CHARM_K)))))])
		J.fcall(test_9, ["Charms: fusion keeps the stronger; every kit now has an echo, Undone or charmed", _f233])
		var _f235 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var m_31 = J.fcall(mkMinion_9, [{"lvl": 20.0, "armed": true, "eq": {"weapon": null, "armor": null, "relic": null}}])
			var a0 = (m_31.get("atk") if m_31 is Dictionary else J.g(m_31, "atk"))
			var it_5 = J.fcall(give_6, ["w10"])
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (it_5.get("u") if it_5 is Dictionary else J.g(it_5, "u")))
			J.fcall(ok_9, [L_GameArmy.mfHas(m_31, "ruin")])
			J.fcall(near_5, [L_GameArmy.mfDmg(m_31, J.fcall(foe_9, [{"hp": 100.0}])), 1.1, 1.0e-9])
			var r_10 = J.fcall(give_6, ["u6"])
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (r_10.get("u") if r_10 is Dictionary else J.g(r_10, "u")))
			var _t236 = L_GameArmy.mfHas(m_31, "ledgerchain")
			J.fcall(ok_9, [((not J.t(L_GameArmy.mfHas(m_31, "ruin"))) if (_t236 is Array or _t236 is Dictionary or (_t236 and _t236 == _t236)) else _t236), "a relic swap"])
			J.fcall(near_5, [L_GameArmy.mfStat(m_31), L_GameArmy.MF_STAT, 1.0e-9])
			J.fcall(ok_9, [J.gt((m_31.get("atk") if m_31 is Dictionary else J.g(m_31, "atk")), a0), "stat flags lift it"])
			var w_1 = J.fcall(give_6, ["w4"])
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (w_1.get("u") if w_1 is Dictionary else J.g(w_1, "u")))
			J.fcall(eq_9, [L_GameArmy.mfDr(m_31, 1000.0), 900.0, "Swarmguard"])
			var b_19 = J.fcall(give_6, ["u0"])
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (b_19.get("u") if b_19 is Dictionary else J.g(b_19, "u")))
			J.fcall(eq_9, [L_GameRuns.shatterOdds(m_31), 0.0, "Bone Bank: it never shatters"])
			var t_12 = J.fcall(foe_9, [{"hp": 1000000.0}])
			var o_7 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t_12, o_7]])
			var cl = J.fcall(give_6, ["w7"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (cl.get("u") if cl is Dictionary else J.g(cl, "u")))
			J.fcall(arena_9, [[t_12, o_7]])
			var x_13 = L_GameArmy.mfHit(m_31, t_12, 1000.0, "phys")
			J.fcall(ok_9, [(J.mc_includes(x_13, "cuts") if J.t(J.lt((o_7.get("hp") if o_7 is Dictionary else J.g(o_7, "hp")), 1000000.0)) else J.lt((o_7.get("hp") if o_7 is Dictionary else J.g(o_7, "hp")), 1000000.0)), "Wide Arc"])
			var dl = J.fcall(give_6, ["w12"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GameRuns.giveGear((m_31.get("uid") if m_31 is Dictionary else J.g(m_31, "uid")), (dl.get("u") if dl is Dictionary else J.g(dl, "u")))
			J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0}])]])
			if m_31 is Dictionary: m_31["hp"] = 10.0
			else: J.sk(m_31, "hp", 10.0)
			L_GameRuns.hurtAlly(m_31, 1000000.0)
			J.fcall(ok_9, [J.gt((m_31.get("hp") if m_31 is Dictionary else J.g(m_31, "hp")), 0.0), "Deathless"])
			L_GameRuns.hurtAlly(m_31, 1000000.0)
			J.fcall(ok_9, [J.gt((m_31.get("hp") if m_31 is Dictionary else J.g(m_31, "hp")), 0.0), "twice"])
			L_GameRuns.hurtAlly(m_31, 1000000.0)
			J.fcall(ok_9, [(not J.gt((m_31.get("hp") if m_31 is Dictionary else J.g(m_31, "hp")), 0.0)), "not a third time"])
			var _f237 = func(f_2 = null):
				return J.fcall(ok_9, [J.gi(L_GameData.FLAGS, f_2), ("a real flag: " + J.s(f_2))])
			J.mc_forEach(J.call_static("Object", "keys", [L_GameArmy.MINION_FLAG]), _f237)
		J.fcall(test_9, ["Gear-bearer powers: a unique on a gear-bearer gives its own power", _f235])
		var _f238 = func():
			J.fcall(fresh_7, [30.0])
			var m_32 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			var o_8 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			var a0_1 = L_GameFaithStory.extraMul(o_8, "atk")
			var e_9 = J.fcall(foe_9, [{"hp": 1.0}])
			J.fcall(arena_9, [[e_9]])
			L_GameRuns.HITTER = m_32
			if e_9 is Dictionary: e_9["hp"] = 0.0
			else: J.sk(e_9, "hp", 0.0)
			L_GameRuns.checkDeaths()
			L_GameRuns.HITTER = null
			J.fcall(eq_9, [(m_32.get("kills") if m_32 is Dictionary else J.g(m_32, "kills")), 1.0])
			if m_32 is Dictionary: m_32["kills"] = (J.n(L_GameArmy.NAME_AT) - 1.0)
			else: J.sk(m_32, "kills", (J.n(L_GameArmy.NAME_AT) - 1.0))
			var e2_1 = J.fcall(foe_9, [{"hp": 1.0}])
			J.fcall(arena_9, [[e2_1]])
			L_GameRuns.HITTER = m_32
			if e2_1 is Dictionary: e2_1["hp"] = 0.0
			else: J.sk(e2_1, "hp", 0.0)
			L_GameRuns.checkDeaths()
			L_GameRuns.HITTER = null
			J.fcall(eq_9, [J.length_((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))), 1.0])
			J.fcall(eq_9, [J.g(J.gi((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")), 0.0), "name"), (m_32.get("nick") if m_32 is Dictionary else J.g(m_32, "nick"))])
			J.fcall(ok_9, [(m_32.get("nl") if m_32 is Dictionary else J.g(m_32, "nl"))])
			J.fcall(ok_9, [J.gt(L_GameFaithStory.extraMul(o_8, "atk"), a0_1), "every striker is stronger"])
			J.fcall(near_5, [L_GameArmy.nameK("striker"), L_GameArmy.NAME_K, 1.0e-9])
			J.fcall(eq_9, [L_GameArmy.nameK("vanguard"), 0.0])
			var me = L_GamePhasesTown.memorialize(m_32, {})
			J.fcall(eq_9, [(me.get("kl") if me is Dictionary else J.g(me, "kl")), L_GameArmy.NAME_AT])
			var _f239 = func(x_14 = null):
				return (not J.eq(x_14, m_32))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f239)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f239))
			L_GamePlayer.syncArmy()
			J.fcall(ok_9, [J.gt(L_GameFaithStory.extraMul(o_8, "atk"), a0_1), "the line survives the minion"])
			var _f240 = func(_u = null, i_7 = null):
				return {"name": ("N" + J.s(i_7)), "role": "mender", "day": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = J.call_static("Array", "from", [{"length": L_GameArmy.NAME_MAX}, _f240])
			else: J.sk(L_GameData.S, "nameLines", J.call_static("Array", "from", [{"length": L_GameArmy.NAME_MAX}, _f240]))
			var n_11 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if n_11 is Dictionary: n_11["kills"] = (J.n(L_GameArmy.NAME_AT) - 1.0)
			else: J.sk(n_11, "kills", (J.n(L_GameArmy.NAME_AT) - 1.0))
			var e3 = J.fcall(foe_9, [{"hp": 1.0}])
			J.fcall(arena_9, [[e3]])
			L_GameRuns.HITTER = n_11
			if e3 is Dictionary: e3["hp"] = 0.0
			else: J.sk(e3, "hp", 0.0)
			L_GameRuns.checkDeaths()
			L_GameRuns.HITTER = null
			J.fcall(eq_9, [J.length_((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))), L_GameArmy.NAME_MAX, "at most ten"])
		J.fcall(test_9, ["Kills and names: minions count kills; at 100 a name line lifts the whole role, for good", _f238])
		var _f241 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var m_33 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if m_33 is Dictionary: m_33["charm"] = {"k": "pack", "src": "Tunnel Rat"}
			else: J.sk(m_33, "charm", {"k": "pack", "src": "Tunnel Rat"})
			if m_33 is Dictionary: m_33["kills"] = 7.0
			else: J.sk(m_33, "kills", 7.0)
			if L_GameData.S is Dictionary: L_GameData.S["charms"] = [{"k": "shield", "src": "Skeleton Guard"}, {"k": "bogus", "src": "x"}]
			else: J.sk(L_GameData.S, "charms", [{"k": "shield", "src": "Skeleton Guard"}, {"k": "bogus", "src": "x"}])
			if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = [{"name": "Ossa", "role": "striker", "day": 3.0}, {"name": "Bad", "role": "nope", "day": 1.0}]
			else: J.sk(L_GameData.S, "nameLines", [{"name": "Ossa", "role": "striker", "day": 3.0}, {"name": "Bad", "role": "nope", "day": 1.0}])
			var g_9 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			L_GameArmy.armyFix(g_9)
			J.fcall(eq_9, [J.length_((g_9.get("charms") if g_9 is Dictionary else J.g(g_9, "charms"))), 1.0])
			J.fcall(eq_9, [J.length_((g_9.get("nameLines") if g_9 is Dictionary else J.g(g_9, "nameLines"))), 1.0])
			J.fcall(eq_9, [J.g(J.g(J.gi((g_9.get("army") if g_9 is Dictionary else J.g(g_9, "army")), 0.0), "charm"), "k"), "pack"])
			J.fcall(eq_9, [J.g(J.gi((g_9.get("army") if g_9 is Dictionary else J.g(g_9, "army")), 0.0), "kills"), 7.0])
			var h_15 = {"army": [{}]}
			L_GameArmy.armyFix(h_15)
			var _t242 = ((not J.has_key(h_15, "nameLines")) if J.t((not J.has_key(h_15, "charms"))) else (not J.has_key(h_15, "charms")))
			J.fcall(ok_9, [((not J.has_key(J.gi((h_15.get("army") if h_15 is Dictionary else J.g(h_15, "army")), 0.0), "charm")) if (_t242 is Array or _t242 is Dictionary or (_t242 and _t242 == _t242)) else _t242), "nothing added"])
			if L_GameData.S is Dictionary: L_GameData.S["charms"] = [{"k": "shield", "src": "Skeleton Guard"}]
			else: J.sk(L_GameData.S, "charms", [{"k": "shield", "src": "Skeleton Guard"}])
			if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = [{"name": "Ossa", "role": "striker", "day": 3.0}]
			else: J.sk(L_GameData.S, "nameLines", [{"name": "Ossa", "role": "striker", "day": 3.0}])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 3.0})
			J.fcall(know, ["Tunnel Rat"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			var va = (L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army"))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			var a_31 = J.fcall(renderAll_9, ["army"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = va
			else: J.sk(L_Scenes.VIEW, "army", va)
			var _t243 = J.mc_includes(J.fcall(renderAll_9, ["army"]), "Pack hunter charm")
			var _t244 = (J.mc_includes(a_31, "Pack hunter charm") if (_t243 is Array or _t243 is Dictionary or (_t243 and _t243 == _t243)) else _t243)
			J.fcall(ok_9, [(J.mc_includes(a_31, "Kills 7") if (_t244 is Array or _t244 is Dictionary or (_t244 and _t244 == _t244)) else _t244), "the Army tab"])
			var _t245 = J.mc_includes(J.fcall(cdx_8, ["kits"]), "Gear-bearer powers")
			J.fcall(ok_9, [(J.mc_includes(J.fcall(cdx_8, ["kits"]), "Kills and names") if (_t245 is Array or _t245 is Dictionary or (_t245 and _t245 == _t245)) else _t245)])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Rue", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 2.0, "kl": 40.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Rue", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 2.0, "kl": 40.0}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "mem"
			else: J.sk(L_UiIcons.ui, "tab", "mem")
			var mm = J.fcall(renderAll_9, ["memorial"])
			J.fcall(ok_9, [LT_GameTests.says(mm, ["The Ledger keeps the names"]), "the Memorial"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else {}))
			var _f247 = func(k_14 = null):
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("chK_" + J.s(k_14)), 1.0)
				return 1.0
			J.mc_forEach(L_GameKits.KIT_IDS, _f247)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "nameLines", 1.0)
			var _f248 = func(_u_1 = null, i_8 = null):
				return {"name": ("N" + J.s(i_8)), "role": "striker", "day": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = J.call_static("Array", "from", [{"length": 10.0}, _f248])
			else: J.sk(L_GameData.S, "nameLines", J.call_static("Array", "from", [{"length": 10.0}, _f248]))
			L_GamePlayer.checkTitles()
			var _t249 = (J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_hundred") if J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_charmed")) else J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_charmed"))
			J.fcall(ok_9, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_tennames") if (_t249 is Array or _t249 is Dictionary or (_t249 and _t249 == _t249)) else _t249)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f250 = func(s_5 = null):
				return J.fcall(ok_9, [(not J.eq(L_UiView.trText(s_5), s_5)), s_5])
			J.mc_forEach([L_GameKits.echoTxt("bomb"), (L_GameArmy.MINION_FLAG.get("cleave") if L_GameArmy.MINION_FLAG is Dictionary else J.g(L_GameArmy.MINION_FLAG, "cleave")), L_GameArmy.charmName({"k": "shield"}), "Kills 7"], _f250)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_9, ["Charms and names: saves, the Army tab, the Memorial, the Codex, titles and Turkish", _f241])
		var _f251 = func():
			J.fcall(ok_9, [(L_GameData.ROLES.get("hexer") if L_GameData.ROLES is Dictionary else J.g(L_GameData.ROLES, "hexer"))])
			J.fcall(eq_9, [(float(L_GameData.HEXER_FOES.size()) if L_GameData.HEXER_FOES is Array else J.length_(L_GameData.HEXER_FOES)), 6.0])
			var _f252 = func(h_16 = null, i_9 = null):
				var _f253 = func(m_34 = null):
					return (J.eq((m_34[1] if m_34 is Array and m_34.size() > 1 else J.gi(m_34, 1.0)), "hexer") if J.t(J.eq((m_34[0] if m_34 is Array and m_34.size() > 0 else J.gi(m_34, 0.0)), (h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0)))) else J.eq((m_34[0] if m_34 is Array and m_34.size() > 0 else J.gi(m_34, 0.0)), (h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))))
				J.fcall(ok_9, [J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, i_9), "mobs"), _f253), (h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))])
				J.fcall(ok_9, [J.gi(L_GameKits.KIT_OF, (h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))), (J.s((h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))) + " kit")])
				J.fcall(ok_9, [J.gi(L_GameSkillsMarket.TROPHY, (h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))), (J.s((h_16[0] if h_16 is Array and h_16.size() > 0 else J.gi(h_16, 0.0))) + " trophy")])
			J.mc_forEach(L_GameData.HEXER_FOES, _f252)
			J.fcall(eq_9, [J.mc_join(L_GameSkillsMarket.roleMarks("hexer")), "augur,malefic"])
			J.fcall(eq_9, [L_GameGateRules.rowOf({"role": "hexer", "uid": 1.0}), "b", "the back row"])
			J.fcall(fresh_7, [30.0])
			var t_13 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t_13]])
			var h_17 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "hexer", "kind": "Bog Witch"}])
			J.fcall(ok_9, [L_GameArmy.hexOn(h_17)])
			J.fcall(ok_9, [J.mc_includes(L_GameArmy.hexHit(h_17, t_13), "hexes")])
			J.fcall(ok_9, [L_GameGateRules.hasSt(t_13, "hexed")])
			var t2 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t2]])
			if h_17 is Dictionary: h_17["traits"] = ["rimeborn"]
			else: J.sk(h_17, "traits", ["rimeborn"])
			L_GameArmy.hexHit(h_17, t2)
			J.fcall(ok_9, [L_GameGateRules.hasSt(t2, "chilled"), "Rimeborn chills"])
			if h_17 is Dictionary: h_17["traits"] = ["venom"]
			else: J.sk(h_17, "traits", ["venom"])
			L_GameArmy.hexHit(h_17, t2)
			J.fcall(ok_9, [(J.g((t2.get("dots") if t2 is Dictionary else J.g(t2, "dots")), "poison") if J.t((t2.get("dots") if t2 is Dictionary else J.g(t2, "dots"))) else (t2.get("dots") if t2 is Dictionary else J.g(t2, "dots"))), "Venomous poisons"])
			if h_17 is Dictionary: h_17["traits"] = []
			else: J.sk(h_17, "traits", [])
			if h_17 is Dictionary: h_17["marks"] = ["augur"]
			else: J.sk(h_17, "marks", ["augur"])
			var t3 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t3]])
			L_GameArmy.hexHit(h_17, t3)
			J.fcall(eq_9, [J.g((t3.get("st") if t3 is Dictionary else J.g(t3, "st")), "hexed"), J.add(L_GameArmy.HEX_T, 1.0), "Augur: a turn longer"])
			if h_17 is Dictionary: h_17["marks"] = ["malefic"]
			else: J.sk(h_17, "marks", ["malefic"])
			J.fcall(near_5, [L_GameArmy.mfDmg(h_17, t3), J.add(1.0, J.g((L_GameSkillsMarket.MARK.get("malefic") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "malefic")), "v")), 1.0e-9, "Malefic: more to a conditioned foe"])
			J.fcall(near_5, [L_GameArmy.mfDmg(h_17, J.fcall(foe_9, [{"hp": 9.0}])), 1.0, 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [h_17]
			else: J.sk(L_GameData.S, "army", [h_17])
			var _f254 = func(m_35 = null):
				return J.eq((m_35.get("role") if m_35 is Dictionary else J.g(m_35, "role")), "hexer")
			while J.le(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f254)), L_GameArmy.hexCap()):
				J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "hexer"}])
				pass
			var last = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))
			J.fcall(ok_9, [(not J.t(L_GameArmy.hexOn(last))), "over the cap: crowded"])
			J.fcall(eq_9, [L_GameArmy.hexHit(last, t3), ""])
			var e_10 = J.fcall(foe_9, [{"hp": 1000000.0, "role": "hexer"}])
			if e_10 is Dictionary: e_10["base"] = "Bog Witch"
			else: J.sk(e_10, "base", "Bog Witch")
			var v_4 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			J.fcall(ok_9, [(L_GameGateRules.foeOnHit(e_10, v_4) != null)])
			var _t255 = L_GameGateRules.hasSt(v_4, "hexed")
			J.fcall(ok_9, [(_t255 if (_t255 is Array or _t255 is Dictionary or (_t255 and _t255 == _t255)) else L_GameKits.hasKit(e_10, "hexer")), "a hexer foe hexes"])
		J.fcall(test_9, ["Hexer: a fifth role raised from six hexer foes; every hit leaves a condition by trait, up to the cap", _f251])
		var _f256 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var v_5 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "vanguard"}])
			J.fcall(ok_9, [(not J.t(L_GameArmy.mspecPend(v_5))), "not before Elder"])
			if v_5 is Dictionary: v_5["stage"] = 2.0
			else: J.sk(v_5, "stage", 2.0)
			J.fcall(ok_9, [L_GameArmy.mspecPend(v_5)])
			J.fcall(eq_9, [J.mc_join(L_GameArmy.roleSpecs("vanguard")), "bastion,avenger"])
			J.fcall(ok_9, [(not J.t(L_GameArmy.chooseMSpec((v_5.get("uid") if v_5 is Dictionary else J.g(v_5, "uid")), "saint"))), "another role's"])
			var hp0 = (v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp"))
			J.fcall(ok_9, [L_GameArmy.chooseMSpec((v_5.get("uid") if v_5 is Dictionary else J.g(v_5, "uid")), "bastion")])
			J.fcall(ok_9, [J.gt((v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp")), hp0), "Bastion: more HP"])
			J.fcall(ok_9, [(not J.t(L_GameArmy.chooseMSpec((v_5.get("uid") if v_5 is Dictionary else J.g(v_5, "uid")), "avenger"))), "final"])
			var _f257 = func(r_11 = null):
				return J.fcall(eq_9, [J.length_(L_GameArmy.roleSpecs(r_11)), 2.0, r_11])
			J.mc_forEach(J.call_static("Object", "keys", [L_GameData.ROLES]), _f257)
			var s_6 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "striker", "stage": 2.0}])
			if s_6 is Dictionary: s_6["spec"] = "cleaver"
			else: J.sk(s_6, "spec", "cleaver")
			var a_32 = J.fcall(foe_9, [{"hp": 1000000.0}])
			var b_20 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[a_32, b_20]])
			J.fcall(ok_9, [J.mc_includes(L_GameArmy.specHit(s_6, a_32, 1000.0, "phys"), "cleaves")])
			J.fcall(eq_9, [(1000000.0 - J.n((b_20.get("hp") if b_20 is Dictionary else J.g(b_20, "hp")))), 250.0])
			if s_6 is Dictionary: s_6["spec"] = "duelist"
			else: J.sk(s_6, "spec", "duelist")
			J.fcall(eq_9, [L_GameArmy.duelK(s_6, a_32), 0.0])
			L_GameArmy.specHit(s_6, a_32, 10.0, "phys")
			J.fcall(eq_9, [L_GameArmy.duelK(s_6, a_32), 0.2, "remembers its foe"])
			var m_36 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "mender", "stage": 2.0}])
			if m_36 is Dictionary: m_36["spec"] = "saint"
			else: J.sk(m_36, "spec", "saint")
			J.fcall(eq_9, [L_GameArmy.healK(m_36), 1.25])
			if m_36 is Dictionary: m_36["spec"] = "plague"
			else: J.sk(m_36, "spec", "plague")
			J.fcall(eq_9, [L_GameArmy.healK(m_36), 0.85])
			var w_2 = J.fcall(mkMinion_9, [{"lvl": 20.0}])
			if w_2 is Dictionary: w_2["st"] = {"hexed": 2.0}
			else: J.sk(w_2, "st", {"hexed": 2.0})
			L_GameArmy.specHeal(m_36, w_2)
			J.fcall(ok_9, [(not J.t(L_GameGateRules.hasSt(w_2, "hexed"))), "the plague-doctor cleanses"])
			var rp = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "reaper", "stage": 2.0}])
			if rp is Dictionary: rp["spec"] = "executioner"
			else: J.sk(rp, "spec", "executioner")
			J.fcall(eq_9, [L_GameArmy.execAt(rp), 0.5])
			if rp is Dictionary: rp["spec"] = "soultaker"
			else: J.sk(rp, "spec", "soultaker")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls", 0.0)
			L_GameArmy.specKill(rp)
			L_GameArmy.specKill(rp)
			J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0, "once a room"])
			var av = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "vanguard", "stage": 2.0}])
			if av is Dictionary: av["spec"] = "avenger"
			else: J.sk(av, "spec", "avenger")
			var f_3 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[f_3]])
			L_GameArmy.mfThorns(f_3, av, 1000.0)
			J.fcall(eq_9, [(1000000.0 - J.n((f_3.get("hp") if f_3 is Dictionary else J.g(f_3, "hp")))), 300.0])
			var g_10 = {"army": [{"role": "striker", "stage": 2.0, "spec": "saint"}, {"role": "mender", "stage": 0.0, "spec": "saint"}, {"role": "mender", "stage": 2.0, "spec": "saint"}]}
			L_GameArmy.armyFix(g_10)
			var _t258 = ((not J.has_key(J.gi((g_10.get("army") if g_10 is Dictionary else J.g(g_10, "army")), 1.0), "spec")) if J.t((not J.has_key(J.gi((g_10.get("army") if g_10 is Dictionary else J.g(g_10, "army")), 0.0), "spec"))) else (not J.has_key(J.gi((g_10.get("army") if g_10 is Dictionary else J.g(g_10, "army")), 0.0), "spec")))
			J.fcall(ok_9, [(J.eq(J.g(J.gi((g_10.get("army") if g_10 is Dictionary else J.g(g_10, "army")), 2.0), "spec"), "saint") if (_t258 is Array or _t258 is Dictionary or (_t258 and _t258 == _t258)) else _t258), "save repair"])
		J.fcall(test_9, ["Specializations: one of two at Elder, final; each does what it says", _f256])
		var _f259 = func():
			J.fcall(fresh_7, [30.0])
			var t_14 = J.fcall(foe_9, [{"hp": 1000000.0}])
			var o_9 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t_14, o_9]])
			L_GameRuns.setTarget((t_14.get("id") if t_14 is Dictionary else J.g(t_14, "id")))
			var s_7 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "striker"}])
			J.fcall(ok_9, [(not J.t(L_GameArmy.canActive(s_7))), "not before Elder"])
			if s_7 is Dictionary: s_7["stage"] = 2.0
			else: J.sk(s_7, "stage", 2.0)
			J.fcall(ok_9, [L_GameArmy.canActive(s_7)])
			var turn = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
			L_GameRuns.act(("ma:" + J.s((s_7.get("uid") if s_7 is Dictionary else J.g(s_7, "uid")))))
			J.fcall(ok_9, [J.lt((t_14.get("hp") if t_14 is Dictionary else J.g(t_14, "hp")), 1000000.0), "Execute Order hits"])
			J.fcall(ok_9, [(not J.t(L_GameArmy.canActive(s_7))), "once a room"])
			J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), J.add(turn, 1.0), "it used the action"])
			var k_15 = J.fcall(foe_9, [{"hp": 5.0}])
			var k2 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[k_15, k2]])
			L_GameRuns.setTarget((k_15.get("id") if k_15 is Dictionary else J.g(k_15, "id")))
			if s_7 is Dictionary: s_7["stage"] = 4.0
			else: J.sk(s_7, "stage", 4.0)
			var t1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
			L_GameRuns.act(("ma:" + J.s((s_7.get("uid") if s_7 is Dictionary else J.g(s_7, "uid")))))
			J.fcall(ok_9, [(k_15.get("dead") if k_15 is Dictionary else J.g(k_15, "dead")), "a kill"])
			J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t1, "the kill gives the action back"])
			J.fcall(ok_9, [L_GameArmy.canActive(s_7), "twice at Eternal"])
			var v_6 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "vanguard", "stage": 2.0}])
			var e_11 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[e_11]])
			J.fcall(ok_9, [L_GameArmy.useActive((v_6.get("uid") if v_6 is Dictionary else J.g(v_6, "uid")))])
			J.fcall(eq_9, [J.length_(L_GameArmy.holdPool(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), [(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))]))), 1.0])
			J.fcall(eq_9, [L_GameArmy.mfDr(v_6, 1000.0), 700.0])
			var md = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "mender", "stage": 2.0}])
			if v_6 is Dictionary: v_6["hp"] = 1.0
			else: J.sk(v_6, "hp", 1.0)
			J.fcall(ok_9, [L_GameArmy.useActive((md.get("uid") if md is Dictionary else J.g(md, "uid")))])
			J.fcall(ok_9, [J.gt((v_6.get("hp") if v_6 is Dictionary else J.g(v_6, "hp")), 1.0), "Last Rites"])
			var hx = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "hexer", "stage": 3.0}])
			L_GameRuns.setTarget((e_11.get("id") if e_11 is Dictionary else J.g(e_11, "id")))
			J.fcall(ok_9, [L_GameArmy.useActive((hx.get("uid") if hx is Dictionary else J.g(hx, "uid")))])
			J.fcall(eq_9, [(e_11.get("doom") if e_11 is Dictionary else J.g(e_11, "doom")), L_GameArmy.MA_DOOM_N])
			var h0 = (e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp"))
			L_GameRuns.hurtFoe(e_11, 100.0)
			J.fcall(eq_9, [(J.n(h0) - J.n((e_11.get("hp") if e_11 is Dictionary else J.g(e_11, "hp")))), J.m_round((100.0 * (1.0 + (J.n(L_GameArmy.MA_DOOM) * J.n(L_GameArmy.MA_EMP))))), "Ancient: Doom half again"])
			J.fcall(eq_9, [(e_11.get("doom") if e_11 is Dictionary else J.g(e_11, "doom")), (J.n(L_GameArmy.MA_DOOM_N) - 1.0)])
			var rp_1 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "reaper", "stage": 2.0}])
			var lo = J.fcall(foe_9, [{"hp": 100.0}])
			var hi = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[lo, hi]])
			if lo is Dictionary: lo["hp"] = 10.0
			else: J.sk(lo, "hp", 10.0)
			J.fcall(ok_9, [L_GameArmy.canActive(rp_1)])
			J.fcall(ok_9, [L_GameArmy.useActive((rp_1.get("uid") if rp_1 is Dictionary else J.g(rp_1, "uid")))])
			J.fcall(ok_9, [(lo.get("dead") if lo is Dictionary else J.g(lo, "dead")), "Collect"])
			var _t260 = J.g(J.gi(J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), (-1.0)), 0.0), "cd")
			J.fcall(eq_9, [(_t260 if (_t260 is Array or _t260 is Dictionary or (_t260 and _t260 == _t260)) else (lo.get("cd") if lo is Dictionary else J.g(lo, "cd"))), "clean"])
			var bo = J.fcall(foe_9, [{"hp": 100.0, "boss": true}])
			J.fcall(arena_9, [[bo, J.fcall(foe_9, [{"hp": 1000000.0}])]])
			if bo is Dictionary: bo["hp"] = 5.0
			else: J.sk(bo, "hp", 5.0)
			var _t261 = (not J.t(L_GameArmy.collectFoe(rp_1)))
			J.fcall(ok_9, [(_t261 if (_t261 is Array or _t261 is Dictionary or (_t261 and _t261 == _t261)) else (not J.eq(L_GameArmy.collectFoe(rp_1), bo))), "never a boss"])
		J.fcall(test_9, ["Elder actives: an order once a room (twice at Eternal), costing the action; each does what it says", _f259])
		var _f262 = func():
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var m_37 = J.fcall(mkMinion_9, [{"lvl": 20.0, "role": "reaper", "stage": 2.0}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			var va_1 = (L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army"))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			var a_33 = J.fcall(renderAll_9, ["army"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = va_1
			else: J.sk(L_Scenes.VIEW, "army", va_1)
			J.fcall(ok_9, [LT_GameTests.says(a_33, ["Specializations", "Executioner"]), "the spec pick"])
			J.mcall(L_UiInput.ACTIONS, "mspec", [(J.s((m_37.get("uid") if m_37 is Dictionary else J.g(m_37, "uid"))) + "|executioner")])
			J.fcall(eq_9, [(m_37.get("spec") if m_37 is Dictionary else J.g(m_37, "spec")), "executioner"])
			var t_15 = J.fcall(foe_9, [{"hp": 1000000.0}])
			J.fcall(arena_9, [[t_15]])
			var b_21 = J.fcall(renderAll_9, ["battle"])
			var _t264 = J.mc_includes(b_21, "Collect")
			J.fcall(ok_9, [(_t264 if (_t264 is Array or _t264 is Dictionary or (_t264 and _t264 == _t264)) else J.mc_includes(b_21, (J.s((m_37.get("nick") if m_37 is Dictionary else J.g(m_37, "nick"))) + ": "))), "the battle bar"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["battle"] = null
			else: J.sk(L_GameData.S, "battle", null)
			var _t265 = J.mc_includes(J.fcall(cdx_8, ["kits"]), "Elder actives")
			J.fcall(ok_9, [(J.mc_includes(J.fcall(cdx_8, ["kits"]), "Specializations") if (_t265 is Array or _t265 is Dictionary or (_t265 and _t265 == _t265)) else _t265), "the Codex kits page"])
			J.fcall(ok_9, [J.mc_includes(J.fcall(cdx_8, ["roles"]), "Hexer"), "the Codex roles page"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "actives", 500.0)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var _f266 = func(r_12 = null):
				return J.fcall(mkMinion_9, [{"lvl": 30.0, "role": r_12, "stage": 4.0}])
			J.mc_forEach(J.call_static("Object", "keys", [L_GameData.ROLES]), _f266)
			L_GamePlayer.checkTitles()
			J.fcall(ok_9, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_witch"), "witch"])
			J.fcall(ok_9, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_roles"), "roles"])
			J.fcall(ok_9, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "ar_order"), "order"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f267 = func(s_8 = null):
				return J.fcall(ok_9, [(not J.eq(L_UiView.trText(s_8), s_8)), s_8])
			J.mc_forEach([J.g((L_GameArmy.ACTIVES.get("hexer") if L_GameArmy.ACTIVES is Dictionary else J.g(L_GameArmy.ACTIVES, "hexer")), "desc"), J.g((L_GameArmy.SPECS.get("cleaver") if L_GameArmy.SPECS is Dictionary else J.g(L_GameArmy.SPECS, "cleaver")), "desc"), J.mcall((L_GameSkillsMarket.MARK.get("augur") if L_GameSkillsMarket.MARK is Dictionary else J.g(L_GameSkillsMarket.MARK, "augur")), "desc", [1.0]), J.g((L_GameData.ROLES.get("hexer") if L_GameData.ROLES is Dictionary else J.g(L_GameData.ROLES, "hexer")), "text"), "Active: Doom"], _f267)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_9, ["Hexer, actives and specs: the Army tab, the battle bar, the Codex, titles and Turkish", _f262])
	J.fcall(_f228, [])
	var _f268 = func():
		var _d269 = J.g(J.builtin("window"), "LOTD_T")
		var test_10 = (_d269.get("test") if _d269 is Dictionary else J.g(_d269, "test"))
		var ok_10 = (_d269.get("ok") if _d269 is Dictionary else J.g(_d269, "ok"))
		var eq_10 = (_d269.get("eq") if _d269 is Dictionary else J.g(_d269, "eq"))
		var fix_9 = (_d269.get("fix") if _d269 is Dictionary else J.g(_d269, "fix"))
		var fresh_8 = (_d269.get("fresh") if _d269 is Dictionary else J.g(_d269, "fresh"))
		var corpse_7 = (_d269.get("corpse") if _d269 is Dictionary else J.g(_d269, "corpse"))
		var raiseScene_7 = (_d269.get("raiseScene") if _d269 is Dictionary else J.g(_d269, "raiseScene"))
		var mkMinion_10 = (_d269.get("mkMinion") if _d269 is Dictionary else J.g(_d269, "mkMinion"))
		var renderAll_10 = (_d269.get("renderAll") if _d269 is Dictionary else J.g(_d269, "renderAll"))
		var invariants_6 = (_d269.get("invariants") if _d269 is Dictionary else J.g(_d269, "invariants"))
		var canon_5 = (_d269.get("canon") if _d269 is Dictionary else J.g(_d269, "canon"))
		var _f270 = func(s_9 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs271 = J.exc_save()
			var _rv272 = L_UiView.trText(s_9)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv272
		var tr_ = _f270
		var _f273 = func(o_10 = null):
			return J.fcall(mkMinion_10, [J.call_static("Object", "assign", [{"stage": 2.0, "lvl": 20.0, "traits": ["vicious", "thick"], "marks": ["marksman"]}, o_10])])
		var elder = _f273
		var _f274 = func():
			var c_25 = J.fcall(corpse_7, [])
			J.fcall(raiseScene_7, [[c_25], 30.0])
			J.fcall(fix_9, [0.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			L_GameRuns.tryRaise((c_25.get("id") if c_25 is Dictionary else J.g(c_25, "id")))
			return J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))
		var raise = _f274
		var _f275 = func():
			J.fcall(fresh_8, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {}
			else: J.sk(L_GameData.S, "lines", {})
			L_GamePhasesTown.memorialize(J.fcall(mkMinion_10, [{"stage": 1.0}]))
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 0.0, "Greater is too young"])
			var m_38 = J.fcall(elder, [])
			L_GamePhasesTown.memorialize(m_38)
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 1.0])
			var a_34 = J.gi(L_GameLines.lineOf("Tunnel Rat"), 0.0)
			J.fcall(eq_10, [(a_34.get("n") if a_34 is Dictionary else J.g(a_34, "n")), (m_38.get("nick") if m_38 is Dictionary else J.g(m_38, "nick"))])
			J.fcall(eq_10, [(a_34.get("t") if a_34 is Dictionary else J.g(a_34, "t")), "thick", "its latest trait"])
			J.fcall(eq_10, [(a_34.get("mk") if a_34 is Dictionary else J.g(a_34, "mk")), "marksman"])
			L_GamePhasesTown.memorialize(J.fcall(elder, [{"thrall": 1.0}]))
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 1.0, "no thralls"])
			var i_10 = 0.0
			var _first276 = true
			while true:
				if not _first276:
					i_10 = J.n(i_10) + 1.0
					pass
				_first276 = false
				if not (J.lt(i_10, 10.0)):
					break
				L_GamePhasesTown.memorialize(J.fcall(elder, []))
				pass
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 8.0])
			J.fcall(eq_10, [J.length_(L_GameLines.lineOf("Tunnel Rat")), 8.0])
			J.fcall(eq_10, [J.ge(L_GamePlayer.T_("dynasty"), 1.0), true])
			L_GameLines.LINES_ON = false
			L_GamePhasesTown.memorialize(J.fcall(elder, [{"kind": "Grave Beetle", "name": "Grave Beetle"}]))
			J.fcall(eq_10, [L_GameLines.lineN("Grave Beetle"), 0.0, "off"])
			L_GameLines.LINES_ON = true
			J.fcall(ok_10, [J.mc_includes(L_GameLines.lineTxt("Tunnel Rat"), "+15%")])
		J.fcall(test_10, ["Lines: an Elder that falls joins its kind's line; a younger one or a thrall does not; the cap is 8", _f275])
		var _f277 = func():
			J.fcall(fresh_8, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {"Tunnel Rat": [{"n": "A", "d": 1.0, "st": 2.0, "t": "thick"}]}
			else: J.sk(L_GameData.S, "lines", {"Tunnel Rat": [{"n": "A", "d": 1.0, "st": 2.0, "t": "thick"}]})
			var m_39 = J.fcall(raise, [])
			J.fcall(eq_10, [(m_39.get("lin") if m_39 is Dictionary else J.g(m_39, "lin")), 1.0])
			J.fcall(eq_10, [L_GameLines.lineK(m_39), 0.03])
			var hp_2 = (m_39.get("maxHp") if m_39 is Dictionary else J.g(m_39, "maxHp"))
			J.del(m_39, "lin")
			L_GamePlayer.syncMinion(m_39)
			J.fcall(ok_10, [J.lt((m_39.get("maxHp") if m_39 is Dictionary else J.g(m_39, "maxHp")), hp_2), "the line adds HP"])
			var _f278 = func(i_11 = null):
				return {"n": ("A" + J.s(i_11)), "d": 1.0, "st": 2.0, "t": "thick"}
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {"Tunnel Rat": J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0], _f278)}
			else: J.sk(L_GameData.S, "lines", {"Tunnel Rat": J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0], _f278)})
			m_39 = J.fcall(raise, [])
			J.fcall(eq_10, [(m_39.get("lin") if m_39 is Dictionary else J.g(m_39, "lin")), 5.0])
			J.fcall(ok_10, [J.mc_includes((m_39.get("traits") if m_39 is Dictionary else J.g(m_39, "traits")), "thick"), "sure from 5"])
			J.fcall(eq_10, [(m_39.get("lvl") if m_39 is Dictionary else J.g(m_39, "lvl")), 2.0, "a level higher (the body was 1)"])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {}
			else: J.sk(L_GameData.S, "lines", {})
			m_39 = J.fcall(raise, [])
			J.fcall(ok_10, [((m_39.get("lin") if m_39 is Dictionary else J.g(m_39, "lin")) == null), "no line, nothing"])
		J.fcall(test_10, ["Inheritance: +3% a step to +15%, an ancestor's trait from 2 (sure from 5), a level more from 5", _f277])
		var _f279 = func():
			J.fcall(fresh_8, [30.0])
			var m_40 = J.fcall(mkMinion_10, [{"lin": 8.0, "lvl": 1.0, "lvl0": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {"Tunnel Rat": [{"n": "A", "d": 1.0, "st": 2.0, "mk": "volley"}]}
			else: J.sk(L_GameData.S, "lines", {"Tunnel Rat": [{"n": "A", "d": 1.0, "st": 2.0, "mk": "volley"}]})
			if m_40 is Dictionary: m_40["lvl"] = 12.0
			else: J.sk(m_40, "lvl", 12.0)
			L_GameSkillsMarket.checkEvolve(m_40)
			J.fcall(eq_10, [(m_40.get("stage") if m_40 is Dictionary else J.g(m_40, "stage")), 2.0])
			J.fcall(eq_10, [J.fcall(canon_5, [(m_40.get("marks") if m_40 is Dictionary else J.g(m_40, "marks"))]), J.fcall(canon_5, [["volley"]])])
			J.fcall(fresh_8, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {}
			else: J.sk(L_GameData.S, "lines", {})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": 0.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": 0.0}]))
			var e_12 = J.fcall(elder, [])
			J.fcall(ok_10, [(not J.t(L_GameLines.retire((e_12.get("uid") if e_12 is Dictionary else J.g(e_12, "uid"))))), "needs the Yard"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "yard", 1.0)
			J.fcall(ok_10, [(not J.t(L_GameLines.retire(J.g(J.fcall(mkMinion_10, [{"stage": 1.0}]), "uid")))), "Elder or older"])
			J.fcall(ok_10, [L_GameLines.retire((e_12.get("uid") if e_12 is Dictionary else J.g(e_12, "uid")))])
			J.fcall(ok_10, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), e_12))])
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 2.0, "counts twice"])
			J.fcall(eq_10, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "nick"), (e_12.get("nick") if e_12 is Dictionary else J.g(e_12, "nick"))])
			J.fcall(eq_10, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "hs"), 1.0])
			J.fcall(ok_10, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "ret")])
			J.fcall(eq_10, [L_GamePlayer.T_("retired"), 1.0])
			var f_4 = J.fcall(elder, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = "yard"
			else: J.sk(L_UiIcons.ui, "bsel", "yard")
			var h_18 = J.fcall(renderAll_10, ["yard retire"])
			J.fcall(ok_10, [J.mc_includes(h_18, "data-a=\"retire\"")])
			J.mcall(L_UiInput.ACTIONS, "retire", [J.s((f_4.get("uid") if f_4 is Dictionary else J.g(f_4, "uid")))])
			J.fcall(ok_10, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), f_4), "two presses"])
			J.mcall(L_UiInput.ACTIONS, "retire", [J.s((f_4.get("uid") if f_4 is Dictionary else J.g(f_4, "uid")))])
			J.fcall(ok_10, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), f_4))])
			J.fcall(eq_10, [L_GameLines.lineN("Tunnel Rat"), 4.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
			else: J.sk(L_UiIcons.ui, "tab", "bes")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bes"] = "Tunnel Rat"
			else: J.sk(L_UiIcons.ui, "bes", "Tunnel Rat")
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 30.0}
			else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 30.0})
			h_18 = J.fcall(renderAll_10, ["bestiary line"])
			J.fcall(ok_10, [J.mc_includes(h_18, "Line of Tunnel Rat")])
			var c_26 = J.fcall(corpse_7, [])
			J.fcall(raiseScene_7, [[c_26], 30.0])
			h_18 = J.fcall(renderAll_10, ["raise card line"])
			J.fcall(ok_10, [J.mc_includes(h_18, "Line of Tunnel Rat")])
			var _t280 = J.mc_includes(LT_GameTests.shown(L_UiCodex.linesCxHTML()), "Bloodlines")
			J.fcall(ok_10, [(J.mc_includes(LT_GameTests.shown(L_UiCodex.linesCxHTML()), "Tunnel Rat") if (_t280 is Array or _t280 is Dictionary or (_t280 and _t280 == _t280)) else _t280)])
			for x_15 in J.iter(["Bloodlines", "Retirement", "Dynasty", "Honorable Discharge", L_GameLines.lineTxt("Tunnel Rat"), "Retire"]):
				J.fcall(ok_10, [(not J.eq(J.fcall(tr_, [x_15]), x_15)), ("Turkish: " + J.s(x_15))])
				pass
			J.fcall(invariants_6, [])
		J.fcall(test_10, ["A line of 8 gives the Elder mark without a choice; retirement at the Charnel Yard counts twice and carves a headstone", _f279])
		var _f281 = func():
			J.fcall(fresh_8, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {}
			else: J.sk(L_GameData.S, "lines", {})
			L_GamePhasesTown.memorialize(J.fcall(elder, []))
			var m_41 = J.fcall(elder, [{"lin": 3.0}])
			var j_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			L_GamePlayer.normalizeSave(j_1)
			J.fcall(eq_10, [J.fcall(canon_5, [(j_1.get("lines") if j_1 is Dictionary else J.g(j_1, "lines"))]), J.fcall(canon_5, [(L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))])])
			var _f282 = func(x_16 = null):
				return J.eq((x_16.get("uid") if x_16 is Dictionary else J.g(x_16, "uid")), (m_41.get("uid") if m_41 is Dictionary else J.g(m_41, "uid")))
			J.fcall(eq_10, [J.g(J.mc_find((j_1.get("army") if j_1 is Dictionary else J.g(j_1, "army")), _f282), "lin"), 3.0])
			var b_22 = {"army": [{"lin": "x"}, {"lin": 20.0}], "reserve": [], "lines": {"Tunnel Rat": [{"n": "A", "t": "nope", "mk": "nope", "dbl": 1.0}, {"x": 1.0}, 5.0], "Empty": []}}
			L_GameLines.lineFix(b_22)
			J.fcall(eq_10, [J.fcall(canon_5, [(b_22.get("lines") if b_22 is Dictionary else J.g(b_22, "lines"))]), J.fcall(canon_5, [{"Tunnel Rat": [{"n": "A", "d": 0.0, "st": 0.0, "dbl": 1.0}]}])])
			J.fcall(ok_10, [(not J.has_key(J.gi((b_22.get("army") if b_22 is Dictionary else J.g(b_22, "army")), 0.0), "lin"))])
			J.fcall(eq_10, [J.g(J.gi((b_22.get("army") if b_22 is Dictionary else J.g(b_22, "army")), 1.0), "lin"), 8.0])
			var c_27 = {"army": [], "reserve": []}
			L_GameLines.lineFix(c_27)
			J.fcall(ok_10, [(not J.has_key(c_27, "lines"))])
		J.fcall(test_10, ["Save: lines and m.lin survive and are cleaned; nothing is added to an old save", _f281])
	J.fcall(_f268, [])
	var _f283 = func():
		var _d284 = J.g(J.builtin("window"), "LOTD_T")
		var test_11 = (_d284.get("test") if _d284 is Dictionary else J.g(_d284, "test"))
		var ok_11 = (_d284.get("ok") if _d284 is Dictionary else J.g(_d284, "ok"))
		var eq_11 = (_d284.get("eq") if _d284 is Dictionary else J.g(_d284, "eq"))
		var fresh_9 = (_d284.get("fresh") if _d284 is Dictionary else J.g(_d284, "fresh"))
		var mkMinion_11 = (_d284.get("mkMinion") if _d284 is Dictionary else J.g(_d284, "mkMinion"))
		var corpse_8 = (_d284.get("corpse") if _d284 is Dictionary else J.g(_d284, "corpse"))
		var raiseScene_8 = (_d284.get("raiseScene") if _d284 is Dictionary else J.g(_d284, "raiseScene"))
		var fix_10 = (_d284.get("fix") if _d284 is Dictionary else J.g(_d284, "fix"))
		var canon_6 = (_d284.get("canon") if _d284 is Dictionary else J.g(_d284, "canon"))
		var _f285 = func(s_10 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs286 = J.exc_save()
			var _rv287 = L_UiView.trText(s_10)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv287
		var tr_1 = _f285
		var _f288 = func(m_42 = null):
			var _f289 = func(e_13 = null):
				return (e_13[1] if e_13 is Array and e_13.size() > 1 else J.gi(e_13, 1.0))
			return J.mc_map(((m_42.get("sty") if m_42 is Dictionary else J.g(m_42, "sty")) if J.t((m_42.get("sty") if m_42 is Dictionary else J.g(m_42, "sty"))) else []), _f289)
		var codes = _f288
		var _f290 = func(k_16 = null, n_12 = null, o_11 = null):
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = ((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {})
			else: J.sk(L_GameData.S, "lines", ((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {}))
			J.si((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), k_16, [])
			var i_12 = 0.0
			var _first291 = true
			while true:
				if not _first291:
					i_12 = J.n(i_12) + 1.0
					pass
				_first291 = false
				if not (J.lt(i_12, n_12)):
					break
				J.mc_push(J.gi((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), k_16), J.call_static("Object", "assign", [{"n": ("Anc" + J.s(i_12)), "d": 1.0, "st": 2.0}, (o_11 if (o_11 is Array or o_11 is Dictionary or (o_11 and o_11 == o_11)) else {})]))
				pass
		var line = _f290
		var _f292 = func():
			J.fcall(fresh_9, [20.0])
			var c_28 = J.fcall(corpse_8, [{"cd": "rot"}])
			var r_13 = J.fcall(raiseScene_8, [[c_28], 200.0])
			if r_13 is Dictionary: r_13["di"] = 1.0
			else: J.sk(r_13, "di", 1.0)
			J.fcall(fix_10, [0.0])
			L_GameRuns.tryRaise((c_28.get("id") if c_28 is Dictionary else J.g(c_28, "id")))
			var m_43 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))
			J.fcall(eq_11, [J.mc_join(J.fcall(codes, [m_43])), "rs"])
			J.fcall(eq_11, [J.gi(J.gi((m_43.get("sty") if m_43 is Dictionary else J.g(m_43, "sty")), 0.0), 2.0), 1.0])
			J.fcall(eq_11, [J.gi(J.gi((m_43.get("sty") if m_43 is Dictionary else J.g(m_43, "sty")), 0.0), 3.0), "rot"])
			J.fcall(ok_11, [J.mc_test(_RE66, L_GameStory.stLine(J.gi((m_43.get("sty") if m_43 is Dictionary else J.g(m_43, "sty")), 0.0)))])
			var u_1 = J.fcall(corpse_8, [{"cd": "undone"}])
			J.fcall(raiseScene_8, [[u_1], 200.0])
			J.fcall(fix_10, [0.0])
			L_GameRuns.tryRaise((u_1.get("id") if u_1 is Dictionary else J.g(u_1, "id")))
			J.fcall(eq_11, [J.mc_join(J.fcall(codes, [J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))])), "ru"])
			var v_7 = J.fcall(corpse_8, [{"recl": 1.0}])
			J.fcall(raiseScene_8, [[v_7], 200.0])
			J.fcall(fix_10, [0.0])
			L_GameRuns.tryRaise((v_7.get("id") if v_7 is Dictionary else J.g(v_7, "id")))
			J.fcall(eq_11, [J.mc_join(J.fcall(codes, [J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))])), "rr"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameMap.mapSt()
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 1.0, "hf": 1.0, "af": 1.0, "boss": false, "elite": false}, "s": "cr"}])
			J.fcall(fix_10, [0.0])
			var n0 = (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))
			L_GameMap.siteRaise(0.0)
			var _f293 = func(x_17 = null):
				return J.eq(J.gi(J.fcall(codes, [x_17]), 0.0), "rv")
			var got = J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f293)
			J.fcall(ok_11, [J.gt((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))), n0)])
			J.fcall(eq_11, [(float(got.size()) if got is Array else J.length_(got)), 1.0])
			J.fcall(eq_11, [J.gi(J.gi(J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "sty"), 0.0), 2.0), "cr"])
			J.fcall(eq_11, [L_GameStory.ST_FROM, null])
			var _o294 = L_GameData.S
			var _t295 = J.n((_o294.get("uid") if _o294 is Dictionary else J.g(_o294, "uid")))
			if _o294 is Dictionary: _o294["uid"] = _t295 + 1.0
			else: J.sk(_o294, "uid", _t295 + 1.0)
			var w_3 = {"uid": (_t295 + 1.0), "nick": "Work", "traits": [], "cons": {}}
			L_GameStory.stAdd(w_3, "rs", "ws")
			J.fcall(eq_11, [L_GameStory.stLine(J.gi((w_3.get("sty") if w_3 is Dictionary else J.g(w_3, "sty")), 0.0)), "Built in the Workshop"])
			J.fcall(ok_11, [(not J.t(L_GameStory.stAdd({"uid": 1.0, "thrall": true, "nick": "T"}, "rs", 0.0))), "a thrall keeps no story"])
			J.fcall(fix_10, [null])
		J.fcall(test_11, ["Story: each creation path writes one origin entry with the right code", _f292])
		var _f296 = func():
			var _f297 = func():
				J.fcall(fresh_9, [30.0])
				var m_44 = J.fcall(mkMinion_11, [{"lvl": 30.0, "lvl0": 1.0}])
				L_GameSkillsMarket.checkEvolve(m_44)
				var _f298 = func(c_29 = null):
					return (c_29 is String and c_29 == "ev")
				J.fcall(ok_11, [(J.length_(J.mc_filter(J.fcall(codes, [m_44]), _f298)) >= 2.0), "stages"])
				var _f299 = func(e_14 = null):
					return J.eq((e_14[1] if e_14 is Array and e_14.size() > 1 else J.gi(e_14, 1.0)), "ev")
				J.fcall(ok_11, [J.mc_test(_RE67, L_GameStory.stLine(J.mc_find((m_44.get("sty") if m_44 is Dictionary else J.g(m_44, "sty")), _f299)))])
				var k_17 = J.gi(L_GameSkillsMarket.markOpts(m_44), 0.0)
				if (k_17 is Array or k_17 is Dictionary or (k_17 and k_17 == k_17)):
					L_GameSkillsMarket.chooseMark((m_44.get("uid") if m_44 is Dictionary else J.g(m_44, "uid")), k_17)
					J.fcall(ok_11, [J.mc_includes(J.fcall(codes, [m_44]), "mk")])
					pass
				var i_13 = 1.0
				var _first300 = true
				while true:
					if not _first300:
						i_13 = J.n(i_13) + 1.0
						pass
					_first300 = false
					if not (J.le(i_13, 20.0)):
						break
					L_GameStory.stMilestone(m_44, "cr", "robbers")
					pass
				var _f301 = func(e_15 = null):
					return J.eq((e_15[1] if e_15 is Array and e_15.size() > 1 else J.gi(e_15, 1.0)), "cr")
				var _f302 = func(e_16 = null):
					return (e_16[2] if e_16 is Array and e_16.size() > 2 else J.gi(e_16, 2.0))
				J.fcall(eq_11, [J.mc_join(J.mc_map(J.mc_filter((m_44.get("sty") if m_44 is Dictionary else J.g(m_44, "sty")), _f301), _f302)), "1,5,10,20"])
				J.fcall(eq_11, [J.g((m_44.get("styC") if m_44 is Dictionary else J.g(m_44, "styC")), "cr"), 20.0])
				var _f303 = func(e_17 = null):
					return (J.eq((e_17[2] if e_17 is Array and e_17.size() > 2 else J.gi(e_17, 2.0)), 10.0) if J.t(J.eq((e_17[1] if e_17 is Array and e_17.size() > 1 else J.gi(e_17, 1.0)), "cr")) else J.eq((e_17[1] if e_17 is Array and e_17.size() > 1 else J.gi(e_17, 1.0)), "cr"))
				J.fcall(ok_11, [J.mc_test(_RE68, L_GameStory.stLine(J.mc_find((m_44.get("sty") if m_44 is Dictionary else J.g(m_44, "sty")), _f303)))])
				if m_44 is Dictionary: m_44["kills"] = 99.0
				else: J.sk(m_44, "kills", 99.0)
				L_GameStory.stKill(m_44, "cr", 1.0)
				J.fcall(eq_11, [(m_44.get("kills") if m_44 is Dictionary else J.g(m_44, "kills")), 100.0])
				J.fcall(ok_11, [(m_44.get("nl") if m_44 is Dictionary else J.g(m_44, "nl")), "a name line from the crypt"])
				J.fcall(ok_11, [J.mc_includes(J.fcall(codes, [m_44]), "nm")])
				L_GameStory.STORY_ON = false
				var n_13 = J.length_((m_44.get("sty") if m_44 is Dictionary else J.g(m_44, "sty")))
				L_GameStory.stAdd(m_44, "bd", "X")
				L_GameStory.stKill(m_44, "cr", 5.0)
				J.fcall(eq_11, [J.length_((m_44.get("sty") if m_44 is Dictionary else J.g(m_44, "sty"))), n_13])
				J.fcall(eq_11, [(m_44.get("kills") if m_44 is Dictionary else J.g(m_44, "kills")), 100.0])
				L_GameStory.STORY_ON = true
			var _f304 = func():
				J.fcall(fresh_9, [10.0])
				var m_45 = J.fcall(mkMinion_11, [{}])
				L_GameStory.stAdd(m_45, "rs", 0.0)
				L_GameStory.stAdd(m_45, "ev", 1.0)
				L_GameStory.stAdd(m_45, "nm", 100.0)
				var i_14 = 0.0
				var _first305 = true
				while true:
					if not _first305:
						i_14 = J.n(i_14) + 1.0
						pass
					_first305 = false
					if not (J.lt(i_14, 30.0)):
						break
					L_GameStory.stAdd(m_45, "bd", ("B" + J.s(i_14)))
					pass
				L_GameStory.stAdd(m_45, "fl", "Pale Herald", 2.0)
				J.fcall(eq_11, [J.length_((m_45.get("sty") if m_45 is Dictionary else J.g(m_45, "sty"))), L_GameStory.ST_MAX])
				var _f306 = func(c_30 = null):
					return J.mc_includes(J.fcall(codes, [m_45]), c_30)
				J.fcall(ok_11, [J.mc_every(["rs", "ev", "nm", "fl"], _f306)])
				J.fcall(eq_11, [(m_45.get("styN") if m_45 is Dictionary else J.g(m_45, "styN")), 10.0])
				J.fcall(eq_11, [J.gi(J.gi((m_45.get("sty") if m_45 is Dictionary else J.g(m_45, "sty")), (J.length_((m_45.get("sty") if m_45 is Dictionary else J.g(m_45, "sty"))) - 1.0)), 1.0), "fl"])
				J.fcall(eq_11, [L_GameStory.stLine(J.gi((m_45.get("sty") if m_45 is Dictionary else J.g(m_45, "sty")), (J.length_((m_45.get("sty") if m_45 is Dictionary else J.g(m_45, "sty"))) - 1.0))), (("Fell in the " + J.s(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "name"))) + " to Pale Herald")])
			var _f307 = func():
				J.fcall(fresh_9, [20.0])
				J.fcall(line, ["Tunnel Rat", 3.0])
				var m_46 = J.fcall(mkMinion_11, [{"stage": 2.0}])
				var i_15 = 0.0
				var _first308 = true
				while true:
					if not _first308:
						i_15 = J.n(i_15) + 1.0
						pass
					_first308 = false
					if not (J.lt(i_15, 8.0)):
						break
					L_GameStory.stAdd(m_46, "bd", ("B" + J.s(i_15)))
					pass
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"dby": {J.key((m_46.get("uid") if m_46 is Dictionary else J.g(m_46, "uid"))): "Pale Herald"}, "di": 1.0, "log": []}
				else: J.sk(L_GameData.S, "run", {"dby": {J.key((m_46.get("uid") if m_46 is Dictionary else J.g(m_46, "uid"))): "Pale Herald"}, "di": 1.0, "log": []})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				var e_18 = L_GamePhasesTown.memorialize(m_46, {"g": 1.0})
				J.fcall(eq_11, [J.length_((e_18.get("st5") if e_18 is Dictionary else J.g(e_18, "st5"))), 5.0])
				J.fcall(eq_11, [J.gi(J.gi((e_18.get("st5") if e_18 is Dictionary else J.g(e_18, "st5")), 4.0), 1.0), "fl"])
				J.fcall(eq_11, [J.gi(J.gi((e_18.get("st5") if e_18 is Dictionary else J.g(e_18, "st5")), 4.0), 2.0), "Pale Herald"])
				J.fcall(ok_11, [J.ge((e_18.get("ln") if e_18 is Dictionary else J.g(e_18, "ln")), 3.0)])
				J.fcall(eq_11, [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "stF"), 0.0), (m_46.get("nick") if m_46 is Dictionary else J.g(m_46, "nick"))])
				J.fcall(ok_11, [J.mc_test(_RE69, L_GameStory.stFellHTML((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))])
				J.fcall(ok_11, [J.mc_test(_RE70, L_GameStory.stHeadHTML(e_18))])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				var y_1 = J.fcall(mkMinion_11, [{"stage": 2.0, "nick": "Yard"}])
				var e2_2 = L_GamePhasesTown.memorialize(y_1, {"ret": 1.0})
				J.fcall(eq_11, [J.gi(J.gi((e2_2.get("st5") if e2_2 is Dictionary else J.g(e2_2, "st5")), (J.length_((e2_2.get("st5") if e2_2 is Dictionary else J.g(e2_2, "st5"))) - 1.0)), 1.0), "rt"])
			return J.fcall(J.get_global("steps"), [["the writers add their entries; milestones at 1, 5, 10, 20", _f297], ["folding keeps the origin, stages, the name line and the fall; styN counts the rest", _f304], ["a headstone keeps five entries and its line; a retired minion gets rt", _f307]])
		J.fcall(test_11, ["Story: the writers add their entries; milestones at 1, 5, 10, 20; folding keeps the origin, stages, the name line and the fall; styN counts the rest (and 1 more)", _f296])
		var _f309 = func():
			var p_4 = [null]
			var m_47 = [null]
			var u_2 = [null]
			var a_35 = [null]
			var ap = [null]
			var k_18 = [null]
			var n0_1 = [null]
			var near_6 = [null]
			var _fn310 = func(a_36 = null, b_23 = null):
				J.fcall(ok_11, [(J.m_abs((J.n(a_36) - J.n(b_23))) < 1.0e-9), ((J.s(a_36) + " vs ") + J.s(b_23))])
			near_6[0] = _fn310
			J.fcall(fresh_9, [30.0])
			p_4[0] = {"c": {"name": "Tunnel Rat", "base": "Tunnel Rat"}, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}
			J.fcall(line, ["Tunnel Rat", 2.0])
			J.fcall(eq_11, [L_GameStory.stGardenDay(p_4[0]), 0.0])
			J.fcall(line, ["Tunnel Rat", 3.0])
			J.fcall(eq_11, [L_GameStory.stGardenDay(p_4[0]), 1.0])
			m_47[0] = J.fcall(mkMinion_11, [{}])
			J.fcall(line, ["Tunnel Rat", 4.0, {"t": "venom"}])
			J.fcall(eq_11, [J.g(L_GameStory.stPitTr({"tr": ""}, m_47[0]), "tr"), ""])
			J.fcall(line, ["Tunnel Rat", 5.0, {"t": "venom"}])
			u_2[0] = L_GameStory.stPitTr({"tr": ""}, m_47[0])
			J.fcall(eq_11, [J.g(u_2[0], "tr"), "venom"])
			J.fcall(eq_11, [J.g(u_2[0], "trK"), L_GameStory.ST_LINE_PIT_K])
			J.fcall(eq_11, [J.g(L_GameStory.stPitTr({"tr": "stalwart"}, m_47[0]), "tr"), "stalwart", "its own trait first"])
			a_35[0] = J.fcall(mkMinion_11, [{"nick": "Kin2"}])
			J.fcall(eq_11, [L_GameStory.stFamK([m_47[0]], m_47[0]), 1.0])
			J.fcall(near_6[0], [L_GameStory.stFamK([m_47[0], a_35[0]], m_47[0]), J.add(1.0, L_GameStory.ST_LINE_CRYPT)])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {}
			else: J.sk(L_GameData.S, "lines", {})
			J.fcall(eq_11, [L_GameStory.stFamK([m_47[0], a_35[0]], m_47[0]), 1.0, "no line, no family"])
			ap[0] = {"n": "Ilse", "loy": 50.0, "army": []}
			J.fcall(line, ["Tunnel Rat", 4.0])
			L_GameStory.stApprGive(ap[0], m_47[0])
			J.fcall(eq_11, [J.g(ap[0], "loy"), 50.0])
			J.fcall(line, ["Tunnel Rat", 5.0])
			L_GameStory.stApprGive(ap[0], m_47[0])
			J.fcall(eq_11, [J.g(ap[0], "loy"), J.add(50.0, L_GameStory.ST_LINE_APPR_LOY)])
			L_GameStory.stApprGive(ap[0], m_47[0])
			J.fcall(eq_11, [J.g(ap[0], "loy"), J.add(50.0, L_GameStory.ST_LINE_APPR_LOY), "once"])
			if L_GameData.S is Dictionary: L_GameData.S["lines"] = {"Tunnel Rat": [{"n": "Bones", "d": 1.0, "st": 2.0}]}
			else: J.sk(L_GameData.S, "lines", {"Tunnel Rat": [{"n": "Bones", "d": 1.0, "st": 2.0}]})
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Bones", "kind": "Tunnel Rat", "name": "Tunnel Rat", "st": 2.0, "tr": [], "day": 1.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Bones", "kind": "Tunnel Rat", "name": "Tunnel Rat", "st": 2.0, "tr": [], "day": 1.0}])
			k_18[0] = J.fcall(mkMinion_11, [{"nick": "Killer"}])
			n0_1[0] = L_GameLines.lineN("Tunnel Rat")
			L_GameStory.stAvenged({"name": "Ashmouth", "v": [{"n": "Bones", "d": 1.0}]}, k_18[0])
			J.fcall(eq_11, [L_GameLines.lineN("Tunnel Rat"), J.add(n0_1[0], 1.0), "the victim counts twice"])
			J.fcall(ok_11, [J.mc_includes(J.fcall(codes, [k_18[0]]), "na")])
			J.fcall(line, ["Tunnel Rat", 3.0, {"t": "venom"}])
			J.fcall(ok_11, [J.mc_test(_RE71, L_GameStory.lineBestTxt("Tunnel Rat"))])
		J.fcall(test_11, ["Story: each bloodline link fires at its threshold and not below", _f309])
		var _f311 = func():
			var _f312 = func():
				J.fcall(fresh_9, [20.0])
				var m_48 = J.fcall(mkMinion_11, [{}])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 0.0, "log": []}
				else: J.sk(L_GameData.S, "run", {"siege": 0.0, "log": []})
				L_GameArmy.minionKill(m_48, {})
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", 1.0)
				L_GameArmy.minionKill(m_48, {})
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				L_GameStory.stKill(m_48, "cr", 3.0)
				L_GameStory.stKill(m_48, "ex", 2.0)
				var res = {"won": true, "mine": [{"n": (m_48.get("nick") if m_48 is Dictionary else J.g(m_48, "nick")), "uid": (m_48.get("uid") if m_48 is Dictionary else J.g(m_48, "uid"))}], "foes": [{"n": "F1"}, {"n": "F2"}, {"n": "F3"}], "log": [[1.0, (m_48.get("nick") if m_48 is Dictionary else J.g(m_48, "nick")), "hits", "F1", 9.0], [1.0, "F1", "falls"], [2.0, (m_48.get("nick") if m_48 is Dictionary else J.g(m_48, "nick")), "crits", "F2", 9.0], [2.0, "F2", "falls"], [3.0, (m_48.get("nick") if m_48 is Dictionary else J.g(m_48, "nick")), "hits", "F3", 9.0], [3.0, "F3", "falls"]]}
				L_GameStory.stPitAfter({"k": "ladder", "i": 0.0}, res, [(m_48.get("uid") if m_48 is Dictionary else J.g(m_48, "uid"))])
				J.fcall(eq_11, [J.g((m_48.get("kl") if m_48 is Dictionary else J.g(m_48, "kl")), "pit"), 2.0, "three kills, half rounded"])
				J.fcall(eq_11, [J.fcall(canon_6, [(m_48.get("kl") if m_48 is Dictionary else J.g(m_48, "kl"))]), J.fcall(canon_6, [{"g": 1.0, "sg": 1.0, "cr": 3.0, "ex": 2.0, "pit": 2.0}])])
				J.fcall(eq_11, [(m_48.get("kills") if m_48 is Dictionary else J.g(m_48, "kills")), L_GameStory.stKlSum(m_48)])
				J.fcall(ok_11, [J.mc_includes(J.fcall(codes, [m_48]), "pw")])
				var _f313 = func(e_19 = null):
					return J.eq((e_19[1] if e_19 is Array and e_19.size() > 1 else J.gi(e_19, 1.0)), "pw")
				J.fcall(eq_11, [J.gi(J.mc_find((m_48.get("sty") if m_48 is Dictionary else J.g(m_48, "sty")), _f313), 2.0), J.gi((L_GamePit.PIT_CHAMPS[0] if L_GamePit.PIT_CHAMPS is Array and L_GamePit.PIT_CHAMPS.size() > 0 else J.gi(L_GamePit.PIT_CHAMPS, 0.0)), 0.0)])
				L_GameStory.stPitAfter({"k": "ladder", "i": 1.0}, res, [(m_48.get("uid") if m_48 is Dictionary else J.g(m_48, "uid"))])
				var _f314 = func(c_31 = null):
					return (c_31 is String and c_31 == "pw")
				J.fcall(eq_11, [J.length_(J.mc_filter(J.fcall(codes, [m_48]), _f314)), 1.0, "the first win only"])
				var x_18 = {"t": {"k": "gate", "di": 1.0}, "units": [m_48, J.fcall(mkMinion_11, [{"nick": "Sq"}])], "won": 2.0}
				L_GameStory.stExpHome(x_18)
				J.fcall(eq_11, [J.g((m_48.get("kl") if m_48 is Dictionary else J.g(m_48, "kl")), "ex"), (2.0 + 3.0)])
				J.fcall(ok_11, [J.mc_includes(J.fcall(codes, [m_48]), "ex")])
			var _f315 = func():
				J.fcall(fresh_9, [20.0])
				var m_49 = J.fcall(mkMinion_11, [{}])
				var _f316 = func(x_19 = null):
					return (not J.eq(x_19, m_49))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f316)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f316))
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [m_49]
				else: J.sk(L_GameData.S, "reserve", [m_49])
				var rooms = [{"t": "hall", "tr": [], "posts": [m_49]}]
				L_GameStory.stCryptNight({"won": true, "ks": {J.key((m_49.get("uid") if m_49 is Dictionary else J.g(m_49, "uid"))): 4.0}}, rooms, "robbers")
				J.fcall(eq_11, [J.g((m_49.get("kl") if m_49 is Dictionary else J.g(m_49, "kl")), "cr"), 4.0])
				J.fcall(eq_11, [J.g((m_49.get("styC") if m_49 is Dictionary else J.g(m_49, "styC")), "cr"), 1.0])
				var _f317 = func(e_20 = null):
					return J.eq((e_20[1] if e_20 is Array and e_20.size() > 1 else J.gi(e_20, 1.0)), "cr")
				J.fcall(ok_11, [J.mc_test(_RE72, L_GameStory.stLine(J.mc_find((m_49.get("sty") if m_49 is Dictionary else J.g(m_49, "sty")), _f317)))])
				var party = [{"n": "A", "role": "striker", "hp": 1.0, "maxHp": 1.0, "atk": 1.0, "side": "f"}]
				var out = L_GameCrypt.crSim([{"t": "hall", "tr": [], "posts": [m_49]}], party, false, 7.0)
				J.fcall(ok_11, [(out.get("won") if out is Dictionary else J.g(out, "won"))])
				J.fcall(eq_11, [J.gi((out.get("ks") if out is Dictionary else J.g(out, "ks")), (m_49.get("uid") if m_49 is Dictionary else J.g(m_49, "uid"))), 1.0, "the post that dealt the blow"])
				var g_11 = J.fcall(mkMinion_11, [{}])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "tier": 3.0}
				else: J.sk(L_GameData.S, "run", {"siege": 1.0, "tier": 3.0})
				L_GameStory.stSiegeHeld()
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var _f318 = func(e_21 = null):
					return J.eq((e_21[1] if e_21 is Array and e_21.size() > 1 else J.gi(e_21, 1.0)), "sg")
				J.fcall(eq_11, [J.gi(J.mc_find((g_11.get("sty") if g_11 is Dictionary else J.g(g_11, "sty")), _f318), 3.0), 3.0])
			return J.fcall(J.get_global("steps"), [["kills from every source, the Pit at half; m.kills equals the split's sum", _f312], ["the crypt counts each post's kills and a repelled night; the walls count a siege held", _f315]])
		J.fcall(test_11, ["Story: kills from every source, the Pit at half; m.kills equals the split's sum; the crypt counts each post's kills and a repelled night; the walls count a siege held", _f311])
		var _f319 = func():
			J.fcall(fresh_9, [30.0])
			var m_50 = J.fcall(mkMinion_11, [{"traits": ["venom"]}])
			L_GameStory.stAdd(m_50, "rs", 1.0)
			if m_50 is Dictionary: m_50["kills"] = 7.0
			else: J.sk(m_50, "kills", 7.0)
			if m_50 is Dictionary: m_50["kl"] = {"g": 5.0}
			else: J.sk(m_50, "kl", {"g": 5.0})
			var h_19 = L_GameStory.stStoryHTML(m_50)
			J.fcall(ok_11, [J.mc_test(_RE73, h_19)])
			J.fcall(ok_11, [J.mc_test(_RE74, h_19)])
			var s_11 = L_GameStory.stShapeHTML(m_50)
			for r_14 in J.iter(["Traits", "Mark", "Specialization", "Charm", "Line"]):
				J.fcall(ok_11, [J.mc_includes(s_11, (("<b>" + J.s(r_14)) + "</b>")), ("row " + J.s(r_14))])
				pass
			J.fcall(ok_11, [J.mc_test(_RE75, s_11), s_11])
			var o_12 = J.fcall(mkMinion_11, [{}])
			J.fcall(ok_11, [J.mc_test(_RE76, L_GameStory.stStoryHTML(o_12))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mdet"] = (m_50.get("uid") if m_50 is Dictionary else J.g(m_50, "uid"))
			else: J.sk(L_UiIcons.ui, "mdet", (m_50.get("uid") if m_50 is Dictionary else J.g(m_50, "uid")))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mtab"] = "story"
			else: J.sk(L_UiIcons.ui, "mtab", "story")
			J.fcall(ok_11, [J.mc_test(_RE77, L_UiScreens.minionCard(m_50, true))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mtab"] = "shape"
			else: J.sk(L_UiIcons.ui, "mtab", "shape")
			J.fcall(ok_11, [J.mc_test(_RE78, L_UiScreens.minionCard(m_50, true))])
			J.mcall(L_UiInput.ACTIONS, "mtab", ["shape"])
			J.fcall(eq_11, [(L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), null])
			J.mcall(L_UiInput.ACTIONS, "mdet", [J.s((m_50.get("uid") if m_50 is Dictionary else J.g(m_50, "uid")))])
			J.fcall(eq_11, [(L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), null])
			J.fcall(ok_11, [J.mc_test(_RE79, L_GameStory.stCodexHTML())])
			L_GameStory.STORY_ON = false
			J.fcall(ok_11, [J.mc_test(_RE80, L_GameStory.stStoryHTML(m_50))])
			L_GameStory.STORY_ON = true
		J.fcall(test_11, ["Story: the card's Story and Shaping views; an old minion's default", _f319])
		var _f320 = func():
			J.fcall(fresh_9, [30.0])
			var m_51 = J.fcall(mkMinion_11, [{}])
			L_GameStory.stAdd(m_51, "rs", 1.0, "rot")
			L_GameStory.stAdd(m_51, "fu", "<b>x</b>")
			if m_51 is Dictionary: m_51["styN"] = 3.0
			else: J.sk(m_51, "styN", 3.0)
			if m_51 is Dictionary: m_51["styC"] = {"cr": 5.0, "zz": 2.0}
			else: J.sk(m_51, "styC", {"cr": 5.0, "zz": 2.0})
			if m_51 is Dictionary: m_51["kl"] = {"g": 4.0, "pit": 2.0, "bad": 9.0}
			else: J.sk(m_51, "kl", {"g": 4.0, "pit": 2.0, "bad": 9.0})
			if m_51 is Dictionary: m_51["kills"] = 1.0
			else: J.sk(m_51, "kills", 1.0)
			J.mc_push((m_51.get("sty") if m_51 is Dictionary else J.g(m_51, "sty")), ["x", "nope"])
			var g_12 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f321 = func(x_20 = null):
				return J.eq((x_20.get("uid") if x_20 is Dictionary else J.g(x_20, "uid")), (m_51.get("uid") if m_51 is Dictionary else J.g(m_51, "uid")))
			var q_1 = J.mc_find((g_12.get("army") if g_12 is Dictionary else J.g(g_12, "army")), _f321)
			J.fcall(eq_11, [J.length_((q_1.get("sty") if q_1 is Dictionary else J.g(q_1, "sty"))), 2.0])
			J.fcall(eq_11, [J.gi(J.gi((q_1.get("sty") if q_1 is Dictionary else J.g(q_1, "sty")), 1.0), 2.0), "bx/b"])
			J.fcall(eq_11, [(q_1.get("styN") if q_1 is Dictionary else J.g(q_1, "styN")), 3.0])
			J.fcall(eq_11, [J.fcall(canon_6, [(q_1.get("styC") if q_1 is Dictionary else J.g(q_1, "styC"))]), J.fcall(canon_6, [{"cr": 5.0}])])
			J.fcall(eq_11, [J.fcall(canon_6, [(q_1.get("kl") if q_1 is Dictionary else J.g(q_1, "kl"))]), J.fcall(canon_6, [{"g": 4.0, "pit": 2.0}])])
			J.fcall(eq_11, [(q_1.get("kills") if q_1 is Dictionary else J.g(q_1, "kills")), 6.0, "at least the split"])
			var e_22 = L_GamePhasesTown.memorialize(J.fcall(mkMinion_11, [{"nick": "Gone"}]), {"g": 1.0})
			var g2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_11, [J.fcall(canon_6, [J.g(J.gi((g2.get("memorial") if g2 is Dictionary else J.g(g2, "memorial")), 0.0), "st5")]), J.fcall(canon_6, [(e_22.get("st5") if e_22 is Dictionary else J.g(e_22, "st5"))])])
			var g3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [g2])]))
			J.fcall(eq_11, [J.call_static("JSON", "stringify", [(g3.get("army") if g3 is Dictionary else J.g(g3, "army"))]), J.call_static("JSON", "stringify", [(g2.get("army") if g2 is Dictionary else J.g(g2, "army"))]), "stable"])
			var base_2 = J.length_(J.call_static("JSON", "stringify", [L_GameData.S]))
			var A_ = []
			var i_16 = 0.0
			var _first322 = true
			while true:
				if not _first322:
					i_16 = J.n(i_16) + 1.0
					pass
				_first322 = false
				if not (J.lt(i_16, 60.0)):
					break
				var _o323 = L_GameData.S
				var _t324 = J.n((_o323.get("uid") if _o323 is Dictionary else J.g(_o323, "uid")))
				if _o323 is Dictionary: _o323["uid"] = _t324 + 1.0
				else: J.sk(_o323, "uid", _t324 + 1.0)
				var x_21 = {"uid": (_t324 + 1.0), "nick": ("Long name " + J.s(i_16)), "traits": []}
				var j_2 = 0.0
				var _first325 = true
				while true:
					if not _first325:
						j_2 = J.n(j_2) + 1.0
						pass
					_first325 = false
					if not (J.lt(j_2, 30.0)):
						break
					L_GameStory.stAdd(x_21, J.gi(["bd", "fu", "cr", "pw", "ex"], J.mod(j_2, 5.0)), "Somebody Long", j_2)
					pass
				if x_21 is Dictionary: x_21["kl"] = {"g": 99.0, "pit": 9.0, "cr": 20.0, "sg": 30.0, "ex": 5.0}
				else: J.sk(x_21, "kl", {"g": 99.0, "pit": 9.0, "cr": 20.0, "sg": 30.0, "ex": 5.0})
				J.mc_push(A_, x_21)
				pass
			var M = []
			var i_17 = 0.0
			var _first326 = true
			while true:
				if not _first326:
					i_17 = J.n(i_17) + 1.0
					pass
				_first326 = false
				if not (J.lt(i_17, 200.0)):
					break
				J.mc_push(M, {"st5": J.mc_slice(J.g((A_[0] if A_ is Array and A_.size() > 0 else J.gi(A_, 0.0)), "sty"), (-5.0)), "ln": 8.0})
				pass
			J.fcall(ok_11, [(((J.length_(J.call_static("JSON", "stringify", [A_])) + J.length_(J.call_static("JSON", "stringify", [M]))) - 0.0) < ((60.0 * 1024.0) + (40.0 * 1024.0))), (("60 full stories and 200 headstones stay small (" + J.s(J.m_round(J.div((J.length_(J.call_static("JSON", "stringify", [A_])) + J.length_(J.call_static("JSON", "stringify", [M]))), 1024.0)))) + " KB)")])
			J.fcall(ok_11, [J.gt(base_2, 0.0)])
		J.fcall(test_11, ["Story: the save keeps the record and repairs it; the size budget holds", _f320])
		var _f327 = func():
			var sample = {"rs": [1.0, "rot"], "ru": [1.0], "rg": ["blood"], "rv": ["cr", "rot"], "rp": ["Old Gnasher"], "rr": ["Corvin Hale"], "ev": [2.0], "mk": ["bulwark"], "fu": ["Ash"], "gr": ["Fruit Reaver"], "bd": ["Gristle"], "ch": [J.gi(J.call_static("Object", "keys", [L_GameKits.KITS]), 0.0)], "nm": [100.0], "pw": ["Old Gnasher"], "pr": ["Iron"], "pt": [48.0], "cr": [5.0, "robbers"], "ex": [1.0], "nb": ["Cinder Jack"], "na": ["Gutter-Tooth"], "sg": [10.0, 3.0], "cp": ["ar"], "rt": [], "fl": ["Pale Herald", 2.0], "old": []}
			for c_32 in J.iter(J.call_static("Object", "keys", [L_GameStory.ST_CODES])):
				J.fcall(ok_11, [J.gi(sample, c_32), ("a sample for " + J.s(c_32))])
				var s_12 = L_GameStory.stLine(J.mc_concat([1.0, c_32], (J.gi(sample, c_32) if J.t(J.gi(sample, c_32)) else [])))
				J.fcall(ok_11, [((not J.eq(J.fcall(tr_1, [s_12]), s_12)) if (s_12 is Array or s_12 is Dictionary or (s_12 and s_12 == s_12)) else s_12), ("Turkish: " + J.s(s_12))])
				pass
			for s_13 in J.iter(["Fell in the Rift", "Fell to Pale Herald", "and 3 more, folded away", "Line of 4"]):
				J.fcall(ok_11, [(not J.eq(J.fcall(tr_1, [s_13]), s_13)), ("Turkish: " + J.s(s_13))])
				pass
		J.fcall(test_11, ["Story: every code has a Turkish template", _f327])
		var _f328 = func():
			J.fcall(fresh_9, [20.0])
			var _f329 = func(d_6 = null):
				return (J.eq((d_6.get("set") if d_6 is Dictionary else J.g(d_6, "set")), 5.0) if J.t((not J.t((d_6.get("uq") if d_6 is Dictionary else J.g(d_6, "uq"))))) else (not J.t((d_6.get("uq") if d_6 is Dictionary else J.g(d_6, "uq")))))
			var id = J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f329), "id")
			var _f330 = func(r_15 = null):
				return J.gi(L_GameData.ROLL_KEYS, (r_15[0] if r_15 is Array and r_15.size() > 0 else J.gi(r_15, 0.0)))
			var it_6 = L_GameRuns.addItem(id, J.mc_filter([["atk", 5.0], ["hp", 20.0], ["crit", 2.0], ["fdmg", 9.0]], _f330))
			var n_14 = J.length_((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")))
			var g_13 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f331 = func(x_22 = null):
				return J.eq((x_22.get("u") if x_22 is Dictionary else J.g(x_22, "u")), (it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")))
			J.fcall(eq_11, [J.length_(J.g(J.mc_find((g_13.get("inv") if g_13 is Dictionary else J.g(g_13, "inv")), _f331), "ro")), n_14])
		J.fcall(test_11, ["Saves: a master's piece from the Tower forge keeps its fourth line through a save", _f328])
	J.fcall(_f283, [])
	var _f332 = func():
		var _d333 = J.g(J.builtin("window"), "LOTD_T")
		var test_12 = (_d333.get("test") if _d333 is Dictionary else J.g(_d333, "test"))
		var ok_12 = (_d333.get("ok") if _d333 is Dictionary else J.g(_d333, "ok"))
		var eq_12 = (_d333.get("eq") if _d333 is Dictionary else J.g(_d333, "eq"))
		var fix_11 = (_d333.get("fix") if _d333 is Dictionary else J.g(_d333, "fix"))
		var fresh_10 = (_d333.get("fresh") if _d333 is Dictionary else J.g(_d333, "fresh"))
		var arena_10 = (_d333.get("arena") if _d333 is Dictionary else J.g(_d333, "arena"))
		var foe_10 = (_d333.get("foe") if _d333 is Dictionary else J.g(_d333, "foe"))
		var mkMinion_12 = (_d333.get("mkMinion") if _d333 is Dictionary else J.g(_d333, "mkMinion"))
		var _setLvl_8 = (_d333.get("setLvl") if _d333 is Dictionary else J.g(_d333, "setLvl"))
		var renderAll_11 = (_d333.get("renderAll") if _d333 is Dictionary else J.g(_d333, "renderAll"))
		var invariants_7 = (_d333.get("invariants") if _d333 is Dictionary else J.g(_d333, "invariants"))
		var _f334 = func(s_14 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs335 = J.exc_save()
			var _rv336 = L_UiView.trText(s_14)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv336
		var tr_2 = _f334
		var STAT = {"lich": "intelligence", "blood": "strength", "colossus": "constitution", "saint": "will"}
		var _f337 = func(k_19 = null, c_33 = null):
			J.fcall(fresh_10, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 30.0)
			L_GamePhyl.phylBind("clasp")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", (55.0 if (c_33 == null) else c_33))
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats", {"strength": 5.0, "constitution": 5.0, "intelligence": 5.0, "will": 5.0})
			if J.t(J.gi(STAT, k_19)):
				J.si(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), J.gi(STAT, k_19), 40.0)
				pass
			if (k_19 is String and k_19 == "herald"):
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills", {"blast": 3.0})
				pass
			return (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var ready = _f337
		var _f338 = func(k_20 = null, c_34 = null):
			J.fcall(ready, [k_20, c_34])
			J.fcall(ok_12, [L_GamePhyl.takeForm(k_20), ("took " + J.s(k_20))])
			return (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var take = _f338
		var _f339 = func():
			J.fcall(eq_12, [J.mc_join(L_GamePhyl.FORM_IDS), "lich,blood,colossus,saint,herald"])
			J.fcall(ready, ["lich", (J.n(L_GamePhyl.FM_FORM_AT) - 1.0)])
			J.fcall(ok_12, [(not J.t(L_GamePhyl.formCan("lich"))), ("corruption " + J.s((J.n(L_GamePhyl.FM_FORM_AT) - 1.0)))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", L_GamePhyl.FM_FORM_AT)
			J.fcall(ok_12, [L_GamePhyl.formCan("lich")])
			J.fcall(ok_12, [(not J.t(L_GamePhyl.formCan("blood"))), "Strength is not highest"])
			J.fcall(ok_12, [(not J.t(L_GamePhyl.formCan("herald"))), "no Rot path"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_20 = J.fcall(renderAll_11, ["forms"])
			J.fcall(ok_12, [J.mc_includes(h_20, "data-a=\"form\""), "the offer"])
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl")
			J.fcall(ok_12, [(not J.t(L_GamePhyl.formCan("lich"))), "needs the phylactery"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl", {"v": "clasp", "cr": 0.0})
			for k_21 in J.iter(L_GamePhyl.FORM_IDS):
				J.fcall(ready, [k_21])
				J.fcall(ok_12, [L_GamePhyl.formCan(k_21), (J.s(k_21) + " with its build")])
				pass
			J.fcall(take, ["lich"])
			var _t340 = (not J.t(L_GamePhyl.formCan("lich")))
			J.fcall(ok_12, [((not J.t(L_GamePhyl.takeForm("blood"))) if (_t340 is Array or _t340 is Dictionary or (_t340 and _t340 == _t340)) else _t340), "once"])
			J.fcall(eq_12, [L_GamePhyl.formSt(), 1.0])
			J.fcall(ok_12, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "form_lich") != null), "its passage"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form")
			J.fcall(ok_12, [(not J.t(L_GamePhyl.formCan("lich"))), "not in battle"])
		J.fcall(test_12, [(("Forms: five, each needs its build, bound at corruption " + J.s(L_GamePhyl.FM_FORM_AT)) + ", once a cycle; the Status panel offers them"), _f339])
		var _f341 = func():
			J.fcall(ready, ["lich"])
			var w0 = L_GamePlayer.pWard()
			var s0_1 = L_GamePantheon.soulCap()
			L_GamePhyl.takeForm("lich")
			var r_16 = J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0}]), J.fcall(foe_10, [{"hp": 1000000.0}])]])
			J.fcall(fix_11, [0.5])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 999.0)
			L_GameRuns.act("siphon")
			J.fcall(ok_12, [J.lt(J.g(J.gi((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), 1.0), "hp"), 1000000.0), "Soul Rend"])
			J.fcall(eq_12, [J.g(J.gi((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), 1.0), "hp"), J.g(J.gi((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), 0.0), "hp"), "the same blow"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ready, ["lich"])
			L_GamePhyl.takeForm("lich")
			J.fcall(eq_12, [L_GamePantheon.soulCap(), J.add(s0_1, 1.0)])
			J.fcall(eq_12, [L_GamePlayer.pWard(), J.m_round((J.n(w0) * 0.8))])
			J.fcall(eq_12, [L_GamePhyl.formHealK(), 0.7])
			L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(eq_12, [L_GamePhyl.formDmgK("frost"), 1.15])
			J.fcall(eq_12, [L_GamePhyl.formDmgK("shad"), 1.15])
			J.fcall(eq_12, [L_GamePhyl.formDmgK("phys"), 1.0])
			L_GameRuns.HITTER = null
			J.fcall(eq_12, [L_GamePhyl.formDmgK("frost"), 1.0, "only your blows"])
		J.fcall(test_12, ["Lich: Soul Rend hits a second foe, +1 Soul, frost and shadow +15%; healing -30%, Bone Ward -20%", _f341])
		var _f342 = func():
			J.fcall(take, ["blood"])
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0}])]])
			J.fcall(ok_12, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"), "sunlight in the first room"])
			L_GameRuns.HITTER = P__1
			J.fcall(eq_12, [L_GamePhyl.formDmgK("phys"), 0.9])
			L_GameRuns.HITTER = null
			L_GameGateRules.roomStart(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))
			J.fcall(ok_12, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"))), "only once a day"])
			if P__1 is Dictionary: P__1["hp"] = 1.0
			else: J.sk(P__1, "hp", 1.0)
			J.fcall(fix_11, [0.5])
			L_GameRuns.act("strike")
			J.fcall(ok_12, [J.gt((P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), 1.0), "the strike drinks"])
			J.fcall(eq_12, [L_GamePhyl.formFiendK(), 2.0])
		J.fcall(test_12, ["Blood Lord: Strike heals 15% of its damage, Bloodfiends drink double; the first room of the day is in sunlight", _f342])
		var _f343 = func():
			J.fcall(ready, ["colossus"])
			var h0_1 = L_GamePlayer.pMax()
			J.fcall(eq_12, [L_GameGateRules.rowOf((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))), "b"])
			L_GamePhyl.takeForm("colossus")
			J.fcall(eq_12, [L_GameGateRules.rowOf((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))), "f", "the front row"])
			var _t344 = J.m_round((J.n(h0_1) * 1.4))
			J.fcall(eq_12, [L_GamePlayer.pMax(), (_t344 if (_t344 is Array or _t344 is Dictionary or (_t344 and _t344 == _t344)) else L_GamePlayer.pMax())])
			J.fcall(ok_12, [J.gt(L_GamePlayer.pMax(), (J.n(h0_1) * 1.35))])
			J.fcall(eq_12, [L_GamePhyl.formSiphK(), 0.75])
			var r_17 = J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0, "role": "vanguard"}]), J.fcall(foe_10, [{"hp": 1000000.0, "role": "vanguard"}]), J.fcall(foe_10, [{"hp": 1000000.0, "role": "mender"}])]])
			J.fcall(fix_11, [0.5])
			L_GameRuns.act("strike")
			J.fcall(ok_12, [J.lt(J.g(J.gi((r_17.get("enemies") if r_17 is Dictionary else J.g(r_17, "enemies")), 1.0), "hp"), 1000000.0), "the same row"])
			J.fcall(eq_12, [J.g(J.gi((r_17.get("enemies") if r_17 is Dictionary else J.g(r_17, "enemies")), 2.0), "hp"), 1000000.0, "not the back row"])
			J.fcall(eq_12, [L_GamePhyl.formDr(100.0), 100.0, "stage 1"])
			L_GamePhyl.corrAdd(25.0)
			J.fcall(eq_12, [L_GamePhyl.formSt(), 2.0])
			J.fcall(eq_12, [L_GamePhyl.formDr(100.0), 85.0])
		J.fcall(test_12, ["Bone Colossus: front row, +40% max HP, Strike hits the row; Siphon -25%; Ossuary Mass at 75 (its own group)", _f343])
		var _f345 = func():
			J.fcall(take, ["saint"])
			var m_52 = J.fcall(mkMinion_12, [{"role": "striker", "marks": ["keen"]}])
			J.fcall(ok_12, [J.eq(L_GameSkillsMarket.markLv(m_52, "keen"), 2.0), "one step higher"])
			J.fcall(eq_12, [L_GameSkillsMarket.markLv(m_52, "other"), 0.0, "no mark, no step"])
			L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(eq_12, [L_GamePhyl.formDmgK("phys"), 0.8])
			L_GameRuns.HITTER = null
			J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0}])]])
			J.fcall(ok_12, [L_GameFaithStory.command("striker")])
			J.fcall(ok_12, [L_GameFaithStory.canCommand("striker"), "again"])
			J.fcall(ok_12, [L_GameFaithStory.command("striker")])
			J.fcall(eq_12, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "saintN"), 1.0])
			J.fcall(eq_12, [L_GamePhyl.formArmyK(), 1.0])
			L_GamePhyl.corrAdd(25.0)
			J.fcall(eq_12, [L_GamePhyl.formArmyK(), 1.1])
		J.fcall(test_12, ["Choir Saint: marks count a step higher, each order twice a room; own damage -20%; Choir of Many at 75", _f345])
		var _f346 = func():
			J.fcall(take, ["herald"])
			J.fcall(eq_12, [L_GamePhyl.formMendK(), 0.85])
			var a_37 = J.fcall(foe_10, [{"hp": 1.0}])
			var b_24 = J.fcall(foe_10, [{"hp": 1000000.0}])
			J.fcall(arena_10, [[a_37, b_24]])
			if a_37 is Dictionary: a_37["dots"] = {"poison": {"d": 5.0, "t": 2.0}}
			else: J.sk(a_37, "dots", {"poison": {"d": 5.0, "t": 2.0}})
			if a_37 is Dictionary: a_37["hp"] = 0.0
			else: J.sk(a_37, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(ok_12, [(J.g((b_24.get("dots") if b_24 is Dictionary else J.g(b_24, "dots")), "poison") if J.t((b_24.get("dots") if b_24 is Dictionary else J.g(b_24, "dots"))) else (b_24.get("dots") if b_24 is Dictionary else J.g(b_24, "dots"))), "the poison passes"])
			if b_24 is Dictionary: b_24["dots"] = {}
			else: J.sk(b_24, "dots", {})
			L_GamePhyl.formBlast()
			J.fcall(ok_12, [J.g((b_24.get("dots") if b_24 is Dictionary else J.g(b_24, "dots")), "poison"), "plague"])
			L_GamePhyl.corrAdd(25.0)
			var c_35 = J.fcall(foe_10, [{"hp": 1000.0}])
			L_GamePhyl.formRoom([c_35])
			J.fcall(ok_12, [(J.g((c_35.get("dots") if c_35 is Dictionary else J.g(c_35, "dots")), "poison") if J.t((c_35.get("dots") if c_35 is Dictionary else J.g(c_35, "dots"))) else (c_35.get("dots") if c_35 is Dictionary else J.g(c_35, "dots"))), "Rotting Air"])
		J.fcall(test_12, ["Plague Herald: a fallen foe passes its rot, Corpse Explosion leaves plague; menders -15%; Rotting Air at 75", _f346])
		var _f347 = func():
			for k_22 in J.iter(L_GamePhyl.FORM_IDS):
				J.fcall(take, [k_22, (J.n(L_GamePhyl.FM_FORM_S2) - 20.0)])
				J.fcall(eq_12, [L_GamePhyl.formSt(), 1.0])
				L_GamePhyl.corrAdd(19.0)
				J.fcall(eq_12, [L_GamePhyl.formSt(), 1.0])
				L_GamePhyl.corrAdd(1.0)
				J.fcall(eq_12, [L_GamePhyl.formSt(), 2.0, (J.s(k_22) + " stage 2")])
				L_GamePhyl.corrAdd(((J.n(L_GamePhyl.FM_FORM_S3) - J.n(L_GamePhyl.FM_FORM_S2)) + 5.0))
				J.fcall(eq_12, [L_GamePhyl.formSt(), 3.0])
				L_GamePhyl.corrAdd((-60.0))
				J.fcall(eq_12, [L_GamePhyl.formSt(), 3.0, "stays open"])
				var r_18 = J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0}]), J.fcall(foe_10, [{"hp": 1000000.0}])]])
				J.fcall(mkMinion_12, [{"role": "striker"}])
				J.fcall(ok_12, [L_GamePhyl.canApo()])
				var t0 = L_GamePlayer.T_("apo")
				J.fcall(fix_11, [0.5])
				L_GameRuns.act("apo")
				J.fcall(eq_12, [L_GamePlayer.T_("apo"), J.add(t0, 1.0)])
				J.fcall(ok_12, [(r_18.get("apoU") if r_18 is Dictionary else J.g(r_18, "apoU"))])
				J.fcall(ok_12, [(not J.t(L_GamePhyl.canApo())), "once a run"])
				var _f348 = func(e_23 = null):
					var _t349 = (J.lt((e_23.get("hp") if e_23 is Dictionary else J.g(e_23, "hp")), 1000000.0) if J.t(J.lt((e_23.get("hp") if e_23 is Dictionary else J.g(e_23, "hp")), 1000000.0)) else (e_23.get("stun") if e_23 is Dictionary else J.g(e_23, "stun")))
					return (_t349 if (_t349 is Array or _t349 is Dictionary or (_t349 and _t349 == _t349)) else (J.g((e_23.get("dots") if e_23 is Dictionary else J.g(e_23, "dots")), "poison") if J.t((e_23.get("dots") if e_23 is Dictionary else J.g(e_23, "dots"))) else (e_23.get("dots") if e_23 is Dictionary else J.g(e_23, "dots"))))
				var _t350 = J.mc_some((r_18.get("enemies") if r_18 is Dictionary else J.g(r_18, "enemies")), _f348)
				J.fcall(ok_12, [(_t350 if (_t350 is Array or _t350 is Dictionary or (_t350 and _t350 == _t350)) else J.gt((r_18.get("frenzy") if r_18 is Dictionary else J.g(r_18, "frenzy")), 0.0)), (J.s(k_22) + " did something")])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				pass
			J.fcall(ok_12, [(J.length_(J.s(J.fcall(renderAll_11, ["apo"]))) > 0.0)])
		J.fcall(test_12, [(((("Stages: the second at " + J.s(L_GamePhyl.FM_FORM_S2)) + ", the apotheosis at ") + J.s(L_GamePhyl.FM_FORM_S3)) + ", both stay open; the apotheosis once a run for each form"), _f347])
		var _f351 = func():
			J.fcall(take, ["lich", 80.0])
			var m_53 = J.fcall(mkMinion_12, [{"role": "vanguard"}])
			J.fcall(arena_10, [[J.fcall(foe_10, [{"hp": 1000000.0}])]])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())
			L_GameRuns.hurtAlly(m_53, 1000000.0)
			J.fcall(eq_12, [(m_53.get("hp") if m_53 is Dictionary else J.g(m_53, "hp")), 1.0, "held"])
			J.fcall(eq_12, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), (J.n(L_GamePlayer.pMana()) - J.m_round((J.n(L_GamePlayer.pMana()) * 0.2)))])
			L_GameRuns.hurtAlly(m_53, 1000000.0)
			J.fcall(ok_12, [J.le((m_53.get("hp") if m_53 is Dictionary else J.g(m_53, "hp")), 0.0), "once a room"])
		J.fcall(test_12, ["Lich stage 2: Phylactery Ward holds the first minion blow each room for 20% of your max mana", _f351])
		var _f352 = func():
			J.fcall(take, ["blood"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"temple": 1.0}]))
			L_GamePhyl.phylShatter()
			J.fcall(ok_12, [(not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"))), "shattered"])
			J.fcall(take, ["saint"])
			var old_1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if L_GameData.S is Dictionary: L_GameData.S["player"] = {"lvl": 1.0}
			else: J.sk(L_GameData.S, "player", {"lvl": 1.0})
			L_GamePhyl.phylNgp(old_1)
			J.fcall(ok_12, [(not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"))), "New Game+ resets the form"])
			J.fcall(ok_12, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"), "but keeps the soul"])
			if L_GameData.S is Dictionary: L_GameData.S["player"] = old_1
			else: J.sk(L_GameData.S, "player", old_1)
			var P__2 = {"phyl": {"v": "ring"}, "form": {"k": "nope"}}
			L_GamePhyl.phylFix(P__2)
			J.fcall(ok_12, [(not J.t((P__2.get("form") if P__2 is Dictionary else J.g(P__2, "form"))))])
			var Q = {"phyl": {"v": "ring"}, "form": {"k": "lich", "st": 9.0}}
			L_GamePhyl.phylFix(Q)
			J.fcall(eq_12, [J.g((Q.get("form") if Q is Dictionary else J.g(Q, "form")), "st"), 3.0])
			var R = {"form": {"k": "lich", "st": 1.0}}
			L_GamePhyl.phylFix(R)
			J.fcall(ok_12, [(not J.t((R.get("form") if R is Dictionary else J.g(R, "form")))), "no form without the vessel"])
			var _f353 = func(t_16 = null):
				return J.mc_startsWith((t_16.get("id") if t_16 is Dictionary else J.g(t_16, "id")), "fm_")
			J.fcall(eq_12, [J.length_(J.mc_filter(L_GamePlayer.TITLES, _f353)), 6.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "form_lich", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "apo", 1.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok_12, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "fm_apo") if J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "fm_lich")) else J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "fm_lich"))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
			J.fcall(ok_12, [J.mc_test(_RE81, L_GameAbbey.endingVariant("closed"))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 90.0)
			J.fcall(ok_12, [J.mc_test(_RE82, L_GameAbbey.endingVariant("closed"))])
			J.fcall(ok_12, [(not J.mc_test(_RE82, L_GameAbbey.endingVariant("kept"))), "only Close the book"])
			J.fcall(ok_12, [(not J.eq(J.fcall(tr_2, ["Take the form of the Lich"]), "Take the form of the Lich"))])
			J.fcall(ok_12, [(not J.eq(J.fcall(tr_2, ["Winter of the Book"]), "Winter of the Book"))])
			J.fcall(ok_12, [J.mc_includes(LT_GameTests.shown(L_UiPanels.cxPhylHTML()), "Plague Herald")])
			J.fcall(invariants_7, [])
		J.fcall(test_12, ["Shattering and New Game+ clear the form; the save repairs it; titles, the endings' lines, Turkish and the Codex", _f352])
	J.fcall(_f332, [])
	_rise()

## R117: what a raise tells the screen, and why one is turned down.
static func _rise() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq := func(a, b, m = null): J.fcall(J.g(h, "eq"), [str(a), str(b), m])   # lists too
	J.fcall(test, ["A raised body is one body: its card, the field and the save's fighter share a key, and only the first of a game is the first", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var a = J.fcall(J.g(h, "corpse"), [{"elite": true}])
		var b = J.fcall(J.g(h, "corpse"), [{}])
		J.fcall(J.g(h, "raiseScene"), [[a, b], 30.0])
		var S_: Dictionary = L_GameData.S
		S_.merge({"army": [], "firstRaise": 1.0, "ti": {}}, true)
		S_.player.mana = 1000.0
		J.fcall(J.g(h, "fix"), [0.0])
		L_GameRuns.tryRaise(a.id)
		L_GameRuns.tryRaise(b.id)
		J.fcall(eq, [[a.mu, b.mu], S_.army.map(func(m): return m.uid)])
		J.fcall(eq, [[J.t(a.get("first")), J.t(b.get("first"))], [true, false]])
		S_.army[1]["stage"] = 3.0
		var screens: Dictionary = L_Inside.state().screens
		var bodies: Array = screens.values().filter(func(x): return x is Dictionary and x.has("fallen")).map(func(x): return x.fallen)
		J.fcall(eq, [bodies.map(func(u): return u.key), S_.army.map(func(m): return L_GameRuns.fxKey(m))])
		J.fcall(eq, [bodies.map(func(u): return u.stage), [0.0, 3.0]])
		J.fcall(eq, [L_Living.rig(S_.army[1]).stage, 3.0])])
	J.fcall(test, ["A raise turned down says why at its button, unless the same press raised another", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var lord = J.fcall(J.g(h, "corpse"), [{"boss": true, "name": "The Rat King", "base": "The Rat King", "role": "reaper"}])
		var rat = J.fcall(J.g(h, "corpse"), [{}])
		var r = J.fcall(J.g(h, "raiseScene"), [[lord], 30.0])
		var S_: Dictionary = L_GameData.S
		S_.merge({"army": [], "pacts": ["deaf"]}, true)
		r["souls"] = 0.0
		S_.player.mana = 1000.0
		J.fcall(J.g(h, "fix"), [0.0])
		L_Inside.press("raise", lord.id)
		var say = L_Inside.state().get("say")
		J.fcall(ok, [say is Dictionary and say.get("here") and say.m.begins_with("Deaf Graves"), str(say)])
		r.corpses.append(rat)
		L_Inside.press("raisebest")
		J.fcall(eq, [[rat.result, lord.tried, L_GamePlayer.refused], ["raised", false, null]])
		S_.player.mana = 0.0
		S_.pacts = []
		L_Inside.press("raise", lord.id)
		J.fcall(ok, [L_GamePlayer.refused != null and L_GamePlayer.refused.m.begins_with("Not enough mana")])])
	J.fcall(test, ["A shut raise button says why, as the rule does, with and without salts, in Turkish too", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		var S_: Dictionary = L_GameData.S
		S_.firstRaise = 0.0
		S_["salts"] = 3.0
		S_["build"] = {"crypt": 1.0}
		LT_GameTests.raiseScene([LT_GameTests.corpse()])
		var c: Dictionary = S_.run.corpses[0]
		var tips := func() -> Array:
			L_UiScreens.raiseHTML()
			var out := []
			for k in L_Screens._lists:
				if str(k).begins_with("corpse:"): out = L_Screens._lists[k].acts.filter(func(b): return b is Dictionary and str(b.get("a")).begins_with("raise")).map(func(b): return [b.a, b.get("on", true), str(b.get("tip", ""))])
			return out
		S_.player.mana = 1000.0
		J.fcall(eq, [tips.call(), [["raise", true, ""], ["raisesalt", true, "Uses one Grave Salts (3 left)"]]])
		J.fcall(eq, [L_UiView.trText("Uses one Grave Salts (3 left)"), "Bir Mezar Tuzu harcar (3 kaldı)"])
		var shut := func(act: String, salted: String, bench) -> void:
			var t: Array = tips.call()
			L_GameRuns.tryRaise(c.id, false, bench)
			var m: String = L_GamePlayer.refused.m
			J.fcall(eq, [t, [[act, false, m], [salted, false, m]]])
			J.fcall(ok, [not L_UiView.trText(m).contains("Your") and not L_UiView.trText(m).contains("Not ") and not L_UiView.trText(m).contains("You "), L_UiView.trText(m)])
		S_.player.mana = 0.0
		shut.call("raise", "raisesalt", null)
		while L_GameSkillsMarket.armyUsed() < L_GamePlayer.slots(): S_.army.append(J.fcall(J.g(h, "mkMinion"), [{}]))
		if J.t(L_GamePhasesTown.reserveRoom()):
			shut.call("raiseres", "raiseressalt", true)
			S_["reserve"] = range(int(L_GamePhasesTown.reserveMax())).map(func(_i): return J.fcall(J.g(h, "mkMinion"), [{}]))
		S_.player.mana = 1000.0
		shut.call("raise", "raisesalt", null)])
	J.fcall(test, ["A won room shows what each body would rise as, to the number, and looking rolls and changes nothing", func():
		J.fcall(J.g(h, "fresh"), [20.0])
		var S_: Dictionary = L_GameData.S
		S_.firstRaise = 0.0
		S_["salts"] = 3.0
		var bodies := [LT_GameTests.corpse({"cd": "undone", "lvl": 7.0, "rankI": 1.0}), LT_GameTests.corpse({"cd": "mangled", "role": "mender", "lvl": 12.0}),
			LT_GameTests.corpse({"cd": "tainted", "elite": true, "aff": ["vampiric"], "lvl": 9.0}), LT_GameTests.corpse({"cd": "clean", "role": "vanguard", "recl": 1.0, "lvl": 3.0})]
		LT_GameTests.raiseScene(bodies)
		S_.player.mana = 1000.0
		var rolls := [0]
		J.sk(J.builtin("Math"), "random", func(): rolls[0] += 1; return 0.0)
		var before := JSON.stringify(S_)
		L_Screens.reset()
		L_UiScreens.raiseHTML()
		L_Screens.data()
		J.fcall(eq, [[rolls[0], JSON.stringify(S_) == before], [0, true]])
		var shown: Array = L_Screens._lists.keys().filter(func(k): return str(k).begins_with("corpse:")).map(func(k): return L_Screens._lists[k])
		J.fcall(eq, [shown.size(), 4])
		J.fcall(eq, [[shown[0].salt, shown[0].brings[0].pc], [int(L_GameRuns.saltChance(bodies[0])), 10]])
		for i in 4:
			L_GameRuns.tryRaise(bodies[i].id)
			var m = L_GamePhasesTown.findMinion(bodies[i].mu)
			J.fcall(eq, [[shown[i].lv, shown[i].stats[0].n, shown[i].stats[1].n], [int(m.lvl), int(m.atk), int(m.maxHp)], bodies[i].cd])
		J.fcall(J.g(h, "fix"), [0.5])
		# a full army: each number against the one who would go
		while L_GameSkillsMarket.armyUsed() < L_GamePlayer.slots(): J.fcall(J.g(h, "mkMinion"), [{}])
		LT_GameTests.raiseScene([LT_GameTests.corpse({"cd": "undone", "lvl": 15.0})])
		L_Screens.reset()
		L_UiScreens.raiseHTML()
		var w = L_GameRuns.weakest()
		var st: Array = L_Screens._lists[L_Screens._lists.keys().filter(func(k): return str(k).begins_with("corpse:"))[0]].stats
		J.fcall(eq, [[st[0].d, st[1].d], [int(st[0].n - w.atk), int(st[1].n - w.maxHp)]])
		J.fcall(eq, [[L_Screens._lists.fallen.weak.name, L_Screens._lists.fallen.weak.stats[1].n], [w.nick, int(w.maxHp)]])])
	J.fcall(test, ["A minion that grows a stage gets a new body, and a raise ended early is over", func():
		var A: Script = load("res://scripts/arena.gd")
		var f = A.Figure.new()
		var u := {"key": "m1", "side": "ally", "kind": "Crypt Ghoul", "role": "striker", "hp": 10.0, "max": 10.0, "stage": 0.0}
		f.build(u, Basis())
		var rig = f._rig
		f.refresh(u.duplicate())
		J.fcall(ok, [f._rig == rig, "the same stage keeps its body"])
		f.refresh(u.merged({"stage": 1.0}, true))
		J.fcall(ok, [f._rig != rig, "a new stage shows"])
		f.free()
		var a = A.new()
		var lay := Node3D.new()
		a._raise([[{"n": lay, "rig": null}, {"result": "failed", "boss": false, "elite": false, "fallen": u}]])
		J.fcall(ok, [a.raising()])
		a.end_raisings()
		J.fcall(ok, [not a.raising()])
		lay.free()
		a.free()])
	J.fcall(test, ["The page after a won room offers all it did (R118): bodies, event, doors, spoils, the army", func():
		var G = LT_GameTests
		G.fresh(30.0)
		var S_: Dictionary = L_GameData.S
		S_.merge({"salts": 3.0, "build": {"crypt": 1.0, "embalm": 1.0}, "firstRaise": 0.0}, true)
		G.eventScene("shrine", 30.0)
		var it = G.give(L_GameData.ITEM.keys()[3])
		S_.run.merge({"corpses": [G.corpse({"elite": true}), G.corpse()], "doors": ["fight", "elite"], "spoils": [it.u]}, true)
		var has := func(list: Array) -> void:
			var page: String = G.renderAll("won")
			for a in list:
				var p: PackedStringArray = str(a).split("|")
				J.fcall(ok, [page.contains("data-a=\"%s\"" % p[0] + (" data-k=\"%s\"" % p[1] if p.size() > 1 else "")), a])
		var bodies: Array = S_.run.corpses.map(func(c): return "|" + J.s(c.id))
		var each := func(acts: Array) -> Array:
			var out := []
			for a in acts: out.append_array(bodies.map(func(c): return a + c))
			return out
		has.call(each.call(["raise", "raisesalt", "cutrel", "embkeep"]) + ["raisebest", "event|bleed", "event|pass", "town", "equip|" + J.s(it.u)])
		J.fcall(eq, [str(L_Screens._lists["doors"].doors.map(func(d): return d.k)), str(S_.run.doors), "the doors"])
		while J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()): G.mkMinion({"lvl": 20.0})
		has.call(each.call(["raiseres", "raiseressalt", "cutrel", "embkeep"]) + ["release", "raisebest", "asort|power"] + S_.army.map(func(m): return "mdet|" + J.s(m.uid)))
		S_.run["doors"] = null
		has.call(["descend", "town"])
		S_.run["cleared"] = true
		has.call(["town"])
		while J.gt(L_GameSkillsMarket.armyUsed(), 0.0): S_.army.pop_back()
		S_.run["cleared"] = false
		L_Inside.press("embkeep", S_.run.corpses[0].id)
		J.fcall(ok, [G.says(G.renderAll("kept"), ["Kept for the Embalmery"]) and not G.says(G.renderAll("kept"), ["Crumbled"]), "a kept body says so"])
		L_Inside.press("event", "bleed")
		J.fcall(ok, [load("res://scripts/gothic.gd").first_sentence(J.s(S_.run.event.done)).contains("15%"), "the note's short line names the gain"])])
	J.fcall(test, ["Enter and the controller's X never leave a run where there are doors: those are chosen by number", func():
		var stub := GDScript.new()   # no tree stands in the tests, so nothing is visible: the page's two lookups are given (padcheck.gd plays the real page)
		stub.source_code = "extends \"res://scripts/main.gd\"\nvar btns := {}\nvar doors := []\nfunc _shown_btn(a): return btns.get(a)\nfunc shown_doors(): return doors\n"
		stub.reload()
		var m = stub.new()
		m.state = {"mode": "raise"}
		var leave := Button.new()
		m.btns = {"town": leave}
		J.fcall(ok, [m.main_btn() == leave, "home from the last room"])
		m.doors = [leave]
		J.fcall(ok, [m.main_btn() == null, "the doors wait for a number"])
		m._card = Control.new()   # the boss's name card put away while it shows: nothing keeps hold of it
		m._card_tw = (Engine.get_main_loop() as SceneTree).create_tween()
		m._card_tw.tween_interval(9.0)
		var tw: Tween = m._card_tw
		m._hide_banner()
		J.fcall(eq, [tw.is_valid(), false])
		leave.free()
		m.free()])

static var _RE0 = J.re("mana", "")
static var _RE1 = J.re("full", "")
static var _RE2 = J.re("data-a=\"raisebest\"", "")
static var _RE3 = J.re("undefined", "")
static var _RE4 = J.re("Confirm: release", "")
static var _RE5 = J.re("Greater \\+20% HP, \\+10% ATK; Elder", "")
static var _RE6 = J.re("Base stats", "")
static var _RE7 = J.re("bag is full", "")
static var _RE9 = J.re("\\.$", "")
static var _RE10 = J.re("Bulwark", "")
static var _RE11 = J.re("^Harvester: ", "")
static var _RE12 = J.re("^Warden: .+ wards you for \\d+\\.$", "")
static var _RE13 = J.re("Ready to choose", "")
static var _RE14 = J.re("id=\"h-mark\"", "")
static var _RE19 = J.re("Bulwark \\(empowered\\)", "")
static var _RE20 = J.re("Takes 40%", "")
static var _RE21 = J.re(">Marks<", "")
static var _RE22 = J.re("[A-Za-z]", "")
static var _RE23 = J.re("bound back", "")
static var _RE24 = J.re("Downed but", "")
static var _RE25 = J.re("None of them", "")
static var _RE26 = J.re("shattered and is gone", "")
static var _RE27 = J.re("Reserve \\d", "")
static var _RE28 = J.re("data-a=\"tores\"", "")
static var _RE30 = J.re("data-a=\"raiseres\"", "")
static var _RE31 = J.re("Army full &middot; Reserve: 6 free", "")
static var _RE32 = J.re("Raised to the Reserve as", "")
static var _RE33 = J.re("Release your weakest", "")
static var _RE34 = J.re("3 went to the Reserve: your army is full", "")
static var _RE35 = J.re("3 wait at the gate", "")
static var _RE39 = J.re("fights the rest of today's runs with you and marches when the day ends", "")
static var _RE40 = J.re("Lv 12\\nReserve", "")
static var _RE45 = J.re("data-a=\"rsort\"", "")
static var _RE46 = J.re("Reserve", "")
static var _RE47 = J.re("still fill their slots", "")
static var _RE48 = J.re("keep their places in the army or the Reserve", "")
static var _RE49 = J.re("the Reserve \\(a row of 6 places", "")
static var _RE52 = J.re("[<>=\"]", "")
static var _RE54 = J.re("data-a=\"asort\" data-k=\"role\"", "")
static var _RE57 = J.re("id=\"h-army\"", "")
static var _RE60 = J.re("data-a=\"equip\"", "")
static var _RE66 = J.re("^Raised in the .+, its body rotten$", "")
static var _RE67 = J.re("^Became ", "")
static var _RE68 = J.re("\\(10th night\\)$", "")
static var _RE69 = J.re("Pale Herald", "")
static var _RE70 = J.re("Fell in the .+ to Pale Herald", "")
static var _RE71 = J.re("best ancestor Anc0 \\(Venomous\\)", "")
static var _RE72 = J.re("grave robbers \\(1st night\\)", "")
static var _RE73 = J.re("Raised in the", "")
static var _RE74 = J.re("gates 5, before the Ledger counted 2", "")
static var _RE75 = J.re("Venomous \\(raised in the", "")
static var _RE76 = J.re("Raised before the Ledger kept stories", "")
static var _RE77 = J.re("st-story", "")
static var _RE78 = J.re("st-shape", "")
static var _RE79 = J.re("A minion's story", "")
static var _RE80 = J.re("no stories", "")
static var _RE81 = J.re("Clean Hand", "")
static var _RE82 = J.re("Ledger's Own", "")
