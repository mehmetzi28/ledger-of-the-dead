# Translated from src/game-skills-market.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameSkillsMarket
extends RefCounted

static var SK_MAX = null
static var SK_STEP = null
static var SKILLS = null
static var SKILL = null
static var TROPHY_PART = null
static var TROPHY_VAL = null
static var TROPHY = null
static var BELT_MAX = null
static var POTIONS = null
static var SET_PRICE = null
static var STOCK_N = null
static var FORGE_N = null
static var FORGE_GOLD = null
static var MASTERWORK = null
static var BREW_N = null
static var TRAITS = null
static var TRAIT_IDS = null
static var STAGES = null
static var STAGE_MAX = null
static var EVOLVE_STEP = null
static var EVOLVE_AT = null
static var STAGE_FX = null
static var AFFIX_TRAITS = null
static var DEATH_TRAITS = null
static var COMPOUNDS = null
static var COMPOUND = null
static var CMD_ELITE = null
static var CMD_BOSS = null
static var MARK_AT = null
static var BUTCHER_LOW = null
static var MARK_WARD_CAP = null
static var MARK = null
static var MARK_IDS = null
static var RAID_SQUAD = null
static var RAID_K = null
const ALTAR_FAR := 5.0
const ALTAR_CATCH := 0.5
static var RAID_MIN = null
static var RAID_MAX = null
static var RAID_GOLD = null
static var RAID_XP = null
static var RAID_ITEM3 = null
static var RAID_LOSS = null
static var RAID_LOG = null
static var RIFT_LV = null
static var RIFT_ROOMS = null
static var RIFT_STEP = null
static var RIFT_DROP = null
static var RIFT_DROP_MAX = null
static var TIPS = null
static var TIP_META = null
static var TIP_SYS_DAY = null

