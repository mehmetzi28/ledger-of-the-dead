extends Node3D
## The two places outside a fight, drawn in 3D from the rules' own tables: the valley map (VALLEY_NODES, VALLEY_ROADS,
## what you have seen and where you stand) and the town plan (TOWN_PLAN, each building's level, a burnt or unpaid
## building, a badge when something waits there). A click presses the same button the web page's map or plan would.

signal picked(a: String, k: String)

const GATE_LIGHT := [Color("d9a050"), Color("c9b080"), Color("ff7a30"), Color("ffd890"), Color("e08a40"), Color("ffcf70"), Color("e2dac6")]   # a standing keeper's light
const GATE_LAMP := [1.03, 0.94, 0.93, 0.96, 0.97, 0.98, 0.95]   # how strong: none alike, so Low and Medium, which light only a few, always choose the same (the dark Warren, your party's lamp at 1.0, then the rest)
const LANDMARK := ["warren", "crypt", "barrow", "cathedral", "orchard", "throne", "abbey"]   # R120: gate -> its model, own/lm_<name>, and _fallen once its keeper fell
const SHRINE_LIGHT := Color("e8d27a")

var scene := ""
var _sig := ""
var _root: Node3D
var _ring: MeshInstance3D
var _rng := RandomNumberGenerator.new()
var _mats := {}
var _t := 0.0
var _bob: Array[Node3D] = []
var _swing: Array[Node3D] = []   # R81: bells that rock in their towers
# R94: the valley's land is built once; what moves on it (you and your dead, the road you would take, the
# encounter, the ring) lives apart and is redrawn alone
const Model = preload("res://scripts/model.gd")
const KayKit = preload("res://scripts/kaykit.gd")
const FigureS = preload("res://scripts/figure.gd")
const Batch = preload("res://scripts/batch.gd")
const Dress = preload("res://scripts/dress.gd")   # R112: what a place shows of its state
const Vfx = preload("res://scripts/vfx.gd")
const Folk = preload("res://scripts/folk.gd")   # R112: who moves about on both maps
const ValleyMist = preload("res://scripts/valley_mist.gd")   # R120: what the valley fades into
var _land_sig := ""
var _live: Node3D
var _live_bob: Array[Node3D] = []
var _party: Node3D
var _party_key := 0
var _rigs: Array = []
var _pos_id := ""
var _walk_tw: Tween
var _dots: Array[Node3D] = []
# R95, R112: the necropolis at work: your dead at their trades and on its roads (folk.gd)
var _town_at := {}       # building key -> where it stands
var _folk: Folk
var mist: ValleyMist
var _flick: Array[Node3D] = []   # R112: flames that lick (dress.gd fire)
var _sway: Array[Node3D] = []    # R112: cloth on a pole
var _framed := false     # R118: the view stands as a siege night wants it
var _guard := ""         # and the building its ring was last on
var _levels := {}        # building key -> the level (0: burnt) it was last drawn at, to see it rise
const TOWN_X := [26.0, 50.0, 74.0]   # the plan's north-south roads (x), the east-west road is y 47
const NIGHT_SIZE := 18.5   # R118: the siege night's view: how much it takes in, how far aside, from where
const NIGHT_OFF := Vector2(-250, 60)
const NIGHT_ROT := Vector3(-35.264, 22, 0)
const GUARD := Color("ffcf5a")
var _ring_lamp: OmniLight3D
var _ring_tw: Tween
const WORK := ["forge", "workshop", "yard", "crypt", "embalm", "ossuary", "altar"]


func _ready() -> void:
	_root = Node3D.new()
	add_child(_root)
	_ring = MeshInstance3D.new()
	var tor := TorusMesh.new()
	tor.inner_radius = 0.62
	tor.outer_radius = 0.72
	tor.rings = 32
	_ring.mesh = tor
	_ring.material_override = _mat("ring", Color("c9a24a"), 2.5, true)
	_ring.visible = false
	add_child(_ring)
	_ring_lamp = OmniLight3D.new()
	_ring_lamp.light_color = GUARD
	_ring_lamp.light_energy = 2.4
	_ring_lamp.omni_range = 2.6
	_ring_lamp.position.y = 1.2
	_ring_lamp.visible = false
	_ring_lamp.set_meta("key", true)   # (Low lights only a few: this one always)
	_ring.add_child(_ring_lamp)
	_live = Node3D.new()
	add_child(_live)
	_party = Node3D.new()
	_party.visible = false
	add_child(_party)
	_folk = Folk.new()
	_folk.world = self
	add_child(_folk)
	mist = ValleyMist.new()
	mist.visible = false
	add_child(mist)


func _process(dt: float) -> void:
	_t += dt
	_ring.rotation.y += dt
	for i in _bob.size():
		if is_instance_valid(_bob[i]):
			_bob[i].position.y = _bob[i].get_meta("y0", 0.0) + 0.08 * sin(_t * 2.0 + i)
	for i in _live_bob.size():
		if is_instance_valid(_live_bob[i]):
			_live_bob[i].position.y = _live_bob[i].get_meta("y0", 0.0) + 0.08 * sin(_t * 2.0 + i)
	if visible:
		_burn(dt)
		_part_names()
	for i in _dots.size():   # a glint runs along the road you would take
		if is_instance_valid(_dots[i]):
			var k := 0.5 + 0.5 * sin(_t * 4.0 - i * 0.55)
			_dots[i].scale = Vector3.ONE * (0.7 + 0.6 * k)
	for i in _swing.size():
		if is_instance_valid(_swing[i]):
			_swing[i].rotation.x = 0.25 * sin(_t * 1.6 + i)


## The town's names never lie over each other: from the lowest up, one that would is lifted clear. Again when the view turns.
var _names: Array[Label3D] = []
var _names_seen := Basis()

func _part_names() -> void:
	var cam := get_viewport().get_camera_3d()
	if _names.is_empty() or cam == null or cam.global_basis == _names_seen:
		return
	_names_seen = cam.global_basis
	var boxes := []
	for l in _names:
		l.get_meta("area").transform = Transform3D(_names_seen, _names_seen.z * (-30.0 if l.has_meta("home") else 25.0))   # in the town behind every building: a name lying over one does not take its click; in the valley, where names cannot make way, before everything: what you read opens
		if not l.has_meta("home"):   # the valley's stay where they are
			continue
		var home: Vector3 = l.get_meta("home")
		var at: Vector3 = l.get_parent().position + home
		var sz := Vector2(l.font.get_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, l.font_size).x + 14.0, l.font_size * 1.15) * l.pixel_size
		boxes.append([Rect2(Vector2(at.dot(_names_seen.x), at.dot(_names_seen.y)) - sz / 2.0, sz), l, home])
	boxes.sort_custom(func(a, b): return a[0].position.y < b[0].position.y)
	var used: Array[Rect2] = []
	for b in boxes:
		var box: Rect2 = b[0]
		var hit := true
		while hit:
			hit = false
			for u in used:
				if u.intersects(box):
					box.position.y = u.end.y + 0.001
					hit = true
		used.append(box)
		b[1].position = b[2] + _names_seen.y * (box.position.y - b[0].position.y)


## R112: the flames lick and the banners stir.
func _burn(_dt: float) -> void:
	for i in range(_flick.size() - 1, -1, -1):
		var f := _flick[i]
		if not is_instance_valid(f) or f.is_queued_for_deletion():
			_flick.remove_at(i)
			continue
		var k := _t * 9.0 + i * 1.7
		f.scale = float(f.get_meta("h", 1.0)) * Vector3(1.0 + 0.1 * sin(k * 1.3), 1.0 + 0.2 * sin(k) + 0.1 * sin(k * 2.3), 1.0 + 0.1 * cos(k))
		f.rotation.z = 0.1 * sin(k * 0.6)
	for i in range(_sway.size() - 1, -1, -1):
		var c := _sway[i]
		if not is_instance_valid(c) or c.is_queued_for_deletion():
			_sway.remove_at(i)
			continue
		c.rotation.y = PI / 4.0 + 0.22 * sin(_t * 1.7 + i)


func _mat(key: String, c: Color, emit := 0.0, unshaded := false) -> StandardMaterial3D:
	var k := key + c.to_html()
	if _mats.has(k):
		return _mats[k]
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = 0.9
	if unshaded:
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	if emit > 0:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = emit
	_mats[k] = m
	return m


# shapes of one size share one mesh, so Batch can draw their copies together
static var _shapes := {}

func _box(parent: Node3D, size: Vector3, pos: Vector3, c: Color, rot := Vector3.ZERO) -> MeshInstance3D:
	var k := "b%s" % size
	if not _shapes.has(k):
		var b := BoxMesh.new()
		b.size = size
		_shapes[k] = b
	return _mesh(parent, _shapes[k], pos, _mat("b", c), rot)


func _cyl(parent: Node3D, r_top: float, r_bot: float, h: float, pos: Vector3, c: Color, sides := 12) -> MeshInstance3D:
	var k := "c%s|%s|%s|%d" % [r_top, r_bot, h, sides]
	if not _shapes.has(k):
		var cy := CylinderMesh.new()
		cy.top_radius = r_top
		cy.bottom_radius = r_bot
		cy.height = h
		cy.radial_segments = sides
		_shapes[k] = cy
	return _mesh(parent, _shapes[k], pos, _mat("c", c))


