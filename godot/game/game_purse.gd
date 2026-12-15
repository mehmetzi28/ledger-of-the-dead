# Translated from src/game-purse.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePurse
extends RefCounted

static var PURSE_ON = null
static var PURSE_VAL = null
static var PS_SHARD_G = null
static var PS_ORE_K = null
static var PS_ORE_MAX = null
static var PS_LENS_RP = null
static var PS_LENS_WK = null
static var PS_DRILL = null
static var PS_TRAP_G = null
static var PS_DOOR = null
static var PS_FERT = null
static var PS_REST = null
static var PS_RUB = null
static var PS_CHARM_K = null
static var PS_CLOTH = null
static var PS_PLATE = null
static var PS_SALT_DUST = null
static var PS_SALT_LV = null
static var PS_CUT = null
static var PS_SPELL = null
static var PS_FELL = null
static var PS_HF_K = null
static var PS_HF_FREE = null
static var PS_AB_N = null
static var PS_AB_G = null
static var PS_DV_N = null
static var PS_DV_G = null
static var PS_SEAL_G = null
static var PS_DV_ROAD = null
static var PS_DV_TRAP = null
static var PS_DV_RP = null
static var PS_BAND_TOK = null
static var RS_COST2 = null
static var PS_CUR_NAME = null
static var PS_VIL_NODE = null
static var PURSE_CV = null
static var PS_CV_IDS = null
static var ABYSS_LINE = null
static var PURSE = null

static func _top():
	PURSE_ON = true
	PURSE_VAL = {"gold": 1.0, "dust": 10.0, "shards": 300.0, "tok": 150.0, "ess": 100.0, "spirits": 150.0, "rp": 100.0, "parts": 500.0, "ore": 120.0, "salt": 80.0, "troC": 180.0, "heart": 1200.0, "seal": 300.0, "abyss": 2500.0}
	PS_SHARD_G = 1500.0
	PS_ORE_K = 0.4
	PS_ORE_MAX = 2.0
	PS_LENS_RP = 2.0
	PS_LENS_WK = 20.0
	PS_DRILL = 8.0
	PS_TRAP_G = 200.0
	PS_DOOR = 5.0
	PS_FERT = 3.0
	PS_REST = 3.0
	PS_RUB = 0.25
	PS_CHARM_K = 3.0
	PS_CLOTH = 2.0
	PS_PLATE = 1.0
	PS_SALT_DUST = 50.0
	PS_SALT_LV = 3.0
	PS_CUT = 2.0
	PS_SPELL = 2.0
	PS_FELL = 0.5
	PS_HF_K = 0.7
	PS_HF_FREE = 3.0
	PS_AB_N = 6.0
	PS_AB_G = 3000.0
	PS_DV_N = 4.0
	PS_DV_G = 1500.0
	PS_SEAL_G = 600.0
	PS_DV_ROAD = 10.0
	PS_DV_TRAP = 0.5
	PS_DV_RP = 5.0
	PS_BAND_TOK = {"robbers": 1.0, "hunters": 2.0, "thieves": 2.0, "templars": 3.0, "delvers": 3.0}
	RS_COST2 = {"lens": ["shards", 20.0], "drills": ["tok", 30.0], "wells": ["ess", 40.0], "salted": ["salt", 5.0]}
	PS_CUR_NAME = {"shards": "Rift Shards", "tok": "Pit tokens", "ess": "Soul Essence", "salt": "grain-salt"}
	PS_VIL_NODE = {"vm": "mill", "vg": "grey", "va": "aldric"}
	var _f1 = func():
		return (J.eq(J.typeof_global("RIFT_ON"), "undefined") if J.t(J.eq(J.typeof_global("RIFT_ON"), "undefined")) else J.get_global("RIFT_ON"))
	var _f2 = func():
		var _f3 = func(a = null, k = null):
			return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
		return J.ge(J.mc_reduce(PS_TROC(), _f3, 0.0), 10.0)
	var _f4 = func():
		return (L_GamePit.PIT_ON if J.t((not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined"))) else (not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")))
	var _f5 = func():
		return J.ge(psShards(), 3.0)
	var _f6 = func():
		return L_GameSpirit.SPIRIT_ON
	var _f7 = func():
		return (not not J.t(psHeart()))
	var _f8 = func():
		var _t9 = ((not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) if (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON)) else L_GameWorkshop.CONS_ON)
		return (L_GamePit.PIT_ON if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
	var _f10 = func():
		var _t11 = J.ge(psTok(), 4.0)
		return ((not not J.t(psPartKind())) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
	var _f12 = func():
		return (L_GameSpirit.SPIRIT_ON if (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)) else L_GameMap.MAP_ON)
	var _f13 = func():
		var _t14 = J.ge(psEss(), 3.0)
		return (J.lt(psOre(), L_GameRoads.ORE_HOLD) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
	var _f15 = func():
		return (L_GameVillages.VIL_ON if J.t((not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")))
	var _f16 = func():
		var _t17 = J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 50.0)
		return (J.lt(psSalt(), L_GameVillages.VIL_SALT_MAX) if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else _t17)
	var _f18 = func():
		return (not (L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)))
	var _f19 = func():
		return J.ge(J.g(L_GameData.S, "gold"), PS_SEAL_G)
	PURSE_CV = {"shard": {"give": ["shards", 5.0], "take": ["troC", 10.0], "name": "5 Rift Shards", "tk": "10 trophies of gate C or deeper", "on": _f1, "can": _f2}, "tok": {"give": ["tok", 5.0], "take": ["shards", 3.0], "name": "5 Pit tokens", "tk": "3 Rift Shards", "on": _f4, "can": _f5}, "ess": {"give": ["ess", 10.0], "take": ["heart", 1.0], "name": "10 Soul Essence", "tk": "1 spare boss heart", "on": _f6, "can": _f7}, "part": {"give": ["parts", 1.0], "take": ["tok", 4.0], "name": "A construct part", "tk": "4 Pit tokens", "on": _f8, "can": _f10}, "ore": {"give": ["ore", 2.0], "take": ["ess", 3.0], "name": "2 lumps of ore", "tk": "3 Soul Essence", "on": _f12, "can": _f13}, "salt": {"give": ["salt", 5.0], "take": ["dust", 50.0], "name": "5 sacks of grain-salt", "tk": "50 bone dust", "on": _f15, "can": _f16}, "seal": {"give": ["seal", 1.0], "take": ["gold", PS_SEAL_G], "name": "A delver's seal", "tk": (J.s(PS_SEAL_G) + " gold"), "on": _f18, "can": _f19}}
	PS_CV_IDS = J.call_static("Object", "keys", [PURSE_CV])
	var _f20 = func():
		for s in J.iter(L_GameBossKits.WARDEN_SIG):
			var k_1 = ("a:" + J.s(s))
			if not J.t(J.gi(L_GameSkillsMarket.TROPHY, k_1)):
				J.si(L_GameSkillsMarket.TROPHY, k_1, {"name": (("Abyssal " + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, s), "name"))) + " Shard"), "value": (PURSE_VAL.get("abyss") if PURSE_VAL is Dictionary else J.g(PURSE_VAL, "abyss")), "ico": "wraith", "rankI": 5.0, "gate": null, "role": "vanguard"})
				pass
			pass
	J.fcall(_f20, [])
	ABYSS_LINE = J.data("game_purse", "ABYSS_LINE")
	var _f21 = func():
		return J.bor(J.g(L_GameData.S, "gold"), 0.0)
	var _f22 = func():
		return J.bor((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), 0.0)
	var _f23 = func():
		return (J.eq(J.typeof_global("RIFT_ON"), "undefined") if J.t(J.eq(J.typeof_global("RIFT_ON"), "undefined")) else J.get_global("RIFT_ON"))
	var _f24 = func():
		return (L_GamePit.PIT_ON if J.t((not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined"))) else (not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")))
	var _f25 = func():
		return L_GameSpirit.SPIRIT_ON
	var _f26 = func():
		return L_GameSpirit.SPIRIT_ON
	var _f27 = func():
		return J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0)
	var _f28 = func():
		return L_GameResearch.RESEARCH_ON
	var _f29 = func():
		return L_GameWorkshop.CONS_ON
	var _f30 = func():
		return L_GameMap.MAP_ON
	var _f31 = func():
		return (L_GameVillages.VIL_ON if J.t((not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")))
	PURSE = [{"k": "gold", "name": "Gold", "held": _f21, "src": [["kills, vaults and trophies", "market", "sellTrophy"], ["bounties and the Board", "board", "claimBounty"], ["sieges and raids", "siege", "siegeWon"]], "sink": [["buildings and upkeep", "town", "build"], ["temper and heart-forging", "forge", "temper"], ["headstones and awakening", "memorial", "carveHead"]]}, {"k": "dust", "name": "Bone dust", "held": _f22, "src": [["salvage", "market", "salvage"], ["the black market", "market", "bmTrade"], ["Harvest orders", "board", "orders"]], "sink": [["re-rolls", "forge", "enchant"], ["Bone Meal", "garden", "fertilize"], ["grain-salt at the Embalmery", "purse", "psSaltMake"]]}, {"k": "shards", "name": "Rift Shards", "held": J.fv(psShards), "on": _f23, "src": J.data("game_purse", "PURSE[2].src"), "sink": [["sigils and attunement", "rift", "unlockSigil"], ["Shard temper at the Forge", "forge", "psTemperSpend"], ["the Library's lens", "research", "psLens"], ["Shard Lenses", "research", "rsLearn2"]]}, {"k": "tok", "name": "Pit tokens", "held": J.fv(psTok), "on": _f24, "src": [["ladder wins and the tournament", "pit", "pitFight"], ["a crypt raid repelled", "crypt", "psRepelled"], ["a village champion beaten", "pit", "psVillageChamp"], ["the black market", "purse", "psCv"]], "sink": [["trait rerolls and champions' bodies", "pit", "pitReroll"], ["a Drill at the Charnel Yard", "purse", "psDrill"], ["a crypt trap at half the gold", "crypt", "psTrap"], ["Pit Drills", "research", "rsLearn2"]]}, {"k": "ess", "name": "Soul Essence", "held": J.fv(psEss), "on": _f25, "src": J.data("game_purse", "PURSE[4].src"), "sink": [["sockets, wisps and boss calls", "spirits", "bossCall"], ["a Soul at the boss's door", "purse", "psDoor"], ["essence in the garden", "garden", "psFert"], ["Essence Wells", "research", "rsLearn2"]]}, {"k": "spirits", "name": "Spirits", "held": J.fv(psSpiritN), "on": _f26, "src": [["failed raises", "spirits", "spiritFrom"], ["boss calls", "spirits", "bossCall"], ["the crypt's shrine reads them", "crypt", "crSim"]], "sink": [["spells, sockets and wisps", "spirits", "spellSlot"], ["laid to rest at the Memorial", "memorial", "psRest"], ["headstone rubbing", "memorial", "psRub"]]}, {"k": "rp", "name": "Research points", "held": _f27, "on": _f28, "src": [["study, pages and apprentices", "research", "rsStudy"], ["the tournament and delvers", "purse", "psTour"], ["a nemesis avenged", "nemesis", "psNemesis"], ["the Library's lens", "research", "psLens"]], "sink": [["the research tree", "research", "rsLearn"]]}, {"k": "parts", "name": "Construct parts", "held": J.fv(psPartN), "on": _f29, "src": [["an Embalmery body, or trophies", "workshop", "sewPart"], ["a Pit champion's body cut up", "pit", "psCut"], ["the black market", "purse", "psCv"]], "sink": [["constructs", "workshop", "buildCons"], ["charm stock", "army", "craftCharm"], ["banner cloth", "purse", "psCloth"]]}, {"k": "ore", "name": "Ore", "held": J.fv(psOre), "on": _f30, "src": [["the Old Iron Mine and Greyhollow", "map", "mapGo"], ["crypt lockbreakers repelled", "crypt", "psRepelled"], ["expeditions to the Iron Orchard", "exp", "psOrchard"], ["the black market", "purse", "psCv"]], "sink": [["the heartforging discount", "forge", "heartforge"], ["Ore temper at the Forge", "forge", "psTemperSpend"], ["plates for a construct", "workshop", "repairCons"]]}, {"k": "salt", "name": "Grain-salt", "held": J.fv(psSalt), "on": _f31, "src": [["Miller's Ford", "villages", "vilAct"], ["the Embalmery at level 3", "purse", "psSaltMake"], ["the black market", "purse", "psCv"]], "sink": [["keeps a dug body through a dawn", "map", "vilSalt"], ["salt in the garden", "garden", "psFert"], ["Salted Roads", "research", "rsLearn2"]]}, {"k": "abyss", "name": "Abyssal trophies", "held": J.fv(psAbyss), "src": [["abyssal wardens, Tower floor 101+", "tower", "psAbyssDrop"]], "sink": [["an abyssal piece at the Forge", "forge", "psAbyssForge"], ["the market", "market", "sellTrophy"]]}, {"k": "seal", "name": "Delver seals", "held": J.fv(psSeals), "src": [["delver heroes repelled", "crypt", "crRepelled"], ["the black market (crypt shut)", "purse", "psCv"]], "sink": [["a Delver piece at the Forge", "forge", "psDvForge"], ["brewing", "market", "brew"]]}]
	var _f32 = func():
		var _t33 = (PURSE_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 12.0) if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else _t33)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "purse", "t": "The Purse", "m": "Rift Shards, Pit tokens, Soul Essence, spirits, parts, ore and grain-salt each pay for things outside their home: the Forge's temper, the Library's lens, the Yard's drill, the crypt's traps, the garden and more. The Purse page in the Ledger lists every source and every sink.", "when": _f32})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["purse"] = ["sys", "purse"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "purse", ["sys", "purse"])

