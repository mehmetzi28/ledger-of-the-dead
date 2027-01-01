extends Node3D
## A gate as a place you walk by night (docs/design/systems/18-one-night.md): nine rooms, each of its own shape, the passages between them,
## whoever sits or stands there, you with your lantern and your dead behind you, and the hunter. It draws what the
## night's rules say and knows none of them; scripts/night.gd leads it. This file holds what every gate shares; a
## gate's own plan, walls and rooms are in night_crypt.gd, night_warren.gd and so on, which extend it.

signal arrived

const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const Figure = preload("res://scripts/figure.gd")
const Batch = preload("res://scripts/batch.gd")
const Pics = preload("res://scripts/pics.gd")
const Sides = preload("res://scripts/night_sides.gd")
const Raising = preload("res://scripts/raising.gd")

const BAY := 2.48        # a bay of our room walls at the rooms' own scale
const S := 0.62
const PATCH := 10.0      # floor and walls are drawn in patches this wide, in metres
const PACE := 6.0        # how fast you walk, in metres a second
const HURRY := 2.4       # and how many times that when a click says so
static var rush := 1.0   # tests walk faster still
const HERO_AT := Vector3(0, 0, 0.9)
const GUARD_AT := Vector3(-2.6, 0, -0.9)
const HUNTER_AT := Vector3(2.3, 0, -0.2)
const FLAME := Color("ffd2a0")
const WATER := Color("2a5a5a")
const ROLES := {"Skeleton Guard": "vanguard", "Crypt Ghoul": "striker", "Drowned Priest": "mender", "Tunnel Rat": "striker", "Crypt Legionnaire": "vanguard",
	"Warren Bandit": "striker", "Tannery Brute": "vanguard",
	"Thorn Troll": "vanguard", "Rust Knight": "striker", "Sap Weaver": "mender",
	"Throne Guard": "vanguard", "Ash Revenant": "striker", "Whisper Choir": "mender",
	"Plague-Year Mourner": "vanguard", "Drowned Novice": "striker", "Chained Lector": "vanguard", "Ink Wraith": "reaper", "Weeping Unnamed": "reaper"}
const MATS := {"Crypt Ghoul": "flesh", "Tunnel Rat": "flesh", "Warren Bandit": "flesh", "Tannery Brute": "flesh", "Drowned Priest": "cloth", "Thorn Troll": "flesh", "Rust Knight": "metal",
	"Sap Weaver": "cloth", "Whisper Choir": "cloth", "Plague-Year Mourner": "cloth", "Drowned Novice": "cloth", "Chained Lector": "cloth", "Ink Wraith": "spirit", "Weeping Unnamed": "spirit"}

## The side rooms (scripts/night_sides.gd): shape and height. Walls, floor and foes are the gate's own.
const SIDE := {
	"tear": [["..###..", ".#####.", "#######", ".#####.", "..###.."], 1.25],
	"ring": [["c#####c", "#######", "#######", "#######", "c#####c"], 1.0],
	"cellar": [["#####", "#####", "#####"], 0.8],
	"brazier": [["c###c", "#####", "#####", "#####", "c###c"], 1.2],
	"stone": [["..^^^..", ".#####.", ".#####.", ".#####.", "..###.."], 1.3],
	"grave": [["..#####", "#######", "#####.."], 0.9],
	"camp": [["#######", "#######", "#######"], 0.9],
	"altar": [[".^^^^^.", "#######", "#######", ".#####.", "..###.."], 1.15]}

# --- what a gate says of itself (_init of its own file)
## Every place on the plan, in bays: where the middle of each room is; passages are one bay wide.
var spot: Array = []
## The plan's bays that are drawn out when the gate is built, so that rooms have space to grow into (built).
var longer := [[3, 9, 15, 21], [-2, 2]]
## The shape of a room, by what stands in it: rows of bays from the back to the front, the middle one is the room's spot.
## # floor, . nothing, c a corner cut off (C: in a drop), ^ a step up, v a drop, P floor with a pillar on it. The way from the middle to a
## door is always floor. The nine bays round the middle must be there, those in front of it as floor: people stand there.
var shapes := {}
var tall := {}           # how high its walls are, 1 as a passage's
## Where what stands in a corner of the room goes, by corner (bl, br: back left and right; fl, fr), when it should not
## simply keep to its walls: how far from where the room's own function puts it. "back": only where no door is behind it.
var puts := {}
## What its walls are made of, one after another; "": rooms that are not named, "passage": between them.
var walls := {"": ["room_wall", "room_wall_niche", "room_wall_cracked", "room_wall", "room_wall_fallen"]}
var paves := {}          # what its floor is laid with: [[model, share]], where it is not `floors`
var arch := ""           # what stands over a door
var pillars := ["pier"]  # what holds the roof up inside a room
var pit := {}            # what stands in the drops of a room: "water", "ink", "fire"; or nothing but the dark
var pit_side := "pit_side"
var clutter: Array = []  # what lies about where a room has space left: [model, size]
var turns := {}          # the turns between two rooms that are not in one line: "2-5" -> [bay]
var lanes: Array = []    # the passages: [from bay, to bay]
var rubble := {}         # a passage that may have fallen in -> [the bay it is blocked at, its turn]
var ground := Color("262a29")   # what floor and walls lean to
var sky := Color("5f7a76")      # the little light there is without yours
var sky_light := 0.24
var ambience := {"drips": 0.7, "wind": 0.16}
var floors := ["flags", "flags_split", "flags_gone", "flags_carved"]   # mostly the first
var pier := "pier"      # what stands where a passage meets a room
var hunter_sound := "keys"      # audio/sfx/NAME_1..5.ogg: him, from far away
var hunter_unit := {}    # his body
var hunter_size := 1.25
var hunter_lamp := Color("ff5a30")
var stair_at := Vector3(-3.4, 1.2, -0.4)   # where the way out is, in the first room

