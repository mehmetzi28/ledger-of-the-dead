# Hand-written (R51): the page reader. It reads a page's HTML into the layout tree page.gd draws, with Godot's own regex
# scanning and plain dictionaries instead of the translated code's JavaScript semantics. inside.gd's view0, markIcons
# and plain route here; their translations stay beside them as view0__js and so on, and dev/viewcheck.gd compares
# 160 page trees between the two. The rest of inside.gd (styleOf and the CSS, tx, the icon pictures) is called from here.
class_name L_PageReader
extends RefCounted

static var _rx := {}
static func _re(p: String) -> RegEx:   # JavaScript regex syntax, compiled once, the same way the translated code does
	var r: RegEx = _rx.get(p)
	if r == null:
		r = J.re(p, "").rx
		_rx[p] = r
	return r

static func _ws1(s: String) -> String:   # s.replace(/\s+/g,' ')
	return _re("\\s+").sub(s, " ", true)

static func _t(v) -> bool:
	return J.t(v)

static func _gv(d, k):
	return d.get(k) if d is Dictionary else J.g(d, k)

# ------------------------------------------------------------------ helpers, as in inside.js
static func _tr(s: String) -> String:   # trText(s), its memo looked up here first
	var hit = L_UiView.TR_MEMO.d.get(s)
	if hit != null: return hit[1]
	return J.s(L_UiView.trText(s))

static var _plain := {}
static func plain(h) -> String:   # inside.js's plain(); pure, so kept
	var k: String = J.s(h) if _t(h) else ""
	var v = _plain.get(k)
	if v == null:
		v = _plain_of(k)
		if _plain.size() > 20000: _plain.clear()
		_plain[k] = v
	return v

static func _plain_of(k: String) -> String:   # plain__js written out: no kbd, tags to spaces, entities, one space
	if k.contains("<"):
		if k.contains("<kbd>"): k = _re("<kbd>[\\s\\S]*?<\\/kbd>").sub(k, "", true)
		k = _re("<[^>]*>").sub(k, " ", true)
	return J.mc_trim(_ws1(decode(k)))

static func tx(s) -> String:   # inside.js's tx()
	var p := plain(s)
	if J.eq(_gv(L_Scenes.VIEW, "lang"), "tr") and _re("[A-Za-z]").search(p) != null: return _tr(p)
	return p

static func attrs(at: String) -> Dictionary:
	var o := {}
	if at == "": return o
	for m in _re("([\\w:-]+)(?:\\s*=\\s*\"([^\"]*)\"|\\s*=\\s*'([^']*)')?").search_all(at):
		var v = m.get_string(2) if m.get_start(2) >= 0 else (m.get_string(3) if m.get_start(3) >= 0 else "")
		o[m.get_string(1).to_lower()] = v
	return o

static func decode(s: String) -> String:
	if not s.contains("&"): return s
	var out := ""
	var i := 0
	for m in _re("&#(\\d+);").search_all(s):
		out += s.substr(i, m.get_start() - i) + String.chr(int(J.n(m.get_string(1))) & 0xFFFF)
		i = m.get_end()
	s = out + s.substr(i)
	out = ""
	i = 0
	var ent = L_Inside.ENT
	for m in _re("&[a-z]+;|&#39;").search_all(s):
		var e := m.get_string()
		var v = _gv(ent, e)
		out += s.substr(i, m.get_start() - i) + (v if _t(v) else " ")
		i = m.get_end()
	return out + s.substr(i)

static func _rep1(s: String, what: String, with: String) -> String:   # s.replace(what, with): the first only
	var i := s.find(what)
	return s if i < 0 else s.substr(0, i) + with + s.substr(i + what.length())

static func _same(a, b) -> bool:   # ===
	return typeof(a) == typeof(b) and a == b

# ------------------------------------------------------------------ the icons on a page (markIcons)
static var _ico := {}   # a painted icon's span -> its picture id (cleanIco and the id are the same for the same span)
static var _raw := {}

static func _pic(svg: String) -> String:
	var M = L_Inside.PIC_ID
	if not J.mc_has(M, svg):
		J.mc_set(M, svg, "i" + J.s(J.length_(L_Inside.PIC_SVG)))
		J.mc_push(L_Inside.PIC_SVG, svg)
	return J.s(J.mcall(M, "get", [svg]))

static func _m1(p: String, s: String) -> Variant:   # (s.match(p)||[])[1]
	var m := _re(p).search(s)
	if m == null or m.get_start(1) < 0: return null
	return m.get_string(1)

