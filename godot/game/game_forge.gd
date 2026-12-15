# Translated from src/game-forge.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameForge
extends RefCounted

static var GOLD_SOFT_LV = null
static var GOLD_SOFT_K = null
static var HF_VAL = null
static var HF_RE = null
static var HF_TW_K = null
static var HF_LINES = null
static var HF_POW = null
static var TW_FORGE_N = null
static var TW_FORGE_GOLD = null
static var TW_EXTRA = null

static func _top():
	GOLD_SOFT_LV = 35.0
	GOLD_SOFT_K = 0.33
	HF_VAL = 1.0
	HF_RE = [0.8, 1.0]
	HF_TW_K = 0.012
	HF_LINES = J.data("game_forge", "HF_LINES")
	HF_POW = J.data("game_forge", "HF_POW")
	TW_FORGE_N = 6.0
	TW_FORGE_GOLD = 3000.0
	TW_EXTRA = 0.2

static func softLv(l = null):
	return (l if J.le(l, GOLD_SOFT_LV) else J.add(GOLD_SOFT_LV, ((J.n(l) - J.n(GOLD_SOFT_LV)) * J.n(GOLD_SOFT_K))))

static func powOf(boss = null):
	var _f1 = func(k = null):
		return J.eq(J.g(J.gi(HF_POW, k), "boss"), boss)
	var _t2 = J.mc_find(J.call_static("Object", "keys", [HF_POW]), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func hfPow(id = null):
	var _f1 = func(it = null):
		return (J.eq((it.get("pw") if it is Dictionary else J.g(it, "pw")), id) if (it is Array or it is Dictionary or (it and it == it)) else it)
	return (J.mc_some(J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]), _f1) if J.t((not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))))) else (not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))))))

static func hfInfo(boss = null):
	var I = hfInfo0(boss)
	if ((I is Array or I is Dictionary or (I and I == I)) and (not J.eq(L_GameTown2.hfTownK(), 1.0))):
		var _o1 = I
		var _t2 = (J.n(J.g(_o1, "gold")) * J.n(L_GameTown2.hfTownK()))
		J.sk_acc(_o1, "gold", _t2)
		if I is Dictionary: I["dust"] = J.m_round((J.n((I.get("dust") if I is Dictionary else J.g(I, "dust"))) * J.n(L_GameTown2.hfTownK())))
		else: J.sk(I, "dust", J.m_round((J.n((I.get("dust") if I is Dictionary else J.g(I, "dust"))) * J.n(L_GameTown2.hfTownK()))))
		pass
	return I

static func hfInfo0(boss = null):
	if not J.t(J.gi(HF_LINES, boss)):
		return null
		pass
	var _f1 = func(D_ = null):
		return J.eq(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), boss)
	var gi = J.mc_findIndex(L_GameData.DUNGEONS, _f1)
	var tw = J.mc_indexOf(L_GameData.TW_BOSS, boss)
	var _f2 = func(B = null):
		return J.eq((B.get("name") if B is Dictionary else J.g(B, "name")), boss)
	var si = J.mc_findIndex(L_GameData.SECRET, _f2)
	if J.eq(gi, L_GameData.ABBEY):
		return {"boss": boss, "set": L_GameData.ABBEY, "m": J.gi(L_GameData.TM, L_GameData.ABBEY), "gold": 40000.0, "dust": 150.0, "n": 3.0, "pw": "hungry"}
		pass
	if J.ge(gi, 0.0):
		return {"boss": boss, "set": gi, "m": J.gi(L_GameData.TM, gi), "gold": (2000.0 * J.n(J.add(gi, 1.0))), "dust": (10.0 * J.n(J.add(gi, 1.0))), "n": 2.0}
		pass
	if J.ge(tw, 0.0):
		var f = (J.n(J.add(tw, 1.0)) * 10.0)
		return {"boss": boss, "set": 5.0, "m": (J.n((L_GameData.TM[5] if L_GameData.TM is Array and L_GameData.TM.size() > 5 else J.gi(L_GameData.TM, 5.0))) * (1.0 + (J.n(HF_TW_K) * J.n(f)))), "gold": (6000.0 + J.div((200.0 * J.n(f)), 10.0)), "dust": 40.0, "n": 2.0, "floor": f}
		pass
	if J.ge(si, 0.0):
		return {"boss": boss, "set": 5.0, "m": (L_GameData.TM[5] if L_GameData.TM is Array and L_GameData.TM.size() > 5 else J.gi(L_GameData.TM, 5.0)), "gold": 20000.0, "dust": 80.0, "n": 3.0, "pw": powOf(boss)}
		pass
	return L_GameSiege2.hfInfoX(boss)

