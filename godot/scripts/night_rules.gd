extends RefCounted
## A night in a gate: the rules of the walk (docs/design/systems/18-one-night.md). Where everyone is, the lantern, what
## stands in each room and what you can do about it, and the hunter of the place. This file holds what every gate
## shares; a gate's own rooms, words and hunter are in night_rules_crypt.gd, night_rules_warren.gd and so on, which extend it.
## Nothing here draws or fights: `fight` holds the fight that must be fought next, and fought() takes how it went. The
## fights themselves are the game's own (game/game_night.gd); scripts/night.gd plays the night.
##
## Words are kept as [text, {name: value}, tone] so the client can put them in the player's language.

const Voices = preload("res://scripts/night_voices.gd")
const Sides = preload("res://scripts/night_sides.gd")
const NAMELESS := ["The tall one", "The quiet one", "The late one", "The other one"]
const STAIR := 0
const CELLS := 7
const DOOR := 8
const PARTY_MAX := 8
const HOLDS := 2           # rooms of one gate you can hold at once
const BURN := 28
const BURN_BODY := 18
const PITCH := 40          # what the first body gives with Barrow pitch on it
const BOLT := 10           # light a Crypt bolt costs
const VESH := 8.0          # how long Vesh holds the hunter, as time and noise bring him nearer (HUNT)
const GIFTS := ["speak", "dig", "bless", "hear"]   # what an Iron graft can give, the first that is missing
## Rooms whose look a choice changed for good: Wet ink does nothing there.
const SET := ["supper", "flood", "chapel", "robes", "gallery", "knees"]
const HUNT := 2.4          # how much noise and time brings the hunter one room nearer
const FALLEN_HP := 0.35    # one who falls in a fight gets up again once, cracked, with this much

# --- what a gate says of itself (_init of its own file)
var gate := 1             # which gate of the game it is (its foes, its fields)
var first: Array = []     # those who go down with you when you bring nobody
var names := {}           # what stands in a room -> the room's name
var sign_words := {}      # what you can learn here: key -> [on its sign, after "You learned"]
var links: Array = []     # which rooms are next to each other
var falls := {}           # passages that may have fallen in, and the links each takes with it
var ends: Array = []      # what the first room and the last two are: [stair, first room, cells, door]
var middle: Array = []    # the five that change places from the second night on
var nooks: Array = []     # the rooms with a wall to spare, where a side room can branch off (scripts/night_sides.gd)
var text := {}            # what is said when you come in
## Room -> what you can do there: {l, s (small print), does: the one who must be with you and able, want: the one who
## must be with you and wish for it, need: how much you must know about the hunter, wet: only in water}.
var choices := {}
var hunter := {}          # the hunter in a fight: {strong: he has never lost, weak: he almost believes you}
var stranger := {}        # who joins a fight in the dark
var say_ := {}            # the lines every gate has, in its own words

# --- where the night stands
var at := 0
var from := 0
var light := 100:
	set = _set_light
var loot := 0:
	set = _set_loot
var dead: Array = []      # those who walk with you
var roll: Array = []      # everyone who did tonight
var taken: Array = []     # those locked in the cells
var signs := {}
var done := {}
var seen := {0: true}
var left := {}            # room -> the kinds of the bodies you left there
var bodies: Array = []    # the kinds of the bodies lying here now
var w := DOOR             # where the hunter is
var near := 0.0
var caught := false:
	set = _set_caught
var gone := false         # the hunter hunts no more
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
var most := PARTY_MAX     # how many may walk with you
var holding := false      # may a room be held? only in your own game: a hold lasts from night to night
var hold := {}            # room -> the one of yours who holds it
var voices := Voices.new()   # what they say aloud: it only looks on
var guest := ""           # "guest": somebody else's scene comes before the room's own (scripts/night_race.gd writes and answers it)

var pack := {}            # what you carry and have not used yet: key -> how many (game/game_pack.gd says what they are)
var found: Array = []     # those of them you came by down here: what is left of these goes home with you
var grand := false        # the body lying here rises as an elite
var vow := false          # you swore to win the next fight with nobody down
var used: Array = []      # what one of them just did, to be said: lines (unpacked)

