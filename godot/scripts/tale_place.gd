extends "res://scripts/ending_place.gd"
## The places of your own story (docs/design/systems/15-story.md): the drowned chapel, a corner of each keeper's gate, the
## landing and its boat by day and in the flood, and the small stone in the orchard. Each is a set, built when it is first
## asked for; one is seen at a time. scripts/tale.gd leads it and has the words.

const B := 0.68          # the boat's size, by the people in it
const WATER_Z := 0.0
const DECK := 0.37       # how high the landing stands over the water
const RIBS := [[-3.0, 0.1, 0.05, 1.02, 0.42], [-2.55, 0.55, 0.32, 0.86, 0.06], [-1.7, 0.93, 0.66, 0.68, -0.14], [-0.4, 1.08, 0.8, 0.58, -0.2], [1.0, 1.05, 0.78, 0.58, -0.2], [2.1, 0.92, 0.68, 0.66, -0.14],
	[2.75, 0.74, 0.54, 0.78, -0.02]]   # as dev/blender/tale.py builds it: along it, half its width at the rail and the bottom, their heights
const HULL := Vector3(-1.0, 0.0, 1.4)   # where the boat lies
## What each gate's corner is made of, who kept it, and what is found there: [model, its size, how high it lies].
const CORNERS := [
	{"walls": ["drain_wall", "drain_wall_gnawed", "drain_wall_pipe"], "floors": ["flags", "flags_gone", "dirt", "dirt_stony"], "ground": "6e573c", "sky": "8a7a5c", "low": 0.5, "who": "The Rat King", "thing": ["rope", 0.62, 0.0]},
	{"walls": ["room_wall_cell", "room_wall", "room_wall_chains"], "floors": ["flags", "flags_split", "flags_gone", "flags_grave"], "ground": "262a29", "sky": "5f7a76", "low": 0.36, "who": "The Crypt Warden", "thing": ["keys", 2.0, 0.12]},
	{"walls": ["barrow_wall", "barrow_wall_carved", "barrow_wall_fallen"], "floors": ["dirt", "dirt_stony", "flags_gone", "flags_split"], "ground": "5c4a3c", "sky": "9a7458", "low": 0.5, "who": "The Ember Knight", "thing": ["coins", 0.6, 0.0]},
	{"walls": ["cath_wall", "cath_wall_glass", "cath_wall_tomb"], "floors": ["tiles", "tiles_worn", "flags_grave", "tiles_rose"], "ground": "38322d", "sky": "7d7482", "low": 0.36, "who": "The Bishop of Teeth", "thing": ["cath_hymn_rack", 0.6, 0.0]},
	{"walls": ["orch_hedge", "orch_wall", "orch_hedge"], "floors": ["dirt", "dirt_roots", "dirt_stony", "dirt_bones"], "ground": "5a4a38", "sky": "93a08c", "low": 0.6, "who": "The Orchard Mother", "thing": []},
	{"walls": ["pal_wall", "pal_wall_kings", "pal_wall_burnt"], "floors": ["tiles", "tiles_worn", "flags_split", "tiles_rose"], "ground": "4a4340", "sky": "9a9088", "low": 0.4, "who": "The Pale Sovereign", "thing": []},
	{"walls": ["abb_wall", "abb_wall_panes", "abb_wall_ink"], "floors": ["flags", "flags_grave", "flags_split", "flags_carved"], "ground": "3a3830", "sky": "8a8570", "low": 0.36, "who": "The Hunger", "thing": []}]
## The river's hours: what the air is, the light on the water, and how much of each.
const HOURS := {
	"morning": {"back": "8a8a80", "sky": "b0aa98", "low": 0.62, "sun": "ffdcae", "bright": 5.0, "water": "4a6a66"},
	"evening": {"back": "3a2c2a", "sky": "9a7a68", "low": 0.42, "sun": "ff9a58", "bright": 3.4, "water": "3a4644"},
	"flood": {"back": "161e22", "sky": "5a7078", "low": 0.36, "sun": "7f95a8", "bright": 2.4, "water": "1c3032"},
	"grey": {"back": "54585a", "sky": "9aa2a4", "low": 0.6, "sun": "c8d0d2", "bright": 2.6, "water": "3c4e4e"}}
## Which place an act is played in; one that is not named stays where it is.
const WHERE := {"chapel": "chapel", "waiting": "chapel", "came": "chapel", "here": "corner", "dent": "corner", "book": "corner", "behind": "corner",
	"morning": "river", "evening": "river", "flood": "river", "hum": "river", "red": "river", "stone": "grave"}

var _d := {}
var _sets := {}          # place -> {root, and who stands there}
var _in := ""
var _now := {}           # the set that is seen
var _boat: Node3D
var _rock := 0.02        # how hard the river takes it
var _still := true       # and whether it does
var _oar: Node3D
var _rowing := false
var _by: Node3D          # what the lantern's light goes with
var _lost: Node3D        # her lantern, in the water


