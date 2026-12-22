extends RefCounted
## The game's fighters: which of our bodies (godot/art/own, built by dev/blender/bodies.py) a creature gets, the weapons it
## carries, and the shared animations.
##
## Your raised dead are skeletons (warrior, minion or guard, rogue, mage by role). The living foes: metal is a knight, cloth
## an acolyte or a cutpurse, flesh a ghoul, wood a scarecrow, spirit a pale empty shroud.
##
## All the bodies share one rig (Rig_Medium, from Kay Lousberg's KayKit packs, CC0), so one animation library (idle,
## attacks, casting, hits, deaths, walking, the skeletons' awakening) drives every one of them.

const ROOT := "res://art/kaykit/"
const OWN := "res://art/own/"
## The game's own models (Mehmet, 2026-12-22: "redo everything in game yourself with more detail"), built from code by
## dev/blender/make.py. A pack piece named here is drawn by ours. Sizes follow the pack's, and every front looks to +z.
const OWN_OF := {"Tree_4_A_Color1": "fir", "Tree_4_B_Color1": "fir_b", "Tree_4_C_Color1": "fir_c", "Tree_Bare_1_A_Color1": "tree_bare",
	"Tree_Bare_1_B_Color1": "tree_bare_c", "Tree_Bare_2_A_Color1": "tree_bare_b", "Tree_Bare_2_B_Color1": "fir_bare",
	"tree_dead_large": "tree_dead", "tree_dead_medium": "tree_bare_b", "tree_dead_large_decorated": "tree_gallows",
	"Rock_1_A_Color1": "boulder", "Rock_1_C_Color1": "boulder_tall", "Rock_2_A_Color1": "crag", "Rock_3_A_Color1": "boulder_split",
	"Rock_3_C_Color1": "boulder_flat", "Bush_2_A_Color1": "thorn", "q:Bush_Common": "thorn", "q:Fern_1": "fern",
	"q:Grass_Common_Short": "grass", "q:Grass_Wispy_Short": "grass_dry", "q:Grass_Wispy_Tall": "grass_tall",
	"q:Mushroom_Common": "toadstools", "q:Mushroom_Laetiporus": "fungus", "q:Clover_1": "nightshade", "q:Plant_1": "thistle",
	"q:Pebble_Round_1": "pebbles", "q:Pebble_Round_3": "pebbles_b", "q:Pebble_Square_2": "pebbles_c", "q:Pebble_Square_4": "pebbles",
	"crypt": "crypt", "gravestone": "lancet", "gravemarker_A": "wood_cross", "gravemarker_B": "ring_cross",
	"grave_A": "round", "grave_B": "mourner", "grave_A_destroyed": "broken", "fence": "fence", "fence_broken": "fence_broken",
	"fence_pillar": "fence_pillar", "coffin": "coffin", "coffin_decorated": "coffin_open", "shrine_candles": "shrine",
	"kn/crypt-large": "crypt", "kn/crypt": "vault", "kn/gravestone-round": "round", "kn/gravestone-cross": "ring_cross",
	"kn/gravestone-bevel": "lancet", "kn/gravestone-decorative": "shoulder", "kn/gravestone-wide": "wide",
	"kn/gravestone-roof": "roofed", "kn/gravestone-broken": "broken", "kn/cross": "ring_cross", "kn/cross-wood": "wood_cross",
	"kn/cross-column": "calvary", "kn/pillar-obelisk": "obelisk", "kn/urn": "urn", "kn/iron-fence": "fence_short",
	"kn/iron-fence-border-gate": "gate", "kn/lightpost-single": "lamp", "kn/coffin-old": "coffin",
	"kn/stone-wall": "wall", "kn/stone-wall-damaged": "wall_broken", "kn/stone-wall-column": "wall_tower", "arch_gate": "gate_arch",
	"banner_red": "banner_great", "barrel_large": "cask", "barrel_small": "keg", "bench": "bench",
	"bone_A": "bone_long", "bone_B": "bone_bits", "bone_C": "bone_long", "box_small": "box", "candle_lit": "candle",
	"candle_melted": "candle_low", "candle_thin": "taper", "candle_triple": "candles", "chest": "chest_great",
	"column": "plinth", "crates_stacked": "crates", "floor_tile_small": "flags",
	"floor_tile_small_broken_A": "flags_split", "floor_tile_small_broken_B": "flags_gone",
	"floor_tile_small_decorated": "flags_carved", "floor_dirt_small_A": "dirt", "floor_dirt_small_B": "dirt_stony",
	"keyring_hanging": "keys", "path_A": "cobbles_a", "path_B": "cobbles_b", "path_C": "cobbles_c",
	"path_D": "cobbles_d", "pillar": "pier", "pillar_decorated": "pier_bound", "ribcage": "ribcage",
	"rubble_half": "rubble_slope", "rubble_large": "rubble", "skull": "skull", "skull_candle": "skull_candle",
	"sword_shield_broken": "broken_arms", "torch_lit": "torch", "torch_mounted": "torch_wall", "wall": "room_wall",
	"wall_arched": "room_wall_niche", "wall_cracked": "room_wall_cracked", "wall_window_closed": "room_wall_window",
	"wall_broken": "room_wall_fallen", "kn/altar-stone": "altar_stone", "kn/bench-damaged": "bench_broken",
	"kn/candle-multiple": "stubs", "kn/debris-wood": "debris_wood", "kn/debris": "debris",
	"kn/detail-chalice": "chalice", "kn/pillar-large": "ruin_pillar", "kn/rocks": "rocks",
	"kn/rocks-tall": "rocks_tall", "kn/shovel-dirt": "spade", "kn/trunk": "stump", "kn/trunk-long": "snag",
	"q:Anvil": "anvil", "q:Banner_1": "banner_long", "q:Banner_2": "banner_short", "q:Barrel": "barrel",
	"q:Barrel_Holder": "barrel_rack", "q:Bench": "bench_long", "q:BookGroup_Medium_1": "books_row",
	"q:BookGroup_Small_2": "books_few", "q:BookStand": "lectern", "q:Book_Stack_1": "books_pile",
	"q:Book_Stack_2": "books_candle", "q:Bookcase_2": "bookcase", "q:Bucket_Wooden_1": "bucket", "q:Cabinet": "cabinet",
	"q:Cage_Small": "cage", "q:CandleStick_Stand": "candle_stand", "q:CandleStick_Triple": "candlestick",
	"q:Cauldron": "cauldron", "q:Chain_Coil": "chain", "q:Chair_1": "chair", "q:Chandelier": "chandelier",
	"q:Chest_Wood": "chest", "q:Coin_Pile": "coins", "q:Crate_Metal": "strongbox", "q:Crate_Wooden": "crate",
	"q:Dummy": "dummy", "q:Lantern_Wall": "lantern_wall", "q:Peg_Rack": "pegs", "q:Pot_1": "pot", "q:Potion_1": "vial",
	"q:Potion_2": "bottle", "q:Rope_1": "rope", "q:Scroll_1": "scroll", "q:Shelf_Arch": "shelf_arch",
	"q:Shelf_Small_Bottles": "shelf_vials", "q:Stall_Cart_Empty": "cart", "q:Stall_Empty": "stall", "q:Stool": "stool",
	"q:Table_Large": "table", "q:Torch_Metal": "torch_wall", "q:Vase_2": "jar", "q:Vase_Rubble_Medium": "shards",
	"q:WeaponStand": "arms_rack", "q:Workbench": "workbench"}
