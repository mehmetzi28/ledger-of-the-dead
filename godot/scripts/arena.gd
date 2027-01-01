extends Node3D
## The isometric field: a worn stone floor under an orthographic camera, lit per gate, with your side on the left and
## the foes on the right, each in a front and a back row as the rules place them. It only draws what the rules say.

const Figure = preload("res://scripts/figure.gd")
const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const World = preload("res://scripts/world.gd")
const Vfx = preload("res://scripts/vfx.gd")
const Pics = preload("res://scripts/pics.gd")
const Batch = preload("res://scripts/batch.gd")
const FogBank = preload("res://scripts/fog_bank.gd")
const Raising = preload("res://scripts/raising.gd")

signal unit_clicked(key: String)
signal inspect(key: String, on: bool)   # R75: the pointer is on a fighter, or left it

const THEMES := {
	# gate index: [floor colour, fog/sky colour, light colour, torch colour]
	-1: [Color("2a2620"), Color("0d0c0b"), Color("b8b0a0"), Color("ffb060")],   # the town's graveyard
	0: [Color("2b2a22"), Color("0b0d0a"), Color("a7b39a"), Color("d9a050")],    # Rat Warren: wet, mossy
	1: [Color("262a29"), Color("090c0c"), Color("9fb0ac"), Color("c9b080")],    # Sunken Crypt: cold, drowned
	2: [Color("2e2420"), Color("120a07"), Color("d09070"), Color("ff7a30")],    # Ashen Barrow: embers
	3: [Color("2a2826"), Color("0c0b0b"), Color("c8c0b4"), Color("ffd890")],    # Hollow Cathedral: candles
	4: [Color("2d241d"), Color("100b08"), Color("c09a78"), Color("e08a40")],    # Iron Orchard: rust
	5: [Color("2a2724"), Color("0d0c0a"), Color("cfc4a8"), Color("ffcf70")],    # Throne of Ash: ash and gold
	6: [Color("1f1e1d"), Color("060606"), Color("a8a39a"), Color("b0ff90")],    # Vane Abbey: ink
	# places that are not gates (see place_theme)
	10: [Color("2a1714"), Color("140504"), Color("d07a5a"), Color("ff5a20")],   # the Hell Tower: scorched red stone
	11: [Color("1d2624"), Color("040a09"), Color("8fc0b0"), Color("9fe8c8")],   # the Rift: a broken floor over the void
	12: [Color("2a2a2c"), Color("07080b"), Color("a8b4c4"), Color("ffb060")],   # a siege: your own walls at night
}
const PLACE_THEMES := {"tower": 10, "rift": 11, "siege": 12}
const COLS := 12
const ROWS := 8
const TILE := 1.0

var cam: Camera3D
var _fill: DirectionalLight3D   # the light from behind the viewer
var figures := {}   # key -> Figure
var target_key := ""
var _floor_root: Node3D
var _props_root: Node3D
var _bank: FogBank   # the fog round a fight's floor, over the empty space beyond it
var _sun: DirectionalLight3D
var _env: Environment
var _ring: MeshInstance3D
const TARGET_COL := Color("ecd28a")
var _theme := -2
var _room := 0   # which room of the place is dressed (set_theme)
var _rng := RandomNumberGenerator.new()
var _torches: Array[OmniLight3D] = []
var _t := 0.0
var world: Node3D
var _tex := {}   # icon key -> Texture2D: the game's own creature art
var _bobbers: Array = []   # [node, base y, phase]: the Rift's floating stones
var _flames: Array = []   # [node, speed, phase]: R79 the campfire's tongues
var _fire: OmniLight3D   # R79: the campfire's light
const YARD_VIEW := 12.0
const AMB_E := 0.48   # A9: the rooms' ambient light (was 0.55)
const FOG_COLD := Color("1c2430")   # A9: the fog leans to a cold blue-grey
const MOON := Color("7f8db0")
const NIGHT_SKY := Color("05080f")   # a gate's rooms by night (the night backdrops)
const NIGHT_FOG := Color("16233c")
const NIGHT_AMB := Color("2c3856")
var _night := false
var _amb := Color()   # R81: the room's ambient colour, kept while a map is shown


static func icon_key(u: Dictionary) -> String:
	return "%s|%d|%d|%d" % [u.get("kind", ""), int(u.get("rank", 0)), 1 if u.get("boss", false) else 0, int(u.get("stage", 0))]


## Fetches the art of any kind not seen yet, in one call, and keeps it for the session.
func _fetch_icons(units: Array) -> void:
	var want := []
	var keys := []
	for u in units:
		var k := icon_key(u)
		if not _tex.has(k) and not keys.has(k):
			keys.append(k)
			want.append({"kind": u.get("kind", ""), "rank": u.get("rank", 0), "boss": u.get("boss", false), "stage": u.get("stage", 0)})
	if want.is_empty():
		return
	var res: Dictionary = Bridge.call_cmd({"cmd": "icons", "list": want})
	var svgs: Array = res.get("data", {}).get("svg", []) if res.get("ok", false) else []
	for i in keys.size():
		_tex[keys[i]] = preload("res://scripts/pics.gd").texture(str(svgs[i]), 256) if i < svgs.size() else null
var _view := ""
var figure_style := "models"   # models: bodies built in code (model.gd); paintings: the game's own art on cards


## Switches between built bodies and the game's paintings: every fighter is built again where it stands.
func set_figure_style(style: String, state: Dictionary) -> void:
	if style == figure_style:
		return
	end_raisings()
	figure_style = style
	for f in figures.values():   # Options can be open while a blow is still landing: whoever is in it leaves when it has
		f.visible = false
		f.process_mode = Node.PROCESS_MODE_DISABLED
		get_tree().create_timer(3.0).timeout.connect(f.queue_free)
	figures.clear()
	sync(state, false)


func _ready() -> void:
	get_viewport().size_changed.connect(_place_cam)
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.rotation_degrees = ISO_ROT   # true isometric
	cam.near = 1.0
	cam.far = 120.0
	add_child(cam)

	var we := WorldEnvironment.new()
	_env = Environment.new()
	_env.background_mode = Environment.BG_COLOR
	_env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	_env.ambient_light_energy = AMB_E
	_env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	# A4: one grade over the whole view: a little less colour, a little more contrast, so the packs' toy colours sit
	# in the candlelight instead of shouting over it
	_env.adjustment_enabled = true
	# A9: grimmer: a little less colour again and a cold low fog, so the torches and lanterns carry the scene
	_env.adjustment_saturation = 0.76
	_env.adjustment_contrast = 1.1
	_env.adjustment_brightness = 0.96
	_env.glow_enabled = true
	_env.glow_intensity = 0.6
	_env.glow_bloom = 0.08
	_env.fog_enabled = true
	_env.fog_density = 0.012
	_env.fog_height = 0.35   # A9: thicker near the ground, so the far edges sink into a cold haze
	_env.fog_height_density = 0.18
	we.environment = _env
	add_child(we)

	# a soft light from behind the viewer that only bodies catch (layer 2), so a dark cloak still reads on a dark floor
	_fill = DirectionalLight3D.new()
	var fill := _fill
	fill.light_cull_mask = 2
	fill.light_color = Color("d8c8b4")
	fill.light_energy = 0.9
	fill.light_specular = 0.0
	fill.rotation = Vector3(-0.6, 0.15, 0)
	add_child(fill)
	_sun = DirectionalLight3D.new()
	_sun.rotation_degrees = Vector3(-52, 25, 0)
	_sun.light_energy = 0.75
	_sun.shadow_enabled = true
	# the camera looks straight down a fixed slant (orthogonal): one shadow map covers the whole field, where the
	# default four splits drew every caster four times
	_sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
	_sun.directional_shadow_max_distance = 60.0
	add_child(_sun)

	_floor_root = Node3D.new()
	add_child(_floor_root)
	_props_root = Node3D.new()
	add_child(_props_root)
	_bank = FogBank.new()
	add_child(_bank)

	_ring = MeshInstance3D.new()
	var tor := TorusMesh.new()
	tor.inner_radius = 0.5
	tor.outer_radius = 0.58
	tor.rings = 32
	_ring.mesh = tor
	var rm := StandardMaterial3D.new()
	rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rm.albedo_color = TARGET_COL   # R101: the foes' own rims are red now: your target's mark is bone-gold
	rm.emission_enabled = true
	rm.emission = TARGET_COL
	rm.emission_energy_multiplier = 2.0
	_ring.material_override = rm
	_ring.visible = false
	_ring.scale = Vector3(1.22, 1, 1.22)
	add_child(_ring)
	_aim_line = MeshInstance3D.new()
	var am := StandardMaterial3D.new()
	am.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	am.albedo_color = Color(0.9, 0.3, 0.2, 0.75)
	am.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	am.cull_mode = BaseMaterial3D.CULL_DISABLED
	am.no_depth_test = true
	_aim_line.material_override = am
	_aim_line.visible = false
	add_child(_aim_line)
	world = World.new()
	add_child(world)
	set_theme(-1)
	set_view(11.0, Vector2(-190, 30))


## The camera's zoom (world units on screen, top to bottom) and where the scene's centre sits, in pixels from the
## screen's centre (negative x: left), so the panels never cover it.
## R101: the yard and the maps keep the true isometric look (orthogonal); a fight is seen through a lens, from in
## front and a little above, your side on the left and the foes on the right, the room's back wall behind them.
const ISO_ROT := Vector3(-35.264, 45, 0)
const FIGHT_ROT := Vector3(-48, 0, 0)
const FIGHT_FOV := 34.0
const FIGHT_SIZE := 11.8   # how much of the field (world units, top to bottom) shows through the fight's lens after a fight, beside the sheet
const BATTLE_SIZE := 9.8   # R115: and during one, when nothing stands beside the field
const FIGHT_FOCUS := Vector3(0, 0.6, -0.35)
var _view_size := 11.0
var _view_off := Vector2.ZERO:
	set(v):
		_view_off = v
		_place_cam()
var ui_bottom := 0.0   # how much taller than usual the action bar stands: the fight moves up by half of it
var _zoom := 1.0   # the player's own zoom (mouse wheel), on top of each view's size
var _persp := false
var _cam_rot := ISO_ROT
## where the camera looks and how much it takes in; set them (or tween them) and the camera follows
var cam_focus := Vector3(0, 0.6, 0):
	set(v):
		cam_focus = v
		_place_cam()
var cam_size := 11.0:
	set(v):
		cam_size = v
		_place_cam()
var _cam_tw: Tween


func zoom_by(f: float) -> void:
	_zoom = clampf(_zoom * f, 0.55, 1.4)
	cam_size = _view_size * _zoom


## An isometric view (the yard, the maps, the title) or, with persp, the fight's lens.
func set_view(size: float, offset_px: Vector2, persp := false, rot := ISO_ROT, focus := Vector3(0, 0.6, 0)) -> void:
	if _cam_tw and _cam_tw.is_valid():
		_cam_tw.kill()
	if _off_tw and _off_tw.is_valid():
		_off_tw.kill()
	_moves += 1   # a camera move still under way does not come back over the new view
	_punch = 0.0
	_view_size = size
	_view_off = offset_px
	_persp = persp
	_cam_rot = rot
	cam.projection = Camera3D.PROJECTION_PERSPECTIVE if persp else Camera3D.PROJECTION_ORTHOGONAL
	cam.fov = FIGHT_FOV
	_aim()
	cam_size = size * _zoom   # (the setters place the camera)
	cam_focus = focus


func _fight_view() -> void:
	set_view(_fight_size(), _fight_off(), true, FIGHT_ROT, FIGHT_FOCUS)


## R115: in a fight the field has the whole window (the log, when open, takes its right side); between rooms the sheet
## stands on the right and the field moves over for it.
var in_battle := false
var log_open := false
var _off_tw: Tween
var _leaning := 0

func _fight_size() -> float:
	return BATTLE_SIZE if in_battle else FIGHT_SIZE


func _fight_off() -> Vector2:
	if in_battle:
		return Vector2(-120 if log_open else 0, 14)
	return Vector2(-135, 10 - ui_bottom / 2.0)


## Moves the fight's view over to where the screen's layout now leaves it room.
func fight_layout(t := 0.45) -> void:
	if _view != "fight" or not _persp:
		return
	var off := _fight_off()
	var size := _fight_size()
	if off.is_equal_approx(_view_off) and is_equal_approx(size, _view_size):
		return
	_view_size = size
	if _off_tw and _off_tw.is_valid():
		_off_tw.kill()
	if not feel or t <= 0.0:
		_view_off = off
		cam_size = size * _zoom
		return
	_off_tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_off_tw.tween_property(self, "_view_off", off, t)
	if _leaning == 0 and not intro_on:   # (a lean toward a big moment goes back to the new view by itself)
		_off_tw.tween_property(self, "cam_size", size * _zoom, t)


func _place_cam() -> void:
	if cam == null:
		return
	var px := cam_size / 900.0
	var sz := cam_size * (1.0 - _punch)
	if _persp:   # R115: a window squarer than 16:9 steps back, so the sides of the field are never cut off
		var vs := get_viewport().get_visible_rect().size
		var k := maxf(1.0, (16.0 / 9.0) * vs.y / maxf(1.0, vs.x))
		sz *= k
		px = cam_size * k / maxf(1.0, vs.y)
	if not _persp:
		cam.size = sz
	var d := sz / (2.0 * tan(deg_to_rad(cam.fov) / 2.0)) if _persp else 40.0
	cam.position = cam_focus + cam.basis.z * d - cam.basis.x * _view_off.x * px + cam.basis.y * _view_off.y * px


## The player's own turn of the camera (the right mouse button held and dragged), in degrees: x round the field, y up
## (minus) or down, on top of each view's own angle. A fight and each map keep theirs until the game is closed.
const TILT_LOW := -26.0   # how flat and how steep the view may get
const TILT_HIGH := -80.0
var _turns := {}
var _turn_tw: Tween

func _turn_of() -> Vector2:
	return _turns.get(_view, Vector2.ZERO)


func turn_by(px: Vector2) -> void:
	if intro_on or _view == "menu":   # the title and a boss's entrance keep their own view
		return
	if _turn_tw and _turn_tw.is_valid():
		_turn_tw.kill()
	var v := _turn_of() - Vector2(px.x * 0.3, px.y * 0.2)
	set_turn(Vector2(wrapf(v.x, -180.0, 180.0), clampf(v.y, TILT_HIGH - _cam_rot.x, TILT_LOW - _cam_rot.x)))


## Back to the view's own angle, the short way round.
func turn_home() -> void:
	if intro_on or _turn_of() == Vector2.ZERO:
		return
	if _turn_tw and _turn_tw.is_valid():
		_turn_tw.kill()
	if not feel:
		set_turn(Vector2.ZERO)
		return
	var at := _view
	_turn_tw = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_turn_tw.tween_method(func(v: Vector2):
		_turns[at] = v
		if _view == at:
			_aim()
			_place_cam(), _turn_of(), Vector2.ZERO, 0.4)


func set_turn(v: Vector2) -> void:
	_turns[_view] = v
	_aim()
	_place_cam()


## Points the camera; what faces it, lights it or stands in its way follows.
func _aim() -> void:
	var v := _turn_of()
	cam.rotation_degrees = _cam_rot + Vector3(v.y, v.x, 0)
	_fill.rotation.y = 0.15 + deg_to_rad(v.x)
	_turn_overheads()
	_clear_sight(not feel)


## The tall things along the back and the left of a room, and behind the yard, each side under a node of its own, so that
## a side sinks into the floor when the camera comes round behind it. Lights stay where they are.
var _sides: Array = []   # [node, the ways it lies from the middle (x, z), open now]

const BACK := Vector2(0, -1)
const LEFT := Vector2(-1, 0)
const YARD_BACK := Vector2(-0.7071, -0.7071)

## from: [a way, how far out that side begins] for one side or two (what lies in both is a corner).
func _part_sides(root: Node3D, from: Array) -> Array:
	var out := []
	for s in [[from[0][0]]] if from.size() == 1 else [[from[0][0]], [from[1][0]], [from[0][0], from[1][0]]]:
		var n := Node3D.new()
		n.set_meta("live", true)   # (each side is drawn in bulk by itself)
		out.append([n, s, true])
	var all: Array = []
	for c in root.get_children():
		all.append_array(c.get_children() if c.has_meta("walls") else [c])
	for c in all:
		if not (c is Node3D) or c is Light3D or c is CPUParticles3D or c.is_queued_for_deletion() or c.name == "Shaft":
			continue
		var on := from.map(func(f): return f[0].dot(Vector2(c.position.x, c.position.z)) > f[1])
		if on.has(true) and _top_of(c) > 0.6:
			var side: Node3D = out[2 if on.count(true) == 2 else on.find(true)][0]
			c.get_parent().remove_child(c)
			side.add_child(c)
	for s in out:
		root.add_child(s[0])
	return out


static func _top_of(n: Node3D) -> float:   # how high it stands
	var top := -INF
	for m in [n] + n.find_children("*", "MeshInstance3D", true, false):
		if m is MeshInstance3D and m.mesh:
			top = maxf(top, (m.global_transform * m.get_aabb()).end.y)
	return top


func _clear_sight(now := false) -> void:
	var from := Vector2(sin(cam.rotation.y), cos(cam.rotation.y))   # where the camera stands
	for s in _sides:
		if not is_instance_valid(s[0]):
			continue
		var open: bool = not s[1].any(func(w): return w.dot(from) > 0.15)
		if open == s[2]:
			continue
		s[2] = open
		var n: Node3D = s[0]
		if n.has_meta("tw"):
			(n.get_meta("tw") as Tween).kill()
			n.remove_meta("tw")
		if now:
			n.visible = open
			n.scale.y = 1.0
			continue
		n.visible = true
		var tw := n.create_tween().set_trans(Tween.TRANS_SINE)
		n.set_meta("tw", tw)
		tw.tween_property(n, "scale:y", 1.0 if open else 0.02, 0.22)
		if not open:
			tw.tween_callback(n.hide)


## The bars and signs over each fighter face the camera: turned again when the view changes.
func _turn_overheads() -> void:
	for f in figures.values():
		f.face(cam.global_transform.basis)


var _moves := 0

## R101: a room opens: the camera comes down out of the dark onto the field.
func enter_move() -> void:
	if not feel or not _persp:
		return
	if _off_tw and _off_tw.is_valid():   # the move over from the last room's view is not where this one ends
		_off_tw.kill()
		_view_off = _fight_off()
	var s0 := _view_size * _zoom
	cam_focus = FIGHT_FOCUS + Vector3(0, 0.4, -1.4)
	cam_size = s0 * 1.2
	await cam_move(FIGHT_FOCUS, s0, 0.95)


## R101: a big moment (a boss falls, your strongest spell lands): the camera leans in toward it a little, holds, and
## goes back, unless the view changed meanwhile.
func lean_in(at: Vector3, share := 0.3, zoom := 0.88, t_in := 0.35, hold := 0.6, t_out := 0.6, until := Callable()) -> void:
	if not feel or not _persp:
		return
	var f0 := FIGHT_FOCUS
	var id := _moves
	_leaning += 1
	await cam_move(f0.lerp(Vector3(at.x, f0.y, at.z), share), _view_size * _zoom * zoom, t_in)
	if id == _moves:
		await get_tree().create_timer(hold).timeout
	while until.is_valid() and id == _moves and not until.call():
		await get_tree().process_frame
	_leaning -= 1
	if id == _moves:
		await cam_move(f0, _view_size * _zoom, t_out)


## A slow move of the camera to another focus and size (big moments); returns when there.
func cam_move(focus: Vector3, size: float, t: float) -> void:
	if _cam_tw and _cam_tw.is_valid():
		_cam_tw.kill()
	_cam_tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_cam_tw.set_ignore_time_scale(true)   # a stopped world does not stop the camera
	_cam_tw.tween_property(self, "cam_focus", focus, t)
	_cam_tw.tween_property(self, "cam_size", size, t)
	await get_tree().create_timer(t, true, false, true).timeout   # (not the tween's end: a newer move may kill it)


func _process(dt: float) -> void:
	_t += dt
	_feel_step(dt)
	_ring.rotation.y += dt * 1.2
	if _bank.visible:
		_bank.step(dt, _env.fog_light_color - _fog_base, _lair_state == "wrath", _sides[0][2], _sides[1][2])
	if _lair_runes and is_instance_valid(_lair_runes):   # R111: the boss's ring of runes turns slowly
		_lair_runes.rotation.y += dt * float(_lair_runes.get_meta("spin", 0.25))
	if _view == "valley":
		world.mist.air(_sun.light_color * _sun.light_energy, _env.ambient_light_color * _env.ambient_light_energy, _env.background_color)
	_critters_step()
	if _view == "yard" and not _duty.is_empty():
		_yard_step(dt)
	for i in _torches.size():
		_torches[i].light_energy = 1.4 + 0.25 * sin(_t * 7.0 + i * 1.7) + 0.12 * sin(_t * 13.0 + i)
	if _view == "yard":
		for f in figures.values():
			f.idle(_t)
	for fl in _flames:   # R79: the campfire's tongues lick up and fall back
		if is_instance_valid(fl[0]):
			var k: float = 1.0 + 0.16 * sin(_t * fl[1] + fl[2]) + 0.08 * sin(_t * fl[1] * 2.3 + fl[2])
			fl[0].scale = Vector3(1.0 + (k - 1.0) * 0.4, k, 1.0 + (k - 1.0) * 0.4)
	if _fire and is_instance_valid(_fire):
		_fire.light_energy = 2.6 + 0.5 * sin(_t * 9.0) + 0.3 * sin(_t * 15.3 + 1.0) + 0.2 * sin(_t * 3.1)
	if _sky_storm and _flash_t <= 0.0:   # R88: far off, now and then, the storm lights the sky
		_next_flash -= dt
		if _next_flash <= 0.0:
			_next_flash = _rng.randf_range(5.0, 12.0)
			lightning(false)
	for b in _bobbers:
		if is_instance_valid(b[0]):
			b[0].position.y = b[1] + 0.12 * sin(_t * 0.9 + b[2])
			b[0].rotation.y += dt * 0.08 * (1.0 if int(b[2] * 10) % 2 == 0 else -1.0)


## The light from above in the place shown: the yard and a gate worn by night are under the moon.
func _room_sun() -> void:
	_sun.light_color = MOON if _theme == -1 or _night else THEMES.get(_theme, THEMES[-1])[2]
	_sun.light_energy = 0.45 if _theme == -1 else (0.6 if _night else 0.75)


## The look for where a fight happens: a gate's own theme, or the Tower, the Rift or a siege.
static func place_theme(place: String, gate: int) -> int:
	return PLACE_THEMES.get(place, gate)


# ---------- the place
## night: a night backdrop is worn for this gate, so its rooms lie under the moon.
## room: which room of the place this is; each is laid and dressed in its own way (the same room always the same).
func set_theme(gate: int, night := false, room := 0) -> void:
	if gate == _theme and night == _night and room == _room:
		return
	_theme = gate
	_night = night
	_room = room
	var th: Array = THEMES.get(gate, THEMES[-1])
	_env.background_color = NIGHT_SKY if night else th[1]
	_env.fog_light_color = th[1].lerp(FOG_COLD, 0.4).lightened(0.04) if not night else th[1].lerp(NIGHT_FOG, 0.75)
	_fog_base = _env.fog_light_color
	_wx_key = ""   # R88: the new place gets the day's sky again
	_day = -2   # R98: and the hour's light
	for c in _floor_root.get_children():
		c.queue_free()
	for c in _props_root.get_children():
		c.queue_free()
	_torches.clear()
	_bobbers.clear()
	_critters.clear()
	_flames.clear()
	_fire = null
	_lair_clear()
	_clear_mess()
	var yard := gate == -1
	if yard:   # home: the last blows' numbers and flashes stay behind
		for n in get_tree().get_nodes_in_group("fight_fx"):
			if n.get_parent() == self:
				n.queue_free()
		_stack.clear()
	# R79: the yard is under the moon; the fire, not the sky, gives the warm light
	_room_sun()
	_amb = Color("3a3f52").darkened(0.2) if yard else (NIGHT_AMB if night else th[2].darkened(0.55))
	_env.ambient_light_color = _amb
	_rng.seed = 7919 * (gate + 3) + 104729 * room
	_plan = PLANS[posmod(room + gate, PLANS.size())] if gate in DOORS else {"deep": [], "door": -1, "side": -1}
	var stone := StandardMaterial3D.new()
	stone.albedo_color = th[0]
	stone.roughness = 0.95
	var tile := BoxMesh.new()
	tile.size = Vector3(TILE * (0.995 if yard else 0.96), 0.25, TILE * (0.995 if yard else 0.96))
	# one MultiMesh for the whole floor: each tile slightly sunk or raised, slightly lighter or darker
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	mm.mesh = tile
	var apron := [] if yard or gate == 11 else _apron()
	mm.instance_count = COLS * ROWS + apron.size()
	var i := 0
	var cracks: Array[Vector3] = []
	for x in COLS:
		for z in ROWS:
			var p := Vector3((x - COLS / 2.0 + 0.5) * TILE, -0.125 + _rng.randf_range(-0.03, 0.03), (z - ROWS / 2.0 + 0.5) * TILE)
			var bs := Basis().rotated(Vector3.UP, _rng.randf_range(-0.02, 0.02))
			if gate == 11 and (absf(p.x) > 4.6 or absf(p.z) > 3.0):
				# the Rift: the edge of the floor has broken away; what is left hangs at odd heights or is gone
				if _rng.randf() < 0.4:
					p.y = -60.0   # gone
				else:
					p.y += _rng.randf_range(-0.9, 0.25)
					bs = Basis.from_euler(Vector3(_rng.randf_range(-0.12, 0.12), _rng.randf_range(-0.3, 0.3), _rng.randf_range(-0.12, 0.12)))
			mm.set_instance_transform(i, Transform3D(bs, p))
			var k := _rng.randf_range(0.75, 1.15)
			if yard:
				# trodden earth with moss in it, darker towards the edges where nobody walks
				var d := clampf(Vector2(p.x, p.z).length() / 6.0, 0.0, 1.0)
				var moss := _rng.randf()
				var kk := k * (1.05 - d * 0.35)
				mm.set_instance_color(i, Color(kk * (0.95 - moss * 0.15), kk * (0.92 + moss * 0.12), kk * (0.8 - moss * 0.1)))
				p.y = -0.125 + _rng.randf_range(-0.015, 0.015)
				mm.set_instance_transform(i, Transform3D(bs, p))
			else:
				mm.set_instance_color(i, Color(k, k, k))
			if gate == 10 and _rng.randf() < 0.22:
				cracks.append(p + Vector3(0, 0.128, 0))
			i += 1
	for a in apron:
		var k: float = a[1]
		mm.set_instance_transform(i, Transform3D(Basis().rotated(Vector3.UP, a[2]), a[0]))
		mm.set_instance_color(i, Color(k, k, k))
		i += 1
	stone.vertex_color_use_as_albedo = true
	if yard or not _kit_floor(mm, th):   # a room has worn flagstones laid on the same spots
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.material_override = stone
		_floor_root.add_child(mmi)
	for c in cracks:
		_floor_root.add_child(_crack(c, th[3]))
	match gate:
		10: _add_tower(th)
		11: _add_rift(th)
		12: _add_siege(th)
		-1: _add_yard(th)
		_: _add_gate_room(gate, th)
	if gate in [1, 3, 5, 6, 10, 7, 8, 9] or _of_stone():
		_kit_walls(gate, th)
	if gate in DOORS:
		_ways(gate, th)
	_q_dress(gate, th)   # props and plants round the field's edges
	_a9_dress(gate, th)   # graveyard pieces and more clutter round the edges; bats, rats
	_clear_ways()
	# the room's still pieces drawn in bulk (a hundred stones and candles as a few draws); what moves stays apart
	for fl in _flames:
		fl[0].set_meta("live", true)
	for b in _bobbers:
		b[0].set_meta("live", true)
	_sides = _part_sides(_props_root, [[YARD_BACK, 3.2]] if yard else [[BACK, 3.6], [LEFT, 5.7]])
	for s in _sides:
		Batch.bake(s[0])
	Batch.bake(_props_root)
	_clear_sight(true)
	if not yard:
		_bank.dress(gate, th, _torches, NIGHT_FOG if night else Color(NIGHT_FOG, 0.0), get_parent().get("_night") != null)


