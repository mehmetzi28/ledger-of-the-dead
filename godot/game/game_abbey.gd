# Translated from src/game-abbey.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameAbbey
extends RefCounted

static var ABBEY_TOWER = null
static var ABBEY_PAGES = null
static var ABBEY_ROOMS = null
static var HUNGER_ECHO = null
static var HUNGER_AT = null
static var HUNGER_REGEN = null
static var HUNGER_DR = null
static var HUNGER_ACTS = null
static var HUNGER_ECHOES = null
static var HUNGER_HEAL = null
static var ECHO_TIER_MAX = null
static var ECHO_BOND = null
static var LECTOR_ATK = null
static var CHAIN_HEAD = null
static var CHAIN_MAX = null
static var CHAIN_SPEAR = null
static var ABBEY_KEYS = null
static var SIPHONING = null
static var MARGIN_TXT = null
static var MARGIN = null
static var HUNGER_PH = null
static var STAND_INS = null
static var INSC_MAX = null
static var QUIET_FOE = null
static var INSC_RAISE = null
static var INSC_FALLEN = null
static var INSC_FALLEN_MAX = null
static var LEDGER_HEART = null
static var INSCRIPTIONS = null
static var INSC_IDS = null
static var CYC_KEYS = null
static var ENDINGS = null

static func _top():
	ABBEY_TOWER = 80.0
	ABBEY_PAGES = 20.0
	ABBEY_ROOMS = 5.0
	HUNGER_ECHO = 0.6
	HUNGER_AT = [0.6, 0.3]
	HUNGER_REGEN = 0.03
	HUNGER_DR = 0.5
	HUNGER_ACTS = 6.0
	HUNGER_ECHOES = 3.0
	HUNGER_HEAL = 0.05
	ECHO_TIER_MAX = 2.0
	ECHO_BOND = 1.3
	LECTOR_ATK = 1.25
	CHAIN_HEAD = 0.01
	CHAIN_MAX = 0.2
	CHAIN_SPEAR = 0.85
	var _f1 = func():
		var _t2 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
		return [["The Throne of Ash cleared", throneDown()], [(("Hell Tower floor " + J.s(ABBEY_TOWER)) + (((" (" + J.s(L_GameDeep.dpClimbF())) + " climbed by apprentices)") if J.t(L_GameDeep.dpClimbF()) else "")), J.ge(J.add((_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0), L_GameDeep.dpClimbF()), ABBEY_TOWER)], [(J.s(ABBEY_PAGES) + " torn pages found"), J.ge(((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), ABBEY_PAGES)]]
	var _f3 = func():
		return [["The Throne of Ash cleared", throneDown()], [(((("All six secret masters slain (" + J.s(mastersSlain())) + "/") + J.s((float(L_GameData.SECRET.size()) if L_GameData.SECRET is Array else J.length_(L_GameData.SECRET)))) + ")"), J.ge(mastersSlain(), (float(L_GameData.SECRET.size()) if L_GameData.SECRET is Array else J.length_(L_GameData.SECRET)))]]
	ABBEY_KEYS = {"deep": {"name": "The deep route", "parts": _f1}, "secret": {"name": "The secret route", "parts": _f3}}
	if L_GameGateRules.DOORS is Dictionary: L_GameGateRules.DOORS["script"] = J.data("game_abbey", "DOORS.script")
	else: J.sk(L_GameGateRules.DOORS, "script", J.data("game_abbey", "DOORS.script"))
	J.call_static("Object", "assign", [L_GameKits.KITS, J.data("game_abbey", "KITS+")])
	J.call_static("Object", "assign", [L_GameKits.KIT_OF, {"Plague-Year Mourner": "stance", "Drowned Novice": "ambush", "Brother of the Binding": "purify", "Ink Wraith": "unwritten", "Chained Lector": "recite", "Censer-Bearer": "banner", "Weeping Unnamed": "call"}])
	J.call_static("Object", "assign", [L_GameKits.KIND_RES, {"Drowned Novice": {"frost": (-0.25), "fire": 0.25}}])
	SIPHONING = false
	MARGIN_TXT = "Marginalia: each skill you cast writes a note; at three notes your next skill costs no mana and strikes the target's weakness"
	MARGIN = null
	J.call_static("Object", "assign", [L_GameGateRules.BOSS_ABIL, J.data("game_abbey", "BOSS_ABIL+")])
	HUNGER_PH = J.data("game_abbey", "HUNGER_PH")
	J.call_static("Object", "assign", [L_GameBossKits.TWISTS, {"blank": {"name": J.g((HUNGER_PH[1] if HUNGER_PH is Array and HUNGER_PH.size() > 1 else J.gi(HUNGER_PH, 1.0)), "name"), "desc": J.g((HUNGER_PH[1] if HUNGER_PH is Array and HUNGER_PH.size() > 1 else J.gi(HUNGER_PH, 1.0)), "desc")}, "remembered": {"name": J.g((HUNGER_PH[2] if HUNGER_PH is Array and HUNGER_PH.size() > 2 else J.gi(HUNGER_PH, 2.0)), "name"), "desc": J.g((HUNGER_PH[2] if HUNGER_PH is Array and HUNGER_PH.size() > 2 else J.gi(HUNGER_PH, 2.0)), "desc")}, "lastentry": {"name": J.g((HUNGER_PH[3] if HUNGER_PH is Array and HUNGER_PH.size() > 3 else J.gi(HUNGER_PH, 3.0)), "name"), "desc": J.g((HUNGER_PH[3] if HUNGER_PH is Array and HUNGER_PH.size() > 3 else J.gi(HUNGER_PH, 3.0)), "desc")}}])
	J.si(L_GameBossKits.BOSS_KIT, "The Hunger", {"moves": J.g((HUNGER_PH[1] if HUNGER_PH is Array and HUNGER_PH.size() > 1 else J.gi(HUNGER_PH, 1.0)), "kit"), "res": {}, "phases": [1.0, 2.0, 3.0]})
	var _f4 = func(e = null):
		return J.lt(((e.get("echoN") if e is Dictionary else J.g(e, "echoN")) if J.t((e.get("echoN") if e is Dictionary else J.g(e, "echoN"))) else 0.0), echoCap())
	var _f5 = func(e_1 = null):
		return (not J.t((e_1.get("devU") if e_1 is Dictionary else J.g(e_1, "devU"))))
	J.call_static("Object", "assign", [L_GameBossKits.kitNeeds, {"remember": _f4, "devour": _f5}])
	STAND_INS = [["A plague-year dead", "vanguard"], ["A plague-year dead", "striker"], ["A plague-year dead", "reaper"]]
	J.mc_push(L_GameFaithStory.LORE_PAGES, J.data("game_abbey", "LORE_PAGES+"), J.data("game_abbey", "LORE_PAGES+#2"), J.data("game_abbey", "LORE_PAGES+#3"))
	var _f6 = func():
		return throneDown()
	var _f7 = func():
		var _t10 = throneDown()
		var _t11 = _t10
		if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)):
			var _t12 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
			var _t13 = (J.ge((_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else 0.0), ABBEY_TOWER) or J.ge(((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), ABBEY_PAGES))
			_t11 = (_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else J.ge(mastersSlain(), 3.0))
		return _t11
	var _f14 = func():
		return abbeyOpen()
	J.mcall(L_GameFaithStory.STORY, "push", [{"act": 6.0, "id": "abbey0", "t": "A door in the water", "when": _f6, "m": "With the Throne of Ash fallen, the river under the drowned chapel has gone quiet, and in the quiet you can see what it was hiding: a door, set into the riverbed, bound in chain and green with two hundred years of silt. There are two locks on it. The Ledger turned to its first page when you saw it, and would not turn back."}, {"act": 6.0, "id": "abbey1", "t": "Two keys", "when": _f7, "m": "The two locks on the drowned door are not the same. One is shaped like a stair that goes on forever, and a page torn twenty times. The other is shaped like six old crowns. The book does not mind which key you bring. It only wants you to come home."}, {"act": 6.0, "id": "abbey2", "t": "The river turns back", "when": _f14, "m": "At dawn the river ran backwards for the length of a held breath, and the chain on the drowned door slid off into the dark. Below the chapel the water stands aside like a servant. There are steps. They are dry. Someone has swept them."}, J.data("game_abbey", "STORY+"), J.data("game_abbey", "STORY+#2"), J.data("game_abbey", "STORY+#3"), J.data("game_abbey", "STORY+#4")])
	var _f15 = func(id = null):
		var _f16 = func(s = null):
			return J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), id)
		J.si(L_GameFaithStory.STORY_BY, id, J.mc_find(L_GameFaithStory.STORY, _f16))
	J.mc_forEach(["abbey0", "abbey1", "abbey2", "abbey3", "abbey4", "abbey5", "g6"], _f15)
	J.si(L_GameFaithStory.ACTS, 6.0, "Act VI · The seventh gate")
	J.si(L_GameFaithStory.BOSS_LINES, "The Hunger", ["You brought me so many names. Let me read them back to you.", "There... are no more pages..."])
	J.si(L_GamePhasesTown.PHASE_LINES, "The Hunger", "Every name you ever wrote, I can wear.")
	INSC_MAX = 5.0
	QUIET_FOE = 0.85
	INSC_RAISE = 3.0
	INSC_FALLEN = 0.01
	INSC_FALLEN_MAX = 10.0
	LEDGER_HEART = 2.0
	var _f17 = func():
		return J.ge(cyc("raised"), 300.0)
	var _f18 = func():
		return J.ge(headstones(), 20.0)
	var _f19 = func():
		var _t20 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
		return J.ge((_t20 if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else 0.0), 100.0)
	var _f21 = func():
		return J.ge(mastersSlain(), (float(L_GameData.SECRET.size()) if L_GameData.SECRET is Array else J.length_(L_GameData.SECRET)))
	var _f22 = func():
		var _t23 = (not not J.t(L_GamePantheon.faithOf()))
		var _t24 = (J.ge(L_GamePantheon.faithRank(), 4.0) if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23)
		return (J.eq(cyc("renounced"), 0.0) if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else _t24)
	var _f25 = func():
		return J.ge(cyc("rivalWins"), 5.0)
	INSCRIPTIONS = {"many": {"name": "Of the Many", "need": "300 raises in the cycle", "desc": "+3% raise chance.", "ok": _f17}, "fallen": {"name": "Of the Fallen", "need": "20 headstones in the Memorial", "desc": "Each minion in the Memorial gives your army +1% max HP, up to 10%.", "ok": _f18}, "tower": {"name": "Of the Tower", "need": "Hell Tower floor 100", "desc": "The Tower can start at floor 11 from the first climb.", "ok": _f19}, "masters": {"name": "Of the Masters", "need": "all six secret masters slain", "desc": "A secret master drops one heart more.", "ok": _f21}, "faithful": {"name": "Of the Faithful", "need": "an oath kept the whole cycle", "desc": "A new oath starts at rank 1 of devotion.", "ok": _f22}, "rival": {"name": "Of the Rival", "need": "the rival beaten 5 times in the cycle", "desc": "The rival comes to steal half as often.", "ok": _f25}}
	INSC_IDS = J.call_static("Object", "keys", [INSCRIPTIONS])
	CYC_KEYS = ["raised", "renounced", "rivalWins"]
	ENDINGS = {"closed": {"name": "Close the book", "line": "Write your own name, and let the rest rest.", "title": "The Last Keeper", "cycle": "The Quiet Valley", "ngp": (("Gates are " + J.s(J.m_round(((1.0 - J.n(QUIET_FOE)) * 100.0)))) + "% gentler for the whole cycle, rewards unchanged. Nothing rises until your first gate clear of the cycle. No ascension rule is drawn, and two things cross with you instead of one.")}, "kept": J.data("game_abbey", "ENDINGS.kept")}
	var _f26 = func():
		var _t27 = (J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")))
		var _t28 = (J.ge((_t27 if (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)) else 0.0), ABBEY_TOWER) if J.t(J.ge((_t27 if (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)) else 0.0), ABBEY_TOWER)) else J.ge(((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0), ABBEY_PAGES))
		return [["The Throne of Ash cleared", throneDown()], [(((("One more key part: Tower floor " + J.s(ABBEY_TOWER)) + ", ") + J.s(ABBEY_PAGES)) + " pages or the six masters"), (_t28 if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else J.ge(mastersSlain(), (float(L_GameData.SECRET.size()) if L_GameData.SECRET is Array else J.length_(L_GameData.SECRET))))]]
	var _f29 = func():
		return J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "keeper")
	J.call_static("Object", "assign", [ABBEY_KEYS, {"remembered": {"name": "The remembered way", "parts": _f26, "only": _f29}}])
	var _f30 = func():
		return false
	J.mc_push(L_GameFaithStory.STORY, J.data("game_abbey", "STORY+#5"), J.data("game_abbey", "STORY+#6"), {"act": 6.0, "id": "stir", "t": "The book stirs", "when": _f30, "m": "For days the Ledger lay shut in your pack like an ordinary book, and you almost believed it. Then, at the gate you cleared, the pages turned on their own to the place where your name was written, and below it, in fresh ink, a new line had begun."})
	var _f31 = func(id_1 = null):
		var _f32 = func(s_1 = null):
			return J.eq((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")), id_1)
		J.si(L_GameFaithStory.STORY_BY, id_1, J.mc_find(L_GameFaithStory.STORY, _f32))
	J.mc_forEach(["end_closed", "end_kept", "stir"], _f31)

static func abbeyFix(a = null):
	var o = {"keys": {"deep": 0.0, "secret": 0.0}, "open": 0.0}
	if ((a is Array or a is Dictionary or (a and a == a)) and J.eq(J.typeof_(a), "object")):
		if (J.t((a.get("keys") if a is Dictionary else J.g(a, "keys"))) and J.eq(J.typeof_((a.get("keys") if a is Dictionary else J.g(a, "keys"))), "object")):
			J.sk((o.get("keys") if o is Dictionary else J.g(o, "keys")), "deep", (1.0 if J.t(J.g((a.get("keys") if a is Dictionary else J.g(a, "keys")), "deep")) else 0.0))
			J.sk((o.get("keys") if o is Dictionary else J.g(o, "keys")), "secret", (1.0 if J.t(J.g((a.get("keys") if a is Dictionary else J.g(a, "keys")), "secret")) else 0.0))
			if J.t(J.g((a.get("keys") if a is Dictionary else J.g(a, "keys")), "remembered")):
				J.sk((o.get("keys") if o is Dictionary else J.g(o, "keys")), "remembered", 1.0)
				pass
			pass
		if J.t((a.get("open") if a is Dictionary else J.g(a, "open"))):
			if o is Dictionary: o["open"] = 1.0
			else: J.sk(o, "open", 1.0)
			pass
		pass
	return o

static func abbeyState():
	var _t2 = (L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey"))
	if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = abbeyFix(null)
		if L_GameData.S is Dictionary: L_GameData.S["abbey"] = _t3
		else: J.sk(L_GameData.S, "abbey", _t3)
		_t2 = _t3
	return _t2

static func abbeyOpen():
	return (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")))) and J.t(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "open"))))

static func gateLocked(i = null):
	return ((not J.t(abbeyOpen())) if J.eq(i, L_GameData.ABBEY) else J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, i), "unlock")))

static func throneDown():
	return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))))

