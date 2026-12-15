# Translated from src/game-rival-arc.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameRivalArc
extends RefCounted

static var ARC_CH = null
static var ARC_FIGHTS = null
static var ARC_SIEGE_DAYS = null
static var ARC_SIEGE_BACK = null
static var ARC_SIEGE_K = null
static var RECL_K = null
static var RECL_LV = null
static var ARC_GATE_DAYS = null
static var ARC_GATE_WAIT = null
static var ARC_GATE_K = null
static var ARC_RECL_RAISE = null
static var ARC_DUEL_K = null
static var ARC_DUEL_WAIT = null
static var ARC_LAST_HEAL = null
static var ARC_CLEAN = null
static var BOOK_K = null
static var TWO_BOOKS_MAX = null
static var rivalArcOn = null
static var ARC_VOICE = null
static var RIVAL_UQ = null

static func _top():
	ARC_CH = ["", "Margins", "The Open Hand", "Fire at the Walls", "Their Own Gate", "The Reckoning"]
	ARC_FIGHTS = 2.0
	ARC_SIEGE_DAYS = 10.0
	ARC_SIEGE_BACK = 2.0
	ARC_SIEGE_K = 1.25
	RECL_K = 0.05
	RECL_LV = 3.0
	ARC_GATE_DAYS = 7.0
	ARC_GATE_WAIT = 10.0
	ARC_GATE_K = 1.4
	ARC_RECL_RAISE = 25.0
	ARC_DUEL_K = 0.9
	ARC_DUEL_WAIT = 7.0
	ARC_LAST_HEAL = 0.06
	ARC_CLEAN = 5.0
	BOOK_K = 0.1
	TWO_BOOKS_MAX = 15.0
	var _f1 = func():
		return true
	rivalArcOn = _f1
	ARC_VOICE = J.data("game_rival_arc", "ARC_VOICE")
	J.mc_push(L_GameFaithStory.STORY, J.data("game_rival_arc", "STORY+"), J.data("game_rival_arc", "STORY+#2"), J.data("game_rival_arc", "STORY+#3"))
	var _f2 = func(id = null):
		var _f3 = func(s = null):
			return J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), id)
		J.si(L_GameFaithStory.STORY_BY, id, J.mc_find(L_GameFaithStory.STORY, _f3))
	J.mc_forEach(["rarc2", "rarc3", "rarc3w"], _f2)
	RIVAL_UQ = ["r1", "r2", "r3"]
	if L_GameData.ITEM is Dictionary: L_GameData.ITEM["r1"] = {"id": "r1", "name": "The Thief's Quill", "slot": "weapon", "glyph": "i_rquill", "stats": {"atk": 70.0, "crit": 20.0, "intelligence": 12.0}, "flag": "quill", "set": 5.0, "tier": 5.0, "uq": true, "kind": "u", "rival": true}
	else: J.sk(L_GameData.ITEM, "r1", {"id": "r1", "name": "The Thief's Quill", "slot": "weapon", "glyph": "i_rquill", "stats": {"atk": 70.0, "crit": 20.0, "intelligence": 12.0}, "flag": "quill", "set": 5.0, "tier": 5.0, "uq": true, "kind": "u", "rival": true})
	if L_GameData.ITEM is Dictionary: L_GameData.ITEM["r2"] = J.data("game_rival_arc", "ITEM.r2")
	else: J.sk(L_GameData.ITEM, "r2", J.data("game_rival_arc", "ITEM.r2"))
	if L_GameData.ITEM is Dictionary: L_GameData.ITEM["r3"] = {"id": "r3", "name": "The Other Ledger", "slot": "relic", "glyph": "i_rledger", "stats": {"mpow": 32.0, "will": 14.0, "mana": 180.0, "raise": 16.0}, "flag": "twobooks", "set": 5.0, "tier": 5.0, "uq": true, "kind": "u", "rival": true}
	else: J.sk(L_GameData.ITEM, "r3", {"id": "r3", "name": "The Other Ledger", "slot": "relic", "glyph": "i_rledger", "stats": {"mpow": 32.0, "will": 14.0, "mana": 180.0, "raise": 16.0}, "flag": "twobooks", "set": 5.0, "tier": 5.0, "uq": true, "kind": "u", "rival": true})
	J.call_static("Object", "assign", [L_GameData.FLAGS, J.data("game_rival_arc", "FLAGS+")])
	J.mc_push(L_GameGateRules.USET, {"name": "The Rival's Book", "from": "The rival, ended", "ids": J.mc_slice(RIVAL_UQ), "b": {"2": {"mpow": 10.0, "raise": 5.0}, "3": {"dmgp": 8.0, "hpp": 6.0}}})
	var _f4 = func(id_1 = null):
		J.sk(J.gi(L_GameData.ITEM, id_1), "uset", ((float(L_GameGateRules.USET.size()) if L_GameGateRules.USET is Array else J.length_(L_GameGateRules.USET)) - 1.0))
	J.mc_forEach(RIVAL_UQ, _f4)
	J.mc_push(L_GameFaithStory.STORY, J.data("game_rival_arc", "STORY+#4"), J.data("game_rival_arc", "STORY+#5"), J.data("game_rival_arc", "STORY+#6"), J.data("game_rival_arc", "STORY+#7"))
	var _f5 = func(id_2 = null):
		var _f6 = func(s_1 = null):
			return J.eq((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")), id_2)
		J.si(L_GameFaithStory.STORY_BY, id_2, J.mc_find(L_GameFaithStory.STORY, _f6))
	J.mc_forEach(["rarc4", "rarc5d", "rend", "rspare"], _f5)
	J.call_static("Object", "assign", [ARC_VOICE, J.data("game_rival_arc", "ARC_VOICE+")])

static func arc():
	var g = L_GameRivalTrials.rv()
	if (not J.t((g.get("arc") if g is Dictionary else J.g(g, "arc"))) or (not J.eq(J.typeof_((g.get("arc") if g is Dictionary else J.g(g, "arc"))), "object"))):
		if g is Dictionary: g["arc"] = L_GameRivalTrials.arcDef()
		else: J.sk(g, "arc", L_GameRivalTrials.arcDef())
		pass
	return (g.get("arc") if g is Dictionary else J.g(g, "arc"))

static func arcVoice(ch = null):
	var L_ = J.gi(ARC_VOICE, ch)
	var g = L_GameRivalTrials.rv()
	return ((((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + ": \"") + J.s(J.gi(L_, (g.get("name") if g is Dictionary else J.g(g, "name"))))) + "\"") if ((L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) and J.t(J.gi(L_, (g.get("name") if g is Dictionary else J.g(g, "name"))))) else "")

static func stashKey(b = null):
	return ((((J.s((b.get("day") if b is Dictionary else J.g(b, "day"))) + ":") + J.s((b.get("di") if b is Dictionary else J.g(b, "di")))) + ":") + J.s((b.get("name") if b is Dictionary else J.g(b, "name"))))

static func gateMob(k = null):
	for D_ in J.iter(J.mc_slice(L_GameData.DUNGEONS, 0.0, L_GameData.GATE_N)):
		var _f1 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), k)
		var m = J.mc_find((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f1)
		if (m is Array or m is Dictionary or (m and m == m)):
			return m
			pass
		pass
	return null

static func arcOpen(n = null, r = null):
	var a = arc()
	if J.ge((a.get("ch") if a is Dictionary else J.g(a, "ch")), n):
		return false
		pass
	if a is Dictionary: a["ch"] = n
	else: J.sk(a, "ch", n)
	J.si((a.get("op") if a is Dictionary else J.g(a, "op")), n, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally(("arcCh" + J.s(n)))
	if (n is float and n == 2.0):
		if a is Dictionary: a["sw"] = L_GamePlayer.T_("siegeWins")
		else: J.sk(a, "sw", L_GamePlayer.T_("siegeWins"))
		pass
	if (n is float and n == 3.0):
		if a is Dictionary: a["rs"] = 1.0
		else: J.sk(a, "rs", 1.0)
		pass
	if (n is float and n == 4.0):
		if a is Dictionary: a["gu"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_DAYS)
		else: J.sk(a, "gu", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_DAYS))
		pass
	if (n is float and n == 5.0):
		if a is Dictionary: a["rd"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)
		else: J.sk(a, "rd", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))
		pass
	var m = ((((("The rival's war, chapter " + J.s(n)) + ": ") + J.s(J.gi(ARC_CH, n))) + ". ") + ("Before a challenge you may now stake a Reserve minion against one of their stolen bodies (the Gates page)." if (n is float and n == 2.0) else ("Their next siege is coming, and the rival walks with it." if (n is float and n == 3.0) else ((("The Rival's Ledger, a gate built from the dead they stole, is open on the Gates page for " + J.s(ARC_GATE_DAYS)) + " days.") if (n is float and n == 4.0) else ((("Their gate has fallen. From tomorrow " + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + " waits for the last duel (the Gates page).") if (n is float and n == 5.0) else "")))))
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "bad"})
		pass
	else:
		L_GamePlayer.notify(m, "bad")
		pass
	var v = arcVoice(n)
	if (v is Array or v is Dictionary or (v and v == v)):
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": v, "c": "bad"})
			pass
		else:
			L_GamePlayer.notify(v, "bad")
			pass
		pass
	L_GameFaithStory.unlockStory(("rarc" + J.s(n)), (r if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))) else null))
	return true