func _glow(c: Color, energy := 3.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = energy
	return m


func _rock_mat(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = 1.0
	return m


## Shapes are shared by size, so Batch.bake can fold copies into one draw (a new mesh per call never batches).
## Shared: never change a shape you got from _box or _cyl.
static var _shapes := {}

func _box(size: Vector3, pos: Vector3, mat: Material, parent: Node3D = null) -> MeshInstance3D:
	var b: BoxMesh = _shapes.get(size)
	if b == null:
		b = BoxMesh.new()
		b.size = size
		_shapes[size] = b
	var mi := MeshInstance3D.new()
	mi.mesh = b
	mi.material_override = mat
	mi.position = pos
	(parent if parent else _props_root).add_child(mi)
	return mi


## A glowing seam in a floor tile: two or three thin bright strips at odd angles.
func _crack(at: Vector3, c: Color) -> Node3D:
	var n := Node3D.new()
	n.position = at
	n.rotation.y = _rng.randf_range(0, PI)
	var m := _glow(c.lerp(Color("ffd070"), 0.3), 2.5)
	var x := -0.3
	for j in _rng.randi_range(2, 3):
		var ln := _rng.randf_range(0.18, 0.34)
		var seg := _box(Vector3(ln, 0.01, 0.025), Vector3(x + ln / 2.0, 0, _rng.randf_range(-0.12, 0.12)), m, n)
		seg.rotation.y = _rng.randf_range(-0.7, 0.7)
		x += ln * 0.8
	return n


## Light that drifts up (embers) or hangs and wanders (motes), over the whole field.
func _drift(c: Color, up: float, amount: int, size: float) -> void:
	var p := CPUParticles3D.new()
	p.amount = amount
	p.lifetime = 6.0
	p.preprocess = 6.0
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(COLS / 2.0, 0.2, ROWS / 2.0)
	p.position = Vector3(0, 0.1 if up > 0 else -1.5, 0)
	p.direction = Vector3(0, 1, 0)
	p.spread = 25.0
	p.gravity = Vector3(0, 0, 0)
	p.initial_velocity_min = up * 0.5
	p.initial_velocity_max = up
	var q := QuadMesh.new()
	q.size = Vector2(size, size)
	var m := _glow(c, 3.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.2, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	_props_root.add_child(p)


func _light(pos: Vector3, c: Color, rng := 6.0, flicker := true) -> void:
	var l := OmniLight3D.new()
	l.light_color = c
	l.omni_range = rng
	l.light_energy = 1.4
	l.position = pos
	_props_root.add_child(l)
	if flicker:
		_torches.append(l)


## The Hell Tower: a ring of black spires around a scorched floor, cracks of fire, embers rising.
func _add_tower(th: Array) -> void:
	for j in 6:
		_own(["hell_spire", "hell_spire_b"][j % 2], Vector3(-COLS / 2.0 + 0.8 + j * (COLS - 1.6) / 5.0, 0, -ROWS / 2.0 - 0.25), _rng.randf_range(-0.5, 0.5), _rng.randf_range(0.6, 1.1))
	for j in 4:
		_own(["hell_spire_b", "hell_spire"][j % 2], Vector3(-COLS / 2.0 - 0.3, 0, -ROWS / 2.0 + 1.0 + j * (ROWS - 1.5) / 3.0), PI / 2.0 + _rng.randf_range(-0.5, 0.5), _rng.randf_range(0.6, 1.1))
	# chained braziers of hellfire at the far corners
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 + 0.55), Vector3(COLS / 2.0 - 0.6, 0, -ROWS / 2.0 + 0.55), Vector3(-COLS / 2.0 + 0.5, 0, ROWS / 2.0 - 0.8)]:
		_own("hell_brazier", pos, PI / 4.0)
		_light(pos + Vector3(0, 1.3, 0), th[3], 7.0)
	_light(Vector3(0, -0.3, 0), Color("ff3010"), 9.0, false)   # the floor's own glow from below
	_drift(Color("ff8a3a"), 0.8, 90, 0.05)


## The Rift: what is left of a floor hanging over nothing, stones drifting past, pale motes in the dark.
func _add_rift(th: Array) -> void:
	for j in 16:
		var a := _rng.randf_range(0, TAU)
		var r := _rng.randf_range(6.8, 10.0)
		var pos := Vector3(cos(a) * r, _rng.randf_range(-2.0, 1.5), sin(a) * r * 0.75)
		if pos.x > 2.0 and pos.z > 2.0:
			pos.y -= 3.0   # never between the camera and the fight
		var n := _own(["rift_isle", "rift_isle_b", "rift_isle_c"][j % 3], pos, _rng.randf_range(0, TAU), _rng.randf_range(0.7, 1.5))
		n.rotation = Vector3(_rng.randf_range(-0.2, 0.2), n.rotation.y, _rng.randf_range(-0.2, 0.2))
		_bobbers.append([n, pos.y, _rng.randf_range(0, TAU)])
	# standing shards at the floor's broken edge
	for j in 6:
		_own("rift_shard", Vector3(-COLS / 2.0 + 0.6 + j * 2.1, 0, -ROWS / 2.0 + 0.3), _rng.randf_range(0, TAU), _rng.randf_range(0.6, 1.2))
	_light(Vector3(-4, 2.0, -3), th[3], 9.0)
	_light(Vector3(4, 2.0, -3), th[3], 9.0)
	_drift(Color("c8f0e0"), 0.15, 70, 0.04)


## A siege: the town's own wall behind your line, a barred gate, braziers on the walk, cold night.
func _add_siege(th: Array) -> void:
	# the curtain wall up the left edge with the gatehouse in the middle of it, and the rampart along the back
	var wall_x := -COLS / 2.0 - 0.75
	_own("gatehouse", Vector3(wall_x, 0, 0), PI / 2.0, 0.95)
	for s in [-1.0, 1.0]:
		_own("wall", Vector3(wall_x, 0, s * 3.7), PI / 2.0, 1.0)
	_own("wall_tower", Vector3(wall_x + 0.1, 0, -ROWS / 2.0 - 0.9), PI / 4.0, 0.95)
	for j in 3:
		_own("wall_broken" if j == 1 else "wall", Vector3(-COLS / 2.0 + 2.6 + j * 3.95, 0, -ROWS / 2.0 - 0.8), 0.0, 0.95)
	# fire bowls, barricades and spent arrows
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 + 0.4), Vector3(COLS / 2.0 - 0.8, 0, -ROWS / 2.0 + 0.4), Vector3(-COLS / 2.0 + 0.5, 0, 2.6), Vector3(-COLS / 2.0 + 0.5, 0, -2.6)]:
		_brazier(pos, th[3])
	for j in 3:
		_own("barricade", Vector3(_rng.randf_range(5.4, 5.9), 0, -3.0 + j * 2.8), PI / 2.0 + _rng.randf_range(-0.3, 0.3), 0.9)
	for j in 9:
		_own("arrows", Vector3(_rng.randf_range(-5, 5), 0, _rng.randf_range(-3.8, 3.8)), _rng.randf_range(0, TAU), _rng.randf_range(0.7, 0.95))


func _add_props(th: Array) -> void:
	for j in 5:   # broken columns along the far edges
		_own(["drowned_column", "drowned_stump"][_rng.randi() % 2], Vector3(-COLS / 2.0 + 1.0 + j * (COLS - 2.0) / 4.0, 0, -ROWS / 2.0 - 0.4), _rng.randf_range(0, TAU), 0.9)
	for j in 3:
		_own("drowned_stump", Vector3(-COLS / 2.0 - 0.4, 0, -ROWS / 2.0 + 1.5 + j * 2.4), _rng.randf_range(0, TAU), 0.9)
	for j in 10:   # rubble off the fighting lanes
		var pz := (ROWS / 2.0 - 0.5) if _rng.randi() % 2 == 0 else (-ROWS / 2.0 + 0.5)
		_own(["debris", "rocks", "rocks_tall"][j % 3], Vector3(_rng.randf_range(-COLS / 2.0 + 0.5, COLS / 2.0 - 0.5), 0, pz + _rng.randf_range(-0.2, 0.2)), _rng.randf_range(0, TAU), _rng.randf_range(0.7, 1.1))
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 + 0.2), Vector3(COLS / 2.0 - 0.6, 0, -ROWS / 2.0 + 0.2), Vector3(-COLS / 2.0 + 0.2, 0, ROWS / 2.0 - 0.8)]:
		_brazier(pos, th[3])


# ---------- R80: every gate its own room
## Spots along the room's edges, out of the fighting lanes: "back" runs along the far right edge (z = -4.3), "left"
## along the far left edge (x = -6.3); "front" and "right" are the near edges, for low things only.
func _edge(which: String, t: float, inset := 0.0) -> Vector3:
	match which:
		"back":
			var x := lerpf(-5.6, 5.6, t)
			return Vector3(x, 0, -4.35 + inset - (_deep_at(x) if inset < -0.15 else 0.0))   # what stands against the wall goes back with it
		"left":
			return Vector3(-6.35 + inset, 0, lerpf(-3.6, 3.6, t))
		"front":
			return Vector3(lerpf(-5.6, 5.6, t), 0, 4.3 - inset)
		_:
			return Vector3(6.3 - inset, 0, lerpf(-3.6, 3.6, t))


func _blob(r: float, h: float, mat: Material, pos: Vector3, parent: Node3D = null) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = r
	s.height = h
	s.radial_segments = 10
	s.rings = 5
	return _mesh(s, mat, pos, Vector3.ZERO, parent)


func _pool(pos: Vector3, r: float, c: Color, alpha := 1.0) -> void:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(c, alpha)
	m.metallic = 0.4
	m.roughness = 0.06
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	var d := _mesh(_cyl(r, r, 0.012), m, pos + Vector3(0, 0.006, 0))
	d.scale = Vector3(1.0, 1.0, _rng.randf_range(0.6, 1.0))
	d.rotation.y = _rng.randf_range(0, PI)


func _candles(pos: Vector3, n: int, flame: Color) -> void:
	@warning_ignore("integer_division")
	for j in clampi(n / 2, 1, 3):
		var at := pos + Vector3(_rng.randf_range(-0.25, 0.25), 0, _rng.randf_range(-0.25, 0.25))
		_kit(["candle_triple", "candle_lit", "candle_melted"][j % 3], at, _rng.randf_range(0, TAU), 0.42)
	_light(pos + Vector3(0, 0.6, 0), flame, 3.2)


func _brazier(pos: Vector3, fire: Color) -> void:
	_own("fire_bowl", pos, _rng.randf_range(0, TAU))
	_light(pos + Vector3(0, 1.4, 0), fire, 6.0)


## A set piece of ours (art/own) by name, at its own size: a unit of the model is a tile of the floor.
func _own(kit: String, pos: Vector3, yaw := 0.0, s := 1.0, parent: Node3D = null) -> Node3D:
	return _kit("own/" + kit, pos, yaw, s, parent)


## Things that fall slowly from above: ash, rust flakes.
func _fall(c: Color, amount: int, size: float, glow := 1.0) -> void:
	var p := CPUParticles3D.new()
	p.amount = amount
	p.lifetime = 9.0
	p.preprocess = 9.0
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(COLS / 2.0, 0.1, ROWS / 2.0)
	p.position = Vector3(0, 4.5, 0)
	p.direction = Vector3(0.2, -1, 0.1)
	p.spread = 20.0
	p.gravity = Vector3(0, -0.05, 0)
	p.initial_velocity_min = 0.35
	p.initial_velocity_max = 0.6
	p.angular_velocity_min = -90.0
	p.angular_velocity_max = 90.0
	var q := QuadMesh.new()
	q.size = Vector2(size, size * 0.7)
	var m := _glow(c, glow) if glow > 0.0 else _rock_mat(c)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.15, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	_props_root.add_child(p)


func _add_gate_room(gate: int, th: Array) -> void:
	match gate:
		0: _room_warren(th)
		1: _room_crypt(th)
		2: _room_barrow(th)
		3: _room_cathedral(th)
		4: _room_orchard(th)
		5: _room_throne(th)
		6: _room_abbey(th)
		_: _add_props(th)


## Rat Warren: walls of packed earth full of burrows (eyes in some), pit props, puddles, straw, a green damp in the air.
func _room_warren(th: Array) -> void:
	var banks := ["earth_burrow", "earth_bank", "earth_burrows"]
	for j in 0 if _of_stone() else 9:
		_own(banks[_rng.randi() % 3 if j % 2 else 0], _edge("back", j / 8.0, _rng.randf_range(-0.45, -0.2)), _rng.randf_range(-0.12, 0.12), _rng.randf_range(0.85, 1.12))
	for j in 6:
		_own(banks[(j + 1) % 3], _edge("left", j / 5.0, _rng.randf_range(-0.5, -0.25)), PI / 2.0 + _rng.randf_range(-0.12, 0.12), _rng.randf_range(0.85, 1.12))
	for t in [0.25, 0.7]:   # pit props holding the roof up
		_own("pit_prop", _edge("back", t, 0.75), _rng.randf_range(-0.06, 0.06))
	for j in 7:
		var at := Vector3(_rng.randf_range(-5.4, 5.4), 0, _rng.randf_range(-3.8, 3.8))
		if absf(at.x) < 4.3 and absf(at.z) < 3.4 and _rng.randf() < 0.5:
			at.z = 3.85 * signf(at.z)
		_pool(at, _rng.randf_range(0.25, 0.6), Color("343a2c"), 0.6)   # murky and see-through: opaque, they read as holes in the floor
	for at in [Vector3(-5.4, 0, -3.3), Vector3(5.4, 0, 3.8), Vector3(-5.5, 0, 3.5)]:
		_own("nest", at, _rng.randf_range(0, TAU))
	for at in [_edge("left", 0.2, 0.95), _edge("back", 0.8, 0.95)]:
		_brazier(at, th[3])
	_drift(Color("9ab080"), 0.06, 30, 0.035)


## Sunken Crypt: drowned floor, stone coffins along the walls (one lid pushed aside), columns half under the water.
func _room_crypt(th: Array) -> void:
	var water := Color("2a5a5a")
	for j in 6:
		_kit("coffin_decorated" if j % 2 else "coffin", _edge("back", (j + 0.5) / 6.0, 0.35), PI / 2.0 + _rng.randf_range(-0.05, 0.05), 0.4)
	for j in 4:
		var col := _own("drowned_stump" if j in [1, 2] else "drowned_column", _edge("left", (j + 0.5) / 4.0, 0.2), _rng.randf_range(0, TAU), 0.9)
		col.rotation = Vector3(_rng.randf_range(-0.07, 0.07), col.rotation.y, _rng.randf_range(-0.07, 0.07))
	# the water: wide still sheets at the edges and pools in the room
	for at in [Vector3(-5.2, 0, 0), Vector3(0, 0, -3.6), Vector3(-4.8, 0, -3.4), Vector3(5.2, 0, 3.6), Vector3(-5.4, 0, 3.4)]:
		_pool(at, _rng.randf_range(1.0, 1.6), water, 0.62)
	for j in 6:
		_pool(Vector3(_rng.randf_range(-4.0, 4.0), 0, _rng.randf_range(-3.0, 3.0)), _rng.randf_range(0.3, 0.6), water, 0.55)
	var gl := OmniLight3D.new()
	gl.light_color = Color("70d0c0")
	gl.omni_range = 5.0
	gl.light_energy = 0.9
	gl.position = Vector3(-4.8, 0.3, -3.4)
	_props_root.add_child(gl)
	_candles(_edge("back", 0.5, 1.0), 4, th[3])
	_drift(Color("a8e0e0"), 0.25, 40, 0.03)


## Ashen Barrow: grave mounds with stone doors, a ring of standing stones, ash heaps, embers in the cracks and the air.
func _room_barrow(th: Array) -> void:
	for t in [] if _of_stone() else [0.12, 0.42, 0.72]:
		_own("barrow_mound", _edge("back", t, -0.75), _rng.randf_range(-0.1, 0.1), _rng.randf_range(0.9, 1.1))
	for t in [0.3, 0.8]:
		_own("barrow_mound", _edge("left", t, -0.75), PI / 2.0 + _rng.randf_range(-0.1, 0.1), _rng.randf_range(0.9, 1.1))
	for j in 5:   # a ring of standing stones in the far corner, two with their marks still hot
		var a := -0.3 + j * 0.42
		var s := _own("standing_stone_hot" if j % 2 else "standing_stone", Vector3(4.2 + cos(a) * 1.7, 0, -3.9 + sin(a) * 1.7), -PI / 4.0 + (j - 2) * 0.3, _rng.randf_range(0.8, 1.15))
		s.rotation.z = _rng.randf_range(-0.1, 0.1)
	for at in [Vector3(-5.5, 0, 3.6), Vector3(5.5, 0, 3.7), Vector3(5.6, 0, 0.5), Vector3(-5.6, 0, -0.2)]:
		_own("ash_heap", at, _rng.randf_range(0, TAU), _rng.randf_range(0.9, 1.3))
	for j in 14:
		_props_root.add_child(_crack(Vector3(_rng.randf_range(-5.5, 5.5), 0.128, _rng.randf_range(-3.8, 3.8)), th[3]))
	_light(Vector3(-5.0, 1.2, -3.2), th[3], 7.0)
	_light(Vector3(4.6, 1.0, -3.0), th[3], 6.0)
	_drift(th[3], 0.5, 50, 0.05)


## Hollow Cathedral: pointed arches with a stained-glass window, pews down the side, an altar, clusters of candles.
func _room_cathedral(th: Array) -> void:
	for j in 7:
		var foot := _edge("back", j / 6.0, -0.1)
		if _deep_at(foot.x) == 0.0:   # none before the chapel
			_own(_pier(1 if j in [2, 4] else 0), foot, 0.0, 0.66).scale.y = 1.08
	var wc := _edge("back", 0.5, -0.4)
	_own("great_window", wc, 0.0, 0.92)
	var wl := OmniLight3D.new()
	wl.light_color = Color("c06060")
	wl.omni_range = 6.0
	wl.light_energy = 0.8
	wl.position = wc + Vector3(0, 2.0, 1.2)
	_props_root.add_child(wl)
	for j in 5:   # pews along the left edge, turned to the altar end, one knocked over
		var p := _kit("bench", _edge("left", 0.28 + j * 0.17, 0.25), PI / 2.0, 0.5)
		if j == 3:
			p.rotation.z = 0.9
			p.position.y += 0.15
	var al := Vector3(-5.35, 0, -3.45)   # the altar in the far corner
	_own("high_altar", al, PI / 4.0, 0.9)
	for at in [al + Vector3(1.4, 0, 0.6), Vector3(5.6, 0, -3.6), Vector3(5.5, 0, 3.6), Vector3(-5.6, 0, 3.7), Vector3(0.8, 0, -3.7)]:
		_candles(at, 6, th[3])
	_drift(Color("e8d8b0"), 0.08, 26, 0.03)


## Iron Orchard: trees of rusted iron with spiked boughs and chains, a fence of spears, rust flakes falling.
func _room_orchard(th: Array) -> void:
	var spots := [_edge("back", 0.08, 0.2), _edge("back", 0.4, 0.1), _edge("back", 0.75, 0.3), _edge("left", 0.3, 0.3), _edge("left", 0.8, 0.2), _edge("front", 0.08, 0.2)]
	for j in spots.size():
		_own("iron_tree_b" if j % 2 else "iron_tree", spots[j], _rng.randf_range(0, TAU), _rng.randf_range(0.8, 1.15))
	for j in 0 if _of_stone() else 6:   # a fence of spears behind them
		_own("spear_fence", _edge("back", (j + 0.5) / 6.0, -0.4), 0.0, 0.95)
	for j in 0 if _of_stone() else 4:
		_own("spear_fence", _edge("left", (j + 0.5) / 4.0, -0.4), PI / 2.0, 0.95)
	for at in [Vector3(-5.5, 0, 3.6), Vector3(5.6, 0, -3.6)]:
		_brazier(at, th[3])
	for j in 5:
		_pool(Vector3(_rng.randf_range(-5.0, 5.0), 0, 3.8 * (1.0 if j % 2 else -1.0) + _rng.randf_range(-0.2, 0.2)), _rng.randf_range(0.3, 0.5), Color("3a1c10"))
	_fall(Color("a0522a"), 40, 0.07, 0.0)


## Throne of Ash: the empty throne on its dais, gold braziers either side, banners, heaps of gold, ash coming down.
func _room_throne(th: Array) -> void:
	_own("throne", Vector3(2.4, 0, -4.1))   # on the far wall, facing into the room
	for at in [Vector3(0.5, 0, -3.7), Vector3(4.3, 0, -3.7)]:
		_brazier(at, th[3])
	for j in 4:
		_own("banner_great", _edge("back", 0.05 + j * 0.12, -0.25), 0.0, 0.8)
	for j in 3:
		_own("banner_great", _edge("left", 0.15 + j * 0.3, -0.2), PI / 2.0, 0.8)
	for at in [Vector3(-5.4, 0, -3.5), Vector3(5.5, 0, 3.6), Vector3(-5.6, 0, 3.5), Vector3(5.6, 0, -3.7)]:
		_own("gold_heap", at, _rng.randf_range(0, TAU), _rng.randf_range(0.7, 1.05))
	_fall(Color("8a8480"), 45, 0.05, 0.0)
	_drift(th[3], 0.3, 18, 0.04)


## Vane Abbey: shelves of books along the walls, lecterns with open books, pools of spilt ink, pages in the air.
func _room_abbey(th: Array) -> void:
	for j in 5:
		if posmod(j + _room, 2) == 0 or _deep_at(_edge("back", (j + 0.5) / 5.0).x) > 0.0:
			continue   # the abbey's own walls show between them
		_own("great_bookcase", _edge("back", (j + 0.5) / 5.0, -0.1), _rng.randf_range(-0.03, 0.03), 0.95)
	for j in 3:
		_own("great_bookcase", _edge("left", (j + 0.5) / 3.0, -0.1), PI / 2.0 + _rng.randf_range(-0.03, 0.03), 0.95)
	for at in [Vector3(-5.2, 0, -3.2), Vector3(5.6, 0, 3.4), Vector3(-5.3, 0, 3.5)]:
		_own("lectern", at, PI / 4.0 + _rng.randf_range(-0.6, 0.6), 0.85)
		_candles(at + Vector3(0.5, 0, 0.3), 2, th[3])
	for j in 8:
		_pool(Vector3(_rng.randf_range(-5.2, 5.2), 0, _rng.randf_range(-3.8, 3.8)), _rng.randf_range(0.2, 0.55), Color("05070a"))
	_candles(Vector3(5.5, 0, -3.6), 5, th[3])
	_drift(Color("e0dcc8"), 0.12, 22, 0.11)


# ---------- R79: the yard, home between fights
## A point in the yard given as steps away from the fire: back (up the screen, away from the viewer) and right.
static func _g(back: float, right: float) -> Vector3:
	return Vector3(-0.7071 * back + 0.7071 * right, 0, -0.7071 * back - 0.7071 * right)


func _mesh(m: Mesh, mat: Material, pos: Vector3, rot := Vector3.ZERO, parent: Node3D = null) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = m
	mi.material_override = mat
	mi.position = pos
	mi.rotation = rot
	(parent if parent else _props_root).add_child(mi)
	return mi


func _cyl(top: float, bottom: float, h: float, segs := 10) -> CylinderMesh:
	var key := Vector4(top, bottom, h, segs)
	var c: CylinderMesh = _shapes.get(key)
	if c == null:
		c = CylinderMesh.new()
		c.top_radius = top
		c.bottom_radius = bottom
		c.height = h
		c.radial_segments = segs
		c.rings = 1
		_shapes[key] = c
	return c


## The camp: a fire your dead stand around, graves behind them, the family tomb at the back behind an iron fence,
## dead trees and two lanterns; low mist, sparks going up.
func _add_yard(_th: Array) -> void:
	var face := 45.0 * PI / 180.0   # turned to the viewer
	# --- the fire: a ring of stones, crossed logs, flames, embers and its light
	_own("fire_ring", Vector3.ZERO, 0.0, 1.05)
	var cols := [Color("ff7a20"), Color("ffb040"), Color("ffe08a")]
	for j in 5:
		var h := 0.75 - j * 0.1
		var r := 0.2 - j * 0.025
		var fl := _mesh(_cyl(0.0, r, h), _glow(cols[mini(j, 2)], 3.5), Vector3(0, 0, 0))
		var off := Vector3(_rng.randf_range(-0.1, 0.1), 0, _rng.randf_range(-0.1, 0.1)) if j > 0 else Vector3.ZERO
		var pivot := Node3D.new()
		pivot.position = off + Vector3(0, 0.05, 0)
		_props_root.add_child(pivot)
		fl.get_parent().remove_child(fl)
		pivot.add_child(fl)
		fl.position = Vector3(0, h / 2.0, 0)
		_flames.append([pivot, _rng.randf_range(7.0, 11.0), _rng.randf_range(0, TAU)])
	_fire = OmniLight3D.new()
	_fire.light_color = Color("ff9a40")
	_fire.omni_range = 7.5
	_fire.omni_attenuation = 1.3
	_fire.light_energy = 2.6
	_fire.shadow_enabled = true
	_fire.omni_shadow_mode = OmniLight3D.SHADOW_CUBE   # Compatibility has no dual paraboloid (it fell back to the cube, with an error a frame)
	_fire.position = Vector3(0, 0.9, 0)
	_fire.set_meta("key", true)   # R100: the last light Gfx would put out
	_props_root.add_child(_fire)
	var sp := CPUParticles3D.new()   # sparks
	sp.amount = 26
	sp.lifetime = 1.8
	sp.preprocess = 2.0
	sp.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	sp.emission_sphere_radius = 0.18
	sp.position = Vector3(0, 0.35, 0)
	sp.direction = Vector3(0, 1, 0)
	sp.spread = 18.0
	sp.gravity = Vector3(0.15, 0.4, -0.1)
	sp.initial_velocity_min = 0.5
	sp.initial_velocity_max = 1.3
	var q := QuadMesh.new()
	q.size = Vector2(0.045, 0.045)
	var qm := _glow(Color("ffb050"), 4.0)
	qm.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	qm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_spark(q, qm)
	sp.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 0.4, 0.1, 0))
	sp.color_ramp = fade
	_props_root.add_child(sp)
	# --- the family tomb at the back: steps, walls, columns, a pediment, a door with a faint light behind it
	var tomb := Node3D.new()
	tomb.position = _g(5.9, 0.0)
	tomb.rotation.y = face
	_props_root.add_child(tomb)
	_kit("crypt", Vector3(0, 0, -0.2), 0.0, 0.32, tomb)
	tomb.position = _g(6.3, 0.0)
	var tl := OmniLight3D.new()
	tl.light_color = Color("8fd0b0")
	tl.omni_range = 2.4
	tl.light_energy = 0.7
	tl.position = Vector3(0, 0.5, 1.8)
	tomb.add_child(tl)
	_kit("shrine_candles", _g(4.9, 1.1), face, 0.4)
	_kit("coffin_decorated", _g(4.6, -1.3), face + 0.4, 0.33)
	# --- graves in two loose rows on each side of the path to the tomb
	for side in [-1.0, 1.0]:
		for row in 2:
			for j in 3:
				var back := 4.0 + row * 1.05 + _rng.randf_range(-0.12, 0.12)
				var right: float = side * (1.5 + j * 0.85 + row * 0.3) + _rng.randf_range(-0.1, 0.1)
				_grave(_g(back, right), face + _rng.randf_range(-0.18, 0.18))
	# --- the iron fence behind it all and up the sides
	var fence := Node3D.new()
	fence.set_meta("kin", true)
	fence.set_meta("walls", true)
	_props_root.add_child(fence)
	var spans := [[Vector2(6.6, -4.2), Vector2(6.6, 4.2)], [Vector2(6.6, -4.2), Vector2(3.0, -4.2)], [Vector2(6.6, 4.2), Vector2(3.0, 4.2)]]
	for sp2 in spans:   # a span every 1.6, a broken one here and there
		var pa: Vector3 = _g(sp2[0].x, sp2[0].y)
		var pb: Vector3 = _g(sp2[1].x, sp2[1].y)
		var n := maxi(1, int(round(pa.distance_to(pb) / 1.6)))
		var yaw := atan2(pb.x - pa.x, pb.z - pa.z) - PI / 2.0
		for j in n:
			_kit("fence_broken" if _rng.randf() < 0.2 else "fence", pa.lerp(pb, (j + 0.5) / n), yaw, 0.4, fence)
		for c3 in [pa, pb]:
			_kit("fence_pillar", c3, yaw, 0.4, fence)
	# --- dead trees and two lanterns on posts by the tomb path
	_dead_tree(_g(5.4, -2.5), 2.8)
	_dead_tree(_g(6.0, 2.6), 3.3)
	_dead_tree(_g(-3.4, 2.3), 2.2)
	# --- up front: a grave dug and waiting, its earth heaped, a spade in it; a heap of bones by the path
	_own("open_grave", _g(-2.4, -1.3), face + 0.2, 0.9)
	_kh("ribcage", _g(-2.0, 1.9), 0.4, 0.3)
	for j in 6:
		_kh(["bone_A", "bone_B", "bone_C", "skull"][j % 4], _g(-2.0 + _rng.randf_range(-0.35, 0.35), 1.9 + _rng.randf_range(-0.35, 0.35)), _rng.randf_range(0, TAU), 0.16 if j % 4 == 3 else 0.08)
	for side in [-1.0, 1.0]:
		var at3 := _g(4.4, side * 0.75)
		_own("lamp", at3, face, 0.42)
		_light(at3 + Vector3(0, 1.4, 0), Color("ffb860"), 3.5)
	# flagstones of the path from the fire to the tomb's steps
	for j in 4:
		_own("cobbles_" + "abcd"[j], _g(3.55 + j * 0.55, _rng.randf_range(-0.06, 0.06)), _rng.randf_range(0, TAU), 0.42)
	# low mist and slow motes over the graves
	_drift(Color("7f9a8c"), 0.05, 22, 0.035)