var cam: Camera3D
var zoom := 1.0
var hurry := false
var walking := false
var _lamp: OmniLight3D
var _ear: AudioListener3D
var _keys: AudioStreamPlayer3D
var _hero: Node3D
var _dead := {}          # id -> its body
var _guards := {}        # the same for those who hold a room
var _line: Array = []    # the order they walk in
var _path: Array = []    # the points still to walk
var _trail: Array = []   # where you have been, newest first
var _hunter: Node3D
var _hunter_lamp: OmniLight3D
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
var _bays := {}          # every bay with a floor -> its room, or -1 for a passage
var _kind := {}          # a room's bay -> how it is (shapes), where it is not plain floor
var _crowds: Array = []   # who stands in tonight's side rooms
var _what: Array = []    # room -> what stands in it
var _view: Array = []    # room -> [the middle of what is seen of it, from how far]
var _behind := {}        # rooms with a door in the back wall
var _far := 17.5         # how far the camera is, and should be: a small room is seen from nearer
var _far_to := 17.5
var _tall_now := 1.0
var _wide_now := 1.0


func _ready() -> void:
	cam = Camera3D.new()
	cam.fov = 34.0
	cam.near = 1.0
	cam.far = 90.0
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color("040606")
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = sky
	e.ambient_light_energy = sky_light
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
	set_turn(turn)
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
	for m in [_hero, _hunter] + _dead.values():
		if is_instance_valid(m) and m.get_parent() == null:
			m.free()


## Where a bay of the plan was built.
func built(b: Vector2i) -> Vector2i:
	var out := b
	for a in 2:
		for g in longer[a]:
			out[a] += 2 if b[a] > g else (1 if b[a] == g else 0)
	return out


static func ground_at(b: Vector2i) -> Vector3:
	return Vector3(b.x * BAY, 0, b.y * BAY)


static func bay_of(p: Vector3) -> Vector2i:
	return Vector2i(roundi(p.x / BAY), roundi(p.z / BAY))


func at_bay(b: Vector2i) -> Vector3:
	return ground_at(built(b))


func room_at(i: int) -> Vector3:
	return at_bay(spot[i])


## The way from the middle of one room to the middle of the next one.
func way(a: int, b: int) -> Array:
	var turns: Array = turns.get("%d-%d" % [mini(a, b), maxi(a, b)], []).duplicate()
	if a > b:
		turns.reverse()
	return [room_at(a)] + turns.map(func(t): return at_bay(t)) + [room_at(b)]


## Where the sign for a way out of room `a` hangs: the door it leaves by.
func door(a: int, b: int) -> Vector3:
	var w := way(a, b)
	var d: Vector3 = (w[1] - w[0]).normalized()
	var step := Vector2i(roundi(d.x), roundi(d.z))
	var at := built(spot[a])
	var n := 0
	while _bays.get(at + step * (n + 1), -1) == a:
		n += 1
	return w[0] + d * (n + (0.35 if step.x else 0.45)) * BAY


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
	n.set_meta("piece", piece)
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


## The side rooms of tonight: each a room farther out than the one it branches off, and a passage between them.
func branch(rules: RefCounted) -> void:
	if rules.what.size() <= Sides.FIRST:
		return
	_crowds = Sides.CROWD[rules.gate]
	longer = [longer[0], [-6, -2, 2, 6]]
	for i in range(Sides.FIRST, rules.what.size()):
		var off: Vector2i = spot[rules.to[i][0]]
		spot.append(off + Vector2i(0, 4 * signi(off.y)))
		lanes.append([off, spot[i]])
	for k in SIDE:
		shapes[Sides.KEY + k] = SIDE[k][0]
		tall[Sides.KEY + k] = SIDE[k][1]


## Which bays have a floor, and how: the rooms in their shapes, then the passages.
func lay(what: Array) -> void:
	_what = what
	_bays.clear()
	_kind.clear()
	_behind.clear()
	var line := {}   # the bays of the passages -> which way they run
	for l in lanes:
		var p := built(l[0])
		var to := built(l[1])
		var d := (to - p).sign()
		while true:
			line[p] = line.get(p, 0) | (1 if d.x else 2)
			if p == to:
				break
			p += d
	var more := []   # what goes past the room's five bays by three waits until all of those are known
	for i in spot.size():
		var at := built(spot[i])
		var rows: Array = shapes.get(what[i], ["#####", "#####", "#####"])
		for z in rows.size():
			for x in rows[z].length():
				var k: String = rows[z][x]
				var o := Vector2i(x - floori(rows[z].length() / 2.0), z - floori(rows.size() / 2.0))
				if k == ".":
					continue
				if absi(o.x) > 2 or absi(o.y) > 1:
					more.append([i, at, o, k])
				else:
					_bays[at + o] = i
					_kind[at + o] = k
	more.sort_custom(func(a, b): return a[2].length_squared() < b[2].length_squared())
	for m in more:   # never into another room, nor beside a passage that is not its own
		var b: Vector2i = m[1] + m[2]
		var free := true
		for d in [Vector2i.ZERO, Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var by: Vector2i = b + d
			if _bays.get(by, m[0]) != m[0] or line.has(by) and by.x != m[1].x and by.y != m[1].y:
				free = false
		var home: Vector2i = b - (Vector2i(signi(m[2].x), 0) if absi(m[2].x) > 2 else Vector2i(0, signi(m[2].y)))
		if free and _bays.get(home, -1) == m[0]:
			_bays[b] = m[0]
			_kind[b] = m[3]
	for b in line:   # nobody climbs or jumps on the way to a door
		if not _bays.has(b):
			_bays[b] = -1
		elif not _kind.get(b, "#") in ["c", "C"]:
			_kind[b] = "#"
	for b in _kind:
		if _kind[b] in ["c", "C"] and _cut(b) == Vector2i.ZERO:
			_kind[b] = "#" if _kind[b] == "c" else "v"
	_view.clear()
	for i in spot.size():
		var at := built(spot[i])
		var box := Rect2(at, Vector2.ZERO)
		for b in _bays:
			if _bays[b] == i:
				box = box.expand(b)
		var z := at.y
		while _bays.get(Vector2i(at.x, z), -9) == i:
			z -= 1
		if _bays.has(Vector2i(at.x, z)):
			_behind[i] = true
		var mid := (box.get_center() - Vector2(at)) * BAY
		_view.append([Vector3(mid.x, 0, mid.y * 0.8), clampf(maxf((box.size.x + 1.0) * BAY + 4.7, (box.size.y + 1.0) * 3.1 + 4.0), 14.5, 21.5)])


## Which way a cut corner looks out: the two sides of its bay that are open; ZERO if it is no corner.
func _cut(b: Vector2i) -> Vector2i:
	if not _kind.get(b, "") in ["c", "C"]:
		return Vector2i.ZERO
	var open := [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)].filter(func(d): return not _bays.has(b + d))
	return open[0] + open[1] if open.size() == 2 and open[0].x + open[1].x != 0 and open[0].y + open[1].y != 0 else Vector2i.ZERO


