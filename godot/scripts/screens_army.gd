extends RefCounted
## B3: the army's five pages (Army, Charms, Flesh Pit, Workshop, Garden) drawn as boards: faces on one side, the picked
## one's card beside them (under them on a narrow page). The data is game/screens_army.gd's; screens.gd makes one of
## these for each page it draws and lends it its tiles, meters and signs.

const Gothic = preload("res://scripts/gothic.gd")
const GAP := 12.0

var s: RefCounted   # screens.gd
var main: Node


func _init(screens: RefCounted) -> void:
	s = screens
	main = screens.main


func build(d: Dictionary, width: float) -> Control:
	match str(d.k):
		"aboard":
			return _army(d, width)
		"cboard":
			return _charms(d, width)
		"fleshpit":
			return _flesh(d, width)
		"wboard":
			return _workshop(d, width)
	return _garden(d, width)


# ------------------------------------------------------------------ pieces
func _col(sep := 8) -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", sep)
	return v


func _row(sep := 8) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", sep)
	return h


func _flow(sep := 5) -> HFlowContainer:
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", sep)
	f.add_theme_constant_override("v_separation", sep)
	return f


func _head(d: Dictionary) -> Control:   # the page's name, how many of how many, its rules on the "?"
	var t := str(d.title) + (" %d/%d" % [int(d.n), int(d.max)] if d.has("max") else "")
	return s._head_hint(Gothic.heading(t, Gothic.HEAD), str(d.get("q", "")))


func _sides(width: float, share := 0.54) -> Array:   # the board and the card beside it: [holder, left, its width, right, its width]
	var two := width >= 640.0
	var box: BoxContainer = _row(int(GAP)) if two else _col(int(GAP))
	var lw := floorf((width - GAP) * share) if two else width
	var rw := width - GAP - lw if two else width
	var out := [box]
	for w in [lw, rw]:
		var v := _col()
		v.custom_minimum_size.x = w
		v.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		if not two or w == rw:
			v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		box.add_child(v)
		out += [v, w]
	return out


func _plate(w: float) -> Array:   # a card: [plate, its column, the width inside]
	var p: PanelContainer = s._card_box(Gothic.GOLD.darkened(0.25), 2)
	var v := _col()
	p.add_child(v)
	return [p, v, w - p.get_theme_stylebox("panel").get_minimum_size().x]


func _press_btn(t: Dictionary, sz: Vector2, edge := Gothic.GOLD) -> Button:   # an empty tile that presses its action
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = sz
	b.disabled = not bool(t.get("on", true))
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	s._tile_look(b, bool(t.get("sel", false)), edge)
	var a := str(t.a)
	var k = t.get("k")
	b.pressed.connect(func(): main._press(a, k))
	main.tag_ak(b, a, k)
	return b


func _quiet(c: Control) -> Control:   # the mouse goes through it, and through what is in it
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for x in c.get_children():
		if x is Control:
			_quiet(x)
	return c


func _role_sign(role: String) -> Array:
	return ["cb", str(s.ROLE_SIGN.get(role, "sgn"))]


func _faces(tiles: Array, width: float, tw := 70.0) -> GridContainer:   # faces in even columns
	var cols := maxi(1, int((width + 5.0) / (tw + 5.0)))
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 5)
	g.add_theme_constant_override("v_separation", 5)
	var w := floorf((width - 5.0 * (cols - 1)) / cols)
	if tiles.size() < cols:
		w = minf(w, tw * 1.15)
	for t in tiles:
		g.add_child(_face(t, w))
	return g


