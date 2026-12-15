# Translated from src/game-rift.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameRift
extends RefCounted

static var SIGILS = null
static var SIGIL_IDS = null
static var SIGIL_MAX = null
static var SIGIL_AT = null
static var SIGIL_STEP = null
static var SIG_ARMOR = null
static var SIG_HEAL = null
static var SIG_REGEN = null
static var SIG_WOUND = null
static var SIG_RES = null
static var SIG_CRIT = null
static var SHARD_UNLOCK = null
static var GUARD_EVERY = null
static var GUARD_HP = null
static var SHARD_SIGIL = null
static var GUARDIANS = null
static var GUARD_BY = null
static var GUARD_MV = null
static var GUARD_SHRINK = null
static var GUARD_EDGE = null
static var GUARD_LITANY = null
static var GUARD_LITANY_MAX = null
static var GUARD_WIDEN = null
static var GUARD_WIDEN_MAX = null
static var GUARD_SWALLOW = null
static var GUARD_TALLY = null
static var GUARD_COUNT = null
static var RB_AT = null
static var RB_DROP = null
static var RB_OUT = null
static var RB_DMAX = null
static var RB_ATT_STEP = null
static var RB_ATT_COST = null
static var RB_DESC = null
static var RB_FIRST_CD = null
static var RB_BULW = null
static var RB_BULW_MAX = null
static var RB_LUNG = null
static var RB_WALK = null
static var RB_WARD = null
static var RB_WARD_MAX = null
static var RB_HEART = null
static var RB_POW = null
static var RB_IDS = null
static var WEEK_SHARD = null
static var RIFT_EV = null
static var TEAR_HP = null
static var TEAR_REW = null
static var FOLD_SKIP = null
static var MEM_DEV = null
static var RIFT_FRAGS = null
static var RIFT_EV_IDS = null

static func _top():
	SIGILS = J.data("game_rift", "SIGILS")
	SIGIL_IDS = J.call_static("Object", "keys", [SIGILS])
	SIGIL_MAX = 3.0
	SIGIL_AT = 5.0
	SIGIL_STEP = 5.0
	SIG_ARMOR = 1.25
	SIG_HEAL = 0.6
	SIG_REGEN = 0.7
	SIG_WOUND = 0.8
	SIG_RES = 0.3
	SIG_CRIT = 0.1
	SHARD_UNLOCK = 10.0
	GUARD_EVERY = 5.0
	GUARD_HP = 1.3
	SHARD_SIGIL = 1.0
	GUARDIANS = J.data("game_rift", "GUARDIANS")
	GUARD_BY = {}
	var _f1 = func(g = null):
		J.si(GUARD_BY, (g.get("name") if g is Dictionary else J.g(g, "name")), g)
		J.si(L_GameBossKits.BOSS_KIT, (g.get("name") if g is Dictionary else J.g(g, "name")), {"moves": (g.get("moves") if g is Dictionary else J.g(g, "moves")), "twist": (g.get("twist") if g is Dictionary else J.g(g, "twist")), "res": (g.get("res") if g is Dictionary else J.g(g, "res")), "hazard": (g.get("hazard") if g is Dictionary else J.g(g, "hazard"))})
		if J.t((g.get("hi") if g is Dictionary else J.g(g, "hi"))):
			J.si(L_GameFaithStory.BOSS_LINES, (g.get("name") if g is Dictionary else J.g(g, "name")), [(g.get("hi") if g is Dictionary else J.g(g, "hi")), (g.get("lo") if g is Dictionary else J.g(g, "lo"))])
			J.si(L_GamePhasesTown.PHASE_LINES, (g.get("name") if g is Dictionary else J.g(g, "name")), (g.get("ph") if g is Dictionary else J.g(g, "ph")))
			pass
	J.mc_forEach(GUARDIANS, _f1)
	J.call_static("Object", "assign", [L_GameGateRules.BOSS_ABIL, J.data("game_rift", "BOSS_ABIL+")])
	GUARD_MV = ["fold", "gateedge", "opendoor", "closedoor", "repeat", "delay", "hymnbrass", "brassbell", "widen", "swallow", "count", "tally"]
	J.call_static("Object", "assign", [L_GameBossKits.TWISTS, J.data("game_rift", "TWISTS+")])
	J.call_static("Object", "assign", [L_GameBossKits.HAZARDS, {"ringing": {"name": "Ringing", "desc": "Every third turn the bell silences your skills for a turn."}, "shrink": {"name": "The Rift shrinks", "desc": "You lose 2% of your max HP at the end of every turn."}}])
	GUARD_SHRINK = 0.02
	GUARD_EDGE = 1.1
	GUARD_LITANY = 0.06
	GUARD_LITANY_MAX = 0.3
	GUARD_WIDEN = 0.05
	GUARD_WIDEN_MAX = 0.5
	GUARD_SWALLOW = 0.08
	GUARD_TALLY = 0.04
	GUARD_COUNT = 3.0
	RB_AT = 10.0
	RB_DROP = 0.05
	RB_OUT = 0.3
	RB_DMAX = 100.0
	RB_ATT_STEP = 5.0
	RB_ATT_COST = 5.0
	RB_DESC = 0.005
	RB_FIRST_CD = 20.0
	RB_BULW = 0.005
	RB_BULW_MAX = 0.25
	RB_LUNG = 0.001
	RB_WALK = 0.01
	RB_WARD = 0.006
	RB_WARD_MAX = 0.3
	RB_HEART = 40.0
	var _f2 = func(d = null):
		return (("In the Rift: +0.5% damage per depth of the dive, up to " + J.s(J.m_round(J.div(J.n(d), 2.0)))) + "%.")
	var _f3 = func(d_1 = null):
		return (("Your first skill in each room costs no mana" + (" and starts no cooldown" if J.ge(d_1, RB_FIRST_CD) else "")) + ". Outside the Rift: one room in three.")
	var _f4 = func(d_2 = null):
		return (("Your minions take " + J.s(rbPct(J.m_min_v([RB_BULW_MAX, (J.n(d_2) * J.n(RB_BULW))])))) + "% less damage.")
	var _f5 = func(d_3 = null):
		return (("In the Rift: 0.1% of your max mana more each turn per depth of the dive, up to " + J.s(rbPct((J.n(d_3) * J.n(RB_LUNG))))) + "%.")
	var _f6 = func(d_4 = null):
		return (("Rift rewards +" + J.s(J.m_floor(J.div(J.n(d_4), 5.0)))) + "% (gold, XP and drops).")
	var _f7 = func(d_5 = null):
		return (("Boss and guardian moves hit your side " + J.s(rbPct(J.m_min_v([RB_WARD_MAX, (J.n(d_5) * J.n(RB_WARD))])))) + "% softer.")
	RB_POW = {"descent": {"name": "Descent", "desc": _f2}, "first": {"name": "First Light", "desc": _f3}, "bulwark": {"name": "Bulwark of the Deep", "desc": _f4}, "lungs": {"name": "Deep Lungs", "desc": _f5}, "walker": {"name": "Riftwalker", "desc": _f6}, "ward": {"name": "Deep Ward", "desc": _f7}}
	RB_IDS = J.call_static("Object", "keys", [RB_POW])
	WEEK_SHARD = 5.0
	RIFT_EV = 0.5
	TEAR_HP = 0.9
	TEAR_REW = 0.2
	FOLD_SKIP = 2.0
	MEM_DEV = 20.0
	RIFT_FRAGS = J.data("game_rift", "RIFT_FRAGS")
	J.call_static("Object", "assign", [L_GameGateRules.EVENTS, {"rfold": {"name": "A fold", "rift": true, "text": "The Rift creases here, and through the crease you can see two depths further down.", "opts": [["skip", (("Step through (this dive counts " + J.s(FOLD_SKIP)) + " depths deeper, and its foes stand there)")], ["pass", "Stay on this depth"]]}, "rmem": {"name": "One of yours", "rift": true, "text": "Among the Rift's dead stands one you know: a minion of yours from the Memorial, folded down here when it fell.", "opts": [["raise", "Raise it again (a free body that keeps its name)"], ["free", (("Let it go (+" + J.s(MEM_DEV)) + " Choir devotion if you are sworn to the Choir; your army mends 20%)")]]}, "rfrag": {"name": "A fragment of the other half", "rift": true, "text": "A torn page lies in the dust, written in your own hand but backwards.", "opts": [["read", "Read it"], ["pass", "Leave it"]]}, "rshrine": J.data("game_rift", "EVENTS+.rshrine")}])
	RIFT_EV_IDS = ["rfold", "rmem", "rfrag", "rshrine"]