## How far the floor of a room goes from a bay of its middle row or column, that way.
func _reach(i: int, from: Vector2i, d: Vector2i) -> int:
	var at := built(spot[i]) + from
	var n := 0
	while _bays.get(at + d * (n + 1), -9) == i:
		n += 1
	return n


## Where a room is larger than its own things fill, what the gate has lying about stands along the walls.
func _fill(i: int, root: Node3D) -> void:
	if clutter.is_empty():
		return
	var home := built(spot[i])
	var taken := root.get_children().map(func(n): return n.position if n is Node3D else Vector3.INF)
	for b in room_bays(i):
		var o: Vector2i = b - home
		if absi(o.x) < 3 and o.y > -2 and o.y < 2 or _kind.get(b, "#") in ["P", "v", "c", "C"] or o.x == 0 or o.y == 0:
			continue
		for d in [Vector2i(0, -1), Vector2i(-1, 0), Vector2i(1, 0)]:
			if _bays.has(b + d) or _rng.randf() < 0.2:
				continue
			var at := ground_at(o) + Vector3(d.x, 0, d.y) * 0.72 + Vector3(d.y, 0, d.x) * _rng.randf_range(-0.6, 0.6)
			at.y = ground_y(room_at(i) + at)
			if taken.any(func(p): return Vector2(p.x - at.x, p.z - at.z).length() < 1.25):
				continue
			var c: Array = clutter[_rng.randi() % clutter.size()]
			_own(c[0], at, atan2(-d.x, -d.y) + _rng.randf_range(-0.15, 0.15), c[1], root)
			taken.append(at)


const UP := 0.341        # a step up, and a drop
const DROP := -1.15

## How high the floor is there.
func ground_y(p: Vector3) -> float:
	var k: String = _kind.get(bay_of(p), "#")
	return UP if k == "^" else (DROP if k in ["v", "C"] else 0.0)


## The rooms' own functions place things as if every room were five bays by three. This is where such a spot is in this
## room: what stood by a wall stands by that wall, what stood in a corner in that corner.
func put(i: int, p: Vector3, corner := "") -> Vector3:
	var c := corner
	if c == "" and absf(p.x) > 1.2 and (p.z < -0.45 or p.z > 1.4):
		c = ("b" if p.z < 0.0 else "f") + ("l" if p.x < 0.0 else "r")
	var how: Dictionary = puts.get(_what[i], {})
	var out := p
	if how.has(c) and not (_behind.has(i) and how.get("back", false)):
		out += how[c]
	else:
		var row := clampi(roundi(p.z / BAY), -1, 1)
		var side := signi(roundi(p.x * 100.0))
		if p.x < -1.2:   # to the right it stays where it is: farther out it would lie under the map
			out.x -= maxi(0, _reach(i, Vector2i(0, row), Vector2i(-1, 0)) - 2) * BAY
		var home := built(spot[i])
		while absf(out.x) > BAY / 2.0 and _bays.get(home + bay_of(Vector3(out.x, 0, row * BAY)), -9) != i:
			out.x -= side * BAY
		if absf(p.z) > 1.3:
			out.z += signf(p.z) * (_reach(i, Vector2i(roundi(out.x / BAY), 0), Vector2i(0, signi(roundi(p.z)))) - 1) * BAY
		if _cut(home + bay_of(out)) != Vector2i.ZERO:
			out -= Vector3(signf(out.x), 0, signf(out.z)) * 0.75
	return out + Vector3(0, ground_y(room_at(i) + out), 0)


## Raises the whole place for this night's plan. what: room -> what stands in it; to: who is next to whom.
func build(rules: RefCounted) -> void:
	_rng.seed = hash(rules.what) + hash(rules.fallen)
	_to = rules.to
	lay(rules.what)
	_floor(_bays)
	_edges()
	_walls(_bays)
	if rules.fallen != "":
		var r: Array = rubble[rules.fallen]
		for k in 2:
			_own("rubble", at_bay(r[0]) + Vector3(0, 0, (k - 0.5) * 1.1).rotated(Vector3.UP, r[1]), r[1] + k * 2.2, 1.0)
		_own("rubble_slope", at_bay(r[0]), r[1], 0.9)
	for i in spot.size():
		var root := Node3D.new()
		root.position = room_at(i)
		add_child(root)
		_dress.append(root)
		_folk.append([])
		_lying.append([])
		call("_room_" + str(rules.what[i]), root, i)
		for n in root.get_children():
			if n is Node3D and n.position.length() > 0.01 and not Sides.is_side(rules.what[i]):   # a group round the middle places itself, and so does a side room
				n.position = put(i, n.position)
			if n is Model:
				n.ground = maxf(0.0, ground_y(root.position + n.position))
		_fill(i, root)


func _floor(bays: Dictionary) -> void:
	var sets := {}   # model -> [where it lies]
	for b in bays:
		var kind: String = _kind.get(b, "#")
		if kind in ["v", "C"] and pit.has(_what[bays[b]]):
			continue   # nobody sees the bottom
		var cut := _cut(b)
		for k in 4:
			var q := Vector2i(1 if k % 2 else -1, 1 if k > 1 else -1)
			if q == cut:
				continue
			var at := ground_at(b) + Vector3(q.x, 0, q.y) * BAY / 4.0
			var piece := _paved(bays[b], _rng.randf())
			if not sets.has(piece):
				sets[piece] = []
			sets[piece].append(at + Vector3(0, ground_y(at), 0))
	var mat := _look(Color(0.8, 0.77, 0.72).lerp(ground.lightened(0.35), 0.5)).duplicate()
	mat.vertex_color_use_as_albedo = true
	for piece in sets:
		var cells := {}   # laid in patches, so that only those in view are drawn, each lit by the lights near it
		for at: Vector3 in sets[piece]:
			var x := Transform3D(Basis(Vector3.UP, PI / 2.0 * (_rng.randi() % 4)).scaled(Vector3(S, 0.8, S)), at + Vector3(0, -0.045, 0))
			var c := Color.WHITE * _rng.randf_range(0.72, 1.0)
			var k := Batch.cell_of(at, PATCH)
			if not cells.has(k):
				cells[k] = []
			cells[k].append([x, c])
		for k in cells:
			var mm := MultiMesh.new()
			mm.transform_format = MultiMesh.TRANSFORM_3D
			mm.use_colors = true
			mm.mesh = KayKit.prop_mesh("own/" + piece)
			mm.instance_count = cells[k].size()
			for j in cells[k].size():
				mm.set_instance_transform(j, cells[k][j][0])
				mm.set_instance_color(j, cells[k][j][1])
			var n := MultiMeshInstance3D.new()
			n.multimesh = mm
			n.material_override = mat
			add_child(n)


