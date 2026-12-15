# Translated from src/game-lost.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameLost
extends RefCounted

static var TJ_MAX = null
static var TJ_LINE = null
static var LOST_N = null

static func _top():
	TJ_MAX = 120.0
	TJ_LINE = 200.0
	LOST_N = 3.0

static func tjLog(r = null, m = null, c = null):
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.call_static("Array", "isArray", [(r.get("tj") if r is Dictionary else J.g(r, "tj"))])):
		return null
		pass
	J.mc_push((r.get("tj") if r is Dictionary else J.g(r, "tj")), [J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), J.mc_slice(J.s(m), 0.0, TJ_LINE), (c if (c is Array or c is Dictionary or (c and c == c)) else "")])
	if J.gt(J.length_((r.get("tj") if r is Dictionary else J.g(r, "tj"))), TJ_MAX):
		J.mc_splice((r.get("tj") if r is Dictionary else J.g(r, "tj")), 0.0, (J.length_((r.get("tj") if r is Dictionary else J.g(r, "tj"))) - J.n(TJ_MAX)))
		pass

static func tjTurn(r = null):
	if ((not (r is Array or r is Dictionary or (r and r == r)) or not J.t((r.get("tjh") if r is Dictionary else J.g(r, "tjh")))) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		return null
		pass
	var _f1 = func(m = null):
		return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
	var a = J.mc_filter(((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else []), _f1)
	var _f2 = func(m_1 = null):
		return J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0)
	J.si((r.get("tjh") if r is Dictionary else J.g(r, "tjh")), J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), [J.m_max_v([0.0, J.m_round(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"))]), L_GamePlayer.pMax(), J.length_(J.mc_filter(a, _f2)), (float(a.size()) if a is Array else J.length_(a))])
	var ks = J.call_static("Object", "keys", [(r.get("tjh") if r is Dictionary else J.g(r, "tjh"))])
	if J.gt((float(ks.size()) if ks is Array else J.length_(ks)), TJ_MAX):
		J.del((r.get("tjh") if r is Dictionary else J.g(r, "tjh")), (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)))
		pass

static func lostRecord(r = null):
	if ((not (r is Array or r is Dictionary or (r and r == r)) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or not J.call_static("Array", "isArray", [(r.get("tj") if r is Dictionary else J.g(r, "tj"))])):
		return null
		pass
	tjTurn(r)
	var _f1 = func(e = null):
		return ((not J.t((e.get("dead") if e is Dictionary else J.g(e, "dead")))) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))
	var _f2 = func(e_1 = null):
		var o = {"n": (e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name")), "hp": J.m_round((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))), "mx": J.m_round((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp")))}
		if J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))):
			if o is Dictionary: o["b"] = 1.0
			else: J.sk(o, "b", 1.0)
			pass
		var k = L_GameKits.kitOf(e_1)
		if (k is Array or k is Dictionary or (k and k == k)):
			if o is Dictionary: o["k"] = k
			else: J.sk(o, "k", k)
			pass
		if o is Dictionary: o["kn"] = L_GameGateRules.knowLv(e_1)
		else: J.sk(o, "kn", L_GameGateRules.knowLv(e_1))
		return o
	var foes = J.mc_map(J.mc_slice(J.mc_filter(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1), 0.0, 8.0), _f2)
	var fb = ((r.get("felled") if r is Dictionary else J.g(r, "felled")) if J.t((r.get("felled") if r is Dictionary else J.g(r, "felled"))) else null)
	var _f3 = func(e_2 = null):
		return J.eq((e_2.get("name") if e_2 is Dictionary else J.g(e_2, "name")), (fb.get("n") if fb is Dictionary else J.g(fb, "n")))
	var by = (J.mc_find(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f3) if ((fb is Array or fb is Dictionary or (fb and fb == fb)) and J.t((fb.get("n") if fb is Dictionary else J.g(fb, "n")))) else null)
	var rec = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "g": ((-1.0) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0)), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "lv": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "turns": J.mc_slice((r.get("tj") if r is Dictionary else J.g(r, "tj"))), "hp": J.call_static("Object", "assign", [{}, ((r.get("tjh") if r is Dictionary else J.g(r, "tjh")) if J.t((r.get("tjh") if r is Dictionary else J.g(r, "tjh"))) else {})]), "foes": foes}
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		if rec is Dictionary: rec["tw"] = (r.get("tw") if r is Dictionary else J.g(r, "tw"))
		else: J.sk(rec, "tw", (r.get("tw") if r is Dictionary else J.g(r, "tw")))
		pass
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		if rec is Dictionary: rec["rift"] = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
		else: J.sk(rec, "rift", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
		pass
	if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))):
		if rec is Dictionary: rec["sv"] = (r.get("sv") if r is Dictionary else J.g(r, "sv"))
		else: J.sk(rec, "sv", (r.get("sv") if r is Dictionary else J.g(r, "sv")))
		pass
	if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))):
		if rec is Dictionary: rec["heat"] = (r.get("heat") if r is Dictionary else J.g(r, "heat"))
		else: J.sk(rec, "heat", (r.get("heat") if r is Dictionary else J.g(r, "heat")))
		pass
	if (fb is Array or fb is Dictionary or (fb and fb == fb)):
		if rec is Dictionary: rec["fb"] = fb
		else: J.sk(rec, "fb", fb)
		pass
	if (by is Array or by is Dictionary or (by and by == by)):
		if rec is Dictionary: rec["kn"] = L_GameGateRules.knowLv(by)
		else: J.sk(rec, "kn", L_GameGateRules.knowLv(by))
		var k_1 = L_GameKits.kitOf(by)
		if (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)):
			if rec is Dictionary: rec["kit"] = k_1
			else: J.sk(rec, "kit", k_1)
			pass
		if rec is Dictionary: rec["kills"] = J.bor((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), ((by.get("base") if by is Dictionary else J.g(by, "base")) if J.t((by.get("base") if by is Dictionary else J.g(by, "base"))) else (by.get("name") if by is Dictionary else J.g(by, "name")))) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))), 0.0)
		else: J.sk(rec, "kills", J.bor((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), ((by.get("base") if by is Dictionary else J.g(by, "base")) if J.t((by.get("base") if by is Dictionary else J.g(by, "base"))) else (by.get("name") if by is Dictionary else J.g(by, "name")))) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))), 0.0))
		pass
	if L_GameData.S is Dictionary: L_GameData.S["lost"] = J.mc_slice(J.mc_concat([rec], ((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")) if J.call_static("Array", "isArray", [(L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))]) else [])), 0.0, LOST_N)
	else: J.sk(L_GameData.S, "lost", J.mc_slice(J.mc_concat([rec], ((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")) if J.call_static("Array", "isArray", [(L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))]) else [])), 0.0, LOST_N))
	return rec

static func lostFix(g = null):
	if not J.has_key(g, "lost"):
		return null
		pass
	var _f1 = func(x = null):
		var _t2 = (J.is_finite_((x.get("d") if x is Dictionary else J.g(x, "d"))) if J.t((J.eq(J.typeof_(x), "object") if (x is Array or x is Dictionary or (x and x == x)) else x)) else (J.eq(J.typeof_(x), "object") if (x is Array or x is Dictionary or (x and x == x)) else x))
		var _t3 = (J.is_finite_((x.get("g") if x is Dictionary else J.g(x, "g"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (J.call_static("Array", "isArray", [(x.get("turns") if x is Dictionary else J.g(x, "turns"))]) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var ok = _f1
	var _f4 = func(x_1 = null):
		var _f5 = func(t = null):
			var _t6 = J.call_static("Array", "isArray", [t])
			var _t7 = (J.is_finite_((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
			return (J.eq(J.typeof_((t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0))), "string") if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		var _f8 = func(t_1 = null):
			return [J.bor((t_1[0] if t_1 is Array and t_1.size() > 0 else J.gi(t_1, 0.0)), 0.0), (t_1[1] if t_1 is Array and t_1.size() > 1 else J.gi(t_1, 1.0)), ((t_1[2] if t_1 is Array and t_1.size() > 2 else J.gi(t_1, 2.0)) if J.eq(J.typeof_((t_1[2] if t_1 is Array and t_1.size() > 2 else J.gi(t_1, 2.0))), "string") else "")]
		var _f9 = func(f = null):
			return (J.eq(J.typeof_((f.get("n") if f is Dictionary else J.g(f, "n"))), "string") if (f is Array or f is Dictionary or (f and f == f)) else f)
		return J.call_static("Object", "assign", [{}, x_1, {"room": J.m_max_v([0.0, J.bor((x_1.get("room") if x_1 is Dictionary else J.g(x_1, "room")), 0.0)]), "lv": J.m_max_v([1.0, J.bor((x_1.get("lv") if x_1 is Dictionary else J.g(x_1, "lv")), 0.0)]), "g": J.bor((x_1.get("g") if x_1 is Dictionary else J.g(x_1, "g")), 0.0), "d": J.bor((x_1.get("d") if x_1 is Dictionary else J.g(x_1, "d")), 0.0), "turns": J.mc_map(J.mc_slice(J.mc_filter((x_1.get("turns") if x_1 is Dictionary else J.g(x_1, "turns")), _f5), (-J.n((L_GameDead.DM_TJ if (not J.eq(J.typeof_(L_GameDead.DM_TJ), "undefined")) else TJ_MAX)))), _f8), "hp": ((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp")) if (J.t((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))) and J.eq(J.typeof_((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))), "object")) else {}), "foes": (J.mc_slice(J.mc_filter((x_1.get("foes") if x_1 is Dictionary else J.g(x_1, "foes")), _f9), 0.0, 8.0) if J.call_static("Array", "isArray", [(x_1.get("foes") if x_1 is Dictionary else J.g(x_1, "foes"))]) else [])}])
	var L_ = J.mc_map(J.mc_slice(J.mc_filter(((g.get("lost") if g is Dictionary else J.g(g, "lost")) if J.call_static("Array", "isArray", [(g.get("lost") if g is Dictionary else J.g(g, "lost"))]) else []), ok), 0.0, LOST_N), _f4)
	if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		if g is Dictionary: g["lost"] = L_
		else: J.sk(g, "lost", L_)
		pass
	else:
		J.del(g, "lost")
		pass

static func lostWhere(x = null):
	return (("Hell Tower, floor " + J.s(((x.get("tw") if x is Dictionary else J.g(x, "tw")) if J.t((x.get("tw") if x is Dictionary else J.g(x, "tw"))) else 1.0))) if J.lt((x.get("g") if x is Dictionary else J.g(x, "g")), 0.0) else (("A raid on a village" if J.eq((x.get("sv") if x is Dictionary else J.g(x, "sv")), "raid") else ("The Old Iron Mine" if J.eq((x.get("sv") if x is Dictionary else J.g(x, "sv")), "mine") else ("The Wolf Den" if J.eq((x.get("sv") if x is Dictionary else J.g(x, "sv")), "den") else "On the road"))) if J.t((x.get("sv") if x is Dictionary else J.g(x, "sv"))) else (("The Rift, depth " + J.s((x.get("rift") if x is Dictionary else J.g(x, "rift")))) if J.t((x.get("rift") if x is Dictionary else J.g(x, "rift"))) else ((J.s((J.g(J.gi(L_GameData.DUNGEONS, (x.get("g") if x is Dictionary else J.g(x, "g"))), "name") if J.t(J.gi(L_GameData.DUNGEONS, (x.get("g") if x is Dictionary else J.g(x, "g")))) else "A gate")) + ", room ") + J.s(J.add((x.get("room") if x is Dictionary else J.g(x, "room")), 1.0))))))

static func lostShown(x = null):
	var b = (x.get("fb") if x is Dictionary else J.g(x, "fb"))
	if (not (b is Array or b is Dictionary or (b and b == b)) or not J.t((b.get("k") if b is Dictionary else J.g(b, "k")))):
		return null
		pass
	if J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "dot"):
		return "Wounds tick at the end of each turn and go past your ward; your card showed the wound and its turns left."
		pass
	if (J.t((b.get("mv") if b is Dictionary else J.g(b, "mv"))) and J.t(J.gi(L_GameGateRules.BOSS_ABIL, (b.get("mv") if b is Dictionary else J.g(b, "mv"))))):
		return ((J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b.get("mv") if b is Dictionary else J.g(b, "mv"))), "name")) + " lands without a warning.") if (J.eq(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b.get("mv") if b is Dictionary else J.g(b, "mv"))), "warn"), false) and not J.t((b.get("w") if b is Dictionary else J.g(b, "w")))) else (((J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b.get("mv") if b is Dictionary else J.g(b, "mv"))), "name")) + " was announced") + (((((" " + J.s((b.get("w") if b is Dictionary else J.g(b, "w")))) + " turn") + ("s" if J.gt((b.get("w") if b is Dictionary else J.g(b, "w")), 1.0) else "")) + " ahead") if J.t((b.get("w") if b is Dictionary else J.g(b, "w"))) else " a turn ahead")) + " (Charging on its card)."))
		pass
	return "Its card showed whom it would strike this turn."

static func lostAnswers(x = null):
	var out = []
	var b = ((x.get("fb") if x is Dictionary else J.g(x, "fb")) if J.t((x.get("fb") if x is Dictionary else J.g(x, "fb"))) else {})
	if J.t((b.get("mv") if b is Dictionary else J.g(b, "mv"))):
		var _xs1 = J.exc_save()
		var c = L_GameGateRules.chargeInfo({"charging": true, "hp": 1.0, "move": (b.get("mv") if b is Dictionary else J.g(b, "mv")), "abil": (b.get("mv") if b is Dictionary else J.g(b, "mv"))})
		pass
		if J.exc == null:
			if ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("hint") if c is Dictionary else J.g(c, "hint")))):
				J.mc_push(out, (J.s((c.get("hint") if c is Dictionary else J.g(c, "hint"))) + "."))
				pass
			pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs1)
		pass
	if (J.t((x.get("kit") if x is Dictionary else J.g(x, "kit"))) and J.t(J.gi(L_GameKits.KITS, (x.get("kit") if x is Dictionary else J.g(x, "kit"))))):
		J.mc_push(out, ((J.s(J.g(J.gi(L_GameKits.KITS, (x.get("kit") if x is Dictionary else J.g(x, "kit"))), "name")) + ": ") + J.s(J.g(J.gi(L_GameKits.KITS, (x.get("kit") if x is Dictionary else J.g(x, "kit"))), "ans"))))
		pass
	if J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "dot"):
		J.mc_push(out, "A Healing Draught cures you; Dark Mending cures your whole side.")
		pass
	return out

static func lostKnew(x = null):
	var b = (x.get("fb") if x is Dictionary else J.g(x, "fb"))
	if ((not (b is Array or b is Dictionary or (b and b == b)) or not J.t((b.get("n") if b is Dictionary else J.g(b, "n")))) or J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "dot")):
		return null
		pass
	if J.gt((x.get("kn") if x is Dictionary else J.g(x, "kn")), 0.0):
		return ((((("The bestiary had its kind at " + J.s(J.g(J.gi(L_GameData.MASTERY, (J.n((x.get("kn") if x is Dictionary else J.g(x, "kn"))) - 1.0)), "name"))) + " (") + J.s((x.get("kills") if x is Dictionary else J.g(x, "kills")))) + " kills)") + (", so its kit was on its card." if J.t((x.get("kit") if x is Dictionary else J.g(x, "kit"))) else "."))
		pass
	return ((((("You had not studied its kind (" + J.s(J.bor((x.get("kills") if x is Dictionary else J.g(x, "kills")), 0.0))) + " of ") + J.s(L_GameData.KNOW_AT)) + " kills)") + (": its card showed \"Kit ?\"." if J.t((x.get("kit") if x is Dictionary else J.g(x, "kit"))) else "."))

