extends Node3D
## One fighter on the isometric field: a body built in code (model.gd: its plan from the creature's material, its
## weapon from its role, its colour from its kind) or, with the Paintings style, the game's own painting of it standing
## like a paper figure. Its side shows in its disc and its eyes; bosses are large and crowned, elites wear a gold torc.

signal clicked(key: String)
signal hovered(key: String, on: bool)

const BONE := Color("d9cfb8")
const GOLD := Color("c9a24a")
const RIM_ALLY := Color("6f9a46")
const RIM_FOE := Color("c0402e")
const RIM_HERO := Color("d8b04a")
const Model = preload("res://scripts/model.gd")
const Gothic = preload("res://scripts/gothic.gd")

var key := ""
var side := "ally"
var data: Dictionary = {}
var down := false
var home := Vector3.ZERO:
	set(v):   # a step still on its way back to the old place must not end there
		if v != home and _move_tw and _move_tw.is_valid():
			_move_tw.kill()
		home = v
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
var _plate: MeshInstance3D
var _rim: MeshInstance3D
var _rim_mat: StandardMaterial3D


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
var _rig: Model
var _col := Color()
var _foe := false


func _make_rig() -> void:
	_rig = Model.new()
	_rig.build(data, _col, _foe)
	_body.add_child(_rig)
	_mats.append_array(_rig.mats)
	_height = _rig.height * _body.scale.y
	_rig.set_ready(not _yard)   # R110: in a fight it holds its stance


func _new_rig() -> void:
	for m in _rig.mats:
		_mats.erase(m)
	_rig.queue_free()
	_make_rig()


## R117: its body alone, without disc, ring and bar: it has no place in the line yet (raising.gd).
func bare(on: bool) -> void:
	for n in [_plate, _rim, _bar_root]:
		n.visible = not on


## Faces its own way again: at once, or in a moment.
func face_front(now: bool) -> void:
	_stop_turning()
	if now:
		_body.rotation_degrees.y = _yaw
	else:
		_turn_tw = create_tween()
		_turn_tw.tween_property(_body, "rotation_degrees:y", _short_way(_yaw), 0.25).set_trans(Tween.TRANS_SINE)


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
	_yaw = -58.0 if foe else 58.0
	_body.rotation_degrees.y = _yaw   # faces the other side of the field, turned a little to the viewer

	# the creature's own colour from the web game's MAT table (a made-up muted one if it has none)
	var m: Array = u.get("mat", [])
	var base_col := Color(str(m[1])) if m.size() > 1 else kind_color(kind, foe)
	if not foe and not hero:
		base_col = base_col.lerp(BONE, 0.35)   # your dead are bleached

	# the ground disc tells the sides apart at a glance: R101 a dark plate with a lit rim (green yours, red theirs,
	# gold the necromancer), which reads on any floor without hiding the feet
	var disc := CylinderMesh.new()
	disc.top_radius = 0.42
	disc.bottom_radius = 0.46
	disc.height = 0.04
	var plate := _mat(Color(0.06, 0.05, 0.045))
	plate.roughness = 1.0
	_plate = _part(disc, plate, Vector3(0, 0.025, 0), Vector3.ZERO, self)   # on the ground, not on the body: it stays when the body falls
	var ring := TorusMesh.new()
	ring.inner_radius = 0.39
	ring.outer_radius = 0.47
	ring.rings = 28
	ring.ring_segments = 6
	_rim_mat = _mat(RIM_HERO if hero else (RIM_FOE if foe else RIM_ALLY), 1.4)
	_rim_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_rim = _part(ring, _rim_mat, Vector3(0, 0.05, 0), Vector3.ZERO, self)
	_rim.scale = Vector3(1, 0.35, 1)
	_mats.erase(plate)   # a hit lights the body, not the ground under it
	_mats.erase(_rim_mat)

	_col = base_col
	_foe = foe
	if art == null:
		_make_rig()
	# an army is six at most, each worth two or more of the foes, and they look it; a raised boss is a head taller than
	# its fellows, not twice their size
	var bs := 1.0 if foe or hero else 1.14
	if boss:
		bs *= 1.7 if foe else 1.25
	elif elite:
		bs *= 1.12
	if bs != 1.0:
		_body.scale = Vector3.ONE * bs
		_height *= bs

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
	area.mouse_entered.connect(hover.bind(true))
	area.mouse_exited.connect(hover.bind(false))
	add_child(area)

	_build_overhead(cam_basis)
	refresh(u)


func hover(on: bool) -> void:   # the pointer, or a controller's frame, is on it
	_hover = on
	show_details(on or side == "foe" or key == "p")
	hovered.emit(key, on)


## R101: the bars and signs turned to a new camera (the fight's lens looks from the front, the yard's from the corner).
func face(cam_basis: Basis) -> void:
	if _bar_root:
		_bar_root.basis = cam_basis