func _mesh(parent: Node3D, mesh: Mesh, pos: Vector3, mat: Material, rot := Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	mi.position = pos
	mi.rotation_degrees = rot
	parent.add_child(mi)
	return mi


func _label(parent: Node3D, txt: String, pos: Vector3, c := Color("e6dccb"), px := 30) -> Label3D:
	var l := Label3D.new()
	var f: Font = preload("res://scripts/gothic.gd").strong_font()
	if f:
		l.font = f
	l.text = txt
	l.font_size = px
	l.pixel_size = 0.009
	l.modulate = c
	l.outline_size = 10
	l.outline_modulate = Color(0, 0, 0, 0.9)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = true
	l.render_priority = 4
	l.outline_render_priority = 3
	l.position = pos
	parent.add_child(l)
	return l


func _light(parent: Node3D, c: Color, pos: Vector3, energy := 1.2, rng := 3.5) -> void:
	var l := OmniLight3D.new()
	l.light_color = c
	l.light_energy = energy
	l.omni_range = rng
	l.position = pos
	parent.add_child(l)


func _area(node: Node3D, sh: Shape3D, at: Transform3D, a: String, k: String) -> Area3D:
	var area := Area3D.new()
	area.monitoring = false   # it is only for the pointer
	area.monitorable = false
	var cs := CollisionShape3D.new()
	cs.shape = sh
	cs.transform = at
	area.add_child(cs)
	area.input_event.connect(func(_c, e, _p, _n, _i):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			picked.emit(a, k))
	node.add_child(area)
	return area


## A building of the town or a place of the valley answers the pointer with its own shape, the ground it stands on and its name, so that it never
## takes a click meant for the one behind it. body: its pieces, without the props round it.
static var _faces := {}   # mesh -> its triangles

func _clickable_as_seen(p: Node3D, a: String, k: String, body: Array, nl: Label3D, height: float) -> void:
	var tris := PackedVector3Array()
	for n in body:
		if not n is Node3D:
			continue
		for mi: MeshInstance3D in n.find_children("*", "MeshInstance3D", true, false) + ([n] if n is MeshInstance3D else []):
			if not _faces.has(mi.mesh):
				_faces[mi.mesh] = mi.mesh.get_faces()
			var x := mi.transform
			var up := mi.get_parent() as Node3D
			while mi != n and up != p:
				x = up.transform * x
				up = up.get_parent() as Node3D
			tris.append_array(x * (_faces[mi.mesh] as PackedVector3Array))
	if not tris.is_empty():
		var sh := ConcavePolygonShape3D.new()
		sh.backface_collision = true
		sh.set_faces(tris)
		_area(p, sh, Transform3D(), a, k)
	var floor_ := BoxShape3D.new()
	floor_.size = Vector3(1.24, 0.06, 1.24)
	_area(p, floor_, Transform3D(Basis(Vector3.UP, PI / 4.0), Vector3(0, 0.03, 0)), a, k)
	var name_ := BoxShape3D.new()
	name_.size = Vector3(nl.font.get_string_size(nl.text, HORIZONTAL_ALIGNMENT_LEFT, -1, nl.font_size).x * nl.pixel_size, nl.font_size * nl.pixel_size, 0.02)
	nl.set_meta("area", _area(nl, name_, Transform3D(), a, k))   # (_part_names turns it to the camera)
	_names.append(nl)
	p.set_meta("pick", [a, k, height])   # a controller chooses it by these
	p.add_to_group("picked")


## Draws the scene the state asks for; rebuilds only when what it shows has changed. party: {hero, army} (R94).
func show_world(w: Dictionary, party := {}) -> void:
	scene = str(w.get("scene", ""))
	visible = scene == "valley" or scene == "town"
	mist.visible = scene == "valley"
	if not visible:
		_sig = ""
		_land_sig = ""
		_folk.clear()
		_pos_id = ""
		_framed = false
		_guard = ""
		return
	var sig := JSON.stringify(w) + str(party.hash())
	if sig == _sig:
		return
	_sig = sig
	if scene == "valley":
		var land := w.duplicate()
		for k in ["pos", "sel", "enc", "life"]:
			land.erase(k)
		var ls := "valley" + JSON.stringify(land)
		if ls != _land_sig:
			_land_sig = ls
			_clear_land()
			_valley(w)
			_bake_land()
		_valley_live(w, party)
		_folk.valley(w)
		return
	_pos_id = ""
	_party.visible = false
	var tl := w.duplicate()
	for k in ["sel", "life", "reserve"]:
		tl.erase(k)
	tl["land"] = (w.get("life", {}) as Dictionary).get("land", {})
	var ts := "town" + JSON.stringify(tl)
	if ts != _land_sig:
		_land_sig = ts
		_clear_land()
		_town_at.clear()
		_town(w)
		_bake_land()
	_clear_live()
	_town_live(w, party)


## The land never moves once built: its repeated pieces are drawn in bulk (Batch); what bobs or swings stays apart.
func _bake_land() -> void:
	for n in _bob + _swing + _flick + _sway:
		if is_instance_valid(n):
			n.set_meta("live", true)
	Batch.bake(_root)


func _clear_land() -> void:
	for c in _root.get_children():
		c.queue_free()
	_bob.clear()
	_swing.clear()
	_names.clear()
	_names_seen = Basis()
	_ring.visible = false


func _clear_live() -> void:
	for c in _live.get_children():
		c.queue_free()
	_live_bob.clear()
	_dots.clear()
	_ring.visible = false


# ---------------------------------------------------------------- the valley
func vpos(x: float, y: float) -> Vector3:
	return Vector3((x - 50.0) * 0.2, 0, (y - 44.0) * 0.2)


# ---------------------------------------------------------------- O5: the valley's land, one skin
const LAND_STEP := ValleyMist.STEP
const LAND_W := ValleyMist.W
const LAND_D := ValleyMist.D
## The river from the east bank down to the south-west, bent smoothly through these.
const RIVER := [Vector2(112, 42), Vector2(100, 44), Vector2(88, 46), Vector2(80, 52), Vector2(70, 56), Vector2(60, 63), Vector2(50, 70), Vector2(35, 79), Vector2(20, 88), Vector2(8, 93)]
static var _lands := {}   # what the land was built for, its ground mesh, and on its grid "h" the height, "road" and "river" how far each lies


## The land's grid value at a point, blended between its corners.
func _land(what: String, x: float, z: float) -> float:
	var g: PackedFloat32Array = _lands[what]
	var fx := clampf(x / LAND_STEP + LAND_W / 2.0, 0.0, LAND_W - 0.001)
	var fz := clampf(z / LAND_STEP + LAND_D / 2.0, 0.0, LAND_D - 0.001)
	var i := int(fx) * (LAND_D + 1) + int(fz)
	var u := fx - int(fx)
	var v := fz - int(fz)
	return lerpf(lerpf(g[i], g[i + 1], v), lerpf(g[i + LAND_D + 1], g[i + LAND_D + 2], v), u)


static func _bend(p: Array[Vector3], n: int) -> Array[Vector3]:
	var out: Array[Vector3] = []
	for j in range(1, p.size() - 2):
		for q in n:
			out.append(p[j].cubic_interpolate(p[j + 1], p[j - 1], p[j + 2], float(q) / n))
	out.append(p[p.size() - 2])
	return out


## Writes into the grid g how near each corner lies to the line a-b, no farther out than reach.
static func _stamp(g: PackedFloat32Array, a: Vector3, b: Vector3, reach: float) -> void:
	for x in range(maxi(0, floori((minf(a.x, b.x) - reach) / LAND_STEP + LAND_W / 2.0)), mini(LAND_W, ceili((maxf(a.x, b.x) + reach) / LAND_STEP + LAND_W / 2.0)) + 1):
		for z in range(maxi(0, floori((minf(a.z, b.z) - reach) / LAND_STEP + LAND_D / 2.0)), mini(LAND_D, ceili((maxf(a.z, b.z) + reach) / LAND_STEP + LAND_D / 2.0)) + 1):
			var i := x * (LAND_D + 1) + z
			g[i] = minf(g[i], _seg_dist(Vector3((x - LAND_W / 2.0) * LAND_STEP, 0, (z - LAND_D / 2.0) * LAND_STEP), a, b))


## Hills to the north, level wherever a road or a place is, the river's bed cut into it; moss, bare earth, grey on the
## heights, wet by the water. Built once for a map; the roads (yours lighter) and what grows on it are laid over it.
func _valley_ground(w: Dictionary) -> void:
	var at := {}
	for n in w.get("nodes", []):
		at[str(n.id)] = vpos(n.x, n.y)
	var rv: Array[Vector3] = []
	for rp in RIVER:
		rv.append(vpos(rp.x, rp.y))
	var river := _bend(rv, 4)
	var roads: Array = w.get("roads", []).filter(func(r): return at.has(str(r[0])) and at.has(str(r[1])))
	var key := [at, roads.map(func(r): return [r[0], r[1]])].hash()
	if _lands.get("key") != key:
		_land_build(key, at, roads, river)
		_lands["dice"] = _rng.state
	_rng.state = _lands.dice   # building the land throws dice of its own: without this the woods moved the second time the map was drawn
	var ground := MeshInstance3D.new()
	ground.mesh = _lands.mesh
	var gm := _mat("land", Color(1.2, 1.2, 1.2))
	gm.vertex_color_use_as_albedo = true
	ground.material_override = gm
	_root.add_child(ground)
	# the water: one ribbon a little under the banks
	var wm := _mat("water", Color("2a3a36"), 0.15)
	wm.metallic = 0.5
	wm.roughness = 0.15
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_normal(Vector3.UP)
	for j in river.size() - 1:
		var s0 := _across(river, j) * 0.55
		var s1 := _across(river, j + 1) * 0.55
		for v in [river[j] - s0, river[j + 1] - s1, river[j] + s0, river[j] + s0, river[j + 1] - s1, river[j + 1] + s1]:
			st.add_vertex(v + Vector3(0, -0.075, 0))
	_mesh(_root, st.commit(), Vector3.ZERO, wm)
	for j in river.size() - 1:   # reeds along the banks
		for k in 2:
			var p := river[j].lerp(river[j + 1], _rng.randf()) + _across(river, j) * _rng.randf_range(0.36, 0.5) * (1.0 if k else -1.0)
			if _rng.randf() < 0.7 and absf(p.x) < 10.8 and _land("road", p.x, p.z) > 0.25:
				p.y = _land("h", p.x, p.z) - 0.02
				_clear_of_mist(_kit_h(_root, "own/reeds", p, _rng.randf_range(0, TAU), _rng.randf_range(0.26, 0.42)))
	_valley_roads(roads, at, river)


static func _across(p: Array[Vector3], j: int) -> Vector3:
	return (p[mini(j + 1, p.size() - 1)] - p[maxi(j - 1, 0)]).cross(Vector3.UP).normalized()


func _land_build(key: int, at: Dictionary, roads: Array, river: Array[Vector3]) -> void:
	var n := (LAND_W + 1) * (LAND_D + 1)
	var road := PackedFloat32Array()
	road.resize(n)
	road.fill(2.0)
	var riv := road.duplicate()
	var h := road.duplicate()
	for r in roads:
		_stamp(road, at[str(r[0])], at[str(r[1])], 1.2)
	for p in at.values():
		_stamp(road, p + Vector3(-0.3, 0, 0), p + Vector3(0.3, 0, 0), 1.5)
	for g in LANDMARK.size():   # R120: level under a gate's landmark too, all of it nearer than any tree may stand
		if at.has("g%d" % g):
			var p: Vector3 = at["g%d" % g]
			_stamp(road, p + Dress.front(-0.28, -0.55), p + Dress.front(0.28, -0.55), 1.5)
	for j in river.size() - 1:
		_stamp(riv, river[j], river[j + 1], 1.5)
	var noise := FastNoiseLite.new()
	noise.seed = 1719
	noise.frequency = 0.09
	var rough := FastNoiseLite.new()
	rough.seed = 5
	rough.frequency = 0.5
	var pts := PackedVector3Array()
	pts.resize(n)
	for x in LAND_W + 1:
		for z in LAND_D + 1:
			var i := x * (LAND_D + 1) + z
			var p := Vector3((x - LAND_W / 2.0) * LAND_STEP, 0, (z - LAND_D / 2.0) * LAND_STEP)
			var y := _hill(p.x, p.z) * 1.25 + rough.get_noise_2d(p.x, p.z) * (0.09 + 0.1 * clampf(-p.z - 4.0, 0.0, 2.0))
			y *= smoothstep(0.2, 1.3, road[i])
			if riv[i] < 0.62:
				y = minf(y, 0.0) - 0.24 * (1.0 - riv[i] / 0.62)
			h[i] = y
			pts[i] = Vector3(p.x, y, p.z)
	var moss := Color("2e3324")
	var earth := Color("3a3024")
	var rock := Color("47443e")
	var wet := Color("1f2620")
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_smooth_group(-1)
	for x in LAND_W:
		for z in LAND_D:
			var i := x * (LAND_D + 1) + z
			var quad := [i, i + LAND_D + 1, i + LAND_D + 2, i + 1]
			for tri: Array in ([[0, 1, 2], [0, 2, 3]] if (x + z) % 2 else [[0, 1, 3], [1, 2, 3]]):
				var a := pts[quad[tri[0]]]
				var b := pts[quad[tri[1]]]
				var c := pts[quad[tri[2]]]
				var m := (a + b + c) / 3.0
				var col := earth.lerp(moss, clampf((noise.get_noise_2d(m.x, m.z) * 0.5 + 0.5) * 1.4 - 0.2 + rough.get_noise_2d(m.x * 3.0, m.z * 3.0) * 0.35, 0.0, 1.0))
				col = col.lerp(rock, clampf(m.y * 1.5 + ((b - a).cross(c - a).normalized().abs().y - 1.0) * -4.0, 0.0, 0.85))
				col = col.lerp(wet, clampf(1.3 - riv[i], 0.0, 1.0))
				col = col.lerp(earth.lightened(0.05), 0.5 * clampf(1.0 - road[i] / 0.5, 0.0, 1.0))
				st.set_color(col * _rng.randf_range(0.93, 1.05))
				for v in [a, b, c]:
					st.add_vertex(v)
	for e in 4:   # the land's own cut edge, down into the dark
		var side := LAND_W if e < 2 else LAND_D
		for q in side:
			var i0 := q * (LAND_D + 1) + (LAND_D if e else 0) if e < 2 else (LAND_W * (LAND_D + 1) if e == 3 else 0) + q
			var i1 := i0 + (LAND_D + 1 if e < 2 else 1)
			var a := pts[i0]
			var b := pts[i1]
			var dn := Vector3(0, -0.5, 0)
			st.set_color(Color("221c15"))
			for v in ([b, a, a + dn, b, a + dn, b + dn] if e in [1, 2] else [a, b, b + dn, a, b + dn, a + dn]):
				st.add_vertex(v)
	st.generate_normals()
	_lands = {"key": key, "mesh": st.commit(), "h": h, "road": road, "river": riv}


## Trodden roads: each wanders a little between its places, worn pale along the ruts and ragged at the edges; a plank
## bridge where one crosses the water, unless it is a ford.
func _valley_roads(roads: Array, at: Dictionary, river: Array[Vector3]) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	st.set_normal(Vector3.UP)
	var r := RandomNumberGenerator.new()
	for rd in roads:
		var a: Vector3 = at[str(rd[0])]
		var b: Vector3 = at[str(rd[1])]
		var ln := a.distance_to(b)
		var dir := (b - a) / ln
		var side := dir.cross(Vector3.UP)
		r.seed = [str(rd[0]), str(rd[1])].hash()
		var wide := 0.125 if int(rd[2]) == 1 else 0.085
		var base := Color("6b5a43") if rd[3] else Color("463b2d")
		var n := maxi(3, int(ln / 0.22))
		var w1 := r.randf_range(-0.07, 0.07)
		var w2 := r.randf_range(-0.04, 0.04)
		var last := []
		for j in n + 1:
			var t := float(j) / n
			var mid := a + dir * ln * t + side * (sin(t * PI) * w1 + sin(t * TAU * 2.0) * w2)
			var row := []
			for o in [-1.0, -0.62, -0.25, 0.25, 0.62, 1.0]:
				var p: Vector3 = mid + side * o * wide * (r.randf_range(0.8, 1.3) if absf(o) == 1.0 else 1.0)
				p.y = maxf(_land("h", p.x, p.z), -0.1) + (0.012 if absf(o) == 1.0 else 0.022)
				row.append(p)
			if j > 0:
				for q in 5:
					st.set_color(base.darkened([0.35, 0.0, 0.2, 0.0, 0.35][q] + r.randf_range(0.0, 0.1)))
					for v in [last[q], row[q], last[q + 1], row[q], row[q + 1], last[q + 1]]:
						st.add_vertex(v)
			last = row
		for j in river.size() - 1:
			var hit = Geometry2D.segment_intersects_segment(Vector2(a.x, a.z), Vector2(b.x, b.z), Vector2(river[j].x, river[j].z), Vector2(river[j + 1].x, river[j + 1].z))
			if hit != null and absf(dir.dot((river[j + 1] - river[j]).normalized())) < 0.75 and Vector2(a.x, a.z).distance_to(hit) > 0.75 and Vector2(b.x, b.z).distance_to(hit) > 0.75:
				var br := _kit_h(_root, "own/bridge", Vector3(hit.x, -0.02, hit.y), atan2(dir.x, dir.z), 0.36)
				if br:
					br.scale *= Vector3(0.9, 0.8, 1.15)
	var m := _mat("vroad", Color.WHITE)
	m.vertex_color_use_as_albedo = true
	var mi := _mesh(_root, st.commit(), Vector3.ZERO, m)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _valley(w: Dictionary) -> void:
	_rng.seed = 1719
	_valley_ground(w)
	mist.build(_lands)
	_valley_dress(w)

	var nodes := {}
	for n in w.get("nodes", []):
		nodes[str(n.id)] = n
	for n in w.get("nodes", []):
		var p := vpos(n.x, n.y)
		var place := Node3D.new()
		place.position = p
		_root.add_child(place)
		if not n.seen:
			var fog := SphereMesh.new()
			fog.radius = 0.6
			fog.height = 0.5
			var cloud := _mesh(place, fog, Vector3(0, 0.25, 0), ValleyMist.soft())
			if n.scout:
				_clickable_as_seen(place, "vnode", str(n.id), [cloud], _label(place, "?", Vector3(0, 0.9, 0), Color("c9a24a"), 44), 1.5)
			continue
		_landmark(place, n)
		var body := place.get_children()
		Dress.place(self, place, n)
		var high := 1.9 if n.k in ["tower", "town"] else 1.3
		if n.k == "gate" and KayKit.tall(_landmark_kit(n)) * 0.25 > 1.2:   # a tall landmark: its name clears its top
			high = 2.05
		var nl := _label(place, str(n.name) + (("  · %d" % int(n.steps)) if int(n.steps) > 0 else ""), Vector3(0, high, 0))
		_clickable_as_seen(place, "vnode", str(n.id), body, nl, 1.5)


## R94: you and your dead on the map, the road to the place picked, the encounter waiting.
func _valley_live(w: Dictionary, party: Dictionary) -> void:
	_clear_live()
	var nodes := {}
	for n in w.get("nodes", []):
		nodes[str(n.id)] = n
	var pos := str(w.get("pos", "T"))
	_build_party(party)
	if nodes.has(pos):
		var to := vpos(nodes[pos].x, nodes[pos].y) + (Dress.front(-0.2, 1.35) if nodes[pos].k == "gate" else Vector3(0.6, 0, 0.75))   # (the last of them clear of a landmark)
		var walked := false
		if _pos_id != "" and _pos_id != pos and nodes.has(_pos_id) and _party.visible:
			var way := route(w, _pos_id, pos)
			if way.size() > 1:
				var pts: Array[Vector3] = [_party.position]
				for id in way.slice(1, way.size() - 1):
					pts.append(vpos(nodes[id].x, nodes[id].y))
				pts.append(to)
				_walk(pts)
				walked = true
		if not walked and not (_walk_tw and _walk_tw.is_valid() and _walk_tw.is_running()):
			_party.position = to
			_party.rotation.y = 0.5
		_party.visible = true
		if _rigs.is_empty():   # no party handed over (tests): the old hooded marker
			_marker(to)
	_pos_id = pos
	var enc = w.get("enc")
	if enc != null and nodes.has(str(enc)):
		var e := vpos(nodes[enc].x, nodes[enc].y) + Vector3(0, 0, 0.8)
		_label(_live, "!", e + Vector3(0, 0.6, 0), Color("ff6a4a"), 48)
	var sid := str(w.get("sel", ""))
	var sel: Dictionary = nodes.get(sid, {})
	if sel.size():
		var gate := str(sel.k) == "gate"   # its landmark stands behind the road's end: the ring goes round both
		_ring.position = vpos(sel.x, sel.y) + Vector3(0, 0.06, 0) + (Dress.front(0, -0.27) if gate else Vector3.ZERO)
		_ring.scale = Vector3.ONE * (1.4 if gate else 1.0)
		_ring.visible = true
		if sid != pos and nodes.has(pos):
			_road_dots(route(w, pos, sid), nodes)


func _marker(at: Vector3) -> void:
	var you := Node3D.new()
	you.position = at
	_live.add_child(you)
	_cyl(you, 0.08, 0.2, 0.6, Vector3(0, 0.3, 0), Color("1d2420"))
	var head := SphereMesh.new()
	head.radius = 0.11
	head.height = 0.22
	_mesh(you, head, Vector3(0, 0.68, 0), _mat("hood", Color("161b18")))


## The necromancer and the first of the army, small, walking in a wedge behind; rebuilt only when they change.
func _build_party(party: Dictionary) -> void:
	var hero = party.get("hero")
	var army: Array = party.get("army", []) if party.get("army") is Array else []
	var key := [(hero as Dictionary).get("kind") if hero is Dictionary else null, (hero as Dictionary).get("gear") if hero is Dictionary else null, army.slice(0, 4).map(func(u): return [u.get("key"), u.get("kind"), u.get("mat"), u.get("role"), u.get("elite"), u.get("boss")])].hash()
	if key == _party_key:
		return
	_party_key = key
	for c in _party.get_children():
		c.queue_free()
	_rigs.clear()
	if not hero is Dictionary or (hero as Dictionary).is_empty():
		return
	var slots := [[hero, Vector3.ZERO, 0.62]]
	var behind := [Vector3(-0.36, 0, -0.42), Vector3(0.36, 0, -0.42), Vector3(-0.24, 0, -0.85), Vector3(0.24, 0, -0.85)]
	for i in mini(4, army.size()):
		slots.append([army[i], behind[i], 0.44])
	for sl in slots:
		var u: Dictionary = sl[0]
		var m: Array = u.get("mat", [])
		var col := Color(str(m[1])) if m.size() > 1 else FigureS.kind_color(str(u.get("kind", "")), false)
		var rig = Model.new()
		rig.build(u, col.lerp(FigureS.BONE, 0.35), false)
		var at := Node3D.new()
		at.position = sl[1]
		at.scale = Vector3.ONE * float(sl[2])
		at.add_child(rig)
		_party.add_child(at)
		_rigs.append(rig)
	var lamp := OmniLight3D.new()   # the staff's green light over the band
	lamp.light_color = Color("7dff9a")
	lamp.light_energy = 1.0
	lamp.omni_range = 2.5
	lamp.position = Vector3(0, 1.0, 0)
	_party.add_child(lamp)


## The places from a to b along the known roads (fewest roads), or [] when no road leads there.
func route(w: Dictionary, a: String, b: String) -> Array:
	var adj := {}
	for r in w.get("roads", []):
		var x := str(r[0])
		var y := str(r[1])
		if not adj.has(x):
			adj[x] = []
		if not adj.has(y):
			adj[y] = []
		adj[x].append(y)
		adj[y].append(x)
	var prev := {a: ""}
	var q := [a]
	while q.size():
		var c: String = q.pop_front()
		if c == b:
			break
		for nb in adj.get(c, []):
			if not prev.has(nb):
				prev[nb] = c
				q.append(nb)
	if not prev.has(b):
		return []
	var out := [b]
	while out[0] != a:
		out.push_front(prev[out[0]])
	return out


func _road_dots(way: Array, nodes: Dictionary) -> void:
	var m := _mat("dot", Color("e8c870"), 3.0, true)
	var dot := SphereMesh.new()
	dot.radius = 0.045
	dot.height = 0.09
	dot.radial_segments = 8
	dot.rings = 4
	for i in way.size() - 1:
		var a := vpos(nodes[way[i]].x, nodes[way[i]].y)
		var b := vpos(nodes[way[i + 1]].x, nodes[way[i + 1]].y)
		var n := maxi(1, int(a.distance_to(b) / 0.3))
		for k in n:
			var t := (k + 0.5) / float(n)
			if (i == 0 and t * a.distance_to(b) < 0.5) or (i == way.size() - 2 and (1.0 - t) * a.distance_to(b) < 0.6):
				continue   # leave the places themselves clear
			_dots.append(_mesh(_live, dot, a.lerp(b, t) + Vector3(0, 0.09, 0), m))


## Walks the band along the points: each leg faces where it goes; a long road is walked faster, never over 2.4 s.
func _walk(pts: Array[Vector3]) -> void:
	if _walk_tw and _walk_tw.is_valid():
		_walk_tw.kill()
	var total := 0.0
	for i in pts.size() - 1:
		total += pts[i].distance_to(pts[i + 1])
	if total < 0.01:
		return
	var speed := maxf(2.6, total / 2.4)
	for r in _rigs:
		r.stride(true, speed)
	_walk_tw = create_tween()
	for i in pts.size() - 1:
		var d: Vector3 = pts[i + 1] - pts[i]
		var face := atan2(d.x, d.z)
		_walk_tw.tween_callback(func(): _party.rotation.y = face)
		_walk_tw.tween_property(_party, "position", pts[i + 1], d.length() / speed)
	_walk_tw.tween_callback(func():
		for r in _rigs:
			if is_instance_valid(r):
				r.stride(false)
		_party.rotation.y = 0.5)


# ---------------------------------------------------------------- the town
func tpos(x: float, y: float) -> Vector3:
	return Vector3((x - 50.0) * 0.13, 0, (y - 59.0) * 0.13)


func _town(w: Dictionary) -> void:
	_rng.seed = 33
	# the walled ground, the two gates and the roads of the plan
	var ground := _box(_root, Vector3(12.6, 0.3, 15.0), Vector3(0, -0.15, 0), Color("2c241b"))
	ground.material_override = _mat("tg", Color("2a231a"))
	for road in [[Vector2(50, 7), Vector2(50, 111)], [Vector2(18, 47), Vector2(82, 47)], [Vector2(26, 15), Vector2(26, 95)], [Vector2(74, 15), Vector2(74, 95)]]:
		var a := tpos(road[0].x, road[0].y)
		var b := tpos(road[1].x, road[1].y)
		var rd := _box(_root, Vector3(a.distance_to(b), 0.03, 0.4), (a + b) / 2.0 + Vector3(0, 0.015, 0), Color("4d4233"))
		rd.rotation.y = -atan2(b.z - a.z, b.x - a.x)
	var wl := [[Vector2(6, 4), Vector2(44, 4)], [Vector2(56, 4), Vector2(94, 4)], [Vector2(94, 4), Vector2(94, 114)], [Vector2(56, 114), Vector2(94, 114)], [Vector2(6, 114), Vector2(44, 114)], [Vector2(6, 4), Vector2(6, 114)]]
	for seg in wl:
		var a := tpos(seg[0].x, seg[0].y)
		var b := tpos(seg[1].x, seg[1].y)
		_a9_wall(a, b)
	for gx in [44, 56]:
		for gy in [4, 114]:
			_kit_h(_root, "own/gate_post", tpos(gx, gy), 0.0, 1.35)
	var land: Dictionary = (w.get("life", {}) as Dictionary).get("land", {})
	Dress.outskirts(self)
	_light(_root, Color("ffb060"), tpos(50, 4) + Vector3(0, 1.3, 0), 1.2, 4.0)
	_light(_root, Color("ffb060"), tpos(50, 114) + Vector3(0, 1.3, 0), 1.2, 4.0)
	# R81: between the buildings: lamp posts down the roads, old graves by the walls, dead trees
	var taken: Array[Vector3] = []
	for pl in w.get("places", []):
		taken.append(tpos(pl.x, pl.y))
	var free := func(at: Vector3, r: float) -> bool:
		for q in taken:
			if q.distance_to(at) < r:
				return false
		return true
	var lamp_lit := 0
	for road in [[Vector2(50, 12), Vector2(50, 106)], [Vector2(22, 47), Vector2(78, 47)]]:
		var a := tpos(road[0].x, road[0].y)
		var b := tpos(road[1].x, road[1].y)
		var n := int(a.distance_to(b) / 2.2)
		for j in n + 1:
			var at := a.lerp(b, float(j) / n) + (Vector3(0.32, 0, 0.32) if j % 2 else Vector3(-0.32, 0, -0.32)).rotated(Vector3.UP, 0.0)
			if not free.call(at, 0.75):
				continue
			var yaw := PI / 4.0 + (PI if j % 2 else 0.0)
			_kit_h(_root, "kn/lightpost-single", at, yaw, 0.95)   # its lantern lit
			_box(_root, Vector3(0.06, 0.08, 0.06), at + Vector3(0, 0.8, 0.17).rotated(Vector3.UP, yaw), Color("ffc070")).material_override = _mat("lamp", Color("ffc070"), 2.4, true)
			if lamp_lit < 6 and j % 3 == 1:
				_light(_root, Color("ffb060"), at + Vector3(0, 1.0, 0), 0.9, 3.0)
				lamp_lit += 1
	for j in 60:
		var at := tpos(_rng.randf_range(9, 91), _rng.randf_range(8, 110))
		if not free.call(at, 1.1) or absf(at.x) < 0.5 or absf(at.z - tpos(0, 47).z) < 0.5:
			continue
		if j % 6 == 0:
			_tree(at)
		else:
			_kit_h(_root, ["gravestone", "gravemarker_A", "gravemarker_B"][j % 3], at, PI / 4.0 + _rng.randf_range(-0.2, 0.2), 0.3)
		taken.append(at)
	_a9_town(w, taken, free)
	Dress.works(self, land)
	for pl in w.get("places", []):
		var p := Node3D.new()
		p.position = tpos(pl.x, pl.y)
		_root.add_child(p)
		var k := str(pl.k)
		var lv := int(pl.lv)
		var top := 0.6
		var body: Array[Node] = []
		if pl.b:
			if lv <= 0:
				# not built: a foundation in the dirt
				_kit_h(p, "own/scaffold", Vector3.ZERO, 0.0, 0.7)
				top = 0.3
			else:
				var lit: bool = not pl.dmg and not pl.unpaid
				top = _kit_building(p, k, lv, lit)
				body = p.get_children()
				Dress.level(self, p, k, lv, lit)
				if pl.dmg:   # R112: fire, smoke, rubble and a scaffold, not only soot
					Dress.ruin(self, p, body, top)
				elif pl.unpaid:
					Dress.shut(self, p)
				_risen(p, k, 0 if pl.dmg else lv)
		elif k == "market":
			_kit_building(p, k, 1, true)
			top = 1.0
		elif k == "pit":
			_kit_h(p, "own/pit", Vector3.ZERO, PI / 4.0, 0.38)
			_light(p, Color("ff7a40"), Vector3(0, 0.6, 0), 0.9, 2.0)
		else:
			_kit_h(p, "own/dead_stair", Vector3.ZERO, PI / 4.0, 0.95)
			top = 0.95
		if body.is_empty():
			body = p.get_children()
		var label := str(pl.name) + ((" %d" % lv) if pl.b else "")
		var col := Color("e6dccb")
		if pl.b and lv <= 0:
			col = Color("8f8676")
		elif pl.dmg or pl.unpaid:
			col = Color("e0705a")
		var nl := _label(p, label, Vector3(0, top + 0.35, 0), col, 26)
		nl.set_meta("home", nl.position)
		nl.set_meta("k", k)
		if str(pl.badge) != "" and not w.get("night", false):
			var bd := SphereMesh.new()
			bd.radius = 0.1
			bd.height = 0.2
			var b := _mesh(p, bd, Vector3(0.55, top + 0.15, 0), _mat("badge", Color("c9a24a"), 0.8))
			b.set_meta("y0", b.position.y)
			_bob.append(b)
		_clickable_as_seen(p, "tsel", k, body, nl, top + 0.4)
		if pl.b and lv > 0:
			_town_at[k] = p.position
		elif not pl.b:
			_town_at[k] = p.position
		_town_at["@" + k] = p.position   # every place, for the ring
	Dress.bodies(self, _town_at, land)
	if land.get("bm", false) and _town_at.has("market"):
		Dress.black_market(self, _town_at["market"])


## R112: a building that has just gone up a level (or been repaired) heaves up out of its own dust.
func _risen(p: Node3D, k: String, lv: int) -> void:
	var was: int = _levels.get(k, -1)
	_levels[k] = lv
	if was < 0 or lv <= was:
		return
	p.set_meta("live", true)   # it moves: Batch leaves its pieces alone
	p.scale = Vector3(1.0, 0.55, 1.0)
	var tw := p.create_tween()
	tw.tween_property(p, "scale", Vector3(1.0, 1.06, 1.0), 0.7).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(p, "scale", Vector3.ONE, 0.25).set_trans(Tween.TRANS_SINE)
	for i in 6:
		var at := p.position + Vector3(cos(TAU * i / 6.0) * 0.75, 0.15, sin(TAU * i / 6.0) * 0.75)
		Vfx.play.call_deferred(self, "smoke", at, 1.1, Color(0.55, 0.48, 0.4, 0.8), 1.1, 0.35)


## R95: the ring on the picked building, and your dead about the town.
func _town_live(w: Dictionary, party: Dictionary) -> void:
	var sel := "@" + str(w.get("sel", ""))
	var night: bool = w.get("night", false)
	if night != _framed:
		_framed = night
		_frame.call_deferred()
	_ring.material_override = _mat("guard", GUARD, 0.0, true) if night else _mat("ring", Color("c9a24a"), 2.5, true)
	_ring_lamp.visible = night
	if night:
		_guard_ring(sel)
	elif _town_at.has(sel):
		_ring.scale = Vector3.ONE
		_ring.position = _town_at[sel] + Vector3(0, 0.05, 0)
		_ring.visible = true
	var life: Dictionary = w.get("life", {})
	var land: Dictionary = life.get("land", {})
	var folk: Dictionary = (life.get("folk", {}) as Dictionary).duplicate()
	folk["siege"] = land.get("siege", {})
	folk["night"] = night
	folk["dread"] = land.get("dread", "")
	var at := {}
	var shut := {}
	var burnt := ""
	for k in _town_at:
		if not str(k).begins_with("@"):
			at[k] = _town_at[k]
	for pl in w.get("places", []):
		if pl.dmg and int(pl.lv) > 0:
			burnt = str(pl.k)
		elif pl.unpaid:
			shut[str(pl.k)] = true
	_folk.town(folk, party, at, shut, burnt, str(w.get("sel", "")), _land_sig.hash())


## R118: on a siege night the whole town and its three roads stand left of the page, turned so that the camps fall
## clear of the page, the guide's card and the hero's plate. Called once the arena has set the map's own view.
func _frame() -> void:
	if scene != "town":
		return
	if _framed:
		get_parent().set_view(NIGHT_SIZE, NIGHT_OFF, false, NIGHT_ROT)
	else:   # as arena.gd sync sets it
		get_parent().set_view(16.5, Vector2(-250, -10))


## R118: the gold ring round the building you guard tonight: it glides from the last one, and its name is gold too.
func _guard_ring(sel: String) -> void:
	for l in _names:
		if not l.has_meta("col"):
			l.set_meta("col", l.modulate)
		l.modulate = GUARD if "@" + str(l.get_meta("k")) == sel else l.get_meta("col")
	if _ring_tw and _ring_tw.is_valid() and sel != _guard:
		_ring_tw.kill()
	if not _town_at.has(sel):
		_guard = ""
		return
	_ring.visible = true
	if sel == _guard:
		return
	var to: Vector3 = _town_at[sel] + Vector3(0, 0.08, 0)
	if _guard == "":
		_ring.position = to
	_guard = sel
	_ring.scale = Vector3.ONE * 2.3
	_ring_tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_ring_tw.tween_property(_ring, "position", to, 0.45)
	_ring_tw.tween_property(_ring, "scale", Vector3.ONE * 1.5, 0.6)


## The way from a to b by the plan's roads: to the nearest north-south road, along it to the cross road (y 47),
## across to the road nearest b, and up or down it to b.
func town_way(a: Vector3, b: Vector3) -> Array[Vector3]:
	var mid := tpos(50, 47).z
	var ax := _near_road_x(a.x)
	var bx := _near_road_x(b.x)
	var pts: Array[Vector3] = [Vector3(ax, 0, a.z)]
	if absf(ax - bx) > 0.01:
		pts.append(Vector3(ax, 0, mid))
		pts.append(Vector3(bx, 0, mid))
	pts.append(Vector3(bx, 0, b.z))
	pts.append(b)
	return pts


func _near_road_x(x: float) -> float:
	var best := 0.0
	var d := INF
	for rx in TOWN_X:
		var t := tpos(rx, 0).x
		if absf(t - x) < d:
			d = absf(t - x)
			best = t
	return best


# ---------------------------------------------------------------- R81: each building its own shape
func _sphere(parent: Node3D, r: float, h: float, pos: Vector3, mat: Material) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = r
	s.height = h
	s.radial_segments = 12
	s.rings = 6
	return _mesh(parent, s, pos, mat)


func _smoke(parent: Node3D, pos: Vector3, c: Color, amount := 10) -> void:
	var p := CPUParticles3D.new()
	p.amount = amount
	p.lifetime = 3.5
	p.preprocess = 3.5
	p.position = pos
	p.direction = Vector3(0.2, 1, 0)
	p.spread = 12.0
	p.gravity = Vector3(0.12, 0.05, 0)
	p.initial_velocity_min = 0.25
	p.initial_velocity_max = 0.4
	p.scale_amount_min = 0.6
	p.scale_amount_max = 1.4
	var curve := Curve.new()
	curve.add_point(Vector2(0, 0.4))
	curve.add_point(Vector2(1, 1.6))
	p.scale_amount_curve = curve
	var s := SphereMesh.new()
	s.radius = 0.09
	s.height = 0.18
	s.radial_segments = 6
	s.rings = 3
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.vertex_color_use_as_albedo = true
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	s.material = m
	p.mesh = s
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0.0))
	fade.add_point(0.15, Color(1, 1, 1, 0.55))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	p.color_ramp = fade
	parent.add_child(p)


