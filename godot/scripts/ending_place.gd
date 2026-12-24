extends "res://scripts/night_place.gd"
## The last page as a place (docs/design/systems/20-last-pages.md): the hall under the river where the seven seats stand,
## open to the water behind them. Yours stand on one side of the light, those you burned on the other. It plays what an
## ending does to them (act); scripts/ending.gd leads it and has the words.

const Throne = preload("res://scripts/night_throne.gd")   # its kneeling and sitting

const TaleBody = preload("res://scripts/tale_body.gd")

const DESK := Vector3(0, 0, 0.35)
const STAND_TOP := 1.187  # book_stand's, at its own size
const YOU := Vector3(0, 0, -0.75)
const SEAT := Vector3(0, 0, -2.75)
const EMBER := Color("ff6a2c")
const DAWN := Color("d8a878")
const COLD := Color("7f95a8")
const PITCH := -23.0
const FAR := 14.5
const DOZEN := 12        # how many of the burned are seen

var yours: Array = []    # their bodies, the strongest first
var burned: Array = []
var small: Node3D        # Linnet, who has the light
var _book: Node3D
var _pages: Node3D       # the open book on the desk
var _glow: OmniLight3D   # the light those you burned give
var _sun: OmniLight3D    # behind the water
var _moon: OmniLight3D
var _air: Environment
var _river: StandardMaterial3D
var _mist: StandardMaterial3D   # what the river ends in: the dark, or the morning
var _fire: Node3D
var _paths := {}         # body -> [the points it still walks, its pace]
var _shot := Vector3(0, 0.75, -0.7)   # what the camera looks at
var _dist := FAR
var _tilt := PITCH
var _lamp_on: Node3D     # who carries the light
var _lamp_to := 3.0
var _lamp_col := FLAME


func _init() -> void:
	spot = [Vector2i(0, 0)]
	_what = [""]   # one room, of no gate
	ground = Color("3a3830")
	sky = Color("8a8c88")
	sky_light = 0.3
	floors = ["flags", "flags_grave", "flags_split", "flags_carved"]


func _ready() -> void:
	super._ready()
	cam.rotation_degrees = Vector3(PITCH, 0, 0)
	_air = cam.environment
	_lamp.omni_range = 9.0


