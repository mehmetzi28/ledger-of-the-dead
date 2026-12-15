# Translated from src/game-phases-town.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePhasesTown
extends RefCounted

static var PHASE_AT = null
static var PHASE_LINES = null
static var AFFIX = null
static var AFFIX_IDS = null
static var SPLIT_MAX = null
static var B_FORGE = null
static var B_OSS = null
static var B_ALT_MANA = null
static var B_ALT_COST = null
static var BUILD = null
static var BUILD_MAX = null
static var BUILD_COST = null
static var SIEGE_OSS_REF = null
static var OPEN_AT = null
static var MEM_MAX = null
static var MEM_HP = null
static var MEM_COST = null
static var HEAD_GOLD = null
static var HEAD_GROW = null
static var HEAD_K = null
static var HEAD_CAP = null
static var HEAD_TOP = null
static var LOADOUT_N = null
static var BOUNTY_N = null
static var BOUNTY_GATE = null
static var BOUNTIES = null
static var BOUNTY_RW = null
static var TOLL_MUL = null
static var TOLL_EXEC = null
static var SOUL_MAX = null
static var ULT_LV = null
static var SIPHON_PIERCE = null
static var SIPHON_LOW = null
static var SIPHON_HEAL = null
static var SIPHON_HEAL_LD = null
static var ULTS = null
static var FUSE_LV = null
static var FUSE_TRAITS = null
static var FUSE_MAX = null
static var FUSE_GOLD = null
static var NICK_MAX = null
static var ARMY_SORTS = null
static var DUST_TIER = null
static var TEMPER_GOLD = null
static var TEMPER_STEP = null
static var TEMPER_GROW = null
static var AWAKEN_MAX = null
static var AWAKEN_K = null
static var AWAKEN_GOLD = null
static var AWAKEN_GROW = null
static var AWAKEN_DUST = null
static var AWAKEN_FLAT = null
static var AWAKEN_TXT = null
static var AWAKEN_RN = null
static var SIEGE_BUILT = null
static var SIEGE_GAP = null
static var SIEGE_WAVES = null
static var SIEGE_LV = null
static var SIEGE_HP = null
static var SIEGE_ATK = null
static var SIEGE_XP = null
static var SIEGE_BOSS_LV = null
static var SIEGE_MOVE = null
static var SIEGE_GOLD = null
static var SIEGE_DUST = null
static var SIEGE_DROP = null
static var SIEGE_REPAIR = null
static var SIEGE_FINE = null
static var SIEGE_FINE_MAX = null
static var SIEGE_CRYPT = null
static var SIEGE_OSS_GAP = null
static var SIEGE_ALT = null
static var SIEGE_FORGE = null
static var SIEGE_WALL = null
static var SIEGE_FOES = null
static var SIEGE_BOSS = null
static var SIEGE_WAVE = null
static var SIEGE_NAMES = null
static var SIEGE_PERK = null
static var siegeOpen = null

static func _top():
	PHASE_AT = 0.5
	PHASE_LINES = J.data("game_phases_town", "PHASE_LINES")
	AFFIX = J.data("game_phases_town", "AFFIX")
	AFFIX_IDS = J.call_static("Object", "keys", [AFFIX])
	SPLIT_MAX = 6.0
	B_FORGE = 0.15
	B_OSS = 3.0
	B_ALT_MANA = 0.05
	B_ALT_COST = 0.12
	var _f1 = func(n = null):
		return (((((("+" + J.s(n)) + " army slot") + ("s" if J.gt(n, 1.0) else "")) + ", +") + J.s((J.n(L_GamePlayer.RESERVE_CRYPT) * J.n(n)))) + " Reserve places")
	var _f2 = func(n_1 = null):
		return (("reforging and enchanting " + J.s(b100((J.n(B_FORGE) * J.n(n_1))))) + "% cheaper")
	var _f3 = func(n_2 = null):
		return (("+" + J.s((J.n(B_OSS) * J.n(n_2)))) + "% raise chance")
	var _f4 = func(n_3 = null):
		return (((("+" + J.s(b100((J.n(B_ALT_MANA) * J.n(n_3))))) + "% max mana, Bone Altar ") + J.s(b100((J.n(B_ALT_COST) * J.n(n_3))))) + "% cheaper")
	BUILD = {"crypt": {"name": "Crypt", "desc": (((("+1 army slot per level. Also lifts the cap of " + J.s(L_GamePlayer.ARMY_CAP)) + " slots by one per level, and adds ") + J.s(L_GamePlayer.RESERVE_CRYPT)) + " places to the Reserve."), "now": _f1}, "forge": {"name": "Forge", "desc": (((("Reforging costs " + J.s(b100(B_FORGE))) + "% less gold, and enchanting ") + J.s(b100(B_FORGE))) + "% less bone dust, per level."), "now": _f2, "step": 1.0}, "ossuary": {"name": "Ossuary", "desc": (("+" + J.s(B_OSS)) + "% raise chance per level."), "now": _f3, "step": 1.0}, "altar": {"name": "Altar", "desc": (((("+" + J.s(b100(B_ALT_MANA))) + "% max mana per level, and the Bone Altar costs ") + J.s(b100(B_ALT_COST))) + "% less per level."), "now": _f4}}
	BUILD_MAX = 5.0
	BUILD_COST = [[1500.0, 0.0], [5000.0, 30.0], [14000.0, 90.0], [30000.0, 180.0], [60000.0, 300.0]]
	SIEGE_OSS_REF = 3.0
	OPEN_AT = {"town": 2.0, "faith": 3.0, "tower": 3.0}
	MEM_MAX = 200.0
	MEM_HP = 0.05
	MEM_COST = 0.6
	HEAD_GOLD = 3000.0
	HEAD_GROW = 1.5
	HEAD_K = 0.005
	HEAD_CAP = 0.06
	HEAD_TOP = 60.0
	LOADOUT_N = 3.0
	BOUNTY_N = 3.0
	BOUNTY_GATE = 0.3
	var _f5 = func(n_4 = null):
		return (("Defeat " + J.s(n_4)) + " foes")
	var _f6 = func(n_5 = null):
		return (("Defeat " + J.s(n_5)) + " elites")
	var _f7 = func(n_6 = null):
		return (("Raise " + J.s(n_6)) + " of the dead")
	var _f8 = func(n_7 = null):
		return (("Win " + J.s(n_7)) + " rooms or floors")
	var _f9 = func(n_8 = null):
		return (("Defeat " + J.s(n_8)) + " bosses or wardens")
	var _f10 = func():
		return "Clear today's cursed gate"
	var _f11 = func():
		return J.ge(J.g(L_GameGateRules.dayMod(), "gi"), 0.0)
	var _f12 = func():
		return "Clear a gate without losing HP"
	var _f13 = func():
		return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")])))))
	var _f14 = func(n_9 = null):
		return (("Go through " + J.s(n_9)) + " bloodied arches")
	var _f15 = func(n_10 = null):
		return (("Give your army " + J.s(n_10)) + " orders")
	var _f16 = func():
		return (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 0.0)
	var _f17 = func(n_11 = null):
		return (("Climb " + J.s(n_11)) + " floors of the Hell Tower")
	var _f18 = func():
		return towerOpen()
	var _f19 = func(n_12 = null):
		return (("Poison foes " + J.s(n_12)) + " times")
	var _f20 = func():
		var _f21 = func(m = null):
			return L_GameSkillsMarket.hasTrait(m, "venom")
		return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f21)
	BOUNTIES = {"kills": {"t": _f5, "n": 50.0, "w": 1.0, "key": null}, "elites": {"t": _f6, "n": 4.0, "w": 2.0, "key": "elites"}, "raise": {"t": _f7, "n": 6.0, "w": 1.0, "key": "raised"}, "rooms": {"t": _f8, "n": 12.0, "w": 2.0, "key": "rooms"}, "bosses": {"t": _f9, "n": 3.0, "w": 2.0, "key": "bosses"}, "cursed": {"t": _f10, "n": 1.0, "w": 2.0, "key": "cursed", "ok": _f11}, "flawless": {"t": _f12, "n": 1.0, "w": 1.0, "key": "flawless", "ok": _f13}, "arch": {"t": _f14, "n": 3.0, "w": 2.0, "key": "archs"}, "orders": {"t": _f15, "n": 8.0, "w": 1.0, "key": "commands", "ok": _f16}, "floors": {"t": _f17, "n": 6.0, "w": 2.0, "key": "floors", "ok": _f18}, "poison": {"t": _f19, "n": 30.0, "w": 1.0, "key": "poisoned", "ok": _f20}}
	BOUNTY_RW = ["gold", "gold", "gold", "salt", "dust", "dust", "gear"]
	TOLL_MUL = 4.0
	TOLL_EXEC = 0.2
	SOUL_MAX = 5.0
	ULT_LV = 20.0
	SIPHON_PIERCE = 0.25
	SIPHON_LOW = 0.3
	SIPHON_HEAL = 0.35
	SIPHON_HEAL_LD = 0.8
	ULTS = {"toll": {"name": "Death's Toll", "desc": (((("Every foe takes " + J.s((J.n(TOLL_MUL) * 100.0))) + "% of your Siphon, ignoring armor. Foes other than bosses left below ") + J.s((J.n(TOLL_EXEC) * 100.0))) + "% HP die outright.")}, "rise": {"name": "Unholy Resurrection", "desc": "Every downed minion rises at full HP and the rest heal fully; you heal 40% of your max HP, and your army deals 50% more damage for 3 turns."}, "prison": {"name": "Soul Prison", "desc": "Every foe is frozen for 2 turns (bosses 1), breaking any charging move, and takes 30% more damage for 3 turns."}, "requiem": {"name": "Requiem", "desc": (("At the end of this turn every standing minion acts again, at " + J.s(J.m_round((J.n(L_GameData.REQUIEM_MUL) * 100.0)))) + "% damage.")}, "longname": {"name": "The Long Name", "desc": (("For " + J.s(L_GameData.LNAME_TURNS)) + " turns, every foe that falls (bosses excepted) rises at once as a thrall that fights for you this room.")}}
	FUSE_LV = 1.0
	FUSE_TRAITS = 3.0
	FUSE_MAX = 2.0
	FUSE_GOLD = 60.0
	NICK_MAX = 16.0
	ARMY_SORTS = {"power": "Strongest", "role": "By role", "level": "By level"}
	DUST_TIER = [1.0, 1.0, 2.0, 4.0, 7.0]
	TEMPER_GOLD = 150.0
	TEMPER_STEP = 0.25
	TEMPER_GROW = 1.5
	AWAKEN_MAX = 5.0
	AWAKEN_K = 0.08
	AWAKEN_GOLD = 4000.0
	AWAKEN_GROW = 2.0
	AWAKEN_DUST = 20.0
	AWAKEN_FLAT = {"slot": 1.0, "regen": 1.0}
	AWAKEN_TXT = (((("Each rank adds " + J.s(J.m_round((J.n(AWAKEN_K) * 100.0)))) + "% to the unique's own stats (army slots and mana per turn excepted), up to ") + J.s(AWAKEN_MAX)) + " ranks. It costs gold, bone dust and hearts of the boss or warden that drops it.")
	AWAKEN_RN = ["", "I", "II", "III", "IV", "V"]
	SIEGE_BUILT = 2.0
	SIEGE_GAP = [7.0, 10.0]
	SIEGE_WAVES = 3.0
	SIEGE_LV = 1.0
	SIEGE_HP = 2.2
	SIEGE_ATK = 2.5
	SIEGE_XP = 0.4
	SIEGE_BOSS_LV = 1.0
	SIEGE_MOVE = "decree"
	SIEGE_GOLD = 1.5
	SIEGE_DUST = 1.0
	SIEGE_DROP = 0.5
	SIEGE_REPAIR = 0.5
	SIEGE_FINE = 0.1
	SIEGE_FINE_MAX = 1.0
	SIEGE_CRYPT = 0.05
	SIEGE_OSS_GAP = 2.0
	SIEGE_ALT = 0.1
	SIEGE_FORGE = 0.05
	SIEGE_WALL = 2.0
	SIEGE_FOES = {"vanguard": ["Militia Spearman", 1.3, 0.85], "striker": ["Crossbowman", 0.9, 1.25], "mender": ["Chaplain", 0.8, 0.8], "reaper": ["Witch-hunter", 1.1, 1.2]}
	SIEGE_BOSS = "Inquisitor Captain"
	SIEGE_WAVE = [["vanguard", "vanguard", "striker"], ["vanguard", "striker", "mender", "reaper"], ["boss", "vanguard", "striker", "mender"]]
	var _f22 = func(f = null):
		return (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))
	SIEGE_NAMES = J.mc_concat(J.mc_map(J.call_static("Object", "values", [SIEGE_FOES]), _f22), [SIEGE_BOSS])
	var _f23 = func(n_13 = null):
		return (("minions have +" + J.s(b100((J.n(SIEGE_CRYPT) * J.n(n_13))))) + "% max HP")
	var _f24 = func(n_14 = null):
		var g = (J.n(SIEGE_OSS_GAP) * J.m_max_v([0.0, (J.n(J.add(SIEGE_OSS_REF, 1.0)) - J.n(n_14))]))
		return ("a fallen attacker rises for you at waves 2 and 3, at its " + (("level -" + J.s(g)) if (g is Array or g is Dictionary or (g and g == g)) else "own level"))
	var _f25 = func(n_15 = null):
		return (("waves 2 and 3 start with +" + J.s(b100((J.n(SIEGE_ALT) * J.n(n_15))))) + "% mana")
	var _f26 = func(n_16 = null):
		return (("attackers have " + J.s(b100((J.n(SIEGE_FORGE) * J.n(n_16))))) + "% less armor")
	SIEGE_PERK = {"crypt": {"t": _f23, "d": (("Minions have +" + J.s(b100(SIEGE_CRYPT))) + "% max HP per level.")}, "ossuary": {"t": _f24, "d": (((("At the start of waves 2 and 3 one fallen attacker rises to fight for you for the rest of the siege, " + J.s((J.n(SIEGE_OSS_GAP) * J.n(SIEGE_OSS_REF)))) + " levels below its own at level 1 and ") + J.s(SIEGE_OSS_GAP)) + " fewer per level.")}, "altar": {"t": _f25, "d": (("Waves 2 and 3 start with +" + J.s(b100(SIEGE_ALT))) + "% of your max mana per level.")}, "forge": {"t": _f26, "d": (("Attackers have " + J.s(b100(SIEGE_FORGE))) + "% less armor per level.")}}
	var _f27 = func():
		var _t28 = (townOpen() if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
		var _t29 = (J.ge(builtLevels(), SIEGE_BUILT) if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else _t28)
		return (J.gt(L_GameModes.custK("siege"), 0.0) if (_t29 is Array or _t29 is Dictionary or (_t29 and _t29 == _t29)) else _t29)
	siegeOpen = _f27

static func phaseAt():
	return (L_GameGateRules.BRUTAL_PHASE if J.ge(L_GameGateRules.runHeat(), 2.0) else PHASE_AT)

static func checkPhase():
	if not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
		return null
		pass
	for e in J.iter(L_GameRuns.liveFoes()):
		if ((((((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and J.t((e.get("abil") if e is Dictionary else J.g(e, "abil")))) and not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))) and not J.t((e.get("hunger") if e is Dictionary else J.g(e, "hunger")))) and (((J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) or J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) or J.ge((e.get("rankI") if e is Dictionary else J.g(e, "rankI")), 1.0)) or J.ge(L_GameGateRules.runHeat(), 2.0))) and J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), (J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(((e.get("pgAt") if e is Dictionary else J.g(e, "pgAt")) if J.t((e.get("pgAt") if e is Dictionary else J.g(e, "pgAt"))) else phaseAt()))))) and not J.t(L_GamePantheon.hibernates(e))):
			if e is Dictionary: e["phase2"] = true
			else: J.sk(e, "phase2", true)
			if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
			else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
			if e is Dictionary: e["alt"] = true
			else: J.sk(e, "alt", true)
			if e is Dictionary: e["abilT"] = J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0])
			else: J.sk(e, "abilT", J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0]))
			if J.t((e.get("reck") if e is Dictionary else J.g(e, "reck"))):
				L_GameRivalArc.reckLastPage(e)
				pass
			if not J.t(L_GamePlayer.T_(("rph_" + J.s((e.get("base") if e is Dictionary else J.g(e, "base")))))):
				L_GamePlayer.tally(("rph_" + J.s((e.get("base") if e is Dictionary else J.g(e, "base")))))
				L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("phase") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "phase")), "a second phase")
				pass
			var l = J.gi(PHASE_LINES, (e.get("base") if e is Dictionary else J.g(e, "base")))
			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + (((": \"" + J.s(l)) + "\"") if (l is Array or l is Dictionary or (l and l == l)) else " rises in fury.")), "boss"])
			var tw = L_GameBossKits.bossTwist(e)
			J.fcall(L_GameRuns.log_, [((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " enters its second phase: ") + J.s((tw.get("name") if tw is Dictionary else J.g(tw, "name")))) + ". ") + J.s((tw.get("desc") if tw is Dictionary else J.g(tw, "desc")))) + " It moves faster and warns before every move.") if (tw is Array or tw is Dictionary or (tw and tw == tw)) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " enters its second phase. It moves faster, warns before every move, and adds Sundering Blow.")), "bad"])
			J.fcall(L_Scenes.sfx, ["phase"])
			L_Fx.fxe("phase", e)
			L_GamePlayer.tally("phases")
			L_GamePlayer.moment((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " enters its second phase"), "bad")
			pass
		pass

