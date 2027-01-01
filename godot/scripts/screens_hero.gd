extends "res://scripts/screens_army.gd"
## B4: the hero's six pages (Skills, Gear, Heartforge, Brewing, Scars, Purse) drawn as boards: pictures on one side, the
## picked one's card beside them (under them on a narrow page). The data is game/screens_hero.gd's; the pieces (_sides,
## _plate, _sign_tile...) are the army boards'.

const PATH_COL := {"bone": Color("dccfb4"), "blood": Color("c8483c"), "frost": Color("b4c4c6"), "rot": Color("9fb45a"), "": Color("c9a24a")}
const PATH_SIGN := {"bone": ["coin", "parts"], "blood": ["own", "heart"], "frost": ["cb", "chill"], "rot": ["sk", "rot"]}
const GOOD := Color("9fc47a")


func build(d: Dictionary, width: float) -> Control:
	match str(d.k):
		"skboard":
			return _skills(d, width)
		"gearb":
			return _gear_page(d, width)
		"hfboard":
			return _forge(d, width)
		"brboard":
			return _brewing(d, width)
		"scboard":
			return _scars(d, width)
	return _coins(d, width)


# ------------------------------------------------------------------ pieces
func _word(txt: String, c: Color, px := Gothic.NOTE) -> Label:   # a word that keeps to its line
	return s._label(txt, c, px, Gothic.body_font(), false)


func _para(txt: String, c := Gothic.BONE, px := Gothic.TEXT) -> Label:
	var l: Label = s._label(txt, c, px, Gothic.body_font())
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return l


func _draw_box(px: Vector2, f: Callable, tip := "") -> Control:   # a small drawing as a control
	var g := Control.new()
	g.custom_minimum_size = px
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.draw.connect(func(): f.call(g))
	if tip == "":
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		g.tooltip_text = Gothic.wrap_tip(tip)
		g.mouse_filter = Control.MOUSE_FILTER_PASS
	return g


func _over(b: Control, f: Callable) -> void:   # a drawing laid over a tile
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): f.call(g))
	b.add_child(g)


func _dot(ci: CanvasItem, at: Vector2) -> void:   # a choice waits
	ci.draw_circle(at, 8.0, Gothic.GOLD)
	ci.draw_string(Gothic.heading_font(), at + Vector2(-8, 5), "!", HORIZONTAL_ALIGNMENT_CENTER, 16, Gothic.NOTE, Color("1a120a"))


func _tidy(b: Button) -> Button:   # a second button: smaller than the card's own
	b.add_theme_font_size_override("font_size", Gothic.NOTE)
	return b


func _two_lines(l: Label) -> void:   # a name under a picture may take a second line
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_constant_override("line_spacing", s.TILE_GAP)
	l.max_lines_visible = 2
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS


func _two(items: Array, width: float) -> Control:   # tiles side by side, as wide as each other
	var r := _row(6)
	var w := floorf((width - 6.0 * (items.size() - 1)) / items.size())
	for t in items:
		r.add_child(_pick_tile(t, w))
	return r


func _pick_tile(t: Dictionary, w: float) -> Button:   # a choice's name and what it does; the one taken edged in gold
	var b := _choice(t, w)
	if t.get("sel", false):
		s._tile_look(b, true, Gothic.GOLD)
	elif not t.get("on", true):
		s._tile_look(b, false, Gothic.GOLD)
		b.modulate = Color(0.8, 0.78, 0.76)
	return b


func _sum(n: float, coin: String, poor := false, tip := "") -> Control:   # a coin and how many, its name on hover
	var r: Control = s._price_row(n, coin, poor, Gothic.NAME)
	if tip != "": Gothic.hint(r, tip)
	return r


# ------------------------------------------------------------------ skills
func _skills(d: Dictionary, width: float) -> Control:   # a tab a path; the open one's skills in one line, first to last; the picked one's card under them
	var v := _col(10)
	var sp := int(d.sp)
	var right := [s._label(str(sp), Gothic.GOLD if sp > 0 else Gothic.DIM, Gothic.HEAD, Gothic.heading_font(), false)]
	right.append(_word(str(d.sp_w), Gothic.BONE if sp > 0 else Gothic.DIM, Gothic.TEXT))
	if d.has("reset"):
		right.append(_tidy(s._btn(d.reset)))
	v.add_child(s._head_row(_head(d), right))
	s._news(d, v)
	var tabs: Array = d.tabs.map(func(t): return t.merged({"sg": ["cb", "ult"] if t.p == "ult" else PATH_SIGN.get(str(t.p), ["cb", "sgn"]), "col": PATH_COL.get(str(t.p), Gothic.GOLD)}))
	v.add_child(_tab_bar(tabs, width))
	if d.open == "ult":
		v.add_child(_last_row(d, width))
	for p in d.paths:
		if p.p == d.open:
			v.add_child(_path(p, width))
	v.add_child(_skill_card(d.pan, width))
	return v


func _tab_bar(tabs: Array, width: float) -> Control:   # a page's parts as wide tabs: a sign, a name, a number; "!" where a choice waits, "+" where something can be had
	var r := _row(4)
	var w := floorf((width - 4.0 * (tabs.size() - 1)) / tabs.size())
	for t in tabs:
		var b := _press_btn(t, Vector2(w, 60), t.col)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var col: Color = t.col if t.sel else (t.col as Color).darkened(0.2)
		var mark := str(t.get("mark", ""))
		_over(b, func(g):
			var c := Vector2(g.size.x / 2.0, 20)
			var n := str(t.get("n", ""))
			if n != "":
				c.x -= Gothic.heading_font().get_string_size(n, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME).x / 2.0 + 3.0
				g.draw_string(Gothic.heading_font(), c + Vector2(17, 7), n, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME, col.lerp(Gothic.BONE, 0.35))
			_tab_sign(g, t.sg, c, 11.0, col)
			if t.get("lead", false):   # the path you follow
				s._ws_glyph(g, "cr", Vector2(12, 13), 5.5, Gothic.GOLD)
			if mark == "!":
				_dot(g, Vector2(g.size.x - 13.0, 13))
			elif mark == "+":
				_mark_plus(g, Vector2(g.size.x - 13.0, 13)))
		var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel else Gothic.BONE.darkened(0.1), Gothic.TEXT, Rect2(2, 36, 0, 21), Gothic.heading_font())
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		r.add_child(b)
	return r


func _tab_sign(ci: CanvasItem, sg: Array, c: Vector2, r: float, col: Color) -> void:
	_glyph(ci, sg, c, r, col)


func _path(p: Dictionary, w: float) -> Control:   # the open path: its five skills along one line, its two capstones at the end
	var id := str(p.p)
	var col: Color = PATH_COL.get(id, Gothic.BONE)
	var v := _col(4)
	var n: int = p.skills.size() + p.caps.size()
	var g := GridContainer.new()
	g.columns = n if w >= n * 84.0 else ceili(n / 2.0)
	g.add_theme_constant_override("h_separation", 0)
	g.add_theme_constant_override("v_separation", 4)
	var tw := floorf(w / g.columns)
	for i in p.skills.size():
		g.add_child(_node(p.skills[i], tw, col, i % g.columns > 0))
	for c in p.caps:
		g.add_child(_cap_node(c, tw, col, id))
	v.add_child(g)
	if p.has("follow"):
		var b: Button = s._small(s._btn(p.follow))
		b.size_flags_horizontal = Control.SIZE_SHRINK_END
		v.add_child(b)
	return v


