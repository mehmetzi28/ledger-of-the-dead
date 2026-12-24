extends "res://scripts/night_place.gd"
## The Hollow Cathedral by night: a nave with an aisle on either side, the altar at its far end, and a blind choir that
## walks behind its Bishop, hands on each other's shoulders, to whatever it heard last.

const X := Vector2i(12, -4)
const Y := Vector2i(12, 4)
const N8 := Vector2i(24, -4)
const S8 := Vector2i(24, 4)
const VOICES := 6            # how many walk behind him
const GAP := 0.95

var _choir: Array = []       # their bodies, the first right behind him
var _way: Array = []         # where he has been, newest first
var _bell: AudioStreamPlayer
var _tolled := 0


func _init() -> void:
	spot = [Vector2i(0, 0), Vector2i(6, 0), Vector2i(6, -4), Vector2i(6, 4), Vector2i(12, 0), Vector2i(18, -4), Vector2i(18, 4), Vector2i(18, 0), Vector2i(24, 0)]
	turns = {"2-5": [], "2-4": [X], "4-5": [X], "3-4": [Y], "3-6": [], "4-6": [Y], "5-8": [N8], "6-8": [S8]}
	lanes = [[spot[0], spot[1]], [spot[1], spot[2]], [spot[1], spot[3]], [spot[1], spot[4]], [spot[2], spot[5]], [X, spot[4]], [spot[3], spot[6]], [Y, spot[4]],
		[spot[4], spot[7]], [spot[5], spot[7]], [spot[6], spot[7]], [spot[7], spot[8]], [spot[5], N8], [N8, spot[8]], [spot[6], S8], [S8, spot[8]]]
	rubble = {"x": [Vector2i(12, -3), 0.0], "y": [Vector2i(12, 3), 0.0], "e14": [Vector2i(9, 0), PI / 2.0], "e78": [Vector2i(21, 0), PI / 2.0]}
	ground = Color("38322d")
	sky = Color("7d7482")
	sky_light = 0.34
	ambience = {"wind": 0.3}
	floors = ["tiles", "tiles_worn", "flags_grave", "tiles_rose"]
	hunter_unit = {"kind": "The Bishop of Teeth", "key": "bishop", "boss": true, "role": "striker", "mat": ["cloth", "#4a3230"]}
	hunter_size = 1.2
	hunter_lamp = Color("c8503a")
	hunter_sound = "choir"
	stair_at = Vector3(-4.2, 1.6, -1.2)
	arch = "cath_door"
	pillars = ["pier_round", "pier"]
	shapes = {
		"west": ["#######", "#######", ".#####."],
		"porch": ["#######", "P#####P", "#######", "P#####P", "#######"],
		"books": ["#####", "#####", ".###."],
		"glass": ["..###..", "#######", "#######", "#######", "..###.."],
		"bell": ["c###c", "#####", "#####", "#####", "c###c"],
		"relics": ["..^^^..", "^^^^^^^", "#######", ".#####.", "......."],
		"shrift": ["c###c", "#####", "c###c"],
		"stalls": ["^^^#^^^", "#######", "^^###^^"],
		"altar": ["..^^^..", "#^^^^^#", "#######", "#######", "..###.."]}
	clutter = [["candle_stand", 0.75], ["grave_table", 0.5], ["bench_carved", 0.6], ["urn_draped", 0.6], ["cath_reliquary", 0.8], ["candles_slab", 0.7], ["debris_carved", 0.6], ["plinth", 0.6], ["cath_hymn_rack", 0.7]]
	tall = {"west": 1.3, "porch": 1.4, "books": 1.2, "glass": 1.45, "bell": 1.6, "relics": 1.1, "shrift": 0.85, "stalls": 1.25, "altar": 1.6}
	walls = {"": ["cath_wall", "cath_wall_glass", "cath_wall", "cath_wall_tomb"], "passage": ["room_wall_tombs", "cath_wall", "cath_wall_tomb", "room_wall_skulls", "cath_wall_worn"],
		"west": ["cath_wall", "cath_wall_worn", "cath_wall_tomb"], "porch": ["cath_wall_glass", "cath_wall", "cath_wall"], "books": ["cath_wall", "cath_wall_curtain", "cath_wall"], "glass": ["cath_wall_glass", "cath_wall_worn", "cath_wall_glass", "cath_wall"],
		"bell": ["cath_wall_worn", "cath_wall", "cath_wall_glass"], "relics": ["cath_wall_tomb", "cath_wall", "room_wall_saint"], "shrift": ["cath_wall_curtain", "cath_wall_curtain", "cath_wall"], "altar": ["cath_wall_curtain", "cath_wall_glass", "cath_wall"]}
	paves = {"shrift": [["boards", 5], ["boards_broken", 2]], "books": [["boards", 6], ["tiles", 2]], "bell": [["flags_b", 4], ["flags_c", 4], ["flags_gone", 1]], "relics": [["flags_grave", 3], ["slab", 5]],
		"glass": [["tiles_worn", 6], ["tiles", 3]], "altar": [["tiles_rose", 2], ["tiles", 5], ["slab", 2]], "west": [["flags_b", 4], ["flags_grave", 2], ["flags_c", 4]]}


