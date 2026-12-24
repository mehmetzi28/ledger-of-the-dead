extends "res://scripts/night_place.gd"
## The Throne of Ash by night: a palace where ash falls like snow. The Pale Sovereign sits at the end of it on a chain,
## and does not walk: his court does, two by two behind the one who carries the staff. A pale crown hangs over whoever
## of yours they are going to ask for.

const J := Vector2i(12, -4)
const LOW := Vector2i(24, 4)
const PALE := Color("cfe0dc")
const EMBER := Color("ff9a58")
const COURT := ["Throne Guard", "Throne Guard", "Whisper Choir", "Whisper Choir", "Ash Revenant", "Ash Revenant"]   # two by two
const AT_HOME := [Vector3(1.7, 0, -0.7), Vector3(5.7, 0, -0.7), Vector3(1.4, 0, -1.9), Vector3(5.9, 0, -1.9), Vector3(1.5, 0, -3.0), Vector3(5.8, 0, -3.0)]
const SEAT := Vector3(3.7, 0, -2.75)
const SEAT_UP := 0.62         # how high the throne's seat lifts him
const KNEES_AT := [Vector3(-1.7, 0, -1.5), Vector3(-4.2, 0, 1.4), Vector3(1.8, 0, -1.5), Vector3(4.3, 0, 1.4)]   # yours, among the kneeling

var _court: Array = []       # those who walk behind the staff
var _steps: Array = []       # where it has been, newest first
var _seat: Node3D           # what the king's body stands on
var _king: Node3D
var _crown: Node3D
var _marked := ""            # whom they will ask for
var _down := ""              # who is on its knees now
var _knelt := {}             # those of yours they took: id -> its body
var _kneeling: Node3D        # the hall's own
var _risen: Node3D
var _ash: CPUParticles3D


func _init() -> void:
	spot = [Vector2i(0, 0), Vector2i(6, 0), Vector2i(6, -4), Vector2i(6, 4), Vector2i(12, 0), Vector2i(18, -4), Vector2i(18, 4), Vector2i(18, 0), Vector2i(24, 0)]
	turns = {"2-4": [J], "4-5": [J], "6-8": [LOW]}
	lanes = [[spot[0], spot[1]], [spot[1], spot[2]], [spot[1], spot[3]], [spot[1], spot[4]], [spot[2], J], [J, spot[4]], [J, spot[5]],
		[spot[3], spot[6]], [spot[4], spot[7]], [spot[5], spot[7]], [spot[6], spot[7]], [spot[6], LOW], [LOW, spot[8]], [spot[7], spot[8]]]
	rubble = {"j": [Vector2i(12, -4), 0.0], "e14": [Vector2i(9, 0), PI / 2.0], "e36": [Vector2i(12, 4), PI / 2.0], "e68": [Vector2i(22, 4), PI / 2.0]}
	ground = Color("4a4340")
	sky = Color("9a9088")
	sky_light = 0.42
	ambience = {"wind": 0.4, "fire": 0.12}
	floors = ["tiles", "tiles_worn", "flags_split", "tiles_rose"]
	pier = "pier_skulls"
	hunter_unit = {"kind": "Court Astrologer", "key": "court", "role": "mender", "mat": ["cloth", "#8a7a70"]}
	hunter_size = 1.2
	hunter_lamp = Color("d8e4e0")
	hunter_sound = "court"
	stair_at = Vector3(-3.4, 1.2, -0.4)
	arch = "pal_door"
	pillars = ["pier_twisted", "pier_skulls"]
	clutter = [["gold_urn", 0.8], ["thr_petitioner_a", 0.95], ["thr_drift", 1.0], ["thr_lamp", 0.95], ["coffer", 0.7], ["thr_drift", 1.1], ["bench_carved", 0.65], ["gold_chest", 0.8]]
	shapes = {
		"stair": ["c####", "#####", "####c"],
		"queue": ["#########", "#########", "..#####.."],
		"robes": ["#######", ".#####.", ".#####."],
		"gallery": ["#########", "#########", ".#######."],
		"table": [".#####.", "#######", "#######", "#######", ".#####."],
		"desk": ["c###c", "#####", "c###c"],
		"under": ["#######", "####vv#", "#######", "#######", "..###.."],
		"knees": ["#########", "P#######P", "#########", "P#######P", "#########"],
		"throne": [".^^^^^.", "^^^^^^^", "#######", "#######", "#######"]}
	tall = {"stair": 1.2, "queue": 1.15, "robes": 0.95, "gallery": 1.0, "table": 1.3, "desk": 0.9, "under": 0.9, "knees": 1.5, "throne": 1.7}
	puts = {"under": {"br": Vector3.ZERO}, "throne": {"back": true, "br": Vector3(-3.7, 0, -2.4)}}
	walls = {"": ["pal_wall", "pal_wall_hanging", "pal_wall_burnt"], "passage": ["pal_wall", "pal_wall_burnt", "pal_wall", "pal_wall_kings"],
		"queue": ["pal_wall_kings", "pal_wall", "pal_wall_hanging"], "robes": ["pal_wall_mirror", "pal_wall", "pal_wall"], "gallery": ["pal_wall"], "table": ["pal_wall_hanging", "pal_wall_mirror", "pal_wall"],
		"desk": ["thr_wall_names"], "under": ["room_wall", "room_wall_cracked", "room_wall_chains", "room_wall_fallen"], "knees": ["pal_wall_kings", "pal_wall_hanging"], "throne": ["pal_wall_hanging", "pal_wall_kings", "pal_wall_hanging", "pal_wall"]}
	paves = {"passage": [["slab", 5], ["slab_cracked", 4]], "table": [["slab", 4], ["tiles_rose", 1]], "stair": [["slab_cracked", 5], ["slab", 3]], "queue": [["slab", 6], ["slab_cracked", 2]], "robes": [["boards", 6], ["boards_broken", 1]], "desk": [["boards", 6], ["boards_broken", 2]],
		"under": [["flags_split", 3], ["flags_gone", 3], ["flags_b", 4]], "gallery": [["slab", 4], ["tiles_rose", 1]], "throne": [["tiles_rose", 1], ["slab", 7]]}


