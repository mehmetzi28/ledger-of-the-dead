# Translated from src/game-fights.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameFights
extends RefCounted

static var PGATE_ON = null
static var RANKS_ON = null
static var PG_TW_FLOOR = null
static var RANK_TIER = null
static var GI_GATES = null
static var PURGE_WAVES = null
static var LAST_RITE_HEAL = null
static var PURGE_TBL = null

static func _top():
	PGATE_ON = true
	RANKS_ON = true
	PG_TW_FLOOR = 50.0
	RANK_TIER = 3.0
	GI_GATES = [0.66, 0.33]
	PURGE_WAVES = 3.0
	LAST_RITE_HEAL = 0.2
	PURGE_TBL = [["templar*", "flag", "striker", "exor", "mender"], ["templar", "exor", "pyre", "hound", "dog", "relic"], ["boss", "templar", "pyre", "relic", "flag", "mender"]]

static func pgOn(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((((not (PGATE_ON is Array or PGATE_ON is Dictionary or (PGATE_ON and PGATE_ON == PGATE_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not (e is Array or e is Dictionary or (e and e == e))) or not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) or not J.t((e.get("abil") if e is Dictionary else J.g(e, "abil")))) or J.t((e.get("hunger") if e is Dictionary else J.g(e, "hunger")))):
		return false
		pass
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		return J.ge(J.bor((r.get("tier") if r is Dictionary else J.g(r, "tier")), 0.0), RANK_TIER)
		pass
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		return (not not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard"))))
		pass
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		return J.ge(J.bor((r.get("tw") if r is Dictionary else J.g(r, "tw")), 0.0), PG_TW_FLOOR)
		pass
	return J.ge(L_GameGateRules.runHeat(), 2.0)

static func pgLine(e = null, p = null):
	return J.m_max_v([1.0, J.m_floor((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(p)))])

static func fgHold(e = null, d = null):
	if (not J.gt(d, 0.0) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return d
		pass
	if J.t(pgOn(e)):
		var p = ((e.get("pgAt") if e is Dictionary else J.g(e, "pgAt")) if J.t((e.get("pgAt") if e is Dictionary else J.g(e, "pgAt"))) else L_GamePhasesTown.phaseAt())
		var L_ = pgLine(e, p)
		if J.t((e.get("pgate") if e is Dictionary else J.g(e, "pgate"))):
			return J.m_max_v([0.0, J.m_min_v([d, (J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - J.n(((e.get("pgL") if e is Dictionary else J.g(e, "pgL")) if J.t((e.get("pgL") if e is Dictionary else J.g(e, "pgL"))) else L_)))])])
			pass
		if (((not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2"))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), L_)) and J.lt((J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - J.n(d)), L_)) and not J.t(L_GamePantheon.hibernates(e))):
			if e is Dictionary: e["pgate"] = 1.0
			else: J.sk(e, "pgate", 1.0)
			if e is Dictionary: e["pgL"] = L_
			else: J.sk(e, "pgL", L_)
			L_GamePlayer.tally("pgate")
			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " holds at the edge of its second phase. It will show its twist before it falls further."), "bad"])
			return (J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - J.n(L_))
			pass
		if ((J.t((e.get("gi") if e is Dictionary else J.g(e, "gi"))) and J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))) and not J.t((e.get("lr") if e is Dictionary else J.g(e, "lr")))):
			var L2 = pgLine(e, (GI_GATES[1] if GI_GATES is Array and GI_GATES.size() > 1 else J.gi(GI_GATES, 1.0)))
			if (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), L2) and J.lt((J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - J.n(d)), L2)):
				if e is Dictionary: e["pgate"] = 1.0
				else: J.sk(e, "pgate", 1.0)
				if e is Dictionary: e["pgL"] = L2
				else: J.sk(e, "pgL", L2)
				if e is Dictionary: e["lr"] = 1.0
				else: J.sk(e, "lr", 1.0)
				L_GamePlayer.tally("pgate")
				lastRite(e)
				return (J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - J.n(L2))
				pass
			pass
		pass
	var _f1 = func(o = null):
		var _t2 = (J.eq((o.get("base") if o is Dictionary else J.g(o, "base")), "Relic Bearer") if J.t((J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))) else (J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0) if J.t((not J.eq(o, e))) else (not J.eq(o, e))))
		return (J.eq((o.get("rk") if o is Dictionary else J.g(o, "rk")), (e.get("rk") if e is Dictionary else J.g(e, "rk"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	if ((((((RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) and J.t((e.get("rk") if e is Dictionary else J.g(e, "rk")))) and not J.t((e.get("bnU") if e is Dictionary else J.g(e, "bnU")))) and J.ge(d, (e.get("hp") if e is Dictionary else J.g(e, "hp")))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 1.0)) and J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1)):
		if e is Dictionary: e["bnU"] = 1.0
		else: J.sk(e, "bnU", 1.0)
		L_GamePlayer.tally("bannerSave")
		J.fcall(L_GameRuns.log_, [(("The Relic Bearer's banner holds " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + " up at 1 HP."), "bad"])
		return (J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - 1.0)
		pass
	return d

static func pgLift(e = null):
	if ((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("pgate") if e is Dictionary else J.g(e, "pgate")))):
		J.del(e, "pgate")
		J.del(e, "pgL")
		pass

static func lastRite(e = null):
	var n = 0.0
	for f in J.iter(L_GameRuns.liveFoes()):
		var h = J.m_min_v([(J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) - J.n((f.get("hp") if f is Dictionary else J.g(f, "hp")))), J.m_round((J.n((f.get("maxHp") if f is Dictionary else J.g(f, "maxHp"))) * J.n(LAST_RITE_HEAL)))])
		if (J.gt(h, 0.0) and (not J.eq(f, e))):
			var _o1 = f
			var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), h)
			if _o1 is Dictionary: _o1["hp"] = _t2
			else: J.sk(_o1, "hp", _t2)
			n = J.n(n) + 1.0
			pass
		pass
	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " speaks the Last Rite: ") + J.s(n)) + " of the living mend, and it will not fall further this turn."), "bad"])
	L_GamePlayer.moment("The Last Rite", "bad")
	J.fcall(L_Scenes.sfx, ["phase"])