var god := ""             # whose rule holds tonight (L_GamePack.GODS), or ""
var prayed := false      # Vesh has frozen him once
var asked := false       # one of those who hold a room has given you what they kept
var fell := {}           # room where those who stood there fell -> the kinds of the bodies that are gone from it
var risen := {}          # room where what you left stood up again -> their kinds: nobody else is in it any more
var theirs := false      # the body lying here is the rival's, and none of the room's own
var robbed := {}         # the rooms the rival emptied (night_race.gd fills it; not written down here)

## What of a night is written down (keep, take_up). The pack last: reading the others must not set it off.
const KEPT := ["at", "from", "light", "loot", "dead", "roll", "taken", "signs", "done", "seen", "left", "bodies", "w", "near", "caught", "gone", "over", "fight", "what",
	"fallen", "to", "steps", "burnt", "_uid", "most", "holding", "hold", "guest", "found", "grand", "vow", "used", "god", "prayed", "asked", "fell", "risen", "theirs", "pack"]


## The night as text, and back again: where you stood, who was with you, what you had learned.
func keep() -> String:
	var o := {"rng": rng.state}
	for k in KEPT + _kept():
		o[k] = get(k)
	o["near"] = snappedf(near, 0.001)   # the same text again after a load
	return var_to_str(o)


func take_up(s: String) -> void:
	var o: Dictionary = str_to_var(s)
	for k in KEPT + _kept():
		if o.has(k):
			set(k, o[k])
	if not o.has("fell"):   # begun before this was written down: every finished room counts as fought out
		for i in done:
			if not left.has(i):
				fell[i] = []
	rng.state = o.rng
	var all := {}   # one of yours is one thing again, in whichever list
	for m in dead + taken + hold.values():
		all[m.id] = m
	roll = roll.map(func(m): return all.get(m.id, m))
	Sides.know(self)


## Side rooms for tonight, once the night has begun and the pack is on your back.
func branch(seed_: int) -> void:
	Sides.deal(self, seed_)


# ------------------------------------------------------------------ what you carry down
## These go down with you. In your own game only, and only when the night begins.
func carry(keys: Array) -> void:
	for k in keys:
		pack[k] = 1
	_read_page()


## A Trial page tells you one thing, as soon as there is one you do not know.
func _read_page() -> Array:
	var new := sign_words.keys().filter(func(k): return not signs.has(k))
	return _sign(new[rng.randi() % new.size()]) if not new.is_empty() and _use("page") else []


## You come by one of those things down here: it serves tonight, and goes home with you if it did not.
func give(k: String) -> Array:
	pack[k] = int(pack.get(k, 0)) + 1
	found.append(k)
	return ["Yours now: {what}.", {"what": Sides.THINGS[k]}, "good"]


## What you came by and still have.
func spoils() -> Array:
	var out := []
	for k in Sides.THINGS:
		for n in mini(int(pack.get(k, 0)), found.count(k)):
			out.append(k)
	return out


## Uses one up, if you have it: then says so.
func _use(k: String, line: Array = []) -> bool:
	if not pack.has(k):
		return false
	pack[k] = int(pack[k]) - 1
	if pack[k] <= 0:
		pack.erase(k)
	if not line.is_empty():
		used.append(line)
	return true


## What there is to say of them since the last time.
func unpacked() -> Array:
	var out := used
	used = []
	return out


func _set_light(n: int) -> void:
	light = n
	if n <= 0 and _use("coal", ["The lantern goes out. Then the Tower coal catches.", {}, "good"]):
		light = 60


func _set_loot(n: int) -> void:
	loot = loot + ceili((n - loot) * 1.5) if n > loot and pack.has("list") else n


func _set_caught(on: bool) -> void:
	caught = on
	if on and _use("robe", ["He looks at the robe, and takes you for somebody else. He goes on.", {}, "good"]):
		caught = false
		_passed()


## He went past you: away, towards his own door.
func _passed() -> void:
	w = _homeward()
	near = _eased(-2.0)


## Back at his own door, and with no idea where you are.
func _forget() -> void:
	w = DOOR


## Something sets him back to n. Where Vesh still holds him longer than that, she goes on holding him.
func _eased(n: float) -> float:
	return minf(n, near) if prayed else n


