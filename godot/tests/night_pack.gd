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
