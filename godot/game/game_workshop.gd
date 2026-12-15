# Translated from src/game-workshop.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameWorkshop
extends RefCounted

static var CONS_ON = null
static var CONS_TROPHIES = null
static var CONS_TROPHIES_SMITH = null
static var CONS_GOLD = null
static var CONS_DUST = null
static var CONS_REPAIR_G = null
static var CONS_REPAIR_D = null
static var CONS_REPLACE = null
static var CONS_LOW = null
static var CONS_HEART = null
static var CONS_HEART_SB = null
static var CONS_SOUL_DUST = null
static var CONS_SHARD = null
static var CONS_SHARD_K = null
static var CONS_SHARD_RIFT = null
static var CONS_L4 = null
static var CONS_SIEGE = null
static var CONS_HEAD_TRAIT = null
static var CONS_SLOTS = null
static var CONS_SLOT_NAME = null
static var CONS_EVO = null
static var CONS_EVO_IDS = null
static var CONS_PLATE = null
static var CONS_PLATE_MATCH = null
static var CONS_WING_AT = null
static var CONS_CROWN = null

static func _top():
	CONS_ON = true
	CONS_TROPHIES = 6.0
	CONS_TROPHIES_SMITH = 4.0
	CONS_GOLD = 1000.0
	CONS_DUST = 10.0
	CONS_REPAIR_G = 300.0
	CONS_REPAIR_D = 5.0
	CONS_REPLACE = 500.0
	CONS_LOW = 0.05
	CONS_HEART = 0.15
	CONS_HEART_SB = 0.25
	CONS_SOUL_DUST = 40.0
	CONS_SHARD = 3.0
	CONS_SHARD_K = 0.1
	CONS_SHARD_RIFT = 0.25
	CONS_L4 = 0.1
	CONS_SIEGE = 0.1
	CONS_HEAD_TRAIT = {"vanguard": "stalwart", "striker": "vicious", "mender": "warded", "reaper": "wrathful", "hexer": "hexing"}
	CONS_SLOTS = ["fr", "ar", "hd", "co"]
	CONS_SLOT_NAME = {"fr": "Frame", "ar": "Arms", "hd": "Head", "co": "Core", "h2": "Second head", "pl": "Plate", "c2": "Second core", "wg": "Wings", "cr": "Crown"}
	CONS_EVO = {"pl": 1.0, "c2": 2.0, "wg": 3.0, "cr": 4.0}
	CONS_EVO_IDS = J.call_static("Object", "keys", [CONS_EVO])
	CONS_PLATE = 0.1
	CONS_PLATE_MATCH = 0.15
	CONS_WING_AT = 0.4
	CONS_CROWN = 0.3
	var _f1 = func():
		var _t3 = J.ge(L_GamePhasesTown.blRaw("crypt"), 2.0)
		var _t4 = _t3
		if not (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
			var _t5 = (J.ge(L_GamePhasesTown.blRaw("crypt"), 1.0) if (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON)) else L_GameData.PACE_ON)
			_t4 = (J.ge(L_GamePlayer.T_("crRepelled"), L_GameData.PACE_WS_HELD) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		return _t4
	var _f6 = func(n = null):
		return ((((J.s(consCapOf(n)) + " construct") + ("s" if J.gt(consCapOf(n), 1.0) else "")) + (", repairs half price" if J.ge(n, 2.0) else "")) + (((", +" + J.s(L_GamePhasesTown.b100(CONS_L4))) + "% HP") if J.ge(n, 4.0) else ""))
	J.call_static("Object", "assign", [L_GamePhasesTown.BUILD, {"workshop": {"name": "Bone Workshop", "open": _f1, "desc": (("Sew constructs from parts: bodies from the Embalmery or trophies. Level 1 keeps one construct, level 2 two (and repairs cost half), level 4 gives them +" + J.s(L_GamePhasesTown.b100(CONS_L4))) + "% max HP, level 5 three."), "now": _f6}}])
	if L_GameTown2.SPEC is Dictionary: L_GameTown2.SPEC["workshop"] = {"3": [["Bonesmith", (((("A part takes " + J.s(CONS_TROPHIES_SMITH)) + " trophies instead of ") + J.s(CONS_TROPHIES)) + ".")], ["Flesh Sculptor", "Each body gives two parts."]], "5": [["Masterwork", "A construct may take a second head."], ["Living Steel", "Repairs cost nothing and need no day to set."]]}
	else: J.sk(L_GameTown2.SPEC, "workshop", {"3": [["Bonesmith", (((("A part takes " + J.s(CONS_TROPHIES_SMITH)) + " trophies instead of ") + J.s(CONS_TROPHIES)) + ".")], ["Flesh Sculptor", "Each body gives two parts."]], "5": [["Masterwork", "A construct may take a second head."], ["Living Steel", "Repairs cost nothing and need no day to set."]]})
	var _f7 = func():
		return (("constructs on the wall have +" + J.s(L_GamePhasesTown.b100(CONS_SIEGE))) + "% max HP")
	if L_GamePhasesTown.SIEGE_PERK is Dictionary: L_GamePhasesTown.SIEGE_PERK["workshop"] = {"t": _f7, "d": (("Constructs have +" + J.s(L_GamePhasesTown.b100(CONS_SIEGE))) + "% max HP in a siege.")}
	else: J.sk(L_GamePhasesTown.SIEGE_PERK, "workshop", {"t": _f7, "d": (("Constructs have +" + J.s(L_GamePhasesTown.b100(CONS_SIEGE))) + "% max HP in a siege.")})
	var _f8 = func():
		return J.ge(L_GamePlayer.T_("constructs"), 1.0)
	var _f9 = func():
		return J.ge(L_GamePlayer.T_("patchwork"), 1.0)
	var _f10 = func():
		return J.ge(L_GamePlayer.T_("heartCores"), 1.0)
	var _f11 = func():
		return J.ge(L_GamePlayer.T_("gatesInOne"), 1.0)
	var _f12 = func():
		return J.ge(L_GamePlayer.T_("consFull"), 1.0)
	var _f13 = func(_p0 = null):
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
	J.mc_forEach([["ws_first", "First Stitch", "Build your first construct.", _f8, {"mpow": 3.0}, 2.0], ["ws_patch", "Patchwork Army", "Own three constructs at once.", _f9, {"mpow": 5.0}, 4.0], ["ws_heart", "Heart of a King", "Build a construct around a boss heart.", _f10, {"dmgp": 3.0}, 3.0], ["ws_gates", "Every Gate in One", "Build a construct from parts of four different gates.", _f11, {"mpow": 4.0}, 4.0], ["ws_eternal", "Eternal Machine", "Fill a construct's plate, second core, wings and crown.", _f12, {"mpow": 6.0, "hpp": 3.0}, 5.0]], _f13)
	var _f14 = func():
		var _t15 = (CONS_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t16 = (J.ge(L_GamePhasesTown.blRaw("crypt"), 2.0) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)
		return ((not J.t(L_GamePhasesTown.blRaw("workshop"))) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "workshop", "t": "The Bone Workshop", "m": "With the Crypt at level 2 you can build the Bone Workshop. It sews constructs from parts: bodies kept in the Embalmery, or trophies of one kind. A construct never shatters; it breaks, and the Workshop mends it.", "when": _f14})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["workshop"] = ["sys", "town"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "workshop", ["sys", "town"])

static func evoRule(k = null):
	return ((((("Plate (Greater): a vanguard part; " + J.s(L_GamePhasesTown.b100(CONS_PLATE))) + "% less damage taken, ") + J.s(L_GamePhasesTown.b100(CONS_PLATE_MATCH))) + "% if its gate is the frame's or deeper.") if (k is String and k == "pl") else ("Second core (Elder): another core, its gift added to the first." if (k is String and k == "c2") else ((("Wings (Ancient): any part; once a room, a construct in the front row that falls under " + J.s(L_GamePhasesTown.b100(CONS_WING_AT))) + "% HP flies to the back row.") if (k is String and k == "wg") else (("Crown (Eternal): any part; the head's kit echoes on the minions beside it in the army at " + J.s(L_GamePhasesTown.b100(CONS_CROWN))) + "%."))))

static func evoOpen(m = null, k = null):
	return (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), J.gi(CONS_EVO, k)) if J.t(((not not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))

static func evoOk(k = null, v = null):
	var _t3 = null
	if (k is String and k == "c2"):
		_t3 = ((((v is String and v == "soul") or (v is String and v == "shard")) if J.t(((v is String and v == "soul") or (v is String and v == "shard"))) else J.mc_startsWith(v, "heart:")) if J.eq(J.typeof_(v), "string") else J.eq(J.typeof_(v), "string"))
	else:
		_t3 = (((not not J.t(kindInfo(v))) and J.eq(J.g(kindInfo(v), "role"), "vanguard")) if (k is String and k == "pl") else (not not J.t(kindInfo(v))))
	return _t3

static func kindInfo(name = null):
	var g = 0.0
	var _first1 = true
	while true:
		if not _first1:
			g = J.n(g) + 1.0
			pass
		_first1 = false
		if not (J.lt(g, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
			break
		var _f2 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), name)
		var m = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			return {"name": name, "role": (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "hf": ((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)) if J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))) else 1.0), "af": ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else 1.0), "g": g}
			pass
		pass
	var _f3 = func(x_1 = null):
		return J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), name)
	var t = J.mc_find(L_GameData.TW_MOBS, _f3)
	return ({"name": name, "role": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "hf": ((t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)) if J.t((t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0))) else 1.0), "af": ((t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)) if J.t((t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))) else 1.0), "g": L_GameDeep.dpTwG(), "tw": 1.0} if (t is Array or t is Dictionary or (t and t == t)) else null)