# ------------------------------------------------------------------ what you use when you choose
## k: "rats", "bolt", "ink", or "vesh" for the god's own. With nothing and nobody before you, and not at either door.
func can_use(k: String) -> bool:
	if not can_walk() or at == STAIR or at == DOOR or (not pack.has(k) if k != "vesh" else god != "vesh" or prayed):
		return false
	match k:
		"rats": return not gone and _afoot()
		"vesh": return not gone
		"bolt": return not gone and light >= BOLT
		"ink": return at < Sides.FIRST and done.has(at) and not (hold.has(at) or left.has(at) or fell.has(at) or robbed.has(at) or what[at] in SET) and depth(at) < 2
	return false


## Is there anything to send home? He is away from his door, or on his way to where he last knew of you.
func _afoot() -> bool:
	return w != DOOR


func use_now(k: String) -> Array:
	if not can_use(k):
		return []
	if k != "vesh":
		_use(k)
	match k:
		"vesh":
			prayed = true
			near -= VESH
			return [["You say her name, and your breath turns white. Somewhere in the dark the steps stop, in the middle of one.", {}, "good"]]
		"rats":
			_forget()
			return [["You untie the bag. They run all ways at once, and he goes after them, back to his own door.", {}, "good"]]
		"bolt":
			_forget()
			near = _eased(-2.0)   # and he waits there a while; after the rats he sets out again at once
			fixes.append(["rest"])
			_add(-BOLT)
			return [["The bolt goes home. You sit down, all of you, and nobody finds the room.", {}, "good"]]
	done.erase(at)
	return [["The ink runs, and the room is as it was before you came in.", {}, "good"]]


## Whoever has held this room since before tonight kept something for you: one of them, once a night.
func can_ask() -> bool:
	return not asked and can_walk() and hold.get(at, {}).get("since", false)


func ask() -> Array:
	if not can_ask():
		return []
	asked = true
	return [[_gift(), {"n": hold[at].n}, "good"]]


## A gate's own: what it is and does. Returns what is said, {n}: who kept it.
func _gift() -> String:
	return ""


## Is this room on your map?
func shows(i: int) -> bool:
	return seen.has(i) or pack.has("map")


func _kept() -> Array:   # a gate's own
	return []


## nights: how many were played here before; who: those who go down with you.
func start(nights := 0, seed_ := -1, who: Array = first) -> void:
	if seed_ >= 0:
		rng.seed = seed_
	else:
		rng.randomize()
	voices = Voices.new(nights)
	dead = who.map(func(m): return m.duplicate())
	roll = dead.duplicate()
	var mid := middle.duplicate()
	if nights > 0:   # the first night is the plain one; after it the place is never the same twice
		for i in range(4, 0, -1):
			var j := rng.randi() % (i + 1)
			var t: String = mid[i]
			mid[i] = mid[j]
			mid[j] = t
		fallen = falls.keys()[rng.randi() % falls.size()]
	what = [ends[0], ends[1]] + mid + [ends[2], ends[3]]
	for i in 9:
		to[i] = []
	for l in links:
		if fallen != "" and falls[fallen].has(l):
			continue
		to[l[0]].append(l[1])
		to[l[1]].append(l[0])


# ------------------------------------------------------------------ what is so
func room_name(i: int) -> String:
	return names[what[i]]


func room_of(k: String) -> int:
	return what.find(k)


func find(id: String) -> Dictionary:
	for m in dead:
		if m.id == id:
			return m
	return {}


## With you and willing, and able to do this ("does") or wishing for it ("want"); {} if nobody is.
func able(k: String, v: String) -> Dictionary:
	for m in dead:
		if m.get(k, "") == v and not m.get("sulk", false):
			return m
	if k == "does" and god == "choir":   # the voice of one you lost tonight
		for m in roll:
			if m.get(k, "") == v and not m.get("sulk", false) and _lost(m):
				return m
	return {}


## Was with you tonight, and is not any more. Those the cells held since before tonight do not count.
func _lost(m: Dictionary) -> bool:
	var same := func(x): return x.id == m.id
	return not dead.any(same) and not hold.values().any(same) and (m.get("led", false) or not taken.any(same))


func band() -> int:   # 0 bright, 1 dim, 2 dark
	return 0 if light > 60 else (1 if light > 25 else 2)


