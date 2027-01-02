extends "res://scripts/screens_houses.gd"
## The war table: the gates to raid on one side, tonight's order and the faces to put in it on the other, the squads already
## out as single lines over them. The data is game/screens_war.gd's; the pieces are the army and house boards'.

const STEP_SIGN := {"approach": ["own", "map"], "fight": ["rec", "hit"], "haul": ["rec", "hoard"]}
const SPOT_SIGN := {"band": ["rec", "tower"], "scav": ["coin", "parts"], "cache": ["coin", "seal"], "camp": ["own", "h-town"]}
const HELD := Color("8fd08a")
const LOST := Color("e0503a")


func build(d: Dictionary, width: float) -> Control:
	var v := _col(10)
	v.add_child(_head(d))
	for x in d.field + d.tonight:
		v.add_child(_war_line(d, x, width))
	if d.has("none"):
		v.add_child(s._label(str(d.none), Gothic.DIM, Gothic.TEXT))
	if d.has("hand"):
		var h: Dictionary = d.hand
		var sd := _sides(width, 0.5)
		v.add_child(sd[0])
		var narrow: bool = width < 640.0
		var where: VBoxContainer = sd[3] if narrow else sd[1]   # on a narrow page the order stays on top
		var who: VBoxContainer = sd[1] if narrow else sd[3]
		where.add_child(_war_word(str(d.l_where)))
		where.add_child(_war_spots(h.tiles, sd[4] if narrow else sd[2]))
		if h.has("heats"):
			where.add_child(s._heats(h.heats))
		if h.has("hunts"):
			where.add_child(_war_word(str(h.l_hunts)))
			where.add_child(_war_hunts(h.hunts))
		var ww: float = sd[2] if narrow else sd[4]
		who.add_child(_war_card(h, ww))
		if not h.cmds.is_empty():
			who.add_child(_war_word(str(d.l_lead)))
			who.add_child(_minis(h.cmds, ww))
		who.add_child(_war_word(str(d.l_who) + "  %d/%d" % [h.squad.size(), int(h.max)]))
		who.add_child(_minis(h.pool, ww))
	if not d.past.is_empty():
		v.add_child(_war_word(str(d.l_past)))
		var f := _flow(8)
		for x in d.past:
			f.add_child(_war_past(x))
		v.add_child(f)
	return v


func _war_word(txt: String) -> Label:
	return s._label(txt, Gothic.GOLD.darkened(0.1), Gothic.NOTE, Gothic.heading_font(), false)


func _war_pct_col(p: int) -> Color:
	return HELD if p >= 85 else (Color("e0a040") if p >= 60 else LOST)


func _war_sign(sg: Array, col: Color, tip: String, r := 12.0) -> Control:   # a sign on its disc, its meaning on hover
	var g := Control.new()
	g.custom_minimum_size = Vector2(r * 2.0 + 2.0, r * 2.0 + 2.0)
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_STOP if tip != "" else Control.MOUSE_FILTER_IGNORE
	g.tooltip_text = Gothic.wrap_tip(tip)
	g.draw.connect(func():
		g.draw_circle(g.size / 2.0, r, Color("0b0908"))
		g.draw_arc(g.size / 2.0, r, 0, TAU, 32, col.darkened(0.3), 1.5, true)
		_sign(g, sg, g.size / 2.0, r * 0.6, col))
	return g


func _war_face(t: Dictionary, pic: int) -> Control:
	var fr: Control = main._pic_frame(t.get("ic", {}), pic)
	fr.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return fr


# ------------------------------------------------------------------ squads already sent
func _war_line(d: Dictionary, x: Dictionary, width: float) -> Control:   # who, where, which night, how it went, what it carries; what to do next
	var box: PanelContainer = s._card_box(Gothic.GOLD.darkened(0.45), 2)
	var narrow := width < 560.0
	var all: BoxContainer = _col(6) if narrow else _row(10)
	box.add_child(all)
	var r := _row(10)
	r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	all.add_child(r)
	r.add_child(_war_face(x.lead, 38))
	var c := _col(1)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	r.add_child(c)
	var nm: Label = s._label(str(x.name), Gothic.BONE, Gothic.TEXT, null, true)
	c.add_child(nm)
	var facts := _flow(8)
	c.add_child(facts)
	if x.has("p"):   # not on the road yet
		facts.add_child(s._label(str(d.l_tonight), Color("e0a040"), Gothic.NOTE, null, false))
	if int(x.n) > 1:
		facts.add_child(s._label("+%d" % (int(x.n) - 1), Gothic.DIM, Gothic.NOTE, null, false))
	if int(x.night) > 0 or int(x.nights) > 1:
		facts.add_child(_war_nights(int(x.night), int(x.nights), str(d.l_night)))
	for st in x.get("steps", []):
		facts.add_child(_war_sign(STEP_SIGN[st.g], HELD if st.ok else LOST, str(st.tip), 10.0))
	for l in [["gold", "gold", "l_gold"], ["tro", "trophy", "l_tro"], ["gear", "parts", "l_gear"]]:
		if int(x.get(l[0], 0)) > 0:
			var p := _row(3)
			p.mouse_filter = Control.MOUSE_FILTER_STOP
			p.tooltip_text = str(d[l[2]])
			var sg: Array = {"gold": ["coin", "gold"], "tro": ["rec", "skull"], "gear": ["ws", "ar"]}[l[0]]
			p.add_child(_war_sign(sg, Gothic.GOLD, "", 10.0))
			p.add_child(_quiet(s._label(s.short(x[l[0]]), Gothic.BONE, Gothic.NOTE, null, false)))
			facts.add_child(p)
	if x.has("p"):
		r.add_child(s._label(Gothic.pct(int(x.p)), _war_pct_col(int(x.p)), Gothic.NAME, Gothic.heading_font(), false))
	var ways: Container = _flow(6) if narrow else _row(6)
	ways.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for w in x.ways:
		ways.add_child(_war_way(w))
	all.add_child(ways)
	return box


