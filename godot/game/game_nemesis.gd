# Translated from src/game-nemesis.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameNemesis
extends RefCounted

static var NEM_CH = null
static var NEM_STAGE = null
static var NEM_MAX = null
static var NEM_KIT2 = null
static var NEM_ARCH = null
static var NEM_ARCH_HEAL = null
static var NEM_TRO = null
static var NEM_RAISE = null
static var NEM_OLD = null
static var NEM_DOOR_LV = null
static var NEM_VMAX = null
static var NEM_NAMES = null
static var NEM_VERB = null

static func _top():
	NEM_CH = 0.35
	NEM_STAGE = 0.1
	NEM_MAX = 3.0
	NEM_KIT2 = 2.0
	NEM_ARCH = 3.0
	NEM_ARCH_HEAL = 0.2
	NEM_TRO = 4.0
	NEM_RAISE = 15.0
	NEM_OLD = 28.0
	NEM_DOOR_LV = 5.0
	NEM_VMAX = 8.0
	NEM_NAMES = J.data("game_nemesis", "NEM_NAMES")
	NEM_VERB = ["gnawed down", "drowned", "burned", "silenced", "cut down", "unmade", "erased"]

static func nemOn(r = null):
	var _t1 = ((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r)))))
	var _t2 = ((not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) if J.t(((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) if J.t(((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var _t4 = ((not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) if J.t(((not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	return ((not not J.t(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func nemById(id = null):
	var _f1 = func(n = null):
		return J.eq((n.get("id") if n is Dictionary else J.g(n, "id")), id)
	var _t2 = J.mc_find(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func nemAt(di = null):
	var _f1 = func(n = null):
		return ((not J.t(L_GameSpokes.nemOut(n))) if J.t(J.eq((n.get("g") if n is Dictionary else J.g(n, "g")), di)) else J.eq((n.get("g") if n is Dictionary else J.g(n, "g")), di))
	var _f2 = func(a = null, b = null):
		return (J.n(nemUp(b)) - J.n(nemUp(a)))
	var _t3 = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1), _f2), 0.0)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func nemUp(n = null):
	return ((J.bor((n.get("k") if n is Dictionary else J.g(n, "k")), 0.0) - (J.m_floor(J.div(J.bor((n.get("k") if n is Dictionary else J.g(n, "k")), 0.0), 2.0)) if J.t((n.get("hm") if n is Dictionary else J.g(n, "hm"))) else 0.0)) + J.bor((n.get("wk") if n is Dictionary else J.g(n, "wk")), 0.0))

static func nemTitle(n = null):
	var _t2 = (((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + ", who ") + J.s((J.gi(NEM_VERB, (n.get("g") if n is Dictionary else J.g(n, "g"))) if J.t(J.gi(NEM_VERB, (n.get("g") if n is Dictionary else J.g(n, "g")))) else (NEM_VERB[0] if NEM_VERB is Array and NEM_VERB.size() > 0 else J.gi(NEM_VERB, 0.0))))) + " ")
	var _t3 = (J.g(J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0), "n") if J.t((J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0) if J.t((n.get("v") if n is Dictionary else J.g(n, "v"))) else (n.get("v") if n is Dictionary else J.g(n, "v")))) else (J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0) if J.t((n.get("v") if n is Dictionary else J.g(n, "v"))) else (n.get("v") if n is Dictionary else J.g(n, "v"))))
	return (_t2 + J.s((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "one of yours")))

static func nemFoeOk(e = null):
	var _t1 = ((not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) if J.t(((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e))))) else ((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) if J.t((not not (e is Array or e is Dictionary or (e and e == e)))) else (not not (e is Array or e is Dictionary or (e and e == e)))))
	var _t2 = ((not J.t((e.get("echo") if e is Dictionary else J.g(e, "echo")))) if J.t(((not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not J.t((e.get("risen") if e is Dictionary else J.g(e, "risen")))) if J.t(((not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return ((not J.t((e.get("stash") if e is Dictionary else J.g(e, "stash")))) if J.t(((not J.t((e.get("living") if e is Dictionary else J.g(e, "living")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((not J.t((e.get("living") if e is Dictionary else J.g(e, "living")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))

static func nemDown(e = null, tg = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((not J.t(nemOn(r)) or not (tg is Array or tg is Dictionary or (tg and tg == tg))) or J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p")) or J.t((tg.get("thrall") if tg is Dictionary else J.g(tg, "thrall")))) or not J.t(nemFoeOk(e))):
		return null
		pass
	if J.t((e.get("nem") if e is Dictionary else J.g(e, "nem"))):
		var n = nemById((e.get("nem") if e is Dictionary else J.g(e, "nem")))
		if not (n is Array or n is Dictionary or (n and n == n)):
			return null
			pass
		if n is Dictionary: n["k"] = (J.bor((n.get("k") if n is Dictionary else J.g(n, "k")), 0.0) + 1.0)
		else: J.sk(n, "k", (J.bor((n.get("k") if n is Dictionary else J.g(n, "k")), 0.0) + 1.0))
		J.mc_push((n.get("v") if n is Dictionary else J.g(n, "v")), {"n": (tg.get("nick") if tg is Dictionary else J.g(tg, "nick")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
		if J.gt(J.length_((n.get("v") if n is Dictionary else J.g(n, "v"))), NEM_VMAX):
			J.mc_splice((n.get("v") if n is Dictionary else J.g(n, "v")), 1.0, 1.0)
			pass
		if (J.ge((n.get("k") if n is Dictionary else J.g(n, "k")), NEM_ARCH) and not J.t((n.get("arch") if n is Dictionary else J.g(n, "arch")))):
			if n is Dictionary: n["arch"] = 1.0
			else: J.sk(n, "arch", 1.0)
			if e is Dictionary: e["arch"] = 1.0
			else: J.sk(e, "arch", 1.0)
			L_GamePlayer.tally("nemArch")
			L_GamePlayer.notify((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " has downed ") + J.s((n.get("k") if n is Dictionary else J.g(n, "k")))) + " of your dead. It is an arch-nemesis now."), "bad")
			pass
		J.fcall(L_GameRuns.log_, [(((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " adds ") + J.s((tg.get("nick") if tg is Dictionary else J.g(tg, "nick")))) + " to its tally."), "bad"])
		return null
		pass
	if J.ge(((tg.get("stage") if tg is Dictionary else J.g(tg, "stage")) if J.t((tg.get("stage") if tg is Dictionary else J.g(tg, "stage"))) else 0.0), 1.0):
		if e is Dictionary: e["nv"] = ((e.get("nv") if e is Dictionary else J.g(e, "nv")) if J.t((e.get("nv") if e is Dictionary else J.g(e, "nv"))) else [])
		else: J.sk(e, "nv", ((e.get("nv") if e is Dictionary else J.g(e, "nv")) if J.t((e.get("nv") if e is Dictionary else J.g(e, "nv"))) else []))
		var _t1 = L_GameAbbey.topTrait(tg)
		J.mc_push((e.get("nv") if e is Dictionary else J.g(e, "nv")), {"n": (tg.get("nick") if tg is Dictionary else J.g(tg, "nick")), "s": J.bor((tg.get("stage") if tg is Dictionary else J.g(tg, "stage")), 0.0), "t": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "")})
		pass

static func nemBirth(r = null):
	if not J.t(nemOn(r)):
		return null
		pass
	for e in J.iter((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))):
		if ((((not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) or not J.t((e.get("nv") if e is Dictionary else J.g(e, "nv")))) or not J.t(J.length_((e.get("nv") if e is Dictionary else J.g(e, "nv"))))) or J.t((e.get("nem") if e is Dictionary else J.g(e, "nem")))) or not J.t(nemFoeOk(e))):
			continue
			pass
		var _f1 = func(v = null):
			return (v.get("s") if v is Dictionary else J.g(v, "s"))
		var st = J.m_max_v(J.concat_all([J.to_array(J.mc_map((e.get("nv") if e is Dictionary else J.g(e, "nv")), _f1))]))
		var ch = J.add(NEM_CH, (J.n(NEM_STAGE) * J.m_max_v([0.0, (J.n(st) - 1.0)])))
		var _t2 = J.parse_int(J.mc_slice(J.s((e.get("id") if e is Dictionary else J.g(e, "id"))), 1.0), 10.0)
		var roll = J.div(J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0), 1301.0), 1000.0), 1000.0)
		var v_1 = (e.get("nv") if e is Dictionary else J.g(e, "nv"))
		J.del(e, "nv")
		if J.lt(roll, ch):
			nemMake(e, r, v_1)
			pass
		pass

static func nemMake(e = null, r = null, vs = null):
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var L_ = (J.gi(NEM_NAMES, di) if J.t(J.gi(NEM_NAMES, di)) else (NEM_NAMES[0] if NEM_NAMES is Array and NEM_NAMES.size() > 0 else J.gi(NEM_NAMES, 0.0)))
	var _f1 = func(n = null):
		return (n.get("name") if n is Dictionary else J.g(n, "name"))
	var used = J.mc_map(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
	var i0 = J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), di, 7.0), (float(L_.size()) if L_ is Array else J.length_(L_)))
	var name = J.gi(L_, i0)
	var j = 0.0
	var _first2 = true
	while true:
		if not _first2:
			j = J.n(j) + 1.0
			pass
		_first2 = false
		if not (J.lt(j, (float(L_.size()) if L_ is Array else J.length_(L_)))):
			break
		var x = J.gi(L_, J.mod(J.add(i0, j), (float(L_.size()) if L_ is Array else J.length_(L_))))
		if not J.mc_includes(used, x):
			name = x
			break
			pass
		pass
	var _f3 = func(a = null, b = null):
		return (J.n((b.get("s") if b is Dictionary else J.g(b, "s"))) - J.n((a.get("s") if a is Dictionary else J.g(a, "s"))))
	var best = J.gi(J.mc_sort(J.mc_slice(vs), _f3), 0.0)
	var _o4 = L_GameData.S
	var _t5 = J.n((_o4.get("uid") if _o4 is Dictionary else J.g(_o4, "uid")))
	if _o4 is Dictionary: _o4["uid"] = _t5 + 1.0
	else: J.sk(_o4, "uid", _t5 + 1.0)
	var _f6 = func(x_1 = null):
		return {"n": (x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n")), "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
	var n_1 = {"id": (_t5 + 1.0), "name": name, "g": di, "base": (e.get("base") if e is Dictionary else J.g(e, "base")), "role": (e.get("role") if e is Dictionary else J.g(e, "role")), "k": (float(vs.size()) if vs is Array else J.length_(vs)), "v": J.mc_map(vs, _f6), "tr": ((best.get("t") if best is Dictionary else J.g(best, "t")) if J.t(J.gi(L_GameSkillsMarket.TRAITS, (best.get("t") if best is Dictionary else J.g(best, "t")))) else ""), "born": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "wk": 0.0}
	if J.ge((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")), NEM_ARCH):
		if n_1 is Dictionary: n_1["arch"] = 1.0
		else: J.sk(n_1, "arch", 1.0)
		pass
	L_GamePantheon.godNemHalf(n_1)
	L_GameMarks.mkNamedArch(n_1)
	if L_GameData.S is Dictionary: L_GameData.S["nem"] = ((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])
	else: J.sk(L_GameData.S, "nem", ((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))
	if J.ge(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), NEM_MAX):
		var _f7 = func(a_1 = null, b_1 = null):
			return (J.n(nemUp(a_1)) - J.n(nemUp(b_1)))
		var w = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), _f7), 0.0)
		var _f8 = func(x_2 = null):
			return (not J.eq(x_2, w))
		if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f8)
		else: J.sk(L_GameData.S, "nem", J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f8))
		L_GamePlayer.notify((J.s((w.get("name") if w is Dictionary else J.g(w, "name"))) + " is forgotten: a new grudge takes its place."), "")
		pass
	J.mc_push((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), n_1)
	L_GamePlayer.tally("nemBorn")
	L_GameStory.stNemBorn(n_1, vs)
	L_GamePlayer.notify((((((((J.s((best.get("n") if best is Dictionary else J.g(best, "n"))) + " fell to ") + J.s(L_GameSkillsMarket.withArticle((e.get("base") if e is Dictionary else J.g(e, "base"))))) + ". It lives, and the Ledger gives it a name: ") + J.s(nemTitle(n_1))) + ". It waits in the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + "."), "bad")
	L_GamePlayer.moment(("A nemesis: " + J.s((n_1.get("name") if n_1 is Dictionary else J.g(n_1, "name")))), "bad")

static func nemDawn():
	if ((not J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) or not J.t(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))))) or (not J.eq(J.mod((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0), 0.0))):
		return null
		pass
	for n in J.iter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))):
		if n is Dictionary: n["wk"] = (J.bor((n.get("wk") if n is Dictionary else J.g(n, "wk")), 0.0) + 1.0)
		else: J.sk(n, "wk", (J.bor((n.get("wk") if n is Dictionary else J.g(n, "wk")), 0.0) + 1.0))
		L_GamePlayer.notify((((((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " still walks the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " with ") + J.s(J.g(J.gi((n.get("v") if n is Dictionary else J.g(n, "v")), 0.0), "n"))) + "'s name on its tally. It grows stronger (Lv +") + J.s(nemUp(n))) + ")."), "bad")
		pass
	L_GameSpokes.nemWalk()
	L_GameAfter.rcDawn()

static func nemDoor(r = null, out = null):
	L_GameSpokes.nemLair(r)
	if (((((not J.t(nemOn(r)) or J.t((r.get("nemU") if r is Dictionary else J.g(r, "nemU")))) or not J.t(nemAt((r.get("di") if r is Dictionary else J.g(r, "di"))))) or J.mc_includes(out, "boss")) or J.mc_includes(out, "script")) or J.mc_includes(out, "nem")):
		return out
		pass
	return J.mc_concat(out, ["nem"])

static func nemKit2(n = null, di = null):
	var own = J.gi(L_GameKits.KIT_OF, (n.get("base") if n is Dictionary else J.g(n, "base")))
	var _f1 = func(m = null):
		return J.gi(L_GameKits.KIT_OF, (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
	var _f2 = func(k = null):
		return ((not J.eq(k, own)) if (k is Array or k is Dictionary or (k and k == k)) else k)
	var ks = J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f1), _f2)]))])
	return (J.gi(ks, J.mod((n.get("id") if n is Dictionary else J.g(n, "id")), (float(ks.size()) if ks is Array else J.length_(ks)))) if J.t((float(ks.size()) if ks is Array else J.length_(ks))) else null)

static func nemFoe(n = null, di = null, lvl = null):
	var _f1 = func(m = null):
		return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (n.get("base") if n is Dictionary else J.g(n, "base")))
	var _t2 = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f1)
	var row = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), 0.0))
	var lv = J.add(J.add(lvl, nemUp(n)), L_GameWx.wxK("nem", "lvl", 0.0))
	var s = L_GamePlayer.mobStats(di, lv, (row[2] if row is Array and row.size() > 2 else J.gi(row, 2.0)), (row[3] if row is Array and row.size() > 3 else J.gi(row, 3.0)), false, true)
	var _o5 = L_GameData.S
	var _t6 = J.n((_o5.get("uid") if _o5 is Dictionary else J.g(_o5, "uid")))
	if _o5 is Dictionary: _o5["uid"] = _t6 + 1.0
	else: J.sk(_o5, "uid", _t6 + 1.0)
	var e = {"id": ("e" + J.s((_t6 + 1.0))), "name": (n.get("name") if n is Dictionary else J.g(n, "name")), "base": (row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0)), "role": (row[1] if row is Array and row.size() > 1 else J.gi(row, 1.0)), "rankI": di, "lvl": lv, "hf": (row[2] if row is Array and row.size() > 2 else J.gi(row, 2.0)), "af": (row[3] if row is Array and row.size() > 3 else J.gi(row, 3.0)), "boss": false, "elite": true, "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false, "nem": (n.get("id") if n is Dictionary else J.g(n, "id"))}
	if (J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (n.get("tr") if n is Dictionary else J.g(n, "tr"))))):
		if e is Dictionary: e["traits"] = [(n.get("tr") if n is Dictionary else J.g(n, "tr"))]
		else: J.sk(e, "traits", [(n.get("tr") if n is Dictionary else J.g(n, "tr"))])
		pass
	if J.ge(J.bor((n.get("k") if n is Dictionary else J.g(n, "k")), 0.0), NEM_KIT2):
		var k2 = nemKit2(n, di)
		if (k2 is Array or k2 is Dictionary or (k2 and k2 == k2)):
			if e is Dictionary: e["kit2"] = k2
			else: J.sk(e, "kit2", k2)
			pass
		pass
	if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))):
		if e is Dictionary: e["arch"] = 1.0
		else: J.sk(e, "arch", 1.0)
		pass
	if J.t((n.get("ch") if n is Dictionary else J.g(n, "ch"))):
		if e is Dictionary: e["stun"] = 1.0
		else: J.sk(e, "stun", 1.0)
		pass
	return e

static func nemRoom(list = null, di = null, lvl = null):
	var n = nemAt(di)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	var e = nemFoe(n, di, lvl)
	if J.t((float(list.size()) if list is Array else J.length_(list))):
		J.si(list, 0.0, e)
		pass
	else:
		J.mc_push(list, e)
		pass

static func nemHurt(e = null):
	if (((not J.t((e.get("arch") if e is Dictionary else J.g(e, "arch"))) or J.t((e.get("archU") if e is Dictionary else J.g(e, "archU")))) or not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) or J.ge((e.get("hp") if e is Dictionary else J.g(e, "hp")), (J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.5))):
		return null
		pass
	if e is Dictionary: e["archU"] = 1.0
	else: J.sk(e, "archU", 1.0)
	var h = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(NEM_ARCH_HEAL)))
	if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)])
	else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)]))
	L_GameRuns.mark(e, 0.0, h)
	if J.t((e.get("traits") if e is Dictionary else J.g(e, "traits"))):
		if e is Dictionary: e["traits"] = []
		else: J.sk(e, "traits", [])
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " devours what it stole from your dead and rises again (+") + J.s(h)) + " HP)."), "bad"])