static func consOpen():
	return (J.ge(L_GamePhasesTown.bl("workshop"), 1.0) if (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON)) else CONS_ON)

static func consCapOf(n = null):
	return (3.0 if J.ge(n, 5.0) else (2.0 if J.ge(n, 2.0) else (1.0 if J.ge(n, 1.0) else 0.0)))

static func consCap():
	return consCapOf(L_GamePhasesTown.bl("workshop"))

static func consAll():
	var _f1 = func(m = null):
		return (m.get("cons") if m is Dictionary else J.g(m, "cons"))
	return J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else [])), _f1)

static func consN():
	return J.length_(consAll())

static func partsOf(k = null):
	return J.bor((J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else (L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))), 0.0)

static func partTrophies():
	var _f1 = func(n = null):
		return (J.m_ceil(J.div(J.n(n), 2.0)) if ((L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON)) and J.lt(L_GamePlayer.T_("constructs"), 1.0)) else n)
	return J.fcall(_f1, [J.add(J.add((CONS_TROPHIES_SMITH if J.t(L_GameTown2.hasSpec("workshop", 3.0, "a")) else CONS_TROPHIES), L_GameWx.wxK("workshop", "tro", 0.0)), L_GamePantheon.godPartK())])

static func partKinds():
	var _f1 = func(k = null):
		var _t2 = J.gt(partsOf(k), 0.0)
		return (kindInfo(k) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {})]), _f1)

static func armsType(I = null):
	return ((J.gi(L_GameData.GATE_HITS, (I.get("g") if I is Dictionary else J.g(I, "g"))) if J.t(J.gi(L_GameData.GATE_HITS, (I.get("g") if I is Dictionary else J.g(I, "g")))) else "phys") if J.eq((I.get("role") if I is Dictionary else J.g(I, "role")), "striker") else "phys")

static func addPart(k = null, n = null):
	if L_GameData.S is Dictionary: L_GameData.S["parts"] = ((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if (J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) and J.eq(J.typeof_((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))), "object")) else {})
	else: J.sk(L_GameData.S, "parts", ((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if (J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) and J.eq(J.typeof_((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))), "object")) else {}))
	J.si((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k, J.add(partsOf(k), n))

static func usePart(k = null):
	if J.lt(partsOf(k), 1.0):
		return false
		pass
	var _o1 = (L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k)):
		J.del((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k)
		pass
	return true

static func sewPart(name = null):
	var I = kindInfo(name)
	var key = ((("t:" if J.t((I.get("tw") if I is Dictionary else J.g(I, "tw"))) else "") + J.s(name)) if (I is Array or I is Dictionary or (I and I == I)) else I)
	var need_ = partTrophies()
	if (((not J.t(consOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (I is Array or I is Dictionary or (I and I == I))) or J.lt(J.bor(J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), key), 0.0), need_)):
		return false
		pass
	var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k2 = key
	var _t3 = (J.n(J.gi(_o1, _k2)) - J.n(need_))
	J.si(_o1, _k2, _t3)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)
		pass
	addPart(name, 1.0)
	L_GamePlayer.tally("partsSewn")
	L_GamePantheon.deedAt("workshop", "sew", need_)
	return true

