extends Node
## The Godot client: a menu to pick a save, the town's gate list, and fights drawn on the isometric field.
## Every rule comes from the GDScript rules (res://game) through Bridge; this file only shows the state and sends presses.
##
## Command-line options (after --):
##   --smoke          load the day 26 bot save, fight through one room, check the state, quit (exit code 1 on failure)
##   --shot=PATH      the same, but stop mid-fight and save a screenshot to PATH (needs a real renderer, not --headless)
##   --save=PATH      start straight from a save file or code
##   --gate=N         with --smoke or --shot: the gate to enter (default 1)
##   --walk=ID[,S]    with --at=town --tab=vmap: the band walks to the valley place ID; shot S seconds in
##   --dress=N        with --shot: the room laid and dressed as room N of its gate (each N another look)
##   --stay=SECS      with --at=town: watch the town or the valley live that long before the shot (R112)
##   --do=a:k;a:k     instead of a gate: press these buttons in order (tower:1, rift:1, rest;siegego)
##   --listen=SECS    stay that long after loading (and any --do) and quit: --record=FILE.wav saves what played
##   --zoom=SIZE,X,Z  with --shot: a close look (camera height in world units, centred on X, Z), panels hidden
##   --turn=YAW[,TILT] with --shot: the camera turned that many degrees, as with the right mouse button
##   --figures=paintings  the game's paintings instead of the built bodies (the Models/Paintings button)
##   --lang=tr        play in Turkish;  --tab=PAGE  open a town page first (army, market, skills...)
##   --at=WHEN        with --shot: enter (the room as it opens), battle (default), raise (after the room is won) or town
##   --hunt=N         press N random buttons that the client really drew (pages, native screens, the fight bar, the
##                    rail), checking each screen for broken words and anything drawn wider than its panel;
##                    --seed=S picks the presses, --shot=PATH saves a picture of the first wide page. Exit code 1 on broken words; widths are reported as HUNT WIDE lines
##   --log=PATH       write every command sent to the rules, one JSON line each (feed it to dev/split.gd or dev/profile.py)
##   --fxdemo[=SECS]  with --shot --at=enter: play each kind of blow, ward, heal and death on the fighters there and
##                    shoot SECS (default 0.3) after they start (R83)
##   --animdemo[=BEAT]  with --shot --at=enter: a staged exchange (blows both ways, a spell, an arrow, a death and
##                    a rising) at that beat (default 0.3, the game's beat at speed 1), then quit; record it with
##                    Godot's --write-movie for a clip of the fighters' animations
##   --options[=TAB]  with --shot: the Options panel open (R87), on that tab (Game, Display, Graphics, Sound, Controls)
##   --actcard=N      with --shot --at=enter: the card of the fight bar's Nth tile open, as if hovered (R90)
##   --tray=GROUP     with --shot --at=enter: the tray of a folded group open (ma the elders, cmd the orders, pot the
##                    potions); --log_open: the fight's log on (R115)
##   --wx=KIND[,SEASON]  show that weather (rain, storm, bloodrain, snow, fog, heat, clear) and season (thaw, sun,
##                    harvest, dark) whatever the day's is (R88)
##   --late           draw big pages in steps as a player sees them (R86), even in a hunt, smoke or shot
##   --at=menu --warmup[=card]  the title while the rules compile behind it (=card: New game pressed at once, its
##                    loading card shown); --wait=SECS when to shoot (R100)
##   --gfx=LEVEL      draw at low, medium or high (tests and shots draw at high otherwise); --perf prints the level (R100)
##   --pack=A,B       with --shot --at=night --own=SAVE: what goes down with you (game/game_pack.gd)
##   --pick=A,B       the same, but the page to choose who goes, with these things taken up
##   --sides=A,B,C    with --shot --at=night: these side rooms for certain (scripts/night_sides.gd)
##   --rival          with --shot --at=night --own=SAVE: a night on which the rival is in the gate too
##   --night=N        with --smoke: N trial nights through the buttons on the screen; --shot --at=night --steps=W1,C1: a picture of one
##   --turns          every fighter has its turn, whatever Options says; --turns=off: the old fights
##   --pad            with --smoke: the title, every page, a fight, the maps and nights played by controller events alone
##   --padbrand=ps    whose signs its buttons wear (xbox, ps, nin), whatever is plugged in
##   --padshot=B,B    with --shot: these controller buttons pressed first (A B X Y LB RB LT RT L R U D START BACK, WAIT)
##   --keys           with --smoke, in town: every home and page opened by its key, and each reopening as it was left

const Arena = preload("res://scripts/arena.gd")
const Figure = preload("res://scripts/figure.gd")
const Gothic = preload("res://scripts/gothic.gd")
const PageView = preload("res://scripts/page.gd")
const Hud = preload("res://scripts/hud.gd")
const Vfx = preload("res://scripts/vfx.gd")
const ModelS = preload("res://scripts/model.gd")
const SoundS = preload("res://scripts/sound.gd")
const PicsS = preload("res://scripts/pics.gd")
const GuideS = preload("res://scripts/guide.gd")
const NightS = preload("res://scripts/night.gd")
const TurnsS = preload("res://scripts/turns_hud.gd")   # R116: the fight in which every fighter has its turn
const NightPick = preload("res://scripts/night_pick.gd")
const EndingS = preload("res://scripts/ending.gd")
const TaleS = preload("res://scripts/tale.gd")
const PadS = preload("res://scripts/pad.gd")   # the controller
const Saves = preload("res://scripts/saves.gd")   # C1: the save files on disk
const Report = preload("res://scripts/report.gd")   # "Report a problem"
const SETTINGS_PATH := "user://settings.json"
const UI_ONLY := ["asort", "view", "mdet", "mtab", "renameo", "rename", "renamex", "keys", "lostv", "settings", "spell"]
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
var _chips: Control   # R67: day, watches and gold as signs
var _plate: Control   # R67: the hero's plate
var _top_mid: Label
var _hero_box: VBoxContainer
var _acts_panel: PanelContainer
var _acts: HFlowContainer
var _hot := {}   # the bar's buttons by key: "1" to "9", "Q", "R"...
var _log_panel: PanelContainer
var _log: RichTextLabel
# R115: the fight's own layout: no top band and no side panels, only signs over the field
var _top: PanelContainer
var _top_right: HBoxContainer
var _pips: Control   # the rooms of the place, at the top
var _corner: HBoxContainer   # log, speed and options as three small signs
var _vitals: Control   # health and mana over the tiles
var _tell: Label   # the one line of news that matters, fading by itself
var _tell_tw: Tween
var _trays := {}   # group -> its tray of tiles, open or not
var _tray_open := ""
var _powers := {}   # fighter key -> the tile of its power, while it can be used
var _sheet: PanelContainer
var _sheet_box: VBoxContainer
var _toast: Label
var _speed_btn: Button
var _opts_btn: Button   # R87: sound, display and game choices live on the Options panel
var _sfx_heard := 0   # sound cues the page gave, for the smoke test
var _rail_panel: PanelContainer
var _rail_box: VBoxContainer
var _sel_box: StyleBox
var _page
var _veil: ColorRect
var _veil_tw: Tween
var _banner: Label
var _banner_tw: Tween
var _pad: PadS
var _turns: TurnsS
var _check: RefCounted   # dev: what plays the controller in a test
var _guide   # R105: the first hour's card and pointer (scripts/guide.gd)


func _ready() -> void:
	for a in OS.get_cmdline_user_args():
		var p := a.trim_prefix("--").split("=", true, 1)
		opts[p[0]] = p[1] if p.size() > 1 else true
	get_tree().set_auto_accept_quit(false)   # closing the window goes through _leave, which frees what it kept
	arena = Arena.new()
	arena.word = T
	add_child(arena)
	arena.unit_clicked.connect(_on_unit)
	arena.inspect.connect(_inspect)
	arena.inspect.connect(func(k, on): _turns.over(k, on))
	arena.world.picked.connect(func(a, k): _press("sguard" if state.get("mode") == "siege" else a, k))   # on a siege night a building pressed is the one you guard
	_build_ui()
	_pad = PadS.new(self)
	add_child(_pad)
	_load_sound()
	Bridge.failed.connect(func(m): _say(m, BAD))
	Bridge.rules_ready.connect(_want_turns)
	if not _test_run():
		Bridge.notes_path = "user://lotd-notes.json"
		print("Ledger of the Dead %s, %s, %s" % [Report.version(), Time.get_datetime_string_from_system(false, true), RenderingServer.get_video_adapter_name()])
	Gfx.stepped_down.connect(func(lv): _say(T("The game ran slowly, so the graphics were lowered.") + " " + T("Quality") + ": " + T(lv.capitalize()), GOLD))
	if opts.has("times"):   # --times: how long launching, loading and each screen take (dev)
		_times.call_deferred()
	elif opts.has("shot") and opts.get("at") == "menu":   # R84: a picture of the title screen
		if opts.has("warmup"):   # R100: --warmup: the rules compile behind it; =card: New game pressed at once
			Bridge.preload_rules()
		_show_menu()
		if str(opts.get("warmup")) == "card":
			_new_game()
		await get_tree().create_timer(float(opts.get("wait", 1.0))).timeout
		await _shot()
	elif opts.has("shot") and opts.get("at") == "night":
		Bridge.start()
		await _night_play(str(opts.get("steps", "")).split(",", false))
		await get_tree().create_timer(float(opts.get("wait", 1.5))).timeout
		await _shot()
	elif opts.has("shot") and opts.get("at") == "ending":
		Bridge.start()
		EndingS.Place.rush = 8.0
		await _ending_case(str(opts.get("page", "")), int(opts.get("beat", 0)))
		await get_tree().create_timer(float(opts.get("wait", 2.5))).timeout
		await _shot()
	elif opts.has("shot") and opts.get("at") == "tale":
		Bridge.start()
		EndingS.Place.rush = 8.0
		await _tale_case(str(opts.get("scene", "open")), int(opts.get("beat", 0)), str(opts.get("how", "won")))
		await get_tree().create_timer(float(opts.get("wait", 2.5))).timeout
		await _shot()
	elif opts.has("smoke") and opts.has("tale"):
		_tale_smoke.call_deferred()
	elif opts.has("smoke") and opts.has("night"):
		_night_smoke.call_deferred()
	elif opts.has("smoke") and opts.has("pad"):
		_check = load("res://dev/padcheck.gd").new()
		_check.run.call_deferred(self)
	elif opts.has("smoke") and opts.has("ending"):
		_ending_smoke.call_deferred()
	elif opts.has("smoke") or opts.has("shot") or opts.has("listen") or opts.has("hunt"):
		_auto.call_deferred()
	elif opts.has("save"):
		_load_file(str(opts.save))
	else:
		Bridge.preload_rules()
		_show_menu()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_leave()


## Quits. R100: a release build (the .exe) crashed in the engine's own clean-up at exit once the rules were compiled
## (a double free while the rules' scripts are freed; the editor and debug builds are fine), so a release build leaves
## without that clean-up. Nothing is lost: saves and settings are written to disk as they happen.
func _leave(code := 0) -> void:
	if _night != null and _night.real.is_empty():
		_night_end()   # a trial left halfway is in the play log, too
	_save_now()
	Bridge.keep_notes(true)
	var rules := Bridge.ready_ok or Bridge._bg
	Bridge.stop()
	if rules and OS.has_feature("template") and not OS.is_debug_build():
		OS.kill(OS.get_process_id())
	_free_kept()
	await get_tree().process_frame   # what was queued for freeing goes now, not as "leaked at exit" warnings
	get_tree().quit(code)


## The controls and bodies kept off the page for later (blocks of pages seen earlier, pooled boxes and cards, the
## Gear page's figure): nothing frees them at exit unless we do, and each one left is a leak warning in the output.
func _free_kept() -> void:
	var kept: Array = _shelf.values() + [_hero_fig]
	if _page != null:
		kept += _page.kept()
	for c in kept:
		if is_instance_valid(c) and c is Node and c.get_parent() == null and not c.is_queued_for_deletion():
			c.queue_free()
	_shelf.clear()
	Sound.release()
	J.release()


# ======================================================================= UI scaffolding
func _build_ui() -> void:
	var shade := CanvasLayer.new()
	shade.layer = 0
	add_child(shade)
	shade.add_child(Gothic.vignette())
	_veil = ColorRect.new()   # R66: the arena goes dark between rooms (under the panels, over the 3D)
	_veil.color = Color(0, 0, 0, 0)
	_veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	_veil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shade.add_child(_veil)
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
	iron.border_color = Gothic.GOLD.darkened(0.55)   # A5: an old-gold seam under the band
	iron.border_width_bottom = 2
	iron.shadow_color = Color(0, 0, 0, 0.55)
	iron.shadow_size = 6
	iron.content_margin_left = 14
	iron.content_margin_right = 8
	iron.content_margin_top = 4
	iron.content_margin_bottom = 4
	top.add_theme_stylebox_override("panel", iron)
	_ui.add_child(top)
	_top = top
	var th := HBoxContainer.new()
	top.add_child(th)
	_top_left = Label.new()   # the title screen's empty corner
	_top_left.visible = false
	th.add_child(_top_left)
	_chips = Hud.top_chips()
	_chips.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	th.add_child(_chips)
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
	_top_right = right
	_opts_btn = _button("Options", func(): _show_options())
	_opts_btn.tooltip_text = "Sound, display, language and keys (Esc)"
	right.add_child(_opts_btn)
	_speed_btn = _button("Speed ×1", func(): _cycle_speed())
	right.add_child(_speed_btn)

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
	_plate = Hud.hero_plate()
	_hero_box.add_child(_plate)

	# the fight: the action tiles in the middle at the foot, health and mana over them
	_acts_panel = PanelContainer.new()
	_acts_panel.anchor_left = 0.5
	_acts_panel.anchor_right = 0.5
	_acts_panel.anchor_top = 1.0
	_acts_panel.anchor_bottom = 1.0
	_acts_panel.offset_bottom = -10
	var shelf := StyleBoxFlat.new()
	shelf.bg_color = Color(0.03, 0.025, 0.02, 0.62)
	shelf.set_corner_radius_all(8)
	shelf.set_content_margin_all(ACTS_PAD)
	_acts_panel.add_theme_stylebox_override("panel", shelf)
	_ui.add_child(_acts_panel)
	_acts = HFlowContainer.new()
	_acts.alignment = FlowContainer.ALIGNMENT_CENTER
	_acts.add_theme_constant_override("h_separation", ACTS_GAP)
	_acts.add_theme_constant_override("v_separation", 4)
	_acts_panel.add_child(_acts)
	_vitals = Hud.hero_plate(true)
	_vitals.anchor_left = 0.5
	_vitals.anchor_right = 0.5
	_vitals.anchor_top = 1.0
	_vitals.anchor_bottom = 1.0
	_ui.add_child(_vitals)
	_pips = Hud.room_pips()
	_pips.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_pips.offset_left = -170
	_pips.offset_right = 170
	_pips.offset_top = 8
	_pips.offset_bottom = 42
	_ui.add_child(_pips)
	_corner = HBoxContainer.new()
	_corner.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	_corner.offset_left = -130
	_corner.offset_right = -12
	_corner.offset_top = 10
	_corner.alignment = BoxContainer.ALIGNMENT_END
	_corner.add_theme_constant_override("separation", 6)
	_ui.add_child(_corner)
	for k in ["log", "speed", "opts"]:
		var cb := _button("", {"log": func(): _toggle_log(), "speed": func(): _cycle_speed(), "opts": func(): _show_options()}[k])
		cb.custom_minimum_size = Vector2(36, 36)
		cb.focus_mode = Control.FOCUS_NONE
		cb.set_meta("sign", k)
		cb.draw.connect(func(): Hud.corner_sign(cb, k, int(speed), k == "log" and arena.log_open))
		_corner.add_child(cb)
	_tell = Label.new()
	_tell.anchor_left = 0.5
	_tell.anchor_right = 0.5
	_tell.offset_left = -360
	_tell.offset_right = 360
	_tell.offset_top = 84   # clear of the rooms and the "N more next turn" under them
	_tell.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_tell.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tell.add_theme_constant_override("outline_size", 6)
	var plate := StyleBoxFlat.new()   # its own dark ground: a gate's stones can be as bright as the words
	plate.bg_color = Color(0.03, 0.025, 0.03, 0.8)
	plate.set_corner_radius_all(6)
	plate.set_content_margin_all(8)
	plate.content_margin_left = 18
	plate.content_margin_right = 18
	_tell.add_theme_stylebox_override("normal", plate)
	_tell.modulate.a = 0.0
	_tell.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_tell)

	# the log, right
	_log_panel = PanelContainer.new()
	_log_panel.anchor_left = 1.0
	_log_panel.anchor_right = 1.0
	_log_panel.anchor_top = 0.0
	_log_panel.anchor_bottom = 1.0
	_log_panel.offset_left = -352
	_log_panel.offset_right = -12
	_log_panel.offset_top = 56
	_log_panel.offset_bottom = -160
	_ui.add_child(_log_panel)
	_log = RichTextLabel.new()
	_log.bbcode_enabled = true
	_log.scroll_following = true
	_log.add_theme_font_size_override("normal_font_size", Gothic.TEXT)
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
	_page = PageView.new(self)
	_sel_box = _ui.theme.get_stylebox("hover", "Button").duplicate()   # the chosen tab wears the gold edge

	_turns = TurnsS.new(self)
	_ui.add_child(_turns)
	_toast = Label.new()
	_toast.anchor_left = 0.5
	_toast.anchor_right = 0.5
	_toast.offset_left = -400
	_toast.offset_right = 400
	_toast.offset_top = 52
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_toast.z_index = 20   # over the pages and the guide's card, on a dark box: what it says is read wherever it falls
	_toast.modulate.a = 0.0
	var tbox := StyleBoxFlat.new()
	tbox.bg_color = Color(0.05, 0.04, 0.035, 0.94)
	tbox.border_color = GOLD.darkened(0.45)
	tbox.set_border_width_all(1)
	tbox.set_content_margin_all(8)
	tbox.content_margin_left = 16
	tbox.content_margin_right = 16
	_toast.add_theme_stylebox_override("normal", tbox)
	_ui.add_child(_toast)
	_guide = GuideS.new(self)
	_ui.add_child(_guide)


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
	b.text = Gothic.thousands(txt, str(state.get("lang", "en")) == "tr")
	b.disabled = not on
	b.tooltip_text = Gothic.wrap_tip(tip)
	b.pressed.connect(cb)
	return b


## R105: a control wears the press it makes ("a:k"), so the guide can point at it (scripts/guide.gd).
func tag_ak(c: Control, a, k) -> void:
	c.set_meta("ak", "%s:%s" % [str(a), "" if k == null else str(k)])


func _heading(txt: String, c := GOLD, px := Gothic.HEAD) -> Label:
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


func _fetch_ids(ids: Array) -> void:
	var want: Array = []
	for id in ids:
		if not _pics.has(str(id)) and not want.has(str(id)):
			want.append(str(id))
	if want.is_empty():
		return
	var r := Bridge.call_cmd({"cmd": "svgs", "ids": want})
	var svgs: Array = r.data.svg if r.get("ok", false) else []
	for i in want.size():
		_pics[want[i]] = PicsS.texture(str(svgs[i]), 128 if str(svgs[i]).contains("data-pic") else 80) if i < svgs.size() else null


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
	var tex := TextureRect.new()
	tex.texture = _pic(ic)
	tex.custom_minimum_size = Vector2(px, px)
	tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	frame.add_child(tex)
	return frame


func _clear_sheet(keep := false) -> void:
	_clear(_sheet_box, keep)


var _say_tw: Tween

func _say(msg: String, c := BONE) -> void:
	_toast.autowrap_mode = TextServer.AUTOWRAP_OFF   # the box is as wide as its words, up to 900
	_toast.text = msg
	var w := minf(900.0, _toast.get_minimum_size().x)
	if w == 900.0:
		_toast.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_toast.offset_left = -w / 2.0
	_toast.offset_right = w / 2.0
	_toast.offset_top = 52.0 if not _turns.on() else _turns.under()   # under the round's faces
	_toast.size.y = 0.0
	if _say_tw:
		_say_tw.kill()   # the last message's fade must not take this one away early
	_toast.add_theme_color_override("font_color", c)
	_toast.modulate.a = 1.0
	_say_tw = create_tween()
	_say_tw.tween_interval(4.0)
	_say_tw.tween_property(_toast, "modulate:a", 0.0, 0.8)


## The message on show moves to the button it is about: beside it, else over it, or under it at the top of the screen.
func _say_at(c: Control) -> void:
	if c == null:
		return
	var r := c.get_global_rect()
	var room := _ui.get_viewport_rect().size
	if r.position.x - _toast.size.x > 16.0:
		_toast.global_position = Vector2(r.position.x - _toast.size.x - 8.0, clampf(r.get_center().y - _toast.size.y / 2.0, 56.0, room.y - _toast.size.y - 8.0))
		return
	var x := clampf(r.get_center().x, _toast.size.x / 2.0 + 8.0, room.x - _toast.size.x / 2.0 - 8.0)
	_toast.global_position = Vector2(x - _toast.size.x / 2.0, r.position.y - _toast.size.y - 6.0 if r.position.y - _toast.size.y > 60.0 else r.end.y + 6.0)


var _last_ak := ""

func _pressed_btn() -> Control:   # the button of the last press, while it is on show
	for b in _ui.find_children("*", "Button", true, false):
		if str(b.get_meta("ak", "")) == _last_ak and b.is_visible_in_tree():
			return b
	return null


## Sound and music: on by default here (a desktop window may play at once; the browser waits for a click), kept in
## user://settings.json with the language.
## Text is shaped in the game's language, never the computer's: Godot shapes a Control's text in the OS locale when
## its language is empty, and Cinzel's Turkish forms then draw every "i" as a dotted capital (NECROPOLİS) even in
## English. "en" draws plain I; "tr" keeps the dotted İ that Turkish words need.
func _sync_locale(lang: String) -> void:
	var loc := "tr" if lang == "tr" else "en"
	Gothic.tr_nums = lang == "tr"
	if TranslationServer.get_locale() != loc:
		TranslationServer.set_locale(loc)


