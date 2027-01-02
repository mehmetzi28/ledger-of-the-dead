extends RefCounted
## The client's look: iron-rimmed plates with cut corners and gold hairlines over near-black fields, muted crimson and
## old gold, Cinzel for headings and EB Garamond for text (OFL, in godot/fonts). Every UI texture is drawn here at
## start-up (A5, docs/design/08-art.md): no images are shipped for the UI.

const INK := Color("0b0908")
const STONE := Color("3a342e")
const PARCH := Color("1c1612")
const BONE := Color("dccfb4")
const DIM := Color("ada18b")   # B8: the readable grey, 7 : 1 on a plate; nothing that must be read is darker
const OFF := Color("8b8172")   # words of a thing that is shut or switched off
const GOLD := Color("c9a24a")
const CRIMSON := Color("8e1f1a")
const BLOOD := Color("b2342a")

## B8: the one type scale. Every word in the client is one of these six sizes (at 1600x900; the window scales them):
const NUM := 13     # a number or a letter drawn on a picture, a badge
const NOTE := 15    # what stands under a name, tags, prices, hints
const TEXT := 17    # sentences, choices, buttons
const NAME := 19    # the name of a thing: a card's, a row's
const HEAD := 22    # a section's heading
const TITLE := 28   # a page's or a moment's title
const SIZES := [NUM, NOTE, TEXT, NAME, HEAD, TITLE]
const TWICE := 350    # what is asked twice wants two presses: a double click, in milliseconds, is one

static var _fonts := {}


## How far two colours stand apart (WCAG: 1 to 21).
static func contrast(a: Color, b: Color) -> float:
	var la := _lum(a)
	var lb := _lum(b)
	return (maxf(la, lb) + 0.05) / (minf(la, lb) + 0.05)


static func _lum(c: Color) -> float:
	var l := c.srgb_to_linear()
	return 0.2126 * l.r + 0.7152 * l.g + 0.0722 * l.b


static var _lifted := {}
## A colour for words: the same one, lightened as far as it must be to stand 4.5 : 1 from the lightest plate.
static func readable(c: Color) -> Color:
	if not _lifted.has(c):
		var out := c
		while contrast(out, PARCH) < 4.55:
			out = out.lightened(0.04)
		_lifted[c] = out
	return _lifted[c]


## The size on the scale nearest to a page's own (its stylesheet has many).
static func step(px: float) -> int:
	if px < 16.0:
		return NOTE
	if px < 18.0:
		return TEXT
	if px < 20.5:
		return NAME
	return HEAD if px < 25.0 else TITLE
static var _theme: Theme


static func font(name: String) -> FontFile:
	if not _fonts.has(name):
		# the imported font resource: it is what an exported build carries (the raw .ttf is not in the pack)
		var path := "res://fonts/%s.ttf" % name
		_fonts[name] = load(path) as FontFile if ResourceLoader.exists(path) else null
	return _fonts[name]


static func heading_font() -> Font:
	return font("Cinzel-Bold")


static func body_font() -> Font:
	return font("EBGaramond-Regular")


static func strong_font() -> Font:
	return font("EBGaramond-SemiBold")