static func mastersSlain():
	var _f1 = func(B = null, i = null):
		return J.gt(L_GamePlayer.T_(("secret_" + J.s(i))), 0.0)
	return J.length_(J.mc_filter(L_GameData.SECRET, _f1))

static func keyDone(k = null):
	var _f1 = func(p = null):
		return (p[1] if p is Array and p.size() > 1 else J.gi(p, 1.0))
	return J.mc_every(J.mcall(J.gi(ABBEY_KEYS, k), "parts", []), _f1)

static func abbeyKeyIds():
	var _f1 = func(k = null):
		return ((not J.t(J.g(J.gi(ABBEY_KEYS, k), "only"))) if J.t((not J.t(J.g(J.gi(ABBEY_KEYS, k), "only")))) else J.mcall(J.gi(ABBEY_KEYS, k), "only", []))
	return J.mc_filter(J.call_static("Object", "keys", [ABBEY_KEYS]), _f1)

static func abbeyCheck():
	if ((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) or not J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))):
		return null
		pass
	var A_ = abbeyState()
	lastPageCheck()
	for k in J.iter(abbeyKeyIds()):
		if (not J.t(J.gi((A_.get("keys") if A_ is Dictionary else J.g(A_, "keys")), k)) and J.t(keyDone(k))):
			J.si((A_.get("keys") if A_ is Dictionary else J.g(A_, "keys")), k, 1.0)
			L_GamePlayer.notify((("A key turns in the drowned door of Vane Abbey: " + J.s(J.g(J.gi(ABBEY_KEYS, k), "name"))) + "."), "story")
			pass
		pass
	var _f1 = func(k_1 = null):
		return J.gi((A_.get("keys") if A_ is Dictionary else J.g(A_, "keys")), k_1)
	if (not J.t((A_.get("open") if A_ is Dictionary else J.g(A_, "open"))) and J.mc_some(abbeyKeyIds(), _f1)):
		if A_ is Dictionary: A_["open"] = 1.0
		else: J.sk(A_, "open", 1.0)
		L_GamePlayer.tally("abbeyOpened")
		L_GamePlayer.moment("Vane Abbey opens", "gold")
		L_GamePlayer.notify("The river turns back. Vane Abbey, the seventh gate, stands open on the Gates page.", "story")
		pass

