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
	var all: Dictionary = main.state.get("screens", {}) if main.state.get("screens") is Dictionary else {}
	var d: Dictionary = all.get(str(n.get("k", "")), {})
	if d.is_empty():
		return null
	main._fetch_ids(_icon_ids(d))
	match str(d.k):
		"market":
			return _market(d, width)
		"army", "reserve":
			return _army(d, width)
		"charms":
			return _charms(d, width)
		"item":
			return _item(d, width)
		"skill":
			return _skill(d, width)
		"gate":
			return _gate(d, width)
		"town":
			return _town(d, width)
		"bmarket":
			return _bmarket(d, width)
		"places":
			return _places(d, width)
		"vcard":
			return _vcard(d, width)
		"bes":
			return _bes(d, width)
		"besg":
			return _besg(d, width)
		"title":
			return _title(d, width)
		"corpse":
			return _corpse(d, width)
		"doors":
			return _doors(d, width)
		"recs":
			return _recs(d, width)
		"mem":
			return _mem(d, width)
		"runs":
			return _runs(d, width)
		"purse":
			return _purse(d, width)
		"scar":
			return _scar(d, width)
		"picks":
			return _picks(d, width)
		"brews":
			return _brews(d, width)
		"pitc":
			return _pitc(d, width)
		"god":
			return _god(d, width)
		"crplan":
			return _crplan(d, width)
		"gdn":
			return _gdn(d, width)
		"cons":
			return _cons(d, width)
		"hforge":
			return _hforge(d, width)
		"homes":
			return _homes(d, width)
		"goals":
			return _goals(d, width)
		"status":
			return _status(d, width)
		"corr":
			return _corr(d, width)
		"notes":
			return _notes(d, width)
		"dawn":
			return _dawn(d, width)
		"prep":
			return _prep(d, width)
		"command":
			return _command(d, width)
		"loadouts":
			return _loadouts(d, width)
		"trial":
			return _trial(d, width)
		"tower":
			return _tower(d, width)
		"win":
			return _win(d, width)
		"fell":
			return _fell(d, width)
		"hunt":
			return _hunt(d, width)
		"gboard":
			return _gboard(d, width)
		"gpan":
			return _gpan(d, width)
		"wsend":
			return _wsend(d, width)
		"heats":
			return _heats(d.get("heats", []))
		"trialb":
			return _trialb(d)
	return null


# ------------------------------------------------------------------ pieces
func _icon_ids(d, out: Array = []) -> Array:
	if d is Dictionary:
		if d.has("ic") and d.ic is Dictionary and d.ic.has("k") and str(d.ic.k) != "":
			out.append(str(d.ic.k))
		for k in d:
			if k == "body" or k == "bulk" or k == "card" or k == "acts" or k == "rest" or k == "info" or k == "act" or k == "extra" or k == "lines" or k == "det":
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


func _label(txt: String, c: Color, px := 15, font: Font = null, wraps := true) -> Label:
	page.made += 1   # R86
	var l := Label.new()
	l.text = page._nums(txt)
	l.add_theme_color_override("font_color", c)
	l.add_theme_font_size_override("font_size", px)
	if font:
		l.add_theme_font_override("font", font)
	if wraps:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


## R103: a text kept to its first sentence on at most `lines` lines (cut with an ellipsis); the whole text shows on
## hover. Long explanations stay one hover away instead of filling the page.
func _brief(txt: String, c: Color, px := 14, lines := 1, font: Font = null) -> Label:
	var short := Gothic.first_sentence(txt)
	var l := _label(short, c, px, font, lines > 1)
	l.max_lines_visible = lines if lines > 1 else -1
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	l.clip_text = lines <= 1
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l.custom_minimum_size.x = 40
	if short != txt or txt.length() > 60:
		l.tooltip_text = Gothic.wrap_tip(txt)
		l.mouse_filter = Control.MOUSE_FILTER_PASS
	return l


## R103: a small "?" seal that holds an explanation on hover, beside a heading, in place of a paragraph under it.
func _hint(txt: String) -> Control:
	var h := Control.new()
	h.custom_minimum_size = Vector2(24, 24)
	h.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.tooltip_text = Gothic.wrap_tip(txt)
	h.mouse_filter = Control.MOUSE_FILTER_PASS
	var f := Gothic.heading_font()
	h.draw.connect(func():
		h.draw_circle(Vector2(12, 12), 11, Color("15100d"))
		h.draw_arc(Vector2(12, 12), 11, 0, TAU, 28, Gothic.GOLD.darkened(0.25), 1.5, true)
		if f:
			h.draw_string(f, Vector2(5.5, 18), "?", HORIZONTAL_ALIGNMENT_CENTER, 13, 16, Gothic.GOLD))
	return h


## R103: a heading with its explanation as a "?" seal beside it.
func _head_hint(head: Control, txt: String) -> Control:
	if txt.strip_edges() == "":
		return head
	var r := HBoxContainer.new()
	r.add_theme_constant_override("separation", 10)
	if head is Label:
		(head as Label).autowrap_mode = TextServer.AUTOWRAP_OFF
	r.add_child(head)
	r.add_child(_hint(txt))
	return r


func _card_box(edge: Color, left := 4) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", Gothic.card(edge, left))   # A5: a plate with a strip in the edge colour
	return p


func _btn(b: Dictionary, price := 0.0) -> Button:
	var label := str(b.get("label", ""))
	if price > 0.0:
		label += "  ·  " + num(price)
	var btn: Button = main._button(label, func(): main._press(str(b.a), b.get("k")), bool(b.get("on", true)), str(b.get("tip", "")))
	main.tag_ak(btn, b.a, b.get("k"))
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
	var tex := TextureRect.new()
	tex.texture = _coin()
	tex.custom_minimum_size = Vector2(px, px)
	tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(tex)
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
		main.tag_ak(b, action, s.k)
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


# ------------------------------------------------------------------ shelves (B2)
# A shelf: picture tiles in rows, each a whole button: the picture, the name, the price or a word under it. What a thing
# does is on hover; the picked one's card opens under its shelf.
func _shelf(tiles: Array, width: float, tw := 104.0, pic := 58.0) -> Control:
	var cols := maxi(1, int((width + 6.0) / (tw + 6.0)))
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var w := floorf((width - 6.0 * (cols - 1)) / cols)
	if tiles.size() < cols:   # a short shelf keeps its tiles a tile's width
		w = minf(w, tw * 1.25)
	for t in tiles:
		var p := _ptile(t, w, pic)
		if tiles.size() >= cols:
			p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		g.add_child(p)
	return g


func _price_row(n: float, coin := "gold", poor := false, px := 14) -> HBoxContainer:   # a coin and the number
	var r := HBoxContainer.new()
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.add_theme_constant_override("separation", 4)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var c := Control.new()
	c.custom_minimum_size = Vector2(px, px)
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.draw.connect(func(): _coin_glyph(c, coin, Vector2(px, px) * 0.5, px * 0.46, COIN_COL.get(coin, Gothic.GOLD)))
	r.add_child(c)
	var l := _label(num(n), Gothic.BLOOD.lightened(0.25) if poor else Gothic.GOLD, px, Gothic.body_font(), false)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.add_child(l)
	return r


func _sign_box(sg: Array, px: float, col: Color) -> Control:   # a drawn sign as a control
	var g := Control.new()
	g.custom_minimum_size = Vector2(px, px)
	g.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): match_sign(g, str(sg[0]), str(sg[1]), Vector2(px, px) * 0.5, px * 0.38, col))
	return g


func _ptile(t: Dictionary, w: float, pic := 58.0) -> Button:
	var on := bool(t.get("on", true))
	var sel := bool(t.get("sel", false))
	var own := bool(t.get("own", false))
	var dim := (bool(t.get("off", false)) or not on) and not own
	var tier := int(t.get("tier", -1))
	var tc: Color = main.TIER_COL[clampi(tier, 0, main.TIER_COL.size() - 1)] if tier >= 0 else Gothic.BONE
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.disabled = not on
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	_tile_look(b, sel, Gothic.GOLD)
	var k = t.get("k")
	var a := str(t.get("a", ""))
	b.pressed.connect(func(): main._press(a, k))
	main.tag_ak(b, a, k)
	var v := VBoxContainer.new()
	v.set_anchors_preset(Control.PRESET_FULL_RECT)
	v.offset_left = 4
	v.offset_right = -4
	v.offset_top = 6
	v.offset_bottom = -5
	v.add_theme_constant_override("separation", 2)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(v)
	var ic: Dictionary = t.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, int(pic))
		fr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		(fr.get_child(0) as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
		if dim:
			fr.modulate = Color(0.55, 0.53, 0.5)
		v.add_child(fr)
	elif t.has("g"):
		v.add_child(_sign_box(t.g, pic * 0.75, (Gothic.GOLD if sel or own else Gothic.BONE.darkened(0.1)) if not dim else Gothic.DIM.darkened(0.3)))
	var bf := Gothic.body_font()
	var nm := str(t.get("name", ""))
	var col := tc.lerp(Gothic.BONE, 0.2) if tier >= 0 else (Gothic.GOLD if sel else Gothic.BONE)
	var lab := _label(nm, col if not dim else col.lerp(Gothic.DIM, 0.6), 13, bf)
	lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lab.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lab.size_flags_vertical = Control.SIZE_EXPAND_FILL
	lab.max_lines_visible = 2
	lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	lab.add_theme_constant_override("line_spacing", -3)
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(lab)
	var h := 6.0 + (pic + 8.0 if not ic.is_empty() else (pic * 0.75 + 4.0 if t.has("g") else 0.0)) + 32.0 + 5.0
	if t.has("sub2"):
		var s2 := _label(str(t.sub2), Gothic.DIM, 12, bf, false)
		s2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		s2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(s2)
		h += 17.0
	if t.has("price"):
		var two := float(t.get("dust", 0.0)) > 0.0
		var pr := _price_row(float(t.price), str(t.get("coin", "gold")), bool(t.get("poor", false)), 12 if two else 14)
		if two:
			pr.add_child(_price_row(float(t.dust), "dust", false, 12))
		v.add_child(pr)
		h += 21.0
	elif str(t.get("sub", "")) != "":
		var sl := _label(str(t.sub), Color("8fd08a") if own else Gothic.DIM, 12, bf, false)
		sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sl.clip_text = true
		sl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(sl)
		h += 21.0
	b.custom_minimum_size = Vector2(w, h)
	if float(t.get("n", 1.0)) > 1.0:
		var nl := _over_label(b, "×" + num(t.n), Gothic.BONE, 13, Rect2(6, 3, 0, 16), Gothic.heading_font())
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	if t.has("rank"):
		var rl := _over_label(b, str(t.rank), _rank_col(int(t.get("ri", 0))), 14, Rect2(7, 3, 0, 16), Gothic.heading_font())
		rl.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	if t.get("gem", false):   # a spirit sits in it
		var gm := _sign_box(["coin", "spirits"], 18, Color("a8d0e6"))
		gm.position = Vector2(w - 24.0, 4)
		b.add_child(gm)
	return b


# a supply: its bottle, how many you carry, the button to buy (or brew) it; what it does is on hover
const SUPPLY_COL := {"hp": Color("b2342a"), "mp": Color("3f6fc0"), "salt": Color("dccfb4")}
func _supply(s: Dictionary, width: float) -> Control:
	var card := _card_box(Gothic.STONE.lightened(0.3), 1)
	card.custom_minimum_size.x = width
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.tooltip_text = Gothic.wrap_tip(str(s.get("desc", "")))
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 6)
	card.add_child(col)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	col.add_child(row)
	var have := int(s.get("have", 0))
	var mx := int(s.get("max", 0))
	var vk := str(s.get("v", ""))
	var g := Control.new()
	g.custom_minimum_size = Vector2(34, 42)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var vc: Color = SUPPLY_COL.get(vk, Color("3f6fc0"))
	g.draw.connect(func():
		if vk == "salt":
			_coin_glyph(g, "salt", Vector2(17, 21), 15.0, vc)
		elif s.get("g", "") == "bag":
			_bag_glyph(g, Vector2(17, 22), 15.0)
		else:
			_vessel(g, "bottle", Vector2(17, 22), 16.0, vc))
	row.add_child(g)
	var words := VBoxContainer.new()
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	words.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	words.add_theme_constant_override("separation", 1)
	row.add_child(words)
	var nl := _label(str(s.get("name", "")), Gothic.BONE, 15, Gothic.heading_font(), false)
	nl.clip_text = true
	nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(nl)
	if s.has("slots"):
		words.add_child(_label(str(s.slots), Gothic.DIM, 14, null, false))
	else:
		var p := _pips(have, mx, Gothic.GOLD, 16.0)
		p.tooltip_text = "%d/%d" % [have, mx]
		words.add_child(p)
	var foot := HBoxContainer.new()
	foot.alignment = BoxContainer.ALIGNMENT_END
	foot.add_theme_constant_override("separation", 6)
	var flat := width >= 280.0 and not s.has("btn2")   # room for the button on the same line
	if flat:
		foot.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	if s.has("state"):
		foot.add_child(_label(str(s.state), Color("8fd08a"), 14, null, false))
	if s.has("btn2"):
		foot.add_child(_small(_btn(s.btn2)))
	if s.has("btn"):
		foot.add_child(_small(_btn(s.btn, float(s.get("price", 0.0)))))
	(row if flat else col).add_child(foot)
	return card


func _bag_glyph(ci: CanvasItem, c: Vector2, r: float) -> void:   # a tied sack
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.3, -0.45) * r, c + Vector2(0.3, -0.45) * r, c + Vector2(0.85, 0.35) * r, c + Vector2(0.6, 0.95) * r, c + Vector2(-0.6, 0.95) * r, c + Vector2(-0.85, 0.35) * r]), Color("7a5c3a"))
	ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.45, -0.95) * r, c + Vector2(0.45, -0.95) * r, c + Vector2(0.25, -0.5) * r, c + Vector2(-0.25, -0.5) * r]), Color("937048"))
	ci.draw_line(c + Vector2(-0.35, -0.47) * r, c + Vector2(0.35, -0.47) * r, Gothic.GOLD, 2.0)


func _supplies(list: Array, width: float) -> Control:
	var cols := clampi(int((width + 8.0) / 218.0), 1, maxi(1, list.size()))
	var g := _grid(cols)
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	for s in list:
		g.add_child(_supply(s, floorf((width - 8.0 * (cols - 1)) / cols)))
	return g


func _head_row(head: Control, right: Array) -> Control:   # a heading with something at the far end of its line
	var r := HBoxContainer.new()
	r.add_theme_constant_override("separation", 10)
	if head is Label:
		(head as Label).autowrap_mode = TextServer.AUTOWRAP_OFF
	head.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r.add_child(head)
	for c in right:
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		r.add_child(c)
	return r


func _sub_q(txt: String, q: String) -> Control:   # a small heading and its "?" seal
	return _head_hint(_sub(txt), q)


func _news(d: Dictionary, v: Container) -> void:   # what the last press did
	if d.has("note"):
		v.add_child(_label(str(d.note.m), main.BAD if str(d.note.c) == "bad" else main.OK, 15))


# ------------------------------------------------------------------ the Bone Market
func _market(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var purse := [_price_row(float(d.get("gold", 0)), "gold", false, 20)]
	if d.has("ess"):
		var er := _price_row(float(d.ess), "ess", false, 20)
		er.mouse_filter = Control.MOUSE_FILTER_PASS
		er.tooltip_text = str(d.get("ess_w", ""))
		purse.push_front(er)
	v.add_child(_head_row(_head_hint(Gothic.heading(str(d.get("title", "")), 22), str(d.get("lede", ""))), purse))
	v.add_child(_homes({"kind": "secs", "tabs": d.get("secs", [])}, width))
	_news(d, v)
	match str(d.get("sec", "")):
		"buy":
			_mk_buy(d, v, width)
		"forge":
			_mk_forge(d, v, width)
		"altar":
			_mk_altar(d, v, width)
		"spirits":
			_mk_spirits(d, v, width)
		_:
			_mk_sell(d, v, width)
	return v


func _mk_buy(d: Dictionary, v: Container, width: float) -> void:
	v.add_child(_sub(str(d.get("wares_h", ""))))
	if d.has("bag_note"):
		v.add_child(_label(str(d.bag_note), main.BAD, 15))
	if width >= 700.0 and d.has("pick"):   # room to read the picked piece beside the shelf
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		var sh := _shelf(d.get("wares", []), 236.0, 108.0, 58.0)
		sh.custom_minimum_size.x = 236.0
		row.add_child(sh)
		var ic := item_card(d.pick, width - 244.0)
		ic.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(ic)
		v.add_child(row)
	else:
		v.add_child(_shelf(d.get("wares", []), width, 108.0, 64.0))
		if d.has("pick"):
			v.add_child(item_card(d.pick, width))
	v.add_child(_sub(str(d.get("supplies_h", ""))))
	v.add_child(_supplies(d.get("supplies", []), width))


func _mk_sell(d: Dictionary, v: Container, width: float) -> void:
	var right := []
	if d.has("sell_all"):
		right.append(_btn(d.sell_all, float(d.get("trophies_total", 0))))
	v.add_child(_head_row(_sub(str(d.get("trophies_h", ""))), right))
	if d.has("trophies_empty"):
		v.add_child(_label(str(d.trophies_empty), Gothic.DIM, 15))
	else:
		var cols := maxi(1, int((width + 6.0) / 176.0))
		var g := _grid(cols)
		g.add_theme_constant_override("h_separation", 6)
		g.add_theme_constant_override("v_separation", 6)
		var w := floorf((width - 6.0 * (cols - 1)) / cols)
		for t in d.get("trophies", []):
			g.add_child(_trophy(t, w))
		v.add_child(g)
	v.add_child(_sub(str(d.get("gear_h", ""))))
	if d.has("gear_empty"):
		v.add_child(_label(str(d.gear_empty), Gothic.DIM, 15))
	else:
		v.add_child(_shelf(d.get("gear", []), width, 92.0, 50.0))
	if d.has("pick"):
		v.add_child(item_card(d.pick, width))
	if d.has("bulk"):
		var bb := VBoxContainer.new()
		v.add_child(bb)
		page.render(bb, d.bulk, width)


func _trophy(t: Dictionary, width: float) -> Control:   # a trophy: its picture, how many, sell one or all
	var card := _card_box(Gothic.STONE.lightened(0.3), 1)
	card.custom_minimum_size.x = width
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.tooltip_text = Gothic.wrap_tip("%s ×%d\n%s %s" % [str(t.get("name", "")), int(t.get("n", 0)), num(t.get("value", 0)), str(main.T("gold each"))])
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(row)
	var ic: Dictionary = t.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 40)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		(fr.get_child(0) as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 0)
	col.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var nl := _label(str(t.get("name", "")), Gothic.BONE, 13, Gothic.body_font())
	nl.max_lines_visible = 2
	nl.custom_minimum_size.y = 40
	nl.add_theme_constant_override("line_spacing", -3)
	nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(nl)
	var cl := _label("×" + num(t.get("n", 0)), Gothic.GOLD, 14, Gothic.heading_font(), false)
	cl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(cl)
	row.add_child(col)
	var foot := HFlowContainer.new()
	foot.alignment = FlowContainer.ALIGNMENT_END
	foot.add_theme_constant_override("h_separation", 4)
	foot.add_theme_constant_override("v_separation", 4)
	if t.has("btn2"):   # "Sell 1", then the lot by its worth
		foot.add_child(_small(_btn(t.btn)))
		var all: Dictionary = (t.btn2 as Dictionary).duplicate()
		all["tip"] = all.label
		all["label"] = num(t.get("price2", 0.0))
		var ab := _small(_btn(all))
		ab.icon = _coin()
		ab.add_theme_constant_override("icon_max_width", 16)
		foot.add_child(ab)
	else:
		foot.add_child(_small(_btn(t.btn, float(t.get("value", 0.0)))))
	v.add_child(foot)
	return card


func _mk_forge(d: Dictionary, v: Container, width: float) -> void:
	v.add_child(_sub_q(str(d.get("forge_h", "")), str(d.get("forge_q", ""))))
	if d.has("bag_note"):
		v.add_child(_label(str(d.bag_note), main.BAD, 15))
	if d.has("forge_empty"):
		v.add_child(_label(str(d.forge_empty), Gothic.DIM, 15))
	for r in d.get("forge_rows", []):
		v.add_child(_forge_row(r, width))
	v.add_child(_sub(str(d.get("supplies_h", ""))))
	v.add_child(_supplies(d.get("supplies", []), width))
	if d.has("link"):
		var lb := _btn(d.link)
		lb.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		v.add_child(lb)


func _slot_btn(t: Dictionary) -> Button:   # a gear slot as a small tile
	return _ptile(t, 84.0, 44.0)


func _forge_row(r: Dictionary, width: float) -> Control:   # a gate's forge: its letter, trophies on a meter, the price, a tile a slot
	var tc: Color = main.TIER_COL[clampi(int(r.get("tier", 0)), 0, main.TIER_COL.size() - 1)]
	var card := _card_box(tc, 3)
	card.custom_minimum_size.x = width
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	if r.has("g"):
		row.add_child(_sign_box(r.g, 44, tc))
	else:
		row.add_child(_glyph({"kind": "gate", "rank": r.rank, "ri": r.ri}, 44))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	col.add_child(_label(str(r.get("name", "")), Gothic.BONE, 17, Gothic.heading_font()))
	col.add_child(_label(str(r.get("what", "")), tc.lerp(Gothic.BONE, 0.15), 14))
	var line := HBoxContainer.new()
	line.add_theme_constant_override("separation", 10)
	col.add_child(line)
	var have := float(r.get("have", 0))
	var need := maxf(1.0, float(r.get("need", 1)))
	line.add_child(_sign_box(["rec", "skull"], 18, Gothic.BONE if have >= need else Gothic.DIM))
	line.add_child(_label("%d/%d" % [int(have), int(need)], Color("8fd08a") if have >= need else Gothic.DIM, 14, null, false))
	line.add_child(_price_row(float(r.get("price", 0)), "gold", bool(r.get("poor", false))))
	for t in r.get("slots", []):
		row.add_child(_slot_btn(t))
	return card


func _mk_altar(d: Dictionary, v: Container, width: float) -> void:
	v.add_child(_sub_q(str(d.get("altar_h", "")), str(d.get("altar_q", ""))))
	if d.has("altar_empty"):
		v.add_child(_label(str(d.altar_empty), Gothic.DIM, 15))
	else:
		v.add_child(_shelf(d.get("altar", []), width, 100.0, 54.0))
	v.add_child(_sub(str(main.T("Bag"))))
	v.add_child(_supply(d.get("bag", {}), minf(width, 340.0)))
	(v.get_child(v.get_child_count() - 1) as Control).size_flags_horizontal = Control.SIZE_SHRINK_BEGIN


func _mk_spirits(d: Dictionary, v: Container, width: float) -> void:
	if not d.has("spirits_h"):
		return
	v.add_child(_sub_q(str(d.spirits_h), str(d.get("spirits_q", ""))))
	if d.has("sp_note"):
		v.add_child(_label(str(d.sp_note), Gothic.DIM, 15))
	if d.has("sp_empty"):
		v.add_child(_label(str(d.sp_empty), Gothic.DIM, 15))
	else:
		v.add_child(_shelf(d.get("spirits", []), width, 92.0, 46.0))
	if d.has("sp_pan"):
		v.add_child(_spirit_pan(d.sp_pan, width))
	if d.has("spells"):
		v.add_child(_sub(str(d.spells_h)))
		for s in d.spells:
			var card := _card_box(Gothic.STONE.lightened(0.3), 1)
			var row := HBoxContainer.new()
			row.add_theme_constant_override("separation", 10)
			card.add_child(row)
			if not (s.ic as Dictionary).is_empty():
				row.add_child(main._pic_frame(s.ic, 34))
			var col := VBoxContainer.new()
			col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			col.add_theme_constant_override("separation", 0)
			col.add_child(_label(str(s.name), Gothic.BONE, 15, Gothic.heading_font()))
			col.add_child(_brief(str(s.desc), Gothic.DIM, 14))
			row.add_child(col)
			row.add_child(_small(_btn(s.btn)))
			v.add_child(card)
	if d.has("wisps"):
		v.add_child(_sub(str(d.wisps_h)))
		v.add_child(_label(str(d.wisps), Gothic.BONE.darkened(0.15), 14))
	if d.has("sockets"):
		v.add_child(_sub("%s · %s" % [str(d.sockets_h), str(d.sockets_q)]))
		v.add_child(_shelf(d.sockets, width, 104.0, 50.0))
	if d.has("calls"):
		v.add_child(_sub(str(d.calls_h)))
		v.add_child(_shelf(d.calls, width, 104.0, 50.0))


func _spirit_pan(p: Dictionary, width: float) -> Control:   # the picked spirit: its power in each slot, its two other uses, the gear it can go into
	var card := _card_box(Color("a8d0e6").darkened(0.35), 3)
	card.custom_minimum_size.x = width
	var iw := width - 28.0
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	card.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	v.add_child(head)
	if not (p.get("ic", {}) as Dictionary).is_empty():
		var fr: Control = main._pic_frame(p.ic, 56)
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		head.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	head.add_child(col)
	var nl := _label("%s · %s" % [str(p.get("name", "")), str(p.get("kit", ""))] if str(p.get("kit", "")) != "" else str(p.get("name", "")), Gothic.BONE, 18, Gothic.heading_font())
	col.add_child(nl)
	for w in p.get("powers", []):
		var r := HBoxContainer.new()
		r.add_theme_constant_override("separation", 8)
		var sg := _sign_box(w.g, 22, Gothic.GOLD)
		sg.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		sg.tooltip_text = str(w.slot)
		sg.mouse_filter = Control.MOUSE_FILTER_PASS
		r.add_child(sg)
		var tl := _label(str(w.t), Gothic.BONE.darkened(0.12), 14)
		tl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r.add_child(tl)
		col.add_child(r)
	var bs := HFlowContainer.new()
	bs.add_theme_constant_override("h_separation", 6)
	bs.add_theme_constant_override("v_separation", 6)
	for b in p.get("btns", []):
		var bt := _btn(b)
		if bt.get_combined_minimum_size().x > iw:   # "Free as a wisp (...)" is long in Turkish
			bt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			bt.custom_minimum_size.x = iw
		bs.add_child(bt)
	v.add_child(bs)
	if not (p.get("bind", []) as Array).is_empty():
		v.add_child(_label(str(p.get("bind_h", "")), Gothic.GOLD, 15, Gothic.heading_font()))
		v.add_child(_shelf(p.bind, iw, 88.0, 44.0))
	return card


# ------------------------------------------------------------------ the black market
func _bmarket(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.add_child(_head_hint(Gothic.heading(str(d.get("title", "")), 22), str(d.get("q", ""))))
	if d.has("shut"):
		var r := HBoxContainer.new()
		r.add_theme_constant_override("separation", 12)
		var sl := _label(str(d.shut), Gothic.GOLD, 17, Gothic.heading_font())
		sl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r.add_child(sl)
		var p := _pips(int(d.pips[0]), int(d.pips[1]), Gothic.GOLD, 18.0)   # the days gone since it was last here
		p.tooltip_text = ""
		r.add_child(p)
		v.add_child(r)
	var cols := 3 if width >= 760.0 else (2 if width >= 460.0 else 1)
	var w := floorf((width - 8.0 * (cols - 1)) / cols)
	for part in ["trades", "conv"]:
		if not d.has(part):
			continue
		if part == "conv":
			v.add_child(_sub(str(d.get("conv_h", ""))))
		var g := _grid(cols)
		g.add_theme_constant_override("h_separation", 8)
		g.add_theme_constant_override("v_separation", 8)
		for t in d[part]:
			g.add_child(_trade(t, w, bool(d.get("open", false))))
		v.add_child(g)
	return v


func _trade(t: Dictionary, w: float, open: bool) -> Control:   # what you get, what it takes, the button; behind bars while the stall is shut
	var used := bool(t.get("used", false))
	var card := _card_box(Gothic.GOLD.darkened(0.3) if open and not used else Gothic.STONE, 1)
	card.custom_minimum_size.x = w
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	card.add_child(v)
	var sg := _sign_box(t.g, 60, (Gothic.GOLD if open and not used else Gothic.BONE.darkened(0.35)))
	v.add_child(sg)
	if not open:
		var bars := Control.new()
		bars.set_anchors_preset(Control.PRESET_FULL_RECT)
		bars.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bars.draw.connect(func():
			for i in 5:
				bars.draw_line(Vector2(6 + i * 12, 2), Vector2(6 + i * 12, 58), Color("6a625a"), 2.5)
			bars.draw_line(Vector2(0, 14), Vector2(60, 14), Color("6a625a"), 2.5)
			bars.draw_line(Vector2(0, 46), Vector2(60, 46), Color("6a625a"), 2.5))
		sg.add_child(bars)
	var nl := _label(str(t.get("name", "")), Gothic.BONE if not used else Gothic.DIM, 16, Gothic.heading_font())
	nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(nl)
	var tl := _label(str(t.get("take", "")), Gothic.DIM.lightened(0.15), 14)
	tl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tl.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(tl)
	if open:
		if t.has("slots"):
			var r := HBoxContainer.new()
			r.alignment = BoxContainer.ALIGNMENT_CENTER
			r.add_theme_constant_override("separation", 5)
			for s in t.slots:
				r.add_child(_ptile(s, minf(76.0, (w - 40.0) / 3.0), 36.0))
			v.add_child(r)
		else:
			var b := _btn(t.btn)
			b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			v.add_child(b)
	return card


# ------------------------------------------------------------------ the army and the Reserve
const ROLE_COL := {"vanguard": Color("8fa3b8"), "striker": Color("d0604a"), "mender": Color("9fc47a"), "reaper": Color("b684ec"), "hexer": Color("5fa8f0")}

func _rank_col(i: int) -> Color:
	return main.TIER_COL[clampi(i, 0, main.TIER_COL.size() - 1)]


func _bar(frac: float, c: Color, h := 6) -> Control:   # a thin meter
	var bar := Control.new()
	bar.custom_minimum_size.y = h
	bar.mouse_filter = Control.MOUSE_FILTER_PASS
	var f := clampf(frac, 0.0, 1.0)
	bar.draw.connect(func():
		var r := Rect2(Vector2.ZERO, bar.size)
		bar.draw_rect(r, Color("0c0a08"))
		if f > 0.0:
			bar.draw_rect(Rect2(Vector2(1, 1), Vector2((bar.size.x - 2) * f, bar.size.y - 2)), c)
		bar.draw_rect(r, Color("2a241e"), false, 1.0))
	return bar


func _hp_col(m: Dictionary) -> Color:
	var f := float(m.hp) / maxf(1.0, float(m.maxHp))
	if f <= 0.0:
		return Color("4a4038")
	return Color("b2342a") if f >= 0.3 else Color("e0703a")


func _chip(t: Dictionary, short := true) -> Control:   # a trait as a small lettered seal, its name and effect on hover
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	var mk := str(t.get("c", "")) == "mk"
	var cm := str(t.get("c", "")) == "cmdr"
	sb.bg_color = Color("1f1914")
	sb.border_color = Color("8e5fc0") if mk else (Gothic.GOLD if cm else Color("5a4e40"))
	sb.set_border_width_all(1)
	sb.set_corner_radius_all(9 if short else 3)
	sb.content_margin_left = 5
	sb.content_margin_right = 5
	p.add_theme_stylebox_override("panel", sb)
	var txt := str(t.n)
	var l := _label(txt.substr(0, 1) if short else txt, Color("c9a8f0") if mk else Gothic.BONE, 12 if short else 13, null, false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(l)
	if short:
		p.custom_minimum_size = Vector2(18, 18)
	p.tooltip_text = Gothic.wrap_tip(txt + ": " + str(t.get("tip", "")))
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	return p


func _army(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var items: Array = d.get("items", [])
	if str(d.get("mode", "")) == "list":   # R65 B: every minion's full card, an open one edged gold
		var pool := _pool_take(str(d.get("k", "")))
		for m in items:
			v.add_child(_pooled(pool, [m, width, "list"], func(): return _open_card(m, width, m.get("open", false))))
		return v
	if str(d.get("mode", "")) == "compact":
		var pool := _pool_take(str(d.get("k", "")))
		for m in items:
			if m.get("open", false):
				v.add_child(_pooled(pool, [m, width, "open"], func(): return _open_card(m, width)))
			else:
				v.add_child(_pooled(pool, [m, width, "row"], func(): return _mrow(m, width)))
		return v
	# portraits: a wall of framed faces, any open card under its row, across the whole width
	var pw := 132.0
	var cols := maxi(1, int((width + 10.0) / (pw + 10.0)))
	var g: GridContainer = null
	var opened: Array = []
	for i in items.size():
		if i % cols == 0:
			if g != null:
				v.add_child(g)
				for o in opened:
					v.add_child(_open_card(o, width))
				opened = []
			g = _grid(cols)
		g.add_child(_portrait(items[i], (width - 10.0 * (cols - 1)) / cols))
		if items[i].get("open", false):
			opened.append(items[i])
	if g != null:
		v.add_child(g)
		for o in opened:
			v.add_child(_open_card(o, width))
	return v


# R65 B: a minion's card or row whose data did not change is moved over from the last drawing instead of built again
var _cards := {}       # list ("army", "reserve") -> {key: control}, from the last time it was drawn
var _cur_list := ""

func _pool_take(list: String) -> Dictionary:
	var pool: Dictionary = _cards.get(list, {})
	_cards[list] = {}
	_cur_list = list
	return pool

## The cards kept from the last drawing, for freeing at exit.
func kept() -> Array:
	var out := []
	for l in _cards.values():
		out += (l as Dictionary).values()
	return out

func _pooled(pool: Dictionary, what: Array, make: Callable) -> Control:
	var key := what.hash()
	var c = pool.get(key)
	if c != null and is_instance_valid(c) and not c.is_queued_for_deletion():
		pool.erase(key)
		if c.get_parent() != null:
			c.get_parent().remove_child(c)
	else:
		c = make.call()
	_cards[_cur_list][key] = c
	return c


## R91: a body on a little plinth in its own small world, lit from the front and edged from behind, turning slowly:
## the same model the field shows (model.gd), at rest.
const Model = preload("res://scripts/model.gd")
const FigureS = preload("res://scripts/figure.gd")

func turntable(u: Dictionary, px: Vector2, pose := "stand") -> Control:
	var frame := PanelContainer.new()
	var fs := StyleBoxFlat.new()
	fs.bg_color = Color("0e0b09")
	fs.border_color = Gothic.GOLD.darkened(0.45)
	fs.set_border_width_all(1)
	fs.set_corner_radius_all(4)
	frame.add_theme_stylebox_override("panel", fs)
	var svc := SubViewportContainer.new()
	svc.stretch = true
	svc.custom_minimum_size = px
	svc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.add_child(svc)
	var sv := SubViewport.new()
	sv.own_world_3d = true
	sv.transparent_bg = true
	sv.msaa_3d = Viewport.MSAA_4X
	sv.size = Vector2i(px)
	svc.add_child(sv)
	var env := Environment.new()
	env.background_mode = Environment.BG_CLEAR_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("4a4250")
	env.ambient_light_energy = 0.6
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.glow_enabled = true
	env.glow_intensity = 0.5
	var we := WorldEnvironment.new()
	we.environment = env
	sv.add_child(we)
	var key := DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-30, 25, 0)
	key.light_color = Color("f0d8b0")
	key.light_energy = 1.1
	sv.add_child(key)
	var rim := OmniLight3D.new()
	rim.position = Vector3(-0.6, 1.4, -1.3)
	rim.light_color = Color("7dff9a")
	rim.light_energy = 1.6
	rim.omni_range = 3.0
	sv.add_child(rim)
	var spin := Node3D.new()
	sv.add_child(spin)
	var plinth := CylinderMesh.new()
	plinth.top_radius = 0.42
	plinth.bottom_radius = 0.48
	plinth.height = 0.08
	var pm := StandardMaterial3D.new()
	pm.albedo_color = Color("2a241e")
	pm.roughness = 0.9
	var pmi := MeshInstance3D.new()
	pmi.mesh = plinth
	pmi.material_override = pm
	pmi.position.y = -0.04
	spin.add_child(pmi)
	var m: Array = u.get("mat", [])
	var col := Color(str(m[1])) if m.size() > 1 else FigureS.kind_color(str(u.get("kind", "")), false)
	col = col.lerp(FigureS.BONE, 0.35)
	var rig = Model.new()
	rig.build(u, col, pose != "stand")   # a body on the raise screen is a foe's: it keeps its living shape
	spin.add_child(rig)
	var h: float = maxf(1.0, float(rig.height))
	var cam := Camera3D.new()
	cam.fov = 30.0
	cam.position = Vector3(0, h * 0.62, h * 2.35)
	if pose == "stand" and u.has("gear"):   # the hero holds a staff or lantern out to the side: step back so it stays in the frame as it turns
		cam.position = Vector3(0, h * 0.86, h * 3.1)
	cam.rotation_degrees.x = -7.0
	sv.add_child(cam)
	spin.rotation.y = -0.5
	if pose != "stand":   # R93: a fallen body lies on its back on the dark earth, seen from above and the side
		rig.set_process(false)
		var dead: bool = rig.can_lie()   # a pack body lies where its own death left it
		if not dead:
			rig.still()
			if rig.plan == "beast" or rig.plan == "insect":   # four legs or more: over on its side, not up on its tail
				rig.rotation = Vector3(0, 0, PI / 2.0)
				rig.position = Vector3(h * 0.3, 0.14, 0)
			else:
				rig.rotation = Vector3(-PI / 2.0, 0, 0.18)
				rig.position = Vector3(0, 0.14, h * 0.42)
		else:
			rig.laid()
		spin.rotation.y = PI / 2.0 - 0.12   # head to the left, laid across the frame
		pmi.mesh.top_radius = h * 0.75
		pmi.mesh.bottom_radius = h * 0.8
		pm.albedo_color = Color("1c1714")
		rim.light_color = Color("c8d4ff") if pose == "lie" else Color("6a6460")
		rim.light_energy = 0.9
		cam.position = Vector3(0, h * 1.95, h * 1.5) if not dead else Vector3(0, h * 2.2, h * 1.95)
		cam.rotation_degrees.x = -52.0
		if pose == "spent":   # the raise failed: it is only bones and dust now
			key.light_energy = 0.5
		return frame
	var tw := spin.create_tween().set_loops()
	tw.tween_property(spin, "rotation:y", TAU - 0.5, 14.0).from(-0.5)
	return frame


func _open_card(m: Dictionary, width: float, gold := true) -> Control:
	var card := _card_box(Gothic.GOLD, 2) if gold else _card_box(Gothic.STONE.lightened(0.3), 1)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	card.add_child(row)
	var ic: Dictionary = m.get("ic", {})
	var face := VBoxContainer.new()
	face.add_theme_constant_override("separation", 4)
	row.add_child(face)
	var body: Dictionary = {}
	for u in main.state.get("army", []):   # R91: the minion's own body, turning slowly, when it is in the army
		if str(u.get("key", "")) == "m" + str(m.get("uid", "")):
			body = u
	if not body.is_empty() and main.arena.figure_style == "models":
		face.add_child(turntable(body, Vector2(132, 168)))
	elif not ic.is_empty():
		face.add_child(main._pic_frame(ic, 96))
	face.add_child(_bar(float(m.hp) / maxf(1.0, float(m.maxHp)), _hp_col(m)))
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 4)
	bb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(bb)
	var nm := HBoxContainer.new()
	nm.add_theme_constant_override("separation", 8)
	nm.add_child(_label(str(m.nick), Gothic.GOLD, 22, Gothic.heading_font(), false))
	var ti := _label(str(m.title), Gothic.DIM, 15)
	ti.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ti.size_flags_vertical = Control.SIZE_SHRINK_END
	nm.add_child(ti)
	bb.add_child(nm)
	page.render(bb, m.get("card", []), width - 24.0 - 114.0)
	return card


func _portrait(m: Dictionary, w: float) -> Control:
	var rc := _rank_col(int(m.get("rankI", 0)))
	var down := float(m.hp) <= 0.0
	var card := _card_box(Gothic.GOLD if m.get("open", false) else (rc if m.get("elite", false) else Gothic.STONE.lightened(0.35)), 1)
	card.custom_minimum_size.x = w
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	card.tooltip_text = Gothic.wrap_tip("%s, %s · %s · %s %d · %s %d/%d" % [m.nick, m.title, m.role_l, main.T("Lv"), int(m.lvl), main.T("HP"), int(m.hp), int(m.maxHp)])
	var uid := str(m.uid)
	card.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			main._press("mdet", uid))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 3)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(v)
	# the face, with its rank in the corner and its level under it
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 6)
	v.add_child(top)
	var ic: Dictionary = m.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 72)
		if down:
			fr.modulate = Color(0.55, 0.5, 0.5)
		top.add_child(fr)
	var side := VBoxContainer.new()
	side.add_theme_constant_override("separation", 0)
	top.add_child(side)
	side.add_child(_label(str(m.rank), rc, 22, Gothic.heading_font(), false))
	side.add_child(_label(str(int(m.lvl)), Gothic.BONE, 15, Gothic.heading_font(), false))
	var role := _label(str(m.role_l).substr(0, 3), ROLE_COL.get(str(m.role), Gothic.DIM), 12, null, false)
	role.tooltip_text = Gothic.wrap_tip(str(m.role_l))
	side.add_child(role)
	# stage seals
	var pips := HBoxContainer.new()
	pips.add_theme_constant_override("separation", 3)
	for i in int(m.get("stmax", 0)):
		var r := ColorRect.new()
		r.custom_minimum_size = Vector2(9, 4)
		r.color = Gothic.GOLD if i < int(m.get("st", 0)) else Color("2e2620")
		pips.add_child(r)
	v.add_child(pips)
	v.add_child(_bar(float(m.hp) / maxf(1.0, float(m.maxHp)), _hp_col(m)))
	var nm := _label(str(m.nick), Gothic.GOLD if m.get("open", false) else Gothic.BONE, 15, Gothic.heading_font(), false)
	nm.clip_text = true
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nm.custom_minimum_size.x = 40
	v.add_child(nm)
	var row := HFlowContainer.new()
	row.add_theme_constant_override("h_separation", 3)
	row.add_theme_constant_override("v_separation", 3)
	for t in m.get("traits", []):
		row.add_child(_chip(t))
	for gt in m.get("gear", []):
		var r := ColorRect.new()
		r.custom_minimum_size = Vector2(8, 8)
		r.color = main.TIER_COL[clampi(int(gt), 0, 5)] if int(gt) > 0 else Color("2e2620")
		r.tooltip_text = Gothic.wrap_tip(str(main.T("Gear-bearer")))
		row.add_child(r)
	v.add_child(row)
	return card


