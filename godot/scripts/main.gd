extends Node
## The Godot client: a menu to pick a save, the town's gate list, and fights drawn on the isometric field.
## Every rule comes from the web game through Bridge; this file only shows the state and sends presses.
##
## Command-line options (after --):
##   --smoke          load the day 26 bot save, fight through one room, check the state, quit (exit code 1 on failure)
##   --shot=PATH      the same, but stop mid-fight and save a screenshot to PATH (needs a real renderer, not --headless)
##   --save=PATH      start straight from a save file or code
##   --gate=N         with --smoke or --shot: the gate to enter (default 1)
##   --do=a:k;a:k     instead of a gate: press these buttons in order (tower:1, rift:1, rest;siegego)
##   --listen=SECS    stay that long after loading (and any --do) and quit: --record=FILE.wav saves what played
##   --rules=packed   with --smoke: fail unless the packed rules program (bridge/pack.js) ran, not node
##   --zoom=SIZE,X,Z  with --shot: a close look (camera height in world units, centred on X, Z), panels hidden
##   --figures=paintings  the game's paintings instead of the built bodies (the Models/Paintings button)
##   --lang=tr        play in Turkish;  --tab=PAGE  open a town page first (army, market, skills...)
##   --at=WHEN        with --shot: enter (the room as it opens), battle (default), raise (after the room is won) or town

const Arena = preload("res://scripts/arena.gd")
const Figure = preload("res://scripts/figure.gd")
const Gothic = preload("res://scripts/gothic.gd")
const SAVE_PATH := "user://lotd-save.json"
const SETTINGS_PATH := "user://settings.json"
const PAGE_SKIP := ["keys", "settings", "fold"]
const UI_ONLY := ["asort", "view", "mdet", "mtab", "renameo", "rename", "renamex", "logall", "keys", "lostv", "settings", "spell"]
const BONE := Gothic.BONE
const DIM := Gothic.DIM
const GOLD := Gothic.GOLD
const BAD := Color("d0604a")
const OK := Color("9fc47a")

var arena: Arena
var state: Dictionary = {}
var busy := false
var speed := 1.0
var opts := {}

var _ui: Control
var _top_left: Label
var _top_mid: Label
var _hero_box: VBoxContainer
var _hero_lbl: Label
var _hp: ProgressBar
var _mp: ProgressBar
var _acts_panel: PanelContainer
var _acts: HFlowContainer
var _log_panel: PanelContainer
var _log: RichTextLabel
var _sheet: PanelContainer
var _sheet_box: VBoxContainer
var _toast: Label
var _speed_btn: Button
var _sound_btn: Button
var _music_btn: Button
var _vol: HSlider
var _fig_btn: Button
var _sfx_heard := 0   # sound cues the page gave, for the smoke test
var _menu_btn: Button
var _rail_panel: PanelContainer
var _rail_box: VBoxContainer
var _sel_box: StyleBox


func _ready() -> void:
	for a in OS.get_cmdline_user_args():
		var p := a.trim_prefix("--").split("=", true, 1)
		opts[p[0]] = p[1] if p.size() > 1 else true
	arena = Arena.new()
	add_child(arena)
	arena.unit_clicked.connect(_on_unit)
	arena.world.picked.connect(func(a, k): _press(a, k))
	_build_ui()
	_load_sound()
	Bridge.failed.connect(func(m): _say(m, BAD))
	if opts.has("smoke") or opts.has("shot") or opts.has("listen"):
		_auto.call_deferred()
	elif opts.has("save"):
		_load_file(str(opts.save))
	else:
		_show_menu()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Bridge.stop()