static func RANK_FRONT(e = null):
	return (((e.get("boss") if e is Dictionary else J.g(e, "boss")) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "vanguard")) if J.t(((e.get("boss") if e is Dictionary else J.g(e, "boss")) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "vanguard"))) else J.eq((e.get("base") if e is Dictionary else J.g(e, "base")), "Templar Shieldwall"))

static func rankSplit(r = null, list = null):
	J.del(r, "rank2")
	if (((not (RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) or not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or J.lt(J.bor((r.get("tier") if r is Dictionary else J.g(r, "tier")), 0.0), RANK_TIER)) or ((float(list.size()) if list is Array else J.length_(list)) < 2.0)):
		return list
		pass
	var a = J.mc_filter(list, J.fv(RANK_FRONT))
	var _f1 = func(e = null):
		return (not J.t(RANK_FRONT(e)))
	var b = J.mc_filter(list, _f1)
	if J.eq(J.bor((r.get("tier") if r is Dictionary else J.g(r, "tier")), 0.0), 4.0):
		var _f2 = func(x = null, y = null):
			return ((1.0 if J.mc_test(_RE0, (y.get("base") if y is Dictionary else J.g(y, "base"))) else 0.0) - (1.0 if J.mc_test(_RE0, (x.get("base") if x is Dictionary else J.g(x, "base"))) else 0.0))
		J.mc_sort(b, _f2)
		pass
	if not J.t((float(b.size()) if b is Array else J.length_(b))):
		var _f3 = func(e_1 = null):
			return (not J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))))
		var _f4 = func(e_2 = null):
			return (not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))))
		b = [J.gi(J.mc_splice(a, (J.mc_findIndex(a, _f4) if (J.mc_findIndex(a, _f3) >= 0.0) else ((float(a.size()) if a is Array else J.length_(a)) - 1.0)), 1.0), 0.0)]
		pass
	if not J.t((float(a.size()) if a is Array else J.length_(a))):
		a = [J.mc_shift(b)]
		pass
	var _f5 = func(e_3 = null):
		if e_3 is Dictionary: e_3["rk"] = 1.0
		else: J.sk(e_3, "rk", 1.0)
	J.mc_forEach(a, _f5)
	var _f6 = func(e_4 = null):
		if e_4 is Dictionary: e_4["rk"] = 2.0
		else: J.sk(e_4, "rk", 2.0)
	J.mc_forEach(b, _f6)
	if r is Dictionary: r["rank2"] = b
	else: J.sk(r, "rank2", b)
	return a