func build(rules: RefCounted) -> void:
	super.build(rules)
	_crown = _own("crown", Vector3.ZERO, 0.0, 0.8)
	for m in _crown.find_children("*", "MeshInstance3D", true, false):
		m.material_override = _look(Color("8fb0aa"), 0.4, 0.0, 0.55)
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_light_on(Vector3(0, 0.2, 0), PALE, 2.0, 0.8, _crown)
	_crown.visible = false
	_ash = _falling()
	add_child(_ash)
	changed(rules, true)


## Ash comes down wherever you are.
func _falling() -> CPUParticles3D:
	var p := CPUParticles3D.new()
	p.amount = 220
	p.lifetime = 9.0
	p.preprocess = 9.0
	p.local_coords = false
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(10, 0.4, 7)
	p.direction = Vector3(0.3, -1, 0.1)
	p.spread = 14.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 0.35
	p.initial_velocity_max = 0.7
	p.scale_amount_min = 0.5
	p.scale_amount_max = 1.5
	var q := SphereMesh.new()
	q.radius = 0.02
	q.height = 0.028
	q.radial_segments = 5
	q.rings = 2
	var m := StandardMaterial3D.new()
	m.albedo_color = Color("b8b0a8")
	m.roughness = 1.0
	q.material = m
	p.mesh = q
	return p


func _floor_kind(i: int, r: float) -> int:
	if i == -1:
		return 1 if r < 0.7 else 2
	return 0 if r < 0.62 else (1 if r < 0.9 else (3 if r < 0.95 else 2))


# --------------------------------------------------------------------------------------------- moves of our own
static var _clips: AnimationLibrary

static func _moves() -> AnimationLibrary:
	if _clips == null:
		var n := KayKit.character("thr_clips")
		_clips = AnimationLibrary.new()
		var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
		for a in ap.get_animation_list():
			var an := ap.get_animation(a)
			an.loop_mode = Animation.LOOP_NONE if a == "kneel_down" else Animation.LOOP_LINEAR
			_clips.add_animation(a, an)
		n.free()
	return _clips


## Someone on its knees, or up again. slow: it is seen to go down, and does not want to.
func _kneel(m: Node3D, on: bool, slow := false) -> void:
	if not m._qa.is_empty():   # a beast has no knees to speak of: it goes flat
		m._kit.create_tween().tween_property(m._kit, "rotation:x", 0.32 if on else 0.0, 1.2 if slow else 0.3)
		return
	if on:
		_hold(m, "kneel")
		if slow:
			m._act_play("thr/kneel_down", 0.0)
	elif m.has_meta("stood_as"):
		m._idle = m.get_meta("stood_as")
		m.remove_meta("stood_as")
		m._ap.play(m._idle, 0.7)


