extends Node3D
## The isometric field: a worn stone floor under an orthographic camera, lit per gate, with your side on the left and
## the foes on the right, each in a front and a back row as the rules place them. It only draws what the rules say.

const Figure = preload("res://scripts/figure.gd")
const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const World = preload("res://scripts/world.gd")
const Vfx = preload("res://scripts/vfx.gd")
const Batch = preload("res://scripts/batch.gd")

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
var figures := {}   # key -> Figure
var target_key := ""
var _floor_root: Node3D
var _props_root: Node3D
var _sun: DirectionalLight3D
var _env: Environment
var _ring: MeshInstance3D
const TARGET_COL := Color("ecd28a")
var _theme := -2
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
		var tex: Texture2D = null
		if i < svgs.size() and str(svgs[i]) != "":
			var img := Image.new()
			if img.load_svg_from_string(str(svgs[i]), 4.0) == OK:
				img.generate_mipmaps()
				tex = ImageTexture.create_from_image(img)
		_tex[keys[i]] = tex
var _view := ""
var figure_style := "models"   # models: bodies built in code (model.gd); paintings: the game's own art on cards


## Switches between built bodies and the game's paintings: every fighter is built again where it stands.
func set_figure_style(style: String, state: Dictionary) -> void:
	if style == figure_style:
		return
	figure_style = style
	for f in figures.values():
		f.queue_free()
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


func set_ui_bottom(px: float) -> void:
	if absf(px - ui_bottom) < 1.0:
		return
	ui_bottom = px
	if _view == "fight":
		_fight_view()
	elif _view == "yard":
		set_view(YARD_VIEW, Vector2(-275, 110 - ui_bottom / 2.0))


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
	cam.rotation_degrees = rot
	cam_size = size * _zoom   # (the setters place the camera)
	cam_focus = focus
	_turn_overheads()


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


## The bars and signs over each fighter face the camera: turned again when the view changes.
func _turn_overheads() -> void:
	for f in figures.values():
		f.face(cam.global_transform.basis)


var _moves := 0

## R101: a room opens: the camera comes down out of the dark onto the field.
func enter_move() -> void:
	if not feel or not _persp:
		return
	var f0 := cam_focus
	var s0 := cam_size
	cam_focus = f0 + Vector3(0, 0.4, -1.4)
	cam_size = s0 * 1.2
	await cam_move(f0, s0, 0.95)


## R101: a big moment (a boss falls, your strongest spell lands): the camera leans in toward it a little, holds, and
## goes back, unless the view changed meanwhile.
func lean_in(at: Vector3, share := 0.3, zoom := 0.88, t_in := 0.35, hold := 0.6, t_out := 0.6) -> void:
	if not feel or not _persp:
		return
	var f0 := FIGHT_FOCUS
	var id := _moves
	_leaning += 1
	await cam_move(f0.lerp(Vector3(at.x, f0.y, at.z), share), _view_size * _zoom * zoom, t_in)
	if id == _moves:
		await get_tree().create_timer(hold).timeout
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
	if _lair_runes and is_instance_valid(_lair_runes):   # R111: the boss's ring of runes turns slowly
		_lair_runes.rotation.y += dt * float(_lair_runes.get_meta("spin", 0.25))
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


## The look for where a fight happens: a gate's own theme, or the Tower, the Rift or a siege.
static func place_theme(place: String, gate: int) -> int:
	return PLACE_THEMES.get(place, gate)


# ---------- the place
func set_theme(gate: int) -> void:
	if gate == _theme:
		return
	_theme = gate
	var th: Array = THEMES.get(gate, THEMES[-1])
	_env.background_color = th[1]
	_env.ambient_light_color = th[2].darkened(0.55)
	_env.fog_light_color = th[1].lerp(FOG_COLD, 0.4).lightened(0.04)
	_fog_base = _env.fog_light_color
	_wx_key = ""   # R88: the new place gets the day's sky again
	_day = -2   # R98: and the hour's light
	_sun.light_color = th[2]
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
	# R79: the yard is under the moon; the fire, not the sky, gives the warm light
	_sun.light_color = Color("7f8db0") if yard else th[2]
	_sun.light_energy = 0.45 if yard else 0.75
	_amb = Color("3a3f52").darkened(0.2) if yard else th[2].darkened(0.55)
	_env.ambient_light_color = _amb
	_rng.seed = 7919 * (gate + 3)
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
	mm.instance_count = COLS * ROWS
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
	stone.vertex_color_use_as_albedo = true
	if not yard and Model.kits_on and _kit_floor(mm, th):
		pass   # A2: the packs' worn flagstones, laid on the same spots
	else:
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
	if Model.kits_on and gate in [1, 3, 5, 6, 10, 7, 8, 9]:
		_kit_walls(gate, th)
	if Model.kits_on:
		_q_dress(gate, th)   # Q1: the Quaternius props and plants round the field's edges
		_a9_dress(gate, th)   # A9: Kenney's graveyard pieces and more clutter round the edges; bats, rats
	# the room's still pieces drawn in bulk (a hundred stones and candles as a few draws); what moves stays apart
	for fl in _flames:
		fl[0].set_meta("live", true)
	for b in _bobbers:
		b[0].set_meta("live", true)
	Batch.bake(_props_root)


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
	q.material = m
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
	var rock := _rock_mat(th[0].darkened(0.25))
	var vein := _glow(th[3], 2.0)
	var spots: Array[Vector3] = []
	for j in 6:
		spots.append(Vector3(-COLS / 2.0 + 0.8 + j * (COLS - 1.6) / 5.0, 0, -ROWS / 2.0 - 0.6))
	for j in 4:
		spots.append(Vector3(-COLS / 2.0 - 0.6, 0, -ROWS / 2.0 + 1.0 + j * (ROWS - 1.5) / 3.0))
	for s in spots:
		var h := _rng.randf_range(2.2, 4.6)
		var sp := CylinderMesh.new()
		sp.top_radius = 0.0
		sp.bottom_radius = _rng.randf_range(0.3, 0.5)
		sp.height = h
		sp.radial_segments = 5
		var mi := MeshInstance3D.new()
		mi.mesh = sp
		mi.material_override = rock
		mi.position = s + Vector3(0, h / 2.0, 0)
		mi.rotation_degrees = Vector3(_rng.randf_range(-6, 6), _rng.randf_range(0, 72), _rng.randf_range(-6, 6))
		_props_root.add_child(mi)
		# a seam of fire up the spire's face
		_box(Vector3(0.04, h * 0.45, 0.04), s + Vector3(0.18, h * 0.25, 0.18), vein)
	# chained braziers of hellfire at the far corners
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 + 0.3), Vector3(COLS / 2.0 - 0.6, 0, -ROWS / 2.0 + 0.3), Vector3(-COLS / 2.0 + 0.3, 0, ROWS / 2.0 - 0.8)]:
		_box(Vector3(0.5, 0.5, 0.5), pos + Vector3(0, 0.25, 0), rock)
		var f := SphereMesh.new()
		f.radius = 0.2
		f.height = 0.35
		var fm := MeshInstance3D.new()
		fm.mesh = f
		fm.material_override = _glow(th[3], 4.0)
		fm.position = pos + Vector3(0, 0.6, 0)
		_props_root.add_child(fm)
		_light(pos + Vector3(0, 1.0, 0), th[3], 7.0)
	_light(Vector3(0, -0.3, 0), Color("ff3010"), 9.0, false)   # the floor's own glow from below
	_drift(Color("ff8a3a"), 0.8, 90, 0.05)


## The Rift: what is left of a floor hanging over nothing, stones drifting past, pale motes in the dark.
func _add_rift(th: Array) -> void:
	var rock := _rock_mat(th[0].lightened(0.05))
	var shard := _glow(th[3], 1.6)
	for j in 16:
		var a := _rng.randf_range(0, TAU)
		var r := _rng.randf_range(6.5, 10.0)
		var size := Vector3(_rng.randf_range(0.4, 1.4), _rng.randf_range(0.3, 0.9), _rng.randf_range(0.4, 1.2))
		var pos := Vector3(cos(a) * r, _rng.randf_range(-2.5, 1.5), sin(a) * r * 0.75)
		if pos.x > 2.0 and pos.z > 2.0:
			pos.y -= 3.0   # never between the camera and the fight
		var mi := _box(size, pos, rock)
		mi.rotation = Vector3(_rng.randf_range(-0.5, 0.5), _rng.randf_range(0, TAU), _rng.randf_range(-0.5, 0.5))
		_bobbers.append([mi, pos.y, _rng.randf_range(0, TAU)])
		if j % 3 == 0:
			# a crystal grown on the stone
			_box(Vector3(0.08, 0.5, 0.08), Vector3(0, size.y / 2.0 + 0.2, 0), shard, mi).rotation.z = 0.3
	# standing shards at the floor's broken edge
	for j in 5:
		var s := _box(Vector3(0.12, _rng.randf_range(0.6, 1.4), 0.12), Vector3(-COLS / 2.0 + 0.6 + j * 2.6, 0.4, -ROWS / 2.0 + 0.6), shard)
		s.rotation = Vector3(_rng.randf_range(-0.3, 0.3), _rng.randf_range(0, TAU), _rng.randf_range(-0.3, 0.3))
	_light(Vector3(-4, 2.0, -3), th[3], 9.0)
	_light(Vector3(4, 2.0, -3), th[3], 9.0)
	_drift(Color("c8f0e0"), 0.15, 70, 0.04)


## A siege: the town's own wall behind your line, a barred gate, braziers on the walk, cold night.
func _add_siege(th: Array) -> void:
	var wall := _rock_mat(th[0].lightened(0.1))
	var wood := _rock_mat(Color("3a2a1c"))
	var iron := _rock_mat(Color("2a2a2e"))
	var wall_x := -COLS / 2.0 - 0.6
	# the curtain wall along the far left edge, with merlons on top and a gatehouse in the middle
	@warning_ignore("integer_division")
	for z in range(-ROWS / 2, ROWS / 2 + 1):
		if absi(z) <= 1:
			continue
		_box(Vector3(0.9, 2.4, 1.0), Vector3(wall_x, 1.2, z), wall)
		if z % 2 == 0:
			_box(Vector3(0.9, 0.4, 0.55), Vector3(wall_x, 2.6, z), wall)
	for z in [-1.6, 1.6]:
		_box(Vector3(1.3, 3.4, 1.1), Vector3(wall_x, 1.7, z), wall)
		_box(Vector3(1.3, 0.45, 0.4), Vector3(wall_x, 3.6, z - 0.3), wall)
		_box(Vector3(1.3, 0.45, 0.4), Vector3(wall_x, 3.6, z + 0.3), wall)
	_box(Vector3(1.0, 0.6, 2.2), Vector3(wall_x, 2.6, 0), wall)
	_box(Vector3(0.2, 2.2, 2.0), Vector3(wall_x + 0.2, 1.1, 0), wood)
	for z in [-0.6, 0.0, 0.6]:
		_box(Vector3(0.24, 2.2, 0.07), Vector3(wall_x + 0.32, 1.1, z), iron)
	# the back wall: a lower rampart with a walk
	@warning_ignore("integer_division")
	for x in range(-COLS / 2, COLS / 2 + 1):
		_box(Vector3(1.0, 1.4, 0.8), Vector3(x, 0.7, -ROWS / 2.0 - 0.6), wall)
		if x % 2 == 0:
			_box(Vector3(0.5, 0.35, 0.8), Vector3(x, 1.55, -ROWS / 2.0 - 0.6), wall)
	# braziers, barricades and spent arrows
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 + 0.4), Vector3(COLS / 2.0 - 0.8, 0, -ROWS / 2.0 + 0.4), Vector3(-COLS / 2.0 + 0.5, 0, 2.6), Vector3(-COLS / 2.0 + 0.5, 0, -2.6)]:
		var bowl := CylinderMesh.new()
		bowl.top_radius = 0.28
		bowl.bottom_radius = 0.12
		bowl.height = 0.3
		var bm := MeshInstance3D.new()
		bm.mesh = bowl
		bm.material_override = iron
		bm.position = pos + Vector3(0, 0.85, 0)
		_props_root.add_child(bm)
		_box(Vector3(0.08, 0.7, 0.08), pos + Vector3(0, 0.35, 0), iron)
		var f := SphereMesh.new()
		f.radius = 0.2
		f.height = 0.3
		var fm := MeshInstance3D.new()
		fm.mesh = f
		fm.material_override = _glow(th[3], 4.0)
		fm.position = pos + Vector3(0, 1.05, 0)
		_props_root.add_child(fm)
		_light(pos + Vector3(0, 1.4, 0), th[3], 6.0)
	for j in 3:
		var x := _rng.randf_range(4.6, 5.6)
		var z := -3.0 + j * 2.6
		var b := _box(Vector3(0.12, 0.12, 1.4), Vector3(x, 0.4, z), wood)
		b.rotation = Vector3(0.5, 0, 0)
		var c := _box(Vector3(0.12, 0.12, 1.4), Vector3(x, 0.4, z), wood)
		c.rotation = Vector3(-0.5, 0, 0)
	for j in 14:
		var a := _box(Vector3(0.02, 0.02, 0.5), Vector3(_rng.randf_range(-5, 5), 0.12, _rng.randf_range(-3.6, 3.6)), wood)
		a.rotation = Vector3(_rng.randf_range(-0.9, -0.4), _rng.randf_range(0, TAU), 0)