static func mark_icons(h = null) -> String:
	var html: String = J.s(h)
	if not (html.contains("<span class=\"ico ") or html.contains("<span class=\"sg sg-") or html.contains("<svg class=\"")): return html
	var out := PackedStringArray()
	var i := 0
	var span_rx := _re("<(\\/?)span\\b[^>]*>")
	while true:
		var a1 := html.find("<span class=\"ico ", i)
		var a2 := html.find("<span class=\"sg sg-", i)
		var a3 := html.find("<svg class=\"", i)
		var at := -1
		for x in [a1, a2, a3]:
			if x >= 0 and (at < 0 or x < at): at = x
		if at < 0:
			out.append(html.substr(i))
			break
		if at == a3:
			var end := html.find("</svg>", at)
			if end < 0:
				out.append(html.substr(i))
				break
			var svg := html.substr(at, end + 6 - at)
			var c3 = _m1("^<svg class=\"([^\"]*)\"", svg)
			var cls3: String = c3 if c3 != null else ""
			out.append(html.substr(i, at - i))
			if svg.length() < 3000 and svg.contains("viewBox=") and _re("<use\\b|url\\(#|<svg[\\s\\S]*<svg").search(svg.substr(4)) == null:
				var R = L_Inside.RAW_ID
				if not J.mc_has(R, svg):
					J.mc_set(R, svg, J.length_(L_Inside.RAW_SVG))
					J.mc_push(L_Inside.RAW_SVG, svg)
				var w = _m1("\\swidth=\"([\\d.]+)\"", svg)
				out.append("<lotdicon raw=\"" + J.s(J.mcall(R, "get", [svg])) + "\" class=\"" + cls3 + "\" w=\"" + (w if w != null else "") + "\">")
			i = end + 6
			continue
		out.append(html.substr(i, at - i))
		var d := 0
		var j := at
		var from := at
		while true:
			var m := span_rx.search(html, from)
			if m == null: break
			d += -1 if m.get_string(1) != "" else 1
			from = m.get_end()
			if d == 0:
				j = m.get_end()
				break
		if d != 0:
			out.append(html.substr(at))
			break
		var span := html.substr(at, j - at)
		var c0 = _m1("^<span class=\"([^\"]*)\"", span)
		var cls: String = c0 if c0 != null else ""
		if at == a2:
			var k = _m1("\\bsg-(\\w+)", cls)
			out.append("<lotdicon sg=\"" + k + "\" class=\"" + cls + "\">" if k != null and _t(_gv(L_UiIcons.SG_PATH, k)) else span)
			i = j
			continue
		var id: String
		if _ico.has(span): id = _ico[span]
		else:
			var svg2 := J.s(L_Inside.cleanIco(span))
			id = _pic(svg2) if svg2 != "" else ""
			_ico[span] = id
		var tier = _m1("\\bt(\\d)\\b", cls)
		var rank = _m1("\\br(\\d)\\b", cls)
		if id != "": out.append("<lotdicon k=\"" + id + "\" tier=\"" + (tier if tier != null else "") + "\" rank=\"" + (rank if rank != null else "") + "\" class=\"" + cls + "\">")
		i = j
	return "".join(out)

# ------------------------------------------------------------------ styles: styleOf's memo looked up here, computed there
# a parent style keeps (by a number under a key no CSS property has) its children's styles by tag and attribute text: the same as
# styleOf's memo gives, found without building its signature
const _KIDS := "\u0001kids"
static var _smemo := []
static func _style_at(el: Dictionary, P, raw: String) -> Variant:
	var id = P.get(_KIDS)
	var kids: Dictionary
	if id == null:
		kids = {}
		P[_KIDS] = float(_smemo.size())
		_smemo.append(kids)
	else: kids = _smemo[int(id)]
	var k: String = el["tag"] + "\u0001" + raw
	var st = kids.get(k)
	if st == null:
		st = _style(el, P)
		kids[k] = st
	return st

static func _style(el: Dictionary, P) -> Variant:
	var at: Dictionary = el["at"]
	var ks := PackedStringArray()
	for k in J.keys(at):
		if k != "class" and k != "data-k" and k != "title" and k != "data-h" and k != "aria-label": ks.append(k + "=" + J.s(at[k]))
	var sig: String = J.s(_gv(P, "key")) + ">" + el["tag"] + "." + ".".join(PackedStringArray(el["cls"])) + "[" + ",".join(ks) + "]"
	var memo = L_Inside.STY_MEMO
	var hit = memo.d.get(sig)
	if hit != null: return hit[1]
	return L_Inside.styleOf(el, P)

# ------------------------------------------------------------------ the page reader (view0)
static var _main_rx: RegEx = null

static func _cur(stack: Array) -> Dictionary:
	for i in range(stack.size() - 1, -1, -1):
		if _t(stack[i].get("box")): return stack[i]
	return stack[0]

static func _run_of(st, s: String) -> Dictionary:
	var r := {"s": s}
	r["c"] = _gv(st, "color")
	r["z"] = J.div(J.m_round(J.n(_gv(st, "fz")) * 10.0), 10.0)
	if J.ge(_gv(st, "fw"), 600.0): r["b"] = 1.0
	if _t(_gv(st, "fi")): r["i"] = 1.0
	var fd = _gv(st, "fd")
	if _t(fd): r["f"] = fd
	var caps = _gv(st, "caps")
	if _t(caps): r["u"] = caps
	var op = _gv(st, "op")
	if _t(op): r["o"] = op
	if _t(_gv(st, "ul")): r["l"] = 1.0
	return r

