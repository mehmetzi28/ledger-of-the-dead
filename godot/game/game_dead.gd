# Translated from src/game-dead.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameDead
extends RefCounted

static var DEAD_ON = null
static var DM_ANC_ST = null
static var DM_REST_CORR = null
static var DM_STUDY = null
static var DM_RP = null
static var DM_BM_MAX = null
static var DM_MILES = null
static var DM_TJ = null
static var DM_CHOIR = null

static func _top():
	DEAD_ON = true
	DM_ANC_ST = 2.0
	DM_REST_CORR = 2.0
	DM_STUDY = 15.0
	DM_RP = 2.0
	DM_BM_MAX = 60.0
	DM_MILES = [10.0, 25.0, 50.0]
	DM_TJ = 40.0
	DM_CHOIR = 5.0

static func dmOn():
	return ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (DEAD_ON is Array or DEAD_ON is Dictionary or (DEAD_ON and DEAD_ON == DEAD_ON)) else DEAD_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (DEAD_ON is Array or DEAD_ON is Dictionary or (DEAD_ON and DEAD_ON == DEAD_ON)) else DEAD_ON))

static func dmSt():
	if ((not J.t((L_GameData.S.get("dm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dm"))) or (not J.eq(J.typeof_((L_GameData.S.get("dm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dm"))), "object"))) or J.call_static("Array", "isArray", [(L_GameData.S.get("dm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dm"))])):
		if L_GameData.S is Dictionary: L_GameData.S["dm"] = {}
		else: J.sk(L_GameData.S, "dm", {})
		pass
	return (L_GameData.S.get("dm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dm"))

static func dmKind(m = null):
	return (((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))) if (m is Array or m is Dictionary or (m and m == m)) else m)

static func dmAncSpirit(m = null, e = null):
	if (((((((not J.t(dmOn()) or J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) or not (m is Array or m is Dictionary or (m and m == m))) or not (e is Array or e is Dictionary or (e and e == e))) or J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) or J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) or J.lt(J.bor((m.get("stage") if m is Dictionary else J.g(m, "stage")), 0.0), DM_ANC_ST)):
		return false
		pass
	var n = dmKind(m)
	if not J.t(L_GameSpirit.spiritOk(n)):
		return false
		pass
	var k = L_GameSpirit.spiritKey(n, J.bor((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), 0.0))
	if L_GameData.S is Dictionary: L_GameData.S["spirits"] = ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})
	else: J.sk(L_GameData.S, "spirits", ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}))
	J.si((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k, J.add((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)) else 0.0), 1.0))
	if e is Dictionary: e["sp"] = 1.0
	else: J.sk(e, "sp", 1.0)
	L_GamePlayer.tally("dmAncSp")
	return true

static func dmRestKey(e = null):
	return (L_GameSpirit.spiritKey((e.get("kind") if e is Dictionary else J.g(e, "kind")), J.bor((e.get("rk") if e is Dictionary else J.g(e, "rk")), 0.0)) if (e is Array or e is Dictionary or (e and e == e)) else e)

static func dmRestWhy(e = null):
	if ((not J.t(dmOn()) or not (e is Array or e is Dictionary or (e and e == e))) or not J.t((e.get("sp") if e is Dictionary else J.g(e, "sp")))):
		return "No spirit of its own."
		pass
	if J.t((e.get("lr") if e is Dictionary else J.g(e, "lr"))):
		return "Already laid to rest."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "In town only."
		pass
	if not J.t(L_GameSpirit.spiritHave(dmRestKey(e))):
		return "Its spirit is no longer in the Spirit Ledger."
		pass
	return ""

