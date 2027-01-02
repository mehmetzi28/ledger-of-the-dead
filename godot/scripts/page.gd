extends RefCounted
## Lays out a page the web game wrote, from the bridge's tree (inside.js view()): boxes that are rows, columns, grids
## or framed windows, around lines of styled text (each piece in its own colour, size and weight), the page's painted
## icons and stat glyphs inline, buttons, choices, fields and bars. The look comes from the web game's own stylesheet,
## read by the bridge, so a page here keeps the stat tiles, cards and colours it has in the browser.

const Gothic = preload("res://scripts/gothic.gd")
const Screens = preload("res://scripts/screens.gd")
const K := 1.15   # CSS pixels to this window's text pixels (the browser's 15 px body reads as 17 here)
const SKIP_ACTIONS := ["keys", "settings", "fold"]

var main: Node            # main.gd: presses, fields and the icon cache
var screens               # screens.gd: the native screens a page can hold
var _folds := {}          # a fold's summary text -> open, kept while the page is redrawn
var _tab_box: StyleBoxFlat
var _tab_sel: StyleBoxFlat
var _link_box: StyleBoxEmpty


func _init(m: Node) -> void:
	main = m
	screens = Screens.new(m, self)
	_tab_box = StyleBoxFlat.new()
	_tab_box.bg_color = Color(0, 0, 0, 0)
	_tab_box.content_margin_left = 12
	_tab_box.content_margin_right = 12
	_tab_box.content_margin_top = 6
	_tab_box.content_margin_bottom = 6
	_tab_sel = _tab_box.duplicate()
	_tab_sel.border_color = Gothic.GOLD
	_tab_sel.border_width_bottom = 2
	_link_box = StyleBoxEmpty.new()
	_link_box.content_margin_left = 2
	_link_box.content_margin_right = 2


## Every icon id in a tree, for one fetch before drawing.
static func icon_ids(nodes: Array, out: Array = []) -> Array:
	for n in nodes:
		if n.has("icon") and not out.has(str(n.icon.k)):
			out.append(str(n.icon.k))
		for r in n.get("r", []):
			if r.has("ic") and not out.has(str(r.ic.k)):
				out.append(str(r.ic.k))
		if n.has("kids"):
			icon_ids(n.kids, out)
	return out


## The tree as the flat list the old reader gave: every line, heading, button, choice, field and bar in order.
static func flatten(nodes: Array, out: Array = []) -> Array:
	for n in nodes:
		if str(n.get("t", "")) == "box":
			flatten(n.kids, out)
		else:
			out.append(n)
	return out


func render(box: Container, nodes: Array, width: float) -> void:
	main._fetch_ids(icon_ids(nodes))
	for n in nodes:
		_annot(n)
	for n in nodes:
		var c := _node(n, width, "v")
		if c:
			var short_btn: bool = str(n.get("t", "")) == "btn" and not n.get("grow", false) and str(n.get("label", "")).length() <= 48
			c.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN if short_btn or (str(n.get("t", "")) == "box" and n.get("inl", false)) else Control.SIZE_EXPAND_FILL
			box.add_child(c)


# ------------------------------------------------------------------ nodes
## R65 C: inside a block that changed, a piece (a box down to the third level) whose tree, native screens, width and
## layout did not change is moved over from the last drawing instead of built again. main calls pool_begin/pool_end
## around each drawing.
var _pool := {}
var _pool_next := {}
var _depth := 0
var pool_off := false   # R86: a block drawn in a later frame builds afresh (the pool holds pieces on show)
## R86: past this tick (µs) a native screen is not built now: a holder takes its place and main fills it in a later
## frame (0: build everything at once)
var defer_after := 0
var holds: Array = []   # [holder, node, width] waiting to be filled
## R86: labels made since the budget began. Putting a label on show costs about three times building it (its text is
## shaped as it enters the tree), so a page's cost is counted in labels as well as in time.
var made := 0
const MADE_MAX := 70


func _over() -> bool:
	return defer_after > 0 and (made > MADE_MAX or Time.get_ticks_usec() > defer_after)