## A building of the town as its kind looks, taller and fuller with its level; returns the height of its top.
## O3: our own building for each of the town's trades and how tall it stands. All are built to one measure (a door is
## about two high), so the heights keep them in step with each other.
const KIT_BUILD := {"bell": ["own/bell_tower", 2.6], "temple": ["own/temple", 1.75], "war": ["own/barracks", 1.32],
	"library": ["own/library", 2.0], "forge": ["own/forge", 1.12], "apoth": ["own/apothecary", 1.35],
	"embalm": ["own/embalmery", 1.1], "workshop": ["own/workshop", 1.12], "ossuary": ["own/ossuary", 1.15],
	"crypt": ["crypt", 1.2], "market": ["own/market", 0.95], "altar": ["own/altar", 1.15], "yard": ["own/bone_yard", 0.58]}
const SOOT := Color(0.34, 0.31, 0.29)   # over a building that is burnt or unpaid


func _tree(at: Vector3) -> void:
	_kit_h(_root, ["Tree_Bare_1_A_Color1", "Tree_Bare_2_A_Color1", "Tree_Bare_1_B_Color1"][_rng.randi() % 3], at, _rng.randf_range(0, TAU), _rng.randf_range(0.9, 1.5))


# ---------------------------------------------------------------- R82: the valley's country
## The height of the land at a point (the top of the ground there): hills rising to the north, a slow swell elsewhere.
static func _hill(x: float, z: float) -> float:
	return maxf(0.0, -z - 4.0) * 0.12 + 0.05 * sin(x * 1.3) * cos(z * 0.9)


