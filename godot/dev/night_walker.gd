extends RefCounted
## Walks one night of your own game as somebody at the keyboard would, for the balance bot (tests/balance_test.gd playNight)
## and dev/night_bot.gd "save" runs: the night's rules (scripts/night_rules.gd), the rival (night_race.gd) and the game's
## fights, without a screen. It knows nothing the first time. What it tries, it remembers for its next night in that gate
## (`book`, one for a game): what taught it something it does again, and it leaves alone what cost it someone.
##
## Styles: how it treats those who walk with it when the light runs low.
##   kind  never burns one of its own; turns back while there is light to climb with
##   fair  burns the nameless it raised below; one of its own only when it is dark
##   cold  burns whoever is last whenever the light is low

const Rules := preload("res://scripts/night_rules.gd")
const Race := preload("res://scripts/night_race.gd")
const Sides := preload("res://scripts/night_sides.gd")
const GATES := {0: preload("res://scripts/night_rules_warren.gd"), 1: preload("res://scripts/night_rules_crypt.gd"), 2: preload("res://scripts/night_rules_barrow.gd"), 3: preload("res://scripts/night_rules_cathedral.gd"), 4: preload("res://scripts/night_rules_orchard.gd"), 5: preload("res://scripts/night_rules_throne.gd"), 6: preload("res://scripts/night_rules_abbey.gd")}
const J := preload("res://game/j.gd")
const N := preload("res://game/game_nights.gd")
const G := preload("res://game/game_night.gd")
const D := preload("res://game/game_data.gd")
const Pack := preload("res://game/game_pack.gd")
const TURNS := 80

var style := "fair"
var book := {}          # gate -> {"good": {scene: choice}, "bad": {scene + choice: times}}
var battle: Callable    # plays one action of a fight
var s: Rules
var r: Race
var caught := 0
var met := 0
var fights := {}        # what -> [fought, won, turns, of ours who fell]


func _init(style_: String, book_: Dictionary, battle_: Callable) -> void:
	style = style_
	book = book_
	battle = battle_


## The whole night in gate di, from the stair and home again. Returns what there is to count, or {} if it did not begin.
func night(di: float, who: Array) -> Dictionary:
	if not N.begin(di, who, "", Pack.THINGS.keys().filter(func(k): return Pack.count(D.S, k) > 0).slice(0, 3)):
		return {}
	var S: Dictionary = D.S
	var run: Dictionary = S.night.r
	var m: Dictionary = N.members()
	s = GATES[int(di)].new()
	s.start(int(S.night.n), int(S.night.seed), m.who)
	s.taken = m.taken
	s.roll += s.taken
	s.set_holds(m.hold, m.key)
	s.book(m.book)
	s.carry(N.pack_of(S.night))
	if S.night.n > 0.0 or di > 0.0:
		s.branch(int(S.night.seed))
	r = null
	if S.night.get("race") is Dictionary:
		r = Race.new()
		r.start(s, S.night.race)
	var mem: Dictionary = book.get_or_add(int(di), {"good": {}, "bad": {}})
	var guard := 0
	while s.over == "" and guard < 250:
		guard += 1
		_step(mem)
		if r:
			r.ending()
		_fix()
	if s.over == "":
		s.over = "home"
	var burnt := s.named()
	var hold := {}
	for i in s.hold:
		hold[s.what[i]] = s.hold[i].id
	var o := {"gate": di, "day": S.day, "n": S.night.n, "over": s.over, "signs": s.signs.size(), "light": s.light, "steps": s.steps, "loot": s.loot, "burnt": s.burnt.size(),
		"own": burnt.size(), "lost": S.night.lost, "taken": s.taken.size(), "caught": caught, "rival": 1 if r else 0, "met": met,
		"torn": 1 if r and r.took != "" and not s.signs.has(r.took) else 0, "hoard": 1 if r and r.hoard else 0, "fights": fights}
	N.finish({"over": s.over, "loot": s.loot, "found": s.spoils(), "dead": s.dead.map(func(x): return x.id), "taken": s.taken.map(func(x): return x.id), "hold": hold,
		"crack": s.dead.filter(func(x): return x.get("crack", false)).map(func(x): return x.id), "burnt": burnt, "race": r.result() if r else null})
	o["bank"] = float(J.n(run.get("lastGold"))) if s.over in ["won", "broke", "home"] else 0.0
	o["got"] = float(J.n(run.get("gained")))
	o["gear"] = J.iter(run.get("spoils")).size()
	return o


func _rnd() -> float:
	return J.m_random()


func _step(mem: Dictionary) -> void:
	if not s.fight.is_empty():
		_fight()
	elif not s.bodies.is_empty():
		s.body("raise" if s.can_raise() and s.dead.size() < 5 and s.light > 30 else "burn")
		if r: r.time(0.5)
	elif s.scene() == "guest":
		_guest()
	elif s.scene() != "":
		_choose(mem)
	elif _burn():
		pass
	elif s.sees_hunter() and s.hunter_dist() <= 1 and s.should_cover() and s.light > 30 and _rnd() < 0.5:
		s.cover()
		if r: r.time(1.0)
	else:
		var i := _way()
		if i < 0:
			s.leave()
			return
		s.walk(i)
		if r: r.arrive()