## A minion's tile: its picture with rank and level in the corners, its role's sign, its name, its health along the foot.
func _face(t: Dictionary, w: float) -> Button:
	const PIC := 50
	var b := _press_btn(t, Vector2(w, 90))
	var dim := bool(t.get("dim", false)) or float(t.get("hp", 1.0)) <= 0.0
	var fr := _quiet(main._pic_frame(t.get("ic", {}), PIC))
	fr.position = Vector2(roundf((w - PIC - 8.0) / 2.0), 7)
	b.add_child(fr)
	var nm: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.get("elite", false) or t.get("sel", false) else Gothic.BONE, Gothic.NOTE, Rect2(4, 65, 0, 17), Gothic.body_font())
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	var hf := Gothic.heading_font()
	var over := Control.new()
	over.set_anchors_preset(Control.PRESET_FULL_RECT)
	over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var role := str(t.get("role", ""))
	var rc: Color = s.ROLE_COL.get(role, Gothic.DIM)
	over.draw.connect(func():
		over.draw_string_outline(hf, Vector2(6, 18), str(t.get("rank", "")), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, 5, Color("0b0908"))
		over.draw_string(hf, Vector2(6, 18), str(t.get("rank", "")), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, s._rank_col(int(t.get("ri", 0))))
		var lv := str(int(t.get("lvl", 0)))
		var lx := w - 6.0 - hf.get_string_size(lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM).x
		over.draw_string_outline(hf, Vector2(lx, 16), lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, 5, Color("0b0908"))
		over.draw_string(hf, Vector2(lx, 16), lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE)
		s._sign_disc(over, _role_sign(role), Vector2(14, 55), 9.0, rc)
		if t.get("cmdr", false):   # the commander's crown
			s._ws_glyph(over, "cr", Vector2(w - 14, 34), 6.0, Gothic.GOLD)
		if str(t.get("out", "")) != "":   # it raids tonight
			s.match_sign(over, "rec", "hit", Vector2(w - 14, 55), 7.0, Color("e0a040"))
		elif t.get("pend", false):   # a choice waits on its card
			over.draw_circle(Vector2(w - 14, 55), 8.0, Gothic.GOLD)
			over.draw_string(hf, Vector2(w - 22, 60), "!", HORIZONTAL_ALIGNMENT_CENTER, 16, Gothic.NOTE, Color("1a120a"))
		var f := clampf(float(t.get("hp", 0)) / maxf(1.0, float(t.get("maxHp", 1))), 0.0, 1.0)
		over.draw_rect(Rect2(6, 83, w - 12, 3), Color("0c0a08"))
		over.draw_rect(Rect2(6, 83, (w - 12) * f, 3), s._hp_col({"hp": t.get("hp", 0), "maxHp": t.get("maxHp", 1)})))
	b.add_child(over)
	if dim:
		for c in b.get_children():
			c.modulate = Color(0.5, 0.48, 0.46)
	return b


func _sign_tile(t: Dictionary, sz: Vector2, draw: Callable, word := "") -> Button:   # a drawn sign, a small word under it
	var b := _press_btn(t, sz)
	var on := bool(t.get("on", true))
	var col: Color = Color("e0603a") if t.get("warn", false) else (Gothic.GOLD if t.get("sel", false) else Gothic.BONE.darkened(0.12))
	if not on:
		col = Gothic.DIM.darkened(0.45)
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): draw.call(g, Vector2(g.size.x / 2.0, 15.0 if word != "" else g.size.y / 2.0), col))
	b.add_child(g)
	if word != "":
		s._over_label(b, word, col, Gothic.NOTE, Rect2(2, 27, 0, 16), Gothic.body_font())
	return b