static func pOn():
	return ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON)) else PURSE_ON)

static func psSt():
	if not J.t((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))):
		if L_GameData.S is Dictionary: L_GameData.S["purse"] = {}
		else: J.sk(L_GameData.S, "purse", {})
		pass
	return (L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))

static func psShards():
	return (L_GameRift.riftShards() if (J.eq(J.typeof_global("RIFT_ON"), "undefined") or J.t(J.get_global("RIFT_ON"))) else 0.0)

static func psTok():
	return J.bor((J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok") if J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) else (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))), 0.0)

static func psEss():
	return J.bor((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 0.0)

static func psSpiritN():
	var _f1 = func(a = null, b = null):
		return J.add(a, J.bor(b, 0.0))
	return J.mc_reduce(J.call_static("Object", "values", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1, 0.0)

static func psOre():
	return J.bor((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))), 0.0)

static func psSalt():
	return J.bor((J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt") if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))), 0.0)

static func psPartN():
	var _f1 = func(a = null, b = null):
		return J.add(a, J.bor(b, 0.0))
	return J.mc_reduce(J.call_static("Object", "values", [((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {})]), _f1, 0.0)

static func psAbyss():
	var _f1 = func(k = null):
		return J.mc_startsWith(k, "a:")
	var _f2 = func(a = null, k_1 = null):
		return J.add(a, J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1), 0.0))
	return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f2, 0.0)

static func psSeals():
	var _f1 = func(k = null):
		return J.mc_startsWith(k, "d:")
	var _f2 = func(a = null, k_1 = null):
		return J.add(a, J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1), 0.0))
	return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f2, 0.0)

static func psAddTok(n = null):
	if (((not J.t(pOn()) or not J.gt(n, 0.0)) or J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) or not (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))):
		return 0.0
		pass
	var P_ = L_GamePit.pitSt()
	if P_ is Dictionary: P_["tok"] = J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), n)
	else: J.sk(P_, "tok", J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), n))
	L_GamePlayer.tally("psTok", n)
	return n

static func psAddShards(n = null, why = null):
	if ((not J.t(pOn()) or not J.gt(n, 0.0)) or ((not J.eq(J.typeof_global("RIFT_ON"), "undefined")) and not J.t(J.get_global("RIFT_ON")))):
		return 0.0
		pass
	L_GamePlayer.tally("psShards", n)
	return L_GameRift.gainShards(n, (why if (why is Array or why is Dictionary or (why and why == why)) else "the purse"))