func _load_sound() -> void:
	var st := _settings()
	_menu_lang = str(opts.get("lang", st.get("lang", "en")))
	_sync_locale(_menu_lang)
	Sound.set_options(bool(st.get("sound", true)), bool(st.get("music", true)), float(st.get("music_vol", 0.7)))
	Sound.set_levels(float(st.get("master_vol", 1.0)), float(st.get("sfx_vol", 1.0)))
	Sound.set_amb_vol(float(st.get("amb_vol", 0.7)))
	Figure.names_on = bool(st.get("names", false))
	arena.log_open = bool(st.get("fight_log", false)) or opts.has("log_open")
	Arena.shake_amt = float(st.get("shake", 1.0))   # R101: how much the view answers a blow
	Arena.hitstop_on = bool(st.get("hitstop", true))
	arena.feel = not (opts.has("smoke") or opts.has("hunt"))
	if not opts.has("smoke") and not opts.has("shot") and not opts.has("hunt"):
		get_window().content_scale_factor = float(st.get("ui_scale", 1.0))
	if bool(st.get("fullscreen", false)) and not opts.has("smoke") and not opts.has("shot") and not opts.has("hunt"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	if not _test_run():
		speed = clampf(float(st.get("speed", 1.0)), 1.0, 4.0)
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
	_opts_btn.text = T("Options")
	_opts_btn.tooltip_text = T("Sound, display, language and keys (Esc)")


func _settings() -> Dictionary:
	if FileAccess.file_exists(SETTINGS_PATH):
		var st = JSON.parse_string(FileAccess.get_file_as_string(SETTINGS_PATH))
		if typeof(st) == TYPE_DICTIONARY:
			return st
	return {}


func _save_setting(k: String, v) -> void:
	if _test_run():   # C4: a test run once wrote its own choices into the player's settings
		return
	var st := _settings()
	st[k] = v
	Saves.put(SETTINGS_PATH, JSON.stringify(st))


func _cycle_speed() -> void:
	_set_speed({1.0: 2.0, 2.0: 4.0}.get(speed, 1.0))


func _set_speed(v: float) -> void:
	speed = v
	_save_setting("speed", v)
	_speed_btn.text = T("Speed") + " ×%d" % int(speed)
	_sound_labels()
	for b in _corner.get_children():
		b.queue_redraw()


# ======================================================================= R87: Options
## Sound, display and game choices on one panel over the game, opened by the Options button or Esc; each choice is
## kept in user://settings.json at once. Clicking outside the panel or Esc closes it. The choices sit under seven tabs;
## the panel opens on the tab last looked at.
var _opts_layer: Control
var _opts_tab := "Game"
const OPTS_TABS := ["Game", "Saves", "Display", "Graphics", "Sound", "Controls", "Credits"]
const GFX_ROWS := {"shadows": "Shadows", "lights": "Lights at once", "scale": "3D resolution", "effects": "Effects and scenery",
		"glow": "Glow", "msaa": "Smooth edges"}

## What a controller's buttons do, for the Options panel's Controls.
const PAD_KEYS := [[["PAD", "LS"], "Move to the next button, foe or place"], [["A"], "Press it"], [["RS"], "Turn the view, scroll the page"], [["B"], "Back, or close the guide's card"],
	[["X"], "The page's main button; Strike in a fight"], [["Y"], "Raise the dead; Soul Siphon; cover the lantern"], [["LB", "RB"], "The ten pages; next target in a fight"], [["LT", "RT"], "The parts of a page; nearer and further in a fight"],
	[["LS"], "Pressed: bring the field closer"], [["RS"], "Pressed: turn the view back"], [["BACK"], "Look: choose signs that only explain"], [["START"], "Options"]]
## Who made the music, sounds, fonts and engine: some of their licences ask to be named in the game (audio/CREDITS.md has every file).
const CREDITS := [["Crow Shade", "Music: Moonlight, Echoes at Dusk, Something's Wrong. Volume evened out by us.", " CC BY 4.0: creativecommons.org/licenses/by/4.0"],
	["Pablo Alegria - Music Producer", "Music: the gates, the bosses, the town in terror, victory and defeat"], ["RyanAvx", "Music: the Sunken Crypt and the Hollow Cathedral"],
	["CAPTNPHANTOM", "Music: the Tower and the Rift"],
	["Sound effects", "StarNinjas, rubberduck, thimras, PagDev, gmason, Kenney, qubodup, looneybits, themightyglider, supergamez2014, Zane Little Music, congusbongus, stumpystrust, JaggedStone, artisticdude, Someoneman, ArcadeParty, Luke.RUSTLTD, WuxiaScrub, PWL, kindland, Kresiek The Furry, Wolfgang_, OwlishMedia"],
	["Fonts", "", "Cinzel, EB Garamond: SIL Open Font License 1.1"], ["Engine", "", "Godot Engine, MIT: godotengine.org"]]
var _cr_full := false   # Credits shows the licences' own words
var _ctl_pad := false   # the controller's list is shown, not the keys

func _show_options(again := false) -> void:
	if not again:
		_ctl_pad = PadS.on
		if _opts_tab == "Report":
			_opts_tab = "Game"
		if _opts_layer == null and Engine.get_process_frames() > _opts_shut + 1 and DisplayServer.get_name() != "headless":
			_report_pic = get_viewport().get_texture().get_image()   # the frame on screen, before this panel is on it
			_report_fps = Engine.get_frames_per_second()
	if _opts_layer and is_instance_valid(_opts_layer):
		_close_options()
		if not again:
			return
	_opts_layer = Control.new()
	_opts_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ui.add_child(_opts_layer)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.66)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			_close_options())
	_opts_layer.add_child(dim)
	var mid := CenterContainer.new()
	mid.set_anchors_preset(Control.PRESET_FULL_RECT)
	mid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_opts_layer.add_child(mid)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(900, 0)
	mid.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 6)
	panel.add_child(col)
	var head := HBoxContainer.new()
	var title := _heading(T("Options"), GOLD, Gothic.TITLE)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(title)
	if not state.is_empty():   # the way back to the title, only from inside a game
		var to_title := _button(T("Main menu"), func(): _leave_to_menu())
		to_title.tooltip_text = Gothic.wrap_tip(T("Saves your game and goes back to the title screen." if state.get("mode") == "town"
				else "Goes back to the title screen. Continue starts from your last time in town, not from this fight."))
		if _night:
			to_title.tooltip_text = Gothic.wrap_tip(T("Goes back to the title screen. This night is not kept." if _night.real.is_empty() else "Goes back to the title screen. Continue takes the night up where you are."))
		to_title.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		head.add_child(to_title)
	var close := _button(T("Close"), func(): _close_options())
	close.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.add_child(close)
	col.add_child(head)
	var tab_row := HBoxContainer.new()
	tab_row.add_theme_constant_override("separation", 6)
	col.add_child(tab_row)
	var body := MarginContainer.new()   # every tab's page, one shown: the panel keeps one size whichever it is
	body.add_theme_constant_override("margin_top", 14)
	body.custom_minimum_size.y = 430
	col.add_child(body)
	var pages := {}
	var tabs := {}
	var show_tab := func(k: String) -> void:
		_opts_tab = k
		for t in pages:
			pages[t].visible = t == k
		for t in tabs:
			tabs[t].add_theme_color_override("font_color", GOLD if t == k else DIM)
			if t == k:
				tabs[t].add_theme_stylebox_override("normal", _sel_box)
			else:
				tabs[t].remove_theme_stylebox_override("normal")
	for t in OPTS_TABS:
		var g := GridContainer.new()
		g.columns = 2
		g.add_theme_constant_override("h_separation", 22)
		g.add_theme_constant_override("v_separation", 10)
		g.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		body.add_child(g)
		pages[t] = g
		var tb := _button(T(t), func(): show_tab.call(t))
		tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tb.custom_minimum_size.y = 44
		tb.add_theme_font_size_override("font_size", Gothic.NAME)
		if Gothic.heading_font():
			tb.add_theme_font_override("font", Gothic.heading_font())
		tb.set_meta("padtab", true)   # a controller's shoulders go through them
		tab_row.add_child(tb)
		tabs[t] = tb
	pages["Report"] = VBoxContainer.new()
	body.add_child(pages["Report"])
	_opt_report(pages["Report"])
	show_tab.call(_opts_tab)

	var row := func(tab: String, txt: String, c: Control) -> Label:
		var l := Label.new()
		l.text = txt
		l.custom_minimum_size.x = 300
		l.add_theme_color_override("font_color", BONE)
		l.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		pages[tab].add_child(l)
		if not c is Button:
			c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		pages[tab].add_child(c)
		return l

	# --- Game
	var in_game := not state.is_empty()
	row.call("Game", T("Language"), _opt_seg([["English", "en"], ["Türkçe", "tr"]], str(state.get("lang", _settings().get("lang", "en"))), func(v):
		if in_game:
			await _set_lang(v)
			_close_options()
			_show_options()
		else:
			_save_setting("lang", v)
			_menu_lang = v
			_sync_locale(v)
			_close_options()
			_title_screen()
			_show_options()))
	row.call("Game", T("Fight speed"), _opt_seg([["×1", 1.0], ["×2", 2.0], ["×4", 4.0]], speed, func(v): _set_speed(v)))
	row.call("Game", T("Screen shake"), _opt_seg([[T("Off"), 0.0], [T("Soft"), 0.5], [T("Full"), 1.0]], Arena.shake_amt, func(v):   # R101
		Arena.shake_amt = v
		_save_setting("shake", v)))
	row.call("Game", T("Hit pause"), _opt_seg([[T("Off"), false], [T("On"), true]], Arena.hitstop_on, func(v):
		Arena.hitstop_on = v
		_save_setting("hitstop", v)))
	# R116: heard when the next fight begins (_want_turns), so never in the middle of one, nor halfway through a run
	var turns := _opt_seg([[T("Off"), false], [T("On"), true]], Hud.turns_wanted(_settings()), func(v):
		_save_setting("turns", v)
		if Bridge.ready_ok: _want_turns())
	for b in turns.find_children("*", "Button", true, false):
		b.disabled = in_game and state.get("mode") != "town"
	row.call("Game", T("Every fighter has its turn"), turns)
	var where := _para(T("From the next fight on, everywhere but in the Bone Pit."))
	where.add_theme_font_size_override("font_size", 14)
	pages["Game"].add_child(Control.new())
	pages["Game"].add_child(where)
	var kept := in_game and (_night == null or not _night.real.is_empty())   # a trial night has no save to keep them in
	# R105: the guide's tips (kept in the save, so the rules turn them on and off) and its fresh start
	var g_on: bool = bool(state.get("guide", {}).get("on", true)) if state.get("guide") is Dictionary else true
	var seg := _opt_seg([[T("Off"), false], [T("On"), true]], g_on, func(v):
		if kept:
			await _press("tipson" if v else "tipsoff")
			_show_options(true))
	for b in seg.find_children("*", "Button", true, false):
		b.disabled = not kept
	row.call("Game", T("Tips and the guide"), seg)
	var again_b := _button(T("Start the guide again"), func():
		_close_options()
		_press("gagain"))
	again_b.disabled = not kept
	again_b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	row.call("Game", T("Guide"), again_b)
	var dawn := _opt_seg([[T("Open each dawn"), "open"], [T("Button only"), "btn"], [T("Off"), "off"]], str(state.get("dawn_mode", "open")), func(v):
		if kept:
			await _press("view", "dawn|" + str(v))
			_show_options(true))
	for b in dawn.find_children("*", "Button", true, false):
		b.disabled = not kept
	row.call("Game", T("Dawn page"), dawn)

	# --- Saves
	pages["Saves"].columns = 1
	_opt_saves(pages["Saves"], in_game)

	# --- Display
	var fs := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	row.call("Display", T("Full screen") + "  (F11)", _opt_seg([[T("Off"), false], [T("On"), true]], fs, func(v):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if v else DisplayServer.WINDOW_MODE_WINDOWED)
		_save_setting("fullscreen", v)))
	row.call("Display", T("Interface size"), _opt_seg([[Gothic.pct(90), 0.9], [Gothic.pct(100), 1.0], [Gothic.pct(115), 1.15], [Gothic.pct(130), 1.3]], snappedf(get_window().content_scale_factor, 0.05), func(v):
		get_window().content_scale_factor = v
		_save_setting("ui_scale", v)
		await get_tree().process_frame
		if not busy and not state.is_empty():
			_draw_hud()))   # the page and the guide's card share the new width
	row.call("Display", T("Fighters"), _opt_seg([[T("Models"), "models"], [T("Paintings"), "paintings"]], arena.figure_style, func(v):
		if v != arena.figure_style:
			_toggle_figures()))
	row.call("Display", T("Names over fighters"), _opt_seg([[T("Off"), false], [T("On"), true]], Figure.names_on, func(v):
		Figure.names_on = v
		_save_setting("names", v)
		for f in arena.figures.values():
			if is_instance_valid(f):
				f.show_details(f.side == "foe" or f.key == "p")))
	row.call("Display", T("Fight log") + "  (L)", _opt_seg([[T("Off"), false], [T("On"), true]], arena.log_open, func(v):
		if v != arena.log_open:
			_toggle_log()))
	row.call("Display", T("Frame limit"), _opt_seg([["30", 30], ["60", 60], ["120", 120], [T("None"), 0]], Gfx.fps_cap, func(v): Gfx.set_frame(v, Gfx.vsync)))
	row.call("Display", T("Vertical sync"), _opt_seg([[T("Off"), false], [T("On"), true]], Gfx.vsync, func(v): Gfx.set_frame(Gfx.fps_cap, v)))

	# --- Graphics (R100, scripts/gfx.gd): a preset, then its details one by one
	var redo := func(): _show_options(true)
	var auto_word := T("Auto") + " · " + T(Gfx.auto_level.capitalize())
	var ql: Label = row.call("Graphics", T("Quality"), _opt_seg([[auto_word, "auto"], [T("Low"), "low"], [T("Medium"), "medium"], [T("High"), "high"]], Gfx.quality, func(v):
		Gfx.set_quality(v)
		redo.call()))
	if Gfx.quality == "custom":
		ql.text = T("Quality") + " · " + T("Custom")
	var detail := func(k: String, choices: Array) -> void:
		row.call("Graphics", T(GFX_ROWS[k]), _opt_seg(choices, Gfx.cur[k], func(v):
			Gfx.set_detail(k, v)
			redo.call()))
	detail.call("shadows", [[T("Off"), 0], [T("Sun only"), 1], [T("All"), 2]])
	detail.call("lights", [["4", 4], ["8", 8], [T("All"), 64]])
	detail.call("scale", [["67%", 0.67], ["85%", 0.85], ["100%", 1.0]])
	detail.call("effects", [[T("Low"), 0.4], [T("Medium"), 0.75], [T("High"), 1.0]])
	detail.call("glow", [[T("Off"), false], [T("On"), true]])
	detail.call("msaa", [[T("Off"), 0], [T("On"), 2]])

	# --- Sound
	row.call("Sound", T("Master volume"), _opt_slider(Sound.master_vol, func(v):
		Sound.set_levels(v, Sound.sfx_vol)
		_save_setting("master_vol", v)))
	row.call("Sound", T("Music"), _opt_slider(Sound.music_vol if Sound.music_on else 0.0, func(v): _toggle_sound("vol", v)))
	row.call("Sound", T("Effects"), _opt_slider(Sound.sfx_vol if Sound.sfx_on else 0.0, func(v):
		Sound.set_levels(Sound.master_vol, v)
		if (v > 0.0) != Sound.sfx_on:
			_toggle_sound("sound")
		_save_setting("sfx_vol", v)))
	row.call("Sound", T("Ambience"), _opt_slider(Sound.amb_vol, func(v):   # R89: rain, wind, the fire
		Sound.set_amb_vol(v)
		_save_setting("amb_vol", v)))

	# --- Controls
	# the keys as key caps, each with what it does
	pages["Controls"].columns = 4   # B7: two keys to a line
	for k in PAD_KEYS + ([[["A", "X", "Y", "B"], "Your dead: Strike, role move, great power, Wait"]] if Hud.turns_wanted(_settings()) else []) if _ctl_pad else []:
		var kl: Label = row.call("Controls", T(k[1]), PadS.sign_of(k[0]))
		kl.custom_minimum_size.x = 250
		kl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	for k in [] if _ctl_pad else [["1 – 3", "Strike, Soul Siphon, Bone Ward"], ["1 – 0", "In town: the ten pages"], ["4 – 9", "Skills"], ["Shift  1 – 9", "In town: the parts of a page"],
			["A  S  D ...", "The other skills"], ["Enter", "The page's main button"], ["Q  W  E  T", "Potions"], ["Space", "Raise the dead"]] + ([["1 – 3", "Your dead: Strike, role move, great power"], ["W", "Your dead: Wait"]] if Hud.turns_wanted(_settings()) else [["Z  X  C  V", "Orders"]]) + [
			["R", "Ultimate"], ["G", "Guard"], ["T", "Signature"], ["Tab", "Next target"], ["L", "Fight log"], [T("Mouse wheel"), "Bring the field closer"],
			[T("Right button"), "Drag: turn the view. Twice: turn it back"],
			["F11", "Full screen"], ["Esc", "Options"]]:
		var kl: Label = row.call("Controls", T(k[1]), _keys_row([[k[0], ""]]))
		kl.custom_minimum_size.x = 210
		kl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.call("Controls", T("Show instead"), _button(T("Mouse and keyboard" if _ctl_pad else "Controller"), func():
		_ctl_pad = not _ctl_pad
		_show_options(true)))

	# --- Credits
	var lic_box: VBoxContainer
	if _cr_full:
		pages["Credits"].columns = 1
		var sc := ScrollContainer.new()   # the button is inside it, so a controller's right stick scrolls the words
		sc.custom_minimum_size = Vector2(860, 410)
		sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		pages["Credits"].add_child(sc)
		lic_box = VBoxContainer.new()
		lic_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sc.add_child(lic_box)
	for c in [] if _cr_full else CREDITS:
		var what := _para((T(c[1]) if c[1] else "") + (c[2] if c.size() > 2 else ""), DIM)   # the third part is names and numbers, the same in every language
		var who: Label = row.call("Credits", T(c[0]), what)
		who.custom_minimum_size.x = 250
		who.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	var lic := _button(T("Back" if _cr_full else "Read the licences"), func():
		_cr_full = not _cr_full
		_show_options(true))
	lic.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	if _cr_full:
		lic_box.add_child(lic)
		var words := RichTextLabel.new()   # it draws only the lines in view
		words.fit_content = true
		words.add_theme_font_size_override("normal_font_size", Gothic.NOTE)
		words.text = _licence_text()
		words.mouse_filter = Control.MOUSE_FILTER_PASS
		lic_box.add_child(words)
	else:
		row.call("Credits", T("Licences"), lic)

	var foot := HBoxContainer.new()
	var ver := _para(T("Version") + " " + Report.version(), DIM)
	ver.add_theme_font_size_override("font_size", Gothic.NOTE)
	ver.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ver.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	foot.add_child(ver)
	foot.add_child(_button(T("Report a problem"), func(): show_tab.call("Report")))
	col.add_child(foot)
	if again:
		return
	panel.modulate.a = 0.0
	panel.scale = Vector2(0.97, 0.97)
	panel.resized.connect(func(): panel.pivot_offset = panel.size / 2.0)
	var tw := create_tween().set_parallel()
	tw.tween_property(panel, "modulate:a", 1.0, 0.12)
	tw.tween_property(panel, "scale", Vector2.ONE, 0.12)


## The fonts' licence and the engine's, with those of the parts it is built from, as they must go with every copy.
func _licence_text() -> String:
	var out := PackedStringArray([FileAccess.get_file_as_string("res://fonts/OFL.txt"), "GODOT ENGINE", Engine.get_license_text()])
	for c in Engine.get_copyright_info():
		for q in c.parts:
			out.append("%s\n(c) %s\n%s" % [c.name, "; ".join(q.copyright), q.license])
	var all := Engine.get_license_info()
	for k in all:
		out.append("%s\n%s" % [k, all[k]])
	return "\n\n".join(out)


func _close_options() -> void:
	if _opts_layer and is_instance_valid(_opts_layer):
		_opts_layer.queue_free()
	_opts_layer = null
	_opts_shut = Engine.get_process_frames()


# ----------------------------------------------------------------------- "Report a problem" (scripts/report.gd)
var _opts_shut := -9        # the frame Options closed in: opened again at once (another language), it is still in the picture
var _report_pic: Image      # the game as it was before Options opened
var _report_fps := 0.0
var _report_note := ""

## One line for a note and one button: the file is written and shown, and sending it is up to the player.
func _opt_report(page: Container) -> void:
	page.add_theme_constant_override("separation", 14)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 22)
	page.add_child(top)
	if _report_pic != null and not _report_pic.is_empty():
		var pic := TextureRect.new()
		pic.texture = ImageTexture.create_from_image(_report_pic)
		pic.custom_minimum_size = Vector2(360, 203)
		pic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		pic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		top.add_child(pic)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 14)
	top.add_child(col)
	col.add_child(_para(T("Makes one file: this picture, your save and the game's log. Nothing is sent: you send the file yourself."), BONE))
	var note := LineEdit.new()
	note.placeholder_text = T("What went wrong? (optional)")
	note.max_length = 300
	note.text = _report_note
	note.text_changed.connect(func(t: String): _report_note = t)
	col.add_child(note)
	var said := _para("", OK)
	var make := func():
		var where := _make_report()
		said.text = T("Saved in {dir}. Send this file.").replace("{dir}", where.get_base_dir().get_file()) + "\n" + where.get_file() if where != "" else T("The report could not be written. Check that the disk has room.")
		said.add_theme_color_override("font_color", OK if where != "" else BAD)
		if where != "" and not _test_run():
			OS.shell_show_in_file_manager(where)
	note.text_submitted.connect(func(_t): make.call())
	var b := _button(T("Save the report"), make)
	b.add_theme_color_override("font_color", GOLD)
	b.custom_minimum_size.y = 48
	col.add_child(b)
	col.add_child(said)
	if not Bridge.ready_ok or _night != null and _night.real.is_empty():
		return   # the play log is the rules' (and a trial night plays with it put aside)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 22)
	hb.add_child(_opt_seg([[T("Off"), false], [T("On"), true]], _plog_on(), _plog_set))
	var why := _para(T("Play log: how your runs and nights went. It helps the next report."), DIM)
	why.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	why.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hb.add_child(why)
	page.add_child(hb)


func _make_report() -> String:
	var facts := {"Note": _report_note.strip_edges()}
	facts.merge(Report.machine())
	facts.merge({"Graphics": "%s (%s), %s, limit %d, vsync %s" % [Gfx.quality, Gfx.level(), Gfx.cur, Gfx.fps_cap, Gfx.vsync], "Frames a second": _report_fps,
		"Language": state.get("lang", _menu_lang), "Where": _place_now()})
	var now := ""
	var log_ := ""
	if not state.is_empty() and Bridge.ready_ok:
		var r := Bridge.call_cmd({"cmd": "export", "nocode": true})
		if r.get("ok", false):
			now = str(r.data.save)
		if _night == null or not _night.real.is_empty():
			r = Bridge.call_cmd({"cmd": "plog"})
			if r.get("ok", false):
				log_ = str(r.data.text)
	var home := ProjectSettings.globalize_path("user://")
	return Report.write(Report.collect(facts, now, log_, _report_pic), [home] if _test_run() else [OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS), home])


## Where the player is, for the report and the log.
func _place_now() -> String:
	if state.is_empty():
		return "title"
	var run = state.get("run")
	var out := str(state.get("mode", "?")) + ", day %d" % int(state.get("day", 0))
	if _night != null:
		out += ", night in gate %d%s, room %d" % [_night.gate, " (trial)" if _night.real.is_empty() else "", _night.rules.at if _night.rules else 0]
	elif run is Dictionary and run.has("room"):
		out += ", gate %d, room %d" % [int(run.get("di", 0)), int(run.get("room", 0))]
	return out


func _plog_set(v: bool) -> void:
	Bridge.call_cmd({"cmd": "plogset", "on": v})
	Bridge.keep_notes()
	_save_setting("plog_asked", true)
	ask_plog = false


## The one question about the play log (guide.gd, on the welcome of a new game), until it is answered once.
var ask_plog := false


## Options' Saves: the player's own slots, the starts of the last days, and the save code. Every press that overwrites,
## loads or deletes asks once more. Works on the title screen too, where there is nothing to save. The web game had these
## on its Settings page; the files are scripts/saves.gd's.
func _opt_saves(page: Container, in_game: bool) -> void:
	var town: bool = in_game and state.get("mode") == "town"
	var iron: bool = in_game and bool(state.get("iron", false))
	var free := town or not in_game   # not out of the middle of a fight
	var armed: Array = []   # [the button that waits for its second press, its words]
	var disarm := func() -> void:
		if not armed.is_empty():
			armed[0].text = armed[1]
			armed.clear()
	var press := func(txt: String, ask: bool, on: bool, cb: Callable) -> Button:
		var b := _button(txt, func(): pass)
		b.custom_minimum_size = Vector2(150, 36)
		b.disabled = not on
		b.pressed.connect(func():
			if ask and (armed.is_empty() or armed[0] != b):
				disarm.call()
				armed.assign([b, txt])
				b.text = T("Press again")
				return
			disarm.call()
			cb.call())
		return b
	var line := func(name_: String, e: Dictionary, btns: Array) -> void:
		var hb := HBoxContainer.new()
		hb.add_theme_constant_override("separation", 8)
		hb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var nl := Label.new()
		nl.text = name_
		nl.custom_minimum_size.x = 86
		nl.add_theme_color_override("font_color", GOLD if not e.is_empty() else DIM)
		hb.add_child(nl)
		var what := VBoxContainer.new()
		what.add_theme_constant_override("separation", -4)
		what.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		what.alignment = BoxContainer.ALIGNMENT_CENTER
		for t in ([[_save_line(e), BONE, Gothic.TEXT], [str(e.when), DIM, Gothic.NOTE]] if not e.is_empty() else [[T("Empty"), DIM, Gothic.TEXT]]):
			var l := Label.new()
			l.text = str(t[0])
			l.add_theme_color_override("font_color", t[1])
			l.add_theme_font_size_override("font_size", t[2])
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			what.add_child(l)
		hb.add_child(what)
		for b in btns:
			b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			hb.add_child(b)
		page.add_child(hb)
	var why := T("An Ironman game has no save slots.") if iron else T("Only in town.")
	var slots := Saves.slots()
	for i in slots.size():
		var e: Dictionary = slots[i]
		var full := not e.is_empty()
		var btns := []
		if in_game:
			var sb: Button = press.call(T("Save over") if full else T("Save here"), full, town and not iron, func(): _slot_save(i + 1))
			if sb.disabled:
				sb.tooltip_text = Gothic.wrap_tip(why)
			btns.append(sb)
		if full:
			btns.append(press.call(T("Load"), true, free, func(): _slot_load(e)))
			btns.append(press.call(T("Delete"), true, true, func():
				Saves.drop_slot(i + 1)
				_show_options(true)))
		line.call(T("Slot %d" % (i + 1)), e, btns)
	var days := Saves.days()
	if not days.is_empty():
		page.add_child(HSeparator.new())
	for e in days:
		line.call(T("Dawn"), e, [press.call(T("Load"), true, free, func(): _slot_load(e))])
	page.add_child(HSeparator.new())
	var code := _button(T("Copy the save code"), func():
		var r := Bridge.call_cmd({"cmd": "export"})
		if r.get("ok", false):
			DisplayServer.clipboard_set(str(r.data.code))
			_say(T("Save code copied. Bring a save on the title screen reads it."), OK))
	code.disabled = not in_game
	code.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	page.add_child(code)


func _slot_save(i: int) -> void:
	if busy or state.get("mode") != "town" or bool(state.get("iron", false)):
		return
	var res := Bridge.call_cmd({"cmd": "export", "nocode": true})
	if res.get("ok", false) and Saves.put_slot(i, str(res.data.save)):
		_say(T("Saved to slot %d." % i), OK)
	else:
		_say(T("The slot could not be written. Check that the disk has room."), BAD)
	_show_options(true)


## Opens a slot or the start of a day. The game in play is put aside first, under Bring a save.
func _slot_load(e: Dictionary) -> void:
	if busy or not (state.is_empty() or state.get("mode") == "town"):
		return
	_save_now()
	_close_options()
	var had := not state.is_empty()
	if await _load_text(e.text) and had:
		_say(T("Loaded. The game you left is under Bring a save, on the title screen."), OK)


## Options' Main menu: the panel can be open while a blow is still playing, so the title waits for it to land.
func _leave_to_menu() -> void:
	_close_options()
	while busy:
		await get_tree().process_frame
	if not state.is_empty():
		_close_options()   # opened again during the wait
		_show_menu()


## A slider from 0 to 100% with its number beside it.
func _opt_slider(v: float, cb: Callable) -> Control:
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 12)
	var sl := HSlider.new()
	sl.min_value = 0.0
	sl.max_value = 1.0
	sl.step = 0.05
	sl.value = v
	sl.custom_minimum_size = Vector2(230, 24)
	sl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var n := Label.new()
	n.custom_minimum_size.x = 56
	n.text = Gothic.pct(roundi(v * 100.0))
	n.add_theme_color_override("font_color", GOLD)
	sl.value_changed.connect(func(x):
		n.text = Gothic.pct(roundi(x * 100.0))
		cb.call(x))
	hb.add_child(sl)
	hb.add_child(n)
	return hb


## A row of buttons of which one is chosen: [[words, value]...].
func _opt_seg(choices: Array, cur, cb: Callable) -> Control:
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 6)
	var group := ButtonGroup.new()
	for c in choices:
		var b := Button.new()
		b.text = str(c[0])
		b.toggle_mode = true
		b.button_group = group
		b.custom_minimum_size.x = 80
		b.button_pressed = typeof(c[1]) == typeof(cur) and c[1] == cur
		var val = c[1]
		b.pressed.connect(func(): cb.call(val))
		hb.add_child(b)
	return hb


# ======================================================================= the menu
func _show_menu() -> void:
	if busy:
		return
	_save_now()
	_night_end()
	_fade_veil(0.0, 0.3)   # left in the middle of a fade: what dimmed the scene is gone with it
	state = {}
	_guide.show_card({}, "menu")   # the guide's card stays with its game, not over the title
	_hide_banner()
	_turns.begin({})   # the faces of a fight left in the middle go with it
	_turns.settled()
	arena.set_theme(-1)
	arena.sync({"mode": "town"}, false)
	arena.menu_view()
	_set_battle_ui(false)
	_rail_panel.visible = false
	_sheet.visible = false
	_top_left.text = ""
	_chips.visible = false
	_top_mid.text = ""
	_clear_sheet()
	_speed_btn.visible = false   # A5: the title has its own Options; speed means nothing before a game
	_title_screen()


## R84: the title: the yard at night behind a great carved name, a column of tall buttons, the last save's day and
## level under Continue, the ways to bring a save folded away until asked for.
var _title: Control