# ======================================================================= UI scaffolding
func _build_ui() -> void:
	var shade := CanvasLayer.new()
	shade.layer = 0
	add_child(shade)
	shade.add_child(Gothic.vignette())
	var layer := CanvasLayer.new()
	layer.layer = 1
	add_child(layer)
	_ui = Control.new()
	_ui.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.theme = Gothic.theme()
	layer.add_child(_ui)

	var top := PanelContainer.new()
	top.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	top.custom_minimum_size.y = 44
	var iron := StyleBoxFlat.new()   # a dark iron band across the top
	iron.bg_color = Color("120e0b")
	iron.border_color = Color("4a3d2c")
	iron.border_width_bottom = 2
	iron.content_margin_left = 14
	iron.content_margin_right = 8
	iron.content_margin_top = 4
	iron.content_margin_bottom = 4
	top.add_theme_stylebox_override("panel", iron)
	_ui.add_child(top)
	var th := HBoxContainer.new()
	top.add_child(th)
	_top_left = Label.new()
	_top_left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	th.add_child(_top_left)
	_top_mid = Label.new()
	_top_mid.add_theme_color_override("font_color", GOLD)
	if Gothic.heading_font():
		_top_mid.add_theme_font_override("font", Gothic.heading_font())
	_top_mid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_top_mid.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	th.add_child(_top_mid)
	var right := HBoxContainer.new()
	right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right.alignment = BoxContainer.ALIGNMENT_END
	th.add_child(right)
	_sound_btn = _button("Sound", func(): _toggle_sound("sound"))
	right.add_child(_sound_btn)
	_music_btn = _button("Music", func(): _toggle_sound("music"))
	right.add_child(_music_btn)
	_vol = HSlider.new()
	_vol.min_value = 0.0
	_vol.max_value = 1.0
	_vol.step = 0.1
	_vol.custom_minimum_size = Vector2(90, 0)
	_vol.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_vol.tooltip_text = "Music volume"
	_vol.value_changed.connect(func(v): _toggle_sound("vol", v))
	right.add_child(_vol)
	_fig_btn = _button("Models", func(): _toggle_figures())
	_fig_btn.tooltip_text = "Bodies built for this window, or the game's own paintings"
	right.add_child(_fig_btn)
	_speed_btn = _button("Speed ×1", func(): _cycle_speed())
	right.add_child(_speed_btn)
	_menu_btn = _button("Menu", func(): _show_menu())
	right.add_child(_menu_btn)

	# your hero, bottom left
	var hp_panel := PanelContainer.new()
	hp_panel.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	hp_panel.position = Vector2(12, -250)
	hp_panel.custom_minimum_size = Vector2(300, 0)
	hp_panel.anchor_top = 1.0
	hp_panel.anchor_bottom = 1.0
	hp_panel.offset_top = -260
	hp_panel.offset_bottom = -150
	hp_panel.offset_left = 12
	hp_panel.offset_right = 312
	_ui.add_child(hp_panel)
	_hero_box = VBoxContainer.new()
	hp_panel.add_child(_hero_box)
	_hero_lbl = Label.new()
	_hero_box.add_child(_hero_lbl)
	_hp = _bar(Gothic.CRIMSON)
	_hero_box.add_child(_hp)
	_mp = _bar(Color("34506e"))   # mana is blue, the one exception the game allows
	_hero_box.add_child(_mp)

	# actions, bottom
	_acts_panel = PanelContainer.new()
	_acts_panel.anchor_left = 0.0
	_acts_panel.anchor_right = 1.0
	_acts_panel.anchor_top = 1.0
	_acts_panel.anchor_bottom = 1.0
	_acts_panel.offset_left = 12
	_acts_panel.offset_right = -12
	_acts_panel.offset_top = -150
	_acts_panel.offset_bottom = -12
	_ui.add_child(_acts_panel)
	var sc := ScrollContainer.new()
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_acts_panel.add_child(sc)
	_acts = HFlowContainer.new()
	_acts.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sc.add_child(_acts)

	# the log, right
	_log_panel = PanelContainer.new()
	_log_panel.anchor_left = 1.0
	_log_panel.anchor_right = 1.0
	_log_panel.anchor_top = 0.0
	_log_panel.anchor_bottom = 1.0
	_log_panel.offset_left = -400
	_log_panel.offset_right = -12
	_log_panel.offset_top = 56
	_log_panel.offset_bottom = -152
	_ui.add_child(_log_panel)
	_log = RichTextLabel.new()
	_log.bbcode_enabled = true
	_log.scroll_following = true
	_log.add_theme_font_size_override("normal_font_size", 15)
	_log_panel.add_child(_log)

	# the sheet: menus, the town, the raise and defeat screens
	_sheet = PanelContainer.new()
	# on the right, where the log is in a fight, so the field stays in view
	_sheet.anchor_left = 1.0
	_sheet.anchor_right = 1.0
	_sheet.anchor_top = 0.0
	_sheet.anchor_bottom = 1.0
	_sheet.offset_left = -600
	_sheet.offset_right = -12
	_sheet.offset_top = 56
	_sheet.offset_bottom = -12
	_ui.add_child(_sheet)
	var ss := ScrollContainer.new()
	ss.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_sheet.add_child(ss)
	_sheet_box = VBoxContainer.new()
	_sheet_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_sheet_box.add_theme_constant_override("separation", 8)
	ss.add_child(_sheet_box)

	_rail_panel = PanelContainer.new()
	_rail_panel.anchor_top = 0.0
	_rail_panel.anchor_bottom = 1.0
	_rail_panel.offset_left = 12
	_rail_panel.offset_right = 312
	_rail_panel.offset_top = 56
	_rail_panel.offset_bottom = -272
	_ui.add_child(_rail_panel)
	var rs := ScrollContainer.new()
	rs.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rail_panel.add_child(rs)
	_rail_box = VBoxContainer.new()
	_rail_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rs.add_child(_rail_box)
	_sel_box = _ui.theme.get_stylebox("hover", "Button").duplicate()   # the chosen tab wears the gold edge

	_toast = Label.new()
	_toast.anchor_left = 0.5
	_toast.anchor_right = 0.5
	_toast.offset_left = -400
	_toast.offset_right = 400
	_toast.offset_top = 52
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_toast.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ui.add_child(_toast)