## The model that lies there. i: the room, or -1; r: 0 to 1, by chance.
func _paved(i: int, r: float) -> String:
	var own: Array = paves.get(_what[i] if i >= 0 else "passage", [])
	if own.is_empty():
		return floors[_floor_kind(i, r)]
	var whole := 0.0
	for k in own:
		whole += k[1]
	r *= whole
	for k in own:
		r -= k[1]
		if r <= 0.0:
			return k[0]
	return own[0][0]


## Which of the four floors lies here. i: the room, or -1; r: 0 to 1, by chance.
func _floor_kind(_i: int, r: float) -> int:
	return 0 if r < 0.8 else (1 if r < 0.9 else (2 if r < 0.95 else 3))


## Walls round every bay that has no neighbour there, each way they face under a node of its own: those the camera looks
## over are not drawn (set_turn), so the south stays open until the view is turned.
func _walls(bays: Dictionary) -> void:
	var root := Node3D.new()
	add_child(root)
	var painted: Array[Node3D] = [root]
	var by := {}
	for d in [Vector2i(0, -1), Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, 1)]:
		_wall_sides[d] = Node3D.new()
		add_child(_wall_sides[d])
		by[d] = Node3D.new()
		_wall_sides[d].add_child(by[d])
		painted.append(by[d])
	for b in bays:
		_tall_now = tall.get(_what[bays[b]], 1.0) if bays[b] >= 0 else 1.0
		var cut := _cut(b)
		if cut != Vector2i.ZERO:
			if not _wall_sides.has(cut):
				_wall_sides[cut] = Node3D.new()
				add_child(_wall_sides[cut])
				by[cut] = Node3D.new()
				_wall_sides[cut].add_child(by[cut])
				painted.append(by[cut])
			_wide_now = 1.44
			_wall_at(b, bays[b], ground_at(b) + Vector3(cut.x, 0, cut.y) * 0.1, atan2(-cut.x, -cut.y), by[cut])
			_wide_now = 1.0
			_shade(b, cut)
			continue
		for side in [[Vector2i(0, -1), 0.0], [Vector2i(-1, 0), PI / 2.0], [Vector2i(1, 0), -PI / 2.0]]:
			if bays.has(b + side[0]):
				continue
			_wall_at(b, bays[b], ground_at(b) + Vector3(side[0].x, 0, side[0].y) * (BAY / 2.0 + 0.12), side[1], by[side[0]])
		if bays[b] == -1:   # a pier on either side where a passage meets a room, and the gate's own arch over it
			for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var i := int(bays.get(b + d, -1))
				if i < 0:
					continue
				var out := ground_at(b) + Vector3(d.x, 0, d.y) * (BAY / 2.0 - 0.1)
				for s in [-1.0, 1.0]:
					_own(pier, out + Vector3(d.y, 0, d.x) * s * (BAY / 2.0 + 0.1), 0.0, S * 0.62, root)
				if arch != "":
					_own(arch, out, atan2(d.x, d.y), S, by[-d])
		elif _kind.get(b, "") == "P":
			_own(pillars[absi(b.x + b.y) % pillars.size()], ground_at(b), 0.0, S, root).scale.y = S * _tall_now
	var dice := _rng.state   # the south walls take none of the place's own chances
	for b in bays:
		if not bays.has(b + Vector2i(0, 1)) and _cut(b) == Vector2i.ZERO:
			_tall_now = tall.get(_what[bays[b]], 1.0) if bays[b] >= 0 else 1.0
			_wall_at(b, bays[b], ground_at(b) + Vector3(0, 0, BAY / 2.0 + 0.12), PI, by[Vector2i(0, 1)])
	_rng.state = dice
	var wm := _look(Color(1, 1, 1).lerp(ground.lightened(0.4), 0.35)).duplicate()
	wm.vertex_color_use_as_albedo = true
	for p in painted:
		for n in p.find_children("*", "MeshInstance3D", true, false):
			n.set_surface_override_material(0, wm)
		Batch.bake(p, 2, PATCH)
	_wall_sight()