## R86: one walk per block notes on every box the native screens inside it ("_sk"), which the pool's keys need; it
## used to walk each box's whole subtree again at each of the top three levels (a 78 KB page: ~110 ms).
func _annot(n) -> Array:
	var out := []
	if n is Dictionary:
		if n.get("t") == "screen":
			out.append(str(n.get("k", "")))
		for v in n.values():
			if v is Array or v is Dictionary:
				out.append_array(_annot(v))
		if n.get("t") == "box":
			n["_sk"] = out
	elif n is Array:
		for v in n:
			if v is Array or v is Dictionary:
				out.append_array(_annot(v))
	return out


## R86: a stand-in for a piece left for a later frame; main fills it with build_late().
func _hold(what: Array) -> Control:
	var hold := MarginContainer.new()
	hold.custom_minimum_size = Vector2(0, 64)
	hold.set_meta("hold", true)
	holds.append([hold] + what)
	return hold


## Builds what a stand-in was left for: [node, width, "screen"] or [node, width, "box", parent layout, depth].
func build_late(h: Array) -> Control:
	if h[3] == "screen":
		return screens.build(h[1], h[2])
	var d0 := _depth
	_depth = int(h[5]) + 1
	var b := _box(h[1], h[2], h[4])
	_depth = d0
	return b


func pool_begin() -> void:
	_pool_next = {}

func pool_end() -> void:
	for k in _pool:   # pooled boxes this drawing did not take back and that no page holds: gone for good
		var o = _pool[k]
		if not _pool_next.has(k) and is_instance_valid(o) and o is Node and o.get_parent() == null and not o.is_queued_for_deletion():
			o.queue_free()
	_pool = _pool_next
	_pool_next = {}


## Everything this view keeps for later, for freeing at exit.
func kept() -> Array:
	return _pool.values() + _pool_next.values() + screens.kept()


func _node(n: Dictionary, width: float, parent_layout: String) -> Control:
	match str(n.get("t", "")):
		"box":
			if _depth >= 3 or not n.has("kids") or (n.kids as Array).is_empty():
				_depth += 1
				var b0 := _box(n, width, parent_layout)
				_depth -= 1
				return b0
			var keys: Array = n.get("_sk", [])
			var scr: Dictionary = main.state.get("screens", {}) if main.state.get("screens") is Dictionary else {}
			var key := [n, width, parent_layout, keys.map(func(k): return scr.get(k))].hash()
			var old = _pool.get(key)
			if not pool_off and old != null and is_instance_valid(old) and not old.is_queued_for_deletion() and not _pool_next.has(key):
				_pool.erase(key)
				var up: Node = old.get_parent()
				while up != null and not up.has_meta("blk"):
					up = up.get_parent()
				if up != null:
					up.set_meta("torn", true)   # its block lost a piece: main must not keep it for later
				if old.get_parent() != null:
					old.get_parent().remove_child(old)
				_pool_next[key] = old
				return old
			if _depth >= 1 and _over():
				return _hold([n, width, "box", parent_layout, _depth])   # R86: built in a later frame
			_depth += 1
			var b := _box(n, width, parent_layout)
			_depth -= 1
			if b != null and not _pool_next.has(key):
				_pool_next[key] = b
			return b
		"h":
			return _heading(n, width)
		"p":
			return _text(n, parent_layout, width)
		"btn":
			return _button(n, parent_layout)
		"bar":
			return _bar(n, parent_layout)
		"hr":
			return HSeparator.new()
		"screen":   # R78: a native screen whose data did not change is moved over, like a box
			var sd: Dictionary = main.state.get("screens", {}) if main.state.get("screens") is Dictionary else {}
			var skey := ["scr", n, width, sd.get(str(n.get("k", "")))].hash()
			var sold = _pool.get(skey)
			if not pool_off and sold != null and is_instance_valid(sold) and not sold.is_queued_for_deletion() and not _pool_next.has(skey):
				_pool.erase(skey)
				var sup: Node = sold.get_parent()
				while sup != null and not sup.has_meta("blk"):
					sup = sup.get_parent()
				if sup != null:
					sup.set_meta("torn", true)
				if sold.get_parent() != null:
					sold.get_parent().remove_child(sold)
				_pool_next[skey] = sold
				return sold
			if _over():
				return _hold([n, width, "screen"])
			var sb = screens.build(n, width)
			if sb != null and not _pool_next.has(skey):
				_pool_next[skey] = sb
			return sb
		"sel":
			var ob := OptionButton.new()
			ob.fit_to_longest_item = false   # as wide as the choice on show: a long choice further down never widens the page
			var opts: Array = n.get("opts", [])
			for i in opts.size():
				ob.add_item(str(opts[i].text), i)
				if opts[i].get("on", false):
					ob.select(i)
			ob.item_selected.connect(func(i): main._press(str(n.a), opts[i].v))
			return ob
		"input":
			var le := LineEdit.new()
			le.text = str(n.get("value", ""))
			le.placeholder_text = str(n.get("ph", ""))
			if int(n.get("max", 0)) > 0:
				le.max_length = int(n.max)
			le.custom_minimum_size.x = 220
			# what is typed goes to the page's own input listener, as in the browser
			le.text_changed.connect(func(v): Bridge.call_cmd({"cmd": "type", "id": str(n.id), "value": v}))
			le.text_submitted.connect(func(v): main._submit_input(str(n.id), v))
			return le
	return null


