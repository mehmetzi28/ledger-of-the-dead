extends Node3D
## The Sunken Crypt of the trial night, as a place you walk (docs/design/systems/18-one-night.md): eight rooms, the
## stair, the passages between them, whoever sits or stands there, you with your lantern and your dead behind you, and
## the Warden with his. It draws what scripts/night_rules.gd says and knows none of the rules; scripts/night.gd leads it.

signal arrived

const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const Figure = preload("res://scripts/figure.gd")
const Batch = preload("res://scripts/batch.gd")
const Pics = preload("res://scripts/pics.gd")

const BAY := 2.48        # a bay of our room walls at the rooms' own scale
const S := 0.62
## Every place on the plan, in bays: rooms are five bays by three round their spot, passages one bay wide.
const SPOT := [Vector2i(0, 0), Vector2i(6, 0), Vector2i(6, -4), Vector2i(6, 4), Vector2i(18, -4), Vector2i(12, 0), Vector2i(18, 4), Vector2i(24, -4), Vector2i(24, 0)]
const J1 := Vector2i(12, -4)
const J2 := Vector2i(12, 4)
const BEND := Vector2i(24, 4)
## The turns between two rooms that are not in one line.
const TURNS := {"2-4": [], "2-5": [J1], "4-5": [J1], "3-5": [J2], "3-6": [], "5-6": [J2], "6-8": [BEND]}
const RUBBLE := {"j1": [Vector2i(12, -3), 0.0], "j2": [Vector2i(12, 3), 0.0], "e68": [Vector2i(22, 4), PI / 2.0], "e78": [Vector2i(24, -2), 0.0]}
const PACE := 5.0        # how fast you walk, in metres a second
const HURRY := 2.4       # and how many times that when a click says so
static var rush := 1.0   # tests walk faster still
const HERO_AT := Vector3(0, 0, 0.9)
const WARDEN_AT := Vector3(2.3, 0, -0.2)
const FLAME := Color("ffd2a0")
const WATER := Color("2a5a5a")
const ROLES := {"Skeleton Guard": "vanguard", "Crypt Ghoul": "striker", "Drowned Priest": "mender", "Tunnel Rat": "striker", "Crypt Legionnaire": "vanguard"}

var cam: Camera3D
var zoom := 1.0
var hurry := false
var walking := false
var _lamp: OmniLight3D
var _ear: AudioListener3D
var _keys: AudioStreamPlayer3D
var _hero: Node3D
var _dead := {}          # id -> its body
var _line: Array = []    # the order they walk in
var _path: Array = []    # the points still to walk
var _trail: Array = []   # where you have been, newest first
var _turn := 0.0
var _warden: Node3D
var _warden_lamp: OmniLight3D
var _w_at := 8
var _w_path: Array = []
var _w_pace := PACE
var _dress: Array = []   # room -> what stands in it
var _folk: Array = []    # room -> the bodies there that can move
var _lying: Array = []   # room -> those of them who lie there now
var _light := 100.0
var _light_to := 100.0
var _to := {}            # who is next to whom
var _t := 0.0
var _focus := Vector3.ZERO
var _mats := {}
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	cam = Camera3D.new()
	cam.fov = 34.0
	cam.rotation_degrees = Vector3(-50, 0, 0)
	cam.near = 1.0
	cam.far = 90.0
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color("040606")
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color("5f7a76")
	e.ambient_light_energy = 0.24
	e.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	e.adjustment_enabled = true
	e.adjustment_saturation = 0.82
	e.adjustment_contrast = 1.08
	e.glow_enabled = true
	e.glow_intensity = 0.6
	e.glow_bloom = 0.06
	cam.environment = e
	add_child(cam)
	_ear = AudioListener3D.new()
	add_child(_ear)
	_keys = AudioStreamPlayer3D.new()
	_keys.attenuation_model = AudioStreamPlayer3D.ATTENUATION_DISABLED   # how loud is said by how many rooms away he is
	_keys.panning_strength = 1.6
	_keys.bus = "SFX"
	add_child(_keys)
	_lamp = OmniLight3D.new()
	_lamp.light_color = FLAME
	_lamp.shadow_enabled = true
	_lamp.set_meta("key", true)   # the graphics budget never puts out the lantern
	add_child(_lamp)


