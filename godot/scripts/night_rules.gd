extends RefCounted
## One night in the Sunken Crypt: the rules of the walk (the trial of deeper gates, docs/design/systems/18-one-night.md).
## Where everyone is, the lantern, what stands in each room and what you can do about it, and the Warden, who hunts you.
## Nothing here draws or fights: `fight` holds the fight that must be fought next, and fought() takes how it went. The
## fights themselves are the game's own (game/game_night.gd); scripts/night.gd plays the night.
##
## Words are kept as [text, {name: value}] so the client can put them in the player's language.

const FIRST := [
	{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "can": "Knows the old passwords", "wish": "My grave is in the third hall. Take me there."},
	{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "can": "Digs without tools", "wish": "Do not leave Bram behind."},
	{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "can": "Walks through water, speaks for the dead", "wish": "A family waits at a table. I never blessed them."},
	{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "can": "Hears the Warden, and shows where he is", "wish": "Keep the light up. Please."}]
const NAMELESS := ["The tall one", "The quiet one", "The late one", "The other one"]
const NAMES := {"stair": "The stair", "post": "Guard post", "supper": "The supper table", "flood": "Flooded hall", "chapel": "Cold chapel",
	"graves": "The third hall", "vault": "The silver vault", "cells": "The cells", "door": "The last door"}
const SIGNS := {"face": "his face, in a family portrait", "name": "his name, on a stone", "order": "his last order"}
## The way through: rooms 2 to 6 change places from the second night on. J1 joins 2, 4 and 5; J2 joins 3, 5 and 6.
const LINKS := [[0, 1], [1, 2], [1, 3], [2, 4], [2, 5], [4, 5], [3, 5], [3, 6], [5, 6], [4, 7], [6, 8], [7, 8]]
## Passages that may have fallen in (from the second night on), and the links each takes with it.
const FALLS := {"j1": [[2, 5], [4, 5]], "j2": [[3, 5], [5, 6]], "e68": [[6, 8]], "e78": [[7, 8]]}
const STAIR := 0
const DOOR := 8
const CELLS := 7
const PARTY_MAX := 8
const BURN := 28
const BURN_BODY := 18
const HUNT := 2.4   # how much noise and time brings him one room nearer
const FALLEN_HP := 0.35   # one who falls in a fight gets up again once, cracked, with this much

const G := {"k": "Skeleton Guard", "hp": 0.6, "atk": 1.6}
const L := {"k": "Crypt Legionnaire", "hp": 0.6, "atk": 1.5}
const H := {"k": "Crypt Ghoul", "hp": 0.7, "atk": 1.3}
const P := {"k": "Drowned Priest", "hp": 0.7, "atk": 1.2}
const WARDEN := {"lvl": 14.0, "hp": 2.6, "atk": 2.0}   # no one has ever beaten him here
const SHAKEN := {"lvl": 7.0, "hp": 0.6, "atk": 1.15}   # he almost believes you

var at := 0
var from := 0
var light := 100
var loot := 0
var dead: Array = []      # those who walk with you
var taken: Array = []     # those he locked in the cells
var signs := {}
var done := {}
var seen := {0: true}
var left := {}            # room -> the kinds of the bodies you left there
var bodies: Array = []    # the kinds of the bodies lying here now
var w := DOOR             # where the Warden is
var near := 0.0
var caught := false
var gone := false         # he has laid down his keys
var over := ""            # home, won, broke, fell, locked
var fight := {}           # the fight to be fought now: {foes, boss, what}
var fixes: Array = []     # what the fight's side must do to someone: [what, id or member]
var what: Array = []      # room -> what stands in it
var fallen := ""          # the passage that fell in
var to := {}              # room -> the rooms next to it
var steps := 0
var burnt: Array = []     # names given to the lantern tonight
var rng := RandomNumberGenerator.new()
var _uid := 0


func start(nights := 0, seed_ := -1) -> void:
	if seed_ >= 0:
		rng.seed = seed_
	else:
		rng.randomize()
	dead = FIRST.map(func(m): return m.duplicate())
	var mid := ["supper", "flood", "chapel", "graves", "vault"]
	if nights > 0:   # the first night is the plain one; after it the Crypt is never the same twice
		for i in range(4, 0, -1):
			var j := rng.randi() % (i + 1)
			var t: String = mid[i]
			mid[i] = mid[j]
			mid[j] = t
		fallen = FALLS.keys()[rng.randi() % FALLS.size()]
	what = ["stair", "post"] + mid + ["cells", "door"]
	for i in 9:
		to[i] = []
	for l in LINKS:
		if fallen != "" and FALLS[fallen].has(l):
			continue
		to[l[0]].append(l[1])
		to[l[1]].append(l[0])