func _bar(c: Color) -> ProgressBar:
	var b := ProgressBar.new()
	b.custom_minimum_size = Vector2(260, 18)
	b.show_percentage = false
	var fill := StyleBoxFlat.new()
	fill.bg_color = c
	fill.border_color = c.lightened(0.25)
	fill.border_width_top = 1
	b.add_theme_stylebox_override("fill", fill)   # the trough comes from the theme
	return b


func _button(txt: String, cb: Callable, on := true, tip := "") -> Button:
	var b := Button.new()
	b.text = txt
	b.disabled = not on
	b.tooltip_text = tip
	b.pressed.connect(cb)
	return b


func _heading(txt: String, c := GOLD, px := 22) -> Label:
	return Gothic.heading(txt, px, c)


func _para(txt: String, c := DIM) -> Label:
	var l := Label.new()
	l.text = txt
	l.add_theme_color_override("font_color", c)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


# ---------- the page's painted icons: items in their tier's colour, creatures in their own
const TIER_COL := [Color("b4ab9d"), Color("7fd35a"), Color("5fa8f0"), Color("b684ec"), Color("f2902e"), Color("f6e8b4")]   # the web game's --t0..--t5
var _pics := {}   # icon id -> Texture2D (null if it would not load)


func _fetch_pics(blocks: Array) -> void:
	var want: Array = []
	for b in blocks:
		if b.has("icon") and not _pics.has(str(b.icon.k)) and not want.has(str(b.icon.k)):
			want.append(str(b.icon.k))
	if want.is_empty():
		return
	var r := Bridge.call_cmd({"cmd": "svgs", "ids": want})
	var svgs: Array = r.data.svg if r.get("ok", false) else []
	for i in want.size():
		var tex: Texture2D = null
		if i < svgs.size() and str(svgs[i]) != "":
			var img := Image.new()
			if img.load_svg_from_string(str(svgs[i]), 1.25) == Error.OK:
				img.generate_mipmaps()
				tex = ImageTexture.create_from_image(img)
		_pics[want[i]] = tex


func _pic(ic: Dictionary) -> Texture2D:
	return _pics.get(str(ic.get("k", "")))


func _tier_col(ic: Dictionary) -> Color:
	var t := str(ic.get("tier", ""))
	return TIER_COL[int(t)] if t.is_valid_int() and int(t) < TIER_COL.size() else Color()


func _pic_frame(ic: Dictionary, px: int) -> Control:
	var frame := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.05, 0.04, 0.035, 0.85)
	var tc := _tier_col(ic)
	sb.border_color = tc.darkened(0.15) if tc != Color() else Color("3a342c")
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(2)
	frame.add_theme_stylebox_override("panel", sb)
	var tr := TextureRect.new()
	tr.texture = _pic(ic)
	tr.custom_minimum_size = Vector2(px, px)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	frame.add_child(tr)
	return frame


func _clear_sheet() -> void:
	for c in _sheet_box.get_children():
		c.queue_free()


func _say(msg: String, c := BONE) -> void:
	_toast.text = msg
	_toast.add_theme_color_override("font_color", c)
	_toast.modulate.a = 1.0
	var tw := create_tween()
	tw.tween_interval(4.0)
	tw.tween_property(_toast, "modulate:a", 0.0, 0.8)


## Sound and music: on by default here (a desktop window may play at once; the browser waits for a click), kept in
## user://settings.json with the language.
func _load_sound() -> void:
	var st := _settings()
	Sound.set_options(bool(st.get("sound", true)), bool(st.get("music", true)), float(st.get("music_vol", 0.7)))
	_vol.set_value_no_signal(Sound.music_vol)
	if bool(st.get("fullscreen", false)) and not opts.has("smoke") and not opts.has("shot"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	arena.figure_style = str(opts.get("figures", st.get("figures", "models")))
	_sound_labels()


func _toggle_figures() -> void:
	var style := "paintings" if arena.figure_style == "models" else "models"
	_save_setting("figures", style)
	arena.set_figure_style(style, state if not state.is_empty() else {"mode": "town"})
	_sound_labels()


func _toggle_sound(what: String, v = null) -> void:
	var on_s := Sound.sfx_on
	var on_m := Sound.music_on
	var vol := Sound.music_vol
	match what:
		"sound": on_s = not on_s
		"music": on_m = not on_m
		"vol":
			vol = float(v)
			on_m = vol > 0.0
	Sound.set_options(on_s, on_m, vol)
	_save_setting("sound", on_s)
	_save_setting("music", on_m)
	_save_setting("music_vol", vol)
	if on_m:
		Sound.set_music(state.get("music", {}))
	_sound_labels()


func _sound_labels() -> void:
	_sound_btn.text = T("Sound")
	_music_btn.text = T("Music")
	_fig_btn.text = T("Models") if arena.figure_style == "models" else T("Paintings")
	_sound_btn.modulate = Color.WHITE if Sound.sfx_on else Color(1, 1, 1, 0.4)
	_music_btn.modulate = Color.WHITE if Sound.music_on else Color(1, 1, 1, 0.4)


func _settings() -> Dictionary:
	if FileAccess.file_exists(SETTINGS_PATH):
		var st = JSON.parse_string(FileAccess.get_file_as_string(SETTINGS_PATH))
		if typeof(st) == TYPE_DICTIONARY:
			return st
	return {}


func _save_setting(k: String, v) -> void:
	var st := _settings()
	st[k] = v
	var f := FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(st))