static func hfKey(boss = null):
	return ("b:" + J.s(boss))

static func hfLinesFor(boss = null, slot = null):
	var _f1 = func(k = null):
		return ((not J.t(J.gi(L_GameData.ROLL_SLOT, k))) if J.t((not J.t(J.gi(L_GameData.ROLL_SLOT, k)))) else J.mc_includes(J.gi(L_GameData.ROLL_SLOT, k), slot))
	return J.mc_filter((J.gi(HF_LINES, boss) if J.t(J.gi(HF_LINES, boss)) else []), _f1)

static func hfLineVal(I = null, k = null, q = null):
	return J.m_max_v([1.0, J.m_round((((J.n(J.gi(L_GameData.ROLL_KEYS, k)) * J.n((I.get("m") if I is Dictionary else J.g(I, "m")))) * J.n(HF_VAL)) * J.n((1.0 if (q == null) else q))))])

static func hfCost(boss = null):
	var I = hfInfo(boss)
	return ({"g": J.m_round((J.n(J.g(I, "gold")) * J.n(L_GameAsc.ascHf()))), "d": (I.get("dust") if I is Dictionary else J.g(I, "dust"))} if (I is Array or I is Dictionary or (I and I == I)) else null)

static func hfHearts():
	var _f1 = func(k = null):
		var _t2 = J.mc_startsWith(k, "b:")
		var _t3 = (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (hfInfo(J.mc_slice(k, 2.0)) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1)

static func hfGuard(boss = null):
	var _t1 = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), hfKey(boss))
	return J.lt((J.n((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)) - 1.0), L_GamePhasesTown.heartsKept(hfKey(boss)))

static func hfCan(boss = null, slot = null, lines = null):
	var I = hfInfo(boss)
	var _c2 = ((not (I is Array or I is Dictionary or (I and I == I)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(J.gi(L_GameData.SLOTS, slot)))
	if not _c2:
		var _t3 = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), hfKey(boss))
		_c2 = J.lt((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0), 1.0)
	if _c2:
		return false
		pass
	var ok = hfLinesFor(boss, slot)
	var want = (J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0))
	var _f4 = func(k = null):
		return (not J.mc_includes(ok, k))
	if (((not J.call_static("Array", "isArray", [lines]) or (not J.eq((float(lines.size()) if lines is Array else J.length_(lines)), want))) or (not J.eq(J.g(J.new_obj("Set", [lines]), "size"), want))) or J.mc_some(lines, _f4)):
		return false
		pass
	var _t5 = J.ge(J.g(L_GameData.S, "gold"), J.m_round((J.n(J.g(I, "gold")) * J.n(L_GameRoads.oreK()))))
	var _t6 = (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (I.get("dust") if I is Dictionary else J.g(I, "dust"))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	return (J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)

static func heartforge(boss = null, slot = null, lines = null, force = null):
	if (not J.t(hfCan(boss, slot, lines)) or (J.t(hfGuard(boss)) and not (force is Array or force is Dictionary or (force and force == force)))):
		return null
		pass
	var I = hfInfo(boss)
	var _f1 = func(d = null):
		var _t2 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
		return (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), slot) if J.t((J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), (I.get("set") if I is Dictionary else J.g(I, "set"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), (I.get("set") if I is Dictionary else J.g(I, "set"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var pool = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f1)
	if not J.t((float(pool.size()) if pool is Array else J.length_(pool))):
		return null
		pass
	var og = J.m_round((J.n(J.g(I, "gold")) * J.n(L_GameRoads.oreK())))
	if ((J.t(L_GameRoads.oreUse()) and (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))) and J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))):
		L_GamePlayer.tally("oreUsed", L_GameRoads.oreUse())
		var _o3 = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
		var _t4 = (J.n((_o3.get("ore") if _o3 is Dictionary else J.g(_o3, "ore"))) - J.n(L_GameRoads.oreUse()))
		if _o3 is Dictionary: _o3["ore"] = _t4
		else: J.sk(_o3, "ore", _t4)
		if not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")):
			J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")
			pass
		pass
	var _o5 = L_GameData.S
	var _t6 = (J.n(J.g(_o5, "gold")) - J.n(og))
	J.sk_acc(_o5, "gold", _t6)
	var _o7 = L_GameData.S
	var _t8 = (J.n((_o7.get("dust") if _o7 is Dictionary else J.g(_o7, "dust"))) - J.n((I.get("dust") if I is Dictionary else J.g(I, "dust"))))
	if _o7 is Dictionary: _o7["dust"] = _t8
	else: J.sk(_o7, "dust", _t8)
	var k = hfKey(boss)
	var _o9 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k10 = k
	var _t11 = J.n(J.gi(_o9, _k10))
	J.si(_o9, _k10, _t11 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
		pass
	L_GamePantheon.faithUsed(1.0)
	var _f12 = func(l = null):
		return [l, hfLineVal(I, l)]
	var it = L_GameRuns.addItem(J.g(L_GameData.pick(pool), "id"), J.mc_map(lines, _f12))
	if it is Dictionary: it["hf"] = boss
	else: J.sk(it, "hf", boss)
	if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))):
		if it is Dictionary: it["pw"] = (I.get("pw") if I is Dictionary else J.g(I, "pw"))
		else: J.sk(it, "pw", (I.get("pw") if I is Dictionary else J.g(I, "pw")))
		pass
	L_GamePlayer.tally("heartforged")
	L_GamePlayer.tally("hfGold", og)
	J.fcall(L_Scenes.sfx, ["level"])
	return it