func _mrow(m: Dictionary, width: float) -> Control:   # compact: one line a minion, its buttons at the end
	var card := _card_box(Gothic.STONE.lightened(0.3), 1)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	card.add_child(row)
	var ic: Dictionary = m.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 32)
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(fr)
	var rk := _label(str(m.rank), _rank_col(int(m.get("rankI", 0))), 17, Gothic.heading_font(), false)
	rk.custom_minimum_size.x = 18
	row.add_child(rk)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 1)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var nm := _label("%s  ·  %s %d" % [m.nick, main.T("Lv"), int(m.lvl)], Gothic.BONE, 15, Gothic.heading_font(), false)
	nm.clip_text = true
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nm.custom_minimum_size.x = 60
	nm.tooltip_text = Gothic.wrap_tip("%s, %s" % [m.nick, m.title])
	nm.mouse_filter = Control.MOUSE_FILTER_PASS
	col.add_child(nm)
	var meta := HFlowContainer.new()   # role, health and traits wrap rather than widen the row (R64)
	meta.add_theme_constant_override("h_separation", 6)
	meta.add_theme_constant_override("v_separation", 2)
	meta.add_child(_label(str(m.role_l), ROLE_COL.get(str(m.role), Gothic.DIM), 13, null, false))
	var hb := _bar(float(m.hp) / maxf(1.0, float(m.maxHp)), _hp_col(m))
	hb.custom_minimum_size.x = 70
	hb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.tooltip_text = Gothic.wrap_tip("%s %d/%d" % [main.T("HP"), int(m.hp), int(m.maxHp)])
	meta.add_child(hb)
	for t in m.get("traits", []):
		meta.add_child(_chip(t))
	col.add_child(meta)
	row.add_child(col)
	var acts := HFlowContainer.new()
	acts.add_theme_constant_override("h_separation", 4)
	acts.add_theme_constant_override("v_separation", 4)
	acts.alignment = FlowContainer.ALIGNMENT_END
	acts.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	if width < 640.0:   # a narrow panel: the buttons go on a line of their own under the minion (R64)
		card.remove_child(row)
		var two := VBoxContainer.new()
		two.add_theme_constant_override("separation", 4)
		card.add_child(two)
		two.add_child(row)
		two.add_child(acts)
	else:
		row.add_child(acts)
	page.render(acts, m.get("acts", []), 360.0)
	return card


# ------------------------------------------------------------------ charm recipes
func _charms(d: Dictionary, width: float) -> Control:
	var cols := 2 if width >= 640.0 else 1
	var cw := (width - 10.0 * (cols - 1)) / cols - 4.0
	var g := _grid(cols)
	var need := maxi(1, int(d.get("need", 6)))
	for c in d.get("items", []):
		var card := _card_box(Gothic.GOLD if c.get("ready", false) else Gothic.STONE.lightened(0.3), 1)
		card.custom_minimum_size.x = cw
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var v := VBoxContainer.new()
		v.add_theme_constant_override("separation", 4)
		card.add_child(v)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		v.add_child(row)
		var ic: Dictionary = c.get("ic", {})
		if not ic.is_empty():
			var fr: Control = main._pic_frame(ic, 44)
			fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			row.add_child(fr)
		var col := VBoxContainer.new()
		col.add_theme_constant_override("separation", 2)
		col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(col)
		col.add_child(_label(str(c.name), Gothic.BONE, 16, Gothic.heading_font()))
		var tro := HBoxContainer.new()
		tro.add_theme_constant_override("separation", 8)
		tro.add_child(_label(str(c.kind), Gothic.DIM, 13, null, false))
		var b := _bar(float(c.get("have", 0)) / need, Gothic.GOLD, 5)
		b.custom_minimum_size.x = 60
		b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		tro.add_child(b)
		tro.add_child(_label("%d/%d" % [int(c.get("have", 0)), need], Gothic.GOLD if c.get("ready", false) else Gothic.DIM, 13, null, false))
		col.add_child(tro)
		col.add_child(_label(str(c.desc), Gothic.DIM, 13))
		var foot := HBoxContainer.new()
		foot.alignment = BoxContainer.ALIGNMENT_END
		foot.add_theme_constant_override("separation", 6)
		v.add_child(foot)
		page.render(foot, c.get("acts", []), cw - 20.0)
		g.add_child(card)
	return g


# ------------------------------------------------------------------ an item card anywhere (the bag, worn gear, forges)
func _item(c: Dictionary, width: float) -> Control:
	var tc: Color = main.TIER_COL[clampi(int(c.get("tier", 0)), 0, main.TIER_COL.size() - 1)]
	var card := _card_box(tc)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	v.add_child(row)
	var ic: Dictionary = c.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 64)
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	var nm := _label(str(c.get("name", "")), tc.lerp(Gothic.BONE, 0.15), 18, Gothic.heading_font())
	col.add_child(nm)
	col.add_child(_label(" · ".join(PackedStringArray(c.get("tags", []))), Gothic.DIM, 13))
	var body: Array = c.get("body", [])
	if not body.is_empty():
		var bb := VBoxContainer.new()
		bb.add_theme_constant_override("separation", 2)
		col.add_child(bb)
		page.render(bb, body, maxf(160.0, width - 64.0 - 44.0))
	var acts: Array = c.get("acts", [])
	if not acts.is_empty():
		var fl := HFlowContainer.new()
		fl.alignment = FlowContainer.ALIGNMENT_END
		fl.add_theme_constant_override("h_separation", 6)
		fl.add_theme_constant_override("v_separation", 6)
		v.add_child(fl)
		page.render(fl, acts, width - 24.0)
	return card


# ------------------------------------------------------------------ a skill: a sigil with its rank ring, its name, lines and buttons
func _sigil(name: String, rk: int, mx: int, active: bool, px := 56) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(px, px)
	var col := Gothic.GOLD if active else Color("8fa3b8")
	var f: Font = Gothic.heading_font()
	var letter := name.substr(0, 1).to_upper()
	c.draw.connect(func():
		var ctr := Vector2(px, px) / 2.0
		var r := px / 2.0 - 4.0
		c.draw_circle(ctr, r, Color("15110e"))
		c.draw_arc(ctr, r - 6.0, 0, TAU, 40, col.darkened(0.55), 1.0, true)
		# one arc per rank around the rim, lit when learned
		var gap := 0.18
		for i in mx:
			var a0 := -PI / 2.0 + TAU * i / mx + gap / 2.0
			var a1 := -PI / 2.0 + TAU * (i + 1) / mx - gap / 2.0
			c.draw_arc(ctr, r, a0, a1, 16, col if i < rk else Color("3a322a"), 3.0, true)
		var fs := int(px * 0.42)
		var sz := f.get_string_size(letter, HORIZONTAL_ALIGNMENT_LEFT, -1, fs)
		c.draw_string(f, ctr + Vector2(-sz.x / 2.0, fs * 0.36), letter, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col if rk > 0 else col.darkened(0.4)))
	return c


func _skill(d: Dictionary, width: float) -> Control:
	var active := str(d.get("type", "")) == "active"
	var rk := int(d.get("rk", 0))
	var mx := int(d.get("max", 3))
	var edge := Gothic.GOLD if rk >= mx else (Gothic.STONE.lightened(0.5) if rk > 0 else Gothic.STONE)
	var card := _card_box(edge, 2 if rk > 0 else 1)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if d.get("off", false):
		card.modulate.a = 0.6
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	var sg := _sigil(str(d.get("name", "?")), rk, mx, active)
	sg.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	row.add_child(sg)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	head.add_child(_label(str(d.get("name", "")), Gothic.BONE if rk > 0 else Gothic.DIM, 18, Gothic.heading_font(), false))
	head.add_child(_label("%d/%d" % [rk, mx], Gothic.GOLD if rk >= mx else Gothic.DIM, 15, Gothic.heading_font(), false))
	var sp := Control.new()
	sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(sp)
	var acts := HBoxContainer.new()
	page.render(acts, d.get("acts", []), 200.0)
	_nowrap(acts)
	head.add_child(acts)
	col.add_child(head)
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 2)
	col.add_child(bb)
	page.render(bb, d.get("body", []), maxf(200.0, width - 56.0 - 44.0))
	return card


func _nowrap(n: Node) -> void:   # a tag or button beside a heading keeps its words on one line
	if n is Label:
		(n as Label).autowrap_mode = TextServer.AUTOWRAP_OFF
	elif n is RichTextLabel:
		(n as RichTextLabel).autowrap_mode = TextServer.AUTOWRAP_OFF
		(n as RichTextLabel).fit_content = true
		(n as RichTextLabel).size_flags_horizontal = Control.SIZE_SHRINK_END
	if n is Control:
		(n as Control).size_flags_horizontal = Control.SIZE_SHRINK_END
	for c in n.get_children():
		_nowrap(c)


# ------------------------------------------------------------------ a gate: its banner (the boss's portrait on the gate's colours), rank and name
func _gate(d: Dictionary, width: float) -> Control:
	var rc := _rank_col(int(d.get("i", 0)))
	var locked: bool = d.get("locked", false)
	var card := _card_box(Color("8e1f1a") if d.get("cursed", false) else (Gothic.STONE if locked else rc), 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	# the banner: the gate's two colours, the boss (or an unknown seal), the rank
	var g1 := Color.from_string(str(d.get("g1", "#1a1714")), Color("1a1714"))
	var g2 := Color.from_string(str(d.get("g2", "#5a4a3a")), Color("5a4a3a"))
	var ban := Control.new()
	ban.custom_minimum_size = Vector2(0, 92)
	ban.draw.connect(func():
		var w := ban.size.x
		var h := ban.size.y
		var steps := 24
		for s in steps:
			var t := float(s) / steps
			ban.draw_rect(Rect2(w * t, 0, w / steps + 1, h), g1.lerp(g2, t * 0.8).darkened(0.35 if not locked else 0.7))
		ban.draw_rect(Rect2(0, h - 2, w, 2), rc.darkened(0.3)))
	v.add_child(ban)
	var row := HBoxContainer.new()
	row.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	row.add_theme_constant_override("separation", 12)
	ban.add_child(row)
	var pad := Control.new()
	pad.custom_minimum_size.x = 4
	row.add_child(pad)
	var badge := _label(str(d.get("rank", "")), rc if not locked else Gothic.DIM, 40, Gothic.heading_font(), false)
	badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	badge.custom_minimum_size.x = 34
	row.add_child(badge)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	col.add_theme_constant_override("separation", 0)
	row.add_child(col)
	col.add_child(_label(str(d.get("name", "")), Gothic.BONE if not locked else Gothic.DIM, 24, Gothic.heading_font(), false))
	if locked:
		col.add_child(_label("%s · %s %d" % [main.T("Sealed"), main.T("Lv"), int(d.get("unlock", 0))], Gothic.DIM, 14, null, false))
	elif str(d.get("boss", "")) != "":
		col.add_child(_label(str(d.boss), Gothic.BONE.darkened(0.2), 14, null, false))
	var ic: Dictionary = d.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 76)
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(fr)
	else:
		var unk := _label("?", Gothic.DIM, 40, Gothic.heading_font(), false)
		unk.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		unk.custom_minimum_size.x = 60
		unk.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		row.add_child(unk)
	var pad2 := Control.new()
	pad2.custom_minimum_size.x = 6
	row.add_child(pad2)
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 4)
	v.add_child(bb)
	page.render(bb, d.get("body", []), width - 24.0)
	return card


# ------------------------------------------------------------------ The gates (B1): an arch each, and the chosen gate's panel
const DANGER_COL := {"Easy": Color("8fd08a"), "Fair": Color("dccfb4"), "Hard": Color("e0a040"), "Deadly": Color("e0503a")}

func _gboard(d: Dictionary, width: float) -> Control:   # every gate in one row (two on a narrow page)
	var tiles: Array = d.get("tiles", [])
	var n := tiles.size()
	var cols := n if (width - 6.0 * (n - 1)) / maxf(1.0, n) >= 84.0 else ceili(n / 2.0)
	var g := GridContainer.new()
	g.columns = maxi(1, cols)
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var w := floorf((width - 6.0 * (cols - 1)) / maxf(1.0, cols))
	var bf := Gothic.body_font()   # as tall as the longest name needs at this width
	var tall: bool = tiles.any(func(t): return bf.get_string_size(str(t.get("name", "")), HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x > w - 6.0)
	for t in tiles:
		g.add_child(_gate_arch(t, w, 166.0 if tall else 150.0))
	return g


func _arch_pts(c: Vector2, hw: float, foot: float) -> PackedVector2Array:   # a pointed doorway: feet, sides, a gothic top
	var pts := PackedVector2Array([Vector2(c.x - hw, foot), Vector2(c.x - hw, c.y)])
	for j in range(1, 9):   # the left arc, then the right one, each struck from the other foot
		var a := PI + (PI / 3.0) * j / 8.0
		pts.append(Vector2(c.x + hw + cos(a) * hw * 2.0, c.y + sin(a) * hw * 2.0 * 0.72))
	for j in range(7, -1, -1):
		var a := PI + (PI / 3.0) * j / 8.0
		pts.append(Vector2(c.x - hw - cos(a) * hw * 2.0, c.y + sin(a) * hw * 2.0 * 0.72))
	pts.append(Vector2(c.x + hw, foot))
	return pts


func _gate_arch(t: Dictionary, w: float, h: float) -> Button:   # a gate: its doorway in its colours, its boss in it, how hard, what is cleared
	var i := int(t.get("i", 0))
	var sel := bool(t.get("sel", false))
	var shut := bool(t.get("shut", false))
	var cursed := bool(t.get("cursed", false))
	var rc := _rank_col(i)
	var g1 := Color.from_string(str(t.get("g1", "#1a1714")), Color("1a1714"))
	var g2 := Color.from_string(str(t.get("g2", "#5a4a3a")), Color("5a4a3a"))
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(w, h)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	_tile_look(b, sel, Gothic.GOLD)
	b.pressed.connect(func(): main._press("gpick", i))
	main.tag_ak(b, "gpick", i)
	var door := Control.new()
	door.set_anchors_preset(Control.PRESET_FULL_RECT)
	door.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(door)
	var stars: Array = t.get("stars", [])
	door.draw.connect(func():
		var cx := door.size.x / 2.0
		var c := Vector2(cx, 48)
		var hw := minf(34.0, cx - 8.0)
		door.draw_colored_polygon(_arch_pts(c, hw + 5.0, 96), Color("2c2621") if not sel else Color("3d3322"))   # the stone round it
		var fill := g1.lerp(g2, 0.32).darkened(0.72 if shut else 0.15)
		door.draw_colored_polygon(_arch_pts(c, hw, 96), fill)
		if cursed:
			door.draw_polyline(_arch_pts(c, hw, 96), Color("d8402c"), 2.5, true)
		else:
			door.draw_polyline(_arch_pts(c, hw, 96), rc.darkened(0.55 if shut else 0.15), 1.5, true)
		door.draw_line(Vector2(cx - hw - 7, 97), Vector2(cx + hw + 7, 97), Color("4a4038"), 3.0)
		for s in stars.size():   # a mark for each difficulty: lit once cleared
			var p := Vector2(cx + (s - (stars.size() - 1) / 2.0) * 13.0, h - 9.0)
			var dm := PackedVector2Array([p + Vector2(0, -5), p + Vector2(4.5, 0), p + Vector2(0, 5), p + Vector2(-4.5, 0)])
			door.draw_colored_polygon(dm, Gothic.GOLD if stars[s] else Color("241f1a"))
			dm.append(dm[0])
			door.draw_polyline(dm, Gothic.GOLD.darkened(0.2) if stars[s] else Color("4a4038"), 1.0, true))
	var ic: Dictionary = t.get("ic", {})
	if not ic.is_empty():
		var tex := TextureRect.new()
		tex.texture = main._pic(ic)
		tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tex.set_anchors_preset(Control.PRESET_CENTER_TOP)
		tex.offset_left = -26
		tex.offset_right = 26
		tex.offset_top = 42
		tex.offset_bottom = 94
		if shut:
			tex.modulate = Color(0.35, 0.33, 0.32)
		b.add_child(tex)
	var over := Control.new()   # over the face: the bars of a shut gate, its signs
	over.set_anchors_preset(Control.PRESET_FULL_RECT)
	over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(over)
	over.draw.connect(func():
		var cx := over.size.x / 2.0
		if shut:
			for k in 5:
				var x := cx - 24.0 + k * 12.0
				over.draw_line(Vector2(x, 42 - (8 if k == 2 else (3 if k in [1, 3] else -6))), Vector2(x, 95), Color("6a625a"), 2.5)
			over.draw_line(Vector2(cx - 31, 62), Vector2(cx + 31, 62), Color("6a625a"), 2.5)
		elif ic.is_empty():
			over.draw_string(Gothic.heading_font(), Vector2(cx - 20, 82), "?", HORIZONTAL_ALIGNMENT_CENTER, 40, 34, Gothic.DIM)
		var sx := 13.0
		if cursed:
			_cb_glyph(over, "curse", Vector2(sx, 14), 8.0, Color("e0503a"))
			sx += 20.0
		if t.get("rw", false):
			_rec_glyph(over, "rewrite", Vector2(sx, 14), 7.0, Gothic.GOLD)
		var ex := over.size.x - 13.0
		if t.get("rival", false):
			_cb_glyph(over, "strike", Vector2(ex, 14), 8.0, Color("e0503a"))
			ex -= 20.0
		if t.get("fold", false):
			_rec_glyph(over, "rift", Vector2(ex, 14), 7.0, Color("8fd08a")))
	var rk := _over_label(b, str(t.get("rank", "")), rc if not shut else Gothic.DIM, 18, Rect2(0, 0, 0, 24), Gothic.heading_font())
	rk.add_theme_color_override("font_outline_color", Color("0b0908"))
	rk.add_theme_constant_override("outline_size", 6)
	var nm := _over_label(b, str(t.get("name", "")), Gothic.GOLD if sel else (Gothic.BONE if not shut else Gothic.DIM), 13, Rect2(2, 99, 0, h - 131.0), Gothic.body_font())
	nm.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	nm.max_lines_visible = 2
	nm.add_theme_constant_override("line_spacing", -3)
	var lv := str(t.get("lv", "")) if shut else str(int(t.get("rec", 0))) + "+"
	if lv != "":
		_over_label(b, "%s %s" % [main.T("Lv"), lv], Gothic.DIM if shut else DANGER_COL.get(str(t.get("dk", "")), Gothic.BONE), 12, Rect2(0, h - 32.0, 0, 15), Gothic.body_font())
	return b


func _over_label(on: Control, txt: String, c: Color, px: int, r: Rect2, font: Font) -> Label:   # a centred word laid across a tile (r.x: the side margin)
	var l := _label(txt, c, px, font, false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.clip_text = true
	l.anchor_right = 1.0
	l.offset_left = r.position.x
	l.offset_right = -r.position.x
	l.offset_top = r.position.y
	l.offset_bottom = r.end.y
	on.add_child(l)
	return l


func _gpan(d: Dictionary, width: float) -> Control:   # the gate you look at: who waits there, how hard, the difficulty, the prep, Enter
	var i := int(d.get("i", 0))
	var shut := bool(d.get("shut", false))
	var rc := _rank_col(i)
	var box := _card_box(Color("8e1f1a") if d.get("cursed", false) else (Gothic.STONE if shut else rc), 3)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var iw := width - 28.0
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	box.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	v.add_child(head)
	var ic: Dictionary = d.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 62)
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		fr.tooltip_text = Gothic.wrap_tip(str(d.get("boss", "")))
		head.add_child(fr)
	var nv := VBoxContainer.new()
	nv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nv.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nv.add_theme_constant_override("separation", 1)
	head.add_child(nv)
	var nl := _label(str(d.get("name", "")), Gothic.BONE if not shut else Gothic.DIM, 21, Gothic.heading_font())
	nl.tooltip_text = Gothic.wrap_tip(str(d.get("blurb", "")))
	nl.mouse_filter = Control.MOUSE_FILTER_PASS
	nv.add_child(nl)
	nv.add_child(_label(str(d.get("boss", "")) if not d.has("keys") else str(d.get("blurb", "")), Gothic.DIM, 14))
	var hf := HFlowContainer.new()
	hf.add_theme_constant_override("h_separation", 10)
	hf.add_theme_constant_override("v_separation", 0)
	nv.add_child(hf)
	if shut:
		hf.add_child(_label(str(d.get("shutw", "")), Gothic.BLOOD.lightened(0.25), 14, null, false))
	else:
		hf.add_child(_label(str(d.get("danger", "")), DANGER_COL.get(str(d.get("dk", "")), Gothic.BONE), 14, null, false))
	if d.has("recw"):
		hf.add_child(_label(str(d.recw), Gothic.BONE.darkened(0.1), 14, null, false))
	if d.has("best"):
		hf.add_child(_label(str(d.best), Gothic.DIM, 14, null, false))
	if d.has("enter") and not shut:
		var av := VBoxContainer.new()
		av.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		av.add_theme_constant_override("separation", 6)
		var en := _btn(d.enter)
		en.add_theme_font_size_override("font_size", 19)
		en.custom_minimum_size = Vector2(minf(190.0, iw * 0.34), 46)
		en.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		av.add_child(en)
		if d.has("sweep"):
			var sw := _btn(d.sweep)
			sw.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			sw.custom_minimum_size.x = en.custom_minimum_size.x
			av.add_child(sw)
		head.add_child(av)
	for part in ["extra", "body"]:
		if not (d.get(part, []) as Array).is_empty():
			var pb := VBoxContainer.new()
			pb.add_theme_constant_override("separation", 4)
			page.render(pb, d[part], iw)
			v.add_child(pb)
	var heats: Array = d.get("heats", [])
	if not heats.is_empty():
		v.add_child(_heats(heats))
	var foot := HBoxContainer.new()   # what the difficulty changes, and the way to the details
	foot.add_theme_constant_override("separation", 10)
	v.add_child(foot)
	var rb := VBoxContainer.new()
	rb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rb.add_theme_constant_override("separation", 2)
	page.render(rb, d.get("rest", []), iw - 90.0)
	foot.add_child(rb)
	if d.has("more"):
		var mb := _btn(d.more)
		mb.flat = true
		mb.add_theme_font_size_override("font_size", 14)
		mb.add_theme_color_override("font_color", Gothic.GOLD.darkened(0.1))
		for st in ["normal", "hover", "pressed", "focus"]:
			mb.add_theme_stylebox_override(st, StyleBoxEmpty.new())
		foot.add_child(mb)
	var prep: Array = d.get("prep", [])
	if not prep.is_empty():
		var pr := HBoxContainer.new()
		pr.add_theme_constant_override("separation", 8)
		var ph := _head_hint(_label(str(d.get("preph", "")), Gothic.DIM, 14, null, false), str(d.get("prepq", "")))
		ph.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		pr.add_child(ph)
		var pf := HFlowContainer.new()
		pf.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		pf.add_theme_constant_override("h_separation", 6)
		pf.add_theme_constant_override("v_separation", 6)
		for t in prep:
			pf.add_child(_prep_tile(t, str(t.get("kind", ""))))
		pr.add_child(pf)
		v.add_child(pr)
	if not (d.get("lines", []) as Array).is_empty():
		var lb := VBoxContainer.new()
		page.render(lb, d.lines, iw)
		v.add_child(lb)
	if d.has("det"):
		var db := VBoxContainer.new()
		db.add_theme_constant_override("separation", 4)
		page.render(db, d.det, iw)
		v.add_child(db)
	return box


func _heats(heats: Array) -> Control:
	var r := HBoxContainer.new()
	r.add_theme_constant_override("separation", 6)
	for h in heats:
		r.add_child(_heat_tile(h))
	return r


func _heat_tile(h: Dictionary) -> Button:   # a difficulty: its skulls, name and level; barred until the one before is cleared
	var on := bool(h.get("on", true))
	var sel := bool(h.get("sel", false))
	var lv := int(h.get("lv", 0))
	var col: Color = [Color("c9bfa8"), Color("e0a040"), Color("e0703a"), Color("e0402c")][clampi(lv, 0, 3)]
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.disabled = not on
	b.custom_minimum_size = Vector2(60, 50)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.tooltip_text = Gothic.wrap_tip(str(h.get("tip", "")))
	_tile_look(b, sel, col)
	b.pressed.connect(func(): main._press(str(h.get("a", "heat")), h.get("k")))
	main.tag_ak(b, h.get("a", "heat"), h.get("k"))
	var v := VBoxContainer.new()
	v.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 0)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(v)
	var g := Control.new()
	g.custom_minimum_size = Vector2(0, 16)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var gc := col if on else Gothic.DIM.darkened(0.5)
	g.draw.connect(func():
		for k in lv + 1:
			_rec_glyph(g, "skull", Vector2(g.size.x / 2.0 + (k - lv / 2.0) * 16.0, 9), 6.5, gc))
	v.add_child(g)
	var l := _label(str(h.get("name", "")) + (" · " + str(h.rec) if str(h.get("rec", "")) != "" else ""), (Gothic.GOLD if sel else Gothic.BONE) if on else Gothic.DIM.darkened(0.25), 14, Gothic.body_font(), false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.clip_text = true
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(l)
	return b


# ------------------------------------------------------------------ The war table's order (B1)
func _wsend(d: Dictionary, width: float) -> Control:   # who leads and who goes, the three steps and their odds, how long, Send
	var box := _card_box(Gothic.GOLD.darkened(0.2), 3)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	box.add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	v.add_child(top)
	var lead: Dictionary = d.get("lead", {})
	var lf: Control = main._pic_frame(lead.get("ic", {}), 52)
	lf.tooltip_text = Gothic.wrap_tip(str(lead.get("tip", "")))
	lf.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(lf)
	var sq := HFlowContainer.new()   # the squad: a face a place, the empty ones as sockets
	sq.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sq.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	sq.add_theme_constant_override("h_separation", 4)
	sq.add_theme_constant_override("v_separation", 4)
	var squad: Array = d.get("squad", [])
	for i in maxi(int(d.get("max", 0)), squad.size()):
		if i < squad.size():
			var sf: Control = main._pic_frame(squad[i].get("ic", {}), 32)
			sf.tooltip_text = Gothic.wrap_tip(str(squad[i].get("tip", "")))
			sq.add_child(sf)
		else:
			var e := Control.new()
			e.custom_minimum_size = Vector2(36, 36)
			e.draw.connect(func(): e.draw_arc(Vector2(18, 18), 11, 0, TAU, 20, Color("4a4038"), 1.5, true))
			sq.add_child(e)
	top.add_child(sq)
	for s in d.get("steps", []):   # a step: its odds big, its name, a warning when no one covers it
		var c := VBoxContainer.new()
		c.custom_minimum_size.x = 62
		c.add_theme_constant_override("separation", -2)
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var warn := str(s.get("warn", ""))
		c.tooltip_text = Gothic.wrap_tip(str(s.get("name", "")) + (": " + warn if warn != "" else ""))
		var p := int(s.get("p", 0))
		var pl := _label("%d%%" % p, Color("8fd08a") if p >= 85 else (Color("e0a040") if p >= 60 else Color("e0503a")), 19, Gothic.heading_font(), false)
		var sl := _label(str(s.get("name", "")) + (" !" if warn != "" else ""), Color("e0a040") if warn != "" else Gothic.DIM, 12, null, false)
		for l in [pl, sl]:
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			l.mouse_filter = Control.MOUSE_FILTER_IGNORE
			c.add_child(l)
		top.add_child(c)
	for part in ["extra", "rest"]:
		if not (d.get(part, []) as Array).is_empty():
			var pb := VBoxContainer.new()
			pb.add_theme_constant_override("separation", 2)
			page.render(pb, d[part], width - 28.0)
			v.add_child(pb)
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 8)
	v.add_child(foot)
	for n in d.get("nights", []):
		foot.add_child(_btn({"a": n.a, "k": n.get("k"), "label": n.get("label", ""), "on": n.get("on", true), "primary": n.get("sel", false)}))
	var send := _btn(d.get("send", {}))
	send.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	send.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	foot.add_child(send)
	foot.add_child(_hint(str(d.get("hint", ""))))
	return box


