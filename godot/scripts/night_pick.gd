extends Control
## Who goes tonight: up to four of your army for a night in a gate (scripts/night.gd), over the page you were on.
## Shows each one's face, strength, what it can do below and whose friend it is; says who still waits down there.

const Gothic = preload("res://scripts/gothic.gd")
const Rules = preload("res://scripts/night_rules.gd")
const Signs = preload("res://scripts/night_signs.gd")
const Sides = preload("res://scripts/night_sides.gd")
const PadS = preload("res://scripts/pad.gd")
const COLS := 5
const BIG := 56.0         # a thing on the shelf, and where the window is low
const SMALL := 44.0

var main: Node
var gate := 0
var T: Callable
var _d := {}
var _key := ""            # the held room you begin in, or the stair
var _picked: Array = []   # uids, in the order they were picked
var _tiles := {}          # uid -> its button
var _pack: Array = []     # what goes down with them, in the order it was picked
var _things := {}         # its key -> its button
var _plates: Array = []   # every plate on the shelf, to make them smaller
var _told: Label          # what the thing under the pointer does
var _go: Button
var _count: Label


func _init(m: Node, g: int) -> void:
	main = m
	gate = g
	T = m.T
	set_anchors_preset(Control.PRESET_FULL_RECT)


func _ready() -> void:
	_d = Bridge.call_cmd({"cmd": "night", "do": "roster", "gate": gate}).data
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.7)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(func(e): if e is InputEventMouseButton and e.pressed: close())
	add_child(dim)
	var mid := CenterContainer.new()
	mid.set_anchors_preset(Control.PRESET_FULL_RECT)
	mid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(mid)
	var p := PanelContainer.new()
	mid.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	p.add_child(v)
	var head := HBoxContainer.new()
	v.add_child(head)
	var h := Gothic.heading(T.call("Who goes tonight?"), Gothic.TITLE, Gothic.GOLD)
	h.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(h)
	_count = _words("", Gothic.HEAD, Gothic.GOLD)
	head.add_child(_count)
	v.add_child(_para(T.call("One light for all of you: the fewer you are, the further it goes. The night ends the day.")))
	if not _d.below.is_empty():
		v.add_child(_para(T.call("Still down there: {list}. Find them.").format({"list": ", ".join(_d.below.map(func(n): return nick(T, n)))}), Color("e08a78")))
	if _d.race.n != "":
		v.add_child(_rival(_d.race))
	var sc := ScrollContainer.new()
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.custom_minimum_size = Vector2(COLS * 158 + 12, 158.0 * clampi(ceili(_d.who.size() / float(COLS)), 1, 2) + 8)
	v.add_child(sc)
	var g := GridContainer.new()
	g.columns = COLS
	sc.add_child(g)
	for m in _d.who:
		g.add_child(_tile(m))
	if _d.who.is_empty():
		g.add_child(_para(T.call("Your army is empty. Raise someone, or bring them from the Reserve.")))
	if not _d.holds.is_empty():
		v.add_child(_starts())
	v.add_child(_shelf())
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.alignment = BoxContainer.ALIGNMENT_END
	v.add_child(row)
	row.add_child(PadS.keyed(_button("", close), T.call("Not tonight"), "Esc", "B"))
	_go = PadS.keyed(_button("", go), T.call("Go down"), "Space", "X")
	_go.custom_minimum_size = Vector2(200, 46)
	_go.add_theme_font_size_override("font_size", Gothic.NAME)
	row.add_child(_go)
	for m in _d.who.slice(0, int(_d.most)):   # the strongest are picked to begin with
		_picked.append(m.uid)
	_mark()
	var full := sc.custom_minimum_size.y
	var small := [false]
	var fit := func():   # a low window or large text: smaller plates and gaps first, then the army gives up height and scrolls, so the buttons stay on the screen
		var rest := p.get_combined_minimum_size().y - sc.custom_minimum_size.y
		var saves := (BIG - SMALL) * 2.0 + 4.0 * (v.get_child_count() - 1)
		var low: bool = size.y - 16.0 - rest - (saves if small[0] else 0.0) < minf(full, 166.0)
		if low != small[0]:
			small[0] = low
			v.add_theme_constant_override("separation", 8 if low else 12)
			for b in _plates:
				b.custom_minimum_size = Vector2(BIG, SMALL if low else BIG)
			rest = p.get_combined_minimum_size().y - sc.custom_minimum_size.y
		sc.custom_minimum_size.y = clampf(size.y - 16.0 - rest, 110.0, full)
	p.minimum_size_changed.connect(fit)
	resized.connect(fit)
	fit.call()


