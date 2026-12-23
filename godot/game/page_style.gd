# The page styles: reads the stylesheet (page_css.gd) once, then says how an element looks: the CSS rules that match it
# in order of weight, its own style attribute last, brought down to the few things page.gd draws (a Look).
# A Look keeps its children's Looks, so an element met again under the same parent costs one lookup.
class_name L_PageStyle
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_PageCss = preload("res://game/page_css.gd")
@warning_ignore_restore("shadowed_global_identifier")

const WIDTH := 1280.0   # the page width the @media rules are read for
const TEXT := "#e8dec6ff"   # the colour of text nothing else colours
const LOOKS_MAX := 6000   # Looks kept before the memory starts over

# ------------------------------------------------------------------ the pieces
## An element of the page: what selectors ask about.
class El:
	var tag: String
	var cls: PackedStringArray
	var at: Dictionary   # its attributes, by lower-case name
	var up: El
	var _above := {}
	var _above_known := false

	func _init(tag_: String, cls_: PackedStringArray, at_: Dictionary, up_: El) -> void:
		tag = tag_
		cls = cls_
		at = at_
		up = up_

	## Every tag, .class and #id among its ancestors.
	func above() -> Dictionary:
		if not _above_known:
			_above_known = true
			if up != null:
				_above = up.above().duplicate()
				_above[up.tag] = true
				for c in up.cls: _above["." + c] = true
				if up.at.get("id", "") != "": _above["#" + up.at["id"]] = true
		return _above


## One step of a selector: `button.tab[open]:not(.on)`.
class Part:
	var tag := ""
	var id := ""
	var cls := PackedStringArray()
	var at: Array[PackedStringArray] = []   # [name, operator, value]
	var nots: Array[Part] = []
	var child := false   # the next part is this one's parent (">"), not just any ancestor

	func matches(el: El) -> bool:
		if tag != "" and tag != el.tag: return false
		if id != "" and id != el.at.get("id", ""): return false
		for c in cls:
			if not el.cls.has(c): return false
		for a in at:
			if not el.at.has(a[0]): return false
			var have: String = el.at[a[0]]
			var ok := true
			match a[1]:
				"=": ok = have == a[2]
				"^=": ok = have.begins_with(a[2])
				"$=": ok = have.ends_with(a[2])
				"*=": ok = have.contains(a[2])
				"~=": ok = have.split(" ", false).has(a[2])
			if not ok: return false
		for n in nots:
			if n.matches(el): return false
		return true

	## The one word an ancestor must have for this part to match it.
	func key() -> String:
		if id != "": return "#" + id
		return "." + cls[0] if cls.size() > 0 else tag


## A selector with its declarations.
class Rule:
	var parts: Array[Part] = []   # from the element itself up to its ancestors
	var need := PackedStringArray()   # what must be among the ancestors: a quick no
	var weight := 0
	var order := 0
	var decl: Array[Decl] = []

	func matches(el: El) -> bool:
		if need.size() > 0:
			var above := el.above()
			for k in need:
				if not above.has(k): return false
		return _match_from(0, el)

	func _match_from(i: int, el: El) -> bool:
		if el == null or not parts[i].matches(el): return false
		if i == parts.size() - 1: return true
		if parts[i].child: return _match_from(i + 1, el.up)
		var a := el.up
		while a != null:
			if _match_from(i + 1, a): return true
			a = a.up
		return false


class Decl:
	var prop: String
	var value: String
	var important: bool
	func _init(p: String, v: String, imp: bool) -> void:
		prop = p
		value = v
		important = imp