# ------------------------------------------------------------------ the Necropolis (R56 part C)
const ROMAN := ["I", "II", "III", "IV", "V", "VI", "VII"]
# ------------------------------------------------------------------ the town (B2)
# The siege as one strip that opens, every building as a picture, the picked one's card, the town's dread.
func _town(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var dr := _price_row(float(d.get("dust", 0)), "dust", false, 18)
	dr.mouse_filter = Control.MOUSE_FILTER_PASS
	dr.tooltip_text = str(d.get("dust_w", ""))
	v.add_child(_head_row(_head_hint(Gothic.heading(str(d.get("title", "")), 22), str(d.get("q", ""))), [dr]))
	_news(d, v)
	if d.has("siege"):
		v.add_child(_siege(d.siege, width))
	var tiles: Array = d.get("tiles", [])
	var most := clampi(int((width + 6.0) / 108.0), 2, 6)
	var cols := most
	for c in range(most, 2, -1):   # the fullest last row
		if posmod(-tiles.size(), c) < posmod(-tiles.size(), cols):
			cols = c
	if cols < most and ceili(tiles.size() / float(cols)) > ceili(tiles.size() / float(most)):   # but never a row more for it
		cols = most
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 6)
	g.add_theme_constant_override("v_separation", 6)
	var w := floorf((width - 6.0 * (cols - 1)) / cols)
	for t in tiles:
		var b := _bld_tile(t, w, int(d.get("max", 5)))
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		g.add_child(b)
	v.add_child(g)
	if d.has("pan"):
		v.add_child(_bpan(d.pan, width))
	if d.has("dread"):
		v.add_child(_dread(d.dread, width))
	return v


func _bld_tile(t: Dictionary, w: float, mx: int) -> Button:   # a building: its picture, name, level; a sign when something waits there
	var lv := int(t.get("lv", 0))
	var dmg := bool(t.get("dmg", false))
	var sel := bool(t.get("sel", false))
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(w, 102)
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	_tile_look(b, sel, Gothic.GOLD)
	var k := str(t.k)
	b.pressed.connect(func(): main._press("bsel", k))
	main.tag_ak(b, "bsel", k)
	var ic: Dictionary = t.get("ic", {})
	var tex := TextureRect.new()
	tex.texture = main._pic(ic)
	tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tex.anchor_right = 1.0
	tex.offset_top = 5
	tex.offset_bottom = 63
	b.add_child(tex)
	var nl := _over_label(b, str(t.get("name", "")), Gothic.GOLD if sel else (Gothic.BONE if lv > 0 else Gothic.DIM), 14, Rect2(3, 64, 0, 18), Gothic.body_font())
	nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	var over := Control.new()
	over.set_anchors_preset(Control.PRESET_FULL_RECT)
	over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(over)
	over.draw.connect(func():
		for i in mx:   # its level
			var p := Vector2(over.size.x / 2.0 + (i - (mx - 1) / 2.0) * 13.0, 91)
			var dm := PackedVector2Array([p + Vector2(0, -5), p + Vector2(4.5, 0), p + Vector2(0, 5), p + Vector2(-4.5, 0)])
			if i < lv:
				over.draw_colored_polygon(dm, Gothic.BLOOD if dmg else Gothic.GOLD)
			else:
				dm.append(dm[0])
				over.draw_polyline(dm, Color("5a4c3e"), 1.0, true)
		var c := Vector2(over.size.x - 14, 14)
		if dmg:
			_cb_glyph(over, "frenzy", c, 9.0, Color("e0503a"))
		elif t.get("unpaid", false):
			_coin_glyph(over, "gold", c, 7.0, Color("e0503a"))
		elif t.get("can", false):   # you can build here: a green chevron up
			over.draw_circle(c, 9.0, Color("16210f"))
			over.draw_arc(c, 9.0, 0, TAU, 24, Color("8fd08a"), 1.5, true)
			over.draw_polyline(PackedVector2Array([c + Vector2(-4, 2), c + Vector2(0, -3), c + Vector2(4, 2)]), Color("8fd08a"), 2.0, true)
		elif t.get("mark", false):
			over.draw_circle(c, 5.0, Color("8fd08a")))
	return b


func _bpan(d: Dictionary, width: float) -> Control:   # the picked building: what it does, the next level, the price, its own work
	var lv := int(d.get("lv", 0))
	var mx := int(d.get("max", 5))
	var dmg := bool(d.get("dmg", false))
	var card := _card_box(Gothic.BLOOD if dmg else (Gothic.GOLD if lv >= mx else Gothic.BONE.darkened(0.35)), 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var iw := width - 28.0
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	v.add_child(head)
	head.add_child(_head_hint(_label(str(d.get("name", "")), Gothic.BONE, 20, Gothic.heading_font(), false), str(d.get("desc", ""))))
	head.add_child(_pips(lv, mx, Gothic.BLOOD if dmg else Gothic.GOLD))
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(gap)
	if d.has("btn"):
		if d.has("gold"):
			head.add_child(_price_row(float(d.gold), "gold", bool(d.get("poor_g", false)), 16))
		if float(d.get("dustc", 0.0)) > 0.0:
			head.add_child(_price_row(float(d.dustc), "dust", bool(d.get("poor_d", false)), 16))
		head.add_child(_btn(d.btn))
	elif not (d.get("act", []) as Array).is_empty():
		var ab := VBoxContainer.new()
		ab.custom_minimum_size.x = minf(200.0, iw * 0.4)
		ab.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		page.render(ab, d.act, ab.custom_minimum_size.x)
		head.add_child(ab)
	var now: Array = d.get("now", [])
	if not now.is_empty():
		var g := GridContainer.new()
		g.columns = 2
		g.add_theme_constant_override("h_separation", 12)
		g.add_theme_constant_override("v_separation", 2)
		for i in now.size():
			var lead := _label(str(now[i][0]), Gothic.GOLD.darkened(0.1), 14, null, false)
			lead.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			g.add_child(lead)
			var tl := _label(str(now[i][1]), Gothic.BONE if i == 0 else Gothic.BONE.darkened(0.22), 14)
			tl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			g.add_child(tl)
		v.add_child(g)
	if not (d.get("extra", []) as Array).is_empty():
		var ex := VBoxContainer.new()
		ex.add_theme_constant_override("separation", 3)
		v.add_child(ex)
		page.render(ex, d.extra, iw)
	return card


func _siege(d: Dictionary, width: float) -> Control:   # one line: when, how strong, the works that stand; opened: who comes, the roads, the works for sale
	var warned := bool(d.get("warned", false))
	var open := bool(d.get("open", false))
	var card := _card_box(Gothic.CRIMSON if warned else Gothic.STONE.lightened(0.2), 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var iw := width - 28.0
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	card.add_child(v)
	var top := Button.new()   # the whole line opens it
	top.focus_mode = Control.FOCUS_NONE
	top.custom_minimum_size.y = 42 if d.has("tier") else 34
	top.tooltip_text = Gothic.wrap_tip("\n".join(PackedStringArray([str(d.get("tip", "")), str(d.get("tiertip", ""))])).strip_edges())
	for st in ["normal", "hover", "pressed", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(1, 0.9, 0.7, 0.05) if st == "hover" else Color(0, 0, 0, 0)
		sb.set_corner_radius_all(3)
		top.add_theme_stylebox_override(st, sb)
	top.pressed.connect(func(): main._press("sgopen", null))
	main.tag_ak(top, "sgopen", null)
	v.add_child(top)
	var row := HBoxContainer.new()
	row.set_anchors_preset(Control.PRESET_FULL_RECT)
	row.add_theme_constant_override("separation", 10)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(row)
	row.add_child(_sign_box(["rec", "siege"], 28, Gothic.BLOOD.lightened(0.25) if warned else Gothic.DIM))
	var words := VBoxContainer.new()
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	words.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	words.add_theme_constant_override("separation", -2)
	words.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(words)
	var tl := _label(str(d.get("title", "")), Gothic.BLOOD.lightened(0.35) if warned else Gothic.BONE, 16, Gothic.heading_font(), false)
	words.add_child(tl)
	if d.has("tier"):
		words.add_child(_label(str(d.tier), Gothic.BONE.darkened(0.2), 14, null, false))
	for l in words.get_children():
		l.clip_text = true
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for w in d.get("works", []):   # a sign for each work: lit once it stands
		row.add_child(_sign_box(w.g, 22, Gothic.GOLD if w.get("own", false) else Color("4a4038")))
	var ch := Control.new()
	ch.custom_minimum_size = Vector2(20, 20)
	ch.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ch.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ch.draw.connect(func():
		var y := -3.0 if open else 3.0
		ch.draw_polyline(PackedVector2Array([Vector2(4, 10 - y), Vector2(10, 10 + y), Vector2(16, 10 - y)]), Gothic.GOLD, 2.0, true))
	row.add_child(ch)
	if not open:
		return card
	if d.has("plan"):
		_waves(d.plan, v, iw)
	v.add_child(_label(str(d.get("works_h", "")), Gothic.GOLD, 15, Gothic.heading_font()))
	v.add_child(_shelf(d.get("works", []), iw, 84.0, 42.0))
	if d.has("read"):
		var rb := _small(_btn(d.read))
		rb.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		v.add_child(rb)
	return card


func _waves(d: Dictionary, v: Container, iw: float) -> void:   # the coming siege: a row of faces per wave, the roads
	var waves: Array = d.get("waves", [])
	for i in waves.size():
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
		v.add_child(row)
		var num_l := _label(ROMAN[i] if i < ROMAN.size() else str(i + 1), Gothic.BLOOD.lightened(0.1), 18, Gothic.heading_font(), false)
		num_l.custom_minimum_size.x = 30
		num_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		num_l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		num_l.tooltip_text = Gothic.wrap_tip("%s %d" % [main.T("Wave"), i + 1])
		num_l.mouse_filter = Control.MOUSE_FILTER_PASS
		row.add_child(num_l)
		var flow := HFlowContainer.new()
		flow.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		flow.add_theme_constant_override("h_separation", 6)
		flow.add_theme_constant_override("v_separation", 6)
		row.add_child(flow)
		for f in waves[i]:
			flow.add_child(_foe(f))
	if d.get("all", false):
		v.add_child(_label(str(d.get("road", "")), Gothic.BLOOD.lightened(0.2), 14))
		return
	var rr := HFlowContainer.new()
	rr.add_theme_constant_override("h_separation", 6)
	rr.add_theme_constant_override("v_separation", 6)
	for b in d.get("roads", []):
		rr.add_child(_small(_btn(b)))
	v.add_child(rr)
	v.add_child(_label(str(d.get("road", "")), Gothic.DIM, 14))


func _foe(f: Dictionary) -> Control:   # a siege foe: its face and how many; its name and kit on hover
	var boss: bool = f.get("boss", false)
	var px := 44
	var ic: Dictionary = f.get("ic", {})
	var c := Control.new()
	c.custom_minimum_size = Vector2(px + 8, px + 8)
	c.tooltip_text = Gothic.wrap_tip(str(f.get("name", "")) + ("" if str(f.get("kit", "")) == "" else " (" + str(f.kit) + ")"))
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, px)
		if boss:
			var sb: StyleBoxFlat = (fr as PanelContainer).get_theme_stylebox("panel")
			sb.border_color = Gothic.GOLD
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		(fr.get_child(0) as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
		c.add_child(fr)
	else:
		_over_label(c, "?", Gothic.DIM, 26, Rect2(0, 0, 0, px), Gothic.heading_font())
	if int(f.get("n", 1)) > 1:
		var nl := _over_label(c, "×%d" % int(f.n), Gothic.BONE, 14, Rect2(4, px - 14, 0, 18), Gothic.heading_font())
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		nl.add_theme_color_override("font_outline_color", Color("0b0908"))
		nl.add_theme_constant_override("outline_size", 5)
	return c


const DREAD_COL := {"calm": Color("6f9a86"), "uneasy": Color("c2a050"), "afraid": Color("c8682e"), "terror": Color("b8281e")}
func _dread(d: Dictionary, _width: float) -> Control:   # the town's dread: its band on a meter, what it does, the upkeep and the tithe
	var col: Color = DREAD_COL.get(str(d.get("id", "")), Gothic.GOLD)
	var card := _card_box(col, 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 5)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	v.add_child(row)
	row.add_child(_head_hint(_label("%s: %s" % [main.T("Dread"), str(d.get("name", ""))], col, 17, Gothic.heading_font(), false), str(d.get("q", ""))))
	# the meter: each band's stretch tinted in its colour, the town's dread filled; the bands named on hover
	var bands: Array = d.get("bands", [])
	var val := clampf(float(d.get("d", 0)) / 100.0, 0.0, 1.0)
	var m := Control.new()
	m.custom_minimum_size = Vector2(80, 14)
	m.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	m.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	m.mouse_filter = Control.MOUSE_FILTER_PASS
	m.tooltip_text = "\n".join(PackedStringArray(bands.map(func(b): return "%d+  %s" % [int(b.min), str(b.name)])))
	m.draw.connect(func():
		var w := m.size.x
		var bh := 14.0
		m.draw_rect(Rect2(0, 0, w, bh), Color("0c0a08"))
		for i in bands.size():
			var a := float(bands[i].min) / 100.0
			var b := (float(bands[i + 1].min) / 100.0) if i + 1 < bands.size() else 1.0
			var bc: Color = DREAD_COL.get(str(bands[i].id), Gothic.DIM)
			m.draw_rect(Rect2(w * a, 0, w * (b - a), bh), bc.darkened(0.7))
			var fa := minf(b, val)
			if fa > a:
				m.draw_rect(Rect2(w * a + 1, 1, w * (fa - a) - 1, bh - 2), bc.darkened(0.1))
		m.draw_rect(Rect2(0, 0, w, bh), Color("3a3028"), false, 1.0)
		m.draw_line(Vector2(w * val, -2), Vector2(w * val, bh + 2), Gothic.BONE, 2.0))
	row.add_child(m)
	row.add_child(_label(str(int(d.get("d", 0))), Gothic.BONE, 16, Gothic.heading_font(), false))
	if d.has("tithe"):
		row.add_child(_small(_btn(d.tithe, float(d.get("cost", 0.0)))))
	v.add_child(_label(str(d.get("fx", "")), Gothic.BONE.darkened(0.15), 14))
	if d.has("upkeep"):
		v.add_child(_label(str(d.upkeep), Gothic.BLOOD.lightened(0.25) if d.get("unpaid", false) else Gothic.DIM, 14))
	return card


func _pips(lv: int, mx: int, col: Color, step := 18.0) -> Control:   # a building's level as a row of diamonds
	var pips := Control.new()
	var r := step * 0.36
	pips.custom_minimum_size = Vector2(mx * step, step + 2)
	pips.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	pips.tooltip_text = Gothic.wrap_tip("%s %d/%d" % [main.T("Level"), lv, mx])
	pips.mouse_filter = Control.MOUSE_FILTER_PASS
	pips.draw.connect(func():
		for i in mx:
			var c := Vector2(step * 0.5 + i * step, (step + 2) * 0.5)
			var pts := PackedVector2Array([c + Vector2(0, -r * 1.15), c + Vector2(r, 0), c + Vector2(0, r * 1.15), c + Vector2(-r, 0)])
			if i < lv:
				pips.draw_colored_polygon(pts, col)
			else:
				pts.append(pts[0])
				pips.draw_polyline(pts, Color("5a4c3e"), 1.5))
	return pips


# ------------------------------------------------------------------ the valley (R56 part D)
const KIND_COL := {"town": Color("8fd08a"), "tower": Color("e0703a"), "village": Color("d9b77a"), "grave": Color("a99f8e"),
	"field": Color("c8584a"), "shrine": Color("7fb2e0"), "cross": Color("b8a888"), "hermit": Color("9fc47a"), "mine": Color("9a8a7a"),
	"gallows": Color("8a6a5a"), "stones": Color("a0a8b8"), "ford": Color("6fa0b8"), "den": Color("b89a6a")}
func _glyph(lk: Dictionary, px: float) -> Control:   # a place's kind as a small drawn sign (a gate: its rank letter)
	var kind := str(lk.get("kind", ""))
	var shut: bool = lk.get("shut", false)
	var col: Color = _rank_col(int(lk.get("ri", 0))) if kind == "gate" else KIND_COL.get(kind, Gothic.DIM)
	if shut:
		col = col.darkened(0.55)
	var g := Control.new()
	g.custom_minimum_size = Vector2(px, px)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.draw.connect(func():
		var s := px
		var c := Vector2(s, s) * 0.5
		g.draw_circle(c, s * 0.48, Color("0c0a08"))
		g.draw_arc(c, s * 0.48, 0, TAU, 28, col.darkened(0.3), 1.5)
		var u := s / 20.0
		if kind == "gate":
			var f := g.get_theme_default_font()
			var fs := int(s * 0.55)
			var t := str(lk.get("rank", ""))
			var w := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			g.draw_string(f, Vector2(c.x - w * 0.5, c.y + fs * 0.36), t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
		elif kind == "town":
			g.draw_rect(Rect2(c.x - 5 * u, c.y - 1 * u, 10 * u, 6 * u), col)
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-6, -1) * u, c + Vector2(0, -7) * u, c + Vector2(6, -1) * u]), col)
		elif kind == "tower":
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-3, 6) * u, c + Vector2(-2, -3) * u, c + Vector2(0, -8) * u, c + Vector2(2, -3) * u, c + Vector2(3, 6) * u]), col)
		elif kind == "village":
			g.draw_rect(Rect2(c.x - 4 * u, c.y, 8 * u, 5 * u), col)
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-5, 0) * u, c + Vector2(0, -5) * u, c + Vector2(5, 0) * u]), col)
		elif kind == "grave":
			g.draw_rect(Rect2(c.x - 1 * u, c.y - 6 * u, 2 * u, 12 * u), col)
			g.draw_rect(Rect2(c.x - 4 * u, c.y - 3 * u, 8 * u, 2 * u), col)
		elif kind == "field":
			g.draw_line(c + Vector2(-5, -5) * u, c + Vector2(5, 5) * u, col, 2 * u)
			g.draw_line(c + Vector2(5, -5) * u, c + Vector2(-5, 5) * u, col, 2 * u)
		elif kind == "shrine":
			g.draw_circle(c + Vector2(0, 2) * u, 3.2 * u, col)
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-3, 1) * u, c + Vector2(0, -7) * u, c + Vector2(3, 1) * u]), col)
		else:
			g.draw_circle(c, 3.5 * u, col))
	return g


func _places(d: Dictionary, width: float) -> Control:   # B1: the known places as signs, a row a kind; the map says their names
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	for grp in d.get("groups", []):
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		v.add_child(row)
		var hl := _label(str(grp.h), Gothic.DIM, 13)
		hl.custom_minimum_size.x = clampf(width * 0.21, 90.0, 130.0)
		hl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(hl)
		var f := HFlowContainer.new()
		f.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		f.add_theme_constant_override("h_separation", 5)
		f.add_theme_constant_override("v_separation", 5)
		row.add_child(f)
		for t in grp.tiles:
			f.add_child(_place_sign(t, d))
	return v


func _place_sign(t: Dictionary, d: Dictionary) -> Button:   # a place: its sign over the road's steps; a green mark where there is something to do
	var sel := bool(t.get("sel", false))
	var here := bool(t.get("here", false))
	var n := int(t.get("steps", 0))
	var L: Dictionary = d.get("l", {})
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(40, 48)
	var tip := "%s\n%s" % [str(t.get("name", "")), str(t.get("tip", ""))]
	if n > 0:
		tip += " · %d %s" % [n, str(d.get("steps", ""))]
	if t.has("ready"):
		tip += "\n" + str(L.get("y" if t.ready else "n", ""))
	b.tooltip_text = Gothic.wrap_tip(tip)
	_tile_look(b, sel, Gothic.GOLD)
	var id := str(t.id)
	b.pressed.connect(func(): main._press("vnode", id))
	main.tag_ak(b, "vnode", id)
	var g := _glyph(t, 30)
	g.position = Vector2(5, 4)
	if t.has("ready") and not t.ready:
		g.modulate = Color(0.55, 0.52, 0.5)
	b.add_child(g)
	var o := Control.new()
	o.set_anchors_preset(Control.PRESET_FULL_RECT)
	o.mouse_filter = Control.MOUSE_FILTER_IGNORE
	o.draw.connect(func():
		if here:
			o.draw_circle(Vector2(20, 41), 3.0, Color("8fd08a"))
		for i in n:
			o.draw_circle(Vector2(20 + (i - (n - 1) / 2.0) * 7.0, 41), 2.0, Gothic.GOLD.darkened(0.1))
		if t.get("ready", false):
			o.draw_circle(Vector2(34, 7), 3.5, Color("8fd08a")))
	b.add_child(o)
	return b


func _tile_look(b: Button, sel: bool, edge: Color) -> void:   # a choice tile's plate: dark, lit under the mouse, edged when chosen
	for st in ["normal", "hover", "pressed", "disabled", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.16, 0.12, 0.08, 0.95) if sel else (Color(0.13, 0.1, 0.08, 0.95) if st == "hover" else Color(0.07, 0.055, 0.045, 0.95))
		sb.border_color = edge if sel else (Color("6a5a40") if st == "hover" else Color("3a342c"))
		sb.set_border_width_all(2 if sel else 1)
		sb.set_corner_radius_all(4)
		b.add_theme_stylebox_override(st, sb)


func _vcard(d: Dictionary, width: float) -> Control:   # a place's card: its sign, name and kind; its lines and buttons below
	var kind := str(d.get("kind", ""))
	var col: Color = _rank_col(int(d.get("ri", 0))) if kind == "gate" else KIND_COL.get(kind, Gothic.DIM)
	var card := _card_box(col, 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	v.add_child(head)
	head.add_child(_glyph(d, 54))
	var col2 := VBoxContainer.new()
	col2.add_theme_constant_override("separation", 0)
	col2.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col2.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.add_child(col2)
	col2.add_child(_label(str(d.get("name", "")), Gothic.BONE, 22, Gothic.heading_font(), false))
	if str(d.get("sub", "")) != "":
		col2.add_child(_label(str(d.sub), Gothic.DIM, 14))
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 4)
	v.add_child(bb)
	page.render(bb, d.get("body", []), width - 24.0)
	return card


# ------------------------------------------------------------------ the Ledger (R57 part A)
func _bes(d: Dictionary, _width: float) -> Control:   # a Bestiary row: face, name, role, kills on the mastery track
	var boss: bool = d.get("boss", false)
	var open: bool = d.get("open", false)
	var card := _card_box(Gothic.GOLD if open else (Gothic.CRIMSON.lightened(0.2) if boss else Gothic.STONE.lightened(0.3)), 3 if (open or boss) else 1)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	card.tooltip_text = Gothic.wrap_tip(str(d.get("gives", "")))
	var id := str(d.id)
	card.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			main._press("bes", id))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(row)
	var ic: Dictionary = d.get("ic", {})
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, 52)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(fr)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 3)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(head)
	var nl := _label(str(d.get("name", "")), Gothic.GOLD if boss else Gothic.BONE, 17, Gothic.heading_font(), false)
	nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(nl)
	var rl := _label(str(d.get("role", "")), Gothic.DIM, 13, null, false)
	rl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(rl)
	var sp := Control.new()
	sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(sp)
	var kl := _label("%s %s" % [num(d.get("kills", 0)), str(d.get("l_kills", "kills"))], Gothic.BONE, 14, Gothic.heading_font(), false)
	kl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	kl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(kl)
	# the mastery track: each rung a notch, the kills filled up to the last rung's mark
	var rungs: Array = d.get("rungs", [])
	var kills := float(d.get("kills", 0))
	var top := 1.0
	for r in rungs:
		top = maxf(top, float(r.at))
	var tile := Control.new()
	tile.custom_minimum_size.y = 26
	tile.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tile.draw.connect(func():
		var w := tile.size.x
		var bh := 8.0
		var font := tile.get_theme_default_font()
		tile.draw_rect(Rect2(0, 2, w, bh), Color("0c0a08"))
		var f := clampf(kills / top, 0.0, 1.0)
		if f > 0.0:
			tile.draw_rect(Rect2(1, 3, (w - 2) * f, bh - 2), Gothic.GOLD.darkened(0.25) if f < 1.0 else Gothic.GOLD)
		tile.draw_rect(Rect2(0, 2, w, bh), Color("3a3028"), false, 1.0)
		var last_x := -100.0
		for r in rungs:
			var x := w * float(r.at) / top
			var got := kills >= float(r.at)
			var c := Vector2(clampf(x, 5, w - 5), 2 + bh * 0.5)
			var pts := PackedVector2Array([c + Vector2(0, -6), c + Vector2(5, 0), c + Vector2(0, 6), c + Vector2(-5, 0)])
			tile.draw_colored_polygon(pts, Gothic.GOLD if got else Color("2a241e"))
			pts.append(pts[0])
			tile.draw_polyline(pts, Color("8c6f3d"), 1.0)
			if x - last_x > 60.0:
				var t := str(r.name)
				var tw := font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
				tile.draw_string(font, Vector2(clampf(x - tw * 0.5, 0, w - tw), 25), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Gothic.BONE if got else Gothic.DIM.darkened(0.15))
				last_x = x)
	v.add_child(tile)
	var line := "%s · %s" % [str(d.get("rung", "")), str(d.get("rolls", ""))]
	if str(d.get("next", "")) != "":
		line += " · %s/%s %s %s" % [num(kills), num(d.get("next_at", 0)), str(d.get("l_to", "to")), str(d.next)]
	var ll := _label(line, Gothic.DIM, 13)
	ll.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(ll)
	return card


func _besg(d: Dictionary, _width: float) -> Control:   # a gate's heading in the Bestiary: rank, name, met and studied, tier mix
	var rc := _rank_col(int(d.get("i", 0)))
	var open: bool = d.get("open", false)
	var card := _card_box(rc, 4)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	v.add_child(row)
	var rk := _label(str(d.get("rank", "")), rc, 30, Gothic.heading_font(), false)
	rk.custom_minimum_size.x = 36
	rk.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rk.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(rk)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 2)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(col)
	col.add_child(_label(str(d.get("name", "")), Gothic.BONE, 20, Gothic.heading_font(), false))
	var tot := maxi(1, int(d.get("total", 1)))
	var counts := HBoxContainer.new()
	counts.add_theme_constant_override("separation", 14)
	col.add_child(counts)
	for pair in [[str(d.get("l_met", "Met")), int(d.get("met", 0)), Gothic.BONE.darkened(0.2)], [str(d.get("l_studied", "Studied")), int(d.get("studied", 0)), Gothic.GOLD]]:
		var cb := HBoxContainer.new()
		cb.add_theme_constant_override("separation", 6)
		var l := _label("%s %d/%d" % [pair[0], pair[1], tot], Gothic.DIM, 13, null, false)
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		cb.add_child(l)
		var b := _bar(float(pair[1]) / tot, pair[2], 6)
		b.custom_minimum_size.x = 70
		b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		cb.add_child(b)
		counts.add_child(cb)
	var btn := _btn({"a": "besg", "k": str(int(d.get("i", 0))), "label": str(d.get("l_fold" if open else "l_open", "")), "primary": not open})
	row.add_child(btn)
	if open:
		var mix: Array = d.get("mix", [])
		if mix.is_empty():
			v.add_child(_label(str(d.get("unknown", "")), Gothic.DIM, 13))
		else:
			var bar := Control.new()
			bar.custom_minimum_size.y = 30
			bar.tooltip_text = Gothic.wrap_tip(" · ".join(mix.map(func(m): return "%s %d%%" % [str(m.name), int(m.w)])))
			bar.draw.connect(func():
				var w := bar.size.x
				var font := bar.get_theme_default_font()
				var x := 0.0
				for m in mix:
					var mw: float = w * float(m.w) / 100.0
					var tc: Color = main.TIER_COL[clampi(int(m.t), 0, main.TIER_COL.size() - 1)]
					bar.draw_rect(Rect2(x, 0, mw - 1, 10), tc.darkened(0.25))
					if mw > 70:
						bar.draw_string(font, Vector2(x + 2, 26), "%s %d%%" % [str(m.name), int(m.w)], HORIZONTAL_ALIGNMENT_LEFT, mw - 4, 12, tc)
					x += mw)
			v.add_child(bar)
	return card


func _medal(r: int, got: bool, on: bool, hid: bool, px := 46) -> Control:   # a title's medallion: its rarity's ring, full once earned
	var tc: Color = main.TIER_COL[clampi(r, 0, main.TIER_COL.size() - 1)]
	var m := Control.new()
	m.custom_minimum_size = Vector2(px, px)
	m.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.draw.connect(func():
		var c := Vector2(px, px) * 0.5
		var rr := px * 0.46
		m.draw_circle(c, rr, Color("0c0a08"))
		if got:
			m.draw_circle(c, rr * 0.78, tc.darkened(0.55))
			# a five-pointed star, the title's seal
			var pts := PackedVector2Array()
			for i in 10:
				var a := -PI / 2 + i * PI / 5
				var d := rr * (0.55 if i % 2 == 0 else 0.24)
				pts.append(c + Vector2(cos(a), sin(a)) * d)
			m.draw_colored_polygon(pts, tc if not on else Gothic.GOLD.lightened(0.2))
		elif hid:
			var f := m.get_theme_default_font()
			var fs := int(px * 0.45)
			var w := f.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
			m.draw_string(f, Vector2(c.x - w * 0.5, c.y + fs * 0.35), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Gothic.DIM)
		m.draw_arc(c, rr, 0, TAU, 40, tc if got else tc.darkened(0.6), 3.0 if on else 2.0)
		if on:
			m.draw_arc(c, rr + 3, 0, TAU, 40, Gothic.GOLD, 1.5))
	return m


func _title(d: Dictionary, width: float) -> Control:   # a title: medallion, name, rarity and tags; its lines; its buttons or progress
	var got: bool = d.get("got", false)
	var on: bool = d.get("on", false)
	var r := int(d.get("r", 0))
	var tc: Color = main.TIER_COL[clampi(r, 0, main.TIER_COL.size() - 1)]
	var card := _card_box(Gothic.GOLD if on else (tc.darkened(0.2) if got else Gothic.STONE), 3 if (on or d.get("ins", false)) else 1)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	card.add_child(row)
	row.add_child(_medal(r, got, on, d.get("hid", false)))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 2)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(v)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	v.add_child(head)
	head.add_child(_label(str(d.get("name", "")), Gothic.BONE if got else Gothic.DIM, 17, Gothic.heading_font(), false))
	var tags := [[str(d.get("rar", "")), tc if got else tc.darkened(0.3)]]
	if on:
		tags.append([str(d.get("l_worn", "")), Gothic.GOLD])
	if d.get("ins", false):
		tags.append([str(d.get("l_ins", "")), Color("8fd08a")])
	if d.get("hid", false):
		tags.append([str(d.get("l_hidden", "")), Gothic.DIM])
	for tg in tags:
		var l := _label(str(tg[0]), tg[1], 13, null, false)
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		head.add_child(l)
	var aw := 0.0
	var acts: Array = d.get("acts", [])
	if not acts.is_empty():
		aw = minf(190.0, width * 0.3)
	elif float(d.get("pv", -1)) >= 0.0:
		aw = 130.0
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 2)
	v.add_child(bb)
	page.render(bb, d.get("body", []), width - 24.0 - 58.0 - aw)
	if not acts.is_empty():
		var a := HFlowContainer.new()
		a.alignment = FlowContainer.ALIGNMENT_END
		a.custom_minimum_size.x = aw
		a.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(a)
		page.render(a, acts, aw)
	elif float(d.get("pv", -1)) >= 0.0:
		var a2 := VBoxContainer.new()
		a2.custom_minimum_size.x = aw
		a2.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(a2)
		var pl := _label("%s / %s" % [num(d.pv), num(d.pn)], Gothic.DIM, 13, null, false)
		pl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		a2.add_child(pl)
		a2.add_child(_bar(float(d.pv) / maxf(1.0, float(d.pn)), tc.darkened(0.2), 6))
	elif not got and not d.get("hid", false):
		var lk := _label(str(d.get("l_locked", "")), Gothic.DIM, 13, null, false)
		lk.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(lk)
	return card


# ------------------------------------------------------------------ after a fight (R58 part A)
func _chance_ring(ic: Dictionary, px: int, ch: float, _rc: Color, dim: bool) -> Control:   # a face inside a ring that fills with the raise chance
	var box := Control.new()
	var full := px + 16
	box.custom_minimum_size = Vector2(full, full)
	box.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if not ic.is_empty():
		var fr: Control = main._pic_frame(ic, px)
		fr.position = Vector2(8, 8)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if dim:
			fr.modulate = Color(0.55, 0.5, 0.5)
		box.add_child(fr)
	box.draw.connect(func():
		var c := Vector2(full, full) * 0.5
		var r := full * 0.5 - 2
		box.draw_arc(c, r, 0, TAU, 48, Color("201a15"), 3.0)
		if ch > 0.0 and not dim:
			var col := Color("8fd08a") if ch >= 75.0 else (Gothic.GOLD if ch >= 40.0 else Gothic.BLOOD.lightened(0.2))
			box.draw_arc(c, r, -PI / 2, -PI / 2 + TAU * clampf(ch / 100.0, 0.0, 1.0), 48, col, 3.0))
	return box


