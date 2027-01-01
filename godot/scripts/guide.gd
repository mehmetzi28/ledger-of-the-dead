## R105: the first hour's guide on screen. The rules pick one card (state.guide.card, see game/game_guide.gd): the
## welcome on a fresh game, a tip, or the next first step. This draws it over the field, between the side panels, and
## rings the button it points at (each button wears its press as meta "ak", "a:k", set by main.tag_ak()).
extends Control

const Gothic = preload("res://scripts/gothic.gd")
const Hud = preload("res://scripts/hud.gd")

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
	var w := clampf(right - left - 40.0, 300.0, 520.0 if mode != "battle" else 380.0)
	_card.custom_minimum_size.x = w
	_card.size = Vector2(w, 0)   # the height its words need at this width (not what they asked for while it was narrow)
	_card.position = Vector2(roundf((left + right) * 0.5 - w * 0.5), 62.0)
	if mode == "battle":   # R115: the field is the whole window: the card keeps to its corner, clear of the fighters
		_card.position = Vector2(12.0, 12.0)


## The bottom of the card on show (0 if none): a banner over the field goes below it, not over its buttons.
func card_bottom() -> float:
	if _card == null or not is_instance_valid(_card) or not _card.visible:
		return 0.0
	if _mode == "battle" and get_viewport_rect().size.x >= 1300.0:
		return 0.0   # R115: in a fight it stands in the corner, beside the banner
	return _card.position.y + _card.size.y


func _make_card(c: Dictionary) -> PanelContainer:
	var step := str(c.get("kind")) == "step"
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", Gothic.card(Gothic.GOLD.darkened(0.25), 5, Color("15100c"), Gothic.GOLD))
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	p.add_child(row)
	var seal := Control.new()   # a wax seal: "?" for a tip, the step's number for a step
	seal.custom_minimum_size = Vector2(40, 40)
	seal.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	var mark := str(int(c.get("i", 0)) + 1) if step else "?"
	seal.draw.connect(func(): _draw_seal(seal, mark))
	row.add_child(seal)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 4)
	row.add_child(col)
	var kick := Label.new()
	if step:
		kick.text = main.T("First steps") + "  ·  %d/%d" % [int(c.get("done", 0)), int(c.get("n", 0))]
	elif bool(c.get("sys", false)):
		kick.text = main.T("Something new opens")
	else:
		kick.text = main.T("Guide")
	kick.add_theme_font_size_override("font_size", Gothic.NOTE)
	kick.add_theme_color_override("font_color", Gothic.GOLD.darkened(0.1))
	col.add_child(kick)
	var head := Label.new()
	head.text = str(c.get("t", ""))
	if Gothic.heading_font():
		head.add_theme_font_override("font", Gothic.heading_font())
	head.add_theme_font_size_override("font_size", Gothic.HEAD)
	head.add_theme_color_override("font_color", Color("f0dfb8"))
	head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	col.add_child(head)
	var words := Label.new()
	words.text = str(c.get("m", ""))
	if main.PadS.on:   # the keys in brackets are the keyboard's
		words.text = RegEx.create_from_string(" \\([1-9QWR]\\)").sub(words.text, "", true)
	words.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	words.add_theme_font_size_override("font_size", Gothic.TEXT)
	words.add_theme_color_override("font_color", Gothic.BONE.darkened(0.05))
	col.add_child(words)
	var btns := HFlowContainer.new()
	btns.add_theme_constant_override("h_separation", 8)
	col.add_child(btns)
	if step:
		btns.add_child(_small(main.T("Later"), func(): main._press("gstep", str(int(c.get("i", 0)))), false))
	else:
		btns.add_child(_small(main.T("Got it"), func(): main._press("tip", str(c.get("id", ""))), true))
		if str(c.get("cx", "")) != "":
			btns.add_child(_small(main.T("Read more in the Codex"), func(): main._press("cxgo", str(c.cx)), false))
	var stop := _small(main.T("Stop showing tips"), func(): main._press("tipsoff"), false)
	stop.add_theme_color_override("font_color", Gothic.DIM)
	btns.add_child(stop)
	return p


