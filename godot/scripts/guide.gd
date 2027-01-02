## R105: the first hour's guide on screen. The rules pick one card (state.guide.card, see game/game_guide.gd): the
## welcome on a fresh game, a tip, or the next first step. This draws it over the field, between the side panels, and
## rings the button it points at (each button wears its press as meta "ak", "a:k", set by main.tag_ak()).
## R118: a card is a strip of signs, a title and one line; its full text shows on hover of the "?", or when that is chosen
## by key (H goes to the card, the arrows along it).
extends Control

const Gothic = preload("res://scripts/gothic.gd")
const Hud = preload("res://scripts/hud.gd")
const Figure = preload("res://scripts/figure.gd")
const NightSigns = preload("res://scripts/night_signs.gd")
const TurnsHud = preload("res://scripts/turns_hud.gd")
const WIDE := 310.0
const SIGN := 40.0   # a sign of the strip

var main
var _card: PanelContainer
var _veil: ColorRect
var _intro: PanelContainer
var _ring: Control
var _key := ""   # the card shown, to know when it changes
var _id := ""   # its kind and id alone: the same card with new words or numbers does not fade in again
var _point: Array = []
var _target: Control
var _scrolled: Control   # a target already scrolled into view once (the reader may scroll away again)
var _scan := 0.0
var _t := 0.0
var shown := ""
var _mode := ""   # for the smoke test: "intro", "tip:<id>", "step:<i>" or ""
var _held: Array = []   # R117: [g, mode] of a new card that waits until the dead are up (arena.raising())


func _init(m) -> void:
	main = m
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(_center_intro)
	_ring = Control.new()
	_ring.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ring.draw.connect(_draw_ring)
	add_child(_ring)


## Shows the rules' card (or none) for this mode; called after every redraw of the screen.
func show_card(g: Dictionary, mode: String) -> void:
	var c: Dictionary = g.get("card", {}) if g.get("card") is Dictionary else {}
	fresh = g.get("fresh", []) if g.get("fresh") is Array else []
	var id := "%s|%s" % [c.get("kind", ""), c.get("id", "")]
	var key := "%s|%s|%s|%s" % [id, c.get("t", ""), c.get("done", ""), c.get("m", "")]   # its words and count too, so they stay true
	_point = c.get("point", []) if c.get("point") is Array else []
	_mode = mode
	_held = []
	if not c.is_empty() and id != _id and main.arena.raising():
		_held = [g, mode]
		_point = []
		_key = ""
		_id = ""
		shown = ""
		_drop()
		return
	if key == _key and (_card != null or _intro != null):
		_place(mode)
		return
	var same := id == _id and _card != null
	_key = key
	_id = id
	if not same:
		_target = null
		_scrolled = null
		_ring.queue_redraw()   # or the last card's ring stays painted where it was
	_scan = 0.0
	_drop()
	shown = ""
	if c.is_empty():
		return
	if str(c.get("kind")) == "intro":
		shown = "intro"
		_show_intro(c)
		return
	shown = ("step:" if str(c.get("kind")) == "step" else "tip:") + str(c.get("id", ""))
	_card = _make_card(c)
	add_child(_card)
	_card.minimum_size_changed.connect(_card.reset_size, CONNECT_DEFERRED)   # wrapped words settle a frame late: a card made wider kept its narrow height, an empty box over the town
	move_child(_ring, get_child_count() - 1)
	_mode = mode
	_place(mode)
	_place.call_deferred(mode)   # again once the panels have their places for this screen
	if same:
		return
	_card.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(_card, "modulate:a", 1.0, 0.25)


func _drop() -> void:
	for n in [_card, _intro, _veil]:
		if n != null and is_instance_valid(n):
			n.queue_free()
	_card = null
	_intro = null
	_veil = null


## True when this state shows a card over the field (the welcome lies over everything and needs no room).
static func wants_room(st: Dictionary) -> bool:
	var g = st.get("guide")
	var c = g.get("card") if g is Dictionary else null
	return c is Dictionary and not c.is_empty() and str(c.get("kind")) != "intro"


## Over the field: between the rail (or the screen's edge) and the sheet or the fight's log, under the top bar.
func _place(mode: String) -> void:
	if _card == null:
		return
	var vw := get_viewport_rect().size.x
	var left := 12.0
	if main._rail_panel.visible:
		left = main._rail_panel.get_global_rect().end.x
	var right := vw - 12.0
	if mode == "battle" and main._log_panel.visible:
		right = main._log_panel.global_position.x
	elif main._sheet.visible:
		right = main._sheet.global_position.x
	var w := clampf(right - left - 40.0, 260.0, WIDE)
	var at := Vector2(roundf((left + right) * 0.5 - w * 0.5), 62.0)
	if mode == "battle":   # R115: the field is the whole window: the card keeps to its corner, clear of the fighters
		at = Vector2(12.0, 12.0)
		var room := _before_turns() - 24.0
		w = clampf(room, 260.0, WIDE)
		if w > room:   # a long row of faces: under it
			at.y = main._turns.under() + 8.0
	elif mode == "raise":   # a won room: beside the line of your own where there is room, never over their heads
		var room := _line_left() - left - 12.0
		if room >= 190.0:
			w = minf(room, WIDE)
			at.x = left
		else:   # the view is turned, or the line is long
			w = minf(w, 260.0)
			at = _least_over(left, right, w, at)
	_card.custom_minimum_size.x = w
	_card.size = Vector2(w, 0)   # the height its words need at this width (not what they asked for while it was narrow)
	_card.position = at


