# Translated from src/game-progression.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameProgression
extends RefCounted

static var CAP_LV1 = null
static var CAP_LV2 = null
static var CAP_MIN = null
static var PATHS = null
static var CAP_WARD = null
static var CAP_THORNS = null
static var CAP_FEED = null
static var CAP_COV = null
static var CAP_RIME = null
static var CAP_WINTER = null
static var CAP_FESTER = null
static var CAP_BLOOM = null
static var CAPS = null
static var PACT_MAX = null
static var PACT_REGEN = null
static var PACT_RAISE = null
static var PACT_HP = null
static var PACT_ATK = null
static var PACT_BITTER = null
static var PACT_CLAW_BLEED = null
static var PACT_CLAW_T = null
static var PACT_DRY = null
static var PACT_MEND = null
static var PACTS = null

static func _top():
	CAP_LV1 = 30.0
	CAP_LV2 = 50.0
	CAP_MIN = 10.0
	PATHS = J.data("game_progression", "PATHS")
	CAP_WARD = 0.08
	CAP_THORNS = 0.2
	CAP_FEED = 0.5
	CAP_COV = 0.03
	CAP_RIME = 1.15
	CAP_WINTER = 0.4
	CAP_FESTER = 0.3
	CAP_BLOOM = 0.12
	var _f1 = func():
		return (("Each room or floor begins with a Ward of " + J.s(capPct(CAP_WARD))) + " of max HP, on you and on each minion.")
	var _f2 = func():
		return (("That Ward is doubled, and you have Thorns: foes that hit you take " + J.s(capPct(CAP_THORNS))) + " of the damage back.")
	var _f3 = func():
		return (("Healing beyond your max HP is not lost: " + J.s(capPct(CAP_FEED))) + " of it heals your most wounded minion.")
	var _f4 = func():
		return (("Every foe that falls heals you and each minion for " + J.s(capPct(CAP_COV))) + " of max HP.")
	var _f5 = func():
		return (("Frozen foes take " + J.s(capPct((J.n(CAP_RIME) - 1.0)))) + " more damage from every source.")
	var _f6 = func():
		return (("A foe that loses its turn to the frost takes " + J.s(capPct(CAP_WINTER))) + " of your Siphon, ignoring armor, and is Chilled for 2 turns. It never finishes a foe.")
	var _f7 = func():
		return (("Poison, blight and other wounds ticking on your foes heal you for " + J.s(capPct(CAP_FESTER))) + " of the damage they deal.")
	var _f8 = func():
		return (("A foe that falls spills its rot: every other foe is poisoned for " + J.s(capPct(CAP_BLOOM))) + " of your Siphon a turn for 3 turns.")
	CAPS = {"bone1": {"path": "bone", "name": "Ossuary Ward", "desc": _f1}, "bone2": {"path": "bone", "name": "Barbed Ossuary", "desc": _f2}, "blood1": {"path": "blood", "name": "Blood Tithe", "desc": _f3}, "blood2": {"path": "blood", "name": "Sanguine Covenant", "desc": _f4}, "frost1": {"path": "frost", "name": "Rime", "desc": _f5}, "frost2": {"path": "frost", "name": "Deep Winter", "desc": _f6}, "rot1": {"path": "rot", "name": "Festering", "desc": _f7}, "rot2": {"path": "rot", "name": "Plague Bloom", "desc": _f8}}
	PACT_MAX = 3.0
	PACT_REGEN = 0.03
	PACT_RAISE = 10.0
	PACT_HP = 0.2
	PACT_ATK = 0.15
	PACT_BITTER = 0.25
	PACT_CLAW_BLEED = 0.5
	PACT_CLAW_T = 3.0
	PACT_DRY = 0.5
	PACT_MEND = 0.05
	var _f9 = func():
		return (("Foes have " + J.s(capPct(PACT_HP))) + " more HP. Bulwark-stance foes brace from the first turn.")
	var _f10 = func():
		return (((((("Foes deal " + J.s(capPct(PACT_ATK))) + " more damage. A striker's crit opens a deeper wound: ") + J.s(capPct(PACT_CLAW_BLEED))) + " of its attack for ") + J.s(PACT_CLAW_T)) + " turns.")
	var _f11 = func():
		return (("Foes regain " + J.s(capPct(PACT_REGEN))) + " of their max HP at the end of every turn. A foe mender's heal also clears its target's wounds and conditions.")
	var _f12 = func():
		return (("Your raise chance is " + J.s(PACT_RAISE)) + " points lower. A boss's body needs a Soul to raise.")
	var _f13 = func():
		return "You cannot drink potions. Draughts still work, at half effect."
	var _f14 = func():
		return (((("Healing you receive is " + J.s(capPct(PACT_BITTER))) + " lower. Dark Mending also heals every foe ") + J.s(capPct(PACT_MEND))) + ".")
	var _f15 = func():
		return "Each day has one watch fewer. Expeditions take one night more."
	PACTS = {"hides": {"name": "Pact of Thick Hides", "rw": 20.0, "desc": _f9}, "claws": {"name": "Pact of Sharp Claws", "rw": 20.0, "desc": _f10}, "regen": {"name": "Pact of Knitting Flesh", "rw": 15.0, "desc": _f11}, "deaf": {"name": "Pact of Deaf Graves", "rw": 15.0, "desc": _f12}, "dry": {"name": "Pact of the Dry Throat", "rw": 10.0, "desc": _f13}, "bitter": {"name": "Pact of Bitter Blood", "rw": 10.0, "desc": _f14}, "night": {"name": "Pact of Short Nights", "rw": 25.0, "desc": _f15}}
	var _f16 = func():
		return pactDone(1.0)
	var _f17 = func():
		return pactDone(3.0)
	var _f18 = func(_p0 = null):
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
	J.mc_forEach([["pk1", "Pact-Bound", "Finish a New Game+ cycle (clear the Throne of Ash) under at least one pact.", _f16, {"goldp": 4.0}, 3.0], ["pk3", "Oathbreaker", "Finish a New Game+ cycle under three pacts.", _f17, {"xpp": 4.0, "goldp": 4.0}, 5.0]], _f18)