static func _top():
	SK_MAX = 3.0
	SK_STEP = 5.0
	var _f1 = func(r = null):
		return (("Hurl a lance of bone at your target for " + J.s((70.0 + (15.0 * J.n(r))))) + "% of your Strike plus Siphon. Pierces half of foe armor. Your minions deal " + J.s(J.m_round(100.0 * L_GameMakes.SPEAR_K * J.n(r))) + "% more damage to it until the end of your next turn.")
	var _f2 = func(r_1 = null):
		return (("+" + J.s((6.0 * J.n(r_1)))) + "% max HP. Your minions gain +" + J.s(L_GameMakes.BONE_HP * J.n(r_1)) + "%.")
	var _f3 = func(r_2 = null):
		return (("Knit your minions back together. Each one heals " + J.s((15.0 + (8.0 * J.n(r_2))))) + "% of its max HP, and you and your army are cured of bleeding, burns, poison and blight.")
	var _f4 = func(r_3 = null):
		return (("Detonate a body that fell this room. Every foe takes " + J.s((60.0 + (20.0 * J.n(r_3))))) + "% of your Siphon and " + J.s(J.m_round(100.0 * L_GameMakes.BLAST_K * J.n(r_3))) + "% of your minions' total attack, ignoring armor. That body can no longer be raised.")
	var _f5 = func(r_4 = null):
		return (("+" + J.s(r_4)) + " mana every turn in battle. Your minions deal +" + J.s(100.0 * L_GameMakes.WELL_K * J.n(r_4)) + "% damage to frozen or chilled foes.")
	var _f6 = func(r_5 = null):
		return ((("Your target takes " + J.s((15.0 + (10.0 * J.n(r_5))))) + "% more damage from every source for 3 turns.") + (" It is also Hexed: it deals 20% less damage for 2 turns." if J.ge(r_5, 3.0) else ""))
	var _f7 = func(r_6 = null):
		return (("+" + J.s((5.0 * J.n(r_6)))) + "% gold from kills.")
	var _f8 = func(r_7 = null):
		return (("+" + J.s((6.0 * J.n(r_7)))) + "% minion power.")
	var _f9 = func(r_8 = null):
		return ((((("Deal 50% of your Siphon and freeze your target for " + ("2 turns" if J.ge(r_8, 3.0) else "1 turn")) + ". Bosses resist ") + J.s((60.0 - (10.0 * J.n(r_8))))) + "% of the time.") + (" Even then it is Chilled: it takes 20% more damage for 2 turns." if J.ge(r_8, 2.0) else "") + " The foes beside it are Chilled for 2 turns.")
	var _f10 = func(r_9 = null):
		return (("+" + J.s((4.0 * J.n(r_9)))) + "% XP from kills.")
	var _f11 = func(r_10 = null):
		return (("Strike deals " + J.s((10.0 * J.n(r_10)))) + "% more damage and leaves poison that grows with your minions' total attack.")
	var _f12 = func(r_11 = null):
		return ((("Your minions deal " + J.s((20.0 + (15.0 * J.n(r_11))))) + "% more damage for 3 turns.") + (" They are also Hasted for 2 turns: each strikes again for 50% at the end of the turn." if J.ge(r_11, 3.0) else ""))
	var _f13 = func(r_12 = null):
		return (("+" + J.s((4.0 * J.n(r_12)))) + "% chance to raise the dead.")
	var _f14 = func(r_13 = null):
		return (("You take " + J.s((2.0 * J.n(r_13)))) + "% less damage, and your front row " + J.s(L_GameMakes.HIDE_DR * J.n(r_13)) + "% less.")
	var _f15 = func(r_14 = null):
		return (("+" + J.s((8.0 * J.n(r_14)))) + "% healing received, for you and every minion.")
	var _f16 = func(r_15 = null):
		return (("Deal " + J.s((120.0 + (30.0 * J.n(r_15))))) + "% of your Siphon to your target, ignoring armor, doubled if it is below 35% HP.")
	var _f17 = func(r_16 = null):
		return (("Raising costs " + J.s((6.0 * J.n(r_16)))) + "% less mana.")
	var _f18 = func(r_17 = null):
		return (("+" + J.s((5.0 * J.n(r_17)))) + "% max mana. " + ("Once" if J.eq(r_17, 1.0) else J.s(r_17) + " times") + " a room, a minion that would fall stays up at " + J.s(100.0 * L_GameMakes.WILL_HP) + "% HP for " + J.s(L_GameMakes.WILL_COST) + " mana.")
	var _f19 = func(r_18 = null):
		return (((("Deal " + J.s(J.m_round((J.n(J.add(L_GameData.LANCE_BASE, (J.n(L_GameData.LANCE_STEP) * J.n(r_18)))) * 100.0)))) + "% of your Siphon as frost to your target and freeze it for a turn (bosses resist ") + J.s(((100.0 - J.n(L_GameData.LANCE_BOSS)) - (10.0 * J.n(r_18))))) + "% of the time). The foes beside it are Chilled for 2 turns.")
	var _f20 = func(r_19 = null):
		return (((("Each wound on a foe (poison, blight, bleed, burn; up to " + J.s(L_GameData.PEST_MAX)) + ") makes the wounds on it tick ") + J.s(J.m_round(((J.n(L_GameData.PEST_STEP) * J.n(r_19)) * 100.0)))) + "% harder.")
	SKILLS = [{"id": "spear", "name": "Bone Spear", "type": "active", "lv": 2.0, "cost": 10.0, "cd": 2.0, "desc": _f1}, {"id": "bonearmor", "name": "Bone Armor", "type": "passive", "lv": 3.0, "desc": _f2}, {"id": "mend", "name": "Dark Mending", "type": "active", "lv": 4.0, "cost": 12.0, "cd": 3.0, "desc": _f3}, {"id": "blast", "name": "Corpse Explosion", "type": "active", "lv": 5.0, "cost": 10.0, "cd": 3.0, "desc": _f4}, {"id": "soulwell", "name": "Soul Well", "type": "passive", "lv": 6.0, "desc": _f5}, {"id": "curse", "name": "Curse of Frailty", "type": "active", "lv": 7.0, "cost": 8.0, "cd": 4.0, "desc": _f6}, {"id": "robber", "name": "Grave Robber", "type": "passive", "lv": 8.0, "desc": _f7}, {"id": "gravepact", "name": "Grave Pact", "type": "passive", "lv": 9.0, "desc": _f8}, {"id": "chill", "name": "Grave Chill", "type": "active", "lv": 10.0, "cost": 14.0, "cd": 5.0, "desc": _f9}, {"id": "scholar", "name": "Forbidden Lore", "type": "passive", "lv": 11.0, "desc": _f10}, {"id": "edge", "name": "Necrotic Edge", "type": "passive", "lv": 12.0, "desc": _f11}, {"id": "frenzy", "name": "Unholy Frenzy", "type": "active", "lv": 13.0, "cost": 15.0, "cd": 6.0, "desc": _f12}, {"id": "mastery", "name": "Master of Bones", "type": "passive", "lv": 15.0, "desc": _f13}, {"id": "calcify", "name": "Calcified Hide", "type": "passive", "lv": 16.0, "desc": _f14}, {"id": "sanguine", "name": "Sanguine Rites", "type": "passive", "lv": 17.0, "desc": _f15}, {"id": "reap", "name": "Reap", "type": "active", "lv": 18.0, "cost": 18.0, "cd": 4.0, "desc": _f16}, {"id": "thrift", "name": "Corpse Thrift", "type": "passive", "lv": 20.0, "desc": _f17}, {"id": "deathless", "name": "Deathless Will", "type": "passive", "lv": 22.0, "desc": _f18}, {"id": "lance", "name": "Hoarfrost Lance", "type": "active", "lv": 24.0, "cost": 16.0, "cd": 4.0, "desc": _f19}, {"id": "pest", "name": "Pestilence", "type": "passive", "lv": 24.0, "desc": _f20}]
	SKILL = {}
	var _f21 = func(s = null):
		J.si(SKILL, (s.get("id") if s is Dictionary else J.g(s, "id")), s)
		return s
	J.mc_forEach(SKILLS, _f21)
	TROPHY_PART = J.data("game_skills_market", "TROPHY_PART")
	TROPHY_VAL = [3.0, 7.0, 14.0, 26.0, 45.0, 75.0, 110.0]
	TROPHY = {}
	var _f22 = func():
		var _f23 = func(s_1 = null):
			var x = 0.0
			for c in J.iter(s_1):
				x = J.bor(((J.n(x) * 31.0) + J.mc_charCodeAt(c, 0.0)), 0.0)
				pass
			return J.m_abs(x)
		var h = _f23
		var _f24 = func(key = null, name = null, value = null, ico_ = null, rankI = null, gate = null, role = null):
			if not J.t(J.gi(TROPHY, key)):
				J.si(TROPHY, key, {"name": name, "value": value, "ico": ico_, "rankI": rankI, "gate": gate, "role": role})
				pass
		var add = _f24
		var _f25 = func(n = null, role_1 = null):
			var p = (J.gi(TROPHY_PART, role_1) if J.t(J.gi(TROPHY_PART, role_1)) else (TROPHY_PART.get("vanguard") if TROPHY_PART is Dictionary else J.g(TROPHY_PART, "vanguard")))
			return ((J.s(n) + " ") + J.s(J.gi(p, J.mod(J.fcall(h, [n]), (float(p.size()) if p is Array else J.length_(p))))))
		var part = _f25
		var _f26 = func(D_ = null, i = null):
			var _f27 = func(m = null):
				return J.fcall(add, [(m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), J.fcall(part, [(m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))]), J.gi(TROPHY_VAL, i), (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), i, i, (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))])
			J.mc_forEach((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f27)
			J.fcall(add, [("b:" + J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))), ("The Hunger's Tooth" if J.eq(i, L_GameData.ABBEY) else ("Heart of " + J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)))), (J.n(J.gi(TROPHY_VAL, i)) * 10.0), J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), i, i])
		J.mc_forEach(L_GameData.DUNGEONS, _f26)
		var _f28 = func(m_1 = null):
			return J.fcall(add, [("t:" + J.s((m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)))), J.fcall(part, [(m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0))]), 40.0, (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), 4.0, null, (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0))])
		J.mc_forEach(L_GameData.TW_MOBS, _f28)
		var _f29 = func(n_1 = null, i_1 = null):
			return J.fcall(add, [("b:" + J.s(n_1)), ("Heart of " + J.s(n_1)), (120.0 * J.n(J.add(i_1, 1.0))), n_1, 5.0])
		J.mc_forEach(L_GameData.TW_BOSS, _f29)
		var _f30 = func(B = null, i_2 = null):
			return J.fcall(add, [("b:" + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))), ("Heart of " + J.mc_replace((B.get("name") if B is Dictionary else J.g(B, "name")), _RE0, "")), (J.n(J.gi(TROPHY_VAL, i_2)) * 40.0), (B.get("name") if B is Dictionary else J.g(B, "name")), i_2, i_2])
		J.mc_forEach(L_GameData.SECRET, _f30)
	J.fcall(_f22, [])
	BELT_MAX = 3.0
	var _f31 = func():
		return J.m_round(((((15.0 + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 5.0)) * J.n(L_GameTown2.apoPotK())) * J.n(L_GameDread.dreadPriceK())) * J.n(L_GameAsc.ascPotPrice())))
	var _f32 = func():
		return J.m_round(((((12.0 + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 4.0)) * J.n(L_GameTown2.apoPotK())) * J.n(L_GameDread.dreadPriceK())) * J.n(L_GameAsc.ascPotPrice())))
	POTIONS = {"hp": {"name": "Healing Draught", "key": "Q", "desc": "Restores 35% of your max HP and cures bleeding, burns, poison and blight. Drinking it uses your turn.", "price": _f31}, "mp": {"name": "Mana Tonic", "key": "W", "desc": "Restores 40% of your max mana. Drinking it uses your turn.", "price": _f32}}
	SET_PRICE = [30.0, 80.0, 200.0, 480.0, 1100.0, 2400.0, 4000.0]
	STOCK_N = 4.0
	FORGE_N = 6.0
	FORGE_GOLD = 0.3
	MASTERWORK = 0.2
	BREW_N = 4.0
	TRAITS = J.data("game_skills_market", "TRAITS")
	TRAIT_IDS = J.call_static("Object", "keys", [TRAITS])
	STAGES = ["", "Greater ", "Elder ", "Ancient ", "Eternal "]
	STAGE_MAX = ((float(STAGES.size()) if STAGES is Array else J.length_(STAGES)) - 1.0)
	EVOLVE_STEP = 5.0
	EVOLVE_AT = [0.0, 5.0, 10.0, 18.0, 28.0]
	STAGE_FX = [{"hp": 0.0, "atk": 0.0}, {"hp": 0.2, "atk": 0.1}, {"hp": 0.1, "atk": 0.2}, {"hp": 0.15, "atk": 0.15}, {"hp": 0.2, "atk": 0.2}]
	if TRAITS is Dictionary: TRAITS["commander"] = {"name": "Commander", "desc": "Can lead a raid on a cleared gate from the War table while you stay behind."}
	else: J.sk(TRAITS, "commander", {"name": "Commander", "desc": "Can lead a raid on a cleared gate from the War table while you stay behind."})
	if TRAITS is Dictionary: TRAITS["necrotic"] = {"name": "Necrotic", "desc": "Its hits blight the target for 2 turns: rot damage each turn, and half the healing it receives."}
	else: J.sk(TRAITS, "necrotic", {"name": "Necrotic", "desc": "Its hits blight the target for 2 turns: rot damage each turn, and half the healing it receives."})
	if TRAITS is Dictionary: TRAITS["crushing"] = {"name": "Crushing", "desc": "Its hits sunder the target 1 time in 3: 25% more damage taken for 2 turns."}
	else: J.sk(TRAITS, "crushing", {"name": "Crushing", "desc": "Its hits sunder the target 1 time in 3: 25% more damage taken for 2 turns."})
	if TRAITS is Dictionary: TRAITS["hexing"] = {"name": "Hexing", "desc": "Its hits hex the target 1 time in 3: it deals 20% less damage for 2 turns."}
	else: J.sk(TRAITS, "hexing", {"name": "Hexing", "desc": "Its hits hex the target 1 time in 3: it deals 20% less damage for 2 turns."})
	if TRAITS is Dictionary: TRAITS["swift"] = {"name": "Swift", "desc": "Hasted for the first 2 turns of every fight: strikes again for 50% at the end of each turn."}
	else: J.sk(TRAITS, "swift", {"name": "Swift", "desc": "Hasted for the first 2 turns of every fight: strikes again for 50% at the end of each turn."})
	AFFIX_TRAITS = ["necrotic", "crushing", "hexing", "swift"]
	if TRAITS is Dictionary: TRAITS["rimeborn"] = {"name": "Rimeborn", "desc": "Its hits chill the target 1 time in 3: 20% more damage taken for 2 turns."}
	else: J.sk(TRAITS, "rimeborn", {"name": "Rimeborn", "desc": "Its hits chill the target 1 time in 3: 20% more damage taken for 2 turns."})
	if TRAITS is Dictionary: TRAITS["unmarred"] = {"name": "Unmarred", "desc": "+15% max HP and attack."}
	else: J.sk(TRAITS, "unmarred", {"name": "Unmarred", "desc": "+15% max HP and attack."})
	if TRAITS is Dictionary: TRAITS["cinderborn"] = {"name": "Cinderborn", "desc": "Its hits burn the target 1 time in 3 for 2 turns. Immune to burns."}
	else: J.sk(TRAITS, "cinderborn", {"name": "Cinderborn", "desc": "Its hits burn the target 1 time in 3 for 2 turns. Immune to burns."})
	if TRAITS is Dictionary: TRAITS["undone"] = {"name": "Undone", "desc": "Keeps an echo of its kind's kit, at 60% strength."}
	else: J.sk(TRAITS, "undone", {"name": "Undone", "desc": "Keeps an echo of its kind's kit, at 60% strength."})
	if TRAITS is Dictionary: TRAITS["stitched"] = {"name": "Stitched", "desc": "Once per room, when downed it rises again at 25% HP. -10% max HP."}
	else: J.sk(TRAITS, "stitched", {"name": "Stitched", "desc": "Once per room, when downed it rises again at 25% HP. -10% max HP."})
	DEATH_TRAITS = ["rimeborn", "unmarred", "cinderborn", "stitched", "undone"]
	COMPOUNDS = J.data("game_skills_market", "COMPOUNDS")
	COMPOUND = {}
	for _it33 in J.iter(COMPOUNDS):
		var c_1 = (_it33[0] if _it33 is Array and _it33.size() > 0 else J.gi(_it33, 0.0))
		var a = (_it33[1] if _it33 is Array and _it33.size() > 1 else J.gi(_it33, 1.0))
		var b = (_it33[2] if _it33 is Array and _it33.size() > 2 else J.gi(_it33, 2.0))
		J.si(COMPOUND, c_1, [a, b])
		pass
	J.call_static("Object", "assign", [TRAITS, J.data("game_skills_market", "TRAITS+")])
	CMD_ELITE = 0.2
	CMD_BOSS = 0.4
	MARK_AT = [2.0, 4.0]
	BUTCHER_LOW = 0.4
	MARK_WARD_CAP = 0.6
	var _f34 = func(x_1 = null):
		return (("Takes " + J.s(mkPct(x_1))) + " of the single blows aimed at your back row; the foe card shows it")
	var _f35 = func(x_2 = null):
		return (("Foes that hit it take " + J.s(mkPct(x_2))) + " of the blow back")
	var _f36 = func(x_3 = null):
		return (("+" + J.s(mkPct(x_3))) + " crit chance")
	var _f37 = func(x_4 = null):
		return (("Also hits a second foe for " + J.s(mkPct(x_4))) + " of the hit")
	var _f38 = func(x_5 = null):
		return (("Its heals also ward the healed ally for " + J.s(mkPct(x_5))) + " of the amount")
	var _f39 = func(x_6 = null):
		return ((("Each heal removes " + J.s(x_6)) + " damage-over-time effects from the healed ally") if J.gt(x_6, 1.0) else "Each heal removes one damage-over-time effect from the healed ally")
	var _f40 = func(x_7 = null):
		return (((("+" + J.s(mkPct(x_7))) + " damage to foes below ") + J.s(mkPct(BUTCHER_LOW))) + " HP")
	var _f41 = func(x_8 = null):
		return ((("Its first " + J.s(x_8)) + " kills each room harvest a Soul each") if J.gt(x_8, 1.0) else "Its first kill each room harvests a Soul")
	var _f42 = func(x_9 = null):
		return (((("The conditions it leaves last " + J.s(x_9)) + " turn") + ("s" if J.gt(x_9, 1.0) else "")) + " longer")
	var _f43 = func(x_10 = null):
		return (("+" + J.s(mkPct(x_10))) + " damage to foes carrying any condition")
	MARK = {"bulwark": {"role": "vanguard", "name": "Bulwark", "v": 0.2, "desc": _f34}, "spiked": {"role": "vanguard", "name": "Spiked", "v": 0.1, "desc": _f35}, "marksman": {"role": "striker", "name": "Marksman", "v": 0.1, "desc": _f36}, "volley": {"role": "striker", "name": "Volley", "v": 0.2, "desc": _f37}, "warden": {"role": "mender", "name": "Warden", "v": 0.2, "desc": _f38}, "purifier": {"role": "mender", "name": "Purifier", "v": 1.0, "desc": _f39}, "butcher": {"role": "reaper", "name": "Butcher", "v": 0.15, "desc": _f40}, "harvester": {"role": "reaper", "name": "Harvester", "v": 1.0, "desc": _f41}, "augur": {"role": "hexer", "name": "Augur", "v": 1.0, "desc": _f42}, "malefic": {"role": "hexer", "name": "Malefic", "v": 0.3, "desc": _f43}}
	MARK_IDS = J.call_static("Object", "keys", [MARK])
	RAID_SQUAD = 2.0
	RAID_K = 0.6
	RAID_MIN = 0.05
	RAID_MAX = 0.95
	RAID_GOLD = 3.0
	RAID_XP = 0.5
	RAID_ITEM3 = 0.5
	RAID_LOSS = 0.3
	RAID_LOG = 6.0
	RIFT_LV = 40.0
	RIFT_ROOMS = 5.0
	RIFT_STEP = 0.55
	RIFT_DROP = 0.05
	RIFT_DROP_MAX = 2.5
	var _f44 = func():
		var _t45 = (J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 1.0) if (_t45 is Array or _t45 is Dictionary or (_t45 and _t45 == _t45)) else _t45)
	var _f46 = func():
		return J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")
	var _f47 = func():
		var _t48 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
		return ((J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")) > 0.0) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)
	var _f49 = func():
		var _f50 = func(m_2 = null):
			return (J.length_((m_2.get("traits") if m_2 is Dictionary else J.g(m_2, "traits"))) if J.t((m_2.get("traits") if m_2 is Dictionary else J.g(m_2, "traits"))) else (m_2.get("traits") if m_2 is Dictionary else J.g(m_2, "traits")))
		var _t51 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
		return (J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f50) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)
	var _f52 = func():
		return (J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp"), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f53 = func():
		return (J.ge(L_GameData.foeArmor(), 0.5) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _f54 = func():
		var _f55 = func(e = null):
			return (e.get("charging") if e is Dictionary else J.g(e, "charging"))
		var _t56 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
		return (J.mc_some(L_GameRuns.liveFoes(), _f55) if (_t56 is Array or _t56 is Dictionary or (_t56 and _t56 == _t56)) else _t56)
	var _f57 = func():
		return ((J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])) > 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f58 = func():
		return (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "market") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f59 = func():
		return J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat")
	var _f60 = func():
		var _t61 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
		return ((not J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "done"))) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event") if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61)) else (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event") if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61))
	var _f62 = func():
		var _f63 = func(a_1 = null):
			return (a_1.get("dots") if a_1 is Dictionary else J.g(a_1, "dots"))
		return (J.mc_some(L_GameRuns.allies(), _f63) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _f64 = func():
		var _f65 = func(it = null):
			return (it.get("ro") if it is Dictionary else J.g(it, "ro"))
		return (J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f65) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f66 = func():
		var _t67 = (J.eq(((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates"), "gates") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge(J.g(L_GameGateRules.dayMod(), "gi"), 0.0) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67)
	var _f68 = func():
		var _t69 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
		return ((J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")) > 1.0) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors") if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)) else (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors") if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69))
	var _f70 = func():
		var _f71 = func(m_3 = null):
			return J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0)
		return (J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f71) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _f72 = func():
		var _f73 = func(x_11 = null):
			var _t74 = J.ge(L_GameData.sk((x_11.get("id") if x_11 is Dictionary else J.g(x_11, "id"))), SK_MAX)
			return ((not J.t(L_GameFaithStory.skMod((x_11.get("id") if x_11 is Dictionary else J.g(x_11, "id"))))) if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74)
		return (J.mc_some(SKILLS, _f73) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f75 = func():
		var _f76 = func(e_1 = null):
			return (e_1.get("aff") if e_1 is Dictionary else J.g(e_1, "aff"))
		var _t77 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
		return (J.mc_some(L_GameRuns.liveFoes(), _f76) if (_t77 is Array or _t77 is Dictionary or (_t77 and _t77 == _t77)) else _t77)
	var _f78 = func():
		var _f79 = func(e_2 = null):
			return (e_2.get("phase2") if e_2 is Dictionary else J.g(e_2, "phase2"))
		var _t80 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
		return (J.mc_some(L_GameRuns.liveFoes(), _f79) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)
	var _f81 = func():
		var _t82 = ((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _f83 = func(b_1 = null):
			return (L_GamePhasesTown.bountyDone(b_1) if J.t((not J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed"))))) else (not J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed")))))
		var _t84 = (J.eq(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82)
		return (J.mc_some(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), _f83) if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else _t84)
	var _f85 = func():
		var _t86 = (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gear") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (L_GamePhasesTown.workOpen() if J.t(((J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) >= 6.0) if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else _t86)) else ((J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) >= 6.0) if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else _t86))
	var _f87 = func():
		return (L_GamePhasesTown.townOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f88 = func():
		return (L_GamePhasesTown.reserveOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f89 = func():
		var _t90 = (L_GamePhasesTown.townOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t91 = (L_GamePhasesTown.faithOpen() if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else _t90)
		return ((not J.t(L_GamePantheon.faithOf())) if (_t91 is Array or _t91 is Dictionary or (_t91 and _t91 == _t91)) else _t91)
	var _f92 = func():
		var _t93 = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePhasesTown.ULT_LV) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"))) if (_t93 is Array or _t93 is Dictionary or (_t93 and _t93 == _t93)) else _t93)
	var _f94 = func():
		return (L_GamePhasesTown.siegeWarned() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f95 = func():
		return (J.mc_some(raidPool(), J.fv(isCommander)) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f96 = func():
		return (riftOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f97 = func():
		var _f98 = func(_D__1 = null, i_3 = null):
			return J.gt(L_GameGateRules.heatMax(i_3), 0.0)
		var _t99 = ((not J.t(L_GamePlayer.T_("heat1"))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.mc_some(L_GameData.DUNGEONS, _f98) if (_t99 is Array or _t99 is Dictionary or (_t99 and _t99 == _t99)) else _t99)
	var _f100 = func():
		var _t101 = ((not not J.t(L_GamePantheon.faithOf())) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (L_GamePantheon.blessed(L_GamePantheon.faithOf()) if (_t101 is Array or _t101 is Dictionary or (_t101 and _t101 == _t101)) else _t101)
	var _f102 = func():
		return (J.ge((L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), 10.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f103 = func():
		var _f104 = func(_D__2 = null, i_4 = null):
			return J.ge(L_GameGateRules.heatMax(i_4), 3.0)
		return (J.mc_some(L_GameData.DUNGEONS, _f104) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f105 = func():
		return ((not not J.t(L_GameGateRules.omen())) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f106 = func():
		var _f107 = func(e_3 = null):
			return L_GameKits.kitOf(e_3)
		var _t108 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
		return (J.mc_some(L_GameRuns.liveFoes(), _f107) if (_t108 is Array or _t108 is Dictionary or (_t108 and _t108 == _t108)) else _t108)
	var _f109 = func():
		var _t110 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
		var _f111 = func(t = null):
			return J.lt(J.gi(L_GameData.placeRes(), t), 0.0)
		return (J.mc_some(L_GameData.DT_IDS, _f111) if J.t((J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 4.0) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110)) else (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 4.0) if (_t110 is Array or _t110 is Dictionary or (_t110 and _t110 == _t110)) else _t110))
	var _f112 = func():
		var _f113 = func(_D__3 = null, i_5 = null):
			return L_GameKits.sweepOk(i_5)
		var _t114 = (J.eq(((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates"), "gates") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.mc_some(L_GameData.DUNGEONS, _f113) if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114)
	var _f115 = func():
		return (L_GamePhasesTown.towerOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f116 = func():
		return ((J.length_(L_GameForge.hfHearts()) > 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f117 = func():
		return (J.mc_some(J.call_static("Object", "keys", [L_GameBrew.BREWS]), J.fv(L_GameBrew.brewCan)) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f118 = func():
		return (L_GameDread.ordersOn() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f119 = func():
		return (L_GameDread.dreadOn() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f120 = func():
		return ((J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])) > 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f121 = func():
		var _f122 = func(m_4 = null):
			return markPend(m_4)
		return (J.mc_some(raidPool(), _f122) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f123 = func():
		var _f124 = func(sl = null):
			return (L_GamePhasesTown.canAwaken(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
		return (J.mc_some(L_GameData.GEAR_SLOTS, _f124) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f125 = func():
		return (L_GameBrew.bmOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var _f126 = func():
		var _t127 = (J.gt(L_GameCollection.inscSlots(), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((not J.t(J.length_(L_GameCollection.inscList()))) if (_t127 is Array or _t127 is Dictionary or (_t127 and _t127 == _t127)) else _t127)
	var _f128 = func():
		var _t129 = (J.gt(L_GameCollection.cosCount(), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((not J.t((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")))) if (_t129 is Array or _t129 is Dictionary or (_t129 and _t129 == _t129)) else _t129)
	TIPS = [{"id": "stats", "t": "Spend your points", "m": "Strength: Strike. Constitution: HP. Intelligence: mana and skills. Will: army and raise odds. Press + by a stat.", "when": _f44}, {"id": "battle", "t": "How a fight works", "m": "Pick a target; your army strikes with you. 1 Strike: mana. 2 Soul Siphon: heal and a Soul. 3 Bone Ward: shield. Then foes hit back.", "when": _f46}, {"id": "raise", "t": "Raise the dead", "m": "Every kill leaves a body. Raising costs mana and can fail; your first never does. Will and level lift the odds.", "when": _f47}, {"id": "trait", "t": "Minion traits", "m": "Each minion has a trait. It evolves 5, 10, 18 and 28 levels after it rose (Greater, Elder, Ancient, Eternal): stronger each time, with another trait.", "when": _f49}, {"id": "skill", "t": "You have a skill point", "m": "Open the Skills page and learn Bone Spear. Active skills appear in battle on keys 4 and up. You get one point every level.", "when": _f52}, {"id": "armor", "t": "These foes wear armor", "m": "Armor blunts every hit you and your army land, so fights take longer. Bone Spear pierces half of it, and Corpse Explosion and Reap ignore it completely.", "when": _f53}, {"id": "boss", "t": "A boss is winding up", "m": "Moves marked Charging land next turn. Raise Bone Ward to soak the hit, or freeze the boss with Grave Chill to break its focus and cancel the move.", "when": _f54}, {"id": "trophy", "t": "Trophies", "m": (((("Fallen foes drop trophies. Sell them at the Market, forge " + J.s(FORGE_N)) + " from one gate into gear, or brew ") + J.s(BREW_N)) + " into a potion."), "when": _f57}, {"id": "market", "t": "The Bone Market", "m": "Buy potions (drunk in battle with Q and W) and Grave Salts, buy or forge gear, empower minions at the Bone Altar, and sell what you do not need.", "when": _f58}, {"id": "defeat", "t": "You fell", "m": "Come back stronger, or try an easier gate.", "when": _f59}, {"id": "event", "t": "Something between rooms", "m": "Sometimes a room leaves something behind: a blood shrine, a pedlar, a sealed coffer or a wounded straggler. Each offers a choice. Walking past is always safe.", "when": _f60}, {"id": "dots", "t": "Bleeding and burns", "m": "Enemy strikers' crits make you bleed, and Cinder Waves burn. These tick at the end of each turn and ignore your ward. A Healing Draught cures you; Dark Mending cures your whole side.", "when": _f62}, {"id": "rolls", "t": "Bonus lines", "m": "Gear can roll extra stat lines, shown in green under its base stats. Each line raises the sell price. Reforge (Gear page) re-rolls them for gold.", "when": _f64}, {"id": "curse", "t": "A cursed gate", "m": "Each day one gate you have cleared is cursed with a twist that makes it harder. In return it pays double gold and trophies, more XP and more gear.", "when": _f66}, {"id": "doors", "t": "Choose your way", "m": "Pick the next room: an ordinary fight, a bloodied arch with stronger foes and better loot, a quiet ossuary to rest, or a sealed vault.", "when": _f68}, {"id": "cmd", "t": "Give orders", "m": "Each kind of minion can take one order per room, for free: Taunt, Focus, Bone Shield or Execute. Open the banner on the fight bar.", "when": _f70}, {"id": "skmod", "t": "Choose an upgrade", "m": "One of your skills reached its last rank. Open the Skills page and choose one of its two upgrades.", "when": _f72}, {"id": "affix", "t": "Elite affixes", "m": "Elites carry affixes, shown on their card: Shielded, Splitting, Vampiric, Enraged or Warded. Hover one to read it. Raise a fallen elite and the minion keeps one as a trait.", "when": _f75}, {"id": "phase", "t": "A second phase", "m": "At half HP a boss turns dangerous: it moves sooner and adds Sundering Blow, or a twist of its own if it has a move set. Every move is announced a turn ahead. Taunt sends the blow at a vanguard, and a Focus crit or Grave Chill breaks a charging move.", "when": _f78}, {"id": "bounty", "t": "A bounty is done", "m": "You finished a contract on the bounty board in the side panel. Claim it in town before dawn.", "when": _f81}, {"id": "salvage", "t": "Salvage and enchant", "m": "Gear you will not wear can be salvaged into bone dust on the Gear page. Dust enchants gear (add or re-roll a bonus line) and builds the higher levels of town buildings.", "when": _f85}, {"id": "townopen", "t": "The town opens", "m": "The Necropolis has opened its Buildings page: build up the necropolis and fuse minions in the Flesh Pit. A bounty board in the side panel now holds up to three contracts, with a new one each dawn.", "when": _f87}, {"id": "reserve", "t": "The Reserve", "m": "Your army list now has a Reserve below it: places for minions you want to keep but not take along. Minions in the Reserve do not fight or grow. Moving one in or out is free, in town. When your army is full, a raised body can go straight to the Reserve.", "when": _f88}, {"id": "faith", "t": "The Pantheon", "m": "The Pantheon on the Necropolis now takes an oath to one of five Old Gods, or to none. Each god grows with the deeds it likes, gives a boon at every rank and asks a vow.", "when": _f89}, {"id": "ult", "t": "Your ultimate awaits", "m": "At level 20 you can choose an ultimate on the Skills page. Soul Siphon, elites and bosses give Souls; with five, press R in battle to unleash it.", "when": _f92}, {"id": "siege", "t": "A siege is coming", "m": "The living march on the necropolis tomorrow at dusk. When the day ends you defend it in three waves. Each building lends a perk (the Necropolis), and a raid ordered for tonight marches before they come. Hold, and the town pays; fall, and a building burns until you repair it.", "when": _f94}, {"id": "raid", "t": "A Commander", "m": "One of your minions can lead. Open the War table under the Gates page to order it and a squad against a gate you have cleared. They fight beside you until nightfall, march when the day ends and come back at dawn.", "when": _f95}, {"id": "rift", "t": "The Rift", "m": "The Rift is open, under the Gates page. Every depth is harder than the last, and there is no bottom.", "when": _f96}, {"id": "heat", "t": "Harder gates", "m": "You have cleared a gate, so its card now offers Hard difficulty: stronger foes for more XP, gold and gear. Clear each level to open the next. On a cursed day the two stack.", "when": _f97}, {"id": "bless", "t": "Full devotion", "m": "Your god has granted its fifth rank and its last boon. The Pantheon on the Necropolis shows what it does.", "when": _f100}, {"id": "records", "t": "Records", "m": "The Ledger keeps your best: deepest floor, biggest hit, most kills, and the fastest clear of each gate. Beat one and you will hear about it.", "when": _f102}, {"id": "nightmare", "t": "Nightmare", "m": "A gate now offers Nightmare: foes three times as strong, rewards to match, and a title of its own for the clear.", "when": _f103}, {"id": "omen", "t": "An omen", "m": "Some days carry an omen that touches every gate and the Tower. Today's is shown above the gates.", "when": _f105}, {"id": "kits", "t": "Every foe has a trick", "m": "Foes carry kits: a rule of their own, such as shielding an ally or bursting when they die. A \"Kit ?\" chip means you have not studied that kind yet; study it and the chip names the kit. Hover it to read the rule.", "when": _f106}, {"id": "types", "t": "Weak and resistant", "m": "Above the foes you can see what this place is weak to and what it resists. Each hit has a type: Strike and most minions are physical, Soul Siphon and Reap shadow, Grave Chill frost, Corpse Explosion and poison rot. The right type hits harder.", "when": _f109}, {"id": "sweep", "t": "Sweep an outgrown gate", "m": "A gate far below you can now be swept from its card: one watch wins the whole run at once, with 80% kill XP and the usual spoils, but nothing to raise.", "when": _f112}, {"id": "tower", "t": "The Hell Tower is open", "m": "A separate 100-floor climb, one fight per floor, with a unique item on every tenth floor. Floors you clear become checkpoints.", "when": _f115}, {"id": "heart", "t": "A heart to forge", "m": "You carry a boss heart. At the Forge on the Market tab it becomes a heartforged piece of that boss's set, in the slot you pick, with the bonus lines you choose at the top of their range.", "when": _f116}, {"id": "brews", "t": "Brewing", "m": "Trophy parts of a role (the part word in a trophy's name) brew drinks, oils and charms at the Market. Arm one oil or charm on the Gates page before a run.", "when": _f117}, {"id": "orders", "t": "Daily orders", "m": "A building stands, so the daily quest gives way to orders: three are posted each dawn in the side panel. Take one and it pays once; only a Hunt pays a stat point.", "when": _f118}, {"id": "dread", "t": "The town's dread", "m": "The living now fear the necropolis. Raising in the gates, raids on near gates and new buildings raise dread; sieges won, commissions and a tithe calm it. Its band (the Necropolis) sets market prices and how often and how hard sieges come.", "when": _f119}, {"id": "nemesis", "t": "A nemesis", "m": "A foe that downed one of your grown minions lived on and took a name. It waits in its gate behind a sigil-marked door and grows with every minion it downs. Kill it to avenge them: it pays well, and its body rises.", "when": _f120}, {"id": "mark", "t": "Choose a mark", "m": "A minion has grown enough to take a mark. Open the Army page and pick one on its card: a lasting edge of its own.", "when": _f121}, {"id": "awaken", "t": "Awaken a unique", "m": "A unique you wear can be awakened on the Gear page: gold, bone dust and its boss's heart make its power stronger.", "when": _f123}, {"id": "bmarket", "t": "The black market", "m": "Every seventh day a stall in the Market trades without gold: hearts, bone dust, a set piece or a Soul, each trade once a week.", "when": _f125}, {"id": "insc", "t": "Inscriptions", "m": "With 40 titles you can inscribe one beside the title you wear, on the Collection page. It gives its family's perk; more slots open at 80 and 120 titles.", "when": _f126}, {"id": "cosmetic", "t": "A new look", "m": "You have earned a look for your banner, frame or stage. Wear it from the Collection page; looks change nothing but how the game appears.", "when": _f128}]
	TIP_META = J.data("game_skills_market", "TIP_META")
	TIP_SYS_DAY = 1.0

static func skReq(s = null, rank = null):
	return J.add((s.get("lv") if s is Dictionary else J.g(s, "lv")), ((J.n(rank) - 1.0) * J.n(SK_STEP)))

static func activeSkills():
	var _f1 = func(s = null):
		return (J.gt(L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id"))), 0.0) if J.t(J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), "active")) else J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), "active"))
	return J.mc_filter(SKILLS, _f1)

static func reapLow():
	return (L_GameFaithStory.MOON_LOW if J.t(L_GameFaithStory.hasMod("reap", "a")) else 0.35)

static func freeCorpse():
	var _f1 = func(c = null):
		return (not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))))
	return (J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f1) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))

static func skCd(id = null):
	var _t1 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	return ((J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd"), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else 0.0)

static func canUse(id = null):
	var s = J.gi(SKILL, id)
	if ((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) or not (s is Array or s is Dictionary or (s and s == s))) or (not J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), "active"))) or not J.t(L_GameData.sk(id))):
		return false
	if J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 0.0):
		return false
	if (J.gt(skCd(id), 0.0) or J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), L_GameFaithStory.skCost(s))):
		return false
	if ((id is String and id == "blast") and not J.t(freeCorpse())):
		return false
	var _f1 = func(m = null):
		return (J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
	var _f2 = func(a = null):
		return (a.get("dots") if a is Dictionary else J.g(a, "dots"))
	var _f3 = func(m_1 = null):
		return J.le((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0)
	if ((((id is String and id == "mend") and not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)) and not J.mc_some(L_GameRuns.allies(), _f2)) and not (J.t(L_GameFaithStory.hasMod("mend", "a")) and J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3))):
		return false
	return true

static func useSkill(id = null, t = null):
	if not J.t(canUse(id)):
		return false
	var s = J.gi(SKILL, id)
	var rk = L_GameData.sk(id)
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var mg = L_GameAbbey.marginReady()
	var fl = L_GameRift.rbFirst(r)
	var _o1 = P_
	var _t2 = (J.n((_o1.get("mana") if _o1 is Dictionary else J.g(_o1, "mana"))) - J.n((0.0 if (fl is Array or fl is Dictionary or (fl and fl == fl)) else L_GameFaithStory.skCost(s))))
	if _o1 is Dictionary: _o1["mana"] = _t2
	else: J.sk(_o1, "mana", _t2)
	if r is Dictionary: r["soS"] = 1.0
	else: J.sk(r, "soS", 1.0)
	L_GameAbbey.marginSkill(r, t, mg)
	L_GameForge.hfSkill()
	L_GameMakes.cast()
	if r is Dictionary: r["naveU"] = 1.0
	else: J.sk(r, "naveU", 1.0)
	if r is Dictionary: r["lastSk"] = id
	else: J.sk(r, "lastSk", id)
	L_GameRift.sigMirror(r)
	if r is Dictionary: r["cd"] = ((r.get("cd") if r is Dictionary else J.g(r, "cd")) if J.t((r.get("cd") if r is Dictionary else J.g(r, "cd"))) else {})
	else: J.sk(r, "cd", ((r.get("cd") if r is Dictionary else J.g(r, "cd")) if J.t((r.get("cd") if r is Dictionary else J.g(r, "cd"))) else {}))
	J.si((r.get("cd") if r is Dictionary else J.g(r, "cd")), id, L_GameMakes.cooldown((0.0 if J.gt(fl, 1.0) else L_GameResearch.rsCd((J.n(J.add((s.get("cd") if s is Dictionary else J.g(s, "cd")), 1.0)) - J.n((L_GamePantheon.faithBlastCd() if (id is String and id == "blast") else 0.0))))), 0.0 if J.t(fl) else L_GameFaithStory.skCost(s)))
	L_GamePlayer.tally(("sk_" + J.s(id)))
	L_GamePhyl.corrSkill(id)
	if (id is String and id == "blast"):
		L_GamePhyl.formBlast()
		pass
	if (id is String and id == "spear"):
		var fb = L_GameGateRules.frozenChilled(t)
		var d = J.fcall(L_GameRuns.hit, [((((J.n(J.add(L_GamePlayer.pAtk(), L_GamePlayer.pSiph())) * (0.7 + (0.15 * J.n(rk)))) * J.n(L_GameData.pierceMul((1.0 if J.t(L_GameFaithStory.hasMod("spear", "a")) else 0.5)))) * J.n(L_GamePlayer.skMul())) * J.n((L_GameGateRules.FROSTBREAK if (fb is Array or fb is Dictionary or (fb and fb == fb)) else 1.0)))])
		L_GameRuns.hurtFoe(t, d, "phys")
		J.fcall(L_GameRuns.log_, [(((("Bone Spear impales " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d)) + ".")])
		L_Fx.fxe("spear", t)
		L_GameMakes.speared(t, rk)
		if ((fb is Array or fb is Dictionary or (fb and fb == fb)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
			L_GameGateRules.frostbreak(t)
			pass
		if (J.t(L_GameBuilds.hasRune("spear", "a")) and not J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
			if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round(J.div(J.n(L_GameFaithStory.skCost(s)), 2.0)))])
			else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round(J.div(J.n(L_GameFaithStory.skCost(s)), 2.0)))]))
			J.fcall(L_GameRuns.log_, [(("Marrow: the kill gives back " + J.s(J.m_round(J.div(J.n(L_GameFaithStory.skCost(s)), 2.0)))) + " mana."), "ok"])
			pass
		if (J.t(L_GameBuilds.hasRune("spear", "b")) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
			L_GameGateRules.addSt(t, "sundered", 2.0)
			pass
		if J.t(L_GameFaithStory.hasMod("spear", "b")):
			var _f3 = func(x = null):
				return (not J.eq(x, t))
			var o = J.mc_filter(L_GameRuns.liveFoes(), _f3)
			if J.t((float(o.size()) if o is Array else J.length_(o))):
				var o2 = L_GameData.pick(o)
				var d2 = J.m_round((J.n(d) * 0.5))
				L_GameRuns.hurtFoe(o2, d2, "phys")
				J.fcall(L_GameRuns.log_, [(((("A splinter tears into " + J.s((o2.get("name") if o2 is Dictionary else J.g(o2, "name")))) + " for ") + J.s(d2)) + ".")])
				pass
			pass
		pass
	else:
		if (id is String and id == "blast"):
			var c = freeCorpse()
			if c is Dictionary: c["tried"] = true
			else: J.sk(c, "tried", true)
			if c is Dictionary: c["result"] = "exploded"
			else: J.sk(c, "result", "exploded")
			var base = ((((((J.n(L_GamePlayer.pSiph()) * (0.6 + (0.2 * J.n(rk)))) * J.n(L_GameData.pierceMul(1.0))) * (1.3 if J.t(L_GameFaithStory.hasMod("blast", "a")) else 1.0)) * J.n(L_GamePlayer.skMul())) * J.n(L_GameGateRules.shadowK())) * J.n(L_GameSpirit.soCE())) + L_GameMakes.burst(rk)
			var tot = 0.0
			var _f4 = func(o_1 = null):
				return (J.g(J.g((o_1.get("dots") if o_1 is Dictionary else J.g(o_1, "dots")), "blight"), "d") if (J.t((o_1.get("dots") if o_1 is Dictionary else J.g(o_1, "dots"))) and J.t(J.g((o_1.get("dots") if o_1 is Dictionary else J.g(o_1, "dots")), "blight"))) else 0.0)
			var rot = J.m_max_v(J.concat_all([[((c.get("bl") if c is Dictionary else J.g(c, "bl")) if J.t((c.get("bl") if c is Dictionary else J.g(c, "bl"))) else 0.0)], J.to_array(J.mc_map(L_GameRuns.liveFoes(), _f4))]))
			var spread = []
			for o_2 in J.iter(L_GameRuns.liveFoes()):
				var d_1 = J.fcall(L_GameRuns.hit, [base])
				L_GameRuns.hurtFoe(o_2, d_1, "rot")
				L_Fx.fxe("burst", o_2)
				tot = J.add(tot, d_1)
				if (J.t(L_GameBuilds.hasRune("blast", "b")) and J.gt((o_2.get("hp") if o_2 is Dictionary else J.g(o_2, "hp")), 0.0)):
					L_GameGateRules.addDot(o_2, "bleed", (J.n(L_GamePlayer.pSiph()) * 0.15), 2.0)
					pass
				if (((rot is Array or rot is Dictionary or (rot and rot == rot)) and J.gt((o_2.get("hp") if o_2 is Dictionary else J.g(o_2, "hp")), 0.0)) and not (J.t((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots"))) and J.t(J.g((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")), "blight")))):
					L_GameGateRules.addDot(o_2, "blight", rot, 2.0)
					if (J.t((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots"))) and J.t(J.g((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")), "blight"))):
						J.mc_push(spread, o_2)
						pass
					pass
				if J.t(L_GameFaithStory.hasMod("blast", "a")):
					L_GameGateRules.addSt(o_2, "sundered", 2.0)
					pass
				if J.t(L_GameFaithStory.hasMod("blast", "b")):
					L_GameGateRules.addDot(o_2, "poison", (J.n(L_GamePlayer.pSiph()) * 0.15), 3.0)
					L_GameGateRules.addDot(o_2, "blight", (J.n(L_GamePlayer.pSiph()) * 0.1), 3.0)
					pass
				pass
			J.fcall(L_GameRuns.log_, [(((("The body of " + J.s((c.get("name") if c is Dictionary else J.g(c, "name")))) + " bursts apart, dealing ") + J.s(tot)) + " damage across the room.")])
			if J.t(L_GameBuilds.hasRune("blast", "a")):
				var c2 = freeCorpse()
				if (c2 is Array or c2 is Dictionary or (c2 and c2 == c2)):
					if c2 is Dictionary: c2["tried"] = true
					else: J.sk(c2, "tried", true)
					if c2 is Dictionary: c2["result"] = "exploded"
					else: J.sk(c2, "result", "exploded")
					var t2 = 0.0
					for o_3 in J.iter(L_GameRuns.liveFoes()):
						var d_2 = J.fcall(L_GameRuns.hit, [(J.n(base) * J.n(L_GameData.RUNE_CHAIN))])
						L_GameRuns.hurtFoe(o_3, d_2, "rot")
						t2 = J.add(t2, d_2)
						pass
					J.fcall(L_GameRuns.log_, [(("Chain: a second body bursts for " + J.s(t2)) + " in all."), "ok"])
					pass
				pass
			L_GamePantheon.deed("ulm", 2.0)
			if J.t((float(spread.size()) if spread is Array else J.length_(spread))):
				L_GameGateRules.combo("rot", spread, (((("Spreading Rot: the blight spreads to " + J.s((float(spread.size()) if spread is Array else J.length_(spread)))) + " foe") + ("s" if ((float(spread.size()) if spread is Array else J.length_(spread)) > 1.0) else "")) + "."))
				pass
			pass
		else:
			if (id is String and id == "mend"):
				var tot_1 = 0.0
				var _f5 = func(a = null):
					return (a.get("dots") if a is Dictionary else J.g(a, "dots"))
				var cured = J.mc_some(L_GameRuns.allies(), _f5)
				var up = null
				if J.t(L_GameFaithStory.hasMod("mend", "a")):
					var _f6 = func(m = null):
						return J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
					var _f7 = func(a_1 = null, b = null):
						return (J.n(L_GamePhasesTown.mPower(b)) - J.n(L_GamePhasesTown.mPower(a_1)))
					var _t8 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f6), _f7), 0.0)
					up = (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else null)
					if (up is Array or up is Dictionary or (up and up == up)):
						if up is Dictionary: up["hp"] = J.m_max_v([1.0, J.m_round((J.n((up.get("maxHp") if up is Dictionary else J.g(up, "maxHp"))) * J.n(L_GameFaithStory.MEND_REVIVE)))])
						else: J.sk(up, "hp", J.m_max_v([1.0, J.m_round((J.n((up.get("maxHp") if up is Dictionary else J.g(up, "maxHp"))) * J.n(L_GameFaithStory.MEND_REVIVE)))]))
						L_GameRuns.mark(up, 0.0, (up.get("hp") if up is Dictionary else J.g(up, "hp")))
						J.fcall(L_GameRuns.log_, [(((("Deep Mending pulls " + J.s((up.get("nick") if up is Dictionary else J.g(up, "nick")))) + " back up at ") + J.s((up.get("hp") if up is Dictionary else J.g(up, "hp")))) + " HP."), "ok"])
						pass
					pass
				for m_1 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
					if (J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0) and (not J.eq(m_1, up))):
						var hv = J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * (0.15 + (0.08 * J.n(rk)))))
						var over = (J.n(hv) - (J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) - J.n((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")))))
						tot_1 = J.add(tot_1, L_GameRuns.healAlly(m_1, hv))
						if (J.gt(over, 0.0) and J.t(L_GameBuilds.hasRune("mend", "b"))):
							if m_1 is Dictionary: m_1["mw"] = J.m_min_v([J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GameData.RUNE_OVER))), J.add(((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw")) if J.t((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw"))) else 0.0), over)])
							else: J.sk(m_1, "mw", J.m_min_v([J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(L_GameData.RUNE_OVER))), J.add(((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw")) if J.t((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw"))) else 0.0), over)]))
							pass
						pass
					pass
				if J.t(L_GameFaithStory.hasMod("mend", "b")):
					tot_1 = J.add(tot_1, L_GameRuns.healAlly(P_, J.m_round((J.n(L_GamePlayer.pMax()) * 0.15))))
					pass
				if (cured is Array or cured is Dictionary or (cured and cured == cured)):
					L_GamePlayer.tally("cures")
					pass
				J.mc_forEach(L_GameRuns.allies(), J.fv(L_GameGateRules.clearDots))
				if J.t(L_GameBuilds.hasRune("mend", "a")):
					var _f9 = func(a_2 = null):
						J.del(a_2, "st")
					J.mc_forEach(L_GameRuns.allies(), _f9)
					pass
				L_Fx.fxe("mend", P_)
				if (J.t(L_GameProgression.pactOn("bitter")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
					var fs = L_GameRuns.liveFoes()
					var _f10 = func(o_4 = null):
						var h = J.m_min_v([(J.n((o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp"))) - J.n((o_4.get("hp") if o_4 is Dictionary else J.g(o_4, "hp")))), J.m_round(((J.n((o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp"))) * J.n(L_GameProgression.PACT_MEND)) * J.n(L_GameGateRules.blightK(o_4))))])
						if J.gt(h, 0.0):
							var _o11 = o_4
							var _t12 = J.add((_o11.get("hp") if _o11 is Dictionary else J.g(_o11, "hp")), h)
							if _o11 is Dictionary: _o11["hp"] = _t12
							else: J.sk(_o11, "hp", _t12)
							L_GameRuns.mark(o_4, 0.0, h)
							pass
					J.mc_forEach(fs, _f10)
					if J.t((float(fs.size()) if fs is Array else J.length_(fs))):
						J.fcall(L_GameRuns.log_, ["Bitter Blood: the foes drink from your mending too.", "bad"])
						pass
					pass
				J.fcall(L_GameRuns.log_, [(((("Dark Mending knits your army back together for " + J.s(tot_1)) + " HP") + (" and cures every wound and burn" if (cured is Array or cured is Dictionary or (cured and cured == cured)) else "")) + "."), "ok"])
				pass
			else:
				if (id is String and id == "curse"):
					var turns = J.add((5.0 if J.t(L_GameFaithStory.hasMod("curse", "a")) else 3.0), L_GameSpirit.soCurse())
					var bonus = (0.15 + (0.1 * J.n(rk)))
					if J.t(L_GameFaithStory.hasMod("curse", "b")):
						for o_5 in J.iter(L_GameRuns.liveFoes()):
							if o_5 is Dictionary: o_5["curse"] = {"mul": (1.0 + (J.n(bonus) * 0.8)), "t": turns}
							else: J.sk(o_5, "curse", {"mul": (1.0 + (J.n(bonus) * 0.8)), "t": turns})
							L_GameRuns.mark(o_5, 0.0, 0.0)
							pass
						J.fcall(L_GameRuns.log_, [(("Every foe is cursed and takes " + J.s(J.m_round((J.n(bonus) * 80.0)))) + "% more damage.")])
						pass
					else:
						if t is Dictionary: t["curse"] = {"mul": J.add(1.0, bonus), "t": turns}
						else: J.sk(t, "curse", {"mul": J.add(1.0, bonus), "t": turns})
						L_GameRuns.mark(t, 0.0, 0.0)
						J.fcall(L_GameRuns.log_, [(((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " is cursed and takes ") + J.s(J.m_round((J.n(bonus) * 100.0)))) + "% more damage.")])
						if J.t(L_GameBuilds.hasRune("curse", "a")):
							var _f13 = func(o_6 = null):
								return (not J.t((o_6.get("curse") if o_6 is Dictionary else J.g(o_6, "curse"))))
							var n = J.mc_find(L_GameBuilds.foeNbrs(t), _f13)
							if (n is Array or n is Dictionary or (n and n == n)):
								if n is Dictionary: n["curse"] = {"mul": (1.0 + (J.n(bonus) * J.n(L_GameData.RUNE_SPREAD))), "t": turns}
								else: J.sk(n, "curse", {"mul": (1.0 + (J.n(bonus) * J.n(L_GameData.RUNE_SPREAD))), "t": turns})
								L_GameRuns.mark(n, 0.0, 0.0)
								J.fcall(L_GameRuns.log_, [(("Spread: " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " is cursed too.")])
								pass
							pass
						pass
					if J.t(L_GameBuilds.hasRune("curse", "b")):
						if t is Dictionary: t["resD"] = L_GameData.RUNE_DEEP
						else: J.sk(t, "resD", L_GameData.RUNE_DEEP)
						J.fcall(L_GameRuns.log_, [(("Deep Curse: " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + "'s resistances crumble.")])
						pass
					if J.ge(rk, 3.0):
						for o_7 in J.iter((L_GameRuns.liveFoes() if J.t(L_GameFaithStory.hasMod("curse", "b")) else [t])):
							L_GameGateRules.addSt(o_7, "hexed", 2.0)
							pass
						pass
					pass
				else:
					if (id is String and id == "chill"):
						var d_3 = J.fcall(L_GameRuns.hit, [((((J.n(L_GamePlayer.pSiph()) * 0.5) * J.n(L_GameData.dmgMul())) * J.n(L_GamePlayer.skMul())) * J.n(L_GameGateRules.shadowK()))])
						L_GameRuns.hurtFoe(t, d_3, "frost")
						L_Fx.fxe("ward", t)
						var held = ((not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))) if J.t((not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))))) else ((J.m_random() * 100.0) < ((40.0 + (10.0 * J.n(rk))) + (20.0 if J.t(L_GameFaithStory.hasMod("chill", "a")) else 0.0))))
						if (J.ge(rk, 2.0) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
							L_GameGateRules.addSt(t, "chilled", 2.0)
							pass
						for o_c in J.iter(L_GameBuilds.foeNbrs(t)): L_GameGateRules.addSt(o_c, "chilled", 2.0)
						if J.t(L_GameBuilds.hasRune("chill", "a")):
							for o_8 in J.iter(L_GameRuns.liveFoes()):
								if (not J.eq(o_8, t)):
									L_GameRuns.hurtFoe(o_8, J.m_round((J.n(d_3) * J.n(L_GameData.RUNE_AVAL))), "frost")
									pass
								pass
							pass
						if ((held is Array or held is Dictionary or (held and held == held)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
							if t is Dictionary: t["stun"] = J.add(J.add((2.0 if J.ge(rk, 3.0) else 1.0), L_GamePantheon.faithFrozen(t)), (1.0 if (J.t(L_GameBuilds.hasRune("chill", "b")) and not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))) else 0.0))
							else: J.sk(t, "stun", J.add(J.add((2.0 if J.ge(rk, 3.0) else 1.0), L_GamePantheon.faithFrozen(t)), (1.0 if (J.t(L_GameBuilds.hasRune("chill", "b")) and not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))) else 0.0)))
							L_GamePlayer.tally("frozen")
							J.fcall(L_GameRuns.log_, [(((("Grave Chill hits " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d_3)) + " and freezes it solid.")])
							pass
						else:
							J.fcall(L_GameRuns.log_, [(((("Grave Chill hits " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d_3)) + ", but it shakes off the frost.")])
							pass
						pass
					else:
						if (id is String and id == "frenzy"):
							if r is Dictionary: r["frenzy"] = J.add(((5.0 if J.t(L_GameFaithStory.hasMod("frenzy", "a")) else 3.0) + (1.0 if J.t(L_GameBuilds.hasRune("frenzy", "b")) else 0.0)), L_GameSpirit.soFrenzy())
							else: J.sk(r, "frenzy", J.add(((5.0 if J.t(L_GameFaithStory.hasMod("frenzy", "a")) else 3.0) + (1.0 if J.t(L_GameBuilds.hasRune("frenzy", "b")) else 0.0)), L_GameSpirit.soFrenzy()))
							if J.t(L_GameBuilds.hasRune("frenzy", "b")):
								if P_ is Dictionary: P_["hp"] = J.m_max_v([1.0, (J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - J.m_round((J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) * 0.1)))])
								else: J.sk(P_, "hp", J.m_max_v([1.0, (J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - J.m_round((J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) * 0.1)))]))
								pass
							if r is Dictionary: r["frenzyMul"] = (1.0 + (0.2 + (0.15 * J.n(rk))))
							else: J.sk(r, "frenzyMul", (1.0 + (0.2 + (0.15 * J.n(rk)))))
							if J.t(L_GameFaithStory.hasMod("frenzy", "b")):
								for m_2 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
									if J.gt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 0.0):
										L_GameRuns.healAlly(m_2, J.m_round((J.n((m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))) * 0.15)))
										pass
									pass
								pass
							if J.ge(rk, 3.0):
								for m_3 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
									if J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0):
										L_GameGateRules.addSt(m_3, "hasted", 2.0)
										pass
									pass
								pass
							J.fcall(L_GameRuns.log_, [(("Unholy Frenzy: your army surges with " + J.s(J.m_round(((J.n((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) - 1.0) * 100.0)))) + "% more damage."), "ok"])
							pass
						else:
							if (id is String and id == "reap"):
								var low = J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * J.n(reapLow())))
								var d_4 = J.fcall(L_GameRuns.hit, [((((J.n(L_GamePlayer.pSiph()) * (1.2 + (0.3 * J.n(rk)))) * J.n(L_GameData.pierceMul(1.0))) * J.n(L_GamePlayer.skMul())) * J.n(L_GameGateRules.shadowK()))])
								if (low is Array or low is Dictionary or (low and low == low)):
									d_4 = (J.n(d_4) * 2.0)
									pass
								else:
									if J.t(L_GameFaithStory.hasMod("reap", "a")):
										d_4 = J.m_round((J.n(d_4) * J.n(L_GameFaithStory.MOON_HIGH)))
										pass
								var fb_1 = L_GameGateRules.frozenChilled(t)
								if (fb_1 is Array or fb_1 is Dictionary or (fb_1 and fb_1 == fb_1)):
									d_4 = J.m_round((J.n(d_4) * J.n(L_GameGateRules.FROSTBREAK)))
									pass
								L_GameRuns.KILL = "reap"
								L_GameRuns.hurtFoe(t, d_4, "shad")
								L_GameRuns.KILL = null
								L_Fx.fxe("strike", t, {"crit": 1.0})
								if J.t(L_GameFaithStory.hasMod("reap", "b")):
									L_GameRuns.healAlly(P_, J.m_round((J.n(d_4) * J.n(L_GameFaithStory.SOUL_REAP_HEAL))))
									if J.le((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0):
										if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameFaithStory.SOUL_REAP_MANA)])
										else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameFaithStory.SOUL_REAP_MANA)]))
										pass
									pass
								J.fcall(L_GameRuns.log_, [((((("You reap " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d_4)) + (" (harvest)" if (low is Array or low is Dictionary or (low and low == low)) else "")) + ".")])
								if ((fb_1 is Array or fb_1 is Dictionary or (fb_1 and fb_1 == fb_1)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
									L_GameGateRules.frostbreak(t)
									pass
								if not J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0):
									if (J.t(L_GameBuilds.hasRune("reap", "a")) and not J.t((r.get("reapRs") if r is Dictionary else J.g(r, "reapRs")))):
										if r is Dictionary: r["reapRs"] = 1.0
										else: J.sk(r, "reapRs", 1.0)
										J.sk((r.get("cd") if r is Dictionary else J.g(r, "cd")), "reap", 0.0)
										J.fcall(L_GameRuns.log_, ["Second Harvest: Reap is ready again.", "ok"])
										pass
									if (J.t(L_GameBuilds.hasRune("reap", "b")) and J.t(L_GamePhasesTown.gainSoul())):
										J.fcall(L_GameRuns.log_, [(((("Soul Harvest: a Soul (" + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + "/") + J.s(L_GameAsc.ultCost())) + ")."), "ok"])
										pass
									pass
								pass
							else:
								if (id is String and id == "lance"):
									L_GameBuilds.useLance(t, rk)
									pass
	L_GameAbbey.MARGIN = null
	return true

static func skillTick():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t((r.get("cd") if r is Dictionary else J.g(r, "cd"))):
		for k in J.keys((r.get("cd") if r is Dictionary else J.g(r, "cd"))):
			if J.gt(J.gi((r.get("cd") if r is Dictionary else J.g(r, "cd")), k), 0.0):
				var _o1 = (r.get("cd") if r is Dictionary else J.g(r, "cd"))
				var _k2 = k
				var _t3 = J.n(J.gi(_o1, _k2))
				J.si(_o1, _k2, _t3 + -1.0)
				pass
			pass
		pass
	if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0):
		var _o4 = r
		var _t5 = J.n((_o4.get("frenzy") if _o4 is Dictionary else J.g(_o4, "frenzy")))
		if _o4 is Dictionary: _o4["frenzy"] = _t5 + -1.0
		else: J.sk(_o4, "frenzy", _t5 + -1.0)
		pass
	if r is Dictionary: r["tt"] = J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), 1.0)
	else: J.sk(r, "tt", J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), 1.0))
	if J.gt((r.get("silence") if r is Dictionary else J.g(r, "silence")), 0.0):
		var _o6 = r
		var _t7 = J.n((_o6.get("silence") if _o6 is Dictionary else J.g(_o6, "silence")))
		if _o6 is Dictionary: _o6["silence"] = _t7 + -1.0
		else: J.sk(_o6, "silence", _t7 + -1.0)
		pass
	if J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0):
		var _o8 = r
		var _t9 = J.n((_o8.get("taunt") if _o8 is Dictionary else J.g(_o8, "taunt")))
		if _o8 is Dictionary: _o8["taunt"] = _t9 + -1.0
		else: J.sk(_o8, "taunt", _t9 + -1.0)
		pass
	for e in J.iter((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))):
		var _c12 = J.t((e.get("curse") if e is Dictionary else J.g(e, "curse")))
		if _c12:
			var _o13 = (e.get("curse") if e is Dictionary else J.g(e, "curse"))
			var _t14 = J.n((_o13.get("t") if _o13 is Dictionary else J.g(_o13, "t")))
			if _o13 is Dictionary: _o13["t"] = _t14 + -1.0
			else: J.sk(_o13, "t", _t14 + -1.0)
			_c12 = ((_t14 + -1.0) <= 0.0)
		if _c12:
			J.del(e, "curse")
			pass
		pass
	L_GameGateRules.tickSt()
	L_GameProgression.progTick()

