# Translated from src/game-rival-trials.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameRivalTrials
extends RefCounted

static var RIVAL_NAMES = null
static var RIVAL_KIND = null
static var RIVAL_AT = null
static var RIVAL_GAP = null
static var RIVAL_PUSH = null
static var RIVAL_THEFT = null
static var RIVAL_LV = null
static var RIVAL_HP = null
static var RIVAL_ATK = null
static var RIVAL_STEP = null
# R107: a New Game+ rival's HP and attack, as a share of the first game's (1 = as heavy). It was 0.8 while the rival was a
# wall at the levels a cycle meets it; C2's growth took the wall away (27 of 32 won at 0.8), so it is 1 again.
static var RIVAL_NGP = null
# The rival's HP and attack as you out-level the hardest gate open to you (C2): RIVAL_BASE at that gate's own level, times
# RIVAL_RISE[0] a level for the first RIVAL_RISE_AT[0] levels, RIVAL_RISE[1] to RIVAL_RISE_AT[1], then SB_GROW's slower
# climb. An army gains ~11% HP and as much attack a level, more while it fills up; the old +12% HP and flat attack left a
# wall at level 20-30 and nothing at 50.
static var RIVAL_BASE = null
static var RIVAL_RISE = null
static var RIVAL_RISE_AT = null
static var RIVAL_GOLD = null
static var RIVAL_ABIL = null
static var RIVAL_FOLLOW = null
static var RIVAL_STASH = null
static var RIVAL_FINE = null
static var RIVAL_LINES = null
static var RIVAL_TAUNT = null
static var rivalOpen = null
static var TRIAL_ROOMS = null
static var TRIAL_DOWN = null
static var TRIAL_TIERS = null
static var TRIAL_LOG = null
static var TRIAL_PAR = null
static var TRIAL_GATE = null

static func _top():
	RIVAL_NAMES = ["Morwen Ashgrave", "Corvin Hale", "Isolde Vey", "Silas Marrow", "Edric Thorne", "Agna Wexley"]
	RIVAL_KIND = "Rival Necromancer"
	RIVAL_AT = 4.0
	RIVAL_GAP = [12.0, 16.0]
	RIVAL_PUSH = 7.0
	RIVAL_THEFT = [2.0, 6.0]
	RIVAL_LV = 1.0
	RIVAL_HP = 24.0
	RIVAL_ATK = 10.0
	RIVAL_STEP = 0.04
	RIVAL_NGP = 1.0
	RIVAL_BASE = 0.17
	RIVAL_RISE = [1.19, 1.1]
	RIVAL_RISE_AT = [10.0, 32.0]
	RIVAL_GOLD = 2.0
	RIVAL_ABIL = "decree"
	RIVAL_FOLLOW = [2.0, 4.0]
	RIVAL_STASH = 6.0
	RIVAL_FINE = 0.1
	RIVAL_LINES = J.data("game_rival_trials", "RIVAL_LINES")
	RIVAL_TAUNT = {"theft": J.data("game_rival_trials", "RIVAL_TAUNT.theft"), "warn": ["Tomorrow, then. Bring the dead you still have.", "I have set a place for you. Do not keep me waiting.", "Come and see what your stolen dead have learned."], "beaten": ["You bleed ink like the rest of us. I will remember where.", "A win. Write it small. The book has many pages left.", "I am not finished. Neither is my ledger."], "won": [(RIVAL_LINES.get("win") if RIVAL_LINES is Dictionary else J.g(RIVAL_LINES, "win")), "Get up. I want you whole when I come for the rest.", "Your dead looked at me before they looked at you. Remember that."]}
	var _f1 = func():
		var _t9 = ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
		var _t10 = _t9
		if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)):
			var _t11 = L_GameAfter.succLive()
			_t10 = (_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else ((not ((J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"))) and J.t(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "end")))) and (J.ge(distinctClears(), L_GameAfter.rivalAt()) or ((not not (J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met")))) and J.ge(distinctClears(), 3.0)))))
		return _t10
	rivalOpen = _f1
	TRIAL_ROOMS = 4.0
	TRIAL_DOWN = 5.0
	TRIAL_TIERS = 3.0
	TRIAL_LOG = 8.0
	TRIAL_PAR = 8.0
	TRIAL_GATE = 5.0
	J.si(L_GameFaithStory.BOSS_LINES, RIVAL_KIND, [(RIVAL_LINES.get("hi") if RIVAL_LINES is Dictionary else J.g(RIVAL_LINES, "hi")), (RIVAL_LINES.get("bye") if RIVAL_LINES is Dictionary else J.g(RIVAL_LINES, "bye"))])
	J.si(L_GamePhasesTown.PHASE_LINES, RIVAL_KIND, (RIVAL_LINES.get("phase") if RIVAL_LINES is Dictionary else J.g(RIVAL_LINES, "phase")))
	var _f12 = func():
		var _t13 = (J.fcall(rivalOpen, []) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		var _t14 = ((not not J.t(J.g(rv(), "name"))) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13)
		return ((not not J.t(J.g(rv(), "met"))) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
	var _f15 = func():
		var _t16 = (trialOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((not not J.t(trialPlan())) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "rival", "t": "A rival", "m": "Another necromancer hunts your gates. Now and then they take the best body from a room before you can raise it. About every two weeks they wait in the boss room of a gate you have cleared: you are warned the day before, on the Gates page. Beat them for a legendary; their record is in the Ledger's Records.", "when": _f12}, {"id": "trial", "t": "Trials", "m": "The Throne of Ash has fallen, so each week now holds a Trial (Gates page): the same four rooms for every attempt that week, once a day. Fewer turns and fewer minions downed score better.", "when": _f15})

static func rivalTaunt(k = null, salt = null):
	if (J.t(L_GameAfter.succLive()) and ((k is String and k == "warn") or (k is String and k == "beaten"))):
		var t = L_GameAfter.succTaunt(k)
		if (t is Array or t is Dictionary or (t and t == t)):
			return t
		pass
	var L_ = J.gi(RIVAL_TAUNT, k)
	return (((J.s(J.g(rv(), "name")) + ": \"") + J.s(J.gi(L_, J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), salt, J.g(rv(), "enc"), (float(k.size()) if k is Array else J.length_(k)), 41.0), (float(L_.size()) if L_ is Array else J.length_(L_)))))) + "\"")

static func rivalWant():
	var n = {}
	for m in J.iter(((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else [])):
		if J.t(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role")))):
			J.si(n, (m.get("role") if m is Dictionary else J.g(m, "role")), J.add(J.add((J.gi(n, (m.get("role") if m is Dictionary else J.g(m, "role"))) if J.t(J.gi(n, (m.get("role") if m is Dictionary else J.g(m, "role")))) else 0.0), 1000.0), ((m.get("lvl") if m is Dictionary else J.g(m, "lvl")) if J.t((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))) else 0.0)))
			pass
		pass
	var best = null
	for k in J.keys(n):
		if (not (best is Array or best is Dictionary or (best and best == best)) or J.gt(J.gi(n, k), J.gi(n, best))):
			best = k
			pass
		pass
	return best

static func arcDef():
	return {"ch": 1.0, "op": {}, "wg": null, "ww": 0.0, "wl": 0.0, "rs": 0.0, "rw": 0.0, "f": 0.0, "sw": 0.0, "gu": 0.0, "gr": 0.0, "rd": 0.0, "pick": 0.0, "end": null, "ed": 0.0}

static func rivalDef():
	return {"name": "", "met": 0.0, "enc": 0.0, "wins": 0.0, "losses": 0.0, "thefts": 0.0, "page": (-1.0), "step": 0.0, "next": 0.0, "gi": (-1.0), "warned": 0.0, "done": 0.0, "steal": 0.0, "stash": [], "arc": arcDef()}

static func rv():
	if not J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))):
		if L_GameData.S is Dictionary: L_GameData.S["rival"] = rivalDef()
		else: J.sk(L_GameData.S, "rival", rivalDef())
		pass
	var s = J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ")
	return (s if ((((s is Array or s is Dictionary or (s and s == s)) and (L_GameAfter.SUCC_ON is Array or L_GameAfter.SUCC_ON is Dictionary or (L_GameAfter.SUCC_ON and L_GameAfter.SUCC_ON == L_GameAfter.SUCC_ON))) and J.t((s.get("met") if s is Dictionary else J.g(s, "met")))) and not J.t((s.get("gone") if s is Dictionary else J.g(s, "gone")))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))

static func distinctClears():   # R85: remembered while the answer is built
	if L_Native.render_memo:
		if L_Native.rm.has("distinctClears"):
			return L_Native.rm["distinctClears"]
		var mv = _distinctClears()
		L_Native.rm["distinctClears"] = mv
		return mv
	return _distinctClears()

static func _distinctClears():
	var _t1 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var _f2 = func(k = null):
		return J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), k)
	return J.length_(J.mc_filter(J.call_static("Object", "keys", [(_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {})]), _f2))