func _corpse(d: Dictionary, width: float) -> Control:   # a fallen body: its face in the raise-chance ring, name, lines, the raise buttons
	var rc := _rank_col(int(d.get("ri", 0)))
	var tried: bool = d.get("tried", false)
	var ok := str(d.get("result", "")) == "raised"
	var edge := (Color("8fd08a") if ok else Gothic.STONE) if tried else (Gothic.GOLD if d.get("elite", false) or d.get("boss", false) else rc)
	var card := _card_box(edge, 3)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	v.add_child(row)
	var ring := _chance_ring(d.get("ic", {}), 64, float(d.get("ch", 0)), rc, tried)
	if not tried:
		ring.tooltip_text = Gothic.wrap_tip("%d%% %s" % [int(d.get("ch", 0)), str(d.get("l_chance", ""))])
		ring.mouse_filter = Control.MOUSE_FILTER_PASS
	row.add_child(ring)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 2)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(col)
	var body_w := 0.0   # the turntable's room beside the words
	if d.get("fallen") is Dictionary and main.arena.figure_style == "models" and width >= 420.0:   # R93: the body itself
		body_w = 150.0 + 2.0 + 12.0
		var pose := "lie" if not tried else ("stand" if ok else "spent")
		row.add_child(turntable(d.fallen, Vector2(150, 118), pose))
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	col.add_child(top)
	top.add_child(_label(str(d.get("rank", "")), rc, 18, Gothic.heading_font(), false))
	var tags := [str(d.get("role", ""))]
	if d.get("armed", false): tags.append(str(d.get("l_armed", "")))
	if d.get("boss", false): tags.append(str(d.get("l_boss", "")))
	if d.get("elite", false): tags.append(str(d.get("l_elite", "")))
	var tl := _label(" · ".join(tags), Gothic.DIM, 13, null, false)
	tl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(tl)
	if not tried:
		var cl := _label("%d%%" % int(d.get("ch", 0)), Gothic.BONE, 18, Gothic.heading_font(), false)
		cl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		top.add_child(cl)
	var nm := _label(str(d.get("name", "")), Gothic.GOLD if d.get("elite", false) else (Gothic.DIM if tried and not ok else Gothic.BONE), 20, Gothic.heading_font())
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_child(nm)
	var lb := VBoxContainer.new()
	lb.add_theme_constant_override("separation", 1)
	col.add_child(lb)
	page.render(lb, d.get("lines", []), width - 24.0 - 92.0 - body_w)
	var acts: Array = d.get("acts", [])
	if not acts.is_empty():
		var a := HFlowContainer.new()
		a.add_theme_constant_override("h_separation", 6)
		a.add_theme_constant_override("v_separation", 6)
		v.add_child(a)
		page.render(a, acts, width - 24.0)
	return card


const DOOR_COL := {"boss": Color("b8281e"), "treasure": Color("c9a24a"), "elite": Color("c06a2a"), "rest": Color("6f9a86"), "nem": Color("8e3fb8")}
func _doors(d: Dictionary, width: float) -> Control:   # the next room's doors: a card each, its foes' faces behind it
	var doors: Array = d.get("doors", [])
	var cols := clampi(doors.size(), 1, 3 if width >= 700 else (2 if width >= 440 else 1))
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var cw := (width - 8 * (cols - 1)) / cols
	for o in doors:
		var col: Color = DOOR_COL.get(str(o.k), Gothic.STONE.lightened(0.4))
		var card := _card_box(col, 3)
		card.custom_minimum_size.x = cw
		card.size_flags_vertical = Control.SIZE_FILL
		card.mouse_filter = Control.MOUSE_FILTER_STOP
		card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		card.tooltip_text = Gothic.wrap_tip(str(o.get("desc", "")))
		var k := str(o.k)
		card.gui_input.connect(func(e):
			if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
				main._press("door", k))
		main.tag_ak(card, "door", k)
		var v := VBoxContainer.new()
		v.add_theme_constant_override("separation", 5)
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card.add_child(v)
		var head := HBoxContainer.new()
		head.add_theme_constant_override("separation", 8)
		head.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(head)
		# the door itself, drawn: an arch in the door's colour with its key
		var arch := Control.new()
		arch.custom_minimum_size = Vector2(28, 34)
		arch.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var keyn := str(int(o.get("key", 0)))
		arch.draw.connect(func():
			var w := 28.0
			var h := 34.0
			var pts := PackedVector2Array([Vector2(2, h), Vector2(2, 12)])
			for i in 9:
				var a := PI + i * PI / 8
				pts.append(Vector2(w * 0.5 + cos(a) * (w * 0.5 - 2), 12 + sin(a) * 10))
			pts.append(Vector2(w - 2, 12))
			pts.append(Vector2(w - 2, h))
			arch.draw_colored_polygon(pts, col.darkened(0.6))
			pts.append(pts[0])
			arch.draw_polyline(pts, col, 1.5)
			var f := arch.get_theme_default_font()
			var tw := f.get_string_size(keyn, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
			arch.draw_string(f, Vector2(w * 0.5 - tw * 0.5, 27), keyn, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Gothic.BONE))
		head.add_child(arch)
		var nl := _label(str(o.get("name", "")), Gothic.BONE, 17, Gothic.heading_font())
		nl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		nl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		head.add_child(nl)
		var sl := _label(str(o.get("s", "")), col.lightened(0.25), 13)
		sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(sl)
		var boss: Dictionary = o.get("boss", {})
		if not boss.is_empty():
			var bl := _label(str(boss.name), Gothic.GOLD, 15, Gothic.heading_font())
			bl.tooltip_text = Gothic.wrap_tip(str(boss.get("tip", "")))
			bl.mouse_filter = Control.MOUSE_FILTER_PASS
			v.add_child(bl)
			var bt := _label(str(boss.get("tip", "")), Gothic.DIM, 12)
			bt.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(bt)
		var foes: Array = o.get("foes", [])
		if not foes.is_empty():
			var bh := _label(str(d.get("l_behind", "")), Gothic.DIM, 12, null, false)
			bh.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(bh)
			var fl := HFlowContainer.new()
			fl.add_theme_constant_override("h_separation", 4)
			fl.add_theme_constant_override("v_separation", 4)
			fl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(fl)
			for e in foes:
				var tip := str(e.name)
				var af: Array = e.get("aff", [])
				if not af.is_empty(): tip += " · " + ", ".join(af)
				if str(e.get("row", "")) != "": tip += " · " + str(e.row) + " · %s %d" % [str(d.get("l_lv", "Lv")), int(e.lvl)]
				var ic: Dictionary = e.get("ic", {})
				var fc: Control
				if not ic.is_empty():
					fc = main._pic_frame(ic, 38)
				else:
					fc = _label(str(e.name).substr(0, 1), Gothic.BONE, 16, null, false)
					fc.custom_minimum_size = Vector2(42, 42)
				if e.get("elite", false):
					fc.modulate = Color(1.15, 1.0, 0.75)
				fc.tooltip_text = Gothic.wrap_tip(tip)
				fc.mouse_filter = Control.MOUSE_FILTER_PASS
				fl.add_child(fc)
		g.add_child(card)
	return g


# ------------------------------------------------------------------ the fight's command bar (R58 B, R115)
const CB_COL := {"strike": Color("dccfb4"), "siphon": Color("b2342a"), "ward": Color("c9b98f"), "guard": Color("a8a090"),
	"ult": Color("c9a24a"), "apo": Color("e8c46a"), "soul": Color("a8d8b0"), "flee": Color("d0604a"), "sgn": Color("b48ad0"), "spear": Color("e6dcc4"), "mend": Color("9fc47a"),
	"blast": Color("d07a3a"), "curse": Color("8a5ab0"), "chill": Color("a8d0e6"), "frenzy": Color("d0443a"), "reap": Color("9a9a8a"),
	"lance": Color("bfe0f0"), "cmd_vanguard": Color("a8a090"), "cmd_striker": Color("d0604a"), "cmd_mender": Color("9fc47a"),
	"cmd_reaper": Color("9a9a8a"), "pot_hp": Color("c8382e"), "pot_mp": Color("4a78b0"), "pot_iron": Color("9aa0a8"), "pot_blood": Color("7a1a20")}

const FOLD := {"ma": 3, "cmd": 3, "pot": 5}   # a group longer than this folds into one tile that opens a tray over the bar

## R115: how wide a tile may be for the whole bar to stand in one row of w pixels (44 at the least; then it wraps).
func cb_size(d: Dictionary, w: float) -> float:
	var n := 0
	var gaps := 0
	for g in d.get("groups", []):
		n += 1 if _folds(g) else g.tiles.size()
		gaps += 1
	return clampf(floorf((w - gaps * 14.0) / maxf(1.0, n)) - 4.0, 44.0, 64.0)


func _folds(g: Dictionary) -> bool:
	return g.tiles.size() > int(FOLD.get(str(g.g), 99))


## Draws the bar's groups into box, one row of signs with a gap between groups, and gives back the tiles' buttons by
## their keys ("1", "Q"...). Names and rules are on each tile's card. trays gets a panel for each group that folds:
## its tiles, named, for main to stand over the bar while it is open. The way out comes last, apart from the rest.
func cmdbar(box: Container, d: Dictionary, px := 64.0, trays := {}) -> Dictionary:
	var ids := []
	for g in d.get("groups", []):
		for t in g.tiles:
			if t.has("ic") and t.ic is Dictionary and str(t.ic.get("k", "")) != "":
				ids.append(str(t.ic.k))
	main._fetch_ids(ids)
	var keyed := {}
	var out: Button = null
	for g in d.get("groups", []):
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 4)
		var into: Container = row
		if _folds(g):
			var tray := PanelContainer.new()
			tray.add_theme_stylebox_override("panel", Gothic.card(Gothic.GOLD.darkened(0.35), 1, Color("15100c")))
			into = HFlowContainer.new()
			into.add_theme_constant_override("h_separation", 4)
			into.add_theme_constant_override("v_separation", 4)
			(into as HFlowContainer).alignment = FlowContainer.ALIGNMENT_CENTER
			into.custom_minimum_size.x = minf(g.tiles.size() * 88.0, 4 * 88.0 if g.tiles.size() > 6 else 600.0)
			tray.add_child(into)
			trays[str(g.g)] = tray
			row.add_child(_cb_fold(g, px))
		for t in g.tiles:
			var b := _cb_tile(t, 84.0 if into != row else px, into != row)
			if str(t.a) == "flee":
				out = b
			else:
				into.add_child(b)
			if str(t.get("key", "")) != "":
				keyed[str(t.key)] = b
		if row.get_child_count() > 0:
			box.add_child(row)
		else:
			row.free()
	if out:
		box.add_child(out)
	return keyed


## The tile a folded group stands behind: its sign and how many in it can be used now.
func _cb_fold(g: Dictionary, px: float) -> Button:
	var b := _cb_plate(px, px, Gothic.GOLD if g.tiles.any(func(t): return bool(t.get("ans", false))) else Color("5b4932"))
	var k := str(g.g)
	var n: int = g.tiles.filter(func(t): return bool(t.get("on", true))).size()
	b.tooltip_text = str(g.t)
	b.set_meta("fold", k)
	b.set_meta("aks", g.tiles.map(func(t): return "%s:%s" % [t.a, t.get("k")]))   # the presses inside, so the guide can point here
	b.pressed.connect(func(): main._toggle_tray(k))
	var f: Font = Gothic.strong_font()
	b.draw.connect(func():
		var c := Vector2(px * 0.5, px * 0.47)
		var col := Gothic.BONE if n > 0 else Gothic.DIM.darkened(0.3)
		if k == "ma":
			main.Hud._skull(b, c, px * 0.27)
		elif k == "cmd":
			_cb_glyph(b, "rally", c, px * 0.26, col)
		else:
			_cb_glyph(b, "pot_hp", c, px * 0.26, col)
		b.draw_string(f, Vector2(px - 26, px - 6), str(n), HORIZONTAL_ALIGNMENT_RIGHT, 20, 13, Gothic.GOLD if n > 0 else Gothic.DIM)
		var up := Vector2(px * 0.5, 5)   # it opens upward
		b.draw_colored_polygon(PackedVector2Array([up + Vector2(-5, 4), up + Vector2(0, -1), up + Vector2(5, 4)]), Gothic.GOLD.darkened(0.15)))
	return b


func _cb_plate(w: float, h: float, edge: Color) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(w, h)
	b.focus_mode = Control.FOCUS_NONE
	for st in ["normal", "hover", "pressed", "disabled", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.07, 0.055, 0.045, 0.92) if st != "hover" else Color(0.15, 0.115, 0.09, 0.97)
		if st == "pressed":
			sb.bg_color = Color(0.2, 0.15, 0.1, 0.95)
		sb.border_color = edge if st != "hover" else edge.lightened(0.35)
		if st == "disabled":
			sb.bg_color = Color(0.05, 0.042, 0.036, 0.8)
			sb.border_color = edge.darkened(0.45)
		sb.set_border_width_all(2)
		sb.set_corner_radius_all(5)
		b.add_theme_stylebox_override(st, sb)
	return b


## One action: its sign, what it costs, its key and what is left of it. named (in a tray): its name under the sign too.
func _cb_tile(t: Dictionary, px := 64.0, named := false) -> Button:
	var on := bool(t.get("on", true))
	var ans := bool(t.get("ans", false))
	var b := _cb_plate(px, 82.0 if named else px, Gothic.GOLD if ans else Color("4a3d2c"))
	b.set_meta("rule_off", not on)
	b.disabled = not on
	var tip := str(t.name)
	if t.has("nick"):
		tip = str(t.nick) + ": " + tip
	if str(t.get("sub", "")) != "":
		tip += " (" + str(t.sub) + ")"
	if str(t.get("tip", "")) != "":
		tip += "\n" + str(t.tip)
	b.set_meta("tip", tip)   # R90: the words go on a card over the bar (main._act_card), not a plain tooltip
	b.mouse_entered.connect(func(): main._act_card(t, b, true))
	b.mouse_exited.connect(func(): main._act_card(t, b, false))
	main.tag_ak(b, t.a, t.get("k"))
	b.pressed.connect(func(): main._press(str(t.a), t.get("k")))   # R64: the hunt found the tiles never pressed anything
	var g := str(t.get("g", "dot"))
	var col: Color = CB_COL.get(g, Gothic.BONE)
	var c := Vector2(px * 0.5, 24.0 if named else px * 0.47)
	var r := 15.0 if named else px * 0.27
	if t.has("ic") and t.ic is Dictionary and not t.ic.is_empty():   # an elder's face
		var fpx := 30.0 if named else px * 0.6
		var fr: Control = main._pic_frame(t.ic, int(fpx))
		fr.position = Vector2(c.x - fpx * 0.5 - 2, 4)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if not on:
			fr.modulate = Color(0.5, 0.5, 0.5)
		b.add_child(fr)
	if named:
		var name_l := _label((str(t.nick) + "\n" + str(t.name)) if t.has("nick") else str(t.name), Gothic.BONE if on else Gothic.DIM, 13, Gothic.body_font(), true)
		name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_l.vertical_alignment = VERTICAL_ALIGNMENT_TOP
		name_l.position = Vector2(2, 45)
		name_l.size = Vector2(px - 4, 34)
		name_l.clip_text = true
		name_l.max_lines_visible = 2
		name_l.add_theme_constant_override("line_spacing", -4)
		name_l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(name_l)
	var ink := Control.new()
	ink.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ink.set_anchors_preset(Control.PRESET_FULL_RECT)
	b.add_child(ink)
	var f: Font = Gothic.strong_font()
	ink.draw.connect(func():
		if g == "dot" and not t.has("ic"):   # an action with no sign of its own: its first letter
			ink.draw_string(Gothic.heading_font(), Vector2(0, c.y + r * 0.6), str(t.name).left(1), HORIZONTAL_ALIGNMENT_CENTER, px, int(r * 1.7), col if on else col.darkened(0.6))
		elif not t.has("ic"):
			_cb_glyph(ink, g, c, r, col if on else col.darkened(0.6))
		var foot := 41.0 if named else px - 6.0
		if str(t.get("key", "")) != "":   # its key
			var kp := Vector2(5, 15) if named else Vector2(5, foot)
			ink.draw_string_outline(f, kp, str(t.key), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, 4, Color(0.04, 0.03, 0.03))
			ink.draw_string(f, kp, str(t.key), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Gothic.BONE.darkened(0.15) if on else Gothic.DIM.darkened(0.2))
		if int(t.get("cost", 0)) > 0:   # its mana: a blue gem with the price
			var gp := Vector2(px - 13, 13)
			var gem := PackedVector2Array([gp + Vector2(0, -10), gp + Vector2(10, 0), gp + Vector2(0, 10), gp + Vector2(-10, 0), gp + Vector2(0, -10)])
			ink.draw_colored_polygon(gem.slice(0, 4), Color("2c4a6e") if on else Color("1c2733"))
			ink.draw_polyline(gem, Color("6a94c4") if on else Color("3a4a5c"), 1.0)
			ink.draw_string(f, gp + Vector2(-14, 4.5), str(int(t.cost)), HORIZONTAL_ALIGNMENT_CENTER, 28, 12, Color("e6eef8") if on else Color("8a96a4"))
		elif int(t.get("gain", 0)) > 0:
			ink.draw_string(f, Vector2(px - 30, 15), "+" + str(int(t.gain)), HORIZONTAL_ALIGNMENT_RIGHT, 26, 13, Color("7aa6d8"))
		if t.has("count"):   # a flask's count
			ink.draw_string_outline(f, Vector2(px - 30, foot), str(int(t.count)), HORIZONTAL_ALIGNMENT_RIGHT, 25, 14, 4, Color(0.04, 0.03, 0.03))
			ink.draw_string(f, Vector2(px - 30, foot), str(int(t.count)), HORIZONTAL_ALIGNMENT_RIGHT, 25, 14, Gothic.BONE)
		if t.has("left") and int(t.left) >= 0 and t.has("ic"):   # an elder's health under its face
			var hy := 40.0 if named else px * 0.6 + 8.0
			ink.draw_rect(Rect2(c.x - 17, hy, 34, 3), Color("201a15"))
			ink.draw_rect(Rect2(c.x - 17, hy, 34 * float(t.get("hp", 1.0)), 3), Color("8fd08a") if float(t.get("hp", 1.0)) > 0.3 else Gothic.BLOOD)
		if t.has("of") and int(t.of) > 0:   # the ultimate's souls: an arc that closes as they come in
			var k := int(t.of)
			var have := int(t.get("souls", 0))
			for i in k:
				var a0 := -PI / 2 + TAU * i / k + 0.09
				ink.draw_arc(c, px * 0.41, a0, a0 + TAU / k - 0.18, 8, Gothic.GOLD if i < have else Color("3a342c"), 3.0, true)
		if int(t.get("cd", 0)) > 0:   # a cooldown darkens the sign and counts down over it
			ink.draw_rect(Rect2(2, 2, px - 4, (40.0 if named else px - 4)), Color(0, 0, 0, 0.6))
			ink.draw_string(Gothic.heading_font(), Vector2(0, c.y + 10), str(int(t.cd)), HORIZONTAL_ALIGNMENT_CENTER, px, 28, Gothic.BONE)
		if ans:   # it answers the charging foe
			ink.draw_circle(Vector2(12, 12), 9, Color("5a1612"))
			ink.draw_string(f, Vector2(2, 18), "!", HORIZONTAL_ALIGNMENT_CENTER, 20, 17, Color("ffd878")))
	return b


## A tile's sign, drawn: c its centre, r its size.
func _cb_glyph(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:
	var w := 2.5
	var P := func(pts: Array) -> PackedVector2Array:
		var o := PackedVector2Array()
		for p in pts:
			o.append(c + p * r)
		return o
	if g == "strike":   # a blade
		ci.draw_line(c + Vector2(-0.8, 0.8) * r, c + Vector2(0.8, -0.8) * r, col, w + 1)
		ci.draw_line(c + Vector2(-0.75, 0.25) * r, c + Vector2(-0.25, 0.75) * r, col, w)
		ci.draw_line(c + Vector2(-0.8, 0.8) * r, c + Vector2(-1.0, 1.0) * r, col.darkened(0.3), w + 2)
	elif g == "siphon":   # a soul drawn in: a spiral
		var pts := PackedVector2Array()
		for i in 40:
			var a := i * 0.42
			pts.append(c + Vector2(cos(a), sin(a)) * r * (0.08 + i / 40.0 * 0.92))
		ci.draw_polyline(pts, col, w)
	elif g == "ward" or g == "guard" or g == "cmd_vanguard" or g == "cmd_mender":   # a shield
		var sh: PackedVector2Array = P.call([Vector2(0, -1), Vector2(0.85, -0.7), Vector2(0.75, 0.25), Vector2(0, 1), Vector2(-0.75, 0.25), Vector2(-0.85, -0.7), Vector2(0, -1)])
		ci.draw_colored_polygon(sh, col.darkened(0.6))
		ci.draw_polyline(sh, col, w)
		if g == "guard":
			ci.draw_line(c + Vector2(0, -0.6) * r, c + Vector2(0, 0.6) * r, col, w)
		elif g == "cmd_mender":
			ci.draw_line(c + Vector2(0, -0.45) * r, c + Vector2(0, 0.45) * r, col, w)
			ci.draw_line(c + Vector2(-0.4, 0) * r, c + Vector2(0.4, 0) * r, col, w)
		elif g == "cmd_vanguard":
			ci.draw_line(c + Vector2(-0.5, -0.3) * r, c + Vector2(0.5, -0.3) * r, col, w)
	elif g == "ult":   # a burst of souls
		for i in 12:
			var a := i * TAU / 12
			ci.draw_line(c + Vector2(cos(a), sin(a)) * r * 0.35, c + Vector2(cos(a), sin(a)) * r * (1.0 if i % 2 == 0 else 0.7), col, 2.0)
		ci.draw_circle(c, r * 0.3, col)
	elif g == "flee":   # a doorway and the way out
		ci.draw_polyline(P.call([Vector2(0.2, 1), Vector2(0.2, -0.6), Vector2(0.55, -1), Vector2(0.9, -0.6), Vector2(0.9, 1)]), col.darkened(0.3), w)
		ci.draw_line(c + Vector2(0.4, 0.1) * r, c + Vector2(-0.9, 0.1) * r, col, w)
		ci.draw_polyline(P.call([Vector2(-0.5, -0.3), Vector2(-0.9, 0.1), Vector2(-0.5, 0.5)]), col, w)
	elif g == "sgn":   # a sigil: a ring and its rune
		ci.draw_arc(c, r, 0, TAU, 40, col, w)
		ci.draw_polyline(P.call([Vector2(0, -0.7), Vector2(0.6, 0.45), Vector2(-0.6, 0.45), Vector2(0, -0.7)]), col, w)
		ci.draw_circle(c, r * 0.15, col)
	elif g == "spear" or g == "lance":   # a thrown lance of bone, of ice
		ci.draw_line(c + Vector2(-0.9, 0.9) * r, c + Vector2(0.55, -0.55) * r, col, w + (0.0 if g == "spear" else 1.0))
		ci.draw_colored_polygon(P.call([Vector2(1, -1), Vector2(0.3, -0.6), Vector2(0.6, -0.3)]), col)
		if g == "lance":
			ci.draw_line(c + Vector2(-0.2, -0.6) * r, c + Vector2(0.2, 0.0) * r, col.darkened(0.2), 1.5)
			ci.draw_line(c + Vector2(-0.6, -0.2) * r, c + Vector2(0.0, 0.2) * r, col.darkened(0.2), 1.5)
	elif g == "mend":   # a mending cross
		ci.draw_rect(Rect2(c + Vector2(-0.22, -0.85) * r, Vector2(0.44, 1.7) * r), col)
		ci.draw_rect(Rect2(c + Vector2(-0.85, -0.22) * r, Vector2(1.7, 0.44) * r), col)
	elif g == "blast":   # a body bursting
		var pts := PackedVector2Array()
		for i in 16:
			var a := i * TAU / 16
			pts.append(c + Vector2(cos(a), sin(a)) * r * (1.0 if i % 2 == 0 else 0.45))
		ci.draw_colored_polygon(pts, col.darkened(0.2))
		ci.draw_circle(c, r * 0.25, Gothic.BONE)
	elif g == "curse":   # an evil eye
		ci.draw_polyline(P.call([Vector2(-1, 0), Vector2(-0.5, -0.5), Vector2(0, -0.6), Vector2(0.5, -0.5), Vector2(1, 0), Vector2(0.5, 0.5), Vector2(0, 0.6), Vector2(-0.5, 0.5), Vector2(-1, 0)]), col, w)
		ci.draw_circle(c, r * 0.3, col)
		ci.draw_circle(c, r * 0.12, Color.BLACK)
	elif g == "chill":   # a snowflake
		for i in 3:
			var a := i * PI / 3
			var d := Vector2(cos(a), sin(a)) * r
			ci.draw_line(c - d, c + d, col, w)
			for s in [-1.0, 1.0]:
				var e: Vector2 = c + d * 0.6 * s
				ci.draw_line(e, e + d.rotated(0.8) * 0.3 * s, col, 1.5)
				ci.draw_line(e, e + d.rotated(-0.8) * 0.3 * s, col, 1.5)
	elif g == "frenzy":   # a flame
		ci.draw_colored_polygon(P.call([Vector2(0, -1), Vector2(0.45, -0.2), Vector2(0.6, 0.4), Vector2(0.3, 0.95), Vector2(-0.3, 0.95), Vector2(-0.6, 0.4), Vector2(-0.35, -0.1), Vector2(-0.1, 0.1)]), col)
		ci.draw_colored_polygon(P.call([Vector2(0, -0.2), Vector2(0.25, 0.4), Vector2(0.15, 0.85), Vector2(-0.15, 0.85), Vector2(-0.25, 0.45)]), Gothic.GOLD)
	elif g == "reap" or g == "cmd_reaper":   # a scythe
		ci.draw_line(c + Vector2(-0.3, 1) * r, c + Vector2(0.25, -0.9) * r, col.darkened(0.3), w)
		var pts := PackedVector2Array()
		for i in 14:
			var a := PI * 1.05 + i * 0.09
			pts.append(c + Vector2(0.25 - 0.85, -0.9) * r + Vector2(cos(a + PI), sin(a + PI)) * r * 0.85)
		ci.draw_polyline(pts, col, w + 0.5)
	elif g == "cmd_striker":   # a mark on the foe
		ci.draw_arc(c, r * 0.75, 0, TAU, 32, col, w)
		ci.draw_circle(c, r * 0.18, col)
		for d in [Vector2(1, 0), Vector2(-1, 0), Vector2(0, 1), Vector2(0, -1)]:
			ci.draw_line(c + d * r * 0.45, c + d * r, col, w)
	elif g.begins_with("rally"):   # a war horn's banner
		ci.draw_line(c + Vector2(-0.6, 1) * r, c + Vector2(-0.6, -1) * r, Gothic.DIM, w)
		ci.draw_colored_polygon(P.call([Vector2(-0.6, -1), Vector2(0.9, -0.65), Vector2(-0.6, -0.2)]), Gothic.BLOOD if g.ends_with("dmg") else Gothic.GOLD)
	elif g.begins_with("pot_"):   # a flask, filled
		ci.draw_rect(Rect2(c + Vector2(-0.2, -1) * r, Vector2(0.4, 0.55) * r), Gothic.DIM)
		ci.draw_circle(c + Vector2(0, 0.3) * r, r * 0.62, Color("201a15"))
		ci.draw_circle(c + Vector2(0, 0.38) * r, r * 0.5, col)
		ci.draw_arc(c + Vector2(0, 0.3) * r, r * 0.62, 0, TAU, 32, Gothic.BONE.darkened(0.3), 1.5)
	elif g == "soul":   # a wisp with two eyes
		ci.draw_colored_polygon(P.call([Vector2(0.15, -1), Vector2(0.55, -0.35), Vector2(0.65, 0.3), Vector2(0.4, 0.85), Vector2(0, 0.65), Vector2(-0.4, 0.85), Vector2(-0.65, 0.3), Vector2(-0.5, -0.3), Vector2(-0.15, -0.55)]), col)
		for e in [-0.24, 0.24]:
			ci.draw_circle(c + Vector2(e, 0.12) * r, r * 0.12, Color("0b0908"))
	elif g == "apo":   # Apotheosis: a crown over a rising soul
		ci.draw_colored_polygon(P.call([Vector2(-0.8, 0.1), Vector2(-0.95, -0.75), Vector2(-0.4, -0.3), Vector2(0, -1), Vector2(0.4, -0.3), Vector2(0.95, -0.75), Vector2(0.8, 0.1)]), col)
		ci.draw_circle(c + Vector2(0, 0.62) * r, r * 0.3, col.lightened(0.2))
	else:
		ci.draw_circle(c, r * 0.5, col)



# ------------------------------------------------------------------ the Records page (R59)
func _recs(d: Dictionary, width: float) -> Control:   # records as plaques: a drawn sign, the name, the value big, the day small
	var cols := 3 if width >= 900 else (2 if width >= 560 else 1)
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var w := (width - 8 * (cols - 1)) / cols
	for r in d.get("recs", []):
		g.add_child(_rec(r, w))
	return g


func _rec(r: Dictionary, w: float) -> Control:
	var none := bool(r.get("none", false))
	var gl := str(r.get("g", "dot"))
	var col: Color = Gothic.DIM if none else (_rank_col(int(r.get("ri", 0))) if gl == "gate" else Gothic.GOLD)
	var box := _card_box(col.darkened(0.3) if not none else Color("2a2520"), 3)
	box.custom_minimum_size.x = w
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	box.add_child(h)
	var badge := Control.new()
	badge.custom_minimum_size = Vector2(44, 44)
	badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.draw.connect(func():
		var c := Vector2(22, 22)
		badge.draw_circle(c, 21, Color("0c0a08"))
		badge.draw_arc(c, 21, 0, TAU, 40, col.darkened(0.2), 2.0)
		if gl == "gate":
			var f: Font = Gothic.heading_font()
			var t := str(r.get("rank", "?"))
			var tw := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
			badge.draw_string(f, Vector2(c.x - tw * 0.5, c.y + 8), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, col)
		else:
			_rec_glyph(badge, gl, c, 13.0, col if not none else Gothic.DIM.darkened(0.3)))
	h.add_child(badge)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(v)
	v.add_child(_label(str(r.get("t", "")), Gothic.DIM, 13, Gothic.body_font(), true))
	for ln in r.get("lines", []):
		if none:
			v.add_child(_label(str(ln.get("tail", "")), Gothic.DIM.darkened(0.25), 14, Gothic.body_font(), false))
			continue
		var row := HFlowContainer.new()
		row.add_theme_constant_override("h_separation", 8)
		if str(ln.get("big", "")) != "":
			row.add_child(_label(str(ln.big), Gothic.BONE, 22 if r.get("lines", []).size() == 1 else 17, Gothic.heading_font(), false))
		if str(ln.get("tail", "")) != "":
			var tl := _label(str(ln.tail), Gothic.DIM, 13, Gothic.body_font(), false)
			tl.size_flags_vertical = Control.SIZE_SHRINK_END
			row.add_child(tl)
		v.add_child(row)
	return box


func _rec_glyph(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:   # a record's sign
	if g == "tower":   # a tower with its battlements
		ci.draw_rect(Rect2(c + Vector2(-0.45, -0.6) * r, Vector2(0.9, 1.6) * r), col)
		for i in 3:
			ci.draw_rect(Rect2(c + Vector2(-0.45 + i * 0.35, -0.95) * r, Vector2(0.2, 0.35) * r), col)
		ci.draw_rect(Rect2(c + Vector2(-0.12, 0.45) * r, Vector2(0.24, 0.55) * r), Color("0c0a08"))
	elif g == "rift":   # a crack into the dark
		ci.draw_polyline(PackedVector2Array([c + Vector2(-0.2, -1) * r, c + Vector2(0.25, -0.35) * r, c + Vector2(-0.2, 0.1) * r, c + Vector2(0.3, 0.55) * r, c + Vector2(0, 1) * r]), col, 3.0)
	elif g == "asc":   # a rising chevron stack
		for i in 3:
			var y := 0.6 - i * 0.55
			ci.draw_polyline(PackedVector2Array([c + Vector2(-0.8, y + 0.35) * r, c + Vector2(0, y - 0.15) * r, c + Vector2(0.8, y + 0.35) * r]), col, 2.5)
	elif g == "rewrite" or g == "ending":   # a page; an ending's seal on it
		ci.draw_rect(Rect2(c + Vector2(-0.65, -0.9) * r, Vector2(1.3, 1.8) * r), col, false, 2.0)
		for i in 3:
			ci.draw_line(c + Vector2(-0.4, -0.45 + i * 0.4) * r, c + Vector2(0.4, -0.45 + i * 0.4) * r, col.darkened(0.2), 1.5)
		if g == "ending":
			ci.draw_circle(c + Vector2(0.35, 0.6) * r, r * 0.3, Gothic.BLOOD)
	elif g == "hit":   # a strike's flash
		var pts := PackedVector2Array()
		for i in 16:
			var a := i * TAU / 16
			pts.append(c + Vector2(cos(a), sin(a)) * r * (1.0 if i % 2 == 0 else 0.45))
		ci.draw_colored_polygon(pts, col)
	elif g == "slain" or g == "skull":   # a skull
		ci.draw_circle(c + Vector2(0, -0.15) * r, r * 0.7, col)
		ci.draw_rect(Rect2(c + Vector2(-0.4, 0.3) * r, Vector2(0.8, 0.5) * r), col)
		ci.draw_circle(c + Vector2(-0.28, -0.15) * r, r * 0.2, Color("0c0a08"))
		ci.draw_circle(c + Vector2(0.28, -0.15) * r, r * 0.2, Color("0c0a08"))
	elif g == "gold" or g == "hoard":   # coins, a stack of them for a hoard
		var n := 3 if g == "hoard" else 1
		for i in n:
			var p := c + Vector2(0, 0.45 - i * 0.45) * r if n > 1 else c
			ci.draw_circle(p, r * (0.55 if n > 1 else 0.8), col.darkened(0.15))
			ci.draw_arc(p, r * (0.55 if n > 1 else 0.8), 0, TAU, 24, col.lightened(0.2), 1.5)
	elif g == "souls":   # a soul's flame
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -1) * r, c + Vector2(0.55, 0.1) * r, c + Vector2(0.35, 0.8) * r, c + Vector2(-0.35, 0.8) * r, c + Vector2(-0.55, 0.1) * r]), Color("a8d0e6"))
	elif g == "siege":   # a wall and its gate
		ci.draw_rect(Rect2(c + Vector2(-1, -0.3) * r, Vector2(2, 1.1) * r), col)
		for i in 4:
			ci.draw_rect(Rect2(c + Vector2(-1 + i * 0.55, -0.65) * r, Vector2(0.3, 0.35) * r), col)
		ci.draw_rect(Rect2(c + Vector2(-0.25, 0.2) * r, Vector2(0.5, 0.6) * r), Color("0c0a08"))
	elif g == "level" or g == "minion":   # a rank star; a minion's has a crown of horns
		var pts := PackedVector2Array()
		for i in 10:
			var a := -PI / 2 + i * PI / 5
			pts.append(c + Vector2(cos(a), sin(a)) * r * (1.0 if i % 2 == 0 else 0.42))
		ci.draw_colored_polygon(pts, col if g == "level" else Gothic.BONE)
	elif g == "streak":   # a chain of links
		for i in 3:
			ci.draw_arc(c + Vector2(-0.65 + i * 0.65, 0) * r, r * 0.38, 0, TAU, 16, col, 2.5)
	elif g == "survive":   # a cracked shield
		var sh := PackedVector2Array([c + Vector2(0, -1) * r, c + Vector2(0.85, -0.7) * r, c + Vector2(0.75, 0.25) * r, c + Vector2(0, 1) * r, c + Vector2(-0.75, 0.25) * r, c + Vector2(-0.85, -0.7) * r, c + Vector2(0, -1) * r])
		ci.draw_polyline(sh, col, 2.5)
		ci.draw_polyline(PackedVector2Array([c + Vector2(0.1, -0.9) * r, c + Vector2(-0.15, -0.2) * r, c + Vector2(0.2, 0.2) * r, c + Vector2(-0.05, 0.8) * r]), Gothic.BLOOD, 2.0)
	elif g == "traits":   # three seals
		for i in 3:
			var a := -PI / 2 + i * TAU / 3
			ci.draw_circle(c + Vector2(cos(a), sin(a)) * r * 0.55, r * 0.35, col)
	else:
		ci.draw_circle(c, r * 0.5, col)



