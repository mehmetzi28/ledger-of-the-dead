# Translated from src/game-cuts.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameCuts
extends RefCounted

static var CUTS_ON = null
static var CUT_ANS = null
static var CUT_WK_SHARDS = null
static var CUT_ABBEY_NIGHTS = null
static var CUT_REGALIA = null
static var CUT_HON_LV = null
static var CUT_HON_LOY = null
static var KIT_ANSWER = null
static var CUT_SCAR_ART = null
static var CUT_SCAR_KIND = null
static var CUT_SECOND = null

static func _top():
	CUTS_ON = true
	CUT_ANS = 0.03
	CUT_WK_SHARDS = 5.0
	CUT_ABBEY_NIGHTS = 3.0
	CUT_REGALIA = 0.05
	CUT_HON_LV = 0.25
	CUT_HON_LOY = 2.0
	KIT_ANSWER = J.data("game_cuts", "KIT_ANSWER")
	CUT_SCAR_ART = J.data("game_cuts", "CUT_SCAR_ART")
	CUT_SCAR_KIND = J.data("game_cuts", "CUT_SCAR_KIND")
	CUT_SECOND = J.data("game_cuts", "CUT_SECOND")

static func cutOn():
	return ((not not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) else CUTS_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) else CUTS_ON))

static func cutKits(di = null):
	var D_ = J.gi(L_GameData.DUNGEONS, di)
	if not (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)):
		return []
		pass
	var n = {}
	for m in J.iter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs"))):
		var k = J.gi(L_GameKits.KIT_OF, (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
		if (((k is Array or k is Dictionary or (k and k == k)) and J.t(J.gi(L_GameKits.KITS, k))) and J.t(L_UiCodex.metName((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))))):
			J.si(n, k, J.add((J.gi(n, k) if J.t(J.gi(n, k)) else 0.0), 1.0))
			pass
		pass
	var _f1 = func(a = null, b = null):
		return ((J.n(J.gi(n, b)) - J.n(J.gi(n, a))) if J.t((J.n(J.gi(n, b)) - J.n(J.gi(n, a)))) else J.mc_localeCompare(a, b))
	return J.mc_slice(J.mc_sort(J.call_static("Object", "keys", [n]), _f1), 0.0, 2.0)

static func cutKitT(t = null):
	var _t1 = ((not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band")) if J.t((((t.get("di") if t is Dictionary else J.g(t, "di")) != null) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t))))) else (((t.get("di") if t is Dictionary else J.g(t, "di")) != null) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t)))))
	var _t2 = ((not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "camp")) if J.t(((not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	return ((not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "cache")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func cutAnsK(units = null, t = null):
	var _f1 = func(k = null):
		var _f2 = func(m = null):
			return (J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), J.gi(KIT_ANSWER, k)) if (m is Array or m is Dictionary or (m and m == m)) else m)
		return J.mc_some(units, _f2)
	return (CUT_ANS if (((J.t(cutOn()) and J.t(cutKitT(t))) and J.call_static("Array", "isArray", [units])) and J.mc_some(cutKits((t.get("di") if t is Dictionary else J.g(t, "di"))), _f1)) else 0.0)

static func cutIntelHTML(t = null, units = null):
	if (not J.t(cutOn()) or not J.t(cutKitT(t))):
		return ""
		pass
	var ks = cutKits((t.get("di") if t is Dictionary else J.g(t, "di")))
	if not J.t((float(ks.size()) if ks is Array else J.length_(ks))):
		return ""
		pass
	var _f1 = func(k = null):
		return (((((("<div><b>" + J.s(J.g(J.gi(L_GameKits.KITS, k), "name"))) + "</b> &middot; <span>") + J.s(J.g(J.gi(L_GameKits.KITS, k), "ans"))) + "</span> &middot; <span class=\"dim\">") + J.s(J.g(J.gi(L_GameData.ROLES, J.gi(KIT_ANSWER, k)), "label"))) + "</span></div>")
	return ((("<div class=\"u-sub exp-intel\">" + J.mc_join(J.mc_map(ks, _f1), "")) + ((("<div class=\"ok\">Your squad carries an answer: Fight +" + J.s(J.m_round((J.n(CUT_ANS) * 100.0)))) + "%.</div>") if J.t(cutAnsK(units, t)) else "")) + "</div>")

static func cutHeatOk(di = null, h = null):
	var _t1 = cutOn()
	var _t2 = (J.ge(h, 1.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.lt(h, (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.ge(J.bor((J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), di) if J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) else (L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))), 0.0), h) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func cutHeatTargets(out = null, G_ = null):
	if not J.t(cutOn()):
		return null
		pass
	var _f1 = func(di = null):
		var h = 1.0
		var _first2 = true
		while true:
			if not _first2:
				h = J.n(h) + 1.0
				pass
			_first2 = false
			if not (J.lt(h, (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)))):
				break
			if J.t(cutHeatOk(di, h)):
				J.mc_push(out, {"k": "gate", "di": di, "h": h})
				pass
			pass
	J.mc_forEach(G_, _f1)

static func cutHeatOdds(p = null, t = null):
	if ((not (t is Array or t is Dictionary or (t and t == t)) or not J.t((t.get("h") if t is Dictionary else J.g(t, "h")))) or not J.t(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))))):
		return p
		pass
	var x = J.div(J.div(J.n(p), J.m_max_v([0.000001, (1.0 - J.n(p))])), J.n(J.g(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))), "foe")))
	return L_GameData.clamp_(J.div(J.n(x), J.n(J.add(1.0, x))), L_GameSkillsMarket.RAID_MIN, L_GameSkillsMarket.RAID_MAX)