static func nemSlain(e = null, r = null):
	if not J.t((e.get("nem") if e is Dictionary else J.g(e, "nem"))):
		return null
		pass
	var n = nemById((e.get("nem") if e is Dictionary else J.g(e, "nem")))
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	if J.t(L_GameSpokes.spkTake(n, r)):
		return null
		pass
	var _f1 = func(x = null):
		return (not J.eq(x, n))
	if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f1)
	else: J.sk(L_GameData.S, "nem", J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f1))
	L_GamePlayer.tally("nemSlain")
	L_GameMarks.mkNemScarHeal(n, r)
	if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))):
		L_GameMarks.mkRuneGift(r, ("left by " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))), (n.get("id") if n is Dictionary else J.g(n, "id")))
		pass
	L_GamePurse.psNemesis(n)
	if J.ge((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((n.get("born") if n is Dictionary else J.g(n, "born")))), NEM_OLD):
		L_GamePlayer.tally("nemOld")
		pass
	var key = L_GameSkillsMarket.trophyKey(e)
	if J.t(J.gi(L_GameSkillsMarket.TROPHY, key)):
		if r is Dictionary: r["troph"] = ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {})
		else: J.sk(r, "troph", ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {}))
		J.si((r.get("troph") if r is Dictionary else J.g(r, "troph")), key, J.add((J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key) if J.t(J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key)) else 0.0), J.m_round((J.n(NEM_TRO) * J.n(L_GamePantheon.godNemTro())))))
		pass
	var _f2 = func(m = null):
		return J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
	if not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2):
		L_GamePantheon.deedAt("nem", "clean")
		pass
	if J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0):
		L_GamePantheon.deedAt("nem", "frozen")
		pass
	if (((not J.eq(J.typeof_(L_GameRuns.HITTER), "undefined")) and (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) and J.t(L_GamePantheon.named(L_GameRuns.HITTER))):
		L_GamePantheon.deedAt("nem", "named")
		pass
	J.mc_push((r.get("loot") if r is Dictionary else J.g(r, "loot")), L_GameData.pickRow(L_GameData.tableFor((e.get("rankI") if e is Dictionary else J.g(e, "rankI")), (e.get("role") if e is Dictionary else J.g(e, "role")), true, false)))
	if e is Dictionary: e["avg"] = ((n.get("tr") if n is Dictionary else J.g(n, "tr")) if J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) else "+")
	else: J.sk(e, "avg", ((n.get("tr") if n is Dictionary else J.g(n, "tr")) if J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) else "+"))
	for v in J.iter((n.get("v") if n is Dictionary else J.g(n, "v"))):
		var _f3 = func(x_1 = null):
			return ((not J.t((x_1.get("av") if x_1 is Dictionary else J.g(x_1, "av")))) if J.t(J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n")))) else J.eq((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")), (v.get("n") if v is Dictionary else J.g(v, "n"))))
		var h = J.mc_find(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f3)
		if (h is Array or h is Dictionary or (h and h == h)):
			if h is Dictionary: h["av"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(h, "av", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		pass
	L_GameSpokes.spkSlain(n, J.NA, r)
	L_GameStory.stAvenged(n, L_GameRuns.HITTER)
	var _f4 = func(v_1 = null):
		return (v_1.get("n") if v_1 is Dictionary else J.g(v_1, "n"))
	J.fcall(L_GameRuns.log_, [((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " falls. ") + J.mc_join(J.mc_map((n.get("v") if n is Dictionary else J.g(n, "v")), _f4), ", ")) + (" are" if (J.length_((n.get("v") if n is Dictionary else J.g(n, "v"))) > 1.0) else " is")) + " avenged."), "story"])
	L_GamePlayer.moment((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " is avenged"), "gold")