static func breakCharge(e = null, why = null):
	var mv = ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
	if e is Dictionary: e["charging"] = false
	else: J.sk(e, "charging", false)
	if e is Dictionary: e["move"] = null
	else: J.sk(e, "move", null)
	J.del(e, "edictT")
	J.del(e, "blockT")
	if (J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))) and (not (mv is String and mv == "sunder"))):
		L_GameBossKits.nextMove(e)
		pass
	if e is Dictionary: e["abilT"] = J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv), "every")
	else: J.sk(e, "abilT", J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv), "every"))
	J.fcall(L_GameRuns.log_, [(((J.s(why) + " ") + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv), "name"))) + " is lost."), "ok"])
	L_GamePlayer.tally("cancels")
	L_GamePlayer.moment((J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv), "name")) + " broken"), "ok")

static func hasAff(e = null, a = null):
	return (not not (((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("aff") if e is Dictionary else J.g(e, "aff")))) and J.mc_includes((e.get("aff") if e is Dictionary else J.g(e, "aff")), a)))

static func affixN():
	return (2.0 if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and (J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"), 50.0) if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")) else J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), 3.0))) else 1.0)

static func giveAffixes(e = null, n = null):
	if e is Dictionary: e["aff"] = []
	else: J.sk(e, "aff", [])
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		var _f2 = func(a = null):
			var _t3 = (not J.mc_includes((e.get("aff") if e is Dictionary else J.g(e, "aff")), a))
			var _t4 = ((not ((a is String and a == "hexing") and J.t(L_GameKits.hasKit(e, "hexer")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
			return ((not ((a is String and a == "shielded") and J.t(L_GameKits.hasKit(e, "shield")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		var left = J.mc_filter(AFFIX_IDS, _f2)
		if J.t((float(left.size()) if left is Array else J.length_(left))):
			J.mc_push((e.get("aff") if e is Dictionary else J.g(e, "aff")), L_GameData.pick(left))
			pass
		pass
	if J.mc_includes((e.get("aff") if e is Dictionary else J.g(e, "aff")), "shielded"):
		if e is Dictionary: e["shield"] = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.3))
		else: J.sk(e, "shield", J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.3)))
		pass

static func affixAll(list = null):
	for e in J.iter(list):
		if ((J.t((e.get("stash") if e is Dictionary else J.g(e, "stash"))) and J.t(hasAff(e, "shielded"))) and not J.t((e.get("shield") if e is Dictionary else J.g(e, "shield")))):
			if e is Dictionary: e["shield"] = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.3))
			else: J.sk(e, "shield", J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.3)))
			pass
		else:
			if (not J.t((e.get("aff") if e is Dictionary else J.g(e, "aff"))) and (J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) or (((J.ge(L_GameGateRules.runHeat(), 2.0) and not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) and J.eq(L_GameGateRules.rowOf(e), "f")))):
				giveAffixes(e, (affixN() if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else 1.0))
				pass
		pass

static func splitFoe(e = null):
	var out = []
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 2.0)):
			break
		if J.ge(J.length_(L_GameRuns.liveFoes()), SPLIT_MAX):
			break
			pass
		var _o4 = L_GameData.S
		var _t5 = J.n((_o4.get("uid") if _o4 is Dictionary else J.g(_o4, "uid")))
		if _o4 is Dictionary: _o4["uid"] = _t5 + 1.0
		else: J.sk(_o4, "uid", _t5 + 1.0)
		var c = {"id": ("e" + J.s((_t5 + 1.0))), "name": ("Lesser " + J.s((e.get("base") if e is Dictionary else J.g(e, "base")))), "base": (e.get("base") if e is Dictionary else J.g(e, "base")), "role": (e.get("role") if e is Dictionary else J.g(e, "role")), "rankI": (e.get("rankI") if e is Dictionary else J.g(e, "rankI")), "tw": (e.get("tw") if e is Dictionary else J.g(e, "tw")), "lvl": (e.get("lvl") if e is Dictionary else J.g(e, "lvl")), "hf": (e.get("hf") if e is Dictionary else J.g(e, "hf")), "af": (e.get("af") if e is Dictionary else J.g(e, "af")), "boss": false, "elite": false, "split": true, "maxHp": J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.35))]), "hp": 0.0, "atk": J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.5))]), "dead": false}
		if c is Dictionary: c["hp"] = (c.get("maxHp") if c is Dictionary else J.g(c, "maxHp"))
		else: J.sk(c, "hp", (c.get("maxHp") if c is Dictionary else J.g(c, "maxHp")))
		J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), c)
		J.mc_push(out, c)
		pass
	if J.t((float(out.size()) if out is Array else J.length_(out))):
		J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " splits into ") + J.s((float(out.size()) if out is Array else J.length_(out)))) + " lesser cop") + ("ies" if ((float(out.size()) if out is Array else J.length_(out)) > 1.0) else "y")) + "."), "bad"])
		pass

static func b100(x = null):
	return J.m_round((J.n(x) * 100.0))

static func bl(k = null):
	var _t2 = null
	if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")))) and J.eq(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), k)):
		_t2 = 0.0
	else:
		var _t3 = (J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k) if J.t(((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
		_t2 = J.m_max_v([0.0, J.add((J.n((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)) - (1.0 if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")))) and J.t(J.gi((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k))) else 0.0)), L_GameResearch.rsBl(k))])
	return _t2

static func buildCost(k = null):
	var _f1 = func(c = null):
		return ([J.m_round((J.n((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))) * J.n(L_GameCollection.inscTown()))), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0))] if J.t(L_GameCollection.inscOn("town")) else c)
	return (J.fcall(_f1, [J.gi(BUILD_COST, J.m_max_v([0.0, (J.n(blRaw(k)) - J.n((J.g(J.gi(BUILD, k), "step") if J.t(J.g(J.gi(BUILD, k), "step")) else 0.0)))]))]) if ((J.t(J.gi(BUILD, k)) and J.lt(blRaw(k), BUILD_MAX)) and not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")))) and J.eq(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"), k))) else null)

static func build(k = null):
	if ((((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(J.gi(BUILD, k))) or not J.t(L_GameTown2.bOpen(k))) or not J.t(L_GameTown2.buildReady(k))):
		return false
		pass
	var c = buildCost(k)
	if ((not (c is Array or c is Dictionary or (c and c == c)) or J.lt(J.g(L_GameData.S, "gold"), (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)))) or J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0))))
	else: J.sk(L_GameData.S, "dust", (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))))
	var _f3 = func():
		if L_GameData.S is Dictionary: L_GameData.S["build"] = ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})
		else: J.sk(L_GameData.S, "build", ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {}))
		J.si((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k, J.add(blRaw(k), 1.0))
	L_GameRuns.vitals(_f3)
	L_GamePlayer.tally("built")
	L_GameDread.dread(L_GameDread.DREAD_BUILD)
	J.fcall(L_Scenes.sfx, ["level"])
	siegeTick()
	return true

static func anyClear():
	return (not not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")])))))

static func townOpen():
	var _t4 = (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))
	if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
		var _t5 = (J.ge(L_GameRivalTrials.distinctClears(), (OPEN_AT.get("town") if OPEN_AT is Dictionary else J.g(OPEN_AT, "town"))) or (J.length_(J.call_static("Object", "keys", [((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})])) > 0.0))
		var _t6 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])) > 0.0))
		_t4 = (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else (not not J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")))))
	return _t4

static func faithOpen():
	var _t3 = (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		_t3 = ((not not J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")))) or (J.ge(L_GameRivalTrials.distinctClears(), (OPEN_AT.get("faith") if OPEN_AT is Dictionary else J.g(OPEN_AT, "faith"))) and J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePantheon.FAITH_LV)))
	return _t3

static func towerOpen():
	var _t4 = (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))
	if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
		var _t5 = (J.gt(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), 0.0) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
		_t4 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (J.ge(L_GameRivalTrials.distinctClears(), (OPEN_AT.get("tower") if OPEN_AT is Dictionary else J.g(OPEN_AT, "tower"))) and J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), (L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))))
	return _t4

static func reserveOpen():
	return townOpen()

static func reserveMax():
	return J.add(J.add(L_GamePlayer.RESERVE_BASE, (J.n(L_GamePlayer.RESERVE_CRYPT) * J.n(bl("crypt")))), L_GameTown2.reserveSpec())

static func benched():
	return J.mc_concat(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))

static func armyRoom():
	return J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())

static func reserveRoom():
	var _f1 = func(m = null):
		return (m.get("wall") if m is Dictionary else J.g(m, "wall"))
	var _t2 = reserveOpen()
	return (J.lt(J.add((J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])) + J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))), L_GameSkillsMarket.raidHeld(true)), reserveMax()) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func findMinion(uid = null):
	var _f1 = func(m = null):
		return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), uid)
	var _f2 = func(m_1 = null):
		return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), uid)
	var _t3 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	var _t4 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2))
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)

static func inReserve(m = null):
	return (J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))

static func benchRest(m = null):
	J.del(m, "dots")
	J.del(m, "st")
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))

static func toReserve(uid = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(reserveRoom())):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return false
		pass
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))
	benchRest(m)
	var _t3 = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = _t3
	else: J.sk(L_GameData.S, "reserve", _t3)
	J.mc_push(_t3, m)
	return true

static func toArmy(uid = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(armyRoom())):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return false
		pass
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2)
	else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2))
	benchRest(m)
	J.del(m, "post")
	J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
	return true

static func swapReserve(ua = null, ur = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(reserveOpen())):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), ua)
	var i = J.mc_findIndex((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	var _f2 = func(x_1 = null):
		return J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), ur)
	var j = J.mc_findIndex(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
	if (J.lt(i, 0.0) or J.lt(j, 0.0)):
		return false
		pass
	var a = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), i)
	var r = J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), j)
	benchRest(a)
	benchRest(r)
	J.del(r, "post")
	J.si((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), i, r)
	J.si((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), j, a)
	return true

static func placeMinion(m = null, res = null):
	benchRest(m)
	if ((res is Array or res is Dictionary or (res and res == res)) and J.t(reserveRoom())):
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		return "reserve"
		pass
	if J.t(armyRoom()):
		J.del(m, "post")
		J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
		return "army"
		pass
	if J.t(reserveRoom()):
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		return "reserve"
		pass
	var _t1 = ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])
	if L_GameData.S is Dictionary: L_GameData.S["waiting"] = _t1
	else: J.sk(L_GameData.S, "waiting", _t1)
	J.mc_push(_t1, m)
	return "gate"

static func placeWaiting():
	var w = ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])
	if L_GameData.S is Dictionary: L_GameData.S["waiting"] = []
	else: J.sk(L_GameData.S, "waiting", [])
	var n = 0.0
	for m in J.iter(w):
		if (J.t(armyRoom()) or J.t(reserveRoom())):
			placeMinion(m)
			n = J.n(n) + 1.0
			pass
		else:
			J.mc_push((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), m)
			pass
		pass
	return n

static func fromGate(uid = null, to = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f1)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return false
		pass
	if ((not J.t(armyRoom())) if (to is String and to == "army") else (not J.t(reserveRoom()))):
		return false
		pass
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["waiting"] = J.mc_filter((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), _f2)
	else: J.sk(L_GameData.S, "waiting", J.mc_filter((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), _f2))
	benchRest(m)
	J.mc_push(((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if (to is String and to == "army") else (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), m)
	return true

static func sortReserve(k = null):
	if ((not J.t(J.gi(ARMY_SORTS, k)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))):
		return false
		pass
	var keep = (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))
	else: J.sk(L_GameData.S, "army", (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
	sortArmy(k)
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))
	else: J.sk(L_GameData.S, "reserve", (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = keep
	else: J.sk(L_GameData.S, "army", keep)
	return true

static func memorialize(m = null, at = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))):
		return null
		pass
	var e = J.call_static("Object", "assign", [{"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "kind": ((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), "name": (m.get("name") if m is Dictionary else J.g(m, "name")), "rk": J.bor((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), 0.0), "lvl": (m.get("lvl") if m is Dictionary else J.g(m, "lvl")), "st": ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), "tr": J.mc_slice(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else [])), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, ({"kl": (m.get("kills") if m is Dictionary else J.g(m, "kills"))} if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else {}), ({"boss": 1.0} if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else {}), ({"elite": 1.0} if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else {}), (at if (at is Array or at is Dictionary or (at and at == at)) else {})])
	var bd = L_GameFaithStory.bondFall(m, at)
	if (bd is Array or bd is Dictionary or (bd and bd == bd)):
		if e is Dictionary: e["bd"] = bd
		else: J.sk(e, "bd", bd)
		pass
	if not ((at is Array or at is Dictionary or (at and at == at)) and J.t((at.get("ret") if at is Dictionary else J.g(at, "ret")))):
		L_GameLines.lineAdd(m)
		pass
	L_GameStory.stMem(m, e, at)
	if not ((at is Array or at is Dictionary or (at and at == at)) and J.t((at.get("ret") if at is Dictionary else J.g(at, "ret")))):
		L_GameDead.dmAncSpirit(m, e)
		pass
	L_GamePantheon.faithLost(m)
	if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_concat([e], ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []))
	else: J.sk(L_GameData.S, "memorial", J.mc_concat([e], ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])))
	while J.gt(J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), MEM_MAX):
		var _f1 = func(x = null):
			return ((not J.t((x.get("hs") if x is Dictionary else J.g(x, "hs")))) if J.t((not J.t((x.get("maus") if x is Dictionary else J.g(x, "maus"))))) else (not J.t((x.get("maus") if x is Dictionary else J.g(x, "maus")))))
		var j = J.mc_lastIndexOf(J.mc_map((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f1), true)
		J.mc_splice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (MEM_MAX if J.lt(j, 0.0) else j), 1.0)
		pass
	L_GamePlayer.notify((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " ") + J.mc_replace(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)), _RE0, "the ")) + " is written into the Memorial."), "")
	return e