static func dayHash(_a0 = null, _a1 = null, _a2 = null, _a3 = null, _a4 = null, _a5 = null, _a6 = null, _a7 = null, _a8 = null, _a9 = null, _a10 = null, _a11 = null, _a12 = null, _a13 = null, _a14 = null, _a15 = null):
	var _arguments = J.rest_args([_a0, _a1, _a2, _a3, _a4, _a5, _a6, _a7, _a8, _a9, _a10, _a11, _a12, _a13, _a14, _a15])
	# the same 32-bit arithmetic in Godot's 64-bit ints (R54): only the low 32 bits are kept at each step
	var a := 2654435769
	for x in _arguments:
		a = (((a ^ int(J.bor(x, 0.0))) & 0xFFFFFFFF) * 2654435761) & 0xFFFFFFFF
		a = a ^ (a >> 15)
	a = (a * 2246822519) & 0xFFFFFFFF
	return float((a ^ (a >> 13)) & 0xFFFFFFFF)

static func rivalGap(salt = null):
	return J.add((RIVAL_GAP[0] if RIVAL_GAP is Array and RIVAL_GAP.size() > 0 else J.gi(RIVAL_GAP, 0.0)), J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), salt, L_GamePlayer.T_("rivalWins"), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 11.0), ((J.n((RIVAL_GAP[1] if RIVAL_GAP is Array and RIVAL_GAP.size() > 1 else J.gi(RIVAL_GAP, 1.0))) - J.n((RIVAL_GAP[0] if RIVAL_GAP is Array and RIVAL_GAP.size() > 0 else J.gi(RIVAL_GAP, 0.0)))) + 1.0)))

static func theftGap():
	return ((J.n(J.add((RIVAL_THEFT[0] if RIVAL_THEFT is Array and RIVAL_THEFT.size() > 0 else J.gi(RIVAL_THEFT, 0.0)), J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GamePlayer.T_("rivalThefts"), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 23.0), ((J.n((RIVAL_THEFT[1] if RIVAL_THEFT is Array and RIVAL_THEFT.size() > 1 else J.gi(RIVAL_THEFT, 1.0))) - J.n((RIVAL_THEFT[0] if RIVAL_THEFT is Array and RIVAL_THEFT.size() > 0 else J.gi(RIVAL_THEFT, 0.0)))) + 1.0)))) * (2.0 if J.t(L_GameAbbey.hasInsc("rival")) else 1.0)) * J.n(L_GameTown2.spyK()))

static func rivalGates():
	var _f1 = func(_D_ = null, i = null):
		return i
	var _f2 = func(i_1 = null):
		var _t3 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t(J.lt(i_1, L_GameData.GATE_N)) else J.lt(i_1, L_GameData.GATE_N))
		var _t4 = (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_1) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
		return (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, i_1), "unlock")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return J.mc_filter(J.mc_map(L_GameData.DUNGEONS, _f1), _f2)

static func rivalMeet(r = null):
	if not J.t(J.fcall(rivalOpen, [])):
		return false
	var g = rv()
	if (J.t((g.get("name") if g is Dictionary else J.g(g, "name"))) and J.t((g.get("met") if g is Dictionary else J.g(g, "met")))):
		return false
	if not J.t((g.get("name") if g is Dictionary else J.g(g, "name"))):
		if g is Dictionary: g["name"] = J.gi(RIVAL_NAMES, J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), L_GamePlayer.T_("clrN0"), 5.0), (float(RIVAL_NAMES.size()) if RIVAL_NAMES is Array else J.length_(RIVAL_NAMES))))
		else: J.sk(g, "name", J.gi(RIVAL_NAMES, J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), L_GamePlayer.T_("clrN0"), 5.0), (float(RIVAL_NAMES.size()) if RIVAL_NAMES is Array else J.length_(RIVAL_NAMES)))))
		pass
	if g is Dictionary: g["met"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(g, "met", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var m = (("A rival necromancer, " + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + ", has opened a ledger of their own. They will take bodies from your gates, and some days they will wait for you in one.")
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "bad"})
		pass
	else:
		L_GamePlayer.notify(m, "bad")
		pass
	L_GameFaithStory.unlockStory("rival0", (r if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))) else null))
	if (J.t(L_GameAfter.erOn()) and J.lt(J.g(L_GameRivalArc.arc(), "ch"), 2.0)):
		L_GameRivalArc.arcOpen(2.0, (r if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))) else null))
		pass
	rivalTick()
	return true