## Keeps a body in one of our own poses until it is told otherwise.
func _hold(m: Node3D, clip: String) -> void:
	if not m._ap.has_animation_library("thr"):
		m._ap.add_animation_library("thr", _moves())
	if not m.has_meta("stood_as"):
		m.set_meta("stood_as", m._idle)
	m._idle = "thr/" + clip
	m._ap.play(m._idle, 0.3)


# --------------------------------------------------------------------------------------------- the court
func _w_spot(room: int) -> Vector3:
	return room_at(room) + (put(8, Vector3(3.7, 0, -0.55), "br") if room == 8 else HUNTER_AT + Vector3(0, 0, 0.55))


func hunter(room: int, now := false, close := false) -> void:
	super.hunter(room, now, close)
	if _court.is_empty():
		for k in COURT.size():
			_court.append(_body({"kind": COURT[k], "key": "court%d" % k, "role": ROLES[COURT[k]], "mat": [MATS.get(COURT[k], "bone"), "#a89c90"]}, true, Vector3.ZERO, 0.0, self))
	if _w_path.is_empty():
		_steps = [_hunter.position]
		for k in _court.size():
			_court[k].position = _place_of(k)
			_court[k].rotation.y = PI if room == 8 else -PI / 2.0
			_court[k].stride(false)
			_court[k].remove_meta("walks")


## Where the kth of them stands when the staff stands still: behind it, or at the foot of the throne.
func _place_of(k: int) -> Vector3:
	if _w_at == 8:
		return room_at(8) + put(8, AT_HOME[k], "br")
	return _hunter.position + Vector3(1.0 + floori(k / 2.0) * 0.85, 0, -0.45 if k % 2 else 0.45)


func _court_step(dt: float) -> void:
	if _steps.is_empty() or _steps[0].distance_to(_hunter.position) > 0.2:
		_steps.push_front(_hunter.position)
		if _steps.size() > 40:
			_steps.pop_back()
	var pace := _w_pace * rush * (HURRY if hurry and walking else 1.0) * 1.12
	for k in _court.size():
		var m: Node3D = _court[k]
		m.visible = _hunter.visible
		_feet(m, dt)
		var goal: Vector3
		if _w_path.is_empty():
			goal = _place_of(k)
		else:
			var j := mini(5 + floori(k / 2.0) * 5, _steps.size() - 1)
			var dir: Vector3 = (_steps[maxi(0, j - 1)] - _steps[j]).normalized()
			goal = _steps[j] + Vector3(-dir.z, 0, dir.x) * (0.45 if k % 2 else -0.45)
		var d := goal - m.position
		d.y = 0.0
		if d.length() > 0.08:
			m.position += d.normalized() * minf(d.length(), pace * dt)
			_face(m, d, dt)
			if not m.has_meta("walks"):
				m.set_meta("walks", true)
				m.stride(true, _w_pace)
		else:
			if m.has_meta("walks"):
				m.remove_meta("walks")
				m.stride(false)
			_face(m, _hero.position - m.position if m.position.distance_to(_hero.position) < 9.0 else Vector3(0, 0, 1), dt * 0.6)


## The chain is off him, or he is broken. Nobody holds the court together any more, and those on their knees get up.
func hunter_gone(broken: bool) -> void:
	if broken:
		_kneel(_king, false)
		_king.collapse()
	elif _king.has_meta("stood_as"):
		_kneel(_king, false)
		_seat.create_tween().tween_property(_seat, "position", put(8, Vector3(3.7, 0, -1.2), "br"), 1.6)
	_hunter.collapse()
	for m in _court:
		m.collapse()
	_hunter_lamp.create_tween().tween_property(_hunter_lamp, "light_energy", 0.0, 2.0)
	_get_up()


func party(hero: Dictionary, units: Dictionary, order: Array, room: int, led: Array = []) -> void:
	for id in led:
		if _dead.has(id) and not order.has(id):   # it walks off with them; changed() says where to
			_knelt[id] = _dead[id]
			_dead.erase(id)
	super.party(hero, units, order, room, led)


