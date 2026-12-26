extends "res://scripts/night_place.gd"
## The Rat Warren by night: brick drains, and rooms dug out of the earth between them. The water in it rises and falls,
## rats run where the rules say there are rats, and the Rat King walks in the middle of his own.

const J := Vector2i(18, 0)
const C24 := Vector2i(6, -4)
const LOW := Vector2i(24, 4)
const TOP := Vector2i(24, -4)
const DEEP := [-0.12, 0.2, 0.62, 0.95]   # how high the water stands, by how deep the rules say it is
const RATS := 7            # in a room that has them

var _pools := {}           # room, or bay of a passage -> its water
var _levels := {}          # the same -> how high it is going to stand
var _packs: Array = []     # room -> its rats: [body, phase, from, to, where it was]
var _swarm: Array = []     # those that run round the King
var _has: Array = []       # room -> are there rats


func _init() -> void:
	spot = [Vector2i(0, 4), Vector2i(6, 4), Vector2i(6, 0), Vector2i(12, 4), Vector2i(12, -4), Vector2i(12, 0), Vector2i(18, 4), Vector2i(18, -4), Vector2i(24, 0)]
	turns = {"2-4": [C24], "5-6": [J], "5-7": [J], "6-8": [LOW], "7-8": [TOP]}
	lanes = [[spot[0], spot[1]], [spot[1], spot[2]], [spot[1], spot[3]], [spot[2], C24], [C24, spot[4]], [spot[2], spot[5]], [spot[3], spot[5]], [spot[4], spot[5]],
		[spot[3], spot[6]], [spot[5], J], [J, spot[6]], [J, spot[7]], [spot[4], spot[7]], [spot[6], LOW], [LOW, spot[8]], [spot[7], TOP], [TOP, spot[8]]]
	rubble = {"j": [Vector2i(18, 0), 0.0], "c24": [Vector2i(6, -3), 0.0], "e68": [Vector2i(22, 4), PI / 2.0], "e78": [Vector2i(22, -4), PI / 2.0]}
	ground = Color("6e573c")
	sky = Color("8a7a5c")
	sky_light = 0.6
	ambience = {"drips": 0.9, "rain": 0.12}
	floors = ["flags", "flags_gone", "dirt", "dirt_stony"]
	hunter_unit = {"kind": "The Rat King", "key": "ratking", "boss": true, "role": "striker", "mat": ["flesh", "#8a7058"]}
	hunter_size = 1.15
	hunter_lamp = Color("d9a050")
	hunter_sound = "rats"
	stair_at = Vector3(-3.6, 1.2, -0.6)
	arch = "drain_door"
	pit_side = "pit_side_earth"
	puts = {"court": {"br": Vector3(1.25, 0, 0)}}   # clear of the alcove's corner
	shapes = {
		"mouth": ["####.", "#####", ".####"],
		"gutter": ["..#####", "#######", "#####.."],
		"vats": ["#######", "#######", "..#####"],
		"sluice": ["..###..", "#######", "#######", "vv###vv", "vv###vv"],
		"nest": ["####...", "#######", "#######", "#######", "...####"],
		"hoard": ["#####", "#####", ".###."],
		"page": ["..###..", ".#####.", ".#####.", ".#####.", "......."],
		"pantry": ["c###c", "#####", ".###."],
		"court": ["..###..", "#######", "#######", "#######", ".#####."]}
	clutter = [["nest", 0.9], ["sacks", 0.8], ["barrel", 0.6], ["crates", 0.55], ["bone_bits", 0.9], ["log_hollow", 0.5], ["skulls", 0.55], ["debris_wood", 0.7], ["pit_prop", 0.8], ["nest_eggs", 0.9]]
	pit = {"sluice": "water"}
	walls = {"passage": ["drain_wall", "drain_wall_pipe", "drain_wall", "drain_wall_gnawed"]}


