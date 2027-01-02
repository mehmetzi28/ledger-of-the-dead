extends "res://scripts/screens_army.gd"
## B5: the Ledger's six pages (Story, Memorial, Collection, Records, Bestiary, Codex): pictures to pick on one side, the
## picked one's page beside them (under them on a narrow page). The data is game/screens_ledger.gd's; the board, plates
## and tiles are the army pages'.

const Ending = preload("res://scripts/ending.gd")
const RED := Color("d0604a")
const GREEN := Color("8fd08a")


func build(d: Dictionary, width: float) -> Control:
	match str(d.k):
		"lstory":
			return _story(d, width)
		"lmem":
			return _memorial(d, width)
		"lcoll":
			return _collection(d, width)
		"lrec":
			return _records(d, width)
		"lbes":
			return _bestiary(d, width)
	return _codex(d, width)


# ------------------------------------------------------------------ pieces
func _tile(t: Dictionary, sz: Vector2, edge := Gothic.GOLD) -> Button:   # a tile that picks, unless it names its own action
	if not t.has("a"):
		t = t.duplicate()
		t["a"] = "mkpick"
	return _press_btn(t, sz, edge)


func _still(tip: String, sz: Vector2) -> Control:   # something to look at: its words on hover
	var c := Control.new()
	c.custom_minimum_size = sz
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	c.tooltip_text = Gothic.wrap_tip(tip)
	return c


func _over(on: Control, draw: Callable) -> void:
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): draw.call(g))
	on.add_child(g)


func _pic_at(on: Control, ic: Dictionary, px: int, at: Vector2, dim := false) -> void:
	var fr := _quiet(main._pic_frame(ic, px))
	fr.position = at
	if dim:
		fr.modulate = Color(0.5, 0.48, 0.46)
	on.add_child(fr)


func _grid(tiles: Array, width: float, tw: float, make: Callable, gap := 5.0) -> GridContainer:   # tiles in even columns
	var cols := maxi(1, int((width + gap) / (tw + gap)))
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", int(gap))
	g.add_theme_constant_override("v_separation", int(gap))
	var w := floorf((width - gap * (cols - 1)) / cols)
	if tiles.size() < cols:
		w = minf(w, tw * 1.3)
	for t in tiles:
		g.add_child(make.call(t, w))
	return g


func _chip(t: Dictionary, px := Gothic.TEXT) -> Button:   # a sign and a word, as a choice
	var txt := str(t.get("label", "")) + ("  %d/%d" % [int(t.n), int(t.of)] if t.has("of") else "")
	var f := Gothic.body_font()
	var sg: Array = t.get("g", [])
	var lead := 30.0 if not sg.is_empty() else 10.0
	var b := _tile(t, Vector2(lead + f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 12.0, 32))
	if b.tooltip_text == "": b.tooltip_text = txt   # its words are only drawn
	var col: Color = Gothic.GOLD if t.get("sel", false) else Gothic.BONE.darkened(0.1)
	_over(b, func(g):
		if not sg.is_empty():
			s.match_sign(g, str(sg[0]), str(sg[1]), Vector2(17, 16), 8.0, col)
		g.draw_string(f, Vector2(lead, 21), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, px, col))
	return b


func _chips_row(list: Array, sep := 5) -> Control:
	var f := _flow(sep)
	for t in list:
		f.add_child(_chip(t))
	return f


func _two_lines(l: Label) -> void:   # a name under a picture may take a second line
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.max_lines_visible = 2
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS


func _name(txt: String, px := Gothic.HEAD, c := Gothic.GOLD) -> Label:   # a heading that may take a second line
	return s._label(txt, c, px, Gothic.heading_font())


func _figure(t: Dictionary, w: float) -> Control:   # a number with its sign, its name under it
	var v: String = t.v if t.v is String else s.num(t.v)
	var c := _still(str(t.l) + ": " + v, Vector2(w, 50))
	var under := str(t.l)
	if v.contains(" x"):   # "Throne of Ash x87": how often goes under the name
		under += " · " + v.substr(v.rfind(" x") + 1)
		v = v.left(v.rfind(" x"))
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_over(c, func(g):
		g.draw_rect(Rect2(Vector2.ZERO, g.size), Color("13100d"))
		s._sign_disc(g, ["rec", str(t.g)] if str(t.g) != "gate" else ["own", "gate"], Vector2(20, 25), 13.0, Gothic.GOLD.darkened(0.15)))
	for x in [[v.get_slice(" · ", 0), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), 4.0, 22.0], [under, Gothic.DIM, Gothic.NOTE, Gothic.body_font(), 26.0, 20.0]]:
		var l: Label = s._over_label(c, x[0], x[1], x[2], Rect2(0, x[4], 0, x[5]), x[3])
		l.offset_left = 38
		l.offset_right = -2
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return c


func _dim_note(txt: String) -> Label:
	return s._label(txt, Gothic.DIM, Gothic.TEXT)