# ------------------------------------------------------------------ what is so
func room_name(i: int) -> String:
	return NAMES[what[i]]


func find(id: String) -> Dictionary:
	for m in dead:
		if m.id == id:
			return m
	return {}


## With you, and willing.
func has(id: String) -> bool:
	var m := find(id)
	return not m.is_empty() and not m.get("sulk", false)


func band() -> int:   # 0 bright, 1 dim, 2 dark
	return 0 if light > 60 else (1 if light > 25 else 2)


func step_cost(i: int) -> int:
	return ceili((5.0 + 2.2 * dead.size()) / (2.0 if seen.has(i) else 1.0))


func dist(a: int, b: int) -> int:   # he never climbs the stair
	var q := [[a, 0]]
	var v := {a: true}
	while not q.is_empty():
		var x: Array = q.pop_front()
		if x[0] == b:
			return x[1]
		for y in to[x[0]]:
			if y != STAIR and not v.has(y):
				v[y] = true
				q.append([y, x[1] + 1])
	return 9


func warden_dist() -> int:
	return 9 if gone or at == STAIR else dist(w, at)


func sees_warden() -> bool:
	return not gone and over == "" and (has("wick") or (at != STAIR and warden_dist() < 2))


func can_cover() -> bool:
	return over == "" and not caught and at != STAIR and at != DOOR and not gone and bodies.is_empty() and fight.is_empty()


func can_walk(i := -1) -> bool:
	return over == "" and bodies.is_empty() and fight.is_empty() and scene().is_empty() and (i < 0 or to[at].has(i))


func can_leave() -> bool:
	return over == "" and at == STAIR and seen.has(1)


# ------------------------------------------------------------------ what happens
func _add(n: int) -> void:
	light = clampi(light + n, 0, 100)


func _toward(target: int) -> int:
	var best := w
	for x in to[w]:
		if x != STAIR and dist(x, target) < dist(best, target):
			best = x
	return best


## Time passes. The darker it is, the faster he comes.
func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	near += noise * [1.0, 1.5, 2.4][band()]
	while near >= HUNT and not caught:
		near -= HUNT
		if w != at:
			w = _toward(at)
		if w == at:
			caught = true


func _lose(m: Dictionary) -> void:
	dead.erase(m)
	fixes.append(["gone", m.id])


func _sulk(m: Dictionary) -> bool:   # the friend of the one you gave up
	var p := find(str(m.get("pal", "")))
	if p.is_empty():
		return false
	p["sulk"] = true
	p["wish"] = "Do not speak to me."
	return true


## The Warden leads someone off to the cells. With nobody left, he leads you.
func _drag(m: Dictionary) -> Array:
	w = DOOR
	near = -1.0
	caught = false
	if m.is_empty():
		over = "locked"
		return ["There is nobody left to take but you. He is gentle about it. The key turns."]
	dead.erase(m)
	taken.append(m)
	return ["The Warden takes {n} by the arm, gently, and leads them off to the cells. The key turns.", {"n": m.n}]


func _sign(k: String) -> Array:
	signs[k] = true
	return ["You learned {what}.", {"what": SIGNS[k]}, "good"]


func _fight(foes: Array, why: String, boss = null) -> void:
	var list := foes.map(func(f): return f.duplicate())
	if band() == 2 and boss == null:   # something else comes to a dying light
		list.append(H.duplicate())
	fight = {"foes": list, "boss": boss, "what": why, "at": at}


const TEXT := {
	"post": "Two guards at their post. They have not looked down in two hundred years.",
	"supper": "A family sits at supper, in water to the wrists. One chair at the head is empty.",
	"flood": "Black water, waist deep. Something gold is lying on the bottom.",
	"chapel": "A cold chapel. A row of candles, never lit. It is the only room with a bolt on the inside.",
	"graves": "Rows of small graves. One is open and has been swept clean.",
	"vault": "The family silver, stacked to the roof. Three guards sit on it like hens.",
	"cells": "Every cell is locked from the outside. Behind the last door, a candle is burning.",
	"door": "The last door. The Warden is standing in front of it. He does not raise his weapon yet. “No one passes.”",
	"caught": "Keys, right behind you. The Warden is in the room."}