static func cutPart(i = null):
	var L_ = ((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])
	var x = J.gi(L_, i)
	var I = (kindInfo(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "base")) if J.t(((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x)) else ((x.get("c") if x is Dictionary else J.g(x, "c")) if (x is Array or x is Dictionary or (x and x == x)) else x))
	if (((not J.t(consOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (I is Array or I is Dictionary or (I and I == I))) or J.t(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "boss"))):
		return false
		pass
	J.mc_splice(L_, i, 1.0)
	addPart((I.get("name") if I is Dictionary else J.g(I, "name")), (2.0 if J.t(L_GameTown2.hasSpec("workshop", 3.0, "b")) else 1.0))
	L_GamePlayer.tally("partsCut")
	return true

static func sewable():
	var _f1 = func(k = null):
		return J.mc_replace(k, _RE0, "")
	var _f2 = func(n = null, i = null, a = null):
		var _t3 = J.eq(J.mc_indexOf(a, n), i)
		var _t4 = (kindInfo(n) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return (J.ge(J.bor(J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), (("t:" if J.t(J.g(kindInfo(n), "tw")) else "") + J.s(n))), 0.0), partTrophies()) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return J.mc_filter(J.mc_map(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f2)

static func coreOpts():
	var o = []
	for _it1 in J.iter((L_GameBrew.spareHearts() if J.eq(J.typeof_(J.fv(L_GameBrew.spareHearts)), "function") else [])):
		var k = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var n = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		if (J.gt(n, 0.0) and J.t(J.gi(L_GameSkillsMarket.TROPHY, k))):
			J.mc_push(o, [J.mc_replace(k, _RE1, "heart:"), J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "name"), J.bor(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "rankI"), 0.0)])
			pass
		pass
	if J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), CONS_SOUL_DUST):
		J.mc_push(o, ["soul", "Soul core", null])
		pass
	if J.ge(L_GameRift.riftShards(), CONS_SHARD):
		J.mc_push(o, ["shard", "Rift core", null])
		pass
	return o

static func coreName(c = null):
	return ("" if not (c is Array or c is Dictionary or (c and c == c)) else ("Soul core" if (c is String and c == "soul") else ("Rift core" if (c is String and c == "shard") else ((J.g(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.mc_slice(c, 6.0)))), "name") if J.t(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.mc_slice(c, 6.0))))) else "A heart") if J.mc_startsWith(c, "heart:") else ""))))

static func coreGate(c = null, fg = null):
	return (J.bor(J.g(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.mc_slice(c, 6.0)))), "rankI"), 0.0) if (((c is Array or c is Dictionary or (c and c == c)) and J.mc_startsWith(c, "heart:")) and J.t(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.mc_slice(c, 6.0)))))) else fg)

static func coreSecret(c = null):
	var _f1 = func(B = null):
		return J.eq((B.get("name") if B is Dictionary else J.g(B, "name")), J.mc_slice(c, 6.0))
	var _t2 = (J.mc_startsWith(c, "heart:") if J.t((not not (c is Array or c is Dictionary or (c and c == c)))) else (not not (c is Array or c is Dictionary or (c and c == c))))
	return (J.mc_some(L_GameData.SECRET, _f1) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func payCore(c = null):
	if (c is String and c == "soul"):
		if J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), CONS_SOUL_DUST):
			return false
			pass
		var _o1 = L_GameData.S
		var _t2 = (J.n((_o1.get("dust") if _o1 is Dictionary else J.g(_o1, "dust"))) - J.n(CONS_SOUL_DUST))
		if _o1 is Dictionary: _o1["dust"] = _t2
		else: J.sk(_o1, "dust", _t2)
		return true
		pass
	if (c is String and c == "shard"):
		if J.lt(L_GameRift.riftShards(), CONS_SHARD):
			return false
			pass
		var _o3 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
		var _t4 = (J.n((_o3.get("shards") if _o3 is Dictionary else J.g(_o3, "shards"))) - J.n(CONS_SHARD))
		if _o3 is Dictionary: _o3["shards"] = _t4
		else: J.sk(_o3, "shards", _t4)
		return true
		pass
	if ((c is Array or c is Dictionary or (c and c == c)) and J.mc_startsWith(c, "heart:")):
		var k = ("b:" + J.s(J.mc_slice(c, 6.0)))
		var _f5 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), k)
		var _t6 = J.mc_find(L_GameBrew.spareHearts(), _f5)
		var sp = J.bor(J.gi((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else []), 1.0), 0.0)
		if J.lt(sp, 1.0):
			return false
			pass
		var _o7 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
		var _k8 = k
		var _t9 = J.n(J.gi(_o7, _k8))
		J.si(_o7, _k8, _t9 + -1.0)
		if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
			J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
			pass
		return true
		pass
	return false

static func consTier(c = null):
	var f = kindInfo((c.get("fr") if c is Dictionary else J.g(c, "fr")))
	var a = kindInfo((c.get("ar") if c is Dictionary else J.g(c, "ar")))
	var h = kindInfo((c.get("hd") if c is Dictionary else J.g(c, "hd")))
	if ((not (f is Array or f is Dictionary or (f and f == f)) or not (a is Array or a is Dictionary or (a and a == a))) or not (h is Array or h is Dictionary or (h and h == h))):
		return null
		pass
	var fg = (f.get("g") if f is Dictionary else J.g(f, "g"))
	return {"t": fg, "avg": J.div(J.n(J.add(J.add(J.add(fg, (a.get("g") if a is Dictionary else J.g(a, "g"))), (h.get("g") if h is Dictionary else J.g(h, "g"))), coreGate((c.get("co") if c is Dictionary else J.g(c, "co")), fg))), 4.0)}

