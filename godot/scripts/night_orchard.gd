extends "res://scripts/night_place.gd"
## The Iron Orchard by night: clearings between rows of iron trees, under a low moon. The paths between them open and
## close as the rules say: roots come up out of the ground, or go back into it. The Mother comes up out of it too.

const HIGH_CORNERS := {"1-2": [Vector2i(6, -4)], "1-3": [Vector2i(6, 4)], "5-6": [Vector2i(18, 0)], "6-8": [Vector2i(24, 4)]}
## Where roots close a path: [its bay, its turn].
const SHUT_AT := {"1-2": [Vector2i(6, -2), 0.0], "1-3": [Vector2i(6, 2), 0.0], "1-5": [Vector2i(9, 0), PI / 2.0], "2-5": [Vector2i(12, -2), 0.0], "3-5": [Vector2i(12, 2), 0.0],
	"2-4": [Vector2i(15, -4), PI / 2.0], "3-6": [Vector2i(15, 4), PI / 2.0], "5-6": [Vector2i(18, 2), 0.0], "4-7": [Vector2i(21, -4), PI / 2.0],
	"7-8": [Vector2i(24, -2), 0.0], "6-8": [Vector2i(24, 2), 0.0]}
const DOWN := -2.6       # how deep the roots lie while a path is open
const BARK := Color("5b4636")
const RUST := Color("5e3524")

var _roots := {}         # a path -> what closes it
var _up := {}            # the same -> should it be closed?
var _fruit: Array = []   # what hangs in the trees, and sways


func _init() -> void:
	spot = [Vector2i(0, 0), Vector2i(6, 0), Vector2i(12, -4), Vector2i(12, 4), Vector2i(18, -4), Vector2i(12, 0), Vector2i(18, 4), Vector2i(24, -4), Vector2i(24, 0)]
	turns = HIGH_CORNERS
	lanes = [[spot[0], spot[1]], [spot[1], Vector2i(6, -4)], [Vector2i(6, -4), spot[2]], [spot[1], Vector2i(6, 4)], [Vector2i(6, 4), spot[3]], [spot[1], spot[5]], [spot[2], spot[5]], [spot[3], spot[5]],
		[spot[2], spot[4]], [spot[3], spot[6]], [spot[5], Vector2i(18, 0)], [Vector2i(18, 0), spot[6]], [spot[4], spot[7]], [spot[7], spot[8]], [spot[6], Vector2i(24, 4)], [Vector2i(24, 4), spot[8]]]
	rubble = {"c25": SHUT_AT["2-5"], "c56": SHUT_AT["5-6"], "e68": SHUT_AT["6-8"], "e78": SHUT_AT["7-8"]}
	ground = Color("5a4a38")
	sky = Color("93a08c")
	sky_light = 1.0
	ambience = {"wind": 0.5}
	floors = ["dirt", "dirt_roots", "dirt_stony", "dirt_bones"]
	pier = "iron_tree_b"
	hunter_unit = {"kind": "The Orchard Mother", "key": "mother", "boss": true, "role": "striker", "mat": ["wood", "#6a5a40"]}
	hunter_size = 1.2
	hunter_lamp = Color("c8a050")
	hunter_sound = "roots"
	stair_at = Vector3(-3.6, 1.2, -0.6)
	arch = "orch_door"
	pit_side = "pit_side_earth"
	clutter = [["stump", 0.8], ["thorn_creeping", 0.9], ["iron_tree_b", 0.8], ["log_hollow", 0.5], ["fern_dead", 0.8], ["stump_axe", 0.8], ["bucket", 0.6], ["toadstools", 0.9], ["boulder_moss", 0.6]]
	shapes = {
		"gap": ["#####..", "#######", "..####."],
		"rows": ["#######", "#######", "#######", ".#####.", "......."],
		"shed": ["#####", "#####", ".####"],
		"ring": ["..###..", ".#####.", "#######", "#######", ".#####."],
		"well": ["c###c", "#####", "#####", "#####", "c###c"],
		"sapling": ["..###..", "#######", "#######", ".#####.", "......."],
		"press": ["#######", "#######", "..####."],
		"hanging": ["#########", "#########", "#########"],
		"mother": ["..^^^..", "^^^^^^^", "#######", "#######", ".#####."]}


