# Translated from src/game-dread.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameDread
extends RefCounted

static var DREAD_START = null
static var DREAD_REST = null
static var DREAD_RAISE = null
static var DREAD_SIEGE_WON = null
static var DREAD_SIEGE_LOST = null
static var DREAD_RAID = null
static var DREAD_COMM = null
static var DREAD_TITHE = null
static var TITHE_K = null
static var DREAD_BUILD = null
static var DREAD_UNPAID = null
static var DREAD_PLUNDER = null
static var TRIBUTE_K = null
static var UPKEEP = null
static var ORD_DUST = null
static var ORD_HUNT = null
static var CLEAN_RAISE = null
static var CALL_DAY = null
static var TRIBUTE_DAY = null
static var DREAD_BANDS = null
static var BELL_DEF = null
static var ORDERS = null

static func _top():
	DREAD_START = 30.0
	DREAD_REST = 40.0
	DREAD_RAISE = 0.1
	DREAD_SIEGE_WON = 6.0
	DREAD_SIEGE_LOST = 10.0
	DREAD_RAID = 3.0
	DREAD_COMM = 3.0
	DREAD_TITHE = 5.0
	TITHE_K = 0.05
	DREAD_BUILD = 2.0
	DREAD_UNPAID = 1.0
	DREAD_PLUNDER = 8.0
	TRIBUTE_K = 0.25
	UPKEEP = 15.0
	ORD_DUST = 10.0
	ORD_HUNT = 0.6
	CLEAN_RAISE = 5.0
	CALL_DAY = 3.0
	TRIBUTE_DAY = 5.0
	DREAD_BANDS = J.data("game_dread", "DREAD_BANDS")
	BELL_DEF = J.data("game_dread", "BELL_DEF")
	var _f1 = func(o = null):
		return (("Clear the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (o.get("g") if o is Dictionary else J.g(o, "g"))), "name"))) + " or a deeper gate")
	var _f2 = func():
		return (((("+" + J.s(L_GameData.QUEST_PTS)) + " stat point and ") + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP))) + "% of a level")
	var _f3 = func(o_1 = null):
		return (("Raise 3 " + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (o_1.get("role") if o_1 is Dictionary else J.g(o_1, "role"))), "label"))) + " minions")
	var _f4 = func():
		return (J.s((J.n(ORD_DUST) * J.n(J.add(L_GamePhasesTown.topGate(), 3.0)))) + " bone dust")
	var _f5 = func(o_2 = null):
		return (("Win a room in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (o_2.get("g") if o_2 is Dictionary else J.g(o_2, "g"))), "name"))) + " with no minion downed")
	var _f6 = func():
		return (("+" + J.s(CLEAN_RAISE)) + "% raise chance tomorrow")
	var _f7 = func():
		return "Spend a watch in town with the Charnel Yard"
	var _f8 = func():
		return "the Yard trains twice at once"
	var _f9 = func():
		return "Fill a commission"
	var _f10 = func():
		return (("the town calms (dread -" + J.s(DREAD_TITHE)) + ")")
	var _f11 = func():
		return "Climb 3 floors of the Hell Tower"
	var _f12 = func():
		return "a Tower trophy"
	var _f13 = func():
		return "Claim a bounty"
	var _f14 = func():
		return "half its gold again"
	var _f15 = func():
		return "Take gold and bodies from the town"
	var _f16 = func():
		return ((J.s(plunderGold()) + " gold at once, dread +") + J.s(DREAD_PLUNDER))
	ORDERS = {"hunt": {"name": "Hunt", "t": _f1, "pay": _f2}, "harvest": {"name": "Harvest", "t": _f3, "pay": _f4, "n": 3.0}, "clean": {"name": "Clean kill", "t": _f5, "pay": _f6}, "watch": {"name": "Stand watch", "t": _f7, "pay": _f8}, "tribute": {"name": "Tribute", "t": _f9, "pay": _f10}, "climb": {"name": "Climb", "t": _f11, "pay": _f12, "n": 3.0}, "debt": {"name": "Old debt", "t": _f13, "pay": _f14}, "plunder": {"name": "Plunder", "t": _f15, "pay": _f16}}

static func dreadOn():
	return (J.fcall(L_GamePhasesTown.siegeOpen, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))

static func dreadOf():
	return ((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.is_finite_((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")))) else DREAD_START)

static func dreadBand():
	if not J.t(dreadOn()):
		return (DREAD_BANDS[1] if DREAD_BANDS is Array and DREAD_BANDS.size() > 1 else J.gi(DREAD_BANDS, 1.0))
	var d = dreadOf()
	var b = (DREAD_BANDS[0] if DREAD_BANDS is Array and DREAD_BANDS.size() > 0 else J.gi(DREAD_BANDS, 0.0))
	for x in J.iter(DREAD_BANDS):
		if J.ge(d, (x.get("min") if x is Dictionary else J.g(x, "min"))):
			b = x
			pass
		pass
	return b

static func dread(n = null):
	if (not J.t(dreadOn()) or not (n is Array or n is Dictionary or (n and n == n))):
		return 0.0
	var b0 = J.g(dreadBand(), "id")
	if L_GameData.S is Dictionary: L_GameData.S["dread"] = J.div(J.m_round((J.n(L_GameData.clamp_(J.add(dreadOf(), n), 0.0, 100.0)) * 10.0)), 10.0)
	else: J.sk(L_GameData.S, "dread", J.div(J.m_round((J.n(L_GameData.clamp_(J.add(dreadOf(), n), 0.0, 100.0)) * 10.0)), 10.0))
	var b = dreadBand()
	if (not J.eq((b.get("id") if b is Dictionary else J.g(b, "id")), b0)):
		L_GamePlayer.notify(((("The town is " + J.mc_toLowerCase((b.get("name") if b is Dictionary else J.g(b, "name")))) + " now. ") + J.s((b.get("fx") if b is Dictionary else J.g(b, "fx")))), ("bad" if J.ge((b.get("min") if b is Dictionary else J.g(b, "min")), 50.0) else "ok"))
		L_GamePlayer.tally(("band_" + J.s((b.get("id") if b is Dictionary else J.g(b, "id")))))
		pass
	return n

static func dreadPriceK():
	return J.g(dreadBand(), "price")

static func dreadGap():
	return J.g(dreadBand(), "gap")

static func dreadPayK():
	return J.g(dreadBand(), "pay")

static func tollK():
	return (2.0 if J.t(L_GameTown2.hasSpec("bell", 5.0, "a")) else 1.0)

static func dreadWave(list = null, _r = null):
	var k = J.g(dreadBand(), "wave")
	if (not (k is float and k == 1.0)):
		for e in J.iter(list):
			var _t1 = J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(k)))])
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(k)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(k)))]))
			pass
		pass
	var _f2 = func(e_1 = null):
		return (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))
	if (J.eq(J.g(dreadBand(), "id"), "terror") and J.mc_some(list, _f2)):
		var _f3 = func(e_2 = null):
			return ((not J.t((e_2.get("elite") if e_2 is Dictionary else J.g(e_2, "elite")))) if J.t((not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))))) else (not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss")))))
		var _f4 = func(e_3 = null):
			if e_3 is Dictionary: e_3["elite"] = true
			else: J.sk(e_3, "elite", true)
			var _t5 = J.m_round((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * 1.5))
			if e_3 is Dictionary: e_3["hp"] = _t5
			else: J.sk(e_3, "hp", _t5)
			if e_3 is Dictionary: e_3["maxHp"] = _t5
			else: J.sk(e_3, "maxHp", _t5)
			if e_3 is Dictionary: e_3["atk"] = J.m_round((J.n((e_3.get("atk") if e_3 is Dictionary else J.g(e_3, "atk"))) * 1.25))
			else: J.sk(e_3, "atk", J.m_round((J.n((e_3.get("atk") if e_3 is Dictionary else J.g(e_3, "atk"))) * 1.25)))
		J.mc_forEach(J.mc_slice(J.mc_filter(list, _f3), 0.0, 2.0), _f4)
		pass

static func titheCost():
	return J.m_max_v([100.0, J.m_round((J.n(J.g(L_GameData.S, "gold")) * J.n(TITHE_K)))])

static func titheReady():
	var _t1 = dreadOn()
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.eq((L_GameData.S.get("titheDay") if L_GameData.S is Dictionary else J.g(L_GameData.S, "titheDay")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.ge(J.g(L_GameData.S, "gold"), titheCost()) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func payTithe():
	if not J.t(titheReady()):
		return 0.0
	var c = titheCost()
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	if L_GameData.S is Dictionary: L_GameData.S["titheDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(L_GameData.S, "titheDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	dread((-J.n(DREAD_TITHE)))
	L_GamePlayer.tally("tithes")
	J.fcall(L_Scenes.sfx, ["coin"])
	return c

static func dreadDawn():
	if not J.t(dreadOn()):
		return null
	var d = dreadOf()
	var rest = L_GamePantheon.dreadRest()
	if (not J.eq(d, rest)):
		dread(((-J.m_min_v([1.0, (J.n(d) - J.n(rest))])) if J.gt(d, rest) else J.m_min_v([1.0, (J.n(rest) - J.n(d))])))
		pass
	var b = J.g(dreadBand(), "id")
	if ((((b is String and b == "calm") and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), CALL_DAY)) and J.t(L_GamePhasesTown.bl("embalm"))) and J.lt(J.length_(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])), L_GameTown2.embHold())):
		var g = L_GamePhasesTown.topGate()
		var mob = L_GameData.pick(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"))
		var c = {"name": (mob[0] if mob is Array and mob.size() > 0 else J.gi(mob, 0.0)), "base": (mob[0] if mob is Array and mob.size() > 0 else J.gi(mob, 0.0)), "role": (mob[1] if mob is Array and mob.size() > 1 else J.gi(mob, 1.0)), "rankI": g, "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": ((mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0)) if J.t((mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0))) else 1.0), "af": ((mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0)) if J.t((mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0))) else 1.0), "boss": false, "elite": false}
		if J.t(L_GameTown2.embKeep(c, true)):
			L_GamePlayer.tally("mourners")
			L_GamePlayer.notify((("Mourners from the town leave " + J.s(L_GameSkillsMarket.withArticle((c.get("base") if c is Dictionary else J.g(c, "base"))))) + " at the gate. The Embalmery takes it in."), "ok")
			pass
		pass
	if ((b is String and b == "afraid") and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), TRIBUTE_DAY)):
		var g_1 = J.m_round((J.n(L_GamePhasesTown.siegeGoldPay()) * J.n(TRIBUTE_K)))
		var _o1 = L_GameData.S
		var _t2 = J.add(J.g(_o1, "gold"), g_1)
		J.sk_acc(_o1, "gold", _t2)
		L_GamePlayer.tally("tributes")
		L_GamePlayer.notify((("The frightened living leave a tribute at the gate: +" + J.s(g_1)) + " gold."), "ok")
		pass