static func psAddOre(n = null):
	if ((not J.t(pOn()) or not J.gt(n, 0.0)) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		return 0.0
		pass
	var M = L_GameMap.mapSt()
	var was = J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0)
	if M is Dictionary: M["ore"] = J.m_min_v([L_GameRoads.ORE_HOLD, J.add(was, n)])
	else: J.sk(M, "ore", J.m_min_v([L_GameRoads.ORE_HOLD, J.add(was, n)]))
	L_GamePlayer.tally("psOre", (J.n((M.get("ore") if M is Dictionary else J.g(M, "ore"))) - J.n(was)))
	return (J.n((M.get("ore") if M is Dictionary else J.g(M, "ore"))) - J.n(was))

static func psAddEss(n = null):
	if ((not J.t(pOn()) or not J.gt(n, 0.0)) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))):
		return 0.0
		pass
	if L_GameData.S is Dictionary: L_GameData.S["essence"] = J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), n)
	else: J.sk(L_GameData.S, "essence", J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), n))
	L_GamePlayer.tally("essence", n)
	L_GamePlayer.tally("psEss", n)
	return n

static func psAddSalt(n = null):
	if (((not J.t(pOn()) or not J.gt(n, 0.0)) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return 0.0
		pass
	var s = L_GameVillages.vilAll()
	var was = J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0)
	if s is Dictionary: s["salt"] = J.m_min_v([L_GameVillages.VIL_SALT_MAX, J.add(was, n)])
	else: J.sk(s, "salt", J.m_min_v([L_GameVillages.VIL_SALT_MAX, J.add(was, n)]))
	return (J.n((s.get("salt") if s is Dictionary else J.g(s, "salt"))) - J.n(was))

static func psRP(n = null):
	return (L_GameResearch.rsGain(n, "purse") if J.t(pOn()) else 0.0)

static func psRepelled(L_ = null, band = null, res = null):
	if not J.t(pOn()):
		return null
		pass
	var got = []
	var t = psAddTok(J.bor(J.gi(PS_BAND_TOK, band), 0.0))
	if (t is Array or t is Dictionary or (t and t == t)):
		J.mc_push(got, ((J.s(t) + " Pit token") + ("s" if J.gt(t, 1.0) else "")))
		pass
	if (band is String and band == "delvers"):
		var s = psAddShards(2.0, "delvers repelled")
		if (s is Array or s is Dictionary or (s and s == s)):
			J.mc_push(got, (J.s(s) + " Rift Shards"))
			pass
		var r = psRP(J.add(5.0, (PS_DV_RP if J.ge(psDvN(), 3.0) else 0.0)))
		if (r is Array or r is Dictionary or (r and r == r)):
			J.mc_push(got, (J.s(r) + " research points"))
			pass
		if J.ge(psDvN(), 3.0):
			var k = ("d:" + J.s(J.gi(["Paladin", "Ranger", "Priest", "Rogue"], J.mod(L_GameRivalTrials.dayHash((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), 213.0), 4.0))))
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), 1.0))
			J.mc_push(got, ("a " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "name"))))
			pass
		pass
	var _f1 = func(u = null):
		return (u.get("lock") if u is Dictionary else J.g(u, "lock"))
	if J.mc_some((res.get("fallen") if res is Dictionary else J.g(res, "fallen")), _f1):
		var o = psAddOre(1.0)
		if (o is Array or o is Dictionary or (o and o == o)):
			J.mc_push(got, "a lump of ore")
			pass
		pass
	if J.t((float(got.size()) if got is Array else J.length_(got))):
		if L_ is Dictionary: L_["ps"] = J.mc_join(got, ", ")
		else: J.sk(L_, "ps", J.mc_join(got, ", "))
		pass

static func psNemesis(n = null):
	if not J.t(pOn()):
		return null
		pass
	psRP(3.0)
	if J.ge((n.get("g") if n is Dictionary else J.g(n, "g")), 5.0):
		psAddShards(3.0, "it walked through the folds")
		pass

static func psVillageChamp():
	return psAddTok(2.0)

static func psTour():
	if not J.t(pOn()):
		return ""
		pass
	psRP(5.0)
	if ((not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) and (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))):
		var P_ = L_GamePit.pitSt()
		if P_ is Dictionary: P_["hfl"] = 1.0
		else: J.sk(P_, "hfl", 1.0)
		pass
	return " +5 research points, and a heartforged line waits for a piece of yours."

static func psOrchard(x = null):
	if not J.t(pOn()):
		return 0.0
		pass
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	return (psAddOre(J.bor((x.get("won") if x is Dictionary else J.g(x, "won")), 0.0)) if (((t is Array or t is Dictionary or (t and t == t)) and J.eq(L_GameExp.tDi(t), 4.0)) and J.t((x.get("won") if x is Dictionary else J.g(x, "won")))) else 0.0)

static func psFellSouls(r = null):
	return (J.m_floor((J.bor((r.get("souls") if r is Dictionary else J.g(r, "souls")), 0.0) * J.n(PS_FELL))) if (((J.t(pOn()) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) and J.eq(L_GamePantheon.faithOf(), "choir")) and J.ge(L_GamePantheon.faithRank("choir"), 5.0)) else 0.0)

static func psSpellsKept(r = null, fell = null):
	if (((not J.t(pOn()) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) or (fell is Array or fell is Dictionary or (fell and fell == fell))) or J.t((r.get("spX") if r is Dictionary else J.g(r, "spX")))):
		return 0.0
		pass
	var n = J.m_floor(J.div(J.length_(L_GameSpirit.spellsL()), J.n(PS_SPELL)))
	return (psAddEss(n) if J.gt(n, 0.0) else 0.0)

static func psSaltWhy():
	if not J.t(pOn()):
		return "off"
		pass
	if (J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined") or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if J.lt(L_GamePhasesTown.bl("embalm"), PS_SALT_LV):
		return (("Needs the Embalmery at level " + J.s(PS_SALT_LV)) + ".")
		pass
	if J.ge(psSalt(), L_GameVillages.VIL_SALT_MAX):
		return "You hold all the salt you can carry."
		pass
	if J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), PS_SALT_DUST):
		return (("Needs " + J.s(PS_SALT_DUST)) + " bone dust.")
		pass
	return ""

static func psSaltMake():
	if J.t(psSaltWhy()):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("dust") if _o1 is Dictionary else J.g(_o1, "dust"))) - J.n(PS_SALT_DUST))
	if _o1 is Dictionary: _o1["dust"] = _t2
	else: J.sk(_o1, "dust", _t2)
	psAddSalt(1.0)
	L_GamePlayer.tally("psSaltMade")
	return true

static func psShardTemper(it = null):
	return J.m_max_v([1.0, J.m_ceil(J.div(J.n(L_GamePhasesTown.temperCost(it)), J.n(PS_SHARD_G)))])

