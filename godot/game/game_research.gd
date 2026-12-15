# Translated from src/game-research.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameResearch
extends RefCounted

static var RESEARCH_ON = null
static var RS_SRC = null
static var RS_LIB_LV = null
static var RS_TIER_NEED = null
static var RS_BR = null
static var RS_NODE = null
static var RS_IDS = null

static func _top():
	RESEARCH_ON = true
	RS_SRC = {"study": 3.0, "ledger": 5.0, "page": 3.0, "appr": 2.0, "phase": 2.0, "secret": 10.0}
	RS_LIB_LV = 2.0
	RS_TIER_NEED = 2.0
	RS_BR = J.data("game_research", "RS_BR")
	RS_NODE = J.data("game_research", "RS_NODE")
	RS_IDS = J.call_static("Object", "keys", [RS_NODE])
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("rsCap_anatomy"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("rsCap_occult"), 1.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("rsCap_logistics"), 1.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("rsCap_warfare"), 1.0)
	var _f5 = func():
		return J.ge(L_GamePlayer.T_("rsAll"), 1.0)
	var _f6 = func(_p0 = null):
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
	J.mc_forEach([["rs_anatomy", "The Perfect Dead", "Research the capstone of Anatomy.", _f1, {"raise": 2.0}, 4.0], ["rs_occult", "Ink of the Book", "Research the capstone of the Occult.", _f2, {"manap": 3.0}, 4.0], ["rs_logistics", "The Necropolis", "Research the capstone of Logistics.", _f3, {"goldp": 3.0}, 4.0], ["rs_warfare", "Undying Legion", "Research the capstone of Warfare.", _f4, {"drp": 2.0}, 4.0], ["rs_all", "The Whole Book", "Research every node of the tree.", _f5, {"xpp": 4.0}, 5.0]], _f6)

