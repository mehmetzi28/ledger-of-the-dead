extends RefCounted
## R112: what a place of the town or the valley shows of its state, built with the land (world.gd) and still until that
## state changes: a building's level in the ground it stands on and the tools of its trade, fire and scaffolding where a
## siege burnt it, boards over one whose upkeep is unpaid, the siege works, the bodies waiting, and in the valley the
## villages' temper, the gates you broke, today's curse, open and dug-over graves. `w` is always the world node.

const KayKit = preload("res://scripts/kaykit.gd")
const STONE := Color("564f44")
const WOOD := Color("4a3826")
const DARK_WOOD := Color("33271b")
const IRON := Color("26262a")
const BONE := Color("b9ae94")
const FLAME := Color("ff7a20")
const GOLD := Color("7c6230")
const YOURS := Color("7dff9a")   # the green of your dead: a banner, a ward

## The tools of each trade, set out as the building grows: [prop, height, x, z] in the order they come (one from the
## start, one more a level). x and z are along the building's face and out from it. "q:" names a Quaternius piece.
const TRADE := {
	"forge": [["q:Anvil", 0.2, 0.25, 0.2], ["q:WeaponStand", 0.4, -0.45, 0.05], ["q:Barrel", 0.24, 0.62, 0.0], ["q:Crate_Metal", 0.22, -0.7, 0.2], ["q:Chain_Coil", 0.035, 0.5, 0.35]],
	"war": [["q:Dummy", 0.5, 0.35, 0.3], ["q:WeaponStand", 0.4, -0.4, 0.1], ["q:Dummy", 0.5, 0.7, 0.1], ["q:Banner_1", 0.7, -0.65, 0.2], ["q:Peg_Rack", 0.35, 0.0, 0.1]],
	"library": [["q:BookStand", 0.34, 0.3, 0.2], ["q:Book_Stack_1", 0.14, -0.3, 0.2], ["q:Bookcase_2", 0.45, -0.55, 0.0], ["q:Book_Stack_2", 0.16, 0.55, 0.1], ["q:CandleStick_Stand", 0.42, 0.0, 0.3]],
	"apoth": [["q:Cauldron", 0.26, 0.3, 0.25], ["q:Pot_1", 0.18, -0.3, 0.2], ["q:Shelf_Small_Bottles", 0.24, -0.5, 0.05], ["q:Vase_2", 0.22, 0.58, 0.1], ["q:Barrel_Holder", 0.3, -0.72, 0.2]],
	"embalm": [["q:Bucket_Wooden_1", 0.16, 0.35, 0.2], ["q:Barrel", 0.24, -0.45, 0.05], ["q:Table_Large", 0.2, 0.0, 0.45], ["q:Pot_1", 0.18, 0.6, 0.1], ["q:Barrel", 0.24, -0.7, 0.1]],
	"workshop": [["q:Workbench", 0.26, 0.3, 0.25], ["q:Crate_Wooden", 0.22, -0.4, 0.1], ["ribcage", 0.22, 0.65, 0.05], ["q:Crate_Wooden", 0.26, -0.68, 0.15], ["q:Rope_1", 0.08, 0.0, 0.35]],
	"temple": [["q:CandleStick_Stand", 0.42, 0.35, 0.2], ["q:CandleStick_Stand", 0.42, -0.35, 0.2], ["q:Bench", 0.14, 0.0, 0.5], ["q:Vase_2", 0.22, 0.6, 0.1], ["q:Vase_2", 0.22, -0.6, 0.1]],
	"altar": [["skull_candle", 0.18, 0.62, 0.25], ["skull_candle", 0.18, -0.62, 0.25], ["candle_triple", 0.2, 0.75, 0.0], ["candle_triple", 0.2, -0.75, 0.0], ["ribcage", 0.2, 0.0, 0.7]],
	"crypt": [["coffin", 0.16, 0.5, 0.2], ["candle_triple", 0.18, -0.35, 0.2], ["coffin", 0.16, 0.75, 0.05], ["skull_candle", 0.18, -0.55, 0.1], ["coffin_decorated", 0.2, -0.8, 0.2]],
	"ossuary": [["skull", 0.12, 0.35, 0.25], ["ribcage", 0.2, -0.4, 0.15], ["skull_candle", 0.18, 0.6, 0.1], ["bone_A", 0.05, 0.1, 0.35], ["skull", 0.14, -0.65, 0.2]],
	"yard": [["bone_B", 0.05, 0.4, 0.3], ["skull", 0.12, -0.3, 0.3], ["ribcage", 0.22, 0.6, 0.1], ["kn/shovel-dirt", 0.3, -0.6, 0.1], ["skull", 0.13, 0.1, 0.4]],
	"bell": [["q:Rope_1", 0.08, 0.35, 0.2], ["q:Bench", 0.14, -0.35, 0.2], ["q:Crate_Wooden", 0.2, 0.55, 0.05], ["q:Lantern_Wall", 0.18, 0.0, 0.05], ["q:Barrel", 0.22, -0.6, 0.05]],
}


