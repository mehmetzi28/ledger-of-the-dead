extends Node3D
## A fighter's body. Since the art round of Dec 16 most creatures wear a KayKit character (CC0, see kaykit.gd), animated
## from the packs' shared rig; the rest are built here in code. Each creature gets a body plan from the game's own
## description of it (its material in the web game's MAT table: bone, flesh, cloth, metal, spirit, stone, wood, glass,
## chitin or fur, and a few names: hounds, rats, beetles, devils), coloured with its own colour, carrying its role's
## weapon. The plan has joints (hips, torso, head, arms, legs; or body, head, legs and tail for beasts) so it can breathe,
## swing, cast and fall apart.
##
## Faces +Z. Built about 1.35 units tall (the hero 1.5); bosses and elites are scaled by the figure.

const BONE := Color("d9cfb8")
const GOLD := Color("c9a24a")
const IRON := Color("4a4640")
const WOOD := Color("3b2f22")

var mats: Array[StandardMaterial3D] = []
var plan := "robed"
var height := 1.35
var j := {}            # joint name -> Node3D
var _base := {}        # joint name -> its resting rotation
var _t := 0.0
var _phase := 0.0
var _busy := false
var _float := 0.0      # spirits hover this high
var _scattered := false
var _stride := false   # R94: walking the valley roads
var _gear := {}        # R92: the hero's worn pieces: slot -> {t: tier, name}
const TIER_COL := [Color("b4ab9d"), Color("7fd35a"), Color("5fa8f0"), Color("b684ec"), Color("f2902e"), Color("f6e8b4")]

static var _grit: NoiseTexture2D
const KayKit = preload("res://scripts/kaykit.gd")
static var kits_on := true   # false: every body built in code (the look before the art round)
var _ap: AnimationPlayer      # a KayKit body's animations (null for bodies built in code)
var _kit: Node3D
var _idle := "Idle_A"
var _role := ""
var _qa := {}   # Q1: a Quaternius body's animations by use: idle, attack, hit, death, walk, cast
# R110 the animation pass: what a pack body plays, and the one-off move playing now
var _calm := ""        # its idle out of a fight (the yard, the valley, the town)
var _ready := ""       # its stance in a fight ("" = the same idle): a shield up, a two-hander held, a bow low
var _moves: Array = [] # its blows, by the weapons in its hands, taken in turn
var _hits: Array = ["Hit_A", "Hit_B"]   # how it flinches
var _ranged := false   # it shoots (a bow or a crossbow) instead of stepping in
var _swings := 0
var _act := ""         # the one-off move playing ("" while idling or walking)
var _act_land := 0.0   # when in that clip the blow lands (seconds of the clip)
var _act_rate := 1.0   # how fast the rest of it plays once it has landed
var _rate := 1.0       # its own idle pace, so a row of them do not breathe as one
var _walk := ""
var _walk_rate := 1.0


## The body plan for a creature: a few names first, then its material.
static func plan_of(kind: String, mat_name: String, role: String) -> String:
	if role == "hero":
		return "hero"
	var k := kind.to_lower()
	if k.contains("hound") or k.contains("rat"):
		return "beast"
	if k.contains("beetle") or k.contains("mite") or k.contains("crawler") or k.contains("flies") or k.contains("weaver"):
		return "insect"
	match mat_name:
		"bone": return "skeleton"
		"flesh": return "ghoul"
		"cloth": return "robed"
		"metal": return "knight"
		"spirit": return "wraith"
		"stone": return "golem"
		"wood": return "scarecrow"
		"glass": return "crystal"
		"chitin": return "insect"
		"fur": return "beast"
	return "skeleton"


static func is_devil(kind: String) -> bool:
	var k := kind.to_lower()
	for w in ["devil", "imp", "hell", "abaddon", "infernal", "pit ", "brimstone", "chain"]:
		if k.contains(w):
			return true
	return false


# ---------------------------------------------------------------- materials and parts
func _grit_tex() -> NoiseTexture2D:
	if _grit == null:
		_grit = NoiseTexture2D.new()
		_grit.width = 128
		_grit.height = 128
		_grit.seamless = true
		var n := FastNoiseLite.new()
		n.noise_type = FastNoiseLite.TYPE_CELLULAR
		n.frequency = 0.06
		n.fractal_octaves = 3
		_grit.noise = n
		var g := Gradient.new()
		g.set_color(0, Color(0.62, 0.6, 0.57))
		g.set_color(1, Color(1.0, 0.98, 0.95))
		_grit.color_ramp = g
	return _grit