static func _same_run(a, b: Dictionary) -> bool:
	if a == null: return false
	if _t(a.get("ic")) or _t(b.get("ic")) or _t(a.get("bg")) or _t(b.get("bg")): return false
	for k in ["c", "z", "b", "i", "f", "u", "o", "l"]:
		if not _same(a.get(k), b.get(k)): return false
	return true

static func _add_run(F: Dictionary, r: Dictionary) -> void:
	var L: Array = F["runs"]
	var p = L.back() if L.size() > 0 else null
	if _same_run(p, r): p["s"] = p["s"] + r["s"]
	else: L.append(r)

static func _blank(r: Dictionary) -> bool:
	if _t(r.get("ic")): return false
	var s: String = J.s(r.get("s"))
	if s != "" and not J._ws(s.unicode_at(0)): return false
	return J.mc_trim(s) == ""

static func _flush(F: Dictionary) -> void:
	var L: Array = F["runs"]
	F["runs"] = []
	while L.size() > 0 and _blank(L[0]): L.pop_front()
	while L.size() > 0 and _blank(L.back()): L.pop_back()
	if L.is_empty(): return
	if not _t(L[0].get("ic")): L[0]["s"] = _re("^\\s+").sub(L[0]["s"], "")
	var z: Dictionary = L.back()
	if not _t(z.get("ic")): z["s"] = _re("\\s+$").sub(z["s"], "")
	var parts := PackedStringArray()
	for r in L:
		var s = r.get("s")
		parts.append(s if _t(s) else "")
	var text = J.mc_trim(_ws1("".join(parts)))
	var head = F.get("head")
	var b := {"t": "h" if _t(head) else "p", "text": text, "r": L}
	if _t(head): b["lv"] = head
	if _t(F.get("orn")): b["orn"] = 1.0
	var ta = _gv(F["st"], "ta")
	if _t(ta): b["ta"] = ta
	if not _t(head):
		for r in L:
			if _t(r.get("ic")):
				b["icon"] = r["ic"]
				break
	F["box"]["kids"].append(b)

static func _push(stack: Array, node: Dictionary) -> void:
	var F := _cur(stack)
	_flush(F)
	F["box"]["kids"].append(node)

static func _has_cls(cls: Array, c: String) -> bool:
	return cls.has(c)

static func _hexa(bg) -> float:   # parseInt(bg.slice(7),16), NaN when there is nothing to read
	var h: String = J.s(bg).substr(7)
	var n := 0
	var any := false
	for ch in h:
		var v := "0123456789abcdef".find(ch.to_lower())
		if v < 0: break
		n = n * 16 + v
		any = true
	return float(n) if any else NAN