func _ready() -> void:
	super._ready()
	_bell = AudioStreamPlayer.new()
	_bell.stream = load("res://audio/sfx/choirbell_1.ogg")
	_bell.bus = "SFX"
	add_child(_bell)


func build(rules: RefCounted) -> void:
	super.build(rules)
	_tolled = rules.tolled


## The bell was rung.
func changed(rules: RefCounted, _now := false) -> void:
	if rules.tolled > _tolled:
		_bell.volume_db = 0.0 if rules.heard == rules.at else -9.0   # loud for everyone, or for one who wished for it
		if Sound.sfx_on:
			_bell.play()
	_tolled = rules.tolled


func _floor_kind(i: int, r: float) -> int:
	if i == -1:
		return 2 if r < 0.2 else (0 if r < 0.8 else 1)   # the aisles are paved with graves
	return 0 if r < 0.62 else (1 if r < 0.9 else (2 if r < 0.95 else 3))


func _stand(i: int, kind: String, pos: Vector3, yaw: float) -> Node3D:
	var m := _voice(kind, _dress[i], "%s%d%d" % [kind, i, _folk[i].size()])
	m.position = pos
	m.rotation.y = yaw
	_folk[i].append(m)
	return m


func _voice(kind: String, parent: Node3D, key: String) -> Node3D:
	return _body({"kind": kind, "key": key, "role": {"Stone Gargoyle": "vanguard", "Nave Stalker": "striker"}.get(kind, "mender"),
		"mat": {"Stone Gargoyle": ["stone", "#8b857a"], "Nave Stalker": ["flesh", "#6a6458"]}.get(kind, ["cloth", "#a59c8a"])}, true, Vector3.ZERO, 0.0, parent)


# --------------------------------------------------------------------------------------------- the choir
func hunter(room: int, now := false, close := false) -> void:
	var was := _w_at
	super.hunter(room, now, close)
	if _choir.is_empty():
		for n in VOICES:
			_choir.append(_voice("Hollow Chorister", self, "choir%d" % n))
	if now or _way.is_empty() or room != was and not _to[was].has(room):   # nobody saw them go: they simply stand there
		_way = [_hunter.position]
		for n in VOICES:
			_choir[n].position = _row(n)


func hunter_seen(on: bool) -> void:
	super.hunter_seen(on)
	for c in _choir:
		c.visible = on


func hunter_gone(broken: bool) -> void:
	super.hunter_gone(broken)
	for c in _choir:
		if not broken and not c.scattered():
			c.collapse()   # the hymn is over: they may lie down


## Where the nth of them stands when he stands: two rows at his back.
func _row(n: int) -> Vector3:
	return _hunter.position + Vector3((n % 3 - 1) * 0.95 + (0.3 if n > 2 else 0.0), 0, -0.85 - floori(n / 3.0) * 0.75)