## d: what L_GameLastPage.scene() says.
func raise(d: Dictionary) -> void:
	_rng.seed = 7
	for x in range(-4, 5):
		for z in range(-1, 2):
			_bays[Vector2i(x, z)] = 0
	_floor(_bays)
	_walls(_bays)
	var river := _water(Vector3(0, -0.12, -23.9), Vector2(90, 40.0), self, 0.92)
	_river = river.material_override.duplicate()
	river.material_override = _river
	_mist = _haze()
	for k in 6:   # what the river left standing
		_own(["drowned_column", "drowned_stump", "drowned_column", "drowned_fallen", "drowned_column", "drowned_stump"][k], Vector3([-3.6, 3.3, 5.2, -5.6, -7.4, 1.4][k], -0.3, [-7.4, -8.2, -11.0, -10.4, -13.0, -13.6][k]), k * 1.3, 0.62, self)
	for k in 8:
		_own("reeds", Vector3([-2.9, 3.0, -4.4, 4.6, -6.6, 6.9, 2.2, -1.9][k], -0.1, [-4.6, -4.7, -5.4, -5.6, -5.0, -5.0, -6.6, -7.0][k]), k, 0.6, self)
	_seats()
	_pages = _ledger_on("book_stand", DESK, 0.8, STAND_TOP, self)
	_candles(DESK + Vector3(-0.8, 0, 0.1), 4, self, false)
	_candles(DESK + Vector3(0.85, 0, 0.0), 3, self, false)
	_own("dead_stair", Vector3(-9.0, 0, -2.0), 0.0, 0.62)
	for s in [-1.0, 1.0]:
		_own("great_bookcase", Vector3(s * 7.2, 0, -3.2), 0.0, 0.66)
		_own("abb_faces", Vector3(s * 5.3, 0, -3.3), 0.0, 0.8)
	_moon = _light_on(Vector3(0, 5.0, -8.0), COLD, 15.0, 2.2, self)
	_sun = _light_on(Vector3(0, 4.2, -7.0), DAWN, 26.0, 0.0, self)
	_light_on(Vector3(-4.2, 2.6, 1.6), Color("ffc890"), 6.5, 1.5, self).set_meta("key", true)
	_sun.set_meta("key", true)
	_moon.set_meta("key", true)
	_glow = _light_on(Vector3(4.0, 1.5, 0.6), EMBER, 7.5, 0.0, self)
	_glow.set_meta("key", true)
	_hero = _body(d.hero, false, YOU, 0.0, self, Color("6a5a48"))
	_lamp_on = _hero
	small = _soul("linnet", Vector3(-1.2, 0, -0.3), 0.75, self, false)
	small.take_lamp(1.5, 4.5)
	small.hold("hold", 0.0)
	for k in d.army.size():
		var u: Dictionary = d.army[k].unit
		yours.append(_body(u, false, _stand_at(k, -1.0), 0.9, self, Figure.kind_color(str(u.kind), false).lerp(Figure.BONE, 0.35)))
	for k in mini(d.who.size(), DOZEN):
		var x: Dictionary = d.who[d.who.size() - 1 - k]   # the last one you burned stands nearest
		var m := _body({"kind": x.k, "key": "burnt%d" % k, "role": ROLES.get(x.k, "striker"), "mat": [MATS.get(x.k, "bone"), "#cfc4a8"]}, false, _stand_at(k, 1.0), -0.9, self, Color("7a3a22"))
		_embers(m)
		m.visible = false
		burned.append(m)
	_place_cam(1.0)


## A person of the story. head: another's on this body (dev/blender/people.py).
func _soul(who: String, at: Vector3, yaw: float, root: Node3D, warm := true, head := "") -> Node3D:
	var m := TaleBody.new()
	m.raise(who, warm, head)
	m.position = at
	m.rotation.y = yaw
	root.add_child(m)
	return m


## The Ledger lying open on something flat. top: how high that is at its own size; yaw: PI for a reader behind it.
func _ledger_on(piece: String, at: Vector3, s: float, top: float, root: Node3D, yaw := PI) -> Node3D:
	_own(piece, at, 0.0, s, root)
	var b := _own("book", at + Vector3(0, top * s + 0.065, 0), 0.0, 0.85, root)
	b.basis = Basis(Vector3.UP, yaw) * Basis(Vector3.RIGHT, -PI / 2.0) * Basis.from_scale(b.scale)
	return b


## Mist over the far water, thicker with height, so that the river has no edge.
func _haze() -> StandardMaterial3D:
	var fade := GradientTexture2D.new()
	fade.fill_from = Vector2(0, 1)
	fade.fill_to = Vector2(0, 0)
	fade.gradient = Gradient.new()
	fade.gradient.offsets = PackedFloat32Array([0.0, 0.1, 0.24])
	fade.gradient.colors = PackedColorArray([Color(1, 1, 1, 0), Color(0.9, 0.9, 0.9, 0.75), Color.WHITE])
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_texture = fade
	m.texture_repeat = false
	m.albedo_color = Color("040606")
	for k in 3:   # in three layers, what stands in the water fades with them
		var q := QuadMesh.new()
		q.size = Vector2(80, 16.0)
		var n := MeshInstance3D.new()
		n.mesh = q
		n.material_override = m
		n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		n.position = Vector3(0, q.size.y / 2.0 - 0.1 - k * 1.2, -11.8 - k * 2.6)
		add_child(n)
	return m


## The nth place on one side of the light: rows of four, the first nearest.
func _stand_at(k: int, side: float) -> Vector3:
	var row := floori(k / 4.0)
	return Vector3(side * (2.35 + (k % 4) * 1.22 + (row % 2) * 0.55), 0, 1.35 - row * 1.3 - (k % 4) * 0.22)