func _order_glyph(ci: CanvasItem, g: String, c: Vector2, col: Color) -> void:
	match g:
		"front", "back":   # two ranks, the arrow to the one it goes to
			var up := g == "front"
			ci.draw_line(c + Vector2(-10, -7), c + Vector2(10, -7), col if up else col.darkened(0.5), 2.5)
			ci.draw_line(c + Vector2(-10, 8), c + Vector2(10, 8), col if not up else col.darkened(0.5), 2.5)
			_arrow(ci, c, Vector2(0, -1 if up else 1), col, 6.0)
		"res":   # a tomb's door, going in
			ci.draw_polyline(PackedVector2Array([c + Vector2(-9, 8), c + Vector2(-9, -3), c + Vector2(0, -9), c + Vector2(9, -3), c + Vector2(9, 8), c + Vector2(-9, 8)]), col, 2.0)
			_arrow(ci, c + Vector2(0, 1), Vector2(0, 1), col, 5.0)
		"army":   # a banner
			ci.draw_line(c + Vector2(-6, 9), c + Vector2(-6, -9), col, 2.0)
			ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-5, -9), c + Vector2(9, -9), c + Vector2(5, -4), c + Vector2(9, 1), c + Vector2(-5, 1)]), col)
		"swap":
			_arrow(ci, c + Vector2(0, -4), Vector2(1, 0), col, 9.0)
			_arrow(ci, c + Vector2(0, 5), Vector2(-1, 0), col, 9.0)
		"name":   # a quill over its line
			ci.draw_line(c + Vector2(-6, 6), c + Vector2(7, -8), col, 3.0)
			ci.draw_line(c + Vector2(-9, 9), c + Vector2(8, 9), col, 1.5)
		"free":   # a broken link
			ci.draw_arc(c + Vector2(-5, 3), 5.0, PI * 0.1, PI * 1.6, 14, col, 2.0)
			ci.draw_arc(c + Vector2(5, -3), 5.0, PI * 1.1, PI * 2.6, 14, col, 2.0)
			ci.draw_line(c + Vector2(-5, -7), c + Vector2(-2, -4), col, 1.5)
			ci.draw_line(c + Vector2(5, 7), c + Vector2(2, 4), col, 1.5)


func _arrow(ci: CanvasItem, c: Vector2, way: Vector2, col: Color, r: float) -> void:
	var side := Vector2(-way.y, way.x)
	ci.draw_line(c - way * r, c + way * r * 0.6, col, 2.0)
	ci.draw_colored_polygon(PackedVector2Array([c + way * r, c + way * r * 0.2 + side * 4.0, c + way * r * 0.2 - side * 4.0]), col)


func _meter(word: String, f: float, col: Color, right: String, tip := "") -> Control:   # word, bar, number
	var r := _row(6)
	r.add_child(s._label(word, Gothic.DIM, Gothic.NOTE, null, false))
	var b: Control = s._bar(f, col, 7)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	b.custom_minimum_size.x = 30
	r.add_child(b)
	if right != "":
		r.add_child(s._label(right, Gothic.BONE, Gothic.NOTE, null, false))
	if tip != "":
		r.tooltip_text = Gothic.wrap_tip(tip)
	return r


func _chips(list: Array) -> Control:
	var f := _flow(4)
	for c in list:
		f.add_child(s._chip(c, false))
	return f


func _acts(list: Array) -> Control:
	var f := _flow(6)
	for b in list:
		f.add_child(s._btn(b, float(b.get("gold", 0.0))))
	return f


# ------------------------------------------------------------------ the army
func _army(d: Dictionary, width: float) -> Control:
	var v := _col()
	if d.has("empty"):
		v.add_child(_head(d))
		s._news(d, v)
		v.add_child(s._label(str(d.empty), Gothic.DIM, Gothic.TEXT))
		return v
	var stats := []
	for st in d.get("stats", []):
		stats.append(_stat(st))
	if width >= 560.0:
		v.add_child(s._head_row(_head(d), stats))
	else:
		v.add_child(_head(d))
		var f := _flow(12)
		for c in stats:
			f.add_child(c)
		v.add_child(f)
	s._news(d, v)
	var tools := _row(5)
	for r in d.get("roles", []):
		tools.add_child(_role_btn(r))
	if d.has("raiding"):
		tools.add_child(s._label("  " + str(d.raiding), Color("e0a040"), Gothic.NOTE, null, false))
	if d.has("war"):
		var sp := Control.new()
		sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tools.add_child(sp)
		tools.add_child(s._btn(d.war))
	v.add_child(tools)
	var sd := _sides(width)
	v.add_child(sd[0])
	for lane in d.get("lanes", []):
		sd[1].add_child(_lane(lane, d.lanes, sd[2]))
	sd[3].add_child(_card(d.pan, sd[4]))
	return v