func mat(c: Color, emit := 0.0, metal := 0.0, rough := 0.85, alpha := 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(c.r, c.g, c.b, alpha)
	m.roughness = rough
	m.metallic = metal
	if emit <= 0.0:
		# worn, uneven surfaces: a cellular grit laid on from every side
		m.albedo_texture = _grit_tex()
		m.uv1_triplanar = true
		m.uv1_scale = Vector3(2.5, 2.5, 2.5)
	else:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = emit
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
	mats.append(m)
	return m


func joint(jname: String, parent: Node3D, pos: Vector3, rot := Vector3.ZERO) -> Node3D:
	var n := Node3D.new()
	n.name = jname
	n.position = pos
	n.rotation = rot
	parent.add_child(n)
	j[jname] = n
	_base[jname] = rot
	return n


func box(parent: Node3D, size: Vector3, m: Material, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var b := BoxMesh.new()
	b.size = size
	return _mi(parent, b, m, pos, rot)


func cyl(parent: Node3D, r_top: float, r_bot: float, h: float, m: Material, pos: Vector3, rot := Vector3.ZERO, seg := 8) -> MeshInstance3D:
	var c := CylinderMesh.new()
	c.top_radius = r_top
	c.bottom_radius = r_bot
	c.height = h
	c.radial_segments = seg
	c.rings = 1
	return _mi(parent, c, m, pos, rot)


func ball(parent: Node3D, r: float, m: Material, pos: Vector3, scale_ := Vector3.ONE, seg := 10) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = r
	s.height = r * 2.0
	s.radial_segments = seg
	@warning_ignore("integer_division")
	s.rings = maxi(4, seg / 2)
	var mi := _mi(parent, s, m, pos)
	mi.scale = scale_
	return mi


## A limb hanging from a joint: a cylinder whose top sits at the joint.
func limb(parent: Node3D, r_top: float, r_bot: float, length: float, m: Material) -> MeshInstance3D:
	return cyl(parent, r_top, r_bot, length, m, Vector3(0, -length / 2.0, 0), Vector3.ZERO, 6)


func _mi(parent: Node3D, mesh: Mesh, m: Material, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = m
	mi.position = pos
	mi.rotation = rot
	parent.add_child(mi)
	return mi


# ---------------------------------------------------------------- building
## u: the bridge's unit; col: its colour (already bleached for your dead); foe: which side.
func build(u: Dictionary, col: Color, foe: bool) -> void:
	var kind := str(u.get("kind", ""))
	var role := str(u.get("role", "striker"))
	var m: Array = u.get("mat", ["bone", "#cfc4a8"])
	plan = plan_of(kind, str(m[0]), role)
	_phase = float(abs(str(u.get("key", "")).hash()) % 628) / 100.0
	var eye := mat(Color("ff4a2a") if foe else Color("9dff8a"), 3.5)
	_gear = u.get("gear", {}) if u.get("gear") is Dictionary else {}
	_role = role
	if kits_on:
		var body := KayKit.body_of(plan, role, foe, kind)
		if body.begins_with("q:") and _build_q(body.substr(2), col, foe, u):
			return
		if body != "" and not body.begins_with("q:") and _build_kit(body, role, col, foe, u):
			return
	var chunky := kits_on   # A6: the creatures no pack has a body for, built in the packs' chunky shape
	match plan:
		"hero": _hero(col, eye)
		"skeleton": _skeleton(col, eye)
		"ghoul": _ghoul(col, eye)
		"robed": _robed(col, eye)
		"knight": _knight(col, eye)
		"wraith": _wraith(col, eye)
		"golem":
			if chunky: _golem_k(col, eye, bool(u.get("elite", false)) or bool(u.get("boss", false)))
			else: _golem(col, eye)
		"scarecrow": _scarecrow(col, eye)
		"crystal":
			if chunky: _crystal_k(col, eye)
			else: _crystal(col, eye)
		"insect":
			if chunky: _insect_k(col, eye, kind)
			else: _insect(col, eye)
		"beast":
			if chunky: _beast_k(col, eye, kind)
			else: _beast(col, eye)
	if is_devil(kind) and plan != "beast":
		_horns(col.darkened(0.5))
		if bool(u.get("boss", false)) or kind.to_lower().contains("devil"):
			_wings(col.darkened(0.35))
	if plan != "beast" and plan != "insect" and not (chunky and plan in ["golem", "crystal"]):
		_arm_gear(role, col)   # A6: a chunky golem fights with its fists, a crystal with its shards
	if bool(u.get("boss", false)):
		_crown()
	elif bool(u.get("elite", false)):
		_torc()


## Hips, torso, head, two arms and two legs at human proportions; parts hang from the joints.
func _frame(hip_y: float, lean := 0.0) -> void:
	var hips := joint("hips", self, Vector3(0, hip_y, 0))
	var torso := joint("torso", hips, Vector3(0, 0.02, 0), Vector3(lean, 0, 0))
	joint("head", torso, Vector3(0, 0.48, 0.02))
	joint("arm_l", torso, Vector3(-0.22, 0.4, 0), Vector3(0, 0, -0.12))
	joint("arm_r", torso, Vector3(0.22, 0.4, 0), Vector3(0, 0, 0.12))
	joint("leg_l", hips, Vector3(-0.1, 0, 0))
	joint("leg_r", hips, Vector3(0.1, 0, 0))


func _skeleton(col: Color, eye: Material) -> void:
	var bone := mat(col.lerp(BONE, 0.55), 0.0, 0.0, 0.7)
	_frame(0.62)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		limb(leg, 0.035, 0.03, 0.3, bone)
		ball(leg, 0.045, bone, Vector3(0, -0.31, 0))
		cyl(leg, 0.03, 0.025, 0.28, bone, Vector3(0, -0.46, 0), Vector3.ZERO, 6)
		box(leg, Vector3(0.08, 0.04, 0.16), bone, Vector3(0, -0.6, 0.04))
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		limb(arm, 0.03, 0.025, 0.26, bone)
		cyl(arm, 0.025, 0.02, 0.24, bone, Vector3(0, -0.39, 0.03), Vector3(0.15, 0, 0), 6)
		ball(arm, 0.04, bone, Vector3(0, -0.53, 0.05))
	var t: Node3D = j.torso
	box(t, Vector3(0.24, 0.07, 0.12), bone, Vector3(0, 0.02, 0))   # pelvis
	for i in 5:
		box(t, Vector3(0.05, 0.05, 0.05), bone, Vector3(0, 0.08 + i * 0.065, -0.04))   # spine
	for i in 4:
		var rib := TorusMesh.new()
		rib.inner_radius = 0.1 - i * 0.008
		rib.outer_radius = 0.125 - i * 0.008
		rib.rings = 10
		rib.ring_segments = 4
		var r := _mi(t, rib, bone, Vector3(0, 0.38 - i * 0.07, 0.02))
		r.scale = Vector3(1.0, 0.6, 0.85)
	box(t, Vector3(0.34, 0.04, 0.06), bone, Vector3(0, 0.42, -0.02))   # collarbones
	var h: Node3D = j.head
	ball(h, 0.12, bone, Vector3(0, 0.08, 0), Vector3(0.9, 1.05, 1.0))
	box(h, Vector3(0.14, 0.05, 0.1), bone, Vector3(0, -0.02, 0.05))   # jaw
	ball(h, 0.03, eye, Vector3(-0.045, 0.09, 0.1))
	ball(h, 0.03, eye, Vector3(0.045, 0.09, 0.1))
	height = 1.3


func _ghoul(col: Color, eye: Material) -> void:
	var skin := mat(col, 0.0, 0.0, 0.6)
	var dark := mat(col.darkened(0.45))
	_frame(0.5, 0.45)   # hunched
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		leg.rotation.x = -0.25
		_base[leg.name] = leg.rotation
		limb(leg, 0.08, 0.06, 0.28, skin)
		cyl(leg, 0.06, 0.05, 0.24, dark, Vector3(0, -0.36, -0.06), Vector3(0.5, 0, 0), 6)
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		limb(arm, 0.07, 0.05, 0.34, skin)
		cyl(arm, 0.05, 0.04, 0.32, skin, Vector3(0, -0.5, 0.06), Vector3(0.25, 0, 0), 6)
		for c in 3:
			cyl(arm, 0.0, 0.015, 0.1, dark, Vector3((c - 1) * 0.025, -0.7, 0.1), Vector3(0.4, 0, 0), 4)   # claws
	var t: Node3D = j.torso
	ball(t, 0.2, skin, Vector3(0, 0.25, 0), Vector3(1.15, 1.25, 0.9))
	ball(t, 0.14, dark, Vector3(0, 0.36, -0.12), Vector3(1.2, 0.8, 0.8))   # the hump
	var h: Node3D = j.head
	h.position = Vector3(0, 0.42, 0.12)
	ball(h, 0.11, skin, Vector3(0, 0.02, 0.02), Vector3(1.0, 0.95, 1.15))
	box(h, Vector3(0.12, 0.04, 0.08), dark, Vector3(0, -0.06, 0.08))
	ball(h, 0.022, eye, Vector3(-0.04, 0.04, 0.12))
	ball(h, 0.022, eye, Vector3(0.04, 0.04, 0.12))
	height = 1.2


func _robe(col: Color, eye: Material, hood_col: Color) -> void:
	var cloth := mat(col)
	var hood := mat(hood_col)
	var void_ := mat(Color("0b0a0a"), 0.0, 0.0, 1.0)
	_frame(0.62)
	# the robe hangs from the hips to the ground, ragged at the hem
	cyl(j.hips, 0.17, 0.32, 0.64, cloth, Vector3(0, -0.3, 0), Vector3.ZERO, 9)
	for i in 9:
		var a := TAU * i / 9.0
		box(j.hips, Vector3(0.1, 0.12, 0.03), cloth, Vector3(sin(a) * 0.3, -0.6, cos(a) * 0.3), Vector3(0.25, a, 0))
	var t: Node3D = j.torso
	cyl(t, 0.15, 0.18, 0.46, cloth, Vector3(0, 0.22, 0), Vector3.ZERO, 9)
	box(t, Vector3(0.36, 0.05, 0.08), hood, Vector3(0, 0.02, 0.1))   # a rope belt
	for s in [-1, 1]:
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		limb(arm, 0.05, 0.09, 0.42, cloth)   # a sleeve, widening
		ball(arm, 0.04, mat(BONE.darkened(0.2)), Vector3(0, -0.46, 0.02))
	var h: Node3D = j.head
	ball(h, 0.15, hood, Vector3(0, 0.06, -0.02), Vector3(1.0, 1.15, 1.05))
	cyl(h, 0.0, 0.09, 0.18, hood, Vector3(0, 0.22, -0.08), Vector3(-0.5, 0, 0), 6)   # the hood's peak
	ball(h, 0.1, void_, Vector3(0, 0.04, 0.07), Vector3(0.9, 1.0, 0.6))
	ball(h, 0.022, eye, Vector3(-0.035, 0.06, 0.13))
	ball(h, 0.022, eye, Vector3(0.035, 0.06, 0.13))


func _robed(col: Color, eye: Material) -> void:
	_robe(col, eye, col.darkened(0.3))
	height = 1.35


func _hero(col: Color, _eye: Material) -> void:
	var robe_col := col if col != Color() else Color("2a2630")
	_robe(robe_col.darkened(0.15), mat(Color("7dff9a"), 4.0), robe_col.darkened(0.45))
	# a spiked mantle and a skull at the belt
	var t: Node3D = j.torso
	var mantle := mat(Color("1b1a1d"))
	cyl(t, 0.2, 0.3, 0.12, mantle, Vector3(0, 0.42, 0), Vector3.ZERO, 8)
	for s in [-1, 1]:
		cyl(t, 0.0, 0.04, 0.2, mat(BONE), Vector3(s * 0.22, 0.52, -0.02), Vector3(0, 0, -s * 0.5), 5)
	ball(t, 0.06, mat(BONE), Vector3(0.14, 0.0, 0.14))
	# the staff, its green flame lighting the hand that holds it
	var arm: Node3D = j.arm_r
	arm.rotation = Vector3(-0.35, 0, 0.12)
	_base["arm_r"] = arm.rotation
	cyl(arm, 0.025, 0.03, 1.55, mat(WOOD), Vector3(0, -0.2, 0.08), Vector3(0.35, 0, 0), 6)
	ball(arm, 0.07, mat(BONE), Vector3(0, 0.52, 0.34))
	# R92: the staff's flame takes the weapon's tier colour; a finer weapon crowns the staff
	var wt := int(_gear.get("weapon", {}).get("t", 0)) if _gear.get("weapon") is Dictionary else -1
	var flame: Color = Color("7dff9a") if wt <= 0 else TIER_COL[clampi(wt, 0, 5)]
	ball(arm, 0.06, mat(flame, 4.5), Vector3(0, 0.62, 0.36))
	if wt >= 2:   # bone prongs cupping the flame
		for i in (3 if wt < 4 else 5):
			var a := TAU * i / (3.0 if wt < 4 else 5.0)
			cyl(arm, 0.0, 0.014, 0.16, mat(BONE.darkened(0.1)), Vector3(sin(a) * 0.07, 0.62, 0.36 + cos(a) * 0.07), Vector3(cos(a) * 0.45, 0, -sin(a) * 0.45), 4)
	if wt >= 4:   # shards circling the flame
		for i in 3:
			var a := TAU * i / 3.0 + 0.4
			box(arm, Vector3(0.03, 0.07, 0.03), mat(flame, 3.0), Vector3(sin(a) * 0.15, 0.66, 0.36 + cos(a) * 0.15), Vector3(0.3, a, 0.4))
	var glow := OmniLight3D.new()
	glow.light_color = flame
	glow.light_energy = 0.9
	glow.omni_range = 2.2
	glow.position = Vector3(0, 0.66, 0.36)
	arm.add_child(glow)
	_hero_gear(t)
	height = 1.5


## R92: the armor edges the mantle in its tier's colour (and raises more and longer spikes); the relic hangs at the belt
## as a small book or orb in its colour, glowing at the higher tiers.
func _hero_gear(t: Node3D) -> void:
	var at := int(_gear.get("armor", {}).get("t", -1)) if _gear.get("armor") is Dictionary else -1
	if at >= 1:
		var trim := mat(TIER_COL[clampi(at, 0, 5)], 0.6 if at >= 3 else 0.0, 0.5, 0.5)
		var tor := TorusMesh.new()
		tor.inner_radius = 0.2
		tor.outer_radius = 0.235
		tor.rings = 16
		tor.ring_segments = 4
		_mi(t, tor, trim, Vector3(0, 0.48, 0)).scale = Vector3(1.0, 0.6, 1.0)
		if at >= 3:
			for s in [-1, 1]:
				for k in (2 if at < 5 else 3):
					cyl(t, 0.0, 0.03, 0.16 + 0.05 * k, mat(BONE.darkened(0.05 * k)), Vector3(s * (0.16 + 0.04 * k), 0.5 + 0.02 * k, -0.06 - 0.03 * k), Vector3(-0.3, 0, -s * (0.35 + 0.2 * k)), 5)
		if at >= 5:   # a high collar
			cyl(t, 0.2, 0.16, 0.14, trim, Vector3(0, 0.56, -0.04), Vector3(0.2, 0, 0), 8)
	var rt := int(_gear.get("relic", {}).get("t", -1)) if _gear.get("relic") is Dictionary else -1
	if rt >= 1:
		var rc: Color = TIER_COL[clampi(rt, 0, 5)]
		if rt % 2 == 1:   # a book on a chain at the hip
			box(t, Vector3(0.1, 0.13, 0.04), mat(Color("3b2a1e")), Vector3(-0.2, 0.02, 0.06), Vector3(0, 0.3, 0.15))
			box(t, Vector3(0.105, 0.02, 0.045), mat(rc, 1.5 if rt >= 3 else 0.3), Vector3(-0.2, 0.06, 0.06), Vector3(0, 0.3, 0.15))
		else:   # an orb in a cage of bone
			ball(t, 0.05, mat(rc, 2.5 if rt >= 3 else 0.6), Vector3(-0.2, 0.0, 0.08))
			var cage := TorusMesh.new()
			cage.inner_radius = 0.05
			cage.outer_radius = 0.06
			cage.rings = 10
			cage.ring_segments = 4
			_mi(t, cage, mat(BONE), Vector3(-0.2, 0.0, 0.08), Vector3(PI / 2, 0, 0))


func _knight(col: Color, eye: Material) -> void:
	var plate := mat(col.lerp(Color("8a8880"), 0.25), 0.0, 0.65, 0.45)
	var under := mat(col.darkened(0.5))
	var cloth := mat(Color("4a1c16") if col.r > col.b else col.darkened(0.3))
	_frame(0.64)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		limb(leg, 0.07, 0.06, 0.32, plate)
		ball(leg, 0.06, plate, Vector3(0, -0.33, 0.01))
		cyl(leg, 0.06, 0.065, 0.26, plate, Vector3(0, -0.48, 0), Vector3.ZERO, 6)
		box(leg, Vector3(0.11, 0.06, 0.2), under, Vector3(0, -0.61, 0.04))
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		ball(arm, 0.1, plate, Vector3(0, 0.0, 0), Vector3(1.2, 0.8, 1.1))   # pauldron
		limb(arm, 0.055, 0.05, 0.28, plate)
		cyl(arm, 0.05, 0.055, 0.24, plate, Vector3(0, -0.4, 0.03), Vector3(0.2, 0, 0), 6)
		box(arm, Vector3(0.08, 0.08, 0.08), under, Vector3(0, -0.54, 0.06))
	var t: Node3D = j.torso
	box(t, Vector3(0.36, 0.42, 0.22), plate, Vector3(0, 0.24, 0))
	box(t, Vector3(0.3, 0.12, 0.24), plate, Vector3(0, 0.03, 0))
	box(t, Vector3(0.2, 0.36, 0.03), cloth, Vector3(0, 0.2, 0.12))   # tabard
	box(t, Vector3(0.38, 0.5, 0.03), cloth, Vector3(0, -0.02, -0.13), Vector3(0.12, 0, 0))   # cape
	var h: Node3D = j.head
	cyl(h, 0.11, 0.12, 0.24, plate, Vector3(0, 0.09, 0), Vector3.ZERO, 8)
	box(h, Vector3(0.2, 0.02, 0.02), eye, Vector3(0, 0.1, 0.115))   # the visor's slit
	box(h, Vector3(0.02, 0.1, 0.02), under, Vector3(0, 0.03, 0.118))
	height = 1.4


func _wraith(col: Color, eye: Material) -> void:
	var shroud := mat(col.lightened(0.1), 0.0, 0.0, 1.0, 0.62)
	shroud.emission_enabled = true
	shroud.emission = col
	shroud.emission_energy_multiplier = 0.4
	var void_ := mat(Color("050505"), 0.0, 0.0, 1.0)
	_frame(0.72)
	_float = 0.22
	cyl(j.hips, 0.17, 0.0, 0.7, shroud, Vector3(0, -0.32, -0.08), Vector3(-0.35, 0, 0), 8)   # trails away to nothing
	var t: Node3D = j.torso
	cyl(t, 0.16, 0.18, 0.46, shroud, Vector3(0, 0.22, 0), Vector3.ZERO, 8)
	for s in [-1, 1]:
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		arm.rotation = Vector3(-0.6, 0, s * 0.35)
		_base[arm.name] = arm.rotation
		limb(arm, 0.05, 0.1, 0.48, shroud)
		for c in 3:
			cyl(arm, 0.0, 0.012, 0.14, mat(BONE), Vector3((c - 1) * 0.03, -0.54, 0.02), Vector3.ZERO, 4)
	var h: Node3D = j.head
	ball(h, 0.15, shroud, Vector3(0, 0.06, -0.02), Vector3(1.0, 1.2, 1.05))
	ball(h, 0.1, void_, Vector3(0, 0.04, 0.07), Vector3(0.9, 1.0, 0.6))
	ball(h, 0.025, eye, Vector3(-0.035, 0.06, 0.13))
	ball(h, 0.025, eye, Vector3(0.035, 0.06, 0.13))
	height = 1.45


func _golem(col: Color, eye: Material) -> void:
	var stone := mat(col, 0.0, 0.0, 1.0)
	var dark := mat(col.darkened(0.35), 0.0, 0.0, 1.0)
	_frame(0.55, 0.25)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		box(leg, Vector3(0.15, 0.3, 0.16), stone, Vector3(0, -0.15, 0))
		box(leg, Vector3(0.14, 0.24, 0.15), dark, Vector3(0, -0.42, 0.02))
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		box(arm, Vector3(0.2, 0.18, 0.2), stone, Vector3(s * 0.04, 0.02, 0))
		box(arm, Vector3(0.13, 0.32, 0.13), stone, Vector3(0, -0.22, 0))
		box(arm, Vector3(0.15, 0.24, 0.15), dark, Vector3(0, -0.48, 0.04), Vector3(0.2, 0, 0))
	var t: Node3D = j.torso
	box(t, Vector3(0.46, 0.4, 0.3), stone, Vector3(0, 0.24, 0), Vector3(0, 0, 0.05))
	box(t, Vector3(0.3, 0.16, 0.24), dark, Vector3(0, 0.0, 0))
	for i in 3:
		box(t, Vector3(0.2 - i * 0.04, 0.012, 0.02), mat(Color("ff7a30"), 1.4), Vector3(0.05 - i * 0.03, 0.18 + i * 0.07, 0.152), Vector3(0, 0, 0.4 - i * 0.5))   # cracks
	var h: Node3D = j.head
	h.position = Vector3(0, 0.42, 0.1)
	box(h, Vector3(0.18, 0.16, 0.18), stone, Vector3(0, 0.06, 0))
	ball(h, 0.025, eye, Vector3(-0.045, 0.08, 0.09))
	ball(h, 0.025, eye, Vector3(0.045, 0.08, 0.09))
	height = 1.3


func _scarecrow(col: Color, eye: Material) -> void:
	var wood := mat(col.darkened(0.15), 0.0, 0.0, 1.0)
	var sack := mat(Color("7a6a4a"))
	var straw := mat(Color("a08a4a"))
	_frame(0.66)
	cyl(j.hips, 0.04, 0.05, 0.66, wood, Vector3(0, -0.33, 0), Vector3.ZERO, 6)   # one post for legs
	var t: Node3D = j.torso
	cyl(t, 0.13, 0.16, 0.44, mat(col), Vector3(0, 0.22, 0), Vector3.ZERO, 7)
	for s in [-1, 1]:
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		arm.rotation = Vector3(0, 0, s * -1.25)   # the crossbar
		_base[arm.name] = arm.rotation
		limb(arm, 0.035, 0.03, 0.5, wood)
		for c in 3:
			cyl(arm, 0.0, 0.014, 0.16, wood, Vector3(0.02 * c, -0.48 - 0.03 * c, 0.02), Vector3(0.4 * (c - 1), 0, 0.5), 4)   # twigs
			cyl(arm, 0.0, 0.02, 0.14, straw, Vector3(0.0, -0.08 - 0.12 * c, 0.04), Vector3(0.8, 0, 0.3 * s), 4)
	var h: Node3D = j.head
	ball(h, 0.13, sack, Vector3(0, 0.08, 0), Vector3(1.0, 1.1, 0.95))
	box(h, Vector3(0.1, 0.012, 0.02), mat(Color("1a120a")), Vector3(0, 0.02, 0.125))   # stitched mouth
	ball(h, 0.022, eye, Vector3(-0.045, 0.1, 0.11))
	ball(h, 0.022, eye, Vector3(0.045, 0.1, 0.11))
	cyl(h, 0.06, 0.2, 0.08, wood, Vector3(0, 0.2, 0), Vector3.ZERO, 8)   # a brim
	cyl(h, 0.0, 0.07, 0.18, wood, Vector3(0, 0.32, -0.02), Vector3(-0.2, 0, 0), 6)
	height = 1.4


func _crystal(col: Color, eye: Material) -> void:
	var glass := mat(col.lightened(0.2), 0.6, 0.2, 0.15, 0.7)
	var core := mat(col.lightened(0.4), 2.5)
	_frame(0.62)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		cyl(leg, 0.07, 0.03, 0.62, glass, Vector3(0, -0.31, 0), Vector3.ZERO, 4)
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		cyl(arm, 0.06, 0.02, 0.5, glass, Vector3(0, -0.25, 0), Vector3.ZERO, 4)
		cyl(arm, 0.0, 0.06, 0.3, glass, Vector3(s * 0.05, 0.12, 0), Vector3(0, 0, -s * 0.4), 4)   # shards on the shoulder
	var t: Node3D = j.torso
	cyl(t, 0.2, 0.08, 0.48, glass, Vector3(0, 0.24, 0), Vector3.ZERO, 5)
	ball(t, 0.07, core, Vector3(0, 0.26, 0))
	var h: Node3D = j.head
	cyl(h, 0.0, 0.1, 0.24, glass, Vector3(0, 0.14, 0), Vector3.ZERO, 4)
	ball(h, 0.025, eye, Vector3(0, 0.08, 0.06))
	height = 1.4


func _horns(c: Color) -> void:
	var m := mat(c, 0.0, 0.0, 0.5)
	if not j.has("head"):
		return
	for s in [-1, 1]:
		var h := cyl(j.head, 0.0, 0.035, 0.2, m, Vector3(s * 0.08, 0.2, -0.02), Vector3(-0.4, 0, -s * 0.5), 5)
		h.scale = Vector3.ONE


func _wings(c: Color) -> void:
	if not j.has("torso"):
		return
	var m := mat(c, 0.0, 0.0, 0.9, 0.92)
	for s in [-1, 1]:
		var w := joint("wing_" + ("l" if s < 0 else "r"), j.torso, Vector3(s * 0.1, 0.36, -0.12), Vector3(0.2, s * 0.6, s * 0.5))
		cyl(w, 0.012, 0.02, 0.6, mat(c.darkened(0.3)), Vector3(s * 0.3, 0.1, 0), Vector3(0, 0, s * -1.2), 4)
		for i in 3:
			box(w, Vector3(0.22, 0.32 - i * 0.06, 0.01), m, Vector3(s * (0.15 + i * 0.16), -0.06 - i * 0.03, 0), Vector3(0, 0, s * 0.15 * i))


func _insect(col: Color, eye: Material) -> void:
	var shell := mat(col, 0.0, 0.3, 0.35)
	var dark := mat(col.darkened(0.5), 0.0, 0.2, 0.5)
	var body := joint("body", self, Vector3(0, 0.3, 0))
	ball(body, 0.24, shell, Vector3(0, 0.02, -0.22), Vector3(1.0, 0.7, 1.35))   # abdomen
	ball(body, 0.15, shell, Vector3(0, 0.04, 0.08), Vector3(1.1, 0.75, 0.9))    # thorax
	box(body, Vector3(0.012, 0.16, 0.5), dark, Vector3(0, 0.18, -0.2))           # the shell's seam
	var head := joint("head", body, Vector3(0, 0.04, 0.24))
	ball(head, 0.1, dark, Vector3.ZERO, Vector3(1.0, 0.8, 1.0))
	for s in [-1, 1]:
		cyl(head, 0.0, 0.025, 0.16, dark, Vector3(s * 0.05, -0.02, 0.12), Vector3(1.4, 0, s * 0.4), 4)   # mandibles
		ball(head, 0.025, eye, Vector3(s * 0.05, 0.04, 0.08))
	var legs := []
	for i in 3:
		for s in [-1, 1]:
			var l := joint("leg%d%s" % [i, "l" if s < 0 else "r"], body, Vector3(s * 0.12, 0.0, 0.12 - i * 0.14), Vector3(0, 0, s * 1.0))
			cyl(l, 0.02, 0.015, 0.24, dark, Vector3(s * 0.0, -0.12, 0), Vector3.ZERO, 4)
			cyl(l, 0.015, 0.008, 0.26, dark, Vector3(s * -0.1, -0.3, 0), Vector3(0, 0, s * -0.9), 4)
			legs.append(l)
	height = 0.75


func _beast(col: Color, eye: Material) -> void:
	var fur := mat(col, 0.0, 0.0, 1.0)
	var dark := mat(col.darkened(0.45), 0.0, 0.0, 1.0)
	var body := joint("body", self, Vector3(0, 0.46, 0))
	ball(body, 0.22, fur, Vector3(0, 0, -0.05), Vector3(0.95, 0.95, 1.7))
	ball(body, 0.18, fur, Vector3(0, 0.05, 0.2), Vector3(1.0, 1.05, 1.0))   # shoulders
	for i in 4:
		cyl(body, 0.0, 0.03, 0.12, dark, Vector3(0, 0.2, 0.18 - i * 0.12), Vector3(-0.3, 0, 0), 4)   # a ridge of bristles
	var head := joint("head", body, Vector3(0, 0.12, 0.38))
	ball(head, 0.12, fur, Vector3.ZERO, Vector3(1.0, 0.9, 1.1))
	cyl(head, 0.05, 0.08, 0.2, dark, Vector3(0, -0.03, 0.14), Vector3(PI / 2, 0, 0), 6)   # the snout
	for s in [-1, 1]:
		cyl(head, 0.0, 0.04, 0.12, dark, Vector3(s * 0.07, 0.12, -0.02), Vector3(-0.3, 0, s * 0.3), 4)   # ears
		ball(head, 0.022, eye, Vector3(s * 0.055, 0.04, 0.09))
		cyl(head, 0.0, 0.012, 0.05, mat(BONE), Vector3(s * 0.03, -0.08, 0.22), Vector3(PI, 0, 0), 4)   # fangs
	for i in 2:
		for s in [-1, 1]:
			var l := joint("leg%d%s" % [i, "l" if s < 0 else "r"], body, Vector3(s * 0.12, -0.08, 0.2 - i * 0.38))
			limb(l, 0.05, 0.035, 0.38, fur if i == 0 else dark)
			box(l, Vector3(0.07, 0.03, 0.1), dark, Vector3(0, -0.38, 0.03))
	var tail := joint("tail", body, Vector3(0, 0.04, -0.4), Vector3(-0.9, 0, 0))
	limb(tail, 0.03, 0.008, 0.5, dark)
	height = 0.85


# ---------------------------------------------------------------- A6: chunky creatures
## A smooth flat colour, the way the packs' atlases read (no grit).
func flat(c: Color, rough := 0.8, emit := 0.0, alpha := 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(c.r, c.g, c.b, alpha)
	m.roughness = rough
	if emit > 0.0:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = emit
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mats.append(m)
	return m


## One of the Forest pack's rocks, scaled to `size`, its atlas washed in `tint`.
func rock(parent: Node3D, rname: String, size: Vector3, pos: Vector3, rot := Vector3.ZERO, tint := Color.WHITE) -> MeshInstance3D:
	var m := KayKit.prop_mesh(rname)
	if m == null:
		return box(parent, size, flat(tint), pos, rot)
	var ab := m.get_aabb()
	var mi := MeshInstance3D.new()
	mi.mesh = m
	var src := m.surface_get_material(0) as StandardMaterial3D
	var sm := StandardMaterial3D.new()
	if src:
		sm.albedo_texture = src.albedo_texture
	sm.albedo_color = tint
	sm.roughness = 0.95
	mats.append(sm)
	mi.material_override = sm
	mi.scale = Vector3(size.x / maxf(ab.size.x, 0.01), size.y / maxf(ab.size.y, 0.01), size.z / maxf(ab.size.z, 0.01))
	# centre the rock on pos whatever its own pivot
	var c := ab.get_center() * mi.scale
	mi.position = pos - Basis.from_euler(rot) * c
	mi.rotation = rot
	parent.add_child(mi)
	return mi


## A golem: boulders for a chest and fists, stubby rock legs, a small head sunk between the shoulders, a rune burning in
## its chest; moss on the shoulders of the old ones.
func _golem_k(col: Color, eye: Material, old: bool) -> void:
	var w := Color.WHITE.lerp(col, 0.4)
	var tint := Color(w.r * 1.9, w.g * 1.85, w.b * 1.8)   # the pack's rock atlas is dark (A3): lift it
	var dark := Color(tint.r * 0.7, tint.g * 0.7, tint.b * 0.7)
	var rune := flat(Color("ff7a30"), 0.5, 2.2)
	_frame(0.36)
	j.arm_l.position = Vector3(-0.42, 0.42, 0)
	j.arm_r.position = Vector3(0.42, 0.42, 0)
	j.leg_l.position = Vector3(-0.16, 0, 0)
	j.leg_r.position = Vector3(0.16, 0, 0)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		rock(leg, "Rock_1_A_Color1", Vector3(0.26, 0.3, 0.28), Vector3(0, -0.2, 0.02), Vector3(0, s * 0.6, 0), dark)
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		rock(arm, "Rock_3_C_Color1", Vector3(0.3, 0.28, 0.3), Vector3(s * 0.04, 0.02, 0), Vector3(0, s * 1.1, 0), tint)   # the shoulder
		rock(arm, "Rock_1_C_Color1", Vector3(0.17, 0.24, 0.17), Vector3(0, -0.2, 0.02), Vector3.ZERO, dark)
		rock(arm, "Rock_3_A_Color1", Vector3(0.3, 0.27, 0.3), Vector3(0, -0.4, 0.05), Vector3(0, s * 0.4, 0), tint)   # the fist
		if old:
			rock(arm, "Bush_2_A_Color1", Vector3(0.2, 0.1, 0.2), Vector3(s * 0.03, 0.15, -0.02), Vector3.ZERO, Color("6f7a52"))
	var t: Node3D = j.torso
	rock(t, "Rock_3_A_Color1", Vector3(0.7, 0.56, 0.5), Vector3(0, 0.26, -0.02), Vector3(0, 0.4, 0), tint)
	rock(t, "Rock_1_C_Color1", Vector3(0.42, 0.22, 0.36), Vector3(0, 0.0, 0), Vector3.ZERO, dark)   # the hips
	var g := joint("rune", t, Vector3(0, 0.27, 0.25))
	for i in 4:   # a crack down the chest with the fire showing through
		box(g, Vector3(0.025, 0.1, 0.02), rune, Vector3(0.025 * (1 if i % 2 == 0 else -1), 0.12 - i * 0.08, 0), Vector3(0, 0, 0.45 * (1 if i % 2 == 0 else -1)))
	var h: Node3D = j.head
	h.position = Vector3(0, 0.5, 0.1)
	rock(h, "Rock_1_A_Color1", Vector3(0.24, 0.2, 0.22), Vector3(0, 0.06, 0), Vector3(0, 0.3, 0), tint)
	box(h, Vector3(0.18, 0.035, 0.04), flat(Color("1a1612")), Vector3(0, 0.08, 0.1))   # a brow over the eyes
	ball(h, 0.03, eye, Vector3(-0.05, 0.05, 0.11))
	ball(h, 0.03, eye, Vector3(0.05, 0.05, 0.11))
	height = 1.3


## A crystal: a gem for a head with its light inside, a faceted chest, shard shoulders and blade arms, short legs of
## stone the crystal grew from.
func _crystal_k(col: Color, eye: Material) -> void:
	var c := col.lightened(0.15)
	var glass := flat(c, 0.15, 0.35, 0.85)
	glass.metallic = 0.3
	var deep := flat(c.darkened(0.35), 0.2, 0.2, 0.9)
	var core := flat(c.lightened(0.45), 0.3, 2.6)
	var base := Color("6a625a").lerp(col, 0.15)
	_frame(0.34)
	j.arm_l.position = Vector3(-0.3, 0.36, 0)
	j.arm_r.position = Vector3(0.3, 0.36, 0)
	for s in [-1, 1]:
		var leg: Node3D = j["leg_l" if s < 0 else "leg_r"]
		rock(leg, "Rock_1_C_Color1", Vector3(0.17, 0.32, 0.18), Vector3(0, -0.18, 0), Vector3(0, s * 0.5, 0), base)
		var arm: Node3D = j["arm_l" if s < 0 else "arm_r"]
		cyl(arm, 0.0, 0.09, 0.34, glass, Vector3(s * 0.04, 0.12, 0), Vector3(0, 0, -s * 0.5), 5)   # the shoulder shard
		cyl(arm, 0.07, 0.05, 0.22, deep, Vector3(0, -0.1, 0), Vector3.ZERO, 5)
		cyl(arm, 0.06, 0.0, 0.36, glass, Vector3(0, -0.38, 0.04), Vector3(0.15, 0, 0), 4)   # a blade for a hand
	var t: Node3D = j.torso
	var chest := cyl(t, 0.26, 0.14, 0.42, glass, Vector3(0, 0.22, 0), Vector3.ZERO, 6)
	chest.scale = Vector3(1, 1, 0.8)
	cyl(t, 0.14, 0.0, 0.16, deep, Vector3(0, -0.06, 0), Vector3.ZERO, 6)
	ball(t, 0.08, core, Vector3(0, 0.25, 0.05), Vector3.ONE, 8)
	for i in 3:   # shards breaking out of the back
		cyl(t, 0.0, 0.05, 0.28 - i * 0.05, deep, Vector3((i - 1) * 0.12, 0.42, -0.12), Vector3(-0.5, 0, (i - 1) * -0.4), 4)
	var h: Node3D = j.head
	h.position = Vector3(0, 0.48, 0.02)
	cyl(h, 0.0, 0.2, 0.26, glass, Vector3(0, 0.27, 0), Vector3.ZERO, 6)   # a big gem: pointed crown
	cyl(h, 0.2, 0.0, 0.18, glass, Vector3(0, 0.05, 0), Vector3.ZERO, 6)   # and keel
	ball(h, 0.06, core, Vector3(0, 0.14, 0), Vector3.ONE, 8)
	ball(h, 0.035, eye, Vector3(-0.07, 0.15, 0.15))
	ball(h, 0.035, eye, Vector3(0.07, 0.15, 0.15))
	var lamp := OmniLight3D.new()
	lamp.light_color = c.lightened(0.3)
	lamp.light_energy = 0.6
	lamp.omni_range = 1.4
	lamp.position = Vector3(0, 0.3, 0.2)
	t.add_child(lamp)
	height = 1.35


## An insect: a domed shell split down the back, a big head with round eyes and mandibles, six short jointed legs;
## mites are rounder, crawlers and weavers longer in the leg.
func _insect_k(col: Color, eye: Material, kind: String) -> void:
	var k := kind.to_lower()
	var long := k.contains("crawler") or k.contains("weaver")
	var rounded := k.contains("mite") or k.contains("flies")
	var shell := flat(col, 0.4)
	shell.metallic = 0.25
	var belly := flat(col.darkened(0.45), 0.6)
	var legc := flat(col.darkened(0.6), 0.6)
	var body := joint("body", self, Vector3(0, 0.34, 0))
	var dome := Vector3(1.1, 0.8, 1.0) if rounded else Vector3(1.0, 0.72, 1.3)
	for s in [-1, 1]:   # two wing cases meeting at a seam
		var half := ball(body, 0.26, shell, Vector3(s * 0.065, 0.06, -0.14), dome * Vector3(0.55, 1, 1), 14)
		half.rotation = Vector3(0, 0, s * 0.08)
	ball(body, 0.22, belly, Vector3(0, -0.02, -0.12), Vector3(1.0, 0.55, 1.25), 12)
	ball(body, 0.13, belly, Vector3(0, 0.02, 0.12), Vector3(1.1, 0.8, 0.9), 12)   # the thorax
	var head := joint("head", body, Vector3(0, 0.04, 0.25))
	ball(head, 0.15, shell, Vector3.ZERO, Vector3(1.05, 0.9, 0.95), 14)
	for s in [-1, 1]:
		ball(head, 0.05, eye, Vector3(s * 0.08, 0.04, 0.1), Vector3.ONE, 8)
		var mand := cyl(head, 0.0, 0.035, 0.16, legc, Vector3(s * 0.06, -0.06, 0.16), Vector3(1.5, 0, s * 0.5), 5)
		mand.scale = Vector3(1, 1, 0.7)
		cyl(head, 0.006, 0.012, 0.22, legc, Vector3(s * 0.06, 0.14, 0.06), Vector3(0.6, 0, s * 0.5), 4)   # feelers
	var reach := 1.35 if long else 1.0
	for i in 3:
		for s in [-1, 1]:
			var l := joint("leg%d%s" % [i, "l" if s < 0 else "r"], body, Vector3(s * 0.16, -0.02, 0.12 - i * 0.14), Vector3(0, (i - 1) * -s * 0.4, s * 0.9))
			cyl(l, 0.035, 0.03, 0.16 * reach, legc, Vector3(0, -0.08 * reach, 0), Vector3.ZERO, 6)
			ball(l, 0.035, legc, Vector3(0, -0.16 * reach, 0), Vector3.ONE, 6)
			cyl(l, 0.03, 0.012, 0.24 * reach, legc, Vector3(s * -0.09 * reach, -0.27 * reach, 0), Vector3(0, 0, s * -0.85), 6)
	height = 0.8


## A beast: a big head with a blunt muzzle and ears, a thick chest, stubby legs and paws, a tail; rats have round ears,
## a pointed snout and a long bare tail.
func _beast_k(col: Color, eye: Material, kind: String) -> void:
	var rat := kind.to_lower().contains("rat")
	var fur := flat(col, 0.95)
	var dark := flat(col.darkened(0.4), 0.95)
	var skin := flat(Color("b08a80").lerp(col, 0.3), 0.7)
	var body := joint("body", self, Vector3(0, 0.36, 0))
	ball(body, 0.24, fur, Vector3(0, 0.02, -0.1), Vector3(0.95, 0.85, 1.4), 14)
	ball(body, 0.22, fur, Vector3(0, 0.07, 0.14), Vector3(1.05, 1.0, 1.0), 14)   # the chest
	if not rat:
		for i in 4:
			cyl(body, 0.0, 0.035, 0.12, dark, Vector3(0, 0.27 - i * 0.02, 0.14 - i * 0.12), Vector3(-0.4, 0, 0), 5)   # hackles
	var head := joint("head", body, Vector3(0, 0.2, 0.34))
	ball(head, 0.17, fur, Vector3.ZERO, Vector3(1.05, 0.95, 1.0), 14)
	if rat:
		cyl(head, 0.02, 0.1, 0.2, fur, Vector3(0, -0.04, 0.17), Vector3(PI / 2, 0, 0), 8)
		ball(head, 0.03, skin, Vector3(0, -0.04, 0.27), Vector3.ONE, 6)
	else:
		var muzzle := box(head, Vector3(0.16, 0.11, 0.16), dark, Vector3(0, -0.05, 0.15))
		muzzle.rotation.x = 0.1
		ball(head, 0.035, flat(Color("1a1412")), Vector3(0, -0.01, 0.23), Vector3.ONE, 6)
	for s in [-1, 1]:
		if rat:
			var ear := ball(head, 0.08, skin, Vector3(s * 0.12, 0.13, -0.03), Vector3(1, 1, 0.3), 10)
			ear.rotation.y = s * 0.4
		else:
			var ear := cyl(head, 0.0, 0.07, 0.16, dark, Vector3(s * 0.1, 0.16, -0.02), Vector3(-0.25, 0, s * 0.35), 4)
			ear.scale = Vector3(1, 1, 0.5)
		ball(head, 0.035, eye, Vector3(s * 0.07, 0.04, 0.13), Vector3.ONE, 8)
		cyl(head, 0.0, 0.016, 0.06, flat(BONE, 0.5), Vector3(s * 0.04, -0.11, 0.2 if not rat else 0.24), Vector3(PI, 0, 0), 4)   # fangs
	for i in 2:
		for s in [-1, 1]:
			var l := joint("leg%d%s" % [i, "l" if s < 0 else "r"], body, Vector3(s * 0.14, -0.1, 0.17 - i * 0.36))
			limb(l, 0.07, 0.05, 0.24, fur)
			ball(l, 0.065, dark, Vector3(0, -0.24, 0.03), Vector3(1, 0.6, 1.3), 8)   # the paw
	var tail := joint("tail", body, Vector3(0, 0.06, -0.42), Vector3(-1.0 if rat else -0.6, 0, 0))
	if rat:
		limb(tail, 0.03, 0.006, 0.6, skin)
	else:
		limb(tail, 0.06, 0.02, 0.36, fur)
	height = 0.85


# ---------------------------------------------------------------- gear
func _arm_gear(role: String, col: Color) -> void:
	if not j.has("arm_r"):
		return
	var iron := mat(IRON, 0.0, 0.7, 0.4)
	var wood := mat(WOOD)
	var r: Node3D = j.arm_r
	var l: Node3D = j.arm_l
	var hand_r := Vector3(0, -0.52, 0.05)
	var hand_l := Vector3(0, -0.52, 0.05)
	match role:
		"vanguard":
			# a heater shield on the left arm, a mace in the right
			var sh := joint("shield", l, hand_l + Vector3(-0.02, 0.12, 0.1))
			box(sh, Vector3(0.36, 0.44, 0.04), mat(col.darkened(0.35), 0.0, 0.3, 0.6), Vector3.ZERO)
			cyl(sh, 0.0, 0.18, 0.16, mat(col.darkened(0.35), 0.0, 0.3, 0.6), Vector3(0, -0.28, 0), Vector3(PI, 0, 0), 4).scale = Vector3(1, 1, 0.2)
			ball(sh, 0.05, mat(GOLD, 0.0, 0.8, 0.3), Vector3(0, 0.02, 0.03))
			cyl(r, 0.018, 0.018, 0.42, wood, hand_r + Vector3(0, 0.1, 0.12), Vector3(1.2, 0, 0), 6)
			ball(r, 0.07, iron, hand_r + Vector3(0, 0.18, 0.32), Vector3.ONE, 6)
		"striker":
			var blade := joint("blade", r, hand_r, Vector3(1.0, 0, 0))
			box(blade, Vector3(0.05, 0.62, 0.012), mat(Color("9a968c"), 0.0, 0.85, 0.25), Vector3(0, 0.36, 0))
			box(blade, Vector3(0.18, 0.03, 0.04), iron, Vector3(0, 0.04, 0))
			cyl(blade, 0.02, 0.02, 0.12, wood, Vector3(0, -0.04, 0), Vector3.ZERO, 6)
		"mender":
			cyl(r, 0.02, 0.025, 1.2, wood, hand_r + Vector3(0, 0.25, 0.04), Vector3.ZERO, 6)
			var lamp := joint("lamp", r, hand_r + Vector3(0, 0.88, 0.04))
			box(lamp, Vector3(0.1, 0.12, 0.1), iron, Vector3.ZERO)
			ball(lamp, 0.04, mat(Color("e8d27a"), 4.0), Vector3.ZERO)
		"reaper":
			var pole := joint("scythe", r, hand_r, Vector3(0.3, 0, 0))
			cyl(pole, 0.018, 0.022, 1.4, wood, Vector3(0, 0.3, 0), Vector3.ZERO, 6)
			box(pole, Vector3(0.03, 0.06, 0.5), mat(Color("8a867c"), 0.0, 0.85, 0.3), Vector3(0, 0.98, 0.22), Vector3(0.25, 0, 0))
		"hexer":
			var orb := joint("orb", l, hand_l + Vector3(0, 0.05, 0.12))
			ball(orb, 0.07, mat(Color("c8ff6a"), 3.0), Vector3.ZERO)
			var halo := TorusMesh.new()
			halo.inner_radius = 0.09
			halo.outer_radius = 0.105
			_mi(orb, halo, mat(Color("c8ff6a"), 2.0), Vector3.ZERO, Vector3(PI / 2, 0, 0))


func _crown() -> void:
	var g := mat(GOLD, 0.6, 0.9, 0.3)
	var at: Node3D = j.get("head", self)
	var y := 0.24 if j.has("hips") else 0.12
	cyl(at, 0.12, 0.11, 0.05, g, Vector3(0, y, 0), Vector3.ZERO, 10)
	for i in 6:
		var a := TAU * i / 6.0
		cyl(at, 0.0, 0.025, 0.09, g, Vector3(sin(a) * 0.11, y + 0.07, cos(a) * 0.11), Vector3.ZERO, 4)


func _torc() -> void:
	var at: Node3D = j.get("torso", j.get("body", self))
	var band := TorusMesh.new()
	band.inner_radius = 0.12
	band.outer_radius = 0.15
	band.rings = 12
	band.ring_segments = 5
	_mi(at, band, mat(GOLD, 0.4, 0.9, 0.3), Vector3(0, 0.44 if j.has("hips") else 0.1, 0.02))


# ---------------------------------------------------------------- motion
func _process(dt: float) -> void:
	if _scattered:
		return
	_t += dt
	if _ap:
		position.y = _float + (0.06 * sin(_t * 1.3 + _phase) if _float > 0 else 0.0)
		_drive()
		return
	var s := sin(_t * 1.7 + _phase)
	position.y = _float + (0.06 * sin(_t * 1.3 + _phase) if _float > 0 else 0.0)
	if _busy:
		return
	if _stride and j.has("leg_l"):   # R94: a march: legs and arms swing against each other, the body dips each step
		var w := sin(_t * 9.0 + _phase)
		j.leg_l.rotation.x = _base.leg_l.x + 0.55 * w
		j.leg_r.rotation.x = _base.leg_r.x - 0.55 * w
		j.arm_l.rotation.x = _base.arm_l.x - 0.4 * w
		j.arm_r.rotation.x = _base.arm_r.x + 0.4 * w
		j.torso.rotation.x = _base.torso.x + 0.1
		position.y = _float + 0.03 * absf(w)
		return
	if _stride and j.has("body"):
		j.body.position.y = (0.3 if plan == "insect" else 0.46) + 0.03 * absf(sin(_t * 10.0 + _phase))
		return
	if j.has("torso"):
		j.torso.rotation.x = _base.torso.x + 0.025 * s
		j.head.rotation.y = 0.12 * sin(_t * 0.5 + _phase)
		j.arm_l.rotation.x = _base.arm_l.x + 0.06 * s
		j.arm_r.rotation.x = _base.arm_r.x - 0.06 * s
	if j.has("body"):
		j.body.position.y = (0.3 if plan == "insect" else 0.46) + 0.01 * s
		j.head.rotation.y = 0.18 * sin(_t * 0.7 + _phase)
	if j.has("tail"):
		j.tail.rotation.z = 0.35 * sin(_t * 2.3 + _phase)
	if j.has("wing_l"):
		j.wing_l.rotation.y = _base.wing_l.y - 0.15 * s
		j.wing_r.rotation.y = _base.wing_r.y + 0.15 * s


## A blow: the weapon arm draws back and comes down (a beast lunges with its head).
func swing(t := 0.28) -> void:
	if _ap:
		_act_play(_attack_anim(), t * 0.45)   # R110: lands when the figure's step in arrives (45% of t)
		return
	var tw := create_tween()
	_busy = true
	if j.has("arm_r"):
		var a: Node3D = j.arm_r
		tw.tween_property(a, "rotation:x", -2.3, t * 0.4).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tw.tween_property(a, "rotation:x", 0.5, t * 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_property(a, "rotation:x", float(_base.arm_r.x), t * 0.45)
	elif j.has("head"):
		var h: Node3D = j.head
		var z0 := h.position.z
		tw.tween_property(h, "position:z", z0 + 0.15, t * 0.4)
		tw.tween_property(h, "position:z", z0, t * 0.5)
	tw.tween_callback(func(): _busy = false)


## A spell: both arms rise and fall. big: a long call (a boss rearing up), not a quick cast.
func raise_arms(big := false) -> void:
	if _ap:
		var a: String = _qa.get("cast", _qa.get("attack2", _qa.get("attack", ""))) if not _qa.is_empty() else ("Ranged_Magic_Raise" if big else "Ranged_Magic_Shoot")
		_act_play(a, 0.3 if big else 0.1)   # R110: the quick cast lets go as the spell leaves
		return
	if not j.has("arm_l"):
		return
	_busy = true
	var tw := create_tween().set_parallel(true)
	for n in ["arm_l", "arm_r"]:
		tw.tween_property(j[n], "rotation:x", -2.6, 0.16).set_trans(Tween.TRANS_SINE)
	tw.chain().tween_interval(0.08)
	var back := tw.chain().set_parallel(true)
	for n in ["arm_l", "arm_r"]:
		back.tween_property(j[n], "rotation:x", float(_base[n].x), 0.24).set_trans(Tween.TRANS_SINE)
	back.chain().tween_callback(func(): _busy = false)


## The dead fall apart: a skeleton or a golem breaks into its pieces on the ground. Returns false for bodies that fall
## whole (the figure tips them over instead).
func collapse() -> bool:
	if _ap and not _qa.is_empty() and not _qa.has("death"):   # A7: a pack body with no death of its own is tipped over whole
		return false
	if _ap:   # the body plays its death and stays down; get_up() or rise() brings it back
		_scattered = true
		_act = ""
		var d := "Skeletons_Death" if _kit.has_meta("bones") else ("Death_A" if int(_phase * 10) % 2 == 0 else "Death_B")
		if _qa.has("death"):
			d = _qa.death
			if _float > 0.0:   # R110: a flyer drops to the ground, not in one frame
				_float = 0.0
				create_tween().tween_property(self, "position:y", 0.0, 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		_ap.speed_scale = 1.15 if d == "Death_B" else 1.0
		_ap.play(d if _ap.has_animation(d) else "Death_A", 0.1)
		return true
	if plan != "skeleton" and plan != "golem" and plan != "crystal" and plan != "scarecrow":
		return false
	_scattered = true
	var rng := RandomNumberGenerator.new()
	rng.seed = int(_phase * 1000)
	var parts: Array[MeshInstance3D] = []
	for n in find_children("*", "MeshInstance3D", true, false):
		parts.append(n)
	for p in parts:
		var g := p.global_transform
		p.get_parent().remove_child(p)
		add_child(p)
		p.global_transform = g
		var to := Vector3(p.position.x * 1.4 + rng.randf_range(-0.3, 0.3), 0.04 + rng.randf_range(0.0, 0.06), p.position.z * 1.4 + rng.randf_range(-0.3, 0.3))
		var tw := create_tween().set_parallel(true)
		var d := rng.randf_range(0.3, 0.55)
		tw.tween_property(p, "position", to, d).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		tw.tween_property(p, "rotation", Vector3(rng.randf_range(-1.5, 1.5), rng.randf_range(0, TAU), rng.randf_range(-1.5, 1.5)), d)
	return true


## R94: start or stop walking; stopping puts the legs back where they rest. speed: how fast the body moves over the
## ground (world units a second); R110: a pack body's steps then keep pace with it (a run when a walk cannot).
func stride(on: bool, speed := 0.0) -> void:
	_stride = on
	if _ap:
		_act = ""
		var w: String = _qa.get("walk", "Skeletons_Walking" if _kit.has_meta("bones") else "Walking_A")
		_walk_rate = 1.0
		if speed > 0.0 and _qa.is_empty() and _kit.is_inside_tree():
			var size := _kit.global_basis.get_scale().x
			var r := speed / maxf(float(STEP.get(w, 0.64)) * size, 0.01)
			if r > 2.2:
				w = "Running_A"
				r = speed / maxf(float(STEP[w]) * size, 0.01)
			_walk_rate = clampf(r, 0.7, 2.6)
		_walk = w
		if on:
			_ap.play(w, 0.2)
			_ap.speed_scale = _walk_rate
		else:
			_ap.play(_idle, 0.25)
			_ap.speed_scale = _rate
		return
	if not on:
		for n in ["leg_l", "leg_r"]:
			if j.has(n):
				j[n].rotation = _base[n]
		position.y = _float


func scattered() -> bool:
	return _scattered


# ---------------------------------------------------------------- KayKit bodies (the art round, Dec 16)
## Dresses this rig in a KayKit character: the dark atlas on every part, glowing eyes, the role's weapons in its hands,
## scaled to the height the field expects, idling. Returns false (and builds nothing) if the files are missing.
func _build_kit(body: String, role: String, col: Color, foe: bool, u: Dictionary) -> bool:
	var n := KayKit.character(body)
	if n == null:
		return false
	_kit = n
	var bones := body.begins_with("Skeleton")
	if bones:
		n.set_meta("bones", true)
	var ghost := plan == "wraith"
	var tex := KayKit.texture(body)
	# the creature's own colour washes the atlas a little, so two kinds of the same body still differ
	var tint := Color.WHITE.lerp(col, 0.35) if col != Color() else Color.WHITE
	if ghost:
		tint = Color(0.75, 0.85, 0.9, 0.55)
	elif plan == "hero":
		tint = Color(0.62, 0.56, 0.7)   # the necromancer's grey robe, a little violet
	var h := absi(str(u.get("key", "")).hash())   # A10: per-fighter looks from its key, never the rules' dice
	if plan != "hero" and not ghost:
		if bones and not foe:
			tint = tint * Color(0.7, 0.68, 0.58)   # your dead come up grimy, earth in the bones
		elif bool(u.get("elite", false)):
			tint = tint * Color(0.74, 0.66, 0.64)   # an elite is darker, a little blood in it
		var v := 0.9 + 0.12 * float((h >> 8) % 100) / 100.0
		var hue := 0.04 * (float((h >> 12) % 100) / 50.0 - 1.0)
		tint = Color(tint.r * v * (1.0 + hue), tint.g * v, tint.b * v * (1.0 - hue), tint.a)
	var skin := StandardMaterial3D.new()
	skin.albedo_texture = tex
	skin.albedo_color = tint
	skin.roughness = 0.92
	if ghost:
		skin.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		skin.emission_enabled = true
		skin.emission = Color(0.45, 0.6, 0.7)
		skin.emission_energy_multiplier = 0.35
	mats.append(skin)
	var eye := mat(Color("ff4a2a") if foe else Color("9dff8a"), 3.5)
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		var nm := str(mi.name)
		if nm.ends_with("_Hat") or nm.ends_with("BearHat"):   # the packs' hats read as toys; heads stay bare or hooded
			mi.visible = false
			continue
		for i in mi.mesh.get_surface_count():
			mi.set_surface_override_material(i, eye if nm.ends_with("_Eyes") else skin)
	add_child(n)
	var sk: Skeleton3D = n.find_child("Skeleton3D", true, false)
	var arms := KayKit.arms_of(body, "hero" if plan == "hero" else role, str(u.get("key", "")))
	_kit_moves(arms)
	for side in 2:
		var g := KayKit.gear(arms[side])
		if g == null or sk == null:
			continue
		var at := BoneAttachment3D.new()
		var left := side == 1 or str(arms[side]).begins_with("bow")   # R110: a bow is held in the left hand, drawn with the right
		at.bone_name = "handslot.l" if left else "handslot.r"
		sk.add_child(at)
		at.add_child(g)
	if sk:
		for b in [["head", "head"], ["chest", "torso"]]:
			var at := BoneAttachment3D.new()
			at.bone_name = b[0]
			sk.add_child(at)
			j[b[1]] = at
		_kit_wear(arms[2], h, bones and not foe and plan != "hero", plan != "hero" and not ghost and h % 3 == 0)
	# scale to the field's height: the packs' medium characters stand about 2.2 units tall
	height = 1.5 if plan == "hero" else 1.35
	n.scale = Vector3.ONE * (height / 2.2) * (1.0 if plan == "hero" else 0.95 + 0.1 * float((h >> 16) % 100) / 100.0)
	if plan == "hero":
		_hero_glow()
	_ap = AnimationPlayer.new()
	n.add_child(_ap)
	_ap.add_animation_library("", KayKit.library())
	_idle = "Skeletons_Idle" if bones and _ap.has_animation("Skeletons_Idle") else ("Idle_A" if int(_phase * 10) % 2 == 0 else "Idle_B")
	_calm = _idle
	_pace()
	_ap.play(_idle)
	_ap.seek(fmod(_phase, 1.5), true)
	if bool(u.get("boss", false)):
		_kit_crown()
	elif bool(u.get("elite", false)):
		_kit_torc()
	return true


## A10: what a KayKit body wears on its chest: a quiver on the back, arrow stubs from old fights, and in your raised
## dead a green ember where the heart was (no light of its own: a row of them would cost a light each).
func _kit_wear(back: String, h: int, ember: bool, stuck: bool) -> void:
	var chest: Node3D = j.torso
	var q := KayKit.gear(back)
	if q:
		chest.add_child(q)
		q.position = Vector3(0.12, 0.25, -0.32)
		q.rotation = Vector3(-0.15, 0.0, -0.45)
	if stuck:
		for i in 1 + (h >> 6) % 2:
			var a := KayKit.gear("Skeleton_Arrow_Broken_Half" if (h >> (7 + i)) % 2 == 0 else "Skeleton_Arrow_Half")
			if a == null:
				continue
			chest.add_child(a)
			var front := (h >> (9 + i)) % 2 == 0
			var x := 0.22 * (float((h >> (11 + i * 3)) % 100) / 50.0 - 1.0)
			a.position = Vector3(x, -0.3 + 0.14 * i, 0.16 if front else -0.2)
			a.rotation = Vector3((1.0 if front else -1.0) * (PI / 2.0 - 0.35), 0.3 * x, 0.25 * (float(i) - 0.5))
			a.scale = Vector3.ONE * 0.8
	if ember:
		var e := mat(Color("5fd070"), 1.1)
		e.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		e.albedo_color.a = 0.85
		mats.erase(e)   # a hit's flash lights the bones, not the ember
		ball(chest, 0.09, e, Vector3(0, -0.2, 0.02), Vector3(1.0, 1.3, 1.0), 8)


## Q1: a Quaternius monster (its own rig and animations), its colours pulled into the palette like the KayKit atlases
## and washed in the creature's colour. Flyers hover.
const Q_LOOK := {
	"Dragon": {"h": 1.25, "s": 0.3, "fly": 0.35, "idle": "Dragon_Flying", "attack": "Dragon_Attack", "attack2": "Dragon_Attack2", "hit": "Dragon_Hit", "death": "Dragon_Death"},
	"Bat": {"h": 1.0, "s": 0.3, "fly": 0.5, "idle": "Bat_Flying", "attack": "Bat_Attack", "attack2": "Bat_Attack2", "hit": "Bat_Hit", "death": "Bat_Death"},
	"Slime": {"h": 0.75, "s": 0.4, "fly": 0.0, "dim": 0.7, "idle": "Slime_Idle", "attack": "Slime_Attack", "walk": "Slime_Walk", "death": "Slime_Death"},
	# A7: Ultimate Monsters (one palette atlas, darkened; its white eyes burn like embers through Atlas_Glow)
	"Demon": {"path": "ultimate/Demon.fbx", "head": 0.7, "torso": 0.45, "h": 1.4, "s": 0.4, "fly": 0.0, "glow": true, "idle": "Idle", "attack": "Weapon", "attack2": "Punch", "hit": "HitReact", "death": "Death", "walk": "Walk"},
	"Orc": {"path": "ultimate/Orc.fbx", "head": 0.7, "torso": 0.45, "h": 1.45, "s": 0.42, "fly": 0.0, "glow": true, "idle": "Idle", "attack": "Weapon", "attack2": "Punch", "hit": "HitReact", "death": "Death", "walk": "Walk"},
	"Ghost": {"path": "ultimate/Ghost.fbx", "h": 1.35, "s": 0.4, "fly": 0.3, "glow": true, "ghost": true, "idle": "Flying_Idle", "attack": "Punch", "attack2": "Headbutt", "hit": "HitReact", "death": "Death", "walk": "Fast_Flying"},
	"Ghost_Skull": {"path": "ultimate/Ghost_Skull.fbx", "h": 1.35, "s": 0.4, "fly": 0.3, "glow": true, "ghost": true, "idle": "Flying_Idle", "attack": "Punch", "attack2": "Headbutt", "hit": "HitReact", "death": "Death", "walk": "Fast_Flying"},
	"Fly": {"path": "ultimate/Armabee.fbx", "h": 1.2, "s": 0.38, "fly": 0.45, "glow": true, "idle": "Flying_Idle", "attack": "Headbutt", "attack2": "Punch", "hit": "HitReact", "death": "Death", "walk": "Fast_Flying"},
	# A7: Ultimate Animals' wolf, and three OpenGameArt creatures (licences in audio/CREDITS.md)
	"Wolf": {"path": "animals/Wolf.fbx", "h": 1.0, "s": 0.36, "fly": 0.0, "idle": "Idle", "attack": "Attack", "hit": "Idle_HitReact_Left", "death": "Death", "walk": "Walk"},
	"Rat": {"path": "res://art/oga/rat.dae", "skin": "res://art/oga/rat_skin.tres", "h": 0.7, "s": 0.6, "fly": 0.0, "idle": "idle", "attack": "attack", "death": "death", "walk": "walk"},
	"Bug": {"path": "res://art/oga/bug.glb", "h": 0.8, "s": 1.5, "fly": 0.0, "idle": "Idle", "attack": "Attack_000", "attack2": "Attack_001", "walk": "Run"},
	"Golem": {"path": "res://art/oga/golem.gltf", "head": 0.85, "torso": 0.6, "h": 1.5, "s": 0.95, "fly": 0.0, "stone": true, "idle": "walk", "idle_rate": 0.0, "attack": "attack_light", "attack2": "heavy_hit", "hit": "hurt", "walk": "walk"},
}

static var _q_glow: Texture2D
static var _stone := {}   # a texture -> its stone-grey copy (A10)


## A10: a body's painted texture drained to stone grey, once per texture.
static func _stone_tex(t: Texture2D) -> Texture2D:
	if not _stone.has(t):
		var img := t.get_image()
		if img.is_compressed():
			img.decompress()
		img.adjust_bcs(0.8, 1.05, 0.08)
		_stone[t] = ImageTexture.create_from_image(img)
	return _stone[t]

## The path of a Quaternius (or A7 OpenGameArt) body.
static func q_path(qname: String) -> String:
	var p := str(Q_LOOK.get(qname, {}).get("path", "monsters/%s.fbx" % qname))
	return p if p.begins_with("res://") else "res://art/quaternius/" + p


func _build_q(qname: String, col: Color, foe: bool, u: Dictionary) -> bool:
	var path := q_path(qname)
	if not Q_LOOK.has(qname) or not ResourceLoader.exists(path):
		return false
	var ps: PackedScene = load(path)
	var n: Node3D = ps.instantiate()
	var look: Dictionary = Q_LOOK[qname]
	_kit = n
	var ember := Color("ff4a2a") if foe else Color("9dff8a")
	if look.get("glow", false) and _q_glow == null:
		_q_glow = load("res://art/quaternius/ultimate/Atlas_Glow.png")
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		if look.has("skin"):   # the .dae import drops the rat's skin, so its bones moved nothing and it slid about stiff
			mi.skin = load(look.skin)
			mi.skeleton = NodePath("..")
		for i in mi.mesh.get_surface_count():
			var src := mi.mesh.surface_get_material(i) as StandardMaterial3D
			var m := StandardMaterial3D.new()
			if src and src.albedo_texture:   # a textured body: its (already darkened) texture, washed in its colour
				m = src.duplicate()
				m.metallic = 0.0
				var wash := Color(0.86, 0.82, 0.76).lerp(col.lightened(0.2), 0.3)
				if not look.has("path") or str(look.path).begins_with("res://"):
					wash = wash * 0.95   # the bug's texture was not darkened on disk (the rat's was)
				if look.get("stone", false):   # A10: the stone knight's painted helmet and boots read as toys: stone grey
					m.albedo_texture = _stone_tex(src.albedo_texture)
					wash = Color(0.8, 0.77, 0.73).lerp(col.darkened(0.3), 0.2)
				elif look.has("dim"):
					wash = wash * float(look.dim)
				m.albedo_color = Color(wash.r, wash.g, wash.b, 1.0)
				if look.get("glow", false):
					m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
					m.emission_enabled = true
					m.emission_texture = _q_glow
					m.emission_operator = BaseMaterial3D.EMISSION_OP_MULTIPLY   # only where the glow map is lit
					m.emission = ember
					m.emission_energy_multiplier = 1.6
				if look.get("ghost", false):   # a ghost is pale and half there
					m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
					m.albedo_texture = null   # the pack's ghost is near black once darkened: a pale shade instead, eyes still burning
					var pale := Color(0.36, 0.38, 0.36).lerp(col, 0.25)
					m.albedo_color = Color(pale.r, pale.g, pale.b, 0.62)
					m.rim_enabled = true
					m.rim = 0.8
					m.rim_tint = 0.2
			else:
				var c := src.albedo_color if src else Color(0.6, 0.6, 0.6)
				var grey := c.get_luminance()
				c = Color(grey, grey, grey).lerp(c, 0.45) * 0.72   # the packs' recipe: less colour, darker
				var stone: bool = look.get("stone", false) and grey > 0.6   # the stone knight's bare body: dark stone, a hint of its colour
				if stone:
					c = Color(0.3, 0.28, 0.26).lerp(col.darkened(0.3), 0.25)
				elif look.get("stone", false):
					var gs := c.get_luminance()
					c = Color(gs, gs * 0.97, gs * 0.92).lerp(c, 0.12) * 0.7
				var eye := str(mi.name) == "Eyes" or (src != null and src.resource_name.begins_with("Eyes"))   # the wolf's eyes are a material
				c = c if stone else c.lerp(col, 0.35) if not eye else ember if foe else c
				if look.has("dim") and not eye:
					c = c * float(look.dim)
				m.albedo_color = Color(c.r * 1.04, c.g, c.b * 0.86)
				if eye:
					m.emission_enabled = true
					m.emission = ember
					m.emission_energy_multiplier = 2.0
			m.roughness = 0.9
			mats.append(m)
			mi.set_surface_override_material(i, m)
	add_child(n)
	# fit to the field: measure the posed body once it can be measured
	height = float(look.h)
	n.scale = Vector3.ONE * float(look.get("s", 1.0))
	n.rotation.y = float(look.get("turn", 0.0))
	_ap = n.find_child("AnimationPlayer", true, false)
	if _ap == null:
		return false
	for k in look:
		if k in ["idle", "attack", "attack2", "hit", "death", "walk"]:
			for a in _ap.get_animation_list():
				if str(a) == str(look[k]) or str(a).ends_with("|" + str(look[k])) or str(a).ends_with("/" + str(look[k])):
					_qa[k] = str(a)
	_idle = _qa.get("idle", "")
	if _idle != "" and look.has("idle_rate"):   # A7: a body with no idle stands in the first pose of its walk
		var rest := Animation.new()
		var walk := _ap.get_animation(_idle)
		rest.length = 1.0
		for t in walk.get_track_count():
			if walk.track_get_key_count(t) == 0:
				continue
			var nt := rest.add_track(walk.track_get_type(t))
			rest.track_set_path(nt, walk.track_get_path(t))
			rest.track_insert_key(nt, 0.0, walk.track_get_key_value(t, 0))
		var lib := AnimationLibrary.new()
		lib.add_animation("still", rest)
		_ap.add_animation_library("a7", lib)
		_idle = "a7/still"
	_calm = _idle
	_pace()
	if _idle != "":
		_ap.get_animation(_idle).loop_mode = Animation.LOOP_LINEAR
		_ap.play(_idle)
		_ap.seek(fmod(_phase, 1.0), true)
	_float = float(look.fly)
	var head := Node3D.new()
	head.position = Vector3(0, height * float(look.get("head", 0.5)), 0)
	head.scale = Vector3.ONE * 0.4
	add_child(head)
	j["head"] = head
	var torso := Node3D.new()
	torso.position = Vector3(0, height * float(look.get("torso", 0.2)), 0)
	torso.scale = Vector3.ONE * 0.4
	add_child(torso)
	j["torso"] = torso
	if bool(u.get("boss", false)):
		_kit_crown()
	elif bool(u.get("elite", false)):
		_kit_torc()
	return true


# ---------------------------------------------------------------- R110: the animation pass
## When each KayKit blow lands, as a share of its clip (read off the weapon hand's path with dev/animprobe.gd).
## A clip not listed lands at 45%.
const LAND := {
	"Melee_1H_Attack_Chop": 0.57, "Melee_1H_Attack_Slice_Diagonal": 0.45, "Melee_1H_Attack_Slice_Horizontal": 0.3,
	"Melee_1H_Attack_Stab": 0.27, "Melee_2H_Attack_Chop": 0.47, "Melee_2H_Attack_Slice": 0.5, "Melee_2H_Attack_Stab": 0.27,
	"Melee_Dualwield_Attack_Chop": 0.46, "Melee_Dualwield_Attack_Slice": 0.48, "Melee_Dualwield_Attack_Stab": 0.27,
	"Melee_Block_Attack": 0.3, "Ranged_Magic_Shoot": 0.25, "Ranged_1H_Shoot": 0.3, "Ranged_Bow_Release": 0.12,
	"Ranged_Magic_Raise": 0.3, "Hit_A": 0.1, "Hit_B": 0.1, "Melee_Block_Hit": 0.1,
}
## How fast each walk's feet pass over the ground at the rig's own size (units a second, same probe): a body walking
## at another speed plays it faster or slower, so its feet do not slide.
const STEP := {"Walking_A": 0.64, "Skeletons_Walking": 0.61, "Running_A": 2.6}


## The blows, the stance and the flinch a KayKit body gets from what it holds: a two-hander's chop and sweep, two
## blades crossing, a shield-bearer's cut and bash (and in a fight a raised shield that takes the blow), a bow drawn
## and loosed, a crossbow levelled, a caster's staff thrust.
func _kit_moves(arms: Array) -> void:
	var r: String = arms[0]
	var l: String = arms[1]
	if plan == "hero":
		_moves = ["Melee_1H_Attack_Chop", "Melee_1H_Attack_Slice_Diagonal"]   # the staff brought down
	elif _role in ["hexer", "mender"]:
		_moves = ["Ranged_Magic_Shoot"]
	elif r.begins_with("bow"):
		_moves = ["Ranged_Bow_Release"]
		_ranged = true
		_ready = "Ranged_Bow_Idle"
	elif r.to_lower().contains("crossbow"):
		_moves = ["Ranged_1H_Shoot"]
		_ranged = true
	elif r.contains("2handed"):
		_moves = ["Melee_2H_Attack_Chop", "Melee_2H_Attack_Slice"] + (["Melee_2H_Attack_Stab"] if r.begins_with("sword") else [])
		_ready = "Melee_2H_Idle"
	elif l != "" and not l.to_lower().contains("shield") and not l.begins_with("spellbook"):
		_moves = ["Melee_Dualwield_Attack_Chop", "Melee_Dualwield_Attack_Slice", "Melee_Dualwield_Attack_Stab"]
	elif l.to_lower().contains("shield"):
		_moves = ["Melee_1H_Attack_Chop", "Melee_1H_Attack_Slice_Diagonal", "Melee_Block_Attack"]
		if _role == "vanguard":
			_ready = "Melee_Blocking"
			_hits = ["Melee_Block_Hit"]
	elif r == "dagger":
		_moves = ["Melee_1H_Attack_Stab", "Melee_1H_Attack_Slice_Diagonal"]
	else:
		_moves = ["Melee_1H_Attack_Chop", "Melee_1H_Attack_Slice_Diagonal", "Melee_1H_Attack_Slice_Horizontal"]


## Each body idles at its own pace; every change of clip cross-fades.
func _pace() -> void:
	_rate = 0.9 + 0.2 * fmod(_phase, 1.0)
	_ap.playback_default_blend_time = 0.15
	_ap.speed_scale = _rate


## Whether a pack's clips move it (true) or its joints are turned in code (false).
func animated() -> bool:
	return _ap != null


## Whether it shoots from where it stands (a bow or a crossbow) rather than stepping in.
func is_ranged() -> bool:
	return _ranged


## In a fight or out of it: in one a fighter holds its stance (shield up, blade held, bow low), out of it it idles.
func set_ready(on: bool) -> void:
	if _ap == null or _calm == "":
		return
	var want := _ready if on and _ready != "" and _ap.has_animation(_ready) else _calm
	if want == _idle:
		return
	_idle = want
	if _act == "" and not _stride and not _scattered:
		_ap.play(_idle, 0.3)


## Plays a one-off move so that it lands land_in seconds from now: the wind-up is played faster (up to `cap`) or
## partly skipped, the rest plays at its own pace and it cross-fades back to the idle before the clip's end.
## land_in 0: from the start (a flinch, a fall's getting up).
func _act_play(a: String, land_in: float, cap := 2.4, blend := 0.07) -> void:
	if a == "" or not _ap.has_animation(a):
		return
	var length := _ap.get_animation(a).length
	var land := length * float(LAND.get(a, 0.45))
	var rate := clampf(land / land_in, 1.0, cap) if land_in > 0.0 else 1.4
	_ap.play(a, blend)
	if land_in > 0.0:
		_ap.seek(maxf(0.0, land - land_in * rate), true)
	_ap.speed_scale = rate
	_act = a
	_act_land = land if land_in > 0.0 else 0.0
	_act_rate = 1.25


## Each frame: a one-off move slows to its own pace once it lands and fades back into the idle before it ends.
func _drive() -> void:
	if _act == "":
		return
	var cur := str(_ap.current_animation)
	if cur != _act:
		_act = ""
		if cur == "" and not _scattered:
			_settle()
		return
	var pos := _ap.current_animation_position
	if pos >= _act_land and _ap.speed_scale != _act_rate:
		_ap.speed_scale = _act_rate
	if pos >= _ap.current_animation_length - 0.2 * _act_rate:
		_settle()


func _settle() -> void:
	_act = ""
	if _stride and _walk != "":
		_ap.play(_walk, 0.25)
		_ap.speed_scale = _walk_rate
	else:
		_ap.play(_idle, 0.25)
		_ap.speed_scale = _rate


func _attack_anim() -> String:
	_swings += 1
	if _qa.has("attack"):
		return _qa.attack if _qa.has("attack2") == false or (_swings + int(_phase * 10)) % 3 != 0 else _qa.attack2
	if not _moves.is_empty():
		return _moves[(_swings + int(_phase * 10)) % _moves.size()]
	match _role:
		"vanguard": return "Melee_1H_Attack_Chop"
		"reaper": return "Melee_Dualwield_Attack_Slice"
		"hexer", "mender": return "Ranged_Magic_Shoot"
	return "Melee_1H_Attack_Slice_Diagonal"


## A pack body that fell gets up where it lies (a skeleton pulls its bones back together); false if it cannot (a
## monster with a rig of its own: the figure builds it anew).
func get_up() -> bool:
	if _ap == null or not _qa.is_empty() or not _scattered:
		return false
	var a := "Skeletons_Death_Resurrect" if _kit.has_meta("bones") else "Skeletons_Awaken_Floor"
	if not _ap.has_animation(a):
		return false
	_scattered = false
	_ap.play(a, 0.2)
	_ap.speed_scale = 1.7
	_act = a
	_act_land = 0.0
	_act_rate = 1.7
	return true


## A body that comes into the field climbs up out of the ground; false if it has no such clip (the figure lifts it).
func spawn() -> bool:
	if _ap == null or not _qa.is_empty():
		return false
	var bones := _kit.has_meta("bones")
	var a := "Skeletons_Spawn_Ground" if bones else "Spawn_Ground"
	if not _ap.has_animation(a):
		return false
	var rate := 2.0 if bones else 1.1
	_ap.play(a, 0.0)
	_ap.seek(0.0, true)
	_ap.speed_scale = rate
	_act = a
	_act_land = 0.0
	_act_rate = rate
	return true


## A5: keeps a long spell going (the title's necromancer over the fire).
func cast_loop() -> void:
	if _ap and _ap.has_animation("Ranged_Magic_Spellcasting"):
		_idle = "Ranged_Magic_Spellcasting"   # looped by KayKit.library()
		_ap.play(_idle)


## A blow landed on it: it flinches.
## R110: a blow does not stop a swing already coming down; a shield-bearer in its stance takes it on the shield.
func hit() -> void:
	if _ap == null or _scattered or _stride:
		return
	if _act != "" and not (_act in _hits) and _act != str(_qa.get("hit", "")):
		return
	var pool: Array = ["Hit_A", "Hit_B"] if _hits[0] == "Melee_Block_Hit" and _idle != "Melee_Blocking" else _hits
	var a: String = _qa.get("hit", "") if not _qa.is_empty() else pool[(_swings + int(_t * 7.0)) % pool.size()]
	_act_play(a, 0.0, 2.4, 0.04)


## Lies still (a body on the floor): no breathing.
func still() -> void:
	if _ap:
		_act = ""
		_ap.play(_idle, 0.0)
		_ap.seek(0.0, true)
		_ap.pause()


func can_lie() -> bool:   # a pack body with a death of its own
	return _ap != null and _qa.has("death") and _ap.has_animation(_qa.death)


## A pack body lying dead: the last moment of its own death, held. An animation moves no bone before the body is in the tree.
func laid() -> void:
	if not is_inside_tree():
		await tree_entered
	await get_tree().process_frame
	if not is_inside_tree():
		return
	_act = ""
	_float = 0.0
	position.y = 0.0
	_ap.play(_qa.death, 0.0)
	_ap.seek(_ap.get_animation(_qa.death).length - 0.01, true)
	_ap.pause()


## The necromancer's staff burns with the weapon's tier colour (R92) and lights the hand that holds it.
func _hero_glow() -> void:
	var wt := int(_gear.get("weapon", {}).get("t", 0)) if _gear.get("weapon") is Dictionary else -1
	var flame: Color = Color("7dff9a") if wt <= 0 else TIER_COL[clampi(wt, 0, 5)]
	var sk: Skeleton3D = _kit.find_child("Skeleton3D", true, false)
	if sk == null:
		return
	var at := BoneAttachment3D.new()
	at.bone_name = "handslot.r"
	sk.add_child(at)
	var holder := Node3D.new()   # undo the body's scale so the flame keeps the code-built sizes
	holder.scale = Vector3.ONE / _kit.scale.x if _kit.scale.x > 0 else Vector3.ONE
	at.add_child(holder)
	holder.position = Vector3(0, 1.0, 0)
	ball(holder, 0.06 + 0.01 * maxi(wt, 0), mat(flame, 4.5), Vector3.ZERO)
	var glow := OmniLight3D.new()
	glow.light_color = flame
	glow.light_energy = 0.9
	glow.omni_range = 2.2
	holder.add_child(glow)


func _kit_holder(at: Node3D, y: float, s: float) -> Node3D:
	var h := Node3D.new()
	at.add_child(h)
	h.position = Vector3(0, y, 0)
	h.scale = Vector3.ONE * s
	return h


## A boss's crown and an elite's torc, sized for the packs' big heads.
func _kit_crown() -> void:
	var g := mat(GOLD.darkened(0.25), 0.3, 0.9, 0.35)
	var h := _kit_holder(j.head, 1.0, 2.3)
	cyl(h, 0.12, 0.11, 0.05, g, Vector3.ZERO, Vector3.ZERO, 10)
	for i in 6:
		var a := TAU * i / 6.0
		cyl(h, 0.0, 0.025, 0.09, g, Vector3(sin(a) * 0.11, 0.07, cos(a) * 0.11), Vector3.ZERO, 4)


func _kit_torc() -> void:
	var band := TorusMesh.new()
	band.inner_radius = 0.12
	band.outer_radius = 0.15
	band.rings = 12
	band.ring_segments = 5
	_mi(_kit_holder(j.torso, 0.3, 2.2), band, mat(GOLD.darkened(0.3), 0.2, 0.9, 0.35), Vector3.ZERO)


## R112: a small move out of a fight by its clip's name (a hand put to something, a book opened); a body whose clips
## are not the shared rig's lifts its arms instead.
func gesture(clip: String) -> void:
	if _ap and _qa.is_empty():
		if _act == "" and not _stride:
			_act_play(clip, 0.0, 1.0, 0.25)
			_act_rate = 1.0
			_ap.speed_scale = 1.0
	elif not _scattered:
		raise_arms()