static func dmRest(i = null):
	var e = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), i)
	if J.t(dmRestWhy(e)):
		return false
		pass
	var k = dmRestKey(e)
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if J.le(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	if e is Dictionary: e["lr"] = 1.0
	else: J.sk(e, "lr", 1.0)
	if e is Dictionary: e["hs"] = J.m_min_v([L_GamePhasesTown.HEAD_TOP, (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0)])
	else: J.sk(e, "hs", J.m_min_v([L_GamePhasesTown.HEAD_TOP, (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) + 1.0)]))
	L_GamePlayer.tally("dmRest")
	if J.eq(J.typeof_(J.fv(L_GameLines.lineAdd)), "function"):
		L_GameLines.lineAdd({"nick": (e.get("nick") if e is Dictionary else J.g(e, "nick")), "kind": (e.get("kind") if e is Dictionary else J.g(e, "kind")), "name": (e.get("name") if e is Dictionary else J.g(e, "name")), "stage": (e.get("st") if e is Dictionary else J.g(e, "st")), "traits": J.mc_slice((e.get("tr") if e is Dictionary else J.g(e, "tr"))), "kills": J.bor((e.get("kl") if e is Dictionary else J.g(e, "kl")), 0.0)}, true)
		pass
	if ((J.eq(J.typeof_(J.fv(L_GamePhyl.corrAdd)), "function") and J.eq(J.typeof_(J.fv(L_GamePhyl.corr)), "function")) and J.gt(L_GamePhyl.corr(), 0.0)):
		L_GamePhyl.corrAdd((-J.n(DM_REST_CORR)), "an ancestor laid to rest")
		pass
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["carve"])
	return true

