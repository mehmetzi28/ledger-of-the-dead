# Translated from src/game-story.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameStory
extends RefCounted

static var STORY_ON = null
static var ST_MAX = null
static var ST_HEAD = null
static var ST_ORIGIN = null
static var ST_KEEP = null
static var ST_KL = null
static var ST_KL_NAME = null
static var ST_PIT_KILL = null
static var ST_EXP_KILLS = null
static var ST_LINE_GARDEN = null
static var ST_LINE_PIT = null
static var ST_LINE_PIT_K = null
static var ST_LINE_CRYPT = null
static var ST_LINE_APPR = null
static var ST_LINE_APPR_LOY = null
static var ST_PIT_TR = null
static var ST_FERT = null
static var ST_CODES = null
static var ST_FROM = null

static func _top():
	STORY_ON = true
	ST_MAX = 24.0
	ST_HEAD = 5.0
	ST_ORIGIN = ["rs", "ru", "rg", "rv", "rp", "rr"]
	ST_KEEP = J.mc_concat(ST_ORIGIN, ["nm", "ev", "fl", "rt", "old"])
	ST_KL = ["g", "pit", "cr", "sg", "ex"]
	ST_KL_NAME = {"g": "gates", "pit": "the Pit", "cr": "the crypt", "sg": "sieges", "ex": "expeditions"}
	ST_PIT_KILL = 0.5
	ST_EXP_KILLS = 3.0
	ST_LINE_GARDEN = 3.0
	ST_LINE_PIT = 5.0
	ST_LINE_PIT_K = 0.5
	ST_LINE_CRYPT = 0.05
	ST_LINE_APPR = 5.0
	ST_LINE_APPR_LOY = 10.0
	ST_PIT_TR = ["stalwart", "venom", "berserk", "mending"]
	ST_FERT = {"meal": "bone meal", "salt": "grave salt", "blood": "blood soil", "moon": "moonlit water"}
	var _f1 = func(a = null, b = null):
		return ("Rose in your crypt from a fallen raider" if (a is String and a == "cr") else ("Built in the Workshop" if (a is String and a == "ws") else (("Raised in " + J.s(stPlace(a))) + J.s(stCd(b)))))
	var _f2 = func(a_1 = null):
		return ("Raised Undone in " + J.s(stPlace(a_1)))
	var _f3 = func(a_2 = null):
		return ("Grown in the grave garden" + (((" (" + J.s(J.gi(ST_FERT, a_2))) + ")") if J.t(J.gi(ST_FERT, a_2)) else ""))
	var _f4 = func(a_3 = null, b_1 = null):
		return (("Taken from " + J.s(stPlace(a_3))) + J.s(stCd(b_1)))
	var _f5 = func(a_4 = null):
		return (("Bought from the Pit: once " + J.s(a_4)) + "'s fighter")
	var _f6 = func(a_5 = null):
		return (("Reclaimed from " + J.s((a_5 if (a_5 is Array or a_5 is Dictionary or (a_5 and a_5 == a_5)) else "the rival"))) + "'s book")
	var _f7 = func(a_6 = null):
		var _t9 = J.mc_trim((J.gi(L_GameSkillsMarket.STAGES, a_6) if J.t(J.gi(L_GameSkillsMarket.STAGES, a_6)) else ""))
		return ("Became " + (_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else "Greater"))
	var _f10 = func(a_7 = null):
		return (("Took the " + J.s((J.g(J.gi(L_GameSkillsMarket.MARK, a_7), "name") if J.t(J.gi(L_GameSkillsMarket.MARK, a_7)) else a_7))) + " mark")
	var _f11 = func(a_8 = null):
		return ("Fused with " + J.s(a_8))
	var _f12 = func(a_9 = null):
		return ("Grafted with " + J.s(L_GameSkillsMarket.withArticle(J.s(a_9))))
	var _f13 = func(a_10 = null):
		return ("Bonded with " + J.s(a_10))
	var _f14 = func(a_11 = null):
		return (("Wore " + J.s(L_GameSkillsMarket.withArticle((J.g(J.gi(L_GameKits.KITS, a_11), "name") if J.t(J.gi(L_GameKits.KITS, a_11)) else J.s(a_11))))) + " charm")
	var _f15 = func(a_12 = null):
		return (("Its name was written in the Ledger (" + J.s(a_12)) + " kills)")
	var _f16 = func(a_13 = null):
		return ("Won its first bout in the Pit, against " + J.s(a_13))
	var _f17 = func(a_14 = null):
		return (("Climbed to the " + J.s(a_14)) + " rank of the Pit")
	var _f18 = func(a_15 = null):
		return ("Won the tournament of day " + J.s(a_15))
	var _f19 = func(a_16 = null, b_2 = null):
		return (((("Held your crypt against " + (J.mc_toLowerCase(J.g(J.gi(L_GameCrypt.CR_BAND, b_2), "name")) if J.t(J.gi(L_GameCrypt.CR_BAND, b_2)) else "raiders")) + " (") + J.s(stOrd(a_16))) + " night)")
	var _f20 = func(a_17 = null):
		return ("Came home from an expedition to " + J.s(stPlace(a_17)))
	var _f21 = func(a_18 = null):
		return (("Downed by " + J.s(a_18)) + ", who took a name from it")
	var _f22 = func(a_19 = null):
		return ("Avenged its kin on " + J.s(a_19))
	var _f23 = func(a_20 = null, b_3 = null):
		return (((("Held the walls at tier " + J.s((b_3 if (b_3 is Array or b_3 is Dictionary or (b_3 and b_3 == b_3)) else 1.0))) + " (") + J.s(stOrd(a_20))) + " siege)")
	var _f24 = func(a_21 = null):
		return (("Its " + J.mc_toLowerCase(J.s((J.gi(L_GameWorkshop.CONS_SLOT_NAME, a_21) if J.t(J.gi(L_GameWorkshop.CONS_SLOT_NAME, a_21)) else a_21)))) + " was replaced")
	var _f25 = func():
		return "Retired to the Charnel Yard"
	var _f26 = func(a_22 = null, b_4 = null):
		return (("Fell" + ((" in " + J.s(stPlace(b_4))) if ((b_4 != null) and (not (b_4 is String and b_4 == ""))) else "")) + ((" to " + J.s(a_22)) if (a_22 is Array or a_22 is Dictionary or (a_22 and a_22 == a_22)) else ""))
	var _f27 = func():
		return "Raised before the Ledger kept stories"
	ST_CODES = {"rs": _f1, "ru": _f2, "rg": _f3, "rv": _f4, "rp": _f5, "rr": _f6, "ev": _f7, "mk": _f10, "fu": _f11, "gr": _f12, "bd": _f13, "ch": _f14, "nm": _f15, "pw": _f16, "pr": _f17, "pt": _f18, "cr": _f19, "ex": _f20, "nb": _f21, "na": _f22, "sg": _f23, "cp": _f24, "rt": _f25, "fl": _f26, "old": _f27}
	ST_FROM = null

