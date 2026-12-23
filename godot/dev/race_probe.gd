extends SceneTree
## How far the rival gets while a night is walked (scripts/night_race.gd), without fights or a screen:
##   godot --headless --path godot -s res://dev/race_probe.gd -- 60
## Every gate, N nights of any choice at all and the nearest new room, every fight won. A mean for one night: rooms they
## emptied, how many of those you found, whether they still carry what they tore out, how often you met.
const Race := preload("res://scripts/night_race.gd")
const GATES := {0: preload("res://scripts/night_rules_warren.gd"), 1: preload("res://scripts/night_rules_crypt.gd"), 2: preload("res://scripts/night_rules_barrow.gd"), 3: preload("res://scripts/night_rules_cathedral.gd"), 4: preload("res://scripts/night_rules_orchard.gd"), 5: preload("res://scripts/night_rules_throne.gd"), 6: preload("res://scripts/night_rules_abbey.gd")}


func _init() -> void:
	var n := int(OS.get_cmdline_user_args()[0]) if OS.get_cmdline_user_args().size() else 60
	var rnd := RandomNumberGenerator.new()
	for g in GATES:
		var sum := {"steps": 0, "emptied": 0, "found": 0, "torn": 0, "met": 0, "out": 0, "hoard": 0, "ended": 0}
		for k in n:
			rnd.seed = k
			var s: Race.Rules = GATES[g].new()
			s.start(1 + k % 2, k)
			var r := Race.new()
			r.start(s, {"n": "Morwen", "knows": []})
			var acts := 0
			while s.over == "" and acts < 300:
				acts += 1
				s.fixes = []
				if not s.fight.is_empty():
					var f := s.fight
					var hp := {}
					for m in s.dead:
						hp[m.id] = 1.0
					s.fought({"how": "won", "turns": 5, "hp": hp})
					r.fought(f, "won", 5.0)
				elif not s.bodies.is_empty():
					s.body("raise" if s.dead.size() < 4 else "burn")
					r.time(0.5)
				elif s.scene() == "guest":
					if r.met:
						sum.met += 1
					r.choose(rnd.randi() % s.choices.guest.size())
					r.time(1.0)
				elif s.scene() != "":
					var c: Array = s.choices[s.scene()]
					var free := range(c.size()).filter(func(i): return s.bars(c[i]).is_empty())
					s.choose(free[rnd.randi() % free.size()])
					r.time(1.0)
				else:
					var to: Array = s.to[s.at].filter(func(x): return x != 0)
					var fresh := to.filter(func(x): return not s.seen.has(x) and x != 8)
					var go: Array = fresh if not fresh.is_empty() else to
					if s.light < 20 and not s.dead.is_empty():
						s.burn(s.dead.back().id)
					s.walk(go[rnd.randi() % go.size()])
					r.arrive()
					sum.steps += 1
			sum.emptied += r.emptied.size()
			sum.found += r.told.size()
			sum.torn += 1 if r.took != "" else 0
			sum.out += 1 if r.out else 0
			sum.hoard += 1 if r.hoard else 0
			sum.ended += 1 if s.over != "" else 0
		print(g, " ", ", ".join(sum.keys().map(func(k): return "%s %.2f" % [k, sum[k] / float(n)])))
	quit()
