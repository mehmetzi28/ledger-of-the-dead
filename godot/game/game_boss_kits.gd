# Translated from src/game-boss-kits.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameBossKits
extends RefCounted

static var BOSS_KITS_ON = null
static var TWISTS = null
static var HAZARDS = null
static var BOSS_KIT = null
static var RIVAL_MOVE = null
static var BK_EDICTS = null
static var BK_REFLECT = null
static var BK_SMOKE = null
static var BK_ROOTS = null
static var BK_RALLY = null
static var BK_MIRROR = null
static var BK_EDICT_HIT = null
static var HALVES = null
static var WARDEN_SIG = null
static var BK_TIDE = null
static var BK_FLOOD = null
static var BK_REGROW = null
static var BK_BARGAIN = null
static var BK_HALO = null
static var BK_CHAIN = null
static var BK_MOLTEN = null
static var BK_CLOUD = null
static var BK_CONFESS = null
static var kitNeeds = null

static func _top():
	BOSS_KITS_ON = true
	J.call_static("Object", "assign", [L_GameGateRules.BOSS_ABIL, J.data("game_boss_kits", "BOSS_ABIL+")])
	TWISTS = J.data("game_boss_kits", "TWISTS")
	HAZARDS = J.data("game_boss_kits", "HAZARDS")
	BOSS_KIT = J.data("game_boss_kits", "BOSS_KIT")
	RIVAL_MOVE = {"vanguard": "rampart", "striker": "called", "mender": "blackmass", "reaper": "harvest"}
	BK_EDICTS = 2.0
	BK_REFLECT = 0.2
	BK_SMOKE = 0.8
	BK_ROOTS = 0.05
	BK_RALLY = 1.2
	BK_MIRROR = 0.3
	BK_EDICT_HIT = 2.2
	J.call_static("Object", "assign", [L_GameGateRules.BOSS_ABIL, J.data("game_boss_kits", "BOSS_ABIL+#2")])
	HALVES = J.data("game_boss_kits", "HALVES")
	J.call_static("Object", "assign", [BOSS_KIT, J.data("game_boss_kits", "BOSS_KIT+")])
	WARDEN_SIG = ["heads", "moth", "confess", "cloud", "dirge", "chain", "block", "bargain", "halo"]
	BK_TIDE = 5.0
	BK_FLOOD = 0.2
	BK_REGROW = 0.025
	BK_BARGAIN = 0.1
	BK_HALO = 0.3
	BK_CHAIN = 0.3
	BK_MOLTEN = 0.25
	BK_CLOUD = 0.2
	BK_CONFESS = 1.25
	var _f1 = func(e = null):
		return (J.length_(seedlings(e)) > 0.0)
	var _f2 = func(e_1 = null):
		return (J.length_(mites(e_1)) > 0.0)
	var _f3 = func(e_2 = null):
		return J.lt(((e_2.get("edicts") if e_2 is Dictionary else J.g(e_2, "edicts")) if J.t((e_2.get("edicts") if e_2 is Dictionary else J.g(e_2, "edicts"))) else 0.0), BK_EDICTS)
	kitNeeds = {"graft": _f1, "feed": _f2, "edict": _f3}

static func bossKitOf(e = null):
	return ((J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base"))) if J.t(J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))) else null) if (((e is Array or e is Dictionary or (e and e == e)) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("tw") if e is Dictionary else J.g(e, "tw")))) else null)

static func giveKit(e = null, moves = null):
	if not (BOSS_KITS_ON is Array or BOSS_KITS_ON is Dictionary or (BOSS_KITS_ON and BOSS_KITS_ON == BOSS_KITS_ON)):
		return e
		pass
	var K = J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))
	moves = (moves if (moves is Array or moves is Dictionary or (moves and moves == moves)) else ((K.get("moves") if K is Dictionary else J.g(K, "moves")) if (K is Array or K is Dictionary or (K and K == K)) else K))
	if (not (moves is Array or moves is Dictionary or (moves and moves == moves)) or ((float(moves.size()) if moves is Array else J.length_(moves)) < 2.0)):
		return e
		pass
	if e is Dictionary: e["kit"] = J.mc_slice(moves)
	else: J.sk(e, "kit", J.mc_slice(moves))
	if e is Dictionary: e["kitIx"] = 0.0
	else: J.sk(e, "kitIx", 0.0)
	if e is Dictionary: e["mvN"] = 0.0
	else: J.sk(e, "mvN", 0.0)
	if e is Dictionary: e["abil"] = J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), 0.0)
	else: J.sk(e, "abil", J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), 0.0))
	if e is Dictionary: e["abilT"] = (J.n(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil"))), "every")) - J.n(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0)))
	else: J.sk(e, "abilT", (J.n(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil"))), "every")) - J.n(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0))))
	if ((K is Array or K is Dictionary or (K and K == K)) and J.t((K.get("res") if K is Dictionary else J.g(K, "res")))):
		if e is Dictionary: e["res"] = J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})])
		else: J.sk(e, "res", J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})]))
		for t in J.keys((K.get("res") if K is Dictionary else J.g(K, "res"))):
			J.si((e.get("res") if e is Dictionary else J.g(e, "res")), t, J.add((J.gi((e.get("res") if e is Dictionary else J.g(e, "res")), t) if J.t(J.gi((e.get("res") if e is Dictionary else J.g(e, "res")), t)) else 0.0), J.gi((K.get("res") if K is Dictionary else J.g(K, "res")), t)))
			pass
		pass
	return e

static func seedlings(e = null):
	var _f1 = func(o = null):
		return (((o.get("seed") if o is Dictionary else J.g(o, "seed")) != null) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))
	return J.mc_filter(L_GameRuns.liveFoes(), _f1)

static func nextMove(e = null):
	if not J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))):
		return null
		pass
	if e is Dictionary: e["mvN"] = J.add(((e.get("mvN") if e is Dictionary else J.g(e, "mvN")) if J.t((e.get("mvN") if e is Dictionary else J.g(e, "mvN"))) else 0.0), 1.0)
	else: J.sk(e, "mvN", J.add(((e.get("mvN") if e is Dictionary else J.g(e, "mvN")) if J.t((e.get("mvN") if e is Dictionary else J.g(e, "mvN"))) else 0.0), 1.0))
	if (J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "book") and J.eq(J.mod((e.get("mvN") if e is Dictionary else J.g(e, "mvN")), 3.0), 2.0)):
		if e is Dictionary: e["abil"] = "mirror"
		else: J.sk(e, "abil", "mirror")
		return null
		pass
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, J.length_((e.get("kit") if e is Dictionary else J.g(e, "kit"))))):
			break
		if e is Dictionary: e["kitIx"] = J.mod(J.add((e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")), 1.0), J.length_((e.get("kit") if e is Dictionary else J.g(e, "kit"))))
		else: J.sk(e, "kitIx", J.mod(J.add((e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")), 1.0), J.length_((e.get("kit") if e is Dictionary else J.g(e, "kit")))))
		if e is Dictionary: e["abil"] = J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")))
		else: J.sk(e, "abil", J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx"))))
		if (not J.t(J.gi(kitNeeds, (e.get("abil") if e is Dictionary else J.g(e, "abil")))) or J.t(J.mcall(kitNeeds, J.key((e.get("abil") if e is Dictionary else J.g(e, "abil"))), [e]))):
			break
			pass
		pass

static func bossNext(e = null):
	if not J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))):
		return []
		pass
	var out = [(e.get("abil") if e is Dictionary else J.g(e, "abil"))]
	var ix = (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx"))
	var i = 1.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, J.length_((e.get("kit") if e is Dictionary else J.g(e, "kit"))))):
			break
		ix = J.mod(J.add(ix, 1.0), J.length_((e.get("kit") if e is Dictionary else J.g(e, "kit"))))
		J.mc_push(out, J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), ix))
		pass
	return out

static func bossTwist(e = null):
	var K = J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))
	if ((not J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))) or not (K is Array or K is Dictionary or (K and K == K))) or not J.t((K.get("twist") if K is Dictionary else J.g(K, "twist")))):
		return null
		pass
	if e is Dictionary: e["twist"] = (K.get("twist") if K is Dictionary else J.g(K, "twist"))
	else: J.sk(e, "twist", (K.get("twist") if K is Dictionary else J.g(K, "twist")))
	var _f1 = func(m = null):
		return J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
	if e is Dictionary: e["p2d"] = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
	else: J.sk(e, "p2d", J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)))
	L_GameRift.guardTwist(e)
	L_GameSiege2.siegeTwist(e)
	if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "burn"):
		if e is Dictionary: e["imm"] = "fire"
		else: J.sk(e, "imm", "fire")
		if e is Dictionary: e["res"] = J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})])
		else: J.sk(e, "res", J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})]))
		J.sk((e.get("res") if e is Dictionary else J.g(e, "res")), "frost", (J.n((J.g((e.get("res") if e is Dictionary else J.g(e, "res")), "frost") if J.t(J.g((e.get("res") if e is Dictionary else J.g(e, "res")), "frost")) else 0.0)) - 0.25))
		if e is Dictionary: e["kit"] = ["cinder", "burnground", "cinder", "lance"]
		else: J.sk(e, "kit", ["cinder", "burnground", "cinder", "lance"])
		if e is Dictionary: e["kitIx"] = J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil")))
		else: J.sk(e, "kitIx", J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil"))))
		if J.lt((e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")), 0.0):
			if e is Dictionary: e["kitIx"] = 0.0
			else: J.sk(e, "kitIx", 0.0)
			if e is Dictionary: e["abil"] = "cinder"
			else: J.sk(e, "abil", "cinder")
			pass
		pass
	return J.gi(TWISTS, (e.get("twist") if e is Dictionary else J.g(e, "twist")))

static func hazardOn(h = null):
	var _f1 = func(e = null):
		return (J.eq(J.g((J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base"))) if J.t(J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))) else {}), "hazard"), h) if J.t(((e.get("kit") if e is Dictionary else J.g(e, "kit")) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))) else ((e.get("kit") if e is Dictionary else J.g(e, "kit")) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)))
	var _t2 = ((not not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))) if J.t((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))) else (not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))))
	return (J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func smokeK():
	return (BK_SMOKE if J.t(hazardOn("smoke")) else 1.0)

static func naveK():
	return (2.0 if (J.t(hazardOn("nave")) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "naveU"))) else 1.0)

static func lockedNow(a = null):
	var _t2 = (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		_t2 = (J.gt(((a.get("lock") if a is Dictionary else J.g(a, "lock")) if J.t((a.get("lock") if a is Dictionary else J.g(a, "lock"))) else 0.0), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")) or J.gt(((a.get("root") if a is Dictionary else J.g(a, "root")) if J.t((a.get("root") if a is Dictionary else J.g(a, "root"))) else 0.0), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")))
	return _t2

static func hittable(a = null):
	return ((not ((not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) and J.gt(((a.get("lock") if a is Dictionary else J.g(a, "lock")) if J.t((a.get("lock") if a is Dictionary else J.g(a, "lock"))) else 0.0), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")))) if J.t(J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) else J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0))

static func strongestMinion():
	var _f1 = func(a = null, b = null):
		return (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) - J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))))
	var _t2 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(hittable)), _f1), 0.0)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func backTarget():
	var _f1 = func(m = null):
		var _t2 = hittable(m)
		return (J.eq(L_GameGateRules.rowOf(m), "b") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var b = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	return (L_GameData.pick(b) if J.t((float(b.size()) if b is Array else J.length_(b))) else (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))

static func frontTarget():
	var _f1 = func(m = null):
		var _t2 = hittable(m)
		return (J.eq(L_GameGateRules.rowOf(m), "f") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(a = null, b = null):
		return (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))))
	var f = J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f3)
	return ((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)) if J.t((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0))) else (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))