func changed(rules: RefCounted, now := false) -> void:
	var ids: Array = rules.taken.map(func(m): return m.id)
	for id in _knelt.keys():
		var m: Node3D = _knelt[id]
		if not ids.has(id):   # with you again, or posted in a room
			m.queue_free()
			_knelt.erase(id)
		elif not m.has_meta("gone"):
			m.set_meta("gone", true)
			m.stride(false)
			_kneel(m, true)
			m.position = room_at(_what.find("knees")) + KNEES_AT[ids.find(id) % KNEES_AT.size()]
			m.rotation.y = PI / 2.0
	_marked = str(rules.mark().get("id", "")) if not rules.gone and rules.deaf <= 0.0 else ""
	var down := _marked if rules.caught else ""
	if _down != "" and _down != down and _dead.has(_down):
		_dead[_down].remove_meta("must")
		_kneel(_dead[_down], false)
	_down = down
	if _down != "" and _dead.has(_down):
		_dead[_down].set_meta("must", true)   # as soon as it stands still
	if rules.stood:
		_get_up(now)


func _get_up(_now := false) -> void:
	if _kneeling:
		_kneeling.visible = false
		_risen.visible = true


## What a choice did to the look of a room.
func change(i: int, how: String, keep := 0) -> void:
	var r: Node3D = _dress[i]
	match how:
		"turned":
			for c in r.get_children():
				if c.has_meta("portrait"):
					c.create_tween().tween_property(c, "rotation:y", c.rotation.y + PI, 0.5 + _rng.randf()).set_trans(Tween.TRANS_SINE)
		"robe":
			for c in r.get_children():
				if c.has_meta("robe"):
					c.queue_free()
					return
		"snuffed":
			for c in r.get_children():
				if c.has_meta("candle"):
					_flames(c, false)
				elif c is OmniLight3D and c.has_meta("candlelight"):
					c.queue_free()
		_:
			super.change(i, how, keep)


func _process(dt: float) -> void:
	super._process(dt)
	if _hero == null:
		return
	_ash.position = _focus + Vector3(0, 6.0, 0)
	if not _court.is_empty() and not _hunter.scattered():
		_court_step(dt)
	var m: Node3D = _dead.get(_marked)
	_crown.visible = m != null
	if m:
		_crown.position = m.position + Vector3(0, (1.55 if _down != "" and not m.has_meta("must") else 2.05) + 0.05 * sin(_t * 1.7), 0)
		_crown.rotation.y = _t * 0.4
		if not walking and m.has_meta("must") and not m.has_meta("walks"):
			m.remove_meta("must")
			_kneel(m, true, true)


# --------------------------------------------------------------------------------------------- the rooms
func _lamp_at(r: Node3D, at: Vector3, energy := 1.1) -> void:
	_own("thr_lamp", at, _rng.randf_range(0, TAU), 0.95, r)
	_light_on(at + Vector3(0, 1.9, 0.3), EMBER, 4.4, energy, r)


func _drifts(r: Node3D, at: Array) -> void:   # ash, where nobody walks
	for p in at:
		_own("thr_drift", p, _rng.randf_range(-0.4, 0.4) + (PI if p.z > 0.0 else 0.0), _rng.randf_range(0.8, 1.15), r)


func _room_stair(r: Node3D, _i: int) -> void:
	_own("dead_stair", Vector3(-3.4, 0, -1.4), 0.0, 0.62, r)
	_light_on(Vector3(-3.4, 3.4, -0.6), Color("d0c8c0"), 5.5, 1.4, r)   # a grey morning that never got further
	_drifts(r, [Vector3(-5.2, 0, -2.6), Vector3(-1.4, 0, -3.0), Vector3(4.6, 0, -2.9), Vector3(5.0, 0, 2.8), Vector3(-4.8, 0, 2.7)])
	_own("banner_torn", Vector3(2.4, 1.0, -3.4), 0.0, 0.9, r)
	_own("thr_petitioner_b", Vector3(3.7, 0, -2.5), 0.9, 0.95, r)   # the last in line, and it never got in
	_lamp_at(r, Vector3(5.4, 0, -2.0), 0.9)


func _room_queue(r: Node3D, i: int) -> void:
	for k in 9:
		if k == 5 or k == 6:   # the way to the north stays open
			continue
		var x: float = -5.6 + k * 0.92
		_own("thr_petitioner_" + ("a" if k % 3 else "b"), Vector3(x, 0, -2.75 + 0.12 * sin(k * 2.3)), PI / 2.0 + _rng.randf_range(-0.25, 0.25), _rng.randf_range(0.9, 1.0), r)
	for k in 3:
		_own("thr_petitioner_" + ("b" if k % 2 else "a"), Vector3(-5.4 + k * 1.0, 0, 2.6), PI / 2.0 + _rng.randf_range(-0.3, 0.3), 0.95, r)
	for x in [3.0, 5.4]:
		_own("banner_long", Vector3(x, 0.6, -3.4), 0.0, 0.8, r)
	_lamp_at(r, Vector3(4.2, 0, -2.9), 1.3)
	_drifts(r, [Vector3(5.2, 0, 2.9), Vector3(2.4, 0, 3.0)])
	_stand(i, "Throne Guard", Vector3(3.2, 0, -1.7), -0.9)
	_stand(i, "Ash Revenant", Vector3(4.9, 0, 1.6), -1.9)