func build(rules: RefCounted) -> void:
	super.build(rules)
	for k in SHUT_AT:
		var n := Node3D.new()
		n.position = at_bay(SHUT_AT[k][0]) + Vector3(0, DOWN, 0)
		n.rotation.y = SHUT_AT[k][1]
		add_child(n)
		for i in 3:
			_own("earth_root", Vector3((i - 1) * 0.85, 0, _rng.randf_range(-0.2, 0.2)), _rng.randf_range(-0.5, 0.5), _rng.randf_range(0.75, 0.95), n)
		_own("thorn", Vector3(-0.55, 0, 0.35), 0.7, 1.0, n)
		_own("thorn_creeping", Vector3(0.5, 0, 0.4), 2.1, 1.0, n)
		_light_on(Vector3(0, 1.5, 0.9), Color("c07840"), 3.2, 0.9, n)
		_roots[k] = n
	changed(rules, true)


func changed(rules: RefCounted, now := false) -> void:
	for k in _roots:
		_up[k] = rules.shut.any(func(l): return "%d-%d" % l == k)
		if now:
			_roots[k].position.y = 0.0 if _up[k] else DOWN


func _process(dt: float) -> void:
	super._process(dt)
	for k in _roots:
		var n: Node3D = _roots[k]
		if not (_up[k] and walking):   # not while someone is still on that path
			n.position.y = move_toward(n.position.y, 0.0 if _up[k] else DOWN, dt * 3.2)
		n.visible = n.position.y > DOWN + 0.05
	for i in _fruit.size():
		_fruit[i].rotation.z = 0.09 * sin(_t * 0.9 + i * 1.7)


func _floor_kind(i: int, r: float) -> int:
	if i == -1:
		return 1 if r < 0.45 else (0 if r < 0.85 else 2)
	return 0 if r < 0.62 else (1 if r < 0.82 else (2 if r < 0.94 else 3))


