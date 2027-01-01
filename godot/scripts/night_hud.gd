extends Control
## The night's few signs over the place: the ways out on their doors, the lantern, the map, what you know of the
## hunter, your dead with their wishes, and one line of story with its choices. Draws what scripts/night.gd holds.

const Gothic = preload("res://scripts/gothic.gd")
const Pick = preload("res://scripts/night_pick.gd")
const Rules = preload("res://scripts/night_rules.gd")
const Signs = preload("res://scripts/night_signs.gd")
const Sides = preload("res://scripts/night_sides.gd")
const Pack = preload("res://game/game_pack.gd")
const Nights = preload("res://game/game_nights.gd")
const PadS = preload("res://scripts/pad.gd")

const BONE := Gothic.BONE
const DIM := Gothic.DIM
const GOLD := Gothic.GOLD
const FLAME := Color("ffb060")
const LOW := Color("d2643a")
const GREEN := Color("9fc47a")
const RED := Color("e08a78")
## What waits for your word, and its key. Everything else serves by itself.
const KEYS := {"rats": KEY_Z, "bolt": KEY_X, "ink": KEY_V, "vesh": KEY_B}
var N: Node          # night.gd
var T: Callable
var _top: VBoxContainer
var _room: Label
var _lantern: Control
var _cover: Button
var _loot: Container
var _carried: Container   # what you brought down and have not used yet
var _map: Control
var _signs: HBoxContainer
var _party: HBoxContainer
var _story: PanelContainer
var _box: VBoxContainer
var _exits := {}     # room -> its sign ("out": the stair)
var _rows: Array = []   # the choices by number: [button, callable]
var _card: PanelContainer
var _card_of := ""
var _end: Control
var _red: ColorRect
var _pings: Control
var _turned := Vector2.ZERO
var _ping := {"side": 0.0, "a": 0.0}
var _hunt := 0.0
var _light := 100.0
var _talk: PanelContainer   # what someone says, over their head
var _talk_who: Label
var _talk_line: Label
var _talks: Array = []   # what is still to be said
var _talk_id := ""
var _talk_for := 0.0     # how long it still stands there
var _heads := {}         # where everyone's head was last: whoever is gone still says their last words there
var _point := -1     # the way out under the pointer, lit on the map


func _init(n: Node) -> void:
	N = n
	T = n.main.T
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	_red = Gothic.vignette()
	(_red.material as ShaderMaterial).shader = _hunt_shader()
	add_child(_red)
	_pings = Control.new()
	_pings.set_anchors_preset(Control.PRESET_FULL_RECT)
	_pings.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pings.draw.connect(_draw_ping)
	add_child(_pings)
	_build_talk()
	_top = VBoxContainer.new()
	_top.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_top.offset_left = -240
	_top.offset_right = 240
	_top.offset_top = 14
	_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_top.add_theme_constant_override("separation", 6)
	add_child(_top)
	_room = Gothic.heading("", Gothic.TITLE, GOLD)
	_room.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_room.add_theme_constant_override("outline_size", 10)
	_top.add_child(_room)
	_lantern = Control.new()
	_lantern.custom_minimum_size = Vector2(480, 34)
	_lantern.draw.connect(_draw_lantern)
	_top.add_child(_lantern)
	_cover = _small("", func(): N.cover())
	_cover.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_top.add_child(_cover)
	var left := VBoxContainer.new()
	left.position = Vector2(20, 16)
	left.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(left)
	left.add_theme_constant_override("separation", 10)
	var opts := PadS.keyed(_small("", func(): N.main._show_options()), T.call("Options"), "Esc", "START")
	opts.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	left.add_child(opts)
	_loot = HBoxContainer.new()
	left.add_child(_loot)
	_carried = HFlowContainer.new()   # a long row must not reach the lantern
	_carried.custom_minimum_size.x = 250
	_carried.mouse_filter = Control.MOUSE_FILTER_IGNORE
	left.add_child(_carried)
	var right := VBoxContainer.new()
	right.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	right.offset_left = -340
	right.offset_right = -16
	right.offset_top = 14
	right.add_theme_constant_override("separation", 8)
	right.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(right)
	var frame := PanelContainer.new()
	frame.add_theme_stylebox_override("panel", _plate())
	right.add_child(frame)
	_map = Control.new()
	_map.custom_minimum_size = Vector2(300, 156 if N.rules.what.size() <= Sides.FIRST else (_rows_of().y - _rows_of().x + 4) * 11)
	_map.draw.connect(_draw_map)
	frame.add_child(_map)
	_signs = HBoxContainer.new()
	_signs.add_theme_constant_override("separation", 6)
	_signs.alignment = BoxContainer.ALIGNMENT_CENTER
	right.add_child(_signs)
	_party = HBoxContainer.new()
	_party.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	_party.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_party.offset_left = 16
	_party.offset_bottom = -14
	_party.add_theme_constant_override("separation", 6)
	_party.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_party)
	_story = PanelContainer.new()
	_story.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	_story.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_story.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_story.offset_right = -16
	_story.offset_bottom = -14
	_story.custom_minimum_size.x = 740
	add_child(_story)
	_box = VBoxContainer.new()
	_box.add_theme_constant_override("separation", 6)
	_story.add_child(_box)


# ------------------------------------------------------------------ small parts
func _words(txt: String, px := Gothic.TEXT, c := BONE) -> Label:
	var l := Label.new()
	l.text = txt
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", c)
	l.add_theme_constant_override("outline_size", 4)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _para(txt: String, c := BONE, px := Gothic.NAME, w := 330.0) -> Label:
	var l := _words(txt, px, c)
	l.custom_minimum_size.x = w   # a line that wraps must know its width, or it asks for the height of one letter a line
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