func _exit_tree() -> void:
	for m in [_hero, _warden] + _dead.values():
		if is_instance_valid(m) and m.get_parent() == null:
			m.free()


static func at_bay(b: Vector2i) -> Vector3:
	return Vector3(b.x * BAY, 0, b.y * BAY)


static func room_at(i: int) -> Vector3:
	return at_bay(SPOT[i])


## The way from the middle of one room to the middle of the next one.
static func way(a: int, b: int) -> Array:
	var turns: Array = TURNS.get("%d-%d" % [mini(a, b), maxi(a, b)], []).duplicate()
	if a > b:
		turns.reverse()
	return [room_at(a)] + turns.map(func(t): return at_bay(t)) + [room_at(b)]


## Where the sign for a way out of room `a` hangs: the door it leaves by.
static func door(a: int, b: int) -> Vector3:
	var w := way(a, b)
	var d: Vector3 = (w[1] - w[0]).normalized()
	return w[0] + d * (2.35 if absf(d.x) > 0.5 else 1.45) * BAY


# --------------------------------------------------------------------------------------------- the building
func _look(c: Color, rough := 0.95, metal := 0.0, glow := 0.0, alpha := 1.0) -> StandardMaterial3D:
	var k := [c, rough, metal, glow, alpha]
	if not _mats.has(k):
		var m := StandardMaterial3D.new()
		m.albedo_color = Color(c, alpha)
		m.roughness = rough
		m.metallic = metal
		if alpha < 1.0:
			m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		if glow > 0.0:
			m.emission_enabled = true
			m.emission = c
			m.emission_energy_multiplier = glow
		_mats[k] = m
	return _mats[k]


## One of our own models by name.
func _own(piece: String, pos: Vector3, yaw := 0.0, s := 1.0, parent: Node3D = self) -> Node3D:
	var n := KayKit.prop("own/" + piece)
	if n == null:
		return null
	n.position = pos
	n.rotation.y = yaw
	n.scale = Vector3.ONE * s
	parent.add_child(n)
	return n


func _light_on(pos: Vector3, c: Color, reach: float, energy: float, parent: Node3D) -> OmniLight3D:
	var l := OmniLight3D.new()
	l.position = pos
	l.light_color = c
	l.omni_range = reach
	l.light_energy = energy
	parent.add_child(l)
	return l


func _water(pos: Vector3, size: Vector2, parent: Node3D, alpha := 0.6) -> MeshInstance3D:
	var m := PlaneMesh.new()
	m.size = size
	var n := MeshInstance3D.new()
	n.mesh = m
	n.material_override = _look(WATER, 0.06, 0.4, 0.0, alpha)
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	n.position = pos
	parent.add_child(n)
	return n


## Raises the whole place for this night's plan. what: room -> what stands in it; to: who is next to whom.
func build(rules: RefCounted) -> void:
	_rng.seed = hash(rules.what) + hash(rules.fallen)
	_to = rules.to
	var bays := {}   # every bay with a floor
	for i in SPOT.size():
		for x in range(-2, 3):
			for z in range(-1, 2):
				bays[SPOT[i] + Vector2i(x, z)] = i
	var lanes := [[SPOT[0], SPOT[1]], [SPOT[1], SPOT[2]], [SPOT[1], SPOT[3]], [SPOT[2], SPOT[4]], [SPOT[3], SPOT[6]], [J1, SPOT[5]], [J2, SPOT[5]],
		[SPOT[4], SPOT[7]], [SPOT[6], BEND], [BEND, SPOT[8]], [SPOT[7], SPOT[8]]]
	for l in lanes:
		var p: Vector2i = l[0]
		var d := Vector2i(signi(l[1].x - p.x), signi(l[1].y - p.y))
		while p != l[1]:
			if not bays.has(p):
				bays[p] = -1
			p += d
		if not bays.has(p):
			bays[p] = -1
	_floor(bays)
	_walls(bays)
	if rules.fallen != "":
		var r: Array = RUBBLE[rules.fallen]
		for k in 2:
			_own("rubble", at_bay(r[0]) + Vector3(0, 0, (k - 0.5) * 1.1).rotated(Vector3.UP, r[1]), r[1] + k * 2.2, 1.0)
		_own("rubble_slope", at_bay(r[0]), r[1], 0.9)
	for i in SPOT.size():
		var root := Node3D.new()
		root.position = room_at(i)
		add_child(root)
		_dress.append(root)
		_folk.append([])
		_lying.append([])
		call("_room_" + str(rules.what[i]), root, i)


