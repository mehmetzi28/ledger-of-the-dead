extends "res://scripts/night_place.gd"
## Vane Abbey by night: rooms round a drowned cloister, and the Hunger in the middle of its reading. On its feet it is
## whoever it wears: their body, gilt with ink, and a mask of wax. Only at the last page do you see what is under it.

const WALK := Vector2i(9, 0)      # the west side of the cloister
const EAST := Vector2i(15, 0)     # and the east side
const LOW := Vector2i(22, 0)
const DEEP := Vector2i(25, 4)
const GILT := Color("b8914a")     # the ink it writes them in
const INK := Color("030405")

var _worn := ""                   # whom it wears: a new face is a new body


func _init() -> void:
	spot = [Vector2i(-1, 0), Vector2i(5, 0), Vector2i(9, -4), Vector2i(9, 4), Vector2i(15, -4), Vector2i(15, 4), Vector2i(19, 0), Vector2i(22, 4), Vector2i(25, -4)]
	turns = {"1-2": [WALK], "1-3": [WALK], "1-6": [WALK, WALK + Vector2i(0, -1), EAST + Vector2i(0, -1), EAST], "4-6": [EAST], "5-6": [EAST], "6-7": [LOW], "7-8": [DEEP]}
	lanes = [[spot[0], spot[1]], [spot[1], WALK], [spot[2], spot[3]], [spot[4], spot[5]], [WALK + Vector2i(0, -1), EAST + Vector2i(0, -1)], [WALK, EAST], [WALK + Vector2i(0, 1), EAST + Vector2i(0, 1)],
		[EAST, spot[6]], [spot[2], spot[4]], [spot[3], spot[5]], [spot[5], spot[7]], [spot[6], LOW], [LOW, spot[7]], [spot[7], DEEP], [DEEP, spot[8]], [spot[4], spot[8]]]
	rubble = {"n": [Vector2i(12, -4), PI / 2.0], "s": [Vector2i(12, 4), PI / 2.0], "walk": [Vector2i(12, -1), PI / 2.0], "e48": [Vector2i(20, -4), PI / 2.0], "e78": [Vector2i(25, 1), 0.0]}
	ground = Color("3a3830")
	sky = Color("8a8570")
	sky_light = 0.34
	ambience = {"drips": 0.45, "wind": 0.3}
	floors = ["flags", "flags_grave", "flags_split", "flags_carved"]
	hunter_unit = {"kind": "The Hunger", "key": "hunger", "boss": true, "role": "hexer", "mat": ["flesh", "#877f6a"]}
	hunter_size = 1.12
	hunter_lamp = Color("d8b45a")
	hunter_sound = "reads"
	stair_at = Vector3(-3.4, 1.2, -0.4)
	longer = [[2, 8, 16], [-2, 2]]
	arch = "abb_door"
	clutter = [["books_pile", 0.9], ["great_scrolls", 0.65], ["abb_chained", 0.7], ["jars", 0.8], ["lectern", 0.8], ["candle_stand", 0.7], ["bench_books", 0.6], ["pot", 0.8]]
	shapes = {
		"drowned": ["vvvv...", "vv#####", "vv#####", "vv####.", "vvvv..."],
		"porch": ["#####", "#####", ".###."],
		"masks": ["..#..", "#####", "#####", "#####", "....."],
		"warm": ["c###c", "#####", "#####", "#####", "c###c"],
		"stacks": ["#####", "#####", "#####", "#####", "#####"],
		"oswin": ["c###c", "#####", "c###c"],
		"seats": ["c###c", "#####", "#####", ".###.", "....."],
		"desks": ["#######", "#######", ".#####."],
		"last": [".^^^^^.", "^^^^^^^", "#######", "#######", "..###.."]}
	tall = {"drowned": 1.0, "porch": 1.0, "masks": 1.1, "warm": 0.85, "stacks": 1.35, "oswin": 0.85, "seats": 1.3, "desks": 1.1, "last": 1.45}
	puts = {"last": {"back": true, "br": Vector3(-3.7, 0, -2.4)}}
	pit = {"drowned": "water"}
	walls = {"": ["abb_wall", "abb_wall_panes", "abb_wall"], "passage": ["room_wall_tracery", "abb_wall", "room_wall_tombs", "abb_wall_ink", "abb_wall_painted"],
		"drowned": ["room_wall_cracked", "room_wall", "room_wall_fallen"], "porch": ["abb_wall_painted", "abb_wall", "abb_wall_panes"], "stacks": ["abb_wall_books", "abb_wall_books", "abb_wall"], "oswin": ["abb_wall_ink", "abb_wall", "abb_wall_books"],
		"seats": ["abb_wall_painted", "abb_wall_panes"], "desks": ["abb_wall_panes", "abb_wall", "abb_wall_books"], "last": ["abb_wall_ink", "abb_wall_books", "abb_wall_ink"]}
	paves = {"masks": [["tiles_worn", 5], ["flags_b", 3]], "warm": [["boards", 6], ["boards_broken", 1]], "stacks": [["boards", 6], ["boards_broken", 2]], "oswin": [["boards", 5], ["boards_broken", 3]], "seats": [["tiles", 6], ["tiles_worn", 3]], "desks": [["boards", 7], ["boards_broken", 1]],
		"last": [["boards_broken", 3], ["boards", 4]]}