static func scriptRoom(r = null):
	var _t1 = (J.eq((r.get("di") if r is Dictionary else J.g(r, "di")), L_GameData.ABBEY) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))
	var _t2 = ((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if J.t(((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))

static func topTrait(m = null):
	var t = J.mc_slice(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []))
	var _f1 = func(x = null):
		return J.gi(L_GameSkillsMarket.COMPOUND, x)
	var _f2 = func(x_1 = null):
		var _t3 = J.mc_includes(L_GameSkillsMarket.DEATH_TRAITS, x_1)
		return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mc_includes(L_GameSkillsMarket.AFFIX_TRAITS, x_1))
	var _t4 = J.mc_find(t, _f1)
	var _t5 = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else J.mc_find(t, _f2))
	var _t6 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else J.gi(t, ((float(t.size()) if t is Array else J.length_(t)) - 1.0)))
	return (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else null)

static func canCross(m = null):
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") if J.t(((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))
	var _t2 = (J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "quiet"), "script") if J.t(((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "crossed"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func scriptCross(uid = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	if not J.t(canCross(m)):
		return false
		pass
	L_GameRuns.returnGear(m)
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))
	if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))):
		var _f3 = func(x_2 = null):
			return (not J.eq(x_2, m))
		if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f3)
		else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f3))
		pass
	var t = topTrait(m)
	if r is Dictionary: r["crossed"] = {"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick"))}
	else: J.sk(r, "crossed", {"nick": (m.get("nick") if m is Dictionary else J.g(m, "nick"))})
	if (t is Array or t is Dictionary or (t and t == t)):
		if r is Dictionary: r["lbless"] = t
		else: J.sk(r, "lbless", t)
		pass
	L_GamePlayer.tally("scriptor")
	L_GamePlayer.cmdSync()
	var uw = L_GameDeep.dpUnwritten(m)
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((((("You draw a line through " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + ". The name is gone from the Ledger") + (", and the Memorial writes it down as Unwritten." if (uw is Array or uw is Dictionary or (uw and uw == uw)) else ", and from the Memorial before it could be written there.")) + " The Hunger will call one echo fewer") + (((", and every minion of yours carries " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) + " against it.") if (t is Array or t is Dictionary or (t and t == t)) else ".")), "c": "story"})
	J.fcall(L_Scenes.sfx, ["carve"])
	return true

static func ledgerBless(m = null, t = null):
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	var _t1 = (((m.get("uid") if m is Dictionary else J.g(m, "uid")) != null) if J.t((J.eq((r.get("lbless") if r is Dictionary else J.g(r, "lbless")), t) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))) else (J.eq((r.get("lbless") if r is Dictionary else J.g(r, "lbless")), t) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r)))))
	var _t2 = (J.eq((r.get("di") if r is Dictionary else J.g(r, "di")), L_GameData.ABBEY) if J.t((((m.get("id") if m is Dictionary else J.g(m, "id")) == null) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else (((m.get("id") if m is Dictionary else J.g(m, "id")) == null) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return (J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))

static func inked(e = null):
	return J.eq((e.get("inkT") if e is Dictionary else J.g(e, "inkT")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))

static func abbeyMiss(e = null):
	if (not J.t(L_GameKits.hasKit(e, "unwritten")) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return false
		pass
	if ((L_GameRuns.SKILLHIT is Array or L_GameRuns.SKILLHIT is Dictionary or (L_GameRuns.SKILLHIT and L_GameRuns.SKILLHIT == L_GameRuns.SKILLHIT)) or (((L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER)) and J.eq((L_GameRuns.HITTER.get("id") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "id")), "p")) and (SIPHONING is Array or SIPHONING is Dictionary or (SIPHONING and SIPHONING == SIPHONING)))):
		if e is Dictionary: e["inkT"] = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
		else: J.sk(e, "inkT", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
		return false
		pass
	if (((L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER)) and (not J.eq((L_GameRuns.HITTER.get("id") if L_GameRuns.HITTER is Dictionary else J.g(L_GameRuns.HITTER, "id")), "p"))) and not J.t(inked(e))):
		L_GameRuns.mark(e, 0.0, 0.0)
		return true
		pass
	return false

static func abbeyTarget(m = null, t = null):
	if (not (t is Array or t is Dictionary or (t and t == t)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return t
		pass
	var L_ = J.mc_filter(L_GameRuns.liveFoes(), J.fv(L_GameKits.reachable))
	var _f1 = func(x = null):
		var _t2 = L_GameKits.hasKit(x, "unwritten")
		var _t3 = ((not J.t(inked(x))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (J.eq(J.g((x.get("echo") if x is Dictionary else J.g(x, "echo")), "bd"), (m.get("nick") if m is Dictionary else J.g(m, "nick"))) if J.t((x.get("echo") if x is Dictionary else J.g(x, "echo"))) else (x.get("echo") if x is Dictionary else J.g(x, "echo"))))
	var bad = _f1
	if not J.t(J.fcall(bad, [t])):
		return t
		pass
	var _f4 = func(x_1 = null):
		return (((x_1.get("echo") if x_1 is Dictionary else J.g(x_1, "echo")) == null) if J.t((x_1.get("hunger") if x_1 is Dictionary else J.g(x_1, "hunger"))) else (x_1.get("hunger") if x_1 is Dictionary else J.g(x_1, "hunger")))
	var h = J.mc_find(L_, _f4)
	if (J.t((t.get("echo") if t is Dictionary else J.g(t, "echo"))) and (h is Array or h is Dictionary or (h and h == h))):
		return h
		pass
	var _f5 = func(x_2 = null):
		return (not J.t(J.fcall(bad, [x_2])))
	var _t6 = J.mc_find(L_, _f5)
	return (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else t)

static func bondEchoK(m = null, tg = null):
	var _f1 = func(o = null):
		return (J.eq(J.g((o.get("echo") if o is Dictionary else J.g(o, "echo")), "bd"), (m.get("nick") if m is Dictionary else J.g(m, "nick"))) if J.t((o.get("echo") if o is Dictionary else J.g(o, "echo"))) else (o.get("echo") if o is Dictionary else J.g(o, "echo")))
	return (ECHO_BOND if (J.t((tg.get("hunger") if tg is Dictionary else J.g(tg, "hunger"))) and J.mc_some(L_GameRuns.liveFoes(), _f1)) else 1.0)

static func abbeyIntent(e = null, K = null, T_ = null, alive = null):
	if ((K is String and K == "recite") and not J.t((e.get("readU") if e is Dictionary else J.g(e, "readU")))):
		var m = readable()
		if (m is Array or m is Dictionary or (m and m == m)):
			return {"k": "read", "t": L_GameRuns.fxKey(m)}
			pass
		pass
	return null

static func readable():
	var _f1 = func(m = null):
		var _t2 = L_GameBossKits.hittable(m)
		var _t3 = (topTrait(m) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return (((m.get("read") if m is Dictionary else J.g(m, "read")) == null) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(a = null, b = null):
		return (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) - J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))))
	var _t5 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f4), 0.0)
	return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)

static func readAloud(by = null, m = null):
	var t = topTrait(m)
	if not (t is Array or t is Dictionary or (t and t == t)):
		return null
		pass
	if m is Dictionary: m["read"] = t
	else: J.sk(m, "read", t)
	if m is Dictionary: m["readBy"] = (by.get("id") if by is Dictionary else J.g(by, "id"))
	else: J.sk(m, "readBy", (by.get("id") if by is Dictionary else J.g(by, "id")))
	return t

static func abbeyKitAct(e = null, it = null):
	if (not J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "read")):
		return false
		pass
	if e is Dictionary: e["readU"] = 1.0
	else: J.sk(e, "readU", 1.0)
	var _f1 = func(x = null):
		var _t2 = J.eq(L_GameRuns.fxKey(x), (it.get("t") if it is Dictionary else J.g(it, "t")))
		return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t3 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	var m = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else readable())
	var t = (readAloud(e, m) if (m is Array or m is Dictionary or (m and m == m)) else m)
	if (t is Array or t is Dictionary or (t and t == t)):
		if e is Dictionary: e["readT"] = t
		else: J.sk(e, "readT", t)
		if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(LECTOR_ATK)))])
		else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(LECTOR_ATK)))]))
		J.fcall(L_GameRuns.log_, [(((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reads ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "'s ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) + " aloud. ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " forgets it, and the Lector hits harder."), "bad"])
		pass
	else:
		J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " searches your army for a trait to read, and finds none."), "ok"])
		pass
	return true

