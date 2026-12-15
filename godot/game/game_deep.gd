# Translated from src/game-deep.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameDeep
extends RefCounted

static var DEEP_ON = null
static var DP_FOLD_DAYS = null
static var DP_RIFT_VIL = null
static var DP_RIFT_ALD = null
static var DP_RIFT_GREY = null
static var DP_SIG_RP = null
static var DP_TW_MILE = null
static var DP_UP_DAYS = null
static var DP_CLIMB_MAX = null
static var DP_TW_G5 = null
static var DP_PAR_STAND = null
static var DP_PAR_EXP = null
static var DP_HUNGER_STAND = null
static var DP_REG_RP = null

static func _top():
	DEEP_ON = true
	DP_FOLD_DAYS = 3.0
	DP_RIFT_VIL = 20.0
	DP_RIFT_ALD = (-3.0)
	DP_RIFT_GREY = 3.0
	DP_SIG_RP = 3.0
	DP_TW_MILE = [25.0, 50.0, 75.0, 100.0]
	DP_UP_DAYS = 7.0
	DP_CLIMB_MAX = 10.0
	DP_TW_G5 = 75.0
	DP_PAR_STAND = 5.0
	DP_PAR_EXP = 0.05
	DP_HUNGER_STAND = 10.0
	DP_REG_RP = 2.0

static func dpOn():
	return ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (DEEP_ON is Array or DEEP_ON is Dictionary or (DEEP_ON and DEEP_ON == DEEP_ON)) else DEEP_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (DEEP_ON is Array or DEEP_ON is Dictionary or (DEEP_ON and DEEP_ON == DEEP_ON)) else DEEP_ON))