# ------------------------------------------------------------------ the Memorial (R59 B)
func _headstone(d: Dictionary) -> Control:   # a stone with a rounded top, the face set in it, its carving as a meter
	var W := 70.0
	var H := 92.0
	var st := Control.new()
	st.custom_minimum_size = Vector2(W, H)
	st.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	st.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var hs := int(d.get("hs", 0))
	var top := maxi(1, int(d.get("top", 1)))
	var rc := _rank_col(int(d.get("ri", 0)))
	var stone := Color("5a544c") if hs > 0 else Color("3a352f")
	st.draw.connect(func():
		var pts := PackedVector2Array()
		for i in 13:
			var a := PI + i * PI / 12
			pts.append(Vector2(W * 0.5, 30) + Vector2(cos(a), sin(a)) * Vector2(W * 0.5 - 2, 28))
		pts.append(Vector2(W - 2, H - 8))
		pts.append(Vector2(2, H - 8))
		st.draw_colored_polygon(pts, stone)
		var rim := pts.duplicate()
		rim.append(pts[0])
		st.draw_polyline(rim, stone.lightened(0.25), 1.5)
		st.draw_rect(Rect2(-2, H - 8, W + 4, 6), Color("2a2620"))   # the ground
		if bool(d.get("maus", false)):   # a mausoleum's cross on the crown
			st.draw_line(Vector2(W * 0.5, 4), Vector2(W * 0.5, 14), Gothic.GOLD, 2.0)
			st.draw_line(Vector2(W * 0.5 - 4, 8), Vector2(W * 0.5 + 4, 8), Gothic.GOLD, 2.0)
		if hs > 0:   # its carving: tiers raised, of the most a stone takes
			st.draw_rect(Rect2(8, H - 18, W - 16, 4), Color("1c1915"))
			st.draw_rect(Rect2(8, H - 18, (W - 16) * clampf(float(hs) / top, 0.0, 1.0), 4), Gothic.GOLD.darkened(0.1))
		var f: Font = Gothic.heading_font()
		var t := str(d.get("rank", ""))
		st.draw_string(f, Vector2(6, H - 22), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, rc))
	if d.get("ic") is Dictionary and not d.ic.is_empty():
		var fr: Control = main._pic_frame(d.ic, 38)
		fr.position = Vector2(W * 0.5 - 21, 18)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		st.add_child(fr)
	if hs > 0:
		st.tooltip_text = Gothic.wrap_tip(main.T("Headstone, tier %d" % hs))
		st.mouse_filter = Control.MOUSE_FILTER_PASS
	return st


func _mem(d: Dictionary, width: float) -> Control:   # a lost name: its headstone, the name, its lines and buttons
	var box := _card_box(_rank_col(int(d.get("ri", 0))).darkened(0.4), 3)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	h.add_child(_headstone(d))
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 2)
	h.add_child(v)
	var head := HFlowContainer.new()
	head.add_theme_constant_override("h_separation", 8)
	head.add_child(_label(str(d.get("nick", "")), Gothic.BONE, 20, Gothic.heading_font(), false))
	var nm := _label(str(d.get("name", "")), Gothic.DIM, 14, Gothic.body_font(), false)
	nm.size_flags_vertical = Control.SIZE_SHRINK_END
	head.add_child(nm)
	v.add_child(head)
	var lines: Array = d.get("lines", [])
	if not lines.is_empty():
		var l := VBoxContainer.new()
		v.add_child(l)
		page.render(l, lines, width - 110.0)
	var acts: Array = d.get("acts", [])
	if not acts.is_empty():
		var a := HFlowContainer.new()
		a.alignment = FlowContainer.ALIGNMENT_END
		a.add_theme_constant_override("h_separation", 6)
		a.add_theme_constant_override("v_separation", 6)
		for b in acts:
			a.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": false}))
		v.add_child(a)
	return box



# ------------------------------------------------------------------ History's runs (R59 C)
const RES_COL := {"cleared": Color("9fc47a"), "fell": Color("d0604a"), "fled": Color("948a78"), "left": Color("c9a24a")}

func _runs(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	for r in d.get("runs", []):
		v.add_child(_run(r, d.get("l", {}), width))
	return v


func _run(r: Dictionary, L: Dictionary, width: float) -> Control:
	var rc: Color = RES_COL.get(str(r.get("res", "")), Gothic.DIM)
	var box := _card_box(rc.darkened(0.45), 3)
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 4)
	box.add_child(outer)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	outer.add_child(h)
	var sg := str(r.get("sign", "gate"))
	var gc: Color = _rank_col(int(r.get("ri", 0))) if sg == "gate" else Gothic.BONE.darkened(0.15)
	var badge := Control.new()
	badge.custom_minimum_size = Vector2(46, 46)
	badge.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.draw.connect(func():
		var c := Vector2(23, 23)
		badge.draw_circle(c, 21, Color("0c0a08"))
		badge.draw_arc(c, 21, 0, TAU, 40, rc, 2.5)
		if sg == "gate":
			var f: Font = Gothic.heading_font()
			var t := str(r.get("rank", "?"))
			var tw := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
			badge.draw_string(f, Vector2(c.x - tw * 0.5, c.y + 7), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, gc)
		else:
			_rec_glyph(badge, sg, c, 12.0, gc))
	h.add_child(badge)
	var mid := VBoxContainer.new()
	mid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mid.add_theme_constant_override("separation", 0)
	h.add_child(mid)
	var top := HFlowContainer.new()
	top.add_theme_constant_override("h_separation", 8)
	top.add_child(_label(str(r.get("where", "")), Gothic.BONE, 17, Gothic.heading_font(), false))
	for t in r.get("tags", []):
		var tl := _label(str(t), Gothic.DIM, 13, Gothic.body_font(), false)
		tl.size_flags_vertical = Control.SIZE_SHRINK_END
		top.add_child(tl)
	mid.add_child(top)
	var sub := HFlowContainer.new()
	sub.add_theme_constant_override("h_separation", 8)
	sub.add_child(_label(str(r.get("resl", "")), rc, 15, Gothic.strong_font(), false))
	if str(r.get("boss", "")) != "":
		sub.add_child(_label(("☠ " if r.get("bs", false) else "") + str(r.boss), Gothic.DIM, 13, Gothic.body_font(), false))
	if str(r.get("sec", "")) != "":
		sub.add_child(_label("☠ " + str(r.sec), Gothic.BLOOD.lightened(0.2), 13, Gothic.body_font(), false))
	mid.add_child(sub)
	var day := _label(str(L.get("day", "Day")) + " " + str(int(r.get("day", 0))), Gothic.DIM, 13, Gothic.body_font(), false)
	day.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	h.add_child(day)
	# its numbers, each a small drawn sign and a figure
	var stats := HFlowContainer.new()
	stats.add_theme_constant_override("h_separation", 14)
	stats.add_theme_constant_override("v_separation", 4)
	for p in r.get("n", []):
		var k := str(p[0])
		var n := float(p[1]) if p[1] != null else 0.0
		var cell := HBoxContainer.new()
		cell.add_theme_constant_override("separation", 4)
		cell.tooltip_text = Gothic.wrap_tip(str(L.get(k, k)))
		cell.mouse_filter = Control.MOUSE_FILTER_PASS
		var ic := Control.new()
		ic.custom_minimum_size = Vector2(18, 18)
		ic.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ic.draw.connect(func(): _run_stat(ic, k, Vector2(9, 9), 7.5))
		cell.add_child(ic)
		cell.add_child(_label(num(n) if (k != "turns" or n > 0) else "–", Gothic.BONE if n > 0 else Gothic.DIM, 14, Gothic.body_font(), false))
		stats.add_child(cell)
	stats.custom_minimum_size.x = 0
	var pad := MarginContainer.new()
	pad.add_theme_constant_override("margin_left", 56)
	pad.add_child(stats)
	outer.add_child(pad)
	if r.get("det") is Array and not r.det.is_empty():
		var dv := VBoxContainer.new()
		var dp := MarginContainer.new()
		dp.add_theme_constant_override("margin_left", 56)
		dp.add_child(dv)
		outer.add_child(dp)
		page.render(dv, r.det, width - 90.0)
	return box


func _run_stat(ci: CanvasItem, k: String, c: Vector2, r: float) -> void:   # a run's number's sign
	if k == "turns":   # an hourglass
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.7, -1) * r, c + Vector2(0.7, -1) * r, c, ]), Gothic.DIM)
		ci.draw_colored_polygon(PackedVector2Array([c, c + Vector2(0.7, 1) * r, c + Vector2(-0.7, 1) * r]), Gothic.GOLD.darkened(0.2))
	elif k == "rooms":   # a door
		ci.draw_rect(Rect2(c + Vector2(-0.6, -0.9) * r, Vector2(1.2, 1.9) * r), Color("6a5440"))
		ci.draw_circle(c + Vector2(0.3, 0.1) * r, r * 0.12, Gothic.GOLD)
	elif k == "kills":
		_rec_glyph(ci, "skull", c, r, Gothic.BONE.darkened(0.1))
	elif k == "xp":
		_rec_glyph(ci, "level", c, r, Color("7aa6d8"))
	elif k == "gold":
		_rec_glyph(ci, "gold", c, r, Gothic.GOLD)
	elif k == "gear":
		_cb_glyph(ci, "strike", c, r * 0.95, Gothic.BONE.darkened(0.1))
	elif k == "raised":   # a hand of bone rising
		ci.draw_line(c + Vector2(0, 1) * r, c + Vector2(0, -0.2) * r, Color("8fd08a"), 2.0)
		for i in 3:
			ci.draw_line(c + Vector2(-0.5 + i * 0.5, -0.2) * r, c + Vector2(-0.6 + i * 0.6, -1) * r, Color("8fd08a"), 1.5)



# ------------------------------------------------------------------ the Purse and Scars (R60 A)
const COIN_COL := {"gold": Color("e0b04a"), "dust": Color("d8cfbd"), "shards": Color("b48ad0"), "tok": Color("c8382e"),
	"ess": Color("8fd0e0"), "spirits": Color("a8d0e6"), "rp": Color("c9a24a"), "parts": Color("bfb49c"), "ore": Color("8a8f96"),
	"salt": Color("e6e0d0"), "abyss": Color("7a1a20"), "seal": Color("9fc47a")}

func _purse(d: Dictionary, width: float) -> Control:   # every currency a tile: its coin, the amount, where it comes from and goes
	var cols := 2 if width >= 640 else 1
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var w := (width - 8 * (cols - 1)) / cols
	var L: Dictionary = d.get("l", {})
	for c in d.get("coins", []):
		var dim := not bool(c.get("held", false)) or bool(c.get("off", false))
		var col: Color = COIN_COL.get(str(c.c), Gothic.BONE)
		var box := _card_box(col.darkened(0.5) if not dim else Color("2a2520"), 3)
		box.custom_minimum_size.x = w
		box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 10)
		box.add_child(h)
		var ic := Control.new()
		ic.custom_minimum_size = Vector2(44, 44)
		ic.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var k := str(c.c)
		ic.draw.connect(func(): _coin_glyph(ic, k, Vector2(22, 22), 17.0, col if not dim else col.darkened(0.6)))
		h.add_child(ic)
		var v := VBoxContainer.new()
		v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		v.add_theme_constant_override("separation", 1)
		h.add_child(v)
		var top := HFlowContainer.new()
		top.add_theme_constant_override("h_separation", 8)
		var vt: String = page._nums(str(c.v))
		var cut := vt.find(" (")   # "4 (Thorn Troll 1, Rust Knight 2, ...)": the number big, the list wrapped under it
		top.add_child(_label(vt.left(cut) if cut > 0 else vt, Gothic.BONE if not dim else Gothic.DIM, 22, Gothic.heading_font(), false))
		var nm := _label(str(c.name), Gothic.DIM, 14, Gothic.body_font(), false)
		nm.size_flags_vertical = Control.SIZE_SHRINK_END
		top.add_child(nm)
		v.add_child(top)
		if cut > 0:
			v.add_child(_label(vt.substr(cut + 1), Gothic.DIM, 12, Gothic.body_font(), true))
		if c.get("held", false) or c.get("off", false):
			v.add_child(_flow_line("▲", Color("9fc47a"), c.get("src", [])))
			v.add_child(_flow_line("▼", Gothic.BLOOD.lightened(0.25), c.get("sink", [])))
		else:
			var src: Array = c.get("src", [])
			v.add_child(_label(str(L.get("none", "Not met yet")) + ": " + (str(src[0]) if not src.is_empty() else ""), Gothic.DIM, 13, Gothic.body_font(), true))
		g.add_child(box)
	return g


func _flow_line(mark: String, col: Color, items: Array) -> Control:   # a sign, then the ways in (or out), each a small chip
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 5)
	f.add_theme_constant_override("v_separation", 3)
	f.add_child(_label(mark, col, 12, Gothic.body_font(), false))
	for it in items:
		var chip := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(col.r, col.g, col.b, 0.10)
		sb.set_corner_radius_all(3)
		sb.content_margin_left = 5
		sb.content_margin_right = 5
		chip.add_theme_stylebox_override("panel", sb)
		chip.add_child(_label(str(it), Gothic.BONE.darkened(0.15), 12, Gothic.body_font(), false))
		f.add_child(chip)
	return f


func _coin_glyph(ci: CanvasItem, k: String, c: Vector2, r: float, col: Color) -> void:   # a currency's look
	if k == "gold" or k == "tok" or k == "seal":   # a coin; a token is struck with a skull, a seal with a ring
		ci.draw_circle(c, r, col.darkened(0.25))
		ci.draw_arc(c, r, 0, TAU, 32, col.lightened(0.2), 2.0)
		ci.draw_arc(c, r * 0.62, 0, TAU, 24, col.darkened(0.45), 1.5)
		if k == "tok":
			ci.draw_circle(c + Vector2(0, -0.1) * r, r * 0.32, Gothic.BONE)
			ci.draw_circle(c + Vector2(-0.12, -0.12) * r, r * 0.08, Color.BLACK)
			ci.draw_circle(c + Vector2(0.12, -0.12) * r, r * 0.08, Color.BLACK)
	elif k == "dust" or k == "salt":   # a small heap
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-1, 0.7) * r, c + Vector2(-0.4, -0.2) * r, c + Vector2(0, -0.45) * r, c + Vector2(0.45, -0.15) * r, c + Vector2(1, 0.7) * r]), col)
		for i in 4:
			ci.draw_circle(c + Vector2(-0.5 + i * 0.33, 0.3 - (i % 2) * 0.3) * r, r * 0.08, col.darkened(0.35))
	elif k == "shards" or k == "abyss":   # a crystal
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -1) * r, c + Vector2(0.5, -0.2) * r, c + Vector2(0.3, 0.9) * r, c + Vector2(-0.3, 0.9) * r, c + Vector2(-0.5, -0.2) * r]), col)
		ci.draw_line(c + Vector2(0, -1) * r, c + Vector2(0, 0.9) * r, col.lightened(0.3), 1.5)
	elif k == "ess" or k == "spirits":   # an orb, a wisp
		ci.draw_circle(c, r * 0.7, col.darkened(0.3))
		ci.draw_circle(c + Vector2(-0.2, -0.2) * r, r * 0.3, col.lightened(0.3))
		if k == "spirits":
			ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0.3, 0.5) * r, c + Vector2(0.9, 1) * r, c + Vector2(0.6, 0.3) * r]), col.darkened(0.3))
	elif k == "rp":   # an open book
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-1, -0.6) * r, c + Vector2(0, -0.4) * r, c + Vector2(0, 0.8) * r, c + Vector2(-1, 0.6) * r]), col.darkened(0.2))
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(1, -0.6) * r, c + Vector2(0, -0.4) * r, c + Vector2(0, 0.8) * r, c + Vector2(1, 0.6) * r]), col)
	elif k == "parts":   # crossed bones
		ci.draw_line(c + Vector2(-0.8, -0.8) * r, c + Vector2(0.8, 0.8) * r, col, 3.0)
		ci.draw_line(c + Vector2(0.8, -0.8) * r, c + Vector2(-0.8, 0.8) * r, col, 3.0)
		for p in [Vector2(-0.8, -0.8), Vector2(0.8, 0.8), Vector2(0.8, -0.8), Vector2(-0.8, 0.8)]:
			ci.draw_circle(c + p * r, r * 0.16, col)
	elif k == "ore":   # a lump of rock
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.9, 0.3) * r, c + Vector2(-0.5, -0.6) * r, c + Vector2(0.3, -0.8) * r, c + Vector2(0.9, -0.1) * r, c + Vector2(0.6, 0.7) * r, c + Vector2(-0.4, 0.8) * r]), col)
		ci.draw_circle(c + Vector2(0.1, -0.1) * r, r * 0.15, Gothic.GOLD)
	else:
		ci.draw_circle(c, r * 0.6, col)


func _scar(d: Dictionary, _width: float) -> Control:   # a scar: its marks, its name and where from, the bane and the boon
	var L: Dictionary = d.get("l", {})
	var rit := bool(d.get("rit", false))
	var box := _card_box(Gothic.GOLD.darkened(0.3) if rit else Gothic.BLOOD.darkened(0.3), 3)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	box.add_child(h)
	var mk := Control.new()
	mk.custom_minimum_size = Vector2(46, 46)
	mk.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	mk.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var deep := bool(d.get("deep", false))
	mk.draw.connect(func():
		var c := Vector2(23, 23)
		mk.draw_circle(c, 21, Color("120d0b"))
		mk.draw_arc(c, 21, 0, TAU, 40, Gothic.GOLD if rit else Gothic.BLOOD.darkened(0.2), 2.0)
		var n := 4 if deep else 3
		for i in n:   # claw marks
			var x := -9.0 + i * 18.0 / (n - 1)
			mk.draw_line(c + Vector2(x - 5, -11), c + Vector2(x + 5, 11), Gothic.BLOOD.lightened(0.15), 3.0 if deep else 2.5))
	h.add_child(mk)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 2)
	h.add_child(v)
	var top := HFlowContainer.new()
	top.add_theme_constant_override("h_separation", 8)
	top.add_child(_label(str(d.get("name", "")), Gothic.BONE, 18, Gothic.heading_font(), false))
	for t in [["av", Color("9fc47a")], ["rit", Gothic.GOLD], ["deep", Gothic.DIM]]:
		if d.get(t[0], false) and not (t[0] == "deep" and rit):
			var tl := _label(str(L.get(t[0], t[0])), t[1], 13, Gothic.body_font(), false)
			tl.size_flags_vertical = Control.SIZE_SHRINK_END
			top.add_child(tl)
	v.add_child(top)
	v.add_child(_label(str(d.get("from", "")), Gothic.DIM, 13, Gothic.body_font(), true))
	for t in [["bane", "▼", Gothic.BLOOD.lightened(0.3)], ["boon", "▲", Color("9fc47a")]]:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
		var mark := _label(t[1], t[2], 13, Gothic.body_font(), false)
		mark.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(mark)
		var tx := _label(str(d.get(t[0], "")), t[2], 14, Gothic.body_font(), true)
		tx.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(tx)
		v.add_child(row)
	var acts: Array = d.get("acts", [])
	if not acts.is_empty():
		var a := HFlowContainer.new()
		a.alignment = FlowContainer.ALIGNMENT_END
		a.add_theme_constant_override("h_separation", 6)
		for b in acts:
			a.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": false}))
		v.add_child(a)
	return box



# ------------------------------------------------------------------ the War table's choices (R60 B)
func _picks(d: Dictionary, _width: float) -> Control:   # choice buttons as picture tiles; the chosen one is lit in gold
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 6)
	f.add_theme_constant_override("v_separation", 6)
	var faces := str(d.get("kind", "")) in ["rcmd", "rsq", "hunt", "pitf", "crpost", "crfree", "hfb"]
	for t in d.get("tiles", []):
		var on := bool(t.get("on", true))
		var sel := bool(t.get("sel", false))
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.disabled = not on
		b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")) if str(t.get("tip", "")) != "" else str(t.get("label", "")))
		var tall := str(d.get("kind", "")) in ["crtrap", "crtype", "wsslot", "pitrr"]
		b.custom_minimum_size = Vector2(96 if faces else 124, (108 if t.has("sub") else 92) if faces else (84 if tall else 64))
		if str(d.get("kind", "")) == "hunt":   # B1: a hunt is a face and a name
			b.custom_minimum_size = Vector2(88, 66)
		elif str(d.get("kind", "")) == "rtgt":   # every gate in one row
			b.custom_minimum_size = Vector2(102, 72)
		var edge := Gothic.GOLD if sel else Color("3a342c")
		for st in ["normal", "hover", "pressed", "disabled", "focus"]:
			var sb := StyleBoxFlat.new()
			sb.bg_color = Color(0.16, 0.12, 0.08, 0.95) if sel else (Color(0.13, 0.1, 0.08, 0.95) if st == "hover" else Color(0.07, 0.055, 0.045, 0.95))
			sb.border_color = edge.lightened(0.3) if st == "hover" else edge
			sb.set_border_width_all(2)
			sb.set_corner_radius_all(4)
			b.add_theme_stylebox_override(st, sb)
		b.pressed.connect(func(): main._press(str(t.a), t.get("k")))
		main.tag_ak(b, t.a, t.get("k"))
		var v := VBoxContainer.new()
		v.set_anchors_preset(Control.PRESET_FULL_RECT)
		v.offset_left = 4
		v.offset_right = -4
		v.offset_top = 5
		v.add_theme_constant_override("separation", 2)
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(v)
		if t.get("ic") is Dictionary and not t.ic.is_empty():
			var fr: Control = main._pic_frame(t.ic, 40)
			fr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
			if not on:
				fr.modulate = Color(0.5, 0.5, 0.5)
			v.add_child(fr)
		elif t.has("rank"):
			var rl := _label(str(t.rank), _rank_col(int(t.get("ri", 0))), 20, Gothic.heading_font(), false)
			rl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			rl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(rl)
		elif str(t.get("g", "")).begins_with("room:") or str(t.get("g", "")).begins_with("trap:"):   # a crypt room's or trap's sign
			var cg := Control.new()
			cg.custom_minimum_size = Vector2(30, 28)
			cg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			cg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var ck := str(t.g)
			cg.draw.connect(func(): _crypt_glyph(cg, ck, Vector2(15, 14), 11.0, (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)))
			v.add_child(cg)
		elif str(t.get("g", "")).begins_with("gear:") or str(t.get("g", "")).begins_with("st:"):   # a gear slot or a bonus line
			var hg := Control.new()
			hg.custom_minimum_size = Vector2(30, 28)
			hg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			hg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var hk := str(t.g)
			hg.draw.connect(func(): _hf_glyph(hg, hk, Vector2(15, 14), 11.0, sel, on))
			v.add_child(hg)
		elif str(t.get("g", "")).begins_with("slot:"):   # an empty workbench slot's sign
			var wg := Control.new()
			wg.custom_minimum_size = Vector2(30, 28)
			wg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			wg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var wk := str(t.g).substr(5)
			wg.draw.connect(func(): _ws_glyph(wg, wk, Vector2(15, 14), 11.0, (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)))
			v.add_child(wg)
		elif str(t.get("g", "")).begins_with("tac:"):   # a Pit order's sign
			var tg := Control.new()
			tg.custom_minimum_size = Vector2(28, 26)
			tg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			tg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var tk: String = {"focus": "spear", "guard": "guard", "mend": "mend", "fury": "frenzy"}.get(str(t.g).substr(4), "sgn")
			tg.draw.connect(func(): _cb_glyph(tg, tk, Vector2(14, 13), 10.0, (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)))
			v.add_child(tg)
		elif t.has("g"):   # a task's sign
			var gl := Control.new()
			gl.custom_minimum_size = Vector2(28, 26)
			gl.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			gl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var gk: String = {"climb": "tower", "hold": "siege", "tend": "traits", "crypt": "slain", "pit": "hit", "rest": "souls", "study": "rewrite"}.get(str(t.g), "dot")
			gl.draw.connect(func(): _rec_glyph(gl, gk, Vector2(14, 13), 10.0, (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)))
			v.add_child(gl)
		# R103: "Farm: Hollow Cathedral · 95%" ran out of its tile: the name on top, what follows a " · " small under it,
		# and the tile as tall as its words
		var parts := str(t.get("label", "")).split(" · ")
		var main_t := parts[0]
		var rest := " · ".join(parts.slice(1))
		if t.has("rank") and main_t.contains(": "):   # "Farm: Rat Warren": the gate's name big, what to do there small
			var verb := main_t.get_slice(": ", 0)
			main_t = main_t.substr(verb.length() + 2)
			rest = verb if rest == "" else verb + " · " + rest
		if main_t.ends_with(")") and main_t.contains(" ("):   # "Rat Warren (Hard)": the mode goes small under the name
			var cut := main_t.rfind(" (")
			var mode := str(main.T(main_t.substr(cut + 2, main_t.length() - cut - 3)))   # its own word now, so translated alone
			main_t = main_t.substr(0, cut)
			rest = mode if rest == "" else mode + " · " + rest
		var lab := _label(main_t, (Gothic.GOLD if sel else Gothic.BONE) if on else Gothic.DIM, 13, Gothic.body_font(), true)
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		lab.max_lines_visible = 3 if tall else 2
		lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		v.add_child(lab)
		var bf := Gothic.body_font()
		var top := 40.0 if (t.get("ic") is Dictionary and not t.ic.is_empty()) else (24.0 if t.has("rank") else (28.0 if t.has("g") else 0.0))
		var lines := 1.0
		if bf:
			lines = minf(lab.max_lines_visible, ceilf(bf.get_string_size(main_t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x / (b.custom_minimum_size.x - 14.0)))
		var need := 7.0 + top + 2.0 + lines * 17.0 + (15.0 if rest != "" else 0.0) + (15.0 if str(t.get("sub", "")) != "" else 0.0) + 6.0
		b.custom_minimum_size.y = maxf(b.custom_minimum_size.y, need)
		if rest != "":
			var rl2 := _label(rest, (Gothic.GOLD.darkened(0.2) if sel else Gothic.DIM) if on else Gothic.DIM.darkened(0.3), 11, bf, false)
			rl2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			rl2.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			rl2.clip_text = true
			if bf and bf.get_string_size(rl2.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x > b.custom_minimum_size.x - 12.0:   # "Vanguard · Lv 48 · Reserve": a second small line, not a cut word
				rl2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				rl2.max_lines_visible = 2
				rl2.custom_minimum_size.y = 30.0
				b.custom_minimum_size.y += 15.0
			rl2.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(rl2)
		if str(t.get("sub", "")) != "":
			var sl := _label(str(t.sub), Gothic.BLOOD.lightened(0.3) if on else Gothic.DIM, 11, Gothic.body_font(), false)
			sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(sl)
		f.add_child(b)
	return f



# ------------------------------------------------------------------ Brewing (R60 C)
const BREW_COL := {"oil": Color("c9a24a"), "inc": Color("b48ad0"), "charm": Color("dccfb4"), "banner": Color("b2342a"), "draught": Color("8fd08a")}

func _brews(d: Dictionary, width: float) -> Control:   # a kind's recipes: a vessel, the stock as pips, the effect, the need, the button
	var cols := 2 if width >= 640 else 1
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var w := (width - 8 * (cols - 1)) / cols
	var kind := str(d.get("kind", ""))
	var col: Color = BREW_COL.get(kind, Gothic.BONE)
	for r in d.get("recs", []):
		var have := int(r.get("n", 0))
		var box := _card_box(col.darkened(0.5) if have > 0 else Color("2a2520"), 3)
		box.custom_minimum_size.x = w
		box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 10)
		box.add_child(h)
		var ic := Control.new()
		ic.custom_minimum_size = Vector2(40, 48)
		ic.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ic.draw.connect(func(): _vessel(ic, kind, Vector2(20, 24), 16.0, col))
		h.add_child(ic)
		var v := VBoxContainer.new()
		v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		v.add_theme_constant_override("separation", 2)
		h.add_child(v)
		var top := HBoxContainer.new()
		top.add_theme_constant_override("separation", 8)
		var nm := _label(str(r.get("name", "")), Gothic.BONE, 16, Gothic.heading_font(), false)
		nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		top.add_child(nm)
		top.add_child(_pips(have, int(r.get("cap", 0)), col, 12.0))
		v.add_child(top)
		v.add_child(_label(str(r.get("desc", "")), Gothic.BONE.darkened(0.2), 13, Gothic.body_font(), true))
		v.add_child(_label(str(r.get("needs", "")), Gothic.DIM, 12, Gothic.body_font(), true))
		var acts: Array = r.get("acts", [])
		if not acts.is_empty():
			var a := HFlowContainer.new()
			a.alignment = FlowContainer.ALIGNMENT_END
			for b in acts:
				a.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": true}))
			v.add_child(a)
		g.add_child(box)
	return g


func _vessel(ci: CanvasItem, kind: String, c: Vector2, r: float, col: Color) -> void:   # what a kind of brew comes in
	if kind == "oil":   # a phial with a drop
		ci.draw_rect(Rect2(c + Vector2(-0.18, -1.1) * r, Vector2(0.36, 0.5) * r), Gothic.DIM)
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.35, -0.6) * r, c + Vector2(0.35, -0.6) * r, c + Vector2(0.6, 0.9) * r, c + Vector2(-0.6, 0.9) * r]), col.darkened(0.2))
		ci.draw_circle(c + Vector2(0, 0.35) * r, r * 0.15, col.lightened(0.3))
	elif kind == "inc":   # a censer and its smoke
		ci.draw_arc(c + Vector2(0, 0.3) * r, r * 0.6, 0, PI, 16, col, 3.0)
		ci.draw_line(c + Vector2(-0.6, 0.3) * r, c + Vector2(0.6, 0.3) * r, col, 2.0)
		for i in 3:
			ci.draw_arc(c + Vector2(-0.3 + i * 0.3, -0.3) * r, r * 0.2, PI * 0.5, PI * 1.5, 8, Gothic.DIM, 1.5)
	elif kind == "charm":   # a bone on a cord
		ci.draw_line(c + Vector2(0, -1) * r, c + Vector2(0, -0.4) * r, Gothic.DIM, 1.5)
		ci.draw_line(c + Vector2(0, -0.4) * r, c + Vector2(0, 0.7) * r, col, 4.0)
		ci.draw_circle(c + Vector2(-0.15, -0.4) * r, r * 0.17, col)
		ci.draw_circle(c + Vector2(0.15, -0.4) * r, r * 0.17, col)
		ci.draw_circle(c + Vector2(-0.15, 0.75) * r, r * 0.17, col)
		ci.draw_circle(c + Vector2(0.15, 0.75) * r, r * 0.17, col)
	elif kind == "banner":   # a war banner
		ci.draw_line(c + Vector2(-0.6, -1.1) * r, c + Vector2(-0.6, 1.1) * r, Gothic.DIM, 2.0)
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.6, -1) * r, c + Vector2(0.7, -1) * r, c + Vector2(0.7, 0.3) * r, c + Vector2(0.05, 0) * r, c + Vector2(-0.6, 0.3) * r]), col)
	else:   # a round bottle
		ci.draw_rect(Rect2(c + Vector2(-0.2, -1.05) * r, Vector2(0.4, 0.55) * r), Gothic.DIM)
		ci.draw_circle(c + Vector2(0, 0.25) * r, r * 0.7, Color("201a15"))
		ci.draw_circle(c + Vector2(0, 0.33) * r, r * 0.56, col)


# ------------------------------------------------------------------ The Bone Pit (R61 A)
const PIT_COL := [Color("a8703c"), Color("8a8f96"), Color("c9ccd2"), Color("d8b24a"), Color("e8e0c8")]

func _pitc(d: Dictionary, width: float) -> Control:   # Pit champions: the token shop's bodies, or the exhibition face to face
	var cards: Array = d.get("cards", [])
	if str(d.get("kind", "")) == "vs" and cards.size() == 2:
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 8)
		var cw := (width - 80 - 16) / 2.0
		h.add_child(_pit_card(cards[0], cw))
		var mid := Control.new()
		mid.custom_minimum_size = Vector2(80, 120)
		mid.size_flags_vertical = Control.SIZE_EXPAND_FILL
		var p := float(d.get("odds", 0.5))
		mid.draw.connect(func():
			var c := Vector2(40, mid.size.y * 0.42)
			mid.draw_string(Gothic.heading_font(), c + Vector2(-40, 8), "VS", HORIZONTAL_ALIGNMENT_CENTER, 80, 26, Gothic.BLOOD.lightened(0.2))
			var y := c.y + 26
			var a := Color("c9a227")
			var b := Color("7a2a24")
			mid.draw_rect(Rect2(6, y, 68 * p, 8), a)
			mid.draw_rect(Rect2(6 + 68 * p, y, 68 * (1.0 - p), 8), b)
			mid.draw_rect(Rect2(6, y, 68, 8), Gothic.DIM, false, 1.0)
			mid.draw_string(Gothic.body_font(), Vector2(2, y + 24), str(roundi(p * 100)) + "%", HORIZONTAL_ALIGNMENT_LEFT, 38, 13, a.lightened(0.2))
			mid.draw_string(Gothic.body_font(), Vector2(40, y + 24), str(roundi((1.0 - p) * 100)) + "%", HORIZONTAL_ALIGNMENT_RIGHT, 38, 13, b.lightened(0.4)))
		h.add_child(mid)
		h.add_child(_pit_card(cards[1], cw))
		return h
	var cols := 2 if width >= 640 and cards.size() > 1 else 1
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var w := (width - 8 * (cols - 1)) / cols
	for c in cards:
		g.add_child(_pit_card(c, w))
	return g


