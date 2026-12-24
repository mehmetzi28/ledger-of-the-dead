extends RefCounted
## The rival in the same gate on the same night (docs/design/systems/18-one-night.md). They walk from room to room as your
## time passes, open what is shut, take what is worth taking and raise who fell; what they took is not there when you come.
## This file holds the walk and draws nothing: scripts/night_rival.gd draws it, scripts/night.gd leads it, and
## game/game_race.gd says on which nights they come. They keep to a few rooms of each gate (ROOMS); the
## way in, the cells and the rooms you rest or drink in are left alone.

const Rules = preload("res://scripts/night_rules.gd")

const WORK := 3.0     # how long a room takes them, in steps of yours
const MOST := 3       # rooms in one night
const HAUL := 10      # what they carry off from a room of loot
const HOARD := 25     # and from behind the last door
const SHY := 4.0      # how long you do not meet again
## Gate -> the rooms they are after -> what can be learned there ("": only loot).
const ROOMS := {0: {"vats": "trade", "hoard": "", "page": "line"},
	1: {"supper": "face", "flood": "", "graves": "name", "vault": ""},
	2: {"ring": "eleven", "hall": "oath", "mounds": "", "crack": "sleeper"},
	3: {"books": "hand", "glass": "", "relics": "", "shrift": "vow"},
	4: {"shed": "page", "ring": "fence", "well": "water", "press": ""},
	5: {"desk": "name", "under": "chain", "gallery": "", "table": "voice"},
	6: {"masks": "face", "oswin": "hand", "seats": "wish", "stacks": ""}}
## Who stood in those rooms: the first of them walks with the rival afterwards, one is left lying.
const FELL := {0: {"vats": ["Tannery Brute"], "hoard": ["Warren Bandit", "Tannery Brute"]},
	1: {"supper": ["Crypt Ghoul", "Crypt Ghoul"], "vault": ["Skeleton Guard", "Crypt Legionnaire"]},
	2: {"mounds": ["Barrow Wight", "Pyre Witch"]},
	3: {"relics": ["Stone Gargoyle", "Nave Stalker"]},
	4: {"press": ["Rust Knight", "Thorn Troll"]},
	5: {"table": ["Throne Guard", "Ash Revenant"]},
	6: {"stacks": ["Chained Lector", "Drowned Novice"]}}
## And who stands with them when it comes to blows.
const WITH := {0: ["Warren Bandit", "Tunnel Rat"], 1: ["Skeleton Guard", "Crypt Ghoul"], 2: ["Ash Husk", "Barrow Wight"], 3: ["Stone Gargoyle", "Nave Stalker"],
	4: ["Rust Knight", "Thorn Troll"], 5: ["Throne Guard", "Ash Revenant"], 6: ["Plague-Year Mourner", "Drowned Novice"]}

var rules: Rules
var who := ""
var at := 0
var wait := WORK        # what is left to do in the room they are in; 0: they are walking
var clock := 0.0
var shy := 0.0
var loot := 0
var took := ""          # the one thing they tore out and carry: nobody can learn it where it was
var knows: Array = []   # all they know of the hunter, from this night and those before
var emptied := {}       # room -> {sign: what could be learned there, torn: they have it with them}
var told := {}          # rooms you have seen empty
var with: Array = []    # the kinds of those they raised
var trail: Array = []   # every way they went: [from, to]
var met := false        # they stand before you now
var was_done := false   # and the room was done with, when a fight began in it
var out := false        # they are not down here any more
var hoard := false      # they were behind the last door
var spoilt := false     # and you found it so
var seen := ""          # where you last saw a sign of them
var _acts: Array = []

const KEPT := ["at", "wait", "clock", "shy", "loot", "took", "knows", "emptied", "told", "with", "trail", "met", "was_done", "out", "hoard", "spoilt", "seen"]


## o: what the game says of tonight (L_GameRace.begin).
func start(r: Rules, o: Dictionary) -> void:
	rules = r
	who = str(o.n)
	knows = Array(o.knows).map(func(k): return str(k)).filter(func(k): return rules.sign_words.has(k))
	if str(o.get("walk", "")) != "":
		var d: Dictionary = str_to_var(str(o.walk))
		for k in KEPT:
			if d.has(k):
				set(k, d[k])
	else:   # they came down before you, and begin as far away from you as can be
		var far := -1
		for i in _wanted():
			var n := _way(rules.at, i).size()
			if n > far:
				far = n
				at = i
		out = far < 0
	_scene()