static func _seg_dist(p: Vector3, a: Vector3, b: Vector3) -> float:
	var ab := Vector2(b.x - a.x, b.z - a.z)
	var ap := Vector2(p.x - a.x, p.z - a.z)
	var t := clampf(ap.dot(ab) / maxf(ab.length_squared(), 0.0001), 0.0, 1.0)
	return (ap - ab * t).length()


## Woods of dark pines and dead trees, boulders on the hills, mist lying low: everywhere a place, a road or the river
## is not.
func _valley_dress(w: Dictionary) -> void:
	var spots: Array[Vector3] = []
	for n in w.get("nodes", []):
		spots.append(vpos(n.x, n.y))
	var clear := func(at: Vector3) -> bool:
		for q in spots:
			if Vector2(q.x - at.x, q.z - at.z).length() < 1.0:
				return false
		return _land("road", at.x, at.z) > 0.38 and _land("river", at.x, at.z) > 0.6
	var noise := FastNoiseLite.new()
	noise.seed = 77
	noise.frequency = 0.16
	var placed := 0
	for j in 900:
		if placed > 260:
			break
		var at := Vector3(_rng.randf_range(-10.8, 10.8), 0, _rng.randf_range(-9.3, 9.3))
		var woods := noise.get_noise_2d(at.x, at.z)
		if woods < 0.12 or not clear.call(at):
			continue
		if spots.any(func(q): return absf((at - q).dot(Vector3(0.707, 0, 0.707)) - 1.0) < 1.0 and absf((at - q).dot(Vector3(0.707, 0, -0.707))) < 0.75):
			continue   # nothing tall between the viewer and a place
		at.y = _land("h", at.x, at.z)
		placed += 1
		var deep := woods > 0.22 or _rng.randf() < 0.55   # firs in the thick of it, bare and twisted trees at its edge
		var nm: String = ["fir", "fir_b", "fir_c", "fir", "fir_bare", "tree_yew"][_rng.randi() % 6] if deep else ["tree_bare", "tree_bare_b", "tree_bare_c", "fir_bare", "tree_twisted", "tree_twisted_b", "tree_dead"][_rng.randi() % 7]
		_kit_h(_root, "own/" + nm, at, _rng.randf_range(0, TAU), _rng.randf_range(0.75, 1.25) if deep else _rng.randf_range(0.6, 0.95))
	for j in 40:
		var at := Vector3(_rng.randf_range(-10.5, 10.5), 0, _rng.randf_range(-9.3, -3.5))
		if not clear.call(at):
			continue
		at.y = _land("h", at.x, at.z)
		var r := _rng.randf_range(0.08, 0.2)
		_kit_h(_root, "own/" + ["boulder", "crag", "boulder_tall", "boulder_split", "boulder_flat"][j % 5], at, _rng.randf_range(0, TAU), r * (2.6 if j % 5 == 1 else 1.7))
	# Q1: grass, ferns and toadstools on open ground; more by the river and in the woods' edge
	var tufts := ["Grass_Wispy_Short", "Grass_Common_Short", "Grass_Wispy_Tall", "Fern_1", "Mushroom_Common", "Clover_1", "Plant_1", "Bush_Common"]
	var put := 0
	for j in 1400:
		if put > 340:
			break
		var at := Vector3(_rng.randf_range(-10.8, 10.8), 0, _rng.randf_range(-9.3, 9.3))
		var wet := _land("river", at.x, at.z)
		if not clear.call(at) and wet > 0.6:
			continue
		if wet < 0.45:
			continue   # not in the river itself (its banks are fine)
		at.y = _land("h", at.x, at.z)
		var k: String = tufts[_rng.randi() % tufts.size()]
		var hh := 0.28 if k == "Bush_Common" else (0.16 if k.begins_with("Grass") else 0.1)
		var tuft := _q_h(_root, k, at, _rng.randf_range(0, TAU), hh * _rng.randf_range(0.7, 1.3))
		if tuft != null:
			put += 1
			_clear_of_mist(tuft)
	_a9_valley(w, clear, noise)


