# Translated from src/game-lines.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameLines
extends RefCounted

static var LINES_ON = null
static var LINE_CAP = null
static var LINE_K = null
static var LINE_TR = null
static var LINE_LV_AT = null
static var LINE_MARK_AT = null
static var LINE_STAGE = null
static var RETIRE_YARD = null

static func _top():
	LINES_ON = true
	LINE_CAP = 8.0
	LINE_K = [0.0, 0.03, 0.06, 0.09, 0.09, 0.12, 0.12, 0.12, 0.15]
	LINE_TR = [0.0, 0.0, 0.25, 0.5, 0.5, 1.0, 1.0, 1.0, 1.0]
	LINE_LV_AT = 5.0
	LINE_MARK_AT = 8.0
	LINE_STAGE = 2.0
	RETIRE_YARD = 1.0
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("dynasty"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("retired"), 10.0)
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
	J.mc_forEach([["ln_dynasty", "Dynasty", "Grow a line of eight ancestors.", _f1, {"mpow": 5.0}, 4.0], ["ln_retire", "Honorable Discharge", "Retire ten minions.", _f2, {"hpp": 3.0}, 3.0]], _f3)
	var _f4 = func():
		var _f5 = func(m = null):
			return J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), LINE_STAGE)
		var _t6 = (LINES_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.mc_some(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f5) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "lines", "t": "Bloodlines", "m": "An Elder or older minion that falls adds an ancestor to its kind's line. Every minion of that kind raised later inherits from the line: more strength, and in time its ancestors' traits. With the Charnel Yard you can retire an Elder you have outgrown: it goes to the Memorial with a headstone and counts twice in its line.", "when": _f4})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["lines"] = ["sys", "army"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "lines", ["sys", "army"])

static func lineKind(m = null):
	return (((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))) if (m is Array or m is Dictionary or (m and m == m)) else m)