static func psTemperWhy(it = null, pay = null):
	if not J.t(pOn()):
		return "off"
		pass
	if (pay is String and pay == "s"):
		if ((not J.eq(J.typeof_global("RIFT_ON"), "undefined")) and not J.t(J.get_global("RIFT_ON"))):
			return "off"
			pass
		if J.eq((J.g((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse")), "st") if J.t((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))) else (L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
			return "One Shard temper a day."
			pass
		if J.lt(psShards(), psShardTemper(it)):
			return (("Needs " + J.s(psShardTemper(it))) + " Rift Shards.")
			pass
		return ""
		pass
	if (pay is String and pay == "o"):
		if not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)):
			return "off"
			pass
		if J.lt(psOre(), 1.0):
			return "Needs ore."
			pass
		return ""
		pass
	return "off"

static func psOreUse():
	return J.m_min_v([PS_ORE_MAX, psOre()])

static func psOreGold(c = null):
	return J.m_round((J.n(c) * (1.0 - (J.n(PS_ORE_K) * J.n(psOreUse())))))

static func psTemperPay(it = null, c = null, pay = null):
	if (not (pay is Array or pay is Dictionary or (pay and pay == pay)) or (pay is String and pay == "g")):
		return c
		pass
	if J.t(psTemperWhy(it, pay)):
		return (-1.0)
		pass
	if (pay is String and pay == "s"):
		return 0.0
		pass
	return psOreGold(c)

static func psTemperSpend(it = null, pay = null):
	if (pay is String and pay == "s"):
		var n = psShardTemper(it)
		var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
		var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(n))
		if _o1 is Dictionary: _o1["shards"] = _t2
		else: J.sk(_o1, "shards", _t2)
		var _o3 = psSt()
		var _t4 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		if _o3 is Dictionary: _o3["d"] = _t4
		else: J.sk(_o3, "d", _t4)
		J.sk((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse")), "st", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePlayer.tally("psShardTemper")
		L_GamePlayer.tally("psShardsOut", n)
		pass
	else:
		if (pay is String and pay == "o"):
			var n_1 = psOreUse()
			var _o5 = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
			var _t6 = (J.n((_o5.get("ore") if _o5 is Dictionary else J.g(_o5, "ore"))) - J.n(n_1))
			if _o5 is Dictionary: _o5["ore"] = _t6
			else: J.sk(_o5, "ore", _t6)
			if not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")):
				J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")
				pass
			L_GamePlayer.tally("psOreTemper")
			L_GamePlayer.tally("psOreOut", n_1)
			pass

static func psLensLeft():
	var P_ = ((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse")) if J.t((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))) else {})
	return (J.m_max_v([0.0, (J.n(PS_LENS_WK) - J.bor((P_.get("ln") if P_ is Dictionary else J.g(P_, "ln")), 0.0))]) if J.eq((P_.get("lw") if P_ is Dictionary else J.g(P_, "lw")), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else PS_LENS_WK)

static func psLensWhy(n = null):
	if ((not J.t(pOn()) or not (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON))) or ((not J.eq(J.typeof_global("RIFT_ON"), "undefined")) and not J.t(J.get_global("RIFT_ON")))):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.ge(L_GamePhasesTown.bl("library"), 1.0):
		return "Needs the Library."
		pass
	n = J.bor(n, 0.0)
	if J.lt(n, 1.0):
		return "Nothing to grind."
		pass
	if J.lt(psLensLeft(), n):
		return (((("The lens takes " + J.s(PS_LENS_WK)) + " shards a week (") + J.s(psLensLeft())) + " left).")
		pass
	if J.lt(psShards(), n):
		return (("Needs " + J.s(n)) + " Rift Shards.")
		pass
	return ""

static func psLens(n = null):
	n = J.bor(n, 0.0)
	if J.t(psLensWhy(n)):
		return 0.0
		pass
	var P_ = psSt()
	var w = L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if (not J.eq((P_.get("lw") if P_ is Dictionary else J.g(P_, "lw")), w)):
		if P_ is Dictionary: P_["lw"] = w
		else: J.sk(P_, "lw", w)
		if P_ is Dictionary: P_["ln"] = 0.0
		else: J.sk(P_, "ln", 0.0)
		pass
	var _o1 = P_
	var _t2 = J.add((_o1.get("ln") if _o1 is Dictionary else J.g(_o1, "ln")), n)
	if _o1 is Dictionary: _o1["ln"] = _t2
	else: J.sk(_o1, "ln", _t2)
	var _o3 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
	var _t4 = (J.n((_o3.get("shards") if _o3 is Dictionary else J.g(_o3, "shards"))) - J.n(n))
	if _o3 is Dictionary: _o3["shards"] = _t4
	else: J.sk(_o3, "shards", _t4)
	L_GamePlayer.tally("psShardsOut", n)
	L_GamePlayer.tally("psLens", n)
	return L_GameResearch.rsGain((J.n(n) * J.n(PS_LENS_RP)), "lens")

static func psTrain(m = null, times = null, lv = null):
	var _f1 = func(x = null):
		return (x.get("lvl") if x is Dictionary else J.g(x, "lvl"))
	var top = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))]))
	if not (top is Array or top is Dictionary or (top and top == top)):
		return 0.0
		pass
	var k = (J.n(L_GameTown2.YARD_XP) * J.m_max_v([1.0, (lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else L_GamePhasesTown.bl("yard"))]))
	var cap = (J.n(top) - J.n((0.0 if J.t(L_GameTown2.hasSpec("yard", 3.0, "b")) else L_GameTown2.YARD_GAP)))
	var ups = 0.0
	var t = 0.0
	var _first2 = true
	while true:
		if not _first2:
			t = J.n(t) + 1.0
			pass
		_first2 = false
		if not (J.lt(t, times)):
			break
		var gain = J.m_round((J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) * J.n(k)))
		while ((J.gt(gain, 0.0) and J.lt((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), cap)) and J.lt((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))):
			var step = J.m_min_v([gain, J.m_max_v([1.0, (J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) - J.n((m.get("xp") if m is Dictionary else J.g(m, "xp"))))])])
			gain = (J.n(gain) - J.n(step))
			ups = J.add(ups, L_GamePlayer.minionXp(m, step))
			pass
		pass
	return ups

static func psDrillWhy(uid = null):
	if ((not J.t(pOn()) or J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) or not (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.ge(L_GamePhasesTown.bl("yard"), 1.0):
		return "Needs the Charnel Yard."
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return "Only a Reserve minion drills."
		pass
	if J.lt(psTok(), PS_DRILL):
		return (("It takes " + J.s(PS_DRILL)) + " Pit tokens.")
		pass
	var _f2 = func(x_1 = null):
		return (x_1.get("lvl") if x_1 is Dictionary else J.g(x_1, "lvl"))
	var top = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))]))
	if J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), (J.n(top) - J.n((0.0 if J.t(L_GameTown2.hasSpec("yard", 3.0, "b")) else L_GameTown2.YARD_GAP)))):
		return "Already as trained as the Yard allows."
		pass
	return ""

static func psDrill(uid = null):
	if J.t(psDrillWhy(uid)):
		return 0.0
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f1)
	var _o2 = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
	var _t3 = (J.n((_o2.get("tok") if _o2 is Dictionary else J.g(_o2, "tok"))) - J.n(PS_DRILL))
	if _o2 is Dictionary: _o2["tok"] = _t3
	else: J.sk(_o2, "tok", _t3)
	L_GamePlayer.tally("psDrill")
	L_GamePlayer.tally("psTokOut", PS_DRILL)
	return psTrain(m, 2.0, L_GamePhasesTown.BUILD_MAX)

static func psPitDrills():
	if (((not J.t(pOn()) or not J.t(L_GameResearch.rsHas("drills"))) or not J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) or not J.call_static("Array", "isArray", [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du")])):
		return 0.0
		pass
	var _d1 = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du")
	var d = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var u = J.slice(_d1, 1.0)
	J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du")
	if J.lt(d, (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)):
		return 0.0
		pass
	var ups = 0.0
	for uid in J.iter(u):
		var _f2 = func(x = null):
			return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
		var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			ups = J.add(ups, psTrain(m, 1.0))
			pass
		pass
	return ups

static func psPitFought(uids = null):
	if (not J.t(pOn()) or not J.t(L_GameResearch.rsHas("drills"))):
		return null
		pass
	var _f1 = func(id = null):
		var _f2 = func(m = null):
			return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), id)
		return J.mc_some(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
	var u = J.mc_filter(uids, _f1)
	if J.t((float(u.size()) if u is Array else J.length_(u))):
		J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du", J.mc_concat([(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))], u))
		pass

static func psTrapTok(T_ = null):
	return J.m_max_v([1.0, J.m_ceil(J.div(J.n((T_.get("g") if T_ is Dictionary else J.g(T_, "g"))), J.n(PS_TRAP_G)))])

static func psTrapWhy(i = null, k = null):
	if ((not J.t(pOn()) or J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) or not (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))):
		return "off"
		pass
	var T_ = J.gi(L_GameCrypt.CR_TRAP, k)
	if not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)):
		return "No such trap."
		pass
	var s = J.g(L_GameData.S, "gold")
	var _o1 = L_GameData.S
	var _t2 = J.add(J.g(_o1, "gold"), J.m_ceil(J.div(J.n((T_.get("g") if T_ is Dictionary else J.g(T_, "g"))), 2.0)))
	J.sk_acc(_o1, "gold", _t2)
	var w = L_GameCrypt.crTrapWhy(i, k)
	J.sk_acc(L_GameData.S, "gold", s)
	if (w is Array or w is Dictionary or (w and w == w)):
		return w
		pass
	if J.lt(psTok(), psTrapTok(T_)):
		return (("Needs " + J.s(psTrapTok(T_))) + " Pit tokens.")
		pass
	return ""

