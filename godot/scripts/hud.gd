extends RefCounted
## R67: the HUD drawn, not written. The hero's plate (a medallion with the hooded skull, the level on a diamond, HP and
## mana as framed bars that drain, the XP to the next level, ward and conditions) and the top bar's day, watches and gold
## as signs. Words stay in tooltips.

const Gothic = preload("res://scripts/gothic.gd")
const GOLD := Gothic.GOLD
const BONE := Gothic.BONE
const DIM := Gothic.DIM
const MANA := Color("3f6ea8")
const HP := Color("a8281f")
const GHOST := Color("e8d9b0")


static func num(x: float, lang := "en") -> String:   # 11,397 (11.397 in Turkish)
	var s := str(absi(int(x)))
	var out := ""
	while s.length() > 3:
		out = ("." if lang == "tr" else ",") + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if x < 0 else "") + s + out


## The hero's plate: build once, then plate.set_meta("set").call(hero, state, T) on every drawing.
static func hero_plate() -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(258, 108)
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var v := {"hp": -1.0, "max": 1.0, "ghost": 0.0, "mp": 0.0, "mmax": 1.0, "xp": 0.0, "lvl": 0, "ward": 0.0,
		"st": [], "name": "", "lang": "en", "tw": null, "tw2": null}
	c.set_meta("v", v)
	c.draw.connect(func(): _draw_plate(c, v))
	c.set_meta("set", func(h: Dictionary, s: Dictionary, T: Callable):
		var hp := float(h.get("hp", 0))
		var mx := maxf(1.0, float(h.get("max", 1)))
		var first: bool = v.hp < 0 or not c.is_inside_tree() or not c.is_visible_in_tree()
		if v.tw and v.tw.is_valid():
			v.tw.kill()
		if first or mx != v.max:
			v.hp = hp
			v.ghost = hp
		elif hp < v.hp:   # a blow: the bar drops at once, the pale ghost drains after a beat
			v.ghost = maxf(v.ghost, v.hp)
			v.hp = hp
			var tw := c.create_tween()
			tw.tween_interval(0.35)
			tw.tween_method(func(x): v.ghost = x; c.queue_redraw(), v.ghost, hp, 0.45)
			v.tw = tw
		elif hp > v.hp:   # healing fills up
			var tw := c.create_tween()
			tw.tween_method(func(x): v.hp = x; v.ghost = x; c.queue_redraw(), v.hp, hp, 0.35)
			v.tw = tw
		v.max = mx
		var mp := float(h.get("mana", 0))
		if v.tw2 and v.tw2.is_valid():
			v.tw2.kill()
		if first:
			v.mp = mp
		elif mp != v.mp:
			var tw2 := c.create_tween()
			tw2.tween_method(func(x): v.mp = x; c.queue_redraw(), v.mp, mp, 0.3)
			v.tw2 = tw2
		v.mmax = maxf(1.0, float(h.get("maxMana", 1)))
		v.lvl = int(s.get("lvl", 0))
		var need := float(s.get("need", 0))
		v.xp = clampf(float(s.get("xp", 0)) / need, 0.0, 1.0) if need > 0 else 0.0
		v.ward = float(h.get("shield", 0))
		v.st = h.get("st", []).map(func(x): return T.call(str(x).capitalize()))
		v.name = T.call("Necromancer")
		v.lang = str(s.get("lang", "en"))
		c.tooltip_text = "%s %s / %s\n%s %s / %s\n%s %d%%%s" % [T.call("HP"), num(hp, v.lang), num(mx, v.lang),
			T.call("Mana"), num(mp, v.lang), num(v.mmax, v.lang), "XP", int(v.xp * 100),
			("\n" + T.call("Bone Ward") + " " + num(v.ward, v.lang)) if v.ward > 0 else ""]
		c.queue_redraw())
	return c