func _floor(bays: Dictionary) -> void:
	var kinds := ["flags", "flags_split", "flags_gone", "flags_carved"]
	var sets := [[], [], [], []]
	for b in bays:
		for k in 4:
			var at := at_bay(b) + Vector3((k % 2 - 0.5) * BAY / 2.0, 0, (floori(k / 2.0) - 0.5) * BAY / 2.0)
			var r := _rng.randf()
			sets[0 if r < 0.8 else (1 if r < 0.9 else (2 if r < 0.95 else 3))].append(at)
	var mat := _look(Color(0.8, 0.77, 0.72).lerp(Color("262a29").lightened(0.35), 0.5)).duplicate()
	mat.vertex_color_use_as_albedo = true
	for g in 4:
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.use_colors = true
		mm.mesh = KayKit.prop_mesh("own/" + kinds[g])
		mm.instance_count = sets[g].size()
		for j in sets[g].size():
			mm.set_instance_transform(j, Transform3D(Basis(Vector3.UP, PI / 2.0 * (_rng.randi() % 4)).scaled(Vector3(S, 0.8, S)), sets[g][j] + Vector3(0, -0.045, 0)))
			mm.set_instance_color(j, Color.WHITE * _rng.randf_range(0.72, 1.0))
		var n := MultiMeshInstance3D.new()
		n.multimesh = mm
		n.material_override = mat
		add_child(n)


## Walls to the north, west and east of every bay that has no neighbour there. The south stays open: the view comes from there.
func _walls(bays: Dictionary) -> void:
	var root := Node3D.new()
	add_child(root)
	var faces := ["room_wall", "room_wall_niche", "room_wall_cracked", "room_wall", "room_wall_fallen", "room_wall"]
	for b in bays:
		for side in [[Vector2i(0, -1), 0.0], [Vector2i(-1, 0), PI / 2.0], [Vector2i(1, 0), -PI / 2.0]]:
			if bays.has(b + side[0]):
				continue
			var at := at_bay(b) + Vector3(side[0].x, 0, side[0].y) * (BAY / 2.0 + 0.12)
			_own(faces[(absi(b.x * 3 + b.y * 5) + _rng.randi() % 2) % faces.size()], at, side[1], S, root)
		if bays[b] == -1:   # a pier where a passage meets a room
			for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				if int(bays.get(b + d, -1)) >= 0:
					var out := at_bay(b) + Vector3(d.x, 0, d.y) * (BAY / 2.0 - 0.1)
					for s in [-1.0, 1.0]:
						_own("pier", out + Vector3(d.y, 0, d.x) * s * (BAY / 2.0 + 0.1), 0.0, S * 0.62, root)
	var wm := _look(Color(1, 1, 1).lerp(Color("262a29").lightened(0.4), 0.35)).duplicate()
	wm.vertex_color_use_as_albedo = true
	for n in root.find_children("*", "MeshInstance3D", true, false):
		n.set_surface_override_material(0, wm)
	Batch.bake(root)


# --------------------------------------------------------------------------------------------- the rooms
## Everything in a room keeps to its corners: you cross the middle.
func _body(u: Dictionary, foe: bool, pos: Vector3, yaw: float, parent: Node3D, col = null) -> Node3D:
	var m := Model.new()
	m.build(u, col if col is Color else Figure.kind_color(str(u.kind), foe), foe)
	m.position = pos
	m.rotation.y = yaw
	parent.add_child(m)
	return m


func _stand(i: int, kind: String, pos: Vector3, yaw: float) -> Node3D:
	var m := _body({"kind": kind, "key": "%s%d%d" % [kind, i, _folk[i].size()], "role": ROLES[kind], "mat": ["flesh" if kind == "Crypt Ghoul" else ("cloth" if kind == "Drowned Priest" else "bone"), "#cfc4a8"]},
		true, pos, yaw, _dress[i])
	_folk[i].append(m)
	return m


func _candles(at: Vector3, n: int, parent: Node3D, lit := true) -> void:
	for k in n:
		_own(["candles", "candle", "candle_low"][k % 3], at + Vector3(_rng.randf_range(-0.25, 0.25), 0, _rng.randf_range(-0.15, 0.15)), _rng.randf_range(0, TAU), 0.42, parent)
	if lit:
		_light_on(at + Vector3(0, 0.6, 0), Color("ffc080"), 3.6, 1.0, parent)