func _box(n: Dictionary, width: float, parent_layout := "v") -> Control:
	var L := str(n.get("L", "v"))
	var gap := int(n.get("gap", 0))
	var kids: Array = n.kids
	var pad: Array = n.get("pad", [])
	var framed := n.has("bg") or n.has("bd")
	var inner_w := width
	if framed:
		inner_w -= (float(pad[1]) + float(pad[3])) if pad.size() == 4 else 16.0
		inner_w -= 2
	if n.get("fold", false):
		return _fold(n, inner_w, framed)
	var c: Container
	match L:
		"h":
			if kids.size() >= 2 and kids.all(func(k): return k is Dictionary and str(k.get("t", "")) in ["btn", "input"]):
				# a row of buttons (and a name field) only: wrap them, so a narrow panel or longer Turkish words never widen the page (R64)
				var bf := HFlowContainer.new()
				bf.add_theme_constant_override("h_separation", gap if gap > 0 else 8)
				bf.add_theme_constant_override("v_separation", 6)
				if n.get("jc", "") == "e":
					bf.alignment = FlowContainer.ALIGNMENT_END
				c = bf
			else:
				var hb := HBoxContainer.new()
				hb.add_theme_constant_override("separation", gap if gap > 0 else 8)
				c = hb
		"w":
			var fl := HFlowContainer.new()
			fl.add_theme_constant_override("h_separation", gap if gap > 0 else 6)
			fl.add_theme_constant_override("v_separation", gap if gap > 0 else 6)
			c = fl
		"g":
			var g := GridContainer.new()
			var rows: Array = n.get("tr", [])
			var cols := rows.size()
			if cols == 0:
				var minw := float(n.get("minw", 160))
				cols = maxi(1, int((inner_w + gap) / ((minw * K) + maxf(gap, 6))))
			g.columns = mini(cols, maxi(1, kids.size())) if rows.is_empty() else cols
			g.add_theme_constant_override("h_separation", gap if gap > 0 else 8)
			g.add_theme_constant_override("v_separation", gap if gap > 0 else 8)
			c = g
		_:
			var vb := VBoxContainer.new()
			vb.add_theme_constant_override("separation", gap if gap > 0 else 6)
			c = vb
	var child_w := inner_w
	var col_w: Array = []
	if L == "g":
		var gc := c as GridContainer
		var tr0: Array = n.get("tr", [])
		if not tr0.is_empty() and kids.size() < gc.columns:
			gc.columns = maxi(1, kids.size())   # one short row: no empty columns taking room
		child_w = inner_w / maxf(1, gc.columns)
		if not tr0.is_empty():
			# flexible columns get what the fixed and auto ones leave (an auto column is a button or a tag: about 150 px)
			var fixed := 0.0
			var flex := 0
			for ci in gc.columns:
				var t = tr0[ci] if ci < tr0.size() else "f"
				if typeof(t) != TYPE_STRING: fixed += float(t) * K
				elif str(t) == "a": fixed += minf(150.0, inner_w * 0.3)
				else: flex += 1
			fixed += gap * (gc.columns - 1)
			for ci in gc.columns:
				var t = tr0[ci] if ci < tr0.size() else "f"
				if typeof(t) != TYPE_STRING: col_w.append(float(t) * K)
				elif str(t) == "a": col_w.append(minf(150.0, inner_w * 0.3))
				else: col_w.append(maxf(80.0, (inner_w - fixed) / maxi(1, flex)))
	if L == "h" and n.get("jc", "") == "e" and c is HBoxContainer:
		c.add_child(_spacer())
	var tr_all: Array = n.get("tr", [])
	var idx := 0
	for k in kids:
		if k.get("ml", false) and L == "h":
			c.add_child(_spacer())
		var lay := L
		if parent_layout == "w" and L in ["v", "h"]:
			lay = "w"   # inside a wrapping row a piece is as wide as its words: nothing in it wraps
		elif n.get("inl", false) and L in ["v", "h"]:
			lay = "w"   # an inline chip is as wide as its words: laid out at no width it wrapped to its first word ("3")
		if L == "g" and not tr_all.is_empty() and str(tr_all[idx % tr_all.size()]) == "a":
			lay = "w"   # an auto column: as wide as its content, so its words stay on one line
		var cw := child_w
		if not col_w.is_empty():
			cw = col_w[c.get_child_count() % col_w.size()]
		var ch := _node(k, cw, lay)
		idx += 1
		if ch == null:
			continue
		if L == "g":
			var tr2: Array = n.get("tr", [])
			var col := c.get_child_count() % maxi(1, (c as GridContainer).columns)
			var fixed := col < tr2.size() and typeof(tr2[col]) != TYPE_STRING
			if fixed:
				ch.custom_minimum_size.x = maxf(ch.custom_minimum_size.x, float(tr2[col]) * K)
			elif tr2.is_empty() or col >= tr2.size() or str(tr2[col]) == "f":
				ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				if ch is Label and (ch as Label).autowrap_mode != TextServer.AUTOWRAP_OFF and ch.custom_minimum_size.x < 1.0:
					# R91: words that wrap in a flexible column are given its width at once; laid out first at no width
					# they asked for a line per word, and the grid kept that height (an opened card 13,000 px tall)
					ch.custom_minimum_size.x = maxf(60.0, cw - 8.0)
					_loosen(ch)
		elif L == "h" and (k.get("grow", false) or str(k.get("t", "")) in ["p", "h"] or (str(k.get("t", "")) == "box" and not k.get("inl", false) and not k.has("w"))):
			ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		elif L == "v" and str(k.get("t", "")) == "btn" and not k.get("grow", false) and str(k.get("label", "")).length() <= 48:
			ch.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		elif L == "v":
			if str(k.get("t", "")) == "box" and (k.has("w") or k.get("inl", false)):
				ch.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN   # a badge or a fixed-width piece keeps its width
			else:
				ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if L in ["h", "g"] and str(k.get("t", "")) in ["btn", "bar", "p"]:
			ch.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		elif L == "h" and str(k.get("t", "")) == "box" and k.has("w") and (k.has("bg") or k.has("bd")):
			ch.size_flags_vertical = Control.SIZE_SHRINK_BEGIN   # a framed badge beside a column keeps its own height
		if L == "g" and k.get("span", false):
			ch.set_meta("span", true)
			c.set_meta("spans", true)
			ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL if str(k.get("t", "")) != "btn" else Control.SIZE_SHRINK_BEGIN
		c.add_child(ch)
	if L == "g" and c.has_meta("spans"):
		c = _split_spans(c as GridContainer)
	if c.get_child_count() == 0:
		c.queue_free()
		return null
	if n.has("w"):
		c.custom_minimum_size.x = float(n.w) * K
	var out: Control = c
	if framed:
		out = _frame(n, c)
	if n.has("tip"):
		out.tooltip_text = Gothic.wrap_tip(str(n.tip))
		out.mouse_filter = Control.MOUSE_FILTER_PASS
	if n.has("o"):
		out.modulate.a = clampf(float(n.o), 0.65, 1.0)
	return out


