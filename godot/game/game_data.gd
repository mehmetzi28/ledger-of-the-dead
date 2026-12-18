# Translated from src/game-data.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameData
extends RefCounted

static var SAVE_KEY = null
static var TERMS = null
static var PACE_ON = null
static var PACE_BREW_TRO = null
static var PACE_WS_HELD = null
static var RANKS = null
static var GATE_N = null
static var ABBEY = null
static var RK = null
static var ROLES = null
static var ELITE = null
static var NICKS = null
static var QUEST = null
static var QUEST_PTS = null
static var QUEST_XP = null
static var WATCHES = null
static var DUNGEONS = null
static var EXTRA = null
static var ARMED_G = null
static var HEXER_FOES = null
static var ARMED_T = null
static var ARMED = null
static var SECRET = null
static var SECRET_CHANCE = null
static var SECRET_HEAT = null
static var SECRET_PITY = null
static var SB_LV = null
static var SB_HP = null
static var SB_ATK = null
static var SB_GROW = null
static var SB_REWARD = null
static var SECRET_HINT = null
static var GEAR_SLOTS = null
static var TIERS = null
static var SLOTS = null
static var TM = null
static var SET_TIER = null
static var KINDS = null
static var KSLOT = null
static var NAMES = null
static var ITEM = null
static var UNIQ = null
static var FLAGS = null
static var STATL = null
static var TIER_W = null
static var UQ = null
static var SIG = null
static var ROLE_BIAS = null
static var tcache = null
static var UQ_MOB = null
static var BAG_MAX = null
static var BAG_STEP = null
static var BAG_COST = null
static var KNOW_AT = null
static var MASTERY = null
static var BOSS_KINDS = null
static var ROLL_KEYS = null
static var ROLL_SLOT = null
static var ROLL_LINES = null
static var REFORGE_COST = null
static var TW = null
static var TW_MOBS = null
static var TW_BOSS = null
static var TW_UNIQ = null
static var TW_IDS = null
static var TW_MINION = null
static var SGN_LV = null
static var SGN_COST = null
static var SGN_WARD = null
static var SGN_DRAIN = null
static var SGN_DRAIN_BOSS = null
static var SGN_BLOOM = null
static var RUNE_DUST = null
static var RUNE_WARDEN = null
static var RUNE_GUARD = null
static var RUNE_LEECH = null
static var RUNE_OVER = null
static var RUNE_CHAIN = null
static var RUNE_SPREAD = null
static var RUNE_AVAL = null
static var RUNE_GLACIER = null
static var RUNE_DEEP = null
static var LANCE_BASE = null
static var LANCE_STEP = null
static var LANCE_BOSS = null
static var LANCE_SHATTER = null
static var PEST_STEP = null
static var PEST_MAX = null
static var CON_ENDURE = null
static var CON_ENDURE_CAP = null
static var ENDURE_FROM = null
static var REQUIEM_MUL = null
static var LNAME_TURNS = null
static var LONG_HAUL = null
static var DIFF = null
static var SAFE = null
static var LV_HP = null
static var LV_ATK = null
static var REC_BASE = null
static var REC_AT = null
static var REC_DRIFT = null
static var REC_NGP = null
static var REC_TIER = null
static var REC_TIER_F = null
# Per-gate tier shares that replace REC_TIER (B11: the B gate's foe attack makes its tiers steeper).
static var REC_TIER_GATE = null
static var NGP_FOE = null
static var NGP_REWARD = null
# The share of the New Game+ foe growth that fights built from the hero's own level take (sieges and the rival): the
# advice moves gate foes out of reach by levels (REC_NGP), but these come at the hero's level wherever it is, so the
# growth could not be out-levelled and stacked with every ascension rule (R106: NG+5 sieges held 22%, the rival 25%).
# 0: their New Game+ difficulty comes from the ascension rules alone.
static var NGP_MATCH = null
# The share of the New Game+ foe growth each gate's rooms take, E to SS: a cycle begins at level 1 in the Rat Warren,
# where no level can be gained first, so the growth lies lighter on the first gates (and the advice moves with it).
static var NGP_GATE = null
static var DTYPE = null
static var DT_IDS = null
static var GATE_RES = null
static var GATE_HITS = null
static var TOWER_RES = null
static var TOWER_HITS = null
static var SIEGE_RES = null
static var SIEGE_HITS = null
static var RES_CAP = null
static var FOE_RES_MAX = null
static var IRON_PHYS = null
static var STORM_SHAD = null
static var TRAIT_RES = null
static var DOT_TYPE = null
static var S = null
static var secretRoll = L_GameData.secretRoll__f
static var G = L_GameData.G__f
static var need = L_GameData.need__f