func raise(d: Dictionary) -> void:
	_rng.seed = 11
	_d = d
	_by = Node3D.new()
	add_child(_by)
	_lamp_on = _by
	_lamp.omni_range = 8.0
	_lamp.light_specular = 0.15


## Does this act need the picture to go dark first?
func cuts(what: String) -> bool:
	return WHERE.has(what) and (WHERE[what] != _in or what in ["flood", "evening", "morning"])


func _to_set(where: String) -> void:
	if not _sets.has(where):
		var root := Node3D.new()
		add_child(root)
		_sets[where] = {"root": root}
		_now = _sets[where]
		call("_build_" + where, root)
	for k in _sets:
		_sets[k].root.visible = k == where
	_in = where
	_now = _sets[where]
	_paths.clear()
	_hero = _now.you
	small = _now.get("small")
	_by.position = _hero.position


## The floor and walls of a room are made by what every gate shares; they go with their set.
func _room(root: Node3D, bays: Array, of: Dictionary) -> void:
	_bays.clear()
	for b in bays:
		_bays[b] = 0
	_what = [""]
	floors = of.floors
	walls = {"": of.walls}
	ground = Color(of.ground)
	_wall_sides = {}
	var was := get_child_count()
	_floor(_bays)
	_walls(_bays)
	for n in get_children().slice(was):
		n.reparent(root, false)


func _wall_at(b: Vector2i, i: int, at: Vector3, yaw: float, root: Node3D) -> void:
	if _what == ["open"] and b.y == -2 and yaw == 0.0 and b.x == 0:
		return
	var of: Array = walls[""]
	_bay_of_wall(of[absi(b.x + 1 + b.y * 2) % of.size()], at, yaw, root)


func _air_now(back: Color, amb: Color, low: float) -> void:
	_air.background_color = back
	_air.ambient_light_color = amb
	_air.ambient_light_energy = low


func _cam_now(at: Vector3, dist: float, tilt := PITCH) -> void:
	_look_at_spot(at, dist, tilt)
	_place_cam(1.0)


# --------------------------------------------------------------------------------------------- the places
func _build_chapel(r: Node3D) -> void:
	var bays := []
	for x in range(-2, 3):
		for z in range(-2, 2):
			bays.append(Vector2i(x, z))
	_room(r, bays, {"floors": ["flags", "flags_split", "flags_gone", "flags_grave"], "walls": ["room_wall_tracery", "room_wall_window", "room_wall_saint"], "ground": "34403c"})
	for m in _own("great_window", Vector3(0, 0.2, -4.75), 0.0, 0.62, r).find_children("*", "MeshInstance3D", true, false):
		if m.mesh.get_surface_count() > 1:   # nobody has lit anything here: the moon stands behind it
			m.set_surface_override_material(1, _look(Color("5c7a80"), 1.0, 0.0, 0.7))
	_water(Vector3(0, 0.13, 0.4), Vector2(12.4, 10.4), r, 0.74)
	for k in 6:   # the pews have floated about
		_own("bench_long", Vector3([-3.3, 3.4, -3.7, 3.1, -2.7, 4.3][k], [0.0, 0.06, 0.0, 0.02, 0.05, 0.0][k], [0.9, 0.7, -0.7, -0.9, 2.1, 2.0][k]), [0.1, -0.12, 0.05, 0.3, -0.5, 1.9][k], 0.62, r)
	for k in 6:
		_own("reeds", Vector3([-5.0, 5.1, -4.8, 4.9, -1.9, 2.3][k], 0.0, [-3.9, -3.7, 2.6, 2.7, -4.2, -4.2][k]), k, 0.5, r)
	for s in [-1.0, 1.0]:
		_own("pier_round", Vector3(s * 2.75, 0, -2.6), 0.0, 0.5, r)
	_ledger_on("book_stand", DESK + Vector3(0, 0.05, 0), 0.8, STAND_TOP, r)
	_candles(Vector3(-2.7, 0.0, -1.7), 3, r, false)
	_now["moon"] = _light_on(Vector3(0, 4.6, -4.0), COLD, 12.0, 3.2, r)
	_now["ink"] = _light_on(DESK + Vector3(0, 1.5, 0.1), Color("7de0a0"), 3.6, 0.0, r)
	_now["ink"].set_meta("key", true)
	_now["moon"].set_meta("key", true)
	if _d.id == "m5":   # you, as you were
		_now["you"] = _soul("ferryman", YOU + Vector3(0, 0.05, 0), 0.0, r)
	else:
		_now["you"] = _body(_d.hero, false, YOU + Vector3(0, 0.05, 0), 0.0, r, Color("6a5a48"))
	var lamp := _own("hand_lantern", Vector3(1.0, 0.75, 0.0), 0.7, 0.75, r)
	lamp.position.y = 0.05 + 0.62 * 0.75
	_now["lamp"] = lamp
	_light_on(Vector3(0, -0.3, 0.25), FLAME, 5.0, 1.5, lamp).set_meta("key", true)
	_now["small"] = _soul("linnet", Vector3(1.15, -0.05, -2.5), -0.1, r, false)
	_now.small.visible = false