## A grid whose items include some that run across the whole row: rows of the grid between those items, in a column.
func _split_spans(g: GridContainer) -> Container:
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", g.get_theme_constant("v_separation"))
	var cur: GridContainer = null
	for ch in g.get_children():
		g.remove_child(ch)
		if ch.has_meta("span"):
			col.add_child(ch)
			cur = null
			continue
		if cur == null:
			cur = GridContainer.new()
			cur.columns = g.columns
			cur.add_theme_constant_override("h_separation", g.get_theme_constant("h_separation"))
			cur.add_theme_constant_override("v_separation", g.get_theme_constant("v_separation"))
			col.add_child(cur)
		cur.add_child(ch)
	g.queue_free()
	return col


func _frame(n: Dictionary, inner: Control) -> PanelContainer:
	var p := PanelContainer.new()
	var bw: Array = n.get("bw", [1, 1, 1, 1])
	var pad: Array = n.get("pad", [])
	if n.has("bd") and bw.size() == 4 and int(bw[0]) >= 1 and int(bw[1]) >= 1 and int(bw[2]) >= 1:
		# A5: a boxed frame is a card plate (cut corners, lit from above); a coloured left edge becomes its strip
		var bg := Color(str(n.bg)) if n.has("bg") else Color(0, 0, 0, 0)
		var strip := Color(str(n.bdl)) if n.has("bdl") else Color(0, 0, 0, 0)
		var lw := mini(4, int(bw[3]))
		if n.has("bdl"):
			lw = maxi(lw, 3)
		var cs: StyleBoxTexture = Gothic.card(Color(str(n.bd)), lw, bg, strip).duplicate()
		if pad.size() == 4:
			cs.content_margin_top = clampf(float(pad[0]), 3, 18)
			cs.content_margin_right = clampf(float(pad[1]), 4, 20)
			cs.content_margin_bottom = clampf(float(pad[2]), 3, 18)
			cs.content_margin_left = clampf(float(pad[3]), 4, 20) + maxi(0, lw - 1)
		else:
			cs.set_content_margin_all(8)
			cs.content_margin_left += maxi(0, lw - 1)
		p.add_theme_stylebox_override("panel", cs)
		p.mouse_filter = Control.MOUSE_FILTER_PASS
		p.add_child(inner)
		return p
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(str(n.bg)) if n.has("bg") else Color(0, 0, 0, 0)
	if n.has("bd"):
		sb.border_color = Color(str(n.bd))
		sb.border_width_top = mini(3, int(bw[0]))
		sb.border_width_right = mini(3, int(bw[1]))
		sb.border_width_bottom = mini(3, int(bw[2]))
		sb.border_width_left = mini(4, int(bw[3]))
	sb.set_corner_radius_all(int(n.get("rad", 2)))
	if pad.size() == 4:
		sb.content_margin_top = clampf(float(pad[0]), 3, 18)
		sb.content_margin_right = clampf(float(pad[1]), 4, 20)
		sb.content_margin_bottom = clampf(float(pad[2]), 3, 18)
		sb.content_margin_left = clampf(float(pad[3]), 4, 20)
	else:
		sb.set_content_margin_all(8)
	p.add_theme_stylebox_override("panel", sb)
	p.mouse_filter = Control.MOUSE_FILTER_PASS
	p.add_child(inner)
	if n.has("bdl"):
		# a left edge in its own colour (an item's rarity, a note's kind): a second frame around the first
		var o := PanelContainer.new()
		var e := StyleBoxFlat.new()
		e.bg_color = Color(0, 0, 0, 0)
		e.border_color = Color(str(n.bdl))
		e.border_width_left = sb.border_width_left
		e.set_corner_radius_all(int(n.get("rad", 2)))
		o.add_theme_stylebox_override("panel", e)
		sb.border_width_left = 0
		sb.content_margin_left += 0
		o.mouse_filter = Control.MOUSE_FILTER_PASS
		o.add_child(p)
		return o
	return p