## The wall on one side of a bay. i: its room, or -1.
func _wall_at(b: Vector2i, i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	var of: Array = walls.get(_what[i] if i >= 0 else "passage", walls.get("", ["room_wall"]))
	_bay_of_wall(of[(absi(b.x * 3 + b.y * 5) + _rng.randi() % 2) % of.size()], at, yaw, root)


## One piece of wall, as high as its room and as wide as the place it closes.
func _bay_of_wall(piece: String, at: Vector3, yaw: float, root: Node3D, s := S) -> Node3D:
	var n := _own(piece, at, yaw, s, root)
	if n:
		n.scale = Vector3(s * _wide_now, s * _tall_now, s)
	return n


## The floor that lies outside a cut corner is not there to be seen.
func _shade(b: Vector2i, cut: Vector2i) -> void:
	var c := ground_at(b) + Vector3(0, 0.03, 0)
	var h := BAY / 2.0 + 0.02
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = Color("040606")
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	_flat([[c + Vector3(cut.x, 0, cut.y) * h, c + Vector3(-cut.x, 0, cut.y) * h, c + Vector3(cut.x, 0, -cut.y) * h]], m, self)


## Flat pieces as one mesh. of: [the corners of each].
func _flat(of: Array, mat: Material, parent: Node3D) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_normal(Vector3.UP)
	for p in of:
		for k in range(1, p.size() - 1):
			for v in [p[0], p[k], p[k + 1]]:
				st.add_vertex(v)
	var n := MeshInstance3D.new()
	n.mesh = st.commit()
	n.material_override = mat
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(n)
	return n


## Water, or what else stands level, over these bays; a node whose own height is the water's.
func _sheet(over: Array, mat: Material, y: float, parent: Node3D = self) -> MeshInstance3D:
	var of := []
	for b in over:
		var c := ground_at(b)
		var h := BAY / 2.0
		var four := [c + Vector3(-h, 0, -h), c + Vector3(h, 0, -h), c + Vector3(h, 0, h), c + Vector3(-h, 0, h)]
		var cut := _cut(b)
		if cut != Vector2i.ZERO:
			four = four.filter(func(v): return not (v - c).normalized().is_equal_approx(Vector3(cut.x, 0, cut.y).normalized()))
		of.append(four)
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var n := _flat(of, mat, parent)
	n.position.y = y
	return n


## The bays of a room, those of one kind only if it is named.
func room_bays(i: int, kind := "") -> Array:
	return _bays.keys().filter(func(b): return _bays[b] == i and (kind == "" or _kind.get(b, "#") == kind))


## A whole room under water, wherever its walls are.
func _flooded(i: int, y: float, alpha: float) -> void:
	_sheet(room_bays(i), _look(WATER, 0.06, 0.4, 0.0, alpha), y)


## Steps where a floor goes up, and the sides of what drops away; then what stands in the drops.
func _edges() -> void:
	var root := Node3D.new()
	add_child(root)
	var sides := {}   # those that face away from the camera go with the walls on that side
	for b in _kind:
		var k: String = _kind[b].replace("C", "v")
		if k != "^" and k != "v":
			continue
		var cut := _cut(b)
		if cut != Vector2i.ZERO:
			if not sides.has(cut):
				sides[cut] = Node3D.new()
				root.add_child(sides[cut])
			var n := _own(pit_side, ground_at(b) + Vector3(0, DROP, 0), atan2(-cut.x, -cut.y), S, sides[cut])
			n.scale.x = S * 1.44
		for d in [Vector2i(0, -1), Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, 1)]:
			if cut != Vector2i.ZERO and not _bays.has(b + d):
				continue
			var by: String = _kind.get(b + d, "#").replace("C", "v") if _bays.has(b + d) else ""
			if by == k or by == "" and k == "^" or by == "v":
				continue
			var at := ground_at(b) + Vector3(d.x, 0, d.y) * BAY / 2.0
			if k == "^":
				_own("floor_step", at, atan2(d.x, d.y), S, root)
			else:
				if not sides.has(d):
					sides[d] = Node3D.new()
					root.add_child(sides[d])
				_own(pit_side, at + Vector3(0, DROP, 0), atan2(-d.x, -d.y), S, sides[d])
	var stone := _look(Color(1, 1, 1).lerp(ground.lightened(0.4), 0.35)).duplicate()
	stone.vertex_color_use_as_albedo = true
	for n in root.find_children("*", "MeshInstance3D", true, false):
		n.set_surface_override_material(0, stone)
	for d in sides:
		Batch.bake(sides[d], 2, PATCH)
	Batch.bake(root, 2, PATCH)
	for i in spot.size():
		var deep := room_bays(i, "v") + room_bays(i, "C")
		if deep.is_empty() or not pit.has(_what[i]):
			continue
		match pit[_what[i]]:
			"ink": _sheet(deep, _look(Color("030405"), 0.04, 0.6), -0.3)
			"fire": _sheet(deep, _look(Color("c8380c"), 0.9, 0.0, 1.1), -0.75)
			_: _sheet(deep, _look(WATER, 0.06, 0.4, 0.0, 0.72), -0.28)


## What the rules changed about the place itself (water, rats).
func changed(_rules: RefCounted, _now := false) -> void:
	pass


# --------------------------------------------------------------------------------------------- the rooms
## Everything in a room keeps to its corners: you cross the middle.
func _body(u: Dictionary, foe: bool, pos: Vector3, yaw: float, parent: Node3D, col = null) -> Node3D:
	var m := Model.new()
	m.build(u, col if col is Color else Figure.kind_color(str(u.kind), foe), foe)
	m.set_meta("kind", str(u.kind))
	m.position = pos
	m.ground = maxf(0.0, pos.y)
	m.rotation.y = yaw
	parent.add_child(m)
	return m


