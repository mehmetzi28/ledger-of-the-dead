# Translated from src/game-builds.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameBuilds
extends RefCounted

static var SGN = null
static var RUNES = null
static var RUNE_IDS = null

static func _top():
	var _f1 = func():
		return (("Every minion gains a ward of " + J.s(L_GameProgression.capPct(L_GameData.SGN_WARD))) + " of its max HP.")
	var _f2 = func():
		return (((("Drain " + J.s(L_GameProgression.capPct(L_GameData.SGN_DRAIN))) + " of every foe's current HP (") + J.s(L_GameProgression.capPct(L_GameData.SGN_DRAIN_BOSS))) + " from bosses), ignoring armor, and mend your army for the total, the most hurt first.")
	var _f3 = func():
		return "Freeze every foe that is not a boss for a turn. A boss is Chilled for 2 turns instead, and any move it was charging breaks."
	var _f4 = func():
		return (("Every poisoned or blighted foe bursts for " + J.s(L_GameProgression.capPct(L_GameData.SGN_BLOOM))) + " of your Siphon as rot, and every foe is Blighted for a turn.")
	SGN = {"bone": {"name": "Ossuary Gate", "desc": _f1}, "blood": {"name": "Exsanguinate", "desc": _f2}, "frost": {"name": "White Silence", "desc": _f3}, "rot": {"name": "Bloom of Ruin", "desc": _f4}}
	RUNES = J.data("game_builds", "RUNES")
	RUNE_IDS = J.call_static("Object", "keys", [RUNES])

static func foeNbrs(t = null):
	var L_ = L_GameRuns.liveFoes()
	var i = J.mc_indexOf(L_, t)
	var _f1 = func(o = null):
		return ((not J.eq(o, t)) if (o is Array or o is Dictionary or (o and o == o)) else o)
	return J.mc_filter([J.gi(L_, (J.n(i) - 1.0)), J.gi(L_, J.add(i, 1.0))], _f1)