static func rankIn(r = null):
	if (J.t((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))) and J.t(J.length_((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))))):
		var L_ = (r.get("rank2") if r is Dictionary else J.g(r, "rank2"))
		J.del(r, "rank2")
		J.mcall((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), "push", J.concat_all([J.to_array(L_)]))
		L_GamePlayer.tally("rank2")
		var _f1 = func(e = null):
			return (e.get("name") if e is Dictionary else J.g(e, "name"))
		J.fcall(L_GameRuns.log_, [(("The second rank comes over the wall: " + J.mc_join(J.mc_map(L_, _f1), ", ")) + "."), "bad"])
		L_Fx.fxe("boss", (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))
		return true
		pass
	if J.t((r.get("addT") if r is Dictionary else J.g(r, "addT"))):
		J.del(r, "addT")
		var _f2 = func(e_1 = null):
			return (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))
		var b = J.mc_find(L_GameRuns.liveFoes(), _f2)
		if (b is Array or b is Dictionary or (b and b == b)):
			var a = L_GameGateRules.summonAdd(b)
			if (a is Array or a is Dictionary or (a and a == a)):
				L_GamePlayer.tally("court")
				J.fcall(L_GameRuns.log_, [(((J.s((b.get("name") if b is Dictionary else J.g(b, "name"))) + "'s court answers: ") + J.s((a.get("name") if a is Dictionary else J.g(a, "name")))) + " joins the fight."), "bad"])
				return true
				pass
			pass
		pass
	return false

static func rankTurn(r = null):
	if (J.ge((r.get("turn") if r is Dictionary else J.g(r, "turn")), 2.0) and (J.t((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))) or J.t((r.get("addT") if r is Dictionary else J.g(r, "addT"))))):
		rankIn(r)
		pass

static func rankHeld(r = null):
	return (not not ((((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("rank2") if r is Dictionary else J.g(r, "rank2")))) and J.t(J.length_((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))))) and J.t(rankIn(r))))