func _stand(i: int, kind: String, pos: Vector3, yaw: float) -> Node3D:
	var m := _body({"kind": kind, "key": "%s%d%d" % [kind, i, _folk[i].size()], "role": ROLES[kind], "mat": [MATS.get(kind, "bone"), "#cfc4a8"]},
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


## What a room looks like once something has been done there.
## how: fallen (those who stood there lie down), away (they step aside and are gone), crown, candles.
func change(i: int, how: String, keep := 0) -> void:
	var r: Node3D = _dress[i]
	match how:
		"fallen", "away":
			var folk: Array = _folk[i]
			while folk.size() > keep:
				var m: Node3D = folk.pop_at(keep)
				if how == "fallen":
					m.collapse()
					_lying[i].append(m)
				else:
					m.queue_free()
		"empty":   # those who hid here are gone
			for c in r.get_children():
				if c.has_meta("hides"):
					c.queue_free()
		"crown":
			for n in ["Crown", "Glint"]:
				if r.has_node(n):
					r.get_node(n).queue_free()
		"candles":
			for c in r.get_children():
				if c.has_meta("candle"):
					_flames(c, true)
			for k in 3:
				_light_on(put(i, Vector3(2.2 + k * 1.5, 0.7, -1.6), "br"), Color("ffc890"), 5.0, 1.3, r)


## One of the lying is raised: whoever joins you next (party) gets up from there. The lantern dips.
var _grave: Node3D
var _raised := false      # that one is still to come
var _raisings: Array = []

## The rules name a body by its kind, and not always the first one there: that one is taken from the lying ("": whoever).
## Null when none of them lies there to be seen.
func lying(i: int, kind := "") -> Node3D:
	for k in _lying[i].size():
		if kind == "" or _lying[i][k].get_meta("kind") == kind:
			return _lying[i].pop_at(k)
	return null


func raise_up(i: int, kind: String) -> void:
	_grave = lying(i, kind)
	_raised = true
	_light = maxf(4.0, _light - 30.0)
	_hero.raise_arms()


## R117: the new one's own body gets up where the dead one lay; from then on it follows you like the others.
func _rises(id: String, u: Dictionary) -> void:
	_raised = false
	var m: Model = _dead[id]
	var r := Raising.new()
	r.body = m
	r.rig = m
	r.from = _hero.global_position
	r.run = FLAME
	r.secs = Raising.SECS.night
	if u.get("elite", false):   # a great one: it burns white
		r.great = "elite"
		r.glow = Raising.WHITE
		r.run = Raising.WHITE
		r.secs = Raising.SECS.elite
	m.position = _hero.position + Vector3(1.6, 0, -1.0)
	if _grave:
		r.corpse = _grave
		r.old = _grave
		m.position = _grave.global_position
		m.rotation.y = _grave.global_rotation.y
	m.ground = maxf(0.0, ground_y(m.position))
	var was := _grave
	_grave = null
	r.over = func(cut: bool) -> void:
		_raisings.erase(r)
		if was:
			was.queue_free()
		if cut and is_instance_valid(m) and _line.has(id):
			m.position = _hero.position + _rest_spot(_line.find(id))
	_raisings.append(r)
	add_child(r)


func end_raisings() -> void:
	for r in _raisings.duplicate():
		r.end()


## One of the lying goes: burnt.
func taken(i: int, kind := "") -> void:
	var m := lying(i, kind)
	if m != null:
		m.queue_free()


## Those you left lying in a room, up again.
func risen(i: int, kinds: Array) -> void:
	change(i, "away")
	while not _lying[i].is_empty():
		taken(i)
	for k in kinds.size():
		_stand(i, kinds[k], put(i, Vector3(2.6 + k * 1.3, 0, -1.8 + k * 1.2)), -1.0)


# --------------------------------------------------------------------------------------------- the side rooms
func _crowd(i: int, at: Array) -> void:
	for k in at.size():
		_stand(i, _crowds[k], at[k][0], at[k][1])


## The other night shows through it, and lights the room.
func _room_side_tear(r: Node3D, i: int) -> void:
	_own("tear", Vector3(3.6, 0, -2.3), -0.25, 1.05, r)
	_light_on(Vector3(3.6, 1.5, -1.5), Color("a070ff"), 6.5, 2.6, r)
	for p in [[Vector3(2.1, 0, -2.9), 0.7], [Vector3(5.2, 0, -2.6), 0.9], [Vector3(5.4, 0, 1.9), 0.55], [Vector3(-3.8, 0, -2.4), 0.6]]:
		_own("rift_shard", p[0], p[0].x * 2.0, p[1], r)
	_crowd(i, [[Vector3(2.5, 0, -1.2), -0.5], [Vector3(4.9, 0, -0.9), -0.8]])


func _room_side_ring(r: Node3D, i: int) -> void:
	for k in 11:
		var a := TAU * k / 11.0
		_own("skull_staved" if k % 3 else "skull", Vector3(3.6 + cos(a) * 2.0, 0, -1.7 + sin(a) * 1.35), -a, 0.4, r)
	_own("wall_heads", put(i, Vector3(3.6, 0, -3.4)), 0.0, 0.42, r)
	for x in [1.3, 5.7]:
		_own("torch_skull", Vector3(x, 0, -3.0), 0.0, 0.7, r)
		_light_on(Vector3(x, 1.7, -2.7), Color("ff9a50"), 4.2, 1.1, r)
	_own("bone_stake", put(i, Vector3(-4.2, 0, -2.6)), 0.4, 0.9, r)
	_own("arms_rack", put(i, Vector3(-3.6, 0, 2.6)), PI, 0.6, r)
	_stand(i, _crowds[0], Vector3(3.6, 0, -1.7), -0.7)


func _room_side_cellar(r: Node3D, i: int) -> void:
	for k in 5:
		_own(["barrel", "barrel_low", "keg", "barrel", "cask"][k], Vector3(1.9 + k * 0.85, 0, -1.7 + (k % 2) * 0.25), k * 1.3, 0.75, r)
	_own("crates", Vector3(5.4, 0, -2.9), 0.2, 0.42, r)
	_own("sacks", put(i, Vector3(-3.9, 0, -2.8)), 0.5, 0.8, r)
	_own("shelf_vials", put(i, Vector3(-4.8, 0, 2.6)), PI, 0.6, r)
	for k in 5:   # they keep low, with their backs to the wall
		var m := _body({"kind": "Villager", "key": "cellar%d" % k, "role": "mender" if k % 2 else "striker", "mat": ["cloth", ["#8a6a4a", "#6a7258", "#7a5a5a", "#59687a", "#8a7a5a"][k]]}, true, Vector3(2.0 + k * 0.8, 0, -2.75), 0.1 * (k - 2), r, Color(["8a6a4a", "6a7258", "7a5a5a", "59687a", "8a7a5a"][k]))
		m.scale = Vector3.ONE * [0.9, 0.62, 0.92, 0.66, 0.88][k]
		m.set_meta("hides", true)
	_candles(Vector3(3.6, 0, -1.0), 3, r)


func _room_side_brazier(r: Node3D, i: int) -> void:
	_own("hell_brazier", Vector3(3.6, 0, -2.2), 0.0, 1.25, r)
	_light_on(Vector3(3.6, 2.2, -2.0), Color("ff6a28"), 7.5, 3.2, r)
	for s in [-1.0, 1.0]:
		_own("chain", Vector3(3.6 + s * 0.9, 0.6, -2.5), s * 0.9, 0.9, r)
	_own("ash_heap", Vector3(2.3, 0, -3.0), 0.3, 0.8, r)
	_own("skulls", Vector3(5.3, 0, -2.9), 0.8, 0.6, r)
	_own("ash_heap", put(i, Vector3(-3.8, 0, 2.5)), 1.3, 0.7, r)
	_crowd(i, [[Vector3(2.4, 0, -1.4), 0.9], [Vector3(4.9, 0, -1.3), -0.9]])


func _room_side_stone(r: Node3D, i: int) -> void:
	_own("standing_stone_face", Vector3(3.4, 0, -2.5), -0.1, 1.9, r)
	_light_on(Vector3(3.4, 1.4, -1.3), Color("d8e4ff"), 4.6, 1.8, r)
	for k in 6:
		_own(["candle", "candle_low"][k % 2], Vector3(2.0 + k * 0.55, 0, -1.4 + absf(k - 2.5) * -0.18), k * 1.0, 0.5, r)
	_own("skull_candle", put(i, Vector3(-3.6, 0, -2.5)), 0.4, 0.6, r)
	_own("shards", Vector3(4.9, 0, -2.0), 0.0, 0.7, r)


func _room_side_grave(r: Node3D, i: int) -> void:
	_own("open_grave", Vector3(3.6, 0, -1.9), 0.0, 0.95, r)
	_own("spade", Vector3(2.2, 0, -2.4), 0.6, 0.75, r)
	_own("dirt_bones", Vector3(5.2, 0.02, -1.7), 0.4, 0.5, r)
	_own("broken", Vector3(3.6, 0, -3.2), 0.0, 0.8, r)
	_own("lamp", Vector3(4.9, 0, -2.6), 0.3, 0.8, r)
	_light_on(Vector3(4.8, 0.9, -2.3), Color("a8c090"), 4.2, 1.4, r)
	_own("bone_bits", put(i, Vector3(-3.6, 0, 2.4)), 0.0, 0.8, r)


func _room_side_camp(r: Node3D, i: int) -> void:
	_own("tent_round", Vector3(3.6, 0, -2.6), 0.2, 0.8, r)
	_own("fire_ring", Vector3(4.6, 0, -0.9), 0.0, 0.6, r)
	_light_on(Vector3(4.6, 0.8, -0.8), Color("ff9040"), 5.0, 1.9, r)
	for k in 3:
		_own("keg", Vector3(5.4 + (k % 2) * 0.1, 0, -2.9 + k * 0.7), k * 1.1, 0.62, r)
	_own("catapult", put(i, Vector3(-4.1, 0, -2.3)), 0.9, 0.72, r)
	_own("shield_pavise", put(i, Vector3(-5.2, 0.1, 2.4)), 1.2, 0.7, r)
	_own("arms_rack", put(i, Vector3(1.7, 0, -3.1)), 0.0, 0.6, r)
	_crowd(i, [[Vector3(2.4, 0, -1.0), 0.6], [Vector3(5.5, 0, 0.4), -1.6]])


func _room_side_altar(r: Node3D, i: int) -> void:
	_own("altar_stone", Vector3(3.6, 0, -2.3), 0.0, 1.3, r)
	_own("skull_beast", Vector3(3.6, 0.66, -2.4), 0.0, 0.55, r)
	_own("chalice", Vector3(3.0, 0.66, -2.2), 0.0, 1.3, r)
	for s in [-1.0, 1.0]:
		_own("candles_skull", Vector3(3.6 + s * 1.5, 0, -2.4), s * 0.3, 0.7, r)
		_own("bone_stake", Vector3(3.6 + s * 2.0, 0, -3.0), s * 0.2, 1.1, r)
	_light_on(Vector3(3.6, 1.7, -1.5), Color("d02828"), 5.4, 2.4, r)
	_own("hook_chain", put(i, Vector3(-3.8, 0, -2.6)), 0.0, 0.8, r)


# --------------------------------------------------------------------------------------------- those who walk
## led: those the hunter took away: they are simply not here any more.
## Puts your party where it stands: hero and dead are the rules' units ({id: unit}), order: who walks behind whom.
func party(hero: Dictionary, units: Dictionary, order: Array, room: int, led: Array = []) -> void:
	if _raisings.any(func(r): return _dead.values().has(r.body) and not order.has(_dead.find_key(r.body))):
		end_raisings()   # burnt or sent to its post before it was up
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
			if _raised:
				_rises(id, u)


## Those who hold a room: each stands at its wall. hold: room -> member.
func guards(hold: Dictionary, units: Dictionary) -> void:
	var ids := hold.values().map(func(m): return m.id)
	for id in _guards.keys():
		if not ids.has(id):
			_guards[id].queue_free()
			_guards.erase(id)
	for i in hold:
		var id: String = hold[i].id
		if not _guards.has(id) and units.has(id):
			var u: Dictionary = units[id]
			_guards[id] = _body(u, false, room_at(i) + GUARD_AT + Vector3(0, ground_y(room_at(i) + GUARD_AT), 0), 0.0, self, Figure.kind_color(str(u.kind), false).lerp(Figure.BONE, 0.35))
			_light_on(Vector3(0.6, 0.5, 0.4), Color("ffb060"), 4.0, 1.4, _guards[id])


## Where the nth of yours stands while you rest: round you, the first ones nearest.
func _rest_spot(n: int) -> Vector3:
	var a := [Vector3(-1.15, 0, 0.35), Vector3(1.15, 0, 0.35), Vector3(-2.2, 0, 0.0), Vector3(2.2, 0, 0.75), Vector3(-0.55, 0, 1.35), Vector3(0.6, 0, 1.4), Vector3(-1.75, 0, 1.3), Vector3(1.8, 0, 1.55)]
	return a[n % a.size()]


## Sets off from one room to the next; `arrived` says when you are there.
func walk(a: int, b: int) -> void:
	end_raisings()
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
	end_raisings()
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
	_far = _far_to


## The hunter: his body, his lamp, and where he is. now: no steps, he is simply there. close: he is upon you.
func hunter(room: int, now := false, close := false) -> void:
	if _hunter == null:
		_hunter = _body(hunter_unit, true, _w_spot(room), 0.0, self)
		_hunter.scale = Vector3.ONE * hunter_size
		_hunter_lamp = _light_on(Vector3(0.5, 1.2, 0.5), hunter_lamp, 5.5, 2.2, _hunter)
		_hunter_lamp.set_meta("key", true)
		now = true
	if room == _w_at and not now:
		return
	if now or not _to[_w_at].has(room):   # a long way off in the dark: nobody saw him go
		_w_path = []
		_hunter.position = _w_spot(room)
		_hunter.stride(false)
	else:
		_w_path = way(_w_at, room).slice(1)
		_w_path[-1] = _w_spot(room)
		var far := 0.0
		var p := _hunter.position
		for q in _w_path:
			far += p.distance_to(q)
			p = q
		_w_pace = maxf(2.6, far / (4.5 if walking or not close else 1.2))
		_hunter.stride(true, _w_pace)
	_w_at = room


func _w_spot(room: int) -> Vector3:
	return room_at(room) + (put(8, Vector3(3.7, 0, -1.5), "br") if room == 8 else HUNTER_AT)


func hunter_seen(on: bool) -> void:
	if _hunter:
		_hunter.visible = on


## He is relieved, or broken: nobody walks these halls any more.
func hunter_gone(broken: bool) -> void:
	if broken:
		_hunter.collapse()
	_hunter_lamp.create_tween().tween_property(_hunter_lamp, "light_energy", 0.0, 2.0)


func hunter_place() -> Vector3:
	return _hunter.global_position if _hunter else Vector3.ZERO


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
	_keys.stream = load("res://audio/sfx/%s_%d.ogg" % [hunter_sound, i])
	_keys.position = _hunter.position
	_keys.volume_db = [1.0, -4.0, -11.0, -17.0, -23.0][far]
	_keys.pitch_scale = randf_range(0.86, 0.96) - far * 0.03
	_keys.play()


func light(n: float, now := false) -> void:
	_light_to = n
	if now:
		_light = n


## The camera is ours while you walk; a fight takes it for its own field.
func show_place(on: bool) -> void:
	end_raisings()
	visible = on
	set_process(on)
	if on:
		cam.make_current()
		_ear.make_current()
	else:
		_ear.clear_current()


## The player's turn of the camera (arena.gd turn_by), in degrees: x round you, y the tilt. Kept from gate to gate.
static var turn := Vector2.ZERO
const VIEW_PITCH := -50.0
var _wall_sides := {}   # the way a wall faces out -> the walls on that side
var _turn_tw: Tween

func turn_by(px: Vector2) -> void:
	if _turn_tw and _turn_tw.is_valid():
		_turn_tw.kill()
	var v := turn - Vector2(px.x * 0.3, px.y * 0.2)
	set_turn(Vector2(wrapf(v.x, -180.0, 180.0), clampf(v.y, -80.0 - VIEW_PITCH, -28.0 - VIEW_PITCH)))


func turn_home() -> void:
	if _turn_tw and _turn_tw.is_valid():
		_turn_tw.kill()
	_turn_tw = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_turn_tw.tween_method(set_turn, turn, Vector2.ZERO, 0.4)


func set_turn(v: Vector2) -> void:
	turn = v
	cam.rotation_degrees = Vector3(VIEW_PITCH + v.y, v.x, 0)
	_ear.rotation.y = cam.rotation.y   # his keys are heard from the side you see him on
	_wall_sight()


func _wall_sight() -> void:
	for d in _wall_sides:   # a wall between you and the camera is not drawn
		_wall_sides[d].visible = Vector2(d).normalized().dot(Vector2(sin(cam.rotation.y), cos(cam.rotation.y))) < 0.3


## A way on the plan as it lies on the screen now.
func on_screen(way: Vector2) -> Vector2:
	return way.rotated(cam.rotation.y)


func _look_at() -> Vector3:
	if walking:
		_far_to = 17.5
		return _hero.position + Vector3(0, 0.6, 0)
	var r := Vector3.INF
	for i in spot.size():
		if room_at(i).distance_to(_hero.position) < 2.0:
			r = room_at(i) + _view[i][0]
			_far_to = _view[i][1]
	return (r if r != Vector3.INF else _hero.position) + Vector3(0, 0.4, 0.55).rotated(Vector3.UP, cam.rotation.y)


# --------------------------------------------------------------------------------------------- every frame
func _process(dt: float) -> void:
	_t += dt
	if _hero == null:
		return
	if walking:
		_walk_step(dt)
	_follow(dt)
	if not _w_path.is_empty():
		var left := _go(_hunter, _w_path, _w_pace * dt * rush * (HURRY if hurry and walking else 1.0), dt)
		if left:
			_hunter.stride(false)
	elif _hunter and _hunter.position.distance_to(_hero.position) < 9.0 and not _hunter.scattered():
		_face(_hunter, _hero.position - _hunter.position, dt)
	if _hunter:
		_feet(_hunter, dt)
	_light = move_toward(_light, _light_to, dt * 45.0)
	var f := _light / 100.0
	var flick := 1.0 + 0.05 * sin(_t * 9.0) + 0.04 * sin(_t * 23.0 + 1.0)
	_lamp.position = _hero.position + Vector3(0.5, 3.0, 1.5).rotated(Vector3.UP, cam.rotation.y)
	_lamp.omni_range = lerpf(4.4, 12.5, sqrt(f)) * clampf(_far / 17.5, 1.0, 1.25)   # a hall takes more of it than a cell
	_lamp.light_energy = lerpf(0.6, 3.4, f) * flick
	_lamp.light_color = Color("d86a3a").lerp(FLAME, clampf(f * 2.0, 0.0, 1.0))
	_focus = _focus.lerp(_look_at(), 1.0 - exp(-dt * 3.5))
	_far = lerpf(_far, _far_to * (0.88 if _raisings.any(func(r): return r.great != "") else 1.0), 1.0 - exp(-dt * 2.5))
	cam.position = _focus + cam.basis.z * _far * zoom
	_ear.position = _hero.position


func _face(m: Node3D, d: Vector3, dt: float) -> void:
	if Vector2(d.x, d.z).length() > 0.01:
		m.rotation.y = lerp_angle(m.rotation.y, atan2(d.x, d.z), 1.0 - exp(-dt * 9.0))


## Up the steps and down again.
func _feet(m: Node3D, dt: float) -> void:
	m.ground = move_toward(m.ground, maxf(0.0, ground_y(m.position)), dt * 2.5 * rush)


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
		if m == null or _raisings.any(func(r): return r.body == m):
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
		_feet(m, dt)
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


static var _dot: GradientTexture2D

## Sparks are round: a bright heart in a soft glow, never a bare square.
func _soft(m: StandardMaterial3D) -> void:
	if _dot == null:
		var g := Gradient.new()
		g.set_color(0, Color(1, 1, 1, 1))
		g.set_color(1, Color(1, 1, 1, 0))
		_dot = GradientTexture2D.new()
		_dot.gradient = g
		_dot.fill = GradientTexture2D.FILL_RADIAL
		_dot.fill_from = Vector2(0.5, 0.5)
		_dot.fill_to = Vector2(1.0, 0.5)
	m.albedo_texture = _dot
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
