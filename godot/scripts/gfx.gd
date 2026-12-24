extends Node
## Graphics quality (R100): how much the 3D field asks of the machine, so a weak PC still plays smoothly.
##
## Four choices on the Options panel: Auto, Low, Medium and High. Each sets five details, which can also be set one by
## one (the choice then reads "Custom"):
##   shadows   0 none, 1 the sun's only (a smaller map), 2 the sun's and the campfire's (the fire's cube costs ~3 ms)
##   lights    how many point lights may shine at once (the valley has up to 19; each one is another pass over what it
##             touches on GL Compatibility): the strongest are kept, the campfire always
##   scale     the 3D picture's resolution (the pages and the bar stay sharp); Low and Medium also cap its pixels (PIXELS)
##   effects   sparks, embers, rain and other particles (a share of each emitter's amount) and the small scenery
##             (grass tufts, pebbles: a share of each batch, spread evenly) together, and how simple far meshes get
##   glow, msaa  bloom on bright things, and smoothed edges
## Besides them, a frame limit and vsync. Everything is kept in user://settings.json. Auto picks by the graphics chip
## (a software renderer Low, a chip on the processor Medium, a graphics card High) and steps down if the frame
## rate stays well under the target for ten seconds, a level at a time and at last in resolution; it remembers that.
##
## Nothing here touches the rules. Test runs (--smoke, --shot, --hunt, --times, --listen) draw at High, or at the
## level --gfx=LEVEL names, and never step down or save.
##
## How it works: every Light3D, CPUParticles3D, MultiMeshInstance3D and WorldEnvironment that enters the tree is set to
## the current level as it comes in (node_added), and a change walks the whole tree again. Each node keeps what it was
## built with in a meta ("gfx0"), so going back up restores it exactly.

signal changed
signal stepped_down(level: String)   # Auto lowered the level by itself

const SETTINGS_PATH := "user://settings.json"
const Saves = preload("res://scripts/saves.gd")
const LEVELS := ["low", "medium", "high"]
const PRESETS := {
	"low": {"shadows": 0, "lights": 4, "scale": 0.67, "effects": 0.4, "glow": false, "msaa": 0},
	"medium": {"shadows": 1, "lights": 8, "scale": 0.85, "effects": 0.75, "glow": true, "msaa": 0},
	"high": {"shadows": 2, "lights": 64, "scale": 1.0, "effects": 1.0, "glow": true, "msaa": 2},
}
## The most pixels the 3D picture may have at a preset: a weak chip on a big screen would draw twice what it can at the
## same share of it. Each is what the preset's own share comes to at 1920x1080. High, and Custom, have no limit.
const PIXELS := {"low": 0.94e6, "medium": 1.5e6}
const LEAN_MIN := 0.6    # how far Auto may lower Low's resolution when even that is slow
const DETAILS := ["shadows", "lights", "scale", "effects", "glow", "msaa"]

var quality := "auto"   # auto, low, medium, high or custom
var auto_level := "high"   # what Auto stands for now
var cur: Dictionary = PRESETS.high.duplicate()   # the details in force
var fps_cap := 0   # 0: no limit
var vsync := true
var testing := false   # a test run: fixed level, no stepping down, nothing saved

var lean := 1.0   # Auto, once at Low: a further share of the 3D resolution (1 down to LEAN_MIN)

