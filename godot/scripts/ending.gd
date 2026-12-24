extends Node
## The last page on screen (docs/design/systems/20-last-pages.md): the book asks, you answer, and the answer is played
## out by your own dead and by those you burned. The rules are L_GameLastPage's, the place is scripts/ending_place.gd.
## Kept to one line at a time: the scene says the rest.

const Place = preload("res://scripts/ending_place.gd")
const Gothic = preload("res://scripts/gothic.gd")
const PadS = preload("res://scripts/pad.gd")

const ASK := ["The last page is blank, and the pen is in your hand. You burned nobody to get here.",
	"The last page is blank, and the pen is in your hand. Across the light stand those you burned.",
	"The last page is blank, and the pen is in your hand. Across the light stand those you burned, and they are many."]
## An answer: [what it says, its small print].
const CHOICES := {"closed": ["Close the book", "Write your own name"], "kept": ["Keep writing", "Turn the page"],
	"laid": ["Put it down", "All of you, together"], "ashes": ["Burn the book", "You know how names burn"]}
const FIRST := "Hers is the first name in the book. You write yours under the last one."
## The eight: its name, how it is had, and what is seen: [the line, what the place does].
const ENDS := {
	"home": {"t": "Everyone came home", "how": "Burn nobody, and close the book.", "beats": [
		[FIRST, "write"],
		["One after another they lie down by themselves, like people at the end of a long day.", "lie"],
		["Linnet goes last, because somebody has to hold the light. Then it gets light by itself.", "morning"]]},
	"places": {"t": "The empty places", "how": "Burn a few, and close the book.", "beats": [
		[FIRST, "write"],
		["Those who are left lie down.", "lie"],
		["There is nothing of {list} to lay down. You say the names, and she holds the lantern until it gets light.", "names"]]},
	"house": {"t": "An empty house", "how": "Burn seven or more, and close the book.", "beats": [
		["You write your own name. Those across the light cannot read it. You burned that, too.", "write"],
		["They do not lie down. They come closer, because you are warm.", "closer"],
		["In the morning there is a shut book, and a child beside it who does not know whom she is waiting for.", "found"]]},
	"line": {"t": "The long line", "how": "Burn nobody, and keep writing.", "beats": [
		["You turn the page, and it is not blank any more.", "write"],
		["You do not have to ask. They fall in behind you, as on every other night.", "fall_in"],
		["Linnet goes in front with the lantern. “Higher,” you say.", "up"]]},
	"chair": {"t": "The names you owe", "how": "Burn a few, and keep writing.", "beats": [
		["You turn the page, and it is not blank any more. It says {n}, in your own hand.", "write"],
		["You write until every one of them is on it. Linnet spells the hard ones.", "written"],
		["When you look up, it is only the two of you and the ones who are left.", "alone"]]},
	"seat": {"t": "The seventh seat", "how": "Burn seven or more, and keep writing.", "beats": [
		["The seventh seat has been dusted for you. It fits.", "sit"],
		["Your lantern is hungry again. You look round at who is left.", "hungry"],
		["One night a wet child stands at the door with a light. You ask her who she is.", "waits"]]},
	"laid": {"t": "Put down", "how": "Burn nobody, and ask the Hunger to give them back.", "beats": [
		["You shut the book and hold it out. {n} takes one end, {m} takes the other.", "offer"],
		["Linnet goes ahead into the river with the lantern, and the river lets them.", "river"],
		["“You can let go now,” she says. This time it is right.", "afloat"]]},
	"ashes": {"t": "The brightest night", "how": "Burn seven or more, and then the book.", "beats": [
		["You open the lantern and lay the book in it. You have done this often enough.", "feed"],
		["Every name in it burns, the first one first. She does not take her eyes off you.", "names_burn"],
		["In the valley they come to their windows, and think it is morning.", "brightest"]]}}