## How an element looks. Colours are "#rrggbbaa", "" when there is none; sizes in pixels, 0 when not set.
class Look:
	# handed down to the children
	var color := TEXT
	var size := 15.0
	var weight := 400.0
	var italic := false
	var font := ""      # "d" display, "h" heading, "" body
	var caps := ""      # "u" upper case, "s" small capitals
	var align := ""     # "c", "r" or ""
	var vars := {}      # custom properties set by the element or an ancestor (never changed in place)
	# its own
	var display := ""
	var opacity := 0.0
	var underline := false
	var bg := ""
	var border := ""
	var border_left := ""
	var border_w: Array = []
	var radius := 0.0
	var pad: Array = []
	var width := 0.0
	var height := 0.0
	var max_width := 0.0
	var gap := 0.0
	var upright := false   # a flex column
	var wrap := false
	var justify := ""
	var columns := ""
	var grow := false
	var push_right := false   # margin-left: auto
	var span := false         # a grid item across the whole row
	# read from the above once
	var lays := false        # places its children (flex or grid): they are never inline
	var blockish := false
	var inline := false      # display: inline...
	var bg_alpha := 0
	var _kids := {}
	var _run := {}
	var _box := {}

	func inherit(p: Look) -> void:
		color = p.color
		size = p.size
		weight = p.weight
		italic = p.italic
		font = p.font
		caps = p.caps
		align = p.align
		vars = p.vars

	func settle() -> void:
		lays = display.contains("flex") or display.contains("grid")
		inline = display.begins_with("inline")
		for d in ["block", "flex", "grid", "list-item", "table"]:
			if display.begins_with(d): blockish = true
		if bg != "": bg_alpha = bg.substr(7).hex_to_int()

	## A piece of text in this look, as page.gd draws it.
	func run(text: String) -> Dictionary:
		if _run.is_empty():
			_run = {"s": "", "c": color, "z": floorf(size * 10.0 + 0.5) / 10.0}
			if weight >= 600.0: _run["b"] = 1.0
			if italic: _run["i"] = 1.0
			if font != "": _run["f"] = font
			if caps != "": _run["u"] = caps
			if opacity != 0.0: _run["o"] = opacity
			if underline: _run["l"] = 1.0
		var r := _run.duplicate()
		r["s"] = text
		return r

	## An empty box in this look, as page.gd draws it.
	func box(tag: String) -> Dictionary:
		if _box.is_empty(): _box = _make_box(tag)
		var b := _box.duplicate()
		b["kids"] = []
		return b

	func _make_box(tag: String) -> Dictionary:
		var b := {"t": "box", "kids": [], "L": "v"}
		if display.contains("flex"): b["L"] = "v" if upright else ("w" if wrap else "h")
		elif display.contains("grid"): b.merge(L_PageStyle.tracks(columns), true)
		elif tag == "tr": b["L"] = "h"
		if inline: b["inl"] = 1.0
		if gap != 0.0: b["gap"] = floorf(gap + 0.5)
		if bg_alpha > 8: b["bg"] = bg
		if border != "":
			b["bd"] = border
			b["bw"] = border_w
			if border_left != "" and border_left != border and border_w[3] >= 2.0: b["bdl"] = border_left
		if b.has("bg") or b.has("bd"):
			if radius != 0.0: b["rad"] = minf(14.0, radius)
			if pad.size() > 0: b["pad"] = pad
		if grow: b["grow"] = 1.0
		if push_right: b["ml"] = 1.0
		if justify.contains("center"): b["jc"] = "c"
		elif justify.contains("between"): b["jc"] = "b"
		elif justify.contains("end"): b["jc"] = "e"
		if width != 0.0 and width < 400.0: b["w"] = floorf(width + 0.5)
		if max_width != 0.0 and max_width < 900.0: b["mw"] = floorf(max_width + 0.5)
		if opacity != 0.0: b["o"] = opacity
		if span: b["span"] = 1.0
		return b


# ------------------------------------------------------------------ the Look of an element
static var _looks := 0
static var _root: Look = null
static var _app: Look = null
static var app_el: El = null

## The Look of the page's own frame (#app), which every top-level element stands in.
static func app() -> Look:
	_load()
	if _app == null:
		_root = Look.new()
		var bone := colour(_vars.get("--bone", ""))
		if bone != "": _root.color = bone
		var body := El.new("body", PackedStringArray(), {}, null)
		app_el = El.new("div", PackedStringArray(), {"id": "app"}, body)
		_app = _make(app_el, _make(body, _root))
	return _app

## The Look of `el` inside a parent that looks like `p`; `raw` is its attributes as written.
static func of(el: El, p: Look, raw: String) -> Look:
	var quick := el.tag + " " + raw
	var hit: Look = p._kids.get(quick)
	if hit != null: return hit
	# the same without the attributes no style asks about (an action's key, a hint)
	var sig := PackedStringArray([el.tag, ".".join(el.cls)])
	for k: String in el.at:
		if _asked.has(k): sig.append(k + "=" + el.at[k])
	var known := "\u0001".join(sig)
	hit = p._kids.get(known)
	if hit == null:
		_looks += 1
		hit = _make(el, p)
		p._kids[known] = hit
	p._kids[quick] = hit
	return hit

