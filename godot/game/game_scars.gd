# Translated from src/game-scars.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameScars
extends RefCounted

static var SCAR_ON = null
static var SCAR_CH = null
static var SCAR_MAX = null
static var SCAR_DEEP = null
static var SCAR_TRO = null
static var SCAR_HEAL_G = null
static var DEATH_N = null
static var SCAR_M_DEEP = null
static var SCAR_M_RIT = null
static var SCAR_M_NAME = null
static var SCAR_NAME_HP = null
static var SCARS = null
static var SCAR_IDS = null
static var SCAR_KEYN = null
static var SCAR_PLACE = null
static var SCAR_XB = null

static func _top():
	SCAR_ON = true
	SCAR_CH = 0.3
	SCAR_MAX = 5.0
	SCAR_DEEP = 1.5
	SCAR_TRO = 10.0
	SCAR_HEAL_G = 100.0
	DEATH_N = 200.0
	SCAR_M_DEEP = 10.0
	SCAR_M_RIT = 25.0
	SCAR_M_NAME = 50.0
	SCAR_NAME_HP = 2.0
	SCARS = J.data("game_scars", "SCARS")
	SCAR_IDS = J.call_static("Object", "keys", [SCARS])
	SCAR_KEYN = J.data("game_scars", "SCAR_KEYN")
	SCAR_PLACE = J.data("game_scars", "SCAR_PLACE")
	SCAR_XB = J.new_obj("Set", [["hpp", "manap", "dmgp", "drp", "healp", "xpp", "goldp"]])
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("scars"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("scar5"), 1.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("scarRit"), 1.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("deaths"), SCAR_M_NAME)
	var _f5 = func():
		return J.ge(L_GamePlayer.T_("cleanThrone"), 1.0)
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
	J.mc_forEach([["sc_scarred", "Scarred", "Carry your first scar.", _f1, {"hpp": 1.0}, 1.0], ["sc_five", "Five Scars", "Carry five scars at once.", _f2, {"drp": 1.0}, 3.0], ["sc_mark", "Mark of Survival", "Ritualize a boss's scar with its heart.", _f3, {"hpp": 2.0}, 4.0], ["sc_hard", "Hard to Kill", "Fall fifty times and keep going.", _f4, {"hpp": 2.0}, 3.0], ["sc_clean", "Clean Skin", "Enter the Throne of Ash with no scars.", _f5, {"dmgp": 2.0}, 3.0]], _f6)

static func scarsL():
	return (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars") if ((((SCAR_ON is Array or SCAR_ON is Dictionary or (SCAR_ON and SCAR_ON == SCAR_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.call_static("Array", "isArray", [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")])) else [])