static func dpSt():
	if ((not J.t((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp"))) or (not J.eq(J.typeof_((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp"))), "object"))) or J.call_static("Array", "isArray", [(L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp"))])):
		if L_GameData.S is Dictionary: L_GameData.S["dp"] = {}
		else: J.sk(L_GameData.S, "dp", {})
		pass
	return (L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp"))

static func dpFoldOpen(d = null):
	if not J.t(dpOn()):
		return null
		pass
	var gs = []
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
			J.mc_push(gs, i)
			pass
		pass
	if not J.t((float(gs.size()) if gs is Array else J.length_(gs))):
		return null
		pass
	var g = J.gi(gs, J.mod(L_GameRivalTrials.dayHash(L_GameRift.weekNo(), J.bor(d, 0.0), 1119.0), (float(gs.size()) if gs is Array else J.length_(gs))))
	var _o2 = dpSt()
	var _t3 = {"g": g, "until": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), DP_FOLD_DAYS), "d": J.bor(d, 0.0)}
	if _o2 is Dictionary: _o2["fold"] = _t3
	else: J.sk(_o2, "fold", _t3)
	L_GamePlayer.tally("dpFolds")
	L_GamePlayer.notify((((("The Rift leaks: a fold door opens in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, g), "name"))) + " until day ") + J.s(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), DP_FOLD_DAYS))) + ". Clear the gate to pass through it."), "story")
	return g

static func dpFold(g = null):
	var _t1 = dpOn()
	var _t2 = ((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var f = (J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "fold") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (f if (((f is Array or f is Dictionary or (f and f == f)) and J.ge((f.get("until") if f is Dictionary else J.g(f, "until")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and ((g == null) or J.eq((f.get("g") if f is Dictionary else J.g(f, "g")), g))) else null)

static func dpFoldClear(r = null):
	var f = (dpFold((r.get("di") if r is Dictionary else J.g(r, "di"))) if (r is Array or r is Dictionary or (r and r == r)) else r)
	if ((((not (f is Array or f is Dictionary or (f and f == f)) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		return false
		pass
	J.del((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "fold")
	L_GamePlayer.tally("dpFoldWon")
	L_GameRift.gainShards(1.0, "a fold door")
	var it = null
	if J.ge((f.get("d") if f is Dictionary else J.g(f, "d")), L_GameRift.RB_AT):
		it = L_GameRift.makeRiftborn((f.get("d") if f is Dictionary else J.g(f, "d")), L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (f.get("d") if f is Dictionary else J.g(f, "d")), 1121.0), "through a fold door")
		if not (it is Array or it is Dictionary or (it and it == it)):
			L_GamePlayer.notify("Your bag is full: the fold door's Riftborn piece was lost.", "bad")
			pass
		pass
	if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("You pass through the fold door in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "name"))) + ": the Rift pays its toll."), "c": "ok"})
		pass
	return true

static func dpGateLine(i = null):
	var f = dpFold(i)
	return ((("<div role=\"note\" class=\"q-note ok\">A fold door stands open here until day " + J.s((f.get("until") if f is Dictionary else J.g(f, "until")))) + ". Clear the gate to pass through it.</div>") if (f is Array or f is Dictionary or (f and f == f)) else "")

static func dpRiftVil(r = null):
	if ((((not J.t(dpOn()) or not (r is Array or r is Dictionary or (r and r == r))) or not J.gt((r.get("rift") if r is Dictionary else J.g(r, "rift")), DP_RIFT_VIL)) or (not J.eq(J.typeof_(J.fv(L_GameVillages.stand)), "function"))) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return null
		pass
	var s = dpSt()
	if J.eq((s.get("rv") if s is Dictionary else J.g(s, "rv")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
		return null
		pass
	if s is Dictionary: s["rv"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(s, "rv", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GameVillages.stand("aldric", DP_RIFT_ALD, "the sky tears over them")
	L_GameVillages.stand("grey", DP_RIFT_GREY, "Riftstone tools")
	L_GamePlayer.tally("dpRiftVil")

static func dpSigils():
	if (not J.t(dpOn()) or (not J.eq(J.typeof_(J.fv(L_GameRift.sigOpenN)), "function"))):
		return 0.0
		pass
	var s = dpSt()
	var n = L_GameRift.sigOpenN()
	if (not J.eq(J.typeof_((s.get("sg") if s is Dictionary else J.g(s, "sg"))), "number")):
		if s is Dictionary: s["sg"] = n
		else: J.sk(s, "sg", n)
		return 0.0
		pass
	if J.le(n, (s.get("sg") if s is Dictionary else J.g(s, "sg"))):
		return 0.0
		pass
	var k = (J.n(n) - J.n((s.get("sg") if s is Dictionary else J.g(s, "sg"))))
	if s is Dictionary: s["sg"] = n
	else: J.sk(s, "sg", n)
	L_GamePlayer.tally("dpSigRP", k)
	return (L_GameResearch.rsGain((J.n(DP_SIG_RP) * J.n(k)), "new sigils") if J.eq(J.typeof_(J.fv(L_GameResearch.rsGain)), "function") else 0.0)

static func dpTowerMile(f0 = null, f = null):
	if not J.t(dpOn()):
		return null
		pass
	for k in J.iter(DP_TW_MILE):
		if (J.lt(f0, k) and J.ge(f, k)):
			var _o1 = dpSt()
			var _t2 = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), DP_UP_DAYS)
			if _o1 is Dictionary: _o1["up"] = _t2
			else: J.sk(_o1, "up", _t2)
			L_GamePlayer.tally("dpMile")
			L_GamePlayer.notify((("Floor " + J.s(k)) + " of the Hell Tower: the town hears of it and pays your costliest building's upkeep for a week."), "ok")
			pass
		pass

static func dpUpKey():
	if (((not J.t(dpOn()) or not J.t((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")))) or not J.ge(J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "up"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) or (not J.eq(J.typeof_(J.fv(L_GameDread.upkeepOf)), "function"))):
		return null
		pass
	var b = null
	var c = 0.0
	for k in J.iter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])):
		var x = L_GameDread.upkeepOf(k)
		if J.gt(x, c):
			c = x
			b = k
			pass
		pass
	return b

static func dpClimb():
	if (not J.t(dpOn()) or (not J.eq(J.typeof_(J.fv(L_GameAppr.apprClimbF)), "function"))):
		return null
		pass
	var s = dpSt()
	var c = J.m_min_v([DP_CLIMB_MAX, (J.bor((s.get("cl") if s is Dictionary else J.g(s, "cl")), 0.0) + J.m_floor(J.div(J.n(L_GameAppr.apprClimbF()), 10.0)))])
	if J.gt(c, J.bor((s.get("cl") if s is Dictionary else J.g(s, "cl")), 0.0)):
		if s is Dictionary: s["cl"] = c
		else: J.sk(s, "cl", c)
		L_GamePlayer.tally("dpClimb")
		pass

static func dpClimbF():
	return (J.bor(J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "cl"), 0.0) if (J.t(dpOn()) and J.t((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")))) else 0.0)

static func dpTwG():
	return (5.0 if ((J.t(dpOn()) and J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))) and J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), DP_TW_G5)) else 4.0)

static func dpParDi():
	if ((not J.t(dpOn()) or (not J.eq(J.typeof_(J.fv(L_GameRivalTrials.trialBestWeek)), "function"))) or not J.t((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")))):
		return (-1.0)
		pass
	var e = L_GameRivalTrials.trialBestWeek()
	return ((e.get("di") if e is Dictionary else J.g(e, "di")) if ((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("hp") if e is Dictionary else J.g(e, "hp")))) else (-1.0))

static func dpNearVil(di = null):
	if J.eq(J.typeof_(L_GameVillages.VIL_IDS), "undefined"):
		return null
		pass
	var b = null
	var bd = INF
	for v in J.iter(L_GameVillages.VIL_IDS):
		var d = L_GameMap.mapDist(J.g(J.gi(L_GameVillages.VILLAGES, v), "node"), L_GameMap.gateNode(di))
		if J.lt(d, bd):
			bd = d
			b = v
			pass
		pass
	return b

static func dpParVil(r = null):
	if (not J.t(dpOn()) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		return null
		pass
	var v = dpNearVil((r.get("di") if r is Dictionary else J.g(r, "di")))
	if (not (v is Array or v is Dictionary or (v and v == v)) or J.t(L_GameVillages.vilGone(v))):
		return null
		pass
	L_GameVillages.stand(v, DP_PAR_STAND, "a clean Trial")
	L_GamePlayer.tally("dpParVil")
	if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name")) + " hears of the clean work: +") + J.s(DP_PAR_STAND)) + " standing."), "c": "ok"})
		pass

static func dpExpK(t = null):
	return (DP_PAR_EXP if ((((t is Array or t is Dictionary or (t and t == t)) and ((t.get("di") if t is Dictionary else J.g(t, "di")) != null)) and (not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band"))) and J.eq(dpParDi(), (t.get("di") if t is Dictionary else J.g(t, "di")))) else 0.0)

static func dpStudyK(kind = null):
	if ((not J.t(dpOn()) or not J.t((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")))) or not J.t(J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "cur"))):
		return 1.0
		pass
	var c = J.g((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials")), "cur")
	var _f1 = func(m = null):
		return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), kind)
	return (2.0 if (((J.eq((c.get("w") if c is Dictionary else J.g(c, "w")), L_GameRivalTrials.trialWeek()) and J.ge((c.get("di") if c is Dictionary else J.g(c, "di")), 0.0)) and J.t(J.gi(L_GameData.DUNGEONS, (c.get("di") if c is Dictionary else J.g(c, "di"))))) and J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, (c.get("di") if c is Dictionary else J.g(c, "di"))), "mobs"), _f1)) else 1.0)

static func dpUnwritten(m = null):
	if (not J.t(dpOn()) or not (m is Array or m is Dictionary or (m and m == m))):
		return false
		pass
	var e = J.call_static("Object", "assign", [{"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "kind": ((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), "name": (m.get("name") if m is Dictionary else J.g(m, "name")), "rk": J.bor((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), 0.0), "lvl": (m.get("lvl") if m is Dictionary else J.g(m, "lvl")), "st": ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), "tr": J.mc_slice(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else [])), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, ({"kl": (m.get("kills") if m is Dictionary else J.g(m, "kills"))} if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else {}), {"uw": 1.0, "hs": 1.0}])
	if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_concat([e], ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []))
	else: J.sk(L_GameData.S, "memorial", J.mc_concat([e], ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])))
	while J.gt(J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), L_GamePhasesTown.MEM_MAX):
		var _f1 = func(x = null):
			return ((not J.t((x.get("hs") if x is Dictionary else J.g(x, "hs")))) if J.t((not J.t((x.get("maus") if x is Dictionary else J.g(x, "maus"))))) else (not J.t((x.get("maus") if x is Dictionary else J.g(x, "maus")))))
		var j = J.mc_lastIndexOf(J.mc_map((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f1), true)
		J.mc_splice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (L_GamePhasesTown.MEM_MAX if J.lt(j, 0.0) else j), 1.0)
		pass
	if J.eq(J.typeof_(J.fv(L_GameLines.lineAdd)), "function"):
		L_GameLines.lineAdd(m, true)
		pass
	L_GamePlayer.tally("dpUnwritten")
	return true

static func dpHunger(r = null):
	if ((not J.t(dpOn()) or not (r is Array or r is Dictionary or (r and r == r))) or (not J.eq((r.get("di") if r is Dictionary else J.g(r, "di")), L_GameData.ABBEY))):
		return null
		pass
	var s = dpSt()
	if J.t((s.get("hn") if s is Dictionary else J.g(s, "hn"))):
		return null
		pass
	if s is Dictionary: s["hn"] = 1.0
	else: J.sk(s, "hn", 1.0)
	if s is Dictionary: s["hs"] = 1.0
	else: J.sk(s, "hs", 1.0)
	L_GamePlayer.tally("dpHunger")
	if (J.eq(J.typeof_(J.fv(L_GameVillages.standAll)), "function") and (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))):
		L_GameVillages.standAll(DP_HUNGER_STAND, "the Hunger beaten")
		pass
	if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("The valley hears that the Hunger is beaten: every village +" + J.s(DP_HUNGER_STAND)) + " standing, and the next siege comes a tier lower."), "c": "ok"})
		pass

static func dpSiegeEase():
	return ((-1.0) if ((J.t(dpOn()) and J.t((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")))) and J.t(J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "hs"))) else 0.0)

static func dpSiegeDone():
	if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")))) and J.t(J.g((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "hs"))):
		J.del((L_GameData.S.get("dp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dp")), "hs")
		pass

static func dpRegRP():
	return (DP_REG_RP if ((J.t(dpOn()) and J.eq(J.typeof_(J.fv(L_GameGateRules.setCount)), "function")) and J.ge(L_GameGateRules.setCount(L_GameData.ABBEY), 3.0)) else 0.0)

static func dpFix(g = null):
	if not J.has_key(g, "dp"):
		return null
		pass
	var o = (g.get("dp") if g is Dictionary else J.g(g, "dp"))
	var _f1 = func(v = null):
		return (J.is_finite_(v) if J.t(J.eq(J.typeof_(v), "number")) else J.eq(J.typeof_(v), "number"))
	var n = _f1
	if ((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or J.call_static("Array", "isArray", [o])):
		J.del(g, "dp")
		return null
		pass
	var x = {}
	var f = (o.get("fold") if o is Dictionary else J.g(o, "fold"))
	if (((((((f is Array or f is Dictionary or (f and f == f)) and J.eq(J.typeof_(f), "object")) and J.call_static("Number", "isInteger", [(f.get("g") if f is Dictionary else J.g(f, "g"))])) and J.ge((f.get("g") if f is Dictionary else J.g(f, "g")), 0.0)) and J.lt((f.get("g") if f is Dictionary else J.g(f, "g")), L_GameData.GATE_N)) and J.t(J.fcall(n, [(f.get("until") if f is Dictionary else J.g(f, "until"))]))) and J.t(J.fcall(n, [(f.get("d") if f is Dictionary else J.g(f, "d"))]))):
		if x is Dictionary: x["fold"] = {"g": (f.get("g") if f is Dictionary else J.g(f, "g")), "until": J.m_floor((f.get("until") if f is Dictionary else J.g(f, "until"))), "d": J.m_max_v([0.0, J.m_floor((f.get("d") if f is Dictionary else J.g(f, "d")))])}
		else: J.sk(x, "fold", {"g": (f.get("g") if f is Dictionary else J.g(f, "g")), "until": J.m_floor((f.get("until") if f is Dictionary else J.g(f, "until"))), "d": J.m_max_v([0.0, J.m_floor((f.get("d") if f is Dictionary else J.g(f, "d")))])})
		pass
	for k in J.iter(["rv", "up", "sg"]):
		if (J.t(J.fcall(n, [J.gi(o, k)])) and J.ge(J.gi(o, k), 0.0)):
			J.si(x, k, J.m_floor(J.gi(o, k)))
			pass
		pass
	if (J.t(J.fcall(n, [(o.get("cl") if o is Dictionary else J.g(o, "cl"))])) and J.gt((o.get("cl") if o is Dictionary else J.g(o, "cl")), 0.0)):
		if x is Dictionary: x["cl"] = J.m_min_v([DP_CLIMB_MAX, J.m_floor((o.get("cl") if o is Dictionary else J.g(o, "cl")))])
		else: J.sk(x, "cl", J.m_min_v([DP_CLIMB_MAX, J.m_floor((o.get("cl") if o is Dictionary else J.g(o, "cl")))]))
		pass
	if J.t((o.get("hn") if o is Dictionary else J.g(o, "hn"))):
		if x is Dictionary: x["hn"] = 1.0
		else: J.sk(x, "hn", 1.0)
		pass
	if J.t((o.get("hs") if o is Dictionary else J.g(o, "hs"))):
		if x is Dictionary: x["hs"] = 1.0
		else: J.sk(x, "hs", 1.0)
		pass
	if g is Dictionary: g["dp"] = L_GameNemesis.keepOrder(o, x)
	else: J.sk(g, "dp", L_GameNemesis.keepOrder(o, x))

static func dpCxHTML():
	return ("<p class=\"group-h\">The deep places open outward</p>" + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Fold doors", (("A new weekly best in the Rift opens a fold door in one cleared gate for " + J.s(DP_FOLD_DAYS)) + " days. Clear that gate: a shard, and a Riftborn piece from a week deep enough.")), L_UiCodex.cxRow("Deep dives", (((((((("A Rift depth past " + J.s(DP_RIFT_VIL)) + " cleared: Saint Aldric's ") + J.s(DP_RIFT_ALD)) + " standing, Greyhollow +") + J.s(DP_RIFT_GREY)) + ", once a day. Each sigil that opens pays ") + J.s(DP_SIG_RP)) + " research points.")), L_UiCodex.cxRow("The Tower's floors", (((("<span>Floors 25, 50, 75 and 100: the town pays your costliest building's upkeep for a week.</span> <span>An apprentice's climb counts a floor of yours toward the abbey's deep key for every ten they climb (at most " + J.s(DP_CLIMB_MAX)) + ").</span> <span>From floor ") + J.s(DP_TW_G5)) + ", Tower parts sew at the Throne's tier.</span>")), L_UiCodex.cxRow("Trials", (((("<span>A Trial at par: the nearest village +" + J.s(DP_PAR_STAND)) + " standing.</span> <span>Expeditions to that gate this week are ") + J.s(J.m_round((J.n(DP_PAR_EXP) * 100.0)))) + "% likelier on every step.</span> <span>An apprentice studying a kind of the week's Trial gate learns twice as much.</span>")), L_UiCodex.cxRow("Vane Abbey", (((("<span>The name you cross out is written in the Memorial as Unwritten, with a headstone, and its line gains an ancestor counting double.</span> <span>The Hunger beaten: every village +" + J.s(DP_HUNGER_STAND)) + " standing and the next siege a tier lower, once a cycle.</span> <span>The full Scribe's Regalia: study pays +") + J.s(DP_REG_RP)) + " research points.</span>"))])))