## Nobody there to carry it with you.
const ALONE := ["You shut the book and hold it out. There is nobody left to take the other end, so Linnet does.", "The two of you carry it into the river, and the river lets you.",
	"“You can let go now,” she says. This time it is right."]
const MUSIC := {"home": "town:calm", "laid": "town:calm", "line": "town:calm", "places": "town:uneasy", "chair": "town:uneasy", "house": "town:terror", "seat": "town:terror", "ashes": "town:afraid"}

var main: Node
var T: Callable
var place: Place
var d := {}              # what the rules say (L_GameLastPage.scene)
var id := ""             # the ending that plays
var beat := -1
var _ui: Control
var _foot: VBoxContainer
var _keys: Array = []    # what can be pressed, by number
var _next := Callable()  # and by Space
var _sure := ""          # the answer pressed once
var _sure_at := 0        # and when
var _unwritten := false  # the inscription is left for later


func _init(m: Node) -> void:
	main = m
	T = m.T


func _ready() -> void:
	d = _ask()
	place = Place.new()
	add_child(place)
	place.raise(d)
	place.show_place(true)
	main.arena.visible = false
	Sound.set_music({"scene": "g6"})
	Sound.set_ambience({"drips": 0.3, "wind": 0.3})
	_ui = Control.new()
	_ui.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	main._ui.add_child(_ui)
	main._ui.move_child(_ui, 0)
	place.act("ask")
	if d.s != "":   # answered already: only what is still to be written
		id = d.s
		beat = 99
	draw()


func _exit_tree() -> void:
	if is_instance_valid(_ui):
		_ui.queue_free()


func _ask() -> Dictionary:
	var r := Bridge.call_cmd({"cmd": "night", "do": "lastpage"})
	return r.data if r.get("data") is Dictionary else {}


func redraw() -> void:   # in another language
	d = _ask()
	draw()


# ------------------------------------------------------------------ what is so now
func draw() -> void:
	_clear(id != "" and beat >= ENDS[id].beats.size())
	if id == "":
		_draw_ask()
	elif beat < ENDS[id].beats.size():
		_line(_words_of(beat))
		_next = next
		_foot.add_child(PadS.keyed(_button("", next), T.call("Go on"), "Space", "X"))
	else:
		_draw_end()
	_rise()


## Takes the words away and lays the dark at the foot of the picture for the next ones. boxed: they stand on a panel.
func _clear(boxed := false) -> void:
	for c in _ui.get_children():
		_ui.remove_child(c)
		c.queue_free()
	_keys = []
	_next = Callable()
	var shade := TextureRect.new()   # the words stand on the dark at the foot of the picture
	var g := GradientTexture2D.new()
	g.fill_from = Vector2(0, 0)
	g.fill_to = Vector2(0, 1)
	g.gradient = Gradient.new()
	g.gradient.colors = PackedColorArray([Color(0, 0, 0, 0), Color(0, 0, 0, 0.94)])
	shade.texture = g
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shade.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	shade.offset_top = -330
	_ui.add_child(shade)
	_foot = VBoxContainer.new()
	var hold: Container = PanelContainer.new() if boxed else MarginContainer.new()
	hold.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	hold.grow_vertical = Control.GROW_DIRECTION_BEGIN
	hold.grow_horizontal = Control.GROW_DIRECTION_BOTH
	hold.offset_bottom = -26
	hold.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_foot.add_theme_constant_override("separation", 14)
	_foot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(hold)
	hold.add_child(_foot)


func _rise() -> void:
	var hold: Control = _foot.get_parent()
	hold.modulate.a = 0.0
	hold.create_tween().tween_property(hold, "modulate:a", 1.0, 0.05 if main._test_run() or _sure != "" else 0.9)


