extends "res://scripts/night_rules.gd"
## The Ashen Barrow by night (docs/design/systems/18-one-night.md). A bright lantern burns you and calls the Ember
## Knight; a dark one wakes what sleeps under the mound. Between the two he only walks his rounds, from fire to fire.
## The secret is that he is right: he is all that keeps it asleep, and somebody has to do it after him.

const HUSK := {"k": "Ash Husk", "hp": 0.32, "atk": 1.4}
const WIGHT := {"k": "Barrow Wight", "hp": 0.45, "atk": 0.85}
const WITCH := {"k": "Pyre Witch", "hp": 0.45, "atk": 0.8}
const FIRES := ["coals", "ring", "pile", "fire"]   # the rooms where he keeps a fire
const DRINK := 8          # what one of his fires puts into your lantern the first time you stand by it
const LOW := 55           # how far down the wick is turned
const SCORCH := 0.08      # of full health, for a walk with a bright lantern
const STIR := 3.0         # how much time in the dark brings the sleeper one step nearer to waking
const WAKES := 3          # and how many steps there are
const SPEED := [1.15, 1.0, 1.0]   # his, by your light: he comes for a bright one

var stir := 0.0
var leg := 0              # which of his fires he is walking to
var drunk := {}           # the rooms whose fire your lantern has drunk from
var cool := 0             # for how many bright walks a wet cloak still helps
var _told := 0            # how much of the sleeper's stirring you were told


