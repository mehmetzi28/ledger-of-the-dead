extends RefCounted
## The game's fighters: which of our bodies (godot/art/own, built by dev/blender/bodies.py) a creature gets, the weapons it
## carries, and the shared animations.
##
## Your raised dead are skeletons (warrior, minion or guard, rogue, hexer, mender by role), each wearing one sign of who it
## was (SIGNS). The living foes: metal is a knight, cloth
## an acolyte or a cutpurse, flesh a ghoul, wood a scarecrow, spirit a pale empty shroud.
##
## All the bodies share one rig, so one library of clips (stances, blows, casting, hits, deaths, walking, a skeleton pulling
## itself together; dev/blender/clips.py) drives every one of them.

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
	"shield_badge": "shield_heater", "shield_square": "shield_pavise", "hand_lantern": "hand_lantern", "bow_withString": "bow", "crossbow_1handed": "crossbow"}

## The kin of a piece that is used often (dev/blender/kin_rooms.py, kin_land.py): our models that can stand in its place.
## They share its footing, its front and its scale. A piece named twice in its own list comes up twice as often.
const KIN := {
	"lancet": ["lancet", "grave_cloven", "grave_angel"], "round": ["round", "grave_winged", "grave_table"],
	"ring_cross": ["ring_cross", "cross_wheel"], "wood_cross": ["wood_cross", "cross_iron", "grave_soldier"],
	"broken": ["broken", "grave_ledger"], "shoulder": ["shoulder", "grave_winged"], "mourner": ["mourner", "grave_angel"],
	"urn": ["urn", "urn_draped", "urn_tall"], "vault": ["vault", "vault_sunk"], "fence": ["fence", "fence_hoops", "fence_grown"],
	"lamp": ["lamp", "lamp_crooked", "lamp_stone"], "shrine": ["shrine", "shrine_stone"],
	"fir": ["fir", "fir_old", "fir_young"], "fir_b": ["fir_b", "fir_old"], "fir_c": ["fir_c", "fir_young"],
	"tree_bare": ["tree_bare", "tree_snapped"], "tree_bare_b": ["tree_bare_b", "tree_willow"], "tree_bare_c": ["tree_bare_c", "tree_snapped"],
	"tree_dead": ["tree_dead", "tree_offering"], "stump": ["stump", "stump_rotten", "stump_axe", "stump_shrine"],
	"boulder": ["boulder", "boulder_moss", "boulder_stack"], "boulder_tall": ["boulder_tall", "boulder_shard"],
	"boulder_flat": ["boulder_flat", "boulder_moss"], "rocks": ["rocks", "rocks_flat", "rocks_split", "rocks_ring"],
	"rocks_tall": ["rocks_tall", "rocks_split"], "grass": ["grass", "grass_bent"], "grass_dry": ["grass_dry", "grass_seed", "grass_bent"],
	"grass_tall": ["grass_tall", "grass_seed"], "fern": ["fern", "fern_dead"], "toadstools": ["toadstools", "toadstools_pale"],
	"thorn": ["thorn", "thorn_creeping", "thorn_rose"], "cobbles_a": ["cobbles_a", "cobbles_e"], "cobbles_c": ["cobbles_c", "cobbles_f"],
	"house": ["house", "house_long", "house_stilts"], "house_tall": ["house_tall", "house_round", "house_crooked"],
	"ruin": ["ruin", "ruin_hearth"], "wall": ["wall", "wall", "wall_patched", "wall_ivy", "wall_heads", "wall_turret"],
	"wall_broken": ["wall_broken", "wall_propped"], "tent": ["tent", "tent_round", "tent_lean"],
	"barricade": ["barricade", "barricade_wheels", "barricade_sacks"],
	"barrel": ["barrel", "barrel_stove", "barrel_tipped", "barrel_bones", "barrel_low"], "keg": ["keg", "barrel_low", "barrel_tipped"],
	"barrel_rack": ["barrel_rack", "casks_small"], "crate": ["crate", "crate_burst", "crate_long", "sacks"], "box": ["box", "crate_burst", "crate_long"],
	"chest": ["chest", "chest_open", "coffer"], "strongbox": ["strongbox", "coffer"], "jar": ["jar", "jars", "jar_hound"], "pot": ["pot", "jars"],
	"skull": ["skull", "skull_staved", "skull_beast"], "bone_long": ["bone_long", "bone_arm", "bone_spine"], "ribcage": ["ribcage", "ribcage_b"],
	"debris": ["debris", "debris_carved", "debris_drum", "debris_iron"], "candles": ["candles", "candles_slab"], "candle": ["candle", "candles_skull"],
	"taper": ["taper", "taper_iron"], "torch_wall": ["torch_wall", "torch_hand", "torch_skull"], "fire_bowl": ["fire_bowl", "fire_basket"],
	"earth_bank": ["earth_bank", "earth_shored", "earth_bones", "earth_root"], "pit_prop": ["pit_prop", "pit_prop_fallen"], "nest": ["nest", "nest_eggs"],
	"drowned_column": ["drowned_column", "drowned_chained"], "coffin": ["coffin", "coffin_effigy", "coffin_lead"],
	"coffin_open": ["coffin_open", "coffin_burst"], "barrow_mound": ["barrow_mound", "barrow_cairn", "barrow_fallen"],
	"standing_stone": ["standing_stone", "standing_stone_holed", "standing_stone_face"], "ash_heap": ["ash_heap", "ash_pyre"],
	"bench": ["bench", "bench_books", "bench_carved"], "iron_tree": ["iron_tree", "iron_tree_split"], "iron_tree_b": ["iron_tree_b", "iron_tree_cages"],
	"spear_fence": ["spear_fence", "spear_fence", "spear_fence_down"], "banner_great": ["banner_great", "banner_torn", "banner_hand"],
	"gold_heap": ["gold_heap", "gold_urn", "gold_chest"], "great_bookcase": ["great_bookcase", "great_bookcase_fallen", "great_cabinet", "great_scrolls"],
}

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