static func stMile(n = null):
	return (((n is float and n == 1.0) if J.t((n is float and n == 1.0)) else (n is float and n == 5.0)) if J.t(((n is float and n == 1.0) if J.t((n is float and n == 1.0)) else (n is float and n == 5.0))) else (J.eq(J.mod(n, 10.0), 0.0) if J.t(J.gt(n, 0.0)) else J.gt(n, 0.0)))

static func stOrd(n = null):
	return ("1st" if (n is float and n == 1.0) else (J.s(n) + "th"))

static func stPlace(p = null):
	if (p is String and p == "cr"):
		return "your crypt"
		pass
	if (p is String and p == "ws"):
		return "the Workshop"
		pass
	if (p is String and p == "tw"):
		return "the Hell Tower"
		pass
	if (p is String and p == "rf"):
		return "the Rift"
		pass
	if (p is String and p == "pit"):
		return "the Bone Pit"
		pass
	if (p is String and p == "sg"):
		return "the siege"
		pass
	if (J.eq(J.typeof_(p), "number") and J.t(J.gi(L_GameData.DUNGEONS, p))):
		return ("the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, p), "name")))
		pass
	if (J.eq(J.typeof_(p), "string") and J.t(J.gi(L_GameMap.VALLEY_NODES, p))):
		return J.g(J.gi(L_GameMap.VALLEY_NODES, p), "name")
		pass
	return "the valley"

static func stCd(b = null):
	return ((", its body " + J.mc_toLowerCase(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, b), "name"))) if ((b is Array or b is Dictionary or (b and b == b)) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, b))) else "")

static func stLine(e = null):
	var _t1 = J.call_static("Array", "isArray", [e])
	var f = (J.gi(ST_CODES, (e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if not (f is Array or f is Dictionary or (f and f == f)):
		return ""
		pass
	var _xs2 = J.exc_save()
	return J.fcall(f, [(e[2] if e is Array and e.size() > 2 else J.gi(e, 2.0)), (e[3] if e is Array and e.size() > 3 else J.gi(e, 3.0))])
	pass
	if J.exc != null:
		var x = J.exc_take()
		return ""
		pass
	J.exc_restore(_xs2)

static func stAdd(m = null, code = null, a = null, b = null):
	if (((((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) or J.t((m.get("knight") if m is Dictionary else J.g(m, "knight")))) or ((m.get("uid") if m is Dictionary else J.g(m, "uid")) == null)) or not J.t(J.gi(ST_CODES, code))):
		return false
		pass
	var _t1 = ((m.get("sty") if m is Dictionary else J.g(m, "sty")) if J.call_static("Array", "isArray", [(m.get("sty") if m is Dictionary else J.g(m, "sty"))]) else [])
	if m is Dictionary: m["sty"] = _t1
	else: J.sk(m, "sty", _t1)
	var L_ = _t1
	var e = [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), code]
	if (a != null):
		J.mc_push(e, a)
		pass
	if (b != null):
		if (a == null):
			J.mc_push(e, "")
			pass
		J.mc_push(e, b)
		pass
	J.mc_push(L_, e)
	while J.gt((float(L_.size()) if L_ is Array else J.length_(L_)), ST_MAX):
		var _f2 = func(x = null):
			return (not J.mc_includes(ST_KEEP, (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))))
		var i = J.mc_findIndex(L_, _f2)
		if J.lt(i, 0.0):
			break
			pass
		J.mc_splice(L_, i, 1.0)
		if m is Dictionary: m["styN"] = (J.bor((m.get("styN") if m is Dictionary else J.g(m, "styN")), 0.0) + 1.0)
		else: J.sk(m, "styN", (J.bor((m.get("styN") if m is Dictionary else J.g(m, "styN")), 0.0) + 1.0))
		pass
	return true

static func stMilestone(m = null, code = null, b = null):
	if (((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) or ((m.get("uid") if m is Dictionary else J.g(m, "uid")) == null)):
		return null
		pass
	var _t1 = ((m.get("styC") if m is Dictionary else J.g(m, "styC")) if (J.t((m.get("styC") if m is Dictionary else J.g(m, "styC"))) and J.eq(J.typeof_((m.get("styC") if m is Dictionary else J.g(m, "styC"))), "object")) else {})
	if m is Dictionary: m["styC"] = _t1
	else: J.sk(m, "styC", _t1)
	var C = _t1
	J.si(C, code, (J.bor(J.gi(C, code), 0.0) + 1.0))
	if J.t(stMile(J.gi(C, code))):
		stAdd(m, code, J.gi(C, code), b)
		pass

static func stRaise(m = null, c = null, r = null):
	if ((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or not (c is Array or c is Dictionary or (c and c == c))):
		return null
		pass
	if ((not J.eq(J.typeof_(L_GameGarden.GARDEN_RISE), "undefined")) and (L_GameGarden.GARDEN_RISE is Array or L_GameGarden.GARDEN_RISE is Dictionary or (L_GameGarden.GARDEN_RISE and L_GameGarden.GARDEN_RISE == L_GameGarden.GARDEN_RISE))):
		stAdd(m, "rg", ((L_GameGarden.GARDEN_RISE.get("f") if L_GameGarden.GARDEN_RISE is Dictionary else J.g(L_GameGarden.GARDEN_RISE, "f")) if J.t((L_GameGarden.GARDEN_RISE.get("f") if L_GameGarden.GARDEN_RISE is Dictionary else J.g(L_GameGarden.GARDEN_RISE, "f"))) else null))
		if J.t((L_GameGarden.GARDEN_RISE.get("g") if L_GameGarden.GARDEN_RISE is Dictionary else J.g(L_GameGarden.GARDEN_RISE, "g"))):
			stAdd(m, "gr", (L_GameGarden.GARDEN_RISE.get("g") if L_GameGarden.GARDEN_RISE is Dictionary else J.g(L_GameGarden.GARDEN_RISE, "g")))
			pass
		return null
		pass
	if (ST_FROM is Array or ST_FROM is Dictionary or (ST_FROM and ST_FROM == ST_FROM)):
		stAdd(m, "rv", ST_FROM, ((c.get("cd") if c is Dictionary else J.g(c, "cd")) if J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) else null))
		return null
		pass
	if J.t((c.get("recl") if c is Dictionary else J.g(c, "recl"))):
		var _t1 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
		stAdd(m, "rr", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null))
		return null
		pass
	var p = (null if not (r is Array or r is Dictionary or (r and r == r)) else ("tw" if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("rf" if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else ("sg" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (r.get("di") if r is Dictionary else J.g(r, "di"))))))
	if J.eq((c.get("cd") if c is Dictionary else J.g(c, "cd")), "undone"):
		stAdd(m, "ru", p)
		pass
	else:
		stAdd(m, "rs", p, ((c.get("cd") if c is Dictionary else J.g(c, "cd")) if J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) else null))
		pass

static func stDown(e = null, tg = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not (tg is Array or tg is Dictionary or (tg and tg == tg))) or ((tg.get("uid") if tg is Dictionary else J.g(tg, "uid")) == null)) or not (e is Array or e is Dictionary or (e and e == e))):
		return null
		pass
	var _t2 = ((r.get("dby") if r is Dictionary else J.g(r, "dby")) if J.t((r.get("dby") if r is Dictionary else J.g(r, "dby"))) else {})
	if r is Dictionary: r["dby"] = _t2
	else: J.sk(r, "dby", _t2)
	var _o1 = _t2
	var _k3 = (tg.get("uid") if tg is Dictionary else J.g(tg, "uid"))
	var _t4 = (e.get("name") if e is Dictionary else J.g(e, "name"))
	J.si(_o1, _k3, _t4)