static func arcTick(r = null):
	if (((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t(J.fcall(rivalArcOn, []))) or not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))) or J.t(L_GameAfter.succLive())):
		return null
		pass
	var g = L_GameRivalTrials.rv()
	if (not J.t((g.get("name") if g is Dictionary else J.g(g, "name"))) or not J.t((g.get("met") if g is Dictionary else J.g(g, "met")))):
		return null
		pass
	var a = arc()
	if (J.t((a.get("wg") if a is Dictionary else J.g(a, "wg"))) and (J.lt(J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) or not J.t(wagerLive()))):
		if a is Dictionary: a["wg"] = null
		else: J.sk(a, "wg", null)
		pass
	if (J.lt((a.get("ch") if a is Dictionary else J.g(a, "ch")), 2.0) and J.ge((a.get("f") if a is Dictionary else J.g(a, "f")), ARC_FIGHTS)):
		arcOpen(2.0, r)
		pass
	if (((J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 2.0) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add((J.gi((a.get("op") if a is Dictionary else J.g(a, "op")), 2.0) if J.t(J.gi((a.get("op") if a is Dictionary else J.g(a, "op")), 2.0)) else 0.0), ARC_SIEGE_DAYS))) and J.gt(L_GamePlayer.T_("siegeWins"), (a.get("sw") if a is Dictionary else J.g(a, "sw")))) and J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))):
		arcOpen(3.0, r)
		pass
	if (J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 3.0) and J.ge((a.get("rs") if a is Dictionary else J.g(a, "rs")), 2.0)):
		arcOpen(4.0, r)
		pass
	if J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 4.0):
		if (J.t((a.get("gu") if a is Dictionary else J.g(a, "gu"))) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (a.get("gu") if a is Dictionary else J.g(a, "gu")))):
			if a is Dictionary: a["gu"] = 0.0
			else: J.sk(a, "gu", 0.0)
			if a is Dictionary: a["gr"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_WAIT)
			else: J.sk(a, "gr", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_WAIT))
			L_GamePlayer.notify((((("The Rival's Ledger closes. " + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + " will open it again in ") + J.s(ARC_GATE_WAIT)) + " days."), "bad")
			pass
		else:
			if ((not J.t((a.get("gu") if a is Dictionary else J.g(a, "gu"))) and J.t((a.get("gr") if a is Dictionary else J.g(a, "gr")))) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (a.get("gr") if a is Dictionary else J.g(a, "gr")))):
				if a is Dictionary: a["gr"] = 0.0
				else: J.sk(a, "gr", 0.0)
				if a is Dictionary: a["gu"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_DAYS)
				else: J.sk(a, "gu", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_GATE_DAYS))
				L_GamePlayer.notify((("The Rival's Ledger opens again on the Gates page for " + J.s(ARC_GATE_DAYS)) + " days."), "bad")
				pass
		pass
	if (((J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 3.0) and J.eq((a.get("rs") if a is Dictionary else J.g(a, "rs")), 1.0)) and J.t(L_GamePhasesTown.siegeWarned())) and (not J.eq((a.get("rw") if a is Dictionary else J.g(a, "rw")), J.g(L_GamePhasesTown.sg(), "next")))):
		if a is Dictionary: a["rw"] = J.g(L_GamePhasesTown.sg(), "next")
		else: J.sk(a, "rw", J.g(L_GamePhasesTown.sg(), "next"))
		L_GamePlayer.notify((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " has paid the living. Their siege comes with the rival and their stolen dead in the Captain's place."), "bad")
		pass

static func wagerOpen():
	var _t1 = (J.fcall(rivalArcOn, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.fcall(L_GameRivalTrials.rivalOpen, []) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.ge(J.g(arc(), "ch"), 2.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (L_GameRivalTrials.rivalWarned() if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t6 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t7 = _t6
	if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)):
		var _t8 = J.g(L_GameRivalTrials.rv(), "stash")
		_t7 = (J.length_((_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else [])) > 0.0)
	return _t7

static func theirStake(m = null):
	if not (m is Array or m is Dictionary or (m and m == m)):
		return null
		pass
	var _t1 = J.g(L_GameRivalTrials.rv(), "stash")
	var _f2 = func(b = null):
		return J.ge((b.get("rankI") if b is Dictionary else J.g(b, "rankI")), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")))
	var _f3 = func(x = null, y = null):
		var _t4 = ((J.n((x.get("rankI") if x is Dictionary else J.g(x, "rankI"))) - J.n((y.get("rankI") if y is Dictionary else J.g(y, "rankI")))) if J.t((J.n((x.get("rankI") if x is Dictionary else J.g(x, "rankI"))) - J.n((y.get("rankI") if y is Dictionary else J.g(y, "rankI"))))) else (J.n((x.get("elite") if x is Dictionary else J.g(x, "elite"))) - J.n((y.get("elite") if y is Dictionary else J.g(y, "elite")))))
		return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (J.n((y.get("day") if y is Dictionary else J.g(y, "day"))) - J.n((x.get("day") if x is Dictionary else J.g(x, "day")))))
	var L_ = J.mc_sort(J.mc_filter((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else []), _f2), _f3)
	return ((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)) if J.t((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))) else null)

static func canStake(m = null):
	var _t1 = (J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))
	var _t2 = ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t((m.get("boss") if m is Dictionary else J.g(m, "boss")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not J.t((m.get("tw") if m is Dictionary else J.g(m, "tw")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = ((not not J.t(gateMob(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name")))))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	return ((not not J.t(theirStake(m))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)

static func wager(uid = null):
	if not J.t(wagerOpen()):
		return false
		pass
	var a = arc()
	if (uid == null):
		if a is Dictionary: a["wg"] = null
		else: J.sk(a, "wg", null)
		return true
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	var b = theirStake(m)
	if (not J.t(canStake(m)) or not (b is Array or b is Dictionary or (b and b == b))):
		return false
		pass
	if a is Dictionary: a["wg"] = {"uid": uid, "sk": stashKey(b), "day": J.g(L_GameRivalTrials.rv(), "next")}
	else: J.sk(a, "wg", {"uid": uid, "sk": stashKey(b), "day": J.g(L_GameRivalTrials.rv(), "next")})
	return true

static func wagerMine():
	var a = arc()
	var _f1 = func(m = null):
		var _t2 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t(J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "uid"))) else J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "uid")))
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = null
	if J.t((a.get("wg") if a is Dictionary else J.g(a, "wg"))):
		var _f5 = func(m_1 = null):
			var _t6 = (J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "uid")) and (not J.t((m_1.get("thrall") if m_1 is Dictionary else J.g(m_1, "thrall")))))
			return ((not J.t((m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall")))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		var _t7 = J.mc_find(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), _f5)
		_t4 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else null)
	else:
		_t4 = null
	return _t4

static func wagerTheirs():
	var a = arc()
	var _f2 = func(b = null):
		return J.eq(stashKey(b), J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "sk"))
	var _t4 = null
	if J.t((a.get("wg") if a is Dictionary else J.g(a, "wg"))):
		var _t5 = J.g(L_GameRivalTrials.rv(), "stash")
		var _f6 = func(b_1 = null):
			return J.eq(stashKey(b_1), J.g((a.get("wg") if a is Dictionary else J.g(a, "wg")), "sk"))
		var _t7 = J.mc_find((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else []), _f6)
		_t4 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else null)
	else:
		_t4 = null
	return _t4

static func wagerLive():
	var a = arc()
	var _t1 = ((not not J.t(wagerMine())) if J.t((not not J.t((a.get("wg") if a is Dictionary else J.g(a, "wg"))))) else (not not J.t((a.get("wg") if a is Dictionary else J.g(a, "wg")))))
	return ((not not J.t(wagerTheirs())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func bodyMinion(b = null, why = null):
	var lv = J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - J.n(RECL_LV))])
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	var m = {"uid": (_t2 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (b.get("name") if b is Dictionary else J.g(b, "name")), "kind": (b.get("base") if b is Dictionary else J.g(b, "base")), "role": (b.get("role") if b is Dictionary else J.g(b, "role")), "rankI": (b.get("rankI") if b is Dictionary else J.g(b, "rankI")), "lvl": lv, "lvl0": lv, "xp": 0.0, "boss": false, "elite": (not not J.t((b.get("elite") if b is Dictionary else J.g(b, "elite")))), "hf": (b.get("hf") if b is Dictionary else J.g(b, "hf")), "af": (b.get("af") if b is Dictionary else J.g(b, "af")), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (b.get("cd") if b is Dictionary else J.g(b, "cd"))), "trait") if (J.t((b.get("cd") if b is Dictionary else J.g(b, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (b.get("cd") if b is Dictionary else J.g(b, "cd"))))) else L_GameSkillsMarket.rollTrait([]))], "recl": 1.0}
	if (J.t((b.get("cd") if b is Dictionary else J.g(b, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (b.get("cd") if b is Dictionary else J.g(b, "cd"))))):
		if m is Dictionary: m["cd"] = (b.get("cd") if b is Dictionary else J.g(b, "cd"))
		else: J.sk(m, "cd", (b.get("cd") if b is Dictionary else J.g(b, "cd")))
		pass
	if m is Dictionary: m["traits"] = J.mc_filter((m.get("traits") if m is Dictionary else J.g(m, "traits")), J.builtin("Boolean"))
	else: J.sk(m, "traits", J.mc_filter((m.get("traits") if m is Dictionary else J.g(m, "traits")), J.builtin("Boolean")))
	var _t3 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	L_GameStory.stAdd(m, "rr", (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null))
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	var w = L_GamePhasesTown.placeMinion(m, true)
	L_GamePlayer.tally("reclaimed")
	return {"m": m, "w": w}

static func minionBody(m = null):
	L_GameRuns.returnGear(m)
	var _f1 = func(x = null):
		return (not J.eq(x, m))
	if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	else: J.sk(L_GameData.S, "reserve", J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1))
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2))
	var _f3 = func(x_2 = null):
		return (not J.eq(x_2, m))
	if L_GameData.S is Dictionary: L_GameData.S["waiting"] = J.mc_filter(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f3)
	else: J.sk(L_GameData.S, "waiting", J.mc_filter(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f3))
	L_GameFaithStory.bondsClean()
	var k = gateMob(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))))
	var b = {"base": (k[0] if k is Array and k.size() > 0 else J.gi(k, 0.0)), "name": (m.get("name") if m is Dictionary else J.g(m, "name")), "role": (k[1] if k is Array and k.size() > 1 else J.gi(k, 1.0)), "rankI": (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), "hf": (k[2] if k is Array and k.size() > 2 else J.gi(k, 2.0)), "af": (k[3] if k is Array and k.size() > 3 else J.gi(k, 3.0)), "elite": (not not J.t((m.get("elite") if m is Dictionary else J.g(m, "elite")))), "di": L_GameData.clamp_((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), 0.0, (J.n(L_GameData.GATE_N) - 1.0)), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "mine": (m.get("nick") if m is Dictionary else J.g(m, "nick"))}
	if (J.t((m.get("cd") if m is Dictionary else J.g(m, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (m.get("cd") if m is Dictionary else J.g(m, "cd"))))):
		if b is Dictionary: b["cd"] = (m.get("cd") if m is Dictionary else J.g(m, "cd"))
		else: J.sk(b, "cd", (m.get("cd") if m is Dictionary else J.g(m, "cd")))
		pass
	var g = L_GameRivalTrials.rv()
	J.mc_push((g.get("stash") if g is Dictionary else J.g(g, "stash")), b)
	if g is Dictionary: g["stash"] = J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(L_GameRivalTrials.RIVAL_STASH)))
	else: J.sk(g, "stash", J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(L_GameRivalTrials.RIVAL_STASH))))
	return b