## A candle's flame is its mesh's second surface: unlit, it is not drawn.
func _flames(c: Node3D, on: bool) -> void:
	for m in c.find_children("*", "MeshInstance3D", true, false):
		if m.mesh.get_surface_count() > 1:
			m.set_surface_override_material(1, null if on else _look(Color.BLACK, 1.0, 0.0, 0.0, 0.0))


func _room_stair(r: Node3D, _i: int) -> void:
	_own("dead_stair", Vector3(-3.4, 0, -1.4), 0.0, 0.62, r)
	_light_on(Vector3(-3.4, 3.4, -0.6), Color("b8c8c0"), 5.5, 1.3, r)   # what is left of the day comes down with you
	_own("rubble_slope", Vector3(4.6, 0, -3.0), 0.4, 0.6, r)
	_own("debris", Vector3(3.6, 0, 2.8), 1.4, 0.6, r)
	_own("skull_candle", Vector3(2.2, 0, -3.1), 0.2, 0.6, r)


func _room_post(r: Node3D, i: int) -> void:
	_own("arms_rack", Vector3(3.9, 0, -3.15), 0.0, 0.62, r)
	_own("fire_bowl", Vector3(5.2, 0, -2.6), 0.0, 0.7, r)
	_light_on(Vector3(5.2, 1.2, -2.4), Color("ff9a50"), 4.6, 1.2, r)
	_own("table", Vector3(-4.2, 0, -2.7), 0.1, 0.6, r)
	_own("stool", Vector3(-3.4, 0, -1.8), 0.3, 0.6, r)
	_own("shield_pavise", Vector3(-5.4, 0.1, 2.6), 1.2, 0.7, r)
	_stand(i, "Skeleton Guard", Vector3(3.0, 0, -2.0), -0.6)
	_stand(i, "Skeleton Guard", Vector3(4.6, 0, 1.7), -1.9)


func _room_supper(r: Node3D, i: int) -> void:
	_water(Vector3(0, 0.1, 0), Vector2(12.2, 7.3), r, 0.5)
	_own("table", Vector3(3.6, 0, -1.9), 0.0, 1.05, r)
	_candles(Vector3(3.6, 0.78, -1.9), 3, r)
	for k in 3:
		_stand(i, ["Crypt Ghoul", "Drowned Priest", "Crypt Ghoul"][k], Vector3(2.7 + k * 0.95, 0, -2.85), 0.0)
	_stand(i, "Crypt Ghoul", Vector3(5.6, 0, -1.8), -PI / 2.0)
	_own("chair", Vector3(1.6, 0, -1.9), PI / 2.0, 0.75, r)
	_frame(r, Vector3(3.6, 1.62, -3.5))
	_own("cabinet", Vector3(-4.7, 0, -3.1), 0.0, 0.7, r)
	_own("jar", Vector3(-3.4, 0, -3.1), 0.0, 0.7, r)
	_own("barrel", Vector3(-5.3, 0, 2.7), 0.0, 0.6, r)


## The family's portrait: a tall man with keys, almost too dark to see.
func _frame(r: Node3D, at: Vector3) -> void:
	for f in [[Vector3(1.36, 1.06, 0.06), Color("5a4426"), 0.0], [Vector3(1.18, 0.88, 0.07), Color("0d0b09"), 0.005]]:
		var b := BoxMesh.new()
		b.size = f[0]
		var n := MeshInstance3D.new()
		n.mesh = b
		n.material_override = _look(f[1], 0.6)
		n.position = at + Vector3(0, 0, f[2])
		r.add_child(n)
	var q := QuadMesh.new()
	q.size = Vector2(0.8, 0.8)
	var m := StandardMaterial3D.new()
	m.albedo_texture = load("res://art/pics/The Crypt Warden.png")
	m.albedo_color = Color(0.55, 0.48, 0.4)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	var p := MeshInstance3D.new()
	p.mesh = q
	p.material_override = m
	p.position = at + Vector3(0, 0, 0.05)
	r.add_child(p)