static func bellDefense(list = null, r = null):
	var n = L_GameSiege2.sbl("bell")
	var k = L_GameSiege2.bellK()
	if (not (n is Array or n is Dictionary or (n and n == n)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
	if (J.ge(n, 1.0) and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0)):
		var _f1 = func(e = null):
			return L_GameGateRules.addDot(e, "bleed", J.m_max_v([1.0, J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.02) * J.n(k)))]), 3.0)
		J.mc_forEach(list, _f1)
		pass
	if (J.ge(n, 2.0) and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0)):
		var _f2 = func(e_1 = null):
			if e_1 is Dictionary: e_1["hp"] = J.m_max_v([1.0, (J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))) - J.m_round((((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * 0.1) * J.n(k)) * (1.0 - J.n(L_GameData.foeRes(e_1, "fire"))))))])
			else: J.sk(e_1, "hp", J.m_max_v([1.0, (J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))) - J.m_round((((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * 0.1) * J.n(k)) * (1.0 - J.n(L_GameData.foeRes(e_1, "fire"))))))]))
		J.mc_forEach(list, _f2)
		pass
	if J.ge(n, 3.0):
		var _f3 = func(e_2 = null):
			return (e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))
		var _f4 = func(e_3 = null):
			if e_3 is Dictionary: e_3["stun"] = J.m_max_v([((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun")) if J.t((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun"))) else 0.0), k])
			else: J.sk(e_3, "stun", J.m_max_v([((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun")) if J.t((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun"))) else 0.0), k]))
		J.mc_forEach(J.mc_filter(list, _f3), _f4)
		pass
	if J.ge(n, 4.0):
		var _f5 = func(e_4 = null):
			if e_4 is Dictionary: e_4["hp"] = J.m_max_v([1.0, (J.n((e_4.get("hp") if e_4 is Dictionary else J.g(e_4, "hp"))) - J.m_round(((J.n((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp"))) * 0.05) * J.n(k))))])
			else: J.sk(e_4, "hp", J.m_max_v([1.0, (J.n((e_4.get("hp") if e_4 is Dictionary else J.g(e_4, "hp"))) - J.m_round(((J.n((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp"))) * 0.05) * J.n(k))))]))
		J.mc_forEach(list, _f5)
		pass
	if J.ge(n, 5.0):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		if P_ is Dictionary: P_["shield"] = J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * 0.1) * J.n(k)))])
		else: J.sk(P_, "shield", J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * 0.1) * J.n(k)))]))
		pass

static func upkeepOf(k = null, lv = null):
	return J.m_round(((((J.m_max_v([0.0, (J.n((L_GamePhasesTown.blRaw(k) if (lv == null) else lv)) - 2.0)]) * J.n(UPKEEP)) * J.n(J.add(L_GamePhasesTown.topGate(), 1.0))) * J.n(L_GameCollection.inscTown())) * J.n(L_GameResearch.rsUpkeep())))

static func upkeepAll():
	var _f1 = func(a = null, k = null):
		return J.add(a, (0.0 if J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) else upkeepOf(k)))
	return J.mc_reduce(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f1, 0.0)

static func upkeepDawn():
	var was = ((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")) if J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))) else {})
	if L_GameData.S is Dictionary: L_GameData.S["unpaid"] = {}
	else: J.sk(L_GameData.S, "unpaid", {})
	var paid = 0.0
	var left = []
	var fk = L_GameDeep.dpUpKey()
	for k in J.iter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])):
		var c = (0.0 if (J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) or J.eq(k, fk)) else upkeepOf(k))
		if not (c is Array or c is Dictionary or (c and c == c)):
			continue
			pass
		if J.ge(J.g(L_GameData.S, "gold"), c):
			var _o1 = L_GameData.S
			var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
			J.sk_acc(_o1, "gold", _t2)
			paid = J.add(paid, c)
			pass
		else:
			J.si((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k, 1.0)
			J.mc_push(left, J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))
			pass
		pass
	if (paid is Array or paid is Dictionary or (paid and paid == paid)):
		L_GamePlayer.tally("upkeepG", paid)
		pass
	if J.t((float(left.size()) if left is Array else J.length_(left))):
		dread(DREAD_UNPAID)
		L_GamePlayer.notify((((("Upkeep unpaid: " + J.mc_join(left, ", ")) + " lose") + ("" if ((float(left.size()) if left is Array else J.length_(left)) > 1.0) else "s")) + " a level until a dawn can pay."), "bad")
		pass
	else:
		if J.t(J.length_(J.call_static("Object", "keys", [was]))):
			L_GamePlayer.notify("Upkeep paid: every building works again.", "ok")
			pass
	if (not J.eq(J.length_(J.call_static("Object", "keys", [was])), J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))])))):
		L_GamePlayer.syncArmy()
		pass
	if J.t(J.g(L_GameData.S.unpaid, "crypt")):
		L_GamePhasesTown.armyOverflow("The Crypt is unpaid: ")
	return paid