# ---------------------------------------------------------------- drawn textures
## A5: a plate: cut corners, a field lit from above, a bevelled rim, an optional gold hairline set in from the rim and
## gold corner brackets. Drawn once per look and nine-sliced: panels, buttons and cards all come from here.
static func plate(w: int, h: int, o: Dictionary) -> ImageTexture:
	var cut: int = o.get("cut", 4)
	var rim: int = o.get("rim", 2)
	var rc: Color = o.get("rim_c", Color("4a3d2c"))
	var top: Color = o.get("top", Color("221a14"))
	var bot: Color = o.get("bot", Color("110d0a"))
	var hair: int = o.get("hair", 0)
	var hc: Color = o.get("hair_c", Color(GOLD, 0.45))
	var left: int = o.get("left", 0)
	var lc: Color = o.get("left_c", rc)
	var orn: bool = o.get("orn", false)
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	for y in h:
		for x in w:
			var dx := mini(x, w - 1 - x)
			var dy := mini(y, h - 1 - y)
			if dx + dy < cut:
				continue   # the cut corner
			var d := mini(mini(dx, dy), dx + dy - cut)
			var c: Color
			if d == 0:
				c = INK
			elif d <= rim:
				c = rc
				if y < h >> 1 and dy <= dx:
					c = rc.lightened(0.22)   # light from above
				elif y >= h >> 1 and dy <= dx:
					c = rc.darkened(0.35)
				elif x >= w >> 1:
					c = rc.darkened(0.15)
				if d == rim:
					c = c.darkened(0.3)
			else:
				var t := float(y) / float(h - 1)
				c = top.lerp(bot, t)
				var inner := d - rim
				if inner < 6:
					c = c.darkened(0.3 * (1.0 - inner / 6.0))   # the field sinks under the rim
				if hair > 0 and d == hair:
					c = c.lerp(Color(hc.r, hc.g, hc.b), hc.a)
			if left > 0 and x <= left + 1 and x >= 1 and d > 0:
				c = lc.lerp(lc.darkened(0.4), float(y) / float(h))
			img.set_pixel(x, y, c)
	if orn:
		# gold brackets in each corner, with a small diamond where they meet
		var g := GOLD.darkened(0.1)
		var at: int = hair + 3 if hair > 0 else rim + 3
		var ln := 14
		for k in 4:
			var fx := k % 2 == 1
			var fy := k >= 2
			for i in ln:
				for th in 2:
					for pt in [Vector2i(at + i, at + th), Vector2i(at + th, at + i)]:
						var px: int = w - 1 - pt.x if fx else pt.x
						var py: int = h - 1 - pt.y if fy else pt.y
						var a := 1.0 - float(i) / float(ln) * 0.7
						img.set_pixel(px, py, img.get_pixel(px, py).lerp(g, a))
			for ddy in range(-2, 3):
				for ddx in range(-2, 3):
					if absi(ddx) + absi(ddy) <= 2:
						var cx: int = at + 4 + ddx
						var cy: int = at + 4 + ddy
						img.set_pixel(w - 1 - cx if fx else cx, h - 1 - cy if fy else cy, Color("e8c873") if absi(ddx) + absi(ddy) < 2 else g.darkened(0.3))
	return ImageTexture.create_from_image(img)


static var _cards := {}


## A card: a small plate with its edge colour and a coloured strip on the left (tier, kind, state).
static func card(edge: Color, left := 4, bg := Color("181310"), strip := Color(0, 0, 0, 0)) -> StyleBoxTexture:
	var key := "%s/%d/%s/%s" % [edge.to_html(), left, bg.to_html(), strip.to_html()]
	if not _cards.has(key):
		var top := bg.lightened(0.07) if bg.a > 0.05 else Color(0, 0, 0, 0)
		var bot := bg.darkened(0.3) if bg.a > 0.05 else Color(0, 0, 0, 0)
		var tex := plate(48, 48, {"cut": 3, "rim": 1, "rim_c": edge.darkened(0.4).lerp(STONE, 0.3), "top": top, "bot": bot,
			"left": maxi(0, left - 1), "left_c": (strip if strip.a > 0 else edge).darkened(0.1)})
		_cards[key] = _boxtex(tex, maxi(8, left + 4), Vector4(10 + maxi(0, left - 1), 8, 10, 8))
	return _cards[key]


static func _boxtex(tex: Texture2D, m: int, pad := Vector4(10, 8, 10, 8)) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = tex
	s.texture_margin_left = m
	s.texture_margin_top = m
	s.texture_margin_right = m
	s.texture_margin_bottom = m
	s.axis_stretch_horizontal = StyleBoxTexture.AXIS_STRETCH_MODE_STRETCH
	s.axis_stretch_vertical = StyleBoxTexture.AXIS_STRETCH_MODE_STRETCH
	s.content_margin_left = pad.x
	s.content_margin_top = pad.y
	s.content_margin_right = pad.z
	s.content_margin_bottom = pad.w
	return s


static func _flat(bg: Color, border := Color(0, 0, 0, 0), bw := 0) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(bw)
	return s