func _cycle_speed() -> void:
	speed = {1.0: 2.0, 2.0: 4.0, 4.0: 1.0}[speed]
	_speed_btn.text = T("Speed") + " ×%d" % int(speed)
	_sound_labels()


# ======================================================================= the menu
func _show_menu() -> void:
	if busy:
		return
	state = {}
	arena.set_theme(-1)
	arena.sync({"mode": "town"}, false)
	_set_battle_ui(false)
	_rail_panel.visible = false
	_sheet.offset_left = -600
	_top_left.text = ""
	_top_mid.text = "Ledger of the Dead"
	_clear_sheet()
	_sheet.visible = true
	_sheet_box.add_child(_heading("Ledger of the Dead", GOLD, 34))
	_sheet_box.add_child(_para("The rules are the web game's own; this window draws them on an isometric field, with its own sound and figures. Saves are the same as the browser's: a save code or a save file from Settings works here, and the code this window makes works there.\n\nIn a fight: click a foe or press Tab to target, 1 to 9 for the first nine actions, the mouse wheel to come closer. F11: full screen."))
	if FileAccess.file_exists(SAVE_PATH):
		_sheet_box.add_child(_button("Continue", func(): _load_text(FileAccess.get_file_as_string(SAVE_PATH))))
	_sheet_box.add_child(_button("Start a new game", func(): _apply(Bridge.call_cmd({"cmd": "new_game"}))))
	var fx := Bridge.repo_root().path_join("tests/fixtures/saves")
	for d in ["day26", "day101"]:
		var p := fx.path_join(d + ".json")
		if FileAccess.file_exists(p):
			_sheet_box.add_child(_button("Load the bot's save, " + d.replace("day", "day "), func(): _load_file(p)))
	_sheet_box.add_child(_heading("Bring a save from the browser", GOLD, 18))
	var code := LineEdit.new()
	code.placeholder_text = "Paste a save code here"
	_sheet_box.add_child(code)
	_sheet_box.add_child(_button("Load the code", func(): _load_text(code.text)))
	var fd := FileDialog.new()
	fd.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	fd.access = FileDialog.ACCESS_FILESYSTEM
	fd.filters = PackedStringArray(["*.txt, *.json ; Save files"])
	fd.use_native_dialog = true
	fd.file_selected.connect(func(p): _load_file(p))
	_sheet_box.add_child(fd)
	_sheet_box.add_child(_button("Open a save file…", func(): fd.popup_centered_ratio(0.6)))


func _load_file(path: String) -> void:
	if not FileAccess.file_exists(path):
		_say("No file at " + path, BAD)
		return
	await _load_text(FileAccess.get_file_as_string(path))


func _load_text(txt: String) -> void:
	txt = txt.strip_edges()
	if txt == "":
		_say("Nothing to load.", BAD)
		return
	var st := _settings()
	if st.has("lang"):
		Bridge.call_cmd({"cmd": "lang", "v": str(st.lang)})
	var res: Dictionary
	if txt.begins_with("{"):
		res = Bridge.call_cmd({"cmd": "load_json", "save": txt})
	else:
		res = Bridge.call_cmd({"cmd": "load_code", "code": txt})
	if res.get("ok", false):
		_log.clear()
		_log_line("You open the Ledger on day %d." % int(res.state.day), "story")
	await _apply(res)


# ======================================================================= the flow
func _press(a: String, k = null) -> void:
	if busy:
		return
	await _apply(Bridge.press(a, k))


func _apply(res: Dictionary) -> void:
	if not res.get("ok", false):
		_say(str(res.get("error", "Something went wrong.")), BAD)
		if typeof(res.get("state")) != TYPE_DICTIONARY:
			return
	var prev_mode := str(state.get("mode", ""))
	var prev_room := int(state.get("run", {}).get("room", -1)) if state.has("run") else -1
	state = res.get("state", {})
	var mode := str(state.get("mode", "town"))
	var events: Array = res.get("events", [])
	for ev in events:
		if ev.get("t") == "sfx":
			_sfx_heard += 1
	Sound.set_music(state.get("music", {}))
	busy = true
	_set_acts_enabled(false)
	var gate := -1
	if state.has("run") and mode != "town":
		gate = Arena.place_theme(str(state.run.get("place", "gate")), int(state.run.di))
	var new_room := mode == "battle" and (prev_mode != "battle" or int(state.run.room) != prev_room)
	if new_room:
		arena.set_theme(gate)
		# the new room's foes rise after the old ones are gone; the log tells what happened on the way in
		for ev in events:
			if ev.t == "log":
				_log_line(ev.m, ev.c)
			elif ev.t == "sfx":
				Sound.play(str(ev.k))
		arena.sync(state)
	else:
		await arena.play(events, speed, func(ev): _log_line(ev.m, ev.c))
		arena.numbers(state.get("fx", {}))
		arena.sync(state)
		if mode == "town":
			arena.set_theme(-1)
	busy = false
	if mode == "town" and prev_mode != "town":
		_autosave()
	_draw_hud()


