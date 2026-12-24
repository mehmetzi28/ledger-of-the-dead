extends "res://scripts/night_place.gd"
## The Ashen Barrow by night: chambers of great burnt stones in a ring round the last fire. The heat in the cracks
## answers your lantern, the floor breathes when it is dark, and the Ember Knight carries his own light.

const HEAT := Color("ff5a1a")
const KINDS := {"Ash Husk": ["vanguard", "stone"], "Barrow Wight": ["striker", "spirit"], "Pyre Witch": ["mender", "cloth"]}

var _cracks: StandardMaterial3D
var _embers: CPUParticles3D
var _deep: OmniLight3D       # the glow that comes up through the floor where you stand
var _breath: AudioStreamPlayer
var _breath_in := 2.0
var _stir := 0               # how near the sleeper is to waking, 0 to 3
var _band := 0
var _shake := 0.0


func _init() -> void:
	spot = [Vector2i(0, 4), Vector2i(6, 4), Vector2i(6, -4), Vector2i(12, 4), Vector2i(12, -4), Vector2i(18, 4), Vector2i(18, -4), Vector2i(24, 0), Vector2i(12, 0)]
	turns = {"5-7": [Vector2i(24, 4)], "6-7": [Vector2i(24, -4)]}
	lanes = [[spot[0], spot[1]], [spot[1], spot[2]], [spot[1], spot[3]], [spot[2], spot[4]], [spot[3], spot[5]], [spot[4], spot[6]], [spot[5], spot[6]],
		[spot[5], turns["5-7"][0]], [turns["5-7"][0], spot[7]], [spot[6], turns["6-7"][0]], [turns["6-7"][0], spot[7]], [spot[3], spot[8]], [spot[4], spot[8]]]
	rubble = {"west": [Vector2i(6, 0), 0.0], "south": [Vector2i(12, 2), 0.0], "north": [Vector2i(12, -2), 0.0], "east": [Vector2i(22, 4), PI / 2.0]}
	ground = Color("5c4a3c")
	sky = Color("9a7458")
	sky_light = 0.6
	ambience = {"wind": 0.3, "fire": 0.35}
	floors = ["dirt", "dirt_stony", "flags_gone", "flags_split"]
	hunter_unit = {"kind": "The Ember Knight", "key": "emberknight", "boss": true, "role": "reaper", "mat": ["metal", "#6a5850"]}
	hunter_size = 1.2
	hunter_lamp = Color("ff7a2a")
	hunter_sound = "ember"
	stair_at = Vector3(-3.6, 1.4, -1.6)
	arch = "barrow_door"
	pit_side = "pit_side_earth"
	shapes = {
		"mouth": ["#####", "#####", ".###."],
		"coals": ["#####..", "#######", "..#####"],
		"ring": ["c#####c", "#######", "#######", "#######", "c#####c"],
		"hall": ["#########", "#########", "..#####.."],
		"spring": ["..###..", "#######", "#######", "..###..", "......."],
		"mounds": ["#######", "#######", "#######", ".#####.", "..###.."],
		"crack": ["c####c.", "######.", "#######", "#######", "..#####"],
		"pile": ["#####..", "#######", "#######"],
		"fire": ["c^^^^^c", "^^^^^^^", "#######", "#######", "c#####c"]}
	tall = {"mouth": 1.15, "hall": 0.85, "ring": 1.2, "fire": 1.3, "spring": 0.9, "coals": 0.85}
	clutter = [["standing_stone", 0.9], ["ash_heap", 0.9], ["standing_stone_holed", 0.85], ["urn", 0.7], ["grave_soldier", 0.5], ["skulls", 0.55], ["boulder_split", 0.55], ["ash_pyre", 0.9], ["sitting_dead", 0.8]]
	puts = {"ring": {"br": Vector3.ZERO, "bl": Vector3.ZERO}}
	walls = {"": ["barrow_wall", "barrow_wall_hot", "barrow_wall", "barrow_wall_carved", "barrow_wall_fallen"], "passage": ["barrow_wall_corbel", "barrow_wall_corbel", "barrow_wall_cell", "barrow_wall_corbel", "barrow_wall_hot"],
		"mouth": ["barrow_wall_corbel", "barrow_wall_carved", "barrow_wall"], "coals": ["barrow_wall_hot", "barrow_wall_corbel", "barrow_wall_hot"], "ring": ["barrow_wall", "barrow_wall_carved"],
		"hall": ["barrow_wall_corbel", "barrow_wall_carved", "barrow_wall_corbel"], "spring": ["barrow_wall_corbel", "barrow_wall", "barrow_wall_fallen"], "mounds": ["barrow_wall_cell", "barrow_wall", "barrow_wall_cell", "barrow_wall_carved"],
		"crack": ["barrow_wall_hot", "barrow_wall_fallen", "barrow_wall"], "pile": ["barrow_wall_corbel", "barrow_wall_cell", "barrow_wall"]}
	paves = {"hall": [["flags", 5], ["flags_split", 3], ["flags_gone", 2]], "spring": [["dirt_stony", 5], ["flags_gone", 2]], "mounds": [["dirt", 5], ["dirt_bones", 3]], "ring": [["dirt", 6], ["dirt_stony", 2]]}