static func riftSigs():
	var _t1 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift") if J.t(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return ((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sig") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sig") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else [])

static func hasSig(k = null):
	return J.mc_includes(riftSigs(), k)

static func sigOpenN():
	var _t2 = ((3.0 + J.m_floor(J.div((J.n(L_GameSkillsMarket.riftBest()) - J.n(SIGIL_AT)), J.n(SIGIL_STEP)))) if J.ge(L_GameSkillsMarket.riftBest(), SIGIL_AT) else 0.0)
	var _t3 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return J.m_min_v([(float(SIGIL_IDS.size()) if SIGIL_IDS is Array else J.length_(SIGIL_IDS)), J.add(_t2, (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0))])

static func sigOpen(k = null):
	var _t1 = (J.mc_indexOf(SIGIL_IDS, k) >= 0.0)
	return (J.lt(J.mc_indexOf(SIGIL_IDS, k), sigOpenN()) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func sigPicked():
	var _t1 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	var _f2 = func(k = null):
		return (sigOpen(k) if J.t(J.gi(SIGILS, k)) else J.gi(SIGILS, k))
	return J.mc_slice(J.mc_filter((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else []), _f2), 0.0, SIGIL_MAX)

static func riftRew(sig = null):
	var _f1 = func(a = null, k = null):
		return J.add(a, (J.g(J.gi(SIGILS, k), "rew") if J.t(J.gi(SIGILS, k)) else 0.0))
	return J.add(J.add(J.add(1.0, J.mc_reduce((sig if (sig is Array or sig is Dictionary or (sig and sig == sig)) else riftSigs()), _f1, 0.0)), rbWalk()), (TEAR_REW if (((not (sig is Array or sig is Dictionary or (sig and sig == sig)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tear"))) else 0.0))

static func riftShards():
	var _t1 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)

static func toggleSigil(k = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(sigOpen(k))):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rift"] = ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0})
	else: J.sk(L_GameData.S, "rift", ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0}))
	var L_ = sigPicked()
	var i = J.mc_indexOf(L_, k)
	if J.ge(i, 0.0):
		J.mc_splice(L_, i, 1.0)
		pass
	else:
		if J.ge((float(L_.size()) if L_ is Array else J.length_(L_)), SIGIL_MAX):
			return false
			pass
		J.mc_push(L_, k)
		pass
	J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig", L_)
	return true

static func unlockCost():
	var _t2 = SHARD_UNLOCK
	var _t3 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return (J.n(_t2) * J.n(J.add((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0), 1.0)))

static func unlockSigil():
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.ge(sigOpenN(), (float(SIGIL_IDS.size()) if SIGIL_IDS is Array else J.length_(SIGIL_IDS)))) or J.lt(riftShards(), unlockCost())):
		return false
		pass
	L_GameDeep.dpSigils()
	var c = unlockCost()
	var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
	var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(c))
	if _o1 is Dictionary: _o1["shards"] = _t2
	else: J.sk(_o1, "shards", _t2)
	J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs", J.add((J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs") if J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs")) else 0.0), 1.0))
	L_GamePlayer.tally("sigUnlocks")
	L_GameDeep.dpSigils()
	return J.gi(SIGIL_IDS, (J.n(sigOpenN()) - 1.0))

static func gainShards(n = null, why = null):
	if not J.gt(n, 0.0):
		return 0.0
		pass
	if L_GameData.S is Dictionary: L_GameData.S["rift"] = ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0})
	else: J.sk(L_GameData.S, "rift", ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0}))
	J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", J.add(riftShards(), n))
	L_GamePlayer.tally("shards", n)
	if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"))):
		J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), {"m": (((((("+" + J.s(n)) + " Rift Shard") + ("s" if J.gt(n, 1.0) else "")) + " (") + J.s(why)) + ")."), "c": "ok"})
		pass
	return n

static func sigDive(r = null):
	sigApply(r, sigPicked())

static func sigArmor(a = null):
	return ((1.0 - J.div((1.0 - J.n(a)), J.n(SIG_ARMOR))) if J.t(hasSig("iron")) else a)

static func sigHeal():
	return (SIG_HEAL if J.t(hasSig("hungry")) else 1.0)

static func sigHands():
	return (1.0 if J.t(hasSig("hands")) else 0.0)

static func sigCrit():
	return (SIG_CRIT if J.t(hasSig("thin")) else 0.0)

static func sigBody():
	return (not J.t(hasSig("loud")))

static func sigRes(o = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not J.t(hasSig("typed")) or not J.t((r.get("sigT") if r is Dictionary else J.g(r, "sigT")))):
		return o
		pass
	o = J.call_static("Object", "assign", [{}, o])
	J.si(o, (r.get("sigT") if r is Dictionary else J.g(r, "sigT")), J.add((J.gi(o, (r.get("sigT") if r is Dictionary else J.g(r, "sigT"))) if J.t(J.gi(o, (r.get("sigT") if r is Dictionary else J.g(r, "sigT")))) else 0.0), SIG_RES))
	return o

static func sigRegen(g = null):
	if not J.t(hasSig("short")):
		return g
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if r is Dictionary: r["sf"] = J.add(((r.get("sf") if r is Dictionary else J.g(r, "sf")) if J.t((r.get("sf") if r is Dictionary else J.g(r, "sf"))) else 0.0), (J.n(g) * (1.0 - J.n(SIG_REGEN))))
	else: J.sk(r, "sf", J.add(((r.get("sf") if r is Dictionary else J.g(r, "sf")) if J.t((r.get("sf") if r is Dictionary else J.g(r, "sf"))) else 0.0), (J.n(g) * (1.0 - J.n(SIG_REGEN)))))
	var x = J.m_floor((r.get("sf") if r is Dictionary else J.g(r, "sf")))
	var _o1 = r
	var _t2 = (J.n((_o1.get("sf") if _o1 is Dictionary else J.g(_o1, "sf"))) - J.n(x))
	if _o1 is Dictionary: _o1["sf"] = _t2
	else: J.sk(_o1, "sf", _t2)
	return J.m_max_v([0.0, (J.n(g) - J.n(x))])

static func sigMirror(r = null):
	if (not J.t(hasSig("mirror")) or J.t((r.get("mirS") if r is Dictionary else J.g(r, "mirS")))):
		return null
		pass
	var _f1 = func(a = null, b = null):
		return (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))))
	var f = J.gi(J.mc_sort(L_GameRuns.liveFoes(), _f1), 0.0)
	if not (f is Array or f is Dictionary or (f and f == f)):
		return null
		pass
	if r is Dictionary: r["mirS"] = 1.0
	else: J.sk(r, "mirS", 1.0)
	L_GameBossKits.mirrorLands(f)

static func sigNamed(list = null):
	if not J.t(hasSig("named")):
		return null
		pass
	for e in J.iter(list):
		if ((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and J.t((e.get("abil") if e is Dictionary else J.g(e, "abil")))) and not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))):
			if e is Dictionary: e["phase2"] = true
			else: J.sk(e, "phase2", true)
			if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
			else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
			if e is Dictionary: e["alt"] = true
			else: J.sk(e, "alt", true)
			L_GameBossKits.bossTwist(e)
			pass
		pass

static func guardIx(n = null):
	return J.mod((J.m_floor(J.div(J.n(n), J.n(GUARD_EVERY))) - 1.0), (float(GUARDIANS.size()) if GUARDIANS is Array else J.length_(GUARDIANS)))

static func guardAt(n = null):
	return (J.gi(GUARDIANS, guardIx(n)) if (J.gt(n, 0.0) and J.eq(J.mod(n, GUARD_EVERY), 0.0)) else null)

static func makeGuardian(di = null, lvl = null, n = null):
	var G_ = guardAt(n)
	var e = L_GameRuns.makeEnemy(di, lvl, true)
	var _t1 = (G_.get("name") if G_ is Dictionary else J.g(G_, "name"))
	if e is Dictionary: e["base"] = _t1
	else: J.sk(e, "base", _t1)
	if e is Dictionary: e["name"] = _t1
	else: J.sk(e, "name", _t1)
	if e is Dictionary: e["role"] = (G_.get("role") if G_ is Dictionary else J.g(G_, "role"))
	else: J.sk(e, "role", (G_.get("role") if G_ is Dictionary else J.g(G_, "role")))
	if e is Dictionary: e["guard"] = 1.0
	else: J.sk(e, "guard", 1.0)
	var _t2 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(GUARD_HP)))
	if e is Dictionary: e["hp"] = _t2
	else: J.sk(e, "hp", _t2)
	if e is Dictionary: e["maxHp"] = _t2
	else: J.sk(e, "maxHp", _t2)
	L_GameGateRules.giveAbility(e, J.gi((G_.get("moves") if G_ is Dictionary else J.g(G_, "moves")), 0.0))
	L_GameBossKits.giveKit(e)
	return e