func _small(txt: String, cb: Callable, primary: bool) -> Button:
	var b: Button = main._button(txt, cb)
	b.add_theme_font_size_override("font_size", Gothic.NOTE)
	if primary:
		b.add_theme_color_override("font_color", Color("f3d98a"))
	else:
		b.flat = true
		b.add_theme_color_override("font_color", Gothic.BONE.darkened(0.15))
	return b


func _draw_seal(ci: Control, mark: String) -> void:
	var m := ci.size * 0.5
	var r := minf(m.x, m.y) - 1.0
	var wax := PackedVector2Array()
	for i in 20:   # a wax blot, its rim a little uneven
		var a := TAU * i / 20.0
		wax.append(m + Vector2(cos(a), sin(a)) * r * (0.92 + 0.08 * sin(i * 2.7)))
	ci.draw_colored_polygon(wax, Gothic.CRIMSON.darkened(0.1))
	ci.draw_arc(m, r * 0.72, 0, TAU, 24, Gothic.BLOOD.lightened(0.15), 1.5)
	var f: Font = Gothic.heading_font() if Gothic.heading_font() else ci.get_theme_default_font()
	var fs := 20
	var tw := f.get_string_size(mark, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
	ci.draw_string(f, m + Vector2(-tw.x * 0.5, fs * 0.36), mark, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color("f3e3c0"))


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
	for l in c.get("lines", []):
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 14)
		var sig := Control.new()
		sig.custom_minimum_size = Vector2(48, 48)
		sig.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		var kind := str(l[0])
		sig.draw.connect(func(): _draw_sigil(sig, kind))
		row.add_child(sig)
		var tcol := VBoxContainer.new()
		tcol.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tcol.add_theme_constant_override("separation", 0)
		var h := Label.new()
		h.text = str(l[1])
		if Gothic.heading_font():
			h.add_theme_font_override("font", Gothic.heading_font())
		h.add_theme_font_size_override("font_size", Gothic.NAME)
		h.add_theme_color_override("font_color", Gothic.GOLD)
		tcol.add_child(h)
		var w := Label.new()
		w.text = str(l[2])
		w.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		w.add_theme_font_size_override("font_size", Gothic.TEXT)
		w.add_theme_color_override("font_color", Gothic.DIM.lightened(0.2))
		tcol.add_child(w)
		row.add_child(tcol)
		col.add_child(row)
	var btns := HBoxContainer.new()
	btns.alignment = BoxContainer.ALIGNMENT_CENTER
	btns.add_theme_constant_override("separation", 14)
	var go: Button = main._button(main.T("Guide me through the first night"), func(): main._press("gintro", "on"))
	go.add_theme_color_override("font_color", Color("f3d98a"))
	btns.add_child(go)
	btns.add_child(main._button(main.T("I know the way"), func(): main._press("gintro", "off")))
	col.add_child(btns)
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
func _draw_sigil(ci: Control, k: String) -> void:
	var m := ci.size * 0.5
	var r := minf(m.x, m.y) - 2.0
	ci.draw_circle(m, r, Color("1a1410"))
	ci.draw_arc(m, r, 0, TAU, 32, Gothic.GOLD.darkened(0.35), 1.5)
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


## A gold ring breathing around the button, and a small arrow over it pointing down at it.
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
	var tip := Vector2(r.get_center().x, r.position.y - 4.0 - 3.0 * sin(_t * 4.0))
	if tip.y < 60.0:   # no room above: point up from below
		tip = Vector2(r.get_center().x, r.end.y + 4.0 + 3.0 * sin(_t * 4.0))
		_ring.draw_colored_polygon(PackedVector2Array([tip, tip + Vector2(-11, 16), tip + Vector2(11, 16)]), Color(Gothic.GOLD.lightened(0.2), a))
	else:
		_ring.draw_colored_polygon(PackedVector2Array([tip, tip + Vector2(-11, -16), tip + Vector2(11, -16)]), Color(Gothic.GOLD.lightened(0.2), a))


## The welcome is open: it lies over the page, so no key may press what is under it.
func covering() -> bool:
	return _intro != null and is_instance_valid(_intro)


## For the smoke test: what the ring is on ("a:k"), or "".
func ringed() -> String:
	_target = _find()
	return str(_target.get_meta("ak")) if _target != null else ""