## Called between pages: too many Looks remembered, start over.
static func trim() -> void:
	if _looks > LOOKS_MAX: forget()

static func forget() -> void:
	_looks = 0
	if _app != null: _app._kids.clear()


# The declarations that hold for an element: the matching rules', the heaviest last, then its own style attribute's.
static func _cascade(el: El) -> Dictionary:
	var hits: Array[Rule] = []
	var words := PackedStringArray()
	for c in el.cls: words.append("." + c)
	words.append(el.tag)
	words.append("*")
	for w in words:
		for r: Rule in _rules.get(w, []):
			if r.matches(el) and not hits.has(r): hits.append(r)
	hits.sort_custom(func(a: Rule, b: Rule) -> bool: return a.weight < b.weight if a.weight != b.weight else a.order < b.order)
	var d := {}
	var fixed := {}   # set by an !important declaration
	for r in hits:
		for e in r.decl:
			if e.important: fixed[e.prop] = true
			elif fixed.has(e.prop): continue
			d[e.prop] = e.value
	var own: String = el.at.get("style", "")
	if own != "":
		for x in split_top(own, ";"):
			var i := x.find(":")
			if i <= 0: continue
			var p := x.substr(0, i).strip_edges().to_lower()
			if not fixed.has(p): d[p] = x.substr(i + 1).strip_edges()
	return d


static func _make(el: El, p: Look) -> Look:
	var d := _cascade(el)
	var s := Look.new()
	s.inherit(p)
	var own_vars := {}
	for k: String in d:
		if k.begins_with("--"): own_vars[k] = d[k]
	if own_vars.size() > 0: s.vars = p.vars.merged(own_vars, true)
	for k: String in d:
		var v: String = d[k]
		if v.contains("var("): d[k] = _resolve(v, s.vars)

	_read_font(s, d, el.tag, p.size)
	var c: String = d.get("color", "")
	if c != "":
		var col := colour(c.replacen("currentcolor", p.color))
		if col != "": s.color = col
	var op := J.n(d.get("opacity", "1"))
	if op < 1.0: s.opacity = op
	var ta: String = d.get("text-align", "")
	if ta != "": s.align = "c" if ta == "center" else ("r" if ta == "right" or ta == "end" else "")
	s.underline = d.get("text-decoration", "").contains("underline")
	s.display = "none" if d.get("visibility", "") == "hidden" else d.get("display", "")

	var bg := _either(d, "background-color", "background").replacen("currentcolor", s.color)
	if bg != "" and not bg.begins_with("none"): s.bg = _bg_colour(bg)
	_read_border(s, d)
	var rad: String = d.get("border-radius", "")
	if rad != "":
		var m := _px_rx.search(rad)
		if m != null: s.radius = m.get_string(1).to_float()
		elif rad.contains("50%") or rad.contains("999"): s.radius = 99.0
	var pad: String = d.get("padding", "")
	if pad != "":   # one to four sizes: top, right, bottom, left
		var z := []
		for x in _words(pad): z.append(floorf(_px(x, s.size) + 0.5))
		var right: float = z[1] if z.size() > 1 else z[0]
		s.pad = [z[0], right, z[2] if z.size() > 2 else z[0], z[3] if z.size() > 3 else right]

	s.width = _px(d.get("width", ""), s.size)
	if s.width == 0.0: s.width = _px(d.get("min-width", ""), s.size)
	s.height = _px(d.get("height", ""), s.size)
	s.max_width = _px(d.get("max-width", ""), s.size)
	var gap := _either(d, "gap", "column-gap")
	if gap != "":
		var w := _words(gap)
		s.gap = _px(w[-1], s.size)
		if s.gap == 0.0: s.gap = _px(w[0], s.size)
	if s.display.contains("flex"):
		s.upright = d.get("flex-direction", "").contains("column")
		s.wrap = d.get("flex-wrap", "").begins_with("wrap")
		s.justify = d.get("justify-content", "")
	if s.display.contains("grid"): s.columns = d.get("grid-template-columns", "")
	var fl := _either(d, "flex", "flex-grow")
	s.grow = fl != "" and "123456789".contains(fl[0])
	s.push_right = d.get("margin-left", "").begins_with("auto")
	s.span = _span_rx.search(d.get("grid-column", "")) != null
	s.settle()
	return s