func _node(t: Dictionary, w: float, col: Color, stem: bool) -> Button:   # a skill: its picture on a disc, a rim lit a third a rank, its name under it
	const R := 28.0
	var b := _press_btn(t, Vector2(w, 106), Gothic.GOLD)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_bare(b, bool(t.sel))
	var rk := int(t.rk)
	var mx := int(t["max"])
	var on := rk > 0
	var ink := col if on else (col.darkened(0.35) if t.can else col.darkened(0.62))
	_over(b, func(g):
		var c := Vector2(g.size.x / 2.0, 36)
		if stem:   # the way from the one before it
			g.draw_line(Vector2(-c.x + R + 4, c.y), Vector2(c.x - R - 4, c.y), col.darkened(0.35) if on else Color("3a332b"), 2.0)
		g.draw_circle(c, R, col.darkened(0.84) if on else Color("0d0b09"))
		_glyph(g, ["sk", str(t.id)], c, 16.0, ink)
		for i in mx:   # a third of the rim a rank
			var a0 := -PI / 2.0 + TAU * i / mx + 0.1
			g.draw_arc(c, R, a0, a0 + TAU / mx - 0.2, 16, Gothic.GOLD if i < rk else Color("3f372e"), 3.5, true)
		if t.wait:
			_dot(g, c + Vector2(R - 2, -R + 5))
		elif t.can:   # a point can go here
			_mark_plus(g, c + Vector2(R + 2, -R + 5))
		elif int(t.lv) > 0 and rk < mx:   # the level that opens it
			g.draw_string(Gothic.heading_font(), c + Vector2(R - 1, -R + 10), str(int(t.lv)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.DIM))
	_two_lines(s._over_label(b, str(t.name), Gothic.GOLD if t.sel else (Gothic.BONE if on or t.can else Gothic.DIM), Gothic.NOTE, Rect2(3, 68, 0, 36), Gothic.body_font()))
	return b


func _bare(b: Button, sel: bool) -> void:   # no plate of its own until it is chosen or under the mouse
	if not sel:
		for st in ["normal", "disabled"]:
			b.add_theme_stylebox_override(st, StyleBoxEmpty.new())


func _cap_node(t: Dictionary, w: float, col: Color, path: String) -> Button:   # a capstone: a shield at the path's end, lit when the path has earned it
	var b := _press_btn(t, Vector2(w, 106))
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_bare(b, bool(t.sel))
	var lit := bool(t.lit)
	_over(b, func(g):
		var c := Vector2(g.size.x / 2.0, 36)
		_shield(g, c, 29.0, col.darkened(0.7) if lit else Color("0d0b09"), Gothic.GOLD if lit else Color("4a4035"))
		_glyph(g, ["sk", path + str(int(t.i))], c, 14.0, col if lit else col.darkened(0.6))
		if not lit:
			g.draw_string(Gothic.heading_font(), c + Vector2(24, -18), str(int(t.lv)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.DIM))
	_two_lines(s._over_label(b, str(t.name), Gothic.GOLD if t.sel else (Gothic.BONE if lit else Gothic.DIM), Gothic.NOTE, Rect2(3, 68, 0, 36), Gothic.body_font()))
	return b


func _shield(ci: CanvasItem, c: Vector2, r: float, fill: Color, edge: Color) -> void:
	var pts := PackedVector2Array()
	for p in [Vector2(0, -1), Vector2(0.85, -0.6), Vector2(0.85, 0.25), Vector2(0, 1), Vector2(-0.85, 0.25), Vector2(-0.85, -0.6)]:
		pts.append(c + p * r)
	ci.draw_colored_polygon(pts, fill)
	pts.append(pts[0])
	ci.draw_polyline(pts, edge, 2.0, true)


func _last_row(d: Dictionary, w: float) -> Control:   # the signature, then the five ultimates
	var r := _row(6)
	var n: int = d.ults.size() + 1
	var tw := floorf((w - 6.0 * (n - 1)) / n)
	for t in [d.sgn] + d.ults:
		var b := _press_btn(t, Vector2(tw, 106))
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var lit := bool(t.lit)
		var off := bool(t.off)
		var ink: Color = PATH_COL.get(str(t.get("p", "")), Gothic.GOLD) if lit else (Gothic.DIM.darkened(0.45) if off else Gothic.BONE.darkened(0.25))
		var sg := ["cb", "sgn"] if str(t.id) == "sgn" else ["sk", str(t.id)]
		_over(b, func(g):
			var c := Vector2(g.size.x / 2.0, 36)
			var pts := PackedVector2Array([c + Vector2(0, -30), c + Vector2(30, 0), c + Vector2(0, 30), c + Vector2(-30, 0), c + Vector2(0, -30)])
			g.draw_colored_polygon(pts.slice(0, 4), Color("0b0908"))
			g.draw_polyline(pts, Gothic.GOLD if lit else Color("4a4035"), 2.0, true)
			_glyph(g, sg, c, 15.0, ink))
		var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if lit else (Gothic.DIM if off else Gothic.BONE), Gothic.NOTE, Rect2(1, 68, 0, 36), Gothic.body_font())
		_two_lines(l)
		r.add_child(b)
	return r


func _skill_card(p: Dictionary, width: float) -> Control:   # the open skill, capstone, ultimate or signature: what it is on one side, its choices on the other
	var pl := _plate(width)
	var w: float = pl[2]
	var kind := str(p.kind)
	var col: Color = PATH_COL.get(str(p.p), Gothic.GOLD)
	var sides: bool = p.has("mods") or p.has("runes")
	var sd := _sides(w, 0.52) if sides else []
	if sides:
		pl[1].add_child(sd[0])
	var v: VBoxContainer = sd[1] if sides else pl[1]
	var top := _row(14)
	var sg := ["cb", "sgn"] if kind == "sgn" else ["sk", str(p.id)]
	var lit: bool = int(p.get("rk", 0)) > 0 or bool(p.get("lit", false))
	top.add_child(_draw_box(Vector2(84, 84), func(g):
		var c := Vector2(42, 42)
		g.draw_circle(c, 38, col.darkened(0.84))
		if p.has("rk"):
			var mx := int(p["max"])
			for i in mx:
				var a0 := -PI / 2.0 + TAU * i / mx + 0.08
				g.draw_arc(c, 38, a0, a0 + TAU / mx - 0.16, 20, Gothic.GOLD if i < int(p.rk) else Color("3f372e"), 5.0, true)
		else:
			g.draw_arc(c, 38, 0, TAU, 48, Gothic.GOLD if lit else Color("3f372e"), 3.5, true)
		_glyph(g, sg, c, 23.0, col if lit else col.darkened(0.4)), str(p.name) + ("  %d/%d" % [int(p.rk), int(p["max"])] if p.has("rk") else "") + "\n" + str(p.sub)))
	var nm := _col(2)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.add_child(s._label(str(p.name), Gothic.BONE, Gothic.NAME, Gothic.heading_font()))
	var facts := _flow(14)
	facts.add_child(_word(str(p.sub), col.lerp(Gothic.DIM, 0.4), Gothic.NOTE))
	if p.has("mana"):
		facts.add_child(_fact(["cb", "pot_mp"], s.num(p.mana), Color("5f8fe0"), str(p.mana_t)))
	if p.has("cd"):
		facts.add_child(_fact(["sk", "cd"], str(int(p.cd)), Gothic.BONE.darkened(0.15), str(p.cd_t)))
	if p.has("souls"):
		facts.add_child(_fact(["cb", "soul"], str(int(p.souls)), GOOD, str(p.souls_t)))
	if p.has("how") and kind == "sgn":
		facts.add_child(_word(str(p.how), Gothic.DIM))
	nm.add_child(facts)
	top.add_child(nm)
	v.add_child(top)
	if p.has("now_w") and p.has("next"):
		v.add_child(_rank_line(str(p.now_w), str(p.now), Gothic.BONE, w))
		v.add_child(_rank_line(str(p.next_w), str(p.next), Gothic.DIM, w))
	else:
		if p.has("step_w"):
			v.add_child(_word(str(p.step_w), Gothic.GOLD.darkened(0.1)))
		v.add_child(_para(str(p.now)))
	if kind == "cap":
		v.add_child(_meter(str(p.pts_w), clampf(float(p.pts) / maxf(1.0, float(p.need)), 0.0, 1.0), col, "%d/%d" % [int(p.pts), int(p.need)], str(p.how)))
	var foot := _row(8)
	if p.has("btn"):
		foot.add_child(s._btn(p.btn))
	elif p.has("done"):
		foot.add_child(_word("✓ " + str(p.done), Gothic.GOLD, Gothic.TEXT))
	elif p.has("shut"):
		foot.add_child(_word(str(p.shut), Gothic.DIM, Gothic.TEXT))
	v.add_child(foot)
	if not sides:
		return pl[0]
	var r: VBoxContainer = sd[3]
	if p.has("mods"):
		var taken: Array = p.mods.filter(func(m): return m.sel)
		r.add_child(s._label(str(p.mods_h), Gothic.GOLD if p.ask else Gothic.DIM, Gothic.TEXT, Gothic.heading_font()))
		if p.ask:
			r.add_child(_two(p.mods, sd[4]))
		elif not taken.is_empty():
			r.add_child(_two(taken, sd[4]))
		else:   # still ranks away: the two names, what they do on hover
			var f := _flow(14)
			for m in p.mods:
				var l := _word(str(m.name), Gothic.BONE.darkened(0.2), Gothic.TEXT)
				l.mouse_filter = Control.MOUSE_FILTER_STOP
				l.tooltip_text = Gothic.wrap_tip(str(m.name) + "\n" + str(m.desc))
				f.add_child(l)
			r.add_child(f)
	if p.has("runes"):
		var h := _row(10)
		h.add_child(s._label(str(p.runes_h), Gothic.DIM, Gothic.TEXT, Gothic.heading_font(), false))
		if p.has("runes_no"):
			h.add_child(_word(str(p.runes_no), Gothic.DIM, Gothic.TEXT))
		_quiet(h)
		if p.has("runes_tip"):
			h.mouse_filter = Control.MOUSE_FILTER_STOP
			h.tooltip_text = Gothic.wrap_tip(str(p.runes_tip))
		r.add_child(h)
		if not p.runes.is_empty():
			r.add_child(_two(p.runes, sd[4]))
	return pl[0]


func _fact(sg: Array, n: String, col: Color, tip: String) -> Control:   # a sign and its number, the word on hover
	var r := _row(5)
	r.add_child(_draw_box(Vector2(22, 22), func(g): _glyph(g, sg, Vector2(11, 11), 9.0, col)))
	r.add_child(s._label(n, col.lightened(0.2), Gothic.TEXT, Gothic.heading_font(), false))
	_quiet(r)
	r.mouse_filter = Control.MOUSE_FILTER_STOP
	r.tooltip_text = Gothic.wrap_tip(tip)
	return r


func _rank_line(word: String, txt: String, col: Color, _w: float) -> Control:
	var r := _row(10)
	var l := _word(word, col.lerp(Gothic.GOLD, 0.5), Gothic.NOTE)
	l.custom_minimum_size.x = 62
	l.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	r.add_child(l)
	r.add_child(_para(txt, col))
	return r


## The skills' pictures: the actives' are the fight bar's (screens.gd _cb_glyph); the passives, capstones and
## ultimates are drawn here.
func _glyph(ci: CanvasItem, sg: Array, c: Vector2, r: float, col: Color) -> void:
	var g := str(sg[1])
	if str(sg[0]) != "sk":
		s.match_sign(ci, str(sg[0]), g, c, r, col)
		return
	var at := func(pts: Array) -> PackedVector2Array:
		var o := PackedVector2Array()
		for p in pts:
			o.append(c + p * r)
		return o
	match g:
		"bonearmor":   # a breastbone and its ribs
			ci.draw_line(c + Vector2(0, -1) * r, c + Vector2(0, 0.8) * r, col, 3.0)
			for i in 3:
				var y := -0.55 + i * 0.5
				var x := 0.9 - i * 0.12
				ci.draw_polyline(at.call([Vector2(-x * 0.7, y + 0.4), Vector2(-x, y + 0.1), Vector2(-x * 0.6, y - 0.15), Vector2(0, y), Vector2(x * 0.6, y - 0.15), Vector2(x, y + 0.1), Vector2(x * 0.7, y + 0.4)]), col, 2.0)
		"calcify":   # plates of stone over each other
			for i in 3:
				var y := 0.55 - i * 0.55
				var pts: PackedVector2Array = at.call([Vector2(-0.95, y - 0.2), Vector2(0, y - 0.5), Vector2(0.95, y - 0.2), Vector2(0.75, y + 0.3), Vector2(0, y + 0.5), Vector2(-0.75, y + 0.3)])
				ci.draw_colored_polygon(pts, col.darkened(0.5 - i * 0.2))
				pts.append(pts[0])
				ci.draw_polyline(pts, col, 1.5)
		"mastery":   # a crowned skull
			_skull(ci, c + Vector2(0, 0.25) * r, r * 0.72, col)
			ci.draw_colored_polygon(at.call([Vector2(-0.65, -0.5), Vector2(-0.75, -1.1), Vector2(-0.3, -0.8), Vector2(0, -1.2), Vector2(0.3, -0.8), Vector2(0.75, -1.1), Vector2(0.65, -0.5)]), Gothic.GOLD.darkened(0.1) if col.v > 0.5 else col)
		"thrift":   # a hand out of its grave
			ci.draw_arc(c + Vector2(0, 1.15) * r, r * 0.9, PI * 1.12, PI * 1.88, 16, col.darkened(0.3), 3.0)
			ci.draw_line(c + Vector2(0, 0.3) * r, c + Vector2(0, -0.2) * r, col, r * 0.4)
			for i in 4:
				ci.draw_line(c + Vector2(-0.25 + i * 0.17, -0.2) * r, c + Vector2(-0.62 + i * 0.4, -0.95 + absf(i - 1.5) * 0.12) * r, col, 2.0)
		"gravepact":   # two linked rings
			ci.draw_arc(c + Vector2(-0.35, 0) * r, r * 0.58, 0, TAU, 24, col, 2.5, true)
			ci.draw_arc(c + Vector2(0.35, 0) * r, r * 0.58, 0, TAU, 24, col.darkened(0.2), 2.5, true)
		"sanguine":   # a chalice with a drop over it
			ci.draw_colored_polygon(at.call([Vector2(-0.7, -0.25), Vector2(0.7, -0.25), Vector2(0.35, 0.4), Vector2(-0.35, 0.4)]), col)
			ci.draw_line(c + Vector2(0, 0.4) * r, c + Vector2(0, 0.9) * r, col, 2.5)
			ci.draw_line(c + Vector2(-0.45, 0.95) * r, c + Vector2(0.45, 0.95) * r, col, 2.5)
			_drop(ci, c + Vector2(0, -0.7) * r, r * 0.32, col)
		"soulwell":   # a wisp over a well
			ci.draw_arc(c + Vector2(0, 0.55) * r, r * 0.8, 0, PI, 16, col, 2.5)
			ci.draw_line(c + Vector2(-0.9, 0.5) * r, c + Vector2(0.9, 0.5) * r, col, 2.5)
			s._cb_glyph(ci, "soul", c + Vector2(0, -0.35) * r, r * 0.62, col)
		"deathless":   # an hourglass that does not run out
			ci.draw_polyline(at.call([Vector2(-0.65, -0.95), Vector2(0.65, -0.95), Vector2(-0.65, 0.95), Vector2(0.65, 0.95), Vector2(-0.65, -0.95)]), col, 2.0)
			ci.draw_colored_polygon(at.call([Vector2(-0.4, -0.65), Vector2(0.4, -0.65), Vector2(0, -0.08)]), col)
		"scholar":
			s.match_sign(ci, "coin", "rp", c, r, col)
			ci.draw_colored_polygon(at.call([Vector2(-1, -0.6), Vector2(0, -0.4), Vector2(0, 0.8), Vector2(-1, 0.6)]), col.darkened(0.35))
			ci.draw_colored_polygon(at.call([Vector2(1, -0.6), Vector2(0, -0.4), Vector2(0, 0.8), Vector2(1, 0.6)]), col)
		"edge":   # a dripping blade
			s._cb_glyph(ci, "strike", c, r * 0.95, col)
			_drop(ci, c + Vector2(0.55, 0.45) * r, r * 0.3, col)
		"robber":   # a spade
			ci.draw_line(c + Vector2(0, -0.8) * r, c + Vector2(0, 0.2) * r, col.darkened(0.2), 2.5)
			ci.draw_line(c + Vector2(-0.35, -0.9) * r, c + Vector2(0.35, -0.9) * r, col.darkened(0.2), 2.5)
			ci.draw_colored_polygon(at.call([Vector2(-0.5, 0.05), Vector2(0.5, 0.05), Vector2(0.45, 0.6), Vector2(0, 1.05), Vector2(-0.45, 0.6)]), col)
		"pest":   # a fly
			ci.draw_colored_polygon(at.call([Vector2(0, -0.2), Vector2(-0.95, -0.7), Vector2(-0.85, 0.15)]), col.darkened(0.3))
			ci.draw_colored_polygon(at.call([Vector2(0, -0.2), Vector2(0.95, -0.7), Vector2(0.85, 0.15)]), col.darkened(0.3))
			ci.draw_circle(c + Vector2(0, -0.45) * r, r * 0.27, col)
			ci.draw_colored_polygon(at.call([Vector2(-0.3, -0.2), Vector2(0.3, -0.2), Vector2(0.27, 0.5), Vector2(0, 0.95), Vector2(-0.27, 0.5)]), col)
		"rot":   # drops of rot
			_drop(ci, c + Vector2(-0.35, 0.1) * r, r * 0.6, col)
			_drop(ci, c + Vector2(0.55, 0.45) * r, r * 0.35, col.darkened(0.2))
		"bone1", "bone2":   # a ward of bone; barbed
			s._cb_glyph(ci, "ward", c, r * 0.8, col)
			if g == "bone2":
				for i in 8:
					var u := Vector2.from_angle(i * TAU / 8)
					ci.draw_line(c + u * r * 0.85, c + u * r * 1.25, col, 2.0)
			else:
				ci.draw_line(c + Vector2(0, -0.4) * r, c + Vector2(0, 0.35) * r, col, 2.0)
		"blood1", "blood2":   # a drop; a drop that feeds three
			_drop(ci, c + Vector2(0, -0.1 if g == "blood1" else -0.35) * r, r * (0.8 if g == "blood1" else 0.55), col)
			if g == "blood2":
				for x in [-0.7, 0.0, 0.7]:
					ci.draw_circle(c + Vector2(x, 0.8) * r, r * 0.2, col)
		"frost1", "frost2":   # a crystal; a snowflake
			if g == "frost1":
				ci.draw_colored_polygon(at.call([Vector2(0, -1), Vector2(0.55, -0.25), Vector2(0.35, 0.9), Vector2(-0.35, 0.9), Vector2(-0.55, -0.25)]), col.darkened(0.25))
				ci.draw_polyline(at.call([Vector2(0, -1), Vector2(0, 0.9)]), col.lightened(0.3), 1.5)
			else:
				s._cb_glyph(ci, "chill", c, r, col)
		"rot1", "rot2":   # a skull; a skull that spills its rot
			_skull(ci, c - Vector2(0, 0.0 if g == "rot1" else 0.25) * r, r * (0.85 if g == "rot1" else 0.7), col)
			if g == "rot2":
				for x in [-0.6, 0.0, 0.6]:
					_drop(ci, c + Vector2(x, 0.8) * r, r * 0.22, col)
		"toll":   # a bell
			ci.draw_colored_polygon(at.call([Vector2(-0.3, -0.75), Vector2(0.3, -0.75), Vector2(0.5, 0.2), Vector2(0.85, 0.6), Vector2(-0.85, 0.6), Vector2(-0.5, 0.2)]), col)
			ci.draw_circle(c + Vector2(0, 0.8) * r, r * 0.2, col)
			ci.draw_arc(c + Vector2(0, -0.85) * r, r * 0.17, 0, TAU, 12, col, 2.0)
		"rise":   # a skull lifted up
			_skull(ci, c + Vector2(0, 0.35) * r, r * 0.65, col)
			_arrow(ci, c + Vector2(-0.8, 0) * r, Vector2(0, -1), col, r * 0.6)
			_arrow(ci, c + Vector2(0.8, 0) * r, Vector2(0, -1), col, r * 0.6)
		"prison":   # a wisp behind bars
			s._cb_glyph(ci, "soul", c, r * 0.6, col.darkened(0.2))
			for x in [-0.75, -0.25, 0.25, 0.75]:
				ci.draw_line(c + Vector2(x, -0.9) * r, c + Vector2(x, 0.9) * r, col, 2.0)
			ci.draw_line(c + Vector2(-0.9, -0.9) * r, c + Vector2(0.9, -0.9) * r, col, 2.0)
			ci.draw_line(c + Vector2(-0.9, 0.9) * r, c + Vector2(0.9, 0.9) * r, col, 2.0)
		"requiem":   # two blades crossed
			for x in [-1.0, 1.0]:
				ci.draw_line(c + Vector2(-0.8 * x, 0.85) * r, c + Vector2(0.75 * x, -0.9) * r, col, 3.0)
				ci.draw_line(c + Vector2(-0.8 * x, 0.35) * r, c + Vector2(-0.3 * x, 0.85) * r, col, 2.0)
		"longname":   # a scroll, its name too long for it
			ci.draw_polyline(at.call([Vector2(-0.6, -0.9), Vector2(0.6, -0.9), Vector2(0.6, 0.9), Vector2(-0.6, 0.9), Vector2(-0.6, -0.9)]), col, 2.0)
			for i in 4:
				ci.draw_line(c + Vector2(-0.38, -0.55 + i * 0.36) * r, c + Vector2(0.38 if i < 3 else 0.05, -0.55 + i * 0.36) * r, col, 2.0)
		"cd":   # a clock's face
			ci.draw_arc(c, r * 0.9, 0, TAU, 28, col, 2.0, true)
			ci.draw_line(c, c + Vector2(0, -0.6) * r, col, 2.0)
			ci.draw_line(c, c + Vector2(0.42, 0.2) * r, col, 2.0)
		_:
			s._cb_glyph(ci, g, c, r, col)


func _skull(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:
	ci.draw_circle(c + Vector2(0, -0.15) * r, r * 0.8, col)
	ci.draw_rect(Rect2(c + Vector2(-0.42, 0.3) * r, Vector2(0.84, 0.62) * r), col)
	for x in [-0.32, 0.32]:
		ci.draw_circle(c + Vector2(x, -0.08) * r, r * 0.23, Color("0b0908"))
	ci.draw_line(c + Vector2(-0.13, 0.55) * r, c + Vector2(-0.13, 0.92) * r, Color("0b0908"), 1.0)
	ci.draw_line(c + Vector2(0.13, 0.55) * r, c + Vector2(0.13, 0.92) * r, Color("0b0908"), 1.0)


func _drop(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:
	ci.draw_circle(c + Vector2(0, 0.3) * r, r * 0.68, col)
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -1.1) * r, c + Vector2(0.62, 0.08) * r, c + Vector2(-0.62, 0.08) * r]), col)