func _add_props(th: Array) -> void:
	var rock := StandardMaterial3D.new()
	rock.albedo_color = th[0].lightened(0.12)
	rock.roughness = 1.0
	# broken pillars along the far edges
	for j in 5:
		var pil := CylinderMesh.new()
		pil.top_radius = 0.32
		pil.bottom_radius = 0.38
		pil.height = _rng.randf_range(0.8, 3.2)
		var mi := MeshInstance3D.new()
		mi.mesh = pil
		mi.material_override = rock
		var along := -COLS / 2.0 + 1.0 + j * (COLS - 2.0) / 4.0
		mi.position = Vector3(along, pil.height / 2.0, -ROWS / 2.0 - 0.4)
		_props_root.add_child(mi)
	for j in 3:
		var pil := CylinderMesh.new()
		pil.top_radius = 0.32
		pil.bottom_radius = 0.38
		pil.height = _rng.randf_range(0.8, 2.6)
		var mi := MeshInstance3D.new()
		mi.mesh = pil
		mi.material_override = rock
		mi.position = Vector3(-COLS / 2.0 - 0.4, pil.height / 2.0, -ROWS / 2.0 + 1.5 + j * 2.4)
		_props_root.add_child(mi)
	# grave markers and rubble scattered off the fighting lanes
	for j in 10:
		var b := BoxMesh.new()
		b.size = Vector3(_rng.randf_range(0.2, 0.5), _rng.randf_range(0.15, 0.7), _rng.randf_range(0.12, 0.4))
		var mi := MeshInstance3D.new()
		mi.mesh = b
		mi.material_override = rock
		var edge := _rng.randi() % 2
		var px := _rng.randf_range(-COLS / 2.0 + 0.5, COLS / 2.0 - 0.5)
		var pz := (ROWS / 2.0 - 0.5) if edge == 0 else (-ROWS / 2.0 + 0.5)
		mi.position = Vector3(px, b.size.y / 2.0, pz + _rng.randf_range(-0.2, 0.2))
		mi.rotation_degrees = Vector3(_rng.randf_range(-12, 12), _rng.randf_range(0, 180), _rng.randf_range(-12, 12))
		_props_root.add_child(mi)
	# torches at the corners of the far wall
	var flame := StandardMaterial3D.new()
	flame.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	flame.albedo_color = th[3]
	flame.emission_enabled = true
	flame.emission = th[3]
	flame.emission_energy_multiplier = 4.0
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 - 0.2), Vector3(COLS / 2.0 - 0.6, 0, -ROWS / 2.0 - 0.2), Vector3(-COLS / 2.0 - 0.2, 0, ROWS / 2.0 - 0.8)]:
		var post := CylinderMesh.new()
		post.top_radius = 0.05
		post.bottom_radius = 0.07
		post.height = 1.5
		var pm := MeshInstance3D.new()
		pm.mesh = post
		pm.material_override = rock
		pm.position = pos + Vector3(0, 0.75, 0)
		_props_root.add_child(pm)
		var f := SphereMesh.new()
		f.radius = 0.12
		f.height = 0.3
		var fm := MeshInstance3D.new()
		fm.mesh = f
		fm.material_override = flame
		fm.position = pos + Vector3(0, 1.6, 0)
		_props_root.add_child(fm)
		var l := OmniLight3D.new()
		l.light_color = th[3]
		l.omni_range = 6.0
		l.light_energy = 1.4
		l.shadow_enabled = false
		l.position = pos + Vector3(0, 1.8, 0)
		_props_root.add_child(l)
		_torches.append(l)


# ---------- R80: every gate its own room
## Spots along the room's edges, out of the fighting lanes: "back" runs along the far right edge (z = -4.3), "left"
## along the far left edge (x = -6.3); "front" and "right" are the near edges, for low things only.
func _edge(which: String, t: float, inset := 0.0) -> Vector3:
	match which:
		"back":
			return Vector3(lerpf(-5.6, 5.6, t), 0, -4.35 + inset)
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


func _candles(pos: Vector3, n: int, flame: Color, wax := Color("d8cfb4")) -> void:
	if Model.kits_on and KayKit.has_prop("candle_triple"):   # A2: the packs' candles, guttered and melted
		@warning_ignore("integer_division")
		for j in clampi(n / 2, 1, 3):
			var at := pos + Vector3(_rng.randf_range(-0.25, 0.25), 0, _rng.randf_range(-0.25, 0.25))
			_kit(["candle_triple", "candle_lit", "candle_melted"][j % 3], at, _rng.randf_range(0, TAU), 0.42)
		_light(pos + Vector3(0, 0.6, 0), flame, 3.2)
		return
	var wm := _rock_mat(wax)
	var fm := _glow(flame, 4.0)
	for j in n:
		var h := _rng.randf_range(0.12, 0.45)
		var at := pos + Vector3(_rng.randf_range(-0.22, 0.22), 0, _rng.randf_range(-0.22, 0.22))
		_mesh(_cyl(0.035, 0.04, h), wm, at + Vector3(0, h / 2.0, 0))
		var f := _mesh(_cyl(0.0, 0.022, 0.07), fm, at + Vector3(0, h + 0.04, 0))
		_flames.append([f, _rng.randf_range(8.0, 13.0), _rng.randf_range(0, TAU)])
	_light(pos + Vector3(0, 0.6, 0), flame, 3.2)


func _brazier(pos: Vector3, metal: Material, fire: Color) -> void:
	if Model.kits_on and _kit("torch_lit", pos + Vector3(0, 0.55, 0), 0.0, 0.9) != null:   # A2: a standing torch
		_kit("column", pos, 0.0, 0.45)
		_light(pos + Vector3(0, 1.4, 0), fire, 6.0)
		return
	_mesh(_cyl(0.06, 0.09, 0.8), metal, pos + Vector3(0, 0.4, 0))
	_mesh(_cyl(0.3, 0.13, 0.26), metal, pos + Vector3(0, 0.88, 0))
	for j in 3:
		var f := _mesh(_cyl(0.0, 0.16 - j * 0.04, 0.42 - j * 0.08), _glow(fire.lerp(Color("ffe08a"), j * 0.35), 3.5), pos + Vector3(0, 1.0, 0))
		f.position.y += (0.42 - j * 0.08) / 2.0 - 0.05
		_flames.append([f, _rng.randf_range(7.0, 10.0), _rng.randf_range(0, TAU)])
	_light(pos + Vector3(0, 1.4, 0), fire, 6.0)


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
	q.material = m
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
	var earth := _rock_mat(Color("3b3326"))
	var earth2 := _rock_mat(Color("2f2a20"))
	var hole := _rock_mat(Color("070605"))
	var wood := _rock_mat(Color("4a3622"))
	var straw := _rock_mat(Color("7a6a3a"))
	var eye := _glow(Color("ff3a20"), 3.0)
	for which in ["back", "left"]:
		var n := 9 if which == "back" else 6
		for j in n:
			var at := _edge(which, float(j) / (n - 1), _rng.randf_range(-0.2, 0.2))
			var r := _rng.randf_range(0.7, 1.05)
			_blob(r, _rng.randf_range(1.6, 2.8), earth if j % 2 else earth2, at + Vector3(0, 0.3, 0)).scale.y = 1.0
			if _rng.randf() < 0.55:
				# a burrow facing the room, sometimes with a pair of eyes in it
				var inward := Vector3(0, 0, 1) if which == "back" else Vector3(1, 0, 0)
				var hp := at + inward * (r * 0.8) + Vector3(0, _rng.randf_range(0.25, 0.7), 0)
				var hm := _mesh(_cyl(0.2, 0.2, 0.06), hole, hp)
				hm.look_at_from_position(hp, hp + inward, Vector3.UP)
				hm.rotate_object_local(Vector3.RIGHT, PI / 2.0)
				if _rng.randf() < 0.6:
					for s in [-1.0, 1.0]:
						var side := Vector3(1, 0, 0) if which == "back" else Vector3(0, 0, -1)
						_blob(0.025, 0.03, eye, hp + inward * 0.05 + side * 0.05 * s + Vector3(0, 0.03, 0))
	# pit props holding the roof up
	for t in [0.25, 0.7]:
		var at := _edge("back", t, 0.7)
		for s in [-0.6, 0.6]:
			_box(Vector3(0.14, 2.2, 0.14), at + Vector3(s, 1.1, 0), wood)
		_box(Vector3(1.5, 0.16, 0.18), at + Vector3(0, 2.2, 0), wood)
	for j in 7:
		var at := Vector3(_rng.randf_range(-5.4, 5.4), 0, _rng.randf_range(-3.8, 3.8))
		if absf(at.x) < 4.3 and absf(at.z) < 3.4 and _rng.randf() < 0.5:
			at.z = 3.85 * signf(at.z)
		_pool(at, _rng.randf_range(0.25, 0.6), Color("343a2c"), 0.6)   # murky and see-through: opaque, they read as holes in the floor
	for at in [Vector3(-5.6, 0, -3.7), Vector3(5.4, 0, 3.8), Vector3(-5.7, 0, 3.5)]:
		_blob(0.5, 0.35, straw, at)
		for j in 4:
			_box(Vector3(0.03, 0.03, 0.4), at + Vector3(_rng.randf_range(-0.3, 0.3), 0.15, _rng.randf_range(-0.3, 0.3)), straw).rotation.y = _rng.randf_range(0, PI)
	_light(_edge("left", 0.2, 0.8) + Vector3(0, 1.6, 0), th[3], 6.0)
	_light(_edge("back", 0.8, 0.8) + Vector3(0, 1.6, 0), th[3], 6.0)
	for at in [_edge("left", 0.2, 0.8), _edge("back", 0.8, 0.8)]:
		_mesh(_cyl(0.05, 0.06, 1.4), wood, at + Vector3(0, 0.7, 0))
		_flames.append([_mesh(_cyl(0.0, 0.1, 0.3), _glow(th[3], 4.0), at + Vector3(0, 1.55, 0)), 9.0, _rng.randf_range(0, TAU)])
	_drift(Color("9ab080"), 0.06, 30, 0.035)