func build(rules: RefCounted) -> void:
	super.build(rules)
	_split_floor()
	_embers = CPUParticles3D.new()
	_embers.amount = 46
	_embers.lifetime = 3.4
	_embers.preprocess = 3.4
	_embers.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	_embers.emission_box_extents = Vector3(7.0, 0.05, 4.4)
	_embers.direction = Vector3.UP
	_embers.spread = 24.0
	_embers.gravity = Vector3.ZERO
	_embers.initial_velocity_min = 0.3
	_embers.initial_velocity_max = 0.9
	var q := QuadMesh.new()
	q.size = Vector2(0.075, 0.075)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = Color("ff9a40") * 1.8
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	_soft(m)
	q.material = m
	_embers.mesh = q
	add_child(_embers)
	_deep = _light_on(Vector3.ZERO, HEAT, 6.5, 0.0, self)
	_breath = AudioStreamPlayer.new()
	_breath.bus = "SFX"
	add_child(_breath)
	changed(rules, true)


## Cracks run through the floor with the fire of the hill in them.
func _split_floor() -> void:
	_cracks = StandardMaterial3D.new()
	_cracks.albedo_color = Color.BLACK
	_cracks.emission_enabled = true
	_cracks.emission = Color("ff3c0c")
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for b in _bays:
		if _kind.get(b, "#") == "#" and _rng.randf() < (0.34 if _bays[b] >= 0 else 0.22):
			_crack(st, ground_at(b) + Vector3(_rng.randf_range(-1.0, 1.0), 0.018, _rng.randf_range(-1.0, 1.0)), _rng.randf_range(0, TAU), 9, 0.024)
	var n := MeshInstance3D.new()
	n.mesh = st.commit()
	n.material_override = _cracks
	_cracks.cull_mode = BaseMaterial3D.CULL_DISABLED
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(n)


## One jagged line, widest in the middle, with smaller ones leaving it.
func _crack(st: SurfaceTool, p: Vector3, a: float, long: int, wide: float) -> void:
	var w := 0.0
	for k in long:
		a += _rng.randf_range(-0.9, 0.9) * (1.0 if k % 2 else 0.35)
		var to := p + Vector3(cos(a), 0, sin(a)) * _rng.randf_range(0.1, 0.36)
		var w2 := wide * sin(PI * (k + 1.0) / long) * _rng.randf_range(0.5, 1.4)
		var s := Vector3(-sin(a), 0, cos(a))
		for v in [p - s * w, to - s * w2, to + s * w2, p - s * w, to + s * w2, p + s * w]:
			st.set_normal(Vector3.UP)
			st.add_vertex(v)
		if long > 5 and k in [2, 4, 6] and _rng.randf() < 0.75:
			_crack(st, to, a + (1.0 if _rng.randf() < 0.5 else -1.0) * _rng.randf_range(0.7, 1.3), 4, wide * 0.5)
		p = to
		w = w2