const OWN_GEAR := {"Skeleton_Blade": "blade", "Skeleton_Axe": "bone_axe", "Skeleton_Staff": "skull_staff", "Skeleton_Crossbow": "bone_crossbow",
	"Skeleton_Quiver": "quiver", "Skeleton_Arrow_Half": "arrow", "Skeleton_Arrow_Broken_Half": "arrow_broken",
	"Skeleton_Shield_Large_A": "shield_skull", "Skeleton_Shield_Large_B": "shield_spiked", "Skeleton_Shield_Small_A": "shield_round",
	"Skeleton_Shield_Small_B": "shield_shot", "sword_1handed": "sword", "sword_2handed": "greatsword", "axe_1handed": "axe",
	"axe_2handed": "greataxe", "dagger": "dagger", "staff": "staff", "wand": "wand", "spellbook_open": "book",
	"shield_badge": "shield_heater", "shield_square": "shield_pavise", "bow_withString": "bow", "crossbow_1handed": "crossbow"}
const RIGS := ["Rig_Medium_General", "Rig_Medium_CombatMelee", "Rig_Medium_CombatRanged", "Rig_Medium_Special", "Rig_Medium_MovementBasic"]

static var _scenes := {}
static var _lib: AnimationLibrary


## The bosses, each a body of its own (dev/blender/bosses.py): a name it carries -> body, right hand, left hand. A boss
## you raise keeps its body.
const BOSSES := {
	"rat king": ["rat_king", "gnaw_axe", ""], "crypt warden": ["crypt_warden", "key_mace", ""],
	"ember knight": ["ember_knight", "cinder_sword", ""], "bishop of teeth": ["bishop", "crozier", ""],
	"orchard mother": ["orchard_mother", "", ""], "pale sovereign": ["pale_sovereign", "sceptre", ""],
	"gate hound": ["gate_hound", "", ""], "inquisitor captain": ["inquisitor_captain", "sword_1handed", "shield_badge"],
	"witchfinder general": ["witchfinder", "brand", ""], "saint of pyres": ["saint_of_pyres", "torch_great", ""],
	"grand inquisitor": ["grand_inquisitor", "sword_2handed", ""],
	"cinder matron": ["cinder_matron", "brand", ""], "iron inquisitor": ["iron_inquisitor", "key_mace", ""],
	"bone cantor": ["bone_cantor", "crozier", ""], "duke of chains": ["duke_of_chains", "hook_chain", "hook_chain"],
	"pale executioner": ["pale_executioner", "headsman", ""], "archdevil": ["archdevil", "", ""],
	"hollow seraph": ["hollow_seraph", "", ""], "abaddon": ["abaddon", "hell_blade", ""], "king of hell": ["abaddon", "hell_blade", ""],
	"folded knight": ["folded_knight", "sword_2handed", ""], "mother of gates": ["mother_of_gates", "", ""], "the echo": ["echo", "", ""],
	"brass saint": ["brass_saint", "sceptre", ""], "tear itself": ["tear", "", ""], "counting dead": ["counting_dead", "", ""],
	"plague matriarch": ["plague_matriarch", "", ""], "drowned abbot": ["drowned_abbot", "crozier", ""],
	"cinder wyrm": ["cinder_wyrm", "", ""], "choir eternal": ["choir_eternal", "", ""], "rootking": ["rootking", "", ""],
	"nameless sovereign": ["nameless_sovereign", "hell_blade", ""],
}
const TWO_HANDED := ["cinder_sword", "key_mace", "brand", "headsman", "hell_blade"]