func _small(txt: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = txt
	b.focus_mode = Control.FOCUS_NONE
	b.pressed.connect(cb)
	return b


static func _plate() -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = Color(0.04, 0.035, 0.03, 0.82)
	s.border_color = Color("4a3d2c")
	s.set_border_width_all(1)
	s.set_content_margin_all(10)
	return s


## [text, {name: value}] in the player's language: names stay, everything else is looked up.
func say(x: Array) -> String:
	var s: String = T.call(x[0])
	if x.size() < 2 or x[1].is_empty():
		return s
	var d := {}
	for k in x[1]:
		var v = x[1][k]
		if k == "n" or k == "list":
			d[k] = ", ".join((v if v is Array else [v]).map(nick))
		else:
			d[k] = str(T.call(str(v)))
	return s.format(d)


## A name stays as it is, also when it is a word; only those who have none yet are called something in your language.
func nick(n) -> String:
	return Pick.nick(T, str(n))


# ------------------------------------------------------------------ what is so
func refresh() -> void:
	var r: Rules = N.rules
	_room.text = T.call(r.room_name(r.at))
	for c in _loot.get_children():
		c.queue_free()
	if r.loot > 0:
		_loot.add_child(Signs.sign_of("loot", 30, GOLD))
		_loot.add_child(_words(str(r.loot), Gothic.HEAD, GOLD))
		_loot.tooltip_text = Gothic.wrap_tip(L_UiSigns.much("night_loot", str(r.loot)))
	for c in _carried.get_children():
		_carried.remove_child(c)
		c.queue_free()
	for k in ([r.god] if r.god != "" else []) + r.pack.keys():   # the god stands first
		_carried.add_child(_thing(k))
	PadS.keyed(_cover, T.call(r.say_.cover[0]), "C", "Y")
	_cover.tooltip_text = Gothic.wrap_tip(T.call(r.say_.cover[1]))
	_cover.visible = r.should_cover() and not N.place.walking
	_map.queue_redraw()
	_draw_signs()
	_draw_party()
	_draw_story()
	_draw_exits()
	if not N.place.walking and visible:
		_hear(r.voices.hear(r))
		if N.small and not N.small.word.is_empty():
			_talks += N.small.word
			N.small.word = []
			if not _talk.visible:
				_talk_next()
	if r.over != "" and _end == null:
		_draw_end()


## One thing you carry, or the god who came along: a sign alone, or with a plate and its key if you choose when.
func _thing(k: String) -> Control:
	var r: Rules = N.rules
	var what: Dictionary = Pack.GODS[k] if Pack.GODS.has(k) else Pack.THINGS[k]
	var tip: String = T.call(what.n) + ". " + T.call(what.s)
	if not KEYS.has(k):
		var s := Signs.sign_of(k, 30, GOLD)
		s.custom_minimum_size.y = 42   # in line with the plates
		s.mouse_filter = Control.MOUSE_FILTER_STOP
		s.tooltip_text = Gothic.wrap_tip(tip)
		if Pack.GODS.has(k):
			_ring(s)
		return s
	var on: bool = r.can_use(k) and not N.place.walking
	var b := _small("", func(): N.use_now(k))
	b.set_meta("who", k)   # a controller finds it again when the row is drawn anew
	b.disabled = not on
	var why := "Nothing here to write again." if k == "ink" and not on else ""
	if k == "rats" and r.can_walk() and r.at != Rules.STAIR and r.at != Rules.DOOR and not r.gone and not r._afoot() and not (r.get("faces") is Array and r.faces.is_empty()):
		why = "He is at his own door already."
	b.tooltip_text = Gothic.wrap_tip(tip + ("\n" + T.call(why) if why != "" else ""))
	var h := HBoxContainer.new()
	h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	h.alignment = BoxContainer.ALIGNMENT_CENTER
	h.add_theme_constant_override("separation", 10 if k == "vesh" else 6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(h)
	var ink := Signs.sign_of(k, 28, GOLD if on else Gothic.OFF)
	if k == "vesh":
		_ring(ink)
	h.add_child(ink)
	h.add_child(PadS.keycap(_words(OS.get_keycode_string(KEYS[k]), Gothic.TEXT, GOLD if on else Gothic.OFF)))
	b.custom_minimum_size = Vector2(76 if k == "vesh" else 66, 42)
	return b


## A god is no thing you carry: a ring round the sign, as on the page where you chose who goes.
func _ring(s: Control) -> void:
	s.draw.connect(func(): s.draw_arc(s.size / 2.0, 18.0, 0, TAU, 32, Gothic.STONE.lightened(0.25), 1.5, true))


## A shut button, clicked: main.gd says why beside it. Once it has, its words move to where they cover nothing to press.
func _input(e: InputEvent) -> void:
	if visible and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		var b := get_viewport().gui_get_hovered_control() as Button
		if b != null and b.disabled and b.tooltip_text != "" and is_ancestor_of(b):
			_clear_toast.call_deferred(b)


func _clear_toast(b: Button) -> void:
	if not is_instance_valid(b):
		return
	var t: Label = N.main._toast
	var box := t.get_global_rect()
	var shut: Array = find_children("*", "BaseButton", true, false).filter(func(x): return x.is_visible_in_tree()).map(func(x): return x.get_global_rect().grow(4.0))
	var free := func(y: float) -> bool:
		box.position.y = y
		return not shut.any(func(x): return x.intersects(box))
	if free.call(box.position.y):
		return
	var at := b.get_global_rect()
	var spots := range(int(at.end.y) + 6, int(size.y - box.size.y) - 8, 6) + range(int(at.position.y - box.size.y) - 6, 8, -6)   # below it first, then above
	for y: int in spots:
		if free.call(float(y)):
			t.global_position.y = y
			return


## The keys of what waits for your word. The letters night.gd knows are its own.
func _unhandled_key_input(e: InputEvent) -> void:
	if not e is InputEventKey or not e.pressed or e.echo or e.ctrl_pressed or e.alt_pressed or e.meta_pressed or not visible or N.main._opts_layer != null or N.main.busy:
		return
	var k = KEYS.find_key(e.keycode)
	if k != null:
		N.use_now(k)
		get_viewport().set_input_as_handled()


func _draw_signs() -> void:
	for c in _signs.get_children():
		c.queue_free()
	var words: Dictionary = N.rules.sign_words
	for k in words:
		var on: bool = N.rules.signs.has(k)
		var p := PanelContainer.new()
		var s := _plate()
		s.set_content_margin_all(6)
		s.border_color = GOLD if on else Color("3a3026")
		p.add_theme_stylebox_override("panel", s)
		p.custom_minimum_size = Vector2(100, 58)
		p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var v := VBoxContainer.new()   # an eye for each thing to learn about the hunter: closed, or open with its name
		v.alignment = BoxContainer.ALIGNMENT_CENTER
		v.add_theme_constant_override("separation", 0)
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		p.add_child(v)
		var eye := Signs.sign_of("know" if on else "shut", 26, GOLD if on else Gothic.OFF)
		eye.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		v.add_child(eye)
		if on:
			var l := _words(T.call(words[k][0]), Gothic.NOTE, GOLD)
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			v.add_child(l)
		p.tooltip_text = Gothic.wrap_tip(T.call(N.rules.say_.know))
		_signs.add_child(p)


func _draw_party() -> void:
	for c in _party.get_children():
		_party.remove_child(c)
		c.queue_free()
	var l: Dictionary = N.look
	_party.add_child(_face("", T.call("You"), "Necromancer--", l.hp, l.max, {}))
	for m in N.rules.dead:
		var d: Dictionary = l.dead.get(m.id, {"hp": 0.0, "max": 1.0})
		_party.add_child(_face(m.id, nick(m.n), m.k, d.hp, d.max, m))
	close_card()   # what it said may not be so any more


## One of you: a face, a name and what health is left. Hover: what it can do. Press: its wish, and the lantern.
func _face(id: String, nm: String, pic: String, hp: float, most: float, m: Dictionary) -> Control:
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(92, 124)
	b.set_meta("who", id)
	var sulk: bool = m.get("sulk", false)
	var t := TextureRect.new()
	t.texture = Pick.picture(pic)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.position = Vector2(8, 6)
	t.size = Vector2(76, 76)
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	t.modulate = Color(0.5, 0.46, 0.44) if sulk else Color.WHITE
	b.add_child(t)
	if m.has("does") and not sulk:
		var can := Signs.sign_of(m.does, 20, GOLD)
		can.position = Vector2(8, 8)
		can.size = Vector2(20, 20)
		b.add_child(can)
	var l := _words(nm, Gothic.NOTE, DIM if sulk else BONE)
	l.position = Vector2(4, 82)
	l.size = Vector2(84, 20)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.clip_text = true
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	b.add_child(l)
	var bar := Control.new()
	bar.position = Vector2(10, 106)
	bar.size = Vector2(72, 9)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.draw.connect(func():
		bar.draw_rect(Rect2(0, 0, 72, 9), Color("0d0a08"))
		bar.draw_rect(Rect2(1, 1, 70.0 * clampf(hp / maxf(1.0, most), 0.0, 1.0), 7), Gothic.BLOOD)
		if m.get("crack", false):   # it fell once: a crack across its picture's corner
			for k in 3:
				bar.draw_line(Vector2(48 + k * 5, -92 + k * 9), Vector2(56 + k * 3 - (k % 2) * 9, -83 + k * 9), RED, 2.0, true))
	b.add_child(bar)
	if id == "":
		b.mouse_default_cursor_shape = Control.CURSOR_ARROW
		b.tooltip_text = nm
	else:
		b.tooltip_text = Gothic.wrap_tip(nm + ". " + T.call(m.can) + (". " + T.call("Cracked: the next fall is the last.") if m.get("crack", false) else ""))
		b.pressed.connect(func(): _toggle_card(id, b))
	return b


func close_card() -> void:
	if _card:
		_card.queue_free()
	_card = null
	_card_of = ""


func _toggle_card(id: String, from: Control) -> void:
	var was := _card_of
	close_card()
	if was == id or N.place.walking or N.rules.over != "":
		return
	var m: Dictionary = N.rules.find(id)
	if m.is_empty():   # gone a moment ago: the picture goes with the next drawing
		return
	_card_of = id
	_card = PanelContainer.new()
	add_child(_card)
	var v := VBoxContainer.new()
	v.custom_minimum_size.x = 330
	v.add_theme_constant_override("separation", 6)
	_card.add_child(v)
	var epi: String = m.get("epi", "")
	var head := Gothic.heading(nick(m.n) + ("" if epi == "" else " " + T.call(epi)))
	if nick(m.n) == m.n and epi == "":   # a name: Turkish must not put dots on its capital I
		head.language = "en"
		head.text = str(m.n).to_upper()
	v.add_child(head)
	v.add_child(_para(T.call(m.can), DIM, Gothic.NOTE))
	if m.wish != "":
		v.add_child(_para("“%s”" % T.call(m.wish), RED if m.get("sulk", false) else BONE))
	var pal: Dictionary = N.rules.find(str(m.pal))
	if not pal.is_empty():
		v.add_child(_para(T.call("Friend: {n}").format({"n": nick(pal.n)}), DIM, Gothic.NOTE))
	if m.get("epi", "") != "":
		v.add_child(_para(T.call("Carries half its own light."), DIM, Gothic.NOTE))
	if N.rules.can_hold() and not m.get("sulk", false):
		var stay := _small(T.call("Hold this room"), func(): close_card(); N.post(id))
		stay.tooltip_text = Gothic.wrap_tip(T.call("Stays here when you go. No hunter comes in, you can climb out here, begin another night here, and it sends up gold every dawn. Two rooms in each gate."))
		v.add_child(stay)
	if not N.rules.fight.is_empty():   # not between a word and a blow
		_seat_card(from)
		return
	var b := _small("", func(): pass)
	b.text = T.call("Burn for light") + "   +%d" % N.rules.burn_light(m)
	b.add_theme_color_override("font_color", FLAME)
	b.pressed.connect(func():
		if not b.has_meta("sure"):   # it cannot be undone: the first press only asks
			b.set_meta("sure", Time.get_ticks_msec())
			b.text = T.call("Press again: {n} is gone for good").format({"n": nick(m.n)})
			b.add_theme_color_override("font_color", RED)
			return
		if Time.get_ticks_msec() - int(b.get_meta("sure")) < Gothic.TWICE:
			return
		close_card()
		N.burn(id))
	v.add_child(b)
	_seat_card(from)


## The card stands over the face it belongs to.
func _seat_card(from: Control) -> void:
	var card := _card   # it may be closed before it knows its size
	card.reset_size.call_deferred()
	var x := from.global_position.x
	var at := func(): card.position = Vector2(clampf(x, 16, size.x - card.size.x - 16), size.y - 152 - card.size.y)
	card.resized.connect(at)
	at.call()


# ------------------------------------------------------------------ what is said aloud
const TALK_W := 380.0

func _build_talk() -> void:
	_talk = PanelContainer.new()
	var s := _plate()
	s.bg_color.a = 0.72
	s.set_border_width_all(0)
	s.border_width_bottom = 2
	s.content_margin_left = 14
	s.content_margin_right = 14
	s.content_margin_top = 6
	_talk.add_theme_stylebox_override("panel", s)
	_talk.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_talk.visible = false
	add_child(_talk)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_talk.add_child(v)
	_talk_who = _words("", Gothic.NOTE, GOLD)
	_talk_who.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(_talk_who)
	_talk_line = _words("", Gothic.NAME)
	_talk_line.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(_talk_line)


## New voices take the place of those still waiting; nothing new leaves them be.
func _hear(what: Array) -> void:
	if what.is_empty():
		return
	_talks = what.duplicate()
	_talk_next()


func _talk_next() -> void:
	_talk.visible = false
	if _talks.is_empty():
		_talk_id = ""
		return
	var x: Dictionary = _talks.pop_front()
	_talk_id = x.id
	_talk_who.text = str(T.call(x.n)) if x.id == "hunter" and str(x.n).begins_with("The ") else nick(x.n)   # the Hunger goes by the names of others
	_talk_who.add_theme_color_override("font_color", RED if x.id == "hunter" else GOLD)
	var t := "“%s”" % say([x.t, x.v])
	_talk_line.text = t
	if _talk_line.get_minimum_size().x > TALK_W:   # in two halves; a label that wraps itself knows its height too late
		var half := floori(t.length() / 2.0)
		var a := t.rfind(" ", half)
		var b := t.find(" ", half)
		var cut := a if b < 0 or half - a <= b - half else b
		_talk_line.text = t.left(cut) + "\n" + t.substr(cut + 1)
	_talk_for = 1.8 + t.length() * 0.06
	_talk.modulate.a = 0.0
	_talk.visible = true
	_talk.reset_size()
	_place_talk()


## Over the head of whoever speaks; a hunter you cannot see speaks from the side he is on.
func _place_talk() -> void:
	var p := size / 2.0
	if _talk_id == "hunter":
		var d: Vector3 = N.place.hunter_place() - N.place.hero_place()
		p = N.place.cam.unproject_position(N.place.hunter_place() + Vector3(0, 2.4, 0)) if N.rules.w == N.rules.at and N.rules.sees_hunter() \
			else Vector2(size.x / 2.0 + clampf(N.place.on_screen(Vector2(d.x, d.z)).x / 9.0, -1.0, 1.0) * size.x / 2.0, size.y * 0.42 - 60.0)
	else:
		p = _heads.get(_talk_id, p)
	p -= Vector2(_talk.size.x / 2.0, _talk.size.y + 10.0)
	if _talk_id == "linnet":   # she stands under the sign of a door: her words go at her feet
		p.y += _talk.size.y + 90.0
	var box := Rect2(Vector2(clampf(p.x, 16.0, size.x - _talk.size.x - 16.0), clampf(p.y, 150.0, size.y - 290.0 - _talk.size.y)), _talk.size)
	var side := (_signs.get_parent() as Control).get_rect().grow(10.0)   # the map and the signs under it
	if box.intersects(side):   # beside them or below, whichever is nearer
		if box.end.x - side.position.x < side.end.y - box.position.y:
			box.position.x = side.position.x - box.size.x
		else:
			box.position.y = side.end.y
	var card := _story.get_rect().grow(10.0)
	if _story.visible and box.intersects(card):
		box.position.y = card.position.y - box.size.y
		if box.intersects(side):   # no room between the two
			box.position.x = side.position.x - box.size.x
	_talk.position = box.position


func _talk_step(dt: float) -> void:
	for m in N.rules.dead:
		var h: Vector2 = N.place.head_of(m.id)
		if h.x > -900.0:
			_heads[m.id] = h
	if N.small:
		_heads["linnet"] = N.small.head()
	for i in N.rules.hold:
		_heads[N.rules.hold[i].id] = N.place.cam.unproject_position(N.place.room_at(i) + N.place.GUARD_AT + Vector3(0, 1.7, 0))
	if not _talk.visible:
		return
	_talk_for -= dt
	_talk.modulate.a = move_toward(_talk.modulate.a, 1.0 if _talk_for > 0.4 else 0.0, dt * 3.0)
	if _talk_for <= 0.0:
		_talk_next()
	else:
		_place_talk()


# ------------------------------------------------------------------ the ways out
func _draw_exits() -> void:
	for k in _exits:
		_exits[k].queue_free()
	_exits = {}
	_point = -1
	var r: Rules = N.rules
	if N.place.walking or r.over != "" or not (r.can_walk() or r.can_leave()):
		return
	var to: Array = r.to[r.at].duplicate() if r.can_walk() else []   # the Rift thread leads out of anything
	to.sort()
	for k in to.size():
		var i: int = to[k]
		var met: bool = r.sees_hunter() and r.w == i
		var b := _small("", func(): N.walk(i))
		var h := HBoxContainer.new()   # its number, which way, what is there, the light it costs
		h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		h.alignment = BoxContainer.ALIGNMENT_CENTER
		h.add_theme_constant_override("separation", 9)
		h.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(h)
		h.add_child(PadS.keycap(_words(str(_rows.size() + k + 1), Gothic.TEXT, GOLD)))
		var lies := Vector2(N.place.spot[i] - N.place.spot[r.at]).normalized()
		var arrow := Control.new()
		arrow.custom_minimum_size = Vector2(18, 18)
		arrow.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		arrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		arrow.draw.connect(func():   # which way it leads: two ways may leave by one door
			var way: Vector2 = N.place.on_screen(lies)
			var c := Vector2(9, 9)
			var side := Vector2(-way.y, way.x)
			arrow.draw_colored_polygon(PackedVector2Array([c + way * 9.0, c - way * 7.0 + side * 7.0, c - way * 3.0, c - way * 7.0 - side * 7.0]), GOLD))
		b.set_meta("arrow", arrow)
		h.add_child(arrow)
		if met:
			h.add_child(Signs.sign_of("skull", 20, RED))
		var side: bool = i >= Sides.FIRST
		if side:
			h.add_child(Signs.sign_of(Sides.sign_of(r.what[i]), 20, GOLD))
		h.add_child(_words(T.call(r.room_name(i)) if r.shows(i) or side else "?", Gothic.TEXT, RED if met else (BONE if r.seen.has(i) else DIM)))
		for n in mini(2, r.depth(i)):
			h.add_child(Signs.sign_of("water", 20, Color("7fb8b0")))
		h.add_child(Signs.sign_of("light", 18, FLAME))
		h.add_child(_words(str(r.step_cost(i)), Gothic.TEXT, FLAME))
		b.mouse_entered.connect(func(): _point = i; _map.queue_redraw())
		b.mouse_exited.connect(func(): _point = -1; _map.queue_redraw())
		b.tooltip_text = Gothic.wrap_tip((L_UiSigns.word("hunter") + "\n" if met else "") + (L_UiSigns.word("flood") + "\n" if r.depth(i) > 0 else "") + T.call("The number on the right is the light it burns. Every one of your dead makes the walk dearer.") + ("" if r.depth(i) < 2 else "\n" + T.call("The current may take the last in line.")))
		add_child(b)
		move_child(b, 2)   # under the panels
		b.custom_minimum_size = h.get_combined_minimum_size() + Vector2(28, 14)   # its words can be measured now
		b.size = b.custom_minimum_size
		_exits[i] = b
	if r.can_leave():
		var up := PadS.keyed(_small("", func(): N.leave()), T.call("Climb out"), "E")
		add_child(up)
		move_child(up, 2)
		_exits["out"] = up
	_place_exits()


func _place_exits() -> void:
	var used: Array[Rect2] = [(_signs.get_parent() as Control).get_rect()]   # the map and the eyes would hide a sign, and take its press
	for k in _exits:
		var b: Button = _exits[k]
		var at: Vector3 = (N.place.room_at(0) + N.place.stair_at if N.rules.at == Rules.STAIR else N.place.room_at(N.rules.at) + N.place.GUARD_AT + Vector3(0, 2.2, 0)) if k is String else N.place.door(N.rules.at, k) + Vector3(0, 0.5, 0)
		var p: Vector2 = N.place.cam.unproject_position(at) - b.size / 2.0
		p.x = clampf(p.x, 12, size.x - b.size.x - 12)
		p.y = clampf(p.y, 150, size.y - 250)
		var box := Rect2(p, b.size)
		for u in used:   # two ways through one door: one sign under the other
			if u.intersects(box):
				box.position.y = u.end.y + 4
		used.append(box)
		b.position = box.position


# ------------------------------------------------------------------ the story and its choices
## One choice: its number, whose face it asks for, what you do, and under it what no sign says; the signs stand at the end.
func _row(label: String, line: String, cb: Callable, off := "", face := "") -> void:
	var on := off == ""
	var told: Array = Signs.read(line, T.call(line)) if line != "" else [[], ""]
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.disabled = not on
	b.pressed.connect(cb)
	var h := HBoxContainer.new()
	h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	h.offset_left = 14
	h.offset_right = -14
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_theme_constant_override("separation", 12)
	b.add_child(h)
	h.add_child(PadS.keycap(_words(str(_rows.size() + 1), Gothic.TEXT, GOLD if on else Gothic.OFF)))
	if face != "":
		var t := _portrait(face, 44)
		t.modulate = Color.WHITE if on else Color(0.45, 0.42, 0.4)
		h.add_child(t)
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", -2)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(v)
	v.add_child(_words(label, Gothic.NAME, BONE if on else Gothic.OFF))
	var sub: String = told[1] if on else off
	if sub != "":
		v.add_child(_words(sub, Gothic.NOTE, DIM if on else Gothic.OFF))
	for x in told[0]:
		var c := Signs.chip(x[0], x[1], "")
		c.modulate.a = 1.0 if on else 0.4
		h.add_child(c)
	b.custom_minimum_size.y = 54 if sub != "" or face != "" else 42
	b.tooltip_text = Gothic.wrap_tip(T.call(line)) if not told[0].is_empty() else ""   # the signs in words
	_box.add_child(b)
	_rows.append([b, cb])


func _portrait(k: String, px: int) -> TextureRect:
	var t := TextureRect.new()
	t.texture = Pick.picture(k)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.custom_minimum_size = Vector2(px, px)
	t.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return t


## The face a choice asks for, whoever of yours it is.
func _asks(o: Dictionary) -> String:
	for k in ["does", "want"]:
		if o.has(k):
			return str(N.rules._whose(k, o[k]).get("k", ""))
	return ""


func _draw_story() -> void:
	for c in _box.get_children():
		_box.remove_child(c)
		c.queue_free()
	_rows = []
	var r: Rules = N.rules
	if N.place.walking or r.over != "":
		_story.visible = false
		return
	for x in N.said:
		var tone: String = x[2] if x.size() > 2 else ""
		_box.add_child(_para(say(x), {"good": GREEN, "bad": RED}.get(tone, BONE), Gothic.NAME, 700.0))
	var k := r.scene()
	if N.ready_to_fight:
		_row(T.call("Fight"), "", func(): N.fight())
	elif not r.bodies.is_empty():
		_box.add_child(_para(T.call("A body is still whole: {k}.").format({"k": r.bodies[0]}), DIM, Gothic.NAME, 700.0))
		_row(T.call("Raise it"), r.say_.get("raise", "−5 light. It walks with you."), func(): N.body("raise"), "" if r.can_raise() else str(T.call("Eight is all one lantern can lead")))
		_row(T.call("Burn it"), "+%d light" % (r.PITCH if r.pack.has("pitch") else r.BURN_BODY), func(): N.body("burn"))
		_row(T.call("Leave it"), "It stays down. Everyone heals" if r.god == "ulm" else "It will stand up again", func(): N.body("leave"))
	elif k != "":
		_box.add_child(_para(T.call(r.text[k]), RED if k == "caught" else BONE, Gothic.NAME, 700.0))
		var c: Array = r.choices[k]
		for i in c.size():
			var bar := r.bars(c[i])
			_row(say(r.label(c[i])), c[i].s, func(): N.choose(i), say(bar) if not bar.is_empty() else "", _asks(c[i]))
	elif r.hold.has(r.at):
		var g: String = nick(r.hold[r.at].n)
		_row(T.call("{n} comes along").format({"n": g}), "Nobody holds this room then", func(): N.relieve(), "" if r.can_raise() else str(T.call("Eight is all one lantern can lead")), str(r.hold[r.at].k))
		if not r.asked and r.can_walk() and r.hold[r.at].get("since", false):   # with nothing to give yet it stays, dimmed: it can be had later tonight
			_row(T.call("Take what {n} kept").format({"n": g}), r.say_.kept, func(): N.ask(), "" if r.can_ask() else str(T.call("No use now. It waits here for you.")), str(r.hold[r.at].k))
	_story.visible = _box.get_child_count() > 0
	_story.reset_size.call_deferred()


## A choice by its number; the ways out are numbered after them.
func press(i: int) -> bool:
	if i < _rows.size():
		if not _rows[i][0].disabled:
			_rows[i][1].call()
		return true
	var ways := _exits.keys().filter(func(k): return k is int)   # climbing out has its own key
	if i - _rows.size() < ways.size():
		_exits[ways[i - _rows.size()]].pressed.emit()
	return true


func press_only() -> bool:   # Space: the one thing there is to press
	if _end != null:
		N.home()
		return true
	if _rows.size() == 1 and _exits.is_empty() and not _rows[0][0].disabled:
		_rows[0][1].call()
	return true


# ------------------------------------------------------------------ the end of the night
func _draw_end() -> void:
	var r: Rules = N.rules
	close_card()
	_talks = []
	_talk_next()
	_end = Control.new()
	_end.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_end)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.62)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	_end.add_child(dim)
	var mid := CenterContainer.new()
	mid.set_anchors_preset(Control.PRESET_FULL_RECT)
	_end.add_child(mid)
	var p := PanelContainer.new()
	mid.add_child(p)
	var v := VBoxContainer.new()
	v.custom_minimum_size.x = 640
	v.add_theme_constant_override("separation", 12)
	p.add_child(v)
	var good: bool = r.over in ["won", "broke", "home"]
	v.add_child(Gothic.heading(T.call(r.say_.ends[r.over][0]), Gothic.TITLE, GOLD if good else RED))
	for x in N.said:
		v.add_child(_para(say(x), {"good": GREEN, "bad": RED}.get(x[2] if x.size() > 2 else "", BONE), Gothic.NAME, 640.0))
	v.add_child(_para(T.call(r.say_.ends[r.over][1]), DIM, Gothic.NAME, 640.0))
	var word: Dictionary = r.voices.last(r)
	if not word.is_empty():
		v.add_child(_para("%s: “%s”" % [nick(word.n), say([word.t, word.v])], GOLD, Gothic.NAME, 640.0))
	var top := HBoxContainer.new()   # the loot, and what you learned
	top.add_theme_constant_override("separation", 10)
	v.add_child(top)
	top.add_child(Gothic.hint(Signs.sign_of("loot", 34, GOLD if good else RED), T.call("Loot %d" % r.loot)))
	top.add_child(_words(str(r.loot) if good else T.call("%d, lost" % r.loot), Gothic.HEAD, GOLD if good else RED))
	var full := Nights.no_room(r.over) if not N.real.is_empty() else ""
	if full != "": v.add_child(_para(T.call(full), RED, Gothic.NAME, 640.0))
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(gap)
	for k in r.sign_words:
		var on: bool = r.signs.has(k)
		top.add_child(Gothic.hint(Signs.sign_of("know" if on else "shut", 26, GOLD if on else Gothic.OFF), T.call(r.say_.know)))
		if on:
			top.add_child(_words(T.call(r.sign_words[k][0]), Gothic.TEXT, GOLD))
	var rows := HFlowContainer.new()   # everyone, by what became of them
	rows.custom_minimum_size.x = 640
	rows.add_theme_constant_override("h_separation", 26)
	rows.add_theme_constant_override("v_separation", 12)
	v.add_child(rows)
	_became(rows, "Came back with you" if good else "Were with you", r.dead, DIM, Color.WHITE)
	_became(rows, "Still down there", r.taken, RED, Color(0.6, 0.6, 0.72))
	_became(rows, "Given to the lantern", r.given(), RED, Color(1.5, 0.75, 0.4))
	_became(rows, "Hold a room", r.hold.values(), GOLD, Color.WHITE)
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 10)
	v.add_child(h)
	if N.real.is_empty():
		h.add_child(PadS.keyed(_small("", func(): N.again()), T.call("Another night"), "N"))
		h.add_child(_small(T.call("Main menu"), func(): N.main._leave_to_menu()))
	else:
		h.add_child(PadS.keyed(_small("", func(): N.home()), T.call("Home"), "H", "X"))
	_end.modulate.a = 0.0
	_end.create_tween().tween_property(_end, "modulate:a", 1.0, 0.7).set_delay(0.0 if N.main._test_run() else 0.6)