func keep() -> String:
	var d := {}
	for k in KEPT:
		d[k] = get(k)
	d["clock"] = snappedf(clock, 0.001)
	d["shy"] = snappedf(shy, 0.001)
	return var_to_str(d)


## What the game remembers when you are home.
func result() -> Dictionary:
	return {"at": seen, "knows": knows, "hoard": hoard}


# ------------------------------------------------------------------ their walk
func _wanted() -> Array:
	var here: Dictionary = ROOMS[rules.gate]
	return range(1, 8).filter(func(i): return here.has(rules.what[i]) and i != rules.at and not (emptied.has(i) or rules.done.has(i) or rules.left.has(i) or rules.hold.has(i)))


## How much there is to learn in the rooms they go to.
func _all() -> int:
	return ROOMS[rules.gate].values().filter(func(s): return s != "").size()


## The rooms from a to b, without a; [] when there is no way. Nobody passes one of yours who holds a room.
func _way(a: int, b: int) -> Array:
	var q := [[a]]
	var v := {a: true}
	while not q.is_empty():
		var p: Array = q.pop_front()
		if p[-1] == b:
			return p.slice(1)
		for y in rules.to[p[-1]]:
			if not v.has(y) and not rules.hold.has(y) and (y == b or (y != Rules.STAIR and y != Rules.DOOR)):
				v[y] = true
				q.append(p + [y])
	return []


## How many rooms away they are, or 9.
func far() -> int:
	if out:
		return 9
	if at == rules.at:
		return 0
	var n := _way(rules.at, at).size()
	return n if n > 0 else 9


func in_sight() -> bool:
	return not out and rules.at != Rules.STAIR and far() < 2


## Time passes for them as it does for you. Returns what there is to say of it.
func time(n: float) -> Array:
	var before := met
	if not out and not met and rules.over == "" and not rules.caught:
		shy = maxf(0.0, shy - n)
		clock += n
		while clock >= 1.0 and not met and not out:
			clock -= 1.0
			_step()
	var said := []
	if met and not before:
		said = [["A pale lantern comes in out of the dark. It is {n}.", {"n": who}, "bad"]]
	return said + _look()


func _step() -> void:
	if wait > 0.0:
		wait -= 1.0
		if wait <= 0.0:
			_empty()
		return
	var goal := Rules.STAIR
	var path := []
	var rooms := _wanted() if emptied.size() < MOST else []
	for i in rooms:
		var p := _way(at, i)
		if not p.is_empty() and (path.is_empty() or p.size() < path.size()):
			path = p
			goal = i
	if path.is_empty() and knows.size() >= _all() and not hoard:   # with everything there is to know they go to the last door
		goal = Rules.DOOR
		path = _way(at, goal)
	if path.is_empty():
		goal = Rules.STAIR
		path = _way(at, goal)
	if path.is_empty() or (path[0] == rules.at and (rules.at == Rules.DOOR or not rules.fight.is_empty())):
		return   # no way through just now
	trail.append([at, path[0]])
	at = path[0]
	if at == Rules.STAIR:
		out = true
	elif at == Rules.DOOR:
		hoard = true
		knows = []
	elif at == rules.at and shy <= 0.0:
		met = true
	elif at == goal:
		wait = WORK


func _empty() -> void:
	if at == rules.at or rules.done.has(at) or rules.hold.has(at):   # you were quicker
		return
	var key: String = rules.what[at]
	var s: String = ROOMS[rules.gate][key]
	var torn: bool = s != "" and took == "" and not rules.signs.has(s)
	emptied[at] = {"sign": s, "torn": torn}
	if s == "":
		loot += HAUL
		rules.done[at] = true   # there is nothing left to choose
	elif not knows.has(s):
		knows.append(s)
	if torn:
		took = s
	if FELL[rules.gate].has(key):
		with.append(FELL[rules.gate][key][0])


# ------------------------------------------------------------------ what you find
## You came into a room. Theirs, or one they were in?
func arrive() -> Array:
	var say := time(1.0)
	if not met and not out and at == rules.at and at != Rules.STAIR and at != Rules.DOOR and not rules.caught and shy <= 0.0:
		met = true
		say.append(["You are not the only one here. {n} looks up from the work.", {"n": who}, "bad"])
		say += _look()
	return say


## What is so in the room you are in: said once, and its scene put before the room's own.
func _look() -> Array:
	var say := []
	var i := rules.at
	if met and at != i:   # you ran from the hunter, and from them
		_part()
	if in_sight():
		seen = rules.what[at]
	if emptied.has(i):
		seen = rules.what[i] if seen == "" or not in_sight() else seen
		if not told.has(i) and not met:
			told[i] = true
			say.append(["Somebody was here before you. The best of it is gone." if emptied[i].sign == "" else "Somebody was here before you."])
			var key: String = rules.what[i]
			if FELL[rules.gate].has(key) and not rules.caught and rules.fight.is_empty():
				rules.bodies = rules.bodies + [FELL[rules.gate][key][-1]]
	_scene()
	return say


