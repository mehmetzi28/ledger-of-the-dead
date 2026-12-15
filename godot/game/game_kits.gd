# Translated from src/game-kits.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameKits
extends RefCounted

static var KIT_SHIELD = null
static var KIT_AMBUSH = null
static var KIT_THIEF = null
static var KIT_CALL = null
static var KIT_PACK = null
static var KIT_PACK_MAX = null
static var KIT_BOMB = null
static var KIT_SAP = null
static var KIT_SKIRM = null
static var KIT_STANCE = null
static var KIT_SURFACE = null
static var KIT_THORN = null
static var KIT_FRENZY = null
static var KIT_BANNER = null
static var KIT_SHIELD_CAP = null
static var KITS = null
static var KIT_IDS = null
static var KIT_OF = null
static var KIND_RES = null
static var ECHO = null
static var ECHO_PACK_MAX = null
static var ECHO_SKIRM_AT = null
static var SWEEP_LV = null
static var SWEEP_CLEARS = null
static var SWEEP_XP = null

static func _top():
	KIT_SHIELD = 0.15
	KIT_AMBUSH = 1.3
	KIT_THIEF = 0.1
	KIT_CALL = 0.4
	KIT_PACK = 0.1
	KIT_PACK_MAX = 3.0
	KIT_BOMB = 0.4
	KIT_SAP = 2.0
	KIT_SKIRM = 0.5
	KIT_STANCE = 0.5
	KIT_SURFACE = 1.5
	KIT_THORN = 0.15
	KIT_FRENZY = 0.15
	KIT_BANNER = 0.1
	KIT_SHIELD_CAP = 0.4
	KITS = J.data("game_kits", "KITS")
	KIT_IDS = J.call_static("Object", "keys", [KITS])
	KIT_OF = J.data("game_kits", "KIT_OF")
	KIND_RES = {"Glass Sentinel": {"phys": (-0.25)}}
	ECHO = J.data("game_kits", "ECHO")
	ECHO_PACK_MAX = 3.0
	ECHO_SKIRM_AT = 0.3
	SWEEP_LV = 12.0
	SWEEP_CLEARS = 5.0
	SWEEP_XP = 0.8

static func kitOf(e = null):
	return (null if ((((not (e is Array or e is Dictionary or (e and e == e)) or J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) or J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) or J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) or ((e.get("id") if e is Dictionary else J.g(e, "id")) == null)) else (((e.get("kitO") if e is Dictionary else J.g(e, "kitO")) if J.t((e.get("kitO") if e is Dictionary else J.g(e, "kitO"))) else J.gi(KIT_OF, (e.get("base") if e is Dictionary else J.g(e, "base")))) if J.t(((e.get("kitO") if e is Dictionary else J.g(e, "kitO")) if J.t((e.get("kitO") if e is Dictionary else J.g(e, "kitO"))) else J.gi(KIT_OF, (e.get("base") if e is Dictionary else J.g(e, "base"))))) else null))

static func hasKit(e = null, k = null):
	var _t2 = J.eq(kitOf(e), k)
	var _t3 = _t2
	if not (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _t4 = (J.eq((e.get("kit2") if e is Dictionary else J.g(e, "kit2")), k) if J.t(((not not (e is Array or e is Dictionary or (e and e == e))) and (not not J.t((e.get("kit2") if e is Dictionary else J.g(e, "kit2")))))) else ((not not (e is Array or e is Dictionary or (e and e == e))) and (not not J.t((e.get("kit2") if e is Dictionary else J.g(e, "kit2"))))))
		_t3 = ((not not J.t(kitOf(e))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return _t3

static func kitNum(e = null):
	var _t1 = J.parse_int(J.mc_slice(J.s((e.get("id") if e is Dictionary else J.g(e, "id"))), 1.0), 10.0)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func stanceOn(e = null, t = null):
	var _t1 = hasKit(e, "stance")
	var _t6 = ((not J.t(L_GameGateRules.hasSt(e, "sundered"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t7 = _t6
	if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)):
		var _t9 = J.eq(J.mod(J.add((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn") if (t == null) else t), kitNum(e)), 2.0), 0.0)
		var _t10 = _t9
		if not _t10:
			var _t11 = L_GameProgression.pactOn("hides")
			_t10 = (J.eq((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn") if (t == null) else t), 1.0) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
		_t7 = _t10
	return _t7

static func kitBack(e = null):
	var _t1 = hasKit(e, "banner")
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (not not J.t((e.get("back") if e is Dictionary else J.g(e, "back")))))

static func reachable(e = null):
	return ((not J.t((e.get("burrow") if e is Dictionary else J.g(e, "burrow")))) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))

static func otherBanner(e = null):
	var _f1 = func(o = null):
		return (hasKit(o, "banner") if J.t((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))) else (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e))))
	return (J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1) if J.t((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))) else (not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))))

static func packN(e = null):
	var _f1 = func(o = null):
		return (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))
	return J.m_min_v([KIT_PACK_MAX, J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1))])

static func kitAtk(e = null, it = null):
	var k = 1.0
	if J.t(hasKit(e, "pack")):
		k = (J.n(k) * (1.0 + (J.n(KIT_PACK) * J.n(packN(e)))))
		pass
	if (J.t(hasKit(e, "frenzy")) and J.t((e.get("fz") if e is Dictionary else J.g(e, "fz")))):
		k = (J.n(k) * (1.0 + (J.n(KIT_FRENZY) * J.n((e.get("fz") if e is Dictionary else J.g(e, "fz"))))))
		pass
	if J.t(otherBanner(e)):
		k = (J.n(k) * J.n(J.add(1.0, KIT_BANNER)))
		pass
	if ((it is Array or it is Dictionary or (it and it == it)) and J.t((it.get("amb") if it is Dictionary else J.g(it, "amb")))):
		k = (J.n(k) * (1.0 + ((J.n(KIT_AMBUSH) - 1.0) * J.n(L_GameWx.wxAmbush()))))
		pass
	if ((it is Array or it is Dictionary or (it and it == it)) and J.t((it.get("sf") if it is Dictionary else J.g(it, "sf")))):
		k = (J.n(k) * J.n(KIT_SURFACE))
		pass
	return (J.n(k) * J.n(L_GameSiege2.sermonK()))