## R120: takes a low piece away again where the mist lies thick, or it would stand sharp on top of it. (Taken away, not
## skipped: its dice are thrown, so nothing else moves.)
func _clear_of_mist(n: Node3D) -> void:
	if n != null and (absf(n.position.x) > ValleyMist.INNER.x + 0.5 or absf(n.position.z) > ValleyMist.INNER.y + 0.4):
		n.free()


# ---------------------------------------------------------------- A3: the packs' buildings, trees and stones
static var _kit_tall := {}   # prop name -> its height as built


## A prop scaled to stand `h` tall (null when its file is missing). One of its kin (KayKit.KIN) may stand there instead, at
## the scale the piece itself would have.
func _kit_h(parent: Node3D, kit: String, at: Vector3, yaw: float, h: float) -> Node3D:
	var n := KayKit.prop(KayKit.kin(kit, parent.position + at))
	if n == null:
		return null
	if not _kit_tall.has(kit):
		_kit_tall[kit] = maxf(0.05, KayKit.tall(kit))
	var s: float = h / float(_kit_tall[kit])
	n.scale = Vector3(s, s, s)
	n.position = at
	n.rotation.y = yaw
	parent.add_child(n)
	return n


## A piece by its old Quaternius name ("q:" in KayKit.OWN_OF), scaled to a height.
func _q_h(parent: Node3D, kit: String, at: Vector3, yaw: float, h: float) -> Node3D:
	return _kit_h(parent, "q:" + kit, at, yaw, h)


