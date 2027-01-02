extends RefCounted
## Native screens (R55): pages the client draws as Godot screens of their own, from the data the rules give for them
## (game/screens.gd) instead of from the page's HTML. The page keeps a {"t": "screen"} node where the screen goes;
## page.gd asks this file to fill it. Everything a screen does is a press of the same action the web page had.

const Gothic = preload("res://scripts/gothic.gd")
const Army = preload("res://scripts/screens_army.gd")
const Climb = preload("res://scripts/screens_climb.gd")
const Ledger = preload("res://scripts/screens_ledger.gd")
const Hero = preload("res://scripts/screens_hero.gd")
const Houses = preload("res://scripts/screens_houses.gd")
const War = preload("res://scripts/screens_war.gd")
const NightSigns = preload("res://scripts/night_signs.gd")
const Pack = preload("res://game/game_pack.gd")

var main: Node
var page   # page.gd, for the pieces of a card that stay laid out from HTML (an item's stat lines, set and powers)


func _init(m: Node, p) -> void:
	main = m
	page = p


func build(n: Dictionary, width: float) -> Control:
	var c := _build(n, width)
	if c != null:
		_night_marks(c)
	return c


func _build(n: Dictionary, width: float) -> Control:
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
		"item":
			return _item(d, width)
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
		"corpse":
			return _corpse(d, width)
		"doors":
			return _doors(d, width)
		"picks":
			return _picks(d, width)
		"gdn":
			return _gdn(d, width)
		"cons":
			return _cons(d, width)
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
		"board":
			return _board(d, width)
		"prep":
			return _prep(d, width)
		"aboard", "cboard", "fleshpit", "wboard", "garden":
			return Army.new(self).build(d, width)
		"lstory", "lmem", "lcoll", "lrec", "lbes", "lcodex":
			return Ledger.new(self).build(d, width)
		"skboard", "gearb", "hfboard", "brboard", "scboard", "purseb":
			return Hero.new(self).build(d, width)
		"ptboard", "crboard", "lbboard", "tpboard", "dnboard":
			return Houses.new(self).build(d, width)
		"climb", "dive":
			return Climb.new(self).build(d, width)
		"trial":
			return _trial(d, width)
		"tower":
			return _tower(d, width)
		"win":
			return _win(d, width)
		"fallen":
			return _fallen(d)
		"event":
			return _event(d)
		"siegen":
			return _siegen(d, width)
		"fell":
			return _fell(d, width)
		"hunt":
			return _hunt(d, width)
		"gboard":
			return _gboard(d, width)
		"gpan":
			return _gpan(d, width)
		"warb":
			return War.new(self).build(d, width)
		"trialb":
			return _trialb(d)
	return null


# ------------------------------------------------------------------ pieces
func _icon_ids(d, out: Array = []) -> Array:
	if d is Dictionary:
		for ik in ["ic", "boss"]:   # a road's last door shows its boss's face
			if d.get(ik) is Dictionary and str(d[ik].get("k", "")) != "":
				out.append(str(d[ik].k))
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


## A big number at a glance: 9,480, then 41K, 1.05M (Turkish: 41 B, 1,05 Mn). The whole number belongs on hover.
func short(x) -> String:
	var v := roundf(float(x))
	if absf(v) < 9999.5:
		return num(v)
	var tr: bool = main.state.get("lang", "en") == "tr"
	var at := 0
	while absf(v) >= 999.5 and at < 3:
		v /= 1000.0
		at += 1
	var places := 0 if at == 1 or absf(v) >= 99.95 else (1 if absf(v) >= 9.995 else 2)
	var out := String.num(v, places)
	return out.replace(".", ",") + " " + ["", "B", "Mn", "Mr"][at] if tr else out + ["", "K", "M", "B"][at]


func _label(txt: String, c: Color, px := Gothic.TEXT, font: Font = null, wraps := true) -> Label:
	page.made += 1   # R86
	var l := Label.new()
	l.text = page._nums(txt)
	l.add_theme_color_override("font_color", Gothic.readable(c))
	l.add_theme_font_size_override("font_size", px)
	if font:
		l.add_theme_font_override("font", font)
		if font == Gothic.heading_font():
			l.language = Gothic.tongue(txt)
	if wraps:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


## R103: a text kept to its first sentence on at most `lines` lines (cut with an ellipsis); the whole text shows on
## hover. Long explanations stay one hover away instead of filling the page.
func _brief(txt: String, c: Color, px := Gothic.NOTE, lines := 1, font: Font = null) -> Label:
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
			h.draw_string(f, Vector2(5.5, 18), "?", HORIZONTAL_ALIGNMENT_CENTER, 13, Gothic.TEXT, Gothic.GOLD))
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
	btn.add_theme_font_size_override("font_size", Gothic.TEXT)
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


func _sub(txt: String) -> Label:   # a small heading inside a screen
	var l := _label(txt, Gothic.GOLD, Gothic.TEXT, Gothic.heading_font())
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0, 0, 0, 0)
	sb.content_margin_top = 10
	sb.content_margin_bottom = 2
	l.add_theme_stylebox_override("normal", sb)
	return l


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
		var fr: Control = Gothic.hint(main._pic_frame(ic, 64), str(c.get("name", "")) + "\n" + " · ".join(PackedStringArray(c.get("tags", []))))
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	col.add_child(_label(str(c.get("name", "")), tc.lerp(Gothic.BONE, 0.15), Gothic.NAME, Gothic.heading_font()))
	col.add_child(_label(" · ".join(PackedStringArray(c.get("tags", []))), Gothic.DIM, Gothic.NOTE))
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
		foot.add_child(_label(str(c.state), Gothic.DIM, Gothic.NOTE, null, false))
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


func _price_row(n: float, coin := "gold", poor := false, px := Gothic.NOTE) -> HBoxContainer:   # a coin and the number
	var r := HBoxContainer.new()
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.add_theme_constant_override("separation", 4)
	Gothic.hint(r, L_UiSigns.coin(coin))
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