static func memWhere(e = null):
	return ("Unwritten in Vane Abbey" if J.t((e.get("uw") if e is Dictionary else J.g(e, "uw"))) else (("Fell on a raid to the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (e.get("raid") if e is Dictionary else J.g(e, "raid"))), "name"))) if (((e.get("raid") if e is Dictionary else J.g(e, "raid")) != null) and J.t(J.gi(L_GameData.DUNGEONS, (e.get("raid") if e is Dictionary else J.g(e, "raid"))))) else (("Shattered in the Hell Tower, floor " + J.s((e.get("f") if e is Dictionary else J.g(e, "f")))) if J.t((e.get("f") if e is Dictionary else J.g(e, "f"))) else (("Shattered in the Rift, depth " + J.s((e.get("rd") if e is Dictionary else J.g(e, "rd")))) if J.t((e.get("rd") if e is Dictionary else J.g(e, "rd"))) else (("Shattered in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (e.get("g") if e is Dictionary else J.g(e, "g"))), "name"))) if J.t(J.gi(L_GameData.DUNGEONS, (e.get("g") if e is Dictionary else J.g(e, "g")))) else "Shattered")))))

static func honourCost(e = null):
	return J.m_round((J.n(L_GameData.mneed((e.get("lvl") if e is Dictionary else J.g(e, "lvl")))) * J.n(MEM_COST)))

static func remembered():
	return (not not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("honor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "honor")))) and J.le(J.g((L_GameData.S.get("honor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "honor")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.gt(J.g((L_GameData.S.get("honor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "honor")), "day"), (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.m_max_v([L_GamePantheon.honourDays(), L_GameWx.wxHonor(J.g((L_GameData.S.get("honor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "honor")), "day"))])))))

static func canHonour(e = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((J.ge((e.get("st") if e is Dictionary else J.g(e, "st")), 1.0) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e))))) else (J.ge((e.get("st") if e is Dictionary else J.g(e, "st")), 1.0) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e)))))
	var _t2 = ((not J.t(remembered())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge(J.g(L_GameData.S, "gold"), honourCost(e)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func honour(i = null):
	var e = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), i)
	if not J.t(canHonour(e)):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(honourCost(e)))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["honor"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "nick": (e.get("nick") if e is Dictionary else J.g(e, "nick"))}
	else: J.sk(L_GameData.S, "honor", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "nick": (e.get("nick") if e is Dictionary else J.g(e, "nick"))})
	L_GameWx.wxNames()
	L_GamePantheon.deed("choir", 5.0)
	L_GameCuts.cutHonourAppr()
	L_GamePhyl.corrMem()
	L_GamePlayer.syncArmy()
	var _f3 = func(m = null):
		if m is Dictionary: m["hp"] = J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
		else: J.sk(m, "hp", J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))]))
	J.mc_forEach(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f3)
	J.fcall(L_Scenes.sfx, ["raise"])
	return true

static func headTiers():
	var _f1 = func(t = null, e = null):
		return J.add(t, J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0))
	return (J.mc_reduce((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f1, 0.0) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")))) else 0.0)

static func headBonus():
	return (J.n(HEAD_CAP) * (1.0 - J.m_exp(J.div(((-J.n(HEAD_K)) * J.n(headTiers())), J.n(HEAD_CAP)))))

static func headCost(e = null):
	return L_GameCollection.collHead(J.m_round(((J.n(HEAD_GOLD) * J.m_pow(HEAD_GROW, J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0))) * J.n(L_GamePantheon.bellChoir()))))

static func canHead(e = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e))))
	return (J.ge(J.g(L_GameData.S, "gold"), headCost(e)) if J.t((J.lt(J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0), HEAD_TOP) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.lt(J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0), HEAD_TOP) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))

static func carveHead(i = null):
	var e = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), i)
	if not J.t(canHead(e)):
		return false
		pass
	var c = headCost(e)
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	if e is Dictionary: e["hs"] = (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0)
	else: J.sk(e, "hs", (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0))
	L_GamePlayer.tally("headG", c)
	L_GamePantheon.deed("choir", 10.0)
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["carve"])
	return true