func _autosave() -> void:
	var res := Bridge.call_cmd({"cmd": "export"})
	if res.get("ok", false):
		var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		if f:
			f.store_string(str(res.data.save))
			f.close()


func _on_unit(key: String) -> void:
	if busy or state.get("mode") != "battle":
		return
	for f in state.get("foes", []):
		if str(f.key) == key and f.hp > 0:
			await _press("target", key)
			return


func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		arena.zoom_by(0.9 if e.button_index == MOUSE_BUTTON_WHEEL_UP else 1.1)   # the wheel brings the field closer
		return
	if e is InputEventKey and e.pressed and not e.echo and e.keycode == KEY_F11:
		var fs := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if fs else DisplayServer.WINDOW_MODE_FULLSCREEN)
		_save_setting("fullscreen", not fs)
		return
	if busy or not (e is InputEventKey) or not e.pressed or e.echo:
		return
	if state.get("mode") != "battle":
		return
	var n: int = e.keycode - KEY_1
	var btns := _acts.get_children()
	if n >= 0 and n < 9 and n < btns.size():
		var b: Button = btns[n]
		if not b.disabled:
			b.pressed.emit()
	elif e.keycode == KEY_TAB:
		var live: Array = state.get("foes", []).filter(func(f): return f.hp > 0 and f.get("reach", true))
		if live.size() > 1:
			var i: int = live.map(func(f): return str(f.key)).find(str(state.get("target", "")))
			_press("target", str(live[(i + 1) % live.size()].key))


# ======================================================================= drawing the HUD
func _log_line(m: String, c: String) -> void:
	var col: Color = {"bad": BAD, "ok": OK, "story": GOLD, "down": BAD}.get(c, BONE)
	_log.append_text("[color=#%s]%s[/color]\n" % [col.to_html(false), m.replace("[", "[lb]")])


func _set_battle_ui(on: bool) -> void:
	_acts_panel.visible = on
	_log_panel.visible = on
	_hero_box.get_parent().visible = state.has("hero")


func _set_acts_enabled(on: bool) -> void:
	for b in _acts.get_children():
		if b is Button:
			b.disabled = (not on) or bool(b.get_meta("rule_off", false))


func _draw_hud() -> void:
	var mode := str(state.get("mode", "town"))
	var h: Dictionary = state.get("hero", {})
	_top_left.text = " · ".join([T("Day %d" % state.day), T("%d of %d watches left" % [state.watches, 3]), T("%d gold" % state.gold), T("Lv %d" % state.lvl)])
	if h.size():
		_hero_lbl.text = T("Lv %d" % state.lvl) + (("  ·  " + T("Bone Ward") + " " + str(int(h.shield))) if h.shield > 0 else "")
		_hp.max_value = h.max
		_hp.value = h.hp
		_hp.tooltip_text = "HP %d / %d" % [h.hp, h.max]
		_mp.max_value = maxf(1, h.get("maxMana", 1))
		_mp.value = h.get("mana", 0)
		_hero_lbl.text += "\n%s %d / %d    %s %d / %d" % [T("HP"), h.hp, h.max, T("Mana"), h.get("mana", 0), h.get("maxMana", 0)]
	if state.has("run") and mode != "town":
		var r: Dictionary = state.run
		_top_mid.text = "%s · %s%s" % [r.gate, T("Room %d of %d" % [r.room + 1, r.rooms]), (" · " + T("Turn %d" % r.turn)) if mode == "battle" else ""]
	else:
		_top_mid.text = T("The Necropolis")
	_set_battle_ui(mode == "battle")
	_sheet.visible = mode != "battle"
	var place: bool = str(state.get("world", {}).get("scene", "")) in ["valley", "town"]
	_sheet.offset_left = -860 if mode == "town" and not place else -600
	_speed_btn.text = T("Speed") + " ×%d" % int(speed)
	_sound_labels()
	_menu_btn.text = T("Menu")
	_rail_panel.visible = mode == "town" and not place
	match mode:
		"battle":
			_draw_actions()
		"town":
			_draw_town()
		_:
			_draw_screen()


func _draw_actions() -> void:
	for c in _acts.get_children():
		c.queue_free()
	var i := 0
	for b in state.get("buttons", []):
		if b.a in UI_ONLY:
			continue
		i += 1
		var label := str(b.label)
		if i <= 9:
			label = "%d  %s" % [i, label]
		var btn := _button(label, func(): _press(str(b.a), b.k), b.on, str(b.tip))
		btn.set_meta("rule_off", not b.on)
		if b.a == "flee":
			btn.add_theme_color_override("font_color", BAD)
		_acts.add_child(btn)
	_fit_actions.call_deferred()