static func scarHere(p = null):
	if not (p is Array or p is Dictionary or (p and p == p)):
		return true
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if not (r is Array or r is Dictionary or (r and r == r)):
		return false
	if (p is String and p == "siege"):
		return (not not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))))
	if (p is String and p == "tw"):
		return (not not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))))
	if (p is String and p == "rift"):
		return (not not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))))
	var _t1 = ((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if J.t(J.eq((p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0)), "g")) else J.eq((p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0)), "g"))
	var _t2 = ((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if J.t(((not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return (J.eq(J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), J.n(J.mc_slice(p, 1.0))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func scarSide(s = null, side = null):   # R54: plain GDScript; [key, value scaled by depth and weather, place]
	var D_ = J.gi(SCARS, J.g(s, "k"))
	if not J.t(D_) or (_same_s(side, "bane") and (J.t(J.g(s, "rit")) or J.t(J.g(s, "av")))): return []
	var m: float = J.n(SCAR_DEEP if J.t(J.g(s, "deep")) else 1.0) * J.n(L_GameWx.wxK("scars", "k", 1.0))
	var out := []
	var rows = J.gi(D_, side)
	var colossus = null   # asked once, and only if a bane's drp needs it
	for e in J.iter(rows):
		var k = e[0] if e is Array and e.size() > 0 else J.gi(e, 0.0)
		var v = e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0)
		var p = e[2] if e is Array and e.size() > 2 else J.gi(e, 2.0)
		var x = J.n(v) * m
		if _same_s(side, "bane") and _same_s(k, "drp"):
			if colossus == null: colossus = J.t(L_GamePhyl.formIs("colossus"))
			if colossus: x = absf(x)
		out.append([k, J.m_round(x) if (_same_s(k, "slot") or _same_s(k, "dotT") or _same_s(k, "sk1")) else x, p])
	return out

static func _same_s(a, b: String) -> bool:
	return a is String and a == b

static func scarV(k = null):   # R85: remembered while the answer is built
	if L_Native.render_memo:
		var mk := "scarV|" + str(k)
		if L_Native.rm.has(mk):
			return L_Native.rm[mk]
		var mv = _scarV(k)
		L_Native.rm[mk] = mv
		return mv
	return _scarV(k)

static func _scarV(k = null):   # the same sum as adding up scarSide(s, side) rows for k, without building the rows
	if not J.t(SCAR_ON): return 0.0
	var S_ = L_GameData.S
	if not J.t(S_): return 0.0
	var P_ = S_.get("player") if S_ is Dictionary else J.g(S_, "player")
	if not J.t(P_): return 0.0
	var v = 0.0
	var sc = J.g(P_, "scars")
	if sc is Array:
		var wm = null   # the weather's scar factor: one day, one answer
		for s in sc:
			var D_ = J.gi(SCARS, J.g(s, "k"))
			if not J.t(D_): continue
			for side in _SIDES:
				var bane: bool = side == "bane"
				if bane and (J.t(J.g(s, "rit")) or J.t(J.g(s, "av"))): continue
				var m := -1.0
				var colossus = null
				for e in J.iter(J.gi(D_, side)):
					var kk = e[0] if e is Array and e.size() > 0 else J.gi(e, 0.0)
					if not J.eq(kk, k): continue
					if m < 0.0:
						if wm == null: wm = J.n(L_GameWx.wxK("scars", "k", 1.0))
						m = J.n(SCAR_DEEP if J.t(J.g(s, "deep")) else 1.0) * wm
					var x = J.n(e[1] if e is Array and e.size() > 1 else J.gi(e, 1.0)) * m
					if bane and _same_s(kk, "drp"):
						if colossus == null: colossus = J.t(L_GamePhyl.formIs("colossus"))
						if colossus: x = absf(x)
					if _same_s(kk, "slot") or _same_s(kk, "dotT") or _same_s(kk, "sk1"): x = J.m_round(x)
					if J.t(scarHere(e[2] if e is Array and e.size() > 2 else J.gi(e, 2.0))): v = J.add(v, x)
	if ((k is String and k == "hpp") and J.ge(L_GamePlayer.T_("deaths"), SCAR_M_NAME)):
		v = J.add(v, SCAR_NAME_HP)
	return v

const _SIDES := ["bane", "boon"]

static func scarB(k = null):
	return (scarV(k) if J.mc_has(SCAR_XB, k) else 0.0)

static func scarRes(ty = null):
	return J.div(J.n(scarV(("r_" + J.s(ty)))), 100.0)

static func scarDmg(ty = null):
	return (1.0 + J.div(J.n(scarV(("d_" + J.s(ty)))), 100.0))

static func scarCrit():
	return J.div(J.n(scarV("crit")), 100.0)

static func scarSkK():
	return (1.0 + J.div(J.n(scarV("skd")), 100.0))

static func scarSk1():
	return (scarV("sk1") if (((((SCAR_ON is Array or SCAR_ON is Dictionary or (SCAR_ON and SCAR_ON == SCAR_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS"))) else 0.0)

static func scarSiph():
	return (1.0 + J.div(J.n(scarV("siph")), 100.0))

static func scarThorn():
	return J.div(J.n(scarV("thorn")), 100.0)

static func scarSlot():
	return scarV("slot")

static func scarDotT(u = null, k = null):
	return (scarV("dotT") if (((u is Array or u is Dictionary or (u and u == u)) and J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")) and ((k is String and k == "poison") or (k is String and k == "blight"))) else 0.0)

static func scarPay():
	return (1.0 + J.div(J.n(scarV("pay")), 100.0))

static func scarSrc(r = null):
	var fb = (((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled"))) if J.t(((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled")))) else {})
	var _f1 = func(x = null):
		return J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), (fb.get("n") if fb is Dictionary else J.g(fb, "n")))
	var e = (J.mc_find(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1) if J.t((fb.get("n") if fb is Dictionary else J.g(fb, "n"))) else null)
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		return "branded"
	if ((e is Array or e is Dictionary or (e and e == e)) and (J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))))):
		var _f2 = func(i = null):
			return (J.eq(J.g(J.gi(SCARS, i), "boss"), ((e.get("base") if e is Dictionary else J.g(e, "base")) if J.t((e.get("base") if e is Dictionary else J.g(e, "base"))) else (e.get("name") if e is Dictionary else J.g(e, "name")))) if J.t(J.g(J.gi(SCARS, i), "boss")) else J.g(J.gi(SCARS, i), "boss"))
		var k = J.mc_find(SCAR_IDS, _f2)
		if (k is Array or k is Dictionary or (k and k == k)):
			return k
		pass
	if ((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("nem") if e is Dictionary else J.g(e, "nem")))):
		return "hunted"
	if ((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))):
		return "bested"
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		return "hellmarked"
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		return "riftworn"
	var ty = ((J.gi(L_GameData.DOT_TYPE, (fb.get("dot") if fb is Dictionary else J.g(fb, "dot"))) if J.t(J.gi(L_GameData.DOT_TYPE, (fb.get("dot") if fb is Dictionary else J.g(fb, "dot")))) else "phys") if J.eq((fb.get("k") if fb is Dictionary else J.g(fb, "k")), "dot") else ((fb.get("ty") if fb is Dictionary else J.g(fb, "ty")) if J.t((fb.get("ty") if fb is Dictionary else J.g(fb, "ty"))) else "phys"))
	return ("rotted" if (ty is String and ty == "rot") else ("frostbitten" if (ty is String and ty == "frost") else ("burned" if (ty is String and ty == "fire") else ("hollowed" if (ty is String and ty == "shad") else ("broken" if J.eq((fb.get("k") if fb is Dictionary else J.g(fb, "k")), "crit") else "battered")))))

static func scarFall(r = null):
	if ((not (SCAR_ON is Array or SCAR_ON is Dictionary or (SCAR_ON and SCAR_ON == SCAR_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		return null
	var k = scarSrc(r)
	var D_ = J.gi(SCARS, k)
	var fb = (((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled"))) if J.t(((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled")))) else {})
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if not J.call_static("Array", "isArray", [(P_.get("scars") if P_ is Dictionary else J.g(P_, "scars"))]):
		J.del(P_, "scars")
		pass
	var first = ((not J.t(L_GamePlayer.T_(("scb_" + J.s(k))))) if J.t((not not J.t((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss"))))) else (not not J.t((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")))))
	var n = L_GamePlayer.T_("deaths")
	var got = (first if (first is Array or first is Dictionary or (first and first == first)) else (J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), n, J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), 23714.0), 1000.0) < (J.n(SCAR_CH) * 1000.0)))
	var left = ""
	if (got is Array or got is Dictionary or (got and got == got)):
		if J.t((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss"))):
			L_GamePlayer.tally(("scb_" + J.s(k)))
			pass
		var L_ = ((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")) if J.t((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars"))) else [])
		var _f1 = func(s = null):
			return J.eq((s.get("k") if s is Dictionary else J.g(s, "k")), k)
		if J.mc_some(L_, _f1):
			left = "reopened"
			pass
		else:
			if J.ge((float(L_.size()) if L_ is Array else J.length_(L_)), SCAR_MAX):
				if P_ is Dictionary: P_["scarP"] = {"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
				else: J.sk(P_, "scarP", {"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
				left = k
				pass
			else:
				if P_ is Dictionary: P_["scars"] = L_
				else: J.sk(P_, "scars", L_)
				var _t2 = L_GameMarks.mkScarNem(r, k)
				J.mc_push((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")), J.call_static("Object", "assign", [{"k": k, "deep": 0.0, "rit": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else {})]))
				left = k
				L_GamePlayer.tally("scars")
				if J.ge(J.length_((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars"))), SCAR_MAX):
					L_GamePlayer.tally("scar5")
					pass
				pass
		pass
	var e = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "g": ((-2.0) if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else ((-1.0) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0))), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "by": ((fb.get("n") if fb is Dictionary else J.g(fb, "n")) if J.t((fb.get("n") if fb is Dictionary else J.g(fb, "n"))) else ((J.g(J.gi(L_GameGateRules.DOTS, (fb.get("dot") if fb is Dictionary else J.g(fb, "dot"))), "name") if J.t(J.gi(L_GameGateRules.DOTS, (fb.get("dot") if fb is Dictionary else J.g(fb, "dot")))) else "A wound") if J.eq((fb.get("k") if fb is Dictionary else J.g(fb, "k")), "dot") else "Unknown")), "b": ("dot" if J.eq((fb.get("k") if fb is Dictionary else J.g(fb, "k")), "dot") else (((fb.get("mv") if fb is Dictionary else J.g(fb, "mv")) if J.t((fb.get("mv") if fb is Dictionary else J.g(fb, "mv"))) else (fb.get("k") if fb is Dictionary else J.g(fb, "k"))) if J.t(((fb.get("mv") if fb is Dictionary else J.g(fb, "mv")) if J.t((fb.get("mv") if fb is Dictionary else J.g(fb, "mv"))) else (fb.get("k") if fb is Dictionary else J.g(fb, "k")))) else "hit"))}
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		if e is Dictionary: e["tw"] = (r.get("tw") if r is Dictionary else J.g(r, "tw"))
		else: J.sk(e, "tw", (r.get("tw") if r is Dictionary else J.g(r, "tw")))
		pass
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		if e is Dictionary: e["rift"] = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
		else: J.sk(e, "rift", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
		pass
	if (left is Array or left is Dictionary or (left and left == left)):
		if e is Dictionary: e["sc"] = left
		else: J.sk(e, "sc", left)
		pass
	if L_GameData.S is Dictionary: L_GameData.S["deaths"] = ((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")) if J.call_static("Array", "isArray", [(L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))]) else [])
	else: J.sk(L_GameData.S, "deaths", ((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")) if J.call_static("Array", "isArray", [(L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))]) else []))
	J.mc_push((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), e)
	if J.gt(J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))), DEATH_N):
		if L_GameData.S is Dictionary: L_GameData.S["deathsOld"] = ((J.bor((L_GameData.S.get("deathsOld") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deathsOld")), 0.0) + J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")))) - J.n(DEATH_N))
		else: J.sk(L_GameData.S, "deathsOld", ((J.bor((L_GameData.S.get("deathsOld") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deathsOld")), 0.0) + J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")))) - J.n(DEATH_N)))
		J.mc_splice((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths")), 0.0, (J.length_((L_GameData.S.get("deaths") if L_GameData.S is Dictionary else J.g(L_GameData.S, "deaths"))) - J.n(DEATH_N)))
		pass
	if (left is Array or left is Dictionary or (left and left == left)):
		if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
		else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()]))
		if P_ is Dictionary: P_["mana"] = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()])
		else: J.sk(P_, "mana", J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()]))
		pass
	if ((left is Array or left is Dictionary or (left and left == left)) and (not (left is String and left == "reopened"))):
		if r is Dictionary: r["scar"] = left
		else: J.sk(r, "scar", left)
		if (not J.t((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP"))) or (not J.eq(J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "k"), left))):
			L_GamePlayer.notify((((((("The fall leaves a scar: " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " (") + J.s(scarLine({"k": left}, "bane"))) + "; ") + J.s(scarLine({"k": left}, "boon"))) + ")."), "bad")
			pass
		else:
			L_GamePlayer.notify((("The fall leaves a sixth scar, " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + ". Choose one to replace or let it fade (Status)."), "bad")
			pass
		pass
	return e

static func scarLine(s = null, side = null):
	var L_ = scarSide(J.call_static("Object", "assign", [{"deep": 0.0, "rit": 0.0}, s]), side)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ("no bane" if (side is String and side == "bane") else "")
	var _f1 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var v = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var p = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var _pct_ = (not J.mc_includes(["slot", "dotT", "sk1"], k))
		var sg_ = ("+" if J.gt(v, 0.0) else "")
		return (((J.s(J.add(sg_, v)) + " army slot") + ("s" if (J.m_abs(v) > 1.0) else "")) if (k is String and k == "slot") else ((J.s(J.add(sg_, v)) + " turn on rot wounds you suffer") if (k is String and k == "dotT") else ((J.s(J.add(sg_, v)) + " mana on your first skill each room") if (k is String and k == "sk1") else (((J.s(J.add(sg_, J.div(J.m_round((J.n(v) * 10.0)), 10.0))) + "% ") + J.s(J.gi(SCAR_KEYN, k))) + ((" " + J.s(J.gi(SCAR_PLACE, p))) if (p is Array or p is Dictionary or (p and p == p)) else "")))))
	return J.mc_join(J.mc_map(L_, _f1), ", ")

static func scarReplace(i = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var p = ((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")) if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else P_)
	if ((not (SCAR_ON is Array or SCAR_ON is Dictionary or (SCAR_ON and SCAR_ON == SCAR_ON)) or not (p is Array or p is Dictionary or (p and p == p))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
	i = J.bor(i, 0.0)
	if not J.t(J.gi((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")), i)):
		return false
	J.si((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")), i, {"k": (p.get("k") if p is Dictionary else J.g(p, "k")), "deep": 0.0, "rit": 0.0, "day": (p.get("day") if p is Dictionary else J.g(p, "day"))})
	J.del(P_, "scarP")
	L_GamePlayer.tally("scars")
	if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
	else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()]))
	if P_ is Dictionary: P_["mana"] = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()])
	else: J.sk(P_, "mana", J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()]))
	return true

static func scarFade():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if ((not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or not J.t((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
	J.del(P_, "scarP")
	return true

static func scarHealG():
	return J.m_round((((J.n(SCAR_HEAL_G) * J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))) * (0.5 if J.ge(L_GamePantheon.faithRank("hon"), 3.0) else 1.0)) * J.n(L_GameWx.wxK("scars", "heal", 1.0))))

static func scarHealWhy(i = null):
	var s = J.gi(scarsL(), J.bor(i, 0.0))
	if not (s is Array or s is Dictionary or (s and s == s)):
		return "No such scar."
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
	if (not J.ge(L_GamePhasesTown.bl("temple"), 1.0) and not J.ge(L_GamePantheon.faithRank("hon"), 3.0)):
		return "The Temple (or Morrow at rank 3) heals scars."
	if J.lt(J.g(L_GameData.S, "gold"), scarHealG()):
		return (("Needs " + J.s(scarHealG())) + " gold.")
	return ""

static func scarHeal(i = null):
	if J.t(scarHealWhy(i)):
		return false
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(scarHealG()))
	J.sk_acc(_o1, "gold", _t2)
	J.mc_splice(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), J.bor(i, 0.0), 1.0)
	if not J.t(J.length_(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"))):
		J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")
		pass
	L_GamePlayer.tally("scarHeals")
	return true

static func scarTro(s = null):
	var D_ = J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k")))
	var g = (D_.get("g") if D_ is Dictionary else J.g(D_, "g"))
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		var _t3 = (J.gi(L_GameSkillsMarket.TROPHY, k) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t4 = (J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return ((J.mc_startsWith(k, "t:") if (g is String and g == "t") else (J.eq(L_GameSkillsMarket.trophyGate(k), g) if (g != null) else true)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _f5 = func(a = null, b = null):
		return (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "value")))
	return J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})]), _f1), _f5)

static func scarTroN(s = null):
	var _f1 = func(a = null, k = null):
		return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
	return J.mc_reduce(scarTro(s), _f1, 0.0)

static func scarFreeDeep():
	return J.eq(L_GamePantheon.faithOf(), "choir")

static func scarDeepWhy(i = null):
	var s = J.gi(scarsL(), J.bor(i, 0.0))
	if not (s is Array or s is Dictionary or (s and s == s)):
		return "No such scar."
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
	if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))):
		return "Already deepened."
	if J.lt(L_GamePlayer.T_("deaths"), SCAR_M_DEEP):
		return (("Opens at " + J.s(SCAR_M_DEEP)) + " deaths.")
	if not J.ge(L_GamePhasesTown.bl("apoth"), 1.0):
		return "Needs the Apothecary."
	if (not J.t(scarFreeDeep()) and J.lt(scarTroN(s), SCAR_TRO)):
		return (((("Needs " + J.s(SCAR_TRO)) + " trophies from ") + J.s(("the Hell Tower" if J.eq(J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "g"), "t") else (J.g(J.gi(L_GameData.DUNGEONS, J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "g")), "name") if (J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "g") != null) else "anywhere")))) + ".")
	return ""

static func scarDeep(i = null):
	if J.t(scarDeepWhy(i)):
		return false
	var s = J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), J.bor(i, 0.0))
	if not J.t(scarFreeDeep()):
		var need_ = SCAR_TRO
		for k in J.iter(scarTro(s)):
			var t = J.m_min_v([J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), need_])
			var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k2 = k
			var _t3 = (J.n(J.gi(_o1, _k2)) - J.n(t))
			J.si(_o1, _k2, _t3)
			need_ = (J.n(need_) - J.n(t))
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
				pass
			if not (need_ is Array or need_ is Dictionary or (need_ and need_ == need_)):
				break
				pass
			pass
		pass
	if s is Dictionary: s["deep"] = 1.0
	else: J.sk(s, "deep", 1.0)
	L_GamePlayer.tally("scarDeeps")
	return true

static func scarHeartK(s = null):
	return (("b:" + J.s(J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "boss"))) if (J.t(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k")))) and J.t(J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "boss"))) else null)

static func scarHeartN(s = null):
	var k = scarHeartK(s)
	return (J.m_max_v([0.0, (J.bor(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) - J.n(L_GamePhasesTown.heartsKept(k)))]) if ((k is Array or k is Dictionary or (k and k == k)) and J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")))) else 0.0)

static func scarRitWhy(i = null):
	var s = J.gi(scarsL(), J.bor(i, 0.0))
	if not (s is Array or s is Dictionary or (s and s == s)):
		return "No such scar."
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
	if not J.t(J.g(J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "boss")):
		return "Only a boss's scar."
	if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))):
		return "Already a Mark of Survival."
	if not J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))):
		return "Deepen it first."
	if J.lt(L_GamePlayer.T_("deaths"), SCAR_M_RIT):
		return (("Opens at " + J.s(SCAR_M_RIT)) + " deaths.")
	if not J.t(scarHeartN(s)):
		return (("Needs a spare " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, scarHeartK(s)), "name"))) + ".")
	return ""