static func memorialFix(g = null):
	var _f1 = func(e = null):
		var _t2 = (J.eq(J.typeof_((e.get("nick") if e is Dictionary else J.g(e, "nick"))), "string") if J.t((J.eq(J.typeof_(e), "object") if (e is Array or e is Dictionary or (e and e == e)) else e)) else (J.eq(J.typeof_(e), "object") if (e is Array or e is Dictionary or (e and e == e)) else e))
		return (J.eq(J.typeof_((e.get("name") if e is Dictionary else J.g(e, "name"))), "string") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var ok = _f1
	var _f3 = func(e_1 = null):
		var _t4 = cleanNick((e_1.get("nick") if e_1 is Dictionary else J.g(e_1, "nick")))
		var _f5 = func(t = null):
			return J.gi(L_GameSkillsMarket.TRAITS, t)
		var o = {"nick": (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else "Nameless"), "kind": cleanText(((e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind")) if J.eq(J.typeof_((e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind"))), "string") else (e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name")))), "name": cleanText((e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name"))), "rk": L_GameData.clamp_(J.m_floor(L_GamePlayer.num((e_1.get("rk") if e_1 is Dictionary else J.g(e_1, "rk")), 0.0)), 0.0, ((float(L_GameData.RANKS.size()) if L_GameData.RANKS is Array else J.length_(L_GameData.RANKS)) - 1.0)), "lvl": J.m_max_v([1.0, J.m_floor(L_GamePlayer.num((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")), 1.0))]), "st": L_GameData.clamp_(J.m_floor(L_GamePlayer.num((e_1.get("st") if e_1 is Dictionary else J.g(e_1, "st")), 0.0)), 0.0, L_GameSkillsMarket.STAGE_MAX), "tr": (J.mc_filter((e_1.get("tr") if e_1 is Dictionary else J.g(e_1, "tr")), _f5) if J.call_static("Array", "isArray", [(e_1.get("tr") if e_1 is Dictionary else J.g(e_1, "tr"))]) else []), "role": ((e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role")) if J.t(J.gi(L_GameData.ROLES, (e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role")))) else "striker"), "day": J.m_max_v([1.0, J.m_floor(L_GamePlayer.num((e_1.get("day") if e_1 is Dictionary else J.g(e_1, "day")), 1.0))])}
		if J.gt(L_GamePlayer.num((e_1.get("kl") if e_1 is Dictionary else J.g(e_1, "kl")), 0.0), 0.0):
			if o is Dictionary: o["kl"] = J.m_floor((e_1.get("kl") if e_1 is Dictionary else J.g(e_1, "kl")))
			else: J.sk(o, "kl", J.m_floor((e_1.get("kl") if e_1 is Dictionary else J.g(e_1, "kl"))))
			pass
		if J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))):
			if o is Dictionary: o["boss"] = 1.0
			else: J.sk(o, "boss", 1.0)
			pass
		if J.t((e_1.get("elite") if e_1 is Dictionary else J.g(e_1, "elite"))):
			if o is Dictionary: o["elite"] = 1.0
			else: J.sk(o, "elite", 1.0)
			pass
		for k in J.iter(["g", "raid"]):
			if J.t(J.gi(L_GameData.RK, J.gi(e_1, k))):
				J.si(o, k, J.gi(e_1, k))
				pass
			pass
		for k_1 in J.iter(["f", "rd"]):
			if J.gt(L_GamePlayer.num(J.gi(e_1, k_1), 0.0), 0.0):
				J.si(o, k_1, J.m_floor(J.gi(e_1, k_1)))
				pass
			pass
		if (J.eq(J.typeof_((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd"))), "string") and J.t(cleanNick((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd"))))):
			if o is Dictionary: o["bd"] = cleanNick((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd")))
			else: J.sk(o, "bd", cleanNick((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd"))))
			pass
		if J.t((e_1.get("maus") if e_1 is Dictionary else J.g(e_1, "maus"))):
			if o is Dictionary: o["maus"] = 1.0
			else: J.sk(o, "maus", 1.0)
			pass
		if J.t((e_1.get("uw") if e_1 is Dictionary else J.g(e_1, "uw"))):
			if o is Dictionary: o["uw"] = 1.0
			else: J.sk(o, "uw", 1.0)
			pass
		if J.t((e_1.get("sp") if e_1 is Dictionary else J.g(e_1, "sp"))):
			if o is Dictionary: o["sp"] = 1.0
			else: J.sk(o, "sp", 1.0)
			pass
		if J.t((e_1.get("lr") if e_1 is Dictionary else J.g(e_1, "lr"))):
			if o is Dictionary: o["lr"] = 1.0
			else: J.sk(o, "lr", 1.0)
			pass
		if J.ge(L_GamePlayer.num((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")), 0.0), 1.0):
			if o is Dictionary: o["hs"] = J.m_min_v([HEAD_TOP, J.m_floor((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")))])
			else: J.sk(o, "hs", J.m_min_v([HEAD_TOP, J.m_floor((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")))]))
			pass
		if J.gt(L_GamePlayer.num((e_1.get("av") if e_1 is Dictionary else J.g(e_1, "av")), 0.0), 0.0):
			if o is Dictionary: o["av"] = J.m_floor((e_1.get("av") if e_1 is Dictionary else J.g(e_1, "av")))
			else: J.sk(o, "av", J.m_floor((e_1.get("av") if e_1 is Dictionary else J.g(e_1, "av"))))
			if (J.eq(J.typeof_((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))), "string") and J.t(cleanText((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))))):
				if o is Dictionary: o["avw"] = J.mc_slice(cleanText((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))), 0.0, 40.0)
				else: J.sk(o, "avw", J.mc_slice(cleanText((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))), 0.0, 40.0))
				pass
			pass
		L_GameStory.stFixMem(e_1, o)
		return L_GameNemesis.keepOrder(e_1, o)
	if g is Dictionary: g["memorial"] = (J.mc_map(J.mc_slice(J.mc_filter((g.get("memorial") if g is Dictionary else J.g(g, "memorial")), ok), 0.0, MEM_MAX), _f3) if J.call_static("Array", "isArray", [(g.get("memorial") if g is Dictionary else J.g(g, "memorial"))]) else [])
	else: J.sk(g, "memorial", (J.mc_map(J.mc_slice(J.mc_filter((g.get("memorial") if g is Dictionary else J.g(g, "memorial")), ok), 0.0, MEM_MAX), _f3) if J.call_static("Array", "isArray", [(g.get("memorial") if g is Dictionary else J.g(g, "memorial"))]) else []))
	var _t7 = null
	if ((J.t((g.get("honor") if g is Dictionary else J.g(g, "honor"))) and J.eq(J.typeof_((g.get("honor") if g is Dictionary else J.g(g, "honor"))), "object")) and J.eq(J.typeof_(J.g((g.get("honor") if g is Dictionary else J.g(g, "honor")), "day")), "number")):
		var _t8 = cleanNick(J.g((g.get("honor") if g is Dictionary else J.g(g, "honor")), "nick"))
		_t7 = {"day": J.g((g.get("honor") if g is Dictionary else J.g(g, "honor")), "day"), "nick": (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else "Nameless")}
	else:
		_t7 = null
	if g is Dictionary: g["honor"] = _t7
	else: J.sk(g, "honor", _t7)

static func freshLoadouts():
	var _f1 = func():
		return {"n": "", "s": null}
	return J.call_static("Array", "from", [{"length": LOADOUT_N}, _f1])

static func loadoutName(i = null):
	var _t1 = J.gi(((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")) if J.t((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))) else []), i)
	return ((J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), i), "n") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), i), "n") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ("Loadout " + J.s(J.add(i, 1.0))))

static func saveLoadout(i = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not (J.ge(i, 0.0) and J.lt(i, LOADOUT_N))):
		return false
		pass
	if not J.call_static("Array", "isArray", [(L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))]):
		if L_GameData.S is Dictionary: L_GameData.S["loadouts"] = freshLoadouts()
		else: J.sk(L_GameData.S, "loadouts", freshLoadouts())
		pass
	var gear = {}
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		J.si(gear, sl, ([(it.get("u") if it is Dictionary else J.g(it, "u")), (it.get("id") if it is Dictionary else J.g(it, "id"))] if (it is Array or it is Dictionary or (it and it == it)) else null))
		pass
	var _f1 = func(m = null):
		return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
	var _f2 = func(m_1 = null):
		return [(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))]
	var _f3 = func(m_2 = null):
		return [(m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), (m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))]
	J.sk(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), i), "s", {"gear": gear, "army": J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f2), "res": J.mc_map(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f3), "ult": (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult")) else null)})
	return true

static func renameLoadout(i = null, name = null):
	var L_ = J.gi(((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")) if J.t((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))) else []), i)
	var n = cleanNick(name)
	if ((not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) or not (n is Array or n is Dictionary or (n and n == n))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	if L_ is Dictionary: L_["n"] = n
	else: J.sk(L_, "n", n)
	return true

static func useLoadout(i = null):
	var L_ = J.gi(((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")) if J.t((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))) else []), i)
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_))) or not J.t((L_.get("s") if L_ is Dictionary else J.g(L_, "s")))):
		return null
		pass
	var s = (L_.get("s") if L_ is Dictionary else J.g(L_, "s"))
	var miss = []
	var _f1 = func(u = null):
		var _f2 = func(x = null):
			return (x.get("units") if x is Dictionary else J.g(x, "units"))
		var _f3 = func(m = null):
			var _f4 = func(sl = null):
				return (J.eq(J.g(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl), "u"), u) if J.t(J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)) else J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl))
			return (J.mc_some(L_GameData.GEAR_SLOTS, _f4) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else (m.get("eq") if m is Dictionary else J.g(m, "eq")))
		return J.mc_find(J.mcall((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), "concat", J.concat_all([[((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])], J.to_array(J.mc_map(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f2))])), _f3)
	var onMinion = _f1
	var _f5 = func():
		for sl_1 in J.iter(L_GameData.GEAR_SLOTS):
			var g = (J.gi((s.get("gear") if s is Dictionary else J.g(s, "gear")), sl_1) if J.t((s.get("gear") if s is Dictionary else J.g(s, "gear"))) else (s.get("gear") if s is Dictionary else J.g(s, "gear")))
			if (not J.call_static("Array", "isArray", [g]) or (J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)) and J.eq(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1), "u"), (g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0))))):
				continue
				pass
			var _f6 = func(x_1 = null):
				return J.eq((x_1.get("u") if x_1 is Dictionary else J.g(x_1, "u")), (g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0)))
			var k = J.mc_findIndex((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f6)
			var nm = (J.g(J.gi(L_GameData.ITEM, (g[1] if g is Array and g.size() > 1 else J.gi(g, 1.0))), "name") if J.t(J.gi(L_GameData.ITEM, (g[1] if g is Array and g.size() > 1 else J.gi(g, 1.0)))) else "a piece of gear")
			if (J.lt(k, 0.0) or (not J.eq(J.g(J.gi(L_GameData.ITEM, J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), k), "id")), "slot"), sl_1))):
				J.mc_push(miss, (((J.s(nm) + " (") + ("held by a minion" if J.t(J.fcall(onMinion, [(g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0))])) else "gone")) + ")"))
				continue
				pass
			var it = J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), k)
			J.mc_splice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), k, 1.0)
			if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)):
				J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1))
				pass
			J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1, it)
			pass
	L_GameRuns.vitals(_f5)
	var _f7 = func(x_2 = null):
		return (x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0))
	var want = J.mc_map(((s.get("army") if s is Dictionary else J.g(s, "army")) if J.t((s.get("army") if s is Dictionary else J.g(s, "army"))) else []), _f7)
	var _f8 = func(u_1 = null):
		var _f9 = func(x_3 = null):
			return J.eq((x_3[0] if x_3 is Array and x_3.size() > 0 else J.gi(x_3, 0.0)), u_1)
		var _t10 = J.mc_find(J.mc_concat(((s.get("army") if s is Dictionary else J.g(s, "army")) if J.t((s.get("army") if s is Dictionary else J.g(s, "army"))) else []), ((s.get("res") if s is Dictionary else J.g(s, "res")) if J.t((s.get("res") if s is Dictionary else J.g(s, "res"))) else [])), _f9)
		return J.gi((_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else [0.0, "Nameless"]), 1.0)
	var nick_ = _f8
	var _f11 = func(u_2 = null):
		var _f12 = func(x_4 = null):
			var _f13 = func(m_1 = null):
				return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), u_2)
			return J.mc_some((x_4.get("units") if x_4 is Dictionary else J.g(x_4, "units")), _f13)
		return J.mc_some(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f12)
	var away = _f11
	for u_3 in J.iter(want):
		var _f14 = func(m_2 = null):
			return J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), u_3)
		if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f14):
			continue
			pass
		if J.t(J.fcall(away, [u_3])):
			J.mc_push(miss, (J.s(J.fcall(nick_, [u_3])) + " (on a raid)"))
			continue
			pass
		var _f15 = func(m_3 = null):
			return J.eq((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid")), u_3)
		var _f16 = func(m_4 = null):
			return J.eq((m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")), u_3)
		if (not J.mc_some(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f15) and not J.mc_some(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f16)):
			J.mc_push(miss, (J.s(J.fcall(nick_, [u_3])) + " (gone)"))
			pass
		pass
	var _f17 = func():
		var _f18 = func(m_5 = null):
			return ((not J.mc_includes(want, (m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")))) if J.t((not J.t((m_5.get("thrall") if m_5 is Dictionary else J.g(m_5, "thrall"))))) else (not J.t((m_5.get("thrall") if m_5 is Dictionary else J.g(m_5, "thrall")))))
		return J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f18)
	var out = _f17
	var _f19 = func():
		var _f20 = func(u_4 = null):
			var _f21 = func(m_6 = null):
				return J.eq((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), u_4)
			return J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f21)
		return J.mc_filter(J.mc_map(want, _f20), J.builtin("Boolean"))
	var wantIn = _f19
	if J.t(reserveOpen()):
		var o = J.fcall(out, [])
		var w = J.fcall(wantIn, [])
		var _first22 = true
		while true:
			if not _first22:
				o = J.fcall(out, [])
				w = J.fcall(wantIn, [])
				pass
			_first22 = false
			if not ((J.t((float(o.size()) if o is Array else J.length_(o))) and J.t((float(w.size()) if w is Array else J.length_(w))))):
				break
			if not J.t(swapReserve(J.g(J.gi(o, ((float(o.size()) if o is Array else J.length_(o)) - 1.0)), "uid"), J.g((w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0)), "uid"))):
				break
				pass
			pass
		pass
	for m_7 in J.iter(J.fcall(out, [])):
		if not J.t(toReserve((m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")))):
			break
			pass
		pass
	for u_5 in J.iter(want):
		var _f23 = func(m_8 = null):
			return J.eq((m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid")), u_5)
		if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f23):
			continue
			pass
		var _f24 = func(m_9 = null):
			return J.eq((m_9.get("uid") if m_9 is Dictionary else J.g(m_9, "uid")), u_5)
		var r = J.mc_some(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f24)
		var _f25 = func(m_10 = null):
			return J.eq((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid")), u_5)
		var w_1 = J.mc_some(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f25)
		if (not (r is Array or r is Dictionary or (r and r == r)) and not (w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1))):
			continue
			pass
		if not J.t((toArmy(u_5) if (r is Array or r is Dictionary or (r and r == r)) else fromGate(u_5, "army"))):
			J.mc_push(miss, (J.s(J.fcall(nick_, [u_5])) + " (no room)"))
			pass
		pass
	if ((J.t((s.get("ult") if s is Dictionary else J.g(s, "ult"))) and J.t(J.gi(ULTS, (s.get("ult") if s is Dictionary else J.g(s, "ult"))))) and (not J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"), (s.get("ult") if s is Dictionary else J.g(s, "ult"))))):
		chooseUlt((s.get("ult") if s is Dictionary else J.g(s, "ult")))
		pass
	L_GamePlayer.notify(((("Loadout restored: " + J.s(loadoutName(i))) + ".") + (((" Could not restore: " + J.mc_join(miss, ", ")) + ".") if J.t((float(miss.size()) if miss is Array else J.length_(miss))) else "")), ("bad" if J.t((float(miss.size()) if miss is Array else J.length_(miss))) else "ok"))
	return {"miss": miss}

static func loadoutsFix(g = null):
	var L_ = ((g.get("loadouts") if g is Dictionary else J.g(g, "loadouts")) if J.call_static("Array", "isArray", [(g.get("loadouts") if g is Dictionary else J.g(g, "loadouts"))]) else [])
	var _f1 = func(x = null):
		var _t2 = J.call_static("Array", "isArray", [x])
		var _t3 = (L_GamePlayer.fin((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.eq(J.typeof_((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))), "string") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var pair = _f1
	var _f4 = func(d = null, i = null):
		var o = J.gi(L_, i)
		if (not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))):
			return d
			pass
		var s = ((o.get("s") if o is Dictionary else J.g(o, "s")) if (J.t((o.get("s") if o is Dictionary else J.g(o, "s"))) and J.eq(J.typeof_((o.get("s") if o is Dictionary else J.g(o, "s"))), "object")) else null)
		var gear = {}
		if (s is Array or s is Dictionary or (s and s == s)):
			for sl in J.iter(L_GameData.GEAR_SLOTS):
				var x_1 = (J.gi((s.get("gear") if s is Dictionary else J.g(s, "gear")), sl) if J.t((s.get("gear") if s is Dictionary else J.g(s, "gear"))) else (s.get("gear") if s is Dictionary else J.g(s, "gear")))
				J.si(gear, sl, ([(x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), (x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))] if J.t(J.fcall(pair, [x_1])) else null))
				pass
			pass
		var _f5 = func(x_2 = null):
			var _t6 = cleanNick((x_2[1] if x_2 is Array and x_2.size() > 1 else J.gi(x_2, 1.0)))
			return [(x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)), (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "Nameless")]
		var _f7 = func(x_3 = null):
			var _t8 = cleanNick((x_3[1] if x_3 is Array and x_3.size() > 1 else J.gi(x_3, 1.0)))
			return [(x_3[0] if x_3 is Array and x_3.size() > 0 else J.gi(x_3, 0.0)), (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else "Nameless")]
		return {"n": cleanNick((o.get("n") if o is Dictionary else J.g(o, "n"))), "s": ({"gear": gear, "army": J.mc_map(J.mc_slice(J.mc_filter(((s.get("army") if s is Dictionary else J.g(s, "army")) if J.call_static("Array", "isArray", [(s.get("army") if s is Dictionary else J.g(s, "army"))]) else []), pair), 0.0, 40.0), _f5), "res": J.mc_map(J.mc_slice(J.mc_filter(((s.get("res") if s is Dictionary else J.g(s, "res")) if J.call_static("Array", "isArray", [(s.get("res") if s is Dictionary else J.g(s, "res"))]) else []), pair), 0.0, 60.0), _f7), "ult": ((s.get("ult") if s is Dictionary else J.g(s, "ult")) if J.t(J.gi(ULTS, (s.get("ult") if s is Dictionary else J.g(s, "ult")))) else null)} if (s is Array or s is Dictionary or (s and s == s)) else null)}
	if g is Dictionary: g["loadouts"] = J.mc_map(freshLoadouts(), _f4)
	else: J.sk(g, "loadouts", J.mc_map(freshLoadouts(), _f4))

static func workOpen():
	var _t14 = (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))
	if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)):
		var _t20 = J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 6.0)
		if not _t20:
			var _t23 = null
			if (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON)):
				var _t24 = anyClear()
				var _t25 = ((J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 0.0) or (J.length_(((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")) if J.t((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) else [])) > 0.0)) if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else _t24)
				_t23 = (_t25 if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else J.gt(L_GamePlayer.T_("salvaged"), 0.0))
			else:
				_t23 = J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 0.0)
			_t20 = _t23
		_t14 = _t20
	return _t14

static func bountyVal(id = null):
	return (L_GamePlayer.totalKills() if (id is String and id == "kills") else L_GamePlayer.T_(J.g(J.gi(BOUNTIES, id), "key")))

static func bountyReward(kind = null):
	var lv = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	var _f1 = func(n = null):
		return J.m_round(((J.n(n) * (1.0 + (J.n(BOUNTY_GATE) * J.n(topGate())))) * J.n(L_GameData.ngpReward())))
	var g = _f1
	if (kind is String and kind == "salt"):
		return {"g": J.fcall(g, [(20.0 + (J.n(lv) * 10.0))]), "salt": 1.0}
		pass
	if (kind is String and kind == "dust"):
		return {"g": J.fcall(g, [(20.0 + (J.n(lv) * 10.0))]), "dust": J.m_round(((4.0 + J.m_floor(J.div(J.n(lv), 4.0))) * (1.0 + (J.n(BOUNTY_GATE) * J.n(topGate())))))}
		pass
	if (kind is String and kind == "gear"):
		return {"gear": 1.0}
		pass
	return {"g": J.fcall(g, [(60.0 + (J.n(lv) * 30.0))])}

static func makeBounties(add = null):
	var _f1 = func(b = null):
		return (not J.t((b.get("claimed") if b is Dictionary else J.g(b, "claimed"))))
	var list = ([] if (add == null) else J.mc_filter(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), _f1))
	var max_ = (BOUNTY_N if (add == null) else J.m_min_v([BOUNTY_N, J.add((float(list.size()) if list is Array else J.length_(list)), add)]))
	var _f2 = func(k = null):
		var _f3 = func(b_1 = null):
			return J.eq((b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id")), k)
		var _t4 = ((not J.t(J.g(J.gi(BOUNTIES, k), "ok"))) if J.t((not J.t(J.g(J.gi(BOUNTIES, k), "ok")))) else J.mcall(J.gi(BOUNTIES, k), "ok", []))
		return ((not J.mc_some(list, _f3)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var pool = J.mc_filter(J.call_static("Object", "keys", [BOUNTIES]), _f2)
	while (J.lt((float(list.size()) if list is Array else J.length_(list)), max_) and J.t((float(pool.size()) if pool is Array else J.length_(pool)))):
		var _f5 = func(s = null, k_1 = null):
			return J.add(s, J.g(J.gi(BOUNTIES, k_1), "w"))
		var x = (J.m_random() * J.n(J.mc_reduce(pool, _f5, 0.0)))
		var id = [null]
		id[0] = (pool[0] if pool is Array and pool.size() > 0 else J.gi(pool, 0.0))
		for k_2 in J.iter(pool):
			x = (J.n(x) - J.n(J.g(J.gi(BOUNTIES, k_2), "w")))
			if J.le(x, 0.0):
				id[0] = k_2
				break
				pass
			pass
		var _f6 = func(k_3 = null):
			return (not J.eq(k_3, id[0]))
		pool = J.mc_filter(pool, _f6)
		J.mc_push(list, {"id": id[0], "n": J.g(J.gi(BOUNTIES, id[0]), "n"), "base": bountyVal(id[0]), "rw": bountyReward(L_GameData.pick(BOUNTY_RW)), "claimed": false})
		pass
	if L_GameData.S is Dictionary: L_GameData.S["bounty"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": list}
	else: J.sk(L_GameData.S, "bounty", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": list})

static func bounties():
	if (not J.t((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty"))) or not J.call_static("Array", "isArray", [J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list")])):
		makeBounties()
		pass
	else:
		if (not J.eq(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
			makeBounties(J.m_max_v([0.0, (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "day")))]))
			pass
	return J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list")

static func bountyGot(b = null):
	return (J.m_max_v([0.0, (J.n(bountyVal((b.get("id") if b is Dictionary else J.g(b, "id")))) - J.n((b.get("base") if b is Dictionary else J.g(b, "base"))))]) + J.bor((b.get("ap") if b is Dictionary else J.g(b, "ap")), 0.0))

static func bountyDone(b = null):
	return J.ge(bountyGot(b), (b.get("n") if b is Dictionary else J.g(b, "n")))

static func topGate():
	var g = 0.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.GATE_N)):
			break
		if J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, i), "unlock")):
			g = i
			pass
		pass
	return g

static func claimBounty(i = null):
	var b = J.gi(bounties(), i)
	if (((not (b is Array or b is Dictionary or (b and b == b)) or J.t((b.get("claimed") if b is Dictionary else J.g(b, "claimed")))) or not J.t(bountyDone(b))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return null
		pass
	if (J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "gear")) and J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())):
		return null
		pass
	if b is Dictionary: b["claimed"] = true
	else: J.sk(b, "claimed", true)
	var out = []
	L_GameDread.orderEv("bounty", (J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g") if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) else 0.0))
	L_GameBoard.bdBonusPay("town", (J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g") if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) else 0.0))
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")):
		var _o1 = L_GameData.S
		var _t2 = J.add(J.g(_o1, "gold"), J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g"))
		J.sk_acc(_o1, "gold", _t2)
		J.mc_push(out, (J.s(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) + " gold"))
		pass
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "salt")):
		if J.lt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), L_GameRuns.SALT_MAX):
			var _o3 = L_GameData.S
			var _t4 = J.n((_o3.get("salts") if _o3 is Dictionary else J.g(_o3, "salts")))
			if _o3 is Dictionary: _o3["salts"] = _t4 + 1.0
			else: J.sk(_o3, "salts", _t4 + 1.0)
			J.mc_push(out, "Grave Salts")
			pass
		else:
			var g = L_GameRuns.saltPrice()
			var _o5 = L_GameData.S
			var _t6 = J.add(J.g(_o5, "gold"), g)
			J.sk_acc(_o5, "gold", _t6)
			J.mc_push(out, (J.s(g) + " gold in place of salts (your pouch is full)"))
			pass
		pass
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")):
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust"))
		else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")))
		J.mc_push(out, (J.s(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")) + " bone dust"))
		pass
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "gear")):
		var _f7 = func(d = null):
			var _t8 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
			return (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), topGate()) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
		var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f7)
		var d_1 = L_GameData.pick(pool)
		var it = L_GameRuns.addItem((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")), L_GameData.rollItem((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")), true))
		if (it is Array or it is Dictionary or (it and it == it)):
			J.mc_push(out, L_GameSkillsMarket.withArticle((d_1.get("name") if d_1 is Dictionary else J.g(d_1, "name"))))
			pass
		pass
	L_GameBoard.apprBountyPaid(b, out)
	L_GamePlayer.tally("bounties")
	J.fcall(L_Scenes.sfx, ["coin"])
	return J.mc_join(out, ", ")

static func gainSoul():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return false
		pass
	if r is Dictionary: r["souls"] = ((r.get("souls") if r is Dictionary else J.g(r, "souls")) if J.t((r.get("souls") if r is Dictionary else J.g(r, "souls"))) else 0.0)
	else: J.sk(r, "souls", ((r.get("souls") if r is Dictionary else J.g(r, "souls")) if J.t((r.get("souls") if r is Dictionary else J.g(r, "souls"))) else 0.0))
	if J.ge((r.get("souls") if r is Dictionary else J.g(r, "souls")), L_GamePantheon.soulCap()):
		return false
		pass
	var _o1 = r
	var _t2 = J.n((_o1.get("souls") if _o1 is Dictionary else J.g(_o1, "souls")))
	if _o1 is Dictionary: _o1["souls"] = _t2 + 1.0
	else: J.sk(_o1, "souls", _t2 + 1.0)
	if r is Dictionary: r["soulT"] = J.add(((r.get("soulT") if r is Dictionary else J.g(r, "soulT")) if J.t((r.get("soulT") if r is Dictionary else J.g(r, "soulT"))) else 0.0), 1.0)
	else: J.sk(r, "soulT", J.add(((r.get("soulT") if r is Dictionary else J.g(r, "soulT")) if J.t((r.get("soulT") if r is Dictionary else J.g(r, "soulT"))) else 0.0), 1.0))
	if J.t(L_GameFaithStory.hasMod("soulwell", "a")):
		J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", J.m_min_v([L_GamePlayer.pMana(), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), L_GameFaithStory.OVERFLOW_MANA)]))
		pass
	return true

static func canUlt():
	var _t1 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t2 = ((not not J.t(J.gi(ULTS, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult")))) if J.t((J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), ULT_LV) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), ULT_LV) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return (J.ge((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0), L_GameAsc.ultCost()) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func chooseUlt(id = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(ULTS, id))) or J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), ULT_LV)):
		return false
		pass
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult", id)
	return true

static func useUlt(t = null):
	if not J.t(canUlt()):
		return false
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var id = (P_.get("ult") if P_ is Dictionary else J.g(P_, "ult"))
	if r is Dictionary: r["souls"] = J.m_max_v([0.0, (J.n((r.get("souls") if r is Dictionary else J.g(r, "souls"))) - J.n(L_GameAsc.ultCost()))])
	else: J.sk(r, "souls", J.m_max_v([0.0, (J.n((r.get("souls") if r is Dictionary else J.g(r, "souls"))) - J.n(L_GameAsc.ultCost()))]))
	L_GamePlayer.tally("ults")
	var UK = L_GameAsc.ascUlt()
	if (id is String and id == "toll"):
		var tot = 0.0
		var slain = 0.0
		for o in J.iter(L_GameRuns.liveFoes()):
			var d = J.fcall(L_GameRuns.hit, [(((J.n(L_GamePlayer.pSiph()) * J.n(TOLL_MUL)) * J.n(L_GameData.pierceMul(1.0))) * J.n(UK))])
			L_GameRuns.hurtFoe(o, d, "shad")
			tot = J.add(tot, d)
			if ((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) and not J.t((o.get("boss") if o is Dictionary else J.g(o, "boss")))) and J.lt((o.get("hp") if o is Dictionary else J.g(o, "hp")), (J.n((o.get("maxHp") if o is Dictionary else J.g(o, "maxHp"))) * J.n(TOLL_EXEC)))):
				L_GameRuns.mark(o, (o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0)
				if o is Dictionary: o["hp"] = 0.0
				else: J.sk(o, "hp", 0.0)
				slain = J.n(slain) + 1.0
				pass
			pass
		J.fcall(L_GameRuns.log_, [(((("Death's Toll: every foe takes the Ledger's due, " + J.s(tot)) + " damage in all") + (((", and " + J.s(slain)) + " fall where they stand") if (slain is Array or slain is Dictionary or (slain and slain == slain)) else "")) + "."), "ok"])
		pass
	else:
		if (id is String and id == "rise"):
			var n = 0.0
			for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
				if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
					if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
					else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
					n = J.n(n) + 1.0
					pass
				else:
					L_GameRuns.healAlly(m, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
					pass
				pass
			L_GameRuns.healAlly(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * 0.4) * J.n(UK))))
			if r is Dictionary: r["frenzy"] = J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), 3.0])
			else: J.sk(r, "frenzy", J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), 3.0]))
			if r is Dictionary: r["frenzyMul"] = J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), (1.0 + (0.5 * J.n(UK)))])
			else: J.sk(r, "frenzyMul", J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), (1.0 + (0.5 * J.n(UK)))]))
			J.fcall(L_GameRuns.log_, [(("Unholy Resurrection: " + ((J.s(n) + " of your fallen rise again, ") if (n is Array or n is Dictionary or (n and n == n)) else "")) + "your army is whole and burns with fury."), "ok"])
			pass
		else:
			if (id is String and id == "requiem"):
				if r is Dictionary: r["requiem"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
				else: J.sk(r, "requiem", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
				J.fcall(L_GameRuns.log_, ["Requiem: the Ledger sings your dead a second verse. Every minion will act again this turn.", "ok"])
				pass
			else:
				if (id is String and id == "longname"):
					if r is Dictionary: r["lname"] = (J.n(J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), L_GameData.LNAME_TURNS)) - 1.0)
					else: J.sk(r, "lname", (J.n(J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), L_GameData.LNAME_TURNS)) - 1.0))
					J.fcall(L_GameRuns.log_, [(("The Long Name: you speak it, and for " + J.s(L_GameData.LNAME_TURNS)) + " turns whatever falls here will answer."), "ok"])
					pass
				else:
					for o_1 in J.iter(L_GameRuns.liveFoes()):
						if o_1 is Dictionary: o_1["stun"] = J.m_max_v([((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun")) if J.t((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun"))) else 0.0), (1.0 if J.t((o_1.get("boss") if o_1 is Dictionary else J.g(o_1, "boss"))) else 2.0)])
						else: J.sk(o_1, "stun", J.m_max_v([((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun")) if J.t((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun"))) else 0.0), (1.0 if J.t((o_1.get("boss") if o_1 is Dictionary else J.g(o_1, "boss"))) else 2.0)]))
						if o_1 is Dictionary: o_1["curse"] = {"mul": (1.0 + (0.3 * J.n(UK))), "t": 3.0}
						else: J.sk(o_1, "curse", {"mul": (1.0 + (0.3 * J.n(UK))), "t": 3.0})
						L_GameRuns.mark(o_1, 0.0, 0.0)
						pass
					J.fcall(L_GameRuns.log_, ["Soul Prison: every foe is locked in the Ledger's pages, frozen and laid bare.", "ok"])
					pass
	L_GamePlayer.moment(J.g(J.gi(ULTS, id), "name"), "gold")
	J.fcall(L_Scenes.sfx, ["boss"])
	L_Fx.fxe("ult", t, {"id": id})
	return true