static func lineOf(k = null):
	return (J.gi((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), k) if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")))) and J.call_static("Array", "isArray", [J.gi((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), k)])) else [])

static func lineN(k = null):
	var _f1 = func(a = null, x = null):
		return J.add(a, (2.0 if (J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl"))) or J.t(L_GamePantheon.godAncDbl(x))) else 1.0))
	return J.m_min_v([LINE_CAP, J.mc_reduce(lineOf(k), _f1, 0.0)])

static func lineCan(m = null):
	var _t1 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t(((not not (m is Array or m is Dictionary or (m and m == m))) if (LINES_ON is Array or LINES_ON is Dictionary or (LINES_ON and LINES_ON == LINES_ON)) else LINES_ON)) else ((not not (m is Array or m is Dictionary or (m and m == m))) if (LINES_ON is Array or LINES_ON is Dictionary or (LINES_ON and LINES_ON == LINES_ON)) else LINES_ON))
	var _t2 = ((not J.t((m.get("knight") if m is Dictionary else J.g(m, "knight")))) if J.t(((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), LINE_STAGE) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return ((not not J.t(lineKind(m))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func lineAdd(m = null, dbl = null):
	if not J.t(lineCan(m)):
		return false
		pass
	dbl = (dbl if (dbl is Array or dbl is Dictionary or (dbl and dbl == dbl)) else L_GameMarks.mkSaintLine())
	var k = lineKind(m)
	if L_GameData.S is Dictionary: L_GameData.S["lines"] = ((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if (J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) and J.eq(J.typeof_((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))), "object")) else {})
	else: J.sk(L_GameData.S, "lines", ((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if (J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) and J.eq(J.typeof_((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))), "object")) else {}))
	var _t1 = J.mc_slice(lineOf(k))
	J.si((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")), k, _t1)
	var L_ = _t1
	var _f2 = func(t = null):
		return J.gi(L_GameSkillsMarket.TRAITS, t)
	var _t3 = J.gi(J.mc_slice(J.mc_filter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f2), (-1.0)), 0.0)
	var best = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)
	J.mc_push(L_, J.call_static("Object", "assign", [{"n": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "st": J.bor((m.get("stage") if m is Dictionary else J.g(m, "stage")), 0.0)}, ({"t": best} if (best is Array or best is Dictionary or (best and best == best)) else {}), ({"mk": J.gi((m.get("marks") if m is Dictionary else J.g(m, "marks")), 0.0)} if (J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) and J.t(J.length_((m.get("marks") if m is Dictionary else J.g(m, "marks"))))) else {}), ({"kl": (m.get("kills") if m is Dictionary else J.g(m, "kills"))} if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else {}), ({"dbl": 1.0} if (dbl is Array or dbl is Dictionary or (dbl and dbl == dbl)) else {})]))
	var _f4 = func(a = null, x = null):
		return J.add(a, (2.0 if J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl"))) else 1.0))
	while (J.gt(J.mc_reduce(L_, _f4, 0.0), LINE_CAP) and ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0)):
		var _f5 = func(x_1 = null):
			return (not J.t((x_1.get("dbl") if x_1 is Dictionary else J.g(x_1, "dbl"))))
		var i = J.mc_findIndex(L_, _f5)
		J.mc_splice(L_, (0.0 if J.lt(i, 0.0) else i), 1.0)
		pass
	L_GamePlayer.tally("ancestors")
	if J.ge(lineN(k), LINE_CAP):
		L_GamePlayer.tally("dynasty")
		pass
	L_GamePantheon.deedAt("lines", "anc")
	var _f6 = func(e = null):
		return (J.eq((e[3] if e is Array and e.size() > 3 else J.gi(e, 3.0)), "preserved") if J.t(J.eq((e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0)), "rs")) else J.eq((e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0)), "rs"))
	if J.mc_some(((m.get("sty") if m is Dictionary else J.g(m, "sty")) if J.t((m.get("sty") if m is Dictionary else J.g(m, "sty"))) else []), _f6):
		L_GamePantheon.deedAt("lines", "pres")
		pass
	if J.ge(lineN(k), 8.0):
		L_GamePantheon.deedAt("lines", "line8")
		pass
	return true

static func lineK(m = null):
	var _t2 = null
	if (((LINES_ON is Array or LINES_ON is Dictionary or (LINES_ON and LINES_ON == LINES_ON)) and (m is Array or m is Dictionary or (m and m == m))) and J.t((m.get("lin") if m is Dictionary else J.g(m, "lin")))):
		var _t3 = J.gi(LINE_K, J.m_min_v([LINE_CAP, J.bor((m.get("lin") if m is Dictionary else J.g(m, "lin")), 0.0)]))
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)
	else:
		_t2 = 0.0
	return _t2

static func lineRise(m = null):
	if ((not (LINES_ON is Array or LINES_ON is Dictionary or (LINES_ON and LINES_ON == LINES_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))):
		return null
		pass
	var k = lineKind(m)
	var n = J.m_min_v([LINE_CAP, J.add(lineN(k), (L_GameWx.wxK("lines", "step", 0.0) if J.t(lineN(k)) else 0.0))])
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	if m is Dictionary: m["lin"] = n
	else: J.sk(m, "lin", n)
	var _f1 = func(x = null):
		return (J.gi(L_GameSkillsMarket.TRAITS, (x.get("t") if x is Dictionary else J.g(x, "t"))) if J.t((x.get("t") if x is Dictionary else J.g(x, "t"))) else (x.get("t") if x is Dictionary else J.g(x, "t")))
	var L_ = J.mc_filter(lineOf(k), _f1)
	var t = null
	if ((J.t((float(L_.size()) if L_ is Array else J.length_(L_))) and J.gt(J.gi(LINE_TR, n), 0.0)) and (J.m_random() < (J.n(J.gi(LINE_TR, n)) * J.n(L_GamePantheon.godLineTr())))):
		t = J.g(J.gi(L_, J.m_floor((J.m_random() * (float(L_.size()) if L_ is Array else J.length_(L_))))), "t")
		if not J.mc_includes((m.get("traits") if m is Dictionary else J.g(m, "traits")), t):
			J.si((m.get("traits") if m is Dictionary else J.g(m, "traits")), 0.0, t)
			L_GamePlayer.tally("lineTraits")
			pass
		pass
	if J.ge(n, LINE_LV_AT):
		if m is Dictionary: m["lvl"] = J.m_max_v([(m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 1.0)])])
		else: J.sk(m, "lvl", J.m_max_v([(m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 1.0)])]))
		pass
	return {"n": n, "t": t}