func _room_flood(r: Node3D, _i: int) -> void:
	_water(Vector3(0, 0.34, 0), Vector2(12.2, 7.3), r, 0.62)
	for p in [Vector3(-4.9, 0, -2.8), Vector3(-3.2, 0, 2.9), Vector3(4.9, 0, 2.6)]:
		_own("drowned_column" if p.x < -4 else "drowned_stump", p, p.x, 0.9, r)
	_own("reeds", Vector3(-5.2, 0, 1.9), 0.0, 0.7, r)
	var c := _own("crown", Vector3(3.6, 0.26, -2.0), 0.4, 1.5, r)
	if c:
		c.name = "Crown"
		c.rotation.x = 0.3
		_light_on(Vector3(3.6, 0.7, -2.0), Color("ffd070"), 2.4, 1.1, r).name = "Glint"
	_own("coffin", Vector3(1.9, 0.05, -3.0), 1.5, 0.45, r)


func _room_chapel(r: Node3D, _i: int) -> void:
	_own("altar_stone", Vector3(3.6, 0, -2.6), 0.0, 0.9, r)
	_own("calvary", Vector3(3.6, 0, -3.3), 0.0, 0.7, r)
	for k in 2:
		_own("bench_long", Vector3(3.4 + k * 0.2, 0, 1.9 + k * 1.0), 0.0, 0.7, r)
		_own("bench_long", Vector3(-3.6, 0, 1.9 + k * 1.0), 0.0, 0.7, r)
	_own("bench_broken", Vector3(-4.4, 0, -2.8), 0.5, 0.7, r)
	for k in 7:
		var c := _own(["candle", "candle_low", "candle"][k % 3], Vector3(1.9 + k * 0.55, 0.0, -1.7), k * 1.0, 0.5, r)
		c.set_meta("candle", true)
		_flames(c, false)
	_own("candle_stand", Vector3(5.5, 0, -2.4), 0.0, 0.7, r)


func _room_graves(r: Node3D, _i: int) -> void:
	for k in 8:
		var row := 1 if k > 3 else 0
		_own(["round", "lancet", "mourner", "shoulder", "broken", "round", "lancet", "wide"][k], Vector3(-5.3 + (k % 4) * 1.15, 0, -3.0 if row == 0 else 2.3), _rng.randf_range(-0.12, 0.12), 0.55, r)
	_own("open_grave", Vector3(3.5, 0, -2.2), 0.0, 0.75, r)
	_own("lancet", Vector3(3.5, 0, -3.35), 0.0, 0.7, r)
	_own("lancet", Vector3(5.1, 0, -3.3), 0.05, 0.7, r)
	_own("skull_candle", Vector3(4.5, 0, -2.9), 0.4, 0.55, r)
	_light_on(Vector3(4.4, 0.6, -2.7), Color("ffc080"), 2.6, 0.7, r)
	_own("spade", Vector3(2.1, 0, -2.7), 0.6, 0.7, r)
	_own("mourner", Vector3(4.4, 0, 2.6), 0.0, 0.6, r)


func _room_vault(r: Node3D, i: int) -> void:
	_own("gold_heap", Vector3(4.2, 0, -2.4), 0.3, 0.9, r)
	_own("chest_great", Vector3(2.5, 0, -3.0), 0.2, 0.7, r)
	_own("strongbox", Vector3(5.5, 0, -1.1), -0.4, 0.7, r)
	_own("coins", Vector3(2.9, 0, -1.7), 0.0, 0.8, r)
	_own("chalice", Vector3(3.5, 0, -1.5), 0.0, 1.2, r)
	_own("candlestick", Vector3(5.3, 0, 2.2), 0.0, 0.8, r)
	_own("shelf_arch", Vector3(-4.6, 0, -3.2), 0.0, 0.7, r)
	_own("strongbox", Vector3(-5.2, 0, 2.6), 0.5, 0.7, r)
	_light_on(Vector3(4.0, 1.4, -1.8), Color("e8d8a0"), 3.8, 0.8, r)
	_stand(i, "Skeleton Guard", Vector3(2.0, 0, -2.0), -0.4)
	_stand(i, "Crypt Legionnaire", Vector3(3.4, 0, -0.9), -0.7)
	_stand(i, "Skeleton Guard", Vector3(5.0, 0, 0.6), -1.4)


