extends "res://scripts/night_rules.gd"
## The Throne of Ash by night (docs/design/systems/18-one-night.md). The Pale Sovereign commands the dead, and yours are
## dead. He never leaves his chair: his court walks for him, looks for the strongest of yours and orders it to kneel.
## Only a friend can hold it back, and only once a night. The more of the dead you lead, the sooner the court finds you.
## The secret is that he is a prisoner: he wrote his own name in the book, and it is the book that gives the orders.

const GUARD := {"k": "Throne Guard", "hp": 0.6, "atk": 2.4}
const REVENANT := {"k": "Ash Revenant", "hp": 0.6, "atk": 1.9}
const CHOIR := {"k": "Whisper Choir", "hp": 0.6, "atk": 1.9}
## Those of yours who knelt stand before the throne in the last fight, each as what it could do for you.
const TURNED := {"speak": "Throne Guard", "dig": "Ash Revenant", "bless": "Whisper Choir", "hear": "Ash Revenant"}
const TURNED_MAX := 2
const LOUDER := 20       # what it costs to say a name louder than he does
const KNEES := 3         # so many times on your knees, and you stay there
const WAX := 8.0         # how long wax in the ears keeps him out

var deaf := 0.0          # how long your strongest will still hear nothing
var livery := false      # one of yours wears the court's robe: it will pass you by, once
var knelt := 0
var stood := false       # the kneeling hall is empty: nobody guards the throne
var _word := []          # what the court did while you were busy