## Sunken Crypt: drowned floor, stone coffins along the walls (one lid pushed aside), columns half under the water.
func _room_crypt(th: Array) -> void:
	var stone := _rock_mat(Color("4a5452"))
	var dark := _rock_mat(Color("2e3534"))
	var water := Color("2a5a5a")
	for j in 6:
		var t := (j + 0.5) / 6.0
		var at := _edge("back", t, 0.35)
		var c := Node3D.new()
		c.position = at
		c.rotation.y = _rng.randf_range(-0.05, 0.05)
		_props_root.add_child(c)
		if Model.kits_on and _kit("coffin_decorated" if j % 2 else "coffin", Vector3.ZERO, PI / 2.0, 0.4, c) != null:
			continue   # A2: the pack's coffins laid along the wall
		_box(Vector3(1.3, 0.55, 0.62), Vector3(0, 0.28, 0), stone, c)
		var lid := _box(Vector3(1.38, 0.12, 0.7), Vector3(0, 0.62, 0), dark, c)
		if j == 2:
			lid.position += Vector3(0.35, -0.05, 0.25)
			lid.rotation = Vector3(0.1, 0.35, 0.25)
			_box(Vector3(1.1, 0.02, 0.45), Vector3(0, 0.555, 0), _rock_mat(Color("050606")), c)
		else:
			_blob(0.11, 0.16, stone, Vector3(-0.45, 0.72, 0), c)
			_box(Vector3(0.75, 0.08, 0.26), Vector3(0.05, 0.72, 0), stone, c)
	for j in 4:
		var at := _edge("left", (j + 0.5) / 4.0, 0.2)
		var h := _rng.randf_range(1.2, 3.4)
		var col := _mesh(_cyl(0.3, 0.36, h), stone, at + Vector3(0, h / 2.0 - 0.3, 0))
		col.rotation = Vector3(_rng.randf_range(-0.12, 0.12), 0, _rng.randf_range(-0.12, 0.12))
		_mesh(_cyl(0.42, 0.42, 0.2), dark, at + Vector3(0, 0.05, 0))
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
	_candles(_edge("back", 0.5, 1.0) + Vector3(0, 0, 0), 4, th[3])
	_drift(Color("a8e0e0"), 0.25, 40, 0.03)


## Ashen Barrow: grave mounds with stone doors, a ring of standing stones, ash heaps, embers in the cracks and the air.
func _room_barrow(th: Array) -> void:
	var ash := _rock_mat(Color("3a3330"))
	var ash2 := _rock_mat(Color("514843"))
	var stone := _rock_mat(Color("4e4844"))
	var door := _rock_mat(Color("0c0807"))
	for which in ["back", "left"]:
		for t in ([0.15, 0.5, 0.85] if which == "back" else [0.2, 0.75]):
			var at := _edge(which, t, -0.2)
			var mound := _blob(1.5, 1.8, ash, at)
			mound.scale = Vector3(1.0, 1.0, 0.9)
			var inward := Vector3(0, 0, 1) if which == "back" else Vector3(1, 0, 0)
			# a stone doorway into the mound: two uprights and a lintel, dark between them
			var side := Vector3(1, 0, 0) if which == "back" else Vector3(0, 0, 1)
			var dp := at + inward * 1.32
			_box(Vector3(0.5, 0.62, 0.5), dp + Vector3(0, 0.31, 0) - inward * 0.12, door)
			for sgn in [-1.0, 1.0]:
				_box(Vector3(0.18, 0.72, 0.18), dp + side * 0.36 * sgn + Vector3(0, 0.36, 0), stone)
			var lint := _box(Vector3(0.18, 0.16, 0.18), dp + Vector3(0, 0.78, 0), stone)
			lint.scale = Vector3(1, 1, 1) + (side.abs() * 4.5)
	for j in 5:
		var a := -0.3 + j * 0.42
		var at := Vector3(4.9, 0, -2.9) + Vector3(cos(a), 0, sin(a)) * 1.1 + Vector3(0.4, 0, -0.5)
		var h := _rng.randf_range(1.0, 1.9)
		var s := _box(Vector3(0.38, h, 0.22), at + Vector3(0, h / 2.0, 0), stone)
		s.rotation = Vector3(_rng.randf_range(-0.1, 0.1), a, _rng.randf_range(-0.12, 0.12))
	for at in [Vector3(-5.5, 0, 3.6), Vector3(5.5, 0, 3.7), Vector3(5.6, 0, 0.5)]:
		_mesh(_cyl(0.0, 0.5, 0.45), ash2, at + Vector3(0, 0.22, 0))
		_blob(0.05, 0.05, _glow(th[3], 3.0), at + Vector3(0.1, 0.18, 0.12))
	for j in 14:
		var at := Vector3(_rng.randf_range(-5.5, 5.5), 0.128, _rng.randf_range(-3.8, 3.8))
		_props_root.add_child(_crack(at, th[3]))
	_light(Vector3(-5.0, 1.2, -3.2), th[3], 7.0)
	_light(Vector3(4.6, 1.0, -3.0), th[3], 6.0)
	_drift(th[3], 0.5, 50, 0.05)


## Hollow Cathedral: pointed arches with a stained-glass window, pews down the side, an altar, clusters of candles.
func _room_cathedral(th: Array) -> void:
	var stone := _rock_mat(Color("5a5550"))
	var dark := _rock_mat(Color("35322f"))
	var wood := _rock_mat(Color("3b2a1e"))
	for j in 7:
		var at := _edge("back", j / 6.0, -0.1)
		_mesh(_cyl(0.22, 0.27, 4.2), stone, at + Vector3(0, 2.1, 0))
		_box(Vector3(0.55, 0.25, 0.55), at + Vector3(0, 0.12, 0), dark)
	_box(Vector3(11.6, 0.3, 0.3), _edge("back", 0.5, -0.1) + Vector3(0, 4.3, 0), dark)
	# the window between the two middle columns: lead frame, coloured panes, a pointed head
	var wc := _edge("back", 0.5, -0.25)
	var cols := [Color("5e1a16"), Color("1d2c52"), Color("6b5220"), Color("1f4029")]   # A5: old glass, dimmed
	_box(Vector3(1.66, 2.26, 0.02), wc + Vector3(0, 2.02, -0.02), _rock_mat(Color("0d0b0a")))   # the lead behind the panes
	for r in 4:
		for c in 4:
			var pane := _box(Vector3(0.38, 0.52, 0.03), wc + Vector3(-0.6 + c * 0.4, 1.2 + r * 0.55, 0), _glow(cols[(r + c * 3) % 4], 0.9))
			pane.name = "pane"
	var head := PrismMesh.new()
	head.size = Vector3(1.6, 0.9, 0.03)
	_mesh(head, _glow(Color("5e1a16"), 0.9), wc + Vector3(0, 3.6, 0))
	for x in [-0.82, 0.82]:
		_box(Vector3(0.06, 2.3, 0.06), wc + Vector3(x, 2.1, 0.02), dark)
	var wl := OmniLight3D.new()
	wl.light_color = Color("c06060")
	wl.omni_range = 6.0
	wl.light_energy = 0.8
	wl.position = wc + Vector3(0, 2.0, 1.2)
	_props_root.add_child(wl)
	# pews along the left edge, turned to face the altar end
	for j in 5:
		var at := _edge("left", 0.1 + j * 0.2, 0.25)
		var p := Node3D.new()
		p.position = at
		_props_root.add_child(p)
		if Model.kits_on and _kit("bench", Vector3.ZERO, PI / 2.0, 0.5, p) != null:
			if j == 3:
				p.rotation = Vector3(0, 0, 0.9)
				p.position.y += 0.15
			continue
		_box(Vector3(0.45, 0.08, 1.2), Vector3(0, 0.42, 0), wood, p)
		_box(Vector3(0.08, 0.5, 1.2), Vector3(-0.22, 0.65, 0), wood, p)
		for z in [-0.55, 0.55]:
			_box(Vector3(0.45, 0.42, 0.06), Vector3(0, 0.21, z), wood, p)
		if j == 3:
			p.rotation = Vector3(0, 0, 0.9)   # one knocked over
			p.position.y += 0.15
	# the altar in the far corner
	var al := Vector3(-5.5, 0, -3.5)
	_box(Vector3(1.4, 0.2, 1.0), al + Vector3(0, 0.1, 0), dark)
	_box(Vector3(1.1, 0.75, 0.6), al + Vector3(0, 0.55, 0), stone)
	_box(Vector3(1.14, 0.04, 0.64), al + Vector3(0, 0.94, 0), _rock_mat(Color("6a1c1c")))
	_box(Vector3(0.06, 0.6, 0.06), al + Vector3(0, 1.25, 0), _rock_mat(Color("8a7a50")))
	_box(Vector3(0.36, 0.06, 0.06), al + Vector3(0, 1.4, 0), _rock_mat(Color("8a7a50")))
	for at in [al + Vector3(1.0, 0, 0.6), Vector3(5.6, 0, -3.6), Vector3(5.5, 0, 3.6), Vector3(-5.6, 0, 3.7), Vector3(0.8, 0, -3.7)]:
		_candles(at, 6, th[3])
	_drift(Color("e8d8b0"), 0.08, 26, 0.03)


## Iron Orchard: trees of rusted iron with spiked boughs and chains, a fence of spears, rust flakes falling.
func _room_orchard(th: Array) -> void:
	var rust := _rock_mat(Color("5a3420"))
	rust.metallic = 0.5
	rust.roughness = 0.75
	var iron := _rock_mat(Color("2c2826"))
	iron.metallic = 0.7
	iron.roughness = 0.5
	var spots := [_edge("back", 0.08, 0.2), _edge("back", 0.4, 0.1), _edge("back", 0.75, 0.3), _edge("left", 0.3, 0.3), _edge("left", 0.8, 0.2), _edge("front", 0.08, 0.2)]
	for at in spots:
		_iron_tree(at, rust, iron, _rng.randf_range(2.2, 3.4))
	for j in 20:
		var at := _edge("back", j / 19.0, -0.35)
		_mesh(_cyl(0.025, 0.03, 1.3), iron, at + Vector3(0, 0.65, 0))
		_mesh(_cyl(0.0, 0.06, 0.2, 4), iron, at + Vector3(0, 1.4, 0))
	_box(Vector3(11.4, 0.05, 0.05), _edge("back", 0.5, -0.35) + Vector3(0, 1.0, 0), iron)
	_box(Vector3(11.4, 0.05, 0.05), _edge("back", 0.5, -0.35) + Vector3(0, 0.3, 0), iron)
	for at in [Vector3(-5.5, 0, 3.6), Vector3(5.6, 0, -3.6)]:
		_brazier(at, iron, th[3])
	for j in 5:
		_pool(Vector3(_rng.randf_range(-5.0, 5.0), 0, 3.8 * (1.0 if j % 2 else -1.0) + _rng.randf_range(-0.2, 0.2)), _rng.randf_range(0.3, 0.5), Color("3a1c10"))
	_fall(Color("a0522a"), 40, 0.07, 0.0)


func _iron_tree(at: Vector3, rust: Material, iron: Material, h: float) -> void:
	var t := Node3D.new()
	t.position = at
	t.rotation.y = _rng.randf_range(0, TAU)
	_props_root.add_child(t)
	_mesh(_cyl(0.06, 0.15, h), rust, Vector3(0, h / 2.0, 0), Vector3.ZERO, t)
	for j in 6:
		var y := h * _rng.randf_range(0.4, 0.95)
		var ln := _rng.randf_range(0.6, 1.1)
		var b := Node3D.new()
		b.position = Vector3(0, y, 0)
		b.rotation = Vector3(0, TAU * j / 6.0 + _rng.randf_range(-0.3, 0.3), _rng.randf_range(0.8, 1.3))
		t.add_child(b)
		_mesh(_cyl(0.015, 0.04, ln), rust, Vector3(0, ln / 2.0, 0), Vector3.ZERO, b)
		for k in 2:
			_mesh(_cyl(0.0, 0.02, 0.18, 4), iron, Vector3(0, ln * (0.4 + k * 0.35), 0.06), Vector3(PI / 2.0, 0, 0), b)
		if j % 2 == 0:
			# a chain hanging from the bough, a hook at its end
			var hang := _rng.randf_range(0.4, 0.9)
			var c := _mesh(_cyl(0.012, 0.012, hang), iron, Vector3.ZERO, Vector3.ZERO, t)
			var tip := b.transform * Vector3(0, ln * 0.85, 0)
			c.position = tip - Vector3(0, hang / 2.0, 0)
			var hk := TorusMesh.new()
			hk.inner_radius = 0.04
			hk.outer_radius = 0.06
			_mesh(hk, iron, tip - Vector3(0, hang + 0.04, 0), Vector3(PI / 2.0, 0, 0), t)