func _pit_card(c: Dictionary, w: float) -> Control:   # one champion: rank shield, name, level, the team's faces, its buttons
	var ri := clampi(int(c.get("ri", 0)), 0, PIT_COL.size() - 1)
	var col: Color = PIT_COL[ri]
	var box := _card_box(col.darkened(0.45), 3)
	box.custom_minimum_size.x = w
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	box.add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	var sh := Control.new()   # the ladder rung's shield, the champion's level on it
	sh.custom_minimum_size = Vector2(34, 40)
	sh.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	sh.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var lv := str(int(c.get("lvl", 0)))
	sh.draw.connect(func():
		var o := Vector2(17, 20)
		var pts := PackedVector2Array()
		for q in [Vector2(0, -19), Vector2(15, -14), Vector2(13, 6), Vector2(0, 19), Vector2(-13, 6), Vector2(-15, -14)]:
			pts.append(o + q)
		sh.draw_colored_polygon(pts, col.darkened(0.55))
		pts.append(pts[0])
		sh.draw_polyline(pts, col, 2.0)
		if ri == PIT_COL.size() - 1:   # the Bone King's crown
			sh.draw_colored_polygon(PackedVector2Array([o + Vector2(-9, -12), o + Vector2(-5, -6), o + Vector2(0, -13), o + Vector2(5, -6), o + Vector2(9, -12), o + Vector2(8, -4), o + Vector2(-8, -4)]), col)
		sh.draw_string(Gothic.heading_font(), o + Vector2(-17, 7), lv, HORIZONTAL_ALIGNMENT_CENTER, 34, 14, Gothic.BONE))
	top.add_child(sh)
	var nv := VBoxContainer.new()
	nv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nv.add_theme_constant_override("separation", 0)
	nv.add_child(_label(str(c.get("name", "")), Gothic.BONE, 16, Gothic.heading_font(), true))
	nv.add_child(_label(str(c.get("rank", "")), col, 13, Gothic.body_font(), false))
	top.add_child(nv)
	v.add_child(top)
	var team := HFlowContainer.new()
	team.custom_minimum_size.x = w - 40
	team.add_theme_constant_override("h_separation", 8)
	for f in c.get("team", []):
		var fv := VBoxContainer.new()
		fv.add_theme_constant_override("separation", 1)
		fv.custom_minimum_size.x = 96 if f.has("stat") else 72
		var fr: Control = main._pic_frame(f.get("ic", {}), 44)
		fr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		fv.add_child(fr)
		var kl := _label(str(f.get("kind", "")), Gothic.BONE.darkened(0.15), 11, Gothic.body_font(), true)
		kl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		kl.custom_minimum_size.x = 72
		fv.add_child(kl)
		if str(f.get("stat", "")) != "":
			var sl := _label(str(f.stat), Gothic.DIM, 11, Gothic.body_font(), true)
			sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			sl.custom_minimum_size.x = 96
			fv.add_child(sl)
		if str(f.get("tr", "")) != "":
			var tl := _label(str(f.tr), Gothic.BLOOD.lightened(0.35), 11, Gothic.body_font(), true)
			tl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			tl.custom_minimum_size.x = 72
			fv.add_child(tl)
		team.add_child(fv)
	v.add_child(team)
	var acts: Array = c.get("acts", [])
	if not acts.is_empty():
		var a := HFlowContainer.new()
		a.custom_minimum_size.x = w - 40
		a.alignment = FlowContainer.ALIGNMENT_END
		a.add_theme_constant_override("h_separation", 6)
		for b in acts:
			var bt := _btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": b.a != "pscut"})
			if str(b.a) == "pitex":   # a bet's long label wraps inside its card
				bt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				bt.custom_minimum_size.x = w - 40
			a.add_child(bt)
		v.add_child(a)
	return box


# ------------------------------------------------------------------ The Temple (R61 B)
const GOD_COL := {"fire": Color("e0a040"), "frost": Color("8cc4e8"), "phys": Color("b89a78"), "rot": Color("8fb04a"), "shad": Color("a07ad0")}

func _god(d: Dictionary, width: float) -> Control:   # a god: sigil, name, rank pips and devotion, boons as a ladder, vow and deeds, the oath
	var col: Color = GOD_COL.get(str(d.get("type", "")), Gothic.BONE)
	var sworn := float(d.get("pc", -1.0)) >= 0.0
	var box := _card_box(col.darkened(0.35) if sworn else Color("3a342c"), 4)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	var sg := Control.new()   # the god's sigil on a round altar stone
	sg.custom_minimum_size = Vector2(72, 72)
	sg.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	sg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sig := str(d.get("sig", ""))
	sg.draw.connect(func():
		var c := Vector2(36, 36)
		sg.draw_circle(c, 34, Color(0.05, 0.04, 0.035))
		sg.draw_arc(c, 34, 0, TAU, 48, col.darkened(0.2) if sworn else Gothic.DIM.darkened(0.3), 2.0)
		sg.draw_arc(c, 30, 0, TAU, 48, col.darkened(0.6), 1.0)
		_god_sigil(sg, sig, c, 20.0, col if sworn else col.darkened(0.35)))
	h.add_child(sg)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	h.add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	var nm := _label(str(d.get("name", "")), col.lerp(Gothic.BONE, 0.4) if sworn else Gothic.BONE, 19, Gothic.heading_font(), false)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(nm)
	if sworn:
		top.add_child(_pips(int(d.get("rank", 0)), int(d.get("ranks", 5)), col, 14.0))
	v.add_child(top)
	if sworn:   # devotion toward the next rank
		var bar := Control.new()
		bar.custom_minimum_size = Vector2(0, 8)
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var pc := clampf(float(d.get("pc", 0.0)) / 100.0, 0.0, 1.0)
		bar.draw.connect(func():
			bar.draw_rect(Rect2(0, 1, bar.size.x, 6), Color(0.08, 0.06, 0.05))
			bar.draw_rect(Rect2(0, 1, bar.size.x * pc, 6), col.darkened(0.15))
			bar.draw_rect(Rect2(0, 1, bar.size.x, 6), col.darkened(0.55), false, 1.0))
		v.add_child(bar)
	var tw := maxf(200.0, width - 72.0 - 12.0 - 40.0)
	var tb := VBoxContainer.new()
	tb.add_theme_constant_override("separation", 2)
	v.add_child(tb)
	page.render(tb, d.get("top", []), tw)
	var boons: Array = d.get("boons", [])
	if not boons.is_empty():   # the boons, a rung each, lit up to the rank
		var lad := VBoxContainer.new()
		lad.add_theme_constant_override("separation", 1)
		for i in boons.size():
			var bn: Dictionary = boons[i]
			var on := bool(bn.get("on", false))
			var r := HBoxContainer.new()
			r.add_theme_constant_override("separation", 8)
			var mk := Control.new()
			mk.custom_minimum_size = Vector2(22, 20)
			mk.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var n := i + 1
			mk.draw.connect(func():
				var c := Vector2(11, 10)
				var pts := PackedVector2Array([c + Vector2(0, -8), c + Vector2(8, 0), c + Vector2(0, 8), c + Vector2(-8, 0)])
				mk.draw_colored_polygon(pts, col.darkened(0.2) if on else Color(0.1, 0.08, 0.07))
				pts.append(pts[0])
				mk.draw_polyline(pts, col if on else Gothic.DIM.darkened(0.3), 1.5)
				mk.draw_string(Gothic.heading_font(), c + Vector2(-11, 4), str(n), HORIZONTAL_ALIGNMENT_CENTER, 22, 11, Color(0.08, 0.06, 0.05) if on else Gothic.DIM))
			r.add_child(mk)
			var bl := _label(str(bn.get("t", "")), col.lerp(Gothic.BONE, 0.55) if on else Gothic.DIM.darkened(0.1), 13, Gothic.body_font(), true)
			bl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			r.add_child(bl)
			lad.add_child(r)
		v.add_child(lad)
	var rb := VBoxContainer.new()
	rb.add_theme_constant_override("separation", 2)
	v.add_child(rb)
	page.render(rb, d.get("rest", []), tw)
	var acts: Array = d.get("acts", [])
	if not acts.is_empty():
		var a := HBoxContainer.new()
		a.alignment = BoxContainer.ALIGNMENT_END
		for b in acts:
			a.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": str(b.a) == "swear"}))
		v.add_child(a)
	return box


func _god_sigil(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:   # each god's sign
	if g == "sun":   # Morrow: the last light, a sun with rays
		ci.draw_circle(c, r * 0.42, col)
		for i in 12:
			var a := TAU * i / 12.0
			ci.draw_line(c + Vector2(cos(a), sin(a)) * r * 0.58, c + Vector2(cos(a), sin(a)) * r * (0.95 if i % 2 == 0 else 0.78), col, 2.5)
	elif g == "snow":   # a six-armed frost star
		for i in 6:
			var a := TAU * i / 6.0 - PI / 2
			var e := c + Vector2(cos(a), sin(a)) * r
			ci.draw_line(c, e, col, 2.5)
			var m := c + Vector2(cos(a), sin(a)) * r * 0.6
			for s in [-1.0, 1.0]:
				var b: float = a + s * 0.7
				ci.draw_line(m, m + Vector2(cos(b), sin(b)) * r * 0.28, col, 2.0)
		ci.draw_circle(c, r * 0.14, col)
	elif g == "horns":   # a horned skull
		ci.draw_circle(c + Vector2(0, r * 0.15), r * 0.42, col)
		ci.draw_rect(Rect2(c + Vector2(-0.25, 0.45) * r, Vector2(0.5, 0.3) * r), col)
		ci.draw_circle(c + Vector2(-0.17, 0.12) * r, r * 0.11, Color(0.05, 0.04, 0.035))
		ci.draw_circle(c + Vector2(0.17, 0.12) * r, r * 0.11, Color(0.05, 0.04, 0.035))
		for s in [-1.0, 1.0]:
			var pts := PackedVector2Array()
			for i in 9:
				var t := i / 8.0
				pts.append(c + Vector2(s * (0.3 + t * 0.6), -0.1 - sin(t * PI * 0.9) * 0.75) * r)
			ci.draw_polyline(pts, col, 3.0)
	elif g == "wheat":   # a sheaf: a stalk with grains
		ci.draw_line(c + Vector2(0, 1) * r, c + Vector2(0, -0.9) * r, col, 2.5)
		for i in 4:
			var y := -0.75 + i * 0.35
			for s in [-1.0, 1.0]:
				var e: Vector2 = c + Vector2(s * 0.32, y) * r
				ci.draw_line(c + Vector2(0, y + 0.22) * r, e, col, 2.0)
				ci.draw_circle(e, r * 0.12, col)
		ci.draw_circle(c + Vector2(0, -0.95) * r, r * 0.12, col)
	elif g == "mouth":   # the Choir: an open singing mouth
		var up := PackedVector2Array()
		var lo := PackedVector2Array()
		for i in 17:
			var t := -1.0 + i / 8.0
			up.append(c + Vector2(t * 0.9, -0.15 - (1.0 - t * t) * 0.35) * r)
			lo.append(c + Vector2(t * 0.9, 0.1 + (1.0 - t * t) * 0.55) * r)
		var poly := up.duplicate()
		var rl := lo.duplicate()
		rl.reverse()
		poly.append_array(rl)
		ci.draw_colored_polygon(poly, col.darkened(0.55))
		ci.draw_polyline(up, col, 3.0)
		ci.draw_polyline(lo, col, 3.0)
		for i in 5:   # teeth
			var x := -0.5 + i * 0.25
			ci.draw_rect(Rect2(c + Vector2(x - 0.07, -0.2) * r, Vector2(0.14, 0.2) * r), col)
	else:
		ci.draw_circle(c, r * 0.5, col)


# ------------------------------------------------------------------ The crypt (R62 A)
func _crplan(d: Dictionary, _width: float) -> Control:   # the crypt from the stair down to the treasure: chambers joined by a passage
	var rooms: Array = d.get("rooms", [])
	var pmax := int(d.get("pmax", 3))
	var tmax := int(d.get("tmax", 2))
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 0)
	f.add_theme_constant_override("v_separation", 8)
	for i in rooms.size():
		var r: Dictionary = rooms[i]
		if i > 0:   # the passage between two rooms
			var pa := Control.new()
			pa.custom_minimum_size = Vector2(26, 116)
			pa.mouse_filter = Control.MOUSE_FILTER_IGNORE
			pa.draw.connect(func():
				var y := 50.0
				pa.draw_rect(Rect2(0, y - 6, 26, 12), Color(0.09, 0.07, 0.06))
				pa.draw_line(Vector2(0, y - 6), Vector2(26, y - 6), Gothic.DIM.darkened(0.4), 1.0)
				pa.draw_line(Vector2(0, y + 6), Vector2(26, y + 6), Gothic.DIM.darkened(0.4), 1.0)
				pa.draw_colored_polygon(PackedVector2Array([Vector2(9, y - 4), Vector2(17, y), Vector2(9, y + 4)]), Gothic.DIM))
			f.add_child(pa)
		var sel := bool(r.get("sel", false))
		var t := str(r.get("t", ""))
		var gold := t == "treasure"
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(128, 116)
		var bd: Dictionary = r.get("b", {})
		b.tooltip_text = Gothic.wrap_tip(str(bd.get("tip", "")))
		for st in ["normal", "hover", "pressed", "disabled", "focus"]:
			var sb := StyleBoxFlat.new()
			sb.bg_color = Color(0.13, 0.1, 0.07) if sel else (Color(0.1, 0.08, 0.07) if st == "hover" else Color(0.06, 0.05, 0.04))
			sb.border_color = Gothic.GOLD if sel else (Color("6a5a3a") if gold else Color("3a342c"))
			sb.set_border_width_all(2)
			sb.set_corner_radius_all(2)
			b.add_theme_stylebox_override(st, sb)
		if not bd.is_empty():
			b.pressed.connect(func(): main._press(str(bd.a), bd.get("k")))
			main.tag_ak(b, bd.a, bd.get("k"))
		var np := int(r.get("posts", 0))
		var nt := int(r.get("traps", 0))
		var nm := str(i + 1) + ". " + str(r.get("name", ""))
		b.draw.connect(func():
			var c := Vector2(64, 34)
			var gc: Color = Gothic.GOLD if sel else (Color("c9a227") if gold else Gothic.BONE.darkened(0.15))
			b.draw_rect(Rect2(c - Vector2(26, 20), Vector2(52, 40)), Color(0.03, 0.025, 0.02))   # the chamber's floor
			b.draw_rect(Rect2(c - Vector2(26, 20), Vector2(52, 40)), gc.darkened(0.5), false, 1.0)
			_crypt_glyph(b, "room:" + t, c, 13.0, gc)
			b.draw_string(Gothic.body_font(), Vector2(4, 74), nm, HORIZONTAL_ALIGNMENT_CENTER, 120, 12, gc)
			for k in pmax:   # posts: small skulls, lit when someone stands there
				var p := Vector2(64 - (pmax - 1) * 9 + k * 18, 90)
				b.draw_circle(p, 5, Gothic.BONE if k < np else Color(0.15, 0.13, 0.11))
				if k < np:
					b.draw_circle(p + Vector2(-2, -0.5), 1.3, Color(0.05, 0.04, 0.03))
					b.draw_circle(p + Vector2(2, -0.5), 1.3, Color(0.05, 0.04, 0.03))
			for k in tmax:   # traps: spikes, red when set
				var q := Vector2(64 - (tmax - 1) * 9 + k * 18, 106)
				b.draw_colored_polygon(PackedVector2Array([q + Vector2(-6, 4), q + Vector2(-3, -5), q + Vector2(0, 4), q + Vector2(3, -5), q + Vector2(6, 4)]), Gothic.BLOOD.lightened(0.1) if k < nt else Color(0.15, 0.13, 0.11)))
		f.add_child(b)
	return f


func _crypt_glyph(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:   # crypt rooms and traps
	var k := g.get_slice(":", 1)
	if g.begins_with("trap:"):
		if k == "spikes":
			for i in 3:
				var x := (-0.6 + i * 0.6) * r
				ci.draw_colored_polygon(PackedVector2Array([c + Vector2(x - 0.25 * r, 0.8 * r), c + Vector2(x, -0.8 * r), c + Vector2(x + 0.25 * r, 0.8 * r)]), col)
			ci.draw_line(c + Vector2(-1, 0.85) * r, c + Vector2(1, 0.85) * r, col, 2.0)
		elif k == "gas":   # three rising puffs
			for i in 3:
				ci.draw_arc(c + Vector2(-0.5 + i * 0.5, 0.3 - i * 0.3) * r, r * 0.35, 0, TAU, 16, col, 2.0)
		elif k == "snare":   # a noose
			ci.draw_line(c + Vector2(0, -1) * r, c + Vector2(0, -0.1) * r, col, 2.0)
			ci.draw_arc(c + Vector2(0, 0.35) * r, r * 0.45, 0, TAU, 20, col, 2.5)
		elif k == "ceiling":   # falling stones under a beam
			ci.draw_rect(Rect2(c + Vector2(-1, -1) * r, Vector2(2, 0.35) * r), col)
			for p in [Vector2(-0.5, 0.0), Vector2(0.3, 0.3), Vector2(-0.1, 0.75)]:
				ci.draw_rect(Rect2(c + (p - Vector2(0.18, 0.18)) * r, Vector2(0.36, 0.36) * r), col)
		else:   # mirror: an oval glass on a stand
			ci.draw_arc(c + Vector2(0, -0.2) * r, r * 0.6, 0, TAU, 24, col, 2.5)
			ci.draw_line(c + Vector2(-0.25, -0.5) * r, c + Vector2(0.15, 0.0) * r, col.darkened(0.3), 2.0)
			ci.draw_line(c + Vector2(0, 0.4) * r, c + Vector2(0, 1) * r, col, 2.0)
		return
	if k == "stair":   # steps going down
		for i in 4:
			ci.draw_rect(Rect2(c + Vector2(-1 + i * 0.5, -1 + i * 0.5) * r, Vector2(2 - i * 0.5, 0.35) * r), col)
	elif k == "hall":   # an ossuary: stacked skulls
		for p in [Vector2(-0.5, 0.4), Vector2(0.5, 0.4), Vector2(0, -0.35)]:
			ci.draw_circle(c + p * r, r * 0.38, col)
			ci.draw_circle(c + (p + Vector2(-0.13, -0.02)) * r, r * 0.08, Color(0.05, 0.04, 0.03))
			ci.draw_circle(c + (p + Vector2(0.13, -0.02)) * r, r * 0.08, Color(0.05, 0.04, 0.03))
	elif k == "vault":   # an arch over water
		ci.draw_arc(c + Vector2(0, 0.2) * r, r * 0.8, PI, TAU, 16, col, 2.5)
		for i in 2:
			var y := (0.45 + i * 0.35) * r
			var pts := PackedVector2Array()
			for j in 9:
				pts.append(c + Vector2((-1 + j * 0.25) * r, y + sin(j * 1.6) * 0.1 * r))
			ci.draw_polyline(pts, col.lerp(Color("6aa0c8"), 0.5), 2.0)
	elif k == "maze":   # a squared spiral
		var pts := PackedVector2Array([c + Vector2(-0.9, -0.9) * r, c + Vector2(0.9, -0.9) * r, c + Vector2(0.9, 0.9) * r, c + Vector2(-0.6, 0.9) * r, c + Vector2(-0.6, -0.5) * r, c + Vector2(0.5, -0.5) * r, c + Vector2(0.5, 0.5) * r, c + Vector2(-0.2, 0.5) * r, c + Vector2(-0.2, -0.1) * r])
		ci.draw_polyline(pts, col, 2.0)
	elif k == "shrine":   # a candle flame between two pillars
		ci.draw_rect(Rect2(c + Vector2(-0.95, -0.6) * r, Vector2(0.3, 1.5) * r), col.darkened(0.2))
		ci.draw_rect(Rect2(c + Vector2(0.65, -0.6) * r, Vector2(0.3, 1.5) * r), col.darkened(0.2))
		ci.draw_rect(Rect2(c + Vector2(-0.15, 0.0) * r, Vector2(0.3, 0.9) * r), col)
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -0.8) * r, c + Vector2(0.2, -0.25) * r, c + Vector2(0, -0.05) * r, c + Vector2(-0.2, -0.25) * r]), Color("e0a040"))
	elif k == "works":   # a hammer over an anvil
		ci.draw_rect(Rect2(c + Vector2(-0.8, 0.3) * r, Vector2(1.6, 0.35) * r), col)
		ci.draw_rect(Rect2(c + Vector2(-0.3, 0.65) * r, Vector2(0.6, 0.35) * r), col)
		ci.draw_line(c + Vector2(-0.6, -0.9) * r, c + Vector2(0.4, 0.1) * r, col, 2.5)
		ci.draw_rect(Rect2(c + Vector2(-0.95, -1.0) * r, Vector2(0.6, 0.35) * r), col)
	elif k == "treasure":   # a chest
		ci.draw_rect(Rect2(c + Vector2(-0.9, -0.2) * r, Vector2(1.8, 1.0) * r), col.darkened(0.25))
		ci.draw_arc(c + Vector2(0, -0.2) * r, r * 0.9, PI, TAU, 16, col, 2.5)
		ci.draw_line(c + Vector2(-0.9, -0.2) * r, c + Vector2(0.9, -0.2) * r, col, 2.0)
		ci.draw_rect(Rect2(c + Vector2(-0.15, -0.3) * r, Vector2(0.3, 0.35) * r), Color(0.05, 0.04, 0.03))
	else:
		ci.draw_circle(c, r * 0.5, col)


# ------------------------------------------------------------------ The grave garden (R62 B)
func _gdn(d: Dictionary, width: float) -> Control:   # a planted body: face over its mound, the growing days, fertilisers, the raise
	var rot := bool(d.get("rot", false))
	var box := _card_box(Color("4a6a2a") if not rot else Color("4a2a20"), 3)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	var left := Control.new()   # the body's face above its grave mound, sprouts by its stage
	left.custom_minimum_size = Vector2(84, 96)
	left.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var fr: Control = main._pic_frame(d.get("ic", {}), 48)
	fr.position = Vector2(18, 0)
	fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if rot:
		fr.modulate = Color(0.7, 0.85, 0.55)
	left.add_child(fr)
	var day := float(d.get("d", 0))
	var st := int(d.get("st", 0))
	left.draw.connect(func():
		var base := Vector2(42, 82)
		var soil := Color("3a2a1c") if not rot else Color("2a3020")
		var pts := PackedVector2Array()
		for k in 17:
			var a := PI + PI * k / 16.0
			pts.append(base + Vector2(cos(a) * 38, sin(a) * 18))
		left.draw_colored_polygon(pts, soil)
		left.draw_polyline(pts, soil.lightened(0.25), 1.5)
		var n := 0 if day < 3 else (2 if st == 0 else 4)   # sprouts: none, a few at a level, more at a stage
		for k in n:
			var x := base.x - 24 + k * 16
			var tip := Vector2(x, base.y - 22 - (k % 2) * 7)
			var gc := Color("7aa040") if not rot else Color("6a6a3a")
			left.draw_line(Vector2(x, base.y - 8), tip, gc, 2.0)
			left.draw_circle(tip, 2.5, gc.lightened(0.2))
		if rot:   # rot: flies over the mound
			for q in [Vector2(20, 56), Vector2(64, 60), Vector2(48, 52)]:
				left.draw_circle(q, 1.6, Color(0.1, 0.1, 0.08)))
	h.add_child(left)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	h.add_child(v)
	var tw := maxf(200.0, width - 84.0 - 12.0 - 140.0)
	var hb := VBoxContainer.new()
	page.render(hb, d.get("head", []), tw)
	v.add_child(hb)
	var sb := VBoxContainer.new()
	page.render(sb, d.get("sub", []), tw)
	v.add_child(sb)
	var rot_at := maxf(1.0, float(d.get("rotAt", 8)))
	var tl := Control.new()   # the days: level from day 3, a stage from day 5, rot at the end
	tl.custom_minimum_size = Vector2(0, 22)
	tl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tl.draw.connect(func():
		var w := tl.size.x - 12
		var y := 8.0
		tl.draw_rect(Rect2(6, y - 3, w, 6), Color(0.07, 0.06, 0.05))
		tl.draw_rect(Rect2(6, y - 3, w * clampf(day / rot_at, 0, 1), 6), Color("6a8a30") if not rot else Color("7a3a22"))
		for m in [[3.0, "lv"], [5.0, "st"], [rot_at, "rot"]]:
			var x: float = 6 + w * clampf(float(m[0]) / rot_at, 0, 1)
			var col: Color = Gothic.BLOOD if m[1] == "rot" else Gothic.GOLD.darkened(0.2)
			tl.draw_line(Vector2(x, y - 6), Vector2(x, y + 6), col, 2.0)
			tl.draw_string(Gothic.body_font(), Vector2(x - 10, y + 16), str(int(m[0])), HORIZONTAL_ALIGNMENT_CENTER, 20, 10, col))
	v.add_child(tl)
	var ferts := HFlowContainer.new()
	ferts.custom_minimum_size.x = tw
	ferts.add_theme_constant_override("h_separation", 4)
	ferts.add_theme_constant_override("v_separation", 4)
	var raise: Dictionary = {}
	for b in d.get("acts", []):
		if str(b.a) == "gdnraise":
			raise = b
			continue
		ferts.add_child(_gdn_tile(b))
	v.add_child(ferts)
	if not raise.is_empty():
		var rb := _btn({"a": raise.a, "k": raise.get("k"), "label": raise.get("label", ""), "on": raise.get("on", true), "tip": raise.get("tip", ""), "primary": true})
		rb.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		h.add_child(rb)
	return box


func _gdn_tile(b: Dictionary) -> Button:   # a fertiliser or a graft: a small sign over a short name
	var on := bool(b.get("on", true))
	var t := Button.new()
	t.focus_mode = Control.FOCUS_NONE
	t.disabled = not on
	t.tooltip_text = Gothic.wrap_tip(str(b.get("tip", "")))
	t.custom_minimum_size = Vector2(66, 50)
	var lab := str(b.get("label", ""))
	var done := lab.ends_with("✓")
	for st in ["normal", "hover", "pressed", "disabled", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.12, 0.1, 0.07) if st == "hover" else Color(0.06, 0.05, 0.04)
		sb.border_color = Color("6a8a30") if done else Color("3a342c")
		sb.set_border_width_all(1)
		sb.set_corner_radius_all(3)
		t.add_theme_stylebox_override(st, sb)
	t.pressed.connect(func(): main._press(str(b.a), b.get("k")))
	main.tag_ak(t, b.a, b.get("k"))
	var k := J_last(str(b.get("k", "")))
	var a := str(b.a)
	var col: Color = (Color("9ac050") if done else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)
	t.draw.connect(func():
		var c := Vector2(33, 15)
		if a == "gsel" or a == "graft":   # a graft: a stitched cut
			t.draw_line(c + Vector2(-9, 6), c + Vector2(9, -6), col, 2.0)
			for q in [-5.0, 0.0, 5.0]:
				t.draw_line(c + Vector2(q - 3, q * -0.66 - 3), c + Vector2(q + 3, q * -0.66 + 3), col, 1.5)
		elif k == "meal":   # a bone
			t.draw_line(c + Vector2(-8, 0), c + Vector2(8, 0), col, 3.0)
			for e in [-8.0, 8.0]:
				t.draw_circle(c + Vector2(e, -2.5), 2.5, col)
				t.draw_circle(c + Vector2(e, 2.5), 2.5, col)
		elif k == "salt" or k == "gsalt":   # a crystal heap
			t.draw_colored_polygon(PackedVector2Array([c + Vector2(-9, 7), c + Vector2(-3, -7), c + Vector2(2, 1), c + Vector2(6, -4), c + Vector2(10, 7)]), col)
		elif k == "blood":   # a drop
			t.draw_circle(c + Vector2(0, 3), 5.5, Gothic.BLOOD if on else col)
			t.draw_colored_polygon(PackedVector2Array([c + Vector2(-5, 2), c + Vector2(0, -9), c + Vector2(5, 2)]), Gothic.BLOOD if on else col)
		elif k == "moon":   # a crescent
			t.draw_circle(c, 8, col)
			t.draw_circle(c + Vector2(4, -2), 7, Color(0.06, 0.05, 0.04))
		elif k == "ess":   # a wisp
			t.draw_circle(c + Vector2(0, 2), 5, Color("8cc4e8") if on else col)
			t.draw_colored_polygon(PackedVector2Array([c + Vector2(-4, 0), c + Vector2(0, -10), c + Vector2(4, 0)]), Color("8cc4e8") if on else col)
		else:
			t.draw_circle(c, 4, col))
	var l := _label(lab.trim_suffix("✓").strip_edges(), col, 11, Gothic.body_font(), false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	l.offset_top = 28
	l.clip_text = true
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	t.add_child(l)
	return t


func J_last(k: String) -> String:   # the last "|" piece of a button's key
	return k.get_slice("|", k.get_slice_count("|") - 1)


# ------------------------------------------------------------------ The Bone Workshop (R62 B)
func _cons(d: Dictionary, width: float) -> Control:   # a construct: its face, its name, its parts as faces, repair or replace
	var broken := bool(d.get("broken", false))
	var box := _card_box(Color("5a4a30") if not broken else Color("5a2a22"), 3)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	var fr: Control = main._pic_frame(d.get("ic", {}), 56)
	fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	if broken:
		fr.modulate = Color(0.6, 0.45, 0.42)
	h.add_child(fr)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	h.add_child(v)
	var hb := VBoxContainer.new()
	page.render(hb, d.get("head", []), maxf(200.0, width - 300.0))
	v.add_child(hb)
	var row := HFlowContainer.new()
	row.custom_minimum_size.x = maxf(200.0, width - 300.0)
	row.add_theme_constant_override("h_separation", 6)
	row.add_theme_constant_override("v_separation", 4)
	for p in d.get("parts", []):
		var pv := VBoxContainer.new()
		pv.add_theme_constant_override("separation", 0)
		pv.custom_minimum_size.x = 70
		if p.has("ic"):
			var pf: Control = main._pic_frame(p.ic, 34)
			pf.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			pv.add_child(pf)
		else:
			var cg := Control.new()
			cg.custom_minimum_size = Vector2(34, 34)
			cg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			cg.draw.connect(func(): _ws_glyph(cg, "co", Vector2(17, 17), 12.0, Color("c04a3a")))
			pv.add_child(cg)
		var sl := _label(str(p.get("slot", "")), Gothic.GOLD.darkened(0.25), 10, Gothic.body_font(), false)
		sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		pv.add_child(sl)
		var nl := _label(str(p.get("name", "")), Gothic.BONE.darkened(0.15), 10, Gothic.body_font(), true)
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		nl.custom_minimum_size.x = 70
		pv.add_child(nl)
		row.add_child(pv)
	v.add_child(row)
	var acts := VBoxContainer.new()
	acts.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	for b in d.get("acts", []):
		acts.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": broken}))
	h.add_child(acts)
	return box


func _ws_glyph(ci: CanvasItem, s: String, c: Vector2, r: float, col: Color) -> void:   # a construct's slots
	if s == "fr":   # a ribcage
		ci.draw_line(c + Vector2(0, -1) * r, c + Vector2(0, 1) * r, col, 2.5)
		for i in 4:
			var y := (-0.7 + i * 0.45) * r
			ci.draw_arc(c + Vector2(0, y + 0.3 * r), r * (0.75 - i * 0.08), PI * 1.1, PI * 1.9, 10, col, 2.0)
	elif s == "ar":   # a bent arm with a fist
		ci.draw_polyline(PackedVector2Array([c + Vector2(-0.9, -0.6) * r, c + Vector2(-0.1, 0.4) * r, c + Vector2(0.7, -0.4) * r]), col, 3.0)
		ci.draw_circle(c + Vector2(0.75, -0.5) * r, r * 0.25, col)
	elif s == "hd" or s == "h2":   # a skull
		ci.draw_circle(c + Vector2(0, -0.1) * r, r * 0.7, col)
		ci.draw_rect(Rect2(c + Vector2(-0.35, 0.4) * r, Vector2(0.7, 0.45) * r), col)
		ci.draw_circle(c + Vector2(-0.28, -0.1) * r, r * 0.17, Color(0.05, 0.04, 0.03))
		ci.draw_circle(c + Vector2(0.28, -0.1) * r, r * 0.17, Color(0.05, 0.04, 0.03))
		if s == "h2":
			ci.draw_string(Gothic.heading_font(), c + Vector2(0.55, 1.0) * r, "2", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, col)
	elif s == "co" or s == "c2":   # a stitched heart
		ci.draw_circle(c + Vector2(-0.35, -0.25) * r, r * 0.42, col)
		ci.draw_circle(c + Vector2(0.35, -0.25) * r, r * 0.42, col)
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.76, -0.12) * r, c + Vector2(0.76, -0.12) * r, c + Vector2(0, 0.9) * r]), col)
		ci.draw_line(c + Vector2(-0.2, -0.4) * r, c + Vector2(0.2, 0.3) * r, Color(0.05, 0.04, 0.03), 1.5)
	elif s == "pl":   # a riveted plate
		ci.draw_rect(Rect2(c - Vector2(0.8, 0.8) * r, Vector2(1.6, 1.6) * r), col.darkened(0.2))
		for q in [Vector2(-0.5, -0.5), Vector2(0.5, -0.5), Vector2(-0.5, 0.5), Vector2(0.5, 0.5)]:
			ci.draw_circle(c + q * r, r * 0.12, Color(0.05, 0.04, 0.03))
	elif s == "wg":   # a bone wing
		for i in 4:
			ci.draw_line(c + Vector2(-0.8, 0.6) * r, c + Vector2(-0.4 + i * 0.4, -0.9 + i * 0.25) * r, col, 2.0)
	elif s == "cr":   # a crown
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.9, 0.6) * r, c + Vector2(-0.9, -0.5) * r, c + Vector2(-0.45, 0.0) * r, c + Vector2(0, -0.8) * r, c + Vector2(0.45, 0.0) * r, c + Vector2(0.9, -0.5) * r, c + Vector2(0.9, 0.6) * r]), col)
	else:
		ci.draw_circle(c, r * 0.4, col)


# ------------------------------------------------------------------ The Heartforge (R63 A)
const HF_EL := {"f": Color("e0703a"), "fr": Color("8cc4e8"), "r": Color("8fb04a"), "s": Color("a07ad0")}

func _hf_glyph(ci: CanvasItem, g: String, c: Vector2, r: float, sel: bool, on: bool) -> void:   # gear slots and bonus lines
	var col: Color = (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)
	var k := g.get_slice(":", 1)
	if g.begins_with("gear:"):
		_cb_glyph(ci, {"weapon": "strike", "armor": "guard", "relic": "ult"}.get(k, "sgn"), c, r, col)
		return
	for e in ["fr", "f", "r", "s"]:   # elemental damage and resistance lines take the element's colour
		if k == e + "dmg" or k == e + "res":
			var ec: Color = HF_EL[e] if on else col
			_cb_glyph(ci, "blast" if k.ends_with("dmg") else "ward", c, r, ec.lerp(Gothic.GOLD, 0.3) if sel else ec)
			return
	var cb := {"atk": "strike", "strength": "strike", "crit": "lance", "siph": "siphon", "ward": "ward", "constitution": "guard", "intelligence": "curse", "mana": "chill"}
	if cb.has(k):
		_cb_glyph(ci, cb[k], c, r, col)
		return
	_rec_glyph(ci, {"hp": "survive", "will": "souls", "raise": "minion", "mpow": "minion"}.get(k, "dot"), c, r, col)


