# The side rooms of a night: what the day's activities have to do down there (scripts/night_sides.gd).
class_name LT_NightSides
extends RefCounted

const Crypt = preload("res://scripts/night_rules_crypt.gd")
const Walker = preload("res://dev/night_walker.gd")
const Sides = preload("res://scripts/night_sides.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var down := func(kind: String) -> Crypt:   # a night with this side room, and you in it
		var s := Crypt.new()
		s.start(1, 4)
		s.carry([Sides.KINDS[kind]])
		s.pack = {}
		s.pack[Sides.KINDS[kind]] = 1
		s.branch(4)
		s.pack = {}
		s.signs = {}
		s.at = s.what.find("side_" + kind)
		s.from = s.to[s.at][0]
		return s
	J.fcall(test, ["Side rooms: in every gate two or three branch off, the way to the last door stays as long, and a kept night has them again", func():
		for g in Walker.GATES:
			var seen := {}
			for n in 12:
				var s = Walker.GATES[g].new()
				s.start(1, n)
				var far: int = s.dist(1, 8)
				var rolled: int = s.rng.state
				s.branch(n)
				J.fcall(eq, [s.dist(1, 8), far])
				J.fcall(eq, [s.rng.state, rolled, "the rest of the night falls as it did"])
				J.fcall(ok, [s.what.size() in [11, 12], "two or three"])
				for i in range(9, s.what.size()):
					J.fcall(eq, [s.to[i].size(), 1])
					J.fcall(ok, [s.what.count(s.what[i]) == 1 and s.choices[s.what[i]].size() == 3])
					seen[s.what[i]] = true
				var t = Walker.GATES[g].new()
				t.start(1, n + 100)
				t.take_up(s.keep())
				J.fcall(eq, [t.keep(), s.keep()])
				J.fcall(eq, [t.room_name(9), s.room_name(9)])
			J.fcall(eq, [seen.size(), Sides.KINDS.size(), "each kind turns up in gate %d" % g])
		var c := Crypt.new()
		c.start(1, 9)
		c.carry(["chain", "salt", "thread"])
		c.branch(9)
		J.fcall(eq, [str(["side_ring", "side_altar", "side_tear"].map(func(k): return c.what.has(k))), str([true, true, true]), "what you carry is down there for certain"])])
	J.fcall(test, ["Side rooms: every choice does what it says", func():
		var s: Crypt = down.call("tear")
		s.choose(0)
		J.fcall(ok, [s.at in range(1, 8) and s.steps == 1, "through the tear"])
		s = down.call("ring")
		J.fcall(eq, [s.choose(1).size(), 0, "nothing to bet"])
		J.fcall(eq, [s.choose(0).size(), 0, "straight into the fight"])
		J.fcall(eq, [str([s.fight.foes.size(), s.fight.foes[0].elite]), str([1, true])])
		s.fought({"how": "won", "turns": 3, "hp": {}})
		s.body("raise")
		J.fcall(ok, [s.dead.back().get("elite", false), "the champion rises as one"])
		s = down.call("ring")
		s.loot = 20
		s.choose(1)
		s.fought({"how": "fled", "turns": 3, "hp": {}})
		J.fcall(eq, [s.loot, 0, "the bet is lost"])
		s = down.call("cellar")
		s.choose(0)
		J.fcall(eq, [str([s.light, s.fixes, s.spoils()]), str([80, [["deed", "favor"]], ["tallow"]])])
		s = down.call("stone")
		s.choose(0)
		s._fight([s.foe_of("Crypt Ghoul")], "post")
		s.fought({"how": "won", "turns": 1, "hp": {}})
		J.fcall(eq, [str([s.signs.size(), s.vow]), str([1, false]), "nobody fell: one thing learned"])
		s = down.call("stone")
		s.choose(0)
		s._fight([s.foe_of("Crypt Ghoul")], "post")
		s.fought({"how": "won", "turns": 1, "hp": {s.dead[0].id: 0.0}})
		J.fcall(eq, [s.signs.size(), 0, "somebody fell"])
		s = down.call("altar")
		s.choose(0)
		s.bodies = ["Crypt Ghoul"]
		s.body("raise")
		J.fcall(eq, [str([s.dead.back().get("elite", false), s.spoils()]), str([true, []]), "the salt is used"])
		s = down.call("altar")
		var n: int = s.dead.size()
		s.choose(1)
		J.fcall(ok, [s.dead.size() == n - 1 and s.near < -10.0])
		s = down.call("grave")
		s.choose(1)
		J.fcall(eq, [str([s.bodies.size(), s.spoils()]), str([2, ["earth"]])])
		s = down.call("grave")
		s.done[s.at] = true
		s.holding = true
		J.fcall(ok, [not s.can_hold(), "nobody can hold a room that is gone tomorrow"])])
	J.fcall(test, ["Side rooms: the world above feels them: a burnt camp, a village, and what you found comes home", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var S_: Dictionary = L_GameData.S
		L_GamePack.bring(S_, ["coal", "coal", "coal", "coal", "sword"])
		J.fcall(eq, [str(S_.pack.have), str({"coal": 3.0})])
		L_GameNight.di = 0.0
		var v = L_GameVillages.VIL_IDS[0]
		var st = L_GameVillages.vilSt(v)
		L_GameNights.deed("favor")
		J.fcall(ok, [L_GameVillages.vilSt(v) > st, "thanked"])
		L_GameNights.deed("rob")
		L_GameNights.deed("rob")
		J.fcall(ok, [L_GameVillages.vilSt(v) < st, "and blamed"])
		var wave := func() -> float:
			S_["mode"] = "siege"
			seed(5)
			L_GamePhasesTown.beginSiege()
			return S_.run.enemies.reduce(func(a, e): return a + J.n(e.maxHp), 0.0)
		L_GameNights.deed("siege")
		var g = L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_)))
		J.fcall(ok, [J.t(g.siege.get("burnt")), "a save keeps it"])
		var weak: float = wave.call()
		L_GamePhasesTown.siegeEnd()
		J.fcall(ok, [not S_.siege.has("burnt"), "for one siege"])
		var full: float = wave.call()
		J.fcall(ok, [weak < full * 0.95, "their first wave is weaker"])])
