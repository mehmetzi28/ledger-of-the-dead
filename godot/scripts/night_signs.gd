extends RefCounted
## The night's small drawn signs, and what a choice costs or brings read out of its line: "Two foes. Loud." becomes
## crossed blades with a 2 and a ringing bell, so only what a sign cannot say is left to read.

const Gothic = preload("res://scripts/gothic.gd")
const FLAME := Color("ffb060")
const COST := Color("e08a78")
const GAIN := Color("9fc47a")
const FOES := {"Two": 2, "Three": 3, "Four": 4}
## Sentences a sign says as well, each word for word.
const SAID := {"Loud": "loud", "Very loud": "loud", "Loot": "loot", "A little loot": "loot", "The best loot here": "hoard", "Everyone heals": "heal",
	"Takes time": "time", "It takes a while": "time", "It takes a long time": "time"}
const GOD_SIG := {"hon": "sun", "vesh": "snow", "ulm": "wheat", "choir": "mouth", "dis": "horns"}   # a god -> what stands for it

static var _light: RegEx
static var _foes: RegEx


## A choice's line as [signs, the words left over], the words in the player's language. A sign: [kind, its number or ""].
## Its translation must have as many sentences as the line; one that has not is shown whole beside its signs.
static func read(line: String, told: String) -> Array:
	if _light == null:
		_light = RegEx.create_from_string("(([+−]\\d+) light|[Cc]osts (\\d+) light)$")
		_foes = RegEx.create_from_string("^(Two|Three|Four) (foes|of their dead)$")
	var signs := []
	var left := []
	var parts := parts_of(line)
	for i in parts.size():
		var p: String = parts[i]
		var m := _light.search(p)
		var f := _foes.search(p)
		if m:
			signs.append(["light", m.get_string(2) if m.get_string(2) != "" else "−" + m.get_string(3)])
		elif f:
			signs.append(["foes", str(FOES[f.get_string(1)])])
		elif SAID.has(p):
			signs.append([SAID[p], ""])
		else:
			left.append(i)
	var said := parts_of(told)
	if said.size() != parts.size():
		return [signs, told]
	return [signs, ". ".join(left.map(func(i): return said[i]))]


static func parts_of(s: String) -> PackedStringArray:
	return s.trim_suffix(".").split(". ", false)


## A sign with its number, as a control of its own.
static func chip(kind: String, n: String, tip: String) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.tooltip_text = tip
	var col: Color = {"foes": COST, "loud": COST, "loot": Gothic.GOLD, "hoard": Gothic.GOLD, "heal": GAIN, "light": FLAME, "water": Color("7fb8b0")}.get(kind, Gothic.DIM)
	h.add_child(sign_of(kind, 22, col))
	if n != "":
		var l := Label.new()
		l.text = n
		l.add_theme_font_override("font", Gothic.strong_font())
		l.add_theme_font_size_override("font_size", Gothic.TEXT)
		l.add_theme_color_override("font_color", COST if n.begins_with("−") else (GAIN if n.begins_with("+") else col))
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		h.add_child(l)
	return h


static func sign_of(kind: String, px: int, col: Color) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(px, px)
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.draw.connect(func(): draw(c, kind, c.size / 2.0, px / 2.0, col))
	return c


