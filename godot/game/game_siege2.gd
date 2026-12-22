# Translated from src/game-siege2.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameSiege2
extends RefCounted

static var STIERS_ON = null
static var STIER_MAX = null
static var STIER_UP = null
static var STIER_PAY = null
static var STIER_K = null
# The living keep up once you out-level the hardest gate open to you (C2): +6% HP and attack a level from 8 past it to
# 32 past it. Before, a siege stopped growing there and day 50 on was held 95%. The top tiers' own numbers in STIER_K
# are read with this on: a Purge is only fought far past the last gate, so 3.2 there is ~9 in the field.
static var SIEGE_RISE = null
static var SIEGE_RISE_AT = null
static var WITCH_MARK = null
static var SERMON_K = null
static var MARTYR_HP = null
static var ABSOLVE_HEAL = null
static var ABSOLVE_DR = null
static var STIERS = null
static var SIEGE2_FOES = null
static var STIER_WAVES = null
static var SIEGE_BOSSES = null
static var STIER_BOSS = null
static var SBOSS_F = null
static var ROAD_IDS = null
static var ROADS = null
static var SBOSS_PASSIVE = null
static var PEACE_DAYS = null
static var PEACE_DREAD = null
static var PURGE_RESET = null
static var STIER_NOTICE = null
static var CATAPULT_K = null
static var PALISADE_K = null
static var OIL_K = null
static var CALTROP_K = null
static var WARD_BLOCK = null
static var WORKS = null
static var WORK_IDS = null
static var SIEGE_ARC = null

static func _top():
	STIERS_ON = true
	STIER_MAX = 5.0
	STIER_UP = 2.0
	STIER_PAY = [1.0, 1.2, 1.4, 1.7, 2.0]
	STIER_K = [1.2, 2.8, 5.0, 4.7, 3.2]
	SIEGE_RISE = 1.06
	SIEGE_RISE_AT = [8.0, 32.0]
	WITCH_MARK = 1.5
	SERMON_K = 1.2
	MARTYR_HP = 0.3
	ABSOLVE_HEAL = 0.2
	ABSOLVE_DR = 0.5
	STIERS = J.data("game_siege2", "STIERS")
	SIEGE2_FOES = J.data("game_siege2", "SIEGE2_FOES")
	J.call_static("Object", "assign", [L_GameKits.KIT_OF, {"Templar Shieldwall": "shield", "Flagellant": "frenzy", "Relic Bearer": "banner", "Exorcist": "sapper", "Pyre Priest": "bomb", "Hound Master": "pack", "War Hound": "pack"}])
	STIER_WAVES = J.data("game_siege2", "STIER_WAVES")
	SIEGE_BOSSES = [L_GamePhasesTown.SIEGE_BOSS, "The Witchfinder General", "The Saint of Pyres", "The Grand Inquisitor"]
	STIER_BOSS = [0.0, 0.0, 1.0, 2.0, 3.0]
	SBOSS_F = {"Inquisitor Captain": [1.0, 1.0], "The Witchfinder General": [1.1, 1.05], "The Saint of Pyres": [1.15, 1.1], "The Grand Inquisitor": [1.25, 1.15]}
	var _f1 = func(f = null):
		return J.mc_push(L_GamePhasesTown.SIEGE_NAMES, (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))
	J.mc_forEach(J.call_static("Object", "values", [SIEGE2_FOES]), _f1)
	var _f2 = func(n = null):
		return J.mc_push(L_GamePhasesTown.SIEGE_NAMES, n)
	J.mc_forEach(J.mc_slice(SIEGE_BOSSES, 1.0), _f2)
	ROAD_IDS = ["north", "river", "grave"]
	ROADS = J.data("game_siege2", "ROADS")
	J.call_static("Object", "assign", [L_GameGateRules.BOSS_ABIL, J.data("game_siege2", "BOSS_ABIL+")])
	if L_GameBossKits.TWISTS is Dictionary: L_GameBossKits.TWISTS["absolve"] = {"name": "Absolution", "desc": "Heals every attacker for 20% of its max HP, and takes 50% less damage while any Templar Shieldwall stands."}
	else: J.sk(L_GameBossKits.TWISTS, "absolve", {"name": "Absolution", "desc": "Heals every attacker for 20% of its max HP, and takes 50% less damage while any Templar Shieldwall stands."})
	J.call_static("Object", "assign", [L_GameBossKits.BOSS_KIT, J.data("game_siege2", "BOSS_KIT+")])
	SBOSS_PASSIVE = {"The Witchfinder General": ["Iron Faith", "Cannot be Hexed or Sundered."], "The Saint of Pyres": ["Martyr", "The first time it falls, it rises again at 30% HP."]}
	J.call_static("Object", "assign", [L_GameFaithStory.BOSS_LINES, J.data("game_siege2", "BOSS_LINES+")])
	J.call_static("Object", "assign", [L_GamePhasesTown.PHASE_LINES, {"The Grand Inquisitor": "Templars, to me! I absolve you all of what comes next."}])
	PEACE_DAYS = 20.0
	PEACE_DREAD = 10.0
	PURGE_RESET = 3.0
	STIER_NOTICE = {"throne": "The Inquisition hears that the Throne of Ash is broken. It counts as a siege you held: the sieges draw closer to the next tier.", "phyl": "The Inquisition hears that you bound your soul to a phylactery. It counts as a siege you held: the sieges draw closer to the next tier.", "rival": "The Inquisition hears that the rival keeper is finished, and only you are left. It counts as a siege you held: the sieges draw closer to the next tier."}
	CATAPULT_K = 0.08
	PALISADE_K = 0.15
	OIL_K = 0.15
	CALTROP_K = 0.04
	WARD_BLOCK = ["decree", "hymn", "verse", "nothing"]
	WORKS = J.data("game_siege2", "WORKS")
	WORK_IDS = J.call_static("Object", "keys", [WORKS])
	if ROADS is Dictionary: ROADS["all"] = {"name": "Every wall", "pay": 1.0, "desc": "The Purge comes at every wall at once: one more foe in every wave, and no wall to choose."}
	else: J.sk(ROADS, "all", {"name": "Every wall", "pay": 1.0, "desc": "The Purge comes at every wall at once: one more foe in every wave, and no wall to choose."})
	SIEGE_ARC = J.data("game_siege2", "SIEGE_ARC")
	J.si(L_GameForge.HF_LINES, "The Inquisition", ["fres", "will", "constitution", "hp", "ward", "atk"])
	J.si(L_GameSkillsMarket.TROPHY, "b:The Inquisition", {"name": "Heart of the Grand Inquisitor", "value": (J.n((L_GameSkillsMarket.TROPHY_VAL[5] if L_GameSkillsMarket.TROPHY_VAL is Array and L_GameSkillsMarket.TROPHY_VAL.size() > 5 else J.gi(L_GameSkillsMarket.TROPHY_VAL, 5.0))) * 40.0), "ico": "The Grand Inquisitor", "rankI": 5.0, "gate": 5.0})