static func learnSkill(id = null):
	var s = J.gi(SKILL, id)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if ((not (s is Array or s is Dictionary or (s and s == s)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.le((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0)):
		return null
	var rk = L_GameData.sk(id)
	if (J.ge(rk, SK_MAX) or J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), skReq(s, J.add(rk, 1.0)))):
		return null
	var _f1 = func():
		J.si((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), id, J.add(rk, 1.0))
		var _o2 = P_
		var _t3 = J.n((_o2.get("sp") if _o2 is Dictionary else J.g(_o2, "sp")))
		if _o2 is Dictionary: _o2["sp"] = _t3 + -1.0
		else: J.sk(_o2, "sp", _t3 + -1.0)
	L_GameRuns.vitals(_f1)

static func resetSkills():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
	var _f1 = func(a = null, b = null):
		return J.add(a, b)
	var spent = J.mc_reduce(J.call_static("Object", "values", [(P_.get("skills") if P_ is Dictionary else J.g(P_, "skills"))]), _f1, 0.0)
	if not (spent is Array or spent is Dictionary or (spent and spent == spent)):
		return null
	var _f2 = func():
		if P_ is Dictionary: P_["skills"] = {}
		else: J.sk(P_, "skills", {})
		if P_ is Dictionary: P_["skMod"] = {}
		else: J.sk(P_, "skMod", {})
		var _o3 = P_
		var _t4 = J.add((_o3.get("sp") if _o3 is Dictionary else J.g(_o3, "sp")), spent)
		if _o3 is Dictionary: _o3["sp"] = _t4
		else: J.sk(_o3, "sp", _t4)
	L_GameRuns.vitals(_f2)
	if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
	else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()])
	else: J.sk(P_, "mana", J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()]))
	L_GamePlayer.notify((((("Your skills are forgotten. " + J.s(spent)) + " skill point") + ("s" if J.gt(spent, 1.0) else "")) + " returned."))