# ------------------------------------------------------------------ gear
func _gear_page(d: Dictionary, width: float) -> Control:
	var v := _col()
	s._news(d, v)
	var sd := _sides(width, 0.52)
	v.add_child(sd[0])
	var head: Control = s._head_row(_head(d), d.get("los", []).map(_banner))
	head.custom_minimum_size.y = 40
	sd[1].add_child(head)
	sd[1].add_child(_figure(d, sd[2]))
	if d.has("pan"):
		sd[1].add_child(_gear_card(d.pan, sd[2]))
	if d.has("behind"):
		sd[3].add_child(_behind(d, sd[4]))
	sd[3].add_child(_bag(d, sd[4]))
	return v


static var _behind_at := 0   # which rowful of them is on show (each drawing makes this object anew)

func _behind(d: Dictionary, w: float) -> Control:   # R117: what the bag had no room for: one row, a press takes a piece; the tile at its end turns to the next rowful
	const T := 60.0
	var v := _col(7)
	var list: Array = d.behind
	var fit := maxi(2, int((w + 5.0) / (T + 5.0)))
	if list.size() > fit:
		fit -= 1
	var pages := ceili(list.size() / float(fit))
	_behind_at = mini(_behind_at, pages - 1)
	v.add_child(s._label("%s %d" % [str(d.behind_h), list.size()], Gothic.GOLD, Gothic.HEAD, Gothic.heading_font(), false))
	var r := _row(5)
	v.add_child(r)
	for t in list:
		r.add_child(_bag_tile(t, T))
	var turn := func():
		for i in list.size():
			@warning_ignore("integer_division")
			r.get_child(i).visible = i / fit == _behind_at
	turn.call()
	if pages > 1:
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(T, T)
		b.tooltip_text = main.T("Next")
		s._tile_look(b, false, Gothic.GOLD)
		_over(b, func(g):
			_arrow(g, Vector2(T / 2.0, 23), Vector2.RIGHT, Gothic.GOLD, 10.0)
			g.draw_string(Gothic.body_font(), Vector2(0, 50), "%d/%d" % [_behind_at + 1, pages], HORIZONTAL_ALIGNMENT_CENTER, T, Gothic.NOTE, Gothic.BONE))
		b.pressed.connect(func():
			Sound.play("click")
			_behind_at = (_behind_at + 1) % pages
			turn.call()
			b.get_child(-1).queue_redraw())
		r.add_child(b)
	return v