static func psTrap(i = null, k = null):
	if J.t(psTrapWhy(i, k)):
		return false
		pass
	var T_ = J.gi(L_GameCrypt.CR_TRAP, k)
	var n = psTrapTok(T_)
	var _o1 = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
	var _t2 = (J.n((_o1.get("tok") if _o1 is Dictionary else J.g(_o1, "tok"))) - J.n(n))
	if _o1 is Dictionary: _o1["tok"] = _t2
	else: J.sk(_o1, "tok", _t2)
	var _o3 = L_GameData.S
	var _t4 = J.add(J.g(_o3, "gold"), J.m_ceil(J.div(J.n((T_.get("g") if T_ is Dictionary else J.g(T_, "g"))), 2.0)))
	J.sk_acc(_o3, "gold", _t4)
	if not J.t(L_GameCrypt.crTrap(i, k)):
		var _o5 = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
		var _t6 = J.add((_o5.get("tok") if _o5 is Dictionary else J.g(_o5, "tok")), n)
		if _o5 is Dictionary: _o5["tok"] = _t6
		else: J.sk(_o5, "tok", _t6)
		var _o7 = L_GameData.S
		var _t8 = (J.n(J.g(_o7, "gold")) - J.m_ceil(J.div(J.n((T_.get("g") if T_ is Dictionary else J.g(T_, "g"))), 2.0)))
		J.sk_acc(_o7, "gold", _t8)
		return false
		pass
	L_GamePlayer.tally("psTrap")
	L_GamePlayer.tally("psTokOut", n)
	return true

static func psDoorWhy():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not J.t(pOn()) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))):
		return "off"
		pass
	if (not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return "Only in battle."
		pass
	if (((((J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) or J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) or J.t((r.get("site") if r is Dictionary else J.g(r, "site")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or (not J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)))):
		return "Only at a gate's boss room."
		pass
	if J.t((r.get("psDoor") if r is Dictionary else J.g(r, "psDoor"))):
		return "Once a run."
		pass
	if J.lt(psEss(), PS_DOOR):
		return (("It takes " + J.s(PS_DOOR)) + " Soul Essence.")
		pass
	if J.ge(J.bor((r.get("souls") if r is Dictionary else J.g(r, "souls")), 0.0), L_GamePantheon.soulCap()):
		return "You carry all the Souls you can."
		pass
	return ""

static func psDoor():
	if J.t(psDoorWhy()):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("essence") if _o1 is Dictionary else J.g(_o1, "essence"))) - J.n(PS_DOOR))
	if _o1 is Dictionary: _o1["essence"] = _t2
	else: J.sk(_o1, "essence", _t2)
	if not J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))):
		J.del(L_GameData.S, "essence")
		pass
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "psDoor", 1.0)
	L_GamePhasesTown.gainSoul()
	L_GamePlayer.tally("psDoor")
	L_GamePlayer.tally("psEssOut", PS_DOOR)
	J.fcall(L_GameRuns.log_, [(("You pay " + J.s(PS_DOOR)) + " Soul Essence at the boss's door: a Soul comes with you."), "ok"])
	return true

