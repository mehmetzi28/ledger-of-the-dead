extends RefCounted
## The client's look: worn stone frames around dark, ink-stained parchment, muted crimson and old gold, Cinzel for
## headings and EB Garamond for text (the web game's own fonts, OFL, in godot/fonts). Every texture is drawn here from
## noise at start-up: no images are shipped or borrowed.

const INK := Color("0b0908")
const STONE := Color("3a342e")
const PARCH := Color("1c1612")
const BONE := Color("dccfb4")
const DIM := Color("948a78")
const GOLD := Color("c9a24a")
const CRIMSON := Color("8e1f1a")
const BLOOD := Color("b2342a")

static var _fonts := {}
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


# ---------------------------------------------------------------- textures from noise
static func _noise(seed_: int, freq: float, kind := FastNoiseLite.TYPE_SIMPLEX_SMOOTH) -> FastNoiseLite:
	var n := FastNoiseLite.new()
	n.seed = seed_
	n.frequency = freq
	n.noise_type = kind
	n.fractal_octaves = 4
	return n


## A frame: a stone rim of `rim` pixels (bevelled, cracked, two rivets a corner) around an ink-stained parchment field.
static func frame(w: int, h: int, rim: int, seed_: int, edge := Color(0, 0, 0, 0), field := PARCH) -> ImageTexture:
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	var grain := _noise(seed_, 0.09)
	var blot := _noise(seed_ + 7, 0.025)
	var crack := _noise(seed_ + 3, 0.05, FastNoiseLite.TYPE_CELLULAR)
	crack.cellular_return_type = FastNoiseLite.RETURN_DISTANCE2_SUB
	for y in h:
		for x in w:
			var d := mini(mini(x, y), mini(w - 1 - x, h - 1 - y))
			var c: Color
			if d < rim:
				var g := grain.get_noise_2d(x, y) * 0.5 + 0.5
				c = STONE.darkened(0.25).lerp(STONE.lightened(0.18), g)
				if crack.get_noise_2d(x, y) > 0.82:
					c = c.darkened(0.45)
				# light from the top left, shadow to the bottom right
				if x < rim and x <= y and x <= w - 1 - x:
					c = c.lightened(0.08)
				if y >= h - rim and h - 1 - y <= x:
					c = c.darkened(0.25)
				if d == 0 or d == rim - 1:
					c = INK
				elif edge.a > 0 and d == rim - 2:
					c = edge
			else:
				var g := grain.get_noise_2d(x * 1.7, y * 1.7) * 0.5 + 0.5
				var b := blot.get_noise_2d(x, y) * 0.5 + 0.5
				c = field.darkened(0.2).lerp(field.lightened(0.12), g * 0.6 + b * 0.4)
				var inner := float(d - rim)
				var fade := float(mini(10, rim))
				if inner < fade:
					c = c.darkened(0.35 * (1.0 - inner / fade))   # the field sinks into the frame
			img.set_pixel(x, y, c)
	# rivets in the corners
	if rim >= 8:
		for p in [Vector2i(rim / 2, rim / 2), Vector2i(w - 1 - rim / 2, rim / 2), Vector2i(rim / 2, h - 1 - rim / 2), Vector2i(w - 1 - rim / 2, h - 1 - rim / 2)]:
			for dy in range(-2, 3):
				for dx in range(-2, 3):
					if dx * dx + dy * dy <= 4:
						var rc := Color("6b5a3a") if dx + dy < 0 else Color("2a2217")
						img.set_pixel(p.x + dx, p.y + dy, rc)
	return ImageTexture.create_from_image(img)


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
static func theme() -> Theme:
	if _theme:
		return _theme
	var t := Theme.new()
	if body_font():
		t.default_font = body_font()
	t.default_font_size = 19

	t.set_stylebox("panel", "PanelContainer", _boxtex(frame(160, 160, 12, 11), 24, Vector4(20, 18, 20, 18)))
	t.set_stylebox("panel", "Panel", _boxtex(frame(160, 160, 12, 11), 24))

	var btn_field := Color("241c16")
	t.set_stylebox("normal", "Button", _boxtex(frame(96, 40, 5, 21, Color(0, 0, 0, 0), btn_field), 11, Vector4(14, 6, 14, 7)))
	t.set_stylebox("hover", "Button", _boxtex(frame(96, 40, 5, 22, GOLD.darkened(0.25), btn_field.lightened(0.08)), 11, Vector4(14, 6, 14, 7)))
	t.set_stylebox("pressed", "Button", _boxtex(frame(96, 40, 5, 23, BLOOD, Color("2a1210")), 11, Vector4(14, 7, 14, 6)))
	t.set_stylebox("disabled", "Button", _boxtex(frame(96, 40, 5, 24, Color(0, 0, 0, 0), Color("15110e")), 11, Vector4(14, 6, 14, 7)))
	t.set_stylebox("focus", "Button", _flat(Color(0, 0, 0, 0), GOLD, 1))
	t.set_color("font_color", "Button", BONE)
	t.set_color("font_hover_color", "Button", Color("f3e7cc"))
	t.set_color("font_pressed_color", "Button", Color("f3e7cc"))
	t.set_color("font_disabled_color", "Button", Color("5f574b"))
	t.set_color("font_outline_color", "Button", INK)
	t.set_constant("outline_size", "Button", 3)
	if strong_font():
		t.set_font("font", "Button", strong_font())
	t.set_font_size("font_size", "Button", 18)

	for k in ["normal", "hover", "pressed", "disabled", "focus"]:
		t.set_stylebox(k, "OptionButton", t.get_stylebox(k, "Button"))
	t.set_color("font_color", "OptionButton", BONE)

	t.set_color("font_color", "Label", BONE)
	t.set_color("font_outline_color", "Label", INK)
	t.set_constant("outline_size", "Label", 2)
	t.set_color("default_color", "RichTextLabel", BONE)
	t.set_font_size("normal_font_size", "RichTextLabel", 17)
	t.set_stylebox("normal", "LineEdit", _boxtex(frame(96, 40, 4, 31, Color(0, 0, 0, 0), Color("0f0c0a")), 9, Vector4(12, 6, 12, 6)))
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
	t.set_stylebox("tooltip", "TooltipPanel", _boxtex(frame(96, 64, 5, 41), 11, Vector4(12, 8, 12, 8)))
	t.set_color("font_color", "TooltipLabel", BONE)
	_theme = t
	return t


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
static func heading(txt: String, px := 22, c := GOLD) -> Label:
	var l := Label.new()
	l.text = txt.to_upper() if px >= 20 else txt
	if heading_font():
		l.add_theme_font_override("font", heading_font())
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", c)
	l.add_theme_constant_override("outline_size", 4)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if px >= 19:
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