func _war_nights(night: int, nights: int, word: String) -> Control:   # a moon for each night, lit as far as they have come
	var g := Control.new()
	g.custom_minimum_size = Vector2(nights * 17.0, 20)
	g.tooltip_text = word + " %d/%d" % [night, nights]
	g.draw.connect(func():
		for i in nights:
			var c := Vector2(8.0 + i * 17.0, 10.0)
			g.draw_circle(c, 6.0, Gothic.GOLD if i < night else Color("3a332b"))
			g.draw_circle(c + Vector2(2.6, -1.6), 4.8, Color("14100d")))
	return g


func _war_way(w: Dictionary) -> Button:   # one of a squad's ways on, its odds beside it
	var p := int(w.p)
	return s._small(s._btn({"a": w.a, "k": w.k, "label": str(w.label) + ("  " + Gothic.pct(p) if p >= 0 else ""), "on": true, "primary": w.sel}))


func _war_past(x: Dictionary) -> Control:   # a squad that came home: won or lost, who and where, the day on hover
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("14100d")
	sb.border_color = (HELD if x.won else LOST).darkened(0.45)
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	sb.content_margin_left = 6
	sb.content_margin_right = 8
	sb.content_margin_top = 2
	sb.content_margin_bottom = 2
	p.add_theme_stylebox_override("panel", sb)
	var r := _row(5)
	r.add_child(_war_sign(["rec", "minion"] if x.won else ["rec", "skull"], HELD if x.won else LOST, "", 9.0))
	r.add_child(s._label(str(x.nick) + " · " + str(x.name) + (" · −%d" % int(x.lost) if int(x.lost) > 0 else ""), Gothic.BONE, Gothic.NOTE, null, false))
	p.add_child(_quiet(r))
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	p.tooltip_text = Gothic.wrap_tip(str(x.l_won) + " · " + str(x.day) + (" · " + str(x.tip) if str(x.tip) != "" else ""))
	return p


# ------------------------------------------------------------------ where
func _war_spots(tiles: Array, width: float) -> Control:
	var g := GridContainer.new()
	g.columns = clampi(int((width + 6.0) / 106.0), 3, 6)
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var w := floorf((width - 6.0 * (g.columns - 1)) / g.columns)
	for t in tiles:
		var b := _war_spot(t, w)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		g.add_child(b)
	return g


func _war_spot(t: Dictionary, w: float) -> Button:   # a gate: its doorway and its keeper; the other goals, a sign
	var tall := 98.0 if w >= 100.0 else 112.0
	var b := _press_btn(t, Vector2(w, tall))
	var gate := t.has("rank")
	var ic: Dictionary = t.get("ic", {})
	var hf := Gothic.heading_font()
	var cursed := str(t.g) == "curse"
	_over(b, func(g):
		var cx: float = g.size.x / 2.0
		var c := Vector2(cx, 38)
		var fill := Color("1d1814")
		if gate:
			fill = Color.from_string(str(t.g1), fill).lerp(Color.from_string(str(t.g2), fill), 0.32).darkened(0.15)
		var edge: Color = s._rank_col(int(t.i)) if gate else Gothic.DIM
		g.draw_colored_polygon(s._arch_pts(c, 33.0, 72), Color("3d3322") if t.sel else Color("2c2621"))
		g.draw_colored_polygon(s._arch_pts(c, 29.0, 72), fill)
		g.draw_polyline(s._arch_pts(c, 29.0, 72), Color("d8402c") if cursed else edge.darkened(0.15), 2.5 if cursed else 1.5, true)
		if not gate:
			_sign(g, SPOT_SIGN.get(str(t.g), ["own", "map"]), Vector2(cx, 42), 17.0, Gothic.GOLD if t.sel else Gothic.BONE.darkened(0.1))
		elif ic.is_empty():
			g.draw_string(hf, Vector2(cx - 20, 58), "?", HORIZONTAL_ALIGNMENT_CENTER, 40, 34, Gothic.DIM))
	if gate and not ic.is_empty():
		var tex := TextureRect.new()
		tex.texture = main._pic(ic)
		tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tex.set_anchors_preset(Control.PRESET_CENTER_TOP)
		tex.offset_left = -25
		tex.offset_right = 25
		tex.offset_top = 21
		tex.offset_bottom = 71
		b.add_child(tex)
	if gate:
		_over(b, func(g):
			g.draw_string_outline(hf, Vector2(7, 20), str(t.rank), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, 5, Color("0b0908"))
			g.draw_string(hf, Vector2(7, 20), str(t.rank), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, s._rank_col(int(t.i)))
			if cursed:
				s._sign_disc(g, ["cb", "curse"], Vector2(g.size.x - 14.0, 15), 9.0, Color("d8402c")))
	_two_lines(s._over_label(b, str(t.name), _ink(t), Gothic.NOTE, Rect2(2, 75, 0, tall - 77.0), Gothic.body_font()))
	return b