static func cutHeatPay(t = null):
	return (J.g(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))), "gold") if (((t is Array or t is Dictionary or (t and t == t)) and J.t((t.get("h") if t is Dictionary else J.g(t, "h")))) and J.t(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))))) else 1.0)

static func cutHeatName(t = null):
	return (((" (" + J.s(J.g(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))), "name"))) + ")") if (((t is Array or t is Dictionary or (t and t == t)) and J.t((t.get("h") if t is Dictionary else J.g(t, "h")))) and J.t(J.gi(L_GameGateRules.HEAT, (t.get("h") if t is Dictionary else J.g(t, "h"))))) else "")

static func cutAbbeyTarget(out = null):
	if ((J.t(cutOn()) and J.eq(J.typeof_(J.fv(L_GameAbbey.abbeyOpen)), "function")) and J.t(L_GameAbbey.abbeyOpen())):
		J.mc_push(out, {"k": "abbey", "di": L_GameData.ABBEY})
		pass

static func cutAbbeySpoils(sp = null, k = null, g0 = null, tro = null):
	if sp is Dictionary: sp["g"] = ((J.n(g0) * 0.75) * J.n(k))
	else: J.sk(sp, "g", ((J.n(g0) * 0.75) * J.n(k)))
	var _f1 = func(m = null):
		return (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))
	var _f2 = func(n = null):
		return J.gi(L_GameSkillsMarket.TROPHY, n)
	var ks = J.mc_filter(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, L_GameData.ABBEY), "mobs"), _f1), _f2)
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not ((J.lt(i, 2.0) and J.t((float(ks.size()) if ks is Array else J.length_(ks))))):
			break
		J.fcall(tro, [L_GameData.pick(ks), J.m_round((2.0 * J.n(k)))])
		pass
	if J.lt(J.m_random(), CUT_REGALIA):
		var _f4 = func(d = null):
			return ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))) if J.t(J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), L_GameData.ABBEY)) else J.eq((d.get("set") if d is Dictionary else J.g(d, "set")), L_GameData.ABBEY))
		var L_ = J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f4)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			J.mc_push((sp.get("items") if sp is Dictionary else J.g(sp, "items")), J.g(L_GameData.pick(L_), "id"))
			L_GamePlayer.tally("cutRegalia")
			pass
		pass