## Throne of Ash: the empty throne on its dais, gold braziers either side, banners, heaps of gold, ash coming down.
func _room_throne(th: Array) -> void:
	var stone := _rock_mat(Color("4a4440"))
	var dark := _rock_mat(Color("2c2725"))
	var gold := _rock_mat(Color("c9a24a"))
	gold.metallic = 0.9
	gold.roughness = 0.3
	var cloth := _rock_mat(Color("5a1a16"))
	var d := Node3D.new()
	d.position = Vector3(2.4, 0, -4.45)   # on the far wall, facing into the room
	_props_root.add_child(d)
	for s in 3:
		_box(Vector3(2.6 - s * 0.5, 0.2, 2.0 - s * 0.4), Vector3(0, 0.1 + s * 0.2, -0.1 * s), stone if s % 2 == 0 else dark, d)
	_box(Vector3(1.0, 0.35, 0.8), Vector3(0, 0.78, -0.3), dark, d)
	_box(Vector3(1.0, 2.2, 0.18), Vector3(0, 1.7, -0.68), dark, d)
	for x in [-0.55, 0.55]:
		_box(Vector3(0.12, 0.35, 0.8), Vector3(x, 1.12, -0.3), gold, d)
		_mesh(_cyl(0.0, 0.08, 0.3), gold, Vector3(x * 0.85, 2.95, -0.68), Vector3.ZERO, d)
	_box(Vector3(1.06, 0.1, 0.22), Vector3(0, 2.8, -0.68), gold, d)
	_blob(0.13, 0.2, _rock_mat(Color("d9cfb8")), Vector3(0, 3.0, -0.66), d)
	_box(Vector3(0.7, 0.03, 1.0), Vector3(0, 0.62, 0.45), cloth, d)
	for at in [Vector3(0.6, 0, -3.7), Vector3(4.2, 0, -3.7)]:
		_brazier(at, gold, th[3])
	for j in 4:
		var at := _edge("back", 0.04 + j * 0.12, -0.1)
		_mesh(_cyl(0.035, 0.035, 3.0), dark, at + Vector3(0, 1.5, 0))
		_box(Vector3(0.6, 0.04, 0.04), at + Vector3(0, 2.9, 0), gold)
		_box(Vector3(0.55, 1.5, 0.03), at + Vector3(0, 2.1, 0.05), cloth)
		_box(Vector3(0.55, 0.1, 0.035), at + Vector3(0, 1.6, 0.05), gold)
	for j in 3:
		var at := _edge("left", 0.15 + j * 0.3, 0.4)
		_mesh(_cyl(0.035, 0.035, 3.0), dark, at + Vector3(0, 1.5, 0))
		_box(Vector3(0.04, 1.5, 0.55), at + Vector3(0.05, 2.1, 0), cloth)
		_box(Vector3(0.045, 0.1, 0.55), at + Vector3(0.05, 1.6, 0), gold)
	for at in [Vector3(-5.4, 0, -3.5), Vector3(5.5, 0, 3.6), Vector3(-5.6, 0, 3.5), Vector3(5.6, 0, -3.7)]:
		_blob(_rng.randf_range(0.35, 0.55), 0.4, gold, at)
		for j in 6:
			_mesh(_cyl(0.06, 0.06, 0.015), gold, at + Vector3(_rng.randf_range(-0.7, 0.7), 0.01, _rng.randf_range(-0.7, 0.7)), Vector3(_rng.randf_range(-0.3, 0.3), 0, _rng.randf_range(-0.3, 0.3)))
	_fall(Color("8a8480"), 45, 0.05, 0.0)
	_drift(th[3], 0.3, 18, 0.04)


## Vane Abbey: shelves of books along the walls, lecterns with open books, pools of spilt ink, pages in the air.
func _room_abbey(th: Array) -> void:
	var wood := _rock_mat(Color("2e2218"))
	var ink := Color("05070a")
	var books := [Color("5a1c1c"), Color("1c2a4a"), Color("2a3a1c"), Color("4a3a1c"), Color("2a2a2a")]
	for which in ["back", "left"]:
		var n := 5 if which == "back" else 3
		for j in n:
			var t := (j + 0.5) / n
			var at := _edge(which, t, 0.0)
			var s := Node3D.new()
			s.position = at
			s.rotation.y = 0.0 if which == "back" else PI / 2.0
			_props_root.add_child(s)
			_box(Vector3(1.8, 2.6, 0.45), Vector3(0, 1.3, -0.05), wood, s)
			for sh in 4:
				var y := 0.35 + sh * 0.6
				_box(Vector3(1.7, 0.05, 0.45), Vector3(0, y - 0.03, 0.02), wood, s)
				var x := -0.78
				while x < 0.75:
					var w := _rng.randf_range(0.06, 0.12)
					if _rng.randf() > 0.12:
						var bh := _rng.randf_range(0.32, 0.5)
						var b := _box(Vector3(w, bh, 0.3), Vector3(x + w / 2.0, y + bh / 2.0, 0.12), _rock_mat(books[_rng.randi() % books.size()]), s)
						if _rng.randf() < 0.08:
							b.rotation.z = 0.35
					x += w + 0.01
	for at in [Vector3(-5.4, 0, -3.4), Vector3(5.6, 0, 3.4), Vector3(-5.5, 0, 3.5)]:
		var l := Node3D.new()
		l.position = at
		l.rotation.y = _rng.randf_range(0, TAU)
		_props_root.add_child(l)
		_mesh(_cyl(0.06, 0.12, 1.0), wood, Vector3(0, 0.5, 0), Vector3.ZERO, l)
		var top := _box(Vector3(0.6, 0.05, 0.45), Vector3(0, 1.05, 0), wood, l)
		top.rotation.x = 0.4
		var pg := _box(Vector3(0.5, 0.02, 0.36), Vector3(0, 1.09, 0.02), _rock_mat(Color("d8d0b8")), l)
		pg.rotation.x = 0.4
		_candles(at + Vector3(0.5, 0, 0.3), 2, th[3], Color("2a2a26"))
	for j in 8:
		var at := Vector3(_rng.randf_range(-5.2, 5.2), 0, _rng.randf_range(-3.8, 3.8))
		_pool(at, _rng.randf_range(0.2, 0.55), ink)
	_candles(Vector3(5.5, 0, -3.6), 5, th[3], Color("2a2a26"))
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
	var stone := _rock_mat(Color("5a564e"))
	var dark := _rock_mat(Color("3b3833"))
	var moss := _rock_mat(Color("4a5040"))
	var wood := _rock_mat(Color("3a2a1c"))
	var bark := _rock_mat(Color("2a241e"))
	var iron := _rock_mat(Color("24242a"))
	iron.metallic = 0.6
	iron.roughness = 0.6
	var face := 45.0 * PI / 180.0   # turned to the viewer
	# --- the fire: a ring of stones, crossed logs, flames, embers and its light
	for j in 9:
		var a := TAU * j / 9.0
		var st := _box(Vector3(0.2, 0.13, 0.16), Vector3(cos(a) * 0.5, 0.06, sin(a) * 0.5), stone if j % 3 else dark)
		st.rotation = Vector3(_rng.randf_range(-0.2, 0.2), -a, _rng.randf_range(-0.2, 0.2))
	for j in 3:
		var lg := _mesh(_cyl(0.06, 0.07, 0.8), wood, Vector3(0, 0.1, 0), Vector3(PI / 2.0 - 0.25, TAU * j / 3.0, 0))
		lg.position += Vector3(cos(TAU * j / 3.0), 0, -sin(TAU * j / 3.0)) * 0.05
	var coals := _glow(Color("ff5a1a"), 2.2)
	_mesh(_cyl(0.3, 0.34, 0.04), coals, Vector3(0, 0.03, 0))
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
	q.material = qm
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
	var kit_tomb := Model.kits_on and _kit("crypt", Vector3(0, 0, -0.2), 0.0, 0.32, tomb) != null
	if kit_tomb:
		tomb.position = _g(6.3, 0.0)
		var tl := OmniLight3D.new()
		tl.light_color = Color("8fd0b0")
		tl.omni_range = 2.4
		tl.light_energy = 0.7
		tl.position = Vector3(0, 0.5, 1.8)
		tomb.add_child(tl)
		_kit("shrine_candles", _g(4.9, 1.1), face, 0.4)
		_kit("coffin_decorated", _g(4.6, -1.3), face + 0.4, 0.33)
	for _once in (0 if kit_tomb else 1):
		_tomb_built(tomb, stone, dark, iron)
	# --- graves in two loose rows on each side of the path to the tomb
	for side in [-1.0, 1.0]:
		for row in 2:
			for j in 3:
				var back := 4.0 + row * 1.05 + _rng.randf_range(-0.12, 0.12)
				var right: float = side * (1.5 + j * 0.85 + row * 0.3) + _rng.randf_range(-0.1, 0.1)
				_grave(_g(back, right), face + _rng.randf_range(-0.18, 0.18), [stone, dark, moss][_rng.randi() % 3])
	# --- the iron fence behind it all and up the sides
	var fence := Node3D.new()
	_props_root.add_child(fence)
	var spans := [[Vector2(6.6, -4.2), Vector2(6.6, 4.2)], [Vector2(6.6, -4.2), Vector2(3.0, -4.2)], [Vector2(6.6, 4.2), Vector2(3.0, 4.2)]]
	if Model.kits_on and KayKit.has_prop("fence"):
		for sp2 in spans:   # A2: the pack's iron fence, a span every 1.6, a broken one here and there
			var pa: Vector3 = _g(sp2[0].x, sp2[0].y)
			var pb: Vector3 = _g(sp2[1].x, sp2[1].y)
			var n := maxi(1, int(round(pa.distance_to(pb) / 1.6)))
			var yaw := atan2(pb.x - pa.x, pb.z - pa.z) - PI / 2.0
			for j in n:
				_kit("fence_broken" if _rng.randf() < 0.2 else "fence", pa.lerp(pb, (j + 0.5) / n), yaw, 0.4, fence)
			for c3 in [pa, pb]:
				_kit("fence_pillar", c3, yaw, 0.4, fence)
		spans = []
	for sp2 in spans:
		var a: Vector2 = sp2[0]
		var b: Vector2 = sp2[1]
		var n := int(a.distance_to(b) / 0.32)
		for j in n + 1:
			var c := a.lerp(b, float(j) / n)
			var at := _g(c.x, c.y)
			_box(Vector3(0.04, 1.1, 0.04), at + Vector3(0, 0.55, 0), iron, fence)
			_mesh(_cyl(0.0, 0.045, 0.14, 4), iron, at + Vector3(0, 1.17, 0), Vector3.ZERO, fence)
		var pa := _g(a.x, a.y)
		var pb := _g(b.x, b.y)
		for y in [0.25, 0.95]:
			var rail := _box(Vector3(0.03, 0.04, pa.distance_to(pb)), (pa + pb) / 2.0 + Vector3(0, y, 0), iron, fence)
			rail.look_at_from_position(rail.position, pb + Vector3(0, y, 0), Vector3.UP)
		for c2 in [a, b]:
			var at2 := _g(c2.x, c2.y)
			_box(Vector3(0.22, 1.4, 0.22), at2 + Vector3(0, 0.7, 0), stone, fence)
			_box(Vector3(0.28, 0.1, 0.28), at2 + Vector3(0, 1.45, 0), dark, fence)
	# --- dead trees and two lanterns on posts by the tomb path
	_dead_tree(_g(5.4, -2.5), bark, 2.8)
	_dead_tree(_g(6.0, 2.6), bark, 3.3)
	_dead_tree(_g(-3.4, 2.3), bark, 2.2)
	# --- up front: a grave dug and waiting, its earth heaped, a spade in it; a heap of bones by the path
	var dig := Node3D.new()
	dig.position = _g(-2.4, -1.3)
	dig.rotation.y = face + 0.2
	_props_root.add_child(dig)
	var earth := _rock_mat(Color("3a3026"))
	_box(Vector3(0.6, 0.02, 1.1), Vector3(0, 0.005, 0), _rock_mat(Color("0a0807")), dig)
	for e in [Vector3(-0.42, 0, 0), Vector3(0.42, 0, 0.1), Vector3(0, 0, -0.62)]:
		var heap := SphereMesh.new()
		heap.radius = 0.32
		heap.height = 0.3
		heap.radial_segments = 8
		heap.rings = 4
		_mesh(heap, earth, e, Vector3.ZERO, dig).scale = Vector3(1.0, 1.0, 1.5 if e.z == 0 else 1.0)
	var spade := Node3D.new()
	spade.position = Vector3(0.5, 0.0, -0.35)
	spade.rotation = Vector3(0.3, 0, -0.25)
	dig.add_child(spade)
	_mesh(_cyl(0.02, 0.02, 0.9), wood, Vector3(0, 0.55, 0), Vector3.ZERO, spade)
	_box(Vector3(0.18, 0.04, 0.04), Vector3(0, 1.0, 0), wood, spade)
	_box(Vector3(0.17, 0.24, 0.02), Vector3(0, 0.08, 0), iron, spade)
	var bone := _rock_mat(Color("cfc6ae"))
	var pile := _g(-2.0, 1.9)
	for j in 9:
		var bn := _mesh(_cyl(0.025, 0.03, _rng.randf_range(0.25, 0.45)), bone, pile + Vector3(_rng.randf_range(-0.25, 0.25), 0.04 + j * 0.012, _rng.randf_range(-0.25, 0.25)), Vector3(PI / 2.0, _rng.randf_range(0, TAU), _rng.randf_range(-0.2, 0.2)))
		bn.rotation.x = PI / 2.0 + _rng.randf_range(-0.2, 0.2)
	var skull := SphereMesh.new()
	skull.radius = 0.1
	skull.height = 0.18
	_mesh(skull, bone, pile + Vector3(0.05, 0.14, 0.02))
	for side in [-1.0, 1.0]:
		var at3 := _g(4.4, side * 0.75)
		_mesh(_cyl(0.04, 0.05, 1.5), iron, at3 + Vector3(0, 0.75, 0))
		_box(Vector3(0.2, 0.04, 0.04), at3 + Vector3(0, 1.48, 0), iron)
		var lamp := _box(Vector3(0.14, 0.2, 0.14), at3 + Vector3(0, 1.32, 0), _glow(Color("ffc870"), 3.0))
		lamp.rotation.y = face
		_light(at3 + Vector3(0, 1.4, 0), Color("ffb860"), 3.5)
	# flagstones of the path from the fire to the tomb's steps
	for j in 4:
		var sl := _box(Vector3(0.5, 0.03, 0.4), _g(3.6 + j * 0.5, _rng.randf_range(-0.06, 0.06)) + Vector3(0, 0.015, 0), stone)
		sl.rotation.y = face + _rng.randf_range(-0.15, 0.15)
	# low mist and slow motes over the graves
	_drift(Color("7f9a8c"), 0.05, 22, 0.035)