static func ordersOn():
	return (J.gt(L_GamePhasesTown.builtLevels(), 0.0) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))

static func plunderGold():
	return J.m_round((J.n(L_GamePhasesTown.siegeGoldPay()) * 0.5))

static func ordHash(n = null):
	var a = J.ushr(J.bxor(J.bxor(J.m_imul(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 11.0), 2654435761.0), J.m_imul(J.add(n, 5.0), 40503.0)), J.m_imul(J.add(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 3.0), 97.0)), 0.0)
	a = J.bxor(a, J.ushr(a, 15.0))
	a = J.ushr(J.m_imul(a, 2246822519.0), 0.0)
	return J.div(J.ushr(J.bxor(a, J.ushr(a, 13.0)), 0.0), 4294967296.0)

static func makeOrders(bon = null):
	var g = L_GamePhasesTown.topGate()
	var roles = J.call_static("Object", "keys", [L_GameData.ROLES])
	var pool = ["harvest", "clean", "debt"]
	var out = []
	var bn = (bon if (bon is Array or bon is Dictionary or (bon and bon == bon)) else [])
	if J.t(L_GamePhasesTown.bl("yard")):
		J.mc_push(pool, "watch")
		pass
	var _f1 = func(c = null):
		return (not J.t((c.get("done") if c is Dictionary else J.g(c, "done"))))
	if ((J.t((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm"))) and J.eq(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.mc_some(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list"), _f1)):
		J.mc_push(pool, "tribute")
		pass
	if J.t(L_GamePhasesTown.towerOpen()):
		J.mc_push(pool, "climb")
		pass
	if J.lt(ordHash(0.0), ORD_HUNT):
		J.mc_push(out, {"k": "hunt", "g": J.m_max_v([0.0, (J.n(g) - (1.0 if J.lt(ordHash(1.0), 0.5) else 0.0))])})
		pass
	if J.eq(J.g(dreadBand(), "id"), "terror"):
		J.mc_push(out, {"k": "plunder"})
		pass
	var i = 2.0
	while ((((float(out.size()) if out is Array else J.length_(out)) + (float(bn.size()) if bn is Array else J.length_(bn))) < 3.0) and J.t((float(pool.size()) if pool is Array else J.length_(pool)))):
		var _t2 = J.n(i)
		i = _t2 + 1.0
		var k = J.gi(J.mc_splice(pool, J.m_floor((J.n(ordHash(_t2)) * (float(pool.size()) if pool is Array else J.length_(pool)))), 1.0), 0.0)
		var o = {"k": k}
		if ((k is String and k == "tribute") or (k is String and k == "debt")):
			J.mc_push(bn, ("market" if (k is String and k == "tribute") else "town"))
			continue
			pass
		if (k is String and k == "harvest"):
			var _t3 = J.n(i)
			i = _t3 + 1.0
			if o is Dictionary: o["role"] = J.gi(roles, J.m_floor((J.n(ordHash(_t3)) * (float(roles.size()) if roles is Array else J.length_(roles)))))
			else: J.sk(o, "role", J.gi(roles, J.m_floor((J.n(ordHash(_t3)) * (float(roles.size()) if roles is Array else J.length_(roles))))))
			pass
		if (k is String and k == "clean"):
			if o is Dictionary: o["g"] = J.m_max_v([0.0, (J.n(g) - 1.0)])
			else: J.sk(o, "g", J.m_max_v([0.0, (J.n(g) - 1.0)]))
			pass
		J.mc_push(out, o)
		pass
	return out

static func orders():
	if not J.t(ordersOn()):
		return null
	if (not J.t((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))) or (not J.eq(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		var bon = []
		if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": makeOrders(bon), "pick": (-1.0), "n": 0.0, "done": false}
		else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": makeOrders(bon), "pick": (-1.0), "n": 0.0, "done": false})
		if J.t((float(bon.size()) if bon is Array else J.length_(bon))):
			J.sk((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "bonus", bon)
			pass
		pass
	return (L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))

static func orderNow():
	var o = orders()
	return (J.gi((o.get("list") if o is Dictionary else J.g(o, "list")), (o.get("pick") if o is Dictionary else J.g(o, "pick"))) if (((o is Array or o is Dictionary or (o and o == o)) and J.ge((o.get("pick") if o is Dictionary else J.g(o, "pick")), 0.0)) and not J.t((o.get("done") if o is Dictionary else J.g(o, "done")))) else null)

static func pickOrder(i = null):
	var O = orders()
	if (((not (O is Array or O is Dictionary or (O and O == O)) or J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), i))):
		return false
	if O is Dictionary: O["pick"] = i
	else: J.sk(O, "pick", i)
	L_GamePlayer.tally("ordersPicked")
	if J.eq(J.g(J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), i), "k"), "plunder"):
		orderDone()
		pass
	return true