# ------------------------------------------------------------------ the story
func _story(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	v.add_child(_chips_row(d.chaps))
	var sd := _sides(width, 0.36)
	v.add_child(sd[0])
	var cur := {}
	for r in d.rows:
		if r.sel:
			cur = r
		sd[1].add_child(_passage(r, sd[2]))
	if int(d.left) > 0:   # the ones still sealed: a row of wax
		var n := int(d.left)
		var per := maxi(1, int(sd[2] / 22.0))
		var c := _still(str(d.left_tip), Vector2(sd[2], 24.0 * ceilf(float(n) / per)))
		_over(c, func(g):
			for i in n:
				var at := Vector2(11 + (i % per) * 22, 12 + (i / per) * 24)
				g.draw_circle(at, 8.0, Color("3a1512"))
				g.draw_arc(at, 5.0, 0, TAU, 16, Color("5e2420"), 1.5))
		sd[1].add_child(c)
	if cur.is_empty():
		sd[3].add_child(_dim_note(str(d.left_tip)))
		return v
	# the open page
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("1d1712")
	sb.border_color = Color("4a3c2a")
	sb.set_border_width_all(1)
	sb.border_width_left = 4
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(22)
	p.add_theme_stylebox_override("panel", sb)
	var pv := _col(12)
	p.add_child(pv)
	pv.add_child(_name(str(cur.name), Gothic.HEAD))
	if cur.has("day"):
		pv.add_child(s._label(str(cur.day), Gothic.DIM, Gothic.NOTE))
	var tl: Label = s._label(str(cur.text), Gothic.BONE if not cur.get("off", false) else Gothic.DIM, Gothic.NAME, Gothic.body_font())
	tl.add_theme_constant_override("line_spacing", 6)
	pv.add_child(tl)
	if cur.has("scene"):
		var again := Button.new()
		again.text = main.T("See it again")
		again.focus_mode = Control.FOCUS_NONE
		again.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		again.pressed.connect(func(): main._ending_open(str(cur.scene)))
		pv.add_child(again)
	sd[3].add_child(p)
	return v


func _passage(r: Dictionary, w: float) -> Button:
	var b := _tile({"k": r.k, "sel": r.sel, "tip": str(r.name)}, Vector2(w, 34))
	var off := bool(r.get("off", false))
	var col: Color = Gothic.DIM.darkened(0.2) if off else (Gothic.GOLD if r.sel else Gothic.BONE)
	_over(b, func(g):
		if r.has("no"):
			g.draw_string(Gothic.heading_font(), Vector2(6, 23), str(r.no), HORIZONTAL_ALIGNMENT_CENTER, 22, Gothic.NOTE, col)
		else:
			s.match_sign(g, "rec", "rewrite", Vector2(17, 17), 8.0, col.darkened(0.15)))
	var l: Label = s._over_label(b, str(r.name), col, Gothic.TEXT, Rect2(0, 6, 0, 22), Gothic.body_font())
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	l.offset_left = 34
	l.offset_right = -62 if r.has("day") else -8
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	if r.has("day"):
		var dl: Label = s._over_label(b, str(r.day), Gothic.DIM, Gothic.NOTE, Rect2(8, 8, 0, 18), Gothic.body_font())
		dl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	return b


# ------------------------------------------------------------------ the memorial
func _memorial(d: Dictionary, width: float) -> Control:
	var v := _col()
	var title: Dictionary = {"title": str(d.title) + (" · %d" % int(d.n) if int(d.n) > 0 else ""), "q": d.q}
	if d.has("empty"):
		v.add_child(_head(title))
		v.add_child(_dim_note(str(d.empty)))
		return v
	var stats := []
	for st in d.stats:
		stats.append(_boon(st))
	if width >= 700.0:
		v.add_child(s._head_row(_head(title), stats))
	else:
		v.add_child(_head(title))
		var f := _flow(12)
		for c in stats:
			f.add_child(c)
		v.add_child(f)
	s._news(d, v)
	var sd := _sides(width, 0.6)
	v.add_child(sd[0])
	sd[1].add_child(_grid(d.stones, sd[2], 82.0, _stone))
	if d.has("more"):
		var m: Button = s._btn(d.more)
		m.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		sd[1].add_child(m)
	sd[3].add_child(_grave(d.pan, sd[4]))
	if d.has("spirits"):
		var pl := _plate(sd[4])
		pl[1].add_child(s._head_hint(s._label(str(d.spirits.t), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false), str(d.spirits.q)))
		pl[1].add_child(_acts(d.spirits.btns))
		sd[3].add_child(pl[0])
	if d.has("kinds"):
		var k: Dictionary = d.kinds
		v.add_child(_chip({"k": k.k, "sel": k.open, "label": str(k.t) + " · " + str(int(k.n)) + ("  ▴" if k.open else "  ▾"), "g": ["rec", "slain"]}))
		if k.open:
			v.add_child(_grid(k.tiles, width, 74.0, _kind))
	return v


func _boon(st: Dictionary) -> Control:   # what the dead give: a sign and a figure, the rule on hover
	var r := _row(5)
	var on := bool(st.on)
	var col: Color = Gothic.GOLD if on else Gothic.DIM.darkened(0.2)
	var g := Control.new()
	g.custom_minimum_size = Vector2(28, 28)
	g.draw.connect(func(): s._sign_disc(g, st.g, Vector2(14, 14), 13.0, col))
	r.add_child(g)
	r.add_child(s._label(str(st.v), col, Gothic.TEXT, Gothic.heading_font(), false))
	_quiet(r)
	r.mouse_filter = Control.MOUSE_FILTER_STOP
	r.tooltip_text = Gothic.wrap_tip(str(st.l) + "\n" + str(st.tip))
	return r


func _stone(t: Dictionary, w: float) -> Button:   # a headstone to pick: the face in it, the name under it
	var b := _tile(t, Vector2(w, 122))
	var st: Control = _quiet(s._headstone(t))
	st.tooltip_text = ""
	st.position = Vector2(roundf((w - 70.0) / 2.0), 5)
	b.add_child(st)
	var nm: Label = s._over_label(b, str(t.nick), Gothic.GOLD if t.sel or t.hon else Gothic.BONE, Gothic.NOTE, Rect2(3, 100, 0, 18), Gothic.body_font())
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	if t.hon:   # honoured today: a candle
		_over(b, func(g): s.match_sign(g, "cb", "frenzy", Vector2(w - 14, 16), 7.0, Color("f0b040")))
	return b


func _grave(m: Dictionary, width: float) -> Control:   # the picked stone: who it was, how it ended, what you can still do for it
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var top := _row(14)
	v.add_child(top)
	top.add_child(s._headstone(m))
	var who := _col(3)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(who)
	who.add_child(_name(str(m.nick)))
	who.add_child(s._label(str(m.name), Gothic.DIM, Gothic.NOTE))
	var ln := _col(2)
	who.add_child(ln)
	s.page.render(ln, m.get("lines", []), pl[2] - 90.0)
	var btns: Array = m.get("acts", [])
	if not btns.is_empty():
		var f := _flow(6)
		for x in btns:
			f.add_child(s._btn({"a": x.a, "k": x.get("k"), "label": x.get("label", ""), "on": x.get("on", true), "tip": x.get("tip", "")}))
		v.add_child(f)
	return pl[0]


func _kind(t: Dictionary, w: float) -> Control:   # a kind of the dead: its face, how many of its names lie here
	var c := _still(str(t.tip), Vector2(w, 74))
	_pic_at(c, t.ic, 46, Vector2(roundf((w - 50.0) / 2.0), 2))
	var l: Label = s._over_label(c, str(t.name), Gothic.DIM, Gothic.NOTE, Rect2(1, 54, 0, 17), Gothic.body_font())
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	if int(t.n) > 0:
		_over(c, func(g): _count(g, int(t.n), Vector2(w / 2.0 + 24, 10)))
	return c


func _count(g: Control, n: int, at: Vector2) -> void:   # a small number on a seal
	g.draw_circle(at, 9.0, Color("5a1612"))
	g.draw_string(Gothic.heading_font(), at + Vector2(-10, 4.5), str(n), HORIZONTAL_ALIGNMENT_CENTER, 20, Gothic.NUM, Gothic.BONE)


# ------------------------------------------------------------------ the collection
func _collection(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_chips_row(d.subs))
	v.add_child(_head(d))
	s._news(d, v)
	if d.has("miles"):
		var cols := 2 if width >= 720.0 else 1
		var g := GridContainer.new()
		g.columns = cols
		g.add_theme_constant_override("h_separation", 10)
		g.add_theme_constant_override("v_separation", 10)
		for m in d.miles:
			g.add_child(_mile(m, floorf((width - 10.0 * (cols - 1)) / cols)))
		v.add_child(g)
		return v
	if d.has("looks"):
		for l in d.looks:
			v.add_child(s._sub(str(l.t)))
			v.add_child(_grid(l.tiles, width, 96.0, _look, 6.0))
		return v
	# worn now, and the three written beside it
	var seats := _grid([], 1.0, 1.0, Callable(), 8.0)
	seats.columns = 4 if width >= 700.0 else 2   # large text: two by two
	for t in d.seats:
		var sv := _seat(t)
		sv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		seats.add_child(sv)
	v.add_child(seats)
	var fl := _flow(5)
	for f in d.filters:
		fl.add_child(_chip({"a": f.a, "k": f.k, "label": f.label, "sel": f.on}, Gothic.NOTE))
	for r in d.rars:
		var tc: Color = main.TIER_COL[int(r.r)]
		var b := _tile(r, Vector2(32, 32), tc)
		_over(b, func(g):
			g.draw_circle(Vector2(16, 16), 8.0, tc.darkened(0.5))
			g.draw_arc(Vector2(16, 16), 8.0, 0, TAU, 24, tc, 2.0))
		fl.add_child(b)
	v.add_child(fl)
	v.add_child(_grid(d.fams, width, floorf((width - 45.0) / 10.0) if width >= 720.0 else 92.0, _family))
	if d.has("empty"):
		v.add_child(_dim_note(str(d.empty)))
		return v
	var sd := _sides(width, 0.6)
	v.add_child(sd[0])
	sd[1].add_child(_grid(d.medals, sd[2], 96.0, _medal_tile))
	sd[3].add_child(_title_card(d.pan, sd[4]))
	return v


func _seat(t: Dictionary) -> Control:
	var full: bool = t.has("k")
	var c: Control = _tile({"k": t.k, "tip": str(t.name) + "\n" + str(t.tip)}, Vector2(0, 66)) if full else _still(str(t.tip), Vector2(0, 66))
	if not full:
		_over(c, func(g):
			g.draw_rect(Rect2(Vector2.ONE, g.size - Vector2(2, 2)), Color("12100e"))
			g.draw_rect(Rect2(Vector2.ONE, g.size - Vector2(2, 2)), Color("2e2822"), false, 1.0))
	var m := _quiet(s._medal(int(t.get("r", 0)), full, bool(t.get("on", false)), false, 40))
	m.position = Vector2(8, 9)
	if not full:
		m.modulate = Color(0.6, 0.6, 0.6)
	c.add_child(m)
	for x in [[str(t.get("name", "–")) if not t.has("shut") else str(t.shut) + " ★", Gothic.BONE if full else Gothic.DIM, Gothic.TEXT, 3.0, 41.0, Gothic.heading_font()], [str(t.l), GREEN if t.get("ins", false) else (Gothic.GOLD if full else Gothic.DIM), Gothic.NOTE, 43.0, 20.0, Gothic.body_font()]]:
		var l: Label = s._over_label(c, x[0], x[1], x[2], Rect2(0, x[3], 0, x[4]), x[5])
		l.offset_left = 52
		l.offset_right = -3
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		if x[4] > 30.0:
			_two_lines(l)
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return c


func _family(t: Dictionary, w: float) -> Button:   # a family's seal: its sign in a ring that fills
	var b := _tile(t, Vector2(w, 108))
	var f := float(t.n) / maxf(1.0, float(t.of))
	var on := bool(t.on)
	var col: Color = (Gothic.GOLD if t.sel or f >= 1.0 else Gothic.BONE.darkened(0.15)) if on else Gothic.DIM.darkened(0.5)
	_over(b, func(g):
		var c := Vector2(w / 2.0, 26)
		g.draw_circle(c, 18.0, Color("0c0a08"))
		g.draw_arc(c, 19.0, 0, TAU, 40, Color("2e2822"), 3.0, true)
		if f > 0.0:
			g.draw_arc(c, 19.0, -PI / 2, -PI / 2 + TAU * f, 40, Gothic.GOLD if on else Gothic.GOLD.darkened(0.6), 3.0, true)
		s.match_sign(g, str(t.g[0]), str(t.g[1]), c, 10.0, col))
	var l: Label = s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(1, 45, 0, 37), Gothic.body_font())
	_two_lines(l)
	s._over_label(b, "%d/%d" % [int(t.n), int(t.of)], Gothic.DIM, Gothic.NOTE, Rect2(2, 82, 0, 14), Gothic.body_font())
	return b


