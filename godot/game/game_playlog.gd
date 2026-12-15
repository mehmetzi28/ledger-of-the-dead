# Translated from src/game-playlog.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePlaylog
extends RefCounted

static var CH_SYS = null
static var CH_KIND = null
static var CH_SEEDED = null
static var CH_HIST_KEY = null
static var CH_HIST_N = null
static var PLOG_KEY = null
static var PLOG_MAX = null
static var PLOG_IDLE = null
static var PLOG_FLUSH = null
static var PLOG_TOWN = null
static var PLOG_TABS = null
static var PLOG_BOT = null
static var PLOG = null
static var PLOG_OF = null
static var PLOG_RUN = null
static var PLOG_DIRTY = null
static var PLOG_AT = null
static var PLOG_TAB = null
static var PLOG_HIT = null

static func _top():
	CH_SYS = {"dawn": 1.0, "shop": 2.0, "room": 3.0, "doors": 4.0, "curse": 5.0, "floor": 6.0, "start": 7.0}
	CH_KIND = {"fight": 0.0, "elite": 1.0, "nem": 2.0}
	CH_SEEDED = J.data("game_playlog", "CH_SEEDED")
	CH_HIST_KEY = "lotd-codes"
	CH_HIST_N = 20.0
	PLOG_KEY = "lotd-log"
	PLOG_MAX = 2000000.0
	PLOG_IDLE = 60000.0
	PLOG_FLUSH = 30000.0
	PLOG_TOWN = J.data("game_playlog", "PLOG_TOWN")
	PLOG_TABS = ["gates", "tower", "gear", "market", "army", "town", "skills", "titles", "lore", "codex", "bes", "hist", "rec", "mem", "help", "play", "settings"]
	PLOG_BOT = {"tpr": [3.4, 4.1, 5.1, 3.0, 3.7, 3.0, 1.7], "clr": [92.0, 94.0, 95.0, 95.0, 92.0, 96.0, 99.0]}
	PLOG = null
	PLOG_OF = null
	PLOG_RUN = null
	PLOG_DIRTY = false
	PLOG_AT = 0.0
	PLOG_TAB = null
	PLOG_HIT = null

static func chOn():
	return (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")))) and J.is_finite_(J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "s"))))

static func chRng(_a0 = null, _a1 = null, _a2 = null, _a3 = null, _a4 = null, _a5 = null, _a6 = null, _a7 = null, _a8 = null, _a9 = null, _a10 = null, _a11 = null, _a12 = null, _a13 = null, _a14 = null, _a15 = null):
	var _arguments = J.rest_args([_a0, _a1, _a2, _a3, _a4, _a5, _a6, _a7, _a8, _a9, _a10, _a11, _a12, _a13, _a14, _a15])
	return L_GameRivalTrials.trialRng(J.mcall(J.fv(L_GameRivalTrials.dayHash), "apply", [null, J.mc_concat([J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "s")], J.mc_slice(_arguments))]), 0.0)

static func chSeeded(fn = null, _a0 = null, _a1 = null, _a2 = null, _a3 = null, _a4 = null, _a5 = null, _a6 = null, _a7 = null, _a8 = null, _a9 = null, _a10 = null, _a11 = null, _a12 = null, _a13 = null, _a14 = null, _a15 = null):
	var _arguments = J.rest_args([fn, _a0, _a1, _a2, _a3, _a4, _a5, _a6, _a7, _a8, _a9, _a10, _a11, _a12, _a13, _a14, _a15])
	if not J.t(chOn()):
		return J.fcall(fn, [])
		pass
	var R0 = J.g(J.builtin("Math"), "random")
	J.sk(J.builtin("Math"), "random", J.mcall(J.fv(chRng), "apply", [null, J.mc_slice(_arguments, 1.0)]))
	var _xs1 = J.exc_save()
	var _rv2 = J.fcall(fn, [])
	J.sk(J.builtin("Math"), "random", R0)
	return _rv2
	pass
	J.sk(J.builtin("Math"), "random", R0)
	J.exc_restore(_xs1)

static func chRules(iron = null, c = null):
	c = L_GameModes.custClamp((c if (c is Array or c is Dictionary or (c and c == c)) else {}))
	var v = 0.0
	var i = ((float(L_GameModes.CUSTOM_IDS.size()) if L_GameModes.CUSTOM_IDS is Array else J.length_(L_GameModes.CUSTOM_IDS)) - 1.0)
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not (J.ge(i, 0.0)):
			break
		v = ((J.n(v) * 32.0) + J.m_round(J.div(J.n(J.gi(c, J.gi(L_GameModes.CUSTOM_IDS, i))), 10.0)))
		pass
	return ((J.n(v) * 2.0) + (1.0 if (iron is Array or iron is Dictionary or (iron and iron == iron)) else 0.0))

static func chCheck(s = null, r = null):
	return J.mc_toUpperCase(J.mc_toString(J.mod(L_GameRivalTrials.dayHash(s, r, 36.0), 36.0), 36.0))

static func chEncode(seed_ = null, iron = null, c = null):
	seed_ = J.ushr(seed_, 0.0)
	var r = chRules(iron, c)
	return (((J.mc_toUpperCase(J.mc_toString(seed_, 36.0)) + "-") + J.mc_toUpperCase(J.mc_toString(r, 36.0))) + J.s(chCheck(seed_, r)))