static func _read_font(s: Look, d: Dictionary, tag: String, parent_size: float) -> void:
	var size: String = d.get("font-size", "")
	var weight: String = d.get("font-weight", "")
	var family: String = d.get("font-family", "")
	var style: String = d.get("font-style", "")
	var font: String = d.get("font", "")
	if font != "":   # the shorthand fills in what is not said by itself
		var m := _font_rx.search(font)
		if m != null:
			if size == "": size = m.get_string(1) + m.get_string(2)
			if family == "": family = m.get_string(3)
		var w := _weight_rx.search(font)
		if w != null and weight == "": weight = w.get_string(1)
		if style == "" and _italic_rx.search(font) != null: style = "italic"
	if size != "":
		var m := _size_rx.search(size)
		if m != null:
			var n := m.get_string(1).to_float()
			match m.get_string(2):
				"px": s.size = n
				"rem": s.size = 15.0 * n
				"em": s.size = parent_size * n
				"%": s.size = parent_size * n / 100.0
		elif size.contains("small"): s.size = parent_size * 0.85
		elif size.contains("larger"): s.size = parent_size * 1.2
	if weight == "bold": s.weight = 700.0
	elif weight == "normal": s.weight = 400.0
	elif weight.is_valid_float() and weight.to_float() != 0.0: s.weight = weight.to_float()
	if style != "": s.italic = style == "italic"
	if family != "": s.font = "d" if family.contains("Cinzel") else ("h" if family.contains("Garamond") else "")
	if weight == "" and tag.length() == 2 and tag[0] == "h" and "123456".contains(tag[1]): s.weight = maxf(s.weight, 600.0)
	if tag == "b" or tag == "strong": s.weight = maxf(s.weight, 700.0)
	if tag == "em" or (tag == "i" and style == ""): s.italic = true
	var tt: String = d.get("text-transform", "")
	if tt == "uppercase": s.caps = "u"
	elif tt == "none": s.caps = ""
	if d.get("font-variant", "").contains("small-caps"): s.caps = "s"


static func _read_border(s: Look, d: Dictionary) -> void:
	var w := [0.0, 0.0, 0.0, 0.0]
	var col := ""
	var all: String = d.get("border", "").replacen("currentcolor", s.color)
	if all != "" and _no_border_rx.search(all) == null:
		col = colour(all)
		if col != "": w.fill(_border_width(all))
	var sides := ["border-top", "border-right", "border-bottom", "border-left"]
	for i in 4:
		var v: String = d.get(sides[i], "").replacen("currentcolor", s.color)
		if v == "": continue
		if _no_border_rx.search(v) != null:
			w[i] = 0.0
			continue
		var c := colour(v)
		if c == "": continue
		w[i] = _border_width(v)
		if col == "": col = c
		if i == 3: s.border_left = c
	var over: String = d.get("border-color", "")
	if over != "":
		over = colour(over.replacen("currentcolor", s.color))
		if over != "": col = over
	if col != "" and w.max() > 0.0:
		s.border = col
		s.border_w = w

static func _border_width(v: String) -> float:
	var m := _px_rx.search(v)
	var n := floorf(m.get_string(1).to_float() + 0.5) if m != null else 1.0
	return n if n != 0.0 else 1.0


static func _either(d: Dictionary, a: String, b: String) -> String:
	var v: String = d.get(a, "")
	return v if v != "" else d.get(b, "")

static func _words(s: String) -> PackedStringArray:
	return _ws_rx.sub(s, " ", true).strip_edges().split(" ")

static func _px(v: String, em: float) -> float:   # "12px" or "1.5em"; anything else is 0
	var m := _len_rx.search(v)
	if m == null: return 0.0
	var n := m.get_string(1).to_float()
	return n * em if m.get_string(2) == "em" else n

static func _resolve(v: String, vars: Dictionary) -> String:   # var(--name, fallback), up to 8 levels deep
	for _level in 8:
		if not v.contains("var("): break
		var out := ""
		var i := 0
		for m in _var_rx.search_all(v):
			var k := m.get_string(1)
			var to: String = vars[k] if vars.has(k) else _vars.get(k, m.get_string(2).strip_edges())
			out += v.substr(i, m.get_start() - i) + to
			i = m.get_end()
		v = out + v.substr(i)
	return v