static func widenK():
	var _t2 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "widen") if J.t(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S))
	return J.add(1.0, (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0))

static func guardTwist(e = null):
	if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "doors"):
		if e is Dictionary: e["kit"] = ["opendoor", "opendoor", "closedoor"]
		else: J.sk(e, "kit", ["opendoor", "opendoor", "closedoor"])
		if e is Dictionary: e["kitIx"] = J.m_max_v([0.0, J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil")))])
		else: J.sk(e, "kitIx", J.m_max_v([0.0, J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil")))]))
		if e is Dictionary: e["abil"] = J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")))
		else: J.sk(e, "abil", J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx"))))
		pass
	if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "widening"):
		if e is Dictionary: e["kit"] = ["widen", "widen", "swallow"]
		else: J.sk(e, "kit", ["widen", "widen", "swallow"])
		if e is Dictionary: e["kitIx"] = J.m_max_v([0.0, J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil")))])
		else: J.sk(e, "kitIx", J.m_max_v([0.0, J.mc_indexOf((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("abil") if e is Dictionary else J.g(e, "abil")))]))
		if e is Dictionary: e["abil"] = J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx")))
		else: J.sk(e, "abil", J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), (e.get("kitIx") if e is Dictionary else J.g(e, "kitIx"))))
		pass

static func guardMove(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(m = null):
		return (L_GameBossKits.hittable(m) if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
	var liveM = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if (mv is String and mv == "fold"):
		if r is Dictionary: r["fold"] = (not J.t((r.get("fold") if r is Dictionary else J.g(r, "fold"))))
		else: J.sk(r, "fold", (not J.t((r.get("fold") if r is Dictionary else J.g(r, "fold")))))
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " folds the field. Your front and back rows trade places") + ("" if J.t((r.get("fold") if r is Dictionary else J.g(r, "fold"))) else " again")) + "."), "bad"])
		pass
	else:
		if (mv is String and mv == "gateedge"):
			var _f2 = func(a = null):
				var _t3 = L_GameBossKits.hittable(a)
				return ((J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "secondfold") if J.t(J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "secondfold")) else J.eq(L_GameGateRules.rowOf(a), "b")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
			var tg = J.mc_filter(L_GameRuns.allies(), _f2)
			var tot = [null]
			tot[0] = 0.0
			var _f4 = func(a_1 = null):
				tot[0] = J.add(tot[0], L_GameBossKits.bossHit(e, a_1, GUARD_EDGE, "phys", mv))
			J.mc_forEach(tg, _f4)
			J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " draws the Edge of Gates across ") + ("your whole line" if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "secondfold") else "your back row")) + " for ") + J.s(tot[0])) + " in all."), "bad"])
			pass
		else:
			if (mv is String and mv == "opendoor"):
				var got = J.mc_filter([L_GameGateRules.summonAdd(e), L_GameGateRules.summonAdd(e)], J.builtin("Boolean"))
				var _f5 = func(x = null):
					return (x.get("name") if x is Dictionary else J.g(x, "name"))
				J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " opens a door: ") + J.mc_join(J.mc_map(got, _f5), " and ")) + " step through.") if J.t((float(got.size()) if got is Array else J.length_(got))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " opens a door, but nothing more can come through.")), "bad"])
				pass
			else:
				if (mv is String and mv == "closedoor"):
					var m_1 = L_GameBossKits.strongestMinion()
					if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
						if m_1 is Dictionary: m_1["lock"] = J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0)
						else: J.sk(m_1, "lock", J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0))
						J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " shuts ") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " behind a door for 2 turns."), "bad"])
						L_Fx.fxe("ward", m_1)
						pass
					else:
						J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " shuts a door on no one."), "ok"])
						pass
					pass
				else:
					if (mv is String and mv == "repeat"):
						L_GameBossKits.mirrorLands(e)
						if (J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "twice") and J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 0.0)):
							L_GameBossKits.mirrorLands(e)
							pass
						pass
					else:
						if (mv is String and mv == "delay"):
							if r is Dictionary: r["silence"] = J.m_max_v([((r.get("silence") if r is Dictionary else J.g(r, "silence")) if J.t((r.get("silence") if r is Dictionary else J.g(r, "silence"))) else 0.0), L_GamePantheon.silenceT(2.0)])
							else: J.sk(r, "silence", J.m_max_v([((r.get("silence") if r is Dictionary else J.g(r, "silence")) if J.t((r.get("silence") if r is Dictionary else J.g(r, "silence"))) else 0.0), L_GamePantheon.silenceT(2.0)]))
							J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " holds time back. Your skills wait a turn."), "bad"])
							pass
						else:
							if (mv is String and mv == "hymnbrass"):
								var k = J.m_min_v([GUARD_LITANY_MAX, (J.n(GUARD_LITANY) * J.length_(L_GameRuns.liveFoes()))])
								var h = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(k)))
								if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)])
								else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)]))
								J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sings the Litany of Brass and mends ") + J.s(h)) + "."), "bad"])
								pass
							else:
								if (mv is String and mv == "brassbell"):
									var _f6 = func(m_2 = null):
										return J.eq(L_GameGateRules.rowOf(m_2), "f")
									var f = J.mc_filter(liveM, _f6)
									var _f7 = func(m_3 = null):
										if m_3 is Dictionary: m_3["root"] = J.m_max_v([((m_3.get("root") if m_3 is Dictionary else J.g(m_3, "root")) if J.t((m_3.get("root") if m_3 is Dictionary else J.g(m_3, "root"))) else 0.0), J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 2.0)])
										else: J.sk(m_3, "root", J.m_max_v([((m_3.get("root") if m_3 is Dictionary else J.g(m_3, "root")) if J.t((m_3.get("root") if m_3 is Dictionary else J.g(m_3, "root"))) else 0.0), J.add((r.get("turn") if r is Dictionary else J.g(r, "turn")), 2.0)]))
									J.mc_forEach(f, _f7)
									J.fcall(L_GameRuns.log_, [((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " rings the Brass Bell. ") + ((J.s((float(f.size()) if f is Array else J.length_(f))) + " of your front row reel and lose a turn.") if J.t((float(f.size()) if f is Array else J.length_(f))) else "No minion stands in front to hear it.")), "bad"])
									pass
								else:
									if (mv is String and mv == "widen"):
										if r is Dictionary: r["widen"] = J.m_min_v([GUARD_WIDEN_MAX, J.add(((r.get("widen") if r is Dictionary else J.g(r, "widen")) if J.t((r.get("widen") if r is Dictionary else J.g(r, "widen"))) else 0.0), GUARD_WIDEN)])
										else: J.sk(r, "widen", J.m_min_v([GUARD_WIDEN_MAX, J.add(((r.get("widen") if r is Dictionary else J.g(r, "widen")) if J.t((r.get("widen") if r is Dictionary else J.g(r, "widen"))) else 0.0), GUARD_WIDEN)]))
										J.fcall(L_GameRuns.log_, [(("The tear widens. Both sides now take " + J.s(J.m_round((J.n((r.get("widen") if r is Dictionary else J.g(r, "widen"))) * 100.0)))) + "% more damage."), "bad"])
										pass
									else:
										if (mv is String and mv == "swallow"):
											var _f8 = func(x_1 = null):
												return (not J.t((x_1.get("tried") if x_1 is Dictionary else J.g(x_1, "tried"))))
											var c = J.mc_filter(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f8)
											if J.t((float(c.size()) if c is Array else J.length_(c))):
												var b = J.gi(c, ((float(c.size()) if c is Array else J.length_(c)) - 1.0))
												var _f9 = func(x_2 = null):
													return (not J.eq(x_2, b))
												if r is Dictionary: r["corpses"] = J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f9)
												else: J.sk(r, "corpses", J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f9))
												var h_1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(GUARD_SWALLOW)))
												if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h_1)])
												else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h_1)]))
												J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " swallows the body of ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + " and mends ") + J.s(h_1)) + "."), "bad"])
												pass
											else:
												var t = L_GameBossKits.frontTarget()
												var d = L_GameBossKits.bossHit(e, t, 1.2, "shad", mv)
												J.fcall(L_GameRuns.log_, [(((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " finds no body to swallow and tears at ") + J.s(("you" if J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "p") else L_GameRuns.nameOf(t)))) + " for ") + J.s(d)) + "."), "bad"])
												pass
											pass
										else:
											if (mv is String and mv == "count"):
												if r is Dictionary: r["cnt"] = ((r.get("cnt") if r is Dictionary else J.g(r, "cnt")) if J.t((r.get("cnt") if r is Dictionary else J.g(r, "cnt"))) else {})
												else: J.sk(r, "cnt", ((r.get("cnt") if r is Dictionary else J.g(r, "cnt")) if J.t((r.get("cnt") if r is Dictionary else J.g(r, "cnt"))) else {}))
												var pool = J.mc_slice(liveM)
												var n = (2.0 if J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "counttwo") else 1.0)
												var i = 0.0
												var _first10 = true
												while true:
													if not _first10:
														i = J.n(i) + 1.0
														pass
													_first10 = false
													if not ((J.lt(i, n) and J.t((float(pool.size()) if pool is Array else J.length_(pool))))):
														break
													var m_4 = J.gi(J.mc_splice(pool, J.m_floor((J.m_random() * (float(pool.size()) if pool is Array else J.length_(pool)))), 1.0), 0.0)
													var _t11 = J.add((J.gi((r.get("cnt") if r is Dictionary else J.g(r, "cnt")), (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid"))) if J.t(J.gi((r.get("cnt") if r is Dictionary else J.g(r, "cnt")), (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")))) else 0.0), 1.0)
													J.si((r.get("cnt") if r is Dictionary else J.g(r, "cnt")), (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")), _t11)
													var c_1 = _t11
													if J.ge(c_1, GUARD_COUNT):
														if m_4 is Dictionary: m_4["hp"] = 0.0
														else: J.sk(m_4, "hp", 0.0)
														J.del((r.get("cnt") if r is Dictionary else J.g(r, "cnt")), (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")))
														J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " counts ") + J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick")))) + " a third time. It falls."), "bad"])
														pass
													else:
														J.fcall(L_GameRuns.log_, [(((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " counts ") + J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick")))) + ": ") + J.s(c_1)) + " of ") + J.s(GUARD_COUNT)) + "."), "bad"])
														pass
													pass
												pass
											else:
												if (mv is String and mv == "tally"):
													var _f12 = func(a_2 = null, b_1 = null):
														return J.add(a_2, b_1)
													var n_1 = J.mc_reduce(J.call_static("Object", "values", [((r.get("cnt") if r is Dictionary else J.g(r, "cnt")) if J.t((r.get("cnt") if r is Dictionary else J.g(r, "cnt"))) else {})]), _f12, 0.0)
													var h_2 = J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(GUARD_TALLY)) * J.m_max_v([1.0, n_1])))
													if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h_2)])
													else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h_2)]))
													J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " tallies its counts and mends ") + J.s(h_2)) + "."), "bad"])
													pass
												else:
													return false
													pass
	return true

