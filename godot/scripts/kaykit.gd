extends RefCounted
## Bodies from Kay Lousberg's KayKit packs (CC0, godot/art/kaykit, licences beside them), recoloured to the game's dark
## palette (godot/art/kaykit/tex: the packs' colour atlases with less colour, less light and a warmer cast).
##
## The living foes are the packs' people: cloth a mage or a hooded cultist, flesh a barbarian, wood a ranger, spirit a
## pale hooded shade. P1: skeletons (your raised dead, bone foes) and knights are bodies from the bought PSX packs
## (Model.Q_LOOK), and most of the rooms', yard's, valley's and town's pieces too (PSX below).
##
## All the characters share one rig (Rig_Medium), so one animation library (idle, attacks, casting, hits, deaths,
## walking, the skeletons' awakening) drives every one of them.

const ROOT := "res://art/kaykit/"
const RIGS := ["Rig_Medium_General", "Rig_Medium_CombatMelee", "Rig_Medium_CombatRanged", "Rig_Medium_Special", "Rig_Medium_MovementBasic"]

static var _scenes := {}
static var _tex := {}
static var _lib: AnimationLibrary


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
		return "q:Skeleton"   # P1: the PSX skeleton warrior, its bone and armour told apart by role (Model.Q_LOOK)
	match plan:
		"knight": return "q:Knight"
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


## The weapons a role carries: [right hand, left hand] (gear file names, "" for none). P1: skeletons are PSX bodies
## now (Model.Q_LOOK), so only the living and the necromancer come here.
static func arms_of(_body: String, role: String) -> Array:
	match role:
		"hero": return ["Skeleton_Staff", ""]
		"vanguard": return ["sword_1handed", "shield_badge"]
		"striker": return ["axe_1handed", ""]
		"reaper": return ["axe_2handed", "dagger"]
		"hexer": return ["staff", ""]
		"mender": return ["wand", "spellbook_open"]
	return ["sword_1handed", ""]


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


## A prop from the Dungeon or Halloween Bits pack (godot/art/kaykit/props), or null when its file is missing. P1: a name
## in PSX stands for a piece of the bought PSX packs instead.
static func prop(name: String) -> Node3D:
	var p := psx(name)
	if p:
		return p
	var ps := _scene(ROOT + "props/" + name + ".gltf")
	return ps.instantiate() if ps else null


## Whether a prop's file is there, without building one (a built one that is thrown away is never freed).
static func has_prop(name: String) -> bool:
	if PSX.has(name):
		return _psx_mesh(name) != null
	return _scene(ROOT + "props/" + name + ".gltf") != null