func _init() -> void:
	gate = 5
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pow": 4.0, "pal": "oda", "does": "speak", "can": "Knows how to talk to a guard", "wish": "I always did what I was told. If he calls me, hold on to me."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pow": 3.0, "pal": "bram", "does": "dig", "want": "table", "can": "Digs without tools", "wish": "I carried dishes here once. I want to see the table again."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pow": 1.0, "pal": "wick", "does": "bless", "can": "Speaks for the dead, and reads the old hand", "wish": "I buried this king. The coffin was too light."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pow": 2.0, "pal": "lorn", "does": "hear", "can": "Hears the court, and shows where it is", "wish": "Three knocks, and then they read a name. Please let it not be mine."}]
	names = {"stair": "The ash stair", "queue": "The petitioners", "robes": "The robing room", "gallery": "The gallery", "table": "The king's table",
		"desk": "The writing room", "under": "Under the throne", "knees": "The kneeling hall", "throne": "The throne"}
	sign_words = {"name": ["His name", "whose name is on the last page: his own, in his own hand"], "chain": ["His chain", "what holds him in the chair"], "voice": ["The voice", "who gives the orders. It is not him"]}
	ends = ["stair", "queue", "knees", "throne"]
	middle = ["robes", "under", "table", "desk", "gallery"]
	nooks = [2, 3, 5, 6]
	links = [[0, 1], [1, 2], [1, 3], [1, 4], [2, 4], [2, 5], [4, 5], [3, 6], [4, 7], [5, 7], [6, 7], [6, 8], [7, 8]]
	falls = {"j": [[2, 4], [2, 5], [4, 5]], "e14": [[1, 4]], "e36": [[3, 6]], "e68": [[6, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 15.0, "hp": 4.2, "atk": 2.7}, "weak": {"id": "weak", "lvl": 8.0, "hp": 1.8, "atk": 2.2}}
	stranger = REVENANT
	say_ = {
		"start": [["Ash comes down like snow, and nobody has swept the stair for four hundred years. Below, a staff strikes the floor three times."],
			["The king here commands the dead, and yours are dead. His court will ask for the strongest."]],
		"drag": "{n} gets up, turns, and walks away in step with the court. Not once do they look back.",
		"locked": "This time you do not get up. It is quiet down here, and there is nothing more to decide.",
		"found": "You find {list} on their knees among the others, and pull until they stand.",
		"out": ["Your lantern is out. In the dark, his voice is the only thing left to follow."],
		"almost": ["His hand opens. The book in his lap turns a page by itself, and the hand closes again."],
		"back": ["You step back. “You may go,” he says. It sounds like envy."],
		"free": [["You open your own book, find the line in his hand, and draw your pen through it."],
			["The chain lies down link by link. He stands up like a man who has forgotten how. All over the hall the dead get off their knees, and nobody orders them to. “Watch the last page,” he tells you. “It is always empty. It is always waiting.”"]],
		"fell": ["“Kneel,” says the book. You are already on the floor."],
		"broke": ["The crown rolls down the steps. The chain does not let go of him. In his lap the book looks for a clean page."],
		"know": "What you know about the Sovereign. Know all three, and you can let him go.",
		"kept": "A robe: the court passes you by, once",
		"cover": ["Wax in its ears", "Costs 8 light. For a while your strongest hears no orders, and the court walks home."],
		"ends": {
			"won": ["The king may stand", "The chair is empty. You notice that you looked at it for a while."],
			"broke": ["The Pale Sovereign is dead", "He was dead before. Somebody is still giving orders down there."],
			"home": ["Out of the ash", "You came home grey from head to foot. Below, the staff still knocks."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["You knelt", "Your knees fit the stone. Others have been here before you."]}}
	text = {
		"queue": "A line of the dead, every one with a paper in hand. They have come to ask the king for something. Two guards let nobody pass.",
		"robes": "The court hangs here in rows: forty robes, brushed and mended. One of them is breathing.",
		"gallery": "Forty portraits of one man on one chair. The painter was honest: from frame to frame, the king looks more afraid.",
		"table": "A feast of ash on plates of gold. The guests sit very straight, and every one of them watches the empty chair.",
		"desk": "Names, on every wall, down to the floor. Whoever wrote them ran out of wall, and then out of names.",
		"under": "The room below the throne. A chain as thick as your arm comes down through the ceiling, and goes into the floor.",
		"knees": "Hundreds of them, in rows, foreheads on the stone. The only sound is a whisper, and they all whisper the same thing.",
		"throne": "The Pale Sovereign sits very straight, with a book open in his lap. “Kneel,” he says. His lips move a moment after the word."}
	choices = {
		"queue": [{"l": "Fight the guards", "s": "Two foes. You keep their torch: +15 light."}, {"l": "Let {n} speak", "does": "speak", "s": "A guard listens to a guard"}, {"l": "Wait in line", "s": "It takes a long time"}],
		"robes": [{"l": "Put a robe on one of yours", "s": "Costs 6 light. The court will pass you by, once."}, {"l": "Cut off the silver buttons", "s": "Loot. One robe will mind."}, {"l": "Touch nothing", "s": "Walk on"}],
		"gallery": [{"l": "Turn them all to the wall", "s": "Costs 8 light. He sees through them: his court loses you."}, {"l": "Scrape off the gold", "s": "Loot. Costs 10 light."}, {"l": "Keep your eyes down", "s": "Walk on"}],
		"table": [{"l": "Fight for the plates", "s": "Three foes. The best loot here."}, {"l": "Bring {n} to the table", "want": "table", "s": "The wish you were told about"}, {"l": "Take one cup", "s": "Loot. Everyone hears it."}],
		"desk": [{"l": "Find the last name", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} read", "does": "bless", "s": "Someone who knows the old hand"}, {"l": "Write yours under it", "s": "+35 light. He will know you a little better."}],
		"under": [{"l": "Follow the chain with your hands", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} dig", "does": "dig", "s": "It goes into the floor. Where to?"}, {"l": "Strike it", "s": "You will learn something. So will the court."}],
		"knees": [{"l": "Listen to the whisper", "s": "Takes time. The court is close."}, {"l": "Tell them to get up", "s": "Costs 15 light. Nobody will guard the throne."}, {"l": "Take the candles", "s": "+15 light"}],
		"door": [{"l": "“Let me cross out your name.”", "need": 2, "s": "He will listen, if you know what he is"}, {"l": "Fight him", "s": "Him, and everyone who knelt"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Let {n} hold on to {list}", "hold": true, "s": "A friend has the strength for this once a night"}, {"l": "Say the name louder than he does", "light": LOUDER, "s": "Costs 20 light. The dead follow the louder voice."},
			{"l": "Kneel, all of you", "s": "They take nobody. The third time, you stay down."}, {"l": "Let {list} go", "mark": true, "s": "The court leaves with what it came for"}]}
	text["door"] = text.throne


func _kept() -> Array:
	return ["deaf", "livery", "knelt", "stood", "_word"]


func foe_of(k: String) -> Dictionary:
	return {"Throne Guard": GUARD, "Ash Revenant": REVENANT, "Whisper Choir": CHOIR}[k]


# ------------------------------------------------------------------ whom he asks for
## The strongest of those with you: the one his court will order to kneel. {} when you are alone.
func mark() -> Dictionary:
	var best := {}
	for m in dead:
		if best.is_empty() or _pow(m) > _pow(best):
			best = m
	return best


## "pow" is what the game's rules say of it; one raised here has none yet, and one that is cracked is worth half.
func _pow(m: Dictionary) -> float:
	return float(m.get("pow", 0.0)) * (0.5 if m.get("crack", false) else 1.0)


## The friend who could hold it back now, or {}.
func holder() -> Dictionary:
	var f := find(str(mark().get("pal", "")))
	return {} if f.get("sulk", false) or f.get("spent", false) else f


func scene() -> String:
	var k := super.scene()
	if k == "caught":
		text["caught"] = "Three knocks. The court comes in two by two, and the first of them reads out one name. The strongest of yours is already going down on one knee." if not dead.is_empty() \
			else "Three knocks. The court comes in two by two, and the first of them reads out one name. It is yours, and your knees know it before you do."
	return k


func bars(o: Dictionary) -> Array:
	if o.has("light") and light < int(o.light):
		return ["Your light is too low"]
	if o.has("mark") and dead.is_empty():
		return ["Nobody is left but you"]
	if o.has("hold"):
		if dead.is_empty():
			return ["Nobody is left but you"]
		var m := mark()
		var f := find(str(m.get("pal", "")))
		if f.is_empty():
			return ["{n} has no friend here", {"n": m.n}]
		if f.get("sulk", false):
			return ["{n} will not help", {"n": f.n}]
		if f.get("spent", false):
			return ["{n} has no strength left for it", {"n": f.n}]
	return super.bars(o)


func label(o: Dictionary) -> Array:
	if o.has("hold") or o.has("mark"):
		var m := mark()
		var f := find(str(m.get("pal", "")))
		return [o.l, {"n": f.get("n", "someone"), "list": [m.get("n", "someone")]}]
	return super.label(o)


# ------------------------------------------------------------------ the court
## How fast it finds you: by how many of the dead you lead, and a little by the dark.
func pull() -> float:
	return (0.75 + 0.17 * dead.size()) * [1.0, 1.25, 1.6][band()]


func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	near += noise * pull()
	while near >= HUNT and not caught:
		near -= HUNT
		if deaf > 0.0:
			w = _toward(DOOR)
			continue
		if w != at:
			w = _toward(at)
		if w == at:
			_come()
	deaf = maxf(0.0, deaf - noise)


## The court is in your room. A robe of its own makes it look again, and go on.
func _come() -> void:
	if not livery:
		caught = true
		return
	livery = false
	_send_home(2.0)
	_word = [["The court comes in, counts the robe among its own, and walks out again. The robe falls to ash.", {}, "good"]]


## Back to the throne with it, and quiet for a while.
func _send_home(rest: float) -> void:
	caught = false
	w = DOOR
	near = _eased(-rest)


func _said() -> Array:
	var out := _word
	_word = []
	return out


func can_cover() -> bool:
	return super.can_cover() and deaf <= 0.0 and not dead.is_empty()


func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	deaf = WAX
	near = minf(near, 0.0)
	return [["You press warm wax into the ears of {n}. Far away the staff knocks, and nobody comes.", {"n": mark().n}]]


func _arrive(known: bool) -> Array:
	var had := livery
	livery = false   # the shared rules know nothing of robes: whoever walks into the court is caught there
	var out := super._arrive(known)
	livery = had
	if caught and livery:
		_come()
	out += _said()
	if not caught and not gone and at != DOOR and deaf <= 0.0 and hunter_dist() == 1:
		out.append(["{n} stops, and listens. The court is next door.", {"n": mark().n}, "bad"] if not dead.is_empty() else ["The court is next door. You catch yourself listening.", {}, "bad"])
	return out


func choose(i: int) -> Array:
	var k := scene()
	var out := super.choose(i)
	if k == "door" and not fight.is_empty():
		fight.foes = _before_him()
	if k == "caught":
		return out
	return out + _said()


## Who stands between you and him: a guard, unless the hall was told to get up; one more for a king you knelt to twice;
## and your own who knelt.
func _before_him() -> Array:
	var out := []
	for n in (0 if stood else 1) + (1 if knelt >= KNEES - 1 else 0):
		out.append(GUARD.duplicate())
	for m in taken.slice(0, TURNED_MAX):
		out.append({"k": TURNED.get(str(m.get("does", "")), "Ash Revenant"), "n": m.n, "hp": 1.0, "atk": 1.4})
	return out


## With nobody left to order them, those who knelt are yours again.
func _all_rise() -> Array:
	if taken.is_empty():
		return []
	var ns := taken.map(func(m): return m.n)
	for m in taken:
		m["sulk"] = false
		dead.append(m)
	taken = []
	return [["{list}: on their feet, and beside you again.", {"list": ns}, "good"]]


func _free() -> Array:
	return super._free() + _all_rise()


func fought(res: Dictionary) -> Array:
	var out := super.fought(res)
	return out + _all_rise() if over == "broke" else out + _said()


# ------------------------------------------------------------------ the rooms
func _do(k: String, m: Dictionary) -> Array:
	match k:
		"queue0": _fight([GUARD, REVENANT], "queue")
		"queue1":
			_add(8)
			return [["{n} asks how long the shift has been. The guards look at each other. Then they lean their spears on the wall and hand you a torch.", {"n": m.n}]]
		"queue2":
			tick(3)
			return [["You stand behind a man with a paper about a cow. After a long time the line moves by one, and the guards wave you through."]]
		"robes0":
			_add(-6)
			livery = true
			return [["It fits too well. Ash runs out of the sleeves and does not stop."]]
		"robes1":
			loot += 12
			_fight([CHOIR, REVENANT], "robes", null, 12)
			return [["At the ninth button, a sleeve takes hold of your wrist."]]
		"robes2": return [["You walk down the row. One robe bows, a little, as you pass."]]
		"gallery0":
			_add(-8)
			_send_home(2.0)
			return [["One by one they face the wall. At the last frame the painted eyes shut by themselves, and you would swear he is grateful."]]
		"gallery1":
			_add(-10)
			loot += 14
			tick()
			return [["Gold leaf, and under it, painted over in every frame, the same grey line across his knees. A chain."]]
		"gallery2": return [["You study the floor. It is worn in the middle, where others did the same."]]
		"table0": _fight([GUARD, REVENANT, CHOIR], "table")
		"table1":
			m["wish"] = "He used to say please."
			return [["{n} goes from chair to chair and fills cups that have no bottom. The guests begin to talk. “He never gave an order in his life. It started with the book. It speaks, and his mouth follows.”", {"n": m.n}], _sign("voice")]
		"table2":
			loot += 8
			tick(2.5)
			return [["It rings. Every head at the table turns, and somewhere a staff begins to knock."]]
		"desk0":
			_add(-12)
			tick(2)
			return [["Behind the desk, low down, where a tired man could reach it. The same hand as all the others: his own name, and then nothing more."], _sign("name")]
		"desk1":
			return [["{n} walks along the wall with one finger, and stops at the desk. “This is the valley, every soul in it. And this one he wrote last.” It is his own name.", {"n": m.n}], _sign("name")]
		"desk2":
			_add(35)
			knelt = mini(KNEES - 1, knelt + 1)
			near += 1.2
			return [["The last name on the wall is his own. The ink takes yours before the pen touches the stone, and your lantern burns white."], _sign("name")]
		"under0":
			_add(-12)
			tick(2)
			return [["Up through the ceiling, through the seat of the throne, and round his ankle. The lock has no keyhole. It has a line to write on."], _sign("chain")]
		"under1":
			loot += 6
			return [["{n} digs until the lantern no longer reaches. The chain ends in a page, folded small, with one name on it. The other end is round his ankle.", {"n": m.n}], _sign("chain")]
		"under2":
			near += 2.6
			tick(0.1)
			return [["It rings through the whole palace. Above you somebody pulls it back, one short pull, the way a prisoner answers through a wall."], _sign("chain")]
		"knees0":
			tick(2)
			return [["“Kneel. Kneel. Kneel.” They say it a breath before the order comes from above. It does not come from his mouth. It comes from a book."], _sign("voice")]
		"knees1":
			_add(-15)
			stood = true
			return [["One head comes up, then a hundred. They look at their knees, then at you, and go to find the stairs. The guards of the throne go with them."]]
		"knees2":
			_add(15)
			return [["You pinch them out along the row. Nobody looks up."]]
		"caught0":
			var s := mark()
			var f := holder()
			f["spent"] = true
			_send_home(2.0)
			return [["{n} takes hold of {list} with both arms and does not say a word. The name is read again, and again. Then the court closes its list and leaves.", {"n": f.n, "list": [s.n]}, "good"]]
		"caught1":
			_add(-LOUDER)
			_send_home(1.5)
			return [["You shout, and the lantern shouts with you. For a moment nobody in the room knows who is king. Then the court bows, just a little, and goes."]]
		"caught2":
			knelt += 1
			if knelt >= KNEES:
				over = "locked"
				caught = false
				return [[say_.locked]]
			_send_home(3.0)
			return [["Stone, cold, and then not so cold. The court counts you and is content. Getting up takes longer than you thought." if knelt == 1
				else "You are down before the staff has knocked twice. It was easy. Once more, and you will not want to get up.", {}, "" if knelt == 1 else "bad"]]
		"caught3":
			var gone_ := mark()
			var out := [_drag(gone_)]
			near = _eased(-2.5)
			if _sulk(gone_):
				out.append(["{n} saw you let go.", {"n": find(gone_.pal).n}, "bad"])
			return out
	return []


func _won(why: String, ks: Array) -> Array:
	match why:
		"queue":
			_add(15)
			bodies = ks.slice(0, 1)
			tick()
			return [["The line does not cheer. It moves up by two."]]
		"robes":
			bodies = ks.slice(1, 2)
			tick()
			return [["The robes hang still again. You have the buttons."]]
		"table":
			loot += 34
			bodies = ks.slice(0, 2)
			tick(2)
			return [["Gold plates, more than you can carry. The empty chair has not moved."]]
	return []

func can_ask() -> bool:
	return super.can_ask() and not livery


func _gift() -> String:
	livery = true
	return "{n} kept a robe of the court, folded small. Once, the court will take you for its own."
