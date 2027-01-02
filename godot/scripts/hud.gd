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
const Signs = preload("res://game/ui_signs.gd")


static func num(x: float, lang := "en") -> String:   # 11,397 (11.397 in Turkish)
	var s := str(absi(int(x)))
	var out := ""
	while s.length() > 3:
		out = ("." if lang == "tr" else ",") + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if x < 0 else "") + s + out


## The hero's plate: build once, then plate.set_meta("set").call(hero, state, T) on every drawing.
## slim (R115): the fight's form of it, health and mana as two bars over the action tiles.
static func hero_plate(slim := false) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(258, 108) if not slim else Vector2(420, 24)
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var v := {"hp": -1.0, "max": 1.0, "ghost": 0.0, "mp": 0.0, "mmax": 1.0, "xp": 0.0, "lvl": 0, "ward": 0.0,
		"st": [], "name": "", "lang": "en", "tw": null, "tw2": null, "tips": {}}
	c.set_meta("v", v)
	c.draw.connect(func(): _draw_vitals(c, v) if slim else _draw_plate(c, v))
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
		c.tooltip_text = "%s %s / %s\n%s %s / %s\n%s %s%s" % [T.call("HP"), num(hp, v.lang), num(mx, v.lang),
			T.call("Mana"), num(mp, v.lang), num(v.mmax, v.lang), T.call("XP"), Gothic.pct(int(v.xp * 100)),
			("\n" + T.call("Bone Ward") + " " + num(v.ward, v.lang)) if v.ward > 0 else ""]
		v.tips = {"hp": Signs.much("hp", "%s / %s" % [num(hp, v.lang), num(mx, v.lang)]), "mp": Signs.much("mp", "%s / %s" % [num(mp, v.lang), num(v.mmax, v.lang)]),
			"xp": Signs.much("xp", Gothic.pct(int(v.xp * 100))), "lvl": Signs.much("you_level", str(v.lvl)), "ward": Signs.much("soak", num(v.ward, v.lang)) if v.ward > 0 else ""}
		c.queue_redraw())
	return c