## A grid's columns, as page.gd lays them out: as many as fit at a smallest width, or one track each ("f" shares the
## room, "a" is as wide as its content, a number is pixels).
static func tracks(columns: String) -> Dictionary:
	var fit := _autofit_rx.search(columns)
	if fit != null: return {"L": "g", "minw": fit.get_string(1).to_float()}
	var tr := []
	var rep := _repeat_rx.search(columns)
	if rep != null:
		tr.resize(rep.get_string(1).to_int())
		tr.fill("f")
	else:
		for x in split_top(columns.strip_edges(), " "):
			if x == "": continue
			if _share_rx.search(x) != null: tr.append("f")
			elif _fixed_rx.search(x) != null: tr.append(x.to_float())
			else: tr.append("a")
	return {"L": "g", "tr": tr} if tr.size() > 1 else {"L": "v"}


# ------------------------------------------------------------------ colours
const NAMED := {"white": "#ffffff", "black": "#000000", "red": "#ff0000"}

## The first colour in a CSS value as "#rrggbbaa", or "".
static func colour(v: String) -> String:
	v = v.strip_edges()
	if v == "": return ""
	if v.contains("color-mix("): v = _mixed(v)
	var hex := _hex_rx.search(v)
	var rgb := _rgb_rx.search(v)
	if rgb != null and (hex == null or rgb.get_start() < hex.get_start()):
		var a := 1.0
		var at := rgb.get_string(4)
		if at.ends_with("%"): a = at.to_float() / 100.0
		elif at != "": a = at.to_float()
		return "#" + _hex2(rgb.get_string(1).to_float()) + _hex2(rgb.get_string(2).to_float()) + _hex2(rgb.get_string(3).to_float()) + _hex2(a * 255.0)
	if hex != null:
		var h := hex.get_string(1).to_lower()
		if h.length() <= 4:
			var twice := ""
			for c in h: twice += c + c
			h = twice
		if h.length() == 6: h += "ff"
		return "#" + h if h.length() == 8 else ""
	return NAMED.get(v.to_lower(), "")

static func _hex2(x: float) -> String:
	return "%02x" % int(clampf(floorf(x + 0.5), 0.0, 255.0))

# color-mix(in srgb, A 40%, B) worked out, the innermost first
static func _mixed(v: String) -> String:
	for _level in 6:
		if not v.contains("color-mix("): break
		var out := ""
		var i := 0
		for m in _mix_rx.search_all(v):
			var share := 0.5
			if m.get_string(2) != "": share = m.get_string(2).to_float() / 100.0
			elif m.get_string(4) != "": share = 1.0 - m.get_string(4).to_float() / 100.0
			out += v.substr(i, m.get_start() - i) + _mix(colour(m.get_string(1)), colour(m.get_string(3)), share)
			i = m.get_end()
		v = out + v.substr(i)
	return v

static func _mix(a: String, b: String, share: float) -> String:
	var p := _channels(a)
	var q := _channels(b)
	var alpha := p[3] * share + q[3] * (1.0 - share)
	var out := "#"
	for i in 3:
		out += _hex2((p[i] * p[3] * share + q[i] * q[3] * (1.0 - share)) / alpha if alpha != 0.0 else 0.0)
	return out + _hex2(alpha)

static func _channels(c: String) -> PackedFloat64Array:
	if c == "": return PackedFloat64Array([0.0, 0.0, 0.0, 0.0])
	return PackedFloat64Array([float(c.substr(1, 2).hex_to_int()), float(c.substr(3, 2).hex_to_int()), float(c.substr(5, 2).hex_to_int()), float(c.substr(7, 2).hex_to_int())])

# A background is drawn as one flat colour: the lowest layer's, or a gradient's first.
static func _bg_colour(v: String) -> String:
	var layers := split_top(v, ",")
	var last := layers[-1].strip_edges()
	if not last.contains("gradient(") and not last.begins_with("url("): return colour(last)
	for x in layers:
		if not x.contains("url("): return colour(x)
	return ""


# ------------------------------------------------------------------ the stylesheet
static var _rules := {}   # by the .class, tag or * its last part names: an Array of Rules
static var _vars := {}    # :root's custom properties
static var _asked := {"style": true, "id": true}   # the attributes a selector asks about, and these two
static var _count := 0