## A <details>: its summary is a toggle, the rest shows once it is open (and stays open while the page is redrawn).
func _fold(n: Dictionary, width: float, framed: bool) -> Control:
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 6)
	var kids: Array = n.kids
	var sum_i := -1
	for i in kids.size():
		if kids[i].get("sum", false) or (i == 0 and str(kids[i].get("t", "")) in ["p", "h"]):
			sum_i = i
			break
	var title := ""
	if sum_i >= 0:
		title = _plain(kids[sum_i])
	var key := title if title != "" else str(kids.hash())
	var open: bool = _folds.get(key, n.get("open", false))
	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 6)
	for i in kids.size():
		if i == sum_i:
			continue
		var ch := _node(kids[i], width, "v")
		if ch:
			ch.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			body.add_child(ch)
	var t := Button.new()
	t.flat = true
	t.alignment = HORIZONTAL_ALIGNMENT_LEFT
	t.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART   # a long summary wraps instead of widening the page
	t.text = ("▾  " if open else "▸  ") + (title if title != "" else "…")
	t.add_theme_font_size_override("font_size", Gothic.TEXT)
	t.add_theme_color_override("font_color", Gothic.GOLD.darkened(0.1))
	t.add_theme_stylebox_override("normal", _link_box)
	t.add_theme_stylebox_override("hover", _link_box)
	t.add_theme_stylebox_override("pressed", _link_box)
	t.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	body.visible = open
	t.pressed.connect(func():
		var now := not body.visible
		body.visible = now
		_folds[key] = now
		t.text = ("▾  " if now else "▸  ") + (title if title != "" else "…"))
	vb.add_child(t)
	vb.add_child(body)
	if framed:
		return _frame(n, vb)
	return vb