func _build_overhead(cam_basis: Basis) -> void:
	_bar_root = Node3D.new()
	add_child(_bar_root)
	_bar_root.position = Vector3(0, _height + 0.32 + (_rig.over * _body.scale.y if _rig else 0.0), 0)
	_bar_root.basis = cam_basis
	# R101: your dead carry a shorter bar than the foes and the necromancer, so a full army's bars do not run together
	_bw = 0.9 if side == "foe" or key == "p" else 0.64
	if data.get("boss", false) and side == "foe":
		_bw = 1.7   # R115: a boss's life is the fight's own clock: long enough to read from anywhere
	var back := QuadMesh.new()
	back.size = Vector2(_bw, 0.09)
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
	_bar_ghost = _bar(Color("e8d9b0"), 2)   # R66: what was just lost, draining after the hit
	_bar_ghost.scale.x = 0.0
	_bar_fill = _bar(Color("a3342a") if side == "foe" else Color("6f8f3c"), 3)
	_bar_ward = _bar(Color("cfc6b0"), 4)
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
		_intent_ico = Sprite3D.new()   # R71: what it means to do, as a sign beside the words
		_intent_ico.pixel_size = 0.0085
		_intent_ico.no_depth_test = true
		_intent_ico.render_priority = 5
		_intent_ico.position = Vector3(0, 0.3, 0)
		_intent_ico.visible = false
		_bar_root.add_child(_intent_ico)
		_blow_lbl = _label(38, Color("ffb08a"))   # R115: and what the blow deals, beside its sign
		_blow_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		_blow_lbl.position = Vector3(0.05, 0.3, 0)
		_blow_lbl.visible = false
		_bar_root.add_child(_blow_lbl)
	_threat = Label3D.new()   # R71: how many foes mean to strike this one
	if Gothic.strong_font():
		_threat.font = Gothic.strong_font()
	_threat.font_size = 26
	_threat.pixel_size = 0.0062
	_threat.modulate = Color("ff8f6b")
	_threat.outline_size = 8
	_threat.outline_modulate = Color(0, 0, 0, 0.9)
	_threat.no_depth_test = true
	_threat.render_priority = 4
	_threat.position = Vector3(_bw / 2.0 + 0.29, -0.02, 0)
	_threat.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_threat.visible = false
	_bar_root.add_child(_threat)
	_threat_ico = Sprite3D.new()
	_threat_ico.texture = intent_icon("atk")
	_threat_ico.pixel_size = 0.0058
	_threat_ico.no_depth_test = true
	_threat_ico.render_priority = 5
	_threat_ico.position = Vector3(_bw / 2.0 + 0.15, 0.0, 0)
	_threat_ico.visible = false
	_bar_root.add_child(_threat_ico)
	show_details(side == "foe" or key == "p")


var _bar_ghost: MeshInstance3D
var _bar_tw: Tween
var _intent_ico: Sprite3D
var _blow_lbl: Label3D
var _st_icons: Array[Sprite3D] = []


func _set_status_icons(st: Array) -> void:   # R72: a sign a condition under the bar; the words show on hover
	var n := mini(st.size(), 6)
	while _st_icons.size() < n:
		var sp := Sprite3D.new()
		sp.pixel_size = 0.0048
		sp.no_depth_test = true
		sp.render_priority = 5
		_bar_root.add_child(sp)
		_st_icons.append(sp)
	for i in _st_icons.size():
		var sp: Sprite3D = _st_icons[i]
		sp.visible = i < n and not down and not _hover
		if i < n:
			sp.texture = status_icon(str(st[i]).to_lower())
			sp.position = Vector3(-0.38 + i * 0.17, -0.17, 0)
var _threat: Label3D
var _threat_ico: Sprite3D


## R71: how many foes aim at this one (0 hides the mark)
## R115: harm: what their blows come to, once every one of them is known; bright when it would bring this one down.
func set_threat(n: int, harm := 0.0) -> void:
	if _threat == null:
		return
	_threat.visible = n > 0 and not down
	_threat_ico.visible = _threat.visible
	_threat.text = Gothic.thousands(str(int(harm)), Gothic.tr_nums) if harm > 0 else ("×%d" % n if n > 1 else "")
	var dies: bool = harm > 0 and harm >= float(data.get("hp", 0)) + (float(data.get("shield", 0)) if side == "ally" and key != "p" else 0.0)
	_threat.modulate = Color("ff3b22") if dies else Color("ffb08a")
	_threat.font_size = 40 if dies else 32


## The one your side strikes at (the arena's ring marks it): with names on, its name hangs under its bar.
var _is_target := false

func set_target(on: bool) -> void:
	if on == _is_target:
		return
	_is_target = on
	show_details(false)


## R115: an elder whose power is ready wears its sign in gold; a click on it uses the power (main._on_unit).
var _power: Sprite3D

func set_power(role: String) -> void:
	if role == "" or down:
		if _power:
			_power.visible = false
		return
	if _power == null:
		_power = Sprite3D.new()
		_power.pixel_size = 0.0052
		_power.no_depth_test = true
		_power.render_priority = 5
		_power.position = Vector3(0, 0.24, 0)
		_bar_root.add_child(_power)
	_power.texture = power_icon(role)
	_power.visible = true