static func nemRaise(c = null):
	return (J.add(NEM_RAISE, L_GameWx.wxK("nem", "rise", 0.0)) if ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("avg") if c is Dictionary else J.g(c, "avg")))) else 0.0)

static func nemTrait(c = null):
	return ((c.get("avg") if c is Dictionary else J.g(c, "avg")) if (((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("avg") if c is Dictionary else J.g(c, "avg")))) and J.t(J.gi(L_GameSkillsMarket.TRAITS, (c.get("avg") if c is Dictionary else J.g(c, "avg"))))) else null)

static func nemFix(g = null):
	if not J.has_key(g, "nem"):
		return null
		pass
	var _f1 = func(n = null):
		var _t2 = (J.eq(J.typeof_((n.get("name") if n is Dictionary else J.g(n, "name"))), "string") if J.t((J.eq(J.typeof_(n), "object") if (n is Array or n is Dictionary or (n and n == n)) else n)) else (J.eq(J.typeof_(n), "object") if (n is Array or n is Dictionary or (n and n == n)) else n))
		var _f3 = func(m = null):
			return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (n.get("base") if n is Dictionary else J.g(n, "base")))
		var _t4 = (J.eq(J.typeof_((n.get("base") if n is Dictionary else J.g(n, "base"))), "string") if J.t((J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		var _t5 = (J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "mobs"), _f3) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		var _t6 = (J.call_static("Array", "isArray", [(n.get("v") if n is Dictionary else J.g(n, "v"))]) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		return (J.length_((n.get("v") if n is Dictionary else J.g(n, "v"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	var ok = _f1
	var _f7 = func(n_1 = null):
		var _t8 = J.mc_slice(L_GamePhasesTown.cleanText((n_1.get("name") if n_1 is Dictionary else J.g(n_1, "name"))), 0.0, 40.0)
		var _f9 = func(v = null):
			return (J.eq(J.typeof_((v.get("n") if v is Dictionary else J.g(v, "n"))), "string") if (v is Array or v is Dictionary or (v and v == v)) else v)
		var _f10 = func(v_1 = null):
			var _t11 = L_GamePhasesTown.cleanNick((v_1.get("n") if v_1 is Dictionary else J.g(v_1, "n")))
			return {"n": (_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else "Nameless"), "d": J.m_max_v([1.0, J.m_floor(L_GamePlayer.num((v_1.get("d") if v_1 is Dictionary else J.g(v_1, "d")), 1.0))])}
		var o = {"id": J.m_floor(L_GamePlayer.num((n_1.get("id") if n_1 is Dictionary else J.g(n_1, "id")), 0.0)), "name": (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else "Nameless"), "g": (n_1.get("g") if n_1 is Dictionary else J.g(n_1, "g")), "base": (n_1.get("base") if n_1 is Dictionary else J.g(n_1, "base")), "role": ((n_1.get("role") if n_1 is Dictionary else J.g(n_1, "role")) if J.t(J.gi(L_GameData.ROLES, (n_1.get("role") if n_1 is Dictionary else J.g(n_1, "role")))) else "striker"), "k": J.m_max_v([1.0, J.m_floor(L_GamePlayer.num((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")), 1.0))]), "v": J.mc_map(J.mc_slice(J.mc_filter((n_1.get("v") if n_1 is Dictionary else J.g(n_1, "v")), _f9), 0.0, NEM_VMAX), _f10), "tr": ((n_1.get("tr") if n_1 is Dictionary else J.g(n_1, "tr")) if J.t(J.gi(L_GameSkillsMarket.TRAITS, (n_1.get("tr") if n_1 is Dictionary else J.g(n_1, "tr")))) else ""), "born": J.m_max_v([1.0, J.m_floor(L_GamePlayer.num((n_1.get("born") if n_1 is Dictionary else J.g(n_1, "born")), 1.0))]), "wk": J.m_max_v([0.0, J.m_floor(L_GamePlayer.num((n_1.get("wk") if n_1 is Dictionary else J.g(n_1, "wk")), 0.0))])}
		if J.t((n_1.get("arch") if n_1 is Dictionary else J.g(n_1, "arch"))):
			if o is Dictionary: o["arch"] = 1.0
			else: J.sk(o, "arch", 1.0)
			pass
		if J.t((n_1.get("rc") if n_1 is Dictionary else J.g(n_1, "rc"))):
			if o is Dictionary: o["rc"] = 1.0
			else: J.sk(o, "rc", 1.0)
			pass
		if J.t((n_1.get("hm") if n_1 is Dictionary else J.g(n_1, "hm"))):
			if o is Dictionary: o["hm"] = 1.0
			else: J.sk(o, "hm", 1.0)
			pass
		L_GameSpokes.spkNemFix(n_1, o)
		return keepOrder(n_1, o)
	var _f12 = func(n_2 = null):
		return J.length_((n_2.get("v") if n_2 is Dictionary else J.g(n_2, "v")))
	if g is Dictionary: g["nem"] = (J.mc_filter(J.mc_map(J.mc_slice(J.mc_filter((g.get("nem") if g is Dictionary else J.g(g, "nem")), ok), 0.0, NEM_MAX), _f7), _f12) if J.call_static("Array", "isArray", [(g.get("nem") if g is Dictionary else J.g(g, "nem"))]) else [])
	else: J.sk(g, "nem", (J.mc_filter(J.mc_map(J.mc_slice(J.mc_filter((g.get("nem") if g is Dictionary else J.g(g, "nem")), ok), 0.0, NEM_MAX), _f7), _f12) if J.call_static("Array", "isArray", [(g.get("nem") if g is Dictionary else J.g(g, "nem"))]) else []))

static func keepOrder(src = null, o = null):
	var out = {}
	for k in J.iter(J.call_static("Object", "keys", [src])):
		if J.has_key(o, k):
			J.si(out, k, J.gi(o, k))
			pass
		pass
	for k_1 in J.iter(J.call_static("Object", "keys", [o])):
		if not J.has_key(out, k_1):
			J.si(out, k_1, J.gi(o, k_1))
			pass
		pass
	return out

