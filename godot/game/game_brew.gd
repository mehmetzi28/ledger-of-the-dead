# Translated from src/game-brew.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameBrew
extends RefCounted

static var BELT_CAP = null
static var BREW_STASH = null
static var BREW_GOLD = null
static var OIL_WEAK = null
static var INC_LOW = null
static var INC_GRAVE = null
static var DRAFT_HP = null
static var DOOR_SIGHT = null
static var QUIET_DAYS = null
static var IRON_DR = null
static var IRON_TURNS = null
static var BLOOD_HEAL = null
static var BANNER_ODDS = null
static var BANNER_GOLD = null
static var BREWS = null
static var BREW_IDS = null
static var BREW_KINDS = null
static var PREP_KINDS = null
static var BREW_KIND_NAME = null
static var DRAUGHTS = null
static var DRINK_IDS = null
static var PREP_SKIP = null
static var COMM_N = null
static var COMM_TRO_K = null
static var COMM_HF_GOLD = null
static var COMM_MIN_GOLD = null
static var BM_DAY = null
static var BM_SOUL_GOLD = null
static var BM_SOUL_DUST = null
static var BM_DUST = null
static var BM_DUST_TRO = null
static var BM_TW = null
static var BM_TRADES = null

static func _top():
	BELT_CAP = 5.0
	BREW_STASH = 5.0
	BREW_GOLD = 60.0
	OIL_WEAK = 0.1
	INC_LOW = 5.0
	INC_GRAVE = 10.0
	DRAFT_HP = 0.3
	DOOR_SIGHT = 1.0
	QUIET_DAYS = 3.0
	IRON_DR = 0.25
	IRON_TURNS = 2.0
	BLOOD_HEAL = 0.15
	BANNER_ODDS = 0.1
	BANNER_GOLD = 1.5
	BREWS = J.data("game_brew", "BREWS")
	BREW_IDS = J.call_static("Object", "keys", [BREWS])
	BREW_KINDS = ["oil", "inc", "charm", "banner", "draught"]
	PREP_KINDS = ["oil", "inc", "charm", "banner"]
	BREW_KIND_NAME = {"oil": "Weapon oils", "inc": "Incense", "charm": "Bone charms", "banner": "War banners", "draught": "Draughts"}
	DRAUGHTS = {"iron": {"name": "Iron Draught", "key": "E", "desc": J.g((BREWS.get("dr_iron") if BREWS is Dictionary else J.g(BREWS, "dr_iron")), "desc")}, "blood": {"name": "Bloodwine", "key": "T", "desc": J.g((BREWS.get("dr_blood") if BREWS is Dictionary else J.g(BREWS, "dr_blood")), "desc")}}
	DRINK_IDS = ["hp", "mp", "iron", "blood"]
	PREP_SKIP = false
	COMM_N = 3.0
	COMM_TRO_K = 3.0
	COMM_HF_GOLD = 3000.0
	COMM_MIN_GOLD = 2500.0
	BM_DAY = 7.0
	BM_SOUL_GOLD = 1500.0
	BM_SOUL_DUST = 5.0
	BM_DUST = 50.0
	BM_DUST_TRO = 30.0
	BM_TW = 8.0
	var _f1 = func():
		return (bmHeartGate() != null)
	var _f2 = func():
		var _f3 = func(a = null, k = null):
			return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
		return J.ge(J.mc_reduce(bmDustTro(), _f3, 0.0), BM_DUST_TRO)
	var _f4 = func():
		var _t5 = J.ge(L_GameForge.towerTrophies(), BM_TW)
		return ((not not J.t(bmWarden())) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _f6 = func():
		var _t7 = (not not J.t(bmMaster()))
		return (J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	var _f8 = func():
		var _t9 = (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), BM_SOUL_DUST) if J.t(J.ge(J.g(L_GameData.S, "gold"), BM_SOUL_GOLD)) else J.ge(J.g(L_GameData.S, "gold"), BM_SOUL_GOLD))
		return ((not (J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) and J.t(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul")))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
	BM_TRADES = {"heart": {"name": "A heart of a gate you cleared", "take": "3 spare hearts of lower gates", "can": _f1}, "dust": {"name": (J.s(BM_DUST) + " bone dust"), "take": (J.s(BM_DUST_TRO) + " trophies of gate C or deeper"), "can": _f2}, "warden": {"name": "A warden's heart", "take": (J.s(BM_TW) + " Tower trophies"), "can": _f4}, "piece": {"name": "A set piece of your best gate", "take": "1 secret-master heart", "can": _f6}, "soul": {"name": "A Soul for your next run", "take": (((J.s(BM_SOUL_GOLD) + " gold and ") + J.s(BM_SOUL_DUST)) + " dust"), "can": _f8}}

static func beltMax():
	return J.m_min_v([BELT_CAP, J.add(J.add(J.add(L_GameSkillsMarket.BELT_MAX, (1.0 if J.ge(L_GamePhasesTown.bl("forge"), 2.0) else 0.0)), (1.0 if J.ge(L_GamePhasesTown.bl("forge"), 3.0) else 0.0)), L_GameTown2.apoBelt())])

static func drinkDef(k = null):
	return (J.gi(L_GameSkillsMarket.POTIONS, k) if J.t(J.gi(L_GameSkillsMarket.POTIONS, k)) else J.gi(DRAUGHTS, k))

static func partGate(k = null):
	return (5.0 if J.mc_startsWith(k, "t:") else L_GameSkillsMarket.trophyGate(k))

static func partKeys(role = null, g = null):
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t3 = (J.gi(L_GameSkillsMarket.TROPHY, k) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t4 = (J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "role"), role) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		var _t5 = (J.ge(partGate(k), g) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		return (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _f6 = func(a = null, b = null):
		return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "value")))
	return J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f6)

static func partCount(role = null, g = null):
	var _f1 = func(a = null, k = null):
		return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
	return J.mc_reduce(partKeys(role, g), _f1, 0.0)

static func spareHearts():
	var _f1 = func(k = null):
		var _t2 = J.mc_startsWith(k, "b:")
		return (J.gi(L_GameSkillsMarket.TROPHY, k) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(k_1 = null):
		return [k_1, (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)) - J.n(L_GamePhasesTown.heartsKept(k_1)))]
	var _f4 = func(_p0 = null):
		var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return J.gt(n, 0.0)
	var _f5 = func(a = null, b = null):
		return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, (a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0))), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, (b[0] if b is Array and b.size() > 0 else J.gi(b, 0.0))), "value")))
	return J.mc_sort(J.mc_filter(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f3), _f4), _f5)