static func power_icon(role: String) -> Texture2D:
	var ikey := "pw:" + role
	if _icons.has(ikey):
		return _icons[ikey]
	var col := Color("f0c95a")
	var ink := Color(0.13, 0.09, 0.05)
	var sh := [["disc", [Vector2(32, 32)], 28.0, col], ["disc", [Vector2(32, 32)], 23.0, ink]]   # a gold seal, the role's sign in it
	match role:
		"vanguard":
			sh.append(["poly", [Vector2(20, 18), Vector2(44, 18), Vector2(44, 34), Vector2(32, 48), Vector2(20, 34)], 0.0, col])
		"mender":
			sh.append(["seg", [Vector2(32, 18), Vector2(32, 46)], 9.0, col])
			sh.append(["seg", [Vector2(18, 32), Vector2(46, 32)], 9.0, col])
		"reaper":
			sh.append(["seg", [Vector2(24, 48), Vector2(38, 17)], 5.0, col])
			sh.append(["poly", [Vector2(40, 15), Vector2(22, 16), Vector2(15, 29), Vector2(25, 22), Vector2(38, 22)], 0.0, col])
		"hexer":
			sh.append(["ring", [Vector2(32, 32)], 12.0, col])
			sh.append(["disc", [Vector2(32, 32)], 5.0, col])
		_:
			sh.append(["seg", [Vector2(32, 15), Vector2(32, 40)], 6.0, col])
			sh.append(["seg", [Vector2(23, 39), Vector2(41, 39)], 5.0, col])
			sh.append(["seg", [Vector2(32, 40), Vector2(32, 48)], 5.0, col])
	var tex := _paint(sh)
	_icons[ikey] = tex
	return tex


static var _icons := {}
const INTENT_COL := {"atk": Color("e05a3a"), "abil": Color("b684ec"), "heal": Color("8fd06a"), "shield": Color("c8c0b0"),
	"fog": Color("8a8a96"), "frozen": Color("8cc4e8"), "charge": Color("f0a030")}


## R72: a condition as a small drawn sign (same drawing as the intents)
const ST_COL := {"bleed": Color("d0383a"), "poison": Color("7cc04a"), "burn": Color("f0902e"), "blight": Color("a8b84a"),
	"frozen": Color("8cc4e8"), "chilled": Color("b8dcf0"), "cursed": Color("a070d0"), "sundered": Color("a8a090"),
	"hexed": Color("b684ec"), "hasted": Color("f0d040"), "shield": Color("cfc6b0")}


static func status_icon(k: String) -> Texture2D:
	var ikey := "st:" + k
	if _icons.has(ikey):
		return _icons[ikey]
	var col: Color = ST_COL.get(k, Color("dccfb4"))
	var shapes := []
	if k == "bleed":
		shapes = [["poly", [Vector2(32, 6), Vector2(46, 34), Vector2(18, 34)], 0.0, col], ["disc", [Vector2(32, 40)], 15.0, col]]
	elif k == "poison":
		shapes = [["disc", [Vector2(22, 42)], 13.0, col], ["disc", [Vector2(42, 34)], 10.0, col], ["disc", [Vector2(32, 15)], 8.0, col]]
	elif k == "burn":
		shapes = [["poly", [Vector2(32, 4), Vector2(48, 30), Vector2(46, 50), Vector2(32, 60), Vector2(18, 50), Vector2(16, 30), Vector2(26, 34)], 0.0, col]]
	elif k == "blight":
		shapes = [["seg", [Vector2(32, 58), Vector2(32, 28)], 6.0, col], ["seg", [Vector2(32, 30), Vector2(12, 10)], 6.0, col], ["seg", [Vector2(32, 30), Vector2(52, 10)], 6.0, col], ["seg", [Vector2(32, 44), Vector2(18, 54)], 5.0, col], ["seg", [Vector2(32, 44), Vector2(46, 54)], 5.0, col]]
	elif k == "frozen" or k == "chilled" or k == "stun":
		var w := 7.0 if k != "chilled" else 4.5
		shapes = [["seg", [Vector2(32, 6), Vector2(32, 58)], w, col], ["seg", [Vector2(9, 19), Vector2(55, 45)], w, col], ["seg", [Vector2(9, 45), Vector2(55, 19)], w, col]]
	elif k == "cursed":
		shapes = [["ring", [Vector2(32, 32)], 22.0, col], ["disc", [Vector2(32, 32)], 9.0, col]]
	elif k == "sundered":
		shapes = [["poly", [Vector2(10, 8), Vector2(54, 8), Vector2(54, 30), Vector2(32, 58), Vector2(10, 30)], 0.0, col], ["seg", [Vector2(36, 6), Vector2(26, 26)], 5.0, Color(0.04, 0.03, 0.03)], ["seg", [Vector2(26, 26), Vector2(36, 40)], 5.0, Color(0.04, 0.03, 0.03)]]
	elif k == "hasted":
		shapes = [["seg", [Vector2(14, 14), Vector2(30, 32)], 8.0, col], ["seg", [Vector2(30, 32), Vector2(14, 50)], 8.0, col], ["seg", [Vector2(32, 14), Vector2(48, 32)], 8.0, col], ["seg", [Vector2(48, 32), Vector2(32, 50)], 8.0, col]]
	elif k == "shield":
		shapes = [["poly", [Vector2(10, 8), Vector2(54, 8), Vector2(54, 30), Vector2(32, 58), Vector2(10, 30)], 0.0, col]]
	elif k == "hexed":
		var st2 := []
		for i in 10:
			var a := -PI / 2 + i * PI / 5
			st2.append(Vector2(32, 33) + Vector2(cos(a), sin(a)) * (28.0 if i % 2 == 0 else 12.0))
		shapes = [["poly", st2, 0.0, col]]
	else:   # any other condition: a ring with a dot
		shapes = [["ring", [Vector2(32, 32)], 20.0, col], ["disc", [Vector2(32, 32)], 6.0, col]]
	var tex := _paint(shapes)
	_icons[ikey] = tex
	return tex


