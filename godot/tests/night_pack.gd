# What you carry down into a night: one thing from every activity of the day (L_GamePack, scripts/night_rules.gd).
class_name LT_NightPack
extends RefCounted

const Crypt = preload("res://scripts/night_rules_crypt.gd")
const Night = preload("res://scripts/night.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var down := func(keys: Array) -> Crypt:
		var s := Crypt.new()
		s.start(0, 1)
		s.carry(keys)
		s.walk(1)
		s.choose(1)
		return s
	J.fcall(test, ["Carried down: every activity gives its own thing, one a day and three at most, and a save keeps them", func():
		J.fcall(J.g(h, "fresh"), [9.0])
		var S_: Dictionary = L_GameData.S
		for k in L_GamePack.THINGS:
			J.fcall(ok, [L_GamePack.BY.values().has(k), k + " comes from somewhere"])
		L_GamePlayer.tally("pitWins")
		L_GamePlayer.tally("pitWins")
		J.fcall(eq, [L_GamePack.count(S_, "chain"), 1, "one a day"])
		J.fcall(ok, [J.iter(S_.notices).any(func(n): return J.s(n.m).contains("Pit chain")), "and it is said"])
		for d in 5:
			S_["day"] += 1.0
			L_GamePlayer.tally("pitWins")
		J.fcall(eq, [L_GamePack.count(S_, "chain"), 3, "three at most"])
		var g = L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_)))
		J.fcall(eq, [L_GamePack.count(g, "chain"), 3])
		g["pack"] = {"have": {"chain": "x", "rope": 99.0, "sword": 1.0}, "day": 4.0}
		L_GamePack.fix(g)
		J.fcall(eq, [str(g.pack.have), str({"rope": 3.0}), "nonsense is dropped"])
		S_["iron"] = 1.0
		L_GamePlayer.tally("favors")
		J.fcall(eq, [L_GamePack.count(S_, "tallow"), 0, "Ironman has no nights"])])
	J.fcall(test, ["Carried down: a night takes three of them and uses them up; Grave earth makes room for a fifth", func():
		J.fcall(J.g(h, "fresh"), [9.0])
		var S_: Dictionary = L_GameData.S
		S_["watches"] = 3.0
		S_["pack"] = {"have": {"earth": 1.0, "rope": 1.0, "coal": 2.0, "map": 1.0}, "day": {}}
		L_GamePlayer.tally("clrN0")
		S_["army"] = []
		for i in 6:
			S_["uid"] += 1.0
			var m := {"uid": S_.uid, "armed": false, "eq": null, "nick": "N%d" % i, "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 9.0, "lvl0": 9.0,
				"xp": 0.0, "boss": false, "elite": false, "hf": 0.85, "af": 1.1, "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": []}
			L_GamePlayer.syncMinion(m)
			S_.army.append(m)
		var uids: Array = S_.army.map(func(m): return m.uid)
		J.fcall(ok, [L_GameNights.begin(0.0, uids, "", ["earth", "rope", "earth", "salt", "coal", "map"])])
		J.fcall(eq, [S_.night.went.size(), 5, "a fifth"])
		J.fcall(eq, [str(S_.night.pack), str(["earth", "rope", "coal"]), "each once, only what you have, three"])
		J.fcall(eq, [L_GamePack.count(S_, "coal"), 1])
		J.fcall(eq, [L_GamePack.count(S_, "map"), 1])
		L_GameNights.finish({"over": "fell", "loot": 50, "dead": S_.night.went, "taken": []})
		J.fcall(eq, [S_.army.size() + L_GamePhasesTown.benched().size(), 6, "the rope: everybody is home"])
		J.fcall(ok, [L_GameNights.below(0.0).is_empty()])])
	J.fcall(test, ["Carried down: what each does on the walk", func():
		var s: Crypt = down.call(["coal", "robe", "thread"])
		s.light = 5
		s._add(-30)
		J.fcall(eq, [s.light, 60, "the coal catches"])
		J.fcall(eq, [s.unpacked().size(), 1, "said once"])
		s._add(-90)
		J.fcall(eq, [s.light, 0, "only once"])
		s.caught = true
		J.fcall(ok, [not s.caught and s.w != s.at, "the robe: he goes on"])
		s.caught = true
		J.fcall(ok, [s.caught])
		J.fcall(ok, [s.can_leave(), "the thread leads out, even of his hands"])
		var t := Crypt.new()   # a night taken up again has the same things, and does not use them up by being read
		t.start(0, 1)
		s = down.call(["coal", "robe", "list"])
		s.pack.erase("coal")
		s.light = 0
		s.pack["coal"] = true
		s.loot = 20
		J.fcall(eq, [s.loot, 29, "loot is worth more"])
		t.take_up(s.keep())
		J.fcall(eq, [t.keep(), s.keep()])
		s = down.call(["picks", "chain", "tallow"])
		J.fcall(ok, [s.step_cost(2) < down.call([]).step_cost(2), "tallow"])
		var who: Dictionary = s.dead[0]
		s._drag(who)
		J.fcall(ok, [s.dead.has(who) and s.taken.is_empty(), "the picks"])
		s._fight([Crypt.G], "post")
		var hp := {}
		for m in s.dead:
			hp[m.id] = 0.0
		s.fixes = []
		s.fought({"how": "won", "turns": 1, "hp": hp})
		J.fcall(eq, [s.fixes.filter(func(x): return x[0] == "mend" and x.size() > 2).size(), 1, "the chain holds one"])
		J.fcall(eq, [s.dead.filter(func(m): return m.get("crack", false)).size(), 3])
		s = down.call(["powder", "list", "salt"])
		s._fight([Crypt.G, Crypt.G], "post")
		J.fcall(eq, [s.fight.foes.size(), 3, "one more foe"])
		J.fcall(eq, [s.fight.foes[0].hp, Crypt.G.hp * 0.5, "half health"])
		s._fight([Crypt.G], "post")
		J.fcall(eq, [s.fight.foes[0].hp, Crypt.G.hp, "the first only"])
		s._join("Skeleton Guard")
		s._join("Skeleton Guard")
		J.fcall(eq, [s.dead.filter(func(m): return m.get("elite", false)).size(), 1])
		for g in Night.GATES:   # every gate knows how to be passed, taught and mapped
			var x = Night.GATES[g][0].new()
			x.start(1, 3)
			x.carry(["page", "robe", "map"])
			J.fcall(eq, [x.signs.size(), 1, "a page read before you begin"])
			J.fcall(ok, [x.shows(5)])
			x.walk(1)
			x.w = 1
			x.caught = true
			J.fcall(ok, [not x.caught and x.w != 1, "gate %d: he passes" % g])])
	J.fcall(test, ["Carried down: each gate's run by day brings its own supply, one of each and once a day; a sweep and a won night bring none", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		J.fcall(eq, [str(L_GamePack.THINGS.keys().slice(-7)), str(L_GamePack.SUPPLY), "last in the table: the bots choose in its order"])
		for di in 7:
			L_GameRuns.gateCleared({"di": float(di), "events": []})
			J.fcall(eq, [L_GamePack.count(S_, L_GamePack.SUPPLY[di]), 1, "gate %d" % di])
		S_["day"] += 1.0
		L_GameRuns.gateCleared({"di": 0.0, "events": [], "heat": 2.0})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1, "one is kept"])
		J.fcall(eq, [L_GamePack.count(S_, "salt"), 1, "a hard gate has its salt as well"])
		J.fcall(eq, [str(L_GamePack.take(S_, ["rats"])), str(["rats"])])
		L_GameRuns.gateCleared({"di": 0.0, "events": []})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1, "used, it matters again"])
		L_GamePack.take(S_, ["rats"])
		L_GameRuns.gateCleared({"di": 0.0, "events": []})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "once a day"])
		L_GamePack.bring(S_, ["rats", "rats"])
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1])
		S_["pack"] = {"have": {}, "day": {}}
		for r in [{"night": true}, {"sweep": 1.0}, {"sweepStop": 1.0}]:
			r.merge({"di": 0.0, "events": []})
			L_GameRuns.gateCleared(r)
			J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, str(r.keys())])
		S_.ti["clr"] = {"0": 1.0}
		S_.ti["clrN0"] = L_GameKits.SWEEP_CLEARS
		S_["watches"] = L_GameData.WATCHES
		S_["mod"] = {"day": S_.day, "gi": -1.0, "id": null}
		S_["heat"] = {}
		var roll = L_GameData.secretRoll
		L_GameData.secretRoll = func(): return false
		J.fcall(ok, [L_GameKits.sweep(0.0) and J.t(S_.run.cleared), "swept"])
		L_GameData.secretRoll = roll
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "a sweep brings nothing for the night"])
		S_["iron"] = 1.0
		L_GamePack.on(S_, "run0")
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "Ironman has no nights"])])
	J.fcall(test, ["Carried down: a button of the day knows what it brings, and whether it would come", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		S_["mod"] = {"day": S_.day, "gi": -1.0, "id": null}
		var keys := func(a: String, k = null) -> String: return ",".join(L_GamePack.brings(a, k).map(func(x): return x.k))
		for di in 7:
			J.fcall(eq, [keys.call("enter", str(di)), L_GamePack.SUPPLY[di]])
		S_.ti = {"clr": {"2": 1.0}}   # Hard opens with the first clear
		S_["heat"] = {"2": 1.0}
		J.fcall(eq, [keys.call("enter", "2"), "pitch,salt", "Hard"])
		S_["mod"] = {"day": S_.day, "gi": 3.0, "id": L_GameGateRules.MODS.keys()[0]}
		J.fcall(eq, [keys.call("enter", "3"), "shrive,salt", "cursed"])
		J.fcall(eq, [str(L_GamePack.brings("tower", "1")), str([{"k": "coal", "n": "Tower coal", "on": true}])])
		L_GamePack.on(S_, "twWarden")
		J.fcall(ok, [not L_GamePack.brings("tower", "1")[0].on, "had today"])
		S_["day"] += 1.0
		J.fcall(ok, [L_GamePack.brings("tower", "1")[0].on])
		for x in [["sweep", "0"], ["nightpick", "0"], ["town", null], ["apset", "0|rest"], ["vvil", "mill|salt"]]:
			J.fcall(eq, [keys.call(x[0], x[1]), "", x[0]])
		J.fcall(eq, [keys.call("apset", "0|farm|2"), "rope"])
		J.fcall(eq, [keys.call("vvil", "mill|escort"), "tallow"])
		var shown := {}
		for a in L_GamePack.PRESS:
			J.fcall(ok, [L_UiInput.ACTIONS.has(a), a + " is a button"])
			shown[L_GamePack.PRESS[a]] = true
		for k in ["salt", "robe", "rope", "tallow"] + L_GamePack.SUPPLY:
			shown[k] = true
		J.fcall(eq, [shown.size(), L_GamePack.THINGS.size(), "every thing has a button"])
		var den: String = J.s(J.iter(J.call_static("Object", "keys", [L_GameMap.VALLEY_NODES])).filter(func(id): return J.eq(L_GameRoads.siteKind(id), "den"))[0])
		for v in L_GameVillages.VIL_IDS:
			L_GameVillages.vilFav(v)["done"] = 1.0
		J.fcall(eq, [keys.call("vpick", den + "|fight"), "", "nobody asked for it"])
		var f = L_GameVillages.vilFav(L_GameVillages.VIL_IDS[0])
		f["done"] = 0.0
		f["k"] = "den"
		J.fcall(eq, [keys.call("vpick", den + "|fight"), "tallow", "the wolves a village fears"])
		f["k"] = "shrine"
		J.fcall(eq, [keys.call("vpick", "x|pray"), "tallow"])
		S_["iron"] = 1.0
		J.fcall(eq, [keys.call("enter", "0"), ""])])
	J.fcall(test, ["Carried down: your god goes with you from the first rank, and who holds a room has something ready; one switch turns it all off", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		S_["watches"] = 3.0
		S_["army"] = [J.fcall(J.g(h, "mkMinion"), [{"uid": 71.0, "nick": "Mott"}])]
		L_GamePlayer.tally("clrN0")
		J.fcall(eq, [str(L_GamePack.GODS.keys()), str(J.iter(L_GamePantheon.GODS))])
		J.fcall(eq, [L_GameNights.roster(0.0).god + L_GameNights.roster(0.0).gift, "", "no god, no room"])
		S_["faith"] = {"id": "ulm", "dev": L_GamePantheon.DEV_STEP - 1.0}
		J.fcall(eq, [L_GamePack.god(), "", "not before the first rank"])
		S_.faith["dev"] = L_GamePantheon.DEV_STEP
		S_["hold"] = {"0": {"vats": {"m": J.fcall(J.g(h, "mkMinion"), [{"uid": 72.0, "nick": "Odo"}]), "day": 1.0}}}
		S_["pack"] = {"have": {"rats": 1.0, "coal": 1.0}, "day": {}}
		var d: Dictionary = L_GameNights.roster(0.0)
		J.fcall(eq, [d.god + " " + d.gift, "ulm Odo"])
		J.fcall(eq, [L_GameNights.gift(1.0), "", "in its own gate only"])
		L_GamePack.GIFTS = false
		d = L_GameNights.roster(0.0)
		J.fcall(eq, [d.god + d.gift, ""])
		J.fcall(eq, [d.pack.size(), L_GamePack.THINGS.size() - 7])
		J.fcall(eq, [L_GamePack.brings("enter", "0").size(), 0])
		L_GamePack.on(S_, "run1")
		J.fcall(eq, [L_GamePack.count(S_, "bolt"), 0])
		J.fcall(ok, [L_GameNights.begin(0.0, [71.0])])
		var real: Dictionary = L_GameNight.state().night.real
		J.fcall(eq, ["%s %s" % [real.god, real.gifts], " false"])
		L_GameNights.finish({"over": "home", "loot": 0.0, "dead": S_.night.went, "taken": [], "hold": {}})
		L_GamePack.GIFTS = true
		S_["watches"] = 3.0
		J.fcall(ok, [L_GameNights.begin(0.0, [71.0], "", ["rats"])])
		real = L_GameNight.state().night.real
		J.fcall(eq, ["%s %s %s" % [real.god, real.gifts, real.pack], "ulm true [\"rats\"]"])
		S_.faith["id"] = "dis"
		J.fcall(eq, [S_.night.god, "ulm", "what you swear down there waits for the morning"])
		L_GameNights.finish({"over": "won", "loot": 0.0, "dead": S_.night.went, "taken": [], "hold": {}})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "a won night brings none"])])
