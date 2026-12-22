extends Node3D
## The two places outside a fight, drawn in 3D from the rules' own tables: the valley map (VALLEY_NODES, VALLEY_ROADS,
## what you have seen and where you stand) and the town plan (TOWN_PLAN, each building's level, a burnt or unpaid
## building, a badge when something waits there). A click presses the same button the web page's map or plan would.

signal picked(a: String, k: String)

const GATE_LIGHT := [Color("d9a050"), Color("c9b080"), Color("ff7a30"), Color("ffd890"), Color("e08a40"), Color("ffcf70"), Color("b0ff90")]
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
var _flick: Array[Node3D] = []   # R112: flames that lick (dress.gd fire)
var _sway: Array[Node3D] = []    # R112: cloth on a pole
var _levels := {}        # building key -> the level (0: burnt) it was last drawn at, to see it rise
const TOWN_X := [26.0, 50.0, 74.0]   # the plan's north-south roads (x), the east-west road is y 47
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
	_live = Node3D.new()
	add_child(_live)
	_party = Node3D.new()
	_party.visible = false
	add_child(_party)
	_folk = Folk.new()
	_folk.world = self
	add_child(_folk)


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
	for i in _dots.size():   # a glint runs along the road you would take
		if is_instance_valid(_dots[i]):
			var k := 0.5 + 0.5 * sin(_t * 4.0 - i * 0.55)
			_dots[i].scale = Vector3.ONE * (0.7 + 0.6 * k)
	for i in _swing.size():
		if is_instance_valid(_swing[i]):
			_swing[i].rotation.x = 0.25 * sin(_t * 1.6 + i)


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


func _clickable(node: Node3D, a: String, k: String, radius := 0.8, height := 1.5) -> void:
	var area := Area3D.new()
	var cs := CollisionShape3D.new()
	var sh := CylinderShape3D.new()
	sh.radius = radius
	sh.height = height
	cs.shape = sh
	cs.position.y = height / 2.0
	area.add_child(cs)
	area.input_event.connect(func(_c, e, _p, _n, _i):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			picked.emit(a, k))
	node.add_child(area)


## Draws the scene the state asks for; rebuilds only when what it shows has changed. party: {hero, army} (R94).
func show_world(w: Dictionary, party := {}) -> void:
	scene = str(w.get("scene", ""))
	visible = scene == "valley" or scene == "town"
	if not visible:
		_sig = ""
		_land_sig = ""
		_folk.clear()
		_pos_id = ""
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
const LAND_STEP := 0.3
const LAND_W := 74
const LAND_D := 64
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
				_kit_h(_root, "own/reeds", p, _rng.randf_range(0, TAU), _rng.randf_range(0.26, 0.42))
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
			var fm := _mat("fog", Color(0.55, 0.55, 0.5, 0.35))
			fm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			_mesh(place, fog, Vector3(0, 0.25, 0), fm)
			if n.scout:
				_label(place, "?", Vector3(0, 0.9, 0), Color("c9a24a"), 44)
				_clickable(place, "vnode", str(n.id))
			continue
		_landmark(place, n)
		Dress.place(self, place, n)
		_label(place, str(n.name) + (("  · %d" % int(n.steps)) if int(n.steps) > 0 else ""), Vector3(0, 1.9 if n.k in ["tower", "town"] else 1.3, 0))
		_clickable(place, "vnode", str(n.id))


## R94: you and your dead on the map, the road to the place picked, the encounter waiting.
func _valley_live(w: Dictionary, party: Dictionary) -> void:
	_clear_live()
	var nodes := {}
	for n in w.get("nodes", []):
		nodes[str(n.id)] = n
	var pos := str(w.get("pos", "T"))
	_build_party(party)
	if nodes.has(pos):
		var to := vpos(nodes[pos].x, nodes[pos].y) + Vector3(0.6, 0, 0.75)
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
		_ring.position = vpos(sel.x, sel.y) + Vector3(0, 0.06, 0)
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


func walking() -> bool:
	return _walk_tw != null and _walk_tw.is_valid() and _walk_tw.is_running()


