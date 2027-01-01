extends "res://scripts/model.gd"
## Someone of the story (docs/design/systems/15-story.md): Linnet, who held the lantern, or the ferryman you were
## (dev/blender/tale.py). They stand, sit and hold things in poses of their own; the lantern hangs from the hand by its
## own weight, whatever the arm does.

const TALL := {"linnet": 0.98}
const FLAME := Color("ffc890")

static var _poses: AnimationLibrary
var who := ""
var lamp: Node3D
var lamp_light: OmniLight3D
var _slot: Node3D


## body: "linnet", "ferryman", "rival" or one of our bodies without its head (NAME_) and the head to set on it. warm: alive.
func raise(body: String, warm := true, head := "") -> void:
	who = body
	plan = "robed"
	if body == "rival":
		body = "acolyte_"
		head = "head_rival"
	_kit = KayKit.character(body)
	height = TALL.get(who, 1.38)
	_phase = 1.3
	var tint := Color(1.16, 1.0, 0.84) if warm else Color(0.78, 0.86, 0.88)
	if who == "rival":
		tint = Color(1.0, 0.5, 0.44)
	var skin := _skin(tint, 0)
	_dress(_kit, skin, who == "rival")
	if who != "rival":   # eyes that catch the light; nothing burns in them
		for m in mats:
			if m.emission_enabled:
				m.emission = Color("d8e4e0")
				m.emission_energy_multiplier = 0.2 if warm else 0.55
	add_child(_kit)
	_kit.scale = Vector3.ONE * height / 2.05
	var sk: Skeleton3D = _kit.find_child("Skeleton3D", true, false)
	_slot = _on_bone(sk, "handslot.r")
	j["head"] = _on_bone(sk, "head")
	j["torso"] = _on_bone(sk, "chest")
	if head != "":
		_kit_piece(j.head, head, _skin(Color(1.0, 0.85, 0.8), 0) if who == "rival" else skin, who == "rival")
	_ap = AnimationPlayer.new()
	_kit.add_child(_ap)
	_ap.add_animation_library("", KayKit.library())
	_ap.add_animation_library("tale", poses())
	_idle = "tale/wait" if who == "linnet" else "idle"
	_calm = _idle
	_pace()
	_rate = 1.0
	_ap.play(_idle)


static func poses() -> AnimationLibrary:
	if _poses == null:
		var n := KayKit.character("tale_clips")
		_poses = AnimationLibrary.new()
		var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
		for a in ap.get_animation_list():
			var an := ap.get_animation(a)
			an.loop_mode = Animation.LOOP_LINEAR
			_poses.add_animation(a, an)
		n.free()
	return _poses


## Any body of the shared rig into one of these poses, and to stay in it.
static func pose(m: Node3D, clip: String, blend := 0.5) -> void:
	if m._ap == null or not m._qa.is_empty():
		return
	if not m._ap.has_animation_library("tale"):
		m._ap.add_animation_library("tale", poses())
	m._act = ""
	m._idle = "tale/" + clip
	m._ap.play(m._idle, blend)


func hold(clip: String, blend := 0.5) -> void:
	pose(self, clip, blend)


## The lantern in the right hand. lit: how bright its light is; 0 gives none.
func take_lamp(lit := 1.6, reach := 5.0) -> void:
	if lamp:
		return
	lamp = KayKit.prop("own/hand_lantern")
	lamp.scale = Vector3.ONE * 0.66
	add_child(lamp)
	lamp_light = OmniLight3D.new()
	lamp_light.light_color = FLAME
	lamp_light.light_energy = lit
	lamp_light.omni_range = reach
	lamp_light.position = Vector3(0, -0.4, 0.2)
	lamp_light.set_meta("key", true)
	lamp.add_child(lamp_light)
	_hang()


## The raised lantern goes out before the face instead of over the head (radians): seen from the side it would hide it.
func reach_out(by: float, t: float) -> void:
	var sk: Skeleton3D = _kit.find_child("Skeleton3D", true, false)
	var b := Bend.new()
	b.influence = 0.0
	b.how = func(s: Skeleton3D) -> void: Bend.turn(s, s.find_bone("upperarm.r"), Quaternion(Vector3.RIGHT, by))
	sk.add_child(b)
	b.create_tween().tween_property(b, "influence", 1.0, t)


func drop_lamp() -> void:
	if lamp:
		lamp.queue_free()
		lamp = null
		lamp_light = null


func _hang() -> void:
	if lamp and _slot.is_inside_tree():
		lamp.position = to_local(_slot.global_position)
		lamp.rotation = Vector3(0.05 * sin(_t * 1.9), 0.3, 0.07 * sin(_t * 1.4 + 0.6))


func _process(dt: float) -> void:
	super._process(dt)
	_hang()
