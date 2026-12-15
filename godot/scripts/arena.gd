extends Node3D
## The isometric field: a worn stone floor under an orthographic camera, lit per gate, with your side on the left and
## the foes on the right, each in a front and a back row as the rules place them. It only draws what the rules say.

const Figure = preload("res://scripts/figure.gd")
const World = preload("res://scripts/world.gd")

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
var _theme := -2
var _rng := RandomNumberGenerator.new()
var _torches: Array[OmniLight3D] = []
var _t := 0.0
var world: Node3D
var _tex := {}   # icon key -> Texture2D: the game's own creature art
var _bobbers: Array = []   # [node, base y, phase]: the Rift's floating stones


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
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.rotation_degrees = Vector3(-35.264, 45, 0)   # true isometric
	cam.near = 1.0
	cam.far = 120.0
	add_child(cam)

	var we := WorldEnvironment.new()
	_env = Environment.new()
	_env.background_mode = Environment.BG_COLOR
	_env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	_env.ambient_light_energy = 0.55
	_env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	_env.glow_enabled = true
	_env.glow_intensity = 0.6
	_env.glow_bloom = 0.08
	_env.fog_enabled = true
	_env.fog_density = 0.012
	we.environment = _env
	add_child(we)

	_sun = DirectionalLight3D.new()
	_sun.rotation_degrees = Vector3(-52, 25, 0)
	_sun.light_energy = 0.75
	_sun.shadow_enabled = true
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
	rm.albedo_color = Color("e04a2a")
	rm.emission_enabled = true
	rm.emission = Color("e04a2a")
	rm.emission_energy_multiplier = 2.0
	_ring.material_override = rm
	_ring.visible = false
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
var _view_size := 11.0
var _view_off := Vector2.ZERO
var ui_bottom := 0.0   # how much taller than usual the action bar stands: the fight moves up by half of it
var _zoom := 1.0   # the player's own zoom (mouse wheel), on top of each view's size


func set_ui_bottom(px: float) -> void:
	if absf(px - ui_bottom) < 1.0:
		return
	ui_bottom = px
	if _view == "fight" or _view == "yard":
		set_view(11.0, Vector2(-190, 30 - ui_bottom / 2.0))


func zoom_by(f: float) -> void:
	_zoom = clampf(_zoom * f, 0.55, 1.4)
	set_view(_view_size, _view_off)


func set_view(size: float, offset_px: Vector2) -> void:
	_view_size = size
	_view_off = offset_px
	size *= _zoom
	cam.size = size
	var px := size / 900.0
	cam.position = Vector3(0, 0.6, 0) + cam.basis.z * 40.0 - cam.basis.x * offset_px.x * px + cam.basis.y * offset_px.y * px


func _process(dt: float) -> void:
	_t += dt
	_ring.rotation.y += dt * 1.2
	for i in _torches.size():
		_torches[i].light_energy = 1.4 + 0.25 * sin(_t * 7.0 + i * 1.7) + 0.12 * sin(_t * 13.0 + i)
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
	_env.fog_light_color = th[1].lightened(0.05)
	_sun.light_color = th[2]
	for c in _floor_root.get_children():
		c.queue_free()
	for c in _props_root.get_children():
		c.queue_free()
	_torches.clear()
	_bobbers.clear()
	_rng.seed = 7919 * (gate + 3)
	var stone := StandardMaterial3D.new()
	stone.albedo_color = th[0]
	stone.roughness = 0.95
	var tile := BoxMesh.new()
	tile.size = Vector3(TILE * 0.96, 0.25, TILE * 0.96)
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
			mm.set_instance_color(i, Color(k, k, k))
			if gate == 10 and _rng.randf() < 0.22:
				cracks.append(p + Vector3(0, 0.128, 0))
			i += 1
	stone.vertex_color_use_as_albedo = true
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
		_: _add_props(th)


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