## who: the one who must be with you and willing. need: how much you must know about him.
const CHOICES := {
	"post": [{"l": "Fight them", "s": "Two foes. Loud."}, {"l": "Let Bram speak", "who": "bram", "s": "Bram knows the word"}, {"l": "Slip past", "s": "They will be here on your way back"}],
	"supper": [{"l": "Fight them", "s": "Four foes. The portrait may not survive."}, {"l": "Sit in the empty chair", "s": "Takes time. Costs 12 light."}, {"l": "Let Father Lorn bless them", "who": "lorn", "s": "The wish he told you about"}],
	"flood": [{"l": "Wade in", "s": "Costs 14 light"}, {"l": "Send Father Lorn under", "who": "lorn", "s": "Water does not trouble him"}, {"l": "Leave it", "s": "Quiet and safe"}],
	"chapel": [{"l": "Light the candles", "s": "+25 light. He will see it."}, {"l": "Bolt the door and rest", "s": "Everyone heals. He loses your trail."}],
	"graves": [{"l": "Let Bram lie down", "who": "bram", "s": "You lose him. It is what he asked for."}, {"l": "Let Oda dig", "who": "oda", "s": "Loot. Bram will hate it."}, {"l": "Touch nothing", "s": "Walk on"}],
	"vault": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Take what you can reach", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Hands in your sleeves"}],
	"cells": [{"l": "Open the last cell", "s": "The hinges will scream"}, {"l": "Leave it shut", "s": "Some doors are shut for a reason"}],
	"door": [{"l": "“You are relieved, Captain.”", "need": 2, "s": "He will listen, if you know who he is"}, {"l": "Fight him", "s": "He has never lost here"}, {"l": "Step back", "s": "Not yet"}],
	"caught": [{"l": "Cover the light. Do not breathe.", "s": "Half the time it works"}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}


## What stands before you: "" for nothing, or the key into TEXT and CHOICES.
func scene() -> String:
	if over != "" or not bodies.is_empty() or not fight.is_empty():
		return ""
	if caught:
		return "caught"
	if at == DOOR:
		return "door"
	return "" if at == STAIR or done.has(at) else what[at]


## May this choice be taken? "" if so, or why not ("who": they are not here to help, "need": you know too little).
func bars(o: Dictionary) -> String:
	if o.has("who") and not has(o.who):
		return "who"
	if o.has("need") and signs.size() < int(o.need):
		return "need"
	return ""


func choose(i: int) -> Array:
	var k := scene()
	if k == "" or i < 0 or i >= CHOICES[k].size() or bars(CHOICES[k][i]) != "":
		return []
	if k != "caught" and k != "door":
		done[at] = true
	match "%s%d" % [k, i]:
		"post0": _fight([G, G], "post")
		"post1":
			loot += 2
			return [["Bram says one word. Both guards step aside, and one presses a coin into his hand."]]
		"post2":
			left[at] = ["Skeleton Guard", "Skeleton Guard"]
			return [["You keep to the wall. Behind you, two heads turn slowly."]]
		"supper0": _fight([H, H, P, H], "supper")
		"supper1":
			_add(-12)
			tick(2)
			return [["You sit. They pass you an empty plate and smile at the picture on the wall: this family, and a tall man with keys."], _sign("face")]
		"supper2":
			var l := find("lorn")
			l["wish"] = "It is done. I will follow you anywhere."
			return [["He says the words he owed them. One by one they lay down their spoons and close their eyes. On the wall behind them: this family, and a tall man with keys."], _sign("face")]
		"flood0":
			_add(-14)
			loot += 14
			tick()
			return [["The cold puts half your lantern out. You come up with a drowned bride's crown."]]
		"flood1":
			loot += 14
			return [["He walks down until it closes over him. He is gone a long time, and comes back with a crown."]]
		"flood2": return [["You walk around the edge. The water follows you a little."]]
		"chapel0":
			_add(25)
			tick(3)
			return [["The candles take one by one. It is beautiful, and it can be seen from everywhere."]]
		"chapel1":
			w = DOOR
			near = -2.0
			fixes.append(["rest"])
			if dead.is_empty():
				return [["The keys go past the door, stop, and go on."]]
			var m: Dictionary = dead[rng.randi() % dead.size()]
			var wish := str(m.get("wish", ""))
			return [["The keys go past the door, stop, and go on. In the dark {n} says: “{wish}”", {"n": m.n, "wish": wish if wish != "" else "I had a name. I think it was short."}]]
		"graves0":
			_lose(find("bram"))
			_add(20)
			var o := find("oda")
			if not o.is_empty():
				o["pal"] = ""
				o["sulk"] = false
				o["wish"] = "You kept your word to him. I saw."
			return [["He folds his hands. The stone beside his reads EDRIK, CAPTAIN OF KEYS, and that grave is empty. Bram's fire goes into your lantern on its own."], _sign("name")]
		"graves1":
			loot += 12
			tick()
			var out := [["She is quick. Rings, buckles, and an empty coffin with a plate: EDRIK, CAPTAIN OF KEYS."]]
			var b := find("bram")
			if not b.is_empty():
				b["sulk"] = true
				b["wish"] = "Do not speak to me."
				out.append(["Bram turns his face to the wall.", {}, "bad"])
			return out + [_sign("name")]
		"graves2": return [["You leave the dead as they are. For once."]]
		"vault0": _fight([G, L, G], "vault")
		"vault1":
			_add(-10)
			loot += 12
			tick()
			return [["A cup. Another cup. One of the guards opens an eye, and you stop at two."]]
		"vault2": return [["You count forty candlesticks and touch none of them."]]
		"cells0":
			tick(2)
			return [["A keeper's bones sit at a desk, the book's chain still on the wrist. He had himself locked in. Pinned to the door is an order: “Hold this post until I return.”"], _sign("order")]
		"cells1": return [["You put your ear to it. Someone in there is writing."]]
		"door0":
			if signs.size() >= 3:
				return _relieve()
			_fight([], "shaken", SHAKEN)
			return [["He almost believes you, and his sword arm does not."]]
		"door1":
			_fight([], "warden", WARDEN)
			return []
		"door2":
			_step_back()
			return [["You back away. He lets you. He is not here to chase, he is here to hold the door. Then you hear him pick up his keys."]]
		"caught0": return _hide()
		"caught1": return _run()
		"caught2":
			var m2: Dictionary = dead[0] if not dead.is_empty() else {}
			var out2 := [_drag(m2)]
			if not m2.is_empty() and _sulk(m2):
				out2.append(["{n} saw you do it.", {"n": find(m2.pal).n}, "bad"])
			return out2
	return []