func build(rules: RefCounted) -> void:
	super.build(rules)
	for i in spot.size():
		_pools[i] = _sheet(room_bays(i), _look(WATER, 0.06, 0.4, 0.0, 0.72), DEEP[0])
		_packs.append([])
		_has.append(false)
	for b in _bays:
		if _bays[b] == -1:
			_pools[b] = _water(ground_at(b) + Vector3(0, DEEP[0], 0), Vector2(BAY, BAY), self, 0.72)
	changed(rules, true)


func _floor_kind(i: int, r: float) -> int:
	if i == -1:
		return 0 if r < 0.85 else 1
	return 2 if r < 0.6 else (3 if r < 0.8 else (0 if r < 0.92 else 1))


## Rooms are dug out of the earth; the passages between them are the city's old drains.
func _wall_at(b: Vector2i, i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	if i == -1:
		super._wall_at(b, i, at, yaw, root)
		return
	var of: Array = {"page": ["earth_shored", "earth_bones", "earth_bank"], "pantry": ["earth_shored", "earth_bank"], "nest": ["earth_burrows", "earth_burrow", "earth_bones"], "hoard": ["earth_bank", "earth_burrow", "earth_shored"],
		"court": ["earth_bones", "earth_burrows", "earth_bank"], "sluice": ["earth_bank", "earth_root", "earth_bank"], "gutter": ["earth_shored", "earth_burrow", "earth_bank"]}.get(_what[i], ["earth_burrow", "earth_bank", "earth_burrows", "earth_bank"])
	for k in 2:
		var along := Vector3((k - 0.5) * BAY / 2.0 * _wide_now, 0, -0.22).rotated(Vector3.UP, yaw)
		_bay_of_wall(of[_rng.randi() % of.size()], at + along, yaw + _rng.randf_range(-0.1, 0.1), root, _rng.randf_range(0.82, 1.0))


func changed(rules: RefCounted, now := false) -> void:
	for k in _pools:
		var d: int
		if k is int:
			d = rules.depth(k)
		else:   # a passage stands as deep as the shallower of the rooms it leaves
			d = 3
			for i in spot.size():
				if _beside(k, i):
					d = mini(d, rules.depth(i))
			d = 0 if d == 3 else d
		_levels[k] = DEEP[d]
		if now:
			_pools[k].position.y = DEEP[d]
	for i in spot.size():
		_has[i] = rules.rats.has(i)
		if _has[i] and _packs[i].is_empty():
			for n in RATS:
				var x := _rng.randf_range(-5.2, 5.2)
				var back := _rng.randf() < 0.7
				var a := Vector3(x, 0, _rng.randf_range(-3.1, -2.3) if back else _rng.randf_range(2.4, 3.2))
				_packs[i].append(_rat(room_at(i), put(i, a), put(i, Vector3(clampf(x + _rng.randf_range(-4.0, 4.0), -5.4, 5.4), 0, a.z + _rng.randf_range(-0.3, 0.5))), _rng.randf_range(0.42, 0.62)))


## Does this passage, as far as it runs straight on, leave that room?
func _beside(b: Vector2i, i: int) -> bool:
	for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		for n in range(1, 3):
			if _bays.get(b + d * n, -1) == i:
				return true
			if not _bays.has(b + d * n):
				break
	return false


func _rat(at: Vector3, a: Vector3, b: Vector3, size: float) -> Array:
	var n := KayKit.character("rat")
	n.scale = Vector3.ONE * size
	add_child(n)
	n.position = at + a
	var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
	if ap:
		ap.get_animation("walk").loop_mode = Animation.LOOP_LINEAR
		ap.play("walk")
	return [n, _rng.randf() * 10.0, at + a, at + b, at + a, ap]


func hunter(room: int, now := false, close := false) -> void:
	super.hunter(room, now, close)
	if _swarm.is_empty():
		for n in 12:
			var r := _rat(_hunter.position, Vector3.ZERO, Vector3.ZERO, _rng.randf_range(0.5, 0.75))
			_swarm.append(r)


func _process(dt: float) -> void:
	super._process(dt)
	for k in _pools:
		var p: Node3D = _pools[k]
		p.position.y = move_toward(p.position.y, _levels[k], dt * 0.35)
		p.visible = p.position.y > 0.0
	for i in _packs.size():
		var near := _hero != null and room_at(i).distance_to(_hero.position) < 16.0
		for c in _packs[i]:
			c[0].visible = near and _has[i]
			if c[5]:
				c[5].active = c[0].visible
			if c[0].visible:   # out, a rest, back, a rest
				var u := fmod((_t + c[1]) * 0.35, 2.0)
				_run(c, c[2].lerp(c[3], smoothstep(0.0, 0.7, u) if u < 1.0 else 1.0 - smoothstep(1.0, 1.7, u)))
	for n in _swarm.size():   # round his feet, never still
		var c: Array = _swarm[n]
		c[0].visible = _hunter.visible and not _hunter.scattered()
		if c[0].visible:
			var a: float = c[1] + _t * (0.5 + (n % 5) * 0.12) * (1 if n % 2 else -1)
			_run(c, _hunter.position + Vector3(cos(a), 0, sin(a) * 0.8) * (1.0 + (n % 4) * 0.28 + 0.15 * sin(_t * 2.0 + n)))


func _run(c: Array, p: Vector3) -> void:
	var d: Vector3 = p - c[4]
	if d.length() > 0.002:
		c[0].rotation.y = lerp_angle(c[0].rotation.y, atan2(d.x, d.z), 0.3)
	if c[5]:
		c[5].speed_scale = 1.8 if d.length() > 0.004 else 0.0
	c[0].position = p
	c[4] = p


# --------------------------------------------------------------------------------------------- the rooms
func _props(r: Node3D, at: Array) -> void:   # two props hold the roof up at the back
	for x in at:
		_own("pit_prop", Vector3(x, 0, -3.0), _rng.randf_range(-0.06, 0.06), 0.8, r)


func _room_mouth(r: Node3D, _i: int) -> void:
	_own("dead_stair", Vector3(-3.6, 0, -1.6), 0.0, 0.62, r)
	_light_on(Vector3(-3.6, 3.4, -0.8), Color("a8b8b4"), 5.5, 1.4, r)   # the street's rain comes down with you
	_own("barrel", Vector3(3.9, 0, -2.6), 0.2, 0.6, r)
	_own("debris_wood", Vector3(4.6, 0, 2.6), 0.8, 0.6, r)
	_own("crate", Vector3(4.9, 0, -2.2), 0.5, 0.6, r)
	_props(r, [1.6])


func _room_gutter(r: Node3D, i: int) -> void:
	_props(r, [-2.2, 1.4])
	_own("fire_ring", Vector3(3.8, 0, -1.6), 0.0, 0.6, r)
	_own("lamp", Vector3(3.8, 0.1, -1.6), 0.0, 0.9, r)
	_light_on(Vector3(3.8, 1.0, -1.5), Color("ff9a50"), 4.8, 1.5, r)
	_own("tent", Vector3(5.0, 0, -2.7), -0.4, 0.55, r)
	_own("stool", Vector3(2.8, 0, -1.0), 0.4, 0.6, r)
	_own("crates", Vector3(-4.6, 0, -2.6), 0.1, 0.55, r)
	_own("bucket", Vector3(-3.4, 0, -2.5), 0.0, 0.6, r)
	_stand(i, "Warren Bandit", Vector3(2.6, 0, -2.2), 0.6)
	_stand(i, "Tunnel Rat", Vector3(4.9, 0, -0.7), -1.2)


func _room_vats(r: Node3D, i: int) -> void:
	for k in 5:
		var at := Vector3([-5.0, -3.3, 1.9, 3.7, 5.3][k], 0, -2.5 + (k % 2) * 0.3)
		_own("cauldron", at, k * 0.7, 1.0, r)
	_own("cauldron", Vector3(4.9, 0, 2.5), 0.3, 1.0, r)
	for k in 3:   # hides on a line, and the apron
		_hide_on(r, Vector3(2.0 + k * 1.15, 1.55, -3.2), [Color("6a4a30"), Color("54402e"), Color("8a6a48")][k], 0.8 if k < 2 else 0.6)
	_own("pegs", Vector3(4.6, 1.4, -3.35), 0.0, 0.8, r)
	_own("workbench", Vector3(-4.6, 0, 2.6), PI, 0.6, r)
	_light_on(Vector3(3.6, 1.5, -1.8), Color("d8b070"), 4.0, 0.9, r)
	_stand(i, "Tannery Brute", Vector3(5.2, 0, -1.2), -1.0)


func _hide_on(r: Node3D, at: Vector3, c: Color, w: float) -> void:
	var b := BoxMesh.new()
	b.size = Vector3(w, 1.15, 0.05)
	var n := MeshInstance3D.new()
	n.mesh = b
	n.material_override = _look(c, 0.9)
	n.position = at
	n.rotation.z = _rng.randf_range(-0.05, 0.05)
	if w == 0.6:   # the apron
		n.set_meta("secret", true)
	r.add_child(n)


func _room_sluice(r: Node3D, _i: int) -> void:
	_own("gate", Vector3(3.8, 0, -3.1), 0.0, 0.8, r)
	var w := Node3D.new()   # the wheel: a rim, spokes and a hub
	w.position = Vector3(3.8, 1.5, -2.2)
	r.add_child(w)
	var rust := _look(Color("5a3020"), 0.9, 0.3)
	var rim := TorusMesh.new()
	rim.inner_radius = 0.72
	rim.outer_radius = 0.86
	var m := MeshInstance3D.new()
	m.mesh = rim
	m.material_override = rust
	m.rotation.x = PI / 2.0
	w.add_child(m)
	for k in 4:
		var s := BoxMesh.new()
		s.size = Vector3(1.55, 0.09, 0.09)
		var q := MeshInstance3D.new()
		q.mesh = s
		q.material_override = rust
		q.rotation.z = k * PI / 4.0
		w.add_child(q)
	_own("pier_bound", Vector3(2.2, 0, -2.9), 0.0, 0.5, r)
	_own("pier_bound", Vector3(5.4, 0, -2.9), 0.0, 0.5, r)
	_own("lantern_wall", Vector3(2.2, 1.4, -2.4), 0.0, 0.8, r)
	_light_on(Vector3(3.6, 2.0, -1.2), Color("ffb060"), 4.4, 1.1, r)
	_own("chain", Vector3(-4.4, 0, -2.7), 0.0, 0.8, r)
	_own("barrel", Vector3(-5.2, 0, 2.6), 0.0, 0.6, r)


func _room_nest(r: Node3D, _i: int) -> void:
	for k in 7:
		_own("nest", Vector3([1.8, 2.9, 4.1, 5.2, -3.6, -5.0, 4.8][k], 0, [-2.9, -2.4, -3.0, -2.2, -2.8, 2.6, 2.7][k]), k * 1.1, _rng.randf_range(0.8, 1.15), r)
	_own("bone_bits", Vector3(2.4, 0, -1.6), 0.0, 0.8, r)
	_own("ribcage", Vector3(3.7, 0.1, -1.8), 0.6, 0.5, r)
	var eyes := _look(Color("ffb050"), 0.5, 0.0, 2.2)
	for k in 26:   # the wall looks back
		var e := SphereMesh.new()
		e.radius = 0.028
		e.height = 0.056
		e.radial_segments = 6
		e.rings = 3
		var at := Vector3(_rng.randf_range(1.2, 5.6), _rng.randf_range(0.5, 2.1), -2.95)
		for s in [-0.05, 0.05]:
			var n := MeshInstance3D.new()
			n.mesh = e
			n.material_override = eyes
			n.position = at + Vector3(s, 0, 0)
			r.add_child(n)
	_light_on(Vector3(3.6, 0.8, -1.6), Color("c08040"), 3.6, 0.6, r)


func _room_hoard(r: Node3D, i: int) -> void:
	_own("gold_heap", Vector3(4.0, 0, -2.5), 0.3, 0.95, r)
	_own("coins", Vector3(2.7, 0, -1.8), 0.0, 0.8, r)
	_own("chair", Vector3(5.4, 0, -2.6), -0.6, 0.7, r)
	_own("candlestick", Vector3(2.2, 0, -2.8), 0.3, 0.8, r)
	_own("bell", Vector3(-4.6, 0, -2.6), 0.2, 0.5, r)
	_own("crates", Vector3(-3.2, 0, -2.8), 0.0, 0.5, r)
	_own("shelf_vials", Vector3(-5.4, 0, 2.7), PI, 0.6, r)
	_own("chest_great", Vector3(5.2, 0, 2.5), 2.8, 0.6, r)
	_light_on(Vector3(3.8, 1.4, -1.7), Color("e8d090"), 4.0, 0.9, r)
	_stand(i, "Warren Bandit", Vector3(2.4, 0, -1.2), 0.2)
	_stand(i, "Tannery Brute", Vector3(4.3, 0, -0.9), -0.6)
	_stand(i, "Tunnel Rat", Vector3(5.4, 0, 0.6), -1.4)


func _room_page(r: Node3D, _i: int) -> void:
	_props(r, [2.2, 5.2])
	var b := QuadMesh.new()
	b.size = Vector2(0.62, 0.84)
	var n := MeshInstance3D.new()
	n.mesh = b
	n.material_override = _look(Color("a8946a"), 0.9, 0.0, 0.12)
	n.position = Vector3(3.7, 1.9, -2.75)
	n.rotation.z = 0.06
	n.set_meta("secret", true)
	r.add_child(n)
	for k in 7:   # one line of it is larger than the rest
		var l := QuadMesh.new()
		l.size = Vector2(0.44 - (k * 7 % 3) * 0.06, 0.055 if k == 2 else 0.022)
		var ln := MeshInstance3D.new()
		ln.mesh = l
		ln.material_override = _look(Color("2a1c14"))
		ln.position = Vector3(0, 0.3 - k * 0.1, 0.01)
		n.add_child(ln)
	_own("altar_stone", Vector3(3.7, 0, -2.6), 0.0, 0.55, r)
	_candles(Vector3(3.0, 0, -1.9), 4, r)
	_candles(Vector3(4.5, 0, -1.9), 3, r)
	_own("skull_candle", Vector3(3.7, 0, -1.6), 0.0, 0.55, r)
	_own("bench_broken", Vector3(-3.8, 0, -2.4), 0.3, 0.7, r)
	_own("books_pile", Vector3(5.4, 0, 2.5), 0.4, 0.6, r)


func _room_pantry(r: Node3D, _i: int) -> void:
	for k in 5:
		_own("cabinet", Vector3([-5.0, -3.6, 2.2, 3.7, 5.2][k], 0, -2.7), 0.0, 0.75, r)
	_own("candles", Vector3(3.0, 0, -1.8), 0.0, 0.5, r)
	_light_on(Vector3(3.2, 0.8, -1.5), Color("ffb060"), 4.0, 1.2, r)
	_own("keg", Vector3(-5.2, 0, 2.6), 0.0, 0.6, r)
	_own("jar", Vector3(4.9, 0, 2.7), 0.0, 0.7, r)
	_own("bone_bits", Vector3(-3.4, 0, -1.7), 0.5, 0.7, r)


func _room_court(r: Node3D, _i: int) -> void:
	_own("lair_dais", Vector3(3.7, 0, -2.3), 0.0, 0.5, r)
	for k in 7:   # other people's chairs, heaped into one
		_own("chair", Vector3(3.7 + cos(k * 1.3) * 0.75, 0.2 + (k % 3) * 0.5, -3.0 + sin(k * 2.1) * 0.25), k * 0.9, 0.75, r)
	for s in [-1.0, 1.0]:
		_own("fire_bowl", Vector3(3.7 + s * 2.0, 0, -2.4), 0.0, 0.6, r)
		_own("nest", Vector3(3.7 + s * 1.3, 0, -1.7), s, 0.7, r)
	_light_on(Vector3(3.7, 1.8, -1.4), Color("d9a050"), 5.4, 1.6, r)
	_own("gold_heap", Vector3(-4.4, 0, -2.6), 0.5, 0.6, r)
	_own("skull", Vector3(2.2, 0, -1.2), 0.5, 0.3, r)