static func _draw_vitals(c: Control, v: Dictionary) -> void:
	var bf := Gothic.strong_font() if Gothic.strong_font() else Gothic.body_font()
	var hw := roundf((c.size.x - 10.0) * 0.64)
	var hr := Rect2(2, 2, hw - 4, c.size.y - 4)
	var low: bool = v.hp < v.max * 0.3
	_meter(c, hr, v.hp, v.ghost, v.max, HP.lightened(0.15) if low else HP, num(v.hp, v.lang), bf, 17)
	if low:   # badly hurt: the frame lights up
		c.draw_rect(hr.grow(2), Color("ff6a4a"), false, 2.0)
	if v.ward > 0:   # the armour: a bone edge as long as it is strong, and what it holds
		var ws := num(v.ward, v.lang)
		var ww := bf.get_string_size(ws, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x
		c.draw_rect(Rect2(hr.position, Vector2(hr.size.x * clampf(v.ward / v.max, 0.02, 1.0), 4)), Color("d8dce0"))
		_shield(c, Vector2(hr.end.x - ww - 18, hr.get_center().y - 1), 6.5, Color("d8dce0"))
		var wp := Vector2(hr.end.x - ww - 6, hr.get_center().y + 5.5)
		c.draw_string_outline(bf, wp, ws, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, 3, Color(0, 0, 0, 0.9))
		c.draw_string(bf, wp, ws, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, Color("e4e8ec"))
	var mr := Rect2(hw + 10, 2, c.size.x - hw - 12, c.size.y - 4)
	_meter(c, mr, v.mp, v.mp, v.mmax, MANA, num(v.mp, v.lang), bf, 16)
	var wx := bf.get_string_size(num(v.ward, v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x + 30.0
	_panes(c, v, [["hp", hr], ["mp", mr], ["ward", Rect2(hr.end.x - wx, hr.position.y, wx, hr.size.y)]])


static func _panes(c: Control, v: Dictionary, list: Array) -> void:
	for i in list.size(): Gothic.pane(c, i, list[i][1], str(v.tips.get(list[i][0], "")))


## R115: how far into the place you are, at the top of a fight: a pip a room, the walked ones lit, this one ringed, a
## skull on the boss's. A place that counts its floors or waves another way says so in its own few words. Its words, the
## turn and the day's weather are on hover.
static func room_pips() -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(260, 34)
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var v := {"room": 0, "rooms": 0, "boss": false, "txt": "", "wx": "", "late": ""}
	c.set_meta("v", v)
	c.draw.connect(func():
		var y := c.size.y / 2.0
		var mid := c.size.x / 2.0
		if v.late != "":   # who comes in next turn: a skull and how many, under the row
			var lf: Font = Gothic.heading_font()
			var lw := lf.get_string_size(v.late, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT).x
			var la := Vector2(mid - lw / 2.0 + 11, y + 36)
			var sk := la + Vector2(-15, -7)
			c.draw_circle(sk, 9.5, Color("0b0908"))
			c.draw_circle(sk + Vector2(0, -1), 6.5, HP.lightened(0.25))
			c.draw_rect(Rect2(sk + Vector2(-3.5, 3), Vector2(7, 4)), HP.lightened(0.25))
			for e in [-2.5, 2.5]: c.draw_circle(sk + Vector2(e, -1), 1.8, Color("0b0908"))
			c.draw_string_outline(lf, la, v.late, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, 6, Color(0, 0, 0, 0.95))
			c.draw_string(lf, la, v.late, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, BONE)
		if v.rooms < 2:
			var f: Font = Gothic.heading_font()
			var tw := f.get_string_size(v.txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT).x
			var at := Vector2(mid - tw / 2.0, y + 6)
			c.draw_string_outline(f, at, v.txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, 5, Color(0, 0, 0, 0.9))
			c.draw_string(f, at, v.txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, GOLD)
			if v.wx != "":
				wx_sign(c, Vector2(mid + tw / 2.0 + 24, y), v.wx, 9.0)
			return
		var step := minf(34.0, (c.size.x - 60.0) / (v.rooms - 1))
		var x0: float = mid - step * (v.rooms - 1) / 2.0
		for i in v.rooms - 1:
			c.draw_line(Vector2(x0 + i * step, y), Vector2(x0 + (i + 1) * step, y), Color(0, 0, 0, 0.7), 5.0)
			c.draw_line(Vector2(x0 + i * step, y), Vector2(x0 + (i + 1) * step, y), GOLD.darkened(0.3) if i < v.room else Color("4a4036"), 2.0)
		for i in v.rooms:
			var p := Vector2(x0 + i * step, y)
			var last: bool = v.boss and i == v.rooms - 1
			var r := 9.0 if last else 5.0
			c.draw_circle(p, r + 2.5, Color("0b0908"))
			c.draw_circle(p, r, GOLD.darkened(0.1) if i < v.room else (HP if last else (BONE if i == v.room else Color("4a4036"))))
			if last:
				c.draw_circle(p + Vector2(0, -1), 5.0, BONE)
				c.draw_rect(Rect2(p + Vector2(-3, 2), Vector2(6, 4)), BONE)
				for e in [-2.0, 2.0]:
					c.draw_circle(p + Vector2(e, -1), 1.5, Color("0b0908"))
			if i == v.room:
				c.draw_arc(p, r + 5, 0, TAU, 28, GOLD.lightened(0.15), 2.0, true)
		if v.wx != "":
			wx_sign(c, Vector2(x0 + (v.rooms - 1) * step + 34, y), v.wx, 9.0))
	c.set_meta("set", func(s: Dictionary, T: Callable):
		var r: Dictionary = s.get("run", {})
		v.room = int(r.get("room", 0))
		v.rooms = int(r.get("rooms", 0)) if str(r.get("place", "gate")) in ["gate", "trial", "site"] else 0
		v.boss = str(r.get("place", "gate")) == "gate"
		v.txt = str(r.get("gate", ""))
		v.late = str(T.call("%d more next turn" % int(r.late))) if int(r.get("late", 0)) > 0 and s.get("turns") == null else ""   # with turns they are heads after the row of faces
		var wx: Dictionary = s.get("wx", {}) if s.get("wx") is Dictionary and bool(s.get("wx", {}).get("seen", false)) else {}
		v.wx = str(wx.get("k", "")) if str(wx.get("k", "clear")) != "clear" else ""
		var tip := v.txt as String
		if int(r.get("rooms", 0)) > 0:
			tip += " · " + str(T.call("Room %d of %d" % [v.room + 1, int(r.get("rooms", 0))]))
		tip += " · " + str(T.call("Turn %d" % int(r.get("turn", 0))))
		if not wx.is_empty():
			tip += "\n%s: %s" % [wx.get("name", ""), wx.get("d", "")]
		c.tooltip_text = Gothic.wrap_tip(tip)
		c.queue_redraw())
	return c


## R115: the fight's three small buttons, drawn: a scroll (the log), chevrons (the speed), a cog (the options).
static func corner_sign(ci: Control, k: String, n: int, on: bool) -> void:
	var m := ci.size / 2.0
	var col := GOLD.lightened(0.1) if on else BONE.darkened(0.1)
	match k:
		"log":
			ci.draw_rect(Rect2(m + Vector2(-8, -9), Vector2(16, 18)), col, false, 2.0)
			for i in 3:
				ci.draw_line(m + Vector2(-4, -4 + i * 4.5), m + Vector2(4 if i < 2 else 1, -4 + i * 4.5), col, 1.5)
		"speed":
			var cnt: int = {1: 1, 2: 2, 4: 3}.get(n, 1)
			for i in cnt:
				var x := m.x + (i - (cnt - 1) / 2.0) * 8.0
				ci.draw_colored_polygon(PackedVector2Array([Vector2(x - 4, m.y - 7), Vector2(x + 4, m.y), Vector2(x - 4, m.y + 7)]), col)
		_:
			for i in 8:
				var d := Vector2.from_angle(TAU * i / 8.0)
				ci.draw_line(m + d * 6.0, m + d * 10.0, col, 3.5, true)
			ci.draw_arc(m, 6.0, 0, TAU, 28, col, 3.0, true)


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
	var lw := hf.get_string_size(ls, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x
	c.draw_string_outline(hf, d + Vector2(-lw / 2.0, 5.5), ls, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, 3, Color.BLACK)
	c.draw_string(hf, d + Vector2(-lw / 2.0, 5.5), ls, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, BONE)
	# the name, the ward on the right
	var x0 := 94.0
	var bw := w - x0 - 6.0
	var room := bw
	if v.ward > 0:
		room = w - 10 - bf.get_string_size(num(v.ward, v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x - 24 - x0
	var fs := Gothic.NOTE
	while fs > Gothic.NUM and hf.get_string_size(str(v.name), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x > room:
		fs -= 1   # a long name (or a wide ward) shrinks the name rather than cut it
	c.draw_string(hf, Vector2(x0, 17), str(v.name), HORIZONTAL_ALIGNMENT_LEFT, room, fs, GOLD)
	if v.ward > 0:
		var ws := num(v.ward, v.lang)
		var ww := bf.get_string_size(ws, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x
		var sp := Vector2(w - 10 - ww - 11, 11)
		_shield(c, sp, 6, Color("b8c0c8"))
		c.draw_string(bf, Vector2(w - 8 - ww, 17), ws, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, Color("d0d8e0"))
	# HP, mana, XP
	_meter(c, Rect2(x0, 25, bw, 22), v.hp, v.ghost, v.max, HP, num(v.hp, v.lang) + " / " + num(v.max, v.lang), bf, 16)
	_meter(c, Rect2(x0, 52, bw, 15), v.mp, v.mp, v.mmax, MANA, num(v.mp, v.lang) + " / " + num(v.mmax, v.lang), bf, 13)
	var xr := Rect2(x0, 72, bw, 5)
	c.draw_rect(xr.grow(1), Color(0, 0, 0, 0.7))
	c.draw_rect(Rect2(xr.position, Vector2(xr.size.x * v.xp, xr.size.y)), GOLD.darkened(0.15))
	for i in range(1, 10):
		var tx := xr.position.x + xr.size.x * i / 10.0
		c.draw_line(Vector2(tx, xr.position.y), Vector2(tx, xr.end.y), Color(0, 0, 0, 0.6), 1.0)
	_panes(c, v, [["lvl", Rect2(3, 9, 82, 100)], ["hp", Rect2(x0, 23, bw, 26)], ["mp", Rect2(x0, 50, bw, 19)], ["xp", Rect2(x0, 70, bw, 10)], ["ward", Rect2(x0 + room, 2, w - x0 - room, 20)]])
	# conditions
	if v.st.size():
		c.draw_string(bf, Vector2(x0, 98), ", ".join(v.st), HORIZONTAL_ALIGNMENT_LEFT, bw, Gothic.NUM, Color("c9b0e0"))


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
	var v := {"day": 0, "w": 0, "gold": 0.0, "lang": "en", "dtxt": "", "disp": 0.0, "hold": false, "gx": 0.0, "wx": {}, "tips": ["", "", "", ""]}   # R78: disp, the gold shown (it counts up after a win)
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
		var tip := " · ".join([v.dtxt, T.call("%d of %d watches left" % [v.w, maxi(3, v.w)]), T.call("%d gold" % int(v.gold))])
		if not v.wx.is_empty():   # R88: the day's weather and the season, with their rules
			tip += "\n%s: %s" % [v.wx.get("name", ""), v.wx.get("d", "")]
			if str(v.wx.get("sname", "")) != "":
				tip += "\n%s: %s" % [v.wx.get("sname", ""), v.wx.get("sd", "")]
		c.tooltip_text = Gothic.wrap_tip(tip)
		v.tips = [Signs.say(v.dtxt, Signs._tx(Signs.WORD.day[1])), Signs.say(T.call("%d of %d watches left" % [v.w, maxi(3, v.w)]), Signs._tx(Signs.WORD.watch[1])), Signs.coin("gold"), tip.get_slice("\n", 1) + "\n" + tip.get_slice("\n", 2)]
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
	c.draw_string(hf, Vector2(x, y + 6), str(v.dtxt), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, BONE)
	x += hf.get_string_size(str(v.dtxt), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT).x + 18
	var ends := [0.0, x - 9]   # where one sign's place ends and the next one's begins
	# three candles, a fourth on a Long Night
	var n := maxi(3, v.w)
	for i in n:
		var lit: bool = i < v.w
		var b := Vector2(x + 6 + i * 18, y + 11)
		var hgt := 16.0 if lit else 9.0
		c.draw_rect(Rect2(b + Vector2(-4, -hgt), Vector2(8, hgt)), Color("d8ccae") if lit else Color("5a5248"))
		c.draw_line(b + Vector2(0, -hgt), b + Vector2(0, -hgt - 3), Color("1a1410"), 1.5)
		if lit:
			var f := b + Vector2(0, -hgt - 7)
			c.draw_colored_polygon(PackedVector2Array([f + Vector2(0, -6), f + Vector2(3.5, 1), f + Vector2(0, 4), f + Vector2(-3.5, 1)]), Color("f0b040"))
			c.draw_circle(f + Vector2(0, 1.5), 1.6, Color("fff0c0"))
	x += n * 18 + 16
	ends.append(x - 8)
	# the gold
	var gc := Vector2(x + 9, y)
	v.gx = gc.x
	c.draw_circle(gc, 9, Color("9c7424"))
	c.draw_circle(gc, 7, Color("e0b04a"))
	c.draw_arc(gc, 3.5, 0, TAU, 16, Color("9c7424"), 1.5, true)
	x += 24
	c.draw_string(bf, Vector2(x, y + 6), num(roundf(v.disp), v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME, Color("e8c46a"))
	x += bf.get_string_size(num(roundf(v.disp), v.lang), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME).x + 22
	ends.append_array([x - 9, c.size.x])
	for i in 4: Gothic.pane(c, i, Rect2(ends[i], 0, ends[i + 1] - ends[i], c.size.y), v.tips[i] if i < 3 or not v.wx.is_empty() else "")
	if v.wx.is_empty():
		return
	# R88: the day's weather, drawn, and its name with the season's
	wx_sign(c, Vector2(x + 12, y), str(v.wx.get("k", "clear")), 11.0)
	x += 30
	var wt := str(v.wx.get("name", ""))
	if str(v.wx.get("sname", "")) != "":
		wt += "  ·  " + str(v.wx.get("sname", ""))
	c.draw_string(bf, Vector2(x, y + 6), wt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, Color("b8ad98"))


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


## The switch "Every fighter has its turn" (R116), from user://settings.json. On for everybody, but for who has turned it off by hand: only then is it in the settings.
static func turns_wanted(st: Dictionary) -> bool:
	return bool(st.get("turns", true))