# ---------------------------------------------------------------- P1: the bought PSX packs (godot/art/psx/CREDITS.md)
## A KayKit or Quaternius piece's name -> the PSX piece that takes its place: [file under art/psx, the node(s) in it
## ("" the whole file; a list is stacked, a roof on its house), the axis fitted ("box": within the old piece's whole
## box), the old piece's size on it, the old piece's lowest point, a texture for a surface that has none, a turn].
## The new piece is fitted into the old one's place, so every spot, scale and footprint the rooms, yard, valley and
## town give still holds.
const PSX_ROOT := "res://art/psx/"
const _DG := "dungeon/"
const _HG := "graveyard/HalloweenGraveyard.glb"
const _PG := "graveyard/PsxGraveyardFull.fbx"
const _BL := "mega/village/Buildings.glb"
const _CB := "mega/props/Crates_and_barrels.glb"
const _MP := "mega/props/MineProps_glb.glb"
const PSX := {
	"wall": [_DG + "Wall_01.fbx", "", "x", 4.0],
	"wall_arched": [_DG + "Skull_Wall.fbx", "", "x", 4.0],
	"wall_cracked": [_DG + "Wall_02.fbx", "", "x", 4.0],
	"wall_window_closed": [_DG + "Windowed_Wall_01.fbx", "", "x", 4.0],
	"wall_broken": [_DG + "Wall_Ruin.fbx", "", "x", 4.0],
	"pillar": [_DG + "Pillar.fbx", "", "y", 4.0],
	"pillar_decorated": [_DG + "Pillar.fbx", "", "y", 4.0],
	"column": [_DG + "Pillar_Collapsed_01.fbx", "", "y", 1.4],
	"candle_triple": [_DG + "Candle_02.fbx", "", "y", 0.79],
	"candle_lit": [_DG + "Candle_01.fbx", "", "y", 1.05],
	"candle_melted": [_DG + "Candle_03.fbx", "", "y", 0.7],
	"floor_tile_small": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05],
	"floor_tile_small_broken_A": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05],
	"floor_tile_small_broken_B": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05],
	"floor_tile_small_decorated": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05],
	"floor_dirt_small_A": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05, "graveyard/dirt_512.png"],
	"floor_dirt_small_B": [_DG + "Floor_Tiles.fbx", "", "x", 2.0, 0.05, "graveyard/dirt_512.png"],
	"arch_gate": [_DG + "Arch.fbx", "", "x", 4.22],
	"torch_lit": [_MP, "Torch Post", "y", 1.13, -0.4],
	"torch_mounted": [_MP, "Wall Torch", "y", 1.06, -0.38],
	"coffin": [_HG, "Coffin3", "z", 3.0],
	"coffin_decorated": [_HG, "Coffin2", "z", 3.0],
	"bench": [_HG, "Bench2", "x", 2.0],
	"crypt": [_HG, "Mousoleum", "y", 8.0, 0.0, "", PI],
	"gravestone": [_PG, "Gravestone1", "y", 1.6],
	"gravemarker_A": [_PG, "Gravestone2", "y", 1.2],
	"gravemarker_B": [_PG, "Gravestone3", "y", 1.18],
	"grave_A": [_HG, "Tombstone6", "y", 2.13],
	"grave_B": [_PG, "Gravestone4", "y", 2.2],
	"grave_A_destroyed": [_HG, "BrokenTombstone2", "y", 1.2],
	"fence": [_PG, "Fance", "x", 4.0],
	"fence_broken": [_PG, "Fance", "x", 4.0],
	"fence_pillar": [_PG, "Pilar", "y", 2.2],
	"tree_dead_large": ["trees/dead_tree_rt_1.glb", "", "y", 5.07, -0.27],
	"tree_dead_medium": ["trees/dead_tree_rt_2.glb", "", "y", 4.19, -0.3],
	"Tree_Bare_1_A_Color1": ["trees/dead_tree_rt_2.glb", "", "y", 2.86, -0.26],
	"Tree_Bare_1_B_Color1": ["trees/dead_tree_rt_1.glb", "", "y", 2.86, -0.26],
	"Tree_Bare_2_A_Color1": ["trees/dead_tree_rt_1.glb", "", "y", 2.86, -0.26],
	"Tree_Bare_2_B_Color1": ["trees/dead_tree_rt_2.glb", "", "y", 2.86, -0.26],
	"Tree_4_A_Color1": ["trees/tree_rt_2.glb", "", "y", 5.27, -0.34],
	"Tree_4_B_Color1": ["trees/tree_rt_3.glb", "", "y", 5.27, -0.34],
	"Tree_4_C_Color1": ["trees/tree_rt_4.glb", "", "y", 5.27, -0.34],
	"building_tower_A_red": [_BL, "Tower", "box", Vector3(0.99, 2.19, 1.15)],
	"building_church_red": [_BL, "Building_1", "box", Vector3(1.03, 1.65, 1.16)],
	"building_barracks_red": [_BL, "Building_4", "box", Vector3(1.44, 1.64, 1.57)],
	"building_tower_B_red": [_BL, ["Building_Shape_3_2_Story", "Roof_3"], "box", Vector3(1.2, 2.49, 1.38)],
	"building_blacksmith_red": [_BL, "Building_3", "box", Vector3(1.29, 0.99, 1.25)],
	"building_home_A_red": [_BL, ["Building_Shape_1", "Roof_Square"], "box", Vector3(0.79, 0.93, 0.85)],
	"building_home_B_red": [_BL, "Building_2", "box", Vector3(0.87, 1.28, 1.1)],
	"building_tavern_red": [_BL, "Building_2", "box", Vector3(1.17, 1.4, 1.33)],
	"building_lumbermill_red": [_BL, ["Building_Shape_2", "Roof_long"], "box", Vector3(1.37, 1.71, 1.19)],
	"building_market_red": [_BL, "Gazeebo", "box", Vector3(1.8, 0.98, 1.32)],
	# Quaternius names (arena._qp, world._q_h)
	"Barrel": [_CB, "Barrel_1", "y", 0.9],
	"Crate_Wooden": [_CB, "Crate_1", "y", 0.93, -0.05],
	"Crate_Metal": [_CB, "Crate_Broken", "y", 0.87],
	"Chest_Wood": [_CB, "Chest_1", "x", 1.28, -0.02],
	"Barrel_Holder": [_CB, ["Barrel_Stand", "Barrel_2_keg"], "y", 1.26],
	"Chandelier": [_DG + "Chandelier.fbx", "", "y", 1.46, -1.42],
	"Cauldron": [_HG, "WitchesCauldron", "y", 0.82],
	"Pine_1": ["trees/tree_rt_2.glb", "", "y", 7.32, -0.24],
	"Pine_2": ["trees/tree_rt_4.glb", "", "y", 7.38, -0.24],
	"Pine_3": ["trees/tree_rt_3.glb", "", "y", 7.39, -0.24],
	"DeadTree_1": ["trees/dead_tree_rt_1.glb", "", "y", 9.5, -0.34],
	"DeadTree_2": ["trees/dead_tree_rt_2.glb", "", "y", 11.49, -0.34],
	"DeadTree_3": ["trees/dead_tree_rt_1.glb", "", "y", 13.28, -0.34],
	"TwistedTree_1": ["trees/dead_tree_rt_1.glb", "", "y", 16.73, -0.2],
	"TwistedTree_2": ["trees/dead_tree_rt_2.glb", "", "y", 18.95, -0.2],
	"TwistedTree_3": ["trees/dead_tree_rt_1.glb", "", "y", 16.07, -0.2],
}
## The PSX_Dungeon models carry no texture of their own: their material's name says which of the pack's maps it is.
const PSX_MAPS := {"N64": "dungeon/Dungeon_Map.png", "Chain": "dungeon/Dungeon_Map.png", "CaveProps": "mega/props/Mines.png"}