static func kitTaken(e = null, d = null):
	if J.t(stanceOn(e)):
		d = J.m_round((J.n(d) * J.n(KIT_STANCE)))
		pass
	if J.t(otherBanner(e)):
		d = J.m_round((J.n(d) * (1.0 - J.n(KIT_BANNER))))
		pass
	return d

static func kitIntent(e = null, k = null, T_ = null, alive = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var K = kitOf(e)
	if not (K is Array or K is Dictionary or (K and K == K)):
		return null
		pass
	var ab = L_GameAbbey.abbeyIntent(e, K, T_, alive)
	if (ab is Array or ab is Dictionary or (ab and ab == ab)):
		return ab
		pass
	if (K is String and K == "burrow"):
		if (J.t((e.get("burrow") if e is Dictionary else J.g(e, "burrow"))) or (((k is String and k == "it2") and J.t((e.get("it") if e is Dictionary else J.g(e, "it")))) and J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "k"), "burrow"))):
			return {"sf": 1.0}
			pass
		if J.eq(J.mod(T_, 3.0), 0.0):
			return {"k": "burrow"}
			pass
		pass
	if ((K is String and K == "shield") and J.eq(J.mod(T_, 2.0), 0.0)):
		var _f1 = func(o = null):
			return (not J.ge((o.get("shield") if o is Dictionary else J.g(o, "shield")), (J.n((o.get("maxHp") if o is Dictionary else J.g(o, "maxHp"))) * J.n(KIT_SHIELD_CAP))))
		var _f2 = func(a = null, b = null):
			return (J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
		var f = J.gi(J.mc_sort(J.mc_filter(L_GameRuns.liveFoes(), _f1), _f2), 0.0)
		if (f is Array or f is Dictionary or (f and f == f)):
			return {"k": "shield", "t": (f.get("id") if f is Dictionary else J.g(f, "id"))}
			pass
		pass
	if ((K is String and K == "marker") and J.eq(J.mod(T_, 3.0), 1.0)):
		var _f3 = func(a_1 = null):
			return (not J.eq((a_1.get("id") if a_1 is Dictionary else J.g(a_1, "id")), "p"))
		var ms = J.mc_filter(alive, _f3)
		if J.t((float(ms.size()) if ms is Array else J.length_(ms))):
			var _f4 = func(a_2 = null, b_1 = null):
				return (J.n((b_1.get("maxHp") if b_1 is Dictionary else J.g(b_1, "maxHp"))) - J.n((a_2.get("maxHp") if a_2 is Dictionary else J.g(a_2, "maxHp"))))
			return {"k": "mark", "t": L_GameRuns.fxKey(J.gi(J.mc_sort(ms, _f4), 0.0))}
			pass
		pass
	if (K is String and K == "purify"):
		var _f5 = func(o_1 = null):
			return J.ge(woundN(o_1), 2.0)
		var _f6 = func(a_3 = null, b_2 = null):
			return (J.n(woundN(b_2)) - J.n(woundN(a_3)))
		var f_1 = J.gi(J.mc_sort(J.mc_filter(L_GameRuns.liveFoes(), _f5), _f6), 0.0)
		if (f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)):
			return {"k": "cleanse", "t": (f_1.get("id") if f_1 is Dictionary else J.g(f_1, "id"))}
			pass
		pass
	if ((K is String and K == "call") and not J.t((e.get("gcU") if e is Dictionary else J.g(e, "gcU")))):
		var c = callable()
		if (c is Array or c is Dictionary or (c and c == c)):
			return {"k": "call", "t": (c.get("id") if c is Dictionary else J.g(c, "id"))}
			pass
		pass
	if (((K is String and K == "ambush") and not J.t((e.get("ambU") if e is Dictionary else J.g(e, "ambU")))) and not (((k is String and k == "it2") and J.t((e.get("it") if e is Dictionary else J.g(e, "it")))) and J.t(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "amb")))):
		return {"amb": 1.0}
		pass
	return null

static func woundN(o = null):
	var _f1 = func(x = null):
		return J.gt(J.gi((o.get("st") if o is Dictionary else J.g(o, "st")), x), 0.0)
	return (J.length_(J.call_static("Object", "keys", [((o.get("dots") if o is Dictionary else J.g(o, "dots")) if J.t((o.get("dots") if o is Dictionary else J.g(o, "dots"))) else {})])) + J.length_(J.mc_filter(J.call_static("Object", "keys", [((o.get("st") if o is Dictionary else J.g(o, "st")) if J.t((o.get("st") if o is Dictionary else J.g(o, "st"))) else {})]), _f1)))