func _build_corner(r: Node3D) -> void:
	var di: int = clampi(int(_d.id.trim_prefix("m")), 0, 6) if _d.id.begins_with("m") else 6
	var c: Dictionary = CORNERS[di]
	var bays := []
	for x in range(-3, 4):
		for z in range(-1, 2):
			bays.append(Vector2i(x, z))
	_room(r, bays, c)
	_now["c"] = c
	var key := _light_on(Vector3(-3.6, 3.0, 1.4), Color("ffc890"), 8.0, 1.5, r)
	key.set_meta("key", true)
	_light_on(Vector3(3.6, 2.8, -2.0), COLD, 8.0, 1.3, r)
	match di:
		0:
			_water(Vector3(0, 0.03, 0), Vector2(17.2, 7.4), r, 0.5)
			_own("bucket", Vector3(-2.6, 0, -2.4), 0.4, 0.6, r)
			_own("barrel_stove", Vector3(-4.0, 0, -2.2), 0.0, 0.6, r)
			_own("books_pile", Vector3(1.9, 0, -2.6), 0.5, 0.55, r)
		1:
			_own("table", Vector3(3.4, 0, -1.7), 0.1, 0.6, r)
			_own("chair", Vector3(2.0, 0, -2.0), 1.4, 0.6, r)
			_candles(Vector3(3.4, 0.62, -1.7), 3, r)
		2:
			_own("ash_heap", Vector3(1.75, 0, -0.75), 0.0, 1.1, r)
			_own("standing_stone", Vector3(3.7, 0, -1.8), 0.0, 0.62, r)
			_own("fuel_pile", Vector3(-4.2, 0, -2.0), 0.4, 0.6, r)
		3:
			_own("cath_stalls", Vector3(3.6, 0, -2.3), 0.0, 0.6, r)
			_candles(Vector3(-3.6, 0, -2.2), 5, r)
		4:
			_own("iron_tree", Vector3(3.9, 0, -2.0), 0.4, 0.62, r)
			_own("iron_tree_b", Vector3(-4.6, 0, -1.6), 2.0, 0.6, r)
			_own("thorn_creeping", Vector3(1.6, 0, -0.9), 0.0, 0.8, r)
		5:
			_own("throne", Vector3(2.3, 0, -2.0), -0.25, 0.62, r)
			_own("thr_lamp", Vector3(4.0, 0, -2.2), 0.0, 0.62, r)
			_own("thr_drift", Vector3(-3.8, 0, -2.4), 0.0, 0.7, r)
			_ledger_on("book_stand", Vector3(0.65, 0, 0.45), 0.72, STAND_TOP, r)
		6:
			_own("great_bookcase", Vector3(-4.6, 0, -2.6), 0.0, 0.62, r)
			_own("abb_seat", Vector3(4.4, 0, -2.3), -0.3, 0.66, r)
			_ledger_on("book_stand", Vector3(0.65, 0, 0.45), 0.72, STAND_TOP, r)
			_candles(Vector3(1.5, 0, 0.2), 3, r, false)
	if not c.thing.is_empty():
		_now["thing"] = _own(c.thing[0], Vector3(0.9, c.thing[2], 0.35 if di != 3 else -0.4), 0.3, c.thing[1], r)
	_now["you"] = _body(_d.hero, false, Vector3(-0.5, 0, -0.2), 0.7, r, Color("6a5a48"))
	for k in mini(3, _d.army.size()):
		var u: Dictionary = _d.army[k].unit
		_body(u, false, Vector3(-2.2 - k * 0.95, 0, -0.9 + (k % 2) * 0.8), 1.0, r, Figure.kind_color(str(u.kind), false).lerp(Figure.BONE, 0.35))
	if di != 2 and not (di == 6):   # the keeper: at peace, or not
		var boss := _body({"kind": c.who, "key": "k%d" % di, "role": "vanguard", "boss": true, "mat": ["flesh", "#8a7a6a"]}, true, Vector3(2.7, 0, -1.2) if di != 5 else Vector3(2.32, 0.02, -1.75), -0.7 if di != 5 else -0.25, r)
		boss.scale = Vector3.ONE * 1.25
		_now["boss"] = boss
	if di == 6:
		_now["small"] = _soul("linnet", Vector3(-1.25, 0, -1.55), 0.55, r, false)
		_now.small.visible = false