static func abbeyKitDeath(e = null):
	if not J.t((e.get("readT") if e is Dictionary else J.g(e, "readT"))):
		return null
		pass
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if J.eq((m.get("readBy") if m is Dictionary else J.g(m, "readBy")), (e.get("id") if e is Dictionary else J.g(e, "id"))):
			J.del(m, "read")
			J.del(m, "readBy")
			J.fcall(L_GameRuns.log_, [(((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " remembers its ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (e.get("readT") if e is Dictionary else J.g(e, "readT"))), "name"))) + "."), "ok"])
			pass
		pass

static func abbeyKitState(e = null, K = null):
	if (K is String and K == "unwritten"):
		return ("Inked: your army can reach it this turn" if J.t(inked(e)) else "Unwritten: a skill or Siphon makes it solid")
		pass
	if (K is String and K == "recite"):
		return (("Read aloud: " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (e.get("readT") if e is Dictionary else J.g(e, "readT"))), "name"))) if J.t((e.get("readT") if e is Dictionary else J.g(e, "readT"))) else ("Found nothing to read" if J.t((e.get("readU") if e is Dictionary else J.g(e, "readU"))) else "Will read a trait on its first turn"))
		pass
	return ""

static func marginReady():
	return (not not (((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) and J.gt(L_GameGateRules.setB("margin"), 0.0)) and J.ge((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "notes") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "notes")) else 0.0), 3.0)))

static func weakOf(t = null):
	var _f1 = func(a = null, b = null):
		return (J.n(L_GameData.foeRes(t, a)) - J.n(L_GameData.foeRes(t, b)))
	return J.gi(J.mc_sort(J.mc_slice(L_GameData.DT_IDS), _f1), 0.0)

static func marginSkill(r = null, t = null, free = null):
	if (free is Array or free is Dictionary or (free and free == free)):
		if r is Dictionary: r["notes"] = 0.0
		else: J.sk(r, "notes", 0.0)
		MARGIN = (weakOf(t) if (t is Array or t is Dictionary or (t and t == t)) else null)
		J.fcall(L_GameRuns.log_, [(("Marginalia: the skill writes itself, free, in " + (J.mc_toLowerCase(J.g(J.gi(L_GameData.DTYPE, MARGIN), "name")) if (MARGIN is Array or MARGIN is Dictionary or (MARGIN and MARGIN == MARGIN)) else "plain")) + " ink."), "ok"])
		pass
	else:
		if J.gt(L_GameGateRules.setB("margin"), 0.0):
			if r is Dictionary: r["notes"] = J.m_min_v([3.0, J.add(((r.get("notes") if r is Dictionary else J.g(r, "notes")) if J.t((r.get("notes") if r is Dictionary else J.g(r, "notes"))) else 0.0), 1.0)])
			else: J.sk(r, "notes", J.m_min_v([3.0, J.add(((r.get("notes") if r is Dictionary else J.g(r, "notes")) if J.t((r.get("notes") if r is Dictionary else J.g(r, "notes"))) else 0.0), 1.0)]))
			pass

static func headstones():
	var _f1 = func(e = null):
		return (J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0) >= 1.0)
	return (J.length_(J.mc_filter((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f1)) if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")))) else 0.0)

static func chainK():
	return (J.m_min_v([CHAIN_MAX, (J.n(CHAIN_HEAD) * J.n(headstones()))]) if J.t(L_GameData.hasFlag("ledgerchain")) else 0.0)

static func chainSpear():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((not (r is Array or r is Dictionary or (r and r == r)) or J.t((r.get("lcU") if r is Dictionary else J.g(r, "lcU")))) or not J.t(L_GameData.hasFlag("ledgerchain"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return null
		pass
	var t = L_GameRuns.currentTarget()
	if (not (t is Array or t is Dictionary or (t and t == t)) or J.le((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)):
		return null
		pass
	if r is Dictionary: r["lcU"] = 1.0
	else: J.sk(r, "lcU", 1.0)
	var h = L_GameRuns.HITTER
	var sh = L_GameRuns.SKILLHIT
	L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	L_GameRuns.SKILLHIT = 1.0
	var d = J.fcall(L_GameRuns.hit, [((J.n(J.add(L_GamePlayer.pAtk(), L_GamePlayer.pSiph())) * J.n(CHAIN_SPEAR)) * J.n(L_GameData.pierceMul(0.5)))])
	L_GameRuns.hurtFoe(t, d, "phys")
	L_GameRuns.HITTER = h
	L_GameRuns.SKILLHIT = sh
	J.fcall(L_GameRuns.log_, [(((("The Ledger-Chain pulls taut: a Bone Spear of its last blow strikes " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d)) + "."), "ok"])
	L_Fx.fxe("spear", t)

static func echoCap():
	return J.m_max_v([0.0, (J.n(HUNGER_ECHOES) - (1.0 if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "crossed"))) else 0.0))])

static func hungerOf():
	var _f1 = func(e = null):
		return (e.get("hunger") if e is Dictionary else J.g(e, "hunger"))
	return (J.mc_find(L_GameRuns.liveFoes(), _f1) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else null)

static func hungerSetup(e = null):
	L_GameGateRules.giveAbility(e, "erase")
	if e is Dictionary: e["hunger"] = 1.0
	else: J.sk(e, "hunger", 1.0)
	hungerPhase(e, 1.0, true)
	return e

static func hungerPhase(e = null, ph = null, quiet = null):
	var P_ = J.gi(HUNGER_PH, ph)
	if e is Dictionary: e["ph"] = ph
	else: J.sk(e, "ph", ph)
	if e is Dictionary: e["kit"] = J.mc_slice((P_.get("kit") if P_ is Dictionary else J.g(P_, "kit")))
	else: J.sk(e, "kit", J.mc_slice((P_.get("kit") if P_ is Dictionary else J.g(P_, "kit"))))
	if e is Dictionary: e["kitIx"] = 0.0
	else: J.sk(e, "kitIx", 0.0)
	if e is Dictionary: e["mvN"] = 0.0
	else: J.sk(e, "mvN", 0.0)
	if e is Dictionary: e["abil"] = J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), 0.0)
	else: J.sk(e, "abil", J.gi((e.get("kit") if e is Dictionary else J.g(e, "kit")), 0.0))
	if e is Dictionary: e["charging"] = false
	else: J.sk(e, "charging", false)
	if e is Dictionary: e["move"] = null
	else: J.sk(e, "move", null)
	if e is Dictionary: e["abilT"] = ((J.n(J.g((L_GameGateRules.BOSS_ABIL.get("erase") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "erase")), "every")) - J.n(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0))) if (ph is float and ph == 1.0) else (1.0 if (ph is float and ph == 2.0) else 2.0))
	else: J.sk(e, "abilT", ((J.n(J.g((L_GameGateRules.BOSS_ABIL.get("erase") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "erase")), "every")) - J.n(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0))) if (ph is float and ph == 1.0) else (1.0 if (ph is float and ph == 2.0) else 2.0)))
	if e is Dictionary: e["twist"] = J.gi(["", "blank", "remembered", "lastentry"], ph)
	else: J.sk(e, "twist", J.gi(["", "blank", "remembered", "lastentry"], ph))
	if (ph is float and ph == 1.0):
		if e is Dictionary: e["imm"] = "shad"
		else: J.sk(e, "imm", "shad")
		pass
	else:
		J.del(e, "imm")
		pass
	if (quiet is Array or quiet is Dictionary or (quiet and quiet == quiet)):
		return null
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	J.fcall(L_GameRuns.log_, [((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns a page: ") + J.s((P_.get("name") if P_ is Dictionary else J.g(P_, "name")))) + ". ") + J.s((P_.get("desc") if P_ is Dictionary else J.g(P_, "desc")))), "bad"])
	J.fcall(L_Scenes.sfx, ["phase"])
	L_GamePlayer.moment((P_.get("name") if P_ is Dictionary else J.g(P_, "name")), "bad")
	L_GamePlayer.tally("phases")
	if (ph is float and ph == 2.0):
		var _f1 = func(m = null):
			return J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
		if e is Dictionary: e["p2d"] = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
		else: J.sk(e, "p2d", J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)))
		L_GameFaithStory.unlockStory("abbey5", r)
		pass
	if (ph is float and ph == 3.0):
		if r is Dictionary: r["p3n"] = 0.0
		else: J.sk(r, "p3n", 0.0)
		var _f2 = func(m_1 = null):
			return J.le((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0)
		if ((((e.get("p2d") if e is Dictionary else J.g(e, "p2d")) != null) and J.le(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)), (e.get("p2d") if e is Dictionary else J.g(e, "p2d")))) and not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))):
			L_GamePlayer.tally("echoBreak")
			pass
		pass