static func boss_of(kind: String) -> Array:
	var k := kind.to_lower()
	for b in BOSSES:
		if k.contains(b):
			return BOSSES[b]
	return []


## Which character a creature gets, or "" if there is none.
static func body_of(plan: String, role: String, foe: bool, kind: String, key := "") -> String:
	if plan == "hero":
		return "necromancer"
	var own := boss_of(kind)
	if not own.is_empty():
		return own[0]
	if foe or plan in ["golem", "crystal", "insect", "beast"]:
		var c := creature_of(kind, plan)
		if c != "":
			return c
	if not foe or plan == "skeleton" or kind.to_lower().contains("skeleton"):   # the dead you raise come back as bones, whatever they were
		if plan == "wraith":
			return "shade"
		match role:
			"vanguard": return "skeleton_warrior"
			"reaper": return "skeleton_rogue"
			"hexer", "mender": return "skeleton_mage"
		return "skeleton_minion" if absi(key.hash()) % 3 != 0 else "skeleton_guard"   # a levy in his kettle hat among them
	match plan:
		"knight": return "knight"
		"robed": return "acolyte" if role in ["hexer", "mender"] else "cutpurse"
		"ghoul": return "ghoul"
		"scarecrow": return "scarecrow"
		"wraith": return "shade"
	return ""


## The creatures that are not people: by name, then by what they are made of ("" for people and the dead).
static func creature_of(kind: String, plan: String) -> String:
	var k := kind.to_lower()
	if k == "imp":
		return "imp"
	if k.contains("gargoyle"):
		return "gargoyle"
	if k.contains("hunger"):
		return "hunger"
	if k.contains("hound"):
		return "hound"
	if "rat" in k.split(" "):
		return "rat"
	if k.contains("flies"):
		return "fly"
	if k.contains("weaver"):
		return "spider"
	if k.contains("crawler"):
		return "crawler"
	if k.contains("mite"):
		return "mite"
	if k == "glass sentinel":
		return "crystal"
	if k in ["ash husk", "ash revenant"]:
		return "golem"
	if k in ["chain devil", "infernal duelist"]:
		return "devil"
	if k == "thorn troll":
		return "troll"
	return {"golem": "golem", "crystal": "crystal", "insect": "beetle", "beast": "hound"}.get(plan, "")