func _room_robes(r: Node3D, _i: int) -> void:
	for k in 12:
		var x: float = [-5.4, -4.6, -3.8, -3.0, -2.2, 1.6, 2.4, 3.2, 4.0, 4.8, 5.5, 1.6][k]
		var at := Vector3(x, 0, -2.95 + 0.1 * (k % 2)) if k < 11 else Vector3(5.2, 0, 2.6)
		var c := _own("thr_robe_" + "abacbaabacab"[k], at, _rng.randf_range(-0.15, 0.15) + (PI if k == 11 else 0.0), 0.98, r)
		if k == 7:
			c.set_meta("robe", true)
	_own("chest_great", Vector3(-4.8, 0, 2.6), PI - 0.2, 0.6, r)
	_own("stool", Vector3(4.0, 0, 2.7), 0.3, 0.6, r)
	_lamp_at(r, Vector3(5.5, 0, -1.6))
	_lamp_at(r, Vector3(-5.5, 0, -1.7), 0.8)


func _room_gallery(r: Node3D, _i: int) -> void:
	for k in 8:
		var x: float = [-5.3, -4.15, -3.0, -1.85, 1.85, 3.0, 4.15, 5.3][k]
		_own("thr_portrait_" + "aababbcc"[k], Vector3(x, 0.62, -3.3), 0.0, 0.76, r).set_meta("portrait", true)
	for k in 3:   # those that found no wall
		_own("thr_portrait_" + "bcc"[k], Vector3([-5.3, 4.2, 5.2][k], 0.08, [2.6, 2.7, 2.2][k]), [2.6, -2.7, -2.2][k], 0.7, r)
	_own("bench_carved", Vector3(3.4, 0, -1.9), PI, 0.7, r)
	_lamp_at(r, Vector3(1.3, 0, -2.7), 0.9)
	_lamp_at(r, Vector3(5.5, 0, -2.3), 1.1)
	_lamp_at(r, Vector3(-4.7, 0, -2.2), 0.9)


func _room_table(r: Node3D, i: int) -> void:
	_own("thr_table", Vector3(3.3, 0, -1.95), 0.0, 0.86, r)
	for k in 4:
		_own("thr_guest_" + "abba"[k], Vector3(1.75 + k * 1.02, 0, -2.75), 0.0, 0.9, r)
	_own("thr_guest_b", Vector3(-3.9, 0, -2.7), 0.7, 0.9, r)   # sent from the table, and still straight
	var c := _own("chair", Vector3(5.75, 0, -1.95), -PI / 2.0, 0.95, r)   # his, and empty
	if c:
		_own("crown", Vector3(0, 0.62, 0), 0.0, 1.0, c)
	_light_on(Vector3(3.3, 1.7, -1.6), EMBER, 5.2, 1.6, r)
	_own("cabinet", Vector3(-5.2, 0, -3.0), 0.0, 0.7, r)
	_own("gold_urn", Vector3(-5.2, 0, 2.7), 0.0, 0.8, r)
	_drifts(r, [Vector3(4.8, 0, 3.0)])
	_stand(i, "Throne Guard", Vector3(1.7, 0, -1.0), -0.3)
	_stand(i, "Ash Revenant", Vector3(3.3, 0, -0.95), -0.7)
	_stand(i, "Whisper Choir", Vector3(4.9, 0, -0.95), -1.1)


func _room_desk(r: Node3D, _i: int) -> void:
	_own("thr_desk", Vector3(3.7, 0, -1.9), -0.15, 0.95, r)
	_own("stool", Vector3(3.6, 0, -1.0), 0.2, 0.62, r)
	_light_on(Vector3(3.3, 1.7, -1.4), Color("ffc080"), 5.0, 1.5, r)
	for p in [Vector3(-5.2, 0, -2.8), Vector3(-4.2, 0, -3.0), Vector3(5.4, 0, 2.6), Vector3(-5.3, 0, 2.6)]:
		_own("books_pile", p, _rng.randf_range(0, TAU), 1.3, r)
	_own("great_scrolls", Vector3(5.5, 0, -2.9), 0.0, 0.7, r)
	_light_on(Vector3(-3.6, 2.0, -1.9), PALE, 4.6, 0.8, r)