static func hungerTurn(b = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (J.eq((b.get("ph") if b is Dictionary else J.g(b, "ph")), 1.0) and J.le((b.get("hp") if b is Dictionary else J.g(b, "hp")), (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * J.n((HUNGER_AT[0] if HUNGER_AT is Array and HUNGER_AT.size() > 0 else J.gi(HUNGER_AT, 0.0)))))):
		hungerPhase(b, 2.0)
		pass
	else:
		if (J.eq((b.get("ph") if b is Dictionary else J.g(b, "ph")), 2.0) and J.le((b.get("hp") if b is Dictionary else J.g(b, "hp")), (J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * J.n((HUNGER_AT[1] if HUNGER_AT is Array and HUNGER_AT.size() > 1 else J.gi(HUNGER_AT, 1.0)))))):
			hungerPhase(b, 3.0)
			pass
	if (J.eq((b.get("ph") if b is Dictionary else J.g(b, "ph")), 1.0) and not J.ge((b.get("fireT") if b is Dictionary else J.g(b, "fireT")), (J.n((r.get("turn") if r is Dictionary else J.g(r, "turn"))) - 1.0))):
		var h = J.m_min_v([(J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp")))), J.m_round(((J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))) * J.n(HUNGER_REGEN)) * J.n(L_GameGateRules.blightK(b))))])
		if J.gt(h, 0.0):
			var _o1 = b
			var _t2 = J.add((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")), h)
			if _o1 is Dictionary: _o1["hp"] = _t2
			else: J.sk(_o1, "hp", _t2)
			J.fcall(L_GameRuns.log_, [(((J.s((b.get("name") if b is Dictionary else J.g(b, "name"))) + " drinks the blank page and regains ") + J.s(h)) + "."), "bad"])
			pass
		pass

static func hungerTaken(e = null, d = null):
	var _f1 = func(o = null):
		return (o.get("echo") if o is Dictionary else J.g(o, "echo"))
	return (J.m_round((J.n(d) * (1.0 - J.n(HUNGER_DR)))) if ((J.t((e.get("hunger") if e is Dictionary else J.g(e, "hunger"))) and J.eq((e.get("ph") if e is Dictionary else J.g(e, "ph")), 2.0)) and J.mc_some(L_GameRuns.liveFoes(), _f1)) else d)

static func hungerHurt(e = null, d = null, ty = null):
	if (J.t((e.get("hunger") if e is Dictionary else J.g(e, "hunger"))) and (ty is String and ty == "fire")):
		if e is Dictionary: e["fireT"] = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
		else: J.sk(e, "fireT", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
		pass

static func hungerAct():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var h = hungerOf()
	if (not (h is Array or h is Dictionary or (h and h == h)) or (not J.eq((h.get("ph") if h is Dictionary else J.g(h, "ph")), 3.0))):
		return null
		pass
	if r is Dictionary: r["p3n"] = J.add(((r.get("p3n") if r is Dictionary else J.g(r, "p3n")) if J.t((r.get("p3n") if r is Dictionary else J.g(r, "p3n"))) else 0.0), 1.0)
	else: J.sk(r, "p3n", J.add(((r.get("p3n") if r is Dictionary else J.g(r, "p3n")) if J.t((r.get("p3n") if r is Dictionary else J.g(r, "p3n"))) else 0.0), 1.0))
	if J.ge((r.get("p3n") if r is Dictionary else J.g(r, "p3n")), HUNGER_ACTS):
		if h is Dictionary: h["hp"] = 0.0
		else: J.sk(h, "hp", 0.0)
		L_GamePlayer.tally("bookOut")
		J.fcall(L_GameRuns.log_, ["The last line is written. The book runs out of pages, and the Hunger has nothing left to wear.", "story"])
		L_GamePlayer.moment("The book runs out", "gold")
		pass

static func echoEntries():
	var _f1 = func(a = null, b = null):
		var _t2 = (J.m_min_v([ECHO_TIER_MAX, J.bor((b.get("st") if b is Dictionary else J.g(b, "st")), 0.0)]) - J.m_min_v([ECHO_TIER_MAX, J.bor((a.get("st") if a is Dictionary else J.g(a, "st")), 0.0)]))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (J.bor((b.get("lvl") if b is Dictionary else J.g(b, "lvl")), 0.0) - J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)))
	var L_ = J.mc_sort(J.mc_slice(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])), _f1)
	var _f3 = func(_p0 = null):
		var nick_ = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var role = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return {"nick": nick_, "role": role, "st": 0.0, "tr": [], "kind": "Plague-Year Mourner", "day": 0.0, "stand": 1.0}
	return (L_ if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else J.mc_map(STAND_INS, _f3))

static func makeEcho(boss = null, en = null):
	var D_ = J.gi(L_GameData.DUNGEONS, L_GameData.ABBEY)
	var role = ((en.get("role") if en is Dictionary else J.g(en, "role")) if J.t(J.gi(L_GameData.ROLES, (en.get("role") if en is Dictionary else J.g(en, "role")))) else "striker")
	var _f1 = func(m = null):
		return J.eq((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), role)
	var _t2 = J.mc_find((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f1)
	var t = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.gi((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), 0.0))
	var a = L_GameRuns.makeEnemy(L_GameData.ABBEY, J.m_max_v([1.0, (J.n((boss.get("lvl") if boss is Dictionary else J.g(boss, "lvl"))) - 2.0)]), false)
	var st = J.m_min_v([ECHO_TIER_MAX, J.bor((en.get("st") if en is Dictionary else J.g(en, "st")), 0.0)])
	var s = L_GamePlayer.mobStats(L_GameData.ABBEY, (a.get("lvl") if a is Dictionary else J.g(a, "lvl")), (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), false, false)
	var _f3 = func(x = null):
		return J.gi(L_GameSkillsMarket.TRAITS, x)
	var tr = J.mc_filter(((en.get("tr") if en is Dictionary else J.g(en, "tr")) if J.t((en.get("tr") if en is Dictionary else J.g(en, "tr"))) else []), _f3)
	var k = ((J.n(HUNGER_ECHO) * J.n(L_GameSkillsMarket.stageMul({"stage": st}, "hp"))) * (1.25 if J.mc_includes(tr, "thick") else 1.0))
	var ka = (((J.n(HUNGER_ECHO) * J.n(L_GameSkillsMarket.stageMul({"stage": st}, "atk"))) * (1.2 if J.mc_includes(tr, "vicious") else 1.0)) * (1.15 if J.mc_includes(tr, "unmarred") else 1.0))
	J.call_static("Object", "assign", [a, {"name": ("Echo of " + J.s((en.get("nick") if en is Dictionary else J.g(en, "nick")))), "base": "Memorial Echo", "role": role, "hf": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "af": (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)), "elite": false, "maxHp": J.m_max_v([1.0, J.m_round((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(k)))]), "atk": J.m_max_v([1.0, J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(ka)))]), "echo": {"kind": ((en.get("kind") if en is Dictionary else J.g(en, "kind")) if J.t((en.get("kind") if en is Dictionary else J.g(en, "kind"))) else ""), "day": J.bor((en.get("day") if en is Dictionary else J.g(en, "day")), 0.0), "bd": ((en.get("bd") if en is Dictionary else J.g(en, "bd")) if J.t((en.get("bd") if en is Dictionary else J.g(en, "bd"))) else null), "tr": tr}}])
	if a is Dictionary: a["hp"] = (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))
	else: J.sk(a, "hp", (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))
	J.del(a, "hx")
	return a

static func callEchoes(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(o = null):
		return (o.get("echo") if o is Dictionary else J.g(o, "echo"))
	var _f2 = func(o_1 = null):
		return (o_1.get("name") if o_1 is Dictionary else J.g(o_1, "name"))
	var used = J.new_obj("Set", [J.mc_map(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1), _f2)])
	var cap = echoCap()
	var got = []
	for en in J.iter(echoEntries()):
		if (J.ge(((e.get("echoN") if e is Dictionary else J.g(e, "echoN")) if J.t((e.get("echoN") if e is Dictionary else J.g(e, "echoN"))) else 0.0), cap) or (J.length_(L_GameRuns.liveFoes()) >= 6.0)):
			break
			pass
		if ((J.t((r.get("crossed") if r is Dictionary else J.g(r, "crossed"))) and J.eq((en.get("nick") if en is Dictionary else J.g(en, "nick")), J.g((r.get("crossed") if r is Dictionary else J.g(r, "crossed")), "nick"))) or (not J.t((en.get("stand") if en is Dictionary else J.g(en, "stand"))) and J.mc_has(used, ("Echo of " + J.s((en.get("nick") if en is Dictionary else J.g(en, "nick"))))))):
			continue
			pass
		var a = makeEcho(e, en)
		var _f3 = func(x = null):
			return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "mender")
		if (J.eq((a.get("role") if a is Dictionary else J.g(a, "role")), "mender") and J.mc_some(L_GameRuns.liveFoes(), _f3)):
			if a is Dictionary: a["role"] = "striker"
			else: J.sk(a, "role", "striker")
			pass
		L_GameData.foeScale([a], L_GameGateRules.foeAtkMul(L_GameData.ABBEY))
		L_GameGateRules.heatScale([a])
		L_GameGateRules.foeRise([a])
		J.mc_push((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), a)
		if e is Dictionary: e["echoN"] = J.add(((e.get("echoN") if e is Dictionary else J.g(e, "echoN")) if J.t((e.get("echoN") if e is Dictionary else J.g(e, "echoN"))) else 0.0), 1.0)
		else: J.sk(e, "echoN", J.add(((e.get("echoN") if e is Dictionary else J.g(e, "echoN")) if J.t((e.get("echoN") if e is Dictionary else J.g(e, "echoN"))) else 0.0), 1.0))
		J.mc_add(used, (a.get("name") if a is Dictionary else J.g(a, "name")))
		J.mc_push(got, a)
		pass
	L_GamePhyl.phylEcho(e)
	var _f4 = func(x_1 = null):
		return J.mc_replace((x_1.get("name") if x_1 is Dictionary else J.g(x_1, "name")), _RE0, "")
	J.fcall(L_GameRuns.log_, [((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reads from your Memorial: ") + J.mc_join(J.mc_map(got, _f4), ", ")) + " stand") + ("" if ((float(got.size()) if got is Array else J.length_(got)) > 1.0) else "s")) + " again, in gold ink.") if J.t((float(got.size()) if got is Array else J.length_(got))) else (J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reaches into the Memorial, but no one more answers.")), "bad"])