func _title_screen() -> void:
	if _title and is_instance_valid(_title):
		_title.queue_free()
	_title = Control.new()
	_title.set_anchors_preset(Control.PRESET_FULL_RECT)
	_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_title)
	var col := VBoxContainer.new()
	col.position = Vector2(90, 86)
	col.custom_minimum_size = Vector2(520, 0)
	col.add_theme_constant_override("separation", 10)
	_title.add_child(col)
	# the column shrinks to stay above the keys at the foot: at 115% and 130% interface size, or with Bring a save
	# open, Options and Quit fell off the screen
	var fit := func():
		if _title == null:   # the title is going: the night or a game has begun
			return
		var top := minf(86.0, _title.size.y * 0.0956)
		var need := col.get_combined_minimum_size().y
		var k := clampf((_title.size.y - top - 76.0) / maxf(1.0, need), 0.45, 1.0)
		col.position.y = top
		col.scale = Vector2(k, k)
	col.minimum_size_changed.connect(fit)
	_title.resized.connect(fit)
	var carved := func(txt: String, px: int, c: Color) -> Label:
		var l := Label.new()
		l.text = txt
		if Gothic.heading_font():
			l.add_theme_font_override("font", Gothic.heading_font())
		l.add_theme_font_size_override("font_size", px)
		l.add_theme_color_override("font_color", c)
		@warning_ignore("integer_division")
		l.add_theme_constant_override("outline_size", maxi(6, px / 7))
		l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
		l.add_theme_constant_override("shadow_offset_y", 4)
		col.add_child(l)
		return l
	carved.call("THE", 22, GOLD.darkened(0.15))
	var name1: Label = carved.call("LEDGER", 104, GOLD)
	name1.add_theme_constant_override("line_spacing", -30)
	carved.call("OF THE DEAD", 52, BONE)
	var rule := Control.new()   # a carved rule with a diamond at its heart
	rule.custom_minimum_size = Vector2(420, 22)
	rule.draw.connect(func():
		var y := 11.0
		rule.draw_line(Vector2(0, y), Vector2(180, y), GOLD.darkened(0.3), 2.0)
		rule.draw_line(Vector2(240, y), Vector2(420, y), GOLD.darkened(0.3), 2.0)
		rule.draw_colored_polygon(PackedVector2Array([Vector2(210, y - 8), Vector2(220, y), Vector2(210, y + 8), Vector2(200, y)]), GOLD)
		rule.draw_circle(Vector2(184, y), 2.5, GOLD.darkened(0.3))
		rule.draw_circle(Vector2(236, y), 2.5, GOLD.darkened(0.3)))
	col.add_child(rule)
	col.add_child(_para(T("A necromancer's reckoning: raise the dead, break the seven gates, keep the town alive."), DIM))
	var gap := Control.new()
	gap.custom_minimum_size.y = 18
	col.add_child(gap)
	var big := func(txt: String, cb: Callable, sub := "") -> Button:
		var b := _button(txt, cb)
		b.custom_minimum_size = Vector2(380, 58 if sub == "" else 70)
		b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		b.add_theme_font_size_override("font_size", Gothic.TITLE)
		if Gothic.heading_font():
			b.add_theme_font_override("font", Gothic.heading_font())
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		if sub != "":
			b.text = txt + "\n"
			var sl := Label.new()
			sl.text = sub
			sl.add_theme_font_size_override("font_size", Gothic.TEXT)
			sl.add_theme_color_override("font_color", DIM)
			sl.position = Vector2(18, 43)
			sl.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(sl)
		col.add_child(b)
		return b
	var saved := Saves.best()
	if not saved.is_empty():
		big.call(T("Continue"), _continue, _save_line(saved))
		if saved.fallback:
			col.add_child(_para(T("Your last save was damaged. This is the newest good one."), GOLD))
	var fresh := []   # one press on New game over a saved run only arms it: the second puts the saved run aside
	var nb: Button = big.call(T("Start a new game"), func():
		if not saved.is_empty() and fresh.size() == 1:
			fresh[0].text = T("Press again: your saved run is put aside")
			fresh.append(true)
			return
		_new_game())
	fresh.append(nb)
	var more := VBoxContainer.new()
	more.visible = false
	more.custom_minimum_size = Vector2(380, 0)
	more.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	more.add_theme_constant_override("separation", 6)
	var trials := GridContainer.new()   # a night to try in each gate, folded away
	trials.columns = 2
	trials.visible = false
	trials.custom_minimum_size = Vector2(380, 0)
	trials.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	trials.add_theme_constant_override("h_separation", 6)
	trials.add_theme_constant_override("v_separation", 6)
	big.call(T("One night in a gate"), func(): trials.visible = not trials.visible, T("A trial. Your saved game is not touched."))
	for g in NightS.GATES:
		var tb := _button(NightS.TITLES[g], func(): _night_begin(g))
		tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		trials.add_child(tb)
	col.add_child(trials)
	big.call(T("Bring a save"), func(): more.visible = not more.visible)
	col.add_child(more)
	for old in Saves.kept():   # games another one took the place of
		more.add_child(_button(T("Bring back") + "  ·  " + _save_line(old), func():
			if await _load_text(old.text):
				Saves.drop_kept(old.path)))
	var slots := Saves.slots()
	for i in slots.size():
		var e: Dictionary = slots[i]
		if not e.is_empty():
			more.add_child(_button(T("Slot %d" % (i + 1)) + "  ·  " + _save_line(e), func(): _load_text(e.text)))
	var fx := "res://tests/fixtures/saves"   # the bot's saves, while developing (a build leaves tests/ out)
	for dname in ["day26", "day101"]:
		var p := fx.path_join(dname + ".json")
		if FileAccess.file_exists(p):
			more.add_child(_button(T("Load the bot's save, day %s" % dname.trim_prefix("day")), func(): _load_file(p)))
	var code := LineEdit.new()
	code.placeholder_text = T("Paste a save code here")
	more.add_child(code)
	more.add_child(_button(T("Load the code"), func(): _load_text(code.text)))
	var fd := FileDialog.new()
	fd.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	fd.access = FileDialog.ACCESS_FILESYSTEM
	fd.filters = PackedStringArray(["*.txt, *.json ; Save files"])
	fd.use_native_dialog = true
	fd.file_selected.connect(func(p): _load_file(p))
	more.add_child(fd)
	more.add_child(_button(T("Open a save file…"), func(): fd.popup_centered_ratio(0.6)))
	big.call(T("Options"), func(): _show_options())   # R87
	big.call(T("Quit"), func(): _leave())
	# R103: the keys as key caps, each with its word, in place of a sentence
	var help := _keys_row([[T("Click") + " / Tab", T("Target")], ["1 – 9", T("Blows and skills")], ["Q W", T("Potions")], [T("Wheel"), T("Come closer")], [T("Right button"), T("Turn the view")],
		["F11", T("Full screen")], ["Esc", T("Options")]])
	help.tooltip_text = Gothic.wrap_tip(T("In a fight: click a foe or press Tab to target, 1 to 9 for blows and skills, Q and W for potions, the mouse wheel to come closer, the right button held to turn the view. F11: full screen. Esc: options."))
	PadS.keycap(help)
	var signs := HBoxContainer.new()   # the same row for a controller
	signs.add_theme_constant_override("separation", 22)
	for k in [[["LS"], "Move"], [["A"], "Press"], [["B"], "Back"], [["LB", "RB"], "Pages and targets"], [["RS"], "Turn the view"], [["START"], "Options"]]:
		var one := HBoxContainer.new()
		one.add_child(PadS.sign_of(k[0]))
		var w := Label.new()
		w.text = T(k[1])
		w.add_theme_font_size_override("font_size", Gothic.TEXT)
		w.add_theme_color_override("font_color", DIM)
		one.add_child(w)
		signs.add_child(one)
	signs.add_to_group("padcap")
	signs.visible = PadS.on
	var keys := help
	help = VBoxContainer.new()
	help.add_child(keys)
	help.add_child(signs)
	help.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	help.offset_left = 90
	help.offset_right = -90
	help.offset_top = -56
	help.offset_bottom = -20
	_title.add_child(help)
	if Bridge.rules_loading():   # R100: how far the rules' compile has come, where the help line goes once it is done
		help.visible = false
		var wait := _title_loading(help)
		wait.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
		wait.offset_left = 90
		wait.offset_top = -64
		wait.offset_bottom = -18
		_title.add_child(wait)
	var ver := Label.new()
	ver.text = Report.version()
	ver.add_theme_font_size_override("font_size", Gothic.NOTE)
	ver.add_theme_color_override("font_color", DIM)
	ver.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 16)
	_title.add_child(ver)
	_title.modulate.a = 0.0
	_title.create_tween().tween_property(_title, "modulate:a", 1.0, 0.9).set_trans(Tween.TRANS_SINE)


## A save in one line: its day, level and army.
func _save_line(e: Dictionary) -> String:
	return T("Day %d" % int(e.day)) + "  ·  " + T("level %d" % int(e.lvl)) + "  ·  " + T("%d dead at your side" % int(e.army))


## R103: a row of keys, each a small engraved cap with what it does beside it.
func _keys_row(pairs: Array) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 26)
	row.mouse_filter = Control.MOUSE_FILTER_PASS
	for p in pairs:
		var one := HBoxContainer.new()
		one.add_theme_constant_override("separation", 8)
		one.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var cap := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color("1d1712")
		sb.border_color = Color("5b4932")
		sb.set_border_width_all(1)
		sb.border_width_bottom = 3
		sb.set_corner_radius_all(4)
		sb.content_margin_left = 9
		sb.content_margin_right = 9
		sb.content_margin_top = 2
		sb.content_margin_bottom = 3
		cap.add_theme_stylebox_override("panel", sb)
		cap.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		cap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var k := Label.new()
		k.text = str(p[0])
		k.add_theme_font_size_override("font_size", Gothic.TEXT)
		k.add_theme_color_override("font_color", BONE)
		cap.add_child(k)
		one.add_child(cap)
		var w := Label.new()
		w.text = str(p[1])
		w.add_theme_font_size_override("font_size", Gothic.TEXT)
		w.add_theme_color_override("font_color", DIM)
		w.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		one.add_child(w)
		row.add_child(one)
	return row


func _new_game() -> void:
	if not await _rules_ready():
		return
	var st := _settings()
	if st.has("lang"):
		Bridge.call_cmd({"cmd": "lang", "v": str(st.lang)})
	_other_game = true
	_scrolls.clear()
	_at = ""
	ask_plog = not bool(st.get("plog_asked", false)) and not _plog_on()
	await _apply(Bridge.call_cmd({"cmd": "new_game"}))


func _plog_on() -> bool:
	return bool(Bridge.call_cmd({"cmd": "plogset"}).get("data", {}).get("on", false))


# ----------------------------------------------------------------------- the trial night (scripts/night.gd)
var _night: NightS

## One night in a gate (NightS.GATES): a game of its own that is never written down. The rules hold it beside nothing: the
## title is behind it, so no run is open, and Continue reads the save from the disk.
func _night_begin(gate := 1, seed_ := -1, nights := -1) -> void:
	if _night or busy or not await _rules_ready():
		return
	var kept := "nights" + ("" if gate == 1 else str(gate))
	if nights < 0:
		nights = int(_settings().get(kept, 0))
	Bridge.call_cmd({"cmd": "lang", "v": _menu_lang})
	_tr_cache.clear()
	Bridge.keep_notes(true)
	_night_notes = Bridge.notes_path
	Bridge.notes_path = ""
	if not _test_run():
		_save_setting(kept, nights + 1)
	state = {"mode": "night", "lang": _menu_lang}
	_sync_locale(state.lang)
	if _title and is_instance_valid(_title):
		_title.queue_free()
		_title = null
	_log.clear()
	_set_battle_ui(false)
	_night_ui()
	arena.set_theme(gate)
	arena.sync({"mode": "town"}, false)
	_want_turns()
	_night = NightS.new(self, gate, nights, seed_)
	add_child(_night)
	Bridge.keep_log(_night_notes)

var _night_notes := ""


## The night of your own game, from the gate's page: these go down with you.
func _night_go(gate: int, who: Array, key := "", pack: Array = []) -> void:
	_save_now()
	await _apply(Bridge.call_cmd({"cmd": "night", "do": "go", "gate": gate, "who": who, "key": key, "pack": pack}))


## Shows the night that the game is in.
func _night_walk() -> void:
	var o: Dictionary = state.night.real
	_set_battle_ui(false)
	_hide_banner()
	_night_ui()
	arena.set_theme(int(o.di))
	arena.sync({"mode": "town"}, false)
	_night = NightS.new(self, int(o.di), int(o.n), int(o.seed))
	_night.real = o
	_night.look = state.night
	add_child(_night)


## And back to town from it.
func _night_home(c: Dictionary) -> void:
	busy = true   # nor to the title halfway home
	await _fade_veil(1.0, 0.3)
	busy = false
	c["rooms"] = _night.rules.done.size()   # for the play log
	var res := Bridge.call_cmd(c)
	remove_child(_night)
	_night.queue_free()
	_night = null
	arena._wx_key = ""   # the gate's drips stay down there
	arena.visible = true
	arena.cam.make_current()
	_top.visible = true
	_fade_veil(0.0, 0.4)
	await _apply(res)
	_autosave()


## None of the town's screens while you walk the Crypt.
func _night_ui() -> void:
	for c in [_top, _hero_box.get_parent(), _sheet, _rail_panel, _chips]:
		c.visible = false
	_guide.show_card({}, "night")   # nor its guide


# ----------------------------------------------------------------------- the last page (scripts/ending.gd)
var _ending: EndingS

## tale: a scene of your own story instead ("due": the one that waits; an id: one you have seen, from the Story page).
func _ending_open(tale := "") -> void:
	if _ending != null:
		return
	_hide_banner()
	_set_battle_ui(false)
	_night_ui()
	_ending = EndingS.new(self) if tale == "" else TaleS.new(self, "" if tale == "due" else tale)
	add_child(_ending)
	_veil.color.a = 1.0
	_fade_veil(0.0, 1.2)


func _ending_drop() -> void:
	if _ending == null:
		return
	remove_child(_ending)
	_ending.queue_free()
	_ending = null
	_fade_veil(0.0, 0.3)   # put away in the middle of a cut to black: nobody else brings the light back
	arena._wx_key = ""   # its own wind and rain go with the scene
	arena.visible = true
	arena.cam.make_current()
	_top.visible = true


## Back to the gates' page.
func _ending_close() -> void:
	busy = true   # nor to the title halfway home
	await _fade_veil(1.0, 0.4)
	busy = false
	await _apply(Bridge.call_cmd({"cmd": "state"}))
	_fade_veil(0.0, 0.5)


## Puts the night away and gives the rules back as they were.
func _night_end() -> void:
	_ending_drop()
	if _night == null:
		return
	remove_child(_night)
	var own := not _night.real.is_empty()
	var ru := _night.rules
	_night.queue_free()
	_night = null
	Bridge.call_cmd({"cmd": "night", "do": "end", "over": ru.over, "rooms": ru.done.size(), "loot": ru.loot, "home": ru.dead.size(), "left": ru.taken.size()})
	if not own:
		Bridge.notes_path = _night_notes
		Bridge.keep_notes(true)
	arena._wx_key = ""
	arena.visible = true
	arena.cam.make_current()
	_top.visible = true
	state = {}


## The switch in Options, for the rules: with it each fighter has its own turn from the next fight on (L_GameTurns.begin).
func _want_turns() -> void:
	load("res://game/game_turns.gd").want = str(opts.turns) != "off" if opts.has("turns") else Hud.turns_wanted(_settings())


func _night_again() -> void:
	var gate := _night.gate
	_night_end()
	await get_tree().process_frame
	_night_begin(gate)


## R100, for the smoke test: Low puts out all but four point lights and every light's shadows but the sun's off,
## thins the particles and the small scenery and lowers the 3D resolution; High brings each back as it was built;
## one detail changed reads Custom. Returns what went wrong, or "".
func _gfx_check() -> String:
	var was := Gfx.quality
	var walk := func(cb: Callable) -> void:
		var st: Array = [arena]
		while not st.is_empty():
			var n: Node = st.pop_back()
			cb.call(n)
			st.append_array(n.get_children())
	var all_lights := [0]
	walk.call(func(n):
		if n is OmniLight3D and n.is_visible_in_tree():
			all_lights[0] += 1)
	Gfx.set_quality("low")
	await get_tree().process_frame
	var bad := []
	walk.call(func(n):
		if n is OmniLight3D and n.shadow_enabled and n.is_visible_in_tree(): bad.append("a point light still casts shadows")
		if n is CPUParticles3D and n.amount > maxi(1, roundi(int(n.get_meta("gfx0", 0)) * 0.4)): bad.append("particles not thinned")
		if n is MultiMeshInstance3D and n.has_meta("small") and n.multimesh.visible_instance_count == -1: bad.append("small scenery not thinned"))
	if Gfx.lights_on() > 4:
		bad.append("%d point lights on at Low" % Gfx.lights_on())
	if not is_equal_approx(get_tree().root.scaling_3d_scale, 0.67):
		bad.append("the 3D resolution is %.2f at Low" % get_tree().root.scaling_3d_scale)
	var air := Environment.new()   # a night's camera brings its own air: its glow follows the level too
	air.glow_enabled = true
	var eye := Camera3D.new()
	eye.environment = air
	add_child(eye)
	if air.glow_enabled:
		bad.append("a camera's own glow is on at Low")
	var low_n := Gfx.lights_on()
	Gfx.set_quality("high")
	await get_tree().process_frame
	walk.call(func(n):
		if n is Light3D and n.has_meta("gfx_off"): bad.append("a light stayed out at High")
		if n is Light3D and n.has_meta("gfx0") and n.shadow_enabled != bool(n.get_meta("gfx0")): bad.append("a light's shadow did not come back")
		if n is CPUParticles3D and n.has_meta("gfx0") and n.amount != int(n.get_meta("gfx0")): bad.append("particles did not come back"))
	if not air.glow_enabled:
		bad.append("a camera's own glow did not come back")
	eye.queue_free()
	var auto_was := Gfx.auto_level   # Auto on a machine too slow for Low: the 3D resolution goes down, and no further than LEAN_MIN
	Gfx.auto_level = "medium"
	Gfx.set_quality("auto")
	Gfx.step_down()
	if Gfx.level() != "low" or not is_equal_approx(get_tree().root.scaling_3d_scale, 0.67):
		bad.append("Auto's step from Medium is %s at %.2f" % [Gfx.level(), get_tree().root.scaling_3d_scale])
	for i in 5:
		Gfx.step_down()
	if not is_equal_approx(get_tree().root.scaling_3d_scale, 0.67 * Gfx.LEAN_MIN):
		bad.append("Auto's last 3D resolution is %.2f" % get_tree().root.scaling_3d_scale)
	Gfx.lean = 1.0
	Gfx.auto_level = auto_was
	Gfx.set_quality("high")
	Gfx.set_detail("lights", 8)
	if Gfx.quality != "custom":
		bad.append("one detail changed reads %s, not Custom" % Gfx.quality)
	Gfx.set_detail("lights", 64)
	if Gfx.quality != "high":
		bad.append("the details back at High read %s" % Gfx.quality)
	Gfx.set_quality(was)
	print("graphics: %d point lights at High, %d at Low" % [all_lights[0], low_n])
	return "" if bad.is_empty() else "graphics: " + ", ".join(bad.slice(0, 3))


# ======================================================================= R100: the rules' warm-up
## The rules compile on a worker thread behind the title (Bridge.preload_rules, about half a minute from source on
## a slow machine). The title shows how far it has come under its buttons; pressing Continue, New game or a load
## before it is done opens a card with the same bar instead of freezing, and the game opens when it is ready.
var _waiting := false

## A line and a thin bar at the foot of the title while the rules compile; once they are in it fades and the help
## line (then) comes up in its place.
func _title_loading(then: Control) -> Control:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 4)
	box.custom_minimum_size = Vector2(380, 0)
	var line := _para(T("The dead are stirring…"), DIM)
	line.add_theme_font_size_override("font_size", Gothic.TEXT)
	box.add_child(line)
	var bar := _bar(GOLD.darkened(0.35))
	bar.custom_minimum_size = Vector2(380, 6)
	bar.max_value = 1.0
	bar.step = 0.0
	box.add_child(bar)
	var watch := func() -> void:
		while is_instance_valid(box) and Bridge.rules_loading():
			bar.value = lerpf(bar.value, Bridge.rules_progress(), 0.15)
			line.text = T("The dead are stirring…") + "  " + Gothic.pct(roundi(Bridge.rules_progress() * 100.0))
			await get_tree().process_frame
		if is_instance_valid(box):
			bar.value = 1.0
			line.text = T("The Ledger is open.")
			var tw := box.create_tween()
			tw.tween_interval(1.2)
			tw.tween_property(box, "modulate:a", 0.0, 0.6)
			tw.tween_callback(func():
				box.queue_free()
				if is_instance_valid(then):
					then.modulate.a = 0.0
					then.visible = true
					then.create_tween().tween_property(then, "modulate:a", 1.0, 0.6))
	watch.call()
	return box


## Waits for the rules when they are still compiling behind the title, with a card that shows how far they are and
## about how long is left; then starts them. False when a wait is already under way (a second press).
func _rules_ready() -> bool:
	if Bridge.ready_ok or not Bridge.rules_loading():
		return true   # compiled already, or never behind the title (tests, --save): the first command starts them
	if _waiting:
		return false
	_waiting = true
	var layer := Control.new()
	layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ui.add_child(layer)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.6)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(dim)
	var mid := CenterContainer.new()
	mid.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(mid)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(560, 0)
	mid.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 10)
	panel.add_child(col)
	col.add_child(_heading(T("Waking the dead"), GOLD, Gothic.TITLE))
	var line := _para(T("The Ledger's rules are being read. This happens once each time the game starts."), BONE)
	col.add_child(line)
	var bar := _bar(GOLD)
	bar.custom_minimum_size = Vector2(520, 16)
	bar.max_value = 1.0
	bar.step = 0.0
	col.add_child(bar)
	var left := _para("", DIM)
	col.add_child(left)
	layer.modulate.a = 0.0
	layer.create_tween().tween_property(layer, "modulate:a", 1.0, 0.2)
	var t0 := Time.get_ticks_msec()
	var p0 := Bridge.rules_progress()
	while Bridge.rules_loading():
		var p := Bridge.rules_progress()
		bar.value = lerpf(bar.value, p, 0.2)
		var secs := (Time.get_ticks_msec() - t0) / 1000.0
		if p > p0 + 0.05 and secs > 1.0:   # the pace since the card opened gives the time left
			left.text = Gothic.pct(roundi(p * 100.0)) + "  ·  " + T("about %d s left" % maxi(1, ceili(secs * (1.0 - p) / (p - p0))))
		else:
			left.text = Gothic.pct(roundi(p * 100.0))
		await get_tree().process_frame
	bar.value = 1.0
	left.text = T("Setting the table…")
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var ok := Bridge.start()
	layer.queue_free()
	_waiting = false
	return ok


func _load_file(path: String) -> void:
	if path == "new":   # --save=new (dev): a fresh game, as New game on the title screen starts it
		await _new_game()
		return
	if not FileAccess.file_exists(path):
		_say("No file at " + path, BAD)
		return
	await _load_text(FileAccess.get_file_as_string(path))


## Opens the saved game: the main save, or the newest good copy when that is damaged or the rules turn it down.
func _continue() -> void:
	if not await _rules_ready():
		return
	var all := Saves.candidates()
	for i in all.size():
		Saves.refused = i > 0 and all[0].path == Saves.path()   # whole, but the rules turned it down
		if await _load_text(all[i].text, false, i == all.size() - 1):
			if i > 0 or all[i].fallback:
				var m := T("Your last save was damaged. This is the newest good one.")
				_say(m, GOLD)
				_log_line(m, "story")
			return


## Opens a save or a save code; false if it could not be. other: it is another game than the one on disk, which is then
## put aside when this one is first saved. loud: say what went wrong.
func _load_text(txt: String, other := true, loud := true) -> bool:
	txt = txt.strip_edges()
	if txt == "":
		_say(T("Nothing to load."), BAD)
		return false
	if not await _rules_ready():
		return false
	var st := _settings()
	if st.has("lang"):
		Bridge.call_cmd({"cmd": "lang", "v": str(st.lang)})
	var res: Dictionary
	if txt.begins_with("{"):
		res = Bridge.call_cmd({"cmd": "load_json", "save": txt})
	else:
		res = Bridge.call_cmd({"cmd": "load_code", "code": txt})
	var ok: bool = res.get("ok", false)
	if ok:
		_other_game = other
		_scrolls.clear()
		_at = ""
		_log.clear()
		_log_line(T("You open the Ledger on day %d." % int(res.state.day)), "story")
	if ok or loud:
		await _apply(res)
	return ok


# ======================================================================= the flow
## A click or a key on the fight's bar: in the turn-based fight one that comes too soon was meant for the fighter before.
func _tile_press(a: String, k = null) -> void:
	if _turns.fresh():
		await _press(a, k)


func _press(a: String, k = null) -> void:
	if a == _turns.ACT:
		_turns.tile(str(k))
		return
	if busy:
		_turns.keep(a, k)
		return
	if a == "keys":   # the page's "?": the keys are listed on the Options panel (the web game's list was never drawn here)
		_opts_tab = "Controls"
		_show_options()
		return
	if a == "lpopen" and not opts.has("hunt"):
		Sound.play("click")
		_ending_open()
		return
	if a == "nightpick":
		Sound.play("click")
		_ui.add_child(NightPick.new(self, int(str(k))))
		return
	_last_ak = "%s:%s" % [a, "" if k == null else str(k)]
	_save_now()   # what was done in town a moment ago, before this press perhaps leaves it
	Sound.play("click")   # a turned page under every press (recorded; quiet)
	if a == "plogexp":
		_export_plog()
		return
	if not _test_run():   # the log's last line is the press that went wrong (a release build reports no script errors)
		print("%.1f %s: %s %s" % [Time.get_ticks_msec() / 1000.0, _place_now(), a, "" if k == null else str(k)])
	var res := Bridge.press(a, k)
	if res.get("other", false):   # New Game+, or a new game from the Ledger: the one before is put aside
		_other_game = true
		_scrolls.clear()
		_at = ""
		_log.clear()
	await _apply(res)
	while not busy and not _turns.late.is_empty():   # what was pressed while the foes still moved
		var l: Array = _turns.late.pop_front()
		await _press(l[0], l[1])


## The play log as a file to share, where the player will find it (the web page downloaded it).
func _export_plog() -> void:
	var r := Bridge.call_cmd({"cmd": "plog"})
	var where := ""
	if r.get("ok", false):
		for dir in [OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS), ProjectSettings.globalize_path("user://")]:
			var p: String = str(dir).path_join("ledger-play-log-day%d.json" % int(r.data.day))
			if str(dir) != "" and Saves.put(p, str(r.data.text)):
				where = p
				break
	if where == "":
		_say(T("The play log could not be written."), BAD)
		return
	_say(T("Play log saved.") + " " + where, OK)
	if not _test_run():
		OS.shell_show_in_file_manager(where)