static func stAtPlace(at = null):
	return (null if not (at is Array or at is Dictionary or (at and at == at)) else ((at.get("raid") if at is Dictionary else J.g(at, "raid")) if ((at.get("raid") if at is Dictionary else J.g(at, "raid")) != null) else ("tw" if J.t((at.get("f") if at is Dictionary else J.g(at, "f"))) else ("rf" if J.t((at.get("rd") if at is Dictionary else J.g(at, "rd"))) else ((at.get("g") if at is Dictionary else J.g(at, "g")) if ((at.get("g") if at is Dictionary else J.g(at, "g")) != null) else null)))))

static func stMem(m = null, e = null, at = null):
	if ((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or not (e is Array or e is Dictionary or (e and e == e))):
		return null
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((at is Array or at is Dictionary or (at and at == at)) and J.t((at.get("ret") if at is Dictionary else J.g(at, "ret")))):
		stAdd(m, "rt")
		pass
	else:
		var _t1 = (J.gi((r.get("dby") if r is Dictionary else J.g(r, "dby")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(((r.get("dby") if r is Dictionary else J.g(r, "dby")) if (r is Array or r is Dictionary or (r and r == r)) else r)) else ((r.get("dby") if r is Dictionary else J.g(r, "dby")) if (r is Array or r is Dictionary or (r and r == r)) else r))
		stAdd(m, "fl", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null), stAtPlace(at))
		pass
	if (J.call_static("Array", "isArray", [(m.get("sty") if m is Dictionary else J.g(m, "sty"))]) and J.t(J.length_((m.get("sty") if m is Dictionary else J.g(m, "sty"))))):
		var _f2 = func(x = null):
			return J.mc_slice(x)
		if e is Dictionary: e["st5"] = J.mc_map(J.mc_slice((m.get("sty") if m is Dictionary else J.g(m, "sty")), (-J.n(ST_HEAD))), _f2)
		else: J.sk(e, "st5", J.mc_map(J.mc_slice((m.get("sty") if m is Dictionary else J.g(m, "sty")), (-J.n(ST_HEAD))), _f2))
		pass
	var n = L_GameLines.lineN(L_GameLines.lineKind(m))
	if (n is Array or n is Dictionary or (n and n == n)):
		if e is Dictionary: e["ln"] = n
		else: J.sk(e, "ln", n)
		pass
	if (((r is Array or r is Dictionary or (r and r == r)) and not ((at is Array or at is Dictionary or (at and at == at)) and J.t((at.get("ret") if at is Dictionary else J.g(at, "ret"))))) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		if r is Dictionary: r["stF"] = J.mc_slice(J.mc_concat(((r.get("stF") if r is Dictionary else J.g(r, "stF")) if J.t((r.get("stF") if r is Dictionary else J.g(r, "stF"))) else []), [(m.get("nick") if m is Dictionary else J.g(m, "nick"))]), (-10.0))
		else: J.sk(r, "stF", J.mc_slice(J.mc_concat(((r.get("stF") if r is Dictionary else J.g(r, "stF")) if J.t((r.get("stF") if r is Dictionary else J.g(r, "stF"))) else []), [(m.get("nick") if m is Dictionary else J.g(m, "nick"))]), (-10.0)))
		pass

static func stKl(m = null, src = null, n = null):
	if (((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or not J.gt(n, 0.0)) or not J.mc_includes(ST_KL, src)):
		return null
		pass
	var _t1 = ((m.get("kl") if m is Dictionary else J.g(m, "kl")) if (J.t((m.get("kl") if m is Dictionary else J.g(m, "kl"))) and J.eq(J.typeof_((m.get("kl") if m is Dictionary else J.g(m, "kl"))), "object")) else {})
	if m is Dictionary: m["kl"] = _t1
	else: J.sk(m, "kl", _t1)
	var k = _t1
	J.si(k, src, J.add(J.bor(J.gi(k, src), 0.0), n))
	L_GamePlayer.tally(("stK_" + J.s(src)), n)

static func stKill(m = null, src = null, n = null):
	if ((((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) or ((m.get("uid") if m is Dictionary else J.g(m, "uid")) == null)) or not J.gt(n, 0.0)):
		return null
		pass
	if m is Dictionary: m["kills"] = J.add(((m.get("kills") if m is Dictionary else J.g(m, "kills")) if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else 0.0), n)
	else: J.sk(m, "kills", J.add(((m.get("kills") if m is Dictionary else J.g(m, "kills")) if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else 0.0), n))
	stKl(m, src, n)
	L_GamePlayer.tally("mKills", n)
	L_GameArmy.nameCheck(m)

static func stKlSum(m = null):
	var _f1 = func(a = null, k = null):
		return J.add(a, J.bor(J.gi((m.get("kl") if m is Dictionary else J.g(m, "kl")), k), 0.0))
	return (J.mc_reduce(ST_KL, _f1, 0.0) if ((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("kl") if m is Dictionary else J.g(m, "kl")))) else 0.0)

static func stMins():
	var _f1 = func(x = null):
		return ((x.get("units") if x is Dictionary else J.g(x, "units")) if J.t((x.get("units") if x is Dictionary else J.g(x, "units"))) else [])
	var _f2 = func(a = null):
		return ((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])
	return J.mcall((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), "concat", J.concat_all([[((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])], J.to_array(J.mc_map(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f1)), J.to_array(J.mc_map((L_GameAppr.apprL() if J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function") else []), _f2))]))

static func stFind(uid = null):
	var _f1 = func(m = null):
		return (J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), uid) if (m is Array or m is Dictionary or (m and m == m)) else m)
	var _t2 = J.mc_find(stMins(), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func stPitAfter(o = null, res = null, uids = null):
	if (not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (res is Array or res is Dictionary or (res and res == res))):
		return null
		pass
	var ks = {}
	var mine = ((res.get("mine") if res is Dictionary else J.g(res, "mine")) if J.t((res.get("mine") if res is Dictionary else J.g(res, "mine"))) else [])
	var _f1 = func(u = null):
		return (u.get("n") if u is Dictionary else J.g(u, "n"))
	var foeN = J.new_obj("Set", [J.mc_map(((res.get("foes") if res is Dictionary else J.g(res, "foes")) if J.t((res.get("foes") if res is Dictionary else J.g(res, "foes"))) else []), _f1)])
	var last = null
	for x in J.iter(((res.get("log") if res is Dictionary else J.g(res, "log")) if J.t((res.get("log") if res is Dictionary else J.g(res, "log"))) else [])):
		if (J.eq((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)), "hits") or J.eq((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)), "crits")):
			last = x
			pass
		else:
			if (((J.eq((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)), "falls") and (last is Array or last is Dictionary or (last and last == last))) and J.eq((last[3] if last is Array and last.size() > 3 else J.gi(last, 3.0)), (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)))) and J.mc_has(foeN, (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)))):
				J.si(ks, (last[1] if last is Array and last.size() > 1 else J.gi(last, 1.0)), (J.bor(J.gi(ks, (last[1] if last is Array and last.size() > 1 else J.gi(last, 1.0))), 0.0) + 1.0))
				pass
		pass
	var P_ = L_GamePit.pitSt()
	var _t4 = null
	if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem"):
		var _t5 = J.gi(L_GameSpokes.spkPitNems(), (o.get("j") if o is Dictionary else J.g(o, "j")))
		var _t6 = J.g((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else {}), "name")
		_t4 = (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "")
	else:
		_t4 = (J.gi(J.gi(L_GamePit.PIT_CHAMPS, (o.get("i") if o is Dictionary else J.g(o, "i"))), 0.0) if J.t(J.gi(L_GamePit.PIT_CHAMPS, (o.get("i") if o is Dictionary else J.g(o, "i")))) else "")
	var champ = _t4
	for u_1 in J.iter(mine):
		var m = (stFind((u_1.get("uid") if u_1 is Dictionary else J.g(u_1, "uid"))) if ((u_1.get("uid") if u_1 is Dictionary else J.g(u_1, "uid")) != null) else null)
		if (not (m is Array or m is Dictionary or (m and m == m)) or not J.mc_includes(uids, (m.get("uid") if m is Dictionary else J.g(m, "uid")))):
			continue
			pass
		var n = J.bor(J.gi(ks, (u_1.get("n") if u_1 is Dictionary else J.g(u_1, "n"))), 0.0)
		if (n is Array or n is Dictionary or (n and n == n)):
			stKill(m, "pit", J.m_round((J.n(n) * J.n(ST_PIT_KILL))))
			pass
		if not J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
			continue
			pass
		var _t7 = ((m.get("styC") if m is Dictionary else J.g(m, "styC")) if (J.t((m.get("styC") if m is Dictionary else J.g(m, "styC"))) and J.eq(J.typeof_((m.get("styC") if m is Dictionary else J.g(m, "styC"))), "object")) else {})
		if m is Dictionary: m["styC"] = _t7
		else: J.sk(m, "styC", _t7)
		var C = _t7
		if (not J.t((C.get("pw") if C is Dictionary else J.g(C, "pw"))) and (champ is Array or champ is Dictionary or (champ and champ == champ))):
			if C is Dictionary: C["pw"] = 1.0
			else: J.sk(C, "pw", 1.0)
			stAdd(m, "pw", champ)
			pass
		if (J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "ladder") and (J.eq(J.mod((o.get("i") if o is Dictionary else J.g(o, "i")), 6.0), 5.0) or J.eq((o.get("i") if o is Dictionary else J.g(o, "i")), ((float(L_GamePit.PIT_CHAMPS.size()) if L_GamePit.PIT_CHAMPS is Array else J.length_(L_GamePit.PIT_CHAMPS)) - 1.0)))):
			stAdd(m, "pr", J.gi(L_GamePit.PIT_RANKS, L_GamePit.pitRankOf((o.get("i") if o is Dictionary else J.g(o, "i")))))
			pass
		if ((J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "tour") and J.t((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour")))) and J.t(J.g((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour")), "won"))):
			stAdd(m, "pt", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		pass

static func stCryptNight(res = null, rooms = null, band = null):
	if (not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (res is Array or res is Dictionary or (res and res == res))):
		return null
		pass
	for k in J.keys(((res.get("ks") if res is Dictionary else J.g(res, "ks")) if J.t((res.get("ks") if res is Dictionary else J.g(res, "ks"))) else {})):
		var m = stFind(J.n(k))
		if (m is Array or m is Dictionary or (m and m == m)):
			stKill(m, "cr", J.gi((res.get("ks") if res is Dictionary else J.g(res, "ks")), k))
			pass
		pass
	if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
		for R in J.iter(rooms):
			for p in J.iter((R.get("posts") if R is Dictionary else J.g(R, "posts"))):
				var m_1 = stFind((p.get("uid") if p is Dictionary else J.g(p, "uid")))
				if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
					stMilestone(m_1, "cr", band)
					pass
				pass
			pass
		pass

static func stSiegeHeld():
	if not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)):
		return null
		pass
	var t = L_GameSiege2.runTier()
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))):
			stMilestone(m, "sg", t)
			pass
		pass