static func cutWeekWhy():
	if (((not J.t(cutOn()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or (not J.eq(J.typeof_(J.fv(L_GameSkillsMarket.riftOpen)), "function"))) or not J.t(L_GameSkillsMarket.riftOpen())):
		return "closed"
		pass
	var W = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	if ((not (W is Array or W is Dictionary or (W and W == W)) or (not J.eq((W.get("w") if W is Dictionary else J.g(W, "w")), L_GameRift.weekNo()))) or (not J.eq((W.get("day") if W is Dictionary else J.g(W, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		return "Dive first today."
		pass
	if J.t((W.get("x") if W is Dictionary else J.g(W, "x"))):
		return "Once a week."
		pass
	if J.lt(L_GameRift.riftShards(), CUT_WK_SHARDS):
		return "Not enough shards."
		pass
	return ""

static func cutWeekAgain():
	if J.t(cutWeekWhy()):
		return false
		pass
	var W = L_GameRift.wkSt()
	var _o1 = (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))
	var _t2 = (J.n((_o1.get("shards") if _o1 is Dictionary else J.g(_o1, "shards"))) - J.n(CUT_WK_SHARDS))
	if _o1 is Dictionary: _o1["shards"] = _t2
	else: J.sk(_o1, "shards", _t2)
	if W is Dictionary: W["x"] = 1.0
	else: J.sk(W, "x", 1.0)
	if W is Dictionary: W["day"] = 0.0
	else: J.sk(W, "day", 0.0)
	L_GamePlayer.tally("cutWeekX")
	return true

static func cutWeekBtn():
	var w = cutWeekWhy()
	if (((w is String and w == "closed") or (w is String and w == "Dive first today.")) or (w is String and w == "Once a week.")):
		return ""
		pass
	return (((("<button class=\"btn small\" data-a=\"wagain\"" + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Dive again today &middot; ") + J.s(CUT_WK_SHARDS)) + " shards (once a week)</button>")

static func cutRelCan(c = null):
	var _t1 = cutOn()
	var _t2 = ((not not (c is Array or c is Dictionary or (c and c == c))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _t6 = ((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	var _t7 = (L_GameSpirit.SPIRIT_ON if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
	var _t8 = (L_GameSpirit.spiritOk((c.get("base") if c is Dictionary else J.g(c, "base"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	return ((not J.t(L_GameRuns.soulBound(c))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)

static func cutRelease(id = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id)
	var c = (J.mc_find(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f1) if (r is Array or r is Dictionary or (r and r == r)) else r)
	if not J.t(cutRelCan(c)):
		return false
		pass
	if c is Dictionary: c["tried"] = true
	else: J.sk(c, "tried", true)
	if c is Dictionary: c["result"] = "released"
	else: J.sk(c, "result", "released")
	var k = L_GameSpirit.spiritKey((c.get("base") if c is Dictionary else J.g(c, "base")), L_GameSpirit.spiritTier(r))
	if r is Dictionary: r["lantern"] = ((r.get("lantern") if r is Dictionary else J.g(r, "lantern")) if J.t((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))) else [])
	else: J.sk(r, "lantern", ((r.get("lantern") if r is Dictionary else J.g(r, "lantern")) if J.t((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))) else []))
	if J.lt(J.length_((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))), L_GameSpirit.lanternCap()):
		J.mc_push((r.get("lantern") if r is Dictionary else J.g(r, "lantern")), k)
		pass
	else:
		if L_GameData.S is Dictionary: L_GameData.S["spirits"] = ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})
		else: J.sk(L_GameData.S, "spirits", ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}))
		J.si((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k, J.add((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)) else 0.0), 1.0))
		pass
	L_GamePlayer.tally("spirits")
	L_GamePlayer.tally("cutRelease")
	return true

static func cutRelBtn(c = null):
	return ((("<button class=\"btn small\" data-a=\"release\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\" title=\"Spend the body: its spirit goes into your lantern\">Release its spirit</button>") if J.t(cutRelCan(c)) else "")

static func cutHonourAppr():
	if (not J.t(cutOn()) or (not J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function"))):
		return null
		pass
	for a in J.iter(L_GameAppr.apprL()):
		L_GameAppr.apprXp(a, J.m_round((J.n(L_GameAppr.apprNeed((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) * J.n(CUT_HON_LV))))
		L_GameAppr.apprLoy(a, CUT_HON_LOY)
		pass

static func cutCxHTML():
	return ("<p class=\"group-h\">Finished in R37</p>" + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Expedition intel", (("The War table names the target's two most common foe kits and their answers. A squad that carries an answering role: Fight +" + J.s(J.m_round((J.n(CUT_ANS) * 100.0)))) + "%.")), L_UiCodex.cxRow("Expeditions at a difficulty", "<span>A gate can be sent at any difficulty you have cleared there.</span> <span>Its foes are as much stronger as in a run, and it pays that difficulty's gold.</span>"), L_UiCodex.cxRow("Vane Abbey by night", (((("<span>Once the abbey is open, a squad can spend " + J.s(CUT_ABBEY_NIGHTS)) + " nights in it: its trophies, and a ") + J.s(J.m_round((J.n(CUT_REGALIA) * 100.0)))) + "% chance a night of a Scribe's Regalia piece.</span>")), L_UiCodex.cxRow("The weekly dive again", (("Once a week, after the day's dive, " + J.s(CUT_WK_SHARDS)) + " Rift Shards buy a second attempt the same day.")), L_UiCodex.cxRow("Releasing a body", "On the raise screen, a body can be released: it is spent, and its spirit goes into your lantern (or the Spirit Ledger if the lantern is full)."), L_UiCodex.cxRow("Honouring teaches", (("Honouring a name at the Memorial gives every apprentice a quarter of a level and +" + J.s(CUT_HON_LOY)) + " loyalty.")), L_UiCodex.cxRow("A written-over page", "A rewritten gate's boss leaves a torn page of the Ledger, if one is waiting for you."), L_UiCodex.cxRow("The crypt by hand", "Drag a Reserve minion's Post button or a trap onto a crypt room.")])))

static func cutScarArt():
	if (((not (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) or not J.call_static("Array", "isArray", [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")])):
		return ""
		pass
	var seen = J.new_obj("Set", [])
	var h = ""
	for s in J.iter(J.mc_slice(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0, 3.0)):
		var k = (J.gi(CUT_SCAR_KIND, (s.get("k") if s is Dictionary else J.g(s, "k"))) if J.t(J.gi(CUT_SCAR_KIND, (s.get("k") if s is Dictionary else J.g(s, "k")))) else "slash")
		if J.mc_has(seen, k):
			continue
			pass
		J.mc_add(seen, k)
		h = J.add(h, J.gi(CUT_SCAR_ART, k))
		pass
	return h

static func cutWxCls():
	if (((not (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) or J.eq(J.typeof_(L_GameWx.WX_ON), "undefined")) or not (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON))) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))):
		return ""
		pass
	var w = L_GameWx.wxNow()
	if (w is String and w == "clear"):
		return ""
		pass
	var calm = false
	var _xs1 = J.exc_save()
	calm = ((not not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))) if J.t((not not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))))) else (L_FxCues.fxQuiet() if J.t(J.eq(J.typeof_(J.fv(L_FxCues.fxQuiet)), "function")) else J.eq(J.typeof_(J.fv(L_FxCues.fxQuiet)), "function")))
	pass
	if J.exc != null:
		var e = J.exc_take()
		calm = true
		pass
	J.exc_restore(_xs1)
	return ((" wx-" + J.s(w)) + (" wx-still" if (calm is Array or calm is Dictionary or (calm and calm == calm)) else ""))

static func cutRivalVoice():
	var R = ((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (not (R is Array or R is Dictionary or (R and R == R)) or not J.t((R.get("name") if R is Dictionary else J.g(R, "name")))):
		return ""
		pass
	if (J.t((R.get("succ") if R is Dictionary else J.g(R, "succ"))) and J.t(J.g((R.get("succ") if R is Dictionary else J.g(R, "succ")), "gone"))):
		return (("In the margin, in " + J.s((R.get("name") if R is Dictionary else J.g(R, "name")))) + "'s hand and then in another: \"We both kept a book. Only one of us kept the dead.\"")
		pass
	if (J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))) or J.gt(L_GamePlayer.T_("rivalSpared"), 0.0)):
		return (("In the margin, in " + J.s((R.get("name") if R is Dictionary else J.g(R, "name")))) + "'s hand: \"You let me live, so I read to the end. I would have done the same. I hope.\"")
		pass
	if J.gt(L_GamePlayer.T_("rivalEnded"), 0.0):
		return (("In the margin, in " + J.s((R.get("name") if R is Dictionary else J.g(R, "name")))) + "'s hand, the last line they ever wrote: \"Write me down properly.\"")
		pass
	return ""

static func storyM(st = null):
	if not (st is Array or st is Dictionary or (st and st == st)):
		return ""
		pass
	var m = (("<span>" + J.s((st.get("m") if st is Dictionary else J.g(st, "m")))) + "</span>")
	if (not (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))):
		return m
		pass
	if ((J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "quiet") and J.eq((st.get("act") if st is Dictionary else J.g(st, "act")), 1.0)) and J.t(J.gi(CUT_SECOND, (st.get("id") if st is Dictionary else J.g(st, "id"))))):
		m = (J.s(m) + ((" <span class=\"lore-2\">" + J.s(J.gi(CUT_SECOND, (st.get("id") if st is Dictionary else J.g(st, "id"))))) + "</span>"))
		pass
	if J.eq((st.get("id") if st is Dictionary else J.g(st, "id")), "g6"):
		var v = cutRivalVoice()
		if (v is Array or v is Dictionary or (v and v == v)):
			m = (J.s(m) + ((" <span class=\"lore-2\">" + J.s(v)) + "</span>"))
			pass
		pass
	return m

static func cutDrop(drag = null, room = null):
	var _d1 = J.mc_split(J.s(drag), ":")
	var k = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var x = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	room = J.n(room)
	if ((not (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) or not J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) or not J.ge(room, 0.0)):
		return false
		pass
	if (k is String and k == "crpost"):
		return (not not J.t(L_GameCrypt.crPost(J.n(x), room)))
		pass
	if (k is String and k == "crtrap"):
		return (not not J.t(L_GameCrypt.crTrap(room, x)))
		pass
	return false

static func cutRwPage(r = null):
	if (not (CUTS_ON is Array or CUTS_ON is Dictionary or (CUTS_ON and CUTS_ON == CUTS_ON)) or (not J.eq(J.typeof_(J.fv(L_GameFaithStory.findPage)), "function"))):
		return false
		pass
	var ok = L_GameFaithStory.findPage("secret", r)
	if (ok is Array or ok is Dictionary or (ok and ok == ok)):
		L_GamePlayer.tally("cutRwPage")
		pass
	return ok