static func fuseCost(a = null, b = null):
	return J.m_round((J.n(J.add((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), (b.get("lvl") if b is Dictionary else J.g(b, "lvl")))) * J.n(FUSE_GOLD)))

static func canFuse(a = null, b = null):
	var _t1 = ((not J.eq(a, b)) if J.t(((not not (b is Array or b is Dictionary or (b and b == b))) if J.t((not not (a is Array or a is Dictionary or (a and a == a)))) else (not not (a is Array or a is Dictionary or (a and a == a))))) else ((not not (b is Array or b is Dictionary or (b and b == b))) if J.t((not not (a is Array or a is Dictionary or (a and a == a)))) else (not not (a is Array or a is Dictionary or (a and a == a)))))
	var _t2 = ((not J.t((b.get("cons") if b is Dictionary else J.g(b, "cons")))) if J.t(((not J.t((a.get("cons") if a is Dictionary else J.g(a, "cons")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((a.get("cons") if a is Dictionary else J.g(a, "cons")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return (J.lt(J.add(((a.get("fused") if a is Dictionary else J.g(a, "fused")) if J.t((a.get("fused") if a is Dictionary else J.g(a, "fused"))) else 0.0), ((b.get("fused") if b is Dictionary else J.g(b, "fused")) if J.t((b.get("fused") if b is Dictionary else J.g(b, "fused"))) else 0.0)), FUSE_MAX) if J.t((J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), (b.get("role") if b is Dictionary else J.g(b, "role"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), (b.get("role") if b is Dictionary else J.g(b, "role"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))

static func fuseOrder(a = null, b = null):
	return ([b, a] if (J.gt((b.get("lvl") if b is Dictionary else J.g(b, "lvl")), (a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) or (J.eq((b.get("lvl") if b is Dictionary else J.g(b, "lvl")), (a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) and J.gt(((b.get("stage") if b is Dictionary else J.g(b, "stage")) if J.t((b.get("stage") if b is Dictionary else J.g(b, "stage"))) else 0.0), ((a.get("stage") if a is Dictionary else J.g(a, "stage")) if J.t((a.get("stage") if a is Dictionary else J.g(a, "stage"))) else 0.0)))) else [a, b])

static func fuseTraits(k = null, x = null):
	var all = J.mc_slice(((k.get("traits") if k is Dictionary else J.g(k, "traits")) if J.t((k.get("traits") if k is Dictionary else J.g(k, "traits"))) else []))
	for t in J.iter(((x.get("traits") if x is Dictionary else J.g(x, "traits")) if J.t((x.get("traits") if x is Dictionary else J.g(x, "traits"))) else [])):
		if (not J.mc_includes(all, t) and ((not (t is String and t == "commander")) or J.t(L_GameSkillsMarket.canLead(k)))):
			J.mc_push(all, t)
			pass
		pass
	for _it1 in J.iter(L_GameSkillsMarket.COMPOUNDS):
		var c = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var p = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		var q = (_it1[2] if _it1 is Array and _it1.size() > 2 else J.gi(_it1, 2.0))
		var i = J.mc_indexOf(all, p)
		var j = J.mc_indexOf(all, q)
		if ((J.lt(i, 0.0) or J.lt(j, 0.0)) or J.mc_includes(all, c)):
			continue
			pass
		var _o2 = all
		var _k3 = J.m_min_v([i, j])
		var _t4 = c
		J.si(_o2, _k3, _t4)
		J.mc_splice(all, J.m_max_v([i, j]), 1.0)
		pass
	var tr = J.mc_slice(all, 0.0, J.m_max_v([J.add(FUSE_TRAITS, L_GameResearch.rsFuse()), J.length_(((k.get("traits") if k is Dictionary else J.g(k, "traits")) if J.t((k.get("traits") if k is Dictionary else J.g(k, "traits"))) else []))]))
	var _f5 = func(t_1 = null):
		var _t6 = ((not J.mc_includes(((k.get("traits") if k is Dictionary else J.g(k, "traits")) if J.t((k.get("traits") if k is Dictionary else J.g(k, "traits"))) else []), t_1)) if J.t(J.gi(L_GameSkillsMarket.COMPOUND, t_1)) else J.gi(L_GameSkillsMarket.COMPOUND, t_1))
		return ((not J.mc_includes(((x.get("traits") if x is Dictionary else J.g(x, "traits")) if J.t((x.get("traits") if x is Dictionary else J.g(x, "traits"))) else []), t_1)) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	return {"tr": tr, "made": J.mc_filter(tr, _f5)}

static func compoundFound(c = null):
	return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.call_static("Array", "isArray", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds")])) and J.mc_includes(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds"), c)))

static func fuse(ua = null, ub = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
		pass
	var a = findMinion(ua)
	var b = findMinion(ub)
	if not J.t(canFuse(a, b)):
		return null
		pass
	var c = fuseCost(a, b)
	if J.lt(J.g(L_GameData.S, "gold"), c):
		return null
		pass
	var _d1 = fuseOrder(a, b)
	var k = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var x = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var f = fuseTraits(k, x)
	var _o2 = L_GameData.S
	var _t3 = (J.n(J.g(_o2, "gold")) - J.n(c))
	J.sk_acc(_o2, "gold", _t3)
	L_GameArmy.charmFuse(k, x)
	L_GameRuns.returnGear(x)
	if k is Dictionary: k["traits"] = (f.get("tr") if f is Dictionary else J.g(f, "tr"))
	else: J.sk(k, "traits", (f.get("tr") if f is Dictionary else J.g(f, "tr")))
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	var _t4 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds")) else [])
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds", _t4)
	var got = _t4
	for t in J.iter((f.get("made") if f is Dictionary else J.g(f, "made"))):
		if not J.mc_includes(got, t):
			J.mc_push(got, t)
			pass
		pass
	if k is Dictionary: k["stage"] = J.m_max_v([((k.get("stage") if k is Dictionary else J.g(k, "stage")) if J.t((k.get("stage") if k is Dictionary else J.g(k, "stage"))) else 0.0), ((x.get("stage") if x is Dictionary else J.g(x, "stage")) if J.t((x.get("stage") if x is Dictionary else J.g(x, "stage"))) else 0.0)])
	else: J.sk(k, "stage", J.m_max_v([((k.get("stage") if k is Dictionary else J.g(k, "stage")) if J.t((k.get("stage") if k is Dictionary else J.g(k, "stage"))) else 0.0), ((x.get("stage") if x is Dictionary else J.g(x, "stage")) if J.t((x.get("stage") if x is Dictionary else J.g(x, "stage"))) else 0.0)]))
	if k is Dictionary: k["lvl"] = J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add(J.m_max_v([(k.get("lvl") if k is Dictionary else J.g(k, "lvl")), (x.get("lvl") if x is Dictionary else J.g(x, "lvl"))]), FUSE_LV)])
	else: J.sk(k, "lvl", J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add(J.m_max_v([(k.get("lvl") if k is Dictionary else J.g(k, "lvl")), (x.get("lvl") if x is Dictionary else J.g(x, "lvl"))]), FUSE_LV)]))
	if k is Dictionary: k["xp"] = 0.0
	else: J.sk(k, "xp", 0.0)
	if k is Dictionary: k["fused"] = J.add(J.add(((k.get("fused") if k is Dictionary else J.g(k, "fused")) if J.t((k.get("fused") if k is Dictionary else J.g(k, "fused"))) else 0.0), ((x.get("fused") if x is Dictionary else J.g(x, "fused")) if J.t((x.get("fused") if x is Dictionary else J.g(x, "fused"))) else 0.0)), 1.0)
	else: J.sk(k, "fused", J.add(J.add(((k.get("fused") if k is Dictionary else J.g(k, "fused")) if J.t((k.get("fused") if k is Dictionary else J.g(k, "fused"))) else 0.0), ((x.get("fused") if x is Dictionary else J.g(x, "fused")) if J.t((x.get("fused") if x is Dictionary else J.g(x, "fused"))) else 0.0)), 1.0))
	var _f5 = func(m = null):
		return (not J.eq(m, x))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5))
	if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))):
		var _f6 = func(m_1 = null):
			return (not J.eq(m_1, x))
		if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f6)
		else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f6))
		pass
	L_GameFaithStory.bondsClean()
	L_GameStory.stAdd(k, "fu", (x.get("nick") if x is Dictionary else J.g(x, "nick")))
	L_GameSkillsMarket.checkEvolve(k)
	L_GamePlayer.syncMinion(k)
	if k is Dictionary: k["hp"] = (k.get("maxHp") if k is Dictionary else J.g(k, "maxHp"))
	else: J.sk(k, "hp", (k.get("maxHp") if k is Dictionary else J.g(k, "maxHp")))
	L_GamePlayer.tally("fused")
	L_GameGateRules.recBest("ftr", J.length_((k.get("traits") if k is Dictionary else J.g(k, "traits"))))
	L_GameGateRules.recArmy()
	J.fcall(L_Scenes.sfx, ["raise"])
	return k

