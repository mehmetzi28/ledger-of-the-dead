extends SceneTree
## Plays whole nights without a screen, to weigh them (scripts/night_rules.gd, game/game_night.gd):
##   godot --headless --path godot -s res://dev/night_bot.gd -- '{"n":20,"plans":["story","brute"],"gate":1,"nights":1,"seed":1}'
## With "save":"day26" the nights are walked in that saved game (tests/fixtures/saves), and it prints what they bring home;
## "pack":["coal","rope"] go down too (game/game_pack.gd). "sides":1 opens the side rooms (scripts/night_sides.gd), and they are visited while the lantern is over 60.
## "turns":"fair" or "plain": every fighter has its turn (game/game_turns.gd), your dead played by dev/turns_brain.gd.
## Plans: story (does what your dead ask for), two (learns two things), brute (fights everything, never talks), thief
## (loot and out), peek (two rooms and home), wander (any choice at all). Prints how the nights end and what fights cost.
##
## "arms": the walker of the campaign's bot (dev/night_walker.gd) instead, on the same seeds once for each arm, in "save" and "gates":
##   -- '{"save":"day26","gates":[0,1,2,3],"n":40,"arms":["off","supplies","held","god","all"],"have":["map","list","earth"],"turns":"fair"}'
## off (no gifts), supplies, held (who holds a room is asked), god (the five in turn), all; or one alone: a supply ("bolt") or a god ("vesh"). "early":
## no gift, but it burns one of its own as soon as it would for the Profane: what of his worth is only burning sooner.
## "have": the older things in the pack. Every arm has the same holder (HOLDS) and begins there ("stair":1: at the stair). It knows the gate
## from "learn" nights (6) without gifts. Prints "NIGHT {...}" for each night, to pair them, and one line for each arm.
const Rules := preload("res://scripts/night_rules.gd")
const GATES := {0: preload("res://scripts/night_rules_warren.gd"), 1: preload("res://scripts/night_rules_crypt.gd"), 2: preload("res://scripts/night_rules_barrow.gd"), 3: preload("res://scripts/night_rules_cathedral.gd"), 4: preload("res://scripts/night_rules_orchard.gd"), 5: preload("res://scripts/night_rules_throne.gd"), 6: preload("res://scripts/night_rules_abbey.gd")}
const Brain := preload("res://dev/turns_brain.gd")
const Bridge := preload("res://scripts/bridge.gd")
const Walker := preload("res://dev/night_walker.gd")
const HOLDS := ["hoard", "vault", "mounds", "glass", "press", "gallery", "stacks"]   # gate -> the room held: one that teaches nothing

var N; var G; var D; var R; var SK; var PL; var K; var T
var rnd := RandomNumberGenerator.new()
var turns := {}
var B: Node
var style := ""


func _init() -> void:
	go.call_deferred()