func _box(size: Vector3, pos: Vector3, mat: Material, parent: Node3D = null) -> MeshInstance3D:
	var b := BoxMesh.new()
	b.size = size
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
	var wx := -COLS / 2.0 - 0.6
	# the curtain wall along the far left edge, with merlons on top and a gatehouse in the middle
	for z in range(-ROWS / 2, ROWS / 2 + 1):
		if absi(z) <= 1:
			continue
		_box(Vector3(0.9, 2.4, 1.0), Vector3(wx, 1.2, z), wall)
		if z % 2 == 0:
			_box(Vector3(0.9, 0.4, 0.55), Vector3(wx, 2.6, z), wall)
	for z in [-1.6, 1.6]:
		_box(Vector3(1.3, 3.4, 1.1), Vector3(wx, 1.7, z), wall)
		_box(Vector3(1.3, 0.45, 0.4), Vector3(wx, 3.6, z - 0.3), wall)
		_box(Vector3(1.3, 0.45, 0.4), Vector3(wx, 3.6, z + 0.3), wall)
	_box(Vector3(1.0, 0.6, 2.2), Vector3(wx, 2.6, 0), wall)
	_box(Vector3(0.2, 2.2, 2.0), Vector3(wx + 0.2, 1.1, 0), wood)
	for z in [-0.6, 0.0, 0.6]:
		_box(Vector3(0.24, 2.2, 0.07), Vector3(wx + 0.32, 1.1, z), iron)
	# the back wall: a lower rampart with a walk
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


# ---------- the fighters
## Where a unit stands: your side on the left (-X), the foes on the right (+X); the front rows face each other.
func slot_pos(side: String, row: String, i: int, n: int) -> Vector3:
	var x := 0.0
	if side == "foe":
		x = 1.6 if row == "f" else 3.6
	else:
		x = -1.6 if row == "f" else -3.6
	var spread := minf(1.25, 6.4 / maxf(1.0, n))
	var z := (i - (n - 1) / 2.0) * spread
	return Vector3(x, 0, z)


func layout(units: Array) -> Dictionary:
	# units: the dictionaries of one side; returns key -> position, front and back rows laid out apart
	var out := {}
	for row in ["f", "b"]:
		var line := units.filter(func(u): return str(u.get("row", "f")) == row)
		for i in line.size():
			out[str(line[i].key)] = slot_pos(str(line[i].get("side", "ally")), row, i, line.size())
	return out


## Brings the field in line with a state: new fighters rise, missing ones go, everyone else moves to their spot.
func sync(state: Dictionary, animate_new := true) -> void:
	var w: Dictionary = state.get("world", {})
	var sc := str(w.get("scene", "yard" if state.get("mode", "town") == "town" else "fight"))
	world.show_world(w)
	var place := sc == "valley" or sc == "town"
	_floor_root.visible = not place
	_props_root.visible = not place
	for f in figures.values():
		f.visible = not place
	if sc != _view:
		_view = sc
		match sc:
			"valley":
				set_view(18.0, Vector2(-240, 10))
			"town":
				set_view(16.5, Vector2(-250, -10))
			_:
				set_view(11.0, Vector2(-190, 30 - ui_bottom / 2.0))
	if place:
		set_target("")
		return
	var units: Array = []
	if state.has("hero"):
		units.append(state.hero)
	units.append_array(state.get("army", []))
	var foes: Array = state.get("foes", []) if state.get("mode", "town") != "town" else []
	var pos := layout(units)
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
			if animate_new:
				f.emerge()
		else:
			f.refresh(u)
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
	var tk = state.get("target")
	set_target(str(tk) if tk != null and state.get("mode") == "battle" else "")
	# R71: who each foe means to strike: a mark on the one aimed at, a line on hovering the foe
	_aims = {}
	var count := {}
	if state.get("mode") == "battle":
		for e in foes:
			var it = e.get("intent")
			if it is Dictionary and it.get("tk") != null and float(e.get("hp", 0)) > 0:
				_aims[str(e.key)] = str(it.tk)
				count[str(it.tk)] = int(count.get(str(it.tk), 0)) + 1
	for k in figures:
		figures[k].set_threat(int(count.get(k, 0)))
		if state.get("mode") != "battle":
			figures[k].clear_intent()
	_aim_line.visible = false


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