func _apply(res: Dictionary) -> void:
	if not res.get("ok", false):
		_say(str(res.get("error", "Something went wrong.")), BAD)
		if typeof(res.get("state")) != TYPE_DICTIONARY:
			return
	_ending_drop()
	if _title and is_instance_valid(_title) and typeof(res.get("state")) == TYPE_DICTIONARY:
		_title.queue_free()   # R84: a game is open: the title goes
		_title = null
		_sheet.visible = true
		_speed_btn.visible = true
	var prev_mode := str(state.get("mode", ""))
	var prev_room := int(state.get("run", {}).get("room", -1)) if state.has("run") else -1
	var prev_turn := int(state.get("run", {}).get("turn", -1)) if state.has("run") else -1
	var was := _where()
	state = res.get("state", {})
	if _where() != was and _say_tw:   # what was said belonged to the page before
		_say_tw.kill()
		_toast.modulate.a = 0.0
	_sync_locale(str(state.get("lang", _menu_lang)))
	if opts.has("wx") and state.get("wx") is Dictionary:   # R88: --wx=KIND[,SEASON] shows that weather (for shots)
		var wk := str(opts.wx).split(",")
		state.wx["k"] = wk[0]
		state.wx["name"] = wk[0].capitalize()
		state.wx["seen"] = true
		if wk.size() > 1:
			state.wx["season"] = wk[1]
	var mode := str(state.get("mode", "town"))
	var events: Array = res.get("events", [])
	for ev in events:
		if ev.get("t") == "sfx":
			_sfx_heard += 1
	Sound.set_music(state.get("music", {}))
	busy = true
	_set_acts_enabled(false)
	_turns.begin(state, events)
	if mode == "night" and _night == null:   # down into a gate, or a save written there
		busy = false
		_night_walk()
		return
	if mode == "night" and prev_mode != "battle":   # something pressed on the Options panel: the walk goes on as it was
		busy = false
		return
	if mode == "night":   # a fight of the trial night is over: the last blows, then back to the walk
		arena.set_fx(state.get("fx", {}))
		await arena.play(events, speed, func(ev): _log_line(ev.m, ev.c, str(ev.get("b", ""))))
		for f in arena.figures.values():   # the field stands as the last blow left it until the dark takes it (night.gd)
			f.clear_intent()
		arena.set_target("")
		busy = false
		_turns.settled()
		_set_battle_ui(false)
		_night_ui()
		_hide_banner()
		if _night.real.is_empty():
			Bridge.keep_log(_night_notes)
		await _night.fought(state.night)
		return
	var intro := {}
	var gate := -1
	if state.has("run") and mode != "town":
		gate = Arena.place_theme(str(state.run.get("place", "gate")), int(state.run.di))
	var new_room := mode == "battle" and (prev_mode != "battle" or int(state.run.room) != prev_room)
	if new_room:
		if prev_mode in ["battle", "raise", "siege"]:   # (a siege: from over the town down to its wall)
			await _fade_veil(1.0, 0.22)
		var nth := _night.rules.at if _night else int(state.run.room)   # by night the room you stand in (the rules count no rooms there)
		arena.set_theme(gate, bool(state.run.get("night", false)), int(opts.get("dress", 1 + nth + 7 * int(state.get("day", 0)))))   # every room dressed its own way
		var r0: Dictionary = state.get("run", {})
		if bool(r0.get("boss", false)) and not (opts.has("smoke") or opts.has("hunt")):
			for e in state.get("foes", []):
				if e.get("boss", false):
					intro = e   # R111: it waits unseen in its dark lair until its entrance
					arena.intro_key = str(e.key)
					break
		# the new room's foes rise after the old ones are gone; the log tells what happened on the way in
		for ev in events:
			if ev.t == "log":
				_log_line(ev.m, ev.c, str(ev.get("b", "")))
			elif ev.t == "sfx":
				Sound.play(str(ev.k))
		arena.sync(state)
		_insp_refresh()
		_fade_veil(0.0, 0.35)
		if not opts.has("shot"):
			arena.enter_move()   # R101: the camera comes down onto the new room
		var r: Dictionary = state.get("run", {})
		if bool(r.get("boss", false)):
			if intro.is_empty():   # (else R97: the boss's entrance, once the fight's own screen is up: the end of this function)
				_show_banner(T("Boss"), BAD)
		elif _night:
			pass
		elif int(r.get("rooms", 0)) == 1 or str(r.get("place", "")) == "siege":   # a floor or a depth: its own name says more than "Room 1/1"
			_show_banner(str(r.get("gate", "")), GOLD, true)
		elif int(r.get("rooms", 0)) > 0:
			_show_banner(T("Room %d/%d" % [int(r.get("room", 0)) + 1, int(r.get("rooms", 0))]), GOLD, true)
	else:
		arena.set_fx(_turns.fx(state))
		for i in range(1, events.size()):   # R118: the line before the cue tells of it: the banner comes with that line, right after the blow
			if str(events[i].get("kind", "")) == "broke":
				events[i - 1]["broke"] = str(events[i].o.move)
		await arena.play(events, speed, func(ev):
			_log_line(ev.m, ev.c, str(ev.get("b", "")))
			if ev.has("broke"):
				_show_banner(T(ev.broke + " broken"), GOLD, true))
		for ev in events:
			if str(ev.get("kind", "")) == "phase" and str(ev.get("k", "")) == arena._lair_key and arena._lair_key != "":
				_show_banner(T("Second phase"), BAD, true)   # R111
				break
		if prev_mode == "battle":   # after the fight fx still holds its last blow: every press on the next page showed it again
			arena.numbers(_turns.fx(state))
		if mode == "town" or mode == "siege":   # a night can end on the siege page, its gate's room still standing
			arena.set_theme(-1)   # before the sync, which gives the yard its sky, its light and its sounds
			_hide_banner()   # "Room 1/4" or the boss's card must not hang over the town after a quick flight
		arena.sync(state)
		_insp_refresh()
		var wxs: Dictionary = state.get("wx", {}) if state.get("wx") is Dictionary else {}
		if mode == "battle" and str(wxs.get("k", "")) == "storm" and state.has("run"):   # R88: the storm's blow
			var turn := int(state.run.get("turn", 0))
			if turn != prev_turn and turn > 0 and turn % maxi(1, int(wxs.get("every", 3))) == 0:
				arena.lightning(true)
		if prev_mode == "battle" and mode == "raise":
			_show_banner(T("Victory"), GOLD)
			Sound.sting("victory")   # A7: a few bars of a victory theme over the room's music
			_loot_fly()
		elif prev_mode != "defeat" and mode == "defeat":
			_show_banner(T("Defeat"), BAD)
			Sound.sting("defeat")
	busy = false
	_turns.settled()
	if (mode == "town" or state.get("keep", false)) and prev_mode != mode:
		_autosave()
	elif mode == "town":
		_save_soon()   # points spent, things bought, tips closed: Continue brings those back too
	if state.get("say") is Dictionary:
		_say(str(state.say.m), {"ok": OK, "bad": BAD}.get(str(state.say.c), BONE))
		if state.say.get("here", false):
			_say_at(_pressed_btn())
	if state.has("tale") and (opts.has("tale") or not _test_run()):
		_ending_open("due")
		return
	if state.get("lastpage", false) and (opts.has("ending") or opts.get("at") == "ending" or not _test_run()):   # the book lies open
		_ending_open()
		return
	_draw_hud()
	if not intro.is_empty():   # R97, R111: the boss's entrance and its title card; no presses until done (a click skips)
		busy = true
		var nm := str(intro.get("name", T("Boss")))
		if opts.has("introshot"):   # --introshot=PATH,SEC[;PATH,SEC]: pictures of the boss's entrance as it plays
			for spec in str(opts.introshot).split(";", false):
				var ps := spec.split(",")
				get_tree().create_timer(float(ps[1]) if ps.size() > 1 else 1.0, true, false, true).timeout.connect(func():
					await RenderingServer.frame_post_draw
					get_viewport().get_texture().get_image().save_png(ps[0]))
		await arena.boss_intro(str(intro.get("key", "")), func(): _boss_card(nm))
		busy = false


## R111: each place's boss lair: its ring, its two fires and its set piece; the second phase reddens it, the boss's
## death puts it out, and the next room clears it. The cues and the titles are there.
func _lair_check() -> String:
	var t0: int = arena._theme
	var sun0: Color = arena._sun.light_color
	var fog0: Color = arena._env.fog_light_color
	var f := Figure.new()
	arena.add_child(f)
	f.home = Vector3(2.0, 0, -0.6)
	f.position = f.home
	f.build({"key": "lairtest", "side": "foe", "kind": "Bones", "role": "reaper", "mat": ["bone", "#cfc4a8"], "hp": 10, "max": 10, "boss": true}, arena.cam.global_transform.basis)
	arena.figures["lairtest"] = f
	var err := ""
	for g in [0, 1, 2, 3, 4, 5, 6, 10, 11, 12]:
		arena._theme = g
		arena._lair_build("lairtest", f.home, true)
		var parts: int = arena._lair.find_children("*", "MeshInstance3D", true, false).size()
		if arena._lair_fires.size() != 2 or parts < 14:
			err = "the boss lair of place %d has %d fires and %d parts" % [g, arena._lair_fires.size(), parts]
		arena._lair_light(1.0, 0.01)
		arena.boss_phase("lairtest", true)
		if arena._lair_state != "wrath" or arena._aura == null:
			err = "a second phase did not turn the lair of place %d" % g
		arena.lair_dead(true)
		if arena._lair_state != "dead" or arena._aura != null:
			err = "the lair of place %d did not die with its boss" % g
		arena._lair_clear()
		if arena._lair != null or err != "":
			break
	arena.figures.erase("lairtest")
	f.free()
	arena._theme = t0
	arena._sun.light_color = sun0
	arena._env.fog_light_color = fog0
	if err != "":
		return err
	for cue in Sound.CUE_WAIT:
		if not ResourceLoader.exists(Sound.MUSIC_DIR + cue + ".ogg"):
			return "the %s cue is missing" % cue
	for b in BOSS_TITLES:
		if boss_title(b) == "" or (state.get("lang", "en") == "tr" and T(BOSS_TITLES[b]) == BOSS_TITLES[b]):
			return "%s has no title" % b
		if preload("res://scripts/kaykit.gd").boss_of(b).is_empty() and preload("res://scripts/kaykit.gd").creature_of(b, "") == "":   # O7b
			return "%s has no body of its own" % b
	return ""


## R110: the pack bodies move as they should: each weapon brings its own blows (a bow or a crossbow shoots, a shield-
## bearer holds its shield up in a fight), a blow fades back into the stance, a fallen skeleton gets up where it lies and
## a walk at the valley's pace becomes a run.
func _anim_check() -> String:
	var box := Node3D.new()
	add_child(box)
	var rigs: Array = []
	for i in 24:
		var r = ModelS.new()
		box.add_child(r)
		r.build({"key": "anim%d" % i, "kind": "Test", "role": ["striker", "vanguard", "reaper"][i % 3], "mat": ["bone", "#cfc4a8"]}, Color(0.8, 0.78, 0.7), false)
		rigs.append(r)
	var archer = ModelS.new()
	box.add_child(archer)
	archer.build({"key": "anim-r", "kind": "Test", "role": "striker", "mat": ["wood", "#6a5a40"]}, Color(0.5, 0.4, 0.3), true)
	var err := ""
	if not rigs[0].animated():
		box.queue_free()
		return ""   # the models are not there
	if not archer.is_ranged():
		err = "a bow-carrying foe does not shoot"
	if rigs.filter(func(r): return r.is_ranged()).is_empty():
		err = "no skeleton of yours carries a crossbow and shoots"
	var shield: Array = rigs.filter(func(r): return r._ready == "guard_shield")
	if shield.is_empty():
		err = "no shield-bearing vanguard holds its shield up"
	for r in rigs:
		r.set_ready(true)
	var a = rigs[1]
	var b = rigs[3]
	a.swing(0.3)
	b.collapse()
	var picked: String = a._act
	if picked == "" or not picked in a._moves:
		err = "a blow played no move of its weapon (%s)" % picked
	await get_tree().create_timer(0.3).timeout
	if not b.get_up():
		err = "a fallen skeleton does not get up where it lies"
	var w = rigs[2]
	w.stride(true, 2.6)
	if str(w._ap.current_animation) != "run":
		err = "a walk at the valley's pace is not a run (%s)" % w._ap.current_animation
	await get_tree().create_timer(2.2).timeout
	if a._act != "" or str(a._ap.current_animation) != a._idle:
		err = "a blow did not fade back into the stance (%s, %s)" % [a._act, a._ap.current_animation]
	if b.scattered() or str(b._ap.current_animation) != b._idle:
		err = "a skeleton that got up does not stand in its stance (%s)" % b._ap.current_animation
	box.queue_free()
	if err == "":
		print("anims: blows by weapon, %d shooters, %d shields, getting up, running" % [rigs.filter(func(r): return r.is_ranged()).size() + 1, shield.size()])
	return err


## Blows that overlap (fast speeds, many attackers) leave a fighter where it stood: its body on its ring, facing its own
## way, and a new place given in mid-step is the one it ends on.
func _place_check() -> String:
	var figs: Array = []
	for gap in [2, 4, 6]:   # frames between the blows
		var f := Figure.new()
		add_child(f)
		f.build({"key": "place%d" % gap, "side": "foe", "kind": "Bones", "role": "striker", "mat": ["bone", "#cfc4a8"], "hp": 10, "max": 10}, Basis.IDENTITY)
		figs.append([f, gap, f._body.rotation_degrees.y])
	var at := Vector3(1, 0, 1)
	for i in 60:
		for e in figs:
			if i % int(e[1]) == 0:
				if i % 12 == 0:
					e[0].lunge_to(Vector3(-3, 0, 2), 0.3)
				e[0].flash()
				e[0].knock(Vector3(-3, 0, 1), 0.3)
			if i == 59:
				e[0].home = at
				e[0].create_tween().tween_property(e[0], "position", at, 0.1)   # as arena.sync moves it
		await get_tree().create_timer(1.0 / 60.0).timeout
	await get_tree().create_timer(0.8).timeout
	var err := ""
	for e in figs:
		var b: Node3D = e[0]._body
		if b.position.length() > 0.01 or absf(wrapf(b.rotation_degrees.y - e[2], -180.0, 180.0)) > 1.0 or not e[0].position.is_equal_approx(at):
			err = "after overlapping blows a body stands %s off its ring, turned %.0f for %.0f, its place %s for %s" % [b.position, b.rotation_degrees.y, e[2], e[0].position, at]
		e[0].free()
	if err == "":
		print("places: overlapping blows leave a fighter where it stood")
	return err


## R101: for every side size up to 14 and every split of front and back rows, each fighter stands inside the room's
## floor and at least a body's width from every other.
## R115: the fight's screen: every fighter stands clear of the bar, each folded group opens its tray inside the window,
## the log comes and goes, and the side panels of the other screens are away.
func _fight_check() -> String:
	await get_tree().process_frame
	await get_tree().process_frame
	var vs := _ui.size
	var had_log := arena.log_open
	for log_on in [false, true]:
		if arena.log_open != log_on:
			_toggle_log()
		if _log_panel.visible != log_on:
			return "the log does not follow its button"
		var right := _log_panel.global_position.x if log_on else vs.x
		for k in arena.figures:
			var f = arena.figures[k]
			var p: Vector2 = arena.cam.unproject_position(f.home)
			if p.x < 0 or p.x > right or p.y < 0 or p.y > _vitals.global_position.y:
				return "%s stands at %s, off the open field (log %s, view %s by %s, window %s)" % [k, p, log_on, arena.cam_size, arena._view_off, get_viewport().get_visible_rect().size]
	if arena.log_open != had_log:
		_toggle_log()
	var terr := _turn_check()
	if terr != "":
		return terr
	if _hero_box.is_visible_in_tree() or _chips.is_visible_in_tree() or not _vitals.visible or not _pips.visible:
		return "the wrong panels show in a fight"
	if not Rect2(Vector2.ZERO, vs).encloses(_acts_panel.get_global_rect()):
		return "the action bar %s does not fit %s" % [_acts_panel.get_global_rect(), vs]
	for g in _trays:
		await _open_tray(g)
		if not Rect2(Vector2.ZERO, vs).encloses(_trays[g].get_global_rect()):
			return "the %s tray %s does not fit %s" % [g, _trays[g].get_global_rect(), vs]
	_open_tray("")
	return ""


## The right mouse button held and dragged turns the view all the way round: a full army and its foes stay on the open
## field from every side, whatever is tall between them and the camera is away, and a double click turns it back.
func _turn_check() -> String:
	var mouse := func(e: InputEventMouse, rel := Vector2.ZERO, twice := false) -> void:
		if e is InputEventMouseButton:
			e.button_index = MOUSE_BUTTON_RIGHT
			e.pressed = rel == Vector2.ONE
			e.double_click = twice
		else:
			e.relative = rel
			e.button_mask = MOUSE_BUTTON_MASK_RIGHT
		e.position = _ui.size * Vector2(0.5, 0.4)
		get_viewport().push_input(e, true)
	var home := arena.cam.global_transform
	var units: Array = range(20).map(func(i): return {"key": "u%d" % i, "side": "ally" if i < 14 else "foe", "row": "f" if i % 2 else "b"})
	var all: Array = arena.layout(units.slice(0, 14)).values() + arena.layout(units.slice(14)).values()
	mouse.call(InputEventMouseButton.new(), Vector2.ONE)
	for step in 24:
		mouse.call(InputEventMouseMotion.new(), Vector2(-50, 0))
		var from := arena.cam.global_basis.z
		if absf(angle_difference(arena.cam.rotation.y, deg_to_rad(15.0 * (step + 1)))) > 0.01:
			return "a drag did not turn the view (%s at step %d)" % [arena.cam.rotation_degrees, step]
		for at in all:
			var p: Vector2 = arena.cam.unproject_position(at)
			if p.x < 0 or p.x > _ui.size.x or p.y < 0 or p.y > _vitals.global_position.y:
				return "turned %d degrees, one at %s stands at %s, off the open field" % [15 * (step + 1), at, p]
		for s in arena._sides:
			if is_instance_valid(s[0]) and s[0].visible and s[1].any(func(w): return w.dot(Vector2(from.x, from.z)) > 0.3):
				return "turned %d degrees, a wall stands before the fight" % (15 * (step + 1))
	mouse.call(InputEventMouseMotion.new(), Vector2(90, 5000))
	mouse.call(InputEventMouseButton.new())
	var tilt := arena.cam.rotation_degrees.x
	mouse.call(InputEventMouseMotion.new(), Vector2(90, 0))
	if absf(tilt - Arena.TILT_HIGH) > 0.1 or absf(arena.cam.rotation_degrees.y + 27.0) > 0.1:
		return "the view tilts to %s, or turns with the button let go" % arena.cam.rotation_degrees
	mouse.call(InputEventMouseButton.new(), Vector2.ONE, true)
	mouse.call(InputEventMouseButton.new())
	if not arena.cam.global_transform.is_equal_approx(home):
		return "a double click did not turn the view back"
	print("turn: the fight from every side")
	return ""


func _layout_check() -> String:
	for n in range(1, 15):
		for nf in range(0, n + 1):
			for side in ["ally", "foe"]:
				var us: Array = []
				for i in n:
					us.append({"key": "u%d" % i, "side": side, "row": "f" if i < nf else "b"})
				var pos: Dictionary = arena.layout(us)
				var ps := pos.values()
				for i in ps.size():
					var p: Vector3 = ps[i]
					if absf(p.x) > 5.9 or absf(p.x) < 1.0 or p.z < -3.7 or p.z > 3.4 or (side == "foe") != (p.x > 0):
						return "a %s side of %d (%d in front) stands one at %s, off its half of the floor" % [side, n, nf, p]
					for j in range(i + 1, ps.size()):
						if Vector2(p.x, p.z).distance_to(Vector2(ps[j].x, ps[j].z)) < 0.95:
							return "a %s side of %d (%d in front) stands two at %s and %s" % [side, n, nf, p, ps[j]]
	var king: Dictionary = arena.layout([{"key": "k", "side": "foe", "row": "f", "boss": true}, {"key": "g", "side": "foe", "row": "f"}])
	if king.g.x - king.k.x < 1.0:
		return "a boss at %s hides its guard at %s" % [king.k, king.g]
	return ""


## R66: the arena fades through black between rooms.
func _fade_veil(a: float, t: float) -> void:
	if opts.has("smoke") or opts.has("hunt"):
		_veil.color.a = 0.0
		return
	if _veil_tw != null:
		_veil_tw.kill()   # the last asked for wins; who waits for the other one is not left waiting
	var tw := create_tween()
	_veil_tw = tw
	tw.tween_property(_veil, "color:a", a, t)
	await get_tree().create_timer(t).timeout
	if _veil_tw == tw:
		tw.kill()
		_veil.color.a = a


## R66: a big word across the arena (Victory, Defeat, the room or the boss), swelling in and fading away.
## R111: a boss's title, under its name. Proper names stay as they are in Turkish; the titles are translated.
const BOSS_TITLES := {
	"The Rat King": "Lord of the Gnawing Dark", "The Crypt Warden": "Keeper of the Drowned Keys",
	"The Ember Knight": "Last Oath of the Barrow", "The Bishop of Teeth": "Shepherd of the Hollow Choir",
	"The Orchard Mother": "She Who Grafts the Dead", "The Pale Sovereign": "Crown of the Ashen Court",
	"The Hunger": "What the Abbey Kept Below", "The Plague Matriarch": "Mother of the Teeming Brood",
	"The Drowned Abbot": "Who Prays Beneath the Water", "The Cinder Wyrm": "The Barrow's Burning Heart",
	"The Choir Eternal": "A Hymn That Will Not End", "The Rootking": "Older Than the Orchard",
	"The Nameless Sovereign": "The Throne Before the Throne",
}
var _card: Control
var _card_tw: Tween

static func boss_title(nm: String) -> String:
	for b in BOSS_TITLES:   # a boss's name can carry more (a curse's or a rank's word): its base name finds the title
		if nm == b or nm.ends_with(" " + b.trim_prefix("The ")) or nm.contains(b):
			return BOSS_TITLES[b]
	return ""


## R111: the boss's title card: a dark band across the room with thin gold rules, "Boss" small above, its name large
## and its title in a slanted hand under it. It comes in wide and settles, holds, and fades.
func _boss_card(nm: String) -> void:
	if _card and is_instance_valid(_card):
		_card.queue_free()
	if _card_tw and _card_tw.is_valid():
		_card_tw.kill()
	var room_w := _ui.size.x
	if _sheet and _sheet.visible and _sheet.global_position.x > 400:
		room_w = _sheet.global_position.x
	var w := minf(room_w - 40.0, 1000.0)
	_card = Control.new()
	_card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_card.size = Vector2(w, 190)
	var top := minf(_ui.size.y * 0.64, _vitals.position.y - 170.0)   # under the boss, never over its face
	_card.position = Vector2((room_w - w) / 2.0, top)
	_ui.add_child(_card)
	var band := TextureRect.new()   # the band: dark in the middle, gone at both ends
	var g := Gradient.new()
	g.set_color(0, Color(0, 0, 0, 0))
	g.add_point(0.22, Color(0.02, 0.01, 0.01, 0.78))
	g.add_point(0.78, Color(0.02, 0.01, 0.01, 0.78))
	g.set_color(g.get_point_count() - 1, Color(0, 0, 0, 0))
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.width = 256
	gt.height = 4
	band.texture = gt
	band.stretch_mode = TextureRect.STRETCH_SCALE
	band.size = _card.size
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_card.add_child(band)
	var gg := Gradient.new()
	gg.set_color(0, Color(Gothic.GOLD, 0))
	gg.add_point(0.5, Color(Gothic.GOLD, 0.9))
	gg.set_color(gg.get_point_count() - 1, Color(Gothic.GOLD, 0))
	for y in [6.0, 182.0]:   # the gold rules, bright at the middle
		var ln := TextureRect.new()
		var lt := GradientTexture2D.new()
		lt.gradient = gg
		lt.width = 256
		lt.height = 2
		ln.texture = lt
		ln.stretch_mode = TextureRect.STRETCH_SCALE
		ln.size = Vector2(w * 0.8, 2)
		ln.position = Vector2(w * 0.1, y)
		ln.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_card.add_child(ln)
	var over := Label.new()
	over.text = "\u2014  " + Gothic.upper(T("Boss")) + "  \u2014"
	over.add_theme_font_override("font", Gothic.heading_font())
	over.add_theme_font_size_override("font_size", Gothic.NAME)
	over.add_theme_color_override("font_color", Gothic.GOLD)
	over.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	over.size = Vector2(w, 30)
	over.position = Vector2(0, 16)
	_card.add_child(over)
	var name_l := Label.new()
	name_l.text = nm
	name_l.add_theme_font_override("font", Gothic.heading_font())
	name_l.add_theme_font_size_override("font_size", clampi(int(1700.0 / maxf(8.0, nm.length())), 40, 76))
	name_l.add_theme_color_override("font_color", Color("e8d9bd"))
	name_l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.95))
	name_l.add_theme_constant_override("outline_size", 12)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	name_l.size = Vector2(w, 90)
	name_l.position = Vector2(0, 44)
	_card.add_child(name_l)
	var title := boss_title(nm)
	if title != "":
		var tl := Label.new()
		tl.text = T(title)
		var fv := FontVariation.new()   # a slanted hand: the body face, leaned
		fv.base_font = Gothic.body_font()
		fv.variation_transform = Transform2D(Vector2(1, 0), Vector2(0.22, 1), Vector2.ZERO)
		tl.add_theme_font_override("font", fv)
		tl.add_theme_font_size_override("font_size", Gothic.TITLE)
		tl.add_theme_color_override("font_color", Color("c0574a"))
		tl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		tl.add_theme_constant_override("outline_size", 6)
		tl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		tl.size = Vector2(w, 40)
		tl.position = Vector2(0, 134)
		_card.add_child(tl)
	_card.pivot_offset = _card.size / 2.0
	_card.scale = Vector2(1.12, 1.0)
	_card.modulate.a = 0.0
	name_l.visible_ratio = 0.0
	_card_tw = create_tween()
	_card_tw.set_parallel(true)
	_card_tw.tween_property(_card, "modulate:a", 1.0, 0.25)
	_card_tw.tween_property(_card, "scale", Vector2.ONE, 0.6).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	_card_tw.tween_property(name_l, "visible_ratio", 1.0, 0.45)
	_card_tw.chain().tween_interval(2.6)
	_card_tw.chain().tween_property(_card, "modulate:a", 0.0, 0.6)
	var c := _card
	_card_tw.chain().tween_callback(func(): if is_instance_valid(c): c.queue_free())


## R111: during a boss's entrance a click or a key skips to the fight (the presses themselves stay blocked until then).
func _input(e: InputEvent) -> void:
	if _turning:   # the camera follows the hand, over the panels too, until the button is let go
		if e is InputEventMouseMotion:
			_turning = e.button_mask & MOUSE_BUTTON_MASK_RIGHT != 0 and _turned_place() != null
			if _turning:
				_turned_place().turn_by(e.relative)
				get_viewport().set_input_as_handled()
		elif e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_RIGHT and not e.pressed:
			_turning = false
	if e is InputEventMouseButton and e.pressed:
		_scroll_gen += 1   # the player has the page now
		var shut := get_viewport().gui_get_hovered_control() as Button
		if e.button_index == MOUSE_BUTTON_LEFT and shut != null and shut.disabled and shut.tooltip_text != "":   # a shut button, pressed: it says why
			_say(shut.tooltip_text, BAD)
			_say_at(shut)
	if arena and arena.intro_on and e.is_pressed() and not e.is_echo() and (e is InputEventMouseButton or e is InputEventKey):
		if e is InputEventMouseButton and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			return
		arena.skip_intro()
	if e is InputEventKey and e.pressed and e.keycode in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE] and _opts_layer == null and not state.is_empty():
		var f := get_viewport().gui_get_focus_owner()   # B7: the page's own key, not a second press of the button clicked last
		if f is Button and not _guide.is_ancestor_of(f):
			f.release_focus()


var _banner_n := 0   # counts the banners shown and put away

func _hide_banner() -> void:
	_banner_n += 1
	if _banner_tw and _banner_tw.is_valid():
		_banner_tw.kill()
	if _banner:
		_banner.visible = false
	if _card_tw and _card_tw.is_valid():   # its last step holds the card
		_card_tw.kill()
	if _card and is_instance_valid(_card):
		_card.queue_free()
	_card = null


func _show_banner(txt: String, c: Color, small := false, over := "") -> void:
	if _banner == null:
		_banner = Label.new()
		_banner.add_theme_font_override("font", Gothic.heading_font())
		_banner.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		_banner.add_theme_constant_override("outline_size", 14)
		_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_banner.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_banner.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
		_ui.add_child(_banner)
	if _banner_tw and _banner_tw.is_valid():
		_banner_tw.kill()
	_banner.visible = false
	_banner_n += 1
	var mine := _banner_n
	await get_tree().process_frame   # after the page is drawn, so the banner knows where the panel is
	if mine != _banner_n:   # home, or another banner, in that one frame
		return
	_banner.text = txt
	var fs := 46 if small else 86
	if over != "":   # R97: a name under a small word (the boss): the name sized to fit
		_banner.text = Gothic.upper(over) + "\n" + txt
		fs = clampi(int(1500.0 / maxf(8.0, txt.length())), 40, 72)
	_banner.add_theme_font_size_override("font_size", fs)
	_banner.add_theme_color_override("font_color", c)
	_banner.size = Vector2(900, 220 if over != "" else 140)
	var room_w := _ui.size.x   # centred over the arena, left of the page panel when it is open
	if _sheet and _sheet.visible and _sheet.global_position.x > 400:
		room_w = _sheet.global_position.x
	var top := _ui.size.y * 0.16
	if _guide != null:
		top = maxf(top, _guide.card_bottom() + 12.0 - (_banner.size.y - fs * 1.2 * (2 if over != "" else 1)) / 2.0)   # below the guide's card, not over its buttons
	if _turns.on():   # below the faces and a message of two lines
		top = maxf(top, _turns.under() + 74.0 - (_banner.size.y - fs * 1.2 * (2 if over != "" else 1)) / 2.0)
	_banner.position = Vector2((room_w - 900) / 2.0, top)
	_banner.pivot_offset = _banner.size / 2.0
	_banner.scale = Vector2(1.25, 1.25)
	_banner.modulate.a = 0.0
	_banner.visible = true
	_banner_tw = create_tween()
	_banner_tw.set_parallel(true)
	_banner_tw.tween_property(_banner, "modulate:a", 1.0, 0.18)
	_banner_tw.tween_property(_banner, "scale", Vector2.ONE, 0.32).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_banner_tw.chain().tween_interval(1.1 if small else (2.6 if over != "" else 1.7))
	_banner_tw.chain().tween_property(_banner, "modulate:a", 0.0, 0.5)