static func consApply(m = null):
	var c = (m.get("cons") if m is Dictionary else J.g(m, "cons"))
	var f = kindInfo((c.get("fr") if c is Dictionary else J.g(c, "fr")))
	var a = kindInfo((c.get("ar") if c is Dictionary else J.g(c, "ar")))
	var h = kindInfo((c.get("hd") if c is Dictionary else J.g(c, "hd")))
	var T_ = consTier(c)
	if (((not (f is Array or f is Dictionary or (f and f == f)) or not (a is Array or a is Dictionary or (a and a == a))) or not (h is Array or h is Dictionary or (h and h == h))) or not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_))):
		return m
		pass
	var k = (1.0 - (J.n(CONS_LOW) * J.m_max_v([0.0, (J.n((T_.get("t") if T_ is Dictionary else J.g(T_, "t"))) - J.n((T_.get("avg") if T_ is Dictionary else J.g(T_, "avg"))))])))
	if m is Dictionary: m["role"] = (f.get("role") if f is Dictionary else J.g(f, "role"))
	else: J.sk(m, "role", (f.get("role") if f is Dictionary else J.g(f, "role")))
	if m is Dictionary: m["rankI"] = (T_.get("t") if T_ is Dictionary else J.g(T_, "t"))
	else: J.sk(m, "rankI", (T_.get("t") if T_ is Dictionary else J.g(T_, "t")))
	if m is Dictionary: m["kind"] = (f.get("name") if f is Dictionary else J.g(f, "name"))
	else: J.sk(m, "kind", (f.get("name") if f is Dictionary else J.g(f, "name")))
	if m is Dictionary: m["name"] = ("Construct of " + J.s((f.get("name") if f is Dictionary else J.g(f, "name"))))
	else: J.sk(m, "name", ("Construct of " + J.s((f.get("name") if f is Dictionary else J.g(f, "name")))))
	if m is Dictionary: m["hf"] = J.div(J.m_round(((J.n((f.get("hf") if f is Dictionary else J.g(f, "hf"))) * J.n(k)) * 100.0)), 100.0)
	else: J.sk(m, "hf", J.div(J.m_round(((J.n((f.get("hf") if f is Dictionary else J.g(f, "hf"))) * J.n(k)) * 100.0)), 100.0))
	if m is Dictionary: m["af"] = J.div(J.m_round(((J.n((a.get("af") if a is Dictionary else J.g(a, "af"))) * J.n(k)) * 100.0)), 100.0)
	else: J.sk(m, "af", J.div(J.m_round(((J.n((a.get("af") if a is Dictionary else J.g(a, "af"))) * J.n(k)) * 100.0)), 100.0))
	if m is Dictionary: m["boss"] = false
	else: J.sk(m, "boss", false)
	if m is Dictionary: m["elite"] = false
	else: J.sk(m, "elite", false)
	var want = J.mc_filter(J.mc_concat([headTrait((c.get("hd") if c is Dictionary else J.g(c, "hd")))], ([headTrait((c.get("h2") if c is Dictionary else J.g(c, "h2")))] if J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))) else [])), J.builtin("Boolean"))
	var _f1 = func(t = null):
		return ((not J.t((m.get("ht") if m is Dictionary else J.g(m, "ht")))) if J.t((not J.t((m.get("ht") if m is Dictionary else J.g(m, "ht"))))) else (not J.mc_includes((m.get("ht") if m is Dictionary else J.g(m, "ht")), t)))
	if m is Dictionary: m["traits"] = J.mc_filter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f1)
	else: J.sk(m, "traits", J.mc_filter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f1))
	for t_1 in J.iter(want):
		if not J.mc_includes((m.get("traits") if m is Dictionary else J.g(m, "traits")), t_1):
			J.mc_unshift((m.get("traits") if m is Dictionary else J.g(m, "traits")), t_1)
			pass
		pass
	if m is Dictionary: m["ht"] = want
	else: J.sk(m, "ht", want)
	return m

static func headTrait(k = null):
	var I = kindInfo(k)
	return ((J.gi(CONS_HEAD_TRAIT, (I.get("role") if I is Dictionary else J.g(I, "role"))) if J.t(J.gi(CONS_HEAD_TRAIT, (I.get("role") if I is Dictionary else J.g(I, "role")))) else null) if (I is Array or I is Dictionary or (I and I == I)) else null)

static func consEchoK(m = null, k = null):
	return (not not (((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) and (J.eq(J.gi(L_GameKits.KIT_OF, J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "hd")), k) or (J.t(J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "h2")) and J.eq(J.gi(L_GameKits.KIT_OF, J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "h2")), k)))))

static func consKits(m = null):
	var _f1 = func(x = null):
		return (J.gi(L_GameKits.KIT_OF, x) if (x is Array or x is Dictionary or (x and x == x)) else x)
	var _f2 = func(x_1 = null):
		return J.gi(L_GameKits.KIT_OF, x_1)
	return (J.mc_map(J.mc_filter([J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "hd"), J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "h2")], _f1), _f2) if ((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) else [])

static func consK(m = null, k = null):
	if ((not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) or not (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON))):
		return 1.0
		pass
	var v = 1.0
	for c in J.iter([J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "co"), J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "c2")]):
		if ((c is Array or c is Dictionary or (c and c == c)) and J.mc_startsWith(c, "heart:")):
			v = (J.n(v) * J.n(J.add(1.0, (CONS_HEART_SB if J.t(coreSecret(c)) else CONS_HEART))))
			pass
		if ((k is String and k == "atk") and (c is String and c == "shard")):
			v = (J.n(v) * J.n(J.add(1.0, (CONS_SHARD_RIFT if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift"))) else CONS_SHARD_K))))
			pass
		pass
	if ((not (k is String and k == "atk")) and J.ge(L_GamePhasesTown.bl("workshop"), 4.0)):
		v = (J.n(v) * J.n(J.add(1.0, CONS_L4)))
		pass
	if (((not (k is String and k == "atk")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		v = (J.n(v) * J.n(J.add(1.0, CONS_SIEGE)))
		pass
	return v

static func consType(m = null):
	var _f1 = func(I = null):
		return (armsType(I) if (I is Array or I is Dictionary or (I and I == I)) else null)
	return (J.fcall(_f1, [kindInfo(J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "ar"))]) if (((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) and (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON))) else null)

static func consKill(m = null):
	if ((((not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) or ((not J.eq(J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "co"), "soul")) and (not J.eq(J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "c2"), "soul")))) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		return null
		pass
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "csl", (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "csl") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "csl")) else {}))
	if J.eq(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "csl"), (m.get("uid") if m is Dictionary else J.g(m, "uid"))), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room")):
		return null
		pass
	J.si(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "csl"), (m.get("uid") if m is Dictionary else J.g(m, "uid")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"))
	if J.t(L_GamePhasesTown.gainSoul()):
		J.fcall(L_GameRuns.log_, [(J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + "'s Soul core takes a Soul from the kill."), "ok"])
		pass

static func consDr(a = null, d = null):
	var c = ((a.get("cons") if a is Dictionary else J.g(a, "cons")) if (a is Array or a is Dictionary or (a and a == a)) else a)
	if ((not (c is Array or c is Dictionary or (c and c == c)) or not J.t((c.get("pl") if c is Dictionary else J.g(c, "pl")))) or not (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON))):
		return d
		pass
	var P_ = kindInfo((c.get("pl") if c is Dictionary else J.g(c, "pl")))
	var F = kindInfo((c.get("fr") if c is Dictionary else J.g(c, "fr")))
	return J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.n((CONS_PLATE_MATCH if (((P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) and (F is Array or F is Dictionary or (F and F == F))) and J.ge((P_.get("g") if P_ is Dictionary else J.g(P_, "g")), (F.get("g") if F is Dictionary else J.g(F, "g")))) else CONS_PLATE)))))])