func _bag_tile(t: Dictionary, px: float) -> Button:   # a piece as its picture
	var b := _press_btn(t, Vector2(px, px))
	var fr := _quiet(main._pic_frame(t.ic, 46))
	fr.position = Vector2(5, 5)
	b.add_child(fr)
	_marks(b, t, Vector2(5, 5), 50.0)
	return b


func _figure(d: Dictionary, w: float) -> Control:   # you, turning, your three pieces beside you, the sets they wake
	var r := _row(8)
	var fig := PanelContainer.new()
	var size := Vector2(minf(180.0, w * 0.42), 202)
	fig.custom_minimum_size = size + Vector2(2, 2)
	fig.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	fig.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	fig.tree_entered.connect(func(): main.seat_hero_figure.call_deferred(fig, size))
	r.add_child(fig)
	fig.mouse_filter = Control.MOUSE_FILTER_STOP
	var can := func(_at, x) -> bool: return x is Dictionary and x.has("bag")
	var drop := func(_at, x) -> void:
		main._press("mkpick", "gear|b:" + str(x.bag))
		main._press("equip", str(x.bag))
	fig.set_drag_forwarding(Callable(), can, drop)
	var side := _col(6)
	side.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r.add_child(side)
	var iw := w - size.x - 10.0
	for t in d.worn:
		var b := _worn_row(t, iw)
		b.set_drag_forwarding(_drag_from(b, t, "worn"), can, drop)
		side.add_child(b)
	if not d.sets.is_empty():
		var f := _flow(5)
		for x in d.sets:
			f.add_child(_set_chip(x))
		side.add_child(f)
	return r


func _drag_from(b: Button, t: Dictionary, what: String) -> Callable:
	return func(_at):
		if t.get("empty", false):
			return null
		var prev: Control = main._pic_frame(t.get("ic", {}), 50)
		prev.modulate.a = 0.8
		b.set_drag_preview(prev)
		return {what: t.get("u", t.slot)}


func _tier(t: Dictionary) -> Color:
	return main.TIER_COL[clampi(int(t.get("tier", 0)), 0, main.TIER_COL.size() - 1)]