static func view0(html = null) -> Variant:
	var h0 = html if J.t(html) else ""
	var src: String = mark_icons(J.s(h0))
	var root := {"t": "box", "L": "v", "kids": []}
	var top := {"el": L_Inside.APP_EL, "st": L_Inside.appSty(), "box": root, "runs": [], "skip": 0.0}
	var stack: Array = [top]
	var ctl = null
	var tr_lang: bool = J.eq(_gv(L_Scenes.VIEW, "lang"), "tr")
	var VOID = L_Inside.VOID
	var SKIP = L_Inside.SKIP
	var INLINE_TAG = L_Inside.INLINE_TAG
	var ACTIONS = L_UiInput.ACTIONS
	var az := _re("[A-Za-z]")
	var ws_rx := _re("\\s+")
	if _main_rx == null: _main_rx = _re("<!--[\\s\\S]*?-->|<(\\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)")
	for m in _main_rx.search_all(src):
		var F0: Dictionary = stack.back()
		if m.get_start(4) >= 0:   # text
			if _t(F0.get("skip")): continue
			var raw: String = ws_rx.sub(decode(m.get_string(4)), " ", true)
			if raw == "": continue
			var core: String = J.mc_trim(raw)
			var s := ""
			if core != "": s = _tr(core) if tr_lang and az.search(core) != null else core
			s = (" " if raw.begins_with(" ") else "") + s + (" " if core != "" and raw.ends_with(" ") else "")
			if ctl != null:
				ctl["text"] = ctl["text"] + s
				continue
			var Fc := _cur(stack)
			var r := _run_of(F0["st"], s)
			if _t(F0.get("chip")): r["bg"] = F0["chip"]
			_add_run(Fc, r)
			continue
		if m.get_start(2) < 0: continue   # a comment
		var close := m.get_string(1) != ""
		var tag := m.get_string(2).to_lower()
		var at := m.get_string(3)
		if not close:
			var A := attrs(at)
			var cls := Array(_ws1(J.s(A["class"]) if _t(A.get("class")) else "").split(" ", false))
			if _t(F0.get("skip")):
				if not _t(_gv(VOID, tag)) and tag != "lotdicon" and _re("\\/\\s*$").search(at) == null: stack.append({"el": null, "st": F0["st"], "skip": 1.0, "tag": tag})
				continue
			var el := {"tag": "span" if tag == "lotdicon" else tag, "cls": cls, "at": A, "up": F0["el"]}
			if tag == "lotdicon":   # a painted icon or a stat glyph
				var st = _style_at(el, F0["st"], at)
				if J.eq(_gv(st, "d"), "none"): continue
				var ic: Dictionary
				if A.has("sg"):
					var col = _gv(st, "color")
					var id = L_Inside.sgIcon(A["sg"], col if _t(col) else "#9a8f81ff")
					if not _t(id): continue
					ic = {"k": id, "g": 1.0}
				elif A.has("raw"):
					var col2 = _gv(st, "color")
					var C: String = J.s(col2 if _t(col2) else "#e8dec6ff").substr(0, 7)
					var ck: String = A["raw"] + "|" + C
					var pid = _raw.get(ck)
					if pid == null:
						var svg: String = J.s(J.gi(L_Inside.RAW_SVG, J.n(A["raw"])) if _t(J.gi(L_Inside.RAW_SVG, J.n(A["raw"]))) else "")
						svg = svg.replace("currentColor", C)
						svg = _re("\\s(class|aria-hidden|role)=\"[^\"]*\"").sub(svg, "", true)
						if not svg.contains("xmlns="): svg = _rep1(svg, "<svg", "<svg xmlns=\"http://www.w3.org/2000/svg\"")
						var gt := svg.find(">")
						if _re("\\sfill=\"").search(svg.substr(0, gt) if gt >= 0 else svg.substr(0, svg.length() - 1)) == null: svg = _rep1(svg, "<svg", "<svg fill=\"" + C + "\"")
						svg = _re("(<svg[^>]*?)\\swidth=\"[^\"]*\"").sub(svg, "$1")
						svg = _re("(<svg[^>]*?)\\sheight=\"[^\"]*\"").sub(svg, "$1")
						svg = _rep1(svg, "<svg", "<svg width=\"48\" height=\"48\"")
						pid = _pic(svg)
						_raw[ck] = pid
					ic = {"k": pid, "g": 1.0}
					var aw := J.n(A.get("w"))
					if _t(aw):
						st = (st as Dictionary).duplicate()
						st["w"] = aw
				else:
					ic = {"k": A.get("k"), "tier": A["tier"] if _t(A.get("tier")) else "", "rank": A["rank"] if _t(A.get("rank")) else ""}
				var sw = _gv(st, "w")
				var sh = _gv(st, "h")
				var fz := J.n(_gv(st, "fz"))
				var szv = sw if _t(sw) else (sh if _t(sh) else (fz * 1.05 if (A.has("sg") or A.has("raw")) else J.m_max_a(28.0, fz * 2.0)))
				var sz = J.m_round(szv)
				if ctl != null and ctl["t"] == "btn":
					if not _t(ctl.get("icon")): ctl["icon"] = ic
					continue
				ic["z"] = sz
				_add_run(_cur(stack), {"s": "", "ic": ic})
				continue
			if tag == "br":
				if ctl == null: _add_run(_cur(stack), _run_of(F0["st"], "\n"))
				continue
			if tag == "hr":
				if ctl == null: _push(stack, {"t": "hr"})
				continue
			if (tag == "input" or tag == "textarea") and ctl == null:
				var iid = A.get("id")
				var ty: String = A["type"] if _t(A.get("type")) else "text"
				if _t(iid) and _re("file|hidden|checkbox|radio").search(ty) == null and not A.has("readonly"):
					var ph = A.get("placeholder") if _t(A.get("placeholder")) else (A.get("aria-label") if _t(A.get("aria-label")) else "")
					_push(stack, {"t": "input", "id": iid, "value": A["value"] if _t(A.get("value")) else "", "ph": tx(ph), "max": J.n(A["maxlength"] if _t(A.get("maxlength")) else 0.0)})
				continue
			if _t(_gv(VOID, tag)) or _re("\\/\\s*$").search(at) != null: continue
			var st = _style_at(el, F0["st"], at)
			var F := {"el": el, "st": st, "tag": tag, "skip": 0.0}
			if _t(_gv(SKIP, tag)) or J.eq(A.get("aria-hidden"), "true") or cls.has("sr-only") or cls.has("vh") or J.eq(_gv(st, "d"), "none"):
				F["skip"] = 1.0
				stack.append(F)
				continue
			if ctl != null:
				stack.append(F)
				if ctl["t"] == "btn" and not _INL6.has(tag) and ctl["text"] != "" and _re("\\s$").search(ctl["text"]) == null: ctl["text"] = ctl["text"] + " "
				if ctl["t"] == "sel" and tag == "option": ctl["opts"].append({"v": plain(A["value"]) if A.has("value") else "", "text": "", "on": A.has("selected")})
				continue
			var a = A.get("data-a")
			if _t(a) and _t(_gv(ACTIONS, a)) and (tag == "button" or J.eq(A.get("role"), "button")):
				_flush(_cur(stack))
				var title = A.get("title") if _t(A.get("title")) else (A.get("data-h") if _t(A.get("data-h")) else "")
				ctl = {"t": "btn", "a": a, "k": plain(A["data-k"]) if A.has("data-k") else null, "text": "", "on": not A.has("disabled"), "tip": tx(title),
					"sel": J.eq(A.get("aria-pressed"), "true") or J.eq(A.get("aria-selected"), "true") or cls.has("primary") and J.eq(A.get("role"), "tab"), "tab": J.eq(A.get("role"), "tab")}
				var k2 := []
				if cls.has("primary"): k2.append("primary")
				if cls.has("linkbtn") or cls.has("link"): k2.append("link")
				if cls.has("small") or cls.has("chip-btn"): k2.append("small")
				if cls.has("tab"): k2.append("tab")
				if cls.has("danger") or cls.has("bad"): k2.append("danger")
				if k2.size() > 0: ctl["k2"] = k2
				ctl["c"] = _gv(st, "color")
				ctl["z"] = J.m_round(_gv(st, "fz"))
				if _t(_gv(st, "bg")): ctl["bg"] = _gv(st, "bg")
				if _t(_gv(st, "bd")): ctl["bd"] = _gv(st, "bd")
				if _t(_gv(st, "grow")) or J.s(A.get("style", "")).contains("100%"): ctl["grow"] = 1.0
				if _t(_gv(st, "span")): ctl["span"] = 1.0
				F["ctl"] = 1.0
				stack.append(F)
				continue
			if tag == "select" and _t(a) and _t(_gv(ACTIONS, a)):
				_flush(_cur(stack))
				ctl = {"t": "sel", "a": a, "opts": [], "text": "", "label": tx(A.get("aria-label") if _t(A.get("aria-label")) else "")}
				F["ctl"] = 1.0
				stack.append(F)
				continue
			if tag == "i" and cls.has("fill"):   # a bar's fill: the width is the value, its own colour the fill's
				var wv = _m1("width:\\s*([\\d.]+)%", J.s(A.get("style", "")))
				if wv != null:
					var bar = F0["st"]
					var bh = _gv(bar, "h")
					var sth = _gv(st, "h")
					var hh = bh if _t(bh) else (sth if _t(sth) else 6.0)
					var bbg = _gv(bar, "bg")
					var stbg = _gv(st, "bg")
					_push(stack, {"t": "bar", "v": J.n(wv), "k": cls[1] if cls.size() > 1 and _t(cls[1]) else "", "c": stbg if _t(stbg) else "#8fd46aff", "h": J.m_max_a(3.0, J.m_min_a(14.0, hh)), "bg": bbg if _t(bbg) else null})
					F["skip"] = 1.0
					stack.append(F)
					continue
			var d: String = J.s(_gv(st, "d")) if _t(_gv(st, "d")) else ""
			var f0d = _gv(F0["st"], "d")
			var item: bool = _t(F0.get("box")) and (J.s(f0d).contains("flex") or J.s(f0d).contains("grid") if _t(f0d) else false)
			var inline: bool = not item and (_t(_gv(INLINE_TAG, tag)) and not _blockish(d) or d.begins_with("inline") and tag != "div" and tag != "li" and tag != "section")
			var head := 0.0
			if tag.length() == 2 and tag[0] == "h" and "12345".contains(tag[1]): head = J.n(tag[1])
			else:
				for c in cls:
					if _HEADS.has(c):
						head = 3.0
						break
			if not inline or head != 0.0:
				var P := _cur(stack)
				_flush(P)
				var b := {"t": "box", "kids": []}
				if d.contains("flex"): b["L"] = "v" if J.eq(_gv(st, "dir"), "v") else ("w" if _t(_gv(st, "wrap")) else "h")
				elif d.contains("grid"):
					var cols = _gv(st, "cols")
					var c: String = J.s(cols) if _t(cols) else ""
					var am = _m1("repeat\\(\\s*auto-(?:fill|fit)\\s*,\\s*minmax\\(\\s*([\\d.]+)px", c)
					if am != null:
						b["L"] = "g"
						b["minw"] = J.n(am)
					else:
						var rp = _m1("^repeat\\(\\s*(\\d+)\\s*,", c)
						var trk := []
						if rp != null:
							for _i in int(J.n(rp)): trk.append("f")
						else:
							for x in L_Inside.splitTop2(c):
								var xs: String = J.s(x)
								if _re("fr|minmax\\([^,]*,\\s*[\\d.]*fr").search(xs) != null: trk.append("f")
								elif _re("^[\\d.]+px$").search(xs) != null: trk.append(J.parse_float(xs))
								else: trk.append("a")
						if trk.size() > 1:
							b["L"] = "g"
							b["tr"] = trk
						else: b["L"] = "v"
				elif tag == "tr": b["L"] = "h"
				else: b["L"] = "v"
				if d.begins_with("inline"): b["inl"] = 1.0
				if _t(_gv(st, "gap")): b["gap"] = J.m_round(_gv(st, "gap"))
				var sbg = _gv(st, "bg")
				if _t(sbg) and _hexa(sbg) > 8.0: b["bg"] = sbg
				var sbd = _gv(st, "bd")
				if _t(sbd):
					b["bd"] = sbd
					b["bw"] = _gv(st, "bw")
					var bdc = _gv(st, "bdc")
					var l = J.gi(bdc, 3.0) if _t(bdc) else bdc
					if _t(l) and not _same(l, sbd) and J.ge(J.gi(_gv(st, "bw"), 3.0), 2.0): b["bdl"] = l
				var rad = _gv(st, "rad")
				if _t(rad) and (_t(b.get("bg")) or _t(b.get("bd"))): b["rad"] = J.m_min_a(14.0, rad)
				var pad = _gv(st, "pad")
				if _t(pad) and (_t(b.get("bg")) or _t(b.get("bd"))): b["pad"] = pad
				if _t(_gv(st, "grow")): b["grow"] = 1.0
				if _t(_gv(st, "ml")): b["ml"] = 1.0
				var jcv = _gv(st, "jc")
				var jc: String = J.s(jcv) if _t(jcv) else ""
				if _re("space-between|flex-end|end").search(jc) != null: b["jc"] = "b" if jc.contains("between") else "e"
				if jc.contains("center"): b["jc"] = "c"
				var sw2 = _gv(st, "w")
				if _t(sw2) and J.lt(sw2, 400.0): b["w"] = J.m_round(sw2)
				var smw = _gv(st, "mw")
				if _t(smw) and J.lt(smw, 900.0): b["mw"] = J.m_round(smw)
				if _t(_gv(st, "op")): b["o"] = _gv(st, "op")
				if _t(_gv(st, "span")): b["span"] = 1.0
				var tip = A.get("data-h") if _t(A.get("data-h")) else (A.get("title") if _t(A.get("title")) and tag != "details" else "")
				if _t(tip): b["tip"] = tx(tip)
				if tag == "details":
					b["fold"] = 1.0
					if A.has("open"): b["open"] = 1.0
				if tag == "summary": b["sum"] = 1.0
				if cls.size() > 0: b["cls"] = " ".join(PackedStringArray(cls.slice(0, 3)))
				P["box"]["kids"].append(b)
				F["box"] = b
				F["runs"] = []
				if head != 0.0:
					F["head"] = head
					if cls.has("win-h") or tag == "h2": F["orn"] = 1.0
			elif _t(sbg_of(st)) and _hexa(sbg_of(st)) > 16.0 or _t(_gv(st, "bd")) and d.begins_with("inline"):
				F["chip"] = sbg_of(st) if _t(sbg_of(st)) else "#00000000"
			elif _t(F0.get("chip")): F["chip"] = F0["chip"]
			stack.append(F)
		else:
			var i := stack.size() - 1
			while i > 0 and not _same(stack[i].get("tag"), tag): i -= 1
			if i <= 0: continue
			while stack.size() > i:
				var F: Dictionary = stack.pop_back()
				if _t(F.get("ctl")) and ctl != null:
					if ctl["t"] == "btn":
						var lab = J.mc_trim(_ws1(ctl["text"]))
						if not _t(lab): lab = ctl["tip"] if _t(ctl.get("tip")) else ("" if _t(ctl.get("icon")) else ctl["a"])
						ctl["label"] = lab
						ctl.erase("text")
						if _t(ctl["label"]) or _t(ctl.get("icon")): _push(stack, ctl)
					else:
						ctl.erase("text")
						_push(stack, ctl)
					ctl = null
				elif ctl != null and ctl["t"] == "sel" and F.get("tag") == "option" and ctl["opts"].size() > 0:
					var o: Dictionary = ctl["opts"].back()
					o["text"] = J.mc_trim(_ws1(ctl["text"]))
					ctl["text"] = ""
				elif _t(F.get("box")):
					_flush(F)
					_tidy(F["box"])
	_flush(top)
	_tidy(root)
	return root["kids"]