static func piece(w, parent: Node3D, k: String, at: Vector3, yaw: float, h: float) -> Node3D:
	return w._q_h(parent, k.substr(2), at, yaw, h) if k.begins_with("q:") else w._kit_h(parent, k, at, yaw, h)


## A point before a building: x along its face, z out from it (its face looks down the screen).
static func front(x: float, z: float) -> Vector3:
	return Vector3(x + z, 0, z - x) * 0.7071


# ---------------------------------------------------------------- the town
## The level in the building's own ground: bare earth, then cobbles, then a slab, steps and corner posts, and at the
## top two burning bowls and gold on the stone. Then the tools of its trade.
static func level(w, p: Node3D, k: String, lv: int, lit: bool) -> void:
	if lv >= 2:
		w._box(p, Vector3(1.24, 0.05, 1.24), Vector3(0, 0.025, 0), STONE.darkened(0.25), Vector3(0, 45, 0))
	if lv >= 3:
		w._box(p, Vector3(1.1, 0.05, 1.1), Vector3(0, 0.06, 0), STONE, Vector3(0, 45, 0))
	if lv >= 4:
		for s in [-1.0, 1.0]:
			var at := front(0.78 * s, 0.42)
			if w._kit_h(p, "kn/pillar-obelisk", at, 0.0, 0.46) == null:
				w._box(p, Vector3(0.1, 0.46, 0.1), at + Vector3(0, 0.23, 0), STONE)
	if lv >= 5:
		for s in [-1.0, 1.0]:
			bowl(w, p, front(0.5 * s, 0.72), lit)
		w._box(p, Vector3(1.28, 0.02, 1.28), Vector3(0, 0.055, 0), GOLD, Vector3(0, 45, 0))
	var kit: Array = TRADE.get(k, [])
	for i in mini(lv, kit.size()):
		var t: Array = kit[i]
		piece(w, p, t[0], front(t[2], 0.62 + t[3] * 0.6), PI / 4.0 + 0.3 * (i % 3 - 1), t[1])


static func bowl(w, p: Node3D, at: Vector3, lit := true) -> void:
	w._cyl(p, 0.03, 0.05, 0.22, at + Vector3(0, 0.11, 0), IRON, 6)
	w._cyl(p, 0.09, 0.05, 0.07, at + Vector3(0, 0.25, 0), IRON, 8)
	if lit:
		fire(w, p, at + Vector3(0, 0.27, 0), 0.2)


## A flame that licks and leans (world._flick moves it): three tongues in one mesh, a hotter one in the middle.
static var _flames := {}   # colour -> its mesh, one unit tall

static func fire(w, p: Node3D, at: Vector3, h: float, c := FLAME) -> Node3D:
	if not _flames.has(c):
		var am := ArrayMesh.new()
		for part in 2:
			var st := SurfaceTool.new()
			st.begin(Mesh.PRIMITIVE_TRIANGLES)
			for i: int in ([0] if part == 0 else [1, 2, 3]):
				var cone := CylinderMesh.new()
				cone.top_radius = 0.0
				cone.bottom_radius = 0.24 if i == 0 else 0.26
				cone.height = 1.0 if i == 0 else 0.62
				cone.radial_segments = 6
				cone.rings = 1
				var a: float = TAU * float(i) / 3.0
				var off := Vector3.ZERO if i == 0 else Vector3(cos(a) * 0.17, 0, sin(a) * 0.17)
				st.append_from(cone, 0, Transform3D(Basis(), off + Vector3(0, cone.height / 2.0, 0)))
			st.commit(am)
			am.surface_set_material(part, w._mat("fl%d" % part, c.lightened(0.35) if part == 0 else c, 0.9 if part == 0 else 0.6, true))
		_flames[c] = am
	var n := MeshInstance3D.new()
	n.mesh = _flames[c]
	n.position = at
	n.set_meta("h", h)
	n.scale = Vector3.ONE * h
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	p.add_child(n)
	w._flick.append(n)
	return n


