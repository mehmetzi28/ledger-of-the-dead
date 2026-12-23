# A night in Vane Abbey: the walk's own rules (scripts/night_rules_abbey.gd): what it reads, and whom it wears.
class_name LT_NightAbbey
extends RefCounted

const Abbey = preload("res://scripts/night_rules_abbey.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	J.fcall(test, ["One night: in the Abbey it reads where you were, wears whom you burn, and pages can be torn out", func():
		var s := Abbey.new()
		s.start(0, 1)
		J.fcall(eq, [s.faces.size(), 3])
		s.walk(1)
		J.fcall(ok, [not s.hears(1), "a room you never saw is a blank page"])
		s.choose(2)
		s.walk(2)
		J.fcall(ok, [s.hears(1) and not s.hears(2)])
		s.caught = false
		s.done[2] = true
		s.left = {}
		s.walk(1)
		s.caught = false
		J.fcall(ok, [s.hears(1) and s.can_cover(), "the way back is written"])
		s.cover()
		J.fcall(ok, [not s.hears(1) and not s.can_cover()])
		J.fcall(eq, [s.known, Abbey.DOOR])
		s.walk(3)
		J.fcall(ok, [not s.seen.has(1) and not s.wrote.has(1), "and your map has lost it too"])
		s.caught = false
		var who: String = s.dead[0].n
		s.burn(s.dead[0].id)
		J.fcall(eq, [s.face().n, who, "whoever you burn it wears next"])
		J.fcall(eq, [s.faces.size(), 4])
		var again := Abbey.new()
		again.start(0, 1)
		again.take_up(JSON.parse_string(JSON.stringify(s.keep())) if not s.keep() is String else s.keep())
		J.fcall(eq, [again.keep(), s.keep()])
		J.fcall(ok, [again.hears(again.at) == s.hears(s.at) and again.face().n == who])
		# told that it is not who it says it is, it loses that face; without any it does not walk
		s.signs = {"face": true}
		s.light = 100
		while not s.faces.is_empty():
			s.caught = true
			s.light = 100
			J.fcall(eq, [s.scene(), "caught"])
			s.choose(0)
			J.fcall(ok, [not s.caught])
		for t in 60:
			s.tick(3)
		J.fcall(ok, [not s.caught and not s.gone])
		# what it takes from you can be learned again where it was
		var l := Abbey.new()
		l.start(0, 2)
		l.at = 4
		l.done[4] = true
		l._learn("wish")
		l.caught = true
		l.choose(2)
		J.fcall(ok, [not l.caught and l.signs.is_empty() and not l.done.has(4)])
		# in your own game it wears those of your Memorial, and a brother of the abbey when there are none
		l.book([{"n": "Ash", "k": "Crypt Ghoul"}, {"n": "Bor", "k": "Tunnel Rat"}])
		J.fcall(eq, [l.face().n, "Ash", "the last one you lost comes first"])
		l.book([])
		J.fcall(ok, [l.face().get("kin", false)])])
	J.fcall(test, ["One night: every night in the Abbey can be walked to its last page, and always ends", func():
		var rnd := RandomNumberGenerator.new()
		var ends := {}
		for n in 160:
			rnd.seed = n
			var s := Abbey.new()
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
				elif s.can_cover() and rnd.randf() < 0.3:
					s.cover()
				else:
					var to: Array = s.to[s.at]
					s.walk(to[rnd.randi() % to.size()])
				J.fcall(ok, [s.light >= 0 and s.light <= 100])
			J.fcall(ok, [s.over != "", "night %d never ended" % n])
			ends[s.over] = true
		J.fcall(ok, [ends.has("won") and ends.has("fell") and ends.has("locked"), str(ends.keys())])])