static func orderDone():
	var O = (L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))
	var o = J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), (O.get("pick") if O is Dictionary else J.g(O, "pick")))
	if O is Dictionary: O["done"] = true
	else: J.sk(O, "done", true)
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims", J.add((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims")) else 0.0), 1.0))
	L_GamePlayer.tally("orders")
	L_GamePlayer.tally(("ord_" + J.s((o.get("k") if o is Dictionary else J.g(o, "k")))))
	var m = ""
	var xp = J.m_round((J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])) * J.n(L_GameData.QUEST_XP)))
	L_GamePlayer.addXp(xp)
	if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt"):
		var _o1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var _t2 = J.add((_o1.get("pts") if _o1 is Dictionary else J.g(_o1, "pts")), L_GameData.QUEST_PTS)
		if _o1 is Dictionary: _o1["pts"] = _t2
		else: J.sk(_o1, "pts", _t2)
		m = (((("+" + J.s(L_GameData.QUEST_PTS)) + " stat point and +") + J.s(xp)) + " XP")
		pass
	else:
		if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "harvest"):
			var d = (J.n(ORD_DUST) * J.n(J.add(L_GamePhasesTown.topGate(), 3.0)))
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d)
			else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d))
			m = (("+" + J.s(d)) + " bone dust")
			pass
		else:
			if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "clean"):
				if L_GameData.S is Dictionary: L_GameData.S["cleanDay"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)
				else: J.sk(L_GameData.S, "cleanDay", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))
				m = (("+" + J.s(CLEAN_RAISE)) + "% raise chance tomorrow")
				pass
			else:
				if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "watch"):
					var n = J.add(L_GameTown2.yardDawn(), L_GameTown2.yardDawn())
					m = (((("the Charnel Yard trains twice (" + J.s(n)) + " level") + ("" if (n is float and n == 1.0) else "s")) + ")")
					pass
				else:
					if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "tribute"):
						dread((-J.n(DREAD_TITHE)))
						m = "the town calms"
						pass
					else:
						if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "climb"):
							var _f3 = func(k = null):
								return J.mc_startsWith(k, "t:")
							var ks = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f3)
							var k_1 = J.gi(ks, J.m_min_v([((float(ks.size()) if ks is Array else J.length_(ks)) - 1.0), J.m_floor(J.div(J.n((J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best")) else 1.0)), 25.0))]))
							if (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)):
								J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)) else 0.0), 1.0))
								m = ("+1 " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_1), "name")))
								pass
							pass
						else:
							if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "debt"):
								var _t4 = J.m_round((J.n(((O.get("bg") if O is Dictionary else J.g(O, "bg")) if J.t((O.get("bg") if O is Dictionary else J.g(O, "bg"))) else 0.0)) * 0.5))
								var g = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (100.0 * J.n(J.add(L_GamePhasesTown.topGate(), 1.0))))
								var _o5 = L_GameData.S
								var _t6 = J.add(J.g(_o5, "gold"), g)
								J.sk_acc(_o5, "gold", _t6)
								m = (("+" + J.s(g)) + " gold")
								pass
							else:
								if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "plunder"):
									var g_1 = plunderGold()
									var _o7 = L_GameData.S
									var _t8 = J.add(J.g(_o7, "gold"), g_1)
									J.sk_acc(_o7, "gold", _t8)
									dread(DREAD_PLUNDER)
									m = (("+" + J.s(g_1)) + " gold, and the town hates you more")
									pass
	L_GamePlayer.notify(((((("Order fulfilled (" + J.s(J.g(J.gi(ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k"))), "name"))) + "): ") + J.s(m)) + ("" if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt") else ((", +" + J.s(xp)) + " XP"))) + "."), "ok")
	J.fcall(L_Scenes.sfx, ["coin"])

static func orderEv(k = null, x = null):
	var o = orderNow()
	if not (o is Array or o is Dictionary or (o and o == o)):
		return null
	var O = (L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))
	if (((k is String and k == "clear") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt")) and J.ge(x, (o.get("g") if o is Dictionary else J.g(o, "g")))):
		orderDone()
		pass
	else:
		if ((((k is String and k == "raise") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "harvest")) and (x is Array or x is Dictionary or (x and x == x))) and J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), (o.get("role") if o is Dictionary else J.g(o, "role")))):
			var _o1 = O
			var _t2 = J.n((_o1.get("n") if _o1 is Dictionary else J.g(_o1, "n")))
			if _o1 is Dictionary: _o1["n"] = _t2 + 1.0
			else: J.sk(_o1, "n", _t2 + 1.0)
			if ((_t2 + 1.0) >= 3.0):
				orderDone()
				pass
			pass
		else:
			if (((((k is String and k == "room") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "clean")) and (x is Array or x is Dictionary or (x and x == x))) and J.t((x.get("ok") if x is Dictionary else J.g(x, "ok")))) and J.ge((x.get("di") if x is Dictionary else J.g(x, "di")), (o.get("g") if o is Dictionary else J.g(o, "g")))):
				orderDone()
				pass
			else:
				if ((k is String and k == "floor") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "climb")):
					var _o3 = O
					var _t4 = J.n((_o3.get("n") if _o3 is Dictionary else J.g(_o3, "n")))
					if _o3 is Dictionary: _o3["n"] = _t4 + 1.0
					else: J.sk(_o3, "n", _t4 + 1.0)
					if ((_t4 + 1.0) >= 3.0):
						orderDone()
						pass
					pass
				else:
					if ((k is String and k == "comm") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "tribute")):
						orderDone()
						pass
					else:
						if ((k is String and k == "bounty") and J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "debt")):
							if O is Dictionary: O["bg"] = (x if (x is Array or x is Dictionary or (x and x == x)) else 0.0)
							else: J.sk(O, "bg", (x if (x is Array or x is Dictionary or (x and x == x)) else 0.0))
							orderDone()
							pass