static func brewGold(id = null):
	var B = J.gi(BREWS, id)
	if (J.t(L_GameTown2.freeBrew()) or (J.eq((B.get("kind") if B is Dictionary else J.g(B, "kind")), "banner") and J.t(L_GameTown2.bannerFree()))):
		return 0.0
		pass
	return J.m_round((((J.n(BREW_GOLD) * 10.0) if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))) else (J.n(BREW_GOLD) * J.n(J.add(((B.get("g") if B is Dictionary else J.g(B, "g")) if J.t((B.get("g") if B is Dictionary else J.g(B, "g"))) else 0.0), 1.0)))) * J.n(L_GameTown2.apoBrewK())))

static func stashN(id = null):
	var _t1 = (J.gi((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else (L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func brewOpen():
	var _f1 = func(b = null):
		return J.ge(J.bor(b, 0.0), L_GameData.PACE_BREW_TRO)
	var _t3 = (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _f4 = func(b_1 = null):
			return J.ge(J.bor(b_1, 0.0), L_GameData.PACE_BREW_TRO)
		var _t5 = ((not (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON))) or J.gt(L_GamePlayer.T_("brewed"), 0.0))
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else J.mc_some(J.call_static("Object", "values", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f4))
	return _t3

static func brewCan(id = null):
	var B = J.gi(BREWS, id)
	if (((not (B is Array or B is Dictionary or (B and B == B)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(brewOpen())) or J.lt(J.g(L_GameData.S, "gold"), brewGold(id))):
		return false
		pass
	if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))):
		if J.ge((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt"))) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt")))) else 0.0), beltMax()):
			return false
			pass
		pass
	else:
		if J.ge(stashN(id), BREW_STASH):
			return false
			pass
	if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))):
		var _f1 = func(a = null, _p1 = null):
			var n = (_p1[1] if _p1 is Array and _p1.size() > 1 else J.gi(_p1, 1.0))
			return J.add(a, n)
		return J.ge(J.mc_reduce(spareHearts(), _f1, 0.0), (B.get("hearts") if B is Dictionary else J.g(B, "hearts")))
		pass
	var P_ = L_GamePantheon.granary(B)
	var _f2 = func(r = null):
		return J.ge(partCount(r, (B.get("g") if B is Dictionary else J.g(B, "g"))), J.gi(P_, r))
	return J.mc_every(J.call_static("Object", "keys", [P_]), _f2)

static func brewIt(id = null):
	if not J.t(brewCan(id)):
		return false
		pass
	var B = J.gi(BREWS, id)
	var free = L_GameTown2.freeBrew()
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(brewGold(id)))
	J.sk_acc(_o1, "gold", _t2)
	if (free is Array or free is Dictionary or (free and free == free)):
		if (J.t(L_GameTown2.hasSpec("apoth", 5.0, "a")) and (not J.eq((L_GameData.S.get("freeBrew") if L_GameData.S is Dictionary else J.g(L_GameData.S, "freeBrew")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
			if L_GameData.S is Dictionary: L_GameData.S["freeBrew"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(L_GameData.S, "freeBrew", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		else:
			L_GameCollection.collBrewUse()
			pass
		pass
	var PT = (null if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))) else L_GamePantheon.granary(B))
	var _f3 = func(a = null, n = null):
		return J.add(a, n)
	L_GamePantheon.faithUsed(((B.get("hearts") if B is Dictionary else J.g(B, "hearts")) if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))) else J.mc_reduce(J.call_static("Object", "values", [PT]), _f3, 0.0)))
	if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))):
		var need_ = (B.get("hearts") if B is Dictionary else J.g(B, "hearts"))
		for _it4 in J.iter(spareHearts()):
			var k = (_it4[0] if _it4 is Array and _it4.size() > 0 else J.gi(_it4, 0.0))
			var n_1 = (_it4[1] if _it4 is Array and _it4.size() > 1 else J.gi(_it4, 1.0))
			var t = J.m_min_v([n_1, need_])
			var _o5 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k6 = k
			var _t7 = (J.n(J.gi(_o5, _k6)) - J.n(t))
			J.si(_o5, _k6, _t7)
			need_ = (J.n(need_) - J.n(t))
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
				pass
			if not (need_ is Array or need_ is Dictionary or (need_ and need_ == need_)):
				break
				pass
			pass
		pass
	else:
		for r in J.iter(J.call_static("Object", "keys", [PT])):
			var need__1 = J.gi(PT, r)
			for k_1 in J.iter(partKeys(r, (B.get("g") if B is Dictionary else J.g(B, "g")))):
				var t_1 = J.m_min_v([J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1), need__1])
				var _o8 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
				var _k9 = k_1
				var _t10 = (J.n(J.gi(_o8, _k9)) - J.n(t_1))
				J.si(_o8, _k9, _t10)
				need__1 = (J.n(need__1) - J.n(t_1))
				if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)):
					J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)
					pass
				if not (need__1 is Array or need__1 is Dictionary or (need__1 and need__1 == need__1)):
					break
					pass
				pass
			pass
		pass
	var n_2 = (2.0 if J.t(L_GameTown2.brewTwice()) else 1.0)
	if (J.t(L_GameWx.wxK("brew", "dose")) and (not J.eq((L_GameData.S.get("wxb") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wxb")), weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))):
		if L_GameData.S is Dictionary: L_GameData.S["wxb"] = weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		else: J.sk(L_GameData.S, "wxb", weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
		n_2 = J.n(n_2) + 1.0
		L_GamePlayer.tally("wxBrew")
		pass
	if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))):
		J.si((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt")), J.m_min_v([beltMax(), J.add((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt"))) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt")))) else 0.0), n_2)]))
		pass
	else:
		if L_GameData.S is Dictionary: L_GameData.S["stash"] = ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {})
		else: J.sk(L_GameData.S, "stash", ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {}))
		J.si((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id, J.m_min_v([BREW_STASH, J.add(stashN(id), n_2)]))
		pass
	L_GamePlayer.tally("brewed")
	L_GamePlayer.tally("brewG", brewGold(id))
	J.fcall(L_Scenes.sfx, ["heal"])
	return true

static func prepSet(kind = null, id = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.mc_includes(PREP_KINDS, kind)):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["prep"] = ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {})
	else: J.sk(L_GameData.S, "prep", ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {}))
	if ((id == null) or J.eq(J.gi((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), kind), id)):
		J.del((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), kind)
		return true
		pass
	var B = J.gi(BREWS, id)
	if ((not (B is Array or B is Dictionary or (B and B == B)) or (not J.eq((B.get("kind") if B is Dictionary else J.g(B, "kind")), kind))) or J.t((B.get("use") if B is Dictionary else J.g(B, "use")))):
		return false
		pass
	J.si((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), kind, id)
	prepOrder()
	return true

