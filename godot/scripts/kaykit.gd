extends RefCounted
## Bodies from Kay Lousberg's KayKit packs (CC0, godot/art/kaykit, licences beside them), recoloured to the game's dark
## palette (godot/art/kaykit/tex: the packs' colour atlases with less colour, less light and a warmer cast).
##
## Your raised dead are skeletons (warrior, minion, rogue, mage by role). The living foes are the packs' people: metal is a
## knight, cloth a mage or a hooded cultist, flesh a barbarian, wood a ranger, spirit a pale hooded shade. Creatures the
## packs have no body for (stone, glass, chitin, fur, hounds, rats, beetles) keep the bodies built in code.
##
## All the characters share one rig (Rig_Medium), so one animation library (idle, attacks, casting, hits, deaths,
## walking, the skeletons' awakening) drives every one of them.

const ROOT := "res://art/kaykit/"
const KENNEY := "res://art/kenney/graveyard/"
const RIGS := ["Rig_Medium_General", "Rig_Medium_CombatMelee", "Rig_Medium_CombatRanged", "Rig_Medium_Special", "Rig_Medium_MovementBasic"]

static var _scenes := {}
static var _tex := {}
static var _lib: AnimationLibrary
static var _kn_mat: StandardMaterial3D


## Which character a creature gets, or "" to keep the body built in code.
static func body_of(plan: String, role: String, foe: bool, kind: String) -> String:
	if plan == "hero":
		return "Rogue_Hooded"
	var q := quat_of(kind) if foe else ""
	if q != "":
		return q
	if plan in ["golem", "crystal", "insect", "beast"]:
		return ""
	if not foe or plan == "skeleton":   # the dead you raise come back as bones, whatever they were
		if plan == "wraith":
			return "Rogue_Hooded"
		match role:
			"vanguard": return "Skeleton_Warrior"
			"reaper": return "Skeleton_Rogue"
			"hexer", "mender": return "Skeleton_Mage"
		return "Skeleton_Minion"
	match plan:
		"knight": return "Knight"
		"robed": return "Mage" if role in ["hexer", "mender"] else "Rogue_Hooded"
		"ghoul": return "Barbarian"
		"scarecrow": return "Ranger"
		"wraith": return "Rogue_Hooded"
	return ""


## Q1: the foes a Quaternius monster fits better than any KayKit body: the winged devil-dragon for imps and the lords
## of Hell, the bat for the gargoyle, the slime for The Hunger. "q:" bodies are built by Model._build_q.
## A7 (Dec 17): the creatures that were still built in code got real bodies too: a wolf for the hounds, a rat for the
## rats, a stinging spider-bug for the beetles, mites, crawlers and weavers, a stone knight for the golems and the
## glass sentinel, a horned demon for the lesser devils, an orc for the troll, ghosts for the wraiths and a great
## armoured fly for the Lord of Flies.
static func quat_of(kind: String) -> String:
	var k := kind.to_lower()
	if k == "imp" or k.contains("archdevil") or k == "abaddon" or k.contains("king of hell"):
		return "q:Dragon"
	if k.contains("gargoyle"):
		return "q:Bat"
	if k.contains("hunger"):
		return "q:Slime"
	if k.contains("hound"):
		return "q:Wolf"
	if "rat" in k.split(" "):
		return "q:Rat"
	if k.contains("flies"):
		return "q:Fly"
	if k.contains("beetle") or k.contains("mite") or k.contains("crawler") or k.contains("weaver"):
		return "q:Bug"
	if k in ["ash husk", "ash revenant", "mother of gates", "glass sentinel"]:
		return "q:Golem"
	if k in ["chain devil", "infernal duelist", "cinder matron"]:
		return "q:Demon"
	if k == "thorn troll":
		return "q:Orc"
	if k in ["barrow wight", "ink wraith", "whisper choir", "vestment wraith"]:
		return "q:Ghost_Skull"
	if k in ["the echo", "the hollow seraph", "the tear itself"]:
		return "q:Ghost"
	return ""


