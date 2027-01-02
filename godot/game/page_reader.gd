# The page reader: turns a page's HTML into the layout tree page.gd draws. The pages are written as HTML by the ui_*.gd
# files; how each element looks comes from page_style.gd.
#   view0(html)       the tree of a piece of page: boxes, paragraphs, buttons, selects, inputs, bars
#   view_blocks(html) the same, keeping the trees of the top-level blocks that did not change
#   buttons(html)     only what can be pressed (a fight's screen, which Godot draws itself)
#   plain(), tx()     the plain text of a piece of HTML, and the same in the player's language
class_name L_PageReader
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_PageStyle = preload("res://game/page_style.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiInput = preload("res://game/ui_input.gd")
const L_UiView = preload("res://game/ui_view.gd")
@warning_ignore_restore("shadowed_global_identifier")

const VOID := {"br": 1, "img": 1, "input": 1, "hr": 1, "meta": 1, "link": 1, "wbr": 1, "source": 1}   # never closed
const SKIP := {"svg": 1, "style": 1, "script": 1, "kbd": 1, "template": 1, "noscript": 1, "canvas": 1}   # not read
const INLINE := {"span": 1, "b": 1, "strong": 1, "i": 1, "em": 1, "a": 1, "small": 1, "code": 1, "abbr": 1, "sup": 1, "sub": 1,
	"u": 1, "s": 1, "q": 1, "time": 1, "mark": 1, "kbd": 1}
const LETTERING := {"b": 1, "i": 1, "em": 1, "strong": 1, "u": 1, "small": 1}   # inside a button these do not part words
const HEADS := ["win-h", "group-h", "rub", "sect-h", "card-h"]   # classes that make a heading
const ENTITIES := {"&amp;": "&", "&lt;": "<", "&gt;": ">", "&quot;": "\"", "&middot;": "·", "&rarr;": "→", "&larr;": "←",
	"&times;": "×", "&minus;": "−", "&hellip;": "…", "&nbsp;": " ", "&mdash;": "—", "&ndash;": "–", "&ldquo;": "“", "&rdquo;": "”"}
const NODE := "<!--[\\s\\S]*?-->|<(/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)"   # a comment, a tag (1 closing, 2 name, 3 attributes) or text (4)

static var _rx := {}
static func _re(p: String) -> RegEx:   # a pattern, compiled once
	var r: RegEx = _rx.get(p)
	if r == null:
		r = RegEx.create_from_string(p)
		_rx[p] = r
	return r

static var _ws_rx := _re("\\s+")
static var _pct_rx := RegEx.create_from_string("(?<![%\\d.,])(\\d[\\d.,]*)%(?!\\d)")
static var _dec_rx := RegEx.create_from_string("(?<![\\d.,])(\\d+)\\.(\\d{1,2})(?![\\d.])")   # 2.5, not 1.500
static var _date_rx := RegEx.create_from_string("\\b([A-Z][a-z]{2}) (\\d+), (\\d\\d):(\\d\\d) ([AP]M)\\b")
const MONTHS := {"Jan": "Oca", "Feb": "Şub", "Mar": "Mar", "Apr": "Nis", "May": "May", "Jun": "Haz", "Jul": "Tem", "Aug": "Ağu", "Sep": "Eyl", "Oct": "Eki", "Nov": "Kas", "Dec": "Ara"}
static var _az_rx := _re("[A-Za-z]")
static var _node_rx := _re(NODE)

# ------------------------------------------------------------------ text
static func _squash(s: String) -> String:   # one space for any run of white space, none at the ends
	return _ws_rx.sub(s, " ", true).strip_edges()

static func _turkish() -> bool:
	return L_Scenes.VIEW is Dictionary and L_Scenes.VIEW.get("lang") == "tr"

static func _tr(s: String) -> String:   # trText(s), its memory looked up here first
	var hit = L_UiView.TR_MEMO.d.get(s)
	return hit[1] if hit != null else J.s(L_UiView.trText(s))

static func decode(s: String) -> String:   # &amp; and the like
	if not s.contains("&"): return s
	var out := ""
	var i := 0
	for m in _re("&(?:#([0-9]+)|[a-z]+);").search_all(s):
		var code := m.get_string(1)
		out += s.substr(i, m.get_start() - i) + (String.chr(code.to_int()) if code != "" else str(ENTITIES.get(m.get_string(), " ")))
		i = m.get_end()
	return out + s.substr(i)

static var _plain := {}
static func plain(h) -> String:   # a piece of HTML as plain text (key hints left out)
	var s: String = J.s(h) if J.t(h) else ""
	var hit = _plain.get(s)
	if hit != null: return hit
	var t := s
	if t.contains("<"):
		if t.contains("<kbd>"): t = _re("<kbd>[\\s\\S]*?</kbd>").sub(t, "", true)
		t = _re("<[^>]*>").sub(t, " ", true)
	t = _squash(decode(t))
	if _plain.size() > 20000: _plain.clear()
	_plain[s] = t
	return t

static var _tw := []        # data/turn_words.json: [words every such text holds, its pattern, what to say instead]
static var _tw_memo := {}

static func turns() -> bool:   # does each fighter have its turn in the fight the player is in, or in the next one?
	return L_GameTurns.on if L_GameData.S is Dictionary and J.eq(L_GameData.S.get("mode"), "battle") else L_GameTurns.want

## The rules' texts speak of the old fights, in which the army struck by itself. Where each fighter has its turn, this says
## it for that fight, in English and before the Turkish is looked up. In the table # is a number, as in data/tr.json.
static func of_turns(s: String) -> String:
	if not turns(): return s
	var hit = _tw_memo.get(s)
	if hit != null: return hit
	if _tw.is_empty():
		for w in J.data("turn_words", "WORDS"):
			var parts: PackedStringArray = str(w[0]).split("#")
			var longest := ""
			for p in parts: if p.length() > longest.length(): longest = p
			var said := str(w[1])
			for i in range(1, parts.size()):
				var at := said.find("#")
				if at >= 0: said = said.left(at) + "${%d}" % i + said.substr(at + 1)
			_tw.append([longest, RegEx.create_from_string("\\Q" + "\\E(\\d+(?:[.,]\\d+)?)\\Q".join(parts) + "\\E"), said])
	var out := s
	for w in _tw:
		if out.contains(w[0]): out = w[1].sub(out, w[2], true)
	if _tw_memo.size() > 20000: _tw_memo.clear()
	_tw_memo[s] = out
	return out

static func tx(s) -> String:   # plain text in the player's language
	var p := of_turns(plain(s))
	if not _turkish() or J.s(s).begins_with("<span lang=\"en\">"): return p   # a name kept in English
	return _tr_line(p)

static func _tr_line(s: String) -> String:   # one line in Turkish; numbers its way too: %95, 2,5 and 23 Ara 15:02
	if _az_rx.search(s) != null: s = _tr(s)
	if s.contains("."): s = _dec_rx.sub(s, "$1,$2", true)
	if s.contains("M"):
		var m := _date_rx.search(s)
		if m != null: s = s.replace(m.get_string(), "%s %s %02d:%s" % [m.get_string(2), MONTHS[m.get_string(1)], m.get_string(3).to_int() % 12 + (12 if m.get_string(5) == "PM" else 0), m.get_string(4)])
	return _pct_rx.sub(s, "%$1", true) if s.contains("%") else s

static func attrs(raw: String) -> Dictionary:   # name -> value ("" for a bare name), names in lower case
	var o := {}
	if raw == "": return o
	for m in _re("([\\w:-]+)(?:\\s*=\\s*\"([^\"]*)\"|\\s*=\\s*'([^']*)')?").search_all(raw):
		var k := m.get_string(1).to_lower()
		if not o.has(k): o[k] = m.get_string(2) if m.get_start(2) >= 0 else m.get_string(3)   # written twice: the first counts
	return o

static func _first(a: Dictionary, names: Array) -> String:   # the first of these attributes that says something
	for n in names:
		if a.get(n, "") != "": return a[n]
	return ""

static func _part(s: String, pattern: String) -> String:   # the pattern's first group in s, or ""
	var m := _re(pattern).search(s)
	return m.get_string(1) if m != null else ""

static var _pair_rx := {}
static func _close_of(src: String, tag: String, from: int) -> int:   # the end of the tag that closes a <tag> opened just before `from`, or -1
	var r: RegEx = _pair_rx.get(tag)
	if r == null:
		r = _re("<!--[\\s\\S]*?-->|<(/?)" + tag + "(?![a-zA-Z0-9])([^>]*)>")
		_pair_rx[tag] = r
	var depth := 1
	while true:
		var m := r.search(src, from)
		if m == null: return -1
		from = m.get_end()
		if m.get_start(2) < 0: continue   # a comment
		if m.get_string(1) != "":
			depth -= 1
			if depth == 0: return from
		elif not m.get_string(2).strip_edges().ends_with("/"): depth += 1
	return -1

# ------------------------------------------------------------------ pictures
# Every painted icon is an SVG the client asks for by id ("i12", its place in `pictures`). mark_icons() turns the icons
# in a page into <lotdicon> tags: k= a painted icon, sg= a stat glyph, raw= any other small drawing (its place in `drawings`).
const INK := "#0a0806"
const ICON_CLS := {"b": "fill:C", "m": "fill:M", "dk": "fill:#0a0807", "bn": "fill:#e9dfc6", "gd": "fill:#d3a64d",
	"glint": "fill:#ffe9a8;opacity:.7", "lf": "fill:#4b6031", "fl": "fill:#8f7c66",
	"st": "fill:none;stroke:#0a0807;stroke-width:1.4;stroke-linecap:round;stroke-linejoin:round",
	"stb": "fill:none;stroke:C;stroke-linecap:round", "c": "fill:#1a1410",
	"cs": "fill:none;stroke:#1a1410;stroke-width:1.6;stroke-linecap:round", "s": "fill:none;stroke:C;stroke-width:1.8;stroke-linecap:round",
	"gold": "fill:#c9a24a", "ember": "fill:#e0703a"}   # what the icons' classes stand for: C its colour, M the same darkened
static var pictures: Array[String] = []
static var drawings: Array[String] = []
static var _picture_id := {}
static var _drawing_id := {}
static var _span_pic := {}   # a painted icon's span -> its picture's id
static var _glyph_pic := {}
static var _drawn_pic := {}

static func _pic(svg: String) -> String:
	if not _picture_id.has(svg):
		_picture_id[svg] = "i" + str(pictures.size())
		pictures.append(svg)
	return _picture_id[svg]

static func picture(id: String) -> String:
	var i := id.substr(1).to_int()
	return pictures[i] if i >= 0 and i < pictures.size() else ""

static func mark_icons(h = null) -> String:
	var html: String = J.s(h)
	if not (html.contains("<span class=\"ico ") or html.contains("<span class=\"sg sg-") or html.contains("<svg class=\"")): return html
	var out := PackedStringArray()
	var i := 0
	var next_rx := _re("<span class=\"(ico |sg sg-)|<svg class=\"")
	while true:
		var m := next_rx.search(html, i)
		if m == null: break
		var at := m.get_start()
		var kind := m.get_string(1)
		var end := _close_of(html, "span", html.find(">", at) + 1) if kind != "" else html.find("</svg>", at)
		if end < 0: break
		if kind == "": end += 6
		out.append(html.substr(i, at - i))
		var piece := html.substr(at, end - at)
		if kind == "ico ": out.append(_icon_tag(piece))
		elif kind != "": out.append(_glyph_tag(piece))
		else: out.append(_drawing_tag(piece))
		i = end
	out.append(html.substr(i))
	return "".join(out)

static func _icon_tag(span: String) -> String:
	if not _span_pic.has(span):
		var svg := clean_icon(span)
		_span_pic[span] = _pic(svg) if svg != "" else ""
	if _span_pic[span] == "": return ""
	var cls := _part(span, "^<span class=\"([^\"]*)\"")
	return "<lotdicon k=\"%s\" tier=\"%s\" rank=\"%s\" class=\"%s\">" % [_span_pic[span], _part(cls, "\\bt([0-9])\\b"), _part(cls, "\\br([0-9])\\b"), cls]

static func _glyph_tag(span: String) -> String:
	var cls := _part(span, "^<span class=\"([^\"]*)\"")
	var k := _part(cls, "\\bsg-(\\w+)")
	return "<lotdicon sg=\"%s\" say=\"%s\" class=\"%s\">" % [k, _part(span, "aria-label=\"([^\"]*)\""), cls] if L_UiIcons.SG_PATH.has(k) else span

static func _told(k: String, name: String) -> String:   # a stat glyph in words (asked for by path: ui_signs.gd itself reads this file)
	return load("res://game/ui_signs.gd").labelled(k, name)

static func _drawing_tag(svg: String) -> String:   # only a small one that stands by itself; the rest are the page's scenery
	if svg.length() >= 3000 or not svg.contains("viewBox=") or _re("<use\\b|url\\(#|<svg[\\s\\S]*<svg").search(svg, 4) != null: return ""
	if not _drawing_id.has(svg):
		_drawing_id[svg] = drawings.size()
		drawings.append(svg)
	return "<lotdicon raw=\"%d\" class=\"%s\" w=\"%s\">" % [_drawing_id[svg], _part(svg, "^<svg class=\"([^\"]*)\""), _part(svg, "\\swidth=\"([0-9.]+)\"")]

## A painted icon's span as an SVG that stands by itself: its colours written in, no filters or gradients.
static func clean_icon(h: String) -> String:
	var m := _re("<svg[^>]*?style=\"color:([^;\"]+)[^\"]*\"[^>]*>([\\s\\S]*)</svg>").search(h)
	if m == null: return ""
	var c := m.get_string(1)
	if _re("(?i)^#[0-9a-f]{3,6}$").search(c) == null: c = "#8a7f70"
	var shape := "<(path|circle|ellipse|rect|polygon|polyline|line)\\b"
	var body := _re("\\sfilter=\"[^\"]*\"").sub(m.get_string(2), "", true)
	body = _re(shape + "[^>]*\\b(fill|stroke)=\"url\\([^\"]*\\)\"[^>]*/>").sub(body, "", true)
	body = _re(shape + "[^>]*class=\"[^\"]*\\btx\\b[^\"]*\"[^>]*/>").sub(body, "", true)
	var out := ""
	var i := 0
	for t in _re("<([a-zA-Z]+)\\b([^>]*?)(/?)>").search_all(body):
		out += body.substr(i, t.get_start() - i) + "<" + t.get_string(1) + _styled(t.get_string(2)) + t.get_string(3) + ">"
		i = t.get_end()
	body = out + body.substr(i)
	body = _re("\\bC\\b(?=[;\"])").sub(body, c, true)
	body = _re("\\bM\\b(?=[;\"])").sub(body, _shade(c, "#0a0807", 0.62), true)
	body = _re("url\\(#[^)]*\\)").sub(body.replace("currentColor", c), "none", true)
	return "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 64 64\" width=\"64\" height=\"64\" fill=\"" + c + "\">" + body + "</svg>"

static func _styled(at: String) -> String:   # a shape's classes and style attribute as one style attribute
	var cls_rx := _re("\\sclass=\"([^\"]*)\"")
	var sty_rx := _re("\\sstyle=\"([^\"]*)\"")
	var st := PackedStringArray()
	for m in cls_rx.search_all(at):
		for c in _ws_rx.sub(m.get_string(1), " ", true).split(" "):
			if ICON_CLS.has(c): st.append(ICON_CLS[c])
	at = cls_rx.sub(at, "", true)
	for m in sty_rx.search_all(at):
		if m.get_string(1) != "": st.append(m.get_string(1))
	return sty_rx.sub(at, "", true) + (" style=\"" + ";".join(st) + "\"" if st.size() > 0 else "")

static func _shade(a: String, b: String, share: float) -> String:   # `share` of colour a, the rest b
	var h := a.trim_prefix("#")
	if h.length() == 3: h = h[0] + h[0] + h[1] + h[1] + h[2] + h[2]
	var out := "#"
	for i in 3:
		out += "%02x" % int(floorf(h.substr(i * 2, 2).hex_to_int() * share + b.substr(1 + i * 2, 2).hex_to_int() * (1.0 - share) + 0.5))
	return out

static func _glyph(k: String, col: String) -> String:   # a stat glyph's picture in this colour, "" when there is none
	var key := k + col
	if not _glyph_pic.has(key):
		var c := col.substr(0, 7)
		var body: String = J.s(L_UiIcons.SG_PATH.get(k, ""))
		if body != "":
			body = body.replace(" class=\"k\"", " fill=\"none\" stroke=\"" + INK + "\" stroke-opacity=\".62\" stroke-width=\".7\" stroke-linecap=\"round\"")
			body = body.replace(" class=\"d\"", " fill=\"" + INK + "\" fill-opacity=\".75\"")
			body = body.replace(" class=\"o\"", " fill=\"none\" stroke=\"" + c + "\" stroke-width=\"1.25\" stroke-linecap=\"round\" stroke-linejoin=\"round\"")
			body = _pic("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 10 10\" width=\"40\" height=\"40\" fill=\"" + c + "\">" + body.replace("currentColor", c) + "</svg>")
		_glyph_pic[key] = body
	return _glyph_pic[key]

static func _drawn(raw: String, col: String) -> String:   # any other drawing's picture, 48 pixels, in this colour
	var c := col.substr(0, 7)
	var key := raw + "|" + c
	if not _drawn_pic.has(key):
		var svg := drawings[raw.to_int()].replace("currentColor", c)
		svg = _re("\\s(class|aria-hidden|role)=\"[^\"]*\"").sub(svg, "", true)
		var end := svg.find(">")
		var head := svg.substr(0, end)
		if head.contains(" fill=\""): c = ""
		head = _re("\\s(width|height)=\"[^\"]*\"").sub(head, "", true)
		if not svg.contains("xmlns="): head = head.replace("<svg", "<svg xmlns=\"http://www.w3.org/2000/svg\"")
		head = head.replace("<svg", "<svg width=\"48\" height=\"48\"" + (" fill=\"" + c + "\"" if c != "" else ""))
		_drawn_pic[key] = _pic(head + svg.substr(end))
	return _drawn_pic[key]

# ------------------------------------------------------------------ the page as a tree
## An open element.
class Open:
	var tag := ""
	var el: L_PageStyle.El
	var look: L_PageStyle.Look
	var box = null       # its box in the tree, or null when it only colours text
	var runs: Array = [] # the text gathered in the box since its last paragraph
	var head := 0.0      # a heading's level
	var rule := false    # a heading with an ornament under it
	var chip := ""       # the background behind its text
	var control := false # it opened the button or select being read


static func view0(html = null) -> Array:
	L_PageStyle.trim()
	return L_PageReader.new()._read(mark_icons(J.s(html) if J.t(html) else ""))

var _src := ""
var _open: Array[Open] = []
var _ctl := {}   # the button or select being read, empty outside one
var _tr_on := false

func _read(src: String) -> Array:
	_src = src
	_tr_on = _turkish()
	var top := Open.new()
	top.look = L_PageStyle.app()
	top.el = L_PageStyle.app_el
	top.box = {"t": "box", "L": "v", "kids": []}
	_open.append(top)
	var pos := 0
	while true:
		var m := _node_rx.search(src, pos)
		if m == null: break
		pos = m.get_end()
		if m.get_start(4) >= 0: _text(m.get_string(4))
		elif m.get_start(2) < 0: continue   # a comment
		elif m.get_string(1) != "": _close(m.get_string(2).to_lower())
		elif _start(m.get_string(2).to_lower(), m.get_string(3)):   # hidden: on to its end
			var end := _close_of(src, m.get_string(2), pos)
			if end >= 0: pos = end
	_end_text(top)
	_tidy(top.box)
	return top.box["kids"]


func _text(t: String) -> void:
	var raw := _ws_rx.sub(decode(t), " ", true)
	var s := raw.strip_edges()
	if s == "": s = " "
	else:
		s = of_turns(s)
		if _tr_on: s = _tr_line(s)
		s = (" " if raw.begins_with(" ") else "") + s + (" " if raw.ends_with(" ") else "")
	if not _ctl.is_empty():
		_ctl["text"] += s
		return
	var F: Open = _open.back()
	var r := F.look.run(s)
	if F.chip != "": r["bg"] = F.chip
	_add_run(r)


# An opening tag; true when nothing inside it is to be read.
func _start(tag: String, raw: String) -> bool:
	var up: Open = _open.back()
	var A := attrs(raw)
	var cls := PackedStringArray()
	if A.get("class", "") != "": cls = _ws_rx.sub(A["class"], " ", true).split(" ", false)
	if tag == "lotdicon":
		_icon(A, L_PageStyle.of(L_PageStyle.El.new("span", cls, A, up.el), up.look, raw))
		return false
	if _ctl.is_empty():
		match tag:
			"br": _add_run(up.look.run("\n"))
			"hr": _add({"t": "hr"})
			"lotdscreen": _add({"t": "screen", "k": A.get("k", "")})   # R55: a native screen's place (screens.gd)
			"input", "textarea": _input(A)
	if VOID.has(tag) or tag == "lotdscreen" or tag == "textarea" or raw.strip_edges(false).ends_with("/"): return false
	if SKIP.has(tag) or A.get("aria-hidden", "") == "true" or cls.has("sr-only") or cls.has("vh"): return true
	var F := Open.new()
	F.tag = tag
	F.el = L_PageStyle.El.new(tag, cls, A, up.el)
	F.look = L_PageStyle.of(F.el, up.look, raw)
	if F.look.display == "none": return true
	if not _ctl.is_empty(): _start_inside_control(tag, A)
	elif _is_action(A) and (tag == "button" or A.get("role", "") == "button"): _start_button(F, A, cls)
	elif _is_action(A) and tag == "select":
		_end_text(_holder())
		_ctl = {"t": "sel", "a": A["data-a"], "opts": [], "text": "", "label": tx(A.get("aria-label", ""))}
		F.control = true
	elif tag == "i" and cls.has("fill") and _bar(A, cls, up.look, F.look): return true
	else: _start_box(F, A, cls, up)
	_open.append(F)
	return false


static func _is_action(A: Dictionary) -> bool:
	var a: String = A.get("data-a", "")
	return a != "" and L_UiInput.ACTIONS.get(a) != null


func _start_inside_control(tag: String, A: Dictionary) -> void:
	if _ctl["t"] == "sel":
		if tag == "option": _ctl["opts"].append({"v": plain(A.get("value", "")), "text": "", "on": A.has("selected")})
	elif not LETTERING.has(tag) and _ctl["text"] != "" and not _ctl["text"].ends_with(" "): _ctl["text"] += " "


func _start_button(F: Open, A: Dictionary, cls: PackedStringArray) -> void:
	_end_text(_holder())
	var tab: bool = A.get("role", "") == "tab"
	_ctl = {"t": "btn", "a": A["data-a"], "k": plain(A["data-k"]) if A.has("data-k") else null, "text": "", "on": not A.has("disabled"),
		"tip": tx(_first(A, ["title", "data-h", "aria-label"])),
		"sel": A.get("aria-pressed", "") == "true" or A.get("aria-selected", "") == "true" or cls.has("primary") and tab, "tab": tab}
	var kinds := []
	if cls.has("primary"): kinds.append("primary")
	if cls.has("linkbtn") or cls.has("link"): kinds.append("link")
	if cls.has("small") or cls.has("chip-btn"): kinds.append("small")
	if cls.has("tab"): kinds.append("tab")
	if cls.has("danger") or cls.has("bad"): kinds.append("danger")
	if kinds.size() > 0: _ctl["k2"] = kinds
	var L := F.look
	_ctl["c"] = L.color
	_ctl["z"] = floorf(L.size + 0.5)
	if L.bg != "": _ctl["bg"] = L.bg
	if L.border != "": _ctl["bd"] = L.border
	if L.grow or A.get("style", "").contains("100%"): _ctl["grow"] = 1.0
	if L.span: _ctl["span"] = 1.0
	F.control = true


func _input(A: Dictionary) -> void:
	if A.get("id", "") == "" or A.has("readonly") or _re("file|hidden|checkbox|radio").search(A.get("type", "")) != null: return
	_add({"t": "input", "id": A["id"], "value": A.get("value", ""), "ph": tx(_first(A, ["placeholder", "aria-label"])), "max": J.n(A.get("maxlength", ""))})


func _icon(A: Dictionary, L: L_PageStyle.Look) -> void:
	if L.display == "none": return
	var ic := {}
	var width := L.width
	if A.has("k"): ic = {"k": A["k"], "tier": A.get("tier", ""), "rank": A.get("rank", "")}
	elif A.has("sg"): ic = {"k": _glyph(A["sg"], L.color), "g": 1.0, "say": _told(A["sg"], A.get("say", ""))}
	else:
		ic = {"k": _drawn(A["raw"], L.color), "g": 1.0}
		if A.get("w", "") != "": width = A["w"].to_float()
	if ic["k"] == "": return
	if not _ctl.is_empty():
		if _ctl["t"] == "btn":
			if not _ctl.has("icon"): _ctl["icon"] = ic
			return
	if width == 0.0: width = L.height
	if width == 0.0: width = L.size * 1.05 if ic.has("g") else maxf(28.0, L.size * 2.0)
	ic["z"] = floorf(width + 0.5)
	_add_run({"s": "", "ic": ic})


# A bar's fill: its width is the bar's value, its colour the bar's; the element around it is the trough.
func _bar(A: Dictionary, cls: PackedStringArray, trough: L_PageStyle.Look, fill: L_PageStyle.Look) -> bool:
	var v := _part(A.get("style", ""), "width:\\s*([0-9.]+)%")
	if v == "": return false
	var h := trough.height if trough.height != 0.0 else (fill.height if fill.height != 0.0 else 6.0)
	_add({"t": "bar", "v": J.n(v), "k": cls[1] if cls.size() > 1 else "", "c": fill.bg if fill.bg != "" else "#8fd46aff",
		"h": clampf(h, 3.0, 14.0), "bg": trough.bg if trough.bg != "" else null})
	return true


func _start_box(F: Open, A: Dictionary, cls: PackedStringArray, up: Open) -> void:
	var L := F.look
	var tag := F.tag
	var inline := INLINE.has(tag) and not L.blockish or L.inline and tag != "div" and tag != "li" and tag != "section"
	if up.box != null and up.look.lays: inline = false
	if tag.length() == 2 and tag[0] == "h" and "12345".contains(tag[1]): F.head = tag[1].to_float()
	else:
		for c in cls:
			if HEADS.has(c): F.head = 3.0
	if inline and F.head == 0.0:   # it only colours its text, on a chip when it has a ground of its own
		if L.bg_alpha > 16 or L.border != "" and L.inline: F.chip = L.bg if L.bg != "" else "#00000000"
		else: F.chip = up.chip
		return
	var b := L.box(tag)
	var tip := _first(A, ["data-h", "title"] if tag != "details" else ["data-h"])
	if tip != "": b["tip"] = tx(tip)
	if tag == "details":
		b["fold"] = 1.0
		if A.has("open"): b["open"] = 1.0
	if tag == "summary": b["sum"] = 1.0
	if cls.size() > 0: b["cls"] = " ".join(cls.slice(0, 3))
	_add(b)
	F.box = b
	if F.head != 0.0: F.rule = cls.has("win-h") or tag == "h2"


func _close(tag: String) -> void:
	var i := _open.size() - 1
	while i > 0 and _open[i].tag != tag: i -= 1
	if i == 0: return   # nothing to close
	while _open.size() > i:
		var F: Open = _open.pop_back()
		if F.control: _end_control()
		elif F.box != null:
			_end_text(F)
			_tidy(F.box)
		elif F.tag == "option" and _ctl.get("t") == "sel" and _ctl["opts"].size() > 0:
			_ctl["opts"].back()["text"] = _squash(_ctl["text"])
			_ctl["text"] = ""


func _end_control() -> void:
	var c := _ctl
	_ctl = {}
	if c["t"] == "btn":
		var label := _squash(c["text"])
		if label == "": label = c["tip"]
		if label == "" and not c.has("icon"): label = c["a"]
		c["label"] = label
	c.erase("text")
	_add(c)


# ------------------------------------------------------------------ text into paragraphs
func _holder() -> Open:   # the innermost open box
	for i in range(_open.size() - 1, 0, -1):
		if _open[i].box != null: return _open[i]
	return _open[0]

func _add(node: Dictionary) -> void:
	var F := _holder()
	_end_text(F)
	F.box["kids"].append(node)

func _add_run(r: Dictionary) -> void:
	var L := _holder().runs
	if L.size() > 0 and _same_look(L.back(), r): L.back()["s"] += r["s"]
	else: L.append(r)

static func _same_look(a: Dictionary, b: Dictionary) -> bool:   # two runs that can be one: neither an icon nor on a chip
	if a.has("ic") or b.has("ic") or a.has("bg") or b.has("bg") or a.size() != b.size(): return false
	for k in b:
		if k != "s" and a.get(k) != b[k]: return false
	return true

static func _blank(r: Dictionary) -> bool:
	return not r.has("ic") and r["s"].strip_edges() == ""

static func _end_text(F: Open) -> void:   # the runs gathered so far become a paragraph, or a heading
	var L := F.runs
	if L.is_empty(): return
	F.runs = []
	while L.size() > 0 and _blank(L[0]): L.pop_front()
	while L.size() > 0 and _blank(L.back()): L.pop_back()
	if L.is_empty(): return
	if not L[0].has("ic"): L[0]["s"] = L[0]["s"].strip_edges(true, false)
	if not L.back().has("ic"): L.back()["s"] = L.back()["s"].strip_edges(false, true)
	var text := ""
	var icon = null
	for r in L:
		text += r["s"]
		if icon == null: icon = r.get("ic")
	var b := {"t": "h" if F.head != 0.0 else "p", "text": _squash(text), "r": L}
	if F.head != 0.0: b["lv"] = F.head
	if F.rule: b["orn"] = 1.0
	if F.look.align != "": b["ta"] = F.look.align
	if F.head == 0.0 and icon != null: b["icon"] = icon
	F.box["kids"].append(b)

# Boxes with nothing in them go; a plain box around one thing is that thing.
static func _tidy(b: Dictionary) -> void:
	var kids := []
	for k: Dictionary in b["kids"]:
		if k["t"] == "box":
			if k["kids"].is_empty(): continue
			if k["kids"].size() == 1 and _is_plain(k):
				var c: Dictionary = k["kids"][0]
				if k.has("grow") and c["t"] == "box": c["grow"] = 1.0
				k = c
		kids.append(k)
	b["kids"] = kids

static func _is_plain(b: Dictionary) -> bool:   # nothing would be lost without the box itself
	for k in ["bg", "bd", "tip", "fold", "sum", "w", "ml"]:
		if b.has(k): return false
	return true

# ------------------------------------------------------------------ only the buttons (a fight's screen)
# [{a: action, k: its key, label, on: can be pressed, tip}] in the page's order.
static func buttons(html: String) -> Array:
	var out := []
	var pos := 0
	var rx := _re("<(?:(svg|style|script|kbd|template|noscript|canvas)\\b[^>]*|([a-zA-Z0-9]+)(\\s[^>]*(?:data-a=\"|aria-hidden=\"true\"|\\bsr-only\\b|\\bvh\\b)[^>]*))>")
	while true:
		var m := rx.search(html, pos)
		if m == null: break
		pos = m.get_end()
		var tag := m.get_string(1) + m.get_string(2)
		var A := attrs(m.get_string(3))
		var button: bool = _is_action(A) and (tag == "button" or A.get("role", "") == "button")
		if not button and not _unread(tag, A): continue
		var end := _close_of(html, tag, pos)
		if end < 0: continue
		if button and not _unread(tag, A):
			var tip := tx(A.get("title", ""))
			var label := _label(html.substr(pos, end - pos))
			if label == "": label = tip
			if label == "" and not html.substr(pos, end - pos).contains("<svg"): label = A["data-a"]
			out.append({"a": A["data-a"], "k": plain(A["data-k"]) if A.has("data-k") else null, "label": label, "on": not A.has("disabled"), "tip": tip})
		pos = end
	return out

static func _unread(tag: String, A: Dictionary) -> bool:
	return SKIP.has(tag) or A.get("aria-hidden", "") == "true" or _re("\\b(sr-only|vh)\\b").search(A.get("class", "")) != null

static func _label(html: String) -> String:   # the words inside a button, each piece in the player's language
	var words := PackedStringArray()
	var pos := 0
	while true:
		var m := _node_rx.search(html, pos)
		if m == null: break
		pos = m.get_end()
		if m.get_start(4) >= 0:
			var s := tx(m.get_string(4))
			if s != "": words.append(s)
		elif m.get_start(2) >= 0 and m.get_string(1) == "" and _unread(m.get_string(2).to_lower(), attrs(m.get_string(3))):
			var end := _close_of(html, m.get_string(2), pos)
			if end >= 0: pos = end
	return " ".join(words)

# ------------------------------------------------------------------ R65: a page read block by block
# A page is a row of top-level elements, and a press changes one or two of them; each block's tree is kept (by its own
# text and the language), so only the changed blocks are read again. view0 of the page is the blocks' trees one after
# another: dev/viewcheck.gd checks that on every page. Loose text between top-level elements, or tags that do not
# pair, read the page whole.
static var _blocks := {}

static func top_blocks(h: String) -> PackedStringArray:
	var out := PackedStringArray()
	var whole := PackedStringArray([h])
	var depth := 0
	var start := 0
	var last := 0
	for m in _re("<!--[\\s\\S]*?-->|<(/?)([a-zA-Z0-9]+)([^>]*)>").search_all(h):
		var s := m.get_start()
		if depth == 0 and s > last and h.substr(last, s - last).strip_edges() != "": return whole
		last = m.get_end()
		if m.get_start(2) < 0: continue   # a comment
		if m.get_string(1) != "":
			depth -= 1
			if depth == 0: out.append(h.substr(start, last - start))
			elif depth < 0: return whole
		elif VOID.has(m.get_string(2).to_lower()) or m.get_string(3).strip_edges().ends_with("/"):
			if depth == 0: out.append(h.substr(s, last - s))
		else:
			if depth == 0: start = s
			depth += 1
	if depth != 0 or h.substr(last).strip_edges() != "": return whole
	return out


static func view_blocks(html = null) -> Array:
	var src: String = J.s(html) if J.t(html) else ""
	var parts := top_blocks(src)
	if parts.size() <= 1: return view0(src)
	var lang := ("tr|" if _turkish() else "en|") + ("t|" if turns() else "")
	if _blocks.size() > 600: _blocks.clear()
	var out := []
	for p in parts:
		var hit = _blocks.get(lang + p)
		if hit == null:
			hit = view0(p)
			_blocks[lang + p] = hit
		out.append_array(hit)
	return out