static func hfReroll(it = null):
	var I = hfInfo((it.get("hf") if it is Dictionary else J.g(it, "hf")))
	if (not (I is Array or I is Dictionary or (I and I == I)) or not J.t((it.get("ro") if it is Dictionary else J.g(it, "ro")))):
		return null
		pass
	var _f1 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		return [k, hfLineVal(I, k, ((HF_RE[1] if HF_RE is Array and HF_RE.size() > 1 else J.gi(HF_RE, 1.0)) if J.t(L_GameVillages.vilForge()) else L_GameData.rnd((HF_RE[0] if HF_RE is Array and HF_RE.size() > 0 else J.gi(HF_RE, 0.0)), (HF_RE[1] if HF_RE is Array and HF_RE.size() > 1 else J.gi(HF_RE, 1.0)))))]
	if it is Dictionary: it["ro"] = J.mc_map((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f1)
	else: J.sk(it, "ro", J.mc_map((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f1))

static func hfSwap(u = null, i = null, k = null):
	var it = L_GameRuns.findItem(u)
	if ((not (it is Array or it is Dictionary or (it and it == it)) or not J.t((it.get("hf") if it is Dictionary else J.g(it, "hf")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	var I = hfInfo((it.get("hf") if it is Dictionary else J.g(it, "hf")))
	var key = hfKey((it.get("hf") if it is Dictionary else J.g(it, "hf")))
	var _f1 = func(r = null):
		return J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k)
	if (((((not (I is Array or I is Dictionary or (I and I == I)) or not J.t((it.get("ro") if it is Dictionary else J.g(it, "ro")))) or not J.t(J.gi((it.get("ro") if it is Dictionary else J.g(it, "ro")), i))) or J.lt((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)) else 0.0), 1.0)) or not J.mc_includes(hfLinesFor((it.get("hf") if it is Dictionary else J.g(it, "hf")), J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")), k)) or J.mc_some((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f1)):
		return false
		pass
	var _f2 = func():
		J.si((it.get("ro") if it is Dictionary else J.g(it, "ro")), i, [k, hfLineVal(I, k)])
	L_GameRuns.vitals(_f2)
	var _o3 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k4 = key
	var _t5 = J.n(J.gi(_o3, _k4))
	J.si(_o3, _k4, _t5 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)
		pass
	L_GamePlayer.tally("hfSwaps")
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func towerTrophies():
	var _f1 = func(k = null):
		return J.mc_startsWith(k, "t:")
	var _f2 = func(a = null, k_1 = null):
		return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1))
	return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f2, 0.0)

static func forgeTower(slot = null):
	if (((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.lt(towerTrophies(), TW_FORGE_N)) or J.lt(J.g(L_GameData.S, "gold"), TW_FORGE_GOLD)) or J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())) or not J.t(J.gi(L_GameData.SLOTS, slot))):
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
	var _t4 = (J.n(J.g(_o3, "gold")) - J.n(TW_FORGE_GOLD))
	J.sk_acc(_o3, "gold", _t4)
	var _f5 = func(k = null):
		return J.mc_startsWith(k, "t:")
	var _f6 = func():
		return 1.0
	L_GameSkillsMarket.spendTrophies(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f5), TW_FORGE_N, _f6)
	var id = J.g(L_GameData.pick(pool), "id")
	var ro = [null]
	var _t7 = L_GameData.rollItem(id, true)
	ro[0] = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else [])
	var extra = J.lt(J.m_random(), J.add(TW_EXTRA, L_GameTown2.smithK()))
	if (extra is Array or extra is Dictionary or (extra and extra == extra)):
		var _f8 = func(k_1 = null):
			var _f9 = func(r = null):
				return J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k_1)
			return (not J.mc_some(ro[0], _f9))
		var left = J.mc_filter(L_GameData.rollKeys(slot), _f8)
		if J.t((float(left.size()) if left is Array else J.length_(left))):
			var k_2 = L_GameData.pick(left)
			ro[0] = J.mc_concat(ro[0], [[k_2, J.m_max_v([1.0, J.m_round(((J.n(J.gi(L_GameData.ROLL_KEYS, k_2)) * J.n((L_GameData.TM[5] if L_GameData.TM is Array and L_GameData.TM.size() > 5 else J.gi(L_GameData.TM, 5.0)))) * J.n(L_GameData.rnd(0.5, 1.0))))])]])
			pass
		pass
	var it = L_GameRuns.addItem(id, (ro[0] if J.t(J.length_(ro[0])) else null))
	J.fcall(L_Scenes.sfx, ["level"])
	if (extra is Array or extra is Dictionary or (extra and extra == extra)):
		L_GamePlayer.tally("master")
		pass
	return {"it": it, "extra": extra}