static func guardHurt(e = null, d = null, ty = null):
	if (((J.eq((e.get("twist") if e is Dictionary else J.g(e, "twist")), "brass") and J.gt(d, 0.0)) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) and (not J.eq((e.get("imm") if e is Dictionary else J.g(e, "imm")), ty))):
		if e is Dictionary: e["imm"] = ty
		else: J.sk(e, "imm", ty)
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + "'s brass hardens against ") + J.mc_toLowerCase(J.g(J.gi(L_GameData.DTYPE, ty), "name"))) + "."), "bad"])
		pass

static func guardEndTurn():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (J.t(L_GameBossKits.hazardOn("ringing")) and J.eq(J.mod((r.get("turn") if r is Dictionary else J.g(r, "turn")), 3.0), 0.0)):
		if r is Dictionary: r["silence"] = J.m_max_v([((r.get("silence") if r is Dictionary else J.g(r, "silence")) if J.t((r.get("silence") if r is Dictionary else J.g(r, "silence"))) else 0.0), L_GamePantheon.silenceT(2.0)])
		else: J.sk(r, "silence", J.m_max_v([((r.get("silence") if r is Dictionary else J.g(r, "silence")) if J.t((r.get("silence") if r is Dictionary else J.g(r, "silence"))) else 0.0), L_GamePantheon.silenceT(2.0)]))
		J.fcall(L_GameRuns.log_, ["The bell rings on its own. Your skills are silenced for a turn.", "bad"])
		pass
	if (J.t(L_GameBossKits.hazardOn("shrink")) and J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 0.0)):
		var d = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(GUARD_SHRINK)))])
		L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), d, "shad")
		J.fcall(L_GameRuns.log_, [(("The Rift shrinks around you: " + J.s(d)) + " HP."), "bad"])
		pass