static func stierRaw():
	var t = J.g(L_GamePhasesTown.sg(), "tier")
	return (t if ((J.call_static("Number", "isInteger", [t]) and J.ge(t, 1.0)) and J.le(t, STIER_MAX)) else 1.0)

static func stierShift():
	var b = J.g(L_GameDread.dreadBand(), "id")
	return ((-1.0) if (b is String and b == "calm") else (1.0 if (b is String and b == "terror") else 0.0))

static func siegeGrow(di = null) -> float:
	var d := float(J.n(L_GameData.S.player.lvl)) - float(J.n(L_GameData.sbFloor(di)))
	return pow(float(SIEGE_RISE), clampf(d, float(SIEGE_RISE_AT[0]), float(SIEGE_RISE_AT[1])) - float(SIEGE_RISE_AT[0]))

static func siegeTier():
	return (1.0 if not (STIERS_ON is Array or STIERS_ON is Dictionary or (STIERS_ON and STIERS_ON == STIERS_ON)) else (STIER_MAX if J.t(J.g(L_GamePhasesTown.sg(), "pd")) else L_GameData.clamp_(J.add(J.add(J.add(stierRaw(), stierShift()), L_GameWx.wxPyresTier()), L_GameDeep.dpSiegeEase()), 1.0, STIER_MAX)))

static func runTier():
	return (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier") if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier"))) else 1.0)

static func siegeRooms(t = null):
	t = (t if (t is Array or t is Dictionary or (t and t == t)) else siegeTier())
	return (L_GamePhasesTown.SIEGE_WAVES if J.le(t, 1.0) else J.length_(J.gi(STIER_WAVES, (J.n(t) - 1.0))))

static func siegeBossName(t = null):
	var _t1 = J.gi(SIEGE_BOSSES, J.gi(STIER_BOSS, (J.n((t if (t is Array or t is Dictionary or (t and t == t)) else runTier())) - 1.0)))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else L_GamePhasesTown.SIEGE_BOSS)

static func siegeRoad():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and J.t(J.gi(ROADS, (r.get("road") if r is Dictionary else J.g(r, "road"))))):
		return (r.get("road") if r is Dictionary else J.g(r, "road"))
	if ((STIERS_ON is Array or STIERS_ON is Dictionary or (STIERS_ON and STIERS_ON == STIERS_ON)) and J.t(J.g(L_GamePhasesTown.sg(), "pd"))):
		return "all"
	return (J.g(L_GamePhasesTown.sg(), "road") if (J.t(J.gi(ROADS, J.g(L_GamePhasesTown.sg(), "road"))) and (not J.eq(J.g(L_GamePhasesTown.sg(), "road"), "all"))) else "grave")

static func siegeRoadPick(k = null):
	if ((not (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege") or (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and J.t(L_GamePhasesTown.siegeWarned()))) or not J.mc_includes(ROAD_IDS, k)) or J.eq(siegeRoad(), "all")):
		return false
	if (k is String and k == "grave"):
		J.del(L_GamePhasesTown.sg(), "road")
		pass
	else:
		var _o1 = L_GamePhasesTown.sg()
		var _t2 = k
		if _o1 is Dictionary: _o1["road"] = _t2
		else: J.sk(_o1, "road", _t2)
		pass
	return true

static func siegePay2():
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) else null)
	return (J.n(J.gi(STIER_PAY, (J.n((((r.get("tier") if r is Dictionary else J.g(r, "tier")) if J.t((r.get("tier") if r is Dictionary else J.g(r, "tier"))) else 1.0) if (r is Array or r is Dictionary or (r and r == r)) else siegeTier())) - 1.0))) * J.n(J.g(J.gi(ROADS, siegeRoad()), "pay")))

static func stierMove(won = null):
	if not (STIERS_ON is Array or STIERS_ON is Dictionary or (STIERS_ON and STIERS_ON == STIERS_ON)):
		return null
	var g = L_GamePhasesTown.sg()
	var t = stierRaw()
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) else null)
	siegeDeeds(r, won)
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("purge") if r is Dictionary else J.g(r, "purge")))):
		purgeEnd(won)
		return null
	if (won is Array or won is Dictionary or (won and won == won)):
		stierStep(g, t)
		return null
	if J.t((g.get("streak") if g is Dictionary else J.g(g, "streak"))):
		if g is Dictionary: g["streak"] = 0.0
		else: J.sk(g, "streak", 0.0)
		pass
	if J.gt(t, 1.0):
		if g is Dictionary: g["tier"] = (J.n(t) - 1.0)
		else: J.sk(g, "tier", (J.n(t) - 1.0))
		L_GamePlayer.notify((((("The living think you broken: sieges fall back to tier " + J.s((g.get("tier") if g is Dictionary else J.g(g, "tier")))) + ", ") + J.s(J.g(J.gi(STIERS, (J.n((g.get("tier") if g is Dictionary else J.g(g, "tier"))) - 1.0)), "name"))) + "."), "ok")
		pass

