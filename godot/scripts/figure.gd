extends Node3D
## One fighter on the isometric field, built from simple shapes until real models exist.
## Its look comes from its role (vanguard shield, striker blade, mender staff, reaper scythe, hexer orb), its side,
## its kind (a muted colour of its own) and its rank (bosses are large, elites carry a gold band).

signal clicked(key: String)

const BONE := Color("d9cfb8")
const FOE_RIM := Color("6e2419")
const ALLY_RIM := Color("3f5230")
const GOLD := Color("c9a24a")

var key := ""
var side := "ally"
var data: Dictionary = {}
var down := false
var home := Vector3.ZERO
var facing := 1.0

var _body: Node3D
var _mats: Array[StandardMaterial3D] = []
var _bar_root: Node3D
var _bar_fill: MeshInstance3D
var _bar_ward: MeshInstance3D
var _name_lbl: Label3D
var _intent_lbl: Label3D
var _status_lbl: Label3D
var _hp_lbl: Label3D
var _height := 1.2
var _hover := false


static func kind_color(kind: String, foe: bool) -> Color:
	# A muted, worn colour per kind. Hues between blue and purple are left out: the game keeps those for Rare and Epic items.
	var h := float(abs(kind.hash()) % 1000) / 1000.0
	var hue := fposmod(h * 0.55 + (0.0 if foe else 0.12), 1.0)
	if hue > 0.52 and hue < 0.86:
		hue = fposmod(hue + 0.36, 1.0)
	var s := 0.22 + 0.2 * float(abs(kind.hash() >> 8) % 100) / 100.0
	var v := 0.42 + 0.22 * float(abs(kind.hash() >> 16) % 100) / 100.0
	return Color.from_hsv(hue, s, v)


