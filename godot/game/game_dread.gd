# Translated from src/game-dread.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameDread
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameCollection = preload("res://game/game_collection.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDeep = preload("res://game/game_deep.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
@warning_ignore_restore("shadowed_global_identifier")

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
	ORDERS = {
		"hunt": {"name": "Hunt", "t": func(o): return "Break the keeper of the " + J.s(L_GameData.DUNGEONS[int(o.g)].name) + ", or of a deeper gate",
			"pay": func(): return "+" + J.s(L_GameData.QUEST_PTS) + " stat point and " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP)) + "% of a level"},
		"harvest": {"name": "Harvest", "t": func(_o): return "Raise three of the dead", "pay": func(): return J.s(harvest_dust()) + " bone dust", "n": 3.0},
		"clean": {"name": "Everyone home", "t": func(o): return "Come home from the " + J.s(L_GameData.DUNGEONS[int(o.g)].name) + " or a deeper gate with nobody lost",
			"pay": func(): return "+" + J.s(CLEAN_RAISE) + "% raise chance tomorrow"},
		"hold": {"name": "A light left on", "t": func(_o): return "Leave one of yours below to hold a room", "pay": func(): return J.s(hold_gold()) + " gold"},
		"plunder": {"name": "Plunder", "t": func(_o): return "Take gold and bodies from the town",
			"pay": func(): return J.s(plunderGold()) + " gold at once, dread +" + J.s(DREAD_PLUNDER)}}


static func dreadOn():
	return (J.fcall(L_GamePhasesTown.siegeOpen, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))

static func dreadOf():
	return (L_GameData.S.get("dread") if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.is_finite_(L_GameData.S.get("dread"))) else DREAD_START)

static func dreadBand():
	if not J.t(dreadOn()):
		return (DREAD_BANDS[1] if DREAD_BANDS is Array and DREAD_BANDS.size() > 1 else J.gi(DREAD_BANDS, 1.0))
	var d = dreadOf()
	var b = (DREAD_BANDS[0] if DREAD_BANDS is Array and DREAD_BANDS.size() > 0 else J.gi(DREAD_BANDS, 0.0))
	for x in J.iter(DREAD_BANDS):
		if J.ge(d, (x.get("min") if x is Dictionary else J.g(x, "min"))):
			b = x
	return b

static func dread(n = null):
	if (not J.t(dreadOn()) or not (n is Array or n is Dictionary or (n and n == n))):
		return 0.0
	var b0 = J.g(dreadBand(), "id")
	L_GameData.S["dread"] = J.div(J.m_round((J.n(L_GameData.clamp_(J.add(dreadOf(), n), 0.0, 100.0)) * 10.0)), 10.0)
	var b = dreadBand()
	if (not J.eq((b.get("id") if b is Dictionary else J.g(b, "id")), b0)):
		L_GamePlayer.notify(((("The town is " + J.mc_toLowerCase((b.get("name") if b is Dictionary else J.g(b, "name")))) + " now. ") + J.s((b.get("fx") if b is Dictionary else J.g(b, "fx")))), ("bad" if J.ge((b.get("min") if b is Dictionary else J.g(b, "min")), 50.0) else "ok"))
		L_GamePlayer.tally(("band_" + J.s((b.get("id") if b is Dictionary else J.g(b, "id")))))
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

static func titheCost():
	return J.m_max_v([100.0, J.m_round((J.n(J.g(L_GameData.S, "gold")) * J.n(TITHE_K)))])