func _draw_ask() -> void:
	_line(T.call(ASK[0 if d.n <= 0 else (2 if d.offered.has("house") else 1)]))
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 14)
	_foot.add_child(row)
	for x in d.offered:
		var k: String = x if CHOICES.has(x) else ("closed" if x in ["home", "places", "house"] else "kept")
		var cb := func(): answer(x)
		row.add_child(_choice(_keys.size() + 1, T.call("Press again") if _sure == x else T.call(CHOICES[k][0]), T.call(CHOICES[k][1]), cb, _sure == x))
		_keys.append(cb)
	_foot.add_child(PadS.keyed(_button("", later), T.call("Not yet"), "N"))


func _draw_end() -> void:
	var h := Gothic.heading(T.call(ENDS[id].t), Gothic.TITLE, Gothic.GOLD)
	h.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_foot.add_child(h)
	if d.insc.is_empty() or _unwritten:
		_foot.add_child(_seals())
		var had := had_()
		var left := ENDS.keys().filter(func(k): return not had.has(k))
		if left.is_empty():
			_note(T.call("You have seen every last page."))
		else:   # the nearest other way: the one after this
			var i := ENDS.keys().find(id)
			left.sort_custom(func(a, b): return posmod(ENDS.keys().find(a) - i, 8) < posmod(ENDS.keys().find(b) - i, 8))
			_note(T.call("Another last page:") + " " + T.call(ENDS[left[0]].how))
		_next = close
		_foot.add_child(PadS.keyed(_button("", close), T.call("Close the Ledger"), "Space", "X"))
		return
	_note(T.call("Write one inscription. It stays in the Ledger for every cycle to come."))
	var row := HFlowContainer.new()
	row.alignment = FlowContainer.ALIGNMENT_CENTER
	row.custom_minimum_size.x = 1000
	row.add_theme_constant_override("h_separation", 12)
	row.add_theme_constant_override("v_separation", 12)
	_foot.add_child(row)
	for x in d.insc:
		var cb := func(): inscribe(x.id)
		row.add_child(_choice(_keys.size() + 1, T.call(x.n), T.call(x.d), cb))
		_keys.append(cb)
	_foot.add_child(PadS.keyed(_button("", unwritten), T.call("Not yet"), "N"))


## Every ending this player has had, in any game.
func had_() -> Array:
	var out: Array = d.seen.duplicate()
	for k in main._settings().get("ends", []):
		if ENDS.has(k) and not out.has(k):
			out.append(k)
	return out


## The line, with the names it speaks of.
func _words_of(i: int) -> String:
	if id == "laid" and d.army.size() < 2:
		return T.call(ALONE[i])
	var s: String = T.call(ENDS[id].beats[i][0])
	var names := []
	for x in d.who:
		var n: String = T.call(x.n) if x.n in preload("res://scripts/night_rules.gd").NAMELESS else x.n
		if not names.has(n):
			names.append(n)
	return s.format({"list": ", ".join(names.slice(-6)), "n": d.army[0].n if id == "laid" else (names.back() if not names.is_empty() else ""),
		"m": d.army[1].n if d.army.size() > 1 else ""})


# ------------------------------------------------------------------ small parts
func _line(txt: String) -> void:
	var l := Label.new()
	l.text = txt
	l.add_theme_font_size_override("font_size", Gothic.TITLE)
	l.add_theme_color_override("font_color", Gothic.BONE)
	l.add_theme_constant_override("outline_size", 8)
	l.custom_minimum_size.x = 1180
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_foot.add_child(l)


func _note(txt: String) -> void:
	var l := Label.new()
	l.text = txt
	l.add_theme_font_size_override("font_size", Gothic.TEXT)
	l.add_theme_color_override("font_color", Gothic.DIM)
	l.add_theme_constant_override("outline_size", 5)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_foot.add_child(l)


