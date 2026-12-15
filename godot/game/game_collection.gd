# Translated from src/game-collection.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameCollection
extends RefCounted

static var INSC_AT = null
static var FAMS = null
static var FAM_IDS = null
static var INSC_K = null
static var FAM_LIST = null
static var FAM_OF = null
static var INSC_ON = null
static var MS_IDS = null
static var MILESTONES = null
static var HINT_AT = null
static var HINT_AT_PAGES = null
static var COS_KINDS = null
static var COS_KIND_IDS = null
static var COS = null
static var COS_ONE = null

static func _top():
	INSC_AT = [40.0, 80.0, 120.0]
	FAMS = J.data("game_collection", "FAMS")
	FAM_IDS = J.call_static("Object", "keys", [FAMS])
	INSC_K = {"gate": 0.01, "army": 0.01, "raise": 0.5, "hero": 0.01, "endless": 0.01, "town": 0.02, "faith": 0.05, "rival": 0.02, "story": 0.02, "secrets": 0.01}
	FAM_LIST = J.data("game_collection", "FAM_LIST")
	FAM_OF = {}
	for f in J.keys(FAM_LIST):
		for id in J.iter(J.mc_split(J.gi(FAM_LIST, f), " ")):
			J.si(FAM_OF, id, f)
			pass
		pass
	INSC_ON = true
	MS_IDS = ["ledger", "uq", "sets", "tro", "pages", "mem"]
	var _f1 = func():
		return L_GamePlayer.masteredN(["ledgered"])
	var _f2 = func():
		var _t3 = (J.g((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "u") if J.t((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))) else (L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")))
		return J.length_((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else []))
	var _f4 = func():
		var _f5 = func(n = null, i = null):
			return setDone(i)
		return J.length_(J.mc_filter(L_GameGateRules.SET_NAMES, _f5))
	var _f6 = func():
		var _f7 = func(k = null):
			return (J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) > 0.0)
		return J.length_(J.mc_filter(trophyKinds(), _f7))
	var _f8 = func():
		return J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0)
	var _f9 = func():
		return J.length_(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []))
	MILESTONES = {"ledger": {"name": "Bestiary Ledgered", "unit": "kinds of foe Ledgered", "steps": [10.0, 25.0, 50.0], "get": _f1, "rew": ["a cosmetic", "+1 door sight in every gate", "a cosmetic"]}, "uq": {"name": "Uniques found", "unit": "unique items ever held", "steps": [6.0, 12.0, 18.0], "get": _f2, "rew": ["a cosmetic", "Awakening costs 10% less gold", "a cosmetic"]}, "sets": {"name": "Sets completed", "unit": "sets with all 7 pieces held at once", "steps": [2.0, 4.0, 6.0], "get": _f4, "rew": ["a cosmetic", (("+1 bag row (+" + J.s(L_GameData.BAG_STEP)) + " slots)"), "a cosmetic"]}, "tro": {"name": "Trophy kinds held", "unit": "kinds of trophy held at once", "steps": [30.0, 60.0, 0.0], "get": _f6, "rew": ["a cosmetic", "one free brew a week", "a cosmetic"]}, "pages": {"name": "Pages", "unit": "torn pages found", "steps": [10.0, 20.0, 0.0], "get": _f8, "rew": ["a cosmetic", "hidden title hints from 50 titles", "a cosmetic"]}, "mem": {"name": "Memorial", "unit": "names in the Memorial", "steps": [50.0, 100.0, 200.0], "get": _f9, "rew": ["a cosmetic", "headstones cost 10% less", "a cosmetic"]}}
	HINT_AT = 100.0
	HINT_AT_PAGES = 50.0
	COS_KINDS = {"robe": "Robes", "staff": "Staff heads", "banner": "Army banners", "stage": "Night backdrops", "cover": "Ledger covers"}
	COS_KIND_IDS = J.call_static("Object", "keys", [COS_KINDS])
	COS = J.data("game_collection", "COS")
	COS_ONE = {"robe": "robe", "staff": "staff head", "banner": "banner", "stage": "night backdrop", "cover": "Ledger cover"}
	for k_1 in J.iter(COS_KIND_IDS):
		for id_1 in J.keys(J.gi(COS, k_1)):
			var _d10 = J.g(J.gi(J.gi(COS, k_1), id_1), "src")
			var w = (_d10[0] if _d10 is Array and _d10.size() > 0 else J.gi(_d10, 0.0))
			var a = (_d10[1] if _d10 is Array and _d10.size() > 1 else J.gi(_d10, 1.0))
			var b = (_d10[2] if _d10 is Array and _d10.size() > 2 else J.gi(_d10, 2.0))
			if (w is String and w == "ms"):
				J.si(J.g(J.gi(MILESTONES, a), "rew"), (J.n(b) - 1.0), cosLabel(k_1, id_1))
				pass
			pass
		pass