static func standWatch():
	var o = orderNow()
	if (((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "watch"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0)):
		return false
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	orderDone()
	if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0):
		L_GamePlayer.endDay()
		pass
	return true

static func dayWork():
	var xp = J.m_round((J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])) * J.n(L_GameData.QUEST_XP)))
	L_GamePlayer.addXp(xp)
	L_GamePlayer.tally("dayWork")
	L_GamePlayer.notify((("A day's work done without an order: +" + J.s(xp)) + " XP."), "")

static func cleanRaise():
	return (CLEAN_RAISE if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq((L_GameData.S.get("cleanDay") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cleanDay")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else 0.0)

static func ordersTxt(o = null):
	return ((J.s(J.g(J.gi(ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k"))), "name")) + ": ") + J.s(J.mcall(J.gi(ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k"))), "t", [o])))

static func dreadFix(g = null):
	if g is Dictionary: g["dread"] = (L_GameData.clamp_(J.n((g.get("dread") if g is Dictionary else J.g(g, "dread"))), 0.0, 100.0) if J.is_finite_((g.get("dread") if g is Dictionary else J.g(g, "dread"))) else DREAD_START)
	else: J.sk(g, "dread", (L_GameData.clamp_(J.n((g.get("dread") if g is Dictionary else J.g(g, "dread"))), 0.0, 100.0) if J.is_finite_((g.get("dread") if g is Dictionary else J.g(g, "dread"))) else DREAD_START))
	var u = {}
	if (J.t((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))) and J.eq(J.typeof_((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))), "object")):
		for k in J.keys((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))):
			if (J.t(J.gi(L_GamePhasesTown.BUILD, k)) and J.t(J.gi((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid")), k))):
				J.si(u, k, 1.0)
				pass
			pass
		pass
	if g is Dictionary: g["unpaid"] = u
	else: J.sk(g, "unpaid", u)
	var O = (g.get("orders") if g is Dictionary else J.g(g, "orders"))
	if ((((O is Array or O is Dictionary or (O and O == O)) and J.eq(J.typeof_(O), "object")) and J.is_finite_((O.get("day") if O is Dictionary else J.g(O, "day")))) and J.call_static("Array", "isArray", [(O.get("list") if O is Dictionary else J.g(O, "list"))])):
		var _f1 = func(o = null):
			var _t2 = ((((o.get("g") if o is Dictionary else J.g(o, "g")) == null) if J.t(((o.get("g") if o is Dictionary else J.g(o, "g")) == null)) else J.gi(L_GameData.DUNGEONS, (o.get("g") if o is Dictionary else J.g(o, "g")))) if J.t((J.gi(ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k"))) if (o is Array or o is Dictionary or (o and o == o)) else o)) else (J.gi(ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k"))) if (o is Array or o is Dictionary or (o and o == o)) else o))
			var _t4 = (((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "harvest")) if J.t((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "harvest"))) else J.gi(L_GameData.ROLES, (o.get("role") if o is Dictionary else J.g(o, "role")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			var _t5 = _t4
			if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
				_t5 = (((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt")) and (not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "clean"))) if J.t(((not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt")) and (not J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "clean")))) else J.gi(L_GameData.DUNGEONS, (o.get("g") if o is Dictionary else J.g(o, "g"))))
			return _t5
		var list = J.mc_slice(J.mc_filter((O.get("list") if O is Dictionary else J.g(O, "list")), _f1), 0.0, 3.0)
		if g is Dictionary: g["orders"] = {"day": J.m_floor((O.get("day") if O is Dictionary else J.g(O, "day"))), "list": list, "pick": ((O.get("pick") if O is Dictionary else J.g(O, "pick")) if ((J.call_static("Number", "isInteger", [(O.get("pick") if O is Dictionary else J.g(O, "pick"))]) and J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)) and J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), (float(list.size()) if list is Array else J.length_(list)))) else (-1.0)), "n": J.m_max_v([0.0, J.m_floor((J.n((O.get("n") if O is Dictionary else J.g(O, "n"))) if J.t(J.n((O.get("n") if O is Dictionary else J.g(O, "n")))) else 0.0))]), "done": (not not J.t((O.get("done") if O is Dictionary else J.g(O, "done"))))}
		else: J.sk(g, "orders", {"day": J.m_floor((O.get("day") if O is Dictionary else J.g(O, "day"))), "list": list, "pick": ((O.get("pick") if O is Dictionary else J.g(O, "pick")) if ((J.call_static("Number", "isInteger", [(O.get("pick") if O is Dictionary else J.g(O, "pick"))]) and J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)) and J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), (float(list.size()) if list is Array else J.length_(list)))) else (-1.0)), "n": J.m_max_v([0.0, J.m_floor((J.n((O.get("n") if O is Dictionary else J.g(O, "n"))) if J.t(J.n((O.get("n") if O is Dictionary else J.g(O, "n")))) else 0.0))]), "done": (not not J.t((O.get("done") if O is Dictionary else J.g(O, "done"))))})
		if (J.eq(J.typeof_((O.get("bg") if O is Dictionary else J.g(O, "bg"))), "number") and J.is_finite_((O.get("bg") if O is Dictionary else J.g(O, "bg")))):
			J.sk((g.get("orders") if g is Dictionary else J.g(g, "orders")), "bg", J.m_max_v([0.0, (O.get("bg") if O is Dictionary else J.g(O, "bg"))]))
			pass
		if J.call_static("Array", "isArray", [(O.get("bonus") if O is Dictionary else J.g(O, "bonus"))]):
			var _f6 = func(x = null, i = null, a = null):
				return (J.eq(J.mc_indexOf(a, x), i) if J.t(((x is String and x == "market") if J.t((x is String and x == "market")) else (x is String and x == "town"))) else ((x is String and x == "market") if J.t((x is String and x == "market")) else (x is String and x == "town")))
			var b = J.mc_filter((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), _f6)
			if J.t((float(b.size()) if b is Array else J.length_(b))):
				J.sk((g.get("orders") if g is Dictionary else J.g(g, "orders")), "bonus", b)
				pass
			pass
		pass
	else:
		if g is Dictionary: g["orders"] = null
		else: J.sk(g, "orders", null)
		pass
	for k_1 in J.iter(["titheDay", "cleanDay"]):
		if ((J.gi(g, k_1) != null) and not J.is_finite_(J.gi(g, k_1))):
			J.del(g, k_1)
			pass
		pass