func step_cost(i: int) -> int:
	var n := 5.0
	for m in dead:   # one who has been through enough of this carries half their own light
		n += 1.1 if m.get("epi", "") != "" else 2.2
	return ceili(n * (0.67 if pack.has("tallow") else 1.0) / (2.0 if seen.has(i) else 1.0))


func dist(a: int, b: int) -> int:   # the hunter never climbs the stair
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


func hunter_dist() -> int:
	return 9 if gone or at == STAIR else dist(w, at)


func sees_hunter() -> bool:
	return not gone and over == "" and (not able("does", "hear").is_empty() or (at != STAIR and hunter_dist() < 2))


## Hiding: the button under the lantern. Each gate has its own way.
func can_cover() -> bool:
	return over == "" and not caught and at != STAIR and at != DOOR and not gone and bodies.is_empty() and fight.is_empty()


## Is it worth showing now?
func should_cover() -> bool:
	return can_cover() and scene() == "" and hunter_dist() <= 3


func can_walk(i := -1) -> bool:
	return over == "" and bodies.is_empty() and fight.is_empty() and scene().is_empty() and (i < 0 or to[at].has(i))


func can_leave() -> bool:
	return over == "" and bodies.is_empty() and fight.is_empty() and steps > 0 and (pack.has("thread") or not caught and (at == STAIR or hold.has(at)))


# ------------------------------------------------------------------ what happens
func _add(n: int) -> void:
	light = clampi(light + n, 0, 100)


func _toward(target: int) -> int:
	var best := w
	for x in to[w]:
		if x != STAIR and not hold.has(x) and dist(x, target) < dist(best, target):   # not past one of yours
			best = x
	return best


## The room next to yours that lies on his way back to the last door; he goes round those you hold.
func _homeward() -> int:
	for x in to[at]:
		if x != STAIR and not hold.has(x) and dist(x, DOOR) < dist(at, DOOR):
			return x
	return DOOR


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


## Rooms held from the nights before: what stands in the room -> who holds it. key: where you begin ("" the stair).
func set_holds(h: Dictionary, key := "") -> void:
	holding = true
	for k in h:
		var i := room_of(k)
		hold[i] = h[k]
		h[k]["since"] = true   # has held it since before tonight
		fell[i] = []
		roll.append(h[k])
		seen[i] = true
		done[i] = true
	if h.has(key):
		at = room_of(key)
		from = at


## Whom you lost before tonight, as your Memorial has them: [{n, k}], the newest first. Only one gate reads it.
func book(_lost: Array) -> void:
	pass


## A quiet room can be held by one of yours: no hunter comes in, you can climb out of it with your loot, and another
## night can begin there.
func can_hold() -> bool:
	return holding and over == "" and at != STAIR and at < CELLS and done.has(at) and not left.has(at) and bodies.is_empty() and fight.is_empty() \
		and not caught and (gone or w != at) and not hold.has(at) and hold.size() < HOLDS


func post(id: String) -> Array:
	var m := find(id)
	if m.is_empty() or not can_hold() or m.get("sulk", false):
		return []
	dead.erase(m)
	hold[at] = m
	return [["{n} bars the door behind you. This room is yours.", {"n": m.n}, "good"]]


## The one who holds this room comes along again.
func relieve() -> Array:
	if not hold.has(at) or not bodies.is_empty() or not fight.is_empty() or over != "" or dead.size() >= most:
		return []
	var m: Dictionary = hold[at]
	hold.erase(at)
	m.erase("since")
	dead.append(m)
	return [["{n} takes a place in the line.", {"n": m.n}]]


func _sulk(m: Dictionary) -> bool:   # the friend of the one you gave up
	var p := find(str(m.get("pal", "")))
	if p.is_empty():
		return false
	if not p.get("sulk", false) and _use("shrive", ["{n} saw it. You light the Shriving candle, and {n} stays with you.", {"n": p.n}, "good"]):
		return false
	p["sulk"] = true
	p["wish"] = "Do not speak to me."
	return true


## The hunter leads someone off to the cells. With nobody left, he leads you.
func _drag(m: Dictionary) -> Array:
	w = DOOR
	near = _eased(-1.0)
	caught = false
	if m.is_empty():
		over = "locked"
		return [say_.locked]
	_lead_off(m)
	return [say_.drag, {"n": m.n}]