var _save_due := 0   # counts up with each change in town still to be written; 0 for none

## Town changes are written a moment after the last press, so a quick row of presses writes the save once; the title,
## leaving the game and the next press write what is still due first (_save_now).
func _save_soon() -> void:
	_save_due += 1
	var mine := _save_due
	await get_tree().create_timer(0.5).timeout
	if mine == _save_due:
		_save_now()


func _save_now() -> void:
	if _save_due > 0 and state.get("mode") == "town":
		_autosave()
	_save_due = 0


var _other_game := false    # the game in play is not the one on disk: the first save puts that one aside
var _save_failed := false

## Test runs never write over the player's own save (R108: nor the --times run).
func _test_run() -> bool:
	return ["smoke", "shot", "hunt", "listen", "times"].any(func(k): return opts.has(k))


func _autosave() -> void:
	if _test_run():
		return
	Bridge.keep_notes()
	var res := Bridge.call_cmd({"cmd": "export", "nocode": true})
	var ok: bool = res.get("ok", false) and Saves.write(str(res.data.save), _other_game)
	if ok:
		_other_game = false
	elif not _save_failed:   # said once, not after every press
		_say(T("The game could not be saved. Your last save is safe. Check that the disk has room."), BAD)
	_save_failed = not ok


func _on_unit(key: String) -> void:
	if _turns.unit(key):
		return
	if busy or state.get("mode") != "battle":
		return
	for f in state.get("foes", []):
		if str(f.key) == key and f.hp > 0:
			await _press("target", key)
			return
	if _powers.has(key):   # R115: an elder that wears its gold sign uses its power
		await _press(str(_powers[key].a), _powers[key].k)


var _turning := false   # the right button is held on the field: moving the mouse turns the camera

func _turned_place() -> Node3D:   # what the player's turn moves: the night's floor, or the field and the maps (null: the last page)
	if _ending != null:
		return null
	return (_night.place if _night != null else null) if state.get("mode") == "night" else arena


func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_RIGHT:
		_turning = not e.double_click
		if e.double_click and _turned_place() != null:   # twice: back to the view's own angle
			_turned_place().turn_home()
		return
	if e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		if _ending != null:   # its picture does not zoom, nor the page behind it
			return
		if state.get("mode") == "night":
			_night.wheel(0.92 if e.button_index == MOUSE_BUTTON_WHEEL_UP else 1.08)
			return
		arena.zoom_by(0.9 if e.button_index == MOUSE_BUTTON_WHEEL_UP else 1.1)   # the wheel brings the field closer
		return
	if e is InputEventKey and e.pressed and not e.echo and e.keycode == KEY_F11:
		var fs := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if fs else DisplayServer.WINDOW_MODE_FULLSCREEN)
		_save_setting("fullscreen", not fs)
		return
	if state.get("mode") == "night" and e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		_night.click()
		return
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		arena.end_raisings()   # R117
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT and _tray_open != "":
		_open_tray("")
	if e is InputEventKey and e.pressed and not e.echo and e.keycode == KEY_ESCAPE and _tray_open != "" and _opts_layer == null:
		_open_tray("")
		get_viewport().set_input_as_handled()
		return
	if e is InputEventKey and e.pressed and (_turns.mine() and e.echo or not e.echo and _turns.key(e)):   # a key held down does nothing
		get_viewport().set_input_as_handled()
		return
	if e is InputEventKey and e.pressed and not e.echo and e.keycode == KEY_ESCAPE:
		_show_options()   # R87: Esc opens the Options panel and closes it again
		get_viewport().set_input_as_handled()
		return
	if (busy and not _turns.early) or not (e is InputEventKey) or not e.pressed or e.echo:
		return
	if _opts_layer and is_instance_valid(_opts_layer):
		return
	if _guide.covering() or e.ctrl_pressed or e.alt_pressed or e.meta_pressed:
		return
	if _ending != null:
		_ending.key(e)
		get_viewport().set_input_as_handled()
		return
	if state.get("mode") == "night":
		if _night.key(e):
			get_viewport().set_input_as_handled()
		return
	var key := str(_digit(e)) if _digit(e) >= 0 else OS.get_keycode_string(e.keycode)
	if state.get("mode") != "battle" and _page_key(e):
		return
	if state.get("mode") == "raise":   # between rooms: the doors by the numbers on them
		var doors := shown_doors()
		var i := int(key) - 1 if key.is_valid_int() else -1
		if i >= 0 and i < doors.size():
			_press("door", str(doors[i].get_meta("ak")).trim_prefix("door:"))
		else:
			arena.end_raisings()   # R117: a key with nothing else to do
		return
	if state.get("mode") != "battle":
		return
	if e.keycode == KEY_L:
		_toggle_log()
	elif _hot.has(key):
		var b: Button = _hot[key]
		if not b.disabled:
			b.pressed.emit()
	elif e.keycode == KEY_TAB:
		next_target(1)


func live_foes() -> Array:   # those that can be hit
	return state.get("foes", []).filter(func(f): return f.hp > 0 and f.get("reach", true))


func next_target(by: int) -> void:
	var live := live_foes()
	if live.size() > 1:
		var i: int = live.map(func(f): return str(f.key)).find(str(state.get("target", "")))
		_press("target", str(live[posmod(maxi(i, 0) + by if i >= 0 or by < 0 else 0, live.size())].key))


# ------------------------------------------------------------------ B7: the pages by key
## A number key's number, on the row or the pad, whatever Shift or the layout makes of it (-1: not one).
func _digit(e: InputEventKey) -> int:
	for c in [e.keycode, e.physical_keycode]:
		if c >= KEY_0 and c <= KEY_9:
			return c - KEY_0
		if c >= KEY_KP_0 and c <= KEY_KP_9:
			return c - KEY_KP_0
	return -1


## 1 to 0: one of the ten pages; Shift and a number: a part of it; Enter: what the page is for; Space: raise the dead;
## R: try again. True when the key was used.
func _page_key(e: InputEventKey) -> bool:
	var mode := str(state.get("mode", ""))
	var d := _digit(e)
	if mode == "town" and d >= 0:
		d = 10 if d == 0 else d
		var tabs := page_tabs("hsubs" if e.shift_pressed else "homes")
		if d <= tabs.size() and bool(tabs[d - 1].get("on", true)):
			_press("tab", tabs[d - 1].k)
		return true
	if e.shift_pressed:
		return false
	if e.keycode in [KEY_ENTER, KEY_KP_ENTER]:
		if mode == "town" and state.get("screens") is Dictionary and state.screens.has("board"):
			return _press_goal("||quest")
		return _press_btn(main_btn())
	elif (e.keycode == KEY_SPACE and mode == "raise") or (e.keycode == KEY_R and mode == "defeat"):
		return _press_btn(second_btn())
	return false


func page_tabs(what: String) -> Array:   # the ten pages ("homes"), or the parts of the one that is open ("hsubs")
	var scr: Dictionary = state.get("screens", {}) if state.get("screens") is Dictionary else {}
	return scr.get(what, {}).get("tabs", []).filter(func(t): return str(t.a) == "tab")


func main_btn() -> Button:   # what the page is for: Enter presses it
	match str(state.get("mode", "")):
		"town":
			return _first_btn(["dawnx", "raid", "enter", "nightpick"] + (["rest"] if int(state.get("watches", 1)) == 0 else []))
		"siege":
			return _first_btn(["siegego"])
		"defeat":
			return _first_btn(["town"])
		"raise":   # on to the next room, or home from the last one; where there are doors, their numbers choose
			if shown_doors().is_empty():
				return _first_btn(["descend", "town"])
	return null


func second_btn() -> Button:   # Space raises the dead, R tries again
	match str(state.get("mode", "")):
		"raise":
			return _first_btn(["raisebest", "raise", "raiseres"])
		"defeat":
			return _first_btn(["retry"])
	return null


func _press_btn(b: Button) -> bool:
	if b != null:
		b.pressed.emit()
	return b != null


func _first_btn(acts: Array) -> Button:
	for a in acts:
		var b := _shown_btn(a)
		if b:
			return b
	return null


func shown_doors() -> Array:   # the next room's doors on the page: cards, not Buttons, so _shown_btn does not see them
	return _sheet_box.find_children("*", "Control", true, false).filter(func(c): return str(c.get_meta("ak", "")).begins_with("door:") and c.is_visible_in_tree())


func _shown_btn(a: String) -> Button:   # the first button on the page that presses a, if it can be pressed now
	for b in _sheet_box.find_children("*", "Button", true, false):
		if str(b.get_meta("ak", "")).get_slice(":", 0) == a and not b.disabled and b.is_visible_in_tree():
			return b
	return null


func _press_first(acts: Array) -> bool:
	return _press_btn(_first_btn(acts))


## A goal's card: its page, the Board, or the Status under it, which the rail scrolls to and lights for a moment.
func _press_goal(k: String) -> bool:
	_press("goal", k)
	if k.ends_with("|status"):
		for c in _rail_box.get_children():
			if not c.find_children("*", "Button", true, false).filter(func(b): return str(b.get_meta("ak", "")).begins_with("alloc:")).is_empty():
				(_rail_box.get_parent() as ScrollContainer).scroll_vertical = int(c.position.y)
				var tw := create_tween()
				tw.tween_property(c, "modulate", Color(1.6, 1.4, 1.0), 0.12)
				tw.tween_property(c, "modulate", Color.WHITE, 0.5)
				break
	return true


# ------------------------------------------------------------------ B7: a page reopens where it was left
var _scrolls := {}   # page -> how far down it was
var _at := ""   # the page on screen
var _over := false   # the Board or the morning report lies over it
var _scroll_gen := 0

func _where() -> String:
	return "town|" + str(state.get("tab", "")) if state.get("mode") == "town" else "%s|%s" % [state.get("mode", ""), state.get("run", {}).get("room", "") if state.get("run") is Dictionary else ""]


func _keep_scroll() -> void:   # before the page is drawn: where is the reader, and where to?
	var sc: ScrollContainer = _sheet_box.get_parent()
	var now := _where()
	var scr: Dictionary = state.get("screens", {}) if state.get("screens") is Dictionary else {}
	var over: bool = scr.has("board") or scr.has("dnboard")
	var opened := over and not _over
	_over = over
	if now != _at:
		if _at.begins_with("town|"):
			_scrolls[_at] = sc.scroll_vertical
		_at = now
		_scroll_to(int(_scrolls.get(now, 0)))
	elif opened:
		_scroll_to(0)


func _scroll_to(y: int) -> void:   # the page may still be growing (its last blocks come a few frames later)
	_scroll_gen += 1
	var gen := _scroll_gen
	var sc: ScrollContainer = _sheet_box.get_parent()
	for i in 60:
		sc.scroll_vertical = y
		await get_tree().process_frame
		if gen != _scroll_gen or not is_instance_valid(sc):   # another page, or the player or the guide scrolled meanwhile
			return
		if i > 0 and sc.scroll_vertical >= y:
			return


# ======================================================================= drawing the HUD
var _log_turn := -1

func _log_line(m: String, c: String, bar := "") -> void:   # R76: each line led by its sign, numbers picked out, a rule between turns; bar: its words over the fight
	var col: Color = {"bad": BAD, "ok": OK, "story": GOLD, "down": BAD}.get(c, BONE)
	var turn := int(state.get("run", {}).get("turn", -1)) if str(state.get("mode", "")) == "battle" else -1
	if turn > 0 and turn != _log_turn:
		_log_turn = turn
		_log.append_text("\n[center][color=#%s][font_size=15]~  %s  ~[/font_size][/color][/center]\n" % [GOLD.darkened(0.15).to_html(false), Gothic.upper(T("Turn %d" % turn))])
	if bar != "" and turn >= 0 and not arena.log_open:   # R115: with the log shut, what matters is still said
		_tell_line(bar, col.lightened(0.2))
	var glyph: String = {"bad": "atk", "ok": "heal", "story": "abil", "down": "atk"}.get(c, "")
	if glyph != "":
		_log.add_image(Figure.intent_icon(glyph), 17, 17)
	else:
		_log.add_image(Figure.status_icon("-"), 17, 17, Color(1, 1, 1, 0.45))
	_log.append_text(" ")
	var txt := Gothic.thousands(m, str(state.get("lang", "en")) == "tr").replace("[", "[lb]")
	txt = _num_rx.sub(txt, "[color=#%s]$1[/color]" % col.lightened(0.45).to_html(false), true)
	_log.append_text("[color=#%s]%s[/color]\n" % [col.to_html(false), txt])

var _num_rx := RegEx.create_from_string("(?<![\\w#])(\\+?\\d[\\d,.]*%?)")


const ACTS_PAD := 8.0
const ACTS_GAP := 14

func _set_battle_ui(on: bool) -> void:
	_acts_panel.visible = on
	_log_panel.visible = on and arena.log_open
	_vitals.visible = on
	_pips.visible = on and _night == null
	_corner.visible = on
	_tell.visible = on
	_hero_box.get_parent().visible = state.has("hero") and not on
	_chips.visible = not on
	_top_mid.visible = not on
	_top_right.visible = not on
	_top.self_modulate.a = 0.0 if on else 1.0   # no band over a fight, and the field under it takes the pointer
	_top.mouse_filter = Control.MOUSE_FILTER_IGNORE if on else Control.MOUSE_FILTER_STOP
	for n in _top.find_children("*", "BoxContainer", true, false):
		n.mouse_filter = Control.MOUSE_FILTER_IGNORE if on else Control.MOUSE_FILTER_PASS
	if not on:
		_open_tray("")


## R115: the fight's log stays off the field until asked for (its sign, or L); the choice is kept.
func _toggle_log() -> void:
	arena.log_open = not arena.log_open
	_save_setting("fight_log", arena.log_open)
	if str(state.get("mode", "")) == "battle":
		_log_panel.visible = arena.log_open
		arena.fight_layout()
	for b in _corner.get_children():
		b.queue_redraw()


## A folded group's tray over the bar: opened by its tile, closed by it, by Esc or by a click on the field.
func _toggle_tray(k: String) -> void:
	_open_tray("" if _tray_open == k else k)


func _open_tray(k: String) -> void:
	_tray_open = k
	for t in _trays:
		var p: Control = _trays[t]
		p.visible = t == k
	if not _trays.has(k):
		return
	var tray: Control = _trays[k]
	tray.reset_size()
	await get_tree().process_frame   # the flow knows its height a frame late
	if not is_instance_valid(tray) or not tray.visible:
		return
	tray.reset_size()
	var from: Control = null
	for b in _acts.find_children("*", "Button", true, false):
		if str(b.get_meta("fold", "")) == k:
			from = b
	if from == null:
		return
	var x := from.get_global_rect().get_center().x - tray.size.x / 2.0
	tray.position = Vector2(clampf(x, 8.0, maxf(8.0, _ui.size.x - tray.size.x - 8.0)), _vitals.position.y - tray.size.y - 6.0)


## The one line worth words in a fight, shown under the rooms for a moment.
func _tell_line(txt: String, c: Color) -> void:
	_tell.text = Gothic.thousands(txt, _lg() == "tr")
	_tell.add_theme_color_override("font_color", c.lightened(0.3))
	var w := minf(_tell.get_theme_font("font").get_string_size(_tell.text, HORIZONTAL_ALIGNMENT_LEFT, -1, _tell.get_theme_font_size("font_size")).x + 44.0, 760.0)
	_tell.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART if w >= 760.0 else TextServer.AUTOWRAP_OFF   # one line stands on a ground one line high
	_tell.offset_left = -w / 2.0   # the ground is as wide as the words
	_tell.offset_right = w / 2.0
	_tell.offset_top = 84.0 if not _turns.on() else _turns.under()
	_tell.offset_bottom = _tell.offset_top
	_tell.modulate.a = 1.0
	if _tell_tw and _tell_tw.is_valid():
		_tell_tw.kill()
	_tell_tw = create_tween()
	_tell_tw.tween_interval(2.6)
	_tell_tw.tween_property(_tell, "modulate:a", 0.0, 0.6)


func _set_acts_enabled(on: bool) -> void:
	for b in _all_acts():
		if b is Button:
			b.disabled = (not on) or bool(b.get_meta("rule_off", false))


## The Ledger's pages wear the cover chosen among the cosmetics: their frame takes its colour.
var _cover := ""

func _ledger_cover(c: String) -> void:
	if c == _cover:
		return
	_cover = c
	if c == "":
		_sheet.remove_theme_stylebox_override("panel")
	else:
		_sheet.add_theme_stylebox_override("panel", Gothic.panel_box(Color(c).darkened(0.25)))


func _draw_hud() -> void:
	var mode := str(state.get("mode", "town"))
	var h: Dictionary = state.get("hero", {})
	_chips.get_meta("set").call(state, T)
	if h.size():
		_plate.get_meta("set").call(h, state, T)
		_vitals.get_meta("set").call(h, state, T)
	if state.has("run") and mode != "town":
		var r: Dictionary = state.run
		_top_mid.text = "%s · %s%s" % [r.gate, T("Room %d of %d" % [r.room + 1, r.rooms]), (" · " + T("Turn %d" % r.turn)) if mode == "battle" else ""]
	else:
		_top_mid.text = T("The Necropolis")
	_set_battle_ui(mode == "battle")
	if mode == "battle":
		_pips.get_meta("set").call(state, T)
		for b in _corner.get_children():
			b.tooltip_text = {"log": T("Fight log") + " (L)", "speed": T("Fight speed") + " ×%d" % int(speed), "opts": T("Options") + " (Esc)"}[b.get_meta("sign")]
			b.queue_redraw()
	_sheet.visible = mode != "battle"
	_ledger_cover(str(state.get("looks", {}).get("cover", "")))
	var place: bool = str(state.get("world", {}).get("scene", "")) in ["valley", "town"]
	var wide := 860.0
	if GuideS.wants_room(state):   # on a small or enlarged screen the page gives the guide's card its room
		wide = clampf(_ui.size.x - 312.0 - 12.0 - 320.0, 600.0, 860.0)
	_sheet.offset_left = -wide if mode == "town" and not place else -600.0
	_speed_btn.text = T("Speed") + " ×%d" % int(speed)
	_sound_labels()
	_rail_panel.visible = mode == "town" and not place
	if mode != "battle":   # no action bar: the hero's box sits in the corner and the rail has the room above it
		_seat_hero(-12.0)
		_rail_panel.offset_bottom = (_hero_box.get_parent() as Control).offset_top - 8.0
	_page.pool_begin()
	var late := opts.has("late") or not (opts.has("hunt") or opts.has("smoke") or opts.has("shot"))
	_page.defer_after = Time.get_ticks_usec() + BLOCK_BUDGET_US if late else 0   # R86
	_page.made = 0
	_keep_scroll()
	match mode:
		"battle":
			if not _turns.drawn():   # (a new bar under a pressed button would swallow the press)
				_draw_actions()
		"town":
			_draw_town()
		_:
			_draw_screen()
	_page.pool_end()
	_page.defer_after = 0
	if not _page.holds.is_empty():
		var hs: Array = _page.holds
		_page.holds = []
		_fill_holds(hs)
	_guide.show_card(state.get("guide", {}) if state.get("guide") is Dictionary else {}, mode)


func _all_acts() -> Array:   # every button of the bar, the tiles inside their groups too
	var out := []
	var todo: Array = _acts.get_children()
	for t in _trays.values():
		todo.append_array(t.get_children())
	while not todo.is_empty():
		var n: Node = todo.pop_front()
		if n is Button:
			if not n.has_meta("fold"):
				out.append(n)
		elif n is Container:
			todo.append_array(n.get_children())
	return out


func _draw_actions() -> void:
	if _act:   # R90: the bar is drawn again: an open card goes with its tile
		_act.queue_free()
		_act = null
		_act_b = null
	for c in _acts.get_children():
		_acts.remove_child(c)
		c.queue_free()
	_hot = {}
	for t in _trays.values():
		t.queue_free()
	_trays = {}
	_powers = {}
	if _turns.on() and _turns.up not in ["", "p"]:
		_turns.bar(_acts, 84.0)
		arena.set_powers({})
		_fit_actions.call_deferred()
		return
	if state.get("cmdbar") is Dictionary:   # R58 B: the bar as tiles in groups
		var room := minf(_ui.size.x - 24.0, 1360.0) - ACTS_PAD * 2.0
		_hot = _page.screens.cmdbar(_acts, state.cmdbar, _page.screens.cb_size(state.cmdbar, room), _trays)
		for t in _trays.values():
			t.visible = false
			_ui.add_child(t)
		var roles := {}
		for g in state.cmdbar.get("groups", []):
			if str(g.g) == "ma":
				for t in g.tiles:
					if bool(t.get("on", false)):
						var fk := "m" + str(t.k).trim_prefix("ma:")
						_powers[fk] = t
						roles[fk] = str(t.g).trim_prefix("ma_")
		arena.set_powers(roles)
		_fit_actions.call_deferred()
		return
	var i := 0
	for b in state.get("buttons", []):
		if b.a in UI_ONLY:
			continue
		i += 1
		var label := str(b.label)
		if i <= 9:
			label = "%d  %s" % [i, label]
		var btn := _button(label, func(): _press(str(b.a), b.k), b.on, str(b.tip))
		tag_ak(btn, b.a, b.k)
		btn.set_meta("rule_off", not b.on)
		if b.a == "flee":
			btn.add_theme_color_override("font_color", BAD)
		_acts.add_child(btn)
		if i <= 9:
			_hot[str(i)] = btn
	_fit_actions.call_deferred()


func _seat_hero(bottom: float) -> void:
	var hp: Control = _hero_box.get_parent()
	hp.offset_bottom = bottom
	hp.offset_top = bottom - maxf(110.0, hp.get_combined_minimum_size().y)


## The shelf is as wide as its tiles (a second row only when the window is too narrow for one), and health and mana
## stand on it.
func _fit_actions() -> void:
	var need := -float(ACTS_GAP)
	for c in _acts.get_children():
		need += c.get_combined_minimum_size().x + ACTS_GAP
	var w := minf(need, _ui.size.x - 24.0 - ACTS_PAD * 2.0) + ACTS_PAD * 2.0
	_acts_panel.offset_left = -w / 2.0
	_acts_panel.offset_right = w / 2.0
	await get_tree().process_frame
	if str(state.get("mode", "")) != "battle":   # the fight ended meanwhile
		return
	var h := _acts.get_combined_minimum_size().y + ACTS_PAD * 2.0
	_acts_panel.offset_top = _acts_panel.offset_bottom - h
	var vw := clampf(w, minf(420.0, _ui.size.x - 24.0), 620.0)
	_vitals.offset_left = -vw / 2.0
	_vitals.offset_right = vw / 2.0
	_vitals.offset_bottom = _acts_panel.offset_top - 4.0
	_vitals.offset_top = _vitals.offset_bottom - 26.0
	_log_panel.offset_bottom = _vitals.offset_top - 6.0
	_seat_hero(-12.0)
	if _tray_open != "":
		_open_tray(_tray_open if _trays.has(_tray_open) else "")


func _draw_town() -> void:
	_clear_sheet(true)
	_render_blocks(_sheet_box, state.get("page", []))
	_clear(_rail_box, true)
	_render_blocks(_rail_box, state.get("rail", []))


## The necromancer turning on the Gear page (R92, B4). There is one figure: the page on screen takes it from the page
## drawn before it, so a press that changes nothing worn does not build the body again.
var _hero_fig: Control
var _hero_fig_key := 0

func seat_hero_figure(seat, px: Vector2) -> void:   # seat has no type: called deferred, the page may be freed by then
	if not is_instance_valid(seat) or not seat.is_inside_tree() or not (state.get("hero") is Dictionary) or arena.figure_style != "models":
		return
	var key := [state.hero.get("gear"), state.hero.get("lvl"), px].hash()
	if not is_instance_valid(_hero_fig) or _hero_fig.is_queued_for_deletion() or key != _hero_fig_key:
		if is_instance_valid(_hero_fig):
			_hero_fig.queue_free()
		_hero_fig = _page.screens.turntable(state.hero, px)
		_hero_fig.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_hero_fig_key = key
	if _hero_fig.get_parent() != seat:
		if _hero_fig.get_parent():
			_hero_fig.get_parent().remove_child(_hero_fig)
		seat.add_child(_hero_fig)


func _draw_screen() -> void:
	_clear_sheet(true)
	_render_blocks(_sheet_box, state.get("page", []))


var _tr_cache := {}
var _menu_lang := "en"   # the language kept in the settings, for the title (no game is open there)
var _early_tr := {}   # TR_DICT read straight from data/tr.json: the rules may still be compiling

## R100: the title's words in the player's language without asking the rules: TR_DICT (and its + lists) from the
## table file, numbers in the text matched as # and put back in order.
func _tl(s: String) -> String:
	if _menu_lang != "tr":
		return s
	if _early_tr.is_empty():
		var d = JSON.parse_string(FileAccess.get_file_as_string("res://data/tr.json"))
		if d is Dictionary:
			for k in d:
				if str(k).begins_with("TR_DICT"):   # the first as one table, the rest as pairs
					for e in ([d[k]] if d[k] is Dictionary else d[k].map(func(p): return {p[0]: p[1]})): _early_tr.merge(e)
		_early_tr["_"] = "_"
	if _early_tr.has(s):
		return str(_early_tr[s])
	if s.ends_with(".") and _early_tr.has(s.trim_suffix(".")):   # the table leaves a last full stop out
		return str(_early_tr[s.trim_suffix(".")]) + "."
	var rx := RegEx.create_from_string("\\d+")
	var nums := rx.search_all(s)
	var key := rx.sub(s, "#", true)
	if nums.is_empty() or not _early_tr.has(key):
		return s
	var parts := str(_early_tr[key]).split("#")
	var out := parts[0]
	for i in range(1, parts.size()):
		out += (nums[i - 1].get_string() if i - 1 < nums.size() else "#") + parts[i]
	return out



## The client's own words in the player's language, looked up in the web game's Turkish tables (numbers as #).
func T(s: String) -> String:
	if state.is_empty():   # R100: the title and its Options, perhaps before the rules are compiled
		return _tl(s)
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
	if state.get("mode") == "night":   # the night is drawn again in the other language where it stands
		Bridge.call_cmd({"cmd": "lang", "v": v})
		_menu_lang = v
		_tr_cache.clear()
		state["lang"] = v
		_sync_locale(v)
		_night.redraw()
		return
	_menu_lang = v   # the title, once the game is left, speaks it too
	if _ending != null:
		Bridge.call_cmd({"cmd": "lang", "v": v})
		_tr_cache.clear()
		state["lang"] = v
		_sync_locale(v)
		_ending.redraw()
		return
	await _apply(Bridge.call_cmd({"cmd": "lang", "v": v}))
	if _night != null:   # in one of its fights: the walk behind it too
		_night.redraw()


## R65: a page's top-level blocks stay in place between presses; a block whose tree (and native screens, width and
## language) did not change is left as it is, so only the blocks a press changed are built again.
## keep = true: leave the blocks for _render_blocks to compare (any other child goes).
func _clear(box: Node, keep := false) -> void:
	for c in box.get_children():
		if not (keep and c.has_meta("blk")):
			box.remove_child(c)
			c.queue_free()


const SHELF_MAX := 80
const SHELF_PIECES := 4000   # controls in all those blocks: a fight's report is some 350, and no two fights share one
var _shelf := {}   # block key -> a block taken off the page (newest last), not in the tree


func _screen_keys(n, out: Array) -> void:   # the native screens a block shows, anywhere inside it
	if n is Dictionary:
		if n.get("t") == "screen":
			out.append(str(n.get("k", "")))
		for v in n.values():
			if v is Array or v is Dictionary:
				_screen_keys(v, out)
	elif n is Array:
		for v in n:
			if v is Array or v is Dictionary:
				_screen_keys(v, out)