## The rival's face, whether they are down there tonight, and where you last saw a sign of them.
func _rival(r: Dictionary) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	var t := TextureRect.new()
	t.texture = picture("Rival Necromancer")
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.custom_minimum_size = Vector2(52, 52)
	t.modulate = Color.WHITE if r.tonight != "" else Color(0.5, 0.48, 0.46)
	h.add_child(t)
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 2)
	h.add_child(v)
	if r.tonight != "":
		v.add_child(_words(T.call("{n} goes down tonight as well.").format({"n": r.n}), Gothic.TEXT, Color("e08a78")))
	if r.at != "":
		var rules: RefCounted = main.NightS.GATES[gate][0].new()
		v.add_child(_words(T.call("Last sign of {n}: {room}, day {d}").format({"n": r.n, "room": T.call(rules.names[r.at]), "d": int(r.day)}), Gothic.TEXT, Gothic.DIM))
	return h


func _words(txt: String, px: int, c: Color) -> Label:
	var l := Label.new()
	l.text = txt
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", c)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _para(txt: String, c := Gothic.DIM) -> Label:
	var l := _words(txt, Gothic.TEXT, c)
	l.custom_minimum_size.x = COLS * 158
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


func _button(txt: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = txt
	b.focus_mode = Control.FOCUS_NONE
	b.pressed.connect(cb)
	return b


## What you can carry down, as pictures, in two rows: what the gates' own runs bring, with your god and what a held room
## has ready, which come by themselves; then one thing from every activity of the day. Those you have not got are dark,
## and say who gives them.
func _shelf() -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	var rows := []
	for k in 2:
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 5)
		v.add_child(h)
		rows.append(h)
	var word := _words(T.call("Tonight"), Gothic.NAME, Gothic.GOLD)
	word.custom_minimum_size.x = 3 * BIG + 2 * 5   # the plates stand under one another
	word.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rows[0].add_child(word)
	var pack: Array = _d.pack
	if L_GamePacing.held("town"):   # the first nights: nothing that gives them is open yet, so only what you have
		pack = pack.filter(func(x): return x.have > 0)
	for x in pack:
		var b := _button("", func(): _put(x.k))
		b.custom_minimum_size = Vector2(BIG, BIG)
		b.tooltip_text = Gothic.wrap_tip(T.call(x.n) + ". " + T.call(x.s) + "\n" + T.call(x.from))
		b.mouse_entered.connect(func(): _tell(x))
		b.draw.connect(func():
			Signs.draw(b, x.k, b.size / 2.0, 17.0, Gothic.GOLD if x.have > 0 else Color("5a5046"))
			if _pack.has(x.k):
				b.draw_rect(Rect2(Vector2(2, 2), b.size - Vector2(4, 4)), Gothic.GOLD, false, 3.0)
			if x.have > 1:
				b.draw_string(Gothic.strong_font(), Vector2(40, b.size.y - 5), str(int(x.have)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, Gothic.BONE))
		_things[x.k] = b
		_plates.append(b)
		rows[0 if L_GamePack.SUPPLY.has(x.k) else 1].add_child(b)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rows[0].add_child(gap)
	if _d.god != "":
		rows[0].add_child(_comes(_d.god, T.call(L_GamePack.GODS[_d.god].n) + ": " + T.call(L_GamePack.GODS[_d.god].s)))
	if _d.gift != "":
		rows[0].add_child(_comes("stair", T.call("{n} has something ready for you.").format({"n": _d.gift})))
	rows[0].visible = rows[0].get_child_count() > 2
	rows[1].visible = rows[1].get_child_count() > 0
	v.visible = rows[0].visible or rows[1].visible
	_told = _para("")
	v.add_child(_told)
	_tell({})
	return v


## What goes down with you without being asked: its sign in a ring, and no plate to press.
func _comes(k: String, line: String) -> Button:
	var b := _button("", func(): _told.text = line)
	b.custom_minimum_size = Vector2(BIG, BIG)
	b.mouse_default_cursor_shape = Control.CURSOR_ARROW
	b.tooltip_text = Gothic.wrap_tip(line)
	b.mouse_entered.connect(func(): _told.text = line)
	for st in ["normal", "hover", "pressed"]:
		b.add_theme_stylebox_override(st, StyleBoxEmpty.new())
	b.draw.connect(func():
		var r := minf(b.size.x, b.size.y) / 2.0 - 1.0
		b.draw_circle(b.size / 2.0, r, Color("0d0a08"))
		b.draw_arc(b.size / 2.0, r, 0, TAU, 40, Gothic.GOLD if b.is_hovered() else Gothic.GOLD.darkened(0.35), 2.0, true)
		Signs.draw(b, k, b.size / 2.0, r * 0.58, Gothic.GOLD))
	_plates.append(b)
	return b


func _tell(x: Dictionary) -> void:
	if x.is_empty():
		_told.text = T.call("Carry up to three things down. The night uses them up.")
	else:
		_told.text = T.call(x.n) + ": " + T.call(x.s if x.have > 0 else x.from)
		var room = Sides.KINDS.find_key(x.k)
		if x.have > 0 and room != null and (gate > 0 or _d.n > 0.0):   # the first night of all has no side rooms
			_told.text += " " + T.call("Down there tonight: {room}.").format({"room": T.call(Sides.NAMES[room])})


func _put(k: String) -> void:
	var x: Dictionary = _d.pack.filter(func(y): return y.k == k)[0]
	_tell(x)
	if _pack.has(k):
		_pack.erase(k)
		while _picked.size() > _most():   # the fifth stays home again
			_picked.pop_back()
	elif x.have > 0 and _pack.size() < int(_d.slots):
		_pack.append(k)
	else:
		return
	Sound.play("click")
	_mark()


func _most() -> int:
	return int(_d.most) + (1 if _pack.has("earth") else 0)


## Where to begin: the way in, or a room one of yours holds.
func _starts() -> Control:
	var rules: RefCounted = main.NightS.GATES[gate][0].new()
	var h := HFlowContainer.new()   # with many rooms held, a second line
	h.add_theme_constant_override("h_separation", 8)
	h.add_child(_words(T.call("Begin at"), Gothic.TEXT, Gothic.DIM))
	var all := ButtonGroup.new()
	for x in [{"key": "", "n": ""}] + _d.holds:
		var b := _button(T.call(rules.names[rules.ends[0] if x.key == "" else x.key]) + ("" if x.n == "" else "  ·  " + nick(T, x.n)), func(): _key = x.key)
		b.toggle_mode = true
		b.button_group = all
		b.button_pressed = x.key == ""
		h.add_child(b)
	return h


func _tile(m: Dictionary) -> Button:
	var b := _button("", func(): _pick(m.uid))
	b.custom_minimum_size = Vector2(154, 154)
	b.tooltip_text = Gothic.wrap_tip("%s. %s%s" % [m.kind, T.call(m.can), "" if m.pal == "" else "\n" + T.call("Friend: {n}").format({"n": m.pal})])
	var t := TextureRect.new()
	t.texture = picture(m.k)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.position = Vector2(34, 6)
	t.size = Vector2(86, 86)
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(t)
	for l in [[nick(T, m.n), 92, Gothic.TEXT, Gothic.BONE], [T.call("Lv %d" % int(m.lvl)) if m.epi == "" else T.call(m.epi), 112, Gothic.NOTE, Gothic.DIM], [T.call({"speak": "Speaks", "dig": "Digs", "bless": "Blesses", "hear": "Hears"}[m.does]), 130, Gothic.NOTE, Gothic.GOLD]]:
		var w := _words(l[0], l[2], l[3])
		w.position = Vector2(4, l[1])
		w.size = Vector2(146, 20)
		w.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		w.clip_text = true
		w.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		b.add_child(w)
	var can := Signs.sign_of(m.does, 22, Gothic.GOLD)
	can.position = Vector2(10, 10)
	can.size = Vector2(22, 22)
	b.add_child(can)
	b.draw.connect(func():
		if _picked.has(m.uid):
			b.draw_rect(Rect2(Vector2(2, 2), b.size - Vector2(4, 4)), Gothic.GOLD, false, 3.0))
	_tiles[m.uid] = b
	return b


static func nick(t: Callable, n: String) -> String:
	return t.call(n) if n in Rules.NAMELESS else n


## A kind's picture; one that has none is a plain skeleton.
static func picture(k: String) -> Texture2D:
	var p := "res://art/pics/%s.png" % k
	return load(p if ResourceLoader.exists(p) else "res://art/pics/Skeleton Guard.png")


func _pick(uid) -> void:
	Sound.play("click")
	if _picked.has(uid):
		_picked.erase(uid)
	elif _picked.size() < _most():
		_picked.append(uid)
	_mark()


func _mark() -> void:
	_count.text = "%d / %d" % [_picked.size(), _most()]
	_go.disabled = _picked.is_empty()
	for u in _tiles:
		_tiles[u].queue_redraw()
	for k in _things:
		_things[k].queue_redraw()
	for u in _tiles:
		_tiles[u].modulate = Color.WHITE if _picked.has(u) else Color(0.81, 0.79, 0.77)


func close() -> void:
	queue_free()


func go() -> void:
	if _picked.is_empty() or main.busy:
		return
	queue_free()
	main._night_go(gate, _picked, _key, _pack)


func _input(e: InputEvent) -> void:
	if not (e is InputEventKey and e.pressed and not e.echo) or e.keycode == KEY_F11:
		return
	var d: int = main._digit(e)
	get_viewport().set_input_as_handled()
	if e.keycode == KEY_ESCAPE:
		close()
	elif e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
		go()
	elif d > 0 and d <= _d.who.size():
		_pick(_d.who[d - 1].uid)