func _lead_off(m: Dictionary) -> void:
	dead.erase(m)
	taken.append(m)
	m["led"] = true   # tonight
	_slip(m)


## The first one led off comes back by themselves.
func _slip(m: Dictionary) -> void:
	if _use("picks", ["A lock clicks. {n} is behind you again.", {"n": m.n}, "good"]):
		taken.erase(m)
		dead.append(m)


func _sign(k: String) -> Array:
	signs[k] = true
	return ["You learned {what}.", {"what": sign_words[k][1]}, "good"]


func _fight(foes: Array, why: String, boss = null, grab := 0) -> void:
	var list := foes.map(func(f): return f.duplicate())
	if band() == 2 and boss == null:   # something else comes to a dying light
		list.append(stranger.duplicate())
	if boss == null and pack.has("list"):   # others want it too; not two of the kind that goes for you first
		var plain := foes.filter(func(f): return f.k != stranger.k)
		list.append(foe_of((plain if not plain.is_empty() else foes)[0].k).duplicate())
	if boss == null and _use("powder", ["You roll the powder in first. They are still burning when you follow.", {}, "good"]):
		for f in list:
			f["hp"] = float(f.get("hp", 1.0)) * 0.5
	fight = {"foes": list, "boss": boss, "what": why, "at": at, "grab": grab}   # grab: loot already in your bag that you drop if you run


## What stands before you: "" for nothing, or the key into text and choices.
func scene() -> String:
	if over != "" or not bodies.is_empty() or not fight.is_empty():
		return ""
	if caught:
		return "caught"
	if at == DOOR:
		return "door"
	if guest != "":
		return guest
	return "" if at == STAIR or done.has(at) else what[at]


## May this choice be taken? [] if so, or why not: [text, {name: value}].
func bars(o: Dictionary) -> Array:
	for k in ["does", "want"]:
		if o.has(k) and able(k, o[k]).is_empty():
			var m := _whose(k, o[k])
			if m.is_empty():
				return ["Nobody here can"]
			return ["{n} will not help" if not find(m.id).is_empty() else "{n} is not here", {"n": m.n}]
	if o.has("need") and signs.size() < int(o.need):
		return ["You know too little to say that"]
	if o.get("some", false) and dead.is_empty():
		return ["Nobody walks with you"]
	if loot < int(o.get("stake", 0)):
		return ["You have too little to bet"]
	if o.get("wet", false) and not wet(at):
		return ["There is no water here"]
	return []


## The one a choice speaks of, with you or not.
func _whose(k: String, v: String) -> Dictionary:
	var m := able(k, v)
	if m.is_empty():
		for x in roll:
			if x.get(k, "") == v:
				return x
	return m


## A choice's words, with the name of the one it speaks of.
func label(o: Dictionary) -> Array:
	for k in ["does", "want"]:
		if o.has(k):
			var m := _whose(k, o[k])
			return [o.l, {"n": m.n if not m.is_empty() else "someone"}]
	return [o.l]


## Water and rats: only some gates have them.
func depth(_i: int) -> int:
	return 0


func wet(i: int) -> bool:
	return depth(i) > 0


## The ways that are closed now: [room, room].
func closed() -> Array:
	return []


func sees_rats(_i: int) -> bool:
	return false


func choose(i: int) -> Array:
	var k := scene()
	if k == "" or i < 0 or i >= choices[k].size() or not bars(choices[k][i]).is_empty():
		return []
	if k != "caught" and k != "door":
		done[at] = true
	if k == "door" and i == 0:
		if signs.size() >= 3:
			return _free()
		_fight([], "shaken", hunter.weak)
		return [say_.almost]
	if k == "door" and i == 1:
		_fight([], "hunter", hunter.strong)
		return []
	if k == "door":
		_step_back()
		return [say_.back]
	var o: Dictionary = choices[k][i]
	var who := able("does", o.does) if o.has("does") else (able("want", o.want) if o.has("want") else {})
	return Sides.act(self, "%s%d" % [k.trim_prefix(Sides.KEY), i], who) if Sides.is_side(k) else _do("%s%d" % [k, i], who)