func _sign_box(sg: Array, px: float, col: Color, tip := "") -> Control:   # a drawn sign as a control
	var g := Control.new()
	g.custom_minimum_size = Vector2(px, px)
	g.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func(): match_sign(g, str(sg[0]), str(sg[1]), Vector2(px, px) * 0.5, px * 0.38, col))
	return g if tip == "" else Gothic.hint(g, tip)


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
	var lab := _label(nm, col if not dim else col.lerp(Gothic.DIM, 0.6), Gothic.NOTE, bf)
	lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lab.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lab.size_flags_vertical = Control.SIZE_EXPAND_FILL
	lab.max_lines_visible = 2
	lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	lab.add_theme_constant_override("line_spacing", TILE_GAP)
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fit(lab)
	v.add_child(lab)
	var h := 6.0 + (pic + 8.0 if not ic.is_empty() else (pic * 0.75 + 4.0 if t.has("g") else 0.0)) + 39.0 + 5.0
	if t.has("sub2"):
		var s2 := _label(str(t.sub2), Gothic.DIM, Gothic.NOTE, bf, false)
		s2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		s2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(s2)
		h += 17.0
	if t.has("price"):
		var two := float(t.get("dust", 0.0)) > 0.0
		var pr := _price_row(float(t.price), str(t.get("coin", "gold")), bool(t.get("poor", false)), Gothic.NOTE)
		if two:
			pr.add_child(_price_row(float(t.dust), "dust", false, Gothic.NOTE))
			pr.get_child(-1).mouse_filter = Control.MOUSE_FILTER_IGNORE
		pr.mouse_filter = Control.MOUSE_FILTER_IGNORE   # the tile says what it is for, all over it
		v.add_child(pr)
		h += 21.0
	elif str(t.get("sub", "")) != "":
		var sl := _label(str(t.sub), Color("8fd08a") if own else Gothic.DIM, Gothic.NOTE, bf, false)
		sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sl.clip_text = true
		sl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(sl)
		h += 21.0
	b.custom_minimum_size = Vector2(w, h)
	if float(t.get("n", 1.0)) > 1.0:
		var nl := _over_label(b, "×" + num(t.n), Gothic.BONE, Gothic.NOTE, Rect2(6, 3, 0, 16), Gothic.heading_font())
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	if t.has("rank"):
		var rl := _over_label(b, str(t.rank), _rank_col(int(t.get("ri", 0))), Gothic.NOTE, Rect2(7, 3, 0, 16), Gothic.heading_font())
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
	var nl := _label(str(s.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	nl.clip_text = true
	nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(nl)
	if s.has("slots"):
		words.add_child(_label(str(s.slots), Gothic.DIM, Gothic.NOTE, null, false))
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
		foot.add_child(_label(str(s.state), Color("8fd08a"), Gothic.NOTE, null, false))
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
		v.add_child(_label(str(d.note.m), main.BAD if str(d.note.c) == "bad" else main.OK, Gothic.TEXT))


# ------------------------------------------------------------------ the Bone Market
func _market(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var purse := [_price_row(float(d.get("gold", 0)), "gold", false, Gothic.NAME)]
	if d.has("ess"):
		var er := _price_row(float(d.ess), "ess", false, Gothic.NAME)
		purse.push_front(er)
	v.add_child(_head_row(_head_hint(Gothic.heading(str(d.get("title", "")), Gothic.HEAD), str(d.get("lede", ""))), purse))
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
		v.add_child(_label(str(d.bag_note), main.BAD, Gothic.TEXT))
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
		v.add_child(_label(str(d.trophies_empty), Gothic.DIM, Gothic.TEXT))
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
		v.add_child(_label(str(d.gear_empty), Gothic.DIM, Gothic.TEXT))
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
	var nl := _label(str(t.get("name", "")), Gothic.BONE, Gothic.NOTE, Gothic.body_font())
	nl.max_lines_visible = 2
	nl.custom_minimum_size.y = 40
	nl.add_theme_constant_override("line_spacing", TILE_GAP)
	nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(nl)
	var cl := _label("×" + num(t.get("n", 0)), Gothic.GOLD, Gothic.NOTE, Gothic.heading_font(), false)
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
		v.add_child(_label(str(d.bag_note), main.BAD, Gothic.TEXT))
	if d.has("forge_empty"):
		v.add_child(_label(str(d.forge_empty), Gothic.DIM, Gothic.TEXT))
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
		row.add_child(_sign_box(r.g, 44, tc, str(r.get("name", "")) + "\n" + str(r.get("what", ""))))
	else:
		row.add_child(Gothic.hint(_glyph({"kind": "gate", "rank": r.rank, "ri": r.ri}, 44), L_UiSigns.rank(str(r.rank))))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	col.add_child(_label(str(r.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
	col.add_child(_label(str(r.get("what", "")), tc.lerp(Gothic.BONE, 0.15), Gothic.NOTE))
	var line := HBoxContainer.new()
	line.add_theme_constant_override("separation", 10)
	col.add_child(line)
	var have := float(r.get("have", 0))
	var need := maxf(1.0, float(r.get("need", 1)))
	line.add_child(_sign_box(["rec", "skull"], 18, Gothic.BONE if have >= need else Gothic.DIM, L_UiSigns.word("trophies")))
	line.add_child(Gothic.hint(_label("%d/%d" % [int(have), int(need)], Color("8fd08a") if have >= need else Gothic.DIM, Gothic.NOTE, null, false), L_UiSigns.word("trophies")))
	line.add_child(_price_row(float(r.get("price", 0)), "gold", bool(r.get("poor", false))))
	for t in r.get("slots", []):
		row.add_child(_slot_btn(t))
	return card


func _mk_altar(d: Dictionary, v: Container, width: float) -> void:
	v.add_child(_sub_q(str(d.get("altar_h", "")), str(d.get("altar_q", ""))))
	if d.has("altar_empty"):
		v.add_child(_label(str(d.altar_empty), Gothic.DIM, Gothic.TEXT))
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
		v.add_child(_label(str(d.sp_note), Gothic.DIM, Gothic.TEXT))
	if d.has("sp_empty"):
		v.add_child(_label(str(d.sp_empty), Gothic.DIM, Gothic.TEXT))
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
				row.add_child(Gothic.hint(main._pic_frame(s.ic, 34), str(s.name) + "\n" + str(s.desc)))
			var col := VBoxContainer.new()
			col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			col.add_theme_constant_override("separation", 0)
			col.add_child(_label(str(s.name), Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
			col.add_child(_brief(str(s.desc), Gothic.DIM, Gothic.NOTE))
			row.add_child(col)
			row.add_child(_small(_btn(s.btn)))
			v.add_child(card)
	if d.has("wisps"):
		v.add_child(_sub(str(d.wisps_h)))
		v.add_child(_label(str(d.wisps), Gothic.BONE.darkened(0.15), Gothic.NOTE))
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
		var fr: Control = Gothic.hint(main._pic_frame(p.ic, 56), str(p.get("name", "")))
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		head.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	head.add_child(col)
	var nl := _label("%s · %s" % [str(p.get("name", "")), str(p.get("kit", ""))] if str(p.get("kit", "")) != "" else str(p.get("name", "")), Gothic.BONE, Gothic.NAME, Gothic.heading_font())
	col.add_child(nl)
	for w in p.get("powers", []):
		var r := HBoxContainer.new()
		r.add_theme_constant_override("separation", 8)
		var sg := _sign_box(w.g, 22, Gothic.GOLD)
		sg.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		sg.tooltip_text = str(w.slot)
		sg.mouse_filter = Control.MOUSE_FILTER_PASS
		r.add_child(sg)
		var tl := _label(str(w.t), Gothic.BONE.darkened(0.12), Gothic.NOTE)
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
		v.add_child(_label(str(p.get("bind_h", "")), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font()))
		v.add_child(_shelf(p.bind, iw, 88.0, 44.0))
	return card


# ------------------------------------------------------------------ the black market
func _bmarket(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.add_child(_head_hint(Gothic.heading(str(d.get("title", "")), Gothic.HEAD), str(d.get("q", ""))))
	if d.has("shut"):
		var r := HBoxContainer.new()
		r.add_theme_constant_override("separation", 12)
		var sl := _label(str(d.shut), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font())
		sl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r.add_child(sl)
		var p := _pips(int(d.pips[0]), int(d.pips[1]), Gothic.GOLD, 18.0)   # the days gone since it was last here
		Gothic.hint(p, L_UiSigns.word("stall"))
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
	var sg := _sign_box(t.g, 60, (Gothic.GOLD if open and not used else Gothic.BONE.darkened(0.35)), str(t.get("name", "")) + "\n" + str(t.get("take", "")))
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
	var nl := _label(str(t.get("name", "")), Gothic.BONE if not used else Gothic.DIM, Gothic.TEXT, Gothic.heading_font())
	nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(nl)
	var tl := _label(str(t.get("take", "")), Gothic.DIM.lightened(0.15), Gothic.NOTE)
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
static var ROLE_COL := {"vanguard": Color(L_UiIcons.ROLE_HEX.vanguard), "striker": Color(L_UiIcons.ROLE_HEX.striker), "mender": Color(L_UiIcons.ROLE_HEX.mender), "reaper": Color(L_UiIcons.ROLE_HEX.reaper), "hexer": Color(L_UiIcons.ROLE_HEX.hexer)}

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
	var l := _label(txt.substr(0, 1) if short else txt, Color("c9a8f0") if mk else Gothic.BONE, Gothic.NOTE if short else Gothic.NOTE, null, false)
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
	cam.position = Vector3(0, h * 0.8, h * 3.0)   # room for a hat or horns over its height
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
	var at := fmod(Time.get_ticks_msec() / 14000.0, 1.0) * TAU - 0.5   # by the clock: a page drawn again does not turn it back
	spin.rotation.y = at
	var tw := spin.create_tween().set_loops()
	tw.tween_property(spin, "rotation:y", at + TAU, 14.0).from(at)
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
		face.add_child(Gothic.hint(main._pic_frame(ic, 96), "%s, %s" % [m.nick, m.title]))
	face.add_child(_bar(float(m.hp) / maxf(1.0, float(m.maxHp)), _hp_col(m)))
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 4)
	bb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(bb)
	var nm := HBoxContainer.new()
	nm.add_theme_constant_override("separation", 8)
	nm.add_child(_label(str(m.nick), Gothic.GOLD, Gothic.HEAD, Gothic.heading_font(), false))
	var ti := _label(str(m.title), Gothic.DIM, Gothic.TEXT)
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
	side.add_child(Gothic.hint(_label(str(m.rank), rc, Gothic.HEAD, Gothic.heading_font(), false), L_UiSigns.rank(str(m.rank))))
	side.add_child(_label(str(int(m.lvl)), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false))
	var role := _label(str(m.role_l).substr(0, 3), ROLE_COL.get(str(m.role), Gothic.DIM), Gothic.NOTE, null, false)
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
	var nm := _label(str(m.nick), Gothic.GOLD if m.get("open", false) else Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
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
		var fr: Control = Gothic.hint(main._pic_frame(ic, 32), "%s, %s" % [m.nick, m.title])
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(fr)
	var rk := _label(str(m.rank), _rank_col(int(m.get("rankI", 0))), Gothic.TEXT, Gothic.heading_font(), false)
	rk.custom_minimum_size.x = 18
	Gothic.hint(rk, L_UiSigns.rank(str(m.rank)))
	row.add_child(rk)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 1)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var nm := _label("%s  ·  %s %d" % [m.nick, main.T("Lv"), int(m.lvl)], Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	nm.clip_text = true
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nm.custom_minimum_size.x = 60
	nm.tooltip_text = Gothic.wrap_tip("%s, %s" % [m.nick, m.title])
	nm.mouse_filter = Control.MOUSE_FILTER_PASS
	col.add_child(nm)
	var meta := HFlowContainer.new()   # role, health and traits wrap rather than widen the row (R64)
	meta.add_theme_constant_override("h_separation", 6)
	meta.add_theme_constant_override("v_separation", 2)
	meta.add_child(_label(str(m.role_l), ROLE_COL.get(str(m.role), Gothic.DIM), Gothic.NOTE, null, false))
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


# ------------------------------------------------------------------ an item card anywhere (the bag, worn gear, forges)
func _item(c: Dictionary, width: float) -> Control:
	if c.has("spoil"):
		return _spoil(c)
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
		var fr: Control = Gothic.hint(main._pic_frame(ic, 64), str(c.get("name", "")) + "\n" + " · ".join(PackedStringArray(c.get("tags", []))))
		fr.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		row.add_child(fr)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 3)
	row.add_child(col)
	var nm := _label(str(c.get("name", "")), tc.lerp(Gothic.BONE, 0.15), Gothic.NAME, Gothic.heading_font())
	col.add_child(nm)
	col.add_child(_label(" · ".join(PackedStringArray(c.get("tags", []))), Gothic.DIM, Gothic.NOTE))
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
	Gothic.hint(badge, L_UiSigns.rank(str(d.get("rank", ""))))
	row.add_child(badge)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	col.add_theme_constant_override("separation", 0)
	row.add_child(col)
	col.add_child(_label(str(d.get("name", "")), Gothic.BONE if not locked else Gothic.DIM, Gothic.HEAD, Gothic.heading_font(), false))
	if locked:
		col.add_child(_label("%s · %s %d" % [main.T("Sealed"), main.T("Lv"), int(d.get("unlock", 0))], Gothic.DIM, Gothic.NOTE, null, false))
	elif str(d.get("boss", "")) != "":
		col.add_child(_label(str(d.boss), Gothic.BONE.darkened(0.2), Gothic.NOTE, null, false))
	var ic: Dictionary = d.get("ic", {})
	if not ic.is_empty():
		var fr: Control = Gothic.hint(main._pic_frame(ic, 76), str(d.get("boss", "")))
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
	var tall: bool = tiles.any(func(t): return bf.get_string_size(str(t.get("name", "")), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM).x > w - 6.0)
	for t in tiles:
		g.add_child(_gate_arch(t, w, 170.0 if tall else 154.0))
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
	var lead := bool(t.get("lead", false))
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
		if lead:   # the lantern of the night to come
			var p := Vector2(door.size.x - 13.0, 14.0)
			door.draw_circle(p, 9.0, Color(1.0, 0.72, 0.3, 0.22))
			door.draw_circle(p, 4.5, Color(1.0, 0.8, 0.45))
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
	var rk := _over_label(b, str(t.get("rank", "")), rc if not shut else Gothic.DIM, Gothic.NAME, Rect2(0, 0, 0, 24), Gothic.heading_font())
	rk.add_theme_color_override("font_outline_color", Color("0b0908"))
	rk.add_theme_constant_override("outline_size", 6)
	var nm := _over_label(b, str(t.get("name", "")), Gothic.GOLD if sel else (Gothic.BONE if not shut else Gothic.DIM), Gothic.NOTE, Rect2(2, 98, 0, 36.0 if h > 160.0 else 21.0), Gothic.body_font())
	nm.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	nm.max_lines_visible = 2
	nm.add_theme_constant_override("line_spacing", TILE_GAP)
	var lv := str(t.get("lv", "")) if shut else str(int(t.get("rec", 0))) + "+"
	if lv != "":
		_over_label(b, "%s %s" % [main.T("Lv"), lv], Gothic.DIM if shut else DANGER_COL.get(str(t.get("dk", "")), Gothic.BONE), Gothic.NOTE, Rect2(0, h - 35.0, 0, 19), Gothic.body_font())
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
	l.add_theme_constant_override("line_spacing", TILE_GAP)
	_fit(l)
	on.add_child(l)
	return l


## B8: a name on a tile is shown whole: where it does not fit at its size it steps down to Gothic.NUM, once.
const TILE_GAP := -6   # between a tile's two lines of words
func _fit(l: Label) -> Label:
	var px := l.get_theme_font_size("font_size")
	if px != Gothic.NOTE and px != Gothic.TEXT:
		return l
	var again := func():
		if l.size.x < 8.0:
			return
		var use := px
		while use > Gothic.NUM and not _holds(l, use):
			use = Gothic.NUM if use == Gothic.NOTE else Gothic.NOTE
		if l.get_theme_font_size("font_size") != use:
			l.add_theme_font_size_override("font_size", use)
	l.resized.connect(again)
	l.ready.connect(again)
	return l


func _holds(l: Label, px: int) -> bool:   # whether the label's box holds all its words at that size
	var f := l.get_theme_font("font")
	if l.autowrap_mode == TextServer.AUTOWRAP_OFF:
		return f.get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x <= l.size.x + 0.5
	var gap := l.get_theme_constant("line_spacing")
	var rows := maxi(1, int((l.size.y + gap) / (f.get_height(px) + gap)))
	if l.max_lines_visible > 0:
		rows = mini(rows, l.max_lines_visible)
	var need := 1
	var line := ""
	for w in l.text.split(" ", false):
		if f.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > l.size.x:
			return false
		var longer := w if line == "" else line + " " + w
		if f.get_string_size(longer, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > l.size.x:
			need += 1
			longer = w
		line = longer
	return need <= rows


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
	var nl := _label(str(d.get("name", "")), Gothic.BONE if not shut else Gothic.DIM, Gothic.HEAD, Gothic.heading_font())
	nl.tooltip_text = Gothic.wrap_tip(str(d.get("blurb", "")))
	nl.mouse_filter = Control.MOUSE_FILTER_PASS
	nv.add_child(nl)
	nv.add_child(_label(str(d.get("boss", "")) if not d.has("keys") else str(d.get("blurb", "")), Gothic.DIM, Gothic.NOTE))
	var hf := HFlowContainer.new()
	hf.add_theme_constant_override("h_separation", 10)
	hf.add_theme_constant_override("v_separation", 0)
	nv.add_child(hf)
	if shut:
		hf.add_child(_label(str(d.get("shutw", "")), Gothic.BLOOD.lightened(0.25), Gothic.NOTE, null, false))
	else:
		hf.add_child(_label(str(d.get("danger", "")), DANGER_COL.get(str(d.get("dk", "")), Gothic.BONE), Gothic.NOTE, null, false))
	if d.has("leadw") and not shut:
		hf.add_child(_label(str(d.leadw), Gothic.GOLD, Gothic.NOTE, null, false))
	if d.has("recw"):
		hf.add_child(_label(str(d.recw), Gothic.BONE.darkened(0.1), Gothic.NOTE, null, false))
	if d.has("best"):
		hf.add_child(_label(str(d.best), Gothic.DIM, Gothic.NOTE, null, false))
	if d.has("enter") and not shut:
		v.add_child(_ways_in(d, iw))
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
		mb.add_theme_font_size_override("font_size", Gothic.NOTE)
		mb.add_theme_color_override("font_color", Gothic.GOLD.darkened(0.1))
		for st in ["normal", "hover", "pressed", "focus"]:
			mb.add_theme_stylebox_override(st, StyleBoxEmpty.new())
		foot.add_child(mb)
	var prep: Array = d.get("prep", [])
	if not prep.is_empty():
		var pr := HBoxContainer.new()
		pr.add_theme_constant_override("separation", 8)
		var ph := _head_hint(_label(str(d.get("preph", "")), Gothic.DIM, Gothic.NOTE, null, false), str(d.get("prepq", "")))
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


## The ways into a gate: the run by day and the walk by night, and the sweep; what the campaign waits for in gold.
## Side by side while every name has its line. If not, the one that leads on gets a row to itself, over the others.
func _ways_in(d: Dictionary, w: float) -> Control:
	var ways := []
	for k in ["enter", "night", "sweep"]:
		if d.has(k):
			ways.append([d[k], "moon" if str(d[k].a) in ["nightpick", "nightshut"] else ("sun" if k == "enter" else "")])
	var long := func(x: Array) -> float: return Gothic.strong_font().get_string_size(str(x[0].label), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME).x + 2.0
	var room := func(x: Array, n: int) -> float:   # for the name, with n in the row
		var signs := _brings_of(x[0]).size()
		return (w - 8.0 * (n - 1)) / n - (62.0 if x[1] != "" else 24.0) - (signs * NIGHT_W + 10.0 if signs > 0 else 0.0)
	var rows := [ways]
	if ways.size() > 1 and ways.any(func(x): return long.call(x) > room.call(x, ways.size())):
		var first: Array = ways.filter(func(x): return x[0].get("primary", false)).slice(0, 1)
		if first.is_empty():
			first = ways.slice(0, 1)
		rows = [first, ways.filter(func(x): return x != first[0])]
	var all := VBoxContainer.new()
	all.add_theme_constant_override("separation", 8)
	for line: Array in rows:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		all.add_child(row)
		for x in line:
			row.add_child(_way_in(x, room.call(x, line.size()), long.call(x)))
	return all


## One of them: [what the rules say of it, its sign], and the room its name has and wants.
func _way_in(x: Array, room: float, long: float) -> Button:
	var b: Dictionary = x[0]
	var on := bool(b.get("on", true))
	var hot := on and bool(b.get("primary", false))
	var btn := Button.new()
	btn.focus_mode = Control.FOCUS_NONE
	btn.disabled = not on
	var brings := _brings_of(b)
	btn.tooltip_text = Gothic.wrap_tip("\n".join([str(b.get("tip", ""))] + brings.map(func(s): return s.tip)).strip_edges())
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.custom_minimum_size.y = 54
	if hot:
		btn.add_theme_stylebox_override("normal", main._sel_box)
	var a := str(b.a)
	var k = b.get("k")
	btn.pressed.connect(func(): main._press(a, k))
	main.tag_ak(btn, a, k)
	btn.set_meta("night", true)
	var h := HBoxContainer.new()
	h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	h.offset_left = 10
	h.offset_right = -10
	h.alignment = BoxContainer.ALIGNMENT_CENTER
	h.add_theme_constant_override("separation", 10)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn.add_child(h)
	var col: Color = Gothic.OFF if not on else (Gothic.GOLD if hot else Gothic.BONE)
	if x[1] != "":
		var g := Control.new()
		g.custom_minimum_size = Vector2(28, 28)
		g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		g.draw.connect(func(): _day_night(g, str(x[1]), Vector2(14, 14), 12.0, col))
		h.add_child(g)
	var l := _label(str(b.label), col, Gothic.NAME, Gothic.strong_font(), true)
	l.size_flags_horizontal = Control.SIZE_SHRINK_CENTER if x[1] == "" else Control.SIZE_FILL
	l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.custom_minimum_size.x = minf(room, long)
	if long > room:   # two lines
		btn.custom_minimum_size.y = 68
	h.add_child(l)
	if not brings.is_empty():
		h.add_child(_night_strip(brings, not on))
	return btn


# ------------------------------------------------------------------ what a press of the day brings for the night (R119)
const NIGHT_W := 20.0   # the room of one small sign

## Its signs: [{k, on, tip}]. A way down shows who goes with you; any other press what it earns.
func _brings_of(b: Dictionary) -> Array:
	var out := []
	if str(b.a) == "nightpick":
		if str(b.get("god", "")) != "":
			out.append({"k": b.god, "on": b.get("on", true), "tip": main.T(Pack.GODS[b.god].n) + ": " + main.T(Pack.GODS[b.god].s)})
		if str(b.get("gift", "")) != "":
			out.append({"k": "stair", "on": b.get("on", true), "tip": main.T("{n} has something ready for you.").format({"n": b.gift})})
		return out
	for x in Pack.brings(str(b.a), b.get("k")):
		out.append({"k": x.k, "on": x.on, "tip": main.T("For the night: " + x.n + ".") + ("" if x.on else " " + main.T("No more of it today."))})
	return out


func _night_strip(signs: Array, shut := false) -> Control:
	var g := Control.new()
	g.custom_minimum_size = Vector2(signs.size() * NIGHT_W, NIGHT_W)
	g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.draw.connect(func():
		for i in signs.size():
			NightSigns.draw(g, signs[i].k, Vector2((i + 0.5) * NIGHT_W, g.size.y / 2.0), 8.0, Gothic.GOLD if signs[i].on and not shut else Gothic.OFF))
	return g


## Every button on a page that earns something wears its sign at its right edge, a tile in its corner.
func _night_marks(page_: Control) -> void:
	for b: Button in page_.find_children("*", "Button", true, false):
		if not b.has_meta("ak") or b.has_meta("night"):
			continue
		var ak := str(b.get_meta("ak"))
		var a := ak.get_slice(":", 0)
		var signs := _brings_of({"a": a, "k": ak.substr(a.length() + 1)}) if a != "nightpick" else []
		if signs.is_empty():
			continue
		b.set_meta("night", true)
		b.tooltip_text = (b.tooltip_text + "\n" + "\n".join(signs.map(func(s): return s.tip))).strip_edges()
		var g := _night_strip(signs, b.disabled)
		b.add_child(g)
		if b.text == "":
			g.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT, Control.PRESET_MODE_MINSIZE)
			continue
		g.set_anchors_and_offsets_preset(Control.PRESET_CENTER_RIGHT, Control.PRESET_MODE_MINSIZE, 8)
		for st in ["normal", "hover", "pressed", "disabled"]:
			var sb: StyleBox = (b.get_theme_stylebox(st) if b.has_theme_stylebox_override(st) else main._ui.theme.get_stylebox(st, "Button")).duplicate()
			sb.content_margin_right = sb.content_margin_left + g.custom_minimum_size.x + 2.0
			b.add_theme_stylebox_override(st, sb)


func _day_night(ci: CanvasItem, k: String, c: Vector2, r: float, col: Color) -> void:
	if k == "sun":
		ci.draw_circle(c, r * 0.48, col)
		for i in 8:
			var d := Vector2.from_angle(i * TAU / 8.0)
			ci.draw_line(c + d * r * 0.68, c + d * r, col, 2.0, true)
	else:   # a crescent
		var pts := PackedVector2Array()
		for i in 15:
			pts.append(c + Vector2.from_angle(deg_to_rad(60.0 + i * 240.0 / 14.0)) * r * 0.95)
		for i in 11:
			pts.append(c + Vector2(r * 0.42, 0) + Vector2.from_angle(deg_to_rad(265.0 - i * 170.0 / 10.0)) * r * 0.82)
		ci.draw_colored_polygon(pts, col)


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
	var l := _label(str(h.get("name", "")) + (" · " + str(h.rec) if str(h.get("rec", "")) != "" else ""), (Gothic.GOLD if sel else Gothic.BONE) if on else Gothic.DIM.darkened(0.25), Gothic.NOTE, Gothic.body_font(), false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.clip_text = true
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(l)
	return b


# ------------------------------------------------------------------ the Necropolis (R56 part C)
const ROMAN := ["I", "II", "III", "IV", "V", "VI", "VII"]


# ------------------------------------------------------------------ the town (B2)
# The siege as one strip that opens, every building as a picture, the picked one's card, the town's dread.
func _town(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var dr := _price_row(float(d.get("dust", 0)), "dust", false, Gothic.NAME)
	v.add_child(_head_row(_head_hint(Gothic.heading(str(d.get("title", "")), Gothic.HEAD), str(d.get("q", ""))), [dr]))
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
	var nl := _over_label(b, str(t.get("name", "")), Gothic.GOLD if sel else (Gothic.BONE if lv > 0 else Gothic.DIM), Gothic.NOTE, Rect2(3, 64, 0, 18), Gothic.body_font())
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
	head.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var line := HFlowContainer.new()   # a long name and a dear price: the price takes a line of its own
	line.add_theme_constant_override("h_separation", 12)
	line.add_theme_constant_override("v_separation", 6)
	line.add_child(head)
	v.add_child(line)
	head.add_child(_head_hint(_label(str(d.get("name", "")), Gothic.BONE, Gothic.NAME, Gothic.heading_font(), false), str(d.get("desc", ""))))
	head.add_child(_pips(lv, mx, Gothic.BLOOD if dmg else Gothic.GOLD))
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(gap)
	if d.has("btn"):
		var pay := HBoxContainer.new()
		pay.add_theme_constant_override("separation", 12)
		if d.has("gold"):
			pay.add_child(_price_row(float(d.gold), "gold", bool(d.get("poor_g", false)), Gothic.TEXT))
		if float(d.get("dustc", 0.0)) > 0.0:
			pay.add_child(_price_row(float(d.dustc), "dust", bool(d.get("poor_d", false)), Gothic.TEXT))
		pay.add_child(_btn(d.btn))
		pay.size_flags_horizontal = Control.SIZE_EXPAND | Control.SIZE_SHRINK_END
		line.add_child(pay)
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
			var lead := _label(str(now[i][0]), Gothic.GOLD.darkened(0.1), Gothic.NOTE, null, false)
			lead.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
			g.add_child(lead)
			var tl := _label(str(now[i][1]), Gothic.BONE if i == 0 else Gothic.BONE.darkened(0.22), Gothic.NOTE)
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
	var tl := _label(str(d.get("title", "")), Gothic.BLOOD.lightened(0.35) if warned else Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	words.add_child(tl)
	if d.has("tier"):
		words.add_child(_label(str(d.tier), Gothic.BONE.darkened(0.2), Gothic.NOTE, null, false))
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
	v.add_child(_label(str(d.get("works_h", "")), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font()))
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
		var num_l := _label(ROMAN[i] if i < ROMAN.size() else str(i + 1), Gothic.BLOOD.lightened(0.1), Gothic.NAME, Gothic.heading_font(), false)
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
		v.add_child(_label(str(d.get("road", "")), Gothic.BLOOD.lightened(0.2), Gothic.NOTE))
		return
	var rr := HFlowContainer.new()
	rr.add_theme_constant_override("h_separation", 6)
	rr.add_theme_constant_override("v_separation", 6)
	for b in d.get("roads", []):
		rr.add_child(_small(_btn(b)))
	v.add_child(rr)
	v.add_child(_label(str(d.get("road", "")), Gothic.DIM, Gothic.NOTE))


func _foe(f: Dictionary, px := 44) -> Control:   # a siege foe: its face and how many; its name and kit on hover
	var boss: bool = f.get("boss", false)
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
		_over_label(c, "?", Gothic.DIM, Gothic.TITLE, Rect2(0, 0, 0, px), Gothic.heading_font())
	if int(f.get("n", 1)) > 1:
		var nl := _over_label(c, "×%d" % int(f.n), Gothic.BONE, Gothic.NOTE, Rect2(4, px - 14, 0, 18), Gothic.heading_font())
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		nl.add_theme_color_override("font_outline_color", Color("0b0908"))
		nl.add_theme_constant_override("outline_size", 5)
	return c


# ------------------------------------------------------------------ the night of a siege (R118)
var _siege_open := "wall"   # which of the two drawers is open, and whether all of it shows: not kept in the save
var _siege_all := false

func _siegen(d: Dictionary, width: float) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	# how strong they are, and to the wall
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	v.add_child(top)
	top.add_child(_sign_box(["rec", "siege"], 34, Gothic.BLOOD.lightened(0.25), str(d.get("title", ""))))
	var tv := VBoxContainer.new()
	tv.add_theme_constant_override("separation", -2)
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tv.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	tv.add_child(_label(str(d.get("title", "")), Gothic.BLOOD.lightened(0.35), Gothic.NAME, Gothic.heading_font(), false))
	tv.add_child(_label(str(d.get("tier", "")), Gothic.BONE, Gothic.NOTE))
	top.add_child(tv)
	top.add_child(_hint(str(d.get("tip", ""))))
	top.add_child(_btn(d.go))
	# who comes: two waves to a line
	var wg := _grid(2)
	wg.add_theme_constant_override("v_separation", 2)
	v.add_child(wg)
	var waves: Array = d.get("waves", [])
	var face := 28 if waves.any(func(w): return w.size() > 5) else 34   # six still stand on one line
	for i in waves.size():
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 4)
		row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var n := _label(ROMAN[i] if i < ROMAN.size() else str(i + 1), Gothic.BLOOD.lightened(0.1), Gothic.TEXT, Gothic.heading_font(), false)
		n.custom_minimum_size.x = 24
		n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		n.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		n.tooltip_text = Gothic.wrap_tip("%s %d" % [main.T("Wave"), i + 1])
		n.mouse_filter = Control.MOUSE_FILTER_PASS
		row.add_child(n)
		var fl := HFlowContainer.new()
		fl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		fl.add_theme_constant_override("h_separation", 0)
		fl.add_theme_constant_override("v_separation", 0)
		for f in waves[i]:
			fl.add_child(_foe(f, face))
		row.add_child(fl)
		wg.add_child(row)
	# by which road
	var roads: Array = d.get("roads", [])
	if not roads.is_empty():
		var rg := _grid(roads.size())
		for r in roads:
			var b := _side_tile(r, 48.0)
			b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var nl := _over_label(b, str(r.name), Gothic.GOLD if r.sel else Gothic.BONE, Gothic.TEXT, Rect2(5, 3 if int(r.pay) > 0 else 12, 0, 22), Gothic.body_font())
			nl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			if int(r.pay) > 0:
				_over_label(b, "+" + Gothic.pct(int(r.pay)), Gothic.GOLD, Gothic.NOTE, Rect2(5, 24, 0, 20), Gothic.body_font())
			rg.add_child(b)
		v.add_child(rg)
	var line := _label(str(d.get("road", "")), Gothic.BLOOD.lightened(0.3) if roads.is_empty() else Gothic.DIM, Gothic.NOTE)
	line.tooltip_text = Gothic.wrap_tip(str(d.get("road_tip", "")))
	line.mouse_filter = Control.MOUSE_FILTER_PASS
	v.add_child(line)
	# the building you guard, and two of the Reserve on the wall; each opens its drawer
	var guards: Array = d.get("guards", [])
	var pool: Array = d.get("pool", [])
	var drawers := {}
	var heads := {}
	var show := func(k: String):
		_siege_open = k
		for x in drawers:
			drawers[x].visible = x == k
			heads[x].add_theme_color_override("font_color", Gothic.GOLD if x == k else Gothic.DIM)
	var places := HBoxContainer.new()
	places.add_theme_constant_override("separation", 26)
	v.add_child(places)
	for side in [["guard", guards, 1], ["wall", pool, int(d.get("wall_n", 2))]]:
		var k: String = side[0]
		if k == "guard" and guards.is_empty():
			continue
		var col := VBoxContainer.new()
		col.add_theme_constant_override("separation", 3)
		places.add_child(col)
		var head := _label(str(d.get(k + "_l", "")), Gothic.DIM, Gothic.NOTE, Gothic.heading_font(), false)
		head.tooltip_text = Gothic.wrap_tip(str(d.get(k + "_tip", "")))
		head.mouse_filter = Control.MOUSE_FILTER_PASS
		col.add_child(head)
		heads[k] = head
		var got: Array = (side[1] as Array).filter(func(t): return t.sel)
		var pr := HBoxContainer.new()
		pr.add_theme_constant_override("separation", 8)
		col.add_child(pr)
		for i in int(side[2]):
			var t: Dictionary = got[i].duplicate() if i < got.size() else {"tip": str(d.get("none", "")) if pool.is_empty() else str(d.get(k + "_tip", ""))}
			t["sel"] = false
			t["on"] = not (side[1] as Array).is_empty()
			t.erase("a")
			var b := _side_tile(t, 66.0, 66.0)
			b.pressed.connect(func(): show.call(k))
			if not t.has("ic"):
				_over_label(b, "+", Gothic.GOLD if t.on else Color("4a4038"), Gothic.TITLE, Rect2(0, 12, 0, 40), Gothic.heading_font())
			pr.add_child(b)
	for side in [["guard", guards], ["wall", pool]]:
		if (side[1] as Array).is_empty():
			continue
		drawers[side[0]] = _drawer(side[1], width)
		v.add_child(drawers[side[0]])
	show.call(_siege_open if drawers.has(_siege_open) else ("guard" if drawers.has("guard") else "wall"))
	# what the town gives tonight: its buildings, then the siege works
	for l in [[d.get("help", []), 42.0, 3], [d.get("works", []), 32.0, 12]]:
		if (l[0] as Array).is_empty():
			continue
		var hl := HFlowContainer.new()
		hl.add_theme_constant_override("h_separation", l[2])
		hl.add_theme_constant_override("v_separation", 4)
		v.add_child(hl)
		for p in l[0]:
			hl.add_child(_helper(p, l[1]))
	var end := HFlowContainer.new()
	end.add_theme_constant_override("h_separation", 18)
	v.add_child(end)
	for x in [["hold", "pay_tip", main.OK], ["fall", "pay_tip", main.BAD], ["away", "away_tip", Gothic.DIM]]:
		if d.has(x[0]):
			var l := _label(str(d[x[0]]), x[2], Gothic.NOTE, null, false)
			l.tooltip_text = Gothic.wrap_tip(str(d[x[1]]))
			l.mouse_filter = Control.MOUSE_FILTER_PASS
			end.add_child(l)
	return v


func _side_tile(t: Dictionary, h: float, w := 0.0) -> Button:   # a tile with a face or a building on it and its level; with an action it makes that press
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.disabled = not bool(t.get("on", true))
	b.custom_minimum_size = Vector2(w, h)
	b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")))
	_tile_look(b, bool(t.get("sel", false)), Gothic.GOLD)
	if t.has("a"):
		b.pressed.connect(func(): main._press(str(t.a), t.k))
		main.tag_ak(b, t.a, t.k)
	if t.has("ic"):
		var tex := TextureRect.new()
		tex.texture = main._pic(t.ic)
		tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tex.set_anchors_preset(Control.PRESET_FULL_RECT)
		for m in ["offset_left", "offset_top"]: tex.set(m, 4)
		for m in ["offset_right", "offset_bottom"]: tex.set(m, -4)
		if b.disabled: tex.modulate = Color(0.5, 0.48, 0.45)
		b.add_child(tex)
		var l := _over_label(b, str(int(t.get("lv", 0))), Gothic.BONE, Gothic.NOTE, Rect2(5, h - 21, 0, 18), Gothic.heading_font())
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		l.add_theme_color_override("font_outline_color", Color("0b0908"))
		l.add_theme_constant_override("outline_size", 5)
	return b


func _drawer(tiles: Array, width: float) -> Control:   # what can go into a place: two rows of tiles, then "+N" opens the rest
	var px := 56.0
	var cols := maxi(4, int((width + 6.0) / (px + 6.0)))
	var fl := HFlowContainer.new()
	fl.add_theme_constant_override("h_separation", 6)
	fl.add_theme_constant_override("v_separation", 6)
	var room := cols * 2
	var rest := []
	for i in tiles.size():
		var b := _side_tile(tiles[i], px, px)
		fl.add_child(b)
		if tiles.size() > room and i >= room - 1:
			b.visible = _siege_all
			rest.append(b)
	if not rest.is_empty() and not _siege_all:
		var more := _side_tile({"tip": "+%d" % rest.size()}, px, px)
		_over_label(more, "+%d" % rest.size(), Gothic.GOLD, Gothic.TEXT, Rect2(2, 14, 0, 28), Gothic.heading_font())
		more.pressed.connect(func():
			_siege_all = true
			more.visible = false
			for b in rest: b.visible = true)
		fl.add_child(more)
	return fl


func _helper(p: Dictionary, px: float) -> Control:   # a building that helps tonight, or a siege work (lit once built); what it gives on hover
	var c := Control.new()
	c.custom_minimum_size = Vector2(px, px)
	c.tooltip_text = Gothic.wrap_tip(str(p.get("tip", "")))
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	c.draw.connect(func():
		var mid := c.size / 2.0
		if p.has("ic"):
			var tex: Texture2D = main._pic(p.ic)
			if tex:
				var sz := tex.get_size() * minf(c.size.x / tex.get_width(), c.size.y / tex.get_height())
				c.draw_texture_rect(tex, Rect2(mid - sz / 2.0, sz), false, Color(1, 1, 1) if not p.get("burn", false) else Color(0.6, 0.45, 0.4))
			if p.get("ruin", false):
				_rec_glyph(c, "rift", mid, px * 0.42, Gothic.BLOOD.lightened(0.25))
			if p.get("burn", false):
				_cb_glyph(c, "frenzy", mid + Vector2(0, 3), px * 0.3, Color("e0703a"))
		else:
			if p.g[0] == "coin": _coin_glyph(c, str(p.g[1]), mid, px * 0.34, Gothic.GOLD)   # match_sign has a colour of its own for it
			else: match_sign(c, str(p.g[0]), str(p.g[1]), mid, px * 0.34, Gothic.GOLD))
	if p.has("own") and not p.own:
		c.modulate = Color(0.34, 0.34, 0.38)   # the whole sign: some of its parts have colours of their own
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
	row.add_child(_head_hint(_label("%s: %s" % [main.T("Dread"), str(d.get("name", ""))], col, Gothic.TEXT, Gothic.heading_font(), false), str(d.get("q", ""))))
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
	row.add_child(_label(str(int(d.get("d", 0))), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false))
	if d.has("tithe"):
		row.add_child(_small(_btn(d.tithe, float(d.get("cost", 0.0)))))
	v.add_child(_label(str(d.get("fx", "")), Gothic.BONE.darkened(0.15), Gothic.NOTE))
	if d.has("upkeep"):
		v.add_child(_label(str(d.upkeep), Gothic.BLOOD.lightened(0.25) if d.get("unpaid", false) else Gothic.DIM, Gothic.NOTE))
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
		var hl := _label(str(grp.h), Gothic.DIM, Gothic.NOTE)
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
		tip += " · " + str(t.get("far", ""))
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
	head.add_child(Gothic.hint(_glyph(d, 54), L_UiSigns.rank(str(d.get("rank", ""))) if kind == "gate" else str(d.get("name", "")) + ("\n" + str(d.sub) if str(d.get("sub", "")) != "" else "")))
	var col2 := VBoxContainer.new()
	col2.add_theme_constant_override("separation", 0)
	col2.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col2.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.add_child(col2)
	col2.add_child(_label(str(d.get("name", "")), Gothic.BONE, Gothic.HEAD, Gothic.heading_font(), false))
	if str(d.get("sub", "")) != "":
		col2.add_child(_label(str(d.sub), Gothic.DIM, Gothic.NOTE))
	var bb := VBoxContainer.new()
	bb.add_theme_constant_override("separation", 4)
	v.add_child(bb)
	page.render(bb, d.get("body", []), width - 24.0)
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


func _signed(v: int, unit := "") -> String:   # +30, −1,200, +4% (+%4 in Turkish)
	return ("+" if v >= 0 else "−") + (Gothic.pct(absi(v)) if unit == "%" else num(absi(v)))


func _numb(x: Dictionary, plus := false) -> Control:   # one number: its sign, how much, and in green or red what it is over or under
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	h.tooltip_text = Gothic.wrap_tip(str(x.get("tip", "")))
	h.mouse_filter = Control.MOUSE_FILTER_PASS
	if not x.has("word"):
		var g := TextureRect.new()
		g.texture = main._pic(x.get("ic", {}))
		g.custom_minimum_size = Vector2(15, 15)
		g.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		g.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		g.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		h.add_child(g)
	var n := int(x.get("n", 0))
	var d := int(x.get("d", 0))
	if n != 0 or d == 0:
		h.add_child(_label((_signed(n, str(x.get("u", ""))) if plus else num(n)) + ("/" + num(x.of) if x.has("of") else ""), Gothic.BONE, Gothic.NOTE, null, false))
	if d != 0:
		h.add_child(_label(_signed(d, str(x.get("u", ""))) if n == 0 or not plus else "(" + _signed(d, str(x.get("u", ""))) + ")", main.OK if d > 0 else main.BAD, Gothic.NOTE, null, false))
	if x.has("word"): h.add_child(_label(str(x.word), Gothic.DIM, Gothic.NOTE, null, false))
	return h


func _who(d: Dictionary) -> HFlowContainer:   # a fighter in numbers, a body or one of yours: rank, role, level, attack, health, and what it brings
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 9)
	f.add_theme_constant_override("v_separation", 2)
	f.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	f.add_child(Gothic.hint(_label(str(d.get("rank", "")), _rank_col(int(d.get("ri", 0))), Gothic.TEXT, Gothic.heading_font(), false), L_UiSigns.rank(str(d.get("rank", "")))))
	f.add_child(Gothic.hint(_label(str(d.get("role", "")), ROLE_COL.get(str(d.get("rc", "")), Gothic.DIM), Gothic.NOTE, null, false), L_UiSigns.role(str(d.get("rc", "")))))
	f.add_child(Gothic.hint(_label("%s %d" % [str(d.get("l_lv", "Lv")), int(d.get("lv", 0))], Gothic.DIM, Gothic.NOTE, null, false), L_UiSigns.word("level")))
	for x in d.get("stats", []):
		f.add_child(_numb(x))
	for b in d.get("brings", []):
		f.add_child(_bring(b))
	return f


func _bring(b: Dictionary) -> Control:   # how it died in green or red, a trait on its plate
	var up := int(b.get("up", 0))
	if b.get("trait", false):
		return _chip({"n": b.n, "tip": b.get("tip", "")}, false)
	var l := _label(str(b.n) + (" " + _signed(int(b.pc), "%") if b.has("pc") else ""), main.OK if up > 0 else main.BAD, Gothic.NOTE, null, false)
	l.tooltip_text = Gothic.wrap_tip(str(b.get("tip", "")))
	l.mouse_filter = Control.MOUSE_FILTER_PASS
	return l


func _corpse(d: Dictionary, width: float) -> Control:   # a fallen body: its face in the raise-chance ring, its name, the raise, a sign for each small deed; under them what would rise, in numbers
	var tried: bool = d.get("tried", false)
	var ok := str(d.get("result", "")) == "raised"
	var gold: bool = d.get("elite", false) or d.get("boss", false)
	var tags := [str(d.get("rank", "")), str(d.get("role", ""))]
	for t in ["armed", "boss", "elite"]:
		if d.get(t, false): tags.append(str(d.get("l_" + t, "")))
	var tip := str(d.get("name", "")) + "\n" + " · ".join(tags)
	for n in d.get("lines", []):
		tip += "\n" + page._plain(n)
	var words: PackedStringArray = []   # what became of it, or why nothing can
	var btns: Array = []
	_note_text(d.get("acts", []), words, btns)
	var said := " ".join(words)
	if tried:
		var line := HBoxContainer.new()
		line.add_theme_constant_override("separation", 10)
		line.tooltip_text = Gothic.wrap_tip(tip)
		line.mouse_filter = Control.MOUSE_FILTER_PASS
		var g := _sign_box(["rec", "skull"], 24, Color("8fd08a") if ok else Color("5a5048"))
		line.add_child(g)
		var nl := _brief(str(d.get("name", "")), Gothic.DIM, Gothic.NOTE)
		line.add_child(nl)
		var sl := _label(said, main.OK if ok else Gothic.DIM, Gothic.NOTE, null, false)
		line.add_child(sl)
		return line
	var card := _card_box(Gothic.GOLD if gold else _rank_col(int(d.get("ri", 0))), 3)
	card.add_theme_stylebox_override("panel", _slim(card.get_theme_stylebox("panel")))
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.tooltip_text = Gothic.wrap_tip(tip)
	var few: bool = not d.get("many", false)   # one or two bodies: a larger face, and what its trait does in words
	var px := 54 if few else 38
	var out := HBoxContainer.new()
	out.add_theme_constant_override("separation", 7)
	card.add_child(out)
	out.add_child(Gothic.hint(_chance_ring(d.get("ic", {}), px, float(d.get("ch", 0)), Gothic.BONE, false), str(d.get("name", "")) + "\n" + L_UiSigns.much("ring", Gothic.pct(int(d.get("ch", 0))))))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 2)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	out.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	v.add_child(row)
	var nm := _label(str(d.get("name", "")), Gothic.GOLD if gold else Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.custom_minimum_size.x = 90
	nm.add_theme_constant_override("line_spacing", TILE_GAP)
	nm.size = Vector2(width - 200.0 - px - 38.0 * (btns.size() - 1) - (32.0 if btns.any(func(b): return str(b.a).ends_with("salt")) else 0.0), 42)   # what the ring and the buttons leave: a name that wants a third line steps down
	if not _holds(nm, Gothic.TEXT):
		nm.add_theme_font_size_override("font_size", Gothic.NOTE)
	row.add_child(nm)
	if said != "":
		var wl := _label(said, Gothic.DIM, Gothic.NOTE, null, false)
		wl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		wl.tooltip_text = Gothic.wrap_tip(str(d.get("why", "")))
		wl.mouse_filter = Control.MOUSE_FILTER_PASS
		row.add_child(wl)
	for b in btns:
		var full := str(b.label) + ("" if str(b.get("tip", "")) == "" else "\n" + str(b.tip))
		var a := str(b.a)
		if a == "raise" or a == "raiseres":
			var big := _btn({"a": a, "k": b.k, "on": b.on, "primary": true, "tip": full, "label": str(d.get("l_raise", "")) + " " + Gothic.pct(int(d.get("ch", 0))) + ("   " + num(d.cost) if float(d.get("cost", 0)) > 0.0 else "")})
			if float(d.get("cost", 0)) > 0.0:
				big.icon = _drop()
				big.icon_alignment = HORIZONTAL_ALIGNMENT_RIGHT
				big.add_theme_constant_override("icon_max_width", 13)
				big.add_theme_constant_override("h_separation", 4)
			for st in ["normal", "hover", "pressed", "disabled"]:
				var sb: StyleBox = (big.get_theme_stylebox(st) if big.has_theme_stylebox_override(st) else main._ui.theme.get_stylebox(st, "Button")).duplicate()
				sb.content_margin_left = 9
				sb.content_margin_right = 8
				big.add_theme_stylebox_override(st, sb)
			row.add_child(big)
		else:
			row.add_child(_deed(b, {"raisesalt": ["coin", "salt"], "raiseressalt": ["coin", "salt"], "cutrel": ["cb", "soul"], "embkeep": ["own", "jar"]}.get(a, ["rec", "minion"]), full, Gothic.pct(int(d.get("salt", 0))) if a.ends_with("salt") else ""))
	v.add_child(_who(d))
	if few:
		for b in d.get("brings", []):
			if str(b.get("say", "")) != "":
				v.add_child(_label(str(b.say), Gothic.DIM, Gothic.NOTE))
	return card


func _deed(b: Dictionary, sg: Array, tip: String, much := "") -> Button:   # a small deed as its sign, with its number if it has one; its words on hover
	var t := Button.new()
	t.focus_mode = Control.FOCUS_NONE
	t.disabled = not bool(b.get("on", true))
	t.custom_minimum_size = Vector2(34 if much == "" else 66, 36)
	t.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	t.tooltip_text = Gothic.wrap_tip(tip)
	_tile_look(t, false, Gothic.GOLD)
	t.pressed.connect(func(): main._press(str(b.a), b.get("k")))
	main.tag_ak(t, b.a, b.get("k"))
	var col := Color("4a4038") if t.disabled else ({"cutrel": Color("a8d8b0"), "embkeep": Color("c9a24a")}.get(str(b.a), Gothic.BONE) as Color)
	var g := Control.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if much != "":
		g.anchor_right = 0.0
		g.offset_right = 28.0
		var l := _label(much, col, Gothic.NOTE, null, false)
		l.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		l.offset_left = 27.0
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		t.add_child(l)
	g.draw.connect(func():
		if str(sg[1]) == "jar": _jar(g, g.size / 2.0, 11.0, col)
		elif str(sg[0]) == "coin": _coin_glyph(g, str(sg[1]), g.size / 2.0, 11.0, col)
		else: match_sign(g, str(sg[0]), str(sg[1]), g.size / 2.0, 11.0, col))
	t.add_child(g)
	return t


func _jar(ci: CanvasItem, c: Vector2, r: float, col: Color) -> void:   # an embalmer's jar with its lid on
	var body := PackedVector2Array([c + Vector2(-0.5, -0.45) * r, c + Vector2(0.5, -0.45) * r, c + Vector2(0.8, 0.0) * r, c + Vector2(0.55, 1.0) * r, c + Vector2(-0.55, 1.0) * r, c + Vector2(-0.8, 0.0) * r])
	ci.draw_colored_polygon(body, col.darkened(0.35))
	body.append(body[0])
	ci.draw_polyline(body, col, 1.5, true)
	ci.draw_rect(Rect2(c + Vector2(-0.6, -0.72) * r, Vector2(1.2, 0.26) * r), col)
	ci.draw_circle(c + Vector2(0, -0.86) * r, r * 0.18, col)
	ci.draw_line(c + Vector2(-0.68, 0.25) * r, c + Vector2(0.68, 0.25) * r, col, 1.5)


var _drop_tex: Texture2D
func _drop() -> Texture2D:   # a drop of mana, drawn once
	if _drop_tex == null:
		var img := Image.create(24, 32, false, Image.FORMAT_RGBA8)
		for y in 32:
			for x in 24:
				var p := Vector2(x - 11.5, y - 20.5)
				var wide := 10.5 if p.y >= 0.0 else 10.5 * pow(maxf(0.0, 1.0 + p.y / 20.0), 1.3)
				var far := p.length() if p.y >= 0.0 else absf(p.x)
				img.set_pixel(x, y, Color(Color("6a9ae0").darkened(y / 32.0 * 0.35), clampf(wide - far + 0.5, 0.0, 1.0)))
		_drop_tex = ImageTexture.create_from_image(img)
	return _drop_tex


func _fallen(d: Dictionary) -> Control:   # the fallen's heading: a full army and whom to let go, the press that raises them all
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 10)
	f.add_theme_constant_override("v_separation", 4)
	var h := _label(str(d.get("title", "")), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false)
	h.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	f.add_child(h)
	if d.has("full"):
		var l := _label(str(d.full), main.BAD, Gothic.NOTE, null, false)
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		l.tooltip_text = Gothic.wrap_tip(str(d.get("full_tip", "")))
		l.mouse_filter = Control.MOUSE_FILTER_PASS
		f.add_child(l)
	if d.has("best"):
		f.add_child(_low(_btn(d.best)))
	if d.has("salts"):
		var s := HBoxContainer.new()
		s.add_theme_constant_override("separation", 3)
		s.tooltip_text = Gothic.wrap_tip(str(d.get("salts_tip", "")))
		s.add_child(_sign_box(["coin", "salt"], 22, Gothic.BONE))
		s.add_child(_label("×" + num(d.salts), Gothic.BONE, Gothic.NOTE, null, false))
		f.add_child(s)
		f.move_child(s, 1)
	if not d.has("weak"):
		return f
	var v := VBoxContainer.new()   # a full army: whom to let go, in the same numbers as the bodies under it
	v.add_theme_constant_override("separation", 6)
	v.add_child(f)
	var card := _card_box(main.BAD, 3)
	card.add_theme_stylebox_override("panel", _slim(card.get_theme_stylebox("panel")))
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_child(card)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	card.add_child(row)
	var fr: Control = Gothic.hint(main._pic_frame(d.weak.ic, 38), str(d.weak.name))
	fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(fr)
	var w := VBoxContainer.new()
	w.add_theme_constant_override("separation", 2)
	w.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	w.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(w)
	var top := HFlowContainer.new()
	top.add_theme_constant_override("h_separation", 6)
	top.add_child(_label(str(d.weak.name), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false))
	for b in d.weak.brings:
		top.add_child(_chip(b))
	w.add_child(top)
	w.add_child(_who(d.weak.merged({"brings": []}, true)))
	row.add_child(_low(_btn(d.free)))
	return v


func _event(d: Dictionary) -> Control:   # something between rooms: its sign, its name, its choices; its story on hover
	var card := _card_box(Gothic.GOLD, 3)
	card.add_theme_stylebox_override("panel", _slim(card.get_theme_stylebox("panel")))
	card.tooltip_text = Gothic.wrap_tip(str(d.get("tip", "")))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	card.add_child(row)
	row.add_child(_sign_box(d.g, 40, Gothic.GOLD))
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	row.add_child(v)
	v.add_child(_label(str(d.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
	var fl := HFlowContainer.new()
	fl.add_theme_constant_override("h_separation", 6)
	fl.add_theme_constant_override("v_separation", 4)
	v.add_child(fl)
	page.render(fl, d.get("btns", []), 380.0)
	for b in fl.get_children():
		if b is Button: _low(b)
	return card


func _spoil(c: Dictionary) -> Control:   # a piece won in this room: its picture, its name, its numbers against the piece worn, the one thing it does; its card on hover
	var tc: Color = main.TIER_COL[clampi(int(c.get("tier", 0)), 0, main.TIER_COL.size() - 1)]
	var card := _card_box(tc, 3)
	card.add_theme_stylebox_override("panel", _slim(card.get_theme_stylebox("panel")))
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var tip := str(c.get("name", "")) + "\n" + " · ".join(PackedStringArray(c.get("tags", [])))
	for n in c.get("body", []):
		tip += "\n" + page._plain(n)
	card.tooltip_text = Gothic.wrap_tip(tip)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 3)
	card.add_child(v)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	v.add_child(row)
	var fr: Control = main._pic_frame(c.get("ic", {}), 38)
	fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	(fr.get_child(0) as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
	fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(fr)
	var nm := _label(str(c.get("name", "")), tc.lerp(Gothic.BONE, 0.15), Gothic.TEXT, Gothic.heading_font())
	var names := VBoxContainer.new()
	names.add_theme_constant_override("separation", 0)
	names.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	names.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	names.add_child(nm)
	names.add_child(_label(" · ".join(PackedStringArray(c.get("tags", []))) + str(c.spoil.get("set", "")), Gothic.DIM, Gothic.NOTE))
	row.add_child(names)
	row.add_child(_low(_btn(c.spoil.btn)))
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 12)
	f.add_theme_constant_override("v_separation", 2)
	for x in c.spoil.get("stats", []):
		f.add_child(_numb(x, true))
	v.add_child(f)
	for x in c.spoil.get("sets", []):
		v.add_child(_label(str(x.t), main.OK if x.up else main.BAD, Gothic.NOTE))
	if str(c.spoil.get("pow", "")) != "":
		v.add_child(_label(str(c.spoil.pow), Color("c9a24a"), Gothic.NOTE))
	return card


const DOOR_COL := {"boss": Color("b8281e"), "treasure": Color("c9a24a"), "elite": Color("c06a2a"), "rest": Color("6f9a86"), "nem": Color("8e3fb8")}
func _doors(d: Dictionary, width: float) -> Control:   # the next room's doors: a card each, its foes' faces on it; what it is on hover
	var doors: Array = d.get("doors", [])
	var cols := clampi(doors.size(), 1, 3 if width >= 440 else 2)
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var cw := (width - 8 * (cols - 1)) / cols
	for o in doors:
		var col: Color = DOOR_COL.get(str(o.k), Gothic.STONE.lightened(0.4))
		var card := _card_box(col, 3)
		card.custom_minimum_size.x = cw
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card.size_flags_vertical = Control.SIZE_FILL
		card.mouse_filter = Control.MOUSE_FILTER_STOP
		card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		var boss: Dictionary = o.get("boss", {})
		var foes: Array = o.get("foes", [])
		if not boss.is_empty():
			foes = [{"name": str(boss.name) + "\n" + str(boss.get("tip", "")), "ic": boss.get("ic", {}), "elite": true}]
		var behind := ", ".join(foes.map(func(e): return str(e.name)))
		card.tooltip_text = Gothic.wrap_tip("\n".join(PackedStringArray([str(o.get("desc", "")), (str(d.get("l_behind", "")) + ": " + behind) if behind != "" else "", str(d.get("way", ""))])).replace("\n\n", "\n"))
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
			var tw := f.get_string_size(keyn, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x
			if not main.PadS.on:
				arch.draw_string(f, Vector2(w * 0.5 - tw * 0.5, 27), keyn, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, Gothic.BONE))
		head.add_child(arch)
		var nl := _label(str(o.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
		nl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		nl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		nl.add_theme_constant_override("line_spacing", TILE_GAP)
		head.add_child(nl)
		if str(o.get("s", "")) != "":
			var sl := _label(str(o.s), col.lightened(0.25), Gothic.NOTE)
			sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(sl)
		if not foes.is_empty():
			var fl := HFlowContainer.new()
			fl.add_theme_constant_override("h_separation", 4)
			fl.add_theme_constant_override("v_separation", 4)
			fl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(fl)
			for e in foes:
				var tip := str(e.name) + (" · " + str(e.role) if str(e.get("role", "")) != "" else "")
				var af: Array = e.get("aff", [])
				if not af.is_empty(): tip += " · " + ", ".join(af)
				if str(e.get("row", "")) != "": tip += " · " + str(e.row) + " · %s %d" % [str(d.get("l_lv", "Lv")), int(e.lvl)]
				var ic: Dictionary = e.get("ic", {})
				var fc: Control
				if not ic.is_empty():
					fc = main._pic_frame(ic, 38)
					if e.get("elite", false):   # its frame, not its face: a tint would change the colour of its role's badge
						(fc.get_theme_stylebox("panel") as StyleBoxFlat).border_color = Gothic.GOLD
				else:
					fc = _label(str(e.name).substr(0, 1), Gothic.BONE, Gothic.TEXT, null, false)
					fc.custom_minimum_size = Vector2(42, 42)
				fc.tooltip_text = Gothic.wrap_tip(tip)
				fc.mouse_filter = Control.MOUSE_FILTER_PASS
				fl.add_child(fc)
		g.add_child(card)
	var all := VBoxContainer.new()
	all.add_theme_constant_override("separation", 8)
	var way := HBoxContainer.new()   # what you get back on the way
	way.add_theme_constant_override("separation", 12)
	way.add_child(_label(str(d.get("l_next", "")), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false))
	for x in d.get("rest", []):
		way.add_child(_numb(x, true))
	all.add_child(way)
	all.add_child(g)
	if d.has("leave"):
		var lb := _btn(d.leave)
		lb.size_flags_horizontal = Control.SIZE_SHRINK_END
		all.add_child(lb)
	return all


# ------------------------------------------------------------------ the fight's command bar (R58 B, R115)
const CB_COL := {"strike": Color("dccfb4"), "siphon": Color("b2342a"), "ward": Color("c9b98f"), "guard": Color("a8a090"),
	"ult": Color("c9a24a"), "apo": Color("e8c46a"), "soul": Color("a8d8b0"), "flee": Color("d0604a"), "sgn": Color("b48ad0"), "spear": Color("e6dcc4"), "mend": Color("9fc47a"),
	"blast": Color("d07a3a"), "curse": Color("5fa8f0"), "chill": Color("a8d0e6"), "frenzy": Color("d0443a"), "reap": Color("9a9a8a"),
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
		b.draw_string(f, Vector2(px - 26, px - 6), str(n), HORIZONTAL_ALIGNMENT_RIGHT, 20, Gothic.NUM, Gothic.GOLD if n > 0 else Gothic.DIM)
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
	var elder := named and t.has("nick")   # its name takes a line of its own, the power up to two
	var b := _cb_plate(px, (98.0 if elder else 82.0) if named else px, Gothic.GOLD if ans else Color("4a3d2c"))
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
	b.pressed.connect(func(): main._tile_press(str(t.a), t.get("k")))   # R64: the hunt found the tiles never pressed anything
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
		var name_l := _label((str(t.nick) + "\n" + str(t.name)) if t.has("nick") else str(t.name), Gothic.BONE if on else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), true)
		name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_l.vertical_alignment = VERTICAL_ALIGNMENT_TOP
		name_l.position = Vector2(2, 45)
		name_l.size = Vector2(px - 4, 50 if elder else 34)
		name_l.clip_text = true
		name_l.max_lines_visible = 3 if elder else 2
		name_l.add_theme_constant_override("line_spacing", TILE_GAP)
		name_l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_fit(name_l)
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
		if str(t.get("key", "")) != "" and not main.PadS.on:   # its key
			var kp := Vector2(5, 15) if named else Vector2(5, foot)
			ink.draw_string_outline(f, kp, str(t.key), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, 4, Color(0.04, 0.03, 0.03))
			ink.draw_string(f, kp, str(t.key), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE.darkened(0.15) if on else Gothic.DIM.darkened(0.2))
		if int(t.get("cost", 0)) > 0:   # its mana: a blue gem with the price
			var gp := Vector2(px - 13, 13)
			var gem := PackedVector2Array([gp + Vector2(0, -10), gp + Vector2(10, 0), gp + Vector2(0, 10), gp + Vector2(-10, 0), gp + Vector2(0, -10)])
			ink.draw_colored_polygon(gem.slice(0, 4), Color("2c4a6e") if on else Color("1c2733"))
			ink.draw_polyline(gem, Color("6a94c4") if on else Color("3a4a5c"), 1.0)
			ink.draw_string(f, gp + Vector2(-14, 4.5), str(int(t.cost)), HORIZONTAL_ALIGNMENT_CENTER, 28, Gothic.NUM, Color("e6eef8") if on else Color("8a96a4"))
		elif int(t.get("gain", 0)) > 0:
			ink.draw_string(f, Vector2(px - 30, 15), "+" + str(int(t.gain)), HORIZONTAL_ALIGNMENT_RIGHT, 26, Gothic.NUM, Color("7aa6d8"))
		if t.has("count"):   # a flask's count
			ink.draw_string_outline(f, Vector2(px - 30, foot), str(int(t.count)), HORIZONTAL_ALIGNMENT_RIGHT, 25, Gothic.NOTE, 4, Color(0.04, 0.03, 0.03))
			ink.draw_string(f, Vector2(px - 30, foot), str(int(t.count)), HORIZONTAL_ALIGNMENT_RIGHT, 25, Gothic.NOTE, Gothic.BONE)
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
			ink.draw_string(f, Vector2(2, 18), "!", HORIZONTAL_ALIGNMENT_CENTER, 20, Gothic.TEXT, Color("ffd878")))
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
	elif g == "wait":   # an hourglass
		for s in [-1.0, 1.0]:
			ci.draw_colored_polygon(P.call([Vector2(0, 0), Vector2(-0.6, 0.85 * s), Vector2(0.6, 0.85 * s)]), col.darkened(0.45 if s < 0 else 0.1))
			ci.draw_line(c + Vector2(-0.75, 0.95 * s) * r, c + Vector2(0.75, 0.95 * s) * r, col, w)
	elif g == "elder":   # a crowned skull's power: a crown
		ci.draw_colored_polygon(P.call([Vector2(-0.8, 0.6), Vector2(-0.95, -0.5), Vector2(-0.4, 0.0), Vector2(0, -0.8), Vector2(0.4, 0.0), Vector2(0.95, -0.5), Vector2(0.8, 0.6)]), col)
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
	elif g == "catapult":   # a throwing arm on its frame, a stone in the cup
		ci.draw_polyline(P.call([Vector2(-0.6, 0.9), Vector2(0, 0.05), Vector2(0.6, 0.9)]), col.darkened(0.3), w)
		ci.draw_line(c + Vector2(-1, 0.9) * r, c + Vector2(1, 0.9) * r, col.darkened(0.3), w)
		ci.draw_line(c + Vector2(-0.8, 0.5) * r, c + Vector2(0.6, -0.5) * r, col, w)
		ci.draw_circle(c + Vector2(0.7, -0.68) * r, r * 0.3, col)
	elif g == "soul":   # a wisp with two slanted hollow eyes
		ci.draw_colored_polygon(P.call([Vector2(0.15, -1), Vector2(0.55, -0.35), Vector2(0.65, 0.3), Vector2(0.4, 0.85), Vector2(0, 0.65), Vector2(-0.4, 0.85), Vector2(-0.65, 0.3), Vector2(-0.5, -0.3), Vector2(-0.15, -0.55)]), col)
		for e in [-0.24, 0.24]:
			ci.draw_colored_polygon(P.call([Vector2(e * 1.9, -0.12), Vector2(e * 0.4, 0.16), Vector2(e * 1.4, 0.26)]), Color("0b0908"))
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
	Gothic.hint(badge, str(r.get("t", "")) + ("\n" + L_UiSigns.rank(str(r.get("rank", ""))) if gl == "gate" else ""))
	badge.draw.connect(func():
		var c := Vector2(22, 22)
		badge.draw_circle(c, 21, Color("0c0a08"))
		badge.draw_arc(c, 21, 0, TAU, 40, col.darkened(0.2), 2.0)
		if gl == "gate":
			var f: Font = Gothic.heading_font()
			var t := str(r.get("rank", "?"))
			var tw := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.HEAD).x
			badge.draw_string(f, Vector2(c.x - tw * 0.5, c.y + 8), t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.HEAD, col)
		else:
			_rec_glyph(badge, gl, c, 13.0, col if not none else Gothic.DIM.darkened(0.3)))
	h.add_child(badge)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(v)
	v.add_child(_label(str(r.get("t", "")), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), true))
	for ln in r.get("lines", []):
		if none:
			v.add_child(_label(str(ln.get("tail", "")), Gothic.DIM.darkened(0.25), Gothic.NOTE, Gothic.body_font(), false))
			continue
		var row := HFlowContainer.new()
		row.add_theme_constant_override("h_separation", 8)
		if str(ln.get("big", "")) != "":
			row.add_child(_label(str(ln.big), Gothic.BONE, Gothic.HEAD if r.get("lines", []).size() == 1 else Gothic.TEXT, Gothic.heading_font(), false))
		if str(ln.get("tail", "")) != "":
			var tl := _label(str(ln.tail), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
			tl.size_flags_vertical = Control.SIZE_SHRINK_END
			row.add_child(tl)
		for l: Label in row.get_children():   # a run's rules can fill lines
			if l.get_combined_minimum_size().x > w - 84.0:
				l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				l.custom_minimum_size.x = w - 84.0
				l.add_theme_font_size_override("font_size", Gothic.NOTE)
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
		st.draw_string(f, Vector2(6, H - 22), t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, rc))
	if d.get("ic") is Dictionary and not d.ic.is_empty():
		var fr: Control = main._pic_frame(d.ic, 38)
		fr.position = Vector2(W * 0.5 - 21, 18)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		st.add_child(fr)
	if hs > 0 or str(d.get("rank", "")) != "":
		Gothic.hint(st, (main.T("Headstone, tier %d" % hs) + "\n" if hs > 0 else "") + L_UiSigns.rank(str(d.get("rank", ""))))
	return st


# ------------------------------------------------------------------ History's runs (R59 C)
const RES_COL := {"cleared": Color("9fc47a"), "fell": Color("d0604a"), "fled": Color("948a78"), "left": Color("c9a24a")}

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
	Gothic.hint(badge, str(r.get("where", "")) + "\n" + (L_UiSigns.rank(str(r.get("rank", ""))) if sg == "gate" else str(r.get("resl", ""))))
	badge.draw.connect(func():
		var c := Vector2(23, 23)
		badge.draw_circle(c, 21, Color("0c0a08"))
		badge.draw_arc(c, 21, 0, TAU, 40, rc, 2.5)
		if sg == "gate":
			var f: Font = Gothic.heading_font()
			var t := str(r.get("rank", "?"))
			var tw := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME).x
			badge.draw_string(f, Vector2(c.x - tw * 0.5, c.y + 7), t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME, gc)
		else:
			_rec_glyph(badge, sg, c, 12.0, gc))
	h.add_child(badge)
	var mid := VBoxContainer.new()
	mid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mid.add_theme_constant_override("separation", 0)
	h.add_child(mid)
	var top := HFlowContainer.new()
	top.add_theme_constant_override("h_separation", 8)
	var at := _label(str(r.get("where", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	if at.get_combined_minimum_size().x > width - 150.0:   # a long name beside the badge and the letter: over two lines
		at.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		mid.add_child(at)
	else:
		top.add_child(at)
	for t in r.get("tags", []):
		var tl := _label(str(t), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
		tl.size_flags_vertical = Control.SIZE_SHRINK_END
		top.add_child(tl)
	mid.add_child(top)
	var sub := HFlowContainer.new()
	sub.add_theme_constant_override("h_separation", 8)
	sub.add_child(_label(str(r.get("resl", "")), rc, Gothic.TEXT, Gothic.strong_font(), false))
	if str(r.get("boss", "")) != "":
		sub.add_child(_label(("☠ " if r.get("bs", false) else "") + str(r.boss), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false))
	if str(r.get("sec", "")) != "":
		sub.add_child(_label("☠ " + str(r.sec), Gothic.BLOOD.lightened(0.2), Gothic.NOTE, Gothic.body_font(), false))
	mid.add_child(sub)
	var day := _label(str(L.get("day", "Day")) + " " + str(int(r.get("day", 0))), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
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
		cell.tooltip_text = Gothic.wrap_tip(L_UiSigns.word("xp") if k == "xp" else str(L.get(k, k)))
		cell.mouse_filter = Control.MOUSE_FILTER_PASS
		var ic := Control.new()
		ic.custom_minimum_size = Vector2(18, 18)
		ic.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ic.draw.connect(func(): _run_stat(ic, k, Vector2(9, 9), 7.5))
		cell.add_child(ic)
		cell.add_child(_label(num(n) if (k != "turns" or n > 0) else "–", Gothic.BONE if n > 0 else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false))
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


# ------------------------------------------------------------------ the workbench's slots (R60 B)
func _picks(d: Dictionary, _width: float) -> Control:   # choice buttons as picture tiles; the chosen one is lit in gold
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 6)
	f.add_theme_constant_override("v_separation", 6)
	for t in d.get("tiles", []):
		var on := bool(t.get("on", true))
		var sel := bool(t.get("sel", false))
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.disabled = not on
		b.tooltip_text = Gothic.wrap_tip(str(t.get("tip", "")) if str(t.get("tip", "")) != "" else str(t.get("label", "")))
		b.custom_minimum_size = Vector2(124, 84)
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
		elif str(t.get("g", "")).begins_with("slot:"):   # an empty workbench slot's sign
			var wg := Control.new()
			wg.custom_minimum_size = Vector2(30, 28)
			wg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			wg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var wk := str(t.g).substr(5)
			wg.draw.connect(func(): _ws_glyph(wg, wk, Vector2(15, 14), 11.0, (Gothic.GOLD if sel else Gothic.BONE.darkened(0.1)) if on else Gothic.DIM.darkened(0.3)))
			v.add_child(wg)
		# R103: "Farm: Hollow Cathedral · 95%" ran out of its tile: the name on top, what follows a " · " small under it,
		# and the tile as tall as its words
		var parts := str(t.get("label", "")).split(" · ")
		var main_t := parts[0]
		var rest := " · ".join(parts.slice(1))
		if main_t.ends_with(")") and main_t.contains(" ("):   # "Rat Warren (Hard)": the mode goes small under the name
			var cut := main_t.rfind(" (")
			var mode := str(main.T(main_t.substr(cut + 2, main_t.length() - cut - 3)))   # its own word now, so translated alone
			main_t = main_t.substr(0, cut)
			rest = mode if rest == "" else mode + " · " + rest
		var lab := _label(main_t, (Gothic.GOLD if sel else Gothic.BONE) if on else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), true)
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		lab.max_lines_visible = 3
		lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		v.add_child(lab)
		var bf := Gothic.body_font()
		var top := 40.0 if (t.get("ic") is Dictionary and not t.ic.is_empty()) else (28.0 if t.has("g") else 0.0)
		var lines := 1.0
		if bf:
			lines = minf(lab.max_lines_visible, ceilf(bf.get_string_size(main_t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x / (b.custom_minimum_size.x - 14.0)))
		var need := 7.0 + top + 2.0 + lines * 20.0 + (20.0 if rest != "" else 0.0) + (20.0 if str(t.get("sub", "")) != "" else 0.0) + 8.0
		b.custom_minimum_size.y = maxf(b.custom_minimum_size.y, need)
		if rest != "":
			var rl2 := _label(rest, (Gothic.GOLD.darkened(0.2) if sel else Gothic.DIM) if on else Gothic.DIM.darkened(0.3), Gothic.NOTE, bf, false)
			rl2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			rl2.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			rl2.clip_text = true
			if bf and bf.get_string_size(rl2.text, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x > b.custom_minimum_size.x - 12.0:   # "Vanguard · Lv 48 · Reserve": a second small line, not a cut word
				rl2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				rl2.max_lines_visible = 2
				rl2.custom_minimum_size.y = 36.0
				rl2.add_theme_constant_override("line_spacing", TILE_GAP)
				b.custom_minimum_size.y += 16.0
			rl2.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(rl2)
		if str(t.get("sub", "")) != "":
			var sl := _label(str(t.sub), Gothic.BLOOD.lightened(0.3) if on else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
			sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(sl)
		f.add_child(b)
	return f


# ------------------------------------------------------------------ Brewing (R60 C)
const BREW_COL := {"oil": Color("c9a24a"), "inc": Color("b48ad0"), "charm": Color("dccfb4"), "banner": Color("b2342a"), "draught": Color("8fd08a")}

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

# ------------------------------------------------------------------ The Temple (R61 B)
const GOD_COL := {"fire": Color("e0a040"), "frost": Color("8cc4e8"), "phys": Color("b89a78"), "rot": Color("8fb04a"), "shad": Color("a07ad0")}

func _god_sigil(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:   # each god's sign, the same by day and by night
	NightSigns.god(ci, g, c, r, col)


# ------------------------------------------------------------------ The crypt (R62 A)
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
	left.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	Gothic.hint(left, L_UiSigns.word("mound"))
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
	Gothic.hint(tl, L_UiSigns.much("grow", "%d/%d" % [int(day), int(rot_at)]))
	tl.draw.connect(func():
		var w := tl.size.x - 12
		var y := 8.0
		tl.draw_rect(Rect2(6, y - 3, w, 6), Color(0.07, 0.06, 0.05))
		tl.draw_rect(Rect2(6, y - 3, w * clampf(day / rot_at, 0, 1), 6), Color("6a8a30") if not rot else Color("7a3a22"))
		for m in [[3.0, "lv"], [5.0, "st"], [rot_at, "rot"]]:
			var x: float = 6 + w * clampf(float(m[0]) / rot_at, 0, 1)
			var col: Color = Gothic.BLOOD if m[1] == "rot" else Gothic.GOLD.darkened(0.2)
			tl.draw_line(Vector2(x, y - 6), Vector2(x, y + 6), col, 2.0)
			tl.draw_string(Gothic.body_font(), Vector2(x - 10, y + 17), str(int(m[0])), HORIZONTAL_ALIGNMENT_CENTER, 20, Gothic.NUM, col))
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
	t.custom_minimum_size = Vector2(78, 52)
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
		var c := Vector2(39, 15)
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
	var l := _label(lab.trim_suffix("✓").strip_edges(), col, Gothic.NOTE, Gothic.body_font(), false)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	l.offset_left = 2
	l.offset_right = -2
	l.offset_top = 28
	l.clip_text = true
	_fit(l)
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
	var fr: Control = Gothic.hint(main._pic_frame(d.get("ic", {}), 56), " ".join(PackedStringArray(d.get("head", []).map(func(n): return page._plain(n)))))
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
		pv.custom_minimum_size.x = 82
		if p.has("ic"):
			var pf: Control = Gothic.hint(main._pic_frame(p.ic, 34), str(p.get("slot", "")) + ": " + str(p.get("name", "")))
			pf.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			pv.add_child(pf)
		else:
			var cg := Control.new()
			Gothic.hint(cg, str(p.get("slot", "")) + ": " + str(p.get("name", "")))
			cg.custom_minimum_size = Vector2(34, 34)
			cg.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			cg.draw.connect(func(): _ws_glyph(cg, "co", Vector2(17, 17), 12.0, Color("c04a3a")))
			pv.add_child(cg)
		var sl := _label(str(p.get("slot", "")), Gothic.GOLD.darkened(0.25), Gothic.NOTE, Gothic.body_font(), false)
		sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		pv.add_child(sl)
		var nl := _label(str(p.get("name", "")), Gothic.BONE.darkened(0.15), Gothic.NOTE, Gothic.body_font(), true)
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		nl.custom_minimum_size.x = 82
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
			ci.draw_string(Gothic.heading_font(), c + Vector2(0.55, 1.0) * r, "2", HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, col)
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


# ------------------------------------------------------------------ The Trial and the Tower (R63 B)
func _trial(d: Dictionary, width: float) -> Control:   # the gate's boss and line, the week's days left, the rooms' rules as doors
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	var box := _card_box(Color("6a4a2a"), 4)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 12)
	box.add_child(h)
	h.add_child(Gothic.hint(main._pic_frame(d.get("ic", {}), 56), str(d.get("name", ""))))
	var nv := VBoxContainer.new()
	nv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nv.add_child(_label(str(d.get("name", "")), Gothic.BONE, Gothic.NAME, Gothic.heading_font(), false))
	var sb := VBoxContainer.new()
	page.render(sb, d.get("sub", []), maxf(200.0, width - 200.0))
	nv.add_child(sb)
	h.add_child(nv)
	var left := int(d.get("left", 0))
	var days := Control.new()   # the week: seven pips, the days still open lit
	Gothic.hint(days, L_UiSigns.much("week", "%d/7" % left))
	days.custom_minimum_size = Vector2(7 * 14 + 4, 20)
	days.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	days.draw.connect(func():
		for i in 7:
			var on := i >= 7 - left
			days.draw_circle(Vector2(8 + i * 14, 10), 5, Gothic.GOLD.darkened(0.15) if on else Color(0.15, 0.13, 0.11)))
	nv.add_child(days)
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
		Gothic.hint(dr, str(m.get("name", "")) + ": " + str(m.get("desc", "")))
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
			dr.draw_string(Gothic.heading_font(), Vector2(cx - 30, 50), str(n), HORIZONTAL_ALIGNMENT_LEFT, 20, Gothic.NUM, Gothic.DIM))
		mv.add_child(dr)
		var nl := _label(str(m.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), true)
		nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		mv.add_child(nl)
		var dl := _label(str(m.get("desc", "")), Gothic.DIM.lightened(0.1), Gothic.NOTE, Gothic.body_font(), true)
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
		var l := VBoxContainer.new()   # its day below it: with a score of the old rules both do not fit on one line
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		l.add_theme_constant_override("separation", 0)
		for k in ["t", "sub"]: l.add_child(_label(str(r.get(k, "")), Gothic.DIM, Gothic.NOTE, null, false))
		h.add_child(l)
		if str(r.get("v", "")) != "":
			h.add_child(_label(str(r.v), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), false))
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
			face.add_child(_label("?", Gothic.DIM.darkened(0.2), Gothic.HEAD, Gothic.heading_font(), false))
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
			blk.draw_string(Gothic.body_font(), Vector2(0, 26), str(f), HORIZONTAL_ALIGNMENT_CENTER, sw, Gothic.NUM, Gothic.GOLD.darkened(0.1) if beat else Gothic.DIM))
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
const HOME_SIGN := {"h-pit": ["rec", "traits"], "h-forge": ["rec", "hoard"], "h-market": ["coin", "gold"], "h-lib": ["rec", "rewrite"], "h-temple": ["crypt", "shrine"]}
const SUB_SIGN := {"gates": ["own", "gate"], "vmap": ["own", "map"], "tower": ["rec", "tower"], "rift": ["rec", "rift"],
	"trial": ["rec", "asc"], "war": ["cb", "spear"], "army": ["rec", "minion"], "charms": ["cb", "ward"],
	"fuse": ["rec", "traits"], "workshop": ["cb", "guard"], "garden": ["rec", "souls"], "town": ["own", "h-necro"],
	"market": ["coin", "gold"], "bm": ["coin", "tok"], "pit": ["rec", "hit"], "crypt": ["rec", "slain"],
	"library": ["own", "h-ledger"], "pantheon": ["rec", "ending"], "skills": ["rec", "streak"], "gear": ["cb", "guard"],
	"hforge": ["rec", "hoard"], "brew": ["vessel", "oil"], "scars": ["rec", "survive"], "purse": ["coin", "gold"],
	"lore": ["own", "h-ledger"], "mem": ["rec", "skull"], "titles": ["rec", "level"], "rec": ["rec", "asc"],
	"hist": ["rec", "ending"], "bes": ["rec", "slain"], "codex": ["own", "h-ledger"], "help": ["own", "help"], "cycle": ["rec", "ending"],
	"buy": ["coin", "gold"], "sell": ["rec", "skull"], "forge": ["rec", "hoard"], "altar": ["cb", "mend"], "spirits": ["coin", "spirits"]}


func _homes(d: Dictionary, width: float) -> Control:   # the home tabs as emblems over their names; the sub-tabs as signed chips
	var top := str(d.get("kind", "")) == "homes"
	var row: Container
	var hf: Font
	var own := 0   # the size at which all names stand side by side; 0: two rows
	if top:
		var n: int = d.get("tabs", []).size()
		hf = Gothic.heading_font() if width >= 700.0 else Gothic.strong_font()
		for px in [Gothic.NOTE, Gothic.NUM]:   # uneven: each as wide as its own name
			var sum := 38.0 + 2.0 * n
			for t in d.get("tabs", []):
				if str(t.get("a", "")) != "keys":
					sum += maxf(40.0, hf.get_string_size(str(t.get("label", "")), HORIZONTAL_ALIGNMENT_LEFT, -1, px).x + 12.0)
			if sum <= width:
				own = px
				break
		if own == 0:
			row = GridContainer.new()
			row.columns = ceili(n / 2.0)
			row.add_theme_constant_override("h_separation", 2)
			row.add_theme_constant_override("v_separation", 2)
		else:
			row = HBoxContainer.new()
			row.add_theme_constant_override("separation", 2)
	else:
		row = HFlowContainer.new()
		row.add_theme_constant_override("h_separation", 5)
		row.add_theme_constant_override("v_separation", 5)
	var homes_n := 0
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
		var lab := _label(str(t.get("label", "")) if not keyb else "?", col, Gothic.NOTE, (Gothic.heading_font() if width >= 700.0 else Gothic.strong_font()) if top else Gothic.body_font(), false)
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var box: BoxContainer
		if top:
			b.custom_minimum_size = Vector2(36 if keyb else 0, 60)
			if not keyb:
				b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				if own > 0:
					b.custom_minimum_size.x = maxf(40.0, hf.get_string_size(lab.text, HORIZONTAL_ALIGNMENT_LEFT, -1, own).x + 12.0)
			box = VBoxContainer.new()
			box.alignment = BoxContainer.ALIGNMENT_CENTER
			g.custom_minimum_size = Vector2(34, 28)
			g.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			lab.clip_text = true
			_fit(lab)
			var hk := str(k)
			if not keyb:
				var hs: Array = HOME_SIGN.get(hk, ["own", hk])
				g.draw.connect(func(): match_sign(g, str(hs[0]), str(hs[1]), Vector2(17, 14), 12.0 if hs[0] == "own" else 11.0, col))
				homes_n += 1   # B7: its key, small in the corner
				var cap := str(homes_n % 10)
				b.draw.connect(func():
					if not main.PadS.on:
						b.draw_string(Gothic.strong_font(), Vector2(7, 16), cap, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.DIM if not sel else Gothic.GOLD.darkened(0.2)))
				b.tooltip_text = Gothic.wrap_tip("%s (%s)" % [str(t.get("label", "")), cap])
		else:
			homes_n += 1
			if homes_n < 10 and str(d.get("kind", "")) == "hsubs":
				b.tooltip_text = Gothic.wrap_tip("%s (Shift+%d)" % [str(t.get("label", "")), homes_n])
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
	for px in [Gothic.NOTE, Gothic.NUM]:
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
	elif kind == "ws":
		_ws_glyph(ci, k, c, r, col)
	else:
		_home_glyph(ci, k, c, r, col)


func _home_glyph(ci: CanvasItem, k: String, c: Vector2, r: float, col: Color) -> void:   # the pages' emblems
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
	b.pressed.connect(func(): main._press_goal(k))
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
	var px := Gothic.NOTE
	var f := Gothic.body_font()
	if next:
		var h := _label(sub, Gothic.GOLD, Gothic.NOTE, Gothic.heading_font(), false)
		h.position = Vector2(44, 5)
		h.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(h)
		y = 22.0
	# B7: a goal says all of it (four lines at the most), a size smaller when it takes more than one
	var lines := 4
	var lab := _label(t, Gothic.BONE if next else Gothic.BONE.darkened(0.05), px, f, true)
	lab.max_lines_visible = lines
	lab.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	lab.position = Vector2(44, y)
	lab.size = Vector2(tw, 0)
	lab.custom_minimum_size = Vector2(tw, 0)
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(lab)
	b.tooltip_text = Gothic.wrap_tip(sub + "\n" + t)
	var lh := f.get_height(px) if f else 20.0
	var th := minf(f.get_multiline_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, tw, px).y if f else 20.0, lh * lines)
	b.custom_minimum_size = Vector2(0, maxf(38.0, y + th + (8.0 if th < lh * 2.5 else 13.0)))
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
	Gothic.hint(seal, L_UiSigns.rank(str(d.get("rank", ""))))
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
	who.add_child(_label(str(d.get("who", "")), Gothic.BONE, Gothic.NAME, Gothic.heading_font(), false))
	if str(d.get("faith", "")) != "":
		var fl := _label(str(d.faith), GOD_COL.get(str(d.get("faith_id", "")), Gothic.DIM), Gothic.NOTE, Gothic.body_font(), true)
		who.add_child(fl)
	if str(d.get("title", "")) != "":
		who.add_child(_label(str(d.title), Gothic.GOLD, Gothic.NOTE, Gothic.body_font(), true))
	if d.get("insc", []).size():
		who.add_child(_label(" · ".join(d.insc), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), true))
	head.add_child(who)
	v.add_child(head)
	for r in d.get("stats", []):
		v.add_child(_stat_row(r))
	return v


func _stat_row(r: Dictionary) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.tooltip_text = Gothic.wrap_tip(str(r.get("name", "")) + ": " + str(r.get("desc", "")) + ("\n" + str(r.next) if str(r.get("next", "")) != "" else ""))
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
	var nm := _label(str(r.get("name", "")), Gothic.BONE, Gothic.TEXT, Gothic.body_font(), false)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(nm)
	var val := _label(num(r.get("val", 0)), col.lightened(0.25), Gothic.TEXT, Gothic.heading_font(), false)
	val.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(val)
	if J_n(r.get("gb", 0)) > 0:
		var gb := _label("+" + num(r.gb), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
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
		c.draw_string(hf, Vector2(32, 15), t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, Gothic.BONE)
		var tw := hf.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x
		c.draw_string(bf, Vector2(32 + tw + 8, 15), str(d.get("band", "")), HORIZONTAL_ALIGNMENT_LEFT, w - tw - 40, Gothic.NUM, ink.lightened(0.45))
		var r := Rect2(32, 23, w - 40, 9)
		c.draw_rect(r.grow(1), Color("0b0908"))
		c.draw_rect(Rect2(r.position, Vector2(r.size.x * clampf(val / 100.0, 0, 1), r.size.y)), ink)
		for bd in bands:
			var bx: float = r.position.x + r.size.x * clampf(float(bd.min) / 100.0, 0, 1)
			if bd.min > 0:
				c.draw_line(Vector2(bx, r.position.y - 3), Vector2(bx, r.end.y + 3), Gothic.GOLD.darkened(0.2) if val >= bd.min else Gothic.DIM.darkened(0.3), 1.5)
		if vess != "":
			c.draw_string(bf, Vector2(32, 52), vess, HORIZONTAL_ALIGNMENT_LEFT, w - 40, Gothic.NUM, Gothic.GOLD))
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


## R103: each notice a line (two when its buttons leave too little room): its sign, its first sentence, its own buttons; the whole text on hover. The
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
		Gothic.hint(g, L_UiSigns.word({"ok": "good", "bad": "bad", "story": "story"}.get(c, "info")))
		g.draw.connect(func(): _note_sign(g, c, Vector2(13, 13), col))
		row.add_child(g)
		var words: PackedStringArray = []
		var btns: Array = []
		_note_text(n.get("body", []), words, btns)
		var txt := " ".join(words).strip_edges()
		var lab := _brief(txt, Gothic.BONE, Gothic.TEXT, 2)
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


func _low(b: Button) -> Button:   # the same, on the theme's own plate: a button not on the page yet knows only the engine's
	for st in ["normal", "hover", "pressed", "disabled"]:
		if not b.has_theme_stylebox_override(st):
			b.add_theme_stylebox_override(st, main._ui.theme.get_stylebox(st, "Button"))
	return _small(b)


func _small(b: Button) -> Button:   # R103: a button for a one-line row
	b.add_theme_font_size_override("font_size", Gothic.NOTE)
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


const BOARD_SIGN := {"ledger": ["own", "h-ledger"], "town": ["own", "h-necro"], "market": ["coin", "gold"], "vil": ["own", "map"], "inq": ["rec", "siege"]}

func _board(d: Dictionary, width: float) -> Control:   # B7: every contract a card: who asks, what, by when, what it pays, its button
	var cols := 2 if width >= 640.0 else 1
	var g := GridContainer.new()
	g.columns = cols
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 6)
	var cw := floorf((width - 8.0 * (cols - 1)) / cols)
	for r in d.get("rows", []):
		var over := str(r.get("state", "")) != ""
		var ready: bool = not over and not r.btns.is_empty()
		var col: Color = Gothic.GOLD if ready else (Color("6a5a40") if not over else Color("3a342c"))
		var card := _card_box(col, 3)
		card.custom_minimum_size.x = cw
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		card.add_child(row)
		var gl := Control.new()
		gl.custom_minimum_size = Vector2(26, 26)
		Gothic.hint(gl, str(r.from))
		var sg: Array = BOARD_SIGN.get(str(r.src), ["own", "gate"])
		gl.draw.connect(func(): _sub_glyph(gl, sg, Vector2(13, 13), 10.0, col.lightened(0.15)))
		row.add_child(gl)
		var v := VBoxContainer.new()
		v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		v.add_theme_constant_override("separation", 0)
		row.add_child(v)
		var top := str(r.from)
		if str(r.get("tag", "")) != "":
			top += "  ·  " + str(r.tag)
		var tl := _label(top, Gothic.GOLD.darkened(0.1) if not over else Gothic.DIM, Gothic.NOTE, null, true)
		v.add_child(tl)
		var ask := str(r.ask)
		if int(r.get("of", 0)) > 1:
			ask += "  %d/%d" % [int(r.n), int(r.of)]
		v.add_child(_label(ask, Gothic.BONE if not over else Gothic.DIM, Gothic.TEXT))
		var foot := str(r.state) if over else (str(r.due) + ("  ·  " + str(r.pay) if str(r.pay) != "" else ""))
		v.add_child(_label(foot, Gothic.BONE.darkened(0.3) if not over else Gothic.DIM, Gothic.NOTE))
		for b in r.btns:
			row.add_child(_small(_btn(b)))
		g.add_child(card)
	return g


# ------------------------------------------------------------------ Run prep (R69)
func _prep(d: Dictionary, _width: float) -> Control:   # a kind's name, then its brews as vessels; the armed one lit
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	var nm := _label(str(d.get("name", "")), Gothic.DIM, Gothic.NOTE, Gothic.body_font(), false)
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
	var lab := _label(str(t.get("name", "")), (Gothic.GOLD if sel else Gothic.BONE) if n > 0 else Gothic.DIM, Gothic.NOTE, Gothic.body_font(), true)
	b.custom_minimum_size.x = maxf(150.0, 26 + 12 + 40 + Gothic.body_font().get_string_size(lab.text, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x)
	lab.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lab.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(lab)
	var cnt := _label("×" + str(n), col.lightened(0.2) if n > 0 else Gothic.DIM, Gothic.NOTE, Gothic.heading_font(), false)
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


# ------------------------------------------------------------------ A room won (R73)
func _win(d: Dictionary, _width: float) -> Control:   # the place and the run's road on one line, then what the fight gave, as signs
	var L: Dictionary = d.get("l", {})
	var box := _card_box(Gothic.GOLD, 4)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	box.add_child(v)
	if str(d.get("tip", "")) != "":
		box.tooltip_text = Gothic.wrap_tip(str(d.tip))
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 14)
	v.add_child(top)
	var tl := _label(str(d.get("title", "")), Gothic.GOLD, Gothic.NAME, Gothic.heading_font())
	tl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	top.add_child(tl)
	if bool(d.get("road", false)):
		var rd := _road(d)
		rd.custom_minimum_size.x = clampf(34.0 * float(d.get("rooms", 1)) + 46.0, 150.0, 250.0)
		top.add_child(rd)
	if str(d.get("say", "")) != "":
		v.add_child(_label(str(d.say), Gothic.BONE, Gothic.NOTE))
	var g := HFlowContainer.new()
	g.add_theme_constant_override("h_separation", 16)
	g.add_theme_constant_override("v_separation", 4)
	if int(d.get("xp", 0)) > 0:
		g.add_child(_gain("xp", "+" + num(int(d.xp)), L_UiSigns.word("xp"), Gothic.GOLD, str(L.get("to", "")).format({"n": num(int(d.get("need", 0))), "l": int(d.get("lvl", 0)) + 1})))
	if int(d.get("ups", 0)) > 0:
		g.add_child(_gain("up", str(L.get("up", "Level up")), L_UiSigns.word("you_level"), Gothic.GOLD.lightened(0.2)))
	if int(d.get("gold", 0)) > 0:
		g.add_child(_gain("gold", "+" + num(int(d.gold)), L_UiSigns.coin("gold"), COIN_COL.gold))
	for x in d.get("have", []):
		var hv := _numb(x)
		hv.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		g.add_child(hv)
	for t in d.get("tro", []):
		var th := HBoxContainer.new()
		th.add_theme_constant_override("separation", 4)
		th.tooltip_text = Gothic.wrap_tip(str(t.get("name", "")))
		var fr: Control = main._pic_frame(t.get("ic", {}), 26)
		fr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		(fr.get_child(0) as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
		th.add_child(fr)
		var nl := _label("%s ×%d" % [str(t.get("name", "")), int(t.get("n", 1))], Gothic.BONE, Gothic.NOTE, Gothic.body_font(), false)
		nl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		th.add_child(nl)
		g.add_child(th)
	if g.get_child_count() > 0:
		v.add_child(g)
	else:
		g.free()
	return box


func _gain(g: String, big: String, word: String, col: Color, more := "") -> Control:   # what the fight gave: its sign and how much; its word on hover
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 5)
	h.tooltip_text = Gothic.wrap_tip(word if word != "" else big)
	var s := Control.new()
	s.custom_minimum_size = Vector2(28, 28)
	s.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.draw.connect(func():
		var c := s.size / 2.0
		s.draw_circle(c, 13, Color(0.06, 0.05, 0.04))
		s.draw_arc(c, 13, 0, TAU, 32, col.darkened(0.35), 1.5, true)
		if g == "gold":
			_coin_glyph(s, "gold", c, 8.5, col)
		elif g == "up":
			_rec_glyph(s, "level", c, 8.5, col)
		else:   # xp: a four-pointed star
			var st := PackedVector2Array()
			for j in 8:
				var a := -PI / 2.0 + PI * j / 4.0
				st.append(c + Vector2(cos(a), sin(a)) * (9.5 if j % 2 == 0 else 3.5))
			s.draw_colored_polygon(st, col))
	h.add_child(s)
	var l := _label(big, Gothic.BONE, Gothic.TEXT, Gothic.heading_font(), false)
	l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(l)
	if more != "":
		var ml := _label(more, Gothic.DIM, Gothic.NOTE, null, false)
		ml.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		h.add_child(ml)
	return h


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
	road.tooltip_text = Gothic.wrap_tip("%s %d / %d" % [str(L.get("room", "Room")), room + 1, rooms] + "\n" + L_UiSigns.word("room"))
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
		var bf: Control = Gothic.hint(main._pic_frame(bic, 34), L_UiSigns.word("road_boss"))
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
	var top := HFlowContainer.new()   # large text on a small screen: the button takes a line of its own
	top.add_theme_constant_override("h_separation", 10)
	top.add_theme_constant_override("v_separation", 6)
	var used := int(d.get("used", 0))
	var slots := int(d.get("slots", 0))
	top.add_child(_label("%s %d/%d" % [str(L.get("army", "Army")), used, slots], Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false))
	var mx := maxf(1.0, float(d.get("mx", 1)))
	var p := float(d.get("hp", 0)) / mx
	var hb := _bar(p, Color("b2342a") if p >= 0.35 else Color("e0703a"), 8)
	hb.custom_minimum_size.x = 60
	hb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.tooltip_text = Gothic.wrap_tip("%s %s / %s" % [str(L.get("health", "Health")), num(int(d.get("hp", 0))), num(int(d.get("mx", 0)))])
	top.add_child(hb)
	top.add_child(_label(Gothic.pct(roundi(p * 100.0)), Gothic.BONE, Gothic.TEXT, Gothic.body_font(), false))
	var down := int(d.get("down", 0))
	var hurt := int(d.get("hurt", 0))
	var note := str(L.get("whole", "")) if down == 0 and hurt == 0 else " · ".join(([("%d %s" % [down, str(L.get("down", ""))])] if down else []) + ([("%d %s" % [hurt, str(L.get("hurt", ""))])] if hurt else []))
	top.add_child(_label(note, Color("8fd08a") if down == 0 and hurt == 0 else Gothic.BLOOD.lightened(0.3), Gothic.NOTE, Gothic.body_font(), false))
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
	var band := BoxContainer.new()   # B1: the army and the omens side by side, so the gates start higher
	band.add_theme_constant_override("separation", 8)
	band.add_child(box)
	var om: Dictionary = d.get("omen", {})
	var tm: Dictionary = d.get("tmr", {})
	if not om.is_empty() or not tm.is_empty():
		var oh := BoxContainer.new()
		var ow := clampf(width * 0.3, 150.0, 230.0)
		var line := 10.0 * (top.get_child_count() - 1) + 40.0   # the army's words on one line, with the box's edges
		for x in top.get_children():
			line += x.get_combined_minimum_size().x
		band.vertical = maxf(line, box.get_combined_minimum_size().x) + 8.0 + ow > width   # B7: long words on a big interface: the omens go under the army
		oh.vertical = not band.vertical
		if oh.vertical: oh.custom_minimum_size.x = ow
		oh.add_theme_constant_override("separation", 4)
		if not om.is_empty():
			oh.add_child(_omen_strip(str(om.get("id", "")), str(L.get("today", "")), str(om.get("name", "")), str(om.get("desc", "")), true))
		if not tm.is_empty():
			oh.add_child(_omen_strip(str(tm.get("id", "")), str(L.get("tmr", "")), str(tm.get("name", "")), "%s %s" % [str(L.get("by", "")), str(tm.get("by", ""))], false))
		for o in oh.get_children():
			o.size_flags_horizontal = Control.SIZE_EXPAND_FILL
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
	for x in [[head, Gothic.DIM, Gothic.NOTE, Gothic.body_font()], [name, col.lightened(0.15) if now else Gothic.BONE.darkened(0.15), Gothic.NOTE, Gothic.heading_font()]]:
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