static func stExpHome(x = null):
	if (((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (x is Array or x is Dictionary or (x and x == x))) or not J.call_static("Array", "isArray", [(x.get("units") if x is Dictionary else J.g(x, "units"))])) or not J.t(J.length_((x.get("units") if x is Dictionary else J.g(x, "units"))))):
		return null
		pass
	var k = J.m_floor(J.div((J.bor((x.get("won") if x is Dictionary else J.g(x, "won")), 0.0) * J.n(ST_EXP_KILLS)), J.length_((x.get("units") if x is Dictionary else J.g(x, "units")))))
	var di = (L_GameExp.tDi((x.get("t") if x is Dictionary else J.g(x, "t"))) if J.t((x.get("t") if x is Dictionary else J.g(x, "t"))) else null)
	for m in J.iter((x.get("units") if x is Dictionary else J.g(x, "units"))):
		if (k is Array or k is Dictionary or (k and k == k)):
			stKill(m, "ex", k)
			pass
		stAdd(m, "ex", di)
		pass

static func stNemBorn(n = null, vs = null):
	if (not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (n is Array or n is Dictionary or (n and n == n))):
		return null
		pass
	for v in J.iter((vs if (vs is Array or vs is Dictionary or (vs and vs == vs)) else [])):
		var _f1 = func(x = null):
			return (J.eq((x.get("nick") if x is Dictionary else J.g(x, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n"))) if (x is Array or x is Dictionary or (x and x == x)) else x)
		var m = J.mc_find(stMins(), _f1)
		if (m is Array or m is Dictionary or (m and m == m)):
			stAdd(m, "nb", (n.get("name") if n is Dictionary else J.g(n, "name")))
			continue
			pass
		var _f2 = func(x_1 = null):
			return (J.eq((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if J.t(J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n")))) else J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n"))))
		var e = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f2)
		if ((e is Array or e is Dictionary or (e and e == e)) and J.call_static("Array", "isArray", [(e.get("st5") if e is Dictionary else J.g(e, "st5"))])):
			if e is Dictionary: e["st5"] = J.mc_slice(J.mc_concat((e.get("st5") if e is Dictionary else J.g(e, "st5")), [[(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "nb", (n.get("name") if n is Dictionary else J.g(n, "name"))]]), (-J.n(ST_HEAD)))
			else: J.sk(e, "st5", J.mc_slice(J.mc_concat((e.get("st5") if e is Dictionary else J.g(e, "st5")), [[(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "nb", (n.get("name") if n is Dictionary else J.g(n, "name"))]]), (-J.n(ST_HEAD))))
			pass
		pass

static func stAvenged(n = null, by = null):
	if (not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (n is Array or n is Dictionary or (n and n == n))):
		return null
		pass
	if (((by is Array or by is Dictionary or (by and by == by)) and ((by.get("uid") if by is Dictionary else J.g(by, "uid")) != null)) and (not J.eq((by.get("id") if by is Dictionary else J.g(by, "id")), "p"))):
		stAdd(by, "na", (n.get("name") if n is Dictionary else J.g(n, "name")))
		pass
	if (not (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON)) or not J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")))):
		return null
		pass
	for v in J.iter(((n.get("v") if n is Dictionary else J.g(n, "v")) if J.t((n.get("v") if n is Dictionary else J.g(n, "v"))) else [])):
		var _f1 = func(x = null):
			return J.eq((x.get("nick") if x is Dictionary else J.g(x, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n")))
		var h = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f1)
		if not (h is Array or h is Dictionary or (h and h == h)):
			continue
			pass
		var L_ = J.gi((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), (h.get("kind") if h is Dictionary else J.g(h, "kind")))
		if not J.call_static("Array", "isArray", [L_]):
			continue
			pass
		var _f2 = func(x_1 = null):
			return ((not J.t((x_1.get("dbl") if x_1 is Dictionary else J.g(x_1, "dbl")))) if J.t(J.eq((x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n")), (v.get("n") if v is Dictionary else J.g(v, "n")))) else J.eq((x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n")), (v.get("n") if v is Dictionary else J.g(v, "n"))))
		var a = J.mc_find(L_, _f2)
		if not (a is Array or a is Dictionary or (a and a == a)):
			continue
			pass
		if a is Dictionary: a["dbl"] = 1.0
		else: J.sk(a, "dbl", 1.0)
		var _f3 = func(s = null, x_2 = null):
			return J.add(s, (2.0 if J.t((x_2.get("dbl") if x_2 is Dictionary else J.g(x_2, "dbl"))) else 1.0))
		while (J.gt(J.mc_reduce(L_, _f3, 0.0), L_GameLines.LINE_CAP) and ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0)):
			var _f4 = func(x_3 = null):
				return (not J.t((x_3.get("dbl") if x_3 is Dictionary else J.g(x_3, "dbl"))))
			var i = J.mc_findIndex(L_, _f4)
			J.mc_splice(L_, (0.0 if J.lt(i, 0.0) else i), 1.0)
			pass
		L_GamePlayer.tally("stLineAvenged")
		pass

static func stLineOn():
	return (L_GameLines.LINES_ON if (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) else STORY_ON)

static func stGardenDay(p = null):
	return (1.0 if (((J.t(stLineOn()) and (p is Array or p is Dictionary or (p and p == p))) and J.t((p.get("c") if p is Dictionary else J.g(p, "c")))) and J.ge(L_GameLines.lineN((J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "base") if J.t(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "base")) else J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "name"))), ST_LINE_GARDEN)) else 0.0)

static func stPitTr(u = null, m = null):
	if (((not J.t(stLineOn()) or not (u is Array or u is Dictionary or (u and u == u))) or J.t((u.get("tr") if u is Dictionary else J.g(u, "tr")))) or not (m is Array or m is Dictionary or (m and m == m))):
		return u
		pass
	var k = L_GameLines.lineKind(m)
	if J.lt(L_GameLines.lineN(k), ST_LINE_PIT):
		return u
		pass
	var _f1 = func(x = null):
		return (x.get("t") if x is Dictionary else J.g(x, "t"))
	var _f2 = func(t = null):
		return J.mc_includes(ST_PIT_TR, t)
	var t_1 = J.mc_pop(J.mc_filter(J.mc_map(L_GameLines.lineOf(k), _f1), _f2))
	if (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)):
		if u is Dictionary: u["tr"] = t_1
		else: J.sk(u, "tr", t_1)
		if u is Dictionary: u["trK"] = ST_LINE_PIT_K
		else: J.sk(u, "trK", ST_LINE_PIT_K)
		pass
	return u

static func stFamK(posts = null, m = null):
	if (not J.t(stLineOn()) or not (m is Array or m is Dictionary or (m and m == m))):
		return 1.0
		pass
	var k = L_GameLines.lineKind(m)
	if not J.t(L_GameLines.lineN(k)):
		return 1.0
		pass
	var _f1 = func(x = null):
		return J.eq(L_GameLines.lineKind(x), k)
	var n = J.length_(J.mc_filter(posts, _f1))
	return (1.0 + (J.n(ST_LINE_CRYPT) * J.m_max_v([0.0, (J.n(n) - 1.0)])))

static func stApprGive(a = null, m = null):
	if ((((not J.t(stLineOn()) or not (a is Array or a is Dictionary or (a and a == a))) or not (m is Array or m is Dictionary or (m and m == m))) or J.t((a.get("lnG") if a is Dictionary else J.g(a, "lnG")))) or J.lt(L_GameLines.lineN(L_GameLines.lineKind(m)), ST_LINE_APPR)):
		return null
		pass
	if a is Dictionary: a["lnG"] = 1.0
	else: J.sk(a, "lnG", 1.0)
	L_GameAppr.apprLoy(a, ST_LINE_APPR_LOY)
	L_GamePlayer.tally("stApprLine")

static func lineBest(k = null):
	var L_ = L_GameLines.lineOf(k)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return null
		pass
	var _f1 = func(a = null, b = null):
		return ((J.bor((b.get("st") if b is Dictionary else J.g(b, "st")), 0.0) - J.bor((a.get("st") if a is Dictionary else J.g(a, "st")), 0.0)) if J.t((J.bor((b.get("st") if b is Dictionary else J.g(b, "st")), 0.0) - J.bor((a.get("st") if a is Dictionary else J.g(a, "st")), 0.0))) else (J.bor((b.get("kl") if b is Dictionary else J.g(b, "kl")), 0.0) - J.bor((a.get("kl") if a is Dictionary else J.g(a, "kl")), 0.0)))
	return J.gi(J.mc_sort(J.mc_slice(L_), _f1), 0.0)

static func lineBestTxt(k = null):
	var b = (lineBest(k) if J.t(stLineOn()) else null)
	return ((("best ancestor " + J.s(L_GamePhasesTown.cleanText((b.get("n") if b is Dictionary else J.g(b, "n"))))) + (((" (" + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (b.get("t") if b is Dictionary else J.g(b, "t"))), "name"))) + ")") if (J.t((b.get("t") if b is Dictionary else J.g(b, "t"))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (b.get("t") if b is Dictionary else J.g(b, "t"))))) else "")) if (b is Array or b is Dictionary or (b and b == b)) else "")