static func rivalTick():
	if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		L_GameAfter.succTick()
		pass
	if ((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) or not J.t(J.fcall(rivalOpen, []))):
		return null
	var g = rv()
	if (not J.t((g.get("name") if g is Dictionary else J.g(g, "name"))) or not J.t((g.get("met") if g is Dictionary else J.g(g, "met")))):
		rivalMeet()
		return null
	if ((not J.t((g.get("next") if g is Dictionary else J.g(g, "next"))) or J.lt((g.get("next") if g is Dictionary else J.g(g, "next")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) or (J.t((g.get("done") if g is Dictionary else J.g(g, "done"))) and J.ge((g.get("done") if g is Dictionary else J.g(g, "done")), (g.get("next") if g is Dictionary else J.g(g, "next"))))):
		if g is Dictionary: g["next"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(1.0))
		else: J.sk(g, "next", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(1.0)))
		if g is Dictionary: g["gi"] = (-1.0)
		else: J.sk(g, "gi", (-1.0))
		if g is Dictionary: g["warned"] = 0.0
		else: J.sk(g, "warned", 0.0)
		pass
	if not J.t((g.get("steal") if g is Dictionary else J.g(g, "steal"))):
		if g is Dictionary: g["steal"] = J.m_max_v([J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), theftGap()), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0)])
		else: J.sk(g, "steal", J.m_max_v([J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), theftGap()), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0)]))
		pass
	if (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0)) and J.lt((g.get("gi") if g is Dictionary else J.g(g, "gi")), 0.0)):
		var gs = rivalGates()
		if J.t((float(gs.size()) if gs is Array else J.length_(gs))):
			if g is Dictionary: g["gi"] = J.gi(gs, J.mod(dayHash((g.get("next") if g is Dictionary else J.g(g, "next")), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), (g.get("enc") if g is Dictionary else J.g(g, "enc")), 7.0), (float(gs.size()) if gs is Array else J.length_(gs))))
			else: J.sk(g, "gi", J.gi(gs, J.mod(dayHash((g.get("next") if g is Dictionary else J.g(g, "next")), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), (g.get("enc") if g is Dictionary else J.g(g, "enc")), 7.0), (float(gs.size()) if gs is Array else J.length_(gs)))))
			pass
		pass
	L_GameRivalArc.arcTick()
	if ((J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0)) and J.ge((g.get("gi") if g is Dictionary else J.g(g, "gi")), 0.0)) and (not J.eq((g.get("warned") if g is Dictionary else J.g(g, "warned")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		if g is Dictionary: g["warned"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(g, "warned", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePlayer.tally("rivalWarned")
		L_GamePlayer.notify(rivalTaunt("warn", (g.get("next") if g is Dictionary else J.g(g, "next"))), "bad")
		L_GamePlayer.notify(((((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " will wait for you in the boss room of the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (g.get("gi") if g is Dictionary else J.g(g, "gi"))), "name"))) + " tomorrow. Your first visit there will meet them instead of its master.") + (((" They bring " + J.s(L_GameBossKits.rivalKitName())) + ", shaped by the bodies they stole.") if J.t(L_GameBossKits.rivalKitName()) else "")), "bad")
		pass

static func rivalToday():
	var _t1 = (J.fcall(rivalOpen, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = ((not not J.t(J.g(rv(), "name"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.eq(J.g(rv(), "next"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.ge(J.g(rv(), "gi"), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.eq(J.g(rv(), "done"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return ((not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), J.g(rv(), "gi"))))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)

static func rivalWarned():
	var _t4 = rivalToday()
	var _t5 = _t4
	if not (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
		var _t6 = (J.fcall(rivalOpen, []) if (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
		var _t7 = ((not not J.t(J.g(rv(), "name"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		var _t8 = (J.ge(J.g(rv(), "gi"), 0.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		_t5 = (J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n(J.g(rv(), "next")) - 1.0)) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	return _t5

static func rivalHere(di = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _t1 = ((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r)))))
	var _t2 = ((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if J.t(((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = (rivalToday() if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.eq(J.g(rv(), "gi"), di) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func rivalFollowers():
	return (J.m_min_v([(RIVAL_FOLLOW[1] if RIVAL_FOLLOW is Array and RIVAL_FOLLOW.size() > 1 else J.gi(RIVAL_FOLLOW, 1.0)), J.add((RIVAL_FOLLOW[0] if RIVAL_FOLLOW is Array and RIVAL_FOLLOW.size() > 0 else J.gi(RIVAL_FOLLOW, 0.0)), J.m_floor(J.div(J.n(J.g(rv(), "step")), 2.0)))]) - (1.0 if J.t(L_GameAfter.succLive()) else 0.0))

# RIVAL_NGP in New Game+, 1 in the first game.
static func rivalNgpK():
	return float(RIVAL_NGP) if J.gt(L_GameData.S.get("ngp", 0.0) if L_GameData.S is Dictionary else 0.0, 0.0) else 1.0

static func rivalGrow(sg = null) -> float:
	# from the gate's first-game level, not sbFloor: the army it meets is as strong at a level in every cycle (RIVAL_NGP)
	var d := float(J.n(L_GameData.S.player.lvl)) - float(J.n(J.gi(L_GameData.SAFE, sg)))
	var g := float(L_GameData.SB_GROW)
	var a := float(RIVAL_RISE_AT[0])
	var b := float(RIVAL_RISE_AT[1])
	return float(RIVAL_BASE) * pow(float(RIVAL_RISE[0]), clampf(d, -4.0, a)) * pow(float(RIVAL_RISE[1]), clampf(d, a, b) - a) * (1.0 + g * maxf(d, b)) / (1.0 + g * b)

# The gate a room's foe attack and armor come from. A rival's room is built from the hardest gate open to you, so it hits
# and is armored like that gate wherever it waits (C2; before, the gate it stood in set both: easy in C, a wall in B).
static func powGate(r = null, di = null):
	return r.get("powg", di) if (r is Dictionary and J.t(r.get("rival"))) else di

static func makeRival(di = null, lvl = null):
	var g = rv()
	var sg_ = J.m_max_v([di, L_GamePhasesTown.topGate()])
	var L_ = J.m_max_v([J.add(lvl, 2.0), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), RIVAL_LV)])
	var st = L_GameMakes.foe(L_GamePlayer.mobStats(sg_, L_, 1.0, 1.0, true, false), L_GameMakes.RIVAL_K)
	var grow = rivalGrow(sg_) * (1.0 + J.n(RIVAL_STEP) * J.n(g.get("step")))
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": (g.get("name") if g is Dictionary else J.g(g, "name")), "base": RIVAL_KIND, "role": "reaper", "rankI": sg_, "lvl": L_, "hf": 1.0, "af": 1.0, "boss": true, "elite": false, "rival": true, "dead": false, "maxHp": 1.0, "hp": 1.0, "atk": 1.0}
	var _t5 = J.m_round((((J.n((st.get("hp") if st is Dictionary else J.g(st, "hp"))) * J.n(RIVAL_HP)) * J.n(grow)) * J.n(L_GameAfter.succK())) * rivalNgpK())
	if e is Dictionary: e["hp"] = _t5
	else: J.sk(e, "hp", _t5)
	if e is Dictionary: e["maxHp"] = _t5
	else: J.sk(e, "maxHp", _t5)
	if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((((J.n((st.get("atk") if st is Dictionary else J.g(st, "atk"))) * J.n(RIVAL_ATK)) * J.n(grow)) * J.n(L_GameAfter.succK()) * rivalNgpK()))])
	else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((((J.n((st.get("atk") if st is Dictionary else J.g(st, "atk"))) * J.n(RIVAL_ATK)) * J.n(grow)) * J.n(L_GameAfter.succK()) * rivalNgpK()))]))
	L_GameGateRules.giveAbility(e, RIVAL_ABIL)
	var rk = L_GameBossKits.rivalKitMove()
	if (rk is Array or rk is Dictionary or (rk and rk == rk)):
		L_GameBossKits.giveKit(e, [RIVAL_ABIL, J.gi(L_GameBossKits.RIVAL_MOVE, rk)])
		pass
	return e

static func rivalRoom(list = null, di = null, lvl = null):
	var g = rv()
	var riv = makeRival(di, lvl)
	J.mc_push(list, riv)
	rivalFollowersAdd(list, di, riv)
	if g is Dictionary: g["done"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(g, "done", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rival", true)
	J.sk(L_GameData.S.run, "powg", J.m_max_v([di, L_GamePhasesTown.topGate()]))
	L_GamePlayer.tally("rivalMet")
	if J.t(L_GameAfter.succLive()):
		L_GamePlayer.tally("succMetN")
		pass

static func rivalFollowersAdd(list = null, di = null, riv = null):
	var g = rv()
	var D_ = J.gi(L_GameData.DUNGEONS, di)
	var sg_ = J.m_max_v([di, L_GamePhasesTown.topGate()])
	var _f1 = func(m = null):
		return J.gt((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))) if J.t(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))) else 0.0), 0.0)
	var met = J.mc_filter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f1)
	var pool = (met if J.t((float(met.size()) if met is Array else J.length_(met))) else (D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")))
	var _f2 = func(a = null, b = null):
		return (J.n(J.eq((b.get("di") if b is Dictionary else J.g(b, "di")), di)) - J.n(J.eq((a.get("di") if a is Dictionary else J.g(a, "di")), di)))
	var bodies = J.mc_sort(J.mc_reverse(J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")))), _f2)
	var stake = (J.g(J.g(L_GameRivalArc.arc(), "wg"), "sk") if (J.eq(J.typeof_(J.fv(L_GameRivalArc.wagerLive)), "function") and J.t(L_GameRivalArc.wagerLive())) else null)
	for b_1 in J.iter(bodies):
		if J.gt((float(list.size()) if list is Array else J.length_(list)), rivalFollowers()):
			break
			pass
		if ((stake is Array or stake is Dictionary or (stake and stake == stake)) and J.eq(((((J.s((b_1.get("day") if b_1 is Dictionary else J.g(b_1, "day"))) + ":") + J.s((b_1.get("di") if b_1 is Dictionary else J.g(b_1, "di")))) + ":") + J.s((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")))), stake)):
			continue
			pass
		var _f3 = func(x = null):
			return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "mender")
		if (J.eq((b_1.get("role") if b_1 is Dictionary else J.g(b_1, "role")), "mender") and J.mc_some(list, _f3)):
			continue
			pass
		var s = L_GamePlayer.mobStats(sg_, (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl")), (b_1.get("hf") if b_1 is Dictionary else J.g(b_1, "hf")), (b_1.get("af") if b_1 is Dictionary else J.g(b_1, "af")), false, (b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite")))
		var _o6 = L_GameData.S
		var _t7 = J.n((_o6.get("uid") if _o6 is Dictionary else J.g(_o6, "uid")))
		if _o6 is Dictionary: _o6["uid"] = _t7 + 1.0
		else: J.sk(_o6, "uid", _t7 + 1.0)
		var e = {"id": ("e" + J.s((_t7 + 1.0))), "name": (b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")), "base": (b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base")), "role": (b_1.get("role") if b_1 is Dictionary else J.g(b_1, "role")), "rankI": (b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI")), "lvl": (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl")), "hf": (b_1.get("hf") if b_1 is Dictionary else J.g(b_1, "hf")), "af": (b_1.get("af") if b_1 is Dictionary else J.g(b_1, "af")), "boss": false, "elite": (b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite")), "follower": true, "stash": 1.0, "sk": ((((J.s((b_1.get("day") if b_1 is Dictionary else J.g(b_1, "day"))) + ":") + J.s((b_1.get("di") if b_1 is Dictionary else J.g(b_1, "di")))) + ":") + J.s((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")))), "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}
		if J.t((b_1.get("aff") if b_1 is Dictionary else J.g(b_1, "aff"))):
			if e is Dictionary: e["aff"] = J.mc_slice((b_1.get("aff") if b_1 is Dictionary else J.g(b_1, "aff")))
			else: J.sk(e, "aff", J.mc_slice((b_1.get("aff") if b_1 is Dictionary else J.g(b_1, "aff"))))
			pass
		if J.t((b_1.get("cd") if b_1 is Dictionary else J.g(b_1, "cd"))):
			if e is Dictionary: e["scd"] = (b_1.get("cd") if b_1 is Dictionary else J.g(b_1, "cd"))
			else: J.sk(e, "scd", (b_1.get("cd") if b_1 is Dictionary else J.g(b_1, "cd")))
			pass
		J.mc_push(list, e)
		pass
	var i = ((float(list.size()) if list is Array else J.length_(list)) - 1.0)
	var _first8 = true
	while true:
		if not _first8:
			i = J.n(i) + 1.0
			pass
		_first8 = false
		if not (J.lt(i, rivalFollowers())):
			break
		var t = J.gi(pool, J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), i, (g.get("enc") if g is Dictionary else J.g(g, "enc")), 3.0), (float(pool.size()) if pool is Array else J.length_(pool))))
		var _f9 = func(x_1 = null):
			return J.eq((x_1.get("role") if x_1 is Dictionary else J.g(x_1, "role")), "mender")
		if (J.eq((t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "mender") and J.mc_some(list, _f9)):
			var _f10 = func(m_1 = null):
				return (not J.eq((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), "mender"))
			var o = J.mc_filter(pool, _f10)
			var _f11 = func(m_2 = null):
				return (not J.eq((m_2[1] if m_2 is Array and m_2.size() > 1 else J.gi(m_2, 1.0)), "mender"))
			var o2 = (o if J.t((float(o.size()) if o is Array else J.length_(o))) else J.mc_filter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f11))
			t = J.gi(o2, J.mod(i, (float(o2.size()) if o2 is Array else J.length_(o2))))
			pass
		var s_1 = L_GamePlayer.mobStats(sg_, (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl")), (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), false, false)
		var _o14 = L_GameData.S
		var _t15 = J.n((_o14.get("uid") if _o14 is Dictionary else J.g(_o14, "uid")))
		if _o14 is Dictionary: _o14["uid"] = _t15 + 1.0
		else: J.sk(_o14, "uid", _t15 + 1.0)
		J.mc_push(list, {"id": ("e" + J.s((_t15 + 1.0))), "name": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "base": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "role": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "rankI": di, "lvl": (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl")), "hf": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "af": (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), "boss": false, "elite": false, "follower": true, "maxHp": (s_1.get("hp") if s_1 is Dictionary else J.g(s_1, "hp")), "hp": (s_1.get("hp") if s_1 is Dictionary else J.g(s_1, "hp")), "atk": (s_1.get("atk") if s_1 is Dictionary else J.g(s_1, "atk")), "dead": false})
		pass
	L_GameAfter.rcFollowers(list, di, riv)

static func rivalLegend():
	var _f1 = func(x = null):
		return ((not J.t(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "uq"))) if J.t(J.eq(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "tier"), 4.0)) else J.eq(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "tier"), 4.0))
	var rows = J.mc_filter(L_GameData.tableFor(L_GamePhasesTown.topGate(), "reaper", true, false), _f1)
	var _f2 = func(d = null):
		var _t3 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
		return ((not J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), L_GameData.ABBEY)) if J.t((J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else (J.eq((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	return (L_GameData.pickNorm(rows) if J.t((float(rows.size()) if rows is Array else J.length_(rows))) else J.g(L_GameData.pick(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f2)), "id"))

static func rivalBeaten(_e = null, r = null):
	var g = rv()
	var _o1 = g
	var _t2 = J.n((_o1.get("wins") if _o1 is Dictionary else J.g(_o1, "wins")))
	if _o1 is Dictionary: _o1["wins"] = _t2 + 1.0
	else: J.sk(_o1, "wins", _t2 + 1.0)
	var _o3 = g
	var _t4 = J.n((_o3.get("enc") if _o3 is Dictionary else J.g(_o3, "enc")))
	if _o3 is Dictionary: _o3["enc"] = _t4 + 1.0
	else: J.sk(_o3, "enc", _t4 + 1.0)
	var _o5 = g
	var _t6 = J.n((_o5.get("step") if _o5 is Dictionary else J.g(_o5, "step")))
	if _o5 is Dictionary: _o5["step"] = _t6 + 1.0
	else: J.sk(_o5, "step", _t6 + 1.0)
	L_GamePlayer.tally("rivalWins")
	if r is Dictionary: r["rivalWon"] = true
	else: J.sk(r, "rivalWon", true)
	var _o7 = L_GameRivalArc.arc()
	var _t8 = J.n((_o7.get("f") if _o7 is Dictionary else J.g(_o7, "f")))
	if _o7 is Dictionary: _o7["f"] = _t8 + 1.0
	else: J.sk(_o7, "f", _t8 + 1.0)
	L_GameRivalArc.wagerSettle(true, r)
	var id = rivalLegend()
	var it = L_GameRuns.addItem(id, L_GameData.rollItem(id, true))
	if (it is Array or it is Dictionary or (it and it == it)):
		J.mc_push((r.get("spoils") if r is Dictionary else J.g(r, "spoils")), (it.get("u") if it is Dictionary else J.g(it, "u")))
		if r is Dictionary: r["items"] = J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0)
		else: J.sk(r, "items", J.add(((r.get("items") if r is Dictionary else J.g(r, "items")) if J.t((r.get("items") if r is Dictionary else J.g(r, "items"))) else 0.0), 1.0))
		pass
	else:
		J.mc_push((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")), J.g(J.gi(L_GameData.ITEM, id), "name"))
		pass
	if J.ge((g.get("page") if g is Dictionary else J.g(g, "page")), 0.0):
		var P0 = J.gi(L_GameFaithStory.LORE_PAGES, (g.get("page") if g is Dictionary else J.g(g, "page")))
		if r is Dictionary: r["rivalPage"] = (g.get("page") if g is Dictionary else J.g(g, "page"))
		else: J.sk(r, "rivalPage", (g.get("page") if g is Dictionary else J.g(g, "page")))
		if g is Dictionary: g["page"] = (-1.0)
		else: J.sk(g, "page", (-1.0))
		J.fcall(L_GameRuns.log_, [(((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " drops the page they took: \"") + J.s(((P0.get("t") if P0 is Dictionary else J.g(P0, "t")) if (P0 is Array or P0 is Dictionary or (P0 and P0 == P0)) else ""))) + "\". It is yours again."), "ok"])
		pass
	if g is Dictionary: g["next"] = J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(2.0)), RIVAL_PUSH)
	else: J.sk(g, "next", J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(2.0)), RIVAL_PUSH))
	if g is Dictionary: g["gi"] = (-1.0)
	else: J.sk(g, "gi", (-1.0))
	if g is Dictionary: g["warned"] = 0.0
	else: J.sk(g, "warned", 0.0)
	L_GamePlayer.moment((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " retreats"), "gold")
	J.fcall(L_GameRuns.log_, [(J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " retreats into the dark, and the Ledger writes the win in red."), "story"])
	J.fcall(L_GameRuns.log_, [rivalTaunt("beaten", (g.get("wins") if g is Dictionary else J.g(g, "wins"))), "boss"])
	L_GameAfter.rcBeaten(r)
	if J.t(L_GameAfter.succLive()):
		L_GamePlayer.tally("succWins")
		L_GameAfter.succLeave(r)
		pass

static func rivalLost(r = null):
	var g = rv()
	var di = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var _o1 = g
	var _t2 = J.n((_o1.get("losses") if _o1 is Dictionary else J.g(_o1, "losses")))
	if _o1 is Dictionary: _o1["losses"] = _t2 + 1.0
	else: J.sk(_o1, "losses", _t2 + 1.0)
	var _o3 = g
	var _t4 = J.n((_o3.get("enc") if _o3 is Dictionary else J.g(_o3, "enc")))
	if _o3 is Dictionary: _o3["enc"] = _t4 + 1.0
	else: J.sk(_o3, "enc", _t4 + 1.0)
	L_GamePlayer.tally("rivalLosses")
	if J.t(L_GameAfter.succLive()):
		L_GamePlayer.tally("succLosses")
		pass
	if g is Dictionary: g["next"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(3.0))
	else: J.sk(g, "next", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), rivalGap(3.0)))
	if g is Dictionary: g["gi"] = (-1.0)
	else: J.sk(g, "gi", (-1.0))
	if g is Dictionary: g["warned"] = 0.0
	else: J.sk(g, "warned", 0.0)
	var m = null
	if (J.gt(((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), 0.0) and J.lt((g.get("page") if g is Dictionary else J.g(g, "page")), 0.0)):
		if g is Dictionary: g["page"] = J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g.get("losses") if g is Dictionary else J.g(g, "losses")), (L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 9.0), (L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")))
		else: J.sk(g, "page", J.mod(dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g.get("losses") if g is Dictionary else J.g(g, "losses")), (L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 9.0), (L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))))
		m = (((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " takes a torn page from your Ledger: \"") + J.s(J.g(J.gi(L_GameFaithStory.LORE_PAGES, (g.get("page") if g is Dictionary else J.g(g, "page"))), "t"))) + "\". Beat them to get it back.")
		pass
	else:
		var f = J.m_min_v([J.m_round((J.n(J.g(L_GameData.S, "gold")) * J.n(RIVAL_FINE))), clearGold(di)])
		J.sk_acc(L_GameData.S, "gold", J.m_max_v([0.0, (J.n(J.g(L_GameData.S, "gold")) - J.n(f))]))
		m = (((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " takes ") + J.s(f)) + " gold from your purse.")
		pass
	J.fcall(L_GameRuns.log_, [rivalTaunt("won", (g.get("losses") if g is Dictionary else J.g(g, "losses"))), "boss"])
	L_GamePlayer.notify(m, "bad")
	if r is Dictionary: r["rivalLost"] = true
	else: J.sk(r, "rivalLost", true)
	var _o5 = L_GameRivalArc.arc()
	var _t6 = J.n((_o5.get("f") if _o5 is Dictionary else J.g(_o5, "f")))
	if _o5 is Dictionary: _o5["f"] = _t6 + 1.0
	else: J.sk(_o5, "f", _t6 + 1.0)
	L_GameRivalArc.wagerSettle(false, null)
	L_GameRivalArc.arcTick()

static func rivalStanding(r = null):
	var _f1 = func(e = null):
		return (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))) else (e.get("rival") if e is Dictionary else J.g(e, "rival")))
	return (not not (((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("rival") if r is Dictionary else J.g(r, "rival")))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)))

static func rivalTheft(r = null):
	if (((((((((not J.t(J.fcall(rivalOpen, [])) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) or J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) or J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) or J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0)):
		return null
	var g = rv()
	if (((not J.t((g.get("name") if g is Dictionary else J.g(g, "name"))) or not J.t((g.get("met") if g is Dictionary else J.g(g, "met")))) or not J.t((g.get("steal") if g is Dictionary else J.g(g, "steal")))) or J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g.get("steal") if g is Dictionary else J.g(g, "steal")))):
		return null
	var _f1 = func(c = null):
		return (not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))))
	var open = J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1)
	if ((float(open.size()) if open is Array else J.length_(open)) < 2.0):
		return null
	var w = rivalWant()
	var _f2 = func(x = null):
		return (not J.t((x.get("boss") if x is Dictionary else J.g(x, "boss"))))
	var _f3 = func(a = null, b = null):
		return ((J.n(J.eq((b.get("role") if b is Dictionary else J.g(b, "role")), w)) - J.n(J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), w))) if J.t((J.n(J.eq((b.get("role") if b is Dictionary else J.g(b, "role")), w)) - J.n(J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), w)))) else (J.n(L_GameRuns.bodyValue(b)) - J.n(L_GameRuns.bodyValue(a))))
	var c_1 = J.gi(J.mc_sort(J.mc_filter(open, _f2), _f3), 0.0)
	if not (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)):
		return null
	if c_1 is Dictionary: c_1["tried"] = true
	else: J.sk(c_1, "tried", true)
	if c_1 is Dictionary: c_1["result"] = "taken"
	else: J.sk(c_1, "result", "taken")
	if c_1 is Dictionary: c_1["taken"] = (g.get("name") if g is Dictionary else J.g(g, "name"))
	else: J.sk(c_1, "taken", (g.get("name") if g is Dictionary else J.g(g, "name")))
	var _o4 = g
	var _t5 = J.n((_o4.get("thefts") if _o4 is Dictionary else J.g(_o4, "thefts")))
	if _o4 is Dictionary: _o4["thefts"] = _t5 + 1.0
	else: J.sk(_o4, "thefts", _t5 + 1.0)
	L_GamePlayer.tally("rivalThefts")
	if g is Dictionary: g["steal"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), theftGap())
	else: J.sk(g, "steal", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), theftGap()))
	var b_1 = {"base": (c_1.get("base") if c_1 is Dictionary else J.g(c_1, "base")), "name": (c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name")), "role": (c_1.get("role") if c_1 is Dictionary else J.g(c_1, "role")), "rankI": (c_1.get("rankI") if c_1 is Dictionary else J.g(c_1, "rankI")), "hf": (c_1.get("hf") if c_1 is Dictionary else J.g(c_1, "hf")), "af": (c_1.get("af") if c_1 is Dictionary else J.g(c_1, "af")), "elite": (not not J.t((c_1.get("elite") if c_1 is Dictionary else J.g(c_1, "elite")))), "di": (r.get("di") if r is Dictionary else J.g(r, "di")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
	if (J.t((c_1.get("aff") if c_1 is Dictionary else J.g(c_1, "aff"))) and J.t(J.length_((c_1.get("aff") if c_1 is Dictionary else J.g(c_1, "aff"))))):
		if b_1 is Dictionary: b_1["aff"] = J.mc_slice((c_1.get("aff") if c_1 is Dictionary else J.g(c_1, "aff")))
		else: J.sk(b_1, "aff", J.mc_slice((c_1.get("aff") if c_1 is Dictionary else J.g(c_1, "aff"))))
		pass
	if J.t((c_1.get("cd") if c_1 is Dictionary else J.g(c_1, "cd"))):
		if b_1 is Dictionary: b_1["cd"] = (c_1.get("cd") if c_1 is Dictionary else J.g(c_1, "cd"))
		else: J.sk(b_1, "cd", (c_1.get("cd") if c_1 is Dictionary else J.g(c_1, "cd")))
		pass
	J.mc_push((g.get("stash") if g is Dictionary else J.g(g, "stash")), b_1)
	if g is Dictionary: g["stash"] = J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(RIVAL_STASH)))
	else: J.sk(g, "stash", J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(RIVAL_STASH))))
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " was here before you: the body of ") + J.s((c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name")))) + " is taken. It will raise them against you."), "c": "bad"}, {"m": rivalTaunt("theft", (g.get("thefts") if g is Dictionary else J.g(g, "thefts"))), "c": "bad"})
	return c_1

static func rivalReclaim(e = null, c = null):
	if J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))):
		J.del(c, "cd")
		pass
	if J.t((e.get("scd") if e is Dictionary else J.g(e, "scd"))):
		if c is Dictionary: c["cd"] = (e.get("scd") if e is Dictionary else J.g(e, "scd"))
		else: J.sk(c, "cd", (e.get("scd") if e is Dictionary else J.g(e, "scd")))
		pass
	if c is Dictionary: c["recl"] = 1.0
	else: J.sk(c, "recl", 1.0)
	var g = rv()
	var _f1 = func(b = null):
		return J.eq(((((J.s((b.get("day") if b is Dictionary else J.g(b, "day"))) + ":") + J.s((b.get("di") if b is Dictionary else J.g(b, "di")))) + ":") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))), (e.get("sk") if e is Dictionary else J.g(e, "sk")))
	var i = J.mc_findIndex((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f1)
	if J.ge(i, 0.0):
		J.mc_splice((g.get("stash") if g is Dictionary else J.g(g, "stash")), i, 1.0)
		pass

static func rivalFix(g = null):
	var d = rivalDef()
	var o = ((g.get("rival") if g is Dictionary else J.g(g, "rival")) if ((J.t((g.get("rival") if g is Dictionary else J.g(g, "rival"))) and J.eq(J.typeof_((g.get("rival") if g is Dictionary else J.g(g, "rival"))), "object")) and not J.call_static("Array", "isArray", [(g.get("rival") if g is Dictionary else J.g(g, "rival"))])) else {})
	var _f1 = func(v = null, def = null):
		return (J.m_floor(v) if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else def)
	var n = _f1
	var out = rivalDef()
	if out is Dictionary: out["name"] = ((o.get("name") if o is Dictionary else J.g(o, "name")) if (J.eq(J.typeof_((o.get("name") if o is Dictionary else J.g(o, "name"))), "string") and J.mc_includes(RIVAL_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name")))) else "")
	else: J.sk(out, "name", ((o.get("name") if o is Dictionary else J.g(o, "name")) if (J.eq(J.typeof_((o.get("name") if o is Dictionary else J.g(o, "name"))), "string") and J.mc_includes(RIVAL_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name")))) else ""))
	for k in J.iter(["met", "enc", "wins", "losses", "thefts", "step", "next", "warned", "done", "steal"]):
		J.si(out, k, J.m_max_v([0.0, J.fcall(n, [J.gi(o, k), J.gi(d, k)])]))
		pass
	if out is Dictionary: out["page"] = J.fcall(n, [(o.get("page") if o is Dictionary else J.g(o, "page")), (-1.0)])
	else: J.sk(out, "page", J.fcall(n, [(o.get("page") if o is Dictionary else J.g(o, "page")), (-1.0)]))
	if not (J.ge((out.get("page") if out is Dictionary else J.g(out, "page")), 0.0) and J.lt((out.get("page") if out is Dictionary else J.g(out, "page")), ((g.get("pages") if g is Dictionary else J.g(g, "pages")) if J.t((g.get("pages") if g is Dictionary else J.g(g, "pages"))) else 0.0))):
		if out is Dictionary: out["page"] = (-1.0)
		else: J.sk(out, "page", (-1.0))
		pass
	if out is Dictionary: out["gi"] = J.fcall(n, [(o.get("gi") if o is Dictionary else J.g(o, "gi")), (-1.0)])
	else: J.sk(out, "gi", J.fcall(n, [(o.get("gi") if o is Dictionary else J.g(o, "gi")), (-1.0)]))
	if not J.t(J.gi(L_GameData.RK, (out.get("gi") if out is Dictionary else J.g(out, "gi")))):
		if out is Dictionary: out["gi"] = (-1.0)
		else: J.sk(out, "gi", (-1.0))
		pass
	if not J.t((out.get("name") if out is Dictionary else J.g(out, "name"))):
		if out is Dictionary: out["met"] = 0.0
		else: J.sk(out, "met", 0.0)
		pass
	var _f2 = func(b = null):
		for D_ in J.iter(L_GameData.DUNGEONS):
			var _f3 = func(x = null):
				return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), b)
			var m = J.mc_find((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f3)
			if (m is Array or m is Dictionary or (m and m == m)):
				return m
			pass
		return null
	var mob = _f2
	var _f4 = func(b_1 = null):
		return (J.fcall(mob, [(b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base"))]) if J.t((J.eq(J.typeof_(b_1), "object") if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else b_1)) else (J.eq(J.typeof_(b_1), "object") if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else b_1))
	var _f5 = func(b_2 = null):
		var m_1 = J.fcall(mob, [(b_2.get("base") if b_2 is Dictionary else J.g(b_2, "base"))])
		var x_1 = {"base": (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), "name": (J.mc_slice((b_2.get("name") if b_2 is Dictionary else J.g(b_2, "name")), 0.0, 60.0) if (J.eq(J.typeof_((b_2.get("name") if b_2 is Dictionary else J.g(b_2, "name"))), "string") and J.t((b_2.get("name") if b_2 is Dictionary else J.g(b_2, "name")))) else (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0))), "role": (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), "rankI": (J.fcall(n, [(b_2.get("rankI") if b_2 is Dictionary else J.g(b_2, "rankI")), 0.0]) if J.t(J.gi(L_GameData.RK, J.fcall(n, [(b_2.get("rankI") if b_2 is Dictionary else J.g(b_2, "rankI")), (-1.0)]))) else 0.0), "hf": (m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "af": (m_1[3] if m_1 is Array and m_1.size() > 3 else J.gi(m_1, 3.0)), "elite": (not not J.t((b_2.get("elite") if b_2 is Dictionary else J.g(b_2, "elite")))), "di": 0.0, "day": J.m_max_v([0.0, J.fcall(n, [(b_2.get("day") if b_2 is Dictionary else J.g(b_2, "day")), 0.0])])}
		if x_1 is Dictionary: x_1["di"] = (J.fcall(n, [(b_2.get("di") if b_2 is Dictionary else J.g(b_2, "di")), 0.0]) if J.t(J.gi(L_GameData.RK, J.fcall(n, [(b_2.get("di") if b_2 is Dictionary else J.g(b_2, "di")), (-1.0)]))) else (x_1.get("rankI") if x_1 is Dictionary else J.g(x_1, "rankI")))
		else: J.sk(x_1, "di", (J.fcall(n, [(b_2.get("di") if b_2 is Dictionary else J.g(b_2, "di")), 0.0]) if J.t(J.gi(L_GameData.RK, J.fcall(n, [(b_2.get("di") if b_2 is Dictionary else J.g(b_2, "di")), (-1.0)]))) else (x_1.get("rankI") if x_1 is Dictionary else J.g(x_1, "rankI"))))
		if (J.eq(J.typeof_((b_2.get("mine") if b_2 is Dictionary else J.g(b_2, "mine"))), "string") and J.t((b_2.get("mine") if b_2 is Dictionary else J.g(b_2, "mine")))):
			if x_1 is Dictionary: x_1["mine"] = L_GamePhasesTown.cleanNick((b_2.get("mine") if b_2 is Dictionary else J.g(b_2, "mine")))
			else: J.sk(x_1, "mine", L_GamePhasesTown.cleanNick((b_2.get("mine") if b_2 is Dictionary else J.g(b_2, "mine"))))
			pass
		var _f6 = func(k_1 = null):
			return J.gi(L_GamePhasesTown.AFFIX, k_1)
		var a = (J.mc_filter((b_2.get("aff") if b_2 is Dictionary else J.g(b_2, "aff")), _f6) if J.call_static("Array", "isArray", [(b_2.get("aff") if b_2 is Dictionary else J.g(b_2, "aff"))]) else [])
		if J.t((float(a.size()) if a is Array else J.length_(a))):
			if x_1 is Dictionary: x_1["aff"] = a
			else: J.sk(x_1, "aff", a)
			pass
		if J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (b_2.get("cd") if b_2 is Dictionary else J.g(b_2, "cd")))):
			if x_1 is Dictionary: x_1["cd"] = (b_2.get("cd") if b_2 is Dictionary else J.g(b_2, "cd"))
			else: J.sk(x_1, "cd", (b_2.get("cd") if b_2 is Dictionary else J.g(b_2, "cd")))
			pass
		return x_1
	if out is Dictionary: out["stash"] = J.mc_slice(J.mc_map(J.mc_filter(((o.get("stash") if o is Dictionary else J.g(o, "stash")) if J.call_static("Array", "isArray", [(o.get("stash") if o is Dictionary else J.g(o, "stash"))]) else []), _f4), _f5), (-J.n(RIVAL_STASH)))
	else: J.sk(out, "stash", J.mc_slice(J.mc_map(J.mc_filter(((o.get("stash") if o is Dictionary else J.g(o, "stash")) if J.call_static("Array", "isArray", [(o.get("stash") if o is Dictionary else J.g(o, "stash"))]) else []), _f4), _f5), (-J.n(RIVAL_STASH))))
	if out is Dictionary: out["arc"] = L_GameRivalArc.arcFix((o.get("arc") if o is Dictionary else J.g(o, "arc")), out)
	else: J.sk(out, "arc", L_GameRivalArc.arcFix((o.get("arc") if o is Dictionary else J.g(o, "arc")), out))
	if J.t((o.get("succ") if o is Dictionary else J.g(o, "succ"))):
		var s = L_GameAfter.succFix((o.get("succ") if o is Dictionary else J.g(o, "succ")), g)
		if (s is Array or s is Dictionary or (s and s == s)):
			if out is Dictionary: out["succ"] = s
			else: J.sk(out, "succ", s)
			pass
		pass
	else:
		if (J.eq(J.g((out.get("arc") if out is Dictionary else J.g(out, "arc")), "end"), "ended") and J.t(J.g((out.get("arc") if out is Dictionary else J.g(out, "arc")), "ed"))):
			if out is Dictionary: out["succ"] = L_GameAfter.succNew(J.g((out.get("arc") if out is Dictionary else J.g(out, "arc")), "ed"))
			else: J.sk(out, "succ", L_GameAfter.succNew(J.g((out.get("arc") if out is Dictionary else J.g(out, "arc")), "ed")))
			pass
	if g is Dictionary: g["rival"] = out
	else: J.sk(g, "rival", out)

static func rivalNgp(o = null):
	var _t1 = L_GameAfter.rivalNgpSucc(o)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else J.call_static("Object", "assign", [rivalDef(), ({"name": (o.get("name") if o is Dictionary else J.g(o, "name")), "met": (o.get("met") if o is Dictionary else J.g(o, "met")), "enc": (o.get("enc") if o is Dictionary else J.g(o, "enc")), "wins": (o.get("wins") if o is Dictionary else J.g(o, "wins")), "losses": (o.get("losses") if o is Dictionary else J.g(o, "losses")), "thefts": (o.get("thefts") if o is Dictionary else J.g(o, "thefts")), "page": (o.get("page") if o is Dictionary else J.g(o, "page"))} if (o is Array or o is Dictionary or (o and o == o)) else {}), ({"arc": J.call_static("Object", "assign", [arcDef(), {"ch": 5.0, "end": J.g((o.get("arc") if o is Dictionary else J.g(o, "arc")), "end"), "ed": J.g((o.get("arc") if o is Dictionary else J.g(o, "arc")), "ed")}])} if (((o is Array or o is Dictionary or (o and o == o)) and J.t((o.get("arc") if o is Dictionary else J.g(o, "arc")))) and J.t(J.g((o.get("arc") if o is Dictionary else J.g(o, "arc")), "end"))) else {})]))

static func clearGold(di = null):
	return J.m_round((((20.0 * (1.0 + (J.n(J.add(J.g(J.gi(L_GameData.RK, di), "lv"), 1.0)) * 0.5))) * (1.0 + (J.n(di) * 0.5))) * J.n(L_GameData.ngpReward())))

static func clearDust(di = null):
	return J.m_round(((6.0 + J.m_floor(J.div(J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), 4.0))) * (1.0 + (J.n(L_GamePhasesTown.BOUNTY_GATE) * J.n(di)))))

static func trialHearts(t = null):
	return (1.0 + J.bor(t, 0.0))

static func trialHeartKey(di = null):
	return ("b:" + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "boss"), 0.0)))

static func trialDef():
	return {"cur": null, "day": 0.0, "log": [], "best": null}

static func tri():
	if not J.t((L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials"))):
		if L_GameData.S is Dictionary: L_GameData.S["trials"] = trialDef()
		else: J.sk(L_GameData.S, "trials", trialDef())
		pass
	return (L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials"))

static func trialOpen():
	var _t2 = ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t3 = _t2
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		_t3 = (J.gt(L_GamePlayer.T_("clrN5"), 0.0) or (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0)))))
	return _t3

static func trialWeek():
	return (J.m_floor(J.div((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0)) + 1.0)

static func trialPlan():
	if not J.t(trialOpen()):
		return null
	var T_ = tri()
	var w = trialWeek()
	if ((J.t((T_.get("cur") if T_ is Dictionary else J.g(T_, "cur"))) and J.eq(J.g((T_.get("cur") if T_ is Dictionary else J.g(T_, "cur")), "w"), w)) and J.ge(J.g((T_.get("cur") if T_ is Dictionary else J.g(T_, "cur")), "di"), 0.0)):
		return (T_.get("cur") if T_ is Dictionary else J.g(T_, "cur"))
	var _f1 = func(_D_ = null, i = null):
		return i
	var _f2 = func(i_1 = null):
		var _t3 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t(J.lt(i_1, L_GameData.GATE_N)) else J.lt(i_1, L_GameData.GATE_N))
		var _t4 = (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_1) if J.t((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
		return (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, i_1), "unlock")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var gs = J.mc_filter(J.mc_map(L_GameData.DUNGEONS, _f1), _f2)
	if not J.t((float(gs.size()) if gs is Array else J.length_(gs))):
		if T_ is Dictionary: T_["cur"] = {"w": w, "di": (-1.0)}
		else: J.sk(T_, "cur", {"w": w, "di": (-1.0)})
		return null
	var h = dayHash(w, 101.0)
	var _f5 = func(k = null):
		return (not (k is String and k == "long"))
	var ks = J.mc_filter(J.call_static("Object", "keys", [L_GameGateRules.MODS]), _f5)
	var di = J.gi(gs, J.mod(h, (float(gs.size()) if gs is Array else J.length_(gs))))
	var m1 = J.gi(ks, J.mod(dayHash(w, 103.0), (float(ks.size()) if ks is Array else J.length_(ks))))
	var two = J.eq(J.mod(dayHash(w, 107.0), 2.0), 1.0)
	var _f6 = func(k_1 = null):
		return (not J.eq(k_1, m1))
	var rest = J.mc_filter(ks, _f6)
	var mods = ([m1, J.gi(rest, J.mod(dayHash(w, 109.0), (float(rest.size()) if rest is Array else J.length_(rest))))] if (two is Array or two is Dictionary or (two and two == two)) else [m1])
	var tier = J.mod(dayHash(w, 113.0), TRIAL_TIERS)
	while (J.gt(tier, 0.0) and J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GameData.tierRec(TRIAL_GATE, tier))):
		tier = J.n(tier) + -1.0
		pass
	if T_ is Dictionary: T_["cur"] = {"w": w, "di": di, "tier": tier, "mods": mods, "lv": trialLv(di, tier), "seed": dayHash(w, 127.0)}
	else: J.sk(T_, "cur", {"w": w, "di": di, "tier": tier, "mods": mods, "lv": trialLv(di, tier), "seed": dayHash(w, 127.0)})
	return (T_.get("cur") if T_ is Dictionary else J.g(T_, "cur"))

static func trialBestWeek():
	var w = trialWeek()
	var _t1 = J.g(tri(), "log")
	var _f2 = func(x = null):
		return J.eq((x.get("w") if x is Dictionary else J.g(x, "w")), w)
	var _t3 = J.mc_find((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else []), _f2)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func trialReady():
	var p = trialPlan()
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not not (p is Array or p is Dictionary or (p and p == p)))) else (not not (p is Array or p is Dictionary or (p and p == p))))
	var _t2 = ((not J.eq(J.g(tri(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) if J.t((J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, (p.get("di") if p is Dictionary else J.g(p, "di"))), "unlock")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (L_GameMap.mapCan(L_GameMap.gateNode((p.get("di") if p is Dictionary else J.g(p, "di")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func trialRng(seed_ = null, room = null):
	var a = [null]
	a[0] = J.bor(dayHash(seed_, room, 131.0), 0.0)
	var _f1 = func():
		a[0] = J.bor(J.add(a[0], 1831565813.0), 0.0)
		var t = J.m_imul(J.bxor(a[0], J.ushr(a[0], 15.0)), J.bor(1.0, a[0]))
		t = J.bxor(J.add(t, J.m_imul(J.bxor(t, J.ushr(t, 7.0)), J.bor(61.0, t))), t)
		return J.div(J.ushr(J.bxor(t, J.ushr(t, 14.0)), 0.0), 4294967296.0)
	return _f1

static func startTrial():
	if not J.t(trialReady()):
		return false
	var p = trialPlan()
	var di = (p.get("di") if p is Dictionary else J.g(p, "di"))
	L_GameMap.mapGo(L_GameMap.gateNode(di))
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	var _o5 = tri()
	var _t6 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	if _o5 is Dictionary: _o5["day"] = _t6
	else: J.sk(_o5, "day", _t6)
	L_GamePlayer.tally("trials")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": di, "trial": (p.get("w") if p is Dictionary else J.g(p, "w")), "tseed": (p.get("seed") if p is Dictionary else J.g(p, "seed")), "tlv": (p.get("lv") if p is Dictionary else J.g(p, "lv")), "room": 0.0, "rooms": TRIAL_ROOMS, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 0.0), "mod2": (J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 1.0) if J.t(J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 1.0)) else null), "heat": (p.get("tier") if p is Dictionary else J.g(p, "tier")), "downs": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": di, "trial": (p.get("w") if p is Dictionary else J.g(p, "w")), "tseed": (p.get("seed") if p is Dictionary else J.g(p, "seed")), "tlv": (p.get("lv") if p is Dictionary else J.g(p, "lv")), "room": 0.0, "rooms": TRIAL_ROOMS, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 0.0), "mod2": (J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 1.0) if J.t(J.gi((p.get("mods") if p is Dictionary else J.g(p, "mods")), 1.0)) else null), "heat": (p.get("tier") if p is Dictionary else J.g(p, "tier")), "downs": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	J.fcall(L_GameRuns.log_, [(((("The Trial of week " + J.s((p.get("w") if p is Dictionary else J.g(p, "w")))) + " begins in the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + ".")])
	L_GameRuns.spawnRoom()
	return true

static func trialLv(di = null, t = null):
	return J.m_max_v([J.g(J.gi(L_GameData.RK, di), "lv"), (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - (J.n(L_GameData.tierRec(TRIAL_GATE, t)) - J.n(J.g(J.gi(L_GameData.RK, TRIAL_GATE), "lv"))))])

static func trialPow(list = null, di = null):
	if J.ge(di, TRIAL_GATE):
		return null
	var a = L_GamePlayer.mobStats(TRIAL_GATE, 1.0, 1.0, 1.0, false, false)
	var b = L_GamePlayer.mobStats(di, 1.0, 1.0, 1.0, false, false)
	var hk = J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))))
	var ak = J.div((J.div(J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))), J.n((b.get("atk") if b is Dictionary else J.g(b, "atk")))) * J.n(J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), TRIAL_GATE))), J.n(J.gi((L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), di)))
	for e in J.iter(list):
		var _t1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(hk)))
		if e is Dictionary: e["hp"] = _t1
		else: J.sk(e, "hp", _t1)
		if e is Dictionary: e["maxHp"] = _t1
		else: J.sk(e, "maxHp", _t1)
		if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(ak)))])
		else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(ak)))]))
		pass