## The kinds of people who fight you, each with a head of its own (dev/blender/people.py) on one of the shared bodies, some
## with a piece on the chest: kind -> body, head, chest piece. The dead you raise come back as bones, not as these.
const WHO := {
	"shiv cutpurse": ["cutpurse", "", ""], "tallow chandler": ["acolyte", "chandler", "chandler_apron"], "crypt ghoul": ["ghoul", "", ""],
	"tide acolyte": ["acolyte", "tide", ""], "barrow wight": ["shade", "barrow", ""], "pyre witch": ["acolyte", "pyre_witch", "witch_charms"],
	"rust knight": ["knight", "rusted", ""], "iron scarecrow": ["scarecrow", "iron_crow", ""], "fruit reaver": ["ghoul", "rotten_fruit", ""],
	"grove shepherd": ["scarecrow", "grove", ""], "throne guard": ["knight", "throne", ""], "whisper choir": ["shade", "whisper", ""],
	"ember herald": ["acolyte", "herald", ""], "crownless duelist": ["cutpurse", "duelist", ""], "pallbearer": ["cutpurse", "bearer", "coffin_strap"],
	"pit warden": ["knight", "pit_warden", ""], "soul tender": ["acolyte", "soul_lantern", ""], "brimstone chanter": ["acolyte", "chanter", ""],
	"warren bandit": ["cutpurse", "bandit", ""], "crypt legionnaire": ["knight", "legionnaire", ""], "orchard marshal": ["knight", "marshal", ""],
	"ash praetorian": ["knight", "praetorian", ""], "hell legionary": ["knight", "hell_legion", ""], "drowned priest": ["acolyte", "sodden_mitre", ""],
	"tannery brute": ["ghoul", "tanner", ""], "drowned sentinel": ["knight", "drowned_helm", ""], "barrow thrall": ["ghoul", "thrall", ""],
	"ember stalker": ["ghoul", "cinder_face", ""], "barrow champion": ["knight", "old_mask", ""], "nave stalker": ["ghoul", "wrapped", ""],
	"hollow chorister": ["acolyte", "porcelain", ""], "tooth collector": ["cutpurse", "teeth_man", "teeth_string"],
	"vestment wraith": ["acolyte", "empty_vestment", ""], "cathedral templar": ["knight", "", ""], "plague-year mourner": ["cutpurse", "plague", ""],
	"drowned novice": ["acolyte", "novice", ""], "brother of the binding": ["acolyte", "bound_book", ""], "ink wraith": ["shade", "ink_quills", ""],
	"chained lector": ["acolyte", "gagged", ""], "censer-bearer": ["acolyte", "censer", ""], "weeping unnamed": ["acolyte", "weeping", ""],
	"bog witch": ["acolyte", "bog_hat", "witch_charms"], "crypt augur": ["acolyte", "raven", ""], "ash seer": ["acolyte", "ash_eye", ""],
	"choir cantor": ["acolyte", "cornette", ""], "iron oracle": ["acolyte", "oracle", ""], "court astrologer": ["acolyte", "astrologer", ""],
	"militia spearman": ["cutpurse", "kettle", ""], "crossbowman": ["cutpurse", "flat_cap", ""], "chaplain": ["acolyte", "chaplain", ""],
	"witch-hunter": ["cutpurse", "hunter", ""], "templar shieldwall": ["knight", "flat_helm", ""], "flagellant": ["ghoul", "thorns", ""],
	"relic bearer": ["acolyte", "relic", ""], "exorcist": ["acolyte", "saturno", ""], "pyre priest": ["acolyte", "fire_mitre", ""],
	"hound master": ["cutpurse", "pelt", ""], "knight of saint aldric": ["knight", "winged", ""], "rival necromancer": ["acolyte", "rival", ""],
}