## One sign, r from its middle c to its edge.
static func draw(ci: CanvasItem, kind: String, c: Vector2, r: float, col: Color) -> void:
	var w := maxf(1.6, r * 0.18)
	var at := func(x: float, y: float) -> Vector2: return c + Vector2(x, y) * r
	var line := func(a: Array) -> void:
		var pts := PackedVector2Array()
		for i in range(0, a.size(), 2):
			pts.append(at.call(a[i], a[i + 1]))
		ci.draw_polyline(pts, col, w, true)
	var line_in := func(a: Array) -> void:   # a line cut into a filled shape
		var pts := PackedVector2Array()
		for i in range(0, a.size(), 2):
			pts.append(at.call(a[i], a[i + 1]))
		ci.draw_polyline(pts, Gothic.INK, w * 0.8, true)
	var fill := func(a: Array, k: Color) -> void:
		var pts := PackedVector2Array()
		for i in range(0, a.size(), 2):
			pts.append(at.call(a[i], a[i + 1]))
		ci.draw_colored_polygon(pts, k)
	match kind:
		"foes":   # two blades crossed
			for s in [-1.0, 1.0]:
				line.call([-0.7 * s, -0.85, 0.5 * s, 0.5])
				line.call([0.72 * s, 0.22, 0.22 * s, 0.72])
				line.call([0.5 * s, 0.5, 0.8 * s, 0.85])
		"light":   # the lantern's flame
			fill.call([0, -0.95, 0.55, 0.1, 0.42, 0.65, 0, 0.9, -0.42, 0.65, -0.55, 0.1], col)
			fill.call([0, -0.05, 0.25, 0.4, 0, 0.75, -0.25, 0.4], Gothic.INK)
		"loud", "hear":   # an ear of rings: heard from afar
			ci.draw_circle(at.call(-0.6, 0), r * 0.2, col)
			for k in 3:
				ci.draw_arc(at.call(-0.6, 0), r * (0.5 + k * 0.42), -0.75, 0.75, 12, col, w, true)
		"loot", "hoard":   # a tied sack
			fill.call([-0.28, -0.35, 0.28, -0.35, 0.75, 0.35, 0.5, 0.85, -0.5, 0.85, -0.75, 0.35], col)
			fill.call([-0.42, -0.9, 0, -0.62, 0.42, -0.9, 0.2, -0.42, -0.2, -0.42], col)
			if kind == "hoard":
				ci.draw_circle(at.call(0, 0.3), r * 0.24, Gothic.INK)
		"heal":
			fill.call([-0.24, -0.8, 0.24, -0.8, 0.24, 0.8, -0.24, 0.8], col)
			fill.call([-0.8, -0.24, 0.8, -0.24, 0.8, 0.24, -0.8, 0.24], col)
		"time":   # an hourglass
			line.call([-0.6, -0.85, 0.6, -0.85])
			line.call([-0.6, 0.85, 0.6, 0.85])
			line.call([-0.45, -0.85, 0.45, 0.85])
			line.call([0.45, -0.85, -0.45, 0.85])
			fill.call([-0.38, 0.8, 0, 0.25, 0.38, 0.8], col)
		"water":
			for k in 3:
				line.call([-0.8, -0.5 + k * 0.5, -0.4, -0.7 + k * 0.5, 0, -0.5 + k * 0.5, 0.4, -0.7 + k * 0.5, 0.8, -0.5 + k * 0.5])
		"speak":   # a mouth's cloud
			line.call([-0.8, -0.65, 0.8, -0.65, 0.8, 0.3, 0, 0.3, -0.4, 0.8, -0.4, 0.3, -0.8, 0.3, -0.8, -0.65])
			for k in 3:
				ci.draw_circle(at.call(-0.4 + k * 0.4, -0.17), r * 0.1, col)
		"dig":   # a spade
			line.call([0, -0.85, 0, 0.2])
			line.call([-0.32, -0.85, 0.32, -0.85])
			fill.call([-0.42, 0.05, 0.42, 0.05, 0.42, 0.5, 0, 0.95, -0.42, 0.5], col)
		"bless":   # a cross with a light round it
			line.call([0, -0.9, 0, 0.9])
			line.call([-0.5, -0.35, 0.5, -0.35])
			ci.draw_arc(at.call(0, -0.35), r * 0.36, 0, TAU, 18, col, w * 0.7, true)
		"know":   # an open eye
			var up := PackedVector2Array()
			var lo := PackedVector2Array()
			for k in 13:
				var x := -0.95 + k * 1.9 / 12.0
				var y := 0.6 * (1.0 - pow(x / 0.95, 2.0))
				up.append(at.call(x, -y))
				lo.append(at.call(x, y))
			ci.draw_polyline(up, col, w, true)
			ci.draw_polyline(lo, col, w, true)
			ci.draw_circle(c, r * 0.28, col)
		"shut":   # an eye still closed
			var lid := PackedVector2Array()
			for k in 13:
				var x := -0.95 + k * 1.9 / 12.0
				lid.append(at.call(x, -0.1 + 0.45 * (1.0 - pow(x / 0.95, 2.0))))
			ci.draw_polyline(lid, col, w, true)
			for x in [-0.5, 0.0, 0.5]:
				line.call([x, 0.38 if x == 0.0 else 0.24, x * 1.25, 0.72 if x == 0.0 else 0.55])
		"stair":
			line.call([-0.8, 0.75, -0.8, 0.3, -0.27, 0.3, -0.27, -0.15, 0.27, -0.15, 0.27, -0.6, 0.8, -0.6])
		"coal":   # a lump with fire in it
			fill.call([-0.75, 0.55, -0.6, -0.2, -0.1, -0.5, 0.55, -0.3, 0.8, 0.35, 0.45, 0.75, -0.4, 0.8], col)
			line_in.call([-0.35, 0.5, -0.1, 0.1, 0.1, 0.35, 0.4, -0.05])
			fill.call([-0.1, -0.62, 0.05, -0.98, 0.2, -0.6], col)
		"thread":   # a spool with its end hanging
			line.call([-0.55, -0.8, 0.55, -0.8])
			line.call([-0.55, 0.5, 0.55, 0.5])
			for k in 4:
				line.call([-0.4, -0.5 + k * 0.27, 0.4, -0.62 + k * 0.27])
			line.call([0.4, 0.2, 0.75, 0.45, 0.45, 0.7, 0.8, 0.95])
		"page":   # a torn leaf with writing
			line.call([-0.55, -0.85, 0.55, -0.85, 0.55, 0.6, 0.3, 0.85, 0.05, 0.6, -0.25, 0.85, -0.55, 0.6, -0.55, -0.85])
			for k in 3:
				line.call([-0.3, -0.5 + k * 0.32, 0.3, -0.5 + k * 0.32])
		"chain":
			for k in 3:
				ci.draw_arc(at.call(-0.5 + k * 0.5, 0.45 - k * 0.45), r * 0.36, 0, TAU, 18, col, w * 1.2, true)
		"picks":   # two bent wires on a ring
			ci.draw_arc(at.call(-0.5, -0.6), r * 0.3, 0, TAU, 16, col, w, true)
			line.call([-0.3, -0.4, 0.6, 0.5, 0.85, 0.3])
			line.call([-0.5, -0.3, 0.1, 0.75, 0.35, 0.65])
		"tallow":   # a candle
			fill.call([-0.32, -0.15, 0.32, -0.15, 0.32, 0.65, -0.32, 0.65], col)
			line.call([-0.7, 0.8, 0.7, 0.8])
			fill.call([0, -0.95, 0.2, -0.5, 0, -0.27, -0.2, -0.5], col)
		"powder":   # a keg with a fuse
			fill.call([-0.45, -0.4, 0.45, -0.4, 0.62, 0.2, 0.45, 0.85, -0.45, 0.85, -0.62, 0.2], col)
			line_in.call([-0.58, 0.02, 0.58, 0.02])
			line_in.call([-0.56, 0.45, 0.56, 0.45])
			line.call([0, -0.4, 0.15, -0.7, 0.5, -0.75])
			ci.draw_circle(at.call(0.62, -0.8), r * 0.14, col)
		"map":   # a folded sheet with a way on it
			line.call([-0.85, -0.55, -0.3, -0.75, 0.3, -0.55, 0.85, -0.75, 0.85, 0.55, 0.3, 0.75, -0.3, 0.55, -0.85, 0.75, -0.85, -0.55])
			line.call([-0.55, 0.3, -0.2, -0.1, 0.15, 0.15, 0.5, -0.3])
			ci.draw_circle(at.call(0.5, -0.3), r * 0.15, col)
		"list":   # a scale: what somebody pays
			line.call([0, -0.85, 0, 0.75])
			line.call([-0.4, 0.8, 0.4, 0.8])
			line.call([-0.7, -0.5, 0.7, -0.65])
			for s in [-1.0, 1.0]:
				ci.draw_arc(at.call(0.68 * s, -0.05), r * 0.27, 0, PI, 12, col, w, true)
				line.call([0.42 * s, -0.05, 0.68 * s, -0.55, 0.94 * s, -0.05])
		"robe":   # a hood with nobody in it
			fill.call([0, -0.95, 0.42, -0.6, 0.45, -0.1, 0.8, 0.85, -0.8, 0.85, -0.45, -0.1, -0.42, -0.6], col)
			fill.call([0, -0.65, 0.22, -0.42, 0.2, -0.08, 0, 0.08, -0.2, -0.08, -0.22, -0.42], Gothic.INK)
		"earth":   # a mound with a stone
			fill.call([-0.9, 0.75, -0.5, 0.35, 0.5, 0.35, 0.9, 0.75], col)
			fill.call([-0.32, 0.25, -0.32, -0.5, 0, -0.85, 0.32, -0.5, 0.32, 0.25], col)
			line_in.call([0, -0.55, 0, -0.05])
			line_in.call([-0.16, -0.38, 0.16, -0.38])
		"rope":   # a noose that saves
			line.call([0, -0.95, 0, -0.25])
			ci.draw_arc(at.call(0, 0.3), r * 0.52, 0, TAU, 22, col, w * 1.3, true)
			for k in 2:
				line.call([-0.16, -0.55 + k * 0.22, 0.16, -0.65 + k * 0.22])
		"salt":   # a bowl heaped with black grains
			fill.call([-0.8, 0.1, 0.8, 0.1, 0.5, 0.75, -0.5, 0.75], col)
			for g in [[-0.4, -0.08], [0, -0.08], [0.4, -0.08], [-0.2, -0.35], [0.2, -0.35], [0, -0.62]]:
				ci.draw_circle(at.call(g[0], g[1]), r * 0.14, col)
		"rats":   # one of them, running
			fill.call([-0.62, 0.3, -0.5, -0.12, -0.05, -0.38, 0.4, -0.22, 0.95, 0.22, 0.85, 0.36, 0.3, 0.42, -0.45, 0.42], col)
			ci.draw_circle(at.call(0.34, -0.34), r * 0.2, col)
			ci.draw_circle(at.call(0.6, 0.08), r * 0.08, Gothic.INK)
			line.call([-0.58, 0.28, -0.85, 0.1, -0.95, -0.25, -0.7, -0.5])
			for x in [-0.3, 0.3]:
				line.call([x, 0.4, x + 0.14, 0.68])
		"bolt":   # a door's bolt, shot home
			fill.call([-0.95, -0.14, 0.95, -0.14, 0.95, 0.14, -0.95, 0.14], col)
			for x in [-0.45, 0.45]:
				fill.call([x - 0.16, -0.5, x + 0.16, -0.5, x + 0.16, 0.5, x - 0.16, 0.5], col)
				line_in.call([x - 0.16, -0.24, x + 0.16, -0.24])
				line_in.call([x - 0.16, 0.24, x + 0.16, 0.24])
			line.call([0, 0.1, 0, 0.62, 0.2, 0.62])
		"pitch":   # a torch, its head dripping
			line.call([-0.6, 0.95, 0.05, 0.05])
			fill.call([-0.28, 0.0, 0.05, -0.32, 0.42, 0.04, 0.12, 0.36], col)
			fill.call([0.0, -0.36, -0.06, -0.72, 0.3, -1.0, 0.42, -0.66, 0.72, -0.5, 0.5, -0.02], col)
			for d in [[0.45, 0.42], [0.62, 0.78]]:
				ci.draw_circle(at.call(d[0], d[1]), r * 0.11, col)
		"shrive":   # a broad candle with a cross in it
			fill.call([-0.48, -0.2, 0.48, -0.2, 0.48, 0.85, -0.48, 0.85], col)
			line_in.call([0, 0.0, 0, 0.66])
			line_in.call([-0.24, 0.22, 0.24, 0.22])
			fill.call([0, -1.0, 0.2, -0.55, 0, -0.3, -0.2, -0.55], col)
			for s in [-1.0, 1.0]:
				line.call([0.45 * s, -0.62, 0.75 * s, -0.78])
		"graft":   # a shoot bound into a cut stem
			line.call([-0.05, 0.95, -0.05, -0.1])
			line.call([-0.32, -0.1, 0.22, -0.1])
			line.call([0.05, 0.3, 0.45, -0.25, 0.5, -0.8])
			fill.call([0.5, -0.45, 0.95, -0.6, 0.85, -0.15], col)
			fill.call([0.46, -0.62, 0.12, -0.98, 0.02, -0.55], col)
			for k in 2:
				line.call([-0.34, 0.5 + k * 0.24, 0.26, 0.36 + k * 0.24])
		"writ":   # a rolled letter with its seal
			fill.call([-0.72, -0.9, 0.72, -0.9, 0.72, -0.62, -0.72, -0.62], col)
			line.call([-0.52, -0.62, -0.52, 0.6, 0.52, 0.6, 0.52, -0.62])
			for k in 2:
				line.call([-0.26, -0.32 + k * 0.3, 0.26, -0.32 + k * 0.3])
			ci.draw_circle(at.call(0, 0.6), r * 0.3, col)
			ci.draw_circle(at.call(0, 0.6), r * 0.11, Gothic.INK)
		"ink":   # a pot with its quill
			fill.call([-0.75, 0.2, 0.25, 0.2, 0.42, 0.9, -0.92, 0.9], col)
			fill.call([-0.5, 0.0, 0.0, 0.0, 0.0, 0.14, -0.5, 0.14], col)
			line.call([-0.25, 0.0, 0.5, -0.65])
			fill.call([0.1, -0.5, 0.35, -0.95, 0.95, -0.95, 0.75, -0.45, 0.3, -0.2], col)
			line_in.call([0.2, -0.32, 0.75, -0.8])
		"hon", "vesh", "ulm", "choir", "dis":
			god(ci, GOD_SIG[kind], c, r, col)
		"skull":
			ci.draw_circle(at.call(0, -0.2), r * 0.65, col)
			fill.call([-0.36, 0.2, 0.36, 0.2, 0.36, 0.8, -0.36, 0.8], col)
			for s in [-0.27, 0.27]:
				ci.draw_circle(at.call(s, -0.15), r * 0.18, Gothic.INK)