func _mat(c: Color, emit := 0.0, metal := 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = 0.85
	m.metallic = metal
	if emit > 0.0:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = emit
	_mats.append(m)
	return m


func _part(mesh: Mesh, mat: Material, pos: Vector3, rot := Vector3.ZERO, parent: Node3D = null) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	mi.position = pos
	mi.rotation_degrees = rot
	(parent if parent else _body).add_child(mi)
	return mi


var _sprite: Sprite3D


func build(u: Dictionary, cam_basis: Basis, art: Texture2D = null) -> void:
	data = u
	key = str(u.get("key", ""))
	side = str(u.get("side", "ally"))
	var foe := side == "foe"
	var role := str(u.get("role", "striker"))
	var kind := str(u.get("kind", ""))
	var hero := role == "hero"
	var boss: bool = u.get("boss", false)
	var elite: bool = u.get("elite", false)
	facing = -1.0 if foe else 1.0

	_body = Node3D.new()
	add_child(_body)
	_body.rotation_degrees.y = -90.0 if foe else 90.0   # faces the other side of the field (+X for allies)

	var base_col := kind_color(kind, foe)
	if not foe and not hero:
		base_col = base_col.lerp(BONE, 0.45)   # your dead are bleached
	var skin := _mat(base_col)
	var dark := _mat(base_col.darkened(0.45))
	var rim := _mat(FOE_RIM if foe else ALLY_RIM, 0.15)

	# the ground disc tells the sides apart at a glance
	var disc := CylinderMesh.new()
	disc.top_radius = 0.42
	disc.bottom_radius = 0.46
	disc.height = 0.05
	_part(disc, rim, Vector3(0, 0.03, 0), Vector3.ZERO, self)   # on the ground, not on the body: it stays when the body falls

	if hero:
		var robe := CylinderMesh.new()
		robe.top_radius = 0.12
		robe.bottom_radius = 0.36
		robe.height = 1.05
		_part(robe, _mat(Color("1d2420")), Vector3(0, 0.55, 0))
		var hood := SphereMesh.new()
		hood.radius = 0.19
		hood.height = 0.4
		_part(hood, _mat(Color("161b18")), Vector3(0, 1.18, 0))
		var face := SphereMesh.new()
		face.radius = 0.1
		face.height = 0.2
		_part(face, _mat(Color("9fd6a0"), 2.0), Vector3(0, 1.16, 0.1))
		var staff := CylinderMesh.new()
		staff.top_radius = 0.025
		staff.bottom_radius = 0.03
		staff.height = 1.6
		_part(staff, _mat(Color("3b2f22")), Vector3(0.3, 0.8, 0.1))
		var gem := SphereMesh.new()
		gem.radius = 0.09
		gem.height = 0.18
		_part(gem, _mat(Color("7dff9a"), 4.0), Vector3(0.3, 1.65, 0.1))
		var glow := OmniLight3D.new()
		glow.light_color = Color("7dff9a")
		glow.light_energy = 0.9
		glow.omni_range = 2.2
		glow.position = Vector3(0.3, 1.65, 0.1)
		_body.add_child(glow)
		_height = 1.5
	else:
		var wide := 0.27 if role == "vanguard" else 0.2
		var torso := CapsuleMesh.new()
		torso.radius = wide
		torso.height = 0.95
		_part(torso, skin, Vector3(0, 0.55, 0))
		var head := SphereMesh.new()
		head.radius = 0.15
		head.height = 0.3
		_part(head, dark if foe else skin, Vector3(0, 1.12, 0))
		var eye := SphereMesh.new()
		eye.radius = 0.035
		eye.height = 0.07
		var eye_mat := _mat(Color("ff5a3a") if foe else Color("b8ffb0"), 3.0)
		_part(eye, eye_mat, Vector3(-0.06, 1.15, 0.13))
		_part(eye, eye_mat, Vector3(0.06, 1.15, 0.13))
		match role:
			"vanguard":
				var sh := BoxMesh.new()
				sh.size = Vector3(0.5, 0.65, 0.07)
				_part(sh, _mat(Color("4a4038"), 0.0, 0.4), Vector3(0, 0.6, 0.3))
			"striker":
				var bl := BoxMesh.new()
				bl.size = Vector3(0.05, 0.75, 0.03)
				_part(bl, _mat(Color("8d8a80"), 0.0, 0.8), Vector3(0.28, 0.75, 0.2), Vector3(35, 0, 0))
			"mender":
				var st := CylinderMesh.new()
				st.top_radius = 0.02
				st.bottom_radius = 0.025
				st.height = 1.3
				_part(st, _mat(Color("3b2f22")), Vector3(0.26, 0.65, 0.05))
				var orb := SphereMesh.new()
				orb.radius = 0.07
				orb.height = 0.14
				_part(orb, _mat(Color("e8d27a"), 3.0), Vector3(0.26, 1.33, 0.05))
			"reaper":
				var pole := CylinderMesh.new()
				pole.top_radius = 0.02
				pole.bottom_radius = 0.02
				pole.height = 1.5
				_part(pole, _mat(Color("3b2f22")), Vector3(0.28, 0.75, 0.0), Vector3(0, 0, -12))
				var bladem := BoxMesh.new()
				bladem.size = Vector3(0.05, 0.12, 0.6)
				_part(bladem, _mat(Color("9a968c"), 0.0, 0.8), Vector3(0.43, 1.45, 0.25))
			"hexer":
				var hx := SphereMesh.new()
				hx.radius = 0.1
				hx.height = 0.2
				_part(hx, _mat(Color("c8ff6a"), 3.0), Vector3(0, 1.5, 0.15))
		_height = 1.35
	if elite:
		var band := TorusMesh.new()
		band.inner_radius = 0.2
		band.outer_radius = 0.25
		_part(band, _mat(GOLD, 0.5, 0.9), Vector3(0, 0.98, 0))
	if boss:
		var crown := CylinderMesh.new()
		crown.top_radius = 0.2
		crown.bottom_radius = 0.14
		crown.height = 0.14
		_part(crown, _mat(GOLD, 0.8, 0.9), Vector3(0, 1.3, 0))
		_body.scale = Vector3.ONE * 1.7
		_height *= 1.7
	elif elite:
		_body.scale = Vector3.ONE * 1.12
		_height *= 1.12

	if art:
		# the game's own painting of this creature, standing on its disc like a paper figure on a board
		for c in _body.get_children():
			if c is MeshInstance3D:
				c.visible = false
		var hgt := (1.35 if not hero else 1.5) * _body.scale.y
		_sprite = Sprite3D.new()
		_sprite.texture = art
		_sprite.pixel_size = hgt / float(art.get_height())
		_sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
		_sprite.shaded = false   # readable at a glance; the torches still tint the ground and the discs
		_sprite.modulate = Color(0.92, 0.88, 0.82)
		_sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
		_sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_sprite.position.y = hgt / 2.0 + 0.04
		add_child(_sprite)
		_height = hgt

	# click shape
	var area := Area3D.new()
	var cs := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.45 * _body.scale.x
	shape.height = _height + 0.2
	cs.shape = shape
	cs.position.y = _height * 0.5
	area.add_child(cs)
	area.input_ray_pickable = true
	area.input_event.connect(_on_input)
	area.mouse_entered.connect(func():
		_hover = true
		show_details(true))
	area.mouse_exited.connect(func():
		_hover = false
		show_details(side == "foe" or key == "p"))
	add_child(area)

	_build_overhead(cam_basis)
	refresh(u)


func _build_overhead(cam_basis: Basis) -> void:
	_bar_root = Node3D.new()
	add_child(_bar_root)
	_bar_root.position = Vector3(0, _height + 0.32, 0)
	_bar_root.basis = cam_basis
	var back := QuadMesh.new()
	back.size = Vector2(0.9, 0.09)
	var mb := StandardMaterial3D.new()
	mb.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mb.albedo_color = Color(0.05, 0.04, 0.03, 0.85)
	mb.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mb.no_depth_test = true
	mb.render_priority = 1
	var bmi := MeshInstance3D.new()
	bmi.mesh = back
	bmi.material_override = mb
	_bar_root.add_child(bmi)
	_bar_fill = _bar(Color("a3342a") if side == "foe" else Color("6f8f3c"), 2)
	_bar_ward = _bar(Color("cfc6b0"), 3)
	_bar_ward.position.y = -0.065

	_name_lbl = _label(30, Color("e6dccb"))
	_name_lbl.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	_name_lbl.position = Vector3(0, 0.07, 0)
	_bar_root.add_child(_name_lbl)
	_hp_lbl = _label(24, Color("e6dccb"))
	_hp_lbl.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	_hp_lbl.position = Vector3(0, -0.1, 0)
	_bar_root.add_child(_hp_lbl)
	_status_lbl = _label(24, Color("c9a24a"))
	_status_lbl.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	_status_lbl.position = Vector3(0, -0.27, 0)
	_bar_root.add_child(_status_lbl)
	if side == "foe":
		_intent_lbl = _label(30, Color("ff8f6b"))
		_intent_lbl.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		_intent_lbl.position = Vector3(0, 0.3, 0)
		_bar_root.add_child(_intent_lbl)
	show_details(side == "foe" or key == "p")


func _bar(c: Color, prio: int) -> MeshInstance3D:
	var q := QuadMesh.new()
	q.size = Vector2(0.86, 0.06)
	q.center_offset = Vector3(0.43, 0, 0)   # grows from the left edge
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.no_depth_test = true
	m.render_priority = prio
	var mi := MeshInstance3D.new()
	mi.mesh = q
	mi.material_override = m
	mi.position = Vector3(-0.43, 0, 0.001)
	_bar_root.add_child(mi)
	return mi


func _label(px: int, c: Color) -> Label3D:
	var l := Label3D.new()
	var f: Font = preload("res://scripts/gothic.gd").strong_font()
	if f:
		l.font = f
	l.font_size = px
	l.pixel_size = 0.0062
	l.modulate = c
	l.outline_size = 8
	l.outline_modulate = Color(0, 0, 0, 0.9)
	l.no_depth_test = true
	l.render_priority = 4
	l.outline_render_priority = 3
	l.fixed_size = false
	return l


func refresh(u: Dictionary) -> void:
	data = u
	var hp := float(u.get("hp", 0))
	var mx := maxf(1.0, float(u.get("max", 1)))
	_bar_fill.scale.x = clampf(hp / mx, 0.0, 1.0)
	_bar_fill.visible = hp > 0
	var ward := float(u.get("shield", 0))
	_bar_ward.scale.x = clampf(ward / mx, 0.0, 1.0)
	_bar_ward.visible = ward > 0
	var nm := str(u.get("name", ""))
	if u.get("side", "") == "ally" and u.get("role", "") != "hero":
		nm += "  Lv " + str(u.get("lvl", 0))
	_name_lbl.text = nm
	_hp_lbl.text = "%d / %d" % [int(hp), int(mx)]
	var st: Array = u.get("st", [])
	_status_lbl.text = ", ".join(st.map(func(s): return str(s).capitalize())) if st.size() else ""
	if _intent_lbl:
		var it = u.get("intent")
		var txt := ""
		if u.get("charging", false):
			txt = "Gathering a great blow"
		elif typeof(it) == TYPE_DICTIONARY:
			txt = str(it.get("txt", ""))
		_intent_lbl.text = txt
	if hp <= 0 and not down:
		fall()
	elif hp > 0 and down:
		rise()


func show_details(on: bool) -> void:
	# names and conditions for the foes and you; numbers only while the pointer is on a fighter
	_name_lbl.visible = on
	_status_lbl.visible = on
	_hp_lbl.visible = _hover


func set_highlight(on: bool) -> void:
	for m in _mats:
		m.rim_enabled = on
		m.rim = 1.0
		m.rim_tint = 0.2


func _on_input(_cam: Node, event: InputEvent, _pos: Vector3, _n: Vector3, _idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		clicked.emit(key)


# ---------- motion
func lunge_to(target: Vector3, t := 0.28) -> void:
	var dir := (target - home)
	dir.y = 0
	var to := home + dir.normalized() * minf(dir.length() * 0.45, 1.6)
	var tw := create_tween()
	tw.tween_property(self, "position", to, t * 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "position", home, t * 0.55).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)


func cast() -> void:
	if _sprite:
		var y0 := _height / 2.0 + 0.04
		var tc := create_tween()
		tc.tween_property(_sprite, "position:y", y0 + 0.25, 0.14).set_trans(Tween.TRANS_SINE)
		tc.tween_property(_sprite, "position:y", y0, 0.2).set_trans(Tween.TRANS_SINE)
		return
	var tw := create_tween()
	tw.tween_property(_body, "position:y", 0.25, 0.14).set_trans(Tween.TRANS_SINE)
	tw.tween_property(_body, "position:y", 0.0, 0.2).set_trans(Tween.TRANS_SINE)


func flash(c := Color(1, 0.3, 0.2)) -> void:
	if _sprite:
		_sprite.modulate = Color(1, 1, 1).lerp(c, 0.6) * 1.8
		create_tween().tween_property(_sprite, "modulate", Color(0.92, 0.88, 0.82) if not down else Color(0.35, 0.33, 0.3), 0.3)
	for m in _mats:
		if not m.has_meta("e0"):
			m.set_meta("e0", [m.emission_enabled, m.emission, m.emission_energy_multiplier])
		var e0: Array = m.get_meta("e0")
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = 2.5
		var tw := create_tween()
		tw.tween_property(m, "emission_energy_multiplier", e0[2] if e0[0] else 0.0, 0.3)
		tw.tween_callback(func():
			m.emission_enabled = e0[0]
			m.emission = e0[1]
			m.emission_energy_multiplier = e0[2])
	var sh := create_tween()
	var shaken: Node3D = _sprite if _sprite else _body
	var x0 := shaken.position.x
	sh.tween_property(shaken, "position:x", x0 + 0.08, 0.04)
	sh.tween_property(shaken, "position:x", x0 - 0.08, 0.06)
	sh.tween_property(shaken, "position:x", x0, 0.05)


func fall() -> void:
	down = true
	if _sprite:
		# a painted figure folds down where it stood, darkened
		var tf := create_tween().set_parallel(true)
		tf.tween_property(_sprite, "scale:y", 0.3, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tf.tween_property(_sprite, "position:y", _height * 0.15 + 0.04, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tf.tween_property(_sprite, "modulate", Color(0.35, 0.33, 0.3), 0.4)
		_bar_root.visible = false
		return
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_body, "rotation_degrees:z", 82.0 * facing, 0.45).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	tw.tween_property(_body, "position:y", 0.05, 0.45)
	_bar_root.visible = false


func rise() -> void:
	down = false
	if _sprite:
		var tr := create_tween().set_parallel(true)
		tr.tween_property(_sprite, "scale:y", 1.0, 0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tr.tween_property(_sprite, "position:y", _height / 2.0 + 0.04, 0.45)
		tr.tween_property(_sprite, "modulate", Color(0.92, 0.88, 0.82), 0.45)
		_bar_root.visible = true
		return
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_body, "rotation_degrees:z", 0.0, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(_body, "position:y", 0.0, 0.5)
	_bar_root.visible = true


func emerge() -> void:
	if _sprite:
		var y0 := _height / 2.0 + 0.04
		_sprite.position.y = y0 - 1.6
		create_tween().tween_property(_sprite, "position:y", y0, 0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		return
	_body.position.y = -1.6
	var tw := create_tween()
	tw.tween_property(_body, "position:y", 0.0, 0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func head_point() -> Vector3:
	return global_position + Vector3(0, _height + 0.2, 0)