func _landmark(p: Node3D, n: Dictionary) -> void:
	if Model.kits_on and _kit_landmark(p, n):
		return
	var stone := Color("6e6458")
	var _dark := Color("3a332b")
	match str(n.k):
		"town":
			for j in 5:
				var a := j * TAU / 5.0
				var h := 0.5 + 0.25 * (j % 3)
				_box(p, Vector3(0.38, h, 0.38), Vector3(cos(a) * 0.45, h / 2.0, sin(a) * 0.45), Color("4a4036"))
			_cyl(p, 0.0, 0.18, 1.4, Vector3(0, 0.7, 0), Color("51463b"), 4)
			_light(p, Color("ffb060"), Vector3(0, 1.0, 0), 1.2, 3.0)
		"gate":
			var c: Color = GATE_LIGHT[clampi(int(n.g), 0, 6)]
			_box(p, Vector3(0.18, 0.9, 0.18), Vector3(-0.3, 0.45, 0), stone)
			_box(p, Vector3(0.18, 0.9, 0.18), Vector3(0.3, 0.45, 0), stone)
			_box(p, Vector3(0.85, 0.16, 0.24), Vector3(0, 0.95, 0), stone)
			var glow := QuadMesh.new()
			glow.size = Vector2(0.42, 0.8)
			_mesh(p, glow, Vector3(0, 0.42, 0), _mat("gglow", c, 2.0, true), Vector3(0, 45, 0))
			_light(p, c, Vector3(0, 0.6, 0.3), 1.0, 2.5)
		"tower":
			_cyl(p, 0.28, 0.42, 2.6, Vector3(0, 1.3, 0), Color("3b2a24"), 8)
			var top := _cyl(p, 0.0, 0.34, 0.5, Vector3(0, 2.85, 0), Color("ff4a2a"), 8)
			top.material_override = _mat("hell", Color("ff4a2a"), 2.0)
			_light(p, Color("ff4a2a"), Vector3(0, 2.8, 0), 1.5, 4.0)
		"grave":
			for j in 3:
				_box(p, Vector3(0.14, 0.3 + 0.05 * j, 0.06), Vector3(-0.25 + j * 0.25, 0.17, 0.1 * (j % 2)), stone, Vector3(0, 0, (j - 1) * 6))
		"field":
			for j in 4:
				_box(p, Vector3(0.03, 0.7, 0.03), Vector3(-0.2 + j * 0.13, 0.3, 0.1 * (j % 2)), Color("5a4a35"), Vector3(20 * (j % 2 * 2 - 1), 0, 15))
		"cross":
			_box(p, Vector3(0.06, 0.8, 0.06), Vector3(0, 0.4, 0), Color("5a4a35"))
			_box(p, Vector3(0.45, 0.08, 0.04), Vector3(0.1, 0.7, 0), Color("6b5a43"), Vector3(0, 30, 0))
			_box(p, Vector3(0.45, 0.08, 0.04), Vector3(-0.1, 0.55, 0), Color("6b5a43"), Vector3(0, -40, 0))
		"hermit", "village":
			var count := 1 if n.k == "hermit" else 3
			for j in count:
				var o := Vector3((j - (count - 1) / 2.0) * 0.45, 0, 0.15 * (j % 2))
				_box(p, Vector3(0.35, 0.3, 0.35), o + Vector3(0, 0.15, 0), Color("5c4e3e"))
				var rf := _cyl(p, 0.0, 0.3, 0.28, o + Vector3(0, 0.44, 0), Color("3e2c22"), 4)
				rf.rotation_degrees.y = 45
			if n.k == "village":
				_light(p, Color("ffc070"), Vector3(0, 0.6, 0.4), 0.8, 2.0)
		"stones":
			for j in 9:
				var a := j * TAU / 9.0
				_cyl(p, 0.05, 0.07, 0.35, Vector3(cos(a) * 0.45, 0.17, sin(a) * 0.45), stone, 6)
		"mine":
			var mound := SphereMesh.new()
			mound.radius = 0.55
			mound.height = 0.6
			_mesh(p, mound, Vector3(0, 0.05, 0), _mat("m", Color("4a3f33")))
			_box(p, Vector3(0.3, 0.32, 0.1), Vector3(0, 0.16, 0.45), Color("0d0b09"))
		"gallows":
			_box(p, Vector3(0.06, 1.0, 0.06), Vector3(-0.2, 0.5, 0), Color("4a3a2a"))
			_box(p, Vector3(0.5, 0.06, 0.06), Vector3(0.03, 1.0, 0), Color("4a3a2a"))
			_box(p, Vector3(0.01, 0.3, 0.01), Vector3(0.25, 0.85, 0), Color("8a7a5a"))
		"ford":
			for j in 4:
				_cyl(p, 0.12, 0.14, 0.08, Vector3(-0.35 + j * 0.23, 0.05, 0.06 * (j % 2)), stone, 7)
		"den":
			var den := SphereMesh.new()
			den.radius = 0.5
			den.height = 0.7
			_mesh(p, den, Vector3(0, 0.1, 0), _mat("m", Color("3d352b")))
			var hole := SphereMesh.new()
			hole.radius = 0.18
			hole.height = 0.3
			_mesh(p, hole, Vector3(0, 0.15, 0.38), _mat("m", Color("0a0908")))
		"shrine":
			_cyl(p, 0.04, 0.14, 1.1, Vector3(0, 0.55, 0), Color("5e5a52"), 4)
			var flame := SphereMesh.new()
			flame.radius = 0.08
			flame.height = 0.16
			_mesh(p, flame, Vector3(0, 1.18, 0), _mat("sh", SHRINE_LIGHT, 3.0))
			_light(p, SHRINE_LIGHT, Vector3(0, 1.2, 0), 0.9, 2.2)
		_:
			_box(p, Vector3(0.3, 0.3, 0.3), Vector3(0, 0.15, 0), stone)


# ---------------------------------------------------------------- the town
func tpos(x: float, y: float) -> Vector3:
	return Vector3((x - 50.0) * 0.13, 0, (y - 59.0) * 0.13)