## A gate's own: what comes of a choice. m: the one it was asked of.
func _do(_k: String, _m: Dictionary) -> Array:
	return []


## The hunter lays it down: you know who he was.
func _free() -> Array:
	gone = true
	loot += 40
	over = "won"
	return say_.free.duplicate()


func _step_back() -> void:
	at = from
	w = DOOR
	near = _eased(0.0)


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
	near = _eased(0.0)
	var out := []
	if (rng.randf() < 0.4 or light == 0) and not dead.is_empty():
		out = [["You run."], _drag(dead.back())]
	else:
		out = [["You run. Everyone keeps up." if not dead.is_empty() else "You run."]]
		w = here
	if at == STAIR:
		out.append(["The stair, at last."])
	return out


## The nearest of yours, pushed into his arms.
func _push() -> Array:
	var m: Dictionary = dead[0] if not dead.is_empty() else {}
	var out := [_drag(m)]
	if not m.is_empty() and _sulk(m):
		out.append(["{n} saw you do it.", {"n": find(m.pal).n}, "bad"])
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
		near = _eased(0.0)
		return [["The stair. Above you is the way out."]]
	if i == DOOR:
		w = DOOR
		near = _eased(0.0)
		return []
	if left.has(i):
		var ks: Array = left[i]
		left.erase(i)
		_fight(ks.map(func(k): return foe_of(k)), "left")
		fell.erase(i)
		risen[i] = fight.foes.map(func(f): return f.k)
		return [["What you left here is standing."]]
	return _arrive(known)


## A foe of this gate by its kind, for bodies that stand again.
func foe_of(k: String) -> Dictionary:
	return {"k": k, "hp": 0.65, "atk": 1.4}


func _arrive(known: bool) -> Array:
	var out := []
	if at == CELLS and not taken.is_empty():
		out.append([say_.found, {"list": taken.map(func(m): return m.n)}])
		for m in taken:
			m["sulk"] = false
			dead.append(m)
		taken = []
	if w == at and not gone:
		caught = true
	else:
		tick()
	if not caught and light == 0:
		out.append([say_.out[0], {}, "bad"])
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
		return [say_.fell if f.what == "hunter" else ["The light goes out of your hand."]]
	var cracked := []
	var broken := []
	for m in dead.duplicate():
		if float(res.hp.get(m.id, 1.0)) > 0.0:
			continue
		if _use("chain", ["The Pit chain takes the blow. {n} gets up unhurt.", {"n": m.n}, "good"]):
			fixes.append(["mend", m.id, 1.0])
		elif m.get("crack", false):
			broken.append(m.n)
			_lose(m)
			_sulk(m)
		else:
			m["crack"] = true
			cracked.append(m.n)
			fixes.append(["mend", m.id])
	if not broken.is_empty():
		out.append(["{list}: broken in the fight, and will not stand again.", {"list": broken}, "bad"])
	if not cracked.is_empty():
		out.append(["{list}: fell, and got up cracked. Next time they stay down.", {"list": cracked}, "bad"])
	var his: bool = f.what in ["hunter", "shaken"]
	if vow and not his:
		vow = false
		if res.how == "won" and cracked.is_empty() and broken.is_empty():
			var it := give("page")
			var told := _read_page()
			out.append(["You kept your word, and the stone keeps its own."])
			out.append(it if told.is_empty() else told)
		else:
			out.append(["You swore that nobody would go down. The stone has nothing to say to you.", {}, "bad"])
	if res.how == "won" and f.what == "race":
		theirs = true
	elif res.how == "won" and not his:
		fell.get_or_add(at, [])
	if res.how == "fled" and dead.is_empty() and his:
		return out + [_drag({})]
	if res.how == "fled":
		done.erase(at)
		if f.what == "left":
			left[at] = f.foes.map(func(x): return x.k)
			done[at] = true
		if his:
			_step_back()
			out.push_front(["You break away while you still can."])
		else:
			at = from
			out.push_front(["You run back the way you came."])
			if f.get("grab", 0) > 0:
				loot = maxi(0, loot - int(f.grab))
				out.append(["What you had taken stays behind."])
		if not dead.is_empty() and (his or not _use("writ", ["You hold up the Pale writ as you run. They read it twice, and take nobody.", {}, "good"])):   # the last in line pays for it
			var m: Dictionary = dead.back()
			out.append(["{n} was the last in line, and is not behind you any more.", {"n": m.n}, "bad"])
			_lead_off(m)
		return out
	match f.what:
		"left": return out + _arrive(true)
		"shaken": return out + _free()
		"hunter":
			over = "broke"
			gone = true
			loot += 40
			return [say_.broke] + out
	var ks: Array = f.foes.map(func(x): return x.k)
	return (Sides.won(self, f.what, ks) if Sides.is_side(f.what) else _won(f.what, ks)) + out