static func callable():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(o = null):
		var _t2 = ((not J.t((o.get("rival") if o is Dictionary else J.g(o, "rival")))) if J.t(((not J.t((o.get("boss") if o is Dictionary else J.g(o, "boss")))) if J.t((o.get("dead") if o is Dictionary else J.g(o, "dead"))) else (o.get("dead") if o is Dictionary else J.g(o, "dead")))) else ((not J.t((o.get("boss") if o is Dictionary else J.g(o, "boss")))) if J.t((o.get("dead") if o is Dictionary else J.g(o, "dead"))) else (o.get("dead") if o is Dictionary else J.g(o, "dead"))))
		var _f3 = func(c = null):
			return ((not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))) if J.t(J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((o.get("id") if o is Dictionary else J.g(o, "id")))))) else J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((o.get("id") if o is Dictionary else J.g(o, "id"))))))
		var _t4 = ((not J.t((o.get("split") if o is Dictionary else J.g(o, "split")))) if J.t(((not J.t((o.get("risen") if o is Dictionary else J.g(o, "risen")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((o.get("risen") if o is Dictionary else J.g(o, "risen")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		return (J.mc_some((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f3) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t5 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)
	return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)

static func kitIntentOk(e = null, it = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "shield"):
		var _f1 = func(o = null):
			return J.eq((o.get("id") if o is Dictionary else J.g(o, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)
		return (J.gt((f.get("hp") if f is Dictionary else J.g(f, "hp")), 0.0) if J.t((not not (f is Array or f is Dictionary or (f and f == f)))) else (not not (f is Array or f is Dictionary or (f and f == f))))
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "cleanse"):
		var _f2 = func(o_1 = null):
			return J.eq((o_1.get("id") if o_1 is Dictionary else J.g(o_1, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f_1 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f2)
		return (J.gt((f_1.get("hp") if f_1 is Dictionary else J.g(f_1, "hp")), 0.0) if J.t((not not (f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)))) else (not not (f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1))))
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "call"):
		var _f3 = func(o_2 = null):
			return J.eq((o_2.get("id") if o_2 is Dictionary else J.g(o_2, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f_2 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f3)
		var _f4 = func(c = null):
			return ((not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))) if J.t(J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((f_2.get("id") if f_2 is Dictionary else J.g(f_2, "id")))))) else J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((f_2.get("id") if f_2 is Dictionary else J.g(f_2, "id"))))))
		var _t5 = ((not J.t((f_2.get("risen") if f_2 is Dictionary else J.g(f_2, "risen")))) if J.t(((f_2.get("dead") if f_2 is Dictionary else J.g(f_2, "dead")) if J.t((not not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)))) else (not not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2))))) else ((f_2.get("dead") if f_2 is Dictionary else J.g(f_2, "dead")) if J.t((not not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)))) else (not not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)))))
		return (J.mc_some((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f4) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "mark"):
		var _f6 = func(a = null):
			return (J.eq(L_GameRuns.fxKey(a), (it.get("t") if it is Dictionary else J.g(it, "t"))) if J.t(J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) else J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0))
		return J.mc_some(L_GameRuns.allies(), _f6)
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "burrow"):
		return true
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "read"):
		return (not not J.t(L_GameAbbey.readable()))
		pass
	return null

static func kitAct(e = null, it = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t(L_GameAbbey.abbeyKitAct(e, it)):
		return true
		pass
	var K = J.gi({"shield": "shield", "mark": "marker", "cleanse": "purify", "call": "call", "burrow": "burrow"}, (it.get("k") if it is Dictionary else J.g(it, "k")))
	var _f1 = func(o = null):
		return J.eq((o.get("id") if o is Dictionary else J.g(o, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
	var _f2 = func(a = null):
		return J.eq(L_GameRuns.fxKey(a), (it.get("t") if it is Dictionary else J.g(it, "t")))
	var t = (J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1) if (J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "shield") or J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "cleanse")) else (J.mc_find(L_GameRuns.allies(), _f2) if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "mark") else e))
	if ((K is Array or K is Dictionary or (K and K == K)) and (t is Array or t is Dictionary or (t and t == t))):
		L_Fx.fxe("kit", t, {"k": K})
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "shield"):
		var _f3 = func(o_1 = null):
			return J.eq((o_1.get("id") if o_1 is Dictionary else J.g(o_1, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f3)
		if (not (f is Array or f is Dictionary or (f and f == f)) or not J.gt((f.get("hp") if f is Dictionary else J.g(f, "hp")), 0.0)):
			return true
			pass
		var add = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(KIT_SHIELD)))
		if f is Dictionary: f["shield"] = J.m_min_v([J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * J.n(KIT_SHIELD_CAP))), J.add(((f.get("shield") if f is Dictionary else J.g(f, "shield")) if J.t((f.get("shield") if f is Dictionary else J.g(f, "shield"))) else 0.0), add)])
		else: J.sk(f, "shield", J.m_min_v([J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * J.n(KIT_SHIELD_CAP))), J.add(((f.get("shield") if f is Dictionary else J.g(f, "shield")) if J.t((f.get("shield") if f is Dictionary else J.g(f, "shield"))) else 0.0), add)]))
		L_Fx.fxe("ward", f)
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " raises a shield over ") + J.s(("itself" if J.eq(f, e) else (f.get("name") if f is Dictionary else J.g(f, "name"))))) + "."), "bad"])
		return true
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "mark"):
		var _f4 = func(a_1 = null):
			return (J.eq(L_GameRuns.fxKey(a_1), (it.get("t") if it is Dictionary else J.g(it, "t"))) if J.t(J.gt((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0)) else J.gt((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0))
		var tg = J.mc_find(L_GameRuns.allies(), _f4)
		if (tg is Array or tg is Dictionary or (tg and tg == tg)):
			if r is Dictionary: r["mk"] = {"t": (it.get("t") if it is Dictionary else J.g(it, "t")), "turn": J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 1.0)}
			else: J.sk(r, "mk", {"t": (it.get("t") if it is Dictionary else J.g(it, "t")), "turn": J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 1.0)})
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " marks ") + J.s(L_GameRuns.nameOf(tg))) + ": next turn every foe that can reach it strikes it."), "bad"])
			pass
		return true
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "cleanse"):
		var _f5 = func(o_2 = null):
			return J.eq((o_2.get("id") if o_2 is Dictionary else J.g(o_2, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f_1 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f5)
		if ((f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)) and J.gt((f_1.get("hp") if f_1 is Dictionary else J.g(f_1, "hp")), 0.0)):
			J.del(f_1, "dots")
			J.del(f_1, "st")
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " cleanses ") + J.s(("itself" if J.eq(f_1, e) else (f_1.get("name") if f_1 is Dictionary else J.g(f_1, "name"))))) + " of every wound and condition."), "bad"])
			pass
		return true
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "call"):
		var _f6 = func(o_3 = null):
			return J.eq((o_3.get("id") if o_3 is Dictionary else J.g(o_3, "id")), (it.get("t") if it is Dictionary else J.g(it, "t")))
		var f_2 = J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f6)
		if (((f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)) and J.t((f_2.get("dead") if f_2 is Dictionary else J.g(f_2, "dead")))) and not J.t((f_2.get("risen") if f_2 is Dictionary else J.g(f_2, "risen")))):
			if f_2 is Dictionary: f_2["dead"] = false
			else: J.sk(f_2, "dead", false)
			if f_2 is Dictionary: f_2["risen"] = 1.0
			else: J.sk(f_2, "risen", 1.0)
			if f_2 is Dictionary: f_2["hp"] = J.m_max_v([1.0, J.m_round((J.n((f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp"))) * J.n(KIT_CALL)))])
			else: J.sk(f_2, "hp", J.m_max_v([1.0, J.m_round((J.n((f_2.get("maxHp") if f_2 is Dictionary else J.g(f_2, "maxHp"))) * J.n(KIT_CALL)))]))
			J.del(f_2, "cd")
			J.del(f_2, "dots")
			J.del(f_2, "st")
			J.del(f_2, "stun")
			if f_2 is Dictionary: f_2["shield"] = 0.0
			else: J.sk(f_2, "shield", 0.0)
			var _f7 = func(c = null):
				return (not J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((f_2.get("id") if f_2 is Dictionary else J.g(f_2, "id"))))))
			if r is Dictionary: r["corpses"] = J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f7)
			else: J.sk(r, "corpses", J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f7))
			if e is Dictionary: e["gcU"] = 1.0
			else: J.sk(e, "gcU", 1.0)
			L_Fx.fxe("raise", f_2)
			J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " calls ") + J.s((f_2.get("name") if f_2 is Dictionary else J.g(f_2, "name")))) + " back up at ") + J.s((f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp")))) + " HP."), "bad"])
			pass
		return true
		pass
	if J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "burrow"):
		if e is Dictionary: e["burrow"] = 1.0
		else: J.sk(e, "burrow", 1.0)
		if J.eq((r.get("target") if r is Dictionary else J.g(r, "target")), (e.get("id") if e is Dictionary else J.g(e, "id"))):
			var t_1 = J.mc_find(L_GameRuns.liveFoes(), J.fv(reachable))
			if (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)):
				if r is Dictionary: r["target"] = (t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id"))
				else: J.sk(r, "target", (t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")))
				pass
			pass
		J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " burrows out of reach."), "bad"])
		return true
		pass
	return false