func _worn_row(t: Dictionary, w: float) -> Button:   # a place on you: the piece's picture, its name in its tier's colour
	var b := _press_btn(t, Vector2(minf(w, 260.0), 60))
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var empty := bool(t.get("empty", false))
	if empty:
		_over(b, func(g):
			g.draw_rect(Rect2(6, 6, 42, 42), Color("0b0908"))
			g.draw_rect(Rect2(6, 6, 42, 42), Color("3a342c"), false, 1.5)
			s._hf_glyph(g, str(t.g[1]), Vector2(27, 27), 12.0, false, false))
	else:
		var fr := _quiet(main._pic_frame(t.ic, 38))
		fr.position = Vector2(5, 6)
		b.add_child(fr)
		_marks(b, t, Vector2(5, 6), 42.0)
	for x in [[str(t.name) if not empty else str(t.slot_w), _tier(t).lerp(Gothic.BONE, 0.2) if not empty else Gothic.DIM, Gothic.TEXT, 2 if not empty else 20, Gothic.heading_font(), 38 if not empty else 20]] + ([[str(t.slot_w), Gothic.DIM, Gothic.NOTE, 38, Gothic.body_font(), 20]] if not empty else []):
		var l: Label = s._over_label(b, x[0], x[1], x[2], Rect2(0, x[3], 0, x[5]), x[4])
		if x[5] > 30:
			_two_lines(l)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		l.offset_left = 58
		l.offset_right = -6
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return b


func _marks(b: Control, t: Dictionary, at: Vector2, px: float) -> void:   # on a piece's picture: locked, a spirit in it, awakened
	_over(b, func(g):
		var e := at + Vector2(px, px)
		if t.get("lk", false) and not t.get("uq", false):
			_lock(g, Vector2(e.x - 6, at.y + 6), 5.5, Gothic.GOLD, true)
		if t.get("gem", false):
			g.draw_circle(e - Vector2(6, 6), 7.5, Color("0b0908"))
			s._cb_glyph(g, "soul", e - Vector2(6, 6), 5.5, Color("a8d0e6"))
		if str(t.get("aw", "")) != "":
			g.draw_string_outline(Gothic.heading_font(), at + Vector2(2, px - 1), str(t.aw), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, 5, Color("0b0908"))
			g.draw_string(Gothic.heading_font(), at + Vector2(2, px - 1), str(t.aw), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.GOLD))


func _lock(ci: CanvasItem, c: Vector2, r: float, col: Color, shut: bool) -> void:
	ci.draw_circle(c, r * 1.45, Color("0b0908"))
	ci.draw_rect(Rect2(c + Vector2(-0.75, -0.1) * r, Vector2(1.5, 1.05) * r), col)
	ci.draw_arc(c + Vector2(0 if shut else 0.5, -0.15) * r, r * 0.5, PI, TAU, 12, col, maxf(1.5, r * 0.22))


func _set_chip(x: Dictionary) -> Control:   # a set that wakes: its name, a pip a piece; what it gives on hover
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	var full := int(x.c) >= 3
	sb.bg_color = Color(0.5, 0.36, 0.12, 0.16)
	sb.border_color = Gothic.GOLD if full else Gothic.GOLD.darkened(0.5)
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	sb.content_margin_left = 7
	sb.content_margin_right = 7
	p.add_theme_stylebox_override("panel", sb)
	p.tooltip_text = Gothic.wrap_tip(str(x.tip))
	var r := _row(6)
	r.add_child(_word(str(x.n), Gothic.GOLD if full else Gothic.BONE, Gothic.NOTE))
	r.add_child(_draw_box(Vector2(32, 14), func(g):
		for i in 3:
			if i < int(x.c):
				g.draw_circle(Vector2(6 + i * 10, 7), 3.5, Gothic.GOLD)
			else:
				g.draw_arc(Vector2(6 + i * 10, 7), 3.5, 0, TAU, 14, Gothic.DIM.darkened(0.3), 1.2)))
	p.add_child(_quiet(r))
	return p


func _banner(t: Dictionary) -> Button:   # a loadout: a hanging banner with its number, bare when nothing is saved in it
	var b := _press_btn(t, Vector2(34, 36))
	var full := not bool(t.empty)
	var bc := Gothic.GOLD if full else Gothic.DIM.darkened(0.2)
	_over(b, func(g):
		g.draw_line(Vector2(6, 4), Vector2(28, 4), bc.darkened(0.3), 2.0)
		g.draw_colored_polygon(PackedVector2Array([Vector2(8, 5), Vector2(26, 5), Vector2(26, 33), Vector2(17, 27), Vector2(8, 33)]), Gothic.CRIMSON if full else Color("241f1a"))
		g.draw_string(Gothic.heading_font(), Vector2(8, 21), str(int(t.i)), HORIZONTAL_ALIGNMENT_CENTER, 18, Gothic.NOTE, bc))
	return b


func _bag(d: Dictionary, w: float) -> Control:   # the bag: its pieces as pictures, the slot's sign and the order over them, clearing out under them
	var v := _col(7)
	var full := int(d.held) >= int(d.cap)
	var right := []
	if d.has("dust"):
		right.append(_sum(float(d.dust), "dust", false, str(d.dust_t)))
	var head: Control = s._head_row(s._label("%s %d/%d" % [str(d.bag_h), int(d.held), int(d.cap)], main.BAD if full else Gothic.GOLD, Gothic.HEAD, Gothic.heading_font(), false), right)
	head.custom_minimum_size.y = 33
	v.add_child(head)
	if d.has("sorts"):
		var tr := _row(4)
		for t in d.shows:
			tr.add_child(_sign_tile(t, Vector2(36, 30), func(ci, c, col): _tool_glyph(ci, str(t.g), c, col)))
		var sp := Control.new()
		sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tr.add_child(sp)
		for t in d.sorts:
			tr.add_child(_sign_tile(t, Vector2(36, 30), func(ci, c, col): _tool_glyph(ci, str(t.g), c, col)))
		v.add_child(tr)
	var hold := PanelContainer.new()   # the bag's own ground: what is worn can be dropped on it
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("100d0a")
	sb.border_color = Color("2e2822")
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(6)
	hold.add_theme_stylebox_override("panel", sb)
	v.add_child(hold)
	var can := func(_at, x) -> bool: return x is Dictionary and x.has("worn") and not full
	var drop := func(_at, x) -> void: main._press("unequip", str(x.worn))
	hold.set_drag_forwarding(Callable(), can, drop)
	if d.has("none"):
		hold.add_child(_para(str(d.none), Gothic.DIM))
	else:
		const T := 60.0
		var cols := maxi(1, int((w - 14.0 + 5.0) / (T + 5.0)))
		var g := GridContainer.new()
		g.columns = cols
		g.add_theme_constant_override("h_separation", 5)
		g.add_theme_constant_override("v_separation", 5)
		for t in d.bag:
			var b := _bag_tile(t, T)
			b.set_drag_forwarding(_drag_from(b, {"ic": t.ic, "slot": t.slot, "u": t.u}, "bag"), can, drop)
			g.add_child(b)
		hold.add_child(g)
	var bulk: Array = d.get("bulk", [])
	if not bulk.is_empty():
		var f := _flow(6)
		for b in bulk:
			f.add_child(_tidy(s._btn(b)))
		v.add_child(f)
	return v


func _tool_glyph(ci: CanvasItem, g: String, c: Vector2, col: Color) -> void:   # the bag's orders and filters, a piece's small deeds
	if g.begins_with("gear:"):
		var k := g.get_slice(":", 1)
		s._cb_glyph(ci, {"weapon": "strike", "armor": "guard", "relic": "ult"}.get(k, "sgn"), c, 9.0, col)
		return
	match g:
		"all":   # four squares
			for x in [-6, 1]:
				for y in [-6, 1]:
					ci.draw_rect(Rect2(c + Vector2(x, y), Vector2(5, 5)), col)
		"tier":   # a star: the finest first
			var pts := PackedVector2Array()
			for i in 10:
				pts.append(c + Vector2.from_angle(-PI / 2.0 + i * TAU / 10) * (10.0 if i % 2 == 0 else 4.5))
			ci.draw_colored_polygon(pts, col)
		"slot":   # a shelf a kind
			for i in 3:
				ci.draw_rect(Rect2(c + Vector2(-9, -7 + i * 6), Vector2(4, 3)), col)
				ci.draw_line(c + Vector2(-2, -5.5 + i * 6), c + Vector2(9, -5.5 + i * 6), col, 2.0)
		"new":   # an hour
			_glyph(ci, ["sk", "cd"], c, 9.0, col)
		"lock":
			_lock(ci, c, 7.0, col, true)
		"open":
			_lock(ci, c, 7.0, col, false)
		"salv":   # a hammer
			ci.draw_line(c + Vector2(-7, 8), c + Vector2(3, -3), col, 3.0)
			ci.draw_line(c + Vector2(-3, -7), c + Vector2(8, 3), col, 6.0)
		"toss":   # thrown out
			ci.draw_line(c + Vector2(-6, -6), c + Vector2(6, 6), col, 3.0)
			ci.draw_line(c + Vector2(6, -6), c + Vector2(-6, 6), col, 3.0)
		"heal":
			s._cb_glyph(ci, "mend", c, 9.0, col)
		"deep":   # claws
			for i in 3:
				ci.draw_line(c + Vector2(-9 + i * 6, -8), c + Vector2(-3 + i * 6, 8), col, 2.5)
		"rit":
			s._cb_glyph(ci, "sgn", c, 9.0, col)
		"swap":
			_order_glyph(ci, "swap", c, col)