static func chDecode(code = null):
	var m = J.mc_match(J.mc_replace(J.mc_toUpperCase(J.s((code if (code is Array or code is Dictionary or (code and code == code)) else ""))), J.re("\\s+", "g"), ""), _RE0)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return null
		pass
	var s = J.parse_int((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), 36.0)
	var r = J.parse_int((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), 36.0)
	if ((not (J.ge(s, 0.0) and J.le(s, 4294967295.0)) or not J.ge(r, 0.0)) or (not J.eq(chCheck(s, r), (m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))))):
		return null
		pass
	var c = {}
	var v = J.m_floor(J.div(J.n(r), 2.0))
	for k in J.iter(L_GameModes.CUSTOM_IDS):
		J.si(c, k, (J.mod(v, 32.0) * 10.0))
		v = J.m_floor(J.div(J.n(v), 32.0))
		pass
	if (v is Array or v is Dictionary or (v and v == v)):
		return null
		pass
	var cc = L_GameModes.custClamp(c)
	var _f1 = func(k_1 = null):
		return (not J.eq(J.gi(cc, k_1), J.gi(c, k_1)))
	if J.mc_some(L_GameModes.CUSTOM_IDS, _f1):
		return null
		pass
	return {"s": s, "iron": (not not J.t(J.mod(r, 2.0))), "c": cc}

static func chRandom(iron = null, c = null):
	return chEncode(J.m_floor((J.m_random() * 4294967296.0)), iron, c)