## Burnt: a glow at the edges of what it was.
func _embers(m: Node3D) -> void:
	var g := StandardMaterial3D.new()
	g.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	g.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	g.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	g.albedo_color = Color(EMBER, 0.28)
	for x in m.find_children("*", "GeometryInstance3D", true, false):
		x.material_overlay = g
	m.set_meta("glow", g)


## The wall stands open in the middle, to the river.
func _wall_at(b: Vector2i, _i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	if b.y == -1 and yaw == 0.0 and absi(b.x) <= 1:
		if absi(b.x) == 1:
			_own("pier_round", at + Vector3(signf(b.x) * BAY / 2.0, 0, 0), 0.0, 0.5, root)
		return
	_own(["room_wall_pilasters", "room_wall_tracery", "room_wall", "room_wall_saint"][absi(b.x + b.y) % 4], at, yaw, S, root)


func _seats() -> void:
	var things := [["bucket", 0.4], ["keys", 0.55], ["blade", 0.4], ["books_few", 0.5], ["pebbles", 0.4], ["crown", 1.1]]
	for k in 7:
		var a := lerpf(-1.2, 1.2, k / 6.0)
		var at := Vector3(sin(a) * 4.7, 0, SEAT.z + (1.0 - cos(a)) * 1.7)
		_own("abb_seat", at, -a * 0.8, 0.72)
		if k != 3:   # the seventh, in the middle, has been dusted
			var o: Array = things[k if k < 3 else k - 1]
			var n := _own(o[0], at + Vector3(0, 0.42, 0.1), -a, o[1])
			if n and o[0] == "blade":
				n.rotation.z = 1.35


# --------------------------------------------------------------------------------------------- what an ending does
func act(what: String) -> void:
	match what:
		"ask":
			for k in burned.size():
				_later(0.5 + k * 0.32, _appear.bind(burned[k]))
			_to_light(_glow, minf(3.4, burned.size() * 0.7), 0.5 + burned.size() * 0.32)
		"write":
			_hero.gesture("work")
			Sound.play("carve")
			_look_at_spot(Vector3(0, 1.1, -0.3), 9.0)
		"lie":
			_look_at_spot(Vector3(-2.2, 0.8, -0.3), 12.0)
			for k in yours.size():
				_later(0.3 + k * 0.75, _lie_down.bind(yours[k]))
		"morning":
			_look_at_spot(Vector3(0, 1.3, -1.2), FAR + 1.0)
			small.hold("high")
			_later(2.2, func():   # hers is the last to go down, and then there is no need of it
				small.drop_lamp()
				_lie_down(small))
			_later(3.0, _dawn.bind(1.0))
		"names":
			_look_at_spot(Vector3(1.4, 1.1, -0.5), 13.0)
			small.hold("high")
			create_tween().tween_property(small.lamp_light, "light_energy", 2.8, 2.0)
			for k in burned.size():
				_later(0.6 + k * 0.7, _go_out.bind(burned[k]))
			_to_light(_glow, 0.0, 0.6 + burned.size() * 0.7)
			_dawn(0.55, 2.0 + burned.size() * 0.6)
		"closer":
			_look_at_spot(Vector3(0, 1.0, -0.7), 9.5)
			_to_light(_glow, 4.2, 2.0)
			create_tween().tween_property(_glow, "position", Vector3(0, 1.4, 0.2), 4.0)
			for k in burned.size():
				var a := lerpf(-1.9, 1.9, (k + 0.5) / burned.size())
				_send(burned[k], [Vector3(sin(a) * (1.7 + (k % 2) * 0.8), 0, -0.5 + cos(a) * (1.7 + (k % 2) * 0.7))], 0.75, YOU)
			_lamp_to = 1.3
		"found":
			_look_at_spot(DESK + Vector3(0, 0.8, -0.2), 7.5)
			for m in burned + yours + [_hero]:
				m.visible = false
			_shut_book()
			small.position = DESK + Vector3(-1.05, 0, 0.15)
			small.rotation.y = 0.35
			small.hold("wait", 0.0)
			_glow.light_energy = 0.0
			_lamp_to = 0.0
			_dawn(0.4, 4.0, COLD)
		"fall_in":
			_look_at_spot(Vector3(-2.4, 1.0, -0.4), 12.0)
			_pages.visible = false
			_send(_hero, [Vector3(-3.4, 0, -1.6), Vector3(-6.4, 0, -1.6)], 1.7)
			small.hold("high")
			_send(small, [Vector3(-3.4, 0, -0.9), Vector3(-7.5, 0, -1.3)], 1.75)
			for k in yours.size():
				_send(yours[k], [Vector3(-3.0 - (0.5 if k % 2 else 0.0), 0, -1.2 - (k % 2) * 0.75), Vector3(-5.2 + floorf(k / 2.0) * 1.05, 0, -1.2 - (k % 2) * 0.75)], 1.5)
		"up":
			_look_at_spot(Vector3(-6.2, 1.6, -1.2), 12.0)
			_send(small, [Vector3(-9.0, 0, 0.2), Vector3(-9.0, 0.3, -2.6)], 1.75, Vector3.INF, func(): small.visible = false)
			_send(_hero, [Vector3(-9.0, 0, 0.2), Vector3(-9.0, 0.3, -2.6)], 1.7, Vector3.INF, func(): _hero.visible = false)
			for k in yours.size():
				_send(yours[k], [Vector3(-9.0, 0, 0.2), Vector3(-9.0, 0.3, -2.6)], 1.5, Vector3.INF, func(): yours[k].visible = false)
			_dim(_moon, 0.5)
		"written":
			_look_at_spot(Vector3(1.2, 1.1, -0.3), 11.0)
			for k in burned.size():
				var p: Vector3 = burned[k].position
				_send(burned[k], [Vector3(p.x * 0.72, 0, p.z * 0.8 + 0.3)], 0.8, YOU)
			_hero.gesture("work")
			Sound.play("carve")
		"alone":
			_look_at_spot(Vector3(-0.6, 1.1, -0.5), FAR)
			for k in burned.size():
				_later(k * 0.35, _go_out.bind(burned[k]))
			_to_light(_glow, 0.0, 1.0 + burned.size() * 0.35)
			_dawn(0.3, 5.0, COLD)
		"sit":
			_look_at_spot(SEAT + Vector3(0, 1.3, 0), 8.0)
			_send(_hero, [Vector3(1.0, 0, -1.4), SEAT + Vector3(0, 0, 0.75)], 1.4, Vector3(0, 0, 9), func():
				_hero.position = SEAT + Vector3(0, 0, 0.12)
				_hold(_hero, "sit"))
		"hungry":
			_look_at_spot(Vector3(-0.6, 1.0, -1.0), 11.5)
			_lamp_col = Color("ff3a1c")
			_lamp_to = 4.0
			for k in yours.size():
				_later(0.4 + k * 0.3, _kneel.bind(yours[k]))
			for m in burned:
				_later(_rng.randf() * 1.5, _go_out.bind(m))
			_dim(_glow, 0.0)
			_later(1.4, func(): small.visible = small.position.x > 2.0)   # unless she is at the door by now
		"waits":
			_look_at_spot(SEAT + Vector3(0, 1.35, 0), 7.0)
			small.position = Vector3(3.9, 0, -1.5)   # she comes in by the stair, like anybody
			small.visible = true
			_send(small, [Vector3(1.55, 0, -1.9)], 0.55, SEAT)
			_dim(_moon, 0.15)
			_air_to(Color("020202"), 0.06, 3.0)
			_lamp_to = 1.4
			for m in yours:
				_later(1.2, func(): m.visible = false)
		"offer":
			_look_at_spot(Vector3(-0.8, 1.1, -0.4), 9.0)
			_shut_book()
			for k in mini(2, yours.size()):
				_send(yours[k], [Vector3(-1.1 if k else 1.15, 0, 0.75 if k else 0.2)], 1.3, DESK)
		"river":
			_look_at_spot(Vector3(0.6, 0.0, -5.4), 10.0, -38.0)
			var two: Array = yours.slice(0, 2) if yours.size() > 1 else [_hero]
			for k in two.size():
				var last := Vector3(0.6, -0.6, -7.4) if two.size() < 2 else (Vector3(-0.35, -0.6, -7.3) if k == 0 else Vector3(1.55, -0.6, -7.0))   # the book between them
				_send(two[k], ([Vector3(0.9, 0, -0.2)] if k else []) + [Vector3(0.9, 0, -1.6), Vector3(0.9, 0, -3.8), last], 1.35, Vector3(0.6, 0, -7.6))
			_book.visible = true
			_carried = two
			small.hold("high")
			_send(small, [Vector3(0.1, 0, -1.6), Vector3(0.1, 0, -3.6), Vector3(0.35, -0.5, -8.3)], 1.6)
			for k in range(2, yours.size()):
				_send(yours[k], [Vector3(-3.2 + (k - 2) * 0.95 + (2.6 if k > 4 else 0.0), 0, -3.2 + (k % 2) * 0.7)], 1.2, Vector3(0, 0, -9))
			if two.size() > 1:
				_send(_hero, [Vector3(-0.95, 0, -1.6), Vector3(-0.95, 0, -3.5)], 1.2, Vector3(0, 0, -9))
		"afloat":
			_look_at_spot(Vector3(0, 1.4, -2.6), FAR)
			_carried = []
			small.rotation.y = 0.0   # she looks back at you
			_book.create_tween().tween_property(_book, "position", Vector3(0.5, -0.35, -9.6), 4.0 / rush)
			_dawn(1.0, 4.5)
		"feed":
			_look_at_spot(DESK + Vector3(0, 1.0, -0.3), 8.5)
			_shut_book()
			_kindle()
		"names_burn":
			_look_at_spot(Vector3(0, 1.1, -0.6), 12.5)
			_fire_to(2.0, 11.0, 2.5)
			_send(small, [small.position], 1.0, YOU)
			_to_light(small.lamp_light, 0.0, 2.0)
			_later(9.0, func(): small.visible = false)
			for k in yours.size():
				_later(0.4 + k * 0.45, _lie_down.bind(yours[k], false))
			for k in burned.size():
				_later(1.0 + k * 0.3, _go_out.bind(burned[k]))
			_dim(_glow, 0.0)
		"brightest":
			_look_at_spot(Vector3(0, 2.0, -2.0), FAR + 3.0)
			_fire_to(2.7, 17.0, 3.0)
			_dawn(0.8, 3.0, Color("ff9a50"))


func _later(t: float, cb: Callable) -> void:
	if t <= 0.0:
		cb.call()
		return
	var tw := create_tween()
	tw.tween_interval(t / rush)
	tw.tween_callback(cb)


func _appear(m: Node3D) -> void:
	m.visible = true
	var g: StandardMaterial3D = m.get_meta("glow")
	g.albedo_color.a = 1.0
	create_tween().tween_property(g, "albedo_color:a", 0.28, 1.4)
	Sound.play("ember")


## One of the burned goes out, like a coal.
func _go_out(m: Node3D) -> void:
	var g: StandardMaterial3D = m.get_meta("glow")
	var tw := create_tween()
	tw.tween_property(g, "albedo_color:a", 0.95, 0.5)
	tw.parallel().tween_property(m, "scale", Vector3(0.9, 1.05, 0.9), 0.5)
	tw.tween_property(m, "scale", Vector3.ONE * 0.01, 0.35)
	tw.tween_callback(func(): m.visible = false)


## One of yours lies down for good; lit: with a candle at its side.
func _lie_down(m: Node3D, lit := true) -> void:
	m.collapse()
	if lit:
		var c := _own("candle", m.position + Vector3(0.5, 0, 0.55), 0.0, 0.5)
		if yours.find(m) % 3 == 0:
			_light_on(Vector3(0, 0.9, 0), Color("ffc080"), 3.4, 1.1, c)


func _kneel(m: Node3D) -> void:
	if not m._qa.is_empty():   # a beast has no knees: it goes flat
		m._kit.create_tween().tween_property(m._kit, "rotation:x", 0.32, 1.0)
		return
	_hold(m, "kneel")
	m._act_play("thr/kneel_down", 0.0)


func _hold(m: Node3D, clip: String) -> void:
	if m._ap == null:
		return
	if not m._ap.has_animation_library("thr"):
		m._ap.add_animation_library("thr", Throne._moves())
	m._idle = "thr/" + clip
	m._ap.play(m._idle, 0.3)


func _shut_book() -> void:
	_pages.visible = false
	if _book == null:
		_book = Node3D.new()
		add_child(_book)
		_book.scale = Vector3.ONE * 1.25
		for x in [[Vector3(0.5, 0.05, 0.66), Vector3(0, 0.07, 0), Color("3a1d14")], [Vector3(0.46, 0.1, 0.61), Vector3.ZERO, Color("b8a988")], [Vector3(0.5, 0.05, 0.66), Vector3(0, -0.07, 0), Color("3a1d14")]]:
			var b := BoxMesh.new()
			b.size = x[0]
			var n := MeshInstance3D.new()
			n.mesh = b
			n.material_override = _look(x[2], 0.8)
			n.position = x[1]
			_book.add_child(n)
	_book.position = DESK + Vector3(0, STAND_TOP * 0.8 + 0.12, 0)


var _carried: Array = []   # who has the book between them


func _kindle() -> void:
	_fire = Node3D.new()
	_fire.position = DESK + Vector3(0, 1.1, 0)
	add_child(_fire)
	var p := CPUParticles3D.new()
	p.amount = 150
	p.lifetime = 1.1
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	p.emission_sphere_radius = 0.28
	p.direction = Vector3.UP
	p.spread = 14.0
	p.gravity = Vector3(0, 1.6, 0)
	p.initial_velocity_min = 0.7
	p.initial_velocity_max = 1.7
	p.scale_amount_min = 0.5
	p.scale_amount_max = 1.2
	var c := Curve.new()
	c.add_point(Vector2(0, 0.7))
	c.add_point(Vector2(0.25, 1.0))
	c.add_point(Vector2(1, 0.0))
	p.scale_amount_curve = c
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.35, 1.0])
	g.colors = PackedColorArray([Color("ffe9a8"), Color("ff8a30"), Color(0.5, 0.08, 0.02, 0.0)])
	p.color_ramp = g
	var q := QuadMesh.new()
	q.size = Vector2(0.34, 0.34)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.vertex_color_use_as_albedo = true
	var dot := GradientTexture2D.new()
	dot.fill = GradientTexture2D.FILL_RADIAL
	dot.fill_from = Vector2(0.5, 0.5)
	dot.fill_to = Vector2(0.5, 0.0)
	var soft := Gradient.new()
	soft.colors = PackedColorArray([Color.WHITE, Color(1, 1, 1, 0)])
	dot.gradient = soft
	m.albedo_texture = dot
	q.material = m
	p.mesh = q
	_fire.add_child(p)
	var l := _light_on(Vector3(0, 0.9, 0.3), Color("ffa050"), 7.0, 0.0, _fire)
	l.name = "Light"
	l.set_meta("key", true)
	_fire_to(1.0, 5.0, 1.0)
	Sound.play("ember")


