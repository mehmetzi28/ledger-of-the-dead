# Translated from src/game-appr.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameAppr
extends RefCounted

static var APPR_ON = null
static var APPR_TEMPS = null
static var APPR_TEMP_IDS = null
static var APPR_NAMES = null
static var APPR_FROM = null
static var APPR_TASKS = null
static var APPR_COST = null
static var APPR_LOY0 = null
static var APPR_ARMY = null
static var APPR_GAP = null
static var APPR_CLIMB = null
static var APPR_PAY = null
static var APPR_BODY = null
static var APPR_CRUEL = null
static var APPR_CAREFUL = null
static var APPR_AMBIT = null
static var APPR_AMBIT_KEEP = null
static var APPR_BOOK = null
static var APPR_DREAD = null
static var APPR_DEV = null
static var APPR_STUDY = null
static var APPR_WIN = null
static var APPR_FAIL = null
static var APPR_FALL = null
static var APPR_GIVE = null
static var APPR_TAKE = null
static var APPR_GIFT = null
static var APPR_GIFT_G = null
static var APPR_REFUSE = null
static var APPR_HOLD = null
static var APPR_LOG = null
static var APPR_ORD_LV = null
static var APPR_ORD_LOY = null
static var APPR_ORD_G = null
static var APPR_ORD_PAY = null
static var APPR_DEV_AT = null
static var APPR_DEV_KEEP = null
static var APPR_DEV_HP = null
static var APPR_DEFECT_LOY = null
static var APPR_DEFECT = null
static var APPR_TURN_HP = null
static var APPR_TURN_ATK = null
static var APPR_HEIR_N = null
static var APPR_MENTOR_XP = null
static var APPR_PATH = null
static var APPR_HEIR = null