func _build_river(r: Node3D) -> void:
	var w := _water(Vector3(0, 0, -14.0), Vector2(90, 62.0), r, 0.95)
	_river = w.material_override.duplicate()
	w.material_override = _river
	var was := get_child_count()
	_mist = _haze()
	for n in get_children().slice(was):
		n.reparent(r, false)
	_now["deck"] = _own("landing", Vector3(-7.3, DECK, 1.35), PI / 2.0, B, r)
	for k in 5:   # the bank it starts from
		_own(["boulder_flat", "boulder_moss", "boulder_flat", "boulder", "boulder_flat"][k], Vector3([-8.6, -8.3, -8.9, -9.2, -8.0][k], -0.25, [1.6, -0.4, 3.6, -2.4, -3.6][k]), k * 1.7, [1.5, 1.0, 1.4, 1.1, 0.8][k], r)
	_own("house_stilts", Vector3(-8.6, -0.2, -4.2), 0.75, 0.62, r)
	_own("lamp_crooked", Vector3(-7.7, 0.1, 0.0), 1.2, 0.6, r)
	for k in 14:
		_own("reeds", Vector3([-6.3, -5.4, -6.9, -4.7, -7.4, 6.9, 7.6, 5.9, 8.4, -5.8, -3.9, 9.0, -6.6, 6.4][k], -0.12, [-1.9, -2.8, -2.7, -3.8, -1.4, -4.6, -5.6, -6.4, -3.4, -4.9, -6.0, -4.4, 3.2, -8.0][k]), k * 0.9, [0.8, 0.7, 0.9, 0.6, 0.8][k % 5], r)
	for k in 3:
		_own(["tree_willow", "fir_bare", "tree_bare_c"][k], Vector3([-6.8, 8.2, 10.4][k], -0.3, [-7.6, -8.4, -7.2][k]), k * 2.0, [0.75, 0.7, 0.66][k], r)
	_sun = _light_on(Vector3(3.0, 4.4, -7.5), DAWN, 26.0, 3.0, r)
	_sun.set_meta("key", true)
	_sun.light_specular = 0.12
	_moon = _light_on(Vector3(-3.0, 5.0, 5.0), COLD, 14.0, 1.0, r)
	_moon.set_meta("key", true)
	_moon.light_specular = 0.0
	_boat = Node3D.new()
	_boat.position = HULL
	_boat.rotation.y = PI / 2.0
	r.add_child(_boat)
	_dry(_own("boat", Vector3.ZERO, 0.0, B, _boat))
	_now["you"] = _soul("ferryman", Vector3(-3.9, DECK, 1.35), PI / 2.0, r)


## The boat's floor lies lower than the river: a lid on its rail that is not seen, and that the water is not drawn behind.
## Under its boards, which leave gaps, a dark bottom.
func _dry(boat: Node3D) -> void:
	var sh := Shader.new()
	sh.code = "shader_type spatial;\nrender_mode unshaded, cull_disabled, shadows_disabled, depth_draw_always;\nvoid fragment() { ALBEDO = vec3(0.0); ALPHA = 0.0; }"
	var lid := ShaderMaterial.new()
	lid.shader = sh
	lid.render_priority = -1   # after what is solid, before the water
	var tar: StandardMaterial3D = _look(Color("0c0907"), 1.0).duplicate()
	tar.cull_mode = BaseMaterial3D.CULL_FRONT   # seen from above only: gone when the boat is over
	for k in 2:
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
		for q in RIBS:
			for x in [-1.0, 1.0]:
				st.set_normal(Vector3.UP)
				st.add_vertex(Vector3(x * q[1 + k], q[3 + k] if q[3 + k] > -0.1 else -0.17, -q[0]))   # -0.17: inside the boards
		var n := MeshInstance3D.new()
		n.mesh = st.commit()
		n.material_override = lid if k == 0 else tar
		n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		boat.add_child(n)


## The boat is boarded: you at the oar, her in the bow, and whoever pays.
func _board(who: Array) -> void:
	for k in _boat.get_children().slice(1):
		k.queue_free()
	var you: Node3D = _now.you
	you.visible = false
	var me := _soul("ferryman", Vector3(0.05, -0.08, -0.95), 0.0, _boat)
	me.hold("row", 0.0)
	_oar = Node3D.new()
	_oar.position = Vector3(-0.72, 0.5, -0.62)
	_boat.add_child(_oar)
	_own("oar", Vector3.ZERO, 0.0, B, _oar)
	_oar.rotation = Vector3(0, 0, -0.95)
	_rowing = true
	small = _soul("linnet", Vector3(-0.12, 0.02, 1.4), -0.55, _boat)
	small.hold("hold", 0.0)
	small.take_lamp(2.2, 6.0)
	var at := [Vector3(-0.32, -0.15, -0.3), Vector3(0.34, -0.15, 0.2), Vector3(0.36, -0.15, 0.95)]   # nobody right behind another: you see them from the side
	for k in who.size():
		var m := _soul(who[k][0], at[k], who[k][2], _boat, true, who[k][1])
		_hold(m, "sit")


