extends Node3D
## The rival in the place (scripts/night_race.gd has their walk): a pale lantern in the next room, those they raised
## behind them, and what they leave in a room: steps in the dust, open chests, bare walls, one of the fallen.

const KayKit = preload("res://scripts/kaykit.gd")
const PALE := Color("cfe0c0")     # their lantern: no other light down here has this colour
const DUST := Color("b9b39c")
const STAND := Vector3(0.4, 0, -2.0)
const PACE := 4.6
## What is worth carrying off, and what is found open instead of shut.
const GONE := ["gold_heap", "coins", "chalice", "candlestick", "gold_urn", "crown", "cath_reliquary"]
const OPENED := {"chest_great": "chest_open", "strongbox": "chest_open"}

var place: Node3D
var race: RefCounted
var _body: Node3D
var _with: Array = []
var _path: Array = []
var _drawn := {}
var _steps := 0          # how much of their trail is drawn
var _noise: AudioStreamPlayer3D


func _init(p: Node3D, r: RefCounted) -> void:
	place = p
	race = r


func _ready() -> void:
	_noise = AudioStreamPlayer3D.new()
	_noise.attenuation_model = AudioStreamPlayer3D.ATTENUATION_DISABLED   # as the hunter's: how loud is said by the rooms between
	_noise.panning_strength = 1.6
	_noise.bus = "SFX"
	add_child(_noise)
	_body = place._body({"kind": "Rival Necromancer", "key": "rival", "role": "reaper", "mat": ["cloth", "#6a6a60"]}, true, place.room_at(race.at) + STAND, 0.0, self)
	place._light_on(Vector3(0.5, 1.2, 0.5), PALE, 5.0, 1.9, _body).set_meta("key", true)
	show_now(true)


## Draws what is so. now: at once and without a sound (a night taken up again).
func show_now(now := false) -> void:
	for i in race.emptied:
		if not _drawn.has(i):
			_drawn[i] = true
			_strip(i)
			if not now and race.far() <= 2 and Sound.sfx_on:
				_noise.stream = load("res://audio/sfx/crumble_%d.ogg" % (randi() % 3 + 1))
				_noise.position = place.room_at(i)
				_noise.volume_db = -5.0 if race.far() < 2 else -13.0
				_noise.play()
	while _with.size() < race.with.size():
		var k: String = race.with[_with.size()]
		var m: Node3D = place._body({"kind": k, "key": "rival%s" % k, "role": place.ROLES.get(k, "striker"), "mat": [place.MATS.get(k, "bone"), "#cfc4a8"]}, true,
			_body.position + _behind(_with.size()), 0.0, self)
		_with.append(m)
	while _steps < race.trail.size():
		var l: Array = race.trail[_steps]
		_steps += 1
		_prints(l[0], l[1])
		if not now:
			_path += place.way(l[0], l[1]).slice(1)
	var goal: Vector3 = place.room_at(race.at) + STAND
	if now or _path.is_empty():
		_path = []
		_body.position = goal
		place._feet(_body, INF)   # at once
	elif not race.out:
		_path[-1] = goal
	_see()
	for m in [_body] + _with:
		m.stride(not _path.is_empty(), PACE)


func _see() -> void:
	visible = true
	var on: bool = race.in_sight() or (not _path.is_empty() and _body.position.distance_to(place.hero_place()) < 16.0)
	for m in [_body] + _with:
		m.visible = on


func _behind(n: int) -> Vector3:
	return [Vector3(-1.15, 0, -0.5), Vector3(1.2, 0, -0.45), Vector3(-2.2, 0, -0.2)][n % 3]


## What was worth something is gone, those who stood there lie, and one of them is left.
func _strip(i: int) -> void:
	var r: Node3D = place._dress[i]
	for n in r.find_children("*", "", true, false):
		var piece := str(n.get_meta("piece", "")).trim_prefix("own/")
		if n.get_meta("secret", false) and race.emptied[i].torn or GONE.has(piece):
			n.visible = false
		elif OPENED.has(piece):
			n.visible = false
			place._own(OPENED[piece], n.position, n.rotation.y, n.scale.x, r)
	if r.has_node("Glint"):
		r.get_node("Glint").visible = false
	if not place._folk[i].is_empty():
		place.change(i, "fallen")
		var stays: Node3D = place.lying(i, race.FELL[race.rules.gate].get(race.rules.what[i], [""])[-1])   # the one the rules will name
		while place._lying[i].size() > (0 if stays else 1):
			place.taken(i)
		if stays:
			place._lying[i].append(stays)
	var at: Vector3 = place.put(i, Vector3(1.25, 0, -2.9))   # their candle, on whatever was at hand
	place._own("skull_candle", at, 0.5, 0.62, r)
	place._own("candle_low", at + Vector3(0.38, 0, 0.12), 0.0, 0.5, r)
	place._light_on(at + Vector3(0, 0.75, 0.25), PALE, 3.4, 1.2, r)
	if race.emptied[i].sign != "":
		for k in 7:   # pages, turned over and dropped
			var q := QuadMesh.new()
			q.size = Vector2(0.24, 0.32)
			var m := MeshInstance3D.new()
			m.mesh = q
			m.material_override = place._look(Color("a8987a"), 0.95)
			m.position = place.put(i, Vector3(1.3 + (k * 37 % 23) * 0.1, 0.03 + k * 0.001, -2.3 + (k * 17 % 11) * 0.12))
			m.rotation = Vector3(-PI / 2.0, k * 1.7, 0)
			r.add_child(m)


