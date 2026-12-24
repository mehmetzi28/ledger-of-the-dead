extends "res://scripts/ending.gd"
## A scene of your own story on screen (docs/design/systems/15-story.md): the night you found the book, what each keeper
## brings back, and what the rival wanted. The book tells it, and it lies until the king's gate. The place is
## scripts/tale_place.gd, which scene is due says L_GameTale. One line at a time, as on the last page.

const Stage = preload("res://scripts/tale_place.gd")

## Scene -> its name and its lines: [the line, what the place does]. "won" and "broke" are two ways to begin, by how the
## keeper was settled; "rend" and "rspare" two ways to end, by what became of the rival.
const TALES := {
	"open": {"t": "The drowned chapel", "beats": [
		["You found the book in a drowned chapel. Nobody sent you. You had nobody who could.", "chapel"],
		["You wrote your name on the first page, and the ink was warm.", "sign"],
		["All over the valley the dead turned over. There was nobody else in the chapel.", "rise"]]},
	"open2": {"t": "The second page", "beats": [
		["You found the book again, in a drowned chapel. It was open at the second page.", "chapel"],
		["You wrote a name on it. You thought it was yours.", "sign"],
		["There was nobody else in the chapel. There never is.", "waiting"]]},
	"m0": {"t": "Wet rope", "won": ["A boy drowned in the tanner's vats. He read the page aloud to pay him his last week's wages.", "here"],
		"broke": ["The Rat King fell with one hand shut. You open the fingers one by one.", "here"], "beats": [
		["A piece of wet rope lies there. Your hands tie a knot in it, all by themselves.", "thing"],
		["A river. A landing. You pull a boat in, every morning, for years.", "morning"],
		["Somebody small is sitting in the bow. The book says you worked alone.", "bow"]]},
	"m1": {"t": "The key", "won": ["Edrik's lord wrote his wife and children back to supper. Then he had himself locked in, so as not to see them eat.", "here"],
		"broke": ["The last key on the Warden's ring fits nothing down there.", "here"], "beats": [
		["It is the key to a boathouse. You know which way it turns.", "thing"],
		["Three passengers, one oar, and a lantern held up in the bow. It was always a little too low.", "evening"],
		["“Higher,” you say, every evening, to somebody the book has left out.", "higher"],
		["The lantern you carry has a dent in it, the size of a small hand.", "dent"]]},
	"m2": {"t": "Three coins", "won": ["A keeper wrote down the name of what sleeps there. He had hoped it was somebody he had lost.", "here"],
		"broke": ["The Knight's fire is out, and the ash is already cold.", "here"], "beats": [
		["Three wet coins lie in it. A crossing costs one.", "thing"],
		["The river stands over the posts. Nobody crosses in this. Somebody with a book under one arm pays three times.", "flood"],
		["There is red ink on their fingers. “One more crossing,” you say, and somebody small picks up the lantern.", "lamp_up"]]},
	"m3": {"t": "Two hands", "won": ["The Bishop only wanted to hear one choirboy again. The boy asked him when he could stop.", "here"],
		"broke": ["The choir is still humming behind you. You know it from somewhere with water.", "here"], "beats": [
		["Somebody hummed it in the bow, so that the dark would know where you were.", "hum"],
		["The boat goes over. You have two hands. One of them has the passenger by the collar.", "over"],
		["There was nobody in the other one. I would have told you.", "nobody"],
		["You have never heard the book say “I” before.", "book"]]},
	"m4": {"t": "A small stone", "won": ["“I hid her from you as long as I could,” says the Mother. “From you, and from your book.”", "here"],
		"broke": ["Where the oldest tree stood, a ring of thorns lets go. There is one small stone inside it.", "here"], "beats": [
		["LINNET, it says, and under that a lantern. Somebody cut it with a boat knife.", "stone"],
		["Do not look at that. It is nobody you know.", "away"],
		["You do not know the name. Your face is wet, and it is not raining.", "wet"]]},
	"m5": {"t": "What you had", "won": ["“Read the first one,” says the king. You have never looked at the first page. You open it.", "here"],
		"broke": ["The king's book lies open at its last page. Yours falls open at the first.", "here"], "beats": [
		["You did not find me. You came three days after the flood, and asked who keeps the names of the drowned.", "came"],
		["You wrote LINNET. I asked what you would give for her. “Anything,” you said.", "sign"],
		["So I took what you had: a sister. She stood up out of the water behind you.", "rise"],
		["And you turned round, and asked her who she was.", "turn"]]},
	"m6": {"t": "Higher", "won": ["It gave back every face it had, and hers was the last. It had never worn it well. It had forgotten that she hums.", "here"],
		"broke": ["It came apart into names. One of them, right at the bottom, is still wet.", "here"], "beats": [
		["She has stood behind you since the first page, in every gate, every night.", "behind"],
		["“You always say higher,” says Linnet. “So I held it higher.”", "speaks"],
		["One page is left. Hers is the first name in the book. Yours can be the last.", "page"]]},
	"red": {"t": "The red book", "beats": [
		["{r}'s red book is yours now. They crossed out every name they ever stole from you.", "red"],
		["They were not stealing your dead. They were looking for one name, to cut it out of me.", "thing"],
		["On its first page: “One crossing, on a flood night. Paid: three coins. Owed: one sister.”", "owed"]],
		"rend": ["You took the pen out of that hand yourself.", "pen"],
		"rspare": ["{r} is at the landing this morning. Neither of you says anything. It helps a little.", "both"]}}