static func kitDeath(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep"))):
		return null
		pass
	if (J.t(hasKit(e, "call")) and not J.t((e.get("gcU") if e is Dictionary else J.g(e, "gcU")))):
		L_GamePlayer.tally("gcBane")
		pass
	L_GameAbbey.abbeyKitDeath(e)
	if J.t(hasKit(e, "bomb")):
		if ((J.eq((e.get("cd") if e is Dictionary else J.g(e, "cd")), "preserved") or J.eq((e.get("cd") if e is Dictionary else J.g(e, "cd")), "clean")) or J.eq((e.get("lt") if e is Dictionary else J.g(e, "lt")), "frost")):
			L_GamePlayer.tally("defused")
			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " falls without bursting."), "ok"])
			pass
		else:
			bomb(e)
			pass
		pass
	for o in J.iter((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))):
		if (((not J.eq(o, e)) and J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0)) and J.t(hasKit(o, "frenzy"))):
			if o is Dictionary: o["fz"] = J.add(((o.get("fz") if o is Dictionary else J.g(o, "fz")) if J.t((o.get("fz") if o is Dictionary else J.g(o, "fz"))) else 0.0), 1.0)
			else: J.sk(o, "fz", J.add(((o.get("fz") if o is Dictionary else J.g(o, "fz")) if J.t((o.get("fz") if o is Dictionary else J.g(o, "fz"))) else 0.0), 1.0))
			pass
		pass
	if (J.t((e.get("lt") if e is Dictionary else J.g(e, "lt"))) and J.lt(L_GameData.foeRes(e, (e.get("lt") if e is Dictionary else J.g(e, "lt"))), 0.0)):
		L_GamePlayer.tally("weakK")
		pass

static func bomb(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep"))):
		return null
		pass
	var d = J.m_max_v([1.0, J.m_round(((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(KIT_BOMB)) * J.n(L_GameSpirit.soBomb())))])
	var n = 0.0
	for a in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if (J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0) and J.eq(L_GameGateRules.rowOf(a), "f")):
			L_GameRuns.hurtAlly(a, d, "fire")
			L_Fx.fxe("hurt", a, {"fire": 1.0})
			n = J.n(n) + 1.0
			if J.le((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0):
				J.fcall(L_GameRuns.log_, [(J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " is down."), "bad"])
				pass
			pass
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bursts in fire") + (((" over your front row, " + J.s(d)) + " to each") if (n is Array or n is Dictionary or (n and n == n)) else ", but no one stands in front")) + "."), "bad"])

static func kitOnHit(e = null, tg = null):
	var x = ""
	if (J.t(hasKit(e, "thief")) and J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p")):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		var m = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round(((J.n(L_GamePlayer.pMana()) * J.n(KIT_THIEF)) * J.n(L_GameSpirit.soDrain())))])
		if J.gt(m, 0.0):
			var _o1 = P_
			var _t2 = (J.n((_o1.get("mana") if _o1 is Dictionary else J.g(_o1, "mana"))) - J.n(m))
			if _o1 is Dictionary: _o1["mana"] = _t2
			else: J.sk(_o1, "mana", _t2)
			x = (J.s(x) + ((", " + J.s(m)) + " mana stolen"))
			pass
		pass
	return x

static func kitHurt(e = null):
	if (((J.t(hasKit(e, "skirm")) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) and J.lt((e.get("hp") if e is Dictionary else J.g(e, "hp")), (J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(KIT_SKIRM)))) and not J.t((e.get("back") if e is Dictionary else J.g(e, "back")))):
		if e is Dictionary: e["back"] = 1.0
		else: J.sk(e, "back", 1.0)
		L_Fx.fxe("kit", e, {"k": "skirm"})
		J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " steps back out of reach."), "bad"])
		pass