# One step toward the next siege tier: a held siege, or a deed the Inquisition hears of (stierNotice).
static func stierStep(g = null, t = null):
	var s = (J.bor((g.get("streak") if g is Dictionary else J.g(g, "streak")), 0.0) + 1.0)
	if (J.ge(s, STIER_UP) and J.lt(t, STIER_MAX)):
		if g is Dictionary: g["tier"] = J.add(t, 1.0)
		else: J.sk(g, "tier", J.add(t, 1.0))
		if g is Dictionary: g["streak"] = 0.0
		else: J.sk(g, "streak", 0.0)
		L_GamePlayer.tally("stierUp")
		if J.gt((g.get("tier") if g is Dictionary else J.g(g, "tier")), J.bor(L_GamePlayer.T_("stierTop"), 0.0)):
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "stierTop", (g.get("tier") if g is Dictionary else J.g(g, "tier")))
			pass
		L_GamePlayer.notify(((((("The Inquisition takes your measure: the next sieges come at tier " + J.s((g.get("tier") if g is Dictionary else J.g(g, "tier")))) + ", ") + J.s(J.g(J.gi(STIERS, (J.n((g.get("tier") if g is Dictionary else J.g(g, "tier"))) - 1.0)), "name"))) + ". ") + J.s(J.g(J.gi(STIERS, (J.n((g.get("tier") if g is Dictionary else J.g(g, "tier"))) - 1.0)), "rule"))), "bad")
		stierAfter(g, t)
		pass
	else:
		if g is Dictionary: g["streak"] = s
		else: J.sk(g, "streak", s)
		pass

# The Inquisition hears of a great deed of the dead (STIER_NOTICE: the Throne of Ash broken, a phylactery bound, the
# rival ended) and it counts as a held siege toward the next tier, once each per cycle. Only while sieges come.
static func stierNotice(id = null):
	if not (STIERS_ON is Array or STIERS_ON is Dictionary or (STIERS_ON and STIERS_ON == STIERS_ON)) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) or not STIER_NOTICE.has(id):
		return false
	var g = L_GamePhasesTown.sg()
	var nt = g.get("nt") if g is Dictionary and g.get("nt") is Dictionary else {}
	if J.t(nt.get(id)) or J.t(g.get("pd")):
		return false
	nt[id] = 1.0
	g["nt"] = nt
	L_GamePlayer.tally("stierNotice")
	L_GamePlayer.notify(STIER_NOTICE[id], "bad")
	stierStep(g, stierRaw())
	return true

static func siegeBurnPick(t = null):
	if J.lt((t if (t is Array or t is Dictionary or (t and t == t)) else siegeTier()), 4.0):
		return null
	var g = L_GamePhasesTown.sg()
	var _f1 = func(k = null):
		var _t2 = (J.gt(L_GamePhasesTown.bl(k), 0.0) if J.t(J.gi(L_GamePhasesTown.SIEGE_PERK, k)) else J.gi(L_GamePhasesTown.SIEGE_PERK, k))
		return ((not J.eq(k, (g.get("guard") if g is Dictionary else J.g(g, "guard")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var ks = J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f1)
	var _f3 = func(a = null, k_1 = null):
		return (a if ((a is Array or a is Dictionary or (a and a == a)) and J.ge(L_GamePhasesTown.bl(a), L_GamePhasesTown.bl(k_1))) else k_1)
	return J.mc_reduce(ks, _f3, null)

static func sbl(k = null):
	return (0.0 if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "burnt"), k)) else L_GamePhasesTown.bl(k))