## Of the field's corners and the middles between them, the first where the card covers none of yours, or else the fewest.
func _least_over(left: float, right: float, w: float, at: Vector2) -> Vector2:
	_card.custom_minimum_size.x = w
	var h := _card.get_combined_minimum_size().y
	var low := get_viewport_rect().size.y - h - 12.0
	var yours: Array = main.arena.figures.values().filter(func(f): return f.side == "ally" and f.is_visible_in_tree() and not f.down).map(func(f): return main._pad._rect3(f, f._height))
	var hero: Control = main._hero_box.get_parent()
	var least := INF
	for y: float in [62.0, low]:
		for x: float in [left, roundf((left + right - w) * 0.5), right - w - 12.0]:
			var box := Rect2(x, y, w, h)
			if hero.is_visible_in_tree() and box.intersects(hero.get_global_rect()):
				continue
			var n := float(yours.filter(func(r): return r.intersects(box)).size())
			if n < least:
				least = n
				at = box.position
	return at


## Where your own line begins on the screen: the leftmost of those who stand there.
func _line_left() -> float:
	var out := get_viewport_rect().size.x
	for f in main.arena.figures.values():
		if f.side == "ally" and f.is_visible_in_tree() and not f.down:
			out = minf(out, main._pad._rect3(f, f._height).position.x)
	return out


## Where the faces of the round begin, with the heads of those who wait before them (the whole width without them).
func _before_turns() -> float:
	var t = main._turns
	if not t.on():
		return get_viewport_rect().size.x
	var n: int = maxi(t._view.get("order", []).size(), 1)
	return (t.size.x - t.BIG - (n - 1) * (t.SMALL + t.GAP)) / 2.0 - 17.0 * mini(main.state.get("behind", []).size(), 6)


## The bottom of the card on show (0 if none): a banner over the field goes below it, not over its buttons.
func card_bottom() -> float:
	if _card == null or not is_instance_valid(_card) or not _card.visible:
		return 0.0
	if _mode == "battle" and get_viewport_rect().size.x >= 1300.0:
		return 0.0   # R115: in a fight it stands in the corner, beside the banner
	return _card.position.y + _card.size.y


func _make_card(c: Dictionary) -> PanelContainer:
	var step := str(c.get("kind")) == "step"
	var scr = main._page.screens
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", Gothic.card(Gothic.GOLD.darkened(0.25), 5, Color("15100c"), Gothic.GOLD))
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 4)
	p.add_child(col)
	var kick: String = main.T("Guide")
	if step:
		kick = main.T("First steps") + "  ·  %d/%d" % [int(c.get("done", 0)), int(c.get("n", 0))]
	elif bool(c.get("sys", false)):
		kick = main.T("Something new opens")
	col.add_child(scr._label(kick, Gothic.GOLD.darkened(0.1), Gothic.NOTE, null, false))
	col.add_child(_strip(c.get("pics", [])))
	col.add_child(scr._label(str(c.get("t", "")), Color("f0dfb8"), Gothic.HEAD, Gothic.heading_font()))
	var full := str(c.get("m", ""))
	if main.PadS.on:   # the keys in brackets are the keyboard's
		full = RegEx.create_from_string(" \\([1-9QWR]\\)").sub(full, "", true)
	var short := str(c.get("s", full))
	var words: Label = scr._label(short, Gothic.BONE.darkened(0.05))
	col.add_child(words)
	var ink := words.get_theme_color("font_color")
	var done := _small(main.T("Later") if step else main.T("Got it"), func():
		if step: main._press("gstep", str(int(c.get("i", 0))))
		else: main._press("tip", str(c.get("id", ""))))
	main.PadS.keyed(done, done.text, "H")
	col.add_child(done)   # the first button of the card in the tree: a controller's B presses it (pad.gd tip_btn())
	var corner := HBoxContainer.new()
	corner.size_flags_horizontal = Control.SIZE_SHRINK_END
	corner.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	corner.add_theme_constant_override("separation", 4)
	p.add_child(corner)
	var cx := str(c.get("cx", ""))
	var ask := _seal_btn("?", Gothic.wrap_tip(full) + ("" if cx == "" else "\n\n" + main.T("Read more in the Codex")))
	ask.pressed.connect(func():
		if cx != "": main._press("cxgo", cx)
		elif not ask.has_focus(): words.text = full if words.text == short else short)
	ask.focus_entered.connect(func(): words.text = full)   # keys have no hover
	ask.focus_exited.connect(func(): words.text = short)
	corner.add_child(ask)
	var stop := _seal_btn("x", main.T("Stop showing tips"))
	var wait := Timer.new()
	wait.one_shot = true
	stop.add_child(wait)
	var calm := func():
		if stop.has_meta("sure"):
			stop.remove_meta("sure")
			words.text = short
			words.add_theme_color_override("font_color", ink)
	stop.pressed.connect(func():
		if not stop.has_meta("sure"):   # it reads as "close" and stops every tip: the first press only asks
			stop.set_meta("sure", Time.get_ticks_msec())
			words.text = main.T("No more tips? Press again.")
			words.add_theme_color_override("font_color", Gothic.readable(Gothic.BLOOD))
			wait.start(5.0)
		elif Time.get_ticks_msec() - int(stop.get_meta("sure")) >= Gothic.TWICE:
			main._press("tipsoff"))
	for sg in [wait.timeout, stop.mouse_exited, stop.focus_exited]: sg.connect(calm)
	corner.add_child(stop)
	return p