static func famOf(t = null):
	return (J.gi(FAM_OF, (t.get("id") if t is Dictionary else J.g(t, "id"))) if J.t(J.gi(FAM_OF, (t.get("id") if t is Dictionary else J.g(t, "id")))) else ("endless" if J.eq((t.get("grp") if t is Dictionary else J.g(t, "grp")), "Hell Tower") else ("gate" if (J.eq((t.get("grp") if t is Dictionary else J.g(t, "grp")), "Gates") or (J.eq((t.get("grp") if t is Dictionary else J.g(t, "grp")), "Curses and events") and J.mc_test(_RE0, (t.get("id") if t is Dictionary else J.g(t, "id"))))) else ("story" if J.eq((t.get("grp") if t is Dictionary else J.g(t, "grp")), "Curses and events") else "hero"))))

static func titleGate(t = null):
	var m = J.mc_exec(_RE1, (t.get("id") if t is Dictionary else J.g(t, "id")))
	return (J.n((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))) if ((m is Array or m is Dictionary or (m and m == m)) and J.lt(J.n((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))), L_GameData.GATE_N)) else null)

static func inscSlots(n = null):
	var _f1 = func(a = null):
		return J.ge((L_GamePlayer.titlesGot() if (n == null) else n), a)
	return J.length_(J.mc_filter(INSC_AT, _f1))