## What your raised dead still wear of who they were, one piece on the chest bone (chest_NAME): kind -> sign. A kind that
## keeps its own body (beasts, insects, stone, glass, spirits, bosses) has none.
const SIGNS := {
	"shiv cutpurse": "bedroll", "tallow chandler": "bedroll", "warren bandit": "bedroll", "tooth collector": "bedroll",
	"plague-year mourner": "bedroll", "crownless duelist": "bedroll", "pallbearer": "bedroll",
	"witch-hunter": "bedroll", "hound master": "bedroll",
	"crypt ghoul": "hump", "tannery brute": "hump", "barrow thrall": "hump", "nave stalker": "hump",
	"skeleton guard": "pauldron", "crypt legionnaire": "pauldron", "barrow champion": "pauldron",
	"cathedral templar": "pauldron", "rust knight": "pauldron", "throne guard": "pauldron",
	"ash praetorian": "pauldron", "templar shieldwall": "pauldron", "knight of saint aldric": "pauldron",
	"militia spearman": "pauldron", "crossbowman": "pauldron",
	"hollow chorister": "halo", "vestment wraith": "halo", "choir cantor": "halo", "crypt augur": "halo",
	"court astrologer": "halo", "iron oracle": "halo", "brother of the binding": "halo", "chained lector": "halo",
	"censer-bearer": "halo", "weeping unnamed": "halo", "chaplain": "halo", "relic bearer": "halo", "exorcist": "halo",
	"flagellant": "halo",
	"drowned priest": "net", "drowned sentinel": "net", "drowned novice": "net", "tide acolyte": "net",
	"bog witch": "net",
	"pyre witch": "stake", "ember stalker": "stake", "ember herald": "stake", "ash seer": "stake",
	"pyre priest": "stake",
	"iron scarecrow": "branch", "fruit reaver": "branch", "grove shepherd": "branch", "thorn troll": "branch",
	"orchard marshal": "branch",
	"imp": "wing", "chain devil": "wing", "infernal duelist": "wing", "pit warden": "wing", "hell legionary": "wing",
	"brimstone chanter": "wing", "soul tender": "wing",
}


static func who(kind: String) -> Array:
	return WHO.get(kind.to_lower(), [])