static func useLance(t = null, rk = null):
	var fz = J.gt((t.get("stun") if t is Dictionary else J.g(t, "stun")), 0.0)
	var d = J.fcall(L_GameRuns.hit, [(((((J.n(L_GamePlayer.pSiph()) * J.n(J.add(L_GameData.LANCE_BASE, (J.n(L_GameData.LANCE_STEP) * J.n(rk))))) * J.n(L_GameData.dmgMul())) * J.n(L_GamePlayer.skMul())) * J.n(L_GameGateRules.shadowK())) * J.n((L_GameData.LANCE_SHATTER if ((fz is Array or fz is Dictionary or (fz and fz == fz)) and J.t(L_GameFaithStory.hasMod("lance", "a"))) else 1.0)))])
	L_GameRuns.hurtFoe(t, d, "frost")
	L_Fx.fxe("ward", t)
	var held = (((not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))) if J.t((not J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))))) else J.lt((J.m_random() * 100.0), J.add(L_GameData.LANCE_BOSS, (10.0 * J.n(rk))))) if J.t(J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)) else J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0))
	if (held is Array or held is Dictionary or (held and held == held)):
		if t is Dictionary: t["stun"] = J.add(J.add(J.m_max_v([((t.get("stun") if t is Dictionary else J.g(t, "stun")) if J.t((t.get("stun") if t is Dictionary else J.g(t, "stun"))) else 0.0), 1.0]), L_GamePantheon.faithFrozen(t)), L_GameWx.wxFrozen())
		else: J.sk(t, "stun", J.add(J.add(J.m_max_v([((t.get("stun") if t is Dictionary else J.g(t, "stun")) if J.t((t.get("stun") if t is Dictionary else J.g(t, "stun"))) else 0.0), 1.0]), L_GamePantheon.faithFrozen(t)), L_GameWx.wxFrozen()))
		L_GamePlayer.tally("frozen")
		pass
	var nb = foeNbrs(t)
	var _f1 = func(o = null):
		return L_GameGateRules.addSt(o, "chilled", 1.0)
	J.mc_forEach(nb, _f1)
	var spread = null
	if (J.t(L_GameFaithStory.hasMod("lance", "b")) and J.t((float(nb.size()) if nb is Array else J.length_(nb)))):
		var _f2 = func(o_1 = null):
			return (not J.t((o_1.get("boss") if o_1 is Dictionary else J.g(o_1, "boss"))))
		var _t3 = J.mc_find(nb, _f2)
		spread = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)
		if (spread is Array or spread is Dictionary or (spread and spread == spread)):
			if spread is Dictionary: spread["stun"] = J.m_max_v([((spread.get("stun") if spread is Dictionary else J.g(spread, "stun")) if J.t((spread.get("stun") if spread is Dictionary else J.g(spread, "stun"))) else 0.0), 1.0])
			else: J.sk(spread, "stun", J.m_max_v([((spread.get("stun") if spread is Dictionary else J.g(spread, "stun")) if J.t((spread.get("stun") if spread is Dictionary else J.g(spread, "stun"))) else 0.0), 1.0]))
			L_GamePlayer.tally("frozen")
			pass
		pass
	J.fcall(L_GameRuns.log_, [((((("Hoarfrost Lance strikes " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d)) + (" (shatterpoint)" if ((fz is Array or fz is Dictionary or (fz and fz == fz)) and J.t(L_GameFaithStory.hasMod("lance", "a"))) else "")) + ".")])
	J.fcall(L_GameRuns.log_, [((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " freezes solid.") if (held is Array or held is Dictionary or (held and held == held)) else (J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " shakes off the frost."))])
	if J.t((float(nb.size()) if nb is Array else J.length_(nb))):
		J.fcall(L_GameRuns.log_, [(((("The cold chills " + J.s((float(nb.size()) if nb is Array else J.length_(nb)))) + " foe") + ("s" if ((float(nb.size()) if nb is Array else J.length_(nb)) > 1.0) else "")) + " beside it.")])
		pass
	if (spread is Array or spread is Dictionary or (spread and spread == spread)):
		J.fcall(L_GameRuns.log_, [(J.s((spread.get("name") if spread is Dictionary else J.g(spread, "name"))) + " freezes too.")])
		pass
	if J.t(hasRune("lance", "a")):
		var _f4 = func(x = null):
			return (not J.eq(x, t))
		var o_2 = J.mc_pop(J.mc_filter(L_GameRuns.liveFoes(), _f4))
		if (o_2 is Array or o_2 is Dictionary or (o_2 and o_2 == o_2)):
			var d2 = J.m_round((J.n(d) * J.n(L_GameData.RUNE_GLACIER)))
			L_GameRuns.hurtFoe(o_2, d2, "frost")
			J.fcall(L_GameRuns.log_, [(((("Glacier: the lance runs on into " + J.s((o_2.get("name") if o_2 is Dictionary else J.g(o_2, "name")))) + " for ") + J.s(d2)) + ".")])
			pass
		pass
	if ((J.t(hasRune("lance", "b")) and (fz is Array or fz is Dictionary or (fz and fz == fz))) and not J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
		J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd"), "lance", 0.0)
		J.fcall(L_GameRuns.log_, ["Cold Snap: the lance is ready again.", "ok"])
		pass

static func pestN(u = null):
	return J.m_min_v([L_GameData.PEST_MAX, J.length_(J.call_static("Object", "keys", [(((u.get("dots") if u is Dictionary else J.g(u, "dots")) if (u is Array or u is Dictionary or (u and u == u)) else u) if J.t(((u.get("dots") if u is Dictionary else J.g(u, "dots")) if (u is Array or u is Dictionary or (u and u == u)) else u)) else {})]))])

static func pestK(u = null):
	var rk = L_GameData.sk("pest")
	return ((1.0 + ((J.n(L_GameData.PEST_STEP) * J.n(rk)) * J.n(pestN(u)))) if (rk is Array or rk is Dictionary or (rk and rk == rk)) else 1.0)

static func pestCrit():
	var _t1 = L_GameFaithStory.hasMod("pest", "b")
	return (J.lt(J.m_random(), L_GamePlayer.critChance()) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func pestDeath(e = null):
	if ((not J.t(L_GameFaithStory.hasMod("pest", "a")) or not J.t((e.get("dots") if e is Dictionary else J.g(e, "dots")))) or (J.length_(J.call_static("Object", "keys", [(e.get("dots") if e is Dictionary else J.g(e, "dots"))])) < 2.0)):
		return null
		pass
	var _f1 = func(o = null):
		var _f2 = func(k = null):
			return J.gi((o.get("dots") if o is Dictionary else J.g(o, "dots")), k)
		return ((not (J.t((o.get("dots") if o is Dictionary else J.g(o, "dots"))) and J.mc_every(J.call_static("Object", "keys", [(e.get("dots") if e is Dictionary else J.g(e, "dots"))]), _f2))) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))
	var L_ = J.mc_filter(L_GameRuns.liveFoes(), _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return null
		pass
	var o_1 = (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))
	var _f3 = func(x = null):
		return (not (J.t((o_1.get("dots") if o_1 is Dictionary else J.g(o_1, "dots"))) and J.t(J.gi((o_1.get("dots") if o_1 is Dictionary else J.g(o_1, "dots")), x))))
	var k_1 = J.mc_find(J.call_static("Object", "keys", [(e.get("dots") if e is Dictionary else J.g(e, "dots"))]), _f3)
	var w = J.gi((e.get("dots") if e is Dictionary else J.g(e, "dots")), k_1)
	L_GameGateRules.addDot(o_1, k_1, (w.get("d") if w is Dictionary else J.g(w, "d")), J.m_max_v([2.0, (w.get("t") if w is Dictionary else J.g(w, "t"))]))
	J.fcall(L_GameRuns.log_, [(((((("Contagion: " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + "'s ") + J.s(k_1)) + " passes to ") + J.s((o_1.get("name") if o_1 is Dictionary else J.g(o_1, "name")))) + "."), "ok"])

static func endureK():
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.gt((r.get("turn") if r is Dictionary else J.g(r, "turn")), L_GameData.ENDURE_FROM)):
		return 1.0
		pass
	return (1.0 + J.m_min_v([L_GameData.CON_ENDURE_CAP, (J.div((J.n(L_GameData.CON_ENDURE) * J.m_max_v([0.0, L_GameData.A("constitution")])), 10.0) * (J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))) - J.n(L_GameData.ENDURE_FROM)))]))

