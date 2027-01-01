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
##
## It carries what suits the gate (CARRY), presses what waits for a word (_press), asks who holds a room, and burns, raises
## or leaves as its god would have it. With L_GamePack.GIFTS off it plays as it did before there were any of these.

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
## Gate -> the gate supplies worth a place there; the first old things fill the rest. An Iron graft only if nobody going can do one of Rules.GIFTS.
const CARRY := {0: ["rats", "bolt"], 1: ["rats", "bolt"], 2: ["rats", "bolt"], 3: ["rats", "bolt"], 4: ["bolt", "graft"], 5: ["bolt", "writ"], 6: ["ink", "bolt"]}

var style := "fair"
var book := {}          # gate -> {"good": {scene: choice}, "bad": {scene + choice: times}}
var battle: Callable    # plays one action of a fight
var s: Rules
var r: Race
var caught := 0
var met := 0
var fights := {}        # what -> [fought, won, turns, of ours who fell]
var probe := {}         # dev/night_bot.gd: "pack": exactly these go down, "key": where it begins, "god": another god's rule or "", "ask": false: nobody is asked, "early": true: its own burn as soon as the first for the Profane
var pressed := {}       # what it used -> how often: "rats", "bolt", "ink", "vesh", "ask"
var _back := false      # it went back to who holds a room
var _last := {}         # scene -> what it chose there last
var _shut := {}         # scene -> what Wet ink has crossed out


func _init(style_: String, book_: Dictionary, battle_: Callable) -> void:
	style = style_
	book = book_
	battle = battle_


## The whole night in gate di, from the stair and home again. Returns what there is to count, or {} if it did not begin.
func night(di: float, who: Array) -> Dictionary:
	if not N.begin(di, who, probe.get("key", ""), probe.get("pack", _carry(di, who))):
		return {}
	var S: Dictionary = D.S
	var run: Dictionary = S.night.r
	var m: Dictionary = N.members()
	s = GATES[int(di)].new()
	s.start(int(S.night.n), int(S.night.seed), m.who)
	s.taken = m.taken
	s.roll += s.taken
	s.set_holds(m.hold, m.key)
	s.god = str(probe.get("god", S.night.get("god", "")))
	s.asked = not Pack.GIFTS or not probe.get("ask", true)
	s.book(m.book)
	s.carry(N.pack_of(S.night))
	if S.night.n > 0.0 or di > 0.0:
		s.branch(int(S.night.seed))
	r = null
	if S.night.get("race") is Dictionary:
		r = Race.new()
		r.start(s, S.night.race)
		s.robbed = r.emptied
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
		"torn": 1 if r and r.took != "" and not s.signs.has(r.took) else 0, "hoard": 1 if r and r.hoard else 0, "fights": fights, "pack": N.pack_of(S.night), "god": s.god, "pressed": pressed}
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
		s.body(_body())
		if r: r.time(0.5)
	elif s.scene() == "guest":
		_guest()
	elif s.scene() != "":
		_choose(mem)
	elif _press(mem) or _burn():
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


## Three slots: what suits this gate, then the others in the order of the table.
func _carry(di: float, who: Array) -> Array:
	var have: Array = Pack.THINGS.keys().filter(func(k): return Pack.count(D.S, k) > 0)
	if Pack.GIFTS:
		var can: Array = D.S.army.filter(func(m): return who.has(m.uid)).map(func(m): return N.does(m))
		var best: Array = CARRY[int(di)].filter(func(k): return have.has(k) and (k != "graft" or not Rules.GIFTS.all(func(v): return can.has(v))))
		have = best + have.filter(func(k): return not best.has(k))
	return have.slice(0, Pack.SLOTS)


## How whole you all are, 0 to 1: the hero counts as much as the others together.
func _health() -> float:
	var of := s.dead.map(func(m): return J.n(G.dead[m.id].hp) / J.n(G.dead[m.id].maxHp))
	return _hero() if of.is_empty() else (_hero() + of.reduce(func(a, b): return a + b, 0.0) / of.size()) / 2.0


## What to do with a body: by the light and the room in the line, and by the god.
func _body() -> String:
	if s.god == "hon" and s.dead.any(func(m): return m.get("crack", false)):
		return "burn"
	if s.god == "ulm" and s.light > 30 and s.dead.size() >= 3 and _health() < 0.85:
		return "leave"
	if s.pack.has("pitch") and s.light <= 60:
		return "burn"
	return "raise" if s.can_raise() and s.dead.size() < 5 and s.light > 30 else "burn"


## What waits for a word, when it is worth one.
func _press(mem: Dictionary) -> bool:
	if s.can_ask() and (s.gate != 1 or s.light <= 80):
		s.ask()
		return _pressed("ask")
	var close := s.sees_hunter() and s.hunter_dist() <= 1
	if s.can_use("bolt") and s.light >= 30 and _health() < (0.8 if close or _way() == Rules.DOOR else 0.6):
		s.use_now("bolt")
		return _pressed("bolt")
	for k in ["rats", "vesh"]:
		if close and s.can_use(k):
			s.use_now(k)
			return _pressed(k)
	if s.can_use("ink") and s.signs.size() < 3 and _again(mem, s.what[s.at]):
		_shut[s.what[s.at]] = _last[s.what[s.at]]
		s.use_now("ink")
		return _pressed("ink")
	return false


func _pressed(k: String) -> bool:
	pressed[k] = pressed.get(k, 0) + 1
	return true


## Could this room have taught something it did not?
func _again(mem: Dictionary, k: String) -> bool:
	if not _last.has(k) or mem.good.get(k, -1) == _last[k] or s.signs.has(Race.ROOMS[s.gate].get(k, "")):
		return false
	var c: Array = s.choices[k]
	return (mem.good.has(k) and s.bars(c[mem.good[k]]).is_empty()) or \
		(Race.ROOMS[s.gate].get(k, "") != "" and range(c.size()).any(func(i): return i != _last[k] and (c[i].has("does") or c[i].has("want")) and s.bars(c[i]).is_empty()))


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
	if s.light < (25 if (s.god == "dis" and s.named().is_empty()) or probe.get("early") else 8) and s.dead.size() > 1:   # to the Profane the first of them is a full lantern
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
	if ok.size() > 1:
		ok.erase(_shut.get(k, -1))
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
	_last[k] = i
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
	if not s.asked and not _back and _wants():   # once, back through the next door to who kept something
		for i in s.hold:
			if s.hold[i].get("since", false) and s.to[s.at].has(i):
				_back = true
				return i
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


## Would what they kept be worth a step back? Water to let out, a lamp when it is dark, a page to tear; the rest is asked for at once.
func _wants() -> bool:
	return int(s.get("water")) >= 2 if s.gate == 0 else (s.get("wrote").size() >= 2 if s.gate == 6 else s.gate == 1 and s.light <= 30)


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
		if S.mode == "battle" and _hero() < (0.4 if s.pack.has("writ") and not f.what in ["hunter", "shaken"] else 0.25) and not s.dead.is_empty():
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
			"rest": G.rest(x[1] if x.size() > 1 else 0.4, x[1] if x.size() > 1 else 0.4, 0.0 if x.size() > 1 else 0.6)
			"join": G.cmd({"do": "join", "who": {"id": x[1].id, "n": x[1].n, "k": x[1].k, "hp": 0.6, "elite": x[1].get("elite", false)}})
	s.fixes = []
