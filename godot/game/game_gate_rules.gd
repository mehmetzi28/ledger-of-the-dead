# Translated from src/game-gate-rules.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameGateRules
extends RefCounted

static var BOSS_ABIL = null
static var GATE_ABIL = null
static var SUMMON_CAP = null
static var BULK_TIERS = null
static var DOTS = null
static var BLIGHT_HEAL = null
static var CONDS = null
static var SUNDER_MUL = null
static var HEX_MUL = null
static var HASTE_MUL = null
static var CHILL_MUL = null
static var ST_CH = null
static var VAN_SUNDER = null
static var MELEE = null
static var BACK_MELEE = null
static var COMBOS = null
static var FROSTBREAK = null
static var EVENT_CHANCE = null
static var EVENTS = null
static var STRAGGLER_BONUS = null
static var FAITH_EVENT = null
static var SHRINE_OTHER = null
static var CORPSE_CONDS = null
static var RIME_CH = null
static var CINDER_CH = null
static var CINDER_K = null
static var UNMARRED_K = null
static var STITCH_HP = null
static var STITCH_MAX = null
static var MODS = null
static var MOD_XP = null
static var MOD_GOLD = null
static var MOD_DROP = null
static var MOD_REWARD = null
static var OMENS = null
static var OMEN_NAT = null
static var OMEN_CHANCE = null
static var OMEN_RAISE = null
static var OMEN_BOSS_XP = null
static var ECLIPSE_SHADOW = null
static var ECLIPSE_CRIT = null
static var ECLIPSE_MISS = null
static var HARVEST_TRO = null
static var HARVEST_DUST = null
static var HARVEST_DUST_BOSS = null
static var IRON_DROP = null
static var IRON_ARMOR = null
static var STORM_REGEN = null
static var STORM_ATK = null
static var CURSE_GAP = null
static var VOLATILE_K = null
static var VOLATILE_CAP = null
static var HARD_ELITE = null
static var BRUTAL_PHASE = null
static var HEAT = null
static var DAMNED = null
static var DAMNED_FOE = null
static var CURSE_FOE = null
static var HIST_N = null
static var LIFE_KEYS = null
static var REC_NAME = null
static var REC_NUM = null
static var RIFT_BAND = null
static var TW_SPLIT = null
static var ELITE_ROOM = null
static var ELITE_DROP = null
static var ELITE_GOLD = null
static var REST_HEAL = null
static var DOORS = null
static var DOOR_TIP = null
static var SET_NAMES = null
static var SET_BONUS = null
static var USET = null
static var foeKnow = L_GameGateRules.foeKnow__f
static var orderHints = L_GameGateRules.orderHints__f

static func _top():
	BOSS_ABIL = J.data("game_gate_rules", "BOSS_ABIL")
	GATE_ABIL = ["swarm", "bonewall", "cinder", "hymn", "seedfall", "decree"]
	SUMMON_CAP = 4.0
	BULK_TIERS = [2.0, 3.0, 4.0]
	DOTS = {"poison": {"name": "Poisoned"}, "bleed": {"name": "Bleeding"}, "burn": {"name": "Burning"}, "blight": {"name": "Blighted"}}
	J.sk((DOTS.get("poison") if DOTS is Dictionary else J.g(DOTS, "poison")), "tip", "Venom eats HP at the end of each turn.")
	J.sk((DOTS.get("bleed") if DOTS is Dictionary else J.g(DOTS, "bleed")), "tip", "An open wound bleeds at the end of each turn.")
	J.sk((DOTS.get("burn") if DOTS is Dictionary else J.g(DOTS, "burn")), "tip", "Fire burns at the end of each turn.")
	J.sk((DOTS.get("blight") if DOTS is Dictionary else J.g(DOTS, "blight")), "tip", "Rot eats HP at the end of each turn and halves the healing received.")
	BLIGHT_HEAL = 0.5
	CONDS = J.data("game_gate_rules", "CONDS")
	SUNDER_MUL = 1.25
	HEX_MUL = 0.8
	HASTE_MUL = 0.5
	CHILL_MUL = 1.2
	ST_CH = J.div(1.0, 3.0)
	VAN_SUNDER = 0.1
	MELEE = {"vanguard": 1.0, "reaper": 1.0}
	BACK_MELEE = 0.5
	COMBOS = J.data("game_gate_rules", "COMBOS")
	FROSTBREAK = 1.5
	EVENT_CHANCE = 0.3
	var _f1 = func(k = null):
		return ((not J.eq(L_GamePantheon.faithOf(), "dis")) if J.t((k is String and k == "desecrate")) else (k is String and k == "desecrate"))
	EVENTS = {"shrine": {"name": "A blood shrine", "text": "Old blood crusts a stone basin. Feed it, and it sharpens every blow for the rest of this gate.", "opts": [["bleed", "Feed it 20% of your max HP"], ["pass", "Walk past"]]}, "pedlar": {"name": "A wandering pedlar", "text": "A hooded dead man rattles a tray of bottles and asks half the market price.", "opts": [["buy", "Buy"], ["pass", "Wave him off"]]}, "coffer": {"name": "A sealed coffer", "text": "An iron box, chained shut. It might hold gold and gear, or a trap.", "opts": [["open", "Force it open"], ["pass", "Leave it"]]}, "oldgods": J.data("game_gate_rules", "EVENTS.oldgods"), "defiled": J.data("game_gate_rules", "EVENTS.defiled"), "vshrine": J.data("game_gate_rules", "EVENTS.vshrine"), "ushrine": J.data("game_gate_rules", "EVENTS.ushrine"), "cshrine": J.data("game_gate_rules", "EVENTS.cshrine"), "godshrine": {"name": "Another god's shrine", "faith": "*", "text": "A shrine to a god you did not swear to. Its keeper is long dead, but the god is listening.", "opts": [["convert", "Convert to this god (keep half your devotion)"], ["desecrate", "Desecrate it (the Profane only: gold and 10 devotion)"], ["pass", "Walk past"]], "off": _f1}, "straggler": {"name": "A wounded straggler", "text": "One of the gate's dead drags itself away from the fight, broken.", "opts": [["raise", "Take it as it is (free raise, +25%)"], ["finish", "Finish it (bonus XP)"]]}}
	STRAGGLER_BONUS = 25.0
	FAITH_EVENT = 0.25
	SHRINE_OTHER = 0.3
	CORPSE_CONDS = J.data("game_gate_rules", "CORPSE_CONDS")
	RIME_CH = J.div(1.0, 3.0)
	CINDER_CH = J.div(1.0, 3.0)
	CINDER_K = 0.15
	UNMARRED_K = 0.15
	STITCH_HP = 0.25
	STITCH_MAX = 0.9
	MODS = J.data("game_gate_rules", "MODS")
	MOD_XP = 1.25
	MOD_GOLD = 2.0
	MOD_DROP = 1.5
	MOD_REWARD = "Foes +15% HP and attack. Double gold and trophies, +25% XP, +50% gear."
	OMENS = J.data("game_gate_rules", "OMENS")
	var _f2 = func(k_1 = null):
		return (not J.t(J.g(J.gi(OMENS, k_1), "god")))
	OMEN_NAT = J.mc_filter(J.call_static("Object", "keys", [OMENS]), _f2)
	OMEN_CHANCE = 0.25
	OMEN_RAISE = 10.0
	OMEN_BOSS_XP = 1.25
	ECLIPSE_SHADOW = 1.2
	ECLIPSE_CRIT = 0.1
	ECLIPSE_MISS = 0.1
	HARVEST_TRO = 0.25
	HARVEST_DUST = 0.25
	HARVEST_DUST_BOSS = 3.0
	IRON_DROP = 1.1
	IRON_ARMOR = 1.25
	STORM_REGEN = 0.2
	STORM_ATK = 1.25
	CURSE_GAP = 5.0
	VOLATILE_K = 0.3
	VOLATILE_CAP = 0.06
	HARD_ELITE = 2.0
	BRUTAL_PHASE = 0.65
	HEAT = [{"name": "Normal", "foe": 1.0, "xp": 1.0, "gold": 1.0, "drop": 1.0}, {"name": "Hard", "foe": 1.8, "xp": 1.2, "gold": 1.5, "drop": 1.3, "rule": "Elites appear twice as often."}, {"name": "Brutal", "foe": 2.5, "xp": 1.7, "gold": 2.2, "drop": 1.7, "rule": (("Bosses enter their second phase at " + J.s(J.m_round((J.n(BRUTAL_PHASE) * 100.0)))) + "% HP, and every foe in the front row carries an affix.")}, {"name": "Nightmare", "foe": 3.6, "xp": 2.3, "gold": 3.0, "drop": 2.2, "rule": "Every room holds at least one elite, and bosses start in their second phase."}]
	DAMNED = 1.3
	DAMNED_FOE = 1.5
	CURSE_FOE = 1.15
	HIST_N = 20.0
	LIFE_KEYS = ["runs", "clears", "deaths", "fled", "rooms", "kills", "xp", "gold", "items", "raised", "souls", "wn", "wt", "ct", "cn", "stk"]
	REC_NAME = J.data("game_gate_rules", "REC_NAME")
	REC_NUM = ["hit", "kills", "gold", "floor", "rift", "tw10", "streak", "taken", "mlv", "ftr", "held"]
	RIFT_BAND = 5.0
	TW_SPLIT = 10.0
	ELITE_ROOM = 1.25
	ELITE_DROP = 2.0
	ELITE_GOLD = 1.5
	REST_HEAL = 0.4
	DOORS = J.data("game_gate_rules", "DOORS")
	DOOR_TIP = {"swarm": (("At most " + J.s(SUMMON_CAP)) + " answer it in one fight"), "bonewall": "A shield holds at most 40% of a foe's HP", "seedfall": (("At most " + J.s(SUMMON_CAP)) + " sprout in one fight")}
	SET_NAMES = ["Scavenger's Kit", "Drowned Vigil", "Ember Rite", "Choir of Bones", "Ironbark", "Pale Court", "The Scribe's Regalia"]
	SET_BONUS = J.data("game_gate_rules", "SET_BONUS")
	USET = J.data("game_gate_rules", "USET")
	var _f3 = func(u = null, i = null):
		var _f4 = func(id = null):
			J.sk(J.gi(L_GameData.ITEM, id), "uset", i)
		return J.mc_forEach((u.get("ids") if u is Dictionary else J.g(u, "ids")), _f4)
	J.mc_forEach(USET, _f3)

static func giveAbility(e = null, id = null, faster = null):
	for k in J.iter(["kit", "kitIx", "mvN", "twist", "imm", "res", "edictT"]):
		J.del(e, k)
		pass
	if e is Dictionary: e["abil"] = id
	else: J.sk(e, "abil", id)
	if e is Dictionary: e["abilT"] = (J.n(J.g(J.gi(BOSS_ABIL, id), "every")) - J.n((faster if (faster is Array or faster is Dictionary or (faster and faster == faster)) else 0.0)))
	else: J.sk(e, "abilT", (J.n(J.g(J.gi(BOSS_ABIL, id), "every")) - J.n((faster if (faster is Array or faster is Dictionary or (faster and faster == faster)) else 0.0))))
	if e is Dictionary: e["summoned"] = 0.0
	else: J.sk(e, "summoned", 0.0)
	if e is Dictionary: e["fast"] = (faster if (faster is Array or faster is Dictionary or (faster and faster == faster)) else 0.0)
	else: J.sk(e, "fast", (faster if (faster is Array or faster is Dictionary or (faster and faster == faster)) else 0.0))

static func bossTurn(e = null):
	if not J.t(J.gi(BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil")))):
		return false
		pass
	var _f1 = func(mv = null):
		return J.m_max_v([2.0, ((J.n(J.g(J.gi(BOSS_ABIL, mv), "every")) - J.n(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0))) - (1.0 if J.eq(omen(), "ashfall") else 0.0))])
	var gap = _f1
	if J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))):
		var mv_1 = ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
		if e is Dictionary: e["charging"] = false
		else: J.sk(e, "charging", false)
		if e is Dictionary: e["move"] = null
		else: J.sk(e, "move", null)
		L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv_1, "w": 1.0}
		fireAbility(e, mv_1)
		L_GameResearch.rsDoctrineDone()
		L_GameRuns.BLOW = null
		if (J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))) and (not (mv_1 is String and mv_1 == "sunder"))):
			L_GameBossKits.nextMove(e)
			pass
		if e is Dictionary: e["abilT"] = J.fcall(gap, [mv_1])
		else: J.sk(e, "abilT", J.fcall(gap, [mv_1]))
		return true
		pass
	var _o2 = e
	var _t3 = J.n((_o2.get("abilT") if _o2 is Dictionary else J.g(_o2, "abilT")))
	if _o2 is Dictionary: _o2["abilT"] = _t3 + -1.0
	else: J.sk(_o2, "abilT", _t3 + -1.0)
	if ((_t3 + -1.0) > 0.0):
		return false
		pass
	var mv_2 = sigMove(e)
	var A_ = J.gi(BOSS_ABIL, mv_2)
	if (J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2"))) and not J.t((e.get("twist") if e is Dictionary else J.g(e, "twist")))):
		if e is Dictionary: e["alt"] = (not J.t((e.get("alt") if e is Dictionary else J.g(e, "alt"))))
		else: J.sk(e, "alt", (not J.t((e.get("alt") if e is Dictionary else J.g(e, "alt")))))
		pass
	if (J.t((A_.get("warn") if A_ is Dictionary else J.g(A_, "warn"))) or J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))):
		if e is Dictionary: e["charging"] = true
		else: J.sk(e, "charging", true)
		if e is Dictionary: e["move"] = mv_2
		else: J.sk(e, "move", mv_2)
		if (mv_2 is String and mv_2 == "block"):
			L_GameBossKits.blockTarget(e)
			pass
		if (mv_2 is String and mv_2 == "edict"):
			var m = L_GameBossKits.edictTarget(e)
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " raises the Edict of Ash against ") + J.s(((m.get("nick") if m is Dictionary else J.g(m, "nick")) if (m is Array or m is Dictionary or (m and m == m)) else "no one"))) + "!"), "bad"])
			pass
		J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " gathers itself for ") + J.s((A_.get("name") if A_ is Dictionary else J.g(A_, "name")))) + "! ") + J.s((A_.get("desc") if A_ is Dictionary else J.g(A_, "desc")))), "bad"])
		J.fcall(L_Scenes.sfx, ["warn"])
		L_Fx.fxe("charge", e)
		return true
		pass
	L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv_2}
	fireAbility(e, mv_2)
	L_GameRuns.BLOW = null
	if J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))):
		L_GameBossKits.nextMove(e)
		pass
	if e is Dictionary: e["abilT"] = J.fcall(gap, [mv_2])
	else: J.sk(e, "abilT", J.fcall(gap, [mv_2]))
	return true

static func chargeInfo(e = null):
	if ((not (e is Array or e is Dictionary or (e and e == e)) or not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))) or J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		return null
		pass
	var mv = ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
	var A_ = J.gi(BOSS_ABIL, mv)
	if not (A_ is Array or A_ is Dictionary or (A_ and A_ == A_)):
		return null
		pass
	if (mv is String and mv == "sunder"):
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": "Taunt it onto a vanguard, or freeze it", "ans": ["vanguard", "chill", "striker"]}
		pass
	if (mv is String and mv == "edict"):
		var _f1 = func(x = null):
			return J.eq(L_GameRuns.fxKey(x), (e.get("edictT") if e is Dictionary else J.g(e, "edictT")))
		var m = (J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " is named. ") if (m is Array or m is Dictionary or (m and m == m)) else "") + "Guard, Taunt onto another vanguard, or freeze it"), "ans": ["guard", "vanguard", "chill", "striker"]}
		pass
	if ((((((mv is String and mv == "lance") or (mv is String and mv == "called")) or (mv is String and mv == "plague")) or (mv is String and mv == "breath")) or (mv is String and mv == "nothing")) or (mv is String and mv == "writename")):
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": "Ward or freeze it", "ans": ["ward", "chill", "striker"]}
		pass
	if (mv is String and mv == "devour"):
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": "Guard, or freeze it", "ans": ["guard", "chill", "striker"]}
		pass
	if (mv is String and mv == "block"):
		var _f2 = func(x_1 = null):
			return J.eq(L_GameRuns.fxKey(x_1), (e.get("blockT") if e is Dictionary else J.g(e, "blockT")))
		var m_1 = (J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": (((J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + " is marked. ") if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)) else "") + "Mend it over 40% HP, or freeze it"), "ans": ["mend", "chill", "striker"]}
		pass
	if ((mv is String and mv == "cinder") or (mv is String and mv == "decree")):
		return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": "Ward or freeze it", "ans": ["ward", "chill", "striker"]}
		pass
	return {"mv": mv, "name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "hint": "Freeze it or Focus-crit it", "ans": ["chill", "striker"]}

static func summonAdd(e = null, kind = null, role = null):
	if (J.ge((e.get("summoned") if e is Dictionary else J.g(e, "summoned")), SUMMON_CAP) or (J.length_(L_GameRuns.liveFoes()) >= 5.0)):
		return null
		pass
	var _f1 = func():
		var a = (L_GameData.makeTowerEnemy((e.get("tw") if e is Dictionary else J.g(e, "tw")), false, (-1.0)) if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else L_GameRuns.makeEnemy((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift")) else (e.get("rankI") if e is Dictionary else J.g(e, "rankI"))), J.m_max_v([1.0, (J.n((e.get("lvl") if e is Dictionary else J.g(e, "lvl"))) - 2.0)]), false))
		if (kind is Array or kind is Dictionary or (kind and kind == kind)):
			setKind(a, kind)
			pass
		if (role is Array or role is Dictionary or (role and role == role)):
			if a is Dictionary: a["role"] = role
			else: J.sk(a, "role", role)
			pass
		return a
	var mk = _f1
	var _f2 = func(x = null):
		return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "mender")
	var hasMender = J.mc_some(L_GameRuns.liveFoes(), _f2)
	var a_1 = J.fcall(mk, [])
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not (((J.lt(i, 30.0) and (hasMender is Array or hasMender is Dictionary or (hasMender and hasMender == hasMender))) and J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "mender"))):
			break
		a_1 = J.fcall(mk, [])
		pass
	if ((hasMender is Array or hasMender is Dictionary or (hasMender and hasMender == hasMender)) and J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "mender")):
		return null
		pass
	if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))):
		L_GameData.foeScale([a_1], (L_GameData.TW.get("foeAtk") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "foeAtk")))
		pass
	else:
		L_GameData.foeScale([a_1], foeAtkMul(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di")))
		bulwark([a_1])
		L_GameSkillsMarket.riftScale([a_1])
		heatScale([a_1])
		pass
	L_GamePhasesTown.affixAll([a_1])
	foeRise([a_1])
	var _o4 = e
	var _t5 = J.n((_o4.get("summoned") if _o4 is Dictionary else J.g(_o4, "summoned")))
	if _o4 is Dictionary: _o4["summoned"] = _t5 + 1.0
	else: J.sk(_o4, "summoned", _t5 + 1.0)
	J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), a_1)
	return a_1

