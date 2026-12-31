extends SceneTree
## Every fighter has its turn (game/game_turns.gd): plays the trial night's fights in the Sunken Crypt with plain strikes, and
## prints rounds and presses for each against the targets.
##   godot --headless --path godot -s res://dev/turns_bot.gd -- '{"n":40,"seed":1}'
## You strike, siphon when low, ward against a great blow and spend mana on skills; each of your dead strikes the weakest foe
## it can reach. "role":1 has them use their role move whenever it is ready instead. "off":1 plays the same fights by today's round;
## "trial":{"boss":[5.5,2.6]} tries other numbers.
## With "save" (day26, day101, "new" for a new game, a path, or a list of these) and "gate" it plays day runs of that save instead, "n" of them, and sums them up by the kind
## of room; "place" plays another place instead of a gate: "tower" or "rift" (from "gate" on, until you fall or "rooms" are done), "trial",
## "siege", "raid". "off":1 for today's fight. "set":{"PULL":0.4} tries other numbers there. "rooms":1 stops after that many. "style":"plain" has your dead only strike (dev/turns_brain.gd).
const Bridge := preload("res://scripts/bridge.gd")
const Brain := preload("res://dev/turns_brain.gd")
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
	T.want = not a.get("off", 0)
	for k in a.get("set", {}): T.set(k, a.set[k])
	if a.has("save"):
		for save in a.save if a.save is Array else [a.save]:   # several, one after another in this one Godot
			if a.save is Array: print("## ", str(save).get_file())
			days(B, D, T, R, P, a.merged({"save": save}, true), n)
		load("res://game/j.gd").release()
		B.queue_free()
		await process_frame
		quit()
		return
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
	T.want = false
	G.end()
	load("res://game/j.gd").release()
	B.queue_free()
	await process_frame
	quit()


func days(B, D, T, R, P, a: Dictionary, n: int) -> void:
	var file := str(a.save) if str(a.save).contains("/") else "res://tests/fixtures/saves/%s.json" % a.save
	var text := FileAccess.get_file_as_string(file) if a.save != "new" else ""
	var sums := {}
	var ends := {"cleared": 0, "fell": 0}
	var deep := 0
	for i in n:
		B.call_cmd({"cmd": "new_game"} if a.save == "new" else {"cmd": "load_json", "save": JSON.parse_string(text)})
		seed(int(a.get("seed", 1)) * 1000 + i)
		B.call_cmd({"cmd": "seed", "n": int(a.get("seed", 1)) * 1000 + i})
		D.S.watches = 3.0
		if a.has("heat"): D.S["heat"] = float(a.heat)
		_enter(D, R, str(a.get("place", "gate")), float(a.get("gate", 0)))
		if not D.S.run is Dictionary:
			printerr("that gate does not open")
			return
		var room := 0
		while D.S.mode == "battle":
			var S: Dictionary = D.S
			var foes: Array = S.run.enemies
			var kind := "room"
			if foes.any(func(e): return e.get("boss") or e.get("rival") or e.get("secret")): kind = "boss"
			elif foes.any(func(e): return e.get("elite")): kind = "elite"
			var s: Dictionary = sums.get_or_add(kind, {"n": 0, "won": 0, "rounds": 0.0, "presses": 0, "you": 0.0, "army": 0.0, "foes": 0.0, "landed": 0, "stopped": 0})
			var hp0: float = S.player.hp / P.pMax()
			var army0 := _health(S.army)
			var guard := 0
			var rounds := 1.0
			var r: Dictionary = S.run
			s.foes += foes.size() + (r.rank2.size() if r.get("rank2") is Array else 0)
			var wave = r.room
			Brain.landed = 0
			Brain.stopped = 0
			while S.mode == "battle" and r.room == wave and guard < 900:
				guard += 1
				rounds = r.turn
				var gathers := Brain.gathering()
				if T.on and T.up() != "p": Brain.minion(str(a.get("style", "fair")))
				else: yours(S, R, P, T)
				Brain.came(gathers)
			if guard >= 900:
				printerr("a fight that does not end: ", kind, ", round ", rounds, ", up ", T.up(), ", you ", S.player.hp, " of ", P.pMax(), "\n  foes ",
					S.run.enemies.map(func(e): return [e.name, e.role, e.hp, e.maxHp, e.get("shield"), e.get("kit"), e.get("st")]), "\n  yours ", T.field().map(func(m): return [m.role, m.hp, m.maxHp, m.atk]),
					"\n  ", S.run.log.slice(-14))
				return
			s.n += 1
			s.won += 1 if S.mode != "defeat" else 0
			s.rounds += rounds
			s.presses += guard
			s.landed += Brain.landed
			s.stopped += Brain.stopped
			s.you += hp0 - maxf(0.0, S.player.hp) / P.pMax()
			s.army += army0 - _health(S.army)
			room += 1
			if S.mode == "battle": continue   # the next wave of a siege
			if S.mode == "defeat":
				ends.fell += 1
				deep += room - 1
			elif S.run.get("cleared"):
				ends.cleared += 1
				if S.run.get("trialRes"): ends["scores"] = ends.get("scores", []) + [int(S.run.trialRes.s)]
			if S.mode == "raise" and a.get("place") == "rift" and S.run.get("cleared"):   # one depth down
				deep += 1
				B.call_cmd({"cmd": "press", "a": "town"})
				S.watches = 3.0
				_enter(D, R, "rift", float(a.get("gate", 1)) + deep)
				if S.mode == "battle": continue
			if S.mode != "raise" or S.run.get("cleared") or room >= int(a.get("rooms", 99)) or not R.descend(): break
	for k in sums:
		var s: Dictionary = sums[k]
		var c := float(s.n)
		print("%-6s %3d fights  won %3d%%  %.1f foes  %.1f rounds  %.1f presses  you lose %d%%, your dead %.2f bodies  great blows landed %.2f, stopped %.2f" % [k, s.n, 100 * s.won / c, s.foes / c, s.rounds / c, s.presses / c, 100 * s.you / c, s.army / c, s.landed / c, s.stopped / c])
	print("runs: %s of %d%s" % [ends, n, "   %.1f floors or rooms won before the fall" % (deep / float(n)) if a.has("place") else ""])