func _medal_tile(t: Dictionary, w: float) -> Button:
	var tc: Color = main.TIER_COL[clampi(int(t.r), 0, 5)]
	var b := _tile({"k": t.k, "sel": t.sel, "tip": str(t.name)}, Vector2(w, 92), tc)
	var m := _quiet(s._medal(int(t.r), t.got, t.on, t.hid, 44))
	m.position = Vector2(roundf((w - 44.0) / 2.0), 6)
	b.add_child(m)
	var l: Label = s._over_label(b, str(t.name), tc.lerp(Gothic.BONE, 0.3) if t.got else Gothic.DIM, Gothic.NOTE, Rect2(2, 53, 0, 36), Gothic.body_font())
	_two_lines(l)
	_over(b, func(g):
		if t.ins:   # written beside the worn one
			s.match_sign(g, "rec", "rewrite", Vector2(w - 13, 14), 6.0, GREEN)
		if t.has("pv"):   # how far along
			var c := Vector2(w / 2.0, 28)
			g.draw_arc(c, 20.2, -PI / 2, -PI / 2 + TAU * clampf(float(t.pv) / maxf(1.0, float(t.pn)), 0.0, 1.0), 36, tc.darkened(0.1), 3.0, true))
	return b


func _title_card(p: Dictionary, width: float) -> Control:
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var tc: Color = main.TIER_COL[clampi(int(p.r), 0, 5)]
	var top := _row(14)
	v.add_child(top)
	var md: Control = Gothic.hint(s._medal(int(p.r), p.got, p.on, p.hid, 72), str(p.name) + "\n" + L_UiSigns.rarity(int(p.r)))
	md.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(md)
	var who := _col(3)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(who)
	who.add_child(_name(str(p.name), Gothic.HEAD, Gothic.GOLD if p.on else Gothic.BONE))
	who.add_child(s._label(str(p.rar) + ((" · " + str(p.when)) if p.has("when") else ""), tc, Gothic.NOTE))
	who.add_child(s._label(str(p.req), Gothic.DIM, Gothic.TEXT))
	if p.has("pv"):
		v.add_child(_meter("", float(p.pv) / maxf(1.0, float(p.pn)), tc.darkened(0.1), "%s / %s" % [s.num(p.pv), s.num(p.pn)]))
	for k in [["buff", Gothic.BONE, ["cb", "apo"]], ["perk", GREEN.darkened(0.15), ["rec", "rewrite"]]]:
		if p.has(k[0]):
			var r := _row(8)
			r.add_child(s._sign_box(k[2], 22, k[1], L_UiSigns.word("worn" if k[0] == "buff" else "inscribed")))
			var l: Label = s._label(str(p[k[0]]), k[1], Gothic.TEXT)
			l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			r.add_child(l)
			v.add_child(r)
	if not p.btns.is_empty():
		v.add_child(_acts(p.btns))
	return pl[0]