func _small(txt: String, cb: Callable) -> Button:
	var b: Button = main._button(txt, cb)
	b.add_theme_font_size_override("font_size", Gothic.NOTE)
	b.add_theme_color_override("font_color", Color("f3d98a"))
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	return b


## "?" or "x" as a small seal in the card's corner. Keys reach it only through H: a click must not leave the arrows to it.
func _seal_btn(k: String, tip: String) -> Button:
	var b: Button = main._button("", func(): pass, true)
	b.tooltip_text = tip
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(28, 28)
	for st in ["normal", "hover", "pressed", "focus"]:
		b.add_theme_stylebox_override(st, StyleBoxEmpty.new())
	b.draw.connect(func():
		var m := b.size * 0.5
		var lit := b.is_hovered() or b.has_focus()
		var ink := Gothic.GOLD.lightened(0.3) if lit else (Gothic.GOLD if k == "?" else Gothic.DIM)
		b.draw_circle(m, 12.0, Color("2a1f15") if lit else Color("0f0b08"))
		b.draw_arc(m, 12.0, 0, TAU, 28, ink.darkened(0.25), 2.0 if lit else 1.5, true)
		if k == "x":
			for s in [-1.0, 1.0]:
				b.draw_line(m + Vector2(-4, -4 * s), m + Vector2(4, 4 * s), ink, 2.0, true)
		else:
			b.draw_string(Gothic.heading_font(), m + Vector2(-12, 6), k, HORIZONTAL_ALIGNMENT_CENTER, 24, Gothic.TEXT, ink))
	return b


## H: to the card's first button, and once there it presses it.
func _unhandled_key_input(e: InputEvent) -> void:
	var f := get_viewport().gui_get_focus_owner()
	if e is InputEventKey and e.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and f != null and is_ancestor_of(f):
		get_viewport().set_input_as_handled()   # the chosen button has had it: it must not press the page's own as well
		return
	if not (e is InputEventKey) or not e.pressed or e.echo or e.keycode != KEY_H or e.ctrl_pressed or e.alt_pressed or e.meta_pressed:
		return
	if _card == null or not _card.is_visible_in_tree() or main._opts_layer != null or main.busy:
		return
	var bs := _card.find_children("*", "Button", true, false)
	get_viewport().set_input_as_handled()
	if bs[0].has_focus():
		bs[0].pressed.emit()
		return
	for i in bs.size():   # the arrows and Tab go round the card, not off into the page
		var on: NodePath = bs[(i + 1) % bs.size()].get_path()
		var back: NodePath = bs[i - 1].get_path()
		bs[i].focus_mode = Control.FOCUS_ALL
		bs[i].focus_next = on
		bs[i].focus_neighbor_right = on
		bs[i].focus_neighbor_top = on
		bs[i].focus_previous = back
		bs[i].focus_neighbor_left = back
		bs[i].focus_neighbor_bottom = back
	bs[0].grab_focus()


# ---------- the strip of signs (what each entry means: game_guide.gd, over CARDS)
func _strip(pics: Array) -> Control:
	var row := HFlowContainer.new()   # a narrow card takes them in two lines
	row.add_theme_constant_override("h_separation", 6)
	row.add_theme_constant_override("v_separation", 4)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for e in pics:
		var g := Control.new()
		g.custom_minimum_size = Vector2(SIGN if e is Array else (0.0 if e == "," else 22.0), SIGN)
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if e is Array: Gothic.hint(g, L_UiSigns.picture(str(e[0]), str(e[1])))
		else: g.set_meta("deco", true)
		if e is Array: g.draw.connect(func(): _draw_sign(g, str(e[0]), str(e[1])))
		else: g.draw.connect(func(): _draw_joint(g, str(e)))
		row.add_child(g)
	return row