func _room_under(r: Node3D, _i: int) -> void:
	for k in 4:   # out of the ceiling, into the floor
		_own("thr_chain", Vector3(3.6, 0.05 + k * 3.1, -1.95), k * 0.5, 1.18, r)
	_own("thr_chain_plate", Vector3(3.6, 0, -1.95), 0.0, 1.0, r)
	_light_on(Vector3(3.9, 3.2, -1.2), PALE, 5.6, 1.7, r)
	for p in [Vector3(-4.9, 0, -2.8), Vector3(5.6, 0, 2.7)]:
		_own("pier_broken", p, p.x, 0.5, r)
	_own("debris", Vector3(-3.2, 0, -2.8), 1.0, 0.6, r)
	_own("ribcage", Vector3(5.3, 0.1, -2.7), 0.7, 0.5, r)
	_own("spade", Vector3(2.0, 0, -2.9), 0.5, 0.7, r)
	_drifts(r, [Vector3(-5.0, 0, 2.8), Vector3(4.6, 0, -3.0)])


func _room_knees(r: Node3D, _i: int) -> void:
	_kneeling = Node3D.new()
	_risen = Node3D.new()
	r.add_child(_kneeling)
	r.add_child(_risen)
	for row in 6:
		for k in 10:
			var x := (k - 4.5) * 0.98 + (0.75 if k > 4 else -0.75)
			var at := Vector3(x, 0, [-3.05, -2.25, 2.05, 2.9, -4.75, -3.95][row])
			_own("thr_kneeler_" + "abacb"[(k * 3 + row) % 5], at + Vector3(_rng.randf_range(-0.05, 0.05), 0, 0), PI / 2.0 + _rng.randf_range(-0.08, 0.08), _rng.randf_range(0.74, 0.82), _kneeling)
			if (k + row) % 4 == 0:   # a few who do not know where to go
				_own("thr_petitioner_" + "ab"[k % 2], at, _rng.randf_range(0, TAU), 0.92, _risen)
	Batch.bake(_kneeling)
	_risen.visible = false
	for k in 8:
		var c := _own(["candle", "candle_low"][k % 2], Vector3((k % 4 - 1.5) * 2.9, 0, -1.72 if k < 4 else 1.55), k, 0.5, r)
		c.set_meta("candle", true)
	for x in [-3.6, 3.6]:
		_light_on(Vector3(x, 1.3, -1.6), Color("ffc890"), 5.0, 1.0, r).set_meta("candlelight", true)
	_light_on(Vector3(5.0, 2.6, 0), PALE, 5.0, 0.7, r)


func _room_throne(r: Node3D, _i: int) -> void:
	_own("throne", SEAT, 0.0, 0.9, r)
	_seat = Node3D.new()
	_seat.position = SEAT + Vector3(0, SEAT_UP, 0)
	r.add_child(_seat)
	_king = _body({"kind": "The Pale Sovereign", "key": "sovereign", "boss": true, "role": "vanguard", "mat": ["bone", "#d8d0c4"]}, true, Vector3.ZERO, 0.0, _seat)
	_hold(_king, "sit")
	var b := _own("book", SEAT + Vector3(0, 1.3, 0.62), 0.0, 0.8, r)   # on his knees, open to him
	b.basis = Basis(Vector3.UP, PI) * Basis(Vector3.RIGHT, -1.25) * Basis.from_scale(b.scale)
	_own("thr_shackle", SEAT + Vector3(-0.75, 0.62, 0.55), 0.35, 0.9, r)
	_own("thr_chain_plate", Vector3(1.9, 0, -2.6), 0.0, 0.55, r)
	for s in [-1.0, 1.0]:
		_own("fire_bowl", Vector3(3.7 + s * 1.55, 0, -2.3), 0.0, 0.62, r)
		_own("banner_great", Vector3(3.7 + s * 1.7, 0.5, -3.4), 0.0, 0.8, r)
	_light_on(Vector3(3.7, 3.0, -0.9), PALE, 5.4, 1.9, r)
	_light_on(Vector3(3.7, 1.0, -1.8), EMBER, 4.6, 1.1, r)
	for k in 5:
		_own("thr_kneeler_" + "abcab"[k], Vector3(-5.4 + (k % 3) * 1.1, 0, -2.9 if k < 3 else 2.7), PI / 2.0, 0.8, r)
	_drifts(r, [Vector3(5.0, 0, 2.9), Vector3(2.6, 0, 3.0)])