func _hforge(d: Dictionary, _width: float) -> Control:   # heart -> slot -> lines: what the forge will make, and the forge
	var box := _card_box(Color("7a2a24"), 4)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 14)
	box.add_child(h)
	var hv := VBoxContainer.new()   # the heart's boss with a heart on its frame
	hv.add_theme_constant_override("separation", 2)
	var fr: Control = main._pic_frame(d.get("ic", {}), 64)
	fr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var ht := Control.new()
	ht.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ht.position = Vector2(46, 46)
	ht.draw.connect(func(): _ws_glyph(ht, "co", Vector2(8, 8), 8.0, Color("c0302a")))
	fr.add_child(ht)
	hv.add_child(fr)
	var bl := _label(str(d.get("boss", "")), Gothic.BONE.darkened(0.1), 11, Gothic.body_font(), true)
	bl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bl.custom_minimum_size.x = 84
	hv.add_child(bl)
	h.add_child(hv)
	var ar := Control.new()   # the arrow into the forge
	ar.custom_minimum_size = Vector2(26, 64)
	ar.draw.connect(func():
		ar.draw_line(Vector2(2, 32), Vector2(22, 32), Gothic.GOLD.darkened(0.3), 2.0)
		ar.draw_colored_polygon(PackedVector2Array([Vector2(16, 26), Vector2(24, 32), Vector2(16, 38)]), Gothic.GOLD.darkened(0.3)))
	h.add_child(ar)
	var sv := VBoxContainer.new()   # the slot
	var sg := Control.new()
	sg.custom_minimum_size = Vector2(64, 64)
	var slot := str(d.get("slot", ""))
	sg.draw.connect(func():
		sg.draw_rect(Rect2(2, 2, 60, 60), Color(0.05, 0.04, 0.035))
		sg.draw_rect(Rect2(2, 2, 60, 60), Gothic.GOLD.darkened(0.4), false, 1.5)
		_hf_glyph(sg, "gear:" + slot, Vector2(32, 32), 20.0, true, true))
	sv.add_child(sg)
	var sl := _label(str(d.get("slotN", "")), Gothic.GOLD.darkened(0.15), 12, Gothic.body_font(), false)
	sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sv.add_child(sl)
	h.add_child(sv)
	var lv := VBoxContainer.new()   # the lines: the picked ones, then empty sockets for the rest
	lv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lv.add_theme_constant_override("separation", 2)
	var lines: Array = d.get("lines", [])
	var want := int(d.get("want", lines.size()))
	for i in maxi(want, lines.size()):
		var r := HBoxContainer.new()
		r.add_theme_constant_override("separation", 6)
		var gl := Control.new()
		gl.custom_minimum_size = Vector2(22, 20)
		var has := i < lines.size()
		var lk := str(lines[i].k) if has else ""
		gl.draw.connect(func():
			if has:
				_hf_glyph(gl, "st:" + lk, Vector2(11, 10), 8.0, true, true)
			else:
				gl.draw_arc(Vector2(11, 10), 7, 0, TAU, 16, Gothic.DIM.darkened(0.3), 1.0))
		r.add_child(gl)
		r.add_child(_label(str(lines[i].t) if has else "—", Gothic.GOLD.lerp(Gothic.BONE, 0.4) if has else Gothic.DIM.darkened(0.2), 13, Gothic.body_font(), false))
		lv.add_child(r)
	if str(d.get("pw", "")) != "":
		lv.add_child(_label("✦ " + str(d.pw), Color("a07ad0").lightened(0.2), 13, Gothic.body_font(), false))
	h.add_child(lv)
	var av := VBoxContainer.new()
	av.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for b in d.get("acts", []):
		av.add_child(_btn({"a": b.a, "k": b.get("k"), "label": b.get("label", ""), "on": b.get("on", true), "tip": b.get("tip", ""), "primary": true}))
	if bool(d.get("full", false)):
		av.add_child(_label(str(d.get("l_full", "")), Gothic.BLOOD.lightened(0.2), 12, Gothic.body_font(), false))
	h.add_child(av)
	return box


# ------------------------------------------------------------------ The Trial and the Tower (R63 B)
func _trial(d: Dictionary, width: float) -> Control:   # the gate's boss and line, the week's days left, the rooms' rules as doors
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var box := _card_box(Color("6a4a2a"), 4)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	h.add_child(main._pic_frame(d.get("ic", {}), 56))
	var nv := VBoxContainer.new()
	nv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nv.add_child(_label(str(d.get("name", "")), Gothic.BONE, 18, Gothic.heading_font(), false))
	var sb := VBoxContainer.new()
	page.render(sb, d.get("sub", []), maxf(200.0, width - 200.0))
	nv.add_child(sb)
	h.add_child(nv)
	var left := int(d.get("left", 0))
	var days := Control.new()   # the week: seven pips, the days still open lit
	days.custom_minimum_size = Vector2(7 * 14 + 4, 20)
	days.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	days.draw.connect(func():
		for i in 7:
			var on := i >= 7 - left
			days.draw_circle(Vector2(8 + i * 14, 10), 5, Gothic.GOLD.darkened(0.15) if on else Color(0.15, 0.13, 0.11)))
	h.add_child(days)
	if d.has("enter"):
		var en := _btn(d.enter)
		en.custom_minimum_size.y = 44
		h.add_child(en)
	v.add_child(box)
	var g := HFlowContainer.new()
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var mods: Array = d.get("mods", [])
	var cw := (width - 8 * (mods.size() - 1)) / maxf(1.0, float(mods.size())) if mods.size() <= 4 else 180.0
	for i in mods.size():
		var m: Dictionary = mods[i]
		var mb := _card_box(Color("3a342c"), 2)
		mb.custom_minimum_size.x = maxf(150.0, cw)
		var mv := VBoxContainer.new()
		mv.add_theme_constant_override("separation", 2)
		mb.add_child(mv)
		var dr := Control.new()   # an arched door with the rule's sign on it
		dr.custom_minimum_size = Vector2(0, 54)
		var mk := str(m.get("k", ""))
		var n := i + 1
		dr.draw.connect(func():
			var cx := dr.size.x / 2.0
			var pts := PackedVector2Array([Vector2(cx - 18, 52), Vector2(cx - 18, 20)])
			for j in 9:
				var a := PI + PI * j / 8.0
				pts.append(Vector2(cx + cos(a) * 18, 20 + sin(a) * 18))
			pts.append(Vector2(cx + 18, 52))
			dr.draw_colored_polygon(pts, Color(0.09, 0.07, 0.06))
			dr.draw_polyline(pts, Gothic.DIM.darkened(0.1), 1.5)
			_cb_glyph(dr, {"volatile": "blast", "drought": "siphon", "fury": "frenzy", "bulwark": "guard", "horde": "reap", "hunger": "siphon", "mirror": "ward"}.get(mk, "curse"), Vector2(cx, 30), 9.0, Gothic.BLOOD.lightened(0.2))
			dr.draw_string(Gothic.heading_font(), Vector2(cx - 30, 50), str(n), HORIZONTAL_ALIGNMENT_LEFT, 20, 11, Gothic.DIM))
		mv.add_child(dr)
		var nl := _label(str(m.get("name", "")), Gothic.BONE, 15, Gothic.heading_font(), true)
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		mv.add_child(nl)
		var dl := _label(str(m.get("desc", "")), Gothic.DIM.lightened(0.1), 12, Gothic.body_font(), true)
		dl.custom_minimum_size.x = maxf(150.0, cw) - 24
		mv.add_child(dl)
		g.add_child(mb)
	v.add_child(g)
	return v


func _trialb(d: Dictionary) -> Control:   # the week's best and the best ever, as two figures
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	for r in d.get("rows", []):
		var box := _card_box(Color("3a342c"), 2)
		box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 10)
		box.add_child(h)
		var l := _label(str(r.get("t", "")), Gothic.DIM, 14, null, false)
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		h.add_child(l)
		if str(r.get("v", "")) != "":
			h.add_child(_label(str(r.v), Gothic.GOLD, 20, Gothic.heading_font(), false))
		h.add_child(_label(str(r.get("sub", "")), Gothic.DIM, 13, null, false))
		row.add_child(box)
	return row


func _tower(d: Dictionary, width: float) -> Control:   # ten stretches of ten floors, each crowned by its warden
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	var t1 := VBoxContainer.new()
	page.render(t1, d.get("t1", []), width)
	v.add_child(t1)
	var ws: Array = d.get("ws", [])
	var best := int(d.get("best", 0))
	var n := maxi(1, ws.size())
	var sw := floorf((width - 4) / n)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 0)
	for i in ws.size():
		var w: Dictionary = ws[i]
		var col := VBoxContainer.new()
		col.custom_minimum_size.x = sw
		col.add_theme_constant_override("separation", 2)
		var face := CenterContainer.new()
		face.custom_minimum_size = Vector2(sw, 46)
		if bool(w.get("seen", false)):
			var fr: Control = main._pic_frame(w.get("ic", {}), minf(42.0, sw - 6))
			if not bool(w.get("beat", false)):
				fr.modulate = Color(0.75, 0.65, 0.65)
			face.add_child(fr)
		else:
			face.add_child(_label("?", Gothic.DIM.darkened(0.2), 22, Gothic.heading_font(), false))
		face.tooltip_text = Gothic.wrap_tip(str(w.get("name", "")))
		col.add_child(face)
		var f := int(w.get("f", 0))
		var blk := Control.new()   # the stretch: floors f-9..f, filled to the best floor
		blk.custom_minimum_size = Vector2(sw, 26)
		var lit := clampf(float(best - (f - 10)) / 10.0, 0.0, 1.0)
		var beat := bool(w.get("beat", false))
		blk.draw.connect(func():
			var r := Rect2(1, 2, sw - 2, 16)
			blk.draw_rect(r, Color(0.08, 0.06, 0.05))
			blk.draw_rect(Rect2(1, 2, (sw - 2) * lit, 16), Gothic.BLOOD.darkened(0.15) if not beat else Color("8a2a20"))
			for k in 3:   # battlements
				blk.draw_rect(Rect2(3 + k * (sw - 8) / 2.0 - 2, 0, 6, 3), Gothic.DIM.darkened(0.3))
			blk.draw_rect(r, (Gothic.GOLD.darkened(0.2) if beat else Gothic.DIM.darkened(0.35)), false, 1.0)
			blk.draw_string(Gothic.body_font(), Vector2(0, 26), str(f), HORIZONTAL_ALIGNMENT_CENTER, sw, 10, Gothic.GOLD.darkened(0.1) if beat else Gothic.DIM))
		col.add_child(blk)
		row.add_child(col)
	v.add_child(row)
	var t2 := VBoxContainer.new()
	page.render(t2, d.get("t2", []), width)
	v.add_child(t2)
	return v


# ------------------------------------------------------------------ Home tabs (R67)
const Hud = preload("res://scripts/hud.gd")
# a sub-tab's sign: [helper, key] (rec = _rec_glyph, cb = _cb_glyph, coin = _coin_glyph, vessel = _vessel, own = _home_glyph)
const SUB_SIGN := {"gates": ["own", "gate"], "vmap": ["own", "map"], "tower": ["rec", "tower"], "rift": ["rec", "rift"],
	"trial": ["rec", "asc"], "war": ["cb", "spear"], "army": ["rec", "minion"], "charms": ["cb", "ward"],
	"fuse": ["rec", "traits"], "workshop": ["cb", "guard"], "garden": ["rec", "souls"], "town": ["own", "h-necro"],
	"market": ["coin", "gold"], "bm": ["coin", "tok"], "pit": ["rec", "hit"], "crypt": ["rec", "slain"],
	"library": ["own", "h-ledger"], "pantheon": ["rec", "ending"], "skills": ["rec", "streak"], "gear": ["cb", "guard"],
	"hforge": ["rec", "hoard"], "brew": ["vessel", "oil"], "scars": ["rec", "survive"], "purse": ["coin", "gold"],
	"lore": ["own", "h-ledger"], "mem": ["rec", "skull"], "titles": ["rec", "level"], "rec": ["rec", "asc"],
	"hist": ["rec", "ending"], "bes": ["rec", "slain"], "codex": ["own", "h-ledger"], "help": ["own", "help"],
	"buy": ["coin", "gold"], "sell": ["rec", "skull"], "forge": ["rec", "hoard"], "altar": ["cb", "mend"], "spirits": ["coin", "spirits"]}


func _homes(d: Dictionary, width: float) -> Control:   # the home tabs as emblems over their names; the sub-tabs as signed chips
	var top := str(d.get("kind", "")) == "homes"
	var row: Container
	if top:
		row = HBoxContainer.new()
		row.add_theme_constant_override("separation", 2)
	else:
		row = HFlowContainer.new()
		row.add_theme_constant_override("h_separation", 5)
		row.add_theme_constant_override("v_separation", 5)
	for t in d.get("tabs", []):
		var sel := bool(t.get("sel", false))
		var keyb := str(t.get("a", "")) == "keys"
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.disabled = not bool(t.get("on", true))
		b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")) if str(t.get("tip", "")) != "" else str(t.get("label", "")))
		var col: Color = Gothic.GOLD if sel else Gothic.BONE.darkened(0.12)
		for st in ["normal", "hover", "pressed", "disabled", "focus"]:
			var sb := StyleBoxFlat.new()
			if top:
				sb.bg_color = Color(0.17, 0.12, 0.07, 0.9) if sel else (Color(0.12, 0.09, 0.07, 0.85) if st == "hover" else Color(0, 0, 0, 0))
				sb.border_color = Gothic.GOLD if sel else (Color("6a5a40") if st == "hover" else Color(0, 0, 0, 0))
				sb.border_width_bottom = 3
				sb.set_corner_radius_all(3)
			else:
				sb.bg_color = Color(0.16, 0.12, 0.08, 0.95) if sel else (Color(0.13, 0.1, 0.08, 0.95) if st == "hover" else Color(0.07, 0.055, 0.045, 0.95))
				sb.border_color = Gothic.GOLD if sel else (Color("6a5a40") if st == "hover" else Color("3a342c"))
				sb.set_border_width_all(1 if not sel else 2)
				sb.set_corner_radius_all(4)
			sb.content_margin_left = 6
			sb.content_margin_right = 6
			b.add_theme_stylebox_override(st, sb)
		var a := str(t.get("a", ""))
		var k = t.get("k")
		b.pressed.connect(func(): main._press(a, k))
		main.tag_ak(b, a, k)
		var g := Control.new()
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var lab := _label(str(t.get("label", "")) if not keyb else "?", col, (13 if width >= 760 else 11) if top else 14, Gothic.heading_font() if top else Gothic.body_font(), false)
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var box: BoxContainer
		if top:
			b.custom_minimum_size = Vector2(36 if keyb else 0, 60)
			if not keyb:
				b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			box = VBoxContainer.new()
			box.alignment = BoxContainer.ALIGNMENT_CENTER
			g.custom_minimum_size = Vector2(34, 28)
			g.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			lab.clip_text = true
			var hk := str(k)
			if not keyb:
				g.draw.connect(func(): _home_glyph(g, hk, Vector2(17, 14), 12.0, col))
		else:
			b.custom_minimum_size = Vector2(0, 34)
			box = BoxContainer.new()   # _one_row may stand it upright
			box.alignment = BoxContainer.ALIGNMENT_CENTER
			box.add_theme_constant_override("separation", 5)
			g.custom_minimum_size = Vector2(20, 20)
			g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			var sg: Array = SUB_SIGN.get(str(k), [])
			if sg.size():
				g.draw.connect(func(): _sub_glyph(g, sg, Vector2(10, 10), 8.0, col))
			else:
				g.visible = false
		box.set_anchors_preset(Control.PRESET_FULL_RECT)
		box.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_theme_constant_override("separation", 2 if top else 5)
		box.add_child(g)
		box.add_child(lab)
		b.add_child(box)
		if not top:   # the chip is as wide as its sign and words
			b.custom_minimum_size.x = 20 + 5 + lab.get_combined_minimum_size().x + 16
		row.add_child(b)
	if not top:
		_one_row(row, width)
	if top:
		var p := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.05, 0.04, 0.035, 0.9)
		sb.border_color = Color("3a342c")
		sb.border_width_bottom = 1
		sb.content_margin_top = 3
		sb.content_margin_bottom = 0
		p.add_theme_stylebox_override("panel", sb)
		p.add_child(row)
		return p
	return row


## The sub-tabs keep to one row: a little less air between sign, words and edge, or else the sign over smaller words.
func _one_row(row: Container, width: float) -> void:
	var n := row.get_child_count()
	var need := 5.0 * (n - 1)
	for b in row.get_children():
		need += b.custom_minimum_size.x
	var over := need - (width - 4.0)
	if over <= 0.0:
		return
	if over > 16.0 * n:
		_stand_tabs(row, width)
		return
	row.add_theme_constant_override("h_separation", 3)
	for b in row.get_children():
		b.custom_minimum_size.x -= 14.0
		b.get_child(0).add_theme_constant_override("separation", 3)


func _stand_tabs(row: Container, width: float) -> void:
	for px in [13, 12, 11]:
		var sum := 3.0 * (row.get_child_count() - 1)
		var ws := []
		for b in row.get_children():
			var lab: Label = b.get_child(0).get_child(1)
			ws.append(Gothic.body_font().get_string_size(lab.text, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 8.0)
			sum += ws[-1]
		if sum > width - 4.0:
			continue
		row.add_theme_constant_override("h_separation", 3)
		for i in ws.size():
			var b: Button = row.get_child(i)
			var box: BoxContainer = b.get_child(0)
			box.vertical = true
			box.add_theme_constant_override("separation", 0)
			(box.get_child(0) as Control).size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			var lab: Label = box.get_child(1)
			lab.add_theme_font_size_override("font_size", px)
			lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			b.custom_minimum_size = Vector2(ws[i], 46)
			b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		return


func _sub_glyph(ci: CanvasItem, sg: Array, c: Vector2, r: float, col: Color) -> void:
	match_sign(ci, str(sg[0]), str(sg[1]), c, r, col)


func match_sign(ci: CanvasItem, kind: String, k: String, c: Vector2, r: float, col: Color) -> void:
	if kind == "rec":
		_rec_glyph(ci, k, c, r, col)
	elif kind == "cb":
		_cb_glyph(ci, k, c, r, col)
	elif kind == "coin":
		_coin_glyph(ci, k, c, r * 0.9, COIN_COL.get(k, col))
	elif kind == "vessel":
		_vessel(ci, k, c, r, col)
	elif k == "heart":
		_heart(ci, c, r / 0.62, col)
	elif kind == "crypt":
		_crypt_glyph(ci, k, c, r, col)
	elif kind == "hf":
		_hf_glyph(ci, k, c, r, false, true)
	else:
		_home_glyph(ci, k, c, r, col)


func _home_glyph(ci: CanvasItem, k: String, c: Vector2, r: float, col: Color) -> void:   # the five homes' emblems
	var dk := col.darkened(0.45)
	if k == "h-valley" or k == "gate":   # two peaks and a gate between them
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-1.3, 0.9) * r, c + Vector2(-0.6, -0.7) * r, c + Vector2(0.1, 0.9) * r]), dk)
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(-0.2, 0.9) * r, c + Vector2(0.6, -0.95) * r, c + Vector2(1.35, 0.9) * r]), col.darkened(0.25))
		var arch := PackedVector2Array()
		for i in 13:
			var an := PI + PI * i / 12.0
			arch.append(c + Vector2(cos(an) * 0.38, 0.35 + sin(an) * 0.42) * r)
		arch.append(c + Vector2(0.38, 0.95) * r)
		arch.append(c + Vector2(-0.38, 0.95) * r)
		ci.draw_colored_polygon(arch, Color("0b0908"))
		arch.append(arch[0])
		ci.draw_polyline(arch, col, 1.5, true)
	elif k == "h-army":   # a skull over crossed bones
		for s in [-1, 1]:
			ci.draw_line(c + Vector2(-0.95 * s, 0.95) * r, c + Vector2(0.95 * s, -0.15) * r, col.darkened(0.2), r * 0.2)
			ci.draw_circle(c + Vector2(-0.95 * s, 0.95) * r, r * 0.14, col.darkened(0.2))
		ci.draw_circle(c + Vector2(0, -0.2) * r, r * 0.62, col)
		ci.draw_rect(Rect2(c + Vector2(-0.34, 0.2) * r, Vector2(0.68, 0.38) * r), col)
		for s in [-1, 1]:
			ci.draw_circle(c + Vector2(0.24 * s, -0.2) * r, r * 0.17, Color("0b0908"))
		ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, 0.0) * r, c + Vector2(-0.08, 0.16) * r, c + Vector2(0.08, 0.16) * r]), Color("0b0908"))
	elif k == "h-necro":   # three spires behind a wall
		for x in [[-0.85, 0.55], [0.0, 1.0], [0.85, 0.6]]:
			var bx := c + Vector2(x[0], 0.95) * r
			var hgt: float = x[1] * r * 1.5
			ci.draw_rect(Rect2(bx + Vector2(-0.24 * r, -hgt), Vector2(0.48 * r, hgt)), col.darkened(0.2))
			ci.draw_colored_polygon(PackedVector2Array([bx + Vector2(-0.32 * r, -hgt), bx + Vector2(0, -hgt - 0.55 * r), bx + Vector2(0.32 * r, -hgt)]), col)
		ci.draw_rect(Rect2(c + Vector2(-1.25, 0.45) * r, Vector2(2.5, 0.5) * r), dk)
		ci.draw_rect(Rect2(c + Vector2(-0.12, -0.2) * r, Vector2(0.24, 0.3) * r), Color("f0b040"))
	elif k == "h-hero":   # the hooded skull
		Hud._skull(ci, c, r)
	elif k == "h-ledger" or k == "help":   # an open book (with a mark: help)
		var lp := PackedVector2Array([c + Vector2(0, -0.6) * r, c + Vector2(-1.2, -0.85) * r, c + Vector2(-1.2, 0.75) * r, c + Vector2(0, 0.95) * r])
		var rp := PackedVector2Array([c + Vector2(0, -0.6) * r, c + Vector2(1.2, -0.85) * r, c + Vector2(1.2, 0.75) * r, c + Vector2(0, 0.95) * r])
		ci.draw_colored_polygon(lp, col.darkened(0.1))
		ci.draw_colored_polygon(rp, col.darkened(0.25))
		for i in 3:
			var yy := -0.4 + i * 0.35
			ci.draw_line(c + Vector2(-1.0, yy) * r, c + Vector2(-0.2, yy + 0.1) * r, dk, 1.0)
			if k != "help":
				ci.draw_line(c + Vector2(0.2, yy + 0.1) * r, c + Vector2(1.0, yy) * r, dk, 1.0)
		ci.draw_line(c + Vector2(0, -0.6) * r, c + Vector2(0, 0.95) * r, Color("0b0908"), 1.5)
		if k == "help":
			ci.draw_circle(c + Vector2(0.6, 0.0) * r, r * 0.32, Color("5a1612"))
	elif k == "map":   # a folded map with a road
		var pts := PackedVector2Array([c + Vector2(-1.1, -0.7) * r, c + Vector2(-0.35, -0.9) * r, c + Vector2(0.35, -0.7) * r,
			c + Vector2(1.1, -0.9) * r, c + Vector2(1.1, 0.8) * r, c + Vector2(0.35, 1.0) * r, c + Vector2(-0.35, 0.8) * r, c + Vector2(-1.1, 1.0) * r])
		ci.draw_colored_polygon(pts, col.darkened(0.2))
		ci.draw_line(c + Vector2(-0.35, -0.9) * r, c + Vector2(-0.35, 0.8) * r, dk, 1.0)
		ci.draw_line(c + Vector2(0.35, -0.7) * r, c + Vector2(0.35, 1.0) * r, dk, 1.0)
		ci.draw_polyline(PackedVector2Array([c + Vector2(-0.8, 0.6) * r, c + Vector2(-0.1, 0.1) * r, c + Vector2(0.3, 0.3) * r, c + Vector2(0.8, -0.5) * r]), Color("8e1f1a"), 1.5, true)


# ------------------------------------------------------------------ What next (R68)
const GOAL_SIGN := {"status": ["rec", "level"], "quest": ["coin", "gold"]}   # goals that lead to a panel, not a page: stat points, the bounty

func _goal_card(t: String, sub: String, k: String, width: float, next := false) -> Button:   # a whole card is the button
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	var edge := Gothic.GOLD if next else Color("4a3d2c")
	for st in ["normal", "hover", "pressed", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = (Color(0.2, 0.09, 0.06, 0.95) if next else Color(0.08, 0.065, 0.05, 0.95)).lightened(0.06 if st == "hover" else 0.0)
		sb.border_color = edge.lightened(0.25) if st == "hover" else edge
		sb.set_border_width_all(1)
		sb.border_width_left = 4
		sb.set_corner_radius_all(3)
		b.add_theme_stylebox_override(st, sb)
	var a := "goal"
	b.pressed.connect(func(): main._press(a, k))
	main.tag_ak(b, a, k)
	var dest := k.get_slice("|", 0)
	var sg: Array = SUB_SIGN.get(dest, GOAL_SIGN.get(k.get_slice("|", 2), ["own", "gate"]))
	var g := Control.new()
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.position = Vector2(10, 10)
	g.size = Vector2(26, 26)
	var gc := Gothic.GOLD if next else Gothic.BONE.darkened(0.15)
	if next:
		g.draw.connect(func():   # a target: rings round a point
			g.draw_arc(Vector2(13, 13), 11, 0, TAU, 32, gc, 2.0, true)
			g.draw_arc(Vector2(13, 13), 6, 0, TAU, 24, gc, 1.5, true)
			g.draw_circle(Vector2(13, 13), 2.5, Gothic.BLOOD.lightened(0.2)))
	else:
		g.draw.connect(func(): _sub_glyph(g, sg, Vector2(13, 13), 10.0, gc))
	b.add_child(g)
	var tw := width - 56.0
	var y := 6.0
	var px := 14
	var f := Gothic.body_font()
	if next:
		var h := _label(sub, Gothic.GOLD, 12, Gothic.heading_font(), false)
		h.position = Vector2(44, 5)
		h.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(h)
		y = 22.0
	# R103: a goal is one line (the next objective two); the whole sentence on hover
	var lines := 2 if next else 1
	var lab := _label(t, Gothic.BONE if next else Gothic.BONE.darkened(0.05), px, f, next)
	lab.max_lines_visible = lines if next else -1
	lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	lab.clip_text = not next
	lab.position = Vector2(44, y)
	lab.size = Vector2(tw, 0)
	lab.custom_minimum_size = Vector2(tw, 0)
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(lab)
	b.tooltip_text = Gothic.wrap_tip(sub + "\n" + t)
	var lh := f.get_height(px) if f else 20.0
	var th := minf(f.get_multiline_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, tw, px).y if f else 20.0, lh * lines)
	b.custom_minimum_size = Vector2(0, maxf(38.0, y + th + 8.0))
	return b


func _goals(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 5)
	var w := maxf(180.0, width)
	if d.get("next") is Dictionary:
		var n: Dictionary = d.next
		v.add_child(_goal_card(str(n.t), str(n.get("h", "Next objective")), str(n.k), w, true))
	for x in d.get("goals", []):
		v.add_child(_goal_card(str(x.t), str(x.b), str(x.k), w))
	return v


# ------------------------------------------------------------------ Status (R68)
const STAT_SIGN := {"strength": ["cb", "strike"], "constitution": ["own", "heart"], "intelligence": ["cb", "curse"], "will": ["cb", "frenzy"]}
const STAT_COL := {"strength": Color("d0604a"), "constitution": Color("c8382e"), "intelligence": Color("5fa8f0"), "will": Color("b684ec")}


func _status(d: Dictionary, _width: float) -> Control:   # a rank seal, who you are; the four stats as signed rows with their +
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	var ri := int(d.get("ri", 0))
	var seal := Control.new()
	seal.custom_minimum_size = Vector2(54, 60)
	seal.tooltip_text = Gothic.wrap_tip(str(d.get("rank", "")))
	var rk := str(d.get("rank", ""))
	var rc := _rank_col(ri)
	seal.draw.connect(func():   # a shield with the rank letter
		var c := Vector2(27, 28)
		var pts := PackedVector2Array([c + Vector2(-23, -24), c + Vector2(23, -24), c + Vector2(23, 4), c + Vector2(0, 30), c + Vector2(-23, 4)])
		seal.draw_colored_polygon(pts, Color("120e0b"))
		pts.append(pts[0])
		seal.draw_polyline(pts, rc, 2.5, true)
		var f := Gothic.heading_font()
		var tw := f.get_string_size(rk, HORIZONTAL_ALIGNMENT_LEFT, -1, 26).x
		seal.draw_string(f, c + Vector2(-tw / 2.0, 9), rk, HORIZONTAL_ALIGNMENT_LEFT, -1, 26, rc))
	head.add_child(seal)
	var who := VBoxContainer.new()
	who.add_theme_constant_override("separation", 0)
	who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	who.add_child(_label(str(d.get("who", "")), Gothic.BONE, 18, Gothic.heading_font(), false))
	if str(d.get("faith", "")) != "":
		var fl := _label(str(d.faith), GOD_COL.get(str(d.get("faith_id", "")), Gothic.DIM), 13, Gothic.body_font(), true)
		who.add_child(fl)
	if str(d.get("title", "")) != "":
		who.add_child(_label(str(d.title), Gothic.GOLD, 13, Gothic.body_font(), true))
	if d.get("insc", []).size():
		who.add_child(_label(" · ".join(d.insc), Gothic.DIM, 12, Gothic.body_font(), true))
	head.add_child(who)
	v.add_child(head)
	for r in d.get("stats", []):
		v.add_child(_stat_row(r))
	return v


func _stat_row(r: Dictionary) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.tooltip_text = Gothic.wrap_tip(str(r.get("desc", "")) + ("\n" + str(r.next) if str(r.get("next", "")) != "" else ""))
	row.mouse_filter = Control.MOUSE_FILTER_PASS
	var id := str(r.get("id", ""))
	var col: Color = STAT_COL.get(id, Gothic.BONE)
	var g := Control.new()
	g.custom_minimum_size = Vector2(26, 26)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sg: Array = STAT_SIGN.get(id, ["own", "gate"])
	g.draw.connect(func():
		g.draw_circle(Vector2(13, 13), 12, Color("120e0b"))
		g.draw_arc(Vector2(13, 13), 12, 0, TAU, 24, col.darkened(0.3), 1.5, true)
		if sg[1] == "heart":
			var c := Vector2(13, 14)
			g.draw_circle(c + Vector2(-3, -2), 4, col)
			g.draw_circle(c + Vector2(3, -2), 4, col)
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-7, -1), c + Vector2(7, -1), c + Vector2(0, 7)]), col)
		else:
			_sub_glyph(g, sg, Vector2(13, 13), 7.5, col))
	row.add_child(g)
	var nm := _label(str(r.get("name", "")), Gothic.BONE, 15, Gothic.body_font(), false)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(nm)
	var val := _label(num(r.get("val", 0)), col.lightened(0.25), 17, Gothic.heading_font(), false)
	val.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(val)
	if J_n(r.get("gb", 0)) > 0:
		var gb := _label("+" + num(r.gb), Gothic.DIM, 12, Gothic.body_font(), false)
		gb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(gb)
	if bool(r.get("can", false)):
		var b := Button.new()
		b.text = "+"
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(28, 26)
		b.tooltip_text = Gothic.wrap_tip(str(r.get("next", "")))
		var k := id
		b.pressed.connect(func(): main._press("alloc", k))
		main.tag_ak(b, "alloc", k)
		row.add_child(b)
	return row


func J_n(x) -> float:
	return float(x) if (x is float or x is int) else 0.0


func _corr(d: Dictionary, width: float) -> Control:   # corruption: an ink drop, the number and band, a meter marked at each band
	var c := Control.new()
	var w := maxf(180.0, width)
	var vess := str(d.get("vessel", ""))
	c.custom_minimum_size = Vector2(0, 62 if vess != "" else 46)
	c.tooltip_text = Gothic.wrap_tip(str(d.get("tip", "")))
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var val := float(d.get("c", 0))
	var bands: Array = d.get("bands", [])
	var ink := Color("7a3ab0")
	c.draw.connect(func():
		var dp := Vector2(13, 16)   # the drop
		c.draw_circle(dp + Vector2(0, 3), 8, ink)
		c.draw_colored_polygon(PackedVector2Array([dp + Vector2(-7, 0), dp + Vector2(0, -12), dp + Vector2(7, 0)]), ink)
		c.draw_circle(dp + Vector2(-2.5, 2), 2, ink.lightened(0.4))
		var hf := Gothic.heading_font()
		var bf := Gothic.body_font()
		var t := str(d.get("head", "Corruption")) + " " + str(int(val))
		c.draw_string(hf, Vector2(32, 15), t, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Gothic.BONE)
		var tw := hf.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		c.draw_string(bf, Vector2(32 + tw + 8, 15), str(d.get("band", "")), HORIZONTAL_ALIGNMENT_LEFT, w - tw - 40, 13, ink.lightened(0.45))
		var r := Rect2(32, 23, w - 40, 9)
		c.draw_rect(r.grow(1), Color("0b0908"))
		c.draw_rect(Rect2(r.position, Vector2(r.size.x * clampf(val / 100.0, 0, 1), r.size.y)), ink)
		for bd in bands:
			var bx: float = r.position.x + r.size.x * clampf(float(bd.min) / 100.0, 0, 1)
			if bd.min > 0:
				c.draw_line(Vector2(bx, r.position.y - 3), Vector2(bx, r.end.y + 3), Gothic.GOLD.darkened(0.2) if val >= bd.min else Gothic.DIM.darkened(0.3), 1.5)
		if vess != "":
			c.draw_string(bf, Vector2(32, 52), vess, HORIZONTAL_ALIGNMENT_LEFT, w - 40, 13, Gothic.GOLD))
	return c


# ------------------------------------------------------------------ Notices (R69)
const NOTE_COL := {"ok": Color("8fc46a"), "bad": Color("d0604a"), "story": Color("c0907a"), "info": Color("c9a24a"), "": Color("948a78")}


func _note_sign(ci: CanvasItem, c: String, p: Vector2, col: Color) -> void:   # good news a laurel, bad a cracked skull, story a quill, news a bell
	ci.draw_circle(p, 12, Color("0b0908"))
	ci.draw_arc(p, 12, 0, TAU, 24, col.darkened(0.2), 1.5, true)
	if c == "ok":
		for s in [-1, 1]:
			for i in 3:
				var a: float = PI * 0.5 + s * (0.5 + i * 0.45)
				var q := p + Vector2(cos(a), sin(a)) * 6.5
				ci.draw_circle(q, 2.2, col)
		ci.draw_circle(p + Vector2(0, -1), 2.5, Gothic.GOLD)
	elif c == "bad":
		ci.draw_circle(p + Vector2(0, -1.5), 6, col)
		ci.draw_rect(Rect2(p + Vector2(-3.5, 2.5), Vector2(7, 4)), col)
		for s in [-1, 1]:
			ci.draw_circle(p + Vector2(2.4 * s, -1.5), 1.8, Color("0b0908"))
		ci.draw_line(p + Vector2(1, -7.5), p + Vector2(-1, -3), Color("0b0908"), 1.2)
	elif c == "story":
		ci.draw_colored_polygon(PackedVector2Array([p + Vector2(6, -7), p + Vector2(2, 3), p + Vector2(-5, 7), p + Vector2(-1, -2)]), col)
		ci.draw_line(p + Vector2(-5, 7), p + Vector2(4, -5), Color("0b0908"), 1.0)
	else:
		ci.draw_colored_polygon(PackedVector2Array([p + Vector2(-6, 4), p + Vector2(-4, -3), p + Vector2(0, -7), p + Vector2(4, -3), p + Vector2(6, 4)]), col)
		ci.draw_circle(p + Vector2(0, 6), 1.8, col)