func _room_cells(r: Node3D, _i: int) -> void:
	for k in 4:
		_own("cage", Vector3(-5.0 + k * 1.35 + (2.6 if k > 1 else 0.0), 0, -2.9), 0.0, 0.8, r)
	_own("table", Vector3(4.4, 0, -2.6), 0.0, 0.62, r)   # the last cell: a desk, a book, and the one who wrote in it
	_own("books_candle", Vector3(4.9, 0.6, -2.6), 0.0, 0.6, r)
	_own("skull", Vector3(4.1, 0.6, -2.5), 0.3, 0.28, r)
	_own("bone_bits", Vector3(4.3, 0, -1.7), 0.0, 0.8, r)
	_own("ribcage", Vector3(4.2, 0.1, -3.2), 0.0, 0.5, r)
	_light_on(Vector3(4.9, 1.3, -2.3), Color("ffb060"), 3.8, 1.3, r)
	_light_on(Vector3(-3.4, 1.5, -1.9), Color("9fb0ac"), 3.6, 0.7, r)
	_own("chain", Vector3(-4.6, 0, 2.6), 0.0, 0.8, r)
	_own("keys", Vector3(-2.0, 1.5, -3.55), 0.0, 0.6, r)


func _room_door(r: Node3D, _i: int) -> void:
	_own("warden_gate", Vector3(3.7, 0, -2.9), 0.0, 0.95, r)
	for s in [-1.0, 1.0]:
		_own("fire_bowl", Vector3(3.7 + s * 2.0, 0, -2.2), 0.0, 0.6, r)
	_light_on(Vector3(3.7, 1.6, -1.6), Color("d8603a"), 5.0, 1.2, r)
	_own("pier_bound", Vector3(-5.4, 0, -3.0), 0.0, 0.5, r)
	_water(Vector3(-3.6, 0.03, 2.2), Vector2(3.6, 2.4), r, 0.55)


## What a room looks like once something has been done there.
## how: fallen (those who stood there lie down), away (they step aside and are gone), crown, candles.
func change(i: int, how: String, keep := 0) -> void:
	var r: Node3D = _dress[i]
	match how:
		"fallen", "away":
			var folk: Array = _folk[i]
			while folk.size() > keep:
				var m: Node3D = folk.pop_back()
				if how == "fallen":
					m.collapse()
					_lying[i].append(m)
				else:
					m.queue_free()
		"crown":
			for n in ["Crown", "Glint"]:
				if r.has_node(n):
					r.get_node(n).queue_free()
		"candles":
			for c in r.get_children():
				if c.has_meta("candle"):
					_flames(c, true)
			for k in 3:
				_light_on(Vector3(2.2 + k * 1.5, 0.7, -1.6), Color("ffc890"), 5.0, 1.3, r)


## One of the lying goes: raised (it walks with you now) or burnt.
func taken(i: int) -> void:
	var m = _lying[i].pop_front()
	if m != null:
		m.queue_free()


## Those you left lying in a room, up again.
func risen(i: int, kinds: Array) -> void:
	change(i, "away")
	while not _lying[i].is_empty():
		taken(i)
	for k in kinds.size():
		_stand(i, kinds[k], Vector3(2.6 + k * 1.3, 0, -1.8 + k * 1.2), -1.0)


# --------------------------------------------------------------------------------------------- those who walk
## led: those the Warden took away: they are simply not here any more.
## Puts your party where it stands: hero and dead are the rules' units ({id: unit}), order: who walks behind whom.
func party(hero: Dictionary, units: Dictionary, order: Array, room: int, led: Array = []) -> void:
	if _hero == null:
		_hero = _body(hero, false, room_at(room) + HERO_AT, 0.0, self, Color("6a5a48"))
		_trail = [_hero.position]
	_line = order.duplicate()
	for id in _dead.keys():
		if not order.has(id):
			var m: Node3D = _dead[id]
			_dead.erase(id)
			if led.has(id):
				m.queue_free()
			else:   # burnt, broken or laid to rest: it falls where it stands, and is gone when you look back
				m.collapse()
				var tw := m.create_tween()
				tw.tween_interval(6.0)
				tw.tween_callback(m.queue_free)
	for id in order:
		if not _dead.has(id) and units.has(id):
			var u: Dictionary = units[id]
			_dead[id] = _body(u, false, _hero.position + _rest_spot(order.find(id)), 0.0, self, Figure.kind_color(str(u.kind), false).lerp(Figure.BONE, 0.35))