static func prepOrder():
	var p = {}
	for k in J.iter(PREP_KINDS):
		if J.t(J.gi((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), k)):
			J.si(p, k, J.gi((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), k))
			pass
		pass
	if J.t(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul")):
		if p is Dictionary: p["soul"] = 1.0
		else: J.sk(p, "soul", 1.0)
		pass
	if L_GameData.S is Dictionary: L_GameData.S["prep"] = p
	else: J.sk(L_GameData.S, "prep", p)

static func prepTake(r = null):
	if (PREP_SKIP is Array or PREP_SKIP is Dictionary or (PREP_SKIP and PREP_SKIP == PREP_SKIP)):
		return null
		pass
	var p = ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {})
	for kind in J.iter(["oil", "inc", "charm"]):
		var id = J.gi(p, kind)
		if (not (id is Array or id is Dictionary or (id and id == id)) or not J.t(stashN(id))):
			continue
			pass
		var _o1 = (L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))
		var _k2 = id
		var _t3 = J.n(J.gi(_o1, _k2))
		J.si(_o1, _k2, _t3 + -1.0)
		if not J.t(J.gi((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)):
			J.del((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)
			pass
		J.si(r, kind, id)
		L_GamePlayer.tally("prepUsed")
		pass
	if J.t((r.get("oil") if r is Dictionary else J.g(r, "oil"))):
		J.fcall(L_GameRuns.log_, [(("Your army's blades are oiled: " + J.s(J.g(J.gi(BREWS, (r.get("oil") if r is Dictionary else J.g(r, "oil"))), "name"))) + "."), "ok"])
		pass
	if J.t((r.get("inc") if r is Dictionary else J.g(r, "inc"))):
		J.fcall(L_GameRuns.log_, [(J.s(J.g(J.gi(BREWS, (r.get("inc") if r is Dictionary else J.g(r, "inc"))), "name")) + " burns at the gate."), "ok"])
		pass
	if J.t((r.get("charm") if r is Dictionary else J.g(r, "charm"))):
		J.fcall(L_GameRuns.log_, [(("You carry a bone charm: " + J.s(J.g(J.gi(BREWS, (r.get("charm") if r is Dictionary else J.g(r, "charm"))), "name"))) + "."), "ok"])
		pass

static func useCharm(id = null):
	var B = J.gi(BREWS, id)
	if (((not (B is Array or B is Dictionary or (B and B == B)) or not J.t((B.get("use") if B is Dictionary else J.g(B, "use")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(stashN(id))):
		return false
		pass
	if (id is String and id == "ch_quiet"):
		if not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
			return false
			pass
		var g = L_GamePhasesTown.sg()
		if not J.t((g.get("next") if g is Dictionary else J.g(g, "next"))):
			return false
			pass
		var _o1 = g
		var _t2 = J.add((_o1.get("next") if _o1 is Dictionary else J.g(_o1, "next")), QUIET_DAYS)
		if _o1 is Dictionary: _o1["next"] = _t2
		else: J.sk(_o1, "next", _t2)
		if (J.t((g.get("warned") if g is Dictionary else J.g(g, "warned"))) and J.ge((g.get("warned") if g is Dictionary else J.g(g, "warned")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
			if g is Dictionary: g["warned"] = 0.0
			else: J.sk(g, "warned", 0.0)
			pass
		pass
	var _o3 = (L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))
	var _k4 = id
	var _t5 = J.n(J.gi(_o3, _k4))
	J.si(_o3, _k4, _t5 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)):
		J.del((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)
		pass
	L_GamePlayer.tally("charmsBurned")
	J.fcall(L_Scenes.sfx, ["skill"])
	return true

static func runBrew(k = null, id = null):
	return (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.gi((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), k), id)))

static func oilType():
	return (J.g(J.gi(BREWS, J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "oil")), "ty") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "oil"))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) else null)

static func oilK(e = null, ty = null):
	var o = oilType()
	return (J.add(1.0, OIL_WEAK) if (((((o is Array or o is Dictionary or (o and o == o)) and J.eq(ty, o)) and (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) and ((L_GameRuns.HITTER.get("uid") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "uid")) != null)) and J.lt(L_GameData.foeRes(e, ty), 0.0)) else 1.0)

static func incRaise():
	return (J.n((INC_LOW if J.t(runBrew("inc", "inc_low")) else (INC_GRAVE if J.t(runBrew("inc", "inc_grave")) else 0.0))) * J.n(L_GameTown2.censerK()))

static func brewRoom(r = null):
	if ((J.eq((r.get("inc") if r is Dictionary else J.g(r, "inc")), "inc_abbot") and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0))) and not J.t((r.get("abbotU") if r is Dictionary else J.g(r, "abbotU")))):
		if r is Dictionary: r["abbotU"] = 1.0
		else: J.sk(r, "abbotU", 1.0)
		if J.t(L_GamePhasesTown.gainSoul()):
			J.fcall(L_GameRuns.log_, ["Abbot's Incense: you enter the boss room with a Soul.", "ok"])
			pass
		pass