static func psFertCan(p = null, k = null):
	var f = (((p.get("f") if p is Dictionary else J.g(p, "f")) if (p is Array or p is Dictionary or (p and p == p)) else p) if J.t(((p.get("f") if p is Dictionary else J.g(p, "f")) if (p is Array or p is Dictionary or (p and p == p)) else p)) else {})
	if not J.t(pOn()):
		return false
		pass
	if (k is String and k == "ess"):
		var _t1 = ((not J.t((f.get("ess") if f is Dictionary else J.g(f, "ess")))) if (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)) else L_GameSpirit.SPIRIT_ON)
		return (J.ge(psEss(), PS_FERT) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
		pass
	if (k is String and k == "gsalt"):
		var _t2 = (L_GameVillages.VIL_ON if J.t((not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")))
		var _t3 = (J.lt(J.bor((f.get("salt") if f is Dictionary else J.g(f, "salt")), 0.0), L_GameGarden.GARDEN_SALT_MAX) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.gt(psSalt(), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		pass
	return false

static func psFert(p = null, k = null):
	if (k is String and k == "ess"):
		var _o1 = L_GameData.S
		var _t2 = (J.n((_o1.get("essence") if _o1 is Dictionary else J.g(_o1, "essence"))) - J.n(PS_FERT))
		if _o1 is Dictionary: _o1["essence"] = _t2
		else: J.sk(_o1, "essence", _t2)
		if not J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))):
			J.del(L_GameData.S, "essence")
			pass
		J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "ess", 1.0)
		if p is Dictionary: p["d"] = (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0)
		else: J.sk(p, "d", (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0))
		L_GamePlayer.tally("psEssOut", PS_FERT)
		L_GamePlayer.tally("psFertEss")
		pass
	else:
		if (k is String and k == "gsalt"):
			var _o3 = (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))
			var _t4 = J.n((_o3.get("salt") if _o3 is Dictionary else J.g(_o3, "salt")))
			if _o3 is Dictionary: _o3["salt"] = _t4 + -1.0
			else: J.sk(_o3, "salt", _t4 + -1.0)
			if not J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt")):
				J.del((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt")
				pass
			J.sk((p.get("f") if p is Dictionary else J.g(p, "f")), "salt", (J.bor(J.g((p.get("f") if p is Dictionary else J.g(p, "f")), "salt"), 0.0) + 1.0))
			L_GamePlayer.tally("psGardenSalt")
			pass

static func psRestLeft():
	var P_ = ((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse")) if J.t((L_GameData.S.get("purse") if L_GameData.S is Dictionary else J.g(L_GameData.S, "purse"))) else {})
	return (J.m_max_v([0.0, (J.n(PS_REST) - J.bor((P_.get("rest") if P_ is Dictionary else J.g(P_, "rest")), 0.0))]) if J.eq((P_.get("d") if P_ is Dictionary else J.g(P_, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else PS_REST)

static func psRestWhy(k = null):
	if ((not J.t(pOn()) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) or not (L_GamePhyl.PHYL_ON is Array or L_GamePhyl.PHYL_ON is Dictionary or (L_GamePhyl.PHYL_ON and L_GamePhyl.PHYL_ON == L_GamePhyl.PHYL_ON))):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.gt(J.gi(((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}), k), 0.0):
		return "No such spirit banked."
		pass
	if J.lt(psRestLeft(), 1.0):
		return (J.s(PS_REST) + " spirits a day.")
		pass
	if not J.gt(L_GamePhyl.corr(), 0.0):
		return "Your corruption is already at 0."
		pass
	return ""

static func psRest(k = null):
	if J.t(psRestWhy(k)):
		return false
		pass
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	var P_ = psSt()
	if (not J.eq((P_.get("d") if P_ is Dictionary else J.g(P_, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		if P_ is Dictionary: P_["d"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(P_, "d", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		J.del(P_, "rest")
		pass
	if P_ is Dictionary: P_["rest"] = (J.bor((P_.get("rest") if P_ is Dictionary else J.g(P_, "rest")), 0.0) + 1.0)
	else: J.sk(P_, "rest", (J.bor((P_.get("rest") if P_ is Dictionary else J.g(P_, "rest")), 0.0) + 1.0))
	L_GamePhyl.corrAdd((-1.0), "a spirit laid to rest")
	L_GamePlayer.tally("psRest")
	return true

static func psRubKey(e = null):
	if ((not J.t(pOn()) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) or not (e is Array or e is Dictionary or (e and e == e))):
		return null
		pass
	var kind = ((e.get("kind") if e is Dictionary else J.g(e, "kind")) if J.t((e.get("kind") if e is Dictionary else J.g(e, "kind"))) else (e.get("name") if e is Dictionary else J.g(e, "name")))
	var _f1 = func(k = null):
		var _t2 = (L_GameSpirit.spiritParse(k) if J.t(J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0)) else J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0))
		return (J.eq(J.g(L_GameSpirit.spiritParse(k), "n"), kind) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t3 = J.mc_find(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func psRubCost(e = null):
	return J.m_round((J.n(L_GamePhasesTown.headCost(e)) * (1.0 - J.n(PS_RUB))))

static func psRub(i = null):
	var e = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), i)
	var k = psRubKey(e)
	if (((not (k is Array or k is Dictionary or (k and k == k)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.ge(J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0), L_GamePhasesTown.HEAD_TOP)) or J.lt(J.g(L_GameData.S, "gold"), psRubCost(e))):
		return false
		pass
	var c = psRubCost(e)
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	var _o4 = L_GameData.S
	var _t5 = (J.n(J.g(_o4, "gold")) - J.n(c))
	J.sk_acc(_o4, "gold", _t5)
	if e is Dictionary: e["hs"] = (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0)
	else: J.sk(e, "hs", (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0))
	L_GamePlayer.tally("headG", c)
	L_GamePlayer.tally("psRub")
	L_GamePantheon.deed("choir", 10.0)
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["carve"])
	return true

static func psCharmParts(name = null):
	return (J.m_min_v([J.m_ceil(J.div(J.n(L_GameArmy.CHARM_TROPHIES), J.n(PS_CHARM_K))), L_GameWorkshop.partsOf(name)]) if (J.t(pOn()) and (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))) else 0.0)

static func psCharmTro(name = null):
	return J.m_max_v([0.0, (J.n(L_GameArmy.CHARM_TROPHIES) - (J.n(PS_CHARM_K) * J.n(psCharmParts(name))))])

static func psClothWhy(id = null):
	if (not J.t(pOn()) or not (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	var B = J.gi(L_GameBrew.BREWS, id)
	if (not (B is Array or B is Dictionary or (B and B == B)) or (not J.eq((B.get("kind") if B is Dictionary else J.g(B, "kind")), "banner"))):
		return "No such banner."
		pass
	if J.ge(L_GameBrew.stashN(id), L_GameBrew.BREW_STASH):
		return "Your stash is full."
		pass
	if J.lt(psPartN(), PS_CLOTH):
		return (("Needs " + J.s(PS_CLOTH)) + " construct parts.")
		pass
	return ""

static func psCloth(id = null):
	if J.t(psClothWhy(id)):
		return false
		pass
	var n = PS_CLOTH
	var _f1 = func(a = null, b = null):
		return (J.n(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), b)) - J.n(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), a)))
	for k in J.iter(J.mc_sort(J.call_static("Object", "keys", [(L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))]), _f1)):
		while (J.gt(n, 0.0) and J.t(L_GameWorkshop.usePart(k))):
			n = J.n(n) + -1.0
			pass
		if not (n is Array or n is Dictionary or (n and n == n)):
			break
			pass
		pass
	if L_GameData.S is Dictionary: L_GameData.S["stash"] = ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {})
	else: J.sk(L_GameData.S, "stash", ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {}))
	J.si((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id, J.add(L_GameBrew.stashN(id), 1.0))
	L_GamePlayer.tally("psCloth")
	return true

static func psPlateCan(m = null):
	var _t1 = pOn()
	var _t2 = (L_GameMap.MAP_ON if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.ge(psOre(), PS_PLATE) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.gt(J.g(L_GameWorkshop.consRepairCost(m), "g"), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func psHave(k = null):
	return (psShards() if (k is String and k == "shards") else (psTok() if (k is String and k == "tok") else (psEss() if (k is String and k == "ess") else (psSalt() if (k is String and k == "salt") else 0.0))))

static func psSpend(k = null, n = null):
	if (k is String and k == "shards"):
		var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
		var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(n))
		if _o1 is Dictionary: _o1["shards"] = _t2
		else: J.sk(_o1, "shards", _t2)
		pass
	else:
		if (k is String and k == "tok"):
			var _o3 = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
			var _t4 = (J.n((_o3.get("tok") if _o3 is Dictionary else J.g(_o3, "tok"))) - J.n(n))
			if _o3 is Dictionary: _o3["tok"] = _t4
			else: J.sk(_o3, "tok", _t4)
			pass
		else:
			if (k is String and k == "ess"):
				var _o5 = L_GameData.S
				var _t6 = (J.n((_o5.get("essence") if _o5 is Dictionary else J.g(_o5, "essence"))) - J.n(n))
				if _o5 is Dictionary: _o5["essence"] = _t6
				else: J.sk(_o5, "essence", _t6)
				if not J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))):
					J.del(L_GameData.S, "essence")
					pass
				pass
			else:
				if (k is String and k == "salt"):
					var _o7 = (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))
					var _t8 = (J.n((_o7.get("salt") if _o7 is Dictionary else J.g(_o7, "salt"))) - J.n(n))
					if _o7 is Dictionary: _o7["salt"] = _t8
					else: J.sk(_o7, "salt", _t8)
					if not J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt")):
						J.del((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt")
						pass
					pass
	L_GamePlayer.tally((("ps" + ("Shards" if (k is String and k == "shards") else ("Tok" if (k is String and k == "tok") else ("Ess" if (k is String and k == "ess") else "Salt")))) + "Out"), n)

static func rsWhy2(id = null):
	var c = J.gi(RS_COST2, id)
	if not (c is Array or c is Dictionary or (c and c == c)):
		return ""
		pass
	if not (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON)):
		return "off"
		pass
	return ((((("Needs " + J.s((c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))) + " ") + J.s(J.gi(PS_CUR_NAME, (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))))) + ".") if J.lt(psHave((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0))) else "")

static func rsLearn2(id = null):
	var c = J.gi(RS_COST2, id)
	if (c is Array or c is Dictionary or (c and c == c)):
		psSpend((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))
		pass

static func rsRbOut():
	return (0.45 if (J.t(L_GameResearch.rsHas("lens")) and (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON))) else L_GameRift.RB_OUT)

static func rsLantern():
	return (1.0 if (J.t(L_GameResearch.rsHas("wells")) and (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON))) else 0.0)

static func rsBossCall():
	return (15.0 if (J.t(L_GameResearch.rsHas("wells")) and (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON))) else L_GameSpirit.BOSS_CALL)

static func rsSalted(id = null):
	return (1.0 if (((((J.t(L_GameResearch.rsHas("salted")) and (PURSE_ON is Array or PURSE_ON is Dictionary or (PURSE_ON and PURSE_ON == PURSE_ON))) and J.t(J.gi(PS_VIL_NODE, id))) and (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) and (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) and J.ge(L_GameVillages.vilSt(J.gi(PS_VIL_NODE, id)), 30.0)) else 0.0)

static func PS_TROC():
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t3 = ((not J.mc_startsWith(k, "t:")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t4 = ((not J.mc_startsWith(k, "a:")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		var _t5 = ((not J.mc_startsWith(k, "d:")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		return (J.ge(L_GameBrew.partGate(k), 2.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	return J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1)

static func psHeart():
	var _f1 = func(k = null):
		var _t2 = J.mc_startsWith(k, "b:")
		return (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), L_GamePhasesTown.heartsKept(k)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t3 = J.mc_find(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func psPartKind():
	var _f1 = func(k = null):
		return J.mc_replace(k, _RE0, "")
	var _f2 = func(n = null, i = null, a = null):
		var _t3 = J.eq(J.mc_indexOf(a, n), i)
		var _t4 = (L_GameWorkshop.kindInfo(n) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return (L_GameArmy.charmKnown(n) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var K = J.mc_filter(J.mc_concat(J.mc_map(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), J.call_static("Object", "keys", [((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {})])), _f2)
	return ((K[0] if K is Array and K.size() > 0 else J.gi(K, 0.0)) if J.t((K[0] if K is Array and K.size() > 0 else J.gi(K, 0.0))) else null)

static func psCvUsed(k = null):
	return (not not (((J.t((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm"))) and J.eq(J.g((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm")), "week"), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.t(J.g((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm")), "used"))) and J.t(J.gi(J.g((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm")), "used"), ("cv:" + J.s(k))))))

static func psCvWhy(k = null):
	var C = J.gi(PURSE_CV, k)
	if ((not J.t(pOn()) or not (C is Array or C is Dictionary or (C and C == C))) or not J.t(J.mcall(C, "on", []))):
		return "off"
		pass
	if not J.t(L_GameBrew.bmOpen()):
		return "The stall is shut."
		pass
	if J.t(psCvUsed(k)):
		return "Traded this week."
		pass
	if not J.t(J.mcall(C, "can", [])):
		return (("For " + J.s((C.get("tk") if C is Dictionary else J.g(C, "tk")))) + ".")
		pass
	return ""

static func psCv(k = null):
	if J.t(psCvWhy(k)):
		return null
		pass
	var C = J.gi(PURSE_CV, k)
	if (k is String and k == "shard"):
		var _f1 = func():
			return 1.0
		L_GameSkillsMarket.spendTrophies(PS_TROC(), 10.0, _f1)
		pass
	else:
		if ((k is String and k == "tok") or (k is String and k == "part")):
			if (k is String and k == "tok"):
				psSpend("shards", 3.0)
				pass
			else:
				psSpend("tok", 4.0)
				pass
			pass
		else:
			if (k is String and k == "ess"):
				var h = psHeart()
				var _o2 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
				var _k3 = h
				var _t4 = J.n(J.gi(_o2, _k3))
				J.si(_o2, _k3, _t4 + -1.0)
				if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), h)):
					J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), h)
					pass
				pass
			else:
				if (k is String and k == "ore"):
					psSpend("ess", 3.0)
					pass
				else:
					if (k is String and k == "salt"):
						var _o5 = L_GameData.S
						var _t6 = (J.n((_o5.get("dust") if _o5 is Dictionary else J.g(_o5, "dust"))) - 50.0)
						if _o5 is Dictionary: _o5["dust"] = _t6
						else: J.sk(_o5, "dust", _t6)
						pass
					else:
						if (k is String and k == "seal"):
							var _o7 = L_GameData.S
							var _t8 = (J.n(J.g(_o7, "gold")) - J.n(PS_SEAL_G))
							J.sk_acc(_o7, "gold", _t8)
							pass
	if (k is String and k == "shard"):
		L_GameRift.gainShards(5.0, "the black market")
		pass
	else:
		if (k is String and k == "tok"):
			var P_ = L_GamePit.pitSt()
			if P_ is Dictionary: P_["tok"] = (J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0) + 5.0)
			else: J.sk(P_, "tok", (J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0) + 5.0))
			pass
		else:
			if (k is String and k == "ess"):
				if L_GameData.S is Dictionary: L_GameData.S["essence"] = J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), 10.0)
				else: J.sk(L_GameData.S, "essence", J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), 10.0))
				pass
			else:
				if (k is String and k == "part"):
					L_GameWorkshop.addPart(psPartKind(), 1.0)
					pass
				else:
					if (k is String and k == "ore"):
						var M = L_GameMap.mapSt()
						if M is Dictionary: M["ore"] = J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)])
						else: J.sk(M, "ore", J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)]))
						pass
					else:
						if (k is String and k == "salt"):
							var s = L_GameVillages.vilAll()
							if s is Dictionary: s["salt"] = J.m_min_v([L_GameVillages.VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 5.0)])
							else: J.sk(s, "salt", J.m_min_v([L_GameVillages.VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 5.0)]))
							pass
						else:
							if (k is String and k == "seal"):
								var s_1 = ("d:" + J.s(J.gi(["Paladin", "Ranger", "Priest", "Rogue"], J.mod(L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 4.0))))
								J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), s_1, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), s_1) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), s_1)) else 0.0), 1.0))
								pass
	var _o9 = J.g(L_GameBrew.bmState(), "used")
	var _k10 = ("cv:" + J.s(k))
	var _t11 = 1.0
	J.si(_o9, _k10, _t11)
	L_GamePlayer.tally("psCv")
	L_GamePlayer.tally("bmTrades")
	J.fcall(L_Scenes.sfx, ["coin"])
	return (C.get("name") if C is Dictionary else J.g(C, "name"))