func _grave(at: Vector3, yaw: float, mat: Material) -> void:
	if Model.kits_on:   # A2: the Halloween pack's stones and crosses, some broken, on a mound of dug earth
		var k: String = ["gravestone", "gravemarker_A", "gravemarker_B", "grave_A", "grave_B", "grave_A_destroyed"][_rng.randi() % 6]
		var kg := _kit(k, at, yaw, 0.4)
		if kg:
			kg.rotation.z = _rng.randf_range(-0.08, 0.08)
			return
	var g := Node3D.new()
	g.position = at
	g.rotation.y = yaw
	g.rotation.z = _rng.randf_range(-0.1, 0.1)
	_props_root.add_child(g)
	var kind := _rng.randi() % 3
	var h := _rng.randf_range(0.45, 0.75)
	if kind == 2:   # a cross
		_box(Vector3(0.09, h + 0.2, 0.09), Vector3(0, (h + 0.2) / 2.0, 0), mat, g)
		_box(Vector3(0.36, 0.09, 0.09), Vector3(0, h * 0.85, 0), mat, g)
	else:   # a headstone, rounded at the top or square
		_box(Vector3(0.44, h, 0.12), Vector3(0, h / 2.0, 0), mat, g)
		if kind == 0:
			_mesh(_cyl(0.22, 0.22, 0.12), mat, Vector3(0, h, 0), Vector3(PI / 2.0, 0, 0), g)
	# the mound in front of it
	var mound := _box(Vector3(0.5, 0.08, 0.8), Vector3(0, 0.04, 0.5), _rock_mat(Color("2e2a22")), g)
	mound.rotation.x = 0.02


func _dead_tree(at: Vector3, mat: Material, h: float) -> void:
	if Model.kits_on and _kit("tree_dead_large" if h > 2.6 else "tree_dead_medium", at, _rng.randf_range(0, TAU), h / 4.2) != null:
		return
	var t := Node3D.new()
	t.position = at
	t.rotation.y = _rng.randf_range(0, TAU)
	_props_root.add_child(t)
	_mesh(_cyl(0.07, 0.16, h), mat, Vector3(0, h / 2.0, 0), Vector3(_rng.randf_range(-0.08, 0.08), 0, _rng.randf_range(-0.08, 0.08)), t)
	for j in 5:
		var y := h * _rng.randf_range(0.45, 0.95)
		var ln := _rng.randf_range(0.5, 1.1) * (1.2 - y / h)
		var b := Node3D.new()
		b.position = Vector3(0, y, 0)
		b.rotation = Vector3(0, TAU * j / 5.0 + _rng.randf_range(-0.4, 0.4), _rng.randf_range(0.6, 1.1))
		t.add_child(b)
		_mesh(_cyl(0.015, 0.045, ln), mat, Vector3(0, ln / 2.0, 0), Vector3.ZERO, b)
		var tw := Node3D.new()
		tw.position = Vector3(0, ln * 0.7, 0)
		tw.rotation.z = _rng.randf_range(-0.9, -0.5)
		b.add_child(tw)
		_mesh(_cyl(0.008, 0.02, ln * 0.5), mat, Vector3(0, ln * 0.25, 0), Vector3.ZERO, tw)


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


func slot_pos(side: String, row: String, i: int, n: int, start := -1, fm := FILE_MAX) -> Vector3:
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
	order.sort_custom(func(x, y): return absf(x - mid) < absf(y - mid) or (absf(x - mid) == absf(y - mid) and x > y))
	var file := start + fi
	# the file slants: the further back, the further out, so each one shows over the shoulder of the one in front
	var x := FRONT_X + file * FILE_STEP + (mid - float(order[j])) * SLANT
	var z := FIELD_Z + (float(order[j]) - mid) * RANK_STEP + (RANK_STEP * 0.5 if file % 2 == 1 and m < fm else 0.0)
	return Vector3(x if side == "foe" else -x, 0, z)


func layout(units: Array) -> Dictionary:
	# units: the dictionaries of one side; returns key -> position, front and back rows laid out apart. A side too
	# big for four files of four (a grown crypt's army) stands five deep instead.
	var out := {}
	var front := units.filter(func(u): return str(u.get("row", "f")) != "b")
	var back := units.filter(func(u): return str(u.get("row", "f")) == "b")
	var fm := FILE_MAX
	if _files(front.size()).size() + _files(back.size()).size() > 4:
		fm = FILE_MAX + 1
	var nf := _files(front.size(), fm).size()
	for i in front.size():
		out[str(front[i].key)] = slot_pos(str(front[i].get("side", "ally")), "f", i, front.size(), 0, fm)
	for i in back.size():   # the back row stands behind the front row's files (or at the front, if nobody is there)
		out[str(back[i].key)] = slot_pos(str(back[i].get("side", "ally")), "b", i, back.size(), maxi(1, nf) if nf > 0 else 0, fm)
	return out


## Brings the field in line with a state: new fighters rise, missing ones go, everyone else moves to their spot.
## R98: the day passes over the maps with the watches: a gold morning with three left, a pale noon with two,
## a red dusk with one and the moon when none are left. Inside a room or at the camp (-1) the room's own light.
const DAYLIGHT := {
	3: [Color("f0cc98"), 0.85, Vector3(-26, 75, 0), Color("5e5c54"), 0.84, Color("24221e")],
	2: [Color("e4e0d4"), 0.98, Vector3(-64, 20, 0), Color("5e6064"), 0.88, Color("262628")],
	1: [Color("f08a50"), 0.78, Vector3(-16, -70, 0), Color("524450"), 0.72, Color("24181c")],
	0: [Color("8090c0"), 0.46, Vector3(-52, 25, 0), Color("444a62"), 0.76, Color("0a0c14")],
}
var _day := -2
var _day_tw: Tween


func _daylight(w: int) -> void:
	if w >= 0:
		w = clampi(w, 0, 3)
	if w == _day:
		return
	var was := _day
	_day = w
	if _day_tw and _day_tw.is_valid():
		_day_tw.kill()
	if w < 0:   # back in a room or at the camp: its own light at once
		var th: Array = THEMES.get(_theme, THEMES[-1])
		var yard := _theme == -1
		_sun.light_color = Color("7f8db0") if yard else th[2]
		_sun.light_energy = 0.45 if yard else 0.75
		_sun.rotation_degrees = Vector3(-52, 25, 0)
		_env.ambient_light_color = _amb
		_env.ambient_light_energy = AMB_E
		_env.background_color = th[1]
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
	if _band and is_instance_valid(_band):
		_band.queue_free()
		_band = null
	var w: Dictionary = state.get("world", {})
	var sc := str(w.get("scene", "yard" if state.get("mode", "town") == "town" else "fight"))
	world.show_world(w, {"hero": state.get("hero", {}), "army": state.get("army", [])} if str(w.get("scene", "")) in ["valley", "town"] else {})
	var place := sc == "valley" or sc == "town"
	# R81: the maps are seen from high up: more of the night sky's light than the yard or a room gets
	_daylight(int(state.get("watches", 0)) if place and state.get("mode") == "town" else -1)
	_floor_root.visible = not place
	_props_root.visible = not place
	for fk in figures:
		figures[fk].visible = not place and fk != intro_key
	in_battle = str(state.get("mode", "town")) == "battle"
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
			elif animate_new:
				f.emerge()
				if not home and f.side == "ally":   # a raised one climbs out in the necromancer's green-violet fire
					Vfx.play(self, "wisp", pos[k] + Vector3(0, 0.55, 0), 1.5, Color(0.45, 1.0, 0.65, 0.85), 0.9)
		else:
			f.refresh(u)
			f.set_yard(home, _yard_look(k, pos[k]) if home else -pos[k])
			if f.home != pos[k]:
				f.home = pos[k]
				create_tween().tween_property(f, "position", pos[k], 0.35)
	for k in figures.keys():
		if not seen.has(k):
			var f: Figure = figures[k]
			figures.erase(k)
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
	_sync_lair(state, foes)