static func brewFall():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (((r is Array or r is Dictionary or (r and r == r)) and J.eq((r.get("charm") if r is Dictionary else J.g(r, "charm")), "ch_draft")) and not J.t((r.get("draftU") if r is Dictionary else J.g(r, "draftU")))):
		if r is Dictionary: r["draftU"] = 1.0
		else: J.sk(r, "draftU", 1.0)
		if P_ is Dictionary: P_["hp"] = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(DRAFT_HP)))])
		else: J.sk(P_, "hp", J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(DRAFT_HP)))]))
		J.fcall(L_GameRuns.log_, [(("Second Draft: the page rewrites itself. You rise at " + J.s((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")))) + " HP."), "ok"])
		L_GamePlayer.tally("drafted")
		return true
		pass
	return false

static func brewDoors(r = null, out = null):
	if ((J.eq((r.get("charm") if r is Dictionary else J.g(r, "charm")), "ch_door") and J.eq((out[0] if out is Array and out.size() > 0 else J.gi(out, 0.0)), "fight")) and not J.mc_includes(out, "elite")):
		J.mc_push(out, "elite")
		pass
	return out

static func brewSight(di = null, v = null):
	return (J.m_min_v([2.0, J.add(v, DOOR_SIGHT)]) if ((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "charm"), "ch_lantern")) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), di)) else v)

static func xOrder(role = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	return (not not (((((r is Array or r is Dictionary or (r and r == r)) and J.eq((r.get("charm") if r is Dictionary else J.g(r, "charm")), "ch_order")) and not J.t((r.get("xordU") if r is Dictionary else J.g(r, "xordU")))) and J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd")))) and J.t(J.gi((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), role))))

static func brewDr(a = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	return ((1.0 - (J.n(IRON_DR) * J.n((L_GameProgression.PACT_DRY if J.t((r.get("ironH") if r is Dictionary else J.g(r, "ironH"))) else 1.0)))) if (((r is Array or r is Dictionary or (r and r == r)) and J.ge((r.get("iron") if r is Dictionary else J.g(r, "iron")), (r.get("turn") if r is Dictionary else J.g(r, "turn")))) and (J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") or ((a.get("uid") if a is Dictionary else J.g(a, "uid")) != null))) else 1.0)

static func drinkDraught(k = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.gt(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k), 0.0)):
		return false
		pass
	if (k is String and k == "iron"):
		var _o1 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
		var _t2 = J.n((_o1.get("iron") if _o1 is Dictionary else J.g(_o1, "iron")))
		if _o1 is Dictionary: _o1["iron"] = _t2 + -1.0
		else: J.sk(_o1, "iron", _t2 + -1.0)
		if r is Dictionary: r["iron"] = (J.n(J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), IRON_TURNS)) - 1.0)
		else: J.sk(r, "iron", (J.n(J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), IRON_TURNS)) - 1.0))
		if r is Dictionary: r["ironH"] = (1.0 if J.t(L_GameProgression.pactOn("dry")) else 0.0)
		else: J.sk(r, "ironH", (1.0 if J.t(L_GameProgression.pactOn("dry")) else 0.0))
		J.fcall(L_GameRuns.log_, [(("You drink an Iron Draught: your side takes 25% less damage for " + J.s(IRON_TURNS)) + " turns."), "ok"])
		pass
	else:
		if (k is String and k == "blood"):
			var _f3 = func(u = null):
				return J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)
			var all = J.mc_filter(L_GameRuns.allies(), _f3)
			var _f4 = func(u_1 = null):
				return J.ge((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), (L_GamePlayer.pMax() if J.eq((u_1.get("id") if u_1 is Dictionary else J.g(u_1, "id")), "p") else (u_1.get("maxHp") if u_1 is Dictionary else J.g(u_1, "maxHp"))))
			if J.mc_every(all, _f4):
				return false
				pass
			var _o5 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
			var _t6 = J.n((_o5.get("blood") if _o5 is Dictionary else J.g(_o5, "blood")))
			if _o5 is Dictionary: _o5["blood"] = _t6 + -1.0
			else: J.sk(_o5, "blood", _t6 + -1.0)
			var h = [null]
			h[0] = 0.0
			var _f7 = func(u_2 = null):
				var _t8 = L_GameRuns.healAlly(u_2, J.m_round(((J.n((L_GamePlayer.pMax() if J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p") else (u_2.get("maxHp") if u_2 is Dictionary else J.g(u_2, "maxHp")))) * J.n(BLOOD_HEAL)) * J.n((L_GameProgression.PACT_DRY if J.t(L_GameProgression.pactOn("dry")) else 1.0)))))
				h[0] = J.add(h[0], (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else 0.0))
			J.mc_forEach(all, _f7)
			J.fcall(L_GameRuns.log_, [(("You drink Bloodwine: your side mends " + J.s(h[0])) + " HP."), "ok"])
			pass
		else:
			return false
			pass
	L_GamePlayer.tally("drank")
	return true

static func bannerOn(id = null):
	return (not not ((J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) and J.eq(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "banner"), id)) and J.gt(stashN(id), 0.0)))

static func bannerTake(o = null):
	var id = (J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "banner") if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else (L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")))
	if (not (id is Array or id is Dictionary or (id and id == id)) or not J.t(stashN(id))):
		return null
		pass
	var _o1 = (L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))
	var _k2 = id
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)):
		J.del((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), id)
		pass
	if o is Dictionary: o["bn"] = id
	else: J.sk(o, "bn", id)
	L_GamePlayer.tally("bannersRaised")

static func bannerSquad():
	return (1.0 if J.t(bannerOn("bn_host")) else 0.0)

static func bannerOdds(o = null, p = null):
	return (J.m_min_v([L_GameSkillsMarket.RAID_MAX, J.add(p, BANNER_ODDS)]) if ((o is Array or o is Dictionary or (o and o == o)) and J.eq((o.get("bn") if o is Dictionary else J.g(o, "bn")), "bn_courage")) else p)

static func bannerGold(x = null):
	return (BANNER_GOLD if ((x is Array or x is Dictionary or (x and x == x)) and J.eq((x.get("bn") if x is Dictionary else J.g(x, "bn")), "bn_spoils")) else 1.0)

static func weekOf(d = null):
	return J.m_floor(J.div((J.n(d) - 1.0), 7.0))

static func makeComm():
	var list = []
	var top = L_GamePhasesTown.topGate()
	var roles = ["vanguard", "striker", "mender", "reaper"]
	var used = J.new_obj("Set", [])
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, COMM_N)):
			break
		var r = J.m_random()
		if ((J.lt(r, 0.2) and J.gt(L_GamePlayer.T_("heartforged"), 0.0)) and not J.mc_has(used, "hf")):
			J.mc_add(used, "hf")
			J.mc_push(list, {"k": "hf", "slot": L_GameData.pick(L_GameData.GEAR_SLOTS)})
			continue
			pass
		if ((J.lt(r, 0.4) and (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) >= 3.0)) and not J.mc_has(used, "min")):
			J.mc_add(used, "min")
			var _f2 = func(x = null):
				var _f3 = func(m = null):
					return J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper")
				return ((not (x is String and x == "reaper")) if J.t((not (x is String and x == "reaper"))) else J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3))
			J.mc_push(list, {"k": "min", "role": L_GameData.pick(J.mc_filter(roles, _f2)), "st": (1.0 + (1.0 if (J.m_random() < 0.3) else 0.0))})
			continue
			pass
		var g = J.m_floor((J.m_random() * J.n(J.add(top, 1.0))))
		var _f4 = func(ro = null):
			var _f5 = func(m_1 = null):
				return J.eq((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), ro)
			return J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"), _f5)
		var _t6 = J.mc_filter(roles, _f4)
		var role = L_GameData.pick((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else roles))
		var n = (4.0 + J.m_floor((J.m_random() * 5.0)))
		J.mc_push(list, {"k": "tro", "role": role, "g": g, "n": n})
		pass
	if L_GameData.S is Dictionary: L_GameData.S["comm"] = {"week": weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "list": list}
	else: J.sk(L_GameData.S, "comm", {"week": weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "list": list})

static func commissions():
	if ((not J.t((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm"))) or not J.call_static("Array", "isArray", [J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list")])) or (not J.eq(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))):
		makeComm()
		pass
	return J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list")

static func trosOf(role = null, g = null):
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t3 = (J.gi(L_GameSkillsMarket.TROPHY, k) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t4 = (J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "role"), role) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		var _t5 = (J.eq(L_GameSkillsMarket.trophyGate(k), g) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		return (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _f6 = func(a = null, b = null):
		return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "value")))
	return J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f6)