static func _top():
	SAVE_KEY = "ledger-of-the-dead-v1"
	TERMS = J.data("game_data", "TERMS")
	PACE_ON = true
	PACE_BREW_TRO = 4.0
	PACE_WS_HELD = 2.0
	RANKS = ["E", "D", "C", "B", "A", "S", "SS"]
	GATE_N = 6.0
	ABBEY = 6.0
	RK = J.data("game_data", "RK")
	ROLES = J.data("game_data", "ROLES")
	ELITE = ["Gravetouched", "Ashen", "Hollowed", "Bone-sworn", "Pale"]
	NICKS = J.data("game_data", "NICKS")
	QUEST = {"kills": 8.0, "rooms": 4.0, "clears": 1.0}
	QUEST_PTS = 1.0
	QUEST_XP = 0.15
	WATCHES = 3.0
	DUNGEONS = J.data("game_data", "DUNGEONS")
	EXTRA = J.data("game_data", "EXTRA")
	var _f1 = func(l = null, i = null):
		return J.mcall(J.g(J.gi(DUNGEONS, i), "mobs"), "push", J.concat_all([J.to_array(l)]))
	J.mc_forEach(EXTRA, _f1)
	ARMED_G = J.data("game_data", "ARMED_G")
	var _f2 = func(m = null, i_1 = null):
		return J.mc_push(J.g(J.gi(DUNGEONS, i_1), "mobs"), m)
	J.mc_forEach(ARMED_G, _f2)
	HEXER_FOES = [["Bog Witch", "hexer", 0.7, 0.7], ["Crypt Augur", "hexer", 0.7, 0.7], ["Ash Seer", "hexer", 0.7, 0.75], ["Choir Cantor", "hexer", 0.7, 0.7], ["Iron Oracle", "hexer", 0.75, 0.7], ["Court Astrologer", "hexer", 0.7, 0.75]]
	var _f3 = func(m_1 = null, i_2 = null):
		return J.mc_push(J.g(J.gi(DUNGEONS, i_2), "mobs"), m_1)
	J.mc_forEach(HEXER_FOES, _f3)
	ARMED_T = [["Hell Legionary", "vanguard", 1.4, 0.9], ["Infernal Duelist", "striker", 0.95, 1.3]]
	var _f4 = func(m_2 = null):
		return (m_2[0] if m_2 is Array and m_2.size() > 0 else J.gi(m_2, 0.0))
	ARMED = J.new_obj("Set", [J.mc_map(J.mc_concat(ARMED_G, ARMED_T), _f4)])
	SECRET = J.data("game_data", "SECRET")
	SECRET_CHANCE = 0.01
	SECRET_HEAT = 0.01
	SECRET_PITY = 0.0005
	SB_LV = 1.0
	SB_HP = 3.5
	SB_ATK = 1.7
	SB_GROW = 0.12
	SB_REWARD = 4.0
	SECRET_HINT = 10.0
	GEAR_SLOTS = ["weapon", "armor", "relic"]
	TIERS = ["Common", "Uncommon", "Rare", "Epic", "Legendary", "Unique"]
	SLOTS = {"weapon": "Weapon", "armor": "Armor", "relic": "Relic"}
	TM = [1.0, 1.8, 3.0, 4.8, 7.5, 9.4, 11.5]
	SET_TIER = [0.0, 1.0, 2.0, 3.0, 4.0, 4.0, 4.0]
	KINDS = ["wa", "wb", "aa", "ab", "ta", "tb", "tc"]
	KSLOT = {"wa": "weapon", "wb": "weapon", "aa": "armor", "ab": "armor", "ta": "relic", "tb": "relic", "tc": "relic"}
	NAMES = J.data("game_data", "NAMES")
	ITEM = {}
	var _f5 = func(names = null, set_ = null):
		var _f6 = func(k = null, i_3 = null):
			var id = ((J.s(set_) + "-") + J.s(k))
			J.si(ITEM, id, {"id": id, "name": J.gi(names, i_3), "set": set_, "tier": J.gi(SET_TIER, set_), "slot": J.gi(KSLOT, k), "kind": k, "stats": kindStats(k, J.gi(TM, set_))})
		return J.mc_forEach(KINDS, _f6)
	J.mc_forEach(NAMES, _f5)
	UNIQ = J.data("game_data", "UNIQ")
	var _f7 = func(u = null, i_4 = null):
		J.si(ITEM, ("u" + J.s(i_4)), J.call_static("Object", "assign", [{"id": ("u" + J.s(i_4)), "set": i_4, "tier": 5.0, "uq": true, "kind": "u"}, u]))
	J.mc_forEach(UNIQ, _f7)
	FLAGS = J.data("game_data", "FLAGS")
	STATL = J.data("game_data", "STATL")
	TIER_W = [[78.0, 19.0, 3.0, 0.0, 0.0], [8.0, 68.0, 22.0, 2.0, 0.0], [0.0, 10.0, 68.0, 20.0, 2.0], [0.0, 0.0, 10.0, 68.0, 22.0], [0.0, 0.0, 0.0, 12.0, 88.0], [0.0, 0.0, 0.0, 0.0, 100.0], [0.0, 0.0, 0.0, 0.0, 100.0]]
	UQ = [1.0, 0.85, 0.75, 0.6, 0.5, 0.35, 0.3]
	SIG = J.data("game_data", "SIG")
	J.call_static("Object", "assign", [SIG, J.data("game_data", "SIG+")])
	J.call_static("Object", "assign", [SIG, {"Bog Witch": "0-tc", "Crypt Augur": "1-tb", "Ash Seer": "2-tb", "Choir Cantor": "3-tb", "Iron Oracle": "4-ta", "Court Astrologer": "5-tc"}])
	ROLE_BIAS = {"vanguard": {"armor": 1.8}, "striker": {"weapon": 1.8}, "mender": {"relic": 1.8}, "reaper": {"weapon": 1.3, "armor": 1.3}, "hexer": {"relic": 1.4, "weapon": 1.2}}
	tcache = {}
	UQ_MOB = 0.01
	BAG_MAX = 30.0
	BAG_STEP = 5.0
	BAG_COST = [250.0, 600.0, 1500.0, 3500.0]
	KNOW_AT = 25.0
	MASTERY = [{"id": "studied", "name": "Studied", "at": KNOW_AT, "bossAt": null, "raise": 0.0, "dmg": 0.0, "lv": 0.0}, {"id": "known", "name": "Known", "at": 75.0, "bossAt": 6.0, "raise": 2.0, "dmg": 0.0, "lv": 0.0}, {"id": "mastered", "name": "Mastered", "at": 180.0, "bossAt": 15.0, "raise": 4.0, "dmg": 3.0, "lv": 0.0}, {"id": "ledgered", "name": "Ledgered", "at": 450.0, "bossAt": 35.0, "raise": 5.0, "dmg": 4.0, "lv": 1.0}]
	BOSS_KINDS = null
	ROLL_KEYS = J.data("game_data", "ROLL_KEYS")
	ROLL_SLOT = {"fres": ["armor"], "frres": ["armor"], "rres": ["armor"], "sres": ["armor"], "fdmg": ["weapon", "relic"], "frdmg": ["weapon", "relic"], "rdmg": ["weapon", "relic"], "sdmg": ["weapon", "relic"]}
	ROLL_LINES = [[1.0, 0.35], [1.0, 0.6], [2.0, 0.55], [2.0, 0.7], [3.0, 0.65]]
	REFORGE_COST = 0.4
	TW = {"unlock": 10.0, "hp0": 4.7, "hpG": 0.07, "atk0": 3.9, "atkG": 0.048, "repeat": 0.06, "armor": 0.85, "foeAtk": 1.4}
	TW_MOBS = J.data("game_data", "TW_MOBS")
	J.mc_push(TW_MOBS, ["Hell Legionary", "vanguard", 1.4, 0.9], ["Infernal Duelist", "striker", 0.95, 1.3])
	TW_BOSS = ["The Gate Hound", "Cinder Matron", "The Iron Inquisitor", "Lord of Flies", "The Bone Cantor", "Duke of Chains", "The Pale Executioner", "Archdevil Vael", "The Hollow Seraph", "Abaddon, King of Hell"]
	TW_UNIQ = J.data("game_data", "TW_UNIQ")
	TW_IDS = {}
	var _f8 = func(u_1 = null, i_5 = null):
		var id_1 = ("w" + J.s(J.add(i_5, 1.0)))
		J.si(ITEM, id_1, J.call_static("Object", "assign", [{"id": id_1, "set": 6.0, "tier": 5.0, "uq": true, "kind": "u", "tower": true, "floor": (u_1.get("f") if u_1 is Dictionary else J.g(u_1, "f"))}, u_1]))
		var _t9 = (J.gi(TW_IDS, (u_1.get("f") if u_1 is Dictionary else J.g(u_1, "f"))) if J.t(J.gi(TW_IDS, (u_1.get("f") if u_1 is Dictionary else J.g(u_1, "f")))) else [])
		J.si(TW_IDS, (u_1.get("f") if u_1 is Dictionary else J.g(u_1, "f")), _t9)
		J.mc_push(_t9, id_1)
	J.mc_forEach(TW_UNIQ, _f8)
	TW_MINION = 0.01
	SGN_LV = 40.0
	SGN_COST = 22.0
	SGN_WARD = 0.15
	SGN_DRAIN = 0.08
	SGN_DRAIN_BOSS = 0.04
	SGN_BLOOM = 0.6
	RUNE_DUST = 20.0
	RUNE_WARDEN = 10.0
	RUNE_GUARD = 15.0
	RUNE_LEECH = 0.1
	RUNE_OVER = 0.2
	RUNE_CHAIN = 0.5
	RUNE_SPREAD = 0.5
	RUNE_AVAL = 0.6
	RUNE_GLACIER = 0.6
	RUNE_DEEP = 0.25
	LANCE_BASE = 1.1
	LANCE_STEP = 0.3
	LANCE_BOSS = 40.0
	LANCE_SHATTER = 1.5
	PEST_STEP = 0.05
	PEST_MAX = 3.0
	CON_ENDURE = 0.003
	CON_ENDURE_CAP = 0.25
	ENDURE_FROM = 5.0
	REQUIEM_MUL = 0.6
	LNAME_TURNS = 3.0
	LONG_HAUL = 15.0
	DIFF = {"hp": 2.2, "atk": 2.0, "gate": [0.68, 1.5, 2.2, 1.9, 1.7, 2.45, 2.9], "xpBase": 64.0, "xpExp": 1.85, "heal": 0.15, "mana": 0.25, "mheal": 0.2, "deathXp": 0.15}
	SAFE = [1.0, 6.0, 10.0, 15.0, 19.0, 25.0, 31.0]
	if DIFF is Dictionary: DIFF["armor"] = [0.3, 0.66, 0.88, 0.85, 0.89, 0.94, 0.95]
	else: J.sk(DIFF, "armor", [0.3, 0.66, 0.88, 0.85, 0.89, 0.94, 0.95])
	if DIFF is Dictionary: DIFF["foeAtk"] = [1.0, 1.17, 1.6, 9.45, 7.0, 6.1, 7.2]
	else: J.sk(DIFF, "foeAtk", [1.0, 1.17, 1.6, 9.45, 7.0, 6.1, 7.2])
	if DIFF is Dictionary: DIFF["farmFrom"] = 8.0
	else: J.sk(DIFF, "farmFrom", 8.0)
	if DIFF is Dictionary: DIFF["farmTo"] = 20.0
	else: J.sk(DIFF, "farmTo", 20.0)
	if DIFF is Dictionary: DIFF["farmMin"] = 0.5
	else: J.sk(DIFF, "farmMin", 0.5)
	LV_HP = 0.16
	LV_ATK = 0.12
	REC_BASE = [1.0, 5.0, 10.0, 15.0, 20.0, 25.0, 31.0]
	REC_AT = [[0.3, 1.0, 0.68, 1.0], [0.66, 1.17, 1.5, 4.0], [0.88, 1.6, 2.2, 8.0], [0.85, 9.45, 1.9, 12.0], [0.89, 7.0, 1.7, 17.0], [0.94, 6.1, 2.45, 23.0], [0.95, 7.2, 2.9, 29.0]]
	REC_DRIFT = 2.0
	REC_NGP = 0.35
	REC_TIER = [1.0, 0.2, 0.18, 0.13]
	REC_TIER_F = [1.0, 1.8, 2.5, 3.6]
	REC_TIER_GATE = {3: [1.0, 0.25, 0.265, 0.2]}
	NGP_FOE = 0.15
	NGP_REWARD = 0.2
	NGP_MATCH = 0.0
	NGP_GATE = [0.35, 0.7, 1.0, 1.0, 1.0, 1.0, 1.0]
	DTYPE = J.data("game_data", "DTYPE")
	DT_IDS = J.call_static("Object", "keys", [DTYPE])
	GATE_RES = J.data("game_data", "GATE_RES")
	GATE_HITS = ["rot", "frost", "fire", "shad", "phys", "shad", "shad"]
	TOWER_RES = {"frost": (-0.25), "fire": 0.5}
	TOWER_HITS = "fire"
	SIEGE_RES = {"shad": (-0.25)}
	SIEGE_HITS = "phys"
	RES_CAP = 0.5
	FOE_RES_MAX = 0.9
	IRON_PHYS = 0.15
	STORM_SHAD = 1.1
	TRAIT_RES = {"rimeborn": ["frost", 0.25], "cinderborn": ["fire", 0.25], "necrotic": ["rot", 0.25], "venom": ["rot", 0.25]}
	DOT_TYPE = {"poison": "rot", "blight": "rot", "burn": "fire", "bleed": "phys"}
	S = null

static func isArmed(n = null):
	return J.mc_has(ARMED, n)