static func _top():
	APPR_ON = true
	APPR_TEMPS = J.data("game_appr", "APPR_TEMPS")
	APPR_TEMP_IDS = J.call_static("Object", "keys", [APPR_TEMPS])
	APPR_NAMES = ["Edda", "Tamsin", "Corvin", "Hollis", "Maudlin", "Isolde", "Bram", "Wren", "Oriel", "Silas", "Agathe", "Fenn", "Lisbet", "Osric", "Petra", "Jory", "Ysolde", "Halvard", "Nell", "Ambrose"]
	APPR_FROM = ["a child of Saint Aldric's", "a Greyhollow outcast", "a drowned novice found at the abbey", "a gravedigger's orphan", "a runaway from Miller's Ford", "a hedge-witch's daughter"]
	APPR_TASKS = J.data("game_appr", "APPR_TASKS")
	APPR_COST = [1500.0, 6000.0, 15000.0]
	APPR_LOY0 = 50.0
	APPR_ARMY = 2.0
	APPR_GAP = 5.0
	APPR_CLIMB = 30.0
	APPR_PAY = 0.5
	APPR_BODY = 0.3
	APPR_CRUEL = 0.3
	APPR_CAREFUL = 0.8
	APPR_AMBIT = 1.25
	APPR_AMBIT_KEEP = 0.1
	APPR_BOOK = 0.85
	APPR_DREAD = 2.0
	APPR_DEV = 2.0
	APPR_STUDY = 3.0
	APPR_WIN = 2.0
	APPR_FAIL = 3.0
	APPR_FALL = 5.0
	APPR_GIVE = 5.0
	APPR_TAKE = 3.0
	APPR_GIFT = 10.0
	APPR_GIFT_G = 150.0
	APPR_REFUSE = 2.0
	APPR_HOLD = 8.0
	APPR_LOG = 3.0
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("apprRecruited"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("apprThree"), 1.0)
	var _f3 = func(_p0 = null):
		var id = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k in J.keys(b):
			J.si(b, k, J.m_max_v([J.gi(b, k), J.m_round((J.n(J.gi(b, k)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id, r)
		var t = {"id": id, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id, t)
	J.mc_forEach([["ap_teacher", "Teacher", "Take an apprentice.", _f1, {"xpp": 2.0}, 2.0], ["ap_three", "Three Students", "Have three apprentices at once.", _f2, {"goldp": 4.0}, 4.0]], _f3)
	var _f4 = func():
		var _t5 = (J.gt(apprCap(), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t6 = ((not J.t(J.length_(apprL()))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		return ((not not J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "appr", "t": "Apprentices", "m": "The Library takes an apprentice now. Each has a temperament, a level and loyalty. Give them a few minions from the Reserve and a task each dawn: farm an old gate, study a kind, tend the garden, hold the walls or climb the Tower.", "when": _f4})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["appr"] = ["sys", "town"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "appr", ["sys", "town"])
	APPR_ORD_LV = 30.0
	APPR_ORD_LOY = 50.0
	APPR_ORD_G = 5000.0
	APPR_ORD_PAY = 1.2
	APPR_DEV_AT = 100.0
	APPR_DEV_KEEP = 50.0
	APPR_DEV_HP = 0.5
	APPR_DEFECT_LOY = 20.0
	APPR_DEFECT = 0.25
	APPR_TURN_HP = 3.0
	APPR_TURN_ATK = 1.4
	APPR_HEIR_N = 3.0
	APPR_MENTOR_XP = 5.0
	APPR_PATH = J.data("game_appr", "APPR_PATH")
	APPR_HEIR = J.data("game_appr", "APPR_HEIR")
	var _f7 = func():
		return J.ge(L_GamePlayer.T_("apprOrdained"), 1.0)
	var _f8 = func():
		return J.ge(L_GamePlayer.T_("bookChanged"), 1.0)
	var _f9 = func():
		return J.ge(L_GamePlayer.T_("apprDefected"), 1.0)
	var _f10 = func(_p0 = null):
		var id_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req_1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok_1 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b_1 = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r_1 = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k_1 in J.keys(b_1):
			J.si(b_1, k_1, J.m_max_v([J.gi(b_1, k_1), J.m_round((J.n(J.gi(b_1, k_1)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r_1))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id_1, r_1)
		var t_1 = {"id": id_1, "grp": "Deeds", "name": name_1, "req": req_1, "ok": ok_1, "b": b_1, "r": r_1}
		J.mc_push(L_GamePlayer.TITLES, t_1)
		J.si(L_GamePlayer.TITLE, id_1, t_1)
	J.mc_forEach([["ap_ordained", "Ordained", "Ordain an apprentice.", _f7, {"mpow": 3.0}, 3.0], ["ap_book", "The Book Changes Hands", "Pass the Ledger to an apprentice.", _f8, {"xpp": 4.0}, 5.0], ["ap_betrayed", "Betrayed", "An apprentice goes over to the rival.", _f9, {"drp": 2.0}, 3.0]], _f10)

static func apprL():
	return ((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")) if J.call_static("Array", "isArray", [(L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr"))]) else [])

static func apprCap():
	return (0.0 if (not (APPR_ON is Array or APPR_ON is Dictionary or (APPR_ON and APPR_ON == APPR_ON)) or J.lt(L_GamePhasesTown.bl("library"), 2.0)) else (1.0 if J.lt(L_GamePhasesTown.bl("library"), 4.0) else (3.0 if (((J.ge(L_GamePhasesTown.bl("library"), 5.0) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY))) else 2.0)))

static func apprOpen():
	var _t1 = J.gt(apprCap(), 0.0)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (J.length_(apprL()) > 0.0))

static func apprArmyMax(a = null):
	return J.m_min_v([5.0, J.add(APPR_ARMY, J.m_floor(J.div(J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0), 10.0)))])

static func apprNeed(l = null):
	return (20.0 + (J.n(l) * 10.0))

static func apprMinions():
	var _f1 = func(a = null):
		return ((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])
	return J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(apprL(), _f1))]))

static func apprCost():
	return J.gi(APPR_COST, J.m_min_v([((float(APPR_COST.size()) if APPR_COST is Array else J.length_(APPR_COST)) - 1.0), J.length_(apprL())]))

static func apprNewCand():
	var _f1 = func(a = null):
		return (a.get("n") if a is Dictionary else J.g(a, "n"))
	var used = J.mc_map(apprL(), _f1)
	var _f2 = func(n = null):
		return (not J.mc_includes(used, n))
	var f = J.mc_filter(APPR_NAMES, _f2)
	if L_GameData.S is Dictionary: L_GameData.S["apprCand"] = {"n": L_GameData.pick((f if J.t((float(f.size()) if f is Array else J.length_(f))) else APPR_NAMES)), "t": L_GameData.pick(APPR_TEMP_IDS), "o": J.m_floor((J.m_random() * (float(APPR_FROM.size()) if APPR_FROM is Array else J.length_(APPR_FROM)))), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
	else: J.sk(L_GameData.S, "apprCand", {"n": L_GameData.pick((f if J.t((float(f.size()) if f is Array else J.length_(f))) else APPR_NAMES)), "t": L_GameData.pick(APPR_TEMP_IDS), "o": J.m_floor((J.m_random() * (float(APPR_FROM.size()) if APPR_FROM is Array else J.length_(APPR_FROM)))), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
	return (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))

static func apprRecruitWhy():
	return ("The Library takes an apprentice from level 2." if not J.t(apprCap()) else (("The Library takes another at level 4, and a third at level 5 once the abbey has fallen." if J.lt(apprCap(), 3.0) else "Three apprentices at most.") if J.ge(J.length_(apprL()), apprCap()) else ("Only in town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else ("No one has come to the Library yet. Someone will by tomorrow." if not J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))) else ((("You need " + J.s(apprCost())) + " gold.") if J.lt(J.g(L_GameData.S, "gold"), apprCost()) else "")))))

static func apprRecruit():
	if J.t(apprRecruitWhy()):
		return false
		pass
	var c = (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(apprCost()))
	J.sk_acc(_o1, "gold", _t2)
	var a = {"n": (c.get("n") if c is Dictionary else J.g(c, "n")), "t": (c.get("t") if c is Dictionary else J.g(c, "t")), "o": (c.get("o") if c is Dictionary else J.g(c, "o")), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 10.0)]), "xp": 0.0, "loy": APPR_LOY0, "army": [], "task": null, "log": [], "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
	if L_GameData.S is Dictionary: L_GameData.S["appr"] = J.mc_concat(apprL(), [a])
	else: J.sk(L_GameData.S, "appr", J.mc_concat(apprL(), [a]))
	L_GamePlayer.tally("apprRecruited")
	if (J.length_((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr"))) >= 3.0):
		L_GamePlayer.tally("apprThree")
		pass
	L_GamePlayer.notify((((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + ", ") + J.s(J.gi(APPR_FROM, (a.get("o") if a is Dictionary else J.g(a, "o"))))) + ", comes to study under you."), "ok")
	apprNewCand()
	return true

static func apprGiveable(m = null):
	var _t1 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t(((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))
	var _t2 = ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t(((not J.t((m.get("knight") if m is Dictionary else J.g(m, "knight")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((m.get("knight") if m is Dictionary else J.g(m, "knight")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.t(L_GameSkillsMarket.inOrder(m))) if J.t(((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))

static func apprGive(i = null, uid = null):
	var a = J.gi(apprL(), i)
	if ((not (a is Array or a is Dictionary or (a and a == a)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.ge(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])), apprArmyMax(a))):
		return false
		pass
	var m = L_GamePhasesTown.findMinion(uid)
	if not J.t(apprGiveable(m)):
		return false
		pass
	L_GameRuns.returnGear(m)
	var _f1 = func(x = null):
		return (not J.eq(x, m))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2)
	else: J.sk(L_GameData.S, "reserve", J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f2))
	L_GameFaithStory.bondsClean()
	L_GamePhasesTown.benchRest(m)
	J.del(m, "post")
	if a is Dictionary: a["army"] = J.mc_concat(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), [m])
	else: J.sk(a, "army", J.mc_concat(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), [m]))
	apprLoy(a, APPR_GIVE)
	L_GameStory.stApprGive(a, m)
	L_GamePlayer.tally("apprGiven")
	return true

static func apprTake(i = null, uid = null):
	var a = J.gi(apprL(), i)
	if ((not (a is Array or a is Dictionary or (a and a == a)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom()))):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f1)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return false
		pass
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if a is Dictionary: a["army"] = J.mc_filter((a.get("army") if a is Dictionary else J.g(a, "army")), _f2)
	else: J.sk(a, "army", J.mc_filter((a.get("army") if a is Dictionary else J.g(a, "army")), _f2))
	L_GamePhasesTown.placeMinion(m, true)
	apprLoy(a, (-J.n(APPR_TAKE)))
	return true

static func apprGiftCost(a = null):
	return (J.n(APPR_GIFT_G) * J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]))

static func apprGiftCan(a = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (a is Array or a is Dictionary or (a and a == a)))) else (not not (a is Array or a is Dictionary or (a and a == a))))
	var _t2 = (J.lt((a.get("loy") if a is Dictionary else J.g(a, "loy")), 100.0) if J.t(((not J.eq((a.get("gd") if a is Dictionary else J.g(a, "gd")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.eq((a.get("gd") if a is Dictionary else J.g(a, "gd")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return (J.ge(J.g(L_GameData.S, "gold"), apprGiftCost(a)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func apprGift(i = null):
	var a = J.gi(apprL(), i)
	if not J.t(apprGiftCan(a)):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(apprGiftCost(a)))
	J.sk_acc(_o1, "gold", _t2)
	if a is Dictionary: a["gd"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(a, "gd", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	apprLoy(a, APPR_GIFT)
	return true

static func apprDismiss(i = null):
	var a = J.gi(apprL(), i)
	if (not (a is Array or a is Dictionary or (a and a == a)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	var _f1 = func(x = null):
		return (not J.eq(x, a))
	if L_GameData.S is Dictionary: L_GameData.S["appr"] = J.mc_filter(apprL(), _f1)
	else: J.sk(L_GameData.S, "appr", J.mc_filter(apprL(), _f1))
	var _f2 = func(m = null):
		return L_GamePhasesTown.placeMinion(m)
	J.mc_forEach(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f2)
	L_GamePlayer.notify((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " leaves the Library with your blessing. Their dead come home."), "")
	return true

static func apprLoy(a = null, n = null):
	if a is Dictionary: a["loy"] = L_GameData.clamp_(J.m_round(J.add(J.bor((a.get("loy") if a is Dictionary else J.g(a, "loy")), 0.0), n)), 0.0, 100.0)
	else: J.sk(a, "loy", L_GameData.clamp_(J.m_round(J.add(J.bor((a.get("loy") if a is Dictionary else J.g(a, "loy")), 0.0), n)), 0.0, 100.0))

static func apprSelf(a = null):
	var s = L_GamePlayer.mobStats(0.0, J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]), 1.0, 1.0, false, false)
	return {"atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp"))}

static func apprUnits(a = null):
	return J.mc_concat(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), [apprSelf(a)])

static func apprFarmGates():
	var _f1 = func(di = null):
		return J.le(J.add(J.g(J.gi(L_GameData.RK, di), "lv"), APPR_GAP), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))
	return J.mc_filter(L_GameSkillsMarket.raidGates(), _f1)

static func apprClimbF():
	return (J.m_max_v([10.0, (J.m_floor(J.div((J.n(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best")) - J.n(APPR_CLIMB)), 10.0)) * 10.0)]) if (J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) and J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), J.add(APPR_CLIMB, 10.0))) else 0.0)

static func apprStudyKinds():
	var _f1 = func(k = null):
		return (L_GameWorkshop.kindInfo(k) if J.t((J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k), 0.0) > 0.0)) else (J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k), 0.0) > 0.0))
	return J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})]), _f1))

static func apprTaskWhy(k = null, o_in = null):
	var o = [o_in]
	o[0] = (o[0] if J.t(o[0]) else {})
	if not J.t(J.gi(APPR_TASKS, k)):
		return "No such task."
		pass
	if (k is String and k == "farm"):
		return ("" if J.mc_includes(apprFarmGates(), J.g(o[0], "di")) else (("A cleared gate " + J.s(APPR_GAP)) + " or more levels under you."))
		pass
	if (k is String and k == "study"):
		return ("" if (J.t(L_GamePhasesTown.bl("library")) and J.mc_includes(apprStudyKinds(), J.g(o[0], "kind"))) else "A kind you have killed.")
		pass
	if (k is String and k == "tend"):
		return ("" if J.t(L_GameGarden.gardenOpen()) else "The Embalmery's grave garden.")
		pass
	if (k is String and k == "hold"):
		return ("" if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) else "Sieges come to the necropolis first.")
		pass
	if (k is String and k == "climb"):
		return ("" if J.t(apprClimbF()) else (("Tower floor " + J.s(J.add(APPR_CLIMB, 10.0))) + " reached."))
		pass
	if (k is String and k == "bounty"):
		var _t1 = L_GamePhasesTown.townOpen()
		var _f2 = func(x = null):
			return ((not J.t((x.get("claimed") if x is Dictionary else J.g(x, "claimed")))) if J.t(J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), J.g(o[0], "id"))) else J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), J.g(o[0], "id")))
		var _t3 = ((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
		var b = (J.mc_find((J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list") if J.t(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list")) else []), _f2) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return ("" if (((b is Array or b is Dictionary or (b and b == b)) and not J.t(L_GamePhasesTown.bountyDone(b))) and J.t(J.length_(apprFarmGates()))) else "An open bounty, and a gate to work it in.")
		pass
	if (((k is String and k == "crypt") or (k is String and k == "pit")) or (k is String and k == "exp")):
		return L_GameSpokes.spkApprWhy(k, o[0])
		pass
	return ""

static func apprSet(i = null, k = null, o = null):
	var a = J.gi(apprL(), i)
	if (not (a is Array or a is Dictionary or (a and a == a)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	if (k is String and k == "rest"):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return true
		pass
	o = (o if (o is Array or o is Dictionary or (o and o == o)) else {})
	if J.t(apprTaskWhy(k, o)):
		return false
		pass
	if ((k is String and k == "bounty") and not J.t((a.get("p") if a is Dictionary else J.g(a, "p")))):
		return false
		pass
	if ((k is String and k == "exp") and not J.t((a.get("p") if a is Dictionary else J.g(a, "p")))):
		return false
		pass
	if ((((k is String and k == "crypt") or (k is String and k == "pit")) or (k is String and k == "exp")) and not J.t(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])))):
		return false
		pass
	if a is Dictionary: a["task"] = J.call_static("Object", "assign", [{"k": k}, ({"di": (o.get("di") if o is Dictionary else J.g(o, "di"))} if (k is String and k == "farm") else {}), ({"kind": (o.get("kind") if o is Dictionary else J.g(o, "kind"))} if (k is String and k == "study") else {}), ({"id": (o.get("id") if o is Dictionary else J.g(o, "id"))} if (k is String and k == "bounty") else {}), ({"di": (o.get("di") if o is Dictionary else J.g(o, "di"))} if (k is String and k == "exp") else {})])
	else: J.sk(a, "task", J.call_static("Object", "assign", [{"k": k}, ({"di": (o.get("di") if o is Dictionary else J.g(o, "di"))} if (k is String and k == "farm") else {}), ({"kind": (o.get("kind") if o is Dictionary else J.g(o, "kind"))} if (k is String and k == "study") else {}), ({"id": (o.get("id") if o is Dictionary else J.g(o, "id"))} if (k is String and k == "bounty") else {}), ({"di": (o.get("di") if o is Dictionary else J.g(o, "di"))} if (k is String and k == "exp") else {})]))
	return true

static func apprOdds(a = null, t = null):
	t = (t if (t is Array or t is Dictionary or (t and t == t)) else (a.get("task") if a is Dictionary else J.g(a, "task")))
	if not (t is Array or t is Dictionary or (t and t == t)):
		return 0.0
		pass
	var U = apprUnits(a)
	var bk = (APPR_BOOK if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "bookish") else 1.0)
	var p = (L_GameSkillsMarket.raidOdds(U, (t.get("di") if t is Dictionary else J.g(t, "di"))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") else (L_GameExp.expBase(U, {"k": "band", "f": apprClimbF()}) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb") else (L_GameSkillsMarket.raidOdds(U, L_GamePhasesTown.siegeGate()) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hold") else 1.0)))
	var pk = ((1.1 if J.eq((a.get("p") if a is Dictionary else J.g(a, "p")), "bone") else 1.0) * (1.1 if (J.eq((a.get("p") if a is Dictionary else J.g(a, "p")), "frost") and J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb")) else 1.0))
	return (L_GameData.clamp_((((J.n(p) * J.n(bk)) * J.n(pk)) * J.n(L_GameSpokes.spkHuntK(a, ((t.get("di") if t is Dictionary else J.g(t, "di")) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") else (5.0 if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb") else L_GamePhasesTown.siegeGate()))))), L_GameSkillsMarket.RAID_MIN, L_GameSkillsMarket.RAID_MAX) if ((J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") or J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb")) or J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hold")) else 1.0)

static func apprXp(a = null, n = null):
	if a is Dictionary: a["xp"] = J.add(J.bor((a.get("xp") if a is Dictionary else J.g(a, "xp")), 0.0), n)
	else: J.sk(a, "xp", J.add(J.bor((a.get("xp") if a is Dictionary else J.g(a, "xp")), 0.0), n))
	while (J.lt((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)) and J.ge((a.get("xp") if a is Dictionary else J.g(a, "xp")), apprNeed((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))))):
		var _o1 = a
		var _t2 = (J.n((_o1.get("xp") if _o1 is Dictionary else J.g(_o1, "xp"))) - J.n(apprNeed((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))))
		if _o1 is Dictionary: _o1["xp"] = _t2
		else: J.sk(_o1, "xp", _t2)
		var _o3 = a
		var _t4 = J.n((_o3.get("lvl") if _o3 is Dictionary else J.g(_o3, "lvl")))
		if _o3 is Dictionary: _o3["lvl"] = _t4 + 1.0
		else: J.sk(_o3, "lvl", _t4 + 1.0)
		L_GamePlayer.notify((((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " reaches level ") + J.s((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) + "."), "ok")
		pass
	if J.ge((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)):
		if a is Dictionary: a["xp"] = J.m_min_v([(a.get("xp") if a is Dictionary else J.g(a, "xp")), (J.n(apprNeed((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) - 1.0)])
		else: J.sk(a, "xp", J.m_min_v([(a.get("xp") if a is Dictionary else J.g(a, "xp")), (J.n(apprNeed((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) - 1.0)]))
		pass

static func apprLosses(a = null, di = null):
	var out = []
	for m in J.iter(J.mc_slice(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []))):
		if (J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "careful") and J.t((float(out.size()) if out is Array else J.length_(out)))):
			break
			pass
		if ((not J.t(L_GameSkillsMarket.hasTrait(m, "gravebound")) and J.lt(J.m_random(), L_GameSkillsMarket.RAID_LOSS)) and not (J.eq((a.get("p") if a is Dictionary else J.g(a, "p")), "blood") and (J.m_random() < 0.5))):
			var _f1 = func(x = null):
				return (not J.eq(x, m))
			if a is Dictionary: a["army"] = J.mc_filter((a.get("army") if a is Dictionary else J.g(a, "army")), _f1)
			else: J.sk(a, "army", J.mc_filter((a.get("army") if a is Dictionary else J.g(a, "army")), _f1))
			L_GamePhasesTown.memorialize(m, {"raid": di, "appr": (a.get("n") if a is Dictionary else J.g(a, "n"))})
			J.mc_push(out, (m.get("nick") if m is Dictionary else J.g(m, "nick")))
			L_GameSpokes.spkApprNem(a, m, di)
			pass
		pass
	if J.t((float(out.size()) if out is Array else J.length_(out))):
		apprLoy(a, ((-J.n(APPR_FALL)) * (float(out.size()) if out is Array else J.length_(out))))
		L_GamePlayer.tally("apprLost", (float(out.size()) if out is Array else J.length_(out)))
		pass
	return out

static func apprBody(a = null, di = null):
	var D_ = J.gi(L_GameData.DUNGEONS, di)
	var t = L_GameData.pick((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")))
	var lv = J.m_max_v([1.0, J.m_min_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)])])
	if J.lt(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])), apprArmyMax(a)):
		var _o1 = L_GameData.S
		var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
		if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
		else: J.sk(_o1, "uid", _t2 + 1.0)
		var m = {"uid": (_t2 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "kind": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "role": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "rankI": di, "lvl": lv, "lvl0": lv, "xp": 0.0, "boss": false, "elite": false, "hf": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "af": (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [L_GameSkillsMarket.rollTrait([])]}
		L_GameStory.stAdd(m, "rs", di)
		L_GamePlayer.syncMinion(m)
		if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		if a is Dictionary: a["army"] = J.mc_concat(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), [m])
		else: J.sk(a, "army", J.mc_concat(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), [m]))
		L_GamePlayer.tally("apprRaised")
		return (((("raised " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " (") + J.s((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))) + ")")
		pass
	var c = {"name": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "base": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "role": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "rankI": di, "lvl": lv, "hf": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "af": (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), "boss": false, "elite": false}
	return ((("kept a " + J.s((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))) + " body for your Embalmery") if J.t(L_GameTown2.embKeep(c, true)) else "")

static func apprPayK(a = null):
	return (J.n((APPR_CAREFUL if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "careful") else (APPR_AMBIT if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "ambitious") else 1.0))) * J.n((APPR_ORD_PAY if J.t((a.get("p") if a is Dictionary else J.g(a, "p"))) else 1.0)))

static func apprFight(a = null, t = null, di = null):
	var ok = J.lt(J.m_random(), apprOdds(a, t))
	if not (ok is Array or ok is Dictionary or (ok and ok == ok)):
		var lost = apprLosses(a, di)
		apprLoy(a, (-J.n(APPR_FAIL)))
		apprXp(a, 5.0)
		return (("was beaten back" + (((": " + J.mc_join(lost, ", ")) + " fell") if J.t((float(lost.size()) if lost is Array else J.length_(lost))) else "")) + ".")
		pass
	var k = apprPayK(a)
	var g = J.m_round((((((((15.0 + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 4.0)) * J.n(J.add(1.0, di))) * J.n(L_GameSkillsMarket.RAID_GOLD)) * J.n(APPR_PAY)) * J.n(k)) * J.n(L_GameData.ngpReward())) * (0.6 if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb") else 1.0)))
	var _o1 = L_GameData.S
	var _t2 = J.add(J.g(_o1, "gold"), g)
	J.sk_acc(_o1, "gold", _t2)
	var keep = (J.lt(J.m_random(), APPR_AMBIT_KEEP) if J.t(J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "ambitious")) else J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "ambitious"))
	var bits = [(("+" + J.s(g)) + " gold")]
	if not (keep is Array or keep is Dictionary or (keep and keep == keep)):
		var n = J.m_max_v([1.0, J.m_round((2.0 * J.n(k)))])
		var key = (("t:" + J.s(J.gi(L_GameData.pick(L_GameData.TW_MOBS), 0.0))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb") else J.gi(L_GameData.pick(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs")), 0.0))
		if J.t(J.gi(L_GameSkillsMarket.TROPHY, key)):
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)) else 0.0), n))
			J.mc_push(bits, ((((J.s(n) + " ") + J.mc_replace(key, _RE0, "")) + " troph") + ("ies" if J.gt(n, 1.0) else "y")))
			pass
		if (J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") and J.lt(J.m_random(), J.add(J.add(APPR_BODY, (APPR_CRUEL if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "cruel") else 0.0)), (0.25 if J.eq((a.get("p") if a is Dictionary else J.g(a, "p")), "rot") else 0.0)))):
			var b = apprBody(a, di)
			if (b is Array or b is Dictionary or (b and b == b)):
				J.mc_push(bits, b)
				pass
			pass
		pass
	var _f3 = func(m = null):
		return L_GamePlayer.minionXp(m, J.m_round(((J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) * J.n(L_GameSkillsMarket.RAID_XP)) * 0.5)))
	J.mc_forEach(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f3)
	apprXp(a, (10.0 + (5.0 * J.n(di))))
	apprLoy(a, APPR_WIN)
	L_GamePlayer.tally("apprWins")
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb"):
		L_GameDeep.dpClimb()
		pass
	return ((("came back with " + J.mc_join(bits, ", ")) + (" (and kept the trophies and a body for themselves)" if (keep is Array or keep is Dictionary or (keep and keep == keep)) else "")) + ".")

static func apprDo(a = null):
	var t = (a.get("task") if a is Dictionary else J.g(a, "task"))
	if not (t is Array or t is Dictionary or (t and t == t)):
		return null
		pass
	if ((J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "devout") and J.t(L_GameDread.dreadOn())) and J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror")):
		apprLoy(a, (-J.n(APPR_REFUSE)))
		L_GamePlayer.tally("apprRefused")
		return "refuses to work while the town is in Terror."
		pass
	if J.t(apprTaskWhy((t.get("k") if t is Dictionary else J.g(t, "k")), t)):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return "cannot do that any more and waits for a new task."
		pass
	var m = null
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm"):
		m = (J.s(apprFight(a, t, (t.get("di") if t is Dictionary else J.g(t, "di")))) + "")
		pass
	else:
		if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb"):
			m = apprFight(a, t, 5.0)
			pass
		else:
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "bounty"):
				m = L_GameBoard.apprBounty(a, t)
				pass
			else:
				if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "study"):
					var n = J.add(APPR_STUDY, J.m_floor(J.div(J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0), 10.0)))
					var x = J.m_round(((J.n(((2.0 * J.n(n)) if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "bookish") else n)) * (1.5 if J.eq((a.get("p") if a is Dictionary else J.g(a, "p")), "frost") else 1.0)) * J.n(L_GameDeep.dpStudyK((t.get("kind") if t is Dictionary else J.g(t, "kind"))))))
					L_GameRuns.studyFoe((t.get("kind") if t is Dictionary else J.g(t, "kind")), (J.n(x) - 1.0))
					apprXp(a, 8.0)
					L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("appr") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "appr")), "an apprentice's study")
					m = (((("studied the " + J.s((t.get("kind") if t is Dictionary else J.g(t, "kind")))) + " (") + J.s(x)) + " kills' worth).")
					pass
				else:
					if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "tend"):
						var L_ = L_GameGarden.gardenL()
						if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
							return "tends an empty garden."
							pass
						var _f1 = func(p = null):
							if p is Dictionary: p["d"] = (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0)
							else: J.sk(p, "d", (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0))
						J.mc_forEach(L_, _f1)
						apprXp(a, 6.0)
						L_GamePlayer.tally("apprTended")
						if J.t(L_GameWx.wxK("appr", "tend")):
							apprLoy(a, L_GameWx.wxK("appr", "tend", 0.0))
							L_GamePlayer.tally("wxApprTend")
							pass
						m = "tended the grave garden: every plot grew a day."
						pass
					else:
						if ((J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "crypt") or J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "pit")) or J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp")):
							m = L_GameSpokes.spkApprDo(a, t)
							pass
						else:
							if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hold"):
								return ("is on the walls, waiting for the living." if J.t(L_GamePhasesTown.siegeWarned()) else "waits on the walls. No siege is coming yet.")
								pass
	if (J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "cruel") and (not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hold"))):
		L_GameDread.dread(APPR_DREAD)
		pass
	if (J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "devout") and J.t(L_GamePantheon.faithOf())):
		L_GamePantheon.deed(L_GamePantheon.faithOf(), APPR_DEV)
		pass
	L_GamePlayer.tally("apprTasks")
	return m