static func titheReady():
	var _t1 = dreadOn()
	var _t2 = (J.eq(L_GameData.S.get("mode"), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.eq(L_GameData.S.get("titheDay"), L_GameData.S.get("day"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.ge(J.g(L_GameData.S, "gold"), titheCost()) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func payTithe():
	if not J.t(titheReady()):
		return 0.0
	var c = titheCost()
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
	J.sk_acc(_o1, "gold", _t2)
	L_GameData.S["titheDay"] = L_GameData.S.get("day")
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
	var b = J.g(dreadBand(), "id")
	if ((((b is String and b == "calm") and J.eq(J.mod(L_GameData.S.get("day"), 7.0), CALL_DAY)) and J.t(L_GamePhasesTown.bl("embalm"))) and J.lt(J.length_((L_GameData.S.get("embalm") if J.t(L_GameData.S.get("embalm")) else [])), L_GameTown2.embHold())):
		var g = L_GamePhasesTown.topGate()
		var mob = L_GameData.pick(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"))
		var c = {"name": (mob[0] if mob is Array and mob.size() > 0 else J.gi(mob, 0.0)), "base": (mob[0] if mob is Array and mob.size() > 0 else J.gi(mob, 0.0)), "role": (mob[1] if mob is Array and mob.size() > 1 else J.gi(mob, 1.0)), "rankI": g, "lvl": J.m_max_v([1.0, (J.n(J.g(L_GameData.S.get("player"), "lvl")) - 2.0)]), "hf": ((mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0)) if J.t((mob[2] if mob is Array and mob.size() > 2 else J.gi(mob, 2.0))) else 1.0), "af": ((mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0)) if J.t((mob[3] if mob is Array and mob.size() > 3 else J.gi(mob, 3.0))) else 1.0), "boss": false, "elite": false}
		if J.t(L_GameTown2.embKeep(c, true)):
			L_GamePlayer.tally("mourners")
			L_GamePlayer.notify((("Mourners from the town leave " + J.s(L_GameSkillsMarket.withArticle((c.get("base") if c is Dictionary else J.g(c, "base"))))) + " at the gate. The Embalmery takes it in."), "ok")
	if ((b is String and b == "afraid") and J.eq(J.mod(L_GameData.S.get("day"), 7.0), TRIBUTE_DAY)):
		var g_1 = J.m_round((J.n(L_GamePhasesTown.siegeGoldPay()) * J.n(TRIBUTE_K)))
		var _o1 = L_GameData.S
		var _t2 = J.add(J.g(_o1, "gold"), g_1)
		J.sk_acc(_o1, "gold", _t2)
		L_GamePlayer.tally("tributes")
		L_GamePlayer.notify((("The frightened living leave a tribute at the gate: +" + J.s(g_1)) + " gold."), "ok")

static func bellDefense(list = null, r = null):
	var n = L_GameSiege2.sbl("bell")
	var k = L_GameSiege2.bellK()
	if (not (n is Array or n is Dictionary or (n and n == n)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
	if (J.ge(n, 1.0) and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0)):
		var _f1 = func(e = null):
			return L_GameGateRules.addDot(e, "bleed", J.m_max_v([1.0, J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.02) * J.n(k)))]), 3.0)
		J.mc_forEach(list, _f1)
	if (J.ge(n, 2.0) and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0)):
		var _f2 = func(e_1 = null):
			if e_1 is Dictionary: e_1["hp"] = J.m_max_v([1.0, (J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))) - J.m_round((((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * 0.1) * J.n(k)) * (1.0 - J.n(L_GameData.foeRes(e_1, "fire"))))))])
			else: J.sk(e_1, "hp", J.m_max_v([1.0, (J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))) - J.m_round((((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * 0.1) * J.n(k)) * (1.0 - J.n(L_GameData.foeRes(e_1, "fire"))))))]))
		J.mc_forEach(list, _f2)
	if J.ge(n, 3.0):
		var _f3 = func(e_2 = null):
			return (e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))
		var _f4 = func(e_3 = null):
			if e_3 is Dictionary: e_3["stun"] = J.m_max_v([((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun")) if J.t((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun"))) else 0.0), k])
			else: J.sk(e_3, "stun", J.m_max_v([((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun")) if J.t((e_3.get("stun") if e_3 is Dictionary else J.g(e_3, "stun"))) else 0.0), k]))
		J.mc_forEach(J.mc_filter(list, _f3), _f4)
	if J.ge(n, 4.0):
		var _f5 = func(e_4 = null):
			if e_4 is Dictionary: e_4["hp"] = J.m_max_v([1.0, (J.n((e_4.get("hp") if e_4 is Dictionary else J.g(e_4, "hp"))) - J.m_round(((J.n((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp"))) * 0.05) * J.n(k))))])
			else: J.sk(e_4, "hp", J.m_max_v([1.0, (J.n((e_4.get("hp") if e_4 is Dictionary else J.g(e_4, "hp"))) - J.m_round(((J.n((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp"))) * 0.05) * J.n(k))))]))
		J.mc_forEach(list, _f5)
	if J.ge(n, 5.0):
		var P_ = L_GameData.S.get("player")
		if P_ is Dictionary: P_["shield"] = J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * 0.1) * J.n(k)))])
		else: J.sk(P_, "shield", J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * 0.1) * J.n(k)))]))

static func upkeepOf(k = null, lv = null):
	return J.m_round(((((J.m_max_v([0.0, (J.n((L_GamePhasesTown.blRaw(k) if (lv == null) else lv)) - 2.0)]) * J.n(UPKEEP)) * J.n(J.add(L_GamePhasesTown.topGate(), 1.0))) * J.n(L_GameCollection.inscTown())) * J.n(L_GameResearch.rsUpkeep())))

static func upkeepAll():
	var _f1 = func(a = null, k = null):
		return J.add(a, (0.0 if J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) else upkeepOf(k)))
	return J.mc_reduce(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f1, 0.0)

static func upkeepDawn():
	var was = (L_GameData.S.get("unpaid") if J.t(L_GameData.S.get("unpaid")) else {})
	L_GameData.S["unpaid"] = {}
	var paid = 0.0
	var left = []
	var fk = L_GameDeep.dpUpKey()
	for k in J.iter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])):
		var c = (0.0 if (J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) or J.eq(k, fk)) else upkeepOf(k))
		if not (c is Array or c is Dictionary or (c and c == c)):
			continue
		if J.ge(J.g(L_GameData.S, "gold"), c):
			var _o1 = L_GameData.S
			var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
			J.sk_acc(_o1, "gold", _t2)
			paid = J.add(paid, c)
		else:
			J.si(L_GameData.S.get("unpaid"), k, 1.0)
			J.mc_push(left, J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))
	if (paid is Array or paid is Dictionary or (paid and paid == paid)):
		L_GamePlayer.tally("upkeepG", paid)
	if J.t((float(left.size()) if left is Array else J.length_(left))):
		dread(DREAD_UNPAID)
		L_GamePlayer.notify((((("Upkeep unpaid: " + J.mc_join(left, ", ")) + " lose") + ("" if ((float(left.size()) if left is Array else J.length_(left)) > 1.0) else "s")) + " a level until a dawn can pay."), "bad")
	else:
		if J.t(J.length_(J.call_static("Object", "keys", [was]))):
			L_GamePlayer.notify("Upkeep paid: every building works again.", "ok")
	if (not J.eq(J.length_(J.call_static("Object", "keys", [was])), J.length_(J.call_static("Object", "keys", [L_GameData.S.get("unpaid")])))):
		L_GamePlayer.syncArmy()
	if J.t(J.g(L_GameData.S.unpaid, "crypt")):
		L_GamePhasesTown.armyOverflow("The Crypt is unpaid: ")
	return paid

static func ordersOn():
	return (J.gt(L_GamePhasesTown.builtLevels(), 0.0) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))

static func plunderGold():
	return J.m_round((J.n(L_GamePhasesTown.siegeGoldPay()) * 0.5 * L_GameResearch.rsErrand()))

static func ordHash(n = null):
	var a = J.ushr(J.bxor(J.bxor(J.m_imul(J.add(L_GameData.S.get("day"), 11.0), 2654435761.0), J.m_imul(J.add(n, 5.0), 40503.0)), J.m_imul(J.add((L_GameData.S.get("ngp") if J.t(L_GameData.S.get("ngp")) else 0.0), 3.0), 97.0)), 0.0)
	a = J.bxor(a, J.ushr(a, 15.0))
	a = J.ushr(J.m_imul(a, 2246822519.0), 0.0)
	return J.div(J.ushr(J.bxor(a, J.ushr(a, 13.0)), 0.0), 4294967296.0)

static func harvest_dust() -> float:
	return J.n(J.m_round(ORD_DUST * J.n(L_GamePhasesTown.topGate() + 3.0) * L_GameResearch.rsErrand()))


static func hold_gold() -> float:
	return 100.0 * J.n(L_GamePhasesTown.topGate() + 1.0) * L_GameResearch.rsErrand()


## The day's errands, of which you take one: a hunt on most days, plunder in a terrified town, and what the day's dice add.
static func makeOrders() -> Array:
	var g := J.n(L_GamePhasesTown.topGate())
	var pool := ["harvest", "clean"]
	if J.t(L_GameNights.open(g)):
		pool.append("hold")
	var out := []
	if J.lt(ordHash(0.0), ORD_HUNT):
		out.append({"k": "hunt", "g": maxf(0.0, g - (1.0 if J.lt(ordHash(1.0), 0.5) else 0.0))})
	if J.eq(J.g(dreadBand(), "id"), "terror"):
		out.append({"k": "plunder"})
	var i := 2.0
	while out.size() < 3 and not pool.is_empty():
		var o := {"k": pool.pop_at(int(J.n(ordHash(i)) * pool.size()))}
		i += 1.0
		if o.k == "clean":
			o["g"] = maxf(0.0, g - 1.0)
		out.append(o)
	return out


static func orders() -> Variant:
	if not J.t(ordersOn()):
		return null
	var S_: Dictionary = L_GameData.S
	if not S_.get("orders") is Dictionary or not J.eq(S_.orders.day, S_.day):
		S_["orders"] = {"day": S_.day, "list": makeOrders(), "pick": -1.0, "n": 0.0, "done": false}
	return S_.orders


## The errand in hand; null once it is done.
static func orderNow() -> Variant:
	var O = orders()
	return O.list[int(O.pick)] if O != null and O.pick >= 0.0 and not O.done else null


static func pickOrder(i = null) -> bool:
	var O = orders()
	if O == null or O.pick >= 0.0 or L_GameData.S.mode != "town" or i == null or i < 0.0 or i >= O.list.size():
		return false
	O["pick"] = J.n(i)
	L_GamePlayer.tally("ordersPicked")
	if O.list[int(i)].k == "plunder":
		orderDone()
	return true


static func orderDone() -> void:
	var S_: Dictionary = L_GameData.S
	var O: Dictionary = S_.orders
	var k: String = O.list[int(O.pick)].k
	O["done"] = true
	if not S_.get("ti") is Dictionary:
		S_["ti"] = {}
	S_.ti["claims"] = J.n(J.bor(S_.ti.get("claims"), 0.0)) + 1.0
	L_GamePlayer.tally("orders")
	L_GamePlayer.tally("ord_" + k)
	var xp = J.m_round(J.n(L_GameData.need__f(S_.player.lvl)) * J.n(L_GameData.QUEST_XP))
	L_GamePlayer.addXp(xp)
	var m := ""
	match k:
		"hunt":
			S_.player["pts"] = J.n(S_.player.pts) + J.n(L_GameData.QUEST_PTS)
			m = "+" + J.s(L_GameData.QUEST_PTS) + " stat point and +" + J.s(xp) + " XP"
		"harvest":
			S_["dust"] = J.n(J.bor(S_.get("dust"), 0.0)) + harvest_dust()
			m = "+" + J.s(harvest_dust()) + " bone dust"
		"clean":
			S_["cleanDay"] = J.n(S_.day) + 1.0
			m = "+" + J.s(CLEAN_RAISE) + "% raise chance tomorrow"
		"hold":
			S_["gold"] = J.n(S_.gold) + hold_gold()
			m = "+" + J.s(hold_gold()) + " gold"
		"plunder":
			var g = plunderGold()
			S_["gold"] = J.n(S_.gold) + J.n(g)
			dread(DREAD_PLUNDER)
			m = "+" + J.s(g) + " gold, and the town hates you more"
	L_GamePlayer.notify("Errand done (" + J.s(ORDERS[k].name) + "): " + m + ("" if k == "hunt" else ", +" + J.s(xp) + " XP") + ".", "ok")
	J.fcall(L_Scenes.sfx, ["coin"])


## What happened, for the errand in hand: clear (which gate), raise, home (which gate, from a night nobody was lost on), hold.
static func orderEv(ev: String, di = 0.0) -> void:
	var o = orderNow()
	if o == null:
		return
	var O: Dictionary = L_GameData.S.orders
	match [ev, o.k]:
		["clear", "hunt"], ["home", "clean"]:
			if J.n(di) >= J.n(o.g):
				orderDone()
		["hold", "hold"]:
			orderDone()
		["raise", "harvest"]:
			O["n"] = J.n(O.n) + 1.0
			if O.n >= ORDERS.harvest.n:
				orderDone()


static func dayWork():
	var xp = J.m_round((J.n(J.fcall(L_GameData.need, [J.g(L_GameData.S.get("player"), "lvl")])) * J.n(L_GameData.QUEST_XP)))
	L_GamePlayer.addXp(xp)
	L_GamePlayer.tally("dayWork")
	L_GamePlayer.notify((("A day's work done without an order: +" + J.s(xp)) + " XP."), "")

static func cleanRaise():
	return (CLEAN_RAISE if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq(L_GameData.S.get("cleanDay"), L_GameData.S.get("day"))) else 0.0)

static func dreadFix(g = null):
	if g is Dictionary: g["dread"] = (L_GameData.clamp_(J.n((g.get("dread") if g is Dictionary else J.g(g, "dread"))), 0.0, 100.0) if J.is_finite_((g.get("dread") if g is Dictionary else J.g(g, "dread"))) else DREAD_START)
	else: J.sk(g, "dread", (L_GameData.clamp_(J.n((g.get("dread") if g is Dictionary else J.g(g, "dread"))), 0.0, 100.0) if J.is_finite_((g.get("dread") if g is Dictionary else J.g(g, "dread"))) else DREAD_START))
	var u = {}
	if (J.t((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))) and J.eq(J.typeof_((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))), "object")):
		for k in J.keys((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid"))):
			if (J.t(J.gi(L_GamePhasesTown.BUILD, k)) and J.t(J.gi((g.get("unpaid") if g is Dictionary else J.g(g, "unpaid")), k))):
				J.si(u, k, 1.0)
	if g is Dictionary: g["unpaid"] = u
	else: J.sk(g, "unpaid", u)
	var O = g.get("orders")
	g["orders"] = null
	if O is Dictionary and J.is_finite_(O.get("day")) and O.get("list") is Array:
		var list: Array = O.list.filter(func(o): return o is Dictionary and ORDERS.has(o.get("k")) \
			and (not o.k in ["hunt", "clean"] or (J.is_finite_(o.get("g")) and o.g >= 0.0 and o.g < L_GameData.GATE_N))).slice(0, 3)
		var pick = O.get("pick")
		g["orders"] = {"day": J.m_floor(O.day), "list": list, "pick": J.m_floor(pick) if J.is_finite_(pick) and pick >= 0.0 and pick < list.size() else -1.0,
			"n": maxf(0.0, J.m_floor(O.n)) if J.is_finite_(O.get("n")) else 0.0, "done": J.t(O.get("done"))}
		if g.orders.pick < 0.0:
			g.orders["done"] = false
	for k_1 in J.iter(["titheDay", "cleanDay"]):
		if ((J.gi(g, k_1) != null) and not J.is_finite_(J.gi(g, k_1))):
			J.del(g, k_1)

static func ordersHTML():
	var O = orders()
	var town = J.eq(L_GameData.S.get("mode"), "town")
	var o = (J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), (O.get("pick") if O is Dictionary else J.g(O, "pick"))) if J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0) else null)
	var _f1 = func(x = null):
		return (((((" (" + J.s(J.m_min_v([(O.get("n") if O is Dictionary else J.g(O, "n")), J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n")]))) + "/") + J.s(J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n"))) + ")") if J.t(J.g(J.gi(ORDERS, (x.get("k") if x is Dictionary else J.g(x, "k"))), "n")) else "")
	var prog = _f1
	var _f2 = func(x_1 = null, i = null):
		return (((((((((((((("<div class=\"q-row" + (" on" if J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) else "")) + "\"><span class=\"box") + (" on" if (J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) and J.t((O.get("done") if O is Dictionary else J.g(O, "done")))) else "")) + "\"></span><span><b>") + J.s(J.g(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "name"))) + "</b>: ") + J.s(J.mcall(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "t", [x_1]))) + J.s((J.fcall(prog, [x_1]) if J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) else ""))) + "<br><small class=\"u-sub\">Pays ") + J.s(J.mcall(J.gi(ORDERS, (x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k"))), "pay", [x_1]))) + "</small></span>") + ((("<button class=\"btn small\" data-a=\"ord\" data-k=\"" + J.s(i)) + "\">Take</button>") if (J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0) and (town is Array or town is Dictionary or (town and town == town))) else "")) + ((("<button class=\"btn small primary\" data-a=\"standwatch\"" + (" disabled" if J.lt(L_GameData.S.get("watches"), 1.0) else "")) + ">Stand watch</button>") if (((J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i) and not J.t((O.get("done") if O is Dictionary else J.g(O, "done")))) and J.eq((x_1.get("k") if x_1 is Dictionary else J.g(x_1, "k")), "watch")) and (town is Array or town is Dictionary or (town and town == town))) else "")) + "</div>")
	return (((((((((((("<section class=\"win" + J.s(L_Scenes.foldCls("quest"))) + "\" aria-labelledby=\"h-quest\"><h2 class=\"win-h\" id=\"h-quest\">Errands &middot; Day ") + J.s(L_GameData.S.get("day"))) + "<span class=\"fold-sum\">") + ("fulfilled" if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else ("in hand" if (o is Array or o is Dictionary or (o and o == o)) else "pick one"))) + "</span>") + J.s(L_Scenes.foldBtn("quest"))) + "</h2>") + J.mc_join(J.mc_map((O.get("list") if O is Dictionary else J.g(O, "list")), _f2), "")) + ("<p class=\"q-note ok\">Today's errand is done.</p>" if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else ("" if (o is Array or o is Dictionary or (o and o == o)) else (("<p class=\"q-note\">" + ("Take one order for today. Only a Hunt pays a stat point." if (town is Array or town is Dictionary or (town and town == town)) else "Orders are taken in town.")) + "</p>")))) + J.s(L_UiPanels.brief("orders", (("Three orders are posted at dawn; you take one and it pays once when done, always with " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP))) + "% of a level. They lapse at dawn."), "q-note"))) + "</section>")

static func dreadRules():
	return (("Raising in the gates, raids on the two nearest gates and new building levels frighten the town; sieges won and tithes calm it. Each dawn it drifts a point toward " + J.s(DREAD_REST)) + ".")

static func upkeepLine(k = null):
	var lv = L_GamePhasesTown.blRaw(k)
	var now = upkeepOf(k)
	var nx = (upkeepOf(k, J.add(lv, 1.0)) if J.lt(lv, L_GamePhasesTown.BUILD_MAX) else 0.0)
	return (((((("<div class=\"u-sub\">Upkeep: " + J.s(now)) + " gold a day") + (" <span class=\"u-tag bad\">Unpaid: a level is off</span>" if (J.t(L_GameData.S.get("unpaid")) and J.t(J.gi(L_GameData.S.get("unpaid"), k))) else "")) + ".</div>") if (now is Array or now is Dictionary or (now and now == now)) else "") + ((((("<div class=\"u-sub\">Level " + J.s(J.add(lv, 1.0))) + " adds ") + J.s((J.n(nx) - J.n(now)))) + " gold a day in upkeep.</div>") if J.gt(nx, now) else ""))