func _scene() -> void:
	var i := rules.at
	var c := []
	var text := ""
	if met:
		text = "Two books on two chains, and one lantern too many. The dead behind both of you wait for a word."
		c.append(["fight", "Fight for what they took", "Two of their dead. Loud."])
		if took != "" and not rules.signs.has(took) and rules.loot >= 4:
			c.append(["pay", "Buy back what they tore out", "Half your loot"])
		if not rules.gone:
			c.append(["shout", "Shout, and step back", "The hunter comes. They run, and drop things."])
		c.append(["pass", "Let them pass", "They go on with it"])
	elif emptied.has(i) and emptied[i].sign != "" and not rules.done.has(i):
		var k: String = emptied[i].sign
		if emptied[i].torn and not rules.signs.has(k):
			text = "Something was torn out here, and carried off."
		else:
			text = "They left in a hurry. What they were reading still lies open."
			c.append(["look", "Look where they looked", "You learn it for nothing"])
		c.append(["search", "Search what they left", "A little loot. Takes time."])
		c.append(["on", "Walk on", "Their steps lead out of here"])
	_acts = c.map(func(x): return x[0])
	rules.guest = "" if c.is_empty() else "guest"
	rules.text["guest"] = text
	rules.choices["guest"] = c.map(func(x): return {"l": x[1], "s": x[2]})


func choose(k: int) -> Array:
	if rules.scene() != "guest" or k < 0 or k >= _acts.size():
		return []
	var say := []
	match _acts[k]:
		"fight":
			was_done = rules.done.has(rules.at)
			rules._fight(WITH[rules.gate].map(func(x): return rules.foe_of(x)), "race")
			return [["{n} steps back, and the dead step forward.", {"n": who}]]
		"pay":
			var half := ceili(rules.loot / 2.0)
			rules.loot -= half
			loot += half
			say = [["{n} counts it, twice, and holds the torn page up to your lantern just long enough.", {"n": who}], rules._sign(took)]
			took = ""
			_part()
		"shout":
			var drop := ceili(loot / 2.0)
			rules.loot += drop
			loot -= drop
			_flee()
			rules.tick(4.0)
			say = [["Your voice goes through every room there is. {n} is gone before it comes back.", {"n": who}]]
			if drop > 0:
				say.append(["What they dropped is yours: loot {k}.", {"k": drop}, "good"])
		"pass":
			_part()
			say = [["{n} puts a finger on the lips, and walks round you. Your dead turn their heads after theirs.", {"n": who}]]
		"look":
			rules.done[rules.at] = true
			say = [rules._sign(emptied[rules.at].sign)]
		"search":
			rules.done[rules.at] = true
			rules.loot += 4
			rules.tick()
			say = [["A ring, a buckle, a candle still warm. They have not been gone long."]]
		"on":
			rules.done[rules.at] = true
			say = [["Pale steps in the dust, and the marks of others behind them."]]
	_scene()
	return say


func _part() -> void:
	met = false
	shy = SHY
	wait = 0.0


func _flee() -> void:
	met = false
	out = true
	trail.append([at, rules.from if rules.to[at].has(rules.from) else rules.to[at][0]])


## A fight is over; f: the fight it was.
func fought(f: Dictionary, how: String, turns: float) -> Array:
	var say := []
	if f.what == "race" and rules.over == "":
		if was_done:
			rules.done[int(f.at)] = true
		if how == "won":
			if loot > 0:
				say.append(["They run, and leave the sack: loot {k}.", {"k": loot}, "good"])
			else:
				say.append(["They run, and leave their dead.", {}, "good"])
			rules.loot += loot
			loot = 0
			if took != "" and not rules.signs.has(took):
				say.append(rules._sign(took))
			took = ""
			rules.bodies = rules.bodies + [WITH[rules.gate][0]]
			_flee()
		else:
			_part()
	return say + time(turns / 3.0)


## The hunter is settled: was the hoard behind his door still whole?
func ending() -> Array:
	if not hoard or spoilt or not rules.over in ["won", "broke"]:
		return []
	spoilt = true
	rules.loot = maxi(0, rules.loot - HOARD)
	return [["Behind the last door the hoard lies open, and half of it is gone. {n} was here.", {"n": who}, "bad"]]
