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


func _process(dt: float) -> void:
	_t += dt
	_ring.rotation.y += dt
	for i in _bob.size():
		if is_instance_valid(_bob[i]):
			_bob[i].position.y = _bob[i].get_meta("y0", 0.0) + 0.08 * sin(_t * 2.0 + i)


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


func _box(parent: Node3D, size: Vector3, pos: Vector3, c: Color, rot := Vector3.ZERO) -> MeshInstance3D:
	var b := BoxMesh.new()
	b.size = size
	return _mesh(parent, b, pos, _mat("b", c), rot)


func _cyl(parent: Node3D, r_top: float, r_bot: float, h: float, pos: Vector3, c: Color, sides := 12) -> MeshInstance3D:
	var cy := CylinderMesh.new()
	cy.top_radius = r_top
	cy.bottom_radius = r_bot
	cy.height = h
	cy.radial_segments = sides
	return _mesh(parent, cy, pos, _mat("c", c))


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


## Draws the scene the state asks for; rebuilds only when what it shows has changed.
func show_world(w: Dictionary) -> void:
	scene = str(w.get("scene", ""))
	visible = scene == "valley" or scene == "town"
	if not visible:
		_sig = ""
		return
	var sig := JSON.stringify(w)
	if sig == _sig:
		return
	_sig = sig
	for c in _root.get_children():
		c.queue_free()
	_bob.clear()
	_ring.visible = false
	if scene == "valley":
		_valley(w)
	else:
		_town(w)


# ---------------------------------------------------------------- the valley
func vpos(x: float, y: float) -> Vector3:
	return Vector3((x - 50.0) * 0.2, 0, (y - 44.0) * 0.2)


func _valley(w: Dictionary) -> void:
	_rng.seed = 1719
	# the ground: low hills to the north, the river from the east bank down to the south-west
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	var tile := BoxMesh.new()
	tile.size = Vector3(0.98, 0.4, 0.98)
	mm.mesh = tile
	var cols := 22
	var rows := 19
	mm.instance_count = cols * rows
	var i := 0
	for x in cols:
		for z in rows:
			var p := Vector3(x - cols / 2.0 + 0.5, 0, z - rows / 2.0 + 0.5)
			var hill := maxf(0.0, -p.z - 4.0) * 0.12 + 0.05 * sin(p.x * 1.3) * cos(p.z * 0.9)
			p.y = -0.2 + hill
			mm.set_instance_transform(i, Transform3D(Basis(), p))
			var k := _rng.randf_range(0.8, 1.1)
			mm.set_instance_color(i, Color("3a3024").lerp(Color("2a2a1e"), _rng.randf()) * k)
			i += 1
	var ground := MultiMeshInstance3D.new()
	ground.multimesh = mm
	var gm := StandardMaterial3D.new()
	gm.vertex_color_use_as_albedo = true
	gm.roughness = 1.0
	ground.material_override = gm
	_root.add_child(ground)
	var river := [Vector2(100, 44), Vector2(88, 46), Vector2(80, 52), Vector2(70, 56), Vector2(60, 63), Vector2(50, 70), Vector2(35, 79), Vector2(20, 88)]
	for j in river.size() - 1:
		var a: Vector3 = vpos(river[j].x, river[j].y)
		var b: Vector3 = vpos(river[j + 1].x, river[j + 1].y)
		var seg := _box(_root, Vector3(a.distance_to(b) + 0.3, 0.05, 0.55), (a + b) / 2.0 + Vector3(0, 0.03, 0), Color("24302d"))
		seg.material_override = _mat("water", Color("2a3a36"), 0.15)
		seg.rotation.y = -atan2(b.z - a.z, b.x - a.x)

	var nodes := {}
	for n in w.get("nodes", []):
		nodes[str(n.id)] = n
	# roads first, so the places stand on them
	for r in w.get("roads", []):
		var a: Vector3 = vpos(nodes[r[0]].x, nodes[r[0]].y)
		var b: Vector3 = vpos(nodes[r[1]].x, nodes[r[1]].y)
		var both: bool = r[3]
		var road := _box(_root, Vector3(a.distance_to(b), 0.04, 0.16 if int(r[2]) == 1 else 0.1), (a + b) / 2.0 + Vector3(0, 0.02, 0), Color("6b5a43") if both else Color("3f3528"))
		road.rotation.y = -atan2(b.z - a.z, b.x - a.x)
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
		_label(place, str(n.name) + (("  · %d" % int(n.steps)) if int(n.steps) > 0 else ""), Vector3(0, 1.9 if n.k in ["tower", "town"] else 1.3, 0))
		_clickable(place, "vnode", str(n.id))
	# you
	var here: Dictionary = nodes.get(str(w.get("pos", "T")), {})
	if here.size():
		var hp := vpos(here.x, here.y) + Vector3(0.55, 0, 0.45)
		var you := Node3D.new()
		you.position = hp
		_root.add_child(you)
		_cyl(you, 0.08, 0.2, 0.6, Vector3(0, 0.3, 0), Color("1d2420"))
		var head := SphereMesh.new()
		head.radius = 0.11
		head.height = 0.22
		_mesh(you, head, Vector3(0, 0.68, 0), _mat("hood", Color("161b18")))
		var gem := SphereMesh.new()
		gem.radius = 0.07
		gem.height = 0.14
		var g := _mesh(you, gem, Vector3(0, 1.0, 0), _mat("gem", Color("7dff9a"), 4.0))
		g.set_meta("y0", 1.0)
		_bob.append(g)
		_light(you, Color("7dff9a"), Vector3(0, 1.1, 0), 1.0, 2.5)
	var enc = w.get("enc")
	if enc != null and nodes.has(str(enc)):
		var e := vpos(nodes[enc].x, nodes[enc].y) + Vector3(0, 0, 0.8)
		_label(_root, "!", e + Vector3(0, 0.6, 0), Color("ff6a4a"), 48)
	var sel: Dictionary = nodes.get(str(w.get("sel", "")), {})
	if sel.size():
		_ring.position = vpos(sel.x, sel.y) + Vector3(0, 0.06, 0)
		_ring.visible = true