static func inscList():
	var _f1 = func(id = null):
		var _t2 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t(J.gi(L_GamePlayer.TITLE, id)) else J.gi(L_GamePlayer.TITLE, id))
		return (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return (J.mc_slice(J.mc_filter((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f1), 0.0, inscSlots()) if (((INSC_ON is Array or INSC_ON is Dictionary or (INSC_ON and INSC_ON == INSC_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.call_static("Array", "isArray", [(L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))])) else [])

static func inscFam(f = null):
	var _f1 = func(id = null):
		return J.eq(famOf(J.gi(L_GamePlayer.TITLE, id)), f)
	var _t2 = J.mc_find(inscList(), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func inscOn(f = null):
	return (not not J.t(inscFam(f)))

static func titleInscribe(id = null):
	var t = J.gi(L_GamePlayer.TITLE, id)
	if ((((not (t is Array or t is Dictionary or (t and t == t)) or not J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) or not J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))) or not J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
		pass
	var _f1 = func(x = null):
		return J.gi(L_GamePlayer.TITLE, x)
	if L_GameData.S is Dictionary: L_GameData.S["insc"] = (J.mc_filter((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f1) if J.call_static("Array", "isArray", [(L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))]) else [])
	else: J.sk(L_GameData.S, "insc", (J.mc_filter((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f1) if J.call_static("Array", "isArray", [(L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))]) else []))
	if J.mc_includes((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), id):
		var _f2 = func():
			var _f3 = func(x_1 = null):
				return (not J.eq(x_1, id))
			if L_GameData.S is Dictionary: L_GameData.S["insc"] = J.mc_filter((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f3)
			else: J.sk(L_GameData.S, "insc", J.mc_filter((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f3))
		L_GameRuns.vitals(_f2)
		if not J.t(J.length_((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")))):
			J.del(L_GameData.S, "insc")
			pass
		L_GamePlayer.syncArmy()
		return true
		pass
	var _f4 = func(x_2 = null):
		return J.eq(famOf(J.gi(L_GamePlayer.TITLE, x_2)), famOf(t))
	if (J.ge(J.length_((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))), inscSlots()) or J.mc_some((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), _f4)):
		return false
		pass
	var _f5 = func():
		J.mc_push((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")), id)
	L_GameRuns.vitals(_f5)
	L_GamePlayer.syncArmy()
	L_GamePlayer.tally("inscribed")
	return true

static func inscWhy(id = null):
	var t = J.gi(L_GamePlayer.TITLE, id)
	var L_ = ((L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc")) if J.call_static("Array", "isArray", [(L_GameData.S.get("insc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "insc"))]) else [])
	if (not (t is Array or t is Dictionary or (t and t == t)) or not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id)))):
		return "not earned"
		pass
	if J.mc_includes(L_, id):
		return ""
		pass
	if J.ge((float(L_.size()) if L_ is Array else J.length_(L_)), inscSlots()):
		return ((("next slot at " + J.s(J.gi(INSC_AT, inscSlots()))) + " titles") if J.lt(inscSlots(), (float(INSC_AT.size()) if INSC_AT is Array else J.length_(INSC_AT))) else "every slot is used")
		pass
	var _f1 = func(x = null):
		return (J.eq(famOf(J.gi(L_GamePlayer.TITLE, x)), famOf(t)) if J.t(J.gi(L_GamePlayer.TITLE, x)) else J.gi(L_GamePlayer.TITLE, x))
	var o = J.mc_find(L_, _f1)
	return (((("one " + J.s(J.g(J.gi(FAMS, famOf(t)), "name"))) + " title is inscribed: ") + J.s(J.g(J.gi(L_GamePlayer.TITLE, o), "name"))) if (o is Array or o is Dictionary or (o and o == o)) else "")

static func inscDmgK():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not (INSC_ON is Array or INSC_ON is Dictionary or (INSC_ON and INSC_ON == INSC_ON))):
		return 1.0
		pass
	var k = 1.0
	var g = inscFam("gate")
	if (((((g is Array or g is Dictionary or (g and g == g)) and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and ((r.get("di") if r is Dictionary else J.g(r, "di")) != null)):
		var gi = titleGate(J.gi(L_GamePlayer.TITLE, g))
		if ((gi == null) or J.eq(gi, (r.get("di") if r is Dictionary else J.g(r, "di")))):
			k = J.add(k, (INSC_K.get("gate") if INSC_K is Dictionary else J.g(INSC_K, "gate")))
			pass
		pass
	if ((J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and J.t(inscOn("endless"))):
		k = J.add(k, (INSC_K.get("endless") if INSC_K is Dictionary else J.g(INSC_K, "endless")))
		pass
	var _f1 = func(e = null):
		return (e.get("rival") if e is Dictionary else J.g(e, "rival"))
	if ((((J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) or J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) or J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) or J.mc_some(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1)) and J.t(inscOn("rival"))):
		k = J.add(k, (INSC_K.get("rival") if INSC_K is Dictionary else J.g(INSC_K, "rival")))
		pass
	return k

static func inscArmy():
	return ((INSC_K.get("army") if INSC_K is Dictionary else J.g(INSC_K, "army")) if J.t(inscOn("army")) else 0.0)

static func inscRaise():
	return ((INSC_K.get("raise") if INSC_K is Dictionary else J.g(INSC_K, "raise")) if J.t(inscOn("raise")) else 0.0)

static func inscHero():
	return (J.add(1.0, (INSC_K.get("hero") if INSC_K is Dictionary else J.g(INSC_K, "hero"))) if J.t(inscOn("hero")) else 1.0)

static func inscTown():
	return ((1.0 - J.n((INSC_K.get("town") if INSC_K is Dictionary else J.g(INSC_K, "town")))) if J.t(inscOn("town")) else 1.0)

static func inscFaith():
	return (J.add(1.0, (INSC_K.get("faith") if INSC_K is Dictionary else J.g(INSC_K, "faith"))) if J.t(inscOn("faith")) else 1.0)

static func inscBossXp(e = null):
	return (J.add(1.0, (INSC_K.get("story") if INSC_K is Dictionary else J.g(INSC_K, "story"))) if (((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) and J.t(inscOn("story"))) else 1.0)

static func inscDrop():
	return (J.add(1.0, (INSC_K.get("secrets") if INSC_K is Dictionary else J.g(INSC_K, "secrets"))) if J.t(inscOn("secrets")) else 1.0)

static func inscFix(g = null):
	if not J.has_key(g, "insc"):
		return null
		pass
	var got = ((J.g((g.get("ti") if g is Dictionary else J.g(g, "ti")), "got") if J.t((g.get("ti") if g is Dictionary else J.g(g, "ti"))) else (g.get("ti") if g is Dictionary else J.g(g, "ti"))) if J.t((J.g((g.get("ti") if g is Dictionary else J.g(g, "ti")), "got") if J.t((g.get("ti") if g is Dictionary else J.g(g, "ti"))) else (g.get("ti") if g is Dictionary else J.g(g, "ti")))) else {})
	var out = []
	var fams = {}
	if J.call_static("Array", "isArray", [(g.get("insc") if g is Dictionary else J.g(g, "insc"))]):
		for id in J.iter((g.get("insc") if g is Dictionary else J.g(g, "insc"))):
			var t = J.gi(L_GamePlayer.TITLE, id)
			if ((((not (t is Array or t is Dictionary or (t and t == t)) or not J.t(J.gi(got, id))) or J.mc_includes(out, id)) or J.t(J.gi(fams, famOf(t)))) or ((float(out.size()) if out is Array else J.length_(out)) >= (float(INSC_AT.size()) if INSC_AT is Array else J.length_(INSC_AT)))):
				continue
				pass
			var _o1 = fams
			var _k2 = famOf(t)
			var _t3 = 1.0
			J.si(_o1, _k2, _t3)
			J.mc_push(out, id)
			pass
		pass
	if J.t((float(out.size()) if out is Array else J.length_(out))):
		if g is Dictionary: g["insc"] = out
		else: J.sk(g, "insc", out)
		pass
	else:
		J.del(g, "insc")
		pass

static func trophyKinds():
	var _f1 = func(k = null):
		return (not J.mc_startsWith(k, "b:"))
	return J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f1)

static func setDone(i = null):
	var _f1 = func(m = null):
		return (J.call_static("Object", "values", [(m.get("eq") if m is Dictionary else J.g(m, "eq"))]) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else [])
	var _f2 = func(it = null):
		return (it.get("id") if it is Dictionary else J.g(it, "id"))
	var own = J.new_obj("Set", [J.mc_map(J.mc_filter(J.mcall((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), "concat", J.concat_all([[J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))])], J.to_array(J.mc_map(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), L_GamePhasesTown.benched()), _f1))])), J.builtin("Boolean")), _f2)])
	var _f3 = func(d = null):
		var _t4 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t(J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), i)) else J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), i))
		return ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t(((not J.t((d.get("rival") if d is Dictionary else J.g(d, "rival")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)) else ((not J.t((d.get("rival") if d is Dictionary else J.g(d, "rival")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4))
	var _f5 = func(d_1 = null):
		return J.mc_has(own, (d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")))
	return J.mc_every(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f3), _f5)

static func msSteps(k = null):
	var M = J.gi(MILESTONES, k)
	var _f1 = func(n = null):
		return (n if (n is Array or n is Dictionary or (n and n == n)) else (J.length_(trophyKinds()) if (k is String and k == "tro") else ((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)) if (k is String and k == "pages") else n)))
	return J.mc_map((M.get("steps") if M is Dictionary else J.g(M, "steps")), _f1)

static func msAt(k = null):
	return J.bor((J.gi((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), k) if J.t(((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)), 0.0)

static func msOn(k = null, step = null):
	return J.ge(msAt(k), step)

static func collCheck():
	var _t1 = ((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")) if (J.t((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))) and J.eq(J.typeof_((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))), "object")) else {})
	if L_GameData.S is Dictionary: L_GameData.S["coll"] = _t1
	else: J.sk(L_GameData.S, "coll", _t1)
	var C = _t1
	var ch = false
	var uq = L_GamePlayer.ownedUniques()
	if J.t((float(uq.size()) if uq is Array else J.length_(uq))):
		var u = ((C.get("u") if C is Dictionary else J.g(C, "u")) if J.t((C.get("u") if C is Dictionary else J.g(C, "u"))) else [])
		for id in J.iter(uq):
			if not J.mc_includes(u, id):
				J.mc_push(u, id)
				ch = true
				pass
			pass
		if J.t((float(u.size()) if u is Array else J.length_(u))):
			if C is Dictionary: C["u"] = u
			else: J.sk(C, "u", u)
			pass
		pass
	for k in J.iter(MS_IDS):
		var st = msSteps(k)
		var v = J.mc_get(J.gi(MILESTONES, k))
		var n = J.bor(J.gi(C, k), 0.0)
		while (J.lt(n, 3.0) and J.ge(v, J.gi(st, n))):
			n = J.n(n) + 1.0
			ch = true
			L_GamePlayer.notify(((((((("Collection milestone: " + J.s(J.g(J.gi(MILESTONES, k), "name"))) + " ") + J.s(J.gi(st, (J.n(n) - 1.0)))) + ". ") + J.mc_toUpperCase(J.mc_charAt(J.gi(J.g(J.gi(MILESTONES, k), "rew"), (J.n(n) - 1.0)), 0.0))) + J.s(J.mc_slice(J.gi(J.g(J.gi(MILESTONES, k), "rew"), (J.n(n) - 1.0)), 1.0))) + "."), "ok")
			pass
		if (n is Array or n is Dictionary or (n and n == n)):
			J.si(C, k, n)
			pass
		pass
	if not J.t(J.length_(J.call_static("Object", "keys", [C]))):
		J.del(L_GameData.S, "coll")
		pass
	return ch

static func collSight(v = null):
	return (J.m_min_v([2.0, J.add(v, 1.0)]) if J.t(msOn("ledger", 2.0)) else v)

static func collAwaken(g = null):
	return ((J.m_round(J.div((J.n(g) * 0.9), 100.0)) * 100.0) if J.t(msOn("uq", 2.0)) else g)

static func collBag():
	return (L_GameData.BAG_STEP if J.t(msOn("sets", 2.0)) else 0.0)

static func collHead(g = null):
	return (J.m_round((J.n(g) * 0.9)) if J.t(msOn("mem", 2.0)) else g)

static func collBrew():
	var _t1 = msOn("tro", 2.0)
	return ((not (J.t((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))) and J.eq(J.g((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "bw"), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func collBrewUse():
	if J.t((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll"))):
		J.sk((L_GameData.S.get("coll") if L_GameData.S is Dictionary else J.g(L_GameData.S, "coll")), "bw", L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
		pass

static func hintsOn():
	return J.ge(L_GamePlayer.titlesGot(), (HINT_AT_PAGES if J.t(msOn("pages", 2.0)) else HINT_AT))

static func titleHint(t = null):
	var s = (L_UiView.trText(J.g(t, "req")) if (((L_Scenes.VIEW is Array or L_Scenes.VIEW is Dictionary or (L_Scenes.VIEW and L_Scenes.VIEW == L_Scenes.VIEW)) and J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr")) and J.eq(J.typeof_(J.fv(L_UiView.trText)), "function")) else J.g(t, "req"))
	var i = [null]
	i[0] = 0.0
	var _f1 = func(w = null):
		var _t2 = J.n(i[0])
		i[0] = _t2 + 1.0
		return (w if J.eq(J.mod(_t2, 3.0), 0.0) else (J.s((w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0))) + "…"))
	return J.mc_replace(s, J.re("[A-Za-zÀ-ÿĞğİıŞş']{4,}", "g"), _f1)

static func collFix(g = null):
	if not J.has_key(g, "coll"):
		return null
		pass
	var c = ((g.get("coll") if g is Dictionary else J.g(g, "coll")) if (J.t((g.get("coll") if g is Dictionary else J.g(g, "coll"))) and J.eq(J.typeof_((g.get("coll") if g is Dictionary else J.g(g, "coll"))), "object")) else {})
	var o = {}
	for k in J.keys(c):
		if J.mc_includes(MS_IDS, k):
			var n = J.m_floor(L_GamePlayer.num(J.gi(c, k), 0.0))
			if J.ge(n, 1.0):
				J.si(o, k, J.m_min_v([3.0, n]))
				pass
			pass
		else:
			if ((k is String and k == "u") and J.call_static("Array", "isArray", [(c.get("u") if c is Dictionary else J.g(c, "u"))])):
				var _f1 = func(id = null):
					return (J.g(J.gi(L_GameData.ITEM, id), "uq") if J.t(J.gi(L_GameData.ITEM, id)) else J.gi(L_GameData.ITEM, id))
				var u = J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((c.get("u") if c is Dictionary else J.g(c, "u")), _f1)]))])
				if J.t((float(u.size()) if u is Array else J.length_(u))):
					if o is Dictionary: o["u"] = u
					else: J.sk(o, "u", u)
					pass
				pass
			else:
				if (((k is String and k == "bw") and J.is_finite_((c.get("bw") if c is Dictionary else J.g(c, "bw")))) and J.ge((c.get("bw") if c is Dictionary else J.g(c, "bw")), 0.0)):
					if o is Dictionary: o["bw"] = J.m_floor((c.get("bw") if c is Dictionary else J.g(c, "bw")))
					else: J.sk(o, "bw", J.m_floor((c.get("bw") if c is Dictionary else J.g(c, "bw"))))
					pass
		pass
	if J.t(J.length_(J.call_static("Object", "keys", [o]))):
		if g is Dictionary: g["coll"] = o
		else: J.sk(g, "coll", o)
		pass
	else:
		J.del(g, "coll")
		pass

static func cosLabel(kind = null, id = null):
	return ((("the " + J.mc_replace(J.g(J.gi(J.gi(COS, kind), id), "name"), _RE2, "")) + " ") + J.s(J.gi(COS_ONE, kind)))

static var _fam_ids := {}   # R65: a family -> its titles' ids, built once (famDone was asked ~600 times a press)
static var _fam_n := -1

static func famDone(f = null):
	var S = L_GameData.S
	if not ((S is Array or S is Dictionary or (S and S == S)) and J.t(J.g(S, "ti")) and J.t(J.g(J.g(S, "ti"), "got"))):
		return false
	if L_GamePlayer.TITLES.size() != _fam_n:
		_fam_ids = {}
		for t in L_GamePlayer.TITLES:
			var k := J.s(famOf(t))
			if not _fam_ids.has(k): _fam_ids[k] = []
			_fam_ids[k].append(J.g(t, "id"))
		_fam_n = L_GamePlayer.TITLES.size()
	var got = J.g(J.g(S, "ti"), "got")
	for id in _fam_ids.get(J.s(f), []):
		if not J.t(J.gi(got, id)): return false
	return true

static func famDone__js(f = null):
	var _f1 = func(t = null):
		return J.eq(famOf(t), f)
	var _f2 = func(t_1 = null):
		return J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")))
	var _t3 = (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))))
	return (J.mc_every(J.mc_filter(L_GamePlayer.TITLES, _f1), _f2) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func cosOwned(kind = null, id = null):
	var c = (J.gi(J.gi(COS, kind), id) if J.t(J.gi(COS, kind)) else J.gi(COS, kind))
	if not (c is Array or c is Dictionary or (c and c == c)):
		return false
		pass
	var _d1 = (c.get("src") if c is Dictionary else J.g(c, "src"))
	var w = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var a = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var b = (_d1[2] if _d1 is Array and _d1.size() > 2 else J.gi(_d1, 2.0))
	return (famDone(a) if (w is String and w == "fam") else (msOn(a, b) if (w is String and w == "ms") else ((not not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), a)))) if (w is String and w == "title") else false)))

static func cosSrc(kind = null, id = null):
	var _d1 = J.g(J.gi(J.gi(COS, kind), id), "src")
	var w = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var a = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var b = (_d1[2] if _d1 is Array and _d1.size() > 2 else J.gi(_d1, 2.0))
	return ((("Earn every " + J.s(J.g(J.gi(FAMS, a), "name"))) + " title") if (w is String and w == "fam") else (((((J.s(J.g(J.gi(MILESTONES, a), "name")) + ": ") + J.s(J.gi(msSteps(a), (J.n(b) - 1.0)))) + " ") + J.s(J.g(J.gi(MILESTONES, a), "unit"))) if (w is String and w == "ms") else ("Earn the title " + J.s(J.g(J.gi(L_GamePlayer.TITLE, a), "name")))))

static func cosOf(kind = null):
	var id = (J.gi((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")), kind) if J.t(((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return (id if ((id is Array or id is Dictionary or (id and id == id)) and J.t(cosOwned(kind, id))) else null)

static func cosWear(kind = null, id = null):
	if not J.t(J.gi(COS, kind)):
		return false
		pass
	if ((id != null) and not J.t(cosOwned(kind, id))):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["cos"] = ((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")) if (J.t((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))) and J.eq(J.typeof_((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))), "object")) else {})
	else: J.sk(L_GameData.S, "cos", ((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")) if (J.t((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))) and J.eq(J.typeof_((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))), "object")) else {}))
	if ((id == null) or J.eq(J.gi((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")), kind), id)):
		J.del((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")), kind)
		pass
	else:
		J.si((L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos")), kind, id)
		pass
	if not J.t(J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("cos") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cos"))]))):
		J.del(L_GameData.S, "cos")
		pass
	return true

static func cosCount():
	var _f1 = func(n = null, k = null):
		var _f2 = func(id = null):
			return cosOwned(k, id)
		return J.add(n, J.length_(J.mc_filter(J.call_static("Object", "keys", [J.gi(COS, k)]), _f2)))
	return J.mc_reduce(COS_KIND_IDS, _f1, 0.0)

static func cosTotal():
	var _f1 = func(n = null, k = null):
		return J.add(n, J.length_(J.call_static("Object", "keys", [J.gi(COS, k)])))
	return J.mc_reduce(COS_KIND_IDS, _f1, 0.0)

static func cosFix(g = null):
	if not J.has_key(g, "cos"):
		return null
		pass
	var c = ((g.get("cos") if g is Dictionary else J.g(g, "cos")) if (J.t((g.get("cos") if g is Dictionary else J.g(g, "cos"))) and J.eq(J.typeof_((g.get("cos") if g is Dictionary else J.g(g, "cos"))), "object")) else {})
	var o = {}
	for k in J.keys(c):
		if ((J.t(J.gi(COS, k)) and J.eq(J.typeof_(J.gi(c, k)), "string")) and J.t(J.gi(J.gi(COS, k), J.gi(c, k)))):
			J.si(o, k, J.gi(c, k))
			pass
		pass
	if J.t(J.length_(J.call_static("Object", "keys", [o]))):
		if g is Dictionary: g["cos"] = o
		else: J.sk(g, "cos", o)
		pass
	else:
		J.del(g, "cos")
		pass

static var _RE0 = J.re("^c_", "")
static var _RE1 = J.re("^(?:g|m|nm|sb|b_ub|hd|dm)(\\d)$", "")
static var _RE2 = J.re(" by night$", "")
