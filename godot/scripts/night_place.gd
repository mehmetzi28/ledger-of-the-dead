extends Node3D
## A gate as a place you walk by night (docs/design/systems/18-one-night.md): nine rooms, the passages between them,
## whoever sits or stands there, you with your lantern and your dead behind you, and the hunter. It draws what the
## night's rules say and knows none of them; scripts/night.gd leads it. This file holds what every gate shares; a
## gate's own plan, walls and rooms are in night_crypt.gd, night_warren.gd and so on, which extend it.

signal arrived

const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const Figure = preload("res://scripts/figure.gd")
const Batch = preload("res://scripts/batch.gd")
const Pics = preload("res://scripts/pics.gd")

const BAY := 2.48        # a bay of our room walls at the rooms' own scale
const S := 0.62
const PATCH := 10.0      # floor and walls are drawn in patches this wide, in metres
const PACE := 5.0        # how fast you walk, in metres a second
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

# --- what a gate says of itself (_init of its own file)
## Every place on the plan, in bays: rooms are five bays by three round their spot, passages one bay wide.
var spot: Array = []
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
var _turn := 0.0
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


static func at_bay(b: Vector2i) -> Vector3:
	return Vector3(b.x * BAY, 0, b.y * BAY)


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


## Raises the whole place for this night's plan. what: room -> what stands in it; to: who is next to whom.
func build(rules: RefCounted) -> void:
	_rng.seed = hash(rules.what) + hash(rules.fallen)
	_to = rules.to
	var bays := _bays
	for i in spot.size():
		for x in range(-2, 3):
			for z in range(-1, 2):
				bays[spot[i] + Vector2i(x, z)] = i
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


func _floor(bays: Dictionary) -> void:
	var sets := [[], [], [], []]
	for b in bays:
		for k in 4:
			var at := at_bay(b) + Vector3((k % 2 - 0.5) * BAY / 2.0, 0, (floori(k / 2.0) - 0.5) * BAY / 2.0)
			sets[_floor_kind(bays[b], _rng.randf())].append(at)
	var mat := _look(Color(0.8, 0.77, 0.72).lerp(ground.lightened(0.35), 0.5)).duplicate()
	mat.vertex_color_use_as_albedo = true
	for g in 4:
		var cells := {}   # laid in patches, so that only those in view are drawn, each lit by the lights near it
		for at: Vector3 in sets[g]:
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
			mm.mesh = KayKit.prop_mesh("own/" + floors[g])
			mm.instance_count = cells[k].size()
			for j in cells[k].size():
				mm.set_instance_transform(j, cells[k][j][0])
				mm.set_instance_color(j, cells[k][j][1])
			var n := MultiMeshInstance3D.new()
			n.multimesh = mm
			n.material_override = mat
			add_child(n)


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
		for side in [[Vector2i(0, -1), 0.0], [Vector2i(-1, 0), PI / 2.0], [Vector2i(1, 0), -PI / 2.0]]:
			if bays.has(b + side[0]):
				continue
			var at := at_bay(b) + Vector3(side[0].x, 0, side[0].y) * (BAY / 2.0 + 0.12)
			_wall_at(b, bays[b], at, side[1], by[side[0]])
		if bays[b] == -1:   # a pier where a passage meets a room
			for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				if int(bays.get(b + d, -1)) >= 0:
					var out := at_bay(b) + Vector3(d.x, 0, d.y) * (BAY / 2.0 - 0.1)
					for s in [-1.0, 1.0]:
						_own(pier, out + Vector3(d.y, 0, d.x) * s * (BAY / 2.0 + 0.1), 0.0, S * 0.62, root)
	var dice := _rng.state   # the south walls take none of the place's own chances
	for b in bays:
		if not bays.has(b + Vector2i(0, 1)):
			_wall_at(b, bays[b], at_bay(b) + Vector3(0, 0, BAY / 2.0 + 0.12), PI, by[Vector2i(0, 1)])
	_rng.state = dice
	var wm := _look(Color(1, 1, 1).lerp(ground.lightened(0.4), 0.35)).duplicate()
	wm.vertex_color_use_as_albedo = true
	for p in painted:
		for n in p.find_children("*", "MeshInstance3D", true, false):
			n.set_surface_override_material(0, wm)
		Batch.bake(p, 2, PATCH)
	_wall_sight()


## The wall on one side of a bay. i: its room, or -1.
func _wall_at(b: Vector2i, _i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	_own(["room_wall", "room_wall_niche", "room_wall_cracked", "room_wall", "room_wall_fallen", "room_wall"][(absi(b.x * 3 + b.y * 5) + _rng.randi() % 2) % 6], at, yaw, S, root)


## What the rules changed about the place itself (water, rats).
func changed(_rules: RefCounted, _now := false) -> void:
	pass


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
## led: those the hunter took away: they are simply not here any more.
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
			_guards[id] = _body(u, false, room_at(i) + GUARD_AT, 0.0, self, Figure.kind_color(str(u.kind), false).lerp(Figure.BONE, 0.35))
			_light_on(Vector3(0.6, 0.5, 0.4), Color("ffb060"), 4.0, 1.4, _guards[id])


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
	return room_at(room) + (Vector3(3.7, 0, -1.5) if room == 8 else HUNTER_AT)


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
		_wall_sides[d].visible = Vector2(d).dot(Vector2(sin(cam.rotation.y), cos(cam.rotation.y))) < 0.3


## A way on the plan as it lies on the screen now.
func on_screen(way: Vector2) -> Vector2:
	return way.rotated(cam.rotation.y)


func _look_at() -> Vector3:
	if walking:
		return _hero.position + Vector3(0, 0.6, 0)
	var r := Vector3.INF
	for i in spot.size():
		if room_at(i).distance_to(_hero.position) < 2.0:
			r = room_at(i)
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
	_light = move_toward(_light, _light_to, dt * 45.0)
	var f := _light / 100.0
	var flick := 1.0 + 0.05 * sin(_t * 9.0) + 0.04 * sin(_t * 23.0 + 1.0)
	_lamp.position = _hero.position + Vector3(0.5, 3.0, 1.5).rotated(Vector3.UP, cam.rotation.y)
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