func build(rules: RefCounted) -> void:
	super.build(rules)
	_garth()
	changed(rules, true)


## The cloister's middle: grass that has not seen the sun, and a pool the ink has got into.
func _garth() -> void:
	var r := Node3D.new()
	r.position = at_bay(Vector2i(12, 0)) + Vector3(0, 0, BAY / 2.0)
	add_child(r)
	for k in 5:
		if k != 2:   # there is a way in
			_own("abb_cloister_b" if k % 2 else "abb_cloister", Vector3((k - 2) * BAY, 0, -BAY - 0.05), 0.0, S, r)
	_ink(Vector3(0, 0.02, 0), Vector2(2.3, 1.4), r)
	_own("ink_kerb", Vector3.ZERO, 0.0, 1.45, r)
	for k in 26:
		var a := _rng.randf_range(0, TAU)
		_own(["grass_dry", "grass_bent", "fern_dead", "grass_dry"][k % 4], Vector3(cos(a) * _rng.randf_range(2.6, 5.6), 0, sin(a) * _rng.randf_range(1.6, 2.2)), a, _rng.randf_range(0.5, 0.8), r)
	_own("tree_bare", Vector3(4.4, 0, 0.9), 1.0, 0.42, r)
	_own("grave_ledger", Vector3(-4.2, 0, 0.6), 0.2, 0.6, r)
	_light_on(Vector3(0, 3.2, 0.4), Color("a8a890"), 6.5, 0.9, r)


func _ink(at: Vector3, size: Vector2, parent: Node3D) -> MeshInstance3D:
	var c := CylinderMesh.new()
	c.top_radius = 1.0
	c.bottom_radius = 1.0
	c.height = 0.02
	c.radial_segments = 28
	var n := MeshInstance3D.new()
	n.mesh = c
	n.material_override = _look(INK, 0.04, 0.6)
	n.position = at
	n.scale = Vector3(size.x * 0.85, 1.0, size.y * 0.85)
	parent.add_child(n)
	return n


# --------------------------------------------------------------------------------------------- whom it wears
func changed(rules: RefCounted, _now := false) -> void:
	if rules.gone:
		return
	var f: Dictionary = rules.face()
	var bare: bool = f.is_empty() or rules.at == 8   # you stand before it, or it has nobody left
	var who := "" if bare else "%s %s" % [f.n, f.k]
	if who == _worn and _hunter != null:
		return
	_worn = who
	if bare:
		hunter_unit = {"kind": "The Hunger", "key": "hunger", "boss": true, "role": "hexer", "mat": ["flesh", "#877f6a"]}
	else:
		hunter_unit = {"kind": f.k, "key": who, "role": ROLES.get(f.k, "striker"), "mat": [MATS.get(f.k, "bone"), "#cfc4a8"]}
	if _hunter == null:
		return
	var old := _hunter   # it changes where it stands, in the middle of a step
	_hunter = _body(hunter_unit, bare, old.position, old.rotation.y, self, null if bare else GILT)
	_hunter.ground = old.ground
	_hunter.scale = Vector3.ONE * hunter_size
	_hunter.visible = old.visible
	_hunter_lamp = _light_on(Vector3(0.5, 1.2, 0.5), hunter_lamp, 5.5, 2.2, _hunter)
	_hunter_lamp.set_meta("key", true)
	_hunter.stride(not _w_path.is_empty(), _w_pace)
	_mask()
	old.queue_free()