## The faces of those who share a fate, under its words; nobody is no row.
func _became(into: Container, what: String, who: Array, c: Color, tint: Color) -> void:
	if who.is_empty():
		return
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	into.add_child(v)
	v.add_child(_words(T.call(what), Gothic.TEXT, c))
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 6)
	v.add_child(h)
	for m in who:
		var f := VBoxContainer.new()
		f.custom_minimum_size.x = 70
		f.add_theme_constant_override("separation", 0)
		var t := _portrait(m.k, 62)
		t.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		t.modulate = tint
		f.add_child(t)
		var l := _words(nick(m.n), Gothic.NOTE)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		f.add_child(l)
		h.add_child(f)


# ------------------------------------------------------------------ what is drawn
func hunted(a: float) -> void:
	_hunt = a


## His keys were heard: an arc at the side of the screen they came from, for those who play without sound too.
func ping(d: Vector3, far: int) -> void:
	_ping = {"side": clampf(N.place.on_screen(Vector2(d.x, d.z)).x / 9.0, -1.0, 1.0), "a": [1.0, 0.85, 0.55, 0.35, 0.2][far]}


func _process(dt: float) -> void:
	if N == null or not visible:
		return
	_light = move_toward(_light, N.rules.light, dt * 45.0)
	_lantern.queue_redraw()
	if _ping.a > 0.0:
		_ping.a = maxf(0.0, _ping.a - dt * 0.6)
		_pings.queue_redraw()
	_talk_step(dt)
	var m := _red.material as ShaderMaterial
	var now: float = m.get_shader_parameter("a") if m.get_shader_parameter("a") != null else 0.0
	_red.visible = _hunt > 0.0 or now > 0.004   # unseen, it would still be laid over the whole screen
	m.set_shader_parameter("a", lerpf(now, _hunt * (0.8 + 0.2 * sin(Time.get_ticks_msec() / 160.0)), 1.0 - exp(-dt * 4.0)))
	if not _exits.is_empty():
		_place_exits()
		if N.place.turn != _turned:   # the arrows turn with the view
			_turned = N.place.turn
			for k in _exits:
				if _exits[k].has_meta("arrow"):
					_exits[k].get_meta("arrow").queue_redraw()