const _INL6 := {"b": 1, "i": 1, "em": 1, "strong": 1, "u": 1, "small": 1}
const _HEADS := {"win-h": 1, "group-h": 1, "rub": 1, "sect-h": 1, "card-h": 1}
static func _blockish(d: String) -> bool:
	return d.begins_with("block") or d.begins_with("flex") or d.begins_with("grid") or d.begins_with("list-item") or d.begins_with("table")

static func sbg_of(st) -> Variant:
	return _gv(st, "bg")

# boxes with nothing in them go; a plain box around one thing is that thing
static func _tidy(b: Dictionary) -> void:
	var kids := []
	for k in b["kids"]:
		if k.get("t") != "box" or k["kids"].size() > 0 or _t(k.get("bg")) and _t(k.get("h")): kids.append(k)
	b["kids"] = kids
	for i in kids.size():
		var k: Dictionary = kids[i]
		if k.get("t") == "box" and k["kids"].size() == 1 and not _t(k.get("bg")) and not _t(k.get("bd")) and not _t(k.get("tip")) and not _t(k.get("fold")) and not _t(k.get("sum")) and not _t(k.get("w")) and not _t(k.get("ml")):
			var c = k["kids"][0]
			if _t(k.get("grow")) and c.get("t") == "box": c["grow"] = 1.0
			kids[i] = c