static func bossHit(e = null, tg = null, mul = null, ty = null, mv = null):
	var d = J.fcall(L_GameRuns.hit, [(((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(mul)) * J.n(L_GameData.enrage(e))) * J.n(L_GameRift.rbWard()))])
	L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv}
	var got = L_GameRuns.hurtAlly(tg, d, ty)
	L_GameRuns.BLOW = null
	L_Fx.fxe("hurt", tg, {"crit": 1.0})
	if (J.le((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0) and (not J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p"))):
		J.fcall(L_GameRuns.log_, [(J.s((tg.get("nick") if tg is Dictionary else J.g(tg, "nick"))) + " is down."), "bad"])
		pass
	return got

static func fireKitMove(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var A_ = J.gi(L_GameGateRules.BOSS_ABIL, mv)
	var foes = L_GameRuns.liveFoes()
	if (J.mc_includes(L_GameRift.GUARD_MV, mv) and J.t(L_GameRift.guardMove(e, mv))):
		return null
		pass
	if (mv is String and mv == "gnaw"):
		var t = frontTarget()
		var d = bossHit(e, t, 1.4, L_GameData.foeHitType(e), mv)
		L_GameGateRules.addDot(t, "bleed", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.3), 2.0)
		J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " gnaws ") + J.s(("you" if J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "p") else L_GameRuns.nameOf(t)))) + " for ") + J.s(d)) + ". The wound bleeds."), "bad"])
		pass
	else:
		if (mv is String and mv == "lock"):
			var m = strongestMinion()
			if (m is Array or m is Dictionary or (m and m == m)):
				if m is Dictionary: m["lock"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
				else: J.sk(m, "lock", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
				J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns the Keymaster's Lock: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " is locked away for 2 turns."), "bad"])
				L_Fx.fxe("ward", m)
				pass
			else:
				J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns its keys, but no minion is there to lock."), "ok"])
				pass
			pass
		else:
			if (mv is String and mv == "bash"):
				var t_1 = frontTarget()
				var d_1 = bossHit(e, t_1, 1.2, "phys", mv)
				L_GameGateRules.addSt(t_1, "sundered", 2.0)
				J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bashes ") + J.s(("you" if J.eq((t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")), "p") else L_GameRuns.nameOf(t_1)))) + " with its shield for ") + J.s(d_1)) + ". Sundered."), "bad"])
				pass
			else:
				if (mv is String and mv == "burnground"):
					var _f1 = func(a = null):
						var _t2 = hittable(a)
						return (J.eq(L_GameGateRules.rowOf(a), "f") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
					var f = J.mc_filter(L_GameRuns.allies(), _f1)
					var _f3 = func(a_1 = null):
						return L_GameGateRules.addDot(a_1, "burn", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.25), 3.0)
					J.mc_forEach(f, _f3)
					J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sets the ground alight: ") + ((J.s((float(f.size()) if f is Array else J.length_(f))) + " of yours burn for 3 turns") if J.t((float(f.size()) if f is Array else J.length_(f))) else "no one stands in front")) + "."), "bad"])
					pass
				else:
					if ((mv is String and mv == "lance") or (mv is String and mv == "called")):
						var t_2 = backTarget()
						var d_2 = bossHit(e, t_2, (1.6 if (mv is String and mv == "lance") else 1.8), ("fire" if (mv is String and mv == "lance") else L_GameData.foeHitType(e)), mv)
						J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + (" hurls an Ember Lance at " if (mv is String and mv == "lance") else " takes a Called Shot at ")) + J.s(("you" if J.eq((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")), "p") else L_GameRuns.nameOf(t_2)))) + " for ") + J.s(d_2)) + "."), "bad"])
						pass
					else:
						if (mv is String and mv == "tithe"):
							var m_1 = J.m_min_v([(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * 0.2))])
							var _o4 = P_
							var _t5 = (J.n((_o4.get("mana") if _o4 is Dictionary else J.g(_o4, "mana"))) - J.n(m_1))
							if _o4 is Dictionary: _o4["mana"] = _t5
							else: J.sk(_o4, "mana", _t5)
							var h = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.08) * J.n(L_GameGateRules.blightK(e))))])
							var _o6 = e
							var _t7 = J.add((_o6.get("hp") if _o6 is Dictionary else J.g(_o6, "hp")), h)
							if _o6 is Dictionary: _o6["hp"] = _t7
							else: J.sk(_o6, "hp", _t7)
							J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " takes the Tithe of Teeth: ") + J.s(m_1)) + " of your mana, and mends ") + J.s(h)) + "."), "bad"])
							pass
						else:
							if (mv is String and mv == "bite"):
								var _t8 = strongestMinion()
								var t_3 = (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else P_)
								var d_3 = bossHit(e, t_3, 1.1, "shad", mv)
								L_GameGateRules.addSt(t_3, "hexed", 2.0)
								J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bites ") + J.s(("you" if J.eq((t_3.get("id") if t_3 is Dictionary else J.g(t_3, "id")), "p") else L_GameRuns.nameOf(t_3)))) + " for ") + J.s(d_3)) + ". Hexed."), "bad"])
								pass
							else:
								if (mv is String and mv == "ironthorns"):
									var m_2 = strongestMinion()
									if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)):
										if m_2 is Dictionary: m_2["root"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
										else: J.sk(m_2, "root", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
										L_GameGateRules.addDot(m_2, "poison", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.15), 2.0)
										J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " drives Iron Thorns through ") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + ": rooted for 2 turns, and rotting."), "bad"])
										pass
									else:
										J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " grows thorns, but no minion stands to root."), "ok"])
										pass
									pass
								else:
									if (mv is String and mv == "graft"):
										var _f9 = func(a_2 = null, b = null):
											return (J.n((a_2.get("hp") if a_2 is Dictionary else J.g(a_2, "hp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))))
										var s = J.gi(J.mc_sort(seedlings(e), _f9), 0.0)
										if (s is Array or s is Dictionary or (s and s == s)):
											var _f10 = func(o = null):
												return (not J.eq(o, s))
											J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f10))
											var h_1 = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.1) * J.n(L_GameGateRules.blightK(e))))])
											var _o11 = e
											var _t12 = J.add((_o11.get("hp") if _o11 is Dictionary else J.g(_o11, "hp")), h_1)
											if _o11 is Dictionary: _o11["hp"] = _t12
											else: J.sk(_o11, "hp", _t12)
											J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " grafts ") + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + " back into herself and mends ") + J.s(h_1)) + "."), "bad"])
											pass
										pass
									else:
										if (mv is String and mv == "summons"):
											var got = []
											var i = 0.0
											var _first13 = true
											while true:
												if not _first13:
													i = J.n(i) + 1.0
													pass
												_first13 = false
												if not (J.lt(i, 2.0)):
													break
												var a_3 = L_GameGateRules.summonAdd(e, "Throne Guard")
												if (a_3 is Array or a_3 is Dictionary or (a_3 and a_3 == a_3)):
													J.mc_push(got, a_3)
													pass
												pass
											var _f14 = func(x = null):
												return (x.get("name") if x is Dictionary else J.g(x, "name"))
											J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " issues a Court Summons: ") + J.mc_join(J.mc_map(got, _f14), " and ")) + " join the fight.") if J.t((float(got.size()) if got is Array else J.length_(got))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " summons the court, but no one answers.")), "bad"])
											pass
										else:
											if (mv is String and mv == "edict"):
												edictLands(e)
												pass
											else:
												if (mv is String and mv == "mirror"):
													mirrorLands(e)
													pass
												else:
													if (mv is String and mv == "rampart"):
														var _f15 = func(o_1 = null):
															return (not J.eq(o_1, e))
														var f_1 = J.mc_filter(foes, _f15)
														var _f16 = func(o_2 = null):
															if o_2 is Dictionary: o_2["shield"] = J.m_min_v([J.m_round((J.n((o_2.get("maxHp") if o_2 is Dictionary else J.g(o_2, "maxHp"))) * 0.4)), J.add(((o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield")) if J.t((o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield"))) else 0.0), J.m_round((J.n((o_2.get("maxHp") if o_2 is Dictionary else J.g(o_2, "maxHp"))) * 0.2)))])
															else: J.sk(o_2, "shield", J.m_min_v([J.m_round((J.n((o_2.get("maxHp") if o_2 is Dictionary else J.g(o_2, "maxHp"))) * 0.4)), J.add(((o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield")) if J.t((o_2.get("shield") if o_2 is Dictionary else J.g(o_2, "shield"))) else 0.0), J.m_round((J.n((o_2.get("maxHp") if o_2 is Dictionary else J.g(o_2, "maxHp"))) * 0.2)))]))
															L_Fx.fxe("ward", o_2)
														J.mc_forEach(f_1, _f16)
														J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " raises a Bone Rampart over ") + ("its followers" if J.t((float(f_1.size()) if f_1 is Array else J.length_(f_1))) else "no one")) + "."), "bad"])
														pass
													else:
														if (mv is String and mv == "blackmass"):
															var _f17 = func(o_3 = null):
																return (not J.eq(o_3, e))
															var f_2 = J.mc_filter(foes, _f17)
															var _f18 = func(o_4 = null):
																if o_4 is Dictionary: o_4["hp"] = J.m_min_v([(o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp")), J.add((o_4.get("hp") if o_4 is Dictionary else J.g(o_4, "hp")), J.m_round(((J.n((o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp"))) * 0.15) * J.n(L_GameGateRules.blightK(o_4)))))])
																else: J.sk(o_4, "hp", J.m_min_v([(o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp")), J.add((o_4.get("hp") if o_4 is Dictionary else J.g(o_4, "hp")), J.m_round(((J.n((o_4.get("maxHp") if o_4 is Dictionary else J.g(o_4, "maxHp"))) * 0.15) * J.n(L_GameGateRules.blightK(o_4)))))]))
															J.mc_forEach(f_2, _f18)
															J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " says a Black Mass. Its followers mend."), "bad"])
															pass
														else:
															if (mv is String and mv == "harvest"):
																var _f19 = func(m_3 = null):
																	var _t20 = hittable(m_3)
																	return (J.lt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), (J.n((m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))) * 0.25)) if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else _t20)
																var _f21 = func(a_4 = null, b_1 = null):
																	return (J.n((a_4.get("hp") if a_4 is Dictionary else J.g(a_4, "hp"))) - J.n((b_1.get("hp") if b_1 is Dictionary else J.g(b_1, "hp"))))
																var low = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f19), _f21), 0.0)
																if (low is Array or low is Dictionary or (low and low == low)):
																	if low is Dictionary: low["hp"] = 0.0
																	else: J.sk(low, "hp", 0.0)
																	L_Fx.fxe("death", low)
																	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " harvests ") + J.s((low.get("nick") if low is Dictionary else J.g(low, "nick")))) + ". It is down."), "bad"])
																	pass
																else:
																	var _f22 = func(a_5 = null, b_2 = null):
																		return (J.n((a_5.get("hp") if a_5 is Dictionary else J.g(a_5, "hp"))) - J.n((b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp"))))
																	var _t23 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(hittable)), _f22), 0.0)
																	var w = (_t23 if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else P_)
																	var d_4 = bossHit(e, w, 1.2, "shad", mv)
																	J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reaps at ") + J.s(("you" if J.eq((w.get("id") if w is Dictionary else J.g(w, "id")), "p") else L_GameRuns.nameOf(w)))) + " for ") + J.s(d_4)) + "."), "bad"])
																	pass
																pass
															else:
																if (mv is String and mv == "purge"):
																	var L_ = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(hittable))
																	var _f24 = func(x_1 = null):
																		return J.gt((x_1.get("stage") if x_1 is Dictionary else J.g(x_1, "stage")), 0.0)
																	var _f25 = func(a_6 = null, b_3 = null):
																		return (J.n((b_3.get("atk") if b_3 is Dictionary else J.g(b_3, "atk"))) - J.n((a_6.get("atk") if a_6 is Dictionary else J.g(a_6, "atk"))))
																	var _f26 = func(a_7 = null, b_4 = null):
																		return (J.n((b_4.get("atk") if b_4 is Dictionary else J.g(b_4, "atk"))) - J.n((a_7.get("atk") if a_7 is Dictionary else J.g(a_7, "atk"))))
																	var _t27 = J.gi(J.mc_sort(J.mc_filter(L_, _f24), _f25), 0.0)
																	var m_4 = (_t27 if (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)) else J.gi(J.mc_sort(L_, _f26), 0.0))
																	var _f28 = func(x_2 = null):
																		J.del(x_2, "mw")
																	J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f28)
																	if (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)):
																		L_GameGateRules.addSt(m_4, "hexed", 3.0)
																		L_GameGateRules.addSt(m_4, "sundered", 3.0)
																		pass
																	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " calls a Purge") + (((": " + J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick")))) + " is Hexed and Sundered") if (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)) else "")) + ". Your Bone Shields crumble."), "bad"])
																	pass
																else:
																	if (mv is String and mv == "rally"):
																		var n = [null]
																		n[0] = 0.0
																		var _f29 = func(o_5 = null):
																			if not J.t((o_5.get("rallied") if o_5 is Dictionary else J.g(o_5, "rallied"))):
																				if o_5 is Dictionary: o_5["rallied"] = 1.0
																				else: J.sk(o_5, "rallied", 1.0)
																				if o_5 is Dictionary: o_5["atk"] = J.m_round((J.n((o_5.get("atk") if o_5 is Dictionary else J.g(o_5, "atk"))) * J.n(BK_RALLY)))
																				else: J.sk(o_5, "atk", J.m_round((J.n((o_5.get("atk") if o_5 is Dictionary else J.g(o_5, "atk"))) * J.n(BK_RALLY))))
																				n[0] = J.n(n[0]) + 1.0
																				pass
																		J.mc_forEach(foes, _f29)
																		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " rallies the militia: ") + J.s(n[0])) + " foes hit harder."), "bad"])
																		pass
																	else:
																		return fireKitMove2(e, mv)
																		pass
	return true