## A god's sign: on the Temple's altars and on the night's lantern side alike.
static func god(ci: CanvasItem, g: String, c: Vector2, r: float, col: Color) -> void:
	var w := clampf(r * 0.16, 1.6, 2.5)
	if g == "sun":   # Morrow: the last light, a sun with rays
		ci.draw_circle(c, r * 0.42, col)
		for i in 12:
			var a := TAU * i / 12.0
			ci.draw_line(c + Vector2(cos(a), sin(a)) * r * 0.58, c + Vector2(cos(a), sin(a)) * r * (0.95 if i % 2 == 0 else 0.78), col, w)
	elif g == "snow":   # a six-armed frost star
		for i in 6:
			var a := TAU * i / 6.0 - PI / 2
			var e := c + Vector2(cos(a), sin(a)) * r
			ci.draw_line(c, e, col, w)
			var m := c + Vector2(cos(a), sin(a)) * r * 0.6
			for s in [-1.0, 1.0]:
				var b: float = a + s * 0.7
				ci.draw_line(m, m + Vector2(cos(b), sin(b)) * r * 0.28, col, w * 0.8)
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
			ci.draw_polyline(pts, col, w * 1.2)
	elif g == "wheat":   # a sheaf: a stalk with grains
		ci.draw_line(c + Vector2(0, 1) * r, c + Vector2(0, -0.9) * r, col, w)
		for i in 4:
			var y := -0.75 + i * 0.35
			for s in [-1.0, 1.0]:
				var e: Vector2 = c + Vector2(s * 0.32, y) * r
				ci.draw_line(c + Vector2(0, y + 0.22) * r, e, col, w * 0.8)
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
		ci.draw_polyline(up, col, w * 1.2)
		ci.draw_polyline(lo, col, w * 1.2)
		for i in 5:   # teeth
			var x := -0.5 + i * 0.25
			ci.draw_rect(Rect2(c + Vector2(x - 0.07, -0.2) * r, Vector2(0.14, 0.2) * r), col)
	else:
		ci.draw_circle(c, r * 0.5, col)