static func secretChance(di = null):
	return (J.n(J.add(J.add(SECRET_CHANCE, (J.n(SECRET_HEAT) * J.n(L_GameGateRules.runHeat()))), (J.n(SECRET_PITY) * J.n(((J.gi((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di) if J.t((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity"))) else (S.get("sbPity") if S is Dictionary else J.g(S, "sbPity"))) if J.t((J.gi((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di) if J.t((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity"))) else (S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")))) else 0.0))))) * J.n(L_GameAsc.ascSecret()))

static func secretRoll__f(di = null):
	if (not J.t(J.gi(SECRET, di)) or not ((J.t((S.get("ti") if S is Dictionary else J.g(S, "ti"))) and J.t(J.g((S.get("ti") if S is Dictionary else J.g(S, "ti")), "clr"))) and J.t(J.gi(J.g((S.get("ti") if S is Dictionary else J.g(S, "ti")), "clr"), di)))):
		return false
	if S is Dictionary: S["sbPity"] = ((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")) if J.t((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity"))) else {})
	else: J.sk(S, "sbPity", ((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")) if J.t((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity"))) else {}))
	var hit_ = J.lt(J.m_random(), secretChance(di))
	if (hit_ is Array or hit_ is Dictionary or (hit_ and hit_ == hit_)):
		J.del((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di)
		pass
	else:
		J.si((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di, J.add((J.gi((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di) if J.t(J.gi((S.get("sbPity") if S is Dictionary else J.g(S, "sbPity")), di)) else 0.0), 1.0))
		pass
	return hit_

static func secretOf(n = null):
	var _f1 = func(x = null):
		return J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), n)
	return J.mc_findIndex(SECRET, _f1)

static func secretHinted(i = null):
	var _t1 = (J.ge(L_GamePlayer.T_(("clrN" + J.s(i))), SECRET_HINT) if J.t((not not J.t(J.gi(SECRET, i)))) else (not not J.t(J.gi(SECRET, i))))
	return ((not J.gt(J.gi(((S.get("kills") if S is Dictionary else J.g(S, "kills")) if J.t((S.get("kills") if S is Dictionary else J.g(S, "kills"))) else {}), J.g(J.gi(SECRET, i), "name")), 0.0)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func kindStats(k = null, m = null):
	var r = J.g(J.builtin("Math"), "round")
	var f = J.g(J.builtin("Math"), "floor")
	var _sw1 = k
	var _m2 = false
	while true:
		if not _m2 and (_sw1 is String and _sw1 == "wa"):
			_m2 = true
		if _m2:
			return {"atk": J.fcall(r, [(3.0 * J.n(m))]), "crit": J.fcall(r, [(0.8 * J.n(m))])}
		if not _m2 and (_sw1 is String and _sw1 == "wb"):
			_m2 = true
		if _m2:
			return {"atk": J.fcall(r, [(1.5 * J.n(m))]), "siph": J.fcall(r, [(2.2 * J.n(m))]), "intelligence": J.fcall(f, [J.div(J.n(m), 2.2)])}
		if not _m2 and (_sw1 is String and _sw1 == "aa"):
			_m2 = true
		if _m2:
			return {"hp": J.fcall(r, [(10.0 * J.n(m))]), "constitution": J.fcall(f, [J.div(J.n(m), 2.0)])}
		if not _m2 and (_sw1 is String and _sw1 == "ab"):
			_m2 = true
		if _m2:
			return {"hp": J.fcall(r, [(5.0 * J.n(m))]), "ward": J.fcall(r, [(2.4 * J.n(m))]), "mana": J.fcall(r, [(3.0 * J.n(m))])}
		if not _m2 and (_sw1 is String and _sw1 == "ta"):
			_m2 = true
		if _m2:
			return {"mana": J.fcall(r, [(8.0 * J.n(m))]), "intelligence": J.fcall(f, [J.div(J.n(m), 1.6)])}
		if not _m2 and (_sw1 is String and _sw1 == "tb"):
			_m2 = true
		if _m2:
			return {"raise": J.fcall(r, [(1.6 * J.n(m))]), "will": J.fcall(f, [J.div(J.n(m), 1.8)])}
		if not _m2:
			_m2 = true
			return {"mpow": J.fcall(r, [(2.0 * J.n(m))]), "regen": (1.0 if J.ge(m, 3.0) else 0.0)}
		break

static func tableFor(di = null, role = null, boss = null, elite = null, sig = null, mob = null):
	var key = J.mc_join([di, role, (1.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else 0.0), (1.0 if (elite is Array or elite is Dictionary or (elite and elite == elite)) else 0.0), (sig if (sig is Array or sig is Dictionary or (sig and sig == sig)) else ""), (1.0 if (mob is Array or mob is Dictionary or (mob and mob == mob)) else 0.0)], "|")
	if J.t(J.gi(tcache, key)):
		return J.gi(tcache, key)
	var nx = J.m_min_v([5.0, J.add(di, 1.0)])
	var _f1 = func(w = null, t = null):
		return (J.div(J.n(J.add((J.n(w) * 2.0), J.gi(J.gi(TIER_W, nx), t))), 3.0) if ((boss is Array or boss is Dictionary or (boss and boss == boss)) or (elite is Array or elite is Dictionary or (elite and elite == elite))) else w)
	var tw = J.mc_map(J.gi(TIER_W, di), _f1)
	var bias = (J.gi(ROLE_BIAS, role) if J.t(J.gi(ROLE_BIAS, role)) else {})
	var uqp = ((J.n(J.gi(UQ, di)) * J.n((1.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else UQ_MOB))) * (2.0 if ((elite is Array or elite is Dictionary or (elite and elite == elite)) and not (mob is Array or mob is Dictionary or (mob and mob == mob))) else 1.0))
	var scale = J.div((100.0 - J.n(uqp)), 100.0)
	var rows = []
	var t_1 = [null]
	t_1[0] = 0.0
	var _first2 = true
	while true:
		if not _first2:
			t_1[0] = J.n(t_1[0]) + 1.0
			pass
		_first2 = false
		if not (J.lt(t_1[0], 5.0)):
			break
		if not J.t(J.gi(tw, t_1[0])):
			continue
			pass
		var _f3 = func(d = null):
			var _t4 = (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), t_1[0]) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
			return (((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), ABBEY)) if J.t((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), ABBEY))) else J.eq(di, ABBEY)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		var el = J.mc_filter(J.call_static("Object", "values", [ITEM]), _f3)
		var _f5 = func(d_1 = null):
			return ((J.n((J.gi(bias, (d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot"))) if J.t(J.gi(bias, (d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot")))) else 1.0)) * (3.0 if J.eq((d_1.get("set") if d_1 is Dictionary else J.g(d_1, "set")), di) else 1.0)) * (4.0 if J.eq((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")), sig) else 1.0))
		var raw = J.mc_map(el, _f5)
		var _f6 = func(a = null, b = null):
			return J.add(a, b)
		var sum = J.mc_reduce(raw, _f6, 0.0)
		var _f7 = func(d_2 = null, i = null):
			return J.mc_push(rows, {"id": (d_2.get("id") if d_2 is Dictionary else J.g(d_2, "id")), "p": J.div(J.div(((J.n(J.gi(tw, t_1[0])) * J.n(scale)) * J.n(J.gi(raw, i))), J.n(sum)), 100.0)})
		J.mc_forEach(el, _f7)
		pass
	J.mc_push(rows, {"id": ("u" + J.s(di)), "p": J.div(J.n(uqp), 100.0)})
	J.si(tcache, key, rows)
	return rows

static func dropChances(boss = null, elite = null):
	return ([1.0, 0.6] if (boss is Array or boss is Dictionary or (boss and boss == boss)) else [(0.65 if (elite is Array or elite is Dictionary or (elite and elite == elite)) else 0.28)])

static func pickRow(rows = null):
	var x = J.m_random()
	var acc = 0.0
	for r in J.iter(rows):
		acc = J.add(acc, (r.get("p") if r is Dictionary else J.g(r, "p")))
		if J.lt(x, acc):
			return (r.get("id") if r is Dictionary else J.g(r, "id"))
		pass
	return J.g(J.gi(rows, ((float(rows.size()) if rows is Array else J.length_(rows)) - 1.0)), "id")

static func pickNorm(rows = null):
	var _f1 = func(a = null, r = null):
		return J.add(a, (r.get("p") if r is Dictionary else J.g(r, "p")))
	var tot = J.mc_reduce(rows, _f1, 0.0)
	var x = (J.m_random() * J.n(tot))
	var acc = 0.0
	for r_1 in J.iter(rows):
		acc = J.add(acc, (r_1.get("p") if r_1 is Dictionary else J.g(r_1, "p")))
		if J.lt(x, acc):
			return (r_1.get("id") if r_1 is Dictionary else J.g(r_1, "id"))
		pass
	return J.g(J.gi(rows, ((float(rows.size()) if rows is Array else J.length_(rows)) - 1.0)), "id")

static func ownsItem(id = null):
	var _f1 = func(it = null):
		return J.eq((it.get("id") if it is Dictionary else J.g(it, "id")), id)
	var _f2 = func(sl = null):
		return (J.eq(J.g(J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl), "id"), id) if J.t(J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl)) else J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl))
	var _f4 = func(x = null):
		return (x.get("units") if x is Dictionary else J.g(x, "units"))
	var _f5 = func(m = null):
		var _f6 = func(sl_1 = null):
			return (J.eq(J.g(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl_1), "id"), id) if J.t(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl_1)) else J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl_1))
		return (J.mc_some(GEAR_SLOTS, _f6) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else (m.get("eq") if m is Dictionary else J.g(m, "eq")))
	var _t8 = (not not (S is Array or S is Dictionary or (S and S == S)))
	if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)):
		var _f9 = func(it_1 = null):
			return J.eq((it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id")), id)
		var _f10 = func(sl_2 = null):
			return (J.eq(J.g(J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl_2), "id"), id) if J.t(J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl_2)) else J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl_2))
		var _f11 = func(x_1 = null):
			return (x_1.get("units") if x_1 is Dictionary else J.g(x_1, "units"))
		var _f12 = func(m_1 = null):
			var _f13 = func(sl_3 = null):
				return (J.eq(J.g(J.gi((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")), sl_3), "id"), id) if J.t(J.gi((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")), sl_3)) else J.gi((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")), sl_3))
			return (J.mc_some(GEAR_SLOTS, _f13) if J.t((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq"))) else (m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")))
		var _t14 = (J.mc_some((S.get("inv") if S is Dictionary else J.g(S, "inv")), _f9) or J.mc_some(GEAR_SLOTS, _f10))
		_t8 = (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else J.mc_some(J.mcall((S.get("army") if S is Dictionary else J.g(S, "army")), "concat", J.concat_all([[((S.get("reserve") if S is Dictionary else J.g(S, "reserve")) if J.t((S.get("reserve") if S is Dictionary else J.g(S, "reserve"))) else []), ((S.get("waiting") if S is Dictionary else J.g(S, "waiting")) if J.t((S.get("waiting") if S is Dictionary else J.g(S, "waiting"))) else [])], J.to_array(J.mc_map(((S.get("raids") if S is Dictionary else J.g(S, "raids")) if J.t((S.get("raids") if S is Dictionary else J.g(S, "raids"))) else []), _f11))])), _f12))
	return _t8

static func rollDrops(e = null):
	var out = []
	var rows = (towerTable((e.get("tw") if e is Dictionary else J.g(e, "tw")), (e.get("role") if e is Dictionary else J.g(e, "role")), (e.get("boss") if e is Dictionary else J.g(e, "boss")), (e.get("elite") if e is Dictionary else J.g(e, "elite"))) if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else tableFor((e.get("rankI") if e is Dictionary else J.g(e, "rankI")), (e.get("role") if e is Dictionary else J.g(e, "role")), (e.get("boss") if e is Dictionary else J.g(e, "boss")), (e.get("elite") if e is Dictionary else J.g(e, "elite")), J.gi(SIG, (e.get("base") if e is Dictionary else J.g(e, "base"))), (e.get("hx") if e is Dictionary else J.g(e, "hx"))))
	var more = (((((((((J.n(L_GameAsc.ascDrop()) * J.n((L_GamePhasesTown.SIEGE_DROP if (J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) and J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "siege"))) else 1.0))) * J.n((L_GameGateRules.MOD_DROP if (not J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.t(L_GameGateRules.runMod())) else 1.0))) * J.n((L_GameGateRules.ELITE_DROP if J.eq(L_GameGateRules.roomKind(), "elite") else 1.0))) * J.n(L_GameGateRules.heatK("drop"))) * ((J.m_min_v([L_GameSkillsMarket.RIFT_DROP_MAX, (1.0 + (J.n(L_GameSkillsMarket.RIFT_DROP) * J.n(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "rift"))))]) * J.n(L_GameRift.riftRew())) if (J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) and J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "rift"))) else 1.0)) * J.n((L_GameGateRules.IRON_DROP if J.eq(L_GameGateRules.omen(), "ironrain") else 1.0))) * J.n(L_GameCollection.inscDrop())) * J.n((L_GameFaithStory.KEEN_DROP if J.t(L_GameFaithStory.hasMod("robber", "b")) else 1.0))) * J.n(L_GameProgression.pactDrop()))
	for c in J.iter(dropChances((e.get("boss") if e is Dictionary else J.g(e, "boss")), (e.get("elite") if e is Dictionary else J.g(e, "elite")))):
		if (J.m_random() < (J.n(c) * J.n(more))):
			var id = pickRow(rows)
			if (J.t(J.g(J.gi(ITEM, id), "uq")) and (J.t(ownsItem(id)) or J.mc_includes(out, id))):
				var _f1 = func(r = null):
					return (not J.t(J.g(J.gi(ITEM, (r.get("id") if r is Dictionary else J.g(r, "id"))), "uq")))
				id = pickNorm(J.mc_filter(rows, _f1))
				pass
			J.mc_push(out, id)
			pass
		pass
	if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))):
		var i = 0.0
		var _first2 = true
		while true:
			if not _first2:
				i = J.n(i) + 1.0
				pass
			_first2 = false
			if not (J.lt(i, 2.0)):
				break
			var _f3 = func(d = null):
				var _t4 = (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
				return ((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), ABBEY)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
			J.mc_push(out, J.g(pick(J.mc_filter(J.call_static("Object", "values", [ITEM]), _f3)), "id"))
			pass
		pass
	return out

static func bagMax():
	return J.add(J.add(BAG_MAX, (J.n(BAG_STEP) * J.n((((S.get("bagLv") if S is Dictionary else J.g(S, "bagLv")) if (S is Array or S is Dictionary or (S and S == S)) else S) if J.t(((S.get("bagLv") if S is Dictionary else J.g(S, "bagLv")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else 0.0)))), (L_GameCollection.collBag() if (S is Array or S is Dictionary or (S and S == S)) else 0.0))

static func bossKind(name = null):
	if not (BOSS_KINDS is Array or BOSS_KINDS is Dictionary or (BOSS_KINDS and BOSS_KINDS == BOSS_KINDS)):
		BOSS_KINDS = J.new_obj("Set", [])
		var _f1 = func(D_ = null):
			return J.mc_add(BOSS_KINDS, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))
		J.mc_forEach(DUNGEONS, _f1)
		var _f2 = func(B = null):
			return J.mc_add(BOSS_KINDS, (B.get("name") if B is Dictionary else J.g(B, "name")))
		J.mc_forEach(SECRET, _f2)
		var _f3 = func(n = null):
			return J.mc_add(BOSS_KINDS, n)
		J.mc_forEach(TW_BOSS, _f3)
		J.mc_add(BOSS_KINDS, L_GamePhasesTown.SIEGE_BOSS)
		var _f4 = func(n_1 = null):
			return J.mc_add(BOSS_KINDS, n_1)
		J.mc_forEach(L_GameSiege2.SIEGE_BOSSES, _f4)
		J.mc_add(BOSS_KINDS, "Rival Necromancer")
		pass
	return J.mc_has(BOSS_KINDS, name)

static var _rungs := {}
static var _rungs_of = null
static func masteryRungs(name = null):   # R54: kept per name (MASTERY and the boss kinds do not change); read, never changed
	if not is_same(_rungs_of, BOSS_KINDS):
		_rungs.clear()
		_rungs_of = BOSS_KINDS
	var key := J.s(name)
	var hit = _rungs.get(key)
	if hit == null:
		hit = masteryRungs__js(name)
		if _rungs_of == null: _rungs_of = BOSS_KINDS
		_rungs[key] = hit
	return hit

static func masteryRungs__js(name = null):
	var _f1 = func(t = null):
		return {"t": t, "at": ((t.get("bossAt") if t is Dictionary else J.g(t, "bossAt")) if J.t(bossKind(name)) else (t.get("at") if t is Dictionary else J.g(t, "at")))}
	var _f2 = func(x = null):
		return ((x.get("at") if x is Dictionary else J.g(x, "at")) != null)
	return J.mc_filter(J.mc_map(MASTERY, _f1), _f2)

static var _mast_memo := {}

static func masteryOf(name = null):
	var _t1 = (J.gi((S.get("kills") if S is Dictionary else J.g(S, "kills")), name) if J.t(((S.get("kills") if S is Dictionary else J.g(S, "kills")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else ((S.get("kills") if S is Dictionary else J.g(S, "kills")) if (S is Array or S is Dictionary or (S and S == S)) else S))
	var k = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)
	var mk := str(name) + "|" + str(k)   # R85: the rung reached depends only on the name and the kill count
	if _mast_memo.has(mk):
		return _mast_memo[mk]
	var got = _masteryAt(name, k)
	_mast_memo[mk] = got
	return got

static func _masteryAt(name, k):
	var got = null
	for x in J.iter(masteryRungs(name)):
		if J.ge(k, (x.get("at") if x is Dictionary else J.g(x, "at"))):
			got = (x.get("t") if x is Dictionary else J.g(x, "t"))
			pass
		pass
	return got

static func masteryNext(name = null):
	var _t1 = (J.gi((S.get("kills") if S is Dictionary else J.g(S, "kills")), name) if J.t(((S.get("kills") if S is Dictionary else J.g(S, "kills")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else ((S.get("kills") if S is Dictionary else J.g(S, "kills")) if (S is Array or S is Dictionary or (S and S == S)) else S))
	var k = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)
	var _f2 = func(x = null):
		return J.lt(k, (x.get("at") if x is Dictionary else J.g(x, "at")))
	var _t3 = J.mc_find(masteryRungs(name), _f2)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func masteryRaise(name = null):
	var t = masteryOf(name)
	return ((t.get("raise") if t is Dictionary else J.g(t, "raise")) if (t is Array or t is Dictionary or (t and t == t)) else 0.0)

static func masteryDmg(name = null):
	var t = masteryOf(name)
	return ((t.get("dmg") if t is Dictionary else J.g(t, "dmg")) if (t is Array or t is Dictionary or (t and t == t)) else 0.0)

static func masteryLv(name = null):
	var t = masteryOf(name)
	return ((t.get("lv") if t is Dictionary else J.g(t, "lv")) if (t is Array or t is Dictionary or (t and t == t)) else 0.0)

static func masteryGives(t = null):
	if not (t is Array or t is Dictionary or (t and t == t)):
		return "Nothing yet"
	if J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "studied"):
		return "Its drop table is known"
	return (((("+" + J.s((t.get("raise") if t is Dictionary else J.g(t, "raise")))) + "% raise chance on its bodies") + (((", you and your minions deal +" + J.s((t.get("dmg") if t is Dictionary else J.g(t, "dmg")))) + "% damage to it") if J.t((t.get("dmg") if t is Dictionary else J.g(t, "dmg"))) else "")) + (((", and its bodies rise " + J.s((t.get("lv") if t is Dictionary else J.g(t, "lv")))) + " level higher") if J.t((t.get("lv") if t is Dictionary else J.g(t, "lv"))) else ""))

static func rollKeys(slot = null):
	var _f1 = func(k = null):
		var _t2 = ((not J.t(J.gi(ROLL_SLOT, k))) if J.t((not J.t(J.gi(ROLL_SLOT, k)))) else (not (slot is Array or slot is Dictionary or (slot and slot == slot))))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.mc_includes(J.gi(ROLL_SLOT, k), slot))
	return J.mc_filter(J.call_static("Object", "keys", [ROLL_KEYS]), _f1)

static func rollItem(id = null, atLeast = null):
	var d = J.gi(ITEM, id)
	if (not (d is Array or d is Dictionary or (d and d == d)) or J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))):
		return null
	var up = (1.0 if (((S is Array or S is Dictionary or (S and S == S)) and J.t((S.get("run") if S is Dictionary else J.g(S, "run")))) and J.eq(L_GameGateRules.omen(), "ironrain")) else 0.0)
	var _t1 = J.gi(ROLL_LINES, J.m_min_v([((float(ROLL_LINES.size()) if ROLL_LINES is Array else J.length_(ROLL_LINES)) - 1.0), J.add((d.get("tier") if d is Dictionary else J.g(d, "tier")), up)]))
	var _d2 = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else [0.0, 0.0])
	var max_ = (_d2[0] if _d2 is Array and _d2.size() > 0 else J.gi(_d2, 0.0))
	var ch = (_d2[1] if _d2 is Array and _d2.size() > 1 else J.gi(_d2, 1.0))
	var m = J.gi(TM, (d.get("set") if d is Dictionary else J.g(d, "set")))
	var out = []
	var tries = 0.0
	var _first3 = true
	while true:
		if not _first3:
			tries = J.n(tries) + 1.0
			pass
		_first3 = false
		if not ((J.lt(tries, 20.0) and not J.t((float(out.size()) if out is Array else J.length_(out))))):
			break
		var i = 0.0
		var _first4 = true
		while true:
			if not _first4:
				i = J.n(i) + 1.0
				pass
			_first4 = false
			if not (J.lt(i, max_)):
				break
			if J.lt(J.m_random(), ch):
				var _f5 = func(k = null):
					var _f6 = func(r = null):
						return J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k)
					return (not J.mc_some(out, _f6))
				var left = J.mc_filter(rollKeys((d.get("slot") if d is Dictionary else J.g(d, "slot"))), _f5)
				var k_1 = pick(left)
				J.mc_push(out, [k_1, J.m_max_v([1.0, J.m_round(((J.n(J.gi(ROLL_KEYS, k_1)) * J.n(m)) * J.n(rnd(0.5, 1.0))))])])
				pass
			pass
		if not (atLeast is Array or atLeast is Dictionary or (atLeast and atLeast == atLeast)):
			break
			pass
		pass
	return (out if J.t((float(out.size()) if out is Array else J.length_(out))) else null)

static func baseStat(it = null, d = null, k = null):
	var v = ((J.gi((d.get("stats") if d is Dictionary else J.g(d, "stats")), k) if (d is Array or d is Dictionary or (d and d == d)) else d) if J.t((J.gi((d.get("stats") if d is Dictionary else J.g(d, "stats")), k) if (d is Array or d is Dictionary or (d and d == d)) else d)) else 0.0)
	return (J.m_round((J.n(v) * (1.0 + (J.n(L_GamePhasesTown.AWAKEN_K) * J.n((it.get("aw") if it is Dictionary else J.g(it, "aw"))))))) if (((((v is Array or v is Dictionary or (v and v == v)) and (it is Array or it is Dictionary or (it and it == it))) and J.t((it.get("aw") if it is Dictionary else J.g(it, "aw")))) and J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) and not J.t(J.gi(L_GamePhasesTown.AWAKEN_FLAT, k))) else v)

static func itStat(it = null, k = null):
	var d = J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var n = baseStat(it, d, k)
	if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))):
		for r in J.iter((it.get("ro") if it is Dictionary else J.g(it, "ro"))):
			if J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k):
				n = J.add(n, (r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)))
				pass
			pass
		pass
	if J.t((it.get("so") if it is Dictionary else J.g(it, "so"))):
		n = J.add(n, L_GameSpirit.soStat(it, k))
		pass
	return n