## Burnt by a siege and not repaired: it leans, fire still in it, black smoke, its stones on the ground and the
## scaffold your dead have put up.
static func ruin(w, p: Node3D, body: Array, top: float) -> void:
	for n in body:   # the building itself sinks on one corner
		if n is Node3D and not (n is Light3D):
			n.rotation.z += 0.09
			n.position.y -= 0.05
	fire(w, p, front(-0.25, 0.42) + Vector3(0, 0.02, 0), 0.34)
	fire(w, p, front(0.3, 0.3) + Vector3(0, top * 0.45, 0), 0.26)
	fire(w, p, Vector3(0.05, top * 0.72, 0.05), 0.3)
	w._smoke(p, Vector3(0, top * 0.8, 0), Color(0.09, 0.08, 0.075, 1.0), 16)
	w._light(p, FLAME, front(0, 0.6) + Vector3(0, 0.5, 0), 1.3, 2.4)
	piece(w, p, "rubble_large", front(-0.62, 0.35), 0.8, 0.24)
	piece(w, p, "rubble_half", front(0.6, 0.55), 2.1, 0.18)
	for i in 3:   # charred beams
		w._box(p, Vector3(0.05, 0.05, 0.62), front(-0.1 + 0.25 * i, 0.72) + Vector3(0, 0.05 + 0.03 * i, 0), Color("17120e"), Vector3(6 * (i - 1), 30 + 50 * i, 4))
	var side := Node3D.new()   # the scaffold against its right flank
	side.position = front(0.72, 0.05)
	side.rotation.y = PI / 4.0
	p.add_child(side)
	var h := maxf(0.7, top * 0.75)
	for x in [-0.22, 0.22]:
		for z in [-0.16, 0.16]:
			w._box(side, Vector3(0.035, h, 0.035), Vector3(x, h / 2.0, z), WOOD)
	for y in [0.45, 0.95]:
		w._box(side, Vector3(0.52, 0.03, 0.4), Vector3(0, h * y, 0), WOOD.lightened(0.08))
	w._box(side, Vector3(0.03, h * 1.05, 0.03), Vector3(0, h * 0.5, 0.17), DARK_WOOD, Vector3(0, 0, 34))


## Its upkeep unpaid: no light, planks nailed over the door, dust and a dropped chain.
static func shut(w, p: Node3D) -> void:
	var at := front(0, 0.6) + Vector3(0, 0.3, 0)
	for a in [38.0, -38.0]:
		w._box(p, Vector3(0.62, 0.08, 0.03), at, WOOD, Vector3(0, 45, a))
	w._box(p, Vector3(0.5, 0.08, 0.03), at + Vector3(0, 0.2, 0), WOOD.darkened(0.2), Vector3(0, 45, 4))
	piece(w, p, "q:Chain_Coil", front(0.3, 0.75), 0.4, 0.03)


## The country the walls stand in: earth that fades into the night, the roads that leave by the gates, bare trees.
static func outskirts(w) -> void:
	var soft := GradientTexture2D.new()
	soft.fill = GradientTexture2D.FILL_RADIAL
	soft.fill_from = Vector2(0.5, 0.5)
	soft.fill_to = Vector2(1.0, 0.5)
	soft.width = 128
	soft.height = 128
	var g := Gradient.new()
	g.set_color(0, Color(1, 1, 1, 1))
	g.add_point(0.62, Color(1, 1, 1, 0.92))
	g.set_color(g.get_point_count() - 1, Color(1, 1, 1, 0))
	soft.gradient = g
	var m := StandardMaterial3D.new()
	m.albedo_color = Color("1f1b15")
	m.albedo_texture = soft
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.roughness = 1.0
	var pl := PlaneMesh.new()
	pl.size = Vector2(24, 27)
	var mi: MeshInstance3D = w._mesh(w._root, pl, Vector3(0, -0.04, 0), m)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for s in [-1.0, 1.0]:
		for i in 5:   # each road leaves by its gate and is lost in the dark
			w._box(w._root, Vector3(0.4 - 0.04 * i, 0.02, 0.62), Vector3(0.05 * (i % 2), -0.02, s * (7.65 + 0.62 * i)), Color("4d4233").darkened(0.12 * i))
	var r := RandomNumberGenerator.new()
	r.seed = 1121
	for i in 26:
		var a := r.randf() * TAU
		var at := Vector3(cos(a) * r.randf_range(7.4, 9.4), -0.03, sin(a) * r.randf_range(8.7, 10.4))
		if absf(at.x) < 1.2:
			continue
		if i % 3 == 0:
			w._kit_h(w._root, ["Tree_Bare_1_A_Color1", "Tree_Bare_2_A_Color1"][i % 2], at, r.randf() * TAU, r.randf_range(0.8, 1.3))
		else:
			w._kit_h(w._root, ["kn/rocks", "kn/trunk", "kn/gravestone-broken"][i % 3], at, r.randf() * TAU, r.randf_range(0.12, 0.22))