var _lights: Array = []   # every point or spot light in the tree, for the budget
var _budget_due := false
var _watch_t := 0.0
var _slow := 0
var _calm := 8.0
var _recount := 0.5   # seconds before Auto starts watching (after the start or a change)


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	for a in args:
		for k in ["--smoke", "--shot", "--hunt", "--times", "--listen"]:
			if a.begins_with(k):
				testing = true
	var forced := ""
	for a in args:
		if a.begins_with("--gfx="):
			forced = a.trim_prefix("--gfx=")
	auto_level = _guess()
	if testing:
		quality = forced if forced in LEVELS else "high"
		cur = PRESETS[quality].duplicate()
	else:
		var st := _settings()
		quality = forced if forced in LEVELS or forced == "auto" else str(st.get("gfx", "auto"))
		if st.get("gfx_auto") in LEVELS and LEVELS.find(st.gfx_auto) < LEVELS.find(auto_level):
			auto_level = st.gfx_auto   # Auto stepped down on this machine before
		if auto_level == "low":
			lean = clampf(float(st.get("gfx_lean", 1.0)), LEAN_MIN, 1.0)
		fps_cap = int(st.get("fps_cap", 0))
		vsync = bool(st.get("vsync", true))
		if quality == "custom" and st.get("gfx_custom") is Dictionary:
			cur = PRESETS.high.duplicate()
			for k in DETAILS:
				if st.gfx_custom.has(k):   # JSON gives every number back as a float: keep each detail's own type
					var v = st.gfx_custom[k]
					cur[k] = bool(v) if k == "glow" else (float(v) if k in ["scale", "effects"] else int(v))
		else:
			if not (quality in LEVELS or quality == "auto"):
				quality = "auto"
			cur = PRESETS[level()].duplicate()
	get_tree().node_added.connect(_on_added)
	get_tree().node_removed.connect(_on_removed)
	get_tree().root.size_changed.connect(func(): get_tree().root.scaling_3d_scale = _scale())
	_apply_window.call_deferred()


## The preset in force: Auto's pick, the chosen one, or "custom".
func level() -> String:
	return auto_level if quality == "auto" else quality


## The graphics chip's kind decides where Auto starts.
func _guess() -> String:
	if DisplayServer.get_name() == "headless":
		return "high"
	var chip := (RenderingServer.get_video_adapter_name() + " " + RenderingServer.get_video_adapter_vendor()).to_lower()
	for soft in ["llvmpipe", "softpipe", "lavapipe", "swiftshader", "basic render"]:   # drawn by the processor
		if chip.contains(soft):
			return "low"
	match RenderingServer.get_video_adapter_type():
		RenderingDevice.DEVICE_TYPE_CPU:
			return "low"
		RenderingDevice.DEVICE_TYPE_DISCRETE_GPU:
			return "high"
	return "medium"   # a chip on the processor, a virtual one, or unknown


# ----------------------------------------------------------------------------------------- choices
## Picks Auto, Low, Medium or High.
func set_quality(q: String) -> void:
	quality = q
	if q in LEVELS or q == "auto":
		cur = PRESETS[level()].duplicate()
	_save({"gfx": q})
	_calm = 8.0
	_slow = 0
	apply()


## Sets one detail; the choice becomes Custom unless the details match a preset again.
func set_detail(k: String, v) -> void:
	cur[k] = v
	quality = "custom"
	for lv in LEVELS:
		if _same(PRESETS[lv], cur):
			quality = lv
	_save({"gfx": quality, "gfx_custom": cur})
	apply()


func set_frame(cap: int, vs: bool) -> void:
	fps_cap = cap
	vsync = vs
	_save({"fps_cap": cap, "vsync": vs})
	_apply_window()


func _same(a: Dictionary, b: Dictionary) -> bool:
	for k in DETAILS:
		if not is_equal_approx(float(a[k]), float(b[k])):
			return false
	return true


# ----------------------------------------------------------------------------------------- applying
func apply() -> void:
	_apply_window()
	var st: Array = [get_tree().root]
	while not st.is_empty():
		var n: Node = st.pop_back()
		_fit(n)
		st.append_array(n.get_children())
	_budget()
	changed.emit()