## The weapons a fighter carries: [right hand, left hand, back] (gear file names, "" for none). A10: each one picks
## from its role's and body's set by its key, so a row of one kind is not armed alike and a fighter keeps its arms.
static func arms_of(body: String, role: String, key := "") -> Array:
	var h := absi(key.hash())
	var bones := body.begins_with("skeleton")
	if role == "hero":
		return ["Skeleton_Staff", "", ""]
	if body in ["golem", "crystal"]:
		return ["", "", ""]
	for b in BOSSES.values():
		if b[0] == body:
			return [b[1], b[2], ""]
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
		"knight":
			if role == "reaper" or (role != "vanguard" and h % 3 == 0):
				return ["sword_2handed", "", ""]
			return ["sword_1handed", _pick(["shield_badge", "shield_square"], h, 2), ""]
		"ghoul":
			return ["axe_2handed", "", ""] if h % 2 == 0 else ["axe_1handed", "axe_1handed", ""]
		"devil", "troll":
			return ["axe_2handed", "", ""]
		"scarecrow":
			return [_pick(["bow_withString", "crossbow_1handed"], h, 0), "", "Skeleton_Quiver"]
		"cutpurse", "shade":
			return ["dagger", _pick(["", "dagger"], h, 1), ""]
	return ["sword_1handed", "", ""]


static func _pick(a: Array, h: int, salt: int) -> String:
	return a[(h >> salt) % a.size()]


static func _scene(path: String) -> PackedScene:
	if not _scenes.has(path):
		_scenes[path] = load(path) if ResourceLoader.exists(path) else null
	return _scenes[path]


## Every animation of the shared rig in one library, made once. Our bodies have longer legs than the pack's: a clip
## keeps its turns and the hips' own movement (made as much bigger); a bone that leaves its place (a skeleton falling
## apart) leaves it from where our body has it.
const LEGS := 0.98 / 0.406
static func library() -> AnimationLibrary:
	if _lib == null:
		_lib = AnimationLibrary.new()
		var body := character("skeleton_minion")
		var ours: Skeleton3D = body.find_child("Skeleton3D", true, false)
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
							_lib.add_animation(a, _fit(l.get_animation(a), n.find_child("Skeleton3D", true, false), ours))
			n.free()
		body.free()
		for a in ["Idle_A", "Idle_B", "Skeletons_Idle", "Walking_A", "Skeletons_Walking", "Ranged_Magic_Spellcasting", "Running_A", "Melee_2H_Idle", "Melee_Blocking", "Ranged_Bow_Idle"]:
			if _lib.has_animation(a):
				_lib.get_animation(a).loop_mode = Animation.LOOP_LINEAR
	return _lib


static func _fit(from: Animation, theirs: Skeleton3D, ours: Skeleton3D) -> Animation:
	var an: Animation = from.duplicate(true)
	for t in range(an.get_track_count() - 1, -1, -1):
		if an.track_get_type(t) != Animation.TYPE_POSITION_3D:
			if an.track_get_type(t) == Animation.TYPE_SCALE_3D:
				an.remove_track(t)
			continue
		var bone := str(an.track_get_path(t)).get_slice(":", 1)
		var a := theirs.find_bone(bone)
		var b := ours.find_bone(bone)
		if a < 0 or b < 0:
			an.remove_track(t)
			continue
		var from_at := theirs.get_bone_rest(a).origin
		var at := ours.get_bone_rest(b).origin
		var whole := bone in ["hips", "root"]
		var moves := whole
		for i in an.track_get_key_count(t):
			var p: Vector3 = an.track_get_key_value(t, i)
			if whole:   # standing it rides on longer legs; lying down it lies as near the floor as the pack's
				an.track_set_key_value(t, i, p * lerpf(1.3, LEGS, smoothstep(0.08, 0.3, p.y)) if p.y > -0.05 else p * LEGS)
				continue
			var off := p.distance_to(from_at)
			if off > 0.02:
				moves = true
			an.track_set_key_value(t, i, at.lerp(p * 1.3, clampf(off / 0.25, 0.0, 1.0)))
		if not moves:
			an.remove_track(t)
	return an


## A character scene, or null when its file is missing.
static func character(body: String) -> Node3D:
	var ps := _scene(OWN + body + ".glb")
	return ps.instantiate() if ps else null


static func gear(name: String) -> Node3D:
	if name == "":
		return null
	var ps := _scene(OWN + str(OWN_GEAR.get(name, name)) + ".glb")
	return ps.instantiate() if ps else null


## A prop by its old pack name (OWN_OF says which of our models stands for it now; "kn/" was Kenney's Graveyard Kit,
## "q:" Quaternius' props), by "own/" and a model's name, or null when
## its file is missing.
static func prop(name: String) -> Node3D:
	var ps := _scene(_prop_path(name))
	return ps.instantiate() if ps else null


static func _prop_path(name: String) -> String:
	if OWN_OF.has(name):
		return OWN + str(OWN_OF[name]) + ".glb"
	if name.begins_with("own/"):   # a model of ours that never had a pack piece before it
		return OWN + name.substr(4) + ".glb"
	return OWN + name + ".glb"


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