static var _psx_meshes := {}
static var _psx_mats := {}


## The old piece's height for a piece fitted into its box (0 for the others), so a piece scaled to a height stands as
## tall as the old one did and no wider.
static func psx_height(name: String) -> float:
	var e: Array = PSX.get(name, [])
	return (e[3] as Vector3).y if e.size() > 3 and str(e[2]) == "box" else 0.0


## A PSX piece standing where the old piece `name` stood, or null when `name` has none (or its file is missing).
static func psx(name: String) -> Node3D:
	var m := _psx_mesh(name)
	if m == null:
		return null
	var n := Node3D.new()
	var mi := MeshInstance3D.new()
	mi.name = name
	mi.mesh = m
	n.add_child(mi)
	return n


## One mesh for the piece, fitted (its parts' places baked into the vertices) and dressed in the dark PSX look, made once.
static func _psx_mesh(name: String) -> ArrayMesh:
	if not PSX.has(name):
		return null
	if _psx_meshes.has(name):
		return _psx_meshes[name]
	_psx_meshes[name] = null
	var e: Array = PSX[name]
	var ps := _scene(PSX_ROOT + str(e[0]))
	if ps == null:
		return null
	var src: Node3D = ps.instantiate()
	var picks: Array = e[1] if e[1] is Array else ([src] if str(e[1]) == "" else [e[1]])
	var parts := []   # [mesh instance, its place in the piece]
	var lift := 0.0
	for pk in picks:
		var top: Node3D = pk if pk is Node3D else src.find_child(str(pk), true, false)
		if top == null:
			continue
		var base := _place(top, src)
		if picks.size() > 1:   # a stack: each part stands on the one before
			base.origin = Vector3(0, lift, 0)
		var mis := top.find_children("*", "MeshInstance3D", true, false)
		if top is MeshInstance3D:
			mis.push_front(top)
		var hi := -INF
		for mi in mis:
			var t: Transform3D = base * _place(mi, top) if mi != top else base
			parts.append([mi, t])
			hi = maxf(hi, (t * (mi as MeshInstance3D).mesh.get_aabb()).end.y)
		lift = hi
	if parts.is_empty():
		src.free()
		return null
	if e.size() > 6:   # turned to face the way the old piece faced
		for p in parts:
			p[1] = Transform3D(Basis(Vector3.UP, float(e[6])), Vector3.ZERO) * p[1]
	var ab: AABB = parts[0][1] * (parts[0][0] as MeshInstance3D).mesh.get_aabb()
	for p in parts:
		ab = ab.merge(p[1] * (p[0] as MeshInstance3D).mesh.get_aabb())
	var s: float
	if str(e[2]) == "box":   # within the old piece's whole box, so a wide house keeps the old one's footprint
		var bx: Vector3 = e[3]
		s = minf(bx.x / maxf(0.001, ab.size.x), minf(bx.y / maxf(0.001, ab.size.y), bx.z / maxf(0.001, ab.size.z)))
	else:
		var axis := {"x": 0, "y": 1, "z": 2}[str(e[2])] as int
		s = float(e[3]) / maxf(0.001, ab.size[axis])
	var fit := Transform3D(Basis().scaled(Vector3.ONE * s), Vector3.ZERO)
	fit.origin = -Vector3(ab.get_center().x, ab.position.y, ab.get_center().z) * s + Vector3(0, float(e[4]) if e.size() > 4 else 0.0, 0)
	var out := ArrayMesh.new()
	for p in parts:
		var mesh: Mesh = (p[0] as MeshInstance3D).mesh
		var t: Transform3D = fit * p[1]
		var nb := t.basis.inverse().transposed()
		for i in mesh.get_surface_count():
			var arr := mesh.surface_get_arrays(i)
			var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			for k in vs.size():
				vs[k] = t * vs[k]
			arr[Mesh.ARRAY_VERTEX] = vs
			if arr[Mesh.ARRAY_NORMAL] != null:
				var ns: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
				for k in ns.size():
					ns[k] = (nb * ns[k]).normalized()
				arr[Mesh.ARRAY_NORMAL] = ns
			arr[Mesh.ARRAY_TANGENT] = null
			out.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
			out.surface_set_material(out.get_surface_count() - 1, _psx_mat(mesh.surface_get_material(i), str(e[5]) if e.size() > 5 else ""))
	src.free()
	_psx_meshes[name] = out
	return out