func _grave(at: Vector3, yaw: float) -> void:
	var k: String = ["gravestone", "gravemarker_A", "gravemarker_B", "grave_A", "grave_B", "grave_A_destroyed"][_rng.randi() % 6]
	_kit(k, at, yaw, 0.4).rotation.z = _rng.randf_range(-0.08, 0.08)


func _dead_tree(at: Vector3, h: float) -> void:
	_kit("tree_dead_large" if h > 2.6 else "tree_dead_medium", at, _rng.randf_range(0, TAU), h / 4.2)


## Where your dead stand at home: around the fire on its far side, the hero in the middle of the near ring, a wider
## ring behind; each faces the fire (and so the viewer).
func yard_layout(units: Array) -> Dictionary:
	var out := _yard_duties(units)
	units = units.filter(func(u): return not out.has(str(u.key)))
	var n := units.size()
	var inner := mini(n, 6)
	var outer := n - inner
	for i in n:
		var ring := 0 if i < inner else 1
		var j := i if ring == 0 else i - inner
		var m := inner if ring == 0 else outer
		var r := 1.9 if ring == 0 else 3.05
		var spread := deg_to_rad(150.0 if ring == 0 else 120.0)
		var step := spread / maxf(1.0, float(m - 1)) if m > 1 else 0.0
		step = minf(step, deg_to_rad(36.0 if ring == 0 else 28.0))
		# the j-th of the ring takes the j-th place counted from the middle out, alternating sides
		var ks := range(m)
		var mid := (m - 1) / 2.0
		ks.sort_custom(func(x, y): return absf(x - mid) < absf(y - mid) or (absf(x - mid) == absf(y - mid) and x > y))
		var a: float = (ks[j] - mid) * step
		out[str(units[i].key)] = _g(r * cos(a), r * sin(a))
	return out


## R112: not all of them sit by the fire: one keeps the watch between the fire and the graves, one digs at the open
## grave and, in a band big enough, two spar. The rest keep the ring full.
var _duty := {}   # unit key -> {k: watch, dig or spar, look: what it faces, beat, to}

func _yard_duties(units: Array) -> Dictionary:
	_duty.clear()
	var out := {}
	var idle := units.filter(func(u): return str(u.key) != "p" and float(u.get("hp", 1)) > 0)
	idle.reverse()   # the last to join do the chores
	var take := func(roles: Array) -> String:
		for rl in roles + [""]:
			for u in idle:
				if rl == "" or str(u.get("role", "")) == rl:
					idle.erase(u)
					return str(u.key)
		return ""
	var put := func(k: String, what: String, at: Vector3, look: Vector3) -> void:
		out[k] = at
		_duty[k] = {"k": what, "look": look, "beat": 1.0 + 0.7 * _duty.size(), "to": 1.0}
	var many := idle.size()
	if many >= 4:
		put.call(take.call(["vanguard"]), "watch", _g(3.55, -1.7), _g(3.55, 1.7))
	if many >= 5:
		put.call(take.call(["reaper", "striker"]), "dig", _g(-1.55, -1.75), _g(-2.4, -1.3))
	if many >= 7:
		var a: String = take.call(["striker", "reaper"])
		var b: String = take.call(["vanguard", "striker"])
		put.call(a, "spar", _g(-1.45, 1.0), _g(-1.45, 2.05))
		put.call(b, "spar", _g(-1.45, 2.05), _g(-1.45, 1.0))
	return out


func _yard_look(k: String, at: Vector3) -> Vector3:
	return (_duty[k].look if _duty.has(k) else Vector3.ZERO) - at


## The chores, a moment at a time: the watch paces to and fro, the spade falls, the two trade blows in turn.
func _yard_step(dt: float) -> void:
	for k in _duty:
		var f: Figure = figures.get(k)
		if f == null or f.down:
			continue
		var d: Dictionary = _duty[k]
		d.beat -= dt
		if d.k == "watch":
			if d.beat > 0.0:
				continue
			var goal: Vector3 = d.look if d.to > 0.0 else f.home
			var way := goal - f.position
			way.y = 0.0
			if way.length() < 0.04:
				d.to = -d.to
				d.beat = 3.5
				f.pace(false, (Vector3.ZERO if d.to > 0.0 else _g(6.0, 0.0)) - f.position)   # a look at the fire, a look at the graves
				continue
			f.position += way.normalized() * minf(way.length(), 0.55 * dt)
			f.pace(true, way, 0.55)
		elif d.beat <= 0.0:
			f.chore(d.k == "dig")
			d.beat = 2.6 if d.k == "dig" else 2.2
			if d.k == "dig":
				_sparks(_g(-2.4, -1.3) + Vector3(0, 0.12, 0), Color("4a3c2c"), 8, 1.1)


# ---------- the fighters
## R101: where a unit stands, seen through the fight's lens: your side on the left (-X), the foes on the right (+X),
## the front rows facing each other across an open middle. A row is laid out in files of up to FILE_MAX, one behind
## the other (away from the middle), each file filled from its centre out and every second file shifted half a step,
## so nobody stands straight behind another; the back row's files start behind the front row's.
const FILE_MAX := 4
const FILE_STEP := 1.15   # between files (along X)
const RANK_STEP := 1.4   # between fighters in a file (along Z, into the room)
const BANNER_AT := Vector3(-4.0, 0, -2.75)   # behind the back files, clear of the walls
const WIDE := 1.3   # your side stands this much further apart while it is few: its bodies are bigger than the foes
const FRONT_X := 1.5   # how far from the middle the front file stands
const SLANT := 0.2   # how far out each rank further back stands
const FIELD_Z := -0.6   # the middle of the field in depth (the back wall is nearer than the front edge)

func _files(n: int, fm := FILE_MAX) -> Array:   # how many fighters stand in each file of a row of n
	var out: Array = []
	var left := n
	var nf := ceili(float(n) / fm)
	for i in nf:
		var m := ceili(float(left) / (nf - i))
		out.append(m)
		left -= m
	return out


func slot_pos(side: String, row: String, i: int, n: int, start := -1, fm := FILE_MAX, wide := 1.0) -> Vector3:
	# start: the file this row begins at (the back row begins behind the front row's files); fm: the most in a file
	if start < 0:
		start = 0 if row == "f" else 1
	var files := _files(n, fm)
	var fi := 0
	var j := i
	while fi < files.size() - 1 and j >= int(files[fi]):
		j -= int(files[fi])
		fi += 1
	var m := int(files[fi])
	var order := range(m)   # the first of a file takes its centre, then out to either side
	var mid := (m - 1) / 2.0
	order.sort_custom(func(a, b): return absf(a - mid) < absf(b - mid) or (absf(a - mid) == absf(b - mid) and a > b))
	var file := start + fi
	# the file slants: the further back, the further out, so each one shows over the shoulder of the one in front
	var x := FRONT_X + file * FILE_STEP * wide + (mid - float(order[j])) * SLANT
	var z := FIELD_Z + (float(order[j]) - mid) * RANK_STEP * wide + (RANK_STEP * wide * 0.5 if file % 2 == 1 and m < fm else 0.0)
	return Vector3(x if side == "foe" else -x, 0, z)


func layout(units: Array) -> Dictionary:
	# units: the dictionaries of one side; returns key -> position, front and back rows laid out apart. A side too
	# big for four files of four (a grown crypt's army) stands five deep instead.
	var out := {}
	var front := units.filter(func(u): return str(u.get("row", "f")) != "b")
	var back := units.filter(func(u): return str(u.get("row", "f")) == "b")
	var lone := front.filter(func(u): return str(u.get("side", "ally")) == "foe" and u.get("boss", false))
	if lone.size() == 1 and front.size() > 1 and 1 + _files(front.size() - 1).size() + _files(back.size()).size() <= 4:
		# a boss hides whoever shares its file: it stands alone before them
		var rest := front.filter(func(u): return u != lone[0])
		out[str(lone[0].key)] = slot_pos("foe", "f", 0, 1, 0)
		for i in rest.size():
			out[str(rest[i].key)] = slot_pos("foe", "f", i, rest.size(), 1)
		for i in back.size():
			out[str(back[i].key)] = slot_pos("foe", "b", i, back.size(), 1 + _files(rest.size()).size())
		return out
	var fm := FILE_MAX
	if _files(front.size()).size() + _files(back.size()).size() > 4:
		fm = FILE_MAX + 1
	var nf := _files(front.size(), fm).size()
	var few := units.size() <= 8 and maxi(1, nf) + _files(back.size(), fm).size() <= 3   # you, six dead and one called up
	var wide := WIDE if few and not units.is_empty() and (_turn_fight or str(units[0].get("side", "ally")) != "foe") else 1.0
	for i in front.size():
		out[str(front[i].key)] = slot_pos(str(front[i].get("side", "ally")), "f", i, front.size(), 0, fm, wide)
	for i in back.size():   # the back row stands behind the front row's files (or at the front, if nobody is there)
		out[str(back[i].key)] = slot_pos(str(back[i].get("side", "ally")), "b", i, back.size(), maxi(1, nf) if nf > 0 else 0, fm, wide)
	return out


## Brings the field in line with a state: new fighters rise, missing ones go, everyone else moves to their spot.
## R98: the day passes over the maps with the watches: a gold morning with three left, a pale noon with two,
## a red dusk with one and the moon when none are left. Inside a room or at the camp (-1) the room's own light.
const DAYLIGHT := {
	3: [Color("f0cc98"), 0.85, Vector3(-26, 75, 0), Color("5e5c54"), 0.84, Color("24221e")],
	2: [Color("e4e0d4"), 0.98, Vector3(-64, 20, 0), Color("5e6064"), 0.88, Color("262628")],
	1: [Color("f08a50"), 0.78, Vector3(-16, -70, 0), Color("524450"), 0.72, Color("24181c")],
	0: [Color("8090c0"), 0.46, Vector3(-52, 25, 0), Color("444a62"), 0.76, Color("0a0c14")],
	4: [Color("8c9cc8"), 1.1, Vector3(-52, 25, 0), Color("4c526a"), 1.25, Color("0a0c14")],   # R118: a siege night: the same moon, brighter, so that the town reads from above
}
var _day := -2
var _day_tw: Tween


func _daylight(w: int) -> void:
	if w >= 0:
		w = clampi(w, 0, 4)
	if w == _day:
		return
	var was := _day
	_day = w
	if _day_tw and _day_tw.is_valid():
		_day_tw.kill()
	if w < 0:   # back in a room or at the camp: its own light at once
		var th: Array = THEMES.get(_theme, THEMES[-1])
		_room_sun()
		_sun.rotation_degrees = Vector3(-52, 25, 0)
		_env.ambient_light_color = _amb
		_env.ambient_light_energy = AMB_E
		_env.background_color = NIGHT_SKY if _night else th[1]
		return
	var d: Array = DAYLIGHT[w]
	if was < 0:   # coming onto a map: no sweep, the hour simply is
		_sun.light_color = d[0]
		_sun.light_energy = d[1]
		_sun.rotation_degrees = d[2]
		_env.ambient_light_color = d[3]
		_env.ambient_light_energy = d[4]
		_env.background_color = d[5]
		return
	_day_tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE)   # a watch spent: the light moves on
	_day_tw.tween_property(_sun, "light_color", d[0], 1.6)
	_day_tw.tween_property(_sun, "light_energy", d[1], 1.6)
	_day_tw.tween_property(_sun, "rotation_degrees", d[2], 1.6)
	_day_tw.tween_property(_env, "ambient_light_color", d[3], 1.6)
	_day_tw.tween_property(_env, "ambient_light_energy", d[4], 1.6)
	_day_tw.tween_property(_env, "background_color", d[5], 1.6)


func sync(state: Dictionary, animate_new := true) -> void:
	if str(state.get("mode", "town")) != "raise":   # the player moved on
		end_raisings()
	if _band and is_instance_valid(_band):
		_band.queue_free()
		_band = null
	var w: Dictionary = state.get("world", {})
	var sc := str(w.get("scene", "yard" if state.get("mode", "town") == "town" else "fight"))
	world.show_world(w, {"hero": state.get("hero", {}), "army": state.get("army", [])} if str(w.get("scene", "")) in ["valley", "town"] else {})
	var place := sc == "valley" or sc == "town"
	# R81: the maps are seen from high up: more of the night sky's light than the yard or a room gets
	_daylight((int(state.get("watches", 0)) if state.get("mode") == "town" else 4) if place else -1)   # (a siege comes by night)
	_floor_root.visible = not place
	_props_root.visible = not place
	var fog := sc == "fight" and _theme != -1
	if fog and not _bank.visible:
		_bank.begin()
	_bank.visible = fog
	for fk in figures:
		figures[fk].visible = not place and fk != intro_key
	in_battle = str(state.get("mode", "town")) == "battle"
	_turn_fight = state.get("turns") is Dictionary
	if not _turn_fight:
		Model.pace = 1.0
	if sc != _view:
		_view = sc
		match sc:
			"valley":
				set_view(19.2, Vector2(-320, 10))
			"town":
				set_view(16.5, Vector2(-250, -10))
			"yard":
				set_view(YARD_VIEW, Vector2(-275, 110 - ui_bottom / 2.0))
			_:
				_fight_view()
	else:
		fight_layout()
	set_weather(state.get("wx", {}) if state.get("wx") is Dictionary else {})
	var mode := str(state.get("mode", "town"))
	if place or mode == "town" or (mode == "battle" and _mess_mode != "battle"):
		_clear_mess()   # A10: the marks of a fight stay for its room, not into the next
	_mess_mode = mode
	if place:
		set_target("")
		_sync_banner("")
		_lair_clear()
		return
	var units: Array = []
	if state.has("hero"):
		units.append(state.hero)
	units.append_array(state.get("army", []))
	var foes: Array = state.get("foes", []) if state.get("mode", "town") != "town" else []
	var home: bool = sc == "yard" and state.get("mode", "town") == "town"
	var pos := yard_layout(units) if home else layout(units)
	pos.merge(layout(foes))
	if figure_style == "paintings":
		_fetch_icons(units + foes)
	var seen := {}
	var graves := _corpses(state).map(func(d): return str(d.fallen.get("mu", "")))   # who gets up where it fell does not climb out here too
	var opening := not home and not figures.has("p")   # nobody of yours is here yet: they came in with you, they are not raised
	for u in units + foes:
		var k := str(u.key)
		seen[k] = true
		var f: Figure = figures.get(k)
		if f == null:
			f = Figure.new()
			add_child(f)
			f.position = pos[k]
			f.home = pos[k]
			f.build(u, cam.global_transform.basis, _tex.get(icon_key(u)) if figure_style == "paintings" else null)
			f.clicked.connect(func(key): unit_clicked.emit(key))
			f.hovered.connect(_on_hover)
			figures[k] = f
			if home:
				f.set_yard(true, _yard_look(k, pos[k]), true)
			if k == intro_key:   # R111: the boss waits unseen for its entrance
				f.visible = false
			elif animate_new and not (opening and f.side == "ally") and not graves.has(k):
				f.emerge()
				if not home and f.side == "ally":   # a raised one climbs out in the necromancer's green-violet fire
					Vfx.play(self, "wisp", pos[k] + Vector3(0, 0.55, 0), 1.5, Color(0.45, 1.0, 0.65, 0.85), 0.9)
		else:
			f.refresh(u)
			f.set_yard(home, _yard_look(k, pos[k]) if home else -pos[k])
			if f.home != pos[k]:
				f.home = pos[k]
				if _raising_of(f) == null:   # (that one goes there by itself)
					f.go_home(0.35)
	for k in figures.keys():
		if not seen.has(k):
			var f: Figure = figures[k]
			figures.erase(k)
			if _raising_of(f):
				_raising_of(f).end()
			if not animate_new:   # the place itself changes: nobody is left sinking in the new one
				f.queue_free()
				continue
			var tw := f.create_tween()
			tw.tween_property(f, "position:y", -1.5, 0.5)
			tw.tween_callback(f.queue_free)
	if intro_key != "" and figures.has(intro_key):   # (a key the last room's foe had: the same figure, hidden again)
		figures[intro_key].visible = false
	var tk = state.get("target")
	set_target(str(tk) if tk != null and state.get("mode") == "battle" else "")
	# R71: who each foe means to strike: a mark on the one aimed at, a line on hovering the foe
	_aims = {}
	var count := {}
	var harm := {}   # R115: what those blows come to, where every one of them is known
	if state.get("mode") == "battle":
		for e in foes:
			if float(e.get("hp", 0)) <= 0:
				continue
			var it = e.get("intent")
			var on := ""
			if it is Dictionary and it.get("tk") != null:
				on = str(it.tk)
				_aims[str(e.key)] = on
			elif bool(e.get("dmg_you", false)):
				on = "p"
			if on != "":
				count[on] = int(count.get(on, 0)) + 1
				var known: bool = float(e.get("dmg", 0)) > 0 and float(harm.get(on, 0)) >= 0
				harm[on] = float(harm.get(on, 0)) + float(e.get("dmg", 0)) + (float(state.hero.get("shield", 0)) if on == "p" else 0.0) if known else -1.0
	var armor := float(state.get("hero", {}).get("shield", 0)) if state.get("hero") is Dictionary else 0.0
	if not in_battle:
		_powers = {}
	for k in figures:
		figures[k].set_power(str(_powers.get(k, "")))
		var hm := maxf(0.0, float(harm.get(k, 0)))
		if k == "p" and hm > 0:
			hm = maxf(0.0, hm - armor)   # each blow was told as if it met the whole armour: it soaks only once
		figures[k].set_threat(int(count.get(k, 0)), hm)
		if state.get("mode") != "battle":
			figures[k].clear_intent()
	_aim_line.visible = false
	_sync_fallen(state)
	_sync_banner(str(state.get("looks", {}).get("banner", "")) if sc == "fight" else "")
	_sync_lair(state, foes)


# R96: after a fight the fallen lie where the foes stood. R117: raising one is a scene of its own (raising.gd)
var _fallen := {}   # corpse key -> {n: Node3D, rig, res: String}
var _fallen_root: Node3D
const FALLEN_X := 3.1   # how far to the right a body can lie and still be seen beside the raise page


## The bodies on the raise page, in the order of their cards; none where the field shows none.
func _corpses(state: Dictionary) -> Array:
	var sc: Dictionary = state.get("screens", {}) if state.get("screens") is Dictionary else {}
	if figure_style != "models" or state.get("mode") == "town":
		return []
	var keys: Array = sc.keys().filter(func(k): return str(k).begins_with("corpse:") and sc[k] is Dictionary and sc[k].has("fallen"))
	keys.sort_custom(func(a, b): return int(str(a).get_slice(":", 1)) < int(str(b).get_slice(":", 1)))
	return keys.map(func(k): return sc[k])


func _sync_fallen(state: Dictionary) -> void:
	if _fallen_root == null:
		_fallen_root = Node3D.new()
		add_child(_fallen_root)
	var all := _corpses(state)
	if all.is_empty():
		var now: bool = figure_style != "models" or state.get("mode") == "town" or state.get("mode") == "battle"
		for k in _fallen.keys():
			_fallen_gone(k, now)
		return
	# the foes who fell give way to the bodies: each body lies where one of them fell
	var downs: Array = []
	for e in state.get("foes", []):
		var fk := str(e.get("key", ""))
		if figures.has(fk) and figures[fk].down:
			downs.append(figures[fk])
	for f in downs:
		f.visible = false
	var spots: Array = []
	for i in all.size():
		@warning_ignore("integer_division")
		spots.append(downs[i].home if i < downs.size() else slot_pos("foe", "f" if i % 2 == 0 else "b", i / 2, (all.size() + 1) / 2))
	var far: float = spots.map(func(p): return p.x).max()
	var ids: Array = []
	var up: Array = []   # whoever was raised by this press, or was to be: [its place here, its card]
	for i in all.size():
		var d: Dictionary = all[i]
		var k := str(d.fallen.get("id", d.fallen.key))   # the body's own id: the cards' numbers shift when one goes
		ids.append(k)
		var res := str(d.get("result", "")) if d.get("tried", false) else ""
		if not _fallen.has(k):
			var at: Vector3 = spots[i]
			if far > FALLEN_X:   # the page would lie over the last files: they lie closer
				at.x = remap(at.x, FRONT_X, far, FRONT_X, FALLEN_X)
			_fallen[k] = _fallen_make(d, at, res)
		elif _fallen[k].res != res:
			if res in ["raised", "failed"]:
				_fallen[k].res = res
				up.append([_fallen[k], d])
			else:
				_fallen_turn(k, res)
	for k in _fallen.keys():
		if not ids.has(k):
			_fallen_gone(k, false)
	if not up.is_empty():
		_raise(up)


## R117: those one press raised, or failed to: the best body first, the next a moment later.
var _raisings: Array = []

func raising() -> bool:   # is one of them still getting up?
	return not _raisings.is_empty()


## Everyone who is getting up stands in the line at once.
func end_raisings() -> void:
	var led := false
	for r in _raisings.duplicate():
		led = led or r.has_meta("led")
		r.end()
	if led:   # the camera had gone to it
		_moves += 1
		cam_move(FIGHT_FOCUS, _view_size * _zoom, 0.25)
		for f in figures.values():
			if f.side == "ally":
				f.face_front(true)
				f._rig.gaze(null)


func _raising_of(f: Node3D) -> Node3D:
	for r in _raisings:
		if r.body == f:
			return r
	return null


func _raise(up: Array) -> void:
	up.sort_custom(func(a, b): return float(a[1].fallen.get("val", 0)) > float(b[1].fallen.get("val", 0)))
	var n := up.size()
	var slow: Callable = func(x): return x[1].result == "raised" and (x[1].boss or x[1].fallen.get("first", false))
	var last := 3.5 if up.any(slow) else 2.5   # all of them are up by then
	var lead: Raising = null
	for i in n:
		var e: Dictionary = up[i][0]
		var d: Dictionary = up[i][1]
		var u: Dictionary = d.fallen
		var r := Raising.new()
		r.how = "failed" if d.result == "failed" else "raised"
		var f: Figure = figures.get(str(u.get("mu", ""))) if r.how == "raised" else null
		r.clean = str(u.get("cd", "")) == "clean"
		r.great = "boss" if d.boss else ("elite" if d.elite else "")
		r.glow = Raising.PALE if r.clean else Raising.GREEN
		r.run = r.glow
		var kind := "failed" if r.how == "failed" else ("first" if u.get("first", false) else (r.great if r.great != "" else ("clean" if r.clean else "plain")))
		r.secs = Raising.SECS[kind]
		if n > 1:
			r.wait = i * minf(0.25, 1.0 / (n - 1))
			r.secs = minf(r.secs, last - r.wait)
		r.corpse = e.n
		r.old = e.rig
		if figures.has("p"):
			r.from = figures["p"].home
		if f:
			_raise_figure(r, f)
		else:   # it has no place in the line: a body for the scene alone
			if r.how == "raised":
				r.how = "reserve"
			r.rig = Model.new()
			var m: Array = u.get("mat", [])
			r.rig.build(u, (Color(str(m[1])) if m.size() > 1 else Figure.kind_color(str(u.kind), false)).lerp(Figure.BONE, 0.35), false)
			r.body = Node3D.new()
			r.body.scale = Vector3.ONE * 1.14 * (1.25 if d.boss else (1.12 if d.elite else 1.0))
			r.body.position = e.n.position
			r.body.rotation.y = e.n.rotation.y
			r.body.add_child(r.rig)
			r.add_child(r.body)
			r.over = func(_cut): _raisings.erase(r)
		if lead == null and r.how != "failed" and (kind == "first" or r.great != ""):
			lead = r
		_raisings.append(r)
		add_child(r)
	if figures.has("p"):
		figures["p"].cast()
		figures["p"].look_at_one(up[0][0].n.position, 0.7)
	if lead == null:
		return
	lead.set_meta("led", true)   # the camera leans in to the best of them, and away from whom it was with
	_moves += 1
	if lead.secs > 2.0:
		lean_in(lead.at, 0.55, 0.72, lead.secs * 0.3, 0.0, lead.secs * (1.0 - Raising.GO), func(): return not is_instance_valid(lead) or lead.going())   # held until it goes
	else:
		lean_in(lead.at, 0.35, 0.9, 0.4, lead.secs - 0.9, 0.5)
	if lead.great == "boss":
		for f in figures.values():
			if f.side == "ally" and _raising_of(f) == null:
				f.look_at_one(lead.at, lead.secs * 0.6)
				f._rig.gaze(lead.rig.j.torso, lead.secs * 0.7)


## The minion's own figure gets up from where the body lay and runs to its place, wherever that is by then.
func _raise_figure(r: Raising, f: Figure) -> void:
	if f._move_tw and f._move_tw.is_valid():
		f._move_tw.kill()
	f._stop_turning()
	var at: Vector3 = r.corpse.position
	f.position = at
	f._body.rotation.y = r.corpse.rotation.y
	f.bare(true)
	r.body = f
	r.rig = f._rig
	r.go = func(s: float) -> void:
		if s <= 0.0:
			return
		var way := f.home - at
		if not f._rig._stride:
			f._rig.stride(true, way.length() / (r.secs * (1.0 - Raising.GO)))
			f.bare(false)
		f.position = at.lerp(f.home, smoothstep(0.0, 1.0, s))
		f._body.rotation.y = lerp_angle(r.corpse.rotation.y if is_instance_valid(r.corpse) else 0.0, atan2(way.x, way.z), minf(1.0, s * 4.0))
	r.over = func(cut: bool) -> void:
		_raisings.erase(r)
		if not is_instance_valid(f):
			return
		f.position = f.home
		f.bare(false)
		if not cut:
			f._rig.stride(false)
		f.face_front(cut)


func _fallen_make(d: Dictionary, at: Vector3, res: String) -> Dictionary:
	var u: Dictionary = d.fallen
	var m: Array = u.get("mat", [])
	var col := Color(str(m[1])) if m.size() > 1 else Figure.kind_color(str(u.get("kind", "")), true)
	var rig = Model.new()
	rig.build(u, col, true)
	var n := Node3D.new()
	n.position = at
	n.scale = Vector3.ONE * (1.7 if u.get("boss", false) else 1.25)
	n.rotation.y = randf_range(-0.35, 0.35) - 1.0   # as it faced you when it fell
	_fallen_root.add_child(n)
	n.add_child(rig)
	rig.lie()
	n.visible = res == ""   # seen already settled (a save reloaded on the raise screen): no show, just the end of it
	return {"n": n, "rig": rig, "res": res}


func _fallen_turn(k: String, res: String) -> void:
	var e: Dictionary = _fallen[k]
	e.res = res
	var n: Node3D = e.n
	var at := n.global_position
	match res:
		"released":   # its spirit goes up; the body sinks
			_ghost_up(at, Color("c8c0ff"))
			_sink(n)
		"exploded":
			_ring_pulse(at + Vector3(0, 0.1, 0), Color("e0603a"), 1.2, 0.35)
			_sparks(at + Vector3(0, 0.3, 0), Color("c8604a"), 22, 2.2)
			shake(0.18)
			_sink(n, 0.2)
		_:   # kept, taken: carried off
			_sparks(at + Vector3(0, 0.15, 0), Color("8a8070"), 14, 0.9)
			_sink(n)


func _ghost_up(at: Vector3, c: Color) -> void:
	var s := SphereMesh.new()
	s.radius = 0.1
	s.height = 0.24
	var mi := MeshInstance3D.new()
	mi.mesh = s
	var m := _fxmat(c, 3.0, 0.9)
	mi.material_override = m
	add_child(mi)
	mi.global_position = at + Vector3(0, 0.3, 0)
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_property(mi, "global_position:y", at.y + 2.4, 1.6).set_ease(Tween.EASE_OUT)
	tw.tween_property(m, "albedo_color:a", 0.0, 1.6).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(mi.queue_free)


func _sink(n: Node3D, delay := 0.4) -> void:
	var tw := n.create_tween()
	tw.tween_interval(delay)
	tw.tween_property(n, "position:y", -0.8, 0.9).set_ease(Tween.EASE_IN)
	tw.tween_callback(func(): n.visible = false)