func _floor_kind(i: int, r: float) -> int:
	if i == -1:
		return 1 if r < 0.55 else (2 if r < 0.85 else 3)
	return 0 if r < 0.62 else (1 if r < 0.9 else 2)


## Upright stones all the way round; where the fire of the hill is near, it shows between them.
func _wall_at(b: Vector2i, i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	var of: Array = walls.get(_what[i] if i >= 0 else "passage", walls[""])
	var piece: String = of[(absi(b.x * 3 + b.y * 5) + _rng.randi() % 2) % of.size()]
	_bay_of_wall(piece, at, yaw, root.get_parent() if piece == "barrow_wall_hot" else root)   # that one keeps its own glow, so it is not painted over with the rest


func changed(rules: RefCounted, _now := false) -> void:
	var n: int = rules.stirred()
	if n > _stir:
		_shake = 1.2 + n * 0.5
		_breath_in = 0.0
	_stir = n
	_band = rules.band()


func _process(dt: float) -> void:
	super._process(dt)
	if _hero == null or _cracks == null:
		return
	_embers.position = _focus + Vector3(0, -0.3, 0)
	var hot := smoothstep(52.0, 70.0, _light)   # the walls lean towards a bright lantern
	var slow := 0.5 + 0.5 * sin(_t * (0.9 + 0.35 * _stir))   # and the floor breathes in the dark
	var dark := 1.0 - smoothstep(20.0, 34.0, _light)
	_cracks.emission_energy_multiplier = 0.45 + 1.0 * hot * (0.85 + 0.15 * sin(_t * 7.0)) + dark * slow * (0.35 + 0.4 * _stir)
	_deep.position = _hero.position + Vector3(0, 0.25, -0.8)
	_deep.light_energy = 0.9 * hot + dark * slow * (0.5 + 0.55 * _stir)
	_embers.speed_scale = 0.6 + hot
	_shake = move_toward(_shake, 0.0, dt * 0.8)
	if _shake > 0.0:
		cam.position += Vector3(sin(_t * 41.0), sin(_t * 53.0), 0) * 0.035 * minf(1.0, _shake)
	_breath_in -= dt
	if _breath_in <= 0.0 and _band == 2:
		_breath_in = 8.5 - 1.5 * _stir
		if Sound.sfx_on:
			_breath.stream = load("res://audio/sfx/sleeper_%d.ogg" % (randi() % 3 + 1))
			_breath.volume_db = -11.0 + 4.0 * _stir
			_breath.play()


# --------------------------------------------------------------------------------------------- the rooms
func _stand(i: int, kind: String, pos: Vector3, yaw: float) -> Node3D:
	if not KINDS.has(kind):
		return super._stand(i, kind, pos, yaw)
	var m := _body({"kind": kind, "key": "%s%d%d" % [kind, i, _folk[i].size()], "role": KINDS[kind][0], "mat": [KINDS[kind][1], "#8a7a68"]}, true, pos, yaw, _dress[i])
	_folk[i].append(m)
	return m


## One of his fires, small and well kept.
func _hearth(at: Vector3, r: Node3D, s := 0.7) -> void:
	_own("fire_ring", at, 0.4, s, r)
	_own("ash_heap", at + Vector3(0.8, 0, -0.35), 1.0, 0.45, r)
	_light_on(at + Vector3(0, 0.8, 0.2), Color("ff8a3c"), 5.0, 1.9, r)


func _room_mouth(r: Node3D, _i: int) -> void:
	_own("barrow_lintel", Vector3(-3.6, 0, -2.75), 0.0, 0.8, r)
	_light_on(Vector3(-3.6, 2.4, -1.8), Color("9fb4c4"), 6.0, 1.8, r)   # night outside, and grass
	for k in 5:
		_own("grass_dry", Vector3(-5.2 + k * 0.8, 0, -2.2 + (k % 2) * 0.5), k * 1.3, 0.5, r)
	_own("standing_stone", Vector3(3.4, 0, -2.9), 0.1, 0.95, r)
	_own("standing_stone", Vector3(5.0, 0, -2.6), -0.2, 0.8, r)
	_own("skull_candle", Vector3(4.2, 0, -2.4), 0.2, 0.6, r)
	_own("ash_heap", Vector3(4.9, 0, 2.7), 0.7, 0.8, r)
	_own("debris", Vector3(-5.2, 0, 2.7), 1.4, 0.6, r)


func _room_coals(r: Node3D, i: int) -> void:
	for k in 4:
		_own("ash_heap", Vector3([2.2, 3.5, 4.8, -4.8][k], 0, [-2.9, -3.1, -2.8, -2.7][k]), k * 1.7, [0.85, 1.1, 0.9, 0.8][k], r)
	_light_on(Vector3(3.6, 0.8, -2.3), HEAT, 5.2, 2.0, r)
	_own("bucket", Vector3(5.4, 0, -1.7), 0.3, 0.6, r)
	_own("spade", Vector3(1.9, 0, -2.2), 0.8, 0.7, r)
	_own("debris_wood", Vector3(-4.4, 0, 2.6), 0.5, 0.7, r)
	_stand(i, "Ash Husk", Vector3(2.9, 0, -2.0), PI - 0.3)
	_stand(i, "Ash Husk", Vector3(4.4, 0, -1.9), PI + 0.3)


## Twelve stones in a half ring, the last one still hot.
func _room_ring(r: Node3D, _i: int) -> void:
	for k in 12:
		var side := -1.0 if k < 6 else 1.0
		var j := k % 6
		var at := Vector3(side * (1.9 + j * 0.78), 0, -2.9 + 0.16 * j * j * 0.35) if j < 5 else Vector3(side * 5.5, 0, -0.9)
		var last := k == 11
		_own("standing_stone_hot" if last else ["standing_stone", "standing_stone_holed", "standing_stone", "standing_stone_face"][k % 4], at, side * -0.12 * j, _rng.randf_range(0.8, 1.0) + (0.15 if last else 0.0), r)
	_light_on(Vector3(5.0, 1.0, -0.6), Color("ff8a3c"), 4.4, 2.0, r)
	_hearth(Vector3(4.2, 0, 2.6), r, 0.55)
	_own("skull", Vector3(-4.4, 0, 2.6), 0.5, 0.3, r)
	_own("sword", Vector3(-3.6, 0.05, 2.7), 0.9, 0.7, r)


func _room_hall(r: Node3D, _i: int) -> void:
	_own("oath_table", Vector3(3.7, 0, -2.1), 0.0, 0.92, r)
	_light_on(Vector3(3.6, 1.7, -1.5), Color("ffc080"), 4.6, 1.5, r)
	for k in 3:
		_own("shield_heater", Vector3(-5.2 + k * 1.2, 1.1, -3.25), 0.0, 0.7, r)
	_own("arms_rack", Vector3(-4.2, 0, -2.9), 0.0, 0.6, r)
	_own("banner_torn", Vector3(5.7, 0, 2.6), -0.6, 0.55, r)
	_own("keg", Vector3(-5.3, 0, 2.6), 0.0, 0.6, r)
	_own("ash_heap", Vector3(4.6, 0, 2.8), 0.4, 0.6, r)


func _room_spring(r: Node3D, _i: int) -> void:
	_own("cold_spring", Vector3(3.7, 0, -2.4), 0.0, 1.25, r)
	_light_on(Vector3(3.7, 1.1, -1.6), Color("8fc0c8"), 5.0, 1.9, r)
	_water(Vector3(3.4, 0.03, -1.1), Vector2(3.0, 1.5), r, 0.5)
	var p := CPUParticles3D.new()   # the air smokes above it
	p.amount = 16
	p.lifetime = 3.0
	p.preprocess = 3.0
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(0.9, 0.05, 0.5)
	p.direction = Vector3.UP
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.15
	p.initial_velocity_max = 0.4
	p.scale_amount_min = 0.5
	var q := QuadMesh.new()
	q.size = Vector2(0.7, 0.7)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	var g := GradientTexture2D.new()
	g.fill = GradientTexture2D.FILL_RADIAL
	g.fill_from = Vector2(0.5, 0.5)
	g.fill_to = Vector2(0.5, 0.0)
	g.gradient = Gradient.new()
	g.gradient.set_color(0, Color(0.7, 0.8, 0.82, 0.09))
	g.gradient.set_color(1, Color(0.7, 0.8, 0.82, 0.0))
	m.albedo_texture = g
	q.material = m
	p.mesh = q
	p.position = Vector3(3.7, 0.5, -2.2)
	r.add_child(p)
	_own("fern", Vector3(2.2, 0, -3.0), 0.3, 0.6, r)
	_own("bucket", Vector3(5.4, 0, -1.4), 0.3, 0.6, r)
	_own("ribcage", Vector3(-4.6, 0.05, 2.6), 0.5, 0.5, r)
	_own("boulder_flat", Vector3(-4.6, 0, -2.6), 0.5, 0.6, r)


func _room_mounds(r: Node3D, i: int) -> void:
	for k in 3:
		_own("barrow_mound", Vector3([2.5, 4.9, -4.2][k], 0, [-3.0, -2.6, -2.9][k]), [0.1, -0.35, 0.3][k], 0.72, r)
	_own("coins", Vector3(3.0, 0, -1.6), 0.0, 0.8, r)
	_own("gold_heap", Vector3(4.0, 0, -1.9), 0.3, 0.55, r)
	_own("gold_urn", Vector3(-3.0, 0, -2.0), 0.3, 0.5, r)
	_own("chalice", Vector3(5.4, 0, -1.0), 0.0, 1.1, r)
	_own("urn", Vector3(5.4, 0, 2.6), 0.0, 0.6, r)
	_light_on(Vector3(3.8, 1.2, -1.2), Color("d8c890"), 4.2, 1.2, r)
	_stand(i, "Barrow Wight", Vector3(2.4, 0, -1.7), 0.1)
	_stand(i, "Pyre Witch", Vector3(4.6, 0, -1.2), -0.4)
	_stand(i, "Barrow Wight", Vector3(5.6, 0, 0.4), -1.1)


func _room_crack(r: Node3D, _i: int) -> void:
	_own("sleeper_eye", Vector3(3.7, 0, -2.0), -0.08, 0.98, r)
	_light_on(Vector3(3.7, 0.7, -1.6), HEAT, 4.6, 1.8, r)
	_own("standing_stone", Vector3(1.7, 0, -3.1), 0.2, 0.9, r).rotation.z = 0.35
	_own("rubble", Vector3(-4.8, 0, -2.6), 0.6, 0.6, r)
	_own("boulder_split", Vector3(5.4, 0, 2.6), 0.8, 0.5, r)
	_own("chain", Vector3(-4.2, 0, 2.6), 0.0, 0.8, r)


func _room_pile(r: Node3D, _i: int) -> void:
	_own("fuel_pile", Vector3(3.6, 0, -2.4), 0.0, 1.0, r)
	_hearth(Vector3(4.9, 0, 2.4), r, 0.6)
	_own("bench_long", Vector3(-4.0, 0, -2.9), 0.1, 0.7, r)
	_own("bench_broken", Vector3(-4.6, 0, -2.0), 0.4, 0.7, r)
	_own("debris_wood", Vector3(-5.0, 0, 2.6), 0.8, 0.7, r)
	_own("coffin", Vector3(-2.6, 0, 2.8), 1.4, 0.5, r)
	_light_on(Vector3(3.0, 1.8, -0.8), Color("ffb070"), 5.0, 1.3, r)


func _room_fire(r: Node3D, _i: int) -> void:
	_own("last_fire", Vector3(3.7, 0, -2.2), 0.0, 0.95, r)
	_light_on(Vector3(3.7, 1.6, -1.4), Color("ff7a2a"), 7.0, 3.2, r)
	for k in 2:
		_own("standing_stone_hot", Vector3([-5.0, 5.8][k], 0, [-2.8, 1.8][k]), 0.2, 1.0, r)
	_own("ash_heap", Vector3(-3.4, 0, -2.9), 0.0, 1.0, r)
	_own("ash_heap", Vector3(-4.8, 0, 2.7), 2.0, 0.9, r)
	_own("spade", Vector3(1.9, 0, -2.8), 0.4, 0.7, r)