static func commPay(c = null):
	var o = commPay0(c)
	if o is Dictionary: o["g"] = J.m_round((J.n((o.get("g") if o is Dictionary else J.g(o, "g"))) * J.n(L_GamePantheon.godCommK())))
	else: J.sk(o, "g", J.m_round((J.n((o.get("g") if o is Dictionary else J.g(o, "g"))) * J.n(L_GamePantheon.godCommK()))))
	return o

static func commPay0(c = null):
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"):
		return {"g": (J.m_round(((J.n(J.gi(L_GameSkillsMarket.TROPHY_VAL, (c.get("g") if c is Dictionary else J.g(c, "g")))) * J.n((c.get("n") if c is Dictionary else J.g(c, "n")))) * J.n(COMM_TRO_K))) + (50.0 * J.n(J.add((c.get("g") if c is Dictionary else J.g(c, "g")), 1.0)))), "d": (5.0 * J.n(J.add((c.get("g") if c is Dictionary else J.g(c, "g")), 1.0)))}
		pass
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf"):
		return {"g": J.add(COMM_HF_GOLD, (1000.0 * J.n(L_GamePhasesTown.topGate()))), "d": 30.0}
		pass
	return {"g": ((J.n(COMM_MIN_GOLD) * J.n((c.get("st") if c is Dictionary else J.g(c, "st")))) + (100.0 * J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")))), "d": 20.0}

static func commItem(c = null):
	var _f1 = func(it = null):
		return (J.eq(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot"), (c.get("slot") if c is Dictionary else J.g(c, "slot"))) if J.t(((not J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))) if J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))) else (it.get("hf") if it is Dictionary else J.g(it, "hf")))) else ((not J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))) if J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))) else (it.get("hf") if it is Dictionary else J.g(it, "hf"))))
	return (J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f1) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf") else null)

static func commMinion(c = null):
	var _f1 = func(m = null):
		var _t2 = (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), (c.get("st") if c is Dictionary else J.g(c, "st"))) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), (c.get("role") if c is Dictionary else J.g(c, "role")))) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), (c.get("role") if c is Dictionary else J.g(c, "role"))))
		var _t3 = ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t(((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t(((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	var _f4 = func(a = null, b = null):
		return (J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) - J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))))
	return (J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f4), 0.0) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "min") else null)