func _hunt_shader() -> Shader:
	var sh := Shader.new()
	sh.code = """shader_type canvas_item;
uniform float a = 0.0;
void fragment() {
	vec2 d = (UV - 0.5) * vec2(1.05, 1.15);
	COLOR = vec4(0.42, 0.05, 0.03, smoothstep(0.36, 0.78, length(d)) * a * 0.75);
}"""
	return sh


func _draw_ping() -> void:
	if _ping.a <= 0.0:
		return
	var a: float = _ping.a
	var side: float = _ping.side
	var c := Color(0.88, 0.42, 0.28, a)
	var at := Vector2(size.x / 2.0 + side * (size.x / 2.0 - 60.0), size.y * 0.42)
	for k in 3:
		var r := 16.0 + k * 13.0 + (1.0 - a) * 26.0
		var mid := 0.0 if side < 0 else PI
		if absf(side) < 0.25:
			mid = PI / 2.0
		_pings.draw_arc(at, r, mid - 0.8, mid + 0.8, 18, Color(c, c.a * (1.0 - k * 0.25)), 3.0, true)
	_pings.draw_circle(at, 6.0, c)


func _draw_lantern() -> void:
	var w := _lantern.size.x
	_lantern.tooltip_text = Gothic.wrap_tip(L_UiSigns.much("lantern", "%d/100" % roundi(_light)))
	var bar := Rect2(44, 9, w - 100, 16)
	var c := FLAME if _light > 60 else (Color("e09040") if _light > 25 else LOW)
	_lantern.draw_rect(bar.grow(3), Color(0, 0, 0, 0.75))
	_lantern.draw_rect(bar, Color("17110d"))
	_lantern.draw_rect(Rect2(bar.position, Vector2(bar.size.x * _light / 100.0, bar.size.y)), c.darkened(0.25))
	_lantern.draw_rect(Rect2(bar.position, Vector2(bar.size.x * _light / 100.0, 5)), c)
	for x in [0.25, 0.6]:   # where bright turns dim, and dim turns dark
		_lantern.draw_line(bar.position + Vector2(bar.size.x * x, -2), bar.position + Vector2(bar.size.x * x, bar.size.y + 2), Color("0b0908"), 3.0)
	var f := Vector2(24, 17)   # the lantern's own flame
	_lantern.draw_colored_polygon(PackedVector2Array([f + Vector2(0, -14), f + Vector2(8, 2), f + Vector2(4, 11), f + Vector2(-4, 11), f + Vector2(-8, 2)]), Color(0, 0, 0, 0.8))
	_lantern.draw_colored_polygon(PackedVector2Array([f + Vector2(0, -11), f + Vector2(6, 2), f + Vector2(3, 8), f + Vector2(-3, 8), f + Vector2(-6, 2)]), c)
	var ft := Gothic.strong_font()
	_lantern.draw_string_outline(ft, Vector2(w - 48, 24), str(roundi(_light)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME, 5, Color(0, 0, 0, 0.9))
	_lantern.draw_string(ft, Vector2(w - 48, 24), str(roundi(_light)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NAME, c)


## Two signs at most for what a room you have not seen can bring or cost.
func _in_room(r: Rules, i: int) -> Array:
	var all := []
	for o in r.choices.get(r.what[i], []):
		for x in Signs.read(str(o.s), "")[0]:
			if x[0] != "light" or str(x[1]).begins_with("+"):
				all.append(x[0])
	return ["hoard", "foes", "light", "heal", "loot"].filter(func(k): return all.has(k)).slice(0, 2)


const ROOM := Vector2(42, 28)   # a room on the map

## The first and the last row of the plan: side rooms lie outside the usual five.
func _rows_of() -> Vector2i:
	var ys: Array = N.place.spot.map(func(b): return b.y) + [-4, 4]
	return Vector2i(ys.min(), ys.max())


## Where a bay of the plan is on the map.
func on_map(b: Vector2i) -> Vector2:
	var r := _rows_of()
	return Vector2((b.x + 3) * _map.size.x / 30.0, (b.y - r.x + 2) * _map.size.y / (r.y - r.x + 4))


## What the map's signs in a room say: its name, then each sign in it.
func _room_tip(r: Rules, i: int) -> String:
	var out := [T.call(r.room_name(i)) if r.shows(i) or i >= Sides.FIRST else L_UiSigns.word("unseen")]
	if i == r.at: out.append(L_UiSigns.word("here"))
	if r.sees_hunter() and i == r.w: out.append(L_UiSigns.word("hunter"))
	if i < Sides.FIRST and i != Rules.STAIR and r.what[i] != "door" and r.shows(i) and not r.seen.has(i):
		var s := _in_room(r, i).map(func(k): return L_UiSigns.night(k))
		if not s.is_empty(): out.append(L_UiSigns.word("may_hold") + ": " + ", ".join(PackedStringArray(s)))
	if r.hold.has(i): out.append(L_UiSigns.word("held"))
	if r.depth(i) > 0: out.append(L_UiSigns.word("flood"))
	if r.left.has(i): out.append(L_UiSigns.word("risen"))
	if r.sees_rats(i): out.append(L_UiSigns.word("ratking"))
	return "\n".join(PackedStringArray(out))


func _draw_map() -> void:
	var r: Rules = N.rules
	var spot := on_map
	var known := func(i: int) -> bool: return r.shows(i) or r.to[i].any(func(x): return r.seen.has(x))
	for i in r.what.size():
		for j in r.to[i]:
			if j > i and (r.shows(i) or r.shows(j)):
				var pts: Array = [spot.call(N.place.spot[i])] + N.place.turns.get("%d-%d" % [i, j], []).map(func(t): return spot.call(t)) + [spot.call(N.place.spot[j])]
				for n in pts.size() - 1:
					_map.draw_line(pts[n], pts[n + 1], Color("6b5a3a"), 3.0)
	for l in r.closed():   # a way that was there: a stub at each end
		var a: Vector2 = spot.call(N.place.spot[l[0]])
		var b: Vector2 = spot.call(N.place.spot[l[1]])
		if known.call(l[0]) and known.call(l[1]):
			var t: Array = N.place.turns.get("%d-%d" % l, [])
			var mid: Vector2 = spot.call(t[0]) if not t.is_empty() else (a + b) / 2.0
			for s in [Vector2(5, 5), Vector2(5, -5)]:
				_map.draw_line(mid - s, mid + s, Color("a0522d"), 2.5)
	for i in r.what.size():
		if not known.call(i):
			Gothic.pane(_map, i, Rect2(), "")
			continue
		var box := Rect2(spot.call(N.place.spot[i]) - ROOM / 2.0, ROOM)
		Gothic.pane(_map, i, box, _room_tip(r, i))
		_map.draw_rect(box, Color("2c2219") if r.seen.has(i) else Color("14100d"))
		if r.hold.has(i):   # yours
			_map.draw_rect(box, Color("8a6a2c"))
		if r.depth(i) > 0:   # how high the water stands in it
			var h := box.size.y * minf(1.0, r.depth(i) / 3.0 + 0.1)
			_map.draw_rect(Rect2(box.position + Vector2(0, box.size.y - h), Vector2(box.size.x, h)), Color("3f7a72"))
		_map.draw_rect(box, GOLD if i == r.at else Color("6b5a3a"), false, 2.0 if i == r.at else 1.0)
		if i == Rules.STAIR or r.what[i] == "door":   # the way home, and where the night is decided
			if i != r.at:
				Signs.draw(_map, "stair" if i == Rules.STAIR else "skull", box.get_center(), 8.0, DIM)
		elif i >= Sides.FIRST:   # what branches off is seen from its door
			if i != r.at:
				Signs.draw(_map, Sides.sign_of(r.what[i]), box.get_center(), 9.0, DIM if r.done.has(i) else GOLD)
		elif r.shows(i) and not r.seen.has(i):   # the Scout's map: what there is, before you go
			var s := _in_room(r, i)
			for n in s.size():
				Signs.draw(_map, s[n], box.get_center() + Vector2((n - (s.size() - 1) / 2.0) * 18.0, 0), 7.0, Color(BONE, 0.75))
		elif not r.shows(i):
			_map.draw_string(Gothic.strong_font(), box.position + Vector2(0, 20), "?", HORIZONTAL_ALIGNMENT_CENTER, box.size.x, Gothic.NOTE, Gothic.OFF)
		if i == _point:
			_map.draw_rect(box.grow(3), GOLD, false, 2.0)
		if r.left.has(i):   # what you left lying there will be standing
			_map.draw_circle(box.position + Vector2(36, 6), 3.5, RED)
		if r.sees_rats(i):
			for n in 4:
				_map.draw_circle(box.position + Vector2(7 + n * 9.0, 21 if n % 2 else 7), 2.0, Color("d8c8a0"))
	var here: Vector2 = spot.call(N.place.spot[r.at])
	Signs.draw(_map, "light", here, 10.0, FLAME)
	if r.sees_hunter():
		var p: Vector2 = spot.call(N.place.spot[r.w]) + (Vector2(12, 0) if r.w == r.at else Vector2.ZERO)
		_map.draw_circle(p, 7.0, Color("0b0908"))
		_map.draw_circle(p, 5.0, Color("e0402a"))
