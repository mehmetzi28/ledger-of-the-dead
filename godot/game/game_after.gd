# Translated from src/game-after.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameAfter
extends RefCounted

static var SUCC_ON = null
static var SUCC_NAMES = null
static var SUCC_WAIT = null
static var SUCC_K = null
static var SUCC_BEAT = null
static var SUCC_GOLD = null
static var RC_CH = null
static var CACHE_BODIES = null
static var ALLY_PIT_XP = null
static var ER_GOLD = null
static var SUCC_LINES = null

static func _top():
	SUCC_ON = true
	SUCC_NAMES = ["Wren Coldbrook", "Oswin Pale", "Hesper Lyle", "Tobiah Grieve", "Maud Ferrow", "Ansel Vane"]
	SUCC_WAIT = 10.0
	SUCC_K = 0.6
	SUCC_BEAT = 3.0
	SUCC_GOLD = 5000.0
	RC_CH = 7.0
	CACHE_BODIES = 2.0
	ALLY_PIT_XP = 0.25
	ER_GOLD = 1.1
	SUCC_LINES = J.data("game_after", "SUCC_LINES")
	J.call_static("Object", "defineProperty", [(L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "text", {"get": J.fv(thiefText), "enumerable": true, "configurable": true}])
	J.call_static("Object", "defineProperty", [(L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "opts", {"get": J.fv(thiefOpts), "enumerable": true, "configurable": true}])
	if L_GameAsc.ASC_RULES is Dictionary: L_GameAsc.ASC_RULES["earlyrival"] = {"name": "Early Rival", "desc": "The rival comes after three distinct gate clears and starts at chapter 2.", "rew": "The rival drops 10% more gold."}
	else: J.sk(L_GameAsc.ASC_RULES, "earlyrival", {"name": "Early Rival", "desc": "The rival comes after three distinct gate clears and starts at chapter 2.", "rew": "The rival drops 10% more gold."})
	if not J.mc_includes(L_GameAsc.ASC_IDS, "earlyrival"):
		J.mc_push(L_GameAsc.ASC_IDS, "earlyrival")
		pass
	J.mc_push(L_GameFaithStory.STORY, J.data("game_after", "STORY+"), J.data("game_after", "STORY+#2"), J.data("game_after", "STORY+#3"))
	var _f1 = func(id = null):
		var _f2 = func(s = null):
			return J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), id)
		J.si(L_GameFaithStory.STORY_BY, id, J.mc_find(L_GameFaithStory.STORY, _f2))
	J.mc_forEach(["succ1", "succ2", "rally"], _f1)

static func succRec():
	return (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ"))) and J.eq(J.typeof_(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ")), "object")) else null)