static func commCan(i = null):
	var c = J.gi(commissions(), i)
	if ((not (c is Array or c is Dictionary or (c and c == c)) or J.t((c.get("done") if c is Dictionary else J.g(c, "done")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"):
		var _f1 = func(a = null, k = null):
			return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
		return J.ge(J.mc_reduce(trosOf((c.get("role") if c is Dictionary else J.g(c, "role")), (c.get("g") if c is Dictionary else J.g(c, "g"))), _f1, 0.0), (c.get("n") if c is Dictionary else J.g(c, "n")))
		pass
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf"):
		return (not not J.t(commItem(c)))
		pass
	return (not not J.t(commMinion(c)))

static func commFill(i = null):
	if not J.t(commCan(i)):
		return false
		pass
	var c = J.gi(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list"), i)
	var p = commPay(c)
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"):
		L_GamePantheon.faithUsed((c.get("n") if c is Dictionary else J.g(c, "n")))
		var need_ = (c.get("n") if c is Dictionary else J.g(c, "n"))
		for k in J.iter(trosOf((c.get("role") if c is Dictionary else J.g(c, "role")), (c.get("g") if c is Dictionary else J.g(c, "g")))):
			var t = J.m_min_v([J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), need_])
			var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k2 = k
			var _t3 = (J.n(J.gi(_o1, _k2)) - J.n(t))
			J.si(_o1, _k2, _t3)
			need_ = (J.n(need_) - J.n(t))
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
				pass
			if not (need_ is Array or need_ is Dictionary or (need_ and need_ == need_)):
				break
				pass
			pass
		pass
	else:
		if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf"):
			var it = commItem(c)
			var _f4 = func(x = null):
				return (not J.eq(x, it))
			if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f4)
			else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f4))
			pass
		else:
			var m = commMinion(c)
			L_GameRuns.returnGear(m)
			var _f5 = func(x_1 = null):
				return (not J.eq(x_1, m))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5))
			L_GameFaithStory.bondsClean()
			L_GamePlayer.syncArmy()
			pass
	var _o6 = L_GameData.S
	var _t7 = J.add(J.g(_o6, "gold"), (p.get("g") if p is Dictionary else J.g(p, "g")))
	J.sk_acc(_o6, "gold", _t7)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (p.get("d") if p is Dictionary else J.g(p, "d")))
	else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (p.get("d") if p is Dictionary else J.g(p, "d"))))
	if c is Dictionary: c["done"] = 1.0
	else: J.sk(c, "done", 1.0)
	L_GameDread.dread((-J.n(L_GameDread.DREAD_COMM)))
	L_GameDread.orderEv("comm")
	L_GameBoard.bdBonusPay("market")
	L_GamePlayer.tally("commissions")
	L_GamePlayer.tally("commG", (p.get("g") if p is Dictionary else J.g(p, "g")))
	J.fcall(L_Scenes.sfx, ["coin"])
	return p

static func commTxt(c = null):
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"):
		return ((((J.s((c.get("n") if c is Dictionary else J.g(c, "n"))) + " ") + J.s((c.get("role") if c is Dictionary else J.g(c, "role")))) + " parts from the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (c.get("g") if c is Dictionary else J.g(c, "g"))), "name")))
		pass
	if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf"):
		return (("A heartforged " + J.mc_toLowerCase(J.gi(L_GameData.SLOTS, (c.get("slot") if c is Dictionary else J.g(c, "slot"))))) + " piece")
		pass
	return (((("A " + J.s((c.get("role") if c is Dictionary else J.g(c, "role")))) + " minion at ") + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, (c.get("st") if c is Dictionary else J.g(c, "st"))))) + " or beyond")

static func bmOpen():
	var _t1 = (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), BM_DAY) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), BM_DAY), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), BM_DAY), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func bmState():
	var w = weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if (not J.t((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm"))) or (not J.eq(J.g((L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm")), "week"), w))):
		if L_GameData.S is Dictionary: L_GameData.S["bm"] = {"week": w, "used": {}}
		else: J.sk(L_GameData.S, "bm", {"week": w, "used": {}})
		pass
	return (L_GameData.S.get("bm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bm"))

static func bmUsed(k = null):
	return (not not J.t(J.gi(J.g(bmState(), "used"), k)))

static func clearedGates():
	var out = []
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.GATE_N)):
			break
		if ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i))):
			J.mc_push(out, i)
			pass
		pass
	return out