## Which character a creature gets, or "" if there is none.
static func body_of(plan: String, role: String, foe: bool, kind: String, key := "") -> String:
	if plan == "hero":
		return "necromancer"
	var own := boss_of(kind)
	if not own.is_empty():
		return own[0]
	if foe and not who(kind).is_empty():
		return who(kind)[0]
	if (foe or plan in ["golem", "crystal", "insect", "beast"]) and who(kind).is_empty():   # a person comes back as a person
		var c := creature_of(kind, plan)
		if c != "":
			return c
	if not foe or plan == "skeleton" or kind.to_lower().contains("skeleton"):   # the dead you raise come back as bones, whatever they were
		if plan == "wraith":
			return "shade"
		match role:
			"vanguard": return "skeleton_warrior"
			"reaper": return "skeleton_rogue"
			"hexer": return "skeleton_hexer"
			"mender": return "skeleton_mender"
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
	if k.contains("wolf"):
		return "wolf"
	if k.contains("bear") and plan == "beast":
		return "bear"
	if k.contains("crows"):
		return "crows"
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
		if bones:
			return ["Skeleton_Staff" if role == "hexer" else "hand_lantern", "", ""]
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


## Every clip of the shared rig in one library, made once (dev/blender/clips.py builds them).
const LOOPS := ["idle", "idle_look", "idle_bones", "idle_staff", "guard", "guard_two", "guard_shield", "guard_fists", "guard_dual", "guard_staff",
	"guard_bow", "guard_crossbow", "walk", "walk_bones", "walk_staff", "run", "chant"]
static func library() -> AnimationLibrary:
	if _lib == null:
		var n := character("clips")
		_lib = AnimationLibrary.new()
		var ap: AnimationPlayer = n.find_child("AnimationPlayer", true, false)
		for a in ap.get_animation_list():
			var an := ap.get_animation(a)
			an.loop_mode = Animation.LOOP_LINEAR if a in LOOPS else Animation.LOOP_NONE
			_lib.add_animation(a, an)
		n.free()
	return _lib


## How a piece is turned in the hand (a hand's own axes: y the way the thumb points, z the back of the hand). Blades
## and shields are drawn that way already; a bow stands across the fist, a crossbow points past the fingers, a book lies
## open on the palm.
static func grip(name: String) -> Basis:
	if name.begins_with("bow"):
		return Basis(Vector3(-1, 0, 0), Vector3(0, 0, 1), Vector3(0, 1, 0))
	if name.to_lower().contains("crossbow"):
		return Basis(Vector3(0, 0, -1), Vector3(0, 1, 0), Vector3(1, 0, 0))
	if name.contains("book"):
		return Basis(Vector3(0, -1, 0), Vector3(-1, 0, 0), Vector3(0, 0, -1))
	return Basis.IDENTITY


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


## Which of a piece's kin stands at this spot: the same one every time for the same place and turn (a room of a gate,
## say), never by the rules' dice. A piece with no kin is itself.
static func kin(name: String, at: Vector3, turn := 0) -> String:
	var own := str(OWN_OF.get(name, name.trim_prefix("own/")))
	if not KIN.has(own):
		return name
	var of: Array = KIN[own]
	return "own/" + str(of[posmod(hash([Vector3i((at * 40.0).round()), turn]), of.size())])


static func _prop_path(name: String) -> String:
	if OWN_OF.has(name):
		return OWN + str(OWN_OF[name]) + ".glb"
	if name.begins_with("own/"):   # a model of ours that never had a pack piece before it
		return OWN + name.substr(4) + ".glb"
	return OWN + name + ".glb"


## How tall a prop is as built.
static func tall(name: String) -> float:
	var n := prop(name)
	if n == null:
		return 0.0
	var lo := INF
	var hi := -INF
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		var a: AABB = mi.transform * mi.mesh.get_aabb()
		lo = minf(lo, a.position.y)
		hi = maxf(hi, a.end.y)
	n.free()
	return hi - lo


## The first mesh of a prop, for floors laid as one MultiMesh.
static func prop_mesh(name: String) -> Mesh:
	var n := prop(name)
	if n == null:
		return null
	var mis := n.find_children("*", "MeshInstance3D", true, false)
	var m: Mesh = mis[0].mesh if mis.size() > 0 else null
	n.free()
	return m