## The theme every Control of the client uses.
## A panel's plate with a rim of this colour (iron; or the Ledger's cover, when one is worn).
static func panel_box(rim: Color) -> StyleBoxTexture:
	return _boxtex(plate(128, 128, {"cut": 6, "rim": 3, "rim_c": rim, "top": Color("1d1612"), "bot": Color("0e0b09"),
		"hair": 7, "hair_c": Color(GOLD, 0.35), "orn": true, "seed": 11}), 30, Vector4(20, 18, 20, 18))


static func theme() -> Theme:
	if _theme:
		return _theme
	var t := Theme.new()
	if body_font():
		t.default_font = body_font()
	t.default_font_size = TEXT

	# A5: panels are iron-rimmed plates with a gold hairline and corner brackets; buttons are bronze-rimmed plates
	var pan := panel_box(Color("3b3128"))
	t.set_stylebox("panel", "PanelContainer", pan)
	t.set_stylebox("panel", "Panel", _boxtex(pan.texture, 30))

	var bp := Vector4(14, 6, 14, 7)
	t.set_stylebox("normal", "Button", _boxtex(plate(64, 40, {"cut": 4, "rim": 2, "rim_c": Color("5b4932"), "top": Color("2c221a"), "bot": Color("15100d"), "seed": 21}), 10, bp))
	t.set_stylebox("hover", "Button", _boxtex(plate(64, 40, {"cut": 4, "rim": 2, "rim_c": GOLD.darkened(0.15), "top": Color("3a2c20"), "bot": Color("1b1410"),
		"hair": 4, "hair_c": Color(GOLD, 0.25), "seed": 22}), 10, bp))
	t.set_stylebox("pressed", "Button", _boxtex(plate(64, 40, {"cut": 4, "rim": 2, "rim_c": BLOOD, "top": Color("1a0d0b"), "bot": Color("3a1512"), "seed": 23}), 10, Vector4(14, 7, 14, 6)))
	t.set_stylebox("disabled", "Button", _boxtex(plate(64, 40, {"cut": 4, "rim": 1, "rim_c": Color("2c251f"), "top": Color("16120f"), "bot": Color("100d0b"), "seed": 24}), 10, bp))
	t.set_stylebox("focus", "Button", _flat(Color(0, 0, 0, 0), GOLD, 1))
	t.set_color("font_color", "Button", BONE)
	t.set_color("font_hover_color", "Button", Color("f3e7cc"))
	t.set_color("font_pressed_color", "Button", Color("f3e7cc"))
	t.set_color("font_disabled_color", "Button", OFF)
	t.set_color("font_outline_color", "Button", INK)
	t.set_constant("outline_size", "Button", 3)
	if strong_font():
		t.set_font("font", "Button", strong_font())
	t.set_font_size("font_size", "Button", TEXT)

	for k in ["normal", "hover", "pressed", "disabled", "focus"]:
		t.set_stylebox(k, "OptionButton", t.get_stylebox(k, "Button"))
	t.set_color("font_color", "OptionButton", BONE)

	t.set_color("font_color", "Label", BONE)
	t.set_color("font_outline_color", "Label", INK)
	t.set_constant("outline_size", "Label", 2)
	t.set_color("default_color", "RichTextLabel", BONE)
	t.set_font_size("normal_font_size", "RichTextLabel", TEXT)
	t.set_stylebox("normal", "LineEdit", _boxtex(plate(64, 40, {"cut": 2, "rim": 1, "rim_c": Color("4a3d2c"), "top": Color("080605"), "bot": Color("110d0b"), "seed": 31}), 8, Vector4(12, 6, 12, 6)))
	t.set_color("font_color", "LineEdit", BONE)
	t.set_color("font_placeholder_color", "LineEdit", DIM)

	# R87: sliders: an iron groove filled with old blood up to a gold diamond
	var groove := _flat(Color("0d0a08"), Color("3b3128"), 1)
	groove.content_margin_top = 4
	groove.content_margin_bottom = 4
	t.set_stylebox("slider", "HSlider", groove)
	var filled := _flat(CRIMSON, BLOOD, 1)
	filled.content_margin_top = 4
	filled.content_margin_bottom = 4
	t.set_stylebox("grabber_area", "HSlider", filled)
	t.set_stylebox("grabber_area_highlight", "HSlider", filled)
	t.set_icon("grabber", "HSlider", _diamond(GOLD))
	t.set_icon("grabber_highlight", "HSlider", _diamond(Color("f3d98a")))

	# bars: a crimson fill in an iron trough
	var trough := _flat(Color("0d0a08"), Color("3b3128"), 1)
	trough.set_content_margin_all(2)
	t.set_stylebox("background", "ProgressBar", trough)
	var fill := _flat(CRIMSON)
	fill.border_color = BLOOD
	fill.border_width_top = 1
	t.set_stylebox("fill", "ProgressBar", fill)

	var sb := _flat(Color("15110d"))
	t.set_stylebox("scroll", "VScrollBar", sb)
	t.set_stylebox("grabber", "VScrollBar", _flat(Color("4a3d2c")))
	t.set_stylebox("grabber_highlight", "VScrollBar", _flat(Color("6b5a3a")))
	t.set_stylebox("grabber_pressed", "VScrollBar", _flat(GOLD.darkened(0.3)))
	t.set_stylebox("panel", "TooltipPanel", _boxtex(plate(64, 48, {"cut": 3, "rim": 2, "rim_c": GOLD.darkened(0.35), "top": Color("1f1813"), "bot": Color("0e0b09"), "seed": 41}), 10, Vector4(12, 8, 12, 8)))
	t.set_color("font_color", "TooltipLabel", BONE)
	t.set_font_size("font_size", "TooltipLabel", TEXT)
	t.set_color("font_outline_color", "TooltipLabel", INK)
	t.set_constant("outline_size", "TooltipLabel", 2)
	_theme = t
	return t