func _enter(D, R, place: String, at: float) -> void:
	var S: Dictionary = D.S
	match place:
		"gate": R.startRun(at)
		"tower":
			S.tower["best"] = maxf(S.tower.best, at)
			R.startTower(at)
		"rift":
			if not S.get("rift") is Dictionary: S["rift"] = {}
			S.rift["best"] = maxf(S.rift.get("best", 0.0), at)
			load("res://game/game_skills_market.gd").startRift(at)
		"trial": load("res://game/game_rival_trials.gd").startTrial()
		"siege":
			var P = load("res://game/game_phases_town.gd")
			P.startSiege()
			P.beginSiege()
		"raid":
			var V = load("res://game/game_villages.gd")
			for v in V.VILLAGES.values():
				if V.raidStart(v.node): return


func _health(list: Array) -> float:
	return list.reduce(func(x, m): return x + maxf(0.0, m.hp) / m.maxHp, 0.0)


func yours(S: Dictionary, R, P, T) -> void:
	var foes: Array = R.liveFoes()
	foes.sort_custom(func(x, y): return x.hp < y.hp)
	var was: String = T.up()
	var turn = S.run.turn
	var ks := ["sk:spear", "strike"]
	if foes.any(func(e): return e.get("charging")): ks = ["ward"] + ks
	if S.player.hp < P.pMax() * 0.5: ks = ["siphon"] + ks
	if not T.on:   # today's orders: free, before your turn
		var F = load("res://game/game_faith_story.gd")
		for e in foes:
			if e.get("charging"): F.command("vanguard" if e.get("abil") in ["sunder", "edict"] else "striker")
		F.command("hexer")
	for k in ks:
		R.setTarget(foes[0].id)
		R.act(k)
		if S.mode != "battle" or T.up() != was or S.run.turn != turn: return