static func succLive():
	var _t1 = ((not not J.t(succRec())) if (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) else SUCC_ON)
	var _t2 = ((not not J.t(J.g(succRec(), "met"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not J.t(J.g(succRec(), "gone"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func rivalDead():
	return (not not ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"))) and J.t(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "end"))))

static func succNew(ed = null):
	return J.call_static("Object", "assign", [L_GameRivalTrials.rivalDef(), {"name": J.gi(SUCC_NAMES, J.mod(L_GameRivalTrials.dayHash(J.bor(ed, 0.0), (((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S) if J.t(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else 0.0), 1484.0), (float(SUCC_NAMES.size()) if SUCC_NAMES is Array else J.length_(SUCC_NAMES)))), "arr": J.add(J.bor(ed, 0.0), SUCC_WAIT), "gone": 0.0}])

static func succTick():
	var s = succRec()
	if (((((not (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) or not (s is Array or s is Dictionary or (s and s == s))) or J.t((s.get("met") if s is Dictionary else J.g(s, "met")))) or J.t((s.get("gone") if s is Dictionary else J.g(s, "gone")))) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) or J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (s.get("arr") if s is Dictionary else J.g(s, "arr")))):
		return false
		pass
	if s is Dictionary: s["met"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(s, "met", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("succMet")
	L_GamePlayer.notify((((("Someone has picked up the torn pages. " + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + ", a lesser keeper, has bound what was left of the rival's book. They will steal from your gates and wait for you in one, until you beat them ") + J.s(SUCC_BEAT)) + " times."), "bad")
	L_GameFaithStory.unlockStory("succ1")
	return true

static func succTaunt(k = null):
	var s = succRec()
	var L_ = (J.gi(SUCC_LINES, (s.get("name") if s is Dictionary else J.g(s, "name"))) if (s is Array or s is Dictionary or (s and s == s)) else s)
	return ((((J.s((s.get("name") if s is Dictionary else J.g(s, "name"))) + ": \"") + J.s(J.gi(L_, k))) + "\"") if ((L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) and J.t(J.gi(L_, k))) else null)

static func succLeave(r = null):
	var s = succRec()
	if ((not (s is Array or s is Dictionary or (s and s == s)) or J.t((s.get("gone") if s is Dictionary else J.g(s, "gone")))) or J.lt((s.get("wins") if s is Dictionary else J.g(s, "wins")), SUCC_BEAT)):
		return false
		pass
	if s is Dictionary: s["gone"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(s, "gone", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("succGone")
	var _f1 = func(b = null):
		return J.g(J.g(L_GameRivalArc.bodyMinion(b), "m"), "nick")
	var back = J.mc_map((s.get("stash") if s is Dictionary else J.g(s, "stash")), _f1)
	if s is Dictionary: s["stash"] = []
	else: J.sk(s, "stash", [])
	if s is Dictionary: s["next"] = 0.0
	else: J.sk(s, "next", 0.0)
	if s is Dictionary: s["gi"] = (-1.0)
	else: J.sk(s, "gi", (-1.0))
	var own = L_GamePlayer.ownedUniques()
	var _f2 = func(x = null):
		return (not J.mc_includes(own, x))
	var id = J.mc_find(L_GameRivalArc.RIVAL_UQ, _f2)
	var got = null
	if ((id is Array or id is Dictionary or (id and id == id)) and J.t(L_GameRuns.addItem(id, null))):
		got = J.g(J.gi(L_GameData.ITEM, id), "name")
		pass
	else:
		var _o3 = L_GameData.S
		var _t4 = J.add(J.g(_o3, "gold"), SUCC_GOLD)
		J.sk_acc(_o3, "gold", _t4)
		got = (J.s(SUCC_GOLD) + " gold")
		pass
	var m = ((((J.s((s.get("name") if s is Dictionary else J.g(s, "name"))) + " leaves the valley for good. A note on the ruined stall: \"Your valley. Keep it.\" You take ") + J.s(got)) + (((((", and " + J.s((float(back.size()) if back is Array else J.length_(back)))) + " stolen bod") + ("ies come" if ((float(back.size()) if back is Array else J.length_(back)) > 1.0) else "y comes")) + " home Reclaimed") if J.t((float(back.size()) if back is Array else J.length_(back))) else "")) + ".")
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "ok"})
		pass
	else:
		L_GamePlayer.notify(m, "ok")
		pass
	L_GameFaithStory.unlockStory("succ2", (r if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))) else null))
	return true

static func succK():
	return (SUCC_K if J.t(succLive()) else 1.0)

static func rivalNext(o = null):
	var i = J.mc_indexOf(L_GameRivalTrials.RIVAL_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name")))
	var ally = (J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name") if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))) else "")
	var j = 1.0
	var _first1 = true
	while true:
		if not _first1:
			j = J.n(j) + 1.0
			pass
		_first1 = false
		if not (J.le(j, (float(L_GameRivalTrials.RIVAL_NAMES.size()) if L_GameRivalTrials.RIVAL_NAMES is Array else J.length_(L_GameRivalTrials.RIVAL_NAMES)))):
			break
		var n = J.gi(L_GameRivalTrials.RIVAL_NAMES, J.mod(J.add(J.add(i, j), (float(L_GameRivalTrials.RIVAL_NAMES.size()) if L_GameRivalTrials.RIVAL_NAMES is Array else J.length_(L_GameRivalTrials.RIVAL_NAMES))), (float(L_GameRivalTrials.RIVAL_NAMES.size()) if L_GameRivalTrials.RIVAL_NAMES is Array else J.length_(L_GameRivalTrials.RIVAL_NAMES))))
		if ((not J.eq(n, (o.get("name") if o is Dictionary else J.g(o, "name")))) and (not J.eq(n, ally))):
			return n
			pass
		pass
	return ""

static func rivalNgpSucc(o = null):
	return (J.call_static("Object", "assign", [L_GameRivalTrials.rivalDef(), {"name": rivalNext(o), "wins": J.bor((o.get("wins") if o is Dictionary else J.g(o, "wins")), 0.0), "losses": J.bor((o.get("losses") if o is Dictionary else J.g(o, "losses")), 0.0), "thefts": J.bor((o.get("thefts") if o is Dictionary else J.g(o, "thefts")), 0.0)}]) if ((((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and not not (o is Array or o is Dictionary or (o and o == o))) and not not J.t((o.get("arc") if o is Dictionary else J.g(o, "arc")))) and J.eq(J.g((o.get("arc") if o is Dictionary else J.g(o, "arc")), "end"), "ended")) else null)

static func allyNow():
	return SUCC_ON

static func rcDawn():
	if (((not (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.call_static("Array", "isArray", [(L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))])) or not J.t(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))))):
		return null
		pass
	if ((J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])) and J.t(J.g(L_GameRivalTrials.rv(), "name"))) and J.t(J.g(L_GameRivalTrials.rv(), "met"))):
		var _f1 = func(x = null):
			return (J.eq(J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (x.get("id") if x is Dictionary else J.g(x, "id")), 705.0), RC_CH), 0.0) if J.t(((not J.t((x.get("rc") if x is Dictionary else J.g(x, "rc")))) if J.t((x.get("arch") if x is Dictionary else J.g(x, "arch"))) else (x.get("arch") if x is Dictionary else J.g(x, "arch")))) else ((not J.t((x.get("rc") if x is Dictionary else J.g(x, "rc")))) if J.t((x.get("arch") if x is Dictionary else J.g(x, "arch"))) else (x.get("arch") if x is Dictionary else J.g(x, "arch"))))
		var n = J.mc_find((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f1)
		if (n is Array or n is Dictionary or (n and n == n)):
			if n is Dictionary: n["rc"] = 1.0
			else: J.sk(n, "rc", 1.0)
			L_GamePlayer.tally("nemRecruited")
			L_GameBoard.dawnSys("valley")
			L_GamePlayer.notify((((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " has gone over to ") + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + ". It will stand among their dead at the next challenge."), "bad")
			pass
		return null
		pass
	if (J.t(L_GameRivalArc.allyOn()) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), 0.0)):
		var _f2 = func(x_1 = null):
			return (J.bor((x_1.get("wk") if x_1 is Dictionary else J.g(x_1, "wk")), 0.0) > 0.0)
		var L_ = J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f2)
		var _f3 = func(x_2 = null):
			var _o4 = x_2
			var _t5 = J.n((_o4.get("wk") if _o4 is Dictionary else J.g(_o4, "wk")))
			if _o4 is Dictionary: _o4["wk"] = _t5 + -1.0
			else: J.sk(_o4, "wk", _t5 + -1.0)
		J.mc_forEach(L_, _f3)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			L_GamePlayer.tally("allyHunts")
			var _f6 = func(x_3 = null):
				return (x_3.get("name") if x_3 is Dictionary else J.g(x_3, "name"))
			L_GamePlayer.notify((((((J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + "'s dead hunt your nemeses: ") + J.mc_join(J.mc_map(L_, _f6), ", ")) + " ") + ("are" if ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0) else "is")) + " a level weaker."), "ok")
			pass
		pass

static func rcFollowers(list = null, di = null, riv = null):
	if (not (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) or not J.call_static("Array", "isArray", [(L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))])):
		return null
		pass
	var _f1 = func(x = null):
		return (x.get("rc") if x is Dictionary else J.g(x, "rc"))
	for n in J.iter(J.mc_filter((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), _f1)):
		var e = L_GameNemesis.nemFoe(n, di, J.m_max_v([1.0, (J.n((riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl"))) - 2.0)]))
		if e is Dictionary: e["follower"] = true
		else: J.sk(e, "follower", true)
		if e is Dictionary: e["rc"] = 1.0
		else: J.sk(e, "rc", 1.0)
		J.mc_push(list, e)
		pass

static func rcBeaten(r = null):
	if (not (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
		pass
	var _f1 = func(x = null):
		return (J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0) if J.t(((x.get("nem") if x is Dictionary else J.g(x, "nem")) if J.t((x.get("rc") if x is Dictionary else J.g(x, "rc"))) else (x.get("rc") if x is Dictionary else J.g(x, "rc")))) else ((x.get("nem") if x is Dictionary else J.g(x, "nem")) if J.t((x.get("rc") if x is Dictionary else J.g(x, "rc"))) else (x.get("rc") if x is Dictionary else J.g(x, "rc"))))
	for e in J.iter(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1)):
		if e is Dictionary: e["hp"] = 0.0
		else: J.sk(e, "hp", 0.0)
		if e is Dictionary: e["dead"] = true
		else: J.sk(e, "dead", true)
		L_GameNemesis.nemSlain(e, r)
		pass

static func succThieves():
	return succLive()

static func allyGuard():
	return (L_GameRivalArc.allyOn() if (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) else SUCC_ON)

static func apprInqDefect(a = null):
	if (((not (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) or J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))) or not J.t(rivalDead())) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))):
		return false
		pass
	if J.ge(J.m_random(), L_GameAppr.APPR_DEFECT):
		return false
		pass
	var _f1 = func(x = null):
		return (not J.eq(x, a))
	if L_GameData.S is Dictionary: L_GameData.S["appr"] = J.mc_filter(L_GameAppr.apprL(), _f1)
	else: J.sk(L_GameData.S, "appr", J.mc_filter(L_GameAppr.apprL(), _f1))
	if L_GameData.S is Dictionary: L_GameData.S["apprFoe"] = {"n": (a.get("n") if a is Dictionary else J.g(a, "n")), "lvl": J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]), "di": (-1.0), "k": [], "inq": 1.0}
	else: J.sk(L_GameData.S, "apprFoe", {"n": (a.get("n") if a is Dictionary else J.g(a, "n")), "lvl": J.m_max_v([1.0, J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0)]), "di": (-1.0), "k": [], "inq": 1.0})
	L_GamePlayer.tally("apprDefected")
	L_GamePlayer.tally("apprInq")
	L_GamePlayer.notify((J.s((a.get("n") if a is Dictionary else J.g(a, "n"))) + " has gone over to the Inquisition. They will lead the living at your walls in the next siege."), "bad")
	return true