## R103: a hover text broken into lines of about n letters (a tooltip does not wrap by itself, so a long one ran
## across the whole screen).
static func wrap_tip(s: String, n := 56) -> String:
	if s.length() <= n:
		return s
	var out: PackedStringArray = []
	for para in s.split("\n"):
		var line := ""
		for w in para.split(" ", false):
			if line != "" and line.length() + 1 + w.length() > n:
				out.append(line)
				line = w
			else:
				line = w if line == "" else line + " " + w
		out.append(line)
	return "\n".join(out)


## What a sign says under the pointer (the words: game/ui_signs.gd). A press still goes through it to what lies beneath.
static func hint(c: Control, words: String) -> Control:
	c.tooltip_text = wrap_tip(words)
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	return c


## The same for a part of a drawing: n-th clear pane over it, moved by the drawing itself whenever the part moves.
static func pane(c: Control, n: int, r: Rect2, words: String) -> void:
	while c.get_child_count() <= n:
		c.add_child(hint(Control.new(), ""))
	var p: Control = c.get_child(n)
	p.position = r.position
	p.size = r.size
	p.tooltip_text = wrap_tip(words)
	p.visible = words != ""


static var tr_nums := false   # numbers drawn in the field are grouped the Turkish way (main._sync_locale)
static var _big_rx: RegEx
static var _comma_rx: RegEx
## Whole numbers of four digits or more in shown words get their thousands apart: 11,397, in Turkish 11.397.
static func thousands(s: String, tr := false) -> String:
	if s.length() < 4:
		return s
	if tr and s.contains(","):   # the rules group some numbers themselves, the English way
		if _comma_rx == null:
			_comma_rx = RegEx.create_from_string("(?<![\\w.,])\\d{1,3}(?:,\\d{3})+(?![\\w]|[.,]\\d)")
		for m in _comma_rx.search_all(s):   # the same length, so the places hold
			s = s.left(m.get_start()) + m.get_string().replace(",", ".") + s.substr(m.get_end())
	if _big_rx == null:
		_big_rx = RegEx.create_from_string("(?<![\\w.,#/])\\d{4,}(?![\\w/]|[.,]\\d)")
	var ms := _big_rx.search_all(s)
	for i in range(ms.size() - 1, -1, -1):
		var n := ms[i].get_string()
		var out := ""
		while n.length() > 3:
			out = ("." if tr else ",") + n.right(3) + out
			n = n.left(-3)
		s = s.left(ms[i].get_start()) + n + out + s.substr(ms[i].get_end())
	return s


