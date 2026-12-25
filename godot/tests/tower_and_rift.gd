# Translated from src/groups/tower-and-rift.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_TowerAndRift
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
		var _seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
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
				J.fcall(setLvl, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0}})
				L_GameRuns.startTower(1.0)
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town", "two clears"])
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 2.0, 1.0)
				J.fcall(setLvl, [9.0])
				L_GameRuns.startTower(1.0)
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town", "level 9"])
				J.fcall(setLvl, [10.0])
				L_GameRuns.startTower(11.0)
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town", "no checkpoint yet"])
				L_GameRuns.startTower(1.0)
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"), 1.0])
				J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(L_GameData.WATCHES) - 1.0)])
				J.fcall(eq, [L_GameData.foeArmor(), (L_GameData.TW.get("armor") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "armor"))])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
			var _f5 = func():
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 35.0)
				J.fcall(eq, [J.mc_join(L_GameData.towerStarts()), "1,11,21,31"])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 250.0)
				J.fcall(ok, [J.mc_includes(L_GameData.towerStarts(), 251.0)])
				J.fcall(eq, [J.length_(L_GameData.towerStarts()), 26.0])
				J.fcall(setLvl, [36.0])
				var twf = {"tw": 60.0, "lvl": L_GameData.twLvl(60.0), "rankI": 4.0, "boss": false, "elite": false}
				J.fcall(eq, [L_GameRuns.twXpK(twf), 1.0, "a floor at your level: the full Tower bonus"])
				var xpFull = L_GameRuns.killXp(twf)
				J.fcall(setLvl, [41.0])
				J.fcall(near, [L_GameRuns.twXpK(twf), 1.0 - 5.0 / L_GameRuns.TW_XP_FADE, 0.001, "five levels over: the bonus fades"])
				J.fcall(ok, [J.lt(L_GameRuns.killXp(twf), xpFull), "less XP"])
				J.fcall(setLvl, [80.0])
				J.fcall(eq, [L_GameRuns.twXpK(twf), L_GameRuns.TW_XP_MIN, "far below: the floor's minimum"])
			var _f6 = func():
				J.fcall(richState, [])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 150.0)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
				else: J.sk(L_UiIcons.ui, "tab", "tower")
				var h = J.fcall(renderAll, ["tower 150"])
			var _f7 = func():
				J.fcall(setLvl, [60.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 200.0)
				var _t8 = {"tw": 10.0, "di": 5.0, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "fx": {}, "loot": [], "spoils": [], "lostLoot": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = _t8
				else: J.sk(L_GameData.S, "run", _t8)
				var r = _t8
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				L_GameRuns.spawnRoom()
				J.fcall(ok, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "boss")])
				J.fcall(eq, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "name"), "The Gate Hound"])
				J.fcall(eq, [J.length_((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))), 3.0])
				J.fcall(eq, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "abil"), "heads", "its signature first"])
				J.fcall(ok, [J.mc_includes(J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "kit"), "swarm"), "beside the borrowed move"])
				if r is Dictionary: r["tw"] = 50.0
				else: J.sk(r, "tw", 50.0)
				L_GameRuns.spawnRoom()
				J.fcall(eq, [J.length_((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))), 4.0])
				J.fcall(eq, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "abilT"), (J.n(J.g(J.gi(L_GameGateRules.BOSS_ABIL, J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "abil")), "every")) - 1.0), "faster from floor 50"])
				if r is Dictionary: r["tw"] = 100.0
				else: J.sk(r, "tw", 100.0)
				L_GameRuns.spawnRoom()
				J.fcall(eq, [J.length_((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))), 5.0])
				J.fcall(eq, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "name"), "Abaddon, King of Hell"])
				if r is Dictionary: r["tw"] = 110.0
				else: J.sk(r, "tw", 110.0)
				L_GameRuns.spawnRoom()
				J.fcall(eq, [J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "name"), "Abyssal Gate Hound"])
				if r is Dictionary: r["tw"] = 55.0
				else: J.sk(r, "tw", 55.0)
				L_GameRuns.spawnRoom()
				var _f9 = func(e = null):
					return (not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))))
				J.fcall(ok, [J.mc_every((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f9)])
				var _f10 = func(e_1 = null):
					return J.eq((e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role")), "mender")
				J.fcall(ok, [(J.length_(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f10)) <= 1.0)])
			return J.fcall(J.get_global("steps"), [["opens after three gate clears and level 10, from floor 1 or a checkpoint", _f4], ["checkpoints every ten floors, endlessly", _f5], ["the progress bar stays inside its frame past floor 100", _f6], ["wardens every tenth floor, with more guards higher up", _f7]])
		J.fcall(test, ["Tower: opens after three gate clears and level 10, from floor 1 or a checkpoint; checkpoints every ten floors, endlessly; the floor XP bonus fades below your level (and 2 more)", _f3])
		var _f11 = func():
			var _f12 = func():
				var p = L_GameData.towerStats(1.0, L_GameData.twLvl(1.0), 1.0, 1.0)
				var f = 2.0
				var _first13 = true
				while true:
					if not _first13:
						f = J.n(f) + 1.0
						pass
					_first13 = false
					if not (J.le(f, 150.0)):
						break
					var s = L_GameData.towerStats(f, L_GameData.twLvl(f), 1.0, 1.0)
					J.fcall(ok, [(J.ge((s.get("atk") if s is Dictionary else J.g(s, "atk")), (p.get("atk") if p is Dictionary else J.g(p, "atk"))) if J.t(J.gt((s.get("hp") if s is Dictionary else J.g(s, "hp")), (p.get("hp") if p is Dictionary else J.g(p, "hp")))) else J.gt((s.get("hp") if s is Dictionary else J.g(s, "hp")), (p.get("hp") if p is Dictionary else J.g(p, "hp")))), ("floor " + J.s(f))])
					p = s
					pass
				J.fcall(ok, [J.gt(J.g(L_GameData.towerStats(100.0, 56.0, 1.0, 1.0, true), "hp"), (J.n(J.g(L_GameData.towerStats(99.0, 56.0, 1.0, 1.0, true), "hp")) * 1.4)), "last warden is a step up"])
			var _f14 = func():
				J.fcall(setLvl, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"loot": [], "spoils": [], "events": []}
				else: J.sk(L_GameData.S, "run", {"loot": [], "spoils": [], "events": []})
				L_GameData.towerBossLoot(10.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "got"), "w1")])
				var _f15 = func(x = null):
					return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), "w1")
				J.fcall(eq, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f15)), 1.0])
				J.fcall(fix, [0.99])
				L_GameData.towerBossLoot(10.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				var _f16 = func(x_1 = null):
					return J.eq((x_1.get("id") if x_1 is Dictionary else J.g(x_1, "id")), "w1")
				J.fcall(eq, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f16)), 1.0])
				J.fcall(fix, [0.0])
				J.sk_acc((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "gold", 0.0)
				L_GameData.towerBossLoot(10.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				var _f17 = func(x_2 = null):
					return J.eq((x_2.get("id") if x_2 is Dictionary else J.g(x_2, "id")), "w1")
				J.fcall(eq, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f17)), 1.0, "no second copy while you carry one"])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "gold"), 300.0, "melted for gold"])
				var _f18 = func(e_2 = null):
					return J.mc_test(_RE1, (e_2.get("m") if e_2 is Dictionary else J.g(e_2, "m")))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f18)])
				var _f19 = func(x_3 = null):
					return (not J.eq((x_3.get("id") if x_3 is Dictionary else J.g(x_3, "id")), "w1"))
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f19)
				else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f19))
				L_GameData.towerBossLoot(10.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				var _f20 = func(x_4 = null):
					return J.eq((x_4.get("id") if x_4 is Dictionary else J.g(x_4, "id")), "w1")
				J.fcall(eq, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f20)), 1.0, "lost it (New Game+): it can drop again"])
				L_GameData.towerBossLoot(100.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				var _f21 = func(id = null):
					return J.gi(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "got"), id)
				J.fcall(ok, [J.mc_every(["w10", "w11", "w12"], _f21)])
			return J.fcall(J.get_global("steps"), [["foes get stronger every floor", _f12], ["a warden gives its unique the first time, rarely after", _f14]])
		J.fcall(test, ["Tower: foes get stronger every floor; a warden gives its unique the first time, rarely after", _f11])
		var _f22 = func():
			J.fcall(eq, [J.mc_join(L_GameData.UQ), "1,0.85,0.75,0.6,0.5,0.35,0.3"])
			J.fcall(eq, [L_GameData.UQ_MOB, 0.01])
			var _f23 = func(r_1 = null):
				return J.eq((r_1.get("id") if r_1 is Dictionary else J.g(r_1, "id")), "u0")
			J.fcall(near, [J.g(J.mc_find(L_GameData.tableFor(0.0, "vanguard", false, false), _f23), "p"), J.div((J.n((L_GameData.UQ[0] if L_GameData.UQ is Array and L_GameData.UQ.size() > 0 else J.gi(L_GameData.UQ, 0.0))) * 0.01), 100.0), 1.0e-12, "ordinary foes: 1% of a boss"])
			J.fcall(setLvl, [5.0])
			J.fcall(arena, [[J.fcall(foe, [])], 0.0])
			var b = L_GameRuns.makeEnemy(0.0, 3.0, true)
			J.fcall(fix, [0.9999])
			var d = L_GameData.rollDrops(b)
			J.fcall(ok, [J.mc_includes(d, "u0"), "the unique row is last, so .9999 picks it"])
			var _f24 = func(x_5 = null):
				return (x_5 is String and x_5 == "u0")
			J.fcall(eq, [J.length_(J.mc_filter(d, _f24)), 1.0, "never twice from one boss"])
			L_GameRuns.addItem("u0", null)
			d = L_GameData.rollDrops(b)
			var _f25 = func(id_1 = null):
				return ((not J.t(J.g(J.gi(L_GameData.ITEM, id_1), "uq"))) if J.t(J.gi(L_GameData.ITEM, id_1)) else J.gi(L_GameData.ITEM, id_1))
			var _t26 = ((not J.mc_includes(d, "u0")) if J.t((float(d.size()) if d is Array else J.length_(d))) else (float(d.size()) if d is Array else J.length_(d)))
			J.fcall(ok, [(J.mc_every(d, _f25) if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)) else _t26), "owned: ordinary gear instead"])
			var _f27 = func(x_6 = null):
				return (not J.eq((x_6.get("id") if x_6 is Dictionary else J.g(x_6, "id")), "u0"))
			if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f27)
			else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f27))
			var _o28 = L_GameData.S
			var _t29 = J.n((_o28.get("uid") if _o28 is Dictionary else J.g(_o28, "uid")))
			if _o28 is Dictionary: _o28["uid"] = _t29 + 1.0
			else: J.sk(_o28, "uid", _t29 + 1.0)
			var _m = J.fcall(mkMinion, [{"armed": true, "eq": {"weapon": {"u": (_t29 + 1.0), "id": "u0"}, "armor": null, "relic": null}}])
			J.fcall(ok, [L_GameData.ownsItem("u0"), "gear on a minion counts"])
			J.fcall(ok, [(not J.mc_includes(L_GameData.rollDrops(b), "u0"))])
		J.fcall(test, ["Drops: a gate unique you already carry turns into ordinary gear; the odds were halved twice", _f22])
		var _f30 = func():
			var _f31 = func():
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"loot": [], "spoils": [], "events": [], "gold": 0.0}
				else: J.sk(L_GameData.S, "run", {"loot": [], "spoils": [], "events": [], "gold": 0.0})
				L_GameData.towerBossLoot(120.0, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "gold"), 4800.0])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "loot")), 1.0])
				J.fcall(eq, [J.g(J.gi(L_GameData.ITEM, J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "loot"), 0.0)), "tier"), 4.0])
			var _f32 = func():
				J.fcall(setLvl, [60.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 90.0)
				L_GameRuns.startTower(91.0)
				var r_2 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				if r_2 is Dictionary: r_2["tw"] = 100.0
				else: J.sk(r_2, "tw", 100.0)
				if r_2 is Dictionary: r_2["enemies"] = [J.fcall(foe, [{"hp": 0.0, "dead": true}])]
				else: J.sk(r_2, "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq, [J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 100.0])
				J.fcall(ok, [(r_2.get("cleared") if r_2 is Dictionary else J.g(r_2, "cleared"))])
				L_GameRuns.descend()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise", "no floor 101 from here"])
				L_GameRuns.returnTown()
				J.fcall(ok, [J.mc_includes(L_GameData.towerStarts(), 101.0)])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startTower(101.0)
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"), 101.0])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			var _f33 = func():
				J.fcall(setLvl, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq, [J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 1.0])
				L_GameRuns.descend()
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"), 2.0])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			var _f34 = func():
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 10.0)
				J.fcall(eq, [L_GameData.enrage(J.fcall(foe, [{"tw": 10.0, "boss": true}])), (1.0 + (2.0 * 0.07))])
				J.fcall(eq, [L_GameData.enrage(J.fcall(foe, [{"tw": 100.0, "boss": true}])), (1.0 + (2.0 * 0.12))])
				J.fcall(eq, [L_GameData.enrage(J.fcall(foe, [{"tw": 10.0}])), 1.0])
				J.fcall(eq, [L_GameData.enrage(J.fcall(foe, [{"boss": true}])), 1.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 5.0)
				J.fcall(eq, [L_GameData.enrage(J.fcall(foe, [{"tw": 10.0, "boss": true}])), 1.0])
			var _f35 = func():
				J.fcall(setLvl, [40.0])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "strength", 2000.0)
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution", 2000.0)
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				var n = 0.0
				while true:
					var _t37 = J.n(n)
					n = _t37 + 1.0
					if not (((_t37 < 400.0) and J.lt(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 10.0))):
						break
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
						L_GameRuns.act("strike")
						pass
					else:
						if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
							L_GameRuns.descend()
							pass
						else:
							break
							pass
					pass
				J.fcall(eq, [J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 10.0])
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "got"), "w1")])
				var _f38 = func(x_7 = null):
					return J.eq((x_7.get("id") if x_7 is Dictionary else J.g(x_7, "id")), "w1")
				J.fcall(ok, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f38)])
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "t10")])
			return J.fcall(J.get_global("steps"), [["abyssal wardens past 100 pay gold and a legendary", _f31], ["climbing records your best floor; floor 100 ends the climb; 101 starts from its checkpoint", _f32], ["going deeper climbs one floor", _f33], ["wardens grow angrier after turn 8", _f34], ["a strong necromancer beats floor 10 and takes its unique", _f35]])
		J.fcall(test, ["Tower: abyssal wardens past 100 pay gold and a legendary; climbing records your best floor; floor 100 ends the climb; 101 starts from its checkpoint (and 3 more)", _f30])
	J.fcall(_f1, [])
	var _f39 = func():
		var _d40 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d40.get("test") if _d40 is Dictionary else J.g(_d40, "test"))
		var ok_1 = (_d40.get("ok") if _d40 is Dictionary else J.g(_d40, "ok"))
		var eq_1 = (_d40.get("eq") if _d40 is Dictionary else J.g(_d40, "eq"))
		var near_1 = (_d40.get("near") if _d40 is Dictionary else J.g(_d40, "near"))
		var fix_1 = (_d40.get("fix") if _d40 is Dictionary else J.g(_d40, "fix"))
		var _seed__1 = (_d40.get("seed") if _d40 is Dictionary else J.g(_d40, "seed"))
		var fresh_1 = (_d40.get("fresh") if _d40 is Dictionary else J.g(_d40, "fresh"))
		var setLvl_1 = (_d40.get("setLvl") if _d40 is Dictionary else J.g(_d40, "setLvl"))
		var _foe_1 = (_d40.get("foe") if _d40 is Dictionary else J.g(_d40, "foe"))
		var mkMinion_1 = (_d40.get("mkMinion") if _d40 is Dictionary else J.g(_d40, "mkMinion"))
		var corpse_1 = (_d40.get("corpse") if _d40 is Dictionary else J.g(_d40, "corpse"))
		var renderAll_1 = (_d40.get("renderAll") if _d40 is Dictionary else J.g(_d40, "renderAll"))
		var cdx_1 = (_d40.get("cdx") if _d40 is Dictionary else J.g(_d40, "cdx"))
		var invariants_1 = (_d40.get("invariants") if _d40 is Dictionary else J.g(_d40, "invariants"))
		var _f41 = func(best = null):
			J.fcall(fresh_1, [45.0])
			J.fcall(setLvl_1, [45.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": (best if (best is Array or best is Dictionary or (best and best == best)) else 0.0)}
			else: J.sk(L_GameData.S, "rift", {"best": (best if (best is Array or best is Dictionary or (best and best == best)) else 0.0)})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		var riftReady = _f41
		var _f42 = func(n_1 = null, sig = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig", (sig if (sig is Array or sig is Dictionary or (sig and sig == sig)) else []))
			J.fcall(fix_1, [0.5])
			J.fcall(ok_1, [L_GameSkillsMarket.startRift(n_1), ("dive " + J.s(n_1))])
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var dive = _f42
		var _f43 = func(r_3 = null):
			if r_3 is Dictionary: r_3["room"] = (J.n((r_3.get("rooms") if r_3 is Dictionary else J.g(r_3, "rooms"))) - 1.0)
			else: J.sk(r_3, "room", (J.n((r_3.get("rooms") if r_3 is Dictionary else J.g(r_3, "rooms"))) - 1.0))
			L_GameRuns.spawnRoom()
			var _f44 = func(e_3 = null):
				return (e_3.get("boss") if e_3 is Dictionary else J.g(e_3, "boss"))
			return J.mc_find((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), _f44)
		var toBoss = _f43
		var _f45 = func():
			J.fcall(riftReady, [4.0])
			J.fcall(eq_1, [L_GameRift.sigOpenN(), 0.0])
			J.fcall(ok_1, [(not J.t(L_GameRift.toggleSigil("iron"))), "none yet"])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", 5.0)
			J.fcall(eq_1, [L_GameRift.sigOpenN(), 3.0])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", 15.0)
			J.fcall(eq_1, [L_GameRift.sigOpenN(), 5.0])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", 99.0)
			J.fcall(eq_1, [L_GameRift.sigOpenN(), (float(L_GameRift.SIGIL_IDS.size()) if L_GameRift.SIGIL_IDS is Array else J.length_(L_GameRift.SIGIL_IDS))])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", 5.0)
			J.fcall(ok_1, [(not J.t(L_GameRift.toggleSigil("mirror"))), "the fourth is locked"])
			var _f46 = func(k = null):
				return J.fcall(ok_1, [L_GameRift.toggleSigil(k)])
			J.mc_forEach(["iron", "hungry", "hands"], _f46)
			J.fcall(eq_1, [J.length_(L_GameRift.sigPicked()), 3.0])
			J.fcall(ok_1, [L_GameRift.toggleSigil("iron"), "off again"])
			J.fcall(eq_1, [J.mc_join(L_GameRift.sigPicked()), "hungry,hands"])
			J.fcall(near_1, [L_GameRift.riftRew(["iron", "hungry", "hands"]), 1.75, 1.0e-9])
			J.fcall(ok_1, [(not J.t(L_GameRift.unlockSigil())), "no shards"])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", L_GameRift.SHARD_UNLOCK)
			J.fcall(eq_1, [L_GameRift.unlockSigil(), "mirror"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards"), 0.0])
			J.fcall(ok_1, [L_GameRift.sigOpen("mirror")])
			J.fcall(eq_1, [L_GameRift.unlockCost(), (2.0 * J.n(L_GameRift.SHARD_UNLOCK))])
			var r_4 = J.fcall(dive, [1.0, ["hungry", "hands"]])
			J.fcall(eq_1, [J.mc_join((r_4.get("sig") if r_4 is Dictionary else J.g(r_4, "sig"))), "hungry,hands"])
			var _f47 = func(l = null):
				return J.mc_test(_RE2, (l.get("m") if l is Dictionary else J.g(l, "m")))
			J.fcall(ok_1, [J.mc_some((r_4.get("log") if r_4 is Dictionary else J.g(r_4, "log")), _f47)])
			J.fcall(eq_1, [L_GamePlayer.T_("sig_hands"), 1.0])
		J.fcall(test_1, ["Sigils: three open at depth 5 and one more every 5; up to three a dive; shards open one early", _f45])
		var _f48 = func():
			J.fcall(riftReady, [99.0])
			J.fcall(dive, [1.0, []])
			var a0 = L_GameData.foeArmor()
			var c0 = L_GamePlayer.critChance()
			var f0 = L_GameGateRules.foeCrit()
			var n0 = J.length_(L_GameRuns.buildRoom(1.0, "fight"))
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			var h0 = L_GameRuns.healAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 100.0)
			J.fcall(dive, [1.0, ["iron", "thin", "hands"]])
			J.fcall(ok_1, [J.gt(L_GameData.foeArmor(), a0), "Iron Sky"])
			J.fcall(near_1, [L_GamePlayer.critChance(), J.add(c0, L_GameRift.SIG_CRIT), 1.0e-9])
			J.fcall(near_1, [L_GameGateRules.foeCrit(), J.add(f0, L_GameRift.SIG_CRIT), 1.0e-9])
			J.fcall(fix_1, [0.5])
			J.fcall(eq_1, [J.length_(L_GameRuns.buildRoom(1.0, "fight")), J.add(n0, 1.0), "Many Hands"])
			J.fcall(dive, [1.0, ["hungry"]])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			J.fcall(eq_1, [L_GameRuns.healAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 100.0), J.m_round((J.n(h0) * J.n(L_GameRift.SIG_HEAL))), "Hungry Dark"])
			J.fcall(mkMinion_1, [{"lvl": 40.0}])
			J.fcall(mkMinion_1, [{"lvl": 40.0, "role": "vanguard"}])
			J.fcall(dive, [1.0, ["wounds", "typed"]])
			var _f49 = func(m_1 = null):
				return J.fcall(eq_1, [(m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), J.m_max_v([1.0, J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GameRift.SIG_WOUND)))]), "Old Wounds"])
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f49)
			J.fcall(ok_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sigT")])
			var _t51 = J.gi(L_GameData.placeRes(), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sigT"))
			var _t52 = J.gi(L_GameData.riftRes(1.0), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sigT"))
			J.fcall(near_1, [(J.n(_t51) - J.n((_t52 if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else 0.0))), L_GameRift.SIG_RES, 1.0e-9, "Typed Dark"])
			J.fcall(dive, [1.0, ["short"]])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			var g = 0.0
			var i = 0.0
			var _first53 = true
			while true:
				if not _first53:
					i = J.n(i) + 1.0
					pass
				_first53 = false
				if not (J.lt(i, 10.0)):
					break
				var _m0 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				g = J.add(g, L_GameRift.sigRegen(10.0))
				pass
			J.fcall(eq_1, [g, 70.0, "Short Breath: 30% less"])
			J.fcall(dive, [1.0, ["loud"]])
			var e_4 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			L_GameRuns.hurtFoe(e_4, 1000000000.0)
			J.fcall(fix_1, [0.99])
			L_GameRuns.checkDeaths()
			J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")), 0.0, "Loud Grave"])
			J.fcall(dive, [1.0, ["named"]])
			var b_1 = J.fcall(toBoss, [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))])
			J.fcall(ok_1, [(b_1.get("phase2") if b_1 is Dictionary else J.g(b_1, "phase2")), "Named"])
			J.fcall(dive, [1.0, ["mirror"]])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 10000.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			var hp0 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
			L_GameSkillsMarket.useSkill("spear", J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
			var _f54 = func(l_1 = null):
				return J.mc_test(_RE3, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")))
			J.fcall(ok_1, [(J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp0) if J.t(J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp0)) else J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f54)), "Mirror"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			var hp1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
			L_GameSkillsMarket.useSkill("spear", J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
			J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp1, "once a room"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRuns.startRun(0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sig", ["iron"])
			J.fcall(eq_1, [L_GameRift.hasSig("iron"), false, "not in a gate"])
			J.fcall(dive, [1.0, ["iron", "hungry", "hands"]])
			var xp0 = L_GameRuns.killXp(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sig", [])
			J.fcall(near_1, [J.div(J.n(xp0), J.n(L_GameRuns.killXp(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)))), 1.75, 0.02, "rewards x1.75"])
		J.fcall(test_1, ["Sigils: each changes its one rule, and only in the Rift", _f48])
		var _f55 = func():
			var _f56 = func(n_2 = null):
				return (not J.t(J.gi(L_GameRift.GUARD_BY, n_2)))
			var _f57 = func(n_3 = null):
				var _f58 = func(m_2 = null):
					return (not J.mc_includes(L_GameRift.GUARD_MV, m_2))
				return J.mc_every(J.g(J.gi(L_GameBossKits.BOSS_KIT, n_3), "moves"), _f58)
			J.fcall(ok_1, [J.mc_every(J.mc_filter(J.call_static("Object", "keys", [L_GameBossKits.BOSS_KIT]), _f56), _f57), "no guardian move shares an id with a master's"])
			J.fcall(eq_1, [J.g(J.new_obj("Set", [L_GameRift.GUARD_MV]), "size"), (float(L_GameRift.GUARD_MV.size()) if L_GameRift.GUARD_MV is Array else J.length_(L_GameRift.GUARD_MV))])
			J.fcall(riftReady, [9.0])
			J.fcall(eq_1, [L_GameRift.guardAt(4.0), null])
			J.fcall(eq_1, [J.g(L_GameRift.guardAt(5.0), "name"), "The Folded Knight"])
			J.fcall(eq_1, [J.g(L_GameRift.guardAt(10.0), "name"), "Mother of Gates"])
			J.fcall(eq_1, [J.g(L_GameRift.guardAt(35.0), "name"), "The Folded Knight"])
			var r_5 = J.fcall(dive, [5.0, ["iron", "hands"]])
			var g_1 = J.fcall(toBoss, [r_5])
			J.fcall(eq_1, [(g_1.get("name") if g_1 is Dictionary else J.g(g_1, "name")), "The Folded Knight"])
			J.fcall(ok_1, [(J.eq(J.mc_join((g_1.get("kit") if g_1 is Dictionary else J.g(g_1, "kit"))), "fold,gateedge") if J.t(((g_1.get("kit") if g_1 is Dictionary else J.g(g_1, "kit")) if J.t((g_1.get("guard") if g_1 is Dictionary else J.g(g_1, "guard"))) else (g_1.get("guard") if g_1 is Dictionary else J.g(g_1, "guard")))) else ((g_1.get("kit") if g_1 is Dictionary else J.g(g_1, "kit")) if J.t((g_1.get("guard") if g_1 is Dictionary else J.g(g_1, "guard"))) else (g_1.get("guard") if g_1 is Dictionary else J.g(g_1, "guard"))))])
			J.fcall(eq_1, [J.g((g_1.get("res") if g_1 is Dictionary else J.g(g_1, "res")), "phys"), 0.25])
			if g_1 is Dictionary: g_1["hp"] = 0.0
			else: J.sk(g_1, "hp", 0.0)
			J.fcall(fix_1, [0.99])
			L_GameRuns.checkDeaths()
			var _f59 = func(c = null):
				return (c.get("boss") if c is Dictionary else J.g(c, "boss"))
			J.fcall(eq_1, [J.length_(J.mc_filter((r_5.get("corpses") if r_5 is Dictionary else J.g(r_5, "corpses")), _f59)), 0.0, "no body"])
			var _f60 = func(e_5 = null):
				return J.call_static("Object", "assign", [e_5, {"hp": 0.0, "dead": true}])
			if r_5 is Dictionary: r_5["enemies"] = J.mc_map((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f60)
			else: J.sk(r_5, "enemies", J.mc_map((r_5.get("enemies") if r_5 is Dictionary else J.g(r_5, "enemies")), _f60))
			J.fcall(fix_1, [0.99])
			L_GameRuns.roomWon()
			J.fcall(ok_1, [(r_5.get("cleared") if r_5 is Dictionary else J.g(r_5, "cleared"))])
			J.fcall(eq_1, [L_GameRift.riftShards(), ((1.0 + 0.0) + 2.0), "1 for the guardian, 2 for the sigils"])
			J.fcall(eq_1, [L_GamePlayer.T_("guardians"), 1.0])
			var r2 = J.fcall(dive, [10.0])
			var m_3 = J.fcall(toBoss, [r2])
			J.fcall(eq_1, [(m_3.get("name") if m_3 is Dictionary else J.g(m_3, "name")), "Mother of Gates"])
		J.fcall(test_1, ["Guardians: every fifth depth ends in one, in turn; no body; shards for the guardian and the sigils", _f55])
		var _f61 = func():
			J.fcall(riftReady, [99.0])
			var a = J.fcall(mkMinion_1, [{"lvl": 40.0, "role": "vanguard"}])
			var b_2 = J.fcall(mkMinion_1, [{"lvl": 40.0, "role": "striker"}])
			L_GamePlayer.syncArmy()
			var r_6 = J.fcall(dive, [30.0])
			var g_2 = J.fcall(toBoss, [r_6])
			J.fcall(eq_1, [(g_2.get("name") if g_2 is Dictionary else J.g(g_2, "name")), "The Counting Dead"])
			var f0_1 = L_GameGateRules.rowOf(a)
			L_GameBossKits.fireKitMove(g_2, "fold")
			J.fcall(ok_1, [(not J.eq(L_GameGateRules.rowOf(a), f0_1)), "Fold"])
			L_GameBossKits.fireKitMove(g_2, "fold")
			J.fcall(eq_1, [L_GameGateRules.rowOf(a), f0_1])
			var hb = (b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp"))
			J.fcall(fix_1, [0.5])
			L_GameBossKits.fireKitMove(g_2, "gateedge")
			J.fcall(ok_1, [J.lt((b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp")), hb), "Edge of Gates: the back row"])
			var n0_1 = J.length_(L_GameRuns.liveFoes())
			L_GameBossKits.fireKitMove(g_2, "opendoor")
			J.fcall(ok_1, [J.gt(J.length_(L_GameRuns.liveFoes()), n0_1), "Open Door"])
			var _f62 = func(m_4 = null):
				if m_4 is Dictionary: m_4["hp"] = (m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp"))
				else: J.sk(m_4, "hp", (m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp")))
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f62)
			L_GameBossKits.fireKitMove(g_2, "closedoor")
			var _f63 = func(m_5 = null):
				return J.gt((m_5.get("lock") if m_5 is Dictionary else J.g(m_5, "lock")), (r_6.get("turn") if r_6 is Dictionary else J.g(r_6, "turn")))
			J.fcall(ok_1, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f63), "Close Door"])
			var _f64 = func(m_6 = null):
				if m_6 is Dictionary: m_6["lock"] = 0.0
				else: J.sk(m_6, "lock", 0.0)
				if m_6 is Dictionary: m_6["hp"] = (m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp"))
				else: J.sk(m_6, "hp", (m_6.get("maxHp") if m_6 is Dictionary else J.g(m_6, "maxHp")))
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f64)
			L_GameBossKits.fireKitMove(g_2, "delay")
			J.fcall(ok_1, [J.gt((r_6.get("silence") if r_6 is Dictionary else J.g(r_6, "silence")), 0.0), "Delay"])
			if g_2 is Dictionary: g_2["hp"] = 1.0
			else: J.sk(g_2, "hp", 1.0)
			L_GameBossKits.fireKitMove(g_2, "hymnbrass")
			J.fcall(ok_1, [J.gt((g_2.get("hp") if g_2 is Dictionary else J.g(g_2, "hp")), 1.0), "Litany"])
			var clean := J.n(g_2["hp"])
			g_2["hp"] = 1.0
			g_2["dots"] = {"blight": {"d": 1.0, "t": 2.0}}
			L_GameBossKits.fireKitMove(g_2, "hymnbrass")
			J.fcall(ok_1, [absf(J.n(g_2["hp"]) * 2.0 - clean) <= 2.0, "blight halves what a guardian mends"])
			g_2.erase("dots")
			if a is Dictionary: a["root"] = 0.0
			else: J.sk(a, "root", 0.0)
			L_GameBossKits.fireKitMove(g_2, "brassbell")
			J.fcall(ok_1, [J.gt((a.get("root") if a is Dictionary else J.g(a, "root")), (r_6.get("turn") if r_6 is Dictionary else J.g(r_6, "turn"))), "Brass Bell roots the front"])
			var _f65 = func(x_8 = null):
				return (J.gt((x_8.get("hp") if x_8 is Dictionary else J.g(x_8, "hp")), 0.0) if J.t((not J.t((x_8.get("boss") if x_8 is Dictionary else J.g(x_8, "boss"))))) else (not J.t((x_8.get("boss") if x_8 is Dictionary else J.g(x_8, "boss")))))
			var _t66 = J.mc_find((r_6.get("enemies") if r_6 is Dictionary else J.g(r_6, "enemies")), _f65)
			var e_6 = (_t66 if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else g_2)
			var h1 = (e_6.get("hp") if e_6 is Dictionary else J.g(e_6, "hp"))
			L_GameRuns.hurtFoe(e_6, 100.0, "phys")
			var d1 = (J.n(h1) - J.n((e_6.get("hp") if e_6 is Dictionary else J.g(e_6, "hp"))))
			L_GameBossKits.fireKitMove(g_2, "widen")
			J.fcall(near_1, [(r_6.get("widen") if r_6 is Dictionary else J.g(r_6, "widen")), L_GameRift.GUARD_WIDEN, 1.0e-9])
			var h2 = (e_6.get("hp") if e_6 is Dictionary else J.g(e_6, "hp"))
			L_GameRuns.hurtFoe(e_6, 100.0, "phys")
			J.fcall(ok_1, [J.ge((J.n(h2) - J.n((e_6.get("hp") if e_6 is Dictionary else J.g(e_6, "hp")))), d1), "Widen"])
			if r_6 is Dictionary: r_6["corpses"] = [J.fcall(corpse_1, []), J.fcall(corpse_1, [])]
			else: J.sk(r_6, "corpses", [J.fcall(corpse_1, []), J.fcall(corpse_1, [])])
			if g_2 is Dictionary: g_2["hp"] = 1.0
			else: J.sk(g_2, "hp", 1.0)
			L_GameBossKits.fireKitMove(g_2, "swallow")
			J.fcall(eq_1, [J.length_((r_6.get("corpses") if r_6 is Dictionary else J.g(r_6, "corpses"))), 1.0, "Swallow"])
			J.fcall(ok_1, [J.gt((g_2.get("hp") if g_2 is Dictionary else J.g(g_2, "hp")), 1.0)])
			if r_6 is Dictionary: r_6["cnt"] = {}
			else: J.sk(r_6, "cnt", {})
			var _f67 = func(m_7 = null):
				if m_7 is Dictionary: m_7["hp"] = (m_7.get("maxHp") if m_7 is Dictionary else J.g(m_7, "maxHp"))
				else: J.sk(m_7, "hp", (m_7.get("maxHp") if m_7 is Dictionary else J.g(m_7, "maxHp")))
				if m_7 is Dictionary: m_7["lock"] = 0.0
				else: J.sk(m_7, "lock", 0.0)
				if m_7 is Dictionary: m_7["root"] = 0.0
				else: J.sk(m_7, "root", 0.0)
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f67)
			J.fcall(fix_1, [0.01])
			var i_1 = 0.0
			var _first68 = true
			while true:
				if not _first68:
					i_1 = J.n(i_1) + 1.0
					pass
				_first68 = false
				if not (J.lt(i_1, 3.0)):
					break
				L_GameBossKits.fireKitMove(g_2, "count")
				pass
			var _f69 = func(m_8 = null):
				return J.le((m_8.get("hp") if m_8 is Dictionary else J.g(m_8, "hp")), 0.0)
			J.fcall(ok_1, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f69), "the third count fells"])
			if g_2 is Dictionary: g_2["hp"] = 1.0
			else: J.sk(g_2, "hp", 1.0)
			if r_6 is Dictionary: r_6["cnt"] = {"1": 2.0}
			else: J.sk(r_6, "cnt", {"1": 2.0})
			L_GameBossKits.fireKitMove(g_2, "tally")
			J.fcall(eq_1, [(g_2.get("hp") if g_2 is Dictionary else J.g(g_2, "hp")), (1.0 + J.m_round(((J.n((g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp"))) * J.n(L_GameRift.GUARD_TALLY)) * 2.0)))])
			var k_1 = {"twist": "doors", "abil": "opendoor", "kit": ["opendoor", "closedoor"], "kitIx": 0.0}
			L_GameRift.guardTwist(k_1)
			J.fcall(eq_1, [J.mc_join((k_1.get("kit") if k_1 is Dictionary else J.g(k_1, "kit"))), "opendoor,opendoor,closedoor"])
			if g_2 is Dictionary: g_2["twist"] = "brass"
			else: J.sk(g_2, "twist", "brass")
			if g_2 is Dictionary: g_2["hp"] = (g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp"))
			else: J.sk(g_2, "hp", (g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp")))
			L_GameRuns.hurtFoe(g_2, 10.0, "fire")
			J.fcall(eq_1, [(g_2.get("imm") if g_2 is Dictionary else J.g(g_2, "imm")), "fire", "Brass Skin"])
			var _f70 = func(x_9 = null):
				return J.gt((x_9.get("hp") if x_9 is Dictionary else J.g(x_9, "hp")), 0.0)
			var _t = J.mc_filter((r_6.get("enemies") if r_6 is Dictionary else J.g(r_6, "enemies")), _f70)
			if g_2 is Dictionary: g_2["base"] = "Brass Saint"
			else: J.sk(g_2, "base", "Brass Saint")
			if r_6 is Dictionary: r_6["turn"] = 3.0
			else: J.sk(r_6, "turn", 3.0)
			if r_6 is Dictionary: r_6["silence"] = 0.0
			else: J.sk(r_6, "silence", 0.0)
			L_GameBossKits.bossEndTurn()
			J.fcall(ok_1, [J.gt((r_6.get("silence") if r_6 is Dictionary else J.g(r_6, "silence")), 0.0), "Ringing"])
			if g_2 is Dictionary: g_2["base"] = "The Tear Itself"
			else: J.sk(g_2, "base", "The Tear Itself")
			var _t71 = L_GamePlayer.pMax()
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", _t71)
			var ph = _t71
			L_GameBossKits.bossEndTurn()
			J.fcall(ok_1, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ph), "the Rift shrinks"])
			J.fcall(invariants_1, ["guardians"])
		J.fcall(test_1, ["Guardians: every move, twist and hazard does what it says", _f61])
		var _f72 = func():
			J.fcall(riftReady, [9.0])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig", ["iron"])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", 4.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "rift"
			else: J.sk(L_UiIcons.ui, "gsub", "rift")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rd"] = 10.0
			else: J.sk(L_UiIcons.ui, "rd", 10.0)
			var h_1 = J.fcall(renderAll_1, ["rift"])
			var _t73 = J.mc_test(_RE4, h_1)
			var _t74 = (J.mc_test(_RE5, h_1) if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73)
			J.fcall(ok_1, [(J.mc_test(_RE6, h_1) if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74), "picker, guardian, multiplier"])
			J.mcall(L_UiInput.ACTIONS, "rsig", ["hungry"])
			J.fcall(eq_1, [J.mc_join(L_GameRift.sigPicked()), "iron,hungry"])
			var c_1 = J.fcall(cdx_1, ["rift"])
			var _t75 = J.mc_includes(c_1, "Typed Dark")
			var _t76 = (J.mc_includes(c_1, "The Counting Dead") if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75)
			J.fcall(ok_1, [(J.mc_includes(c_1, "Brass Skin") if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else _t76)])
			var g_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_1, [J.mc_join(J.g((g_3.get("rift") if g_3 is Dictionary else J.g(g_3, "rift")), "sig")), "iron,hungry"])
			J.fcall(eq_1, [J.g((g_3.get("rift") if g_3 is Dictionary else J.g(g_3, "rift")), "shards"), 4.0])
			J.fcall(eq_1, [J.mc_join(J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0}, "rift": {"best": 3.0, "sig": ["iron", "iron", "nope"], "shards": (-2.0), "junk": 1.0}}), "rift"), "sig")), "iron"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs77 = J.exc_save()
			var _f78 = func(s_1 = null):
				return J.fcall(ok_1, [(not J.eq(L_UiView.trText(s_1), s_1)), J.mc_slice(s_1, 0.0, 50.0)])
			J.mc_forEach(["Sigils on this dive: Iron Sky, Hungry Dark. Rewards x1.50.", "+3 Rift Shards (The Folded Knight and your sigils).", "The Folded Knight folds the field. Your front and back rows trade places.", "The Counting Dead counts Mn5: 2 of 3.", "The tear widens. Both sides now take 10% more damage.", "Brass Saint's brass hardens against fire.", J.g((L_GameRift.SIGILS.get("typed") if L_GameRift.SIGILS is Dictionary else J.g(L_GameRift.SIGILS, "typed")), "desc"), J.g((L_GameGateRules.BOSS_ABIL.get("swallow") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "swallow")), "desc"), J.g((L_GameBossKits.TWISTS.get("counttwo") if L_GameBossKits.TWISTS is Dictionary else J.g(L_GameBossKits.TWISTS, "counttwo")), "desc"), J.g((L_GameBossKits.HAZARDS.get("shrink") if L_GameBossKits.HAZARDS is Dictionary else J.g(L_GameBossKits.HAZARDS, "shrink")), "desc")], _f78)
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs77)
		J.fcall(test_1, ["Rift sigils and guardians: the Rift tab, the Codex, saves and Turkish", _f72])
	J.fcall(_f39, [])
	var _f79 = func():
		var _d80 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d80.get("test") if _d80 is Dictionary else J.g(_d80, "test"))
		var ok_2 = (_d80.get("ok") if _d80 is Dictionary else J.g(_d80, "ok"))
		var eq_2 = (_d80.get("eq") if _d80 is Dictionary else J.g(_d80, "eq"))
		var near_2 = (_d80.get("near") if _d80 is Dictionary else J.g(_d80, "near"))
		var fix_2 = (_d80.get("fix") if _d80 is Dictionary else J.g(_d80, "fix"))
		var seed__2 = (_d80.get("seed") if _d80 is Dictionary else J.g(_d80, "seed"))
		var fresh_2 = (_d80.get("fresh") if _d80 is Dictionary else J.g(_d80, "fresh"))
		var setLvl_2 = (_d80.get("setLvl") if _d80 is Dictionary else J.g(_d80, "setLvl"))
		var _mkMinion_2 = (_d80.get("mkMinion") if _d80 is Dictionary else J.g(_d80, "mkMinion"))
		var renderAll_2 = (_d80.get("renderAll") if _d80 is Dictionary else J.g(_d80, "renderAll"))
		var cdx_2 = (_d80.get("cdx") if _d80 is Dictionary else J.g(_d80, "cdx"))
		var _f81 = func(best_1 = null):
			J.fcall(fresh_2, [45.0])
			J.fcall(setLvl_2, [45.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": (best_1 if (best_1 is Array or best_1 is Dictionary or (best_1 and best_1 == best_1)) else 0.0)}
			else: J.sk(L_GameData.S, "rift", {"best": (best_1 if (best_1 is Array or best_1 is Dictionary or (best_1 and best_1 == best_1)) else 0.0)})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		var riftReady_1 = _f81
		var _f82 = func(n_4 = null, sig_1 = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig", (sig_1 if (sig_1 is Array or sig_1 is Dictionary or (sig_1 and sig_1 == sig_1)) else []))
			J.fcall(fix_2, [0.5])
			J.fcall(ok_2, [L_GameSkillsMarket.startRift(n_4), ("dive " + J.s(n_4))])
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var dive_1 = _f82
		var rb = [null]
		var _f83 = func(p_1 = null, d_1 = null):
			var _o84 = L_GameData.S
			var _t85 = J.n((_o84.get("uid") if _o84 is Dictionary else J.g(_o84, "uid")))
			if _o84 is Dictionary: _o84["uid"] = _t85 + 1.0
			else: J.sk(_o84, "uid", _t85 + 1.0)
			var it = {"u": (_t85 + 1.0), "id": J.g(J.gi(L_GameRift.rbPool(), 0.0), "id"), "rb": {"p": p_1, "d": d_1}}
			J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot"), it)
			return it
		rb[0] = _f83
		var _f86 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		var town = _f86
		var _f87 = func():
			J.fcall(riftReady_1, [30.0])
			J.fcall(town, [])
			J.fcall(eq_2, [L_GameRift.rbD("ward"), 0.0])
			J.fcall(eq_2, [L_GameRift.rbWard(), 1.0])
			J.fcall(rb[0], ["ward", 50.0])
			J.fcall(near_2, [L_GameRift.rbWard(), (1.0 - (J.n(L_GameRift.RB_WARD_MAX) * J.n(L_GameRift.RB_OUT))), 1.0e-9, "outside: 30%"])
			J.fcall(dive_1, [1.0])
			J.fcall(near_2, [L_GameRift.rbWard(), (1.0 - J.n(L_GameRift.RB_WARD_MAX)), 1.0e-9, "in the Rift: full"])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["equip"] = {"weapon": null, "armor": null, "relic": null}
			else: J.sk(L_GameData.S, "equip", {"weapon": null, "armor": null, "relic": null})
			J.fcall(rb[0], ["bulwark", 20.0])
			J.fcall(eq_2, [L_GameRift.rbBulwark(1000.0), J.m_round((1000.0 * (1.0 - ((20.0 * J.n(L_GameRift.RB_BULW)) * J.n(L_GameRift.RB_OUT)))))])
			J.fcall(dive_1, [1.0])
			J.fcall(eq_2, [L_GameRift.rbBulwark(1000.0), J.m_round((1000.0 * (1.0 - (20.0 * J.n(L_GameRift.RB_BULW)))))])
			var _o88 = L_GameData.S
			var _t89 = J.n((_o88.get("uid") if _o88 is Dictionary else J.g(_o88, "uid")))
			if _o88 is Dictionary: _o88["uid"] = _t89 + 1.0
			else: J.sk(_o88, "uid", _t89 + 1.0)
			var _f90 = func(d_2 = null):
				return (not J.eq((d_2.get("slot") if d_2 is Dictionary else J.g(d_2, "slot")), J.g(J.gi(L_GameData.ITEM, J.g(J.gi(L_GameRift.rbPool(), 0.0), "id")), "slot")))
			var s2 = {"u": (_t89 + 1.0), "id": J.g(J.mc_find(L_GameRift.rbPool(), _f90), "id"), "rb": {"p": "bulwark", "d": 40.0}}
			J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), J.g(J.gi(L_GameData.ITEM, (s2.get("id") if s2 is Dictionary else J.g(s2, "id"))), "slot"), s2)
			J.fcall(eq_2, [L_GameRift.rbD("bulwark"), 40.0, "the deeper one counts"])
			J.fcall(eq_2, [L_GameRift.rbBulwark(1000.0), J.m_round((1000.0 * (1.0 - (40.0 * J.n(L_GameRift.RB_BULW))))), "no stacking"])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["equip"] = {"weapon": null, "armor": null, "relic": null}
			else: J.sk(L_GameData.S, "equip", {"weapon": null, "armor": null, "relic": null})
			J.fcall(rb[0], ["descent", 40.0])
			J.fcall(eq_2, [L_GameRift.rbDescent(), 1.0, "Descent: Rift depths only"])
			J.fcall(dive_1, [10.0])
			J.fcall(near_2, [L_GameRift.rbDescent(), (1.0 + (10.0 * J.n(L_GameRift.RB_DESC))), 1.0e-9])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift", 99.0)
			J.fcall(near_2, [L_GameRift.rbDescent(), 1.2, 1.0e-9, "capped at d/2 %"])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["equip"] = {"weapon": null, "armor": null, "relic": null}
			else: J.sk(L_GameData.S, "equip", {"weapon": null, "armor": null, "relic": null})
			var w0 = L_GameRift.riftRew([])
			J.fcall(rb[0], ["walker", 25.0])
			J.fcall(near_2, [L_GameRift.riftRew([]), J.add(w0, (5.0 * J.n(L_GameRift.RB_WALK))), 1.0e-9, "Riftwalker"])
			J.fcall(near_2, [L_GameRift.rbGoldOut(), (1.0 + ((5.0 * J.n(L_GameRift.RB_WALK)) * J.n(L_GameRift.RB_OUT))), 1.0e-9])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["equip"] = {"weapon": null, "armor": null, "relic": null}
			else: J.sk(L_GameData.S, "equip", {"weapon": null, "armor": null, "relic": null})
			J.fcall(rb[0], ["lungs", 50.0])
			J.fcall(eq_2, [L_GameRift.rbLungs(3.0), 3.0, "outside: nothing"])
			J.fcall(dive_1, [20.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lf", 0.0)
			J.fcall(eq_2, [L_GameRift.rbLungs(3.0), (3.0 + J.m_floor(((J.n(L_GamePlayer.pMana()) * 20.0) * J.n(L_GameRift.RB_LUNG))))])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["equip"] = {"weapon": null, "armor": null, "relic": null}
			else: J.sk(L_GameData.S, "equip", {"weapon": null, "armor": null, "relic": null})
			J.fcall(rb[0], ["first", 25.0])
			J.fcall(dive_1, [1.0])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())
			var m0_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			var t_1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			J.fcall(ok_2, [L_GameSkillsMarket.useSkill("spear", t_1)])
			J.fcall(eq_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), m0_1, "free"])
			J.fcall(eq_2, [L_GameSkillsMarket.skCd("spear"), 0.0, "no cooldown at depth 20+"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			var m1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			var _f91 = func(e_7 = null):
				return J.gt((e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp")), 0.0)
			var _t92 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f91)
			J.fcall(ok_2, [L_GameSkillsMarket.useSkill("spear", (_t92 if (_t92 is Array or _t92 is Dictionary or (_t92 and _t92 == _t92)) else t_1))])
			J.fcall(ok_2, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), m1), "only the first skill in a room"])
		J.fcall(test_2, ["Riftborn: each power grows with depth, works in full in the Rift and at 30% outside, and does not stack", _f87])
		var _f93 = func():
			var _f94 = func():
				J.fcall(riftReady_1, [30.0])
				var r_7 = J.fcall(dive_1, [5.0])
				if r_7 is Dictionary: r_7["room"] = (J.n((r_7.get("rooms") if r_7 is Dictionary else J.g(r_7, "rooms"))) - 1.0)
				else: J.sk(r_7, "room", (J.n((r_7.get("rooms") if r_7 is Dictionary else J.g(r_7, "rooms"))) - 1.0))
				var calls = [null]
				calls[0] = 0.0
				var R0 = J.g(J.builtin("Math"), "random")
				var _f95 = func():
					calls[0] = J.n(calls[0]) + 1.0
					return 0.5
				J.sk(J.builtin("Math"), "random", _f95)
				var _xs96 = J.exc_save()
				L_GameRift.rbDrop(r_7, true)
				pass
				J.sk(J.builtin("Math"), "random", R0)
				J.exc_restore(_xs96)
				J.fcall(eq_2, [calls[0], 0.0, "never Math.random"])
				var _f97 = func(i_2 = null):
					return (i_2.get("rb") if i_2 is Dictionary else J.g(i_2, "rb"))
				J.fcall(eq_2, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f97)), 0.0, "not before depth 10"])
				var r2_1 = J.fcall(dive_1, [10.0])
				if r2_1 is Dictionary: r2_1["room"] = (J.n((r2_1.get("rooms") if r2_1 is Dictionary else J.g(r2_1, "rooms"))) - 1.0)
				else: J.sk(r2_1, "room", (J.n((r2_1.get("rooms") if r2_1 is Dictionary else J.g(r2_1, "rooms"))) - 1.0))
				L_GameRift.rbDrop(r2_1, true)
				var _f98 = func(i_3 = null):
					return (i_3.get("rb") if i_3 is Dictionary else J.g(i_3, "rb"))
				var got = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f98)
				J.fcall(eq_2, [(float(got.size()) if got is Array else J.length_(got)), 1.0, "a guardian always leaves one"])
				J.fcall(eq_2, [J.g(J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "rb"), "d"), 10.0])
				J.fcall(ok_2, [J.gi(L_GameRift.RB_POW, J.g(J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "rb"), "p"))])
				J.fcall(eq_2, [J.g(J.gi(L_GameData.ITEM, J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "id")), "set"), 5.0])
				J.fcall(eq_2, [J.g(J.gi(L_GameData.ITEM, J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "id")), "tier"), 4.0])
				J.fcall(eq_2, [J.length_(J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "ro")), L_GamePhasesTown.lineMax((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)))])
				var _f99 = func(l_2 = null):
					return J.fcall(eq_2, [(l_2[1] if l_2 is Array and l_2.size() > 1 else J.gi(l_2, 1.0)), L_GamePhasesTown.rollMax((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), (l_2[0] if l_2 is Array and l_2.size() > 0 else J.gi(l_2, 0.0))), "best roll"])
				J.mc_forEach(J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "ro"), _f99)
				J.fcall(ok_2, [J.mc_includes((r2_1.get("spoils") if r2_1 is Dictionary else J.g(r2_1, "spoils")), J.g((got[0] if got is Array and got.size() > 0 else J.gi(got, 0.0)), "u"))])
				var n_5 = 0.0
				var i_4 = 0.0
				var _first100 = true
				while true:
					if not _first100:
						i_4 = J.n(i_4) + 1.0
						pass
					_first100 = false
					if not (J.lt(i_4, 400.0)):
						break
					var q = J.fcall(dive_1, [12.0])
					if q is Dictionary: q["room"] = 1.0
					else: J.sk(q, "room", 1.0)
					var _o101 = L_GameData.S
					var _t102 = J.add((_o101.get("uid") if _o101 is Dictionary else J.g(_o101, "uid")), 7.0)
					if _o101 is Dictionary: _o101["uid"] = _t102
					else: J.sk(_o101, "uid", _t102)
					var b_3 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
					L_GameRift.rbDrop(q, false)
					n_5 = J.add(n_5, (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) - J.n(b_3)))
					var _f103 = func(x_10 = null):
						return (not J.t((x_10.get("rb") if x_10 is Dictionary else J.g(x_10, "rb"))))
					if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f103)
					else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f103))
					pass
				J.fcall(ok_2, [(J.le(n_5, 40.0) if J.t(J.ge(n_5, 8.0)) else J.ge(n_5, 8.0)), ("about 5% of other rooms: " + J.s(n_5))])
			var _f104 = func():
				J.fcall(riftReady_1, [30.0])
				J.fcall(town, [])
				var it_1 = L_GameRift.makeRiftborn(45.0, 12345.0)
				J.fcall(ok_2, [((it_1.get("rb") if it_1 is Dictionary else J.g(it_1, "rb")) if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)) else it_1)])
				J.fcall(eq_2, [J.g((it_1.get("rb") if it_1 is Dictionary else J.g(it_1, "rb")), "d"), 45.0])
				J.fcall(ok_2, [(not J.t(L_GameRift.attune((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u"))))), "no shards"])
				J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", 100.0)
				J.fcall(ok_2, [L_GameRift.attune((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))])
				J.fcall(eq_2, [J.g((it_1.get("rb") if it_1 is Dictionary else J.g(it_1, "rb")), "d"), 50.0])
				J.fcall(eq_2, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards"), (100.0 - J.n(L_GameRift.RB_ATT_COST))])
				J.fcall(eq_2, [L_GameRift.attuneCost(it_1), (2.0 * J.n(L_GameRift.RB_ATT_COST))])
				J.fcall(eq_2, [L_GamePlayer.T_("rb50"), 1.0])
				L_GamePlayer.checkTitles()
				J.fcall(ok_2, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "r_attuned"), "Attuned"])
				var _o105 = L_GameData.S
				var _t106 = J.n((_o105.get("uid") if _o105 is Dictionary else J.g(_o105, "uid")))
				if _o105 is Dictionary: _o105["uid"] = _t106 + 1.0
				else: J.sk(_o105, "uid", _t106 + 1.0)
				var bad = {"u": (_t106 + 1.0), "id": J.g(J.gi(L_GameRift.rbPool(), 0.0), "id"), "rb": {"p": "nope", "d": 3.0}}
				J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), bad)
				var g_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				var _f107 = func(x_11 = null):
					return J.eq((x_11.get("u") if x_11 is Dictionary else J.g(x_11, "u")), (it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))
				var kept = J.mc_find((g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv")), _f107)
				var _f108 = func(x_12 = null):
					return J.eq((x_12.get("u") if x_12 is Dictionary else J.g(x_12, "u")), (bad.get("u") if bad is Dictionary else J.g(bad, "u")))
				var gone = J.mc_find((g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv")), _f108)
				J.fcall(eq_2, [J.call_static("JSON", "stringify", [(kept.get("rb") if kept is Dictionary else J.g(kept, "rb"))]), J.call_static("JSON", "stringify", [{"p": J.g((it_1.get("rb") if it_1 is Dictionary else J.g(it_1, "rb")), "p"), "d": 50.0, "a": 1.0}])])
				J.fcall(ok_2, [(not J.has_key(gone, "rb")), "unknown power dropped"])
				J.fcall(eq_2, [J.call_static("JSON", "stringify", [J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [g_4])])), "inv")]), J.call_static("JSON", "stringify", [(g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv"))]), "stable"])
				var _f109 = func(x_13 = null):
					return (not J.eq(x_13, bad))
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f109)
				else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f109))
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
				else: J.sk(L_UiIcons.ui, "tab", "gear")
				J.fcall(ok_2, [J.mc_test(_RE7, J.fcall(renderAll_2, ["gear2"])), "the card says so"])
			return J.fcall(J.get_global("steps"), [["drops from depth 10, always from a guardian, rolled without touching Math.random", _f94], ["attunement raises depth by 5 for a growing shard cost; saves keep it and drop bad marks", _f104]])
		J.fcall(test_2, ["Riftborn: drops from depth 10, always from a guardian, rolled without touching Math.random (and 1 more)", _f93])
		var _f110 = func():
			J.fcall(riftReady_1, [30.0])
			J.fcall(town, [])
			var p_2 = L_GameRift.weekPlan()
			J.fcall(eq_2, [J.length_((p_2.get("sig") if p_2 is Dictionary else J.g(p_2, "sig"))), 3.0])
			J.fcall(eq_2, [J.g(J.new_obj("Set", [(p_2.get("sig") if p_2 is Dictionary else J.g(p_2, "sig"))]), "size"), 3.0])
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [L_GameRift.weekPlan()]), J.call_static("JSON", "stringify", [p_2]), "fixed for the week"])
			var _o111 = L_GameData.S
			var _t112 = J.add((_o111.get("day") if _o111 is Dictionary else J.g(_o111, "day")), 7.0)
			if _o111 is Dictionary: _o111["day"] = _t112
			else: J.sk(_o111, "day", _t112)
			var _t113 = (not J.eq(J.call_static("JSON", "stringify", [L_GameRift.weekPlan()]), J.call_static("JSON", "stringify", [p_2])))
			J.fcall(ok_2, [(_t113 if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else true)])
			var _o114 = L_GameData.S
			var _t115 = (J.n((_o114.get("day") if _o114 is Dictionary else J.g(_o114, "day"))) - 7.0)
			if _o114 is Dictionary: _o114["day"] = _t115
			else: J.sk(_o114, "day", _t115)
			J.fcall(ok_2, [L_GameRift.startWeek()])
			var r_8 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(eq_2, [(r_8.get("rift") if r_8 is Dictionary else J.g(r_8, "rift")), 1.0])
			J.fcall(eq_2, [J.mc_join((r_8.get("sig") if r_8 is Dictionary else J.g(r_8, "sig"))), J.mc_join((p_2.get("sig") if p_2 is Dictionary else J.g(p_2, "sig")))])
			var _f116 = func(e_8 = null):
				return ((J.s((e_8.get("name") if e_8 is Dictionary else J.g(e_8, "name"))) + ":") + J.s((e_8.get("maxHp") if e_8 is Dictionary else J.g(e_8, "maxHp"))))
			var names = J.mc_join(J.mc_map((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies")), _f116))
			var _t117 = (not J.t(L_GameRuns.canRetry()))
			J.fcall(ok_2, [(_t117 if (_t117 is Array or _t117 is Dictionary or (_t117 and _t117 == _t117)) else (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat")))])
			J.fcall(town, [])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_2, [(not J.t(L_GameRift.startWeek())), "once a day"])
			var _o118 = L_GameData.S
			var _t119 = J.n((_o118.get("day") if _o118 is Dictionary else J.g(_o118, "day")))
			if _o118 is Dictionary: _o118["day"] = _t119 + 1.0
			else: J.sk(_o118, "day", _t119 + 1.0)
			J.sk(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "day", 0.0)
			J.fcall(ok_2, [L_GameRift.startWeek()])
			var _f120 = func(e_9 = null):
				return ((J.s((e_9.get("name") if e_9 is Dictionary else J.g(e_9, "name"))) + ":") + J.s((e_9.get("maxHp") if e_9 is Dictionary else J.g(e_9, "maxHp"))))
			J.fcall(eq_2, [J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f120)), names, "the same rooms"])
			var q_1 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var d_3 = 1.0
			var _first121 = true
			while true:
				if not _first121:
					d_3 = J.n(d_3) + 1.0
					pass
				_first121 = false
				if not (J.le(d_3, 10.0)):
					break
				J.fcall(eq_2, [(q_1.get("rift") if q_1 is Dictionary else J.g(q_1, "rift")), d_3])
				var _f122 = func(e_10 = null):
					if e_10 is Dictionary: e_10["hp"] = 0.0
					else: J.sk(e_10, "hp", 0.0)
				J.mc_forEach((q_1.get("enemies") if q_1 is Dictionary else J.g(q_1, "enemies")), _f122)
				J.fcall(fix_2, [0.99])
				L_GameRuns.roomWon()
				J.fcall(eq_2, [(q_1.get("event") if q_1 is Dictionary else J.g(q_1, "event")), null, "no events"])
				J.fcall(eq_2, [(q_1.get("doors") if q_1 is Dictionary else J.g(q_1, "doors")), null, "no doors"])
				J.fcall(eq_2, [(q_1.get("wkD") if q_1 is Dictionary else J.g(q_1, "wkD")), d_3])
				if J.lt(d_3, 10.0):
					J.fcall(ok_2, [L_GameRuns.descend()])
					pass
				if (d_3 is float and d_3 == 4.0):
					var _f123 = func(e_11 = null):
						return (e_11.get("guard") if e_11 is Dictionary else J.g(e_11, "guard"))
					J.fcall(ok_2, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f123), "a guardian on depth 5"])
					pass
				pass
			var sh = L_GameRift.riftShards()
			var _f124 = func(i_5 = null):
				return (i_5.get("rb") if i_5 is Dictionary else J.g(i_5, "rb"))
			var inv = J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f124))
			L_GameRuns.returnTown()
			J.fcall(eq_2, [L_GameRift.weekBest(), 10.0])
			J.fcall(eq_2, [L_GameRift.riftShards(), J.add(sh, 2.0), "a shard per 5 depths"])
			var _f125 = func(i_6 = null):
				return (i_6.get("rb") if i_6 is Dictionary else J.g(i_6, "rb"))
			J.fcall(eq_2, [J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f125)), J.add(inv, 1.0), "a Riftborn piece for the best"])
			J.fcall(eq_2, [L_GamePlayer.T_("weekBests"), 1.0])
			J.fcall(eq_2, [L_GameSkillsMarket.riftBest(), 30.0, "the Rift best is untouched"])
			var _o126 = L_GameData.S
			var _t127 = J.n((_o126.get("day") if _o126 is Dictionary else J.g(_o126, "day")))
			if _o126 is Dictionary: _o126["day"] = _t127 + 1.0
			else: J.sk(_o126, "day", _t127 + 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(ok_2, [L_GameRift.startWeek()])
			var _f128 = func(e_12 = null):
				if e_12 is Dictionary: e_12["hp"] = 0.0
				else: J.sk(e_12, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f128)
			J.fcall(fix_2, [0.99])
			L_GameRuns.roomWon()
			L_GameRuns.returnTown()
			J.fcall(eq_2, [L_GameRift.weekBest(), 10.0, "a worse dive keeps the best"])
			J.fcall(eq_2, [L_GamePlayer.T_("weekBests"), 1.0])
			var g_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.g(J.g((g_5.get("rift") if g_5 is Dictionary else J.g(g_5, "rift")), "wk"), "b"), 10.0])
			J.fcall(eq_2, [J.g(J.g((g_5.get("rift") if g_5 is Dictionary else J.g(g_5, "rift")), "wk"), "top"), 10.0])
		J.fcall(test_2, ["Weekly dive: seeded rooms, three fixed sigils, once a day, one room a depth, a guardian every fifth, best and pay", _f110])
		var _f129 = func():
			J.fcall(riftReady_1, [30.0])
			var ids = J.new_obj("Set", [])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 0.0, 1.0)
			L_GameRuns.startRun(0.0)
			var i_7 = 0.0
			var _first130 = true
			while true:
				if not _first130:
					i_7 = J.n(i_7) + 1.0
					pass
				_first130 = false
				if not (J.lt(i_7, 400.0)):
					break
				var e_13 = L_GameGateRules.rollEvent()
				if (e_13 is Array or e_13 is Dictionary or (e_13 and e_13 == e_13)):
					J.mc_add(ids, (e_13.get("id") if e_13 is Dictionary else J.g(e_13, "id")))
					pass
				pass
			var _f131 = func(k_2 = null):
				return J.g(J.gi(L_GameGateRules.EVENTS, k_2), "rift")
			J.fcall(ok_2, [(not J.mc_some(J.concat_all([J.to_array(ids)]), _f131)), "never in the gates"])
			var _f132 = func(k_3 = null):
				return (not J.t(J.g(J.gi(L_GameGateRules.EVENTS, k_3), "rift")))
			J.fcall(eq_2, [J.length_(J.mc_filter(J.call_static("Object", "keys", [L_GameGateRules.EVENTS]), _f132)), (J.length_(J.call_static("Object", "keys", [L_GameGateRules.EVENTS])) - (float(L_GameRift.RIFT_EV_IDS.size()) if L_GameRift.RIFT_EV_IDS is Array else J.length_(L_GameRift.RIFT_EV_IDS)))])
			var r_9 = J.fcall(dive_1, [3.0])
			J.fcall(seed__2, [77.0])
			var seen = J.new_obj("Set", [])
			var i_8 = 0.0
			var _first133 = true
			while true:
				if not _first133:
					i_8 = J.n(i_8) + 1.0
					pass
				_first133 = false
				if not (J.lt(i_8, 300.0)):
					break
				var e_14 = L_GameGateRules.rollEvent()
				if ((e_14 is Array or e_14 is Dictionary or (e_14 and e_14 == e_14)) and J.t(J.g(J.gi(L_GameGateRules.EVENTS, (e_14.get("id") if e_14 is Dictionary else J.g(e_14, "id"))), "rift"))):
					J.mc_add(seen, (e_14.get("id") if e_14 is Dictionary else J.g(e_14, "id")))
					pass
				pass
			var _t134 = J.mc_has(seen, "rfold")
			var _t135 = (J.mc_has(seen, "rfrag") if (_t134 is Array or _t134 is Dictionary or (_t134 and _t134 == _t134)) else _t134)
			J.fcall(ok_2, [(J.mc_has(seen, "rshrine") if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else _t135), ("the Rift's own: " + J.s(J.concat_all([J.to_array(seen)])))])
			var _f136 = func(id_2 = null):
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
				else: J.sk(L_GameData.S, "mode", "raise")
				if r_9 is Dictionary: r_9["event"] = {"id": id_2}
				else: J.sk(r_9, "event", {"id": id_2})
			var ev = _f136
			J.fcall(ev, ["rfold"])
			J.fcall(ok_2, [L_GameGateRules.resolveEvent("skip")])
			J.fcall(eq_2, [(r_9.get("rift") if r_9 is Dictionary else J.g(r_9, "rift")), 5.0])
			J.fcall(ev, ["rshrine"])
			var m0_2 = L_GamePlayer.pMax()
			J.fcall(ok_2, [L_GameGateRules.resolveEvent("tear")])
			J.fcall(eq_2, [L_GamePlayer.pMax(), J.m_round((J.n(m0_2) * J.n(L_GameRift.TEAR_HP)))])
			J.fcall(near_2, [L_GameRift.riftRew(), J.add(1.0, L_GameRift.TEAR_REW), 1.0e-9])
			J.fcall(ev, ["rfrag"])
			J.fcall(ok_2, [L_GameGateRules.resolveEvent("read")])
			J.fcall(eq_2, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "fr"), 1.0])
			var i_9 = 0.0
			var _first137 = true
			while true:
				if not _first137:
					i_9 = J.n(i_9) + 1.0
					pass
				_first137 = false
				if not (J.lt(i_9, 3.0)):
					break
				J.fcall(ev, ["rfrag"])
				L_GameGateRules.resolveEvent("read")
				pass
			J.fcall(eq_2, [L_GameRift.fragN(), 4.0])
			J.fcall(ev, ["rfrag"])
			J.fcall(ok_2, [(not J.t(L_GameGateRules.resolveEvent("read"))), "all four read"])
			L_GamePlayer.checkTitles()
			J.fcall(ok_2, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "r_half"), "Other Half"])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Old Bones", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Old Bones", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}])
			J.fcall(ev, ["rmem"])
			J.fcall(ok_2, [L_GameGateRules.resolveEvent("raise")])
			var c_2 = J.gi((r_9.get("corpses") if r_9 is Dictionary else J.g(r_9, "corpses")), (J.length_((r_9.get("corpses") if r_9 is Dictionary else J.g(r_9, "corpses"))) - 1.0))
			J.fcall(ok_2, [(J.eq((c_2.get("mem") if c_2 is Dictionary else J.g(c_2, "mem")), "Old Bones") if J.t((c_2.get("free") if c_2 is Dictionary else J.g(c_2, "free"))) else (c_2.get("free") if c_2 is Dictionary else J.g(c_2, "free")))])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			J.fcall(fix_2, [0.01])
			L_GameRuns.tryRaise((c_2.get("id") if c_2 is Dictionary else J.g(c_2, "id")))
			var _f138 = func(m_9 = null):
				return J.eq((m_9.get("nick") if m_9 is Dictionary else J.g(m_9, "nick")), "Old Bones")
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f138), "it keeps its name"])
			J.fcall(ev, ["rmem"])
			J.fcall(ok_2, [L_GameGateRules.resolveEvent("free")])
		J.fcall(test_2, ["Rift events: only in a dive, never in the gates; each does what it says", _f129])
		var _f139 = func():
			J.fcall(riftReady_1, [30.0])
			J.fcall(town, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "rift"
			else: J.sk(L_UiIcons.ui, "gsub", "rift")
			var h_2 = J.fcall(renderAll_2, ["rift"])
			J.fcall(ok_2, [J.mc_test(_RE8, h_2), "the weekly dive"])
			J.fcall(ok_2, [J.mc_test(_RE9, h_2)])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", L_GameRift.RB_HEART)
			J.fcall(ok_2, [J.mc_test(_RE10, J.fcall(renderAll_2, ["rift2"]))])
			var k_4 = L_GameRift.buyHeart()
			J.fcall(ok_2, [(J.eq(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_4), 1.0) if (k_4 is Array or k_4 is Dictionary or (k_4 and k_4 == k_4)) else k_4)])
			J.fcall(eq_2, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards"), 0.0])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sig3_20", 1.0)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "weekBests", 10.0)
			L_GamePlayer.checkTitles()
			var _f140 = func(t_2 = null):
				return J.fcall(ok_2, [J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), t_2), t_2])
			J.mc_forEach(["r_six", "r_sigil3", "r_weekly"], _f140)
			var c_3 = J.fcall(cdx_2, ["rift"])
			var _t141 = J.mc_test(_RE11, c_3)
			var _t142 = (J.mc_test(_RE12, c_3) if (_t141 is Array or _t141 is Dictionary or (_t141 and _t141 == _t141)) else _t141)
			J.fcall(ok_2, [(J.mc_test(_RE13, c_3) if (_t142 is Array or _t142 is Dictionary or (_t142 and _t142 == _t142)) else _t142)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f143 = func(p_3 = null):
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameRift.RB_POW, p_3), "name")), J.g(J.gi(L_GameRift.RB_POW, p_3), "name"))), p_3])
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(J.mcall(J.gi(L_GameRift.RB_POW, p_3), "desc", [30.0])), J.mcall(J.gi(L_GameRift.RB_POW, p_3), "desc", [30.0]))), (J.s(p_3) + " desc")])
			J.mc_forEach(L_GameRift.RB_IDS, _f143)
			var _f144 = func(id_3 = null):
				var E_ = J.gi(L_GameGateRules.EVENTS, id_3)
				J.fcall(ok_2, [(not J.eq(L_UiView.trText((E_.get("name") if E_ is Dictionary else J.g(E_, "name"))), (E_.get("name") if E_ is Dictionary else J.g(E_, "name"))))])
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(J.g(E_, "text")), J.g(E_, "text"))), J.mc_slice(J.g(E_, "text"), 0.0, 30.0)])
				var _f145 = func(o = null):
					return J.fcall(ok_2, [(not J.eq(L_UiView.trText((o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0))), (o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0)))), J.mc_slice((o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0)), 0.0, 30.0)])
				J.mc_forEach(J.g(E_, "opts"), _f145)
			J.mc_forEach(L_GameRift.RIFT_EV_IDS, _f144)
			var _f146 = func(F = null):
				J.fcall(ok_2, [(not J.eq(L_UiView.trText((F.get("m") if F is Dictionary else J.g(F, "m"))), (F.get("m") if F is Dictionary else J.g(F, "m"))))])
				J.fcall(ok_2, [(not J.eq(L_UiView.trText((F.get("t") if F is Dictionary else J.g(F, "t"))), (F.get("t") if F is Dictionary else J.g(F, "t"))))])
			J.mc_forEach(L_GameRift.RIFT_FRAGS, _f146)
			var _f147 = func(id_4 = null):
				var _f148 = func(t_3 = null):
					return J.eq((t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id")), id_4)
				var T_ = J.mc_find(L_GamePlayer.TITLES, _f148)
				var _t149 = (not J.eq(L_UiView.trText((T_.get("name") if T_ is Dictionary else J.g(T_, "name"))), (T_.get("name") if T_ is Dictionary else J.g(T_, "name"))))
				J.fcall(ok_2, [((not J.eq(L_UiView.trText(J.g(T_, "req")), J.g(T_, "req"))) if (_t149 is Array or _t149 is Dictionary or (_t149 and _t149 == _t149)) else _t149), ((J.s(id_4) + " ") + J.s(J.g(T_, "req")))])
			J.mc_forEach(["r_six", "r_sigil3", "r_weekly", "r_attuned", "r_half"], _f147)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_2, ["Riftborn and the weekly dive: titles, the Rift tab, the Codex and Turkish", _f139])
	J.fcall(_f79, [])
	var _f150 = func():
		var _d151 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d151.get("test") if _d151 is Dictionary else J.g(_d151, "test"))
		var ok_3 = (_d151.get("ok") if _d151 is Dictionary else J.g(_d151, "ok"))
		var eq_3 = (_d151.get("eq") if _d151 is Dictionary else J.g(_d151, "eq"))
		var near_3 = (_d151.get("near") if _d151 is Dictionary else J.g(_d151, "near"))
		var fresh_3 = (_d151.get("fresh") if _d151 is Dictionary else J.g(_d151, "fresh"))
		var mkMinion_3 = (_d151.get("mkMinion") if _d151 is Dictionary else J.g(_d151, "mkMinion"))
		var clr = [null]
		var _f152 = func(n_6 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {})
			var i_10 = 0.0
			var _first153 = true
			while true:
				if not _first153:
					i_10 = J.n(i_10) + 1.0
					pass
				_first153 = false
				if not (J.lt(i_10, n_6)):
					break
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_10, 1.0)
				pass
		clr[0] = _f152
		var _f154 = func():
			var _f155 = func():
				J.fcall(fresh_3, [40.0])
				J.fcall(clr[0], [3.0])
				var g_6 = L_GameDeep.dpFoldOpen(30.0)
				J.fcall(ok_3, [(J.lt(g_6, 3.0) if J.t(J.ge(g_6, 0.0)) else J.ge(g_6, 0.0)), "a cleared gate"])
				J.fcall(eq_3, [L_GamePlayer.T_("dpFolds"), 1.0])
				J.fcall(ok_3, [L_GameDeep.dpFold(g_6)])
				J.fcall(ok_3, [(not J.t(L_GameDeep.dpFold(J.mod(J.add(g_6, 1.0), 3.0))))])
				J.fcall(ok_3, [J.mc_test(_RE14, L_GameDeep.dpGateLine(g_6))])
				var s0 = L_GameRift.riftShards()
				var n0_2 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
				var r_10 = {"di": g_6, "events": []}
				J.fcall(ok_3, [L_GameDeep.dpFoldClear(r_10)])
				J.fcall(eq_3, [(J.n(L_GameRift.riftShards()) - J.n(s0)), 1.0])
				J.fcall(ok_3, [J.gt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), n0_2), "a Riftborn piece"])
				J.fcall(ok_3, [(not J.t(L_GameDeep.dpFold(g_6)))])
				J.fcall(ok_3, [(not J.t(L_GameDeep.dpFoldClear(r_10))), "once"])
				L_GameDeep.dpFoldOpen(5.0)
				var f_1 = J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "fold")
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add((f_1.get("until") if f_1 is Dictionary else J.g(f_1, "until")), 1.0)
				else: J.sk(L_GameData.S, "day", J.add((f_1.get("until") if f_1 is Dictionary else J.g(f_1, "until")), 1.0))
				J.fcall(ok_3, [(not J.t(L_GameDeep.dpFold((f_1.get("g") if f_1 is Dictionary else J.g(f_1, "g"))))), "gone after 3 days"])
				J.fcall(eq_3, [L_GameDeep.dpGateLine((f_1.get("g") if f_1 is Dictionary else J.g(f_1, "g"))), ""])
				J.fcall(fresh_3, [])
				J.fcall(clr[0], [0.0])
				J.fcall(eq_3, [L_GameDeep.dpFoldOpen(30.0), null, "no cleared gate, no door"])
			var _f156 = func():
				J.fcall(fresh_3, [40.0])
				if J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"):
					return null
				L_GameVillages.VIL_ON = true
				var a0_1 = J.g(L_GameVillages.vil("aldric"), "st")
				var g0 = J.g(L_GameVillages.vil("grey"), "st")
				L_GameDeep.dpRiftVil({"rift": 20.0})
				J.fcall(eq_3, [J.g(L_GameVillages.vil("aldric"), "st"), a0_1, "20 is not past 20"])
				L_GameDeep.dpRiftVil({"rift": 21.0})
				J.fcall(eq_3, [J.g(L_GameVillages.vil("aldric"), "st"), J.add(a0_1, L_GameDeep.DP_RIFT_ALD)])
				J.fcall(eq_3, [J.g(L_GameVillages.vil("grey"), "st"), J.add(g0, L_GameDeep.DP_RIFT_GREY)])
				L_GameDeep.dpRiftVil({"rift": 30.0})
				J.fcall(eq_3, [J.g(L_GameVillages.vil("grey"), "st"), J.add(g0, L_GameDeep.DP_RIFT_GREY), "once a day"])
				L_GameResearch.RESEARCH_ON = true
				if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 0.0}
				else: J.sk(L_GameData.S, "rift", {"best": 0.0})
				J.del((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "sg")
				J.fcall(eq_3, [L_GameDeep.dpSigils(), 0.0, "the first call counts"])
				var rp = J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0)
				J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", L_GameRift.SIGIL_AT)
				J.fcall(ok_3, [J.gt(L_GameRift.sigOpenN(), 0.0)])
				L_GameDeep.dpSigils()
				J.fcall(eq_3, [(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0) - J.n(rp)), (J.n(L_GameDeep.DP_SIG_RP) * J.n(L_GameRift.sigOpenN()))])
				J.fcall(eq_3, [L_GameDeep.dpSigils(), 0.0])
			return J.fcall(J.get_global("steps"), [["a new weekly best opens one fold door for 3 days; clearing that gate pays a shard and a Riftborn piece, once", _f155], ["a dive past 20 tears the sky over Saint Aldric's and pays Greyhollow, once a day; sigils pay research points", _f156]])
		J.fcall(test_3, ["Deep places: a new weekly best opens one fold door for 3 days; clearing that gate pays a shard and a Riftborn piece, once (and 1 more)", _f154])
		var _f157 = func():
			var _f158 = func():
				J.fcall(fresh_3, [40.0])
				J.fcall(eq_3, [L_GameDeep.dpUpKey(), null])
				L_GameDeep.dpTowerMile(24.0, 26.0)
				J.fcall(eq_3, [L_GamePlayer.T_("dpMile"), 1.0])
				L_GameDeep.dpTowerMile(26.0, 27.0)
				J.fcall(eq_3, [L_GamePlayer.T_("dpMile"), 1.0, "once"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0, "forge": 1.0}])
				else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0, "forge": 1.0}]))
				var k_5 = L_GameDeep.dpUpKey()
				var _f159 = func(b_4 = null):
					return J.le(L_GameDread.upkeepOf(b_4), L_GameDread.upkeepOf(k_5))
				J.fcall(ok_3, [((not (k_5 is Array or k_5 is Dictionary or (k_5 and k_5 == k_5))) if J.t((not (k_5 is Array or k_5 is Dictionary or (k_5 and k_5 == k_5)))) else J.mc_every(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f159))])
				var _o160 = L_GameData.S
				var _t161 = J.add((_o160.get("day") if _o160 is Dictionary else J.g(_o160, "day")), J.add(L_GameDeep.DP_UP_DAYS, 1.0))
				if _o160 is Dictionary: _o160["day"] = _t161
				else: J.sk(_o160, "day", _t161)
				J.fcall(eq_3, [L_GameDeep.dpUpKey(), null])
				if L_GameData.S is Dictionary: L_GameData.S["tower"] = {"best": 80.0}
				else: J.sk(L_GameData.S, "tower", {"best": 80.0})
				J.fcall(eq_3, [L_GameDeep.dpClimbF(), 0.0])
				L_GameDeep.dpClimb()
				J.fcall(eq_3, [L_GameDeep.dpClimbF(), 5.0])
				L_GameDeep.dpClimb()
				L_GameDeep.dpClimb()
				J.fcall(eq_3, [L_GameDeep.dpClimbF(), L_GameDeep.DP_CLIMB_MAX])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 80.0)
				J.fcall(ok_3, [J.gi(J.gi(J.mcall((L_GameAbbey.ABBEY_KEYS.get("deep") if L_GameAbbey.ABBEY_KEYS is Dictionary else J.g(L_GameAbbey.ABBEY_KEYS, "deep")), "parts", []), 1.0), 1.0), "80 + 10 climbed = 90"])
				var t_4 = J.gi((L_GameData.TW_MOBS[0] if L_GameData.TW_MOBS is Array and L_GameData.TW_MOBS.size() > 0 else J.gi(L_GameData.TW_MOBS, 0.0)), 0.0)
				J.fcall(eq_3, [J.g(L_GameWorkshop.kindInfo(t_4), "g"), 5.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 50.0)
				J.fcall(eq_3, [J.g(L_GameWorkshop.kindInfo(t_4), "g"), 4.0])
				L_GameDeep.DEEP_ON = false
				var _xs162 = J.exc_save()
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 99.0)
				pass
				if J.exc == null:
					J.fcall(eq_3, [J.g(L_GameWorkshop.kindInfo(t_4), "g"), 4.0])
					pass
					if J.exc == null:
						J.fcall(eq_3, [L_GameDeep.dpClimbF(), 0.0])
						pass
				L_GameDeep.DEEP_ON = true
				J.exc_restore(_xs162)
			var _f163 = func():
				J.fcall(fresh_3, [40.0])
				J.fcall(clr[0], [6.0])
				J.fcall(eq_3, [L_GameDeep.dpParDi(), (-1.0)])
				var di = 2.0
				if L_GameData.S is Dictionary: L_GameData.S["trials"] = {"cur": {"w": L_GameRivalTrials.trialWeek(), "di": di, "tier": 0.0, "mods": []}, "day": 0.0, "log": [{"w": L_GameRivalTrials.trialWeek(), "di": di, "t": 0.0, "s": 6.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "paid": 1.0, "hp": 1.0}], "best": null}
				else: J.sk(L_GameData.S, "trials", {"cur": {"w": L_GameRivalTrials.trialWeek(), "di": di, "tier": 0.0, "mods": []}, "day": 0.0, "log": [{"w": L_GameRivalTrials.trialWeek(), "di": di, "t": 0.0, "s": 6.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "paid": 1.0, "hp": 1.0}], "best": null})
				J.fcall(eq_3, [L_GameDeep.dpParDi(), di])
				J.fcall(near_3, [L_GameDeep.dpExpK({"k": "gate", "di": di}), L_GameDeep.DP_PAR_EXP, 1.0e-9])
				J.fcall(eq_3, [L_GameDeep.dpExpK({"k": "gate", "di": 1.0}), 0.0])
				J.fcall(eq_3, [L_GameDeep.dpStudyK(J.gi(J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), 0.0), 0.0)), 2.0])
				J.fcall(eq_3, [L_GameDeep.dpStudyK("Nobody"), 1.0])
				if (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")):
					L_GameVillages.VIL_ON = true
					var v = L_GameDeep.dpNearVil(di)
					J.fcall(ok_3, [J.gi(L_GameVillages.VILLAGES, v)])
					var s0_1 = J.g(L_GameVillages.vil(v), "st")
					var r_11 = {"di": di, "events": []}
					L_GameDeep.dpParVil(r_11)
					J.fcall(eq_3, [J.g(L_GameVillages.vil(v), "st"), J.add(s0_1, L_GameDeep.DP_PAR_STAND)])
					J.fcall(ok_3, [J.length_((r_11.get("events") if r_11 is Dictionary else J.g(r_11, "events")))])
					pass
				J.sk(J.gi(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "log"), 0.0), "hp", 0.0)
				J.fcall(eq_3, [L_GameDeep.dpParDi(), (-1.0), "no par this week"])
			return J.fcall(J.get_global("steps"), [["milestone floors pay the costliest upkeep for a week; apprentices climb toward the key; deep climbers sew Tower parts at the Throne's tier", _f158], ["a Trial at par pays its nearest village and guides the week's expeditions and studies to its gate", _f163]])
		J.fcall(test_3, ["Deep places: milestone floors pay the costliest upkeep for a week; apprentices climb toward the key; deep climbers sew Tower parts at the Throne's tier (and 1 more)", _f157])
		var _f164 = func():
			var _f165 = func():
				J.fcall(fresh_3, [40.0])
				var m_10 = J.fcall(mkMinion_3, [{"lvl": 20.0, "stage": 2.0}])
				if m_10 is Dictionary: m_10["nick"] = "Quill"
				else: J.sk(m_10, "nick", "Quill")
				J.fcall(ok_3, [L_GameDeep.dpUnwritten(m_10)])
				var e_15 = J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)
				J.fcall(eq_3, [(e_15.get("nick") if e_15 is Dictionary else J.g(e_15, "nick")), "Quill"])
				J.fcall(eq_3, [(e_15.get("uw") if e_15 is Dictionary else J.g(e_15, "uw")), 1.0])
				J.fcall(eq_3, [(e_15.get("hs") if e_15 is Dictionary else J.g(e_15, "hs")), 1.0])
				J.fcall(eq_3, [L_GamePhasesTown.memWhere(e_15), "Unwritten in Vane Abbey"])
				J.fcall(ok_3, [L_GameLines.lineCan(m_10)])
				var _f166 = func(x_14 = null):
					return ((x_14.get("dbl") if x_14 is Dictionary else J.g(x_14, "dbl")) if J.t(J.eq((x_14.get("n") if x_14 is Dictionary else J.g(x_14, "n")), "Quill")) else J.eq((x_14.get("n") if x_14 is Dictionary else J.g(x_14, "n")), "Quill"))
				J.fcall(ok_3, [J.mc_some(L_GameLines.lineOf(L_GameLines.lineKind(m_10)), _f166)])
				var t0 = L_GameSiege2.siegeTier()
				var r_12 = {"di": L_GameData.ABBEY, "events": []}
				L_GameDeep.dpHunger(r_12)
				J.fcall(eq_3, [J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "hs"), 1.0])
				J.fcall(ok_3, [J.length_((r_12.get("events") if r_12 is Dictionary else J.g(r_12, "events")))])
				if (L_GameSiege2.STIERS_ON is Array or L_GameSiege2.STIERS_ON is Dictionary or (L_GameSiege2.STIERS_ON and L_GameSiege2.STIERS_ON == L_GameSiege2.STIERS_ON)):
					J.fcall(eq_3, [L_GameSiege2.siegeTier(), J.m_max_v([1.0, (J.n(t0) - 1.0)])])
					pass
				L_GameDeep.dpHunger({"di": L_GameData.ABBEY, "events": []})
				J.fcall(eq_3, [L_GamePlayer.T_("dpHunger"), 1.0, "once a cycle"])
				L_GameDeep.dpSiegeDone()
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "hs")))])
				J.fcall(eq_3, [L_GameSiege2.siegeTier(), t0])
				L_GameDeep.dpHunger({"di": 2.0})
				J.fcall(eq_3, [L_GamePlayer.T_("dpHunger"), 1.0])
				J.fcall(eq_3, [L_GameDeep.dpRegRP(), 0.0])
				var _f167 = func(d_4 = null):
					return J.eq((d_4.get("set") if d_4 is Dictionary else J.g(d_4, "set")), L_GameData.ABBEY)
				var _f168 = func(d_5 = null, i_11 = null, A_ = null):
					var _f169 = func(x_15 = null):
						return J.eq((x_15.get("slot") if x_15 is Dictionary else J.g(x_15, "slot")), (d_5.get("slot") if d_5 is Dictionary else J.g(d_5, "slot")))
					return J.eq(J.mc_findIndex(A_, _f169), i_11)
				var ids_1 = J.mc_slice(J.mc_filter(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f167), _f168), 0.0, 3.0)
				if J.eq((float(ids_1.size()) if ids_1 is Array else J.length_(ids_1)), 3.0):
					if L_GameData.S is Dictionary: L_GameData.S["equip"] = {}
					else: J.sk(L_GameData.S, "equip", {})
					var _f170 = func(d_6 = null):
						var _o171 = L_GameData.S
						var _t172 = J.n((_o171.get("uid") if _o171 is Dictionary else J.g(_o171, "uid")))
						if _o171 is Dictionary: _o171["uid"] = _t172 + 1.0
						else: J.sk(_o171, "uid", _t172 + 1.0)
						J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), (d_6.get("slot") if d_6 is Dictionary else J.g(d_6, "slot")), {"id": (d_6.get("id") if d_6 is Dictionary else J.g(d_6, "id")), "uid": (_t172 + 1.0)})
					J.mc_forEach(ids_1, _f170)
					J.fcall(eq_3, [L_GameGateRules.setCount(L_GameData.ABBEY), 3.0])
					J.fcall(eq_3, [L_GameDeep.dpRegRP(), L_GameDeep.DP_REG_RP])
					pass
			var _f173 = func():
				J.fcall(fresh_3, [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["dp"] = {"fold": {"g": 1.0, "until": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0), "d": 30.0}, "up": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0), "cl": 4.0, "sg": 3.0, "rv": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "hn": 1.0, "hs": 1.0, "junk": 5.0}
				else: J.sk(L_GameData.S, "dp", {"fold": {"g": 1.0, "until": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0), "d": 30.0}, "up": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0), "cl": 4.0, "sg": 3.0, "rv": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "hn": 1.0, "hs": 1.0, "junk": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Q", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "uw": 1.0, "hs": 1.0}]
				else: J.sk(L_GameData.S, "memorial", [{"nick": "Q", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 5.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "uw": 1.0, "hs": 1.0}])
				var o_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_3, [J.g(J.g((o_1.get("dp") if o_1 is Dictionary else J.g(o_1, "dp")), "fold"), "g"), 1.0])
				J.fcall(eq_3, [J.g((o_1.get("dp") if o_1 is Dictionary else J.g(o_1, "dp")), "cl"), 4.0])
				J.fcall(eq_3, [J.g((o_1.get("dp") if o_1 is Dictionary else J.g(o_1, "dp")), "hn"), 1.0])
				J.fcall(ok_3, [(not J.has_key((o_1.get("dp") if o_1 is Dictionary else J.g(o_1, "dp")), "junk"))])
				J.fcall(eq_3, [J.g(J.gi((o_1.get("memorial") if o_1 is Dictionary else J.g(o_1, "memorial")), 0.0), "uw"), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["dp"] = {"fold": {"g": 99.0, "until": 1.0, "d": 1.0}, "cl": 99.0}
				else: J.sk(L_GameData.S, "dp", {"fold": {"g": 99.0, "until": 1.0, "d": 1.0}, "cl": 99.0})
				var p_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_3, [(not J.t(J.g((p_4.get("dp") if p_4 is Dictionary else J.g(p_4, "dp")), "fold")))])
				J.fcall(eq_3, [J.g((p_4.get("dp") if p_4 is Dictionary else J.g(p_4, "dp")), "cl"), L_GameDeep.DP_CLIMB_MAX])
				if L_GameData.S is Dictionary: L_GameData.S["dp"] = [1.0]
				else: J.sk(L_GameData.S, "dp", [1.0])
				J.fcall(ok_3, [(not J.has_key(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "dp"))])
			return J.fcall(J.get_global("steps"), [["the crossed-out name is Unwritten in the Memorial with a double ancestor; the Hunger beaten once a cycle; the Regalia", _f165], ["the save keeps S.dp and the Unwritten tag, and drops what is bad", _f173]])
		J.fcall(test_3, ["Deep places: the crossed-out name is Unwritten in the Memorial with a double ancestor; the Hunger beaten once a cycle; the Regalia (and 1 more)", _f164])
	J.fcall(_f150, [])

static var _RE1 = J.re("already carry one", "")
static var _RE2 = J.re("Sigils on this dive", "")
static var _RE3 = J.re("back on you", "")
static var _RE4 = J.re("data-a=\"rsig\" data-k=\"iron\"", "")
static var _RE5 = J.re("Mother of Gates", "")
static var _RE6 = J.re("rewards x1\\.20", "")
static var _RE7 = J.re("Riftborn · depth 50|Riftborn &middot; depth 50", "")
static var _RE8 = J.re("Weekly dive", "")
static var _RE9 = J.re("data-a=\"wdive\"", "")
static var _RE10 = J.re("data-a=\"rheart\"", "")
static var _RE11 = J.re("Riftborn gear", "")
static var _RE12 = J.re("The weekly dive", "")
static var _RE13 = J.re("Rift events", "")
static var _RE14 = J.re("fold door", "")