func hunter(room: int, now := false, close := false) -> void:
	var fresh := _hunter == null
	var was := _w_at
	super.hunter(room, now, close)
	if room != was and not _w_path.is_empty():   # round the well, not through it
		var by := [_w_spot(8) + Vector3(-2.3, 0, 2.4), _w_spot(8) + Vector3(-2.3, 0, 0)]
		if room == 8:
			_w_path = _w_path.slice(0, -1) + by + _w_path.slice(-1)
		elif was == 8:
			_w_path = [by[1], by[0], room_at(8)] + _w_path
	if fresh:
		if _worn != "":   # the shared code makes foes of hunters; this one is one of yours
			_hunter.queue_free()
			_hunter = _body(hunter_unit, false, _w_spot(room), 0.0, self, GILT)
			_hunter.scale = Vector3.ONE * hunter_size
			_hunter_lamp = _light_on(Vector3(0.5, 1.2, 0.5), hunter_lamp, 5.5, 2.2, _hunter)
			_hunter_lamp.set_meta("key", true)
		_mask()


## The wax over its face.
func _mask() -> void:
	if _worn == "" or not _hunter.j.has("head"):
		return
	var m := _own("abb_mask", Vector3.ZERO, 0.0, 1.0, _hunter.j.head)
	if m:
		m.name = "Mask"
		m.position = Vector3(0, 0.24, 0.3)
		m.scale = Vector3.ONE * 1.6


# --------------------------------------------------------------------------------------------- the rooms
func _room_drowned(r: Node3D, _i: int) -> void:
	_own("dead_stair", Vector3(-3.4, 0, -1.4), 0.0, 0.62, r)
	_light_on(Vector3(-3.4, 3.4, -0.6), Color("a0b0a4"), 5.5, 1.3, r)   # the river, with the moon on it
	_own("drowned_chained", Vector3(3.8, 0, -2.7), 0.2, 0.75, r)
	_own("reeds", Vector3(-5.2, 0, 2.2), 0.0, 0.7, r)
	_own("chain", Vector3(4.8, 0, 2.6), 0.6, 0.8, r)
	_own("skull_candle", Vector3(2.3, 0, -3.0), 0.2, 0.6, r)


func _room_porch(r: Node3D, i: int) -> void:
	_own("bier", Vector3(-4.4, 0, -2.6), 0.1, 0.7, r)
	_own("coffin", Vector3(-4.8, 0, 2.5), 0.3, 0.5, r)
	_own("lantern_wall", Vector3(3.8, 1.5, -3.3), 0.0, 0.9, r)
	_light_on(Vector3(3.8, 1.7, -2.6), Color("ffb868"), 4.6, 1.3, r)
	_own("bench_carved", Vector3(3.8, 0, -3.0), 0.0, 0.7, r)
	_own("pot", Vector3(5.6, 0, 2.6), 0.0, 0.7, r)
	_stand(i, "Plague-Year Mourner", Vector3(3.0, 0, -1.9), -0.4)
	_stand(i, "Drowned Novice", Vector3(4.7, 0, -1.5), -0.7)


func _room_masks(r: Node3D, _i: int) -> void:
	for k in 5:
		_own("abb_faces", Vector3([-4.9, -3.2, 2.0, 3.7, 5.4][k], 0, -3.2), 0.0, 0.86, r)
	_own("table", Vector3(-4.4, 0, 2.6), 0.1, 0.6, r)   # where they were cast
	_own("pot", Vector3(-3.2, 0, 2.6), 0.0, 0.6, r)
	var fresh := _own("abb_mask", Vector3(3.7, 1.42, -2.55), 0.0, 1.5, r)
	if fresh:
		fresh.name = "Fresh"
		fresh.set_meta("secret", true)
	_candles(Vector3(2.9, 0, -2.2), 4, r)
	_candles(Vector3(4.7, 0, -2.2), 3, r)
	_light_on(Vector3(3.7, 1.9, -1.6), Color("ffd8a0"), 4.2, 1.2, r)