## A town building from the pack, a little bigger at each level; dark windows when it is burnt or unpaid. Returns the
## height of its top.
func _kit_building(p: Node3D, k: String, lv: int, lit: bool) -> float:
	var h: float = float(KIT_BUILD[k][1]) * (0.8 + 0.08 * clampi(lv, 1, 5))
	var n := _kit_h(p, KIT_BUILD[k][0], Vector3.ZERO, PI / 4.0, h)
	if not lit:   # burnt or unpaid: soot over everything, no light in the windows
		var m := _mat("soot", SOOT)
		m.vertex_color_use_as_albedo = true
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			mi.material_override = m
	elif k == "altar":
		_light(p, Color("a070ff"), Vector3(0, 0.6, 0.3), 0.8, 2.0)
	elif k != "yard":
		_light(p, Color("ffb060"), Vector3(0, h * 0.45, 0.45), 0.5, 1.6)
	if k == "bell":
		_swing.append(_kit_h(p, "own/bell", Vector3(0, h * 0.655, 0), PI / 4.0, h * 0.11))
	return h + 0.15


static func _landmark_kit(n: Dictionary) -> String:
	return "own/lm_" + LANDMARK[clampi(int(n.g), 0, 6)] + ("_fallen" if (n.get("st", {}) as Dictionary).get("fell", false) else "")