static func consWings(a = null):
	if ((((((((not (a is Array or a is Dictionary or (a and a == a)) or not J.t((a.get("cons") if a is Dictionary else J.g(a, "cons")))) or not J.t(J.g((a.get("cons") if a is Dictionary else J.g(a, "cons")), "wg"))) or not (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON))) or J.le((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) or J.t((a.get("fly") if a is Dictionary else J.g(a, "fly")))) or J.t((a.get("flown") if a is Dictionary else J.g(a, "flown")))) or J.ge((a.get("hp") if a is Dictionary else J.g(a, "hp")), (J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(CONS_WING_AT)))) or (not J.eq(L_GameGateRules.rowOf(a), "f"))):
		return null
		pass
	if a is Dictionary: a["fly"] = "b"
	else: J.sk(a, "fly", "b")
	if a is Dictionary: a["flown"] = 1.0
	else: J.sk(a, "flown", 1.0)
	if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
		J.fcall(L_GameRuns.log_, [(J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " takes wing to the back row."), "ok"])
		pass

static func consRoom():
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if J.t((m.get("cons") if m is Dictionary else J.g(m, "cons"))):
			J.del(m, "fly")
			J.del(m, "flown")
			pass
		pass

static func crownV(m = null, k = null):
	if ((not (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or ((J.t((m.get("cons") if m is Dictionary else J.g(m, "cons"))) and J.t(J.g((m.get("cons") if m is Dictionary else J.g(m, "cons")), "cr"))) and J.t(consEchoK(m, k)))):
		return 0.0
		pass
	var i = J.mc_indexOf((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
	if J.lt(i, 0.0):
		return 0.0
		pass
	var _f1 = func(o = null):
		var _t2 = (J.g((o.get("cons") if o is Dictionary else J.g(o, "cons")), "cr") if J.t(((o.get("cons") if o is Dictionary else J.g(o, "cons")) if (o is Array or o is Dictionary or (o and o == o)) else o)) else ((o.get("cons") if o is Dictionary else J.g(o, "cons")) if (o is Array or o is Dictionary or (o and o == o)) else o))
		return (consEchoK(o, k) if J.t((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return (CONS_CROWN if J.mc_some([J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.n(i) - 1.0)), J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.add(i, 1.0))], _f1) else 0.0)

static func crownKits(m = null):
	if (not (CONS_ON is Array or CONS_ON is Dictionary or (CONS_ON and CONS_ON == CONS_ON)) or not (m is Array or m is Dictionary or (m and m == m))):
		return []
		pass
	var i = J.mc_indexOf((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
	if J.lt(i, 0.0):
		return []
		pass
	var o = []
	for n in J.iter([J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.n(i) - 1.0)), J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.add(i, 1.0))]):
		if (((((n is Array or n is Dictionary or (n and n == n)) and (not J.eq(n, m))) and J.t((n.get("cons") if n is Dictionary else J.g(n, "cons")))) and J.t(J.g((n.get("cons") if n is Dictionary else J.g(n, "cons")), "cr"))) and J.gt((n.get("hp") if n is Dictionary else J.g(n, "hp")), 0.0)):
			for k in J.iter(consKits(n)):
				if not J.mc_includes(o, k):
					J.mc_push(o, k)
					pass
				pass
			pass
		pass
	return o

static func consCost(c = null):
	var T_ = consTier(c)
	return ({"g": J.m_round((((J.n(CONS_GOLD) * J.n(J.add((T_.get("t") if T_ is Dictionary else J.g(T_, "t")), 1.0))) * J.n((L_GameCollection.inscTown() if J.t(L_GameCollection.inscOn("town")) else 1.0))) * J.n(L_GameMarks.mkConsG()))), "d": (J.n(CONS_DUST) * J.n(J.add((T_.get("t") if T_ is Dictionary else J.g(T_, "t")), 1.0)))} if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else null)

static func consWhy(c = null):
	if not J.t(consOpen()):
		return "Build the Bone Workshop first."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if ((((not (c is Array or c is Dictionary or (c and c == c)) or not J.t((c.get("fr") if c is Dictionary else J.g(c, "fr")))) or not J.t((c.get("ar") if c is Dictionary else J.g(c, "ar")))) or not J.t((c.get("hd") if c is Dictionary else J.g(c, "hd")))) or not J.t((c.get("co") if c is Dictionary else J.g(c, "co")))):
		return "Fill all four slots."
		pass
	if J.ge(consN(), consCap()):
		return (((("The Workshop keeps " + J.s(consCap())) + " construct") + ("s" if J.gt(consCap(), 1.0) else "")) + " at once.")
		pass
	var need_ = {}
	for k in J.iter(J.mc_concat([(c.get("fr") if c is Dictionary else J.g(c, "fr")), (c.get("ar") if c is Dictionary else J.g(c, "ar")), (c.get("hd") if c is Dictionary else J.g(c, "hd"))], ([(c.get("h2") if c is Dictionary else J.g(c, "h2"))] if J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))) else []))):
		J.si(need_, k, J.add((J.gi(need_, k) if J.t(J.gi(need_, k)) else 0.0), 1.0))
		pass
	for k_1 in J.keys(need_):
		if J.lt(partsOf(k_1), J.gi(need_, k_1)):
			return (("Not enough parts of " + J.s(k_1)) + ".")
			pass
		pass
	if (J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))) and not J.t(L_GameTown2.hasSpec("workshop", 5.0, "a"))):
		return "A second head needs the Masterwork."
		pass
	var _f1 = func(o = null):
		return J.eq((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), (c.get("co") if c is Dictionary else J.g(c, "co")))
	if not J.mc_some(coreOpts(), _f1):
		return "That core is not at hand."
		pass
	var p = consCost(c)
	if J.lt(J.g(L_GameData.S, "gold"), (p.get("g") if p is Dictionary else J.g(p, "g"))):
		return (("Needs " + J.s((p.get("g") if p is Dictionary else J.g(p, "g")))) + " gold.")
		pass
	if J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), J.add((p.get("d") if p is Dictionary else J.g(p, "d")), (CONS_SOUL_DUST if J.eq((c.get("co") if c is Dictionary else J.g(c, "co")), "soul") else 0.0))):
		return (("Needs " + J.s(J.add((p.get("d") if p is Dictionary else J.g(p, "d")), (CONS_SOUL_DUST if J.eq((c.get("co") if c is Dictionary else J.g(c, "co")), "soul") else 0.0)))) + " bone dust.")
		pass
	if (J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) and not J.t(L_GamePhasesTown.reserveRoom())):
		return "Your army and the Reserve are full."
		pass
	if J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0):
		return "It takes a watch."
		pass
	return ""