static func _draw_plate(c: Control, v: Dictionary) -> void:
	var w := c.size.x
	var hf := Gothic.heading_font()
	var bf := Gothic.strong_font() if Gothic.strong_font() else Gothic.body_font()
	# the medallion
	var m := Vector2(44, 50)
	c.draw_circle(m, 41, Color("0b0908"))
	c.draw_circle(m, 38, Color("1d1915"))
	_skull(c, m, 30)
	c.draw_arc(m, 39, 0, TAU, 48, GOLD.darkened(0.25), 3.0, true)
	c.draw_arc(m, 35, 0, TAU, 48, Color(0, 0, 0, 0.6), 1.5, true)
	# HP around the medallion's rim
	var frac: float = clampf(v.hp / v.max, 0.0, 1.0)
	if frac > 0:
		c.draw_arc(m, 42.5, PI * 0.5, PI * 0.5 + TAU * frac, 48, HP.lightened(0.1), 2.5, true)
	# the level on a diamond under it
	var d := Vector2(44, 94)
	var dia := PackedVector2Array([d + Vector2(0, -15), d + Vector2(17, 0), d + Vector2(0, 15), d + Vector2(-17, 0)])
	c.draw_colored_polygon(dia, Color("5a1612"))
	dia.append(dia[0])
	c.draw_polyline(dia, GOLD, 2.0, true)
	var ls := str(v.lvl)
	var lw := hf.get_string_size(ls, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
	c.draw_string_outline(hf, d + Vector2(-lw / 2.0, 5.5), ls, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, 3, Color.BLACK)
	c.draw_string(hf, d + Vector2(-lw / 2.0, 5.5), ls, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, BONE)
	# the name, the ward on the right
	var x0 := 94.0
	var bw := w - x0 - 6.0
	var room := bw
	if v.ward > 0:
		room = w - 10 - bf.get_string_size(num(v.ward, v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x - 24 - x0
	var fs := 14
	while fs > 10 and hf.get_string_size(str(v.name), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > room:
		fs -= 1   # a long name (or a wide ward) shrinks the name rather than cut it
	c.draw_string(hf, Vector2(x0, 17), str(v.name), HORIZONTAL_ALIGNMENT_LEFT, room, fs, GOLD)
	if v.ward > 0:
		var ws := num(v.ward, v.lang)
		var ww := bf.get_string_size(ws, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		var sp := Vector2(w - 10 - ww - 14, 11)
		_shield(c, sp, 8, Color("b8c0c8"))
		c.draw_string(bf, Vector2(w - 8 - ww, 17), ws, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("d0d8e0"))
	# HP, mana, XP
	_meter(c, Rect2(x0, 25, bw, 22), v.hp, v.ghost, v.max, HP, num(v.hp, v.lang) + " / " + num(v.max, v.lang), bf, 16)
	_meter(c, Rect2(x0, 52, bw, 15), v.mp, v.mp, v.mmax, MANA, num(v.mp, v.lang) + " / " + num(v.mmax, v.lang), bf, 13)
	var xr := Rect2(x0, 72, bw, 5)
	c.draw_rect(xr.grow(1), Color(0, 0, 0, 0.7))
	c.draw_rect(Rect2(xr.position, Vector2(xr.size.x * v.xp, xr.size.y)), GOLD.darkened(0.15))
	for i in range(1, 10):
		var tx := xr.position.x + xr.size.x * i / 10.0
		c.draw_line(Vector2(tx, xr.position.y), Vector2(tx, xr.end.y), Color(0, 0, 0, 0.6), 1.0)
	# conditions
	if v.st.size():
		c.draw_string(bf, Vector2(x0, 98), ", ".join(v.st), HORIZONTAL_ALIGNMENT_LEFT, bw, 13, Color("c9b0e0"))


static func _meter(c: Control, r: Rect2, val: float, ghost: float, mx: float, col: Color, txt: String, f: Font, px: int) -> void:
	c.draw_rect(r.grow(2), Color("0b0908"))
	c.draw_rect(r.grow(1), Color("4a3d2c"), false, 1.0)
	c.draw_rect(r, Color("161210"))
	var fr := clampf(val / mx, 0.0, 1.0)
	var gr := clampf(ghost / mx, 0.0, 1.0)
	if gr > fr:
		c.draw_rect(Rect2(r.position, Vector2(r.size.x * gr, r.size.y)), GHOST.darkened(0.1))
	if fr > 0:
		var fw := r.size.x * fr
		c.draw_rect(Rect2(r.position, Vector2(fw, r.size.y)), col)
		c.draw_rect(Rect2(r.position, Vector2(fw, r.size.y * 0.4)), col.lightened(0.18))
		c.draw_rect(Rect2(r.position + Vector2(0, r.size.y * 0.75), Vector2(fw, r.size.y * 0.25)), col.darkened(0.3))
	for i in range(1, 4):   # quarters
		var tx := r.position.x + r.size.x * i / 4.0
		c.draw_line(Vector2(tx, r.position.y), Vector2(tx, r.end.y), Color(0, 0, 0, 0.45), 1.0)
	var tw := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x
	var p := Vector2(r.position.x + (r.size.x - tw) / 2.0, r.position.y + r.size.y / 2.0 + px * 0.36)
	c.draw_string_outline(f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, px, 3, Color(0, 0, 0, 0.9))
	c.draw_string(f, p, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, px, BONE)


static func _skull(ci: CanvasItem, m: Vector2, r: float) -> void:   # the necromancer: a hooded skull, eyes lit green
	var hood := PackedVector2Array()
	for i in 25:
		var a := PI + PI * i / 24.0
		hood.append(m + Vector2(cos(a) * r * 0.95, sin(a) * r * 1.05 + r * 0.1))
	hood.append(m + Vector2(r * 1.0, r * 0.95))
	hood.append(m + Vector2(-r * 1.0, r * 0.95))
	ci.draw_colored_polygon(hood, Color("2c2238"))
	ci.draw_circle(m + Vector2(0, -r * 0.05), r * 0.55, BONE.darkened(0.1))
	ci.draw_rect(Rect2(m + Vector2(-r * 0.32, r * 0.3), Vector2(r * 0.64, r * 0.3)), BONE.darkened(0.2))
	for k in [-1, 1]:
		var e := m + Vector2(k * r * 0.22, -r * 0.05)
		ci.draw_circle(e, r * 0.15, Color("0b0908"))
		ci.draw_circle(e, r * 0.06, Color("8af07a"))
	ci.draw_colored_polygon(PackedVector2Array([m + Vector2(0, r * 0.12), m + Vector2(-r * 0.07, r * 0.26), m + Vector2(r * 0.07, r * 0.26)]), Color("0b0908"))
	for i in 4:
		var tx := m.x - r * 0.24 + i * r * 0.16
		ci.draw_line(Vector2(tx, m.y + r * 0.32), Vector2(tx, m.y + r * 0.58), Color("0b0908"), 1.0)


static func _shield(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-r, -r), c + Vector2(r, -r), c + Vector2(r, 0), c + Vector2(0, r * 1.2), c + Vector2(-r, 0)]), col)


## The top bar's left side: the day under a moon, the watches as three candles (burnt out once spent), the gold on a coin.
static func top_chips() -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(600, 34)
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var v := {"day": 0, "w": 0, "gold": 0.0, "lang": "en", "dtxt": "", "disp": 0.0, "hold": false, "gx": 0.0, "wx": {}}   # R78: disp, the gold shown (it counts up after a win)
	c.set_meta("v", v)
	c.draw.connect(func(): _draw_chips(c, v))
	c.set_meta("set", func(s: Dictionary, T: Callable):
		v.day = int(s.get("day", 0))
		v.w = int(s.get("watches", 0))
		v.gold = float(s.get("gold", 0))
		if not v.hold:
			v.disp = v.gold
		v.lang = str(s.get("lang", "en"))
		v.dtxt = T.call("Day %d" % v.day)
		v.wx = s.get("wx", {}) if s.get("wx") is Dictionary and bool(s.get("wx", {}).get("seen", false)) else {}
		var tip := " · ".join([v.dtxt, T.call("%d of %d watches left" % [v.w, 3]), T.call("%d gold" % int(v.gold))])
		if not v.wx.is_empty():   # R88: the day's weather and the season, with their rules
			tip += "\n%s: %s" % [v.wx.get("name", ""), v.wx.get("d", "")]
			if str(v.wx.get("sname", "")) != "":
				tip += "\n%s: %s" % [v.wx.get("sname", ""), v.wx.get("sd", "")]
		c.tooltip_text = Gothic.wrap_tip(tip)
		c.queue_redraw())
	c.set_meta("count", func(from: float, dur: float):   # R78: the gold counts up from what it was to what it is
		v.hold = false
		var tw := c.create_tween()
		tw.tween_method(func(x: float):
			v.disp = x
			c.queue_redraw(), from, v.gold, dur))
	c.set_meta("v", v)
	return c


static func _draw_chips(c: Control, v: Dictionary) -> void:
	var hf := Gothic.heading_font()
	var bf := Gothic.body_font()
	var y := c.size.y / 2.0
	var x := 4.0
	# the moon
	var mc := Vector2(x + 11, y)
	c.draw_circle(mc, 10, Color("e6dcc0"))
	c.draw_circle(mc + Vector2(5, -3), 9, Color("120e0b"))
	x += 28
	c.draw_string(hf, Vector2(x, y + 6), str(v.dtxt), HORIZONTAL_ALIGNMENT_LEFT, -1, 17, BONE)
	x += hf.get_string_size(str(v.dtxt), HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x + 18
	# three candles
	for i in 3:
		var lit: bool = i < v.w
		var b := Vector2(x + 6 + i * 18, y + 11)
		var hgt := 16.0 if lit else 9.0
		c.draw_rect(Rect2(b + Vector2(-4, -hgt), Vector2(8, hgt)), Color("d8ccae") if lit else Color("5a5248"))
		c.draw_line(b + Vector2(0, -hgt), b + Vector2(0, -hgt - 3), Color("1a1410"), 1.5)
		if lit:
			var f := b + Vector2(0, -hgt - 7)
			c.draw_colored_polygon(PackedVector2Array([f + Vector2(0, -6), f + Vector2(3.5, 1), f + Vector2(0, 4), f + Vector2(-3.5, 1)]), Color("f0b040"))
			c.draw_circle(f + Vector2(0, 1.5), 1.6, Color("fff0c0"))
	x += 3 * 18 + 16
	# the gold
	var gc := Vector2(x + 9, y)
	v.gx = gc.x
	c.draw_circle(gc, 9, Color("9c7424"))
	c.draw_circle(gc, 7, Color("e0b04a"))
	c.draw_arc(gc, 3.5, 0, TAU, 16, Color("9c7424"), 1.5, true)
	x += 24
	c.draw_string(bf, Vector2(x, y + 6), num(roundf(v.disp), v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("e8c46a"))
	x += bf.get_string_size(num(roundf(v.disp), v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x + 22
	if v.wx.is_empty():
		return
	# R88: the day's weather, drawn, and its name with the season's
	wx_sign(c, Vector2(x + 12, y), str(v.wx.get("k", "clear")), 11.0)
	x += 30
	var wt := str(v.wx.get("name", ""))
	if str(v.wx.get("sname", "")) != "":
		wt += "  ·  " + str(v.wx.get("sname", ""))
	c.draw_string(bf, Vector2(x, y + 6), wt, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("b8ad98"))


## R88: a small drawn sign for a kind of weather, centred on m, about r across.
static func wx_sign(ci: CanvasItem, m: Vector2, k: String, r: float) -> void:
	var cloud := func(col: Color):
		ci.draw_circle(m + Vector2(-r * 0.45, -r * 0.15), r * 0.42, col)
		ci.draw_circle(m + Vector2(r * 0.1, -r * 0.38), r * 0.5, col)
		ci.draw_circle(m + Vector2(r * 0.55, -r * 0.1), r * 0.38, col)
		ci.draw_rect(Rect2(m + Vector2(-r * 0.85, -r * 0.15), Vector2(r * 1.75, r * 0.38)), col)
	match k:
		"rain", "bloodrain":
			var dc := Color("d04a3a") if k == "bloodrain" else Color("7fa6d8")
			cloud.call(Color("8a8478"))
			for i in 3:
				var a := m + Vector2(-r * 0.5 + i * r * 0.5, r * 0.4)
				ci.draw_line(a, a + Vector2(-r * 0.22, r * 0.55), dc, 2.0, true)
		"storm":
			cloud.call(Color("6e6a66"))
			ci.draw_polyline(PackedVector2Array([m + Vector2(r * 0.1, r * 0.15), m + Vector2(-r * 0.25, r * 0.6), m + Vector2(r * 0.15, r * 0.6), m + Vector2(-r * 0.2, r * 1.1)]), Color("f2d050"), 2.2, true)
		"snow":
			var sc := Color("dfe8f2")
			for i in 3:
				var d := Vector2.from_angle(PI / 3.0 * i) * r * 0.9
				ci.draw_line(m - d, m + d, sc, 1.8, true)
				for e in [-1.0, 1.0]:
					var tip: Vector2 = m + d * e * 0.6
					ci.draw_line(tip, tip + (d * e).rotated(0.7).normalized() * r * 0.28, sc, 1.4, true)
					ci.draw_line(tip, tip + (d * e).rotated(-0.7).normalized() * r * 0.28, sc, 1.4, true)
		"fog":
			for i in 3:
				var yy := m.y - r * 0.55 + i * r * 0.55
				var pts := PackedVector2Array()
				for j in 9:
					var xx := m.x - r + j * r / 4.0
					pts.append(Vector2(xx, yy + sin(j * 1.3 + i) * r * 0.12))
				ci.draw_polyline(pts, Color("a8a49c").darkened(i * 0.12), 2.0, true)
		"heat":
			ci.draw_circle(m + Vector2(0, -r * 0.25), r * 0.45, Color("f09040"))
			for i in 2:
				var pts := PackedVector2Array()
				for j in 9:
					pts.append(Vector2(m.x - r + j * r / 4.0, m.y + r * 0.45 + i * r * 0.4 + sin(j * 1.6) * r * 0.12))
				ci.draw_polyline(pts, Color("e0703a"), 1.8, true)
		_:   # clear: a pale sun among its rays
			for i in 8:
				var d := Vector2.from_angle(TAU * i / 8.0)
				ci.draw_line(m + d * r * 0.6, m + d * r * 0.95, Color("e8c870"), 1.6, true)
			ci.draw_circle(m, r * 0.45, Color("f0d890"))
