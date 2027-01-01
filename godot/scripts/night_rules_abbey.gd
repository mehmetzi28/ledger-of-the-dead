extends "res://scripts/night_rules.gd"
## Vane Abbey by night (docs/design/systems/18-one-night.md). The Hunger has read your book: a room your map has a name
## for is a page it can read, a room you see for the first time is blank to it. So the way in is quiet and the way back
## is not, and a torn-out page hides you at the price of your own map. It walks in the faces of those you lost, and
## everyone you burn is one face more. The secret is that it has none of its own, and what every keeper wanted.

const MOURNER := {"k": "Plague-Year Mourner", "hp": 0.42, "atk": 1.3}
const NOVICE := {"k": "Drowned Novice", "hp": 0.7, "atk": 1.4}
const LECTOR := {"k": "Chained Lector", "hp": 0.5, "atk": 1.7}
const WRAITH := {"k": "Ink Wraith", "hp": 0.6, "atk": 1.45}
const UNNAMED := {"k": "Weeping Unnamed", "hp": 0.62, "atk": 1.4}
## Those of the trial: names from a book that was yours before this night.
const LOST := [{"n": "Tace", "k": "Crypt Ghoul", "pal": ""}, {"n": "Perrin", "k": "Tunnel Rat", "pal": ""}, {"n": "Maud", "k": "Skeleton Guard", "pal": ""}]
## Whom it wears when you have lost nobody yet.
const BROTHER := {"n": "Edmer", "k": "Plague-Year Mourner", "pal": "", "kin": true}
const FACES_MAX := 3     # how many of those from before tonight it brings

var faces: Array = []    # whom it can wear, the one it wears last: {n, k, pal, new: burnt tonight, kin: not yours}
var wrote := {}          # the rooms it can read: those you have left behind you
var torn := false        # the page of the room you stand in is out
var known := DOOR        # the last place it read of
var learnt := {}         # what you learned -> the room it was in