static func requiemStrikes():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq((r.get("requiem") if r is Dictionary else J.g(r, "requiem")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))))):
		return null
		pass
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if not J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			continue
			pass
		var tg = L_GameGateRules.minionTarget(m)
		if not (tg is Array or tg is Dictionary or (tg and tg == tg)):
			break
			pass
		var d = J.fcall(L_GameRuns.hit, [(((((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameData.dmgMul())) * J.n(((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0) else 1.0))) * J.n(L_GameData.REQUIEM_MUL)) * J.n(L_GameAsc.ascUlt())) * J.n(L_GameGateRules.hexK(m))) * J.n(L_GameGateRules.rowK(m))) * J.n(L_GameRuns.breakK(m, tg)))])
		L_GameRuns.hurtFoe(tg, d, L_GameData.minionType(m))
		L_Fx.fxe("mhit", tg, {"by": L_GameRuns.fxKey(m)})
		J.fcall(L_GameRuns.log_, [(((((("Requiem: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " strikes ") + J.s((tg.get("name") if tg is Dictionary else J.g(tg, "name")))) + " again for ") + J.s(d)) + ".")])
		L_GameRuns.minionOnHit(m, tg)
		pass
	L_GameRuns.checkDeaths()

static func longNameRise(e = null, r = null):
	if ((((((not J.ge((r.get("lname") if r is Dictionary else J.g(r, "lname")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) or J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) or J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) or J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) or J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) or J.t((e.get("echo") if e is Dictionary else J.g(e, "echo")))) or J.t((e.get("stash") if e is Dictionary else J.g(e, "stash")))):
		return false
		pass
	var _f1 = func(c = null):
		return J.eq((c.get("id") if c is Dictionary else J.g(c, "id")), ("c" + J.s((e.get("id") if e is Dictionary else J.g(e, "id")))))
	var i = J.mc_findIndex((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1)
	if J.lt(i, 0.0):
		return false
		pass
	var c_1 = J.gi(J.mc_splice((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), i, 1.0), 0.0)
	var lv = J.m_min_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), (c_1.get("lvl") if c_1 is Dictionary else J.g(c_1, "lvl"))])
	var _o2 = L_GameData.S
	var _t3 = J.n((_o2.get("uid") if _o2 is Dictionary else J.g(_o2, "uid")))
	if _o2 is Dictionary: _o2["uid"] = _t3 + 1.0
	else: J.sk(_o2, "uid", _t3 + 1.0)
	var m = {"uid": (_t3 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name")), "kind": (c_1.get("base") if c_1 is Dictionary else J.g(c_1, "base")), "role": (c_1.get("role") if c_1 is Dictionary else J.g(c_1, "role")), "rankI": (c_1.get("rankI") if c_1 is Dictionary else J.g(c_1, "rankI")), "lvl": lv, "lvl0": lv, "xp": 0.0, "boss": false, "elite": false, "hf": (c_1.get("hf") if c_1 is Dictionary else J.g(c_1, "hf")), "af": (c_1.get("af") if c_1 is Dictionary else J.g(c_1, "af")), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [], "thrall": true, "ln": 1.0}
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
	L_GamePlayer.tally("lnThralls")
	J.fcall(L_GameRuns.log_, [(("The Long Name: " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + " rises at once to fight for you this room."), "ok"])
	return true

static func lnClear():
	if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
		var _f1 = func(m = null):
			return (not J.t((m.get("ln") if m is Dictionary else J.g(m, "ln"))))
		if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
		pass

static func fiveByFive():
	var _f1 = func(p = null):
		var _f2 = func(id = null):
			return J.ge(L_GameData.sk(id), L_GameSkillsMarket.SK_MAX)
		return (J.mc_every(J.g(J.gi(L_GameProgression.PATHS, p), "skills"), _f2) if J.t((J.length_(J.g(J.gi(L_GameProgression.PATHS, p), "skills")) >= 5.0)) else (J.length_(J.g(J.gi(L_GameProgression.PATHS, p), "skills")) >= 5.0))
	return J.mc_some(J.call_static("Object", "keys", [L_GameProgression.PATHS]), _f1)

static func sgnPath():
	var P_ = ((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if ((not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or not J.t((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")))) or J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameData.SGN_LV)):
		return null
		pass
	var k = J.call_static("Object", "keys", [L_GameProgression.PATHS])
	var best = J.m_max_v(J.concat_all([J.to_array(J.mc_map(k, J.fv(L_GameProgression.pathPts)))]))
	if J.lt(best, L_GameProgression.CAP_MIN):
		return null
		pass
	var _f1 = func(p = null):
		return J.eq(L_GameProgression.pathPts(p), best)
	var t = J.mc_filter(k, _f1)
	return ((P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath")) if J.mc_includes(t, (P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath"))) else (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))

static func canSgn():
	var _t1 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t2 = ((not not J.t(sgnPath())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sgnU"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), L_GameData.SGN_COST) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.gt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 0.0)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return ((J.length_(L_GameRuns.liveFoes()) > 0.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)

static func useSgn():
	if not J.t(canSgn()):
		return false
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var p = sgnPath()
	var _o1 = P_
	var _t2 = (J.n((_o1.get("mana") if _o1 is Dictionary else J.g(_o1, "mana"))) - J.n(L_GameData.SGN_COST))
	if _o1 is Dictionary: _o1["mana"] = _t2
	else: J.sk(_o1, "mana", _t2)
	if r is Dictionary: r["sgnU"] = 1.0
	else: J.sk(r, "sgnU", 1.0)
	L_GamePlayer.tally("sgnCast")
	L_GamePlayer.tally(("sgn_" + J.s(p)))
	if (p is String and p == "bone"):
		for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
			if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				if m is Dictionary: m["mw"] = J.m_max_v([((m.get("mw") if m is Dictionary else J.g(m, "mw")) if J.t((m.get("mw") if m is Dictionary else J.g(m, "mw"))) else 0.0), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameData.SGN_WARD)))])
				else: J.sk(m, "mw", J.m_max_v([((m.get("mw") if m is Dictionary else J.g(m, "mw")) if J.t((m.get("mw") if m is Dictionary else J.g(m, "mw"))) else 0.0), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(L_GameData.SGN_WARD)))]))
				L_GameRuns.mark(m, 0.0, 0.0)
				pass
			pass
		L_Fx.fxe("ward", P_)
		J.fcall(L_GameRuns.log_, ["Ossuary Gate: a wall of bone rises around every one of your dead.", "ok"])
		pass
	else:
		if (p is String and p == "blood"):
			var tot = 0.0
			for o in J.iter(L_GameRuns.liveFoes()):
				var d = J.m_max_v([1.0, J.m_round((J.n((o.get("hp") if o is Dictionary else J.g(o, "hp"))) * J.n((L_GameData.SGN_DRAIN_BOSS if J.t((o.get("boss") if o is Dictionary else J.g(o, "boss"))) else L_GameData.SGN_DRAIN))))])
				L_GameRuns.hurtFoe(o, d, "shad")
				tot = J.add(tot, d)
				pass
			var left = tot
			var _f3 = func(u = null):
				return J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)
			var _f4 = func(x = null, y = null):
				return (J.div(J.n((x.get("hp") if x is Dictionary else J.g(x, "hp"))), J.n((L_GamePlayer.pMax() if J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), "p") else (x.get("maxHp") if x is Dictionary else J.g(x, "maxHp"))))) - J.div(J.n((y.get("hp") if y is Dictionary else J.g(y, "hp"))), J.n((L_GamePlayer.pMax() if J.eq((y.get("id") if y is Dictionary else J.g(y, "id")), "p") else (y.get("maxHp") if y is Dictionary else J.g(y, "maxHp"))))))
			for a in J.iter(J.mc_sort(J.mc_filter(L_GameRuns.allies(), _f3), _f4)):
				if J.le(left, 0.0):
					break
					pass
				var need_ = (J.n((L_GamePlayer.pMax() if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))))
				if J.le(need_, 0.0):
					continue
					pass
				var h = L_GameRuns.healAlly(a, J.m_min_v([need_, left]))
				left = (J.n(left) - J.m_max_v([h, 1.0]))
				pass
			L_Fx.fxe("mend", P_)
			J.fcall(L_GameRuns.log_, [(("Exsanguinate drains " + J.s(tot)) + " HP from your foes into your side."), "ok"])
			pass
		else:
			if (p is String and p == "frost"):
				for o_1 in J.iter(L_GameRuns.liveFoes()):
					if J.t((o_1.get("boss") if o_1 is Dictionary else J.g(o_1, "boss"))):
						L_GameGateRules.addSt(o_1, "chilled", 2.0)
						pass
					else:
						if o_1 is Dictionary: o_1["stun"] = J.m_max_v([((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun")) if J.t((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun"))) else 0.0), 1.0])
						else: J.sk(o_1, "stun", J.m_max_v([((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun")) if J.t((o_1.get("stun") if o_1 is Dictionary else J.g(o_1, "stun"))) else 0.0), 1.0]))
						pass
					if J.t((o_1.get("charging") if o_1 is Dictionary else J.g(o_1, "charging"))):
						L_GamePhasesTown.breakCharge(o_1, (("White Silence breaks " + J.s((o_1.get("name") if o_1 is Dictionary else J.g(o_1, "name")))) + "'s focus."))
						pass
					L_GameRuns.mark(o_1, 0.0, 0.0)
					pass
				L_GamePlayer.tally("frozen")
				J.fcall(L_GameRuns.log_, ["White Silence: the foes stand frozen in it.", "ok"])
				pass
			else:
				var _f5 = func(o_2 = null):
					return ((J.g((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")), "poison") if J.t(J.g((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")), "poison")) else J.g((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")), "blight")) if J.t((o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots"))) else (o_2.get("dots") if o_2 is Dictionary else J.g(o_2, "dots")))
				var hit0 = J.mc_filter(L_GameRuns.liveFoes(), _f5)
				var tot_1 = 0.0
				for o_3 in J.iter(hit0):
					var d_1 = J.fcall(L_GameRuns.hit, [(((J.n(L_GamePlayer.pSiph()) * J.n(L_GameData.SGN_BLOOM)) * J.n(L_GameData.pierceMul(1.0))) * J.n(L_GamePlayer.skMul()))])
					L_GameRuns.hurtFoe(o_3, d_1, "rot")
					L_Fx.fxe("burst", o_3)
					tot_1 = J.add(tot_1, d_1)
					pass
				for o_4 in J.iter(L_GameRuns.liveFoes()):
					L_GameGateRules.addDot(o_4, "blight", J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pSiph()) * 0.1))]), 1.0)
					pass
				J.fcall(L_GameRuns.log_, [(((((("Bloom of Ruin: " + J.s((float(hit0.size()) if hit0 is Array else J.length_(hit0)))) + " foe") + ("" if J.eq((float(hit0.size()) if hit0 is Array else J.length_(hit0)), 1.0) else "s")) + " burst for ") + J.s(tot_1)) + " in all, and the rot spreads."), "ok"])
				pass
	L_GameRuns.checkDeaths()
	if not J.t(J.length_(L_GameRuns.liveFoes())):
		L_GameRuns.roomWon()
		pass
	return true

static func hasRune(skid = null, c = null):
	var _t1 = ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.eq(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), skid), ((J.s(skid) + "_") + J.s(c))) if J.t(((not not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sweep")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.gt(L_GameData.sk(skid), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func runeOwned(id = null):
	var _t1 = (J.call_static("Array", "isArray", [(L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))]) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	return (J.mc_includes((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")), id) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func slotRune(skid = null, id = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(L_GameSkillsMarket.SKILL, skid))) or (not J.eq(J.g(J.gi(L_GameSkillsMarket.SKILL, skid), "type"), "active"))):
		return false
		pass
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes", (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes")) else {}))
	if ((id == null) or J.eq(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), skid), id)):
		J.del(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), skid)
		return true
		pass
	if ((not J.t(J.gi(RUNES, id)) or (not J.eq(J.g(J.gi(RUNES, id), "sk"), skid))) or not J.t(runeOwned(id))):
		return false
		pass
	J.si(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), skid, id)
	return true