static func wagerSettle(won = null, r = null):
	var a = arc()
	if not J.t(wagerLive()):
		if a is Dictionary: a["wg"] = null
		else: J.sk(a, "wg", null)
		return null
		pass
	var m = wagerMine()
	var b = wagerTheirs()
	var g = L_GameRivalTrials.rv()
	if a is Dictionary: a["wg"] = null
	else: J.sk(a, "wg", null)
	if (won is Array or won is Dictionary or (won and won == won)):
		var _f1 = func(x = null):
			return (not J.eq(x, b))
		if g is Dictionary: g["stash"] = J.mc_filter((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f1)
		else: J.sk(g, "stash", J.mc_filter((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f1))
		var p = bodyMinion(b)
		var _o2 = a
		var _t3 = J.n((_o2.get("ww") if _o2 is Dictionary else J.g(_o2, "ww")))
		if _o2 is Dictionary: _o2["ww"] = _t3 + 1.0
		else: J.sk(_o2, "ww", _t3 + 1.0)
		L_GamePlayer.tally("wagerWins")
		J.fcall(L_GameRuns.log_, [(((((("The wager is yours: " + J.s(J.g((p.get("m") if p is Dictionary else J.g(p, "m")), "nick"))) + ", once ") + J.s(L_GameSkillsMarket.withArticle((b.get("base") if b is Dictionary else J.g(b, "base"))))) + ", comes back Reclaimed") + (" to your Reserve" if J.eq((p.get("w") if p is Dictionary else J.g(p, "w")), "reserve") else (" to your army" if J.eq((p.get("w") if p is Dictionary else J.g(p, "w")), "army") else " and waits at the gate"))) + "."), "ok"])
		pass
	else:
		minionBody(m)
		var _o4 = a
		var _t5 = J.n((_o4.get("wl") if _o4 is Dictionary else J.g(_o4, "wl")))
		if _o4 is Dictionary: _o4["wl"] = _t5 + 1.0
		else: J.sk(_o4, "wl", _t5 + 1.0)
		L_GamePlayer.tally("wagerLosses")
		var t = (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " goes into ") + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + "'s book. They will raise it against you.")
		if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
			J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": t, "c": "bad"})
			pass
		else:
			L_GamePlayer.notify(t, "bad")
			pass
		pass

static func rivalSiegeNow():
	var _t1 = (J.fcall(rivalArcOn, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.fcall(L_GameRivalTrials.rivalOpen, []) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not not J.t(J.g(L_GameRivalTrials.rv(), "name"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.eq(J.g(arc(), "ch"), 3.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return (J.eq(J.g(arc(), "rs"), 1.0) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func rivalSiegeWave(list = null, r = null):
	J.set_len(list, 0.0)
	var riv = L_GameRivalTrials.makeRival((r.get("di") if r is Dictionary else J.g(r, "di")), J.add(L_GamePhasesTown.siegeLvl(), L_GamePhasesTown.SIEGE_BOSS_LV))
	if riv is Dictionary: riv["rsiege"] = 1.0
	else: J.sk(riv, "rsiege", 1.0)
	var _t1 = J.m_round((J.n((riv.get("maxHp") if riv is Dictionary else J.g(riv, "maxHp"))) * J.n(ARC_SIEGE_K)))
	if riv is Dictionary: riv["hp"] = _t1
	else: J.sk(riv, "hp", _t1)
	if riv is Dictionary: riv["maxHp"] = _t1
	else: J.sk(riv, "maxHp", _t1)
	if riv is Dictionary: riv["atk"] = J.m_round((J.n((riv.get("atk") if riv is Dictionary else J.g(riv, "atk"))) * J.n(ARC_SIEGE_K)))
	else: J.sk(riv, "atk", J.m_round((J.n((riv.get("atk") if riv is Dictionary else J.g(riv, "atk"))) * J.n(ARC_SIEGE_K))))
	J.mc_push(list, riv)
	L_GameRivalTrials.rivalFollowersAdd(list, (r.get("di") if r is Dictionary else J.g(r, "di")), riv)
	var _f2 = func(e = null):
		if (not J.eq(e, riv)):
			if e is Dictionary: e["living"] = false
			else: J.sk(e, "living", false)
			pass
	J.mc_forEach(list, _f2)
	if r is Dictionary: r["rivalSiege"] = 1.0
	else: J.sk(r, "rivalSiege", 1.0)
	L_GamePlayer.tally("rivalSieges")

static func rivalSiegeDown(e = null, r = null):
	if r is Dictionary: r["rsDown"] = 1.0
	else: J.sk(r, "rsDown", 1.0)
	J.fcall(L_GameRuns.log_, [(J.s(J.g(L_GameRivalTrials.rv(), "name")) + " falls back from the walls, and their dead fight on without them."), "ok"])
	J.fcall(L_GameRuns.log_, [L_GameRivalTrials.rivalTaunt("beaten", J.add(J.g(L_GameRivalTrials.rv(), "wins"), L_GamePlayer.T_("rivalSieges"))), "boss"])

static func rivalSiegeWon(r = null):
	var a = arc()
	var g = L_GameRivalTrials.rv()
	if a is Dictionary: a["rs"] = 2.0
	else: J.sk(a, "rs", 2.0)
	L_GamePlayer.tally("rivalSiegeWins")
	if g is Dictionary: g["steal"] = J.add(J.m_max_v([((g.get("steal") if g is Dictionary else J.g(g, "steal")) if J.t((g.get("steal") if g is Dictionary else J.g(g, "steal"))) else 0.0), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))]), L_GameRivalTrials.theftGap())
	else: J.sk(g, "steal", J.add(J.m_max_v([((g.get("steal") if g is Dictionary else J.g(g, "steal")) if J.t((g.get("steal") if g is Dictionary else J.g(g, "steal"))) else 0.0), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))]), L_GameRivalTrials.theftGap()))
	var _f1 = func(b = null):
		return J.g(J.g(bodyMinion(b), "m"), "nick")
	var back = J.mc_map(J.mc_splice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(ARC_SIEGE_BACK)), ARC_SIEGE_BACK), _f1)
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + "'s siege is broken.") + (((((" " + J.mc_join(back, " and ")) + " come") + ("s" if J.eq((float(back.size()) if back is Array else J.length_(back)), 1.0) else "")) + " back to you Reclaimed.") if J.t((float(back.size()) if back is Array else J.length_(back))) else "")) + " Their next theft will wait."), "c": "ok"})
	L_GameFaithStory.unlockStory("rarc3w", r)
	arcTick(r)