## Where `n` sits within `root`.
static func _place(n: Node3D, root: Node3D) -> Transform3D:
	var t := Transform3D()
	var c: Node = n
	while c != root and c != null:
		if c is Node3D:
			t = (c as Node3D).transform * t
		c = c.get_parent()
	return t


## The pack's material in the game's look: its own map (or the one its name points to), sharp texels, darker and warmer.
static func _psx_mat(src: Material, tex: String) -> Material:
	var key := [src, tex]
	if _psx_mats.has(key):
		return _psx_mats[key]
	var m := StandardMaterial3D.new()
	var bm := src as BaseMaterial3D
	if bm:
		m = bm.duplicate()
	if tex != "":
		m.albedo_texture = load(PSX_ROOT + tex)
	elif m.albedo_texture == null and bm and PSX_MAPS.has(bm.resource_name):
		m.albedo_texture = load(PSX_ROOT + str(PSX_MAPS[bm.resource_name]))
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS
	m.normal_enabled = false
	m.metallic = 0.0
	m.roughness = 0.95
	var c := m.albedo_color if m.albedo_texture == null else Color.WHITE
	m.albedo_color = Color(c.r * 0.78, c.g * 0.74, c.b * 0.68, c.a)
	_psx_mats[key] = m
	return m


## The first mesh of a prop, for floors laid as one MultiMesh.
static func prop_mesh(name: String) -> Mesh:
	if PSX.has(name):
		return _psx_mesh(name)
	var n := prop(name)
	if n == null:
		return null
	var mis := n.find_children("*", "MeshInstance3D", true, false)
	var m: Mesh = mis[0].mesh if mis.size() > 0 else null
	n.free()
	return m