func _landmark(p: Node3D, n: Dictionary) -> void:
	var stone := Color("6e6458")
	var dark := Color("3a332b")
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
		var wm := _box(_root, Vector3(a.distance_to(b) + 0.25, 0.7, 0.25), (a + b) / 2.0 + Vector3(0, 0.35, 0), wall)
		wm.rotation.y = -atan2(b.z - a.z, b.x - a.x)
	for gx in [44, 56]:
		for gy in [4, 114]:
			_cyl(_root, 0.22, 0.26, 1.1, tpos(gx, gy) + Vector3(0, 0.55, 0), Color("4a4036"), 8)
	_light(_root, Color("ffb060"), tpos(50, 4) + Vector3(0, 1.3, 0), 1.2, 4.0)
	_light(_root, Color("ffb060"), tpos(50, 114) + Vector3(0, 1.3, 0), 1.2, 4.0)
	var sel := str(w.get("sel", ""))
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
				_box(p, Vector3(1.0, 0.06, 0.8), Vector3(0, 0.03, 0), Color("3a3127"))
				top = 0.3
			else:
				var h := 0.4 + 0.28 * lv
				_box(p, Vector3(1.0, h, 0.8), Vector3(0, h / 2.0, 0), tint)
				var roof := _cyl(p, 0.0, 0.72, 0.45, Vector3(0, h + 0.22, 0), tint.darkened(0.35), 4)
				roof.rotation_degrees.y = 45
				roof.scale = Vector3(1.0, 1.0, 0.8)
				if k in ["bell", "temple"]:
					_cyl(p, 0.0, 0.16, 0.9, Vector3(0.3, h + 0.5, 0), tint.darkened(0.2), 4)
				var win := QuadMesh.new()
				win.size = Vector2(0.16, 0.2)
				_mesh(p, win, Vector3(0, h * 0.55, 0.41), _mat("win", Color("ffb060") if not pl.dmg else Color("2a1a10"), 1.6, true))
				top = h + 0.7
			if pl.dmg:
				for j in 3:
					var smoke := SphereMesh.new()
					smoke.radius = 0.15 + 0.05 * j
					smoke.height = smoke.radius * 2.0
					var sm := _mat("smoke", Color(0.12, 0.11, 0.1, 0.6))
					sm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
					var s := _mesh(p, smoke, Vector3(0.1 * j, top + 0.2 + 0.3 * j, 0), sm)
					s.set_meta("y0", s.position.y)
					_bob.append(s)
		elif k == "market":
			_cyl(p, 0.75, 0.75, 0.04, Vector3(0, 0.02, 0), Color("5a4e3e"), 24)
			for j in 4:
				var a := j * TAU / 4.0 + 0.4
				_box(p, Vector3(0.32, 0.36, 0.26), Vector3(cos(a) * 0.5, 0.18, sin(a) * 0.5), Color("5c4a36"))
			_light(p, Color("ffc070"), Vector3(0, 0.7, 0), 0.8, 2.2)
		elif k == "pit":
			var ring := TorusMesh.new()
			ring.inner_radius = 0.4
			ring.outer_radius = 0.7
			_mesh(p, ring, Vector3(0, 0.05, 0), _mat("pit", Color("4a3a30")))
			_cyl(p, 0.4, 0.4, 0.02, Vector3(0, 0.0, 0), Color("120c09"), 20)
			_light(p, Color("ff7a40"), Vector3(0, 0.6, 0), 0.9, 2.0)
		else:
			for j in 4:
				_box(p, Vector3(0.9 - j * 0.18, 0.1, 0.24), Vector3(0, 0.05 + j * 0.1, -0.24 + j * 0.16), Color("4a4238"))
		var name := str(pl.name) + ((" %d" % lv) if pl.b else "")
		var col := Color("e6dccb")
		if pl.b and lv <= 0:
			col = Color("8f8676")
		elif pl.dmg or pl.unpaid:
			col = Color("e0705a")
		_label(p, name, Vector3(0, top + 0.35, 0), col, 26)
		if str(pl.badge) != "":
			var bd := SphereMesh.new()
			bd.radius = 0.1
			bd.height = 0.2
			var b := _mesh(p, bd, Vector3(0.55, top + 0.15, 0), _mat("badge", Color("c9a24a"), 3.0))
			b.set_meta("y0", b.position.y)
			_bob.append(b)
		_clickable(p, "tsel", k, 0.7, top + 0.4)
		if k == sel:
			_ring.position = p.position + Vector3(0, 0.05, 0)
			_ring.visible = true
