extends RefCounted
## Native screens (R55): pages the client draws as Godot screens of their own, from the data the rules give for them
## (game/screens.gd) instead of from the page's HTML. The page keeps a {"t": "screen"} node where the screen goes;
## page.gd asks this file to fill it. Everything a screen does is a press of the same action the web page had.

const Gothic = preload("res://scripts/gothic.gd")

var main: Node
var page   # page.gd, for the pieces of a card that stay laid out from HTML (an item's stat lines, set and powers)


func _init(m: Node, p) -> void:
	main = m
	page = p


func build(n: Dictionary, width: float) -> Control:
	var d: Dictionary = main.state.get("screen", {})
	if d.is_empty() or str(d.get("k", "")) != str(n.get("k", "")):
		return null
	main._fetch_ids(_icon_ids(d))
	match str(d.k):
		"market":
			return _market(d, width)
	return null


# ------------------------------------------------------------------ pieces
func _icon_ids(d, out: Array = []) -> Array:
	if d is Dictionary:
		if d.has("ic") and d.ic is Dictionary and d.ic.has("k") and str(d.ic.k) != "":
			out.append(str(d.ic.k))
		for k in d:
			if k == "body" or k == "bulk":
				out.append_array(page.icon_ids(d[k]))
			elif d[k] is Dictionary or d[k] is Array:
				_icon_ids(d[k], out)
	elif d is Array:
		for x in d:
			_icon_ids(x, out)
	return out


func num(x) -> String:   # 11,397 (11.397 in Turkish), as the web game's toLocaleString
	var v := int(round(float(x)))
	var s := str(absi(v))
	var sep := "." if main.state.get("lang", "en") == "tr" else ","
	var out := ""
	while s.length() > 3:
		out = sep + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if v < 0 else "") + s + out


func _label(txt: String, c: Color, px := 15, font: Font = null, wrap := true) -> Label:
	var l := Label.new()
	l.text = txt
	l.add_theme_color_override("font_color", c)
	l.add_theme_font_size_override("font_size", px)
	if font:
		l.add_theme_font_override("font", font)
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


func _card_box(edge: Color, left := 4) -> PanelContainer:
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("15110e")
	sb.border_color = edge.darkened(0.45)
	sb.set_border_width_all(1)
	sb.border_width_left = left
	sb.set_corner_radius_all(4)
	sb.content_margin_left = 10
	sb.content_margin_right = 10
	sb.content_margin_top = 8
	sb.content_margin_bottom = 8
	sb.shadow_color = Color(0, 0, 0, 0.45)
	sb.shadow_size = 3
	p.add_theme_stylebox_override("panel", sb)
	return p


func _btn(b: Dictionary, price := 0.0) -> Button:
	var label := str(b.get("label", ""))
	if price > 0.0:
		label += "  ·  " + num(price)
	var btn: Button = main._button(label, func(): main._press(str(b.a), b.get("k")), bool(b.get("on", true)), str(b.get("tip", "")))
	btn.add_theme_font_size_override("font_size", 16)
	if price > 0.0:
		btn.icon = _coin()
		btn.add_theme_constant_override("icon_max_width", 18)
	if b.get("primary", false) and b.get("on", true):
		btn.add_theme_color_override("font_color", Gothic.GOLD)
		btn.add_theme_stylebox_override("normal", main._sel_box)
	btn.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return btn


var _coin_tex: Texture2D
func _coin() -> Texture2D:   # a gold coin, drawn once
	if _coin_tex:
		return _coin_tex
	var img := Image.create(32, 32, false, Image.FORMAT_RGBA8)
	for y in 32:
		for x in 32:
			var d := Vector2(x - 15.5, y - 15.5).length()
			if d <= 14.5:
				var rim := d > 11.0
				var shade := 1.0 - (y / 32.0) * 0.35
				var c := Color("e0b04a") if not rim else Color("9c7424")
				if d <= 7.5 and d >= 5.5:
					c = Color("9c7424")
				img.set_pixel(x, y, Color(c.r * shade, c.g * shade, c.b * shade, clampf(14.5 - d + 0.5, 0.0, 1.0)))
	_coin_tex = ImageTexture.create_from_image(img)
	return _coin_tex