static func capPct(v = null):
	return (J.s(J.m_round((J.n(v) * 100.0))) + "%")

static func pathOf(id = null):
	var _f1 = func(p = null):
		return J.mc_includes(J.g(J.gi(PATHS, p), "skills"), id)
	var _t2 = J.mc_find(J.call_static("Object", "keys", [PATHS]), _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func pathPts(p = null):
	var _f1 = func(n = null, id = null):
		return J.add(n, L_GameData.sk(id))
	return J.mc_reduce(J.g(J.gi(PATHS, p), "skills"), _f1, 0.0)

static func capTied():
	var k = J.call_static("Object", "keys", [PATHS])
	var best = J.m_max_v(J.concat_all([J.to_array(J.mc_map(k, J.fv(pathPts)))]))
	var _f1 = func(p = null):
		return J.eq(pathPts(p), best)
	return ([] if J.lt(best, CAP_MIN) else J.mc_filter(k, _f1))

static func capPath():
	var P_ = ((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if ((not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or not J.t((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")))) or J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), CAP_LV1)):
		return null
	var t = capTied()
	return ((P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath")) if J.mc_includes(t, (P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath"))) else ((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)) if J.t((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))) else null))

static func capsOn():
	var p = capPath()
	return (J.mc_concat([(J.s(p) + "1")], ([(J.s(p) + "2")] if J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), CAP_LV2) else [])) if (p is Array or p is Dictionary or (p and p == p)) else [])

static func capOn(id = null):
	return J.mc_includes(capsOn(), id)

static func choosePath(p = null):
	if (not J.t(J.gi(PATHS, p)) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "capPath", p)
	return true

static func capOverheal(over = null):
	if not J.t(capOn("blood1")):
		return null
	var _f1 = func(x = null):
		return (J.lt((x.get("hp") if x is Dictionary else J.g(x, "hp")), (x.get("maxHp") if x is Dictionary else J.g(x, "maxHp"))) if J.t(J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0)) else J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0))
	var _f2 = func(a = null, b = null):
		return (J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
	var m = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f2), 0.0)
	if (m is Array or m is Dictionary or (m and m == m)):
		L_GameRuns.healAlly(m, J.m_round((J.n(over) * J.n(CAP_FEED))))
		pass

static func capKill(e = null):
	if J.t(capOn("blood2")):
		for a in J.iter(L_GameRuns.allies()):
			if J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0):
				L_GameRuns.healAlly(a, J.m_round((J.n((L_GamePlayer.pMax() if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) * J.n(CAP_COV))))
				pass
			pass
		pass
	if J.t(capOn("rot2")):
		for o in J.iter(L_GameRuns.liveFoes()):
			if (not J.eq(o, e)):
				L_GameGateRules.addDot(o, "poison", (J.n(L_GamePlayer.pSiph()) * J.n(CAP_BLOOM)), 3.0)
				pass
			pass
		pass

static func capFester(d = null):
	if (J.gt(d, 0.0) and J.t(capOn("rot1"))):
		L_GameRuns.healAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), J.m_round((J.n(d) * J.n(CAP_FESTER))))
		pass