static func setKind(a = null, kind = null):
	for D_ in J.iter(L_GameData.DUNGEONS):
		var _f1 = func(m = null):
			return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), kind)
		var t = J.mc_find((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f1)
		if not (t is Array or t is Dictionary or (t and t == t)):
			continue
			pass
		var s = L_GamePlayer.mobStats((a.get("rankI") if a is Dictionary else J.g(a, "rankI")), (a.get("lvl") if a is Dictionary else J.g(a, "lvl")), (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), false, (a.get("elite") if a is Dictionary else J.g(a, "elite")))
		if a is Dictionary: a["name"] = (((J.s(J.gi(J.mc_split((a.get("name") if a is Dictionary else J.g(a, "name")), " "), 0.0)) + " ") if J.t((a.get("elite") if a is Dictionary else J.g(a, "elite"))) else "") + J.s((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))))
		else: J.sk(a, "name", (((J.s(J.gi(J.mc_split((a.get("name") if a is Dictionary else J.g(a, "name")), " "), 0.0)) + " ") if J.t((a.get("elite") if a is Dictionary else J.g(a, "elite"))) else "") + J.s((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))))
		if a is Dictionary: a["base"] = (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))
		else: J.sk(a, "base", (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))
		if a is Dictionary: a["role"] = (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0))
		else: J.sk(a, "role", (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)))
		if a is Dictionary: a["hf"] = (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0))
		else: J.sk(a, "hf", (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)))
		if a is Dictionary: a["af"] = (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))
		else: J.sk(a, "af", (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)))
		var _t2 = (s.get("hp") if s is Dictionary else J.g(s, "hp"))
		if a is Dictionary: a["hp"] = _t2
		else: J.sk(a, "hp", _t2)
		if a is Dictionary: a["maxHp"] = _t2
		else: J.sk(a, "maxHp", _t2)
		if a is Dictionary: a["atk"] = (s.get("atk") if s is Dictionary else J.g(s, "atk"))
		else: J.sk(a, "atk", (s.get("atk") if s is Dictionary else J.g(s, "atk")))
		return a
		pass
	return a

static func fireAbility(e = null, mv = null):
	mv = (mv if (mv is Array or mv is Dictionary or (mv and mv == mv)) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
	if J.t(L_GameSiege2.wardStone(e, mv)):
		return null
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var A_ = J.gi(BOSS_ABIL, mv)
	var foes = L_GameRuns.liveFoes()
	if (mv is String and mv == "swarm"):
		var got = J.mc_filter(J.mc_concat([summonAdd(e), summonAdd(e)], ([summonAdd(e)] if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "crown") else [])), J.builtin("Boolean"))
		if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "crown"):
			var _f1 = func(a = null):
				if a is Dictionary: a["kitO"] = "pack"
				else: J.sk(a, "kitO", "pack")
			J.mc_forEach(got, _f1)
			pass
		var _f2 = func(x = null):
			return (x.get("name") if x is Dictionary else J.g(x, "name"))
		J.fcall(L_GameRuns.log_, [((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " uses ") + J.s((A_.get("name") if A_ is Dictionary else J.g(A_, "name")))) + ": ") + J.mc_join(J.mc_map(got, _f2), " and ")) + " join the fight.") if J.t((float(got.size()) if got is Array else J.length_(got))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " calls, but nothing more answers.")), "bad"])
		pass
	else:
		if (mv is String and mv == "bonewall"):
			var _f3 = func(f = null):
				if f is Dictionary: f["shield"] = J.m_min_v([J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * 0.4)), J.add(((f.get("shield") if f is Dictionary else J.g(f, "shield")) if J.t((f.get("shield") if f is Dictionary else J.g(f, "shield"))) else 0.0), J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * 0.2)))])
				else: J.sk(f, "shield", J.m_min_v([J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * 0.4)), J.add(((f.get("shield") if f is Dictionary else J.g(f, "shield")) if J.t((f.get("shield") if f is Dictionary else J.g(f, "shield"))) else 0.0), J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * 0.2)))]))
				L_Fx.fxe("ward", f)
			J.mc_forEach(foes, _f3)
			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " raises a Bone Wall. Every foe is shielded."), "bad"])
			pass
		else:
			if (mv is String and mv == "cinder"):
				var tot = [null]
				tot[0] = 0.0
				var _f4 = func(a_1 = null):
					return J.gt((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0)
				var _f5 = func(a_2 = null):
					var d = J.fcall(L_GameRuns.hit, [((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * (0.45 if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else 0.7)) * J.n(L_GameData.enrage(e)))])
					L_GameRuns.hurtAlly(a_2, d, "fire")
					L_Fx.fxe("hurt", a_2, {"fire": 1.0})
					addDot(a_2, "burn", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.15), 2.0)
					tot[0] = J.add(tot[0], d)
					if (J.le((a_2.get("hp") if a_2 is Dictionary else J.g(a_2, "hp")), 0.0) and (not J.eq((a_2.get("id") if a_2 is Dictionary else J.g(a_2, "id")), "p"))):
						J.fcall(L_GameRuns.log_, [(J.s((a_2.get("nick") if a_2 is Dictionary else J.g(a_2, "nick"))) + " is down."), "bad"])
						pass
				J.mc_forEach(J.mc_filter(L_GameRuns.allies(), _f4), _f5)
				J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " unleashes a Cinder Wave for ") + J.s(tot[0])) + " damage across your side."), "bad"])
				pass
			else:
				if (mv is String and mv == "hymn"):
					if r is Dictionary: r["silence"] = L_GamePantheon.silenceT(3.0)
					else: J.sk(r, "silence", L_GamePantheon.silenceT(3.0))
					var _f6 = func(f_1 = null):
						if f_1 is Dictionary: f_1["hp"] = J.m_min_v([(f_1.get("maxHp") if f_1 is Dictionary else J.g(f_1, "maxHp")), J.add((f_1.get("hp") if f_1 is Dictionary else J.g(f_1, "hp")), J.m_round((J.n((f_1.get("maxHp") if f_1 is Dictionary else J.g(f_1, "maxHp"))) * 0.1)))])
						else: J.sk(f_1, "hp", J.m_min_v([(f_1.get("maxHp") if f_1 is Dictionary else J.g(f_1, "maxHp")), J.add((f_1.get("hp") if f_1 is Dictionary else J.g(f_1, "hp")), J.m_round((J.n((f_1.get("maxHp") if f_1 is Dictionary else J.g(f_1, "maxHp"))) * 0.1)))]))
					J.mc_forEach(foes, _f6)
					J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sings the Hymn of Silence. Your skills are silenced for 2 turns and every foe mends."), "bad"])
					pass
				else:
					if (mv is String and mv == "seedfall"):
						var _f7 = func(f_2 = null):
							if f_2 is Dictionary: f_2["hp"] = J.m_min_v([(f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp")), J.add((f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp")), J.m_round((J.n((f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp"))) * 0.15)))])
							else: J.sk(f_2, "hp", J.m_min_v([(f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp")), J.add((f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp")), J.m_round((J.n((f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp"))) * 0.15)))]))
						J.mc_forEach(foes, _f7)
						var a_3 = summonAdd(e)
						if ((a_3 is Array or a_3 is Dictionary or (a_3 and a_3 == a_3)) and J.t((e.get("kit") if e is Dictionary else J.g(e, "kit")))):
							if a_3 is Dictionary: a_3["seed"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
							else: J.sk(a_3, "seed", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
							pass
						J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " scatters Seedfall. Every foe mends") + (((" and " + J.s((a_3.get("name") if a_3 is Dictionary else J.g(a_3, "name")))) + " sprouts from the ground") if (a_3 is Array or a_3 is Dictionary or (a_3 and a_3 == a_3)) else "")) + "."), "bad"])
						pass
					else:
						if (mv is String and mv == "decree"):
							var d_1 = J.m_round(((J.n(L_GamePlayer.pMax()) * 0.45) * J.n(L_GameData.enrage(e))))
							L_GameRuns.hurtAlly(P_, d_1)
							L_Fx.fxe("hurt", P_, {"crit": 1.0})
							J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " speaks a Royal Decree. It strikes you for ") + J.s(d_1)) + "."), "bad"])
							pass
						else:
							if J.t(L_GameBossKits.fireKitMove(e, mv)):
								pass
							else:
								if (mv is String and mv == "sunder"):
									var _f8 = func(m = null):
										return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "vanguard")) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "vanguard"))
									var v = (J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f8) if J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0) else [])
									if J.t((float(v.size()) if v is Array else J.length_(v))):
										var t = L_GameData.pick(v)
										var d_2 = J.fcall(L_GameRuns.hit, [((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 2.2) * J.n(L_GameData.enrage(e)))])
										L_GameRuns.hurtAlly(t, d_2)
										L_Fx.fxe("hurt", t, {"crit": 1.0})
										J.fcall(L_GameRuns.log_, [((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " brings down a Sundering Blow, but ") + J.s((t.get("nick") if t is Dictionary else J.g(t, "nick")))) + " takes it for you: ") + J.s(d_2)) + " damage.") + (((" " + J.s((t.get("nick") if t is Dictionary else J.g(t, "nick")))) + " is down.") if J.le((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0) else "")), "bad"])
										addSt(t, "sundered", 2.0)
										pass
									else:
										var d_3 = J.m_round(((J.n(L_GamePlayer.pMax()) * 0.35) * J.n(L_GameData.enrage(e))))
										L_GameRuns.hurtAlly(P_, d_3)
										L_Fx.fxe("hurt", P_, {"crit": 1.0})
										J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " brings down a Sundering Blow on you for ") + J.s(d_3)) + "."), "bad"])
										addSt(P_, "sundered", 2.0)
										pass
									pass
	J.fcall(L_Scenes.sfx, ["boss"])

static func playerFalls():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var lim = (2.0 if J.t(L_GameData.hasFlag("deathless")) else (1.0 if J.t(L_GameData.hasFlag("undying")) else 0.0))
	if J.lt(((r.get("revives") if r is Dictionary else J.g(r, "revives")) if J.t((r.get("revives") if r is Dictionary else J.g(r, "revives"))) else 0.0), lim):
		if r is Dictionary: r["revives"] = J.add(((r.get("revives") if r is Dictionary else J.g(r, "revives")) if J.t((r.get("revives") if r is Dictionary else J.g(r, "revives"))) else 0.0), 1.0)
		else: J.sk(r, "revives", J.add(((r.get("revives") if r is Dictionary else J.g(r, "revives")) if J.t((r.get("revives") if r is Dictionary else J.g(r, "revives"))) else 0.0), 1.0))
		if P_ is Dictionary: P_["hp"] = J.m_round((J.n(L_GamePlayer.pMax()) * (0.5 if J.t(L_GameData.hasFlag("deathless")) else 0.3)))
		else: J.sk(P_, "hp", J.m_round((J.n(L_GamePlayer.pMax()) * (0.5 if J.t(L_GameData.hasFlag("deathless")) else 0.3))))
		J.fcall(L_GameRuns.log_, [(("Your armor refuses to break. You rise at " + J.s((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")))) + " HP."), "ok"])
		return false
		pass
	if ((J.t(L_GamePantheon.blessed("hon")) and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("grace") if r is Dictionary else J.g(r, "grace")))):
		if r is Dictionary: r["grace"] = true
		else: J.sk(r, "grace", true)
		if P_ is Dictionary: P_["hp"] = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GamePantheon.GRACE_HP)))])
		else: J.sk(P_, "hp", J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GamePantheon.GRACE_HP)))]))
		L_GamePlayer.tally("graced")
		J.fcall(L_GameRuns.log_, [(("The Old Gods will not let you fall. You rise at " + J.s((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")))) + " HP."), "story"])
		L_GamePlayer.moment("Grace", "gold")
		return false
		pass
	if J.t(L_GameBrew.brewFall()):
		return false
		pass
	if J.t(L_GameAppr.apprGuard()):
		return false
		pass
	if J.t(L_GamePhyl.phylDoor()):
		return false
		pass
	L_GameRuns.defeat()
	return true

static func sellItem(u = null):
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
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	if (J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) or J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))):
		return 0.0
		pass
	J.mc_splice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), i, 1.0)
	var g = L_GameSkillsMarket.sellValue(it)
	var _o2 = L_GameData.S
	var _t3 = J.add(J.g(_o2, "gold"), g)
	J.sk_acc(_o2, "gold", _t3)
	L_GamePlayer.tally("soldItems")
	J.fcall(L_Scenes.sfx, ["coin"])
	return g

static func isJunk(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var _t1 = ((not J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))) if J.t(((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t((not not (d is Array or d is Dictionary or (d and d == d)))) else (not not (d is Array or d is Dictionary or (d and d == d))))) else ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t((not not (d is Array or d is Dictionary or (d and d == d)))) else (not not (d is Array or d is Dictionary or (d and d == d)))))
	return (J.le((d.get("tier") if d is Dictionary else J.g(d, "tier")), 1.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func tierLot(t = null):
	var _f1 = func(it = null):
		var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
		var _t2 = ((not J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))) if J.t(((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t((not not (d is Array or d is Dictionary or (d and d == d)))) else (not not (d is Array or d is Dictionary or (d and d == d))))) else ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t((not not (d is Array or d is Dictionary or (d and d == d)))) else (not not (d is Array or d is Dictionary or (d and d == d)))))
		return (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), t) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f1)

static func sellTier(t = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.mc_includes(BULK_TIERS, t)):
		return null
		pass
	var list = tierLot(t)
	var g = 0.0
	for it in J.iter(list):
		g = J.add(g, sellItem((it.get("u") if it is Dictionary else J.g(it, "u"))))
		pass
	return {"n": (float(list.size()) if list is Array else J.length_(list)), "g": g}

static func sellJunk():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return null
		pass
	var list = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.fv(isJunk))
	var g = 0.0
	for it in J.iter(list):
		g = J.add(g, sellItem((it.get("u") if it is Dictionary else J.g(it, "u"))))
		pass
	return {"n": (float(list.size()) if list is Array else J.length_(list)), "g": g}

static func addDot(u = null, k = null, d = null, t = null):
	d = J.m_round(L_GameForge.hfPoison(u, k, d))
	if (((((J.lt(d, 1.0) or not J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) or J.t(L_GamePhasesTown.hasAff(u, "warded"))) or J.t(L_GameSkillsMarket.hasTrait(u, "warded"))) or ((k is String and k == "burn") and J.t(L_GameSkillsMarket.hasTrait(u, "cinderborn")))) or ((k is String and k == "poison") and J.t((u.get("noPoison") if u is Dictionary else J.g(u, "noPoison"))))):
		return null
		pass
	if (k is String and k == "burn"):
		t = J.add(t, L_GameWx.wxBurn())
		pass
	t = J.add(t, L_GameScars.scarDotT(u, k))
	if u is Dictionary: u["dots"] = ((u.get("dots") if u is Dictionary else J.g(u, "dots")) if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))) else {})
	else: J.sk(u, "dots", ((u.get("dots") if u is Dictionary else J.g(u, "dots")) if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))) else {}))
	var o = J.gi((u.get("dots") if u is Dictionary else J.g(u, "dots")), k)
	J.si((u.get("dots") if u is Dictionary else J.g(u, "dots")), k, ({"d": J.m_max_v([(o.get("d") if o is Dictionary else J.g(o, "d")), d]), "t": J.m_max_v([(o.get("t") if o is Dictionary else J.g(o, "t")), t])} if (o is Array or o is Dictionary or (o and o == o)) else {"d": d, "t": t}))

static func clearDots(u = null):
	if (u is Array or u is Dictionary or (u and u == u)):
		J.del(u, "dots")
		pass

static func blightK(u = null):
	return (BLIGHT_HEAL if (((u is Array or u is Dictionary or (u and u == u)) and J.t((u.get("dots") if u is Dictionary else J.g(u, "dots")))) and J.t(J.g((u.get("dots") if u is Dictionary else J.g(u, "dots")), "blight"))) else 1.0)

static func addSt(u = null, k = null, t = null):
	if (((not (u is Array or u is Dictionary or (u and u == u)) or not J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) or not J.t(J.gi(CONDS, k))) or J.t(L_GameSkillsMarket.stImmune(u, k))):
		return false
		pass
	if u is Dictionary: u["st"] = ((u.get("st") if u is Dictionary else J.g(u, "st")) if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))) else {})
	else: J.sk(u, "st", ((u.get("st") if u is Dictionary else J.g(u, "st")) if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))) else {}))
	J.si((u.get("st") if u is Dictionary else J.g(u, "st")), k, J.m_max_v([(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k) if J.t(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k)) else 0.0), t]))
	return true

static func hasSt(u = null, k = null):
	return (not not (((u is Array or u is Dictionary or (u and u == u)) and J.t((u.get("st") if u is Dictionary else J.g(u, "st")))) and J.gt(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k), 0.0)))

static func hexK(u = null):
	return (HEX_MUL if J.t(hasSt(u, "hexed")) else 1.0)

