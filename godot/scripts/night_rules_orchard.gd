extends "res://scripts/night_rules.gd"
## The Iron Orchard by night (docs/design/systems/18-one-night.md). The paths move: roots close one behind you and open
## another, and nothing is ever where you left it but the rooms themselves. The Mother walks under the ground and feels
## feet, not light: the more of you there are, the sooner she comes, and she feels it when a body is raised. The secret
## is that she was a keeper, and planted the iron to fence the valley's graves in from the book you carry.

const TROLL := {"k": "Thorn Troll", "hp": 0.32, "atk": 0.7}
const RUST := {"k": "Rust Knight", "hp": 0.32, "atk": 0.6}
const SAP := {"k": "Sap Weaver", "hp": 0.32, "atk": 0.7}
const GROW := 2.6        # how much time and noise before a path moves
const SHUT_MOST := 2     # paths that are closed at once
const CUT := 8           # what it costs to cut one open

var shut: Array = []     # the closed passages, the oldest first: [room, room]
var grow := 0.0
var shears := 0          # cuts that cost nothing
var quiet := 0.0         # how long she stands still
var promised := false


func _init() -> void:
	gate = 4
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "can": "Knows how to talk to an old soldier", "wish": "The trees hum. Oda says they do not. They do."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "want": "ring", "can": "Digs without tools", "wish": "My mother is under one of these trees. Take me to her."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "can": "Speaks for the dead, and they lie still", "wish": "I buried half of this valley. Let me see who still has a stone."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "want": "shed", "can": "Hears where she walks under the ground", "wish": "I kept a garden once. A small one. I would like to hold the shears."}]
	names = {"gap": "The broken fence", "rows": "The long row", "shed": "The pruning shed", "ring": "The ringed grave", "well": "The dry well", "sapling": "The sapling",
		"press": "The cider press", "hanging": "The hanging tree", "mother": "The oldest tree"}
	sign_words = {"fence": ["Her fence", "which way the thorns point"], "page": ["Her page", "whose name she cut out of the book"], "water": ["Her work", "what she still asks for"]}
	ends = ["gap", "rows", "hanging", "mother"]
	middle = ["sapling", "ring", "well", "press", "shed"]
	nooks = [2, 3, 4, 6]
	links = [[0, 1], [1, 2], [1, 3], [1, 5], [2, 5], [3, 5], [2, 4], [3, 6], [5, 6], [4, 7], [7, 8], [6, 8]]
	falls = {"c25": [[2, 5]], "c56": [[5, 6]], "e68": [[6, 8]], "e78": [[7, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 14.0, "hp": 1.1, "atk": 0.8}, "weak": {"id": "weak", "lvl": 7.0, "hp": 0.4, "atk": 0.65}}
	stranger = RUST
	say_ = {
		"start": [["You step over the broken fence with your dead and one light. The trees are iron. They lean to look."], ["Something walks under the ground here, and the paths follow it. Learn who planted them."]],
		"drag": "Roots close round {n}, gently, the way you would pick up a child. When you look back there is one more fruit on the hanging tree.",
		"locked": "There is nobody left to pick but you. She finds you a branch with a view of the valley.",
		"found": "You cut them down one by one. {list}, a little rusted.",
		"out": ["Your lantern is out. The trees go on without it."],
		"almost": ["She wants to believe it. The roots do not let her."],
		"back": ["You step back into the row. The oldest tree lets out a breath of leaves."],
		"free": [["“I will water them,” you say. She asks you how often, and you tell her."],
			["The roots let go of the ground, row by row. She hands you a can with no bottom in it. Behind her the thorns turn round, slowly, and point away from you for the first time."]],
		"fell": ["“You will make a fine tree,” she says, and she means it kindly."],
		"broke": ["The oldest tree comes down across all the others. In the quiet after it, every grave in the valley can be reached again."],
		"know": "What you know about the Orchard Mother. Know all three, and you can tell her what she waits to hear.",
		"kept": "Two strokes of the shears",
		"cover": ["Cut a way", "Opens the closed paths of this room. Costs 8 light, or a stroke of the shears."],
		"ends": {
			"won": ["Someone will water them", "The Orchard is quiet. You left the gate open, and nothing came out."],
			"broke": ["The Mother is felled", "Iron does not burn, but it lies where it falls. The graves have no fence now. You are the only thing that comes to them."],
			"home": ["Out by the gap", "You came home with rust on your hands. Behind you, the gap has already moved."],
			"fell": ["You fell", "What you carried hangs from a branch now, and turns in the wind."],
			"locked": ["In good ground", "It is not a bad place. Someone may come with shears."]}}
	text = {
		"rows": "Two old soldiers rake the same leaves back and forth. The leaves are iron, and so is most of the soldiers.",
		"shed": "Hooks, twine, a wall of shears. An apron hangs on the door with a page folded in its pocket.",
		"ring": "One grave with a ring of iron trees round it, planted so close that no hand gets through.",
		"well": "A well without a rope. Forty cans stand round it, and not one of them has a bottom.",
		"press": "Something is being pressed that was never an apple. Three of them work the wheel, and the barrels are full.",
		"sapling": "A tree no higher than your knee. It has a face already. It is asleep.",
		"hanging": "The oldest branch bends with fruit. Each one has a name on a tin label, and turns to see who came.",
		"mother": "She stands in her own trunk with her arms in the branches. “My children grow so quietly,” she says. “Wipe your feet.”",
		"caught": "The ground lifts. A face comes up between the roots, looks at your boots, and then, slowly, at you."}
	text["door"] = text.mother
	choices = {
		"rows": [{"l": "Fight them", "s": "Two foes. Loud."}, {"l": "Let {n} speak", "does": "speak", "s": "They were guarding something once"}, {"l": "Crawl under the branches", "s": "They will be here on your way back"}],
		"shed": [{"l": "Read the page", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} hold the shears", "want": "shed", "s": "The wish you were told about"}, {"l": "Take the shears", "s": "Three paths cut without light"}],
		"ring": [{"l": "Walk round it", "s": "Takes time. Costs 12 light."}, {"l": "Bring {n} to the stone", "want": "ring", "s": "The wish you were told about"}, {"l": "Let {n} dig under it", "does": "dig", "s": "Loot. She will feel it."}],
		"well": [{"l": "Listen at the edge", "s": "Takes time. She is close under here."}, {"l": "Let {n} say a blessing", "does": "bless", "s": "The ground lies still for a while"}, {"l": "Take the lamp oil", "s": "+15 light"}],
		"press": [{"l": "Fight for the barrels", "s": "Three foes. The best loot here."}, {"l": "Fill one flask", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Do not look into the press"}],
		"sapling": [{"l": "Pour out some oil for it", "s": "Costs 10 light. She stands still for a while."}, {"l": "Let {n} listen to it", "does": "hear", "s": "It talks in its sleep"}, {"l": "Break it off", "s": "Loot. She will never forgive you."}],
		"hanging": [{"l": "Read the labels", "s": "It takes a while. She is close."}, {"l": "Pick the ripe ones", "s": "+15 light. They burn. They mind."}, {"l": "Touch nothing", "s": "Walk on"}],
		"door": [{"l": "“I will water them.”", "need": 2, "s": "She will listen, if you know who she is"}, {"l": "Fight her", "s": "Her, and the ground you stand on"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Stand still. All of you.", "s": "She feels feet. With three or more behind you, someone will move."}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "“I came to help.”", "need": 1, "once": true, "s": "She will believe it once"}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}


func _kept() -> Array:
	return ["shut", "grow", "shears", "quiet", "promised"]


func closed() -> Array:
	return shut


func foe_of(k: String) -> Dictionary:
	return {"Thorn Troll": TROLL, "Rust Knight": RUST, "Sap Weaver": SAP}[k]


# ------------------------------------------------------------------ the paths
## Can every room still be reached without this passage, and without going through hers?
func _whole(a: int, b: int) -> bool:
	var got := {0: true}
	var q := [0]
	while not q.is_empty():
		var x: int = q.pop_back()
		for y in to[x] if x != DOOR else []:
			if not got.has(y) and not (x == a and y == b) and not (x == b and y == a):
				got[y] = true
				q.append(y)
	return got.size() == to.size()


func _open(l: Array) -> void:
	shut.erase(l)
	to[l[0]].append(l[1])
	to[l[1]].append(l[0])


## A path closes, the one behind you if it can, and the one that has been closed the longest opens.
func _shift() -> void:
	if shut.size() >= SHUT_MOST:
		_open(shut[0])
	var can := links.filter(func(l): return to[l[0]].has(l[1]) and l != [0, 1] and _whole(l[0], l[1]))
	if can.is_empty():
		return
	var back := can.filter(func(l): return l.has(at) and l.has(from) and at != from)
	var l: Array = (back[0] if not back.is_empty() else can[rng.randi() % can.size()]).duplicate()
	to[l[0]].erase(l[1])
	to[l[1]].erase(l[0])
	shut.append(l)
	_moved = true

var _moved := false


## She feels feet: yours, and those of everyone behind you.
func tick(noise := 1.0) -> void:
	if gone or at == STAIR or over != "" or caught:
		return
	grow += noise
	while grow >= GROW:
		grow -= GROW
		_shift()
	if quiet > 0.0:
		quiet -= noise
		return
	near += noise * (0.6 + 0.21 * dead.size()) * [1.0, 1.15, 1.5][band()]
	while near >= HUNT and not caught:
		near -= HUNT
		if w != at:
			w = _toward(at)
		if w == at:
			caught = true


func bars(o: Dictionary) -> Array:
	return ["You said that before"] if o.get("once", false) and promised else super.bars(o)


func can_cover() -> bool:
	return super.can_cover() and shut.any(func(l): return l.has(at))


func should_cover() -> bool:
	return can_cover() and scene() == ""


func cover() -> Array:
	if not can_cover():
		return []
	if shears > 0:
		shears -= 1
	else:
		_add(-CUT)
	for l in shut.filter(func(x): return x.has(at)):
		_open(l)
	grow = 0.0
	return [["The roots part, and bleed a little rust. You can see the row behind them."]]


func _path_said() -> Array:
	if not _moved:
		return []
	_moved = false
	var l: Array = shut.back() if not shut.is_empty() else []
	return [["Iron drags over stone. The path behind you is not there any more." if at != from and l.has(at) and l.has(from) else "Somewhere in the rows, a path has moved."]]


func _arrive(known: bool) -> Array:
	var out := super._arrive(known)
	return out if caught else out + _path_said()


func choose(i: int) -> Array:
	var out := super.choose(i)
	return out + _path_said() if not out.is_empty() and not caught else out


## A body that gets up is a pair of feet more, and she was minding that one.
func body(how: String) -> Array:
	var out := super.body(how)
	if how == "raise" and not out.is_empty():
		near += 1.2
		out.append(["Far below, something turns over. She felt that.", {}, "bad"])
	return out


# ------------------------------------------------------------------ the rooms
func _do(k: String, m: Dictionary) -> Array:
	match k:
		"rows0": _fight([RUST, TROLL], "rows")
		"rows1":
			loot += 2
			return [["{n} asks who they are guarding. They have to think about it. Then they lean the rakes on a tree, and one of them gives you his last coin for the road.", {"n": m.n}]]
		"rows2":
			left[at] = ["Rust Knight", "Thorn Troll"]
			return [["You go by on your knees. Above you the rakes stop, and start again."]]
		"shed0":
			_add(-12)
			tick(2)
			return [["It is a page of your own book, cut out with shears. There is one name on it, in the hand that wrote all the names before it. She crossed herself out."], _sign("page")]
		"shed1":
			shears += 2
			m["wish"] = "They fit my hand. I will cut wherever you say."
			return [["{n} tries the shears, twice, and smiles at the sound. Then finds the page in the apron. “She was one of yours. She cut out her own name, so the book could not use it.”", {"n": m.n}], _sign("page")]
		"shed2":
			shears += 3
			return [["They are heavier than they look, and somebody has kept them sharp."]]
		"ring0":
			_add(-12)
			tick(2)
			return [["Every thorn on every tree points outward, at the town. At your door. This was never a wall to keep the dead in."], _sign("fence")]
		"ring1":
			m["wish"] = "Nobody ever wrote her down. That is a good thing, is it not?"
			return [["{n} reaches through the trees as if they were not there, and lays a hand on the stone. “The thorns let me in. They only point at you.”", {"n": m.n}], _sign("fence")]
		"ring2":
			loot += 14
			near += 2.0
			var out := [["{n} comes up with both hands full. Around the grave the trees have all turned their heads.", {"n": m.n}]]
			var x := able("want", "ring")
			if not x.is_empty() and x.id != m.id:
				x["sulk"] = true
				x["wish"] = "That was somebody's mother."
				out.append(["{n} will not look at you.", {"n": x.n}, "bad"])
			return out
		"well0":
			tick(3)
			return [["Far down, somebody walks from one end of the dark to the other, and counts. “Water them. Someone must water them.”"], _sign("water")]
		"well1":
			quiet = 6.0
			near = _eased(0.0)
			return [["{n} says the short one, for gardens. Under your feet it stops walking, to listen.", {"n": m.n}]]
		"well2":
			_add(15)
			return [["She oiled the trees by hand, one leaf at a time. There is some left."]]
		"press0": _fight([RUST, TROLL, SAP], "press")
		"press1":
			_add(-10)
			loot += 12
			tick()
			return [["It is red, and it keeps. People in the villages pay for this, and never ask."]]
		"press2": return [["You do not look into the press. One of them thanks you."]]
		"sapling0":
			_add(-10)
			quiet = 8.0
			near = _eased(0.0)
			return [["It drinks without waking up. Everywhere in the rows the branches come down a little, like shoulders."]]
		"sapling1":
			return [["{n} lies down with an ear on the bark. “It is asking for water. They all are. She has been telling them soon, soon, for two hundred years.”", {"n": m.n}], _sign("water")]
		"sapling2":
			loot += 10
			near += 2.4
			return [["It comes off with a small sound. It has rings in it already, like a finger."]]
		"hanging0":
			tick(2)
			var line := ["Two hundred labels, all in one hand, and on the last one a line instead of a name: “If they are written on tin, they cannot be written in ink.”"]
			return [line, _sign("fence")] if signs.has("page") else [line, ["You have seen that hand before, and cannot say where."]]
		"hanging1":
			_add(15)
			near += 0.8
			return [["They burn for a long time, and complain the whole while."]]
		"hanging2": return [["You keep your hands in your sleeves. Something above you says thank you, or good night."]]
		"caught0":
			var many := dead.size() >= 3
			caught = false
			near = _eased(0.0)
			if many and rng.randf() < 0.65:
				return [["Somebody always shifts their weight."], _drag(dead.back())]
			w = DOOR
			return [["You stand like trees. She passes a hand over your face, finds nothing that needs pruning, and goes down again."]]
		"caught1": return _run()
		"caught2":
			promised = true
			caught = false
			w = DOOR
			near = _eased(-2.0)
			quiet = 3.0
			return [["She looks at you for a long time. “Then mind the little ones,” she says, and the ground closes."]]
		"caught3": return _push()
	return []


func _won(what_: String, ks: Array) -> Array:
	match what_:
		"rows":
			bodies = [ks[0]]
			loot += 4
			return [["The rakes fall across each other. The leaves lie where they are, for once."]]
		"press":
			bodies = [ks[1]]
			loot += 24
			return [["The wheel turns once more by itself. You roll out what you can carry."]]
	return []

func _gift() -> String:
	shears += 2
	return "{n} found the shears and kept them sharp. Two cuts cost you nothing."