## Draws a page the web game wrote, laid out from the bridge's tree (see page.gd). Any screen without its own Godot
## scene is still fully playable this way.
func _render_blocks(box: VBoxContainer, nodes: Array) -> void:
	var w := 260.0 if box == _rail_box else (-_sheet.offset_left - 12.0 - 56.0)
	var have := {}   # block key -> the control showing it now
	var lead := []   # children that are not blocks (the bar above the page) stay first
	var gen := int(_blk_gen.get(box, 0)) + 1   # R86: a newer drawing of this box stops an older one's late blocks
	_blk_gen[box] = gen
	var late := opts.has("late") or not (opts.has("hunt") or opts.has("smoke") or opts.has("shot"))   # tests draw every block at once (--late: as a player sees it)
	var pend := []
	for c in box.get_children():
		if c.has_meta("ph"):
			box.remove_child(c)
			c.queue_free()
			continue
		if c.has_meta("blk"):
			var k0: int = c.get_meta("blk")
			if have.has(k0):
				box.remove_child(c)
				c.queue_free()
			else:
				have[k0] = c
		else:
			lead.append(c)
	var scr: Dictionary = state.get("screens", {}) if state.get("screens") is Dictionary else {}
	var lang := str(state.get("lang", "en"))
	var want := []
	for n in nodes:
		var keys := []
		_screen_keys(n, keys)
		var key := [n, w, lang, keys.map(func(k): return scr.get(k))].hash()
		if have.has(key):
			want.append(have[key])
			have.erase(key)
			continue
		var kept = _shelf.get(key)
		if kept != null and is_instance_valid(kept) and not kept.has_meta("torn") and not kept.is_queued_for_deletion():   # a block from a page seen earlier
			_shelf.erase(key)
			box.add_child(kept)
			want.append(kept)
			continue
		var before := box.get_child_count()
		if late and _page._over():
			# R86: past the frame's budget: a stand-in now, the block itself in a coming frame
			var ph := Control.new()
			ph.set_meta("ph", true)
			ph.custom_minimum_size.y = 80
			box.add_child(ph)
			want.append(ph)
			pend.append([ph, n, key])
			continue
		_page.render(box, [n], w)
		if box.get_child_count() == before + 1:
			var made := box.get_child(before)
			made.set_meta("blk", key)
			want.append(made)
			if made is CanvasItem and not opts.has("hunt"):   # R66: a block that is new on the page fades in
				made.modulate.a = 0.0
				create_tween().tween_property(made, "modulate:a", 1.0, 0.14)
	for c in have.values():   # blocks the page no longer has: kept a while, for going back to that page
		box.remove_child(c)
		if c.has_meta("torn"):
			c.queue_free()
			continue
		var k1: int = c.get_meta("blk")
		if _shelf.has(k1) and is_instance_valid(_shelf[k1]):
			_shelf[k1].queue_free()
		_shelf.erase(k1)
		_shelf[k1] = c
		c.set_meta("pieces", c.find_children("*", "", true, false).size() + 1)
		var pieces := 0
		for x in _shelf.values():
			pieces += int(x.get_meta("pieces", 1)) if is_instance_valid(x) else 0
		while _shelf.size() > SHELF_MAX or (pieces > SHELF_PIECES and _shelf.size() > 1):
			var k2 = _shelf.keys()[0]
			if is_instance_valid(_shelf[k2]):
				pieces -= int(_shelf[k2].get_meta("pieces", 1))
				_shelf[k2].queue_free()
			_shelf.erase(k2)
	var i := 0
	for c in lead + want:
		if c.get_parent() == box and c.get_index() != i:
			box.move_child(c, i)
		i += 1
	if not pend.is_empty():
		_blocks_later(box, pend, w, gen)


## R86: native screens (item cards and the like) left as holders when the page ran past its budget, built over the
## next frames. A holder no longer on show (its page was left) marks its block worn out, so it is never shown again.
func _fill_holds(hs: Array) -> void:
	await get_tree().process_frame
	var t0 := Time.get_ticks_usec()
	for h in hs:
		if not is_instance_valid(h[0]):   # asked before it is put in a typed variable: a freed one there is an error that ends the loop
			continue
		var hold: Control = h[0]
		if hold.get_child_count() > 0:
			continue
		if not hold.is_inside_tree():
			var up: Node = hold.get_parent()
			while up != null and not up.has_meta("blk"):
				up = up.get_parent()
			if up != null:
				up.set_meta("torn", true)
			continue
		if Time.get_ticks_usec() - t0 > BLOCK_BUDGET_US:
			await get_tree().process_frame
			t0 = Time.get_ticks_usec()
			if not is_instance_valid(hold) or not hold.is_inside_tree():
				continue
		_page.pool_off = true
		var c = _page.build_late(h)
		_page.pool_off = false
		if c is Control:
			c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			hold.add_child(c)
			hold.custom_minimum_size = Vector2.ZERO
			c.modulate.a = 0.0
			create_tween().tween_property(c, "modulate:a", 1.0, 0.12)


## R86: the blocks a big page could not draw within one frame's budget, drawn over the next frames in page order,
## each into its stand-in's place; a newer drawing of the box ends this one.
const BLOCK_BUDGET_US := 35000
var _blk_gen := {}

func _blocks_later(box: VBoxContainer, pend: Array, w: float, gen: int) -> void:
	await get_tree().process_frame
	var t0 := Time.get_ticks_usec()
	for p in pend:
		if int(_blk_gen.get(box, 0)) != gen or not is_instance_valid(box):
			return
		if not is_instance_valid(p[0]) or p[0].get_parent() != box:   # asked before the typed variable, as in _fill_holds
			continue
		var ph: Control = p[0]
		if Time.get_ticks_usec() - t0 > BLOCK_BUDGET_US:
			await get_tree().process_frame
			t0 = Time.get_ticks_usec()
			if int(_blk_gen.get(box, 0)) != gen or not is_instance_valid(ph) or ph.get_parent() != box:
				return
		var before := box.get_child_count()
		_page.pool_off = true
		_page.render(box, [p[1]], w)
		_page.pool_off = false
		if box.get_child_count() == before + 1:
			var made := box.get_child(before)
			made.set_meta("blk", p[2])
			box.move_child(made, ph.get_index())
			made.modulate.a = 0.0
			create_tween().tween_property(made, "modulate:a", 1.0, 0.14)
		box.remove_child(ph)
		ph.queue_free()


# ======================================================================= the smoke test and screenshots
func _auto() -> void:
	var fail := func(msg: String):
		printerr("SMOKE FAIL: " + msg)
		_leave(1)
	if opts.has("log"):
		Bridge.log_file = FileAccess.open(str(opts.log), FileAccess.WRITE)
	if not Bridge.start():
		fail.call(Bridge.last_error)
		return
	print("rules: " + Bridge.engine)
	var p := str(opts.get("save", "res://tests/fixtures/saves/day26.json"))
	await _load_file(p)
	if state.get("mode") != "town":
		fail.call("the save did not load into the town")
		return
	await _set_lang(str(opts.get("lang", "en")))   # a test starts in a known language, whatever was chosen last
	if opts.has("smoke") and str(opts.get("save", "")) == "new":   # R105: a fresh game opens on the guide's welcome
		await get_tree().process_frame
		if _guide.shown != "intro":
			fail.call("a fresh game did not open on the welcome (%s)" % _guide.shown)
			return
		print("guide: the welcome")
	if opts.has("tab"):
		await _press("tab", str(opts.tab))
	print("loaded day %d, %d minions" % [state.day, state.army.size()])
	if opts.has("smoke"):   # R87: the Options panel opens with every choice on it, and Esc closes it
		_show_options()
		await get_tree().process_frame
		var segs := _opts_layer.find_children("*", "Button", true, false).size() if _opts_layer else 0
		var slides := _opts_layer.find_children("*", "HSlider", true, false).size() if _opts_layer else 0
		var to_menu := false
		for b in _opts_layer.find_children("*", "Button", true, false) if _opts_layer else []:
			to_menu = to_menu or b.text == T("Main menu")
		if segs < 23 or slides != 4 or not to_menu:
			fail.call("the Options panel shows %d buttons and %d sliders, Main menu: %s" % [segs, slides, to_menu])
			return
		for t in OPTS_TABS:   # each tab shows its own page and only that one
			for b in _opts_layer.find_children("*", "Button", true, false):
				if b.text == T(t):
					b.pressed.emit()
			var seen: Array = _opts_layer.find_children("*", "GridContainer", true, false).filter(func(g): return g.visible)
			if _opts_tab != t or seen.size() != 1 or seen[0].get_child_count() < (5 if t == "Saves" else 8):   # three slots, a line, the code
				fail.call("the Options tab %s did not open its page" % t)
				return
		for b in _opts_layer.find_children("*", "Button", true, false):   # the last tab, Credits: the licences are in the build and open
			if b.text == T("Read the licences"):
				b.pressed.emit()
		var words: Array = _opts_layer.find_children("*", "RichTextLabel", true, false)
		if words.is_empty() or not "SIL OPEN FONT LICENSE" in words[0].text or not "Godot Engine contributors" in words[0].text:
			fail.call("Credits does not show the licences")
			return
		_cr_full = false
		_opts_tab = "Game"
		var esc := InputEventKey.new()
		esc.keycode = KEY_ESCAPE
		esc.pressed = true
		_unhandled_input(esc)
		if _opts_layer != null:
			fail.call("Esc did not close the Options panel")
			return
		print("options: %d buttons, %d sliders" % [segs, slides])
		var gerr := await _gfx_check()   # R100: the graphics levels reach the scene and come back
		if gerr != "":
			fail.call(gerr)
			return
		var waited := 0   # R89: the yard's air (the fire, the crickets or the weather) is made off the main thread and plays
		while Sound.amb_made == 0 and waited < 600:
			await get_tree().process_frame
			waited += 1
		if Sound.amb_made == 0:
			fail.call("no ambient sound was made for the yard")
			return
		print("ambience: %d layers made" % Sound.amb_made)
		var lerr := _layout_check()   # R101: a full side stands on the floor and nobody stands on anybody
		if lerr != "":
			fail.call(lerr)
			return
		print("layout: sides of 1-14 fit")
		var aerr: String = await _anim_check()   # R110: the pack bodies' blows, stances, falls and walks
		if aerr != "":
			fail.call(aerr)
			return
		var perr: String = await _place_check()
		if perr != "":
			fail.call(perr)
			return
		var lerr2 := _lair_check()   # R111: every gate's boss lair builds, turns in a second phase and dies with its boss
		if lerr2 != "":
			fail.call(lerr2)
			return
		print("lairs: every gate's builds, turns and dies")
	Sound.set_options(true, true, 0.7)   # a test hears everything, whatever was chosen last
	Sound.set_music(state.get("music", {}))
	for kind in Sound.SFX:
		if not Sound.has_sfx(kind):
			fail.call("the %s sound was not made" % kind)
			return
	for kind in ["strike", "hurt", "kill", "raise", "heal", "coin", "boss", "guard", "skill", "click", "level", "warn", "thunder"]:   # recorded (audio/sfx)
		if not Sound.has_samples(kind):
			fail.call("no recorded %s sound" % kind)
			return
	for sc in ["town:calm", "town:terror", "g0", "g6", "tower:3", "rift", "boss:The Rat King", "boss:The Hunger|2"]:
		if SoundS.track_for(sc) == "":
			fail.call("no recorded music for %s" % sc)
			return
	for st in ["victory", "defeat"]:   # A7: the stings
		if not ResourceLoader.exists(Sound.MUSIC_DIR + st + ".ogg"):
			fail.call("no %s sting" % st)
			return
	for layer in Sound.AMB_KINDS:   # A7: every layer of air is a recording now
		if not ResourceLoader.exists(Sound.AMB_DIR + layer + ".ogg"):
			fail.call("no recorded %s ambience" % layer)
			return
	for qb in ModelS.CREATURES:   # the creatures' bodies
		if not ResourceLoader.exists("res://art/own/%s.glb" % qb):
			fail.call("no body for %s" % qb)
			return
	for sheet in ["hit", "big_hit", "ring", "vortex", "wisp", "blast", "fire_ring", "charge", "smoke"]:
		if not Vfx.has(sheet):
			fail.call("no %s effect sheet" % sheet)
			return
	if opts.has("hunt"):
		for step in str(opts.get("do", "")).split(";", false):   # --do first, to start the hunt somewhere
			var ak := step.split(":", true, 1)
			await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
		await _hunt(int(opts.hunt), int(opts.get("seed", 1)))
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
		_leave(0)
		return
	if opts.has("shot") and opts.get("at") == "town":
		# --do first (dawnx closes the morning report), then --tab again so the page is the one asked for
		for step in str(opts.get("do", "")).split(";", false):
			var ak := step.split(":", true, 1)
			if ak[0] == "snap":   # snap:NAME: a picture on the way, so one launch shows many pages
				await _snap(ak[1])
				continue
			await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
		if opts.has("tab"):
			await _press("tab", str(opts.tab))
		if opts.has("hour"):   # R98: --hour=N: the maps' light as with N watches left
			arena._day = -1
			arena._daylight(int(opts.hour))
			if arena._day_tw and arena._day_tw.is_valid():
				arena._day_tw.custom_step(5.0)
		if opts.has("walk") and arena.world.scene == "valley":   # R94: --walk=ID[,S]: the band sets off for a place; shot S s later
			var wk := str(opts.walk).split(",")
			var w: Dictionary = state.get("world", {}).duplicate(true)
			w["pos"] = wk[0]
			w["sel"] = wk[0]
			arena.world.show_world(w, {"hero": state.get("hero", {}), "army": state.get("army", [])})
			await get_tree().create_timer(float(wk[1]) if wk.size() > 1 else 0.3).timeout
		if opts.has("stay"):   # R112: --stay=SECS: the town or the valley lives on that long first
			await get_tree().create_timer(float(opts.stay)).timeout
		await _shot()
		return
	speed = 4.0
	if opts.has("keys"):   # B7: every home and page by its key, each reopening as it was left
		var bad: String = await _smoke_keys()
		if bad != "":
			fail.call(bad)
			return
	# --do=a:k;a:k presses the page's own buttons in order (the Tower: tower:1, the Rift: rift:1, a siege: rest;siegego)
	for step in str(opts.get("do", "enter:%d" % int(opts.get("gate", 1)))).split(";"):
		var ak := step.split(":", true, 1)
		await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
		if opts.has("room") and ak[0] == "enter" and state.get("mode") == "battle":   # --room=N: the gate's Nth room (from 0; 3 is the boss's) in place of its first
			L_GameData.S.run.room = float(opts.room)
			L_GameRuns.spawnRoom()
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
			var parts: Array = md.find_children("*", "MeshInstance3D", true, false)
			if parts.size() < 8 and not parts.any(func(x): return x.skin != null):   # one skin on a rig, or many parts
				fail.call("the %s body (%s) has hardly any parts" % [md.plan, m])
				return
			md.free()
	if plans.size() < 10:
		fail.call("only %d body plans: %s" % [plans.size(), plans.keys()])
		return
	for kd in [["Hellhound", "fur"], ["Tunnel Rat", "fur"], ["Grave Beetle", "chitin"], ["Ash Husk", "stone"], ["Chain Devil", "flesh"], ["Thorn Troll", "flesh"], ["Barrow Wight", "spirit"], ["The Echo", "spirit"], ["Imp", "flesh"], ["The Hunger", "flesh"], ["Lord of Flies", "chitin"]]:
		var mq = Model.new()   # every creature has an animated body
		mq.build({"key": "q", "kind": kd[0], "role": "striker", "mat": [kd[1], "#7a6a5a"], "boss": true}, Color("7a6a5a"), true)
		var ok: bool = mq._ap != null and mq._ap.has_animation(mq._idle) and mq._ap.has_animation(mq._attack_anim())
		mq.free()
		if not ok:
			fail.call("%s has no animated body" % kd[0])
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
	var card := []        # a new game: the guide's first card in a fight, and what it rings
	var won := false      # the press of the tile below ended the fight
	if state.get("cmdbar") is Dictionary:   # R58 B: the bar is drawn as tiles, every button has one, its key works and Flee has none
		var shown := _all_acts().size()
		var want := 0
		for b in state.get("buttons", []):
			if not (b.a in UI_ONLY):
				want += 1
		var fled: bool = _hot.values().any(func(b): return str(b.get_meta("ak")).begins_with("flee"))
		if shown != want or not _hot.has_all(["1", "2", "3"]) or _hot.size() < want - 1 or fled or str(_hot["1"].get_meta("tip", "")).is_empty():
			fail.call("the command bar shows %d tiles (%d keyed), the rules have %d buttons" % [shown, _hot.size(), want])
			return
		if not opts.has("shot"):   # R64: a tile press plays the turn (the tiles once pressed nothing)
			var fc := await _fight_check()
			if fc != "":
				fail.call(fc)
				return
			var t0 := int(state.run.turn)
			var f0: Array = state.foes.map(func(f): return [f.key, f.hp])
			while not _turns.fresh(): await get_tree().process_frame   # a press that comes too soon is not heard there
			if _turns.on() and str(opts.get("save", "")) == "new":   # the press below is what its card asks for, and puts it away
				await get_tree().create_timer(0.3).timeout
				card = [_guide.shown, _guide.ringed()]
			_hot["1"].pressed.emit()
			var w := 0
			while (busy or w < 2) and w < 2000:
				await get_tree().process_frame
				w += 1
			if state.get("mode") == "battle" and int(state.run.turn) == t0 and state.foes.map(func(f): return [f.key, f.hp]) == f0:   # a second rank that comes up at once keeps the turn
				fail.call("pressing the %s tile played no turn" % str(_hot["1"].tooltip_text).get_slice("\n", 0))
				return
			won = state.get("mode") != "battle"
	print("fight: %s, %d foes, music %s" % [state.run.gate, state.foes.size(), Sound.current_scene()])
	if str(opts.get("save", "")) == "new" and opts.has("smoke"):   # R105: the first fight's card rings a tile of the bar
		await get_tree().create_timer(0.3).timeout
		if card.is_empty(): card = [_guide.shown, _guide.ringed()]
		elif _guide.shown == card[0]:
			fail.call("the strike that the card asks for does not put it away (%s)" % card[0])
			return
		if card not in ([["tip:g_turns", "act:strike"]] if _turns.on() else [["tip:battle", "act:siphon"], ["tip:g_siphon", "act:siphon"]]):
			fail.call("the first fight shows %s and rings %s" % card)
			return
		print("guide: %s, ring on %s" % card)
		print("SMOKE OK")   # a fresh game has no army or gear for the checks after the fight
		_leave(0)
		return
	if Sound.current_scene() != str(state.music.scene) or Sound.current_scene().begins_with("town"):
		fail.call("the fight plays the %s music, the page plays %s" % [Sound.current_scene(), state.music.scene])
		return
	if opts.has("shot") and opts.has("bossas"):   # --bossas=NAME: any boss stood in this room, lair and all, for a picture (O7b)
		var bz: Dictionary = state.foes[0].duplicate(true)
		bz.merge({"key": "bossas", "kind": str(opts.bossas), "name": str(opts.bossas), "boss": true, "elite": false}, true)
		state.foes = [bz]
		arena.sync(state)
		await get_tree().create_timer(1.0).timeout
	if opts.has("shot") and opts.get("at") == "enter":
		await get_tree().create_timer(1.0).timeout
		if opts.has("aim") and state.get("foes", []).size():   # --aim: as if the pointer were on the first foe
			arena._on_hover(str(state.foes[0].key), true)
		if opts.has("inspect"):   # --inspect[=N]: the card of the Nth fighter (foes first, then yours), as if hovered
			var all: Array = state.get("foes", []) + [state.get("hero", {})] + state.get("army", [])
			var ik := str(all[clampi(int(opts.get("inspect", 0)), 0, all.size() - 1)].get("key", ""))
			arena._on_hover(ik, true)
			await get_tree().process_frame
		if opts.has("actcard"):   # --actcard=N: the card of the bar's Nth tile (R90), as if hovered
			var tiles := _all_acts()
			if not tiles.is_empty():
				var tb: Button = tiles[clampi(int(opts.get("actcard", 0)), 0, tiles.size() - 1)]
				tb.mouse_entered.emit()
				await get_tree().process_frame
		if opts.has("tray"):   # --tray=ma|cmd|pot: that folded group's tray open over the bar (R115)
			await _open_tray(str(opts.tray))
		if opts.has("animdemo"):   # the animation pass: a short staged exchange of blows, a death and a rising, for clips
			_ui.visible = false
			await get_tree().create_timer(0.5).timeout
			await arena.anim_demo(float(opts.get("animdemo", 0.3)))
			_leave(0)
			return
		if opts.has("fxdemo"):
			await get_tree().create_timer(0.8).timeout
			arena.fx_demo()
			await get_tree().create_timer(float(opts.get("fxdemo", 0.3))).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png(str(opts.shot))
			_leave(0)
			return
		await _shot()
		return
	if opts.has("shot") and opts.get("at", "battle") == "battle":
		speed = 1.0
		await _press("act", "strike")
		await get_tree().create_timer(float(opts.get("wait", 1.2))).timeout   # --wait=SEC: how long after the press
		for step in str(opts.get("then", "")).split(";", false):   # R96: --then=a:k;...: presses on the raise screen
			var ak := step.trim_prefix("!").split(":", true, 1)
			if step.begins_with("!"):   # R97: "!a:k" does not wait for the press to play out (to catch it mid-way)
				_press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
			else:
				await _press(ak[0], ak[1] if ak.size() > 1 and ak[1] != "" else null)
			await get_tree().create_timer(float(opts.get("thenwait", 0.5))).timeout
		if opts.has("bossfx"):   # --bossfx=phase|dead: the lair as the boss turns, or after it falls (R111)
			var bk: String = arena._lair_key
			if str(opts.bossfx) == "phase":
				arena.boss_phase(bk)
				_show_banner(T("Second phase"), BAD, true)
			else:
				if arena.figures.has(bk):
					arena.figures[bk].fall()
				arena.lair_dead()
			await get_tree().create_timer(float(opts.get("fxwait", 1.4)), true, false, true).timeout
		if opts.has("dumpcorpse"):
			print("CORPSE ", JSON.stringify(state.get("screens", {}).get("corpse:0", {}).get("acts", [])).left(600))
		await _shot()
		return
	var turns := 0
	var turn_bad := []
	while state.get("mode") == "battle" and turns < (400 if _turns.on() else 80) and turn_bad.is_empty():
		if _turns.on(): await _turns.check(RandomNumberGenerator.new(), turn_bad)
		else: await _press("act", "strike")
		turns += 1
	while busy: await get_tree().process_frame   # the last press still plays
	if opts.has("turns") and turns == 0 and not (won and str(opts.turns) == "off") or not turn_bad.is_empty():
		fail.call("the fight with turns: %s" % [turn_bad])
		return
	print("after %d turns: %s, %d sound cues, %d notes made, %d tracks, %d effects drawn" % [turns, state.get("mode"), _sfx_heard, Sound.rendered_notes, Sound.tracks_played, Vfx.made])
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
	if _banner and _banner.visible:
		fail.call("the fight's banner still hangs over the town: %s" % _banner.text)
		return
	if not Sound.current_scene().begins_with("town"):
		fail.call("home plays the %s music" % Sound.current_scene())
		return
	# every town page draws from the web game's own page, in English and in Turkish
	var bad := RegEx.create_from_string("undefined|\\bNaN\\b|\\[object")
	for tab in ["army", "market", "skills", "gear", "lore", "codex", "vmap", "town"]:
		await _press("tab", tab)
		if tab == "town" and not L_GamePhasesTown.townOpen():   # a young save has no Town tab yet
			continue
		var blocks: Array = PageView.flatten(state.get("page", []))
		if blocks.all(func(b): return str(b.get("t", "")) == "screen" and str(b.get("k", "")) in ["notes", "homes"]):
			fail.call("the %s page is empty" % tab)
			return
		var text := JSON.stringify(blocks) + JSON.stringify(state.get("screens", {}))   # native screens' words too
		if bad.search(text):
			fail.call("the %s page shows %s" % [tab, bad.search(text).get_string()])
			return
		if tab == "army" and state.army.is_empty():   # nobody to show: only the notes and the tabs
			continue
		if _sheet_box.get_child_count() < 2 or _sheet_box.get_combined_minimum_size().y < 300:
			fail.call("the %s page drew nothing" % tab)
			return
		if tab in ["gear", "army"]:
			# the page's painted icons come through: items in their tier's frame, your dead on their buttons
			var shown := 0
			for b in blocks:
				if b.has("icon") and _pic(b.icon) != null or (b.has("r") and b.r.any(func(r): return r.has("ic") and _pic(r.ic) != null)):
					shown += 1
			for k in _page.screens._icon_ids(state.get("screens", {})):   # and the native screens' cards
				if _pic({"k": k}) != null:
					shown += 1
			var bare: bool = tab == "gear" and L_GameData.S.inv.is_empty() and not L_GameData.S.equip.values().any(func(x): return x != null)   # a new hero has no gear
			if shown == 0 and not bare:
				fail.call("the %s page shows no icons" % tab)
				return
		var want: String = {"vmap": "valley", "town": "town"}.get(tab, "")
		if want != "" and (not arena.world.visible or arena.world.scene != want):
			fail.call("the %s page did not draw the %s in 3D" % [tab, want])
			return
	if not state.army.is_empty():
		var wrong: String = await _smoke_board()
		if wrong != "":
			fail.call(wrong)
			return
	var was: String = str(state.get("lang", "en"))   # the page in the other language and back (--lang=tr starts in Turkish)
	var other := "en" if was == "tr" else "tr"
	var was_txt := JSON.stringify([state.page, state.screens])
	await _set_lang(other)
	if JSON.stringify([state.page, state.screens]) == was_txt or T("Day 1").begins_with("Gün") != (other == "tr"):
		fail.call("%s did not apply" % ("Turkish" if other == "tr" else "English"))
		return
	await _set_lang(was)
	print("pages OK")
	print("SMOKE OK")
	_leave(0)


## B3: the army's board opens a minion's card and moves it to the other row; what went wrong, "" if nothing.
func _smoke_board() -> String:
	await _press("tab", "army")
	var lane_of := func(uid: String) -> String:
		for l in state.get("screens", {}).get("aboard", {}).get("lanes", []):
			if l.tiles.any(func(t): return t.uid == uid):
				return str(l.id)
		return ""
	var movers: Array = state.get("screens", {}).get("aboard", {}).get("lanes", []).filter(func(l): return l.id in ["f", "b"]).map(func(l): return l.tiles.filter(func(t): return not t.wall)).reduce(func(x, y): return x + y, [])
	if movers.is_empty():
		return "the Army tab shows no board"
	var mover := str(movers[-1].uid)
	await _press("apick", mover)
	if str(state.screens.aboard.pan.uid) != mover:
		return "the army's board did not open %s" % movers[-1].name
	var from: String = lane_of.call(mover)
	await _press("mrow", mover)
	if lane_of.call(mover) == from:
		return "the army's board could not move %s" % movers[-1].name
	await _press("mrow", mover)   # and back
	return ""