func _button(txt: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = txt
	b.focus_mode = Control.FOCUS_NONE
	b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	b.pressed.connect(cb)
	return b


func _choice(n: int, head: String, sub: String, cb: Callable, hot := false) -> Button:
	var b := _button("", cb)
	b.custom_minimum_size = Vector2(300, 78)
	var v := VBoxContainer.new()
	v.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_theme_constant_override("separation", 2)
	b.add_child(v)
	for x in [["%d   %s" % [n, head], Gothic.HEAD, Color("e08a78") if hot else Gothic.GOLD], [sub, Gothic.TEXT, Gothic.BONE]]:
		var l := Label.new()
		l.text = x[0]
		l.add_theme_font_size_override("font_size", x[1])
		l.add_theme_color_override("font_color", x[2])
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(l)
		b.custom_minimum_size.x = maxf(b.custom_minimum_size.x, l.get_minimum_size().x + 40)
	return b


## The eight as wax seals: red ones you have seen, this one in gold, the others empty.
func _seals() -> Control:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 10)
	var had := had_()
	for k in ENDS:
		var c := Control.new()
		c.custom_minimum_size = Vector2(34, 34)
		c.tooltip_text = Gothic.wrap_tip(T.call(ENDS[k].t) if had.has(k) else T.call(ENDS[k].how))
		c.draw.connect(func():
			var m := Vector2(17, 17)
			if not had.has(k):
				c.draw_arc(m, 12, 0, TAU, 28, Color("8b8172"), 1.5, true)
				return
			for i in 9:   # wax runs over its edge
				c.draw_circle(m + Vector2.from_angle(i * TAU / 9.0) * 10.5, 4.6 + (i * 7 % 3) * 0.6, Gothic.CRIMSON)
			c.draw_circle(m, 12, Gothic.CRIMSON)
			c.draw_arc(m, 8.5, 0, TAU, 24, Gothic.GOLD if k == id else Gothic.BLOOD, 2.0, true)
			if k == id:
				c.draw_circle(m, 3.0, Gothic.GOLD))
		row.add_child(c)
	return row


# ------------------------------------------------------------------ the presses
func answer(x: String) -> void:
	if id != "":
		return
	if _sure != x:   # it is asked once a cycle: the first press only asks
		Sound.play("click")
		_sure = x
		_sure_at = Time.get_ticks_msec()
		draw()
		return
	if Time.get_ticks_msec() - _sure_at < Gothic.TWICE and not main._test_run():
		return
	var r := Bridge.call_cmd({"cmd": "night", "do": "lastword", "page": x})
	if not (r.get("data") is Dictionary and r.data.get("ok", false)):
		return
	_sure = ""
	main.state = r.get("state", main.state)
	main._autosave()
	var had: Array = main._settings().get("ends", [])
	if not had.has(x):
		main._save_setting("ends", had + [x])
	d = _ask()
	id = x
	Sound.set_music({"scene": MUSIC[x]})
	next()


func next() -> void:
	if id == "" or beat >= ENDS[id].beats.size():
		return
	beat += 1
	if beat < ENDS[id].beats.size():
		place.act(ENDS[id].beats[beat][1])
		_hear(ENDS[id].beats[beat][1])
	draw()


func _hear(what: String) -> void:
	match what:
		"waits": Sound.play("reads")
		"hungry", "closer": Sound.play("ember")
		"offer", "found": Sound.play("click")


func inscribe(k: String) -> void:
	Bridge.press("inscribe", k)
	Sound.play("carve")
	d = _ask()
	main._autosave()
	draw()


func unwritten() -> void:
	_unwritten = true
	draw()


func later() -> void:
	if id == "":
		Bridge.press("lplater")
		main._ending_close()


func close() -> void:
	main._ending_close()


## Keys: true when used.
func key(e: InputEventKey) -> bool:
	var n: int = main._digit(e)
	if n > 0:
		if n <= _keys.size():
			_keys[n - 1].call()
		return true
	match e.keycode:
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER:
			if _next.is_valid():
				_next.call()
		KEY_N:
			if id == "": later()
			elif not d.insc.is_empty() and beat >= ENDS[id].beats.size(): unwritten()
	return true