const TUNE := {"open": "town:uneasy", "open2": "town:uneasy", "m0": "town:calm", "m1": "town:calm", "m2": "town:afraid", "m3": "town:afraid", "m4": "town:uneasy", "m5": "town:afraid", "m6": "town:calm", "red": "town:uneasy"}

var which := ""          # a scene to see again; "": the one that waits
var beats: Array = []
var _cutting := false    # between two pictures


func _init(m: Node, scene := "") -> void:
	super._init(m)
	which = scene


func _ready() -> void:
	d = _ask()
	id = d.id
	beats = lines_of(id, d.how, d.end)
	place = Stage.new()
	add_child(place)
	place.raise(d)
	place.show_place(true)
	main.arena.visible = false
	Sound.set_music({"scene": TUNE[id]})
	_ui = Control.new()
	_ui.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	main._ui.add_child(_ui)
	main._ui.move_child(_ui, 0)
	next()


## A scene's lines in order.
static func lines_of(scene: String, how: String, end: String) -> Array:
	var t: Dictionary = TALES[scene]
	return ([t[how]] if how in ["won", "broke"] and t.has(how) else []) + t.beats + ([t[end]] if t.has(end) else [])


func _ask() -> Dictionary:
	return Bridge.call_cmd({"cmd": "night", "do": "tale", "scene": which}).data


func draw() -> void:
	_clear()
	_line(T.call(beats[beat][0]).format({"r": d.rival}))
	_next = next
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 14)
	_foot.add_child(row)
	row.add_child(PadS.keyed(_button("", next), T.call("Go on"), "Space", "X"))
	if beat < beats.size() - 1:
		row.add_child(PadS.keyed(_button("", close), T.call("Skip"), "N"))
	_rise()


func next() -> void:
	if _cutting:
		return
	if beat + 1 >= beats.size():
		close()
		return
	beat += 1
	var what: String = beats[beat][1]
	if beat > 0 and place.cuts(what):   # another place, another year
		_cutting = true
		_ui.visible = false
		await main._fade_veil(1.0, 0.45)
		if not is_inside_tree():   # gone to the title meanwhile
			main._fade_veil(0.0, 0.3)
			return
		place.act(what)
		_ui.visible = true
		_cutting = false
		main._fade_veil(0.0, 0.9)
	else:
		place.act(what)
	draw()


func close() -> void:
	if _cutting:
		return
	_cutting = true
	if which == "":
		Bridge.call_cmd({"cmd": "night", "do": "told", "scene": id})
		main._autosave()
	main._ending_close()


func key(e: InputEventKey) -> bool:
	match e.keycode:
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER: next()
		KEY_N, KEY_ESCAPE: close()
	return true