static func kitReflect(e = null, m = null, d = null):
	if ((not J.t(hasKit(e, "thorns")) or not J.t(J.gi(L_GameGateRules.MELEE, (m.get("role") if m is Dictionary else J.g(m, "role"))))) or not J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)):
		return ""
		pass
	var t = J.m_max_v([1.0, J.m_round((J.n(d) * J.n(KIT_THORN)))])
	L_GameRuns.hurtAlly(m, t, "phys")
	return (", and the thorns bite back for " + J.s(t))

static func kitSeen(list = null):
	for e in J.iter(list):
		var k = kitOf(e)
		if ((k is Array or k is Dictionary or (k and k == k)) and not J.t(L_GamePlayer.T_(("ks_" + J.s(k))))):
			L_GamePlayer.tally(("ks_" + J.s(k)))
			pass
		pass

static func kitState(e = null):
	var K = kitOf(e)
	if (not (K is Array or K is Dictionary or (K and K == K)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return ""
		pass
	if ((K is String and K == "unwritten") or (K is String and K == "recite")):
		return L_GameAbbey.abbeyKitState(e, K)
		pass
	if (K is String and K == "stance"):
		return ("Braced: takes 50% less this turn" if J.t(stanceOn(e)) else "Open this turn")
		pass
	if (K is String and K == "burrow"):
		return ("Burrowed: out of reach" if J.t((e.get("burrow") if e is Dictionary else J.g(e, "burrow"))) else "Burrows every third turn")
		pass
	if (K is String and K == "call"):
		return ("Call spent" if J.t((e.get("gcU") if e is Dictionary else J.g(e, "gcU"))) else "Can call one body back")
		pass
	if (K is String and K == "ambush"):
		return ("Ambush spent" if J.t((e.get("ambU") if e is Dictionary else J.g(e, "ambU"))) else "Ambush ready")
		pass
	if (K is String and K == "pack"):
		var n = packN(e)
		return ((("+" + J.s(J.m_round(((J.n(KIT_PACK) * J.n(n)) * 100.0)))) + "% from the pack") if (n is Array or n is Dictionary or (n and n == n)) else "Alone")
		pass
	if (K is String and K == "frenzy"):
		return ((("+" + J.s(J.m_round(((J.n(KIT_FRENZY) * J.n((e.get("fz") if e is Dictionary else J.g(e, "fz")))) * 100.0)))) + "% from the fallen") if J.t((e.get("fz") if e is Dictionary else J.g(e, "fz"))) else "Not yet frenzied")
		pass
	if (K is String and K == "skirm"):
		return ("Stepped back" if J.t((e.get("back") if e is Dictionary else J.g(e, "back"))) else "Steps back below half HP")
		pass
	return ""

static func kitChip(e = null):
	var K = kitOf(e)
	if (not (K is Array or K is Dictionary or (K and K == K)) or not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		return ""
		pass
	var lv = L_GameGateRules.knowLv(e)
	if J.lt(lv, 1.0):
		return (" &middot; <span class=\"kit unk\" title=\"It has a kit you have not learned. Study its kind to read it.\">Kit ?</span>" + J.s(kit2Chip(e)))
		pass
	var st = (kitState(e) if J.ge(lv, 2.0) else "")
	var tip = (J.s(J.g(J.gi(KITS, K), "rule")) + ((" Answer: " + J.s(J.g(J.gi(KITS, K), "ans"))) if J.ge(lv, 4.0) else ""))
	return (((((((" &middot; <span class=\"kit\" title=\"" + J.s(tip)) + "\">") + J.s((L_FxCues.kitGlyph(K) if J.eq(J.typeof_(J.fv(L_FxCues.kitGlyph)), "function") else ""))) + J.s(J.g(J.gi(KITS, K), "name"))) + "</span>") + (((" <span class=\"kit-st\">" + J.s(st)) + "</span>") if (st is Array or st is Dictionary or (st and st == st)) else "")) + J.s(kit2Chip(e)))

static func kit2Chip(e = null):
	return (((((" &middot; <span class=\"kit kit2\" title=\"Kits Plus: " + J.s(J.g(J.gi(KITS, (e.get("kit2") if e is Dictionary else J.g(e, "kit2"))), "rule"))) + "\">+ ") + J.s(J.g(J.gi(KITS, (e.get("kit2") if e is Dictionary else J.g(e, "kit2"))), "name"))) + "</span>") if (J.t((e.get("kit2") if e is Dictionary else J.g(e, "kit2"))) and J.t(J.gi(KITS, (e.get("kit2") if e is Dictionary else J.g(e, "kit2"))))) else "")

static func echoV(m = null, k = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p")):
		return 0.0
		pass
	var v = (1.0 if (J.t(L_GameSkillsMarket.hasTrait(m, "undone")) and J.eq(J.gi(KIT_OF, (m.get("kind") if m is Dictionary else J.g(m, "kind"))), k)) else 0.0)
	if (J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) and J.eq(J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k"), k)):
		v = J.m_max_v([v, L_GameArmy.charmV((m.get("charm") if m is Dictionary else J.g(m, "charm")))])
		pass
	if J.t(L_GameWorkshop.consEchoK(m, k)):
		v = J.m_max_v([v, 1.0])
		pass
	else:
		if not (v is Array or v is Dictionary or (v and v == v)):
			v = L_GameWorkshop.crownV(m, k)
			pass
	v = J.m_max_v([v, L_GameGarden.graftV(m, k)])
	return v

static func echoKits(m = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p")):
		return []
		pass
	var o = []
	if (J.t(L_GameSkillsMarket.hasTrait(m, "undone")) and J.t(J.gi(KIT_OF, (m.get("kind") if m is Dictionary else J.g(m, "kind"))))):
		J.mc_push(o, J.gi(KIT_OF, (m.get("kind") if m is Dictionary else J.g(m, "kind"))))
		pass
	if ((J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) and J.t(J.gi(KITS, J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k")))) and not J.mc_includes(o, J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k"))):
		J.mc_push(o, J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k"))
		pass
	for k in J.iter(J.mc_concat(L_GameWorkshop.consKits(m), L_GameWorkshop.crownKits(m), L_GameGarden.graftKits(m))):
		if not J.mc_includes(o, k):
			J.mc_push(o, k)
			pass
		pass
	return o

static func echoOf(m = null):
	var _t1 = J.gi(echoKits(m), 0.0)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null)

static func echoK(m = null):
	return echoOf(m)

static func echoDmg(m = null, tg = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var k = 1.0
	var v = null
	var _t1 = echoV(m, "pack")
	v = _t1
	if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)):
		var _f2 = func(o = null):
			return (J.eq((o.get("rankI") if o is Dictionary else J.g(o, "rankI")), (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))) if J.t((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, m))) else (not J.eq(o, m)))) else (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, m))) else (not J.eq(o, m))))
		k = (J.n(k) * (1.0 + ((J.n((ECHO.get("pack") if ECHO is Dictionary else J.g(ECHO, "pack"))) * J.n(v)) * J.m_min_v([ECHO_PACK_MAX, J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))]))))
		pass
	var _t3 = echoV(m, "frenzy")
	v = _t3
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _f4 = func(o_1 = null):
			return (o_1.get("dead") if o_1 is Dictionary else J.g(o_1, "dead"))
		k = (J.n(k) * (1.0 + ((J.n((ECHO.get("frenzy") if ECHO is Dictionary else J.g(ECHO, "frenzy"))) * J.n(v)) * J.length_(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f4)))))
		pass
	var _t5 = echoV(m, "ambush")
	v = _t5
	if ((_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) and not J.t((m.get("amU") if m is Dictionary else J.g(m, "amU")))):
		if m is Dictionary: m["amU"] = 1.0
		else: J.sk(m, "amU", 1.0)
		k = (J.n(k) * (1.0 + (J.n((ECHO.get("ambush") if ECHO is Dictionary else J.g(ECHO, "ambush"))) * J.n(v))))
		pass
	var _f6 = func(o_2 = null):
		return (J.gt((o_2.get("hp") if o_2 is Dictionary else J.g(o_2, "hp")), 0.0) if J.t((not J.eq(o_2, m))) else (not J.eq(o_2, m)))
	var _f7 = func(o_3 = null):
		return echoV(o_3, "banner")
	var b = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f6), _f7))]))
	if (b is Array or b is Dictionary or (b and b == b)):
		k = (J.n(k) * (1.0 + (J.n((ECHO.get("banner") if ECHO is Dictionary else J.g(ECHO, "banner"))) * J.n(b))))
		pass
	if ((tg is Array or tg is Dictionary or (tg and tg == tg)) and J.ge((tg.get("mkd") if tg is Dictionary else J.g(tg, "mkd")), (r.get("turn") if r is Dictionary else J.g(r, "turn")))):
		k = (J.n(k) * (1.0 + (J.n((ECHO.get("marker") if ECHO is Dictionary else J.g(ECHO, "marker"))) * J.n(((tg.get("mkv") if tg is Dictionary else J.g(tg, "mkv")) if J.t((tg.get("mkv") if tg is Dictionary else J.g(tg, "mkv"))) else 1.0)))))
		pass
	return k