func _mile(m: Dictionary, w: float) -> Control:   # a collection: its count on a track, the three gifts under their marks
	var pl := _plate(w)
	pl[0].custom_minimum_size.x = w
	var v: VBoxContainer = pl[1]
	var steps: Array = m.steps
	var got := steps.filter(func(x): return x.got).size()
	var top := _row(10)
	v.add_child(top)
	top.add_child(s._sign_box(m.g, 34, Gothic.GOLD if got == steps.size() else Gothic.BONE.darkened(0.15), str(m.name) + "  " + s.num(m.v) + "\n" + str(m.unit)))
	var who := _col(0)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	who.add_child(_name(str(m.name), Gothic.TEXT, Gothic.BONE))
	who.add_child(s._label(str(m.unit), Gothic.DIM, Gothic.NOTE))
	top.add_child(who)
	top.add_child(s._label(s.num(m.v), Gothic.GOLD, Gothic.HEAD, Gothic.heading_font(), false))
	# each step a third of the track
	var row := _row(4)
	v.add_child(row)
	var from := 0.0
	for x in steps:
		var c := _col(3)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.custom_minimum_size.x = floorf((pl[2] - 8.0) / 3.0)
		c.add_child(Gothic.hint(s._bar((float(m.v) - from) / maxf(1.0, float(x.n) - from), Gothic.GOLD.darkened(0.1), 8), "%s/%s: %s" % [s.num(m.v), s.num(x.n), str(x.rew)]))
		from = float(x.n)
		c.add_child(s._label(("✓ " if x.got else "") + s.num(x.n), GREEN if x.got else Gothic.BONE, Gothic.NOTE, Gothic.heading_font(), false))
		c.add_child(s._label(str(x.rew), Gothic.DIM if not x.got else Gothic.BONE.darkened(0.15), Gothic.NOTE))
		row.add_child(c)
	return pl[0]


func _look(t: Dictionary, w: float) -> Button:   # a look to wear: its picture, or its colour on a sign
	var b := _tile(t, Vector2(w, 102))
	var off := bool(t.off)
	if t.has("ic") and not t.ic.is_empty():
		_pic_at(b, t.ic, 54, Vector2(roundf((w - 58.0) / 2.0), 5), off)
	else:
		var cc := str(t.get("c", ""))
		var col := Color(cc) if cc != "" else Gothic.BONE.darkened(0.2)
		_over(b, func(g):
			g.draw_circle(Vector2(w / 2.0, 34), 27.0, Color("0c0a08"))
			if t.has("rank"):   # a gate by night: its letter under the moon
				var rc: Color = s._rank_col(int(t.ri))
				g.draw_circle(Vector2(w / 2.0 + 15, 17), 6.0, Color("c8d4e0") if not off else Color("4a5058"))
				g.draw_circle(Vector2(w / 2.0 + 12, 15), 5.5, Color("0c0a08"))
				g.draw_string(Gothic.heading_font(), Vector2(0, 45), str(t.rank), HORIZONTAL_ALIGNMENT_CENTER, w, 26, rc if not off else rc.darkened(0.5))
				return
			s.match_sign(g, str(t.g[0]), str(t.g[1]), Vector2(w / 2.0, 34), 16.0, col if not off else col.darkened(0.55)))
	var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel else (Gothic.BONE if not off else Gothic.DIM.darkened(0.2)), Gothic.NOTE, Rect2(2, 65, 0, 37), Gothic.body_font())
	_two_lines(l)
	return b