static func apprInqWave(list = null, r = null, lvl = null):
	var F = (L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))
	if (((not (F is Array or F is Dictionary or (F and F == F)) or not J.t((F.get("inq") if F is Dictionary else J.g(F, "inq")))) or not (r is Array or r is Dictionary or (r and r == r))) or (not J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0))):
		return null
		pass
	var t = ((L_GamePhasesTown.SIEGE_FOES.get("reaper") if L_GamePhasesTown.SIEGE_FOES is Dictionary else J.g(L_GamePhasesTown.SIEGE_FOES, "reaper")) if J.t((L_GamePhasesTown.SIEGE_FOES.get("reaper") if L_GamePhasesTown.SIEGE_FOES is Dictionary else J.g(L_GamePhasesTown.SIEGE_FOES, "reaper"))) else J.gi(J.call_static("Object", "values", [L_GamePhasesTown.SIEGE_FOES]), 0.0))
	var s = L_GamePlayer.mobStats((r.get("di") if r is Dictionary else J.g(r, "di")), J.m_max_v([lvl, (F.get("lvl") if F is Dictionary else J.g(F, "lvl"))]), (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), false, true)
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	J.mc_unshift(list, {"id": ("e" + J.s((_t4 + 1.0))), "name": (J.s((F.get("n") if F is Dictionary else J.g(F, "n"))) + " the Turncoat"), "base": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "role": "reaper", "rankI": (r.get("di") if r is Dictionary else J.g(r, "di")), "lvl": J.m_max_v([lvl, (F.get("lvl") if F is Dictionary else J.g(F, "lvl"))]), "hf": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "af": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "boss": false, "elite": true, "maxHp": J.m_round(((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(L_GamePhasesTown.SIEGE_HP)) * J.n(L_GameAppr.APPR_TURN_HP))), "hp": 0.0, "atk": J.m_max_v([1.0, J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(L_GamePhasesTown.SIEGE_ATK)) * J.n(L_GameAppr.APPR_TURN_ATK)))]), "dead": false, "living": true, "turncoat": 1.0})
	J.del(L_GameData.S, "apprFoe")
	L_GamePlayer.tally("turncoatMet")
	J.fcall(L_GameRuns.log_, [(J.s((F.get("n") if F is Dictionary else J.g(F, "n"))) + " marches at the head of the living, in the Inquisition's grey. \"You taught me well enough.\""), "bad"])