static func itStats(it = null):
	var d = J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var o = {}
	for k in J.keys((d.get("stats") if d is Dictionary else J.g(d, "stats"))):
		J.si(o, k, baseStat(it, d, k))
		pass
	if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))):
		for r in J.iter((it.get("ro") if it is Dictionary else J.g(it, "ro"))):
			J.si(o, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), J.add((J.gi(o, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))) if J.t(J.gi(o, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)))) else 0.0), (r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))))
			pass
		pass
	if J.t((it.get("so") if it is Dictionary else J.g(it, "so"))):
		for k_1 in J.keys(ROLL_KEYS):
			var v = L_GameSpirit.soStat(it, k_1)
			if (v is Array or v is Dictionary or (v and v == v)):
				J.si(o, k_1, J.add((J.gi(o, k_1) if J.t(J.gi(o, k_1)) else 0.0), v))
				pass
			pass
		pass
	return o

static func G__f(k = null):
	var n = 0.0
	if ((S is Array or S is Dictionary or (S and S == S)) and J.t((S.get("equip") if S is Dictionary else J.g(S, "equip")))):
		for sl in J.keys((S.get("equip") if S is Dictionary else J.g(S, "equip"))):
			var it = J.gi((S.get("equip") if S is Dictionary else J.g(S, "equip")), sl)
			if ((it is Array or it is Dictionary or (it and it == it)) and J.t(J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))):
				n = J.add(n, itStat(it, k))
				pass
			pass
		pass
	return J.add(n, L_GameFaithStory.xb(k))