static func echoFades(e = null):
	if e is Dictionary: e["dead"] = true
	else: J.sk(e, "dead", true)
	L_GameBossKits.bossFoeDies(e)
	J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " fades back into the Memorial."), "ok"])
	L_Fx.fxe("death", e)

static func fireKitMove3(e = null, mv = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (mv is String and mv == "erase"):
		var w = J.gt((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), 0.0)
		if P_ is Dictionary: P_["shield"] = 0.0
		else: J.sk(P_, "shield", 0.0)
		var what = ""
		if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0):
			if r is Dictionary: r["frenzy"] = 0.0
			else: J.sk(r, "frenzy", 0.0)
			what = "Unholy Frenzy"
			pass
		else:
			var _f1 = func(m = null):
				return J.gt((m.get("mw") if m is Dictionary else J.g(m, "mw")), 0.0)
			if J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1):
				var _f2 = func(m_1 = null):
					J.del(m_1, "mw")
				J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
				what = "your Bone Shields"
				pass
		J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " erases ") + J.mc_join(J.mc_filter([("your Bone Ward" if (w is Array or w is Dictionary or (w and w == w)) else ""), what], J.builtin("Boolean")), " and ")) + ("." if ((w is Array or w is Dictionary or (w and w == w)) or (what is Array or what is Dictionary or (what and what == what))) else " nothing: you held no blessing.")), ("bad" if ((w is Array or w is Dictionary or (w and w == w)) or (what is Array or what is Dictionary or (what and what == what))) else "ok")])
		pass
	else:
		if (mv is String and mv == "hollow"):
			var tot = [null]
			tot[0] = 0.0
			var _f3 = func(a = null):
				tot[0] = J.add(tot[0], L_GameBossKits.bossHit(e, a, 0.55, "shad", mv))
			J.mc_forEach(J.mc_filter(L_GameRuns.allies(), J.fv(L_GameBossKits.hittable)), _f3)
			J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " sings a Hollow Hymn over your side for ") + J.s(tot[0])) + "."), "bad"])
			pass
		else:
			if (mv is String and mv == "hunger"):
				var _t4 = L_GameBossKits.strongestMinion()
				var t = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else P_)
				var d = L_GameBossKits.bossHit(e, t, 1.3, "shad", mv)
				var h = J.m_min_v([(J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) - J.n((e.get("hp") if e is Dictionary else J.g(e, "hp")))), J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(HUNGER_HEAL)) * J.n(L_GameGateRules.blightK(e))))])
				var _o5 = e
				var _t6 = J.add((_o5.get("hp") if _o5 is Dictionary else J.g(_o5, "hp")), h)
				if _o5 is Dictionary: _o5["hp"] = _t6
				else: J.sk(_o5, "hp", _t6)
				J.fcall(L_GameRuns.log_, [(((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " feeds on ") + J.s(("you" if J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "p") else L_GameRuns.nameOf(t)))) + " for ") + J.s(d)) + " and mends ") + J.s(h)) + "."), "bad"])
				pass
			else:
				if (mv is String and mv == "remember"):
					callEchoes(e)
					pass
				else:
					if (mv is String and mv == "readaloud"):
						var m_2 = readable()
						var t_1 = (readAloud(e, m_2) if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) else m_2)
						if (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)):
							if m_2 is Dictionary: m_2["readBy"] = "fight"
							else: J.sk(m_2, "readBy", "fight")
							J.fcall(L_GameRuns.log_, [(((((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reads ") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + "'s ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t_1), "name"))) + " aloud. ") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + " forgets it for this fight."), "bad"])
							pass
						else:
							var w_1 = L_GameBossKits.strongestMinion()
							if (w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1)):
								L_GameGateRules.addSt(w_1, "hexed", 2.0)
								pass
							J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reads aloud, but finds no trait to take") + (((": " + J.s((w_1.get("nick") if w_1 is Dictionary else J.g(w_1, "nick")))) + " is Hexed instead") if (w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1)) else "")) + "."), "bad"])
							pass
						pass
					else:
						if (mv is String and mv == "writename"):
							if J.gt((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), 0.0):
								if P_ is Dictionary: P_["shield"] = 0.0
								else: J.sk(P_, "shield", 0.0)
								J.fcall(L_GameRuns.log_, ["The pen comes down on your Bone Ward and breaks it instead of you.", "ok"])
								pass
							else:
								var d_1 = J.m_max_v([0.0, (J.n((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) - 1.0)])
								J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "blow", L_GameRuns.blowNote({"n": (e.get("name") if e is Dictionary else J.g(e, "name")), "k": "sig", "mv": mv}))
								var _o7 = P_
								var _t8 = (J.n((_o7.get("hp") if _o7 is Dictionary else J.g(_o7, "hp"))) - J.n(d_1))
								if _o7 is Dictionary: _o7["hp"] = _t8
								else: J.sk(_o7, "hp", _t8)
								if (d_1 is Array or d_1 is Dictionary or (d_1 and d_1 == d_1)):
									L_GameRuns.mark("p", d_1, 0.0)
									if r is Dictionary: r["hurt"] = true
									else: J.sk(r, "hurt", true)
									pass
								L_Fx.fxe("hurt", P_, {"crit": 1.0})
								J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " writes your name. You drop to 1 HP."), "bad"])
								pass
							pass
						else:
							if (mv is String and mv == "devour"):
								if e is Dictionary: e["devU"] = 1.0
								else: J.sk(e, "devU", 1.0)
								var m_3 = L_GameBossKits.strongestMinion()
								if not (m_3 is Array or m_3 is Dictionary or (m_3 and m_3 == m_3)):
									J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " reaches for the margin, but no minion stands in it."), "ok"])
									pass
								else:
									if (J.eq((r.get("guard") if r is Dictionary else J.g(r, "guard")), (r.get("turn") if r is Dictionary else J.g(r, "turn"))) and J.t(L_GameFaithStory.guardFront())):
										var g = L_GameFaithStory.guardFront()
										J.del(r, "guard")
										var d_2 = L_GameBossKits.bossHit(e, g, 1.5, "shad", mv)
										J.fcall(L_GameRuns.log_, [(((((J.s((g.get("nick") if g is Dictionary else J.g(g, "nick"))) + " plants itself in the margin. ") + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + " bites it for ") + J.s(d_2)) + " and swallows nothing."), "ok"])
										pass
									else:
										if m_3 is Dictionary: m_3["hp"] = 0.0
										else: J.sk(m_3, "hp", 0.0)
										L_Fx.fxe("death", m_3)
										J.fcall(L_GameRuns.log_, [(((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " devours ") + J.s((m_3.get("nick") if m_3 is Dictionary else J.g(m_3, "nick")))) + " from the margin."), "bad"])
										pass
								pass
							else:
								return L_GameSiege2.fireKitMove4(e, mv)
								pass
	return true

static func hungerChip(e = null):
	if not J.t((e.get("hunger") if e is Dictionary else J.g(e, "hunger"))):
		return ""
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(o = null):
		return (o.get("echo") if o is Dictionary else J.g(o, "echo"))
	return ((((((((" &middot; <span class=\"kit\" title=\"Its pages: 100% to " + J.s(J.m_round((J.n((HUNGER_AT[0] if HUNGER_AT is Array and HUNGER_AT.size() > 0 else J.gi(HUNGER_AT, 0.0))) * 100.0)))) + "% The Blank Page, to ") + J.s(J.m_round((J.n((HUNGER_AT[1] if HUNGER_AT is Array and HUNGER_AT.size() > 1 else J.gi(HUNGER_AT, 1.0))) * 100.0)))) + "% The Remembered, then The Last Entry.\">Page ") + J.s((e.get("ph") if e is Dictionary else J.g(e, "ph")))) + "/3</span>") + (((((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g((HUNGER_PH[3] if HUNGER_PH is Array and HUNGER_PH.size() > 3 else J.gi(HUNGER_PH, 3.0)), "desc"))) + "\">The book: ") + J.s(((r.get("p3n") if r is Dictionary else J.g(r, "p3n")) if J.t((r.get("p3n") if r is Dictionary else J.g(r, "p3n"))) else 0.0))) + "/") + J.s(HUNGER_ACTS)) + "</span>") if J.eq((e.get("ph") if e is Dictionary else J.g(e, "ph")), 3.0) else "")) + (((" &middot; <span class=\"kit\" title=\"" + J.s(J.g((HUNGER_PH[2] if HUNGER_PH is Array and HUNGER_PH.size() > 2 else J.gi(HUNGER_PH, 2.0)), "desc"))) + "\">Echoes guard it</span>") if (J.eq((e.get("ph") if e is Dictionary else J.g(e, "ph")), 2.0) and J.mc_some(L_GameRuns.liveFoes(), _f1)) else ""))