static func courtSetup(r = null, boss = null):
	J.del(r, "addT")
	if ((((((((RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) and (boss is Array or boss is Dictionary or (boss and boss == boss))) and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and J.ge(L_GameGateRules.runHeat(), 2.0)):
		if r is Dictionary: r["addT"] = 1.0
		else: J.sk(r, "addT", 1.0)
		pass

static func purgeSetup(r = null):
	if ((RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) and J.t((r.get("purge") if r is Dictionary else J.g(r, "purge")))):
		if r is Dictionary: r["rooms"] = PURGE_WAVES
		else: J.sk(r, "rooms", PURGE_WAVES)
		pass

static func purgeWave(r = null, W = null):
	return (PURGE_TBL if ((RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) and J.t((r.get("purge") if r is Dictionary else J.g(r, "purge")))) else W)

static func purgeBoss(e = null):
	if (((((RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "purge"))) and (e is Array or e is Dictionary or (e and e == e))) and J.eq((e.get("base") if e is Dictionary else J.g(e, "base")), "The Grand Inquisitor")):
		if e is Dictionary: e["gi"] = 1.0
		else: J.sk(e, "gi", 1.0)
		if e is Dictionary: e["pgAt"] = (GI_GATES[0] if GI_GATES is Array and GI_GATES.size() > 0 else J.gi(GI_GATES, 0.0))
		else: J.sk(e, "pgAt", (GI_GATES[0] if GI_GATES is Array and GI_GATES.size() > 0 else J.gi(GI_GATES, 0.0)))
		pass

static func fgWaveDone(r = null):
	if not (r is Array or r is Dictionary or (r and r == r)):
		return null
		pass
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		L_GamePlayer.tally("sgWaves")
		L_GamePlayer.tally("sgWaveT", J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0))
		pass
	else:
		if (((J.t(L_GameRift.roomBoss(r, (r.get("room") if r is Dictionary else J.g(r, "room")))) and J.ge(L_GameGateRules.runHeat(), 2.0)) and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))):
			L_GamePlayer.tally("bbRooms")
			L_GamePlayer.tally("bbT", J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0))
			pass

static func fgRankTag(r = null):
	return (((" &middot; <span class=\"bad\">Rank 2 arrives next turn (" + J.s(J.length_((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))))) + ")</span>") if (((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("rank2") if r is Dictionary else J.g(r, "rank2")))) and J.t(J.length_((r.get("rank2") if r is Dictionary else J.g(r, "rank2"))))) else (" &middot; <span class=\"bad\">Its court arrives next turn</span>" if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("addT") if r is Dictionary else J.g(r, "addT")))) else ""))

static func crInit(R = null, posts = null, party = null):
	var _f1 = func(a = null, u = null):
		return J.add(a, J.bor((u.get("lvl") if u is Dictionary else J.g(u, "lvl")), 0.0))
	var _f2 = func(u_1 = null):
		return J.gt((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), 0.0)
	var _f3 = func(a_1 = null, u_2 = null):
		return J.add(a_1, J.bor((u_2.get("lvl") if u_2 is Dictionary else J.g(u_2, "lvl")), 0.0))
	var _t4 = (J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "vault") if J.t(J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "vault")) else J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "stair"))
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (J.gt(J.mc_reduce(posts, _f1, 0.0), J.mc_reduce(J.mc_filter(party, _f2), _f3, 0.0)) if (RANKS_ON is Array or RANKS_ON is Dictionary or (RANKS_ON and RANKS_ON == RANKS_ON)) else RANKS_ON))

static func pitStepSt():
	var P_ = L_GamePit.pitSt()
	return ((P_.get("step") if P_ is Dictionary else J.g(P_, "step")) if ((J.t((P_.get("step") if P_ is Dictionary else J.g(P_, "step"))) and J.call_static("Array", "isArray", [J.g((P_.get("step") if P_ is Dictionary else J.g(P_, "step")), "u")])) and J.call_static("Array", "isArray", [J.g((P_.get("step") if P_ is Dictionary else J.g(P_, "step")), "o")])) else null)

static func pitStepStart(uids = null, bet = null):
	if (J.t(pitStepSt()) or J.t(L_GamePit.pitWhy(uids))):
		return false
		pass
	var _o1 = L_GamePit.pitSt()
	var _t2 = {"u": J.mc_slice(uids), "o": [], "b": J.m_max_v([0.0, J.m_min_v([L_GamePit.pitBetMax(), J.m_floor((J.n(bet) if J.t(J.n(bet)) else 0.0))])])}
	if _o1 is Dictionary: _o1["step"] = _t2
	else: J.sk(_o1, "step", _t2)
	return true

static func pitStepView():
	var st = pitStepSt()
	if not (st is Array or st is Dictionary or (st and st == st)):
		return null
		pass
	var o = L_GamePit.pitOpp()
	if not (o is Array or o is Dictionary or (o and o == o)):
		return null
		pass
	var mine = L_GamePit.pitMine((st.get("u") if st is Dictionary else J.g(st, "u")))
	var foes = (L_GameSpokes.spkPitNemFoes(o) if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem") else L_GamePit.pitChamp((o.get("i") if o is Dictionary else J.g(o, "i"))))
	return L_GamePit.pitSim(mine, foes, ((st.get("o") if st is Dictionary else J.g(st, "o")) if J.t(J.length_((st.get("o") if st is Dictionary else J.g(st, "o")))) else "none"), L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0), (o.get("i") if o is Dictionary else J.g(o, "i")), 2327.0), J.length_((st.get("o") if st is Dictionary else J.g(st, "o"))))