## Where the nth of yours stands while you rest: round you, the first ones nearest.
func _rest_spot(n: int) -> Vector3:
	var a := [Vector3(-1.15, 0, 0.35), Vector3(1.15, 0, 0.35), Vector3(-2.2, 0, 0.0), Vector3(2.2, 0, 0.75), Vector3(-0.55, 0, 1.35), Vector3(0.6, 0, 1.4), Vector3(-1.75, 0, 1.3), Vector3(1.8, 0, 1.55)]
	return a[n % a.size()]


## Sets off from one room to the next; `arrived` says when you are there.
func walk(a: int, b: int) -> void:
	_path = way(a, b).slice(1)
	_path[-1] = _path[-1] + HERO_AT
	_path.push_front(room_at(a) + Vector3(0, 0, 0) if absf(_path[0].z - _hero.position.z) > 2.0 else Vector3(_hero.position.x + signf(_path[0].x - _hero.position.x) * 1.0, 0, room_at(a).z))
	walking = true
	hurry = false
	_hero.stride(true, PACE)
	for m in _dead.values():
		m.stride(true, PACE)


## Everyone in a room at once (the start, a run through the dark).
func stand(room: int) -> void:
	_path = []
	walking = false
	_hero.position = room_at(room) + HERO_AT
	_trail = [_hero.position]
	_hero.stride(false)
	for k in _line.size():
		if _dead.has(_line[k]):
			_dead[_line[k]].position = _hero.position + _rest_spot(k)
			_dead[_line[k]].stride(false)
	_focus = _look_at()


## The Warden: his body, his lamp, and where he is. now: no steps, he is simply there. close: he is upon you.
func warden(room: int, now := false, close := false) -> void:
	if _warden == null:
		_warden = _body({"kind": "The Crypt Warden", "key": "warden", "boss": true, "role": "vanguard", "mat": ["metal", "#6a6a60"]}, true, _w_spot(room), 0.0, self)
		_warden.scale = Vector3.ONE * 1.25
		_warden_lamp = _light_on(Vector3(0.5, 1.2, 0.5), Color("ff5a30"), 5.5, 2.2, _warden)
		_warden_lamp.set_meta("key", true)
		now = true
	if room == _w_at and not now:
		return
	if now or not _to[_w_at].has(room):   # a long way off in the dark: nobody saw him go
		_w_path = []
		_warden.position = _w_spot(room)
		_warden.stride(false)
	else:
		_w_path = way(_w_at, room).slice(1)
		_w_path[-1] = _w_spot(room)
		var far := 0.0
		var p := _warden.position
		for q in _w_path:
			far += p.distance_to(q)
			p = q
		_w_pace = maxf(2.6, far / (4.5 if walking or not close else 1.2))
		_warden.stride(true, _w_pace)
	_w_at = room


func _w_spot(room: int) -> Vector3:
	return room_at(room) + (Vector3(3.7, 0, -1.5) if room == 8 else WARDEN_AT)


func warden_seen(on: bool) -> void:
	if _warden:
		_warden.visible = on


## He is relieved, or broken: nobody walks these halls any more.
func warden_gone(broken: bool) -> void:
	if broken:
		_warden.collapse()
	_warden_lamp.create_tween().tween_property(_warden_lamp, "light_energy", 0.0, 2.0)


func warden_place() -> Vector3:
	return _warden.global_position if _warden else Vector3.ZERO


func hero_place() -> Vector3:
	return _hero.global_position if _hero else Vector3.ZERO


## Where one of yours stands on the screen (over its head).
func head_of(id: String) -> Vector2:
	return cam.unproject_position(_dead[id].global_position + Vector3(0, 1.7, 0)) if _dead.has(id) else Vector2(-999, -999)


## His keys, from where he is. far: rooms away; the farther, the quieter and the duller.
func keys(far: int) -> void:
	if not Sound.sfx_on or far > 4:
		return
	var i := randi() % 5 + 1
	_keys.stream = load("res://audio/sfx/keys_%d.ogg" % i)
	_keys.position = _warden.position
	_keys.volume_db = [1.0, -4.0, -11.0, -17.0, -23.0][far]
	_keys.pitch_scale = randf_range(0.86, 0.96) - far * 0.03
	_keys.play()


func light(n: float, now := false) -> void:
	_light_to = n
	if now:
		_light = n