static func lockItem(u = null):
	var it = L_GameRuns.findItem(u)
	if not (it is Array or it is Dictionary or (it and it == it)):
		return false
		pass
	if J.t((it.get("lk") if it is Dictionary else J.g(it, "lk"))):
		J.del(it, "lk")
		pass
	else:
		if it is Dictionary: it["lk"] = true
		else: J.sk(it, "lk", true)
		pass
	return true

static func cleanNick(t = null):
	return J.mc_slice(J.mc_trim(J.mc_replace(J.mc_replace(J.s(("" if (t == null) else t)), J.re("[^\\p{L}\\p{N} '\\-]", "gu"), ""), J.re("\\s+", "g"), " ")), 0.0, NICK_MAX)

static func cleanText(t = null):
	return J.mc_replace(J.s(("" if (t == null) else t)), J.re("[<>&\"]", "g"), "")

static func renameMinion(uid = null, name = null):
	var m = findMinion(uid)
	var n = cleanNick(name)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or not (n is Array or n is Dictionary or (n and n == n))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
		pass
	if m is Dictionary: m["nick"] = n
	else: J.sk(m, "nick", n)
	return true

static func mPower(m = null):
	return ((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * 2.0) + J.div(J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))), 4.0))

static func sortArmy(k = null):
	if (not J.t(J.gi(ARMY_SORTS, k)) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
		pass
	var ord = {"vanguard": 0.0, "striker": 1.0, "mender": 2.0, "reaper": 3.0, "hexer": 4.0}
	var _f1 = func(a = null, b = null):
		return ((J.n(J.gi(ord, (a.get("role") if a is Dictionary else J.g(a, "role")))) - J.n(J.gi(ord, (b.get("role") if b is Dictionary else J.g(b, "role"))))) if J.t((J.n(J.gi(ord, (a.get("role") if a is Dictionary else J.g(a, "role")))) - J.n(J.gi(ord, (b.get("role") if b is Dictionary else J.g(b, "role")))))) else (J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))) - J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))))
	var _f2 = func(a_1 = null, b_1 = null):
		return ((J.n((b_1.get("lvl") if b_1 is Dictionary else J.g(b_1, "lvl"))) - J.n((a_1.get("lvl") if a_1 is Dictionary else J.g(a_1, "lvl")))) if J.t((J.n((b_1.get("lvl") if b_1 is Dictionary else J.g(b_1, "lvl"))) - J.n((a_1.get("lvl") if a_1 is Dictionary else J.g(a_1, "lvl"))))) else (J.n(mPower(b_1)) - J.n(mPower(a_1))))
	var _f3 = func(a_2 = null, b_2 = null):
		return (J.n(mPower(b_2)) - J.n(mPower(a_2)))
	J.mc_sort((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (_f1 if (k is String and k == "role") else (_f2 if (k is String and k == "level") else _f3)))
	return true

static func dustValue(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	return (0.0 if (not (d is Array or d is Dictionary or (d and d == d)) or J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) else J.add(J.gi(DUST_TIER, (d.get("tier") if d is Dictionary else J.g(d, "tier"))), J.m_floor(J.div(J.n(((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else (it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else (it.get("ro") if it is Dictionary else J.g(it, "ro")))) else 0.0)), 2.0))))

static func salvage(u = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return 0.0
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)
	var i = J.mc_findIndex((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f1)
	if J.lt(i, 0.0):
		return 0.0
		pass
	var it = J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), i)
	if (J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")) or J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))):
		return 0.0
		pass
	J.mc_splice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), i, 1.0)
	var n = dustValue(it)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), n)
	else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), n))
	L_GamePlayer.tally("salvaged")
	return n

static func salvageTier(t = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.mc_includes(L_GameGateRules.BULK_TIERS, t)) or not J.t(workOpen())):
		return null
		pass
	var list = L_GameGateRules.tierLot(t)
	var n = 0.0
	for it in J.iter(list):
		n = J.add(n, salvage((it.get("u") if it is Dictionary else J.g(it, "u"))))
		pass
	if J.t((float(list.size()) if list is Array else J.length_(list))):
		J.fcall(L_Scenes.sfx, ["fail"])
		pass
	return {"n": (float(list.size()) if list is Array else J.length_(list)), "d": n}

static func salvageJunk():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
		pass
	var list = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.fv(L_GameGateRules.isJunk))
	var n = 0.0
	for it in J.iter(list):
		n = J.add(n, salvage((it.get("u") if it is Dictionary else J.g(it, "u"))))
		pass
	if J.t((float(list.size()) if list is Array else J.length_(list))):
		J.fcall(L_Scenes.sfx, ["fail"])
		pass
	return {"n": (float(list.size()) if list is Array else J.length_(list)), "d": n}

static func lineMax(it = null):
	return J.gi((J.gi(L_GameData.ROLL_LINES, J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier")) if J.t(J.gi(L_GameData.ROLL_LINES, J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier"))) else [0.0]), 0.0)

static func enchCost(it = null):
	return J.m_max_v([1.0, J.m_round(((3.0 + (J.n(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier")) * 4.0)) * (1.0 - (J.n(B_FORGE) * J.n(bl("forge"))))))])

static func rollLine(it = null, skip = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var _f1 = func(x = null):
		return (not J.mc_includes(skip, x))
	var k = L_GameData.pick(J.mc_filter(L_GameData.rollKeys((d.get("slot") if d is Dictionary else J.g(d, "slot"))), _f1))
	return [k, J.m_max_v([1.0, J.m_round(((J.n(J.gi(L_GameData.ROLL_KEYS, k)) * J.n(J.gi(L_GameData.TM, (d.get("set") if d is Dictionary else J.g(d, "set"))))) * J.n(L_GameData.rnd(0.5, 1.0))))])]

static func rollMax(it = null, k = null):
	return J.m_max_v([1.0, J.m_round((J.n(J.gi(L_GameData.ROLL_KEYS, k)) * J.n(J.gi(L_GameData.TM, J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "set")))))])

static func temperCost(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	return J.m_round(((((J.n(TEMPER_GOLD) * J.n(J.add((d.get("tier") if d is Dictionary else J.g(d, "tier")), 1.0))) * (1.0 + (0.5 * J.n((d.get("set") if d is Dictionary else J.g(d, "set")))))) * J.m_pow(TEMPER_GROW, ((it.get("tp") if it is Dictionary else J.g(it, "tp")) if J.t((it.get("tp") if it is Dictionary else J.g(it, "tp"))) else 0.0))) * J.n(L_GameTown2.temperK())))

static func temperTo(it = null, i = null):
	var _t1 = ((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t(((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
	var l = (J.gi((it.get("ro") if it is Dictionary else J.g(it, "ro")), i) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if not (l is Array or l is Dictionary or (l and l == l)):
		return null
		pass
	var mx = rollMax(it, (l[0] if l is Array and l.size() > 0 else J.gi(l, 0.0)))
	return (null if J.ge((l[1] if l is Array and l.size() > 1 else J.gi(l, 1.0)), mx) else J.m_min_v([mx, J.add((l[1] if l is Array and l.size() > 1 else J.gi(l, 1.0)), J.m_max_v([1.0, J.m_ceil(((J.n(mx) - J.n((l[1] if l is Array and l.size() > 1 else J.gi(l, 1.0)))) * J.m_min_v([1.0, (J.n(TEMPER_STEP) * J.n(L_GameTown2.temperStep()))])))]))]))

static func temper(u = null, i = null, pay = null):
	var it = L_GameRuns.findItem(u)
	if ((not (it is Array or it is Dictionary or (it and it == it)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(workOpen())):
		return false
		pass
	var v = temperTo(it, i)
	var c = L_GamePurse.psTemperPay(it, temperCost(it), pay)
	if (((v == null) or J.lt(c, 0.0)) or J.lt(J.g(L_GameData.S, "gold"), c)):
		return false
		pass
	if ((pay is String and pay == "s") or (pay is String and pay == "o")):
		L_GamePurse.psTemperSpend(it, pay)
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	var _f3 = func():
		var r = J.mc_slice((it.get("ro") if it is Dictionary else J.g(it, "ro")))
		J.si(r, i, [J.gi(J.gi(r, i), 0.0), v])
		if it is Dictionary: it["ro"] = r
		else: J.sk(it, "ro", r)
	L_GameRuns.vitals(_f3)
	if it is Dictionary: it["tp"] = J.add(((it.get("tp") if it is Dictionary else J.g(it, "tp")) if J.t((it.get("tp") if it is Dictionary else J.g(it, "tp"))) else 0.0), 1.0)
	else: J.sk(it, "tp", J.add(((it.get("tp") if it is Dictionary else J.g(it, "tp")) if J.t((it.get("tp") if it is Dictionary else J.g(it, "tp"))) else 0.0), 1.0))
	L_GamePlayer.tally("tempered")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func uniqHeart(id = null):
	var d = J.gi(L_GameData.ITEM, id)
	if (not (d is Array or d is Dictionary or (d and d == d)) or not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))):
		return null
		pass
	return ("b:" + J.s((J.gi(J.g((L_GameData.DUNGEONS[5] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 5 else J.gi(L_GameData.DUNGEONS, 5.0)), "boss"), 0.0) if J.t((d.get("rival") if d is Dictionary else J.g(d, "rival"))) else (J.gi(L_GameData.TW_BOSS, L_GameData.clamp_((J.m_round(J.div(J.n((d.get("floor") if d is Dictionary else J.g(d, "floor"))), 10.0)) - 1.0), 0.0, ((float(L_GameData.TW_BOSS.size()) if L_GameData.TW_BOSS is Array else J.length_(L_GameData.TW_BOSS)) - 1.0))) if J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, (d.get("set") if d is Dictionary else J.g(d, "set"))), "boss"), 0.0)))))

static func awakenScale(d = null):
	return ((1.0 + J.div(J.n((d.get("floor") if d is Dictionary else J.g(d, "floor"))), 50.0)) if J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) else (1.0 + (J.n((d.get("set") if d is Dictionary else J.g(d, "set"))) * 0.2)))

static func awakenCost(it = null):
	var d = J.gi(L_GameData.ITEM, ((it.get("id") if it is Dictionary else J.g(it, "id")) if (it is Array or it is Dictionary or (it and it == it)) else it))
	if ((not (d is Array or d is Dictionary or (d and d == d)) or not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) or J.ge(J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0), AWAKEN_MAX)):
		return null
		pass
	var n = J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0)
	var k = awakenScale(d)
	return {"g": L_GameCollection.collAwaken((J.m_round(J.div(((J.n(AWAKEN_GOLD) * J.n(k)) * J.m_pow(AWAKEN_GROW, n)), 100.0)) * 100.0)), "d": J.m_round(((J.n(AWAKEN_DUST) * J.n(k)) * J.n(J.add(n, 1.0)))), "h": J.add(n, 1.0), "key": uniqHeart((it.get("id") if it is Dictionary else J.g(it, "id")))}

static func awakenTotal(set = null):
	var g = 0.0
	var it = {"id": ("u" + J.s(set))}
	var n = 0.0
	var _first1 = true
	while true:
		if not _first1:
			n = J.n(n) + 1.0
			pass
		_first1 = false
		if not (J.lt(n, AWAKEN_MAX)):
			break
		if it is Dictionary: it["aw"] = n
		else: J.sk(it, "aw", n)
		g = J.add(g, J.g(awakenCost(it), "g"))
		pass
	return g

static func canAwaken(it = null):
	var c = awakenCost(it)
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (c is Array or c is Dictionary or (c and c == c)))) else (not not (c is Array or c is Dictionary or (c and c == c))))
	var _t2 = (workOpen() if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.ge(J.g(L_GameData.S, "gold"), (c.get("g") if c is Dictionary else J.g(c, "g"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d"))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return (J.ge((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key"))) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key")))) else 0.0), (c.get("h") if c is Dictionary else J.g(c, "h"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func awaken(u = null):
	var it = L_GameRuns.findItem(u)
	if (not (it is Array or it is Dictionary or (it and it == it)) or not J.t(canAwaken(it))):
		return false
		pass
	var c = awakenCost(it)
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n((c.get("g") if c is Dictionary else J.g(c, "g"))))
	J.sk_acc(_o1, "gold", _t2)
	var _o3 = L_GameData.S
	var _t4 = (J.n((_o3.get("dust") if _o3 is Dictionary else J.g(_o3, "dust"))) - J.n((c.get("d") if c is Dictionary else J.g(c, "d"))))
	if _o3 is Dictionary: _o3["dust"] = _t4
	else: J.sk(_o3, "dust", _t4)
	var _o5 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k6 = (c.get("key") if c is Dictionary else J.g(c, "key"))
	var _t7 = (J.n(J.gi(_o5, _k6)) - J.n((c.get("h") if c is Dictionary else J.g(c, "h"))))
	J.si(_o5, _k6, _t7)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key")))):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key")))
		pass
	var _f8 = func():
		if it is Dictionary: it["aw"] = (J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0) + 1.0)
		else: J.sk(it, "aw", (J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0) + 1.0))
	L_GameRuns.vitals(_f8)
	L_GamePlayer.tally("awakened")
	L_GamePlayer.tally("awakenG", (c.get("g") if c is Dictionary else J.g(c, "g")))
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func heartsKept(k = null):
	var n = 0.0
	for it in J.iter(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]))):
		if ((((it is Array or it is Dictionary or (it and it == it)) and J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))) and J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) and J.eq(uniqHeart((it.get("id") if it is Dictionary else J.g(it, "id"))), k)):
			var r = J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0)
			var _first1 = true
			while true:
				if not _first1:
					r = J.n(r) + 1.0
					pass
				_first1 = false
				if not (J.lt(r, AWAKEN_MAX)):
					break
				n = J.add(n, J.add(r, 1.0))
				pass
			pass
		pass
	return n

