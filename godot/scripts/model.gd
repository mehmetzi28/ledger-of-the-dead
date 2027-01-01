extends Node3D
## A fighter's body: one of our own (godot/art/own, built by dev/blender/bodies.py and creatures.py), painted in its
## creature's colour, its eyes lit, its role's weapons in its hands, moving by its rig's clips. Those that walk like men
## share one rig and its library of clips (kaykit.gd); hounds, rats, insects, winged things and the Hunger have a small
## rig and clips of their own (CREATURES).
##
## Faces +Z. Built about 1.35 units tall (the hero 1.5); bosses and elites are scaled by the figure.

var mats: Array[StandardMaterial3D] = []
var plan := "robed"
var height := 1.35
var over := 0.0          # how far a boss's crown, mitre or antlers stand above that: its bar goes over them
var j := {}            # joint name -> Node3D
var _t := 0.0
var _phase := 0.0
var _float := 0.0      # spirits hover this high
var ground := 0.0      # the floor under it, where a place has steps (night_place.gd)
var _scattered := false
var _fell := ""         # how it lies: the clip it fell in
var _stride := false   # R94: walking the valley roads
var _hung: Node3D      # a lantern in the hand: it hangs straight down whatever the hand does
var _gear := {}        # R92: the hero's worn pieces: slot -> {t: tier, name}
const TIER_COL := [Color("b4ab9d"), Color("7fd35a"), Color("5fa8f0"), Color("b684ec"), Color("f2902e"), Color("f6e8b4")]

static var _grit: NoiseTexture2D
const KayKit = preload("res://scripts/kaykit.gd")
var _ap: AnimationPlayer      # its animations
var _kit: Node3D
var _idle := "idle"
var _role := ""
var _qa := {}   # the clips of a creature with a rig of its own, by use: idle, attack, attack2, hit, death, walk
# R110 the animation pass: what a body plays, and the one-off move playing now
var _calm := ""        # its idle out of a fight (the yard, the valley, the town)
var _ready := ""       # its stance in a fight ("" = the same idle): a shield up, a two-hander held, a bow low
var _moves: Array = [] # its blows, by the weapons in its hands, taken in turn
var _hits: Array = ["hit", "hit_low"]   # how it flinches
var _ranged := false   # it shoots (a bow or a crossbow) instead of stepping in
var _swings := 0
var _act := ""         # the one-off move playing ("" while idling or walking)
var _act_land := 0.0   # when in that clip the blow lands (seconds of the clip)
var _act_rate := 1.0   # how fast the rest of it plays once it has landed
var _rate := 1.0       # its own idle pace, so a row of them do not breathe as one
var _walk := ""
var _walk_rate := 1.0
static var pace := 1.0   # R116: how fast a fight in which every fighter has its turn is played; 1 everywhere else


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
	_gear = u.get("gear", {}) if u.get("gear") is Dictionary else {}
	_role = role
	var body := KayKit.body_of(plan, role, foe, kind, str(u.get("key", "")))
	if CREATURES.has(body):
		_build_creature(body, col, foe, u)
	else:
		_build_kit(body, role, col, foe, u)


func _process(dt: float) -> void:
	if _scattered or _ap == null:
		return
	_t += dt
	position.y = ground + _float + (0.06 * sin(_t * 1.3 + _phase) if _float > 0 else 0.0)
	if _hung:
		_hung.global_rotation = Vector3(0, global_rotation.y, 0)
	_drive()


## A blow, landing when the figure's step in arrives (45% of t).
func swing(t := 0.28) -> void:
	if _ap:
		_act_play(_attack_anim(), t * 0.45)


## R116: the body of a role move, landing land_in seconds from now: a vanguard's roar with its arms wide, a thrust taken
## slowly, a reaper's heaviest cut, both arms to the sky for a ward, both brought down for a curse.
func special(mv: String, land_in: float) -> void:
	if _ap == null:
		return
	var a := ""
	if not _qa.is_empty():
		a = _qa.attack if mv == "focus" else _qa.attack2
	else:
		match mv:
			"taunt": a = "taunt"
			"shield": a = "cast_up"
			"curse": a = "slam"
			"execute": a = _moves[0]
			"focus": a = _moves[0] if _ranged else ("stab_two" if "chop_two" in _moves else ("stab_dual" if "chop_dual" in _moves else "stab"))
	_act_play(a, land_in)