static func clearSt(u = null):
	if (u is Array or u is Dictionary or (u and u == u)):
		J.del(u, "st")
		pass

static func clearAll(u = null):
	clearDots(u)
	clearSt(u)
	if (u is Array or u is Dictionary or (u and u == u)):
		J.del(u, "mw")
		J.del(u, "wmk")
		J.del(u, "lock")
		J.del(u, "root")
		J.del(u, "unw")
		J.del(u, "read")
		J.del(u, "readBy")
		if ((u.get("prow") if u is Dictionary else J.g(u, "prow")) != null):
			if J.t((u.get("prow") if u is Dictionary else J.g(u, "prow"))):
				if u is Dictionary: u["row"] = (u.get("prow") if u is Dictionary else J.g(u, "prow"))
				else: J.sk(u, "row", (u.get("prow") if u is Dictionary else J.g(u, "prow")))
				pass
			else:
				J.del(u, "row")
				pass
			J.del(u, "prow")
			pass
		pass

static func tickSt():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
		pass
	for u in J.iter(J.mc_concat((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), L_GameRuns.allies())):
		if not J.t((u.get("st") if u is Dictionary else J.g(u, "st"))):
			continue
			pass
		for k in J.iter(J.call_static("Object", "keys", [(u.get("st") if u is Dictionary else J.g(u, "st"))])):
			var _o1 = (u.get("st") if u is Dictionary else J.g(u, "st"))
			var _k2 = k
			var _t3 = J.n(J.gi(_o1, _k2))
			J.si(_o1, _k2, _t3 + -1.0)
			if ((_t3 + -1.0) <= 0.0):
				J.del((u.get("st") if u is Dictionary else J.g(u, "st")), k)
				pass
			pass
		if not J.t(J.length_(J.call_static("Object", "keys", [(u.get("st") if u is Dictionary else J.g(u, "st"))]))):
			J.del(u, "st")
			pass
		pass

static func foeTarget(alive = null):
	var _f1 = func(a = null):
		return (5.0 if J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), "vanguard") else 2.0)
	var w = J.mc_map(alive, _f1)
	var _f2 = func(x = null, y = null):
		return J.add(x, y)
	var roll = (J.m_random() * J.n(J.mc_reduce(w, _f2, 0.0)))
	var tg = (alive[0] if alive is Array and alive.size() > 0 else J.gi(alive, 0.0))
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not (J.lt(i, (float(alive.size()) if alive is Array else J.length_(alive)))):
			break
		roll = (J.n(roll) - J.n(J.gi(w, i)))
		if J.le(roll, 0.0):
			tg = J.gi(alive, i)
			break
			pass
		pass
	return tg

static func rowOf0(u = null):
	return (("f" if J.t(L_GamePhyl.formFront()) else "b") if J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p") else (("f" if (((J.t((u.get("boss") if u is Dictionary else J.g(u, "boss"))) or J.t((u.get("rival") if u is Dictionary else J.g(u, "rival")))) or J.t(J.gi(MELEE, (u.get("role") if u is Dictionary else J.g(u, "role"))))) and not J.t(L_GameKits.kitBack(u))) else "b") if ((u.get("id") if u is Dictionary else J.g(u, "id")) != null) else ("f" if J.t((u.get("wall") if u is Dictionary else J.g(u, "wall"))) else ((u.get("fly") if u is Dictionary else J.g(u, "fly")) if J.t((u.get("fly") if u is Dictionary else J.g(u, "fly"))) else ((u.get("row") if u is Dictionary else J.g(u, "row")) if (J.eq((u.get("row") if u is Dictionary else J.g(u, "row")), "f") or J.eq((u.get("row") if u is Dictionary else J.g(u, "row")), "b")) else ("f" if J.t(J.gi(MELEE, (u.get("role") if u is Dictionary else J.g(u, "role")))) else "b"))))))

static func rowOf(u = null):
	var w = rowOf0(u)
	return (("b" if (w is String and w == "f") else "f") if J.t(L_GameRift.guardFold(u)) else w)

static func rowK(m = null):
	return (BACK_MELEE if (J.t(J.gi(MELEE, (m.get("role") if m is Dictionary else J.g(m, "role")))) and J.eq(rowOf(m), "b")) else 1.0)

static func frontOf(L_ = null):
	var _f1 = func(u = null):
		return (J.eq(rowOf(u), "f") if J.t(J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) else J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0))
	return J.mc_filter(L_, _f1)

static func foeReach(e = null, alive = null):
	var t = tauntPool(alive)
	if (((not J.eq(t, alive)) or not J.t(J.gi(MELEE, (e.get("role") if e is Dictionary else J.g(e, "role"))))) or J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))):
		return t
		pass
	var f = frontOf(alive)
	return (f if J.t((float(f.size()) if f is Array else J.length_(f))) else alive)

static func minionTarget(m = null):
	var t = L_GameAbbey.abbeyTarget(m, L_GameRuns.currentTarget())
	if ((not (t is Array or t is Dictionary or (t and t == t)) or not J.t(J.gi(MELEE, (m.get("role") if m is Dictionary else J.g(m, "role"))))) or J.eq(rowOf(t), "f")):
		return t
		pass
	var _f1 = func(a = null, b = null):
		return (J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))))
	var _t2 = J.gi(J.mc_sort(frontOf(L_GameRuns.liveFoes()), _f1), 0.0)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else t)

static func setRow(uid = null):
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
		return null
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	if ((m is Array or m is Dictionary or (m and m == m)) and not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))):
		if m is Dictionary: m["row"] = ("b" if J.eq(rowOf(m), "f") else "f")
		else: J.sk(m, "row", ("b" if J.eq(rowOf(m), "f") else "f"))
		pass

static func tauntPool(alive = null):
	var hp = L_GameArmy.holdPool(alive)
	if (hp is Array or hp is Dictionary or (hp and hp == hp)):
		return hp
		pass
	if J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0):
		var _f1 = func(a = null):
			return ((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) if J.t(J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), "vanguard")) else J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), "vanguard"))
		var v = J.mc_filter(alive, _f1)
		if J.t((float(v.size()) if v is Array else J.length_(v))):
			return v
			pass
		pass
	return alive

static func mendTarget():
	var _f1 = func(x = null):
		return J.lt((x.get("hp") if x is Dictionary else J.g(x, "hp")), (J.n((x.get("maxHp") if x is Dictionary else J.g(x, "maxHp"))) * 0.7))
	var _f2 = func(a = null, b = null):
		return (J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
	return J.gi(J.mc_sort(J.mc_filter(L_GameRuns.liveFoes(), _f1), _f2), 0.0)

static func rollIntent(e = null, k = null):
	k = (k if (k is Array or k is Dictionary or (k and k == k)) else "it")
	var alive = J.mc_filter(L_GameRuns.allies(), J.fv(L_GameBossKits.hittable))
	if not J.t((float(alive.size()) if alive is Array else J.length_(alive))):
		J.si(e, k, null)
		return null
		pass
	var T_ = J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), (1.0 if (k is String and k == "it2") else 0.0))
	var ki = L_GameKits.kitIntent(e, k, T_, alive)
	if ((ki is Array or ki is Dictionary or (ki and ki == ki)) and J.t((ki.get("k") if ki is Dictionary else J.g(ki, "k")))):
		J.si(e, k, ki)
		return ki
		pass
	if J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender"):
		var h = mendTarget()
		if (h is Array or h is Dictionary or (h and h == h)):
			var _t1 = {"k": "heal", "t": (h.get("id") if h is Dictionary else J.g(h, "id"))}
			J.si(e, k, _t1)
			return _t1
			pass
		pass
	var reach = foeReach(e, alive)
	var taunted = (not J.eq(tauntPool(alive), alive))
	var mk = markedFor(T_, reach)
	var tg = (mk if (mk is Array or mk is Dictionary or (mk and mk == mk)) else foeTarget(reach))
	if (((ki is Array or ki is Dictionary or (ki and ki == ki)) and J.t((ki.get("amb") if ki is Dictionary else J.g(ki, "amb")))) and not (taunted is Array or taunted is Dictionary or (taunted and taunted == taunted))):
		var _f2 = func(a = null):
			return (J.eq(rowOf(a), "b") if J.t((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))) else (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")))
		var back = J.mc_filter(alive, _f2)
		tg = (L_GameData.pick(back) if J.t((float(back.size()) if back is Array else J.length_(back))) else (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))
		pass
	var bw = (null if ((ki is Array or ki is Dictionary or (ki and ki == ki)) and J.t((ki.get("amb") if ki is Dictionary else J.g(ki, "amb")))) else L_GameSkillsMarket.bulwarkFor(tg, reach))
	var _t3 = ({"k": "atk", "t": L_GameRuns.fxKey(bw), "bw": 1.0} if (bw is Array or bw is Dictionary or (bw and bw == bw)) else {"k": "atk", "t": L_GameRuns.fxKey(tg)})
	J.si(e, k, _t3)
	var it = _t3
	if ((ki is Array or ki is Dictionary or (ki and ki == ki)) and J.t((ki.get("amb") if ki is Dictionary else J.g(ki, "amb")))):
		if it is Dictionary: it["amb"] = 1.0
		else: J.sk(it, "amb", 1.0)
		pass
	if ((ki is Array or ki is Dictionary or (ki and ki == ki)) and J.t((ki.get("sf") if ki is Dictionary else J.g(ki, "sf")))):
		if it is Dictionary: it["sf"] = 1.0
		else: J.sk(it, "sf", 1.0)
		pass
	if (mk is Array or mk is Dictionary or (mk and mk == mk)):
		if it is Dictionary: it["mk"] = 1.0
		else: J.sk(it, "mk", 1.0)
		pass
	if (taunted is Array or taunted is Dictionary or (taunted and taunted == taunted)):
		if it is Dictionary: it["tn"] = 1.0
		else: J.sk(it, "tn", 1.0)
		pass
	return it

static func markedFor(T_ = null, reach = null):
	var m = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk")
	if ((not (m is Array or m is Dictionary or (m and m == m)) or (not J.eq((m.get("turn") if m is Dictionary else J.g(m, "turn")), T_))) or (not J.eq(tauntPool(reach), reach))):
		return null
		pass
	var _f1 = func(a = null):
		return J.eq(L_GameRuns.fxKey(a), (m.get("t") if m is Dictionary else J.g(m, "t")))
	var _t2 = J.mc_find(reach, _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func intentOk(e = null, k = null):
	var it = J.gi(e, (k if (k is Array or k is Dictionary or (k and k == k)) else "it"))
	if not (it is Array or it is Dictionary or (it and it == it)):
		return false
		pass
	var ko = L_GameKits.kitIntentOk(e, it)
	if (ko != null):
		return ko
		pass
	if (J.t((it.get("amb") if it is Dictionary else J.g(it, "amb"))) and J.t((e.get("ambU") if e is Dictionary else J.g(e, "ambU")))):
		return false
		pass
	if ((((J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "atk") and not J.t((it.get("mk") if it is Dictionary else J.g(it, "mk")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk"))) and J.eq(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk"), "turn"), J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), (1.0 if (k is String and k == "it2") else 0.0)))) and not J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0)):
		var _f1 = func(a = null):
			return J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)
		var alive = J.mc_filter(L_GameRuns.allies(), _f1)
		if J.t(markedFor(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk"), "turn"), foeReach(e, alive))):
			return false
			pass
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "heal"):
		var _f2 = func(x = null):
			return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var h = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f2)
		return (J.gt((h.get("hp") if h is Dictionary else J.g(h, "hp")), 0.0) if J.t((not not (h is Array or h is Dictionary or (h and h == h)))) else (not not (h is Array or h is Dictionary or (h and h == h))))
		pass
	if (J.t((it.get("tn") if it is Dictionary else J.g(it, "tn"))) and not J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0)):
		return false
		pass
	var alive_1 = J.mc_filter(L_GameRuns.allies(), J.fv(L_GameBossKits.hittable))
	var _f3 = func(a_1 = null):
		return J.eq(L_GameRuns.fxKey(a_1), (it.get("t") if it is Dictionary else J.g(it, "t")))
	var tg = J.mc_find(alive_1, _f3)
	return (J.mc_includes(foeReach(e, alive_1), tg) if J.t((not not (tg is Array or tg is Dictionary or (tg and tg == tg)))) else (not not (tg is Array or tg is Dictionary or (tg and tg == tg))))