func set_target(k: String) -> void:
	target_key = k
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
		var d := int(e.get("d", 0))
		if d > 0:
			var big := float(d) >= 0.25 * maxf(1.0, float(f.data.get("max", 1)))
			_float_text(f.head_point(), str(d) + (" weak" if e.get("w") == "weak" else ""), Color("ff6a4a"), big)
			if big:
				shake(0.05)
		var h := int(e.get("h", 0))
		if h > 0:
			_float_text(f.head_point() + Vector3(0, 0.3, 0), "+" + str(h), Color("9fe07a"))
	if strong:
		shake(0.1)


var _shake_tw: Tween

func shake(amount: float, t := 0.28) -> void:
	if _shake_tw: _shake_tw.kill()
	_shake_tw = create_tween()
	var steps := 6
	for i in steps:
		var f := amount * (1.0 - float(i) / steps)
		_shake_tw.tween_property(cam, "h_offset", randf_range(-f, f), t / steps)
		_shake_tw.parallel().tween_property(cam, "v_offset", randf_range(-f, f), t / steps)
	_shake_tw.tween_property(cam, "h_offset", 0.0, 0.05)
	_shake_tw.parallel().tween_property(cam, "v_offset", 0.0, 0.05)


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
					if kind == "strike":
						hero.lunge_to(tgt.home, beat)
					else:
						hero.cast()
						_bolt(hero.head_point(), tgt.head_point(), Color("7dff9a") if kind != "ult" else Color("e8d27a"), beat)
					await get_tree().create_timer(beat * 0.5).timeout
					tgt.flash()
					_impact(k, tgt, kind == "ult")
					await get_tree().create_timer(beat * 0.5).timeout
			"mhit", "hurt", "kit":
				var src: Figure = figures.get(by)
				if src and tgt:
					src.lunge_to(tgt.home, beat)
					await get_tree().create_timer(beat * 0.45).timeout
				if tgt:
					tgt.flash()
					_impact(k, tgt, kind == "kit" and by != "" and by != "p" and figures.has(by) and figures[by].data.get("boss", false))
				await get_tree().create_timer(beat * 0.55).timeout
			"ward", "mend":
				if tgt:
					tgt.flash(Color("e8e0c8"))
					_impact(k, tgt)
					await get_tree().create_timer(beat * 0.6).timeout
			"death":
				if tgt and not tgt.down:
					_impact(k, tgt)
					tgt.fall()
					shake(0.12 if tgt.data.get("boss", false) else 0.06)
					await get_tree().create_timer(beat * 0.6).timeout
			"boss", "phase", "charge":
				if tgt:
					tgt.flash(Color("ff3a1a"))
					shake(0.08)
					await get_tree().create_timer(beat).timeout
			_:
				pass


func numbers(fx: Dictionary) -> void:
	for k in fx.keys():
		var f: Figure = figures.get(str(k))
		if f == null or _shown.has(str(k)):
			continue
		var d := int(fx[k].get("d", 0))
		var h := int(fx[k].get("h", 0))
		if d > 0:
			_float_text(f.head_point(), str(d) + (" weak" if fx[k].get("w") == "weak" else ""), Color("ff6a4a"))
		if h > 0:
			_float_text(f.head_point() + Vector3(0, 0.3, 0), "+" + str(h), Color("9fe07a"))


func _float_text(at: Vector3, txt: String, c: Color, big := false) -> void:
	var l := Label3D.new()
	l.text = txt
	l.font_size = 64 if big else 44
	var f: Font = preload("res://scripts/gothic.gd").heading_font()
	if f:
		l.font = f
	l.pixel_size = 0.006
	l.modulate = c
	l.outline_size = 10
	l.outline_modulate = Color(0, 0, 0, 0.95)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = true
	l.render_priority = 8
	l.outline_render_priority = 7
	add_child(l)
	l.global_position = at
	l.scale = Vector3.ONE * 0.4
	var tw := l.create_tween().set_parallel(true)
	tw.tween_property(l, "scale", Vector3.ONE, 0.16).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)   # pops, then rises
	tw.tween_property(l, "position:x", l.position.x + randf_range(-0.25, 0.25), 1.1)
	tw.tween_property(l, "position:y", l.position.y + 0.9, 1.1).set_ease(Tween.EASE_OUT)
	tw.tween_property(l, "modulate:a", 0.0, 1.1).set_delay(0.4)
	tw.chain().tween_callback(l.queue_free)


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