static func stVal(v = null):
	return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else J.mc_slice(L_GamePhasesTown.cleanText(J.s(("" if (v == null) else v))), 0.0, 40.0))

static func stEntries(L_ = null, max_ = null):
	var _f1 = func(e = null):
		var _t2 = J.call_static("Array", "isArray", [e])
		var _t3 = (((float(e.size()) if e is Array else J.length_(e)) >= 2.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.gi(ST_CODES, (e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(e_1 = null):
		return J.mc_concat([J.m_max_v([0.0, J.m_floor((J.n((e_1[0] if e_1 is Array and e_1.size() > 0 else J.gi(e_1, 0.0))) if J.t(J.n((e_1[0] if e_1 is Array and e_1.size() > 0 else J.gi(e_1, 0.0)))) else 0.0))]), (e_1[1] if e_1 is Array and e_1.size() > 1 else J.gi(e_1, 1.0))], J.mc_map(J.mc_slice(e_1, 2.0, 4.0), J.fv(stVal)))
	return J.mc_map(J.mc_slice(J.mc_filter((L_ if J.call_static("Array", "isArray", [L_]) else []), _f1), (-J.n(max_))), _f4)

static func stFixM(m = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or (not J.eq(J.typeof_(m), "object"))):
		return null
		pass
	if J.has_key(m, "sty"):
		var L_ = stEntries((m.get("sty") if m is Dictionary else J.g(m, "sty")), ST_MAX)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			if m is Dictionary: m["sty"] = L_
			else: J.sk(m, "sty", L_)
			pass
		else:
			J.del(m, "sty")
			pass
		pass
	if J.has_key(m, "styN"):
		var n = J.m_floor((J.n((m.get("styN") if m is Dictionary else J.g(m, "styN"))) if J.t(J.n((m.get("styN") if m is Dictionary else J.g(m, "styN")))) else 0.0))
		if J.gt(n, 0.0):
			if m is Dictionary: m["styN"] = n
			else: J.sk(m, "styN", n)
			pass
		else:
			J.del(m, "styN")
			pass
		pass
	if J.has_key(m, "styC"):
		var o = {}
		if (J.t((m.get("styC") if m is Dictionary else J.g(m, "styC"))) and J.eq(J.typeof_((m.get("styC") if m is Dictionary else J.g(m, "styC"))), "object")):
			for k in J.iter(J.call_static("Object", "keys", [(m.get("styC") if m is Dictionary else J.g(m, "styC"))])):
				if J.mc_includes(["cr", "sg", "pw"], k):
					var v = J.m_floor((J.n(J.gi((m.get("styC") if m is Dictionary else J.g(m, "styC")), k)) if J.t(J.n(J.gi((m.get("styC") if m is Dictionary else J.g(m, "styC")), k))) else 0.0))
					if J.gt(v, 0.0):
						J.si(o, k, v)
						pass
					pass
				pass
			pass
		if J.t(J.length_(J.call_static("Object", "keys", [o]))):
			if m is Dictionary: m["styC"] = o
			else: J.sk(m, "styC", o)
			pass
		else:
			J.del(m, "styC")
			pass
		pass
	if J.has_key(m, "kl"):
		var o_1 = {}
		var s = 0.0
		if (J.t((m.get("kl") if m is Dictionary else J.g(m, "kl"))) and J.eq(J.typeof_((m.get("kl") if m is Dictionary else J.g(m, "kl"))), "object")):
			for k_1 in J.iter(J.call_static("Object", "keys", [(m.get("kl") if m is Dictionary else J.g(m, "kl"))])):
				if J.mc_includes(ST_KL, k_1):
					var v_1 = J.m_floor((J.n(J.gi((m.get("kl") if m is Dictionary else J.g(m, "kl")), k_1)) if J.t(J.n(J.gi((m.get("kl") if m is Dictionary else J.g(m, "kl")), k_1))) else 0.0))
					if J.gt(v_1, 0.0):
						J.si(o_1, k_1, v_1)
						s = J.add(s, v_1)
						pass
					pass
				pass
			pass
		if (s is Array or s is Dictionary or (s and s == s)):
			if m is Dictionary: m["kl"] = o_1
			else: J.sk(m, "kl", o_1)
			if not J.ge(J.bor((m.get("kills") if m is Dictionary else J.g(m, "kills")), 0.0), s):
				if m is Dictionary: m["kills"] = s
				else: J.sk(m, "kills", s)
				pass
			pass
		else:
			J.del(m, "kl")
			pass
		pass

static func stFixMem(x = null, o = null):
	if ((x.get("st5") if x is Dictionary else J.g(x, "st5")) != null):
		var L_ = stEntries((x.get("st5") if x is Dictionary else J.g(x, "st5")), ST_HEAD)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			if o is Dictionary: o["st5"] = L_
			else: J.sk(o, "st5", L_)
			pass
		pass
	if ((x.get("ln") if x is Dictionary else J.g(x, "ln")) != null):
		var n = J.m_floor((J.n((x.get("ln") if x is Dictionary else J.g(x, "ln"))) if J.t(J.n((x.get("ln") if x is Dictionary else J.g(x, "ln")))) else 0.0))
		if J.gt(n, 0.0):
			if o is Dictionary: o["ln"] = J.m_min_v([L_GameLines.LINE_CAP, n])
			else: J.sk(o, "ln", J.m_min_v([L_GameLines.LINE_CAP, n]))
			pass
		pass

static func stStoryHTML(m = null):
	if not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)):
		return "<div class=\"m-det st-off\"><p class=\"u-sub\">The Ledger keeps no stories in this game.</p></div>"
		pass
	var L_ = ((m.get("sty") if m is Dictionary else J.g(m, "sty")) if J.call_static("Array", "isArray", [(m.get("sty") if m is Dictionary else J.g(m, "sty"))]) else [])
	var k = L_GameLines.lineKind(m)
	var n = L_GameLines.lineN(k)
	var _f1 = func(e = null):
		return (((("<li><span class=\"dim\">" + (("Day " + J.s((e[0] if e is Array and e.size() > 0 else J.gi(e, 0.0)))) if J.t((e[0] if e is Array and e.size() > 0 else J.gi(e, 0.0))) else "")) + "</span> ") + J.s(stLine(e))) + "</li>")
	var rows = J.mc_join(J.mc_map((L_ if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else [[0.0, "old"]]), _f1), "")
	var kl = ((m.get("kl") if m is Dictionary else J.g(m, "kl")) if J.t((m.get("kl") if m is Dictionary else J.g(m, "kl"))) else {})
	var _f2 = func(s = null):
		return J.gt(J.gi(kl, s), 0.0)
	var _f3 = func(s_1 = null):
		return ((J.s(J.gi(ST_KL_NAME, s_1)) + " ") + J.s(J.gi(kl, s_1)))
	var parts = J.mc_map(J.mc_filter(ST_KL, _f2), _f3)
	var rest = (J.bor((m.get("kills") if m is Dictionary else J.g(m, "kills")), 0.0) - J.n(stKlSum(m)))
	var C = ((m.get("styC") if m is Dictionary else J.g(m, "styC")) if J.t((m.get("styC") if m is Dictionary else J.g(m, "styC"))) else {})
	var _f4 = func(x = null):
		return (J.s(L_GamePhasesTown.cleanText((x.get("n") if x is Dictionary else J.g(x, "n")))) + (" (twice)" if J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl"))) else ""))
	return ((((((((((("<div class=\"m-det st-story\"><ol class=\"st-list\">" + ((("<li class=\"dim\">and " + J.s((m.get("styN") if m is Dictionary else J.g(m, "styN")))) + " more, folded away</li>") if J.t((m.get("styN") if m is Dictionary else J.g(m, "styN"))) else "")) + J.s(rows)) + "</ol>") + "<div><b>Kills</b><span>") + J.s(J.bor((m.get("kills") if m is Dictionary else J.g(m, "kills")), 0.0))) + (((": " + J.mc_join(parts, ", ")) + ((", before the Ledger counted " + J.s(rest)) if J.gt(rest, 0.0) else "")) if J.t((float(parts.size()) if parts is Array else J.length_(parts))) else "")) + "</span></div>") + ((((("<div><b>Line</b><span>" + J.s(L_GameLines.lineTxt(k))) + "; ancestors ") + J.mc_join(J.mc_map(L_GameLines.lineOf(k), _f4), ", ")) + "</span></div>") if (n is Array or n is Dictionary or (n and n == n)) else "")) + ((((("<div><b>The crypt</b><span>Held its post through " + J.s((C.get("cr") if C is Dictionary else J.g(C, "cr")))) + " raid") + ("s" if J.gt((C.get("cr") if C is Dictionary else J.g(C, "cr")), 1.0) else "")) + "</span></div>") if J.t((C.get("cr") if C is Dictionary else J.g(C, "cr"))) else "")) + ((((("<div><b>The walls</b><span>Held " + J.s((C.get("sg") if C is Dictionary else J.g(C, "sg")))) + " siege") + ("s" if J.gt((C.get("sg") if C is Dictionary else J.g(C, "sg")), 1.0) else "")) + "</span></div>") if J.t((C.get("sg") if C is Dictionary else J.g(C, "sg"))) else "")) + "</div>")

static func stShapeHTML(m = null):
	var L_ = ((m.get("sty") if m is Dictionary else J.g(m, "sty")) if J.call_static("Array", "isArray", [(m.get("sty") if m is Dictionary else J.g(m, "sty"))]) else [])
	var _f1 = func(c = null):
		var _f2 = func(e = null):
			return J.eq((e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0)), c)
		return J.mc_find(L_, _f2)
	var from = _f1
	var _f3 = func(a = null, b = null, c_1 = null):
		return ((((("<div><b>" + J.s(a)) + "</b><span>") + J.s(b)) + (((" <span class=\"dim\">&middot; " + J.s(c_1)) + "</span>") if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else "")) + "</span></div>")
	var row = _f3
	var _f4 = func(t = null):
		return J.gi(L_GameSkillsMarket.TRAITS, t)
	var tr = J.mc_filter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f4)
	var _f5 = func(t_1 = null):
		return J.gi(L_GameSkillsMarket.COMPOUND, t_1)
	var comp = J.mc_filter(tr, _f5)
	var _f6 = func(t_2 = null):
		return (not J.t(J.gi(L_GameSkillsMarket.COMPOUND, t_2)))
	var plain = J.mc_filter(tr, _f6)
	var k = L_GameLines.lineKind(m)
	var n = L_GameLines.lineN(k)
	var gr = J.fcall(from, ["gr"])
	var _f7 = func(e_1 = null):
		return J.mc_includes(ST_ORIGIN, (e_1[1] if e_1 is Array and e_1.size() > 1 else J.gi(e_1, 1.0)))
	var origin = J.mc_find(L_, _f7)
	var _f8 = func(t_3 = null, i = null):
		var _f9 = func(c_2 = null):
			return J.mc_toLowerCase(c_2)
		return ("its evolution" if (t_3 is String and t_3 == "commander") else ("its graft" if ((J.t((m.get("graft") if m is Dictionary else J.g(m, "graft"))) and (i is float and i == 0.0)) and (gr is Array or gr is Dictionary or (gr and gr == gr))) else ((J.mc_replace(stLine(origin), _RE0, _f9) if (origin is Array or origin is Dictionary or (origin and origin == origin)) else "its raising") if (i is float and i == 0.0) else "evolution or fusion")))
	var tSrc = _f8
	var h = "<div class=\"m-det st-shape\">"
	var _f10 = func(t_4 = null, i_1 = null):
		var w = J.fcall(tSrc, [t_4, i_1])
		return (((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t_4), "name")) + " (") + J.s((w if J.mc_test(_RE1, w) else ("from " + J.s(w))))) + ")")
	var _t11 = J.mc_join(J.mc_map(plain, _f10), ", ")
	h = J.add(h, J.fcall(row, ["Traits", (_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else "none"), J.mc_join(J.mc_filter([((("Pit reroll (" + J.s(L_GamePit.PIT_REROLL)) + " tokens)") if ((L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) and J.t(L_GamePit.pitOpen())) else ""), "fusion can add"], J.builtin("Boolean")), ", ")]))
	if J.t((float(comp.size()) if comp is Array else J.length_(comp))):
		var _f12 = func(t_5 = null):
			return J.g(J.gi(L_GameSkillsMarket.TRAITS, t_5), "name")
		h = J.add(h, J.fcall(row, ["Compound", J.mc_join(J.mc_map(comp, _f12), ", "), "the Fever Pit, fusion"]))
		pass
	var _f13 = func(x = null):
		return (J.g(J.gi(L_GameSkillsMarket.MARK, x), "name") if J.t(J.gi(L_GameSkillsMarket.MARK, x)) else x)
	var _t14 = J.mc_join(J.mc_map(((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else []), _f13), ", ")
	h = J.add(h, J.fcall(row, ["Mark", (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else ("a choice waits on the Army page" if J.t(L_GameSkillsMarket.markPend(m)) else "none yet")), ("fixed" if J.t(J.length_(((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else []))) else "at Elder and Eternal")]))
	h = J.add(h, J.fcall(row, ["Specialization", (J.g(J.gi(L_GameArmy.SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))), "name") if (J.t((m.get("spec") if m is Dictionary else J.g(m, "spec"))) and J.t(J.gi(L_GameArmy.SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))))) else "none"), ("fixed" if J.t((m.get("spec") if m is Dictionary else J.g(m, "spec"))) else "at Elder")]))
	h = J.add(h, J.fcall(row, ["Charm", (J.g(J.gi(L_GameKits.KITS, J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k")), "name") if (J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) and J.t(J.gi(L_GameKits.KITS, J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k")))) else "none"), "the charm workbench"]))
	if (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), L_GameArmy.MA_AT) and J.t(J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))))):
		h = J.add(h, J.fcall(row, ["Active", J.g(J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "name"), "from its role"]))
		pass
	if J.t((m.get("cons") if m is Dictionary else J.g(m, "cons"))):
		var _f15 = func(s = null):
			return J.gi(L_GameWorkshop.CONS_SLOT_NAME, s)
		var _f16 = func(s_1 = null):
			return J.gi(L_GameWorkshop.CONS_SLOT_NAME, s_1)
		h = J.add(h, J.fcall(row, ["Construct", J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(m.get("cons") if m is Dictionary else J.g(m, "cons"))]), _f15), _f16), ", "), "the Workshop"]))
		pass
	if J.t((m.get("graft") if m is Dictionary else J.g(m, "graft"))):
		h = J.add(h, J.fcall(row, ["Graft", (m.get("graft") if m is Dictionary else J.g(m, "graft")), "the grave garden"]))
		pass
	h = J.add(h, J.fcall(row, ["Line", ((J.s(L_GameLines.lineTxt(k)) + (((" (it rose from a line of " + J.s((m.get("lin") if m is Dictionary else J.g(m, "lin")))) + ")") if J.t((m.get("lin") if m is Dictionary else J.g(m, "lin"))) else "")) if (n is Array or n is Dictionary or (n and n == n)) else "none yet"), ("grows as its kind falls as Elders" if (n is Array or n is Dictionary or (n and n == n)) else "")]))
	return (J.s(h) + "</div>")