static func _paint(shapes: Array) -> Texture2D:
	var n := 64
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var ink := Color(0.04, 0.03, 0.03, 1)
	for y in n:
		for x in n:
			var p := Vector2(x + 0.5, y + 0.5)
			var out := Color(0, 0, 0, 0)
			for sh in shapes:
				var d := _sdf(sh, p)
				if d < 2.5 and out.a == 0:
					out = ink
				if d < 0.0:
					out = sh[3]
			img.set_pixelv(Vector2i(x, y), out)
	return ImageTexture.create_from_image(img)


## A foe's intent as a small drawn sign (64 px), made once per kind.
static func intent_icon(k: String) -> Texture2D:
	if _icons.has(k):
		return _icons[k]
	var n := 64
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var col: Color = INTENT_COL.get(k, Color("dccfb4"))
	var ink := Color(0.04, 0.03, 0.03, 1)
	var shapes := []   # [kind, data, colour]
	if k == "atk":   # a sword, point up
		shapes = [["seg", [Vector2(32, 6), Vector2(32, 44)], 7.0, col], ["seg", [Vector2(20, 44), Vector2(44, 44)], 5.0, col], ["seg", [Vector2(32, 46), Vector2(32, 58)], 5.0, col.darkened(0.3)]]
	elif k == "heal":
		shapes = [["seg", [Vector2(32, 10), Vector2(32, 54)], 13.0, col], ["seg", [Vector2(10, 32), Vector2(54, 32)], 13.0, col]]
	elif k == "shield":
		shapes = [["poly", [Vector2(10, 8), Vector2(54, 8), Vector2(54, 30), Vector2(32, 58), Vector2(10, 30)], 0.0, col]]
	elif k == "frozen":
		shapes = [["seg", [Vector2(32, 6), Vector2(32, 58)], 5.0, col], ["seg", [Vector2(9, 19), Vector2(55, 45)], 5.0, col], ["seg", [Vector2(9, 45), Vector2(55, 19)], 5.0, col]]
	elif k == "fog":
		shapes = [["disc", [Vector2(22, 36)], 13.0, col], ["disc", [Vector2(36, 28)], 15.0, col], ["disc", [Vector2(46, 38)], 11.0, col], ["seg", [Vector2(12, 46), Vector2(54, 46)], 8.0, col]]
	elif k == "charge":   # a flame
		shapes = [["poly", [Vector2(32, 4), Vector2(48, 30), Vector2(46, 50), Vector2(32, 60), Vector2(18, 50), Vector2(16, 30), Vector2(26, 34)], 0.0, col], ["disc", [Vector2(32, 46)], 7.0, Color("fff0c0")]]
	else:   # a star burst: an ability
		var st := []
		for i in 10:
			var a := -PI / 2 + i * PI / 5
			var r := 28.0 if i % 2 == 0 else 12.0
			st.append(Vector2(32, 33) + Vector2(cos(a), sin(a)) * r)
		shapes = [["poly", st, 0.0, col]]
	for y in n:
		for x in n:
			var p := Vector2(x + 0.5, y + 0.5)
			var out := Color(0, 0, 0, 0)
			for sh in shapes:
				var d := _sdf(sh, p)
				if d < 2.5 and out.a == 0:
					out = ink   # a dark rim round every shape
				if d < 0.0:
					out = sh[3]
			img.set_pixelv(Vector2i(x, y), out)
	var tex := ImageTexture.create_from_image(img)
	_icons[k] = tex
	return tex


static func _sdf(sh: Array, p: Vector2) -> float:   # < 0 inside the shape
	var pts: Array = sh[1]
	if sh[0] == "disc":
		return p.distance_to(pts[0]) - float(sh[2])
	if sh[0] == "ring":
		return absf(p.distance_to(pts[0]) - float(sh[2])) - 4.0
	if sh[0] == "seg":
		var a: Vector2 = pts[0]
		var b: Vector2 = pts[1]
		var t := clampf((p - a).dot(b - a) / (b - a).length_squared(), 0.0, 1.0)
		return p.distance_to(a + (b - a) * t) - float(sh[2]) / 2.0
	var poly := PackedVector2Array(pts)
	var dmin := 1e9
	for i in poly.size():
		var a2: Vector2 = poly[i]
		var b2: Vector2 = poly[(i + 1) % poly.size()]
		var t2 := clampf((p - a2).dot(b2 - a2) / (b2 - a2).length_squared(), 0.0, 1.0)
		dmin = minf(dmin, p.distance_to(a2 + (b2 - a2) * t2))
	return -dmin if Geometry2D.is_point_in_polygon(p, poly) else dmin


var _bw := 0.9