func _draw_joint(ci: Control, k: String) -> void:
	var m := ci.size * 0.5
	var c := Gothic.GOLD.darkened(0.1)
	if k != ",":
		ci.draw_line(m + Vector2(-8, 0), m + Vector2(8, 0), c, 2.5)
	if k == "+":
		ci.draw_line(m + Vector2(0, -8), m + Vector2(0, 8), c, 2.5)
	elif k == "->":
		ci.draw_colored_polygon(PackedVector2Array([m + Vector2(11, 0), m + Vector2(3, -6), m + Vector2(3, 6)]), c)


const PAD_KEY := {"1": "X", "2": "X", "W": "B"}   # "1" is only ever said of your own bar; the others of a minion's

func _draw_sign(ci: Control, kind: String, k: String) -> void:
	var m := ci.size * 0.5
	var r := 13.0
	if kind == "key":
		if main.PadS.on:
			ci.draw_set_transform(m, 0.0, Vector2(1.4, 1.4))
			main.PadS.draw_sign(ci, PAD_KEY.get(k, k), Vector2.ZERO)
			ci.draw_set_transform(Vector2.ZERO)
		else:   # a worn key of bone, its front edge below it
			var cap := StyleBoxFlat.new()
			cap.set_corner_radius_all(5)
			cap.bg_color = Color("6b5f4b")
			ci.draw_style_box(cap, Rect2(3, 4, SIGN - 6, SIGN - 6))
			cap.bg_color = Gothic.BONE.darkened(0.12)
			ci.draw_style_box(cap, Rect2(5, 4, SIGN - 10, SIGN - 12))
			ci.draw_string(Gothic.strong_font(), Vector2(0, 25), k, HORIZONTAL_ALIGNMENT_CENTER, SIGN, Gothic.NAME, Gothic.INK)
		return
	var scr = main._page.screens
	if kind == "page":
		var sg: Array = scr.SUB_SIGN.get(k, ["own", k])
		kind = sg[0]
		k = sg[1]
	var edge := Color("4a3d2c")
	if kind == "art":
		edge = {"foe": TurnsHud.THEIRS, "minion": TurnsHud.YOURS}.get(k, edge)   # as in the row of faces
	ci.draw_rect(Rect2(0, 0, SIGN, SIGN), Color("0d0a08"))   # the dark plate the bar's tiles have
	ci.draw_rect(Rect2(1, 1, SIGN - 2, SIGN - 2), edge, false, 2.0)
	match kind:
		"art": _art(ci, k, m, r)
		"mark": ci.draw_texture_rect(Figure.intent_icon(k), Rect2(m - Vector2(15, 15), Vector2(30, 30)), false)
		"pack": NightSigns.draw(ci, k, m, r, NightSigns.FLAME if k == "light" else Gothic.BONE.darkened(0.1))
		_:
			var c: Color = scr.CB_COL.get(k, Gothic.BONE) if kind == "cb" else Gothic.GOLD
			if k == "heart": c = Gothic.BLOOD
			elif k in ["skull", "slain"]: c = Gothic.BONE
			scr.match_sign(ci, kind, k, m, r, c)