static func edictTarget(e = null):
	var m = strongestMinion()
	if e is Dictionary: e["edictT"] = (L_GameRuns.fxKey(m) if (m is Array or m is Dictionary or (m and m == m)) else null)
	else: J.sk(e, "edictT", (L_GameRuns.fxKey(m) if (m is Array or m is Dictionary or (m and m == m)) else null))
	return m

static func edictLands(e = null):
	if e is Dictionary: e["edicts"] = J.add(((e.get("edicts") if e is Dictionary else J.g(e, "edicts")) if J.t((e.get("edicts") if e is Dictionary else J.g(e, "edicts"))) else 0.0), 1.0)
	else: J.sk(e, "edicts", J.add(((e.get("edicts") if e is Dictionary else J.g(e, "edicts")) if J.t((e.get("edicts") if e is Dictionary else J.g(e, "edicts"))) else 0.0), 1.0))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(x = null):
		var _t2 = J.eq(L_GameRuns.fxKey(x), (e.get("edictT") if e is Dictionary else J.g(e, "edictT")))
		return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	J.del(e, "edictT")
	if not (m is Array or m is Dictionary or (m and m == m)):
		var d = J.m_round(((J.n(L_GamePlayer.pMax()) * 0.35) * J.n(L_GameData.enrage(e))))
		L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": "edict"}
		L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), d)
		L_GameRuns.BLOW = null
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s Edict of Ash finds no one named and strikes you for ") + J.s(d)) + "."), "bad"])
		return null
		pass
	var g = (L_GameFaithStory.guardFront() if J.t(J.eq((r.get("guard") if r is Dictionary else J.g(r, "guard")), (r.get("turn") if r is Dictionary else J.g(r, "turn")))) else J.eq((r.get("guard") if r is Dictionary else J.g(r, "guard")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))))
	var _f3 = func(x_1 = null):
		var _t4 = (J.eq((x_1.get("role") if x_1 is Dictionary else J.g(x_1, "role")), "vanguard") if J.t((not J.eq(x_1, m))) else (not J.eq(x_1, m)))
		return (hittable(x_1) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var v = (J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3) if J.t(J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0)) else J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0))
	var sub = (g if ((g is Array or g is Dictionary or (g and g == g)) and (not J.eq(g, m))) else (L_GameData.pick(v) if ((v is Array or v is Dictionary or (v and v == v)) and J.t((float(v.size()) if v is Array else J.length_(v)))) else null))
	if (sub is Array or sub is Dictionary or (sub and sub == sub)):
		if ((g is Array or g is Dictionary or (g and g == g)) and J.eq(sub, g)):
			J.del(r, "guard")
			pass
		var d_1 = J.fcall(L_GameRuns.hit, [((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(BK_EDICT_HIT)) * J.n(L_GameData.enrage(e)))])
		L_GameRuns.hurtAlly(sub, d_1)
		L_Fx.fxe("hurt", sub, {"crit": 1.0})
		L_GamePlayer.tally("edictSaved")
		J.fcall(L_GameRuns.log_, [(((((J.s((sub.get("nick") if sub is Dictionary else J.g(sub, "nick"))) + " steps under the Edict of Ash for ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " and takes ") + J.s(d_1)) + "."), "ok"])
		if J.le((sub.get("hp") if sub is Dictionary else J.g(sub, "hp")), 0.0):
			J.fcall(L_GameRuns.log_, [(J.s((sub.get("nick") if sub is Dictionary else J.g(sub, "nick"))) + " is down."), "bad"])
			pass
		return null
		pass
	if m is Dictionary: m["hp"] = 0.0
	else: J.sk(m, "hp", 0.0)
	L_Fx.fxe("death", m)
	J.fcall(L_GameRuns.log_, [(("The Edict of Ash is carried out: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " is executed."), "bad"])

static func mirrorLands(e = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var id = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastSk")
	var foes = L_GameRuns.liveFoes()
	if not (id is Array or id is Dictionary or (id and id == id)):
		var d = J.m_round(((J.n(L_GamePlayer.pMax()) * 0.45) * J.n(L_GameData.enrage(e))))
		L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": "decree"}
		L_GameRuns.hurtAlly(P_, d)
		L_GameRuns.BLOW = null
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " has nothing of yours to copy and speaks a Royal Decree for ") + J.s(d)) + "."), "bad"])
		return null
		pass
	var nm = J.g(J.gi(L_GameSkillsMarket.SKILL, id), "name")
	if (id is String and id == "mend"):
		var _f1 = func(o = null):
			if o is Dictionary: o["hp"] = J.m_min_v([(o.get("maxHp") if o is Dictionary else J.g(o, "maxHp")), J.add((o.get("hp") if o is Dictionary else J.g(o, "hp")), J.m_round(((J.n((o.get("maxHp") if o is Dictionary else J.g(o, "maxHp"))) * 0.15) * J.n(L_GameGateRules.blightK(o)))))])
			else: J.sk(o, "hp", J.m_min_v([(o.get("maxHp") if o is Dictionary else J.g(o, "maxHp")), J.add((o.get("hp") if o is Dictionary else J.g(o, "hp")), J.m_round(((J.n((o.get("maxHp") if o is Dictionary else J.g(o, "maxHp"))) * 0.15) * J.n(L_GameGateRules.blightK(o)))))]))
		J.mc_forEach(foes, _f1)
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns your ") + J.s(nm)) + " to its own: every foe mends."), "bad"])
		pass
	else:
		if (id is String and id == "curse"):
			L_GameGateRules.addSt(P_, "sundered", 2.0)
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns your ") + J.s(nm)) + " on you: you are Sundered."), "bad"])
			pass
		else:
			if (id is String and id == "frenzy"):
				var _f2 = func(o_1 = null):
					return L_GameGateRules.addSt(o_1, "hasted", 2.0)
				J.mc_forEach(foes, _f2)
				J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns your ") + J.s(nm)) + " to its court: every foe is Hasted."), "bad"])
				pass
			else:
				var d_1 = J.m_round(((J.n(L_GamePlayer.pMax()) * J.n(BK_MIRROR)) * J.n(L_GameData.enrage(e))))
				L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": "mirror"}
				L_GameRuns.hurtAlly(P_, d_1, "shad")
				L_GameRuns.BLOW = null
				L_Fx.fxe("hurt", P_, {"crit": 1.0})
				J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns your ") + J.s(nm)) + " back on you for ") + J.s(d_1)) + "."), "bad"])
				pass

static func bossHurt(e = null, d = null, ty = null):
	bossHurt2(e, d, ty)
	L_GameRift.guardHurt(e, d, ty)
	var _f1 = func(o = null):
		return J.gt((o.get("shield") if o is Dictionary else J.g(o, "shield")), 0.0)
	if ((((J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "watch") and J.gt(d, 0.0)) and (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) and J.gt((L_GameRuns.HITTER.get("hp") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "hp")), 0.0)) and J.mc_some(L_GameRuns.liveFoes(), _f1)):
		var t = J.m_max_v([1.0, J.m_round((J.n(d) * J.n(BK_REFLECT)))])
		var h = L_GameRuns.HITTER
		L_GameRuns.HITTER = null
		L_GameRuns.hurtAlly(h, t, "phys")
		L_GameRuns.HITTER = h
		pass

static func bossRoomTurn():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(e = null):
		return (e.get("twist") if e is Dictionary else J.g(e, "twist"))
	var B = J.mc_filter(L_GameRuns.liveFoes(), _f1)
	for b in J.iter(L_GameRuns.liveFoes()):
		if (J.t((b.get("boss") if b is Dictionary else J.g(b, "boss"))) and J.t((b.get("kit") if b is Dictionary else J.g(b, "kit")))):
			bossRoomTurn2(b)
			pass
		pass
	for b_1 in J.iter(B):
		if (J.eq((b_1.get("twist") if b_1 is Dictionary else J.g(b_1, "twist")), "choir") and J.gt((r.get("silence") if r is Dictionary else J.g(r, "silence")), 0.0)):
			var _f2 = func(o = null):
				if (not J.eq(o, b_1)):
					L_GameGateRules.addSt(o, "hasted", 1.0)
					pass
			J.mc_forEach(L_GameRuns.liveFoes(), _f2)
			pass
		if J.eq((b_1.get("twist") if b_1 is Dictionary else J.g(b_1, "twist")), "bloom"):
			var _f3 = func(m = null):
				return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), "Thorn Troll")
			var th = J.mc_find(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), _f3)
			if (th is Array or th is Dictionary or (th and th == th)):
				for s in J.iter(seedlings(b_1)):
					if ((J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))) - J.n((s.get("seed") if s is Dictionary else J.g(s, "seed")))) >= 2.0):
						var k = J.div(J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))), J.n((s.get("maxHp") if s is Dictionary else J.g(s, "maxHp"))))
						if s is Dictionary: s["maxHp"] = J.m_round(J.div((J.n((s.get("maxHp") if s is Dictionary else J.g(s, "maxHp"))) * J.n((th[2] if th is Array and th.size() > 2 else J.gi(th, 2.0)))), J.n(((s.get("hf") if s is Dictionary else J.g(s, "hf")) if J.t((s.get("hf") if s is Dictionary else J.g(s, "hf"))) else 1.0))))
						else: J.sk(s, "maxHp", J.m_round(J.div((J.n((s.get("maxHp") if s is Dictionary else J.g(s, "maxHp"))) * J.n((th[2] if th is Array and th.size() > 2 else J.gi(th, 2.0)))), J.n(((s.get("hf") if s is Dictionary else J.g(s, "hf")) if J.t((s.get("hf") if s is Dictionary else J.g(s, "hf"))) else 1.0)))))
						if s is Dictionary: s["hp"] = J.m_max_v([1.0, J.m_round((J.n((s.get("maxHp") if s is Dictionary else J.g(s, "maxHp"))) * J.n(k)))])
						else: J.sk(s, "hp", J.m_max_v([1.0, J.m_round((J.n((s.get("maxHp") if s is Dictionary else J.g(s, "maxHp"))) * J.n(k)))]))
						if s is Dictionary: s["atk"] = J.m_max_v([1.0, J.m_round(J.div((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n((th[3] if th is Array and th.size() > 3 else J.gi(th, 3.0)))), J.n(((s.get("af") if s is Dictionary else J.g(s, "af")) if J.t((s.get("af") if s is Dictionary else J.g(s, "af"))) else 1.0))))])
						else: J.sk(s, "atk", J.m_max_v([1.0, J.m_round(J.div((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n((th[3] if th is Array and th.size() > 3 else J.gi(th, 3.0)))), J.n(((s.get("af") if s is Dictionary else J.g(s, "af")) if J.t((s.get("af") if s is Dictionary else J.g(s, "af"))) else 1.0))))]))
						if s is Dictionary: s["name"] = (((J.s(J.gi(J.mc_split((s.get("name") if s is Dictionary else J.g(s, "name")), " "), 0.0)) + " ") if J.t((s.get("elite") if s is Dictionary else J.g(s, "elite"))) else "") + J.s((th[0] if th is Array and th.size() > 0 else J.gi(th, 0.0))))
						else: J.sk(s, "name", (((J.s(J.gi(J.mc_split((s.get("name") if s is Dictionary else J.g(s, "name")), " "), 0.0)) + " ") if J.t((s.get("elite") if s is Dictionary else J.g(s, "elite"))) else "") + J.s((th[0] if th is Array and th.size() > 0 else J.gi(th, 0.0)))))
						if s is Dictionary: s["base"] = (th[0] if th is Array and th.size() > 0 else J.gi(th, 0.0))
						else: J.sk(s, "base", (th[0] if th is Array and th.size() > 0 else J.gi(th, 0.0)))
						if s is Dictionary: s["role"] = (th[1] if th is Array and th.size() > 1 else J.gi(th, 1.0))
						else: J.sk(s, "role", (th[1] if th is Array and th.size() > 1 else J.gi(th, 1.0)))
						if s is Dictionary: s["hf"] = (th[2] if th is Array and th.size() > 2 else J.gi(th, 2.0))
						else: J.sk(s, "hf", (th[2] if th is Array and th.size() > 2 else J.gi(th, 2.0)))
						if s is Dictionary: s["af"] = (th[3] if th is Array and th.size() > 3 else J.gi(th, 3.0))
						else: J.sk(s, "af", (th[3] if th is Array and th.size() > 3 else J.gi(th, 3.0)))
						J.del(s, "seed")
						J.del(s, "it")
						J.del(s, "it2")
						J.fcall(L_GameRuns.log_, [(J.s((s.get("name") if s is Dictionary else J.g(s, "name"))) + " matures out of the soil."), "bad"])
						pass
					pass
				pass
			pass
		pass