## Where the living come from: [the middle of their camp, the way out from the wall, along it].
static func side_of(road: String) -> Array:
	match road:
		"north": return [Vector3(0, 0, -7.15), Vector3(0, 0, -1), Vector3(1, 0, 0)]
		"river": return [Vector3(5.72, 0, 0.6), Vector3(1, 0, 0), Vector3(0, 0, 1)]
	return [Vector3(0, 0, 7.15), Vector3(0, 0, 1), Vector3(1, 0, 0)]


## The siege works you paid for, set up on the side the next siege comes by (the grave road until one is known).
static func works(w, land: Dictionary) -> void:
	var own: Array = land.get("works", [])
	if own.is_empty():
		return
	var sd := side_of(str((land.get("siege", {}) as Dictionary).get("road", "")))
	var o: Vector3 = sd[0]
	var out: Vector3 = sd[1]
	var al: Vector3 = sd[2]
	var yaw := atan2(out.x, out.z)
	var root: Node3D = w._root
	if "palisade" in own:
		for i in 22:   # sharpened bones, a way left open for the road
			var t := (i - 10.5) * 0.24
			if absf(t) < 0.4:
				continue
			var at := o + out * (0.55 + 0.05 * (i % 2)) + al * t
			w._cyl(root, 0.0, 0.045, 0.62 + 0.1 * (i % 3), at + Vector3(0, 0.3, 0), BONE.darkened(0.12 * (i % 3)), 5).rotation = al * (0.12 * (i % 3 - 1)) + Vector3(out.z, 0, -out.x) * 0.3
			if i % 5 == 0:
				w._kit_h(root, "skull", at + Vector3(0, 0.6, 0), yaw, 0.12)
	if "caltrops" in own:
		var r := RandomNumberGenerator.new()
		r.seed = 77
		for i in 46:
			var at := o + out * r.randf_range(1.0, 1.75) + al * r.randf_range(-1.9, 1.9)
			w._cyl(root, 0.0, 0.022, 0.1, at + Vector3(0, 0.03, 0), Color("6a6660"), 4).rotation = Vector3(r.randf_range(-0.9, 0.9), 0, r.randf_range(-0.9, 0.9))
	if "oil" in own:
		var at := o - out * 0.55 + al * 0.85
		piece(w, root, "q:Cauldron", at + Vector3(0, 0.1, 0), yaw, 0.34)
		fire(w, root, at, 0.18)
		w._light(root, FLAME, at + Vector3(0, 0.5, 0), 0.7, 1.8)
	if "catapult" in own:
		var c := Node3D.new()
		c.position = o - out * 0.95 - al * 1.05
		c.rotation.y = yaw
		root.add_child(c)
		for x in [-0.17, 0.17]:
			w._box(c, Vector3(0.06, 0.07, 0.75), Vector3(x, 0.1, 0), WOOD)
			w._box(c, Vector3(0.05, 0.42, 0.05), Vector3(x, 0.3, 0.05), WOOD)
			for z in [-0.28, 0.28]:
				w._cyl(c, 0.1, 0.1, 0.04, Vector3(x * 1.35, 0.1, z), DARK_WOOD, 10).rotation_degrees.z = 90
		w._box(c, Vector3(0.42, 0.05, 0.05), Vector3(0, 0.5, 0.05), WOOD)
		w._box(c, Vector3(0.05, 0.05, 0.8), Vector3(0, 0.34, -0.18), WOOD.lightened(0.1), Vector3(-32, 0, 0))
		w._kit_h(c, "ribcage", Vector3(0, 0.16, -0.52), 0.6, 0.16)
	if "wards" in own:
		for t in [-1.7, -0.75, 0.75, 1.7]:
			var at: Vector3 = o - out * 0.42 + al * t
			w._kit_h(root, "kn/pillar-obelisk", at, yaw, 0.62)
			var gl: MeshInstance3D = w._box(root, Vector3(0.05, 0.16, 0.05), at + Vector3(0, 0.36, 0) + out * 0.05, YOURS)
			gl.material_override = w._mat("ward", YOURS, 2.2, true)