func go() -> void:
	B = Bridge.new()
	root.add_child(B)
	B.start()
	N = load("res://game/game_nights.gd"); G = load("res://game/game_night.gd"); D = load("res://game/game_data.gd"); R = load("res://game/game_runs.gd")
	SK = load("res://game/game_skills_market.gd"); PL = load("res://game/game_player.gd"); K = load("res://game/game_kits.gd"); T = load("res://game/game_turns.gd")
	var a: Dictionary = JSON.parse_string(OS.get_cmdline_user_args()[0]) if OS.get_cmdline_user_args().size() else {}
	var n := int(a.get("n", 20))
	style = str(a.get("turns", ""))
	T.want = style != ""
	if a.has("arms"):
		for g in a.gates:
			arms(int(g), n, a)
		J_release()
		B.queue_free()
		await process_frame
		quit()
		return
	for plan in a.get("plans", ["story", "two", "brute", "thief", "peek", "wander"]):
		var ends := {}
		var loot := 0.0
		var steps := 0.0
		var left := 0.0
		var hunted := 0.0
		turns = {}
		var home := [0.0, 0.0, 0.0]
		for i in n:
			rnd.seed = int(a.get("seed", 1)) * 1000 + i
			seed(rnd.seed)
			var s: Rules = GATES[int(a.get("gate", 1))].new()
			var was := []
			if a.has("save"):
				B.call_cmd({"cmd": "load_json", "save": FileAccess.get_file_as_string("res://tests/fixtures/saves/%s.json" % a.save)})
				D.S.watches = 3.0
				if s.gate == 6:   # neither save has found all of its keys
					D.S.abbey["open"] = 1.0
					D.S.ti["clrN6"] = 1.0
				was = [D.S.gold, xp_all(), float(D.S.army.size()), D.S.armory.size() + D.S.bag.size() if D.S.get("bag") is Array and D.S.get("armory") is Array else 0]
				var who: Array = N.roster(s.gate).who
				var pack: Array = a.get("pack", [])
				D.S["pack"] = {"have": pack.reduce(func(o, k): o[k] = 1.0; return o, {}), "day": {}}
				if not N.begin(float(s.gate), who.slice(0, 5).map(func(m): return m.uid), "", pack):
					printerr("the night did not begin")
				var m: Dictionary = N.members()
				s.start(int(a.get("nights", 1)), rnd.seed, m.who)
				s.book(m.book)
				s.carry(N.pack_of(D.S.night))
			else:
				s.start(int(a.get("nights", 1)), rnd.seed)
				G.begin(s.first, s.gate)
			if a.get("sides", 0):
				s.branch(rnd.seed)
			hunted += night(s, plan)
			if a.has("save"):
				var r: Dictionary = D.S.night.r
				N.finish({"over": s.over, "loot": s.loot, "found": s.spoils(), "dead": s.dead.map(func(m): return m.id), "taken": s.taken.map(func(m): return m.id)})
				home[0] += float(r.get("lastGold", 0.0)) if s.over in ["won", "broke", "home"] else 0.0
				home[1] += xp_all() - was[1]
				home[2] += r.spoils.size()
			ends[s.over] = ends.get(s.over, 0) + 1
			loot += s.loot
			steps += s.steps
			left += s.dead.size()
		var t := []
		for k in turns:
			var v: Array = turns[k]
			t.append("%s %d: won %d%%, %.1f turns, %.1f fall, hero ends %d%%" % [k, v[0], 100.0 * v[1] / v[0], v[2] / v[0], v[3] / v[0], 100.0 * v[4] / v[0]])
		print("%-7s %s  loot %.0f  steps %.0f  with you %.1f  caught %.1f\n        %s" % [plan, ends, loot / n, steps / n, left / n, hunted / n, "\n        ".join(t)])
		if a.has("save"):
			print("        home with: gold %.0f  xp %.0f  gear %.1f" % [home[0] / n, home[1] / n, home[2] / n])
	G.end()
	J_release()
	B.queue_free()
	await process_frame
	quit()