## The weapons a role carries: [right hand, left hand] (gear file names, "" for none).
static func arms_of(body: String, role: String) -> Array:
	var bones := body.begins_with("Skeleton")
	match role:
		"hero": return ["Skeleton_Staff", ""]
		"vanguard": return ["Skeleton_Axe" if bones else "sword_1handed", "Skeleton_Shield_Large_A" if bones else "shield_badge"]
		"striker": return ["Skeleton_Blade" if bones else "axe_1handed", ""]
		"reaper": return ["Skeleton_Axe" if bones else "axe_2handed", "Skeleton_Blade" if bones else "dagger"]
		"hexer": return ["Skeleton_Staff" if bones else "staff", ""]
		"mender": return ["wand", "spellbook_open"]
	return ["Skeleton_Blade" if bones else "sword_1handed", ""]


static func _scene(path: String) -> PackedScene:
	if not _scenes.has(path):
		_scenes[path] = load(path) if ResourceLoader.exists(path) else null
	return _scenes[path]


static func texture(body: String) -> Texture2D:
	var t := "skeleton" if body.begins_with("Skeleton") else body.split("_")[0].to_lower()
	if body == "Rogue_Hooded":
		t = "shade"   # the hooded figures (the necromancer, cultists, shades) wear grey, not the pack's green
	if not _tex.has(t):
		_tex[t] = load(ROOT + "tex/" + t + "_texture.png")
	return _tex[t]


## Every animation of the shared rig in one library, made once.
static func library() -> AnimationLibrary:
	if _lib == null:
		_lib = AnimationLibrary.new()
		for r in RIGS:
			var ps := _scene(ROOT + "anims/" + r + ".glb")
			if ps == null:
				continue
			var n := ps.instantiate()
			var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
			if ap:
				for lib_name in ap.get_animation_library_list():
					var l := ap.get_animation_library(lib_name)
					for a in l.get_animation_list():
						if not _lib.has_animation(a):
							_lib.add_animation(a, l.get_animation(a))
			n.free()
		for a in ["Idle_A", "Idle_B", "Skeletons_Idle", "Walking_A", "Skeletons_Walking", "Ranged_Magic_Spellcasting"]:
			if _lib.has_animation(a):
				_lib.get_animation(a).loop_mode = Animation.LOOP_LINEAR
	return _lib


## A character scene, or null when its file is missing.
static func character(body: String) -> Node3D:
	var ps := _scene(ROOT + "chars/" + body + ".glb")
	return ps.instantiate() if ps else null


static func gear(name: String) -> Node3D:
	if name == "":
		return null
	var ps := _scene(ROOT + "gear/" + name + ".gltf")
	return ps.instantiate() if ps else null


## A prop from the Dungeon or Halloween Bits pack (godot/art/kaykit/props), or with "kn/" before its name from
## Kenney's Graveyard Kit (A9, godot/art/kenney/graveyard), or null when its file is missing.
static func prop(name: String) -> Node3D:
	var ps := _scene(_prop_path(name))
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	if name.begins_with("kn/"):   # Kenney's palette is light and clean: one shared, darker and warmer look
		if _kn_mat == null:
			_kn_mat = StandardMaterial3D.new()
			_kn_mat.albedo_texture = load(KENNEY + "Textures/colormap.png")
			_kn_mat.albedo_color = Color(0.58, 0.55, 0.5)
			_kn_mat.roughness = 1.0
			_kn_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			mi.material_override = _kn_mat
	return n


static func _prop_path(name: String) -> String:
	return KENNEY + name.substr(3) + ".glb" if name.begins_with("kn/") else ROOT + "props/" + name + ".gltf"


## Whether a prop's file is there, without building one (a built one that is thrown away is never freed).
static func has_prop(name: String) -> bool:
	return _scene(_prop_path(name)) != null


## The first mesh of a prop, for floors laid as one MultiMesh.
static func prop_mesh(name: String) -> Mesh:
	var n := prop(name)
	if n == null:
		return null
	var mis := n.find_children("*", "MeshInstance3D", true, false)
	var m: Mesh = mis[0].mesh if mis.size() > 0 else null
	n.free()
	return m