## Somebody goes into the lantern?
func _burn() -> bool:
	if s.light >= (25 if style != "cold" else 40) or s.dead.is_empty() or style == "kind" or s.at == Rules.STAIR:
		return false
	var new: Array = s.dead.filter(func(m): return str(m.id).begins_with("x"))
	if style == "cold":
		s.burn(s.dead.back().id)
		return true
	if not new.is_empty():
		s.burn(new.back().id)
		return true
	if s.light < 8 and s.dead.size() > 1:
		s.burn(s.dead.back().id)
		return true
	return false


## The rival stands there, or was there.
func _guest() -> void:
	var a: Array = r._acts
	if r.met:
		met += 1
	var i := a.find("look")
	if i < 0 and a.has("fight") and s.dead.size() >= 3 and _hero() > 0.6:
		i = a.find("fight")
	if i < 0:
		i = int(_rnd() * a.size())
	r.choose(i)
	r.time(1.0)


func _choose(mem: Dictionary) -> void:
	var k := s.scene()
	var c: Array = s.choices[k]
	var ok := range(c.size()).filter(func(i): return s.bars(c[i]).is_empty())
	if k == "door":
		s.choose(0 if ok.has(0) and s.signs.size() >= 2 else 2)
		if r: r.time(1.0)
		return
	if k == "caught":
		caught += 1
	var i := -1
	if mem.good.has(k) and ok.has(mem.good[k]):
		i = mem.good[k]
	else:   # what is written on it: a name is worth a try, a fight is not
		var w: Array = ok.map(func(x): return (3.0 if c[x].has("does") or c[x].has("want") else (0.4 if str(c[x].l).contains("ight ") else 1.0)) / (1.0 + mem.bad.get("%s%d" % [k, x], 0.0)))
		var t: float = _rnd() * w.reduce(func(a, b): return a + b, 0.0)
		for x in ok.size():
			t -= w[x]
			i = ok[x]
			if t <= 0.0:
				break
	var had := s.signs.size()
	var lost := s.dead.size()
	s.choose(i)
	if s.signs.size() > had:
		mem.good[k] = i
	if s.dead.size() < lost and s.signs.size() == had:
		mem.bad["%s%d" % [k, i]] = mem.bad.get("%s%d" % [k, i], 0.0) + 1.0
	if r: r.time(1.0)


## Which way: the nearest new room; his door once two things are known (three, if there is still light to look for it);
## the stair when the light runs out first. -1: up and out.
func _way() -> int:
	var fresh := range(1, 8).filter(func(i): return not s.seen.has(i) and not s.to[i].is_empty())
	var goal := 0
	for x in s.to[s.at]:   # a look into what branches off, while there is light for it
		if x >= Sides.FIRST and not s.seen.has(x) and s.light > 60:
			return x
	if s.signs.size() >= 3 or (s.signs.size() == 2 and (fresh.is_empty() or s.light < 45)):
		goal = Rules.DOOR
	elif not fresh.is_empty() and s.light >= (30 if style == "kind" else 18):
		fresh.sort_custom(func(x, y): return s.dist(maxi(s.at, 1), x) < s.dist(maxi(s.at, 1), y))
		goal = fresh[0]
	if goal == s.at or (goal == 0 and s.can_leave()):
		return -1
	if s.at == 0:
		return 1 if s.steps == 0 or goal != 0 else -1
	if goal == 0 and s.to[s.at].has(0):
		return 0
	var best := -1
	var ways: Array = s.to[s.at].filter(func(x): return x != 0 and (x != Rules.DOOR or goal == Rules.DOOR))
	for x in ways:
		if best < 0 or s.dist(x, maxi(goal, 1)) < s.dist(best, maxi(goal, 1)):
			best = x
	return best if best >= 0 else s.to[s.at][0]


func _hero() -> float:
	return J.n(D.S.player.hp) / J.n(load("res://game/game_player.gd").pMax())


func _fight() -> void:
	var S: Dictionary = D.S
	var f := s.fight
	G.fight(f.foes, s.dead.map(func(m): return m.id), f.boss)
	var t := 0
	while S.mode == "battle" and t < TURNS:
		t += 1
		battle.call()
		if S.mode == "battle" and _hero() < 0.25 and not s.dead.is_empty():
			G.over("fled")
			break
	if S.mode == "battle":
		G.over("fled")
	var hp := {}
	for m in s.dead:
		hp[m.id] = J.n(G.dead[m.id].hp)
	var v: Array = fights.get_or_add(f.what, [0, 0, 0.0, 0])
	v[0] += 1
	v[1] += 1 if G.out.how == "won" else 0
	v[2] += G.out.turns
	v[3] += hp.values().filter(func(x): return x <= 0.0).size()
	s.fought({"how": G.out.how, "turns": G.out.turns, "hp": hp})
	if r:
		r.fought(f, str(G.out.how), float(G.out.turns))


func _fix() -> void:
	for x in s.fixes:
		match x[0]:
			"gone": G.gone(x[1])
			"mend": G.mend(x[1], x[2] if x.size() > 2 else Rules.FALLEN_HP)
			"scorch": G.scorch(x[1])
			"deed": N.deed(x[1])
			"rest": G.rest(0.4, 0.4, 0.6)
			"join": G.cmd({"do": "join", "who": {"id": x[1].id, "n": x[1].n, "k": x[1].k, "hp": 0.6, "elite": x[1].get("elite", false)}})
	s.fixes = []