## The camera is ours while you walk; a fight takes it for its own field.
func show_place(on: bool) -> void:
	visible = on
	set_process(on)
	if on:
		cam.make_current()
		_ear.make_current()
	else:
		_ear.clear_current()


func _look_at() -> Vector3:
	if walking:
		return _hero.position + Vector3(0, 0.6, 0)
	var r := Vector3.INF
	for i in SPOT.size():
		if room_at(i).distance_to(_hero.position) < 2.0:
			r = room_at(i)
	return (r if r != Vector3.INF else _hero.position) + Vector3(0, 0.4, 0.55)


# --------------------------------------------------------------------------------------------- every frame
func _process(dt: float) -> void:
	_t += dt
	if _hero == null:
		return
	if walking:
		_walk_step(dt)
	_follow(dt)
	if not _w_path.is_empty():
		var left := _go(_warden, _w_path, _w_pace * dt * rush * (HURRY if hurry and walking else 1.0), dt)
		if left:
			_warden.stride(false)
	elif _warden and _warden.position.distance_to(_hero.position) < 9.0 and not _warden.scattered():
		_face(_warden, _hero.position - _warden.position, dt)
	_light = move_toward(_light, _light_to, dt * 45.0)
	var f := _light / 100.0
	var flick := 1.0 + 0.05 * sin(_t * 9.0) + 0.04 * sin(_t * 23.0 + 1.0)
	_lamp.position = _hero.position + Vector3(0.5, 3.0, 1.5)
	_lamp.omni_range = lerpf(4.4, 12.5, sqrt(f))
	_lamp.light_energy = lerpf(0.6, 3.4, f) * flick
	_lamp.light_color = Color("d86a3a").lerp(FLAME, clampf(f * 2.0, 0.0, 1.0))
	_focus = _focus.lerp(_look_at(), 1.0 - exp(-dt * 3.5))
	cam.position = _focus + cam.basis.z * 17.5 * zoom
	_ear.position = _hero.position


func _face(m: Node3D, d: Vector3, dt: float) -> void:
	if Vector2(d.x, d.z).length() > 0.01:
		m.rotation.y = lerp_angle(m.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 9.0))


## Moves someone along a path; true when its end is reached.
func _go(m: Node3D, path: Array, step: float, dt: float) -> bool:
	while step > 0.0 and not path.is_empty():
		var d: Vector3 = path[0] - m.position
		d.y = 0.0
		var n := d.length()
		if n <= step:
			m.position = Vector3(path[0].x, m.position.y, path[0].z)
			path.pop_front()
			step -= n
		else:
			m.position += d / n * step
			_face(m, d, dt)
			step = 0.0
	return path.is_empty()


func _walk_step(dt: float) -> void:
	var done := _go(_hero, _path, PACE * dt * rush * (HURRY if hurry else 1.0), dt)
	if _trail.is_empty() or _trail[0].distance_to(_hero.position) > 0.2:
		_trail.push_front(_hero.position)
		if _trail.size() > 60:
			_trail.pop_back()
	if done:
		walking = false
		_hero.stride(false)
		arrived.emit()


## Yours follow in two files while you walk, and gather round you when you stop.
func _follow(dt: float) -> void:
	var pace := PACE * rush * (HURRY if hurry and walking else 1.0) * 1.12
	for k in _line.size():
		var m: Node3D = _dead.get(_line[k])
		if m == null:
			continue
		var goal: Vector3
		if walking:
			var back := 1.0 + floori(k / 2.0) * 1.0
			var j := mini(int(back / 0.2), _trail.size() - 1)
			var dir: Vector3 = (_trail[maxi(0, j - 1)] - _trail[j]).normalized()
			goal = _trail[j] + Vector3(-dir.z, 0, dir.x) * (0.45 if k % 2 else -0.45)
		else:
			goal = _hero.position + _rest_spot(k)
		var d := goal - m.position
		d.y = 0.0
		if d.length() > 0.08:
			m.position += d.normalized() * minf(d.length(), pace * dt)
			_face(m, d, dt)
			if not m.has_meta("walks"):
				m.set_meta("walks", true)
				m.stride(true, PACE)
		elif not walking and m.has_meta("walks"):
			m.remove_meta("walks")
			m.stride(false)
	if not walking:
		_face(_hero, Vector3(0.7, 0, 1.0), dt * 0.5)