static func planFoes():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies")))):
		return null
		pass
	for e in J.iter(L_GameRuns.liveFoes()):
		if (not J.t((e.get("it") if e is Dictionary else J.g(e, "it"))) and J.t((e.get("it2") if e is Dictionary else J.g(e, "it2")))):
			if e is Dictionary: e["it"] = (e.get("it2") if e is Dictionary else J.g(e, "it2"))
			else: J.sk(e, "it", (e.get("it2") if e is Dictionary else J.g(e, "it2")))
			J.del(e, "it2")
			pass
		if (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") and J.t((e.get("it") if e is Dictionary else J.g(e, "it")))):
			var h = mendTarget()
			if ((not (J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "k"), "heal") and J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t"), (h.get("id") if h is Dictionary else J.g(h, "id"))))) if (h is Array or h is Dictionary or (h and h == h)) else J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "k"), "heal")):
				J.del(e, "it")
				pass
			pass
		if not J.t(intentOk(e)):
			rollIntent(e)
			pass
		if not J.t(intentOk(e, "it2")):
			rollIntent(e, "it2")
			pass
		pass

static func planTxt(e = null, it = null):
	if not (it is Array or it is Dictionary or (it and it == it)):
		return null
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "heal"):
		var _f1 = func(x = null):
			return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var h = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1)
		if not (h is Array or h is Dictionary or (h and h == h)):
			return null
			pass
		return {"k": "heal", "txt": ("Heals itself" if J.eq(h, e) else ("Heals " + J.s((h.get("name") if h is Dictionary else J.g(h, "name"))))), "tip": "Mends a wounded foe on its turn."}
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "shield"):
		var _f2 = func(x_1 = null):
			return J.eq((x_1.get("id") if x_1 is Dictionary else J.g(x_1, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var h_1 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f2)
		if not (h_1 is Array or h_1 is Dictionary or (h_1 and h_1 == h_1)):
			return null
			pass
		return {"k": "shield", "txt": ("Shields itself" if J.eq(h_1, e) else ("Shields " + J.s((h_1.get("name") if h_1 is Dictionary else J.g(h_1, "name"))))), "tip": J.g((L_GameKits.KITS.get("shield") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "shield")), "rule")}
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "cleanse"):
		var _f3 = func(x_2 = null):
			return J.eq((x_2.get("id") if x_2 is Dictionary else J.g(x_2, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var h_2 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f3)
		if not (h_2 is Array or h_2 is Dictionary or (h_2 and h_2 == h_2)):
			return null
			pass
		return {"k": "heal", "txt": ("Cleanses itself" if J.eq(h_2, e) else ("Cleanses " + J.s((h_2.get("name") if h_2 is Dictionary else J.g(h_2, "name"))))), "tip": J.g((L_GameKits.KITS.get("purify") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "purify")), "rule")}
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "call"):
		var _f4 = func(x_3 = null):
			return J.eq((x_3.get("id") if x_3 is Dictionary else J.g(x_3, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var h_3 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f4)
		if not (h_3 is Array or h_3 is Dictionary or (h_3 and h_3 == h_3)):
			return null
			pass
		return {"k": "abil", "txt": ("Calls back " + J.s((h_3.get("name") if h_3 is Dictionary else J.g(h_3, "name")))), "tip": (J.s(J.g((L_GameKits.KITS.get("call") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "call")), "rule")) + " Burst the body or freeze the caller to stop it.")}
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "burrow"):
		return {"k": "abil", "txt": "Burrows", "tip": J.g((L_GameKits.KITS.get("burrow") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "burrow")), "rule")}
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "read"):
		var m = L_GameAbbey.readable()
		return ({"k": "abil", "txt": (("Reads " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " aloud"), "tip": J.g((L_GameKits.KITS.get("recite") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "recite")), "rule")} if (m is Array or m is Dictionary or (m and m == m)) else null)
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "mark"):
		var _f5 = func(a = null):
			return J.eq(L_GameRuns.fxKey(a), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var m_1 = J.mc_find(L_GameRuns.allies(), _f5)
		if not (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
			return null
			pass
		return {"k": "abil", "txt": ("Marks " + J.s(L_GameRuns.nameOf(m_1))), "tip": J.g((L_GameKits.KITS.get("marker") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "marker")), "rule")}
		pass
	var _f6 = func(a_1 = null):
		return J.eq(L_GameRuns.fxKey(a_1), (it.get("t") if it is Dictionary else J.g(it, "t")))
	var tg = J.mc_find(L_GameRuns.allies(), _f6)
	if not (tg is Array or tg is Dictionary or (tg and tg == tg)):
		return null
		pass
	if J.t((it.get("bw") if it is Dictionary else J.g(it, "bw"))):
		return {"k": "atk", "tg": tg, "txt": ("Attacks " + J.s(L_GameRuns.nameOf(tg))), "tip": (("Bulwark: " + J.s(L_GameRuns.nameOf(tg))) + " steps in front of a blow meant for your back row.")}
		pass
	if J.t((it.get("amb") if it is Dictionary else J.g(it, "amb"))):
		return {"k": "atk", "tg": tg, "txt": ("Ambushes " + J.s(("you" if J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p") else L_GameRuns.nameOf(tg)))), "tip": J.g((L_GameKits.KITS.get("ambush") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "ambush")), "rule")}
		pass
	if J.t((it.get("sf") if it is Dictionary else J.g(it, "sf"))):
		return {"k": "atk", "tg": tg, "txt": ("Surfaces at " + J.s(("you" if J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p") else L_GameRuns.nameOf(tg)))), "tip": J.g((L_GameKits.KITS.get("burrow") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "burrow")), "rule")}
		pass
	if J.t((it.get("mk") if it is Dictionary else J.g(it, "mk"))):
		return {"k": "atk", "tg": tg, "txt": ("Strikes the marked " + J.s(L_GameRuns.nameOf(tg))), "tip": J.g((L_GameKits.KITS.get("marker") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "marker")), "rule")}
		pass
	return {"k": "atk", "tg": tg, "txt": ("Attacks you" if J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p") else ("Attacks " + J.s(L_GameRuns.nameOf(tg)))), "tip": "Its next blow. Taunt turns it onto a vanguard; freezing it costs it the turn."}

static func sigMove(e = null):
	return ("sunder" if ((J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2"))) and J.t((e.get("alt") if e is Dictionary else J.g(e, "alt")))) and not J.t((e.get("twist") if e is Dictionary else J.g(e, "twist")))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))

static func sigCharged(e = null, mv = null):
	return (not not (J.t(J.g(J.gi(BOSS_ABIL, mv), "warn")) or J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))))

static func intentInfo(e = null):
	if (((not (e is Array or e is Dictionary or (e and e == e)) or J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))):
		return null
		pass
	if J.t(L_GameWx.wxFogHide(e)):
		return {"k": "fog", "txt": "Hidden", "tip": "Fog: you cannot read what it will do this turn."}
		pass
	if J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0):
		return {"k": "frozen", "txt": "Frozen", "tip": "Frozen solid: it loses its next action."}
		pass
	var A_ = (J.gi(BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil"))) if J.t((e.get("abil") if e is Dictionary else J.g(e, "abil"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
	if ((A_ is Array or A_ is Dictionary or (A_ and A_ == A_)) and J.le((e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 1.0)):
		var mv = sigMove(e)
		var B = J.gi(BOSS_ABIL, mv)
		return ({"k": "abil", "mv": mv, "txt": ("Gathers for " + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))), "tip": ((("Next turn it gathers itself, and the turn after it lands " + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + ". ") + J.s((B.get("desc") if B is Dictionary else J.g(B, "desc"))))} if J.t(sigCharged(e, mv)) else {"k": "abil", "mv": mv, "txt": ("Will use " + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))), "tip": (B.get("desc") if B is Dictionary else J.g(B, "desc"))})
		pass
	return planTxt(e, (e.get("it") if e is Dictionary else J.g(e, "it")))

static func nextInfo(e = null):
	if ((((not (e is Array or e is Dictionary or (e and e == e)) or J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))) or J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0)):
		return null
		pass
	if (J.t((e.get("abil") if e is Dictionary else J.g(e, "abil"))) and J.t(J.gi(BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil"))))):
		var mv = sigMove(e)
		var B = J.gi(BOSS_ABIL, mv)
		if J.le((e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 1.0):
			return ({"k": "abil", "txt": ("Will use " + J.s((B.get("name") if B is Dictionary else J.g(B, "name"))))} if J.t(sigCharged(e, mv)) else planTxt(e, (e.get("it") if e is Dictionary else J.g(e, "it"))))
			pass
		if J.eq((e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0):
			return {"k": "abil", "txt": (("Gathers for " if J.t(sigCharged(e, mv)) else "Will use ") + J.s((B.get("name") if B is Dictionary else J.g(B, "name"))))}
			pass
		pass
	return planTxt(e, (e.get("it2") if e is Dictionary else J.g(e, "it2")))

static func knowLv(e = null):
	var t = L_GameData.masteryOf(((e.get("base") if e is Dictionary else J.g(e, "base")) if J.t((e.get("base") if e is Dictionary else J.g(e, "base"))) else (e.get("name") if e is Dictionary else J.g(e, "name"))))
	return ((J.mc_indexOf(L_GameData.MASTERY, t) + 1.0) if (t is Array or t is Dictionary or (t and t == t)) else 0.0)

static func afterWard(a = null, d = null):
	return (L_GameFaithStory.tetherCap(J.m_max_v([0.0, (J.n(d) - J.n((J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield")) else 0.0)))])) if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else d)

static func foeBlow(e = null, tg = null):
	var _f1 = func(d = null):
		return J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.n(L_GameData.allyRes(tg, L_GameData.foeHitType(e))))))])
	return afterWard(tg, J.fcall(_f1, [L_GameRuns.allyDr(tg, J.m_max_v([1.0, J.m_round(((((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(L_GameData.enrage(e))) * (1.6 if (J.t(L_GamePhasesTown.hasAff(e, "enraged")) and J.lt((e.get("hp") if e is Dictionary else J.g(e, "hp")), J.div(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))), 2.0))) else 1.0)) * J.n(hexK(e))) * J.n(L_GameKits.kitAtk(e, (e.get("it") if e is Dictionary else J.g(e, "it"))))))]))]))

static func sigBlow(e = null, mv = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var k = L_GameData.enrage(e)
	if (mv is String and mv == "cinder"):
		var d = J.m_round(((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * (0.45 if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else 0.7)) * J.n(k)))
		var _f1 = func(m = null):
			return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
		var _f2 = func(s = null, m_1 = null):
			return J.add(s, L_GameRuns.allyDr(m_1, d))
		return {"you": afterWard(P_, L_GameRuns.allyDr(P_, d)), "army": J.mc_reduce(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f2, 0.0)}
		pass
	if (mv is String and mv == "decree"):
		return {"you": afterWard(P_, L_GameRuns.allyDr(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * 0.45) * J.n(k)))))}
		pass
	if (mv is String and mv == "nothing"):
		return {"you": afterWard(P_, L_GameRuns.allyDr(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * 0.4) * J.n(k)))))}
		pass
	if (mv is String and mv == "writename"):
		return {"you": (0.0 if J.gt((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), 0.0) else J.m_max_v([0.0, (J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0)]))}
		pass
	if ((mv is String and mv == "lance") or (mv is String and mv == "called")):
		var d_1 = J.m_round(((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * (1.6 if (mv is String and mv == "lance") else 1.8)) * J.n(k)))
		var _f3 = func(m_2 = null):
			var _t4 = L_GameBossKits.hittable(m_2)
			return (J.eq(rowOf(m_2), "b") if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		return ({"army": d_1} if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3) else {"you": afterWard(P_, L_GameRuns.allyDr(P_, d_1))})
		pass
	if (mv is String and mv == "sunder"):
		var _f5 = func(m_3 = null):
			return (J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0) if J.t(J.eq((m_3.get("role") if m_3 is Dictionary else J.g(m_3, "role")), "vanguard")) else J.eq((m_3.get("role") if m_3 is Dictionary else J.g(m_3, "role")), "vanguard"))
		var v = (J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5) if J.t(J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0)) else J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0))
		return ({"van": L_GameRuns.allyDr(v, J.m_round(((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 2.2) * J.n(k))))} if (v is Array or v is Dictionary or (v and v == v)) else {"you": afterWard(P_, L_GameRuns.allyDr(P_, J.m_round(((J.n(L_GamePlayer.pMax()) * 0.35) * J.n(k)))))})
		pass
	return null

static func foeKnow__f(e = null):
	var o = {"lv": knowLv(e)}
	if ((not J.t((o.get("lv") if o is Dictionary else J.g(o, "lv"))) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		return o
		pass
	var i = intentInfo(e)
	var mv = (((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil"))) if J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))) else ((i.get("mv") if i is Dictionary else J.g(i, "mv")) if (i is Array or i is Dictionary or (i and i == i)) else i))
	if ((i is Array or i is Dictionary or (i and i == i)) and J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk")):
		if o is Dictionary: o["dmg"] = foeBlow(e, (i.get("tg") if i is Dictionary else J.g(i, "tg")))
		else: J.sk(o, "dmg", foeBlow(e, (i.get("tg") if i is Dictionary else J.g(i, "tg"))))
		if o is Dictionary: o["crit"] = ((not J.t(hasSt(e, "hexed"))) if J.t(J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker")) else J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker"))
		else: J.sk(o, "crit", ((not J.t(hasSt(e, "hexed"))) if J.t(J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker")) else J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker")))
		pass
	if J.ge((o.get("lv") if o is Dictionary else J.g(o, "lv")), 2.0):
		if o is Dictionary: o["next"] = nextInfo(e)
		else: J.sk(o, "next", nextInfo(e))
		if (J.t((e.get("aff") if e is Dictionary else J.g(e, "aff"))) and J.t(J.length_((e.get("aff") if e is Dictionary else J.g(e, "aff"))))):
			if o is Dictionary: o["aff"] = (e.get("aff") if e is Dictionary else J.g(e, "aff"))
			else: J.sk(o, "aff", (e.get("aff") if e is Dictionary else J.g(e, "aff")))
			pass
		pass
	if (J.ge((o.get("lv") if o is Dictionary else J.g(o, "lv")), 3.0) and (mv is Array or mv is Dictionary or (mv and mv == mv))):
		if o is Dictionary: o["sig"] = sigBlow(e, mv)
		else: J.sk(o, "sig", sigBlow(e, mv))
		pass
	if J.ge((o.get("lv") if o is Dictionary else J.g(o, "lv")), 4.0):
		if (mv is Array or mv is Dictionary or (mv and mv == mv)):
			var c = L_GameRuns.blowCounters({"k": "sig", "mv": mv, "w": (1.0 if (J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))) or J.t(sigCharged(e, mv))) else 0.0)})
			var _f1 = func(x = null):
				return (not (x is String and x == "ward"))
			if o is Dictionary: o["ans"] = (c if J.t((o.get("sig") if o is Dictionary else J.g(o, "sig"))) else J.mc_filter(c, _f1))
			else: J.sk(o, "ans", (c if J.t((o.get("sig") if o is Dictionary else J.g(o, "sig"))) else J.mc_filter(c, _f1)))
			pass
		else:
			if ((((i is Array or i is Dictionary or (i and i == i)) and J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk")) and J.eq(J.g((i.get("tg") if i is Dictionary else J.g(i, "tg")), "id"), "p")) and J.ge((o.get("dmg") if o is Dictionary else J.g(o, "dmg")), (J.n(L_GamePlayer.pMax()) * 0.15))):
				if o is Dictionary: o["ans"] = L_GameRuns.blowCounters({"k": "hit"})
				else: J.sk(o, "ans", L_GameRuns.blowCounters({"k": "hit"}))
				pass
		pass
	return o

static func orderHints__f():
	var h = {}
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return h
		pass
	if J.t(L_GameFaithStory.canCommand("vanguard")):
		var _f1 = func(e = null):
			if J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0):
				return false
				pass
			if J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))):
				return J.eq(((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil"))), "sunder")
				pass
			var i = intentInfo(e)
			if not (i is Array or i is Dictionary or (i and i == i)):
				return false
				pass
			if J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "abil"):
				return J.eq((i.get("mv") if i is Dictionary else J.g(i, "mv")), "sunder")
				pass
			return ((not (J.eq(J.g((i.get("tg") if i is Dictionary else J.g(i, "tg")), "role"), "vanguard") and (not J.eq(J.g((i.get("tg") if i is Dictionary else J.g(i, "tg")), "id"), "p")))) if J.t(J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk")) else J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk"))
		if h is Dictionary: h["vanguard"] = J.length_(J.mc_filter(L_GameRuns.liveFoes(), _f1))
		else: J.sk(h, "vanguard", J.length_(J.mc_filter(L_GameRuns.liveFoes(), _f1)))
		pass
	if J.t(L_GameFaithStory.canCommand("mender")):
		var _f2 = func(m = null):
			return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "mender")) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "mender"))
		var _f3 = func(a = null, m_1 = null):
			return J.add(a, J.m_round((J.n((m_1.get("atk") if m_1 is Dictionary else J.g(m_1, "atk"))) * 1.5)))
		var w = J.mc_reduce(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2), _f3, 0.0)
		if h is Dictionary: h["mender"] = (J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)]) - J.n((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))))
		else: J.sk(h, "mender", (J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), w)]) - J.n((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")))))
		pass
	return h

static func execMark(e = null):
	var _t1 = (J.lt((e.get("hp") if e is Dictionary else J.g(e, "hp")), (J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.4)) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))
	return (L_GameFaithStory.canCommand("reaper") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func combo(k = null, units = null, msg = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	L_GamePlayer.tally("combos")
	J.fcall(L_GameRuns.log_, [msg, "ok"])
	for u in J.iter(J.mc_concat([], (units if (units is Array or units is Dictionary or (units and units == units)) else []))):
		var id = L_GameRuns.fxKey(u)
		if (id == null):
			continue
			pass
		var _t2 = J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), id)
		if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
			var _t3 = {"d": 0.0, "h": 0.0}
			J.si((r.get("fx") if r is Dictionary else J.g(r, "fx")), id, _t3)
			_t2 = _t3
		var f = _t2
		if f is Dictionary: f["c"] = J.g(J.gi(COMBOS, k), "name")
		else: J.sk(f, "c", J.g(J.gi(COMBOS, k), "name"))
		pass

static func frozenChilled(t = null):
	var _t1 = (J.gt((t.get("stun") if t is Dictionary else J.g(t, "stun")), 0.0) if J.t((J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t))))) else (J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t)))))
	return (hasSt(t, "chilled") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func frostbreak(t = null):
	if t is Dictionary: t["stun"] = 0.0
	else: J.sk(t, "stun", 0.0)
	combo("frostbreak", t, (("Frostbreak: " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " shatters out of the ice."))

static func foeOnHit(e = null, tg = null):
	if not J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0):
		return L_GameKits.kitOnHit(e, tg)
		pass
	var x = ""
	if J.t(L_GamePhasesTown.hasAff(e, "plague")):
		addDot(tg, "blight", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.2), 2.0)
		if (J.t((tg.get("dots") if tg is Dictionary else J.g(tg, "dots"))) and J.t(J.g((tg.get("dots") if tg is Dictionary else J.g(tg, "dots")), "blight"))):
			x = (J.s(x) + ", blighted")
			pass
		pass
	x = J.add(x, L_GameValley.foeTraitHit(e, tg))
	if ((J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "hexer") and not J.t(L_GameKits.hasKit(e, "hexer"))) and J.t(addSt(tg, "hexed", 2.0))):
		x = (J.s(x) + ", hexed")
		pass
	if ((J.t(L_GamePhasesTown.hasAff(e, "sundering")) and J.lt(J.m_random(), ST_CH)) and J.t(addSt(tg, "sundered", 2.0))):
		x = (J.s(x) + ", sundered")
		pass
	if (((J.t(L_GamePhasesTown.hasAff(e, "hexing")) or J.t(L_GameKits.hasKit(e, "hexer"))) and J.lt(J.m_random(), ST_CH)) and J.t(addSt(tg, "hexed", 2.0))):
		x = (J.s(x) + ", hexed")
		pass
	x = J.add(x, L_GameKits.kitOnHit(e, tg))
	if ((J.t(L_GamePhasesTown.hasAff(e, "frosty")) and J.lt(J.m_random(), ST_CH)) and J.t(addSt(tg, "chilled", 2.0))):
		x = (J.s(x) + ", chilled")
		pass
	if J.t(L_GamePhasesTown.hasAff(e, "burning")):
		addDot(tg, "burn", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.15), 2.0)
		if (J.t((tg.get("dots") if tg is Dictionary else J.g(tg, "dots"))) and J.t(J.g((tg.get("dots") if tg is Dictionary else J.g(tg, "dots")), "burn"))):
			x = (J.s(x) + ", burning")
			pass
		pass
	return x