## A spell. big: a long call (a boss rearing up), not a quick cast that lets go as the spell leaves.
func raise_arms(big := false) -> void:
	if _ap:
		var a: String = _qa.get("attack2", "") if not _qa.is_empty() else ("cast_up" if big else "cast")
		_act_play(a, 0.3 if big else 0.1)


## The dead fall: the body plays its death and stays down; get_up() or the figure's rise brings it back.
func collapse() -> bool:
	if _ap == null:
		return false
	_scattered = true
	_act = ""
	var d := _fall_of()
	_fell = d
	if _float > 0.0:
		_float = 0.0
		create_tween().tween_property(self, "position:y", ground, 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_ap.speed_scale = 1.15 if d == "fall_front" else 1.0
	_ap.play(d, 0.1)
	return true


func _fall_of() -> String:
	return _qa.death if _qa.has("death") else ("fall_bones" if _kit.has_meta("bones") else ("fall_back" if _backwards() else "fall_front"))


## Whether it is one of the skeletons (the others keep the shape they had alive).
func boned() -> bool:
	return _kit != null and _kit.has_meta("bones")


## Lies there at once, as its own fall leaves it, or as the fall named does (in the tree: no clip moves a bone before).
func lie(fall := "") -> void:
	_scattered = true
	_act = ""
	_fell = fall if _ap.has_animation(fall) else _fall_of()   # (a rig of its own knows only its own death)
	position.y = ground
	_ap.play(_fell, 0.0)
	_ap.seek(_ap.get_animation(_fell).length - 0.01, true)
	_ap.pause()


## On its way up it falls back again, and stays down.
func drop() -> void:
	_scattered = true
	_act = ""
	_ap.speed_scale *= -1.7


## On its feet at once, whatever it was doing.
func on_feet() -> void:
	_scattered = false
	_act = ""
	_stride = false
	_ap.play(_idle, 0.0)
	_ap.speed_scale = _rate


## Which way this one falls: on its back, or to its knees and on its face.
func _backwards() -> bool:
	return int(_phase * 10) % 2 == 0


## R94: start or stop walking; stopping puts the legs back where they rest. speed: how fast the body moves over the
## ground (world units a second); R110: a body's steps then keep pace with it (a run when a walk cannot).
func stride(on: bool, speed := 0.0) -> void:
	_stride = on
	if _ap:
		_act = ""
		var w: String = _qa.get("walk", "walk_staff" if _calm == "idle_staff" else ("walk_bones" if _kit.has_meta("bones") else "walk"))
		_walk_rate = 1.0
		if speed > 0.0 and _qa.is_empty() and _kit.is_inside_tree():
			var size := _kit.global_basis.get_scale().x
			var r := speed / maxf(float(STEP.get(w, 0.64)) * size, 0.01)
			if r > 2.2:
				w = "run"
				r = speed / maxf(float(STEP[w]) * size, 0.01)
			_walk_rate = clampf(r, 0.5, 2.6)
		_walk = w
		if on:
			_ap.play(w, 0.2)
			_ap.speed_scale = _walk_rate
		else:
			_ap.play(_idle, 0.25)
			_ap.speed_scale = _rate


func scattered() -> bool:
	return _scattered


# ---------------------------------------------------------------- our bodies on the shared rig
const PAINT := 2.3   # our paint carries its own shade, and the game's nights eat what is left
const SIZE := {"troll": 1.12, "golem": 1.12, "devil": 1.06, "skeleton_mender": 0.95, "skeleton_hexer": 1.05}
## How your dead show their age, by stage (plain, Greater, Elder, Ancient, Eternal): how much of the grave's dirt is off
## the bones, the ember in the ribs, the sign they wear.
const CLEAN := [0.0, 0.0, 0.375, 0.375, 0.75]   # never all of it: bare pale bone looks like plaster
const EMBER := [0.065, 0.08, 0.08, 0.105, 0.13]
const SIGN := [1.0, 1.0, 1.1, 1.1, 1.2]
const GEAR := 0.8   # weapons were drawn for shorter, broader bodies


## Dresses this rig in one of our bodies: its painted skin, glowing eyes, the role's weapons in its hands,
## scaled to the height the field expects, idling. Returns false (and builds nothing) if the files are missing.
func _build_kit(body: String, role: String, col: Color, foe: bool, u: Dictionary) -> bool:
	var who := KayKit.who(str(u.get("kind", ""))) if foe else []
	var head := str(who[1]) if who.size() > 0 else ""   # a head of its own goes on a body built without one
	var n := KayKit.character(body + ("_" if head != "" else ""))
	if n == null:
		return false
	_kit = n
	var bones := body.begins_with("skeleton")
	if bones:
		n.set_meta("bones", true)
	var own := not KayKit.boss_of(str(u.get("kind", ""))).is_empty()   # a boss with a body of its own keeps its own colours
	var ghost := body in ["shade", "echo"]
	# the creature's own colour washes the paint a little, so two kinds of the same body still differ
	var tint := Color.WHITE.lerp(col, 0.1 if own else 0.35) if col != Color() else Color.WHITE
	if ghost:
		tint = Color(0.75, 0.85, 0.9, 0.55)
	elif plan == "hero":
		tint = Color.WHITE
	var h := absi(str(u.get("key", "")).hash())   # A10: per-fighter looks from its key, never the rules' dice
	var mine := bones and not foe
	var stage := clampi(int(u.get("stage", 0)), 0, 4)
	if plan != "hero" and not ghost:
		if mine:
			tint = tint * Color(0.7, 0.68, 0.58).lerp(Color(0.92, 0.9, 0.83), CLEAN[stage])   # your dead come up grimy, earth in the bones
		elif bool(u.get("elite", false)) and not own:
			tint = tint * Color(0.74, 0.66, 0.64)   # an elite is darker, a little blood in it
	if head != "":   # the undyed cloth of a shared body takes its kind's colour whole
		tint = Color(tint.r, tint.g, tint.b).lerp(_dye(col), 0.75) * (0.8 if bool(u.get("elite", false)) else 0.95)
		tint.a = 0.7 if ghost else 1.0
	var skin := _skin(tint, h if plan != "hero" else 0)
	if ghost:
		skin.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		skin.emission_enabled = true
		skin.emission = Color(0.45, 0.6, 0.7)
		skin.emission_energy_multiplier = 0.35
	_dress(n, skin, foe)
	add_child(n)
	var sk: Skeleton3D = n.find_child("Skeleton3D", true, false)
	var sign_: String = KayKit.SIGNS.get(str(u.get("kind", "")).to_lower(), "") if mine else ""
	var arms := KayKit.arms_of(body, "hero" if plan == "hero" else role, str(u.get("key", "")))
	if plan == "hero" and _gear.has("staff"):
		arms[0] = "staff_" + str(_gear.staff)
	_kit_moves(arms)
	for side in 2:
		var g := KayKit.gear(arms[side])
		if g == null or sk == null:
			continue
		var left := side == 1 or str(arms[side]).begins_with("bow")   # R110: a bow is held in the left hand, drawn with the right
		_on_bone(sk, "handslot.l" if left else "handslot.r").add_child(g)
		for mi in g.find_children("*", "MeshInstance3D", true, false):
			mi.layers = 3
		g.basis = KayKit.grip(arms[side]) * Basis.from_scale(Vector3.ONE * GEAR)
		if arms[side] == "hand_lantern":   # it burns with the grave's own light, and lights nothing
			_hung = g
			for mi in g.find_children("*", "MeshInstance3D", true, false):
				mi.set_surface_override_material(1, _eye(foe))
	if sk:
		j["head"] = _on_bone(sk, "head")
		j["torso"] = _on_bone(sk, "chest")
		if head != "":   # its own paint, only a breath of the body's colour in it
			var paint := _skin(Color.WHITE.lerp(tint, 0.25), h) if not ghost else skin
			_kit_piece(j.head, "head_" + head, paint, foe)
			if str(who[2]) != "":
				_kit_piece(j.torso, "chest_" + str(who[2]), paint, foe)
		if sign_ != "":   # brighter than the bones it hangs on
			_kit_piece(j.torso, "chest_" + sign_, _skin(Color.WHITE.lerp(_dye(col), 0.35).darkened(0.15), h), foe, SIGN[stage])
		_kit_wear(arms[2] if sign_ == "" else "", h, EMBER[stage] if mine else 0.0, plan != "hero" and not ghost and not own and h % 3 == 0)
	# scale to the field's height: our bodies stand about 2.05 units tall
	height = 1.5 if plan == "hero" else 1.35
	n.scale = Vector3.ONE * (height / 2.05) * float(SIZE.get(body, 1.0)) * (1.0 if plan == "hero" else 0.95 + 0.1 * float((h >> 16) % 100) / 100.0)
	if plan == "hero":
		_hero_glow()
	_ap = AnimationPlayer.new()
	n.add_child(_ap)
	_ap.add_animation_library("", KayKit.library())
	_idle = "idle_staff" if _ready == "guard_staff" else ("idle_bones" if bones else ("idle" if int(_phase * 10) % 2 == 0 else "idle_look"))
	_calm = _idle
	_pace()
	_ap.play(_idle)
	_ap.seek(fmod(_phase, 1.5), true)
	if own:   # known without a crown
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			if mi.skin != null:
				over = maxf(over, mi.get_aabb().end.y * n.scale.y * 0.94 - height)
	elif bool(u.get("boss", false)):
		_kit_crown()
	elif bool(u.get("elite", false)):
		_kit_torc()
	return true


## A kind's own colour at its brightest, blue and purple kept faint: they stay with Rare and Epic.
func _dye(col: Color) -> Color:
	var dye := col / maxf(maxf(col.r, col.g), maxf(col.b, 0.01))
	dye.s = minf(1.0, dye.s * (1.5 if dye.h < 0.5 or dye.h > 0.95 else 0.4))
	return dye


func _kit_piece(at: Node3D, piece: String, paint: Material, foe: bool, s := 1.0) -> void:
	var g := KayKit.prop("own/" + piece)
	if g:
		g.scale = Vector3.ONE * s
		_dress(g, paint, foe)
		at.add_child(g)


## A10: what a body wears on its chest: a quiver on the back, arrow stubs from old fights, and in your raised
## dead a green ember where the heart was (no light of its own: a row of them would cost a light each).
func _kit_wear(back: String, h: int, ember: float, stuck: bool) -> void:
	var chest: Node3D = j.torso
	var q := KayKit.gear(back)
	if q:
		chest.add_child(q)
		q.position = Vector3(0.1, 0.12, -0.24)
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
	if ember > 0.0:
		var e := mat(Color("5fd070"), 1.1)
		e.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		e.albedo_color.a = 0.85
		mats.erase(e)   # a hit's flash lights the bones, not the ember
		j["ember"] = ball(chest, ember, e, Vector3(0, -0.06, 0.0), Vector3(1.0, 1.3, 1.0), 8)


## The creatures with a rig and clips of their own. h: how tall the field takes it to be; s: its scale; crown and torc:
## where a boss's crown and an elite's torc sit on its head and chest, and how large.
const CREATURES := {
	"gate_hound": {"h": 1.0, "s": 0.74}, "cinder_wyrm": {"h": 1.25, "s": 0.76, "over": 0.45},
	"hound": {"h": 0.95, "s": 0.72, "crown": [Vector3(0, 0.14, 0.1), 0.55], "torc": [Vector3(0, 0.02, 0.36), 1.0]},
	"wolf": {"h": 1.0, "s": 0.74, "crown": [Vector3(0, 0.18, 0.1), 0.6], "torc": [Vector3(0, 0.06, 0.4), 1.0]},
	"bear": {"h": 1.3, "s": 0.76, "crown": [Vector3(0, 0.22, 0.1), 0.8], "torc": [Vector3(0, 0.06, 0.55), 1.2]},
	"crows": {"h": 1.25, "s": 0.82, "crown": [Vector3(0, 0.1, 0.08), 0.35], "torc": [Vector3(0, 0.05, 0.12), 0.5]},
	"rat": {"h": 0.6, "s": 0.78, "crown": [Vector3(0, 0.08, 0.05), 0.5], "torc": [Vector3(0, 0.02, 0.2), 0.8]},
	"beetle": {"h": 0.65, "s": 0.8, "crown": [Vector3(0, 0.1, 0.1), 0.5], "torc": [Vector3(0, 0.1, 0.2), 1.0]},
	"mite": {"h": 0.65, "s": 0.8, "crown": [Vector3(0, 0.1, 0.05), 0.45], "torc": [Vector3(0, 0.02, 0.2), 0.8]},
	"spider": {"h": 0.8, "s": 0.78, "crown": [Vector3(0, 0.14, 0.05), 0.5], "torc": [Vector3(0, 0.04, 0.22), 0.8]},
	"crawler": {"h": 0.75, "s": 0.8, "crown": [Vector3(0, 0.1, 0.1), 0.45], "torc": [Vector3(0, 0.0, 0.4), 0.75]},
	"imp": {"h": 1.25, "s": 0.66, "crown": [Vector3(0, 0.26, 0.06), 0.7], "torc": [Vector3(0, 0.26, 0.0), 0.6]},
	"gargoyle": {"h": 1.3, "s": 0.7, "crown": [Vector3(0, 0.24, 0.1), 0.6], "torc": [Vector3(0, 0.36, 0.03), 0.85]},
	"fly": {"h": 1.2, "s": 0.8, "crown": [Vector3(0, 0.18, 0.08), 0.55], "torc": [Vector3(0, 0.16, 0.2), 1.0]},
	"hunger": {"h": 0.95, "s": 0.78, "crown": [Vector3(0, 0.42, -0.1), 0.9], "torc": [Vector3(0, 0.0, 0.0), 0.01]},
}


## A creature with a rig of its own.
func _build_creature(body: String, col: Color, foe: bool, u: Dictionary) -> bool:
	var n := KayKit.character(body)
	if n == null:
		return false
	var look: Dictionary = CREATURES[body]
	_kit = n
	var h := absi(str(u.get("key", "")).hash())
	var skin := _skin(Color.WHITE.lerp(col, 0.35), h)
	_dress(n, skin, foe)
	add_child(n)
	height = float(look.h)
	over = float(look.get("over", 0.0))
	n.scale = Vector3.ONE * float(look.s) * (0.95 + 0.1 * float((h >> 16) % 100) / 100.0)
	_ap = n.find_child("AnimationPlayer", true, false)
	for k in ["idle", "attack", "attack2", "hit", "death", "walk"]:
		_qa[k] = k
	for k in ["idle", "walk"]:
		_ap.get_animation(k).loop_mode = Animation.LOOP_LINEAR
	_idle = "idle"
	_calm = _idle
	_pace()
	_ap.play(_idle)
	_ap.seek(fmod(_phase, 1.0), true)
	var sk: Skeleton3D = n.find_child("Skeleton3D", true, false)
	j["head"] = _on_bone(sk, "top" if body == "hunger" else "head")
	j["torso"] = _on_bone(sk, "chest" if sk.find_bone("chest") >= 0 else "body")
	if not look.has("crown"):
		return true   # a boss of its own needs no crown to be known
	if bool(u.get("boss", false)):
		_worn(j.head, "crown", look.crown[0], look.crown[1])
	elif bool(u.get("elite", false)):
		_worn(j.torso, "torc", look.torc[0], look.torc[1])
	return true


## A body's paint, washed in its creature's colour, each fighter a little lighter, darker, warmer or colder (by its key).
func _skin(tint: Color, h: int) -> StandardMaterial3D:
	var v := (0.9 + 0.12 * float((h >> 8) % 100) / 100.0) * PAINT
	var hue := 0.04 * (float((h >> 12) % 100) / 50.0 - 1.0)
	var skin := StandardMaterial3D.new()
	skin.vertex_color_use_as_albedo = true
	skin.albedo_color = Color(tint.r * v * (1.0 + hue), tint.g * v, tint.b * v * (1.0 - hue), tint.a)
	skin.roughness = 0.92
	mats.append(skin)
	return skin


func _eye(foe: bool) -> StandardMaterial3D:
	var eye := mat(Color("ff3a1c") if foe else Color("8be87a"), 1.3)
	eye.albedo_color = Color.BLACK   # its own light is all of it, or it washes out to yellow
	return eye


## The second paint of a body is what gives light: eyes, candles, a furnace crack.
func _dress(n: Node3D, skin: Material, foe: bool) -> void:
	var eye := _eye(foe)
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		mi.layers = 3   # 2: the fill light of the field
		for i in mi.mesh.get_surface_count():
			var own: Material = mi.mesh.surface_get_material(i)
			mi.set_surface_override_material(i, eye if i == 1 else _robe(skin) if own and own.resource_name == "own_robe" else skin)


## The necromancer's robe is dyed: black, or the colour the player chose for it.
func _robe(skin: StandardMaterial3D) -> Material:
	var c := Color(str(_gear.get("dye", "#3a343c")))
	var m: StandardMaterial3D = skin.duplicate()
	var k := 0.85 if c.v < 0.7 else 0.6   # over the undyed cloth's own grey
	m.albedo_color = Color(skin.albedo_color.r * c.r, skin.albedo_color.g * c.g, skin.albedo_color.b * c.b) * k
	mats.append(m)
	return m


func _on_bone(sk: Skeleton3D, bone: String) -> BoneAttachment3D:
	var at := BoneAttachment3D.new()
	at.bone_name = bone
	sk.add_child(at)
	return at


# ---------------------------------------------------------------- R110: the animation pass
## When each blow lands, as a share of its clip (the "in" pose of the move in dev/blender/clips.py). A clip not listed
## lands at 45%.
const LAND := {"chop": 0.54, "slash": 0.45, "sweep": 0.42, "stab": 0.42, "chop_two": 0.56, "sweep_two": 0.48, "stab_two": 0.44, "chop_dual": 0.47,
	"slash_dual": 0.38, "stab_dual": 0.4, "bash": 0.38, "punch": 0.4, "slam": 0.5, "kick": 0.4, "shoot_bow": 0.54, "shoot_crossbow": 0.45,
	"cast": 0.44, "cast_up": 0.38, "taunt": 0.25, "hit": 0.1, "hit_low": 0.1, "hit_shield": 0.1}
## How fast each walk's feet pass over the ground at the rig's own size (units a second: twice the step over the time a
## foot is down): a body walking at another speed plays it faster or slower, so its feet do not slide.
const STEP := {"walk": 1.13, "walk_staff": 1.08, "walk_bones": 0.68, "run": 3.9}


## The blows, the stance and the flinch a two-legged body gets from what it holds: a two-hander's chop and sweep, two
## blades crossing, a shield-bearer's cut and bash (and in a fight a raised shield that takes the blow), a bow drawn
## and loosed, a crossbow levelled, a caster's staff thrust.
func _kit_moves(arms: Array) -> void:
	var r: String = arms[0]
	var l: String = arms[1]
	_ready = "guard"
	if plan == "hero":
		_moves = ["chop", "slash"]   # the staff brought down
		_ready = "guard_staff"
	elif r == "" and not _role in ["hexer", "mender"]:   # fists of stone, blades of glass
		_moves = ["punch", "slam", "kick"]
		_ready = "guard_fists"
	elif _role in ["hexer", "mender"]:
		_moves = ["cast"]
		_ready = "guard_staff"
	elif r.begins_with("bow"):
		_moves = ["shoot_bow"]
		_ranged = true
		_ready = "guard_bow"
	elif r.to_lower().contains("crossbow"):
		_moves = ["shoot_crossbow"]
		_ranged = true
		_ready = "guard_crossbow"
	elif r.contains("2handed") or r in KayKit.TWO_HANDED:
		_moves = ["chop_two", "sweep_two"] + (["stab_two"] if r.contains("sword") else [])
		_ready = "guard_two"
	elif l != "" and not l.to_lower().contains("shield") and not l.begins_with("spellbook"):
		_moves = ["chop_dual", "slash_dual", "stab_dual"]
		_ready = "guard_dual"
	elif l.to_lower().contains("shield"):
		_moves = ["chop", "slash", "bash"]
		if _role == "vanguard":
			_ready = "guard_shield"
			_hits = ["hit_shield"]
	elif r == "dagger":
		_moves = ["stab", "slash"]
	else:
		_moves = ["chop", "slash", "sweep"]


## Each body idles at its own pace; every change of clip cross-fades.
func _pace() -> void:
	_rate = 0.9 + 0.2 * fmod(_phase, 1.0)
	_ap.playback_default_blend_time = 0.15
	_ap.speed_scale = _rate


## Whether clips move it.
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
	var rate := clampf(land / land_in, 1.0, cap * pace) if land_in > 0.0 else 1.4 * pace
	_ap.play(a, blend)
	if land_in > 0.0:
		_ap.seek(maxf(0.0, land - land_in * rate), true)
	_ap.speed_scale = rate
	_act = a
	_act_land = land if land_in > 0.0 else 0.0
	_act_rate = 1.25 * pace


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
	if pos >= _ap.current_animation_length - 0.2 * _act_rate and _ap.get_playing_speed() > 0.0:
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
		"vanguard": return "chop"
		"reaper": return "slash_dual"
		"hexer", "mender": return "cast"
	return "slash"


## A body that fell gets up where it lies (a skeleton pulls its bones back together); false if it cannot (a
## monster with a rig of its own: the figure builds it anew). secs: in just that long, and then such a monster can too, its
## death played backwards.
func get_up(secs := 0.0) -> bool:
	if _ap == null or not _scattered or (not _qa.is_empty() and secs <= 0.0):
		return false
	if not _qa.is_empty():
		_scattered = false
		_act = _fell
		_act_land = INF
		_ap.play(_fell, 0.0, -1.0, true)
		_ap.speed_scale = _ap.get_animation(_fell).length / secs
		return true
	var a: String = {"fall_bones": "rise_bones", "fall_back": "get_up", "fall_front": "push_up"}[_fell]
	var length := _ap.get_animation(a).length
	var rate := length * 0.77 / secs if secs > 0.0 else (1.4 if a == "rise_bones" else 1.35)   # (it lies still for the first 8% and stands from 85% on)
	_scattered = false
	_ap.play(a, 0.2 if secs <= 0.0 else 0.08)
	if secs > 0.0:
		_ap.seek(length * 0.08, true)
	_ap.speed_scale = rate
	_act = a
	_act_land = 0.0
	_act_rate = rate
	return true


## Turns bones over whatever clip plays. how.call(skeleton) does it; its influence is how much of that is seen.
class Bend extends SkeletonModifier3D:
	var how: Callable

	func _process_modification_with_delta(_dt: float) -> void:
		how.call(get_skeleton())

	static func turn(sk: Skeleton3D, bone: int, by: Quaternion) -> void:
		var g := sk.get_bone_global_pose(bone)
		sk.set_bone_global_pose(bone, Transform3D(Basis(by) * g.basis, g.origin))


var _gaze: Bend

## Chest and head turn after something for a while, as far as a neck goes; null: eyes front at once.
func gaze(at: Node3D, t := 0.0) -> void:
	if is_instance_valid(_gaze):
		_gaze.queue_free()
		_gaze.active = false
	var sk: Skeleton3D = _kit.find_child("Skeleton3D", true, false) if at and _kit else null
	if sk == null:
		return
	_gaze = Bend.new()
	_gaze.influence = 0.0
	_gaze.how = func(s: Skeleton3D) -> void:
		if not is_instance_valid(at):
			return
		for part in [["chest", 0.7, 0.8], ["head", 1.0, 1.1]]:   # bone, how much of the way, and at most (radians)
			var b: int = s.find_bone(part[0])
			if b < 0:
				continue
			var g := s.get_bone_global_pose(b)
			var now: Vector3 = g.basis * (s.get_bone_global_rest(b).basis.inverse() * Vector3.BACK)
			var to: Vector3 = s.to_local(at.global_position) - g.origin
			if part[0] == "chest":   # it turns, it does not bow
				now.y = 0.0
				to.y = 0.0
			if now.length() < 0.05 or to.length() < 0.05:
				continue
			var q := Quaternion(now.normalized(), to.normalized())
			Bend.turn(s, b, Quaternion.IDENTITY.slerp(q, minf(part[1], part[2] / maxf(q.get_angle(), 0.01))))
	sk.add_child(_gaze)
	var tw := _gaze.create_tween()
	tw.tween_property(_gaze, "influence", 1.0, 0.35).set_trans(Tween.TRANS_SINE)
	tw.tween_interval(t)
	tw.tween_property(_gaze, "influence", 0.0, 0.5).set_trans(Tween.TRANS_SINE)
	tw.tween_callback(_gaze.queue_free)


## A body that comes into the field climbs up out of the ground; false if it has no such clip (the figure lifts it).
func spawn() -> bool:
	if _ap == null or not _qa.is_empty():
		return false
	var bones := _kit.has_meta("bones")
	var a := "climb_out_bones" if bones else "climb_out"
	if not _ap.has_animation(a):
		return false
	var rate := 1.6 if bones else 1.35
	_ap.play(a, 0.0)
	_ap.seek(0.0, true)
	_ap.speed_scale = rate
	_act = a
	_act_land = 0.0
	_act_rate = rate
	return true


## A5: keeps a long spell going (the title's necromancer over the fire).
func cast_loop() -> void:
	if _ap and _ap.has_animation("chant"):
		_idle = "chant"   # looped by KayKit.library()
		_ap.play(_idle)


## A blow landed on it: it flinches.
## R110: a blow does not stop a swing already coming down; a shield-bearer in its stance takes it on the shield.
func hit() -> void:
	if _ap == null or _scattered or _stride:
		return
	if _act != "" and not (_act in _hits) and _act != str(_qa.get("hit", "")):
		return
	var pool: Array = ["hit", "hit_low"] if _hits[0] == "hit_shield" and _idle != "guard_shield" else _hits
	var a: String = _qa.get("hit", "") if not _qa.is_empty() else pool[(_swings + int(_t * 7.0)) % pool.size()]
	_act_play(a, 0.0, 2.4, 0.04)


## Lies still (a body on the floor): no breathing.
func still() -> void:
	if _ap:
		_act = ""
		_ap.play(_idle, 0.0)
		_ap.seek(0.0, true)
		_ap.pause()


func can_lie() -> bool:   # a body with a death of its own
	return _ap != null and _qa.has("death") and _ap.has_animation(_qa.death)


## A body lying dead: the last moment of its own death, held. An animation moves no bone before the body is in the tree.
func laid() -> void:
	if not is_inside_tree():
		await tree_entered
	await get_tree().process_frame
	if not is_inside_tree():
		return
	_act = ""
	_float = 0.0
	position.y = ground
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
	holder.position = Vector3(0, 0.85, 0)
	ball(holder, 0.06 + 0.01 * maxi(wt, 0), mat(flame, 4.5), Vector3.ZERO)
	var glow := OmniLight3D.new()
	glow.light_color = flame
	glow.light_energy = 0.9
	glow.omni_range = 2.2
	holder.add_child(glow)


## A boss's crown and an elite's torc.
func _kit_crown() -> void:
	_worn(j.head, "crown", Vector3(0, 0.53, 0))


func _kit_torc() -> void:
	_worn(j.torso, "torc", Vector3(0, 0.24, 0.0))


func _worn(at: Node3D, piece: String, pos: Vector3, s := 1.0) -> void:
	var g := KayKit.prop("own/" + piece)
	if g == null:
		return
	at.add_child(g)
	g.position = pos
	g.scale = Vector3.ONE * s
	for mi in g.find_children("*", "MeshInstance3D", true, false):
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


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