static func echoHit(m = null, tg = null):
	var x = ""
	var v = null
	var _t1 = echoV(m, "marker")
	v = _t1
	if (((_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) and not J.t((m.get("mkU") if m is Dictionary else J.g(m, "mkU")))) and J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)):
		if m is Dictionary: m["mkU"] = 1.0
		else: J.sk(m, "mkU", 1.0)
		if tg is Dictionary: tg["mkd"] = J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0)
		else: J.sk(tg, "mkd", J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0))
		if tg is Dictionary: tg["mkv"] = v
		else: J.sk(tg, "mkv", v)
		x = (J.s(x) + " and marks it")
		pass
	var _t2 = echoV(m, "thief")
	v = _t2
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var g = J.m_round((J.n((ECHO.get("thief") if ECHO is Dictionary else J.g(ECHO, "thief"))) * J.n(v)))
		J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", J.m_min_v([L_GamePlayer.pMana(), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), g)]))
		pass
	var _t3 = echoV(m, "sapper")
	v = _t3
	if ((_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) and J.gt((tg.get("shield") if tg is Dictionary else J.g(tg, "shield")), 0.0)):
		var s = J.m_round((J.n((tg.get("shield") if tg is Dictionary else J.g(tg, "shield"))) * J.m_min_v([1.0, (J.n((ECHO.get("sapper") if ECHO is Dictionary else J.g(ECHO, "sapper"))) * J.n(v))])))
		var _o4 = tg
		var _t5 = (J.n((_o4.get("shield") if _o4 is Dictionary else J.g(_o4, "shield"))) - J.n(s))
		if _o4 is Dictionary: _o4["shield"] = _t5
		else: J.sk(_o4, "shield", _t5)
		if (s is Array or s is Dictionary or (s and s == s)):
			x = (J.s(x) + ((" and tears " + J.s(s)) + " shield off"))
			pass
		pass
	var _t6 = echoV(m, "hexer")
	v = _t6
	if ((_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) and J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)):
		if m is Dictionary: m["hxN"] = J.add(((m.get("hxN") if m is Dictionary else J.g(m, "hxN")) if J.t((m.get("hxN") if m is Dictionary else J.g(m, "hxN"))) else 0.0), 1.0)
		else: J.sk(m, "hxN", J.add(((m.get("hxN") if m is Dictionary else J.g(m, "hxN")) if J.t((m.get("hxN") if m is Dictionary else J.g(m, "hxN"))) else 0.0), 1.0))
		if J.ge((m.get("hxN") if m is Dictionary else J.g(m, "hxN")), J.m_max_v([1.0, J.m_round(J.div(J.n((ECHO.get("hexer") if ECHO is Dictionary else J.g(ECHO, "hexer"))), J.n(v)))])):
			if m is Dictionary: m["hxN"] = 0.0
			else: J.sk(m, "hxN", 0.0)
			if J.t(L_GameGateRules.addSt(tg, "hexed", 2.0)):
				x = (J.s(x) + " and hexes it")
				pass
			pass
		pass
	return x