static func apprLeave(a = null, why = null):
	var _f1 = func(x = null):
		return (not J.eq(x, a))
	if L_GameData.S is Dictionary: L_GameData.S["appr"] = J.mc_filter(apprL(), _f1)
	else: J.sk(L_GameData.S, "appr", J.mc_filter(apprL(), _f1))
	L_GamePlayer.tally("apprLeft")
	L_GamePlayer.notify((((((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " leaves the Library ") + J.s(why)) + ", and takes ") + ((("their " + J.s(J.length_((a.get("army") if a is Dictionary else J.g(a, "army"))))) + " dead") if J.t(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []))) else "nothing")) + " with them."), "bad")

static func apprDawn():
	if not (APPR_ON is Array or APPR_ON is Dictionary or (APPR_ON and APPR_ON == APPR_ON)):
		return null
		pass
	if (J.t(apprCap()) and (not J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))) or ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.bor(J.g((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")), "day"), 0.0)) >= 7.0))):
		apprNewCand()
		pass
	L_GameMarks.mkSaintDay()
	for a in J.iter(J.mc_slice(apprL())):
		L_GameMarks.mkApprWeek(a)
		var m = apprDo(a)
		if (m is Array or m is Dictionary or (m and m == m)):
			if a is Dictionary: a["log"] = J.mc_slice(J.mc_concat([{"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "m": m}], ((a.get("log") if a is Dictionary else J.g(a, "log")) if J.t((a.get("log") if a is Dictionary else J.g(a, "log"))) else [])), 0.0, APPR_LOG)
			else: J.sk(a, "log", J.mc_slice(J.mc_concat([{"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "m": m}], ((a.get("log") if a is Dictionary else J.g(a, "log")) if J.t((a.get("log") if a is Dictionary else J.g(a, "log"))) else [])), 0.0, APPR_LOG))
			L_GamePlayer.notify(((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " ") + J.s(m)), "")
			pass
		apprDevCheck(a)
		if J.t(apprDefect(a)):
			continue
			pass
		if J.le((a.get("loy") if a is Dictionary else J.g(a, "loy")), 0.0):
			apprLeave(a, "in anger")
			pass
		pass

static func apprAid(r = null):
	if ((not (APPR_ON is Array or APPR_ON is Dictionary or (APPR_ON and APPR_ON == APPR_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or (not J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0))):
		return false
		pass
	var held = false
	var _f1 = func(x = null):
		return (J.eq(J.g((x.get("task") if x is Dictionary else J.g(x, "task")), "k"), "hold") if J.t((x.get("task") if x is Dictionary else J.g(x, "task"))) else (x.get("task") if x is Dictionary else J.g(x, "task")))
	for a in J.iter(J.mc_filter(apprL(), _f1)):
		if (held is Array or held is Dictionary or (held and held == held)):
			break
			pass
		var ok = J.lt(J.m_random(), apprOdds(a))
		if (ok is Array or ok is Dictionary or (ok and ok == ok)):
			held = true
			if r is Dictionary: r["room"] = 1.0
			else: J.sk(r, "room", 1.0)
			apprLoy(a, APPR_HOLD)
			apprXp(a, 20.0)
			L_GamePlayer.tally("apprHeld")
			J.fcall(L_GameRuns.log_, [(J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " and their dead hold the first wave on the walls. The living who reach you are fewer."), "ok"])
			pass
		else:
			var lost = apprLosses(a, (r.get("di") if r is Dictionary else J.g(r, "di")))
			apprLoy(a, (-J.n(APPR_FAIL)))
			J.fcall(L_GameRuns.log_, [(((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " could not hold the first wave") + (((": " + J.mc_join(lost, ", ")) + " fell") if J.t((float(lost.size()) if lost is Array else J.length_(lost))) else "")) + "."), "bad"])
			pass
		pass
	return held

static func apprIn(g = null):
	if not J.has_key(g, "appr"):
		return null
		pass
	var _f1 = func(a = null):
		return (J.eq(J.typeof_((a.get("n") if a is Dictionary else J.g(a, "n"))), "string") if J.t((J.eq(J.typeof_(a), "object") if (a is Array or a is Dictionary or (a and a == a)) else a)) else (J.eq(J.typeof_(a), "object") if (a is Array or a is Dictionary or (a and a == a)) else a))
	if g is Dictionary: g["appr"] = J.mc_slice(J.mc_filter(((g.get("appr") if g is Dictionary else J.g(g, "appr")) if J.call_static("Array", "isArray", [(g.get("appr") if g is Dictionary else J.g(g, "appr"))]) else []), _f1), 0.0, 3.0)
	else: J.sk(g, "appr", J.mc_slice(J.mc_filter(((g.get("appr") if g is Dictionary else J.g(g, "appr")) if J.call_static("Array", "isArray", [(g.get("appr") if g is Dictionary else J.g(g, "appr"))]) else []), _f1), 0.0, 3.0))
	var _f2 = func(a_1 = null, i = null):
		var _f3 = func(m = null):
			if ((m is Array or m is Dictionary or (m and m == m)) and J.eq(J.typeof_(m), "object")):
				if m is Dictionary: m["_raid"] = ("ap" + J.s(i))
				else: J.sk(m, "_raid", ("ap" + J.s(i)))
				J.mc_push((g.get("army") if g is Dictionary else J.g(g, "army")), m)
				pass
		J.mc_forEach(((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army")) if J.call_static("Array", "isArray", [(a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army"))]) else []), _f3)
	J.mc_forEach((g.get("appr") if g is Dictionary else J.g(g, "appr")), _f2)

static func apprOut(g = null):
	if not J.has_key(g, "appr"):
		J.del(g, "apprCand")
		return null
		pass
	var _f1 = func(v = null, d = null):
		return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var num_ = _f1
	var _f2 = func(a = null, i = null):
		var _t3 = L_GamePhasesTown.cleanNick((a.get("n") if a is Dictionary else J.g(a, "n")))
		var _f4 = func(m = null):
			return J.eq((m.get("_raid") if m is Dictionary else J.g(m, "_raid")), ("ap" + J.s(i)))
		var o = {"n": (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "Nameless"), "t": ((a.get("t") if a is Dictionary else J.g(a, "t")) if J.t(J.gi(APPR_TEMPS, (a.get("t") if a is Dictionary else J.g(a, "t")))) else "careful"), "o": L_GameData.clamp_(J.m_floor(J.fcall(num_, [(a.get("o") if a is Dictionary else J.g(a, "o")), 0.0])), 0.0, ((float(APPR_FROM.size()) if APPR_FROM is Array else J.length_(APPR_FROM)) - 1.0)), "lvl": J.m_max_v([1.0, J.m_floor(J.fcall(num_, [(a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 1.0]))]), "xp": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [(a.get("xp") if a is Dictionary else J.g(a, "xp")), 0.0]))]), "loy": L_GameData.clamp_(J.m_round(J.fcall(num_, [(a.get("loy") if a is Dictionary else J.g(a, "loy")), APPR_LOY0])), 0.0, 100.0), "army": J.mc_slice(J.mc_filter((g.get("army") if g is Dictionary else J.g(g, "army")), _f4), 0.0, 5.0), "task": null, "log": [], "day": J.m_floor(J.fcall(num_, [(a.get("day") if a is Dictionary else J.g(a, "day")), 0.0]))}
		var t = (a.get("task") if a is Dictionary else J.g(a, "task"))
		if (((t is Array or t is Dictionary or (t and t == t)) and J.eq(J.typeof_(t), "object")) and J.t(J.gi(APPR_TASKS, (t.get("k") if t is Dictionary else J.g(t, "k"))))):
			if o is Dictionary: o["task"] = {"k": (t.get("k") if t is Dictionary else J.g(t, "k"))}
			else: J.sk(o, "task", {"k": (t.get("k") if t is Dictionary else J.g(t, "k"))})
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm"):
				if J.t(J.gi(L_GameData.RK, (t.get("di") if t is Dictionary else J.g(t, "di")))):
					J.sk((o.get("task") if o is Dictionary else J.g(o, "task")), "di", (t.get("di") if t is Dictionary else J.g(t, "di")))
					pass
				else:
					if o is Dictionary: o["task"] = null
					else: J.sk(o, "task", null)
					pass
				pass
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "study"):
				if J.eq(J.typeof_((t.get("kind") if t is Dictionary else J.g(t, "kind"))), "string"):
					J.sk((o.get("task") if o is Dictionary else J.g(o, "task")), "kind", (t.get("kind") if t is Dictionary else J.g(t, "kind")))
					pass
				else:
					if o is Dictionary: o["task"] = null
					else: J.sk(o, "task", null)
					pass
				pass
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "bounty"):
				if (J.t(J.gi(L_GamePhasesTown.BOUNTIES, (t.get("id") if t is Dictionary else J.g(t, "id")))) and J.t(J.gi(APPR_PATH, (a.get("p") if a is Dictionary else J.g(a, "p"))))):
					J.sk((o.get("task") if o is Dictionary else J.g(o, "task")), "id", (t.get("id") if t is Dictionary else J.g(t, "id")))
					pass
				else:
					if o is Dictionary: o["task"] = null
					else: J.sk(o, "task", null)
					pass
				pass
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp"):
				if (J.t(J.gi(L_GameData.RK, (t.get("di") if t is Dictionary else J.g(t, "di")))) and J.t(J.gi(APPR_PATH, (a.get("p") if a is Dictionary else J.g(a, "p"))))):
					J.sk((o.get("task") if o is Dictionary else J.g(o, "task")), "di", (t.get("di") if t is Dictionary else J.g(t, "di")))
					pass
				else:
					if o is Dictionary: o["task"] = null
					else: J.sk(o, "task", null)
					pass
				pass
			pass
		if J.call_static("Array", "isArray", [(a.get("log") if a is Dictionary else J.g(a, "log"))]):
			var _f5 = func(x = null):
				return (J.eq(J.typeof_((x.get("m") if x is Dictionary else J.g(x, "m"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x)
			var _f6 = func(x_1 = null):
				return {"d": J.m_floor(J.fcall(num_, [(x_1.get("d") if x_1 is Dictionary else J.g(x_1, "d")), 0.0])), "m": L_GamePhasesTown.cleanText((x_1.get("m") if x_1 is Dictionary else J.g(x_1, "m")))}
			if o is Dictionary: o["log"] = J.mc_map(J.mc_slice(J.mc_filter((a.get("log") if a is Dictionary else J.g(a, "log")), _f5), 0.0, APPR_LOG), _f6)
			else: J.sk(o, "log", J.mc_map(J.mc_slice(J.mc_filter((a.get("log") if a is Dictionary else J.g(a, "log")), _f5), 0.0, APPR_LOG), _f6))
			pass
		if ((a.get("gd") if a is Dictionary else J.g(a, "gd")) != null):
			if o is Dictionary: o["gd"] = J.m_floor(J.fcall(num_, [(a.get("gd") if a is Dictionary else J.g(a, "gd")), 0.0]))
			else: J.sk(o, "gd", J.m_floor(J.fcall(num_, [(a.get("gd") if a is Dictionary else J.g(a, "gd")), 0.0])))
			pass
		if J.t(J.gi(APPR_PATH, (a.get("p") if a is Dictionary else J.g(a, "p")))):
			if o is Dictionary: o["p"] = (a.get("p") if a is Dictionary else J.g(a, "p"))
			else: J.sk(o, "p", (a.get("p") if a is Dictionary else J.g(a, "p")))
			pass
		if J.t((a.get("dv") if a is Dictionary else J.g(a, "dv"))):
			if o is Dictionary: o["dv"] = 1.0
			else: J.sk(o, "dv", 1.0)
			pass
		if J.t((a.get("lnG") if a is Dictionary else J.g(a, "lnG"))):
			if o is Dictionary: o["lnG"] = 1.0
			else: J.sk(o, "lnG", 1.0)
			pass
		return L_GameNemesis.keepOrder(a, o)
	if g is Dictionary: g["appr"] = J.mc_map((g.get("appr") if g is Dictionary else J.g(g, "appr")), _f2)
	else: J.sk(g, "appr", J.mc_map((g.get("appr") if g is Dictionary else J.g(g, "appr")), _f2))
	var _f7 = func(m_1 = null):
		return (not (J.eq(J.typeof_((m_1.get("_raid") if m_1 is Dictionary else J.g(m_1, "_raid"))), "string") and J.mc_startsWith((m_1.get("_raid") if m_1 is Dictionary else J.g(m_1, "_raid")), "ap")))
	if g is Dictionary: g["army"] = J.mc_filter((g.get("army") if g is Dictionary else J.g(g, "army")), _f7)
	else: J.sk(g, "army", J.mc_filter((g.get("army") if g is Dictionary else J.g(g, "army")), _f7))
	var _f8 = func(a_1 = null):
		var _f9 = func(m_2 = null):
			J.del(m_2, "_raid")
			if m_2 is Dictionary: m_2["eq"] = null
			else: J.sk(m_2, "eq", null)
			if m_2 is Dictionary: m_2["armed"] = false
			else: J.sk(m_2, "armed", false)
		return J.mc_forEach((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army")), _f9)
	J.mc_forEach((g.get("appr") if g is Dictionary else J.g(g, "appr")), _f8)
	var c = (g.get("apprCand") if g is Dictionary else J.g(g, "apprCand"))
	if ((((c is Array or c is Dictionary or (c and c == c)) and J.eq(J.typeof_(c), "object")) and J.eq(J.typeof_((c.get("n") if c is Dictionary else J.g(c, "n"))), "string")) and J.t(J.gi(APPR_TEMPS, (c.get("t") if c is Dictionary else J.g(c, "t"))))):
		var _t10 = L_GamePhasesTown.cleanNick((c.get("n") if c is Dictionary else J.g(c, "n")))
		if g is Dictionary: g["apprCand"] = {"n": (_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else "Nameless"), "t": (c.get("t") if c is Dictionary else J.g(c, "t")), "o": L_GameData.clamp_(J.m_floor(J.fcall(num_, [(c.get("o") if c is Dictionary else J.g(c, "o")), 0.0])), 0.0, ((float(APPR_FROM.size()) if APPR_FROM is Array else J.length_(APPR_FROM)) - 1.0)), "day": J.m_floor(J.fcall(num_, [(c.get("day") if c is Dictionary else J.g(c, "day")), 0.0]))}
		else: J.sk(g, "apprCand", {"n": (_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else "Nameless"), "t": (c.get("t") if c is Dictionary else J.g(c, "t")), "o": L_GameData.clamp_(J.m_floor(J.fcall(num_, [(c.get("o") if c is Dictionary else J.g(c, "o")), 0.0])), 0.0, ((float(APPR_FROM.size()) if APPR_FROM is Array else J.length_(APPR_FROM)) - 1.0)), "day": J.m_floor(J.fcall(num_, [(c.get("day") if c is Dictionary else J.g(c, "day")), 0.0]))})
		pass
	else:
		J.del(g, "apprCand")
		pass

static func apprOrdWhy(a = null):
	return ("" if not (a is Array or a is Dictionary or (a and a == a)) else ("Already ordained." if J.t((a.get("p") if a is Dictionary else J.g(a, "p"))) else ((("Level " + J.s(APPR_ORD_LV)) + " first.") if J.lt(J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0), APPR_ORD_LV) else ((("Loyalty " + J.s(APPR_ORD_LOY)) + " first.") if J.lt((a.get("loy") if a is Dictionary else J.g(a, "loy")), APPR_ORD_LOY) else ("Only in town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else ((("You need " + J.s(APPR_ORD_G)) + " gold.") if J.lt(J.g(L_GameData.S, "gold"), APPR_ORD_G) else ""))))))

static func apprOrdain(i = null, p = null):
	var a = J.gi(apprL(), i)
	if ((not (a is Array or a is Dictionary or (a and a == a)) or not J.t(J.gi(APPR_PATH, p))) or J.t(apprOrdWhy(a))):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(APPR_ORD_G))
	J.sk_acc(_o1, "gold", _t2)
	if a is Dictionary: a["p"] = p
	else: J.sk(a, "p", p)
	L_GamePlayer.tally("apprOrdained")
	L_GamePlayer.notify((((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " is ordained on the path of ") + J.s(J.g(J.gi(APPR_PATH, p), "name"))) + "."), "ok")
	return true

static func apprDevoted(a = null):
	return (J.ge((a.get("loy") if a is Dictionary else J.g(a, "loy")), APPR_DEV_KEEP) if J.t(((not not J.t((a.get("dv") if a is Dictionary else J.g(a, "dv")))) if J.t((not not (a is Array or a is Dictionary or (a and a == a)))) else (not not (a is Array or a is Dictionary or (a and a == a))))) else ((not not J.t((a.get("dv") if a is Dictionary else J.g(a, "dv")))) if J.t((not not (a is Array or a is Dictionary or (a and a == a)))) else (not not (a is Array or a is Dictionary or (a and a == a)))))

static func apprDevCheck(a = null):
	if (J.ge((a.get("loy") if a is Dictionary else J.g(a, "loy")), APPR_DEV_AT) and not J.t((a.get("dv") if a is Dictionary else J.g(a, "dv")))):
		if a is Dictionary: a["dv"] = 1.0
		else: J.sk(a, "dv", 1.0)
		L_GamePlayer.tally("apprDevoted")
		L_GamePlayer.notify((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " would die for you now: Devoted."), "ok")
		pass

static func apprGuard():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((not (APPR_ON is Array or APPR_ON is Dictionary or (APPR_ON and APPR_ON == APPR_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or J.t((r.get("apGuard") if r is Dictionary else J.g(r, "apGuard")))):
		return false
		pass
	var a = J.mc_find(apprL(), J.fv(apprDevoted))
	if not (a is Array or a is Dictionary or (a and a == a)):
		return false
		pass
	if r is Dictionary: r["apGuard"] = 1.0
	else: J.sk(r, "apGuard", 1.0)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(APPR_DEV_HP)))]))
	apprLoy(a, (-10.0))
	L_GamePlayer.tally("apprGuarded")
	J.fcall(L_GameRuns.log_, [(((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " throws themselves between you and the blow. You stand at ") + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"))) + " HP."), "story"])
	return true

static func apprDefect(a = null):
	if ((not (APPR_ON is Array or APPR_ON is Dictionary or (APPR_ON and APPR_ON == APPR_ON)) or (not J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "ambitious"))) or J.ge((a.get("loy") if a is Dictionary else J.g(a, "loy")), APPR_DEFECT_LOY)):
		return false
		pass
	if not J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])):
		return L_GameAfter.apprInqDefect(a)
		pass
	if not (J.t(J.g(L_GameRivalTrials.rv(), "met")) and J.t(J.g(L_GameRivalTrials.rv(), "name"))):
		return false
		pass
	if J.ge(J.m_random(), APPR_DEFECT):
		return false
		pass
	var di = (J.g((a.get("task") if a is Dictionary else J.g(a, "task")), "di") if (J.t((a.get("task") if a is Dictionary else J.g(a, "task"))) and J.eq(J.g((a.get("task") if a is Dictionary else J.g(a, "task")), "k"), "farm")) else J.m_max_v(J.concat_all([[0.0], J.to_array(L_GameSkillsMarket.raidGates())])))
	var _f1 = func(m = null):
		return (m.get("kind") if m is Dictionary else J.g(m, "kind"))
	var _f2 = func(n = null):
		var _f3 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), n)
		return J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f3)
	var k = J.mc_filter(J.mc_map(J.mc_slice(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), 0.0, 2.0), _f1), _f2)
	var _f4 = func(x_1 = null):
		return (not J.eq(x_1, a))
	if L_GameData.S is Dictionary: L_GameData.S["appr"] = J.mc_filter(apprL(), _f4)
	else: J.sk(L_GameData.S, "appr", J.mc_filter(apprL(), _f4))
	if L_GameData.S is Dictionary: L_GameData.S["apprFoe"] = {"n": (a.get("n") if a is Dictionary else J.g(a, "n")), "lvl": J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]), "di": di, "k": k}
	else: J.sk(L_GameData.S, "apprFoe", {"n": (a.get("n") if a is Dictionary else J.g(a, "n")), "lvl": J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]), "di": di, "k": k})
	L_GamePlayer.tally("apprDefected")
	L_GamePlayer.notify((((((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " has gone over to ") + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + ", and waits for you in the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + " with their dead."), "bad")
	return true

static func turncoatRoom(list = null, di = null, room = null, lvl = null):
	var F = (L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((((((((not (F is Array or F is Dictionary or (F and F == F)) or (not J.eq((F.get("di") if F is Dictionary else J.g(F, "di")), di))) or (not (room is float and room == 0.0))) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) or J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) or J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) or J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))):
		return null
		pass
	var _f1 = func(x = null):
		return J.eq((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)), "striker")
	var _t2 = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f1)
	var mob = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), 0.0))
	var L_ = J.m_max_v([lvl, (F.get("lvl") if F is Dictionary else J.g(F, "lvl"))])
	var s = L_GamePlayer.mobStats(di, L_, (mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0)), (mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0)), false, true)
	var _o5 = L_GameData.S
	var _t6 = J.n((_o5.get("uid") if _o5 is Dictionary else J.g(_o5, "uid")))
	if _o5 is Dictionary: _o5["uid"] = _t6 + 1.0
	else: J.sk(_o5, "uid", _t6 + 1.0)
	J.mc_unshift(list, {"id": ("e" + J.s((_t6 + 1.0))), "name": (J.s((F.get("n") if F is Dictionary else J.g(F, "n"))) + " the Turncoat"), "base": (mob[0] if mob is Array and mob.size() > 0 else J.gi(mob, 0.0)), "role": "reaper", "rankI": di, "lvl": L_, "hf": (mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0)), "af": (mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0)), "boss": false, "elite": true, "maxHp": J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(APPR_TURN_HP))), "hp": J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(APPR_TURN_HP))), "atk": J.m_max_v([1.0, J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(APPR_TURN_ATK)))]), "dead": false, "turncoat": 1.0})
	for k in J.iter(((F.get("k") if F is Dictionary else J.g(F, "k")) if J.t((F.get("k") if F is Dictionary else J.g(F, "k"))) else [])):
		var _f7 = func(x_1 = null):
			return J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), k)
		var m = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f7)
		if not (m is Array or m is Dictionary or (m and m == m)):
			continue
			pass
		var t = L_GamePlayer.mobStats(di, L_, (m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), (m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)), false, false)
		var _o10 = L_GameData.S
		var _t11 = J.n((_o10.get("uid") if _o10 is Dictionary else J.g(_o10, "uid")))
		if _o10 is Dictionary: _o10["uid"] = _t11 + 1.0
		else: J.sk(_o10, "uid", _t11 + 1.0)
		J.mc_push(list, {"id": ("e" + J.s((_t11 + 1.0))), "name": k, "base": k, "role": (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "rankI": di, "lvl": L_, "hf": (m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), "af": (m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)), "boss": false, "elite": false, "maxHp": (t.get("hp") if t is Dictionary else J.g(t, "hp")), "hp": (t.get("hp") if t is Dictionary else J.g(t, "hp")), "atk": (t.get("atk") if t is Dictionary else J.g(t, "atk")), "dead": false})
		pass
	J.del(L_GameData.S, "apprFoe")
	L_GamePlayer.tally("turncoatMet")
	if r is Dictionary: r["events"] = ((r.get("events") if r is Dictionary else J.g(r, "events")) if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))) else [])
	else: J.sk(r, "events", ((r.get("events") if r is Dictionary else J.g(r, "events")) if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))) else []))
	J.fcall(L_GameRuns.log_, [(J.s((F.get("n") if F is Dictionary else J.g(F, "n"))) + " stands in your way with the dead you gave them. \"You taught me well enough.\""), "bad"])