static func siegeFoe2(tok = null, lvl = null, di = null, t = null):
	if (tok is String and tok == "boss"):
		var n = siegeBossName(t)
		var f = (J.gi(SBOSS_F, n) if J.t(J.gi(SBOSS_F, n)) else [1.0, 1.0])
		var s = L_GamePlayer.mobStats(di, J.add(lvl, L_GamePhasesTown.SIEGE_BOSS_LV), (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), (f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0)), true, false)
		var _o3 = L_GameData.S
		var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
		if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
		else: J.sk(_o3, "uid", _t4 + 1.0)
		var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": n, "base": n, "role": "reaper", "rankI": di, "lvl": J.add(lvl, L_GamePhasesTown.SIEGE_BOSS_LV), "hf": (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "af": (f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0)), "boss": true, "elite": false, "maxHp": J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(L_GamePhasesTown.SIEGE_HP))), "hp": 0.0, "atk": J.m_max_v([1.0, J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(L_GamePhasesTown.SIEGE_ATK)))]), "dead": false, "living": true}
		if e is Dictionary: e["hp"] = (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))
		else: J.sk(e, "hp", (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")))
		L_GameGateRules.giveAbility(e, (L_GamePhasesTown.SIEGE_MOVE if J.eq(n, L_GamePhasesTown.SIEGE_BOSS) else J.gi(J.g(J.gi(L_GameBossKits.BOSS_KIT, n), "moves"), 0.0)))
		L_GameBossKits.giveKit(e)
		if (n is String and n == "The Witchfinder General"):
			if e is Dictionary: e["faith"] = 1.0
			else: J.sk(e, "faith", 1.0)
			pass
		if (n is String and n == "The Saint of Pyres"):
			if e is Dictionary: e["martyr"] = 1.0
			else: J.sk(e, "martyr", 1.0)
			pass
		return e
	var el = J.mc_endsWith(tok, "*")
	var k = (J.mc_slice(tok, 0.0, (-1.0)) if (el is Array or el is Dictionary or (el and el == el)) else tok)
	var F = J.gi(SIEGE2_FOES, k)
	if not (F is Array or F is Dictionary or (F and F == F)):
		return L_GamePhasesTown.siegeFoe(k, lvl, di, false, (el if (el is Array or el is Dictionary or (el and el == el)) else (k is String and k == "reaper")))
	var s_1 = L_GamePlayer.mobStats(di, lvl, (F[2] if F is Array and F.size() > 2 else J.gi(F, 2.0)), (F[3] if F is Array and F.size() > 3 else J.gi(F, 3.0)), false, el)
	var _o7 = L_GameData.S
	var _t8 = J.n((_o7.get("uid") if _o7 is Dictionary else J.g(_o7, "uid")))
	if _o7 is Dictionary: _o7["uid"] = _t8 + 1.0
	else: J.sk(_o7, "uid", _t8 + 1.0)
	var e_1 = {"id": ("e" + J.s((_t8 + 1.0))), "name": (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)), "base": (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)), "role": (F[1] if F is Array and F.size() > 1 else J.gi(F, 1.0)), "rankI": di, "lvl": lvl, "hf": (F[2] if F is Array and F.size() > 2 else J.gi(F, 2.0)), "af": (F[3] if F is Array and F.size() > 3 else J.gi(F, 3.0)), "boss": false, "elite": el, "maxHp": J.m_round((J.n((s_1.get("hp") if s_1 is Dictionary else J.g(s_1, "hp"))) * J.n(L_GamePhasesTown.SIEGE_HP))), "hp": 0.0, "atk": J.m_max_v([1.0, J.m_round((J.n((s_1.get("atk") if s_1 is Dictionary else J.g(s_1, "atk"))) * J.n(L_GamePhasesTown.SIEGE_ATK)))]), "dead": false, "living": true}
	if e_1 is Dictionary: e_1["hp"] = (e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))
	else: J.sk(e_1, "hp", (e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp")))
	return e_1

static func siegeWaveList(r = null, lvl = null, di = null):
	var t = ((r.get("tier") if r is Dictionary else J.g(r, "tier")) if J.t((r.get("tier") if r is Dictionary else J.g(r, "tier"))) else 1.0)
	var W = L_GameFights.purgeWave(r, (L_GamePhasesTown.SIEGE_WAVE if J.le(t, 1.0) else J.gi(STIER_WAVES, (J.n(t) - 1.0))))
	var toks = J.mc_slice((J.gi(W, (r.get("room") if r is Dictionary else J.g(r, "room"))) if J.t(J.gi(W, (r.get("room") if r is Dictionary else J.g(r, "room")))) else J.gi(W, ((float(W.size()) if W is Array else J.length_(W)) - 1.0))))
	var road = (r.get("road") if r is Dictionary else J.g(r, "road"))
	if (((road is String and road == "north") or (road is String and road == "all")) and ((float(toks.size()) if toks is Array else J.length_(toks)) < 5.0)):
		J.mc_push(toks, "vanguard")
		pass
	if ((road is String and road == "river") and ((float(toks.size()) if toks is Array else J.length_(toks)) > 2.0)):
		J.mc_pop(toks)
		pass
	var _f1 = func(k = null):
		return siegeFoe2(((J.s(k) + "*") if ((((road is String and road == "river") and (not (k is String and k == "boss"))) and not J.mc_endsWith(k, "*")) and (not (k is String and k == "reaper"))) else k), lvl, di, t)
	var list = J.mc_map(toks, _f1)
	J.mc_forEach(list, J.fv(L_GameFights.purgeBoss))
	var K = J.n(J.gi(STIER_K, (J.n(t) - 1.0))) * siegeGrow(di)
	if (not (K is float and K == 1.0)):
		for e in J.iter(list):
			var _t2 = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(K)))])
			if e is Dictionary: e["hp"] = _t2
			else: J.sk(e, "hp", _t2)
			if e is Dictionary: e["maxHp"] = _t2
			else: J.sk(e, "maxHp", _t2)
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(K)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(K)))]))
			pass
		pass
	if (road is String and road == "river"):
		var _f3 = func(e_1 = null):
			return (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))
		var _f4 = func(e_2 = null):
			if e_2 is Dictionary: e_2["abilT"] = J.add(((e_2.get("abilT") if e_2 is Dictionary else J.g(e_2, "abilT")) if J.t((e_2.get("abilT") if e_2 is Dictionary else J.g(e_2, "abilT"))) else 0.0), 1.0)
			else: J.sk(e_2, "abilT", J.add(((e_2.get("abilT") if e_2 is Dictionary else J.g(e_2, "abilT")) if J.t((e_2.get("abilT") if e_2 is Dictionary else J.g(e_2, "abilT"))) else 0.0), 1.0))
		J.mc_forEach(J.mc_filter(list, _f3), _f4)
		pass
	L_GameSpokes.spkSiegeWave(list, r, lvl, di)
	L_GameAfter.apprInqWave(list, r, lvl)
	return list

static func siegeBegin2(r = null):
	if ((STIERS_ON is Array or STIERS_ON is Dictionary or (STIERS_ON and STIERS_ON == STIERS_ON)) and J.t(J.g(L_GamePhasesTown.sg(), "pd"))):
		if r is Dictionary: r["purge"] = 1.0
		else: J.sk(r, "purge", 1.0)
		J.fcall(L_GameRuns.log_, ["The Purge: the Grand Inquisitor comes at every wall at once.", "bad"])
		pass
	if r is Dictionary: r["tier"] = siegeTier()
	else: J.sk(r, "tier", siegeTier())
	if r is Dictionary: r["road"] = siegeRoad()
	else: J.sk(r, "road", siegeRoad())
	if r is Dictionary: r["rooms"] = siegeRooms((r.get("tier") if r is Dictionary else J.g(r, "tier")))
	else: J.sk(r, "rooms", siegeRooms((r.get("tier") if r is Dictionary else J.g(r, "tier"))))
	L_GameFights.purgeSetup(r)
	var b = siegeBurnPick((r.get("tier") if r is Dictionary else J.g(r, "tier")))
	if (b is Array or b is Dictionary or (b and b == b)):
		if r is Dictionary: r["burnt"] = b
		else: J.sk(r, "burnt", b)
		pass
	if J.gt((r.get("tier") if r is Dictionary else J.g(r, "tier")), 1.0):
		J.fcall(L_GameRuns.log_, [((((("Tier " + J.s((r.get("tier") if r is Dictionary else J.g(r, "tier")))) + ": ") + J.s(J.g(J.gi(STIERS, (J.n((r.get("tier") if r is Dictionary else J.g(r, "tier"))) - 1.0)), "name"))) + ". ") + J.s(J.g(J.gi(STIERS, (J.n((r.get("tier") if r is Dictionary else J.g(r, "tier"))) - 1.0)), "rule"))), "bad"])
		pass
	if (not J.eq((r.get("road") if r is Dictionary else J.g(r, "road")), "grave")):
		J.fcall(L_GameRuns.log_, [((("You hold the " + J.s(J.g(J.gi(ROADS, (r.get("road") if r is Dictionary else J.g(r, "road"))), "name"))) + ". ") + J.s(J.g(J.gi(ROADS, (r.get("road") if r is Dictionary else J.g(r, "road"))), "desc"))), "ok"])
		pass
	if (b is Array or b is Dictionary or (b and b == b)):
		J.fcall(L_GameRuns.log_, [(("The crusaders fire the " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, b), "name"))) + ": its siege perk is lost for the night."), "bad"])
		pass
	L_GameSpokes.nemSiegeJoin(r)
	L_GamePlayer.tally(("road_" + J.s((r.get("road") if r is Dictionary else J.g(r, "road")))))