# R96: after a fight the fallen lie where the foes stood; raising one stands it up in a column of green light
var _fallen := {}   # corpse key -> {n: Node3D, rig, res: String}
var _fallen_root: Node3D


func _sync_fallen(state: Dictionary) -> void:
	if _fallen_root == null:
		_fallen_root = Node3D.new()
		add_child(_fallen_root)
	var sc: Dictionary = state.get("screens", {}) if state.get("screens") is Dictionary else {}
	var keys: Array = sc.keys().filter(func(k): return str(k).begins_with("corpse:") and sc[k] is Dictionary and sc[k].has("fallen"))
	keys.sort_custom(func(a, b): return int(str(a).get_slice(":", 1)) < int(str(b).get_slice(":", 1)))
	if figure_style != "models" or state.get("mode") == "town" or keys.is_empty():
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
	var ids: Array = []
	for i in keys.size():
		var d: Dictionary = sc[keys[i]]
		var k := str(d.fallen.get("id", keys[i]))   # the body's own id: the cards' numbers shift when one goes
		ids.append(k)
		var res := str(d.get("result", "")) if d.get("tried", false) else ""
		if not _fallen.has(k):
			@warning_ignore("integer_division")
			var at: Vector3 = downs[i].home if i < downs.size() else slot_pos("foe", "f" if i % 2 == 0 else "b", i / 2, (keys.size() + 1) / 2)
			_fallen[k] = _fallen_make(d, at, res)
		elif _fallen[k].res != res:
			_fallen_turn(k, res)
	for k in _fallen.keys():
		if not ids.has(k):
			_fallen_gone(k, false)


func _fallen_make(d: Dictionary, at: Vector3, res: String) -> Dictionary:
	var u: Dictionary = d.fallen
	var m: Array = u.get("mat", [])
	var col := Color(str(m[1])) if m.size() > 1 else Figure.kind_color(str(u.get("kind", "")), true)
	var rig = Model.new()
	rig.build(u, col, true)
	rig.set_process(false)
	rig.still()
	var n := Node3D.new()
	n.position = at
	n.scale = Vector3.ONE * (1.7 if u.get("boss", false) else 1.25)
	_fallen_root.add_child(n)
	var lie := Node3D.new()   # the rig lies on its back, head towards the back of the room
	lie.rotation = Vector3(-PI / 2.0, 0, 0.18)
	lie.position = Vector3(0, 0.12, rig.height * 0.5)
	lie.add_child(rig)
	n.add_child(lie)
	n.rotation.y = randf_range(-0.6, 0.6) + PI / 2.0
	var e := {"n": n, "rig": rig, "lie": lie, "res": ""}
	if res != "":   # seen already settled (a save reloaded on the raise screen): no show, just the end of it
		e.res = res
		if res == "raised":
			_stand(e, false)
		else:
			n.visible = false
	return e


func _fallen_turn(k: String, res: String) -> void:
	var e: Dictionary = _fallen[k]
	e.res = res
	var n: Node3D = e.n
	var at := n.global_position
	match res:
		"raised":
			_stand(e, true)
		"released":   # its spirit goes up; the body sinks
			_ghost_up(at, Color("c8c0ff"))
			_sink(n)
		"exploded":
			_ring_pulse(at + Vector3(0, 0.1, 0), Color("e0603a"), 1.2, 0.35)
			_sparks(at + Vector3(0, 0.3, 0), Color("c8604a"), 22, 2.2)
			shake(0.18)
			_sink(n, 0.2)
		_:   # failed, kept, taken: it crumbles to dust or is carried off
			_sparks(at + Vector3(0, 0.15, 0), Color("8a8070"), 14, 0.9)
			_sink(n)