func _plain(n: Dictionary) -> String:
	if n.has("text"):
		return str(n.text)
	var parts: Array = []
	for k in n.get("kids", []):
		parts.append(_plain(k))
	return " ".join(parts).strip_edges()


func _spacer() -> Control:
	var s := Control.new()
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return s


# ------------------------------------------------------------------ text
func _font(r: Dictionary) -> Font:
	if str(r.get("f", "")) == "d":
		return Gothic.heading_font()
	if r.get("b", false):
		return Gothic.strong_font()
	return Gothic.body_font()


func _px(r: Dictionary) -> int:
	return Gothic.step(float(r.get("z", 15)) * K)


func _col(r: Dictionary) -> Color:
	var c := Gothic.readable(Color(str(r.get("c", "#e8dec6ff"))))
	if r.has("o"):
		c.a *= clampf(float(r.o), 0.75, 1.0)
	return c


func _nums(s: String) -> String:
	return Gothic.thousands(s, str(main.state.get("lang", "en")) == "tr")


func _cased(r: Dictionary) -> String:
	var s := _nums(str(r.get("s", "")))
	var u := str(r.get("u", ""))
	# Cinzel draws its small letters as small capitals already: upper-casing it would shout
	return Gothic.upper(s) if u == "u" and str(r.get("f", "")) != "d" else s


## A line of the page: one Label when it is all one style, else a RichTextLabel with each piece in its own look.
## R91: a width given only for the first layout is taken back a frame later, so the words fit whatever room they got
## (their height is right by then) and never hold a grid wider than its page.
func _loosen(c: Control) -> void:
	# by id, not by capture: a label freed before the next frame (a page swapped at once) would
	# otherwise reach the lambda as a freed capture, which Godot reports as an error
	var id := c.get_instance_id()
	c.ready.connect(func():
		c.get_tree().process_frame.connect(func():
			var l = instance_from_id(id)
			if l is Control:
				l.custom_minimum_size.x = 0.0, CONNECT_ONE_SHOT), CONNECT_ONE_SHOT)


static var _num_rx := RegEx.create_from_string("^\\s*[+−-]?%?\\d[\\d.,]*%?")   # the number a glyph stands before