static func gainRune(id = null, r = null, why = null):
	if not J.t(J.gi(RUNES, id)):
		return null
		pass
	if L_GameData.S is Dictionary: L_GameData.S["runes"] = ((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")) if J.call_static("Array", "isArray", [(L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))]) else [])
	else: J.sk(L_GameData.S, "runes", ((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")) if J.call_static("Array", "isArray", [(L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))]) else []))
	if (J.mc_includes((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")), id) and J.t(L_GameMarks.mkRuneRP())):
		L_GameResearch.rsGain(L_GameMarks.MK_RUNE_RP, "a rune")
		L_GamePlayer.tally("mkRuneRP")
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("A rune you already hold (" + J.s(J.g(J.gi(RUNES, id), "name"))) + ") goes to the Library: +") + J.s(L_GameMarks.MK_RUNE_RP)) + " research points."), "c": ""})
			pass
		return null
		pass
	if J.mc_includes((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")), id):
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), L_GameData.RUNE_DUST)
		else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), L_GameData.RUNE_DUST))
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("A rune you already hold (" + J.s(J.g(J.gi(RUNES, id), "name"))) + ") crumbles into ") + J.s(L_GameData.RUNE_DUST)) + " bone dust."), "c": ""})
			pass
		return null
		pass
	J.mc_push((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes")), id)
	L_GamePlayer.tally("runes")
	var t = ((((("A skill rune: " + J.s(J.g(J.gi(RUNES, id), "name"))) + " for ") + J.s(J.g(J.gi(L_GameSkillsMarket.SKILL, J.g(J.gi(RUNES, id), "sk")), "name"))) + ((", " + J.s(why)) if (why is Array or why is Dictionary or (why and why == why)) else "")) + ".")
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": t, "c": "ok"})
		pass
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("log") if r is Dictionary else J.g(r, "log")))):
		J.fcall(L_GameRuns.log_, [t, "story"])
		pass