func _fallen_gone(k: String, now: bool) -> void:
	var e: Dictionary = _fallen[k]
	_fallen.erase(k)
	if not is_instance_valid(e.n):   # asked before the typed variable: a freed one there is an error
		return
	var n: Node3D = e.n
	if now:
		n.queue_free()
		return
	if str(e.res) == "":   # it left the list untried: released (its spirit rises) or carried off
		_ghost_up(n.global_position, Color("c8c0ff"))
	var tw := n.create_tween()
	tw.tween_interval(0.3)
	tw.tween_property(n, "position:y", -1.2, 0.8).set_ease(Tween.EASE_IN)
	tw.tween_callback(n.queue_free)


var _aims := {}   # foe key -> the key it aims at
var _aim_line: MeshInstance3D


func _on_hover(k: String, on: bool) -> void:   # R71: hovering a foe draws its blow to the one it aims at
	inspect.emit(k, on)
	if _aim_line == null:
		return
	if not on or not _aims.has(k) or not figures.has(_aims[k]) or not figures.has(k):
		_aim_line.visible = false
		return
	var a: Vector3 = figures[k].home + Vector3(0, 0.12, 0)
	var b: Vector3 = figures[_aims[k]].home + Vector3(0, 0.12, 0)
	var im := ImmediateMesh.new()
	im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	var side := (b - a).cross(Vector3.UP).normalized() * 0.1
	var steps := 16
	for i in steps:   # a low arc from the foe to its mark, thin at the foe, an arrowhead at the end
		var t0 := float(i) / steps
		var t1 := float(i + 1) / steps
		var p0 := a.lerp(b, t0) + Vector3(0, sin(t0 * PI) * 0.8, 0)
		var p1 := a.lerp(b, t1) + Vector3(0, sin(t1 * PI) * 0.8, 0)
		var w0 := side * (0.3 + t0 * 0.7)
		var w1 := side * (0.3 + t1 * 0.7)
		if i == steps - 1:
			im.surface_add_vertex(p0 - w0 * 2.4)
			im.surface_add_vertex(p0 + w0 * 2.4)
			im.surface_add_vertex(p1)
		else:
			for v in [p0 - w0, p0 + w0, p1 + w1, p0 - w0, p1 + w1, p1 - w1]:
				im.surface_add_vertex(v)
	im.surface_end()
	_aim_line.mesh = im
	_aim_line.visible = true


var _powers := {}   # R115: fighter key -> role, for the elders whose power can be used now

func set_powers(roles: Dictionary) -> void:
	_powers = roles
	for k in figures:
		figures[k].set_power(str(roles.get(k, "")))


func set_target(k: String) -> void:
	target_key = k
	for fk in figures:
		figures[fk].set_target(fk == k)
	var f: Figure = figures.get(k)
	_ring.visible = f != null and not f.down
	if _ring.visible:
		_ring.position = f.spot() + Vector3(0, 0.07, 0)


# ---------- what happened: played in order, a beat at a time
## R66: the turn's numbers show on each fighter as it is struck (numbers() shows the rest after); the view shakes on a
## kill and on a boss's blow.
var _fx := {}
var _shown := {}

func set_fx(fx: Dictionary) -> void:
	_fx = fx
	_shown = {}


func _impact(k: String, f: Figure, strong := false) -> void:
	if f == null:
		return
	var e = _fx.get(k)
	if e is Dictionary and not _shown.has(k):
		_shown[k] = true
		_show_numbers(f, e)
	if strong:
		shake(0.1)


## The share of its life the turn's blows took from k (the first blow carries the turn's total; later ones count light).
func _frac(k: String, f: Figure) -> float:
	var e = _fx.get(k)
	if not e is Dictionary or _shown.has(k):
		return 0.08
	return float(e.get("d", 0)) / maxf(1.0, float(f.data.get("max", 1)))


## R101: numbers read at a glance: what your side deals is bone-white (tinted by its damage type: fire, frost, rot,
## shadow), what your side takes is red, a heavy blow is gold, bigger and slammed in; heals are green. Several on the
## same fighter stack instead of covering each other.
const NUM_TYPE := {"fire": Color("f08a4a"), "frost": Color("dff0ee"), "rot": Color("d8de6a"), "shad": Color("b0a49c")}

func _show_numbers(f: Figure, e: Dictionary) -> void:
	if _turn_fight: f.bar_by(int(e.get("h", 0)) - int(e.get("d", 0)))   # many turns to a press: the bars go turn by turn
	var d := int(e.get("d", 0))
	var theirs := f.side == "foe"
	if d > 0:
		var big := float(d) >= 0.25 * maxf(1.0, float(f.data.get("max", 1)))
		var c := Color("f4e9cf") if theirs else Color("ff5a3a")
		var ty := str(e.get("ty", ""))
		if theirs and NUM_TYPE.has(ty):
			c = c.lerp(NUM_TYPE[ty], 0.7)
		if big and theirs:
			c = Color("ffd05a")
		_float_text(f.head_point() + Vector3(0, 0.2, 0), str(d) + (" " + word.call("weak") if e.get("w") == "weak" else ""), c, big, f.key)
		if big:
			shake(0.05)
	var h := int(e.get("h", 0))
	if h > 0:
		_float_text(f.head_point() + Vector3(0, 0.3, 0), "+" + str(h), Color("9fe07a"), false, f.key)


## R101: the camera's answer to a blow. shake() adds "trauma" that dies away (the view trembles by its square, so
## small knocks stay small); kick() jolts it along the blow's line; punch() closes in a hair and lets go. All three
## follow the Screen shake option (Off, Soft, Full) and are skipped by smoke and hunt runs.
static var shake_amt := 1.0   # Options: 0, 0.5 or 1
static var hitstop_on := true   # Options: the brief stop on a heavy blow
var feel := true   # main turns it off for smoke and hunt runs
var _trauma := 0.0
var _kick := Vector2.ZERO
var _punch := 0.0
var _shake_t := 0.0
var _stops := 0

func shake(amount: float, _secs := 0.28) -> void:
	if not feel:
		return
	_trauma = minf(1.0, _trauma + amount * 2.6)


func kick(dir: Vector3, amount: float) -> void:
	if not feel or cam == null:
		return
	_kick += Vector2(dir.dot(cam.global_transform.basis.x), dir.dot(cam.global_transform.basis.y)) * amount


func punch(amount: float) -> void:
	if not feel:
		return
	_punch = clampf(maxf(_punch, amount), 0.0, 0.12)
	_place_cam()


## A heavy blow stops the world for a breath (the hit lands harder for it). Real time, not game time.
func hitstop(t: float) -> void:
	if not feel or not hitstop_on or t <= 0.0:
		return
	t /= Model.pace   # 1 but in a fight of turns, whose stops go as fast as the rest
	_stops += 1
	Engine.time_scale = 0.05
	await get_tree().create_timer(t, true, false, true).timeout
	_stops -= 1
	if _stops <= 0:
		_stops = 0
		Engine.time_scale = 1.0


func _feel_step(dt: float) -> void:
	if _trauma <= 0.0 and _kick.length_squared() < 0.000001 and _punch <= 0.0:
		if cam and (cam.h_offset != 0.0 or cam.v_offset != 0.0):
			cam.h_offset = 0.0
			cam.v_offset = 0.0
		return
	var rdt := dt / maxf(Engine.time_scale, 0.001) if _stops == 0 else 0.0   # frozen while the world is stopped
	_trauma = maxf(0.0, _trauma - rdt * 2.0)
	_shake_t += rdt * 30.0
	var amp := _trauma * _trauma * 0.32 * shake_amt * (cam_size / 11.0)
	var nx := sin(_shake_t * 1.13) + 0.5 * sin(_shake_t * 2.71 + 1.3)
	var ny := sin(_shake_t * 1.37 + 0.7) + 0.5 * sin(_shake_t * 3.07 + 2.1)
	_kick = _kick.lerp(Vector2.ZERO, 1.0 - exp(-rdt * 12.0))
	cam.h_offset = amp * nx / 1.5 + _kick.x * shake_amt
	cam.v_offset = amp * ny / 1.5 + _kick.y * shake_amt
	if _punch > 0.0:
		_punch = maxf(0.0, _punch - rdt * 0.12)
		_place_cam()


## Where a blow from src lands on tgt: the struck one is thrown back, the camera answers, and a heavy blow (a quarter
## of its life or more) or a killing one stops the world for a breath. frac: the share of its life the blow took.
func _hit_feel(from: Vector3, tgt: Figure, frac: float, boss_blow := false, mine := false) -> void:
	if tgt == null:
		return
	var heavy := frac >= 0.25 or boss_blow
	tgt.knock(from, 0.1 + 0.32 * clampf(frac * 2.0, 0.0, 1.0) + (0.12 if boss_blow else 0.0))
	if not feel:
		return
	var dir := tgt.global_position - from
	dir.y = 0
	if dir.length() > 0.01:
		kick(dir.normalized(), 0.05 + (0.08 if heavy else 0.0))
	if heavy:
		hitstop(0.085 if not boss_blow else 0.12)
		punch(0.035 if not boss_blow else 0.05)
		_sparks(tgt.global_position + Vector3(0, 0.08, 0), Color("6a6052"), 8, 0.7)   # dust off the floor
	elif mine:
		hitstop(0.04)   # your own blow always lands with a little weight


## R116: every fighter has its turn. on_turn hears each turn of a press begin; hurry: how much faster the rest is played once the
## next press is in.
const BEAT := 0.43   # a blow of yours and all it does, the stop on the hit included: with the frames its waits round up to, under half a second
const BEAT_FOE := 0.53   # and one of theirs, under 0.6
const ROLE_MOVE := {"vanguard": "taunt", "striker": "focus", "mender": "shield", "reaper": "execute", "hexer": "curse"}
const SEEN := ["strike", "spear", "siphon", "ult", "burst", "mhit", "hurt", "kit", "ward", "mend", "death", "boss", "phase", "charge"]
const BLOW_SOUND := {"vanguard": "bash", "hexer": "hex", "mender": "hex"}   # how a blow of your dead sounds; the rest cut
const ELDER_PITCH := {"vanguard": 0.88, "reaper": 0.93, "hexer": 1.06, "mender": 1.14}   # one sound for the Elders' powers, a little different for each role
var on_turn := Callable()
var word := func(s: String) -> String: return s   # main: in the player's language
var hurry := 1.0
var _turn_fight := false   # the fight on the field is one of those
var _actor: Node3D   # the light and the ring on the one whose turn it is
var _actor_key := ""
var _lit: Array[MeshInstance3D] = []   # rings under those of yours a move can go to

func set_actor(k: String) -> void:
	_actor_key = k
	var f: Figure = figures.get(k)
	for fk in figures:   # it steps forward, and whoever stood out goes back
		figures[fk].step_out(fk == k)
	if _actor == null:
		if f == null:
			return
		_actor = Node3D.new()
		add_child(_actor)
		var ring := _ground_ring(Color("ffe9a8"), 0.62, 0.74, 3.0)
		_actor.add_child(ring)
		var l := SpotLight3D.new()
		l.position = Vector3(0, 4.6, 0.9)
		l.rotation_degrees = Vector3(-79, 0, 0)
		l.spot_range = 7.0
		l.spot_angle = 15.0
		l.spot_attenuation = 0.4
		l.light_energy = 4.5
		l.light_color = Color("ffe2a6")
		_actor.add_child(l)
	_actor.visible = f != null and not f.down
	if _actor.visible:
		_actor.position = f.spot() + Vector3(0, 0.05, 0)
		_actor.get_child(0).scale = Vector3.ONE * (1.7 if f.data.get("boss", false) else 1.0)


static func _silent(events: Array, i: int) -> bool:   # nothing to see between this turn and the next
	for j in range(i + 1, events.size()):
		if str(events[j].get("kind", "")) == "turn": return true
		if SEEN.has(str(events[j].get("kind", ""))): return false
	return true


## How fast a fight of turns is played. Each wait rounds up to a frame, so that x4 came out barely faster than x2: the speed
## counts for more than its number (x2 is 2.4 times as fast, x4 5.7).
func _pace(speed: float) -> float:
	return pow(speed, 1.25) * hurry


## The role move made in the turn that begins at i, or "". The rules sound "skill" for each role move, and for nothing
## else in a minion's turn (game_turns.gd _role).
static func _move_in(events: Array, i: int, f: Figure) -> String:
	if f == null or f.side == "foe" or f.key == "p":
		return ""
	return ROLE_MOVE.get(str(f.data.get("role", "")), "") if _sounds(events, i, "skill") else ""


## Whether the rules sound this in the turn that begins at i.
static func _sounds(events: Array, i: int, what: String) -> bool:
	for j in range(i + 1, events.size()):
		if str(events[j].get("kind", "")) == "turn": return false
		if events[j].get("t") == "sfx" and str(events[j].get("k", "")) == what: return true
	return false


## How long to stand after event i, with `left` of the blow's time still to go: what follows from the same blow (a ward,
## a fall) shares it. What a new blow or a new turn brings has its own.
func _share(events: Array, i: int, left: float) -> float:
	var n := 1
	for j in range(i + 1, events.size()):
		var kd := str(events[j].get("kind", ""))
		var o = events[j].get("o")
		if kd in ["turn", "phase", "strike", "spear", "siphon", "ult", "burst"] or (kd in ["mhit", "hurt", "kit"] and o is Dictionary and figures.has(str(o.get("by", "")))):
			break
		if kd in ["mhit", "hurt", "kit", "ward", "mend", "death", "boss", "charge"]: n += 1
	return left / n


## A wait of a fight of turns goes by the clock on the wall, so that the stop on a hit is a part of the blow.
func _hold(t: float) -> void:
	await get_tree().create_timer(t, true, false, _turn_fight).timeout


func _ground_ring(c: Color, inner: float, outer: float, glow: float) -> MeshInstance3D:
	var t := TorusMesh.new()
	t.inner_radius = inner
	t.outer_radius = outer
	t.rings = 32
	t.ring_segments = 6
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = glow
	var n := MeshInstance3D.new()
	n.mesh = t
	n.material_override = m
	return n


## Those a move cannot reach go dark; those of yours it can go to get a green ring.
func dim(out: Array, mine: Array = []) -> void:
	for k in figures:
		figures[k].set_dim(out.has(k))
	while _lit.size() < mine.size():
		_lit.append(_ground_ring(Color("9fe07a"), 0.56, 0.64, 2.0))
		add_child(_lit[-1])
	for i in _lit.size():
		_lit[i].visible = i < mine.size() and figures.has(mine[i])
		if _lit[i].visible: _lit[i].position = figures[mine[i]].spot() + Vector3(0, 0.08, 0)


func play(events: Array, speed := 1.0, on_log: Callable = Callable()) -> void:
	var foe_up := false
	var mv := ""   # the role move of the one who is up
	var left := 0.0   # what is left of the present blow's time
	var voiced := false   # the role move of this turn has had its own sound
	Model.pace = _pace(speed) if _turn_fight else 1.0
	for i in events.size():
		var ev: Dictionary = events[i]
		if _turn_fight: Model.pace = _pace(speed)
		var beat := 0.3 / speed / hurry if not _turn_fight else (BEAT_FOE if foe_up else BEAT) / Model.pace
		if ev.get("t") == "log":
			if on_log.is_valid():
				on_log.call(ev)
			continue
		if ev.get("t") == "sfx":
			if str(ev.get("k", "")) != "elder" and (not voiced or str(ev.get("k", "")) != "skill"):   # an Elder's is played as its turn begins; the rules sound "skill" at the end of a role move
				Sound.play(str(ev.get("k", "")))
			continue
		var kind := str(ev.get("kind", ""))
		var k := str(ev.get("k", ""))
		var o = ev.get("o")
		var by := ""
		if typeof(o) == TYPE_DICTIONARY and o.has("by") and o.by != null:
			by = str(o.by)
		var tgt: Figure = figures.get(k)
		match kind:
			"turn":
				if on_turn.is_valid():
					on_turn.call(k if ev.get("k") != null else "")
				foe_up = tgt != null and tgt.side == "foe"
				left = 0.0
				mv = _move_in(events, i, tgt) if _turn_fight else ""
				voiced = mv in ["taunt", "curse"] and not tgt.down
				if tgt and _sounds(events, i, "elder"):
					Sound.play("elder", 0.0, ELDER_PITCH.get(str(tgt.data.get("role", "")), 1.0))
				if voiced:
					await _role_move(tgt, mv, beat)
				elif tgt and not tgt.down and _turn_fight and _silent(events, i):   # a move without a blow (an elder's) is still seen
					tgt.rim_flash()
					tgt.cast()
					_ring_pulse(tgt.global_position, Color("ffe2a6"), 1.2, 0.4)
					await _hold(beat)
			"strike", "spear", "siphon", "ult", "burst":
				var hero: Figure = figures.get("p")
				if hero and tgt:
					hero.rim_flash()
					match kind:
						"strike":
							hero.lunge_to(tgt.home, beat)
						"spear":
							hero.cast()
							_missile(hero.head_point(), tgt.head_point() - Vector3(0, 0.25, 0), Color("d9cfb8"), beat * 0.5, "spear")
						"siphon":
							hero.cast()
							_drain(tgt.head_point() - Vector3(0, 0.2, 0), hero.head_point(), beat)
						_:
							hero.cast()
							_bolt(hero.head_point(), tgt.head_point(), Color("7dff9a") if kind != "ult" else Color("e8d27a"), beat)
					await _hold(beat * 0.5)
					left = beat * 0.5
					tgt.flash()
					var fr := _frac(k, tgt)
					_impact(k, tgt, kind == "ult")
					_hit_feel(hero.global_position, tgt, fr, kind == "ult", true)
					if kind == "ult":
						lean_in(tgt.global_position, 0.25, 0.9, 0.25, 0.35, 0.5)
					var hit_at := tgt.head_point() - Vector3(0, 0.25, 0)
					match kind:
						"strike":
							_slash(tgt, Color("a8ffb8"))
							Vfx.play(self, "hit", hit_at, 1.3, Color("c8ffd0"), 0.3)
							_mat_burst(tgt, fr >= 0.25)
						"ult":
							_ring_pulse(tgt.global_position, Color("e8d27a"), 1.6, 0.5)
							_sparks(tgt.head_point(), Color("ffe08a"), 24, 2.2)
							Vfx.play(self, "big_hit", hit_at, 2.4, Color.WHITE, 0.5)
							Vfx.play(self, "fire_ring", tgt.global_position + Vector3(0, 0.4, 0), 2.6, Color("ffe08a"), 0.55)
						"burst":
							_ring_pulse(tgt.global_position, Color("7dff9a"), 1.1, 0.4)
							Vfx.play(self, "vortex", hit_at, 1.8, Color("7dff9a"), 0.5)
						"spear":
							_sparks(tgt.head_point() - Vector3(0, 0.25, 0), Color("e8e0c8"), 10, 1.2)
							Vfx.play(self, "hit", hit_at, 1.2, Color("f0e6cc"), 0.3)
							_mat_burst(tgt, fr >= 0.25)
						"siphon":
							Vfx.play(self, "wisp", hit_at, 1.4, Color("b0ffd0"), 0.6, 0.5)
					var rest := _share(events, i, left) if _turn_fight else beat * 0.5
					left -= rest
					await _hold(rest)
			"mhit", "hurt", "kit":
				var src: Figure = figures.get(by)
				if src and tgt:
					src.rim_flash()
					var how := mv if src.key == _actor_key and mv in ["focus", "execute"] else ""
					await _blow(src, tgt, beat, how)
					if _turn_fight and src.side != "foe" and by != "p":
						var hard := _frac(k, tgt) >= 0.25
						Sound.play(blow_sound(str(src.data.get("role", "")), src.is_ranged(), how), 1.0 if hard else 0.0, 0.9 if hard else 1.0)
						voiced = voiced or how != ""
					left = beat * (0.5 if how == "" and str(src.data.get("role", "")) == "hexer" else 1.0 - Figure.land_of(how))
					if how != "":
						mv = ""   # a second blow in the same turn is a plain one
				elif left <= 0.0:
					left = beat
				if tgt:
					tgt.flash()
					var e2 = _fx.get(k)
					var heavy2: bool = e2 is Dictionary and float(e2.get("d", 0)) >= 0.25 * maxf(1.0, float(tgt.data.get("max", 1)))
					if heavy2:
						_sparks(tgt.head_point() - Vector3(0, 0.2, 0), Color("ff7a4a"), 18, 1.8)   # a heavy blow
						Vfx.play(self, "big_hit", tgt.head_point() - Vector3(0, 0.25, 0), 2.0, Color(1, 0.85, 0.75), 0.45)
					if src or heavy2:
						_mat_burst(tgt, heavy2)
					var boss_blow: bool = kind == "kit" and by != "" and by != "p" and figures.has(by) and figures[by].data.get("boss", false)
					var fr2 := _frac(k, tgt)
					_impact(k, tgt, boss_blow)
					_hit_feel(src.global_position if src else tgt.global_position + Vector3(tgt.facing, 0, 0), tgt, fr2, boss_blow, by == "p")
				var rest2 := _share(events, i, left) if _turn_fight else beat * 0.55
				left -= rest2
				await _hold(rest2)
			"ward", "mend":
				if tgt:
					if mv == "shield" and kind == "ward" and figures.has(_actor_key):
						mv = ""
						var m: Figure = figures[_actor_key]
						m.rim_flash()
						m.special("shield", tgt.spot(), beat)
						await _hold(beat * Figure.land_of("shield"))
						Sound.play("shield")
						voiced = true
						left = beat * (1.0 - Figure.land_of("shield"))
					tgt.flash(Color("e8e0c8"))
					if kind == "ward":
						_shell(tgt, Color("b8d0ff"))
						Vfx.play(self, "ring", tgt.global_position + Vector3(0, tgt._height * 0.5, 0), 1.8, Color(0.72, 0.82, 1.0, 0.7), 0.55)
					else:
						_motes(tgt, Color("e8d27a"))
						_ring_pulse(tgt.global_position, Color("9fe07a"), 0.5, 0.4)
						Vfx.play(self, "charge", tgt.global_position + Vector3(0, tgt._height * 0.5, 0), 1.6, Color("f0e08a"), 0.6, 0.3)
					_impact(k, tgt)
					var rest3 := _share(events, i, left if left > 0.0 else beat * 0.6) if _turn_fight else beat * 0.6
					left = maxf(0.0, left - rest3)
					await _hold(rest3)
			"death":
				if tgt and not tgt.down:
					_impact(k, tgt)
					tgt.fall()
					_soul(tgt)
					_remains(tgt)
					Vfx.play(self, "smoke", tgt.global_position + Vector3(0, 0.45, 0), 1.6, Color(0.45, 0.42, 0.4, 0.8), 1.1, 0.6)
					if tgt.data.get("boss", false):
						Vfx.play(self, "blast", tgt.head_point(), 2.6, Color(1, 0.8, 0.7), 0.9, 0.5)
						if k == _lair_key:
							lair_dead()
						hitstop(0.2)   # R101: a boss falls: the world stops, the camera leans in on it
						punch(0.08)
						lean_in(tgt.global_position, 0.35, 0.8, 0.4, 0.9, 0.7)
					elif tgt.side == "foe":
						hitstop(0.05)
					shake(0.14 if tgt.data.get("boss", false) else 0.05)
					var rest4 := _share(events, i, left if left > 0.0 else beat * 0.6) if _turn_fight and not tgt.data.get("boss", false) else beat * 0.6
					left = maxf(0.0, left - rest4)
					await _hold(rest4)
			"boss", "phase", "charge":
				if kind == "phase" and tgt and k == _lair_key:   # R111: the room turns with it
					boss_phase(k)
				if tgt:
					tgt.flash(Color("ff3a1a"))
					_ring_pulse(tgt.global_position, Color("ff3a1a"), 2.2 if kind != "charge" else 1.0, 0.55)
					if kind == "phase":
						Vfx.play(self, "blast", tgt.head_point(), 2.4, Color(1, 0.6, 0.55), 0.8, 0.4)
					else:
						Vfx.play(self, "fire_ring", tgt.global_position + Vector3(0, 0.4, 0), 2.6 if kind != "charge" else 1.4, Color("ff5a3a"), 0.55)
					shake(0.08)
					var rest5 := _share(events, i, left if left > 0.0 else beat) if _turn_fight and kind != "phase" else beat
					left = maxf(0.0, left - rest5)
					await _hold(rest5)
			_:
				pass
	Model.pace = _pace(speed) / hurry if _turn_fight else 1.0


## What a blow of your dead sounds like, in a fight of turns: its role move's own sound, or its weapon's.
static func blow_sound(role: String, ranged: bool, how: String) -> String:
	return how if how != "" else BLOW_SOUND.get(role, "arrow" if ranged else "blade")


## R116: a role move without a blow. It lands at 45% of the beat: there the sound belongs.
func _role_move(f: Figure, mv: String, beat: float) -> void:
	var foes := figures.values().filter(func(e): return e.side == "foe" and not e.down)
	var on: Array = foes if mv == "taunt" else foes.filter(func(e): return _fx.has(e.key))   # a curse: those it has touched
	var mid := f.spot() + Vector3(f.facing, 0, 0)
	if not on.is_empty():
		mid = on.reduce(func(s, e): return s + e.home, Vector3.ZERO) / on.size()
	f.rim_flash()
	f.special(mv, mid, beat)
	await _hold(beat * Figure.land_of(mv))
	Sound.play(mv)
	if mv == "taunt":
		_ring_pulse(f.global_position, Color("ffe2a6"), 1.6, 0.4)
		_sparks(f.global_position + Vector3(0, 0.1, 0), Color("6a6052"), 14, 1.0)   # dust off the floor
		shake(0.08)
		for e in on: e.look_at_one(f.spot(), beat)   # and every foe turns on it
	else:
		_ring_pulse(f.global_position, Color("c8ff6a"), 0.8, 0.35)
		for e in on:
			e.flash(Color("9fc04a"))
			_ring_pulse(e.global_position, Color("c8ff6a"), 0.7, 0.45)
			Vfx.play(self, "vortex", e.head_point() - Vector3(0, 0.25, 0), 1.3, Color("c8ff6a"), 0.45)
	await _hold(beat * (1.0 - Figure.land_of(mv)))


func numbers(fx: Dictionary) -> void:
	for k in fx.keys():
		var f: Figure = figures.get(str(k))
		if f == null or _shown.has(str(k)) or not fx[k] is Dictionary:
			continue
		_shown[str(k)] = true
		_show_numbers(f, fx[k])


var _stack := {}   # fighter key -> how many of its numbers are still rising

func _float_text(at: Vector3, txt: String, c: Color, big := false, who := "") -> void:
	var l := Label3D.new()
	l.text = txt
	l.font_size = 72 if big else 46
	var f: Font = preload("res://scripts/gothic.gd").heading_font()
	if f:
		l.font = f
	l.pixel_size = 0.0062
	l.modulate = c
	l.outline_size = 14 if big else 11
	l.outline_modulate = Color(0.16, 0.02, 0.0, 0.95) if big else Color(0, 0, 0, 0.95)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = true
	l.render_priority = 8
	l.outline_render_priority = 7
	add_child(l)
	l.add_to_group("fight_fx")
	var n := int(_stack.get(who, 0)) if who != "" else 0
	if who != "":
		_stack[who] = n + 1
	l.global_position = at + Vector3(0, 0.34 * n, 0)
	l.scale = Vector3.ONE * (1.8 if big else 0.5)
	var tw := l.create_tween().set_parallel(true)
	if big:   # slammed in: big, then down to size with a little bounce
		tw.tween_property(l, "scale", Vector3.ONE, 0.14).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	else:   # pops
		tw.tween_property(l, "scale", Vector3.ONE, 0.16).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(l, "position:x", l.position.x + randf_range(-0.18, 0.18), 1.2)
	tw.tween_property(l, "position:y", l.position.y + (0.7 if big else 0.85), 1.2).set_delay(0.12).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tw.tween_property(l, "modulate:a", 0.0, 0.5).set_delay(0.85 if big else 0.6)
	# the outline also lies behind the fill: it fades ahead of it, or the number turns black
	tw.tween_property(l, "outline_modulate:a", 0.0, 0.5).set_delay(0.85 if big else 0.6).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tw.chain().tween_callback(func():
		if who != "":
			_stack[who] = maxi(0, int(_stack.get(who, 1)) - 1)
		l.queue_free())


func _bolt(a: Vector3, b: Vector3, c: Color, t: float) -> void:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = 4.0
	var s := SphereMesh.new()
	s.radius = 0.1
	s.height = 0.2
	var mi := MeshInstance3D.new()
	mi.mesh = s
	mi.material_override = m
	add_child(mi)
	mi.global_position = a
	var tw := mi.create_tween()
	tw.tween_property(mi, "global_position", b, t * 0.5)
	tw.tween_property(mi, "scale", Vector3.ONE * 2.5, t * 0.2)
	tw.tween_callback(mi.queue_free)