func _init() -> void:
	gate = 6
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "want": "pen", "can": "Knows what the dead at a door wait for", "wish": "I never learned to write my name. I would like to do it once."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "want": "mask", "can": "Looks where nobody has looked", "wish": "They took my face in wax before they buried me. I want to see it."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "can": "Reads the old hand", "wish": "I burned my parish book so that nobody could call them. I would do it again."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "can": "Hears whose steps those are, and shows where", "wish": "Something down here walks like someone we know."}]
	names = {"drowned": "The drowned door", "porch": "The porch", "masks": "The wall of faces", "warm": "The warming room", "oswin": "The scribe's cell",
		"seats": "The seven seats", "stacks": "The chained library", "desks": "The writing room", "last": "The last page"}
	sign_words = {"face": ["Its face", "that it has no face of its own"], "hand": ["Its maker", "whose hand gave it a shape"], "wish": ["Their wish", "what every keeper of the book wanted"]}
	ends = ["drowned", "porch", "desks", "last"]
	middle = ["masks", "warm", "stacks", "oswin", "seats"]
	nooks = [2, 3, 4, 5]
	links = [[0, 1], [1, 2], [1, 3], [1, 6], [2, 4], [3, 5], [4, 6], [5, 6], [5, 7], [6, 7], [4, 8], [7, 8]]
	falls = {"n": [[2, 4]], "s": [[3, 5]], "walk": [[1, 6]], "e48": [[4, 8]], "e78": [[7, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 50.0, "hp": 4.0, "atk": 4.0}, "weak": {"id": "weak", "lvl": 42.0, "hp": 0.35, "atk": 0.8}}
	stranger = UNNAMED
	say_ = {
		"start": [["Under the river there is a door, and behind it an abbey, and in it something that has read your book. It knows everyone you ever lost."],
			["It can find you in any room your map has a name for. A room you have never seen is a blank page to it."]],
		"drag": "It asks {n} how the name is spelled, and writes it down. When the pen stops, {n} is not beside you any more.",
		"locked": "There is nobody left to ask but you. “How do you spell it?” It has such a kind face. You tell it.",
		"found": "At the last desks sit {list}, copying one name over and over. Their own. You take the pens away.",
		"out": ["Your lantern is out. In the dark it needs no page to find you."],
		"almost": ["It holds one of them out to you. Then it is hungry again."],
		"back": ["You back away. “Later,” it says, in a voice you have not heard for a long time, and turns a page."],
		"free": [["“Give them back.”"],
			["Under the last one there is nothing. Nobody asked it before what it was without them. It sits down beside the book like a dog that has been told, and it does not get up."],
			["Six keepers stood here, and every one of them only wanted to put the book down. The last page is still blank."]],
		"fell": ["The last thing you hear is your own name, spelled right."],
		"broke": ["It comes apart into names, hundreds of them, all over the floor, in your handwriting. The book soaks them up again before they are dry."],
		"know": "What you know about the Hunger. Know all three, and you can ask it for what it took.",
		"kept": "The pages about you: it can read no room",
		"cover": ["Tear out this page", "Costs 8 light. It loses you, and your map loses this room."],
		"ends": {
			"won": ["It gave them back", "The book is shut, and it is quiet for the first time. It is still yours to carry."],
			"broke": ["The Hunger is broken", "You carry the book home. It is heavier than it was, as if it had eaten."],
			"home": ["Back on the riverbank", "You came home. Below, someone goes on reading."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["Written down", "A desk, a pen, and one name to copy. Someone may come."]}}
	text = {
		"porch": "Two dead of the plague year stand in the porch with their hands out. They have waited two hundred years for somebody to write them down.",
		"masks": "Two hundred faces in wax, taken from the dead so that nobody would be forgotten. On the last peg hangs a fresh one. You know it.",
		"warm": "The one fire the brothers were allowed is still in, only just. There is a basket for paper beside it, and a bolt on the door.",
		"oswin": "A desk, a candle that has burned for two hundred years, and a chain on the wall at the height of a wrist. The ink is still wet.",
		"seats": "Seven seats in a half ring. On six of them lie an apron, a ring of keys, a cold sword, a hymn book, an iron seed and a crown. The seventh has been dusted.",
		"stacks": "Every book is chained to its shelf, like a dog. Someone with an iron band across the mouth walks up and down between them, reading.",
		"desks": "Rows of desks, and at each a scribe who never stopped. Nobody looks up. At one of them a pen has been laid out for you.",
		"door": "A well of ink, a book open at its last page, and something bent over it. It has taken everyone off for the night. “Read to me,” it says.",
		"caught": "It stands at the end of your line, as if it had always walked there, and waits for you to say something."}
	choices = {
		"porch": [{"l": "Fight them", "s": "Two foes. Loud."}, {"l": "Let {n} speak", "does": "speak", "s": "Someone who knows how long that is"}, {"l": "Slip past", "s": "They will be here on your way back"}],
		"masks": [{"l": "Turn the fresh one over", "s": "Takes time. Costs 12 light."}, {"l": "Bring {n} to the wall", "want": "mask", "s": "The wish you were told about"}, {"l": "Melt them all down", "s": "+30 light. It can be smelled everywhere."}],
		"warm": [{"l": "Feed it your pages", "s": "+25 light. Your map goes blank, and so does its."}, {"l": "Bolt the door and rest", "s": "Everyone heals. It loses your trail."}],
		"oswin": [{"l": "Read the margins", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} read them", "does": "bless", "s": "Someone who knows the old hand"}, {"l": "Take the silver inkwell", "s": "Loot. It was writing with that."}],
		"seats": [{"l": "Sit down in the seventh", "s": "Costs 8 light. It will know."}, {"l": "Let {n} look under them", "does": "dig", "s": "Someone who is used to looking down"}, {"l": "Take the crown and the keys", "s": "Loot. Someone will mind."}],
		"stacks": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Slip one off its chain", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Do not read the spines"}],
		"desks": [{"l": "Strike out the name it wears", "faces": true, "s": "Costs 8 light. One face fewer, and you forget it too."}, {"l": "Let {n} sign", "want": "pen", "s": "The wish you were told about"}, {"l": "Read over a shoulder", "s": "Costs 12 light. It knows where you are."}, {"l": "Touch nothing", "s": "Walk on"}],
		"door": [{"l": "“Give them back.”", "need": 2, "s": "It will listen, if you know what it is"}, {"l": "Fight it", "s": "It, and everyone it remembers"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "“You are not {n}.”", "face": true, "s": "Costs 12 light. Half the time it works, always if you know its face."}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Give it something you learned", "learnt": true, "s": "It stops to read. You will not remember what it was."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}


func start(nights := 0, seed_ := -1, who: Array = first) -> void:
	super.start(nights, seed_, who)
	faces = LOST.duplicate(true)


## Who stands on your own Memorial, the newest first: [{n, k}].
func book(lost: Array) -> void:
	faces = []
	for x in lost.slice(0, FACES_MAX):
		faces.push_front({"n": x.n, "k": x.k, "pal": ""})
	if faces.is_empty():
		faces = [BROTHER.duplicate()]
	text["door"] = "A well of ink, a book open at its last page, and a wet child bent over it. She does not hum. “Read to me,” it says, in a voice it should not have."   # your own story (docs/design/systems/15-story.md)


func _kept() -> Array:
	return ["faces", "wrote", "torn", "known", "learnt"]


func foe_of(k: String) -> Dictionary:
	return {"Plague-Year Mourner": MOURNER, "Drowned Novice": NOVICE, "Chained Lector": LECTOR, "Ink Wraith": WRAITH, "Weeping Unnamed": UNNAMED}[k]


# ------------------------------------------------------------------ what it reads
## Whom it wears now; {} when it has nobody left.
func face() -> Dictionary:
	return faces.back() if not faces.is_empty() else {}


## Can it read this room? In the dark it does not need to.
func hears(i: int) -> bool:
	return not faces.is_empty() and (wrote.has(i) and not (i == at and torn) or band() == 2)


func can_use(k: String) -> bool:
	return super.can_use(k) and not (k in ["rats", "vesh"] and faces.is_empty())   # with no face left it does not walk


func _afoot() -> bool:
	return super._afoot() or known != DOOR


func _forget() -> void:
	super._forget()
	known = DOOR


func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught or faces.is_empty():
		return
	var quick := 0.8 + 0.1 * faces.size()   # everyone it wears knew you a little
	if hears(at):
		known = at
		near += noise * quick * [1.2, 1.7, 2.4][band()]
	else:
		near += noise * quick * 0.9
	while near >= HUNT and not caught:
		near -= HUNT
		if w == known:   # nothing more is written here: back to its page
			known = DOOR
		w = _toward(known)
		if w == at:
			caught = true


func can_cover() -> bool:
	return super.can_cover() and hears(at) and not torn and band() < 2


func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	torn = true
	known = DOOR
	near = _eased(-1.0)
	return [["You tear the page out and eat it. Already you are not sure which door you came in by."]]


func walk(i: int) -> Array:
	if not can_walk(i):
		return []
	var was := at
	if torn:   # neither of you remembers this room
		wrote.erase(was)
		seen.erase(was)
	elif was != STAIR:   # what you leave behind is written
		wrote[was] = true
		known = was
	torn = false
	return super.walk(i)


func _arrive(known_: bool) -> Array:
	var out := super._arrive(known_)
	if caught:
		return out + _comes()
	if hears(at) and band() < 2 and not gone:
		out.append(["This page is written. It knows where you are.", {}, "bad"])
	return out


## It is here: who is it?
func _comes() -> Array:
	var f := face()
	var out := []
	if f.get("kin", false):
		out.append(["It is {n}, whose brother wrote the first page of your book. It has nobody of yours yet.", {"n": f.n}])
	elif f.get("new", false):
		out.append(["It is {n}. You gave {n} to the lantern tonight, and {n} is not even angry.", {"n": f.n}, "bad"])
	else:
		out.append(["It is {n}, who was yours once. You had almost managed to forget.", {"n": f.n}])
	var p := find(str(f.get("pal", "")))
	if not p.is_empty():
		out.append(["{n} takes a step towards it.", {"n": p.n}, "bad"])
	return out


func choose(i: int) -> Array:
	var was := caught
	var out := super.choose(i)
	return out + _comes() if caught and not was else out


func fought(res: Dictionary) -> Array:
	var out := super.fought(res)
	return out + _comes() if caught and over == "" and not out.any(func(x): return str(x[0]).begins_with("It is {n}")) else out


func bars(o: Dictionary) -> Array:
	if o.has("learnt") and signs.is_empty():
		return ["You have learned nothing yet"]
	if o.has("faces") and faces.is_empty():
		return ["It has nobody left to wear"]
	return super.bars(o)


func label(o: Dictionary) -> Array:
	return [o.l, {"n": face().get("n", "")}] if o.has("face") else super.label(o)


## Whoever you burn is written, and what is written it can wear.
func burn(id: String) -> Array:
	var m := find(id)
	var out := super.burn(id)
	if out.is_empty() or gone:
		return out
	faces.append({"n": m.n, "k": m.k, "pal": m.get("pal", ""), "new": true})
	if at != STAIR:
		wrote[at] = true
		torn = false
		known = at
		near += 1.5
	out.append(["Somewhere below, something puts on {n}'s face.", {"n": m.n}, "bad"])
	return out


# ------------------------------------------------------------------ the rooms
func _learn(k: String) -> Array:
	learnt[k] = at
	return _sign(k)


## What the scribes know and you do not yet.
func _missing() -> String:
	for k in sign_words:
		if not signs.has(k):
			return k
	return ""


func _do(k: String, m: Dictionary) -> Array:
	match k:
		"porch0": _fight([MOURNER, NOVICE], "porch")
		"porch1":
			_add(10)
			return [["{n} stands in line with them for a while, and says nothing. Then they let you through, and give you the candle they were saving.", {"n": m.n}]]
		"porch2":
			left[at] = ["Plague-Year Mourner", "Drowned Novice"]
			return [["You walk between them. Four hands close on nothing, one after the other."]]
		"masks0":
			_add(-12)
			tick(2)
			return [["It is still soft. On the inside, where a nose and a mouth should have pressed, it is smooth. Whoever wears these has nothing under them."], _learn("face")]
		"masks1":
			m["wish"] = "I had freckles. Did you see?"
			return [["{n} finds it in the third row, and holds it up, and looks through the eyes at you. “There was never anyone behind them. It only has what we gave it.”", {"n": m.n}], _learn("face")]
		"masks2":
			_add(30)
			wrote[at] = true
			tick(2)
			var out := [["They run down the wall together, and for a moment they are one face. It smells of church."]]
			var x := able("want", "mask")
			if not x.is_empty():
				x["sulk"] = true
				x["wish"] = "One of those was mine."
				out.append(["{n} was still looking for one of them.", {"n": x.n}, "bad"])
			return out
		"warm0":
			_add(25)
			wrote = {}
			for i in seen.keys():
				if i != STAIR and i != at and not hold.has(i):
					seen.erase(i)
			torn = true
			known = DOOR
			near = _eased(-1.0)
			return [["Page after page. You watch the porch go, and the way you came. Far off, something turns a leaf, and turns it back."]]
		"warm1":
			w = DOOR
			known = DOOR
			near = _eased(-2.0)
			fixes.append(["rest"])
			if dead.is_empty():
				return [["Someone knocks, politely. After a while they stop."]]
			var y: Dictionary = dead[rng.randi() % dead.size()]
			var wish := str(y.get("wish", ""))
			return [["Someone knocks, politely. Nobody moves. When it has gone, {n} says: “{wish}”", {"n": y.n, "wish": wish if wish != "" else "I had a name. I think it was short."}]]
		"oswin0":
			_add(-12)
			tick(2)
			return [["Names, and between the names, apologies. “I wanted no one forgotten. I gave the wanting a shape, so that it could be written.” It was never one of the dead. A frightened scribe made it."], _learn("hand")]
		"oswin1":
			return [["{n} reads it to the end, and shuts the inkwell. “I wanted no one forgotten. I gave the wanting a shape.” It was never one of the dead. “He was sorry on every page.”", {"n": m.n}], _learn("hand")]
		"oswin2":
			loot += 14
			wrote[at] = true
			tick(2)
			return [["It is warm. Somewhere in the abbey the scratching of a pen stops, and does not start again."]]
		"seats0":
			_add(-8)
			wrote[at] = true
			tick(2)
			return [["It fits. From here you can read what each of them cut into the wood with a thumbnail, six times the same: HOW DO I PUT IT DOWN."], _learn("wish")]
		"seats1":
			return [["{n} goes along them on hands and knees. Under each of the six the same words are cut into the wood: HOW DO I PUT IT DOWN. Under the seventh there is room.", {"n": m.n}], _learn("wish")]
		"seats2":
			loot += 14
			wrote[at] = true
			tick(2)
			return [["Six cushions slowly lose the shape of whoever sat there. You are the only one in the room who breathes."]]
		"stacks0": _fight([LECTOR, NOVICE, WRAITH], "stacks")
		"stacks1":
			_add(-10)
			loot += 12
			tick()
			return [["It is bound in silver, and it pulls a little towards the shelf. The chain goes on swinging behind you."]]
		"stacks2": return [["One of the spines has your name on it. You keep your eyes on the floor."]]
		"desks0":
			_add(-8)
			var f: Dictionary = faces.pop_back()
			tick()
			return [["You draw the line slowly. {n}. When the ink is dry you are not sure any more how it was spelled, and somewhere a face goes out.", {"n": f.n}]] + _bare()
		"desks1":
			m["wish"] = "Mine has a full stop behind it now."
			var out2 := [["{n} holds the pen like a spoon, writes one name, and puts a full stop behind it. All along the row the scribes stop, and lift their heads to look.", {"n": m.n}]]
			if _missing() != "":
				return out2 + [_learn(_missing())]
			loot += 10
			return out2 + [["One of them pushes a silver ruler across the desk."]]
		"desks2":
			_add(-12)
			wrote[at] = true
			var got := _missing()
			if got == "":
				tick(2)
				return [["You know every line of it already. The scribe does not. He has never read what he writes."]]
			var out3 := [["You bend down until you can feel how cold he is. He writes it, and you read it, and somebody else reads you."], _learn(got)]
			tick(2)
			return out3
		"desks3": return [["Behind you, forty pens stop for as long as it takes you to reach the door."]]
		"caught0":
			_add(-12)
			if signs.has("face") or rng.randf() < 0.5:
				var g: Dictionary = faces.pop_back()
				_send_off()
				return [["“You are not {n}.” The face comes away like wet paper. You do not look at what is under it.", {"n": g.n}]] + _bare()
			known = DOOR
			return [["Your voice shakes. “Are you sure?” it says, exactly the way {n} would have.", {"n": face().n}, "bad"], _drag(dead[rng.randi() % dead.size()] if not dead.is_empty() else {})]
		"caught1":
			var p := find(str(face().get("pal", "")))
			var n := taken.size()
			var ran := _run()
			if not p.is_empty() and over == "" and taken.size() == n:
				ran = [["You run. {n} does not.", {"n": p.n}, "bad"], _drag(p)]
			known = DOOR if at == STAIR else at
			return ran
		"caught2":
			var last: String = signs.keys().back()
			signs.erase(last)
			done.erase(learnt.get(last, -1))   # it can be learned there again
			_send_off()
			return [["You hold it out. It reads it twice, moving your lips. When it looks up, you have forgotten what it said, and it has forgotten why it came."]]
		"caught3":
			known = DOOR
			return _push()
	return []


func _bare() -> Array:
	if not faces.is_empty():
		return []
	w = DOOR
	near = _eased(0.0)
	return [["It has nobody left to wear. It goes back to its page, and does not walk.", {}, "good"]]


## It has lost the thread: a step back towards its page.
func _send_off() -> void:
	caught = false
	known = DOOR
	near = _eased(-1.5)
	w = _homeward()


func _free() -> Array:
	var out := super._free()
	if faces.is_empty():
		out.insert(1, ["It turns out its pockets. It has sat here all this time with no face at all, and hoped you would not notice."])
	else:
		out.insert(1, ["One after another it lays them on the page: {list}. You close their eyes yourself.", {"list": faces.map(func(f): return f.n)}])
	return out


func _won(why: String, ks: Array) -> Array:
	match why:
		"porch":
			loot += 6
			bodies = ks.slice(0, 1)
			tick()
			return [["They go down with their hands still out."]]
		"stacks":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			return [["The iron band rings on the floor. All along the shelves the chains pull tight, and then hang still."]]
	return []

func can_ask() -> bool:
	return super.can_ask() and not wrote.is_empty()


func _gift() -> String:
	wrote = {}
	known = DOOR
	return "{n} has torn out every page with you on it. It can read no room, and you still have your map."