static func lineMark(m = null):
	if (((((not (LINES_ON is Array or LINES_ON is Dictionary or (LINES_ON and LINES_ON == LINES_ON)) or not (m is Array or m is Dictionary or (m and m == m))) or J.lt(J.bor((m.get("lin") if m is Dictionary else J.g(m, "lin")), 0.0), LINE_MARK_AT)) or (not J.eq((m.get("stage") if m is Dictionary else J.g(m, "stage")), (L_GameSkillsMarket.MARK_AT[0] if L_GameSkillsMarket.MARK_AT is Array and L_GameSkillsMarket.MARK_AT.size() > 0 else J.gi(L_GameSkillsMarket.MARK_AT, 0.0))))) or (not J.eq(J.typeof_(J.fv(L_GameSkillsMarket.markPend)), "function"))) or not J.t(L_GameSkillsMarket.markPend(m))):
		return null
		pass
	var _f1 = func(x = null):
		return (x.get("mk") if x is Dictionary else J.g(x, "mk"))
	var want = J.mc_filter(J.mc_map(lineOf(lineKind(m)), _f1), J.builtin("Boolean"))
	var opts = L_GameSkillsMarket.markOpts(m)
	var _f2 = func(x_1 = null):
		return J.mc_includes(opts, x_1)
	var _t3 = J.mc_find(want, _f2)
	var k = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (opts[0] if opts is Array and opts.size() > 0 else J.gi(opts, 0.0)))
	if (k is Array or k is Dictionary or (k and k == k)):
		var _t4 = ((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else [])
		if m is Dictionary: m["marks"] = _t4
		else: J.sk(m, "marks", _t4)
		J.mc_push(_t4, k)
		L_GamePlayer.tally("lineMarks")
		L_GameStory.stAdd(m, "mk", k)
		pass

static func lineTxt(k = null):
	var n = lineN(k)
	return ((((((((("Line of " + J.s(k)) + ": ") + J.s(n)) + " ancestor") + ("s" if J.gt(n, 1.0) else "")) + ", +") + J.s(J.m_round((J.n(J.gi(LINE_K, n)) * 100.0)))) + "%") if (n is Array or n is Dictionary or (n and n == n)) else "")

static func retireCan(m = null):
	var _t1 = (lineCan(m) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.ge(L_GamePhasesTown.bl("yard"), RETIRE_YARD) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return (J.mc_includes(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), m) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)

static func retire(uid = null):
	var m = L_GamePhasesTown.findMinion(uid)
	if not J.t(retireCan(m)):
		return false
		pass
	lineAdd(m, true)
	L_GameRuns.returnGear(m)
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
	var e = L_GamePhasesTown.memorialize(m, {"ret": 1.0})
	if (e is Array or e is Dictionary or (e and e == e)):
		if e is Dictionary: e["hs"] = J.m_max_v([1.0, J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0)])
		else: J.sk(e, "hs", J.m_max_v([1.0, J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0)]))
		pass
	L_GamePlayer.tally("retired")
	L_GamePantheon.deedAt("lines", "retire")
	L_GamePlayer.syncArmy()
	return true

static func lineFix(g = null):
	if not J.has_key(g, "lines"):
		return null
		pass
	var o = {}
	if (J.t((g.get("lines") if g is Dictionary else J.g(g, "lines"))) and J.eq(J.typeof_((g.get("lines") if g is Dictionary else J.g(g, "lines"))), "object")):
		for k in J.keys((g.get("lines") if g is Dictionary else J.g(g, "lines"))):
			var L_ = (J.gi((g.get("lines") if g is Dictionary else J.g(g, "lines")), k) if J.call_static("Array", "isArray", [J.gi((g.get("lines") if g is Dictionary else J.g(g, "lines")), k)]) else [])
			var _f1 = func(x = null):
				return (J.eq(J.typeof_((x.get("n") if x is Dictionary else J.g(x, "n"))), "string") if J.t((J.eq(J.typeof_(x), "object") if (x is Array or x is Dictionary or (x and x == x)) else x)) else (J.eq(J.typeof_(x), "object") if (x is Array or x is Dictionary or (x and x == x)) else x))
			var _f2 = func(x_1 = null):
				return J.call_static("Object", "assign", [{"n": J.mc_slice((x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n")), 0.0, 40.0), "d": J.bor((x_1.get("d") if x_1 is Dictionary else J.g(x_1, "d")), 0.0), "st": J.bor((x_1.get("st") if x_1 is Dictionary else J.g(x_1, "st")), 0.0)}, ({"t": (x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t"))} if (J.t((x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t"))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t"))))) else {}), ({"mk": (x_1.get("mk") if x_1 is Dictionary else J.g(x_1, "mk"))} if (J.t((x_1.get("mk") if x_1 is Dictionary else J.g(x_1, "mk"))) and J.t(J.gi(L_GameSkillsMarket.MARK, (x_1.get("mk") if x_1 is Dictionary else J.g(x_1, "mk"))))) else {}), ({"kl": J.bor((x_1.get("kl") if x_1 is Dictionary else J.g(x_1, "kl")), 0.0)} if J.gt((x_1.get("kl") if x_1 is Dictionary else J.g(x_1, "kl")), 0.0) else {}), ({"dbl": 1.0} if J.t((x_1.get("dbl") if x_1 is Dictionary else J.g(x_1, "dbl"))) else {})])
			var c = J.mc_map(J.mc_slice(J.mc_filter(L_, _f1), (-J.n(LINE_CAP))), _f2)
			if J.t((float(c.size()) if c is Array else J.length_(c))):
				var _o3 = o
				var _k4 = J.mc_slice(J.s(k), 0.0, 60.0)
				var _t5 = c
				J.si(_o3, _k4, _t5)
				pass
			pass
		pass
	if g is Dictionary: g["lines"] = o
	else: J.sk(g, "lines", o)
	for m in J.iter(J.mc_concat(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else []), ((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else []))):
		if ((m is Array or m is Dictionary or (m and m == m)) and J.has_key(m, "lin")):
			var n = J.m_floor(J.n((m.get("lin") if m is Dictionary else J.g(m, "lin"))))
			if J.gt(n, 0.0):
				if m is Dictionary: m["lin"] = J.m_min_v([LINE_CAP, n])
				else: J.sk(m, "lin", J.m_min_v([LINE_CAP, n]))
				pass
			else:
				J.del(m, "lin")
				pass
			pass
		pass