## The valley's places: a stone arch over each gate's glow, houses for hamlets, a mine, a ring of
## stones, a battlefield, the gallows, the Hell Tower.
func _landmark(p: Node3D, n: Dictionary) -> void:
	var k := str(n.k)
	match k:
		"town":
			_kit_h(p, "crypt", Vector3(0, 0, -0.1), PI / 4.0, 1.0)
			_kit_h(p, "own/bell_tower", Vector3(0.55, 0, 0.2), PI / 4.0, 1.25)
			_light(p, Color("ffb060"), Vector3(0, 1.0, 0.5), 1.2, 3.0)
		"gate":
			var g := clampi(int(n.g), 0, 6)
			var kit := _landmark_kit(n)
			_kit_h(p, kit, Vector3.ZERO, PI / 4.0, KayKit.tall(kit) * 0.25)   # built four to one
			if not kit.ends_with("_fallen"):
				if g in [2, 3, 4]:   # an ember's dark red is lost among lit bark and stone at its own strength
					(KayKit.prop_mesh(kit).surface_get_material(1) as StandardMaterial3D).emission_energy_multiplier = [1.5, 1.25, 2.4][g - 2]
				_light(p, GATE_LIGHT[g], Dress.front(0, 0.4) + Vector3(0, 0.6, 0), GATE_LAMP[g], 2.5)
				if g == 0:   # the chimney draws
					_smoke(p, Dress.front(-0.29, -0.55) + Vector3(0, 1.42, 0), Color(0.3, 0.28, 0.25, 1.0), 8)
				elif g == 2:   # the split crown smoulders
					_smoke(p, Dress.front(0, -0.27) + Vector3(0, 0.58, 0), Color(0.24, 0.21, 0.2, 1.0), 8)
		"grave":
			for j in 3:
				_kit_h(p, ["gravestone", "gravemarker_A", "grave_A"][j], Vector3(-0.28 + j * 0.28, 0, 0.1 * (j % 2)), PI / 4.0 + (j - 1) * 0.1, 0.32)
		"cross":
			_kit_h(p, "gravemarker_B", Vector3.ZERO, PI / 4.0, 0.7)
		"hermit":
			_kit_h(p, "own/house", Vector3.ZERO, PI / 4.0, 0.7)
		"village":
			if str((n.get("st", {}) as Dictionary).get("vil", "")) == "gone":   # R112: nobody left: roofs fallen in, no light
				_kit_h(p, "own/ruin", Vector3(-0.4, 0, 0), PI / 4.0, 0.42)
				_kit_h(p, "own/ruin", Vector3(0.35, 0, -0.15), PI, 0.36)
				_kit_h(p, "own/well", Vector3(0.05, 0, 0.4), 0.0, 0.4)
				return
			_kit_h(p, "own/house", Vector3(-0.4, 0, 0), PI / 4.0, 0.65)
			_kit_h(p, "own/house_tall", Vector3(0.35, 0, -0.15), PI / 4.0, 0.7)
			_kit_h(p, "own/well", Vector3(0.05, 0, 0.4), 0.0, 0.4)
			_light(p, Color("ffc070"), Vector3(0, 0.6, 0.4), 0.8, 2.0)
		"stones":
			_kit_h(p, "own/stone_ring", Vector3.ZERO, 0.0, 0.46)
		"mine":
			_kit_h(p, "own/mine", Vector3.ZERO, PI / 4.0, 0.8)
		"ford":
			for x in [-0.3, 0.28]:
				_kit_h(p, "own/stepping_stones", Vector3(x, 0, 0.05), 0.2 + x, 0.09)
			_kit_h(p, "own/reeds", Vector3(-0.55, 0, 0.35), 0.0, 0.4)
		"den":
			_kit_h(p, "own/den", Vector3.ZERO, PI / 4.0, 0.62)
		"field":
			_kit_h(p, "own/battlefield", Vector3.ZERO, PI / 4.0, 0.85)
		"gallows":
			_kit_h(p, "own/gallows", Vector3.ZERO, PI / 4.0, 1.0)
		"tower":
			_kit_h(p, "own/hell_tower", Vector3.ZERO, PI / 4.0, 3.2)
			_light(p, Color("ff4a2a"), Vector3(0, 2.8, 0), 1.5, 4.0)
		"shrine":
			_kit_h(p, "shrine_candles", Vector3.ZERO, PI / 4.0, 0.9)
			_light(p, SHRINE_LIGHT, Vector3(0, 1.0, 0), 0.9, 2.2)


# ---------------------------------------------------------------- A9: richer low-poly scenes
## The town's wall, piece by piece (a tower every third, some breached).
func _a9_wall(a: Vector3, b: Vector3) -> void:
	var dir := (b - a).normalized()
	var ln := a.distance_to(b) + 0.25
	var n := maxi(1, roundi(ln / 1.08))
	var yaw := -atan2(b.z - a.z, b.x - a.x)
	for j in n:
		var at := a - dir * 0.125 + dir * ln * (j + 0.5) / n
		var col := j % 3 == 0
		var k := "kn/stone-wall-column" if col else ("kn/stone-wall-damaged" if (j * 7 + n) % 5 == 0 else "kn/stone-wall")
		var p := _kit_h(_root, k, at, yaw, 1.124 if col else 0.7)
		p.scale.x = (ln / n) / 4.0   # the piece is four long: stretched to close the run