static func ordersHTML():
	var O = orders()
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var o = (J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), (O.get("pick") if O is Dictionary else J.g(O, "pick"))) if J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0) else null)
	var _f1 = func(x = null):
		return (((((" (" + J.s(J.m_min_v([(O.get("n") if O is Dictionary else J.g(O, "n")), J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n")]))) + "/") + J.s(J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n"))) + ")") if J.t(J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n")) else "")
	var prog = _f1
	var _f2 = func(x_1 = null, i = null):
		return (((((((((((((("<div class=\"q-row" + (" on" if J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) else "")) + "\"><span class=\"box") + (" on" if (J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) and J.t((O.get("done") if O is Dictionary else J.g(O, "done")))) else "")) + "\"></span><span><b>") + J.s(J.g(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "name"))) + "</b>: ") + J.s(J.mcall(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "t", [x_1]))) + J.s((J.fcall(prog, [x_1]) if J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) else ""))) + "<br><small class=\"u-sub\">Pays ") + J.s(J.mcall(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "pay", [x_1]))) + "</small></span>") + ((("<button class=\"btn small\" data-a=\"ord\" data-k=\"" + J.s(i)) + "\">Take</button>") if (J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0) and (town is Array or town is Dictionary or (town and town == town))) else "")) + ((("<button class=\"btn small primary\" data-a=\"standwatch\"" + (" disabled" if J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0) else "")) + ">Stand watch</button>") if (((J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) and not J.t((O.get("done") if O is Dictionary else J.g(O, "done")))) and J.eq((x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k")), "watch")) and (town is Array or town is Dictionary or (town and town == town))) else "")) + "</div>")
	return (((((((((((("<section class=\"win" + J.s(L_Scenes.foldCls("quest"))) + "\" aria-labelledby=\"h-quest\"><h2 class=\"win-h\" id=\"h-quest\">Daily orders &middot; Day ") + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "<span class=\"fold-sum\">") + ("fulfilled" if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else ("in hand" if (o is Array or o is Dictionary or (o and o == o)) else "pick one"))) + "</span>") + J.s(L_Scenes.foldBtn("quest"))) + "</h2>") + J.mc_join(J.mc_map((O.get("list") if O is Dictionary else J.g(O, "list")), _f2), "")) + ("<p class=\"q-note ok\">Today's order is fulfilled.</p>" if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else ("" if (o is Array or o is Dictionary or (o and o == o)) else (("<p class=\"q-note\">" + ("Take one order for today. Only a Hunt pays a stat point." if (town is Array or town is Dictionary or (town and town == town)) else "Orders are taken in town.")) + "</p>")))) + J.s(L_UiPanels.brief("orders", (("Three orders are posted at dawn; you take one and it pays once when done, always with " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP))) + "% of a level. They lapse at dawn."), "q-note"))) + "</section>")

static func dreadRules():
	return (("Raising in the gates, raids on the two nearest gates and new building levels frighten the town; sieges won, commissions and tithes calm it. Each dawn it drifts a point toward " + J.s(DREAD_REST)) + ".")

static func dreadHTML():
	if not J.t(dreadOn()):
		return ""
	var d = J.m_round(dreadOf())
	var b = dreadBand()
	var up = upkeepAll()
	var _f1 = func(k = null):
		return J.g(J.gi(L_GamePhasesTown.BUILD, k), "name")
	return ((((((((((((((("<div class=\"dread-card note\"><i>Dread</i><span><b>" + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + "</b> <span>(") + J.s(d)) + "/100).</span> <span>") + J.s((b.get("fx") if b is Dictionary else J.g(b, "fx")))) + "</span></span>") + "<div class=\"meter dread-m\" role=\"meter\" aria-valuemin=\"0\" aria-valuemax=\"100\" aria-valuenow=\"") + J.s(d)) + "\" aria-label=\"Dread\"><i style=\"width:") + J.s(d)) + "%\"></i></div>") + ((((("<small class=\"u-sub\">Upkeep: " + J.s(up)) + " gold a day at dawn.") + (((" Unpaid: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [(L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))]), _f1), ", ")) + ".") if J.t(J.length_(J.call_static("Object", "keys", [((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")) if J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))) else {})]))) else "")) + "</small>") if (up is Array or up is Dictionary or (up and up == up)) else "")) + ((((((((("<button class=\"btn small\" data-a=\"tithe\"" + ("" if J.t(titheReady()) else " disabled")) + " title=\"Pay the Old Shrine ") + J.s(L_GamePhasesTown.b100(TITHE_K))) + "% of your gold, once a day: dread -") + J.s(DREAD_TITHE)) + "\">Pay a tithe (") + J.s(titheCost())) + " gold)</button>") if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else "")) + J.s(L_UiPanels.brief("dread", dreadRules(), "q-note"))) + "</div>")

static func upkeepLine(k = null):
	var lv = L_GamePhasesTown.blRaw(k)
	var now = upkeepOf(k)
	var nx = (upkeepOf(k, J.add(lv, 1.0)) if J.lt(lv, L_GamePhasesTown.BUILD_MAX) else 0.0)
	return (((((("<div class=\"u-sub\">Upkeep: " + J.s(now)) + " gold a day") + (" <span class=\"u-tag bad\">Unpaid: a level is off</span>" if (J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))) and J.t(J.gi((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k))) else "")) + ".</div>") if (now is Array or now is Dictionary or (now and now == now)) else "") + ((((("<div class=\"u-sub\">Level " + J.s(J.add(lv, 1.0))) + " adds ") + J.s((J.n(nx) - J.n(now)))) + " gold a day in upkeep.</div>") if J.gt(nx, now) else ""))