## The action bar grows to show every row of actions (up to four), and the hero's box and the log move up with it.
func _fit_actions() -> void:
	await get_tree().process_frame
	var rows_h := _acts.get_combined_minimum_size().y
	var h := clampf(rows_h + 44.0, 110.0, 240.0)
	_acts_panel.offset_top = -12.0 - h
	var hp: Control = _hero_box.get_parent()
	hp.offset_bottom = _acts_panel.offset_top - 2.0
	hp.offset_top = hp.offset_bottom - maxf(110.0, hp.get_combined_minimum_size().y)
	_log_panel.offset_bottom = _acts_panel.offset_top - 2.0
	arena.set_ui_bottom(h - 138.0)

func _draw_town() -> void:
	_clear_sheet()
	var bar := HFlowContainer.new()
	bar.add_child(_button(T("Copy the save code"), func():
		var r := Bridge.call_cmd({"cmd": "export"})
		if r.get("ok", false):
			DisplayServer.clipboard_set(str(r.data.code))
			_say(T("Save code copied. Paste it into the web game under Settings."), OK)))
	bar.add_child(_button("Türkçe" if state.get("lang", "en") != "tr" else "English", func(): _set_lang("en" if state.get("lang", "en") == "tr" else "tr")))
	_sheet_box.add_child(bar)
	_render_blocks(_sheet_box, state.get("page", []))
	_clear(_rail_box)
	_render_blocks(_rail_box, state.get("rail", []))


func _draw_screen() -> void:
	_clear_sheet()
	_render_blocks(_sheet_box, state.get("page", []))


var _tr_cache := {}


## The client's own words in the player's language, looked up in the web game's Turkish tables (numbers as #).
func T(s: String) -> String:
	if state.get("lang", "en") != "tr":
		return s
	if not _tr_cache.has(s):
		var r := Bridge.call_cmd({"cmd": "tr", "s": [s]})
		_tr_cache[s] = str(r.data.out[0]) if r.get("ok", false) else s
	return _tr_cache[s]


func _submit_input(id: String, v: String) -> void:
	# Enter: the page reads the field again (the Codex search shows its results); a field with a Save button next to it
	# keeps what was typed for that button
	await _apply(Bridge.call_cmd({"cmd": "type", "id": id, "value": v}))


func _set_lang(v: String) -> void:
	if busy:
		return
	_save_setting("lang", v)
	await _apply(Bridge.call_cmd({"cmd": "lang", "v": v}))


func _clear(box: Node) -> void:
	for c in box.get_children():
		c.queue_free()


## Draws a page the web game wrote, from the bridge's blocks: headings, text, rows of buttons, choices and bars.
## Any screen without its own Godot scene is still fully playable this way.
func _render_blocks(box: VBoxContainer, blocks: Array) -> void:
	_fetch_pics(blocks)
	var flow: HFlowContainer = null
	for b in blocks:
		var t := str(b.get("t", ""))
		if t != "btn":
			flow = null
		match t:
			"h":
				var lv := int(b.get("lv", 3))
				box.add_child(_heading(str(b.text), GOLD, 24 if lv <= 2 else 19))
			"p":
				if b.has("icon") and _pic(b.icon):
					# an item or a creature with its painting beside it, framed in its tier's colour
					var row := HBoxContainer.new()
					row.add_theme_constant_override("separation", 10)
					row.add_child(_pic_frame(b.icon, 44))
					var lbl := _para(str(b.text), BONE)
					lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
					lbl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
					row.add_child(lbl)
					box.add_child(row)
				else:
					box.add_child(_para(str(b.text), BONE))
			"btn":
				if b.a in PAGE_SKIP:
					continue
				var btn := _button(str(b.label), func(): _press(str(b.a), b.k), b.on, str(b.get("tip", "")))
				if b.has("icon") and _pic(b.icon):
					btn.icon = _pic(b.icon)
					btn.add_theme_constant_override("icon_max_width", 40 if str(b.label) == "" else 26)
					if str(b.label) == "":
						btn.custom_minimum_size = Vector2(54, 54)
						btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
					var tc := _tier_col(b.icon)
					if tc != Color():
						btn.add_theme_color_override("icon_normal_color", Color.WHITE)
						btn.add_theme_color_override("font_color", tc.lerp(BONE, 0.35))
				if b.get("sel", false):
					btn.add_theme_color_override("font_color", GOLD)
					btn.add_theme_stylebox_override("normal", _sel_box)
				if str(b.label).length() > 48:
					# a long button (a door, an event's choice) takes the full width and wraps
					btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
					btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
					box.add_child(btn)
					flow = null
					continue
				if flow == null:
					flow = HFlowContainer.new()
					flow.add_theme_constant_override("h_separation", 6)
					flow.add_theme_constant_override("v_separation", 6)
					box.add_child(flow)
				flow.add_child(btn)
			"sel":
				var ob := OptionButton.new()
				var opts: Array = b.get("opts", [])
				for i in opts.size():
					ob.add_item(str(opts[i].text), i)
					if opts[i].get("on", false):
						ob.select(i)
				ob.item_selected.connect(func(i): _press(str(b.a), opts[i].v))
				box.add_child(ob)
			"input":
				var le := LineEdit.new()
				le.text = str(b.get("value", ""))
				le.placeholder_text = str(b.get("ph", ""))
				if int(b.get("max", 0)) > 0:
					le.max_length = int(b.max)
				# what is typed goes to the page's own input listener, as in the browser
				le.text_changed.connect(func(v): Bridge.call_cmd({"cmd": "type", "id": str(b.id), "value": v}))
				le.text_submitted.connect(func(v): _submit_input(str(b.id), v))
				box.add_child(le)
			"bar":
				var pb := ProgressBar.new()
				pb.custom_minimum_size = Vector2(240, 8)
				pb.show_percentage = false
				pb.value = float(b.v)
				box.add_child(pb)