static func ossN():
	return (2.0 if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "road"), "grave")) else 1.0)

static func bellK():
	return (2.0 if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "road"), "north")) else 1.0)

static func siegeBossLine(r = null):
	var n = siegeBossName((r.get("tier") if r is Dictionary else J.g(r, "tier")))
	return (("The Inquisitor Captain comes through the smoke." + J.s(L_GamePantheon.captainLine())) if J.eq(n, L_GamePhasesTown.SIEGE_BOSS) else (J.s(n) + " comes through the smoke."))

static func fireKitMove4(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (mv is String and mv == "witchmark"):
		var m = L_GameBossKits.strongestMinion()
		if (m is Array or m is Dictionary or (m and m == m)):
			if m is Dictionary: m["wmk"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 4.0)
			else: J.sk(m, "wmk", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 4.0))
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " brands ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " with the Mark of the Witch: it takes 50% more damage for 3 turns."), "bad"])
			pass
		else:
			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " looks for a witch to mark, but finds none."), "ok"])
			pass
		pass
	else:
		if (mv is String and mv == "pyre"):
			var _f1 = func(x = null):
				var _t2 = L_GameBossKits.hittable(x)
				return (J.gt((x.get("wmk") if x is Dictionary else J.g(x, "wmk")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			var _t3 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
			var m_1 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else L_GameBossKits.strongestMinion())
			if not (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
				J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s pyre finds no one to burn."), "ok"])
				return true
			var d = L_GameBossKits.bossHit(e, m_1, 1.8, "fire", mv)
			L_GameGateRules.addDot(m_1, "burn", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.2), 2.0)
			J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " passes the Pyre Sentence on ") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " for ") + J.s(d)) + "."), "bad"])
			pass
		else:
			if (mv is String and mv == "pillar"):
				var tot = 0.0
				var _f4 = func(a = null):
					var _t5 = L_GameBossKits.hittable(a)
					return (J.eq(L_GameGateRules.rowOf(a), "f") if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
				var _f6 = func(a_1 = null, b = null):
					return (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))))
				var _t7 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f4), _f6), 0.0)
				var f = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))
				var _f8 = func(a_2 = null):
					var _t9 = L_GameBossKits.hittable(a_2)
					return (J.eq(L_GameGateRules.rowOf(a_2), "b") if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
				var _f10 = func(a_3 = null, b_1 = null):
					return (J.n((b_1.get("maxHp") if b_1 is Dictionary else J.g(b_1, "maxHp"))) - J.n((a_3.get("maxHp") if a_3 is Dictionary else J.g(a_3, "maxHp"))))
				var _t11 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f8), _f10), 0.0)
				var b_2 = (_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))
				tot = J.add(tot, L_GameBossKits.bossHit(e, f, 1.3, "fire", mv))
				if (not J.eq(b_2, f)):
					tot = J.add(tot, L_GameBossKits.bossHit(e, b_2, 1.3, "fire", mv))
					pass
				J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " calls down a Pillar of Fire for ") + J.s(tot)) + "."), "bad"])
				pass
			else:
				if (mv is String and mv == "sermon"):
					if r is Dictionary: r["serm"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
					else: J.sk(r, "serm", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
					J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " preaches a Sermon: every attacker deals 20% more damage for 2 turns."), "bad"])
					pass
				else:
					return false
	return true

static func siegeTaken(a = null, d = null):
	return (J.m_round((J.n(d) * J.n(WITCH_MARK))) if ((((a is Array or a is Dictionary or (a and a == a)) and (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.gt((a.get("wmk") if a is Dictionary else J.g(a, "wmk")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) else d)

static func sermonK():
	return (SERMON_K if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "serm"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) else 1.0)

static func faithImm(u = null, k = null):
	return (((k is String and k == "hexed") if J.t((k is String and k == "hexed")) else (k is String and k == "sundered")) if J.t(((not not J.t((u.get("faith") if u is Dictionary else J.g(u, "faith")))) if J.t((not not (u is Array or u is Dictionary or (u and u == u)))) else (not not (u is Array or u is Dictionary or (u and u == u))))) else ((not not J.t((u.get("faith") if u is Dictionary else J.g(u, "faith")))) if J.t((not not (u is Array or u is Dictionary or (u and u == u)))) else (not not (u is Array or u is Dictionary or (u and u == u)))))

static func siegeHurt(e = null):
	if ((not J.t((e.get("martyr") if e is Dictionary else J.g(e, "martyr"))) or J.t((e.get("martyrU") if e is Dictionary else J.g(e, "martyrU")))) or J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		return null
	if e is Dictionary: e["martyrU"] = 1.0
	else: J.sk(e, "martyrU", 1.0)
	if e is Dictionary: e["hp"] = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(MARTYR_HP)))])
	else: J.sk(e, "hp", J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(MARTYR_HP)))]))
	J.del(e, "cd")
	J.del(e, "kb")
	L_GameRuns.mark(e, 0.0, (e.get("hp") if e is Dictionary else J.g(e, "hp")))
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " falls, and rises again in a pillar of flame: the Martyr (+") + J.s((e.get("hp") if e is Dictionary else J.g(e, "hp")))) + " HP)."), "bad"])
	J.fcall(L_Scenes.sfx, ["phase"])