static func hasteStrikes():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if (not J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) or not J.t(hasSt(m, "hasted"))):
			continue
			pass
		var tg = minionTarget(m)
		if not (tg is Array or tg is Dictionary or (tg and tg == tg)):
			break
			pass
		var d = J.fcall(L_GameRuns.hit, [((((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameData.dmgMul())) * J.n(((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0) else 1.0))) * J.n(HASTE_MUL)) * J.n(hexK(m))) * J.n(rowK(m))) * J.n(L_GameRuns.breakK(m, tg)))])
		var cr = L_GameRuns.blurCrit(m)
		if (cr is Array or cr is Dictionary or (cr and cr == cr)):
			d = J.m_round((J.n(d) * 1.8))
			pass
		L_GameRuns.hurtFoe(tg, d, L_GameData.minionType(m))
		L_Fx.fxe("mhit", tg, {"by": L_GameRuns.fxKey(m)})
		J.fcall(L_GameRuns.log_, [((((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " is hasted and strikes ") + J.s((tg.get("name") if tg is Dictionary else J.g(tg, "name")))) + " again for ") + J.s(d)) + (" (crit)" if (cr is Array or cr is Dictionary or (cr and cr == cr)) else "")) + ".")])
		var x = L_GameRuns.minionOnHit(m, tg)
		var _f1 = func(v = null):
			return J.gi({"poisons": "poisoned", "blights": "blighted", "sunders": "sundered", "hexes": "hexed", "chills": "chilled", "burns": "burning"}, J.gi(J.mc_split(J.mc_trim(v), " "), 0.0))
		var xs = (J.mc_filter(J.mc_map(J.mc_split(x, " and "), _f1), J.builtin("Boolean")) if (x is Array or x is Dictionary or (x and x == x)) else [])
		if J.t((float(xs.size()) if xs is Array else J.length_(xs))):
			combo("swift", tg, (((("Swift Blow: " + J.s((tg.get("name") if tg is Dictionary else J.g(tg, "name")))) + " is ") + J.mc_join(xs, ", ")) + "."))
			pass
		L_GameRuns.checkDeaths()
		pass
	for e in J.iter(L_GameRuns.liveFoes()):
		if (not J.t(hasSt(e, "hasted")) or J.eq((e.get("froze") if e is Dictionary else J.g(e, "froze")), (r.get("turn") if r is Dictionary else J.g(r, "turn")))):
			continue
			pass
		var _f2 = func(a = null):
			return J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)
		var alive = J.mc_filter(L_GameRuns.allies(), _f2)
		if not J.t((float(alive.size()) if alive is Array else J.length_(alive))):
			break
			pass
		alive = foeReach(e, alive)
		var tg_1 = foeTarget(alive)
		var d_1 = J.fcall(L_GameRuns.hit, [((((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(HASTE_MUL)) * J.n(hexK(e))) * J.n(L_GameData.enrage(e))) * J.n(L_GameKits.kitAtk(e)))])
		var gv = L_GameFaithStory.guardBlow(tg_1, d_1)
		if (gv is Array or gv is Dictionary or (gv and gv == gv)):
			tg_1 = gv
			d_1 = J.m_round((J.n(d_1) * J.n(L_GameFaithStory.SB_TAKE)))
			pass
		L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "haste"}
		L_GameRuns.hurtAlly(tg_1, d_1, L_GameData.foeHitType(e))
		L_GameRuns.BLOW = null
		L_Fx.fxe("hurt", tg_1, {"by": (e.get("id") if e is Dictionary else J.g(e, "id"))})
		J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " is hasted and strikes ") + J.s(("you" if J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p") else L_GameRuns.nameOf(tg_1)))) + " again for ") + J.s(d_1)) + "."), "bad"])
		if (J.le((tg_1.get("hp") if tg_1 is Dictionary else J.g(tg_1, "hp")), 0.0) and (not J.eq((tg_1.get("id") if tg_1 is Dictionary else J.g(tg_1, "id")), "p"))):
			J.fcall(L_GameRuns.log_, [(J.s((tg_1.get("nick") if tg_1 is Dictionary else J.g(tg_1, "nick"))) + " is down."), "bad"])
			pass
		if J.le(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 0.0):
			return null
			pass
		pass

static func tickDots():
	if J.t(L_GameValley.stillAir()):
		return null
		pass
	var foeD = [null]
	foeD[0] = 0.0
	var ourD = [null]
	ourD[0] = 0.0
	var _f1 = func(u = null, hurt = null):
		if not J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))):
			return null
			pass
		for k in J.iter(J.call_static("Object", "keys", [(u.get("dots") if u is Dictionary else J.g(u, "dots"))])):
			var o = J.gi((u.get("dots") if u is Dictionary else J.g(u, "dots")), k)
			if J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0):
				J.fcall(hurt, [u, (o.get("d") if o is Dictionary else J.g(o, "d")), k])
				pass
			var _o2 = o
			var _t3 = J.n((_o2.get("t") if _o2 is Dictionary else J.g(_o2, "t")))
			if _o2 is Dictionary: _o2["t"] = _t3 + -1.0
			else: J.sk(_o2, "t", _t3 + -1.0)
			if ((_t3 + -1.0) <= 0.0):
				J.del((u.get("dots") if u is Dictionary else J.g(u, "dots")), k)
				pass
			pass
		if not J.t(J.length_(J.call_static("Object", "keys", [(u.get("dots") if u is Dictionary else J.g(u, "dots"))]))):
			J.del(u, "dots")
			pass
	var tick = _f1
	for e in J.iter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")):
		var _f4 = func(u_1 = null, d = null, k_1 = null):
			var h = (u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp"))
			L_GameRuns.KILL = k_1
			d = J.m_round(((J.n(d) * J.n(L_GameBuilds.pestK(u_1))) * (1.8 if J.t(L_GameBuilds.pestCrit()) else 1.0)))
			L_GameRuns.hurtFoe(u_1, (J.m_round(((J.n(d) * J.n(shadowK())) * J.n(L_GamePantheon.faithRot()))) if (k_1 is String and k_1 == "blight") else d), J.gi(L_GameData.DOT_TYPE, k_1))
			L_GameRuns.KILL = null
			foeD[0] = J.add(foeD[0], (J.n(h) - J.n((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")))))
		J.fcall(tick, [e, _f4])
		pass
	var dg = (2.0 if J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "dirge"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")) else 1.0)
	for a in J.iter(L_GameRuns.allies()):
		var _f5 = func(u_2 = null, d_1 = null, k_2 = null):
			d_1 = (J.n(d_1) * J.n(dg))
			var rs = L_GameData.allyRes(u_2, J.gi(L_GameData.DOT_TYPE, k_2))
			if (rs is Array or rs is Dictionary or (rs and rs == rs)):
				d_1 = J.m_max_v([1.0, J.m_round((J.n(d_1) * (1.0 - J.n(rs))))])
				pass
			var n = J.m_min_v([d_1, (u_2.get("hp") if u_2 is Dictionary else J.g(u_2, "hp"))])
			var _o6 = u_2
			var _t7 = (J.n((_o6.get("hp") if _o6 is Dictionary else J.g(_o6, "hp"))) - J.n(n))
			if _o6 is Dictionary: _o6["hp"] = _t7
			else: J.sk(_o6, "hp", _t7)
			if J.gt(n, 0.0):
				L_GameRuns.mark(u_2, n, 0.0)
				if J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p"):
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hurt", true)
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "blow", {"k": "dot", "dot": k_2})
					pass
				pass
			ourD[0] = J.add(ourD[0], n)
			if (((J.le((u_2.get("hp") if u_2 is Dictionary else J.g(u_2, "hp")), 0.0) and (not J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p"))) and not J.t(stitchUp(u_2))) and not J.t(L_GamePantheon.faithSave(u_2))):
				J.fcall(L_GameRuns.log_, [(J.s((u_2.get("nick") if u_2 is Dictionary else J.g(u_2, "nick"))) + " succumbs."), "bad"])
				L_Fx.fxe("death", u_2)
				pass
		J.fcall(tick, [a, _f5])
		pass
	L_GameProgression.capFester(foeD[0])
	if J.t(foeD[0]):
		J.fcall(L_GameRuns.log_, [(("Poison eats " + J.s(foeD[0])) + " HP from your foes."), "ok"])
		pass
	if J.t(ourD[0]):
		J.fcall(L_GameRuns.log_, [(("Bleeding and burns cost your side " + J.s(ourD[0])) + " HP."), "bad"])
		pass

static func rollEvent():
	if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift"))) and J.lt(J.m_random(), L_GameRift.RIFT_EV)):
		var re = L_GameRift.riftEvent()
		if (re is Array or re is Dictionary or (re and re == re)):
			return re
			pass
		pass
	var cd = L_GameFaithStory.chainDue()
	if (cd is Array or cd is Dictionary or (cd and cd == cd)):
		return {"id": cd}
		pass
	var _f1 = func(k = null):
		return (J.eq(J.g(J.gi(EVENTS, k), "faith"), L_GamePantheon.faithOf()) if J.t(J.g(J.gi(EVENTS, k), "faith")) else J.g(J.gi(EVENTS, k), "faith"))
	var fe = J.mc_find(J.call_static("Object", "keys", [EVENTS]), _f1)
	var _f2 = func(k_1 = null):
		var _t3 = ((not J.t(J.g(J.gi(EVENTS, k_1), "rift"))) if J.t((not J.t(J.g(J.gi(EVENTS, k_1), "faith")))) else (not J.t(J.g(J.gi(EVENTS, k_1), "faith"))))
		var _t4 = (L_GameFaithStory.chainOk(k_1) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return (L_GameValley.evOk(k_1) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var id = (("godshrine" if J.lt(J.m_random(), SHRINE_OTHER) else fe) if ((fe is Array or fe is Dictionary or (fe and fe == fe)) and J.lt(J.m_random(), FAITH_EVENT)) else L_GameData.pick(J.mc_filter(J.call_static("Object", "keys", [EVENTS]), _f2)))
	var _f5 = func(k_2 = null):
		return (not J.t(J.g(J.gi(EVENTS, k_2), "rift")))
	var ev = {"id": ("pedlar" if (((not (id is String and id == "pedlar")) and J.eq(J.g(L_GameDread.dreadBand(), "id"), "calm")) and (J.m_random() < J.div(1.0, J.length_(J.mc_filter(J.call_static("Object", "keys", [EVENTS]), _f5))))) else id)}
	if J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "godshrine"):
		var _f6 = func(g = null):
			return (not J.eq(g, L_GamePantheon.faithOf()))
		if ev is Dictionary: ev["g"] = L_GameData.pick(J.mc_filter(L_GamePantheon.GODS, _f6))
		else: J.sk(ev, "g", L_GameData.pick(J.mc_filter(L_GamePantheon.GODS, _f6)))
		pass
	if J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "pedlar"):
		if ev is Dictionary: ev["pot"] = L_GameData.pick(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS]))
		else: J.sk(ev, "pot", L_GameData.pick(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS])))
		if ev is Dictionary: ev["price"] = J.m_ceil(J.div(J.n(J.mcall(J.gi(L_GameSkillsMarket.POTIONS, (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), "price", [])), 2.0))
		else: J.sk(ev, "price", J.m_ceil(J.div(J.n(J.mcall(J.gi(L_GameSkillsMarket.POTIONS, (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), "price", [])), 2.0)))
		pass
	return ev

static func corpseOf(e = null):
	var c = {"id": ("c" + J.s((e.get("id") if e is Dictionary else J.g(e, "id")))), "armed": L_GameData.isArmed((e.get("base") if e is Dictionary else J.g(e, "base"))), "name": (e.get("name") if e is Dictionary else J.g(e, "name")), "base": (e.get("base") if e is Dictionary else J.g(e, "base")), "role": (e.get("role") if e is Dictionary else J.g(e, "role")), "rankI": (e.get("rankI") if e is Dictionary else J.g(e, "rankI")), "lvl": (e.get("lvl") if e is Dictionary else J.g(e, "lvl")), "hf": (e.get("hf") if e is Dictionary else J.g(e, "hf")), "af": (e.get("af") if e is Dictionary else J.g(e, "af")), "tw": (e.get("tw") if e is Dictionary else J.g(e, "tw")), "boss": (e.get("boss") if e is Dictionary else J.g(e, "boss")), "elite": (e.get("elite") if e is Dictionary else J.g(e, "elite")), "tried": false, "result": null, "minion": null}
	if (J.t((e.get("aff") if e is Dictionary else J.g(e, "aff"))) and J.t(J.length_((e.get("aff") if e is Dictionary else J.g(e, "aff"))))):
		if c is Dictionary: c["aff"] = J.mc_slice((e.get("aff") if e is Dictionary else J.g(e, "aff")))
		else: J.sk(c, "aff", J.mc_slice((e.get("aff") if e is Dictionary else J.g(e, "aff"))))
		pass
	if (J.t((e.get("dots") if e is Dictionary else J.g(e, "dots"))) and J.t(J.g((e.get("dots") if e is Dictionary else J.g(e, "dots")), "blight"))):
		if c is Dictionary: c["bl"] = J.g(J.g((e.get("dots") if e is Dictionary else J.g(e, "dots")), "blight"), "d")
		else: J.sk(c, "bl", J.g(J.g((e.get("dots") if e is Dictionary else J.g(e, "dots")), "blight"), "d"))
		pass
	if (J.t((e.get("cd") if e is Dictionary else J.g(e, "cd"))) and J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		if c is Dictionary: c["cd"] = (e.get("cd") if e is Dictionary else J.g(e, "cd"))
		else: J.sk(c, "cd", (e.get("cd") if e is Dictionary else J.g(e, "cd")))
		pass
	if J.t((e.get("avg") if e is Dictionary else J.g(e, "avg"))):
		if c is Dictionary: c["avg"] = (e.get("avg") if e is Dictionary else J.g(e, "avg"))
		else: J.sk(c, "avg", (e.get("avg") if e is Dictionary else J.g(e, "avg")))
		pass
	return c

static func deathCond(e = null, d = null):
	return ("preserved" if J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0) else ("clean" if ((L_GameRuns.KILL is String and L_GameRuns.KILL == "reap") or (L_GameRuns.KILL is String and L_GameRuns.KILL == "exec")) else ("rot" if ((J.t((e.get("dots") if e is Dictionary else J.g(e, "dots"))) and J.t(J.g((e.get("dots") if e is Dictionary else J.g(e, "dots")), "blight"))) or (L_GameRuns.KILL is String and L_GameRuns.KILL == "blight")) else ("tainted" if (L_GameRuns.KILL is String and L_GameRuns.KILL == "poison") else ("charred" if (L_GameRuns.KILL is String and L_GameRuns.KILL == "burn") else ("undone" if ((J.t((e.get("lt") if e is Dictionary else J.g(e, "lt"))) and J.lt(L_GameData.foeRes(e, (e.get("lt") if e is Dictionary else J.g(e, "lt"))), 0.0)) and not J.t((e.get("risen") if e is Dictionary else J.g(e, "risen")))) else ("mangled" if J.gt((J.n(d) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) else null)))))))

static func condRaise(c = null):
	return (J.g(J.gi(CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))), "raise") if (J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) and J.t(J.gi(CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))))) else 0.0)

static func stitchUp(a = null):
	if (((J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") or J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) or not J.t(L_GameSkillsMarket.hasTrait(a, "stitched"))) or J.ge(((a.get("sx") if a is Dictionary else J.g(a, "sx")) if J.t((a.get("sx") if a is Dictionary else J.g(a, "sx"))) else 0.0), (2.0 if J.t(L_GameSkillsMarket.hasTrait(a, "patchwork")) else 1.0))):
		return false
		pass
	if a is Dictionary: a["sx"] = J.add(((a.get("sx") if a is Dictionary else J.g(a, "sx")) if J.t((a.get("sx") if a is Dictionary else J.g(a, "sx"))) else 0.0), 1.0)
	else: J.sk(a, "sx", J.add(((a.get("sx") if a is Dictionary else J.g(a, "sx")) if J.t((a.get("sx") if a is Dictionary else J.g(a, "sx"))) else 0.0), 1.0))
	if a is Dictionary: a["hp"] = J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n((0.5 if J.t(L_GameSkillsMarket.hasTrait(a, "deathlesshusk")) else STITCH_HP))))])
	else: J.sk(a, "hp", J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n((0.5 if J.t(L_GameSkillsMarket.hasTrait(a, "deathlesshusk")) else STITCH_HP))))]))
	J.fcall(L_GameRuns.log_, [(J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " is Stitched together and gets up again."), "ok"])
	return true