static func trophyKey(e = null):
	return (("b:" + J.s((e.get("base") if e is Dictionary else J.g(e, "base")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (("t:" if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else "") + J.s((e.get("base") if e is Dictionary else J.g(e, "base")))))

static func killLoot(e = null, r = null):
	L_GameForge.hfKill(e)
	L_GameTown2.townKill(e)
	if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))):
		L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("secret") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "secret")), "a secret master")
		pass
	var cursed = (L_GameGateRules.MOD_GOLD if J.t(L_GameGateRules.runMod()) else 1.0)
	var coin = J.m_max_v([1.0, J.m_round(((((((((((((((1.0 + (J.n(L_GameForge.softLv((e.get("lvl") if e is Dictionary else J.g(e, "lvl")))) * 0.5)) * (1.0 + (J.n((e.get("rankI") if e is Dictionary else J.g(e, "rankI"))) * 0.5))) * (5.0 if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else 1.0)) * J.n((L_GameData.SB_REWARD if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else 1.0))) * ((J.n(L_GameRivalTrials.RIVAL_GOLD) * J.n(L_GameAfter.erGold())) if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))) else 1.0)) * (2.0 if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else 1.0)) * J.n(L_GameData.rnd(0.7, 1.3))) * J.n(L_GameData.ngpReward())) * J.n(cursed)) * J.n(L_GameGateRules.heatK("gold"))) * J.n((L_GameRift.riftRew() if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else L_GameRift.rbGoldOut()))) * J.n((L_GameGateRules.ELITE_GOLD if J.eq(L_GameGateRules.roomKind(), "elite") else 1.0))) * (1.0 + J.div(J.n(L_GameFaithStory.xb("goldp")), 100.0))) * J.n((L_GameFaithStory.POCKETS if ((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.t((e.get("elite") if e is Dictionary else J.g(e, "elite")))) and J.t(L_GameFaithStory.hasMod("robber", "a"))) else 1.0))))])
	J.sk_acc(r, "gold", J.add((J.g(r, "gold") if J.t(J.g(r, "gold")) else 0.0), coin))
	if ((J.eq(L_GameGateRules.omen(), "boneharvest") and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and (J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.lt(J.m_random(), L_GameGateRules.HARVEST_DUST))):
		if r is Dictionary: r["bdust"] = J.add(((r.get("bdust") if r is Dictionary else J.g(r, "bdust")) if J.t((r.get("bdust") if r is Dictionary else J.g(r, "bdust"))) else 0.0), (L_GameGateRules.HARVEST_DUST_BOSS if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else 1.0))
		else: J.sk(r, "bdust", J.add(((r.get("bdust") if r is Dictionary else J.g(r, "bdust")) if J.t((r.get("bdust") if r is Dictionary else J.g(r, "bdust"))) else 0.0), (L_GameGateRules.HARVEST_DUST_BOSS if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else 1.0)))
		pass
	var key = trophyKey(e)
	if (not J.t(J.gi(TROPHY, key)) or J.t((e.get("stash") if e is Dictionary else J.g(e, "stash")))):
		return null
	var har = J.eq(L_GameGateRules.omen(), "boneharvest")
	var tch = ((J.n(J.add((0.6 * J.n((J.add(1.0, L_GameGateRules.HARVEST_TRO) if (har is Array or har is Dictionary or (har and har == har)) else 1.0))), (L_GameFaithStory.KEEN_TRO if J.t(L_GameFaithStory.hasMod("robber", "b")) else 0.0))) * J.n(L_GamePantheon.faithTro())) * J.n(L_GameWx.wxTro()))
	var n = ((J.n((J.add(((1.0 + (1.0 if (J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) and J.t(L_GameAbbey.hasInsc("masters"))) else 0.0)) * J.n((L_GameAbbey.LEDGER_HEART if J.t((e.get("ledger") if e is Dictionary else J.g(e, "ledger"))) else 1.0))), L_GameAsc.ascHearts(e)) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else ((2.0 + (1.0 if (har is Array or har is Dictionary or (har and har == har)) else 0.0)) if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else (1.0 if J.lt(J.m_random(), tch) else 0.0)))) * J.n(cursed)) * J.n(L_GameAsc.rwTro(e)))
	if (n is Array or n is Dictionary or (n and n == n)):
		var q = L_GameRivalArc.quillK(r, n)
		if r is Dictionary: r["troph"] = ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {})
		else: J.sk(r, "troph", ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {}))
		J.si((r.get("troph") if r is Dictionary else J.g(r, "troph")), key, J.add((J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key) if J.t(J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key)) else 0.0), (J.n(n) * J.n(q))))
		pass