func _relieve() -> Array:
	gone = true
	loot += 40
	over = "won"
	return [["“Captain Edrik.” Nobody has said it in two hundred years." if signs.has("name") else "He hears the order in your mouth."],
		["He looks at the keys as if someone had just put them in his hand. Then he gives them to you, and walks you up to the stair with his lamp held high."]]


func _step_back() -> void:
	at = from
	w = DOOR
	near = 0.0


func _hide() -> Array:
	if rng.randf() < (0.5 if light > 0 else 0.2):
		caught = false
		var best := DOOR   # he goes on towards his door
		for x in to[at]:
			if x != STAIR and dist(x, DOOR) < dist(at, DOOR):
				best = x
		w = best
		near = -1.0
		_add(-5)
		return [["He stands so close you can smell the river on him. Then the keys move off."]]
	return [["He lifts the cloth off your lantern."], _drag(dead[rng.randi() % dead.size()] if not dead.is_empty() else {})]


func _run() -> Array:
	if light == 0 and dead.is_empty():
		return [_drag({})]
	_add(-15)
	var here := at
	var ways: Array = to[at].filter(func(x): return seen.has(x) and x != DOOR)
	ways.sort_custom(func(a, b): return a < b)
	at = ways[0] if not ways.is_empty() else here
	from = at
	caught = false
	near = 0.0
	var out := []
	if (rng.randf() < 0.4 or light == 0) and not dead.is_empty():
		out = [["You run."], _drag(dead.back())]
	else:
		out = [["You run. Everyone keeps up." if not dead.is_empty() else "You run."]]
		w = here
	if at == STAIR:
		out.append(["The stair, at last."])
	return out


func walk(i: int) -> Array:
	if not can_walk(i):
		return []
	_add(-step_cost(i))
	from = at
	at = i
	steps += 1
	var known: bool = seen.has(i)
	seen[i] = true
	if i == STAIR:
		near = 0.0
		return [["The stair. Above you is the way out."]]
	if i == DOOR:
		w = DOOR
		near = 0.0
		return []
	if left.has(i):
		var ks: Array = left[i]
		left.erase(i)
		_fight(ks.map(func(k): return {"Skeleton Guard": G, "Crypt Legionnaire": L, "Crypt Ghoul": H, "Drowned Priest": P}[k]), "left")
		return [["What you left here is standing."]]
	return _arrive(known)