static func bossEndTurn():
	L_GameRift.guardEndTurn()
	if J.t(hazardOn("roots")):
		var _f1 = func(m = null):
			if (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) and J.eq(L_GameGateRules.rowOf(m), "b")):
				L_GameRuns.hurtAlly(m, J.m_max_v([1.0, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(BK_ROOTS)))]), "rot")
				if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
					J.fcall(L_GameRuns.log_, [(J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " is dragged under by the roots."), "bad"])
					pass
				pass
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		pass

static func rivalKitMove():
	var _t1 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "stash") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var st = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else [])
	if not J.t((float(st.size()) if st is Array else J.length_(st))):
		return null
		pass
	var n = {}
	var _f2 = func(b = null):
		J.si(n, (b.get("role") if b is Dictionary else J.g(b, "role")), J.add((J.gi(n, (b.get("role") if b is Dictionary else J.g(b, "role"))) if J.t(J.gi(n, (b.get("role") if b is Dictionary else J.g(b, "role")))) else 0.0), 1.0))
	J.mc_forEach(st, _f2)
	var _f3 = func(a = null, k = null):
		return (k if J.gt((J.gi(n, k) if J.t(J.gi(n, k)) else 0.0), (J.gi(n, a) if J.t(J.gi(n, a)) else 0.0)) else a)
	return J.mc_reduce(["vanguard", "striker", "mender", "reaper"], _f3, "vanguard")