func _gear_card(p: Dictionary, width: float) -> Control:   # the open piece, or loadout
	var kind := str(p.kind)
	if kind == "lo":
		return _loadout(p, width)
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var w: float = pl[2]
	if kind == "none":
		v.add_child(_para(str(p.t), Gothic.DIM))
		return pl[0]
	var tc := _tier(p)
	var top := _row(12)
	var fr: Control = Gothic.hint(main._pic_frame(p.ic, 58), str(p.name) + "\n" + " · ".join(PackedStringArray(p.tags)))
	fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(fr)
	var nm := _col(1)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.add_child(s._label(str(p.name), tc.lerp(Gothic.BONE, 0.15), Gothic.NAME, Gothic.heading_font()))
	nm.add_child(s._label(" · ".join(PackedStringArray(p.tags)), Gothic.DIM, Gothic.NOTE))
	top.add_child(nm)
	for k in ["lock", "salv", "toss"]:
		if p.has(k):
			var t: Dictionary = p[k]
			var g := "open" if k == "lock" and not t.sel else str(t.g)
			var b := _sign_tile(t, Vector2(34, 32), func(ci, c, col): _tool_glyph(ci, g, c, col))
			b.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			top.add_child(b)
	v.add_child(top)
	var bb := _col(2)
	main._page.render(bb, p.body, w)
	v.add_child(bb)
	if p.has("swap"):
		v.add_child(s._sub(str(p.swap.h1)))
		v.add_child(_step(p.swap.out, w))
		v.add_child(s._sub(str(p.swap.h2)))
		v.add_child(_step(p.swap["in"], w))
	if not p.rows.is_empty() or p.has("add") or p.has("note"):   # the workbench is open: a bonus line a row, what can be done to it at its end
		for r in p.rows:
			var h := _flow(6)
			var l := _word(str(r.t), GOOD, Gothic.NOTE)
			l.custom_minimum_size.x = 128
			h.add_child(l)
			for b in r.btns:
				h.add_child(_tidy(s._btn(b)))
			if str(r.best) != "":
				h.add_child(_word(str(r.best), Gothic.DIM, Gothic.NOTE))
			v.add_child(h)
		if p.has("add"):
			v.add_child(_tidy(s._btn(p.add)))
		if p.has("note"):
			v.add_child(_para(str(p.note), Gothic.DIM, Gothic.NOTE))
	if not p.btns.is_empty():
		var f := _flow(6)
		for b in p.btns:
			var x: Button = s._btn(b)
			if not b.get("primary", false):
				_tidy(x)
			if x.get_combined_minimum_size().x > w:   # longer than the card: on two lines
				x.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				x.custom_minimum_size.x = w - 4.0
			if b.get("sel", false):
				x.add_theme_stylebox_override("normal", main._sel_box)
			f.add_child(x)
		v.add_child(f)
	return pl[0]


func _loadout(p: Dictionary, width: float) -> Control:
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	v.add_child(s._label(str(p.name), Gothic.GOLD, Gothic.NAME, Gothic.heading_font()))
	if p.empty:
		v.add_child(_word(str(p.t), Gothic.DIM))
	else:
		var r := _row(8)
		for g in p.gear:
			var f: Control
			if g.has("ic"):
				f = main._pic_frame(g.ic, 44)
				_quiet(f)
				f.mouse_filter = Control.MOUSE_FILTER_STOP
				f.tooltip_text = str(g.name)
			else:
				f = _draw_box(Vector2(48, 48), func(ci):
					ci.draw_rect(Rect2(1, 1, 46, 46), Color("3a342c"), false, 1.5)
					s._hf_glyph(ci, str(g.g[1]), Vector2(24, 24), 12.0, false, false), str(g.name))
			r.add_child(f)
		r.add_child(_draw_box(Vector2(26, 26), func(ci): _skull(ci, Vector2(13, 13), 10.0, Gothic.BONE)))
		var a := _word(str(p.army), Gothic.BONE)
		a.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		r.add_child(a)
		v.add_child(r)
	if p.has("rest"):
		var bb := _col(2)
		main._page.render(bb, p.rest, pl[2])
		v.add_child(bb)
	else:
		v.add_child(_acts(p.btns))
	return pl[0]


# ------------------------------------------------------------------ the Heartforge
func _forge(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	if d.has("empty"):
		v.add_child(_para(str(d.empty), Gothic.DIM))
	else:
		var sd := _sides(width, 0.56)
		v.add_child(sd[0])
		for st in d.steps:
			sd[1].add_child(s._sub(str(st.h)))
			sd[1].add_child(_step(st, sd[2]))
		sd[3].add_child(_anvil(d.anvil, sd[4]))
	for f in d.side:
		v.add_child(_side_forge(f, width))
	return v


func _step(st: Dictionary, w: float) -> Control:
	var tiles: Array = st.tiles
	if str(st.id) == "heart":
		return s._shelf(tiles, w, 92.0, 48.0)
	var cols := 3 if str(st.id) == "slot" else 2
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var tw := floorf((w - 6.0 * (cols - 1)) / cols)
	for t in tiles:
		var b := _press_btn(t, Vector2(tw, 40))
		var on := bool(t.on)
		_over(b, func(ci): s._hf_glyph(ci, str(t.g[1]), Vector2(20, 20), 10.0, bool(t.sel), on))
		var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel else Gothic.BONE, Gothic.NOTE, Rect2(0, 10, 0, 20), Gothic.body_font())
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		l.offset_left = 38
		l.offset_right = -4
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		if b.tooltip_text == "":
			b.tooltip_text = str(t.name)
		g.add_child(b)
	return g