func _stat(st: Dictionary) -> Control:   # one of the army's numbers: its sign and the sum, its name on hover
	var k := str(st.g)
	var col: Color = s.CMD_COL.get(k, Gothic.BONE)
	var r := _row(5)
	var g := Control.new()
	g.custom_minimum_size = Vector2(26, 26)
	g.draw.connect(func(): s._sign_disc(g, s.CMD_SIGN.get(k, ["own", "gate"]), Vector2(13, 13), 12.0, col))
	r.add_child(g)
	r.add_child(s._label(s.num(st.v), col.lightened(0.25), Gothic.TEXT, Gothic.heading_font(), false))
	_quiet(r)
	r.mouse_filter = Control.MOUSE_FILTER_STOP
	var tip := str(st.l)
	if st.has("max"):
		tip += " " + s.num(st.v) + "/" + s.num(st.max)
	r.tooltip_text = Gothic.wrap_tip(tip + (("\n" + str(st.tip)) if str(st.get("tip", "")) != "" else ""))
	return r


func _role_btn(r: Dictionary) -> Button:   # a role: its sign and how many; pressed, only they stay lit
	var role := str(r.role)
	var n := int(r.n)
	var col: Color = s.ROLE_COL.get(role, Gothic.GOLD) if n > 0 else Gothic.DIM.darkened(0.4)
	var b := _press_btn(r, Vector2(54, 32))
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func():
		if role == "gear":
			s.match_sign(g, "cb", "guard", Vector2(17, 16), 8.0, col)
		else:
			s._sign_disc(g, _role_sign(role), Vector2(17, 16), 12.0, col)
		g.draw_string(Gothic.heading_font(), Vector2(33, 22), str(n), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, col.lightened(0.15)))
	b.add_child(g)
	return b


const LANE_COL := {"f": Color("6a3a2a"), "b": Color("3f3a34"), "r": Color("3f4a3a"), "w": Color("8a4a1e")}