static func A(k = null):
	return J.add(J.gi(J.g((S.get("player") if S is Dictionary else J.g(S, "player")), "stats"), k), J.fcall(G, [k]))

static func sk(id = null):
	var _t1 = (J.g((S.get("player") if S is Dictionary else J.g(S, "player")), "skills") if J.t(((S.get("player") if S is Dictionary else J.g(S, "player")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else ((S.get("player") if S is Dictionary else J.g(S, "player")) if (S is Array or S is Dictionary or (S and S == S)) else S))
	return ((J.gi(J.g((S.get("player") if S is Dictionary else J.g(S, "player")), "skills"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.gi(J.g((S.get("player") if S is Dictionary else J.g(S, "player")), "skills"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else 0.0)

static func hasFlag(f = null):
	var _f1 = func(it = null):
		return (J.eq(J.g(J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "flag"), f) if J.t((J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
	var _t2 = (J.mc_some(J.call_static("Object", "values", [(S.get("equip") if S is Dictionary else J.g(S, "equip"))]), _f1) if J.t((not not ((S is Array or S is Dictionary or (S and S == S)) and J.t((S.get("equip") if S is Dictionary else J.g(S, "equip")))))) else (not not ((S is Array or S is Dictionary or (S and S == S)) and J.t((S.get("equip") if S is Dictionary else J.g(S, "equip"))))))
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (L_GameProgression.capOn("bone2") if J.t((f is String and f == "thorns")) else (f is String and f == "thorns")))

static func twLvl(f = null):
	return (6.0 + J.m_round((J.n(f) * 0.5)))

static func twRank(f = null):
	return J.m_min_v([5.0, (2.0 + J.m_floor(J.div(J.n(f), 25.0)))])

static func twHpF(f = null):
	return (f if J.le(f, 60.0) else (60.0 + ((J.n(f) - 60.0) * 1.5)))

static func twAtkF(f = null):
	return (f if J.le(f, 60.0) else (60.0 + ((J.n(f) - 60.0) * 1.5)))

static func recLv(f = null):
	return ((10.0 + J.m_round((J.n(f) * 0.5))) if J.le(f, 60.0) else (40.0 + J.m_round(((J.n(f) - 60.0) * 1.2))))

static func towerStats(f = null, lvl = null, hf = null, af = null, boss = null, elite = null):
	var hp = (((((14.0 * J.n((TW.get("hp0") if TW is Dictionary else J.g(TW, "hp0")))) * J.m_pow(J.add(1.0, (TW.get("hpG") if TW is Dictionary else J.g(TW, "hpG"))), (J.n(twHpF(f)) - 1.0))) * J.n(hf)) * J.n((DIFF.get("hp") if DIFF is Dictionary else J.g(DIFF, "hp")))) * (1.0 + (0.16 * (J.n(lvl) - 1.0))))
	var atk = (((((3.2 * J.n((TW.get("atk0") if TW is Dictionary else J.g(TW, "atk0")))) * J.m_pow(J.add(1.0, (TW.get("atkG") if TW is Dictionary else J.g(TW, "atkG"))), (J.n(twAtkF(f)) - 1.0))) * J.n(af)) * J.n((DIFF.get("atk") if DIFF is Dictionary else J.g(DIFF, "atk")))) * (1.0 + (0.12 * (J.n(lvl) - 1.0))))
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		hp = (J.n(hp) * (2.2 + (5.8 * J.div(J.n(f), 100.0))))
		atk = (J.n(atk) * (1.2 + (0.8 * J.div(J.n(f), 100.0))))
		if (f is float and f == 100.0):
			hp = (J.n(hp) * 1.6)
			atk = (J.n(atk) * 1.35)
			pass
		pass
	if (elite is Array or elite is Dictionary or (elite and elite == elite)):
		hp = (J.n(hp) * 1.5)
		atk = (J.n(atk) * 1.3)
		pass
	return {"hp": J.m_round(hp), "atk": J.m_max_v([1.0, J.m_round(atk)])}

static func twMinion(f = null, lvl = null, hf = null, af = null, boss = null, elite = null):
	var s = L_GamePlayer.mobStats(5.0, lvl, hf, af, boss, elite)
	var k = (1.0 + (J.n(TW_MINION) * J.n(f)))
	return {"hp": J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(k))), "atk": J.m_max_v([1.0, J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(k)))])}

static func minionBase(m = null):
	return (twMinion((m.get("tw") if m is Dictionary else J.g(m, "tw")), (m.get("lvl") if m is Dictionary else J.g(m, "lvl")), (m.get("hf") if m is Dictionary else J.g(m, "hf")), (m.get("af") if m is Dictionary else J.g(m, "af")), (m.get("boss") if m is Dictionary else J.g(m, "boss")), (m.get("elite") if m is Dictionary else J.g(m, "elite"))) if J.t((m.get("tw") if m is Dictionary else J.g(m, "tw"))) else L_GamePlayer.mobStats((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), (m.get("lvl") if m is Dictionary else J.g(m, "lvl")), (m.get("hf") if m is Dictionary else J.g(m, "hf")), (m.get("af") if m is Dictionary else J.g(m, "af")), (m.get("boss") if m is Dictionary else J.g(m, "boss")), (m.get("elite") if m is Dictionary else J.g(m, "elite"))))

static func makeTowerEnemy(f = null, boss = null, adj = null):
	var lvl = J.add(J.add(twLvl(f), (2.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else 0.0)), (adj if (adj is Array or adj is Dictionary or (adj and adj == adj)) else 0.0))
	var name = null
	var role = null
	var hf = 1.0
	var af = 1.0
	var shown = null
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		name = J.gi(TW_BOSS, J.mod((J.div(J.n(f), 10.0) - 1.0), (float(TW_BOSS.size()) if TW_BOSS is Array else J.length_(TW_BOSS))))
		role = "reaper"
		if J.gt(f, 100.0):
			shown = ("Abyssal " + J.mc_replace(name, _RE0, ""))
			pass
		pass
	else:
		var t = pick(TW_MOBS)
		name = (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))
		role = (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0))
		hf = (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0))
		af = (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))
		pass
	var elite = (J.lt(J.m_random(), L_GameGateRules.eliteChance()) if J.t((not (boss is Array or boss is Dictionary or (boss and boss == boss)))) else (not (boss is Array or boss is Dictionary or (boss and boss == boss))))
	var s = towerStats(f, lvl, hf, af, boss, elite)
	var _o3 = S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": (shown if (shown is Array or shown is Dictionary or (shown and shown == shown)) else (((J.s(pick(ELITE)) + " ") if (elite is Array or elite is Dictionary or (elite and elite == elite)) else "") + J.s(name))), "base": name, "role": role, "rankI": twRank(f), "tw": f, "lvl": lvl, "hf": hf, "af": af, "boss": boss, "elite": elite, "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		L_GameGateRules.giveAbility(e, J.gi(L_GameGateRules.GATE_ABIL, J.mod((J.div(J.n(f), 10.0) - 1.0), (float(L_GameGateRules.GATE_ABIL.size()) if L_GameGateRules.GATE_ABIL is Array else J.length_(L_GameGateRules.GATE_ABIL)))), (1.0 if J.ge(f, 50.0) else 0.0))
		if (L_GameBossKits.BOSS_KITS_ON is Array or L_GameBossKits.BOSS_KITS_ON is Dictionary or (L_GameBossKits.BOSS_KITS_ON and L_GameBossKits.BOSS_KITS_ON == L_GameBossKits.BOSS_KITS_ON)):
			L_GameBossKits.giveKit(e, L_GameBossKits.wardenKit(f))
			pass
		pass
	return e

static func spawnTowerOne(list = null, f = null, adj = null):
	var e = null
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 40.0)):
			break
		e = makeTowerEnemy(f, false, adj)
		var _f2 = func(x = null):
			return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "mender")
		if not (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") and J.mc_some(list, _f2)):
			break
			pass
		pass
	var _f3 = func(x_1 = null):
		return J.eq((x_1.get("role") if x_1 is Dictionary else J.g(x_1, "role")), "mender")
	if (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") and J.mc_some(list, _f3)):
		var _f4 = func(m = null):
			return (not J.eq((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "mender"))
		var t = pick(J.mc_filter(TW_MOBS, _f4))
		var lvl = (e.get("lvl") if e is Dictionary else J.g(e, "lvl"))
		var s = towerStats(f, lvl, (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), false, false)
		var _t5 = (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))
		if e is Dictionary: e["base"] = _t5
		else: J.sk(e, "base", _t5)
		if e is Dictionary: e["name"] = _t5
		else: J.sk(e, "name", _t5)
		if e is Dictionary: e["role"] = (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0))
		else: J.sk(e, "role", (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)))
		if e is Dictionary: e["hf"] = (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0))
		else: J.sk(e, "hf", (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)))
		if e is Dictionary: e["af"] = (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))
		else: J.sk(e, "af", (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)))
		var _t6 = (s.get("hp") if s is Dictionary else J.g(s, "hp"))
		if e is Dictionary: e["hp"] = _t6
		else: J.sk(e, "hp", _t6)
		if e is Dictionary: e["maxHp"] = _t6
		else: J.sk(e, "maxHp", _t6)
		if e is Dictionary: e["atk"] = (s.get("atk") if s is Dictionary else J.g(s, "atk"))
		else: J.sk(e, "atk", (s.get("atk") if s is Dictionary else J.g(s, "atk")))
		if e is Dictionary: e["elite"] = false
		else: J.sk(e, "elite", false)
		pass
	J.mc_push(list, e)