## No walls: a fence grown over, with the rows of the orchard behind it.
func _wall_at(b: Vector2i, i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	var out := Vector3(0, 0, -1).rotated(Vector3.UP, yaw)
	var of: Array = {"gap": ["spear_fence", "fence_grown"], "rows": ["fence_grown", "spear_fence", "fence_grown"], "shed": ["orch_wall", "orch_wall", "fence_grown"], "ring": ["orch_hedge", "orch_hedge", "earth_root"],
		"well": ["orch_wall"], "sapling": ["earth_bank", "orch_hedge"], "press": ["orch_wall", "fence_grown"], "hanging": ["orch_hedge", "spear_fence"], "mother": ["orch_hedge"]}.get(_what[i] if i >= 0 else "", ["orch_wall", "fence_grown", "orch_hedge", "earth_bank"])
	var piece: String = of[absi(b.x * 5 + b.y * 3) % of.size()]
	_bay_of_wall(piece, at, yaw, root, S if piece.begins_with("orch") else 0.8)
	var view := yaw == 0.0 and (_bays.has(b - Vector2i(0, 2)) or _bays.has(b - Vector2i(0, 3)))   # someone north of here looks this way
	if (b.x + b.y) % 3 != 0 and (yaw == 0.0 or i != -1) and not view:
		_own(["iron_tree", "iron_tree_b", "tree_bare", "iron_tree_split", "tree_twisted"][_rng.randi() % 5], at + out * _rng.randf_range(1.0, 1.6), _rng.randf() * TAU, _rng.randf_range(0.95, 1.3), root)
	elif _rng.randf() < 0.5:
		_own(["thorn", "thorn_creeping", "stump"][_rng.randi() % 3], at - out * 0.35 + Vector3(_rng.randf_range(-0.5, 0.5), 0, 0).rotated(Vector3.UP, yaw), _rng.randf() * TAU, 0.8, root)


# --------------------------------------------------------------------------------------------- the rooms
## An iron fruit on a wire: a head-sized thing with something of a face, that turns a little.
func _hang(r: Node3D, at: Vector3, wire := 0.7, size := 0.17) -> void:
	var n := Node3D.new()
	n.position = at
	r.add_child(n)
	var line := BoxMesh.new()
	line.size = Vector3(0.012, wire, 0.012)
	var ball := SphereMesh.new()
	ball.radius = size
	ball.height = size * 2.3
	ball.radial_segments = 10
	ball.rings = 6
	for x in [[line, Color("2a221c"), Vector3(0, -wire / 2.0, 0)], [ball, RUST, Vector3(0, -wire - size, 0)]]:
		var m := MeshInstance3D.new()
		m.mesh = x[0]
		m.material_override = _look(x[1], 0.7, 0.4)
		m.position = x[2]
		n.add_child(m)
	for s in [-1.0, 1.0]:   # shut eyes
		var e := BoxMesh.new()
		e.size = Vector3(size * 0.42, 0.012, 0.012)
		var m := MeshInstance3D.new()
		m.mesh = e
		m.material_override = _look(Color("1a0f0a"))
		m.position = Vector3(s * size * 0.42, -wire - size * 0.85, size * 0.93)
		n.add_child(m)
	var tag := QuadMesh.new()
	tag.size = Vector2(0.11, 0.06)
	var t := MeshInstance3D.new()
	t.mesh = tag
	t.material_override = _look(Color("a8a490"), 0.5, 0.5)
	t.position = Vector3(0.05, -wire * 0.75, 0.03)
	n.add_child(t)
	_fruit.append(n)


func _room_gap(r: Node3D, _i: int) -> void:
	_own("spear_fence_down", Vector3(-3.6, 0, -2.2), 0.2, 0.9, r)
	_own("gate_post", Vector3(-5.0, 0, -2.8), 0.0, 0.8, r)
	_own("gate_post", Vector3(-2.2, 0, -2.8), 0.0, 0.8, r)
	_light_on(Vector3(-3.6, 3.2, -1.4), Color("b8c4a8"), 6.0, 1.4, r)   # the road, and what the moon leaves of it
	_own("cart", Vector3(4.0, 0, -2.5), 0.5, 0.7, r)
	_own("spade", Vector3(2.6, 0, -2.6), 0.4, 0.7, r)
	_own("stump_axe", Vector3(4.8, 0, 2.6), 0.0, 0.7, r)


func _room_rows(r: Node3D, i: int) -> void:
	for k in 3:
		_own(["iron_tree", "iron_tree_b", "iron_tree_split"][k], Vector3([-4.9, 2.0, 5.2][k], 0, -2.9), k * 1.3, 1.0, r)
	_own("ash_heap", Vector3(3.6, 0, -1.9), 0.0, 0.8, r)   # the leaves they rake
	_own("lantern_wall", Vector3(5.0, 1.3, -2.6), 0.0, 0.8, r)
	_light_on(Vector3(4.6, 1.5, -2.0), Color("ff9a50"), 4.8, 1.3, r)
	_stand(i, "Rust Knight", Vector3(2.8, 0, -1.7), 0.7)
	_stand(i, "Thorn Troll", Vector3(4.8, 0, -1.2), -0.8)


func _room_shed(r: Node3D, _i: int) -> void:
	_own("workbench", Vector3(3.6, 0, -2.7), 0.0, 0.8, r)
	_own("roofed", Vector3(-4.4, 0, -2.6), 0.2, 0.7, r)
	_own("pegs", Vector3(3.6, 1.5, -3.3), 0.0, 1.0, r)
	_own("arms_rack", Vector3(5.4, 0, -2.6), -0.3, 0.6, r)
	_own("bucket", Vector3(2.1, 0, -2.2), 0.0, 0.7, r)
	_own("scarecrow", Vector3(-3.6, 0, 2.7), 2.6, 0.7, r)
	_own("lamp", Vector3(4.1, 0.75, -2.6), 0.0, 0.9, r)
	_light_on(Vector3(4.0, 1.5, -2.0), Color("ffb060"), 4.4, 1.3, r)
	_own("rope", Vector3(2.9, 0, -1.6), 0.0, 0.8, r)


func _room_ring(r: Node3D, _i: int) -> void:
	_own("open_grave", Vector3(3.6, 0, -2.0), 0.0, 0.6, r)
	_own("mourner", Vector3(3.6, 0, -2.9), 0.0, 0.62, r)
	for k in 7:   # planted so close that no hand gets through
		var a := PI + k * PI / 6.0
		_own(["iron_tree", "iron_tree_b"][k % 2], Vector3(3.6 + cos(a) * 1.9, 0, -2.0 + sin(a) * 1.3), k * 0.9, 0.42, r)
	for k in 4:
		_own("thorn", Vector3(2.0 + k * 1.05, 0, -0.95), k * 1.2, 0.7, r)
	_candles(Vector3(3.6, 0, -1.5), 3, r)
	_own("tree_yew", Vector3(-4.9, 0, -2.9), 0.4, 0.6, r)


func _room_well(r: Node3D, _i: int) -> void:
	_own("well", Vector3(3.7, 0, -2.0), 0.3, 0.8, r)
	for k in 14:   # forty cans, near enough
		var a := k * 0.62
		_own("bucket", Vector3(3.7 + cos(a) * (1.5 + (k % 3) * 0.35), 0, -1.9 + sin(a) * (0.9 + (k % 3) * 0.2)), k * 1.0, 0.5, r)
	_light_on(Vector3(3.7, 1.8, -1.2), Color("b0bca0"), 4.0, 0.9, r)
	_own("tree_willow", Vector3(-4.7, 0, -2.8), 0.0, 0.6, r)
	_own("boulder_moss", Vector3(5.4, 0, 2.6), 0.4, 0.6, r)


func _room_sapling(r: Node3D, _i: int) -> void:
	_own("earth_bank", Vector3(3.7, 0, -2.9), 0.0, 0.7, r)
	_own("stone_ring", Vector3(3.7, 0, -1.9), 0.0, 0.5, r)
	_own("iron_tree", Vector3(3.7, 0, -1.9), 0.4, 0.24, r)
	_hang(r, Vector3(3.95, 0.72, -1.6), 0.12, 0.08)
	_light_on(Vector3(3.7, 1.0, -1.2), Color("e0c080"), 3.4, 1.3, r)
	for k in 5:
		_own(["toadstools", "grass", "toadstools_pale", "grass_seed", "fern_dead"][k], Vector3(2.2 + k * 0.75, 0, -2.6 + (k % 2) * 1.6), k * 1.0, 0.7, r)
	_own("bucket", Vector3(2.5, 0, -1.4), 0.3, 0.5, r)
	_own("tree_twisted_b", Vector3(-5.0, 0, -2.8), 0.0, 0.6, r)


func _room_press(r: Node3D, i: int) -> void:
	_own("stone_ring", Vector3(4.0, 0, -2.1), 0.0, 0.75, r)
	_own("cauldron", Vector3(4.0, 0, -2.1), 0.0, 1.3, r)
	var beam := _own("pit_prop_fallen", Vector3(4.0, 1.3, -2.1), 0.5, 0.7, r)
	if beam:
		beam.rotation.y = 0.5
	_own("barrel_rack", Vector3(-4.6, 0, -2.8), 0.0, 0.7, r)
	_own("barrel", Vector3(-3.0, 0, -2.7), 0.0, 0.7, r)
	_own("barrel_tipped", Vector3(5.2, 0, 2.6), 0.6, 0.6, r)
	_own("keg", Vector3(2.0, 0, -2.9), 0.0, 0.7, r)
	_light_on(Vector3(3.6, 1.8, -1.2), Color("ff8a48"), 4.6, 1.2, r)
	_stand(i, "Rust Knight", Vector3(2.4, 0, -1.6), 0.9)
	_stand(i, "Thorn Troll", Vector3(5.5, 0, -1.5), -0.9)
	_stand(i, "Sap Weaver", Vector3(4.1, 0, -0.6), PI)


func _room_hanging(r: Node3D, _i: int) -> void:
	_own("tree_gallows", Vector3(3.9, 0, -2.4), 0.0, 1.0, r)
	_own("iron_tree_cages", Vector3(-4.4, 0, -2.7), 0.6, 0.8, r)
	for k in 9:
		_hang(r, Vector3(1.9 + (k % 5) * 0.95, 3.1 + (k % 2) * 0.3, -2.6 + (k % 3) * 0.7), 0.7 + (k % 4) * 0.28)
	for k in 4:
		_hang(r, Vector3(-5.4 + k * 0.75, 2.9, -2.2 + (k % 2) * 0.5), 0.6 + (k % 3) * 0.3)
	_light_on(Vector3(3.8, 1.2, -1.0), Color("d8a060"), 4.8, 1.3, r)
	_own("chest_open", Vector3(5.4, 0, 2.5), 2.8, 0.6, r)


func _room_mother(r: Node3D, _i: int) -> void:
	_own("iron_tree_split", Vector3(3.7, 0, -3.1), 0.0, 1.35, r)
	for s in [-1.0, 1.0]:
		_own("earth_root", Vector3(3.7 + s * 1.9, 0, -2.5), s * 0.6, 0.9, r)
		_own("fire_basket", Vector3(3.7 + s * 2.1, 0, -1.6), 0.0, 0.6, r)
	for k in 5:
		_hang(r, Vector3(2.0 + k * 0.85, 3.0, -2.2 + (k % 2) * 0.4), 0.5 + (k % 3) * 0.3)
	_light_on(Vector3(3.7, 1.8, -1.2), Color("d8a050"), 5.4, 1.6, r)
	_own("grave_angel", Vector3(-4.8, 0, -2.8), 0.3, 0.6, r)
	_own("bucket", Vector3(2.4, 0, -1.0), 0.0, 0.6, r)