func _fire_to(size: float, bright: float, t: float) -> void:
	var tw := create_tween().set_parallel()
	tw.tween_property(_fire, "scale", Vector3.ONE * size, t)
	tw.tween_property(_fire.get_node("Light"), "light_energy", bright, t)
	tw.tween_property(_fire.get_node("Light"), "omni_range", 7.0 * size, t)


func _dim(l: OmniLight3D, e: float) -> void:
	_to_light(l, e, 2.0)


func _to_light(l: OmniLight3D, e: float, t: float) -> void:
	create_tween().tween_property(l, "light_energy", e, maxf(0.1, t / rush))


func _air_to(back: Color, bright: float, t: float) -> void:
	var tw := create_tween().set_parallel()
	tw.tween_property(_air, "background_color", back, t / rush)
	tw.tween_property(_air, "ambient_light_energy", bright, t / rush)


## It gets light over the river. how: how light.
func _dawn(how: float, t := 4.0, c := DAWN) -> void:
	_sun.light_color = c
	_to_light(_sun, 5.5 * how, t)
	create_tween().tween_property(_air, "ambient_light_color", sky.lerp(c, 0.45), t / rush)
	_air_to(c.darkened(1.0 - 0.8 * how), sky_light + 0.55 * how, t)
	create_tween().tween_property(_mist, "albedo_color", c.darkened(1.0 - 0.8 * how), t / rush)
	create_tween().tween_property(_river, "albedo_color", Color(WATER.lerp(c.darkened(0.45), 0.6 * how), 0.92), t / rush)


