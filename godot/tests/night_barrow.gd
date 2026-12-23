# A night in the Ashen Barrow: the walk's own rules (scripts/night_rules_barrow.gd) and the heat that burns (L_GameNight).
class_name LT_NightBarrow
extends RefCounted

const Barrow = preload("res://scripts/night_rules_barrow.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	J.fcall(test, ["One night: in the Barrow a bright lantern burns you and calls the Knight, a dark one wakes what sleeps", func():
		var s := Barrow.new()
		s.start(0, 1)
		s.walk(1)
		J.fcall(eq, [s.light, 86 + Barrow.DRINK, "his fire feeds the lantern"])
		J.fcall(ok, [s.fixes == [["scorch", Barrow.SCORCH]]])
		J.fcall(ok, [not s.should_cover() and s.can_cover(), "first the room"])
		s.choose(1)
		s.cover()
		J.fcall(eq, [s.light, Barrow.LOW])
		J.fcall(ok, [not s.can_cover(), "it is low already"])
		s.fixes = []
		s.near = 0.0
		s.walk(2)
		J.fcall(ok, [s.fixes.is_empty(), "a dim one burns nobody"])
		J.fcall(eq, [s.stir, 0.0])
		s.light = 90   # bright: he comes for it
		var far := s.hunter_dist()
		s.near = Barrow.HUNT
		s.tick()
		J.fcall(ok, [s.hunter_dist() < far])
		s.caught = true
		s.choose(0)
		J.fcall(ok, [not s.caught and s.band() == 2, "he took the fire and went"])
		J.fcall(ok, [s.at == 2 and s.scene() == "ring"])
		s.w = 2   # dark: he has no time for you
		s.near = Barrow.HUNT
		s.tick(0.1)
		J.fcall(ok, [s.w != 2 and not s.caught])
		s.stir = 0.0
		s.tick(Barrow.STIR)
		J.fcall(eq, [s.stirred(), 1])
		J.fcall(eq, [s._breath().size(), 1, "you are told"])
		J.fcall(eq, [s._breath().size(), 0, "once"])
		s.done.erase(Barrow.CELLS)
		s.at = Barrow.CELLS
		s.choose(1)
		J.fcall(eq, [s.stirred(), 0, "a fed fire quiets it"])
		s.light = 0
		s.tick(Barrow.STIR * Barrow.WAKES)
		J.fcall(eq, [s.over, "fell"])
		var t := Barrow.new()
		t.start(0, 1)
		t.take_up(s.keep())
		J.fcall(eq, [t.keep(), s.keep()])
		J.fcall(ok, [t.say_.ends.fell == t.say_.ends.woke, "and the end says why, also after a load"])])
	J.fcall(test, ["One night: what your dead ask for in the Barrow lets you take the Knight's watch", func():
		var s := Barrow.new()
		s.start(0, 1)
		for i in [1, 2, 4, 6, 5]:
			s.w = Barrow.DOOR
			s.near = -99.0
			s.caught = false
			s.light = 50
			s.walk(i)
			s.choose(1)
		J.fcall(eq, [s.signs.size(), 3])
		s.walk(3)
		s.choose(2)
		s.caught = false
		s.walk(Barrow.DOOR)
		J.fcall(eq, [s.scene(), "door"])
		s.choose(0)
		J.fcall(eq, [s.over, "won"])])
	J.fcall(test, ["One night: one of yours who holds a room keeps the Knight out of it", func():
		var s := Barrow.new()
		s.start(0, 1)
		s.hold[4] = s.dead.pop_back()
		s.at = 1
		s.light = 50
		for k in 80:
			s.w = Barrow.DOOR if s.w == s.at else s.w
			s.caught = false
			s.tick()
			J.fcall(ok, [s.w != 4])])
	J.fcall(test, ["One night: the Barrow's heat hurts everyone and kills nobody", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		L_GameNight.begin(Barrow.new().first, 2.0)
		var full: float = L_GameNight.dead.bram.maxHp
		L_GameNight.cmd({"do": "scorch", "share": 0.1})
		J.fcall(ok, [L_GameNight.dead.bram.hp < full and L_GameNight.dead.bram.hp > full * 0.85])
		L_GameNight.dead.oda.hp = 0.0
		for k in 30:
			L_GameNight.cmd({"do": "scorch", "share": 0.1})
		J.fcall(eq, [L_GameNight.dead.bram.hp, 1.0])
		J.fcall(eq, [L_GameNight.dead.oda.hp, 0.0, "who is down stays down"])
		J.fcall(eq, [L_GameData.S.player.hp, 1.0])
		for k in ["Ash Husk", "Barrow Wight", "Pyre Witch"]:
			J.fcall(eq, [L_GameNight._foe(Barrow.new().foe_of(k)).base, k])
		L_GameNight.end()])
	J.fcall(test, ["One night: every night in the Barrow can be walked to its last fire, and always ends", func():
		var rnd := RandomNumberGenerator.new()
		var ends := {}
		var woke := 0
		for n in 160:
			rnd.seed = n
			var s := Barrow.new()
			s.start(n % 3, n)
			for i in range(1, 9):
				J.fcall(ok, [s.dist(1, i) < 9, "night %d: room %d cannot be reached" % [n, i]])
			var acts := 0
			while s.over == "" and acts < 600:
				acts += 1
				s.fixes = []
				if not s.fight.is_empty():
					var hp := {}
					for m in s.dead:
						hp[m.id] = float(rnd.randi() % 3)
					s.fought({"how": ["won", "won", "won", "fled", "fell"][rnd.randi() % 5], "turns": 4, "hp": hp})
				elif not s.bodies.is_empty():
					s.body(["raise", "burn", "leave"][rnd.randi() % 3] if s.can_raise() else "burn")
				elif s.scene() != "":
					var c: Array = s.choices[s.scene()]
					var free := range(c.size()).filter(func(i): return s.bars(c[i]).is_empty())
					J.fcall(ok, [not free.is_empty(), "nothing to choose in " + s.scene()])
					s.choose(free[rnd.randi() % free.size()])
				elif s.should_cover() and rnd.randf() < 0.3:
					s.cover()
				else:
					var to: Array = s.to[s.at]
					s.walk(to[rnd.randi() % to.size()])
				J.fcall(ok, [s.light >= 0 and s.light <= 100])
			J.fcall(ok, [s.over != "", "night %d never ended" % n])
			ends[s.over] = true
			woke += 1 if s.stirred() == Barrow.WAKES else 0
		J.fcall(ok, [ends.has("won") and ends.has("fell") and woke > 0, "%s, woke %d" % [ends.keys(), woke]])])