static func enchant(u = null, line = null):
	var it = L_GameRuns.findItem(u)
	if ((not (it is Array or it is Dictionary or (it and it == it)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))):
		return false
		pass
	var c = enchCost(it)
	var ro = ((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else [])
	if J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), c):
		return false
		pass
	if J.lt(line, 0.0):
		if J.ge((float(ro.size()) if ro is Array else J.length_(ro)), lineMax(it)):
			return false
			pass
		pass
	else:
		if not J.t(J.gi(ro, line)):
			return false
			pass
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("dust") if _o1 is Dictionary else J.g(_o1, "dust"))) - J.n(c))
	if _o1 is Dictionary: _o1["dust"] = _t2
	else: J.sk(_o1, "dust", _t2)
	var _f3 = func():
		var r = J.mc_slice(ro)
		if J.lt(line, 0.0):
			var _f4 = func(x = null):
				return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
			J.mc_push(r, rollLine(it, J.mc_map(r, _f4)))
			pass
		else:
			var _f5 = func(x_1 = null, i = null):
				return (not J.eq(i, line))
			var _f6 = func(x_2 = null):
				return (x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0))
			J.si(r, line, rollLine(it, J.mc_map(J.mc_filter(r, _f5), _f6)))
			pass
		if it is Dictionary: it["ro"] = r
		else: J.sk(it, "ro", r)
	L_GameRuns.vitals(_f3)
	L_GamePlayer.tally("enchanted")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func blRaw(k = null):
	var _t1 = (J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k) if J.t(((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func sg():
	if not J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))):
		if L_GameData.S is Dictionary: L_GameData.S["siege"] = {"next": 0.0, "pending": false, "dmg": null, "warned": 0.0}
		else: J.sk(L_GameData.S, "siege", {"next": 0.0, "pending": false, "dmg": null, "warned": 0.0})
		pass
	return (L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))

static func builtLevels():
	var _f1 = func(a = null, k = null):
		return J.add(a, blRaw(k))
	return J.mc_reduce(J.call_static("Object", "keys", [BUILD]), _f1, 0.0)

static func siegeTonight():
	var _t1 = (J.fcall(siegeOpen, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.gt(J.g(sg(), "next"), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g(sg(), "next")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func siegeWarned():
	var _t1 = (J.fcall(siegeOpen, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.gt(J.g(sg(), "next"), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n(J.g(sg(), "next")) - 1.0)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func siegeGate():
	return topGate()

static func siegeLvl():
	return J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - J.n(SIEGE_LV))])

static func siegeGap():
	var a = J.ushr(J.bxor(J.bxor(J.m_imul(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), 2654435761.0), J.m_imul(J.add(L_GamePlayer.T_("sieges"), 7.0), 40503.0)), J.m_imul(J.add(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 3.0), 97.0)), 0.0)
	a = J.bxor(a, J.ushr(a, 15.0))
	a = J.ushr(J.m_imul(a, 2246822519.0), 0.0)
	a = J.ushr(J.bxor(a, J.ushr(a, 13.0)), 0.0)
	var G_ = L_GameDread.dreadGap()
	return J.m_max_v([2.0, J.m_round(J.div(J.n(J.add((G_[0] if G_ is Array and G_.size() > 0 else J.gi(G_, 0.0)), J.mod(a, ((J.n((G_[1] if G_ is Array and G_.size() > 1 else J.gi(G_, 1.0))) - J.n((G_[0] if G_ is Array and G_.size() > 0 else J.gi(G_, 0.0)))) + 1.0)))), J.n(L_GameModes.custK("siege"))))])

static func siegeTick():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t(J.fcall(siegeOpen, []))):
		return null
		pass
	var g = sg()
	if J.t(L_GameSiege2.siegePeace()):
		if (J.t((g.get("next") if g is Dictionary else J.g(g, "next"))) and not J.t((g.get("pending") if g is Dictionary else J.g(g, "pending")))):
			if g is Dictionary: g["next"] = 0.0
			else: J.sk(g, "next", 0.0)
			pass
		return null
		pass
	if (not J.t((g.get("next") if g is Dictionary else J.g(g, "next"))) or J.lt((g.get("next") if g is Dictionary else J.g(g, "next")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		if g is Dictionary: g["next"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), siegeGap())
		else: J.sk(g, "next", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), siegeGap()))
		pass
	if ((J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ((J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0) - J.n(L_GameTown2.bellAhead()))) and J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g.get("next") if g is Dictionary else J.g(g, "next")))) and not J.ge((g.get("warned") if g is Dictionary else J.g(g, "warned")), ((J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0) - J.n(L_GameTown2.bellAhead())))):
		if g is Dictionary: g["warned"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(g, "warned", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePlayer.tally("siegeWarned")
		L_GamePlayer.notify("The living march on the necropolis tomorrow at dusk. When the day ends they will be at the walls. The Codex has a page on sieges.", "bad")
		L_GameBoard.inqPost()
		pass

static func siegeHpMul(m = null):
	return ((1.0 + (J.n(SIEGE_CRYPT) * J.n(L_GameSiege2.sbl("crypt")))) if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) else 1.0)

static func siegeArmorK():
	return (1.0 - (J.n(SIEGE_FORGE) * J.n(L_GameSiege2.sbl("forge"))))

static func siegePerks():
	var _f1 = func(k = null):
		return (J.gt(bl(k), 0.0) if J.t(J.gi(SIEGE_PERK, k)) else J.gi(SIEGE_PERK, k))
	var _f2 = func(k_1 = null):
		return {"k": k_1, "name": J.g(J.gi(BUILD, k_1), "name"), "t": J.mcall(J.gi(SIEGE_PERK, k_1), "t", [bl(k_1)])}
	return J.mc_map(J.mc_filter(J.call_static("Object", "keys", [BUILD]), _f1), _f2)

static func guardable():
	var _f1 = func(k = null):
		var _t2 = J.gt(blRaw(k), 0.0)
		return ((not J.eq(J.g(sg(), "dmg"), k)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter(J.call_static("Object", "keys", [BUILD]), _f1)

static func guardDefault():
	var _f1 = func(a = null, k = null):
		return (a if ((a is Array or a is Dictionary or (a and a == a)) and J.ge(blRaw(a), blRaw(k))) else k)
	return J.mc_reduce(guardable(), _f1, null)

static func wallPool():
	return J.mc_slice(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))

static func siegeGuard(k = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")) or not J.mc_includes(guardable(), k)):
		return false
		pass
	var _o1 = sg()
	var _t2 = k
	if _o1 is Dictionary: _o1["guard"] = _t2
	else: J.sk(_o1, "guard", _t2)
	return true

static func siegeWallPick(uid = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")):
		return false
		pass
	var g = sg()
	var _f1 = func(u = null):
		var _f2 = func(m = null):
			return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), u)
		return J.mc_some(wallPool(), _f2)
	var _t3 = J.mc_filter(((g.get("wall") if g is Dictionary else J.g(g, "wall")) if J.t((g.get("wall") if g is Dictionary else J.g(g, "wall"))) else []), _f1)
	if g is Dictionary: g["wall"] = _t3
	else: J.sk(g, "wall", _t3)
	var w = _t3
	if J.mc_includes(w, uid):
		var _f4 = func(u_1 = null):
			return (not J.eq(u_1, uid))
		if g is Dictionary: g["wall"] = J.mc_filter(w, _f4)
		else: J.sk(g, "wall", J.mc_filter(w, _f4))
		return true
		pass
	var _f5 = func(m_1 = null):
		return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), uid)
	if (J.ge((float(w.size()) if w is Array else J.length_(w)), SIEGE_WALL) or not J.mc_some(wallPool(), _f5)):
		return false
		pass
	J.mc_push(w, uid)
	return true

static func startSiege():
	var g = sg()
	if g is Dictionary: g["pending"] = true
	else: J.sk(g, "pending", true)
	if not J.mc_includes(guardable(), (g.get("guard") if g is Dictionary else J.g(g, "guard"))):
		if g is Dictionary: g["guard"] = guardDefault()
		else: J.sk(g, "guard", guardDefault())
		pass
	if not J.call_static("Array", "isArray", [(g.get("wall") if g is Dictionary else J.g(g, "wall"))]):
		if g is Dictionary: g["wall"] = []
		else: J.sk(g, "wall", [])
		pass
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "siege"
	else: J.sk(L_GameData.S, "mode", "siege")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = null
	else: J.sk(L_GameData.S, "run", null)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	J.fcall(L_Scenes.sfx, ["warn"])

static func siegeFoe(role = null, lvl = null, di = null, boss = null, elite = null):
	var t = ([SIEGE_BOSS, 1.0, 1.0] if (boss is Array or boss is Dictionary or (boss and boss == boss)) else J.gi(SIEGE_FOES, role))
	var s = L_GamePlayer.mobStats(di, lvl, (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), boss, elite)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "base": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "role": ("reaper" if (boss is Array or boss is Dictionary or (boss and boss == boss)) else role), "rankI": di, "lvl": lvl, "hf": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "af": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "boss": boss, "elite": elite, "maxHp": J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(SIEGE_HP))), "hp": 0.0, "atk": J.m_max_v([1.0, J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(SIEGE_ATK)))]), "dead": false, "living": true}
	if e is Dictionary: e["hp"] = (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))
	else: J.sk(e, "hp", (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")))
	if (boss is Array or boss is Dictionary or (boss and boss == boss)):
		L_GameGateRules.giveAbility(e, SIEGE_MOVE)
		L_GameBossKits.giveKit(e)
		pass
	return e

static func spawnSiege():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var lvl = siegeLvl()
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var list = L_GameSiege2.siegeWaveList(r, lvl, di)
	if (J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)) and J.t(L_GameRivalArc.rivalSiegeNow())):
		L_GameRivalArc.rivalSiegeWave(list, r)
		pass
	L_GameData.foeScale(list, J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), di))
	affixAll(list)
	L_GameTown2.townSiegeWave(list, r)
	if r is Dictionary: r["enemies"] = L_GameFights.rankSplit(r, list)
	else: J.sk(r, "enemies", L_GameFights.rankSplit(r, list))
	if r is Dictionary: r["corpses"] = []
	else: J.sk(r, "corpses", [])
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	if r is Dictionary: r["turn"] = 1.0
	else: J.sk(r, "turn", 1.0)
	if r is Dictionary: r["fx"] = {}
	else: J.sk(r, "fx", {})
	if r is Dictionary: r["target"] = J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "id")
	else: J.sk(r, "target", J.g(J.gi((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), 0.0), "id"))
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
	if r is Dictionary: r["quiet"] = null
	else: J.sk(r, "quiet", null)
	J.fcall(L_GameRuns.log_, [((((("Siege, wave " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + " of ") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + ". ") + J.s((((J.s(J.g(L_GameRivalTrials.rv(), "name")) + " comes through the smoke with your stolen dead.") if J.t((r.get("rivalSiege") if r is Dictionary else J.g(r, "rivalSiege"))) else L_GameSiege2.siegeBossLine(r)) if J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)) else ("More of the living climb the walls." if J.t((r.get("room") if r is Dictionary else J.g(r, "room"))) else "Torches at the walls. The living have come for you."))))])
	if (J.t((r.get("room") if r is Dictionary else J.g(r, "room"))) and J.t(L_GameSiege2.sbl("altar"))):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var n = J.m_round(((J.n(L_GamePlayer.pMana()) * J.n(SIEGE_ALT)) * J.n(L_GameSiege2.sbl("altar"))))
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), n)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), n)]))
		J.fcall(L_GameRuns.log_, [(("The Altar answers: +" + J.s(n)) + " mana."), "ok"])
		pass
	if (J.t((r.get("room") if r is Dictionary else J.g(r, "room"))) and J.t(L_GameSiege2.sbl("ossuary"))):
		var oi = 0.0
		var _first1 = true
		while true:
			if not _first1:
				oi = J.n(oi) + 1.0
				pass
			_first1 = false
			if not (((J.lt(oi, L_GameSiege2.ossN()) and J.t((r.get("fallen") if r is Dictionary else J.g(r, "fallen")))) and J.t(J.length_((r.get("fallen") if r is Dictionary else J.g(r, "fallen")))))):
				break
			var c = J.gi(J.mc_splice((r.get("fallen") if r is Dictionary else J.g(r, "fallen")), J.m_floor((J.m_random() * J.length_((r.get("fallen") if r is Dictionary else J.g(r, "fallen"))))), 1.0), 0.0)
			var lv = J.m_max_v([1.0, (J.n((c.get("lvl") if c is Dictionary else J.g(c, "lvl"))) - (J.n(SIEGE_OSS_GAP) * J.m_max_v([0.0, (J.n(J.add(SIEGE_OSS_REF, 1.0)) - J.n(L_GameSiege2.sbl("ossuary")))])))])
			var _o2 = L_GameData.S
			var _t3 = J.n((_o2.get("uid") if _o2 is Dictionary else J.g(_o2, "uid")))
			if _o2 is Dictionary: _o2["uid"] = _t3 + 1.0
			else: J.sk(_o2, "uid", _t3 + 1.0)
			var m = {"uid": (_t3 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (c.get("name") if c is Dictionary else J.g(c, "name")), "kind": (c.get("base") if c is Dictionary else J.g(c, "base")), "role": (c.get("role") if c is Dictionary else J.g(c, "role")), "rankI": (c.get("rankI") if c is Dictionary else J.g(c, "rankI")), "lvl": lv, "lvl0": lv, "xp": 0.0, "boss": false, "elite": false, "hf": (c.get("hf") if c is Dictionary else J.g(c, "hf")), "af": (c.get("af") if c is Dictionary else J.g(c, "af")), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [], "thrall": true}
			L_GamePlayer.syncMinion(m)
			if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
			else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
			J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
			J.fcall(L_GameRuns.log_, [(((("The Ossuary stirs: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + ", once ") + J.s(L_GameSkillsMarket.withArticle((c.get("base") if c is Dictionary else J.g(c, "base"))))) + ", rises to fight for you tonight."), "ok"])
			pass
		pass
	L_GameGateRules.roomStart(list)
	var _f4 = func(e = null):
		return (e.get("boss") if e is Dictionary else J.g(e, "boss"))
	if J.mc_some(L_GameRuns.liveFoes(), _f4):
		L_Fx.fxe("boss", (list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)))
		pass

static func beginSiege():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")):
		return false
		pass
	var di = siegeGate()
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "di": di, "room": 0.0, "rooms": SIEGE_WAVES, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0, "fallen": []}
	else: J.sk(L_GameData.S, "run", {"siege": 1.0, "di": di, "room": 0.0, "rooms": SIEGE_WAVES, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0, "fallen": []})
	L_GameSiege2.siegeBegin2((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	var g = sg()
	var _f1 = func(m = null):
		return J.mc_includes(((g.get("wall") if g is Dictionary else J.g(g, "wall")) if J.t((g.get("wall") if g is Dictionary else J.g(g, "wall"))) else []), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
	var w = J.mc_slice(J.mc_filter(wallPool(), _f1), 0.0, SIEGE_WALL)
	var _f2 = func(m_1 = null):
		return (not J.mc_includes(w, m_1))
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
	else: J.sk(L_GameData.S, "reserve", J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2))
	var _f3 = func(m_2 = null):
		if m_2 is Dictionary: m_2["wall"] = true
		else: J.sk(m_2, "wall", true)
		J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_2)
	J.mc_forEach(w, _f3)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePlayer.syncArmy()
	var _f4 = func(m_3 = null):
		if m_3 is Dictionary: m_3["hp"] = (m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))
		else: J.sk(m_3, "hp", (m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp")))
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f4)
	L_GamePantheon.titheSouls()
	L_GameRivalArc.allyAid((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	L_GameVillages.vilAid((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	L_GameAppr.apprAid((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	L_GameVillages.knightJoin((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	spawnSiege()
	return true

static func nextWave():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(c = null):
		return (not J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))))
	if r is Dictionary: r["fallen"] = J.mc_concat(((r.get("fallen") if r is Dictionary else J.g(r, "fallen")) if J.t((r.get("fallen") if r is Dictionary else J.g(r, "fallen"))) else []), J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1))
	else: J.sk(r, "fallen", J.mc_concat(((r.get("fallen") if r is Dictionary else J.g(r, "fallen")) if J.t((r.get("fallen") if r is Dictionary else J.g(r, "fallen"))) else []), J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1)))
	if r is Dictionary: r["corpses"] = []
	else: J.sk(r, "corpses", [])
	if P_ is Dictionary: P_["hp"] = J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))))])
	else: J.sk(P_, "hp", J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))))]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))))))])
	else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))))))]))
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	var _f2 = func(m = null):
		if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			if m is Dictionary: m["hp"] = J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.4))
			else: J.sk(m, "hp", J.m_ceil((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.4)))
			pass
		if m is Dictionary: m["hp"] = J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), J.add((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n((L_GameData.DIFF.get("mheal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mheal"))))))])
		else: J.sk(m, "hp", J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), J.add((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n((L_GameData.DIFF.get("mheal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mheal"))))))]))
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	if r is Dictionary: r["cd"] = {}
	else: J.sk(r, "cd", {})
	if r is Dictionary: r["frenzy"] = 0.0
	else: J.sk(r, "frenzy", 0.0)
	if r is Dictionary: r["silence"] = 0.0
	else: J.sk(r, "silence", 0.0)
	if r is Dictionary: r["serm"] = 0.0
	else: J.sk(r, "serm", 0.0)
	if r is Dictionary: r["event"] = null
	else: J.sk(r, "event", null)
	if r is Dictionary: r["doors"] = null
	else: J.sk(r, "doors", null)
	J.mc_forEach(L_GameRuns.allies(), J.fv(L_GameGateRules.clearAll))
	var _o3 = r
	var _t4 = J.n((_o3.get("room") if _o3 is Dictionary else J.g(_o3, "room")))
	if _o3 is Dictionary: _o3["room"] = _t4 + 1.0
	else: J.sk(_o3, "room", _t4 + 1.0)
	if r is Dictionary: r["roomKind"] = "fight"
	else: J.sk(r, "roomKind", "fight")
	var ev = (r.get("events") if r is Dictionary else J.g(r, "events"))
	spawnSiege()
	for x in J.iter(ev):
		J.fcall(L_GameRuns.log_, [(x.get("m") if x is Dictionary else J.g(x, "m")), ("bad" if J.eq((x.get("c") if x is Dictionary else J.g(x, "c")), "bad") else "ok")])
		pass