static func hfTurn():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
		pass
	if J.t(hfPow("tide")):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.m_min_v([0.1, (0.02 * J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))))]))))])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * J.m_min_v([0.1, (0.02 * J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))))]))))]))
		pass
	if J.t(hfPow("regrow")):
		var _f1 = func(m = null):
			if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				L_GameRuns.healAlly(m, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.02)))
				pass
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		pass

static func hfPoison(u = null, k = null, d = null):
	return ((J.n(d) * 1.25) if ((((((k is String and k == "poison") and (u is Array or u is Dictionary or (u and u == u))) and ((u.get("id") if u is Dictionary else J.g(u, "id")) != null)) and (not J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p"))) and ((u.get("uid") if u is Dictionary else J.g(u, "uid")) == null)) and J.t(hfPow("brood"))) else d)

static func hfScales(a = null, d = null):
	if ((((((((J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") and J.gt(d, 0.0)) and J.t(hfPow("scales"))) and (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) and J.gt((L_GameRuns.HITTER.get("hp") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "hp")), 0.0)) and (not J.eq((L_GameRuns.HITTER.get("id") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "id")), "p"))) and ((L_GameRuns.HITTER.get("uid") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "uid")) == null)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.mc_includes(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), L_GameRuns.HITTER)):
		var h = L_GameRuns.HITTER
		L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		L_GameRuns.hurtFoe(h, J.m_max_v([1.0, J.m_round((J.n(d) * 0.1))]), "fire")
		L_GameRuns.HITTER = h
		pass

static func hfFree():
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return false
		pass
	var _t1 = hfPow("mirror")
	var _t3 = ((not J.t((r.get("mirU") if r is Dictionary else J.g(r, "mirU")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t4 = _t3
	if not (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
		var _t5 = hfPow("verse")
		_t4 = (J.eq(J.mod(((r.get("verseN") if r is Dictionary else J.g(r, "verseN")) if J.t((r.get("verseN") if r is Dictionary else J.g(r, "verseN"))) else 0.0), 3.0), 2.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	return _t4

static func hfSkill():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
		pass
	if J.t(hfPow("mirror")):
		if r is Dictionary: r["mirU"] = 1.0
		else: J.sk(r, "mirU", 1.0)
		pass
	if J.t(hfPow("verse")):
		if r is Dictionary: r["verseN"] = J.add(((r.get("verseN") if r is Dictionary else J.g(r, "verseN")) if J.t((r.get("verseN") if r is Dictionary else J.g(r, "verseN"))) else 0.0), 1.0)
		else: J.sk(r, "verseN", J.add(((r.get("verseN") if r is Dictionary else J.g(r, "verseN")) if J.t((r.get("verseN") if r is Dictionary else J.g(r, "verseN"))) else 0.0), 1.0))
		pass

static func hfKill(e = null):
	if (J.t(hfPow("hungry")) and J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 0.0)):
		L_GameRuns.healAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), J.m_round((J.n(L_GamePlayer.pMax()) * 0.03)))
		pass

static func hfFix(it = null):
	if not (it is Array or it is Dictionary or (it and it == it)):
		return null
		pass
	if (((it.get("hf") if it is Dictionary else J.g(it, "hf")) != null) and not J.t(J.gi(HF_LINES, (it.get("hf") if it is Dictionary else J.g(it, "hf"))))):
		J.del(it, "hf")
		pass
	if (((it.get("pw") if it is Dictionary else J.g(it, "pw")) != null) and not (J.t(J.gi(HF_POW, (it.get("pw") if it is Dictionary else J.g(it, "pw")))) and J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))))):
		J.del(it, "pw")
		pass
	L_GameRift.rbFix(it)