# ------------------------------------------------------------------ the records
func _records(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	v.add_child(_chips_row(d.views))
	if str(d.view) == "ends":
		_endings(d.ends, v, width)
		return v
	v.add_child(_grid(d.life, width, floorf((width - 20.0) / 5.0) if width >= 720.0 else 150.0, _figure))
	if d.has("empty"):
		v.add_child(_dim_note(str(d.empty)))
		return v
	match str(d.view):
		"best":
			_rec_best(d, v, width)
		"runs":
			v.add_child(s._sub(str(d.runs_t)))
			var sd := _sides(width, 0.5)
			v.add_child(sd[0])
			var tiles := []
			for i in d.runs.size():
				tiles.append({"k": "run|" + str(i), "sel": i == int(d.pick), "r": d.runs[i]})
			sd[1].add_child(_grid(tiles, sd[2], 58.0, _run_tile))
			sd[3].add_child(s._run(d.runs[int(d.pick)], d.l, sd[4]))
		"falls":
			v.add_child(s._sub(main.T("Deaths") + " · " + str(int(d.falls_n))))
			var sd := _sides(width, 0.5)
			v.add_child(sd[0])
			sd[1].add_child(_grid(d.falls, sd[2], 80.0, _fall))
			sd[3].add_child(_fall_card(d.pan, sd[4]))
		_:
			for g in d.groups:
				_group(g, v, width)
	return v


## The eight last pages on a wall: a picture of each one you have had, a bare page for the rest. Once you have had one, a
## bare page says how it is reached.
func _endings(ends: Array, v: VBoxContainer, width: float) -> void:
	var had := ends.duplicate()
	for k in main._settings().get("ends", []):
		if Ending.ENDS.has(k) and not had.has(k):
			had.append(k)
	v.add_child(s._sub("%s · %d/%d" % [main.T("Endings"), had.size(), Ending.ENDS.size()]))
	v.add_child(_grid(Ending.ENDS.keys(), width, 205.0, func(k, w): return _ending_card(k, had.has(k), not had.is_empty(), w), 12.0))


func _ending_card(k: String, got: bool, told: bool, w: float) -> Control:
	var e: Dictionary = Ending.ENDS[k]
	var h := roundf(w * 9.0 / 16.0)
	var c := _still("" if got or not told else main.T(e.how), Vector2(w, h + 34))
	var t := TextureRect.new()
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_SCALE
	t.position = Vector2(3, 3)
	t.size = Vector2(w - 6, h - 6)
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if got:
		t.texture = load("res://art/ends/%s.jpg" % k)
		c.add_child(t)
	_over(c, func(g):
		var r := Rect2(1.5, 1.5, w - 3, h - 3)
		if not got:
			g.draw_rect(r, Color("120f0c"))
			for i in 5:   # the lines of a page nobody has written on
				g.draw_line(Vector2(w * 0.3, h * (0.26 + i * 0.12)), Vector2(w * (0.7 if i < 4 else 0.52), h * (0.26 + i * 0.12)), Color("2e261d"), 2.0)
		g.draw_rect(r, Gothic.GOLD.darkened(0.15) if got else Color("3a3026"), false, 3.0 if got else 1.5)
		if got:   # the seal of a page that is written
			var m := Vector2(w - 24, h - 6)
			for i in 9:
				g.draw_circle(m + Vector2.from_angle(i * TAU / 9.0) * 10.5, 4.6 + (i * 7 % 3) * 0.6, Gothic.CRIMSON)
			g.draw_circle(m, 12, Gothic.CRIMSON)
			g.draw_arc(m, 8.5, 0, TAU, 24, Gothic.GOLD, 2.0, true))
	var l: Label = s._over_label(c, main.T(e.t) if got else "?", Gothic.GOLD if got else Gothic.OFF, Gothic.TEXT, Rect2(2, h + 6, 0, 26), Gothic.body_font())
	l.tooltip_text = c.tooltip_text
	return c


func _rec_best(d: Dictionary, v: VBoxContainer, width: float) -> void:
	v.add_child(s._recs(d, width))
	if not d.unset.is_empty():   # the ones not set yet: their signs, dark
		var f := _flow(6)
		f.add_child(s._label(str(d.unset_t) + ":", Gothic.DIM, Gothic.NOTE, null, false))
		for r in d.unset:
			var c := _still(str(r.t), Vector2(28, 28))
			_over(c, func(g): s._sign_disc(g, ["rec", str(r.g)], Vector2(14, 14), 12.0, Gothic.DIM.darkened(0.35)))
			f.add_child(c)
		v.add_child(f)
	for g in d.fast:
		if g.recs.is_empty():
			continue
		v.add_child(s._sub_q(str(g.t), str(g.q)))
		v.add_child(_grid(g.recs, width, floorf((width - 15.0) / 4.0) if width >= 720.0 else 160.0, _fast))
	if d.has("masters"):
		v.add_child(s._sub(str(d.masters.t) + " · " + str(d.masters.n)))
		v.add_child(_grid(d.masters.tiles, width, 118.0, _master))
	if d.has("rival"):
		var r: Dictionary = d.rival
		v.add_child(s._sub_q(str(r.t), str(r.q)))
		var pl := _plate(width)
		var row := _row(14)
		pl[1].add_child(row)
		var fr: Control = Gothic.hint(main._pic_frame(r.ic, 84), str(r.name))
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
		var rv := _col(6)
		rv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(rv)
		rv.add_child(_name(str(r.name)))
		rv.add_child(s._label(str(r.when), Gothic.DIM, Gothic.NOTE))
		if r.has("track"):
			s.page.render(rv, r.track, pl[2] - 104.0)
		rv.add_child(_facts(r.recs, pl[2] - 104.0))
		v.add_child(pl[0])
	for g in d.groups:
		_group(g, v, width)


func _group(g: Dictionary, v: VBoxContainer, width: float) -> void:   # a heading, its figures, its buttons
	if str(g.t) != "":
		v.add_child(s._sub_q(str(g.t), str(g.q)))
	elif str(g.q) != "":
		v.add_child(_dim_note(str(g.q)))
	if not g.recs.is_empty():
		v.add_child(_facts(g.recs, width))
	if not g.btns.is_empty():
		v.add_child(_acts(g.btns))


func _facts(recs: Array, width: float) -> Control:   # name over value, in columns
	var cols := maxi(1, mini(recs.size(), int((width + 8.0) / 218.0)))
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 6)
	var w := minf(floorf((width - 8.0 * (cols - 1)) / cols), 330.0)
	for r in recs:
		var p := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color("13100d")
		sb.set_content_margin_all(7)
		sb.content_margin_left = 10
		p.add_theme_stylebox_override("panel", sb)
		p.custom_minimum_size.x = w
		var c := _col(0)
		p.add_child(c)
		c.add_child(s._label(str(r.t), Gothic.DIM, Gothic.NOTE))
		if str(r.big) != "":
			c.add_child(s._label(str(r.big), Gothic.BONE, Gothic.NAME, Gothic.heading_font()))
		if str(r.tail) != "":
			c.add_child(s._label(str(r.tail), Gothic.DIM if str(r.big) != "" else Gothic.BONE.darkened(0.15), Gothic.NOTE if str(r.big) != "" else Gothic.TEXT))
		g.add_child(p)
	return g


func _fast(r: Dictionary, w: float) -> Control:   # a gate's fastest clear: its letter, the turns
	var none := bool(r.none)
	var ln: Dictionary = r.lines[0]
	var c := _still(str(r.t) + "\n" + str(ln.big) + " " + str(ln.tail), Vector2(w, 68))
	var col: Color = Gothic.DIM.darkened(0.3) if none else (s._rank_col(int(r.ri)) if r.has("ri") else Gothic.GOLD)
	_over(c, func(g):
		g.draw_rect(Rect2(Vector2.ZERO, g.size), Color("13100d"))
		if r.has("rank"):
			g.draw_arc(Vector2(24, 31), 16.0, 0, TAU, 32, col.darkened(0.2), 2.0, true)
			g.draw_string(Gothic.heading_font(), Vector2(8, 38), str(r.rank), HORIZONTAL_ALIGNMENT_CENTER, 32, Gothic.NAME, col)
		else:
			s._sign_disc(g, ["rec", str(r.g)], Vector2(24, 31), 16.0, col))
	for x in [[str(ln.big) if not none else "–", Gothic.BONE if not none else Gothic.DIM, Gothic.TEXT, Gothic.heading_font(), 5.0, 23.0], [str(r.t), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), 28.0, 37.0]]:
		var l: Label = s._over_label(c, x[0], x[1], x[2], Rect2(0, x[4], 0, x[5]), x[3])
		l.offset_left = 46
		l.offset_right = -4
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		if x[5] > 30.0:
			_two_lines(l)
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return c