static func bankLoot(r = null):
	if r is Dictionary: r["lastGold"] = J.m_round((J.n((J.g(r, "gold") if J.t(J.g(r, "gold")) else 0.0)) * J.n(L_GameModes.custK("gold"))))
	else: J.sk(r, "lastGold", J.m_round((J.n((J.g(r, "gold") if J.t(J.g(r, "gold")) else 0.0)) * J.n(L_GameModes.custK("gold")))))
	if J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))):
		J.fcall(L_Scenes.sfx, ["coin"])
		pass
	if r is Dictionary: r["lastTroph"] = ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {})
	else: J.sk(r, "lastTroph", ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {}))
	var _o1 = L_GameData.S
	var _t2 = J.add(J.g(_o1, "gold"), (r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")))
	J.sk_acc(_o1, "gold", _t2)
	if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), (r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")))
	else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), (r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))))
	for k in J.keys((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph"))):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), J.gi((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph")), k)))
		if J.t(L_GameModes.ironOn()):
			if r is Dictionary: r["trTot"] = ((r.get("trTot") if r is Dictionary else J.g(r, "trTot")) if J.t((r.get("trTot") if r is Dictionary else J.g(r, "trTot"))) else {})
			else: J.sk(r, "trTot", ((r.get("trTot") if r is Dictionary else J.g(r, "trTot")) if J.t((r.get("trTot") if r is Dictionary else J.g(r, "trTot"))) else {}))
			J.si((r.get("trTot") if r is Dictionary else J.g(r, "trTot")), k, J.add((J.gi((r.get("trTot") if r is Dictionary else J.g(r, "trTot")), k) if J.t(J.gi((r.get("trTot") if r is Dictionary else J.g(r, "trTot")), k)) else 0.0), J.gi((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph")), k)))
			pass
		pass
	if r is Dictionary: r["lastDust"] = ((r.get("bdust") if r is Dictionary else J.g(r, "bdust")) if J.t((r.get("bdust") if r is Dictionary else J.g(r, "bdust"))) else 0.0)
	else: J.sk(r, "lastDust", ((r.get("bdust") if r is Dictionary else J.g(r, "bdust")) if J.t((r.get("bdust") if r is Dictionary else J.g(r, "bdust"))) else 0.0))
	if J.t((r.get("lastDust") if r is Dictionary else J.g(r, "lastDust"))):
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (r.get("lastDust") if r is Dictionary else J.g(r, "lastDust")))
		else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (r.get("lastDust") if r is Dictionary else J.g(r, "lastDust"))))
		if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("Bone Harvest: +" + J.s((r.get("lastDust") if r is Dictionary else J.g(r, "lastDust")))) + " bone dust."), "c": "ok"})
			pass
		pass
	J.sk_acc(r, "gold", 0.0)
	if r is Dictionary: r["troph"] = {}
	else: J.sk(r, "troph", {})
	if r is Dictionary: r["bdust"] = 0.0
	else: J.sk(r, "bdust", 0.0)