## One of theirs who fell in a fight, where you can raise it.
func fallen(i: int, k: String) -> void:
	var m: Node3D = place._body({"kind": k, "key": "fell%s" % k, "role": place.ROLES.get(k, "striker"), "mat": [place.MATS.get(k, "bone"), "#cfc4a8"]}, true, place.put(i, Vector3(1.6, 0, -1.5)), -0.6, place._dress[i])
	m.collapse()
	place._lying[i].push_front(m)


## Their steps, from the middle of one room to the middle of the next.
func _prints(a: int, b: int) -> void:
	var pts: Array = place.way(a, b)
	var at := []
	var left := 0.0
	for k in pts.size() - 1:
		var d: Vector3 = pts[k + 1] - pts[k]
		var n := d.normalized()
		while left < d.length():
			var side := 0.17 if at.size() % 2 else -0.17
			at.append(Transform3D(Basis(Vector3.UP, atan2(n.x, n.z)), pts[k] + n * left + Vector3(n.z, 0, -n.x) * side + Vector3(0, 0.03, -0.55)))
			left += 0.62
		left -= d.length()
	var mesh := PlaneMesh.new()
	mesh.size = Vector2(0.17, 0.4)
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = mesh
	mm.instance_count = at.size()
	for k in at.size():
		mm.set_instance_transform(k, at[k])
	var node := MultiMeshInstance3D.new()
	node.multimesh = mm
	node.material_override = _sole()
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(node)


static var _sole_mat: StandardMaterial3D

## One print of a boot: a sole and a heel.
static func _sole() -> StandardMaterial3D:
	if _sole_mat == null:
		var im := Image.create_empty(24, 56, false, Image.FORMAT_RGBA8)
		for y in 56:
			for x in 24:
				var sole := Vector2((x - 11.5) / 9.5, (y - 37.0) / 17.0).length()
				var heel := Vector2((x - 11.5) / 7.5, (y - 11.0) / 9.0).length()
				im.set_pixel(x, y, Color(1, 1, 1, clampf((1.0 - minf(sole, heel)) * 4.0, 0.0, 1.0) * (0.75 + 0.25 * float((x * 7 + y * 13) % 5) / 4.0)))
		_sole_mat = StandardMaterial3D.new()
		_sole_mat.albedo_texture = ImageTexture.create_from_image(im)
		_sole_mat.albedo_color = Color(DUST, 0.34)
		_sole_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_sole_mat.roughness = 1.0
	return _sole_mat


func _process(dt: float) -> void:
	if _body == null:
		return
	if not _path.is_empty():
		if place._go(_body, _path, PACE * dt * place.rush, dt):
			for m in [_body] + _with:
				m.stride(false)
		_see()
	elif _body.visible:
		place._face(_body, place.hero_place() - _body.position if race.met else Vector3(0.6, 0, -1.0), dt)
	for m in [_body] + _with:
		place._feet(m, dt)
	for k in _with.size():
		var d: Vector3 = _body.position + _behind(k) - _with[k].position
		d.y = 0.0
		if d.length() > 12.0:
			_with[k].position += d
		elif d.length() > 0.08:
			_with[k].position += d.normalized() * minf(d.length(), PACE * 1.15 * dt * place.rush)
			place._face(_with[k], d, dt)


## On the night's map: them, if you see them, and the rooms you know they emptied.
func draw_map(map: Control, spot: Callable) -> void:
	for i in race.told:
		var p: Vector2 = spot.call(i) + Vector2(-11, 6)
		map.draw_line(p - Vector2(3, 3), p + Vector2(3, 3), PALE, 1.8)
		map.draw_line(p - Vector2(3, -3), p + Vector2(3, -3), PALE, 1.8)
	if race.in_sight():
		var q: Vector2 = spot.call(race.at) + Vector2(-8, -3)
		map.draw_circle(q, 6.0, Color("0b0908"))
		map.draw_circle(q, 4.2, PALE)