static func consPreview(c = null):
	var m = {"uid": (-1.0), "armed": false, "eq": null, "nick": "Construct", "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "xp": 0.0, "stage": 0.0, "traits": [], "hp": 1.0, "maxHp": null, "atk": 0.0, "cons": J.call_static("Object", "assign", [{}, c])}
	consApply(m)
	if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
	else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	return m

static func buildCons(c = null):
	if J.t(consWhy(c)):
		return null
		pass
	var p = consCost(c)
	for k in J.iter(J.mc_concat([(c.get("fr") if c is Dictionary else J.g(c, "fr")), (c.get("ar") if c is Dictionary else J.g(c, "ar")), (c.get("hd") if c is Dictionary else J.g(c, "hd"))], ([(c.get("h2") if c is Dictionary else J.g(c, "h2"))] if J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))) else []))):
		usePart(k)
		pass
	payCore((c.get("co") if c is Dictionary else J.g(c, "co")))
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n((p.get("g") if p is Dictionary else J.g(p, "g"))))
	J.sk_acc(_o1, "gold", _t2)
	var _o3 = L_GameData.S
	var _t4 = (J.n((_o3.get("dust") if _o3 is Dictionary else J.g(_o3, "dust"))) - J.n((p.get("d") if p is Dictionary else J.g(p, "d"))))
	if _o3 is Dictionary: _o3["dust"] = _t4
	else: J.sk(_o3, "dust", _t4)
	var _o5 = L_GameData.S
	var _t6 = J.n((_o5.get("watches") if _o5 is Dictionary else J.g(_o5, "watches")))
	if _o5 is Dictionary: _o5["watches"] = _t6 + -1.0
	else: J.sk(_o5, "watches", _t6 + -1.0)
	var _o7 = L_GameData.S
	var _t8 = J.n((_o7.get("uid") if _o7 is Dictionary else J.g(_o7, "uid")))
	if _o7 is Dictionary: _o7["uid"] = _t8 + 1.0
	else: J.sk(_o7, "uid", _t8 + 1.0)
	var m = {"uid": (_t8 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "xp": 0.0, "stage": 0.0, "traits": [], "hp": 1.0, "maxHp": null, "atk": 0.0, "cons": {"fr": (c.get("fr") if c is Dictionary else J.g(c, "fr")), "ar": (c.get("ar") if c is Dictionary else J.g(c, "ar")), "hd": (c.get("hd") if c is Dictionary else J.g(c, "hd")), "co": (c.get("co") if c is Dictionary else J.g(c, "co"))}}
	if J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))):
		J.sk((m.get("cons") if m is Dictionary else J.g(m, "cons")), "h2", (c.get("h2") if c is Dictionary else J.g(c, "h2")))
		pass
	consApply(m)
	L_GameStory.stAdd(m, "rs", "ws")
	if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
	else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	if J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
		J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
		pass
	else:
		var _t9 = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
		if L_GameData.S is Dictionary: L_GameData.S["reserve"] = _t9
		else: J.sk(L_GameData.S, "reserve", _t9)
		J.mc_push(_t9, m)
		pass
	L_GamePlayer.tally("constructs")
	L_GamePantheon.deedAt("workshop", "build")
	var hk = kindInfo((c.get("hd") if c is Dictionary else J.g(c, "hd")))
	if ((hk is Array or hk is Dictionary or (hk and hk == hk)) and J.eq(J.gi(L_GameData.GATE_HITS, (hk.get("g") if hk is Dictionary else J.g(hk, "g"))), "frost")):
		L_GamePantheon.deedAt("workshop", "frost")
		pass
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	if J.mc_startsWith((c.get("co") if c is Dictionary else J.g(c, "co")), "heart:"):
		L_GamePlayer.tally("heartCores")
		pass
	var _f10 = func(k_1 = null):
		return J.g(kindInfo(k_1), "g")
	var _f11 = func(g = null):
		return J.ge(g, 0.0)
	if J.ge(J.g(J.new_obj("Set", [J.mc_filter(J.mc_concat(J.mc_map([(c.get("fr") if c is Dictionary else J.g(c, "fr")), (c.get("ar") if c is Dictionary else J.g(c, "ar")), (c.get("hd") if c is Dictionary else J.g(c, "hd"))], _f10), [coreGate((c.get("co") if c is Dictionary else J.g(c, "co")), (-1.0))]), _f11)]), "size"), 4.0):
		L_GamePlayer.tally("gatesInOne")
		pass
	if J.ge(consN(), 3.0):
		L_GamePlayer.tally("patchwork")
		pass
	J.fcall(L_Scenes.sfx, ["raise"])
	L_GamePlayer.moment((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " is sewn together"), "ok")
	L_GamePlayer.notify((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + ", a construct of ") + J.s((c.get("fr") if c is Dictionary else J.g(c, "fr")))) + ", stands up in the Workshop."), "ok")
	if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0):
		L_GamePlayer.endDay()
		pass
	return m