func _room_warm(r: Node3D, _i: int) -> void:
	_own("ruin_hearth", Vector3(3.8, 0, -3.0), 0.0, 0.62, r)
	_own("fire_ring", Vector3(3.8, 0, -1.7), 0.0, 0.62, r)
	_light_on(Vector3(3.8, 0.8, -1.5), Color("ff8a3c"), 6.0, 2.2, r)
	_own("fire_bowl", Vector3(3.8, 0, -1.7), 0.0, 0.5, r)
	for s in [-1.0, 1.0]:
		_own("bench_long", Vector3(3.8 + s * 1.9, 0, -1.4), s * PI / 2.0, 0.62, r)
	_own("great_scrolls", Vector3(-4.6, 0, -3.0), 0.0, 0.62, r)
	_own("books_pile", Vector3(5.4, 0, 0.5), 0.4, 0.6, r)
	_own("bucket", Vector3(-5.2, 0, 2.6), 0.0, 0.6, r)


func _room_oswin(r: Node3D, _i: int) -> void:
	_own("abb_desk_lit", Vector3(3.8, 0, -2.6), PI, 1.0, r)
	_own("stool", Vector3(3.8, 0, -1.7), 0.2, 0.6, r)
	_own("chain", Vector3(4.9, 0.9, -3.2), 0.0, 0.8, r)
	_light_on(Vector3(4.2, 1.6, -2.1), Color("ffc070"), 4.4, 1.6, r)
	_own("great_bookcase", Vector3(-4.6, 0, -3.1), 0.0, 0.62, r)
	_own("great_bookcase_fallen", Vector3(-4.4, 0, 2.5), 0.2, 0.6, r)
	for k in 9:   # the margin goes on over the wall
		_written(r, Vector3(2.2 + (k % 3) * 0.12, 2.0 - k * 0.12, -3.38), 0.9 - (k * 7 % 4) * 0.12)
	_scraps(r, 10)


## A line of writing on a wall.
func _written(r: Node3D, at: Vector3, w: float) -> void:
	var q := QuadMesh.new()
	q.size = Vector2(w, 0.035)
	var n := MeshInstance3D.new()
	n.mesh = q
	n.material_override = _look(Color("120d0a"))
	n.position = at
	r.add_child(n)


## Pages on the floor.
func _scraps(r: Node3D, n: int) -> void:
	for k in n:
		var q := QuadMesh.new()
		q.size = Vector2(0.24, 0.32)
		var m := MeshInstance3D.new()
		m.mesh = q
		m.material_override = _look(Color("a8987a"), 0.95)
		m.position = Vector3(_rng.randf_range(-5.6, 5.6), 0.02 + k * 0.001, _rng.randf_range(-3.0, 3.0))
		m.rotation = Vector3(-PI / 2.0, _rng.randf_range(0, TAU), 0)
		r.add_child(m)


func _room_seats(r: Node3D, _i: int) -> void:
	var left_there := [["bucket", 0.4], ["keys", 0.55], ["blade", 0.4], ["books_few", 0.5], ["pebbles", 0.4], ["crown", 1.1]]
	for k in 7:
		var a := lerpf(-1.25, 1.25, k / 6.0)
		var at := Vector3(3.2 + sin(a) * 2.6, 0, -1.0 - cos(a) * 2.0)
		_own("abb_seat", at, -a * 0.85, 0.62, r)
		if k < 6:
			var on := at + Vector3(0, 0.36, 0.1).rotated(Vector3.UP, -a * 0.85)
			if k == 0:   # the tanner's apron, over the arm
				_cloth(r, on + Vector3(0, 0.02, 0.12), -a * 0.85)
			else:
				var o := _own(left_there[k][0], on, -a * 0.85 + 0.3, left_there[k][1], r)
				if o and k == 2:
					o.rotation.z = 1.35
				if o and k in [1, 5]:
					o.name = "Taken%d" % k
		else:
			_light_on(at + Vector3(-0.2, 1.4, 0.7), Color("ffe0a8"), 2.8, 1.5, r)
	_candles(Vector3(3.2, 0, -1.3), 4, r)
	_own("candle_stand", Vector3(-4.6, 0, -2.7), 0.0, 0.7, r)
	_own("grave_ledger", Vector3(-3.6, 0, 2.3), 0.0, 0.6, r)