static func psAbyssDrop(f = null, r = null):
	if (not J.t(pOn()) or J.le(f, 100.0)):
		return null
		pass
	var k = ("a:" + J.s(J.gi(L_GameBossKits.WARDEN_SIG, J.mod(J.m_floor(J.div(J.n(f), 10.0)), 9.0))))
	if r is Dictionary: r["troph"] = ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {})
	else: J.sk(r, "troph", ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {}))
	J.si((r.get("troph") if r is Dictionary else J.g(r, "troph")), k, J.add((J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), k) if J.t(J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), k)) else 0.0), 1.0))
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("It leaves an " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "name"))) + "."), "c": "ok"})

static func psAbyssV(k = null):
	var A_ = J.gi(ABYSS_LINE, k)
	if not (A_ is Array or A_ is Dictionary or (A_ and A_ == A_)):
		return 0.0
		pass
	var _t1 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
	return J.m_min_v([(A_.get("cap") if A_ is Dictionary else J.g(A_, "cap")), J.m_floor(J.div(J.m_max_v([0.0, (J.n((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)) - 100.0)]), 10.0))])

static func psAbyssWorn(k = null):
	var _t1 = pOn()
	var _f2 = func(sl = null):
		return (J.eq(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl), "ab"), k) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
	var _t3 = ((not not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.mc_some(L_GameData.GEAR_SLOTS, _f2) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func psAbyssWhy(slot = null, k = null):
	if not J.t(pOn()):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if (not J.t(J.gi(L_GameData.SLOTS, slot)) or not J.t(J.gi(ABYSS_LINE, k))):
		return "No such line."
		pass
	if J.lt(psAbyss(), PS_AB_N):
		return (("Needs " + J.s(PS_AB_N)) + " abyssal trophies.")
		pass
	if J.lt(J.g(L_GameData.S, "gold"), PS_AB_G):
		return (("Needs " + J.s(PS_AB_G)) + " gold.")
		pass
	if J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
		return "Your bag is full."
		pass
	return ""

static func psAbyssForge(slot = null, k = null):
	if J.t(psAbyssWhy(slot, k)):
		return null
		pass
	var _f1 = func(d = null):
		var _t2 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
		return (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), slot) if J.t((J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), 5.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), 5.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f1)
	if not J.t((float(pool.size()) if pool is Array else J.length_(pool))):
		return null
		pass
	var _o3 = L_GameData.S
	var _t4 = (J.n(J.g(_o3, "gold")) - J.n(PS_AB_G))
	J.sk_acc(_o3, "gold", _t4)
	var _f5 = func(x = null):
		return J.mc_startsWith(x, "a:")
	var _f6 = func():
		return 1.0
	L_GameSkillsMarket.spendTrophies(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f5), PS_AB_N, _f6)
	var id = J.g(J.gi(pool, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), 171.0), (float(pool.size()) if pool is Array else J.length_(pool)))), "id")
	var it = L_GameRuns.addItem(id, L_GameData.rollItem(id, true))
	if (it is Array or it is Dictionary or (it and it == it)):
		if it is Dictionary: it["ab"] = k
		else: J.sk(it, "ab", k)
		pass
	L_GamePlayer.tally("psAbyss")
	J.fcall(L_Scenes.sfx, ["level"])
	return it

static func psDvN():
	var _f1 = func(sl = null):
		return (J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl), "dv") if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
	return (J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f1)) if (J.t(pOn()) and not not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))) else 0.0)

static func psDvGate():
	return J.m_min_v([5.0, J.m_max_v(J.concat_all([[0.0], J.to_array(L_GameBrew.clearedGates()), [L_GamePhasesTown.topGate()]]))])

static func psDvG():
	return (J.n(PS_DV_G) * J.n(J.add(psDvGate(), 1.0)))

static func psDvWhy(slot = null):
	if not J.t(pOn()):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.t(J.gi(L_GameData.SLOTS, slot)):
		return "No such slot."
		pass
	if J.lt(psSeals(), PS_DV_N):
		return (("Needs " + J.s(PS_DV_N)) + " delver seals.")
		pass
	if J.lt(J.g(L_GameData.S, "gold"), psDvG()):
		return (("Needs " + J.s(psDvG())) + " gold.")
		pass
	if J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
		return "Your bag is full."
		pass
	return ""