static func stHeadHTML(e = null):
	if ((not (e is Array or e is Dictionary or (e and e == e)) or not J.call_static("Array", "isArray", [(e.get("st5") if e is Dictionary else J.g(e, "st5"))])) or not J.t(J.length_((e.get("st5") if e is Dictionary else J.g(e, "st5"))))):
		return ""
		pass
	var _f1 = func(x = null):
		return stLine(x)
	return ((("<div class=\"u-sub mem-st\">" + J.mc_join(J.mc_filter(J.mc_map((e.get("st5") if e is Dictionary else J.g(e, "st5")), _f1), J.builtin("Boolean")), " &middot; ")) + "</div>") + ((("<div class=\"u-sub mem-ln\">Line of " + J.s((e.get("ln") if e is Dictionary else J.g(e, "ln")))) + "</div>") if J.t((e.get("ln") if e is Dictionary else J.g(e, "ln"))) else ""))

static func stFellHTML(r = null):
	if (((not (STORY_ON is Array or STORY_ON is Dictionary or (STORY_ON and STORY_ON == STORY_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not J.call_static("Array", "isArray", [(r.get("stF") if r is Dictionary else J.g(r, "stF"))])) or not J.t(J.length_((r.get("stF") if r is Dictionary else J.g(r, "stF"))))):
		return ""
		pass
	var M = ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])
	var _f1 = func(nk = null):
		var _f2 = func(x = null):
			return J.eq((x.get("nick") if x is Dictionary else J.g(x, "nick")), nk)
		var e = J.mc_find(M, _f2)
		if not (e is Array or e is Dictionary or (e and e == e)):
			return ""
			pass
		return (((("<li><b>" + J.s(L_GamePhasesTown.cleanText(nk))) + "</b>: ") + J.mc_join(J.mc_filter(J.mc_map(J.mc_slice(((e.get("st5") if e is Dictionary else J.g(e, "st5")) if J.t((e.get("st5") if e is Dictionary else J.g(e, "st5"))) else []), (-2.0)), J.fv(stLine)), J.builtin("Boolean")), "; ")) + "</li>")
	var rows = J.mc_filter(J.mc_map((r.get("stF") if r is Dictionary else J.g(r, "stF")), _f1), J.builtin("Boolean"))
	return ((("<div class=\"st-fell\"><p class=\"group-h\">The fallen</p><ul>" + J.mc_join(rows, "")) + "</ul></div>") if J.t((float(rows.size()) if rows is Array else J.length_(rows))) else "")

static func stNameWhere(nm = null):
	var _f1 = func(m = null):
		return (J.eq((m.get("nick") if m is Dictionary else J.g(m, "nick")), nm) if (m is Array or m is Dictionary or (m and m == m)) else m)
	if J.mc_some(stMins(), _f1):
		return "in your army"
		pass
	var _f2 = func(e = null):
		return J.eq((e.get("nick") if e is Dictionary else J.g(e, "nick")), nm)
	return ("on its headstone" if J.mc_some(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f2) else "")

static func stCodexHTML():
	return (((("<p class=\"group-h\">A minion's story</p>" + J.s(L_UiCodex.cxP((("Every minion keeps a story from the day it rose: where it came from, what it became, its bouts, its nights in the crypt, its sieges, and how it fell. The card's Story view shows it, the Shaping view says where each trait, mark and charm came from and what can still change it, and a headstone keeps the last " + J.s(ST_HEAD)) + " entries.")))) + J.s(L_UiCodex.cxP((("Kills count wherever they are taken: gates, sieges, the crypt, expeditions (shared by the squad) and the Pit (at half). At " + J.s(L_GameArmy.NAME_AT)) + " a name is written in the Ledger, a crypt guard's too.")))) + "<p class=\"group-h\">What a bloodline gives</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("The grave garden", (("A body of a kind whose line is " + J.s(ST_LINE_GARDEN)) + "+ ripens a day sooner.")), L_UiCodex.cxRow("The Pit", (("A fighter of a line of " + J.s(ST_LINE_PIT)) + "+ starts each bout with its line's best trait at half strength.")), L_UiCodex.cxRow("The crypt", (("Posts of the same kind in one room fight " + J.s(J.m_round((J.n(ST_LINE_CRYPT) * 100.0)))) + "% harder for each kin past the first.")), L_UiCodex.cxRow("Apprentices", (((("An apprentice given a minion of a line of " + J.s(ST_LINE_APPR)) + "+ grows more loyal (+") + J.s(ST_LINE_APPR_LOY)) + ", once).")), L_UiCodex.cxRow("Nemeses", "Avenging a nemesis makes each of its victims count twice in their line."), L_UiCodex.cxRow("Raising", "The raise card shows each body's line and its best ancestor.")])))

static var _RE0 = J.re("^\\w", "")
static var _RE1 = J.re("^(taken|raised|rose|built|grown|bought|reclaimed) ", "")