func _text(n: Dictionary, parent_layout: String, width := 0.0) -> Control:
	var runs: Array = n.get("r", [])
	if runs.is_empty():
		runs = [{"s": str(n.get("text", ""))}]
	# short words in a row keep their own width (a label, a number); only long lines wrap. In a wrapping row ("w") a text
	# asks for its words' width, or its room's when they are longer: that row gives wrapping words no width of its own
	var tl := str(n.get("text", "")).length()
	var wraps := (parent_layout == "v") or (parent_layout in ["h", "g"] and tl > 28)
	var plain := true
	for i in range(1, runs.size()):
		if runs[i].has("ic") or runs[i].get("bg") != null or _style_key(runs[i]) != _style_key(runs[0]):
			plain = false
	if runs[0].has("ic") or runs[0].get("bg") != null or runs[0].get("l", false):
		plain = false
	made += 1
	if plain:
		var l := Label.new()
		var s := ""
		for r in runs:
			s += _cased(r)
		l.text = s
		var r0: Dictionary = runs[0]
		l.add_theme_font_override("font", _font(r0))
		l.add_theme_font_size_override("font_size", _px(r0))
		l.add_theme_color_override("font_color", _col(r0))
		if wraps:
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		elif width > 60.0 and _font(r0) != null and _font(r0).get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, _px(r0)).x > width:
			# words kept on one line that would not fit their room: wrap them in that room instead (R64)
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l.custom_minimum_size.x = width
		if str(n.get("ta", "")) == "c":
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		elif str(n.get("ta", "")) == "r":
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		return l
	var rt := RichTextLabel.new()
	rt.hint_underlined = false
	rt.fit_content = true
	rt.scroll_active = false
	rt.selection_enabled = false
	rt.mouse_filter = Control.MOUSE_FILTER_PASS
	rt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART if wraps else TextServer.AUTOWRAP_OFF
	if wraps and width > 120.0 and parent_layout == "v":
		rt.custom_minimum_size.x = width - 8.0   # R91: laid out at its room's width from the start (see the grid's labels)
		_loosen(rt)
	rt.add_theme_constant_override("outline_size", 2)
	rt.add_theme_color_override("font_outline_color", Gothic.INK)
	rt.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	if str(n.get("ta", "")) == "c":
		rt.push_paragraph(HORIZONTAL_ALIGNMENT_CENTER)
	elif str(n.get("ta", "")) == "r":
		rt.push_paragraph(HORIZONTAL_ALIGNMENT_RIGHT)
	var said := ""   # what the glyph just drawn stands for: the number after it says so too
	for r in runs:
		if r.has("ic"):
			var tex: Texture2D = main._pic(r.ic)
			said = Gothic.wrap_tip(str(r.ic.get("say", "")))
			if tex:
				var z := int(clampf(float(r.ic.get("z", 18)) * K, 14, 64))
				if said != "": rt.push_hint(said)
				rt.add_image(tex, z, z, Color.WHITE, INLINE_ALIGNMENT_CENTER)
				if said != "": rt.pop()
				if not r.ic.get("g", false):
					rt.add_text(" ")
			continue
		rt.push_font(_font(r), _px(r))
		rt.push_color(_col(r))
		var pops := 2
		if r.get("bg") != null and Color(str(r.bg)).a > 0.05:
			rt.push_bgcolor(Color(str(r.bg)))
			pops += 1
		if r.get("l", false):
			rt.push_underline()
			pops += 1
		if r.get("i", false) and not r.get("b", false):
			rt.push_italics()
			pops += 1
		var txt := _cased(r)
		var num := _num_rx.search(txt) if said != "" else null
		if num != null:
			rt.push_hint(said)
			rt.add_text(num.get_string())
			rt.pop()
			txt = txt.substr(num.get_end())
			said = ""
		elif txt.strip_edges() != "":
			said = ""
		rt.add_text(txt)
		for _i in pops:
			rt.pop()
	if not wraps:
		var need := rt.get_content_width() + 4.0
		if width > 60.0 and need > width:
			rt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			need = width
		rt.custom_minimum_size.x = need
	return rt


func _style_key(r: Dictionary) -> String:
	return "%s|%s|%s|%s|%s|%s" % [r.get("c", ""), r.get("z", ""), r.get("b", false), r.get("f", ""), r.get("u", ""), r.get("o", 1)]


func _heading(n: Dictionary, _width: float) -> Control:
	var runs: Array = n.get("r", [{"s": str(n.get("text", ""))}])
	var r0: Dictionary = runs[0] if runs.size() else {}
	for r in runs:
		if not r.has("ic"):
			r0 = r
			break
	var lv := int(n.get("lv", 3))
	var txt := str(n.get("text", ""))
	var mixed := false
	for r in runs:
		if r.has("ic") or _style_key(r) != _style_key(r0):
			mixed = true
	if mixed:
		var hr := runs.map(func(r):
			var x: Dictionary = r.duplicate()
			if not x.has("ic"):
				x["z"] = float(x.get("z", 15)) + (3.0 if lv <= 2 else 0.0) / K
				x["b"] = 1
			return x)
		var rt := _text({"r": hr, "text": txt}, "w" if n.get("orn", false) and txt.length() <= 48 else "v")
		if not n.get("orn", false) or txt.length() > 48:
			return rt
		return _ornament(rt)
	made += 1
	var l := Label.new()
	l.text = _cased({"s": txt, "u": r0.get("u", ""), "f": "d" if str(r0.get("f", "")) == "d" or lv <= 2 else ""})
	l.add_theme_font_override("font", Gothic.heading_font() if str(r0.get("f", "")) == "d" or lv <= 2 else Gothic.strong_font())
	l.add_theme_font_size_override("font_size", maxi(Gothic.TEXT, Gothic.step(float(r0.get("z", 15)) * K + (3.0 if lv <= 2 else 0.0))))
	l.add_theme_color_override("font_color", _col(r0))
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if txt.length() > 48 or not n.get("orn", false):
		return l
	l.autowrap_mode = TextServer.AUTOWRAP_OFF
	return _ornament(l)


