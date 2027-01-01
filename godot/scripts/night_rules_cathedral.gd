extends "res://scripts/night_rules.gd"
## The Hollow Cathedral by night (docs/design/systems/18-one-night.md). The choir is blind: your light means nothing to
## it. It walks to the last sound it heard, stands there and listens, and goes back to its altar when nothing answers.
## Feet are heard a little way off, and more feet farther; a fight, broken glass, the bell and the dead you raise are
## heard everywhere. The secret is whose hymn it sings, and that nobody ever gave the Bishop its last line.

const STONE := {"k": "Stone Gargoyle", "hp": 0.38, "atk": 1.8}
const STALKER := {"k": "Nave Stalker", "hp": 0.42, "atk": 1.7}
const SINGER := {"k": "Hollow Chorister", "hp": 0.45, "atk": 1.5}
const DEAF := 3.0        # a candle end, or a song, and for this long it does not hear feet
const PATIENCE := 4.0    # how long the choir listens where it heard something

var heard := DOOR        # where the last sound came from
var still := 0.0         # how long it has stood there
var deaf := 0.0          # and for how long feet mean nothing to it: it listens elsewhere
var crunch := false      # the broken window still lies across the floor
var sung := false        # someone sang along once already
var tolled := 0          # how often the bell was rung
var _told := false       # they have just heard you