func _bar(c: Color, prio: int) -> MeshInstance3D:
	var q := QuadMesh.new()
	var w := _bw - 0.04
	q.size = Vector2(w, 0.06)
	q.center_offset = Vector3(w / 2.0, 0, 0)   # grows from the left edge
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.no_depth_test = true
	m.render_priority = prio
	var mi := MeshInstance3D.new()
	mi.mesh = q
	mi.material_override = m
	mi.position = Vector3(-w / 2.0, 0, 0.001)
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
	var grown := int(u.get("stage", 0)) != int(data.get("stage", 0))
	data = u
	if grown and _rig:   # its age shows on its bones
		_new_rig()
		if down:
			_rig.lie()
	var hp := float(u.get("hp", 0))
	var mx := maxf(1.0, float(u.get("max", 1)))
	var to := clampf(hp / mx, 0.0, 1.0)
	var was := _bar_fill.scale.x
	if _bar_tw: _bar_tw.kill()
	if to < was - 0.001 and _bar_root.visible:
		# a hit: the bar drops at once, a pale piece shows what was lost and drains after it
		_bar_ghost.scale.x = maxf(_bar_ghost.scale.x, was)
		_bar_fill.scale.x = to
		_bar_tw = create_tween()
		_bar_tw.tween_interval(0.35)
		_bar_tw.tween_property(_bar_ghost, "scale:x", to, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	elif to > was + 0.001 and _bar_root.visible:
		_bar_ghost.scale.x = 0.0
		_bar_tw = create_tween()   # mended: the bar fills up
		_bar_tw.tween_property(_bar_fill, "scale:x", to, 0.35).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	else:
		_bar_fill.scale.x = to
		_bar_ghost.scale.x = 0.0
	_bar_fill.visible = hp > 0
	var ward := float(u.get("shield", 0))
	_bar_ward.scale.x = clampf(ward / mx, 0.0, 1.0)
	_bar_ward.visible = ward > 0
	var nm := str(u.get("name", ""))
	if u.get("side", "") == "ally" and u.get("role", "") != "hero":
		nm += "  Lv %d" % int(u.get("lvl", 0))
	_name_lbl.text = nm
	_hp_lbl.text = "%d / %d" % [int(hp), int(mx)]
	var st: Array = u.get("st", [])
	_status_lbl.text = ", ".join(st.map(func(s): return str(s).capitalize())) if st.size() else ""
	_set_status_icons(st)
	if _intent_lbl:
		var it = u.get("intent")
		var txt := ""
		var ik := ""
		if u.get("charging", false):
			txt = "Gathering a great blow"
			ik = "charge"
		elif typeof(it) == TYPE_DICTIONARY:
			txt = str(it.get("txt", ""))
			ik = str(it.get("k", ""))
		_intent_lbl.text = txt
		_intent_ico.visible = ik != "" and hp > 0
		if ik != "":
			_intent_ico.texture = intent_icon(ik)
		var dmg := int(u.get("dmg", 0))
		_blow_lbl.visible = dmg > 0 and _intent_ico.visible
		_blow_lbl.text = Gothic.thousands(str(dmg), Gothic.tr_nums)
		_intent_ico.position.x = -0.16 if _blow_lbl.visible else 0.0   # sign and number stand together over the middle
		if side == "foe":   # one that cannot be struck this turn (under the ground) is faint
			var far: bool = not bool(u.get("reach", true)) and hp > 0
			(_bar_fill.material_override as StandardMaterial3D).albedo_color = Color("a3342a").darkened(0.45 if far else 0.0)
	show_details(false)
	if hp <= 0 and not down:
		fall()
	elif hp > 0 and down:
		rise()


func clear_intent() -> void:   # the fight is over: no foe means anything any more
	if _intent_lbl:
		_intent_lbl.text = ""
		_intent_ico.visible = false
		_blow_lbl.visible = false
	set_power("")


## R87: Options can put the names back over the fighters (R76 took them off: signs only, words on the hover card).
static var names_on := false

func show_details(_on: bool) -> void:
	# R76: the field carries signs only; words and numbers are on the card that hovering opens (main._inspect)
	_name_lbl.visible = names_on and not _yard
	if side == "foe":
		# the marked foe's name hangs under its bar, over its own body: above the bar it ran into the signs of the one behind
		_name_lbl.position.y = -0.47 if _is_target else 0.62
		_name_lbl.render_priority = 7
		_name_lbl.outline_render_priority = 6
	_status_lbl.visible = false
	_hp_lbl.visible = false
	if _intent_lbl:
		_intent_lbl.visible = false
	if data.has("st"):
		_set_status_icons(data.get("st", []))


## R79: at home in the yard: turned to the fire, no bars over the heads, a slow sway while they wait.
var _yard := false
var _phase := randf() * TAU

func set_yard(on: bool, look := Vector3.ZERO, now := false) -> void:
	if _body == null:
		return
	if on == _yard and not on:
		return
	_yard = on
	if not on and _pacing:
		_pacing = false
		if _rig:
			_rig.stride(false)
	if _rig:
		_rig.set_ready(not on)
	if not down:
		_bar_root.visible = not on
	var want := -58.0 if side == "foe" else 58.0
	if on and look.length() > 0.01:
		want = rad_to_deg(atan2(look.x, look.z))
	_yaw = want
	_stop_turning()
	if now:
		_body.rotation_degrees.y = want
	else:
		_turn_tw = create_tween()
		_turn_tw.tween_property(_body, "rotation_degrees:y", _short_way(want), 0.45).set_trans(Tween.TRANS_SINE)
	if not on:
		_body.rotation.z = 0.0 if not down else _body.rotation.z
		if _sprite and not down:
			_sprite.scale.y = 1.0


## R112: a chore in the yard: the watch walks (way: where to) or stops and looks that way; a stroke of the spade or
## of a blade in practice.
var _pacing := false

func pace(on: bool, way: Vector3, speed := 0.0) -> void:
	if _body == null:
		return
	var yaw := atan2(way.x, way.z)
	if on:
		_body.rotation.y = lerp_angle(_body.rotation.y, yaw, 0.12)
	elif _pacing:
		create_tween().tween_property(_body, "rotation:y", _body.rotation.y + wrapf(yaw - _body.rotation.y, -PI, PI), 0.6)
	if on != _pacing:
		_pacing = on
		if _rig:
			_rig.stride(on, speed)


func chore(heavy: bool) -> void:
	if _rig and _yard:
		_rig.swing(0.9 if heavy else 0.45)


func idle(t: float) -> void:
	if not _yard or down or _body == null:
		return
	if _sprite:
		_sprite.scale.y = 1.0 + 0.018 * sin(t * 1.6 + _phase)
	else:
		_body.rotation.z = 0.035 * sin(t * 1.1 + _phase)
		_body.rotation.x = 0.02 * sin(t * 0.8 + _phase * 1.3)


func _on_input(_cam: Node, event: InputEvent, _pos: Vector3, _n: Vector3, _idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		clicked.emit(key)


# ---------- motion
## R116: the fighter whose turn it is stands a step in front of its place, and goes back when its turn is over. Every
## move of the body ends at spot(), never at where the body happens to be.
const STEP := 0.34
var _out := false

func spot() -> Vector3:
	return home + Vector3(facing * STEP, 0, 0) if _out else home


func step_out(on: bool) -> void:
	on = on and not down
	if on == _out:
		return
	_out = on
	go_home(0.16 / Model.pace, Tween.TRANS_SINE)


func go_home(t: float, how := Tween.TRANS_LINEAR) -> void:
	if _move_tw and _move_tw.is_valid():
		_move_tw.kill()
	_move_tw = create_tween()
	_move_tw.tween_property(self, "position", spot(), t).set_trans(how)


## R116: the move of its role, told by the body alone; it lands `land` of the way through t.
##   taunt    leaps up on the spot and stamps down, arms wide, roaring
##   shield   rises from the ground with both arms to the sky, and hangs there a moment
##   curse    both arms up, then brought down on the floor, the body bent after them
##   focus    draws back low and holds still, then goes through its mark in one thrust (an archer
##            only steps back into its place as it looses)
##   execute  leaps high and comes down on its mark
const LAND := {"focus": 0.62, "execute": 0.55}   # the others land where every blow does, at 45%
var _hop_tw: Tween

static func land_of(mv: String) -> float:
	return LAND.get(mv, 0.45)


func special(mv: String, target: Vector3, t: float) -> void:
	var land := t * land_of(mv)
	var dir := target - spot()
	dir.y = 0
	if _rig:
		_rig.special(mv, land)
	# what strikes nobody is done half towards the viewer: a bow or a wide chest cannot be read from behind
	_turn_to(dir if LAND.has(mv) else Vector3(facing, 0, 1.4), land * 0.4, t - land, t * 0.4)
	match mv:
		"taunt":
			_hop([[0.55, land * 0.55, Tween.EASE_OUT], [0.0, land * 0.45, Tween.EASE_IN]])
		"shield":
			_hop([[0.34, land, Tween.EASE_OUT], [0.34, t - land, Tween.EASE_IN], [0.0, t * 0.6, Tween.EASE_IN]])
		"curse":
			_hop([[0.2, land * 0.6, Tween.EASE_OUT], [0.0, land * 0.4, Tween.EASE_IN]])
		"execute":
			_dash(dir, t, 0.12, land * 0.2, land * 0.8, 0.62, 2.4)
			_hop([[0.0, land * 0.2, Tween.EASE_IN], [0.95, land * 0.45, Tween.EASE_OUT], [0.0, land * 0.35, Tween.EASE_IN]])
		"focus":
			_dash(dir, t, 0.42, land * 0.72, land * 0.28, 0.0 if is_ranged() else 0.62, 2.4)


## Back by `back`, in by `part` of the way (at most `reach`) to arrive when the blow lands, and back to its place.
func _dash(dir: Vector3, t: float, back: float, t_back: float, t_in: float, part: float, reach: float) -> void:
	var n := dir.normalized() if dir.length() > 0.01 else Vector3(facing, 0, 0)
	if _move_tw and _move_tw.is_valid():
		_move_tw.kill()
	_move_tw = create_tween()
	_move_tw.tween_property(self, "position", spot() - n * back, t_back).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	_move_tw.tween_property(self, "position", spot() + n * minf(dir.length() * part, reach), t_in).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_move_tw.tween_interval(t * 0.1)
	_move_tw.tween_property(self, "position", spot(), t * 0.35).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)


## The body off the ground, by [height, seconds, ease] one after another; the last height is 0.
func _hop(ways: Array) -> void:
	if _hop_tw and _hop_tw.is_valid():
		_hop_tw.kill()
	var b: Node3D = _sprite if _sprite else _body
	var y0 := _height / 2.0 + 0.04 if _sprite else 0.0
	_hop_tw = create_tween()
	for w in ways:
		_hop_tw.tween_property(b, "position:y", y0 + float(w[0]), w[1]).set_trans(Tween.TRANS_QUAD).set_ease(w[2])


func lunge_to(target: Vector3, t := 0.28) -> void:
	# R101: a blow has weight: a short draw back, a fast step in that arrives at 45% of t (when the hit lands), a
	# moment's hold at the end of the reach, then back to its place
	var dir := (target - spot())
	dir.y = 0
	var n := dir.normalized() if dir.length() > 0.01 else Vector3(facing, 0, 0)
	var to := spot() + n * minf(dir.length() * 0.45, 1.6)
	if _rig:
		_rig.swing(t)
		_turn_to(dir, t * 0.18, t * 0.55, t * 0.4)
	if _move_tw and _move_tw.is_valid():
		_move_tw.kill()
	_move_tw = create_tween()
	_move_tw.tween_property(self, "position", spot() - n * 0.16, t * 0.18).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	_move_tw.tween_property(self, "position", to, t * 0.27).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	_move_tw.tween_interval(t * 0.12)
	_move_tw.tween_property(self, "position", spot(), t * 0.43).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)