const BUILD_TINT := {"bell": "5a5046", "temple": "5c5650", "war": "4e4438", "altar": "4a3a36", "yard": "47433a",
	"library": "4c4638", "forge": "4a3f36", "apoth": "44483a", "crypt": "3e3a36", "embalm": "4a4038", "ossuary": "58524a", "workshop": "4e4236"}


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
	var wall := Color("3e362d")
	var wl := [[Vector2(6, 4), Vector2(44, 4)], [Vector2(56, 4), Vector2(94, 4)], [Vector2(94, 4), Vector2(94, 114)], [Vector2(56, 114), Vector2(94, 114)], [Vector2(6, 114), Vector2(44, 114)], [Vector2(6, 4), Vector2(6, 114)]]
	for seg in wl:
		var a := tpos(seg[0].x, seg[0].y)
		var b := tpos(seg[1].x, seg[1].y)
		if Model.kits_on and _a9_wall(a, b):
			continue
		var wm := _box(_root, Vector3(a.distance_to(b) + 0.25, 0.7, 0.25), (a + b) / 2.0 + Vector3(0, 0.35, 0), wall)
		wm.rotation.y = -atan2(b.z - a.z, b.x - a.x)
	for gx in [44, 56]:
		for gy in [4, 114]:
			if not Model.kits_on or _kit_h(_root, "own/gate_post", tpos(gx, gy), 0.0, 1.35) == null:
				_cyl(_root, 0.22, 0.26, 1.1, tpos(gx, gy) + Vector3(0, 0.55, 0), Color("4a4036"), 8)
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
			if Model.kits_on and _kit_h(_root, "kn/lightpost-single", at, yaw, 0.95) != null:   # A9: Kenney's lamp post, its lantern lit
				_box(_root, Vector3(0.06, 0.08, 0.06), at + Vector3(0, 0.8, 0.17).rotated(Vector3.UP, yaw), Color("ffc070")).material_override = _mat("lamp", Color("ffc070"), 2.4, true)
			else:
				_cyl(_root, 0.025, 0.035, 0.8, at + Vector3(0, 0.4, 0), Color("1e1e22"), 6)
				_box(_root, Vector3(0.1, 0.12, 0.1), at + Vector3(0, 0.84, 0), Color("ffc070")).material_override = _mat("lamp", Color("ffc070"), 3.0, true)
			if lamp_lit < 6 and j % 3 == 1:
				_light(_root, Color("ffb060"), at + Vector3(0, 1.0, 0), 0.9, 3.0)
				lamp_lit += 1
	for j in 60:
		var at := tpos(_rng.randf_range(9, 91), _rng.randf_range(8, 110))
		if not free.call(at, 1.1) or absf(at.x) < 0.5 or absf(at.z - tpos(0, 47).z) < 0.5:
			continue
		if j % 6 == 0:
			_tree(at)
		elif Model.kits_on and _kit_h(_root, ["gravestone", "gravemarker_A", "gravemarker_B"][j % 3], at, PI / 4.0 + _rng.randf_range(-0.2, 0.2), 0.3) != null:
			pass
		else:
			var g := _box(_root, Vector3(0.2, 0.26, 0.06), at + Vector3(0, 0.13, 0), Color("4e4a44"))
			g.rotation.y = PI / 4.0 + _rng.randf_range(-0.2, 0.2)
		taken.append(at)
	if Model.kits_on:
		_a9_town(w, taken, free)
	Dress.works(self, land)
	for pl in w.get("places", []):
		var p := Node3D.new()
		p.position = tpos(pl.x, pl.y)
		_root.add_child(p)
		var k := str(pl.k)
		var lv := int(pl.lv)
		var top := 0.6
		if pl.b:
			var tint := Color(BUILD_TINT.get(k, "4a4036"))
			if pl.dmg:
				tint = tint.darkened(0.6)
			if lv <= 0:
				# not built: a foundation in the dirt
				if not (Model.kits_on and _kit_h(p, "own/scaffold", Vector3.ZERO, 0.0, 0.7) != null):
					_box(p, Vector3(1.0, 0.06, 0.8), Vector3(0, 0.03, 0), Color("3a3127"))
				top = 0.3
			else:
				var lit: bool = not pl.dmg and not pl.unpaid
				top = _building(p, k, lv, tint, lit)
				var body := p.get_children()
				Dress.level(self, p, k, lv, lit)
				if pl.dmg:   # R112: fire, smoke, rubble and a scaffold, not only soot
					Dress.ruin(self, p, body, top)
				elif pl.unpaid:
					Dress.shut(self, p)
				_risen(p, k, 0 if pl.dmg else lv)
		elif k == "market" and Model.kits_on and _kit_building(p, k, 1, true) > 0.0:
			top = 1.0
		elif k == "market":
			_cyl(p, 0.75, 0.75, 0.04, Vector3(0, 0.02, 0), Color("5a4e3e"), 24)
			for j in 4:
				var a := j * TAU / 4.0 + 0.4
				_box(p, Vector3(0.32, 0.36, 0.26), Vector3(cos(a) * 0.5, 0.18, sin(a) * 0.5), Color("5c4a36"))
			_light(p, Color("ffc070"), Vector3(0, 0.7, 0), 0.8, 2.2)
		elif k == "pit" and Model.kits_on and _kit_h(p, "own/pit", Vector3.ZERO, PI / 4.0, 0.38) != null:
			_light(p, Color("ff7a40"), Vector3(0, 0.6, 0), 0.9, 2.0)
		elif k == "pit":
			var ring := TorusMesh.new()
			ring.inner_radius = 0.4
			ring.outer_radius = 0.7
			_mesh(p, ring, Vector3(0, 0.05, 0), _mat("pit", Color("4a3a30")))
			_cyl(p, 0.4, 0.4, 0.02, Vector3(0, 0.0, 0), Color("120c09"), 20)
			_light(p, Color("ff7a40"), Vector3(0, 0.6, 0), 0.9, 2.0)
		elif Model.kits_on and _kit_h(p, "own/dead_stair", Vector3.ZERO, PI / 4.0, 0.95) != null:
			top = 0.95
		else:
			for j in 4:
				_box(p, Vector3(0.9 - j * 0.18, 0.1, 0.24), Vector3(0, 0.05 + j * 0.1, -0.24 + j * 0.16), Color("4a4238"))
		var label := str(pl.name) + ((" %d" % lv) if pl.b else "")
		var col := Color("e6dccb")
		if pl.b and lv <= 0:
			col = Color("8f8676")
		elif pl.dmg or pl.unpaid:
			col = Color("e0705a")
		_label(p, label, Vector3(0, top + 0.35, 0), col, 26)
		if str(pl.badge) != "":
			var bd := SphereMesh.new()
			bd.radius = 0.1
			bd.height = 0.2
			var b := _mesh(p, bd, Vector3(0.55, top + 0.15, 0), _mat("badge", Color("c9a24a"), 3.0))
			b.set_meta("y0", b.position.y)
			_bob.append(b)
		_clickable(p, "tsel", k, 0.7, top + 0.4)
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
	if _town_at.has(sel):
		_ring.position = _town_at[sel] + Vector3(0, 0.05, 0)
		_ring.visible = true
	var life: Dictionary = w.get("life", {})
	var land: Dictionary = life.get("land", {})
	var folk: Dictionary = (life.get("folk", {}) as Dictionary).duplicate()
	folk["siege"] = land.get("siege", {})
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
func _prism(parent: Node3D, size: Vector3, pos: Vector3, c: Color, roty := 0.0) -> MeshInstance3D:
	var pm := PrismMesh.new()
	pm.size = size
	return _mesh(parent, pm, pos, _mat("pr", c), Vector3(0, roty, 0))


