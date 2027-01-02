extends SceneTree
# B8: reads the text of every page as it is drawn: each size must be on the type scale (Gothic.SIZES), each colour
# must stand out from the page (4.5 : 1 or more, unless what it names is switched off), no word may be cut off without its whole text on hover,
# none may be squeezed into a column of letters (a wrapping text under three letters wide is "thin"), and no page may be wider than its room.
#   godot --headless --path godot -s res://dev/textcheck.gd -- [--save=PATH] [--lang=tr] [--scale=1.3] [--steps="gates;army;!dawnx"] [--out=DIR]
# A step is a page's name, or presses "!a:k" joined by "+", "fight" (strikes until the room is won), "armed" (every minion can wear gear and wears none), "*_show_options" (a call to main.gd); "@" before a step keeps the page as it is. --out saves a picture of each (needs a display).
# A sign that says nothing under the pointer is bad as well ("sign"; see mute_sign).
# --texts prints every text with what shows on hover. A sign doubled, or a percentage written the English way in Turkish, is bad too.
# Prints "TEXT BAD" lines (once per kind) and ends with "TEXTCHECK OK" or "TEXTCHECK FAILED".
const Gothic = preload("res://scripts/gothic.gd")
const Data = preload("res://game/game_data.gd")
const PAGES := "!dawnx;vmap;gates;tower;war;rift;trial;army;charms;fuse;workshop;garden;town;market;bm;pit;crypt;library;pantheon;skills;gear;hforge;brew;scars;purse;lore;mem;titles;!collsub:ms;!collsub:cos;rec;hist;bes;codex;help;settings;!enter:0;armed+fight"

const NAME_LEN := 32   # a name this short is shown whole; longer words may end in an ellipsis if all of them show on hover

var m
var o := {}
var seen := {}
var bad := 0
var texts := 0
var sizes := {}
var _signs := RegEx.create_from_string("\\+\\+|%%|- -")
var _en_pct := RegEx.create_from_string("\\d%(?!\\d)")   # Turkish writes %95


func _initialize() -> void:
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		o[kv[0]] = kv[1] if kv.size() > 1 else "1"
	change_scene_to_file("res://main.tscn")
	go.call_deferred()


func settle(frames := 8) -> void:
	await process_frame
	while m.busy:
		await process_frame
	for i in frames:
		await process_frame


func go() -> void:
	await process_frame
	await process_frame
	m = current_scene
	while m.state.is_empty():
		await process_frame
	await settle()
	if o.has("scale"):
		root.content_scale_factor = float(o.scale)
	await m._set_lang(str(o.get("lang", "en")))
	await settle()
	var i := 0
	await look("first", i)
	for s in str(o.get("steps", PAGES)).split(";", false):
		i += 1
		for p in s.split("+", false):
			if p.begins_with("!"):
				var a := p.substr(1).get_slice(":", 0)
				await m._press(a, p.substr(a.length() + 2) if p.contains(":") else null)
			elif p.begins_with("*"):
				m.call(p.substr(1))
			elif p == "fight":
				for turn in 60:
					if m.state.get("mode") == "battle":
						await m._press("act", "strike")
				await create_timer(4.0).timeout   # the numbers and the banner over the field fade out first
			elif p == "armed":
				for u in Data.S.army:
					u["armed"] = true
					u["eq"] = {"weapon": null, "armor": null, "relic": null}
			else:
				await m._press("tab", p)
			await settle()
		await look(s, i)
	print("sizes: ", sizes)
	print("TEXTCHECK %s: %d texts on %d screens, %d bad" % ["OK" if bad == 0 else "FAILED", texts, i + 1, bad])
	m._leave(0 if bad == 0 else 1)


func look(step: String, i: int) -> void:
	await settle()
	await create_timer(0.35).timeout   # let the page's fade end, or a colour is read half faded (C2: failed now and then in CI)
	var where := "%s/%s [%s]" % [m.state.get("mode"), m.state.get("tab", ""), step]
	var todo: Array = [m._ui]
	while not todo.is_empty():
		var n: Node = todo.pop_back()
		if n is CanvasItem and not n.is_visible_in_tree():
			continue
		if n is Label or n is Button or n is RichTextLabel:
			_check(n, where)
		if n is Control and mute_sign(n):
			_say(where, "sign", "%dx%d at %s in %s, near \"%s\" says nothing under the pointer" % [n.size.x, n.size.y, Vector2i(n.global_position), n.get_parent().get_class(), _near(n)])
		todo.append_array(n.get_children())
	for w in m._hunt_wide():
		_say(where, "wide", str(w))
	if o.has("out"):
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_jpg("%s/%02d_%s.jpg" % [o.out, i, step.replace("!", "").replace(":", "_").replace("+", "_").left(30)], 0.92)


## A sign (a small drawing or picture, a button without words, a lone letter) that says nothing under the pointer: no hover text
## on it or on what holds it, nor a button's own words round it. An ornament says so with the meta "deco".
static func mute_sign(c: Control) -> bool:
	if c.has_meta("deco") or c.size.x < 6 or c.size.y < 6 or maxf(c.size.x, c.size.y) > 700 or not _is_sign(c) \
			or c.get_children().any(func(p): return p is Control and p.visible and p.tooltip_text != ""):   # its parts answer (Gothic.pane)
		return false
	var n: Node = c
	while n is Control:
		if n.mouse_filter != Control.MOUSE_FILTER_IGNORE and n.tooltip_text.strip_edges().length() > 2 or n.has_meta("deco") or n.has_meta("tip"):   # "tip": the fight's tiles open a card
			return false
		if n is BaseButton:
			return not (n is Button and n.text.strip_edges().length() > 2) and not n.find_children("*", "Label", true, false).any(func(l): return l.visible and l.text.length() > 2)
		n = n.get_parent()
	return true