var _move_tw: Tween
var _lean_tw: Tween
var _turn_tw: Tween
var _shake_tw: Tween
var _yaw := 0.0   # the way it faces at rest, in degrees: read this, never the body's own turn, which may be under way


## Ends a turn or a lean that is under way, upright, so that the next one alone moves the body.
func _stop_turning() -> void:
	if _turn_tw and _turn_tw.is_valid():
		_turn_tw.kill()
	if _lean_tw and _lean_tw.is_valid():
		_lean_tw.kill()
		_body.rotation = Vector3(0, _body.rotation.y, 0)


## The same facing as `deg`, written so that a tween from where the body faces now goes the short way round.
func _short_way(deg: float) -> float:
	var cur := _body.rotation_degrees.y
	return cur + wrapf(deg - cur, -180.0, 180.0)


## R110: whether this fighter shoots (a bow or a crossbow) rather than stepping in to strike.
func is_ranged() -> bool:
	return _rig != null and _rig.is_ranged()


## R110: a shot: it turns to its mark, looses and turns back, standing where it is.
func shoot(target: Vector3, t := 0.28) -> void:
	var dir := target - spot()
	dir.y = 0
	if _rig:
		_rig.swing(t)
		_turn_to(dir, t * 0.2, t * 0.7, t * 0.5)