func _gold_line(lead: String, n: float, px := 26) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.add_child(_label(lead, Gothic.BONE, px, Gothic.heading_font(), false))
	var tr := TextureRect.new()
	tr.texture = _coin()
	tr.custom_minimum_size = Vector2(px, px)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(tr)
	row.add_child(_label(num(n), Gothic.GOLD, px, Gothic.heading_font(), false))
	return row


func _sub(txt: String) -> Label:   # a small heading inside a screen
	var l := _label(txt, Gothic.GOLD, 17, Gothic.heading_font())
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0, 0, 0, 0)
	sb.content_margin_top = 10
	sb.content_margin_bottom = 2
	l.add_theme_stylebox_override("normal", sb)
	return l


func _tabs(secs: Array, action: String) -> Control:
	var row := HFlowContainer.new()
	row.add_theme_constant_override("h_separation", 6)
	for s in secs:
		var b: Button = main._button(str(s.label), func(): main._press(action, str(s.k)), true)
		b.add_theme_font_size_override("font_size", 16)
		if s.get("on", false):
			b.add_theme_color_override("font_color", Gothic.GOLD)
			b.add_theme_stylebox_override("normal", main._sel_box)
		row.add_child(b)
	return row


func _grid(cols: int) -> GridContainer:
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 10)
	g.add_theme_constant_override("v_separation", 10)
	return g


# an item as a card: the icon big in its tier's frame, the name in the tier's colour, its tags, its lines, the price
func item_card(c: Dictionary, width: float) -> Control:
	var tc: Color = main.TIER_COL[clampi(int(c.get("tier", 0)), 0, main.TIER_COL.size() - 1)]
	var card := _card_box(tc)
	card.custom_minimum_size.x = width
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	var ic: Dictionary = c.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 64)
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	col.add_child(_label(str(c.get("name", "")), tc.lerp(Gothic.BONE, 0.15), 18, Gothic.heading_font()))
	col.add_child(_label(" · ".join(PackedStringArray(c.get("tags", []))), Gothic.DIM, 13))
	var body: Array = c.get("body", [])
	if not body.is_empty():
		var bb := VBoxContainer.new()
		bb.add_theme_constant_override("separation", 2)
		col.add_child(bb)
		page.render(bb, body, maxf(160.0, width - 64.0 - 44.0))
	var foot := HBoxContainer.new()
	foot.alignment = BoxContainer.ALIGNMENT_END
	col.add_child(foot)
	if c.has("btn"):
		foot.add_child(_btn(c.btn, float(c.get("price", 0.0))))
	elif c.has("state"):
		foot.add_child(_label(str(c.state), Gothic.DIM, 14, null, false))
	return card


# a supply: its count, name and what it does, and the button to buy it
func _supply(s: Dictionary) -> Control:
	var card := _card_box(Gothic.STONE.lightened(0.3), 1)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	var badge := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	var full := float(s.get("have", 0)) >= float(s.get("max", 1))
	sb.bg_color = Color("241c15")
	sb.border_color = Gothic.GOLD.darkened(0.3) if full else Gothic.STONE.lightened(0.2)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(22)
	sb.set_content_margin_all(6)
	badge.add_theme_stylebox_override("panel", sb)
	badge.custom_minimum_size = Vector2(54, 44)
	var cnt := _label("%d/%d" % [int(s.get("have", 0)), int(s.get("max", 0))], Gothic.GOLD if full else Gothic.BONE, 16, Gothic.heading_font(), false)
	cnt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cnt.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	badge.add_child(cnt)
	badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(badge)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_child(_label(str(s.get("name", "")), Gothic.BONE, 18, Gothic.heading_font()))
	col.add_child(_label(str(s.get("desc", "")), Gothic.DIM, 14))
	row.add_child(col)
	row.add_child(_btn(s.btn, float(s.get("price", 0.0))))
	if s.has("btn2"):
		row.add_child(_btn(s.btn2))
	return card