func _process(dt: float) -> void:
	super._process(dt)
	if _hunter == null or _choir.is_empty() or not _choir[0].visible:
		return
	var going := not _w_path.is_empty()
	if going and (_way.is_empty() or _way[0].distance_to(_hunter.position) > 0.2):
		_way.push_front(_hunter.position)
		if _way.size() > 60:
			_way.pop_back()
	for n in VOICES:
		var c: Node3D = _choir[n]
		if c.scattered():
			continue
		_feet(c, dt)
		var goal := _row(n)
		if going:
			goal = _way[mini(int((n + 1) * GAP / 0.2), _way.size() - 1)]
		var d := goal - c.position
		d.y = 0.0
		if d.length() > 0.12:
			c.position += d.normalized() * minf(d.length(), _w_pace * 1.15 * dt * rush)
			_face(c, d, dt)
			if not c.has_meta("walks"):
				c.set_meta("walks", true)
				c.stride(true, 1.6)
		elif not going:
			if c.has_meta("walks"):
				c.remove_meta("walks")
				c.stride(false)
			_face(c, Vector3(0.12 * sin(_t * 0.4 + n), 0, 1), dt * 0.3)   # heads to the sound, never to you


# --------------------------------------------------------------------------------------------- the rooms
func _room_west(r: Node3D, _i: int) -> void:
	_own("warden_gate", Vector3(-4.2, 0, -2.9), 0.0, 0.9, r)
	_light_on(Vector3(-4.2, 3.0, -1.0), Color("a8b4c4"), 5.5, 1.3, r)   # the moon behind you
	_own("pier_saint", Vector3(2.2, 0, -3.0), 0.0, 0.62, r)
	_own("plinth", Vector3(4.6, 0, -2.8), 0.0, 0.6, r)   # the font, dry
	_own("bench_broken", Vector3(4.2, 0, 2.7), 0.4, 0.7, r)
	_own("debris_carved", Vector3(-5.0, 0, 2.7), 0.4, 0.6, r)


func _room_porch(r: Node3D, i: int) -> void:
	for x in [1.7, 5.3]:
		_own("pier_saint", Vector3(x, 0, -3.0), 0.0, 0.66, r)
	_own("candle_stand", Vector3(3.5, 0, -2.8), 0.0, 0.75, r)
	_light_on(Vector3(3.5, 1.4, -2.3), Color("ffc080"), 4.4, 1.2, r)
	_own("bench_long", Vector3(-4.4, 0, 2.7), 0.0, 0.7, r)
	_own("cath_reliquary", Vector3(-5.2, 0, -2.9), 0.2, 0.8, r)
	_stand(i, "Stone Gargoyle", Vector3(2.6, 0, -1.8), 0.0)
	_stand(i, "Nave Stalker", Vector3(4.7, 0, -1.5), -0.5)


func _room_books(r: Node3D, _i: int) -> void:
	for x in [-4.9, 1.8, 5.2]:
		_own("cath_hymn_rack", Vector3(x, 0, -3.1), 0.0, 0.8, r)
	_own("lectern", Vector3(3.5, 0, -2.1), 0.0, 1.05, r)
	_light_on(Vector3(3.6, 1.9, -1.6), Color("ffc080"), 3.8, 1.3, r)
	_own("books_pile", Vector3(2.2, 0, -1.7), 0.7, 0.6, r)
	_own("books_few", Vector3(5.0, 0, -1.5), 0.2, 0.6, r)
	_own("bench_books", Vector3(-4.6, 0, 2.6), PI, 0.65, r)
	_own("books_pile", Vector3(4.9, 0, 2.7), 2.0, 0.6, r)


func _room_bell(r: Node3D, _i: int) -> void:
	_own("cath_bell", Vector3(3.6, 0, -2.0), 0.0, 0.92, r)
	_light_on(Vector3(3.6, 0.8, -0.7), Color("ffb878"), 4.0, 1.2, r)
	_own("candles", Vector3(1.6, 0, -1.6), 0.0, 0.5, r)
	_own("candles", Vector3(5.6, 0, -1.3), 1.0, 0.5, r)
	_own("scaffold", Vector3(-5.0, 0, -2.8), 0.1, 0.5, r)
	_own("rope", Vector3(5.0, 0, 2.6), 0.0, 0.8, r)