static func dmRestBtn(e = null, i = null):
	var _f1 = func(w = null):
		return (((("<button class=\"btn small\" data-a=\"dmrest\" data-k=\"" + J.s(i)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Lay to rest</button>")
	return (J.fcall(_f1, [dmRestWhy(e)]) if (((((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("sp") if e is Dictionary else J.g(e, "sp")))) and not J.t((e.get("lr") if e is Dictionary else J.g(e, "lr")))) and J.t(dmOn())) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")

static func dmFall(r = null, rec = null):
	if (not J.t(dmOn()) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
		pass
	var fb = (((r.get("felled") if r is Dictionary else J.g(r, "felled")) if J.t((r.get("felled") if r is Dictionary else J.g(r, "felled"))) else (r.get("blow") if r is Dictionary else J.g(r, "blow"))) if J.t(((r.get("felled") if r is Dictionary else J.g(r, "felled")) if J.t((r.get("felled") if r is Dictionary else J.g(r, "felled"))) else (r.get("blow") if r is Dictionary else J.g(r, "blow")))) else {})
	var _f1 = func(e = null):
		return J.eq((e.get("name") if e is Dictionary else J.g(e, "name")), (fb.get("n") if fb is Dictionary else J.g(fb, "n")))
	var by = (J.mc_find(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1) if J.t((fb.get("n") if fb is Dictionary else J.g(fb, "n"))) else null)
	var s = dmSt()
	if (by is Array or by is Dictionary or (by and by == by)):
		var kn = ((by.get("base") if by is Dictionary else J.g(by, "base")) if J.t((by.get("base") if by is Dictionary else J.g(by, "base"))) else (by.get("name") if by is Dictionary else J.g(by, "name")))
		if (((kn is Array or kn is Dictionary or (kn and kn == kn)) and not J.t((by.get("boss") if by is Dictionary else J.g(by, "boss")))) and J.eq(J.typeof_(J.fv(L_GameRuns.studyFoe)), "function")):
			L_GameRuns.studyFoe(kn, (J.n(DM_STUDY) - 1.0))
			L_GamePlayer.tally("dmStudy")
			pass
		if (J.t((by.get("boss") if by is Dictionary else J.g(by, "boss"))) and J.t((fb.get("mv") if fb is Dictionary else J.g(fb, "mv")))):
			if s is Dictionary: s["bm"] = ((s.get("bm") if s is Dictionary else J.g(s, "bm")) if J.call_static("Array", "isArray", [(s.get("bm") if s is Dictionary else J.g(s, "bm"))]) else [])
			else: J.sk(s, "bm", ((s.get("bm") if s is Dictionary else J.g(s, "bm")) if J.call_static("Array", "isArray", [(s.get("bm") if s is Dictionary else J.g(s, "bm"))]) else []))
			if not J.mc_includes((s.get("bm") if s is Dictionary else J.g(s, "bm")), (fb.get("mv") if fb is Dictionary else J.g(fb, "mv"))):
				if s is Dictionary: s["bm"] = J.mc_slice(J.mc_concat((s.get("bm") if s is Dictionary else J.g(s, "bm")), [(fb.get("mv") if fb is Dictionary else J.g(fb, "mv"))]), (-J.n(DM_BM_MAX)))
				else: J.sk(s, "bm", J.mc_slice(J.mc_concat((s.get("bm") if s is Dictionary else J.g(s, "bm")), [(fb.get("mv") if fb is Dictionary else J.g(fb, "mv"))]), (-J.n(DM_BM_MAX))))
				if (J.eq(J.typeof_(J.fv(L_GameResearch.rsGain)), "function") and J.t(L_GameResearch.rsGain(DM_RP, "a fall"))):
					L_GamePlayer.notify((("You know how it ends now: +" + J.s(DM_RP)) + " research points."), "ok")
					pass
				L_GamePlayer.tally("dmBossRP")
				pass
			pass
		pass
	if ((J.t((r.get("lostN") if r is Dictionary else J.g(r, "lostN"))) and (not J.eq((s.get("cd") if s is Dictionary else J.g(s, "cd")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.eq(J.typeof_(J.fv(L_GamePantheon.deed)), "function")):
		if s is Dictionary: s["cd"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(s, "cd", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePantheon.deed("choir", DM_CHOIR)
		pass
	var d = J.bor((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))), 0.0)
	for k in J.iter(DM_MILES):
		if (J.ge(d, k) and J.lt(J.bor((s.get("ms") if s is Dictionary else J.g(s, "ms")), 0.0), k)):
			if s is Dictionary: s["ms"] = k
			else: J.sk(s, "ms", k)
			dmMile(k)
			pass
		pass
	if (((rec is Array or rec is Dictionary or (rec and rec == rec)) and J.call_static("Array", "isArray", [(rec.get("turns") if rec is Dictionary else J.g(rec, "turns"))])) and J.gt(J.length_((rec.get("turns") if rec is Dictionary else J.g(rec, "turns"))), DM_TJ)):
		var cut = (J.length_((rec.get("turns") if rec is Dictionary else J.g(rec, "turns"))) - J.n(DM_TJ))
		if rec is Dictionary: rec["turns"] = J.mc_slice((rec.get("turns") if rec is Dictionary else J.g(rec, "turns")), (-J.n(DM_TJ)))
		else: J.sk(rec, "turns", J.mc_slice((rec.get("turns") if rec is Dictionary else J.g(rec, "turns")), (-J.n(DM_TJ))))
		if rec is Dictionary: rec["cut"] = cut
		else: J.sk(rec, "cut", cut)
		var t0 = J.gi(J.gi((rec.get("turns") if rec is Dictionary else J.g(rec, "turns")), 0.0), 0.0)
		for t in J.keys((rec.get("hp") if rec is Dictionary else J.g(rec, "hp"))):
			if J.lt(J.n(t), t0):
				J.del((rec.get("hp") if rec is Dictionary else J.g(rec, "hp")), t)
				pass
			pass
		pass

static func dmMile(k = null):
	var M = ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])
	var i = ((float(M.size()) if M is Array else J.length_(M)) - 1.0)
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not (J.ge(i, 0.0)):
			break
		if not J.t(J.g(J.gi(M, i), "hs")):
			J.sk(J.gi(M, i), "hs", 1.0)
			L_GamePlayer.tally("dmMile")
			L_GamePlayer.notify((((("The Ledger counts its own: " + J.s(k)) + " falls. A headstone is carved over ") + J.s(J.g(J.gi(M, i), "nick"))) + "."), "story")
			L_GamePlayer.syncArmy()
			return null
			pass
		pass

static func dmFix(g = null):
	if not J.has_key(g, "dm"):
		return null
		pass
	var o = (g.get("dm") if g is Dictionary else J.g(g, "dm"))
	if ((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or J.call_static("Array", "isArray", [o])):
		J.del(g, "dm")
		return null
		pass
	var x = {}
	if J.call_static("Array", "isArray", [(o.get("bm") if o is Dictionary else J.g(o, "bm"))]):
		var _f1 = func(v = null):
			return (v if J.t(J.eq(J.typeof_(v), "string")) else J.eq(J.typeof_(v), "string"))
		var L_ = J.mc_slice(J.mc_filter((o.get("bm") if o is Dictionary else J.g(o, "bm")), _f1), (-J.n(DM_BM_MAX)))
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			if x is Dictionary: x["bm"] = L_
			else: J.sk(x, "bm", L_)
			pass
		pass
	for k in J.iter(["cd", "ms"]):
		if ((J.eq(J.typeof_(J.gi(o, k)), "number") and J.is_finite_(J.gi(o, k))) and J.gt(J.gi(o, k), 0.0)):
			J.si(x, k, J.m_floor(J.gi(o, k)))
			pass
		pass
	if g is Dictionary: g["dm"] = L_GameNemesis.keepOrder(o, x)
	else: J.sk(g, "dm", L_GameNemesis.keepOrder(o, x))

static func dmKinds():
	var K = {}
	var _f1 = func(k = null):
		var _t3 = J.gi(K, k)
		if not (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
			var _t4 = {"k": k, "line": 0.0, "hs": 0.0, "names": 0.0, "sp": 0.0, "falls": 0.0, "kills": 0.0}
			J.si(K, k, _t4)
			_t3 = _t4
		return _t3
	var row = _f1
	for e in J.iter(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])):
		var r = J.fcall(row, [(e.get("kind") if e is Dictionary else J.g(e, "kind"))])
		var _o5 = r
		var _t6 = J.n((_o5.get("names") if _o5 is Dictionary else J.g(_o5, "names")))
		if _o5 is Dictionary: _o5["names"] = _t6 + 1.0
		else: J.sk(_o5, "names", _t6 + 1.0)
		var _o7 = r
		var _t8 = J.add((_o7.get("hs") if _o7 is Dictionary else J.g(_o7, "hs")), J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0))
		if _o7 is Dictionary: _o7["hs"] = _t8
		else: J.sk(_o7, "hs", _t8)
		pass
	if (J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) and J.eq(J.typeof_((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))), "object")):
		for k_1 in J.keys((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))):
			if (J.eq(J.typeof_(J.fv(L_GameLines.lineN)), "function") and J.t(L_GameLines.lineN(k_1))):
				var _o9 = J.fcall(row, [k_1])
				var _t10 = L_GameLines.lineN(k_1)
				if _o9 is Dictionary: _o9["line"] = _t10
				else: J.sk(_o9, "line", _t10)
				pass
			pass
		pass
	if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))):
		for k_2 in J.keys((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))):
			var p = L_GameSpirit.spiritParse(k_2)
			if ((p is Array or p is Dictionary or (p and p == p)) and J.t(J.gi(K, (p.get("n") if p is Dictionary else J.g(p, "n"))))):
				var _o11 = J.gi(K, (p.get("n") if p is Dictionary else J.g(p, "n")))
				var _t12 = J.add((_o11.get("sp") if _o11 is Dictionary else J.g(_o11, "sp")), J.bor(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_2), 0.0))
				if _o11 is Dictionary: _o11["sp"] = _t12
				else: J.sk(_o11, "sp", _t12)
				pass
			pass
		pass
	for d in J.iter(((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")) if J.call_static("Array", "isArray", [(L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))]) else [])):
		if J.t(J.gi(K, (d.get("by") if d is Dictionary else J.g(d, "by")))):
			var _o13 = J.gi(K, (d.get("by") if d is Dictionary else J.g(d, "by")))
			var _t14 = J.n((_o13.get("falls") if _o13 is Dictionary else J.g(_o13, "falls")))
			if _o13 is Dictionary: _o13["falls"] = _t14 + 1.0
			else: J.sk(_o13, "falls", _t14 + 1.0)
			pass
		pass
	for k_3 in J.keys(K):
		J.sk(J.gi(K, k_3), "kills", J.bor((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k_3) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))), 0.0))
		pass
	var _f15 = func(a = null, b = null):
		var _t16 = (J.n(J.add((b.get("line") if b is Dictionary else J.g(b, "line")), (b.get("names") if b is Dictionary else J.g(b, "names")))) - J.n(J.add((a.get("line") if a is Dictionary else J.g(a, "line")), (a.get("names") if a is Dictionary else J.g(a, "names")))))
		return (_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else J.mc_localeCompare((a.get("k") if a is Dictionary else J.g(a, "k")), (b.get("k") if b is Dictionary else J.g(b, "k"))))
	return J.mc_sort(J.call_static("Object", "values", [K]), _f15)