func _build_grave(r: Node3D) -> void:
	var bays := []
	for x in range(-4, 5):
		for z in range(-1, 2):
			bays.append(Vector2i(x, z))
	_room(r, bays, CORNERS[4])
	for k in 5:
		_own(["iron_tree", "iron_tree_b", "iron_tree_split", "iron_tree", "iron_tree_b"][k], Vector3([-5.0, -3.1, 3.4, 5.3, 1.3][k], 0, [-1.7, -2.6, -2.5, -1.2, -3.2][k]), k * 1.3, [0.66, 0.6, 0.62, 0.7, 0.5][k], r)
	_own("small_stone", Vector3(0, 0, -0.35), 0.0, 0.62, r)
	for k in 5:
		_own(["thorn_creeping", "thorn", "grass_bent", "thorn_creeping", "grass_dry"][k], Vector3([-1.15, 1.1, 0.75, 1.5, -0.7][k], 0, [-0.8, -0.9, -0.1, 0.1, 0.1][k]), k * 1.9, [0.55, 0.45, 0.6, 0.5, 0.6][k], r)
	_light_on(Vector3(2.2, 3.4, -2.6), COLD, 9.0, 2.0, r).set_meta("key", true)
	_now["you"] = _body(_d.hero, false, Vector3(-0.95, 0, 0.75), 2.4, r, Color("6a5a48"))


# --------------------------------------------------------------------------------------------- what happens there
func _hour(which: String) -> void:
	var h: Dictionary = HOURS[which]
	_air_now(Color(h.back), Color(h.sky), h.low)
	_mist.albedo_color = Color(h.back)
	_river.albedo_color = Color(Color(h.water), 0.95)
	_sun.light_color = Color(h.sun)
	_sun.light_energy = h.bright
	_moon.light_energy = {"evening": 0.5, "flood": 2.6}.get(which, 1.0)
	_lamp_to = 0.0
	_lamp.light_energy = 0.0