static func bmHeartGate():
	var _f1 = func(g = null):
		var _f2 = func(k = null):
			var _f3 = func(D_ = null):
				return J.eq(("b:" + J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))), k)
			var i = J.mc_findIndex(L_GameData.DUNGEONS, _f3)
			return (J.lt(i, g) if J.t(J.ge(i, 0.0)) else J.ge(i, 0.0))
		var _f4 = func(a = null, k_1 = null):
			return J.add(a, J.m_max_v([0.0, (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)) - J.n(L_GamePhasesTown.heartsKept(k_1)))]))
		return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f2), _f4, 0.0)
	var lo = _f1
	var _f5 = func(g_1 = null):
		return (J.ge(J.fcall(lo, [g_1]), 3.0) if J.t(J.ge(g_1, 1.0)) else J.ge(g_1, 1.0))
	return J.mc_pop(J.mc_filter(clearedGates(), _f5))

static func bmDustTro():
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t3 = (J.ge(partGate(k), 2.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return ((not J.mc_startsWith(k, "t:")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f1)

static func bmWarden():
	var _t1 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
	var f = J.m_min_v([(float(L_GameData.TW_BOSS.size()) if L_GameData.TW_BOSS is Array else J.length_(L_GameData.TW_BOSS)), J.m_floor(J.div(J.n((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)), 10.0))])
	return (J.gi(L_GameData.TW_BOSS, (J.n(f) - 1.0)) if J.ge(f, 1.0) else null)

static func bmMaster():
	var _f1 = func(k = null):
		var _f2 = func(B = null):
			return J.eq(("b:" + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))), k)
		var _t3 = J.mc_some(L_GameData.SECRET, _f2)
		return (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), L_GamePhasesTown.heartsKept(k)) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return J.mc_find(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f1)