## A gate's own: what a won fight leaves. ks: the kinds of those who fell.
func _won(_what: String, _ks: Array) -> Array:
	return []


func body(how: String) -> Array:
	if bodies.is_empty():
		return []
	var k: String = bodies.pop_front()
	var great := grand and how == "raise"
	grand = false
	if not theirs and (how != "leave" or god == "ulm"):
		fell.get_or_add(at, []).append(k)
	theirs = theirs and not bodies.is_empty()
	match how:
		"raise":
			_join(k, great)
			_add(-5)
			return [["It stands up and waits for an order. Your lantern dips."]]
		"burn":
			_add(PITCH if _use("pitch", ["The Barrow pitch takes, and the whole room is bright.", {}, "good"]) else BURN_BODY)
			return [["It burns green, and you do not ask who it was."]] + _mended()
	if god == "ulm":
		fixes.append(["rest", 0.1])
		return [["You leave it to Ulm. It sinks a little, as into a field, and everyone breathes easier.", {}, "good"]]
	left[at] = left.get(at, []) + [k]
	return [["You step over it. It will not lie there for long."]]


## Morrow: the first cracked one in line is whole again.
func _mended() -> Array:
	for m in dead:
		if god == "hon" and m.get("crack", false):
			m.erase("crack")
			fixes.append(["mend", m.id, 1.0])
			return [["Morrow sees it. The crack in {n} closes.", {"n": m.n}, "good"]]
	return []


func _join(k: String, great := false) -> void:
	var m := {"id": "x%d" % _uid, "n": NAMELESS[_uid % NAMELESS.size()], "k": k, "pal": "", "can": "Fights for you", "wish": ""}
	_uid += 1
	var miss := GIFTS.filter(func(v): return able("does", v).is_empty())
	if not miss.is_empty() and _use("graft", ["The Iron graft takes root in {n}. It can do what nobody here could.", {"n": m.n}, "good"]):
		m["does"] = miss[0]
		for x in first:
			if x.does == miss[0]:
				m["can"] = x.can
	dead.append(m)
	roll.append(m)
	if great or _use("salt", ["The black salt burns white. It is bigger than it was.", {}, "good"]):
		m["elite"] = true
	fixes.append(["join", m])


func can_raise() -> bool:
	return dead.size() < most


func burn_light(m: Dictionary) -> int:
	if god == "dis" and not str(m.id).begins_with("x") and named().is_empty():   # the Profane: the first of your own fills it, never one raised tonight
		return 100 - light
	return BURN + (12 if m.get("epi", "") != "" else 0)


func burn(id: String) -> Array:
	var m := find(id)
	if m.is_empty() or over != "" or not fight.is_empty():
		return []
	var n := burn_light(m)   # before it counts as burnt
	_lose(m)
	burnt.append(m.n)
	_add(n)
	var out := [["{n} looks at you the whole time. The lantern roars.", {"n": m.n}]]
	if _sulk(m):
		out.append(["{n} will not help you any more.", {"n": find(m.pal).n}, "bad"])
	return out


## Everyone the lantern had tonight: [{n, k}].
func given() -> Array:
	return _given(func(_m): return true)


## And whom of them the book counts: who was raised down here had no name yet.
func named() -> Array:
	return _given(func(m): return not str(m.id).begins_with("x"))


func _given(who: Callable) -> Array:
	var still: Array = dead + taken + hold.values()
	return roll.filter(func(m): return burnt.has(m.n) and who.call(m) and not still.any(func(x): return x.id == m.id)).map(func(m): return {"n": m.n, "k": m.k})


func cover() -> Array:
	return []


func leave() -> Array:
	if can_leave():
		over = "home"
	return []