## R103: the first sentence of a text (up to ". ", "! " or "? "), for a one-line summary whose whole text goes on hover.
static func first_sentence(s: String) -> String:
	var best := -1
	for mark in [". ", "! ", "? ", "。"]:
		var i := s.find(mark)
		if i > 0 and (best < 0 or i < best):
			best = i
	return s if best < 0 else s.substr(0, best + 1)


static func _diamond(c: Color) -> ImageTexture:
	var img := Image.create(20, 20, false, Image.FORMAT_RGBA8)
	for y in 20:
		for x in 20:
			var d := absf(x - 9.5) + absf(y - 9.5)
			if d <= 9.0:
				var edge := clampf(9.0 - d, 0.0, 1.0)
				var cc := c.darkened(0.45) if d > 6.5 else c
				img.set_pixel(x, y, Color(cc.r, cc.g, cc.b, edge))
	return ImageTexture.create_from_image(img)


## A heading: Cinzel in old gold with a thin crimson rule under it.
static func heading(txt: String, px := HEAD, c := GOLD) -> Label:
	var l := Label.new()
	l.text = upper(txt) if px >= HEAD else txt
	l.language = tongue(txt)
	if heading_font():
		l.add_theme_font_override("font", heading_font())
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", c)
	l.add_theme_constant_override("outline_size", 4)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if px >= HEAD:
		var rule := StyleBoxFlat.new()
		rule.bg_color = Color(0, 0, 0, 0)
		rule.border_color = CRIMSON
		rule.border_width_bottom = 1
		rule.content_margin_bottom = 4
		rule.content_margin_top = 6
		l.add_theme_stylebox_override("normal", rule)
	return l


## A darkening at the screen's edges, over the 3D view and under the panels.
static func vignette() -> ColorRect:
	var r := ColorRect.new()
	r.set_anchors_preset(Control.PRESET_FULL_RECT)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Shader.new()
	sh.code = """shader_type canvas_item;
void fragment() {
	vec2 d = (UV - 0.5) * vec2(1.0, 1.2);
	float v = smoothstep(0.32, 0.9, length(d));
	float n = fract(sin(dot(floor(FRAGCOORD.xy * 0.5), vec2(12.9898, 78.233))) * 43758.5453);
	COLOR = vec4(0.02, 0.015, 0.01, v * 0.8 + n * 0.025);
}"""
	var m := ShaderMaterial.new()
	m.shader = sh
	r.material = m
	return r


## A percentage as the game's language writes it: "95%", or "%95" in Turkish.
static func pct(n: int) -> String:
	return ("%" + str(n)) if TranslationServer.get_locale().begins_with("tr") else (str(n) + "%")


## In capitals, as the game's language writes them: Turkish i becomes İ.
static func upper(s: String) -> String:
	return (s.replace("i", "İ") if TranslationServer.get_locale().begins_with("tr") else s).to_upper()


static var tr_table: Script = null   # game/tr.gd, once the rules are running (bridge.gd)
static var _turkish := {}

## The language Cinzel should write `txt` in. Names stay English in the Turkish game, and a Turkish i in Cinzel's small
## capitals has a dot ("QUİLL"): a text with no Turkish word in it is an English name. "" keeps the game's own language.
static func tongue(txt: String) -> String:
	if tr_table == null or not TranslationServer.get_locale().begins_with("tr"):
		return ""
	if _turkish.is_empty():   # the words that only the Turkish side of the dictionary has
		var en := {}
		for e in tr_table.TR_DICT.d.values():
			for w in _words(str(e[0])): en[w] = true
		for e in tr_table.TR_DICT.d.values():
			for w in _words(str(e[1])):
				if not en.has(w): _turkish[w] = true
	for w in _words(txt):
		if _turkish.has(w):
			return ""
	return "en"


static func _words(s: String) -> PackedStringArray:
	for c in "0123456789#%+-/·.,:;()[]\"'’?!&":
		s = s.replace(c, " ")
	return s.to_lower().split(" ", false)