## --keys (with --smoke, from the town): what is wrong with the pages' keys or their memory, "" if nothing.
func _smoke_keys() -> String:
	var key := func(code: int, shift := false) -> void:
		var e := InputEventKey.new()
		e.pressed = true
		e.keycode = code as Key
		e.shift_pressed = shift
		_unhandled_input(e)
		while busy:
			await get_tree().process_frame
		for i in 6:   # the page's last blocks, and the scroll after them
			await get_tree().process_frame
	var sc: ScrollContainer = _sheet_box.get_parent()
	if state.screens.has("dnboard"):
		await key.call(KEY_ENTER)
		if state.screens.has("dnboard"):
			return "Enter does not close the dawn"
	var sk := RegEx.create_from_string("\"_sk\":\\[[^\\]]*\\],?")   # the drawing's own notes on the page: not what it says
	var said := func() -> String: return sk.sub(JSON.stringify([state.page, state.screens]), "", true)
	var left := {}   # page -> [home, key, scroll, what it showed]
	for h in state.screens.homes.tabs.size():
		if str(state.screens.homes.tabs[h].a) != "tab":
			continue
		await key.call(KEY_1 + h if h < 9 else KEY_0)
		if not state.screens.homes.tabs[h].get("sel", false):
			return "the %d key does not open %s" % [h + 1, state.screens.homes.tabs[h].label]
		var subs: Array = state.screens.get("hsubs", {}).get("tabs", [])
		for i in maxi(subs.size(), 1):
			if not subs.is_empty():
				await key.call(KEY_1 + i, true)
				if not state.screens.hsubs.tabs[i].get("sel", false):
					return "Shift+%d does not open %s" % [i + 1, subs[i].label]
			for b in _sheet_box.find_children("*", "Button", true, false):   # something picked on it, where it has something to pick
				if str(b.get_meta("ak", "")).get_slice(":", 0) in ["apick", "mkpick", "bsel", "gpick", "vnode"] and not b.disabled and b.is_visible_in_tree() and b.get_index() > 0:
					b.pressed.emit()
					while busy:
						await get_tree().process_frame
					break
			for f in 6:
				await get_tree().process_frame
			sc.scroll_vertical = 140
			await get_tree().process_frame
			left[str(state.tab)] = [h, i if not subs.is_empty() else -1, sc.scroll_vertical, said.call()]
	for t in left:
		var L: Array = left[t]
		await key.call(KEY_1 + L[0] if L[0] < 9 else KEY_0)
		if L[1] >= 0:
			await key.call(KEY_1 + L[1], true)
		if str(state.tab) != t or said.call() != L[3]:
			var was: String = L[3]
			var now: String = said.call()
			var at := 0
			while at < mini(was.length(), now.length()) and was[at] == now[at]:
				at += 1
			return "%s does not reopen as it was left (%s): %s | %s" % [t, state.tab, was.substr(maxi(at - 60, 0), 120), now.substr(maxi(at - 60, 0), 120)]
		if absi(sc.scroll_vertical - int(L[2])) > 2:
			return "%s reopens at %d, not at %d" % [t, sc.scroll_vertical, L[2]]
	_press_goal("||quest")
	while busy:
		await get_tree().process_frame
	for i in 6:
		await get_tree().process_frame
	if not state.screens.has("board") or sc.scroll_vertical != 0:
		return "the Board does not open at its top"
	if not _press_first(["ord", "claimb"]):
		return "the Board has nothing to press"
	while busy:
		await get_tree().process_frame
	await key.call(KEY_ENTER)
	if state.screens.has("board"):
		return "Enter does not close the Board"
	print("keys OK: %d pages" % left.size())
	return ""


## --hunt=N: random presses on what the client drew, the way a player would click (R64).
const HUNT_SKIP := ["Copy the save code", "Options", "Open a save file…", "Load the code"]

func _hunt_pool() -> Array:
	var out := []
	var todo: Array = [_sheet_box, _acts, _rail_box] + _trays.values()
	while not todo.is_empty():
		var n: Node = todo.pop_front()
		if n is CanvasItem and not n.is_visible_in_tree():
			continue
		if n is Button and not n.disabled and not n.get_meta("rule_off", false) and not (n.text in HUNT_SKIP) and not n.text.begins_with("Türkçe") and n.text != "English":
			out.append(n)
		todo.append_array(n.get_children())
	return out


func _hunt_label(b: Button) -> String:
	return (str(b.text) if b.text != "" else "~" + str(b.tooltip_text)).left(40).replace("\n", " ")


func _hunt_wide() -> Array:   # when the page is wider than the screen: the deepest controls that ask for more than it has
	var out := []
	if not _sheet.visible:
		return out
	var vw := get_viewport().get_visible_rect().size.x
	if _sheet.get_global_rect().end.x <= vw + 1.0:
		return out
	var room := -_sheet.offset_left - 40.0   # the panel's own width, less its frame and the scroll bar
	var todo: Array = [_sheet]
	while not todo.is_empty():
		var c: Control = todo.pop_front()
		var deeper := c.get_children().filter(func(x): return x is Control and x.visible and x.get_combined_minimum_size().x > room)
		if not deeper.is_empty():
			todo.append_array(deeper)
			continue
		if c == _sheet:
			out.append("the page +%dpx (nothing asks for it)" % int(_sheet.get_global_rect().end.x - vw))
			break
		var what := c.get_class()
		if c is Label or c is Button or c is RichTextLabel:
			what += " \"%s\"" % str(c.text).left(50).replace("\n", " ")
		var first := c.find_children("*", "Label", true, false)
		if not (c is Label or c is Button) and not first.is_empty():
			what += " (\"%s\")" % str(first[0].text).left(40)
		var kids := []
		for k in c.get_children():
			if k is Control and k.visible:
				kids.append("%s %d" % [k.get_class(), int(k.get_combined_minimum_size().x)])
		var path := []   # down the widest child to what sets the width
		var d: Control = c
		while d != null and path.size() < 12:
			var txt := (" \"%s\"" % str(d.text).left(30)) if (d is Label or d is Button) else ""
			path.append("%s %d%s" % [d.get_class(), int(d.get_combined_minimum_size().x), txt])
			var wide: Control = null
			for k in d.get_children():
				if k is Control and k.visible and (wide == null or k.get_combined_minimum_size().x > wide.get_combined_minimum_size().x):
					wide = k
			d = wide
		out.append("%s wants %dpx of %d [%s] path: %s" % [what, int(c.get_combined_minimum_size().x), int(room), ", ".join(kids.slice(0, 8)), " > ".join(path)])
	return out


func _hunt(n: int, seed_: int) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_
	speed = 16.0
	var bad := RegEx.create_from_string("undefined|\\bNaN\\b|\\[object|\\{t1\\}|%s|%d")
	var wide_seen := {}
	var pages := {}
	var used := {}
	var stay := 0
	var last_where := ""
	var errs := 0
	for i in n:
		await get_tree().process_frame
		await get_tree().process_frame
		var pool := _hunt_pool()
		if pool.is_empty():
			if state.get("mode") == "town":
				printerr("HUNT FAIL: step %d: nothing to press in the town" % i)
				_leave(1)
				return
			await _press("town")
			continue
		var rail := pool.filter(func(x): return _rail_box.is_ancestor_of(x))
		if not rail.is_empty() and rng.randf() < 0.2:
			pool = rail   # a fifth of the time, go to another page as a player would
		var where := "%s/%s" % [state.get("mode", "?"), state.get("tab", "")]
		stay = stay + 1 if where == last_where else 0
		last_where = where
		if stay >= 15 and state.get("mode") in ["raise", "siege", "defeat"]:   # R70: long enough on an after-fight screen: home
			stay = 0
			print("HUNT %d %s [~home]" % [i, where])
			await _press("town")
			continue
		var fresh := pool.filter(func(x): return int(used.get(where + "|" + _hunt_label(x), 0)) < 4)   # R70: a button pressed 4 times on a screen rests
		if not fresh.is_empty():
			pool = fresh
		var b: Button = pool[rng.randi() % pool.size()]
		var label := _hunt_label(b)
		used[where + "|" + label] = int(used.get(where + "|" + label, 0)) + 1
		if state.has("run") and state.get("mode") == "battle":
			where += " r%d t%d foes %s" % [int(state.run.room), int(state.run.turn), ",".join(state.get("foes", []).map(func(f): return str(int(f.hp))))]
		print("HUNT %d %s [%s]" % [i, where, label])
		var tp := Time.get_ticks_usec()
		Bridge.timing = {}
		b.pressed.emit()
		var t_all := (Time.get_ticks_usec() - tp) / 1000.0   # the press and drawing the answer, before any animation
		if not Bridge.timing.is_empty():
			print("HUNT MS %s rules %.0f text %.0f parse %.0f draw %.0f bytes %d" % [where.get_slice(" ", 0), Bridge.timing.rules, Bridge.timing.text, Bridge.timing.parse, t_all - Bridge.timing.rules - Bridge.timing.text - Bridge.timing.parse, Bridge.timing.bytes])
		var wait := 0
		while (busy or wait < 2) and wait < 2000:
			await get_tree().process_frame
			wait += 1
		var tab := "%s/%s" % [state.get("mode", "?"), state.get("tab", "")]
		pages[tab] = true
		var text := JSON.stringify(state.get("page", [])) + JSON.stringify(state.get("screens", {})) + JSON.stringify(state.get("cmdbar", {}))
		var m := bad.search(text)
		if m:
			var at := maxi(0, m.get_start() - 80)
			printerr("HUNT BAD: step %d after [%s] on %s: %s in ...%s..." % [i, label, tab, m.get_string(), text.substr(at, 160)])
			errs += 1
		await get_tree().process_frame
		for w in _hunt_wide():
			var key: String = tab + " " + RegEx.create_from_string("\\d+").sub(w.get_slice(" path:", 0), "#", true)   # once per kind of row
			if not wide_seen.has(key):
				wide_seen[key] = true
				print("HUNT WIDE %s: %s (step %d after [%s])" % [tab, w, i, label])
				if opts.has("shot") and not FileAccess.file_exists(str(opts.shot)):   # --shot=PATH: a picture of the first one
					await RenderingServer.frame_post_draw
					get_viewport().get_texture().get_image().save_png(str(opts.shot))
	print("HUNT done: %d presses, %d screens seen, %d broken, %d wide" % [n, pages.size(), errs, wide_seen.size()])
	print("HUNT pages: " + ", ".join(pages.keys()))
	_leave(1 if errs > 0 else 0)


func _on_view() -> Node:   # the place on the screen now
	return _night.place if _night != null and _night.place.visible else (_ending if _ending != null else arena)


func _perf(secs: float) -> void:
	var field := _on_view()
	var n := 0
	var tp := 0.0
	var dc := 0.0
	var ob := 0.0
	var pr := 0.0
	var off := str(opts.get("perfoff", ""))   # --perfoff=omni,shadow,cast,ortho,fire...: try the scene without them
	var st: Array = [field]
	while not st.is_empty():
		var nd: Node = st.pop_back()
		if off.contains("omni") and nd is OmniLight3D: nd.visible = false
		if off.contains("shadow") and nd is Light3D: nd.shadow_enabled = false
		if off.contains("pssm2") and nd is DirectionalLight3D: nd.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
		if off.contains("ortho") and nd is DirectionalLight3D: nd.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
		if off.contains("dist") and nd is DirectionalLight3D: nd.directional_shadow_max_distance = 40.0
		if off.contains("fire") and nd is OmniLight3D: nd.shadow_enabled = false
		if off.contains("cast") and nd is GeometryInstance3D: nd.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if off.contains("anim") and nd is AnimationPlayer: nd.pause()   # R108: the bodies' animations
		if off.contains("proc") and nd != field: nd.set_process(false)   # every script's _process but the arena's
		if off.contains("parts") and (nd is CPUParticles3D or nd is GPUParticles3D): nd.emitting = false
		st.append_array(nd.get_children())
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)   # the frame's real cost, not the screen's refresh
	var vp := get_viewport().get_viewport_rid()
	RenderingServer.viewport_set_measure_render_time(vp, true)
	var cpu := 0.0
	var gpu := 0.0
	var worst := 0.0
	for i in 3: await RenderingServer.frame_post_draw
	var t0 := Time.get_ticks_usec()
	var end := Time.get_ticks_msec() + int(secs * 1000.0)
	while Time.get_ticks_msec() < end:
		await RenderingServer.frame_post_draw
		n += 1
		var t1 := Time.get_ticks_usec()
		worst = maxf(worst, (t1 - t0) / 1000.0)
		t0 = t1
		cpu += RenderingServer.viewport_get_measured_render_time_cpu(vp) + RenderingServer.get_frame_setup_time_cpu()
		gpu += RenderingServer.viewport_get_measured_render_time_gpu(vp)
		tp += Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
		dc += Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)
		ob += Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)
		pr += Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)
	var lights := {"omni": 0, "spot": 0, "dir": 0, "shadowed": 0, "particles": 0, "meshes": 0}
	var stack: Array = [field]
	while not stack.is_empty():
		var nd: Node = stack.pop_back()
		if nd is Light3D and nd.is_visible_in_tree():
			lights["omni" if nd is OmniLight3D else ("spot" if nd is SpotLight3D else "dir")] += 1
			if nd.shadow_enabled: lights.shadowed += 1
		elif nd is GPUParticles3D or nd is CPUParticles3D:
			lights.particles += 1
		elif nd is MeshInstance3D and nd.is_visible_in_tree():
			lights.meshes += 1
		stack.append_array(nd.get_children())
	if opts.has("perfdump"):
		var cnt := {}
		var st2: Array = [field]
		while not st2.is_empty():
			var nd: Node = st2.pop_back()
			if nd is MeshInstance3D and nd.is_visible_in_tree():
				var k := "%s|%s|cast%d" % [nd.mesh.get_class() if nd.mesh else "-", str(nd.mesh.resource_path.get_file()) if nd.mesh else "", nd.cast_shadow]
				cnt[k] = cnt.get(k, 0) + 1
			st2.append_array(nd.get_children())
		var ks := cnt.keys()
		ks.sort_custom(func(a, b): return cnt[a] > cnt[b])
		for k in ks.slice(0, 25): print("MESH ", cnt[k], " ", k)
		var tri := {}   # R108: where the triangles are (meshes and MultiMeshes, by mesh)
		var st3: Array = [field]
		while not st3.is_empty():
			var nd: Node = st3.pop_back()
			st3.append_array(nd.get_children())
			if not (nd is GeometryInstance3D and nd.is_visible_in_tree()):
				continue
			var mesh: Mesh = null
			var times := 1
			if nd is MeshInstance3D: mesh = nd.mesh
			elif nd is MultiMeshInstance3D and nd.multimesh: mesh = nd.multimesh.mesh; times = nd.multimesh.visible_instance_count if nd.multimesh.visible_instance_count >= 0 else nd.multimesh.instance_count
			if mesh == null:
				continue
			var k := "%s %s" % [mesh.get_class(), mesh.resource_path.get_file() if mesh.resource_path != "" else str(nd.name)]
			@warning_ignore("integer_division")
			tri[k] = tri.get(k, 0) + mesh.get_faces().size() / 3 * times
		var tk := tri.keys()
		tk.sort_custom(func(a, b): return tri[a] > tri[b])
		for k in tk.slice(0, 25): print("TRIS ", tri[k], " ", k)
	print("PERF fps %.0f frame %.2f ms worst %.1f ms render cpu %.2f ms gpu %.2f ms" % [n / secs, secs * 1000.0 / maxi(n, 1), worst, cpu / maxi(n, 1), gpu / maxi(n, 1)])
	print("PERF gfx %s lights on %d scale %.2f" % [Gfx.level(), Gfx.lights_on(), get_tree().root.scaling_3d_scale])
	print("PERF frames %d process %.2f ms draws %d objects %d prims %d nodes %d %s" % [n, tp / maxi(n, 1), dc / maxi(n, 1), ob / maxi(n, 1), pr / maxi(n, 1), Performance.get_monitor(Performance.OBJECT_NODE_COUNT), JSON.stringify(lights)])


## Waits until the screen is drawn (first) and until its late pieces are in (frames back under 20 ms); prints both.
func _time_step(what: String, t0: int) -> void:
	await RenderingServer.frame_post_draw
	var first := Time.get_ticks_msec() - t0
	_tf_worst = 0   # the worst frame after the first one
	_tf_n = 0
	var calm := 0
	var last := Time.get_ticks_msec()
	while calm < 5 and Time.get_ticks_msec() - t0 < 10000:
		await RenderingServer.frame_post_draw
		var now := Time.get_ticks_msec()
		calm = calm + 1 if now - last < 20 else 0
		last = now
	print("TIME %-14s first frame %5d ms  settled %5d ms  worst frame after it %4d ms  (%d frames)" % [what, first, last - t0, _tf_worst, _tf_n])


## R108: --times also keeps the longest gap between two drawn frames after a step's first frame (a hitch: a shader
## built, a file read, a page block drawn late), and how many frames were drawn
var _tf_worst := 0
var _tf_n := 0
var _tf_last := 0

func _time_frame() -> void:
	var now := Time.get_ticks_msec()
	if _tf_last > 0:
		_tf_worst = maxi(_tf_worst, now - _tf_last)
	_tf_last = now
	_tf_n += 1


func _times() -> void:
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	RenderingServer.frame_post_draw.connect(_time_frame)
	var t := 0
	if str(opts.get("times")) == "bg":   # --times=bg: the rules compile behind the title, as when the game is played
		Bridge.preload_rules()
	_show_menu()
	await _time_step("title", t)   # from the launch
	t = Time.get_ticks_msec()
	if str(opts.get("times")) == "bg":
		var frames := 0
		while not Bridge.rules_loaded():
			await RenderingServer.frame_post_draw
			frames += 1
		print("TIME %-14s %d ms behind the title, %d frames drawn meanwhile" % ["rules compile", Time.get_ticks_msec() - t, frames])
		t = Time.get_ticks_msec()
	if not Bridge.start():
		printerr(Bridge.last_error)
		_leave(1)
		return
	print("TIME %-14s %d ms" % ["rules start", Time.get_ticks_msec() - t])
	t = Time.get_ticks_msec()
	await _load_file(str(opts.get("save", "res://tests/fixtures/saves/day101.json")))
	await _time_step("load save", t)
	await _press("dawnx")
	for tab in ["vmap", "town", "army", "codex", "gear", "market", "skills", "lore", "vmap", "army"]:
		t = Time.get_ticks_msec()
		await _press("tab", tab)
		await _time_step("tab " + tab, t)
	t = Time.get_ticks_msec()
	await _press("enter", "1")
	await _time_step("enter gate 1", t)
	t = Time.get_ticks_msec()
	await _press("act", "strike")
	await _time_step("strike", t)
	_leave(0)


func _shot() -> void:
	if opts.has("padshot"):
		_check = load("res://dev/padcheck.gd").new()
		await _check.keys(self, str(opts.padshot).split(","))
	if opts.has("options"):   # R87: --options: the Options panel open over the page
		if str(opts.options) in OPTS_TABS:
			_opts_tab = str(opts.options)
		_show_options()
		if str(opts.options) == "Report":   # "Report a problem"; --report: writes it, too
			_opts_tab = "Report"
			_show_options(true)
		if opts.has("report"):
			print("report: ", ProjectSettings.globalize_path(_make_report()))
		await get_tree().create_timer(0.3).timeout
	if opts.has("scroll"):
		# --scroll=PX: the page scrolled down that far
		await get_tree().process_frame
		var sc: ScrollContainer = _sheet_box.get_parent()
		sc.scroll_vertical = int(opts.scroll)
	if opts.has("rail_scroll"):   # --rail_scroll=PX: the left rail scrolled down that far
		await get_tree().process_frame
		var rs: ScrollContainer = _rail_box.get_parent()
		rs.scroll_vertical = int(opts.rail_scroll)
	if opts.has("zoom"):
		# --zoom=SIZE[,X,Z]: a close look (the camera's height in world units, centred on X, Z), with the panels hidden
		var z := str(opts.zoom).split(",")
		arena.set_view(float(z[0]), Vector2.ZERO)
		if z.size() >= 3:
			arena.cam.position += Vector3(float(z[1]), 0, float(z[2]))
		_ui.visible = false
	if opts.has("turn"):   # --turn=YAW[,TILT]: the camera turned by the player, in degrees
		var tn := str(opts.turn).split_floats(",")
		var tv := Vector2(tn[0], tn[1] if tn.size() > 1 else 0.0)
		_turned_place().set_turn(tv)
	if opts.has("perf"):   # --perf=SEC: what the scene costs a frame (dev: draw calls, objects, lights, script time)
		await _perf(float(opts.perf))
	if opts.has("perfsweep"):   # --perfsweep[=FRAMES]: the frame with one kind of thing off at a time (dev/perfsweep.gd; also --headless)
		await load("res://dev/perfsweep.gd").run(self, _on_view(), maxi(5, int(str(opts.perfsweep))))
	if DisplayServer.get_name() != "headless":
		await _snap()
	_leave(0)


## A picture of the screen as it is now, at --shot's path; with a name, beside it.
func _snap(called := "") -> void:
	await get_tree().create_timer(0.8).timeout
	await RenderingServer.frame_post_draw
	var path := str(opts.shot) if called == "" else "%s-%s.png" % [str(opts.shot).get_basename(), called]
	get_viewport().get_texture().get_image().save_png(path)
	print("screenshot: " + path)


## --shot --at=night[ --steps=W1,C1,...][ --seed=N][ --lang=tr]: the trial night after these presses: W a room to walk to
## (M: the picture is taken on the way), C a choice (from 0), D covers the lantern, R/B/L what to do with a body, G burn one of yours by name, V win the fight, X flee it, U climb out, Sname a picture on the way (beside --shot, "-name.png"), J5 stands you in room 5 at once (to look at it; --bare: with nothing written over it), Y2 the rival comes in from room 2.
func _night_play(steps: Array) -> void:
	NightS.Rules.Sides.wish = Array(str(opts.get("sides", "")).split(",", false))
	NightS.Place.rush = 12.0
	if opts.has("own"):   # --own=day26: your four strongest of that save; H goes home
		await _load_file("res://tests/fixtures/saves/%s.json" % opts.own)
		await _set_lang(_menu_lang)
		var di := int(opts.get("gate", 1))
		if opts.has("rival"):   # on the next day the rival goes down too
			_night_rival(di)
		if opts.has("pick"):   # the page to choose who goes, with these things taken up
			_night_pack(load("res://game/game_pack.gd").THINGS.keys().slice(0, 7))
			await _press("nightpick", str(di))
			var pick: Control = _ui.get_child(_ui.get_child_count() - 1)
			for k in str(opts.pick).split(",", false):
				pick._put(k)
			return
		await _night_go(di, Bridge.call_cmd({"cmd": "night", "do": "roster", "gate": di}).data.who.slice(0, 4).map(func(m): return m.uid), "", _night_pack())
	else:
		await _night_begin(int(opts.get("gate", 1)), int(opts.get("seed", 1)), int(opts.get("nights", 0)))
	if opts.has("bare"):   # the place alone, without what is written over it
		_night.hud.modulate.a = 0.0
	for s in steps:
		await get_tree().process_frame
		var a := str(s).substr(1)
		match str(s).left(1):
			"W": await _night.walk(int(a))
			"M":   # on the way there, half a second in
				NightS.Place.rush = 1.0
				_night.walk(int(a))
				await get_tree().create_timer(0.5).timeout
			"C": await _night.choose(int(a))
			"D": await _night.cover()
			"R": await _night.body("raise")
			"B": await _night.body("burn")
			"L": await _night.body("leave")
			"G": await _night.burn(a)
			"F": await _night.fight()
			"V": await _apply(Bridge.call_cmd({"cmd": "night", "do": "win"}))
			"X": await _apply(Bridge.call_cmd({"cmd": "night", "do": "flee"}))
			"U": await _night.leave()
			"O": await _night.post(_night.rules.dead[int(a)].id)   # this one holds the room
			"H": await _night.home()
			"S": await _snap(a)
			"J":   # you simply stand in that room, whatever the way there: to see how it looks
				_night.rules.at = int(a)
				_night.rules.seen[int(a)] = true
				_night.place.stand(int(a))
				_night.place.hunter_seen(_night.rules.sees_hunter())
				_night.place.changed(_night.rules, true)
				_night.refresh()
				await get_tree().create_timer(0.3).timeout
			"E":   # Linnet stands by the way to something not learned yet; E6: as one who knows so many memories
				_night.small.stage = int(a)
				_night.small._last = -9
				_night.small._rng.seed = 0   # and she does come
				await _night._after([])
				await get_tree().create_timer(1.0).timeout
			"Y":   # the rival comes in (with --rival)
				_night.race.trail.append([int(a), _night.rules.at])
				_night.race.at = _night.rules.at
				_night.race.met = true
				await _night._after(_night.race.time(0.0))
				await get_tree().create_timer(1.5).timeout
			"P": _night.hud.find_children("*", "Button", true, false).filter(func(b): return b.get_meta("who", "") == a)[0].pressed.emit()


## Tests and pictures: --pack=coal,map: these are on the shelf, and go down.
func _night_pack(some: Array = str(opts.get("pack", "")).split(",", false)) -> Array:
	if not some.is_empty():
		load("res://game/game_data.gd").S["pack"] = {"have": some.reduce(func(a, k): a[k] = 2.0; return a, {}), "day": {}}
	return some


## Tests and pictures: the first day from today on which the rival walks this gate.
func _night_rival(di: int) -> void:
	var S_: Dictionary = load("res://game/game_data.gd").S
	S_["nights"] = {str(di): 1.0}
	for k in 40:
		if load("res://game/game_race.gd").who(float(di)) != "":
			return
		S_.day += 1.0