static func resolveEvent(ch = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) or not (r is Array or r is Dictionary or (r and r == r))) or not J.t((r.get("event") if r is Dictionary else J.g(r, "event")))) or J.t(J.g((r.get("event") if r is Dictionary else J.g(r, "event")), "done"))):
		return false
		pass
	var ev = (r.get("event") if r is Dictionary else J.g(r, "event"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var lvl = J.add(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "lv"), J.m_floor(J.div(J.n((r.get("room") if r is Dictionary else J.g(r, "room"))), 2.0)))
	var m = ""
	var c = ""
	if J.t(J.g(J.gi(EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id"))), "chain")):
		var o = L_GameFaithStory.chainResolve(ev, ch)
		if not (o is Array or o is Dictionary or (o and o == o)):
			return false
			pass
		m = (o.get("m") if o is Dictionary else J.g(o, "m"))
		c = (o.get("c") if o is Dictionary else J.g(o, "c"))
		pass
	else:
		if (J.t(J.g(J.gi(EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id"))), "vl")) and (not (ch is String and ch == "pass"))):
			var o_1 = L_GameValley.valleyEv(ev, ch)
			if not (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)):
				return false
				pass
			m = (o_1.get("m") if o_1 is Dictionary else J.g(o_1, "m"))
			c = (o_1.get("c") if o_1 is Dictionary else J.g(o_1, "c"))
			pass
		else:
			if (J.t(J.g(J.gi(EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id"))), "rift")) and (not (ch is String and ch == "pass"))):
				var o_2 = L_GameRift.riftEvResolve(ev, ch)
				if not (o_2 is Array or o_2 is Dictionary or (o_2 and o_2 == o_2)):
					return false
					pass
				m = (o_2.get("m") if o_2 is Dictionary else J.g(o_2, "m"))
				c = (o_2.get("c") if o_2 is Dictionary else J.g(o_2, "c"))
				pass
			else:
				if (ch is String and ch == "pass"):
					m = "You leave it be."
					pass
				else:
					if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "shrine") and (ch is String and ch == "bleed")):
						if J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 1.0):
							return false
							pass
						var d = J.m_max_v([0.0, J.m_min_v([(J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0), J.m_round((J.n(L_GamePlayer.pMax()) * 0.2))])])
						var _o1 = P_
						var _t2 = (J.n((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp"))) - J.n(d))
						if _o1 is Dictionary: _o1["hp"] = _t2
						else: J.sk(_o1, "hp", _t2)
						if r is Dictionary: r["bless"] = true
						else: J.sk(r, "bless", true)
						L_GamePlayer.tally("shrine")
						m = (("The shrine drinks " + J.s(d)) + " HP. You and your army hit 15% harder for the rest of this gate.")
						c = "ok"
						pass
					else:
						if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "pedlar") and (ch is String and ch == "buy")):
							if (J.lt(J.g(L_GameData.S, "gold"), (ev.get("price") if ev is Dictionary else J.g(ev, "price"))) or J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), L_GameBrew.beltMax())):
								return false
								pass
							var _o3 = L_GameData.S
							var _t4 = (J.n(J.g(_o3, "gold")) - J.n((ev.get("price") if ev is Dictionary else J.g(ev, "price"))))
							J.sk_acc(_o3, "gold", _t4)
							var _o5 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
							var _k6 = (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))
							var _t7 = J.n(J.gi(_o5, _k6))
							J.si(_o5, _k6, _t7 + 1.0)
							L_GamePlayer.tally("pedlar")
							m = (((("You buy a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), "name"))) + " for ") + J.s((ev.get("price") if ev is Dictionary else J.g(ev, "price")))) + " gold.")
							c = "ok"
							J.fcall(L_Scenes.sfx, ["coin"])
							pass
						else:
							if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "coffer") and (ch is String and ch == "open")):
								L_GamePlayer.tally("coffer")
								if (J.m_random() < 0.6):
									var g = J.m_round((((10.0 + (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) * 4.0)) * J.n(J.add(1.0, (r.get("di") if r is Dictionary else J.g(r, "di"))))) * J.n(L_GameData.ngpReward())))
									var _o8 = L_GameData.S
									var _t9 = J.add(J.g(_o8, "gold"), g)
									J.sk_acc(_o8, "gold", _t9)
									if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g)
									else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g))
									var it = L_GameRuns.addItem(L_GameData.pickRow(L_GameData.tableFor((r.get("di") if r is Dictionary else J.g(r, "di")), "vanguard", false, true)))
									if (it is Array or it is Dictionary or (it and it == it)):
										J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
										if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
										else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
										pass
									L_GameFaithStory.findPage("coffer", r)
									m = ((("Inside: " + J.s(g)) + " gold") + (((" and " + J.s(L_GameSkillsMarket.withArticle(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name")))) + ".") if (it is Array or it is Dictionary or (it and it == it)) else ". There was gear too, but your bag is full."))
									c = "ok"
									J.fcall(L_Scenes.sfx, ["coin"])
									pass
								else:
									var d_1 = J.m_max_v([0.0, J.m_min_v([(J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0), J.m_round((J.n(L_GamePlayer.pMax()) * 0.25))])])
									var _o10 = P_
									var _t11 = (J.n((_o10.get("hp") if _o10 is Dictionary else J.g(_o10, "hp"))) - J.n(d_1))
									if _o10 is Dictionary: _o10["hp"] = _t11
									else: J.sk(_o10, "hp", _t11)
									L_GamePlayer.tally("trap")
									m = (("A needle trap. You lose " + J.s(d_1)) + " HP and find nothing.")
									c = "bad"
									J.fcall(L_Scenes.sfx, ["hurt"])
									pass
								pass
							else:
								if (J.mc_includes(["oldgods", "vshrine", "ushrine", "cshrine"], (ev.get("id") if ev is Dictionary else J.g(ev, "id"))) and (ch is String and ch == "pray")):
									var h = L_GameRuns.healAlly(P_, J.m_round((J.n(L_GamePlayer.pMax()) * 0.3)))
									if P_ is Dictionary: P_["mana"] = L_GamePlayer.pMana()
									else: J.sk(P_, "mana", L_GamePlayer.pMana())
									L_GamePlayer.tally("prayed")
									L_GamePantheon.deed(L_GamePantheon.faithOf(), J.div(J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n(J.gi(L_GamePantheon.DEED_K, L_GamePantheon.faithOf()))), J.n(L_GameTown2.templeDev())))
									m = (((J.mc_replace(J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "short"), _RE0, "The ") + " hears you. You recover ") + J.s(h)) + " HP, your mana is full and your devotion grows.")
									c = "ok"
									J.fcall(L_Scenes.sfx, ["coin"])
									pass
								else:
									if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "godshrine") and (ch is String and ch == "convert")):
										var g_1 = (ev.get("g") if ev is Dictionary else J.g(ev, "g"))
										if not J.t(L_GamePantheon.convert_(g_1)):
											return false
											pass
										m = (("You kneel to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, g_1), "name"))) + ". Half your devotion comes with you.")
										c = "ok"
										J.fcall(L_Scenes.sfx, ["raise"])
										pass
									else:
										if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "godshrine") and (ch is String and ch == "desecrate")):
											if (not J.eq(L_GamePantheon.faithOf(), "dis")):
												return false
												pass
											var g_2 = J.m_round((((10.0 + (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) * 3.0)) * J.n(J.add(1.0, (r.get("di") if r is Dictionary else J.g(r, "di"))))) * J.n(L_GameData.ngpReward())))
											var _o12 = L_GameData.S
											var _t13 = J.add(J.g(_o12, "gold"), g_2)
											J.sk_acc(_o12, "gold", _t13)
											if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g_2)
											else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g_2))
											L_GamePantheon.deed("dis", J.div(J.div(10.0, J.n((L_GamePantheon.DEED_K.get("dis") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "dis")))), J.n(L_GameTown2.templeDev())))
											L_GamePlayer.tally("desecrated")
											m = (((("You break the shrine of " + J.s(J.g(J.gi(L_GamePantheon.FAITH, (ev.get("g") if ev is Dictionary else J.g(ev, "g"))), "name"))) + " and take ") + J.s(g_2)) + " gold from its offerings.")
											c = "ok"
											J.fcall(L_Scenes.sfx, ["coin"])
											pass
										else:
											if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "defiled") and (ch is String and ch == "take")):
												var d_2 = J.m_max_v([0.0, J.m_min_v([(J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0), J.m_round((J.n(L_GamePlayer.pMax()) * 0.1))])])
												var g_3 = J.m_round((((10.0 + (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) * 3.0)) * J.n(J.add(1.0, (r.get("di") if r is Dictionary else J.g(r, "di"))))) * J.n(L_GameData.ngpReward())))
												var _o14 = P_
												var _t15 = (J.n((_o14.get("hp") if _o14 is Dictionary else J.g(_o14, "hp"))) - J.n(d_2))
												if _o14 is Dictionary: _o14["hp"] = _t15
												else: J.sk(_o14, "hp", _t15)
												var _o16 = L_GameData.S
												var _t17 = J.add(J.g(_o16, "gold"), g_3)
												J.sk_acc(_o16, "gold", _t17)
												if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g_3)
												else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g_3))
												var got = L_GamePhasesTown.gainSoul()
												L_GamePlayer.tally("defiled")
												L_GamePhyl.corrAltar("a defiled altar")
												L_GamePantheon.deed("dis", J.div(J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n((L_GamePantheon.DEED_K.get("dis") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "dis")))), J.n(L_GameTown2.templeDev())))
												m = (((((("You take the offerings: " + J.s(g_3)) + " gold") + (((((" and a Soul (" + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + "/") + J.s(L_GamePhasesTown.SOUL_MAX)) + ")") if (got is Array or got is Dictionary or (got and got == got)) else "")) + ". The altar takes ") + J.s(d_2)) + " HP in return.")
												c = "ok"
												J.fcall(L_Scenes.sfx, ["coin"])
												pass
											else:
												if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "straggler") and (ch is String and ch == "raise")):
													var e = L_GameRuns.makeEnemy((r.get("di") if r is Dictionary else J.g(r, "di")), lvl, false)
													var cp = corpseOf(e)
													if cp is Dictionary: cp["free"] = true
													else: J.sk(cp, "free", true)
													J.mc_push((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), cp)
													m = (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " waits with the other bodies. Raising it costs no mana.")
													c = "ok"
													pass
												else:
													if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "straggler") and (ch is String and ch == "finish")):
														var e_1 = L_GameRuns.makeEnemy((r.get("di") if r is Dictionary else J.g(r, "di")), lvl, false)
														var xp = J.m_round((J.n(L_GameRuns.killXp(e_1)) * 1.5))
														var _o18 = r
														var _t19 = J.add((_o18.get("gained") if _o18 is Dictionary else J.g(_o18, "gained")), xp)
														if _o18 is Dictionary: _o18["gained"] = _t19
														else: J.sk(_o18, "gained", _t19)
														var _o20 = r
														var _t21 = J.add((_o20.get("ups") if _o20 is Dictionary else J.g(_o20, "ups")), L_GamePlayer.addXp(xp))
														if _o20 is Dictionary: _o20["ups"] = _t21
														else: J.sk(_o20, "ups", _t21)
														m = (((("You finish " + J.s(L_GameSkillsMarket.theName((e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name"))))) + ". +") + J.s(xp)) + " XP.")
														c = "ok"
														pass
													else:
														return false
														pass
	if ev is Dictionary: ev["done"] = m
	else: J.sk(ev, "done", m)
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": c})
	return true

static func dayMod():
	if (not J.t((L_GameData.S.get("mod") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mod"))) or (not J.eq(J.g((L_GameData.S.get("mod") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mod")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		var _f1 = func(D_ = null, i = null):
			return i
		var _f2 = func(i_1 = null):
			var _t3 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t(J.lt(i_1, L_GameData.GATE_N)) else J.lt(i_1, L_GameData.GATE_N))
			var _t4 = (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_1) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
			return (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, i_1), "unlock")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		var cl = J.mc_filter(J.mc_map(L_GameData.DUNGEONS, _f1), _f2)
		var _f5 = func():
			return ({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": L_GameData.pick(cl), "id": L_GameData.pick(J.call_static("Object", "keys", [MODS]))} if J.t((float(cl.size()) if cl is Array else J.length_(cl))) else {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (-1.0), "id": null})
		if L_GameData.S is Dictionary: L_GameData.S["mod"] = L_GamePlaylog.chSeeded(_f5, (L_GamePlaylog.CH_SYS.get("curse") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "curse")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		else: J.sk(L_GameData.S, "mod", L_GamePlaylog.chSeeded(_f5, (L_GamePlaylog.CH_SYS.get("curse") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "curse")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
		pass
	return (L_GameData.S.get("mod") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mod"))

static func shadowK():
	return (ECLIPSE_SHADOW if J.eq(omen(), "eclipse") else 1.0)

static func foeCrit():
	return J.add(J.add((0.25 - J.n((ECLIPSE_CRIT if J.eq(omen(), "eclipse") else 0.0))), L_GameRift.sigCrit()), L_GameValley.mistCrit())

static func roomStart(list = null):
	L_GamePlayer.cmdSync()
	L_GamePhyl.formRoom(list)
	L_GameWorkshop.consRoom()
	if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
		J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sgnU", 0.0)
		J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "reapRs", 0.0)
		pass
	foeRise(list)
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		J.del(m, "sx")
		if (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) and J.t(L_GameSkillsMarket.hasTrait(m, "swift"))):
			addSt(m, "hasted", 2.0)
			pass
		pass
	L_GameKits.echoRoom()
	L_GameKits.kitSeen(list)
	J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mk")
	if J.eq(omen(), "soulstorm"):
		L_GamePhasesTown.gainSoul()
		pass
	L_GamePantheon.godOmenRoom(list)
	if J.t(L_GameFaithStory.hasMod("bonearmor", "a")):
		J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", J.m_max_v([(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield")) else 0.0), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.OSSIFIED)))]))
		pass
	planFoes()
	L_GameProgression.progRoom()

static func foeRise(list = null):
	L_GameProgression.progFoes(list)
	for e in J.iter(list):
		L_GamePantheon.godOmenRise(e)
		if J.eq(omen(), "soulstorm"):
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(STORM_ATK)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(STORM_ATK)))]))
			pass
		if J.t(L_GamePhasesTown.hasAff(e, "swift")):
			addSt(e, "hasted", 3.0)
			pass
		pass

static func dayOmen():
	if (not J.t((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen"))) or (not J.eq(J.g((L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		var f = (L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))
		var ao = (false if ((f is Array or f is Dictionary or (f and f == f)) and J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else L_GameAsc.ascOmen())
		if L_GameData.S is Dictionary: L_GameData.S["omen"] = ({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (f.get("id") if f is Dictionary else J.g(f, "id"))} if ((f is Array or f is Dictionary or (f and f == f)) and J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else ({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (ao if J.t(L_GamePhasesTown.anyClear()) else null)} if (not J.eq(ao, false)) else {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (L_GameData.pick(OMEN_NAT) if (J.t(L_GamePhasesTown.anyClear()) and J.lt(J.m_random(), OMEN_CHANCE)) else null)}))
		else: J.sk(L_GameData.S, "omen", ({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (f.get("id") if f is Dictionary else J.g(f, "id"))} if ((f is Array or f is Dictionary or (f and f == f)) and J.eq((f.get("day") if f is Dictionary else J.g(f, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else ({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (ao if J.t(L_GamePhasesTown.anyClear()) else null)} if (not J.eq(ao, false)) else {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (L_GameData.pick(OMEN_NAT) if (J.t(L_GamePhasesTown.anyClear()) and J.lt(J.m_random(), OMEN_CHANCE)) else null)})))
		if ((f is Array or f is Dictionary or (f and f == f)) and J.le((f.get("day") if f is Dictionary else J.g(f, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
			J.del(L_GameData.S, "omenNext")
			pass
		pass
	return (L_GameData.S.get("omen") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omen"))

static func omen():
	return (J.g(dayOmen(), "id") if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")) or J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial"))))) else null)

static func eliteBase():
	return (0.1 if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "wk")) or J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial")))) else (0.1 * (2.0 if J.eq(omen(), "bloodmoon") else 1.0)))

static func eliteChance():
	return (J.n(eliteBase()) * J.n((HARD_ELITE if J.ge(runHeat(), 1.0) else 1.0)))

static func gateMod(di = null):
	var m = dayMod()
	return ((m.get("id") if m is Dictionary else J.g(m, "id")) if J.eq((m.get("gi") if m is Dictionary else J.g(m, "gi")), di) else null)

static func runMod():
	var _t1 = ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	return ((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else null)

static func hasRunMod(id = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	return ((J.eq((r.get("mod") if r is Dictionary else J.g(r, "mod")), id) if J.t(J.eq((r.get("mod") if r is Dictionary else J.g(r, "mod")), id)) else J.eq((r.get("mod2") if r is Dictionary else J.g(r, "mod2")), id)) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r)))))

static func curseRise(di = null):
	return (J.m_max_v([0.0, ((J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - J.n(CURSE_GAP)) - J.n(J.g(J.gi(L_GameData.RK, di), "lv")))]) if (((J.t(runMod()) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))) else 0.0)

static func foeAtkMul(di = null):
	return (J.n(J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), di)) * (1.25 if J.t(hasRunMod("fury")) else 1.0))

static func bulwark(list = null):
	if J.t(hasRunMod("bulwark")):
		for e in J.iter(list):
			var _t1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 1.3))
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			pass
		pass

static func volatileBurst(e = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var d = J.m_round((J.m_min_v([(J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(VOLATILE_K)), (J.n(L_GamePlayer.pMax()) * J.n(VOLATILE_CAP))]) * (1.0 - J.n(L_GameData.allyRes(P_, "fire")))))
	var s = J.m_min_v([(P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), d])
	var _o1 = P_
	var _t2 = (J.n((_o1.get("shield") if _o1 is Dictionary else J.g(_o1, "shield"))) - J.n(s))
	if _o1 is Dictionary: _o1["shield"] = _t2
	else: J.sk(_o1, "shield", _t2)
	d = J.m_max_v([0.0, J.m_min_v([(J.n(d) - J.n(s)), (J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0)])])
	var _o3 = P_
	var _t4 = (J.n((_o3.get("hp") if _o3 is Dictionary else J.g(_o3, "hp"))) - J.n(d))
	if _o3 is Dictionary: _o3["hp"] = _t4
	else: J.sk(_o3, "hp", _t4)
	if (d is Array or d is Dictionary or (d and d == d)):
		L_GameRuns.mark("p", d, 0.0)
		J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hurt", true)
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bursts") + ((" and burns you for " + J.s(d)) if (d is Array or d is Dictionary or (d and d == d)) else ", but your ward takes it")) + "."), "bad"])

static func heatRules(lv = null):
	var _f1 = func(h = null):
		return (h.get("rule") if h is Dictionary else J.g(h, "rule"))
	return J.mc_map(J.mc_slice(HEAT, 1.0, J.add(lv, 1.0)), _f1)

static func heatRoom(list = null, di = null):
	var _f1 = func(e = null):
		return (e.get("rival") if e is Dictionary else J.g(e, "rival"))
	if (J.lt(runHeat(), 3.0) or J.mc_some(list, _f1)):
		return null
		pass
	var _f2 = func(e_1 = null):
		return (e_1.get("elite") if e_1 is Dictionary else J.g(e_1, "elite"))
	if not J.mc_some(list, _f2):
		var _f3 = func(e_2 = null):
			return (not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))))
		var c = J.mc_filter(list, _f3)
		if J.t((float(c.size()) if c is Array else J.length_(c))):
			var e_3 = L_GameData.pick(c)
			var s = L_GamePlayer.mobStats(di, (e_3.get("lvl") if e_3 is Dictionary else J.g(e_3, "lvl")), (e_3.get("hf") if e_3 is Dictionary else J.g(e_3, "hf")), (e_3.get("af") if e_3 is Dictionary else J.g(e_3, "af")), false, true)
			J.call_static("Object", "assign", [e_3, {"elite": true, "hx": 1.0, "name": ((J.s(L_GameData.pick(L_GameData.ELITE)) + " ") + J.s((e_3.get("base") if e_3 is Dictionary else J.g(e_3, "base")))), "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk"))}])
			pass
		pass
	for e_4 in J.iter(list):
		if ((J.t((e_4.get("boss") if e_4 is Dictionary else J.g(e_4, "boss"))) and J.t((e_4.get("abil") if e_4 is Dictionary else J.g(e_4, "abil")))) and not J.t((e_4.get("phase2") if e_4 is Dictionary else J.g(e_4, "phase2")))):
			if e_4 is Dictionary: e_4["phase2"] = true
			else: J.sk(e_4, "phase2", true)
			if e_4 is Dictionary: e_4["fast"] = J.add(((e_4.get("fast") if e_4 is Dictionary else J.g(e_4, "fast")) if J.t((e_4.get("fast") if e_4 is Dictionary else J.g(e_4, "fast"))) else 0.0), 1.0)
			else: J.sk(e_4, "fast", J.add(((e_4.get("fast") if e_4 is Dictionary else J.g(e_4, "fast")) if J.t((e_4.get("fast") if e_4 is Dictionary else J.g(e_4, "fast"))) else 0.0), 1.0))
			if e_4 is Dictionary: e_4["alt"] = true
			else: J.sk(e_4, "alt", true)
			if e_4 is Dictionary: e_4["abilT"] = J.m_min_v([(e_4.get("abilT") if e_4 is Dictionary else J.g(e_4, "abilT")), 2.0])
			else: J.sk(e_4, "abilT", J.m_min_v([(e_4.get("abilT") if e_4 is Dictionary else J.g(e_4, "abilT")), 2.0]))
			pass
		pass

static func foeHeat():
	var h = runHeat()
	var _t1 = runMod()
	var m = ((not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.n((J.g(J.gi(HEAT, h), "foe") if (h is Array or h is Dictionary or (h and h == h)) else 1.0)) * J.n(((DAMNED_FOE if (h is Array or h is Dictionary or (h and h == h)) else CURSE_FOE) if (m is Array or m is Dictionary or (m and m == m)) else 1.0)))

static func heatScale(list = null):
	var f = foeHeat()
	if (not (f is float and f == 1.0)):
		for e in J.iter(list):
			if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))):
				continue
				pass
			var _t1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(f)))
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(f)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(f)))]))
			pass
		pass