func _apply_window() -> void:
	var vp := get_tree().root
	vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR
	vp.scaling_3d_scale = _scale()
	# how coarse a far body or stone may be drawn (its mesh's simpler versions), in pixels of error
	vp.mesh_lod_threshold = 1.0 if float(cur.effects) >= 0.999 else (2.0 if float(cur.effects) >= 0.7 else 4.0)
	@warning_ignore("integer_division")
	vp.msaa_3d = [Viewport.MSAA_DISABLED, Viewport.MSAA_2X, Viewport.MSAA_4X][clampi(int(cur.msaa) / 2, 0, 2)]
	# the directional shadow map: one ortho map covers the field (arena.gd), so its size is its sharpness
	RenderingServer.directional_shadow_atlas_set_size(4096 if int(cur.shadows) >= 2 else 2048, true)
	vp.positional_shadow_atlas_size = 2048 if int(cur.shadows) >= 2 else 0
	if not testing:
		Engine.max_fps = fps_cap
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED if vsync else DisplayServer.VSYNC_DISABLED)


## The 3D picture's share of the window's width and height.
func _scale() -> float:
	var s := float(cur.scale)
	if PIXELS.has(level()):
		var px := get_tree().root.size
		s = minf(s, sqrt(float(PIXELS[level()]) / maxf(1.0, float(px.x) * px.y)))
	return s * (lean if quality == "auto" and auto_level == "low" else 1.0)


func _on_added(n: Node) -> void:
	_fit(n)
	if n is OmniLight3D or n is SpotLight3D:
		_lights.append(n)
		_ask_budget()


func _on_removed(n: Node) -> void:
	if n is OmniLight3D or n is SpotLight3D:
		_lights.erase(n)
		_ask_budget()


func _ask_budget() -> void:
	if not _budget_due:
		_budget_due = true
		_budget.call_deferred()


## Sets one node to the level, from what it was built with.
func _fit(n: Node) -> void:
	if n is Light3D:
		if not n.has_meta("gfx0"):
			n.set_meta("gfx0", n.shadow_enabled)
		var want: bool = n.get_meta("gfx0")
		if n is DirectionalLight3D:
			n.shadow_enabled = want and int(cur.shadows) >= 1
		else:
			n.shadow_enabled = want and int(cur.shadows) >= 2
	elif n is CPUParticles3D:
		if not n.has_meta("gfx0"):
			n.set_meta("gfx0", n.amount)
		var a := maxi(1, roundi(int(n.get_meta("gfx0")) * float(cur.effects)))
		if a != n.amount:
			n.amount = a
			if n.emitting and not n.one_shot:
				n.restart()   # a looping emitter keeps a stale puff (a white blot in the valley's mist) unless it starts over
	elif n is MultiMeshInstance3D and n.has_meta("small") and n.multimesh:
		var c: int = n.multimesh.instance_count
		n.multimesh.visible_instance_count = -1 if float(cur.effects) >= 0.999 else maxi(1, ceili(c * float(cur.effects)))
	elif n is WorldEnvironment and n.environment:
		_glow(n.environment)
	elif n is Camera3D and n.environment:   # a night's camera brings its own air
		_glow(n.environment)


func _glow(e: Environment) -> void:
	if not e.has_meta("gfx0"):
		e.set_meta("gfx0", e.glow_enabled)
	e.glow_enabled = bool(e.get_meta("gfx0")) and bool(cur.glow)


## Keeps the strongest point lights on, up to the level's count: the campfire (meta "key") first, then by how much
## light each throws (energy by reach). A light's own visibility is left to its scene: only the budget's flag changes.
func _budget() -> void:
	_budget_due = false
	var kept: Array = []
	var live: Array = []   # lights whose place is showing (a hidden place's lights take no share of the count)
	var cam := get_viewport().get_camera_3d()
	var sides: Array[Plane] = []
	if cam:
		sides = cam.get_frustum()
	for l in _lights:
		if is_instance_valid(l) and l.is_inside_tree():
			kept.append(l)
			var up := l.get_parent() as Node3D
			if up == null or up.is_visible_in_tree():
				live.append(l)
				l.set_meta("gfx_far", _out_of_view(l, sides))
	_lights = kept
	var max_n := int(cur.lights)
	if live.size() <= max_n:
		for l in live:
			_light_on(l, true)
		return
	live.sort_custom(func(a, b): return _weight(a) > _weight(b))
	for i in live.size():
		_light_on(live[i], i < max_n)