func act(what: String) -> void:
	if WHERE.has(what):
		_to_set(WHERE[what])
	match what:
		"chapel", "waiting", "came":
			_air_now(Color("050909"), Color("6c8480"), 0.34)
			Sound.set_ambience({"drips": 0.8, "wind": 0.2})
			_lamp_to = 0.9
			_cam_now(Vector3(0, 1.0, -1.2), 13.5, -17.0)
			_look_at_spot(Vector3(0, 1.0, -1.0), 11.5, -17.0)
			if what == "waiting":   # this time nobody takes the trouble to hide her
				small.visible = true
				small.take_lamp(1.8)
				small.hold("hold", 0.0)
			elif what == "came":
				_hero.position = Vector3(-2.2, 0.0, 3.6)
				_send(_hero, [Vector3(-1.2, 0, 1.2), Vector3(-1.1, 0, -0.5), YOU], 1.6, DESK + Vector3(0, 0, 2))
				Sound.play("roots")
		"sign":
			_look_at_spot(Vector3(0, 1.15, -0.2), 7.6, -20.0)
			_hero.gesture("work")
			_later(0.5, func(): Sound.play("carve"))
			_to_light(_now.ink, 2.6, 2.4)
		"rise":
			_look_at_spot(Vector3(0.35, 0.95, -1.5), 8.4, -13.0)
			_to_light(_now.ink, 1.0, 3.0)
			_later(0.9, _surface)
		"turn":
			_look_at_spot(Vector3(0.6, 0.85, -1.6), 6.6, -13.0)
			_send(_hero, [Vector3(0.1, 0, -1.05)], 0.8, small.position)
			_later(1.4, func(): Sound.play("heart"))
			_to_light(_now.ink, 0.0, 4.0)
		"here":
			_corner_light()
			_cam_now(Vector3(0.4, 0.95, -0.4), 12.5)
			_look_at_spot(Vector3(0.7, 0.95, -0.5), 11.0)
			_stage_keeper()
		"thing":
			if _in == "river":   # the red book
				_look_at_spot(Vector3(-3.0, 1.2, 1.3), 6.2, -20.0)
			else:
				_look_at_spot(Vector3(0.5, 0.55, 0.0), 6.8)
				_send(_hero, [Vector3(0.1, 0, -0.1)], 1.0, Vector3(0.9, 0, 0.3), func(): _hold(_hero, "kneel"))
		"morning":
			_hour("morning")
			Sound.set_ambience({"wind": 0.25})
			_board([])
			_rowing = false
			for n in _boat.get_children():   # you are on the landing, she is still a long way off
				if n is TaleBody and n.who == "ferryman":
					n.queue_free()
			_now.you.visible = true
			_now.you.hold("row", 0.0)
			small.hold("sit_hold", 0.0)
			small.position = Vector3(0, -0.02, 0.98)
			small.ground = -0.02
			small.rotation.y = PI
			_oar.rotation = Vector3(1.35, 0, 0.15)
			_oar.position = Vector3(0.2, 0.4, -0.3)
			_boat.rotation.y = -PI / 2.0
			_boat.position = Vector3(6.4, 0, 1.3)
			_boat.create_tween().tween_property(_boat, "position:x", -0.9, 9.0 / rush).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
			_cam_now(Vector3(-1.0, 1.4, 0.4), 15.5, -12.0)
			_look_at_spot(Vector3(-1.8, 1.0, 0.6), 13.0, -13.0)
		"bow":
			small.create_tween().tween_property(small, "rotation:y", 1.1, 0.8 / rush)
			small.hold("sit_high", 1.2)
			_look_at_spot(Vector3(-1.5, 0.75, 1.2), 7.0, -13.0)
		"evening", "hum":
			_hour("evening" if what == "evening" else "flood")
			Sound.set_ambience({"wind": 0.3} if what == "evening" else {"wind": 0.6, "rain": 0.5})
			_board([["cutpurse_", "head_flat_cap", -0.3], ["acolyte_", "head_cornette", 0.2], ["cutpurse_", "head_kettle", -2.6]] if what == "evening" else [["rival", "", 0.2]])
			_boat.rotation.y = PI / 2.0
			_boat.position = HULL + Vector3(-1.6, 0, 0)
			_rock = 0.03 if what == "evening" else 0.1
			_boat.create_tween().tween_property(_boat, "position:x", HULL.x + 1.8, 24.0 / rush)
			_cam_now(HULL + Vector3(-0.2, 1.2, 0), 13.5, -12.0)
			_look_at_spot(HULL + Vector3(0.6, 0.9, 0), 11.0 if what == "evening" else 9.0, -13.0)
			if what == "hum":
				_now.deck.visible = false
				_rain()
				Sound.play("choir")
		"higher":
			small.hold("high", 0.9)
			small.reach_out(0.72, 0.9)
			create_tween().tween_property(small.lamp_light, "light_energy", 3.4, 1.6)
			_look_at_spot(HULL + Vector3(1.5, 0.95, 0.1), 6.8, -10.0)
		"dent":
			_corner_light()
			_hero.position = Vector3(-0.35, 0, -0.45)
			_hero.rotation.y = 0.9
			_hold(_hero, "kneel")
			if _now.has("thing"):
				_now.thing.visible = false
			var l := _own("hand_lantern", Vector3(0.45, 0.62, 0.25), 2.5, 0.95, _now.root)
			_light_on(Vector3(0, -0.42, 0.1), FLAME, 3.0, 1.0, l)
			_cam_now(Vector3(0.2, 0.55, 0.0), 5.4)
			_look_at_spot(Vector3(0.3, 0.42, 0.1), 3.6, -14.0)
		"flood":
			_hour("flood")
			Sound.set_ambience({"wind": 0.75, "rain": 0.7})
			_rain()
			_rock = 0.09
			_board([])
			_rowing = false
			for n in _boat.get_children():
				if n is TaleBody:
					n.queue_free()
			_oar.rotation = Vector3(1.35, 0, 0.15)
			_oar.position = Vector3(0.2, 0.4, -0.3)
			_boat.rotation.y = PI / 2.0
			_boat.position = Vector3(-1.0, 0, 1.2)
			_now.deck.position.y = 0.06   # only the posts stand out of it
			_now.you.visible = true
			_now.you.position = Vector3(-4.85, 0.06, 1.2)
			_now.you.ground = 0.06
			_now.you.rotation.y = -PI / 2.0
			_now.you.take_lamp(0.0)
			_now.you.drop_lamp()
			_now["rival"] = _soul("rival", Vector3(-7.8, 0.06, 1.3), PI / 2.0, _now.root)
			_send(_now.rival, [Vector3(-6.0, 0.06, 1.3)], 0.7)
			small = _soul("linnet", Vector3(-4.2, 0.06, 0.7), -PI / 2.0, _now.root)
			var l := _own("hand_lantern", Vector3(-4.3, 0.49, 1.85), 0.0, 0.66, _now.root)
			_light_on(Vector3(0, -0.4, 0.2), FLAME, 6.0, 2.4, l).set_meta("key", true)
			_now["lamp"] = l
			_cam_now(Vector3(-4.2, 1.4, 0.6), 13.0, -12.0)
			_look_at_spot(Vector3(-4.3, 1.1, 0.8), 10.0, -13.0)
		"lamp_up":
			_look_at_spot(Vector3(-4.6, 0.95, 1.0), 6.6, -12.0)
			_send(small, [Vector3(-4.15, 0.06, 1.5)], 0.9, Vector3(-4.6, 0, 9), func():
				_now.lamp.visible = false
				small.take_lamp(2.8, 6.5)
				small.hold("high", 0.8)
				Sound.play("click"))
		"over":
			_capsize()
		"nobody":
			_look_at_spot(HULL + Vector3(3.0, 0.2, 0.6), 7.5, -24.0)
			if is_instance_valid(_lost):
				var light: OmniLight3D = _lost.get_meta("light")
				_to_light(light, 0.0, 3.0)
				_lost.create_tween().tween_property(_lost, "position:y", -1.2, 3.5 / rush)
			_later(3.0, func(): Sound.play("heart"))
		"book":
			_corner_light()
			_hero.position = Vector3(-0.2, 0, 0.1)
			_hero.rotation.y = 0.25
			var ink := _light_on(Vector3(-0.55, 0.7, 0.9), Color("7de0a0"), 2.6, 0.0, _now.root)
			ink.set_meta("key", true)
			_to_light(ink, 2.4, 1.6)
			Sound.play("reads")
			_lamp_to = 1.2
			_cam_now(Vector3(-0.2, 0.9, 0.0), 6.4)
			_look_at_spot(Vector3(-0.2, 0.85, 0.0), 5.0, -12.0)
		"stone", "away", "wet":
			if what == "stone":
				_air_now(Color("0a0d0a"), Color(CORNERS[4].sky), 0.5)
				Sound.set_ambience({"wind": 0.5})
				_lamp_to = 2.4
				_cam_now(Vector3(-0.2, 0.7, -0.1), 6.4, -16.0)
				_look_at_spot(Vector3(-0.1, 0.45, -0.2), 4.6, -13.0)
			elif what == "away":
				_look_at_spot(Vector3(0, 1.1, -0.5), 12.5)
				Sound.play("reads")
				_lamp_to = 1.2
			else:
				_look_at_spot(Vector3(-0.5, 0.6, 0.1), 5.6, -14.0)
				_lamp_to = 2.6
				_hold(_hero, "kneel")
		"behind":
			small.visible = true
			small.hold("wait", 0.0)
			_send(small, [Vector3(-1.1, 0, -0.95)], 0.5, Vector3(2, 0, 2))
			_look_at_spot(Vector3(-0.6, 0.85, -0.5), 7.4, -15.0)
			_lamp_to = 2.8
			Sound.play("choir")
		"speaks":
			_send(_hero, [Vector3(-0.35, 0, -0.3)], 0.6, small.position)
			small.take_lamp(2.6, 5.5)
			small.hold("high", 1.0)
			_look_at_spot(Vector3(-0.75, 0.8, -0.6), 5.4, -11.0)
		"page":
			_look_at_spot(Vector3(0.35, 0.95, 0.0), 6.4, -20.0)
			_send(_hero, [Vector3(0.65, 0, -0.45)], 1.0, Vector3(0.65, 0, 3))
			_send(small, [Vector3(-0.1, 0, -0.55), Vector3(-0.25, 0, -0.2)], 0.8, Vector3(0.7, 0, 3))
			small.hold("high")
		"red":
			_hour("grey")
			Sound.set_ambience({"wind": 0.35})
			_rock = 0.02
			_boat.position = HULL + Vector3(0.3, 0, 0)
			_now.you.visible = false
			_now["you"] = _body(_d.hero, false, Vector3(-4.95, DECK, 0.8), 0.35, _now.root, Color("6a5a48"))
			_hero = _now.you
			_now["pages"] = _ledger_on("barrel", Vector3(-4.3, DECK, 1.25), 0.72, 0.9135, _now.root, PI + 0.3)
			var red := _light_on(Vector3(-4.3, DECK + 1.3, 1.5), Color("ff5a40"), 2.4, 1.5, _now.root)
			red.set_meta("key", true)
			_cam_now(Vector3(-2.4, 1.4, 0.4), 13.0, -13.0)
			_look_at_spot(Vector3(-3.7, 1.2, 0.6), 9.5, -14.0)
		"owed":
			_look_at_spot(Vector3(-4.3, 1.15, 1.2), 4.8, -24.0)
			_hero.gesture("work")
		"pen":
			_look_at_spot(Vector3(-2.2, 1.2, 0.0), 11.5, -12.0)
			_send(_hero, [Vector3(-4.95, DECK, 0.7)], 0.7, Vector3(6, 0, -3))
		"both":
			_look_at_spot(Vector3(-2.7, 1.1, 0.6), 9.0, -12.0)
			var o := _soul("rival", Vector3(-7.0, DECK, 1.6), PI / 2.0, _now.root)
			_send(o, [Vector3(-5.9, DECK, 1.45)], 1.0, Vector3(6, 0, -3))
			_send(_hero, [Vector3(-4.95, DECK, 0.7)], 0.7, Vector3(6, 0, -3))