## The signs nothing else wears yet.
func _art(ci: CanvasItem, k: String, c: Vector2, r: float) -> void:
	var bone := Gothic.BONE.darkened(0.08)
	var at := func(x: float, y: float) -> Vector2: return c + Vector2(x, y) * r
	var poly := func(a: Array, col: Color) -> void:
		var pts := PackedVector2Array()
		for i in range(0, a.size(), 2): pts.append(at.call(a[i], a[i + 1]))
		ci.draw_colored_polygon(pts, col)
	var box := func(x: float, y: float, w: float, h: float, col: Color) -> void: ci.draw_rect(Rect2(at.call(x, y), Vector2(w, h) * r), col)
	var arch := func(x: float, y: float, s: float, col: Color) -> void:   # a pointed doorway on a stone frame
		for o in [[1.0, col], [0.66, Gothic.INK]]:
			var t: float = s * o[0]
			poly.call([x - t * 0.6, y, x - t * 0.6, y - t * 0.9, x - t * 0.36, y - t * 1.4, x, y - t * 1.75, x + t * 0.36, y - t * 1.4, x + t * 0.6, y - t * 0.9, x + t * 0.6, y], o[1])
	match k:
		"plus":   # the button by a stat
			box.call(-0.2, -0.85, 0.4, 1.7, Gothic.GOLD)
			box.call(-0.85, -0.2, 1.7, 0.4, Gothic.GOLD)
		"foe":   # a living man in an iron helm
			poly.call([-0.75, 0.9, -0.75, -0.3, -0.45, -0.85, 0, -1, 0.45, -0.85, 0.75, -0.3, 0.75, 0.9, 0.2, 0.9, 0, 1.05, -0.2, 0.9], Color("8c8579"))
			box.call(-0.58, -0.22, 1.16, 0.26, Gothic.INK)
			box.call(-0.1, -0.22, 0.2, 1.0, Gothic.INK)
			for s in [-0.35, 0.35]: ci.draw_circle(at.call(s, -0.09), r * 0.1, TurnsHud.THEIRS.lightened(0.2))
		"minion":
			_bones(ci, c, r, bone)
		"row":
			for s in [-0.85, 0.85]: _bones(ci, at.call(s, -0.15), r * 0.55, bone.darkened(0.35))
			_bones(ci, at.call(0, 0.15), r * 0.72, bone)
		"body":   # fallen, face up, under a low light
			ci.draw_circle(at.call(-0.85, 0.3), r * 0.3, bone.darkened(0.2))
			poly.call([-0.55, 0.05, 0.1, 0.0, 1.15, 0.3, 1.15, 0.6, -0.55, 0.6], Color("7a6a58"))
			ci.draw_line(at.call(-0.2, 0.4), at.call(0.2, 0.75), bone.darkened(0.3), 3.0)
			box.call(-1.25, 0.72, 2.5, 0.14, Gothic.CRIMSON)
			for x in [-0.5, 0.0, 0.5]: ci.draw_line(at.call(x, -0.2), at.call(x, -0.85 if x == 0.0 else -0.6), TurnsHud.YOURS, 2.0, true)
		"faces":   # the round's row: the one whose turn it is, and two behind
			for b in [[0.55, 0.62, TurnsHud.THEIRS], [-0.05, 0.62, TurnsHud.YOURS], [-0.9, 1.0, Gothic.GOLD]]:
				var rr := Rect2(at.call(b[0] - 0.15, -b[1] * 0.75), Vector2(b[1], b[1] * 1.5) * r)
				ci.draw_rect(rr, Color("1d1712"))
				ci.draw_rect(rr, b[2], false, 1.5)
				_bones(ci, rr.get_center(), b[1] * r * 0.38, bone)
		"seal":   # an Elder's gold seal, a crown struck in it
			var wax := PackedVector2Array()
			for i in 24: wax.append(c + Vector2.from_angle(TAU * i / 24.0) * r * (1.06 + 0.07 * sin(i * 2.7)))
			ci.draw_colored_polygon(wax, Gothic.GOLD.darkened(0.1))
			ci.draw_arc(c, r * 0.82, 0, TAU, 28, Gothic.GOLD.darkened(0.5), 1.5, true)
			main._page.screens.match_sign(ci, "cb", "elder", c, r * 0.55, Color("2c1f0c"))
		"mana":   # a blue drop
			var pts := PackedVector2Array([at.call(0, -1)])
			for i in 15: pts.append(at.call(0, 0.3) + Vector2.from_angle(-0.45 + (PI + 0.9) * i / 14.0) * r * 0.66)
			ci.draw_colored_polygon(pts, Hud.MANA)
			ci.draw_arc(at.call(0, 0.3), r * 0.4, 1.8, 2.9, 8, Hud.MANA.lightened(0.5), 2.0, true)
		"arch":
			arch.call(0, 1, 1.15, bone.darkened(0.25))
		"arches":
			for x in [-0.88, 0.88]: arch.call(x, 0.9, 0.68, bone.darkened(0.45))
			arch.call(0, 1, 0.95, bone.darkened(0.2))
		"candles":
			for i in 3:
				var x := (i - 1) * 0.75
				var top := -0.15 + 0.25 * i
				box.call(x - 0.2, top, 0.4, 0.95 - top, bone)
				poly.call([x, top - 0.72, x + 0.18, top - 0.25, x, top - 0.1, x - 0.18, top - 0.25], NightSigns.FLAME)
		"pips":   # four rooms on a road
			ci.draw_line(at.call(-1.1, 0), at.call(1.1, 0), Color("4a4036"), 2.0)
			for i in 4:
				ci.draw_circle(at.call(-1.05 + i * 0.7, 0), r * 0.27, Gothic.GOLD.darkened(0.1) if i == 0 else bone.darkened(0.2))
		"village":   # two roofs and a lit window
			for h in [[-0.5, 0.15, 0.75, 0.3], [0.5, -0.15, 0.6, 0.1]]:
				box.call(h[0] - h[2] * 0.75, h[1], h[2] * 1.5, 0.9 - h[1], Color("6b5c49").darkened(h[3]))
				poly.call([h[0] - h[2], h[1] + 0.05, h[0], h[1] - 0.85, h[0] + h[2], h[1] + 0.05], bone.darkened(0.25 + h[3]))
			box.call(-0.65, 0.4, 0.26, 0.28, NightSigns.FLAME)
		"throne":   # a high spiked back, a seat, embers under it
			poly.call([-0.6, 0.9, -0.6, -0.55, -0.45, -1.05, -0.25, -0.6, 0, -1.2, 0.25, -0.6, 0.45, -1.05, 0.6, -0.55, 0.6, 0.9], bone.darkened(0.4))
			poly.call([-0.35, 0.1, -0.35, -0.4, 0, -0.7, 0.35, -0.4, 0.35, 0.1], Gothic.CRIMSON.darkened(0.2))
			box.call(-0.85, 0.15, 1.7, 0.3, bone.darkened(0.2))
			for x in [-0.85, 0.6]: box.call(x, 0.15, 0.25, 0.85, bone.darkened(0.3))
			ci.draw_line(at.call(-1.1, 1.05), at.call(1.1, 1.05), NightSigns.FLAME.darkened(0.2), 2.0)