static func drink(k = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k)) or (J.t(L_GameProgression.pactOn("dry")) and not J.t(J.gi(L_GameBrew.DRAUGHTS, k)))):
		return false
	if J.t(J.gi(L_GameBrew.DRAUGHTS, k)):
		return L_GameBrew.drinkDraught(k)
	if (k is String and k == "hp"):
		if (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()) and not J.t((P_.get("dots") if P_ is Dictionary else J.g(P_, "dots")))):
			return false
		var _o1 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
		var _t2 = J.n((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")))
		if _o1 is Dictionary: _o1["hp"] = _t2 + -1.0
		else: J.sk(_o1, "hp", _t2 + -1.0)
		var h = L_GameRuns.healAlly(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * 0.35) * J.n(L_GameAsc.ascPotHeal()))))
		var cured = (not not J.t((P_.get("dots") if P_ is Dictionary else J.g(P_, "dots"))))
		L_GameGateRules.clearDots(P_)
		if J.t(L_GameTown2.kitchenHeal()):
			var _f3 = func(m = null):
				if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
					L_GameRuns.healAlly(m, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.15)))
					pass
			J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
			pass
		L_GamePlayer.tally("drank")
		if (cured is Array or cured is Dictionary or (cured and cured == cured)):
			L_GamePlayer.tally("cures")
			pass
		J.fcall(L_GameRuns.log_, [(((("You drink a Healing Draught and recover " + J.s(h)) + " HP") + (". Your wounds close" if (cured is Array or cured is Dictionary or (cured and cured == cured)) else "")) + "."), "ok"])
		pass
	else:
		if J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()):
			return false
		var _o4 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
		var _t5 = J.n((_o4.get("mp") if _o4 is Dictionary else J.g(_o4, "mp")))
		if _o4 is Dictionary: _o4["mp"] = _t5 + -1.0
		else: J.sk(_o4, "mp", _t5 + -1.0)
		L_GamePlayer.tally("drank")
		var m_1 = J.m_min_v([(J.n(L_GamePlayer.pMana()) - J.n((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")))), J.m_round(((J.n(L_GamePlayer.pMana()) * 0.4) * J.n(L_GameAsc.ascPotHeal())))])
		var _o6 = P_
		var _t7 = J.add((_o6.get("mana") if _o6 is Dictionary else J.g(_o6, "mana")), m_1)
		if _o6 is Dictionary: _o6["mana"] = _t7
		else: J.sk(_o6, "mana", _t7)
		L_GameRuns.mark("p", 0.0, 0.0)
		J.fcall(L_GameRuns.log_, [(("You drink a Mana Tonic and recover " + J.s(m_1)) + " mana."), "ok"])
		pass
	return true

static func buyPrice(d = null):
	return J.gi(SET_PRICE, J.m_min_v([(d.get("set") if d is Dictionary else J.g(d, "set")), ((float(SET_PRICE.size()) if SET_PRICE is Array else J.length_(SET_PRICE)) - 1.0)]))

static func shopPrice(d = null):
	return J.m_round((J.n(buyPrice(d)) * J.n(L_GameDread.dreadPriceK())))

static func sellPrice(d = null):
	return (0.0 if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) else J.m_max_v([1.0, J.m_round((J.n(buyPrice(d)) * 0.25))]))

static func sellValue(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	return (0.0 if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) else J.m_round((J.n(sellPrice(d)) * (1.0 + (0.25 * J.n(((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else (it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((J.length_((it.get("ro") if it is Dictionary else J.g(it, "ro"))) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else (it.get("ro") if it is Dictionary else J.g(it, "ro")))) else 0.0)))))))

static func shopStock():
	var g = [null]
	g[0] = 0.0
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
			g[0] = i
			pass
		pass
	if ((not J.t((L_GameData.S.get("shop") if L_GameData.S is Dictionary else J.g(L_GameData.S, "shop"))) or (not J.eq(J.g((L_GameData.S.get("shop") if L_GameData.S is Dictionary else J.g(L_GameData.S, "shop")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) or (not J.eq(J.g((L_GameData.S.get("shop") if L_GameData.S is Dictionary else J.g(L_GameData.S, "shop")), "g"), g[0]))):
		var _f2 = func():
			var _f3 = func(d = null):
				var _t4 = (J.le((d.get("set") if d is Dictionary else J.g(d, "set")), g[0]) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
				return (J.ge((d.get("set") if d is Dictionary else J.g(d, "set")), (J.n(g[0]) - 1.0)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
			var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f3)
			var ids = []
			while ((float(ids.size()) if ids is Array else J.length_(ids)) < J.m_min_v([L_GameAsc.ascStock(), (float(pool.size()) if pool is Array else J.length_(pool))])):
				var d_1 = L_GameData.pick(pool)
				if not J.mc_includes(ids, (d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id"))):
					J.mc_push(ids, (d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")))
					pass
				pass
			var _f5 = func(id = null):
				var s = {"id": id, "sold": false}
				var ro = L_GameData.rollItem(id)
				if (ro is Array or ro is Dictionary or (ro and ro == ro)):
					if s is Dictionary: s["ro"] = ro
					else: J.sk(s, "ro", ro)
					pass
				return s
			if L_GameData.S is Dictionary: L_GameData.S["shop"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "g": g[0], "stock": J.mc_map(ids, _f5)}
			else: J.sk(L_GameData.S, "shop", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "g": g[0], "stock": J.mc_map(ids, _f5)})
		L_GamePlaylog.chSeeded(_f2, (L_GamePlaylog.CH_SYS.get("shop") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "shop")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), g[0])
		pass
	return J.g((L_GameData.S.get("shop") if L_GameData.S is Dictionary else J.g(L_GameData.S, "shop")), "stock")

static func buyPotion(k = null):
	var p = J.gi(POTIONS, k)
	var cost = (J.mcall(p, "price", []) if (p is Array or p is Dictionary or (p and p == p)) else p)
	if (((not (p is Array or p is Dictionary or (p and p == p)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k), L_GameBrew.beltMax())) or J.lt(J.g(L_GameData.S, "gold"), cost)):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(cost))
	J.sk_acc(_o1, "gold", _t2)
	var _o3 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
	var _k4 = k
	var _t5 = J.n(J.gi(_o3, _k4))
	J.si(_o3, _k4, _t5 + 1.0)
	J.fcall(L_Scenes.sfx, ["coin"])
	return true

static func buyStock(i = null):
	var s = J.gi(shopStock(), i)
	if ((not (s is Array or s is Dictionary or (s and s == s)) or J.t((s.get("sold") if s is Dictionary else J.g(s, "sold")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
	var d = J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id")))
	var cost = shopPrice(d)
	if (J.lt(J.g(L_GameData.S, "gold"), cost) or J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(cost))
	J.sk_acc(_o1, "gold", _t2)
	if s is Dictionary: s["sold"] = true
	else: J.sk(s, "sold", true)
	L_GameRuns.addItem((s.get("id") if s is Dictionary else J.g(s, "id")), ((s.get("ro") if s is Dictionary else J.g(s, "ro")) if J.t((s.get("ro") if s is Dictionary else J.g(s, "ro"))) else null))
	J.fcall(L_Scenes.sfx, ["coin"])
	return true

static func sellTrophy(k = null, all = null):
	var n = (J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0)
	if ((not (n is Array or n is Dictionary or (n and n == n)) or not J.t(J.gi(TROPHY, k))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return 0.0
	var q = (n if (all is Array or all is Dictionary or (all and all == all)) else 1.0)
	var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k2 = k
	var _t3 = (J.n(J.gi(_o1, _k2)) - J.n(q))
	J.si(_o1, _k2, _t3)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
		pass
	var g = (J.n(q) * J.n(J.g(J.gi(TROPHY, k), "value")))
	var _o4 = L_GameData.S
	var _t5 = J.add(J.g(_o4, "gold"), g)
	J.sk_acc(_o4, "gold", _t5)
	L_GamePlayer.tally("soldTro", q)
	L_GamePantheon.faithSold()
	J.fcall(L_Scenes.sfx, ["coin"])
	return g

static func sellAllTrophies():
	var g = 0.0
	for k in J.iter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])):
		var keep = (L_GamePhasesTown.heartsKept(k) if J.mc_startsWith(k, "b:") else 0.0)
		if not (keep is Array or keep is Dictionary or (keep and keep == keep)):
			g = J.add(g, sellTrophy(k, true))
			pass
		else:
			var n = (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) - J.n(keep))
			var _first1 = true
			while true:
				if not _first1:
					n = J.n(n) + -1.0
					pass
				_first1 = false
				if not (J.gt(n, 0.0)):
					break
				g = J.add(g, sellTrophy(k))
				pass
			pass
		pass
	return g

static func empowerCost(m = null):
	return J.m_round(altarK(m) * (((J.n(L_GameData.mneed(L_GameForge.softLv((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))))) * 0.6) * (1.0 - (J.n(L_GamePhasesTown.B_ALT_COST) * J.n(L_GamePhasesTown.bl("altar"))))) * J.n(L_GameTown2.empowerK())))

static func altarK(m) -> float:   # a body far under your level learns at half price, so a new find can take its place in the army
	return ALTAR_CATCH if J.n(m.lvl) < J.n(L_GameData.S.player.lvl) - ALTAR_FAR else 1.0

static func empower(uid = null):
	var m = L_GamePhasesTown.findMinion(uid)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))):
		return false
	var c = empowerCost(m)
	if J.lt(J.g(L_GameData.S, "gold"), c):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	var _o3 = m
	var _t4 = J.n((_o3.get("lvl") if _o3 is Dictionary else J.g(_o3, "lvl")))
	if _o3 is Dictionary: _o3["lvl"] = _t4 + 1.0
	else: J.sk(_o3, "lvl", _t4 + 1.0)
	if m is Dictionary: m["xp"] = 0.0
	else: J.sk(m, "xp", 0.0)
	L_GamePlayer.tally("emp")
	checkEvolve(m)
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	J.fcall(L_Scenes.sfx, ["raise"])
	return true

static func buyBag():
	var lv = ((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv")) if J.t((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv"))) else 0.0)
	var c = J.gi(L_GameData.BAG_COST, lv)
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or (c == null)) or J.lt(J.g(L_GameData.S, "gold"), c)):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["bagLv"] = J.add(lv, 1.0)
	else: J.sk(L_GameData.S, "bagLv", J.add(lv, 1.0))
	J.fcall(L_Scenes.sfx, ["coin"])
	return true

static func buySalt():
	var c = L_GameRuns.saltPrice()
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.ge((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), L_GameRuns.SALT_MAX)) or J.lt(J.g(L_GameData.S, "gold"), c)):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("salts") if _o3 is Dictionary else J.g(_o3, "salts")))
	if _o3 is Dictionary: _o3["salts"] = _t4 + 1.0
	else: J.sk(_o3, "salts", _t4 + 1.0)
	J.fcall(L_Scenes.sfx, ["coin"])
	return true

static func saltMaxN():
	return (0.0 if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.m_max_v([0.0, J.m_min_v([(J.n(L_GameRuns.SALT_MAX) - J.n((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")))), J.m_floor(J.div(J.n(J.g(L_GameData.S, "gold")), J.n(L_GameRuns.saltPrice())))])]))

static func buySaltMax():
	var n = 0.0
	var g = 0.0
	while J.lt(n, L_GameRuns.SALT_MAX):
		var c = L_GameRuns.saltPrice()
		if not J.t(buySalt()):
			break
			pass
		n = J.n(n) + 1.0
		g = J.add(g, c)
		pass
	return {"n": n, "g": g}

static func trophyGate(k = null):
	var t = J.gi(TROPHY, k)
	return ((t.get("gate") if t is Dictionary else J.g(t, "gate")) if ((t is Array or t is Dictionary or (t and t == t)) and ((t.get("gate") if t is Dictionary else J.g(t, "gate")) != null)) else (-1.0))

static func trophyPts(k = null):
	return (5.0 if J.mc_startsWith(k, "b:") else 1.0)

static func forgePoints(gi = null):
	var n = 0.0
	for k in J.keys((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))):
		if J.eq(trophyGate(k), gi):
			n = J.add(n, (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) * J.n(trophyPts(k))))
			pass
		pass
	return n

static func forgeGold(gi = null):
	return J.m_round((J.n(J.gi(SET_PRICE, gi)) * J.n(FORGE_GOLD)))

static func spendTrophies(keys = null, need_ = null, pts = null):
	var _f1 = func(a = null, b = null):
		var _t2 = (J.n(trophyPts(a)) - J.n(trophyPts(b)))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (J.n(J.g(J.gi(TROPHY, a), "value")) - J.n(J.g(J.gi(TROPHY, b), "value"))))
	J.mc_sort(keys, _f1)
	for k in J.iter(keys):
		while (J.gt(need_, 0.0) and J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0)):
			var _o3 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k4 = k
			var _t5 = J.n(J.gi(_o3, _k4))
			J.si(_o3, _k4, _t5 + -1.0)
			need_ = (J.n(need_) - J.n(J.fcall(pts, [k])))
			pass
		if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
			J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
			pass
		if J.le(need_, 0.0):
			break
			pass
		pass

static func forgeGear(gi = null, slot = null):
	if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.lt(forgePoints(gi), FORGE_N)) or J.lt(J.g(L_GameData.S, "gold"), forgeGold(gi))) or J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())) or not J.t(J.gi(L_GameData.SLOTS, slot))):
		return null
	var set_ = (J.add(gi, 1.0) if (J.lt(gi, 5.0) and J.lt(J.m_random(), J.add(MASTERWORK, L_GameTown2.smithK()))) else gi)
	var _f1 = func(d = null):
		var _t2 = (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), set_) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
		return (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), slot) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f1)
	if not J.t((float(pool.size()) if pool is Array else J.length_(pool))):
		return null
	var _o3 = L_GameData.S
	var _t4 = (J.n(J.g(_o3, "gold")) - J.n(forgeGold(gi)))
	J.sk_acc(_o3, "gold", _t4)
	var _f5 = func(k = null):
		return J.eq(trophyGate(k), gi)
	spendTrophies(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f5), FORGE_N, J.fv(trophyPts))
	var it = L_GameRuns.addItem(J.g(L_GameData.pick(pool), "id"))
	J.fcall(L_Scenes.sfx, ["level"])
	if J.gt(set_, gi):
		L_GamePlayer.tally("master")
		pass
	return {"it": it, "master": J.gt(set_, gi)}

static func brew(k = null):
	var _f1 = func(a = null, b = null):
		return J.add(a, b)
	var n = J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f1, 0.0)
	if ((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(POTIONS, k))) or J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k), L_GameBrew.beltMax())) or J.lt(n, BREW_N)):
		return false
	var _f2 = func():
		return 1.0
	spendTrophies(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), BREW_N, _f2)
	var _o3 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
	var _k4 = k
	var _t5 = J.n(J.gi(_o3, _k4))
	J.si(_o3, _k4, _t5 + 1.0)
	J.fcall(L_Scenes.sfx, ["heal"])
	return true

static func stageMul(m = null, k = null):
	var t = 1.0
	var i = 1.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not ((J.le(i, ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)) and J.le(i, STAGE_MAX))):
			break
		t = J.add(t, J.gi(J.gi(STAGE_FX, i), k))
		pass
	return t

static func evoNext(m = null):
	var st = ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)
	return (J.add((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0")), J.gi(EVOLVE_AT, J.add(st, 1.0))) if (J.lt(st, STAGE_MAX) and ((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0")) != null)) else null)

static func fxText(f = null):
	return (((("+" + J.s(J.m_round((J.n((f.get("hp") if f is Dictionary else J.g(f, "hp"))) * 100.0)))) + "% HP, +") + J.s(J.m_round((J.n((f.get("atk") if f is Dictionary else J.g(f, "atk"))) * 100.0)))) + "% ATK")

static func hasTrait(m = null, t = null):   # not unwoken, not read away, and carried (itself, a compound holding it, or the Ledger's blessing)
	var md: bool = m is Dictionary
	if J.t(m.get("unw") if md else J.g(m, "unw")): return false
	var rd = m.get("read") if md else J.g(m, "read")
	if J.t(rd) and (J.eq(rd, t) or _cmp_has(rd, t)): return false
	var tr = m.get("traits") if md else J.g(m, "traits")
	if J.t(tr):
		if J.mc_includes(tr, t): return true
		if tr is Array:
			for x in tr:
				if _cmp_has(x, t): return true
		elif J.mc_some(tr, func(x = null): return _cmp_has(x, t)): return true
	return L_GameAbbey.ledgerBless(m, t)

static func _cmp_has(x, t) -> bool:   # x is a compound trait that holds t
	var c = J.gi(COMPOUND, x)
	return J.t(c) and J.mc_includes(c, t)

static func mName(m = null):
	var s = J.gi(STAGES, ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0))
	return ((("The " + J.s(s)) + J.s(J.mc_slice((m.get("name") if m is Dictionary else J.g(m, "name")), 4.0))) if J.mc_startsWith((m.get("name") if m is Dictionary else J.g(m, "name")), "The ") else J.add(s, (m.get("name") if m is Dictionary else J.g(m, "name"))))

static func withArticle(n = null):
	return (n if J.mc_startsWith(n, "The ") else (("an " if J.mc_test(_RE1, n) else "a ") + J.s(n)))

static func theName(n = null):
	return ("the " + J.s((J.mc_slice(n, 4.0) if J.mc_startsWith(n, "The ") else n)))