static func cacheOpen():
	var _t1 = (J.fcall(L_GameRivalTrials.rivalOpen, []) if (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) else SUCC_ON)
	var _t3 = ((not not J.t(J.g(L_GameRivalTrials.rv(), "met"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t4 = _t3
	if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)):
		var _t5 = J.g(L_GameRivalTrials.rv(), "stash")
		_t4 = (J.length_((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else [])) > 0.0)
	return _t4

static func campOpen():
	return (L_GameRivalArc.allyOn() if (SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) else SUCC_ON)

static func afterTargets(out = null, G_ = null):
	var di = (J.gi(G_, ((float(G_.size()) if G_ is Array else J.length_(G_)) - 1.0)) if J.t((float(G_.size()) if G_ is Array else J.length_(G_))) else 0.0)
	if J.t(cacheOpen()):
		J.mc_push(out, {"k": "cache", "di": di})
		pass
	if J.t(campOpen()):
		J.mc_push(out, {"k": "camp", "di": di})
		pass

static func afterHome(x = null):
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	if (not (t is Array or t is Dictionary or (t and t == t)) or not J.t((x.get("won") if x is Dictionary else J.g(x, "won")))):
		return ""
		pass
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "cache"):
		var g = L_GameRivalTrials.rv()
		var n = J.m_min_v([CACHE_BODIES, J.length_(((g.get("stash") if g is Dictionary else J.g(g, "stash")) if J.t((g.get("stash") if g is Dictionary else J.g(g, "stash"))) else []))])
		if not (n is Array or n is Dictionary or (n and n == n)):
			return ""
			pass
		var _f1 = func(b = null):
			return J.g(J.g(L_GameRivalArc.bodyMinion(b), "m"), "nick")
		var back = J.mc_map(J.mc_splice((g.get("stash") if g is Dictionary else J.g(g, "stash")), (-J.n(n)), n), _f1)
		L_GamePlayer.tally("cacheBodies", (float(back.size()) if back is Array else J.length_(back)))
		return ((((" From the thieves' cache: " + J.mc_join(back, " and ")) + " come") + ("s" if J.eq((float(back.size()) if back is Array else J.length_(back)), 1.0) else "")) + " home Reclaimed.")
		pass
	if ((J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "camp") and J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))) and J.t(J.length_(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash")))):
		var _f2 = func(u = null):
			var _t3 = L_GameRivalArc.gateMob(((u.get("kind") if u is Dictionary else J.g(u, "kind")) if J.t((u.get("kind") if u is Dictionary else J.g(u, "kind"))) else (u.get("name") if u is Dictionary else J.g(u, "name"))))
			var _t4 = ((not J.t((u.get("boss") if u is Dictionary else J.g(u, "boss")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
			return ((not J.t((u.get("cons") if u is Dictionary else J.g(u, "cons")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
		var _f5 = func(a = null, b_1 = null):
			return (J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) - J.n((b_1.get("lvl") if b_1 is Dictionary else J.g(b_1, "lvl"))))
		var m = J.gi(J.mc_sort(J.mc_filter(J.mc_slice((x.get("units") if x is Dictionary else J.g(x, "units")), 1.0), _f2), _f5), 0.0)
		if not (m is Array or m is Dictionary or (m and m == m)):
			return ""
			pass
		var b_2 = J.mc_shift(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"))
		var _f6 = func(u_1 = null):
			return (not J.eq(u_1, m))
		if x is Dictionary: x["units"] = J.mc_filter((x.get("units") if x is Dictionary else J.g(x, "units")), _f6)
		else: J.sk(x, "units", J.mc_filter((x.get("units") if x is Dictionary else J.g(x, "units")), _f6))
		var mb = L_GameRivalArc.minionBody(m)
		var _o7 = L_GameRivalTrials.rv()
		var _f8 = func(y = null):
			return (not J.eq(y, mb))
		var _t9 = J.mc_filter(J.g(L_GameRivalTrials.rv(), "stash"), _f8)
		if _o7 is Dictionary: _o7["stash"] = _t9
		else: J.sk(_o7, "stash", _t9)
		J.del(mb, "mine")
		J.mc_push(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"), mb)
		if L_GameData.S is Dictionary: L_GameData.S["ally"] = L_GameRivalArc.allyFix((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))
		else: J.sk(L_GameData.S, "ally", L_GameRivalArc.allyFix((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))))
		var p = L_GameRivalArc.bodyMinion(b_2)
		L_GamePlayer.tally("campTrades")
		return ((((((((" At " + J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name"))) + "'s camp, ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " stays with them and ") + J.s(J.g((p.get("m") if p is Dictionary else J.g(p, "m")), "nick"))) + ", once ") + J.s(L_GameSkillsMarket.withArticle((b_2.get("base") if b_2 is Dictionary else J.g(b_2, "base"))))) + ", comes home with you.")
		pass
	return ""

static func thiefText():
	if ((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(L_GameRivalArc.allyOn())):
		return (J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + "'s courier waits beside a body, with a parcel and a page torn from your own Ledger.")
		pass
	if J.t(succLive()):
		return (("A masked agent of " + J.s(J.g(L_GameRivalTrials.rv(), "name"))) + " crouches over a body with a knife and a stolen page.")
		pass
	if ((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(rivalDead())):
		return "An Inquisition clerk crouches over a body with a knife and a page torn from a dead keeper's ledger."
		pass
	return "A masked agent of your rival crouches over a body with a knife and a stolen page."

static func thiefOpts():
	return ([["duel", "Take the parcel (a trophy of your top gate, or the page)"], ["pass", "Leave it"]] if ((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(L_GameRivalArc.allyOn())) else ([["duel", "Cut down the clerk (lose 20% HP: the page or its price)"], ["pass", "Let them go"]] if (((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(rivalDead())) and not J.t(succLive())) else [["duel", "Duel the agent (lose 20% HP: the page or its price)"], ["pass", "Let them go"]]))

static func thiefAlly(r = null):
	if not ((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(L_GameRivalArc.allyOn())):
		return null
		pass
	L_GamePlayer.tally("allyCourier")
	if J.t(L_GameFaithStory.findPage("statue", r)):
		return {"m": (J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + "'s courier hands you the page. It is yours again."), "c": "ok"}
		pass
	var _f1 = func(m = null):
		return (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))
	var _f2 = func(x = null):
		return J.gi(L_GameSkillsMarket.TROPHY, x)
	var k = J.mc_find(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, L_GamePhasesTown.topGate()), "mobs"), _f1), _f2)
	if (k is Array or k is Dictionary or (k and k == k)):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), 1.0))
		return {"m": (((J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + "'s courier leaves you a parcel: a trophy of ") + J.s(k)) + "."), "c": "ok"}
		pass
	return {"m": "The courier nods and goes.", "c": ""}

static func allyPitK():
	return (J.add(1.0, ALLY_PIT_XP) if ((SUCC_ON is Array or SUCC_ON is Dictionary or (SUCC_ON and SUCC_ON == SUCC_ON)) and J.t(L_GameRivalArc.allyOn())) else 1.0)

static func erOn():
	return (L_GameAsc.ascOn("earlyrival") if J.t(J.eq(J.typeof_(J.fv(L_GameAsc.ascOn)), "function")) else J.eq(J.typeof_(J.fv(L_GameAsc.ascOn)), "function"))

static func rivalAt():
	return (3.0 if J.t(erOn()) else L_GameRivalTrials.RIVAL_AT)

static func erGold():
	return (ER_GOLD if J.t(erOn()) else 1.0)

static func succFix(o = null, g = null):
	if ((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or J.call_static("Array", "isArray", [o])):
		return null
		pass
	var t = {"rival": J.call_static("Object", "assign", [{}, o, {"name": (L_GameRivalTrials.RIVAL_NAMES[0] if L_GameRivalTrials.RIVAL_NAMES is Array and L_GameRivalTrials.RIVAL_NAMES.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_NAMES, 0.0))}]), "pages": (g.get("pages") if g is Dictionary else J.g(g, "pages"))}
	J.del((t.get("rival") if t is Dictionary else J.g(t, "rival")), "succ")
	L_GameRivalTrials.rivalFix(t)
	var out = (t.get("rival") if t is Dictionary else J.g(t, "rival"))
	J.del(out, "succ")
	if out is Dictionary: out["name"] = ((o.get("name") if o is Dictionary else J.g(o, "name")) if J.mc_includes(SUCC_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name"))) else (SUCC_NAMES[0] if SUCC_NAMES is Array and SUCC_NAMES.size() > 0 else J.gi(SUCC_NAMES, 0.0)))
	else: J.sk(out, "name", ((o.get("name") if o is Dictionary else J.g(o, "name")) if J.mc_includes(SUCC_NAMES, (o.get("name") if o is Dictionary else J.g(o, "name"))) else (SUCC_NAMES[0] if SUCC_NAMES is Array and SUCC_NAMES.size() > 0 else J.gi(SUCC_NAMES, 0.0))))
	if not J.t((o.get("met") if o is Dictionary else J.g(o, "met"))):
		if out is Dictionary: out["met"] = 0.0
		else: J.sk(out, "met", 0.0)
		pass
	if out is Dictionary: out["arc"] = L_GameRivalTrials.arcDef()
	else: J.sk(out, "arc", L_GameRivalTrials.arcDef())
	if out is Dictionary: out["arr"] = J.m_max_v([0.0, J.m_floor((J.n((o.get("arr") if o is Dictionary else J.g(o, "arr"))) if J.t(J.n((o.get("arr") if o is Dictionary else J.g(o, "arr")))) else 0.0))])
	else: J.sk(out, "arr", J.m_max_v([0.0, J.m_floor((J.n((o.get("arr") if o is Dictionary else J.g(o, "arr"))) if J.t(J.n((o.get("arr") if o is Dictionary else J.g(o, "arr")))) else 0.0))]))
	if out is Dictionary: out["gone"] = J.m_max_v([0.0, J.m_floor((J.n((o.get("gone") if o is Dictionary else J.g(o, "gone"))) if J.t(J.n((o.get("gone") if o is Dictionary else J.g(o, "gone")))) else 0.0))])
	else: J.sk(out, "gone", J.m_max_v([0.0, J.m_floor((J.n((o.get("gone") if o is Dictionary else J.g(o, "gone"))) if J.t(J.n((o.get("gone") if o is Dictionary else J.g(o, "gone")))) else 0.0))]))
	return out

static func succCxHTML():
	return ("<p class=\"group-h\">After the war</p>" + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("End them", (((((("Ten days later a lesser keeper picks up the torn pages: the Successor. They steal and challenge as the rival did in its first chapter, at " + J.s(J.m_round((J.n(SUCC_K) * 100.0)))) + "% of its strength and a follower fewer, until you beat them ") + J.s(SUCC_BEAT)) + " times. Then they leave for good: their stash comes home Reclaimed, with a rival unique you lack (or ") + J.s(SUCC_GOLD)) + " gold). In the next cycle a new rival opens a ledger.")), L_UiCodex.cxRow("Spare them", "They stand with you from the day they kneel: a weekly body trade on the Gates page, the first wave of one siege a cycle, a camp your expeditions can visit, their thieves guarding your crypt (one robber fewer), their courier on the valley's roads, and sparring that gives your Pit fighters 25% more XP. They hunt your nemeses: each loses a level a week."), L_UiCodex.cxRow("Arch-nemeses", "While a rival or the Successor keeps a ledger, an arch-nemesis may go over to them and stand among their dead at the next challenge. Beat the challenge and it falls with them."), L_UiCodex.cxRow("With no one left", "An Ambitious apprentice who would have gone to the rival goes to the Inquisition instead, and leads the living at your walls in the next siege.")])))