# ------------------------------------------------------------------ a fight's blocks (inside.js's blocks, R54)
# The plain reading of a non-town screen: paragraphs, headings, buttons, selects, inputs and bars, in the order the
# HTML gives them. inside.gd's blocks routes here; the translation stays as blocks__js and dev/viewcheck.gd compares.
static var _attr_rx := {}
static func attr(at: String, n: String) -> Variant:   # inside.js's attr(): the first ` n="..."`, made plain; null if none
	var r: RegEx = _attr_rx.get(n)
	if r == null:
		r = _re("\\s" + n + "=\"([^\"]*)\"")
		_attr_rx[n] = r
	if not at.contains(n + "=\""): return null   # most tags have few attributes: skip the regex when it cannot match
	var m := r.search(at)
	return plain(m.get_string(1)) if m != null else null

static func _or(v, d):   # v || d
	return v if _t(v) else d

static func _bflush(B: Dictionary) -> void:
	var t: String = J.mc_trim(_ws1(B.para))
	B.para = ""
	if t == "": return
	var h = null
	for x in B.stack:
		if _t(x.get("head")):
			h = x
			break
	var b := {"t": "h", "text": t, "lv": h["head"]} if h != null else {"t": "p", "text": t}
	if _t(B.pic) and h == null:
		b["icon"] = B.pic
		B.pic = null
	B.out.append(b)