static func rsHas(id = null):
	var _t1 = ((not not J.t((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")))) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)) else RESEARCH_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)) else RESEARCH_ON))
	return ((not not J.t(J.gi((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")), id))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func rsB(k = null):
	if ((not (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")))):
		return 0.0
		pass
	var v = 0.0
	for id in J.keys((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research"))):
		var N = J.gi(RS_NODE, id)
		if (((N is Array or N is Dictionary or (N and N == N)) and J.t((N.get("b") if N is Dictionary else J.g(N, "b")))) and J.t(J.gi((N.get("b") if N is Dictionary else J.g(N, "b")), k))):
			v = J.add(v, J.gi((N.get("b") if N is Dictionary else J.g(N, "b")), k))
			pass
		pass
	return v

static func rsN(br = null):
	var _f1 = func(id = null):
		return (rsHas(id) if J.t(J.eq(J.g(J.gi(RS_NODE, id), "br"), br)) else J.eq(J.g(J.gi(RS_NODE, id), "br"), br))
	return J.length_(J.mc_filter(RS_IDS, _f1))

static func rsGain(n = null, why = null):
	if ((not (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.gt(n, 0.0)):
		return 0.0
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rp"] = J.add(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0), n)
	else: J.sk(L_GameData.S, "rp", J.add(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0), n))
	L_GamePlayer.tally("rpGot", n)
	return n

static func rsWhy(id = null):
	var N = J.gi(RS_NODE, id)
	if not (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)):
		return "off"
		pass
	if not (N is Array or N is Dictionary or (N and N == N)):
		return "No such node."
		pass
	if J.t(rsHas(id)):
		return "Already researched."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if J.gt((N.get("t") if N is Dictionary else J.g(N, "t")), 1.0):
		var _f1 = func(x = null):
			var _t2 = (J.eq(J.g(J.gi(RS_NODE, x), "t"), (J.n((N.get("t") if N is Dictionary else J.g(N, "t"))) - 1.0)) if J.t(J.eq(J.g(J.gi(RS_NODE, x), "br"), (N.get("br") if N is Dictionary else J.g(N, "br")))) else J.eq(J.g(J.gi(RS_NODE, x), "br"), (N.get("br") if N is Dictionary else J.g(N, "br"))))
			return (rsHas(x) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var lo = J.length_(J.mc_filter(RS_IDS, _f1))
		if J.lt(lo, RS_TIER_NEED):
			return (((((("Needs " + J.s(RS_TIER_NEED)) + " nodes of tier ") + J.s((J.n((N.get("t") if N is Dictionary else J.g(N, "t"))) - 1.0))) + " in ") + J.s(J.g(J.gi(RS_BR, (N.get("br") if N is Dictionary else J.g(N, "br"))), "name"))) + ".")
			pass
		pass
	if J.lt(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0), (N.get("rp") if N is Dictionary else J.g(N, "rp"))):
		return (("Needs " + J.s((N.get("rp") if N is Dictionary else J.g(N, "rp")))) + " research points.")
		pass
	return L_GamePurse.rsWhy2(id)

static func rsLearn(id = null):
	if J.t(rsWhy(id)):
		return false
		pass
	var N = J.gi(RS_NODE, id)
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("rp") if _o1 is Dictionary else J.g(_o1, "rp"))) - J.n((N.get("rp") if N is Dictionary else J.g(N, "rp"))))
	if _o1 is Dictionary: _o1["rp"] = _t2
	else: J.sk(_o1, "rp", _t2)
	L_GamePurse.rsLearn2(id)
	if not J.t((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp"))):
		J.del(L_GameData.S, "rp")
		pass
	if L_GameData.S is Dictionary: L_GameData.S["research"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")), {J.key(id): 1.0}])
	else: J.sk(L_GameData.S, "research", J.call_static("Object", "assign", [{}, (L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")), {J.key(id): 1.0}]))
	L_GamePlayer.tally("rsNodes")
	if J.t((N.get("cap") if N is Dictionary else J.g(N, "cap"))):
		L_GamePlayer.tally(("rsCap_" + J.s((N.get("br") if N is Dictionary else J.g(N, "br")))))
		pass
	L_GamePantheon.deedAt("research", (N.get("br") if N is Dictionary else J.g(N, "br")))
	if J.t((N.get("cap") if N is Dictionary else J.g(N, "cap"))):
		L_GamePantheon.deedAt("research", "cap")
		pass
	if J.mc_every(RS_IDS, J.fv(rsHas)):
		L_GamePlayer.tally("rsAll")
		pass
	L_GamePlayer.syncArmy()
	return true

static func rsStudyRP():
	return J.add(J.add(J.add(J.add((RS_SRC.get("study") if RS_SRC is Dictionary else J.g(RS_SRC, "study")), J.m_max_v([0.0, (J.n(L_GamePhasesTown.bl("library")) - J.n(RS_LIB_LV))])), L_GameWx.wxK("research", "study", 0.0)), L_GameMarks.mkStudy()), L_GameDeep.dpRegRP())

static func rsStudyWhy():
	if not (RESEARCH_ON is Array or RESEARCH_ON is Dictionary or (RESEARCH_ON and RESEARCH_ON == RESEARCH_ON)):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.ge(L_GamePhasesTown.bl("library"), 1.0):
		return "Needs the Library."
		pass
	if J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0):
		return "Needs a watch."
		pass
	return ""

static func rsStudy():
	if J.t(rsStudyWhy()):
		return 0.0
		pass
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	L_GamePlayer.tally("rsStudy")
	var g = rsGain(rsStudyRP(), "study")
	if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0):
		L_GamePlayer.endDay()
		pass
	return g

static func rsRaise():
	return (3.0 if J.t(rsHas("clean")) else 0.0)

static func rsRaiseMax():
	return (5.0 if J.t(rsHas("perfect")) else 0.0)

static func rsFuse():
	return (1.0 if J.t(rsHas("sinew")) else 0.0)

static func rsBind():
	return (0.1 if J.t(rsHas("wind")) else 0.0)

static func rsShatter(m = null):
	return (100.0 if ((J.t(rsHas("deathless")) and (m is Array or m is Dictionary or (m and m == m))) and J.ge((m.get("stage") if m is Dictionary else J.g(m, "stage")), 4.0)) else (5.0 if J.t(rsHas("soft")) else 0.0))

static func rsStrikeMana():
	return (1.0 if J.t(rsHas("manalines")) else 0.0)

static func rsCorr(n = null):
	return ((J.n(n) * 0.8) if (J.gt(n, 0.0) and J.t(rsHas("corr"))) else n)

static func rsSiph():
	return (1.1 if J.t(rsHas("weights")) else 1.0)

static func rsSkill():
	return (1.05 if J.t(rsHas("grammar")) else 1.0)

static func rsWard():
	return (1.15 if J.t(rsHas("wardmind")) else 1.0)

static func rsCd(x = null):
	return ((J.n(x) - 1.0) if (J.gt(x, 1.0) and J.t(rsHas("ink"))) else x)

static func rsTro():
	return (1.1 if J.t(rsHas("ledger")) else 1.0)

static func rsEmb():
	return (2.0 if J.t(rsHas("cold")) else 0.0)

static func rsStep():
	return (1.0 if J.t(rsHas("roads")) else 0.0)

static func rsTrade():
	return (2.0 if J.t(rsHas("tithe")) else 1.0)

static func rsExp():
	return (0.05 if J.t(rsHas("supply")) else 0.0)

static func rsUpkeep():
	return (0.7 if J.t(rsHas("grand")) else 1.0)

static func rsBl(k = null):
	return (1.0 if ((((J.t(rsHas("necro")) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")))) and (J.bor(J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k), 0.0) >= 1.0)) and J.lt(J.bor(J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k), 0.0), L_GamePhasesTown.BUILD_MAX)) else 0.0)

static func rsStudyK():
	return (10.0 if J.t(rsHas("notes")) else 0.0)

static func rsWeak(rs = null):
	return (1.1 if (J.lt(rs, 0.0) and J.t(rsHas("weak"))) else 1.0)

static func rsWorks():
	return (0.75 if J.t(rsHas("siegecraft")) else 1.0)

static func rsTether():
	return (0.05 if J.t(rsHas("legion")) else 0.0)

static func rsDoctrine(d = null):
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (((not (r is Array or r is Dictionary or (r and r == r)) or not (L_GameRuns.BLOW is Array or L_GameRuns.BLOW is Dictionary or (L_GameRuns.BLOW and L_GameRuns.BLOW == L_GameRuns.BLOW))) or not J.t((L_GameRuns.BLOW.get("w") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "w")))) or not J.t(rsHas("doctrine"))):
		return d
		pass
	if not J.t((r.get("rsD") if r is Dictionary else J.g(r, "rsD"))):
		if r is Dictionary: r["rsD"] = ((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n")) if J.t((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n"))) else 1.0)
		else: J.sk(r, "rsD", ((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n")) if J.t((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n"))) else 1.0))
		pass
	return (J.m_max_v([1.0, J.m_round((J.n(d) * 0.75))]) if (J.eq((r.get("rsD") if r is Dictionary else J.g(r, "rsD")), ((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n")) if J.t((L_GameRuns.BLOW.get("n") if L_GameRuns.BLOW is Dictionary else J.g(L_GameRuns.BLOW, "n"))) else 1.0)) and not J.t((r.get("rsD2") if r is Dictionary else J.g(r, "rsD2")))) else d)

static func rsDoctrineDone():
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("rsD") if r is Dictionary else J.g(r, "rsD")))) and not J.t((r.get("rsD2") if r is Dictionary else J.g(r, "rsD2")))):
		if r is Dictionary: r["rsD2"] = 1.0
		else: J.sk(r, "rsD2", 1.0)
		pass

static func rsDawn():
	if (J.t(rsHas("yard")) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), 0.0)):
		L_GameTown2.yardDawn()
		pass
	L_GamePurse.psPitDrills()

static func rsKeep(keep = null):
	if J.t((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp"))):
		if keep is Dictionary: keep["rp"] = (L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp"))
		else: J.sk(keep, "rp", (L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")))
		pass
	if J.t((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research"))):
		if keep is Dictionary: keep["research"] = (L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research"))
		else: J.sk(keep, "research", (L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")))
		pass

static func rsFix(g = null):
	if J.has_key(g, "rp"):
		if g is Dictionary: g["rp"] = J.m_max_v([0.0, J.bor((g.get("rp") if g is Dictionary else J.g(g, "rp")), 0.0)])
		else: J.sk(g, "rp", J.m_max_v([0.0, J.bor((g.get("rp") if g is Dictionary else J.g(g, "rp")), 0.0)]))
		if not J.t((g.get("rp") if g is Dictionary else J.g(g, "rp"))):
			J.del(g, "rp")
			pass
		pass
	if J.has_key(g, "research"):
		var o = {}
		if (J.t((g.get("research") if g is Dictionary else J.g(g, "research"))) and J.eq(J.typeof_((g.get("research") if g is Dictionary else J.g(g, "research"))), "object")):
			for k in J.keys((g.get("research") if g is Dictionary else J.g(g, "research"))):
				if (J.t(J.gi(RS_NODE, k)) and J.t(J.gi((g.get("research") if g is Dictionary else J.g(g, "research")), k))):
					J.si(o, k, 1.0)
					pass
				pass
			pass
		if J.t(J.length_(J.call_static("Object", "keys", [o]))):
			if g is Dictionary: g["research"] = o
			else: J.sk(g, "research", o)
			pass
		else:
			J.del(g, "research")
			pass
		pass