func _war_hunts(list: Array) -> Control:   # a kind to hunt in that gate, by its face; its name on hover, and over the order once picked
	var f := _flow(4)
	for h in list:
		var b := _press_btn(h, Vector2(54, 52))
		var fr := _quiet(main._pic_frame(h.ic, 38))
		fr.position = Vector2(4, 3)
		b.add_child(fr)
		f.add_child(b)
	return f


# ------------------------------------------------------------------ the order in hand
func _war_card(h: Dictionary, width: float) -> Control:   # where to, who leads and who goes, the odds of each step, Send
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var iw: float = pl[2]
	var to: Label = s._label(str(h.to), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), true)
	v.add_child(to)
	var top := _row(10)
	v.add_child(top)
	top.add_child(_war_face(h.lead, 74))
	var c := _col(3)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(c)
	c.add_child(s._label(str(h.lead.nick), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false))
	var sq := _flow(4)
	c.add_child(sq)
	for i in maxi(int(h.max), h.squad.size()):   # a face a place, the empty ones as sockets
		if i < h.squad.size():
			sq.add_child(_mini(h.squad[i], 44.0, 34))
		else:
			sq.add_child(_hollow(Vector2(44, 52), L_UiSigns.word("raid_place")))
	v.add_child(_even(h.steps, iw, func(st, w): return _war_step(st, w)))
	var chips := _flow(6)
	if h.has("siege"):
		chips.add_child(_war_chip(["rec", "siege"], str(h.siege.name), str(h.siege.tip), LOST))
	for t in h.threats:
		chips.add_child(_war_chip(_role_sign(str(t.role)), str(t.name), str(t.tip), HELD if t.met else s.ROLE_COL.get(str(t.role), Gothic.DIM), bool(t.met)))
	if chips.get_child_count() > 0:
		v.add_child(chips)
	else:
		chips.free()
	var foot := _flow(8)
	v.add_child(foot)
	for n in h.nights:
		foot.add_child(s._btn(n))
	var b: Dictionary = h.send.duplicate()
	b.label = str(b.label) + "  " + Gothic.pct(int(h.p))
	var send: Button = s._btn(b)
	send.custom_minimum_size.x = 150
	send.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(send)
	return pl[0]


func _war_step(st: Dictionary, w: float) -> Control:   # a step of the night: its odds big, who should cover it as a sign, dim until someone does
	var c := _col(-2)
	c.custom_minimum_size.x = w
	c.mouse_filter = Control.MOUSE_FILTER_STOP
	c.tooltip_text = Gothic.wrap_tip(str(st.tip))
	var r := _row(6)
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.add_child(_war_sign(_role_sign(str(st.role)), HELD if st.met else Color("e0a040"), "", 11.0))
	r.add_child(s._label(Gothic.pct(int(st.p)), _war_pct_col(int(st.p)), Gothic.HEAD, Gothic.heading_font(), false))
	c.add_child(_quiet(r))
	var l: Label = s._label(str(st.name) + ("" if st.met else " !"), Gothic.DIM if st.met else Color("e0a040"), Gothic.NOTE, null, false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	c.add_child(_quiet(l))
	return c


func _war_chip(sg: Array, word: String, tip: String, col: Color, met := false) -> Control:   # a sign and a word, the rest on hover
	var r := _row(5)
	r.add_child(_war_sign(sg, col, "", 10.0))
	r.add_child(s._label(word, col if met or col == LOST else Gothic.BONE.darkened(0.15), Gothic.NOTE, null, false))
	_quiet(r)
	r.mouse_filter = Control.MOUSE_FILTER_STOP
	r.tooltip_text = Gothic.wrap_tip(tip)
	return r