# ======================================================================= the smoke test and screenshots
func _auto() -> void:
	var fail := func(msg: String):
		printerr("SMOKE FAIL: " + msg)
		get_tree().quit(1)
	if not Bridge.start():
		fail.call(Bridge.last_error)
		return
	print("rules: " + Bridge.engine)
	if opts.has("rules") and (str(opts.rules) == "packed") != (Bridge.engine != "node"):
		fail.call("the rules ran in %s, not the %s ones" % [Bridge.engine, opts.rules])
		return
	var p := str(opts.get("save", Bridge.repo_root().path_join("tests/fixtures/saves/day26.json")))
	await _load_file(p)
	if state.get("mode") != "town":
		fail.call("the save did not load into the town")
		return
	await _set_lang(str(opts.get("lang", "en")))   # a test starts in a known language, whatever was chosen last
	if opts.has("tab"):
		await _press("tab", str(opts.tab))
	print("loaded day %d, %d minions" % [state.day, state.army.size()])
	Sound.set_options(true, true, 0.7)   # a test hears everything, whatever was chosen last
	Sound.set_music(state.get("music", {}))
	for kind in Sound.SFX:
		if not Sound.has_sfx(kind):
			fail.call("the %s sound was not made" % kind)
			return
	if opts.has("listen"):
		# --listen=SECONDS: stay that long (after any --do presses) and quit; with --write-movie it records the music
		for step in str(opts.get("do", "")).split(";", false):
			var ak := step.split(":", true, 1)
			await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
		var rec: AudioEffectRecord = null
		if opts.has("record"):
			rec = AudioEffectRecord.new()
			AudioServer.add_bus_effect(0, rec)
			rec.set_recording_active(true)
		await get_tree().create_timer(float(opts.listen)).timeout
		if rec:
			rec.set_recording_active(false)
			rec.get_recording().save_to_wav(str(opts.record))
		print("listened: %s, %d notes made" % [Sound.current_scene(), Sound.rendered_notes])
		get_tree().quit(0)
		return
	if opts.has("shot") and opts.get("at") == "town":
		# --do first (dawnx closes the morning report), then --tab again so the page is the one asked for
		for step in str(opts.get("do", "")).split(";", false):
			var ak := step.split(":", true, 1)
			await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
		if opts.has("tab"):
			await _press("tab", str(opts.tab))
		await _shot()
		return
	speed = 4.0
	# --do=a:k;a:k presses the page's own buttons in order (the Tower: tower:1, the Rift: rift:1, a siege: rest;siegego)
	for step in str(opts.get("do", "enter:%d" % int(opts.get("gate", 1)))).split(";"):
		var ak := step.split(":", true, 1)
		await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
	if state.get("mode") != "battle":
		fail.call("%s did not start a fight (mode %s)" % [opts.get("do", "entering the gate"), state.get("mode")])
		return
	if arena.figures.size() != 1 + state.army.size() + state.foes.size():
		fail.call("the field shows %d fighters, the rules have %d" % [arena.figures.size(), 1 + state.army.size() + state.foes.size()])
		return
	# every body plan builds, and a skeleton that falls apart stands up whole again
	var Model = preload("res://scripts/model.gd")
	var plans := {}
	for m in ["bone", "flesh", "cloth", "metal", "spirit", "stone", "wood", "glass", "chitin", "fur"]:
		for role in ["vanguard", "striker", "mender", "reaper", "hexer"]:
			var md = Model.new()
			md.build({"key": "t", "kind": "Test " + m, "role": role, "mat": [m, "#7a6a5a"], "boss": role == "hexer", "elite": role == "mender"}, Color("7a6a5a"), true)
			plans[md.plan] = true
			if md.find_children("*", "MeshInstance3D", true, false).size() < 8:
				fail.call("the %s body (%s) has hardly any parts" % [md.plan, m])
				return
			md.free()
	if plans.size() < 10:
		fail.call("only %d body plans: %s" % [plans.size(), plans.keys()])
		return
	var fig := Figure.new()
	arena.add_child(fig)
	var bones := {"key": "tf", "side": "foe", "kind": "Bones", "role": "striker", "mat": ["bone", "#cfc4a8"], "hp": 0, "max": 10}
	fig.build(bones, arena.cam.global_transform.basis)
	bones.hp = 5
	fig.refresh(bones)
	if fig.down or fig._rig == null or fig._rig.scattered():
		fail.call("a fallen skeleton did not stand up again")
		return
	fig.free()
	arena.set_figure_style("paintings", state)
	var n_paint := arena.figures.size()
	arena.set_figure_style("models", state)
	if n_paint != arena.figures.size() or n_paint != 1 + state.army.size() + state.foes.size():
		fail.call("switching to the paintings and back lost fighters")
		return
	print("fight: %s, %d foes, music %s" % [state.run.gate, state.foes.size(), Sound.current_scene()])
	if Sound.current_scene() != str(state.music.scene) or Sound.current_scene().begins_with("town"):
		fail.call("the fight plays the %s music, the page plays %s" % [Sound.current_scene(), state.music.scene])
		return
	if opts.has("shot") and opts.get("at") == "enter":
		await get_tree().create_timer(1.0).timeout
		await _shot()
		return
	if opts.has("shot") and opts.get("at", "battle") == "battle":
		speed = 1.0
		await _press("act", "strike")
		await get_tree().create_timer(1.2).timeout
		await _shot()
		return
	var turns := 0
	while state.get("mode") == "battle" and turns < 80:
		await _press("act", "strike")
		turns += 1
	print("after %d turns: %s, %d sound cues, %d notes made" % [turns, state.get("mode"), _sfx_heard, Sound.rendered_notes])
	if _sfx_heard == 0:
		fail.call("a whole fight made no sound")
		return
	if opts.has("shot"):
		await get_tree().create_timer(1.5).timeout
		await _shot()
		return
	if not (state.get("mode") in ["raise", "defeat"]):
		fail.call("the fight did not end (mode %s)" % state.get("mode"))
		return
	for k in arena.figures:
		var f: Figure = arena.figures[k]
		var u = null
		for x in [state.hero] + state.army + state.get("foes", []):
			if str(x.key) == k:
				u = x
		if u == null:
			fail.call("the field still shows %s" % k)
			return
		if (u.hp <= 0) != f.down:
			fail.call("%s stands while the rules say down, or the other way" % k)
			return
	await _press("town")
	if state.get("mode") != "town":
		fail.call("could not go home")
		return
	if not Sound.current_scene().begins_with("town"):
		fail.call("home plays the %s music" % Sound.current_scene())
		return
	# every town page draws from the web game's own page, in English and in Turkish
	var bad := RegEx.create_from_string("undefined|\\bNaN\\b|\\[object")
	for tab in ["army", "market", "skills", "gear", "lore", "codex", "vmap", "town"]:
		await _press("tab", tab)
		var blocks: Array = state.get("page", [])
		if blocks.size() < 3:
			fail.call("the %s page is empty" % tab)
			return
		var text := JSON.stringify(blocks)
		if bad.search(text):
			fail.call("the %s page shows %s" % [tab, bad.search(text).get_string()])
			return
		if _sheet_box.get_child_count() < 3:
			fail.call("the %s page drew nothing" % tab)
			return
		if tab in ["gear", "army"]:
			# the page's painted icons come through: items in their tier's frame, your dead on their buttons
			var shown := 0
			for b in blocks:
				if b.has("icon") and _pic(b.icon) != null:
					shown += 1
			if shown == 0:
				fail.call("the %s page shows no icons" % tab)
				return
		var want: String = {"vmap": "valley", "town": "town"}.get(tab, "")
		if want != "" and (not arena.world.visible or arena.world.scene != want):
			fail.call("the %s page did not draw the %s in 3D" % [tab, want])
			return
	var en_txt := JSON.stringify(state.page)
	await _set_lang("tr")
	if JSON.stringify(state.page) == en_txt or not T("Day 1").begins_with("Gün"):
		fail.call("Turkish did not apply")
		return
	await _set_lang("en")
	print("pages OK")
	print("SMOKE OK")
	get_tree().quit(0)


func _shot() -> void:
	if opts.has("scroll"):
		# --scroll=PX: the page scrolled down that far
		await get_tree().process_frame
		var sc: ScrollContainer = _sheet_box.get_parent()
		sc.scroll_vertical = int(opts.scroll)
	if opts.has("zoom"):
		# --zoom=SIZE[,X,Z]: a close look (the camera's height in world units, centred on X, Z), with the panels hidden
		var z := str(opts.zoom).split(",")
		arena.set_view(float(z[0]), Vector2.ZERO)
		if z.size() >= 3:
			arena.cam.position += Vector3(float(z[1]), 0, float(z[2]))
		_ui.visible = false
	await get_tree().create_timer(0.8).timeout
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	img.save_png(str(opts.shot))
	print("screenshot: " + str(opts.shot))
	get_tree().quit(0)