static func rivalKitName():
	var k = rivalKitMove()
	return (J.g(J.gi(L_GameGateRules.BOSS_ABIL, J.gi(RIVAL_MOVE, k)), "name") if (k is Array or k is Dictionary or (k and k == k)) else "")

static func bossKitTxt(name = null):
	var K = J.gi(BOSS_KIT, name)
	if not (K is Array or K is Dictionary or (K and K == K)):
		return ""
		pass
	if J.t((K.get("phases") if K is Dictionary else J.g(K, "phases"))):
		return L_GameAbbey.hungerKitTxt()
		pass
	var _f1 = func(m = null):
		return J.g(J.gi(L_GameGateRules.BOSS_ABIL, m), "name")
	var P_ = [J.mc_join(J.mc_map((K.get("moves") if K is Dictionary else J.g(K, "moves")), _f1), " · ")]
	if J.t((K.get("twist") if K is Dictionary else J.g(K, "twist"))):
		J.mc_push(P_, ("Second phase: " + J.s(J.g(J.gi(TWISTS, (K.get("twist") if K is Dictionary else J.g(K, "twist"))), "name"))), J.g(J.gi(TWISTS, (K.get("twist") if K is Dictionary else J.g(K, "twist"))), "desc"))
		pass
	if J.t((K.get("half") if K is Dictionary else J.g(K, "half"))):
		J.mc_push(P_, ("At half HP: " + J.s(J.g(J.gi(HALVES, (K.get("half") if K is Dictionary else J.g(K, "half"))), "name"))), J.g(J.gi(HALVES, (K.get("half") if K is Dictionary else J.g(K, "half"))), "desc"))
		pass
	if J.t((K.get("hazard") if K is Dictionary else J.g(K, "hazard"))):
		J.mc_push(P_, ("Hazard: " + J.s(J.g(J.gi(HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "name"))), J.g(J.gi(HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "desc"))
		pass
	return J.mc_join(P_, ". ")

static func bossRotChip(e = null):
	if (not J.t((e.get("kit") if e is Dictionary else J.g(e, "kit"))) or J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		return ""
		pass
	var kl = L_GameGateRules.knowLv(e)
	var h = ""
	var _f1 = func(m = null):
		return J.g(J.gi(L_GameGateRules.BOSS_ABIL, m), "name")
	var L_ = J.mc_map(bossNext(e), _f1)
	h = (J.s(h) + ((((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (e.get("abil") if e is Dictionary else J.g(e, "abil"))), "desc"))) + (((" Its rotation: " + J.mc_join(L_, " → ")) + ".") if J.ge(kl, 2.0) else "")) + "\">Next: ") + J.s((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))) + ((" → " + J.s((L_[1] if L_ is Array and L_.size() > 1 else J.gi(L_, 1.0)))) if (J.ge(kl, 2.0) and J.t((L_[1] if L_ is Array and L_.size() > 1 else J.gi(L_, 1.0)))) else "")) + "</span>"))
	var K = J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))
	if ((K is Array or K is Dictionary or (K and K == K)) and J.t((K.get("hazard") if K is Dictionary else J.g(K, "hazard")))):
		h = (J.s(h) + ((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g(J.gi(HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "desc"))) + "\">Hazard: ") + J.s(J.g(J.gi(HAZARDS, (K.get("hazard") if K is Dictionary else J.g(K, "hazard"))), "name"))) + "</span>"))
		pass
	if J.t((e.get("twist") if e is Dictionary else J.g(e, "twist"))):
		h = (J.s(h) + ((((" &middot; <span class=\"phase-t\" title=\"" + J.s(J.g(J.gi(TWISTS, (e.get("twist") if e is Dictionary else J.g(e, "twist"))), "desc"))) + "\">") + J.s(J.g(J.gi(TWISTS, (e.get("twist") if e is Dictionary else J.g(e, "twist"))), "name"))) + "</span>"))
		pass
	return J.add(h, bossChip2(e))

static func wardenKit(f = null):
	var i = J.mod((J.div(J.n(f), 10.0) - 1.0), (float(L_GameData.TW_BOSS.size()) if L_GameData.TW_BOSS is Array else J.length_(L_GameData.TW_BOSS)))
	var g = J.gi(L_GameGateRules.GATE_ABIL, J.mod(i, (float(L_GameGateRules.GATE_ABIL.size()) if L_GameGateRules.GATE_ABIL is Array else J.length_(L_GameGateRules.GATE_ABIL))))
	if J.gt(f, 100.0):
		var h = J.m_floor(J.div(J.n(f), 10.0))
		return [J.gi(WARDEN_SIG, J.mod(h, 9.0)), g, J.gi(WARDEN_SIG, J.mod(J.add(h, 4.0), 9.0))]
		pass
	return ([J.gi(WARDEN_SIG, i), g] if J.lt(i, 9.0) else J.mc_concat(WARDEN_SIG, ["otherhalf"]))

static func giveMasterKit(e = null):
	if not (BOSS_KITS_ON is Array or BOSS_KITS_ON is Dictionary or (BOSS_KITS_ON and BOSS_KITS_ON == BOSS_KITS_ON)):
		return e
		pass
	var K = J.gi(BOSS_KIT, (e.get("base") if e is Dictionary else J.g(e, "base")))
	if not (K is Array or K is Dictionary or (K and K == K)):
		return e
		pass
	giveKit(e)
	if J.t((K.get("imm") if K is Dictionary else J.g(K, "imm"))):
		if e is Dictionary: e["imm"] = (K.get("imm") if K is Dictionary else J.g(K, "imm"))
		else: J.sk(e, "imm", (K.get("imm") if K is Dictionary else J.g(K, "imm")))
		pass
	if J.t((K.get("tide") if K is Dictionary else J.g(K, "tide"))):
		if e is Dictionary: e["tide"] = 0.0
		else: J.sk(e, "tide", 0.0)
		pass
	if J.t((K.get("noPoison") if K is Dictionary else J.g(K, "noPoison"))):
		if e is Dictionary: e["noPoison"] = 1.0
		else: J.sk(e, "noPoison", 1.0)
		pass
	return e

static func mites(e = null):
	var _f1 = func(o = null):
		return ((o.get("mite") if o is Dictionary else J.g(o, "mite")) if J.t((not J.eq(o, e))) else (not J.eq(o, e)))
	return J.mc_filter(L_GameRuns.liveFoes(), _f1)

static func sigOf(e = null):
	var _f1 = func(m = null):
		var _t2 = J.mc_includes(WARDEN_SIG, m)
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (m is String and m == "otherhalf"))
	return (J.mc_filter((e.get("kit") if e is Dictionary else J.g(e, "kit")), _f1) if (J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.t((e.get("kit") if e is Dictionary else J.g(e, "kit")))) else [])

static func halfOn(e = null, h = null):
	return J.eq((e.get("half") if e is Dictionary else J.g(e, "half")), h)