func _note_text(nodes: Array, out: PackedStringArray, btns: Array) -> void:   # a note's words, and its buttons apart
	for n in nodes:
		if not (n is Dictionary):
			continue
		if str(n.get("t", "")) == "btn":
			btns.append(n)
		elif n.has("text") and str(n.get("t", "")) != "box":
			out.append(str(n.text))
		else:
			_note_text(n.get("kids", []), out, btns)


## R103: each notice a single line: its sign, its first sentence, its own buttons; the whole text on hover. The
## notices used to take a quarter of every page before the page itself began.
func _notes(d: Dictionary, _width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 3)
	var acts: Array = d.get("acts", [])
	var ns: Array = d.get("notes", [])
	for i in ns.size():
		var n: Dictionary = ns[i]
		var c := str(n.get("c", ""))
		var col: Color = NOTE_COL.get(c, NOTE_COL[""])
		var card := _card_box(col.lightened(0.2), 3)
		card.add_theme_stylebox_override("panel", _slim(Gothic.card(col.lightened(0.2), 3)))
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		var g := Control.new()
		g.custom_minimum_size = Vector2(26, 26)
		g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		g.draw.connect(func(): _note_sign(g, c, Vector2(13, 13), col))
		row.add_child(g)
		var words: PackedStringArray = []
		var btns: Array = []
		_note_text(n.get("body", []), words, btns)
		var txt := " ".join(words).strip_edges()
		var lab := _brief(txt, Gothic.BONE, 16)
		lab.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(lab)
		for b in btns:
			row.add_child(_small(_btn(b)))
		if i == ns.size() - 1:
			for b in acts:
				row.add_child(_small(_btn(b)))
		card.add_child(row)
		v.add_child(card)
	if ns.is_empty() and acts.size():
		var ar := HBoxContainer.new()
		ar.alignment = BoxContainer.ALIGNMENT_END
		for b in acts:
			ar.add_child(_small(_btn(b)))
		v.add_child(ar)
	return v


func _slim(sb: StyleBox) -> StyleBox:   # R103: the same plate with less room above and below
	var s2: StyleBox = sb.duplicate()
	s2.content_margin_top = 4
	s2.content_margin_bottom = 4
	return s2


func _small(b: Button) -> Button:   # R103: a button for a one-line row
	b.add_theme_font_size_override("font_size", 14)
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for st in ["normal", "hover", "pressed", "disabled"]:
		var sb = b.get_theme_stylebox(st)
		if sb:
			var s2: StyleBox = sb.duplicate()
			s2.content_margin_top = 2
			s2.content_margin_bottom = 3
			s2.content_margin_left = 10
			s2.content_margin_right = 10
			b.add_theme_stylebox_override(st, s2)
	return b


# ------------------------------------------------------------------ The dawn page (R69)
const DAWN_SIGN := {"raid": ["rec", "hit"], "map": ["own", "map"], "road": ["own", "map"], "vil": ["own", "h-necro"],
	"corr": ["rec", "souls"], "appr": ["own", "h-ledger"], "garden": ["rec", "souls"], "wx": ["own", "wx"], "pit": ["rec", "hit"],
	"rs": ["rec", "rewrite"], "crypt": ["rec", "slain"], "bond": ["rec", "minion"], "yard": ["rec", "level"], "emb": ["vessel", "oil"],
	"upkeep": ["coin", "gold"], "dread": ["rec", "siege"], "faith": ["rec", "ending"], "god": ["rec", "ending"], "omen": ["cb", "curse"],
	"nem": ["rec", "skull"], "valley": ["own", "h-valley"], "siege": ["rec", "siege"], "rival": ["cb", "spear"], "inq": ["cb", "guard"]}
const DAWN_COL := {"ok": Color("9fc47a"), "bad": Color("d0604a"), "story": Color("c0907a"), "": Color("dccfb4")}


func _dawn(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	for g in d.get("groups", []):
		var c := str(g.get("c", ""))
		var col: Color = DAWN_COL.get(c, DAWN_COL[""])
		var card := _card_box(col, 3)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		var sg: Array = DAWN_SIGN.get(str(g.s), ["own", "gate"])
		var gl := Control.new()
		gl.custom_minimum_size = Vector2(34, 34)
		gl.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		gl.draw.connect(func():
			gl.draw_circle(Vector2(17, 17), 16, Color("0b0908"))
			gl.draw_arc(Vector2(17, 17), 16, 0, TAU, 32, col.darkened(0.3), 1.5, true)
			if sg[1] == "wx":   # a cloud
				for q in [[-5, 2, 5.5], [1, -2, 6.5], [7, 2, 5.0]]:
					gl.draw_circle(Vector2(17 + q[0], 17 + q[1]), q[2], Gothic.BONE.darkened(0.15))
				gl.draw_rect(Rect2(10, 18, 14, 4), Gothic.BONE.darkened(0.15))
			else:
				_sub_glyph(gl, sg, Vector2(17, 17), 10.0, col))
		row.add_child(gl)
		var body := VBoxContainer.new()
		body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		body.add_theme_constant_override("separation", 2)
		var head := HBoxContainer.new()
		var nm := _label(str(g.get("name", "")), col, 15, Gothic.heading_font(), false)
		nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		head.add_child(nm)
		var bodies: Array = g.get("bodies", [])
		var rest := VBoxContainer.new()
		rest.visible = false
		if str(g.get("more", "")) != "":
			var mb := Button.new()
			mb.text = "▸ " + str(g.more)
			mb.flat = true
			mb.focus_mode = Control.FOCUS_NONE
			mb.add_theme_color_override("font_color", Gothic.DIM)
			mb.add_theme_font_size_override("font_size", 13)
			mb.pressed.connect(func():
				rest.visible = not rest.visible
				mb.text = ("▾ " if rest.visible else "▸ ") + str(g.more))
			head.add_child(mb)
		if str(g.get("go", "")) != "":
			head.add_child(_btn({"a": "tab", "k": str(g.go), "label": str(g.get("open", "Open"))}))
		body.add_child(head)
		var tw := maxf(160.0, width - 34.0 - 10.0 - 26.0)
		if bodies.size():
			var words: PackedStringArray = []
			var bs: Array = []
			_note_text(bodies[0], words, bs)
			if bs.is_empty() and words.size():   # R103: the first report in two lines at most, all of it on hover
				body.add_child(_brief(" ".join(words).strip_edges(), Gothic.BONE.darkened(0.05), 15, 2))
			else:
				var first := VBoxContainer.new()
				page.render(first, bodies[0], tw)
				body.add_child(first)
		for i in range(1, bodies.size()):
			page.render(rest, bodies[i], tw)
		body.add_child(rest)
		row.add_child(body)
		card.add_child(row)
		v.add_child(card)
	return v


# ------------------------------------------------------------------ Run prep (R69)
func _prep(d: Dictionary, _width: float) -> Control:   # a kind's name, then its brews as vessels; the armed one lit
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	var nm := _label(str(d.get("name", "")), Gothic.DIM, 13, Gothic.body_font(), false)
	nm.custom_minimum_size = Vector2(96, 0)
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(nm)
	var f := HFlowContainer.new()
	f.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	f.add_theme_constant_override("h_separation", 6)
	f.add_theme_constant_override("v_separation", 6)
	var kind := str(d.get("kind", ""))
	for t in d.get("tiles", []):
		f.add_child(_prep_tile(t, kind))
	row.add_child(f)
	return row


func _prep_tile(t: Dictionary, kind: String) -> Button:   # a brew to arm: its vessel, name and stock
	var col: Color = BREW_COL.get(kind, Gothic.BONE)
	var sel := bool(t.get("sel", false))
	var n := int(t.get("n", 0))
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	b.custom_minimum_size = Vector2(150, 44)
	_tile_look(b, sel, Gothic.GOLD)
	var k = t.get("k")
	b.pressed.connect(func(): main._press("prep", k))
	main.tag_ak(b, "prep", k)
	var h := HBoxContainer.new()
	h.set_anchors_preset(Control.PRESET_FULL_RECT)
	h.offset_left = 6
	h.offset_right = -6
	h.add_theme_constant_override("separation", 6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var g := Control.new()
	g.custom_minimum_size = Vector2(26, 34)
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var vc := col if n > 0 else Gothic.DIM.darkened(0.3)
	g.draw.connect(func(): _vessel(g, kind, Vector2(13, 18), 11.0, vc))
	h.add_child(g)
	var lab := _label(str(t.get("name", "")), (Gothic.GOLD if sel else Gothic.BONE) if n > 0 else Gothic.DIM, 13, Gothic.body_font(), true)
	lab.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lab.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(lab)
	var cnt := _label("×" + str(n), col.lightened(0.2) if n > 0 else Gothic.DIM, 14, Gothic.heading_font(), false)
	cnt.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	cnt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(cnt)
	b.add_child(h)
	return b


# ------------------------------------------------------------------ The army's Command window (R70)
const CMD_SIGN := {"power": ["cb", "strike"], "dmg": ["cb", "blast"], "hp": ["own", "heart"], "res": ["rec", "minion"]}
const CMD_COL := {"power": Color("c9a24a"), "dmg": Color("d0604a"), "hp": Color("c8382e"), "res": Color("948a78")}
const ROLE_SIGN := {"vanguard": "cmd_vanguard", "striker": "cmd_striker", "mender": "cmd_mender", "reaper": "cmd_reaper", "hexer": "curse"}


func _sign_disc(g: Control, sg: Array, c: Vector2, r: float, col: Color) -> void:   # a sign on a dark disc with a rim
	g.draw_circle(c, r, Color("0b0908"))
	g.draw_arc(c, r, 0, TAU, 32, col.darkened(0.3), 1.5, true)
	if sg[1] == "heart":
		_heart(g, c, r, col)
	else:
		_sub_glyph(g, sg, c, r * 0.62, col)


func _heart(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:
	var p := c + Vector2(0, r * 0.08)
	ci.draw_circle(p + Vector2(-r * 0.24, -r * 0.16), r * 0.3, col)
	ci.draw_circle(p + Vector2(r * 0.24, -r * 0.16), r * 0.3, col)
	ci.draw_colored_polygon(PackedVector2Array([p + Vector2(-r * 0.53, -r * 0.08), p + Vector2(r * 0.53, -r * 0.08), p + Vector2(0, r * 0.55)]), col)


func _command(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	var sts: Array = d.get("stats", [])
	var gs := _grid(4 if width >= 640 else 2)
	for st in sts:
		var k := str(st.get("g", ""))
		var col: Color = CMD_COL.get(k, Gothic.BONE)
		var card := _card_box(col, 3)
		card.tooltip_text = Gothic.wrap_tip(str(st.get("tip", "")))
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		var g := Control.new()
		g.custom_minimum_size = Vector2(34, 34)
		g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var sg: Array = CMD_SIGN.get(k, ["own", "gate"])
		g.draw.connect(func(): _sign_disc(g, sg, Vector2(17, 17), 16.0, col))
		row.add_child(g)
		var col2 := VBoxContainer.new()
		col2.add_theme_constant_override("separation", 0)
		col2.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		col2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var val := _label(num(st.get("v", 0)), col.lightened(0.2), 20, Gothic.heading_font(), false)
		val.mouse_filter = Control.MOUSE_FILTER_IGNORE
		col2.add_child(val)
		var lab := _label(str(st.get("l", "")), Gothic.DIM, 12, Gothic.body_font(), true)
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		col2.add_child(lab)
		if st.has("max") and float(st.max) > 0:
			col2.add_child(_bar(clampf(float(st.v) / float(st.max), 0, 1), col, 4))
		row.add_child(col2)
		card.add_child(row)
		gs.add_child(card)
	v.add_child(gs)
	var rs := HFlowContainer.new()
	rs.add_theme_constant_override("h_separation", 6)
	rs.add_theme_constant_override("v_separation", 6)
	for r in d.get("roles", []):
		var id := str(r.get("id", ""))
		var on := bool(r.get("on", false))
		var col: Color = ROLE_COL.get(id, Gothic.BONE)
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.tooltip_text = Gothic.wrap_tip(str(r.get("tip", "")))
		b.custom_minimum_size = Vector2(132, 52)
		for stn in ["normal", "hover", "pressed", "focus"]:
			var sb := StyleBoxFlat.new()
			sb.bg_color = Color(0.16, 0.12, 0.08, 0.95) if on else (Color(0.13, 0.1, 0.08, 0.95) if stn == "hover" else Color(0.07, 0.055, 0.045, 0.95))
			sb.border_color = Gothic.GOLD if on else (col.darkened(0.2) if stn == "hover" else col.darkened(0.55))
			sb.set_border_width_all(2 if on else 1)
			sb.border_width_bottom = 3
			sb.set_corner_radius_all(4)
			b.add_theme_stylebox_override(stn, sb)
		var k := id
		b.pressed.connect(func(): main._press("afr", k))
		main.tag_ak(b, "afr", k)
		var cnt := int(r.get("n", 0))
		var frac := float(cnt) / maxf(1.0, float(r.get("all", 1)))
		var lab := str(r.get("label", ""))
		var dc := Control.new()
		dc.set_anchors_preset(Control.PRESET_FULL_RECT)
		dc.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var gk: String = ROLE_SIGN.get(id, "sgn")
		dc.draw.connect(func():
			var c := Vector2(22, 24)
			dc.draw_circle(c, 15, Color("0b0908"))
			dc.draw_arc(c, 15, 0, TAU, 32, col, 1.5, true)
			_cb_glyph(dc, gk, c, 9.0, col if cnt > 0 else Gothic.DIM.darkened(0.3))
			var hf := Gothic.heading_font()
			var bf := Gothic.body_font()
			dc.draw_string(bf, Vector2(44, 22), lab, HORIZONTAL_ALIGNMENT_LEFT, dc.size.x - 76, 14, Gothic.GOLD if on else Gothic.BONE)
			var ns := str(cnt)
			var nw := hf.get_string_size(ns, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x
			dc.draw_string(hf, Vector2(dc.size.x - 10 - nw, 26), ns, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, col.lightened(0.15))
			var br := Rect2(44, 33, dc.size.x - 54, 5)
			dc.draw_rect(br, Color("0b0908"))
			dc.draw_rect(Rect2(br.position, Vector2(br.size.x * frac, br.size.y)), col.darkened(0.1)))
		b.add_child(dc)
		rs.add_child(b)
	v.add_child(rs)
	return v


# ------------------------------------------------------------------ Loadouts (R70)
func _loadouts(d: Dictionary, width: float) -> Control:   # a card a loadout: a banner, its gear slots as pips, the army as skulls
	var los: Array = d.get("los", [])
	var gs := _grid(mini(3, los.size()) if width >= 640 else 1)
	for lo in los:
		var empty := bool(lo.get("empty", true))
		var card := _card_box(Gothic.GOLD if not empty else Color("4a3d2c"), 3)
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var v := VBoxContainer.new()
		v.add_theme_constant_override("separation", 6)
		var head := HBoxContainer.new()
		head.add_theme_constant_override("separation", 8)
		var g := Control.new()
		g.custom_minimum_size = Vector2(26, 32)
		var bc := Gothic.GOLD if not empty else Gothic.DIM.darkened(0.2)
		g.draw.connect(func():   # a hanging banner
			g.draw_line(Vector2(3, 2), Vector2(23, 2), bc.darkened(0.3), 2.0)
			g.draw_colored_polygon(PackedVector2Array([Vector2(5, 3), Vector2(21, 3), Vector2(21, 29), Vector2(13, 23), Vector2(5, 29)]), Gothic.CRIMSON if not empty else Color("2a2420"))
			g.draw_circle(Vector2(13, 12), 3.5, bc))
		head.add_child(g)
		var nm := _label(str(lo.get("name", "")), Gothic.BONE if not empty else Gothic.DIM, 16, Gothic.heading_font(), false)
		nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		nm.clip_text = true
		head.add_child(nm)
		v.add_child(head)
		if empty:
			v.add_child(_label(str(lo.get("el", "Empty")), Gothic.DIM, 13, Gothic.body_font(), false))
		else:
			var worn := int(lo.get("worn", 0))
			var slots := int(lo.get("slots", 0))
			var army := int(lo.get("army", 0))
			var pips := Control.new()
			pips.custom_minimum_size = Vector2(0, 18)
			pips.tooltip_text = Gothic.wrap_tip("%d %s · %d %s" % [worn, str(lo.get("wl", "worn")), army, str(lo.get("al", "in the army"))])
			pips.draw.connect(func():
				var x := 4.0
				for i in slots:   # gear: little shields, filled when worn
					var c := Vector2(x + 5, 9)
					var pts := PackedVector2Array([c + Vector2(-5, -6), c + Vector2(5, -6), c + Vector2(5, 0), c + Vector2(0, 6), c + Vector2(-5, 0)])
					if i < worn:
						pips.draw_colored_polygon(pts, Gothic.GOLD.darkened(0.1))
					else:
						pts.append(pts[0])
						pips.draw_polyline(pts, Gothic.DIM.darkened(0.3), 1.0)
					x += 13
				x += 8
				var bf := Gothic.body_font()
				pips.draw_circle(Vector2(x + 6, 8), 5, Gothic.BONE.darkened(0.15))
				pips.draw_circle(Vector2(x + 4, 8), 1.3, Color("0b0908"))
				pips.draw_circle(Vector2(x + 8, 8), 1.3, Color("0b0908"))
				pips.draw_string(bf, Vector2(x + 15, 13), "×" + str(army), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Gothic.BONE))
			v.add_child(pips)
		var acts := HFlowContainer.new()
		acts.add_theme_constant_override("h_separation", 4)
		for b in lo.get("acts", []):
			var bt := _btn(b)
			bt.add_theme_font_size_override("font_size", 14)
			acts.add_child(bt)
		v.add_child(acts)
		card.add_child(v)
		gs.add_child(card)
	return gs


# ------------------------------------------------------------------ A room won (R73)
func _win(d: Dictionary, _width: float) -> Control:   # the run's road, then what the fight gave, as tiles
	var L: Dictionary = d.get("l", {})
	var box := _card_box(Gothic.GOLD, 4)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	box.add_child(v)
	if bool(d.get("road", false)):
		v.add_child(_road(d))
	var g := HFlowContainer.new()
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	g.add_child(_win_tile("xp", "+%s" % num(int(d.get("xp", 0))), str(L.get("xp", "XP")), Gothic.GOLD))
	if int(d.get("ups", 0)) > 0:
		g.add_child(_win_tile("up", str(L.get("up", "Level up")), "", Gothic.GOLD.lightened(0.2)))
	var mt := _win_tile("mana", "%s/%s" % [num(int(d.get("mana", 0))), num(int(d.get("mmax", 0)))], str(L.get("mana", "Mana")), Color("6a9ae0"))
	var mv: VBoxContainer = mt.get_child(0).get_child(1)
	mv.add_child(_bar(float(d.get("mana", 0)) / maxf(1.0, float(d.get("mmax", 1))), Color("4a7ac8"), 5))
	g.add_child(mt)
	if int(d.get("gold", 0)) > 0:
		g.add_child(_win_tile("gold", "+%s" % num(int(d.get("gold", 0))), str(L.get("gold", "gold")), COIN_COL.get("gold", Gothic.GOLD)))
	for t in d.get("tro", []):
		var tt := _card_box(Color("4a3e30"), 1)
		var th := HBoxContainer.new()
		th.add_theme_constant_override("separation", 6)
		tt.add_child(th)
		th.add_child(main._pic_frame(t.get("ic", {}), 30))
		var tl := _label(str(t.get("name", "")) + ("" if int(t.get("n", 1)) <= 1 else " ×%d" % int(t.n)), Gothic.BONE, 13, Gothic.body_font(), false)
		tl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		th.add_child(tl)
		tt.tooltip_text = Gothic.wrap_tip(str(t.get("name", "")))
		g.add_child(tt)
	v.add_child(g)
	var lost := _label(str(L.get("lost", "")), Gothic.BLOOD.lightened(0.25), 12, Gothic.body_font(), true)
	lost.tooltip_text = Gothic.wrap_tip(str(L.get("lost_tip", "")))
	lost.mouse_filter = Control.MOUSE_FILTER_PASS
	v.add_child(lost)
	return box


func _win_tile(g: String, big: String, small: String, col: Color) -> PanelContainer:   # a sign on a disc, a number, its word
	var t := _card_box(col, 1)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 8)
	t.add_child(h)
	var s := Control.new()
	s.custom_minimum_size = Vector2(30, 30)
	s.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	s.draw.connect(func():
		var c := s.size / 2.0
		s.draw_circle(c, 14, Color(0.06, 0.05, 0.04))
		s.draw_arc(c, 14, 0, TAU, 32, col.darkened(0.35), 1.5, true)
		if g == "gold":
			_coin_glyph(s, "gold", c, 9.0, col)
		elif g == "mana":   # a drop
			var pts := PackedVector2Array()
			for j in 17:
				var a := PI * j / 16.0
				pts.append(c + Vector2(cos(a) * 6.5, 2.5 + sin(a) * 6.5))
			pts.append(c + Vector2(0, -10))
			s.draw_colored_polygon(pts, col)
		elif g == "up":
			_rec_glyph(s, "level", c, 9.0, col)
		else:   # xp: a four-pointed star
			var st := PackedVector2Array()
			for j in 8:
				var a := -PI / 2.0 + PI * j / 4.0
				var rr := 10.0 if j % 2 == 0 else 3.5
				st.append(c + Vector2(cos(a), sin(a)) * rr)
			s.draw_colored_polygon(st, col))
	h.add_child(s)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	v.custom_minimum_size.x = 64
	v.add_child(_label(big, Gothic.BONE, 16, Gothic.heading_font(), false))
	if small != "":
		v.add_child(_label(small, Gothic.DIM, 11, Gothic.body_font(), false))
	h.add_child(v)
	return t


func _road(d: Dictionary) -> Control:   # the run's rooms as pips on a path, the boss's face at its end
	var L: Dictionary = d.get("l", {})
	var fell := bool(d.get("fell", false))
	var rooms := int(d.get("rooms", 1))
	var room := int(d.get("room", 0))
	var done := bool(d.get("done", false))
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	var road := Control.new()   # a path of rooms: walked ones lit, this one ringed, the boss's room last
	road.custom_minimum_size = Vector2(0, 34)
	road.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	road.tooltip_text = Gothic.wrap_tip("%s %d / %d" % [str(L.get("room", "Room")), room + 1, rooms])
	road.draw.connect(func():
		var y := road.size.y / 2.0
		var step := (road.size.x - 24.0) / maxf(1.0, float(rooms - 1))
		for i in rooms - 1:
			var lit := i < room or done
			road.draw_line(Vector2(12 + i * step, y), Vector2(12 + (i + 1) * step, y), Gothic.GOLD.darkened(0.3) if lit else Color(0.2, 0.17, 0.14), 3.0)
		for i in rooms:
			var c := Vector2(12 + i * step, y)
			var cleared := (i < room if fell else i <= room) or done
			var last := i == rooms - 1
			var r := 9.0 if last else 7.0
			road.draw_circle(c, r + 2, Color(0.05, 0.04, 0.035))
			road.draw_circle(c, r, (Gothic.BLOOD.lightened(0.1) if last else Gothic.GOLD.darkened(0.1)) if cleared else Color(0.16, 0.14, 0.12))
			if i == room and fell:   # where you went down: a red cross
				road.draw_circle(c, r, Color(0.25, 0.05, 0.04))
				road.draw_line(c + Vector2(-5, -5), c + Vector2(5, 5), Gothic.BLOOD.lightened(0.35), 2.5)
				road.draw_line(c + Vector2(5, -5), c + Vector2(-5, 5), Gothic.BLOOD.lightened(0.35), 2.5)
			elif i == room and not done:
				road.draw_arc(c, r + 5, 0, TAU, 28, Gothic.GOLD, 2.0, true)
			if last:
				if not (fell and i == room):
					_rec_glyph(road, "skull", c, 5.0, Color(0.08, 0.06, 0.05) if cleared else Gothic.DIM))
	h.add_child(road)
	var bic: Dictionary = d.get("boss", {})
	if not bic.is_empty():
		var bf: Control = main._pic_frame(bic, 34)
		bf.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		h.add_child(bf)
	return h


func _fell(d: Dictionary, width: float) -> Control:   # the road broken where you fell, then what felled you
	var box := _card_box(Gothic.BLOOD, 4)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	box.add_child(v)
	if bool(d.get("road", false)):
		v.add_child(_road(d))
	var body: Array = d.get("body", [])
	if not body.is_empty():
		var b := VBoxContainer.new()
		page.render(b, body, maxf(200.0, width - 30.0))
		v.add_child(b)
	return box


# ------------------------------------------------------------------ Before the hunt (R74)
func _hunt(d: Dictionary, width: float) -> Control:   # the army as faces ringed by health, then the omens as signs
	var L: Dictionary = d.get("l", {})
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var box := _card_box(Color("6a5a40"), 4)
	var bv := VBoxContainer.new()
	bv.add_theme_constant_override("separation", 6)
	box.add_child(bv)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	var used := int(d.get("used", 0))
	var slots := int(d.get("slots", 0))
	top.add_child(_label("%s %d/%d" % [str(L.get("army", "Army")), used, slots], Gothic.GOLD, 16, Gothic.heading_font(), false))
	var mx := maxf(1.0, float(d.get("mx", 1)))
	var p := float(d.get("hp", 0)) / mx
	var hb := _bar(p, Color("b2342a") if p >= 0.35 else Color("e0703a"), 8)
	hb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.tooltip_text = Gothic.wrap_tip("%s %s / %s" % [str(L.get("health", "Health")), num(int(d.get("hp", 0))), num(int(d.get("mx", 0)))])
	top.add_child(hb)
	top.add_child(_label("%d%%" % roundi(p * 100.0), Gothic.BONE, 15, Gothic.body_font(), false))
	var down := int(d.get("down", 0))
	var hurt := int(d.get("hurt", 0))
	var note := str(L.get("whole", "")) if down == 0 and hurt == 0 else " · ".join(([("%d %s" % [down, str(L.get("down", ""))])] if down else []) + ([("%d %s" % [hurt, str(L.get("hurt", ""))])] if hurt else []))
	top.add_child(_label(note, Color("8fd08a") if down == 0 and hurt == 0 else Gothic.BLOOD.lightened(0.3), 13, Gothic.body_font(), false))
	var go := _btn({"a": "rest", "label": str(L.get("dawn", "")), "on": true})
	go.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(go)
	bv.add_child(top)
	var faces: Array = d.get("faces", [])
	if not faces.is_empty():
		var fr := HFlowContainer.new()
		fr.add_theme_constant_override("h_separation", 4)
		fr.add_theme_constant_override("v_separation", 4)
		var px := 34 if faces.size() <= int((width - 40) / 38.0) else 28
		for f in faces:
			var c := Control.new()   # a face with its health as a ring around it
			c.custom_minimum_size = Vector2(px + 6, px + 6)
			c.tooltip_text = Gothic.wrap_tip(str(f.get("tip", "")))
			c.mouse_filter = Control.MOUSE_FILTER_PASS
			var pic: Control = main._pic_frame(f.get("ic", {}), px)
			pic.position = Vector2(3, 3)
			pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
			c.add_child(pic)
			var ff := float(f.get("f", 1.0))
			c.draw.connect(func():
				var r := Rect2(Vector2.ZERO, c.size)
				c.draw_rect(r, Color(0.05, 0.04, 0.035), false, 2.0)
				var col := Color("4a4038") if ff <= 0.0 else (Color("6fbf5a") if ff >= 0.999 else (Color("b2342a") if ff >= 0.3 else Color("e0703a")))
				c.draw_rect(Rect2(0, c.size.y - 3, c.size.x * maxf(ff, 0.0), 3), col))
			fr.add_child(c)
		bv.add_child(fr)
	var extra: Array = d.get("extra", [])
	if not extra.is_empty():
		var eb := VBoxContainer.new()
		page.render(eb, extra, maxf(200.0, width - 30.0))
		bv.add_child(eb)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var band := HBoxContainer.new()   # B1: the army and the omens side by side, so the gates start higher
	band.add_theme_constant_override("separation", 8)
	band.add_child(box)
	var om: Dictionary = d.get("omen", {})
	var tm: Dictionary = d.get("tmr", {})
	if not om.is_empty() or not tm.is_empty():
		var oh := VBoxContainer.new()
		oh.custom_minimum_size.x = clampf(width * 0.3, 150.0, 230.0)
		oh.add_theme_constant_override("separation", 4)
		if not om.is_empty():
			oh.add_child(_omen_strip(str(om.get("id", "")), str(L.get("today", "")), str(om.get("name", "")), str(om.get("desc", "")), true))
		if not tm.is_empty():
			oh.add_child(_omen_strip(str(tm.get("id", "")), str(L.get("tmr", "")), str(tm.get("name", "")), "%s %s" % [str(L.get("by", "")), str(tm.get("by", ""))], false))
		band.add_child(oh)
	v.add_child(band)
	return v


func _omen_strip(id: String, head: String, name: String, desc: String, now: bool) -> PanelContainer:   # an omen on one line: its sign, its name, its effect on hover
	var col: Color = OMEN_COL.get(id, Gothic.DIM)
	var box := _card_box(col if now else col.darkened(0.4), 2)
	box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.tooltip_text = Gothic.wrap_tip("%s: %s%s" % [head, name, "\n" + desc if desc != "" else ""])
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 8)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(h)
	var g := Control.new()
	g.custom_minimum_size = Vector2(28, 28)
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): _omen_glyph(g, id, g.size / 2.0, 13.0, col if now else col.darkened(0.25)))
	h.add_child(g)
	var tv := VBoxContainer.new()
	tv.add_theme_constant_override("separation", -2)
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tv.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	tv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for x in [[head, Gothic.DIM, 11, Gothic.body_font()], [name, col.lightened(0.15) if now else Gothic.BONE.darkened(0.15), 14, Gothic.heading_font()]]:
		var l := _label(x[0], x[1], x[2], x[3], false)
		l.clip_text = true
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tv.add_child(l)
	h.add_child(tv)
	return box


const OMEN_COL := {"bloodmoon": Color("c8382e"), "paletide": Color("b8c8d8"), "ashfall": Color("e07a3a"), "eclipse": Color("8a6ad0"),
	"boneharvest": Color("d8cfbd"), "ironrain": Color("9aa4ae"), "soulstorm": Color("6ad0c8"), "longnight": Color("6a7ad0"),
	"rotbloom": Color("8fbf4a"), "choirnight": Color("e0c070")}

func _omen_glyph(ci: CanvasItem, id: String, c: Vector2, r: float, col: Color) -> void:   # each omen's sign on a night disc
	ci.draw_circle(c, r, Color(0.04, 0.035, 0.05))
	ci.draw_arc(c, r, 0, TAU, 40, col.darkened(0.45), 1.5, true)
	var m := r * 0.45   # the moon's size
	if id == "bloodmoon":
		ci.draw_circle(c, m, col)
		ci.draw_circle(c + Vector2(-m * 0.3, -m * 0.2), m * 0.22, col.darkened(0.3))
		for i in 3:
			ci.draw_line(c + Vector2(-m * 0.6 + i * m * 0.6, m), c + Vector2(-m * 0.6 + i * m * 0.6, m + r * 0.3 - i % 2 * 3), col, 1.5)
	elif id == "paletide":
		ci.draw_circle(c + Vector2(0, -r * 0.2), m * 0.8, col)
		for i in 2:
			var y := c.y + r * 0.25 + i * r * 0.22
			var pts := PackedVector2Array()
			for j in 13:
				var x := c.x - r * 0.7 + j * r * 1.4 / 12.0
				pts.append(Vector2(x, y + sin(j * 1.1) * 2.0))
			ci.draw_polyline(pts, col.darkened(0.15 * i), 1.5, true)
	elif id == "ashfall":
		ci.draw_circle(c + Vector2(0, -r * 0.3), m * 0.6, col)
		for i in 7:
			var a := float(i) * 1.7
			ci.draw_circle(c + Vector2(cos(a) * r * 0.55, r * 0.05 + fmod(i * 0.37, 1.0) * r * 0.55), 1.6, Color(0.55, 0.5, 0.48))
	elif id == "eclipse":
		for i in 12:
			var a := TAU * i / 12.0
			ci.draw_line(c + Vector2(cos(a), sin(a)) * m * 1.1, c + Vector2(cos(a), sin(a)) * m * 1.6, col, 1.5)
		ci.draw_circle(c, m * 1.05, col)
		ci.draw_circle(c, m * 0.92, Color(0.02, 0.02, 0.03))
	elif id == "boneharvest":
		var a := c + Vector2(-m, m)
		var b := c + Vector2(m, -m)
		ci.draw_line(a, b, col, 3.0)
		for e in [a, b]:
			var n := (b - a).normalized().orthogonal() * 3.0
			ci.draw_circle(e + n, 3.0, col)
			ci.draw_circle(e - n, 3.0, col)
	elif id == "ironrain":
		for i in 5:
			var x := c.x - r * 0.55 + i * r * 0.27
			var y := c.y - r * 0.5 + (i % 2) * r * 0.25
			ci.draw_line(Vector2(x, y), Vector2(x - 3, y + r * 0.6), col, 1.8)
			ci.draw_colored_polygon(PackedVector2Array([Vector2(x - 3, y + r * 0.6 + 4), Vector2(x - 6, y + r * 0.6 - 1), Vector2(x, y + r * 0.6 - 1)]), col)
	elif id == "soulstorm":
		var pts := PackedVector2Array()
		for j in 40:
			var a := j * 0.42
			pts.append(c + Vector2(cos(a), sin(a)) * (2.0 + j * r * 0.017))
		ci.draw_polyline(pts, col, 1.8, true)
	elif id == "longnight":
		ci.draw_circle(c + Vector2(-r * 0.1, 0), m, col)
		ci.draw_circle(c + Vector2(r * 0.12, -r * 0.1), m * 0.95, Color(0.04, 0.035, 0.05))
		for s in [Vector2(0.45, -0.35), Vector2(0.3, 0.4), Vector2(-0.5, -0.45)]:
			ci.draw_circle(c + s * r, 1.5, col.lightened(0.3))
	elif id == "rotbloom":
		for i in 5:
			var a := -PI / 2.0 + TAU * i / 5.0
			ci.draw_circle(c + Vector2(cos(a), sin(a)) * m * 0.75, m * 0.5, col.darkened(0.15))
		ci.draw_circle(c, m * 0.4, Color("c8a040"))
	elif id == "choirnight":   # a bell
		var pts := PackedVector2Array([c + Vector2(-m, m * 0.7), c + Vector2(-m * 0.7, -m * 0.3), c + Vector2(-m * 0.4, -m * 0.8),
			c + Vector2(m * 0.4, -m * 0.8), c + Vector2(m * 0.7, -m * 0.3), c + Vector2(m, m * 0.7)])
		ci.draw_colored_polygon(pts, col)
		ci.draw_circle(c + Vector2(0, m * 0.95), m * 0.22, col)
	else:   # no omen: a still, pale crescent
		ci.draw_arc(c, m, PI * 0.6, PI * 1.6, 16, Gothic.DIM, 2.0, true)