static func infernalWard():
	J.sk((S.get("player") if S is Dictionary else J.g(S, "player")), "shield", J.m_max_v([J.g((S.get("player") if S is Dictionary else J.g(S, "player")), "shield"), J.m_round((J.n(L_GamePlayer.pMax()) * 0.25))]))

static func spawnFloor():
	var r = (S.get("run") if S is Dictionary else J.g(S, "run"))
	var f = (r.get("tw") if r is Dictionary else J.g(r, "tw"))
	var boss = J.eq(J.mod(f, 10.0), 0.0)
	var list = []
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		J.mc_push(list, makeTowerEnemy(f, true))
		var adds = (4.0 if (f is float and f == 100.0) else (3.0 if J.ge(f, 50.0) else 2.0))
		var i = 0.0
		var _first1 = true
		while true:
			if not _first1:
				i = J.n(i) + 1.0
				pass
			_first1 = false
			if not (J.lt(i, adds)):
				break
			spawnTowerOne(list, f, (-1.0))
			pass
		pass
	else:
		var n = (3.0 if J.lt(f, 30.0) else ((3.0 + (1.0 if (J.m_random() < 0.5) else 0.0)) if J.lt(f, 70.0) else 4.0))
		var i_1 = 0.0
		var _first2 = true
		while true:
			if not _first2:
				i_1 = J.n(i_1) + 1.0
				pass
			_first2 = false
			if not (J.lt(i_1, n)):
				break
			spawnTowerOne(list, f, 0.0)
			pass
		pass
	foeScale(list, (TW.get("foeAtk") if TW is Dictionary else J.g(TW, "foeAtk")))
	L_GamePhasesTown.affixAll(list)
	if r is Dictionary: r["enemies"] = list
	else: J.sk(r, "enemies", list)
	if r is Dictionary: r["corpses"] = []
	else: J.sk(r, "corpses", [])
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	if r is Dictionary: r["turn"] = 1.0
	else: J.sk(r, "turn", 1.0)
	if r is Dictionary: r["fx"] = {}
	else: J.sk(r, "fx", {})
	if r is Dictionary: r["target"] = J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id")
	else: J.sk(r, "target", J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id"))
	if r is Dictionary: r["loot"] = []
	else: J.sk(r, "loot", [])
	if r is Dictionary: r["spoils"] = []
	else: J.sk(r, "spoils", [])
	if r is Dictionary: r["lostLoot"] = []
	else: J.sk(r, "lostLoot", [])
	if r is Dictionary: r["cmd"] = {}
	else: J.sk(r, "cmd", {})
	if r is Dictionary: r["taunt"] = 0.0
	else: J.sk(r, "taunt", 0.0)
	L_GameGateRules.roomStart(list)
	J.fcall(L_GameRuns.log_, [((("Floor " + J.s(f)) + ". The warden of this tier is waiting.") if (boss is Array or boss is Dictionary or (boss and boss == boss)) else (("Floor " + J.s(f)) + "."))])
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		L_GameFaithStory.bossSpeaks((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "hi")
		L_Fx.fxe("boss", (list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)))
		pass
	if J.t(hasFlag("infernal")):
		infernalWard()
		pass
	L_GameRuns.snapRoom()

static func towerStarts():
	var a = [1.0]
	var k = 1.0
	var _first1 = true
	while true:
		if not _first1:
			k = J.n(k) + 1.0
			pass
		_first1 = false
		if not (J.le((J.n(k) * 10.0), J.g((S.get("tower") if S is Dictionary else J.g(S, "tower")), "best"))):
			break
		J.mc_push(a, ((J.n(k) * 10.0) + 1.0))
		pass
	if (J.t(L_GameAbbey.hasInsc("tower")) and not J.mc_includes(a, 11.0)):
		J.mc_push(a, 11.0)
		pass
	return a

static func towerBossLoot(f = null, r = null):
	if J.gt(f, 100.0):
		var g = (40.0 * J.n(f))
		var _f1 = func(d = null):
			var _t2 = (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
			return ((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), ABBEY)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var pool = J.mc_filter(J.call_static("Object", "values", [ITEM]), _f1)
		J.sk_acc(r, "gold", J.add((J.g(r, "gold") if J.t(J.g(r, "gold")) else 0.0), g))
		J.mc_push((r.get("loot") if r is Dictionary else J.g(r, "loot")), J.g(pick(pool), "id"))
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("The abyssal warden of floor " + J.s(f)) + " leaves ") + J.s(g)) + " gold and a legendary behind."), "c": "ok"})
		L_GamePurse.psAbyssDrop(f, r)
		return null
	for id in J.iter((J.gi(TW_IDS, f) if J.t(J.gi(TW_IDS, f)) else [])):
		var first = (not J.t(J.gi(J.g((S.get("tower") if S is Dictionary else J.g(S, "tower")), "got"), id)))
		if ((first is Array or first is Dictionary or (first and first == first)) or J.lt(J.m_random(), (TW.get("repeat") if TW is Dictionary else J.g(TW, "repeat")))):
			J.si(J.g((S.get("tower") if S is Dictionary else J.g(S, "tower")), "got"), id, true)
			if (not (first is Array or first is Dictionary or (first and first == first)) and J.t(ownsItem(id))):
				var g_1 = (30.0 * J.n(f))
				J.sk_acc(r, "gold", J.add((J.g(r, "gold") if J.t(J.g(r, "gold")) else 0.0), g_1))
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("The warden drops another " + J.s(J.g(J.gi(ITEM, id), "name"))) + ", but you already carry one. You melt it down for ") + J.s(g_1)) + " gold."), "c": "ok"})
				continue
				pass
			var it = L_GameRuns.addItem(id)
			if (it is Array or it is Dictionary or (it and it == it)):
				J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
				pass
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((((("First conquest of floor " + J.s(f)) + ": ") if (first is Array or first is Dictionary or (first and first == first)) else "The warden drops another: ") + J.s(J.g(J.gi(ITEM, id), "name"))) + "."), "c": "ok"})
			pass
		pass