static func fireKitMove2(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var foes = L_GameRuns.liveFoes()
	if (J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.mc_includes(J.mc_concat(WARDEN_SIG, ["otherhalf"]), mv)):
		if e is Dictionary: e["sigU"] = 1.0
		else: J.sk(e, "sigU", 1.0)
		pass
	if (mv is String and mv == "brood"):
		var got = []
		var i = 0.0
		var _first1 = true
		while true:
			if not _first1:
				i = J.n(i) + 1.0
				pass
			_first1 = false
			if not (J.lt(i, 2.0)):
				break
			var a = L_GameGateRules.summonAdd(e, "Marrow Mite", "striker")
			if (a is Array or a is Dictionary or (a and a == a)):
				if a is Dictionary: a["mite"] = 1.0
				else: J.sk(a, "mite", 1.0)
				J.mc_push(got, a)
				pass
			pass
		var _f2 = func(x = null):
			return (x.get("name") if x is Dictionary else J.g(x, "name"))
		J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " broods: ") + J.mc_join(J.mc_map(got, _f2), " and ")) + " crawl out.") if J.t((float(got.size()) if got is Array else J.length_(got))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " broods, but nothing more hatches.")), "bad"])
		pass
	else:
		if (mv is String and mv == "plague"):
			var tot = [null]
			tot[0] = 0.0
			var _f3 = func(a_1 = null):
				var d = J.fcall(L_GameRuns.hit, [(J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.5)])
				tot[0] = J.add(tot[0], L_GameRuns.hurtAlly(a_1, d, "rot"))
				L_GameGateRules.addDot(a_1, "poison", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.15), 2.0)
				if (J.le((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0) and (not J.eq((a_1.get("id") if a_1 is Dictionary else J.g(a_1, "id")), "p"))):
					J.fcall(L_GameRuns.log_, [(J.s((a_1.get("nick") if a_1 is Dictionary else J.g(a_1, "nick"))) + " is down."), "bad"])
					pass
			J.mc_forEach(J.mc_filter(L_GameRuns.allies(), J.fv(hittable)), _f3)
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " breathes plague over your side for ") + J.s(tot[0])) + "."), "bad"])
			pass
		else:
			if (mv is String and mv == "feed"):
				var s = J.gi(mites(e), 0.0)
				if (s is Array or s is Dictionary or (s and s == s)):
					var _f4 = func(o = null):
						return (not J.eq(o, s))
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f4))
					var h = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.08) * J.n(L_GameGateRules.blightK(e))))])
					var _o5 = e
					var _t6 = J.add((_o5.get("hp") if _o5 is Dictionary else J.g(_o5, "hp")), h)
					if _o5 is Dictionary: _o5["hp"] = _t6
					else: J.sk(_o5, "hp", _t6)
					J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " eats ") + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + " and mends ") + J.s(h)) + "."), "bad"])
					pass
				pass
			else:
				if (mv is String and mv == "drown"):
					var _t7 = strongestMinion()
					var t = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else P_)
					var d_1 = bossHit(e, t, 1.5, "frost", mv)
					J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " drowns ") + J.s(("you" if J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "p") else L_GameRuns.nameOf(t)))) + " for ") + J.s(d_1)) + "."), "bad"])
					pass
				else:
					if (mv is String and mv == "litany"):
						var h_1 = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * (0.02 + (0.02 * J.n(((e.get("tide") if e is Dictionary else J.g(e, "tide")) if J.t((e.get("tide") if e is Dictionary else J.g(e, "tide"))) else 0.0))))) * J.n(L_GameGateRules.blightK(e))))])
						var _o8 = e
						var _t9 = J.add((_o8.get("hp") if _o8 is Dictionary else J.g(_o8, "hp")), h_1)
						if _o8 is Dictionary: _o8["hp"] = _t9
						else: J.sk(_o8, "hp", _t9)
						J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " chants a Litany and mends ") + J.s(h_1)) + "."), "bad"])
						pass
					else:
						if (mv is String and mv == "breath"):
							var tot_1 = [null]
							tot_1[0] = 0.0
							var _f10 = func(a_2 = null):
								var _t11 = hittable(a_2)
								return (J.eq(L_GameGateRules.rowOf(a_2), "f") if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
							var _f12 = func(a_3 = null):
								tot_1[0] = J.add(tot_1[0], bossHit(e, a_3, 1.2, "fire", mv))
							J.mc_forEach(J.mc_filter(L_GameRuns.allies(), _f10), _f12)
							J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " breathes fire down your front row for ") + J.s(tot_1[0])) + "."), "bad"])
							pass
						else:
							if (mv is String and mv == "molten"):
								if e is Dictionary: e["molten"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
								else: J.sk(e, "molten", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
								J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s scales run molten."), "bad"])
								pass
							else:
								if (mv is String and mv == "tail"):
									var tot_2 = [null]
									tot_2[0] = 0.0
									var _f13 = func(a_4 = null):
										var _t14 = hittable(a_4)
										return (J.eq(L_GameGateRules.rowOf(a_4), "b") if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
									var _f15 = func(a_5 = null):
										tot_2[0] = J.add(tot_2[0], bossHit(e, a_5, 0.8, "phys", mv))
									J.mc_forEach(J.mc_filter(L_GameRuns.allies(), _f13), _f15)
									J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sweeps your back row with its tail for ") + J.s(tot_2[0])) + "."), "bad"])
									pass
								else:
									if (mv is String and mv == "verse"):
										if r is Dictionary: r["silence"] = L_GamePantheon.silenceT(3.0)
										else: J.sk(r, "silence", L_GamePantheon.silenceT(3.0))
										if e is Dictionary: e["verses"] = J.add(((e.get("verses") if e is Dictionary else J.g(e, "verses")) if J.t((e.get("verses") if e is Dictionary else J.g(e, "verses"))) else 0.0), 1.0)
										else: J.sk(e, "verses", J.add(((e.get("verses") if e is Dictionary else J.g(e, "verses")) if J.t((e.get("verses") if e is Dictionary else J.g(e, "verses"))) else 0.0), 1.0))
										J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sings a Verse of Binding. Your skills are silenced for 2 turns."), "bad"])
										pass
									else:
										if (mv is String and mv == "crescendo"):
											var d_2 = J.m_round((J.n(L_GamePlayer.pMax()) * (0.08 + (0.04 * J.n(((e.get("verses") if e is Dictionary else J.g(e, "verses")) if J.t((e.get("verses") if e is Dictionary else J.g(e, "verses"))) else 0.0))))))
											L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv}
											L_GameRuns.hurtAlly(P_, d_2, "shad")
											L_GameRuns.BLOW = null
											L_Fx.fxe("hurt", P_, {"crit": 1.0})
											J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " swells into a Crescendo for ") + J.s(d_2)) + "."), "bad"])
											pass
										else:
											if (mv is String and mv == "echoes"):
												var got_1 = []
												var i_1 = 0.0
												var _first16 = true
												while true:
													if not _first16:
														i_1 = J.n(i_1) + 1.0
														pass
													_first16 = false
													if not (J.lt(i_1, 2.0)):
														break
													var a_6 = L_GameGateRules.summonAdd(e, "Hollow Chorister", "striker")
													if (a_6 is Array or a_6 is Dictionary or (a_6 and a_6 == a_6)):
														J.mc_push(got_1, a_6)
														pass
													pass
												var _f17 = func(x_1 = null):
													return (x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name"))
												J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " echoes: ") + J.mc_join(J.mc_map(got_1, _f17), " and ")) + " join the song.") if J.t((float(got_1.size()) if got_1 is Array else J.length_(got_1))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " echoes, but no voice answers.")), "bad"])
												pass
											else:
												if (mv is String and mv == "spread"):
													var _f18 = func(a_7 = null, b = null):
														return (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) - J.n((a_7.get("atk") if a_7 is Dictionary else J.g(a_7, "atk"))))
													var L_ = J.mc_slice(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(hittable)), _f18), 0.0, 2.0)
													var _f19 = func(m = null):
														if m is Dictionary: m["root"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
														else: J.sk(m, "root", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
													J.mc_forEach(L_, _f19)
													var _f20 = func(m_1 = null):
														return (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))
													J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " spreads its roots: ") + J.mc_join(J.mc_map(L_, _f20), " and ")) + " are rooted for 2 turns.") if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " spreads its roots, but no minion stands.")), "bad"])
													pass
												else:
													if (mv is String and mv == "heartwood"):
														if e is Dictionary: e["hw"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
														else: J.sk(e, "hw", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
														J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " hardens into heartwood."), "bad"])
														pass
													else:
														if (mv is String and mv == "unwrite"):
															var m_2 = strongestMinion()
															if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)):
																if m_2 is Dictionary: m_2["unw"] = 1.0
																else: J.sk(m_2, "unw", 1.0)
																J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " unwrites ") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + ": it forgets its traits for this fight."), "bad"])
																pass
															else:
																J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reaches for a name to unwrite, but finds none."), "ok"])
																pass
															pass
														else:
															if (mv is String and mv == "nothing"):
																var d_3 = J.m_round(((J.n(L_GamePlayer.pMax()) * 0.4) * J.n(L_GameData.enrage(e))))
																L_GameRuns.BLOW = {"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv}
																L_GameRuns.hurtAlly(P_, d_3, "shad")
																L_GameRuns.BLOW = null
																L_Fx.fxe("hurt", P_, {"crit": 1.0})
																J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " speaks the Decree of Nothing for ") + J.s(d_3)) + "."), "bad"])
																pass
															else:
																if (mv is String and mv == "heads"):
																	var tot_3 = 0.0
																	var i_2 = 0.0
																	var _first21 = true
																	while true:
																		if not _first21:
																			i_2 = J.n(i_2) + 1.0
																			pass
																		_first21 = false
																		if not (J.lt(i_2, 3.0)):
																			break
																		var L__1 = J.mc_filter(L_GameRuns.allies(), J.fv(hittable))
																		if not J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))):
																			break
																			pass
																		tot_3 = J.add(tot_3, bossHit(e, L_GameData.pick(L__1), 0.5, L_GameData.foeHitType(e), mv))
																		pass
																	J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bites with all three heads for ") + J.s(tot_3)) + "."), "bad"])
																	pass
																else:
																	if (mv is String and mv == "moth"):
																		var _f22 = func(x_2 = null):
																			var _t23 = hittable(x_2)
																			return (J.eq(L_GameGateRules.rowOf(x_2), "b") if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23)
																		var _f24 = func(a_8 = null, b_1 = null):
																			return (J.n((b_1.get("maxHp") if b_1 is Dictionary else J.g(b_1, "maxHp"))) - J.n((a_8.get("maxHp") if a_8 is Dictionary else J.g(a_8, "maxHp"))))
																		var m_3 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f22), _f24), 0.0)
																		if (m_3 is Array or m_3 is Dictionary or (m_3 and m_3 == m_3)):
																			if ((m_3.get("prow") if m_3 is Dictionary else J.g(m_3, "prow")) == null):
																				if m_3 is Dictionary: m_3["prow"] = ((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row")) if J.t((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row"))) else "")
																				else: J.sk(m_3, "prow", ((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row")) if J.t((m_3.get("row") if m_3 is Dictionary else J.g(m_3, "row"))) else ""))
																				pass
																			if m_3 is Dictionary: m_3["row"] = "f"
																			else: J.sk(m_3, "row", "f")
																			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s Moth Light draws ") + J.s((m_3.get("nick") if m_3 is Dictionary else J.g(m_3, "nick")))) + " into your front row."), "bad"])
																			pass
																		else:
																			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s Moth Light finds no one behind."), "ok"])
																			pass
																		pass
																	else:
																		if (mv is String and mv == "confess"):
																			if r is Dictionary: r["conf"] = 1.0
																			else: J.sk(r, "conf", 1.0)
																			J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " demands a Confession: you take 25% more damage until you raise Bone Ward."), "bad"])
																			pass
																		else:
																			if (mv is String and mv == "cloud"):
																				if r is Dictionary: r["cloud"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
																				else: J.sk(r, "cloud", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
																				J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " looses a Swarm Cloud: your minions will miss one hit in five for 2 turns."), "bad"])
																				pass
																			else:
																				if (mv is String and mv == "dirge"):
																					if r is Dictionary: r["dirge"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
																					else: J.sk(r, "dirge", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
																					J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sings a Dirge: your side's wounds bleed twice as fast for 2 turns."), "bad"])
																					pass
																				else:
																					if (mv is String and mv == "chain"):
																						var m_4 = strongestMinion()
																						if (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)):
																							if e is Dictionary: e["chainT"] = L_GameRuns.fxKey(m_4)
																							else: J.sk(e, "chainT", L_GameRuns.fxKey(m_4))
																							J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " chains ") + J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick")))) + " to itself."), "bad"])
																							pass
																						pass
																					else:
																						if (mv is String and mv == "block"):
																							blockLands(e)
																							pass
																						else:
																							if (mv is String and mv == "bargain"):
																								if e is Dictionary: e["barg"] = 1.0
																								else: J.sk(e, "barg", 1.0)
																								J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " strikes an Infernal Bargain: it mends every turn frost does not touch it."), "bad"])
																								pass
																							else:
																								if (mv is String and mv == "halo"):
																									if e is Dictionary: e["halo"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
																									else: J.sk(e, "halo", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
																									J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " raises a Halo: for 2 turns your skills burn you too."), "bad"])
																									pass
																								else:
																									if (mv is String and mv == "otherhalf"):
																										var n = ((r.get("souls") if r is Dictionary else J.g(r, "souls")) if J.t((r.get("souls") if r is Dictionary else J.g(r, "souls"))) else 0.0)
																										if r is Dictionary: r["souls"] = 0.0
																										else: J.sk(r, "souls", 0.0)
																										var h_2 = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * 0.05) * J.n(n)))])
																										var _o25 = e
																										var _t26 = J.add((_o25.get("hp") if _o25 is Dictionary else J.g(_o25, "hp")), h_2)
																										if _o25 is Dictionary: _o25["hp"] = _t26
																										else: J.sk(_o25, "hp", _t26)
																										J.fcall(L_GameRuns.log_, [((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " takes the Other Half: ") + J.s(n)) + " Souls, and mends ") + J.s(h_2)) + ".") if (n is Array or n is Dictionary or (n and n == n)) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reaches for your Souls, but you hold none.")), "bad"])
																										pass
																									else:
																										return L_GameAbbey.fireKitMove3(e, mv)
																										pass
	return true