static func scarRit(i = null):
	if J.t(scarRitWhy(i)):
		return false
	var s = J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), J.bor(i, 0.0))
	var k = scarHeartK(s)
	var _o1 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
		J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
		pass
	if s is Dictionary: s["rit"] = 1.0
	else: J.sk(s, "rit", 1.0)
	L_GamePlayer.tally("scarRit")
	return true

static func scarRoom(r = null):
	if ((((((((((SCAR_ON is Array or SCAR_ON is Dictionary or (SCAR_ON and SCAR_ON == SCAR_ON)) and (r is Array or r is Dictionary or (r and r == r))) and not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) and not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) and not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) and J.eq(J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), 5.0)) and J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0)) and not J.t(J.length_(scarsL()))):
		L_GamePlayer.tally("cleanThrone")
		pass

static func scarFix(g = null):
	var P_ = (g.get("player") if g is Dictionary else J.g(g, "player"))
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		if J.has_key(P_, "scars"):
			var seen = J.new_obj("Set", [])
			var _f1 = func(s = null):
				var _t2 = ((not J.mc_has(seen, (s.get("k") if s is Dictionary else J.g(s, "k")))) if J.t((J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))) if (s is Array or s is Dictionary or (s and s == s)) else s)) else (J.gi(SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))) if (s is Array or s is Dictionary or (s and s == s)) else s))
				return (J.mc_add(seen, (s.get("k") if s is Dictionary else J.g(s, "k"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			var _f3 = func(s_1 = null):
				var o = {"k": (s_1.get("k") if s_1 is Dictionary else J.g(s_1, "k")), "deep": (1.0 if J.t((s_1.get("deep") if s_1 is Dictionary else J.g(s_1, "deep"))) else 0.0), "rit": (1.0 if ((J.t((s_1.get("rit") if s_1 is Dictionary else J.g(s_1, "rit"))) and J.t((s_1.get("deep") if s_1 is Dictionary else J.g(s_1, "deep")))) and J.t(J.g(J.gi(SCARS, (s_1.get("k") if s_1 is Dictionary else J.g(s_1, "k"))), "boss"))) else 0.0), "day": J.bor((s_1.get("day") if s_1 is Dictionary else J.g(s_1, "day")), 0.0)}
				if ((J.eq((s_1.get("k") if s_1 is Dictionary else J.g(s_1, "k")), "hunted") and J.call_static("Number", "isInteger", [(s_1.get("nem") if s_1 is Dictionary else J.g(s_1, "nem"))])) and J.eq(J.typeof_((s_1.get("nn") if s_1 is Dictionary else J.g(s_1, "nn"))), "string")):
					if o is Dictionary: o["nem"] = (s_1.get("nem") if s_1 is Dictionary else J.g(s_1, "nem"))
					else: J.sk(o, "nem", (s_1.get("nem") if s_1 is Dictionary else J.g(s_1, "nem")))
					if o is Dictionary: o["nn"] = J.mc_slice(L_GamePhasesTown.cleanText((s_1.get("nn") if s_1 is Dictionary else J.g(s_1, "nn"))), 0.0, 40.0)
					else: J.sk(o, "nn", J.mc_slice(L_GamePhasesTown.cleanText((s_1.get("nn") if s_1 is Dictionary else J.g(s_1, "nn"))), 0.0, 40.0))
					if J.t((s_1.get("av") if s_1 is Dictionary else J.g(s_1, "av"))):
						if o is Dictionary: o["av"] = 1.0
						else: J.sk(o, "av", 1.0)
						pass
					pass
				return L_GameNemesis.keepOrder(s_1, o)
			var L_ = J.mc_map(J.mc_slice(J.mc_filter(((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")) if J.call_static("Array", "isArray", [(P_.get("scars") if P_ is Dictionary else J.g(P_, "scars"))]) else []), _f1), 0.0, SCAR_MAX), _f3)
			if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
				if P_ is Dictionary: P_["scars"] = L_
				else: J.sk(P_, "scars", L_)
				pass
			else:
				J.del(P_, "scars")
				pass
			pass
		if J.has_key(P_, "scarP"):
			var _f4 = func(s_2 = null):
				return J.eq((s_2.get("k") if s_2 is Dictionary else J.g(s_2, "k")), J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "k"))
			if ((J.t((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP"))) and J.t(J.gi(SCARS, J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "k")))) and not J.mc_some(((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars")) if J.t((P_.get("scars") if P_ is Dictionary else J.g(P_, "scars"))) else []), _f4)):
				if P_ is Dictionary: P_["scarP"] = {"k": J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "k"), "day": J.bor(J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "day"), 0.0)}
				else: J.sk(P_, "scarP", {"k": J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "k"), "day": J.bor(J.g((P_.get("scarP") if P_ is Dictionary else J.g(P_, "scarP")), "day"), 0.0)})
				pass
			else:
				J.del(P_, "scarP")
				pass
			pass
		pass
	if J.has_key(g, "deaths"):
		var _f5 = func(e = null):
			return (J.is_finite_((e.get("day") if e is Dictionary else J.g(e, "day"))) if J.t((J.eq(J.typeof_(e), "object") if (e is Array or e is Dictionary or (e and e == e)) else e)) else (J.eq(J.typeof_(e), "object") if (e is Array or e is Dictionary or (e and e == e)) else e))
		var _f6 = func(e_1 = null):
			var o_1 = {"day": J.bor((e_1.get("day") if e_1 is Dictionary else J.g(e_1, "day")), 0.0), "g": J.bor((e_1.get("g") if e_1 is Dictionary else J.g(e_1, "g")), 0.0), "room": J.m_max_v([0.0, J.bor((e_1.get("room") if e_1 is Dictionary else J.g(e_1, "room")), 0.0)]), "by": J.mc_slice(J.s(((e_1.get("by") if e_1 is Dictionary else J.g(e_1, "by")) if J.t((e_1.get("by") if e_1 is Dictionary else J.g(e_1, "by"))) else "Unknown")), 0.0, 60.0), "b": J.mc_slice(J.s(((e_1.get("b") if e_1 is Dictionary else J.g(e_1, "b")) if J.t((e_1.get("b") if e_1 is Dictionary else J.g(e_1, "b"))) else "hit")), 0.0, 20.0)}
			if J.t((e_1.get("tw") if e_1 is Dictionary else J.g(e_1, "tw"))):
				if o_1 is Dictionary: o_1["tw"] = J.bor((e_1.get("tw") if e_1 is Dictionary else J.g(e_1, "tw")), 0.0)
				else: J.sk(o_1, "tw", J.bor((e_1.get("tw") if e_1 is Dictionary else J.g(e_1, "tw")), 0.0))
				pass
			if J.t((e_1.get("rift") if e_1 is Dictionary else J.g(e_1, "rift"))):
				if o_1 is Dictionary: o_1["rift"] = J.bor((e_1.get("rift") if e_1 is Dictionary else J.g(e_1, "rift")), 0.0)
				else: J.sk(o_1, "rift", J.bor((e_1.get("rift") if e_1 is Dictionary else J.g(e_1, "rift")), 0.0))
				pass
			if (J.t((e_1.get("sc") if e_1 is Dictionary else J.g(e_1, "sc"))) and (J.t(J.gi(SCARS, (e_1.get("sc") if e_1 is Dictionary else J.g(e_1, "sc")))) or J.eq((e_1.get("sc") if e_1 is Dictionary else J.g(e_1, "sc")), "reopened"))):
				if o_1 is Dictionary: o_1["sc"] = (e_1.get("sc") if e_1 is Dictionary else J.g(e_1, "sc"))
				else: J.sk(o_1, "sc", (e_1.get("sc") if e_1 is Dictionary else J.g(e_1, "sc")))
				pass
			return o_1
		var L__1 = J.mc_map(J.mc_filter(((g.get("deaths") if g is Dictionary else J.g(g, "deaths")) if J.call_static("Array", "isArray", [(g.get("deaths") if g is Dictionary else J.g(g, "deaths"))]) else []), _f5), _f6)
		if J.gt((float(L__1.size()) if L__1 is Array else J.length_(L__1)), DEATH_N):
			if g is Dictionary: g["deathsOld"] = ((J.bor((g.get("deathsOld") if g is Dictionary else J.g(g, "deathsOld")), 0.0) + (float(L__1.size()) if L__1 is Array else J.length_(L__1))) - J.n(DEATH_N))
			else: J.sk(g, "deathsOld", ((J.bor((g.get("deathsOld") if g is Dictionary else J.g(g, "deathsOld")), 0.0) + (float(L__1.size()) if L__1 is Array else J.length_(L__1))) - J.n(DEATH_N)))
			J.mc_splice(L__1, 0.0, ((float(L__1.size()) if L__1 is Array else J.length_(L__1)) - J.n(DEATH_N)))
			pass
		if J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))):
			if g is Dictionary: g["deaths"] = L__1
			else: J.sk(g, "deaths", L__1)
			pass
		else:
			J.del(g, "deaths")
			pass
		pass
	if J.has_key(g, "deathsOld"):
		if g is Dictionary: g["deathsOld"] = J.m_max_v([0.0, J.bor((g.get("deathsOld") if g is Dictionary else J.g(g, "deathsOld")), 0.0)])
		else: J.sk(g, "deathsOld", J.m_max_v([0.0, J.bor((g.get("deathsOld") if g is Dictionary else J.g(g, "deathsOld")), 0.0)]))
		if not J.t((g.get("deathsOld") if g is Dictionary else J.g(g, "deathsOld"))):
			J.del(g, "deathsOld")
			pass
		pass

static func deathWhere(e = null):
	return ("A siege" if J.eq((e.get("g") if e is Dictionary else J.g(e, "g")), (-2.0)) else (("Hell Tower, floor " + J.s(((e.get("tw") if e is Dictionary else J.g(e, "tw")) if J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) else 1.0))) if J.eq((e.get("g") if e is Dictionary else J.g(e, "g")), (-1.0)) else (("The Rift, depth " + J.s((e.get("rift") if e is Dictionary else J.g(e, "rift")))) if J.t((e.get("rift") if e is Dictionary else J.g(e, "rift"))) else ((J.s((J.g(J.gi(L_GameData.DUNGEONS, (e.get("g") if e is Dictionary else J.g(e, "g"))), "name") if J.t(J.gi(L_GameData.DUNGEONS, (e.get("g") if e is Dictionary else J.g(e, "g")))) else "A gate")) + ", room ") + J.s(J.add((e.get("room") if e is Dictionary else J.g(e, "room")), 1.0))))))