static func heatMax(di = null):
	return J.m_min_v([((float(HEAT.size()) if HEAT is Array else J.length_(HEAT)) - 1.0), (J.add((J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), di) if (J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) and (J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), di) != null)) else 0.0), 1.0) if ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), di))) else 0.0)])

static func heatOf(di = null):
	var _t1 = (J.gi((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")), di) if J.t((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat"))) else (L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")))
	return J.m_min_v([(_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0), heatMax(di)])

static func setHeat(di = null, lv = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(L_GameData.RK, di))) or not (J.ge(lv, 0.0) and J.le(lv, heatMax(di)))):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["heat"] = ((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")) if J.t((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat"))) else {})
	else: J.sk(L_GameData.S, "heat", ((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")) if J.t((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat"))) else {}))
	if (lv is Array or lv is Dictionary or (lv and lv == lv)):
		J.si((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")), di, lv)
		pass
	else:
		J.del((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")), di)
		pass
	return true

static func runHeat():
	var _t1 = ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	return ((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else 0.0)

static func gateFarm(di = null):
	return (1.0 if ((J.t(heatOf(di)) or J.t(gateMod(di))) or not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), di)))) else L_GameData.farmK(di, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")))

static func runFarm():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((((not (r is Array or r is Dictionary or (r and r == r)) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or J.t((r.get("heat") if r is Dictionary else J.g(r, "heat")))) or J.t(runMod())) or not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), (r.get("di") if r is Dictionary else J.g(r, "di")))))):
		return 1.0
		pass
	return L_GameData.farmK((r.get("di") if r is Dictionary else J.g(r, "di")), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))

static func heatK(k = null):
	var h = runHeat()
	if not (h is Array or h is Dictionary or (h and h == h)):
		return (runFarm() if ((k is String and k == "xp") or (k is String and k == "gold")) else 1.0)
		pass
	return (foeHeat() if (k is String and k == "foe") else (J.n(J.gi(J.gi(HEAT, h), k)) * J.n((DAMNED if J.t(runMod()) else 1.0))))

static func runResult(r = null):
	return ("cleared" if J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared"))) else ("fell" if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat") else ("fled" if J.t((r.get("fled") if r is Dictionary else J.g(r, "fled"))) else "left")))

static func runWon(r = null, res = null):
	var _t2 = (res is String and res == "cleared")
	if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		_t2 = (J.gt(((r.get("won") if r is Dictionary else J.g(r, "won")) if J.t((r.get("won") if r is Dictionary else J.g(r, "won"))) else 0.0), 0.0) if J.t(((not not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and (res is String and res == "left"))) else ((not not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and (res is String and res == "left")))
	return _t2

static func runBoss(r = null):
	var _f1 = func(e = null):
		return (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if J.t(((not J.t((e.get("dead") if e is Dictionary else J.g(e, "dead")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (e.get("boss") if e is Dictionary else J.g(e, "boss")))) else ((not J.t((e.get("dead") if e is Dictionary else J.g(e, "dead")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (e.get("boss") if e is Dictionary else J.g(e, "boss"))))
	var b = J.mc_find(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1)
	return ([(b.get("name") if b is Dictionary else J.g(b, "name")), 0.0] if (b is Array or b is Dictionary or (b and b == b)) else ([(r.get("bossK") if r is Dictionary else J.g(r, "bossK")), 1.0] if J.t((r.get("bossK") if r is Dictionary else J.g(r, "bossK"))) else null))

static func runMvp():
	var _f1 = func(m = null):
		return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
	var _f2 = func(x = null, y = null):
		return ((J.n(J.gt((y.get("hp") if y is Dictionary else J.g(y, "hp")), 0.0)) - J.n(J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0))) if J.t((J.n(J.gt((y.get("hp") if y is Dictionary else J.g(y, "hp")), 0.0)) - J.n(J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0)))) else (J.n((y.get("lvl") if y is Dictionary else J.g(y, "lvl"))) - J.n((x.get("lvl") if x is Dictionary else J.g(x, "lvl")))))
	var a = J.mc_sort(J.mc_filter(((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else []), _f1), _f2)
	var m_1 = (a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0))
	return ([((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")) if J.t((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) else (m_1.get("name") if m_1 is Dictionary else J.g(m_1, "name"))), ((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")) if J.t((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))) else ""), ((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")) if J.t((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl"))) else 1.0)] if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)) else null)

static func recordRun(target = null, r = null, res = null):
	var h = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "g": ((-1.0) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else (r.get("di") if r is Dictionary else J.g(r, "di"))), "f0": ((r.get("tw0") if r is Dictionary else J.g(r, "tw0")) if J.t((r.get("tw0") if r is Dictionary else J.g(r, "tw0"))) else 0.0), "f1": ((r.get("tw") if r is Dictionary else J.g(r, "tw")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else 0.0), "rooms": ((r.get("won") if r is Dictionary else J.g(r, "won")) if J.t((r.get("won") if r is Dictionary else J.g(r, "won"))) else 0.0), "kills": ((r.get("kills") if r is Dictionary else J.g(r, "kills")) if J.t((r.get("kills") if r is Dictionary else J.g(r, "kills"))) else 0.0), "xp": ((r.get("gained") if r is Dictionary else J.g(r, "gained")) if J.t((r.get("gained") if r is Dictionary else J.g(r, "gained"))) else 0.0), "gold": ((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), "items": ((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), "raised": ((r.get("raised") if r is Dictionary else J.g(r, "raised")) if J.t((r.get("raised") if r is Dictionary else J.g(r, "raised"))) else 0.0), "mod": ((r.get("mod") if r is Dictionary else J.g(r, "mod")) if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))) else null), "res": res}
	if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))):
		if h is Dictionary: h["heat"] = (r.get("heat") if r is Dictionary else J.g(r, "heat"))
		else: J.sk(h, "heat", (r.get("heat") if r is Dictionary else J.g(r, "heat")))
		pass
	if J.t((r.get("secret") if r is Dictionary else J.g(r, "secret"))):
		if h is Dictionary: h["sec"] = (r.get("secret") if r is Dictionary else J.g(r, "secret"))
		else: J.sk(h, "sec", (r.get("secret") if r is Dictionary else J.g(r, "secret")))
		pass
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		if h is Dictionary: h["rift"] = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
		else: J.sk(h, "rift", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
		pass
	if J.t((r.get("riftRec") if r is Dictionary else J.g(r, "riftRec"))):
		if h is Dictionary: h["rr"] = 1.0
		else: J.sk(h, "rr", 1.0)
		pass
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		if h is Dictionary: h["siege"] = 1.0
		else: J.sk(h, "siege", 1.0)
		pass
	if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))):
		if h is Dictionary: h["trial"] = (r.get("trial") if r is Dictionary else J.g(r, "trial"))
		else: J.sk(h, "trial", (r.get("trial") if r is Dictionary else J.g(r, "trial")))
		pass
	if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))):
		if h is Dictionary: h["tt"] = (r.get("tt") if r is Dictionary else J.g(r, "tt"))
		else: J.sk(h, "tt", (r.get("tt") if r is Dictionary else J.g(r, "tt")))
		pass
	if J.t((r.get("mod2") if r is Dictionary else J.g(r, "mod2"))):
		if h is Dictionary: h["m2"] = (r.get("mod2") if r is Dictionary else J.g(r, "mod2"))
		else: J.sk(h, "m2", (r.get("mod2") if r is Dictionary else J.g(r, "mod2")))
		pass
	var om = omen()
	if (om is Array or om is Dictionary or (om and om == om)):
		if h is Dictionary: h["om"] = om
		else: J.sk(h, "om", om)
		pass
	var bo = runBoss(r)
	if (bo is Array or bo is Dictionary or (bo and bo == bo)):
		if h is Dictionary: h["bo"] = bo
		else: J.sk(h, "bo", bo)
		pass
	var mv = runMvp()
	if (mv is Array or mv is Dictionary or (mv and mv == mv)):
		if h is Dictionary: h["mvp"] = mv
		else: J.sk(h, "mvp", mv)
		pass
	if h is Dictionary: h["lv"] = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	else: J.sk(h, "lv", J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))
	if J.t((r.get("dd") if r is Dictionary else J.g(r, "dd"))):
		if h is Dictionary: h["dd"] = J.m_round((r.get("dd") if r is Dictionary else J.g(r, "dd")))
		else: J.sk(h, "dd", J.m_round((r.get("dd") if r is Dictionary else J.g(r, "dd"))))
		pass
	if J.t((r.get("mh") if r is Dictionary else J.g(r, "mh"))):
		if h is Dictionary: h["mh"] = J.m_round((r.get("mh") if r is Dictionary else J.g(r, "mh")))
		else: J.sk(h, "mh", J.m_round((r.get("mh") if r is Dictionary else J.g(r, "mh"))))
		pass
	if J.t((r.get("dt") if r is Dictionary else J.g(r, "dt"))):
		if h is Dictionary: h["dt"] = J.m_round((r.get("dt") if r is Dictionary else J.g(r, "dt")))
		else: J.sk(h, "dt", J.m_round((r.get("dt") if r is Dictionary else J.g(r, "dt"))))
		pass
	if ((res is String and res == "fell") and J.t((r.get("felled") if r is Dictionary else J.g(r, "felled")))):
		if h is Dictionary: h["fb"] = (r.get("felled") if r is Dictionary else J.g(r, "felled"))
		else: J.sk(h, "fb", (r.get("felled") if r is Dictionary else J.g(r, "felled")))
		pass
	if target is Dictionary: target["hist"] = J.mc_slice(J.mc_concat(((target.get("hist") if target is Dictionary else J.g(target, "hist")) if J.t((target.get("hist") if target is Dictionary else J.g(target, "hist"))) else []), [h]), (-J.n(HIST_N)))
	else: J.sk(target, "hist", J.mc_slice(J.mc_concat(((target.get("hist") if target is Dictionary else J.g(target, "hist")) if J.t((target.get("hist") if target is Dictionary else J.g(target, "hist"))) else []), [h]), (-J.n(HIST_N))))
	var _t1 = ((target.get("life") if target is Dictionary else J.g(target, "life")) if J.t((target.get("life") if target is Dictionary else J.g(target, "life"))) else {})
	if target is Dictionary: target["life"] = _t1
	else: J.sk(target, "life", _t1)
	var L_ = _t1
	var _f2 = func(k = null):
		J.si(L_, k, (J.gi(L_, k) if J.t(J.gi(L_, k)) else 0.0))
	J.mc_forEach(LIFE_KEYS, _f2)
	var _o3 = L_
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	if (res is String and res == "cleared"):
		var _o5 = L_
		var _t6 = J.n((_o5.get("clears") if _o5 is Dictionary else J.g(_o5, "clears")))
		if _o5 is Dictionary: _o5["clears"] = _t6 + 1.0
		else: J.sk(_o5, "clears", _t6 + 1.0)
		pass
	if (res is String and res == "fell"):
		var _o7 = L_
		var _t8 = J.n((_o7.get("deaths") if _o7 is Dictionary else J.g(_o7, "deaths")))
		if _o7 is Dictionary: _o7["deaths"] = _t8 + 1.0
		else: J.sk(_o7, "deaths", _t8 + 1.0)
		pass
	if (res is String and res == "fled"):
		var _o9 = L_
		var _t10 = J.n((_o9.get("fled") if _o9 is Dictionary else J.g(_o9, "fled")))
		if _o9 is Dictionary: _o9["fled"] = _t10 + 1.0
		else: J.sk(_o9, "fled", _t10 + 1.0)
		pass
	var _o11 = L_
	var _t12 = J.add((_o11.get("rooms") if _o11 is Dictionary else J.g(_o11, "rooms")), (h.get("rooms") if h is Dictionary else J.g(h, "rooms")))
	if _o11 is Dictionary: _o11["rooms"] = _t12
	else: J.sk(_o11, "rooms", _t12)
	var _o13 = L_
	var _t14 = J.add((_o13.get("kills") if _o13 is Dictionary else J.g(_o13, "kills")), (h.get("kills") if h is Dictionary else J.g(h, "kills")))
	if _o13 is Dictionary: _o13["kills"] = _t14
	else: J.sk(_o13, "kills", _t14)
	var _o15 = L_
	var _t16 = J.add((_o15.get("xp") if _o15 is Dictionary else J.g(_o15, "xp")), (h.get("xp") if h is Dictionary else J.g(h, "xp")))
	if _o15 is Dictionary: _o15["xp"] = _t16
	else: J.sk(_o15, "xp", _t16)
	var _o17 = L_
	var _t18 = J.add(J.g(_o17, "gold"), J.g(h, "gold"))
	J.sk_acc(_o17, "gold", _t18)
	var _o19 = L_
	var _t20 = J.add((_o19.get("items") if _o19 is Dictionary else J.g(_o19, "items")), (h.get("items") if h is Dictionary else J.g(h, "items")))
	if _o19 is Dictionary: _o19["items"] = _t20
	else: J.sk(_o19, "items", _t20)
	var _o21 = L_
	var _t22 = J.add((_o21.get("raised") if _o21 is Dictionary else J.g(_o21, "raised")), (h.get("raised") if h is Dictionary else J.g(h, "raised")))
	if _o21 is Dictionary: _o21["raised"] = _t22
	else: J.sk(_o21, "raised", _t22)
	var _o23 = L_
	var _t24 = J.add((_o23.get("souls") if _o23 is Dictionary else J.g(_o23, "souls")), ((r.get("soulT") if r is Dictionary else J.g(r, "soulT")) if J.t((r.get("soulT") if r is Dictionary else J.g(r, "soulT"))) else 0.0))
	if _o23 is Dictionary: _o23["souls"] = _t24
	else: J.sk(_o23, "souls", _t24)
	var _o25 = L_
	var _t26 = J.n((_o25.get("wt") if _o25 is Dictionary else J.g(_o25, "wt")))
	if _o25 is Dictionary: _o25["wt"] = _t26 + 1.0
	else: J.sk(_o25, "wt", _t26 + 1.0)
	if J.t(runWon(r, res)):
		var _o27 = L_
		var _t28 = J.n((_o27.get("wn") if _o27 is Dictionary else J.g(_o27, "wn")))
		if _o27 is Dictionary: _o27["wn"] = _t28 + 1.0
		else: J.sk(_o27, "wn", _t28 + 1.0)
		var _o29 = L_
		var _t30 = J.n((_o29.get("stk") if _o29 is Dictionary else J.g(_o29, "stk")))
		if _o29 is Dictionary: _o29["stk"] = _t30 + 1.0
		else: J.sk(_o29, "stk", _t30 + 1.0)
		pass
	else:
		if ((res is String and res == "fell") or (res is String and res == "fled")):
			if L_ is Dictionary: L_["stk"] = 0.0
			else: J.sk(L_, "stk", 0.0)
			pass
	if ((((((res is String and res == "cleared") and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and J.gt((r.get("tt") if r is Dictionary else J.g(r, "tt")), 0.0)):
		var _o31 = L_
		var _t32 = J.add((_o31.get("ct") if _o31 is Dictionary else J.g(_o31, "ct")), (r.get("tt") if r is Dictionary else J.g(r, "tt")))
		if _o31 is Dictionary: _o31["ct"] = _t32
		else: J.sk(_o31, "ct", _t32)
		var _o33 = L_
		var _t34 = J.n((_o33.get("cn") if _o33 is Dictionary else J.g(_o33, "cn")))
		if _o33 is Dictionary: _o33["cn"] = _t34 + 1.0
		else: J.sk(_o33, "cn", _t34 + 1.0)
		pass

static func recFlash(k = null, txt = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (r is Array or r is Dictionary or (r and r == r)):
		if r is Dictionary: r["recF"] = ((r.get("recF") if r is Dictionary else J.g(r, "recF")) if J.t((r.get("recF") if r is Dictionary else J.g(r, "recF"))) else {})
		else: J.sk(r, "recF", ((r.get("recF") if r is Dictionary else J.g(r, "recF")) if J.t((r.get("recF") if r is Dictionary else J.g(r, "recF"))) else {}))
		if J.t(J.gi((r.get("recF") if r is Dictionary else J.g(r, "recF")), k)):
			return null
			pass
		J.si((r.get("recF") if r is Dictionary else J.g(r, "recF")), k, 1.0)
		pass
	L_GamePlayer.moment(("New record: " + J.s(txt)), "gold")

static func recBest(k = null, v = null, quiet = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.gt(v, 0.0)):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rec"] = ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {})
	else: J.sk(L_GameData.S, "rec", ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}))
	var o = J.gi((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k)
	if (not (o is Array or o is Dictionary or (o and o == o)) or J.gt(v, (o.get("v") if o is Dictionary else J.g(o, "v")))):
		J.si((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k, {"v": J.m_round(v), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
		if ((o is Array or o is Dictionary or (o and o == o)) and not (quiet is Array or quiet is Dictionary or (quiet and quiet == quiet))):
			recFlash(k, ((J.s(J.gi(REC_NAME, k)) + ", ") + J.mc_toLocaleString(J.m_round(v))))
			pass
		pass

static func recLow(k = null, v = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.gt(v, 0.0)):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rec"] = ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {})
	else: J.sk(L_GameData.S, "rec", ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}))
	var o = J.gi((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k)
	if (not (o is Array or o is Dictionary or (o and o == o)) or J.lt(v, (o.get("v") if o is Dictionary else J.g(o, "v")))):
		J.si((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k, {"v": J.m_round(v), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
		if (o is Array or o is Dictionary or (o and o == o)):
			recFlash(k, (((J.s(J.gi(REC_NAME, k)) + ", ") + J.mc_toLocaleString(J.m_round(v))) + " turns"))
			pass
		pass

static func recV(k = null):
	var _t1 = (J.gi((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k) if J.t(((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return ((J.g(J.gi((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k), "v") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g(J.gi((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), k), "v") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else 0.0)

static func towerSplit(r = null):
	if r is Dictionary: r["twT"] = ((r.get("twT") if r is Dictionary else J.g(r, "twT")) if J.t((r.get("twT") if r is Dictionary else J.g(r, "twT"))) else [0.0])
	else: J.sk(r, "twT", ((r.get("twT") if r is Dictionary else J.g(r, "twT")) if J.t((r.get("twT") if r is Dictionary else J.g(r, "twT"))) else [0.0]))
	J.mc_push((r.get("twT") if r is Dictionary else J.g(r, "twT")), ((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0))
	var n = J.length_((r.get("twT") if r is Dictionary else J.g(r, "twT")))
	if J.gt(n, TW_SPLIT):
		recLow("tw10", J.m_max_v([1.0, (J.n(J.gi((r.get("twT") if r is Dictionary else J.g(r, "twT")), (J.n(n) - 1.0))) - J.n(J.gi((r.get("twT") if r is Dictionary else J.g(r, "twT")), ((J.n(n) - 1.0) - J.n(TW_SPLIT)))))]))
		pass

static func riftFast(r = null):
	var m = (J.m_floor(J.div(J.n((r.get("rift") if r is Dictionary else J.g(r, "rift"))), J.n(RIFT_BAND))) * J.n(RIFT_BAND))
	if (not J.ge(m, RIFT_BAND) or not J.gt((r.get("tt") if r is Dictionary else J.g(r, "tt")), 0.0)):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rec"] = ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {})
	else: J.sk(L_GameData.S, "rec", ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}))
	var _t1 = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF") if J.t(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF")) else {})
	J.sk((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF", _t1)
	var F = _t1
	var o = J.gi(F, m)
	if (not (o is Array or o is Dictionary or (o and o == o)) or J.lt((r.get("tt") if r is Dictionary else J.g(r, "tt")), (o.get("t") if o is Dictionary else J.g(o, "t")))):
		J.si(F, m, {"t": (r.get("tt") if r is Dictionary else J.g(r, "tt")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "d": (r.get("rift") if r is Dictionary else J.g(r, "rift"))})
		if (o is Array or o is Dictionary or (o and o == o)):
			L_GamePlayer.moment((((("New record: Rift depth " + J.s(m)) + "+ in ") + J.s((r.get("tt") if r is Dictionary else J.g(r, "tt")))) + " turns"), "gold")
			pass
		pass

static func riftFastBest(min_ = null):
	var _t1 = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "riftF") if J.t(((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	var F = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {})
	var b = INF
	for m in J.keys(F):
		if (J.ge(J.n(m), min_) and J.lt(J.g(J.gi(F, m), "t"), b)):
			b = J.g(J.gi(F, m), "t")
			pass
		pass
	return b

static func recArmy():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
		return null
		pass
	var lv = 0.0
	for m in J.iter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))):
		if (((m is Array or m is Dictionary or (m and m == m)) and not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) and J.gt((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), lv)):
			lv = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
			pass
		pass
	recBest("mlv", lv, true)
	recBest("held", J.g(L_GameData.S, "gold"), true)

static func recRun(r = null, res = null):
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
		pass
	recBest("kills", ((r.get("kills") if r is Dictionary else J.g(r, "kills")) if J.t((r.get("kills") if r is Dictionary else J.g(r, "kills"))) else 0.0))
	recBest("gold", ((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0))
	if (res == null):
		res = runResult(r)
		pass
	if (not (res is String and res == "fell")):
		recBest("taken", ((r.get("dt") if r is Dictionary else J.g(r, "dt")) if J.t((r.get("dt") if r is Dictionary else J.g(r, "dt"))) else 0.0))
		pass
	var _t1 = (J.g((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")), "stk") if J.t((L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life"))) else (L_GameData.S.get("life") if L_GameData.S is Dictionary else J.g(L_GameData.S, "life")))
	recBest("streak", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0))
	var om = omen()
	if ((om is Array or om is Dictionary or (om and om == om)) and (not (res is String and res == "fell"))):
		L_GamePlayer.tally("omenRuns")
		L_GamePlayer.tally(("om_" + J.s(om)))
		if J.t(runWon(r, res)):
			L_GamePlayer.tally("omenWins")
			L_GamePlayer.tally(("omw_" + J.s(om)))
			pass
		pass
	if (((((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep")))) and J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared")))) and J.gt((r.get("tt") if r is Dictionary else J.g(r, "tt")), 0.0)):
		if L_GameData.S is Dictionary: L_GameData.S["rec"] = ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {})
		else: J.sk(L_GameData.S, "rec", ((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")) if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else {}))
		var _t2 = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast") if J.t(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast")) else {})
		J.sk((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast", _t2)
		var f = _t2
		var o = J.gi(f, (r.get("di") if r is Dictionary else J.g(r, "di")))
		if (not (o is Array or o is Dictionary or (o and o == o)) or J.lt((r.get("tt") if r is Dictionary else J.g(r, "tt")), (o.get("t") if o is Dictionary else J.g(o, "t")))):
			J.si(f, (r.get("di") if r is Dictionary else J.g(r, "di")), {"t": (r.get("tt") if r is Dictionary else J.g(r, "tt")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "heat": ((r.get("heat") if r is Dictionary else J.g(r, "heat")) if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))) else 0.0)})
			if (o is Array or o is Dictionary or (o and o == o)):
				L_GamePlayer.moment((((("New record: " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "name"))) + " in ") + J.s((r.get("tt") if r is Dictionary else J.g(r, "tt")))) + (" turn" if J.eq((r.get("tt") if r is Dictionary else J.g(r, "tt")), 1.0) else " turns")), "gold")
				pass
			pass
		pass

static func rollDoors(r = null):
	if ((J.t(L_GameAbbey.scriptRoom(r)) and (not J.eq((r.get("quiet") if r is Dictionary else J.g(r, "quiet")), "script"))) and J.eq(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 2.0))):
		return ["script"]
		pass
	if J.ge(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)):
		return ["boss"]
		pass
	var pool = ["elite", "elite", "elite", "rest", "rest", "treasure"]
	var out = ["fight"]
	var n = (2.0 if (J.m_random() < 0.4) else 1.0)
	while (J.lt((float(out.size()) if out is Array else J.length_(out)), J.add(1.0, n)) and J.t((float(pool.size()) if pool is Array else J.length_(pool)))):
		var k = L_GameData.pick(pool)
		J.mc_push(out, k)
		var _f1 = func(x = null):
			return (not J.eq(x, k))
		pool = J.mc_filter(pool, _f1)
		pass
	return L_GameNemesis.nemDoor(r, L_GameBrew.brewDoors(r, L_GameAsc.ascDoors(r, out)))

static func roomKind():
	var _t1 = ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	return ((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "roomKind") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "roomKind") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else null)

static func quietRoom(kind = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var m = null
	if r is Dictionary: r["corpses"] = []
	else: J.sk(r, "corpses", [])
	if r is Dictionary: r["spoils"] = []
	else: J.sk(r, "spoils", [])
	if r is Dictionary: r["lostLoot"] = []
	else: J.sk(r, "lostLoot", [])
	if r is Dictionary: r["events"] = []
	else: J.sk(r, "events", [])
	if r is Dictionary: r["lastXp"] = 0.0
	else: J.sk(r, "lastXp", 0.0)
	if r is Dictionary: r["lastGold"] = 0.0
	else: J.sk(r, "lastGold", 0.0)
	if r is Dictionary: r["lastTroph"] = {}
	else: J.sk(r, "lastTroph", {})
	if r is Dictionary: r["enemies"] = []
	else: J.sk(r, "enemies", [])
	if (kind is String and kind == "rest"):
		if P_ is Dictionary: P_["hp"] = J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(REST_HEAL))))])
		else: J.sk(P_, "hp", J.m_min_v([L_GamePlayer.pMax(), J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(REST_HEAL))))]))
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n(REST_HEAL))))])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.n(REST_HEAL))))]))
		var _f1 = func(x = null):
			if x is Dictionary: x["hp"] = J.m_min_v([(x.get("maxHp") if x is Dictionary else J.g(x, "maxHp")), J.add((x.get("hp") if x is Dictionary else J.g(x, "hp")), J.m_round((J.n((x.get("maxHp") if x is Dictionary else J.g(x, "maxHp"))) * J.n(REST_HEAL))))])
			else: J.sk(x, "hp", J.m_min_v([(x.get("maxHp") if x is Dictionary else J.g(x, "maxHp")), J.add((x.get("hp") if x is Dictionary else J.g(x, "hp")), J.m_round((J.n((x.get("maxHp") if x is Dictionary else J.g(x, "maxHp"))) * J.n(REST_HEAL))))]))
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		m = "You rest among the bones. You and your army recover."
		J.fcall(L_Scenes.sfx, ["heal"])
		pass
	else:
		if (kind is String and kind == "script"):
			m = "The Scriptorium. Rows of drowned scribes, and the Ledger open at the page of your dead. You may cross out one name, or walk on."
			L_GameFaithStory.unlockStory("abbey4", r)
			J.fcall(L_Scenes.sfx, ["skill"])
			pass
		else:
			var g = J.m_round(((((15.0 + (J.n(L_GameForge.softLv((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))) * 5.0)) * J.n(J.add(1.0, (r.get("di") if r is Dictionary else J.g(r, "di"))))) * J.n(L_GameData.ngpReward())) * (1.0 + J.div(J.n(L_GameFaithStory.xb("goldp")), 100.0))))
			var _o2 = L_GameData.S
			var _t3 = J.add(J.g(_o2, "gold"), g)
			J.sk_acc(_o2, "gold", _t3)
			if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g)
			else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g))
			if r is Dictionary: r["lastGold"] = g
			else: J.sk(r, "lastGold", g)
			var it = L_GameRuns.addItem(L_GameData.pickRow(L_GameData.tableFor((r.get("di") if r is Dictionary else J.g(r, "di")), "vanguard", true, false)))
			if (it is Array or it is Dictionary or (it and it == it)):
				J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
				if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
				else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
				pass
			m = (((("The vault gives up " + J.s(g)) + " gold") + ((" and " + J.s(L_GameSkillsMarket.withArticle(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name")))) if (it is Array or it is Dictionary or (it and it == it)) else "")) + ".")
			J.fcall(L_Scenes.sfx, ["coin"])
			pass
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "ok"})
	if r is Dictionary: r["quiet"] = kind
	else: J.sk(r, "quiet", kind)
	var _f4 = func():
		return rollDoors(r)
	if r is Dictionary: r["doors"] = L_GamePlaylog.chSeeded(_f4, (L_GamePlaylog.CH_SYS.get("doors") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "doors")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), (r.get("room") if r is Dictionary else J.g(r, "room")), J.bor((r.get("rift") if r is Dictionary else J.g(r, "rift")), 0.0))
	else: J.sk(r, "doors", L_GamePlaylog.chSeeded(_f4, (L_GamePlaylog.CH_SYS.get("doors") if L_GamePlaylog.CH_SYS is Dictionary else J.g(L_GamePlaylog.CH_SYS, "doors")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), (r.get("room") if r is Dictionary else J.g(r, "room")), J.bor((r.get("rift") if r is Dictionary else J.g(r, "rift")), 0.0)))
	preRooms(r)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	L_GamePlaylog.plogEnter(kind, L_GamePlaylog.PLOG_OF)
	L_GamePlaylog.PLOG_OF = null

static func preRooms(r = null):
	if r is Dictionary: r["pre"] = null
	else: J.sk(r, "pre", null)
	for k in J.iter(((r.get("doors") if r is Dictionary else J.g(r, "doors")) if J.t((r.get("doors") if r is Dictionary else J.g(r, "doors"))) else [])):
		if (((k is String and k == "fight") or (k is String and k == "elite")) or (k is String and k == "nem")):
			if r is Dictionary: r["pre"] = ((r.get("pre") if r is Dictionary else J.g(r, "pre")) if J.t((r.get("pre") if r is Dictionary else J.g(r, "pre"))) else {})
			else: J.sk(r, "pre", ((r.get("pre") if r is Dictionary else J.g(r, "pre")) if J.t((r.get("pre") if r is Dictionary else J.g(r, "pre"))) else {}))
			J.si((r.get("pre") if r is Dictionary else J.g(r, "pre")), k, L_GameRuns.buildRoom(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0), k))
			pass
		pass

static func doorSight(di = null):
	var ms = J.g(J.gi(L_GameData.DUNGEONS, di), "mobs")
	var need_ = J.m_min_v([2.0, (float(ms.size()) if ms is Array else J.length_(ms))])
	var _f1 = func(id = null):
		var _f2 = func(t = null):
			return J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), id)
		var at = J.mc_findIndex(L_GameData.MASTERY, _f2)
		var _f3 = func(m = null):
			return J.ge(J.mc_indexOf(L_GameData.MASTERY, L_GameData.masteryOf((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))), at)
		return J.length_(J.mc_filter(ms, _f3))
	var n = _f1
	return J.m_max_v([0.0, (J.n(L_GameBrew.brewSight(di, L_GameCollection.collSight((2.0 if J.ge(J.fcall(n, ["known"]), need_) else (1.0 if J.ge(J.fcall(n, ["studied"]), need_) else 0.0))))) - J.n(L_GameWx.wxSight()))])