static func guardFold(u = null):
	var _t1 = (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fold"))))
	var _t2 = (((u.get("id") if u is Dictionary else J.g(u, "id")) == null) if J.t((u if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (u if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.t((u.get("wall") if u is Dictionary else J.g(u, "wall")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func riftShardsPay(r = null):
	var n = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
	var G_ = guardAt(n)
	var s = 0.0
	if (G_ is Array or G_ is Dictionary or (G_ and G_ == G_)):
		s = J.add(s, (1.0 + J.m_floor(J.div(J.n(n), 10.0))))
		L_GamePlayer.tally("guardians")
		L_GamePlayer.tally(("gd_" + J.s(guardIx(n))))
		J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk", (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk") if J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk")) else {}))
		var band = J.m_floor(J.div(J.n(n), 30.0))
		if not J.ge(J.gi(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk"), guardIx(n)), J.add(band, 1.0)):
			var _o1 = J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "gk")
			var _k2 = guardIx(n)
			var _t3 = J.add(band, 1.0)
			J.si(_o1, _k2, _t3)
			L_GamePlayer.moment((J.s((G_.get("name") if G_ is Dictionary else J.g(G_, "name"))) + " falls"), "gold")
			pass
		pass
	if (J.t((r.get("sig") if r is Dictionary else J.g(r, "sig"))) and J.t(J.length_((r.get("sig") if r is Dictionary else J.g(r, "sig"))))):
		s = J.add(s, (J.n(SHARD_SIGIL) * J.length_((r.get("sig") if r is Dictionary else J.g(r, "sig")))))
		pass
	if ((J.t((r.get("sig") if r is Dictionary else J.g(r, "sig"))) and J.ge(J.length_((r.get("sig") if r is Dictionary else J.g(r, "sig"))), SIGIL_MAX)) and J.ge(n, 20.0)):
		L_GamePlayer.tally("sig3_20")
		pass
	return gainShards(s, ((J.s((G_.get("name") if G_ is Dictionary else J.g(G_, "name"))) + (" and your sigils" if (J.t((r.get("sig") if r is Dictionary else J.g(r, "sig"))) and J.t(J.length_((r.get("sig") if r is Dictionary else J.g(r, "sig"))))) else "")) if (G_ is Array or G_ is Dictionary or (G_ and G_ == G_)) else "your sigils"))

static func riftFix(g = null):
	if (not J.t((g.get("rift") if g is Dictionary else J.g(g, "rift"))) or (not J.eq(J.typeof_((g.get("rift") if g is Dictionary else J.g(g, "rift"))), "object"))):
		return null
		pass
	var R = (g.get("rift") if g is Dictionary else J.g(g, "rift"))
	var _f1 = func(v = null, d = null):
		return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var n = _f1
	if R is Dictionary: R["best"] = J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("best") if R is Dictionary else J.g(R, "best")), 0.0]))])
	else: J.sk(R, "best", J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("best") if R is Dictionary else J.g(R, "best")), 0.0]))]))
	for k in J.iter(J.call_static("Object", "keys", [R])):
		if not J.mc_includes(["best", "shards", "xs", "sig", "gk", "wk", "fr", "hb"], k):
			J.del(R, k)
			pass
		pass
	if J.has_key(R, "shards"):
		if R is Dictionary: R["shards"] = J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("shards") if R is Dictionary else J.g(R, "shards")), 0.0]))])
		else: J.sk(R, "shards", J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("shards") if R is Dictionary else J.g(R, "shards")), 0.0]))]))
		pass
	if J.has_key(R, "xs"):
		if R is Dictionary: R["xs"] = J.m_max_v([0.0, J.m_min_v([(float(SIGIL_IDS.size()) if SIGIL_IDS is Array else J.length_(SIGIL_IDS)), J.m_floor(J.fcall(n, [(R.get("xs") if R is Dictionary else J.g(R, "xs")), 0.0]))])])
		else: J.sk(R, "xs", J.m_max_v([0.0, J.m_min_v([(float(SIGIL_IDS.size()) if SIGIL_IDS is Array else J.length_(SIGIL_IDS)), J.m_floor(J.fcall(n, [(R.get("xs") if R is Dictionary else J.g(R, "xs")), 0.0]))])]))
		pass
	if J.has_key(R, "sig"):
		var _f2 = func(k_1 = null, i = null, a = null):
			return (J.eq(J.mc_indexOf(a, k_1), i) if J.t(J.gi(SIGILS, k_1)) else J.gi(SIGILS, k_1))
		if R is Dictionary: R["sig"] = (J.mc_slice(J.mc_filter((R.get("sig") if R is Dictionary else J.g(R, "sig")), _f2), 0.0, SIGIL_MAX) if J.call_static("Array", "isArray", [(R.get("sig") if R is Dictionary else J.g(R, "sig"))]) else [])
		else: J.sk(R, "sig", (J.mc_slice(J.mc_filter((R.get("sig") if R is Dictionary else J.g(R, "sig")), _f2), 0.0, SIGIL_MAX) if J.call_static("Array", "isArray", [(R.get("sig") if R is Dictionary else J.g(R, "sig"))]) else []))
		pass
	if J.has_key(R, "fr"):
		if R is Dictionary: R["fr"] = J.m_max_v([0.0, J.m_min_v([(float(RIFT_FRAGS.size()) if RIFT_FRAGS is Array else J.length_(RIFT_FRAGS)), J.m_floor(J.fcall(n, [(R.get("fr") if R is Dictionary else J.g(R, "fr")), 0.0]))])])
		else: J.sk(R, "fr", J.m_max_v([0.0, J.m_min_v([(float(RIFT_FRAGS.size()) if RIFT_FRAGS is Array else J.length_(RIFT_FRAGS)), J.m_floor(J.fcall(n, [(R.get("fr") if R is Dictionary else J.g(R, "fr")), 0.0]))])]))
		pass
	if J.has_key(R, "hb"):
		if R is Dictionary: R["hb"] = J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("hb") if R is Dictionary else J.g(R, "hb")), 0.0]))])
		else: J.sk(R, "hb", J.m_max_v([0.0, J.m_floor(J.fcall(n, [(R.get("hb") if R is Dictionary else J.g(R, "hb")), 0.0]))]))
		pass
	if J.has_key(R, "wk"):
		var W = (R.get("wk") if R is Dictionary else J.g(R, "wk"))
		if (((W is Array or W is Dictionary or (W and W == W)) and J.eq(J.typeof_(W), "object")) and J.ge(J.fcall(n, [(W.get("w") if W is Dictionary else J.g(W, "w")), 0.0]), 1.0)):
			if R is Dictionary: R["wk"] = J.call_static("Object", "assign", [{"w": J.m_floor((W.get("w") if W is Dictionary else J.g(W, "w"))), "b": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("b") if W is Dictionary else J.g(W, "b")), 0.0]))]), "day": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("day") if W is Dictionary else J.g(W, "day")), 0.0]))]), "top": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("top") if W is Dictionary else J.g(W, "top")), 0.0]))])}, ({"x": 1.0} if J.t((W.get("x") if W is Dictionary else J.g(W, "x"))) else {})])
			else: J.sk(R, "wk", J.call_static("Object", "assign", [{"w": J.m_floor((W.get("w") if W is Dictionary else J.g(W, "w"))), "b": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("b") if W is Dictionary else J.g(W, "b")), 0.0]))]), "day": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("day") if W is Dictionary else J.g(W, "day")), 0.0]))]), "top": J.m_max_v([0.0, J.m_floor(J.fcall(n, [(W.get("top") if W is Dictionary else J.g(W, "top")), 0.0]))])}, ({"x": 1.0} if J.t((W.get("x") if W is Dictionary else J.g(W, "x"))) else {})]))
			pass
		else:
			J.del(R, "wk")
			pass
		pass
	if (J.t((R.get("gk") if R is Dictionary else J.g(R, "gk"))) and J.eq(J.typeof_((R.get("gk") if R is Dictionary else J.g(R, "gk"))), "object")):
		var o = {}
		for k_2 in J.keys((R.get("gk") if R is Dictionary else J.g(R, "gk"))):
			if (J.t(J.gi(GUARDIANS, k_2)) and J.is_finite_(J.gi((R.get("gk") if R is Dictionary else J.g(R, "gk")), k_2))):
				J.si(o, k_2, J.m_max_v([0.0, J.m_floor(J.gi((R.get("gk") if R is Dictionary else J.g(R, "gk")), k_2))]))
				pass
			pass
		if R is Dictionary: R["gk"] = o
		else: J.sk(R, "gk", o)
		pass
	else:
		J.del(R, "gk")
		pass

static func rbPct(x = null):
	return J.div(J.m_round((J.n(x) * 1000.0)), 10.0)

static func inRift():
	return (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift"))))

static func rbK():
	return (1.0 if J.t(inRift()) else L_GamePurse.rsRbOut())

static func rbD(p = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))):
		return 0.0
		pass
	var d = 0.0
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		if ((((it is Array or it is Dictionary or (it and it == it)) and J.t((it.get("rb") if it is Dictionary else J.g(it, "rb")))) and J.eq(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p"), p)) and J.gt(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"), d)):
			d = J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")
			pass
		pass
	return d