static func trialScore(r = null):
	return J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), (J.n(TRIAL_DOWN) * J.n(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0))))

static func trialCleared(r = null):
	var T_ = tri()
	var _p = (T_.get("cur") if T_ is Dictionary else J.g(T_, "cur"))
	var s = trialScore(r)
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	L_GamePlayer.tally("trialsDone")
	if r is Dictionary: r["trialRes"] = {"turns": ((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), "downs": ((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), "s": s}
	else: J.sk(r, "trialRes", {"turns": ((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), "downs": ((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), "s": s})
	var _f1 = func(x = null):
		return J.eq((x.get("w") if x is Dictionary else J.g(x, "w")), (r.get("trial") if r is Dictionary else J.g(r, "trial")))
	var e = J.mc_find((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), _f1)
	var first = (not (e is Array or e is Dictionary or (e and e == e)))
	if not (e is Array or e is Dictionary or (e and e == e)):
		e = {"w": (r.get("trial") if r is Dictionary else J.g(r, "trial")), "di": (r.get("di") if r is Dictionary else J.g(r, "di")), "t": ((r.get("heat") if r is Dictionary else J.g(r, "heat")) if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))) else 0.0), "s": s, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "paid": 0.0, "hp": 0.0}
		J.mc_unshift((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), e)
		if T_ is Dictionary: T_["log"] = J.mc_slice((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0, TRIAL_LOG)
		else: J.sk(T_, "log", J.mc_slice((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), 0.0, TRIAL_LOG))
		pass
	else:
		if J.lt(s, (e.get("s") if e is Dictionary else J.g(e, "s"))):
			if e is Dictionary: e["s"] = s
			else: J.sk(e, "s", s)
			if e is Dictionary: e["day"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(e, "day", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "better", true)
			pass
	if (not J.t((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))) or J.lt(s, J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "s"))):
		if J.t((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))):
			J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "record", true)
			pass
		if T_ is Dictionary: T_["best"] = {"s": s, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "w": (r.get("trial") if r is Dictionary else J.g(r, "trial")), "di": (r.get("di") if r is Dictionary else J.g(r, "di")), "t": ((r.get("heat") if r is Dictionary else J.g(r, "heat")) if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))) else 0.0)}
		else: J.sk(T_, "best", {"s": s, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "w": (r.get("trial") if r is Dictionary else J.g(r, "trial")), "di": (r.get("di") if r is Dictionary else J.g(r, "di")), "t": ((r.get("heat") if r is Dictionary else J.g(r, "heat")) if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))) else 0.0)})
		pass
	if not J.t((e.get("paid") if e is Dictionary else J.g(e, "paid"))):
		if e is Dictionary: e["paid"] = 1.0
		else: J.sk(e, "paid", 1.0)
		var g = clearGold((r.get("di") if r is Dictionary else J.g(r, "di")))
		var d = clearDust((r.get("di") if r is Dictionary else J.g(r, "di")))
		var _o2 = L_GameData.S
		var _t3 = J.add(J.g(_o2, "gold"), g)
		J.sk_acc(_o2, "gold", _t3)
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d)
		else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d))
		if r is Dictionary: r["goldTot"] = J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g)
		else: J.sk(r, "goldTot", J.add(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0), g))
		J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "g", g)
		J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "d", d)
		pass
	if (J.le(s, TRIAL_PAR) and not J.t((e.get("hp") if e is Dictionary else J.g(e, "hp")))):
		if e is Dictionary: e["hp"] = 1.0
		else: J.sk(e, "hp", 1.0)
		var k = trialHeartKey((r.get("di") if r is Dictionary else J.g(r, "di")))
		var n = trialHearts((r.get("heat") if r is Dictionary else J.g(r, "heat")))
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), n))
		J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h", n)
		J.sk((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "hk", k)
		L_GamePlayer.tally("trialHearts", n)
		L_GameDeep.dpParVil(r)
		pass
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((((((((("Trial complete: " + J.s(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0))) + " turns, ") + J.s(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0))) + " minion") + ("" if J.eq(((r.get("downs") if r is Dictionary else J.g(r, "downs")) if J.t((r.get("downs") if r is Dictionary else J.g(r, "downs"))) else 0.0), 1.0) else "s")) + " downed. Score ") + J.s(s)) + (((((". First completion this week: +" + J.s(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "g"))) + " gold, +") + J.s(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "d"))) + " bone dust") if J.t(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "g")) else "")) + "."), "c": "ok"})
	if J.t(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h")):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((((("Par " + J.s(TRIAL_PAR)) + " beaten: +") + J.s(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h"))) + " Heart") + ("" if J.eq(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h"), 1.0) else "s")) + " of ") + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "boss"), 0.0))) + "."), "c": "ok"})
		pass
	L_GamePlayer.moment((("Trial complete: score " + J.s(s)) if (first is Array or first is Dictionary or (first and first == first)) else (("Trial: new best this week, " + J.s(s)) if J.t(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "better")) else ("Trial: score " + J.s(s)))), "gold")
	return 0.0

static func trialsFix(g = null):
	var o = ((g.get("trials") if g is Dictionary else J.g(g, "trials")) if ((J.t((g.get("trials") if g is Dictionary else J.g(g, "trials"))) and J.eq(J.typeof_((g.get("trials") if g is Dictionary else J.g(g, "trials"))), "object")) and not J.call_static("Array", "isArray", [(g.get("trials") if g is Dictionary else J.g(g, "trials"))])) else {})
	var _f1 = func(v = null):
		var _t2 = (J.is_finite_(v) if J.t(J.eq(J.typeof_(v), "number")) else J.eq(J.typeof_(v), "number"))
		return (J.ge(v, 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var n = _f1
	var _f3 = func(o2 = null):
		return (J.eq(J.typeof_(o2), "object") if (o2 is Array or o2 is Dictionary or (o2 and o2 == o2)) else o2)
	var ok = _f3
	var c = (o.get("cur") if o is Dictionary else J.g(o, "cur"))
	var cur = null
	if (J.t(J.fcall(ok, [c])) and J.t(J.fcall(n, [(c.get("w") if c is Dictionary else J.g(c, "w"))]))):
		if J.eq((c.get("di") if c is Dictionary else J.g(c, "di")), (-1.0)):
			cur = {"w": J.m_floor((c.get("w") if c is Dictionary else J.g(c, "w"))), "di": (-1.0)}
			pass
		else:
			var _f4 = func(k = null):
				return J.gi(L_GameGateRules.MODS, k)
			if ((((((((J.t(J.gi(L_GameData.RK, (c.get("di") if c is Dictionary else J.g(c, "di")))) and J.t(J.fcall(n, [(c.get("tier") if c is Dictionary else J.g(c, "tier"))]))) and J.lt((c.get("tier") if c is Dictionary else J.g(c, "tier")), TRIAL_TIERS)) and J.call_static("Array", "isArray", [(c.get("mods") if c is Dictionary else J.g(c, "mods"))])) and (J.length_((c.get("mods") if c is Dictionary else J.g(c, "mods"))) >= 1.0)) and (J.length_((c.get("mods") if c is Dictionary else J.g(c, "mods"))) <= 2.0)) and J.mc_every((c.get("mods") if c is Dictionary else J.g(c, "mods")), _f4)) and J.t(J.fcall(n, [(c.get("lv") if c is Dictionary else J.g(c, "lv"))]))) and J.t(J.fcall(n, [(c.get("seed") if c is Dictionary else J.g(c, "seed"))]))):
				cur = {"w": J.m_floor((c.get("w") if c is Dictionary else J.g(c, "w"))), "di": (c.get("di") if c is Dictionary else J.g(c, "di")), "tier": J.m_floor((c.get("tier") if c is Dictionary else J.g(c, "tier"))), "mods": J.mc_slice((c.get("mods") if c is Dictionary else J.g(c, "mods"))), "lv": J.m_floor((c.get("lv") if c is Dictionary else J.g(c, "lv"))), "seed": J.m_floor((c.get("seed") if c is Dictionary else J.g(c, "seed")))}
				pass
		pass
	var _f5 = func(x = null):
		var _t6 = J.fcall(ok, [x])
		var _t7 = (J.fcall(n, [(x.get("w") if x is Dictionary else J.g(x, "w"))]) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		var _t8 = (J.gi(L_GameData.RK, (x.get("di") if x is Dictionary else J.g(x, "di"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		var _t9 = (J.fcall(n, [(x.get("s") if x is Dictionary else J.g(x, "s"))]) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
		var _t10 = (J.fcall(n, [(x.get("day") if x is Dictionary else J.g(x, "day"))]) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
		var _t11 = (J.fcall(n, [(x.get("t") if x is Dictionary else J.g(x, "t"))]) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
		return (J.lt((x.get("t") if x is Dictionary else J.g(x, "t")), TRIAL_TIERS) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
	var okE = _f5
	var _f12 = func(x_1 = null):
		return {"w": J.m_floor((x_1.get("w") if x_1 is Dictionary else J.g(x_1, "w"))), "di": (x_1.get("di") if x_1 is Dictionary else J.g(x_1, "di")), "t": J.m_floor((x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t"))), "s": J.m_floor((x_1.get("s") if x_1 is Dictionary else J.g(x_1, "s"))), "day": J.m_floor((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day"))), "paid": (1.0 if J.t((x_1.get("paid") if x_1 is Dictionary else J.g(x_1, "paid"))) else 0.0), "hp": (1.0 if J.t((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))) else 0.0)}
	var log_ = (J.mc_map(J.mc_slice(J.mc_filter((o.get("log") if o is Dictionary else J.g(o, "log")), okE), 0.0, TRIAL_LOG), _f12) if J.call_static("Array", "isArray", [(o.get("log") if o is Dictionary else J.g(o, "log"))]) else [])
	if g is Dictionary: g["trials"] = {"cur": cur, "day": (J.m_floor((o.get("day") if o is Dictionary else J.g(o, "day"))) if J.t(J.fcall(n, [(o.get("day") if o is Dictionary else J.g(o, "day"))])) else 0.0), "log": log_, "best": ({"s": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "s")), "day": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "day")), "w": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "w")), "di": J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "di"), "t": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "t"))} if J.t(J.fcall(okE, [(o.get("best") if o is Dictionary else J.g(o, "best"))])) else null)}
	else: J.sk(g, "trials", {"cur": cur, "day": (J.m_floor((o.get("day") if o is Dictionary else J.g(o, "day"))) if J.t(J.fcall(n, [(o.get("day") if o is Dictionary else J.g(o, "day"))])) else 0.0), "log": log_, "best": ({"s": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "s")), "day": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "day")), "w": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "w")), "di": J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "di"), "t": J.m_floor(J.g((o.get("best") if o is Dictionary else J.g(o, "best")), "t"))} if J.t(J.fcall(okE, [(o.get("best") if o is Dictionary else J.g(o, "best"))])) else null)})