static func runeDrop(e = null, r = null):
	if ((J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))):
		var i = J.m_max_v([0.0, J.mc_indexOf(L_GameData.TW_BOSS, (e.get("base") if e is Dictionary else J.g(e, "base")))])
		var two = [J.gi(RUNE_IDS, J.mod((2.0 * J.n(i)), (float(RUNE_IDS.size()) if RUNE_IDS is Array else J.length_(RUNE_IDS)))), J.gi(RUNE_IDS, J.mod(((2.0 * J.n(i)) + 1.0), (float(RUNE_IDS.size()) if RUNE_IDS is Array else J.length_(RUNE_IDS))))]
		if not J.t(L_GamePlayer.T_(("rnw_" + J.s(i)))):
			L_GamePlayer.tally(("rnw_" + J.s(i)))
			var _f1 = func(id = null):
				return gainRune(id, r, ("left by " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
			J.mc_forEach(two, _f1)
			pass
		else:
			if J.lt(J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (r.get("room") if r is Dictionary else J.g(r, "room")), (e.get("tw") if e is Dictionary else J.g(e, "tw")), 409.0), 100.0), L_GameData.RUNE_WARDEN):
				gainRune(J.gi(two, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), (e.get("tw") if e is Dictionary else J.g(e, "tw")), 410.0), 2.0)), r, ("left by " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
				pass
		pass
	else:
		if J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))):
			var _f2 = func(s = null):
				return (J.eq((s.get("name") if s is Dictionary else J.g(s, "name")), (e.get("base") if e is Dictionary else J.g(e, "base"))) if J.t(J.eq((s.get("name") if s is Dictionary else J.g(s, "name")), (e.get("base") if e is Dictionary else J.g(e, "base")))) else J.eq((s.get("name") if s is Dictionary else J.g(s, "name")), (e.get("name") if e is Dictionary else J.g(e, "name"))))
			var i_1 = J.mc_findIndex(L_GameData.SECRET, _f2)
			gainRune(J.gi(RUNE_IDS, J.mod(((J.n((0.0 if J.lt(i_1, 0.0) else i_1)) * 5.0) + 3.0), (float(RUNE_IDS.size()) if RUNE_IDS is Array else J.length_(RUNE_IDS)))), r, ("left by " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
			pass
		else:
			if (J.t((e.get("guard") if e is Dictionary else J.g(e, "guard"))) and J.lt(J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (r.get("room") if r is Dictionary else J.g(r, "room")), ((r.get("rift") if r is Dictionary else J.g(r, "rift")) if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else 0.0), 411.0), 100.0), L_GameData.RUNE_GUARD)):
				gainRune(J.gi(RUNE_IDS, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), 412.0), (float(RUNE_IDS.size()) if RUNE_IDS is Array else J.length_(RUNE_IDS)))), r, ("left by " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
				pass

static func runeLeech(m = null, d = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((J.gt(d, 0.0) and (r is Array or r is Dictionary or (r and r == r))) and J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0)) and J.t(hasRune("frenzy", "a"))) and J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)):
		L_GameRuns.healAlly(m, J.m_round((J.n(d) * J.n(L_GameData.RUNE_LEECH))))
		pass