static func siegeTwist(e = null):
	if (not J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "absolve")):
		return null
	var n = 0.0
	for f in J.iter(L_GameRuns.liveFoes()):
		var h = J.m_min_v([(J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) - J.n((f.get("hp") if f is Dictionary else J.g(f, "hp")))), J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * J.n(ABSOLVE_HEAL)))])
		if J.gt(h, 0.0):
			var _o1 = f
			var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), h)
			if _o1 is Dictionary: _o1["hp"] = _t2
			else: J.sk(_o1, "hp", _t2)
			n = J.n(n) + 1.0
			pass
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " grants Absolution: ") + J.s(n)) + " of the living mend, and it shelters behind its Templars."), "bad"])

static func absolveDr(e = null, d = null):
	var _f1 = func(o = null):
		return (J.eq((o.get("base") if o is Dictionary else J.g(o, "base")), "Templar Shieldwall") if J.t((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))) else (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e))))
	return (J.m_round((J.n(d) * J.n(ABSOLVE_DR))) if ((J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "absolve") and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1)) else d)

static func siegeRoleOf(n = null):
	if J.mc_includes(SIEGE_BOSSES, n):
		return "reaper"
	var _f1 = func(r = null):
		return J.eq(J.gi(J.gi(L_GamePhasesTown.SIEGE_FOES, r), 0.0), n)
	var a = J.mc_find(J.call_static("Object", "keys", [L_GamePhasesTown.SIEGE_FOES]), _f1)
	if (a is Array or a is Dictionary or (a and a == a)):
		return a
	var _f2 = func(f = null):
		return J.eq((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), n)
	var b = J.mc_find(J.call_static("Object", "values", [SIEGE2_FOES]), _f2)
	return ((b[1] if b is Array and b.size() > 1 else J.gi(b, 1.0)) if (b is Array or b is Dictionary or (b and b == b)) else "vanguard")

static func stierFix(g = null, q = null):
	if J.has_key(q, "tier"):
		if g is Dictionary: g["tier"] = L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("tier") if q is Dictionary else J.g(q, "tier")), 1.0)), 1.0, STIER_MAX)
		else: J.sk(g, "tier", L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("tier") if q is Dictionary else J.g(q, "tier")), 1.0)), 1.0, STIER_MAX))
		pass
	if J.has_key(q, "streak"):
		if g is Dictionary: g["streak"] = L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("streak") if q is Dictionary else J.g(q, "streak")), 0.0)), 0.0, (J.n(STIER_UP) - 1.0))
		else: J.sk(g, "streak", L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("streak") if q is Dictionary else J.g(q, "streak")), 0.0)), 0.0, (J.n(STIER_UP) - 1.0)))
		pass
	if (J.eq((q.get("rd") if q is Dictionary else J.g(q, "rd")), 1.0) or J.eq((q.get("rd") if q is Dictionary else J.g(q, "rd")), 2.0)):
		if g is Dictionary: g["rd"] = (q.get("rd") if q is Dictionary else J.g(q, "rd"))
		else: J.sk(g, "rd", (q.get("rd") if q is Dictionary else J.g(q, "rd")))
		pass
	if (J.mc_includes(ROAD_IDS, (q.get("road") if q is Dictionary else J.g(q, "road"))) and (not J.eq((q.get("road") if q is Dictionary else J.g(q, "road")), "grave"))):
		if g is Dictionary: g["road"] = (q.get("road") if q is Dictionary else J.g(q, "road"))
		else: J.sk(g, "road", (q.get("road") if q is Dictionary else J.g(q, "road")))
		pass
	stierFix2(g, q)

static func worksOwn(k = null):
	return (not not (J.t(J.g(L_GamePhasesTown.sg(), "works")) and J.t(J.gi(J.g(L_GamePhasesTown.sg(), "works"), k))))

static func workG(k = null):
	return J.m_round(((J.n(J.g(J.gi(WORKS, k), "g")) * J.n(L_GameResearch.rsWorks())) * J.n(L_GameBoard.inqWorkK())))