func _corner_light() -> void:
	var c: Dictionary = _now.c
	_air_now(Color("040606"), Color(c.sky), c.low)
	Sound.set_ambience({"drips": 0.4, "wind": 0.25})
	_lamp_to = 2.6
	_lamp.light_energy = 2.0


## The keeper, as you left him.
func _stage_keeper() -> void:
	if not _now.has("boss"):
		return
	var m: Node3D = _now.boss
	if _d.how == "won":
		if _d.id == "m5":
			_hold(m, "sit")
	else:
		m.position = Vector3(2.9, 0, -0.9)
		m.collapse()


## She stands up out of the water.
func _surface() -> void:
	small.visible = true
	small.hold("wait", 0.0)
	small._float = -1.2
	small.create_tween().tween_property(small, "_float", 0.0, 3.4 / rush).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	Sound.play("sleeper")
	var l := _light_on(small.position + Vector3(0.3, 1.9, 1.2), COLD, 3.4, 0.0, _now.root)
	l.set_meta("key", true)
	_to_light(l, 1.0, 3.0)


## The river takes the boat. What is left on it: you, the passenger, and a light going down.
func _capsize() -> void:
	Sound.play("thunder")
	_rowing = false
	_look_at_spot(HULL + Vector3(0.9, 0.6, 0.3), 9.5, -17.0)
	_still = false
	var tw := _boat.create_tween()
	tw.tween_property(_boat, "rotation:z", 2.75, 1.3 / rush).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.parallel().tween_property(_boat, "position:y", 0.1, 1.3 / rush)
	tw.tween_callback(func():
		for n in _boat.get_children().slice(1):
			n.queue_free()
		var at := _boat.position
		var me := _soul("ferryman", Vector3(at.x + 0.35, -0.72, at.z + 0.95), 0.35, _now.root)
		me.hold("point", 0.0)   # one hand on a collar, one out over the water
		var other := _soul("rival", Vector3(at.x - 0.4, -0.8, at.z + 0.9), 0.5, _now.root)
		other.hold("lean", 0.0)
		_now["bobs"] = [me, other]
		var pale := _light_on(Vector3(at.x + 0.6, 2.4, at.z + 3.4), COLD, 9.0, 4.0, _now.root)
		pale.light_specular = 0.0
		pale.set_meta("key", true)
		_lost = _own("hand_lantern", Vector3(at.x + 1.7, 0.25, at.z + 0.6), 0.0, 0.66, _now.root)
		_lost.rotation.z = 0.7
		var l := _light_on(Vector3(0, -0.2, 0.2), FLAME, 5.0, 3.0, _lost)
		l.set_meta("key", true)
		_lost.set_meta("light", l)
		_lost.create_tween().tween_property(_lost, "position", Vector3(at.x + 3.4, 0.05, at.z + 0.3), 7.0 / rush))