## R116: turns to someone for a moment, where it stands.
func look_at_one(at: Vector3, t: float) -> void:
	_turn_to(at - spot(), t * 0.2, t, t * 0.5)


## R110: turns the body to face along dir (a blow at a foe off to the side), holds, and turns back to its own facing.
func _turn_to(dir: Vector3, t_in: float, hold: float, t_out: float) -> void:
	if _body == null or _yard or dir.length() < 0.05:
		return
	_stop_turning()
	var y0 := _short_way(_yaw)
	var want := rad_to_deg(atan2(dir.x, dir.z))
	want = y0 + clampf(wrapf(want - y0, -180.0, 180.0), -70.0, 70.0)
	_turn_tw = create_tween()
	_turn_tw.tween_property(_body, "rotation_degrees:y", want, t_in).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	_turn_tw.tween_interval(hold)
	_turn_tw.tween_property(_body, "rotation_degrees:y", y0, t_out).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

## R101: struck: thrown back a little from where the blow came, leaning away, then back on its feet at its place.
## amount: how far (world units); a heavy blow throws further and leans harder.
func knock(from: Vector3, amount := 0.18) -> void:
	if down:
		return
	var dir := global_position - from
	dir.y = 0
	if dir.length() < 0.01:
		dir = Vector3(-facing, 0, 0)
	dir = dir.normalized()
	if _move_tw and _move_tw.is_valid():
		_move_tw.kill()
	_move_tw = create_tween()
	_move_tw.tween_property(self, "position", spot() + dir * amount, 0.06 / Model.pace).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_move_tw.tween_interval(0.05 / Model.pace)
	_move_tw.tween_property(self, "position", spot(), 0.34 / Model.pace).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	if _sprite or _body == null:
		return
	# lean away from the blow: a turn about the line across the blow's path (in the body's own turned frame)
	var axis := Vector3.UP.cross(dir).normalized()
	var lean := clampf(amount * 0.9, 0.08, 0.38)
	_stop_turning()
	_body.rotation = Vector3(0, _body.rotation.y, 0)
	var q0 := _body.quaternion
	var rest := Quaternion(Vector3.UP, deg_to_rad(_yaw))   # struck in mid-turn, it still ends facing its own way
	var q1 := Quaternion(axis, lean) * q0   # turned about the world's axis, before its own facing
	_lean_tw = create_tween()
	_lean_tw.tween_method(func(w): _body.quaternion = q0.slerp(q1, w), 0.0, 1.0, 0.06 / Model.pace).set_ease(Tween.EASE_OUT)
	_lean_tw.tween_method(func(w): _body.quaternion = q1.slerp(rest, w), 0.0, 1.0, 0.4 / Model.pace).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)


## R101: the fighter whose turn it is: its rim flares for a moment, so the eye finds who acts.
## R116: out of reach of the move being chosen.
static var _shade: StandardMaterial3D