static func hungerKitTxt():
	var _f1 = func(p = null):
		var _f2 = func(m = null):
			return J.g(J.gi(L_GameGateRules.BOSS_ABIL, m), "name")
		return ((((((("Page " + J.s(p)) + ", ") + J.s(J.g(J.gi(HUNGER_PH, p), "name"))) + ": ") + J.mc_join(J.mc_map(J.g(J.gi(HUNGER_PH, p), "kit"), _f2), " · ")) + ". ") + J.s(J.g(J.gi(HUNGER_PH, p), "desc")))
	return J.mc_join(J.mc_map([1.0, 2.0, 3.0], _f1), " ")

static func abbeyPage(n = null):
	return (not not (J.t(J.gi(L_GameFaithStory.LORE_PAGES, n)) and J.t(J.g(J.gi(L_GameFaithStory.LORE_PAGES, n), "abbey"))))

static func cyc(k = null):
	var _t2 = L_GamePlayer.T_(k)
	var _t3 = (J.gi((L_GameData.S.get("cyc0") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cyc0")), k) if J.t((L_GameData.S.get("cyc0") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cyc0"))) else (L_GameData.S.get("cyc0") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cyc0")))
	return J.m_max_v([0.0, (J.n(_t2) - J.n((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)))])

static func hasInsc(id = null):
	return (not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.call_static("Array", "isArray", [(L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))])) and J.mc_includes((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")), id)))

static func inscOffer():
	var _f1 = func(id = null):
		var _t2 = (not J.t(hasInsc(id)))
		return (J.mcall(J.gi(INSCRIPTIONS, id), "ok", []) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.mc_filter(INSC_IDS, _f1) if ((J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))) and not J.t(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "ins"))) and J.lt(J.length_(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else [])), INSC_MAX)) else [])

static func fallenK():
	return ((J.m_min_v([INSC_FALLEN_MAX, J.length_(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []))]) * J.n(INSC_FALLEN)) if J.t(hasInsc("fallen")) else 0.0)

static func quietLocked():
	return (not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("quiet") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quiet")))))

static func endingVariant(k = null):
	var L_ = []
	var f = L_GamePantheon.faithOf()
	var mem = J.length_(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []))
	var _f1 = func(m = null):
		return J.ge((m.get("stage") if m is Dictionary else J.g(m, "stage")), 4.0)
	var eternal = J.mc_some(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	var rv_ = (J.gt(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "wins"), 0.0) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	J.mc_push(L_, ("The Old Gods you swore to are quiet tonight, as if they had been waiting to hear how it ends." if (f is String and f == "hon") else ("The thing you swore to below the shrine laughs once, softly, and does not say whether it is pleased." if (f is Array or f is Dictionary or (f and f == f)) else "You swore to no one, and no one comes to claim you.")))
	J.mc_push(L_, ("Somewhere in the valley the other scribe closes their own book unfinished. You beat them, and they know it." if (rv_ is Array or rv_ is Dictionary or (rv_ and rv_ == rv_)) else "The other scribe is still out there, writing. Some day the two of you will meet over the same grave."))
	J.mc_push(L_, ("The Memorial is a city of names now." if J.ge(mem, 30.0) else ("The Memorial holds more names than the town does." if J.ge(mem, 10.0) else "The Memorial is small. You were careful with them.")))
	if (eternal is Array or eternal is Dictionary or (eternal and eternal == eternal)):
		J.mc_push(L_, "One of yours stands at your shoulder, old enough to remember the first page.")
		pass
	var e = L_GamePhyl.phylEnding(k)
	if (e is Array or e is Dictionary or (e and e == e)):
		J.mc_push(L_, e)
		pass
	var _f2 = func(a = null):
		return (a.get("p") if a is Dictionary else J.g(a, "p"))
	var h = J.mc_find(L_GameAppr.apprL(), _f2)
	if (h is Array or h is Dictionary or (h and h == h)):
		J.mc_push(L_, (J.s((h.get("n") if h is Dictionary else J.g(h, "n"))) + " waits at your elbow, ordained, close enough to read the last line."))
		pass
	return J.mc_join(L_, " ")

static func chooseEnding(k = null):
	if (((not J.t(J.gi(ENDINGS, k)) or not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage")))) or J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["ending"] = {"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), "v": endingVariant(k), "army": J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), "deaths": L_GamePlayer.L_("deaths")}
	else: J.sk(L_GameData.S, "ending", {"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), "v": endingVariant(k), "army": J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), "deaths": L_GamePlayer.L_("deaths")})
	if L_GameData.S is Dictionary: L_GameData.S["endHist"] = J.mc_concat(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else []), [{"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0)}])
	else: J.sk(L_GameData.S, "endHist", J.mc_concat(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else []), [{"k": k, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0)}]))
	L_GamePlayer.tally(("endClosed" if (k is String and k == "closed") else "endKept"))
	L_GameFaithStory.unlockStory(("end_closed" if (k is String and k == "closed") else "end_kept"))
	L_GamePlayer.moment(J.g(J.gi(ENDINGS, k), "name"), "gold")
	J.fcall(L_Scenes.sfx, ["carve"])
	L_GamePlayer.checkTitles()
	return true

static func inscribe(id = null):
	if not J.mc_includes(inscOffer(), id):
		return false
		pass
	if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = J.mc_concat(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else []), [id])
	else: J.sk(L_GameData.S, "inscriptions", J.mc_concat(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else []), [id]))
	J.sk((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "ins", id)
	L_GamePlayer.notify(((("The Ledger keeps an inscription: " + J.s(J.g(J.gi(INSCRIPTIONS, id), "name"))) + ". ") + J.s(J.g(J.gi(INSCRIPTIONS, id), "desc"))), "story")
	return true

static func lastPageCheck():
	if ((((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY))) and not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))) and not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage")))):
		if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(L_GameData.S, "lastPage", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		pass
	if (J.t((L_GameData.S.get("quiet") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quiet"))) and J.gt(L_GameRivalTrials.distinctClears(), 0.0)):
		J.del(L_GameData.S, "quiet")
		L_GameFaithStory.unlockStory("stir")
		pass

static func ngpEnding(keep = null):
	var E_ = (L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))
	if keep is Dictionary: keep["inscriptions"] = J.mc_slice(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else []))
	else: J.sk(keep, "inscriptions", J.mc_slice(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else [])))
	if keep is Dictionary: keep["endHist"] = J.mc_slice(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else []))
	else: J.sk(keep, "endHist", J.mc_slice(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else [])))
	if keep is Dictionary: keep["cycle"] = (("quiet" if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "closed") else "keeper") if (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) else null)
	else: J.sk(keep, "cycle", (("quiet" if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "closed") else "keeper") if (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) else null))
	var _f1 = func(k = null):
		return [k, L_GamePlayer.T_(k)]
	if keep is Dictionary: keep["cyc0"] = J.call_static("Object", "fromEntries", [J.mc_map(CYC_KEYS, _f1)])
	else: J.sk(keep, "cyc0", J.call_static("Object", "fromEntries", [J.mc_map(CYC_KEYS, _f1)]))
	return keep