static func progRoom():
	if J.t(capOn("bone1")):
		L_GameMakes.ward(CAP_WARD * (2.0 if J.t(capOn("bone2")) else 1.0), 1.0)
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		if P_ is Dictionary: P_["shield"] = J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * J.n(CAP_WARD)) * (2.0 if J.t(capOn("bone2")) else 1.0)))])
		else: J.sk(P_, "shield", J.m_max_v([((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round(((J.n(L_GamePlayer.pMax()) * J.n(CAP_WARD)) * (2.0 if J.t(capOn("bone2")) else 1.0)))]))
		pass

static func progFoes(list = null):
	for e in J.iter(list):
		if J.t(pactOn("hides")):
			var _t1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(J.add(1.0, PACT_HP))))
			if e is Dictionary: e["hp"] = _t1
			else: J.sk(e, "hp", _t1)
			if e is Dictionary: e["maxHp"] = _t1
			else: J.sk(e, "maxHp", _t1)
			pass
		if J.t(pactOn("claws")):
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(J.add(1.0, PACT_ATK))))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(J.add(1.0, PACT_ATK))))]))
			pass
		pass

static func progTick():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies")))):
		return null
	if J.t(capOn("frost2")):
		for e in J.iter(L_GameRuns.liveFoes()):
			if ((((e.get("froze") if e is Dictionary else J.g(e, "froze")) != null) and J.eq((e.get("froze") if e is Dictionary else J.g(e, "froze")), (J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))) - 1.0))) and (not J.eq((e.get("capW") if e is Dictionary else J.g(e, "capW")), (e.get("froze") if e is Dictionary else J.g(e, "froze"))))):
				if e is Dictionary: e["capW"] = (e.get("froze") if e is Dictionary else J.g(e, "froze"))
				else: J.sk(e, "capW", (e.get("froze") if e is Dictionary else J.g(e, "froze")))
				var d = J.m_min_v([(J.n((e.get("hp") if e is Dictionary else J.g(e, "hp"))) - 1.0), J.fcall(L_GameRuns.hit, [((J.n(L_GamePlayer.pSiph()) * J.n(CAP_WINTER)) * J.n(L_GameData.pierceMul(1.0)))])])
				if J.gt(d, 0.0):
					L_GameRuns.hurtFoe(e, d, "frost")
					if not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0):
						if e is Dictionary: e["hp"] = 1.0
						else: J.sk(e, "hp", 1.0)
						pass
					pass
				L_GameGateRules.addSt(e, "chilled", 2.0)
				pass
			pass
		pass
	if J.t(pactOn("regen")):
		for e_1 in J.iter(L_GameRuns.liveFoes()):
			if J.lt((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp")), (e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))):
				var h = J.m_min_v([(J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) - J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp")))), J.m_round(((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * J.n(PACT_REGEN)) * J.n(L_GameGateRules.blightK(e_1))))])
				if J.gt(h, 0.0):
					var _o1 = e_1
					var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), h)
					if _o1 is Dictionary: _o1["hp"] = _t2
					else: J.sk(_o1, "hp", _t2)
					L_GameRuns.mark(e_1, 0.0, h)
					pass
				pass
			pass
		pass

static func pactList():
	var _f1 = func(k = null):
		return J.gi(PACTS, k)
	return J.mc_filter(((L_GameData.S.get("pacts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pacts")) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.call_static("Array", "isArray", [(L_GameData.S.get("pacts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pacts"))])) else []), _f1)

static func pactOn(k = null):
	return J.mc_includes(pactList(), k)

static func pactRw(l = null):
	var _f1 = func(n = null, k = null):
		return J.add(n, J.g(J.gi(PACTS, k), "rw"))
	return J.mc_reduce((l if (l is Array or l is Dictionary or (l and l == l)) else pactList()), _f1, 0.0)

static func pactReward():
	return (1.0 + J.div(J.n(pactRw()), 100.0))

static func pactDrop():
	return (1.0 + J.div(J.n(pactRw()), 200.0))

static func pactRaise():
	return (PACT_RAISE if J.t(pactOn("deaf")) else 0.0)

static func pactWatch():
	return (1.0 if J.t(pactOn("night")) else 0.0)

static func cleanPacts(a = null):
	var _f1 = func(k = null):
		return J.gi(PACTS, k)
	return (J.mc_slice(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(a, _f1)]))]), 0.0, PACT_MAX) if J.call_static("Array", "isArray", [a]) else [])

static func pactDone(n = null):
	return (not not ((((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.gt((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0)) and J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))) and J.ge(J.length_(pactList()), n)))