func set_dim(on: bool) -> void:
	if _dim == on:
		return
	_dim = on
	if _shade == null:
		_shade = StandardMaterial3D.new()
		_shade.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		_shade.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_shade.albedo_color = Color(0.02, 0.02, 0.03, 0.66)
	if _sprite:
		_sprite.modulate = Color(0.35, 0.33, 0.3) if on else Color(0.92, 0.88, 0.82)
	for m in find_children("*", "MeshInstance3D", true, false):
		if not _bar_root.is_ancestor_of(m): m.material_overlay = _shade if on else null

var _dim := false


## R116: its bar after one of several turns; refresh() sets it right at the end.
func bar_by(d: int) -> void:
	var u := data.duplicate()
	u["hp"] = clampf(float(data.get("hp", 0)) + d, 0.0, float(data.get("max", 1)))
	var it := [_intent_lbl.text, _intent_ico.visible, _blow_lbl.visible] if _intent_lbl else []
	refresh(u)
	if not it.is_empty():
		_intent_lbl.text = it[0]
		_intent_ico.visible = it[1]
		_blow_lbl.visible = it[2]


func rim_flash(c := Color(0, 0, 0, 0)) -> void:
	if _rim_mat == null:
		return
	var base := RIM_HERO if key == "p" else (RIM_FOE if side == "foe" else RIM_ALLY)
	_rim_mat.albedo_color = (base if c.a == 0.0 else c).lightened(0.55)
	_rim.scale = Vector3(1.18, 0.5, 1.18)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_rim_mat, "albedo_color", base, 0.45)
	tw.tween_property(_rim, "scale", Vector3(1, 0.35, 1), 0.45).set_trans(Tween.TRANS_SINE)


func cast(big := false) -> void:
	if _sprite:
		var y0 := _height / 2.0 + 0.04
		var tc := create_tween()
		tc.tween_property(_sprite, "position:y", y0 + 0.25, 0.14).set_trans(Tween.TRANS_SINE)
		tc.tween_property(_sprite, "position:y", y0, 0.2).set_trans(Tween.TRANS_SINE)
		return
	if _rig:
		_rig.raise_arms(big)
		if _rig.animated():
			return   # R110: a pack body's own cast, no hop
	var tw := create_tween()
	tw.tween_property(_body, "position:y", 0.25, 0.14).set_trans(Tween.TRANS_SINE)
	tw.tween_property(_body, "position:y", 0.0, 0.2).set_trans(Tween.TRANS_SINE)


func flash(c := Color(1, 0.3, 0.2)) -> void:
	if _rig and not down:
		_rig.hit()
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
	if _shake_tw and _shake_tw.is_valid():   # one shake at a time, about the figure's own middle: blows that overlap must not add up
		_shake_tw.kill()
	var sh := create_tween()
	_shake_tw = sh
	var shaken: Node3D = _sprite if _sprite else _body
	sh.tween_property(shaken, "position:x", 0.05, 0.04)
	sh.tween_property(shaken, "position:x", -0.05, 0.06)
	sh.tween_property(shaken, "position:x", 0.0, 0.05)


func fall() -> void:
	down = true
	if _hop_tw and _hop_tw.is_valid():   # struck out of the air: it comes down first
		_hop([[0.0, 0.1, Tween.EASE_IN]])
	if _body and not _yard:   # R101: a knock's lean ends where the fall begins, and it falls facing its own way
		_stop_turning()
		_turn_tw = create_tween()
		_turn_tw.tween_property(_body, "rotation_degrees:y", _short_way(_yaw), 0.15)
	if _sprite:
		# a painted figure folds down where it stood, darkened
		var tf := create_tween().set_parallel(true)
		tf.tween_property(_sprite, "scale:y", 0.3, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tf.tween_property(_sprite, "position:y", _height * 0.15 + 0.04, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tf.tween_property(_sprite, "modulate", Color(0.35, 0.33, 0.3), 0.4)
		_bar_root.visible = false
		return
	if _rig and _rig.collapse():
		_bar_root.visible = false   # a skeleton or a golem lies in pieces where it stood
		return
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_body, "rotation_degrees:z", 82.0 * facing, 0.45).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	tw.tween_property(_body, "position:y", 0.05, 0.45)
	_bar_root.visible = false


func rise() -> void:
	down = false
	if _sprite:
		var up := create_tween().set_parallel(true)
		up.tween_property(_sprite, "scale:y", 1.0, 0.45).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		up.tween_property(_sprite, "position:y", _height / 2.0 + 0.04, 0.45)
		up.tween_property(_sprite, "modulate", Color(0.92, 0.88, 0.82), 0.45)
		_bar_root.visible = true
		return
	if _rig and _rig.get_up():   # R110: a pack body gets up where it fell (a skeleton gathers its bones)
		_bar_root.visible = true
		return
	if _rig and _rig.scattered():
		# the pieces are gone; the creature stands up whole from the ground
		_new_rig()
		_bar_root.visible = true
		emerge()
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
	if _rig and _rig.spawn():   # R110: a pack body climbs out of the ground itself
		return
	_body.position.y = -1.6
	var tw := create_tween()
	tw.tween_property(_body, "position:y", 0.0, 0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func head_point() -> Vector3:
	return global_position + Vector3(0, _height + 0.2, 0)