static func apprHeirs():
	var _f1 = func(a = null, i = null):
		return [a, i]
	var _f2 = func(_p0 = null):
		var a_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return (a_1.get("p") if a_1 is Dictionary else J.g(a_1, "p"))
	var _f3 = func(_p0 = null):
		var a_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var i_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return i_1
	return J.mc_map(J.mc_filter(J.mc_map(apprL(), _f1), _f2), _f3)

static func heirOpen():
	return (not not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))) and J.eq(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k"), "kept")) and J.t(J.length_(apprHeirs()))))

static func apprHeirPick(i = null):
	if ((i == null) or (i is String and i == "")):
		J.del(L_GameData.S, "heirPick")
		return true
		pass
	i = J.n(i)
	if (not J.t(heirOpen()) or not J.mc_includes(apprHeirs(), i)):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["heirPick"] = (null if J.eq((L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick")), i) else i)
	else: J.sk(L_GameData.S, "heirPick", (null if J.eq((L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick")), i) else i))
	if ((L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick")) == null):
		J.del(L_GameData.S, "heirPick")
		pass
	return true

static func heirTake():
	var i = (L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick"))
	var a = (J.gi(apprL(), i) if (J.t(heirOpen()) and J.mc_includes(apprHeirs(), i)) else null)
	J.del(L_GameData.S, "heirPick")
	if not (a is Array or a is Dictionary or (a and a == a)):
		return ({"heir": (L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "mentor": (L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor")), "army": [], "keep": 1.0} if (J.t((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir"))) or J.t((L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor")))) else null)
		pass
	var _f1 = func(m = null):
		return J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [m])])
	return {"heir": {"n": (a.get("n") if a is Dictionary else J.g(a, "n")), "t": (a.get("t") if a is Dictionary else J.g(a, "t")), "p": (a.get("p") if a is Dictionary else J.g(a, "p"))}, "mentor": {"n": "The old keeper"}, "army": J.mc_map(J.mc_slice(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), 0.0, APPR_HEIR_N), _f1)}

static func heirStart(h = null):
	if not (h is Array or h is Dictionary or (h and h == h)):
		return null
		pass
	if J.t((h.get("heir") if h is Dictionary else J.g(h, "heir"))):
		if L_GameData.S is Dictionary: L_GameData.S["heir"] = (h.get("heir") if h is Dictionary else J.g(h, "heir"))
		else: J.sk(L_GameData.S, "heir", (h.get("heir") if h is Dictionary else J.g(h, "heir")))
		pass
	if J.t((h.get("mentor") if h is Dictionary else J.g(h, "mentor"))):
		if L_GameData.S is Dictionary: L_GameData.S["mentor"] = (h.get("mentor") if h is Dictionary else J.g(h, "mentor"))
		else: J.sk(L_GameData.S, "mentor", (h.get("mentor") if h is Dictionary else J.g(h, "mentor")))
		pass
	if J.t((h.get("keep") if h is Dictionary else J.g(h, "keep"))):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
	else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
	for m in J.iter((h.get("army") if h is Dictionary else J.g(h, "army"))):
		var _o1 = L_GameData.S
		var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
		if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
		else: J.sk(_o1, "uid", _t2 + 1.0)
		if m is Dictionary: m["uid"] = (_t2 + 1.0)
		else: J.sk(m, "uid", (_t2 + 1.0))
		if m is Dictionary: m["lvl0"] = 1.0
		else: J.sk(m, "lvl0", 1.0)
		if m is Dictionary: m["lvl"] = 1.0
		else: J.sk(m, "lvl", 1.0)
		if m is Dictionary: m["xp"] = 0.0
		else: J.sk(m, "xp", 0.0)
		if m is Dictionary: m["stage"] = 0.0
		else: J.sk(m, "stage", 0.0)
		if m is Dictionary: m["eq"] = null
		else: J.sk(m, "eq", null)
		if m is Dictionary: m["armed"] = false
		else: J.sk(m, "armed", false)
		J.del(m, "marks")
		J.del(m, "lin")
		J.del(m, "graft")
		if m is Dictionary: m["traits"] = J.mc_slice(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), 0.0, 1.0)
		else: J.sk(m, "traits", J.mc_slice(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), 0.0, 1.0))
		L_GamePlayer.syncMinion(m)
		if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		pass
	L_GamePlayer.tally("bookChanged")
	L_GamePlayer.notify((("The Ledger changes hands. " + J.s(J.g((h.get("heir") if h is Dictionary else J.g(h, "heir")), "n"))) + " writes now; the old keeper stays on as the Mentor."), "story")

static func heirB(k = null):
	return J.add((J.g(J.gi(APPR_HEIR, J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "t")), "v") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")))) and J.t(J.gi(APPR_HEIR, J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "t")))) and J.eq(J.g(J.gi(APPR_HEIR, J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "t")), "k"), k)) else 0.0), (APPR_MENTOR_XP if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor")))) and (k is String and k == "xpp")) else 0.0))

static func heirFix(g = null):
	if (((J.t((g.get("heir") if g is Dictionary else J.g(g, "heir"))) and J.eq(J.typeof_((g.get("heir") if g is Dictionary else J.g(g, "heir"))), "object")) and J.eq(J.typeof_(J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "n")), "string")) and J.t(J.gi(APPR_TEMPS, J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "t")))):
		var _t1 = L_GamePhasesTown.cleanNick(J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "n"))
		if g is Dictionary: g["heir"] = {"n": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "Nameless"), "t": J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "t"), "p": (J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "p") if J.t(J.gi(APPR_PATH, J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "p"))) else "bone")}
		else: J.sk(g, "heir", {"n": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "Nameless"), "t": J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "t"), "p": (J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "p") if J.t(J.gi(APPR_PATH, J.g((g.get("heir") if g is Dictionary else J.g(g, "heir")), "p"))) else "bone")})
		pass
	else:
		J.del(g, "heir")
		pass
	if (J.t((g.get("mentor") if g is Dictionary else J.g(g, "mentor"))) and J.eq(J.typeof_((g.get("mentor") if g is Dictionary else J.g(g, "mentor"))), "object")):
		if g is Dictionary: g["mentor"] = {"n": "The old keeper"}
		else: J.sk(g, "mentor", {"n": "The old keeper"})
		pass
	else:
		J.del(g, "mentor")
		pass
	if (((J.t((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe"))) and J.eq(J.typeof_((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe"))), "object")) and J.eq(J.typeof_(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "n")), "string")) and J.t(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "inq"))):
		var _t2 = L_GamePhasesTown.cleanNick(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "n"))
		if g is Dictionary: g["apprFoe"] = {"n": (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "Nameless"), "lvl": J.m_max_v([1.0, J.m_floor((J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl")) if J.t(J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl"))) else 1.0))]), "di": (-1.0), "k": [], "inq": 1.0}
		else: J.sk(g, "apprFoe", {"n": (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "Nameless"), "lvl": J.m_max_v([1.0, J.m_floor((J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl")) if J.t(J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl"))) else 1.0))]), "di": (-1.0), "k": [], "inq": 1.0})
		pass
	else:
		if (((J.t((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe"))) and J.eq(J.typeof_((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe"))), "object")) and J.eq(J.typeof_(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "n")), "string")) and J.t(J.gi(L_GameData.RK, J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "di")))):
			var _t3 = L_GamePhasesTown.cleanNick(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "n"))
			var _f4 = func(x = null):
				return J.eq(J.typeof_(x), "string")
			if g is Dictionary: g["apprFoe"] = {"n": (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "Nameless"), "lvl": J.m_max_v([1.0, J.m_floor((J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl")) if J.t(J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl"))) else 1.0))]), "di": J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "di"), "k": (J.mc_slice(J.mc_filter(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "k"), _f4), 0.0, 2.0) if J.call_static("Array", "isArray", [J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "k")]) else [])}
			else: J.sk(g, "apprFoe", {"n": (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "Nameless"), "lvl": J.m_max_v([1.0, J.m_floor((J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl")) if J.t(J.n(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "lvl"))) else 1.0))]), "di": J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "di"), "k": (J.mc_slice(J.mc_filter(J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "k"), _f4), 0.0, 2.0) if J.call_static("Array", "isArray", [J.g((g.get("apprFoe") if g is Dictionary else J.g(g, "apprFoe")), "k")]) else [])})
			pass
		else:
			J.del(g, "apprFoe")
			pass
	if not J.call_static("Number", "isInteger", [(g.get("heirPick") if g is Dictionary else J.g(g, "heirPick"))]):
		J.del(g, "heirPick")
		pass

static var _RE0 = J.re("^t:", "")