# --------------------------------------------------------------------------------------------- walking, and the camera
## Sends a body along these points. face: what it turns to once there; done: what happens then.
func _send(m: Node3D, points: Array, pace: float, face := Vector3.INF, done := Callable()) -> void:
	var was: Dictionary = _paths.get(m, {"h": 0.0, "hover": m._float})
	_paths[m] = {"way": points, "pace": pace, "face": face, "done": done, "h": was.h, "hover": was.hover}
	m.stride(true, pace)


func _look_at_spot(at: Vector3, dist: float, tilt := PITCH) -> void:
	_tilt = tilt
	_shot = at
	_dist = dist


func _place_cam(k: float) -> void:
	_focus = _focus.lerp(_shot, k)
	zoom = lerpf(zoom, _dist / FAR, k)
	cam.rotation_degrees.x = lerpf(cam.rotation_degrees.x, _tilt, k)
	cam.position = _focus + cam.basis.z * FAR * zoom


func _process(dt: float) -> void:
	_t += dt
	if _hero == null:
		return
	for m in _paths.keys():
		var p: Dictionary = _paths[m]
		if p.way.is_empty():
			if p.face != Vector3.INF:
				_face(m, p.face - m.position, dt)
			continue
		var to: Vector3 = p.way[0]
		var d := Vector3(to.x - m.position.x, 0, to.z - m.position.z)
		var step: float = p.pace * dt * rush
		p.h = lerpf(p.h, to.y, clampf(step / maxf(d.length(), 0.001), 0.0, 1.0))
		m._float = p.hover + p.h   # a body keeps its own height (model.gd): down into the water, up the stair
		if d.length() <= step:
			m.position = Vector3(to.x, m.position.y, to.z)
			p.way.pop_front()
			if p.way.is_empty():
				m.stride(false)
				if p.done.is_valid():
					p.done.call()
		else:
			m.position += d.normalized() * step
			_face(m, d, dt)
	if not _carried.is_empty():
		var mid := Vector3.ZERO
		for m in _carried:
			mid += m.position / _carried.size()
		_book.position = _book.position.lerp(mid + Vector3(0, 0.95, 0.0 if _carried.size() > 1 else -0.4), 1.0 - exp(-dt * 5.0 * rush))
	var flick := 1.0 + 0.05 * sin(_t * 9.0) + 0.04 * sin(_t * 23.0 + 1.0)
	_lamp.position = _lamp_on.position + Vector3(0.5, 2.6, 1.5)
	_lamp.light_energy = lerpf(_lamp.light_energy, _lamp_to * flick, 1.0 - exp(-dt * 3.0))
	_lamp.light_color = _lamp.light_color.lerp(_lamp_col, 1.0 - exp(-dt * 1.5))
	if _fire:
		_fire.get_node("Light").position.x = 0.08 * sin(_t * 17.0)
	_place_cam(1.0 - exp(-dt * 1.1 * rush))
	_ear.position = _hero.position