const PROPS := ["display", "grid-template-columns", "flex-direction", "flex-wrap", "flex", "flex-grow", "justify-content", "grid-column",
	"color", "background", "background-color", "border", "border-top", "border-right", "border-bottom", "border-left", "border-color",
	"border-radius", "font", "font-size", "font-weight", "font-style", "font-family", "font-variant", "text-transform", "text-align",
	"opacity", "gap", "column-gap", "padding", "width", "height", "min-width", "max-width", "margin-left", "visibility", "text-decoration"]

static func _load() -> void:
	if _count > 0: return
	_read_sheet(_comment_rx.sub(L_PageCss.CSS, "", true))

static func _read_sheet(css: String) -> void:
	var i := 0
	while true:
		var open := css.find("{", i)
		if open < 0: return
		var head := css.substr(i, open - i).strip_edges()
		var end := _closing(css, open + 1)
		var body := css.substr(open + 1, end - open - 1)
		if not head.begins_with("@"): _add_rules(head, body)
		elif head.begins_with("@media") and _media_holds(head.substr(6)): _read_sheet(body)
		i = end + 1

static func _closing(css: String, from: int) -> int:   # the } that ends the block opened just before `from`
	var depth := 1
	while true:
		var m := _brace_rx.search(css, from)   # braces, and quoted text to step over
		if m == null: return css.length()
		from = m.get_end()
		if m.get_string() == "{": depth += 1
		elif m.get_string() == "}":
			depth -= 1
			if depth == 0: return m.get_start()
	return css.length()

static func _media_holds(query: String) -> bool:
	for q in query.split(","):
		if _media_skip_rx.search(q) != null: continue
		var ok := true
		for m in _media_width_rx.search_all(q):
			var n := m.get_string(2).to_float()
			if (WIDTH > n) if m.get_string(1) == "max" else (WIDTH < n): ok = false
		if ok: return true
	return false

static func _add_rules(head: String, body: String) -> void:
	var decl: Array[Decl] = []
	for x in split_top(body, ";"):
		var i := x.find(":")
		if i < 0: continue
		var p := x.substr(0, i).strip_edges().to_lower()
		if not (p.begins_with("--") or PROPS.has(p)): continue
		var v := x.substr(i + 1).strip_edges()
		var imp := v.ends_with("!important")
		decl.append(Decl.new(p, v.trim_suffix("!important").strip_edges(), imp))
	if decl.is_empty(): return
	for x in split_top(head, ","):
		x = x.strip_edges()
		if x == ":root":
			for e in decl:
				if e.prop.begins_with("--"): _vars[e.prop] = e.value
			continue
		var r := _selector(x)
		if r == null: continue
		r.decl = decl
		r.order = _count
		_count += 1
		var last := r.parts[0]
		var word := "." + last.cls[0] if last.cls.size() > 0 else (last.tag if last.tag != "" else "*")
		if not _rules.has(word): _rules[word] = []
		_rules[word].append(r)

# A selector read into its parts, or null when it asks for something a drawn page never has (a hover, a pseudo-element,
# a sibling).
static func _selector(s: String) -> Rule:
	var bare := _not_rx.sub(s, "", true)
	if bare == "" or bare.contains(":") or _attr_rx.sub(bare, "", true).contains("+") or _attr_rx.sub(bare, "", true).contains("~"): return null
	var r := Rule.new()
	var child := false
	var steps := _words(s.replace(">", " > "))
	for i in range(steps.size() - 1, -1, -1):
		if steps[i] == ">":
			child = true
			continue
		var p := _part(steps[i])
		if p == null: return null
		if r.parts.size() > 0:
			r.parts[-1].child = child
			if p.key() != "": r.need.append(p.key())
		child = false
		r.parts.append(p)
		r.weight += (10000 if p.id != "" else 0) + (p.cls.size() + p.at.size() + p.nots.size()) * 100 + (1 if p.tag != "" else 0)
	return r