func _win(parent: Node3D, pos: Vector3, size: Vector2, lit: bool, c := Color("ffb060"), roty := 0.0) -> void:
	var q := QuadMesh.new()
	q.size = size
	_mesh(parent, q, pos, _mat("win", c if lit else Color("1a120c"), 1.8 if lit else 0.0, true), Vector3(0, roty, 0))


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


func _building(p: Node3D, k: String, lv: int, tint: Color, lit: bool) -> float:
	if Model.kits_on and KIT_BUILD.has(k):
		var top := _kit_building(p, k, lv, lit)
		if top > 0.0:
			return top
	var h := 0.4 + 0.28 * lv
	var dark := tint.darkened(0.35)
	var roof := tint.darkened(0.5)
	var bone := Color("cfc6ae")
	match k:
		"bell":
			# a square tower with an open belfry, the bell inside, a spire on top
			var th := h * 1.6
			_box(p, Vector3(0.6, th, 0.6), Vector3(0, th / 2.0, 0), tint)
			for x in [-0.25, 0.25]:
				for z in [-0.25, 0.25]:
					_box(p, Vector3(0.1, 0.45, 0.1), Vector3(x, th + 0.22, z), tint)
			_box(p, Vector3(0.7, 0.08, 0.7), Vector3(0, th + 0.48, 0), dark)
			var bell := _cyl(p, 0.08, 0.17, 0.26, Vector3(0, th + 0.25, 0), Color("8a6a3a"), 10)
			_swing.append(bell)
			_cyl(p, 0.0, 0.42, 0.9, Vector3(0, th + 0.97, 0), roof, 4).rotation_degrees.y = 45
			for j in lv:
				_win(p, Vector3(0, 0.3 + j * th / (lv + 1), 0.305), Vector2(0.1, 0.16), lit and j % 2 == 0)
			return th + 1.4
		"temple":
			# a nave with a steep roof, a gable with a rose window, buttresses down its sides
			_box(p, Vector3(0.8, h, 1.2), Vector3(0, h / 2.0, 0), tint)
			_prism(p, Vector3(0.9, 0.55, 1.25), Vector3(0, h + 0.27, 0), roof)
			for z in [-0.4, 0.0, 0.4]:
				for x in [-0.45, 0.45]:
					_box(p, Vector3(0.1, h * 0.8, 0.12), Vector3(x, h * 0.4, z), dark)
			var rose := _cyl(p, 0.13, 0.13, 0.02, Vector3(0, h * 0.75, 0.61), Color("ff7040"), 12)
			rose.rotation_degrees.x = 90
			rose.material_override = _mat("rose", Color("e06a3a") if lit else Color("2a1810"), 2.0 if lit else 0.0, true)
			_win(p, Vector3(0, h * 0.3, 0.61), Vector2(0.18, 0.3), false)
			_box(p, Vector3(0.05, 0.4, 0.05), Vector3(0, h + 0.75, 0.5), dark)
			_box(p, Vector3(0.22, 0.05, 0.05), Vector3(0, h + 0.85, 0.5), dark)
			return h + 1.0
		"war":
			# the war tent: a canvas pyramid, a banner pole, a table of maps under an awning
			var _tent := _cyl(p, 0.0, 0.65, 0.5 + 0.15 * lv, Vector3(0, (0.5 + 0.15 * lv) / 2.0, 0), Color("6a3a2a"), 6)
			_box(p, Vector3(0.03, 1.3 + 0.15 * lv, 0.03), Vector3(0.0, (1.3 + 0.15 * lv) / 2.0, 0), Color("2a2018"))
			var flag := _box(p, Vector3(0.32, 0.2, 0.01), Vector3(0.17, 1.2 + 0.15 * lv, 0), Color("8a2020"))
			flag.set_meta("y0", flag.position.y)
			_box(p, Vector3(0.5, 0.04, 0.3), Vector3(0.55, 0.3, 0.45), Color("4a3524"))
			_box(p, Vector3(0.4, 0.01, 0.24), Vector3(0.55, 0.325, 0.45), Color("c8b890"))
			_win(p, Vector3(0, 0.18, 0.56), Vector2(0.18, 0.3), lit, Color("ffb060"), 0.0)
			return 1.5 + 0.15 * lv
		"altar":
			# stepped stones up to a black monolith, candles burning violet
			for s in 3:
				_box(p, Vector3(1.0 - s * 0.25, 0.12, 1.0 - s * 0.25), Vector3(0, 0.06 + s * 0.12, 0), tint if s % 2 == 0 else dark)
			var mono := 0.5 + 0.2 * lv
			_box(p, Vector3(0.22, mono, 0.12), Vector3(0, 0.36 + mono / 2.0, -0.1), Color("1a1418"))
			if lit:
				_box(p, Vector3(0.04, mono * 0.7, 0.01), Vector3(0, 0.36 + mono / 2.0, -0.035), Color("b070ff")).material_override = _mat("rune", Color("b070ff"), 2.5, true)
			for j in 4:
				var a := TAU * j / 4.0 + 0.78
				_cyl(p, 0.025, 0.025, 0.12, Vector3(cos(a) * 0.38, 0.18, sin(a) * 0.38), Color("d8cfb4"), 6)
				_sphere(p, 0.025, 0.05, Vector3(cos(a) * 0.38, 0.27, sin(a) * 0.38), _mat("vfl", Color("c090ff"), 3.0, true))
			_light(p, Color("a070ff"), Vector3(0, 0.6, 0.3), 0.8, 2.0)
			return 0.4 + mono
		"yard":
			# the charnel yard: a low paling around heaps of bones and a cart
			for side in 4:
				var a := side * PI / 2.0
				var c := Vector3(cos(a), 0, sin(a)) * 0.5
				var post := 8
				for j in post:
					var t := (j - (post - 1) / 2.0) / post
					var at := c + Vector3(-sin(a), 0, cos(a)) * t
					_box(p, Vector3(0.04, 0.3, 0.04), at + Vector3(0, 0.15, 0), Color("3a2c20"))
			for j in 2 + lv:
				_sphere(p, 0.14 + _rng.randf() * 0.06, 0.16, Vector3(_rng.randf_range(-0.3, 0.3), 0.04, _rng.randf_range(-0.3, 0.3)), _mat("bone", bone))
			_box(p, Vector3(0.35, 0.12, 0.22), Vector3(0.2, 0.14, 0.28), Color("4a3524"))
			for z in [0.16, 0.4]:
				var wh := _cyl(p, 0.08, 0.08, 0.03, Vector3(0.2, 0.08, z), Color("2a2018"), 10)
				wh.rotation_degrees.x = 90
			return 0.7
		"library":
			# a hall of tall lit windows and a round reading tower with a cone roof
			_box(p, Vector3(1.1, h, 0.7), Vector3(-0.1, h / 2.0, 0), tint)
			_prism(p, Vector3(1.2, 0.35, 0.75), Vector3(-0.1, h + 0.17, 0), roof, deg_to_rad(90.0) * 0.0)
			for j in 3:
				_win(p, Vector3(-0.45 + j * 0.3, h * 0.5, 0.355), Vector2(0.12, h * 0.55), lit, Color("ffcf80"))
			var tw := h + 0.4
			_cyl(p, 0.22, 0.24, tw, Vector3(0.5, tw / 2.0, -0.1), tint.lightened(0.05), 12)
			_cyl(p, 0.0, 0.3, 0.5, Vector3(0.5, tw + 0.25, -0.1), roof, 12)
			_win(p, Vector3(0.5, tw * 0.75, 0.13), Vector2(0.08, 0.14), lit, Color("ffcf80"))
			return tw + 0.6
		"forge":
			# a low smithy, a wide chimney with fire at its mouth and smoke, an anvil at the door
			_box(p, Vector3(1.0, h * 0.8, 0.8), Vector3(0, h * 0.4, 0), tint)
			_prism(p, Vector3(1.1, 0.3, 0.85), Vector3(0, h * 0.8 + 0.15, 0), roof)
			var ch := h + 0.6
			_box(p, Vector3(0.3, ch, 0.3), Vector3(0.32, ch / 2.0, -0.2), dark)
			if lit:
				_box(p, Vector3(0.22, 0.04, 0.22), Vector3(0.32, ch + 0.01, -0.2), Color("ff6a20")).material_override = _mat("ember", Color("ff6a20"), 4.0, true)
				_smoke(p, Vector3(0.32, ch + 0.1, -0.2), Color(0.25, 0.22, 0.2, 1.0), 6 + lv * 2)
				_win(p, Vector3(-0.15, h * 0.3, 0.405), Vector2(0.3, h * 0.45), true, Color("ff7a30"))
				_light(p, Color("ff7a30"), Vector3(-0.15, 0.4, 0.7), 1.0, 2.2)
			_box(p, Vector3(0.18, 0.1, 0.1), Vector3(0.3, 0.2, 0.6), Color("2a2a2e"))
			_box(p, Vector3(0.08, 0.14, 0.08), Vector3(0.3, 0.08, 0.6), Color("2a2a2e"))
			return ch + 0.5
		"apoth":
			# a crooked cottage with green-lit windows, a cauldron steaming at the door
			_box(p, Vector3(0.8, h, 0.7), Vector3(0, h / 2.0, 0), tint, Vector3(0, 0, 2))
			_prism(p, Vector3(0.95, 0.5, 0.8), Vector3(0, h + 0.25, 0), roof).rotation_degrees.z = -3
			_win(p, Vector3(-0.2, h * 0.55, 0.355), Vector2(0.14, 0.16), lit, Color("80ff90"))
			_win(p, Vector3(0.2, h * 0.55, 0.355), Vector2(0.14, 0.16), lit, Color("80ff90"))
			_cyl(p, 0.16, 0.12, 0.16, Vector3(0.35, 0.08, 0.55), Color("1e1e22"), 10)
			if lit:
				_cyl(p, 0.14, 0.14, 0.01, Vector3(0.35, 0.165, 0.55), Color("70ff80"), 10).material_override = _mat("brew", Color("70ff80"), 3.0, true)
				_smoke(p, Vector3(0.35, 0.2, 0.55), Color(0.5, 0.9, 0.55, 1.0), 6)
				_light(p, Color("70ff80"), Vector3(0.35, 0.5, 0.6), 0.6, 1.6)
			for j in 3:
				_cyl(p, 0.03, 0.03, 0.08, Vector3(-0.3 + j * 0.12, h * 0.85, 0.37), [Color("40a050"), Color("a04040"), Color("4060a0")][j], 6)
			return h + 0.8
		"crypt":
			# a mausoleum half in the ground: a pediment on columns, steps going down into the dark
			_box(p, Vector3(1.0, h * 0.7, 0.8), Vector3(0, h * 0.35, -0.1), tint)
			_prism(p, Vector3(1.1, 0.3, 0.9), Vector3(0, h * 0.7 + 0.15, -0.1), roof)
			for x in [-0.35, 0.35]:
				_cyl(p, 0.06, 0.07, h * 0.7, Vector3(x, h * 0.35, 0.33), tint.lightened(0.1), 8)
			_box(p, Vector3(0.4, h * 0.55, 0.02), Vector3(0, h * 0.27, 0.31), Color("060504"))
			for s in 3:
				_box(p, Vector3(0.5, 0.04, 0.12), Vector3(0, 0.02 + s * 0.04, 0.6 - s * 0.1), dark)
			if lit:
				_win(p, Vector3(0, 0.05, 0.32), Vector2(0.36, 0.06), true, Color("8fd0b0"))
			return h + 0.5
		"embalm":
			# a flat-roofed house with a stone porch and vats of brine outside
			_box(p, Vector3(0.95, h, 0.75), Vector3(0, h / 2.0, 0), tint)
			_box(p, Vector3(1.05, 0.08, 0.85), Vector3(0, h + 0.04, 0), roof)
			for x in [-0.32, 0.32]:
				_win(p, Vector3(x, h * 0.6, 0.38), Vector2(0.14, 0.18), lit, Color("ffd090"))
			for j in mini(lv, 3):
				_cyl(p, 0.11, 0.11, 0.22, Vector3(-0.35 + j * 0.27, 0.11, 0.58), Color("4a3a2a"), 10)
				_cyl(p, 0.09, 0.09, 0.01, Vector3(-0.35 + j * 0.27, 0.225, 0.58), Color("5a6a4a"), 10)
			return h + 0.5
		"ossuary":
			# a round house of bones: a drum wall with a dome, a skull over the door
			_cyl(p, 0.48, 0.5, h, Vector3(0, h / 2.0, 0), tint, 16)
			_sphere(p, 0.5, 0.6, Vector3(0, h, 0), _mat("dome", tint.lightened(0.1)))
			_sphere(p, 0.07, 0.12, Vector3(0, h + 0.32, 0), _mat("bone", bone))
			_sphere(p, 0.08, 0.13, Vector3(0, h * 0.8, 0.49), _mat("bone", bone))
			_win(p, Vector3(0, h * 0.35, 0.505), Vector2(0.18, h * 0.45), lit, Color("ffb060"))
			for j in 6:
				var a := TAU * j / 6.0
				_sphere(p, 0.04, 0.07, Vector3(cos(a) * 0.5, h * 0.92, sin(a) * 0.5), _mat("bone", bone))
			return h + 0.7
		"workshop":
			# a long shed with a crane arm and stacks of bone and timber
			_box(p, Vector3(1.1, h * 0.8, 0.7), Vector3(-0.05, h * 0.4, 0), tint)
			_prism(p, Vector3(1.2, 0.32, 0.75), Vector3(-0.05, h * 0.8 + 0.16, 0), roof)
			_win(p, Vector3(-0.3, h * 0.45, 0.355), Vector2(0.3, h * 0.4), lit, Color("ffb060"))
			var cr := h + 0.5
			_box(p, Vector3(0.06, cr, 0.06), Vector3(0.6, cr / 2.0, 0.3), Color("3a2c20"))
			_box(p, Vector3(0.6, 0.05, 0.05), Vector3(0.38, cr, 0.3), Color("3a2c20"), Vector3(0, 0, -8))
			_box(p, Vector3(0.01, 0.35, 0.01), Vector3(0.12, cr - 0.17, 0.3), Color("1a1a1a"))
			for j in 3:
				_box(p, Vector3(0.5, 0.05, 0.05), Vector3(0.1, 0.03 + j * 0.05, 0.6), Color("5a4430") if j % 2 else bone)
			return cr + 0.4
	# anything else: the old house with a pitched roof
	_box(p, Vector3(1.0, h, 0.8), Vector3(0, h / 2.0, 0), tint)
	var rf := _cyl(p, 0.0, 0.72, 0.45, Vector3(0, h + 0.22, 0), roof, 4)
	rf.rotation_degrees.y = 45
	rf.scale = Vector3(1.0, 1.0, 0.8)
	_win(p, Vector3(0, h * 0.55, 0.41), Vector2(0.16, 0.2), lit)
	return h + 0.7