static func rbDesc(it = null):
	return (J.s(J.mcall(J.gi(RB_POW, J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p")), "desc", [J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")])) + (((" Outside the Rift: " + J.s(J.m_round((J.n(RB_OUT) * 100.0)))) + "%.") if (((J.lt(RB_OUT, 1.0) and (not J.eq(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p"), "descent"))) and (not J.eq(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p"), "first"))) and (not J.eq(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p"), "lungs"))) else ""))

static func rbDescent():
	var d = rbD("descent")
	return ((1.0 + J.m_min_v([(J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift")) * J.n(RB_DESC)), J.div(J.n(d), 200.0)])) if ((d is Array or d is Dictionary or (d and d == d)) and J.t(inRift())) else 1.0)

static func rbFirst(r = null):
	var d = rbD("first")
	if ((not (d is Array or d is Dictionary or (d and d == d)) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("flU") if r is Dictionary else J.g(r, "flU")))):
		return 0.0
		pass
	if (not J.t(inRift()) and (not J.eq(J.mod(((r.get("won") if r is Dictionary else J.g(r, "won")) if J.t((r.get("won") if r is Dictionary else J.g(r, "won"))) else 0.0), 3.0), 0.0))):
		return 0.0
		pass
	if r is Dictionary: r["flU"] = 1.0
	else: J.sk(r, "flU", 1.0)
	L_GamePlayer.tally("firstLight")
	return (2.0 if (J.ge(d, RB_FIRST_CD) and J.t(inRift())) else 1.0)

static func rbBulwark(d = null):
	var x = rbD("bulwark")
	return (J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - (J.m_min_v([RB_BULW_MAX, (J.n(x) * J.n(RB_BULW))]) * J.n(rbK())))))]) if (x is Array or x is Dictionary or (x and x == x)) else d)

static func rbLungs(g = null):
	var x = rbD("lungs")
	if (not (x is Array or x is Dictionary or (x and x == x)) or not J.t(inRift())):
		return g
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if r is Dictionary: r["lf"] = J.add(((r.get("lf") if r is Dictionary else J.g(r, "lf")) if J.t((r.get("lf") if r is Dictionary else J.g(r, "lf"))) else 0.0), (J.n(L_GamePlayer.pMana()) * J.m_min_v([(J.n((r.get("rift") if r is Dictionary else J.g(r, "rift"))) * J.n(RB_LUNG)), (J.n(x) * J.n(RB_LUNG))])))
	else: J.sk(r, "lf", J.add(((r.get("lf") if r is Dictionary else J.g(r, "lf")) if J.t((r.get("lf") if r is Dictionary else J.g(r, "lf"))) else 0.0), (J.n(L_GamePlayer.pMana()) * J.m_min_v([(J.n((r.get("rift") if r is Dictionary else J.g(r, "rift"))) * J.n(RB_LUNG)), (J.n(x) * J.n(RB_LUNG))]))))
	var n = J.m_floor((r.get("lf") if r is Dictionary else J.g(r, "lf")))
	var _o1 = r
	var _t2 = (J.n((_o1.get("lf") if _o1 is Dictionary else J.g(_o1, "lf"))) - J.n(n))
	if _o1 is Dictionary: _o1["lf"] = _t2
	else: J.sk(_o1, "lf", _t2)
	return J.add(g, n)

static func rbWalk():
	var d = rbD("walker")
	return ((J.m_floor(J.div(J.n(d), 5.0)) * J.n(RB_WALK)) if (d is Array or d is Dictionary or (d and d == d)) else 0.0)

static func rbGoldOut():
	return (1.0 + (J.n(rbWalk()) * J.n(RB_OUT)))

static func rbWard():
	var d = rbD("ward")
	return ((1.0 - (J.m_min_v([RB_WARD_MAX, (J.n(d) * J.n(RB_WARD))]) * J.n(rbK()))) if (d is Array or d is Dictionary or (d and d == d)) else 1.0)

static func rbPool():
	var _f1 = func(d = null):
		var _t2 = ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t(J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), 5.0)) else J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), 5.0))
		return (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if J.t(((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f1)

static func makeRiftborn(d = null, h = null, why = null):
	var pool = rbPool()
	var R0 = J.g(J.builtin("Math"), "random")
	var it = [null]
	it[0] = null
	J.sk(J.builtin("Math"), "random", L_GameRivalTrials.trialRng(h, 7.0))
	var _xs1 = J.exc_save()
	it[0] = L_GameRuns.addItem(J.g(J.gi(pool, J.m_floor((J.m_random() * (float(pool.size()) if pool is Array else J.length_(pool))))), "id"))
	pass
	if J.exc == null:
		if J.t(it[0]):
			J.sk(it[0], "rb", {"p": J.gi(RB_IDS, J.m_floor((J.m_random() * (float(RB_IDS.size()) if RB_IDS is Array else J.length_(RB_IDS))))), "d": J.m_min_v([RB_DMAX, J.m_max_v([1.0, J.m_floor(d)])])})
			var ro = (J.g(it[0], "ro") if J.t(J.g(it[0], "ro")) else [])
			while J.lt((float(ro.size()) if ro is Array else J.length_(ro)), L_GamePhasesTown.lineMax(it[0])):
				var _f2 = func(x = null):
					return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
				ro = J.mc_concat(ro, [L_GamePhasesTown.rollLine(it[0], J.mc_map(ro, _f2))])
				pass
			var _f3 = func(_p0 = null):
				var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				return [k, L_GamePhasesTown.rollMax(it[0], k)]
			J.sk(it[0], "ro", J.mc_map(ro, _f3))
			pass
		pass
	J.sk(J.builtin("Math"), "random", R0)
	J.exc_restore(_xs1)
	if J.t(it[0]):
		L_GamePlayer.tally("riftborn")
		if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"))):
			J.fcall(L_GameRuns.log_, [(((((((("A Riftborn piece: " + J.s(J.g(J.gi(L_GameData.ITEM, J.g(it[0], "id")), "name"))) + " (") + J.s(J.g(J.gi(RB_POW, J.g(J.g(it[0], "rb"), "p")), "name"))) + ", depth ") + J.s(J.g(J.g(it[0], "rb"), "d"))) + ")") + ((", " + J.s(why)) if (why is Array or why is Dictionary or (why and why == why)) else "")) + "."), "story"])
			pass
		pass
	return it[0]

static func rbDrop(r = null, last = null):
	var n = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
	if (not J.ge(n, RB_AT) or J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))):
		return null
		pass
	var _t1 = (not not J.t(guardAt(n)))
	var g = (last if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var h = L_GameRivalTrials.dayHash((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), (L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (r.get("room") if r is Dictionary else J.g(r, "room")), n, 211.0)
	if (not (g is Array or g is Dictionary or (g and g == g)) and (J.div(J.mod(h, 10000.0), 10000.0) >= (J.n(J.add(RB_DROP, L_GameWx.wxK("rift", "rb", 0.0))) * J.n(riftRew())))):
		return null
		pass
	var it = makeRiftborn(n, h, (("left by " + J.s(J.g(guardAt(n), "name"))) if (g is Array or g is Dictionary or (g and g == g)) else ""))
	if (it is Array or it is Dictionary or (it and it == it)):
		J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
		if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
		else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((("Riftborn: " + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))) + ", ") + J.s(J.g(J.gi(RB_POW, J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p")), "name"))) + " at depth ") + J.s(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"))) + "."), "c": "ok"})
		pass
	else:
		J.mc_push((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")), "a Riftborn piece")
		pass

static func attuneCost(it = null):
	var _t2 = RB_ATT_COST
	var _t3 = (J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "a") if J.t(((it.get("rb") if it is Dictionary else J.g(it, "rb")) if (it is Array or it is Dictionary or (it and it == it)) else it)) else ((it.get("rb") if it is Dictionary else J.g(it, "rb")) if (it is Array or it is Dictionary or (it and it == it)) else it))
	return (J.n(_t2) * J.n(J.add((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0), 1.0)))

static func attune(u = null):
	var it = L_GameRuns.findItem(u)
	if ((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not (it is Array or it is Dictionary or (it and it == it))) or not J.t((it.get("rb") if it is Dictionary else J.g(it, "rb")))) or J.ge(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"), RB_DMAX)):
		return false
		pass
	var c = attuneCost(it)
	if J.lt(riftShards(), c):
		return false
		pass
	var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
	var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(c))
	if _o1 is Dictionary: _o1["shards"] = _t2
	else: J.sk(_o1, "shards", _t2)
	J.sk((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d", J.m_min_v([RB_DMAX, J.add(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"), RB_ATT_STEP)]))
	J.sk((it.get("rb") if it is Dictionary else J.g(it, "rb")), "a", J.add((J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "a") if J.t(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "a")) else 0.0), 1.0))
	L_GamePlayer.tally("attuned")
	if J.ge(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"), 50.0):
		L_GamePlayer.tally("rb50")
		pass
	J.fcall(L_Scenes.sfx, ["level"])
	return true

static func rbFix(it = null):
	if (not (it is Array or it is Dictionary or (it and it == it)) or not J.has_key(it, "rb")):
		return null
		pass
	var b = (it.get("rb") if it is Dictionary else J.g(it, "rb"))
	var _t1 = (J.gi(RB_POW, (b.get("p") if b is Dictionary else J.g(b, "p"))) if J.t((J.eq(J.typeof_(b), "object") if (b is Array or b is Dictionary or (b and b == b)) else b)) else (J.eq(J.typeof_(b), "object") if (b is Array or b is Dictionary or (b and b == b)) else b))
	var _t2 = (J.is_finite_((b.get("d") if b is Dictionary else J.g(b, "d"))) if J.t((J.eq(J.typeof_((b.get("d") if b is Dictionary else J.g(b, "d"))), "number") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.eq(J.typeof_((b.get("d") if b is Dictionary else J.g(b, "d"))), "number") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = (J.ge((b.get("d") if b is Dictionary else J.g(b, "d")), 1.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var ok = ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	if not (ok is Array or ok is Dictionary or (ok and ok == ok)):
		J.del(it, "rb")
		return null
		pass
	var o = {"p": (b.get("p") if b is Dictionary else J.g(b, "p")), "d": J.m_min_v([RB_DMAX, J.m_floor((b.get("d") if b is Dictionary else J.g(b, "d")))])}
	if (J.eq(J.typeof_((b.get("a") if b is Dictionary else J.g(b, "a"))), "number") and J.ge((b.get("a") if b is Dictionary else J.g(b, "a")), 1.0)):
		if o is Dictionary: o["a"] = J.m_min_v([99.0, J.m_floor((b.get("a") if b is Dictionary else J.g(b, "a")))])
		else: J.sk(o, "a", J.m_min_v([99.0, J.m_floor((b.get("a") if b is Dictionary else J.g(b, "a")))]))
		pass
	if it is Dictionary: it["rb"] = o
	else: J.sk(it, "rb", o)

static func heartOpts():
	var _f1 = func(x = null):
		return ("b:" + J.s((x.get("name") if x is Dictionary else J.g(x, "name"))))
	var _f2 = func(k = null):
		return J.gi(L_GameSkillsMarket.TROPHY, k)
	return J.mc_filter(J.mc_map(L_GameData.SECRET, _f1), _f2)

static func buyHeart():
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.lt(riftShards(), RB_HEART)):
		return null
		pass
	var L_ = heartOpts()
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return null
		pass
	var k = J.gi(L_, J.mod((J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "hb") if J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "hb")) else 0.0), (float(L_.size()) if L_ is Array else J.length_(L_))))
	var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
	var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(RB_HEART))
	if _o1 is Dictionary: _o1["shards"] = _t2
	else: J.sk(_o1, "shards", _t2)
	J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "hb", J.add((J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "hb") if J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "hb")) else 0.0), 1.0))
	J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), 1.0))
	L_GamePlayer.tally("shardHearts")
	return k