static func consBreak(m = null, r = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))):
		return false
		pass
	var _f1 = func(x = null):
		return (not J.eq(x, m))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
	if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))):
		var _f2 = func(x_1 = null):
			return (not J.eq(x_1, m))
		if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2)
		else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f2))
		pass
	L_GameFaithStory.bondsClean()
	if m is Dictionary: m["hp"] = 0.0
	else: J.sk(m, "hp", 0.0)
	if m is Dictionary: m["broken"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(m, "broken", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var _t3 = ((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.call_static("Array", "isArray", [(L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))]) else [])
	if L_GameData.S is Dictionary: L_GameData.S["broken"] = _t3
	else: J.sk(L_GameData.S, "broken", _t3)
	J.mc_push(_t3, m)
	L_GamePlayer.tally("consBroken")
	if (r is Array or r is Dictionary or (r and r == r)):
		L_GamePantheon.deedAt("workshop", "broken")
		pass
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " breaks apart. The Workshop can mend it."), "c": "bad"})
		pass
	return true

static func consRepairCost(m = null):
	if J.t(L_GameTown2.hasSpec("workshop", 5.0, "b")):
		return {"g": 0.0, "d": 0.0}
		pass
	var t = (J.bor((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), 0.0) + 1.0)
	var h = (0.5 if J.ge(L_GamePhasesTown.bl("workshop"), 2.0) else 1.0)
	return {"g": J.m_round(((J.n(CONS_REPAIR_G) * J.n(t)) * J.n(h))), "d": J.m_round(((J.n(CONS_REPAIR_D) * J.n(t)) * J.n(h)))}