func _room_glass(r: Node3D, _i: int) -> void:
	_own("cath_glass", Vector3(3.2, 0, -0.9), 0.0, 1.05, r)
	_own("cath_glass", Vector3(-1.4, 0, -2.6), 2.0, 0.6, r)
	_own("cath_glass", Vector3(4.4, 0, 2.3), 1.2, 0.7, r)
	_own("cath_saint", Vector3(5.0, 0, -2.9), -0.1, 0.92, r)
	_light_on(Vector3(3.4, 2.4, -1.8), Color("8fa2c8"), 5.0, 1.5, r)   # moonlight, through where it was
	_own("debris_carved", Vector3(1.7, 0, -2.9), 0.7, 0.7, r)
	_own("debris_iron", Vector3(-5.0, 0, 2.6), 0.2, 0.6, r)


func _room_shrift(r: Node3D, _i: int) -> void:
	_own("cath_confessional", Vector3(3.6, 0, -2.7), 0.0, 0.92, r)
	_light_on(Vector3(3.6, 0.7, -1.5), Color("ffb070"), 3.8, 1.3, r)
	_own("bench_long", Vector3(-4.6, 0, -2.8), 0.0, 0.7, r)
	_own("bench_long", Vector3(-4.0, 0, 2.7), 0.0, 0.7, r)
	_own("skull_candle", Vector3(5.6, 0, -1.7), -0.3, 0.55, r)
	_own("candle_stand", Vector3(1.5, 0, -2.9), 0.0, 0.7, r)
	_own("pier_twisted", Vector3(5.6, 0, 2.6), 0.0, 0.5, r)


func _room_relics(r: Node3D, i: int) -> void:
	_own("cath_relic_heap", Vector3(3.8, 0, -2.7), 0.0, 0.92, r)
	_own("cath_reliquary", Vector3(5.7, 0, -1.7), -0.7, 0.8, r)
	_own("cath_reliquary", Vector3(-5.1, 0, 2.6), 2.4, 0.8, r)
	_own("coffin_effigy", Vector3(-4.8, 0, -2.6), PI / 2.0, 0.5, r)
	_light_on(Vector3(3.6, 1.8, -1.3), Color("e8d8b0"), 4.2, 1.1, r)
	_stand(i, "Stone Gargoyle", Vector3(2.0, 0, -1.9), 0.2)
	_stand(i, "Hollow Chorister", Vector3(3.8, 0, -0.9), -0.3)
	_stand(i, "Nave Stalker", Vector3(5.3, 0, 0.5), -1.2)


func _room_stalls(r: Node3D, _i: int) -> void:
	for x in [-4.5, 2.4, 4.75]:
		_own("cath_stalls", Vector3(x, 0, -2.8), 0.0, 0.76, r)
	_own("cath_stalls", Vector3(4.2, 0, 2.9), PI, 0.5, r)
	_own("cath_hymn_rack", Vector3(-1.0, 0, -3.2), 0.0, 0.6, r)
	_candles(Vector3(3.6, 0, -1.7), 4, r)
	_candles(Vector3(-4.6, 0, -1.7), 3, r)


func _room_altar(r: Node3D, _i: int) -> void:
	_own("great_window", Vector3(3.7, 0.3, -3.55), 0.0, 0.85, r)
	_own("cath_organ", Vector3(-3.9, 0, -2.9), 0.0, 0.82, r)
	_own("high_altar", Vector3(3.7, 0, -2.75), 0.0, 0.85, r)
	for s in [-1.0, 1.0]:
		_own("candle_stand", Vector3(3.7 + s * 1.7, 0, -2.5), 0.0, 0.75, r)
	_light_on(Vector3(3.7, 2.6, -2.2), Color("d04a38"), 5.4, 1.7, r)
	_light_on(Vector3(3.7, 1.2, -1.6), Color("ffc080"), 4.0, 0.9, r)
	_own("cath_stalls", Vector3(4.0, 0, 3.0), PI, 0.5, r)