static func rivalSiegeLost(r = null):
	var a = arc()
	var g = L_GameRivalTrials.rv()
	if a is Dictionary: a["rs"] = 3.0
	else: J.sk(a, "rs", 3.0)
	L_GamePlayer.tally("rivalSiegeLosses")
	var _f1 = func(x = null):
		var _t2 = ((not J.t((x.get("boss") if x is Dictionary else J.g(x, "boss")))) if J.t((not J.t((x.get("lk") if x is Dictionary else J.g(x, "lk"))))) else (not J.t((x.get("lk") if x is Dictionary else J.g(x, "lk")))))
		var _t3 = ((not J.t((x.get("cons") if x is Dictionary else J.g(x, "cons")))) if J.t(((not J.t((x.get("tw") if x is Dictionary else J.g(x, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((x.get("tw") if x is Dictionary else J.g(x, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		return (gateMob(((x.get("kind") if x is Dictionary else J.g(x, "kind")) if J.t((x.get("kind") if x is Dictionary else J.g(x, "kind"))) else (x.get("name") if x is Dictionary else J.g(x, "name")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(x_1 = null, y = null):
		return (J.n((x_1.get("lvl") if x_1 is Dictionary else J.g(x_1, "lvl"))) - J.n((y.get("lvl") if y is Dictionary else J.g(y, "lvl"))))
	var m = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1), _f4), 0.0)
	if (m is Array or m is Dictionary or (m and m == m)):
		minionBody(m)
		L_GamePlayer.notify((((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " carries ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " away from your Reserve in the smoke."), "bad")
		pass
	arcTick(r)

static func arcFix(o = null, g = null):
	var d = L_GameRivalTrials.arcDef()
	var _f1 = func(v = null, def = null):
		return (J.m_floor(v) if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else def)
	var n = _f1
	if ((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or J.call_static("Array", "isArray", [o])):
		if J.ge((g.get("enc") if g is Dictionary else J.g(g, "enc")), ARC_FIGHTS):
			if d is Dictionary: d["ch"] = 2.0
			else: J.sk(d, "ch", 2.0)
			if d is Dictionary: d["f"] = (g.get("enc") if g is Dictionary else J.g(g, "enc"))
			else: J.sk(d, "f", (g.get("enc") if g is Dictionary else J.g(g, "enc")))
			if d is Dictionary: d["op"] = {"2": J.m_max_v([1.0, ((g.get("met") if g is Dictionary else J.g(g, "met")) if J.t((g.get("met") if g is Dictionary else J.g(g, "met"))) else 1.0)])}
			else: J.sk(d, "op", {"2": J.m_max_v([1.0, ((g.get("met") if g is Dictionary else J.g(g, "met")) if J.t((g.get("met") if g is Dictionary else J.g(g, "met"))) else 1.0)])})
			pass
		return d
		pass
	if d is Dictionary: d["ch"] = L_GameData.clamp_(J.fcall(n, [(o.get("ch") if o is Dictionary else J.g(o, "ch")), 1.0]), 1.0, 5.0)
	else: J.sk(d, "ch", L_GameData.clamp_(J.fcall(n, [(o.get("ch") if o is Dictionary else J.g(o, "ch")), 1.0]), 1.0, 5.0))
	for k in J.iter(["ww", "wl", "rw", "f", "sw", "gu", "gr", "rd", "ed"]):
		J.si(d, k, J.m_max_v([0.0, J.fcall(n, [J.gi(o, k), 0.0])]))
		pass
	if d is Dictionary: d["pick"] = (1.0 if (J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 5.0) and J.t((o.get("pick") if o is Dictionary else J.g(o, "pick")))) else 0.0)
	else: J.sk(d, "pick", (1.0 if (J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 5.0) and J.t((o.get("pick") if o is Dictionary else J.g(o, "pick")))) else 0.0))
	if d is Dictionary: d["end"] = ((o.get("end") if o is Dictionary else J.g(o, "end")) if (J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 5.0) and (J.eq((o.get("end") if o is Dictionary else J.g(o, "end")), "ended") or J.eq((o.get("end") if o is Dictionary else J.g(o, "end")), "spared"))) else null)
	else: J.sk(d, "end", ((o.get("end") if o is Dictionary else J.g(o, "end")) if (J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 5.0) and (J.eq((o.get("end") if o is Dictionary else J.g(o, "end")), "ended") or J.eq((o.get("end") if o is Dictionary else J.g(o, "end")), "spared"))) else null))
	if J.t((d.get("end") if d is Dictionary else J.g(d, "end"))):
		if d is Dictionary: d["pick"] = 0.0
		else: J.sk(d, "pick", 0.0)
		pass
	if (not J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 4.0)):
		if d is Dictionary: d["gu"] = 0.0
		else: J.sk(d, "gu", 0.0)
		if d is Dictionary: d["gr"] = 0.0
		else: J.sk(d, "gr", 0.0)
		pass
	if (not J.eq((d.get("ch") if d is Dictionary else J.g(d, "ch")), 5.0)):
		if d is Dictionary: d["rd"] = 0.0
		else: J.sk(d, "rd", 0.0)
		pass
	if not J.t((d.get("end") if d is Dictionary else J.g(d, "end"))):
		if d is Dictionary: d["ed"] = 0.0
		else: J.sk(d, "ed", 0.0)
		pass
	if d is Dictionary: d["rs"] = L_GameData.clamp_(J.fcall(n, [(o.get("rs") if o is Dictionary else J.g(o, "rs")), 0.0]), 0.0, 3.0)
	else: J.sk(d, "rs", L_GameData.clamp_(J.fcall(n, [(o.get("rs") if o is Dictionary else J.g(o, "rs")), 0.0]), 0.0, 3.0))
	if J.lt((d.get("ch") if d is Dictionary else J.g(d, "ch")), 3.0):
		if d is Dictionary: d["rs"] = 0.0
		else: J.sk(d, "rs", 0.0)
		pass
	else:
		if not J.t((d.get("rs") if d is Dictionary else J.g(d, "rs"))):
			if d is Dictionary: d["rs"] = 1.0
			else: J.sk(d, "rs", 1.0)
			pass
	if (J.t((o.get("op") if o is Dictionary else J.g(o, "op"))) and J.eq(J.typeof_((o.get("op") if o is Dictionary else J.g(o, "op"))), "object")):
		var c = 2.0
		var _first2 = true
		while true:
			if not _first2:
				c = J.n(c) + 1.0
				pass
			_first2 = false
			if not (J.le(c, (d.get("ch") if d is Dictionary else J.g(d, "ch")))):
				break
			if J.gt(J.fcall(n, [J.gi((o.get("op") if o is Dictionary else J.g(o, "op")), c), 0.0]), 0.0):
				J.si((d.get("op") if d is Dictionary else J.g(d, "op")), c, J.fcall(n, [J.gi((o.get("op") if o is Dictionary else J.g(o, "op")), c), 0.0]))
				pass
			pass
		pass
	if ((((J.t((o.get("wg") if o is Dictionary else J.g(o, "wg"))) and J.eq(J.typeof_((o.get("wg") if o is Dictionary else J.g(o, "wg"))), "object")) and J.eq(J.typeof_(J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "uid")), "number")) and J.eq(J.typeof_(J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "sk")), "string")) and J.ge((d.get("ch") if d is Dictionary else J.g(d, "ch")), 2.0)):
		if d is Dictionary: d["wg"] = {"uid": J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "uid"), "sk": J.mc_slice(J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "sk"), 0.0, 80.0), "day": J.m_max_v([0.0, J.fcall(n, [J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "day"), 0.0])])}
		else: J.sk(d, "wg", {"uid": J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "uid"), "sk": J.mc_slice(J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "sk"), 0.0, 80.0), "day": J.m_max_v([0.0, J.fcall(n, [J.g((o.get("wg") if o is Dictionary else J.g(o, "wg")), "day"), 0.0])])})
		pass
	return d

static func arcTrackHTML():
	var a = arc()
	var need_ = {"2": (((((J.s(ARC_FIGHTS) + " challenges fought (") + J.s(J.m_min_v([(a.get("f") if a is Dictionary else J.g(a, "f")), ARC_FIGHTS]))) + "/") + J.s(ARC_FIGHTS)) + ")"), "3": (("chapter 2 open for " + J.s(ARC_SIEGE_DAYS)) + " days, and a siege held"), "4": "their siege fought", "5": "their gate cleared"}
	var _f1 = func(c = null):
		return (((((("<li class=\"" + ("done" if J.lt(c, (a.get("ch") if a is Dictionary else J.g(a, "ch"))) else ("on" if J.eq(c, (a.get("ch") if a is Dictionary else J.g(a, "ch"))) else ""))) + "\"><b>") + J.s(J.gi(ARC_CH, c))) + "</b>") + (" <span class=\"dim\">&middot; now</span>" if J.eq(c, (a.get("ch") if a is Dictionary else J.g(a, "ch"))) else (((" <span class=\"dim\">&middot; " + J.s(J.gi(need_, c))) + "</span>") if J.gt(c, (a.get("ch") if a is Dictionary else J.g(a, "ch"))) else ""))) + "</li>")
	return (((("<p class=\"group-h\">The rival's war</p><ol class=\"arc-track\">" + J.mc_join(J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0], _f1), "")) + "</ol>") + ((("<p class=\"u-sub\">" + ("Their siege is coming: the rival and their stolen dead hold the last wave." if J.eq((a.get("rs") if a is Dictionary else J.g(a, "rs")), 1.0) else ("You broke their siege. The rival is gathering what dead they have left." if J.eq((a.get("rs") if a is Dictionary else J.g(a, "rs")), 2.0) else "Their siege burned your walls. The rival is gathering their dead."))) + "</p>") if J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 3.0) else "")) + ((((("<p class=\"u-sub\">Wagers: " + J.s((a.get("ww") if a is Dictionary else J.g(a, "ww")))) + " won, ") + J.s((a.get("wl") if a is Dictionary else J.g(a, "wl")))) + " lost.</p>") if (J.t((a.get("ww") if a is Dictionary else J.g(a, "ww"))) or J.t((a.get("wl") if a is Dictionary else J.g(a, "wl")))) else ""))

static func wagerHTML():
	if not J.t(wagerOpen()):
		return ""
		pass
	var a = arc()
	var g = L_GameRivalTrials.rv()
	if J.t(wagerLive()):
		var m = wagerMine()
		var b = wagerTheirs()
		return ((((((((((("<div class=\"rival-line wager\"><b>Wager:</b> your " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " (") + J.s(J.gi(L_GameData.RANKS, (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))))) + ") against their ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + " (") + J.s(J.gi(L_GameData.RANKS, (b.get("rankI") if b is Dictionary else J.g(b, "rankI"))))) + (", elite" if J.t((b.get("elite") if b is Dictionary else J.g(b, "elite"))) else "")) + "). Win and it joins you Reclaimed; lose and ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " joins their book. <button class=\"btn small\" data-a=\"wager\" data-k=\"none\">Withdraw</button></div>")
		pass
	var ok = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), J.fv(canStake))
	var _f1 = func(m_1 = null):
		var b_1 = theirStake(m_1)
		return (((((((((("<button class=\"btn small\" data-a=\"wager\" data-k=\"" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " (") + J.s(J.gi(L_GameData.RANKS, (m_1.get("rankI") if m_1 is Dictionary else J.g(m_1, "rankI"))))) + ") for ") + J.s((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")))) + " (") + J.s(J.gi(L_GameData.RANKS, (b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI"))))) + ")</button>")
	return (((("<div class=\"rival-line wager\"><b>" + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + " offers a wager.</b> Stake a Reserve minion against a body from their stash, at its rank or higher.") + ((("<div class=\"chips\">" + J.mc_join(J.mc_map(ok, _f1), "")) + "</div>") if J.t((float(ok.size()) if ok is Array else J.length_(ok))) else " <span class=\"dim\">No Reserve minion they would take: they want a body from the gates, unlocked, of a rank they hold.</span>")) + "</div>")

static func rgOpen():
	var _t1 = (J.fcall(rivalArcOn, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = ((not not J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.eq(J.g(arc(), "ch"), 4.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.gt(J.g(arc(), "gu"), 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return (J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g(arc(), "gu")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func rgReady():
	var _t1 = rgOpen()
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func startRivalGate():
	if (not J.t(rgReady()) or not J.t(L_GameMap.mapCan(L_GameMap.gateNode(L_GamePhasesTown.topGate())))):
		return false
		pass
	var di = L_GamePhasesTown.topGate()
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
	L_GamePlayer.tally("rgRuns")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": di, "rg": 1.0, "room": 0.0, "rooms": 4.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": di, "rg": 1.0, "room": 0.0, "rooms": 4.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	J.fcall(L_GameRuns.log_, ["You open the Rival's Ledger. Every page is a body they took from you."])
	L_GameRuns.spawnRoom()
	return true

static func stashFoe(b = null, lvl = null, sg_ = null, elite = null):
	var s = L_GamePlayer.mobStats(sg_, lvl, (b.get("hf") if b is Dictionary else J.g(b, "hf")), (b.get("af") if b is Dictionary else J.g(b, "af")), false, (elite if (elite is Array or elite is Dictionary or (elite and elite == elite)) else (b.get("elite") if b is Dictionary else J.g(b, "elite"))))
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = {"id": ("e" + J.s((_t4 + 1.0))), "name": (b.get("name") if b is Dictionary else J.g(b, "name")), "base": (b.get("base") if b is Dictionary else J.g(b, "base")), "role": (b.get("role") if b is Dictionary else J.g(b, "role")), "rankI": (b.get("rankI") if b is Dictionary else J.g(b, "rankI")), "lvl": lvl, "hf": (b.get("hf") if b is Dictionary else J.g(b, "hf")), "af": (b.get("af") if b is Dictionary else J.g(b, "af")), "boss": false, "elite": (not not ((elite is Array or elite is Dictionary or (elite and elite == elite)) or J.t((b.get("elite") if b is Dictionary else J.g(b, "elite"))))), "follower": true, "stash": 1.0, "sk": stashKey(b), "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}
	if J.t((b.get("aff") if b is Dictionary else J.g(b, "aff"))):
		if e is Dictionary: e["aff"] = J.mc_slice((b.get("aff") if b is Dictionary else J.g(b, "aff")))
		else: J.sk(e, "aff", J.mc_slice((b.get("aff") if b is Dictionary else J.g(b, "aff"))))
		pass
	if J.t((b.get("cd") if b is Dictionary else J.g(b, "cd"))):
		if e is Dictionary: e["scd"] = (b.get("cd") if b is Dictionary else J.g(b, "cd"))
		else: J.sk(e, "scd", (b.get("cd") if b is Dictionary else J.g(b, "cd")))
		pass
	return e

static func rgRoom(list = null, di = null, room = null, lvl_in = null):
	var lvl = [lvl_in]
	lvl[0] = J.m_max_v([lvl[0], J.add(J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.m_floor(J.div(J.n(room), 2.0))), (1.0 if (room is float and room == 3.0) else 0.0))])
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var g = L_GameRivalTrials.rv()
	var sg_ = J.m_max_v([di, L_GamePhasesTown.topGate()])
	var _t1 = ((r.get("rgUsed") if r is Dictionary else J.g(r, "rgUsed")) if J.t((r.get("rgUsed") if r is Dictionary else J.g(r, "rgUsed"))) else [])
	if r is Dictionary: r["rgUsed"] = _t1
	else: J.sk(r, "rgUsed", _t1)
	var used = _t1
	var _f2 = func():
		var _f3 = func(b = null):
			return (not J.mc_includes(used, stashKey(b)))
		return J.mc_filter((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f3)
	var free = _f2
	var _f4 = func():
		var _f5 = func(a = null, b_1 = null):
			return ((J.n((b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI"))) - J.n((a.get("rankI") if a is Dictionary else J.g(a, "rankI")))) if J.t((J.n((b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI"))) - J.n((a.get("rankI") if a is Dictionary else J.g(a, "rankI"))))) else (J.n((b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite"))) - J.n((a.get("elite") if a is Dictionary else J.g(a, "elite")))))
		return J.gi(J.mc_sort(J.fcall(free, []), _f5), 0.0)
	var top = _f4
	var _f6 = func(b_2 = null):
		J.mc_push(used, stashKey(b_2))
		return b_2
	var take = _f6
	var _f7 = func(n = null):
		while J.lt((float(list.size()) if list is Array else J.length_(list)), n):
			L_GameRuns.spawnOne(list, di, lvl[0])
			pass
	var fill = _f7
	if (room is float and room == 0.0):
		var t = J.fcall(top, [])
		var _f8 = func(b_3 = null):
			return ((not J.eq(b_3, t)) if J.t((not J.t((b_3.get("mine") if b_3 is Dictionary else J.g(b_3, "mine"))))) else (not J.t((b_3.get("mine") if b_3 is Dictionary else J.g(b_3, "mine")))))
		var _f9 = func(b_4 = null):
			return J.mc_push(list, stashFoe(J.fcall(take, [b_4]), lvl[0], sg_))
		J.mc_forEach(J.mc_slice(J.mc_filter(J.fcall(free, []), _f8), (-3.0)), _f9)
		J.fcall(fill, [3.0])
		pass
	else:
		if (room is float and room == 1.0):
			var t_1 = J.fcall(top, [])
			var _f10 = func(b_5 = null):
				return ((not J.eq(b_5, t_1)) if J.t((b_5.get("mine") if b_5 is Dictionary else J.g(b_5, "mine"))) else (b_5.get("mine") if b_5 is Dictionary else J.g(b_5, "mine")))
			var mine = J.mc_filter(J.fcall(free, []), _f10)
			var _f11 = func(b_6 = null):
				return ((not J.eq(b_6, t_1)) if J.t((not J.t((b_6.get("mine") if b_6 is Dictionary else J.g(b_6, "mine"))))) else (not J.t((b_6.get("mine") if b_6 is Dictionary else J.g(b_6, "mine")))))
			var rest = J.mc_filter(J.fcall(free, []), _f11)
			var _f12 = func(b_7 = null):
				return J.mc_push(list, stashFoe(J.fcall(take, [b_7]), lvl[0], sg_))
			J.mc_forEach(J.mc_slice(J.mc_concat(mine, rest), 0.0, 3.0), _f12)
			J.fcall(fill, [3.0])
			pass
		else:
			if (room is float and room == 2.0):
				var best = J.fcall(top, [])
				if (best is Array or best is Dictionary or (best and best == best)):
					J.mc_push(list, stashFoe(J.fcall(take, [best]), J.add(lvl[0], 1.0), sg_, true))
					pass
				else:
					L_GameRuns.spawnOne(list, di, J.add(lvl[0], 1.0))
					pass
				if not (best is Array or best is Dictionary or (best and best == best)):
					J.sk((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "elite", true)
					pass
				J.fcall(fill, [3.0])
				pass
			else:
				var _f13 = func(x = null):
					return ((not J.t((x.get("wall") if x is Dictionary else J.g(x, "wall")))) if J.t((not J.t((x.get("thrall") if x is Dictionary else J.g(x, "thrall"))))) else (not J.t((x.get("thrall") if x is Dictionary else J.g(x, "thrall")))))
				var _f14 = func(a_1 = null, b_8 = null):
					return ((J.n((b_8.get("atk") if b_8 is Dictionary else J.g(b_8, "atk"))) * J.n((b_8.get("maxHp") if b_8 is Dictionary else J.g(b_8, "maxHp")))) - (J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")))))
				var m = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f13), _f14), 0.0)
				var s = L_GamePlayer.mobStats(sg_, J.add(lvl[0], 2.0), ((m.get("hf") if m is Dictionary else J.g(m, "hf")) if (m is Array or m is Dictionary or (m and m == m)) else 1.0), ((m.get("af") if m is Dictionary else J.g(m, "af")) if (m is Array or m is Dictionary or (m and m == m)) else 1.0), true, false)
				var _o17 = L_GameData.S
				var _t18 = J.n((_o17.get("uid") if _o17 is Dictionary else J.g(_o17, "uid")))
				if _o17 is Dictionary: _o17["uid"] = _t18 + 1.0
				else: J.sk(_o17, "uid", _t18 + 1.0)
				var e = {"id": ("e" + J.s((_t18 + 1.0))), "name": (("Reflection of " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) if (m is Array or m is Dictionary or (m and m == m)) else (J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + "'s Lieutenant")), "base": (((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))) if (m is Array or m is Dictionary or (m and m == m)) else L_GameRivalTrials.RIVAL_KIND), "role": ((m.get("role") if m is Dictionary else J.g(m, "role")) if (m is Array or m is Dictionary or (m and m == m)) else "reaper"), "rankI": sg_, "lvl": J.add(lvl[0], 2.0), "hf": ((m.get("hf") if m is Dictionary else J.g(m, "hf")) if (m is Array or m is Dictionary or (m and m == m)) else 1.0), "af": ((m.get("af") if m is Dictionary else J.g(m, "af")) if (m is Array or m is Dictionary or (m and m == m)) else 1.0), "boss": true, "elite": false, "rgLt": 1.0, "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}
				L_GameGateRules.giveAbility(e, "sunder")
				J.mc_push(list, e)
				var _f19 = func(b_9 = null):
					return J.mc_push(list, stashFoe(J.fcall(take, [b_9]), lvl[0], sg_))
				J.mc_forEach(J.mc_slice(J.fcall(free, []), (-2.0)), _f19)
				J.fcall(fill, [3.0])
				pass
	for e_1 in J.iter(list):
		var _t20 = J.m_round((J.n((e_1.get("maxHp") if e_1 is Dictionary else J.g(e_1, "maxHp"))) * J.n(ARC_GATE_K)))
		if e_1 is Dictionary: e_1["hp"] = _t20
		else: J.sk(e_1, "hp", _t20)
		if e_1 is Dictionary: e_1["maxHp"] = _t20
		else: J.sk(e_1, "maxHp", _t20)
		if e_1 is Dictionary: e_1["atk"] = J.m_max_v([1.0, J.m_round((J.n((e_1.get("atk") if e_1 is Dictionary else J.g(e_1, "atk"))) * J.n(ARC_GATE_K)))])
		else: J.sk(e_1, "atk", J.m_max_v([1.0, J.m_round((J.n((e_1.get("atk") if e_1 is Dictionary else J.g(e_1, "atk"))) * J.n(ARC_GATE_K)))]))
		pass

static func rgCleared(r = null):
	var a = arc()
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	if a is Dictionary: a["gu"] = 0.0
	else: J.sk(a, "gu", 0.0)
	if a is Dictionary: a["gr"] = 0.0
	else: J.sk(a, "gr", 0.0)
	L_GamePlayer.tally("rgClears")
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("The Rival's Ledger is closed for good. Its last page names " + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + "."), "c": "ok"})
	arcOpen(5.0, r)
	return J.m_round(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "clear"))

static func rgRaise(c = null):
	return (ARC_RECL_RAISE if (((J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rg"))) and (c is Array or c is Dictionary or (c and c == c))) and J.t((c.get("recl") if c is Dictionary else J.g(c, "recl")))) else 0.0)

static func reckReady():
	var _t1 = (J.fcall(rivalArcOn, []) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = ((not not J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.eq(J.g(arc(), "ch"), 5.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not J.t(J.g(arc(), "end"))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t(J.g(arc(), "pick"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g(arc(), "rd")) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _t7 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	return (J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)

static func startReckoning():
	if (not J.t(reckReady()) or not J.t(L_GameMap.mapCan(L_GameMap.gateNode(L_GamePhasesTown.topGate())))):
		return false
		pass
	var di = L_GamePhasesTown.topGate()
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
	L_GamePlayer.tally("reckTries")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": di, "rk": 1.0, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": di, "rk": 1.0, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	L_GameFaithStory.unlockStory("rarc5d")
	J.fcall(L_GameRuns.log_, [(("Torn pages cover the floor, one for every body " + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + " ever took from you.")])
	L_GameRuns.spawnRoom()
	return true

static func reckRoom(list = null, di = null, lvl = null):
	var riv = L_GameRivalTrials.makeRival(di, lvl)
	if riv is Dictionary: riv["reck"] = 1.0
	else: J.sk(riv, "reck", 1.0)
	var _t1 = J.m_round((J.n((riv.get("maxHp") if riv is Dictionary else J.g(riv, "maxHp"))) * J.n(ARC_DUEL_K)))
	if riv is Dictionary: riv["hp"] = _t1
	else: J.sk(riv, "hp", _t1)
	if riv is Dictionary: riv["maxHp"] = _t1
	else: J.sk(riv, "maxHp", _t1)
	if riv is Dictionary: riv["atk"] = J.m_round((J.n((riv.get("atk") if riv is Dictionary else J.g(riv, "atk"))) * J.n(ARC_DUEL_K)))
	else: J.sk(riv, "atk", J.m_round((J.n((riv.get("atk") if riv is Dictionary else J.g(riv, "atk"))) * J.n(ARC_DUEL_K))))
	L_GameBossKits.giveKit(riv, J.mc_concat([L_GameRivalTrials.RIVAL_ABIL], J.call_static("Object", "values", [L_GameBossKits.RIVAL_MOVE])))
	J.mc_push(list, riv)
	L_GameRivalTrials.rivalFollowersAdd(list, di, riv)

static func reckLastPage(e = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(x = null):
		return ((x.get("follower") if x is Dictionary else J.g(x, "follower")) if J.t((J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if J.t((not J.eq(x, e))) else (not J.eq(x, e)))) else (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if J.t((not J.eq(x, e))) else (not J.eq(x, e))))
	var burn = J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)
	if not J.t((float(burn.size()) if burn is Array else J.length_(burn))):
		return null
		pass
	var g = L_GameRivalTrials.rv()
	var _f2 = func(x_1 = null):
		if J.t((x_1.get("sk") if x_1 is Dictionary else J.g(x_1, "sk"))):
			var _f3 = func(b = null):
				return (not J.eq(stashKey(b), (x_1.get("sk") if x_1 is Dictionary else J.g(x_1, "sk"))))
			if g is Dictionary: g["stash"] = J.mc_filter((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f3)
			else: J.sk(g, "stash", J.mc_filter((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f3))
			pass
	J.mc_forEach(burn, _f2)
	var _f4 = func(x_2 = null):
		return (not J.mc_includes(burn, x_2))
	if r is Dictionary: r["enemies"] = J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f4)
	else: J.sk(r, "enemies", J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f4))
	var h = J.m_round(((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(ARC_LAST_HEAL)) * (float(burn.size()) if burn is Array else J.length_(burn))))
	if e is Dictionary: e["hp"] = J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)])
	else: J.sk(e, "hp", J.m_min_v([(e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")), J.add((e.get("hp") if e is Dictionary else J.g(e, "hp")), h)]))
	J.fcall(L_GameRuns.log_, [(((((("The Last Page: " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + " burns ") + J.s((float(burn.size()) if burn is Array else J.length_(burn)))) + " of their own dead and heals ") + J.s(h)) + "."), "bad"])

static func reckDown(e = null, r = null):
	var _o1 = arc()
	var _t2 = 1.0
	if _o1 is Dictionary: _o1["pick"] = _t2
	else: J.sk(_o1, "pick", _t2)
	L_GamePlayer.tally("reckWins")
	if r is Dictionary: r["reckWon"] = 1.0
	else: J.sk(r, "reckWon", 1.0)
	L_GamePlayer.moment((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " kneels"), "gold")
	J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " kneels in the torn pages. Their fate is yours to write."), "story"])

static func reckCleared(r = null):
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (J.s(J.g(L_GameRivalTrials.rv(), "name")) + " kneels. Choose their fate on the Gates page: end them, or spare them."), "c": "ok"})
	return J.m_round(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "clear"))

static func reckLost(r = null):
	var a = arc()
	var g = L_GameRivalTrials.rv()
	if a is Dictionary: a["rd"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_DUEL_WAIT)
	else: J.sk(a, "rd", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), ARC_DUEL_WAIT))
	L_GamePlayer.tally("reckLosses")
	var _f1 = func(x = null):
		var _t2 = ((not J.t((x.get("boss") if x is Dictionary else J.g(x, "boss")))) if J.t((not J.t((x.get("lk") if x is Dictionary else J.g(x, "lk"))))) else (not J.t((x.get("lk") if x is Dictionary else J.g(x, "lk")))))
		var _t3 = ((not J.t((x.get("cons") if x is Dictionary else J.g(x, "cons")))) if J.t(((not J.t((x.get("tw") if x is Dictionary else J.g(x, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((x.get("tw") if x is Dictionary else J.g(x, "tw")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		return (gateMob(((x.get("kind") if x is Dictionary else J.g(x, "kind")) if J.t((x.get("kind") if x is Dictionary else J.g(x, "kind"))) else (x.get("name") if x is Dictionary else J.g(x, "name")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(x_1 = null, y = null):
		return (J.n((x_1.get("lvl") if x_1 is Dictionary else J.g(x_1, "lvl"))) - J.n((y.get("lvl") if y is Dictionary else J.g(y, "lvl"))))
	var m = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1), _f4), 0.0)
	L_GamePlayer.notify((((((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " stands over you in the torn pages.") + (((" They take " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " from your Reserve.") if (m is Array or m is Dictionary or (m and m == m)) else "")) + " They will wait for you again in ") + J.s(ARC_DUEL_WAIT)) + " days."), "bad")
	if (m is Array or m is Dictionary or (m and m == m)):
		minionBody(m)
		pass

static func reckStanding(r = null):
	var _f1 = func(e = null):
		return (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if J.t((e.get("reck") if e is Dictionary else J.g(e, "reck"))) else (e.get("reck") if e is Dictionary else J.g(e, "reck")))
	return (not not (((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)))

static func arcEnd(k = null):
	var a = arc()
	var g = L_GameRivalTrials.rv()
	if (((not J.t((a.get("pick") if a is Dictionary else J.g(a, "pick"))) or J.t((a.get("end") if a is Dictionary else J.g(a, "end")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or ((not (k is String and k == "end")) and (not (k is String and k == "spare")))):
		return false
		pass
	if a is Dictionary: a["pick"] = 0.0
	else: J.sk(a, "pick", 0.0)
	if a is Dictionary: a["ed"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(a, "ed", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if J.lt((g.get("thefts") if g is Dictionary else J.g(g, "thefts")), ARC_CLEAN):
		L_GamePlayer.tally("arcClean")
		pass
	if (k is String and k == "end"):
		if a is Dictionary: a["end"] = "ended"
		else: J.sk(a, "end", "ended")
		L_GamePlayer.tally("rivalEnded")
		var _f1 = func(id = null):
			return L_GameRuns.addItem(id, null)
		var _f2 = func(id_1 = null):
			return J.g(J.gi(L_GameData.ITEM, id_1), "name")
		var got = J.mc_map(J.mc_filter(RIVAL_UQ, _f1), _f2)
		var _f3 = func(b = null):
			return J.g(J.g(bodyMinion(b), "m"), "nick")
		var back = J.mc_map((g.get("stash") if g is Dictionary else J.g(g, "stash")), _f3)
		if g is Dictionary: g["stash"] = []
		else: J.sk(g, "stash", [])
		L_GamePlayer.notify(((((("You end " + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + ". Their ledger is yours: ") + J.mc_join(got, ", ")) + ".") + (((" " + J.s((float(back.size()) if back is Array else J.length_(back)))) + " stolen bodies come home Reclaimed.") if J.t((float(back.size()) if back is Array else J.length_(back))) else "")), "ok")
		L_GameFaithStory.unlockStory("rend")
		if g is Dictionary: g["succ"] = L_GameAfter.succNew((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		else: J.sk(g, "succ", L_GameAfter.succNew((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
		pass
	else:
		if a is Dictionary: a["end"] = "spared"
		else: J.sk(a, "end", "spared")
		L_GamePlayer.tally("rivalSpared")
		if L_GameData.S is Dictionary: L_GameData.S["ally"] = allyFix({"name": (g.get("name") if g is Dictionary else J.g(g, "name")), "ngp": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), "week": 0.0, "aid": (-1.0), "stash": J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")))})
		else: J.sk(L_GameData.S, "ally", allyFix({"name": (g.get("name") if g is Dictionary else J.g(g, "name")), "ngp": ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), "week": 0.0, "aid": (-1.0), "stash": J.mc_slice((g.get("stash") if g is Dictionary else J.g(g, "stash")))}))
		if g is Dictionary: g["stash"] = []
		else: J.sk(g, "stash", [])
		L_GamePlayer.notify(((("You spare " + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + ". They close their ledger and kneel. ") + ("From today they stand with you: a weekly body trade on the Gates page, and the first wave of a siege once a cycle." if J.t(L_GameAfter.allyNow()) else "In the next cycle they will stand with you.")), "ok")
		L_GameFaithStory.unlockStory("rspare")
		if J.t(L_GameAfter.allyNow()):
			L_GameFaithStory.unlockStory("rally")
			pass
		pass
	L_GamePlayer.checkTitles()
	return true

static func allyOn():
	var _t2 = ((not not J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t3 = _t2
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _t4 = J.gt(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "ngp"))
		_t3 = (_t4 if _t4 else L_GameAfter.allyNow())
	return _t3

static func allyOffer():
	if ((not J.t(allyOn()) or J.eq(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "week"), L_GameRivalTrials.trialWeek())) or not J.t(J.length_(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash")))):
		return null
		pass
	return J.gi(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"), J.mod(L_GameRivalTrials.dayHash(L_GameRivalTrials.trialWeek(), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 61.0), J.length_(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"))))

static func allyCan(m = null):
	var b = allyOffer()
	var _t1 = (J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m) if J.t(((not not (m is Array or m is Dictionary or (m and m == m))) if J.t((not not (b is Array or b is Dictionary or (b and b == b)))) else (not not (b is Array or b is Dictionary or (b and b == b))))) else ((not not (m is Array or m is Dictionary or (m and m == m))) if J.t((not not (b is Array or b is Dictionary or (b and b == b)))) else (not not (b is Array or b is Dictionary or (b and b == b)))))
	var _t2 = ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t((m.get("boss") if m is Dictionary else J.g(m, "boss")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not J.t((m.get("tw") if m is Dictionary else J.g(m, "tw")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = ((not not J.t(gateMob(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name")))))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	return (J.eq((m.get("rankI") if m is Dictionary else J.g(m, "rankI")), (b.get("rankI") if b is Dictionary else J.g(b, "rankI"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)

static func allyTrade(uid = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	var b = allyOffer()
	if not J.t(allyCan(m)):
		return false
		pass
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, b))
	J.sk((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash", J.mc_filter(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"), _f2))
	var mb = minionBody(m)
	var _o3 = L_GameRivalTrials.rv()
	var _f4 = func(x_2 = null):
		return (not J.eq(x_2, mb))
	var _t5 = J.mc_filter(J.g(L_GameRivalTrials.rv(), "stash"), _f4)
	if _o3 is Dictionary: _o3["stash"] = _t5
	else: J.sk(_o3, "stash", _t5)
	J.del(mb, "mine")
	J.mc_push(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"), mb)
	if L_GameData.S is Dictionary: L_GameData.S["ally"] = allyFix((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))
	else: J.sk(L_GameData.S, "ally", allyFix((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))))
	var p = bodyMinion(b)
	J.sk((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "week", L_GameRivalTrials.trialWeek())
	L_GamePlayer.tally("allyTrades")
	L_GamePlayer.notify((((((((J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + " takes ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " and gives you ") + J.s(J.g((p.get("m") if p is Dictionary else J.g(p, "m")), "nick"))) + ", once ") + J.s(L_GameSkillsMarket.withArticle((b.get("base") if b is Dictionary else J.g(b, "base"))))) + "."), "ok")
	return true

static func allyAid(r = null):
	if (not J.t(allyOn()) or J.eq(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "aid"), ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0))):
		return false
		pass
	J.sk((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "aid", ((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0))
	if r is Dictionary: r["room"] = 1.0
	else: J.sk(r, "room", 1.0)
	L_GamePlayer.tally("allyAid")
	J.fcall(L_GameRuns.log_, [(J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + " holds the first wave alone. Their dead meet the living at the outer wall."), "ok"])
	return true

static func allyFix(o = null):
	if (((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or (not J.eq(J.typeof_((o.get("name") if o is Dictionary else J.g(o, "name"))), "string"))) or not J.mc_includes(L_GameRivalTrials.RIVAL_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name")))):
		return null
		pass
	var _f1 = func(v = null, d = null):
		return (J.m_floor(v) if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var n = _f1
	var _f2 = func(b = null):
		return (gateMob((b.get("base") if b is Dictionary else J.g(b, "base"))) if J.t((J.eq(J.typeof_(b), "object") if (b is Array or b is Dictionary or (b and b == b)) else b)) else (J.eq(J.typeof_(b), "object") if (b is Array or b is Dictionary or (b and b == b)) else b))
	var _f3 = func(b_1 = null):
		var k = gateMob((b_1.get("base") if b_1 is Dictionary else J.g(b_1, "base")))
		return {"base": (k[0] if k is Array and k.size() > 0 else J.gi(k, 0.0)), "name": (J.mc_slice((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")), 0.0, 60.0) if (J.eq(J.typeof_((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name"))), "string") and J.t((b_1.get("name") if b_1 is Dictionary else J.g(b_1, "name")))) else (k[0] if k is Array and k.size() > 0 else J.gi(k, 0.0))), "role": (k[1] if k is Array and k.size() > 1 else J.gi(k, 1.0)), "rankI": (J.fcall(n, [(b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI")), 0.0]) if J.t(J.gi(L_GameData.RK, J.fcall(n, [(b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI")), (-1.0)]))) else 0.0), "hf": (k[2] if k is Array and k.size() > 2 else J.gi(k, 2.0)), "af": (k[3] if k is Array and k.size() > 3 else J.gi(k, 3.0)), "elite": (not not J.t((b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite")))), "di": (J.fcall(n, [(b_1.get("di") if b_1 is Dictionary else J.g(b_1, "di")), 0.0]) if J.t(J.gi(L_GameData.RK, J.fcall(n, [(b_1.get("di") if b_1 is Dictionary else J.g(b_1, "di")), (-1.0)]))) else 0.0), "day": J.m_max_v([0.0, J.fcall(n, [(b_1.get("day") if b_1 is Dictionary else J.g(b_1, "day")), 0.0])])}
	var st = J.mc_slice(J.mc_map(J.mc_filter(((o.get("stash") if o is Dictionary else J.g(o, "stash")) if J.call_static("Array", "isArray", [(o.get("stash") if o is Dictionary else J.g(o, "stash"))]) else []), _f2), _f3), (-J.n(L_GameRivalTrials.RIVAL_STASH)))
	return {"name": (o.get("name") if o is Dictionary else J.g(o, "name")), "ngp": J.m_max_v([0.0, J.fcall(n, [(o.get("ngp") if o is Dictionary else J.g(o, "ngp")), 0.0])]), "week": J.m_max_v([0.0, J.fcall(n, [(o.get("week") if o is Dictionary else J.g(o, "week")), 0.0])]), "aid": J.fcall(n, [(o.get("aid") if o is Dictionary else J.g(o, "aid")), (-1.0)]), "stash": st}

static func rivalBook():
	return J.ge(L_GameGateRules.usetCount(((float(L_GameGateRules.USET.size()) if L_GameGateRules.USET is Array else J.length_(L_GameGateRules.USET)) - 1.0)), 3.0)

static func quillK(r = null, n = null):
	var _t1 = null
	if (((n is Array or n is Dictionary or (n and n == n)) and J.t(L_GameData.hasFlag("quill"))) and (not J.eq((r.get("qr") if r is Dictionary else J.g(r, "qr")), (r.get("room") if r is Dictionary else J.g(r, "room"))))):
		if r is Dictionary: r["qr"] = (r.get("room") if r is Dictionary else J.g(r, "room"))
		else: J.sk(r, "qr", (r.get("room") if r is Dictionary else J.g(r, "room")))
		_t1 = 2.0
	else:
		_t1 = 1.0
	return _t1

static func secondHand(m = null, r = null):
	if (not J.t(L_GameData.hasFlag("secondhand")) or J.t((r.get("shU") if r is Dictionary else J.g(r, "shU")))):
		return false
		pass
	if r is Dictionary: r["shU"] = 1.0
	else: J.sk(r, "shU", 1.0)
	L_GamePlayer.tally("secondHand")
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("Second Hand: " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " is stolen back from the dark."), "c": "ok"})
	return true

static func twoBooks():
	return (J.m_min_v([TWO_BOOKS_MAX, L_GamePlayer.T_("reclaimed")]) if J.t(L_GameData.hasFlag("twobooks")) else 0.0)

static func arcGateHTML():
	if (((not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))) or not J.t(J.fcall(rivalArcOn, []))):
		return ""
		pass
	var a = arc()
	var g = L_GameRivalTrials.rv()
	var h = ""
	if J.t(rgOpen()):
		h = (J.s(h) + (((((((((((("<div class=\"rival-line arc\"><b>The Rival's Ledger</b> is open for " + J.s((J.n((a.get("gu") if a is Dictionary else J.g(a, "gu"))) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))) + " more day") + ("" if J.eq((J.n((a.get("gu") if a is Dictionary else J.g(a, "gu"))) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))), 1.0) else "s")) + ": four rooms of the dead ") + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + " took, ") + J.s(J.length_(((g.get("stash") if g is Dictionary else J.g(g, "stash")) if J.t((g.get("stash") if g is Dictionary else J.g(g, "stash"))) else [])))) + " of them yours once. Stolen bodies killed there rise ") + J.s(ARC_RECL_RAISE)) + "% easier. <button class=\"btn small primary\" data-a=\"rgate\"") + ("" if J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) else " disabled")) + ">Enter (1 watch)</button></div>"))
		pass
	else:
		if (J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 4.0) and J.t((a.get("gr") if a is Dictionary else J.g(a, "gr")))):
			h = (J.s(h) + (("<div class=\"rival-line arc\">The Rival's Ledger is closed. It opens again in " + J.s((J.n((a.get("gr") if a is Dictionary else J.g(a, "gr"))) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))) + " days.</div>"))
			pass
	if ((J.eq((a.get("ch") if a is Dictionary else J.g(a, "ch")), 5.0) and not J.t((a.get("end") if a is Dictionary else J.g(a, "end")))) and not J.t((a.get("pick") if a is Dictionary else J.g(a, "pick")))):
		h = (J.s(h) + (("<div class=\"rival-line arc\"><b>The Reckoning.</b> " + ((((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " waits with their whole book: every move their stolen roles give, and a last page at half HP. <button class=\"btn small primary\" data-a=\"reck\"") + ("" if J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) else " disabled")) + ">Face them (1 watch)</button>") if J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (a.get("rd") if a is Dictionary else J.g(a, "rd"))) else (((J.s((g.get("name") if g is Dictionary else J.g(g, "name"))) + " will wait for you again in ") + J.s((J.n((a.get("rd") if a is Dictionary else J.g(a, "rd"))) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))) + (" day." if J.eq((J.n((a.get("rd") if a is Dictionary else J.g(a, "rd"))) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))), 1.0) else " days.")))) + "</div>"))
		pass
	if J.t((a.get("pick") if a is Dictionary else J.g(a, "pick"))):
		h = (J.s(h) + (((("<div class=\"rival-line arc\"><b>" + J.s((g.get("name") if g is Dictionary else J.g(g, "name")))) + " kneels.</b> End them: their three uniques and every body they hold come to you. Spare them: they stand with you ") + ("from today" if J.t(L_GameAfter.allyNow()) else "in the next cycle")) + " (a weekly body trade, the first wave of a siege). <button class=\"btn small warn\" data-a=\"rend\" data-k=\"end\">End them</button><button class=\"btn small\" data-a=\"rend\" data-k=\"spare\">Spare them</button></div>"))
		pass
	var b = allyOffer()
	if (b is Array or b is Dictionary or (b and b == b)):
		var ok = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), J.fv(allyCan))
		var _f1 = func(m = null):
			return (((("<button class=\"btn small\" data-a=\"atrade\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "</button>")
		h = (J.s(h) + (((((((("<div class=\"rival-line arc\"><b>" + J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name"))) + " offers a trade:</b> their ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + " (") + J.s(J.gi(L_GameData.RANKS, (b.get("rankI") if b is Dictionary else J.g(b, "rankI"))))) + ") for one of your Reserve of the same rank.") + ((("<div class=\"chips\">" + J.mc_join(J.mc_map(ok, _f1), "")) + "</div>") if J.t((float(ok.size()) if ok is Array else J.length_(ok))) else " <span class=\"dim\">No Reserve minion of that rank.</span>")) + "</div>"))
		pass
	return h