## Whether nothing a light reaches can be seen, now or a few steps on (AHEAD): in a gate walked by night most lights
## burn in other rooms, and the few that Low and Medium allow belong in this one.
const AHEAD := 3.0

func _out_of_view(l: Light3D, sides: Array[Plane]) -> bool:
	var reach: float = (l.omni_range if l is OmniLight3D else l.spot_range) + AHEAD
	return sides.any(func(p: Plane): return p.distance_to(l.global_position) > reach)


func _weight(l: Light3D) -> float:
	var r: float = l.omni_range if l is OmniLight3D else l.spot_range
	if not l.has_meta("gfx_e"):   # the energy it was built with: flickering torches must not trade places
		l.set_meta("gfx_e", l.light_energy)
	return (1000.0 if l.has_meta("key") else 0.0) - (2000.0 if l.get_meta("gfx_far", false) else 0.0) + float(l.get_meta("gfx_e")) * r * r + l.get_instance_id() % 997 * 1e-6


func _light_on(l: Light3D, on: bool) -> void:
	if on and l.has_meta("gfx_off"):
		l.remove_meta("gfx_off")
		l.visible = true
	elif not on and l.visible and not l.has_meta("gfx_off"):
		l.set_meta("gfx_off", true)
		l.visible = false


## How many point lights are shining now (the budget's count, for --perf and the tests).
func lights_on() -> int:
	var n := 0
	for l in _lights:
		if is_instance_valid(l) and l.is_visible_in_tree():
			n += 1
	return n


# ----------------------------------------------------------------------------------------- Auto steps down
func _process(dt: float) -> void:
	_recount -= dt
	if _recount <= 0.0:   # places are shown and hidden without adding or removing their lights: share them again
		_recount = 0.5
		if _lights.size() > int(cur.lights):
			_budget()
	if testing or quality != "auto" or (auto_level == "low" and lean <= LEAN_MIN) or DisplayServer.get_name() == "headless":
		return
	if not get_window().has_focus() or DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
		return
	if Bridge.rules_loading():   # the rules compile behind the title and take a core: that is not the graphics
		_calm = 8.0
		_slow = 0
		return
	_calm -= dt
	if _calm > 0.0:
		return
	_watch_t += dt
	if _watch_t < 5.0:
		return
	_watch_t = 0.0
	var target := 60.0 if fps_cap <= 0 else minf(60.0, fps_cap)
	if Engine.get_frames_per_second() < target * 0.7:
		_slow += 1
	else:
		_slow = 0
	if _slow >= 2:
		_slow = 0
		_calm = 12.0
		step_down()


## Auto goes one level lower; from Low on it lowers the 3D resolution, a fifth at a time.
func step_down() -> void:
	if auto_level == "low":
		lean = maxf(LEAN_MIN, lean * 0.8)
	else:
		auto_level = LEVELS[LEVELS.find(auto_level) - 1]
	cur = PRESETS[auto_level].duplicate()
	_save({"gfx_auto": auto_level, "gfx_lean": lean})
	apply()
	stepped_down.emit(auto_level)


# ----------------------------------------------------------------------------------------- settings file
func _settings() -> Dictionary:
	if FileAccess.file_exists(SETTINGS_PATH):
		var st = JSON.parse_string(FileAccess.get_file_as_string(SETTINGS_PATH))
		if typeof(st) == TYPE_DICTIONARY:
			return st
	return {}


func _save(kv: Dictionary) -> void:
	if testing:
		return
	var st := _settings()
	st.merge(kv, true)
	Saves.put(SETTINGS_PATH, JSON.stringify(st))