static func echoDr(a = null, d = null):
	var v = null
	var _t1 = echoV(a, "stance")
	v = _t1
	if (((_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.mod(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0), 0.0)):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.m_min_v([0.6, (J.n((ECHO.get("stance") if ECHO is Dictionary else J.g(ECHO, "stance"))) * J.n(v))]))))])
		pass
	var _t2 = echoV(a, "skirm")
	v = _t2
	if ((_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) and J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), (J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(ECHO_SKIRM_AT)))):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.m_min_v([0.6, (J.n((ECHO.get("skirm") if ECHO is Dictionary else J.g(ECHO, "skirm"))) * J.n(v))]))))])
		pass
	var _t3 = echoV(a, "burrow")
	v = _t3
	if (((_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0)):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.m_min_v([0.75, (J.n((ECHO.get("burrow") if ECHO is Dictionary else J.g(ECHO, "burrow"))) * J.n(v))]))))])
		pass
	return d

static func echoThorns(e = null, tg = null, d = null):
	var v = echoV(tg, "thorns")
	if ((not (v is Array or v is Dictionary or (v and v == v)) or not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) or not (J.t(J.gi(L_GameGateRules.MELEE, (e.get("role") if e is Dictionary else J.g(e, "role")))) or J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))))):
		return ""
		pass
	var t = J.m_max_v([1.0, J.m_round(((J.n(d) * J.n((ECHO.get("thorns") if ECHO is Dictionary else J.g(ECHO, "thorns")))) * J.n(v)))])
	L_GameRuns.hurtFoe(e, t, "phys")
	return ((", " + J.s(t)) + " bitten back")

static func echoCall(a = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((not (r is Array or r is Dictionary or (r and r == r)) or J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) or J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) or J.eq((r.get("gcR") if r is Dictionary else J.g(r, "gcR")), (r.get("room") if r is Dictionary else J.g(r, "room")))):
		return false
		pass
	var _f1 = func(o = null):
		return (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, a))) else (not J.eq(o, a)))
	var _f2 = func(o_1 = null):
		return echoV(o_1, "call")
	var v = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f2))]))
	if not (v is Array or v is Dictionary or (v and v == v)):
		return false
		pass
	if r is Dictionary: r["gcR"] = (r.get("room") if r is Dictionary else J.g(r, "room"))
	else: J.sk(r, "gcR", (r.get("room") if r is Dictionary else J.g(r, "room")))
	if a is Dictionary: a["hp"] = J.m_max_v([1.0, J.m_round(((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n((ECHO.get("call") if ECHO is Dictionary else J.g(ECHO, "call")))) * J.n(v)))])
	else: J.sk(a, "hp", J.m_max_v([1.0, J.m_round(((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n((ECHO.get("call") if ECHO is Dictionary else J.g(ECHO, "call")))) * J.n(v)))]))
	J.fcall(L_GameRuns.log_, [(((J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " is called back up at ") + J.s((a.get("hp") if a is Dictionary else J.g(a, "hp")))) + " HP by a gravecaller's echo."), "ok"])
	return true

static func echoBomb(a = null):
	var v = echoV(a, "bomb")
	if ((not (v is Array or v is Dictionary or (v and v == v)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return null
		pass
	var d = J.m_max_v([1.0, J.m_round(((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n((ECHO.get("bomb") if ECHO is Dictionary else J.g(ECHO, "bomb")))) * J.n(v)))])
	for o in J.iter(L_GameRuns.liveFoes()):
		L_GameRuns.hurtFoe(o, d, "fire")
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " bursts as it falls: ") + J.s(d)) + " fire on every foe."), "ok"])

