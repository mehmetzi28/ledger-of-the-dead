extends "res://scripts/screens_army.gd"
## The Hell Tower and the Rift as pictures: a tower with a warden behind every window, lit as far as you have climbed, and
## a crack going down with a guardian on every fifth ledge. The data is game/screens_climb.gd's.

const FIRE := Color("e8863a")
const TEAR := Color("8fc4b8")
const STORY_H := 45.0
const LEDGE_H := 58.0


func build(d: Dictionary, width: float) -> Control:
	return _climb(d, width) if str(d.k) == "climb" else _dive(d, width)


func _rich(tree: Array, w: float) -> Control:
	var v := _col(0)
	s.page.render(v, tree, w)
	return v


func _big(n: String, words: String, c := Gothic.GOLD) -> Control:   # a number to see from afar, what it counts beside it
	var h := _row(8)
	h.add_child(s._label(n, c, Gothic.TITLE, Gothic.heading_font(), false))
	var l: Label = s._label(words, Gothic.DIM, Gothic.NOTE, null, false)
	l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(l)
	return h


# ------------------------------------------------------------------ the Hell Tower
func _climb(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(_head(d))
	var sd := _sides(width, 0.36)
	v.add_child(sd[0])
	sd[1].add_child(_tower(d, minf(sd[2], 330.0)))
	var r: VBoxContainer = sd[3]
	var rw: float = sd[4]
	var top := _flow(26)
	top.add_child(_big("%d / 100" % int(d.best), str(d.l_best)))
	top.add_child(_big("%d / %d" % [int(d.uniq[0]), int(d.uniq[1])], str(d.l_uniq)))
	r.add_child(top)
	if d.has("shut"):
		r.add_child(s._label(str(d.shut), Gothic.BLOOD.lightened(0.25), Gothic.TEXT))
	else:
		r.add_child(s._sub(str(d.l_start)))
		var row := _flow(6)
		for b in d.starts:
			var btn: Button = s._btn(b)
			btn.custom_minimum_size = Vector2(96, 42)
			row.add_child(btn)
		r.add_child(row)
		var facts := _flow(12)
		facts.add_child(s._label(str(d.rec), Gothic.BONE.darkened(0.1), Gothic.NOTE, null, false))
		facts.add_child(s._label(str(d.cost), Gothic.DIM if d.watch else Gothic.BLOOD.lightened(0.25), Gothic.NOTE, null, false))
		r.add_child(facts)
		r.add_child(_rich(d.res, rw))
	if d.has("pan"):
		r.add_child(_warden(d.pan, rw))
	r.add_child(s._label(str(d.abyss), Gothic.DIM, Gothic.NOTE))
	return v


## Ten stories of ten floors, the first at the foot: a window each with its warden in it, fire behind those you have beaten.
func _tower(d: Dictionary, w: float) -> Control:
	var ws: Array = d.ws
	var top := 74.0
	var h := top + ws.size() * STORY_H + 16.0
	var c := Control.new()
	c.custom_minimum_size = Vector2(w, h)
	if int(d.best) > 0: Gothic.hint(c, L_UiSigns.much("tower_mark", str(int(d.best))))
	var half := func(y: float) -> float: return lerpf(w * 0.2, w * 0.34, clampf((y - top) / (h - top), 0.0, 1.0))   # wider at the foot
	var best := float(d.best)
	c.draw.connect(func():
		var m := w / 2.0
		var fy := h - 16.0 - best / 10.0 * STORY_H   # how high you stand
		for k in 5:   # the sky it burns against
			c.draw_circle(Vector2(m, top + 40), w * (0.62 - k * 0.09), Color(0.55, 0.12, 0.05, 0.05))
		var roof := PackedVector2Array([Vector2(m, 2), Vector2(m + half.call(top) + 10, top - 12), Vector2(m - half.call(top) - 10, top - 12)])
		c.draw_colored_polygon(roof, Color("1d1512"))
		c.draw_polyline(roof + PackedVector2Array([roof[0]]), Color("4a3428"), 1.5, true)
		for i in ws.size():
			var y1 := h - 16.0 - i * STORY_H
			var y0 := y1 - STORY_H
			var a: float = half.call(y0)
			var b: float = half.call(y1)
			var story := PackedVector2Array([Vector2(m - a, y0), Vector2(m + a, y0), Vector2(m + b, y1), Vector2(m - b, y1)])
			c.draw_colored_polygon(story, Color("2a201a") if i % 2 else Color("251c17"))
			for q in 3:   # courses of stone
				var y := y0 + 11.0 * (q + 1)
				var e: float = half.call(y)
				c.draw_line(Vector2(m - e, y), Vector2(m + e, y), Color("17110d"), 1.0)
			c.draw_rect(Rect2(m - b - 5, y1 - 3, b * 2 + 10, 4), Color("3d2f25"))
		for k in 5:   # battlements
			c.draw_rect(Rect2(m - half.call(top) - 8 + k * (half.call(top) * 2 + 4) / 4.0, top - 14, 11, 14), Color("3d2f25"))
		c.draw_rect(Rect2(m - w * 0.42, h - 16, w * 0.84, 5), Color("3d2f25"))
		if best > 0.0:   # the mark of your highest floor
			var x: float = m - half.call(fy) - 12
			c.draw_line(Vector2(x, fy), Vector2(m + half.call(fy) + 12, fy), Gothic.GOLD, 2.0)
			c.draw_colored_polygon(PackedVector2Array([Vector2(x, fy - 7), Vector2(x + 9, fy), Vector2(x, fy + 7)]), Gothic.GOLD))
	for i in ws.size():
		var t: Dictionary = ws[i]
		var y := h - 16.0 - (i + 1) * STORY_H
		var b := _press_btn(t, Vector2(w, STORY_H))
		b.position = Vector2(0, y)
		b.size = b.custom_minimum_size
		for st in ["normal", "hover", "pressed", "disabled", "focus"]:
			b.add_theme_stylebox_override(st, StyleBoxEmpty.new())
		c.add_child(b)
		var lit: bool = t.beat
		var win := Control.new()
		win.set_anchors_preset(Control.PRESET_FULL_RECT)
		win.mouse_filter = Control.MOUSE_FILTER_IGNORE
		win.draw.connect(func():
			var m := Vector2(w / 2.0, 0)
			var arch := PackedVector2Array([m + Vector2(-20, 41), m + Vector2(-20, 14)])
			for k in 9:
				arch.append(m + Vector2(-20 + k * 5.0, 14 - 11.0 * sin(k * PI / 8.0)))
			arch.append(m + Vector2(20, 41))
			win.draw_colored_polygon(arch, (FIRE.darkened(0.45) if lit else (Color("3a1712") if t.next else Color("0c0908"))))
			var edge: Color = Gothic.GOLD if t.sel or b.is_hovered() and t.seen else (FIRE.darkened(0.2) if lit else (Gothic.BLOOD if t.next else Color("3d2f25")))
			win.draw_polyline(arch, edge, 2.5 if t.sel else 1.5, true)
			var fl := str(int(t.f))
			win.draw_string(Gothic.heading_font(), Vector2(w - 40, 28), fl, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, FIRE if lit else (Gothic.BONE if t.seen else Gothic.OFF))
			if not t.seen:
				win.draw_string(Gothic.heading_font(), Vector2(m.x - 20, 31), "?", HORIZONTAL_ALIGNMENT_CENTER, 40, Gothic.TEXT, Gothic.OFF))
		b.mouse_entered.connect(win.queue_redraw)
		b.mouse_exited.connect(win.queue_redraw)
		b.add_child(win)
		if t.seen:
			var tex := TextureRect.new()
			tex.texture = main._pic(t.ic)
			tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			tex.position = Vector2(w / 2.0 - 17, 6)
			tex.size = Vector2(34, 34)
			tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(tex)
	return c


func _warden(p: Dictionary, width: float) -> Control:   # who waits behind the picked window, and what they carry
	var pl := _plate(width)
	var top := _row(14)
	pl[1].add_child(top)
	var fr: Control = Gothic.hint(main._pic_frame(p.ic, 84), str(p.name) + "\n" + str(p.f))
	fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(fr)
	var who := _col(2)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	who.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(who)
	who.add_child(s._label(str(p.f), FIRE, Gothic.NOTE, null, false))
	who.add_child(s._label(str(p.name), Gothic.GOLD, Gothic.HEAD, Gothic.heading_font()))
	who.add_child(s._label(str(p.rec), Gothic.DIM, Gothic.NOTE))
	for it in p["items"]:
		var c: Dictionary = it.duplicate()
		if it.got:
			c["state"] = p.l_got
		pl[1].add_child(s.item_card(c, pl[2]))
	return pl[0]


# ------------------------------------------------------------------ the Rift
func _dive(d: Dictionary, width: float) -> Control:
	var v := _col(12)
	v.add_child(_head({"title": d.title, "q": d.sig_q}))
	var sd := _sides(width, 0.36)
	v.add_child(sd[0])
	sd[1].add_child(_crack(d, minf(sd[2], 330.0)))
	var r: VBoxContainer = sd[3]
	var rw: float = sd[4]
	r.add_child(_big(str(int(d.best)), str(d.l_best), TEAR))
	var pick := _row(8)
	r.add_child(pick)
	for k in ["less", "more"]:
		var b: Button = s._btn(d[k])
		b.custom_minimum_size = Vector2(44, 44)
		pick.add_child(b)
		if k == "less":
			var l: Label = s._label(str(d.l_n), Gothic.BONE, Gothic.HEAD, Gothic.heading_font(), false)
			l.custom_minimum_size.x = 130
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			pick.add_child(l)
	var go: Button = s._btn(d.enter)
	go.custom_minimum_size = Vector2(150, 46)
	go.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	go.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pick.add_child(go)
	r.add_child(s._label(str(d.facts), Gothic.BONE.darkened(0.1), Gothic.NOTE))
	r.add_child(_rich(d.res, rw))
	if d.has("guard"):
		r.add_child(s._label(str(d.guard), Gothic.BLOOD.lightened(0.3), Gothic.NOTE))
	r.add_child(s._sub_q("%s · %d %s" % [d.sig_t, int(d.shards[0]), d.shards[1]], str(d.sig_q)))
	r.add_child(_seals(d.sigs, rw))
	if d.has("unlock"):
		var ub: Button = s._btn(d.unlock)
		ub.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		r.add_child(ub)
	# the week's dive
	var wk: Dictionary = d.week
	v.add_child(s._sub_q(str(wk.t), str(wk.q)))
	var pl := _plate(width)
	v.add_child(pl[0])
	var line := _flow(18)
	pl[1].add_child(line)
	for x in [wk.best, wk.top]:
		line.add_child(_big(str(int(x[1])) if int(x[1]) > 0 else "–", str(x[0]), TEAR))
	var sg := _row(6)
	for x in wk.sigs:
		var c := Control.new()
		c.custom_minimum_size = Vector2(38, 38)
		c.tooltip_text = Gothic.wrap_tip(str(x.tip))
		c.draw.connect(func(): _sigil(c, str(x.id), Vector2(19, 19), 16.0, Gothic.BONE, false))
		sg.add_child(c)
	line.add_child(sg)
	for b in wk.btns:
		var btn: Button = s._btn(b)
		btn.custom_minimum_size.y = 40
		line.add_child(btn)
	return v


## The crack from above: a ledge for each depth round the one picked, lit as deep as you have been, a face where a guardian waits.
func _crack(d: Dictionary, w: float) -> Control:
	var steps: Array = d.steps
	var h := steps.size() * LEDGE_H + 40.0
	var c := Control.new()
	c.custom_minimum_size = Vector2(w, h)
	Gothic.hint(c, L_UiSigns.word("depths"))
	var mid := func(y: float) -> float: return w * 0.46 + sin(y * 0.041) * 16.0 + sin(y * 0.113) * 7.0
	c.draw.connect(func():
		for k in 3:   # the tear itself, its light at the edges
			var a := PackedVector2Array()
			var b := PackedVector2Array()
			for i in 25:
				var y := h * i / 24.0
				var o: float = (w * 0.27 - k * 11.0) * (0.55 + 0.45 * sin(PI * clampf(y / h + 0.16, 0.0, 1.0))) + (i * 7 % 5) * 2.2
				a.append(Vector2(mid.call(y) - o, y))
				b.append(Vector2(mid.call(y) + o, y))
			b.reverse()
			c.draw_colored_polygon(a + b, [Color("1d2a28"), Color("121a19"), Color("060908")][k])
			if k == 0:
				c.draw_polyline(a, TEAR.darkened(0.45), 1.5, true)
				b.reverse()
				c.draw_polyline(b, TEAR.darkened(0.45), 1.5, true)
		for i in steps.size():
			var t: Dictionary = steps[i]
			var y := 34.0 + i * LEDGE_H
			var m: float = mid.call(y)
			var col: Color = Gothic.GOLD if t.sel else (TEAR if t.deep else Color("3a4644"))
			c.draw_line(Vector2(m - 46, y), Vector2(m + 46, y + 3), col, 4.0 if t.sel else 2.5, true)
			c.draw_string(Gothic.heading_font(), Vector2(maxf(0.0, m - w * 0.27 - 54), y + 7), str(int(t.d)), HORIZONTAL_ALIGNMENT_RIGHT, 40, Gothic.TEXT if t.sel else Gothic.NOTE, Gothic.GOLD if t.sel else (TEAR if t.deep else Gothic.OFF))
			if t.sel:   # you, with your light
				c.draw_circle(Vector2(m, y - 12), 13, Color(1.0, 0.7, 0.35, 0.18))
				c.draw_colored_polygon(PackedVector2Array([Vector2(m, y - 24), Vector2(m + 6, y - 9), Vector2(m, y - 3), Vector2(m - 6, y - 9)]), Color("ffb060")))
	for i in steps.size():
		var t: Dictionary = steps[i]
		if t.ic.is_empty():
			continue
		var fr := _quiet(main._pic_frame(t.ic, 34))
		var y := 34.0 + i * LEDGE_H
		fr.position = Vector2(float(mid.call(y)) + 50.0, y - 21.0)
		c.add_child(fr)
	return c


func _seals(sigs: Array, w: float) -> Control:   # the sigils: pressed ones burn, those not open yet are dark
	var cols := clampi(int((w + 6.0) / 100.0), 3, 5)
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var tw := floorf((w - 6.0 * (cols - 1)) / cols)
	for t in sigs:
		var b := _press_btn(t, Vector2(tw, 88))
		var col: Color = Gothic.OFF.darkened(0.4) if t.shut else (Gothic.GOLD if t.sel else Gothic.BONE)
		var o := Control.new()
		o.set_anchors_preset(Control.PRESET_FULL_RECT)
		o.mouse_filter = Control.MOUSE_FILTER_IGNORE
		o.draw.connect(func(): _sigil(o, str(t.id), Vector2(tw / 2.0, 24), 16.0, col, t.sel))
		if t.shut:
			o.modulate = Color(1, 1, 1, 0.35)   # some marks bring their own colour
		b.add_child(o)
		s._over_label(b, str(t.name), Gothic.OFF if t.shut else col, Gothic.NOTE, Rect2(3, 44, 0, 20), Gothic.body_font())
		s._over_label(b, str(t.rew), Gothic.OFF if t.shut else TEAR, Gothic.NOTE, Rect2(3, 64, 0, 18), Gothic.strong_font())
		g.add_child(b)
	return g


## A sigil: its mark in a ring.
func _sigil(ci: CanvasItem, id: String, c: Vector2, r: float, col: Color, lit: bool) -> void:
	ci.draw_circle(c, r, Color("3a1a10") if lit else Color("0d0b09"))
	ci.draw_arc(c, r, 0, TAU, 32, col.darkened(0.25), 1.5, true)
	var sg: Array = SIGN.get(id, ["rec", "rift"])
	s._sub_glyph(ci, sg, c, r * 0.6, col)


const SIGN := {"iron": ["cb", "guard"], "hungry": ["rec", "souls"], "hands": ["rec", "traits"], "mirror": ["cb", "ward"], "short": ["cb", "siphon"],
	"wounds": ["rec", "survive"], "named": ["rec", "skull"], "loud": ["cb", "rally"]}