## Bodies kept: a shrouded form on a trestle by the Embalmery for each, and beside it the Grave Garden's plots, those
## with a body in them grown over and faintly lit.
static func bodies(w, at_of: Dictionary, land: Dictionary) -> void:
	var root: Node3D = w._root
	if not at_of.has("embalm"):
		return
	var e: Vector3 = at_of["embalm"]
	for i in mini(5, int(land.get("embalm", 0))):
		var t := Node3D.new()
		t.position = e + front(-0.75 - 0.42 * i, 0.55)
		t.rotation.y = PI / 4.0
		root.add_child(t)
		w._box(t, Vector3(0.24, 0.03, 0.62), Vector3(0, 0.2, 0), WOOD)
		for z in [-0.24, 0.24]:
			w._box(t, Vector3(0.2, 0.2, 0.04), Vector3(0, 0.1, z), DARK_WOOD)
		var cloth := Color("8d8470")
		w._box(t, Vector3(0.16, 0.09, 0.42), Vector3(0, 0.26, 0.05), cloth)
		w._sphere(t, 0.065, 0.13, Vector3(0, 0.27, -0.22), w._mat("shroud", cloth.lightened(0.08)))
	var full := int(land.get("garden", 0))
	for i in mini(6, int(land.get("plots", 0))):
		var at: Vector3 = e + Vector3(-1.05, 0, 0.7) + Vector3(0.5 * (i % 3), 0, 0.72 * floorf(i / 3.0))
		w._box(root, Vector3(0.34, 0.05, 0.58), at + Vector3(0, 0.02, 0), Color("2a2016") if i < full else Color("37301f"))
		if i < full:
			for j in 4:
				w._q_h(root, ["Fern_1", "Mushroom_Common", "Plant_1", "Clover_1"][(i + j) % 4], at + Vector3(-0.08 + 0.16 * (j % 2), 0.04, -0.2 + 0.13 * j), j * 1.7, 0.13)
			w._sphere(root, 0.03, 0.05, at + Vector3(0, 0.09, 0.22), w._mat("sprout", YOURS, 1.8, true))
			w._kit_h(root, "kn/cross-wood", at + Vector3(0, 0, -0.33), 0.3, 0.26)


## The black market, on the day it opens: a dark stall with a red lamp beside the square.
static func black_market(w, at: Vector3) -> void:
	var p := Node3D.new()
	p.position = at + front(-1.05, 0.1)
	p.rotation.y = PI / 4.0
	w._root.add_child(p)
	piece(w, p, "q:Stall_Cart_Empty", Vector3.ZERO, 0.0, 0.62)
	var lamp: MeshInstance3D = w._box(p, Vector3(0.08, 0.1, 0.08), Vector3(0.25, 0.66, 0.2), Color("ff4a30"))
	lamp.material_override = w._mat("redlamp", Color("ff4a30"), 2.6, true)
	w._light(p, Color("ff5a3a"), Vector3(0.2, 0.7, 0.4), 0.8, 1.9)


# ---------------------------------------------------------------- the valley
static func _pole(w, p: Node3D, at: Vector3, h: float, c: Color) -> void:
	w._cyl(p, 0.012, 0.018, h, at + Vector3(0, h / 2.0, 0), DARK_WOOD, 5)
	var cloth: MeshInstance3D = w._box(p, Vector3(0.2, 0.28, 0.01), at + Vector3(0.075, h - 0.17, -0.075), c, Vector3(0, 45, 0))
	w._sway.append(cloth)


## Your banner: black with the green of your dead on it.
static func banner(w, p: Node3D, at: Vector3, h := 0.8) -> void:
	_pole(w, p, at, h, Color("1a1c18"))
	var sign_: MeshInstance3D = w._sphere(p, 0.035, 0.07, at + Vector3(0.09, h - 0.16, -0.06), w._mat("yours", YOURS, 1.6, true))
	sign_.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