# ---------- R83: blows that show what they are
func _fxmat(c: Color, energy := 3.0, alpha := 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = Color(c, alpha)
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = energy
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.no_depth_test = true
	m.render_priority = 2
	return m


## A bright arc swept across the target: a blade's cut, wider and darker for a scythe.
func _slash(f: Figure, c: Color, wide := false, t := 0.25) -> void:
	var im := ImmediateMesh.new()
	var r := 0.75 if wide else 0.5
	var a0 := -1.1 if wide else -0.8
	var a1 := 1.1 if wide else 0.8
	im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	var steps := 14
	for i in steps:
		var u0 := float(i) / steps
		var u1 := float(i + 1) / steps
		var w0 := sin(u0 * PI) * (0.12 if wide else 0.08)
		var w1 := sin(u1 * PI) * (0.12 if wide else 0.08)
		var p0 := Vector3(cos(lerpf(a0, a1, u0)), sin(lerpf(a0, a1, u0)), 0)
		var p1 := Vector3(cos(lerpf(a0, a1, u1)), sin(lerpf(a0, a1, u1)), 0)
		for v in [p0 * (r - w0), p0 * (r + w0), p1 * (r + w1), p0 * (r - w0), p1 * (r + w1), p1 * (r - w1)]:
			im.surface_add_vertex(v)
	im.surface_end()
	var mi := MeshInstance3D.new()
	mi.mesh = im
	var m := _fxmat(c, 3.0, 0.95)
	mi.material_override = m
	add_child(mi)
	mi.global_position = f.global_position + Vector3(0, f._height * 0.55, 0)
	mi.global_basis = cam.global_transform.basis.rotated(cam.global_transform.basis.z, randf_range(-0.6, 0.6) + (PI if f.side == "ally" else 0.0))
	mi.scale = Vector3.ONE * 0.7
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * 1.15, t * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(m, "albedo_color:a", 0.0, t).set_delay(t * 0.3)
	tw.chain().tween_callback(mi.queue_free)


## A flat ring that spreads over the ground and fades: a shield's thud, a burst, a boss's roar.
func _ring_pulse(at: Vector3, c: Color, r := 1.0, t := 0.4) -> void:
	var tor := TorusMesh.new()
	tor.inner_radius = 0.42
	tor.outer_radius = 0.5
	tor.rings = 32
	var mi := MeshInstance3D.new()
	mi.mesh = tor
	var m := _fxmat(c, 2.5, 0.9)
	m.no_depth_test = false
	mi.material_override = m
	add_child(mi)
	mi.global_position = at + Vector3(0, 0.08, 0)
	mi.scale = Vector3(0.3, 0.3, 0.3)
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_property(mi, "scale", Vector3(r * 2.0, 1.0, r * 2.0), t).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(m, "albedo_color:a", 0.0, t)
	tw.chain().tween_callback(mi.queue_free)


## Sparks thrown out of a hit, once.
func _sparks(at: Vector3, c: Color, n := 14, up := 1.6) -> void:
	var p := CPUParticles3D.new()
	p.one_shot = true
	p.explosiveness = 0.95
	p.amount = n
	p.lifetime = 0.5
	p.direction = Vector3(0, 1, 0)
	p.spread = 80.0
	p.gravity = Vector3(0, -6, 0)
	p.initial_velocity_min = up * 0.6
	p.initial_velocity_max = up * 1.4
	p.scale_amount_min = 0.6
	p.scale_amount_max = 1.2
	var q := QuadMesh.new()
	q.size = Vector2(0.05, 0.05)
	var m := _fxmat(c, 4.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.vertex_color_use_as_albedo = true
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	add_child(p)
	p.global_position = at
	p.emitting = true
	get_tree().create_timer(1.0).timeout.connect(p.queue_free)


## Motes that rise around a fighter: healing gold, a ward's pale light.
func _motes(f: Figure, c: Color, n := 16) -> void:
	var p := CPUParticles3D.new()
	p.one_shot = true
	p.explosiveness = 0.4
	p.amount = n
	p.lifetime = 0.9
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_RING
	p.emission_ring_axis = Vector3.UP
	p.emission_ring_radius = 0.4
	p.emission_ring_inner_radius = 0.25
	p.emission_ring_height = 0.05
	p.direction = Vector3(0, 1, 0)
	p.spread = 6.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.9
	p.initial_velocity_max = 1.5
	var q := QuadMesh.new()
	q.size = Vector2(0.06, 0.06)
	var m := _fxmat(c, 3.5)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.vertex_color_use_as_albedo = true
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	add_child(p)
	p.global_position = f.global_position + Vector3(0, 0.1, 0)
	p.emitting = true
	get_tree().create_timer(1.4).timeout.connect(p.queue_free)


## A ward: a pale shell closes round the fighter and fades.
func _shell(f: Figure, c: Color) -> void:
	var s := SphereMesh.new()
	s.radius = 0.6
	s.height = 1.2
	s.radial_segments = 16
	s.rings = 8
	var mi := MeshInstance3D.new()
	mi.mesh = s
	var m := _fxmat(c, 1.5, 0.35)
	m.no_depth_test = false
	mi.material_override = m
	add_child(mi)
	mi.global_position = f.global_position + Vector3(0, f._height * 0.5, 0)
	mi.scale = Vector3(1.4, f._height / 1.2 + 0.3, 1.4)
	var to := mi.scale
	mi.scale = to * 0.6
	var tw := mi.create_tween()
	tw.tween_property(mi, "scale", to, 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(m, "albedo_color:a", 0.0, 0.45)
	tw.tween_callback(mi.queue_free)


## Something thrown or cast that flies from a to b: a hex's orb curving through the air, the hero's spear straight.
func _missile(a: Vector3, b: Vector3, c: Color, t: float, kind := "orb") -> void:
	var mi := MeshInstance3D.new()
	if kind == "spear" or kind == "arrow":
		var bx := BoxMesh.new()
		bx.size = Vector3(0.05, 0.05, 0.9) if kind == "spear" else Vector3(0.03, 0.03, 0.5)
		mi.mesh = bx
	else:
		var s := SphereMesh.new()
		s.radius = 0.11
		s.height = 0.22
		mi.mesh = s
	mi.material_override = _fxmat(c, 4.0 if kind != "arrow" else 1.2)
	add_child(mi)
	mi.global_position = a
	if kind == "spear" or kind == "arrow":
		mi.look_at_from_position(a, b, Vector3.UP)
	var trail := CPUParticles3D.new()
	trail.amount = 24
	trail.lifetime = 0.35
	trail.local_coords = false
	trail.gravity = Vector3.ZERO
	trail.initial_velocity_min = 0.0
	trail.initial_velocity_max = 0.1
	var q := QuadMesh.new()
	q.size = Vector2(0.07, 0.07)
	var qm := _fxmat(c, 3.0)
	qm.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	qm.vertex_color_use_as_albedo = true
	_spark(q, qm)
	trail.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0.9))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	trail.color_ramp = fade
	mi.add_child(trail)
	var lift := 0.0 if kind == "spear" else (0.25 if kind == "arrow" else 0.9)
	var side := (b - a).cross(Vector3.UP).normalized() * (0.0 if kind == "spear" or kind == "arrow" else randf_range(-0.6, 0.6))
	var fly := func(u: float) -> void:
		if is_instance_valid(mi):
			mi.global_position = a.lerp(b, u) + Vector3(0, sin(u * PI) * lift, 0) + side * sin(u * PI)
	var tw := mi.create_tween()
	tw.tween_method(fly, 0.0, 1.0, t).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tw.tween_callback(func(): trail.emitting = false; mi.visible = false)
	tw.tween_interval(0.4)
	tw.tween_callback(mi.queue_free)


## A siphon: a stream of red motes drawn out of the target into the hero, turning green on the way.
func _drain(from: Vector3, to: Vector3, t: float) -> void:
	for i in 7:
		var s := SphereMesh.new()
		s.radius = 0.05
		s.height = 0.1
		var mi := MeshInstance3D.new()
		mi.mesh = s
		var m := _fxmat(Color("ff4a3a"), 3.5)
		mi.material_override = m
		add_child(mi)
		mi.global_position = from
		mi.visible = false
		var side := (to - from).cross(Vector3.UP).normalized() * randf_range(-0.4, 0.4)
		var go := func(u: float) -> void:
			if is_instance_valid(mi):
				mi.visible = true
				mi.global_position = from.lerp(to, u) + Vector3(0, sin(u * PI) * 0.5, 0) + side * sin(u * PI)
				m.albedo_color = Color("ff4a3a").lerp(Color("7dff9a"), u)
				m.emission = m.albedo_color
		var tw := mi.create_tween()
		tw.tween_interval(i * t * 0.07)
		tw.tween_method(go, 0.0, 1.0, t * 0.6).set_trans(Tween.TRANS_SINE)
		tw.tween_callback(mi.queue_free)


## A soul leaves the fallen: a pale wisp that rises and fades.
# ---------- A10: what a blow throws off a body, by what it is made of; blood and bones left on the floor for the room
var _mess: Array[Node3D] = []   # splats and bones on the floor, oldest first
var _mess_root: Node3D
var _mess_mode := ""
var _mess_n := 0
const MESS_MAX := 24
static var _splat_tex: GradientTexture2D


## What a fighter's body is made of: your raised dead are bones whatever they were, the necromancer bleeds.
func _mat_of(f: Figure) -> String:
	if f.key == "p":
		return "flesh"
	var m = f.data.get("mat")
	var mt := str(m[0]) if m is Array and m.size() > 0 else "bone"
	return "bone" if f.side != "foe" and mt != "spirit" else mt


## The hit's burst off the body: bone chips, sparks off metal, grey dust off stone and glass, a pale wisp from a
## spirit, blood from flesh and fur, dark ichor from chitin, dust off wood and cloth. A heavy blow marks the floor.
func _mat_burst(f: Figure, heavy: bool) -> void:
	var at := f.head_point() - Vector3(0, 0.3, 0)
	var n := 14 if heavy else 8
	var mt := _mat_of(f)
	match mt:
		"bone": _sparks(at, Color("cfc4a8"), n, 1.2)
		"metal": _sparks(at, Color("ff9a3a"), n + 4, 1.8)
		"stone", "glass": _sparks(at, Color("8a857c"), n, 1.0)
		"spirit": Vfx.play(self, "wisp", at, 1.0, Color(0.75, 0.82, 0.78, 0.6), 0.45, 0.3)
		"flesh", "fur": Vfx.play(self, "blood", at - Vector3(0, 0.05, 0), 1.1, Color(0.62, 0.12, 0.1), 0.45)
		"chitin": Vfx.play(self, "blood", at - Vector3(0, 0.05, 0), 1.1, Color(0.42, 0.3, 0.08), 0.45)
		_: _sparks(at, Color("6a6052"), n, 0.8)
	if heavy:
		_splat(f, mt)


## A dark mark on the floor beside a body that bled (none from bone, stone, glass or a spirit), just over the packs'
## raised flagstones. Medium and high graphics only.
func _splat(f: Figure, mt: String) -> void:
	if not _rich() or mt not in ["flesh", "fur", "chitin"]:
		return
	var r := _mess_rng(f)
	if _splat_tex == null:
		_splat_tex = GradientTexture2D.new()
		var g := Gradient.new()
		g.set_color(0, Color(1, 1, 1, 0.92))
		g.set_color(1, Color(1, 1, 1, 0.0))
		g.add_point(0.6, Color(1, 1, 1, 0.78))
		_splat_tex.gradient = g
		_splat_tex.fill = GradientTexture2D.FILL_RADIAL
		_splat_tex.fill_from = Vector2(0.5, 0.5)
		_splat_tex.fill_to = Vector2(1.0, 0.5)
	var m := StandardMaterial3D.new()
	m.albedo_texture = _splat_tex
	m.albedo_color = Color(0.25, 0.035, 0.025) if mt != "chitin" else Color(0.2, 0.15, 0.03)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED   # the rooms' dim light turned a shaded mark to black
	var root := Node3D.new()
	var ang := r.randf_range(0.2, PI - 0.2)   # spilled beside the body on the near side, not over the plate under it
	var off := r.randf_range(0.45, 0.65)
	var base := f.home + Vector3(cos(ang) * off, 0.14 + 0.0002 * (_mess_n % 20), sin(ang) * off)
	for i in r.randi_range(2, 4):   # a pool and the drops thrown round it
		var q := PlaneMesh.new()
		var sz := r.randf_range(0.8, 1.1) if i == 0 else r.randf_range(0.08, 0.2)
		q.size = Vector2(sz, sz * r.randf_range(0.6, 1.0))
		var mi := MeshInstance3D.new()
		mi.mesh = q
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.position = Vector3.ZERO if i == 0 else Vector3(r.randf_range(-0.45, 0.45), 0.001, r.randf_range(-0.45, 0.45))
		mi.rotation.y = r.randf_range(0.0, TAU)
		root.add_child(mi)
	_mess_add(root, base)
	root.scale = Vector3(0.3, 1, 0.3)
	root.create_tween().tween_property(root, "scale", Vector3.ONE, 0.35).set_ease(Tween.EASE_OUT)


## A body falls: blood under one that bled; bones and a skull thrown about from one made of bone.
func _remains(f: Figure) -> void:
	var mt := _mat_of(f)
	if mt != "bone":
		_splat(f, mt)
		return
	if not _rich():
		return
	var r := _mess_rng(f)
	var parts := ["skull", "bone_A", "bone_B", "bone_C", "bone_A"]
	for i in r.randi_range(3, 5):
		var kit: String = parts[i]
		var n := _kh(kit, Vector3.ZERO, r.randf_range(0.0, TAU), float(A9_H[kit]) * 1.5, _mess_root_get())   # the packs' bodies are big-boned
		if n == null:
			continue
		_mess_add(n, f.home + Vector3(0, 0.5, 0))
		var to := f.home + Vector3(r.randf_range(-0.55, 0.55), 0.09, r.randf_range(-0.45, 0.45))
		var d := r.randf_range(0.35, 0.55)
		var tw := n.create_tween().set_parallel(true)
		tw.tween_property(n, "position", to, d).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tw.tween_property(n, "rotation", Vector3(r.randf_range(-0.4, 0.4), r.randf_range(0.0, TAU), PI / 2.0 if kit != "skull" else r.randf_range(-0.4, 0.4)), d)


## Random from the fighter's key and how many marks the room has: never the rules' dice.
func _mess_rng(f: Figure) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	r.seed = hash(f.key + ":" + str(_mess_n))
	_mess_n += 1
	return r


func _mess_root_get() -> Node3D:
	if _mess_root == null:
		_mess_root = Node3D.new()
		add_child(_mess_root)
	return _mess_root


func _mess_add(n: Node3D, at: Vector3) -> void:
	if n.get_parent() == null:
		_mess_root_get().add_child(n)
	n.position = at
	_mess.append(n)
	while _mess.size() > MESS_MAX:
		var old = _mess.pop_front()
		if is_instance_valid(old):
			old.queue_free()


func _clear_mess() -> void:
	for n in _mess:
		if is_instance_valid(n):
			n.queue_free()
	_mess.clear()
	_mess_n = 0


## Medium and high graphics: the extras that are only for the look (A9's bats and rats, A10's marks on the floor).
func _rich() -> bool:
	var gfx := get_node_or_null("/root/Gfx")
	return gfx == null or float(gfx.cur.effects) >= 0.75


func _soul(f: Figure) -> void:
	var s := SphereMesh.new()
	s.radius = 0.09
	s.height = 0.2
	var mi := MeshInstance3D.new()
	mi.mesh = s
	var c := Color("9fe8c8") if f.side == "foe" else Color("c8c0ff")
	var m := _fxmat(c, 3.0, 0.9)
	mi.material_override = m
	add_child(mi)
	mi.global_position = f.global_position + Vector3(0, 0.5, 0)
	mi.scale = Vector3(1.0, 1.6, 1.0)
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_property(mi, "global_position:y", mi.global_position.y + 1.8, 1.4).set_ease(Tween.EASE_OUT)
	tw.tween_property(mi, "global_position:x", mi.global_position.x + randf_range(-0.3, 0.3), 1.4)
	tw.tween_property(m, "albedo_color:a", 0.0, 1.4).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(mi.queue_free)
	_sparks(f.global_position + Vector3(0, 0.2, 0), Color("8a8070"), 10, 0.9)   # dust as it drops


## How one fighter strikes another, by its role: a blade's cut, a scythe's sweep, a shield's thud, a hex cast from
## where it stands, a lamp's flare. Waits until the blow lands.
## how: a role move that is a blow (focus, execute).
func _blow(src: Figure, tgt: Figure, beat: float, how := "") -> void:
	var role := str(src.data.get("role", ""))
	var foe := src.side == "foe"
	if how != "":
		src.special(how, tgt.spot(), beat)
		var land := beat * Figure.land_of(how)
		var fly := beat * 0.2 if src.is_ranged() else 0.0
		await _hold(land - fly)
		if fly > 0.0:
			_missile(src.head_point() - Vector3(0, 0.35, 0), tgt.head_point() - Vector3(0, 0.3, 0), Color("ffe8c0"), fly, "arrow")
			await _hold(fly)
		if how == "execute":
			_slash(tgt, Color("d04a3a"), true)
			_sparks(tgt.global_position + Vector3(0, 0.1, 0), Color("6a6052"), 14, 1.0)
		elif not src.is_ranged():
			_slash(tgt, Color("fff4dc"))
		Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.25, 0), 1.7, Color("ff8a7a") if how == "execute" else Color("fff0d0"), 0.3)
		return
	match role:
		"hexer":
			src.cast()
			_missile(src.head_point(), tgt.head_point() - Vector3(0, 0.2, 0), Color("c8ff6a") if not foe else Color("c070ff"), beat * 0.5)
			await _hold(beat * 0.5)
			_ring_pulse(tgt.global_position, Color("c8ff6a") if not foe else Color("c070ff"), 0.6, 0.35)
			Vfx.play(self, "vortex", tgt.head_point() - Vector3(0, 0.25, 0), 1.3, Color("c8ff6a") if not foe else Color("c070ff"), 0.45)
		"mender":
			src.cast()
			_missile(src.head_point(), tgt.head_point() - Vector3(0, 0.2, 0), Color("e8d27a"), beat * 0.45)
			await _hold(beat * 0.45)
			Vfx.play(self, "stars", tgt.head_point() - Vector3(0, 0.25, 0), 1.0, Color("f0e08a"), 0.5)
		_:
			if src.is_ranged():   # R110: a bow or a crossbow looses from where it stands
				src.shoot(tgt.home, beat)
				var from := src.head_point() - Vector3(0, 0.35, 0)
				await _hold(beat * 0.12)
				_missile(from, tgt.head_point() - Vector3(0, 0.3, 0), Color("d9cfb8") if not foe else Color("e0a080"), beat * 0.33, "arrow")
				await _hold(beat * 0.33)
				_sparks(tgt.head_point() - Vector3(0, 0.3, 0), Color("e8d8b0"), 6, 0.8)
				Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.3, 0), 1.0, Color("ffe8c0") if not foe else Color("ffa080"), 0.3)
				return
			src.lunge_to(tgt.home, beat)
			await _hold(beat * 0.45)
			match role:
				"reaper":
					_slash(tgt, Color("d04a3a"), true)
					Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.25, 0), 1.5, Color("ff8a7a"), 0.3)
				"vanguard":
					_ring_pulse(tgt.global_position, Color("c8b890"), 0.55, 0.3)
					_sparks(tgt.head_point() - Vector3(0, 0.3, 0), Color("ffe0a0"), 8, 1.0)
					Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.3, 0), 1.1, Color("ffe0a0"), 0.3)
				_:
					_slash(tgt, Color("ffe8c0") if not foe else Color("ff8a6a"))
					Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.25, 0), 1.2, Color("ffe8c0") if not foe else Color("ffa080"), 0.3)


## The animation pass: a staged exchange for clips (--animdemo): blows both ways with their hit reactions, a spell, a
## death on each side and the fallen ally getting up again. Uses the fight's own calls, so it shows what a fight shows.
func anim_demo(beat := 0.3) -> void:
	var foes := figures.values().filter(func(f): return f.side == "foe")
	var ours := figures.values().filter(func(f): return f.side != "foe" and f.key != "p")
	if foes.is_empty() or ours.is_empty():
		return
	ours.sort_custom(func(x, y): return x.home.distance_to(foes[0].home) < y.home.distance_to(foes[0].home))   # the front rank, in view
	var packed := ours.filter(func(f): return f._rig != null and f._rig._ap != null)   # bodies with the packs' clips
	if not packed.is_empty():
		ours = packed
	var wait := func(s: float): await get_tree().create_timer(s).timeout
	_cam_rot = Vector3(-24, 0, 0)
	_aim()   # low and close, from the side, so the limbs read
	await cam_move(ours[0].home.lerp(foes[0].home, 0.5) + Vector3(0, 0.5, 0), cam_size * 0.42, 0.05)
	var pairs := [[ours[0], foes[0]], [foes[0], ours[0]], [ours[mini(1, ours.size() - 1)], foes[foes.size() - 1]], [foes[foes.size() - 1], ours[mini(1, ours.size() - 1)]]]
	if figures.has("p"):
		pairs.insert(2, [figures["p"], foes[0]])
	for pr in pairs:
		var src: Figure = pr[0]
		var tgt: Figure = pr[1]
		src.rim_flash()
		await _blow(src, tgt, beat)
		tgt.flash()
		_hit_feel(src.global_position, tgt, 0.3)
		await wait.call(beat * 1.4)
	var gone: Figure = foes[foes.size() - 1]
	gone.fall()
	_remains(gone)
	var mine: Figure = ours[0]
	await wait.call(beat * 2.0)
	mine.fall()
	await wait.call(beat * 5.0)
	mine.rise()
	await wait.call(beat * 8.0)


## A look at every blow at once on whoever stands on the field (the --fxdemo shot).
func fx_demo() -> void:
	var foes := figures.values().filter(func(f): return f.side == "foe")
	var ours := figures.values().filter(func(f): return f.side != "foe" and f.key != "p")
	if foes.is_empty() or ours.is_empty():
		return
	var beat := 0.6
	var roles := ["striker", "reaper", "hexer", "vanguard", "mender"]
	for i in mini(ours.size(), roles.size()):
		ours[i].data["role"] = roles[i]
		_blow(ours[i], foes[i % foes.size()], beat)
	if figures.has("p"):
		_missile(figures["p"].head_point(), foes[0].head_point(), Color("d9cfb8"), 0.5, "spear")
		_drain(foes[foes.size() - 1].head_point(), figures["p"].head_point(), 0.8)
		_shell(figures["p"], Color("b8d0ff"))
	_motes(ours[ours.size() - 1], Color("e8d27a"))
	_soul(foes[foes.size() - 1])
	for f in foes:   # A10: each foe's own burst, a heavy one on the first; a fallen foe's and one of yours' remains
		_mat_burst(f, f == foes[0])
	_remains(foes[foes.size() - 1])
	_remains(ours[ours.size() - 1])
	_splat(foes[0], "flesh")   # whatever the first foe is made of, show a mark
	_ring_pulse(foes[0].global_position, Color("ff3a1a"), 2.2, 0.55)
	_sparks(foes[0].head_point(), Color("ff7a4a"), 18, 1.8)
	Vfx.play(self, "big_hit", foes[0].head_point() - Vector3(0, 0.25, 0), 2.0, Color(1, 0.85, 0.75), 0.9)
	Vfx.play(self, "smoke", foes[foes.size() - 1].global_position + Vector3(0, 0.45, 0), 1.6, Color(0.45, 0.42, 0.4, 0.8), 1.6, 0.6)
	Vfx.play(self, "wisp", ours[0].home + Vector3(0, 0.55, 0), 1.5, Color(0.45, 1.0, 0.65, 0.85), 1.4)
	if figures.has("p"):
		Vfx.play(self, "ring", figures["p"].global_position + Vector3(0, figures["p"]._height * 0.5, 0), 1.8, Color(0.72, 0.82, 1.0, 0.7), 1.0)
	var rest := [["fire_ring", 2.6, "ff5a3a"], ["blast", 2.6, "ffcaa0"], ["stars", 1.0, "f0e08a"], ["vortex", 1.8, "7dff9a"], ["charge", 1.6, "f0e08a"], ["blood", 1.1, "9e1f1a"]]
	for i in rest.size():   # O9: the effects no blow above has shown, side by side in front
		Vfx.play(self, rest[i][0], Vector3(1.2 + 1.9 * (i % 3), 0.8, 2.0 + 1.9 * floorf(i / 3.0)), rest[i][1], Color(rest[i][2]), 1.0)
	# R101: the numbers and the blows' weight: a heavy blow (gold, slammed), a fire one, one your side takes, a heal
	await get_tree().create_timer(beat * 0.45).timeout
	var mx := float(foes[0].data.get("max", 100))
	_show_numbers(foes[0], {"d": int(mx * 0.4)})
	_hit_feel(ours[0].global_position, foes[0], 0.4)
	if foes.size() > 1:
		_show_numbers(foes[1], {"d": int(float(foes[1].data.get("max", 100)) * 0.1), "ty": "fire"})
		_hit_feel(ours[1].global_position, foes[1], 0.1)
	_show_numbers(ours[0], {"d": 37, "h": 0})
	_hit_feel(foes[0].global_position, ours[0], 0.15)
	if ours.size() > 2:
		_show_numbers(ours[ours.size() - 1], {"d": 0, "h": 52})


## R84: the title screen's look at the yard: closer, the fire to the right of the title; the next sync sets its own view.
func menu_view() -> void:
	_view = "menu"
	set_view(8.5, Vector2(330, 60))
	_menu_band()


## A5: on the title the yard is not empty: the hooded necromancer keeps a spell going over the fire while a few of
## the dead stand round it. Gone at the next sync (a game opens).
var _band: Node3D

func _menu_band() -> void:
	if _band and is_instance_valid(_band):
		return
	_band = Node3D.new()
	_props_root.add_child(_band)
	var who := [
		[{"role": "hero", "kind": "Necromancer", "key": "menu-hero", "gear": {"weapon": {"t": 2}}}, Color(0.62, 0.56, 0.7), _g(1.45, 0.0)],
		[{"role": "vanguard", "kind": "Skeleton", "mat": ["bone", "#cfc4a8"], "key": "menu-a"}, Color("cfc4a8"), _g(0.75, -1.45)],
		[{"role": "reaper", "kind": "Skeleton", "mat": ["bone", "#cfc4a8"], "key": "menu-b"}, Color("cfc4a8"), _g(0.75, 1.45)],
		[{"role": "hexer", "kind": "Skeleton", "mat": ["bone", "#cfc4a8"], "key": "menu-c"}, Color("cfc4a8"), _g(-0.85, 1.4)],
		[{"role": "striker", "kind": "Skeleton", "mat": ["bone", "#cfc4a8"], "key": "menu-d"}, Color("cfc4a8"), _g(-0.85, -1.4)],
	]
	for w in who:
		var rig = Model.new()
		rig.build(w[0], w[1], false)
		var pos: Vector3 = w[2]
		rig.position = pos
		rig.rotation.y = atan2(-pos.x, -pos.z)   # facing the fire
		_band.add_child(rig)
		if str(w[0].role) == "hero":
			rig.call_deferred("cast_loop")


# ---------- R88: the day's weather, seen
## Over the yard, the town walls in a siege and the maps: rain, a storm with lightning, blood rain, snow, fog or heat
## haze; on a clear day the season shows instead (thaw: fireflies, high sun: drifting seed fluff, harvest: falling
## leaves, the long dark: a few flakes). Rooms under the ground keep their own air; a storm's strike still lights them.
var _sky: Node3D
var _wx_key := ""
var _sky_storm := false
var _next_flash := 3.0
var _flash_t := 0.0
var wx := {}
var _fog_base := Color()