static func psDvForge(slot = null):
	if J.t(psDvWhy(slot)):
		return null
		pass
	var g = psDvGate()
	var _f1 = func(d = null):
		var _t2 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
		return (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), slot) if J.t((J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), g) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), g) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f1)
	if not J.t((float(pool.size()) if pool is Array else J.length_(pool))):
		return null
		pass
	var _o3 = L_GameData.S
	var _t4 = (J.n(J.g(_o3, "gold")) - J.n(psDvG()))
	J.sk_acc(_o3, "gold", _t4)
	var _f5 = func(x = null):
		return J.mc_startsWith(x, "d:")
	var _f6 = func():
		return 1.0
	L_GameSkillsMarket.spendTrophies(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f5), PS_DV_N, _f6)
	var id = J.g(J.gi(pool, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), 215.0), (float(pool.size()) if pool is Array else J.length_(pool)))), "id")
	var it = L_GameRuns.addItem(id, L_GameData.rollItem(id, true))
	if (it is Array or it is Dictionary or (it and it == it)):
		if it is Dictionary: it["dv"] = 1.0
		else: J.sk(it, "dv", 1.0)
		pass
	L_GamePlayer.tally("psDelver")
	J.fcall(L_Scenes.sfx, ["level"])
	return it

static func psDvTrap():
	return (PS_DV_TRAP if J.ge(psDvN(), 3.0) else 0.0)

static func purseB(k = null):
	if (not J.t(pOn()) or not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))):
		return 0.0
		pass
	var v = 0.0
	if (k is String and k == "dmgp"):
		if J.t(psAbyssWorn("deep")):
			v = J.add(v, psAbyssV("deep"))
			pass
		var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		if (((r is Array or r is Dictionary or (r and r == r)) and (J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) or J.t((r.get("site") if r is Dictionary else J.g(r, "site"))))) and J.ge(psDvN(), 2.0)):
			v = J.add(v, PS_DV_ROAD)
			pass
		pass
	if (k is String and k == "drp"):
		var r_1 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		if (((r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) and J.t((r_1.get("tw") if r_1 is Dictionary else J.g(r_1, "tw")))) and J.t(psAbyssWorn("press"))):
			v = J.add(v, psAbyssV("press"))
			pass
		pass
	return v

static func psHfFree(it = null):
	var _t1 = ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if J.t((not not (it is Array or it is Dictionary or (it and it == it)))) else (not not (it is Array or it is Dictionary or (it and it == it))))
	var _t2 = ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tower"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.lt(J.length_(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else [])), PS_HF_FREE) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func psHfPieces():
	var _f1 = func(sl = null):
		return (J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl) if J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))) else (L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))
	return J.mc_filter(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f1), J.builtin("Boolean"))), J.fv(psHfFree))

static func psHfKeys(it = null):
	var _f1 = func(k = null):
		var _f2 = func(r = null):
			return J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k)
		return (not J.mc_some(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else []), _f2))
	return J.mc_filter(L_GameData.rollKeys(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")), _f1)

static func psHfApply(u = null, k = null):
	var it = L_GameRuns.findItem(u)
	if (((((not J.t(pOn()) or not J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) or not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(psHfFree(it))) or not J.mc_includes(psHfKeys(it), k)):
		return false
		pass
	var _f1 = func():
		if it is Dictionary: it["ro"] = J.mc_concat(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else []), [[k, J.m_max_v([1.0, J.m_round((J.n(L_GamePhasesTown.rollMax(it, k)) * J.n(PS_HF_K)))])]])
		else: J.sk(it, "ro", J.mc_concat(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else []), [[k, J.m_max_v([1.0, J.m_round((J.n(L_GamePhasesTown.rollMax(it, k)) * J.n(PS_HF_K)))])]]))
	L_GameRuns.vitals(_f1)
	J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl")
	L_GamePlayer.tally("psHfLine")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func psCutWhy(i = null):
	if (not J.t(pOn()) or not (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))):
		return "off"
		pass
	var w = L_GamePit.pitBodyWhy(i)
	if ((w is Array or w is Dictionary or (w and w == w)) and not J.mc_test(_RE1, w)):
		return w
		pass
	return ""

static func psCut(i = null):
	if J.t(psCutWhy(i)):
		return false
		pass
	var P_ = L_GamePit.pitSt()
	var _f1 = func(a = null, b = null):
		return (((J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 2.0) + J.div(J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))), 4.0)) - ((J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * 2.0) + J.div(J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))), 4.0)))
	var f = J.gi(J.mc_sort(L_GamePit.pitChamp(i), _f1), 0.0)
	var _o2 = P_
	var _t3 = (J.n((_o2.get("tok") if _o2 is Dictionary else J.g(_o2, "tok"))) - J.n(L_GamePit.PIT_BODY))
	if _o2 is Dictionary: _o2["tok"] = _t3
	else: J.sk(_o2, "tok", _t3)
	if P_ is Dictionary: P_["bodies"] = J.mc_concat(((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies")) if J.t((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies"))) else []), [i])
	else: J.sk(P_, "bodies", J.mc_concat(((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies")) if J.t((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies"))) else []), [i]))
	L_GameWorkshop.addPart((f.get("kind") if f is Dictionary else J.g(f, "kind")), PS_CUT)
	L_GamePlayer.tally("psCut")
	return (f.get("kind") if f is Dictionary else J.g(f, "kind"))

static func purseFix(g = null):
	if J.has_key(g, "purse"):
		var p = (g.get("purse") if g is Dictionary else J.g(g, "purse"))
		if (not (p is Array or p is Dictionary or (p and p == p)) or (not J.eq(J.typeof_(p), "object"))):
			J.del(g, "purse")
			pass
		else:
			for k in J.iter(J.call_static("Object", "keys", [p])):
				if ((not J.mc_includes(["d", "st", "lw", "ln", "rest"], k) or not J.is_finite_(J.gi(p, k))) or ((not J.t(J.bor(J.gi(p, k), 0.0)) and (not (k is String and k == "lw"))) and (not (k is String and k == "d")))):
					J.del(p, k)
					pass
				else:
					J.si(p, k, J.bor(J.gi(p, k), 0.0))
					pass
				pass
			if not J.t(J.length_(J.call_static("Object", "keys", [p]))):
				J.del(g, "purse")
				pass
			pass
		pass
	if (J.t((g.get("pit") if g is Dictionary else J.g(g, "pit"))) and J.eq(J.typeof_((g.get("pit") if g is Dictionary else J.g(g, "pit"))), "object")):
		if J.t(J.g((g.get("pit") if g is Dictionary else J.g(g, "pit")), "hfl")):
			J.sk((g.get("pit") if g is Dictionary else J.g(g, "pit")), "hfl", 1.0)
			pass
		else:
			J.del((g.get("pit") if g is Dictionary else J.g(g, "pit")), "hfl")
			pass
		var _f1 = func(x = null):
			return J.is_finite_(x)
		if ((J.g((g.get("pit") if g is Dictionary else J.g(g, "pit")), "du") != null) and not ((J.call_static("Array", "isArray", [J.g((g.get("pit") if g is Dictionary else J.g(g, "pit")), "du")]) and (J.length_(J.g((g.get("pit") if g is Dictionary else J.g(g, "pit")), "du")) > 1.0)) and J.mc_every(J.g((g.get("pit") if g is Dictionary else J.g(g, "pit")), "du"), _f1))):
			J.del((g.get("pit") if g is Dictionary else J.g(g, "pit")), "du")
			pass
		pass
	var _f2 = func(it = null):
		if (not (it is Array or it is Dictionary or (it and it == it)) or (not J.eq(J.typeof_(it), "object"))):
			return null
			pass
		if (((it.get("ab") if it is Dictionary else J.g(it, "ab")) != null) and not J.t(J.gi(ABYSS_LINE, (it.get("ab") if it is Dictionary else J.g(it, "ab"))))):
			J.del(it, "ab")
			pass
		if ((it.get("dv") if it is Dictionary else J.g(it, "dv")) != null):
			if J.t((it.get("dv") if it is Dictionary else J.g(it, "dv"))):
				if it is Dictionary: it["dv"] = 1.0
				else: J.sk(it, "dv", 1.0)
				pass
			else:
				J.del(it, "dv")
				pass
			pass
	var fixIt = _f2
	J.mc_forEach(((g.get("inv") if g is Dictionary else J.g(g, "inv")) if J.t((g.get("inv") if g is Dictionary else J.g(g, "inv"))) else []), fixIt)
	if J.t((g.get("equip") if g is Dictionary else J.g(g, "equip"))):
		J.mc_forEach(J.call_static("Object", "values", [(g.get("equip") if g is Dictionary else J.g(g, "equip"))]), fixIt)
		pass

static var _RE0 = J.re("^t:", "")
static var _RE1 = J.re("full", "")