static func ngpEndingStart():
	if J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "quiet"):
		if L_GameData.S is Dictionary: L_GameData.S["quiet"] = 1.0
		else: J.sk(L_GameData.S, "quiet", 1.0)
		pass
	if J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "keeper"):
		if L_GameData.S is Dictionary: L_GameData.S["ledgerBoss"] = J.m_floor((J.m_random() * J.n(L_GameData.GATE_N)))
		else: J.sk(L_GameData.S, "ledgerBoss", J.m_floor((J.m_random() * J.n(L_GameData.GATE_N))))
		L_GamePlayer.notify((((("The Ledger remembers " + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss"))), "boss"), 0.0))) + ". It waits in ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss"))), "name"))) + " in Ledger form: in its second phase from the start, its heart paid twice."), "story")
		pass

static func ngpQuiet():
	return (QUIET_FOE if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "quiet")) else 1.0)

static func ledgerRoom(list = null, di = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((((((not J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "keeper")) or (not J.eq((L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss")), di))) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		return null
		pass
	for e in J.iter(list):
		if ((((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) and J.eq((e.get("base") if e is Dictionary else J.g(e, "base")), J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "boss"), 0.0))) and not J.t((e.get("ledger") if e is Dictionary else J.g(e, "ledger")))):
			if e is Dictionary: e["ledger"] = 1.0
			else: J.sk(e, "ledger", 1.0)
			if e is Dictionary: e["name"] = ("Ledger-Bound " + J.mc_replace((e.get("name") if e is Dictionary else J.g(e, "name")), _RE1, ""))
			else: J.sk(e, "name", ("Ledger-Bound " + J.mc_replace((e.get("name") if e is Dictionary else J.g(e, "name")), _RE1, "")))
			if (J.t((e.get("abil") if e is Dictionary else J.g(e, "abil"))) and not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))):
				if e is Dictionary: e["phase2"] = true
				else: J.sk(e, "phase2", true)
				if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
				else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
				if e is Dictionary: e["alt"] = true
				else: J.sk(e, "alt", true)
				if e is Dictionary: e["abilT"] = J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0])
				else: J.sk(e, "abilT", J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0]))
				L_GameBossKits.bossTwist(e)
				pass
			pass
		pass

static func endingFix(g = null):
	var _f1 = func(v = null, d = null):
		return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var num_ = _f1
	var _f2 = func(o = null):
		return ((not J.call_static("Array", "isArray", [o])) if J.t((J.eq(J.typeof_(o), "object") if J.t((not not (o is Array or o is Dictionary or (o and o == o)))) else (not not (o is Array or o is Dictionary or (o and o == o))))) else (J.eq(J.typeof_(o), "object") if J.t((not not (o is Array or o is Dictionary or (o and o == o)))) else (not not (o is Array or o is Dictionary or (o and o == o)))))
	var obj = _f2
	var _f3 = func(id = null):
		return J.gi(INSCRIPTIONS, id)
	if g is Dictionary: g["inscriptions"] = (J.mc_slice(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((g.get("inscriptions") if g is Dictionary else J.g(g, "inscriptions")), _f3)]))]), 0.0, INSC_MAX) if J.call_static("Array", "isArray", [(g.get("inscriptions") if g is Dictionary else J.g(g, "inscriptions"))]) else [])
	else: J.sk(g, "inscriptions", (J.mc_slice(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((g.get("inscriptions") if g is Dictionary else J.g(g, "inscriptions")), _f3)]))]), 0.0, INSC_MAX) if J.call_static("Array", "isArray", [(g.get("inscriptions") if g is Dictionary else J.g(g, "inscriptions"))]) else []))
	var _f4 = func(e = null):
		var _t5 = J.fcall(obj, [e])
		return (J.gi(ENDINGS, (e.get("k") if e is Dictionary else J.g(e, "k"))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _f6 = func(e_1 = null):
		return {"k": (e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k")), "day": J.m_max_v([1.0, J.m_floor(J.fcall(num_, [(e_1.get("day") if e_1 is Dictionary else J.g(e_1, "day")), 1.0]))]), "cycle": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [(e_1.get("cycle") if e_1 is Dictionary else J.g(e_1, "cycle")), 0.0]))])}
	if g is Dictionary: g["endHist"] = (J.mc_map(J.mc_filter((g.get("endHist") if g is Dictionary else J.g(g, "endHist")), _f4), _f6) if J.call_static("Array", "isArray", [(g.get("endHist") if g is Dictionary else J.g(g, "endHist"))]) else [])
	else: J.sk(g, "endHist", (J.mc_map(J.mc_filter((g.get("endHist") if g is Dictionary else J.g(g, "endHist")), _f4), _f6) if J.call_static("Array", "isArray", [(g.get("endHist") if g is Dictionary else J.g(g, "endHist"))]) else []))
	if g is Dictionary: g["ending"] = ({"k": J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "k"), "day": J.m_max_v([1.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "day"), 1.0]))]), "cycle": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "cycle"), 0.0]))]), "v": (J.mc_replace(J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "v"), J.re("[<>&\"]", "g"), "") if J.eq(J.typeof_(J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "v")), "string") else ""), "army": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "army"), 0.0]))]), "deaths": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "deaths"), 0.0]))]), "ins": (J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins") if J.t(J.gi(INSCRIPTIONS, J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins"))) else null)} if (J.t(J.fcall(obj, [(g.get("ending") if g is Dictionary else J.g(g, "ending"))])) and J.t(J.gi(ENDINGS, J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "k")))) else null)
	else: J.sk(g, "ending", ({"k": J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "k"), "day": J.m_max_v([1.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "day"), 1.0]))]), "cycle": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "cycle"), 0.0]))]), "v": (J.mc_replace(J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "v"), J.re("[<>&\"]", "g"), "") if J.eq(J.typeof_(J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "v")), "string") else ""), "army": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "army"), 0.0]))]), "deaths": J.m_max_v([0.0, J.m_floor(J.fcall(num_, [J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "deaths"), 0.0]))]), "ins": (J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins") if J.t(J.gi(INSCRIPTIONS, J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins"))) else null)} if (J.t(J.fcall(obj, [(g.get("ending") if g is Dictionary else J.g(g, "ending"))])) and J.t(J.gi(ENDINGS, J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "k")))) else null))
	if (J.t((g.get("ending") if g is Dictionary else J.g(g, "ending"))) and not J.t(J.g((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins"))):
		J.del((g.get("ending") if g is Dictionary else J.g(g, "ending")), "ins")
		pass
	if g is Dictionary: g["lastPage"] = J.m_max_v([0.0, J.m_floor(J.fcall(num_, [(g.get("lastPage") if g is Dictionary else J.g(g, "lastPage")), 0.0]))])
	else: J.sk(g, "lastPage", J.m_max_v([0.0, J.m_floor(J.fcall(num_, [(g.get("lastPage") if g is Dictionary else J.g(g, "lastPage")), 0.0]))]))
	if g is Dictionary: g["cycle"] = ((g.get("cycle") if g is Dictionary else J.g(g, "cycle")) if (J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "quiet") or J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "keeper")) else null)
	else: J.sk(g, "cycle", ((g.get("cycle") if g is Dictionary else J.g(g, "cycle")) if (J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "quiet") or J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "keeper")) else null))
	if (((J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "keeper") and J.call_static("Number", "isInteger", [(g.get("ledgerBoss") if g is Dictionary else J.g(g, "ledgerBoss"))])) and J.ge((g.get("ledgerBoss") if g is Dictionary else J.g(g, "ledgerBoss")), 0.0)) and J.lt((g.get("ledgerBoss") if g is Dictionary else J.g(g, "ledgerBoss")), L_GameData.GATE_N)):
		pass
	else:
		J.del(g, "ledgerBoss")
		pass
	if (J.t((g.get("quiet") if g is Dictionary else J.g(g, "quiet"))) and J.eq((g.get("cycle") if g is Dictionary else J.g(g, "cycle")), "quiet")):
		if g is Dictionary: g["quiet"] = 1.0
		else: J.sk(g, "quiet", 1.0)
		pass
	else:
		J.del(g, "quiet")
		pass
	var _f7 = func(k = null):
		return [k, J.m_max_v([0.0, J.fcall(num_, [J.gi((g.get("cyc0") if g is Dictionary else J.g(g, "cyc0")), k), 0.0])])]
	if g is Dictionary: g["cyc0"] = (J.call_static("Object", "fromEntries", [J.mc_map(CYC_KEYS, _f7)]) if J.t(J.fcall(obj, [(g.get("cyc0") if g is Dictionary else J.g(g, "cyc0"))])) else null)
	else: J.sk(g, "cyc0", (J.call_static("Object", "fromEntries", [J.mc_map(CYC_KEYS, _f7)]) if J.t(J.fcall(obj, [(g.get("cyc0") if g is Dictionary else J.g(g, "cyc0"))])) else null))
	if not J.t((g.get("cyc0") if g is Dictionary else J.g(g, "cyc0"))):
		J.del(g, "cyc0")
		pass

static func endedAs(k = null):
	var _f1 = func(e = null):
		return J.eq((e.get("k") if e is Dictionary else J.g(e, "k")), k)
	return (not not ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and ((J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))) and J.eq(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k"), k)) or J.mc_some(((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist")) if J.t((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))) else []), _f1))))

static var _RE0 = J.re("^Echo of ", "")
static var _RE1 = J.re("^The ", "")