static func weekNo():
	return (J.m_floor(J.div((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0)) + 1.0)

static func weekPlan():
	var w = weekNo()
	var seed_ = L_GameRivalTrials.dayHash(w, 307.0)
	var L_ = J.mc_slice(SIGIL_IDS)
	var sig = []
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, SIGIL_MAX)):
			break
		J.mc_push(sig, J.gi(J.mc_splice(L_, J.mod(L_GameRivalTrials.dayHash(w, 311.0, i), (float(L_.size()) if L_ is Array else J.length_(L_))), 1.0), 0.0))
		pass
	return {"w": w, "seed": seed_, "sig": sig}

static func wkSt():
	if L_GameData.S is Dictionary: L_GameData.S["rift"] = ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0})
	else: J.sk(L_GameData.S, "rift", ((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")) if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else {"best": 0.0}))
	var W = J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk")
	if (not (W is Array or W is Dictionary or (W and W == W)) or (not J.eq((W.get("w") if W is Dictionary else J.g(W, "w")), weekNo()))):
		J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk", {"w": weekNo(), "b": 0.0, "day": 0.0, "top": (((W.get("top") if W is Dictionary else J.g(W, "top")) if (W is Array or W is Dictionary or (W and W == W)) else W) if J.t(((W.get("top") if W is Dictionary else J.g(W, "top")) if (W is Array or W is Dictionary or (W and W == W)) else W)) else 0.0)})
		pass
	return J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk")

static func weekBest():
	var W = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return ((W.get("b") if W is Dictionary else J.g(W, "b")) if ((W is Array or W is Dictionary or (W and W == W)) and J.eq((W.get("w") if W is Dictionary else J.g(W, "w")), weekNo())) else 0.0)

static func weekReady():
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (L_GameSkillsMarket.riftOpen() if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not (((J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) and J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"))) and J.eq(J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "w"), weekNo())) and J.eq(J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func weekDi(seed_ = null, room = null):
	return J.mod(L_GameRivalTrials.dayHash(seed_, room, 313.0), L_GameData.GATE_N)

static func roomBoss(r = null, room = null):
	return (false if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) else ((not not J.t(guardAt((r.get("rift") if r is Dictionary else J.g(r, "rift"))))) if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) else J.eq(room, (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0))))

static func startWeek():
	if not J.t(weekReady()):
		return false
		pass
	var p = weekPlan()
	var W = wkSt()
	if W is Dictionary: W["day"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(W, "day", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("runs") if _o1 is Dictionary else J.g(_o1, "runs")))
	if _o1 is Dictionary: _o1["runs"] = _t2 + 1.0
	else: J.sk(_o1, "runs", _t2 + 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	L_GamePlayer.tally("weekDives")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": weekDi((p.get("seed") if p is Dictionary else J.g(p, "seed")), 0.0), "rift": 1.0, "wk": (p.get("w") if p is Dictionary else J.g(p, "w")), "tseed": (p.get("seed") if p is Dictionary else J.g(p, "seed")), "room": 0.0, "rooms": 2.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0, "wkD": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": weekDi((p.get("seed") if p is Dictionary else J.g(p, "seed")), 0.0), "rift": 1.0, "wk": (p.get("w") if p is Dictionary else J.g(p, "w")), "tseed": (p.get("seed") if p is Dictionary else J.g(p, "seed")), "room": 0.0, "rooms": 2.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0, "wkD": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	L_GamePlayer.tally("riftRuns")
	sigApply((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), (p.get("sig") if p is Dictionary else J.g(p, "sig")))
	J.fcall(L_GameRuns.log_, [(("The weekly dive of week " + J.s((p.get("w") if p is Dictionary else J.g(p, "w")))) + " begins. Every room is one depth down."), "story"])
	L_GameRuns.spawnRoom()
	return true

static func weekStep(r = null):
	var _o1 = r
	var _t2 = J.n((_o1.get("rift") if _o1 is Dictionary else J.g(_o1, "rift")))
	if _o1 is Dictionary: _o1["rift"] = _t2 + 1.0
	else: J.sk(_o1, "rift", _t2 + 1.0)
	if r is Dictionary: r["rooms"] = J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 2.0)
	else: J.sk(r, "rooms", J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 2.0))
	if r is Dictionary: r["di"] = weekDi((r.get("tseed") if r is Dictionary else J.g(r, "tseed")), (r.get("room") if r is Dictionary else J.g(r, "room")))
	else: J.sk(r, "di", weekDi((r.get("tseed") if r is Dictionary else J.g(r, "tseed")), (r.get("room") if r is Dictionary else J.g(r, "room"))))

static func weekRoom(r = null):
	if r is Dictionary: r["wkD"] = (r.get("rift") if r is Dictionary else J.g(r, "rift"))
	else: J.sk(r, "wkD", (r.get("rift") if r is Dictionary else J.g(r, "rift")))
	var G_ = guardAt((r.get("rift") if r is Dictionary else J.g(r, "rift")))
	if (G_ is Array or G_ is Dictionary or (G_ and G_ == G_)):
		L_GamePlayer.tally("guardians")
		L_GamePlayer.tally(("gd_" + J.s(guardIx((r.get("rift") if r is Dictionary else J.g(r, "rift"))))))
		pass

static func weekEnd(r = null):
	if ((not (r is Array or r is Dictionary or (r and r == r)) or not J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) or J.t((r.get("wkDone") if r is Dictionary else J.g(r, "wkDone")))):
		return null
		pass
	if r is Dictionary: r["wkDone"] = 1.0
	else: J.sk(r, "wkDone", 1.0)
	var W = wkSt()
	var d = ((r.get("wkD") if r is Dictionary else J.g(r, "wkD")) if J.t((r.get("wkD") if r is Dictionary else J.g(r, "wkD"))) else 0.0)
	if (not J.eq((W.get("w") if W is Dictionary else J.g(W, "w")), (r.get("wk") if r is Dictionary else J.g(r, "wk")))):
		return null
		pass
	if J.gt(d, (W.get("b") if W is Dictionary else J.g(W, "b"))):
		L_GameDeep.dpFoldOpen(d)
		var s = (J.m_floor(J.div(J.n(d), J.n(WEEK_SHARD))) - J.m_floor(J.div(J.n((W.get("b") if W is Dictionary else J.g(W, "b"))), J.n(WEEK_SHARD))))
		if (s is Array or s is Dictionary or (s and s == s)):
			gainShards(s, ("the weekly dive, depth " + J.s(d)))
			pass
		if W is Dictionary: W["b"] = d
		else: J.sk(W, "b", d)
		L_GamePlayer.tally("weekBests")
		if J.gt(d, ((W.get("top") if W is Dictionary else J.g(W, "top")) if J.t((W.get("top") if W is Dictionary else J.g(W, "top"))) else 0.0)):
			if W is Dictionary: W["top"] = d
			else: J.sk(W, "top", d)
			pass
		L_GamePlayer.moment(("Weekly dive: depth " + J.s(d)), "gold")
		if J.ge(d, RB_AT):
			var it = makeRiftborn(d, L_GameRivalTrials.dayHash((r.get("tseed") if r is Dictionary else J.g(r, "tseed")), d, 317.0), "for a new weekly best")
			if not (it is Array or it is Dictionary or (it and it == it)):
				L_GamePlayer.notify("Your bag is full: the weekly dive's Riftborn piece was lost.", "bad")
				pass
			pass
		pass

static func sigApply(r = null, sig = null):
	if r is Dictionary: r["sig"] = J.mc_slice(sig)
	else: J.sk(r, "sig", J.mc_slice(sig))
	if not J.t(J.length_((r.get("sig") if r is Dictionary else J.g(r, "sig")))):
		return null
		pass
	L_GamePlayer.tally("sigDives")
	var _f1 = func(k = null):
		return L_GamePlayer.tally(("sig_" + J.s(k)))
	J.mc_forEach((r.get("sig") if r is Dictionary else J.g(r, "sig")), _f1)
	if J.mc_includes((r.get("sig") if r is Dictionary else J.g(r, "sig")), "wounds"):
		var _f2 = func(m = null):
			if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				if m is Dictionary: m["hp"] = J.m_max_v([1.0, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(SIG_WOUND)))])
				else: J.sk(m, "hp", J.m_max_v([1.0, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n(SIG_WOUND)))]))
				pass
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
		pass
	if J.mc_includes((r.get("sig") if r is Dictionary else J.g(r, "sig")), "typed"):
		var n = {}
		var _f3 = func(m_1 = null):
			var t = L_GameData.minionType(m_1)
			J.si(n, t, J.add((J.gi(n, t) if J.t(J.gi(n, t)) else 0.0), 1.0))
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
		var _f4 = func(a = null, b = null):
			return (J.n(J.gi(n, b)) - J.n(J.gi(n, a)))
		var _t5 = J.gi(J.mc_sort(J.call_static("Object", "keys", [n]), _f4), 0.0)
		if r is Dictionary: r["sigT"] = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "phys")
		else: J.sk(r, "sigT", (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "phys"))
		pass
	var _f6 = func(k_1 = null):
		return J.g(J.gi(SIGILS, k_1), "name")
	J.fcall(L_GameRuns.log_, [(((("Sigils on this dive: " + J.mc_join(J.mc_map((r.get("sig") if r is Dictionary else J.g(r, "sig")), _f6), ", ")) + ". Rewards x") + J.mc_toFixed(riftRew((r.get("sig") if r is Dictionary else J.g(r, "sig"))), 2.0)) + "."), "story"])