## The raise: a column of green light, the body swings up to its feet and turns to its new master.
func _stand(e: Dictionary, shown: bool) -> void:
	var n: Node3D = e.n
	var lie: Node3D = e.lie
	var rig = e.rig
	if not shown:
		lie.rotation = Vector3.ZERO
		lie.position = Vector3.ZERO
		n.rotation.y = -PI / 2.0
		rig.set_process(true)
		return
	var at := n.global_position
	var col := MeshInstance3D.new()
	var cy := CylinderMesh.new()
	cy.top_radius = 0.5
	cy.bottom_radius = 0.6
	cy.height = 4.0
	col.mesh = cy
	var cm := _fxmat(Color("7dff9a"), 2.5, 0.0)
	col.material_override = cm
	add_child(col)
	col.global_position = at + Vector3(0, 2.0, 0)
	var tc := col.create_tween()
	tc.tween_property(cm, "albedo_color:a", 0.45, 0.25)
	tc.tween_interval(0.5)
	tc.tween_property(cm, "albedo_color:a", 0.0, 0.6)
	tc.tween_callback(col.queue_free)
	_ring_pulse(at + Vector3(0, 0.08, 0), Color("7dff9a"), 1.4, 0.5)
	_sparks(at + Vector3(0, 0.2, 0), Color("9dff8a"), 18, 2.4)
	var tw := lie.create_tween().set_parallel(true)
	tw.tween_property(lie, "rotation", Vector3.ZERO, 0.6).set_delay(0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(lie, "position", Vector3.ZERO, 0.6).set_delay(0.2)
	tw.tween_property(n, "rotation:y", -PI / 2.0, 0.5).set_delay(0.7)   # it turns to face you
	tw.chain().tween_callback(func(): rig.set_process(true))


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
	var n: Node3D = e.n
	if now or not is_instance_valid(n):
		if is_instance_valid(n):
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
		_ring.position = f.home + Vector3(0, 0.07, 0)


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
		_float_text(f.head_point() + Vector3(0, 0.2, 0), str(d) + (" weak" if e.get("w") == "weak" else ""), c, big, f.key)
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

func shake(amount: float, _t := 0.28) -> void:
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


func play(events: Array, speed := 1.0, on_log: Callable = Callable()) -> void:
	var beat := 0.3 / speed
	for ev in events:
		if ev.get("t") == "log":
			if on_log.is_valid():
				on_log.call(ev)
			continue
		if ev.get("t") == "sfx":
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
					await get_tree().create_timer(beat * 0.5).timeout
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
					await get_tree().create_timer(beat * 0.5).timeout
			"mhit", "hurt", "kit":
				var src: Figure = figures.get(by)
				if src and tgt:
					src.rim_flash()
					await _blow(src, tgt, beat)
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
				await get_tree().create_timer(beat * 0.55).timeout
			"ward", "mend":
				if tgt:
					tgt.flash(Color("e8e0c8"))
					if kind == "ward":
						_shell(tgt, Color("b8d0ff"))
						Vfx.play(self, "ring", tgt.global_position + Vector3(0, tgt._height * 0.5, 0), 1.8, Color(0.72, 0.82, 1.0, 0.7), 0.55)
					else:
						_motes(tgt, Color("e8d27a"))
						_ring_pulse(tgt.global_position, Color("9fe07a"), 0.5, 0.4)
						Vfx.play(self, "charge", tgt.global_position + Vector3(0, tgt._height * 0.5, 0), 1.6, Color("f0e08a"), 0.6, 0.3)
					_impact(k, tgt)
					await get_tree().create_timer(beat * 0.6).timeout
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
					await get_tree().create_timer(beat * 0.6).timeout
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
					await get_tree().create_timer(beat).timeout
			_:
				pass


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


func _fade_free(n: Node3D, m: StandardMaterial3D, t: float, grow := 1.0) -> void:
	var tw := n.create_tween().set_parallel(true)
	tw.tween_property(m, "albedo_color:a", 0.0, t).set_ease(Tween.EASE_IN)
	if grow != 1.0:
		tw.tween_property(n, "scale", n.scale * grow, t).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.chain().tween_callback(n.queue_free)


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
	q.material = m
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
	q.material = m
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
	q.material = qm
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
	if not _rich() or not Model.kits_on:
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
		var old: Node3D = _mess.pop_front()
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
func _blow(src: Figure, tgt: Figure, beat: float) -> void:
	var role := str(src.data.get("role", ""))
	var foe := src.side == "foe"
	match role:
		"hexer":
			src.cast()
			_missile(src.head_point(), tgt.head_point() - Vector3(0, 0.2, 0), Color("c8ff6a") if not foe else Color("c070ff"), beat * 0.5)
			await get_tree().create_timer(beat * 0.5).timeout
			_ring_pulse(tgt.global_position, Color("c8ff6a") if not foe else Color("c070ff"), 0.6, 0.35)
			Vfx.play(self, "vortex", tgt.head_point() - Vector3(0, 0.25, 0), 1.3, Color("c8ff6a") if not foe else Color("c070ff"), 0.45)
		"mender":
			src.cast()
			_missile(src.head_point(), tgt.head_point() - Vector3(0, 0.2, 0), Color("e8d27a"), beat * 0.45)
			await get_tree().create_timer(beat * 0.45).timeout
			Vfx.play(self, "stars", tgt.head_point() - Vector3(0, 0.25, 0), 1.0, Color("f0e08a"), 0.5)
		_:
			if src.is_ranged():   # R110: a bow or a crossbow looses from where it stands
				src.shoot(tgt.home, beat)
				var from := src.head_point() - Vector3(0, 0.35, 0)
				await get_tree().create_timer(beat * 0.12).timeout
				_missile(from, tgt.head_point() - Vector3(0, 0.3, 0), Color("d9cfb8") if not foe else Color("e0a080"), beat * 0.33, "arrow")
				await get_tree().create_timer(beat * 0.33).timeout
				_sparks(tgt.head_point() - Vector3(0, 0.3, 0), Color("e8d8b0"), 6, 0.8)
				Vfx.play(self, "hit", tgt.head_point() - Vector3(0, 0.3, 0), 1.0, Color("ffe8c0") if not foe else Color("ffa080"), 0.3)
				return
			src.lunge_to(tgt.home, beat)
			await get_tree().create_timer(beat * 0.45).timeout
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
	cam.rotation_degrees = Vector3(-24, 0, 0)   # low and close, from the side, so the limbs read
	_turn_overheads()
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
	q.material = m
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
	q.material = m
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
		var tw2 := create_tween()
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
func _kit(kit: String, pos: Vector3, yaw := 0.0, s := 0.55, parent: Node3D = null) -> Node3D:
	var n := KayKit.prop(kit)
	if n == null:
		return null
	n.position = pos
	n.rotation.y = yaw
	n.scale = Vector3.ONE * s
	(parent if parent else _props_root).add_child(n)
	return n


## The floor from the pack's flagstones (a few broken, a few with weeds in the cracks), each tile on its spot, its
## brightness taken from the plain floor's colours. Returns false when the pack is missing.
func _kit_floor(mm: MultiMesh, th: Array) -> bool:
	var kinds := ["floor_tile_small", "floor_tile_small_broken_A", "floor_tile_small_broken_B", "floor_tile_small_decorated"]
	if _theme in [0, 2, 4]:   # the warren, the barrow and the orchard are dug from earth, with a few old stones in it
		kinds = ["floor_dirt_small_A", "floor_dirt_small_B", "floor_tile_small_broken_A", "floor_tile_small_broken_B"]
	var meshes := []
	for k in kinds:
		var m := KayKit.prop_mesh(k)
		if m == null:
			return false
		meshes.append(m)
	var mat := StandardMaterial3D.new()
	mat.albedo_texture = load(KayKit.ROOT + "props/dungeon_texture.png")
	mat.albedo_color = Color(0.8, 0.77, 0.72).lerp(th[0].lightened(0.35), 0.5)
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 0.95
	var groups := [[], [], [], []]
	for i in mm.instance_count:
		var r := _rng.randf()
		var cut := [0.5, 0.9, 0.95] if _theme in [0, 2, 4] else [0.8, 0.88, 0.95]
		groups[0 if r < cut[0] else (1 if r < cut[1] else (2 if r < cut[2] else 3))].append(i)
	for g in 4:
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
			m2.set_instance_color(j, mm.get_instance_color(i))
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = m2
		mmi.material_override = mat
		_floor_root.add_child(mmi)
	return true


## Built rooms get the pack's stone walls behind the far edges: plain, arched, cracked and windowed bays with pillars
## between them; the tower and the abbey higher. The room's own furniture stands in front.
func _kit_walls(gate: int, th: Array) -> void:
	var s := 0.62
	var bays := ["wall", "wall_arched", "wall_cracked", "wall", "wall_window_closed", "wall_broken"]
	var tint := Color(1, 1, 1).lerp(th[0].lightened(0.4), 0.35)
	var wall_root := Node3D.new()
	_props_root.add_child(wall_root)
	for j in 5:   # along the back edge
		var x := -6.0 + j * 2.48 + 1.24
		_kit(bays[(j + gate) % bays.size()], Vector3(x, 0, -4.95), 0.0, s, wall_root)
	for j in 4:   # along the left edge
		var z := -4.95 + 1.24 + j * 2.48
		if z > 4.4:
			break
		_kit(bays[(j + gate + 3) % bays.size()], Vector3(-6.95, 0, z), PI / 2.0, s, wall_root)
	_kit("pillar", Vector3(-6.95, 0, -4.95), 0.0, s * 0.8, wall_root)
	for j in 4:
		_kit("pillar_decorated" if j % 2 == 0 else "pillar", Vector3(-6.0 + (j + 1) * 2.48, 0, -4.95), 0.0, s * 0.5, wall_root)
	var wm := StandardMaterial3D.new()   # one look for every wall piece, so their copies are drawn together
	wm.albedo_texture = load(KayKit.ROOT + "props/dungeon_texture.png")
	wm.albedo_color = tint
	wm.roughness = 0.95
	for n in wall_root.find_children("*", "MeshInstance3D", true, false):
		n.material_override = wm
	for at in [Vector3(-3.7, 1.55, -4.6), Vector3(3.7, 1.55, -4.6)]:   # torches on the wall
		_kit("torch_mounted", at, 0.0, 0.7)
		_light(at + Vector3(0, 0.4, 0.4), th[3], 5.0)


## The tomb built in code (before the art round, or without the packs).
func _tomb_built(tomb: Node3D, stone: Material, dark: Material, iron: Material) -> void:
	_box(Vector3(2.4, 0.12, 0.7), Vector3(0, 0.06, 1.05), stone, tomb)
	_box(Vector3(2.6, 0.12, 0.5), Vector3(0, 0.06, 1.3), dark, tomb)
	_box(Vector3(2.2, 1.9, 1.6), Vector3(0, 1.07, 0), stone, tomb)
	_box(Vector3(2.5, 0.16, 1.9), Vector3(0, 2.08, 0.05), dark, tomb)
	var roof := PrismMesh.new()
	roof.size = Vector3(2.5, 0.7, 1.9)
	_mesh(roof, dark, Vector3(0, 2.51, 0.05), Vector3.ZERO, tomb)
	for x in [-0.85, 0.85]:
		_mesh(_cyl(0.11, 0.13, 1.85), stone, Vector3(x, 1.05, 0.88), Vector3.ZERO, tomb)
	_box(Vector3(0.8, 1.3, 0.06), Vector3(0, 0.77, 0.81), _rock_mat(Color("120f0d")), tomb)
	_box(Vector3(0.7, 0.04, 0.02), Vector3(0, 0.95, 0.85), iron, tomb)
	_box(Vector3(0.03, 1.2, 0.02), Vector3(0, 0.77, 0.85), iron, tomb)
	var slit := _box(Vector3(0.5, 0.05, 0.02), Vector3(0, 0.16, 0.84), _glow(Color("8fd0b0"), 1.6), tomb)
	slit.name = "doorlight"
	_box(Vector3(0.06, 0.5, 0.06), Vector3(0, 3.0, 0.4), stone, tomb)
	_box(Vector3(0.3, 0.06, 0.06), Vector3(0, 3.1, 0.4), stone, tomb)
	var gl := OmniLight3D.new()
	gl.light_color = Color("8fd0b0")
	gl.omni_range = 2.2
	gl.light_energy = 0.6
	gl.position = Vector3(0, 0.4, 1.3)
	tomb.add_child(gl)


# ---------- Q1: Quaternius set dressing (Fantasy Props and Stylized Nature MegaKits, CC0, darkened on import)
const Q_ROOT := "res://art/quaternius/"
static var _qscenes := {}

func _qp(kit: String, pos: Vector3, yaw := 0.0, s := 0.55, parent: Node3D = null) -> Node3D:
	if not _qscenes.has(kit):
		var path := Q_ROOT + "props/" + kit + ".gltf"
		if not ResourceLoader.exists(path):
			path = Q_ROOT + "nature/" + kit + ".gltf"
		_qscenes[kit] = load(path) if ResourceLoader.exists(path) else null
	var ps: PackedScene = _qscenes[kit]
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	n.position = pos
	n.rotation.y = yaw
	n.scale = Vector3.ONE * s
	(parent if parent else _props_root).add_child(n)
	return n


## Things along the back wall (z), the left wall (x) and low clutter at the open edges, by place.
func _q_dress(gate: int, th: Array) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 7700 + gate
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
				_qp(green[r.randi() % green.size()], Vector3(cos(a) * d, 0, sin(a) * d), r.randf() * TAU, r.randf_range(0.18, 0.32))
			for i in 10:
				_qp(stones[r.randi() % stones.size()], Vector3(r.randf_range(-7, 7), 0, r.randf_range(-6, 6)), r.randf() * TAU, r.randf_range(0.4, 0.8))
			_qp("DeadTree_3", _g(8.6, -4.2), 0.4, 0.3)
			_qp("TwistedTree_2", _g(8.2, 4.8), 2.0, 0.17)
			_qp("DeadTree_1", _g(4.5, -6.8), 1.1, 0.28)
		0, 2, 4:   # earth: the warren's tunnels, the barrow's mound, the orchard's rows
			for i in 26:
				var p := _edge("back", r.randf(), r.randf_range(-0.4, 0.25)) if i % 2 == 0 else _edge("left", r.randf(), r.randf_range(-0.4, 0.25))
				_qp(green[r.randi() % green.size()] if gate != 2 else stones[r.randi() % stones.size()], p, r.randf() * TAU, r.randf_range(0.3, 0.45) if gate != 2 else 0.9)
			for i in 8:
				var p2 := _edge("front" if i % 2 == 0 else "right", r.randf(), r.randf_range(-0.6, -0.1))
				_qp(stones[r.randi() % stones.size()], p2, r.randf() * TAU, r.randf_range(0.5, 0.9))
			if gate == 0:
				_qp("Barrel", _edge("back", 0.08, -0.45), 0.3, 0.5)
				_qp("Crate_Wooden", _edge("left", 0.15, -0.4), 0.2, 0.5)
				_qp("Cage_Small", _edge("left", 0.55, -0.45), 0.8, 0.5)
				_qp("Bucket_Wooden_1", _edge("back", 0.3, -0.2), 0.0, 0.6)
			elif gate == 2:
				_qp("Rock_Medium_1", _edge("back", 0.05, -0.9), 0.4, 0.35)
				_qp("Rock_Medium_3", _edge("left", 0.7, -0.9), 1.4, 0.3)
				_qp("Chest_Wood", _edge("back", 0.62, -0.45), 0.1, 0.5)
				_qp("Coin_Pile", _edge("back", 0.66, 0.15), 0.4, 0.9)
			else:
				_qp("TwistedTree_1", _edge("back", 0.12, -1.3), 0.3, 0.14)
				_qp("TwistedTree_3", _edge("left", 0.75, -1.4), 1.9, 0.13)
				_qp("Mushroom_Laetiporus", _edge("left", 0.3, -0.3), 0.0, 0.35)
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
	if not _tall.has(kit):
		var ab := AABB()
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			var a: AABB = mi.transform * mi.mesh.get_aabb()
			ab = a if ab.size == Vector3.ZERO else ab.merge(a)
		_tall[kit] = maxf(0.02, ab.size.y)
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


func _a9_dress(gate: int, th: Array) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 9100 + gate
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
	var ps: PackedScene = load(Model.q_path("Bat")) if ResourceLoader.exists(Model.q_path("Bat")) else null
	if ps == null:
		return
	var n: Node3D = ps.instantiate()
	var m := StandardMaterial3D.new()
	m.albedo_color = Color("1b1715")
	m.roughness = 1.0
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		mi.material_override = m
	n.scale = Vector3.ONE * 0.1
	n.set_meta("live", true)
	_props_root.add_child(n)
	var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
	if ap and ap.has_animation("Bat_Flying"):
		ap.play("Bat_Flying")
		ap.seek(ph, true)
	_critters.append([n, "bat", ph, c, Vector3(rr, h, 0.75), c, null])


## A rat running to and fro between a and b, stopping now and then.
func _rat(a: Vector3, b: Vector3, ph: float) -> void:
	var ps: PackedScene = load(Model.q_path("Rat")) if ResourceLoader.exists(Model.q_path("Rat")) else null
	if ps == null:
		return
	var n: Node3D = ps.instantiate()
	n.scale = Vector3.ONE * 0.22
	n.set_meta("live", true)
	_props_root.add_child(n)
	var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
	if ap and ap.has_animation("walk"):
		ap.play("walk")
	_critters.append([n, "rat", ph, a, b, a, ap])


func _critters_step() -> void:
	var on := _rich()
	for i in range(_critters.size() - 1, -1, -1):
		var c: Array = _critters[i]
		var n: Node3D = c[0]
		if not is_instance_valid(n) or n.is_queued_for_deletion():
			_critters.remove_at(i)
			continue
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
	var th: Array = THEMES.get(_theme, THEMES[-1])
	if _theme != -1 and _theme > -2:
		_sun.light_color = th[2]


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
	var stone := _rock_mat(Color(th[0]).lightened(0.12))
	var dark := _rock_mat(Color(th[0]).darkened(0.35))
	# the dais and its ring of runes, flat on the floor so no foot sinks into it
	_mesh(_cyl(1.05, 1.12, 0.05, 24), dark, Vector3(at.x, 0.025, at.z), Vector3.ZERO, _lair)
	_mesh(_cyl(0.92, 0.92, 0.055, 24), stone, Vector3(at.x, 0.03, at.z), Vector3.ZERO, _lair)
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
		_lair_fire(c + Vector3(s * 1.75, 0, 0.35), cols[1], unlit)
	# a shaft of light from high above onto the dais
	_lair_spot = SpotLight3D.new()
	_lair_spot.light_color = _lair_col.lerp(Color(1, 1, 1), 0.35)
	_lair_spot.spot_range = 9.0
	_lair_spot.spot_angle = 16.0
	_lair_spot.light_energy = 0.0 if unlit else 2.2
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


## A tall fire on an iron stand: hidden (and its light out) until the boss's entrance lights it.
func _lair_fire(p: Vector3, fire: Color, unlit: bool) -> void:
	var iron := _rock_mat(Color("1c1a18"))
	iron.metallic = 0.6
	if Model.kits_on and _kit("pillar_decorated", p, 0.0, 0.55, _lair) != null:
		pass
	else:
		_mesh(_cyl(0.16, 0.2, 1.6), _rock_mat(Color("2e2a26")), p + Vector3(0, 0.8, 0), Vector3.ZERO, _lair)
	var top := p + Vector3(0, 1.75 if Model.kits_on else 1.6, 0)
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
	var earth := _rock_mat(Color("2e281e"))
	_blob(1.25, 1.5, earth, c + Vector3(0, 0.05, -0.2), _lair)
	_blob(0.8, 1.1, _rock_mat(Color("3a3226")), c + Vector3(-0.9, 0.0, 0.1), _lair)
	_blob(0.7, 0.9, _rock_mat(Color("3a3226")), c + Vector3(0.95, 0.0, 0.0), _lair)
	var bones := ["bone_A", "bone_B", "bone_C", "ribcage", "skull"]
	for j in 22:
		var a := r.randf_range(PI * 0.9, PI * 2.1)
		var rr := r.randf_range(0.5, 1.5)
		var p := c + Vector3(cos(a) * rr, 0, -0.2 + sin(a) * rr * 0.6)
		p.y = maxf(0.02, 0.6 - rr * 0.4)
		if _kh(bones[j % bones.size()], p, r.randf_range(0, TAU), A9_H.get(bones[j % bones.size()], 0.1) * 1.4, _lair) == null:
			_box(Vector3(0.3, 0.05, 0.05), p, _rock_mat(Color("d8ccb0")), _lair).rotation.y = r.randf_range(0, PI)
	for j in 5:   # the crown: skulls round the top of the heap
		var a := TAU * j / 5.0
		_kh("skull", c + Vector3(cos(a) * 0.35, 0.72, -0.2 + sin(a) * 0.3), a + PI, 0.24, _lair)
	var eye := _glow(Color("ff3a20"), 3.5)
	for j in 9:
		var p := c + Vector3(r.randf_range(-2.2, 2.2), r.randf_range(0.3, 1.4), -0.95)
		for s in [-1.0, 1.0]:
			_blob(0.045, 0.05, eye, p + Vector3(0.055 * s, 0, 0), _lair)


## Crypt Warden: a great iron gate on the drowned wall, chains across it, upright coffins at its sides, keys on a ring.
func _lair_crypt(c: Vector3, _r: RandomNumberGenerator) -> void:
	var iron := _rock_mat(Color("23292a"))
	iron.metallic = 0.7
	var stone := _rock_mat(Color("3e4846"))
	_box(Vector3(0.45, 2.9, 0.45), c + Vector3(-1.05, 1.45, -0.5), stone, _lair)
	_box(Vector3(0.45, 2.9, 0.45), c + Vector3(1.05, 1.45, -0.5), stone, _lair)
	_box(Vector3(2.6, 0.4, 0.5), c + Vector3(0, 3.0, -0.5), stone, _lair)
	for j in 7:   # the bars
		_mesh(_cyl(0.035, 0.035, 2.75), iron, c + Vector3(-0.75 + j * 0.25, 1.4, -0.5), Vector3.ZERO, _lair)
	for y in [0.6, 1.9]:
		_box(Vector3(1.7, 0.08, 0.06), c + Vector3(0, y, -0.47), iron, _lair)
	for j in 2:   # chains hanging across the bars
		var ch := _qp("Chain_Coil", c + Vector3(-0.3 + j * 0.6, 1.2, -0.35), j * 1.3, 0.5, _lair)
		if ch == null:
			_box(Vector3(1.0, 0.05, 0.05), c + Vector3(0, 1.3 + j * 0.2, -0.4), iron, _lair).rotation.z = 0.25 - j * 0.5
	_kit("keyring_hanging", c + Vector3(1.05, 1.7, -0.22), 0.0, 0.6, _lair)
	for s in [-1.0, 1.0]:
		var cf := _kit("coffin_decorated", c + Vector3(s * 1.55, 1.0, -0.55), 0.0, 0.45, _lair)
		if cf:
			cf.rotation = Vector3(PI / 2.0 - 0.12, 0, 0)
		else:
			_box(Vector3(0.6, 1.8, 0.3), c + Vector3(s * 1.55, 0.9, -0.5), stone, _lair)
	_pool(c + Vector3(0, 0, 0.6), 1.2, Color("2a5a5a"), 0.55)


## Ember Knight: a forge-altar of black stone, a pit of embers before it, the knight's broken arms on a stand.
func _lair_barrow(c: Vector3, r: RandomNumberGenerator) -> void:
	var black := _rock_mat(Color("1e1816"))
	_box(Vector3(2.2, 0.9, 0.9), c + Vector3(0, 0.45, -0.4), black, _lair)
	_box(Vector3(2.4, 0.12, 1.0), c + Vector3(0, 0.95, -0.4), _rock_mat(Color("2e2420")), _lair)
	_qp("WeaponStand", c + Vector3(-0.55, 1.0, -0.45), 0.0, 0.55, _lair)
	_kh("sword_shield_broken", c + Vector3(0.5, 1.0, -0.4), 0.4, 0.35, _lair)
	var pit := _mesh(_cyl(0.85, 0.85, 0.02, 20), _glow(Color("ff5a1a"), 2.2), c + Vector3(0, 0.012, 0.75), Vector3.ZERO, _lair)
	pit.scale = Vector3(1.3, 1, 0.55)
	for j in 10:
		_blob(r.randf_range(0.08, 0.16), 0.1, _rock_mat(Color("2a1a14")), c + Vector3(r.randf_range(-1.0, 1.0), 0.03, 0.75 + r.randf_range(-0.35, 0.35)), _lair)
	for s in [-1.0, 1.0]:   # banners scorched at the hem
		_box(Vector3(0.5, 1.6, 0.03), c + Vector3(s * 1.0, 2.2, -0.88), _rock_mat(Color("3a1410")), _lair)
		_box(Vector3(0.5, 0.12, 0.035), c + Vector3(s * 1.0, 1.45, -0.87), _glow(Color("ff6a2a"), 1.6), _lair)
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
	q.material = m
	p.mesh = q
	_lair.add_child(p)


## Bishop of Teeth: a high altar under a tall red window, candles crowding it, a lectern with the book of hymns.
func _lair_cathedral(c: Vector3, _r: RandomNumberGenerator) -> void:
	var stone := _rock_mat(Color("4a4642"))
	var win := _glow(Color("a02a20"), 1.4)
	_box(Vector3(0.9, 3.2, 0.05), c + Vector3(0, 2.4, -0.95), win, _lair)   # the window's glass
	for x in [-0.5, 0.5]:
		_box(Vector3(0.12, 3.4, 0.12), c + Vector3(x, 2.4, -0.92), stone, _lair)
	_mesh(_cyl(0.5, 0.5, 0.12, 12), stone, c + Vector3(0, 4.05, -0.92), Vector3(PI / 2.0, 0, 0), _lair)
	for y in [1.4, 2.4, 3.3]:
		_box(Vector3(0.9, 0.06, 0.08), c + Vector3(0, y, -0.9), stone, _lair)
	if _kh("kn/altar-stone", c + Vector3(0, 0, -0.2), 0.0, 0.8, _lair) == null:
		_box(Vector3(1.6, 0.8, 0.7), c + Vector3(0, 0.4, -0.2), stone, _lair)
	for x in [-0.6, 0.0, 0.6]:
		_kh("candle_triple", c + Vector3(x, 0.8, -0.25), randf() * TAU, 0.3, _lair)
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
	var tree := _qp("TwistedTree_1", c + Vector3(0, 0, -0.5), 0.6, 1.6, _lair)
	var bark := _rock_mat(Color("2a1e16"))
	if tree == null:
		_mesh(_cyl(0.25, 0.45, 3.0), bark, c + Vector3(0, 1.5, -0.5), Vector3.ZERO, _lair)
	for j in 6:   # roots reaching out over the floor toward the dais
		var a := PI * (0.15 + 0.7 * j / 5.0)
		var root := _mesh(_cyl(0.04, 0.12, 1.6), bark, c + Vector3(cos(a) * 0.8, 0.06, -0.5 + sin(a) * 0.8), Vector3(PI / 2.0, 0, 0), _lair)
		root.rotation = Vector3(PI / 2.0 - 0.08, -a + PI / 2.0, 0)
	for j in 3:
		var p := c + Vector3(-1.1 + j * 1.1, 2.0 + r.randf_range(-0.3, 0.3), -0.3)
		_box(Vector3(0.02, 0.6, 0.02), p + Vector3(0, 0.5, 0), _rock_mat(Color("3a3028")), _lair)
		if _qp("Cage_Small", p - Vector3(0, 0.3, 0), r.randf_range(0, TAU), 0.5, _lair) == null:
			_box(Vector3(0.4, 0.5, 0.4), p, _rock_mat(Color("2a2420")), _lair)
	var fruit := _glow(Color("d0602a"), 2.6)
	for j in 9:
		_blob(0.07, 0.12, fruit, c + Vector3(r.randf_range(-1.4, 1.4), r.randf_range(1.6, 2.9), r.randf_range(-0.9, 0.0)), _lair)


## Pale Sovereign: the room's own throne stands behind; the lair adds a chandelier, banners and heaps of coin.
func _lair_throne(c: Vector3, r: RandomNumberGenerator) -> void:
	if _qp("Chandelier", c + Vector3(-0.4, 3.3, 0.2), 0.0, 0.8, _lair) != null:
		var l := OmniLight3D.new()
		l.light_color = Color("ffcf70")
		l.omni_range = 4.0
		l.light_energy = 0.8
		l.position = c + Vector3(-0.4, 2.8, 0.2)
		_lair.add_child(l)
	for s in [-1.0, 1.0]:
		_kh("banner_red", c + Vector3(s * 1.2, 0, -0.75), 0.0, 2.6, _lair)
		_qp("Coin_Pile", c + Vector3(s * 0.85, 0, 0.45), r.randf_range(0, TAU), 0.6, _lair)
	var carpet := _rock_mat(Color("5a1a16"))
	_box(Vector3(0.9, 0.01, 2.6), c + Vector3(-0.4, 0.008, 1.4), carpet, _lair)
	_box(Vector3(0.06, 0.012, 2.6), c + Vector3(-0.83, 0.009, 1.4), _rock_mat(Color("c9a24a")), _lair)
	_box(Vector3(0.06, 0.012, 2.6), c + Vector3(0.03, 0.009, 1.4), _rock_mat(Color("c9a24a")), _lair)


## The Hunger (Vane Abbey): a well of ink in the floor, open books on lecterns round it, scrolls trailing into it.
func _lair_abbey(c: Vector3, r: RandomNumberGenerator) -> void:
	var ink := StandardMaterial3D.new()
	ink.albedo_color = Color("030405")
	ink.metallic = 0.6
	ink.roughness = 0.04
	_mesh(_cyl(1.0, 1.0, 0.02, 24), ink, c + Vector3(0, 0.012, 0.0), Vector3.ZERO, _lair).scale = Vector3(1.3, 1, 0.8)
	var rim := _rock_mat(Color("2a2a26"))
	for j in 14:
		var a := TAU * j / 14.0
		_box(Vector3(0.3, 0.12, 0.16), c + Vector3(cos(a) * 1.3, 0.06, sin(a) * 0.82), rim, _lair).rotation.y = -a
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
	q.material = m
	p.mesh = q
	_lair.add_child(p)


## Anywhere else (the Tower, the Rift, a siege): an altar of black stone with skulls and candles on it.
func _lair_altar(c: Vector3, _r: RandomNumberGenerator) -> void:
	if _kh("kn/altar-stone", c + Vector3(0, 0, -0.2), 0.0, 0.8, _lair) == null:
		_box(Vector3(1.6, 0.8, 0.7), c + Vector3(0, 0.4, -0.2), _rock_mat(Color("221e1c")), _lair)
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
	_lair_tw.tween_property(_lair_spot, "light_energy", 2.2 * on, t)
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


## Waits t seconds of real time, or less if the player clicked to skip the entrance.
func _iw(t: float) -> void:
	var end := Time.get_ticks_msec() + int(t * 1000.0)
	while Time.get_ticks_msec() < end and not _skip:
		await get_tree().process_frame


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
	var size0 := cam_size
	var focus0 := cam_focus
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
	await cam_move(focus0, size0, 0.6 if not _skip else 0.25)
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
	q.material = m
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