## The same nights of gate g once for each arm, from a book learned without gifts.
func arms(g: int, n: int, a: Dictionary) -> void:
	var J := load("res://game/j.gd"); var Pack := load("res://game/game_pack.gd"); var Bot := load("res://tests/balance_test.gd")
	load("res://tests/bot_order.gd").run_all()
	PL.save = func(): pass
	B.call_cmd({"cmd": "load_json", "save": FileAccess.get_file_as_string("res://tests/fixtures/saves/%s.json" % a.save)})
	var snap: String = J.json_stringify(D.S)
	var old: Array = a.get("have", [])
	var gods: Array = Pack.GODS.keys()
	var who := {"turns": style if style != "" else null, "skills": true, "market": true, "full": true, "off": {}, "heat": 1.0, "stats": null, "hw": {}, "hwDay": {}}
	var walk := func(seed_: int, book: Dictionary, arm: String) -> Dictionary:
		D.S = J.json_parse(snap)
		J.sk(J.builtin("Math"), "random", Bot.mulberry32(float(seed_)))
		seed(seed_)
		D.S.watches = 1.0
		if g == 6:   # neither save has found all of its keys
			D.S.abbey["open"] = 1.0
			D.S.ti["clrN6"] = 1.0
		D.S["nights"] = {J.s(float(g)): 1.0}   # whoever holds a room there has been down before
		PL.syncArmy()
		var all: Array = N.roster(float(g)).who
		for m in D.S.army:
			if m.uid == all[4].uid:
				D.S["hold"] = {J.s(float(g)): {HOLDS[g]: {"m": m, "day": D.S.day - 1.0}}}
		D.S.army = D.S.army.filter(func(m): return m.uid != all[4].uid)
		Pack.GIFTS = arm != "off"
		var own := old.duplicate()
		if arm in ["supplies", "all"]:
			own += Pack.SUPPLY.slice(0, 5 if a.save == "day26" else 7)
		elif Pack.SUPPLY.has(arm):
			own = [arm] + old.slice(0, 2)
		D.S["pack"] = {"have": own.reduce(func(o, k): o[k] = 1.0; return o, {}), "day": {}}
		var w := Walker.new(str(a.get("style", "fair")), book, func(): Bot.play(who))
		w.probe = {"key": "" if a.get("stair") else HOLDS[g], "ask": arm in ["held", "all"], "god": gods[seed_ % 5] if arm in ["god", "all"] else (arm if gods.has(arm) else "")}
		if Pack.SUPPLY.has(arm):
			w.probe["pack"] = own
		if arm == "early":
			w.probe["early"] = true
		return w.night(float(g), all.slice(0, 4).map(func(m): return m.uid))
	var known := {}
	for i in int(a.get("learn", 6)):
		walk.call(900000 + i, known, "off")
	for arm in a.arms:
		var t := {"won": 0.0, "light": 0.0, "lost": 0.0, "caught": 0.0, "steps": 0.0, "bank": 0.0, "got": 0.0}
		var used := {}
		for i in n:
			var o: Dictionary = walk.call(int(a.get("seed", 1)) * 1000 + i, known.duplicate(true), arm)
			if o.is_empty():
				printerr("the night did not begin: gate %d, %s" % [g, arm])
				continue
			o.merge({"arm": arm, "i": i, "save": a.save, "won": 1.0 if o.over in ["won", "broke"] else 0.0})
			for k in t:
				t[k] += float(o[k]) / n
			for k in o.pressed:
				used[k] = used.get(k, 0) + o.pressed[k]
			print("NIGHT " + JSON.stringify(o))
		print("%s gate %d %-8s won %.0f%%  light %.0f  lost %.2f  caught %.1f  steps %.0f  gold %.0f  xp %.0f  used %s" % [a.save, g, arm, 100.0 * t.won, t.light, t.lost, t.caught, t.steps, t.bank, t.got, used])


## Everything ever learnt, in points.
func xp_all() -> float:
	var x: float = D.S.player.xp
	for l in range(1, int(D.S.player.lvl)):
		x += D.need__f(float(l))
	return x


func J_release() -> void:
	load("res://game/j.gd").release()


func night(s: Rules, plan: String) -> float:
	var caught := 0.0
	var guard := 0
	while s.over == "" and guard < 200:
		guard += 1
		if not s.fight.is_empty():
			var f := s.fight
			G.fight(f.foes, s.dead.map(func(m): return m.id), f.boss)
			battle(f, plan)
			var hp := {}
			for m in s.dead:
				hp[m.id] = G.dead[m.id].hp
			var v: Array = turns.get_or_add(f.what, [0, 0, 0.0, 0.0, 0.0])
			v[0] += 1
			v[1] += 1 if G.out.how == "won" else 0
			v[2] += G.out.turns / (T.BURN if T.on else 1.0)
			v[3] += hp.values().filter(func(x): return x <= 0).size()
			v[4] += maxf(0.0, D.S.player.hp) / PL.pMax()
			s.fought({"how": G.out.how, "turns": G.out.turns, "hp": hp})
		elif not s.bodies.is_empty():
			s.body("raise" if s.dead.size() < 4 else "burn")
		elif s.scene() != "":
			if s.scene() == "caught":
				caught += 1
			var c: Array = s.choices[s.scene()]
			var ok := range(c.size()).filter(func(i): return s.bars(c[i]).is_empty())
			var i := pick(s, plan, ok)
			s.choose(i)
		elif s.gate == 2 and s.should_cover() and rnd.randf() < 0.5:   # a bright lantern burns there
			s.cover()
		else:
			if s.light < 20 and s.dead.size() > 1 and plan != "peek":
				s.burn(s.dead.back().id if plan != "story" else s.dead[0].id)
			else:
				var go_to := way(s, plan)
				if go_to < 0:
					s.leave()
				else:
					s.walk(go_to)
		for x in s.fixes:
			match x[0]:
				"gone": G.gone(x[1])
				"deed": N.deed(x[1])
				"mend": G.mend(x[1], x[2] if x.size() > 2 else Rules.FALLEN_HP)
				"scorch": G.scorch(x[1])
				"rest": G.rest(x[1] if x.size() > 1 else 0.4, x[1] if x.size() > 1 else 0.4, 0.0 if x.size() > 1 else 0.6)
				"join": G.cmd({"do": "join", "who": {"id": x[1].id, "n": x[1].n, "k": x[1].k, "hp": 0.6, "elite": x[1].get("elite", false)}})
		s.fixes = []
	return caught