func _cloth(r: Node3D, at: Vector3, yaw: float) -> void:
	var b := BoxMesh.new()
	b.size = Vector3(0.36, 0.03, 0.5)
	var n := MeshInstance3D.new()
	n.mesh = b
	n.material_override = _look(Color("7a5636"), 0.9)
	n.position = at
	n.rotation = Vector3(0.35, yaw, 0)
	r.add_child(n)


func _room_stacks(r: Node3D, i: int) -> void:
	for k in 4:
		_own("great_bookcase", Vector3([-5.0, -3.5, 2.2, 5.3][k], 0, -3.1), 0.0, 0.66, r)
	_own("abb_chained", Vector3(3.75, 0, -2.9), 0.0, 0.75, r)
	_own("abb_chained", Vector3(-4.2, 0, 2.6), 0.0, 0.7, r)
	_own("abb_chained", Vector3(4.6, 0, 2.7), 0.0, 0.7, r)
	_own("candle_stand", Vector3(2.0, 0, -2.0), 0.0, 0.7, r)
	_light_on(Vector3(2.6, 1.5, -1.7), Color("ffc888"), 4.4, 1.2, r)
	_stand(i, "Chained Lector", Vector3(3.6, 0, -1.5), -0.3)
	_stand(i, "Drowned Novice", Vector3(5.1, 0, -0.5), -1.1)
	_stand(i, "Ink Wraith", Vector3(2.4, 0, -1.0), 0.2)


func _room_desks(r: Node3D, _i: int) -> void:
	for k in 8:
		var at := Vector3([-5.3, -3.9, -2.5, 2.4, 3.8, 5.2, -4.6, 4.6][k], 0, -2.6 if k < 6 else 2.5)
		_own("abb_desk_lit" if k in [1, 4] else "abb_desk", at, PI, 0.8, r)
		if k != 4:   # that one is for you
			var s := _body({"kind": "Weeping Unnamed" if k % 2 else "Drowned Novice", "key": "scribe%d" % k, "role": "mender", "mat": ["cloth", "#8b8c83"]}, true, at + Vector3(0, 0, -0.62), 0.0, r)
			s.scale = Vector3.ONE * 0.92
	_light_on(Vector3(3.8, 1.4, -1.6), Color("ffc070"), 4.4, 1.5, r)
	_light_on(Vector3(-3.9, 1.4, -1.7), Color("ffc070"), 3.8, 0.9, r)
	_scraps(r, 14)


func _room_last(r: Node3D, _i: int) -> void:
	_own("lair_dais", Vector3(3.7, 0, -2.0), 0.0, 0.62, r)
	var well := Node3D.new()   # where the Hunger stands, the ink on the floor before it
	well.position = Vector3(3.7, 0, -1.5)
	r.add_child(well)
	_ink(Vector3(0, 0.02, 0.95), Vector2(1.3, 0.8), well)
	_own("ink_kerb", Vector3(0, 0, 0.95), 0.0, 0.82, well)
	_own("lectern", Vector3(3.7, 0, -3.0), 0.0, 0.8, r)
	_light_on(Vector3(3.7, 1.9, -2.2), Color("e8d090"), 5.4, 1.7, r)
	for s in [-1.0, 1.0]:
		_own("great_bookcase", Vector3(3.7 + s * 2.1, 0, -3.1), 0.0, 0.62, r)
		_candles(Vector3(3.7 + s * 1.5, 0, -0.6), 3, r, false)
	_own("abb_faces", Vector3(-4.4, 0, -3.2), 0.0, 0.8, r)
	_scraps(r, 22)