static func siegeGoldPay():
	var di = siegeGate()
	var lv = J.add(J.g(J.gi(L_GameData.RK, di), "lv"), 1.0)
	return J.m_round((((((((((J.n(L_GameWx.wxPyresPay()) * J.n(SIEGE_GOLD)) * 20.0) * (1.0 + (J.n(lv) * 0.5))) * (1.0 + (J.n(di) * 0.5))) * J.n(L_GameData.ngpReward())) * J.n(L_GameTown2.siegePayK())) * J.n(L_GameAsc.ascSiege())) * J.n(L_GameSiege2.siegePay2())) * J.n(L_GameScars.scarPay())))

static func siegeWon(r = null):
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var g = siegeGoldPay()
	var d = J.m_round((((J.n(SIEGE_DUST) * (6.0 + J.m_floor(J.div(J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), 4.0)))) * (1.0 + (J.n(BOUNTY_GATE) * J.n(di)))) * J.n(L_GameTown2.siegeDustK())))
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	var _o1 = (L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest"))
	var _t2 = J.n((_o1.get("clears") if _o1 is Dictionary else J.g(_o1, "clears")))
	if _o1 is Dictionary: _o1["clears"] = _t2 + 1.0
	else: J.sk(_o1, "clears", _t2 + 1.0)
	var _o3 = L_GameData.S
	var _t4 = J.add(J.g(_o3, "gold"), g)
	J.sk_acc(_o3, "gold", _t4)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d)
	else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d))
	L_GamePlayer.tally("sieges")
	L_GamePlayer.tally("siegeWins")
	var _o5 = sg()
	var _t6 = false
	if _o5 is Dictionary: _o5["pending"] = _t6
	else: J.sk(_o5, "pending", _t6)
	var _o7 = sg()
	var _t8 = 0.0
	if _o7 is Dictionary: _o7["next"] = _t8
	else: J.sk(_o7, "next", _t8)
	var _f9 = func(x = null):
		return (J.gt(J.gi((J.gi(L_GameData.ROLL_LINES, J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "tier")) if J.t(J.gi(L_GameData.ROLL_LINES, J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "tier"))) else [0.0]), 0.0), 0.0) if J.t((not J.t(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "uq")))) else (not J.t(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "uq"))))
	var id = L_GameData.pickNorm(J.mc_filter(L_GameData.tableFor(di, "reaper", true, false), _f9))
	var it = L_GameRuns.addItem(id, L_GameData.rollItem(id, true))
	if (it is Array or it is Dictionary or (it and it == it)):
		J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
		if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
		else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		pass
	else:
		J.mc_push((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")), J.g(J.gi(L_GameData.ITEM, id), "name"))
		pass
	if r is Dictionary: r["siegePay"] = {"g": g, "d": d, "item": (J.g(J.gi(L_GameData.ITEM, id), "name") if (it is Array or it is Dictionary or (it and it == it)) else null)}
	else: J.sk(r, "siegePay", {"g": g, "d": d, "item": (J.g(J.gi(L_GameData.ITEM, id), "name") if (it is Array or it is Dictionary or (it and it == it)) else null)})
	L_GameBoard.inqCheck(r, true)
	L_GameTown2.townSiegeWon(r)
	L_GameStory.stSiegeHeld()
	L_GameVillages.standAll(L_GameVillages.VIL_SIEGE_WON, "a siege won")
	L_GameSiege2.stierMove(true)
	if J.t((r.get("rivalSiege") if r is Dictionary else J.g(r, "rivalSiege"))):
		L_GameRivalArc.rivalSiegeWon(r)
		pass
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((("The living break and run. The town will remember this night. +" + J.s(g)) + " gold, +") + J.s(d)) + " bone dust") + (((" and " + J.s(L_GameSkillsMarket.withArticle(J.g(J.gi(L_GameData.ITEM, id), "name")))) + " from the dead") if (it is Array or it is Dictionary or (it and it == it)) else "")) + "."), "c": "ok"})
	if (J.t(J.g(sg(), "guard")) and J.t(J.gi(BUILD, J.g(sg(), "guard")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("The " + J.s(J.g(J.gi(BUILD, J.g(sg(), "guard")), "name"))) + " stood under your guard all night."), "c": "ok"})
		pass
	L_GamePlayer.moment("The necropolis holds", "gold")
	return J.m_round((J.n(J.g(J.gi(L_GameData.RK, di), "clear")) * J.n(SIEGE_XP)))

static func siegeLost(fled = null):
	var g = sg()
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var m = null
	var gd = ((g.get("guard") if g is Dictionary else J.g(g, "guard")) if ((J.t((g.get("guard") if g is Dictionary else J.g(g, "guard"))) and J.gt(blRaw((g.get("guard") if g is Dictionary else J.g(g, "guard"))), 0.0)) and (not J.eq((g.get("dmg") if g is Dictionary else J.g(g, "dmg")), (g.get("guard") if g is Dictionary else J.g(g, "guard"))))) else null)
	var _f1 = func(x = null):
		var _t2 = J.gt(blRaw(x), 0.0)
		return ((not J.eq(x, gd)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var ks = J.mc_filter(J.call_static("Object", "keys", [BUILD]), _f1)
	var why = ("You left the walls to the living. " if (fled is Array or fled is Dictionary or (fled and fled == fled)) else "The living broke through. ")
	if (not J.t((g.get("dmg") if g is Dictionary else J.g(g, "dmg"))) and J.t((float(ks.size()) if ks is Array else J.length_(ks)))):
		var k = L_GameData.pick(ks)
		var _f3 = func():
			if g is Dictionary: g["dmg"] = k
			else: J.sk(g, "dmg", k)
		L_GameRuns.vitals(_f3)
		if (k is String and k == "crypt"):
			siegeOverflow()
			pass
		m = ((((((J.s(why) + "They fired the ") + J.s(J.g(J.gi(BUILD, k), "name"))) + ": its effects are lost until you repair it in town for ") + J.s(repairCost())) + " gold.") + (((" The " + J.s(J.g(J.gi(BUILD, gd), "name"))) + " you guarded was spared.") if (gd is Array or gd is Dictionary or (gd and gd == gd)) else ""))
		pass
	else:
		var f = J.m_round(J.m_min_v([(J.n(J.g(L_GameData.S, "gold")) * J.n(SIEGE_FINE)), J.div((J.n(siegeGoldPay()) * J.n(SIEGE_FINE_MAX)), J.n(SIEGE_GOLD))]))
		var _o4 = L_GameData.S
		var _t5 = (J.n(J.g(_o4, "gold")) - J.n(f))
		J.sk_acc(_o4, "gold", _t5)
		m = (((J.s(why) + ((("With the " + J.s(J.g(J.gi(BUILD, (g.get("dmg") if g is Dictionary else J.g(g, "dmg"))), "name"))) + " still in ruins they took what they could carry instead: ") if J.t((g.get("dmg") if g is Dictionary else J.g(g, "dmg"))) else (("With the " + J.s(J.g(J.gi(BUILD, gd), "name"))) + " under guard they took what they could carry instead: "))) + J.s(f)) + " gold.")
		pass
	L_GameBoard.inqCheck(r, false)
	L_GamePlayer.tally("sieges")
	L_GamePlayer.tally("siegeLosses")
	L_GameVillages.standAll((-J.n(L_GameVillages.VIL_SIEGE_LOST)), "a siege lost")
	L_GameSiege2.stierMove(false)
	L_GameDread.dread(L_GameDread.DREAD_SIEGE_LOST)
	if g is Dictionary: g["pending"] = false
	else: J.sk(g, "pending", false)
	if g is Dictionary: g["next"] = 0.0
	else: J.sk(g, "next", 0.0)
	if (r is Array or r is Dictionary or (r and r == r)):
		if r is Dictionary: r["siegeLoss"] = m
		else: J.sk(r, "siegeLoss", m)
		if r is Dictionary: r["lost"] = true
		else: J.sk(r, "lost", true)
		if J.t((r.get("rivalSiege") if r is Dictionary else J.g(r, "rivalSiege"))):
			L_GameRivalArc.rivalSiegeLost(r)
			pass
		pass
	return m

static func siegeOverflow():
	var _f1 = func(m = null):
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	var n = (J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)) - J.n(L_GamePlayer.slots()))
	if J.le(n, 0.0):
		return null
		pass
	var _f2 = func(m_1 = null):
		return ((not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall")))) if J.t((not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall"))))) else (not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))))
	var out = J.mc_slice(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2), (-J.n(n)))
	var _f3 = func(m_2 = null):
		return (not J.mc_includes(out, m_2))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3))
	var w = L_GameSkillsMarket.homeLine(J.mc_map(out, J.fv(placeMinion)))
	if (w is Array or w is Dictionary or (w and w == w)):
		L_GamePlayer.notify(J.mc_trim(("The Crypt burned: " + J.s(w))), "bad")
		pass

static func siegeEnd():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var g = sg()
	var _f1 = func(m = null):
		return (m.get("wall") if m is Dictionary else J.g(m, "wall"))
	var w = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	var _f2 = func(m_1 = null):
		return ((not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall")))) if J.t((not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall"))))) else (not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
	else: J.sk(L_GameData.S, "mode", "town")
	if (r is Array or r is Dictionary or (r and r == r)):
		var res = ("cleared" if J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared"))) else ("fled" if J.t((r.get("fled") if r is Dictionary else J.g(r, "fled"))) else "fell"))
		L_GameGateRules.recordRun(L_GameData.S, r, res)
		L_GameGateRules.recRun(r, res)
		var sm = L_GameSpirit.spiritBank(r, res)
		if (sm is Array or sm is Dictionary or (sm and sm == sm)):
			L_GamePlayer.notify(sm, "ok")
			pass
		pass
	if L_GameData.S is Dictionary: L_GameData.S["run"] = null
	else: J.sk(L_GameData.S, "run", null)
	L_GameMap.mapSiege()
	L_GameSpokes.spkSiegeEnd()
	L_GameDeep.dpSiegeDone()
	L_GameVillages.raidTierBack()
	if g is Dictionary: g["pending"] = false
	else: J.sk(g, "pending", false)
	if g is Dictionary: g["next"] = 0.0
	else: J.sk(g, "next", 0.0)
	J.del(g, "guard")
	J.del(g, "wall")
	J.del(g, "road")
	wallHome(L_GameData.S, w)
	L_GamePlayer.syncArmy()
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
	else: J.sk(P_, "hp", L_GamePlayer.pMax())
	if P_ is Dictionary: P_["mana"] = L_GamePlayer.pMana()
	else: J.sk(P_, "mana", L_GamePlayer.pMana())
	if P_ is Dictionary: P_["shield"] = 0.0
	else: J.sk(P_, "shield", 0.0)
	J.mc_forEach(L_GameRuns.allies(), J.fv(L_GameGateRules.clearAll))
	var _f3 = func(m_2 = null):
		var _t4 = (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))
		if m_2 is Dictionary: m_2["hp"] = _t4
		else: J.sk(m_2, "hp", _t4)
		return _t4
	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
	L_GamePlayer.closeDay()
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("siegeLoss") if r is Dictionary else J.g(r, "siegeLoss")))):
		L_GamePlayer.notify((r.get("siegeLoss") if r is Dictionary else J.g(r, "siegeLoss")), "bad")
		pass
	else:
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")))):
			L_GamePlayer.notify((((("Last night the necropolis held against the living: +" + J.s(J.g((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")), "g"))) + " gold, +") + J.s(J.g((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")), "d"))) + " bone dust."), "ok")
			pass

static func wallHome(s = null, w = null):
	for m in J.iter(w):
		J.del(m, "wall")
		if J.eq(s, L_GameData.S):
			benchRest(m)
			pass
		else:
			J.del(m, "dots")
			J.del(m, "st")
			if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
			else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
			pass
		var _t1 = ((s.get("reserve") if s is Dictionary else J.g(s, "reserve")) if J.t((s.get("reserve") if s is Dictionary else J.g(s, "reserve"))) else [])
		if s is Dictionary: s["reserve"] = _t1
		else: J.sk(s, "reserve", _t1)
		J.mc_push(_t1, m)
		pass

static func repairCost():
	var k = J.g(sg(), "dmg")
	if not (k is Array or k is Dictionary or (k and k == k)):
		return 0.0
		pass
	var lv = blRaw(k)
	return J.m_round((J.n(J.gi(J.gi(BUILD_COST, J.m_max_v([0.0, ((J.n(lv) - 1.0) - J.n((J.g(J.gi(BUILD, k), "step") if J.t(J.g(J.gi(BUILD, k), "step")) else 0.0)))])), 0.0)) * J.n(SIEGE_REPAIR)))

static func repairBuilding():
	var g = sg()
	var c = repairCost()
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t((g.get("dmg") if g is Dictionary else J.g(g, "dmg")))) or J.lt(J.g(L_GameData.S, "gold"), c)):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	var _f3 = func():
		if g is Dictionary: g["dmg"] = null
		else: J.sk(g, "dmg", null)
	L_GameRuns.vitals(_f3)
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static var _RE0 = J.re("^The ", "")