func pick(s: Rules, plan: String, ok: Array) -> int:
	var want := {"story": {"books": 1, "bell": 1, "glass": 1, "shrift": 1, "relics": 2, "stalls": 2, "post": 1, "supper": 2, "flood": 1, "chapel": 1, "graves": 0, "vault": 2, "cells": 0, "door": 0, "caught": 0, "gutter": 1, "vats": 1, "sluice": 2, "nest": 1, "hoard": 2, "page": 1, "pantry": 0, "rows": 1, "shed": 1, "ring": 1, "well": 0, "press": 2, "sapling": 1, "hanging": 0, "coals": 1, "hall": 1, "spring": 1, "mounds": 1, "crack": 1, "pile": 1,
			"porch": 1, "masks": 1, "warm": 1, "oswin": 1, "seats": 1, "stacks": 2, "desks": 1},
		"two": {"books": 0, "bell": 2, "glass": 2, "shrift": 0, "relics": 2, "stalls": 1, "post": 1, "supper": 2, "flood": 2, "chapel": 1, "graves": 2, "vault": 2, "cells": 0, "door": 0, "caught": 1, "gutter": 1, "vats": 0, "sluice": 0, "nest": 1, "hoard": 2, "page": 2, "pantry": 1, "rows": 1, "shed": 0, "ring": 0, "well": 2, "press": 2, "sapling": 1, "hanging": 1, "coals": 2, "hall": 0, "spring": 0, "mounds": 2, "crack": 2, "pile": 0,
			"porch": 1, "masks": 0, "warm": 1, "oswin": 0, "seats": 2, "stacks": 2, "desks": 3},
		"brute": {"books": 2, "bell": 0, "glass": 0, "shrift": 2, "relics": 0, "stalls": 1, "post": 0, "supper": 0, "flood": 0, "chapel": 0, "graves": 1, "vault": 0, "cells": 1, "door": 1, "caught": 3, "gutter": 0, "vats": 2, "sluice": 1, "nest": 0, "hoard": 0, "page": 2, "pantry": 1, "rows": 0, "shed": 2, "ring": 2, "well": 2, "press": 0, "sapling": 2, "hanging": 1, "coals": 0, "hall": 2, "spring": 0, "mounds": 0, "crack": 2, "pile": 1,
			"porch": 0, "masks": 2, "warm": 0, "oswin": 2, "seats": 2, "stacks": 0, "desks": 3},
		"thief": {"books": 2, "bell": 2, "glass": 0, "shrift": 2, "relics": 0, "stalls": 1, "post": 1, "supper": 0, "flood": 1, "chapel": 1, "graves": 1, "vault": 0, "cells": 1, "door": 2, "caught": 1, "gutter": 1, "vats": 2, "sluice": 0, "nest": 2, "hoard": 0, "page": 2, "pantry": 1, "rows": 1, "shed": 2, "ring": 2, "well": 2, "press": 0, "sapling": 2, "hanging": 1, "coals": 2, "hall": 2, "spring": 1, "mounds": 0, "crack": 2, "pile": 2,
			"porch": 1, "masks": 2, "warm": 1, "oswin": 2, "seats": 2, "stacks": 0, "desks": 3},
		"peek": {"post": 0, "supper": 2, "flood": 1, "chapel": 1, "graves": 1, "vault": 1, "cells": 1, "door": 2, "caught": 1}}
	if s.gate == 5:
		if s.scene() == "caught" and plan != "brute":   # a friend, then your voice, then your knees; a thief shouts first
			for i in ([1, 0, 2, 3] if plan == "thief" else [0, 1, 2, 3]):
				if ok.has(i) and not (i == 2 and s.knelt == 2):
					return i
		var c: int = {"story": {"queue": 1, "robes": 0, "gallery": 0, "table": 1, "desk": 1, "under": 1, "knees": 0, "door": 0},
			"two": {"queue": 1, "robes": 2, "gallery": 2, "table": 2, "desk": 0, "under": 0, "knees": 2, "door": 0},
			"brute": {"queue": 0, "robes": 1, "gallery": 1, "table": 0, "desk": 2, "under": 2, "knees": 2, "door": 1, "caught": 3},
			"thief": {"queue": 1, "robes": 1, "gallery": 1, "table": 0, "desk": 2, "under": 2, "knees": 2, "door": 2}}.get(plan, {}).get(s.scene(), -1)
		return c if ok.has(c) else ok[rnd.randi() % ok.size()]
	if s.scene() == "caught" and s.gate == 4 and plan in ["story", "two"] and ok.has(2):
		return 2
	var i: int = want.get(plan, {}).get(s.scene(), -1)
	return i if ok.has(i) else ok[rnd.randi() % ok.size()]