func _anvil(a: Dictionary, width: float) -> Control:   # the heart into its place, the lines in their sockets, what it takes, Forge
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var top := _row(10)
	top.alignment = BoxContainer.ALIGNMENT_CENTER
	var fr: Control = Gothic.hint(main._pic_frame(a.ic, 72), str(a.boss))
	_over(fr.get_child(0), func(g): s._ws_glyph(g, "co", Vector2(62, 60), 9.0, Color("c0302a")))
	top.add_child(fr)
	top.add_child(_draw_box(Vector2(40, 30), func(g): _arrow(g, Vector2(20, 15), Vector2(1, 0), Gothic.GOLD.darkened(0.2), 16.0), L_UiSigns.word("arrow") + ": " + str(a.slot_w)))
	top.add_child(_draw_box(Vector2(76, 76), func(g):
		g.draw_rect(Rect2(1, 1, 74, 74), Color("0b0908"))
		g.draw_rect(Rect2(1, 1, 74, 74), Gothic.GOLD.darkened(0.3), false, 2.0)
		s._hf_glyph(g, "gear:" + str(a.slot), Vector2(38, 38), 24.0, true, true)
		g.draw_string(Gothic.heading_font(), Vector2(6, 19), str(a.rank), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, s._rank_col(int(a.ri))), str(a.slot_w)))
	v.add_child(top)
	var nm: Label = s._label(str(a.boss) + " · " + str(a.slot_w), Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
	nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(nm)
	for i in int(a.want):
		var has: bool = i < a.socks.size()
		var r := _row(10)
		r.add_child(_draw_box(Vector2(26, 26), func(g):
			g.draw_circle(Vector2(13, 13), 12, Color("0b0908"))
			g.draw_arc(Vector2(13, 13), 12, 0, TAU, 28, Gothic.GOLD.darkened(0.2) if has else Color("4a4035"), 1.5, true)
			if has:
				s._hf_glyph(g, str(a.socks[i].g), Vector2(13, 13), 7.0, true, true), str(a.socks[i].t) if has else str(a.slot_w)))
		r.add_child(_word(str(a.socks[i].t) if has else "—", GOOD if has else Gothic.DIM.darkened(0.2), Gothic.TEXT))
		v.add_child(r)
	if a.has("pw"):
		var r := _row(10)
		var g := _draw_box(Vector2(26, 26), func(g): s._cb_glyph(g, "ult", Vector2(13, 13), 11.0, Gothic.GOLD), str(a.pw.n))
		g.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		r.add_child(g)
		r.add_child(_para(str(a.pw.n) + ": " + str(a.pw.d), Gothic.BONE, Gothic.NOTE))
		v.add_child(r)
	var foot := _row(12)
	foot.add_child(s._btn(a.btn))
	foot.add_child(_sum(float(a.gold), "gold", bool(a.poor)))
	foot.add_child(_sum(float(a.dust), "dust", bool(a.poor_d)))
	v.add_child(foot)
	if str(a.why) != "":
		v.add_child(_para(str(a.why), Color("e0a040"), Gothic.NOTE))
	return pl[0]


func _side_forge(f: Dictionary, width: float) -> Control:   # the abyssal or the Delver forge: what it takes, a line a row, the three places at its end
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var right := [_sum(float(f.gold), "gold")]
	var held := _row(5)
	held.add_child(_draw_box(Vector2(22, 22), func(g): s._coin_glyph(g, str(f.coin), Vector2(11, 11), 9.0, s.COIN_COL[str(f.coin)])))
	held.add_child(s._label("%d/%d" % [int(f.have), int(f.need)], Gothic.BONE if int(f.have) >= int(f.need) else main.BAD, Gothic.TEXT, Gothic.heading_font(), false))
	_quiet(held)
	held.mouse_filter = Control.MOUSE_FILTER_STOP
	held.tooltip_text = str(f.tip)
	right.push_front(held)
	v.add_child(s._head_row(s._head_hint(s._label(str(f.h), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), false), str(f.q)), right))
	for l in f.lines:
		var r := _row(8)
		var c := _col(0)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.add_child(s._label(str(l.n), Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
		c.add_child(_para(str(l.d), Gothic.DIM, Gothic.NOTE))
		r.add_child(c)
		for t in l.tiles:
			var b := _sign_tile(t, Vector2(62, 46), func(ci, at, col): _tool_glyph(ci, str(t.g), at, col), str(t.label))
			b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			r.add_child(b)
		v.add_child(r)
	return pl[0]


# ------------------------------------------------------------------ brewing
func _part_sign(role: String) -> Array:
	return ["own", "heart"] if role == "heart" else _role_sign(role)


func _part_col(role: String) -> Color:
	return Color("c8382e") if role == "heart" else s.ROLE_COL.get(role, Gothic.BONE)


func _brewing(d: Dictionary, width: float) -> Control:
	var v := _col()
	var parts := []
	for p in d.parts:
		var r := _row(5)
		var col := _part_col(str(p.role)) if int(p.n) > 0 else Gothic.DIM.darkened(0.3)
		r.add_child(_draw_box(Vector2(26, 26), func(g): s._sign_disc(g, _part_sign(str(p.role)), Vector2(13, 13), 12.0, col)))
		r.add_child(s._label(s.num(p.n), Gothic.BONE if int(p.n) > 0 else Gothic.DIM, Gothic.TEXT, Gothic.heading_font(), false))
		_quiet(r)
		r.mouse_filter = Control.MOUSE_FILTER_STOP
		r.tooltip_text = str(p.tip)
		parts.append(r)
	v.add_child(s._head_row(_head(d), parts))
	s._news(d, v)
	var sd := _sides(width, 0.63)
	v.add_child(sd[0])
	for sec in d.secs:
		var row := _row(8)
		var h: Label = s._label(str(sec.h), s.BREW_COL.get(str(sec.kind), Gothic.BONE).lerp(Gothic.DIM, 0.35), Gothic.NOTE, Gothic.heading_font())
		h.custom_minimum_size.x = 90
		s._fit(h)
		h.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(h)
		var n := 5
		var tw := floorf((sd[2] - 98.0 - 4.0 * (n - 1)) / n)
		var g := GridContainer.new()
		g.columns = n
		g.add_theme_constant_override("h_separation", 4)
		g.add_theme_constant_override("v_separation", 4)
		for t in sec.tiles:
			g.add_child(_vessel_tile(t, tw))
		row.add_child(g)
		sd[1].add_child(row)
	sd[3].add_child(_recipe(d.pan, sd[4]))
	return v


func _vessel_tile(t: Dictionary, w: float) -> Button:   # a recipe: its vessel (lit when you can brew it), its name, a pip each one you hold
	var b := _press_btn(t, Vector2(w, 90))
	var kind := str(t.kind)
	var col: Color = s.BREW_COL.get(kind, Gothic.BONE)
	var have := int(t.have)
	var cap := int(t.cap)
	var dim := not bool(t.can) and have == 0
	_over(b, func(g):
		s._vessel(g, kind, Vector2(w / 2.0, 25), 14.0, col.darkened(0.55) if dim else col)
		var step := minf(11.0, (w - 12.0) / maxf(1.0, cap))
		var x := (w - step * cap) / 2.0
		for i in cap:
			g.draw_rect(Rect2(x + i * step + 1, 82, step - 3, 4), col if i < have else Color("352e27"))
		if t.can and have < cap:
			_mark_plus(g, Vector2(w - 12, 12)))
	var l: Label = s._over_label(b, str(t.name), Gothic.GOLD if t.sel else (Gothic.DIM if dim else Gothic.BONE), Gothic.NOTE, Rect2(1, 43, 0, 36), Gothic.body_font())
	_two_lines(l)
	return b


func _mark_plus(g: CanvasItem, p: Vector2) -> void:
	g.draw_line(p + Vector2(-5, 0), p + Vector2(5, 0), Gothic.GOLD, 2.5)
	g.draw_line(p + Vector2(0, -5), p + Vector2(0, 5), Gothic.GOLD, 2.5)


func _recipe(p: Dictionary, width: float) -> Control:   # the open recipe: what it does, what it takes against what you hold, Brew
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var kind := str(p.kind)
	var col: Color = s.BREW_COL.get(kind, Gothic.BONE)
	var top := _row(12)
	top.add_child(_draw_box(Vector2(52, 60), func(g): s._vessel(g, kind, Vector2(26, 30), 21.0, col), str(p.name)))
	var nm := _col(4)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.add_child(s._label(str(p.name), Gothic.BONE, Gothic.NAME, Gothic.heading_font()))
	nm.add_child(_word("%s: %d/%d" % [str(p.stock_w), int(p.have), int(p.cap)], Gothic.DIM))
	top.add_child(nm)
	v.add_child(top)
	v.add_child(_para(str(p.desc)))
	for n in p.needs:
		var r := _row(8)
		var role := str(n.role)
		var pc := _part_col(role)
		r.add_child(_draw_box(Vector2(24, 24), func(g): s._sign_disc(g, _part_sign(role), Vector2(12, 12), 11.0, pc), str(n.w)))
		var ok := int(n.have) >= int(n.need)
		var m := _meter(str(n.w), clampf(float(n.have) / maxf(1.0, float(n.need)), 0.0, 1.0), pc if ok else pc.darkened(0.35), "%d/%d" % [int(n.have), int(n.need)])
		m.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		(m.get_child(0) as Control).custom_minimum_size.x = 76
		r.add_child(m)
		v.add_child(r)
	if p.has("from"):
		v.add_child(_para(str(p.from), Gothic.DIM, Gothic.NOTE))
	var foot := _row(12)
	foot.add_child(s._btn(p.btn))
	if float(p.gold) > 0.0:
		foot.add_child(_sum(float(p.gold), "gold", bool(p.poor)))
	v.add_child(foot)
	return pl[0]


# ------------------------------------------------------------------ scars
func _scars(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	if d.has("empty"):
		v.add_child(_para(str(d.empty), Gothic.DIM))
		return v
	if d.has("new"):
		v.add_child(_para(str(d.new_h), Color("e0a040")))
		var n: Dictionary = d.new.duplicate()
		n["orders"] = []
		var c := _scar_row(n, width, Color("e0a040"))
		v.add_child(c)
		var r := _row()
		r.add_child(s._btn(d.fade))
		v.add_child(r)
	for x in d.rows:
		v.add_child(_scar_row(x, width, Gothic.GOLD.darkened(0.3) if x.rit else Gothic.BLOOD.darkened(0.3)))
	v.add_child(_deaths(d, width))
	return v


func _scar_row(x: Dictionary, width: float, edge: Color) -> Control:   # one line: the claw's mark, its name, the bane against the boon, its orders
	var box: PanelContainer = s._card_box(edge, 3)
	var iw := width - box.get_theme_stylebox("panel").get_minimum_size().x
	var slim := iw < 640.0   # a narrow page: the name, then what it does, then its orders, under each other
	var h := _row(12)
	box.add_child(h)
	var rit := bool(x.rit)
	var deep := bool(x.deep)
	h.add_child(_draw_box(Vector2(46, 46), func(g):
		var c := Vector2(23, 23)
		g.draw_circle(c, 21, Color("120d0b"))
		g.draw_arc(c, 21, 0, TAU, 40, Gothic.GOLD if rit else Gothic.BLOOD.darkened(0.2), 2.0)
		var n := 4 if deep else 3
		for i in n:
			var px := -9.0 + i * 18.0 / (n - 1)
			g.draw_line(c + Vector2(px - 5, -11), c + Vector2(px + 5, 11), Gothic.BLOOD.lightened(0.15), 3.0 if deep else 2.5), str(x.from)))
	var nm := _col(1)
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.custom_minimum_size.x = 140
	var nl: Label = s._label(str(x.name), Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
	nl.tooltip_text = str(x.from)
	nl.mouse_filter = Control.MOUSE_FILTER_PASS
	nm.add_child(nl)
	if not x.tags.is_empty():
		nm.add_child(s._label(" · ".join(PackedStringArray(x.tags)), Gothic.GOLD if rit else Gothic.DIM, Gothic.NOTE))
	h.add_child(nm)
	var facts := _col(3)
	facts.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	facts.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for t in [["bane", "▼", Gothic.BLOOD.lightened(0.3)], ["boon", "▲", GOOD]]:
		var r := _row(6)
		r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var way := _word(t[1], t[2], Gothic.NOTE)
		way.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		Gothic.hint(way, L_UiSigns.word(t[0]))
		r.add_child(way)
		r.add_child(_para(str(x[t[0]]), t[2], Gothic.NOTE))
		facts.add_child(r)
	var ends: BoxContainer = h
	if slim:
		nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		nm.add_child(facts)
		ends = _row(8)
		nm.add_child(ends)
	else:
		h.add_child(facts)
	for t in x.orders:
		var g := str(t.g)
		var b := _press_btn(t, Vector2(66 if Gothic.body_font().get_string_size(str(t.label), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM).x < 62.0 else 88, 48))
		b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var on := bool(t.on)
		var col := (Gothic.BONE if on else Gothic.DIM.darkened(0.35)) if g != "swap" else Color("e0a040")
		_over(b, func(ci): _tool_glyph(ci, g, Vector2(ci.size.x / 2.0, 15), col))
		s._over_label(b, str(t.label), col, Gothic.NOTE, Rect2(2, 28, 0, 16), Gothic.body_font())
		ends.add_child(b)
	return box


func _deaths(d: Dictionary, width: float) -> Control:   # your deaths on a line, and what each mark on it opens
	var n := int(d.deaths)
	var top := float(d.marks[-1].n)
	var g := Control.new()
	g.custom_minimum_size = Vector2(width, 62)
	var lines := PackedStringArray()
	for m in d.marks:
		lines.append("%d: %s" % [int(m.n), str(m.t)])
	g.tooltip_text = Gothic.wrap_tip("\n".join(lines))
	var bf := Gothic.body_font()
	var hf := Gothic.heading_font()
	g.draw.connect(func():
		var w := minf(g.size.x, 720.0) - 8.0
		_skull(g, Vector2(16, 26), 11.0, Gothic.BONE)
		g.draw_string(hf, Vector2(34, 32), "%s %d" % [str(d.deaths_w), n], HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, Gothic.BONE)
		var x0 := 150.0
		var bw := w - x0 - 90.0
		g.draw_rect(Rect2(x0, 23, bw, 6), Color("0c0a08"))
		g.draw_rect(Rect2(x0, 23, bw * clampf(n / top, 0.0, 1.0), 6), Gothic.BLOOD)
		for m in d.marks:
			var x := x0 + bw * float(m.n) / top
			var got := n >= int(m.n)
			g.draw_line(Vector2(x, 17), Vector2(x, 35), Gothic.GOLD if got else Gothic.DIM.darkened(0.3), 2.0)
			g.draw_string(hf, Vector2(x - 20, 13), str(int(m.n)), HORIZONTAL_ALIGNMENT_CENTER, 40, Gothic.NUM, Gothic.GOLD if got else Gothic.DIM)
			var word := str(m.t).get_slice(":", 0)
			g.draw_string(bf, Vector2(x - 75, 51), word, HORIZONTAL_ALIGNMENT_CENTER, 150, Gothic.NUM, Gothic.BONE if got else Gothic.DIM))
	return g


# ------------------------------------------------------------------ the purse
func _coins(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	s._news(d, v)
	var sd := _sides(width, 0.56)
	v.add_child(sd[0])
	var g := GridContainer.new()
	var cols := maxi(2, int((sd[2] + 6.0) / 136.0))
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var tw := floorf((sd[2] - 6.0 * (cols - 1)) / cols)
	for t in d.coins:
		g.add_child(_coin_tile(t, tw))
	sd[1].add_child(g)
	if d.has("pan"):
		sd[3].add_child(_coin_card(d.pan, sd[4]))
	return v


func _coin_tile(t: Dictionary, w: float) -> Button:   # a currency: its look, how many, its name
	var b := _press_btn(t, Vector2(w, 100))
	var c := str(t.c)
	var off := bool(t.off)
	var col: Color = s.COIN_COL.get(c, Gothic.BONE)
	_over(b, func(g): s._coin_glyph(g, c, Vector2(w / 2.0, 28), 17.0, col.darkened(0.65) if off else col))
	s._over_label(b, s.num(t.v), Gothic.DIM.darkened(0.2) if off else (Gothic.GOLD if t.sel else Gothic.BONE), Gothic.NAME, Rect2(2, 50, 0, 26), Gothic.heading_font())
	var l: Label = s._over_label(b, str(t.name), Gothic.DIM.darkened(0.2) if off else Gothic.DIM, Gothic.NOTE, Rect2(3, 76, 0, 18), Gothic.body_font())
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	if int(t.cap) > 0:   # it can only be held so far
		var f := clampf(float(t.v) / float(t.cap), 0.0, 1.0)
		_over(b, func(g):
			g.draw_rect(Rect2(8, 95, w - 16, 2), Color("0c0a08"))
			g.draw_rect(Rect2(8, 95, (w - 16) * f, 2), col))
	return b


func _coin_card(p: Dictionary, width: float) -> Control:   # the open currency: how many, its ways in and its ways out
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var c := str(p.c)
	var col: Color = s.COIN_COL.get(c, Gothic.BONE)
	var top := _row(12)
	top.add_child(_draw_box(Vector2(56, 56), func(g): s._coin_glyph(g, c, Vector2(28, 28), 22.0, col), L_UiSigns.coin(c)))
	var nm := _col(0)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.add_child(s._label(str(p.name), Gothic.DIM, Gothic.TEXT, Gothic.heading_font()))
	nm.add_child(s._label(s.num(p.v) + ("/%d" % int(p.cap) if int(p.cap) > 0 else ""), Gothic.BONE, Gothic.TITLE, Gothic.heading_font(), false))
	top.add_child(nm)
	if p.has("worth"):
		var r := _row(6)
		r.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		r.add_child(_word(str(p.worth.w), Gothic.DIM, Gothic.NOTE))
		r.add_child(s._price_row(float(p.worth.n), "gold", false, Gothic.TEXT))
		_quiet(r)
		r.mouse_filter = Control.MOUSE_FILTER_STOP
		r.tooltip_text = Gothic.wrap_tip(str(p.worth.tip))
		top.add_child(r)
	v.add_child(top)
	if p.has("note"):
		v.add_child(_word(str(p.note), Gothic.DIM))
	for x in [["src", "in_w", "▲", GOOD], ["sink", "out_w", "▼", Gothic.BLOOD.lightened(0.25)]]:
		v.add_child(_word(x[2] + "  " + str(p[x[1]]), x[3], Gothic.NOTE))
		var f := _flow(5)
		for it in p[x[0]]:
			f.add_child(_tag(str(it), x[3]))
		v.add_child(f)
	if not p.get("held", []).is_empty():
		v.add_child(_held(p.held))
	if not p.get("cloth", []).is_empty():
		v.add_child(_word(str(p.cloth_h), Gothic.DIM))
		v.add_child(_acts(p.cloth))
	return pl[0]


func _tag(txt: String, col: Color) -> Control:
	var chip := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(col.r, col.g, col.b, 0.10)
	sb.set_corner_radius_all(3)
	sb.content_margin_left = 7
	sb.content_margin_right = 7
	sb.content_margin_top = 2
	sb.content_margin_bottom = 2
	chip.add_theme_stylebox_override("panel", sb)
	chip.add_child(_word(txt, Gothic.BONE, Gothic.NOTE))
	return chip


func _held(list: Array) -> Control:   # the parts you hold, by face
	var f := _flow(6)
	for x in list:
		var fr: Control = _quiet(main._pic_frame(x.ic, 40))
		fr.mouse_filter = Control.MOUSE_FILTER_STOP
		fr.tooltip_text = "%s ×%d" % [str(x.name), int(x.n)]
		_over(fr.get_child(0), func(g):
			g.draw_string_outline(Gothic.heading_font(), Vector2(0, 38), str(int(x.n)), HORIZONTAL_ALIGNMENT_RIGHT, 39, Gothic.NUM, 5, Color("0b0908"))
			g.draw_string(Gothic.heading_font(), Vector2(0, 38), str(int(x.n)), HORIZONTAL_ALIGNMENT_RIGHT, 39, Gothic.NUM, Gothic.BONE))
		f.add_child(fr)
	return f