func _tree(at: Vector3) -> void:
	if Model.kits_on and _kit_h(_root, ["Tree_Bare_1_A_Color1", "Tree_Bare_2_A_Color1", "Tree_Bare_1_B_Color1"][_rng.randi() % 3], at, _rng.randf_range(0, TAU), _rng.randf_range(0.9, 1.5)) != null:
		return
	var t := Node3D.new()
	t.position = at
	t.rotation.y = _rng.randf_range(0, TAU)
	_root.add_child(t)
	var h := _rng.randf_range(0.9, 1.5)
	_cyl(t, 0.03, 0.07, h, Vector3(0, h / 2.0, 0), Color("2a241e"), 6)
	for j in 4:
		var b := Node3D.new()
		b.position = Vector3(0, h * _rng.randf_range(0.5, 0.9), 0)
		b.rotation = Vector3(0, TAU * j / 4.0, _rng.randf_range(0.6, 1.0))
		t.add_child(b)
		var ln := _rng.randf_range(0.3, 0.5)
		_cyl(b, 0.01, 0.025, ln, Vector3(0, ln / 2.0, 0), Color("2a241e"), 5)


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
	if Model.kits_on:   # Q1: grass, ferns and toadstools on open ground; more by the river and in the woods' edge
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
			if _q_h(_root, k, at, _rng.randf_range(0, TAU), hh * _rng.randf_range(0.7, 1.3)) != null:
				put += 1
	if Model.kits_on:
		_a9_valley(w, clear, noise)
	# mist: soft pale puffs drifting slowly over the low ground
	var mist := CPUParticles3D.new()
	mist.amount = 60
	mist.lifetime = 14.0
	mist.preprocess = 14.0
	mist.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	mist.emission_box_extents = Vector3(10.5, 0.1, 9.0)
	mist.position = Vector3(0, 0.25, 1.0)
	mist.direction = Vector3(1, 0, 0.2)
	mist.spread = 30.0
	mist.gravity = Vector3.ZERO
	mist.initial_velocity_min = 0.08
	mist.initial_velocity_max = 0.18
	mist.scale_amount_min = 0.8
	mist.scale_amount_max = 1.8
	var q := QuadMesh.new()
	q.size = Vector2(1.4, 0.5)
	var qm := StandardMaterial3D.new()
	qm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	qm.albedo_color = Color(0.62, 0.66, 0.64, 0.16)
	var soft := GradientTexture2D.new()   # a soft round puff, clear at its edge
	soft.fill = GradientTexture2D.FILL_RADIAL
	soft.fill_from = Vector2(0.5, 0.5)
	soft.fill_to = Vector2(1.0, 0.5)
	soft.width = 64
	soft.height = 64
	var sg := Gradient.new()
	sg.set_color(0, Color(1, 1, 1, 1))
	sg.set_color(sg.get_point_count() - 1, Color(1, 1, 1, 0))
	soft.gradient = sg
	qm.albedo_texture = soft
	qm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	qm.vertex_color_use_as_albedo = true
	qm.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	qm.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	q.material = qm
	mist.mesh = q
	var fade := Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 0))
	fade.add_point(0.3, Color(1, 1, 1, 1))
	fade.add_point(0.7, Color(1, 1, 1, 1))
	fade.set_color(fade.get_point_count() - 1, Color(1, 1, 1, 0))
	mist.color_ramp = fade
	_root.add_child(mist)