## --smoke --night=N[ --lang=tr][ --seed=S][ --gate=G]: N nights played through the buttons on the screen, any that can be pressed;
## the fights are half fought, half decided. Looks for words left in English, a screen with nothing to press, a
## panel off the screen, and that the title comes back with the rules as they were.
func _night_smoke() -> void:
	Bridge.start()
	NightS.Place.rush = 40.0
	speed = 40.0
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(opts.get("seed", 1))
	var ends := []
	var bad := []
	var rooms: String = load("res://dev/roomcheck.gd").run(NightS.GATES)
	if rooms != "":
		bad.append(rooms)
	var gate := -1
	var first := -1
	_show_menu()
	for n in int(opts.night):
		if opts.has("own"):   # from the gate's page of a saved game; every third night follows the one before
			if n % 3 == 0 or state.get("mode") != "town" or load("res://game/game_data.gd").S.army.is_empty():   # an army of six can be lost in two nights
				_night_end()
				await _load_file("res://tests/fixtures/saves/%s.json" % ["day26", "day101"][n % 2])
				load("res://game/game_data.gd").S.abbey["open"] = 1.0   # neither has found all of its keys
				load("res://game/game_data.gd").S.ti["clrN6"] = 1.0
				await _set_lang(_menu_lang)
			var free: Array = NightS.GATES.keys().filter(func(g): return load("res://game/game_nights.gd").can(float(g)))
			if n % 3 == 2 and free.has(first):   # the third is where the first was: its rooms may be held
				gate = first
			else:
				gate = free[(int(opts.get("seed", 1)) + n) % free.size()]
			if opts.has("gate"):
				gate = int(opts.gate)
			if n % 3 == 0:
				first = gate
			if n % 2 == 0:   # every other night the rival is down there too
				_night_rival(gate)
			var things: Array = load("res://game/game_pack.gd").THINGS.keys()
			_night_pack(range(n, n + 5).map(func(k): return things[k * 3 % things.size()]))
			await _press("nightpick", str(gate))
			var pick: Control = _ui.get_child(_ui.get_child_count() - 1)
			if not pick is NightPick:
				bad.append("no page to pick who goes")
				break
			_night_words(pick, bad)
			if not pick._d.holds.is_empty() and rnd.randf() < 0.6:
				pick._key = pick._d.holds.pick_random().key
			for k in pick._d.pack.filter(func(x): return x.have > 0).map(func(x): return x.k):
				pick._things[k].pressed.emit()
			await pick.go()
			if _night == null:
				bad.append("the night did not begin")
				break
		else:
			await _night_begin(int(opts.gate) if opts.has("gate") else NightS.GATES.keys()[n % NightS.GATES.size()], rnd.randi() % 1000, floori(n / float(NightS.GATES.size())))
		var idle := 0
		var presses := 0
		while _night.rules.over == "" and presses < 400 and bad.is_empty():
			await get_tree().process_frame
			if _night.rules.over != "":   # it ended in that frame
				break
			if busy or _night.busy or _night.place.walking:
				idle += 1
				if idle > 2000:
					bad.append("nothing happened for 2000 frames (room %d, %s)" % [_night.rules.at, state.get("mode")])
				continue
			idle = 0
			presses += 1
			if state.get("mode") == "battle":
				if rnd.randf() < 0.12:
					await _apply(Bridge.call_cmd({"cmd": "night", "do": ["win", "win", "flee"][rnd.randi() % 3]}))
				elif _turns.on():
					await _turns.check(rnd, bad)
				else:
					await _press("act", "strike")
				continue
			var hud: Control = _night.hud
			_night_words(hud, bad)
			if opts.has("own") and rnd.randf() < 0.1:   # the game is closed here and opened again
				var was := _night.rules.keep()
				var file: String = Bridge.call_cmd({"cmd": "export", "nocode": true}).data.save
				_night_end()
				await _apply(Bridge.call_cmd({"cmd": "load_json", "save": file}))
				if _night == null or _night.rules.keep() != was:
					bad.append("a night taken up again is not the one put down")
					break
				continue
			if opts.has("own") and rnd.randf() < 0.05:   # an option changed on the way
				var was := _night.rules.keep()
				await _press("tipsoff" if state.guide.on else "tipson")
				if _night.busy or not hud.visible or _night.rules.keep() != was:
					bad.append("an option changed the night")
					break
				continue
			var bs: Array = hud.find_children("*", "Button", true, false).filter(func(b): return b.is_visible_in_tree() and not b.disabled and not b.text.contains("(Esc)") and not b.is_queued_for_deletion())
			var on: Array = bs.filter(func(b): return not b.has_meta("who"))
			if on.is_empty():
				bad.append("nothing to press in room %d" % _night.rules.at)
				break
			(bs if rnd.randf() < 0.1 else on).pick_random().pressed.emit()
		if not bad.is_empty():
			break
		ends.append("%d %s" % [_night.gate, _night.rules.over])
		await get_tree().process_frame
		if opts.has("own"):
			while _night.busy:   # the last walk ends first
				await get_tree().process_frame
			_night_words(_night.hud, bad)
			_night.home()
			for i in 200:
				await get_tree().process_frame
				if _night == null and not busy:
					break
			if _night != null or not state.get("mode") in ["town", "siege", "battle"] or not arena.visible:
				bad.append("no way home (%s)" % state.get("mode"))
			continue
		_leave_to_menu()
		await get_tree().process_frame
		await get_tree().process_frame
		if _night != null or not state.is_empty() or _title == null or not arena.visible:
			bad.append("the title did not come back")
	for b in bad:
		printerr("SMOKE FAIL: " + b)
	print("nights: ", ends)
	if bad.is_empty():
		print("SMOKE OK")
	_leave(0 if bad.is_empty() else 1)


## Dev: the last page of a real save, as someone who burned what this ending asks for ("" or "ask:N": only the question,
## with N burned), after `beat` of its lines.
func _ending_case(page: String, beat := 0) -> void:
	await _load_file("res://tests/fixtures/saves/day101.json")
	await _set_lang(_menu_lang)
	var S_: Dictionary = load("res://game/game_data.gd").S
	var n: int = int(page.trim_prefix("ask:")) if page.begins_with("ask:") or page == "" else [0, 3, 9][int(load("res://game/game_last_page.gd").PAGES[page].band)]
	var who := []
	for i in n:
		who.append({"n": ["Mote", "Sister Vane", "Harrow", "Little Pell", "Osk", "Bram", "Tace", "Widow Marl", "The tall one"][i % 9],
			"k": ["Crypt Ghoul", "Skeleton Guard", "Drowned Priest", "Tunnel Rat", "Rust Knight", "Ash Revenant", "Thorn Troll", "Weeping Unnamed", "Crypt Legionnaire"][i % 9], "di": 1.0, "day": 90.0})
	S_["burnt"] = {"n": float(n), "who": who, "asked": 1.0}
	S_["lastPage"] = 100.0
	await _press("tab", "gates")
	if _ending != null and page in EndingS.ENDS:
		_ending.answer(page)
		_ending.answer(page)
		for i in beat:
			await get_tree().create_timer(float(opts.get("each", 3.0))).timeout
			if opts.has("frames"):   # --frames=PATH: a picture of every line on the way: PATH0.png and so on
				await RenderingServer.frame_post_draw
				get_viewport().get_texture().get_image().save_png("%s%d.png" % [opts.frames, i])
			_ending.next()
		if beat > EndingS.ENDS[page].beats.size():   # one more: past the inscription, to the seals
			_ending._unwritten = true
			_ending.draw()


## Dev: a scene of your own story in a real save, after `beat` of its lines. how: "won" or "broke", and with "red" "rend" or "rspare".
func _tale_case(scene: String, beat := 0, how := "won") -> void:
	await _load_file("res://tests/fixtures/saves/day101.json")
	await _set_lang(_menu_lang)
	var S_: Dictionary = load("res://game/game_data.gd").S
	S_["tale"] = {"seen": [], "q": [scene], "how": {scene.trim_prefix("m"): how}}
	S_["story"][how if scene == "red" else "rend"] = 90.0
	S_["rival"]["name"] = "Isolde Vey"
	opts["tale"] = "1"
	await _press("tab", "gates")
	for i in beat:
		await get_tree().create_timer(float(opts.get("each", 2.0))).timeout
		if opts.has("frames"):
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("%s%d.png" % [opts.frames, i])
		await _ending.next()


## --smoke --tale[ --lang=tr]: every scene, both ways, through the button on the screen: words, and the way back to town.
func _tale_smoke() -> void:
	Bridge.start()
	EndingS.Place.rush = 40.0
	var bad := []
	var air := {}
	for scene in TaleS.TALES:
		for how in (["won", "broke"] if TaleS.TALES[scene].has("won") else (["rend", "rspare"] if scene == "red" else ["won"])):
			await _tale_case(scene, 0, how)
			var presses := 0
			if air.is_empty():   # what the town sounds like with no scene behind it
				arena._wx_key = ""
				arena.set_weather(arena.wx)
				air = Sound._amb_want
			while _ending != null and presses < 9:
				for f in 4:
					await get_tree().process_frame
				_night_words(_ending._ui, bad)
				var off: String = _ending.place.off_floor()
				if off != "":
					bad.append("%s, %s, line %d: %s" % [scene, how, presses, off])
				presses += 1
				_ending._ui.find_children("*", "Button", true, false).filter(func(b): return not b.is_queued_for_deletion())[0].pressed.emit()
				for f in 16:
					await get_tree().process_frame
			if _ending != null or busy or not arena.visible or not _sheet.visible:
				bad.append("%s: no way back to town" % scene)
			elif Sound._amb_want != air:
				bad.append("%s: the town keeps the scene's air: %s" % [scene, Sound._amb_want])
			if not load("res://game/game_data.gd").S.tale.seen.has(scene):
				bad.append("%s was not written down" % scene)
	for b in bad:
		printerr("SMOKE FAIL: " + b)
	if bad.is_empty():
		print("SMOKE OK")
	_leave(0 if bad.is_empty() else 1)


## --smoke --ending[ --lang=tr]: all eight endings through the buttons on the screen: words, and the way back to town.
func _ending_smoke() -> void:
	Bridge.start()
	EndingS.Place.rush = 40.0
	var bad := []
	for page in EndingS.ENDS:
		await _ending_case("ask:" + str([0, 3, 9][int(load("res://game/game_last_page.gd").PAGES[page].band)]))
		if _ending == null:
			bad.append("the last page did not open")
			break
		var i: int = _ending.d.offered.find(page)
		if i < 0:
			bad.append("%s is not offered" % page)
			break
		var presses := 0
		while _ending != null and presses < 12:
			for f in 4:
				await get_tree().process_frame
			_night_words(_ending._ui, bad)
			for l in _ending._ui.find_children("*", "Label", true, false):
				if l.text.contains("{"):
					bad.append("a name is missing: " + l.text)
			presses += 1
			var bs: Array = _ending._ui.find_children("*", "Button", true, false).filter(func(b): return not b.is_queued_for_deletion())
			bs[i if _ending.id == "" else 0].pressed.emit()
			for f in 20:
				await get_tree().process_frame
		if _ending != null or busy or not arena.visible or not _sheet.visible:
			bad.append("%s: no way back to town" % page)
		if load("res://game/game_data.gd").S.ending.s != page:
			bad.append("%s was not written down" % page)
	for b in bad:
		printerr("SMOKE FAIL: " + b)
	if bad.is_empty():
		print("SMOKE OK")
	_leave(0 if bad.is_empty() else 1)


## Words off the screen, or left in English.
func _night_words(of: Control, bad: Array) -> void:
	for l in of.find_children("*", "Label", true, false):
		if l.is_visible_in_tree() and not get_viewport().get_visible_rect().grow(2).encloses(l.get_global_rect()):
			bad.append("off the screen: %s %s" % [l.text, l.get_global_rect()])
		if _lg() == "tr" and RegEx.create_from_string("\\b(the|you|and|light|his|with)\\b").search(l.text.replacen("The Hunger", "").to_lower()):
			bad.append("not in Turkish: " + l.text)


# ------------------------------------------------------------------ R75: a fighter looked at
## Hovering a fighter opens a card beside it: its name, kind, role and level, health (and ward, and mana for you), each
## condition as its sign with its word and what it does, and for a foe what it means to do next.
var _insp: PanelContainer
var _insp_key := ""

func _unit_of(k: String) -> Dictionary:
	if state.get("hero") is Dictionary and str(state.hero.get("key", "")) == k:
		return state.hero
	for u in state.get("army", []) + state.get("foes", []):
		if str(u.get("key", "")) == k:
			return u
	return {}


func _inspect(k: String, on: bool) -> void:
	if not on:
		if _insp_key == k and _insp:
			_insp.queue_free()
			_insp = null
			_insp_key = ""
		return
	if _insp:
		_insp.queue_free()
		_insp = null
	var u := _unit_of(k)
	var f = arena.figures.get(k)
	if u.is_empty() or f == null:
		return
	_insp_key = k
	_insp = _insp_card(u)
	_insp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_insp)
	_insp.reset_size()
	var at: Vector2 = arena.cam.unproject_position(f.global_position + Vector3(0, 1.0, 0))
	var vs := get_viewport().get_visible_rect().size
	var foe := str(u.get("side", "")) == "foe"
	# in the turn-based fight on the outer side: between the two it would lie over whoever is up
	var x := at.x + 60.0 if foe == _turns.on() else at.x - 60.0 - _insp.size.x
	_insp.position = Vector2(clampf(x, 8.0, vs.x - _insp.size.x - 8.0), clampf(at.y - _insp.size.y * 0.5, 56.0, vs.y - _insp.size.y - 8.0))
	_insp.modulate.a = 0.0
	create_tween().tween_property(_insp, "modulate:a", 1.0, 0.12)


## R90: hovering a tile of the fight's bar opens its card just above it: the sign, the name (and the elder's), what it
## costs or gives, its cooldown, its key, and the game's own words for what it does.
var _act: PanelContainer
var _act_b: Control

func _act_card(t: Dictionary, b: Control, on: bool) -> void:
	if not on:
		if _act_b == b and _act:
			_act.queue_free()
			_act = null
			_act_b = null
		return
	if _act:
		_act.queue_free()
	_act_b = b
	var ready_on := bool(t.get("on", true))
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.055, 0.045, 0.97)
	sb.border_color = (Gothic.GOLD if ready_on else Color("5f574b")).darkened(0.2)
	sb.set_border_width_all(1)
	sb.border_width_top = 3
	sb.set_corner_radius_all(4)
	sb.set_content_margin_all(10)
	sb.shadow_color = Color(0, 0, 0, 0.6)
	sb.shadow_size = 8
	p.add_theme_stylebox_override("panel", sb)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	v.custom_minimum_size.x = 300
	p.add_child(v)
	var hd := HBoxContainer.new()
	hd.add_theme_constant_override("separation", 10)
	v.add_child(hd)
	var badge := Control.new()   # the tile's own sign, bigger
	badge.custom_minimum_size = Vector2(44, 44)
	var g := str(t.get("g", "dot"))
	if t.has("ic") and t.ic is Dictionary and not t.ic.is_empty():
		var fr: Control = _pic_frame(t.ic, 40)
		badge.add_child(fr)
	else:
		var col: Color = _page.screens.CB_COL.get(g, Gothic.BONE)
		badge.draw.connect(func(): _page.screens._cb_glyph(badge, g, Vector2(22, 22), 18.0, col if ready_on else col.darkened(0.5)))
	hd.add_child(badge)
	var names := VBoxContainer.new()
	names.add_theme_constant_override("separation", 0)
	names.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hd.add_child(names)
	var nm := Label.new()
	nm.text = str(t.get("name", ""))
	nm.add_theme_font_override("font", Gothic.heading_font())
	nm.add_theme_font_size_override("font_size", Gothic.NAME)
	nm.add_theme_color_override("font_color", Gothic.GOLD if ready_on else Gothic.DIM)
	names.add_child(nm)
	var under := []
	if t.has("nick"):
		under.append(str(t.nick))
	if str(t.get("sub", "")) != "":
		under.append(str(t.sub))
	if not under.is_empty():
		var u := Label.new()
		u.text = " · ".join(under)
		u.add_theme_font_size_override("font_size", Gothic.NOTE)
		u.add_theme_color_override("font_color", Gothic.DIM)
		names.add_child(u)
	if int(t.get("n", 0)) > 0:   # its key, as a key cap
		var kc := Label.new()
		kc.text = str(int(t.n))
		kc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		kc.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		kc.custom_minimum_size = Vector2(26, 26)
		kc.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		var ks := StyleBoxFlat.new()
		ks.bg_color = Color("1d1813")
		ks.border_color = Color("5f574b")
		ks.set_border_width_all(1)
		ks.border_width_bottom = 3
		ks.set_corner_radius_all(3)
		kc.add_theme_stylebox_override("normal", ks)
		kc.add_theme_color_override("font_color", Gothic.BONE)
		kc.add_theme_font_size_override("font_size", Gothic.NOTE)
		hd.add_child(kc)
	# what it takes and when it is ready, as small marked chips
	var chips := HFlowContainer.new()
	chips.add_theme_constant_override("h_separation", 6)
	chips.add_theme_constant_override("v_separation", 4)
	var chip := func(txt: String, c: Color) -> void:
		var l := Label.new()
		l.text = txt
		l.add_theme_font_size_override("font_size", Gothic.NOTE)
		l.add_theme_color_override("font_color", c)
		var cs := StyleBoxFlat.new()
		cs.bg_color = Color(c.r, c.g, c.b, 0.12)
		cs.border_color = Color(c.r, c.g, c.b, 0.5)
		cs.set_border_width_all(1)
		cs.set_corner_radius_all(9)
		cs.content_margin_left = 8
		cs.content_margin_right = 8
		cs.content_margin_top = 1
		cs.content_margin_bottom = 1
		l.add_theme_stylebox_override("normal", cs)
		chips.add_child(l)
	if int(t.get("cost", 0)) > 0:
		chip.call(T("%d mana" % int(t.cost)), Color("7aa6d8"))
	elif int(t.get("gain", 0)) > 0:
		chip.call(T("+%d mana" % int(t.gain)), Color("7aa6d8"))
	if int(t.get("cd", 0)) > 0:
		chip.call(T("Ready in %d turns" % int(t.cd)) if int(t.cd) != 1 else T("Ready next turn"), Gothic.BLOOD.lightened(0.2))
	if t.has("count"):
		chip.call(T("%d left" % int(t.count)), Gothic.BONE)
	if t.has("of") and int(t.of) > 0:
		chip.call(T("Souls %d of %d" % [int(t.get("souls", 0)), int(t.of)]), Gothic.GOLD)
	if t.get("ans", false):
		chip.call(T("Answers the charge"), Gothic.GOLD)
	if not ready_on and int(t.get("cd", 0)) <= 0:
		chip.call(T("Not now"), Gothic.DIM)
	if chips.get_child_count() > 0:
		v.add_child(chips)
	else:
		chips.free()   # not on the card: nothing else would ever free it
	var words := str(t.get("tip", "")).strip_edges()
	if words != "":
		var rt := RichTextLabel.new()
		rt.bbcode_enabled = true
		rt.fit_content = true
		rt.scroll_active = false
		rt.custom_minimum_size.x = 300
		rt.add_theme_font_size_override("normal_font_size", Gothic.TEXT)
		rt.add_theme_color_override("default_color", BONE)
		rt.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var txt := Gothic.thousands(words, _lg() == "tr").replace("[", "[lb]")
		rt.text = _num_rx.sub(txt, "[color=#%s]$1[/color]" % Gothic.GOLD.lightened(0.2).to_html(false), true)
		v.add_child(rt)
	_act = p
	_ui.add_child(p)
	p.reset_size()
	var r := b.get_global_rect()
	var vs := get_viewport().get_visible_rect().size
	p.position = Vector2(clampf(r.position.x + r.size.x * 0.5 - p.size.x * 0.5, 8.0, vs.x - p.size.x - 8.0), maxf(56.0, r.position.y - p.size.y - 10.0))
	p.modulate.a = 0.0
	create_tween().tween_property(p, "modulate:a", 1.0, 0.1)


func _insp_card(u: Dictionary) -> PanelContainer:
	var foe := str(u.get("side", "")) == "foe"
	var edge := Gothic.BLOOD if foe else Gothic.GOLD
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.055, 0.045, 0.96)
	sb.border_color = edge.darkened(0.3)
	sb.set_border_width_all(1)
	sb.border_width_top = 3
	sb.set_corner_radius_all(4)
	sb.set_content_margin_all(10)
	sb.shadow_color = Color(0, 0, 0, 0.6)
	sb.shadow_size = 8
	p.add_theme_stylebox_override("panel", sb)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 5)
	v.custom_minimum_size.x = 260
	p.add_child(v)
	var mk := func(t: String, c: Color, px: int, font: Font, wraps := false) -> Label:
		var l := Label.new()
		l.text = t
		l.add_theme_color_override("font_color", c)
		l.add_theme_font_size_override("font_size", px)
		l.add_theme_font_override("font", font)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if wraps:
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l.custom_minimum_size.x = 220
		return l
	var hd := HBoxContainer.new()
	hd.add_theme_constant_override("separation", 8)
	var role := str(u.get("role", ""))
	var nm: Label = mk.call(T(role.capitalize()) if foe else str(u.get("name", "")), edge.lightened(0.2), 17, Gothic.heading_font())
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hd.add_child(nm)
	var tag := "Boss" if u.get("boss", false) else ("Elite" if u.get("elite", false) else "")
	if tag != "":
		hd.add_child(mk.call(T(tag), Color("f2902e"), 13, Gothic.heading_font()))
	v.add_child(hd)
	var bits := []
	if not foe and str(u.get("kind", "")) != "" and str(u.get("kind", "")) != str(u.get("name", "")):
		bits.append(T(str(u.kind)))
	if not foe and role != "" and role != "hero":
		bits.append(T(role.capitalize()))
	if int(u.get("lvl", 0)) > 0:
		bits.append("%s %d" % [T("Lv"), int(u.lvl)])
	if str(u.get("row", "")) != "":
		bits.append(T("Front row") if str(u.row) == "front" else T("Back row"))
	if not bits.is_empty():
		v.add_child(mk.call(" · ".join(bits), Gothic.DIM, 12, Gothic.body_font(), true))
	var hp := float(u.get("hp", 0))
	var mx := maxf(1.0, float(u.get("max", 1)))
	v.add_child(_insp_bar(hp / mx, Color("b2342a") if hp / mx >= 0.3 else Color("e0703a"), "" if foe else "%s %s / %s" % [T("HP"), Hud.num(hp, _lg()), Hud.num(mx, _lg())]))
	if float(u.get("shield", 0)) > 0:
		v.add_child(mk.call(T("Bone Ward") if foe else "%s %s" % [T("Bone Ward"), Hud.num(float(u.shield), _lg())], Color("c8d0d8"), 13, Gothic.body_font()))
	if u.has("maxMana"):
		v.add_child(_insp_bar(float(u.get("mana", 0)) / maxf(1.0, float(u.maxMana)), Color("4a7ac8"), "%s %s / %s" % [T("Mana"), Hud.num(float(u.get("mana", 0)), _lg()), Hud.num(float(u.maxMana), _lg())]))
	var it = u.get("intent")
	if foe and it is Dictionary and str(it.get("k", "")) != "" and hp > 0 and str(state.get("mode", "")) == "battle":
		v.add_child(_insp_row(Figure.intent_icon(str(it.k)), str(it.get("txt", "")) + ((" · " + Hud.num(float(u.dmg), _lg())) if float(u.get("dmg", 0)) > 0 else ""), str(it.get("tip", "")), Color("ff8f6b"), mk))
	if foe and u.has("gather") and hp > 0:   # a great blow that lands next turn
		v.add_child(_insp_row(Figure.intent_icon("charge"), str(u.gather.txt), str(u.gather.tip), Color("ffb45c"), mk))
	if _powers.has(str(u.get("key", ""))) and str(state.get("mode", "")) == "battle":
		var pw: Dictionary = _powers[str(u.key)]
		v.add_child(_insp_row(Figure.power_icon(str(pw.g).trim_prefix("ma_")), T("Press" if PadS.on else "Click") + ": " + str(pw.name), str(pw.get("tip", "")), Gothic.GOLD, mk))
	var fig = arena.figures.get(str(u.get("key", "")))
	if not foe and fig != null and fig._threat != null and fig._threat.visible:   # the mark over its head
		v.add_child(_insp_row(fig._threat_ico.texture, T("Foes aim here"), T("the number is the damage that is coming") if not fig._threat.text.begins_with("×") and fig._threat.text != "" else "", Color("ffb08a"), mk))
	for pl in u.get("pills", []):
		v.add_child(_insp_row(Figure.status_icon(str(pl.get("k", ""))), str(pl.get("l", "")), str(pl.get("t", "")), Gothic.BONE, mk))
	return p


func _insp_bar(f: float, c: Color, txt: String) -> Control:   # a meter with its numbers on it
	var bar := Control.new()
	bar.custom_minimum_size = Vector2(0, 18)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var ff := clampf(f, 0.0, 1.0)
	bar.draw.connect(func():
		var r := Rect2(Vector2.ZERO, bar.size)
		bar.draw_rect(r, Color("0c0a08"))
		bar.draw_rect(Rect2(Vector2(1, 1), Vector2((bar.size.x - 2) * ff, bar.size.y - 2)), c)
		bar.draw_rect(r, Color("2a241e"), false, 1.0)
		var fnt := Gothic.body_font()
		var w := fnt.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM).x
		bar.draw_string_outline(fnt, Vector2((bar.size.x - w) / 2.0, 13), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, 3, Color.BLACK)
		bar.draw_string(fnt, Vector2((bar.size.x - w) / 2.0, 13), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE))
	return bar


func _insp_row(tex: Texture2D, head: String, tip: String, c: Color, mk: Callable) -> Control:   # a sign, its word, what it does
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 8)
	var rect := TextureRect.new()
	rect.texture = tex
	rect.custom_minimum_size = Vector2(24, 24)
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	rect.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	h.add_child(rect)
	var tv := VBoxContainer.new()
	tv.add_theme_constant_override("separation", 0)
	tv.add_child(mk.call(head, c, 14, Gothic.heading_font(), true))
	if tip != "" and tip != head:
		tv.add_child(mk.call(tip, Gothic.DIM.lightened(0.15), 12, Gothic.body_font(), true))
	h.add_child(tv)
	return h


func _lg() -> String:
	return str(state.get("lang", "en"))


func _insp_refresh() -> void:   # R75: the card follows the fight: fresh numbers, or gone with its fighter
	if _insp_key == "":
		return
	var ik := _insp_key
	_insp_key = ""
	if _insp:
		_insp.queue_free()
		_insp = null
	if not _unit_of(ik).is_empty() and arena.figures.has(ik) and arena.figures[ik]._hover:
		_inspect(ik, true)


# ------------------------------------------------------------------ R78: the spoils fly home
## After a won room the gold leaves the fallen as coins that fly to the purse in the top bar, where the number counts up
## as they land; the XP rises off the hero's plate.
func _loot_fly() -> void:
	if opts.has("hunt") or opts.has("smoke"):
		return
	var r: Dictionary = state.get("run", {})
	var g := int(r.get("lastGold", 0))
	var xp := int(r.get("lastXp", 0))
	var v: Dictionary = _chips.get_meta("v")
	var from := float(state.get("gold", 0)) - g
	var starts: Array = []
	for k in arena.figures:
		var f = arena.figures[k]
		if str(f.side) == "foe":
			starts.append(arena.cam.unproject_position(f.global_position + Vector3(0, 0.6, 0)))
	if xp > 0:
		var xl := Label.new()
		xl.text = "+%s %s" % [Hud.num(xp, _lg()), T("XP")]
		xl.add_theme_font_override("font", Gothic.heading_font())
		xl.add_theme_font_size_override("font_size", Gothic.HEAD)
		xl.add_theme_color_override("font_color", GOLD)
		xl.add_theme_constant_override("outline_size", 6)
		xl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		xl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_ui.add_child(xl)
		var pr := _plate.get_global_rect()
		xl.position = Vector2(pr.position.x + 120, pr.position.y - 10)
		var xt := create_tween()
		xt.tween_property(xl, "position:y", xl.position.y - 60, 1.4).set_ease(Tween.EASE_OUT)
		xt.parallel().tween_property(xl, "modulate:a", 0.0, 1.0).set_delay(0.6)
		xt.tween_callback(xl.queue_free)
	if g <= 0 or starts.is_empty():
		return
	v.hold = true
	v.disp = from
	_chips.queue_redraw()
	var to := _chips.get_global_rect().position + Vector2(float(v.gx), _chips.size.y / 2.0)
	@warning_ignore("integer_division")
	var n := clampi(g / 4 + 3, 4, 14)
	var last: Tween = null
	for i in n:
		var c := Control.new()
		c.mouse_filter = Control.MOUSE_FILTER_IGNORE
		c.size = Vector2(22, 22)
		c.pivot_offset = Vector2(11, 11)
		c.draw.connect(func():
			c.draw_circle(Vector2(11, 11), 10, Color("9c7424"))
			c.draw_circle(Vector2(11, 11), 8, Color("e0b04a"))
			c.draw_arc(Vector2(11, 11), 3.5, 0, TAU, 12, Color("9c7424"), 1.5, true)
			c.draw_circle(Vector2(8, 7), 2, Color("fff0c0")))
		_ui.add_child(c)
		var a: Vector2 = starts[i % starts.size()] + Vector2(randf_range(-24, 24), randf_range(-12, 12))
		c.position = a - Vector2(11, 11)
		c.scale = Vector2.ZERO
		var mid := a.lerp(to, 0.5) + Vector2(randf_range(-60, 60), -120.0 - randf() * 80.0)
		var t := create_tween()
		t.tween_interval(0.35 + i * 0.06)
		t.tween_property(c, "scale", Vector2.ONE, 0.12)
		t.tween_method(func(u: float):   # an arc through mid to the purse
			var p := a.lerp(mid, u).lerp(mid.lerp(to, u), u)
			c.position = p - Vector2(11, 11)
			c.rotation = u * 6.0, 0.0, 1.0, 0.7).set_ease(Tween.EASE_IN)
		var ring := i % 3 == 0
		t.tween_callback(func():
			if ring:
				Sound.play("coin")
			c.queue_free())
		last = t
	if last:
		last.finished.connect(func(): _chips.get_meta("count").call(from, 0.45))