static func doorBoss(di = null):
	var t = L_GameData.masteryOf(J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "boss"), 0.0))
	if ((not (t is Array or t is Dictionary or (t and t == t)) or (not J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "ledgered"))) or J.t(L_GameRivalTrials.rivalHere(di))):
		return null
		pass
	var K = (J.gi(L_GameBossKits.BOSS_KIT, J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "boss"), 0.0)) if (L_GameBossKits.BOSS_KITS_ON is Array or L_GameBossKits.BOSS_KITS_ON is Dictionary or (L_GameBossKits.BOSS_KITS_ON and L_GameBossKits.BOSS_KITS_ON == L_GameBossKits.BOSS_KITS_ON)) else L_GameBossKits.BOSS_KITS_ON)
	if (K is Array or K is Dictionary or (K and K == K)):
		var _f1 = func(m = null):
			return ((J.s(J.g(J.gi(BOSS_ABIL, m), "name")) + ": ") + J.s((J.g(chargeInfo({"charging": true, "hp": 1.0, "move": m}), "hint") if J.t(J.g(J.gi(BOSS_ABIL, m), "warn")) else (J.gi(DOOR_TIP, m) if J.t(J.gi(DOOR_TIP, m)) else J.mc_replace(J.g(J.gi(BOSS_ABIL, m), "desc"), _RE1, "")))))
		var ans = _f1
		var _f2 = func(m_1 = null):
			return J.g(J.gi(BOSS_ABIL, m_1), "name")
		return {"name": J.mc_join(J.mc_map((K.get("moves") if K is Dictionary else J.g(K, "moves")), _f2), " · "), "tip": J.mc_join(J.mc_concat(J.mc_map((K.get("moves") if K is Dictionary else J.g(K, "moves")), ans), ([("Second phase: " + J.s(J.g(J.gi(L_GameBossKits.TWISTS, (K.get("twist") if K is Dictionary else J.g(K, "twist"))), "name"))), J.g(J.gi(L_GameBossKits.TWISTS, (K.get("twist") if K is Dictionary else J.g(K, "twist"))), "desc")] if J.t((K.get("twist") if K is Dictionary else J.g(K, "twist"))) else []), ([("Hazard: " + J.s(J.g(J.gi(L_GameBossKits.HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "name"))), J.g(J.gi(L_GameBossKits.HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "desc")] if J.t((K.get("hazard") if K is Dictionary else J.g(K, "hazard"))) else [])), ". ")}
		pass
	var mv = J.gi(GATE_ABIL, di)
	var A_ = J.gi(BOSS_ABIL, mv)
	return {"name": (A_.get("name") if A_ is Dictionary else J.g(A_, "name")), "tip": (J.g(chargeInfo({"charging": true, "hp": 1.0, "move": mv}), "hint") if J.t((A_.get("warn") if A_ is Dictionary else J.g(A_, "warn"))) else J.gi(DOOR_TIP, mv))}

static func setCount(si = null):
	var _f1 = func(sl = null):
		var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		var d = (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)
		var _t2 = ((not J.t((d.get("rival") if d is Dictionary else J.g(d, "rival")))) if J.t(((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if (d is Array or d is Dictionary or (d and d == d)) else d)) else ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if (d is Array or d is Dictionary or (d and d == d)) else d))
		return (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), si) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f1)) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))) else 0.0)

static func setB(k = null):
	var n = 0.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(SET_BONUS.size()) if SET_BONUS is Array else J.length_(SET_BONUS)))):
			break
		var c = setCount(i)
		if J.ge(c, 2.0):
			n = J.add(n, (J.gi(J.gi(J.gi(SET_BONUS, i), 2.0), k) if J.t(J.gi(J.gi(J.gi(SET_BONUS, i), 2.0), k)) else 0.0))
			pass
		if J.ge(c, 3.0):
			n = J.add(n, (J.gi(J.gi(J.gi(SET_BONUS, i), 3.0), k) if J.t(J.gi(J.gi(J.gi(SET_BONUS, i), 3.0), k)) else 0.0))
			pass
		pass
	return n

static func usetCount(i = null):
	var _f1 = func(id = null):
		var _f2 = func(sl = null):
			return (J.eq(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl), "id"), id) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
		return J.mc_some(L_GameData.GEAR_SLOTS, _f2)
	return (J.length_(J.mc_filter(J.g(J.gi(USET, i), "ids"), _f1)) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))) else 0.0)

static func usetB(k = null):
	var n = 0.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(USET.size()) if USET is Array else J.length_(USET)))):
			break
		var c = usetCount(i)
		if J.ge(c, 2.0):
			n = J.add(n, (J.gi(J.gi(J.g(J.gi(USET, i), "b"), 2.0), k) if J.t(J.gi(J.gi(J.g(J.gi(USET, i), "b"), 2.0), k)) else 0.0))
			pass
		if J.ge(c, 3.0):
			n = J.add(n, (J.gi(J.gi(J.g(J.gi(USET, i), "b"), 3.0), k) if J.t(J.gi(J.gi(J.g(J.gi(USET, i), "b"), 3.0), k)) else 0.0))
			pass
		pass
	return n

static var _RE0 = J.re("^the ", "")
static var _RE1 = J.re("\\.$", "")