# ------------------------------------------------------------------ the Bone Market
func _market(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.add_child(Gothic.heading(str(d.get("title", "")), 22))
	v.add_child(_gold_line(str(main.T("You have")), float(d.get("gold", 0))))
	v.add_child(_label(str(d.get("lede", "")), Gothic.DIM, 14))
	v.add_child(_tabs(d.get("secs", []), "mk"))
	if d.has("note"):
		v.add_child(_label(str(d.note.m), main.BAD if str(d.note.c) == "bad" else main.OK, 15))
	var cols := 2 if width >= 640.0 else 1
	var cw := (width - 10.0 * (cols - 1)) / cols - 4.0
	if str(d.get("sec", "")) == "buy":
		v.add_child(_sub(str(d.get("potions_h", ""))))
		for p in d.get("potions", []):
			v.add_child(_supply(p))
		if d.has("salts"):
			v.add_child(_supply(d.salts))
		v.add_child(_sub(str(d.get("wares_h", ""))))
		if d.has("bag_note"):
			v.add_child(_label(str(d.bag_note), main.BAD, 15))
		var g := _grid(cols)
		for c in d.get("wares", []):
			g.add_child(item_card(c, cw))
		v.add_child(g)
	else:
		var head := HBoxContainer.new()
		head.add_theme_constant_override("separation", 14)
		var th := _sub(str(d.get("trophies_h", "")))
		th.autowrap_mode = TextServer.AUTOWRAP_OFF
		head.add_child(th)
		var tl := _gold_line("", float(d.get("trophies_total", 0)), 17)
		tl.size_flags_vertical = Control.SIZE_SHRINK_END
		head.add_child(tl)
		v.add_child(head)
		if d.has("trophies_empty"):
			v.add_child(_label(str(d.trophies_empty), Gothic.DIM, 15))
		var tg := _grid(cols)
		for t in d.get("trophies", []):
			tg.add_child(_trophy(t, cw))
		v.add_child(tg)
		if d.has("sell_all"):
			var sa := _btn(d.sell_all, float(d.get("trophies_total", 0)))
			sa.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
			v.add_child(sa)
		v.add_child(_sub(str(d.get("gear_h", ""))))
		if d.has("bulk"):
			var bb := VBoxContainer.new()
			v.add_child(bb)
			page.render(bb, d.bulk, width)
		if d.has("gear_empty"):
			v.add_child(_label(str(d.gear_empty), Gothic.DIM, 15))
		var g2 := _grid(cols)
		for c in d.get("gear", []):
			g2.add_child(item_card(c, cw))
		v.add_child(g2)
	return v


func _trophy(t: Dictionary, width: float) -> Control:
	# icon and name on top, the sell buttons on their own row below
	var card := _card_box(Gothic.STONE.lightened(0.3), 1)
	card.custom_minimum_size.x = width
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	v.add_child(row)
	var ic: Dictionary = t.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 44)
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 0)
	col.add_child(_label("%s  ×%d" % [str(t.get("name", "")), int(t.get("n", 0))], Gothic.BONE, 16, Gothic.heading_font()))
	col.add_child(_label(num(t.get("value", 0)) + " " + str(main.T("gold each")), Gothic.DIM, 13))
	row.add_child(col)
	var foot := HBoxContainer.new()
	foot.alignment = BoxContainer.ALIGNMENT_END
	foot.add_theme_constant_override("separation", 8)
	foot.add_child(_btn(t.btn))
	if t.has("btn2"):
		foot.add_child(_btn(t.btn2, float(t.get("price2", 0.0))))
	v.add_child(foot)
	return card