static func fragN():
	var _t1 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "fr") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	return J.m_min_v([(float(RIFT_FRAGS.size()) if RIFT_FRAGS is Array else J.length_(RIFT_FRAGS)), (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)])

static func memPick():
	var _f1 = func(x = null):
		return (mobOf((x.get("kind") if x is Dictionary else J.g(x, "kind"))) if (x is Array or x is Dictionary or (x and x == x)) else x)
	var _t2 = J.gi(J.mc_slice(J.mc_filter(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f1), (-1.0)), 0.0)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func mobOf(kind = null):
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.GATE_N)):
			break
		var _f2 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), kind)
		var m = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, i), "mobs"), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			return {"di": i, "m": m}
			pass
		pass
	return null

static func riftEvent():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(k = null):
		return ((not (k is String and k == "rmem")) if J.t((not (k is String and k == "rmem"))) else memPick())
	var _f2 = func(k_1 = null):
		return ((not (k_1 is String and k_1 == "rfrag")) if J.t((not (k_1 is String and k_1 == "rfrag"))) else J.lt(fragN(), (float(RIFT_FRAGS.size()) if RIFT_FRAGS is Array else J.length_(RIFT_FRAGS))))
	var _f3 = func(k_2 = null):
		return ((not (k_2 is String and k_2 == "rshrine")) if J.t((not (k_2 is String and k_2 == "rshrine"))) else (not J.t((r.get("tear") if r is Dictionary else J.g(r, "tear")))))
	var _f4 = func(k_3 = null):
		return ((not (k_3 is String and k_3 == "rfold")) if J.t((not (k_3 is String and k_3 == "rfold"))) else (not J.t((r.get("rfold") if r is Dictionary else J.g(r, "rfold")))))
	var ok = J.mc_filter(J.mc_filter(J.mc_filter(J.mc_filter(RIFT_EV_IDS, _f1), _f2), _f3), _f4)
	return ({"id": L_GameData.pick(ok)} if J.t((float(ok.size()) if ok is Array else J.length_(ok))) else null)

static func riftEvResolve(ev = null, ch = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "rfold") and (ch is String and ch == "skip")):
		var _o1 = r
		var _t2 = J.add((_o1.get("rift") if _o1 is Dictionary else J.g(_o1, "rift")), FOLD_SKIP)
		if _o1 is Dictionary: _o1["rift"] = _t2
		else: J.sk(_o1, "rift", _t2)
		if r is Dictionary: r["rfold"] = 1.0
		else: J.sk(r, "rfold", 1.0)
		L_GamePlayer.tally("riftFolds")
		return {"m": (("You step through the fold. This dive is now depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + "."), "c": "ok"}
		pass
	if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "rmem") and (ch is String and ch == "raise")):
		var x = memPick()
		var o = (mobOf((x.get("kind") if x is Dictionary else J.g(x, "kind"))) if (x is Array or x is Dictionary or (x and x == x)) else x)
		if not (o is Array or o is Dictionary or (o and o == o)):
			return null
			pass
		var lv = J.m_max_v([((x.get("lvl") if x is Dictionary else J.g(x, "lvl")) if J.t((x.get("lvl") if x is Dictionary else J.g(x, "lvl"))) else 1.0), (J.n(L_GameSkillsMarket.riftLvl((r.get("rift") if r is Dictionary else J.g(r, "rift")))) - 2.0)])
		var _o5 = L_GameData.S
		var _t6 = J.n((_o5.get("uid") if _o5 is Dictionary else J.g(_o5, "uid")))
		if _o5 is Dictionary: _o5["uid"] = _t6 + 1.0
		else: J.sk(_o5, "uid", _t6 + 1.0)
		J.mc_push((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), {"id": ("cm" + J.s((_t6 + 1.0))), "armed": L_GameData.isArmed((x.get("kind") if x is Dictionary else J.g(x, "kind"))), "name": (x.get("kind") if x is Dictionary else J.g(x, "kind")), "base": (x.get("kind") if x is Dictionary else J.g(x, "kind")), "role": J.gi((o.get("m") if o is Dictionary else J.g(o, "m")), 1.0), "rankI": (o.get("di") if o is Dictionary else J.g(o, "di")), "lvl": lv, "hf": J.gi((o.get("m") if o is Dictionary else J.g(o, "m")), 2.0), "af": J.gi((o.get("m") if o is Dictionary else J.g(o, "m")), 3.0), "boss": false, "elite": false, "tried": false, "result": null, "minion": null, "free": true, "mem": (x.get("nick") if x is Dictionary else J.g(x, "nick"))})
		L_GamePlayer.tally("riftMem")
		return {"m": (J.s((x.get("nick") if x is Dictionary else J.g(x, "nick"))) + " waits with the other bodies. Raising it costs no mana, and it remembers its name."), "c": "ok"}
		pass
	if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "rmem") and (ch is String and ch == "free")):
		var x_1 = memPick()
		var _f7 = func(m = null):
			if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				if m is Dictionary: m["hp"] = J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), J.add((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.2)))])
				else: J.sk(m, "hp", J.m_min_v([(m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), J.add((m.get("hp") if m is Dictionary else J.g(m, "hp")), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.2)))]))
				pass
		J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7)
		if J.eq(L_GamePantheon.faithOf(), "choir"):
			L_GamePantheon.deed("choir", J.div(J.div(J.n(MEM_DEV), J.n((L_GamePantheon.DEED_K.get("choir") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "choir")))), J.n(L_GameTown2.templeDev())))
			pass
		return {"m": (((("You let " + J.s(((x_1.get("nick") if x_1 is Dictionary else J.g(x_1, "nick")) if (x_1 is Array or x_1 is Dictionary or (x_1 and x_1 == x_1)) else "it"))) + " go. Your army mends") + (" and the Choir sings it home" if J.eq(L_GamePantheon.faithOf(), "choir") else "")) + "."), "c": "ok"}
		pass
	if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "rfrag") and (ch is String and ch == "read")):
		var n = fragN()
		if J.ge(n, (float(RIFT_FRAGS.size()) if RIFT_FRAGS is Array else J.length_(RIFT_FRAGS))):
			return null
			pass
		J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "fr", J.add(n, 1.0))
		L_GamePlayer.tally("riftFrags")
		var F = J.gi(RIFT_FRAGS, n)
		J.fcall(L_GameRuns.log_, [((J.s((F.get("t") if F is Dictionary else J.g(F, "t"))) + ": ") + J.s((F.get("m") if F is Dictionary else J.g(F, "m")))), "story"])
		return {"m": ((J.s((F.get("t") if F is Dictionary else J.g(F, "t"))) + ". ") + J.s((F.get("m") if F is Dictionary else J.g(F, "m")))), "c": "ok"}
		pass
	if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "rshrine") and (ch is String and ch == "tear")):
		if r is Dictionary: r["tear"] = 1.0
		else: J.sk(r, "tear", 1.0)
		if P_ is Dictionary: P_["hp"] = J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
		else: J.sk(P_, "hp", J.m_min_v([(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()]))
		L_GamePlayer.tally("tears")
		return {"m": "The seam opens. You feel thinner, and the Rift pays more.", "c": "ok"}
		pass
	return null

static func tearK():
	return (TEAR_HP if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tear"))) else 1.0)