func set_weather(w: Dictionary) -> void:
	wx = w
	var k := str(w.get("k", ""))
	var big := _view == "valley" or _view == "town"
	var outdoor := big or _view == "yard" or _theme == -1 or _theme == 12
	var key := "%s|%s|%s|%s" % [k, w.get("season", ""), "map" if big else ("out" if outdoor else "in"), _view]
	if key == _wx_key:
		return
	_wx_key = key
	_ambience(k, str(w.get("season", "")), outdoor, big)
	if _sky and is_instance_valid(_sky):
		_sky.queue_free()
	_sky = Node3D.new()
	add_child(_sky)
	_sky_storm = false
	_env.fog_density = 0.012
	_env.fog_light_color = _fog_base
	if not outdoor or k == "":
		return
	var ext := Vector3(22.0, 0.1, 22.0) if big else Vector3(COLS / 2.0 + 1.5, 0.1, ROWS / 2.0 + 1.5)
	var many := 2.6 if big else 1.0
	match k:
		"rain":
			_rain(ext, Color(0.62, 0.7, 0.85, 0.55), int(520 * many), 10.0)
			_splash(ext, Color(0.7, 0.78, 0.9, 0.5), int(90 * many))
		"storm":
			_rain(ext, Color(0.68, 0.74, 0.9, 0.6), int(820 * many), 13.0)
			_splash(ext, Color(0.7, 0.78, 0.9, 0.5), int(140 * many))
			_sky_storm = true
			_next_flash = 2.5
		"bloodrain":
			_rain(ext, Color(0.72, 0.12, 0.12, 0.65), int(480 * many), 9.0)
			_splash(ext, Color(0.75, 0.15, 0.12, 0.55), int(80 * many))
		"snow":
			_flakes(ext, Color(0.92, 0.95, 1.0, 0.95), int(1100 * many), 0.1, 0.8)
			if not big:
				_snow_cover(0.75)
		"fog":
			_env.fog_density = 0.022
			_env.fog_light_color = Color("444852")
			_mist(ext, int(40 * many))
		"heat":
			_motes_rise(ext, Color(1.0, 0.62, 0.3, 0.5), int(90 * many))
		_:
			match str(w.get("season", "")):
				"thaw": _fireflies(ext, Color("b6ff7a"), int(70 * many))
				"sun": _flakes(ext, Color(0.95, 0.92, 0.8, 0.55), int(70 * many), 0.05, 0.25)
				"harvest": _leaves(ext, int(330 * many))
				"dark":
					_flakes(ext, Color(0.9, 0.94, 1.0, 0.85), int(160 * many), 0.07, 0.5)
					if not big:
						_snow_cover(0.35)


## R89: what the place sounds like: the campfire in the yard, the weather outside, water dripping below the ground.
func _ambience(k: String, season: String, outdoor: bool, big: bool) -> void:
	var amb := {}
	if _view == "yard":
		amb["fire"] = 0.5
	match k:
		"rain", "bloodrain":
			amb["rain" if outdoor else "drips"] = 0.8 if outdoor else 0.6
		"storm":
			amb["storm"] = 0.9 if outdoor else 0.22   # below the ground the thunder is far and dull
		"snow", "fog":
			if outdoor:
				amb["wind"] = 0.6
		_:
			if outdoor:
				if season == "dark":
					amb["wind"] = 0.4
				else:
					amb["crickets"] = 0.5 if k == "heat" else 0.32
	if not outdoor:
		amb["drips"] = 0.6
	if big:
		amb.erase("fire")
	Sound.set_ambience(amb)


func _sky_parts(ext: Vector3, amount: int, life: float, height: float) -> CPUParticles3D:
	var p := CPUParticles3D.new()
	p.amount = maxi(1, amount)
	p.lifetime = life
	p.preprocess = life
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = ext
	p.position = Vector3(0, height, 0)
	p.local_coords = false
	_sky.add_child(p)
	return p


func _sky_mat(c: Color, glow := 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.vertex_color_use_as_albedo = true
	if glow > 0.0:
		m.emission_enabled = true
		m.emission = Color(c.r, c.g, c.b)
		m.emission_energy_multiplier = glow
	return m


func _rain(ext: Vector3, c: Color, amount: int, speed: float) -> void:
	var p := _sky_parts(ext, amount, 9.0 / speed, 8.0)
	p.direction = Vector3(0.12, -1, 0.05)
	p.spread = 2.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = speed * 0.85
	p.initial_velocity_max = speed
	var q := QuadMesh.new()
	q.size = Vector2(0.018, 0.5)
	var m := _sky_mat(c)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	q.material = m
	p.mesh = q


func _splash(ext: Vector3, c: Color, amount: int) -> void:   # little rings where the drops land
	var p := _sky_parts(Vector3(ext.x, 0.0, ext.z), amount, 0.45, 0.03)
	p.gravity = Vector3.ZERO
	p.initial_velocity_max = 0.0
	var q := TorusMesh.new()
	q.inner_radius = 0.045
	q.outer_radius = 0.06
	q.rings = 10
	q.ring_segments = 3
	q.material = _sky_mat(c)
	p.mesh = q
	p.scale_amount_min = 0.6
	p.scale_amount_max = 1.6
	var grow := Curve.new()
	grow.add_point(Vector2(0, 0.2))
	grow.add_point(Vector2(1, 1.0))
	p.scale_amount_curve = grow
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(1, Color(1, 1, 1, 0))
	p.color_ramp = fade


func _flakes(ext: Vector3, c: Color, amount: int, size: float, speed: float) -> void:
	var p := _sky_parts(ext, amount, 7.0 / speed, 6.0)
	p.direction = Vector3(0.2, -1, 0.1)
	p.spread = 30.0
	p.gravity = Vector3(0.05, 0, 0)
	p.initial_velocity_min = speed * 0.6
	p.initial_velocity_max = speed
	var q := QuadMesh.new()
	q.size = Vector2(size, size)
	var m := _sky_mat(c, 0.6)
	m.albedo_texture = _soft_dot(Color(1, 1, 1, 1))
	m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	q.material = m
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.08, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 1))
	p.color_ramp = fade


static var _dot: GradientTexture2D

## Sparks and motes are round: a bright heart in a soft glow, never a bare square. The square grows by half, as its edge is clear.
func _spark(q: QuadMesh, m: StandardMaterial3D) -> void:
	if _dot == null:
		_dot = _soft_dot(Color(1, 1, 1, 1))
		_dot.gradient.add_point(0.35, Color(1, 1, 1, 0.85))
	m.albedo_texture = _dot
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.vertex_color_use_as_albedo = true
	q.size *= 1.5
	q.material = m


func _soft_dot(inner: Color) -> GradientTexture2D:
	var g := Gradient.new()
	g.set_color(0, inner)
	g.set_color(1, Color(inner.r, inner.g, inner.b, 0.0))
	var t := GradientTexture2D.new()
	t.gradient = g
	t.fill = GradientTexture2D.FILL_RADIAL
	t.fill_from = Vector2(0.5, 0.5)
	t.fill_to = Vector2(1.0, 0.5)
	t.width = 64
	t.height = 64
	return t


func _mist(ext: Vector3, amount: int) -> void:   # low banks of fog drifting across
	var p := _sky_parts(Vector3(ext.x, 0.35, ext.z), amount, 16.0, 0.7)
	p.direction = Vector3(1, 0, 0.3)
	p.spread = 10.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.15
	p.initial_velocity_max = 0.35
	var q := QuadMesh.new()
	q.size = Vector2(6.0, 2.8)
	var m := _sky_mat(Color(0.85, 0.86, 0.9, 0.7))
	m.albedo_texture = _soft_dot(Color(1, 1, 1, 1))
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.vertex_color_use_as_albedo = true
	q.material = m
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.3, Color(1, 1, 1, 0.55))
	fade.add_point(0.7, Color(1, 1, 1, 0.55))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade


func _snow_cover(amount: float) -> void:   # snow lying in patches on the ground, thicker away from the fire
	var tex := NoiseTexture2D.new()
	tex.width = 256
	tex.height = 192
	var n := FastNoiseLite.new()
	n.seed = 88
	n.frequency = 0.02
	tex.noise = n
	var ramp := Gradient.new()
	ramp.set_color(0, Color(1, 1, 1, 0.0))
	ramp.add_point(clampf(0.75 - amount * 0.5, 0.05, 0.9), Color(1, 1, 1, 0.0))
	ramp.set_color(ramp.get_point_count() - 1, Color(1, 1, 1, 0.92))
	tex.color_ramp = ramp
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.86, 0.9, 0.97)
	m.albedo_texture = tex
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.roughness = 0.9
	var pl := PlaneMesh.new()
	pl.size = Vector2(COLS * TILE, ROWS * TILE)
	var mi := MeshInstance3D.new()
	mi.mesh = pl
	mi.material_override = m
	mi.position = Vector3(0, 0.012, 0)
	_sky.add_child(mi)