static func pitStep(order = null):
	var st = pitStepSt()
	if (not (st is Array or st is Dictionary or (st and st == st)) or not J.t(J.gi(L_GamePit.PIT_TAC, order))):
		return null
		pass
	J.mc_push((st.get("o") if st is Dictionary else J.g(st, "o")), order)
	var v = pitStepView()
	if ((v is Array or v is Dictionary or (v and v == v)) and (J.t((v.get("done") if v is Dictionary else J.g(v, "done"))) or J.ge(J.length_((st.get("o") if st is Dictionary else J.g(st, "o"))), L_GamePit.PIT_TURNS))):
		var o = J.mc_slice((st.get("o") if st is Dictionary else J.g(st, "o")))
		var u = (st.get("u") if st is Dictionary else J.g(st, "u"))
		var b = (st.get("b") if st is Dictionary else J.g(st, "b"))
		J.del(L_GamePit.pitSt(), "step")
		return L_GamePit.pitFight(u, o, b)
		pass
	return v

static func pitStepAll():
	var st = pitStepSt()
	if not (st is Array or st is Dictionary or (st and st == st)):
		return null
		pass
	var o = J.mc_slice((st.get("o") if st is Dictionary else J.g(st, "o")))
	var u = (st.get("u") if st is Dictionary else J.g(st, "u"))
	var b = (st.get("b") if st is Dictionary else J.g(st, "b"))
	J.del(L_GamePit.pitSt(), "step")
	return L_GamePit.pitFight(u, (o if J.t((float(o.size()) if o is Array else J.length_(o))) else "none"), b)

static func pitStepFix(p = null, o = null):
	var s = (p.get("step") if p is Dictionary else J.g(p, "step"))
	var _f1 = func(k = null):
		return J.gi(L_GamePit.PIT_TAC, k)
	if ((((s is Array or s is Dictionary or (s and s == s)) and J.call_static("Array", "isArray", [(s.get("u") if s is Dictionary else J.g(s, "u"))])) and J.call_static("Array", "isArray", [(s.get("o") if s is Dictionary else J.g(s, "o"))])) and J.mc_every((s.get("o") if s is Dictionary else J.g(s, "o")), _f1)):
		var _f2 = func(x = null):
			return J.call_static("Number", "isInteger", [x])
		if o is Dictionary: o["step"] = {"u": J.mc_filter((s.get("u") if s is Dictionary else J.g(s, "u")), _f2), "o": J.mc_slice((s.get("o") if s is Dictionary else J.g(s, "o")), 0.0, L_GamePit.PIT_TURNS), "b": J.m_max_v([0.0, J.bor((s.get("b") if s is Dictionary else J.g(s, "b")), 0.0)])}
		else: J.sk(o, "step", {"u": J.mc_filter((s.get("u") if s is Dictionary else J.g(s, "u")), _f2), "o": J.mc_slice((s.get("o") if s is Dictionary else J.g(s, "o")), 0.0, L_GamePit.PIT_TURNS), "b": J.m_max_v([0.0, J.bor((s.get("b") if s is Dictionary else J.g(s, "b")), 0.0)])})
		pass

