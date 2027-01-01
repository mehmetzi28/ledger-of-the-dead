extends "res://scripts/night_rules.gd"
## The Rat Warren by night (docs/design/systems/18-one-night.md). The water rises: low rooms fill first, then the rest.
## The Rat King does not see your light. His rats tell him where you are: a dry room with rats in it hears you, and
## water hides you. The secret is that he never wanted any of it, and waits for somebody to say that he can stop.

const RAT := {"k": "Tunnel Rat", "hp": 1.7, "atk": 2.2}
const BANDIT := {"k": "Warren Bandit", "hp": 1.9, "atk": 2.3}
const BRUTE := {"k": "Tannery Brute", "hp": 2.0, "atk": 2.4}
const HIGH := [4, 2, 1, 1, 2, 0, 0, 2, 3]   # how high each room of the plan lies: it is wet once the water is higher
const WATER_MAX := 3
const RISE := 6.0        # how much time and noise brings the water one step up
const WADE := [0, 3, 9, 14]   # what a step into water costs on top, by how deep it is

var water := 0
var rise := 0.0
var rats := {}           # the rooms with rats in them
var hush := 0.0          # how long they will say nothing
var known := DOOR        # the last place he heard of you


func _init() -> void:
	gate = 0
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "can": "Knows how to talk to a watchman", "wish": "I was never afraid of anything but rats. Do not tell Oda."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "want": "vats", "can": "Digs without tools", "wish": "I know that smell. I worked the vats once. Take me there."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "can": "Water cannot take him, and he reads the old hand", "wish": "Send me through the water first. Not the others."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "want": "nest", "can": "Shows where the rats are, and their King", "wish": "I was born in the nest. Please do not burn it."}]
	names = {"mouth": "The drain mouth", "gutter": "The gutter", "vats": "The vats", "sluice": "The sluice", "nest": "The nest", "hoard": "The hoard",
		"page": "The nailed page", "pantry": "The pantry", "court": "The court"}
	sign_words = {"trade": ["His trade", "his trade, from an apron on a nail"], "line": ["His line", "the line he read aloud"], "plea": ["His wish", "what he mutters in his sleep"]}
	ends = ["mouth", "gutter", "pantry", "court"]
	middle = ["vats", "sluice", "page", "hoard", "nest"]
	nooks = [1, 3, 4, 6]
	links = [[0, 1], [1, 2], [1, 3], [2, 4], [2, 5], [3, 5], [4, 5], [3, 6], [5, 6], [5, 7], [6, 7], [4, 7], [6, 8], [7, 8]]
	falls = {"j": [[5, 6], [5, 7], [6, 7]], "c24": [[2, 4]], "e68": [[6, 8]], "e78": [[7, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 15.0, "hp": 2.8, "atk": 2.2}, "weak": {"id": "weak", "lvl": 8.0, "hp": 2.0, "atk": 1.9}}
	stranger = RAT
	say_ = {
		"start": [["You climb in where the city's water climbs out. Somewhere below, a great many small feet stop to listen."], ["The water is rising. Learn who he is before it takes the rooms."]],
		"drag": "Forty small hands take hold of {n}. The Rat King looks sorry, and has them put away in the pantry.",
		"locked": "There is nobody left to put away but you. “It is only for the winter,” he says. The nails go in.",
		"found": "You pry a cupboard open. {list}, waiting.",
		"out": ["Your lantern is out. The floor begins to move."],
		"almost": ["He wants to believe it. The rats do not let him."],
		"back": ["You back away. “Later, then,” he says, and the rats say it with him. Then they come down off the walls."],
		"free": [["“You can stop now.” He asks you to say it once more."],
			["All over the Warren the rats go quiet, room by room, like candles. He takes off the crown, looks at his hands, and asks if the vats are still warm. Then he shows you a dry way up."]],
		"fell": ["He is out of breath. He has been out of breath for forty years."],
		"broke": ["He goes down, and for a moment the rats hold court without him. Then they look at you, all of them, and wait to be told what to do."],
		"know": "What you know about the Rat King. Know all three, and you can tell him what he waits to hear.",
		"kept": "The water falls one step",
		"cover": ["Smoke out the rats", "Costs 8 light. They run to the next dry room, and he stops hearing you."],
		"ends": {
			"won": ["He can stop", "Nobody holds court under the city any more. The crown is in your bag. It is made of forks."],
			"broke": ["The Rat King is dead", "The rats followed you as far as the stair. They are waiting for an order."],
			"home": ["Back in the street", "You came home wet. Below, the court is still sitting."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["Put away", "It is dark in the cupboard, and dry. Someone may come."]}}
	text = {
		"gutter": "Two squatters sit around a stolen lamp. They think you have come for the rent.",
		"vats": "Six vats, and hides hung up like washing. One apron is still on its nail. Something heavy sleeps in the last vat.",
		"sluice": "A wheel as tall as you, red with rust. Behind the door it turns, the whole river is leaning.",
		"nest": "The wall is alive. A thousand small eyes turn to your light, all at once.",
		"hoard": "Everything the city ever lost, sorted by size. Three of his court are counting it again.",
		"page": "One page, nailed to the wall higher than a man can reach. The stone below it is worn hollow by knees.",
		"pantry": "Cupboards, nailed shut from outside. On the last door someone has scratched the days. Forty years of them.",
		"court": "The Rat King sits on other people's chairs, in a crown of forks. “I am busy,” he says, and every rat says it with him.",
		"caught": "The floor moves. It is all backs and tails, and in the middle of it stands the Rat King, out of breath."}
	choices = {
		"gutter": [{"l": "Fight them", "s": "Two foes. You keep the lamp: +15 light."}, {"l": "Let {n} speak", "does": "speak", "s": "They were watchmen once"}, {"l": "Slip past", "s": "They will be here on your way back"}],
		"vats": [{"l": "Search the shelves", "s": "Takes time. Costs 12 light."}, {"l": "Bring {n} to the apron", "want": "vats", "s": "The wish you were told about"}, {"l": "Take the good leather", "s": "Loot. The sleeper will not like it."}],
		"sluice": [{"l": "Turn it shut", "s": "The water falls. Loud. Costs 6 light."}, {"l": "Open it wide", "s": "The water rises, and drowns every rat below it"}, {"l": "Leave it", "s": "Let the river lean"}],
		"nest": [{"l": "Burn it out", "s": "Costs 10 light. No more rats tonight. Very loud."}, {"l": "Let {n} talk to them", "want": "nest", "s": "They know what he says in his sleep"}, {"l": "Back out slowly", "s": "They will tell him"}],
		"hoard": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Fill one hand", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Do not touch the forks"}],
		"page": [{"l": "Learn it on your knees", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} read it", "does": "bless", "s": "Someone who knows the old hand"}, {"l": "Read it aloud", "s": "It is what he did. He will come."}],
		"pantry": [{"l": "Read the scratches", "s": "It takes a while. He is close."}, {"l": "Take the tallow", "s": "+15 light"}, {"l": "Touch nothing", "s": "Walk on"}],
		"door": [{"l": "“You can stop now.”", "need": 2, "s": "He will listen, if you know who he is"}, {"l": "Fight him", "s": "Him, and everyone he calls"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Go under. Hold your breath.", "wet": true, "s": "Rats cannot hear you there. Costs 8 light."}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Throw him what you carry", "loot": 10, "s": "Half your loot. He has to count it."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}
	text["door"] = text.court


func start(nights := 0, seed_ := -1, who: Array = first) -> void:
	super.start(nights, seed_, who)
	for i in [room_of("nest"), room_of("hoard"), CELLS, DOOR]:
		rats[i] = true


func _kept() -> Array:
	return ["water", "rise", "rats", "hush", "known"]


func foe_of(k: String) -> Dictionary:
	return {"Tunnel Rat": RAT, "Warren Bandit": BANDIT, "Tannery Brute": BRUTE}[k]


# ------------------------------------------------------------------ the water
func depth(i: int) -> int:
	return maxi(0, water - HIGH[i]) if i < HIGH.size() else 0   # what branches off lies high and dry


func step_cost(i: int) -> int:
	return super.step_cost(i) + WADE[depth(i)]


## Too deep to do anything there but cross.
func scene() -> String:
	var k := super.scene()
	return "" if k == what[at] and depth(at) >= 2 and at != DOOR and at != STAIR else k


## The water has a new height: rats leave what is wet for the nearest dry room.
func _level(n: int) -> void:
	water = clampi(n, 0, WATER_MAX)
	for i in rats.keys():
		if wet(i):
			rats.erase(i)
			for x in to[i]:
				if x != STAIR and not wet(x):
					rats[x] = true
					break


func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	rise += noise
	if rise >= RISE and water < WATER_MAX:
		rise -= RISE
		_level(water + 1)
		_rose = true
	if band() == 2 and not wet(at):   # they are not afraid of a dying light
		rats[at] = true
	if hears(at):
		known = at
		near += noise * [1.2, 1.6, 2.4][band()]
	else:
		near += noise * 0.8
	hush = maxf(0.0, hush - noise)
	while near >= HUNT and not caught:
		near -= HUNT
		if w == known:   # nobody here: he goes back to his chair
			known = DOOR
		w = _toward(known)
		if w == at:
			caught = true

var _rose := false


## Does he know, when you stand in this room?
func hears(i: int) -> bool:
	return rats.has(i) and not wet(i) and hush <= 0.0


## May you see the rats of this room on the map?
func sees_rats(i: int) -> bool:
	return rats.has(i) and (seen.has(i) or to[at].has(i) or not able("does", "hear").is_empty())


func can_cover() -> bool:
	return super.can_cover() and hears(at)


func should_cover() -> bool:
	return can_cover() and scene() == ""


func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	rats.erase(at)
	var dry: Array = to[at].filter(func(x): return x != STAIR and not wet(x))
	if not dry.is_empty():
		rats[dry[rng.randi() % dry.size()]] = true
	known = DOOR
	near = _eased(-1.0)
	return [["Smoke rolls along the floor. The small feet go away through the walls."]]


func walk(i: int) -> Array:
	var went := can_walk(i)
	var out := super.walk(i)
	if not went or over != "":
		return out
	if depth(i) >= 2 and rng.randf() < 0.35:   # the current takes the last one it can
		for k in range(dead.size() - 1, -1, -1):
			var m: Dictionary = dead[k]
			if not m.get("does", "") in ["bless", "hear"]:   # the drowned and the small
				_lead_off(m)
				out.append(["The current takes {n} by the legs. You hold out the lantern, and there is only water.", {"n": m.n}, "bad"])
				break
	return out


func _arrive(known_: bool) -> Array:
	var out := super._arrive(known_)
	if caught:
		return out
	if depth(at) >= 2 and not done.has(at):
		out.append(["Only the top of the room is left. Whatever was here is under water."])
	elif hears(at) and scene() != "nest":
		out.append(["Small feet in the walls. He knows where you are.", {}, "bad"])
	return out + _tide()


func _tide() -> Array:
	if not _rose:
		return []
	_rose = false
	return [["The water is higher."]]


func choose(i: int) -> Array:
	var out := super.choose(i)
	return out + _tide() if not out.is_empty() else out


func bars(o: Dictionary) -> Array:
	if o.has("loot") and loot < int(o.loot):
		return ["You carry too little"]
	return super.bars(o)


# ------------------------------------------------------------------ the rooms
func _do(k: String, m: Dictionary) -> Array:
	match k:
		"gutter0": _fight([BANDIT, RAT], "gutter")
		"gutter1":
			_add(10)
			return [["{n} tells them the watch has changed. They stand up straight, both of them, and hand over the lamp oil.", {"n": m.n}]]
		"gutter2":
			left[at] = ["Warren Bandit", "Tunnel Rat"]
			return [["You go by on the far side of the water. They count you, and then they count you again."]]
		"vats0":
			_add(-12)
			tick(2)
			return [["Knives, salt, a book of wages paid to the day. The name on the apron and the name on the crown are the same."], _sign("trade")]
		"vats1":
			m["wish"] = "He was good to us. Do not hurt him."
			return [["{n} lifts the apron down and folds it. “He paid us every week. Then one evening he found a page in the river, and read it to us.”", {"n": m.n}], _sign("trade")]
		"vats2":
			loot += 10
			_fight([BRUTE], "vats", null, 10)
			return [["The last vat stands up."]]
		"sluice0":
			_add(-6)
			_level(water - 2)
			rise = 0.0
			tick(2)
			return [["It screams the whole way round. Somewhere below, rooms begin to breathe again."]]
		"sluice1":
			for i in rats.keys():
				if i < HIGH.size() and HIGH[i] < water + 2:
					rats.erase(i)
			_level(water + 2)
			rise = 0.0
			near = _eased(0.0)
			known = DOOR
			return [["The river comes in like cattle. For a moment you hear them, all of them. Then only water."]]
		"sluice2": return [["You leave the wheel alone. It ticks, very slowly, by itself."]]
		"nest0":
			_add(-10)
			rats = {DOOR: true}
			known = at
			near += 2.0
			var out := [["It goes up all at once. The sound is very high, and it stops."]]
			var x := able("want", "nest")
			if not x.is_empty():
				x["sulk"] = true
				x["wish"] = "Those were my brothers."
				out.append(["{n} will not look at you.", {"n": x.n}, "bad"])
			return out
		"nest1":
			hush = 8.0
			m["wish"] = "They remembered me."
			return [["{n} says something small. A thousand voices answer in his, the way he says it asleep: “Tell me I can stop.” Then they promise to say nothing, for a while.", {"n": m.n}], _sign("plea")]
		"nest2":
			known = at
			return [["You take one step back, and another. Behind the eyes, something runs off to tell."]]
		"hoard0": _fight([BANDIT, BRUTE, RAT], "hoard")
		"hoard1":
			_add(-10)
			loot += 12
			tick()
			return [["Rings, mostly. Some of them are still on fingers."]]
		"hoard2": return [["Nine hundred and six spoons. You keep your hands to yourself."]]
		"page0":
			_add(-12)
			tick(2)
			return [["Your lips move, and you stop them. “Rise, whoever hears me, and call me king.” It is a page of your own book."], _sign("line")]
		"page1":
			return [["{n} reads without a sound, and closes the eyes of the last letter with a thumb. “Rise, whoever hears me, and call me king.” It is a page of your own book.", {"n": m.n}], _sign("line")]
		"page2":
			known = at
			near += 2.6
			var got := _sign("line")
			if can_raise():
				_join("Tannery Brute")
				return [["“Rise, whoever hears me, and call me king.” Something under the floor does, and stands beside you. All the feet in the Warren turn your way."], got]
			return [["“Rise, whoever hears me, and call me king.” All the feet in the Warren turn your way."], got]
		"pantry0":
			known = at
			tick(2)
			return [["Under the days, over and over, in the same hand as the wages: “Tell me I can stop.”"], _sign("plea")]
		"pantry1":
			_add(15)
			return [["Yellow, and it smells of the vats. It burns well."]]
		"pantry2": return [["One of the cupboards knocks back. You walk a little faster."]]
		"caught0":
			_add(-8)
			_lose_him()
			return [["Black, and cold, and quiet. You count to sixty. When you come up he is asking an empty room where you went."]]
		"caught1":
			var ran := _run()
			known = DOOR
			return ran
		"caught2":
			var part := ceili(loot / 2.0)
			loot -= part
			_lose_him()
			return [["It rings on the floor. He is on his knees before it stops rolling, counting, and the rats count with him."]]
		"caught3":
			known = DOOR
			return _push()
	return []


func _afoot() -> bool:
	return super._afoot() or known != DOOR


func _forget() -> void:
	super._forget()
	known = DOOR


func _lose_him() -> void:
	caught = false
	known = DOOR
	near = _eased(-1.5)
	w = _homeward()


func _won(why: String, ks: Array) -> Array:
	match why:
		"gutter":
			_add(15)
			bodies = ks.slice(0, 1)
			tick()
			return [["The lamp rolls, and does not go out."]]
		"vats":
			bodies = ks.slice(0, 1)
			tick()
			return [["It goes back into the vat, and the vat goes over."]]
		"hoard":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			return [["Spoons, everywhere. They must have heard it in the street."]]
	return []

func can_ask() -> bool:
	return super.can_ask() and water > 0


func _gift() -> String:
	_level(water - 1)
	rise = 0.0
	return "{n} has been at the wheel while you were away. The water is a step lower."