static func stImmune(u = null, k = null):
	var _t2 = (k is String and k == "chilled")
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = hasTrait(u, "shatterwrought")
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else hasTrait(u, "ironbound"))
	var _t4 = _t2
	var _t5 = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (hasTrait(u, "ironbound") if J.t((k is String and k == "hexed")) else (k is String and k == "hexed")))
	var _t6 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (hasTrait(u, "pristine") if J.t((k is String and k == "sundered")) else (k is String and k == "sundered")))
	return (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else L_GameSiege2.faithImm(u, k))

static func canLead(m = null):
	return (not not ((m is Array or m is Dictionary or (m and m == m)) and (J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) or J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))))))

static func rollTrait(have = null):
	var _f1 = func(t = null):
		return (not J.mc_includes(have, t))
	var left = J.mc_filter(TRAIT_IDS, _f1)
	return (L_GameData.pick(left) if J.t((float(left.size()) if left is Array else J.length_(left))) else null)

static func rollCommand(m = null):
	if ((J.t(canLead(m)) and not J.t(hasTrait(m, "commander"))) and J.lt(J.m_random(), (CMD_BOSS if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else CMD_ELITE))):
		J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), "commander")
		return true
	return false

static func checkEvolve(m = null):
	if m is Dictionary: m["traits"] = ((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else [])
	else: J.sk(m, "traits", ((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []))
	if ((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0")) == null):
		if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
		else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
		pass
	while (J.lt(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), STAGE_MAX) and J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0")), J.gi(EVOLVE_AT, J.add(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 1.0))))):
		if m is Dictionary: m["stage"] = J.add(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 1.0)
		else: J.sk(m, "stage", J.add(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 1.0))
		var t = rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits")))
		if (t is Array or t is Dictionary or (t and t == t)):
			J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), t)
			pass
		var led = rollCommand(m)
		L_GamePlayer.tally("evolved")
		if J.eq((m.get("stage") if m is Dictionary else J.g(m, "stage")), 2.0):
			L_GamePlayer.tally("elder")
			pass
		if J.eq((m.get("stage") if m is Dictionary else J.g(m, "stage")), 3.0):
			L_GamePlayer.tally("ancient")
			pass
		if J.eq((m.get("stage") if m is Dictionary else J.g(m, "stage")), 4.0):
			L_GamePlayer.tally("eternal")
			L_GamePhyl.corrEternal()
			pass
		L_GameStory.stAdd(m, "ev", (m.get("stage") if m is Dictionary else J.g(m, "stage")))
		L_GameLines.lineMark(m)
		var msg = (((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " evolves into ") + J.s(withArticle(mName(m)))) + ((" and becomes " + J.s(J.g(J.gi(TRAITS, t), "name"))) if (t is Array or t is Dictionary or (t and t == t)) else "")) + (". It can now lead raids as a Commander" if (led is Array or led is Dictionary or (led and led == led)) else "")) + ".")
		L_GamePlayer.moment(((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " evolves: ") + J.s(mName(m))), "ok")
		if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), {"m": msg, "c": "ok"})
			pass
		else:
			L_GamePlayer.notify(msg, "ok")
			pass
		J.fcall(L_Scenes.sfx, ["level"])
		pass

static func mkPct(x = null):
	return (J.s(J.m_round((J.n(x) * 100.0))) + "%")

static func roleMarks(r = null):
	var _f1 = func(k = null):
		return J.eq(J.g(J.gi(MARK, k), "role"), r)
	return J.mc_filter(MARK_IDS, _f1)

static func markLv(m = null, k = null):
	var _f1 = func(x = null):
		return J.eq(x, k)
	return L_GamePhyl.formMark((J.length_(J.mc_filter((m.get("marks") if m is Dictionary else J.g(m, "marks")), _f1)) if ((m is Array or m is Dictionary or (m and m == m)) and J.call_static("Array", "isArray", [(m.get("marks") if m is Dictionary else J.g(m, "marks"))])) else 0.0))

static func markV(m = null, k = null):
	return (J.n(markLv(m, k)) * J.n(J.g(J.gi(MARK, k), "v")))

static func markDue(m = null):
	var _f1 = func(s = null):
		return J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), s)
	return (J.length_(J.mc_filter(MARK_AT, _f1)) if ((m is Array or m is Dictionary or (m and m == m)) and not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) else 0.0)

static func markPend(m = null):
	return J.m_max_v([0.0, (J.n(markDue(m)) - J.length_((((m.get("marks") if m is Dictionary else J.g(m, "marks")) if (m is Array or m is Dictionary or (m and m == m)) else m) if J.t(((m.get("marks") if m is Dictionary else J.g(m, "marks")) if (m is Array or m is Dictionary or (m and m == m)) else m)) else [])))])

static func markOpts(m = null):
	var r = roleMarks((m.get("role") if m is Dictionary else J.g(m, "role")))
	var c = ((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else [])
	var _f1 = func(k = null):
		return (not J.eq(k, (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))))
	return ([(c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), J.mc_find(r, _f1)] if J.t((float(c.size()) if c is Array else J.length_(c))) else r)

static func markDesc(m = null, k = null):
	return J.mcall(J.gi(MARK, k), "desc", [(J.m_max_v([1.0, markLv(m, k)]) * J.n(J.g(J.gi(MARK, k), "v")))])

static func normMarks(m = null):
	var r = roleMarks((m.get("role") if m is Dictionary else J.g(m, "role")))
	var _f1 = func(k = null):
		return J.mc_includes(r, k)
	var a = J.mc_slice(J.mc_filter(((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.call_static("Array", "isArray", [(m.get("marks") if m is Dictionary else J.g(m, "marks"))]) else []), _f1), 0.0, markDue(m))
	if J.t((float(a.size()) if a is Array else J.length_(a))):
		if m is Dictionary: m["marks"] = a
		else: J.sk(m, "marks", a)
		pass
	else:
		J.del(m, "marks")
		pass

static func chooseMark(uid = null, k = null):
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
		return false
	var m = L_GamePhasesTown.findMinion(uid)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or not J.t(markPend(m))) or not J.mc_includes(markOpts(m), k)):
		return false
	var _t1 = ((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else [])
	if m is Dictionary: m["marks"] = _t1
	else: J.sk(m, "marks", _t1)
	J.mc_push(_t1, k)
	L_GameStory.stAdd(m, "mk", k)
	return true

static func bulwarkFor(tg = null, reach = null):
	if (not (tg is Array or tg is Dictionary or (tg and tg == tg)) or (not J.eq(L_GameGateRules.rowOf(tg), "b"))):
		return null
	for a in J.iter(reach):
		if (((((not J.eq(a, tg)) and (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))) and J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) and J.t(markV(a, "bulwark"))) and J.lt(J.m_random(), markV(a, "bulwark"))):
			return a
		pass
	return null