func _arrive(known: bool) -> Array:
	var out := []
	if at == CELLS and not taken.is_empty():
		out.append(["You find {list} in the first cell, waiting.", {"list": taken.map(func(m): return m.n)}])
		for m in taken:
			m["sulk"] = false
			dead.append(m)
		taken = []
	if w == at and not gone:
		caught = true
	else:
		tick()
	if not caught and light == 0:
		out.append(["Your lantern is out. Every sound is keys.", {}, "bad"])
	if out.is_empty() and known and not caught and done.has(at):
		out.append(["Nothing has moved. Almost nothing."])
	return out


## How the fight went: {how: won, fled or fell, turns, hp: {id: health left}}.
func fought(res: Dictionary) -> Array:
	var f := fight
	fight = {}
	var out := []
	_add(-int(res.get("turns", 0)))   # every turn burns light
	if res.how == "fell":
		over = "fell"
		return [["He does not even hurry."] if f.what == "warden" else ["The light goes out of your hand."]]
	var cracked := []
	var broken := []
	for m in dead.duplicate():
		if float(res.hp.get(m.id, 1.0)) > 0.0:
			continue
		if m.get("crack", false):
			broken.append(m.n)
			_lose(m)
			if _sulk(m):
				pass
		else:
			m["crack"] = true
			cracked.append(m.n)
			fixes.append(["mend", m.id])
	if not broken.is_empty():
		out.append(["{list}: broken in the fight, and will not stand again.", {"list": broken}, "bad"])
	if not cracked.is_empty():
		out.append(["{list}: fell, and got up cracked. Next time they stay down.", {"list": cracked}, "bad"])
	if res.how == "fled" and dead.is_empty() and f.what in ["warden", "shaken"]:
		return out + [_drag({})]
	if res.how == "fled":
		done.erase(at)
		if f.what == "left":
			left[at] = f.foes.map(func(x): return x.k)
			done[at] = true
		if f.what in ["warden", "shaken"]:
			_step_back()
			out.push_front(["You break away while you still can."])
		else:
			at = from
			out.push_front(["You run back the way you came."])
		if not dead.is_empty():   # the last in line pays for it
			var m: Dictionary = dead.back()
			dead.erase(m)
			taken.append(m)
			out.append(["{n} was the last in line, and is not behind you any more.", {"n": m.n}, "bad"])
		return out
	var ks: Array = f.foes.map(func(x): return x.k)
	match f.what:
		"post":
			loot += 6
			bodies = ks.slice(0, 1)
			tick()
			out.push_front(["Shields break on the stairs."])
		"supper":
			loot += 12
			bodies = ks.slice(0, 1)
			tick()
			out.push_front(["The table goes over. The portrait above it lands face down in the water, ruined."])
		"vault":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			out.push_front(["It is loud, and it goes on too long."])
		"left":
			out += _arrive(true)
		"shaken":
			out += _relieve()
		"warden":
			over = "broke"
			gone = true
			loot += 40
			out.push_front(["The cage of his helm is empty when it stops. The keys lie in the water. Nobody relieved him, and nobody will."])
	return out


func body(how: String) -> Array:
	if bodies.is_empty():
		return []
	var k: String = bodies.pop_front()
	match how:
		"raise":
			var m := {"id": "x%d" % _uid, "n": NAMELESS[_uid % NAMELESS.size()], "k": k, "pal": "", "can": "Fights for you", "wish": ""}
			_uid += 1
			dead.append(m)
			_add(-5)
			fixes.append(["join", m])
			return [["It stands up and waits for an order. Your lantern dips."]]
		"burn":
			_add(BURN_BODY)
			return [["It burns green, and you do not ask who it was."]]
	left[at] = left.get(at, []) + [k]
	return [["You step over it. It will not lie there for long."]]


func can_raise() -> bool:
	return dead.size() < PARTY_MAX


func burn(id: String) -> Array:
	var m := find(id)
	if m.is_empty() or over != "" or not fight.is_empty():
		return []
	_lose(m)
	burnt.append(m.n)
	_add(BURN)
	var out := [["{n} looks at you the whole time. The lantern roars.", {"n": m.n}]]
	if _sulk(m):
		out.append(["{n} will not help you any more.", {"n": find(m.pal).n}, "bad"])
	return out


func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	for x in to[w]:
		if x != STAIR and dist(x, at) > dist(w, at):
			w = x
			break
	near = -1.5
	return [["You pull the cloth over the lantern and count to a hundred. The keys drift away."]]


func leave() -> Array:
	if can_leave():
		over = "home"
	return []