func _rain() -> void:
	if _now.has("rain"):
		return
	var p := CPUParticles3D.new()
	p.amount = 420
	p.lifetime = 0.9
	p.preprocess = 1.0
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(11, 0.5, 6)
	p.position = Vector3(-1, 8.5, 1)
	p.direction = Vector3(0.22, -1, 0)
	p.spread = 2.0
	p.gravity = Vector3.ZERO
	p.initial_velocity_min = 9.0
	p.initial_velocity_max = 11.5
	var q := QuadMesh.new()
	q.size = Vector2(0.016, 0.42)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	m.albedo_color = Color(0.62, 0.7, 0.8, 0.35)
	q.material = m
	p.mesh = q
	_now.root.add_child(p)
	_now["rain"] = p


## Who stands above or below the floor or the landing (part of --smoke --tale); those in the boat or the water are left out.
func off_floor() -> String:
	var top: float = _now.deck.position.y if _in == "river" else 0.0
	for m in _now.root.get_children():
		if m is Model and m.visible and not _now.get("bobs", []).has(m) and m._float >= 0.0 and absf(m.position.y - top) > 0.1:
			return "somebody stands at %.2f, the floor is at %.2f" % [m.position.y, top]
	return ""


func _process(dt: float) -> void:
	super._process(dt)
	if _hero == null:
		return
	_by.position = _hero.position
	if _in != "river" or _boat == null:
		return
	if _still:
		_boat.position.y = _rock * 0.8 * sin(_t * 1.1)
		_boat.rotation.z = _rock * sin(_t * 1.3 + 0.5)
		_boat.rotation.x = _rock * 0.6 * sin(_t * 0.9)
	for m in _now.get("bobs", []):
		m.ground += 0.05 * cos(_t * 1.6) * dt
	if _rowing and is_instance_valid(_oar):
		var k := _t * TAU / 2.6
		_oar.rotation = Vector3(0.38 * cos(k), 0, -0.95 + 0.16 * sin(k))