# ---------------------------------------------------------------- A3: the packs' buildings, trees and stones
static var _kit_tall := {}   # prop name -> its height as built


## A pack prop scaled to stand `h` tall (null when the pack is missing).
func _kit_h(parent: Node3D, kit: String, at: Vector3, yaw: float, h: float) -> Node3D:
	var n := KayKit.prop(kit)
	if n == null:
		return null
	if not _kit_tall.has(kit):
		var ab := AABB()
		var first := true
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			var a: AABB = mi.transform * mi.mesh.get_aabb()
			ab = a if first else ab.merge(a)
			first = false
		_kit_tall[kit] = maxf(0.05, ab.size.y)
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
## height of its top (0 when the pack is missing).
func _kit_building(p: Node3D, k: String, lv: int, lit: bool) -> float:
	var h: float = float(KIT_BUILD[k][1]) * (0.8 + 0.08 * clampi(lv, 1, 5))
	var n := _kit_h(p, KIT_BUILD[k][0], Vector3.ZERO, PI / 4.0, h)
	if n == null:
		return 0.0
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



## A4: the valley's places from the packs: a stone arch over each gate's glow, houses for hamlets, a mine, a ring of
## stones, a battlefield, the gallows, the Hell Tower. False when nothing fits.
func _kit_landmark(p: Node3D, n: Dictionary) -> bool:
	var k := str(n.k)
	match k:
		"town":
			if _kit_h(p, "crypt", Vector3(0, 0, -0.1), PI / 4.0, 1.0) == null:
				return false
			_kit_h(p, "own/bell_tower", Vector3(0.55, 0, 0.2), PI / 4.0, 1.25)
			_light(p, Color("ffb060"), Vector3(0, 1.0, 0.5), 1.2, 3.0)
		"gate":
			var c: Color = GATE_LIGHT[clampi(int(n.g), 0, 6)]
			if _kit_h(p, "arch_gate", Vector3.ZERO, PI / 4.0, 1.05) == null:
				return false
			var glow := QuadMesh.new()
			glow.size = Vector2(0.42, 0.72)
			_mesh(p, glow, Vector3(0, 0.38, 0), _mat("gglow", c, 2.0, true), Vector3(0, 45, 0))
			_light(p, c, Vector3(0, 0.6, 0.3), 1.0, 2.5)
		"grave":
			for j in 3:
				_kit_h(p, ["gravestone", "gravemarker_A", "grave_A"][j], Vector3(-0.28 + j * 0.28, 0, 0.1 * (j % 2)), PI / 4.0 + (j - 1) * 0.1, 0.32)
		"cross":
			if _kit_h(p, "gravemarker_B", Vector3.ZERO, PI / 4.0, 0.7) == null:
				return false
		"hermit":
			if _kit_h(p, "own/house", Vector3.ZERO, PI / 4.0, 0.7) == null:
				return false
		"village":
			if str((n.get("st", {}) as Dictionary).get("vil", "")) == "gone":   # R112: nobody left: roofs fallen in, no light
				if _kit_h(p, "own/ruin", Vector3(-0.4, 0, 0), PI / 4.0, 0.42) == null:
					return false
				_kit_h(p, "own/ruin", Vector3(0.35, 0, -0.15), PI, 0.36)
				_kit_h(p, "own/well", Vector3(0.05, 0, 0.4), 0.0, 0.4)
				return true
			if _kit_h(p, "own/house", Vector3(-0.4, 0, 0), PI / 4.0, 0.65) == null:
				return false
			_kit_h(p, "own/house_tall", Vector3(0.35, 0, -0.15), PI / 4.0, 0.7)
			_kit_h(p, "own/well", Vector3(0.05, 0, 0.4), 0.0, 0.4)
			_light(p, Color("ffc070"), Vector3(0, 0.6, 0.4), 0.8, 2.0)
		"stones":
			return _kit_h(p, "own/stone_ring", Vector3.ZERO, 0.0, 0.46) != null
		"mine":
			if _kit_h(p, "own/mine", Vector3.ZERO, PI / 4.0, 0.8) == null:
				return false
		"ford":
			for x in [-0.3, 0.28]:
				_kit_h(p, "own/stepping_stones", Vector3(x, 0, 0.05), 0.2 + x, 0.09)
			_kit_h(p, "own/reeds", Vector3(-0.55, 0, 0.35), 0.0, 0.4)
		"den":
			return _kit_h(p, "own/den", Vector3.ZERO, PI / 4.0, 0.62) != null
		"field":
			return _kit_h(p, "own/battlefield", Vector3.ZERO, PI / 4.0, 0.85) != null
		"gallows":
			return _kit_h(p, "own/gallows", Vector3.ZERO, PI / 4.0, 1.0) != null
		"tower":
			if _kit_h(p, "own/hell_tower", Vector3.ZERO, PI / 4.0, 3.2) == null:
				return false
			_light(p, Color("ff4a2a"), Vector3(0, 2.8, 0), 1.5, 4.0)
		"shrine":
			if _kit_h(p, "shrine_candles", Vector3.ZERO, PI / 4.0, 0.9) == null:
				return false
			_light(p, SHRINE_LIGHT, Vector3(0, 1.0, 0), 0.9, 2.2)
		_:
			return false
	return true


# ---------------------------------------------------------------- A9: richer low-poly scenes
## The town's wall, piece by piece (a tower every third, some breached). False when its model is missing.
func _a9_wall(a: Vector3, b: Vector3) -> bool:
	if not KayKit.has_prop("kn/stone-wall"):
		return false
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
	return true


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
			var at2 := p + Vector3(-0.55, 0, 0.3)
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
		var k: String = ["kn/trunk", "kn/rocks-tall", "kn/rocks", "kn/rocks-tall"][r.randi() % 4]
		var h: float = {"kn/trunk": 0.12, "kn/rocks-tall": 0.26, "kn/rocks": 0.18}[k]
		_kit_h(_root, k, at, r.randf() * TAU, h * r.randf_range(0.8, 1.25))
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