func _bones(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:   # one of yours: a bare skull, its eyes lit green
	ci.draw_circle(c + Vector2(0, -0.15) * r, r * 0.8, col)
	ci.draw_rect(Rect2(c + Vector2(-0.45, 0.35) * r, Vector2(0.9, 0.6) * r), col.darkened(0.1))
	for s in [-0.3, 0.3]:
		ci.draw_circle(c + Vector2(s, -0.08) * r, r * 0.24, Gothic.INK)
		ci.draw_circle(c + Vector2(s, -0.08) * r, r * 0.1, Color("8af07a"))
	for x in [-0.15, 0.15]: ci.draw_line(c + Vector2(x, 0.55) * r, c + Vector2(x, 0.95) * r, Gothic.INK, 1.0)


# ---------- the welcome
func _show_intro(c: Dictionary) -> void:
	_veil = ColorRect.new()
	_veil.color = Color(0, 0, 0, 0.62)
	_veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	_veil.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_veil)
	_intro = PanelContainer.new()
	_intro.custom_minimum_size.x = 660
	add_child(_intro)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 12)
	_intro.add_child(col)
	col.add_child(Gothic.heading(str(c.get("t", "")), Gothic.TITLE))
	var lede := Label.new()
	lede.text = str(c.get("m", ""))
	lede.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lede.add_theme_color_override("font_color", Gothic.BONE)
	lede.add_theme_font_size_override("font_size", Gothic.NAME)
	col.add_child(lede)
	lede.custom_minimum_size.y = 52   # two lines: a sign's words may stand here in its place
	lede.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var signs := HBoxContainer.new()
	signs.add_theme_constant_override("separation", 10)
	for l in c.get("lines", []):
		var cell := VBoxContainer.new()
		cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cell.mouse_filter = Control.MOUSE_FILTER_STOP
		cell.focus_mode = Control.FOCUS_ALL
		cell.tooltip_text = Gothic.wrap_tip(str(l[2]))
		cell.focus_entered.connect(func(): lede.text = str(l[2]))   # keys have no hover
		cell.focus_exited.connect(func(): lede.text = str(c.get("m", "")))
		var sig := Control.new()
		sig.custom_minimum_size = Vector2(72, 72)
		sig.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		sig.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sig.draw.connect(func(): _draw_sigil(sig, str(l[0]), cell.has_focus()))
		cell.focus_entered.connect(sig.queue_redraw)
		cell.focus_exited.connect(sig.queue_redraw)
		cell.add_child(sig)
		var h: Label = main._page.screens._label(str(l[1]), Gothic.GOLD, Gothic.NAME, Gothic.heading_font())
		h.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		cell.add_child(h)
		signs.add_child(cell)
	col.add_child(signs)
	var btns := HBoxContainer.new()
	btns.alignment = BoxContainer.ALIGNMENT_CENTER
	btns.add_theme_constant_override("separation", 14)
	var go: Button = main._button(main.T("Guide me through the first night"), func(): main._press("gintro", "on"))
	go.add_theme_color_override("font_color", Color("f3d98a"))
	btns.add_child(go)
	btns.add_child(main._button(main.T("I know the way"), func(): main._press("gintro", "off")))
	col.add_child(btns)
	go.grab_focus.call_deferred()   # so keys begin here: Enter, or the arrows to the rest
	if main.ask_plog:   # once, on a player's first new game; not answered, it asks again on the next
		var ask := HBoxContainer.new()
		ask.alignment = BoxContainer.ALIGNMENT_CENTER
		ask.add_theme_constant_override("separation", 14)
		var q := Label.new()
		q.text = main.T("Keep a log of how you play? It stays on this PC until you send it.")
		q.add_theme_color_override("font_color", Gothic.BONE)
		ask.add_child(q)
		ask.add_child(main._opt_seg([[main.T("Yes"), true], [main.T("No"), false]], null, main._plog_set))
		col.add_child(ask)
	var foot := Label.new()
	foot.text = main.T("You can turn tips off, or start the guide again, on the Options panel.")
	foot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	foot.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	foot.add_theme_font_size_override("font_size", Gothic.NOTE)
	foot.add_theme_color_override("font_color", Gothic.DIM)
	col.add_child(foot)
	_intro.modulate.a = 0.0
	_center_intro.call_deferred()
	create_tween().tween_property(_intro, "modulate:a", 1.0, 0.35)