func _lane(l: Dictionary, lanes: Array, width: float) -> Control:   # a row of the army (or the Reserve, or those who wait): faces that can be dragged across
	var id := str(l.id)
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("1a1410") if id == "f" else Color("13110e")
	sb.border_color = LANE_COL.get(id, Color("3f3a34"))
	sb.set_border_width_all(1)
	sb.border_width_left = 3
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(7)
	p.add_theme_stylebox_override("panel", sb)
	var v := _col(5)
	p.add_child(v)
	var name := str(l.name) + " · " + str(int(l.n)) + ("/%d" % int(l.max) if l.has("max") else "")
	var sorts := []
	for so in l.get("sorts", []):
		var g := str(so.g)
		sorts.append(_sign_tile(so, Vector2(28, 22), func(ci, c, col): _sort_glyph(ci, g, c, col)))
	var h: Label = s._label(name, Color("e0a040") if l.get("bad", false) else Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	v.add_child(s._head_row(s._head_hint(h, str(l.get("q", ""))), sorts))
	var tiles: Array = l.get("tiles", [])
	var grid := _faces(tiles, width - 16.0)
	grid.custom_minimum_size.y = 34 if tiles.is_empty() else 90
	v.add_child(grid)
	# dragging a face from one lane to another is the press its card's order makes
	var can := func(_at, x) -> bool: return x is Dictionary and x.has("lane") and _way(str(x.lane), id) != "" and (bool(l.room) or str(x.lane) + id in ["fb", "bf"])
	var drop := func(_at, x) -> void: _move(x, id)
	p.set_drag_forwarding(Callable(), can, drop)
	for i in tiles.size():
		var t: Dictionary = tiles[i]
		var b: Button = grid.get_child(i)
		b.set_drag_forwarding(func(_at):
			if t.wall:
				return null
			var prev: Control = main._pic_frame(t.get("ic", {}), 50)
			prev.modulate.a = 0.8
			b.set_drag_preview(prev)
			return {"uid": t.uid, "lane": id, "row": t.row}, can, drop)
	return p


func _way(from: String, to: String) -> String:   # the press that takes a minion from one lane to another
	if from == to or to == "w":
		return ""
	if from == "w":
		return "gateres" if to == "r" else "gatearmy"
	if from == "r":
		return "toarmy"
	return "tores" if to == "r" else "mrow"


func _move(x: Dictionary, to: String) -> void:
	var m := main
	var way := _way(str(x.lane), to)
	await m._press(way, str(x.uid))
	if way in ["toarmy", "gatearmy"] and str(x.row) != to:   # out of the Reserve, into the row it was dropped on
		await m._press("mrow", str(x.uid))


func _sort_glyph(ci: CanvasItem, g: String, c: Vector2, col: Color) -> void:
	if g == "power":
		s.match_sign(ci, "cb", "strike", c, 7.0, col)
	elif g == "role":
		s.match_sign(ci, "cb", "cmd_vanguard", c, 7.0, col)
	else:   # by level: steps going down
		for i in 3:
			ci.draw_rect(Rect2(c + Vector2(-8 + i * 6, -6 + i * 4), Vector2(4, 12 - i * 4)), col)


func _card(m: Dictionary, width: float) -> Control:   # the picked minion
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var w: float = pl[2]
	var top := _row(12)
	v.add_child(top)
	var body := {}
	for u in main.state.get("army", []):
		if str(u.get("key", "")) == "m" + str(m.uid):
			body = u
	var pic: Control = s.turntable(body, Vector2(104, 138)) if not body.is_empty() and main.arena.figure_style == "models" else main._pic_frame(m.get("ic", {}), 96)
	pic.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(pic)
	var who := _col(3)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(who)
	var nm: Label = s._label(str(m.name), Gothic.GOLD, Gothic.HEAD, Gothic.heading_font(), false)
	nm.clip_text = true
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	who.add_child(nm)
	who.add_child(s._label(str(m.title), Gothic.DIM, Gothic.NOTE))
	var rr := _row(7)
	rr.add_child(s._label(str(m.rank), s._rank_col(int(m.ri)), Gothic.NAME, Gothic.heading_font(), false))
	var role := str(m.role)
	rr.add_child(s._sign_box(_role_sign(role), 20, s.ROLE_COL.get(role, Gothic.DIM)))
	rr.add_child(s._label(str(m.role_l), s.ROLE_COL.get(role, Gothic.DIM), Gothic.NOTE, null, false))
	who.add_child(rr)
	who.add_child(_meter(main.T("HP"), float(m.hp) / float(m.maxHp), s._hp_col(m), s.num(m.hp) if m.hp >= m.maxHp else s.num(m.hp) + "/" + s.num(m.maxHp)))
	who.add_child(_meter(str(m.lv_w), float(m.xp), Color("8a7a4a"), str(m.atk_w) + " " + s.num(m.atk), str(m.xp_tip)))
	if not m.tags.is_empty():
		who.add_child(s._label(" · ".join(PackedStringArray(m.tags)), Gothic.DIM, Gothic.NOTE))
	# what it can be told
	var ord := _row(5)
	for o in m.get("orders", []):
		var g := str(o.g)
		var b := _sign_tile(o, Vector2(0, 46), func(ci, c, col): _order_glyph(ci, g, c, col), str(o.label))
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		ord.add_child(b)
	v.add_child(ord)
	if m.has("rest"):
		s.page.render(v, m.rest, w)
	if m.has("swap"):
		v.add_child(s._sub(str(m.swap.h)))
		v.add_child(_faces(m.swap.tiles, w, 66.0))
	for c in m.get("choices", []):
		v.add_child(s._sub_q(str(c.h), str(c.q)))
		var r := _row(6)
		for t in c.tiles:
			r.add_child(_choice(t, floorf((w - 6.0 * (c.tiles.size() - 1)) / c.tiles.size())))
		v.add_child(r)
	if not m.chips.is_empty():
		v.add_child(_chips(m.chips))
	if m.has("evo"):
		v.add_child(_meter(str(m.evo.t), float(m.evo.f), Gothic.GOLD.darkened(0.2), "", str(m.evo.tip)))
	if m.has("charm"):
		_worn(m.charm, v, w)
	if m.has("gear"):
		_gear(m.gear, v, w)
	var tabs := _row(5)
	for t in m.get("tabs", []):
		var b: Button = s._small(s._btn(t))
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if t.sel:
			b.add_theme_color_override("font_color", Gothic.GOLD)
		tabs.add_child(b)
	v.add_child(tabs)
	if m.has("det"):
		s.page.render(v, m.det, w)
	return pl[0]


func _choice(t: Dictionary, w: float) -> Button:   # a mark or a specialization to take: its name and what it does
	var b := _press_btn(t, Vector2(w, 0))
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for st in ["normal", "hover"]:
		var sb: StyleBoxFlat = b.get_theme_stylebox(st).duplicate()
		sb.border_color = Gothic.GOLD if st == "hover" else Gothic.GOLD.darkened(0.3)
		b.add_theme_stylebox_override(st, sb)
	var v := _col(3)
	v.position = Vector2(8, 7)
	v.custom_minimum_size.x = w - 16.0
	for x in [[t.name, Gothic.GOLD, Gothic.TEXT, Gothic.heading_font()], [t.desc, Gothic.BONE.darkened(0.15), Gothic.NOTE, Gothic.body_font()]]:
		var l: Label = s._label(str(x[0]), x[1], x[2], x[3])
		l.custom_minimum_size.x = w - 16.0
		v.add_child(l)
	b.add_child(_quiet(v))
	v.resized.connect(func(): b.custom_minimum_size.y = v.size.y + 14.0)
	return b


func _pic_line(ic: Dictionary, name: String, sub: String, desc: String, px := 48) -> HBoxContainer:   # a picture, its name, what it does
	var r := _row(10)
	var f: Control = main._pic_frame(ic, px)
	f.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	r.add_child(f)
	var c := _col(1)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.add_child(s._label(name, Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
	if sub != "":
		c.add_child(s._label(sub, Gothic.DIM.darkened(0.1), Gothic.NOTE))
	c.add_child(s._label(desc, Gothic.DIM, Gothic.NOTE))
	r.add_child(c)
	return r


func _worn(c: Dictionary, v: Container, w: float) -> void:   # its charm, and the pouch's to change it for
	v.add_child(s._sub(str(c.h)))
	if c.has("worn"):
		var r := _pic_line(c.worn.ic, str(c.worn.name), "", str(c.worn.desc), 40)
		var off: Button = s._small(s._btn(c.worn.off))
		r.add_child(off)
		v.add_child(r)
	else:
		var r := _row(10)
		r.add_child(s._label(str(c.none), Gothic.DIM, Gothic.NOTE, null, false))
		if c.has("go"):
			r.add_child(s._small(s._btn(c.go)))
		v.add_child(r)
	if not c.pouch.is_empty():
		v.add_child(s._shelf(c.pouch, w, 80.0, 36.0))


func _gear(g: Dictionary, v: Container, w: float) -> void:   # a gear-bearer's three places, and the bag for the open one
	v.add_child(s._sub_q(str(g.h) + ("  ·  %s +%s  ·  %s +%s" % [main.T("ATK"), s.num(g.atk), main.T("HP"), s.num(g.hp)] if float(g.atk) + float(g.hp) > 0.0 else ""), str(g.q)))
	v.add_child(s._shelf(g.slots, w, 92.0, 40.0))
	if g.has("take"):
		v.add_child(s._small(s._btn(g.take)))
	if g.has("none"):
		v.add_child(s._label(str(g.none), Gothic.DIM, Gothic.NOTE))
	var bag := []
	for t in g.get("bag", []):
		var x: Dictionary = t.duplicate()
		var up := float(t.da) * 2.0 + float(t.dh) / 4.0
		x["sub2"] = "%s %s" % [main.T("ATK"), _plus(t.da)]
		x["sub"] = "%s %s" % [main.T("HP"), _plus(t.dh)]
		x["own"] = up > 0.0
		bag.append(x)
	if not bag.is_empty():
		v.add_child(s._shelf(bag, w, 92.0, 40.0))


func _plus(n) -> String:
	return ("+" if float(n) >= 0.0 else "") + s.num(n)


# ------------------------------------------------------------------ charms
func _charms(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	var sd := _sides(width, 0.6)
	v.add_child(sd[0])
	for sec in d.get("secs", []):
		sd[1].add_child(s._sub("%s · %d" % [sec.h, int(sec.n)]))
		sd[1].add_child(s._shelf(sec.tiles, sd[2], 86.0, 46.0))
	if d.has("empty"):
		sd[1].add_child(s._label(str(d.empty), Gothic.DIM, Gothic.TEXT))
	if not d.has("pan"):
		return v
	var p: Dictionary = d.pan
	var pl := _plate(sd[4])
	sd[3].add_child(pl[0])
	var c: VBoxContainer = pl[1]
	c.add_child(_pic_line(p.ic, str(p.name), str(p.src), str(p.desc), 64))
	if p.has("need"):
		c.add_child(_meter(str(p.tro_w), float(p.have) / maxf(1.0, float(p.need)), Gothic.GOLD, "%d/%d" % [int(p.have), int(p.need)]))
	if p.has("who"):
		c.add_child(s._sub(str(p.h)))
		c.add_child(_faces(p.who, pl[2], 66.0))
	if not p.get("acts", []).is_empty():
		c.add_child(_acts(p.acts))
	return v


# ------------------------------------------------------------------ the Flesh Pit
func _flesh(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	if d.has("empty"):
		v.add_child(s._label(str(d.empty), Gothic.DIM, Gothic.TEXT))
		return v
	var r := _row(8)
	var w := floorf((width - 16.0) / 3.0)
	for k in ["a", "out", "b"]:
		r.add_child(_place(d, k, w))
	v.add_child(r)
	v.add_child(s._sub(str(d.ask)))
	v.add_child(_faces(d.tiles, width, 78.0))
	return v


func _place(d: Dictionary, k: String, w: float) -> Control:   # a place over the pit: who lies in it, or an empty hollow; the middle one is what climbs out
	var mid := k == "out"
	var p: PanelContainer = s._card_box(Gothic.GOLD.darkened(0.2) if mid and d.has(k) else Gothic.STONE.lightened(0.2), 1)
	p.custom_minimum_size = Vector2(w, 176)
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := _col(5)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	p.add_child(v)
	if not d.has(k):
		var g := Control.new()
		g.custom_minimum_size = Vector2(0, 80)
		g.draw.connect(func():
			var c := Vector2(g.size.x / 2.0, 40)
			g.draw_arc(c, 30, 0, TAU, 40, Color("4a3a30"), 1.5, true)
			if mid:
				s._ws_glyph(g, "hd", c, 15.0, Color("4a3a30"))
			else:
				g.draw_line(c + Vector2(-9, 0), c + Vector2(9, 0), Color("6a5444"), 2.0)
				g.draw_line(c + Vector2(0, -9), c + Vector2(0, 9), Color("6a5444"), 2.0))
		v.add_child(g)
		return p
	var m: Dictionary = d[k]
	var top := _row(8)
	top.alignment = BoxContainer.ALIGNMENT_CENTER
	var t := m.duplicate()
	t["a"] = str(m.get("press", "agoto"))
	t["k"] = m.uid
	t["tip"] = str(m.name) + ", " + str(m.title)
	top.add_child(_face(t, 82.0))
	v.add_child(top)
	var f := _chips(m.chips)
	(f as HFlowContainer).alignment = FlowContainer.ALIGNMENT_CENTER
	v.add_child(f)
	if mid:
		if m.has("new"):
			var nl: Label = s._label(str(m.new), Gothic.GOLD, Gothic.NOTE)
			nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			v.add_child(nl)
		v.add_child(s._price_row(float(m.gold), "gold", bool(m.poor), Gothic.TEXT))
		var b: Button = s._btn(m.btn)
		b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		v.add_child(b)
	return p


# ------------------------------------------------------------------ the Bone Workshop
func _workshop(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	var slots := []
	for t in d.get("slots", []):
		var x: Dictionary = t.duplicate()
		var bare: bool = str(t.name) == "" or t.get("bare", false)
		x["name"] = str(t.slot) if bare else str(t.name)
		if str(t.name) != "":
			x["sub"] = str(t.name) if bare else str(t.slot)
		slots.append(x)
	v.add_child(s._shelf(slots, width, 104.0, 50.0))
	if d.has("rep"):
		var r := _row(10)
		var l: Label = s._label(str(d.rep), Gothic.BONE, Gothic.NOTE)
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r.add_child(l)
		r.add_child(s._price_row(float(d.rep_gold), "gold", false, Gothic.TEXT))
		if d.has("done"):
			r.add_child(s._btn(d.done))
		v.add_child(r)
		if d.has("rule"):
			v.add_child(s._label(str(d.rule), Gothic.DIM, Gothic.NOTE))
	if d.has("body"):
		s.page.render(v, d.body, width)
	v.add_child(s._sub(str(d.parts_h)))
	if d.has("none"):
		v.add_child(s._label(str(d.none), Gothic.DIM, Gothic.NOTE))
	var parts: Array = d.parts + d.sew + d.cut
	if not parts.is_empty():
		v.add_child(s._shelf(parts, width, 92.0, 46.0))
	if d.get("cons", []).is_empty():
		return v
	v.add_child(s._sub(str(d.cons_h)))
	v.add_child(_faces(d.cons, width, 78.0))
	if not d.get("pan", {}).is_empty():
		v.add_child(s._cons(d.pan, width))
	return v


# ------------------------------------------------------------------ the grave garden
func _garden(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	var r := _row(8)
	var n := maxi(int(d.max), d.plots.size())
	var w := minf(150.0, floorf((width - 8.0 * (n - 1)) / maxi(1, n)))
	for i in n:
		r.add_child(_plot(d.plots[i] if i < d.plots.size() else {}, w, str(d.free)))
	v.add_child(r)
	if d.has("pan"):
		v.add_child(s._gdn(d.pan, width))
	if not d.plant.is_empty():
		v.add_child(s._sub(str(d.plant_h)))
		v.add_child(s._shelf(d.plant, width, 92.0, 50.0))
	return v


func _plot(t: Dictionary, w: float, free: String) -> Control:   # a plot: the face over its mound, the days on a meter; or bare earth
	var full := not t.is_empty()
	var b: Control
	if full:
		b = _press_btn(t, Vector2(w, 118))
		var fr := _quiet(main._pic_frame(t.ic, 46))
		fr.position = Vector2(roundf((w - 54.0) / 2.0), 8)
		if t.rot:
			fr.modulate = Color(0.7, 0.85, 0.55)
		b.add_child(fr)
	else:
		b = Panel.new()
		b.custom_minimum_size = Vector2(w, 118)
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.05, 0.04, 0.035, 0.7)
		sb.border_color = Color("2e2822")
		sb.set_border_width_all(1)
		sb.set_corner_radius_all(4)
		b.add_theme_stylebox_override("panel", sb)
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var rot := bool(t.get("rot", false))
	var day := float(t.get("d", 0.0))
	g.draw.connect(func():
		var c := Vector2(w / 2.0, 82)
		var soil := Color("3a2a1c") if full else Color("241c16")
		var pts := PackedVector2Array()
		for i in 17:
			var a := PI + PI * i / 16.0
			pts.append(c + Vector2(cos(a) * w * 0.36, sin(a) * (16.0 if full else 7.0)))
		g.draw_colored_polygon(pts, soil)
		if full:
			for i in (0 if day < 3.0 else (2 if int(t.get("st", 0)) == 0 else 4)):   # sprouts, as it grows
				var x := c + Vector2(-24 + i * 16, -8)
				g.draw_line(x, x + Vector2(0, -8), Color("7aa040") if not rot else Color("6a6a3a"), 2.0)
			var f := clampf(day / maxf(1.0, float(t.rotAt)), 0.0, 1.0)
			g.draw_rect(Rect2(8, 107, w - 16, 5), Color("0c0a08"))
			g.draw_rect(Rect2(8, 107, (w - 16) * f, 5), Color("6a8a30") if not rot else Color("7a3a22")))
	b.add_child(g)
	b.move_child(g, 0)
	s._over_label(b, str(t.name) if full else free, (Gothic.GOLD if t.get("sel", false) else Gothic.BONE) if full else Gothic.DIM.darkened(0.2), Gothic.NOTE, Rect2(5, 86, 0, 18), Gothic.body_font()).text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return b
