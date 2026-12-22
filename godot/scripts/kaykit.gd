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
const OWN := "res://art/own/"
## The game's own models (Mehmet, 2026-12-22: "redo everything in game yourself with more detail"), built from code by
## dev/blender/make.py. A pack piece named here is drawn by ours. Sizes follow the pack's, and every front looks to +z.
const OWN_OF := {"crypt": "crypt", "gravestone": "lancet", "gravemarker_A": "wood_cross", "gravemarker_B": "ring_cross",
	"grave_A": "round", "grave_B": "mourner", "grave_A_destroyed": "broken", "fence": "fence", "fence_broken": "fence_broken",
	"fence_pillar": "fence_pillar", "coffin": "coffin", "coffin_decorated": "coffin_open", "shrine_candles": "shrine",
	"kn/crypt-large": "crypt", "kn/crypt": "vault", "kn/gravestone-round": "round", "kn/gravestone-cross": "ring_cross",
	"kn/gravestone-bevel": "lancet", "kn/gravestone-decorative": "shoulder", "kn/gravestone-wide": "wide",
	"kn/gravestone-roof": "roofed", "kn/gravestone-broken": "broken", "kn/cross": "ring_cross", "kn/cross-wood": "wood_cross",
	"kn/cross-column": "calvary", "kn/pillar-obelisk": "obelisk", "kn/urn": "urn", "kn/iron-fence": "fence_short",
	"kn/iron-fence-border-gate": "gate", "kn/lightpost-single": "lamp", "kn/coffin-old": "coffin",
	"kn/stone-wall": "wall", "kn/stone-wall-damaged": "wall_broken", "kn/stone-wall-column": "wall_tower", "arch_gate": "gate_arch"}
const OWN_GEAR := {"Skeleton_Blade": "blade", "Skeleton_Axe": "bone_axe", "Skeleton_Staff": "skull_staff", "Skeleton_Crossbow": "bone_crossbow",
	"Skeleton_Quiver": "quiver", "Skeleton_Arrow_Half": "arrow", "Skeleton_Arrow_Broken_Half": "arrow_broken",
	"Skeleton_Shield_Large_A": "shield_skull", "Skeleton_Shield_Large_B": "shield_spiked", "Skeleton_Shield_Small_A": "shield_round",
	"Skeleton_Shield_Small_B": "shield_shot", "sword_1handed": "sword", "sword_2handed": "greatsword", "axe_1handed": "axe",
	"axe_2handed": "greataxe", "dagger": "dagger", "staff": "staff", "wand": "wand", "spellbook_open": "book",
	"shield_badge": "shield_heater", "shield_square": "shield_pavise", "bow_withString": "bow", "crossbow_1handed": "crossbow"}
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


## The weapons a fighter carries: [right hand, left hand, back] (gear file names, "" for none). A10: each one picks
## from its role's and body's set by its key, so a row of one kind is not armed alike and a fighter keeps its arms.
static func arms_of(body: String, role: String, key := "") -> Array:
	var h := absi(key.hash())
	var bones := body.begins_with("Skeleton")
	if role == "hero":
		return ["Skeleton_Staff", "", ""]
	if role in ["hexer", "mender"]:
		if bones and role == "hexer":
			return [_pick(["Skeleton_Staff", "Skeleton_Staff", "staff"], h, 0), "", ""]
		return ["staff", "", ""] if h % 3 == 0 else ["wand", "spellbook_open", ""]
	if bones:
		match role:
			"vanguard": return [_pick(["Skeleton_Axe", "Skeleton_Blade"], h, 0), _pick(["Skeleton_Shield_Large_A", "Skeleton_Shield_Large_B"], h, 3), ""]
			"reaper": return [_pick(["Skeleton_Axe", "Skeleton_Blade"], h, 0), "Skeleton_Blade", ""]
		if h % 4 == 0:
			return ["Skeleton_Crossbow", "", "Skeleton_Quiver"]
		return [_pick(["Skeleton_Blade", "Skeleton_Blade", "Skeleton_Axe"], h, 2), _pick(["", "", "Skeleton_Shield_Small_A", "Skeleton_Shield_Small_B"], h, 5), ""]
	match body:
		"Knight":
			if role == "reaper" or (role != "vanguard" and h % 3 == 0):
				return ["sword_2handed", "", ""]
			return ["sword_1handed", _pick(["shield_badge", "shield_square"], h, 2), ""]
		"Barbarian":
			return ["axe_2handed", "", ""] if h % 2 == 0 else ["axe_1handed", "axe_1handed", ""]
		"Ranger":
			return [_pick(["bow_withString", "crossbow_1handed"], h, 0), "", "Skeleton_Quiver"]
		"Rogue_Hooded":
			return ["dagger", _pick(["", "dagger"], h, 1), ""]
	return ["sword_1handed", "", ""]


static func _pick(a: Array, h: int, salt: int) -> String:
	return a[(h >> salt) % a.size()]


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
		for a in ["Idle_A", "Idle_B", "Skeletons_Idle", "Walking_A", "Skeletons_Walking", "Ranged_Magic_Spellcasting", "Running_A", "Melee_2H_Idle", "Melee_Blocking", "Ranged_Bow_Idle"]:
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
	var ps := _scene(OWN + str(OWN_GEAR.get(name, name)) + ".glb")
	return ps.instantiate() if ps else null


## A prop from the Dungeon or Halloween Bits pack (godot/art/kaykit/props), or with "kn/" before its name from
## Kenney's Graveyard Kit (A9, godot/art/kenney/graveyard), or null when its file is missing.
static func prop(name: String) -> Node3D:
	var ps := _scene(_prop_path(name))
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	if name.begins_with("kn/") and not OWN_OF.has(name):   # Kenney's palette is light and clean: one shared, darker and warmer look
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
	if OWN_OF.has(name):
		return OWN + str(OWN_OF[name]) + ".glb"
	if name.begins_with("own/"):   # a model of ours that never had a pack piece before it
		return OWN + name.substr(4) + ".glb"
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