static func towerTable(f = null, role = null, boss = null, elite = null):
	var key = ("T|" + J.mc_join([f, role, (1.0 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else 0.0), (1.0 if (elite is Array or elite is Dictionary or (elite and elite == elite)) else 0.0)], "|"))
	if J.t(J.gi(tcache, key)):
		return J.gi(tcache, key)
	var g = J.m_min_v([5.0, (2.0 + (J.n(f) * 0.03))])
	var lo = J.m_floor(g)
	var hi = J.m_min_v([5.0, J.add(lo, 1.0)])
	var a = (J.n(g) - J.n(lo))
	var _f1 = func(w = null, t = null):
		return ((J.n(w) * (1.0 - J.n(a))) + (J.n(J.gi(J.gi(TIER_W, hi), t)) * J.n(a)))
	var base = J.mc_map(J.gi(TIER_W, lo), _f1)
	var nx = J.gi(TIER_W, hi)
	var _f2 = func(w_1 = null, t_1 = null):
		return (J.div(J.n(J.add((J.n(w_1) * 2.0), J.gi(nx, t_1))), 3.0) if ((boss is Array or boss is Dictionary or (boss and boss == boss)) or (elite is Array or elite is Dictionary or (elite and elite == elite))) else w_1)
	var tw = J.mc_map(base, _f2)
	var bias = (J.gi(ROLE_BIAS, role) if J.t(J.gi(ROLE_BIAS, role)) else {})
	var rows = []
	var t_2 = [null]
	t_2[0] = 0.0
	var _first3 = true
	while true:
		if not _first3:
			t_2[0] = J.n(t_2[0]) + 1.0
			pass
		_first3 = false
		if not (J.lt(t_2[0], 5.0)):
			break
		if not J.t(J.gi(tw, t_2[0])):
			continue
			pass
		var _f4 = func(d = null):
			var _t5 = (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), t_2[0]) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
			return ((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), ABBEY)) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		var el = J.mc_filter(J.call_static("Object", "values", [ITEM]), _f4)
		var _f6 = func(d_1 = null):
			return (J.n((J.gi(bias, (d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot"))) if J.t(J.gi(bias, (d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot")))) else 1.0)) * (3.0 if J.eq((d_1.get("set") if d_1 is Dictionary else J.g(d_1, "set")), lo) else 1.0))
		var raw = J.mc_map(el, _f6)
		var _f7 = func(x = null, y = null):
			return J.add(x, y)
		var sum = J.mc_reduce(raw, _f7, 0.0)
		var _f8 = func(d_2 = null, i = null):
			return J.mc_push(rows, {"id": (d_2.get("id") if d_2 is Dictionary else J.g(d_2, "id")), "p": J.div(J.div((J.n(J.gi(tw, t_2[0])) * J.n(J.gi(raw, i))), J.n(sum)), 100.0)})
		J.mc_forEach(el, _f8)
		pass
	J.si(tcache, key, rows)
	return rows

static func pierceMul(p = null):
	return ((((J.n(L_GameBuilds.endureK()) * (1.25 if J.t(hasFlag("ruin")) else 1.0)) * (1.0 + J.div(J.n(L_GameFaithStory.xb("dmgp")), 100.0))) * (1.15 if (((S is Array or S is Dictionary or (S and S == S)) and J.t((S.get("run") if S is Dictionary else J.g(S, "run")))) and J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "bless"))) else 1.0)) * (1.0 - (J.n(foeArmor()) * (1.0 - J.n(p)))))

static func dmgMul():
	return (J.n(pierceMul(0.0)) * J.n(L_GamePhyl.hungerDmgK()))

static func enrage(e = null):
	return ((1.0 + (J.m_max_v([0.0, (J.n(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "turn")) - 8.0)]) * (0.12 if J.eq((e.get("tw") if e is Dictionary else J.g(e, "tw")), 100.0) else 0.07))) if (J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) else 1.0)

static func farmK(di = null, lvl = null):
	var t = clamp_(J.div((((J.n(lvl) - J.n(J.gi(SAFE, di))) - J.n(ngpRec(di))) - J.n((DIFF.get("farmFrom") if DIFF is Dictionary else J.g(DIFF, "farmFrom")))), (J.n((DIFF.get("farmTo") if DIFF is Dictionary else J.g(DIFF, "farmTo"))) - J.n((DIFF.get("farmFrom") if DIFF is Dictionary else J.g(DIFF, "farmFrom"))))), 0.0, 1.0)
	return (1.0 - ((1.0 - J.n((DIFF.get("farmMin") if DIFF is Dictionary else J.g(DIFF, "farmMin")))) * J.n(t)))

static func recShift(di = null, f = null):
	var a = J.gi(REC_AT, di)
	var _f1 = func(g = null, ar = null, fa = null):
		return J.div(((J.n(g) * J.n(g)) * J.n(fa)), (1.0 - J.n(ar)))
	var k = _f1
	var _f2 = func(t = null):
		return ((1.0 + (J.n(LV_HP) * J.n(t))) * (1.0 + (J.n(LV_ATK) * J.n(t))))
	var grow = _f2
	var R = (((J.div(J.n(J.fcall(k, [J.gi((DIFF.get("gate") if DIFF is Dictionary else J.g(DIFF, "gate")), di), J.gi((DIFF.get("armor") if DIFF is Dictionary else J.g(DIFF, "armor")), di), J.gi((DIFF.get("foeAtk") if DIFF is Dictionary else J.g(DIFF, "foeAtk")), di)])), J.n(J.fcall(k, [(a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)), (a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)), (a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0))]))) * J.n(J.fcall(grow, [J.add(J.g(J.gi(RK, di), "lv"), 1.0)]))) * J.n((f if (f is Array or f is Dictionary or (f and f == f)) else 1.0))) * J.n((f if (f is Array or f is Dictionary or (f and f == f)) else 1.0)))
	var A_ = (J.n(LV_HP) * J.n(LV_ATK))
	var B = J.add(LV_HP, LV_ATK)
	return (J.div(((-J.n(B)) + J.m_sqrt(J.m_max_v([0.0, ((J.n(B) * J.n(B)) - ((4.0 * J.n(A_)) * (1.0 - J.n(R))))]))), (2.0 * J.n(A_))) - J.n(J.add((a[3] if a is Array and a.size() > 3 else J.gi(a, 3.0)), 1.0)))

static func ngpRec(di = null):
	var f = (ngpFoeAt(ngpGate(di)) * pactFoeK() if ((J.eq(J.typeof_(J.fv(ngpFoe)), "function") and (S is Array or S is Dictionary or (S and S == S))) and J.gt((S.get("ngp") if S is Dictionary else J.g(S, "ngp")), 0.0)) else 1.0)
	return (0.0 if (f is float and f == 1.0) else (J.n(REC_NGP) * (J.n(recShift(di, f)) - J.n(recShift(di)))))

static func gateRec(di = null):
	return J.m_max_v([1.0, J.m_round(J.add(J.add(J.gi(REC_BASE, di), recShift(di)), ngpRec(di)))])

static func tierRaw(di = null, h = null, f = null):
	var share = REC_TIER_GATE.get(int(J.n(di)), REC_TIER) if di != null else REC_TIER
	return J.add(J.add(J.add(J.gi(REC_BASE, di), recShift(di)), ngpRec(di)), (J.n((J.gi(share, h) if J.t(J.gi(share, h)) else 1.0)) * (J.n(recShift(di, f)) - J.n(recShift(di)))))

static func tierRec(di = null, h = null):
	var r = gateRec(di)
	var t = 1.0
	var _first1 = true
	while true:
		if not _first1:
			t = J.n(t) + 1.0
			pass
		_first1 = false
		if not ((J.le(t, (h if (h is Array or h is Dictionary or (h and h == h)) else 0.0)) and J.lt(t, (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT))))):
			break
		r = J.m_max_v([J.add(r, 1.0), J.m_round(tierRaw(di, t, J.g(J.gi(L_GameGateRules.HEAT, t), "foe")))])
		pass
	return r

static func ngpFoe():
	return ((1.0 + (J.n(NGP_FOE) * J.n((((S.get("ngp") if S is Dictionary else J.g(S, "ngp")) if (S is Array or S is Dictionary or (S and S == S)) else S) if J.t(((S.get("ngp") if S is Dictionary else J.g(S, "ngp")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else 0.0)))) * J.n(L_GameAbbey.ngpQuiet()))

static func ngpReward():
	return (((1.0 + (J.n(NGP_REWARD) * J.n((((S.get("ngp") if S is Dictionary else J.g(S, "ngp")) if (S is Array or S is Dictionary or (S and S == S)) else S) if J.t(((S.get("ngp") if S is Dictionary else J.g(S, "ngp")) if (S is Array or S is Dictionary or (S and S == S)) else S)) else 0.0)))) * J.n(L_GameProgression.pactReward())) * J.n(L_GameAsc.ascReward()))

# The New Game+ foe growth at a share of it (NGP_MATCH, NGP_GATE).
static func ngpFoeAt(share = 1.0):
	return 1.0 + (J.n(ngpFoe()) - 1.0) * float(share)

# The sentence that tells the player where New Game+ growth lies lighter (NGP_GATE, NGP_MATCH, RIVAL_NGP); starts with a space.
static func ngpShareTxt():
	var w = roundi(float(NGP_GATE[0]) * 100.0)
	var c = roundi(float(NGP_GATE[1]) * 100.0)
	var k = float(L_GameRivalTrials.RIVAL_NGP)
	var rl = (" The rival comes %d%% lighter, since a cycle meets it earlier in its climb." % roundi((1.0 - k) * 100.0)) if k < 1.0 else ""
	if float(NGP_MATCH) <= 0.0:
		return (" The Rat Warren takes %d%% of that growth and the Sunken Crypt %d%%; sieges and the rival, which rise with your level, take none." % [w, c]) + rl
	return (" The Rat Warren takes %d%% of that growth, the Sunken Crypt %d%%, and sieges and the rival %d%%." % [w, c, roundi(float(NGP_MATCH) * 100.0)]) + rl

# The level past which the rival and secret masters grow (SB_GROW): the top gate's safe level plus how far New Game+
# moves its advice, so a cycle's higher advice is not read as the hero out-levelling it (R106).
static func sbFloor(sg = null):
	return J.n(J.gi(SAFE, sg)) + J.n(ngpRec(sg))

# The pacts that harden foes (Thick Hides, Sharp Claws) as one HP-and-attack factor, so the advice reads them too (R106).
static func pactFoeK():
	var h = 1.0 + (float(L_GameProgression.PACT_HP) if J.t(L_GameProgression.pactOn("hides")) else 0.0)
	var a = 1.0 + (float(L_GameProgression.PACT_ATK) if J.t(L_GameProgression.pactOn("claws")) else 0.0)
	return sqrt(h * a)

# A gate's share of the New Game+ foe growth (NGP_GATE); 1 outside the seven gates.
static func ngpGate(di = null):
	var i = int(J.n(di)) if di != null else -1
	return float(NGP_GATE[i]) if (i >= 0 and i < NGP_GATE.size()) else 1.0

# share: of the New Game+ growth (a gate's NGP_GATE, a siege NGP_MATCH); a rival takes at most NGP_MATCH wherever it is.
static func foeScale(list = null, a = null, share = 1.0):
	var n0 = ngpFoeAt(share)
	var nm = ngpFoeAt(minf(float(share), float(NGP_MATCH)))
	for e in J.iter(list):
		var n = nm if (e is Dictionary and J.t(e.get("rival"))) else n0
		var ch = (J.n(n) * J.n(L_GameModes.custK("foeHp")))
		var ca = ((J.n(a) * J.n(n)) * J.n(L_GameModes.custK("foeAtk")))
		if (not (ch is float and ch == 1.0)):
			var _t1 = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(ch)))])
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			pass
		if (not (ca is float and ca == 1.0)):
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(ca)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(ca)))]))
			pass
		pass