static func _is_sign(c: Control) -> bool:
	if c is TextureRect: return c.texture != null
	if c is Button: return c.text.strip_edges().length() < 2
	if c is Label: return c.text.strip_edges().length() == 1 and not c.text.is_valid_int() and not c.text.strip_edges() in ["—", "–", "·"]
	return c.get_class() == "Control" and not c.get_signal_connection_list("draw").is_empty()


func _near(c: Control) -> String:   # the first words in what holds it
	var n: Node = c
	while n is Control:
		for l in n.find_children("*", "Label", true, false):
			if l != c and l.text.length() > 2: return str(l.text).left(40).replace("\n", " ")
		n = n.get_parent()
	return ""


func _say(where: String, kind: String, what: String) -> void:
	var key := kind + RegEx.create_from_string("\\d+").sub(what, "#", true)
	if seen.has(key):
		return
	seen[key] = true
	bad += 1
	print("TEXT BAD %s %s: %s" % [kind, where, what])


func _hover(c: Control) -> bool:   # its whole text, or its card, shows under the pointer
	var n: Node = c
	while n is Control:
		if n.tooltip_text != "":
			return true
		if n is Button or n is ScrollContainer:
			return false
		n = n.get_parent()
	return false


func _check(c: Control, where: String) -> void:
	var t: String = c.get_parsed_text() if c is RichTextLabel else str(c.text)
	if t.strip_edges() == "":
		return
	texts += 1
	if o.has("texts"):
		print("TEXT ", where, " | ", t.replace("\n", " / "), " | ", c.tooltip_text.replace("\n", " / "))
	if _signs.search(t) != null or (o.get("lang", "") == "tr" and _en_pct.search(t) != null):
		_say(where, "signs", t.left(80).replace("\n", " "))
	var says := "\"%s\"" % t.left(60).replace("\n", " ")
	var px: int = c.get_theme_font_size("normal_font_size" if c is RichTextLabel else "font_size")
	if not c is RichTextLabel:
		sizes[px] = int(sizes.get(px, 0)) + 1
		if not px in Gothic.SIZES and px <= Gothic.TITLE:   # larger: a banner across the field
			_say(where, "size", "%d %s" % [px, says])
		var off: bool = c is Button and (c.disabled or c.get_meta("rule_off", false))
		var col: Color = c.get_theme_color("font_color")
		var up: Node = c
		while up is CanvasItem:
			col *= up.modulate * (up.self_modulate if up == c else Color.WHITE)
			if up is Button and (up.disabled or up.get_meta("rule_off", false)):
				off = true
			up = up.get_parent()
		if col.a < 0.05:
			return   # still fading in
		var ct := Gothic.contrast(Gothic.PARCH.lerp(col, col.a), Gothic.PARCH)
		if ct < (3.0 if off else 4.5):
			_say(where, "faint", "%.1f #%s %s" % [ct, col.to_html(), says])
	var f: Font = c.get_theme_font("normal_font" if c is RichTextLabel else "font")
	if not c is Button and c.autowrap_mode != TextServer.AUTOWRAP_OFF and t.length() > 12 \
			and c.size.x < f.get_string_size("mmm", HORIZONTAL_ALIGNMENT_LEFT, -1, px).x:
		_say(where, "thin", "%d px wide, %d lines %s" % [int(c.size.x), c.get_line_count(), says])
	if c is Label:
		if c.autowrap_mode == TextServer.AUTOWRAP_OFF:
			if (c.clip_text or c.text_overrun_behavior != TextServer.OVERRUN_NO_TRIMMING) and (t.length() <= NAME_LEN or not _hover(c)) \
					and f.get_multiline_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > c.size.x + 1.5:
				_say(where, "cut", "%d px %s" % [int(c.size.x), says])
		else:
			if c.get_line_count() > c.get_visible_line_count() and (t.length() <= NAME_LEN or not _hover(c)):
				_say(where, "cut", "%d lines of %d, %d px %s" % [c.get_visible_line_count(), c.get_line_count(), int(c.size.x), says])
			if c.get_line_count() >= 3 and t.length() < c.get_line_count() * 4:
				_say(where, "squeezed", "%d lines %s" % [c.get_line_count(), says])
			var longest := ""
			for w in t.replace("\n", " ").split(" ", false):
				if w.length() > longest.length():
					longest = w
			if f.get_string_size(longest, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > c.size.x + 1.5 and c.size.x > 1.0:
				_say(where, "split", "%d px holds not the word %s of %s" % [int(c.size.x), longest, says])
	elif c is Button and c.clip_text and not _hover(c) and f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, px).x > c.size.x:
		_say(where, "cut", "button %s" % says)
	# past its card: words that run out of the plate that holds them
	var p: Node = c.get_parent()
	while p is Control and not (p is PanelContainer or p is ScrollContainer or (p is Button and p.size.y > 30)):
		p = p.get_parent()
	if p is Control and not p is ScrollContainer and c.size.x > 0:
		var a := c.get_global_rect()
		var b: Rect2 = p.get_global_rect()
		if a.end.x > b.end.x + 3 or a.end.y > b.end.y + 3:
			_say(where, "outside", "%dx%d %s" % [maxi(0, int(a.end.x - b.end.x)), maxi(0, int(a.end.y - b.end.y)), says])