func _center_intro() -> void:
	if _intro == null:
		return
	_intro.reset_size()
	var vs := get_viewport_rect().size
	_intro.position = ((vs - _intro.size) * 0.5).floor()


## The welcome's four signs, drawn: a sword, a risen skull, the necropolis' roofs, a candle.
func _draw_sigil(ci: Control, k: String, lit := false) -> void:
	var m := ci.size * 0.5
	var r := minf(m.x, m.y) - 2.0
	ci.draw_circle(m, r, Color("1a1410"))
	ci.draw_arc(m, r, 0, TAU, 48, Gothic.GOLD if lit else Gothic.GOLD.darkened(0.35), 3.0 if lit else 1.5, true)
	var c := Gothic.BONE
	if k == "atk":
		ci.draw_line(m + Vector2(-r * 0.45, r * 0.45), m + Vector2(r * 0.45, -r * 0.45), c, 3.0)
		ci.draw_line(m + Vector2(-r * 0.5, r * 0.1), m + Vector2(-r * 0.1, r * 0.5), Gothic.GOLD, 3.0)
	elif k == "raise":
		Hud._skull(ci, m + Vector2(0, -r * 0.05), r * 0.62)
	elif k == "town":
		for i in 3:
			var x := m.x + (i - 1) * r * 0.5
			var hgt := r * (0.55 if i == 1 else 0.35)
			ci.draw_colored_polygon(PackedVector2Array([Vector2(x - r * 0.2, m.y + r * 0.45), Vector2(x - r * 0.2, m.y + r * 0.45 - hgt), Vector2(x, m.y + r * 0.2 - hgt - r * 0.25), Vector2(x + r * 0.2, m.y + r * 0.45 - hgt), Vector2(x + r * 0.2, m.y + r * 0.45)]), c.darkened(0.2))
	else:
		ci.draw_rect(Rect2(m + Vector2(-r * 0.14, -r * 0.1), Vector2(r * 0.28, r * 0.6)), c)
		ci.draw_colored_polygon(PackedVector2Array([m + Vector2(0, -r * 0.55), m + Vector2(r * 0.14, -r * 0.22), m + Vector2(0, -r * 0.12), m + Vector2(-r * 0.14, -r * 0.22)]), Color("f0a030"))


# ---------- the pointer
func _process(dt: float) -> void:
	_t += dt
	if not _held.is_empty() and not main.arena.raising():
		show_card(_held[0], _held[1])
	if _point.is_empty() or _intro != null:
		_scan -= dt
		if _scan <= 0.0:
			_scan = 0.25
			_seal_tabs(_tagged())
			_place(_mode)   # the camera may still have been on its way
		if _target != null:
			_target = null
			_ring.queue_redraw()
		return
	_scan -= dt
	if _scan <= 0.0:
		_place(_mode)
	if _scan <= 0.0 and not fresh.is_empty():
		_seal_tabs(_tagged())
	if _scan <= 0.0 or _target == null or not is_instance_valid(_target) or not _target.is_visible_in_tree():
		_scan = 0.25
		_target = _find()
		_side = _free_side()
		if _target != null and _target != _scrolled:
			_scrolled = _target
			var sc := _scroller(_target)
			if sc != null:
				main._scroll_gen += 1
				sc.ensure_control_visible(_target)
	_ring.queue_redraw()


func _find() -> Control:
	var btns: Array = _tagged()
	for pat in _point:
		var want := str(pat)
		var any := want.ends_with(":*")
		var pre := want.trim_suffix("*")
		if want == "tab:" + str(main.state.get("tab", "")):   # that page is open: nothing left to press
			return null
		for b in btns:
			if not b.is_visible_in_tree() or (b is BaseButton and b.disabled):
				continue
			if _card != null and _card.is_ancestor_of(b):
				continue
			var ak := str(b.get_meta("ak"))
			if (any and ak.begins_with(pre)) or ak == want:
				return b
		for f in main._acts.find_children("*", "Button", true, false):   # R115: in a tray that is shut: the tile that opens it
			if f.has_meta("aks") and f.is_visible_in_tree() and f.get_meta("aks").any(func(ak): return (any and str(ak).begins_with(pre)) or str(ak) == want):
				return f
	return null


func _tagged() -> Array:
	var out: Array = []
	for c in main._ui.find_children("*", "Control", true, false):
		if c.has_meta("ak"):
			out.append(c)
	return out


## The "New" seals: a small gold mark on the tab of a system that opened and whose page you have not opened yet.
var fresh: Array = []