## One place of the valley, over what world._landmark built there.
static func place(w, p: Node3D, n: Dictionary) -> void:
	var st: Dictionary = n.get("st", {}) if n.get("st") is Dictionary else {}
	match str(n.k):
		"gate":
			if st.get("clear", false):   # broken once: your banner stands by it, bones on its step
				banner(w, p, front(-0.55, 0.15), 0.85)
				w._kit_h(p, "skull", front(0.4, 0.3), 0.6, 0.1)
				w._kit_h(p, "bone_A", front(0.28, 0.42), 1.9, 0.04)
			if st.get("curse", false):   # today's cursed gate: sick green light creeping out over the ground
				var c := Color("a8c840")
				for i in 5:
					var a := TAU * i / 5.0 + 0.4
					fire(w, p, Vector3(cos(a) * 0.62, 0.0, sin(a) * 0.62), 0.17, c)
				w._smoke(p, front(0, 0.2) + Vector3(0, 0.25, 0), Color(0.5, 0.62, 0.2, 1.0), 8)
				w._light(p, c, front(0, 0.6) + Vector3(0, 0.4, 0), 1.0, 2.0)
			if st.get("fold", false):   # a fold of the Rift stands over it: broken pieces hanging in the air
				for i in 7:
					var a := TAU * i / 7.0
					var s: MeshInstance3D = w._box(p, Vector3(0.09, 0.14, 0.05), Vector3(cos(a) * 0.62, 1.05 + 0.18 * sin(i * 2.4), sin(a) * 0.62), Color("8fd8c0"), Vector3(30 * i, 50 * i, 0))
					s.material_override = w._mat("fold", Color("4f9a86"), 0.5)
					s.set_meta("y0", s.position.y)
					w._bob.append(s)
		"grave":
			if st.get("ready", false):
				w._sphere(p, 0.03, 0.05, front(0.0, 0.4) + Vector3(0, 0.12, 0), w._mat("sprout", YOURS, 1.8, true))
				piece(w, p, "kn/shovel-dirt", front(0.35, 0.35), 0.8, 0.3)
			else:   # dug over: holes and heaped earth, nothing left in them
				for i in 2:
					var at := front(-0.2 + 0.42 * i, 0.42)
					w._box(p, Vector3(0.16, 0.02, 0.32), at + Vector3(0, 0.01, 0), Color("0b0907"), Vector3(0, 45, 0))
					w._sphere(p, 0.11, 0.12, at + front(0.17, 0.0), w._mat("heap", Color("3a3026")))
		"field":
			if st.get("ready", false):   # the fresh fallen
				for i in 5:
					var at := front(-0.42 + 0.21 * i, 0.25 + 0.16 * (i % 2))
					w._box(p, Vector3(0.09, 0.06, 0.26), at + Vector3(0, 0.03, 0), [Color("5a4a3c"), Color("6a5f50"), Color("4a3a34")][i % 3], Vector3(0, 70 * i, 0))
					w._sphere(p, 0.04, 0.07, at + Vector3(0.05, 0.04, 0.16).rotated(Vector3.UP, deg_to_rad(70 * i)), w._mat("shroud", Color("8d8470")))
				w._kit_h(p, "sword_shield_broken", front(0.45, 0.2), 0.5, 0.16)
		"village":
			match str(st.get("vil", "")):
				"open", "ally":
					w._smoke(p, Vector3(-0.32, 0.62, 0.0), Color(0.34, 0.32, 0.3, 1.0), 7)
					if st.vil == "ally":
						banner(w, p, front(0.62, 0.2), 0.7)
				"shut":   # stakes and torches at the road
					for i in 9:
						var at := front(-0.8 + 0.2 * i, 0.72)
						w._cyl(p, 0.0, 0.035, 0.36, at + Vector3(0, 0.17, 0), WOOD.darkened(0.1 * (i % 2)), 5).rotation = Vector3(0.25, 0, -0.25)
					for s in [-0.9, 0.9]:
						w._cyl(p, 0.015, 0.02, 0.5, front(s, 0.68) + Vector3(0, 0.25, 0), DARK_WOOD, 5)
						fire(w, p, front(s, 0.68) + Vector3(0, 0.5, 0), 0.13)