func way(s: Rules, plan: String) -> int:
	var goal := -1
	for x in s.to[s.at]:
		if x > Rules.DOOR and not s.seen.has(x) and s.light > 60:
			return x
	var fresh := range(1, 8).filter(func(i): return not s.seen.has(i))
	if plan == "wander":
		return s.to[s.at][rnd.randi() % s.to[s.at].size()] if s.at != 0 or not s.seen.has(1) else -1
	if plan == "peek" and s.seen.size() >= 4 or plan == "thief" and (fresh.is_empty() or s.light < 35 or s.loot > 60):
		goal = 0
	elif plan in ["story", "two"] and s.signs.size() >= (3 if plan == "story" else 2) or fresh.is_empty():
		goal = 8
	else:
		fresh.sort_custom(func(x, y): return s.dist(s.at if s.at else 1, x) < s.dist(s.at if s.at else 1, y))
		goal = fresh[0]
	if goal == s.at:
		return -1
	if goal == 0 and s.at == 1:
		return 0
	if s.at == 0:
		return 1
	var best := -1
	for x in s.to[s.at]:
		if x != 0 and (x != 8 or goal == 8) and (best < 0 or s.dist(x, goal if goal else 1) < s.dist(best, goal if goal else 1)):
			best = x
	return best


func _round(kind: String) -> void:
	if not R.act(kind) and T.on and T.up() == "p": R.act("strike")
	while T.on and T.up() not in ["", "p"]: Brain.minion(style)


func battle(f: Dictionary, _plan: String) -> void:
	var S: Dictionary = D.S
	var t := 0
	while S.mode == "battle" and t < 60:
		t += 1
		var best = null
		for e in S.run.enemies:
			if e.hp > 0 and K.reachable(e) and (best == null or e.hp < best.hp):
				best = e
		if best:
			R.setTarget(best.id)
		var hurt := 0.0
		for m in S.army:
			hurt += 1.0 - maxf(0, m.hp) / m.maxHp
		if f.what == "hunter" and S.player.hp < PL.pMax() * 0.4:
			G.over("fled")
			break
		if S.player.hp < PL.pMax() * .35 and S.belt.hp > 0:
			SK.drink("hp")
		elif S.army.size() and hurt / S.army.size() > .3 and SK.canUse("mend"):
			_round("sk:mend")
		elif SK.canUse("curse") and t == 1:
			_round("sk:curse")
		elif SK.canUse("spear"):
			_round("sk:spear")
		else:
			_round("strike")
	if S.mode == "battle":
		G.over("fled")