static func echoTurn():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if not J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			continue
			pass
		var v = echoV(m, "purify")
		if ((v is Array or v is Dictionary or (v and v == v)) and J.t((m.get("st") if m is Dictionary else J.g(m, "st")))):
			var _f1 = func(x = null):
				return J.gt(J.gi((m.get("st") if m is Dictionary else J.g(m, "st")), x), 0.0)
			var k = J.mc_find(J.call_static("Object", "keys", [(m.get("st") if m is Dictionary else J.g(m, "st"))]), _f1)
			if (k is Array or k is Dictionary or (k and k == k)):
				J.del((m.get("st") if m is Dictionary else J.g(m, "st")), k)
				pass
			pass
		pass
	if (not J.eq(J.mod((r.get("turn") if r is Dictionary else J.g(r, "turn")), 2.0), 0.0)):
		return null
		pass
	for m_1 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		var v_1 = echoV(m_1, "shield")
		if (not J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0) or not (v_1 is Array or v_1 is Dictionary or (v_1 and v_1 == v_1))):
			continue
			pass
		var _f2 = func(o = null):
			return J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0)
		var _f3 = func(a = null, b = null):
			return (J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
		var t = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2), _f3), 0.0)
		if not (t is Array or t is Dictionary or (t and t == t)):
			continue
			pass
		if t is Dictionary: t["mw"] = J.m_min_v([J.m_round((J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 0.3)), J.add(((t.get("mw") if t is Dictionary else J.g(t, "mw")) if J.t((t.get("mw") if t is Dictionary else J.g(t, "mw"))) else 0.0), J.m_round(((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n((ECHO.get("shield") if ECHO is Dictionary else J.g(ECHO, "shield")))) * J.n(v_1))))])
		else: J.sk(t, "mw", J.m_min_v([J.m_round((J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 0.3)), J.add(((t.get("mw") if t is Dictionary else J.g(t, "mw")) if J.t((t.get("mw") if t is Dictionary else J.g(t, "mw"))) else 0.0), J.m_round(((J.n((m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp"))) * J.n((ECHO.get("shield") if ECHO is Dictionary else J.g(ECHO, "shield")))) * J.n(v_1))))]))
		pass

static func echoRoom():
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		J.del(m, "mkU")
		J.del(m, "amU")
		pass
	L_GameArmy.mfRoom()

static func echoTxt(k = null):
	return ("" if not (k is Array or k is Dictionary or (k and k == k)) else J.gi({"shield": "Every second turn it wards your most hurt minion for 9% of its own max HP.", "pack": "+6% damage for every other minion of its gate in your army, up to +18%.", "stance": "Takes 30% less damage every other turn.", "thorns": "Reflects 9% of melee damage it takes.", "frenzy": "+9% damage for every foe fallen this fight.", "banner": "Your other minions deal 6% more while it stands.", "marker": "Its first hit each fight marks the target: your minions deal 15% more to it for 2 turns.", "call": "Once a room, the first of your minions to fall gets up at 25% HP.", "ambush": "Its first blow each fight deals 30% more.", "thief": "Each of its hits gives you 1 mana.", "bomb": "When it falls it bursts for 30% of its max HP as fire on every foe.", "sapper": "Its hits tear half of a foe's shield away.", "skirm": "Below 30% HP it takes 30% less damage.", "hexer": "Every third hit hexes the target for 2 turns.", "purify": "At the end of each turn it sheds one condition.", "burrow": "Takes 50% less damage on the first turn of each fight."}, k))

static func sweepOk(di = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = ((not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), di)))) if J.t((J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = (J.ge(L_GamePlayer.T_(("clrN" + J.s(di))), SWEEP_CLEARS) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not J.t(L_GameGateRules.heatOf(di))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t(L_GameGateRules.gateMod(di))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.add(L_GameData.gateRec(di), SWEEP_LV)) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _t7 = ((not J.t(L_GameRivalTrials.rivalHere(di))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	return (L_GameMap.mapCan(L_GameMap.gateNode(di)) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)

static func sweep(di = null):
	if not J.t(sweepOk(di)):
		return false
		pass
	L_GameBrew.PREP_SKIP = true
	var _xs1 = J.exc_save()
	L_GameRuns.startRun(di)
	pass
	L_GameBrew.PREP_SKIP = false
	J.exc_restore(_xs1)
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if r is Dictionary: r["sweep"] = 1.0
	else: J.sk(r, "sweep", 1.0)
	if r is Dictionary: r["hurt"] = true
	else: J.sk(r, "hurt", true)
	if r is Dictionary: r["swSp"] = []
	else: J.sk(r, "swSp", [])
	L_GamePlayer.tally("sweeps")
	var guard_ = 0.0
	var _first2 = true
	while true:
		if not _first2:
			guard_ = J.n(guard_) + 1.0
			pass
		_first2 = false
		if not (J.lt(guard_, 20.0)):
			break
		var _f3 = func(e = null):
			return ((e.get("secret") if e is Dictionary else J.g(e, "secret")) if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) else (e.get("rival") if e is Dictionary else J.g(e, "rival")))
		if J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f3):
			if r is Dictionary: r["sweepStop"] = 1.0
			else: J.sk(r, "sweepStop", 1.0)
			J.del(r, "sweep")
			var _f4 = func(e_1 = null):
				return ((e_1.get("secret") if e_1 is Dictionary else J.g(e_1, "secret")) if J.t((e_1.get("secret") if e_1 is Dictionary else J.g(e_1, "secret"))) else (e_1.get("rival") if e_1 is Dictionary else J.g(e_1, "rival")))
			L_GamePlayer.notify((("The sweep stops at the boss room: " + J.s(J.g(J.mc_find((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f4), "name"))) + " waits there. Fight it."), "bad")
			return true
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			var n = 0.0
			var _first5 = true
			while true:
				if not _first5:
					n = J.n(n) + 1.0
					pass
				_first5 = false
				if not ((J.lt(n, 10.0) and J.t(J.length_(L_GameRuns.liveFoes())))):
					break
				for e_2 in J.iter(L_GameRuns.liveFoes()):
					if e_2 is Dictionary: e_2["lt"] = null
					else: J.sk(e_2, "lt", null)
					if e_2 is Dictionary: e_2["hp"] = 0.0
					else: J.sk(e_2, "hp", 0.0)
					pass
				L_GameRuns.checkDeaths()
				pass
			L_GameRuns.roomWon()
			J.mcall((r.get("swSp") if r is Dictionary else J.g(r, "swSp")), "push", J.concat_all([J.to_array((r.get("spoils") if r is Dictionary else J.g(r, "spoils")))]))
			if r is Dictionary: r["spoils"] = []
			else: J.sk(r, "spoils", [])
			pass
		if r is Dictionary: r["corpses"] = []
		else: J.sk(r, "corpses", [])
		if r is Dictionary: r["event"] = null
		else: J.sk(r, "event", null)
		if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
		else: J.sk(L_GameData.S, "mode", "raise")
		if J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared"))):
			break
			pass
		var D_ = (r.get("doors") if r is Dictionary else J.g(r, "doors"))
		if not J.t(L_GameRuns.descend(("fight" if not (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)) else ("fight" if J.mc_includes(D_, "fight") else ("elite" if J.mc_includes(D_, "elite") else (D_[0] if D_ is Array and D_.size() > 0 else J.gi(D_, 0.0))))))):
			break
			pass
		pass
	if r is Dictionary: r["spoils"] = (r.get("swSp") if r is Dictionary else J.g(r, "swSp"))
	else: J.sk(r, "spoils", (r.get("swSp") if r is Dictionary else J.g(r, "swSp")))
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	return true