static func markHit(m = null, tg = null, d = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var v = markV(m, "volley")
	if (v is Array or v is Dictionary or (v and v == v)):
		var _f1 = func(x = null):
			return (not J.eq(x, tg))
		var o = J.mc_filter(L_GameRuns.liveFoes(), _f1)
		if J.t((float(o.size()) if o is Array else J.length_(o))):
			var o2 = L_GameData.pick(o)
			var d2 = J.m_max_v([1.0, J.m_round((J.n(d) * J.n(v)))])
			L_GameRuns.hurtFoe(o2, d2)
			J.fcall(L_GameRuns.log_, [(((((("Volley: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " also hits ") + J.s((o2.get("name") if o2 is Dictionary else J.g(o2, "name")))) + " for ") + J.s(d2)) + ".")])
			pass
		pass
	var hv = markLv(m, "harvester")
	if not (hv is Array or hv is Dictionary or (hv and hv == hv)):
		return null
	if (not J.eq((r.get("hvR") if r is Dictionary else J.g(r, "hvR")), (r.get("room") if r is Dictionary else J.g(r, "room")))):
		if r is Dictionary: r["hvR"] = (r.get("room") if r is Dictionary else J.g(r, "room"))
		else: J.sk(r, "hvR", (r.get("room") if r is Dictionary else J.g(r, "room")))
		if r is Dictionary: r["hv"] = {}
		else: J.sk(r, "hv", {})
		pass
	var _f2 = func(e = null):
		return ((not J.t((e.get("dead") if e is Dictionary else J.g(e, "dead")))) if J.t(J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))
	var n = J.length_(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f2))
	while true:
		var _t4 = J.n(n)
		n = _t4 + -1.0
		if not (((_t4 > 0.0) and J.lt((J.gi((r.get("hv") if r is Dictionary else J.g(r, "hv")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.gi((r.get("hv") if r is Dictionary else J.g(r, "hv")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 0.0), hv))):
			break
		J.si((r.get("hv") if r is Dictionary else J.g(r, "hv")), (m.get("uid") if m is Dictionary else J.g(m, "uid")), J.add((J.gi((r.get("hv") if r is Dictionary else J.g(r, "hv")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.gi((r.get("hv") if r is Dictionary else J.g(r, "hv")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 0.0), 1.0))
		if J.t(L_GamePhasesTown.gainSoul()):
			J.fcall(L_GameRuns.log_, [(((((("Harvester: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " harvests a Soul (") + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + "/") + J.s(L_GamePhasesTown.SOUL_MAX)) + ")."), "ok"])
			pass
		pass

static func markHeal(m = null, a = null, h = null):
	var who = ("you" if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else ("itself" if J.eq(a, m) else L_GameRuns.nameOf(a)))
	var w = J.m_round((J.n(h) * J.n(markV(m, "warden"))))
	if J.gt(w, 0.0):
		if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P_ is Dictionary: P_["shield"] = J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * J.n(MARK_WARD_CAP))), J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), w)])])
			else: J.sk(P_, "shield", J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * J.n(MARK_WARD_CAP))), J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), w)])]))
			pass
		else:
			if a is Dictionary: a["mw"] = J.m_max_v([((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), J.m_min_v([J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MARK_WARD_CAP))), J.add(((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), w)])])
			else: J.sk(a, "mw", J.m_max_v([((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), J.m_min_v([J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MARK_WARD_CAP))), J.add(((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), w)])]))
			pass
		J.fcall(L_GameRuns.log_, [(((((("Warden: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " wards ") + J.s(who)) + " for ") + J.s(w)) + "."), "ok"])
		pass
	var i = markV(m, "purifier")
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not ((J.gt(i, 0.0) and J.t((a.get("dots") if a is Dictionary else J.g(a, "dots"))))):
			break
		J.del((a.get("dots") if a is Dictionary else J.g(a, "dots")), J.gi(J.call_static("Object", "keys", [(a.get("dots") if a is Dictionary else J.g(a, "dots"))]), 0.0))
		if not J.t(J.length_(J.call_static("Object", "keys", [(a.get("dots") if a is Dictionary else J.g(a, "dots"))]))):
			J.del(a, "dots")
			pass
		J.fcall(L_GameRuns.log_, [(((("Purifier: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " cleanses ") + J.s(who)) + "."), "ok"])
		pass

static func isCommander(m = null):
	var _t1 = hasTrait(m, "commander")
	return (canLead(m) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func raidN():
	var _f1 = func(a = null, x = null):
		return J.add(a, J.length_((x.get("units") if x is Dictionary else J.g(x, "units"))))
	return J.mc_reduce((((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S) if J.t(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else []), _f1, 0.0)

static func raidHeld(res = null):
	var _f1 = func(a = null, x = null):
		var _f2 = func(m = null):
			return J.eq(J.mc_includes((x.get("res") if x is Dictionary else J.g(x, "res")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))), res)
		return J.add(a, (J.length_(J.mc_filter((x.get("units") if x is Dictionary else J.g(x, "units")), _f2)) if J.call_static("Array", "isArray", [(x.get("res") if x is Dictionary else J.g(x, "res"))]) else 0.0))
	return J.mc_reduce((((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S) if J.t(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else []), _f1, 0.0)

static func armyUsed():
	var _f1 = func(m = null):
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	return J.add(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)), raidHeld(false))

static func raidPool():
	return J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))

static func squadMax(m = null):
	return J.add(J.add(J.add(J.add(J.add(1.0, RAID_SQUAD), ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)), (1.0 if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else 0.0)), L_GameBrew.bannerSquad()), L_GameTown2.warSquadN())

static func raidGates():
	var _f1 = func(_D_ = null, i = null):
		return i
	var _f2 = func(i_1 = null):
		var _t3 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t(J.lt(i_1, L_GameData.GATE_N)) else J.lt(i_1, L_GameData.GATE_N))
		return (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_1) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	return J.mc_filter(J.mc_map(L_GameData.DUNGEONS, _f1), _f2)

static func gateThreat(di = null):
	var lv = J.add(J.g(J.gi(L_GameData.RK, di), "lv"), 2.0)
	var f = L_GamePlayer.mobStats(di, lv, 1.0, 1.0, false, false)
	var b = L_GamePlayer.mobStats(di, J.add(lv, 2.0), 1.0, 1.0, true, false)
	return {"hp": J.add((J.n((f.get("hp") if f is Dictionary else J.g(f, "hp"))) * 13.0), (b.get("hp") if b is Dictionary else J.g(b, "hp"))), "atk": ((J.n((f.get("atk") if f is Dictionary else J.g(f, "atk"))) * 3.0) + (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 0.5))}

static func bestSquad():
	var P_ = raidPool()
	var _f1 = func(a = null, b = null):
		return ((J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))) - (J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))))
	var c = J.gi(J.mc_sort(J.mc_filter(P_, J.fv(isCommander)), _f1), 0.0)
	if not (c is Array or c is Dictionary or (c and c == c)):
		return null
	var _f2 = func(m = null):
		return (not J.eq(m, c))
	var _f3 = func(a_1 = null, b_1 = null):
		return ((J.n((b_1.get("atk") if b_1 is Dictionary else J.g(b_1, "atk"))) * J.n((b_1.get("maxHp") if b_1 is Dictionary else J.g(b_1, "maxHp")))) - (J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")))))
	return J.mc_concat([c], J.mc_slice(J.mc_sort(J.mc_filter(P_, _f2), _f3), 0.0, (J.n(squadMax(c)) - 1.0)))

static func raidOdds(units = null, di = null):
	if (not J.t((float(units.size()) if units is Array else J.length_(units))) or not J.t(J.gi(L_GameData.RK, di))):
		return 0.0
	var T_ = gateThreat(di)
	var atk = 0.0
	var hp = 0.0
	for m in J.iter(units):
		atk = J.add(atk, (m.get("atk") if m is Dictionary else J.g(m, "atk")))
		hp = J.add(hp, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		pass
	var c = J.mc_find(units, J.fv(isCommander))
	var lead = (((1.0 + (0.1 * J.n(((c.get("stage") if c is Dictionary else J.g(c, "stage")) if J.t((c.get("stage") if c is Dictionary else J.g(c, "stage"))) else 0.0)))) + (0.15 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else 0.0)) if (c is Array or c is Dictionary or (c and c == c)) else 1.0)
	var x = J.div((J.m_sqrt(J.div((J.n(atk) * J.n(hp)), (J.n((T_.get("hp") if T_ is Dictionary else J.g(T_, "hp"))) * J.n((T_.get("atk") if T_ is Dictionary else J.g(T_, "atk")))))) * J.n(lead)), J.n(RAID_K))
	return L_GameData.clamp_(J.add(J.div(J.n(x), J.n(J.add(1.0, x))), L_GameTown2.warOdds()), RAID_MIN, RAID_MAX)

static func raidOrders():
	return (((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S) if J.t(((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else [])

static func inOrder(m = null):
	var _f1 = func(o = null):
		return (J.eq((o.get("cu") if o is Dictionary else J.g(o, "cu")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.eq((o.get("cu") if o is Dictionary else J.g(o, "cu")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else J.mc_includes((o.get("uids") if o is Dictionary else J.g(o, "uids")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))
	return J.mc_some(raidOrders(), _f1)

static func orderSquad(o = null):
	var P_ = raidPool()
	var _f1 = func(m = null):
		return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), (o.get("cu") if o is Dictionary else J.g(o, "cu")))
	var c = J.mc_find(P_, _f1)
	var _f2 = func(u = null):
		var _f3 = func(m_1 = null):
			return ((not J.eq(m_1, c)) if J.t(J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), u)) else J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), u))
		return J.mc_find(P_, _f3)
	return (J.mc_concat([c], J.mc_filter(J.mc_map((o.get("uids") if o is Dictionary else J.g(o, "uids")), _f2), J.builtin("Boolean"))) if (c is Array or c is Dictionary or (c and c == c)) else [])

static func sendRaid(cu = null, di = null, uids = null, t = null, nights = null):
	t = (t if (t is Array or t is Dictionary or (t and t == t)) else {"k": "gate", "di": di})
	di = (t.get("di") if t is Dictionary else J.g(t, "di"))
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
	var P_ = raidPool()
	var _f1 = func(m = null):
		return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), cu)
	var c = J.mc_find(P_, _f1)
	if ((not J.t(isCommander(c)) or not J.t(L_GameExp.tValid(t))) or J.t(inOrder(c))):
		return false
	nights = (nights if J.mc_includes(L_GameExp.expNights((t.get("k") if t is Dictionary else J.g(t, "k"))), nights) else J.gi(L_GameExp.expNights((t.get("k") if t is Dictionary else J.g(t, "k"))), 0.0))
	var _f2 = func(u = null):
		var _f3 = func(m_1 = null):
			return ((not J.eq(m_1, c)) if J.t(J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), u)) else J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), u))
		return J.mc_find(P_, _f3)
	var fol = J.mc_map(J.concat_all([J.to_array(J.new_obj("Set", [(uids if (uids is Array or uids is Dictionary or (uids and uids == uids)) else [])]))]), _f2)
	var _f4 = func(m_2 = null):
		return ((not (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2))) if J.t((not (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)))) else inOrder(m_2))
	if ((J.mc_some(fol, _f4) or not J.t((float(fol.size()) if fol is Array else J.length_(fol)))) or ((float(fol.size()) if fol is Array else J.length_(fol)) > (J.n(squadMax(c)) - 1.0))):
		return false
	nights = J.add(nights, L_GameWx.wxK("exp", "night", 0.0))
	var _f5 = func(m_3 = null):
		return (m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))
	var o = {"di": di, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cu": (c.get("uid") if c is Dictionary else J.g(c, "uid")), "uids": J.mc_map(fol, _f5), "t": t, "nights": nights}
	L_GameBrew.bannerTake(o)
	if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = J.mc_concat(raidOrders(), [o])
	else: J.sk(L_GameData.S, "raidOrders", J.mc_concat(raidOrders(), [o]))
	L_GamePlayer.tally("raidsSent")
	J.fcall(L_Scenes.sfx, ["raise"])
	return true

static func recallRaid(i = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")))) or not J.t(J.gi((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), i))):
		return false
	J.mc_splice((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")), i, 1.0)
	return true

static func marchRaids():
	var os = raidOrders()
	if L_GameData.S is Dictionary: L_GameData.S["raidOrders"] = []
	else: J.sk(L_GameData.S, "raidOrders", [])
	for o in J.iter(os):
		var units = orderSquad(o)
		var c = (units[0] if units is Array and units.size() > 0 else J.gi(units, 0.0))
		var t = ((o.get("t") if o is Dictionary else J.g(o, "t")) if J.t((o.get("t") if o is Dictionary else J.g(o, "t"))) else {"k": "gate", "di": (o.get("di") if o is Dictionary else J.g(o, "di"))})
		if ((not (c is Array or c is Dictionary or (c and c == c)) or not J.t(isCommander(c))) or (not J.mc_includes(raidGates(), (t.get("di") if t is Dictionary else J.g(t, "di"))) and (not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band")))):
			L_GamePlayer.notify((("Tonight's raid on the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (o.get("di") if o is Dictionary else J.g(o, "di"))), "name"))) + " lapses: its Commander is gone."), "bad")
			continue
			pass
		if ((float(units.size()) if units is Array else J.length_(units)) < 2.0):
			L_GamePlayer.notify((((("Tonight's raid on the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (o.get("di") if o is Dictionary else J.g(o, "di"))), "name"))) + " lapses: ") + J.s((c.get("nick") if c is Dictionary else J.g(c, "nick")))) + " has no one left to lead."), "bad")
			continue
			pass
		var _f1 = func(m = null):
			return L_GamePhasesTown.inReserve(m)
		var _f2 = func(m_1 = null):
			return (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))
		var res = J.mc_map(J.mc_filter(units, _f1), _f2)
		var _f3 = func(m_2 = null):
			return (not J.mc_includes(units, m_2))
		if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
		else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3))
		if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))):
			var _f4 = func(m_3 = null):
				return (not J.mc_includes(units, m_3))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f4)
			else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f4))
			pass
		var _f5 = func(m_4 = null):
			if m_4 is Dictionary: m_4["hp"] = (m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp"))
			else: J.sk(m_4, "hp", (m_4.get("maxHp") if m_4 is Dictionary else J.g(m_4, "maxHp")))
			J.del(m_4, "dots")
			J.del(m_4, "st")
		J.mc_forEach(units, _f5)
		if L_GameData.S is Dictionary: L_GameData.S["raids"] = J.mc_concat(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), [J.call_static("Object", "assign", [{"di": (o.get("di") if o is Dictionary else J.g(o, "di")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": units, "res": res, "odds": L_GameBrew.bannerOdds(o, L_GameExp.expBase(units, t)), "t": t, "nights": ((o.get("nights") if o is Dictionary else J.g(o, "nights")) if J.t((o.get("nights") if o is Dictionary else J.g(o, "nights"))) else 1.0), "night": 0.0}, ({"bn": (o.get("bn") if o is Dictionary else J.g(o, "bn"))} if J.t((o.get("bn") if o is Dictionary else J.g(o, "bn"))) else {})])])
		else: J.sk(L_GameData.S, "raids", J.mc_concat(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), [J.call_static("Object", "assign", [{"di": (o.get("di") if o is Dictionary else J.g(o, "di")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": units, "res": res, "odds": L_GameBrew.bannerOdds(o, L_GameExp.expBase(units, t)), "t": t, "nights": ((o.get("nights") if o is Dictionary else J.g(o, "nights")) if J.t((o.get("nights") if o is Dictionary else J.g(o, "nights"))) else 1.0), "night": 0.0}, ({"bn": (o.get("bn") if o is Dictionary else J.g(o, "bn"))} if J.t((o.get("bn") if o is Dictionary else J.g(o, "bn"))) else {})])]))
		pass

static func homeLine(w = null):
	var _f1 = func(x = null):
		return (x is String and x == "reserve")
	var r = J.length_(J.mc_filter(w, _f1))
	var _f2 = func(x_1 = null):
		return (x_1 is String and x_1 == "gate")
	var g = J.length_(J.mc_filter(w, _f2))
	return ((((" " + J.s(r)) + " went to the Reserve: your army is full.") if (r is Array or r is Dictionary or (r and r == r)) else "") + (((" " + J.s(g)) + " wait at the gate: your army and Reserve are full.") if (g is Array or g is Dictionary or (g and g == g)) else ""))

static func raidDayLine(rr = null):
	if (not (rr is Array or rr is Dictionary or (rr and rr == rr)) or not J.t((float(rr.size()) if rr is Array else J.length_(rr)))):
		return ""
	var _f1 = func(x = null):
		return (x.get("won") if x is Dictionary else J.g(x, "won"))
	var w = J.length_(J.mc_filter(rr, _f1))
	var b = ((float(rr.size()) if rr is Array else J.length_(rr)) - J.n(w))
	var _f2 = func(a = null, x_1 = null):
		return J.add(a, (x_1.get("lost") if x_1 is Dictionary else J.g(x_1, "lost")))
	var f = J.mc_reduce(rr, _f2, 0.0)
	return ((" Raids: " + J.mc_join(J.mc_filter([((J.s(w) + " won") if (w is Array or w is Dictionary or (w and w == w)) else ""), ((J.s(b) + " thrown back") if (b is Array or b is Dictionary or (b and b == b)) else ""), ((J.s(f) + " fallen") if (f is Array or f is Dictionary or (f and f == f)) else "")], J.builtin("Boolean")), ", ")) + ".")

static func riftOpen():
	var _t1 = (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))))
	return (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), RIFT_LV) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func riftBest():
	var _t1 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func riftMul(n = null):
	return (1.0 + (J.n(RIFT_STEP) * (J.n(n) - 1.0)))

static func riftLvl(n = null):
	return J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.m_floor(J.div(J.n(n), 3.0)))

static func startRift(n = null):
	n = J.m_floor(J.n(n))
	if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) or not J.t(riftOpen())) or not (J.ge(n, 1.0) and J.le(n, J.add(riftBest(), 1.0)))) or not J.t(L_GameMap.mapCan("g5"))):
		return false
	L_GameMap.mapGo("g5")
	var di = J.m_floor((J.m_random() * J.n(L_GameData.GATE_N)))
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": di, "rift": n, "room": 0.0, "rooms": RIFT_ROOMS, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": di, "rift": n, "room": 0.0, "rooms": RIFT_ROOMS, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	L_GamePlayer.tally("riftRuns")
	L_GameRift.sigDive((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	J.fcall(L_GameRuns.log_, [(((("You tear the Rift open at depth " + J.s(n)) + ". The dead of the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + " wait beyond it.")])
	L_GameRuns.spawnRoom()
	return true

static func riftScale(list = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var n = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
	for e in J.iter(list):
		var a = L_GamePlayer.mobStats(5.0, (e.get("lvl") if e is Dictionary else J.g(e, "lvl")), 1.0, 1.0, false, false)
		var b = L_GamePlayer.mobStats((e.get("rankI") if e is Dictionary else J.g(e, "rankI")), (e.get("lvl") if e is Dictionary else J.g(e, "lvl")), 1.0, 1.0, false, false)
		var k = riftMul(n)
		var _t1 = J.m_round((J.div((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n((a.get("hp") if a is Dictionary else J.g(a, "hp")))), J.n((b.get("hp") if b is Dictionary else J.g(b, "hp")))) * J.n(k)))
		if e is Dictionary: e["hp"] = _t1
		else: J.sk(e, "hp", _t1)
		if e is Dictionary: e["maxHp"] = _t1
		else: J.sk(e, "maxHp", _t1)
		if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.div((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n((a.get("atk") if a is Dictionary else J.g(a, "atk")))), J.n((b.get("atk") if b is Dictionary else J.g(b, "atk")))) * J.n(k)))])
		else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.div((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n((a.get("atk") if a is Dictionary else J.g(a, "atk")))), J.n((b.get("atk") if b is Dictionary else J.g(b, "atk")))) * J.n(k)))]))
		if e is Dictionary: e["rankI"] = 5.0
		else: J.sk(e, "rankI", 5.0)
		if e is Dictionary: e["rift"] = true
		else: J.sk(e, "rift", true)
		pass

static func riftCleared(r = null):
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	var _o1 = (L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest"))
	var _t2 = J.n((_o1.get("clears") if _o1 is Dictionary else J.g(_o1, "clears")))
	if _o1 is Dictionary: _o1["clears"] = _t2 + 1.0
	else: J.sk(_o1, "clears", _t2 + 1.0)
	L_GamePlayer.tally("rifts")
	if L_GameData.S is Dictionary: L_GameData.S["rift"] = ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0})
	else: J.sk(L_GameData.S, "rift", ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0}))
	L_GameDeep.dpSigils()
	if J.gt((r.get("rift") if r is Dictionary else J.g(r, "rift")), J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best")):
		J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "best", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
		if r is Dictionary: r["riftRec"] = true
		else: J.sk(r, "riftRec", true)
		L_GameGateRules.recBest("rift", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
		var _f3 = func(d = null):
			var _t4 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
			return ((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), L_GameData.ABBEY)) if J.t((J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)) else (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4))
		var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f3)
		J.mc_push((r.get("loot") if r is Dictionary else J.g(r, "loot")), J.g(L_GameData.pick(pool), "id"))
		L_GamePlayer.moment((("Rift depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + " conquered"), "gold")
		pass
	if not J.t((r.get("hurt") if r is Dictionary else J.g(r, "hurt"))):
		L_GamePlayer.tally("flawless")
		pass
	L_GameGateRules.riftFast(r)
	L_GameRift.riftShardsPay(r)
	L_GameDeep.dpSigils()
	L_GameDeep.dpRiftVil(r)
	return J.m_round(((J.n(J.g((L_GameData.RK[5] if L_GameData.RK is Array and L_GameData.RK.size() > 5 else J.gi(L_GameData.RK, 5.0)), "clear")) * (1.0 + (0.15 * J.n((r.get("rift") if r is Dictionary else J.g(r, "rift")))))) * J.n(L_GameRift.riftRew())))

static func tipKind(t = null):
	var _t1 = ((t.get("k") if t is Dictionary else J.g(t, "k")) if J.t((t.get("k") if t is Dictionary else J.g(t, "k"))) else J.gi((J.gi(TIP_META, (t.get("id") if t is Dictionary else J.g(t, "id"))) if J.t(J.gi(TIP_META, (t.get("id") if t is Dictionary else J.g(t, "id")))) else []), 0.0))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "ctx")

static func tipCx(t = null):
	var _t1 = ((t.get("cx") if t is Dictionary else J.g(t, "cx")) if J.t((t.get("cx") if t is Dictionary else J.g(t, "cx"))) else J.gi((J.gi(TIP_META, (t.get("id") if t is Dictionary else J.g(t, "id"))) if J.t(J.gi(TIP_META, (t.get("id") if t is Dictionary else J.g(t, "id")))) else []), 1.0))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "basics")

static func tipPace():
	var p = (J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "pace") if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else (L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")))
	return (p if ((p is Array or p is Dictionary or (p and p == p)) and J.eq((p.get("d") if p is Dictionary else J.g(p, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "sys": 0.0})

static func currentTip():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) and J.t(J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")))):
		return null
	var _f1 = func(e = null):
		return J.eq((e.get("c") if e is Dictionary else J.g(e, "c")), "story")
	if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.mc_some((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events")) else []), _f1)):
		return null
	var sysFull = J.ge(J.g(tipPace(), "sys"), TIP_SYS_DAY)
	var _xs2 = J.exc_save()
	var _f3 = func(t = null):
		var _t4 = (not (J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) and J.t(J.gi((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), (t.get("id") if t is Dictionary else J.g(t, "id"))))))
		var _t5 = ((not ((sysFull is Array or sysFull is Dictionary or (sysFull and sysFull == sysFull)) and J.eq(tipKind(t), "sys"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		return (J.mcall(t, "when", []) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _t6 = J.mc_find(TIPS, _f3)
	return (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else null)

static func dismissTip(id = null):
	if L_GameData.S is Dictionary: L_GameData.S["tips"] = ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {})
	else: J.sk(L_GameData.S, "tips", ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {}))
	if J.t(J.gi((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), id)):
		return null
	J.si((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), id, 1.0)
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id)
	var t = J.mc_find(TIPS, _f1)
	if ((t is Array or t is Dictionary or (t and t == t)) and J.eq(tipKind(t), "sys")):
		var p = tipPace()
		var _o2 = p
		var _t3 = J.n((_o2.get("sys") if _o2 is Dictionary else J.g(_o2, "sys")))
		if _o2 is Dictionary: _o2["sys"] = _t3 + 1.0
		else: J.sk(_o2, "sys", _t3 + 1.0)
		J.sk((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "pace", p)
		pass

static var _RE0 = J.re("^The ", "")
static var _RE1 = J.re("^[AEIOU]", "i")