func _init() -> void:
	gate = 2
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "want": "ring", "can": "Knows how knights give orders", "wish": "My brother went in here with twelve knights. His name is on a stone."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "can": "Digs without tools", "wish": "Bram talks about his brother in his sleep. Let him look."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "can": "Remembers the old oaths", "wish": "I drowned. I would like to see one good fire."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "can": "Hears what is under the floor, and where the Knight is", "wish": "It is breathing. Please do not let it go dark."}]
	names = {"mouth": "The lintel", "coals": "The raked coals", "ring": "The twelve stones", "hall": "The long table", "spring": "The cold spring",
		"mounds": "The low doors", "crack": "The split floor", "pile": "The woodpile", "fire": "The last fire"}
	sign_words = {"oath": ["His oath", "the oath he swore"], "eleven": ["The eleven", "what became of the other eleven"], "sleeper": ["What sleeps", "what sleeps under the fire"]}
	ends = ["mouth", "coals", "pile", "fire"]
	middle = ["ring", "spring", "mounds", "hall", "crack"]
	nooks = [2, 3, 4, 5, 6]
	# a ring of rooms round the last fire, which opens to the north and the south (night_barrow.gd)
	links = [[0, 1], [1, 2], [1, 3], [2, 4], [3, 5], [4, 6], [5, 6], [5, 7], [6, 7], [3, 8], [4, 8]]
	falls = {"west": [[1, 2]], "south": [[3, 8]], "north": [[4, 8]], "east": [[5, 7]]}
	hunter = {"strong": {"id": "strong", "lvl": 15.0, "hp": 2.6, "atk": 2.0}, "weak": {"id": "weak", "lvl": 7.0, "hp": 0.36, "atk": 0.68}}
	stranger = WIGHT
	say_ = {
		"start": [["Smoke has come out of this hill for three hundred years. You go in under the stone with your dead and one light."],
			["Down here a bright lantern burns you, and a dark one wakes something. Keep it between the two marks."]],
		"drag": "The Ember Knight picks {n} up in both arms, like firewood, and says thank you. Then he walks off to the woodpile.",
		"locked": "There is nobody left to take but you. He lifts you as if you weighed nothing. “Thank you,” he says. He says it to all the wood.",
		"found": "You pull {list} out of the woodpile, warm on one side.",
		"out": ["Your lantern is out. The floor is warmer than your hand."],
		"almost": ["He looks at your lantern and wants to believe you. He has believed people before."],
		"back": ["You back away. He has already turned to the fire again. Then he remembers you, and picks up his sword."],
		"free": [["“Go and rest. I will keep it burning.” He looks for the lie in it, for a long time."],
			["He opens his hands. The whole fire comes across into your lantern, and it weighs nothing. Then he goes to the long table, sits down in the twelfth place, and is ash before he can lean back."]],
		"fell": ["He is sorry about it. He goes on saying so until you cannot hear him."],
		"broke": ["He goes down on both knees and tries to cover the last of the fire with his hands. “You will hear it,” he says. “Not tonight.”"],
		"know": "What you know about the Ember Knight. Know all three, and you can take his watch from him.",
		"kept": "Wet cloaks, for five walks in bright light",
		"cover": ["Turn the lantern low", "Down to 55 light. It stops burning you, and he stops seeing it."],
		"ends": {
			"won": ["You keep the fire", "It burns in your lantern now, small and steady. You tried once to blow it out, to see. It did not go."],
			"broke": ["The fire is out", "The Barrow is dark and getting colder. Far below, something has stopped breathing evenly."],
			"home": ["Out on the grass", "You came home smelling of smoke. The hill still glows, so he is still standing there."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["On the woodpile", "He has laid you between a church door and a cart, with your hands folded. Someone may come before winter."],
			"woke": ["It woke", "In the morning there is no hill. There is a hole, and a wide burnt road leading away from it."]}}
	text = {
		"coals": "Two husks kneel and rake the coals back into the wall with their bare hands. They have not seen your light yet.",
		"ring": "Twelve standing stones, a name on each. Eleven are cold and black with soot. The last one glows.",
		"hall": "A long table, laid for twelve. Eleven helmets stand on it, polished this week. The twelfth place is empty.",
		"spring": "Water, of all things. It comes out of the rock so cold that the air smokes above it.",
		"mounds": "Three low doors, and the dead still behind them. Someone has pushed their gold up close to them, like a blanket.",
		"crack": "The floor has split from wall to wall. Warm air comes up out of it, stops, and goes back in.",
		"pile": "Church doors, carts, pews, and a row of the dead, sorted by length. He is saving them for a cold night.",
		"fire": "The Ember Knight stands in the last fire up to his knees and feeds it by hand. “Keep back,” he says. “You do not know what sleeps under it.”",
		"caught": "The wall in front of you turns orange, then white. The Ember Knight has come to see whose fire that is."}
	choices = {
		"coals": [{"l": "Fight them", "s": "Two foes. Loud."}, {"l": "Let {n} speak", "does": "speak", "s": "They still know an order"}, {"l": "Turn the wick down and pass", "s": "Costs 15 light. They only look at light."}],
		"ring": [{"l": "Rub the soot off the names", "s": "Takes time, and some skin"}, {"l": "Bring {n} to the stones", "want": "ring", "s": "The wish you were told about"}, {"l": "Take the heat from the last one", "s": "+20 light. He will feel it."}],
		"hall": [{"l": "Sit in the twelfth place", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} say the oath", "does": "bless", "s": "The helmets may remember it"}, {"l": "Take the silver cups", "s": "Loot. He counts them every night."}],
		"spring": [{"l": "Drink, all of you", "s": "Everyone heals. The steam costs 20 light."}, {"l": "Soak your cloaks", "s": "For five rooms a bright lantern cannot burn you"}, {"l": "Leave it", "s": "Let one thing here stay cold"}],
		"mounds": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Let {n} dig in from behind", "does": "dig", "s": "Loot, and nobody wakes"}, {"l": "Walk past", "s": "A bright lantern will wake them"}],
		"crack": [{"l": "Hold the lantern over it", "s": "Costs 12 light. It may notice."}, {"l": "Let {n} listen", "does": "hear", "s": "Small ears, close to the floor"}, {"l": "Step across", "s": "Between two breaths"}],
		"pile": [{"l": "Read the page on the chopping block", "s": "It takes a while. It is from your book."}, {"l": "Feed his fire", "s": "+15 light. What sleeps will sleep deeper."}, {"l": "Touch nothing", "s": "Walk on"}],
		"door": [{"l": "“Go and rest. I will keep it burning.”", "need": 2, "s": "He will listen, if you know what he is doing here"}, {"l": "Fight him", "s": "If he falls, so does the fire"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Give him your fire", "fire": true, "s": "Your lantern drops to 20. He carries the rest home."}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}
	text["door"] = text.fire


func _kept() -> Array:
	return ["stir", "leg", "drunk", "cool", "_told"]


func take_up(s: String) -> void:
	super.take_up(s)
	_ending()


func foe_of(k: String) -> Dictionary:
	return {"Ash Husk": HUSK, "Barrow Wight": WIGHT, "Pyre Witch": WITCH}[k]


# ------------------------------------------------------------------ the Knight and the sleeper
## How near it is to waking: 0 fast asleep, WAKES awake.
func stirred() -> int:
	return mini(WAKES, floori(stir / STIR))


func fire_at(i: int) -> bool:
	return what[i] in FIRES


## His own light goes ahead of him: he is seen two rooms away.
func sees_hunter() -> bool:
	return super.sees_hunter() or (not gone and over == "" and at != STAIR and hunter_dist() < 3)


func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	var b := band()
	if b == 2:
		stir += noise
		if stirred() == WAKES:
			over = "fell"
			_ending()
			return
	near += noise * SPEED[b]
	while near >= HUNT and not caught:
		near -= HUNT
		var goal := at if b == 0 else DOOR   # in the dark he goes to hold it down, and has no time for you
		if b == 1:
			var round_ := range(1, 9).filter(func(i): return fire_at(i) and not hold.has(i))
			if w == round_[leg % round_.size()]:
				leg = (leg + 1) % round_.size()
			goal = round_[leg % round_.size()]
		var was := w
		w = _toward(goal)
		if w == was:   # one of yours holds the way
			leg += 1
		if w == at:
			caught = true


## The night that ends because it woke is told differently.
func _ending() -> void:
	if stirred() == WAKES:
		say_.ends.fell = say_.ends.woke


## What you feel through the floor, once for every step it takes.
func _breath() -> Array:
	var n := stirred()
	if n <= _told:
		_told = n
		return []
	_told = n
	return [[["", "It is too dark. Something under the floor breathes in, and you wait for it to breathe out.",
		"It turns over in its sleep. Dust comes down for a long time. It must not stay this dark.", "The floor opens, slowly, like an eye."][n], {}, "bad"]]


func can_cover() -> bool:
	return super.can_cover() and band() == 0


func should_cover() -> bool:
	return can_cover() and scene() == ""


func cover() -> Array:
	if not can_cover():
		return []
	light = LOW
	near = minf(near, -0.5)
	return [["You turn the wick down until it is only a red thread. The walls stop leaning in."]]


# ------------------------------------------------------------------ the walk
func walk(i: int) -> Array:
	return super.walk(i) + _breath()


func choose(i: int) -> Array:
	return super.choose(i) + _breath()


func fought(res: Dictionary) -> Array:
	return super.fought(res) + _breath()


func _arrive(known: bool) -> Array:
	var out := super._arrive(known)
	if over != "":
		return out
	if fire_at(at) and not drunk.has(at):
		drunk[at] = true
		_add(DRINK)
		out.append(["His fire leans over and fills your lantern, whether you like it or not."])
	if band() == 0:
		if cool > 0:
			cool -= 1
			out.append(["Your cloaks steam, and hold."])
		else:
			fixes.append(["scorch", SCORCH])
			out.append(["Your lantern is too bright. The heat in the walls answers it, and it burns you all.", {}, "bad"])
	return out


func bars(o: Dictionary) -> Array:
	if o.get("fire", false) and band() == 2:
		return ["You have no fire to give"]
	return super.bars(o)


# ------------------------------------------------------------------ the rooms
func _do(k: String, m: Dictionary) -> Array:
	match k:
		"coals0": _fight([HUSK, HUSK], "coals")
		"coals1":
			loot += 2
			return [["{n} barks one word. They stand up, salute, and go back to work with their backs to you.", {"n": m.n}]]
		"coals2":
			_add(-15)
			return [["You go by with a hand over the glass. They rake, and rake, and never turn round."]]
		"ring0":
			fixes.append(["scorch", SCORCH])
			tick(2)
			return [["Under the soot every name has a date, a winter apart. When the wood ran out, they drew lots. Eleven of them went into the fire, and none of them was pushed."], _sign("eleven")]
		"ring1":
			m["wish"] = "He went in singing. That sounds like him."
			return [["{n} finds the name without a light, and stays there a while. “When the wood ran out, they drew lots. One each winter. He was the fourth.”", {"n": m.n}], _sign("eleven")]
		"ring2":
			_add(20)
			near += 2.4
			return [["The stone goes grey under your hand. Somewhere in the hill, he stops walking."]]
		"hall0":
			_add(-12)
			tick(2)
			return [["Your hands find words cut into the wood, where his hands go every night: WHILE IT BURNS, IT SLEEPS. NOBODY LEAVES THE FIRE."], _sign("oath")]
		"hall1":
			return [["{n} begins it, and eleven helmets finish it, very quietly: “While it burns, it sleeps. Nobody leaves the fire.”", {"n": m.n}], _sign("oath")]
		"hall2":
			loot += 14
			near += 2.4
			return [["Twelve cups. The last one is still warm. You hear him begin to count."]]
		"spring0":
			_add(-20)
			fixes.append(["rest"])
			return [["It hurts your teeth. Steam rolls over the lantern, and for a moment nobody here is on fire."]]
		"spring1":
			cool = 5
			return [["The cloaks come out twice as heavy, and stiff with cold."]]
		"spring2": return [["You leave it as it is. Three hundred years, and he never told anyone it was here."]]
		"mounds0": _fight([WIGHT, WITCH, WIGHT], "mounds")
		"mounds1":
			loot += 14
			return [["{n} comes up behind the last one, takes the ring off its finger, and pulls the gold blanket back over it.", {"n": m.n}]]
		"mounds2":
			if band() == 0:
				_fight([WIGHT, WITCH, WIGHT], "mounds")
				return [["Your light goes in at all three doors at once. Something says: “Is it morning?”"]]
			return [["You keep the lantern on your far side. One of them sighs."]]
		"crack0":
			_add(-12)
			stir += 1.0
			tick(2)
			return [["It is not rock down there. It is an eyelid. On the edge hangs half a page of your own book, burnt through where a name was."], _sign("sleeper")]
		"crack1":
			return [["{n} lies flat for a long time. “It has a name. A keeper wrote it down once, to see what it would do. It turned over. So they burned the page, and it has to go on burning.”", {"n": m.n}], _sign("sleeper")]
		"crack2": return [["You wait until it breathes in. Then you all jump."]]
		"pile0":
			tick(2)
			return [["A keeper before you wrote down the name of what is under the hill, to see what it would do. It turned over. Below that, in a knight's square letters: “This page must burn, and go on burning.”"], _sign("sleeper")]
		"pile1":
			_add(15)
			stir = maxf(0.0, stir - 6.0)
			_told = stirred()
			return [["You put on a church door and half a cart. Under your feet the breath grows long and slow."]]
		"pile2": return [["One of the dead on the pile turns its face to the warm side."]]
		"caught0":
			light = 20
			_go_home()
			return [["He takes it out of your lantern with two fingers, carefully, like a bird. He does not look at you again. It is very dark."]]
		"caught1": return _run()
		"caught2": return _push()
	return []


## He turns back towards his last fire.
func _go_home() -> void:
	caught = false
	near = _eased(-2.0)
	w = _homeward()


func _free() -> Array:
	var out := super._free()
	if not signs.has("sleeper"):
		out[0] = ["“Go and rest. I will keep it burning.” You do not know what it is. You say it anyway."]
	return out


func _won(why: String, ks: Array) -> Array:
	match why:
		"coals":
			loot += 6
			bodies = ks.slice(0, 1)
			tick()
			return [["They go out like candles, one and then the other. The coals begin to roll."]]
		"mounds":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			return [["Gold runs out of three doors at once. It is warm, all of it."]]
	return []

func can_ask() -> bool:
	return super.can_ask() and cool < 5


func _gift() -> String:
	cool = 5
	return "{n} kept the cloaks in cold water. Five times your bright lantern will not burn you."