func _motes_rise(ext: Vector3, c: Color, amount: int) -> void:   # heat: warm dust lifting off the ground
	var p := _sky_parts(Vector3(ext.x, 0.1, ext.z), amount, 5.0, 0.1)
	p.direction = Vector3(0, 1, 0)
	p.spread = 20.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.25
	p.initial_velocity_max = 0.55
	var q := QuadMesh.new()
	q.size = Vector2(0.06, 0.06)
	var m := _sky_mat(c, 2.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.3, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade


func _fireflies(ext: Vector3, c: Color, amount: int) -> void:
	var p := _sky_parts(Vector3(ext.x, 0.6, ext.z), amount, 4.0, 0.9)
	p.direction = Vector3(0, 1, 0)
	p.spread = 180.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.05
	p.initial_velocity_max = 0.25
	p.damping_min = 0.0
	p.damping_max = 0.05
	var q := QuadMesh.new()
	q.size = Vector2(0.1, 0.1)
	var m := _sky_mat(c, 4.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.25, Color(1, 1, 1, 1))
	fade.add_point(0.5, Color(1, 1, 1, 0.2))
	fade.add_point(0.75, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade


func _leaves(ext: Vector3, amount: int) -> void:   # harvest: leaves turning as they fall
	for c in [Color("b5582a"), Color("c8892e"), Color("7a3a1e")]:
		@warning_ignore("integer_division")
		var p := _sky_parts(Vector3(ext.x, 1.8, ext.z), amount / 3, 10.0, 3.6)
		p.direction = Vector3(0.4, -1, 0.2)
		p.spread = 25.0
		p.gravity = Vector3(0.04, -0.02, 0)
		p.initial_velocity_min = 0.35
		p.initial_velocity_max = 0.6
		p.angular_velocity_min = -160.0
		p.angular_velocity_max = 160.0
		var q := QuadMesh.new()
		q.size = Vector2(0.24, 0.15)
		var m := _sky_mat(c)
		m.shading_mode = BaseMaterial3D.SHADING_MODE_PER_PIXEL
		m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		q.material = m
		p.mesh = q
		var fade := Gradient.new()
		fade.set_color(0, Color(1, 1, 1, 0))
		fade.add_point(0.1, Color(1, 1, 1, 1))
		fade.add_point(0.85, Color(1, 1, 1, 1))
		fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
		p.color_ramp = fade


## A flash of lightning: the whole scene goes white-blue for a breath, a bolt falls (outdoors) and thunder follows.
## strike: the storm's own blow in a fight (always loud); otherwise a far flash over the yard or a map.
func lightning(strike: bool) -> void:
	_flash_t = 0.5
	var base := _env.ambient_light_energy
	var col := _env.ambient_light_color
	_env.ambient_light_color = Color("c8d4ff")
	var tw := create_tween()
	tw.tween_property(_env, "ambient_light_energy", 2.6 if strike else 1.6, 0.05)
	tw.tween_property(_env, "ambient_light_energy", base * 1.3, 0.08)
	tw.tween_property(_env, "ambient_light_energy", 2.0 if strike else 1.1, 0.05)
	tw.tween_property(_env, "ambient_light_energy", base, 0.35)
	tw.tween_callback(func():
		_env.ambient_light_color = col
		_flash_t = 0.0)
	var outdoor := _view in ["yard", "valley", "town"] or _theme == 12
	if outdoor:
		var big := _view == "valley" or _view == "town"
		var at := Vector3(_rng.randf_range(-1, 1) * (14.0 if big else 6.0), 0, _rng.randf_range(-1, 1) * (12.0 if big else 4.0))
		var pts: Array[Vector3] = [at + Vector3(_rng.randf_range(-1.5, 1.5), 14.0, _rng.randf_range(-1.5, 1.5))]
		while pts[-1].y > 0.4:
			var last: Vector3 = pts[-1]
			var nxt := last.lerp(at, 0.22) + Vector3(_rng.randf_range(-0.6, 0.6), 0, _rng.randf_range(-0.6, 0.6))
			nxt.y = last.y - _rng.randf_range(1.4, 2.4)
			pts.append(Vector3(nxt.x, maxf(0.0, nxt.y), nxt.z))
		var m := _fxmat(Color("dfe6ff"), 6.0)
		for i in pts.size() - 1:
			var cy := CylinderMesh.new()
			cy.top_radius = 0.035
			cy.bottom_radius = 0.05
			cy.height = pts[i].distance_to(pts[i + 1])
			cy.radial_segments = 5
			var seg := MeshInstance3D.new()
			seg.mesh = cy
			seg.material_override = m
			_sky.add_child(seg)
			seg.global_transform = Transform3D(Basis(Quaternion(Vector3.UP, (pts[i] - pts[i + 1]).normalized())), (pts[i] + pts[i + 1]) / 2.0)
		var light := OmniLight3D.new()
		light.light_color = Color("c8d4ff")
		light.light_energy = 6.0
		light.omni_range = 9.0
		light.position = at + Vector3(0, 1.5, 0)
		_sky.add_child(light)
		var tw2 := light.create_tween()   # goes with the light: another place's weather may clear the sky meanwhile
		tw2.tween_property(m, "albedo_color:a", 0.0, 0.3).set_delay(0.12)
		tw2.parallel().tween_property(light, "light_energy", 0.0, 0.3).set_delay(0.12)
		tw2.tween_callback(func():
			for n in (_sky.get_children() if is_instance_valid(_sky) else []):
				if n is MeshInstance3D and n.material_override == m:
					n.queue_free()
			if is_instance_valid(light):
				light.queue_free())
		_ring_pulse(Vector3(at.x, 0.05, at.z), Color("c8d4ff"), 0.8, 0.35)
	Sound.play("thunder")


# ---------- A2: rooms dressed from the KayKit Dungeon and Halloween Bits packs (CC0, recoloured dark)
## A pack prop at a spot on the field, turned by yaw, scaled (the packs build at about 1.7x the field's size).
## Out in the place itself (and under a node marked "kin") one of the piece's kin may stand there instead.
func _kit(kit: String, pos: Vector3, yaw := 0.0, s := 0.55, parent: Node3D = null) -> Node3D:
	var n := KayKit.prop(KayKit.kin(kit, pos, _room) if parent == null or parent.has_meta("kin") else kit)
	if n == null:
		return null
	n.position = pos
	n.rotation.y = yaw
	n.scale = Vector3.ONE * s
	(parent if parent else _props_root).add_child(n)
	return n


## O4: the floor goes on past the fighting ground: under the walls at the back and left, and out into the dark at the
## front and right, where it breaks up. Each tile is [place, brightness, turn].
func _apron() -> Array:
	var r := RandomNumberGenerator.new()
	r.seed = 4040
	var out := []
	for x in range(-2, COLS + 4):
		for z in range(-1, ROWS + 3):
			if x >= 0 and x < COLS and z >= 0 and z < ROWS:
				continue
			var far := maxi(maxi(-x, x - COLS + 1), maxi(-z, z - ROWS + 1))
			var open_side := x >= COLS or z >= ROWS
			if open_side and r.randf() < [0.0, 0.0, 0.12, 0.35, 0.6][mini(far, 4)]:
				continue
			var p := Vector3((x - COLS / 2.0 + 0.5) * TILE, -0.125 + r.randf_range(-0.03, 0.03) - (0.04 * far if open_side else 0.0), (z - ROWS / 2.0 + 0.5) * TILE)
			out.append([p, (0.95 - 0.24 * far if open_side else 0.85) * r.randf_range(0.8, 1.1), r.randf_range(-0.03, 0.03) * far])
	for x in range(-4, COLS):   # and out where the room goes on: a part set back, and the way beyond a door
		for z in range(-4, ROWS):
			var at := Vector3((x - COLS / 2.0 + 0.5) * TILE, 0, (z - ROWS / 2.0 + 0.5) * TILE)
			if x < -2 and _plan.side >= 0 and absf(at.z - _bay_z(_plan.side)) < BAY / 2.0 + 0.3 or z < -1 and (_deep_at(at.x - 0.4) + _deep_at(at.x + 0.4) > 0.0 or _plan.door >= 0 and absf(at.x - _bay_x(_plan.door)) < BAY / 2.0 + 0.3):
				out.append([at + Vector3(0, -0.125 + r.randf_range(-0.03, 0.03), 0), 0.85 * r.randf_range(0.8, 1.1), 0.0])
	return out


## How this room is built. deep: which of the five bays of its back wall are set back (from the left; the last two never
## are, a boss's lair stands there); door: the bay the gate's own doorway stands in; side: the same in the left wall.
const PLANS := [
	{"deep": [], "door": 1, "side": -1},
	{"deep": [1, 2], "door": -1, "side": 2},
	{"deep": [0, 1, 2], "door": 2, "side": -1},
	{"deep": [], "door": -1, "side": 1},
	{"deep": [0, 1], "door": -1, "side": -1},
	{"deep": [1, 2], "door": 1, "side": -1},
]
const BAY := 2.48
const SET_BACK := 1.86
const WALL_Z := -4.95
const WALL_X := -6.95
const DOORS := {0: "drain_door", 1: "cry_door", 2: "barrow_door", 3: "cath_door", 4: "orch_door", 5: "pal_door", 6: "abb_door"}
## The walls that belong to one gate (dev/blender/night_walls.py); the others are built from BAYS.
const HOUSE := {
	0: ["drain_wall", "drain_wall_pipe", "drain_wall", "drain_wall_gnawed"],
	2: ["barrow_wall_corbel", "barrow_wall_cell", "barrow_wall_corbel"],
	3: ["cath_wall", "cath_wall_glass", "cath_wall_tomb", "cath_wall_glass", "cath_wall_curtain", "cath_wall_worn"],
	4: ["orch_wall", "orch_hedge", "orch_wall"],
	5: ["pal_wall", "pal_wall_hanging", "pal_wall_kings", "pal_wall_mirror", "pal_wall_burnt"],
	6: ["abb_wall_books", "abb_wall", "abb_wall_panes", "abb_wall_painted", "abb_wall_ink"],
}
## What stands in the part set back: [own model, scale], a different one from room to room.
const ALCOVE := {
	0: [["nest_eggs", 1.3], ["earth_root", 0.9], ["barrel_tipped", 0.9]],
	1: [["coffin_effigy", 0.62], ["grave_angel", 0.8], ["ossuary", 0.62]],
	2: [["barrow_cairn", 0.8], ["standing_stone_face", 1.0], ["ash_pyre", 1.4]],
	3: [["cath_reliquary", 0.8], ["cath_relic_heap", 0.8], ["cath_saint", 0.8]],
	4: [["stump_shrine", 1.0], ["calvary", 0.7], ["tree_offering", 0.7]],
	5: [["gold_heap", 1.2], ["gold_chest", 1.2], ["thr_drift", 0.8]],
	6: [["abb_desk_lit", 0.8], ["abb_faces", 0.75], ["shrine", 0.7]],
}
var _plan := {"deep": [], "door": -1, "side": -1}


## Every other room in the earth has walls: the Warren meets the city's drains, the Barrow and the Orchard old stone.
func _of_stone() -> bool:
	return _theme in [0, 2, 4] and posmod(_room, 2) == 1


static func _bay_x(j: int) -> float:
	return -6.0 + (j + 0.5) * BAY


static func _bay_z(j: int) -> float:
	return WALL_Z + (j + 0.5) * BAY


## How far the back wall is set back there.
func _deep_at(x: float) -> float:
	return SET_BACK if floori((x + 6.0) / BAY) in _plan.deep else 0.0


## Where the ways out of the room lead, and what stands in the part of it that is set back.
func _ways(gate: int, th: Array) -> void:
	var root := Node3D.new()
	root.set_meta("walls", true)
	_props_root.add_child(root)
	var plain: String = {0: "drain_wall", 1: "room_wall", 2: "barrow_wall_corbel"}.get(gate, HOUSE.get(gate, [""])[0])
	var s := 0.62
	if _plan.door >= 0:
		var at := Vector3(_bay_x(_plan.door), 0, WALL_Z - _deep_at(_bay_x(_plan.door)))
		_own(DOORS[gate], at, 0.0, s, root)
		for k in [-1.0, 1.0]:
			_own(plain, at + Vector3(k * (BAY / 2.0 + 0.12), 0, -BAY / 2.0 - 0.2), -k * PI / 2.0, s, root).scale.y = s * 0.8   # lower than the arch
	if _plan.side >= 0:
		var at := Vector3(WALL_X, 0, _bay_z(_plan.side))
		_own(DOORS[gate], at, PI / 2.0, s, root)
		_own(plain, at + Vector3(-BAY / 2.0 - 0.2, 0, -BAY / 2.0 - 0.12), 0.0, s, root).scale.y = s * 0.8
	_wall_look(root, th)
	if _plan.deep.is_empty():
		return
	var from: float = -6.0 + _plan.deep[0] * BAY
	var to: float = -6.0 + (_plan.deep[-1] + 1) * BAY
	if gate in HOUSE and gate in [0, 4] and not _of_stone():   # the earth, or the fence, goes round the corner too
		for x in ([to] if _plan.deep[0] == 0 else [from, to]):
			var yaw := PI / 2.0 if x == from else -PI / 2.0
			_own("earth_bank" if gate == 0 else "spear_fence", Vector3(x + (-0.35 if x == from else 0.35), 0, -4.9), yaw, 0.95)
			if gate == 0:
				_own("earth_burrow", Vector3(x + (-0.35 if x == from else 0.35), 0, -5.9), yaw, 1.0)
	var free: Array = _plan.deep.filter(func(j): return j != _plan.door)
	var mid := 0.0
	for j in free:
		mid += _bay_x(j) / free.size()
	var it: Array = ALCOVE[gate][posmod(floori(_room / float(PLANS.size())) + _room, ALCOVE[gate].size())]
	var spot := Vector3(mid, 0, WALL_Z - 0.55)
	_own(it[0], spot, 0.0, it[1]).set_meta("alcove", true)
	_light(spot + Vector3(0.9, 1.5, 0.6), th[3], 4.5)


## Nothing taller than a skull stands in a doorway, nor before what the part set back was built for.
func _clear_ways() -> void:
	var stay := (_flames + _bobbers + _critters).map(func(f): return f[0])
	for n in _props_root.get_children():
		if not (n is Node3D) or n is Light3D or n is CPUParticles3D or n.has_meta("walls") or n.has_meta("alcove") or n in stay or n.is_queued_for_deletion():
			continue
		var box := _bounds(n)
		if box.end.y < 0.25 or box.position.y > 3.0:
			continue
		for at in ([_bay_x(_plan.door)] if _plan.door >= 0 else []):
			if box.position.z < -3.7 and box.end.x > at - 0.75 and box.position.x < at + 0.75:
				n.queue_free()
		if _plan.side >= 0 and box.position.x < -5.7 and box.end.z > _bay_z(_plan.side) - 0.75 and box.position.z < _bay_z(_plan.side) + 0.75:
			n.queue_free()


static func _bounds(n: Node3D) -> AABB:
	var out := AABB(n.global_position, Vector3.ZERO)
	for m in [n] + n.find_children("*", "MeshInstance3D", true, false):
		if m is MeshInstance3D and m.mesh:
			out = out.merge(m.global_transform * m.get_aabb())
	return out


## What each place is paved with: [model, share]. The rest are flagstones (FLOOR_PLAIN).
const FLOOR_PLAIN := [["flags", 34], ["flags_b", 24], ["flags_c", 18], ["flags_split", 9], ["flags_gone", 7], ["flags_carved", 3], ["flags_drain", 3]]
const FLOORS := {
	0: [["dirt", 48], ["dirt_rutted", 14], ["dirt_roots", 12], ["dirt_stony", 18], ["dirt_bones", 4], ["flags_split", 2], ["flags_gone", 2]],
	1: [["flags", 26], ["flags_b", 24], ["flags_c", 18], ["flags_split", 10], ["flags_gone", 8], ["flags_grave", 8], ["flags_drain", 5]],
	2: [["dirt", 46], ["dirt_stony", 30], ["dirt_bones", 14], ["flags_split", 4], ["flags_gone", 4], ["flags_grave", 2]],
	3: [["tiles", 52], ["tiles_worn", 18], ["tiles_rose", 6], ["flags_grave", 10], ["flags_b", 14]],
	4: [["dirt", 48], ["dirt_rutted", 16], ["dirt_roots", 18], ["dirt_stony", 14], ["flags_gone", 4]],
	5: [["slab", 58], ["slab_cracked", 22], ["flags_carved", 6], ["flags_c", 14]],
	6: [["boards", 60], ["boards_broken", 22], ["flags_b", 12], ["flags_grave", 6]],
}


## The floor from our paving, each tile on its spot, its brightness taken from the plain floor's colours. Returns false
## when a model is missing.
func _kit_floor(mm: MultiMesh, th: Array) -> bool:
	var kinds: Array = FLOORS.get(_theme, FLOOR_PLAIN)
	var meshes := []
	for k in kinds:
		var m := KayKit.prop_mesh("own/" + str(k[0]))
		if m == null:
			return false
		meshes.append(m)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.8, 0.77, 0.72).lerp(th[0].lightened(0.35), 0.5)
	if _theme in [0, 2, 4]:   # bare earth drinks the light: lift it, or it reads as a hole
		mat.albedo_color = Color(mat.albedo_color * 1.7, 1.0)
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 0.95
	var groups := kinds.map(func(_k): return [])
	var whole := 0
	for k in kinds:
		whole += int(k[1])
	for i in mm.instance_count:
		var r := _rng.randi() % whole
		var g := 0
		while r >= int(kinds[g][1]):
			r -= int(kinds[g][1])
			g += 1
		groups[g].append(i)
	for g in kinds.size():
		if groups[g].is_empty():
			continue
		var m2 := MultiMesh.new()
		m2.transform_format = MultiMesh.TRANSFORM_3D
		m2.use_colors = true
		m2.mesh = meshes[g]
		m2.instance_count = groups[g].size()
		for j in groups[g].size():
			var i: int = groups[g][j]
			var t := mm.get_instance_transform(i)
			t.basis = t.basis.scaled(Vector3(0.5, 0.8, 0.5)).rotated(Vector3.UP, PI / 2.0 * (i % 4))
			t.origin.y += 0.08
			m2.set_instance_transform(j, t)
			var c := mm.get_instance_color(i)
			if _theme in [0, 2, 4]:   # flags may differ stone by stone, but earth lies in one piece
				c = c.lerp(mm.get_instance_color(0), 0.75)
			m2.set_instance_color(j, c)
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = m2
		mmi.material_override = mat
		_floor_root.add_child(mmi)
	return true


## The bays a built place's walls are made of (own/room_wall_...; "" is the plain one). No two alike side by side.
const BAYS := {
	1: ["", "tombs", "chains", "skulls", "niche", "cracked", "window", "blocked", "cell", "buttress", "fallen"],
	3: ["", "tracery", "saint", "window", "niche", "buttress", "tracery", "cracked", "window"],
	5: ["", "pilasters", "arms", "window", "skulls", "pilasters", "niche", "arms", "cracked"],
	6: ["", "scrolls", "saint", "blocked", "window", "tracery", "scrolls", "niche", "cracked"],
	10: ["", "chains", "cell", "skulls", "fallen", "cracked", "arms", "tombs", "cell"],
}
const BAYS_ANY := ["", "niche", "cracked", "window", "fallen", "tombs", "buttress", "saint", "blocked", "cell"]
## Pillars come in pairs of kinds; a room keeps to one pair.
const PIERS := [["pier", "pier_bound"], ["pier_round", "pier_skulls"], ["pier_twisted", "pier_saint"]]


## The room's pillars, in turn.
func _pier(j: int) -> String:
	return str(PIERS[posmod(_room, PIERS.size())][j % 2])


## One look for every wall piece, so their copies are drawn together.
func _wall_look(root: Node3D, th: Array) -> void:
	var wm := StandardMaterial3D.new()
	wm.vertex_color_use_as_albedo = true
	wm.albedo_color = Color(1, 1, 1).lerp(th[0].lightened(0.4), 0.35)
	wm.roughness = 0.95
	for n in root.find_children("*", "MeshInstance3D", true, false):
		n.set_surface_override_material(0, wm)   # the second surface is what glows: glass and flames


## Built rooms get stone walls behind the far edges, a different run of bays in every room, with pillars between them; the
## tower and the abbey higher. The room's own furniture stands in front.
func _kit_walls(gate: int, th: Array) -> void:
	var s := 0.62
	var r := RandomNumberGenerator.new()
	r.seed = 5200 + gate + 977 * _room
	var bays: Array = HOUSE[gate].duplicate() if gate in HOUSE else (BAYS.get(gate, BAYS_ANY) as Array).map(func(b): return "room_wall" + ("" if b == "" else "_" + str(b)))
	for i in range(bays.size() - 1, 0, -1):   # shuffled by the room's own dice
		var j := r.randi_range(0, i)
		var b = bays[i]
		bays[i] = bays[j]
		bays[j] = b
	for i in range(1, bays.size() - 1):
		if bays[i] == bays[i - 1]:
			var b2 = bays[i]
			bays[i] = bays[i + 1]
			bays[i + 1] = b2
	if gate == 5:   # nothing may stand out of the wall behind the throne
		bays[bays.find("pal_wall")] = bays[3]
		bays[3] = "pal_wall"
	var wall_root := Node3D.new()
	wall_root.set_meta("walls", true)
	_props_root.add_child(wall_root)
	var high: float = s * [1.0, 1.18, 0.9, 1.1][r.randi() % 4]   # one room lower, one higher
	var bay := func(j: int, at: Vector3, yaw: float, wide := 1.0) -> void:
		_own(bays[j % bays.size()], at, yaw, s, wall_root).scale = Vector3(s * wide, high, s)
	for j in 5:   # along the back edge
		if j != _plan.door:
			bay.call(j, Vector3(_bay_x(j), 0, WALL_Z - _deep_at(_bay_x(j))), 0.0)
	if not _plan.deep.is_empty():   # the two short walls of the part set back
		var from: float = -6.0 + _plan.deep[0] * BAY
		var to: float = -6.0 + (_plan.deep[-1] + 1) * BAY
		var z := WALL_Z - SET_BACK / 2.0
		bay.call(6, Vector3(WALL_X if _plan.deep[0] == 0 else from - 0.31, 0, z), PI / 2.0, SET_BACK / BAY)
		bay.call(7, Vector3(to + 0.31, 0, z), -PI / 2.0, SET_BACK / BAY)
	for j in 4:   # along the left edge (the Warren's and the Barrow's is earth)
		if _bay_z(j) > 4.4 or gate in [0, 2]:
			break
		if j != _plan.side:
			bay.call(j + 5, Vector3(WALL_X, 0, _bay_z(j)), PI / 2.0)
	if not gate in [0, 2, 4]:
		_kit("own/" + _pier(0), Vector3(WALL_X, 0, WALL_Z - (SET_BACK if 0 in _plan.deep else 0.0)), 0.0, s * 0.8, wall_root)
		for j in 4:
			var x := -6.0 + (j + 1) * BAY
			var edge := _deep_at(x - 0.1) != _deep_at(x + 0.1)
			if edge or not gate in HOUSE:   # the gates' own walls have their posts in them
				_kit("own/" + _pier(j + 1), Vector3(x, 0, WALL_Z - minf(_deep_at(x - 0.1), _deep_at(x + 0.1))), 0.0, s * 0.5, wall_root)
	_wall_look(wall_root, th)
	if gate == 4:   # too low for torches
		return
	for at in [Vector3(-3.7, 1.55, -4.6 - _deep_at(-3.7)), Vector3(3.7, 1.55, -4.6)]:   # torches on the wall
		_kit("torch_mounted", at, 0.0, 0.7)
		_light(at + Vector3(0, 0.4, 0.4), th[3], 5.0)


# ---------- Q1: set dressing round the edges
## A piece by its old Quaternius name ("q:" in KayKit.OWN_OF), at that pack's scale.
func _qp(kit: String, pos: Vector3, yaw := 0.0, s := 0.55, parent: Node3D = null) -> Node3D:
	return _kit("q:" + kit, pos, yaw, s, parent)


## Things along the back wall (z), the left wall (x) and low clutter at the open edges, by place.
func _q_dress(gate: int, th: Array) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 7700 + gate + 613 * _room
	var _back := -4.62
	var _left := -6.62
	var lib := ["Bookcase_2", "Shelf_Arch", "Shelf_Small_Bottles", "Cabinet"]
	var store := ["Barrel", "Crate_Wooden", "Crate_Metal", "Barrel_Holder", "Chest_Wood"]
	var low := ["Book_Stack_1", "Book_Stack_2", "BookGroup_Small_2", "Scroll_1", "Potion_1", "Potion_2", "Coin_Pile", "Vase_Rubble_Medium", "Bucket_Wooden_1", "Pot_1"]
	var green := ["Grass_Wispy_Short", "Grass_Common_Short", "Fern_1", "Mushroom_Common", "Clover_1", "Plant_1"]
	var stones := ["Pebble_Round_1", "Pebble_Round_3", "Pebble_Square_2", "Pebble_Square_4"]
	match gate:
		-1:   # the yard: the necromancer's camp kit by the fire, weeds round the graves, old trees behind the fence
			_qp("Cauldron", _g(-0.2, -1.55), 0.6, 0.5)
			_qp("BookStand", _g(-1.0, 1.35), -0.8, 0.5)
			_qp("Chest_Wood", _g(-2.3, -0.6), 0.9, 0.45)
			_qp("Crate_Wooden", _g(-2.5, 0.5), 0.3, 0.4)
			_qp("Book_Stack_1", _g(-0.95, 1.65), 0.4, 0.6)
			_qp("Scroll_1", _g(-0.7, 1.1), 1.2, 0.7)
			_qp("Rope_1", _g(-2.2, 1.1), 0.0, 0.6)
			_qp("CandleStick_Stand", _g(-2.7, -1.5), 0.0, 0.5)   # a reading light by the stores
			_light(_g(-2.7, -1.5) + Vector3(0, 0.75, 0), th[3], 3.0)
			for i in 26:
				var a := r.randf() * TAU
				var d := r.randf_range(3.6, 7.5)
				_qp(green[r.randi() % green.size()], Vector3(cos(a) * d, 0, sin(a) * d), r.randf() * TAU, r.randf_range(0.4, 0.7))
			for i in 10:
				_qp(stones[r.randi() % stones.size()], Vector3(r.randf_range(-7, 7), 0, r.randf_range(-6, 6)), r.randf() * TAU, r.randf_range(0.4, 0.8))
			_kh("own/tree_dead", _g(8.6, -4.2), 0.4, 3.9)
			_kh("own/tree_yew", _g(8.2, 4.8), 2.0, 3.4)
			_kh("own/tree_bare", _g(4.5, -6.8), 1.1, 3.0)
		0, 2, 4:   # earth: the warren's tunnels, the barrow's mound, the orchard's rows
			for i in 26:
				var p := _edge("back", r.randf(), r.randf_range(-0.4, 0.25)) if i % 2 == 0 else _edge("left", r.randf(), r.randf_range(-0.4, 0.25))
				_qp(green[r.randi() % green.size()] if gate != 2 else stones[r.randi() % stones.size()], p, r.randf() * TAU, r.randf_range(0.6, 0.95) if gate != 2 else 0.9)
			for i in 8:
				var p2 := _edge("front" if i % 2 == 0 else "right", r.randf(), r.randf_range(-0.6, -0.1))
				_qp(stones[r.randi() % stones.size()], p2, r.randf() * TAU, r.randf_range(0.5, 0.9))
			if gate == 0:
				_qp("Barrel", _edge("back", 0.08, -0.45), 0.3, 0.5)
				_qp("Crate_Wooden", _edge("left", 0.15, -0.4), 0.2, 0.5)
				_qp("Cage_Small", _edge("left", 0.55, -0.45), 0.8, 0.5)
				_qp("Bucket_Wooden_1", _edge("back", 0.3, -0.2), 0.0, 0.6)
			elif gate == 2:
				_kh("own/crag", _edge("back", 0.05, -0.9), 0.4, 0.9)
				_kh("own/crag", _edge("left", 0.55, -0.7), 1.4, 0.8)
				_qp("Chest_Wood", _edge("back", 0.62, -0.45), 0.1, 0.5)
				_qp("Coin_Pile", _edge("back", 0.66, 0.15), 0.4, 0.9)
			else:
				_kh("own/tree_twisted", _edge("back", 0.12, -1.3), 0.3, 2.6)
				_kh("own/tree_twisted_b", _edge("left", 0.75, -1.4), 1.9, 2.5)
				_kh("own/fungus", _edge("left", 0.3, -0.1), 0.0, 0.4)
		1, 3, 5, 6, 7, 8, 9:   # stone rooms: shelves and stores against the walls, the room's own pieces, clutter
			var spots_b := [0.04, 0.24, 0.42, 0.58, 0.76, 0.96]
			var spots_l := [0.12, 0.38, 0.62, 0.9]
			var pick_b: Array
			var pick_l: Array
			match gate:
				1: pick_b = ["Barrel_Holder", "Chain_Coil", "Crate_Metal", "Cage_Small", "Barrel", "Chain_Coil"]; pick_l = ["Barrel", "Crate_Wooden", "Chest_Wood", "Barrel"]
				3: pick_b = ["CandleStick_Stand", "Bookcase_2", "Banner_1", "Banner_2", "Bookcase_2", "CandleStick_Stand"]; pick_l = ["BookStand", "Shelf_Arch", "Chair_1", "CandleStick_Stand"]
				5: pick_b = ["WeaponStand", "Banner_2", "Chest_Wood", "Coin_Pile", "Banner_1", "WeaponStand"]; pick_l = ["Dummy", "Crate_Metal", "Chest_Wood", "Barrel"]
				6: pick_b = ["Bookcase_2", "Shelf_Small_Bottles", "Bookcase_2", "Cabinet", "Shelf_Arch", "Bookcase_2"]; pick_l = ["Table_Large", "BookStand", "Cauldron", "Bookcase_2"]
				_: pick_b = [lib[0], store[0], lib[1], store[1], lib[2], store[2]]; pick_l = [store[3], lib[3], store[4], "Cauldron"]
			var from := r.randi() % pick_b.size()   # the row starts at another piece in every room
			pick_b = pick_b.slice(from) + pick_b.slice(0, from)
			from = r.randi() % pick_l.size()
			pick_l = pick_l.slice(from) + pick_l.slice(0, from)
			for i in spots_b.size():
				var it: String = pick_b[i]
				var wallish := it in lib or it.begins_with("Banner") or it == "WeaponStand" or it == "Bookcase_2"
				var p := _edge("back", spots_b[i], -0.3 if wallish else -0.05)
				if it.begins_with("Banner"):
					p.y = 2.4
				_qp(it, p, 0.0 if wallish else r.randf_range(-0.6, 0.6), 0.55)
			for i in spots_l.size():
				var it2: String = pick_l[i]
				var wall2 := it2 in lib or it2 == "Bookcase_2"
				_qp(it2, _edge("left", spots_l[i], -0.3 if wall2 else -0.05), PI / 2.0 if wall2 or it2 == "Table_Large" else r.randf() * TAU, 0.5 if it2 == "Table_Large" else 0.55)
			if gate == 3 or gate == 6:
				_qp("Chandelier", Vector3(-1.5, 4.6, -1.0), 0.0, 0.6)
				_light(Vector3(-1.5, 3.4, -1.0), th[3], 4.0)
			for i in 10:
				var e: String = ["front", "right", "back", "left"][i % 4]
				_qp(low[r.randi() % low.size()], _edge(e, r.randf(), 0.05 if e in ["back", "left"] else -0.15), r.randf() * TAU, 0.6)
		12:   # a siege: your own walls; stores and weapons by them
			for i in 6:
				_qp(store[i % store.size()], _edge("back", 0.1 + i * 0.16, -0.1), r.randf() * TAU, 0.5)
			_qp("WeaponStand", _edge("left", 0.3, -0.3), PI / 2.0, 0.55)
			_qp("WeaponStand", _edge("left", 0.7, -0.3), PI / 2.0, 0.55)


# ---------- A9: richer low-poly scenes (Kenney's Graveyard Kit and more Halloween Bits round the edges) and a few
# creatures about. Placement has its own fixed seed, never the rules' dice.
static var _tall := {}   # prop -> its height as built
var _critters: Array = []   # [node, kind, phase, a, b, last position, its AnimationPlayer (rats)]

## A pack prop (KayKit name, or "kn/" + a Kenney name) scaled to stand h tall.
func _kh(kit: String, pos: Vector3, yaw: float, h: float, parent: Node3D = null) -> Node3D:
	var n := _kit(kit, pos, yaw, 1.0, parent)
	if n == null:
		return null
	if not _tall.has(kit):   # of the piece asked for: its kin are drawn to the same scale
		_tall[kit] = maxf(0.02, KayKit.tall(kit))
	n.scale = Vector3.ONE * (h / float(_tall[kit]))
	return n


## Heights of the clutter pieces, so a skull and a coffin come out the right size side by side.
const A9_H := {"skull": 0.2, "bone_A": 0.07, "bone_B": 0.07, "bone_C": 0.08, "ribcage": 0.24, "kn/debris-wood": 0.07,
	"kn/rocks": 0.28, "kn/rocks-tall": 0.45, "kn/trunk": 0.26, "kn/coffin-old": 0.2, "kn/urn": 0.36, "kn/candle-multiple": 0.13,
	"kn/debris": 0.1, "candle_thin": 0.42, "skull_candle": 0.3, "kn/gravestone-broken": 0.3, "sword_shield_broken": 0.3,
	"rubble_half": 0.45, "kn/detail-chalice": 0.16, "kn/bench-damaged": 0.38, "kn/shovel-dirt": 0.42,
	"candle_triple": 0.36, "kn/cross-wood": 0.7, "kn/gravestone-round": 0.5, "kn/pillar-obelisk": 1.2, "kn/altar-stone": 0.45}
const A9_ROOM := {
	0: ["skull", "bone_A", "bone_B", "bone_C", "ribcage", "kn/debris-wood", "kn/rocks", "kn/trunk", "bone_C", "skull"],
	1: ["kn/coffin-old", "kn/urn", "kn/candle-multiple", "skull", "ribcage", "bone_A", "kn/debris", "candle_thin", "skull_candle", "bone_C"],
	2: ["kn/rocks", "kn/gravestone-broken", "kn/urn", "bone_B", "sword_shield_broken", "kn/debris", "skull", "kn/cross-wood", "ribcage"],
	3: ["candle_thin", "kn/candle-multiple", "kn/urn", "kn/detail-chalice", "kn/bench-damaged", "kn/debris", "skull_candle", "kn/altar-stone"],
	4: ["kn/trunk", "kn/debris-wood", "kn/rocks-tall", "bone_A", "skull", "kn/shovel-dirt", "kn/rocks", "bone_C"],
	5: ["sword_shield_broken", "skull", "kn/debris", "kn/urn", "kn/detail-chalice", "candle_triple", "ribcage", "bone_B"],
	6: ["candle_thin", "kn/urn", "kn/debris", "kn/candle-multiple", "skull_candle", "bone_B", "kn/detail-chalice"],
	10: ["skull", "ribcage", "kn/debris", "bone_A", "bone_C"],
	12: ["kn/debris", "kn/debris-wood", "sword_shield_broken", "kn/trunk", "kn/debris"],
}

## Bigger things, two to a room, low enough for the open edges: [own model, scale].
const FEATURES := {
	0: [["sitting_dead", 0.8], ["log_hollow", 0.4], ["skulls", 0.5], ["nest_eggs", 0.9], ["sacks", 0.7], ["drowned_stump", 0.45]],
	1: [["drowned_fallen", 0.6], ["sitting_dead", 0.8], ["coffin_burst", 0.4], ["skulls", 0.5], ["coffin_effigy", 0.4], ["jars", 0.8]],
	2: [["sitting_dead", 0.8], ["grave_soldier", 0.45], ["skulls", 0.5], ["ash_pyre", 1.0], ["grave_ledger", 0.5]],
	3: [["grave_table", 0.5], ["sitting_dead", 0.8], ["candles_slab", 0.7], ["pier_broken", 0.32], ["bench_carved", 0.5], ["urn_draped", 0.4]],
	4: [["log_hollow", 0.45], ["skulls", 0.5], ["sitting_dead", 0.8], ["thorn_creeping", 0.8], ["stump_axe", 1.1]],
	5: [["gold_urn", 0.8], ["gold_chest", 0.8], ["sitting_dead", 0.8], ["coffer", 0.7], ["pier_broken", 0.32], ["skulls", 0.5]],
	6: [["jars", 0.8], ["jar_hound", 0.8], ["skulls", 0.5], ["candles_slab", 0.7], ["sitting_dead", 0.8], ["crate_long", 0.6]],
	10: [["sitting_dead", 0.8], ["skulls", 0.6], ["ash_pyre", 1.0], ["pier_broken", 0.32]],
	12: [["barricade_sacks", 0.8], ["sitting_dead", 0.8], ["sacks", 0.8], ["casks_small", 0.5]],
}


func _a9_dress(gate: int, th: Array) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 9100 + gate + 613 * _room
	if gate == -1:
		_a9_yard(r, th)
		return
	var kinds: Array = A9_ROOM.get(gate, [])
	if kinds.is_empty():
		return
	# along the back and left walls, and low pieces in the near corners: the field where the fighters stand stays bare
	for i in 24:
		var k: String = kinds[r.randi() % kinds.size()]
		var p: Vector3
		match i % 4:
			0: p = _edge("back", r.randf(), r.randf_range(-0.15, 0.45))
			1: p = _edge("left", r.randf(), r.randf_range(-0.1, 0.35))
			2: p = _edge("right", r.randf(), r.randf_range(-0.4, 0.1))
			_:
				if A9_H[k] > 0.3:
					continue
				var corner := r.randi() % 3
				p = Vector3(r.randf_range(-6.2, -4.2), 0, r.randf_range(3.5, 4.3)) if corner == 0 else (Vector3(r.randf_range(5.9, 6.4), 0, r.randf_range(-4.0, 3.8)) if corner == 1 else Vector3(r.randf_range(4.2, 6.2), 0, r.randf_range(3.5, 4.3)))
		var n := _kh(k, p, r.randf() * TAU, A9_H[k] * r.randf_range(0.85, 1.15))
		if n and (k.begins_with("bone") or k == "ribcage" or k == "skull"):
			n.rotation.z = r.randf_range(-0.3, 0.3)
	var big: Array = FEATURES.get(gate, [])
	if not big.is_empty():
		var first := r.randi() % big.size()
		for j in 2:
			var f: Array = big[(first + j * (1 + r.randi() % (big.size() - 1))) % big.size()]
			_own(f[0], _edge("right", r.randf_range(0.05, 0.3) if j == 0 else r.randf_range(0.6, 0.9), -0.25), -PI / 4.0 + r.randf_range(-0.7, 0.7) if j == 0 else r.randf_range(-0.4, 0.8), f[1])
	if gate in [1, 3, 6]:   # two candle-lit corners
		for at in [_edge("back", 0.03, 0.2), _edge("left", 0.95, 0.15)]:
			_kh("kn/candle-multiple", at, r.randf() * TAU, 0.14)
			_kh("candle_thin", at + Vector3(0.2, 0, -0.1), 0.0, 0.5)
			_light(at + Vector3(0.1, 0.45, 0.1), th[3], 2.6)
	if gate in [0, 1]:   # rats along the walls
		_rat(_edge("back", 0.1, 0.35), _edge("back", 0.55, 0.3), 0.0)
		_rat(_edge("left", 0.2, 0.25), _edge("left", 0.85, 0.3), 2.1)


## The yard: Kenney's crypts behind the fence, obelisks and a gate, lamp posts, urns, more kinds of grave, bones,
## stones; the fire's circle and the rings where your dead stand stay clear.
func _a9_yard(r: RandomNumberGenerator, th: Array) -> void:
	var face := 45.0 * PI / 180.0
	# dark earth round the paved yard, so the tombs, graves and trees past its edge stand on ground, not in the air
	_box(Vector3(24, 0.4, 24), Vector3(0, -0.22, 0), _rock_mat(Color("221d18")))
	_kh("kn/crypt-large", _g(8.6, -2.9), face + 0.12, 2.3)
	_kh("kn/crypt-large", _g(8.4, 3.4), face - 0.1, 2.1)
	_kh("kn/crypt", _g(7.6, -5.2), face - 0.3, 0.8)
	for side in [-1.0, 1.0]:
		_kh("kn/pillar-obelisk", _g(7.2, side * 0.9), face, 1.5)
		_kh("kn/urn", _g(5.6, side * 0.55), face, 0.38)
		_kh("kn/lightpost-single", _g(6.9, side * 4.5), face, 1.45)
		_light(_g(6.9, side * 4.5) + Vector3(0, 1.4, 0.3), th[3], 3.2)
		_kh("kn/candle-multiple", _g(5.25, side * 0.35), face, 0.13)
	# more kinds of grave between the old rows, a few with an urn or a candle
	var stones := ["kn/gravestone-round", "kn/gravestone-cross", "kn/gravestone-bevel", "kn/gravestone-decorative", "kn/gravestone-wide", "kn/gravestone-roof", "kn/cross", "kn/gravestone-broken"]
	for j in 10:
		var side := -1.0 if j % 2 == 0 else 1.0
		var at := _g(r.randf_range(3.6, 6.2), side * r.randf_range(3.2, 4.0))
		var stone_k: String = stones[r.randi() % stones.size()]
		var gs := _kh(stone_k, at, face + r.randf_range(-0.25, 0.25), r.randf_range(0.5, 0.75) * (0.55 if stone_k.ends_with("broken") else 1.0))
		if gs:
			gs.rotation.z = r.randf_range(-0.07, 0.07)
		if j % 4 == 1:
			_kh("kn/urn" if j % 8 == 1 else "kn/candle-multiple", at + _g(-0.2, 0.3), 0.0, 0.3 if j % 8 == 1 else 0.12)
	# bones, skulls and stones in the dark at the yard's edges
	var bits := ["skull", "bone_A", "bone_B", "bone_C", "ribcage", "kn/rocks", "kn/debris", "kn/rocks-tall"]
	var n := 0
	for j in 120:
		if n >= 18:
			break
		var at := Vector3(r.randf_range(-5.8, 5.8), 0, r.randf_range(-3.8, 3.8))   # on the yard's ground only
		var back := -0.7071 * (at.x + at.z)
		var right := 0.7071 * (at.x - at.z)
		var d := Vector2(at.x, at.z).length()
		if d < 3.9 or (back > 2.5 and absf(right) < 4.6) or (back < -0.3 and d < 4.6):
			continue   # the fire, the rings, the graves and the camp kit
		var k: String = bits[r.randi() % bits.size()]
		var bn := _kh(k, at, r.randf() * TAU, A9_H[k] * r.randf_range(0.9, 1.3))
		if bn and not k.begins_with("kn/"):
			bn.rotation.z = r.randf_range(-0.3, 0.3)
		n += 1
	_kh("tree_dead_large_decorated", _g(6.2, -6.4), face + 0.6, 3.4)
	_kh("kn/trunk-long", _g(4.3, 6.2), 0.7, 1.1)
	_kh("kn/shovel-dirt", _g(-2.0, -2.25), face, 0.45)
	# bats wheeling over the graves and the tomb (seen at medium and high only)
	for j in 3:
		_bat(_g(5.2 + j * 0.8, -1.5 + j * 1.6), 1.6 + j * 0.5, 2.4 + j * 0.35, j * 2.1)


## A small dark bat flying circles round c (radius rr, height h).
func _bat(c: Vector3, rr: float, h: float, ph: float) -> void:
	var n := KayKit.character("bat")
	if n == null:
		return
	var m := StandardMaterial3D.new()
	m.albedo_color = Color("1b1715")
	m.roughness = 1.0
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		mi.material_override = m
	n.scale = Vector3.ONE * 0.4
	n.set_meta("live", true)
	_props_root.add_child(n)
	var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
	if ap:
		ap.get_animation("idle").loop_mode = Animation.LOOP_LINEAR
		ap.play("idle")
		ap.seek(ph, true)
	_critters.append([n, "bat", ph, c, Vector3(rr, h, 0.75), c, null])


## A rat running to and fro between a and b, stopping now and then.
func _rat(a: Vector3, b: Vector3, ph: float) -> void:
	var n := KayKit.character("rat")
	if n == null:
		return
	n.scale = Vector3.ONE * 0.26
	n.set_meta("live", true)
	_props_root.add_child(n)
	var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
	if ap:
		ap.get_animation("walk").loop_mode = Animation.LOOP_LINEAR
		ap.play("walk")
	_critters.append([n, "rat", ph, a, b, a, ap])


func _critters_step() -> void:
	var on := _rich()
	for i in range(_critters.size() - 1, -1, -1):
		var c: Array = _critters[i]
		if not is_instance_valid(c[0]) or c[0].is_queued_for_deletion():
			_critters.remove_at(i)
			continue
		var n: Node3D = c[0]
		n.visible = on
		if not on:
			continue
		var t: float = _t + c[2]
		var p: Vector3
		if c[1] == "bat":
			var k: Vector3 = c[4]
			var a := t * 0.9
			p = c[3] + Vector3(cos(a) * k.x, k.y + 0.25 * sin(t * 1.9), sin(a) * k.x * k.z)
		else:
			var u := fmod(t * 0.22, 2.0)   # out, a rest, back, a rest
			var f := smoothstep(0.0, 0.8, u) if u < 1.0 else 1.0 - smoothstep(1.0, 1.8, u)
			p = (c[3] as Vector3).lerp(c[4], f)
		var mv: Vector3 = p - c[5]
		if mv.length() > 0.001:
			n.rotation.y = atan2(mv.x, mv.z)
		var ap: AnimationPlayer = c[6]
		if ap:
			ap.speed_scale = 1.8 if mv.length() > 0.002 else 0.0
		n.position = p
		c[5] = p


# ---------- R111: the boss's lair
## A boss room is not just another room: the boss stands on a ring of runes before a set piece of its own (a bone heap,
## a drowned gate, a forge-altar, a high altar, a grafting tree, a throne, an ink well), between two tall fires in its
## colour, under a shaft of light. On its entrance the fires catch one by one and the ring wakes; in its second phase
## the room turns red and the ground cracks round it; when it falls the fires die and the ring goes dark.
## gate -> [the runes' colour, the fires' colour]
const LAIR_COL := {
	0: [Color("b8c25a"), Color("d9a050")], 1: [Color("6fd0c8"), Color("8fd8e0")], 2: [Color("ff6a2a"), Color("ff7a30")],
	3: [Color("ffd890"), Color("ffe0a0")], 4: [Color("9fbf5a"), Color("e08a40")], 5: [Color("ffcf70"), Color("ffcf70")],
	6: [Color("b0ff90"), Color("b0ff90")], 10: [Color("ff5a20"), Color("ff5a20")], 11: [Color("9fe8c8"), Color("9fe8c8")],
	12: [Color("ff9040"), Color("ffb060")],
}
const PHASE_COL := Color("ff3a1a")
var _lair: Node3D
var _lair_key := ""   # the boss the lair was built for
var _lair_runes: MeshInstance3D
var _lair_rune_mat: StandardMaterial3D
var _lair_fires: Array = []   # [flame node, its light, the light's full energy]
var _lair_spot: SpotLight3D
var _lair_state := ""   # "" (not lit yet), lit, wrath (second phase), dead
var _lair_col := Color()
var _aura: Node3D
var intro_key := ""   # main: the boss whose entrance is still to come (it waits unseen, the lair unlit)
var intro_on := false
var _skip := false


## Called from sync: the room's living or fallen boss gets its lair; a room without one loses it.
## The army's banner, when one is worn among the cosmetics: a standard planted behind your side in every fight, its
## cloth painted from the rules' own drawing.
var _banner: Node3D
var _banner_svg := ""

func _sync_banner(svg: String) -> void:
	if svg == _banner_svg:
		return
	_banner_svg = svg
	if _banner:
		_banner.queue_free()
		_banner = null
	if svg == "":
		return
	_banner = Node3D.new()
	_banner.position = BANNER_AT
	add_child(_banner)
	var wood := _rock_mat(Color("2e2318"))
	_mesh(_cyl(0.035, 0.05, 2.9), wood, Vector3(0, 1.45, 0), Vector3.ZERO, _banner)
	_mesh(_cyl(0.03, 0.03, 1.0), wood, Vector3(0, 2.72, 0.05), Vector3(0, 0, PI / 2.0), _banner)
	_mesh(_cyl(0.0, 0.07, 0.24), _rock_mat(Color("8a7440")), Vector3(0, 3.0, 0), Vector3.ZERO, _banner)
	var cloth := StandardMaterial3D.new()
	cloth.albedo_texture = Pics.texture(svg.replace("<svg ", "<svg xmlns=\"http://www.w3.org/2000/svg\" height=\"72\" "), 384)
	cloth.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	cloth.cull_mode = BaseMaterial3D.CULL_DISABLED
	cloth.roughness = 1.0
	var q := QuadMesh.new()
	q.size = Vector2(0.95, 1.71)
	_mesh(q, cloth, Vector3(0, 1.92, 0.09), Vector3.ZERO, _banner)


func _sync_lair(state: Dictionary, foes: Array) -> void:
	var boss: Dictionary = {}
	if str(state.get("mode", "")) in ["battle", "raise", "defeat"] and _view == "fight":
		for e in foes:
			if e.get("boss", false):
				boss = e
				break
	if boss.is_empty():
		_lair_clear()
		return
	var k := str(boss.key)
	var fresh := false
	if k != _lair_key or _lair == null or not is_instance_valid(_lair):
		_lair_clear()
		var f: Figure = figures.get(k)
		if f == null:
			return
		_lair_build(k, f.home, intro_key == k)
		fresh = true
	if float(boss.get("hp", 0)) <= 0.0:
		lair_dead(fresh)
	elif boss.get("p2", false) and _lair_state != "wrath" and intro_key != k:
		boss_phase(k, fresh)   # a second rule woken without its own event (the deep bosses) still turns the room


func _lair_clear() -> void:
	if _lair == null:
		return
	if is_instance_valid(_lair):
		_sides = _sides.filter(func(s): return s[0].get_parent() != _lair)
		_lair.queue_free()
	_lair = null
	_lair_key = ""
	_lair_fires.clear()
	_lair_state = ""
	if _aura and is_instance_valid(_aura):
		_aura.queue_free()
	_aura = null
	if _lair_tw and _lair_tw.is_valid():
		_lair_tw.kill()
	_env.fog_light_color = _fog_base
	if _theme > -1:
		_room_sun()


func _lair_build(k: String, at: Vector3, unlit: bool) -> void:
	_lair = Node3D.new()
	_lair.name = "Lair"
	add_child(_lair)
	_lair_key = k
	var gate := _theme
	var th: Array = THEMES.get(gate, THEMES[-1])
	var cols: Array = LAIR_COL.get(gate, [th[3], th[3]])
	_lair_col = cols[0]
	var r := RandomNumberGenerator.new()
	r.seed = 4111 * (gate + 7)
	# the dais and its ring of runes, flat on the floor so no foot sinks into it
	_own("lair_dais", Vector3(at.x, 0.02, at.z), 0.0, 0.96, _lair)
	var tm := TorusMesh.new()
	tm.inner_radius = 0.74
	tm.outer_radius = 0.8
	tm.rings = 32
	tm.ring_segments = 4
	_lair_rune_mat = _glow(_lair_col, 0.0 if unlit else 2.4)
	_lair_runes = _mesh(tm, _lair_rune_mat, Vector3(at.x, 0.06, at.z), Vector3.ZERO, _lair)
	_lair_runes.scale = Vector3(1, 0.25, 1)
	for j in 8:   # the runes: short glowing strokes round the ring, set at odd angles
		var a := TAU * j / 8.0 + 0.2
		var s := _box(Vector3(0.18, 0.012, 0.04), Vector3(cos(a) * 0.62, 0.01, sin(a) * 0.62), _lair_rune_mat, _lair_runes)
		s.rotation.y = -a + (0.6 if j % 2 else -0.4)
		s.scale = Vector3(1, 4, 1)
	# the set piece behind the boss, against the back of the room, and its two fires
	var c := Vector3(clampf(at.x + 0.9, 2.6, 4.6), 0, -3.35)
	if gate == 5:   # the room's own throne is what stands behind this one
		c.x = 2.4
	match gate:
		0: _lair_warren(c, r)
		1: _lair_crypt(c, r)
		2: _lair_barrow(c, r)
		3: _lair_cathedral(c, r)
		4: _lair_orchard(c, r)
		5: _lair_throne(c, r)
		6: _lair_abbey(c, r)
		_: _lair_altar(c, r)
	for s in [-1.0, 1.0]:
		_lair_fire(c + Vector3(s * (2.3 if gate == 5 else 1.75), 0, 0.35), cols[1], unlit)
	# a shaft of light from high above onto the dais
	_lair_spot = SpotLight3D.new()
	_lair_spot.light_color = _lair_col.lerp(Color(1, 1, 1), 0.35)
	_lair_spot.spot_range = 9.0
	_lair_spot.spot_angle = 16.0
	_lair_spot.light_energy = 0.0 if unlit else 1.5
	_lair_spot.shadow_enabled = false
	_lair.add_child(_lair_spot)
	_lair_spot.position = at + Vector3(0, 7.5, 1.2)
	_lair_spot.look_at(at + Vector3(0, 0.6, 0), Vector3(0, 0, -1))
	var shaft := QuadMesh.new()   # the dust in the light: a soft column that only shows once lit
	shaft.size = Vector2(1.5, 6.0)
	var sm := _glow(Color(_lair_col, 0.0 if unlit else 0.07), 1.0)
	sm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	sm.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	sm.albedo_texture = _soft_dot(Color(1, 1, 1, 1))
	sm.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	sm.set_meta("a", 0.07)
	_mesh(shaft, sm, at + Vector3(0, 3.0, 0), Vector3.ZERO, _lair).name = "Shaft"
	_lair_state = "" if unlit else "lit"
	_sides.append_array(_part_sides(_lair, [[BACK, 2.6]]))
	_clear_sight(true)


## A tall fire on an iron stand: hidden (and its light out) until the boss's entrance lights it.
func _lair_fire(p: Vector3, fire: Color, unlit: bool) -> void:
	_kit("pillar_decorated", p, 0.0, 0.55, _lair)
	var top := p + Vector3(0, 1.75, 0)
	var iron := _rock_mat(Color("1c1a18"))
	iron.metallic = 0.6
	_mesh(_cyl(0.32, 0.16, 0.22), iron, top + Vector3(0, 0.08, 0), Vector3.ZERO, _lair)
	var fl := Node3D.new()
	fl.position = top + Vector3(0, 0.2, 0)
	_lair.add_child(fl)
	for j in 3:
		var h := 0.8 - j * 0.18
		var f := _mesh(_cyl(0.0, 0.28 - j * 0.06, h), _glow(fire.lerp(Color("fff0c0"), j * 0.33), 3.6), Vector3(0, h / 2.0 - 0.05, 0), Vector3.ZERO, fl)
		_flames.append([f, r_speed(j), randf() * TAU])
	var l := OmniLight3D.new()
	l.light_color = fire
	l.omni_range = 5.5
	l.light_energy = 0.0 if unlit else 1.8
	l.position = top + Vector3(0, 0.6, 0)
	_lair.add_child(l)
	fl.scale = Vector3.ONE * (0.01 if unlit else 1.0)
	_lair_fires.append([fl, l, 1.8])


static func r_speed(j: int) -> float:
	return 7.5 + j * 1.7


## Rat King: a heap of earth and bones with a crown of skulls, burrows behind it full of eyes.
func _lair_warren(c: Vector3, r: RandomNumberGenerator) -> void:
	_own("earth_burrow", c + Vector3(0, 0, -0.6), 0.0, 1.0, _lair)
	_own("earth_burrows", c + Vector3(-1.5, 0, -0.45), 0.15, 0.75, _lair)
	_own("earth_burrows", c + Vector3(1.5, 0, -0.45), -0.15, 0.75, _lair)
	for s in [-1.0, 1.0]:
		_own("nest", c + Vector3(s * 0.75, 0, 0.35), s, 0.9, _lair)
	var bones := ["bone_A", "bone_B", "bone_C", "ribcage", "skull"]
	for j in 18:
		var a := r.randf_range(-0.1, PI + 0.1)
		var rr := r.randf_range(0.5, 1.6)
		_kh(bones[j % bones.size()], c + Vector3(cos(a) * rr, 0.02, 0.1 + sin(a) * rr * 0.4), r.randf_range(0, TAU), A9_H.get(bones[j % bones.size()], 0.1) * 1.4, _lair)
	for j in 5:   # the crown: skulls round the top of the heap
		var a := TAU * j / 5.0
		_kh("skull", c + Vector3(cos(a) * 0.3, 2.35, -0.55 + sin(a) * 0.25), PI / 2.0 - a, 0.26, _lair)


## Crypt Warden: a great iron gate on the drowned wall, chains across it, upright coffins at its sides, keys on a ring.
func _lair_crypt(c: Vector3, _r: RandomNumberGenerator) -> void:
	_own("warden_gate", c + Vector3(0, 0, -0.5), 0.0, 1.0, _lair)
	_kit("keyring_hanging", c + Vector3(1.05, 1.6, -0.14), 0.0, 0.6, _lair)
	for s in [-1.0, 1.0]:
		var cf := _kit("coffin_decorated", c + Vector3(s * 1.75, 1.0, -0.55), 0.0, 0.45, _lair)
		cf.rotation = Vector3(PI / 2.0 - 0.12, 0, 0)
	_pool(c + Vector3(0, 0, 0.6), 1.2, Color("2a5a5a"), 0.55)


## Ember Knight: a forge-altar of black stone, a pit of embers before it, the knight's broken arms on a stand.
func _lair_barrow(c: Vector3, r: RandomNumberGenerator) -> void:
	_own("ember_forge", c + Vector3(0, 0, -0.4), 0.0, 1.0, _lair)
	_kh("sword_shield_broken", c + Vector3(1.5, 0, 0.1), 0.4, 0.5, _lair)
	var pit := _mesh(_cyl(0.85, 0.85, 0.02, 20), _glow(Color("ff5a1a"), 2.2), c + Vector3(0, 0.012, 0.75), Vector3.ZERO, _lair)
	pit.scale = Vector3(1.3, 1, 0.55)
	for j in 7:   # clinker round it
		var a := TAU * j / 7.0
		_kh("kn/rocks", c + Vector3(cos(a) * 1.15, 0, 0.75 + sin(a) * 0.5), r.randf_range(0, TAU), r.randf_range(0.1, 0.18), _lair)
	var p := CPUParticles3D.new()   # embers off the pit
	p.amount = 26
	p.lifetime = 2.6
	p.preprocess = 2.6
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(1.0, 0.05, 0.4)
	p.position = c + Vector3(0, 0.1, 0.75)
	p.direction = Vector3(0, 1, 0)
	p.spread = 18.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.5
	p.initial_velocity_max = 1.1
	var q := QuadMesh.new()
	q.size = Vector2(0.05, 0.05)
	var m := _glow(Color("ffa040"), 4.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	_spark(q, m)
	p.mesh = q
	_lair.add_child(p)


## Bishop of Teeth: a high altar under a tall red window, candles crowding it, a lectern with the book of hymns.
func _lair_cathedral(c: Vector3, _r: RandomNumberGenerator) -> void:
	_own("great_window", c + Vector3(0, 0, -1.0), 0.0, 1.0, _lair)
	_own("high_altar", c + Vector3(0, 0, -0.25), 0.0, 0.85, _lair)
	for s in [-1.0, 1.0]:
		_qp("CandleStick_Stand", c + Vector3(s * 1.15, 0, 0.1), 0.0, 0.6, _lair)
	_qp("BookStand", c + Vector3(1.0, 0, 0.75), -0.6, 0.55, _lair)
	_kh("shrine_candles", c + Vector3(-1.1, 0, 0.7), 0.4, 0.5, _lair)
	var l := OmniLight3D.new()   # the window throws red down onto the altar
	l.light_color = Color("c04030")
	l.omni_range = 4.0
	l.light_energy = 0.9
	l.position = c + Vector3(0, 2.6, -0.4)
	_lair.add_child(l)


## Orchard Mother: a great twisted tree with cages hanging in it and rust-red fruit glowing on the boughs.
func _lair_orchard(c: Vector3, r: RandomNumberGenerator) -> void:
	_own("iron_tree", c + Vector3(0, 0, -0.5), 0.6, 1.35, _lair)
	for j in 3:
		var p := c + Vector3(-1.1 + j * 1.1, 2.0 + r.randf_range(-0.3, 0.3), -0.3)
		_box(Vector3(0.02, 0.6, 0.02), p + Vector3(0, 0.5, 0), _rock_mat(Color("3a3028")), _lair)
		_qp("Cage_Small", p - Vector3(0, 0.3, 0), r.randf_range(0, TAU), 0.5, _lair)
	var fruit := _glow(Color("d0602a"), 2.6)
	for j in 9:
		_blob(0.07, 0.12, fruit, c + Vector3(r.randf_range(-1.4, 1.4), r.randf_range(1.6, 2.9), r.randf_range(-0.9, 0.0)), _lair)


## Pale Sovereign: the room's own throne stands behind; the lair adds a chandelier, banners and heaps of coin.
func _lair_throne(c: Vector3, r: RandomNumberGenerator) -> void:
	if _qp("Chandelier", c + Vector3(0, 4.6, 1.2), 0.0, 0.8, _lair) != null:
		var l := OmniLight3D.new()
		l.light_color = Color("ffcf70")
		l.omni_range = 4.0
		l.light_energy = 0.8
		l.position = c + Vector3(0, 3.2, 1.0)
		_lair.add_child(l)
	for s in [-1.0, 1.0]:
		_own("gold_heap", c + Vector3(s * 1.1, 0, 0.75), r.randf_range(0, TAU), 0.7, _lair)
	var carpet := _rock_mat(Color("5a1a16"))
	_box(Vector3(0.9, 0.01, 2.6), c + Vector3(0, 0.008, 1.4), carpet, _lair)
	_box(Vector3(0.06, 0.012, 2.6), c + Vector3(-0.43, 0.009, 1.4), _rock_mat(Color("c9a24a")), _lair)
	_box(Vector3(0.06, 0.012, 2.6), c + Vector3(0.43, 0.009, 1.4), _rock_mat(Color("c9a24a")), _lair)


## The Hunger (Vane Abbey): a well of ink in the floor, open books on lecterns round it, scrolls trailing into it.
func _lair_abbey(c: Vector3, r: RandomNumberGenerator) -> void:
	var ink := StandardMaterial3D.new()
	ink.albedo_color = Color("030405")
	ink.metallic = 0.6
	ink.roughness = 0.04
	_mesh(_cyl(1.0, 1.0, 0.02, 24), ink, c + Vector3(0, 0.012, 0.0), Vector3.ZERO, _lair).scale = Vector3(1.3, 1, 0.8)
	_own("ink_kerb", c, 0.0, 1.0, _lair)
	for s in [-1.0, 1.0]:
		_qp("BookStand", c + Vector3(s * 1.0, 0, -0.95), 0.0, 0.6, _lair)
	for j in 3:
		_qp("Scroll_1", c + Vector3(r.randf_range(-1.0, 1.0), 0.02, r.randf_range(0.6, 1.0)), r.randf_range(0, TAU), 0.5, _lair)
	var p := CPUParticles3D.new()   # the ink breathes: dark motes lift off it
	p.amount = 20
	p.lifetime = 3.0
	p.preprocess = 3.0
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(1.0, 0.02, 0.6)
	p.position = c + Vector3(0, 0.05, 0)
	p.direction = Vector3(0, 1, 0)
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.25
	p.initial_velocity_max = 0.6
	var q := QuadMesh.new()
	q.size = Vector2(0.09, 0.09)
	var m := _glow(Color("b0ff90"), 2.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	_spark(q, m)
	p.mesh = q
	_lair.add_child(p)


## Anywhere else (the Tower, the Rift, a siege): an altar of black stone with skulls and candles on it.
func _lair_altar(c: Vector3, _r: RandomNumberGenerator) -> void:
	_kh("kn/altar-stone", c + Vector3(0, 0, -0.2), 0.0, 0.8, _lair)
	for x in [-0.5, 0.5]:
		_kh("skull_candle", c + Vector3(x, 0.8, -0.2), 0.0, 0.3, _lair)
	_kh("skull", c + Vector3(0, 0.8, -0.25), 0.0, 0.22, _lair)


var _lair_tw: Tween

## The lair's fires and ring brought up (on) or put out (off) over t seconds.
func _lair_light(on: float, t: float) -> void:
	if _lair == null or not is_instance_valid(_lair):
		return
	if _lair_tw and _lair_tw.is_valid():
		_lair_tw.kill()
	_lair_tw = create_tween().set_parallel(true)
	_lair_tw.set_ignore_time_scale(true)
	for fr in _lair_fires:
		_lair_tw.tween_property(fr[0], "scale", Vector3.ONE * maxf(0.01, on), t)
		_lair_tw.tween_property(fr[1], "light_energy", float(fr[2]) * on, t)
	_lair_tw.tween_property(_lair_rune_mat, "emission_energy_multiplier", 2.4 * on, t)
	_lair_tw.tween_property(_lair_spot, "light_energy", 1.5 * on, t)
	var sh: MeshInstance3D = _lair.get_node_or_null("Shaft")
	if sh:
		var sm: StandardMaterial3D = sh.material_override
		_lair_tw.tween_property(sm, "albedo_color:a", 0.07 * on, t)


## A fire on its stand catches: a burst of sparks and its flames and light grow.
func _ignite(i: int) -> void:
	if i >= _lair_fires.size():
		return
	var fr: Array = _lair_fires[i]
	var fl: Node3D = fr[0]
	_sparks(fl.global_position, (fr[1] as OmniLight3D).light_color, 18, 2.0)
	Vfx.play(self, "fire_ring", fl.global_position + Vector3(0, 0.2, 0), 1.2, (fr[1] as OmniLight3D).light_color, 0.5)
	var tw := create_tween().set_parallel(true).set_ignore_time_scale(true)
	tw.tween_property(fl, "scale", Vector3.ONE, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(fr[1], "light_energy", float(fr[2]), 0.35)
	Sound.play("skill")


## How each boss arrives, by its gate: rats pour out, mist rolls, fire climbs, the candles flare, the roots break up,
## gold dust falls, the ink splashes up.
func _arrive_fx(at: Vector3) -> void:
	var c := _lair_col
	match _theme:
		0:
			_sparks(at + Vector3(0, 0.2, 0), Color("8a7a5a"), 30, 1.4)
			Vfx.play(self, "smoke", at + Vector3(0, 0.4, 0), 2.4, Color(0.4, 0.36, 0.3, 0.85), 1.0, 0.3)
		1:
			Vfx.play(self, "smoke", at + Vector3(0, 0.3, 0), 3.0, Color(0.55, 0.75, 0.75, 0.8), 1.3, 0.2)
			Vfx.play(self, "smoke", at + Vector3(0.6, 0.2, 0.3), 2.2, Color(0.45, 0.65, 0.66, 0.7), 1.1, 0.15)
		2:
			Vfx.play(self, "fire_ring", at + Vector3(0, 0.3, 0), 3.4, Color("ff6a2a"), 0.8)
			Vfx.play(self, "blast", at + Vector3(0, 1.0, 0), 2.6, Color("ffa060"), 0.8, 0.8)
			_sparks(at + Vector3(0, 0.4, 0), Color("ffb050"), 36, 3.0)
		3:
			Vfx.play(self, "stars", at + Vector3(0, 1.2, 0), 2.8, Color("ffe0a0"), 0.9, 0.3)
			Vfx.play(self, "ring", at + Vector3(0, 0.4, 0), 2.6, Color("ffd890"), 0.7)
		4:
			_sparks(at + Vector3(0, 0.3, 0), Color("6a7a3a"), 30, 1.8)
			_sparks(at + Vector3(0, 0.3, 0), Color("d0602a"), 14, 2.4)
			Vfx.play(self, "smoke", at + Vector3(0, 0.3, 0), 2.2, Color(0.35, 0.3, 0.22, 0.8), 1.0, 0.2)
		5:
			_sparks(at + Vector3(0, 2.4, 0), Color("ffd070"), 40, -0.6)
			Vfx.play(self, "charge", at + Vector3(0, 0.9, 0), 2.6, Color("ffcf70"), 0.9, 0.3)
		6:
			Vfx.play(self, "smoke", at + Vector3(0, 0.4, 0), 2.6, Color(0.05, 0.07, 0.06, 0.95), 1.1, 0.5)
			Vfx.play(self, "vortex", at + Vector3(0, 0.6, 0), 2.4, Color("b0ff90"), 0.8)
		_:
			Vfx.play(self, "vortex", at + Vector3(0, 0.6, 0), 2.4, c, 0.8)
	_ring_pulse(at + Vector3(0, 0.07, 0), c, 1.6, 0.6)


## Waits t seconds, whatever a stopped blow does to the world's time, or less if the player clicked to skip the entrance.
## By the frames' own time, not the clock's: a film of the game (dev/film.gd) is drawn slower than it runs.
func _iw(t: float) -> void:
	while t > 0.0 and not _skip:
		await get_tree().process_frame
		t -= get_process_delta_time() / maxf(Engine.time_scale, 0.01)


func skip_intro() -> void:
	if intro_on:
		_skip = true


## R97, R111: a boss's entrance. The camera comes to the dark lair; the fires catch one by one and the ring of runes
## wakes; the boss comes up out of the ground in its gate's way (on_reveal: main's title card), rears up with a roar,
## and the camera draws back to the whole field. A click skips to the end. Returns when the camera is back.
func boss_intro(key: String, on_reveal: Callable = Callable()) -> void:
	if not figures.has(key):
		intro_key = ""
		_lair_light(1.0, 0.3)
		return
	var f: Figure = figures[key]
	intro_on = true
	_skip = false
	var size0 := _view_size * _zoom   # (not where the camera is now: it may still be coming down into the room)
	var at := f.home
	cam_move(Vector3(at.x + 0.6, 0.7, lerpf(at.z, -3.3, 0.6)), size0 * 0.74, 0.8)
	await _iw(0.75)
	for i in _lair_fires.size():
		if _skip:
			break
		_ignite(i)
		await _iw(0.28)
	_lair_light(1.0, 0.5 if not _skip else 0.05)
	_lair_state = "lit"
	if not _skip:
		_arrive_fx(at)
		await _iw(0.3)
	f.visible = true
	intro_key = ""
	if not _skip:
		f.emerge()
		await _iw(0.55)
	if on_reveal.is_valid():
		on_reveal.call()
	if not _skip:
		cam_move(f.global_position.lerp(f.head_point(), 0.6), size0 * 0.5, 0.45)
		await _iw(0.45)
		f.cast(true)
		_ring_pulse(f.home + Vector3(0, 0.06, 0), Color("b0302a"), 2.2, 0.6)
		_sparks(f.home + Vector3(0, 0.3, 0), Color("ff5a3a"), 24, 2.6)
		Vfx.play(self, "fire_ring", f.home + Vector3(0, 0.5, 0), 3.2, _lair_col.lerp(Color("ff6a4a"), 0.5), 0.7)
		Vfx.play(self, "blast", f.head_point(), 2.2, Color(1, 0.75, 0.7), 0.8, 0.4)
		Sound.play("boss")
		shake(0.35, 0.5)
		await _iw(1.5)
	await cam_move(FIGHT_FOCUS, _view_size * _zoom, 0.6 if not _skip else 0.25)
	intro_on = false
	_skip = false


## R111: the second phase. The ring and the fires go red and burn higher, the light in the room turns, the floor
## cracks round the dais and the boss smoulders from then on. now: already in it (a loaded game): no burst, no camera.
func boss_phase(key: String, now := false) -> void:
	if _lair == null or not is_instance_valid(_lair) or _lair_state == "wrath" or _lair_state == "dead":
		return
	_lair_state = "wrath"
	var f: Figure = figures.get(key)
	var at: Vector3 = f.home if f else _lair_runes.global_position
	var t := 0.05 if now else 0.6
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_lair_rune_mat, "albedo_color", PHASE_COL, t)
	tw.tween_property(_lair_rune_mat, "emission", PHASE_COL, t)
	tw.tween_property(_lair_rune_mat, "emission_energy_multiplier", 3.6, t)
	tw.tween_property(_lair_spot, "light_color", PHASE_COL.lerp(Color(1, 0.8, 0.7), 0.3), t)
	tw.tween_property(_sun, "light_color", Color(_sun.light_color).lerp(PHASE_COL, 0.35), t * 2.0)
	tw.tween_property(_env, "fog_light_color", Color(_fog_base).lerp(Color("3a0c08"), 0.5), t * 2.0)
	for fr in _lair_fires:
		tw.tween_property(fr[1], "light_color", PHASE_COL.lerp(Color("ffb060"), 0.3), t)
		tw.tween_property(fr[0], "scale", Vector3(1.25, 1.6, 1.25), t)
		fr[2] = 2.6
		tw.tween_property(fr[1], "light_energy", 2.6, t)
		for fm in (fr[0] as Node3D).get_children():
			if fm is MeshInstance3D and fm.material_override is StandardMaterial3D:
				var m: StandardMaterial3D = (fm.material_override as StandardMaterial3D).duplicate()
				m.albedo_color = m.albedo_color.lerp(PHASE_COL, 0.6)
				m.emission = m.albedo_color
				fm.material_override = m
	_lair_runes.set_meta("spin", 1.4)
	var crack_c := PHASE_COL.lerp(Color("ffb060"), 0.25)
	var cr := RandomNumberGenerator.new()
	cr.seed = 977
	for j in 9:   # the floor breaks open round the dais
		var a := TAU * j / 9.0 + cr.randf_range(-0.2, 0.2)
		var d := cr.randf_range(1.15, 2.1)
		var n := _crack(Vector3(at.x + cos(a) * d, 0.012, at.z + sin(a) * d * 0.8), crack_c)
		n.rotation.y = -a
		n.scale = Vector3.ONE * cr.randf_range(1.2, 1.9)
		_lair.add_child(n)
	if f:
		_aura_on(f)
	if not now and f:
		f.flash(PHASE_COL)
		f.cast(true)
		_ring_pulse(at + Vector3(0, 0.07, 0), PHASE_COL, 3.0, 0.7)
		Vfx.play(self, "fire_ring", at + Vector3(0, 0.5, 0), 3.6, PHASE_COL, 0.8)
		_sparks(at + Vector3(0, 0.2, 0), crack_c, 30, 2.6)
		shake(0.3, 0.5)
		lean_in(at, 0.35, 0.8, 0.35, 0.8, 0.6)


## A boss in its second phase smoulders: sparks of its wrath rising off it, a red glow on the ground under it.
func _aura_on(f: Figure) -> void:
	if _aura and is_instance_valid(_aura):
		_aura.queue_free()
	_aura = Node3D.new()
	f.add_child(_aura)
	var p := CPUParticles3D.new()
	p.amount = 34
	p.lifetime = 1.6
	p.preprocess = 1.6
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_RING
	p.emission_ring_axis = Vector3.UP
	p.emission_ring_radius = 0.55
	p.emission_ring_inner_radius = 0.3
	p.emission_ring_height = 0.1
	p.direction = Vector3(0, 1, 0)
	p.spread = 12.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.6
	p.initial_velocity_max = 1.4
	var q := QuadMesh.new()
	q.size = Vector2(0.06, 0.06)
	var m := _glow(PHASE_COL.lerp(Color("ffb060"), 0.3), 4.0)
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_spark(q, m)
	p.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	p.position = Vector3(0, 0.1, 0)
	_aura.add_child(p)
	var gq := QuadMesh.new()
	gq.size = Vector2(1.8, 1.8)
	var gm := _glow(Color(PHASE_COL, 0.55), 1.6)
	gm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	gm.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	gm.albedo_texture = _soft_dot(Color(1, 1, 1, 1))
	var g := _mesh(gq, gm, Vector3(0, 0.075, 0), Vector3(-PI / 2.0, 0, 0), _aura)
	g.name = "Glow"
	var l := OmniLight3D.new()
	l.light_color = PHASE_COL
	l.omni_range = 2.6
	l.light_energy = 1.2
	l.position = Vector3(0, 0.8, 0)
	_aura.add_child(l)


## The boss is down: its fires gutter out, the ring goes dark, dust comes down from the roof.
func lair_dead(now := false) -> void:
	if _lair == null or not is_instance_valid(_lair) or _lair_state == "dead":
		return
	_lair_state = "dead"
	if _aura and is_instance_valid(_aura):
		_aura.queue_free()
	_aura = null
	_lair_runes.set_meta("spin", 0.0)
	var t := 0.05 if now else 1.6
	if _lair_tw and _lair_tw.is_valid():
		_lair_tw.kill()
	_lair_tw = create_tween().set_parallel(true)
	for fr in _lair_fires:
		_lair_tw.tween_property(fr[0], "scale", Vector3(0.35, 0.2, 0.35), t)
		_lair_tw.tween_property(fr[1], "light_energy", 0.35, t)
	_lair_tw.tween_property(_lair_rune_mat, "emission_energy_multiplier", 0.15, t)
	_lair_tw.tween_property(_lair_spot, "light_energy", 0.5, t)
	_lair_tw.tween_property(_lair_spot, "light_color", Color(0.75, 0.75, 0.8), t)
	var th: Array = THEMES.get(_theme, THEMES[-1])
	_lair_tw.tween_property(_sun, "light_color", th[2], t * 1.5)
	_lair_tw.tween_property(_env, "fog_light_color", _fog_base, t * 1.5)
	if not now:
		var p := CPUParticles3D.new()   # dust shaken down from the roof, once
		p.amount = 60
		p.lifetime = 2.5
		p.one_shot = true
		p.explosiveness = 0.7
		p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		p.emission_box_extents = Vector3(4.0, 0.1, 2.5)
		p.position = Vector3(1.5, 4.5, -1.0)
		p.direction = Vector3(0, -1, 0)
		p.gravity = Vector3(0, -2.0, 0)
		p.initial_velocity_min = 0.2
		p.initial_velocity_max = 0.6
		var q := QuadMesh.new()
		q.size = Vector2(0.05, 0.05)
		var m := _rock_mat(Color("8a8070"))
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		q.material = m
		p.mesh = q
		_lair.add_child(p)
		p.emitting = true
		for fr in _lair_fires:
			Vfx.play(self, "smoke", (fr[0] as Node3D).global_position + Vector3(0, 0.4, 0), 1.4, Color(0.3, 0.28, 0.26, 0.8), 1.4, 0.6)