static func pitStepHTML():
	var v = pitStepView()
	var st = pitStepSt()
	if (not (v is Array or v is Dictionary or (v and v == v)) or not (st is Array or st is Dictionary or (st and st == st))):
		return ""
		pass
	var n = J.length_((st.get("o") if st is Dictionary else J.g(st, "o")))
	var _f1 = func(u = null):
		return (((("<div class=\"tt-row\"><div><h4>" + J.s((u.get("n") if u is Dictionary else J.g(u, "n")))) + "</h4><div class=\"u-sub\">") + ((((J.s(J.m_round((u.get("hp") if u is Dictionary else J.g(u, "hp")))) + " / ") + J.s((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))) + " HP") if J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0) else "Down")) + "</div></div></div>")
	var bar = _f1
	var _f2 = func(x = null):
		return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), n)
	var last = J.mc_filter((v.get("log") if v is Dictionary else J.g(v, "log")), _f2)
	var _f3 = func(x_1 = null):
		return (((("<div class=\"u-sub\">" + J.s((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0)))) + " ") + ("falls" if J.eq((x_1[2] if x_1 is Array and x_1.size() > 2 else J.gi(x_1, 2.0)), "falls") else ((((J.s((x_1[2] if x_1 is Array and x_1.size() > 2 else J.gi(x_1, 2.0))) + " ") + J.s((x_1[3] if x_1 is Array and x_1.size() > 3 else J.gi(x_1, 3.0)))) + " for ") + J.s((x_1[4] if x_1 is Array and x_1.size() > 4 else J.gi(x_1, 4.0)))))) + "</div>")
	var _f4 = func(k = null):
		return (((((("<button class=\"btn small\" data-a=\"pitturn\" data-k=\"" + J.s(k)) + "\" title=\"") + J.s(J.g(J.gi(L_GamePit.PIT_TAC, k), "d"))) + "\">") + J.s(J.g(J.gi(L_GamePit.PIT_TAC, k), "name"))) + "</button>")
	return ((((((((((("<p class=\"group-h\">Turn by turn &middot; turn " + J.s(J.add(n, 1.0))) + "</p><div class=\"items\">") + J.mc_join(J.mc_map((v.get("mine") if v is Dictionary else J.g(v, "mine")), bar), "")) + "</div><p class=\"group-h\">Against</p><div class=\"items\">") + J.mc_join(J.mc_map((v.get("foes") if v is Dictionary else J.g(v, "foes")), bar), "")) + "</div>") + ((("<div class=\"pit-log\">" + J.mc_join(J.mc_map(last, _f3), "")) + "</div>") if J.t((float(last.size()) if last is Array else J.length_(last))) else "")) + "<p class=\"q-note\">This turn's order:</p><div class=\"chips\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePit.PIT_TAC]), _f4), "")) + "</div>") + "<div class=\"btns\"><button class=\"btn small\" data-a=\"pitall\">Resolve at once</button></div>")

static func fgCxHTML():
	return ("<p class=\"group-h\">Fights one action can't skip</p>" + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("The phase gate", (((("<span>A boss with its second phase still to come holds at the line against one action: the rest of the blow is lost, and it falls further only after it has acted once.</span> <span>Siege bosses from tier " + J.s(RANK_TIER)) + ", gate bosses at Brutal and Nightmare, Tower wardens from floor ") + J.s(PG_TW_FLOOR)) + " and Rift guardians.</span>")), L_UiCodex.cxRow("Two ranks", (("<span>From siege tier " + J.s(RANK_TIER)) + ", a wave comes in two ranks: the vanguards, Shieldwalls and the boss at once, the rest at the start of turn 2.</span> <span>A Relic Bearer's banner keeps its rank from the first lethal blow, once each, while it stands.</span>")), L_UiCodex.cxRow("The Purge", (("<span>" + J.s(PURGE_WAVES)) + " waves of two ranks.</span> <span>The Grand Inquisitor holds at 66% and at 33%: Absolution, then the Last Rite.</span>")), L_UiCodex.cxRow("A Brutal court", "At Brutal and Nightmare, a gate boss is joined by one of its court on turn 2."), L_UiCodex.cxRow("The crypt's initiative", "In a vault, on the stairs, or where your posts outrank the band, your posts strike first."), L_UiCodex.cxRow("Turn by turn in the Pit", "<span>A bout can be fought one turn at a time, with a new order each turn.</span> <span>Resolve at once keeps the last order to the end.</span>")])))

static var _RE0 = J.re("Hound", "")