static func newChallenge(code = null):
	var d = chDecode(code)
	if not (d is Array or d is Dictionary or (d and d == d)):
		return false
		pass
	var R0 = J.g(J.builtin("Math"), "random")
	J.sk(J.builtin("Math"), "random", L_GameRivalTrials.trialRng(L_GameRivalTrials.dayHash((d.get("s") if d is Dictionary else J.g(d, "s")), (CH_SYS.get("start") if CH_SYS is Dictionary else J.g(CH_SYS, "start"))), 0.0))
	var _xs1 = J.exc_save()
	L_GameModes.newGameMode(("iron" if J.t((d.get("iron") if d is Dictionary else J.g(d, "iron"))) else "custom"), (d.get("c") if d is Dictionary else J.g(d, "c")))
	pass
	if J.exc == null:
		if (J.t((d.get("iron") if d is Dictionary else J.g(d, "iron"))) and not J.t(L_GameModes.custNorm((d.get("c") if d is Dictionary else J.g(d, "c"))))):
			if L_GameData.S is Dictionary: L_GameData.S["custom"] = (d.get("c") if d is Dictionary else J.g(d, "c"))
			else: J.sk(L_GameData.S, "custom", (d.get("c") if d is Dictionary else J.g(d, "c")))
			pass
		pass
	J.sk(J.builtin("Math"), "random", R0)
	J.exc_restore(_xs1)
	if L_GameData.S is Dictionary: L_GameData.S["code"] = {"c": chEncode((d.get("s") if d is Dictionary else J.g(d, "s")), (d.get("iron") if d is Dictionary else J.g(d, "iron")), (d.get("c") if d is Dictionary else J.g(d, "c"))), "s": (d.get("s") if d is Dictionary else J.g(d, "s"))}
	else: J.sk(L_GameData.S, "code", {"c": chEncode((d.get("s") if d is Dictionary else J.g(d, "s")), (d.get("iron") if d is Dictionary else J.g(d, "iron")), (d.get("c") if d is Dictionary else J.g(d, "c"))), "s": (d.get("s") if d is Dictionary else J.g(d, "s"))})
	L_GamePlayer.notify((("Challenge " + J.s(J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"))) + ": the same valley for everyone who plays this code."), "ok")
	chHistNote()
	return true

static func codeOf():
	return (J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c") if J.t(chOn()) else "")

static func codeFix(g = null):
	if not J.has_key(g, "code"):
		return null
		pass
	var c = (g.get("code") if g is Dictionary else J.g(g, "code"))
	var d = (chDecode((c.get("c") if c is Dictionary else J.g(c, "c"))) if J.t((J.eq(J.typeof_(c), "object") if (c is Array or c is Dictionary or (c and c == c)) else c)) else (J.eq(J.typeof_(c), "object") if (c is Array or c is Dictionary or (c and c == c)) else c))
	if ((d is Array or d is Dictionary or (d and d == d)) and J.eq((d.get("s") if d is Dictionary else J.g(d, "s")), (c.get("s") if c is Dictionary else J.g(c, "s")))):
		var o = {"c": chEncode((d.get("s") if d is Dictionary else J.g(d, "s")), (d.get("iron") if d is Dictionary else J.g(d, "iron")), (d.get("c") if d is Dictionary else J.g(d, "c"))), "s": (d.get("s") if d is Dictionary else J.g(d, "s"))}
		if J.gt((c.get("t0") if c is Dictionary else J.g(c, "t0")), 0.0):
			if o is Dictionary: o["t0"] = J.m_floor((c.get("t0") if c is Dictionary else J.g(c, "t0")))
			else: J.sk(o, "t0", J.m_floor((c.get("t0") if c is Dictionary else J.g(c, "t0"))))
			pass
		if g is Dictionary: g["code"] = o
		else: J.sk(g, "code", o)
		pass
	else:
		J.del(g, "code")
		pass

static func chHist():
	var _xs1 = J.exc_save()
	var _t2 = J.call_static("localStorage", "getItem", [CH_HIST_KEY])
	var h = J.call_static("JSON", "parse", [(_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "[]")])
	pass
	if J.exc == null:
		var _f3 = func(x = null):
			return (J.eq(J.typeof_((x.get("c") if x is Dictionary else J.g(x, "c"))), "string") if (x is Array or x is Dictionary or (x and x == x)) else x)
		return (J.mc_slice(J.mc_filter(h, _f3), 0.0, CH_HIST_N) if J.call_static("Array", "isArray", [h]) else [])
		pass
	if J.exc != null:
		var e = J.exc_take()
		return []
		pass
	J.exc_restore(_xs1)

static func chHistNote():
	if not J.t(chOn()):
		return null
		pass
	var _f1 = func(x = null):
		return ((not J.eq((x.get("c") if x is Dictionary else J.g(x, "c")), J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"))) if J.t((not J.eq((x.get("c") if x is Dictionary else J.g(x, "c")), J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c")))) else (not J.eq((x.get("t0") if x is Dictionary else J.g(x, "t0")), J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "t0"))))
	var h = J.mc_filter(chHist(), _f1)
	var _t2 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var _f3 = func(k = null):
		return J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), k)
	var clr = J.length_(J.mc_filter(J.call_static("Object", "keys", [(_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else {})]), _f3))
	if not J.t(J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "t0")):
		J.sk((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "t0", J.call_static("Date", "now", []))
		pass
	var _t4 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
	J.mc_unshift(h, {"c": J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"), "t0": J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "t0"), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "lvl": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "gates": clr, "tower": (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else 0.0), "iron": (J.bor((L_GameData.S.get("ironDeaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ironDeaths")), 0.0) if J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))) else null), "t": J.call_static("Date", "now", [])})
	var _xs5 = J.exc_save()
	J.call_static("localStorage", "setItem", [CH_HIST_KEY, J.call_static("JSON", "stringify", [J.mc_slice(h, 0.0, CH_HIST_N)])])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs5)

static func plogBlank():
	return {"v": 1.0, "on": false, "runs": [], "days": [], "seen": {"tabs": {}, "cx": {}}}

static func plogLoad():
	if (PLOG is Array or PLOG is Dictionary or (PLOG and PLOG == PLOG)):
		return PLOG
		pass
	var p = null
	var _xs1 = J.exc_save()
	var _t2 = J.call_static("localStorage", "getItem", [PLOG_KEY])
	p = J.call_static("JSON", "parse", [(_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "null")])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	PLOG = (p if ((((((p is Array or p is Dictionary or (p and p == p)) and J.eq((p.get("v") if p is Dictionary else J.g(p, "v")), 1.0)) and J.call_static("Array", "isArray", [(p.get("runs") if p is Dictionary else J.g(p, "runs"))])) and J.call_static("Array", "isArray", [(p.get("days") if p is Dictionary else J.g(p, "days"))])) and J.t((p.get("seen") if p is Dictionary else J.g(p, "seen")))) and J.eq(J.typeof_((p.get("seen") if p is Dictionary else J.g(p, "seen"))), "object")) else plogBlank())
	J.sk((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "tabs", (J.g((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "tabs") if J.t(J.g((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "tabs")) else {}))
	J.sk((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "cx", (J.g((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "cx") if J.t(J.g((PLOG.get("seen") if PLOG is Dictionary else J.g(PLOG, "seen")), "cx")) else {}))
	return PLOG

static func plogOn():
	return J.eq(J.g(plogLoad(), "on"), true)

static func plogSet(on = null):
	var p = plogLoad()
	if p is Dictionary: p["on"] = (not not (on is Array or on is Dictionary or (on and on == on)))
	else: J.sk(p, "on", (not not (on is Array or on is Dictionary or (on and on == on))))
	if ((on is Array or on is Dictionary or (on and on == on)) and not J.t((p.get("t0") if p is Dictionary else J.g(p, "t0")))):
		if p is Dictionary: p["t0"] = J.call_static("Date", "now", [])
		else: J.sk(p, "t0", J.call_static("Date", "now", []))
		pass
	PLOG_RUN = null
	plogFlush(true)
	return (p.get("on") if p is Dictionary else J.g(p, "on"))

static func plogClear():
	var on = plogOn()
	PLOG = plogBlank()
	if PLOG is Dictionary: PLOG["on"] = on
	else: J.sk(PLOG, "on", on)
	PLOG_RUN = null
	plogFlush(true)

static func plogPrune(p = null, max_ = null):
	var j = J.call_static("JSON", "stringify", [p])
	while (J.gt((float(j.size()) if j is Array else J.length_(j)), max_) and ((J.length_((p.get("runs") if p is Dictionary else J.g(p, "runs"))) > 1.0) or (J.length_((p.get("days") if p is Dictionary else J.g(p, "days"))) > 1.0))):
		J.mc_splice((p.get("runs") if p is Dictionary else J.g(p, "runs")), 0.0, J.m_max_v([1.0, J.m_ceil(J.div(J.length_((p.get("runs") if p is Dictionary else J.g(p, "runs"))), 10.0))]))
		J.mc_splice((p.get("days") if p is Dictionary else J.g(p, "days")), 0.0, J.m_max_v([1.0, J.m_ceil(J.div(J.length_((p.get("days") if p is Dictionary else J.g(p, "days"))), 10.0))]))
		if p is Dictionary: p["pruned"] = (J.bor((p.get("pruned") if p is Dictionary else J.g(p, "pruned")), 0.0) + 1.0)
		else: J.sk(p, "pruned", (J.bor((p.get("pruned") if p is Dictionary else J.g(p, "pruned")), 0.0) + 1.0))
		j = J.call_static("JSON", "stringify", [p])
		pass
	return j

static func plogFlush(force = null):
	if (not (PLOG is Array or PLOG is Dictionary or (PLOG and PLOG == PLOG)) or (not (PLOG_DIRTY is Array or PLOG_DIRTY is Dictionary or (PLOG_DIRTY and PLOG_DIRTY == PLOG_DIRTY)) and not (force is Array or force is Dictionary or (force and force == force)))):
		return null
		pass
	var j = plogPrune(PLOG, PLOG_MAX)
	PLOG_DIRTY = false
	PLOG_AT = J.call_static("Date", "now", [])
	var _xs1 = J.exc_save()
	J.call_static("localStorage", "setItem", [PLOG_KEY, j])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func plogTick():
	if ((PLOG_DIRTY is Array or PLOG_DIRTY is Dictionary or (PLOG_DIRTY and PLOG_DIRTY == PLOG_DIRTY)) and J.gt((J.call_static("Date", "now", []) - J.n(PLOG_AT)), PLOG_FLUSH)):
		plogFlush()
		pass

static func plogNow():
	return J.call_static("Date", "now", [])

static func plogActive(o = null):
	var t = plogNow()
	var d = ((J.n(t) - J.n((o.get("last") if o is Dictionary else J.g(o, "last")))) if J.t((o.get("last") if o is Dictionary else J.g(o, "last"))) else 0.0)
	if o is Dictionary: o["ms"] = (J.bor((o.get("ms") if o is Dictionary else J.g(o, "ms")), 0.0) + J.m_min_v([J.m_max_v([0.0, d]), PLOG_IDLE]))
	else: J.sk(o, "ms", (J.bor((o.get("ms") if o is Dictionary else J.g(o, "ms")), 0.0) + J.m_min_v([J.m_max_v([0.0, d]), PLOG_IDLE])))
	if o is Dictionary: o["last"] = t
	else: J.sk(o, "last", t)

static func plogRun():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.t(plogOn())):
		return null
		pass
	var g = ("t" if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("r" if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else ("s" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (r.get("di") if r is Dictionary else J.g(r, "di")))))
	var key = ((((J.s((L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs"))) + ":") + J.s(g)) + ":") + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
	if (((PLOG_RUN is Array or PLOG_RUN is Dictionary or (PLOG_RUN and PLOG_RUN == PLOG_RUN)) and J.eq((PLOG_RUN.get("key") if PLOG_RUN is Dictionary else J.g(PLOG_RUN, "key")), key)) and not J.t((PLOG_RUN.get("out") if PLOG_RUN is Dictionary else J.g(PLOG_RUN, "out")))):
		return PLOG_RUN
		pass
	var p = plogLoad()
	var _f1 = func(x = null):
		return ((not J.t((x.get("out") if x is Dictionary else J.g(x, "out")))) if J.t(J.eq((x.get("key") if x is Dictionary else J.g(x, "key")), key)) else J.eq((x.get("key") if x is Dictionary else J.g(x, "key")), key))
	var e = J.mc_find((p.get("runs") if p is Dictionary else J.g(p, "runs")), _f1)
	if not (e is Array or e is Dictionary or (e and e == e)):
		e = {"key": key, "g": g, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "lv": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "h": J.bor((r.get("heat") if r is Dictionary else J.g(r, "heat")), 0.0), "rooms": [], "acts": 0.0, "ms": 0.0}
		if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))):
			if e is Dictionary: e["mod"] = (r.get("mod") if r is Dictionary else J.g(r, "mod"))
			else: J.sk(e, "mod", (r.get("mod") if r is Dictionary else J.g(r, "mod")))
			pass
		if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
			if e is Dictionary: e["fl"] = (r.get("tw") if r is Dictionary else J.g(r, "tw"))
			else: J.sk(e, "fl", (r.get("tw") if r is Dictionary else J.g(r, "tw")))
			pass
		if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
			if e is Dictionary: e["dp"] = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
			else: J.sk(e, "dp", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
			pass
		if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))):
			if e is Dictionary: e["ngp"] = (L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))
			else: J.sk(e, "ngp", (L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))
			pass
		if J.t(chOn()):
			if e is Dictionary: e["code"] = J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c")
			else: J.sk(e, "code", J.g((L_GameData.S.get("code") if L_GameData.S is Dictionary else J.g(L_GameData.S, "code")), "c"))
			pass
		if J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron"))):
			if e is Dictionary: e["iron"] = 1.0
			else: J.sk(e, "iron", 1.0)
			pass
		J.mc_push((p.get("runs") if p is Dictionary else J.g(p, "runs")), e)
		PLOG_DIRTY = true
		pass
	PLOG_RUN = e
	return e

static func plogRoom():
	var e = plogRun()
	return ((J.gi((e.get("rooms") if e is Dictionary else J.g(e, "rooms")), (J.length_((e.get("rooms") if e is Dictionary else J.g(e, "rooms"))) - 1.0)) if (e is Array or e is Dictionary or (e and e == e)) else e) if J.t((J.gi((e.get("rooms") if e is Dictionary else J.g(e, "rooms")), (J.length_((e.get("rooms") if e is Dictionary else J.g(e, "rooms"))) - 1.0)) if (e is Array or e is Dictionary or (e and e == e)) else e)) else null)

static func plogEnter(kind = null, offered = null):
	var e = plogRun()
	if not (e is Array or e is Dictionary or (e and e == e)):
		return null
		pass
	var o = {"i": J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), "k": (kind if (kind is Array or kind is Dictionary or (kind and kind == kind)) else "fight"), "acts": 0.0}
	if ((offered is Array or offered is Dictionary or (offered and offered == offered)) and ((float(offered.size()) if offered is Array else J.length_(offered)) > 1.0)):
		if o is Dictionary: o["of"] = J.mc_slice(offered)
		else: J.sk(o, "of", J.mc_slice(offered))
		pass
	J.mc_push((e.get("rooms") if e is Dictionary else J.g(e, "rooms")), o)
	PLOG_DIRTY = true

static func plogAct(kind = null):
	var e = plogRun()
	if not (e is Array or e is Dictionary or (e and e == e)):
		return null
		pass
	var o = plogRoom()
	var _o1 = e
	var _t2 = J.n((_o1.get("acts") if _o1 is Dictionary else J.g(_o1, "acts")))
	if _o1 is Dictionary: _o1["acts"] = _t2 + 1.0
	else: J.sk(_o1, "acts", _t2 + 1.0)
	plogActive(e)
	if (o is Array or o is Dictionary or (o and o == o)):
		var _o3 = o
		var _t4 = J.n((_o3.get("acts") if _o3 is Dictionary else J.g(_o3, "acts")))
		if _o3 is Dictionary: _o3["acts"] = _t4 + 1.0
		else: J.sk(_o3, "acts", _t4 + 1.0)
		if ((kind is Array or kind is Dictionary or (kind and kind == kind)) and (not (kind is String and kind == "strike"))):
			if o is Dictionary: o["sk"] = ((o.get("sk") if o is Dictionary else J.g(o, "sk")) if J.t((o.get("sk") if o is Dictionary else J.g(o, "sk"))) else {})
			else: J.sk(o, "sk", ((o.get("sk") if o is Dictionary else J.g(o, "sk")) if J.t((o.get("sk") if o is Dictionary else J.g(o, "sk"))) else {}))
			J.si((o.get("sk") if o is Dictionary else J.g(o, "sk")), kind, (J.bor(J.gi((o.get("sk") if o is Dictionary else J.g(o, "sk")), kind), 0.0) + 1.0))
			pass
		pass
	PLOG_DIRTY = true

static func plogWon():
	var o = plogRoom()
	if (o is Array or o is Dictionary or (o and o == o)):
		if o is Dictionary: o["won"] = 1.0
		else: J.sk(o, "won", 1.0)
		if o is Dictionary: o["t"] = J.bor(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 0.0)
		else: J.sk(o, "t", J.bor(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 0.0))
		PLOG_DIRTY = true
		pass

static func plogChoice(k = null, v = null):
	var o = plogRoom()
	if not (o is Array or o is Dictionary or (o and o == o)):
		return null
		pass
	if (k is String and k == "ord"):
		var _t1 = ((o.get("ord") if o is Dictionary else J.g(o, "ord")) if J.t((o.get("ord") if o is Dictionary else J.g(o, "ord"))) else [])
		if o is Dictionary: o["ord"] = _t1
		else: J.sk(o, "ord", _t1)
		J.mc_push(_t1, v)
		pass
	else:
		J.si(o, k, v)
		pass
	PLOG_DIRTY = true

static func plogHit(a = null):
	if ((not J.t(plogOn()) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))):
		return null
		pass
	var n = ((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n")) if (L_GameRuns.BLOW is Array or L_GameRuns.BLOW is Dictionary or (L_GameRuns.BLOW and L_GameRuns.BLOW == L_GameRuns.BLOW)) else L_GameRuns.BLOW)
	var _f1 = func(x = null):
		return ((not J.t((x.get("dead") if x is Dictionary else J.g(x, "dead")))) if J.t(J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), n)) else J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), n))
	var e = (J.mc_find((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")) else []), _f1) if (n is Array or n is Dictionary or (n and n == n)) else n)
	PLOG_HIT = {"hp": (a.get("hp") if a is Dictionary else J.g(a, "hp")), "sh": (not not ((L_GameRuns.BLOW is Array or L_GameRuns.BLOW is Dictionary or (L_GameRuns.BLOW and L_GameRuns.BLOW == L_GameRuns.BLOW)) and (J.t((L_GameRuns.BLOW.get("w") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "w"))) or (((e is Array or e is Dictionary or (e and e == e)) and J.eq(J.typeof_(J.fv(L_GameGateRules.intentInfo)), "function")) and J.t(L_GameGateRules.intentInfo(e))))))}

static func plogDeath(r = null):
	var e = plogRun()
	if not (e is Array or e is Dictionary or (e and e == e)):
		return null
		pass
	var b = ((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else {})
	var d = {"rm": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "n": ((b.get("n") if b is Dictionary else J.g(b, "n")) if J.t((b.get("n") if b is Dictionary else J.g(b, "n"))) else ""), "k": ((b.get("k") if b is Dictionary else J.g(b, "k")) if J.t((b.get("k") if b is Dictionary else J.g(b, "k"))) else "")}
	if J.t((b.get("mv") if b is Dictionary else J.g(b, "mv"))):
		if d is Dictionary: d["mv"] = (b.get("mv") if b is Dictionary else J.g(b, "mv"))
		else: J.sk(d, "mv", (b.get("mv") if b is Dictionary else J.g(b, "mv")))
		pass
	if J.t((b.get("dot") if b is Dictionary else J.g(b, "dot"))):
		if d is Dictionary: d["dot"] = (b.get("dot") if b is Dictionary else J.g(b, "dot"))
		else: J.sk(d, "dot", (b.get("dot") if b is Dictionary else J.g(b, "dot")))
		pass
	if J.t((b.get("c") if b is Dictionary else J.g(b, "c"))):
		if d is Dictionary: d["c"] = J.mc_slice((b.get("c") if b is Dictionary else J.g(b, "c")))
		else: J.sk(d, "c", J.mc_slice((b.get("c") if b is Dictionary else J.g(b, "c"))))
		pass
	if (PLOG_HIT is Array or PLOG_HIT is Dictionary or (PLOG_HIT and PLOG_HIT == PLOG_HIT)):
		if d is Dictionary: d["hp"] = (PLOG_HIT.get("hp") if PLOG_HIT is Dictionary else J.g(PLOG_HIT, "hp"))
		else: J.sk(d, "hp", (PLOG_HIT.get("hp") if PLOG_HIT is Dictionary else J.g(PLOG_HIT, "hp")))
		if d is Dictionary: d["sh"] = (1.0 if J.t((PLOG_HIT.get("sh") if PLOG_HIT is Dictionary else J.g(PLOG_HIT, "sh"))) else 0.0)
		else: J.sk(d, "sh", (1.0 if J.t((PLOG_HIT.get("sh") if PLOG_HIT is Dictionary else J.g(PLOG_HIT, "sh"))) else 0.0))
		pass
	if e is Dictionary: e["death"] = d
	else: J.sk(e, "death", d)
	PLOG_DIRTY = true

static func plogEnd(r = null):
	var e = plogRun()
	if not (e is Array or e is Dictionary or (e and e == e)):
		return null
		pass
	plogActive(e)
	J.del(e, "last")
	if e is Dictionary: e["out"] = ("clear" if J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared"))) else ("death" if J.t((e.get("death") if e is Dictionary else J.g(e, "death"))) else ("fled" if J.t((r.get("fled") if r is Dictionary else J.g(r, "fled"))) else "left")))
	else: J.sk(e, "out", ("clear" if J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared"))) else ("death" if J.t((e.get("death") if e is Dictionary else J.g(e, "death"))) else ("fled" if J.t((r.get("fled") if r is Dictionary else J.g(r, "fled"))) else "left"))))
	if e is Dictionary: e["won"] = J.bor((r.get("won") if r is Dictionary else J.g(r, "won")), 0.0)
	else: J.sk(e, "won", J.bor((r.get("won") if r is Dictionary else J.g(r, "won")), 0.0))
	PLOG_RUN = null
	PLOG_DIRTY = true
	plogFlush()

static func plogDay():
	var p = plogLoad()
	var d = J.gi((p.get("days") if p is Dictionary else J.g(p, "days")), (J.length_((p.get("days") if p is Dictionary else J.g(p, "days"))) - 1.0))
	if (not (d is Array or d is Dictionary or (d and d == d)) or (not J.eq((d.get("d") if d is Dictionary else J.g(d, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		d = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "x": {}, "tab": {}}
		J.mc_push((p.get("days") if p is Dictionary else J.g(p, "days")), d)
		pass
	return d

static func plogTown(a = null, k = null):
	if (not J.t(plogOn()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return null
		pass
	var d = plogDay()
	var w = J.gi(PLOG_TOWN, a)
	var _t1 = (J.gi((d.get("x") if d is Dictionary else J.g(d, "x")), w) if J.t(J.gi((d.get("x") if d is Dictionary else J.g(d, "x")), w)) else [])
	J.si((d.get("x") if d is Dictionary else J.g(d, "x")), w, _t1)
	J.mc_push(_t1, (J.s(a) + ((":" + J.s(k)) if ((k != null) and (not (k is String and k == ""))) else "")))
	PLOG_DIRTY = true

static func plogTabTime(next = null):
	if not J.t(plogOn()):
		return null
		pass
	var t = plogNow()
	if ((PLOG_TAB is Array or PLOG_TAB is Dictionary or (PLOG_TAB and PLOG_TAB == PLOG_TAB)) and J.t((PLOG_TAB.get("k") if PLOG_TAB is Dictionary else J.g(PLOG_TAB, "k")))):
		var d = plogDay()
		var ms = J.m_min_v([J.m_max_v([0.0, (J.n(t) - J.n((PLOG_TAB.get("t") if PLOG_TAB is Dictionary else J.g(PLOG_TAB, "t"))))]), (J.n(PLOG_IDLE) * 5.0)])
		J.si((d.get("tab") if d is Dictionary else J.g(d, "tab")), (PLOG_TAB.get("k") if PLOG_TAB is Dictionary else J.g(PLOG_TAB, "k")), J.add(J.bor(J.gi((d.get("tab") if d is Dictionary else J.g(d, "tab")), (PLOG_TAB.get("k") if PLOG_TAB is Dictionary else J.g(PLOG_TAB, "k"))), 0.0), ms))
		pass
	PLOG_TAB = {"k": next, "t": t}
	if (next is Array or next is Dictionary or (next and next == next)):
		var _o1 = J.g(J.g(plogLoad(), "seen"), "tabs")
		var _k2 = next
		var _t3 = 1.0
		J.si(_o1, _k2, _t3)
		pass
	PLOG_DIRTY = true

static func plogCx(k = null):
	if (not J.t(plogOn()) or not (k is Array or k is Dictionary or (k and k == k))):
		return null
		pass
	var _o1 = J.g(J.g(plogLoad(), "seen"), "cx")
	var _k2 = k
	var _t3 = 1.0
	J.si(_o1, _k2, _t3)
	PLOG_DIRTY = true

static func plogWrap(A_ = null):
	var _f1 = func(a = null, fn = null):
		var f = J.gi(A_, a)
		if J.eq(J.typeof_(f), "function"):
			var _f2 = func(k = null, _a0 = null, _a1 = null, _a2 = null, _a3 = null, _a4 = null, _a5 = null, _a6 = null, _a7 = null, _a8 = null, _a9 = null, _a10 = null, _a11 = null, _a12 = null, _a13 = null, _a14 = null, _a15 = null):
				var _arguments = J.rest_args([k, _a0, _a1, _a2, _a3, _a4, _a5, _a6, _a7, _a8, _a9, _a10, _a11, _a12, _a13, _a14, _a15])
				var t0 = ((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and J.t(plogOn())) else null)
				var out = J.mcall(f, "apply", [null, _arguments])
				var _xs3 = J.exc_save()
				J.fcall(fn, [k, t0])
				pass
				if J.exc != null:
					var e = J.exc_take()
					pass
				J.exc_restore(_xs3)
				return out
			J.si(A_, a, _f2)
			pass
	var wrap_ = _f1
	var _f4 = func(k_1 = null, t0_1 = null):
		if ((not J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), t0_1)) or not (PLOG_TAB is Array or PLOG_TAB is Dictionary or (PLOG_TAB and PLOG_TAB == PLOG_TAB))):
			plogTabTime((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
			pass
	J.fcall(wrap_, ["tab", _f4])
	var _f5 = func(k_2 = null):
		return plogCx(k_2)
	J.fcall(wrap_, ["cx", _f5])
	var _f6 = func(k_3 = null):
		return plogChoice("ord", k_3)
	J.fcall(wrap_, ["cmd", _f6])
	for a_1 in J.iter(J.call_static("Object", "keys", [PLOG_TOWN])):
		var _f7 = func(k_4 = null):
			return plogTown(a_1, k_4)
		J.fcall(wrap_, [a_1, _f7])
		pass
	var ev = (A_.get("event") if A_ is Dictionary else J.g(A_, "event"))
	if J.eq(J.typeof_(ev), "function"):
		var _f8 = func(k_5 = null, _a0 = null, _a1 = null, _a2 = null, _a3 = null, _a4 = null, _a5 = null, _a6 = null, _a7 = null, _a8 = null, _a9 = null, _a10 = null, _a11 = null, _a12 = null, _a13 = null, _a14 = null, _a15 = null):
			var _arguments = J.rest_args([k_5, _a0, _a1, _a2, _a3, _a4, _a5, _a6, _a7, _a8, _a9, _a10, _a11, _a12, _a13, _a14, _a15])
			var _t9 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			var id = (J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "id") if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
			var out_1 = J.mcall(ev, "apply", [null, _arguments])
			if (id is Array or id is Dictionary or (id and id == id)):
				var _xs10 = J.exc_save()
				plogChoice("ev", ((J.s(id) + ":") + J.s(k_5)))
				pass
				if J.exc != null:
					var e_1 = J.exc_take()
					pass
				J.exc_restore(_xs10)
				pass
			return out_1
		if A_ is Dictionary: A_["event"] = _f8
		else: J.sk(A_, "event", _f8)
		pass

static func plogNever():
	var p = plogLoad()
	var _f1 = func(t = null):
		var _t2 = (((not (t is String and t == "tower")) if J.t((not (t is String and t == "tower"))) else L_GamePhasesTown.towerOpen()) if J.t((not J.t(J.gi(J.g((p.get("seen") if p is Dictionary else J.g(p, "seen")), "tabs"), t)))) else (not J.t(J.gi(J.g((p.get("seen") if p is Dictionary else J.g(p, "seen")), "tabs"), t))))
		return (((not (t is String and t == "town")) if J.t((not (t is String and t == "town"))) else L_GamePhasesTown.townOpen()) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var tabs = J.mc_filter(PLOG_TABS, _f1)
	var _f3 = func(x = null):
		return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
	var _f4 = func(k = null):
		return (not J.t(J.gi(J.g((p.get("seen") if p is Dictionary else J.g(p, "seen")), "cx"), k)))
	var cx = J.mc_filter(J.mc_map(L_UiCodex.CODEX, _f3), _f4)
	var _f5 = func(k_1 = null):
		return (not (J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) and J.t(J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k_1))))
	var bld = (J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f5) if ((not J.eq(J.typeof_(L_GamePhasesTown.BUILD), "undefined")) and J.t(L_GamePhasesTown.townOpen())) else [])
	return {"tabs": tabs, "cx": cx, "bld": bld}

static func plogExport():
	var p = plogLoad()
	plogFlush(true)
	var _t1 = codeOf()
	var _f2 = func(e = null):
		return (e.get("out") if e is Dictionary else J.g(e, "out"))
	return J.call_static("JSON", "stringify", [{"v": 1.0, "kind": "lotd-play-log", "made": J.mcall(J.new_obj("Date", []), "toISOString", []), "game": {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "lvl": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "ngp": J.bor((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0), "code": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null), "iron": (not not J.t((L_GameData.S.get("iron") if L_GameData.S is Dictionary else J.g(L_GameData.S, "iron")))), "custom": ((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom")) if J.t((L_GameData.S.get("custom") if L_GameData.S is Dictionary else J.g(L_GameData.S, "custom"))) else null)}, "runs": J.mc_filter((p.get("runs") if p is Dictionary else J.g(p, "runs")), _f2), "days": (p.get("days") if p is Dictionary else J.g(p, "days")), "seen": (p.get("seen") if p is Dictionary else J.g(p, "seen")), "never": plogNever(), "pruned": J.bor((p.get("pruned") if p is Dictionary else J.g(p, "pruned")), 0.0)}])

static func plogDownload():
	var _xs1 = J.exc_save()
	var url = J.call_static("URL", "createObjectURL", [J.new_obj("Blob", [[plogExport()], {"type": "application/json"}])])
	var a = J.call_static("document", "createElement", ["a"])
	pass
	if J.exc == null:
		if a is Dictionary: a["href"] = url
		else: J.sk(a, "href", url)
		pass
		if J.exc == null:
			if a is Dictionary: a["download"] = (("ledger-play-log-day" + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + ".json")
			else: J.sk(a, "download", (("ledger-play-log-day" + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + ".json"))
			pass
			if J.exc == null:
				J.mcall(J.g(J.builtin("document"), "body"), "appendChild", [a])
				pass
				if J.exc == null:
					J.mcall(a, "click", [])
					pass
					if J.exc == null:
						J.mcall(a, "remove", [])
						pass
						if J.exc == null:
							var _f2 = func():
								return J.call_static("URL", "revokeObjectURL", [url])
							J.fcall(J.get_global("setTimeout"), [_f2, 2000.0])
							pass
							if J.exc == null:
								return true
								pass
	if J.exc != null:
		var e = J.exc_take()
		return false
		pass
	J.exc_restore(_xs1)

static func plogStats():
	var p = plogLoad()
	var _f1 = func(e = null):
		return (e.get("out") if e is Dictionary else J.g(e, "out"))
	var R = J.mc_filter((p.get("runs") if p is Dictionary else J.g(p, "runs")), _f1)
	var _f2 = func(e_1 = null):
		return J.eq(J.typeof_((e_1.get("g") if e_1 is Dictionary else J.g(e_1, "g"))), "number")
	var gates = J.mc_filter(R, _f2)
	var deaths = {}
	for e_2 in J.iter(R):
		if J.t((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death"))):
			var d = (e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death"))
			var k = (J.s(((d.get("n") if d is Dictionary else J.g(d, "n")) if J.t((d.get("n") if d is Dictionary else J.g(d, "n"))) else "?")) + (((" (" + J.s((J.g(J.gi(L_GameGateRules.BOSS_ABIL, (d.get("mv") if d is Dictionary else J.g(d, "mv"))), "name") if J.t(J.gi(L_GameGateRules.BOSS_ABIL, (d.get("mv") if d is Dictionary else J.g(d, "mv")))) else (d.get("mv") if d is Dictionary else J.g(d, "mv"))))) + ")") if J.t((d.get("mv") if d is Dictionary else J.g(d, "mv"))) else (" (a damage-over-time)" if J.eq((d.get("k") if d is Dictionary else J.g(d, "k")), "dot") else (" (a critical hit)" if J.eq((d.get("k") if d is Dictionary else J.g(d, "k")), "crit") else ""))))
			J.si(deaths, k, (J.bor(J.gi(deaths, k), 0.0) + 1.0))
			pass
		pass
	var rooms = 0.0
	var acts = 0.0
	var bot = 0.0
	for e_3 in J.iter(gates):
		for o in J.iter((e_3.get("rooms") if e_3 is Dictionary else J.g(e_3, "rooms"))):
			if J.t((o.get("acts") if o is Dictionary else J.g(o, "acts"))):
				rooms = J.n(rooms) + 1.0
				acts = J.add(acts, (o.get("acts") if o is Dictionary else J.g(o, "acts")))
				bot = J.add(bot, (J.gi((PLOG_BOT.get("tpr") if PLOG_BOT is Dictionary else J.g(PLOG_BOT, "tpr")), (e_3.get("g") if e_3 is Dictionary else J.g(e_3, "g"))) if J.t(J.gi((PLOG_BOT.get("tpr") if PLOG_BOT is Dictionary else J.g(PLOG_BOT, "tpr")), (e_3.get("g") if e_3 is Dictionary else J.g(e_3, "g")))) else 3.0))
				pass
			pass
		pass
	var doors = {}
	var picks = 0.0
	for e_4 in J.iter(R):
		for o_1 in J.iter((e_4.get("rooms") if e_4 is Dictionary else J.g(e_4, "rooms"))):
			if J.t((o_1.get("of") if o_1 is Dictionary else J.g(o_1, "of"))):
				J.si(doors, (o_1.get("k") if o_1 is Dictionary else J.g(o_1, "k")), (J.bor(J.gi(doors, (o_1.get("k") if o_1 is Dictionary else J.g(o_1, "k"))), 0.0) + 1.0))
				picks = J.n(picks) + 1.0
				pass
			pass
		pass
	var tab = {}
	for d_1 in J.iter((p.get("days") if p is Dictionary else J.g(p, "days"))):
		for k_1 in J.keys((d_1.get("tab") if d_1 is Dictionary else J.g(d_1, "tab"))):
			J.si(tab, k_1, J.add(J.bor(J.gi(tab, k_1), 0.0), J.gi((d_1.get("tab") if d_1 is Dictionary else J.g(d_1, "tab")), k_1)))
			pass
		pass
	var _f3 = func(e_5 = null):
		return (J.eq(J.g((e_5.get("death") if e_5 is Dictionary else J.g(e_5, "death")), "sh"), 0.0) if J.t((e_5.get("death") if e_5 is Dictionary else J.g(e_5, "death"))) else (e_5.get("death") if e_5 is Dictionary else J.g(e_5, "death")))
	var unseen = J.length_(J.mc_filter(R, _f3))
	var _f4 = func(e_6 = null):
		return (e_6.get("death") if e_6 is Dictionary else J.g(e_6, "death"))
	var dn = J.length_(J.mc_filter(R, _f4))
	var _f5 = func(e_7 = null):
		return J.eq((e_7.get("out") if e_7 is Dictionary else J.g(e_7, "out")), "clear")
	var _f6 = func(a = null, e_8 = null):
		return J.add(a, J.bor((e_8.get("ms") if e_8 is Dictionary else J.g(e_8, "ms")), 0.0))
	var _f7 = func(a_1 = null, e_9 = null):
		return J.add(a_1, (J.gi((PLOG_BOT.get("clr") if PLOG_BOT is Dictionary else J.g(PLOG_BOT, "clr")), (e_9.get("g") if e_9 is Dictionary else J.g(e_9, "g"))) if J.t(J.gi((PLOG_BOT.get("clr") if PLOG_BOT is Dictionary else J.g(PLOG_BOT, "clr")), (e_9.get("g") if e_9 is Dictionary else J.g(e_9, "g")))) else 90.0))
	var _f8 = func(e_10 = null):
		return J.eq((e_10.get("out") if e_10 is Dictionary else J.g(e_10, "out")), "clear")
	return {"runs": (float(R.size()) if R is Array else J.length_(R)), "clears": J.length_(J.mc_filter(R, _f5)), "deaths": deaths, "dn": dn, "unseen": unseen, "rooms": rooms, "apr": (J.div(J.n(acts), J.n(rooms)) if (rooms is Array or rooms is Dictionary or (rooms and rooms == rooms)) else 0.0), "bpr": (J.div(J.n(bot), J.n(rooms)) if (rooms is Array or rooms is Dictionary or (rooms and rooms == rooms)) else 0.0), "doors": doors, "picks": picks, "tab": tab, "ms": (J.div(J.n(J.mc_reduce(R, _f6, 0.0)), (float(R.size()) if R is Array else J.length_(R))) if J.t((float(R.size()) if R is Array else J.length_(R))) else 0.0), "botClr": (J.div(J.n(J.mc_reduce(gates, _f7, 0.0)), (float(gates.size()) if gates is Array else J.length_(gates))) if J.t((float(gates.size()) if gates is Array else J.length_(gates))) else 0.0), "gClr": ((J.div(J.length_(J.mc_filter(gates, _f8)), (float(gates.size()) if gates is Array else J.length_(gates))) * 100.0) if J.t((float(gates.size()) if gates is Array else J.length_(gates))) else 0.0), "gn": (float(gates.size()) if gates is Array else J.length_(gates))}

static var _RE0 = J.re("^([0-9A-Z]{1,7})-([0-9A-Z]{1,6})([0-9A-Z])$", "")