static func bmTrade(k = null, slot = null):
	var T_ = J.gi(BM_TRADES, k)
	if (((not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) or not J.t(bmOpen())) or J.t(bmUsed(k))) or not J.t(J.mcall(T_, "can", []))):
		return null
		pass
	var got = null
	var _f1 = func(keys = null, need_ = null):
		for x in J.iter(keys):
			var t = J.m_min_v([J.m_max_v([0.0, (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)) - J.n((L_GamePhasesTown.heartsKept(x) if J.mc_startsWith(x, "b:") else 0.0)))]), need_])
			var _o2 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k3 = x
			var _t4 = (J.n(J.gi(_o2, _k3)) - J.n(t))
			J.si(_o2, _k3, _t4)
			need_ = (J.n(need_) - J.n(t))
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), x)
				pass
			if not (need_ is Array or need_ is Dictionary or (need_ and need_ == need_)):
				break
				pass
			pass
	var take = _f1
	if (k is String and k == "heart"):
		var g = bmHeartGate()
		var _f5 = func(x_1 = null):
			var _f6 = func(D_ = null):
				return J.eq(("b:" + J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))), x_1)
			var i = J.mc_findIndex(L_GameData.DUNGEONS, _f6)
			return (J.lt(i, g) if J.t(J.ge(i, 0.0)) else J.ge(i, 0.0))
		var _f7 = func(a = null, b = null):
			return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "value")))
		J.fcall(take, [J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f5), _f7), 3.0])
		var key = ("b:" + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, g), "boss"), 0.0)))
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)) else 0.0), 1.0))
		got = J.g(J.gi(L_GameSkillsMarket.TROPHY, key), "name")
		pass
	else:
		if (k is String and k == "dust"):
			var _f8 = func(a_1 = null, b_1 = null):
				return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a_1), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b_1), "value")))
			J.fcall(take, [J.mc_sort(bmDustTro(), _f8), BM_DUST_TRO])
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), BM_DUST)
			else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), BM_DUST))
			got = (J.s(BM_DUST) + " bone dust")
			pass
		else:
			if (k is String and k == "warden"):
				var _f9 = func(x_2 = null):
					return J.mc_startsWith(x_2, "t:")
				var _f10 = func():
					return 1.0
				L_GameSkillsMarket.spendTrophies(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f9), BM_TW, _f10)
				var key_1 = ("b:" + J.s(bmWarden()))
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_1, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_1) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_1)) else 0.0), 1.0))
				got = J.g(J.gi(L_GameSkillsMarket.TROPHY, key_1), "name")
				pass
			else:
				if (k is String and k == "piece"):
					var key_2 = bmMaster()
					var _o11 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
					var _k12 = key_2
					var _t13 = J.n(J.gi(_o11, _k12))
					J.si(_o11, _k12, _t13 + -1.0)
					if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_2)):
						J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_2)
						pass
					var g_1 = J.m_min_v([5.0, J.m_max_v(J.concat_all([[0.0], J.to_array(clearedGates()), [L_GamePhasesTown.topGate()]]))])
					var sl = (slot if J.t(J.gi(L_GameData.SLOTS, slot)) else L_GameData.pick(L_GameData.GEAR_SLOTS))
					var _f14 = func(d = null):
						var _t15 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
						return (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), sl) if J.t((J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), g_1) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)) else (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), g_1) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15))
					var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f14)
					var it = L_GameRuns.addItem(J.g(L_GameData.pick(pool), "id"))
					got = (J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name") if (it is Array or it is Dictionary or (it and it == it)) else "nothing")
					pass
				else:
					var _o16 = L_GameData.S
					var _t17 = (J.n(J.g(_o16, "gold")) - J.n(BM_SOUL_GOLD))
					J.sk_acc(_o16, "gold", _t17)
					var _o18 = L_GameData.S
					var _t19 = (J.n((_o18.get("dust") if _o18 is Dictionary else J.g(_o18, "dust"))) - J.n(BM_SOUL_DUST))
					if _o18 is Dictionary: _o18["dust"] = _t19
					else: J.sk(_o18, "dust", _t19)
					if L_GameData.S is Dictionary: L_GameData.S["prep"] = ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {})
					else: J.sk(L_GameData.S, "prep", ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {}))
					J.sk((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul", 1.0)
					prepOrder()
					got = "a Soul, waiting for your next run"
					pass
	var _o20 = J.g(bmState(), "used")
	var _k21 = k
	var _t22 = 1.0
	J.si(_o20, _k21, _t22)
	L_GamePlayer.tally("bmTrades")
	J.fcall(L_Scenes.sfx, ["coin"])
	return got

static func prepSoul(r = null):
	if ((not (PREP_SKIP is Array or PREP_SKIP is Dictionary or (PREP_SKIP and PREP_SKIP == PREP_SKIP)) and J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")))) and J.t(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul"))):
		J.del((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul")
		if J.t(L_GamePhasesTown.gainSoul()):
			J.fcall(L_GameRuns.log_, ["The Soul from the black market goes with you.", "ok"])
			pass
		pass

static func brewFix(g = null):
	var st = {}
	if (J.t((g.get("stash") if g is Dictionary else J.g(g, "stash"))) and J.eq(J.typeof_((g.get("stash") if g is Dictionary else J.g(g, "stash"))), "object")):
		for k in J.keys((g.get("stash") if g is Dictionary else J.g(g, "stash"))):
			var n = J.m_floor((J.n(J.gi((g.get("stash") if g is Dictionary else J.g(g, "stash")), k)) if J.t(J.n(J.gi((g.get("stash") if g is Dictionary else J.g(g, "stash")), k))) else 0.0))
			if ((J.t(J.gi(BREWS, k)) and not J.t(J.g(J.gi(BREWS, k), "belt"))) and J.gt(n, 0.0)):
				J.si(st, k, J.m_min_v([BREW_STASH, n]))
				pass
			pass
		pass
	if g is Dictionary: g["stash"] = st
	else: J.sk(g, "stash", st)
	var p = {}
	if (J.t((g.get("prep") if g is Dictionary else J.g(g, "prep"))) and J.eq(J.typeof_((g.get("prep") if g is Dictionary else J.g(g, "prep"))), "object")):
		for kind in J.iter(PREP_KINDS):
			var id = J.gi((g.get("prep") if g is Dictionary else J.g(g, "prep")), kind)
			if ((J.t(J.gi(BREWS, id)) and J.eq(J.g(J.gi(BREWS, id), "kind"), kind)) and not J.t(J.g(J.gi(BREWS, id), "use"))):
				J.si(p, kind, id)
				pass
			pass
		if J.t(J.g((g.get("prep") if g is Dictionary else J.g(g, "prep")), "soul")):
			if p is Dictionary: p["soul"] = 1.0
			else: J.sk(p, "soul", 1.0)
			pass
		pass
	if g is Dictionary: g["prep"] = p
	else: J.sk(g, "prep", p)
	if not ((J.t((g.get("comm") if g is Dictionary else J.g(g, "comm"))) and J.call_static("Array", "isArray", [J.g((g.get("comm") if g is Dictionary else J.g(g, "comm")), "list")])) and J.is_finite_(J.g((g.get("comm") if g is Dictionary else J.g(g, "comm")), "week"))):
		if g is Dictionary: g["comm"] = null
		else: J.sk(g, "comm", null)
		pass
	else:
		var _f1 = func(c = null):
			var _t8 = c
			if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)):
				var _t9 = (J.gi(L_GameSkillsMarket.TROPHY_PART, (c.get("role") if c is Dictionary else J.g(c, "role"))) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro") else J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"))
				var _t10 = (J.gt((c.get("n") if c is Dictionary else J.g(c, "n")), 0.0) if J.t((J.gi(L_GameData.DUNGEONS, (c.get("g") if c is Dictionary else J.g(c, "g"))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)) else (J.gi(L_GameData.DUNGEONS, (c.get("g") if c is Dictionary else J.g(c, "g"))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9))
				var _t12 = (_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else (J.gi(L_GameData.SLOTS, (c.get("slot") if c is Dictionary else J.g(c, "slot"))) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf") else J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hf")))
				var _t13 = _t12
				if not (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)):
					var _t14 = (J.gi(L_GameSkillsMarket.TROPHY_PART, (c.get("role") if c is Dictionary else J.g(c, "role"))) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "min") else J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "min"))
					_t13 = (J.gi(L_GameSkillsMarket.STAGES, (c.get("st") if c is Dictionary else J.g(c, "st"))) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
				_t8 = _t13
			return _t8
		J.sk((g.get("comm") if g is Dictionary else J.g(g, "comm")), "list", J.mc_slice(J.mc_filter(J.g((g.get("comm") if g is Dictionary else J.g(g, "comm")), "list"), _f1), 0.0, COMM_N))
		pass
	if not (((J.t((g.get("bm") if g is Dictionary else J.g(g, "bm"))) and J.is_finite_(J.g((g.get("bm") if g is Dictionary else J.g(g, "bm")), "week"))) and J.t(J.g((g.get("bm") if g is Dictionary else J.g(g, "bm")), "used"))) and J.eq(J.typeof_(J.g((g.get("bm") if g is Dictionary else J.g(g, "bm")), "used")), "object")):
		if g is Dictionary: g["bm"] = null
		else: J.sk(g, "bm", null)
		pass