func _seal_tabs(tagged: Array) -> void:
	for b in tagged:
		var ak := str(b.get_meta("ak"))
		if not ak.begins_with("tab:"):
			continue
		var want: bool = fresh.has(ak.substr(4))
		var have: Node = b.get_node_or_null("NewSeal")
		if want and have == null:
			var s := Control.new()
			s.name = "NewSeal"
			s.mouse_filter = Control.MOUSE_FILTER_IGNORE
			s.set_anchors_preset(Control.PRESET_TOP_RIGHT)
			s.position = Vector2(-14, 1)
			s.custom_minimum_size = Vector2(12, 12)
			s.size = Vector2(12, 12)
			s.draw.connect(func():
				s.draw_circle(Vector2(6, 6), 5.5, Gothic.CRIMSON.darkened(0.2))
				s.draw_circle(Vector2(6, 6), 3.5, Color("f3d98a")))
			s.tooltip_text = main.T("New")
			b.add_child(s)
		elif not want and have != null:
			have.queue_free()


func _scroller(c: Control) -> ScrollContainer:
	var n := c.get_parent()
	while n != null:
		if n is ScrollContainer:
			return n
		n = n.get_parent()
	return null


## Where the arrow stands: over the button, unless another button or words are there; then under it, left or right of it.
## With words on every side it stands on those rather than on a button.
var _side := Vector2.UP

func _free_side() -> Vector2:
	if _target == null:
		return Vector2.UP
	var r := _target.get_global_rect()
	var others := _tagged().filter(func(b): return b != _target and b.is_visible_in_tree() and not b.is_ancestor_of(_target) and not _target.is_ancestor_of(b))
	others = others.map(func(b): return b.get_global_rect())
	var words := []
	for l in main._ui.find_children("*", "Label", true, false) + main._ui.find_children("*", "RichTextLabel", true, false):
		if l.is_visible_in_tree() and l.text != "" and not _target.is_ancestor_of(l):
			words.append(_words_of(l))
	var second := Vector2.ZERO
	for s: Vector2 in [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT]:
		var spot := Rect2(r.get_center() + s * (r.size / 2.0 + Vector2(18, 18)), Vector2.ZERO).grow(10.0)   # the ring and the arrow's 16 beyond it
		if s == Vector2.UP and spot.position.y - global_position.y < 40.0 or not get_viewport_rect().encloses(spot):
			continue
		if others.any(func(b): return b.intersects(spot)):
			continue
		if not words.any(func(b): return b.intersects(spot)):
			return s
		if second == Vector2.ZERO:
			second = s
	if second != Vector2.ZERO:
		return second
	return Vector2.UP if r.position.y - global_position.y >= 60.0 else Vector2.DOWN


## The words alone: a label is often much wider than what stands in it.
func _words_of(l: Control) -> Rect2:
	var r := l.get_global_rect()
	if not l is Label or l.get_line_count() != 1:
		return r
	var w: float = l.get_theme_font("font").get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, l.get_theme_font_size("font_size")).x
	if w >= r.size.x:
		return r
	r.position.x += (r.size.x - w) * {HORIZONTAL_ALIGNMENT_CENTER: 0.5, HORIZONTAL_ALIGNMENT_RIGHT: 1.0}.get(l.horizontal_alignment, 0.0)
	r.size.x = w
	return r


## A gold ring breathing around the button, and a small arrow beside it pointing at it.
func _draw_ring() -> void:
	if _target == null or not is_instance_valid(_target) or not _target.is_visible_in_tree():
		return
	var r := _target.get_global_rect()
	var sc := _scroller(_target)
	if sc != null and not sc.get_global_rect().grow(2).encloses(r):
		return   # scrolled out of sight: no ring over other things
	r = Rect2(r.position - global_position, r.size).grow(4.0 + 2.0 * sin(_t * 4.0))
	var a := 0.55 + 0.45 * sin(_t * 4.0)
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0, 0, 0, 0)
	sb.border_color = Color(Gothic.GOLD.lightened(0.25), a)
	sb.set_border_width_all(3)
	sb.set_corner_radius_all(6)
	sb.shadow_color = Color(Gothic.GOLD, 0.35 * a)
	sb.shadow_size = 10
	_ring.draw_style_box(sb, r)
	if _mode == "battle" and main._acts_panel.is_ancestor_of(_target):
		return   # R115: over the tiles stand health and mana: the ring says it alone
	var tip := r.get_center() + _side * (r.size / 2.0 + Vector2.ONE * (4.0 + 3.0 * sin(_t * 4.0)))
	var wide := _side.orthogonal() * 11.0
	_ring.draw_colored_polygon(PackedVector2Array([tip, tip + _side * 16.0 + wide, tip + _side * 16.0 - wide]), Color(Gothic.GOLD.lightened(0.2), a))


## The welcome is open: it lies over the page, so no key may press what is under it.
func covering() -> bool:
	return _intro != null and is_instance_valid(_intro)


## For the smoke test: what the ring is on ("a:k"), or "".
func ringed() -> String:
	_target = _find()
	return str(_target.get_meta("ak")) if _target != null else ""