## Ground patches, worn cobbles on the roads, fire baskets on the gate posts, mausoleums in the empty corners behind
## iron fences, more graves, crosses, urns and stumps, the work yards' stores, and weeds and pebbles.
func _a9_town(w: Dictionary, taken: Array[Vector3], free: Callable) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 4133
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	var disc := CylinderMesh.new()
	disc.top_radius = 1.0
	disc.bottom_radius = 1.0
	disc.height = 0.01
	disc.radial_segments = 7
	disc.rings = 1
	mm.mesh = disc
	mm.instance_count = 190
	var tones := [Color("241e17"), Color("2e261c"), Color("29291d"), Color("33291e"), Color("221d18"), Color("2b261f")]
	for i in mm.instance_count:
		var p := Vector3(r.randf_range(-5.9, 5.9), 0.006 + (i % 5) * 0.003, r.randf_range(-7.0, 7.0))
		var sc := r.randf_range(0.2, 0.85)
		mm.set_instance_transform(i, Transform3D(Basis().rotated(Vector3.UP, r.randf() * TAU).scaled(Vector3(sc * r.randf_range(1.0, 1.7), 1.0, sc)), p))
		mm.set_instance_color(i, tones[r.randi() % tones.size()])
	var gmi := MultiMeshInstance3D.new()
	gmi.multimesh = mm
	gmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var gm := StandardMaterial3D.new()
	gm.vertex_color_use_as_albedo = true
	gm.roughness = 1.0
	gmi.material_override = gm
	_root.add_child(gmi)
	var road_x := [tpos(26, 0).x, 0.0, tpos(74, 0).x]
	var road_z := tpos(0, 47).z
	var on_road := func(at: Vector3, m: float) -> bool:
		for x in road_x:
			if absf(at.x - x) < m:
				return true
		return absf(at.z - road_z) < m
	# worn cobbles along the roads, a third of them gone
	var cob := ["path_A", "path_B", "path_C", "path_D"]
	for road in [[Vector2(50, 7), Vector2(50, 111)], [Vector2(18, 47), Vector2(82, 47)], [Vector2(26, 15), Vector2(26, 95)], [Vector2(74, 15), Vector2(74, 95)]]:
		var a := tpos(road[0].x, road[0].y)
		var b := tpos(road[1].x, road[1].y)
		var n := int(a.distance_to(b) / 0.4)
		for j in n:
			if r.randf() < 0.35:
				continue
			_kit_h(_root, cob[r.randi() % cob.size()], a.lerp(b, (j + 0.5) / n) + Vector3(0, 0.03, 0), PI / 2.0 * r.randi_range(0, 3), 0.02)
	for gx in [44, 56]:   # fire baskets burning on the gate posts
		for gy in [4, 114]:
			var top := tpos(gx, gy) + Vector3(0, 1.1, 0)
			_cyl(_root, 0.11, 0.06, 0.08, top + Vector3(0, 0.04, 0), Color("1e1c1c"), 7)
			_cyl(_root, 0.0, 0.07, 0.18, top + Vector3(0, 0.2, 0), Color("ff8a30"), 6).material_override = _mat("flame", Color("ff8a30"), 3.0, true)
	# mausoleums in the empty corners, two obelisks and a short iron fence with a gate before each
	var put := 0
	for cxy in [Vector2(13, 10), Vector2(87, 10), Vector2(13, 108), Vector2(87, 108), Vector2(37, 108), Vector2(63, 10)]:
		var at := tpos(cxy.x, cxy.y)
		if put >= 4 or not free.call(at, 1.25):
			continue
		put += 1
		_kit_h(_root, "kn/crypt-large" if put % 2 else "kn/crypt", at, PI / 4.0, 1.3 if put % 2 else 0.62)
		for side in [-1.0, 1.0]:
			_kit_h(_root, "kn/pillar-obelisk", at + Vector3(0.5, 0, -0.5) * side + Vector3(0.25, 0, 0.25), 0.0, 0.6)
			_kit_h(_root, "kn/iron-fence", at + Vector3(0.62, 0, 0.62) + Vector3(0.36, 0, -0.36) * side, PI / 4.0, 0.36)
		_kit_h(_root, "kn/iron-fence-border-gate", at + Vector3(0.62, 0, 0.62), PI / 4.0, 0.36)
		_kit_h(_root, "kn/urn", at + Vector3(0.45, 0, 0.1), 0.0, 0.2)
		taken.append(at)
	# graves, crosses, urns and a few obelisks in the gaps; stumps
	var marks := ["kn/gravestone-round", "kn/gravestone-cross", "kn/gravestone-bevel", "kn/gravestone-broken", "kn/gravestone-decorative", "kn/cross", "kn/cross-wood", "kn/urn", "kn/gravestone-wide"]
	put = 0
	var graves := 14 + int(((w.get("life", {}) as Dictionary).get("land", {}) as Dictionary).get("graves", 20))   # R112: one for each of yours in the Memorial (up to 40)
	for j in 160 + graves * 2:
		if put >= graves:
			break
		var at := tpos(r.randf_range(9, 91), r.randf_range(8, 110))
		if not free.call(at, 0.85) or on_road.call(at, 0.4):
			continue
		var k: String = marks[r.randi() % marks.size()] if j % 9 else ("kn/pillar-obelisk" if j % 2 else "kn/cross-column")
		var h: float = {"kn/pillar-obelisk": 0.6, "kn/cross-column": 0.5, "kn/urn": 0.2, "kn/cross-wood": 0.4, "kn/gravestone-broken": 0.2}.get(k, 0.32)
		_kit_h(_root, k, at, PI / 4.0 + r.randf_range(-0.25, 0.25), h * r.randf_range(0.85, 1.15))
		taken.append(at)
		put += 1
	# the work yards' stores and scrap beside their buildings
	var stores := {"barrel_small": 0.22, "barrel_large": 0.3, "crates_stacked": 0.36, "box_small": 0.15, "kn/debris-wood": 0.05, "kn/debris": 0.07, "kn/trunk": 0.17}
	var names := stores.keys()
	for pl in w.get("places", []):
		if not (str(pl.k) in WORK) or not pl.b or int(pl.lv) <= 0:
			continue
		var c := tpos(pl.x, pl.y)
		for j in 3:
			var a := PI * 1.25 + (1.0 if j % 2 else -1.0) * r.randf_range(0.8, 1.5)
			var at := c + Vector3(cos(a), 0, sin(a)) * r.randf_range(0.72, 0.9)
			if on_road.call(at, 0.25):
				continue
			var k: String = names[r.randi() % names.size()]
			_kit_h(_root, k, at, r.randf() * TAU, float(stores[k]) * r.randf_range(0.9, 1.1))
	# weeds, pebbles and toadstools on the bare ground
	var weeds := ["Grass_Wispy_Short", "Grass_Common_Short", "Grass_Wispy_Short", "Pebble_Round_1", "Pebble_Square_2", "Mushroom_Common", "Clover_1", "Fern_1"]
	put = 0
	for j in 400:
		if put >= 150:
			break
		var at := Vector3(r.randf_range(-5.6, 5.6), 0, r.randf_range(-6.9, 6.9))
		if not free.call(at, 0.5) or on_road.call(at, 0.24):
			continue
		var k: String = weeds[r.randi() % weeds.size()]
		if _q_h(_root, k, at, r.randf() * TAU, (0.1 if k.begins_with("Grass") or k == "Fern_1" else 0.05) * r.randf_range(0.7, 1.3)) != null:
			put += 1


## The valley: crooked stumps, standing stones and scrap in the woods, crosses and graves by the graveyards and
## shrines, lamp posts at the crossroads, and ruined walls in the open.
func _a9_valley(w: Dictionary, clear: Callable, noise: FastNoiseLite) -> void:
	var r := RandomNumberGenerator.new()
	r.seed = 5717
	var count := {}
	for rd in w.get("roads", []):
		for e in [str(rd[0]), str(rd[1])]:
			count[e] = int(count.get(e, 0)) + 1
	var lit := 0
	for n in w.get("nodes", []):
		var p := vpos(n.x, n.y)
		p.y = _land("h", p.x, p.z)
		var k := str(n.k)
		if n.seen and k in ["grave", "cross", "shrine", "den"]:
			for j in 4:
				var a := PI * 1.25 + (j - 1.5) * 0.7
				var at := p + Vector3(cos(a), 0, sin(a)) * r.randf_range(0.7, 0.95)
				var mark: String = ["kn/cross", "kn/gravestone-cross", "kn/cross-wood", "kn/gravestone-round", "kn/gravestone-broken"][r.randi() % 5]
				_kit_h(_root, mark, at, PI / 4.0 + r.randf_range(-0.3, 0.3), r.randf_range(0.22, 0.32) * (0.6 if mark.ends_with("broken") else 1.0))
		if int(count.get(str(n.id), 0)) >= 3 and k not in ["town", "tower"]:   # a crossroads: a lamp post
			var at2 := p + (Dress.front(-0.76, -0.3) if k == "gate" else Vector3(-0.55, 0, 0.3))
			var yaw := PI / 4.0
			if _kit_h(_root, "kn/lightpost-single", at2, yaw, 0.62) != null:
				_box(_root, Vector3(0.05, 0.06, 0.05), at2 + Vector3(0, 0.52, 0.11).rotated(Vector3.UP, yaw), Color("ffc070")).material_override = _mat("lamp", Color("ffc070"), 2.4, true)
				if lit < 4:
					_light(_root, Color("ffb060"), at2 + Vector3(0, 0.7, 0), 0.7, 2.0)
					lit += 1
	var put := 0
	for j in 600:
		if put >= 70:
			break
		var at := Vector3(r.randf_range(-10.8, 10.8), 0, r.randf_range(-9.3, 9.3))
		if noise.get_noise_2d(at.x, at.z) < 0.05 or not clear.call(at):
			continue
		at.y = _land("h", at.x, at.z)
		var k: String = ["kn/trunk", "kn/rocks-tall", "kn/rocks", "own/log_hollow"][r.randi() % 4]
		var h: float = {"kn/trunk": 0.12, "kn/rocks-tall": 0.26, "kn/rocks": 0.18, "own/log_hollow": 0.19}[k]
		_clear_of_mist(_kit_h(_root, k, at, r.randf() * TAU, h * r.randf_range(0.8, 1.25)))
		put += 1
	put = 0
	for j in 200:   # ruins: a broken wall, a column and its rubble
		if put >= 6:
			break
		var at := Vector3(r.randf_range(-10.0, 10.0), 0, r.randf_range(-8.5, 8.5))
		if noise.get_noise_2d(at.x, at.z) > 0.05 or not clear.call(at) or not clear.call(at + Vector3(0.5, 0, 0.5)) or not clear.call(at - Vector3(0.5, 0, 0.5)):
			continue
		at.y = _land("h", at.x, at.z)
		var yaw := r.randf() * TAU
		_kit_h(_root, "kn/stone-wall-damaged", at, yaw, 0.26)
		_kit_h(_root, "kn/stone-wall-column", at + Vector3(0.4, 0, 0).rotated(Vector3.UP, yaw), yaw, 0.42)
		_kit_h(_root, "kn/debris", at + Vector3(-0.1, 0, 0.3).rotated(Vector3.UP, yaw), r.randf() * TAU, 0.05)
		_kit_h(_root, "kn/pillar-large", at + Vector3(-0.45, 0, 0.15).rotated(Vector3.UP, yaw), 0.0, 0.3 * r.randf_range(0.6, 1.0))
		put += 1