static func dmLedgerHTML():
	if not (DEAD_ON is Array or DEAD_ON is Dictionary or (DEAD_ON and DEAD_ON == DEAD_ON)):
		return ""
		pass
	var L_ = dmKinds()
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
		pass
	var _f1 = func(r = null):
		return (((("<div class=\"u-sub mem-kind\"><b>" + J.s((r.get("k") if r is Dictionary else J.g(r, "k")))) + "</b> &middot; ") + J.mc_join([(("<span>Line " + J.s((r.get("line") if r is Dictionary else J.g(r, "line")))) + "</span>"), (("<span>Names " + J.s((r.get("names") if r is Dictionary else J.g(r, "names")))) + "</span>"), (("<span>Headstone tiers " + J.s((r.get("hs") if r is Dictionary else J.g(r, "hs")))) + "</span>"), (("<span>Spirits " + J.s((r.get("sp") if r is Dictionary else J.g(r, "sp")))) + "</span>"), (("<span>Your falls to it " + J.s((r.get("falls") if r is Dictionary else J.g(r, "falls")))) + "</span>"), (((("<span>Studied " + J.s(J.m_min_v([(r.get("kills") if r is Dictionary else J.g(r, "kills")), L_GameData.KNOW_AT]))) + "/") + J.s(L_GameData.KNOW_AT)) + "</span>")], " &middot; ")) + "</div>")
	return (("<p class=\"group-h\">The Ledger of the Dead, by kind</p><div class=\"mem-kinds\">" + J.mc_join(J.mc_map(J.mc_slice(L_, 0.0, ((float(L_.size()) if L_ is Array else J.length_(L_)) if J.t((L_UiIcons.ui.get("memAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "memAll"))) else 12.0)), _f1), "")) + "</div>")

static func dmCxHTML():
	return ("<p class=\"group-h\">The dead remember</p>" + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Your own spirits", "A minion of Elder or older that falls leaves a spirit of its kind in the Spirit Ledger."), L_UiCodex.cxRow("Laying to rest", (("<span>At the Memorial, lay an ancestor to rest with its spirit: a free headstone tier and an ancestor counting double in its line.</span> <span>Corruption -" + J.s(DM_REST_CORR)) + ".</span>")), L_UiCodex.cxRow("A fall teaches", (((("<span>The kind that dealt the blow gains " + J.s(DM_STUDY)) + " kills' worth of study.</span> <span>The first fall to each boss move pays ") + J.s(DM_RP)) + " research points.</span> <span>A fall shared with a minion is a deed for the Choir, once a day.</span>")), L_UiCodex.cxRow("The Ledger counts its own", "At 10, 25 and 50 falls, the oldest name with no headstone gets one.")])))