static func consRepairReady(m = null):
	var _t2 = (((m.get("broken") if m is Dictionary else J.g(m, "broken")) != null) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = L_GameTown2.hasSpec("workshop", 5.0, "b")
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.lt((m.get("broken") if m is Dictionary else J.g(m, "broken")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
	return _t2

static func repairCons(uid = null, ore = null):
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else []), _f1)
	if ((not (m is Array or m is Dictionary or (m and m == m)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(consRepairReady(m))):
		return false
		pass
	var c = J.call_static("Object", "assign", [{}, consRepairCost(m)])
	if (ore is Array or ore is Dictionary or (ore and ore == ore)):
		if not J.t(L_GamePurse.psPlateCan(m)):
			return false
			pass
		if c is Dictionary: c["g"] = 0.0
		else: J.sk(c, "g", 0.0)
		pass
	if (J.lt(J.g(L_GameData.S, "gold"), (c.get("g") if c is Dictionary else J.g(c, "g"))) or J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d")))):
		return false
		pass
	var toArmy_ = J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())
	if (not (toArmy_ is Array or toArmy_ is Dictionary or (toArmy_ and toArmy_ == toArmy_)) and not J.t(L_GamePhasesTown.reserveRoom())):
		return false
		pass
	if (ore is Array or ore is Dictionary or (ore and ore == ore)):
		var _o2 = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
		var _t3 = (J.n((_o2.get("ore") if _o2 is Dictionary else J.g(_o2, "ore"))) - J.n(L_GamePurse.PS_PLATE))
		if _o2 is Dictionary: _o2["ore"] = _t3
		else: J.sk(_o2, "ore", _t3)
		if not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")):
			J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")
			pass
		L_GamePlayer.tally("psPlates")
		L_GamePlayer.tally("psOreOut", L_GamePurse.PS_PLATE)
		pass
	var _o4 = L_GameData.S
	var _t5 = (J.n(J.g(_o4, "gold")) - J.n((c.get("g") if c is Dictionary else J.g(c, "g"))))
	J.sk_acc(_o4, "gold", _t5)
	if L_GameData.S is Dictionary: L_GameData.S["dust"] = (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c.get("d") if c is Dictionary else J.g(c, "d"))))
	else: J.sk(L_GameData.S, "dust", (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n((c.get("d") if c is Dictionary else J.g(c, "d")))))
	var _f6 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["broken"] = J.mc_filter((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")), _f6)
	else: J.sk(L_GameData.S, "broken", J.mc_filter((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")), _f6))
	J.del(m, "broken")
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	if (toArmy_ is Array or toArmy_ is Dictionary or (toArmy_ and toArmy_ == toArmy_)):
		J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
		pass
	else:
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		pass
	L_GamePlayer.tally("repairs")
	L_GamePantheon.deedAt("workshop", "repair")
	return true

static func replacePart(uid = null, slot = null, k = null):
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	if (((not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.mc_includes(J.mc_concat(["fr", "ar", "hd", "co", "h2"], CONS_EVO_IDS), slot)):
		return false
		pass
	if ((slot is String and slot == "h2") and not J.t(L_GameTown2.hasSpec("workshop", 5.0, "a"))):
		return false
		pass
	if (J.t(J.gi(CONS_EVO, slot)) and (not J.t(evoOpen(m, slot)) or not J.t(evoOk(slot, k)))):
		return false
		pass
	var T_ = consTier((m.get("cons") if m is Dictionary else J.g(m, "cons")))
	var g = (J.n(CONS_REPLACE) * J.n(J.add(((T_.get("t") if T_ is Dictionary else J.g(T_, "t")) if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else 0.0), 1.0)))
	if J.lt(J.g(L_GameData.S, "gold"), g):
		return false
		pass
	if ((slot is String and slot == "co") or (slot is String and slot == "c2")):
		var _f2 = func(o = null):
			return J.eq((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), k)
		if (not J.mc_some(coreOpts(), _f2) or not J.t(payCore(k))):
			return false
			pass
		pass
	else:
		if (not J.t(kindInfo(k)) or not J.t(usePart(k))):
			return false
			pass
		pass
	var fresh = ((not J.t(J.gi((m.get("cons") if m is Dictionary else J.g(m, "cons")), slot))) if J.t(J.gi(CONS_EVO, slot)) else J.gi(CONS_EVO, slot))
	var _o3 = L_GameData.S
	var _t4 = (J.n(J.g(_o3, "gold")) - J.n(g))
	J.sk_acc(_o3, "gold", _t4)
	J.si((m.get("cons") if m is Dictionary else J.g(m, "cons")), slot, k)
	L_GameStory.stAdd(m, "cp", slot)
	consApply(m)
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
	else: J.sk(m, "hp", J.m_min_v([(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))]))
	L_GamePlayer.tally(("evoSlots" if (fresh is Array or fresh is Dictionary or (fresh and fresh == fresh)) else "partsReplaced"))
	var _f5 = func(x_1 = null):
		return J.gi((m.get("cons") if m is Dictionary else J.g(m, "cons")), x_1)
	if J.mc_every(CONS_EVO_IDS, _f5):
		L_GamePlayer.tally("consFull")
		pass
	return true

static func consFix(g = null):
	var _f1 = func(m = null):
		if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))):
			return null
			pass
		var c = (m.get("cons") if m is Dictionary else J.g(m, "cons"))
		if (((((not J.eq(J.typeof_(c), "object")) or not J.t(kindInfo((c.get("fr") if c is Dictionary else J.g(c, "fr"))))) or not J.t(kindInfo((c.get("ar") if c is Dictionary else J.g(c, "ar"))))) or not J.t(kindInfo((c.get("hd") if c is Dictionary else J.g(c, "hd"))))) or (not J.eq(J.typeof_((c.get("co") if c is Dictionary else J.g(c, "co"))), "string"))):
			J.del(m, "cons")
			J.del(m, "ht")
			return null
			pass
		if m is Dictionary: m["cons"] = {"fr": (c.get("fr") if c is Dictionary else J.g(c, "fr")), "ar": (c.get("ar") if c is Dictionary else J.g(c, "ar")), "hd": (c.get("hd") if c is Dictionary else J.g(c, "hd")), "co": (c.get("co") if c is Dictionary else J.g(c, "co"))}
		else: J.sk(m, "cons", {"fr": (c.get("fr") if c is Dictionary else J.g(c, "fr")), "ar": (c.get("ar") if c is Dictionary else J.g(c, "ar")), "hd": (c.get("hd") if c is Dictionary else J.g(c, "hd")), "co": (c.get("co") if c is Dictionary else J.g(c, "co"))})
		if (J.t((c.get("h2") if c is Dictionary else J.g(c, "h2"))) and J.t(kindInfo((c.get("h2") if c is Dictionary else J.g(c, "h2"))))):
			J.sk((m.get("cons") if m is Dictionary else J.g(m, "cons")), "h2", (c.get("h2") if c is Dictionary else J.g(c, "h2")))
			pass
		for k in J.iter(CONS_EVO_IDS):
			if (J.t(J.gi(c, k)) and J.t(evoOk(k, J.gi(c, k)))):
				J.si((m.get("cons") if m is Dictionary else J.g(m, "cons")), k, J.gi(c, k))
				pass
			pass
		if not J.call_static("Array", "isArray", [(m.get("ht") if m is Dictionary else J.g(m, "ht"))]):
			J.del(m, "ht")
			pass
	var ok = _f1
	if J.has_key(g, "parts"):
		var o = {}
		if (J.t((g.get("parts") if g is Dictionary else J.g(g, "parts"))) and J.eq(J.typeof_((g.get("parts") if g is Dictionary else J.g(g, "parts"))), "object")):
			for k_1 in J.keys((g.get("parts") if g is Dictionary else J.g(g, "parts"))):
				var n = J.m_floor(J.n(J.gi((g.get("parts") if g is Dictionary else J.g(g, "parts")), k_1)))
				if (J.t(kindInfo(k_1)) and J.gt(n, 0.0)):
					J.si(o, k_1, n)
					pass
				pass
			pass
		if g is Dictionary: g["parts"] = o
		else: J.sk(g, "parts", o)
		pass
	var _f2 = func(m_1 = null):
		J.fcall(ok, [m_1])
		J.del(m_1, "broken")
	J.mc_forEach(J.mc_concat((g.get("army") if g is Dictionary else J.g(g, "army")), ((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else [])), _f2)
	if J.has_key(g, "broken"):
		var _f3 = func(m_2 = null):
			var _t4 = ((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")) if J.t((J.eq(J.typeof_(m_2), "object") if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) else m_2)) else (J.eq(J.typeof_(m_2), "object") if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) else m_2))
			var _t5 = (J.is_finite_((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
			return (J.gi(L_GameData.ROLES, (m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role"))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		if g is Dictionary: g["broken"] = J.mc_filter(((g.get("broken") if g is Dictionary else J.g(g, "broken")) if J.call_static("Array", "isArray", [(g.get("broken") if g is Dictionary else J.g(g, "broken"))]) else []), _f3)
		else: J.sk(g, "broken", J.mc_filter(((g.get("broken") if g is Dictionary else J.g(g, "broken")) if J.call_static("Array", "isArray", [(g.get("broken") if g is Dictionary else J.g(g, "broken"))]) else []), _f3))
		var _f6 = func(m_3 = null):
			J.fcall(ok, [m_3])
			if not J.is_finite_((m_3.get("broken") if m_3 is Dictionary else J.g(m_3, "broken"))):
				if m_3 is Dictionary: m_3["broken"] = 0.0
				else: J.sk(m_3, "broken", 0.0)
				pass
			if not J.call_static("Array", "isArray", [(m_3.get("traits") if m_3 is Dictionary else J.g(m_3, "traits"))]):
				if m_3 is Dictionary: m_3["traits"] = []
				else: J.sk(m_3, "traits", [])
				pass
		J.mc_forEach((g.get("broken") if g is Dictionary else J.g(g, "broken")), _f6)
		var _f7 = func(m_4 = null):
			return (m_4.get("cons") if m_4 is Dictionary else J.g(m_4, "cons"))
		if g is Dictionary: g["broken"] = J.mc_filter((g.get("broken") if g is Dictionary else J.g(g, "broken")), _f7)
		else: J.sk(g, "broken", J.mc_filter((g.get("broken") if g is Dictionary else J.g(g, "broken")), _f7))
		pass

static var _RE0 = J.re("^t:", "")
static var _RE1 = J.re("^b:", "")