static func workCan(k = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not J.t(J.gi(WORKS, k)))) else (not not J.t(J.gi(WORKS, k))))
	var _t2 = (J.fcall(L_GamePhasesTown.siegeOpen, []) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t(worksOwn(k))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.ge(J.g(L_GameData.S, "gold"), workG(k)) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), J.g(J.gi(WORKS, k), "d")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func buildWork(k = null):
	if not J.t(workCan(k)):
		return false
	var W = J.gi(WORKS, k)
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(workG(k)))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((W.get("d") if W is Dictionary else J.g(W, "d"))))
	else: J.sk(L_GameData.S, "dust", (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((W.get("d") if W is Dictionary else J.g(W, "d")))))
	if (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk"))):
		J.del((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk")
		if not J.t(J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))]))):
			J.del(L_GameData.S, "board")
			pass
		pass
	var g = L_GamePhasesTown.sg()
	var w = {}
	for id in J.iter(WORK_IDS):
		if ((J.t((g.get("works") if g is Dictionary else J.g(g, "works"))) and J.t(J.gi((g.get("works") if g is Dictionary else J.g(g, "works")), id))) or J.eq(id, k)):
			J.si(w, id, 1.0)
			pass
		pass
	if g is Dictionary: g["works"] = w
	else: J.sk(g, "works", w)
	L_GamePlayer.tally("works")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func siegePeace():
	var _t1 = ((not not J.t(J.g(L_GamePhasesTown.sg(), "peace"))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	return (J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g(J.g(L_GamePhasesTown.sg(), "peace"), "until")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func purgeDue():
	return ((not not J.t(J.g(L_GamePhasesTown.sg(), "pd"))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))

static func worksWave(list = null, r = null):
	var _f1 = func(e = null):
		return J.eq(L_GameGateRules.rowOf(e), "f")
	var front = _f1
	if (J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) and J.t(worksOwn("caltrops"))):
		var _f2 = func(e_1 = null):
			return L_GameGateRules.addDot(e_1, "bleed", J.m_max_v([1.0, J.m_round((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * J.n(CALTROP_K)))]), 3.0)
		J.mc_forEach(list, _f2)
		pass
	if ((J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) and J.t(worksOwn("oil"))) and J.t(L_GameWx.wxOil())):
		var _f3 = func(e_2 = null):
			if e_2 is Dictionary: e_2["hp"] = J.m_max_v([1.0, (J.n((e_2.get("hp") if e_2 is Dictionary else J.g(e_2, "hp"))) - J.m_round(((J.n((e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp"))) * J.n(OIL_K)) * (1.0 - J.n(L_GameData.foeRes(e_2, "fire"))))))])
			else: J.sk(e_2, "hp", J.m_max_v([1.0, (J.n((e_2.get("hp") if e_2 is Dictionary else J.g(e_2, "hp"))) - J.m_round(((J.n((e_2.get("maxHp") if e_2 is Dictionary else J.g(e_2, "maxHp"))) * J.n(OIL_K)) * (1.0 - J.n(L_GameData.foeRes(e_2, "fire"))))))]))
		J.mc_forEach(J.mc_filter(list, front), _f3)
		pass
	if J.t(worksOwn("palisade")):
		var _f4 = func(m = null):
			return (J.eq(L_GameGateRules.rowOf(m), "f") if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
		var _f5 = func(m_1 = null):
			if m_1 is Dictionary: m_1["mw"] = J.m_max_v([((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw")) if J.t((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw"))) else 0.0), J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(PALISADE_K)))])
			else: J.sk(m_1, "mw", J.m_max_v([((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw")) if J.t((m_1.get("mw") if m_1 is Dictionary else J.g(m_1, "mw"))) else 0.0), J.m_round((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n(PALISADE_K)))]))
		J.mc_forEach(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f4), _f5)
		pass
	if (((J.gt((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) and J.t(worksOwn("catapult"))) and J.t((r.get("fallen") if r is Dictionary else J.g(r, "fallen")))) and J.t(J.length_((r.get("fallen") if r is Dictionary else J.g(r, "fallen"))))):
		var c = J.mc_pop((r.get("fallen") if r is Dictionary else J.g(r, "fallen")))
		var _f6 = func(e_3 = null):
			if e_3 is Dictionary: e_3["hp"] = J.m_max_v([1.0, (J.n((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp"))) - J.m_round((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * J.n(CATAPULT_K))))])
			else: J.sk(e_3, "hp", J.m_max_v([1.0, (J.n((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp"))) - J.m_round((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * J.n(CATAPULT_K))))]))
		J.mc_forEach(list, _f6)
		J.fcall(L_GameRuns.log_, [(("The Corpse catapult flings " + J.s(L_GameSkillsMarket.withArticle(((c.get("base") if c is Dictionary else J.g(c, "base")) if J.t((c.get("base") if c is Dictionary else J.g(c, "base"))) else (c.get("name") if c is Dictionary else J.g(c, "name")))))) + " back over the wall."), "ok"])
		pass
	if r is Dictionary: r["wsU"] = 0.0
	else: J.sk(r, "wsU", 0.0)

static func wardStone(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((not (r is Array or r is Dictionary or (r and r == r)) or not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or not J.t(worksOwn("wards"))) or J.t((r.get("wsU") if r is Dictionary else J.g(r, "wsU")))) or not J.mc_includes(WARD_BLOCK, mv)):
		return false
	if r is Dictionary: r["wsU"] = 1.0
	else: J.sk(r, "wsU", 1.0)
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s ") + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv), "name"))) + " breaks on the Ward stones."), "ok"])
	L_GamePlayer.tally("wardStones")
	return true

static func siegeArc(t = null):
	var g = L_GamePhasesTown.sg()
	var _f1 = func(x = null):
		return J.eq((x.get("t") if x is Dictionary else J.g(x, "t")), t)
	var a = J.mc_find(SIEGE_ARC, _f1)
	if (not (a is Array or a is Dictionary or (a and a == a)) or (J.bor((g.get("arc") if g is Dictionary else J.g(g, "arc")), 0.0) >= (J.n(t) - 1.0))):
		return null
	if g is Dictionary: g["arc"] = (J.n(t) - 1.0)
	else: J.sk(g, "arc", (J.n(t) - 1.0))
	L_GamePlayer.notify(((("From the Ledger, \"" + J.s((a.get("name") if a is Dictionary else J.g(a, "name")))) + "\": ") + J.s((a.get("m") if a is Dictionary else J.g(a, "m")))), "story")
	L_GamePlayer.moment((a.get("name") if a is Dictionary else J.g(a, "name")), "bad")

static func purgeEnd(won = null):
	var g = L_GamePhasesTown.sg()
	J.del(g, "pd")
	if g is Dictionary: g["streak"] = 0.0
	else: J.sk(g, "streak", 0.0)
	if not (won is Array or won is Dictionary or (won and won == won)):
		if g is Dictionary: g["tier"] = PURGE_RESET
		else: J.sk(g, "tier", PURGE_RESET)
		L_GamePlayer.notify((("The Purge broke your walls. The Inquisition withdraws to lick its wounds, and the sieges fall back to tier " + J.s(PURGE_RESET)) + ". It will come again."), "bad")
		return null
	var p = ((g.get("purge") if g is Dictionary else J.g(g, "purge")) if J.t((g.get("purge") if g is Dictionary else J.g(g, "purge"))) else {})
	if g is Dictionary: g["purge"] = {"won": (J.bor((p.get("won") if p is Dictionary else J.g(p, "won")), 0.0) + 1.0), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
	else: J.sk(g, "purge", {"won": (J.bor((p.get("won") if p is Dictionary else J.g(p, "won")), 0.0) + 1.0), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
	if g is Dictionary: g["peace"] = {"until": J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), PEACE_DAYS)}
	else: J.sk(g, "peace", {"until": J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), PEACE_DAYS)})
	if g is Dictionary: g["tier"] = PURGE_RESET
	else: J.sk(g, "tier", PURGE_RESET)
	if g is Dictionary: g["next"] = 0.0
	else: J.sk(g, "next", 0.0)
	L_GamePlayer.tally("purgeWon")
	if J.t(L_GameDread.dreadOn()):
		L_GameDread.dread((J.n(PEACE_DREAD) - J.n(L_GameDread.dreadOf())))
		pass
	J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Inquisition", J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Inquisition") if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Inquisition")) else 0.0), 1.0))
	L_GamePlayer.notify((("The Grand Inquisitor is dead and his Templars are scattered. The Inquisition sues for peace: no siege for " + J.s(PEACE_DAYS)) + " days, and the town is calm. His heart is yours; the Forge can work it."), "gold")
	L_GamePlayer.moment("The Purge is broken", "gold")

static func stierAfter(g = null, t0 = null):
	if J.gt((g.get("tier") if g is Dictionary else J.g(g, "tier")), t0):
		siegeArc((g.get("tier") if g is Dictionary else J.g(g, "tier")))
		if J.eq((g.get("tier") if g is Dictionary else J.g(g, "tier")), STIER_MAX):
			L_GamePlayer.tally("stier5")
			if not J.t((g.get("pd") if g is Dictionary else J.g(g, "pd"))):
				if g is Dictionary: g["pd"] = 1.0
				else: J.sk(g, "pd", 1.0)
				L_GamePlayer.notify("The Inquisition has had enough. The next siege is the Purge: the Grand Inquisitor, five waves, every wall at once.", "bad")
				pass
			pass
		pass

static func siegeDeeds(r = null, won = null):
	if (not (won is Array or won is Dictionary or (won and won == won)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
	if J.eq((r.get("road") if r is Dictionary else J.g(r, "road")), "north"):
		L_GamePlayer.tally("roadNorth")
		pass
	var _f1 = func(m = null):
		return (J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	if ((J.bor((r.get("tier") if r is Dictionary else J.g(r, "tier")), 0.0) >= 4.0) and not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)):
		L_GamePlayer.tally("pyreProof")
		pass

static func hfInfoX(boss = null):
	return ({"boss": boss, "set": 5.0, "m": (L_GameData.TM[5] if L_GameData.TM is Array and L_GameData.TM.size() > 5 else J.gi(L_GameData.TM, 5.0)), "gold": 20000.0, "dust": 80.0, "n": 3.0} if (boss is String and boss == "The Inquisition") else null)

static func stierFix2(g = null, q = null):
	var _f1 = func(x = null):
		return ((not J.call_static("Array", "isArray", [x])) if J.t((J.eq(J.typeof_(x), "object") if J.t((not not (x is Array or x is Dictionary or (x and x == x)))) else (not not (x is Array or x is Dictionary or (x and x == x))))) else (J.eq(J.typeof_(x), "object") if J.t((not not (x is Array or x is Dictionary or (x and x == x)))) else (not not (x is Array or x is Dictionary or (x and x == x)))))
	var obj = _f1
	if J.t(J.fcall(obj, [(q.get("works") if q is Dictionary else J.g(q, "works"))])):
		var w = {}
		for k in J.iter(WORK_IDS):
			if J.t(J.gi((q.get("works") if q is Dictionary else J.g(q, "works")), k)):
				J.si(w, k, 1.0)
				pass
			pass
		if g is Dictionary: g["works"] = w
		else: J.sk(g, "works", w)
		pass
	if J.has_key(q, "arc"):
		if g is Dictionary: g["arc"] = L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("arc") if q is Dictionary else J.g(q, "arc")), 0.0)), 0.0, (float(SIEGE_ARC.size()) if SIEGE_ARC is Array else J.length_(SIEGE_ARC)))
		else: J.sk(g, "arc", L_GameData.clamp_(J.m_floor(L_GamePlayer.num((q.get("arc") if q is Dictionary else J.g(q, "arc")), 0.0)), 0.0, (float(SIEGE_ARC.size()) if SIEGE_ARC is Array else J.length_(SIEGE_ARC))))
		pass
	if q is Dictionary and q.get("nt") is Dictionary:
		var nt = {}
		for k in STIER_NOTICE:
			if J.t(q["nt"].get(k)):
				nt[k] = 1.0
		if not nt.is_empty():
			g["nt"] = nt
	if J.t((q.get("pd") if q is Dictionary else J.g(q, "pd"))):
		if g is Dictionary: g["pd"] = 1.0
		else: J.sk(g, "pd", 1.0)
		pass
	if (J.eq((q.get("cr") if q is Dictionary else J.g(q, "cr")), 1.0) or J.eq((q.get("cr") if q is Dictionary else J.g(q, "cr")), (-1.0))):
		if g is Dictionary: g["cr"] = (q.get("cr") if q is Dictionary else J.g(q, "cr"))
		else: J.sk(g, "cr", (q.get("cr") if q is Dictionary else J.g(q, "cr")))
		pass
	if J.t(J.fcall(obj, [(q.get("peace") if q is Dictionary else J.g(q, "peace"))])):
		if g is Dictionary: g["peace"] = {"until": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("peace") if q is Dictionary else J.g(q, "peace")), "until"), 0.0))])}
		else: J.sk(g, "peace", {"until": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("peace") if q is Dictionary else J.g(q, "peace")), "until"), 0.0))])})
		pass
	if J.t(J.fcall(obj, [(q.get("purge") if q is Dictionary else J.g(q, "purge"))])):
		if g is Dictionary: g["purge"] = {"won": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("purge") if q is Dictionary else J.g(q, "purge")), "won"), 0.0))]), "day": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("purge") if q is Dictionary else J.g(q, "purge")), "day"), 0.0))])}
		else: J.sk(g, "purge", {"won": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("purge") if q is Dictionary else J.g(q, "purge")), "won"), 0.0))]), "day": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num(J.g((q.get("purge") if q is Dictionary else J.g(q, "purge")), "day"), 0.0))])})
		pass