static func _part(s: String) -> Part:
	var p := Part.new()
	for m in _not_rx.search_all(s):
		var n := _part(m.get_string(1).strip_edges())
		if n == null: return null
		p.nots.append(n)
	s = _not_rx.sub(s, "", true)
	for m in _attr_rx.search_all(s):
		p.at.append(PackedStringArray([m.get_string(1), m.get_string(2), m.get_string(3)]))
		_asked[m.get_string(1)] = true
	s = _attr_rx.sub(s, "", true)
	for m in _class_rx.search_all(s): p.cls.append(m.get_string(1))
	s = _class_rx.sub(s, "", true)
	for m in _id_rx.search_all(s): p.id = m.get_string(1)
	s = _id_rx.sub(s, "", true)
	var t := _tag_rx.search(s)
	if t != null:
		if t.get_string() != "*": p.tag = t.get_string().to_lower()
		s = s.substr(t.get_end())
	return p if s == "" else null

## `s` split at a character that stands outside (), [] and quotes.
static func split_top(s: String, at: String) -> PackedStringArray:
	if not (s.contains("(") or s.contains("[") or s.contains("\"") or s.contains("'")): return s.split(at)
	var out := PackedStringArray()
	var cut := at.unicode_at(0)
	var depth := 0
	var quote := 0
	var start := 0
	for i in s.length():
		var c := s.unicode_at(i)
		if quote != 0:
			if c == quote: quote = 0
		elif c == 34 or c == 39: quote = c
		elif c == 40 or c == 91: depth += 1
		elif c == 41 or c == 93: depth -= 1
		elif c == cut and depth == 0:
			out.append(s.substr(start, i - start))
			start = i + 1
	out.append(s.substr(start))
	return out

static func _rx(p: String) -> RegEx:
	return RegEx.create_from_string(p)

static var _ws_rx := _rx("\\s+")
static var _comment_rx := _rx("/\\*[\\s\\S]*?\\*/")
static var _brace_rx := _rx("[{}]|\"[^\"]*\"|'[^']*'")
static var _media_skip_rx := _rx("prefers-|pointer|hover|print|orientation|aspect")
static var _media_width_rx := _rx("\\((max|min)-width:\\s*([0-9.]+)px\\)")
static var _not_rx := _rx(":not\\(([^()]*)\\)")
static var _attr_rx := _rx("\\[([\\w-]+)(?:([~^$*|]?=)\\s*\"?([^\"\\]]*)\"?)?\\]")
static var _class_rx := _rx("\\.([\\w-]+)")
static var _id_rx := _rx("#([\\w-]+)")
static var _tag_rx := _rx("^(\\*|[a-zA-Z][\\w-]*)")
static var _var_rx := _rx("var\\(\\s*(--[\\w-]+)\\s*(?:,([^()]*(?:\\([^()]*\\))?[^()]*))?\\)")
static var _font_rx := _rx("(?:^|\\s)([0-9.]+)(px|em|rem|%)(?:/[0-9.]+\\w*)?\\s+(.*)$")
static var _weight_rx := _rx("(?:^|\\s)(bold|[1-9]00)(?=\\s)")
static var _italic_rx := _rx("(^|\\s)italic\\s")
static var _size_rx := _rx("^([0-9.]+)(px|em|rem|%)$")
static var _len_rx := _rx("^([0-9.]+)(px|em)$")
static var _px_rx := _rx("([0-9.]+)px")
static var _no_border_rx := _rx("^(none|0)\\b")
static var _span_rx := _rx("-1|span\\s*[2-9]")
static var _autofit_rx := _rx("repeat\\(\\s*auto-(?:fill|fit)\\s*,\\s*minmax\\(\\s*([0-9.]+)px")
static var _repeat_rx := _rx("^repeat\\(\\s*([0-9]+)\\s*,")
static var _share_rx := _rx("fr|minmax\\([^,]*,\\s*[0-9.]*fr")
static var _fixed_rx := _rx("^[0-9.]+px$")
static var _hex_rx := _rx("(?i)#([0-9a-f]{3,8})\\b")
static var _rgb_rx := _rx("(?i)rgba?\\(\\s*([0-9.]+)[\\s,]+([0-9.]+)[\\s,]+([0-9.]+)(?:\\s*[,/]\\s*([0-9.]+%?))?\\s*\\)")
static var _mix_rx := _rx("color-mix\\(\\s*in\\s+\\w+\\s*,\\s*((?:[^(),]|\\([^()]*\\))+?)\\s*(?:([0-9.]+)%)?\\s*,\\s*((?:[^(),]|\\([^()]*\\))+?)\\s*(?:([0-9.]+)%)?\\s*\\)")