## A window's heading, as in the browser: a small diamond, the name, a rule running out to the edge.
func _ornament(l: Control) -> Control:
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 8)
	var dia := Label.new()
	dia.text = "◆"
	dia.set_meta("deco", true)
	dia.add_theme_font_size_override("font_size", Gothic.NOTE)
	dia.add_theme_color_override("font_color", Gothic.GOLD.darkened(0.2))
	dia.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.add_child(dia)
	l.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	hb.add_child(l)
	var rule := ColorRect.new()
	rule.color = Color(Gothic.GOLD, 0.28)
	rule.custom_minimum_size = Vector2(20, 1)
	rule.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rule.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.add_child(rule)
	return hb


# ------------------------------------------------------------------ controls
func _button(b: Dictionary, parent_layout: String) -> Control:
	if str(b.a) in SKIP_ACTIONS:
		return null
	var k2: Array = b.get("k2", [])
	var label := _nums(str(b.label))
	var btn: Button = main._button(label, func(): main._press(str(b.a), b.k), b.on, str(b.get("tip", "")))
	main.tag_ak(btn, b.a, b.k)
	var sel: bool = b.get("sel", false)
	if "tab" in k2:
		# the page's top tabs: flat words, the chosen one underlined in gold
		btn.add_theme_stylebox_override("normal", _tab_sel if sel else _tab_box)
		btn.add_theme_stylebox_override("hover", _tab_sel)
		btn.add_theme_stylebox_override("pressed", _tab_sel)
		if Gothic.heading_font():
			btn.add_theme_font_override("font", Gothic.heading_font())
		btn.add_theme_font_size_override("font_size", Gothic.TEXT)
		btn.add_theme_color_override("font_color", Gothic.GOLD if sel else Gothic.DIM)
		btn.add_theme_color_override("font_hover_color", Gothic.BONE)
		return btn
	if "link" in k2:
		btn.flat = true
		for s in ["normal", "hover", "pressed", "disabled"]:
			btn.add_theme_stylebox_override(s, _link_box)
		btn.add_theme_font_size_override("font_size", _px({"z": b.get("z", 13)}))
		btn.add_theme_color_override("font_color", Color(str(b.get("c", "#9a8f81ff"))))
		btn.add_theme_color_override("font_hover_color", Gothic.BONE)
		btn.add_theme_constant_override("outline_size", 1)
	elif "small" in k2:
		btn.add_theme_font_size_override("font_size", Gothic.TEXT)
	if "danger" in k2:
		btn.add_theme_color_override("font_color", main.BAD)
	if "primary" in k2 or sel:
		btn.add_theme_color_override("font_color", Gothic.GOLD)
		btn.add_theme_stylebox_override("normal", main._sel_box)
	if b.has("icon") and main._pic(b.icon):
		btn.icon = main._pic(b.icon)
		btn.add_theme_constant_override("icon_max_width", 40 if label == "" else 26)
		if label == "":
			btn.custom_minimum_size = Vector2(54, 54)
			btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		var tc: Color = main._tier_col(b.icon)
		if tc != Color():
			btn.add_theme_color_override("font_color", tc.lerp(Gothic.BONE, 0.35))
	if label.length() > 36 and parent_layout != "v" and not b.get("grow", false):
		btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		btn.custom_minimum_size.x = 230
	if (label.length() > 48 and parent_layout == "v") or b.get("grow", false):
		# a long button (a door, an event's choice) takes the full width and wraps
		btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		btn.alignment = HORIZONTAL_ALIGNMENT_LEFT if label.length() > 48 else HORIZONTAL_ALIGNMENT_CENTER
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return btn


func _bar(n: Dictionary, _parent_layout: String) -> Control:
	var pb := ProgressBar.new()
	pb.show_percentage = false
	pb.value = float(n.v)
	var h := clampf(float(n.get("h", 6)) * K, 5, 14)
	pb.custom_minimum_size = Vector2(60, h)
	var fill := StyleBoxFlat.new()
	fill.bg_color = Color(str(n.get("c", "#8fd46aff")))
	fill.set_corner_radius_all(2)
	pb.add_theme_stylebox_override("fill", fill)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(str(n.bg)) if n.get("bg") != null else Color("0b0a09")
	bg.border_color = Color("2e2822")
	bg.set_border_width_all(1)
	bg.set_corner_radius_all(2)
	pb.add_theme_stylebox_override("background", bg)
	pb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	pb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return pb