static func foeArmor():
	if not J.t((S.get("run") if S is Dictionary else J.g(S, "run"))):
		return 0.0
	var a = ((TW.get("armor") if TW is Dictionary else J.g(TW, "armor")) if J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "tw")) else (J.n(J.gi((DIFF.get("armor") if DIFF is Dictionary else J.g(DIFF, "armor")), (L_GameRivalTrials.TRIAL_GATE if J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "trial")) else J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "di")))) * J.n((L_GamePhasesTown.siegeArmorK() if J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "siege")) else 1.0))))
	return L_GameRift.sigArmor(((1.0 - J.div((1.0 - J.n(a)), J.n(L_GameGateRules.IRON_ARMOR))) if J.eq(L_GameGateRules.omen(), "ironrain") else a))

static func riftRes(n = null):
	var w = J.gi(DT_IDS, J.mod(((J.n(n) * 7.0) + 2.0), 5.0))
	var r = J.gi(DT_IDS, J.mod((((J.n(n) * 3.0) + J.shr(n, 2.0)) + 4.0), 5.0))
	var o = {}
	J.si(o, w, (-0.25))
	if (not J.eq(r, w)):
		J.si(o, r, 0.25)
		pass
	else:
		var _o1 = o
		var _k2 = J.gi(DT_IDS, J.mod((J.mc_indexOf(DT_IDS, w) + 2.0), 5.0))
		var _t3 = 0.25
		J.si(_o1, _k2, _t3)
		pass
	return o

static func placeRes(r = null):
	r = (r if (r is Array or r is Dictionary or (r and r == r)) else (S.get("run") if S is Dictionary else J.g(S, "run")))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return {}
	return (SIEGE_RES if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (TOWER_RES if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else (L_GameRift.sigRes(riftRes((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else (J.gi(GATE_RES, (r.get("di") if r is Dictionary else J.g(r, "di"))) if J.t(J.gi(GATE_RES, (r.get("di") if r is Dictionary else J.g(r, "di")))) else {}))))

static func foeRes(e = null, ty = null):
	if ((e is Array or e is Dictionary or (e and e == e)) and J.eq((e.get("imm") if e is Dictionary else J.g(e, "imm")), ty)):
		return 1.0
	var _t2 = (-J.n((((e.get("resD") if e is Dictionary else J.g(e, "resD")) if (e is Array or e is Dictionary or (e and e == e)) else e) if J.t(((e.get("resD") if e is Dictionary else J.g(e, "resD")) if (e is Array or e is Dictionary or (e and e == e)) else e)) else 0.0)))
	var _t3 = J.gi(placeRes(), ty)
	var _t5 = J.add(_t2, (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0))
	var _t6 = (J.gi((e.get("res") if e is Dictionary else J.g(e, "res")), ty) if J.t(((e.get("res") if e is Dictionary else J.g(e, "res")) if (e is Array or e is Dictionary or (e and e == e)) else e)) else ((e.get("res") if e is Dictionary else J.g(e, "res")) if (e is Array or e is Dictionary or (e and e == e)) else e))
	var _t8 = J.add(_t5, (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else 0.0))
	var _t9 = (J.gi(J.gi(L_GameKits.KIND_RES, (e.get("base") if e is Dictionary else J.g(e, "base"))), ty) if J.t((J.gi(L_GameKits.KIND_RES, (e.get("base") if e is Dictionary else J.g(e, "base"))) if (e is Array or e is Dictionary or (e and e == e)) else e)) else (J.gi(L_GameKits.KIND_RES, (e.get("base") if e is Dictionary else J.g(e, "base"))) if (e is Array or e is Dictionary or (e and e == e)) else e))
	var v = J.add(_t8, (_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else 0.0))
	if ((ty is String and ty == "phys") and J.eq(L_GameGateRules.omen(), "ironrain")):
		v = J.add(v, IRON_PHYS)
		pass
	v = J.add(v, L_GameWx.wxRes(ty))
	return J.m_min_v([FOE_RES_MAX, v])

static func typeDmg(ty = null):
	var k = (J.g(J.gi(DTYPE, ty), "dmg") if J.t(J.gi(DTYPE, ty)) else J.gi(DTYPE, ty))
	return ((((1.0 + J.div(J.n(J.fcall(G, [k])), 100.0)) if (k is Array or k is Dictionary or (k and k == k)) else 1.0) * J.n((STORM_SHAD if ((ty is String and ty == "shad") and J.eq(L_GameGateRules.omen(), "soulstorm")) else 1.0))) * J.n(L_GameScars.scarDmg(ty)))

static func allyRes(a = null, ty = null):
	if (not (ty is Array or ty is Dictionary or (ty and ty == ty)) or (ty is String and ty == "phys")):
		return 0.0
	if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
		var k = J.g(J.gi(DTYPE, ty), "res")
		return J.add((J.m_min_v([RES_CAP, J.div(J.n(J.fcall(G, [k])), 100.0)]) if (k is Array or k is Dictionary or (k and k == k)) else 0.0), L_GameScars.scarRes(ty))
	var v = 0.0
	for t in J.keys(TRAIT_RES):
		if (J.eq(J.gi(J.gi(TRAIT_RES, t), 0.0), ty) and J.t(L_GameSkillsMarket.hasTrait(a, t))):
			v = J.m_max_v([v, J.gi(J.gi(TRAIT_RES, t), 1.0)])
			pass
		pass
	return v

static func foeHitType(e = null):
	return ("frost" if J.t(L_GamePhasesTown.hasAff(e, "frosty")) else ("fire" if J.t(L_GamePhasesTown.hasAff(e, "burning")) else ("phys" if (not J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker")) else (SIEGE_HITS if (J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) and J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "siege"))) else (TOWER_HITS if (J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) and J.t(J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "tw"))) else (J.gi(GATE_HITS, (J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "di") if J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) else 0.0)) if J.t(J.gi(GATE_HITS, (J.g((S.get("run") if S is Dictionary else J.g(S, "run")), "di") if J.t((S.get("run") if S is Dictionary else J.g(S, "run"))) else 0.0))) else "phys"))))))

static func minionType(m = null):
	var o = L_GameBrew.oilType()
	if (o is Array or o is Dictionary or (o and o == o)):
		return o
	var c = L_GameWorkshop.consType(m)
	if (c is Array or c is Dictionary or (c and c == c)):
		return c
	if J.t(L_GameSkillsMarket.hasTrait(m, "shatterwrought")):
		return ("fire" if J.t((m.get("swt") if m is Dictionary else J.g(m, "swt"))) else "frost")
	if J.t(L_GameSkillsMarket.hasTrait(m, "rimeborn")):
		return "frost"
	if J.t(L_GameSkillsMarket.hasTrait(m, "cinderborn")):
		return "fire"
	if (J.t(L_GameSkillsMarket.hasTrait(m, "venom")) or J.t(L_GameSkillsMarket.hasTrait(m, "necrotic"))):
		return "rot"
	if J.t(L_GameSkillsMarket.hasTrait(m, "bloodfiend")):
		return "shad"
	return "phys"

static func resWord(v = null):
	return ("very weak" if J.le(v, (-0.5)) else ("weak" if J.lt(v, 0.0) else ("resists strongly" if J.ge(v, 0.5) else "resists")))

static func rnd(a = null, b = null):
	return J.add(a, (J.m_random() * (J.n(b) - J.n(a))))

static func pick(a = null):
	return J.gi(a, J.m_floor((J.m_random() * (float(a.size()) if a is Array else J.length_(a)))))

static func clamp_(v = null, a = null, b = null):
	return J.m_max_v([a, J.m_min_v([b, v])])

static func need__f(l = null):
	return J.m_round((J.n((DIFF.get("xpBase") if DIFF is Dictionary else J.g(DIFF, "xpBase"))) * J.m_pow(l, (DIFF.get("xpExp") if DIFF is Dictionary else J.g(DIFF, "xpExp")))))

static func mneed(l = null):
	return J.m_round((36.0 * J.m_pow(l, 1.6)))

static var _RE0 = J.re("^The ", "")