func _master(t: Dictionary, w: float) -> Control:
	var c := _still(str(t.tip), Vector2(w, 122))
	_pic_at(c, t.ic, 58, Vector2(roundf((w - 62.0) / 2.0), 2))
	var l: Label = s._over_label(c, str(t.name), RED, Gothic.NOTE, Rect2(2, 63, 0, 37), Gothic.body_font())
	_two_lines(l)
	s._over_label(c, str(t.sub), Gothic.DIM, Gothic.NOTE, Rect2(2, 100, 0, 20), Gothic.body_font())
	if float(t.n) > 1.0:
		_over(c, func(g): _count(g, int(t.n), Vector2(w / 2.0 + 30, 12)))
	return c


func _run_tile(t: Dictionary, w: float) -> Button:   # a run as a seal: where, in the colour of how it ended
	var r: Dictionary = t.r
	var rc: Color = s.RES_COL.get(str(r.res), Gothic.DIM)
	var b := _tile({"k": t.k, "sel": t.sel, "tip": str(r.where) + " · " + str(r.resl)}, Vector2(w, 62))
	var sg := str(r.get("sign", "gate"))
	_over(b, func(g):
		var c := Vector2(w / 2.0, 24)
		g.draw_circle(c, 17.0, Color("0c0a08"))
		g.draw_arc(c, 17.0, 0, TAU, 36, rc, 2.5, true)
		if sg == "gate":
			g.draw_string(Gothic.heading_font(), Vector2(0, 30), str(r.get("rank", "?")), HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.TEXT, s._rank_col(int(r.get("ri", 0))))
		else:
			s._rec_glyph(g, sg, c, 9.0, Gothic.BONE.darkened(0.15))
		if str(r.get("sec", "")) != "":
			s._rec_glyph(g, "skull", Vector2(w - 11, 12), 6.0, RED)
		g.draw_string(Gothic.body_font(), Vector2(0, 57), str(int(r.day)), HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.NUM, Gothic.DIM))
	return b


func _fall(t: Dictionary, w: float) -> Button:   # a fall: the face that dealt it, the day
	var b := _tile(t, Vector2(w, 98))
	if not t.ic.is_empty():
		_pic_at(b, t.ic, 50, Vector2(roundf((w - 54.0) / 2.0), 6))
	else:
		_over(b, func(g): s.match_sign(g, "rec", "skull", Vector2(w / 2.0, 32), 16.0, RED.darkened(0.2)))
	var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel else Gothic.BONE, Gothic.NOTE, Rect2(3, 63, 0, 16), Gothic.body_font())
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	s._over_label(b, str(t.sub), Gothic.DIM, Gothic.NOTE, Rect2(3, 79, 0, 15), Gothic.body_font())
	_over(b, func(g):
		if t.room:   # its last room is still written down
			s.match_sign(g, "rec", "rewrite", Vector2(w - 12, 12), 6.0, Gothic.GOLD)
		if t.scar:
			s.match_sign(g, "rec", "survive", Vector2(12, 12), 6.0, RED))
	return b


func _fall_card(p: Dictionary, width: float) -> Control:
	var pl := _plate(width)
	var top := _row(12)
	pl[1].add_child(top)
	if not p.ic.is_empty():
		var fr: Control = Gothic.hint(main._pic_frame(p.ic, 72), str(p.name))
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		top.add_child(fr)
	var who := _col(3)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(who)
	who.add_child(_name(str(p.name)))
	who.add_child(s._label(str(p.head), Gothic.DIM, Gothic.NOTE))
	if str(p.how) != "" and not p.has("room"):
		who.add_child(s._label(str(p.how), Gothic.BONE, Gothic.TEXT))
	if p.has("room"):
		var r := _col(6)
		pl[1].add_child(r)
		s.page.render(r, p.room, pl[2])
	return pl[0]


# ------------------------------------------------------------------ the bestiary
func _bestiary(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(s._head_row(_head(d), [s._label(str(d.sum), Gothic.DIM, Gothic.NOTE, null, false)]))
	v.add_child(_grid(d.seals, width, floorf((width - 5.0 * (d.seals.size() - 1)) / d.seals.size()) if width >= 640.0 else 70.0, _seal))
	var sd := _sides(width, 0.52)
	v.add_child(sd[0])
	var nm: Control = s._head_hint(s._label(str(d.name), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false), str(d.gq))
	sd[1].add_child(nm)
	if d.has("mix"):
		sd[1].add_child(_mix(d.mix))
	sd[1].add_child(_grid(d.tiles, sd[2], 88.0, _creature))
	if d.has("pan"):
		sd[3].add_child(_beast(d.pan, sd[4]))
	else:
		sd[3].add_child(_dim_note(str(d.tiles[0].tip) if not d.tiles.is_empty() else ""))
	return v


func _seal(t: Dictionary, w: float) -> Button:   # a gate's seal: its letter, a ring that fills with the creatures met
	var b := _tile(t, Vector2(w, 66))
	var f := float(t.n) / maxf(1.0, float(t.of))
	var col: Color = s._rank_col(int(t.ri)) if t.has("rank") else Gothic.BONE
	if f <= 0.0:
		col = Gothic.DIM.darkened(0.45)
	_over(b, func(g):
		var c := Vector2(w / 2.0, 25)
		g.draw_circle(c, 17.0, Color("0c0a08"))
		g.draw_arc(c, 18.0, 0, TAU, 36, Color("2e2822"), 3.0, true)
		if f > 0.0:
			g.draw_arc(c, 18.0, -PI / 2, -PI / 2 + TAU * f, 36, col.darkened(0.15), 3.0, true)
		if t.has("rank"):
			g.draw_string(Gothic.heading_font(), Vector2(0, 32), str(t.rank), HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.NAME, col)
		else:
			s.match_sign(g, str(t.g[0]), str(t.g[1]), c, 9.0, col)
		g.draw_string(Gothic.body_font(), Vector2(0, 60), "%d/%d" % [int(t.n), int(t.of)], HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.NUM, Gothic.DIM))
	return b


func _creature(t: Dictionary, w: float) -> Control:
	if t.get("hid", false):   # not met yet: a dark shape
		var c := _still(str(t.tip), Vector2(w, 116))
		_over(c, func(g):
			g.draw_rect(Rect2(Vector2.ONE, g.size - Vector2(2, 2)), Color("100e0c"))
			g.draw_rect(Rect2(Vector2.ONE, g.size - Vector2(2, 2)), Color("2a241e"), false, 1.0)
			g.draw_string(Gothic.heading_font(), Vector2(0, 58), "?", HORIZONTAL_ALIGNMENT_CENTER, w, 30, Gothic.DIM.darkened(0.5)))
		return c
	var b := _tile(t, Vector2(w, 116))
	_pic_at(b, t.ic, 54, Vector2(roundf((w - 58.0) / 2.0), 6))
	var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel or t.boss else Gothic.BONE, Gothic.NOTE, Rect2(2, 65, 0, 36), Gothic.body_font())
	_two_lines(l)
	var rc: Color = s.ROLE_COL.get(str(t.role), Gothic.DIM)
	_over(b, func(g):
		s._sign_disc(g, _role_sign(str(t.role)), Vector2(14, 14), 9.0, rc)
		if t.boss:
			s._ws_glyph(g, "cr", Vector2(w - 14, 14), 6.0, Gothic.GOLD)
		var n := int(t.rungs)   # mastery: a mark a rung
		for i in n:
			var at := Vector2(w / 2.0 + (i - (n - 1) / 2.0) * 13.0, 107)
			var pts := PackedVector2Array([at + Vector2(0, -4.5), at + Vector2(4.5, 0), at + Vector2(0, 4.5), at + Vector2(-4.5, 0)])
			g.draw_colored_polygon(pts, Gothic.GOLD if i < int(t.rung) else Color("2e2822")))
	return b