func _init() -> void:
	gate = 3
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "want": "bell", "can": "Talks to stone as if it were on duty", "wish": "I held the bell rope here as a boy. Let me hear it once more."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "can": "Digs without tools, and without a sound", "wish": "I do not like it when they stop singing."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "want": "shrift", "can": "Knows the old hymns", "wish": "I left a confession half said in there. I want the other half back."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "can": "Hears where the choir is, and shows you", "wish": "Walk softly. Please."}]
	names = {"west": "The west door", "porch": "The porch", "books": "The hymn books", "bell": "The bell rope", "glass": "The fallen window",
		"shrift": "The confessional", "relics": "The reliquary", "stalls": "The choir stalls", "altar": "The high altar"}
	sign_words = {"vow": ["His promise", "what he promised the choir"], "hand": ["The hand", "whose hand wrote the hymn"], "note": ["The last note", "the note the hymn should end on"]}
	ends = ["west", "porch", "stalls", "altar"]
	middle = ["books", "glass", "bell", "relics", "shrift"]
	nooks = [2, 3, 5, 6]
	# the nave is 1, 4, 7 and 8; X joins 2, 4 and 5 on its north side, Y joins 3, 4 and 6 on its south (night_cathedral.gd)
	links = [[0, 1], [1, 2], [1, 3], [1, 4], [2, 4], [2, 5], [4, 5], [3, 4], [3, 6], [4, 6], [4, 7], [5, 7], [6, 7], [5, 8], [6, 8], [7, 8]]
	falls = {"x": [[2, 4], [4, 5]], "y": [[3, 4], [4, 6]], "e14": [[1, 4]], "e78": [[7, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 17.0, "hp": 2.6, "atk": 2.0}, "weak": {"id": "weak", "lvl": 9.0, "hp": 0.6, "atk": 1.25}}
	stranger = STALKER
	say_ = {
		"start": [["The door closes behind you without a sound. Far down the nave, a choir is singing one low note."], ["They are blind. Do not let them hear you. Learn why they cannot stop."]],
		"drag": "Cold hands turn {n} around, gently, and find a place in the row. Now there is one more voice.",
		"locked": "There is nobody left to take but you. They make room in the third row. You know the words.",
		"found": "{list}, in the third row, mouth open. You lead them out by the hand.",
		"out": ["Your lantern is out. It makes no difference to them."],
		"almost": ["You sing it, and one word is wrong. The Bishop hears which."],
		"back": ["You step back on the sides of your feet. The Bishop turns a page. Behind him the choir comes down from its places."],
		"free": [["You sing the last line, in the voice that wrote the first. It is very short."],
			["Row by row, they close their mouths. The Bishop takes off his mitre and asks who taught you the ending. You look at the book. He nods, as if he had been afraid of that."]],
		"fell": ["The choir goes on. It has a note for this, too."],
		"broke": ["He falls across the book. The choir sings on without him, a little lower. Nobody is left who could tell them to stop."],
		"know": "What you know about the hymn. Know all three, and you can end it.",
		"kept": "Candle ends: the choir goes home, and is deaf for a while",
		"cover": ["Throw a candle end", "Costs 8 light. They walk to where it falls."],
		"raise": "−5 light. Loud: all of them will hear.",
		"ends": {
			"won": ["The hymn is over", "It is quiet in the Hollow Cathedral. In the Ledger, under a hymn in your own hand, there is a last line now."],
			"broke": ["The Bishop is dead", "You can hear them from the road. They are still waiting for the last line."],
			"home": ["Out by the west door", "You came home. You catch yourself humming one low note."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["The third row", "One low note, and no breath between. Someone may come."]}}
	text = {
		"porch": "Two things crouch inside the door, one of stone and one in bandages. Neither has eyes. They tilt their heads.",
		"books": "Four hundred hymn books on four hundred hooks. One lies open on the stand, and the ink is not old.",
		"bell": "A rope as thick as your arm goes up into the dark. High above, a bell is humming to itself.",
		"glass": "The great window lies all over the floor, saint by saint. Every step across it will be heard.",
		"shrift": "A confessional. The curtain moves in and out, slowly, as if the box were breathing.",
		"relics": "Saints in silver boxes, stacked like loaves. Three things that were never saints sit on top.",
		"stalls": "Row on row of empty seats, a name burnt into each. One is dusted. Its name has been scratched out.",
		"altar": "The Bishop of Teeth stands at the altar with his back to you. “Sing with us, little scribe.” Behind him, a hundred mouths open.",
		"caught": "The singing is all around you. Blind faces turn, one after another, to the sound of your breath."}
	choices = {
		"porch": [{"l": "Fight them", "s": "Two foes. The whole church will hear."}, {"l": "Let {n} speak", "does": "speak", "s": "They were sentries once"}, {"l": "Take off your boots", "s": "Costs 8 light. They will be here on your way back."}],
		"books": [{"l": "Read the open book", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} turn the pages", "does": "bless", "s": "Someone who knows the old hymns"}, {"l": "Burn them all", "s": "+25 light. Whatever is written there is gone."}],
		"bell": [{"l": "Ring it", "s": "They will all come here"}, {"l": "Give {n} the rope", "want": "bell", "s": "The wish you were told about"}, {"l": "Leave it", "s": "Let it hum"}],
		"glass": [{"l": "Walk straight over it", "s": "Loud, now and every time. The lead is worth something."}, {"l": "Let {n} clear a path", "does": "dig", "s": "Without a sound"}, {"l": "Cross on your knees", "s": "Takes time. Costs 12 light."}],
		"shrift": [{"l": "Kneel and listen", "s": "Takes time. Costs 12 light."}, {"l": "Bring {n} to the grille", "want": "shrift", "s": "The wish you were told about"}, {"l": "Hide inside and rest", "s": "Everyone heals. The choir goes home."}],
		"relics": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Lift one box down", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Hold your breath"}],
		"stalls": [{"l": "Sit in the dusted seat", "s": "Loud wood. From there you can see his page."}, {"l": "Take the candle ends", "s": "+15 light"}, {"l": "Touch nothing", "s": "Walk on"}],
		"door": [{"l": "Sing the last line", "need": 2, "s": "He will listen, if you know the hymn"}, {"l": "Fight him", "s": "Him, and every voice he has"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Stand still. Do not breathe.", "s": "The fewer you are, the better it works"}, {"l": "Let {n} sing the low part", "does": "bless", "once": true, "s": "They make room for a voice. It works once."},
			{"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}
	text["door"] = text.altar


func _kept() -> Array:
	return ["heard", "still", "deaf", "crunch", "sung", "tolled"]


func foe_of(k: String) -> Dictionary:
	return {"Stone Gargoyle": STONE, "Nave Stalker": STALKER, "Hollow Chorister": SINGER}.get(k, STALKER)


# ------------------------------------------------------------------ what is heard
## How many rooms away your feet are heard: one for you and two of yours, one more for every three, one more when you
## cannot see where you step.
func reach() -> int:
	return 1 + floori(dead.size() / 3.0) + (1 if band() == 2 else 0)


## Everyone hears this.
func _loud(n := 1.0) -> void:
	if gone:
		return
	_told = _told or heard != at
	heard = at
	still = 0.0
	deaf = 0.0
	tick(n)


## The dark does not hurry them. They walk to what they heard, wait, and go home.
func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	deaf = maxf(0.0, deaf - noise)
	if heard != at and deaf <= 0.0 and dist(w, at) <= reach():
		heard = at
		still = 0.0
		_told = true
	if prayed and near < 0.0:   # Vesh holds them, listening or not: what follows would begin their clock again
		near += noise * 1.5
		return
	if w == heard or _toward(heard) == w:
		still += noise
		near = 0.0
		if still >= PATIENCE and w != DOOR:
			heard = DOOR
			still = 0.0
		return
	near += noise * 1.5
	while near >= HUNT and not caught:
		near -= HUNT
		var x := _toward(heard)
		if x == w:
			break
		w = x
		caught = w == at


func _hears() -> Array:
	if not _told or gone or over != "":
		_told = false
		return []
	_told = false
	return [] if caught else [["The singing stops. Then it starts again, on its way to you.", {}, "bad"]]


## A candle end down the dark: they go where it falls, if they need not come past you for it.
func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	var best := DOOR
	var most_ := -99
	for x in range(1, 9):
		var d := dist(at, x)
		if x == at or d > 3 or hold.has(x):
			continue
		var by := dist(w, at) + d <= dist(w, x)   # the way there leads through this room
		var n := d * 2 - dist(w, x) - (50 if by else 0)
		if n > most_:
			most_ = n
			best = x
	heard = best
	still = 0.0
	deaf = DEAF
	near = _eased(-1.0)
	return [["It rolls a long way down the stone, and every step of it is heard. The singing turns to follow."]]


func should_cover() -> bool:
	return can_cover() and scene() == "" and heard == at


func bars(o: Dictionary) -> Array:
	if o.get("once", false) and sung:
		return ["They know that voice now"]
	return super.bars(o)


## Raising the dead is loud.
func body(how: String) -> Array:
	var was := bodies.size()
	var out := super.body(how)
	if how == "raise" and bodies.size() < was and not gone:
		_loud(1.6)
		_told = false
		out = [["It stands up screaming, and every other voice in the Cathedral stops to listen. Your lantern dips.", {}, "bad"]]
	return out


func walk(i: int) -> Array:
	if not can_walk(i):
		return []
	var out := super.walk(i)
	return out + _hears()


func _arrive(known: bool) -> Array:
	var out := super._arrive(known)
	if crunch and what[at] == "glass" and not caught and over == "":
		_loud(0.6)
		out.append(["Glass, under every foot.", {}, "bad"])
	return out


func choose(i: int) -> Array:
	var out := super.choose(i)
	return out + _hears() if not out.is_empty() else out


## Whoever won or lost it, a fight is heard from the crypt to the bells.
func fought(res: Dictionary) -> Array:
	if not fight.is_empty() and not fight.what in ["hunter", "shaken"] and res.how != "fell":
		heard = at
		still = 0.0
	var out := super.fought(res)
	return out + _hears()


# ------------------------------------------------------------------ the rooms
func _do(k: String, m: Dictionary) -> Array:
	match k:
		"porch0": _fight([STONE, STALKER], "porch")
		"porch1":
			_add(8)
			return [["{n} tells them the watch is over. They turn their faces to the wall, and one of them hands over a candle.", {"n": m.n}]]
		"porch2":
			_add(-8)
			left[at] = ["Stone Gargoyle", "Nave Stalker"]
			return [["Cold stone, bare feet. Two blind heads follow you past, and lose you at the door."]]
		"books0":
			_add(-12)
			tick(2)
			return [["Every line but the last. The hand is neat and leans to the left. It is your own, and you do not remember writing it."], _sign("hand")]
		"books1":
			return [["{n} turns one page, and then looks at you for a long time. “This is your writing, scribe.” The last line is missing.", {"n": m.n}], _sign("hand")]
		"books2":
			_add(25)
			tick()
			return [["They burn fast. For a moment the singing stumbles, as if it had lost its place."]]
		"bell0":
			tolled += 1
			_loud(2)
			_told = false
			return [["One stroke, so low you feel it in your teeth. It is the note the hymn has been waiting for. Now they are coming to hear it.", {}, "bad"], _sign("note")]
		"bell1":
			tolled += 1
			m["wish"] = "I had forgotten how low it was."
			return [["{n} wraps both arms in rags and leans on the rope. The bell only breathes, one low note. “That was how it ended. We never got to ring it.”", {"n": m.n}], _sign("note")]
		"bell2": return [["You walk round the rope. It turns a little, to follow you."]]
		"glass0":
			crunch = true
			loot += 10
			_loud(1.6)
			_told = false
			return [["You walk over the faces of eleven saints and fill a bag with lead. The twelfth held a book, and somebody has scratched the face out. The singing has stopped.", {}, "bad"]]
		"glass1":
			loot += 6
			return [["{n} lifts the saints away one by one and stacks them against the wall. The last one holds a book, and somebody has scratched the face out.", {"n": m.n}]]
		"glass2":
			_add(-12)
			tick()
			return [["One hand, one knee, one breath. You come face to face with a saint who holds a book. Somebody has scratched the face out."]]
		"shrift0":
			_add(-12)
			tick(2)
			return [["A dry voice, on the other side of the grille: “I promised them they would keep their voices until the hymn was over. Then I saw that it had no ending.”"], _sign("vow")]
		"shrift1":
			m["wish"] = "He asked me to forgive him. I said I would ask you."
			return [["{n} kneels, and somebody in there finishes the sentence. “I promised them their voices until the hymn was over,” it says. “And it has no ending, father.”", {"n": m.n}], _sign("vow")]
		"shrift2":
			heard = DOOR
			still = 0.0
			deaf = DEAF
			near = _eased(-2.0)
			fixes.append(["rest"])
			return [["You draw the curtain and breathe when it breathes. The choir goes past, close enough to touch, and on, and home."]]
		"relics0": _fight([STONE, SINGER, STALKER], "relics")
		"relics1":
			_add(-10)
			loot += 12
			tick()
			return [["A finger bone, in a small silver house. Something on the pile sniffs, and settles again."]]
		"relics2": return [["Forty saints, and not one whole one. You let your breath out at the door."]]
		"stalls0":
			_loud(1.2)
			_told = false
			return [["The wood groans, and they hear it. It fits you. From here you can read the page he sings from: it is written in your own hand."], _sign("hand")]
		"stalls1":
			_add(15)
			return [["A drawer full, sorted by length. They have no use for them."]]
		"stalls2": return [["You count the seats, and stop when you come to your own number."]]
		"caught0": return _hush_now()
		"caught1":
			sung = true
			_lose_them()
			return [["{n} takes the lowest note and holds it. The hands that were reaching for you find a singer, and let go. You walk out in step with them.", {"n": m.n}]]
		"caught2":
			var ran := _run()
			heard = at   # running is not quiet
			still = 0.0
			return ran
		"caught3":
			var out := _push()
			heard = DOOR
			return out
	return []


func _hush_now() -> Array:
	if rng.randf() < 1.0 - 0.13 * dead.size():
		_lose_them()
		return [["Fingers go over your face, very lightly, and read it. Then they move on."]]
	return [["Behind you, somebody's bones click."], _drag(dead[rng.randi() % dead.size()] if not dead.is_empty() else {})]


func _drag(m: Dictionary) -> Array:
	heard = DOOR
	still = 0.0
	return super._drag(m)


## They go on past you, towards the altar.
func _lose_them() -> void:
	caught = false
	heard = DOOR
	still = 0.0
	deaf = DEAF
	near = _eased(-1.5)
	w = _toward(DOOR)


func _passed() -> void:
	super._passed()
	heard = DOOR
	still = 0.0
	deaf = DEAF


func _afoot() -> bool:
	return super._afoot() or heard != DOOR


func _forget() -> void:
	super._forget()
	heard = DOOR
	still = 0.0
	deaf = DEAF


func _step_back() -> void:
	super._step_back()
	heard = DOOR
	still = 0.0


func _won(why: String, ks: Array) -> Array:
	match why:
		"porch":
			loot += 6
			bodies = ks.slice(0, 1)
			tick(1.5)
			return [["Stone breaks on stone. When it is over, the singing has stopped."]]
		"relics":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			return [["Silver rolls down the steps, one box after another, for a very long time."]]
	return []

func _gift() -> String:
	heard = DOOR
	still = 0.0
	deaf = 6.0
	return "{n} saved candle ends, and throws them far down the nave, one by one. The choir follows them home, and for a while it hears nothing else."
