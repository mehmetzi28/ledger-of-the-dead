extends SceneTree
## Every fighter has its turn (game/game_turns.gd): plays the trial night's fights in the Sunken Crypt with plain strikes, and
## prints rounds and presses for each against the targets.
##   godot --headless --path godot -s res://dev/turns_bot.gd -- '{"n":40,"seed":1}'
## You strike, siphon when low, ward against a great blow and spend mana on skills; each of your dead strikes the weakest foe
## it can reach. "role":1 has them use their role move whenever it is ready instead. "off":1 plays the same fights by today's round;
## "trial":{"boss":[5.5,2.6]} tries other numbers.
const Bridge := preload("res://scripts/bridge.gd")
const Rules := preload("res://scripts/night_rules_crypt.gd")


func _init() -> void:
	go.call_deferred()


func go() -> void:
	var B := Bridge.new()
	root.add_child(B)
	B.start()
	var D = load("res://game/game_data.gd")
	var G = load("res://game/game_night.gd")
	var T = load("res://game/game_turns.gd")
	var R = load("res://game/game_runs.gd")
	var P = load("res://game/game_player.gd")
	var a: Dictionary = JSON.parse_string(OS.get_cmdline_user_args()[0]) if OS.get_cmdline_user_args().size() else {}
	T.TRIAL.merge(a.get("trial", {}), true)
	var s := Rules.new()
	var n := int(a.get("n", 40))
	T.on = not a.get("off", 0)
	for q in [["post, 2 foes", [s.G, s.G], null, "2 to 3 rounds, 10 to 14 presses"], ["vault, 3 foes", [s.G, s.L, s.G], null, "the same"], ["supper, 4 foes", [s.H, s.H, s.P, s.H], null, "the same"],
			["the Warden", [], s.hunter.strong, "5 to 6 rounds, 22 to 28 presses, and lost"], ["the Warden, shaken", [], s.hunter.weak, "3 to 4 rounds, 14 to 18 presses"]]:
		var sum := {"won": 0, "rounds": 0.0, "presses": 0.0, "fell": 0.0, "you": 0.0, "army": 0.0}
		for i in n:
			seed(int(a.get("seed", 1)) * 1000 + i)
			G.begin(s.first)
			G.fight(q[1], s.first.map(func(m): return m.id), q[2])
			var S: Dictionary = D.S
			var guard := 0
			while S.mode == "battle" and guard < 600:
				guard += 1
				sum.presses += 1
				if T.up() == "p":
					yours(S, R, P, T)
				else:
					var m: Dictionary = T.fighter(T.up())
					if a.get("role", 0) and T.why(m, "role") == "":
						var c: Array = T.reach(m, "role")
						T.press(T.up(), "role", null if c.is_empty() else c[0])
						continue
					var weak = null
					for k in T.reach(m, "strike"):
						var e: Dictionary = T.fighter(k)
						if e.get("uid") == null and e.get("id") != "p" and (weak == null or e.hp < weak.hp): weak = e
					T.press(T.up(), "strike", weak.id if weak else null)
			if guard >= 600: printerr("a fight that does not end: ", q[0])
			sum.won += 1 if G.out.get("how") == "won" else 0
			sum.rounds += float(G.out.get("turns", 0.0))
			sum.fell += G.dead.values().filter(func(m): return m.hp <= 0.0).size()
			sum.you += maxf(0.0, S.player.hp) / P.pMax()
			sum.army += G.dead.values().reduce(func(x, m): return x + maxf(0.0, m.hp) / m.maxHp, 0.0) / G.dead.size()
		print("%-20s won %3d%%  %.1f rounds  %.1f presses  %.1f fall  you end at %d%%, your dead at %d%%   (target %s)" % [q[0], 100 * sum.won / n, sum.rounds / n, sum.presses / n, sum.fell / n,
			100 * sum.you / n, 100 * sum.army / n, q[3]])
	T.on = false
	G.end()
	load("res://game/j.gd").release()
	B.queue_free()
	await process_frame
	quit()


func yours(S: Dictionary, R, P, T) -> void:
	var foes: Array = R.liveFoes()
	foes.sort_custom(func(x, y): return x.hp < y.hp)
	var was: String = T.up()
	var turn = S.run.turn
	var ks := ["sk:spear", "strike"]
	if foes.any(func(e): return e.get("charging")): ks = ["ward"] + ks
	if S.player.hp < P.pMax() * 0.5: ks = ["siphon"] + ks
	for k in ks:
		R.setTarget(foes[0].id)
		R.act(k)
		if S.mode != "battle" or T.up() != was or S.run.turn != turn: return