static func runesFix(g = null):
	if J.has_key(g, "runes"):
		var _f1 = func(id = null):
			return J.gi(RUNES, id)
		if g is Dictionary: g["runes"] = (J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((g.get("runes") if g is Dictionary else J.g(g, "runes")), _f1)]))]) if J.call_static("Array", "isArray", [(g.get("runes") if g is Dictionary else J.g(g, "runes"))]) else [])
		else: J.sk(g, "runes", (J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((g.get("runes") if g is Dictionary else J.g(g, "runes")), _f1)]))]) if J.call_static("Array", "isArray", [(g.get("runes") if g is Dictionary else J.g(g, "runes"))]) else []))
		pass
	var P_ = (g.get("player") if g is Dictionary else J.g(g, "player"))
	var R = ((P_.get("runes") if P_ is Dictionary else J.g(P_, "runes")) if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else P_)
	if (not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or not J.has_key(P_, "runes")):
		return null
		pass
	var o = {}
	if (((R is Array or R is Dictionary or (R and R == R)) and J.eq(J.typeof_(R), "object")) and not J.call_static("Array", "isArray", [R])):
		for k in J.keys(R):
			if ((J.t(J.gi(RUNES, J.gi(R, k))) and J.eq(J.g(J.gi(RUNES, J.gi(R, k)), "sk"), k)) and J.mc_includes(((g.get("runes") if g is Dictionary else J.g(g, "runes")) if J.t((g.get("runes") if g is Dictionary else J.g(g, "runes"))) else []), J.gi(R, k))):
				J.si(o, k, J.gi(R, k))
				pass
			pass
		pass
	if P_ is Dictionary: P_["runes"] = o
	else: J.sk(P_, "runes", o)