static func blockTarget(e = null):
	var _f1 = func(a = null, b = null):
		return (J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
	var m = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(hittable)), _f1), 0.0)
	if e is Dictionary: e["blockT"] = (L_GameRuns.fxKey(m) if (m is Array or m is Dictionary or (m and m == m)) else null)
	else: J.sk(e, "blockT", (L_GameRuns.fxKey(m) if (m is Array or m is Dictionary or (m and m == m)) else null))
	return m

static func blockLands(e = null):
	var _f1 = func(x = null):
		var _t2 = J.eq(L_GameRuns.fxKey(x), (e.get("blockT") if e is Dictionary else J.g(e, "blockT")))
		return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	J.del(e, "blockT")
	if not (m is Array or m is Dictionary or (m and m == m)):
		J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s axe falls on an empty block."), "ok"])
		return null
		pass
	if J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), (J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.4)):
		if m is Dictionary: m["hp"] = 0.0
		else: J.sk(m, "hp", 0.0)
		L_Fx.fxe("death", m)
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " brings the axe down: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " is executed."), "bad"])
		return null
		pass
	var d = bossHit(e, m, 1.5, "phys", "block")
	J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s axe bites ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " for ") + J.s(d)) + "."), "bad"])

static func bossTaken(e = null, d = null):
	if J.gt((e.get("hw") if e is Dictionary else J.g(e, "hw")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")):
		d = J.m_round((J.n(d) * 0.5))
		pass
	return L_GameAbbey.hungerTaken(e, L_GameSiege2.absolveDr(e, d))

static func bossHurt2(e = null, d = null, ty = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (ty is String and ty == "frost"):
		if e is Dictionary: e["frostT"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
		else: J.sk(e, "frostT", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
		pass
	L_GameAbbey.hungerHurt(e, d, ty)
	if (((((J.gt((e.get("molten") if e is Dictionary else J.g(e, "molten")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) and J.gt(d, 0.0)) and (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) and (not J.eq((L_GameRuns.HITTER.get("id") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "id")), "p"))) and J.t(J.gi(L_GameGateRules.MELEE, (L_GameRuns.HITTER.get("role") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "role"))))) and J.gt((L_GameRuns.HITTER.get("hp") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "hp")), 0.0)):
		var h = L_GameRuns.HITTER
		L_GameRuns.HITTER = null
		L_GameRuns.hurtAlly(h, J.m_max_v([1.0, J.m_round((J.n(d) * J.n(BK_MOLTEN)))]), "fire")
		L_GameRuns.HITTER = h
		pass
	if ((J.gt((e.get("halo") if e is Dictionary else J.g(e, "halo")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) and J.gt(d, 0.0)) and (L_GameRuns.SKILLHIT is Array or L_GameRuns.SKILLHIT is Dictionary or (L_GameRuns.SKILLHIT and L_GameRuns.SKILLHIT == L_GameRuns.SKILLHIT))):
		var s = L_GameRuns.SKILLHIT
		L_GameRuns.SKILLHIT = null
		L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), J.m_max_v([1.0, J.m_round((J.n(d) * J.n(BK_HALO)))]), "fire")
		L_GameRuns.SKILLHIT = s
		pass
	if (J.t((e.get("chainT") if e is Dictionary else J.g(e, "chainT"))) and J.gt(d, 0.0)):
		var _f1 = func(x = null):
			var _t2 = J.eq(L_GameRuns.fxKey(x), (e.get("chainT") if e is Dictionary else J.g(e, "chainT")))
			return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		if (m is Array or m is Dictionary or (m and m == m)):
			L_GameRuns.hurtAlly(m, J.m_max_v([1.0, J.m_round((J.n(d) * J.n(BK_CHAIN)))]), "phys")
			if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				J.del(e, "chainT")
				J.fcall(L_GameRuns.log_, [(J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " falls under the chain."), "bad"])
				pass
			pass
		else:
			J.del(e, "chainT")
			pass
		pass

static func bossRoomTurn2(b = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var K = (J.gi(BOSS_KIT, (b.get("base") if b is Dictionary else J.g(b, "base"))) if J.t(J.gi(BOSS_KIT, (b.get("base") if b is Dictionary else J.g(b, "base")))) else {})
	if J.t((b.get("hunger") if b is Dictionary else J.g(b, "hunger"))):
		L_GameAbbey.hungerTurn(b)
		pass
	if ((((J.t((b.get("secret") if b is Dictionary else J.g(b, "secret"))) and J.t((b.get("kit") if b is Dictionary else J.g(b, "kit")))) and not J.t((b.get("half") if b is Dictionary else J.g(b, "half")))) and J.t((K.get("half") if K is Dictionary else J.g(K, "half")))) and J.le((b.get("hp") if b is Dictionary else J.g(b, "hp")), (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * 0.5))):
		if b is Dictionary: b["half"] = (K.get("half") if K is Dictionary else J.g(K, "half"))
		else: J.sk(b, "half", (K.get("half") if K is Dictionary else J.g(K, "half")))
		if J.eq((b.get("half") if b is Dictionary else J.g(b, "half")), "note"):
			if b is Dictionary: b["fast"] = J.add(((b.get("fast") if b is Dictionary else J.g(b, "fast")) if J.t((b.get("fast") if b is Dictionary else J.g(b, "fast"))) else 0.0), 1.0)
			else: J.sk(b, "fast", J.add(((b.get("fast") if b is Dictionary else J.g(b, "fast")) if J.t((b.get("fast") if b is Dictionary else J.g(b, "fast"))) else 0.0), 1.0))
			pass
		J.fcall(L_GameRuns.log_, [((((J.s((b.get("name") if b is Dictionary else J.g(b, "name"))) + " wakes its second rule: ") + J.s(J.g(J.gi(HALVES, (b.get("half") if b is Dictionary else J.g(b, "half"))), "name"))) + ". ") + J.s(J.g(J.gi(HALVES, (b.get("half") if b is Dictionary else J.g(b, "half"))), "desc"))), "bad"])
		J.fcall(L_Scenes.sfx, ["phase"])
		L_GamePlayer.moment(J.g(J.gi(HALVES, (b.get("half") if b is Dictionary else J.g(b, "half"))), "name"), "bad")
		pass
	if ((b.get("tide") if b is Dictionary else J.g(b, "tide")) != null):
		if J.gt((b.get("stun") if b is Dictionary else J.g(b, "stun")), 0.0):
			if b is Dictionary: b["tide"] = 0.0
			else: J.sk(b, "tide", 0.0)
			pass
		else:
			var _o1 = b
			var _t2 = J.add((_o1.get("tide") if _o1 is Dictionary else J.g(_o1, "tide")), (2.0 if J.t(halfOn(b, "under")) else 1.0))
			if _o1 is Dictionary: _o1["tide"] = _t2
			else: J.sk(_o1, "tide", _t2)
			if J.ge((b.get("tide") if b is Dictionary else J.g(b, "tide")), BK_TIDE):
				if b is Dictionary: b["tide"] = 0.0
				else: J.sk(b, "tide", 0.0)
				var tot = [null]
				tot[0] = 0.0
				var _f3 = func(a = null):
					var d = J.m_round((J.n((L_GamePlayer.pMax() if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) * J.n(BK_FLOOD)))
					L_GameRuns.BLOW = ({"n": (b.get("name") if b is Dictionary else J.g(b, "name")), "k": "sig", "mv": "drown"} if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p") else null)
					tot[0] = J.add(tot[0], L_GameRuns.hurtAlly(a, d, "frost"))
					L_GameRuns.BLOW = null
					if (J.le((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0) and (not J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"))):
						J.fcall(L_GameRuns.log_, [(J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " is down."), "bad"])
						pass
				J.mc_forEach(J.mc_filter(L_GameRuns.allies(), J.fv(hittable)), _f3)
				J.fcall(L_GameRuns.log_, [(("The tide floods the room: " + J.s(tot[0])) + " damage across your side."), "bad"])
				pass
			pass
		pass
	if J.t(halfOn(b, "wyrm")):
		var _f4 = func(a_1 = null):
			var _t5 = hittable(a_1)
			return (J.eq(L_GameGateRules.rowOf(a_1), "f") if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		var _f6 = func(a_2 = null):
			return L_GameGateRules.addDot(a_2, "burn", (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 0.2), 2.0)
		J.mc_forEach(J.mc_filter(L_GameRuns.allies(), _f4), _f6)
		pass
	if (J.t((K.get("regrow") if K is Dictionary else J.g(K, "regrow"))) and not (J.t((b.get("dots") if b is Dictionary else J.g(b, "dots"))) and (J.t(J.g((b.get("dots") if b is Dictionary else J.g(b, "dots")), "poison")) or J.t(J.g((b.get("dots") if b is Dictionary else J.g(b, "dots")), "blight"))))):
		var h = J.m_min_v([(J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp")))), J.m_round(((J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * J.n(BK_REGROW)) * (2.0 if J.t(halfOn(b, "deep")) else 1.0)))])
		if J.gt(h, 0.0):
			var _o7 = b
			var _t8 = J.add((_o7.get("hp") if _o7 is Dictionary else J.g(_o7, "hp")), h)
			if _o7 is Dictionary: _o7["hp"] = _t8
			else: J.sk(_o7, "hp", _t8)
			J.fcall(L_GameRuns.log_, [(((J.s((b.get("name") if b is Dictionary else J.g(b, "name"))) + " regrows ") + J.s(h)) + "."), "bad"])
			pass
		pass
	if (J.t((b.get("barg") if b is Dictionary else J.g(b, "barg"))) and not J.ge((b.get("frostT") if b is Dictionary else J.g(b, "frostT")), (J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))) - 1.0))):
		var h_1 = J.m_min_v([(J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp")))), J.m_round((J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * J.n(BK_BARGAIN)))])
		if J.gt(h_1, 0.0):
			var _o9 = b
			var _t10 = J.add((_o9.get("hp") if _o9 is Dictionary else J.g(_o9, "hp")), h_1)
			if _o9 is Dictionary: _o9["hp"] = _t10
			else: J.sk(_o9, "hp", _t10)
			J.fcall(L_GameRuns.log_, [(((J.s((b.get("name") if b is Dictionary else J.g(b, "name"))) + " takes its due and mends ") + J.s(h_1)) + "."), "bad"])
			pass
		pass

static func bossFoeDies(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t((e.get("mite") if e is Dictionary else J.g(e, "mite"))):
		var _f1 = func(a = null):
			return L_GameGateRules.addDot(a, "poison", (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * 0.3), 2.0)
		J.mc_forEach(J.mc_filter(L_GameRuns.allies(), J.fv(hittable)), _f1)
		J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " bursts into poison over your side."), "bad"])
		var _f2 = func(m = null):
			if J.t(halfOn(m, "swarm")):
				if m is Dictionary: m["atk"] = J.m_round((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * 1.05))
				else: J.sk(m, "atk", J.m_round((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * 1.05)))
				pass
		J.mc_forEach(L_GameRuns.liveFoes(), _f2)
		pass
	var _f3 = func(m_1 = null):
		return J.le((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0)
	if ((((((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and J.t((e.get("twist") if e is Dictionary else J.g(e, "twist")))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("tw") if e is Dictionary else J.g(e, "tw")))) and ((e.get("p2d") if e is Dictionary else J.g(e, "p2d")) != null)) and J.le(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)), (e.get("p2d") if e is Dictionary else J.g(e, "p2d")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))):
		L_GamePlayer.tally(("ub_" + J.s((e.get("rankI") if e is Dictionary else J.g(e, "rankI")))))
		pass
	if ((J.t((e.get("tw") if e is Dictionary else J.g(e, "tw"))) and J.t((e.get("sigU") if e is Dictionary else J.g(e, "sigU")))) and J.le((e.get("tw") if e is Dictionary else J.g(e, "tw")), 100.0)):
		L_GamePlayer.tally(("tf_" + J.s(J.mod((J.div(J.n((e.get("tw") if e is Dictionary else J.g(e, "tw"))), 10.0) - 1.0), (float(L_GameData.TW_BOSS.size()) if L_GameData.TW_BOSS is Array else J.length_(L_GameData.TW_BOSS))))))
		pass

static func bossChip2(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var h = ""
	if ((e.get("tide") if e is Dictionary else J.g(e, "tide")) != null):
		h = (J.s(h) + ((((((((" &middot; <span class=\"kit\" title=\"At " + J.s(BK_TIDE)) + " the room floods: ") + J.s(J.m_round((J.n(BK_FLOOD) * 100.0)))) + "% of max HP to each of yours. A freeze resets it.\">Tide ") + J.s((e.get("tide") if e is Dictionary else J.g(e, "tide")))) + "/") + J.s(BK_TIDE)) + "</span>"))
		pass
	if J.t((e.get("half") if e is Dictionary else J.g(e, "half"))):
		h = (J.s(h) + ((((" &middot; <span class=\"phase-t\" title=\"" + J.s(J.g(J.gi(HALVES, (e.get("half") if e is Dictionary else J.g(e, "half"))), "desc"))) + "\">") + J.s(J.g(J.gi(HALVES, (e.get("half") if e is Dictionary else J.g(e, "half"))), "name"))) + "</span>"))
		pass
	for _it1 in J.iter([["molten", "Molten"], ["hw", "Heartwood"], ["halo", "Halo"]]):
		var k = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var n = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		if J.gt(J.gi(e, k), (r.get("turn") if r is Dictionary else J.g(r, "turn"))):
			h = (J.s(h) + ((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, ("heartwood" if (k is String and k == "hw") else k)), "desc"))) + "\">") + J.s(n)) + "</span>"))
			pass
		pass
	if J.t((e.get("barg") if e is Dictionary else J.g(e, "barg"))):
		h = (J.s(h) + ((" &middot; <span class=\"kit\" title=\"" + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("bargain") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "bargain")), "desc"))) + "\">Bargain</span>"))
		pass
	if J.t((e.get("chainT") if e is Dictionary else J.g(e, "chainT"))):
		var _f2 = func(x = null):
			var _t3 = J.eq(L_GameRuns.fxKey(x), (e.get("chainT") if e is Dictionary else J.g(e, "chainT")))
			return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			h = (J.s(h) + ((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g((L_GameGateRules.BOSS_ABIL.get("chain") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "chain")), "desc"))) + "\">Chained to ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "</span>"))
			pass
		pass
	return J.add(h, L_GameAbbey.hungerChip(e))