func _mix(mix: Array, h := 14) -> Control:   # how often each tier: a bar in the tiers' colours
	var sum := 0.0
	var tip := PackedStringArray()
	for m in mix:
		sum += float(m.w)
		tip.append(str(m.name) + " " + Gothic.pct(roundi(float(m.w))))
	var c := _still("\n".join(tip), Vector2(60, h))
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_over(c, func(g):
		var x := 0.0
		for m in mix:
			var w: float = g.size.x * float(m.w) / maxf(0.001, sum)
			g.draw_rect(Rect2(x, 0, w - 1.0, g.size.y), main.TIER_COL[clampi(int(m.t), 0, 5)].darkened(0.3))
			x += w)
	return c


func _beast(p: Dictionary, width: float) -> Control:   # the picked creature: face, role, mastery, drops
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var w: float = pl[2]
	var top := _row(14)
	v.add_child(top)
	var fr: Control = Gothic.hint(main._pic_frame(p.ic, 96), str(p.name))
	fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(fr)
	var who := _col(4)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(who)
	who.add_child(_name(str(p.name)))
	var rr := _flow(7)
	rr.add_child(s._sign_box(_role_sign(str(p.role)), 20, s.ROLE_COL.get(str(p.role), Gothic.DIM), L_UiSigns.role(str(p.role))))
	rr.add_child(s._label(str(p.role_l) + (" · " + str(p.armed) if p.has("armed") else ""), s.ROLE_COL.get(str(p.role), Gothic.DIM), Gothic.NOTE, null, false))
	who.add_child(rr)
	who.add_child(s._label(s.num(p.kills) + " " + str(p.l_kills), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false))
	if p.has("line"):
		who.add_child(s._label(str(p.line), Gothic.DIM, Gothic.NOTE))
	# mastery: a stretch a rung, all as wide, so the early ones can be seen too
	var track := _row(3)
	var from := 0.0
	for r in p.rungs:
		var c := _col(1)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.size_flags_stretch_ratio = 1.0
		c.add_child(s._bar((float(p.kills) - from) / maxf(1.0, float(r.at) - from), Gothic.GOLD.darkened(0.1), 8))
		from = float(r.at)
		var l: Label = s._label(str(r.name), Gothic.GOLD if float(p.kills) >= from else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		l.clip_text = true
		c.add_child(l)
		track.add_child(c)
	track.mouse_filter = Control.MOUSE_FILTER_PASS
	track.tooltip_text = Gothic.wrap_tip(str(p.next))
	v.add_child(track)
	if str(p.gives) != "":
		v.add_child(s._label(str(p.gives), GREEN.darkened(0.1), Gothic.NOTE))
	for f in p.facts:
		var r := _row(8)
		var sg: Control = s._sign_box(f.g, 24, Gothic.GOLD.darkened(0.1), str(f.t))
		r.add_child(sg)
		var fl: Label = s._brief(str(f.t), Gothic.BONE, Gothic.TEXT, 2)
		fl.tooltip_text = Gothic.wrap_tip(str(f.t) + "\n" + str(f.s))
		fl.mouse_filter = Control.MOUSE_FILTER_PASS
		r.add_child(fl)
		v.add_child(r)
	if p.has("study"):
		v.add_child(_meter("", float(p.study.v) / float(p.study.n), Gothic.BONE.darkened(0.3), "%d/%d" % [int(p.study.v), int(p.study.n)], str(p.study.t)))
		v.add_child(s._label(str(p.study.t), Gothic.DIM, Gothic.NOTE))
	if p.has("drops_t"):
		v.add_child(s._head_hint(s._label(str(p.drops_t), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false), str(p.drops_q)))
	for f in p.get("floors", []):
		var r := _row(8)
		var l: Label = s._label(str(f.f), Gothic.DIM, Gothic.NOTE, null, false)
		l.custom_minimum_size.x = 66
		r.add_child(l)
		var m := _mix(f.mix)
		m.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		r.add_child(m)
		v.add_child(r)
	if p.has("drops"):
		v.add_child(_grid(p.drops, w, 50.0, _drop, 4.0))
	return pl[0]


func _drop(t: Dictionary, w: float) -> Control:
	var c := _still(str(t.tip), Vector2(w, 64))
	_pic_at(c, t.ic, 40, Vector2(roundf((w - 44.0) / 2.0), 0))
	s._over_label(c, str(t.p), main.TIER_COL[clampi(int(t.tier), 0, 5)].lerp(Gothic.BONE, 0.3), Gothic.NOTE, Rect2(0, 46, 0, 15), Gothic.body_font())
	return c


# ------------------------------------------------------------------ the codex
func _codex(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(s._head_row(_head(d), [_search(d, minf(420.0, width * 0.55))]))
	if d.has("hits"):
		var h: Dictionary = d.hits
		v.add_child(s._label(str(h.t), Gothic.DIM, Gothic.TEXT))
		for p in h.pages:
			var r := _flow(6)
			r.add_child(_page_chip(p.tile))
			v.add_child(r)
			if not p.cards.is_empty():
				v.add_child(_cards(p.cards, width))
		return v
	if d.has("shelves"):
		var f := _flow(6)
		for q in d.ask:
			f.add_child(_chip(q))
		v.add_child(f)
		for sh in d.shelves:
			v.add_child(s._sub(str(sh.t)))
			v.add_child(_grid(sh.tiles, width, floorf((width - 42.0) / 8.0) if width >= 720.0 else 86.0, func(t, w): return _page_tile(t, w, str(d.new_tip)), 6.0))
		return v
	# one page: where it stands, then what it says
	var strip := _flow(5)
	strip.add_child(s._btn(d.back))
	for t in d.get("way", []):
		strip.add_child(_page_chip(t))
	v.add_child(strip)
	var hd := _row(12)
	hd.add_child(s._sign_box(d.get("g", ["own", "h-ledger"]), 44, Gothic.GOLD, str(d.name)))
	var hl := Gothic.heading(str(d.name), Gothic.TITLE)
	hl.autowrap_mode = TextServer.AUTOWRAP_OFF
	hl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hd.add_child(hl)
	v.add_child(hd)
	for b in d.blocks:
		if b.has("h"):
			v.add_child(s._sub_q(str(b.h), str(b.get("q", ""))))
		elif b.has("btns"):
			v.add_child(_acts(b.btns))
		elif b.has("p"):
			var l: Label = s._label(str(b.p), Gothic.BONE.darkened(0.08), Gothic.TEXT)
			l.custom_minimum_size.x = minf(width, 860.0)
			l.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
			v.add_child(l)
		else:
			v.add_child(_cards(b.cards, width))
	return v


func _page_tile(t: Dictionary, w: float, new_tip: String) -> Button:   # a page of the Codex: its sign over its name
	var x := t.duplicate()
	x["tip"] = str(t.name) + ("\n" + new_tip if t.new else "")
	var b := _tile(x, Vector2(w, 86))
	_over(b, func(g):
		s.match_sign(g, str(t.g[0]), str(t.g[1]), Vector2(w / 2.0, 28), 15.0, Gothic.BONE.darkened(0.05))
		if t.new:
			g.draw_circle(Vector2(w - 11, 11), 4.5, Gothic.GOLD))
	var l: Label = s._over_label(b, str(t.name), Gothic.BONE, Gothic.NOTE, Rect2(1, 48, 0, 37), Gothic.body_font())
	_two_lines(l)
	return b


func _page_chip(t: Dictionary) -> Button:
	return _chip({"a": t.a, "k": t.k, "g": t.g, "label": t.name, "sel": t.sel, "tip": t.name}, Gothic.NOTE)


## The search box. What is typed is looked up a moment after the last key; the page is drawn again then, so the new box
## takes the caret back.
func _search(d: Dictionary, w: float) -> Control:
	var le := LineEdit.new()
	le.text = str(d.typed)
	le.placeholder_text = str(d.ph)
	le.max_length = 40
	le.clear_button_enabled = true
	le.custom_minimum_size = Vector2(w, 34)
	var tm := Timer.new()
	tm.one_shot = true
	tm.wait_time = 0.35
	le.add_child(tm)
	var m := main
	var send := func():
		m.set_meta("cx_caret", le.caret_column)
		m._submit_input("cxq", le.text)
	tm.timeout.connect(send)
	le.text_changed.connect(func(_v): tm.start())
	le.text_submitted.connect(func(_v):
		tm.stop()
		send.call())
	if m.has_meta("cx_caret"):
		var at := int(m.get_meta("cx_caret"))
		m.remove_meta("cx_caret")
		le.ready.connect(func():
			le.grab_focus()
			le.caret_column = at, CONNECT_ONE_SHOT | CONNECT_DEFERRED)
	return le


func _cards(cards: Array, width: float) -> Control:   # rules as cards, each column filled where it is shortest
	var cols := maxi(1, mini(3, int((width + 8.0) / 300.0)))
	cols = mini(cols, cards.size())
	var w := floorf((width - 8.0 * (cols - 1)) / cols)
	var row := _row(8)
	var tall := []
	for i in cols:
		var c := _col(8)
		c.custom_minimum_size.x = w
		c.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(c)
		tall.append(0.0)
	for c in cards:
		var i := 0
		for j in cols:
			if tall[j] < tall[i] - 1.0:
				i = j
		row.get_child(i).add_child(_card_of(c, w))
		tall[i] += 40.0 + ceilf(str(c.text).length() * 7.4 / (w - (74.0 if _pictured(c) else 24.0))) * 19.0
	return row


func _pictured(c: Dictionary) -> bool:
	return (c.has("ic") and not c.ic.is_empty()) or c.has("role") or c.has("rank") or c.has("done")


func _card_of(c: Dictionary, w: float) -> Control:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("16120f")
	sb.border_color = Color("2e2822") if not c.get("done", false) else Color("4a5a3a")
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(9)
	p.add_theme_stylebox_override("panel", sb)
	p.custom_minimum_size.x = w
	var r := _row(10)
	p.add_child(r)
	if _pictured(c):
		var pic: Control
		if c.has("ic"):
			pic = main._pic_frame(c.ic, 40)
		else:
			pic = Control.new()
			pic.custom_minimum_size = Vector2(36, 36)
			pic.draw.connect(func():
				if c.has("role"):
					s._sign_disc(pic, _role_sign(str(c.role)), Vector2(18, 18), 16.0, s.ROLE_COL.get(str(c.role), Gothic.DIM))
				elif c.has("rank"):
					pic.draw_arc(Vector2(18, 18), 16.0, 0, TAU, 32, s._rank_col(int(c.ri)), 2.0, true)
					pic.draw_string(Gothic.heading_font(), Vector2(0, 25), str(c.rank), HORIZONTAL_ALIGNMENT_CENTER, 36, Gothic.NAME, s._rank_col(int(c.ri)))
				else:   # a step: ticked, or still open
					pic.draw_circle(Vector2(18, 18), 14.0, Color("0c0a08"))
					pic.draw_arc(Vector2(18, 18), 14.0, 0, TAU, 30, GREEN.darkened(0.2) if c.done else Color("4a4238"), 2.0, true)
					if c.done:
						pic.draw_polyline(PackedVector2Array([Vector2(11, 18), Vector2(16, 24), Vector2(26, 12)]), GREEN, 3.0, true))
		pic.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		Gothic.hint(pic, L_UiSigns.role(str(c.role)) if c.has("role") else (L_UiSigns.rank(str(c.rank)) if c.has("rank") else (L_UiSigns.word("done" if c.done else "open") if not c.has("ic") else str(c.get("t", "")))))
		r.add_child(pic)
	var v := _col(2)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r.add_child(v)
	if str(c.get("name", "")) != "":
		var hr := _row(8)
		var nm: Label = s._label(str(c.name), Gothic.GOLD if not c.has("done") or c.done else Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
		nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		hr.add_child(nm)
		if str(c.get("tag", "")) != "":
			var tg: Label = s._label(str(c.tag), GREEN.darkened(0.15), Gothic.NOTE, null, false)
			tg.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			if tg.get_combined_minimum_size().x > w * 0.45:   # a move many bosses share names them all: under its own name
				tg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				v.add_child(tg)
			else:
				hr.add_child(tg)
		v.add_child(hr)
		v.move_child(hr, 0)
	v.add_child(s._label(str(c.text), Gothic.BONE.darkened(0.2), Gothic.NOTE))
	return p