static var _skip_rx := {}
static func _skip_end(src: String, tag: String, from: int) -> int:   # the end of the close that matches an open <tag>
	var r: RegEx = _skip_rx.get(tag)
	if r == null:
		r = _re("<!--[\\s\\S]*?-->|<(\\/?)" + tag + "(?![a-zA-Z0-9])([^>]*)>")
		_skip_rx[tag] = r
	var depth := 1
	while true:
		var m := r.search(src, from)
		if m == null: return -1
		from = m.get_end()
		if m.get_start(2) < 0: continue   # a comment
		if m.get_string(1) != "":
			depth -= 1
			if depth == 0: return from
		elif not (J.t(J.gi(L_Inside.VOID, tag)) or _re("\\/\\s*$").search(m.get_string(2)) != null):
			depth += 1
	return -1

static var _blk_rx: RegEx = null
static func blocks(html = null) -> Array:
	var src: String = mark_icons(J.s(html if J.t(html) else ""))
	var B := {"out": [], "stack": [], "para": "", "pic": null}
	var stack: Array = B.stack
	var skip := 0
	var ctl = null
	var VOID = L_Inside.VOID
	var SKIP = L_Inside.SKIP
	var BLOCK = L_Inside.BLOCK
	var ACTIONS = L_UiInput.ACTIONS
	if _blk_rx == null: _blk_rx = _re("<!--[\\s\\S]*?-->|<(\\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)")
	var end_ws := _re("\\s$")
	var pos := 0
	while true:
		var m := _blk_rx.search(src, pos)
		if m == null: break
		pos = m.get_end()
		if m.get_start(4) >= 0:   # text
			if skip: continue
			var s: String = tx(m.get_string(4))
			if s == "": continue
			if ctl != null:
				ctl["text"] = J.s(ctl["text"]) + " " + s
			else:
				var p: String = B.para
				B.para = p + (" " if p != "" and end_ws.search(p) == null else "") + s
			continue
		if m.get_start(2) < 0 or m.get_string(2) == "": continue
		var close := m.get_string(1) != ""
		var tag := m.get_string(2).to_lower()
		var at := m.get_string(3) if m.get_start(3) >= 0 else ""
		if not close:
			if tag == "lotdicon":
				if not skip:
					var ic := {"k": attr(at, "k"), "tier": attr(at, "tier"), "rank": attr(at, "rank")}
					if ctl != null and ctl["t"] == "btn":
						ctl["icon"] = _or(ctl.get("icon"), ic)
					else:
						if J.mc_trim(B.para) != "": _bflush(B)
						B.pic = ic
				continue
			if (tag == "input" or tag == "textarea") and not skip and ctl == null:
				var id = attr(at, "id")
				var ty = _or(attr(at, "type"), "text")
				if _t(id) and _re("file|hidden|checkbox|radio").search(ty) == null and _re("\\sreadonly").search(at) == null:
					_bflush(B)
					B.out.append({"t": "input", "id": id, "value": _or(attr(at, "value"), ""), "ph": tx(_or(_or(attr(at, "placeholder"), attr(at, "aria-label")), "")), "max": J.n(_or(attr(at, "maxlength"), 0.0))})
			if VOID.has(tag) or (at.contains("/") and _re("\\/\\s*$").search(at) != null):
				if tag == "br" and ctl == null: B.para = B.para + " "
				continue
			var hidden: bool = at.contains("aria-hidden=\"true\"") or (at.contains("class=\"") and _re("class=\"[^\"]*\\b(sr-only|vh)\\b").search(at) != null)
			var sk = J.gi(SKIP, tag)
			var fr := {"tag": tag, "skip": sk if J.t(sk) else hidden}
			if J.t(fr["skip"]):
				skip += 1
				if skip == 1:   # nothing inside a hidden or skipped element is read: jump to its end, as its close would
					var e := _skip_end(src, tag, pos)
					if e >= 0:
						pos = e
						skip = 0
						if J.t(J.gi(BLOCK, tag)): _bflush(B)
						continue
			if not skip:
				var cls: String = _or(attr(at, "class"), "")
				var head := 0.0
				if tag.length() == 2 and tag[0] == "h" and "12345".contains(tag[1]): head = J.n(tag[1])
				elif cls != "" and _re("\\b(win-h|group-h|rub|sect-h|card-h)\\b").search(cls) != null: head = 3.0
				if J.t(J.gi(BLOCK, tag)) or head: _bflush(B)
				if head: fr["head"] = head
				var a = attr(at, "data-a")
				if ctl == null and _t(a) and J.t(J.gi(ACTIONS, a)) and (tag == "button" or at.contains("role=\"button\"")):
					_bflush(B)
					var tab := at.contains("role=\"tab\"")
					var sel: bool = _re("aria-(pressed|selected)=\"true\"").search(at) != null or (_re("\\bprimary\\b").search(cls) != null and tab)
					ctl = {"t": "btn", "a": a, "k": attr(at, "data-k"), "text": "", "on": _re("\\sdisabled(\\s|=|$)").search(at) == null, "tip": tx(_or(attr(at, "title"), "")), "sel": sel, "tab": tab}
					fr["ctl"] = true
				elif ctl == null and tag == "select" and _t(a) and J.t(J.gi(ACTIONS, a)):
					_bflush(B)
					ctl = {"t": "sel", "a": a, "opts": [], "text": "", "label": tx(_or(attr(at, "aria-label"), ""))}
					fr["ctl"] = true
				elif ctl != null and ctl["t"] == "sel" and tag == "option":
					ctl["opts"].append({"v": attr(at, "value"), "text": "", "on": _re("\\sselected").search(at) != null})
				if tag == "i" and _re("\\bfill\\b").search(cls) != null and ctl == null:
					var wm := _re("width:\\s*([\\d.]+)%").search(at)
					if wm != null:
						_bflush(B)
						var km := _re("\\bfill\\s+(\\w+)").search(cls)
						B.out.append({"t": "bar", "v": J.n(wm.get_string(1)), "k": km.get_string(1) if km != null else ""})
			stack.append(fr)
		else:
			var i := stack.size() - 1
			while i >= 0 and stack[i]["tag"] != tag: i -= 1
			if i < 0: continue
			while stack.size() > i:
				var f1: Dictionary = stack.pop_back()
				if J.t(f1["skip"]): skip -= 1
				if f1.get("ctl") and ctl != null:
					if ctl["t"] == "btn":
						var lab = _or(_or(J.mc_trim(_ws1(ctl["text"])), ctl["tip"]), "" if (_t(ctl.get("icon")) or _t(B.pic)) else ctl["a"])
						ctl["label"] = lab
						ctl.erase("text")
						if not _t(ctl.get("icon")) and _t(B.pic):
							ctl["icon"] = B.pic
							B.pic = null
						if _t(ctl.get("label")) or _t(ctl.get("icon")): B.out.append(ctl)
					else:
						ctl.erase("text")
						B.out.append(ctl)
					ctl = null
				elif not skip and (J.t(J.gi(BLOCK, f1["tag"])) or _t(f1.get("head"))):
					_bflush(B)
			if ctl != null and ctl["t"] == "sel" and tag == "option" and ctl["opts"].size() > 0:
				ctl["opts"].back()["text"] = J.mc_trim(_ws1(ctl["text"]))
				ctl["text"] = ""
	_bflush(B)
	return B.out
