# Translated from src/ui-town.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiTown
extends RefCounted

static var TOWN_PLAN = null
static var TP_PAGE = null

static func _top():
	TOWN_PLAN = J.data("ui_town", "TOWN_PLAN")
	TP_PAGE = {"market": "market", "pit": "pit", "stair": "crypt"}

static func tpBadge(k = null):
	if J.t(J.gi(L_GamePhasesTown.BUILD, k)):
		var c = L_GamePhasesTown.buildCost(k)
		if (((((not J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k)) and (c is Array or c is Dictionary or (c and c == c))) and J.t(L_GameTown2.buildReady(k))) and J.ge(J.g(L_GameData.S, "gold"), (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)))) and J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))):
			return "You can build here"
		var _f1 = func(p = null):
			var g = L_GameGarden.gGrowth(p)
			return ((not J.t((g.get("rot") if g is Dictionary else J.g(g, "rot")))) if J.t(J.ge((g.get("lv") if g is Dictionary else J.g(g, "lv")), 2.0)) else J.ge((g.get("lv") if g is Dictionary else J.g(g, "lv")), 2.0))
		if ((((k is String and k == "embalm") and J.eq(J.typeof_(J.fv(L_GameGarden.gardenOpen)), "function")) and J.t(L_GameGarden.gardenOpen())) and J.mc_some(L_GameGarden.gardenL(), _f1)):
			return "A body is ripe in the garden"
		return ""
	if (k is String and k == "market"):
		var _f2 = func(_c_1 = null, i = null):
			return L_GameBrew.commCan(i)
		return ("A commission is ready" if (((J.t((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm"))) and J.call_static("Array", "isArray", [J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list")])) and J.eq(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.mc_some(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list"), _f2)) else "")
	if (k is String and k == "pit"):
		return ("A bout is open today" if ((((L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) and J.t(L_GamePit.pitOpen())) and not J.t(L_GamePit.pitFoughtToday())) and J.t(L_GamePit.pitOpp())) else "")
	if (k is String and k == "stair"):
		return (("A raid comes tonight" if J.le(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else "A raid comes tomorrow") if ((((L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) and J.t(L_GameCrypt.cryptOpen())) and J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) and J.le(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))) else "")
	return ""

static func tpOpen(k = null):
	return (L_GameTown2.bOpen(k) if J.t(J.gi(L_GamePhasesTown.BUILD, k)) else (L_GamePhasesTown.townOpen() if (k is String and k == "market") else ((not not ((L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) and J.t(L_GamePit.pitOpen()))) if (k is String and k == "pit") else ((not not ((L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) and J.t(L_GameCrypt.cryptOpen()))) if (k is String and k == "stair") else false))))

static func tpLabel(k = null):
	var B = J.gi(L_GamePhasesTown.BUILD, k)
	var b = tpBadge(k)
	if not (B is Array or B is Dictionary or (B and B == B)):
		return (("The market square" if (k is String and k == "market") else ("The Bone Pit" if (k is String and k == "pit") else "The crypt beneath")) + ((", " + J.mc_toLowerCase(b)) if (b is Array or b is Dictionary or (b and b == b)) else ""))
	var lv = L_GamePhasesTown.blRaw(k)
	var st = ("burnt in the siege" if J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) else ("upkeep unpaid" if (J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))) and J.t(J.gi((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k))) else ("" if (lv is Array or lv is Dictionary or (lv and lv == lv)) else "not built yet")))
	return ((((J.s((B.get("name") if B is Dictionary else J.g(B, "name"))) + ", level ") + J.s(lv)) + ((", " + J.s(st)) if (st is Array or st is Dictionary or (st and st == st)) else "")) + ((", " + J.mc_toLowerCase(b)) if (b is Array or b is Dictionary or (b and b == b)) else ""))

static func townPlanHTML(sel = null):
	var keys = J.mc_filter(J.call_static("Object", "keys", [TOWN_PLAN]), J.fv(tpOpen))
	var h = (("<svg class=\"tplan\" viewBox=\"0 0 100 118\" role=\"group\" aria-label=\"Plan of the town\"><defs><radialGradient id=\"tpg\" cx=\"50%\" cy=\"50%\" r=\"70%\"><stop offset=\"0\" stop-color=\"#2c241b\"/><stop offset=\"1\" stop-color=\"#120e0a\"/></radialGradient></defs>" + "<rect width=\"100\" height=\"118\" rx=\"2\" fill=\"url(#tpg)\"/><path class=\"tp-wall\" d=\"M6 4H44M56 4H94V114H56M44 114H6V4\"/><text class=\"tp-gate\" x=\"50\" y=\"5.4\">North gate</text><text class=\"tp-gate\" x=\"50\" y=\"116.6\">River gate</text>") + "<path class=\"tp-road\" d=\"M50 7V111.5M18 47H82M26 15V95M74 15V95\"/>")
	for k in J.iter(keys):
		var _d1 = J.gi(TOWN_PLAN, k)
		var x = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
		var y = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
		var B = J.gi(L_GamePhasesTown.BUILD, k)
		var lv = (L_GamePhasesTown.blRaw(k) if (B is Array or B is Dictionary or (B and B == B)) else 1.0)
		var dmg = (J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) if (B is Array or B is Dictionary or (B and B == B)) else B)
		var up = (J.gi((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k) if J.t(((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")) if (B is Array or B is Dictionary or (B and B == B)) else B)) else ((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")) if (B is Array or B is Dictionary or (B and B == B)) else B))
		var b = tpBadge(k)
		var V = (J.gi(L_Scenes.VB_SHAPE, k) if (B is Array or B is Dictionary or (B and B == B)) else B)
		var s = (((9.0 + (J.n(lv) * 1.6)) if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 10.0) if (B is Array or B is Dictionary or (B and B == B)) else 0.0)
		var name = ((B.get("name") if B is Dictionary else J.g(B, "name")) if (B is Array or B is Dictionary or (B and B == B)) else ("Market" if (k is String and k == "market") else ("The Pit" if (k is String and k == "pit") else "Crypt stair")))
		var on = (J.eq(k, sel) if (B is Array or B is Dictionary or (B and B == B)) else B)
		h = (J.s(h) + (((((((((((((((((("<g class=\"tp-p" + (" tp-b" if (B is Array or B is Dictionary or (B and B == B)) else (" tp-x tp-" + J.s(k)))) + (" tp-0" if ((B is Array or B is Dictionary or (B and B == B)) and not (lv is Array or lv is Dictionary or (lv and lv == lv))) else "")) + (" tp-dmg" if (dmg is Array or dmg is Dictionary or (dmg and dmg == dmg)) else "")) + (" tp-up" if (up is Array or up is Dictionary or (up and up == up)) else "")) + (" sel" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"tsel\" data-k=\"") + J.s(k)) + "\" tabindex=\"0\" role=\"button\" aria-label=\"") + J.s(tpLabel(k))) + "\"") + (((" aria-pressed=\"" + J.s(on)) + "\"") if (B is Array or B is Dictionary or (B and B == B)) else "")) + " transform=\"translate(") + J.s(x)) + " ") + J.s(y)) + ")\"><title>") + J.s(tpLabel(k))) + "</title>"))
		if (V is Array or V is Dictionary or (V and V == V)):
			h = (J.s(h) + (((((((("<path class=\"tp-sh\" d=\"" + J.s((V.get("d") if V is Dictionary else J.g(V, "d")))) + "\" transform=\"translate(") + J.s(J.div((-J.n(s)), 2.0))) + " ") + J.s(((-J.n(s)) * 0.6))) + ") scale(") + J.s(J.div(J.n(s), 100.0))) + ")\"/>"))
			pass
		else:
			if (k is String and k == "market"):
				h = (J.s(h) + "<circle class=\"tp-sq\" r=\"5\"/><circle class=\"tp-sq2\" r=\"1.4\"/>")
				pass
			else:
				if (k is String and k == "pit"):
					h = (J.s(h) + "<circle class=\"tp-ring\" r=\"4.6\"/><circle class=\"tp-ring2\" r=\"2.4\"/>")
					pass
				else:
					h = (J.s(h) + "<path class=\"tp-st\" d=\"M-4 3H4M-3 1H3M-2-1H2M-1-3H1\"/>")
					pass
		if (dmg is Array or dmg is Dictionary or (dmg and dmg == dmg)):
			h = (J.s(h) + "<path class=\"tp-smoke\" d=\"M0-6C-2-9 2-10 0-13M3-5C1-8 5-9 3-12\"/>")
			pass
		if (b is Array or b is Dictionary or (b and b == b)):
			h = (J.s(h) + (("<circle class=\"tp-bdg\" cx=\"" + J.s((J.div(J.n(s), 2.0) if (B is Array or B is Dictionary or (B and B == B)) else 4.5))) + "\" cy=\"-4.6\" r=\"1.5\"/>"))
			pass
		h = (J.s(h) + ((((("<text class=\"tp-n\" y=\"" + J.s((((J.n(s) * 0.4) + 3.0) if (B is Array or B is Dictionary or (B and B == B)) else 8.4))) + "\">") + J.s(name)) + (((" <tspan>" + J.s(lv)) + "</tspan>") if (B is Array or B is Dictionary or (B and B == B)) else "")) + "</text></g>"))
		pass
	var _f2 = func(n = null, _p1 = null, c = null, t = null, dx = null):
		var x_1 = (_p1[0] if _p1 is Array and _p1.size() > 0 else J.gi(_p1, 0.0))
		var y_1 = (_p1[1] if _p1 is Array and _p1.size() > 1 else J.gi(_p1, 1.0))
		var r = ""
		var i = 0.0
		var _first3 = true
		while true:
			if not _first3:
				i = J.n(i) + 1.0
				pass
			_first3 = false
			if not (J.lt(i, J.m_min_v([12.0, n]))):
				break
			r = (J.s(r) + (((((("<circle class=\"tp-dot " + J.s(c)) + "\" cx=\"") + J.s(J.add(J.add(x_1, dx), ((J.mod(i, 2.0) * 2.0) * J.m_sign(dx))))) + "\" cy=\"") + J.s(((J.n(y_1) - 5.0) + (J.m_floor(J.div(J.n(i), 2.0)) * 2.0)))) + "\" r=\".7\"/>"))
			pass
		return ((((("<g aria-hidden=\"true\"><title>" + J.s(t)) + "</title>") + J.s(r)) + "</g>") if (n is Array or n is Dictionary or (n and n == n)) else "")
	var dots = _f2
	if (J.mc_includes(keys, "library") and J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function")):
		h = J.add(h, J.fcall(dots, [J.length_(L_GameAppr.apprL()), (TOWN_PLAN.get("library") if TOWN_PLAN is Dictionary else J.g(TOWN_PLAN, "library")), "ap", ((J.s(J.length_(L_GameAppr.apprL())) + " apprentice") + ("s" if (J.length_(L_GameAppr.apprL()) > 1.0) else "")), 9.0]))
		pass
	if J.mc_includes(keys, "yard"):
		h = J.add(h, J.fcall(dots, [J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), (TOWN_PLAN.get("yard") if TOWN_PLAN is Dictionary else J.g(TOWN_PLAN, "yard")), "rs", ("The Reserve: " + J.s(J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))), (-8.0)]))
		pass
	if (J.eq(J.typeof_(J.fv(L_GameRivalArc.allyOn)), "function") and J.t(L_GameRivalArc.allyOn())):
		h = (J.s(h) + (("<g class=\"tp-ally\" aria-hidden=\"true\"><title>" + J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name"))) + ", your ally</title><circle cx=\"57\" cy=\"8\" r=\"1.1\"/></g>"))
		pass
	return (("<div class=\"tplan-wrap\">" + J.s(h)) + "</svg></div>")

static func buildHTML():
	return L_Screens.town_html()   # B2

static func bldRow(k_2 = null, so = null):   # one building's card (buildHTML's list)
	var B = J.gi(L_GamePhasesTown.BUILD, k_2)
	var lv_1 = L_GamePhasesTown.blRaw(k_2)
	var dmg_1 = J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k_2)
	var c_1 = L_GamePhasesTown.buildCost(k_2)
	var can_1 = (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))) if J.t((J.ge(J.g(L_GameData.S, "gold"), (c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))) if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else c_1)) else (J.ge(J.g(L_GameData.S, "gold"), (c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))) if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else c_1))
	var _f8 = func(i = null):
		return ((("<div class=\"u-sub\">" + J.s((B.get("desc") if B is Dictionary else J.g(B, "desc")))) + "</div>") if J.lt(i, 0.0) else L_UiPanels.detl(("b" + J.s(k_2)), J.mc_slice((B.get("desc") if B is Dictionary else J.g(B, "desc")), 0.0, J.add(i, 1.0)), (B.get("desc") if B is Dictionary else J.g(B, "desc")), "u-sub"))
	return ((((((((((((((((("<div class=\"tt-row bld" + (" b-dmg" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else "")) + "\"><div><h4>") + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + " <span class=\"u-tag\">Level ") + J.s(lv_1)) + "/") + J.s(L_GamePhasesTown.BUILD_MAX)) + "</span>") + (" <span class=\"u-tag bad\">Damaged</span>" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else "")) + "</h4>") + J.s(J.fcall(_f8, [J.mc_indexOf((B.get("desc") if B is Dictionary else J.g(B, "desc")), ". ")]))) + "") + (((("<div class=\"u-sub b-now\">Now: " + J.s(("nothing until it is repaired" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else J.mcall(B, "now", [lv_1])))) + ".</div>") + ((("<div class=\"u-sub b-siege\">Siege: " + J.s(("nothing until it is repaired" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else J.mcall(J.gi(L_GamePhasesTown.SIEGE_PERK, k_2), "t", [lv_1])))) + ".</div>") if ((so is Array or so is Dictionary or (so and so == so)) and J.t(J.gi(L_GamePhasesTown.SIEGE_PERK, k_2))) else "")) if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else "")) + "</div>") + ("<span class=\"u-tag bad\">Repair first</span>" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else ("<span class=\"u-tag\">Level 4 waits for the Throne of Ash</span>" if ((c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) and not J.t(L_GameTown2.buildReady(k_2))) else (((((((((("<button class=\"btn small primary\" data-a=\"build\" data-k=\"" + J.s(k_2)) + "\"") + ("" if (can_1 is Array or can_1 is Dictionary or (can_1 and can_1 == can_1)) else " disabled")) + ">") + ("Upgrade" if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else "Build")) + " &middot; ") + J.s(L_UiPanels.gold((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))))) + ((" + " + J.s(L_UiPanels.dust((c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))))) if J.t((c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))) else "")) + "</button>") if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else "<span class=\"u-tag ok\">Complete</span>")))) + "</div>") + J.s(bldExtra(k_2)))

static func bldExtra(k = null):
	if not J.t(L_GamePhasesTown.blRaw(k)):
		return ""
	var h = L_GameDread.upkeepLine(k)
	if J.t(J.gi(L_GameTown2.SPEC, k)):
		var _f1 = func(lv = null):
			var _t2 = (J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k) if J.t((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec"))) else (L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")))
			return (J.gi(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), lv) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _f3 = func(lv_1 = null):
			return ((("<b>" + J.s(L_GameTown2.specName(k, lv_1, J.gi(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), lv_1)))) + "</b>: ") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_1), (0.0 if J.eq(J.gi(J.gi((L_GameData.S.get("spec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spec")), k), lv_1), "a") else 1.0)), 1.0)))
		var done = J.mc_map(J.mc_filter([3.0, 5.0], _f1), _f3)
		if J.t((float(done.size()) if done is Array else J.length_(done))):
			h = (J.s(h) + (("<div class=\"u-sub b-now\">" + J.mc_join(done, " ")) + "</div>"))
			pass
		for lv_2 in J.iter(L_GameTown2.specPend(k)):
			var _f4 = func(c = null, i = null):
				return (((((((((("<button class=\"btn small\" data-a=\"spec\" data-k=\"" + J.s(k)) + "|") + J.s(lv_2)) + "|") + J.s(c)) + "\" title=\"") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), i), 1.0))) + "\">") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), i), 0.0))) + "</button>")
			var _f5 = func(x = null):
				return ((("<b>" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</b>: ") + J.s((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))))
			h = (J.s(h) + ((((((("<p class=\"q-note\">Level " + J.s(lv_2)) + ": choose a specialization. It is final for this cycle.</p><div class=\"btns\">") + J.mc_join(J.mc_map(["a", "b"], _f4), "")) + "</div>") + "<p class=\"u-sub\">") + J.mc_join(J.mc_map(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), _f5), " ")) + "</p>"))
			pass
		pass
	if ((k is String and k == "library") and (J.t(L_GameAppr.apprOpen()) or (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON)))):
		h = (J.s(h) + "<p class=\"u-sub\">Apprentices and research: <button class=\"linkbtn\" data-a=\"tab\" data-k=\"library\">the Library page</button>.</p>")
		pass
	if ((k is String and k == "library") and J.ge(L_GamePhasesTown.bl("library"), 2.0)):
		var c_1 = L_GameTown2.respecCost()
		var rd = L_GameTown2.respecReady()
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "respec")
		h = (J.s(h) + (((((((("<div class=\"btns\"><button class=\"btn small" + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"respec\"") + ("" if (((rd is Array or rd is Dictionary or (rd and rd == rd)) and J.ge(J.g(L_GameData.S, "gold"), (c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g")))) and J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c_1.get("d") if c_1 is Dictionary else J.g(c_1, "d")))) else " disabled")) + ">") + ("Confirm: every stat point comes back" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else ("Respec your stats &middot; " + (((J.s(L_UiPanels.gold((c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g")))) + " + ") + J.s(L_UiPanels.dust((c_1.get("d") if c_1 is Dictionary else J.g(c_1, "d"))))) if J.t((c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g"))) else "free the first time")))) + "</button>") + ("" if (rd is Array or rd is Dictionary or (rd and rd == rd)) else (("<span class=\"u-sub\">Once every " + J.s(L_GameTown2.RESPEC_DAYS)) + " days.</span>"))) + "</div>"))
		pass
	if (k is String and k == "embalm"):
		var L_ = ((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])
		var _f6 = func(x_1 = null, i_1 = null):
			return (((((((((((((("<div class=\"b-row\"><span>" + J.s(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "name"))) + " &middot; Lv ") + J.s(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "lvl"))) + "</span><span class=\"u-sub\">spoils in ") + J.s(J.m_max_v([0.0, (J.n(L_GameTown2.embDays(L_GamePhasesTown.bl("embalm"))) - (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day")))))]))) + " days</span><button class=\"btn small primary\" data-a=\"embraise\" data-k=\"") + J.s(i_1)) + "\"") + ("" if J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) else " disabled title=\"Your army is full\"")) + ">Raise &middot; ") + J.s(raiseChanceEmb((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c"))))) + "%</button>") + ((((("<button class=\"btn small\" data-a=\"plant\" data-k=\"" + J.s(i_1)) + "\"") + ("" if J.lt(J.length_(L_GameGarden.gardenL()), L_GameGarden.gardenPlots()) else " disabled title=\"Every plot is taken\"")) + ">Plant</button>") if J.t(L_GameGarden.gardenOpen()) else "")) + "</div>")
		h = (J.s(h) + (((((((("<p class=\"u-sub\">Kept bodies " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameTown2.embHold())) + ". Each run keeps ") + J.s(L_GameTown2.embCap())) + ".</p>") + J.mc_join(J.mc_map(L_, _f6), "")) + ("<p class=\"u-sub\"></p><button class=\"linkbtn\" data-a=\"tab\" data-k=\"garden\">The grave garden</button>" if J.t(L_GameGarden.gardenOpen()) else "")))
		pass
	if (k is String and k == "embalm"):
		h = J.add(h, psSaltBtn())
		pass
	if ((k is String and k == "workshop") and J.t(L_GameWorkshop.consOpen())):
		h = (J.s(h) + "<p class=\"u-sub\">Sew and cut: <button class=\"linkbtn\" data-a=\"tab\" data-k=\"workshop\">the Workshop page in the Army</button>.</p>")
		pass
	if (k is String and k == "yard"):
		h = J.add(h, J.add(psDrillHTML(), retireHTML()))
		pass
	if (((k is String and k == "yard") and J.t(L_GameTown2.hasSpec("yard", 5.0, "b"))) and J.t(J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))):
		var _f7 = func(m = null):
			return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk"))))) else (not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))))
		var _f8 = func(m_1 = null):
			return (((((("<button class=\"btn small\" data-a=\"yardsell\" data-k=\"" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " &middot; ") + J.s(L_UiPanels.gold(J.m_round(L_GameTown2.yardPrice(m_1))))) + "</button>")
		h = (J.s(h) + (("<p class=\"u-sub\">Grave Market: sell a Reserve minion.</p><div class=\"btns\">" + J.mc_join(J.mc_map(J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f7), _f8), "")) + "</div>"))
		pass
	if ((k is String and k == "temple") and J.t(L_GamePhyl.phylOn())):
		var conf_1 = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "shatter")
		h = (J.s(h) + (((((("<p class=\"u-sub ph-sh\">The priests can break the vessel that holds your soul: corruption goes to 0, and Death's Door is gone.</p><div class=\"btns\"><button class=\"btn small" + (" warn" if (conf_1 is Array or conf_1 is Dictionary or (conf_1 and conf_1 == conf_1)) else "")) + "\" data-a=\"phylshatter\"") + ("" if J.ge(J.g(L_GameData.S, "gold"), L_GamePhyl.PHYL_SHATTER) else " disabled title=\"Not enough gold\"")) + ">") + ("Confirm: shatter the phylactery" if (conf_1 is Array or conf_1 is Dictionary or (conf_1 and conf_1 == conf_1)) else ("Shatter the phylactery &middot; " + J.s(L_UiPanels.gold(L_GamePhyl.PHYL_SHATTER))))) + "</button></div>"))
		pass
	if ((k is String and k == "temple") and J.ge(L_GamePhasesTown.bl("temple"), 5.0)):
		h = (J.s(h) + (((("<div class=\"btns\"><button class=\"btn small\" data-a=\"callomen\"" + ("" if J.t(L_GameTown2.omenReady()) else " disabled")) + ">Call a new omen") + ("" if J.t(L_GameTown2.omenReady()) else " &middot; once a week")) + "</button></div>"))
		pass
	return h

static func apprHTML():
	if (not (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON)) or not J.t(L_GameAppr.apprOpen())):
		return ""
	var L_ = L_GameAppr.apprL()
	var c = (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))
	var why = L_GameAppr.apprRecruitWhy()
	var sel = (L_UiIcons.ui.get("apsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "apsel"))
	var h = (((("<p class=\"group-h\">Apprentices " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(J.m_max_v([L_GameAppr.apprCap(), (float(L_.size()) if L_ is Array else J.length_(L_))]))) + "</p>")
	if ((c is Array or c is Dictionary or (c and c == c)) and J.lt((float(L_.size()) if L_ is Array else J.length_(L_)), L_GameAppr.apprCap())):
		h = (J.s(h) + (((((((((((((("<div class=\"b-row ap-cand\"><span>" + J.s((c.get("n") if c is Dictionary else J.g(c, "n")))) + ", ") + J.s(J.gi(L_GameAppr.APPR_FROM, (c.get("o") if c is Dictionary else J.g(c, "o"))))) + "</span> <span class=\"u-tag\">") + J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, (c.get("t") if c is Dictionary else J.g(c, "t"))), "name"))) + "</span><button class=\"btn small primary\" data-a=\"aprec\"") + (((" disabled title=\"" + J.s(why)) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">Take as apprentice &middot; ") + J.s(L_UiPanels.gold(L_GameAppr.apprCost()))) + "</button><span class=\"u-sub\">") + J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, (c.get("t") if c is Dictionary else J.g(c, "t"))), "good"))) + " <i>") + J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, (c.get("t") if c is Dictionary else J.g(c, "t"))), "bad"))) + "</i></span></div>"))
		pass
	else:
		if ((why is Array or why is Dictionary or (why and why == why)) and not J.t((float(L_.size()) if L_ is Array else J.length_(L_)))):
			h = (J.s(h) + (("<p class=\"u-sub\">" + J.s(why)) + "</p>"))
			pass
	var _f1 = func(a = null, i = null):
		var T_ = J.gi(L_GameAppr.APPR_TEMPS, (a.get("t") if a is Dictionary else J.g(a, "t")))
		var t = (a.get("task") if a is Dictionary else J.g(a, "task"))
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("apdis" + J.s(i)))
		var odds = (((" <span class=\"u-sub\">" + J.s(J.m_round((J.n(L_GameAppr.apprOdds(a)) * 100.0)))) + "%</span>") if ((t is Array or t is Dictionary or (t and t == t)) and J.mc_includes(["farm", "climb", "hold"], (t.get("k") if t is Dictionary else J.g(t, "k")))) else (((" <span class=\"u-sub\">" + J.s(J.m_round((J.n(L_GameSpokes.spkExpOdds(a, (t.get("di") if t is Dictionary else J.g(t, "di")))) * 100.0)))) + "%</span>") if (((t is Array or t is Dictionary or (t and t == t)) and J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp")) and J.t(J.gi(L_GameData.RK, (t.get("di") if t is Dictionary else J.g(t, "di"))))) else (((" <span class=\"u-sub\">" + J.s(J.m_round((J.n(L_GameSpokes.spkApprPitOdds(a)) * 100.0)))) + "%</span>") if ((((t is Array or t is Dictionary or (t and t == t)) and J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "pit")) and J.t(L_GamePit.pitOpen())) and (L_GamePit.pitNext() != null)) else "")))
		var tname = ("Resting" if not (t is Array or t is Dictionary or (t and t == t)) else (("Farming the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (t.get("di") if t is Dictionary else J.g(t, "di"))), "name"))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") else (("Studying the " + J.s((t.get("kind") if t is Dictionary else J.g(t, "kind")))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "study") else ((("Climbing Tower floors " + J.s(L_GameAppr.apprClimbF())) + "+") if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "climb") else (("Leading an expedition to the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (t.get("di") if t is Dictionary else J.g(t, "di"))), "name"))) if (J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp") and J.t(J.gi(L_GameData.DUNGEONS, (t.get("di") if t is Dictionary else J.g(t, "di"))))) else J.gi(L_GameAppr.APPR_TASKS, (t.get("k") if t is Dictionary else J.g(t, "k"))))))))
		var _f2 = func(m = null):
			return (((((((((("<span>" + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " &middot; ") + J.s(L_GameSkillsMarket.mName(m))) + " &middot; Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "</span> <button class=\"btn tiny\" data-a=\"aptake\" data-k=\"") + J.s(i)) + "|") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" title=\"Back to you\">&times;</button>")
		var _t4 = ((((((((((((((((((((((((("<div class=\"ap-card\"><div class=\"b-row\"><span><b>" + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + "</b> <span>Lv ") + J.s((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) + "</span> <span class=\"u-tag\">") + J.s((T_.get("name") if T_ is Dictionary else J.g(T_, "name")))) + "</span>") + (((((" <span class=\"u-tag\" title=\"" + J.s(J.g(J.gi(L_GameAppr.APPR_PATH, (a.get("p") if a is Dictionary else J.g(a, "p"))), "d"))) + "\">") + J.s(J.g(J.gi(L_GameAppr.APPR_PATH, (a.get("p") if a is Dictionary else J.g(a, "p"))), "name"))) + "</span>") if J.t((a.get("p") if a is Dictionary else J.g(a, "p"))) else "")) + (" <span class=\"u-tag\">Devoted</span>" if J.t(L_GameAppr.apprDevoted(a)) else "")) + "</span><span><span class=\"u-sub\">") + J.s(tname)) + "</span>") + J.s(odds)) + "</span></div>") + "<div class=\"u-sub\">Loyalty ") + J.s((a.get("loy") if a is Dictionary else J.g(a, "loy")))) + "/100</div><div class=\"bar ap-loy\"><i class=\"fill") + (" bad" if J.lt((a.get("loy") if a is Dictionary else J.g(a, "loy")), 25.0) else "")) + "\" style=\"width:") + J.s((a.get("loy") if a is Dictionary else J.g(a, "loy")))) + "%\"></i></div>") + "<div class=\"u-sub\"><span>Their dead ") + J.s(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])))) + "/") + J.s(L_GameAppr.apprArmyMax(a))) + "</span> ")
		var _f5 = func(m_1 = null):
			return (((((((((("<span>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " &middot; ") + J.s(L_GameSkillsMarket.mName(m_1))) + " &middot; Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + "</span> <button class=\"btn tiny\" data-a=\"aptake\" data-k=\"") + J.s(i)) + "|") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\" title=\"Back to you\">&times;</button>")
		var _t6 = J.mc_join(J.mc_map(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []), _f5), " ")
		var r = ((_t4 + (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "<span>none yet</span>")) + "</div>")
		var _f7 = func(di = null):
			return [("farm|" + J.s(di)), ("Farm: " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))), ""]
		var _f10 = func(di_1 = null):
			return [("exp|" + J.s(di_1)), (((("Expedition: " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di_1), "name"))) + " &middot; ") + J.s(J.m_round((J.n(L_GameSpokes.spkExpOdds(a, di_1)) * 100.0)))) + "%"), ""]
		var _t11 = null
		if (L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON)):
			var _t12 = L_GameAppr.apprTaskWhy("crypt")
			var _t13 = L_GameAppr.apprTaskWhy("pit")
			var _f14 = func(di_2 = null):
				return [("exp|" + J.s(di_2)), (((("Expedition: " + J.s(J.g(J.gi(L_GameData.DUNGEONS, di_2), "name"))) + " &middot; ") + J.s(J.m_round((J.n(L_GameSpokes.spkExpOdds(a, di_2)) * 100.0)))) + "%"), ""]
			_t11 = J.mc_concat([["crypt", (L_GameAppr.APPR_TASKS.get("crypt") if L_GameAppr.APPR_TASKS is Dictionary else J.g(L_GameAppr.APPR_TASKS, "crypt")), (_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else ("" if J.t(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []))) else "Give them a minion first."))], ["pit", (L_GameAppr.APPR_TASKS.get("pit") if L_GameAppr.APPR_TASKS is Dictionary else J.g(L_GameAppr.APPR_TASKS, "pit")), (_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else ("" if J.t(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else []))) else "Give them a minion first."))]], (J.mc_map(L_GameSkillsMarket.raidGates(), _f14) if (J.t((a.get("p") if a is Dictionary else J.g(a, "p"))) and J.t(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])))) else []))
		else:
			_t11 = []
		var tk = J.mc_concat(J.concat_all([[["rest", "Rest", ""]], J.to_array(J.mc_map(L_GameAppr.apprFarmGates(), _f7)), [["tend", "Tend the garden", L_GameAppr.apprTaskWhy("tend")], ["hold", "Hold the walls", L_GameAppr.apprTaskWhy("hold")], ["climb", "Climb the Tower", L_GameAppr.apprTaskWhy("climb")]]]), _t11)
		var _f15 = func(_p0 = null):
			var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var on = ((not (t is Array or t is Dictionary or (t and t == t))) if (k is String and k == "rest") else (J.eq((J.s((t.get("k") if t is Dictionary else J.g(t, "k"))) + (("|" + J.s((t.get("di") if t is Dictionary else J.g(t, "di")))) if (((t.get("di") if t is Dictionary else J.g(t, "di")) != null) and (J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "farm") or J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "exp"))) else "")), k) if (t is Array or t is Dictionary or (t and t == t)) else t))
			return ((((((((((("<button class=\"btn small" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"apset\" data-k=\"") + J.s(i)) + "|") + J.s(k)) + "\"" + (" aria-pressed=\"true\"" if (on is Array or on is Dictionary or (on and on == on)) else "")) + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s(n)) + (((" &middot; " + J.s(J.m_round((J.n(L_GameAppr.apprOdds(a, {"k": "farm", "di": J.n(J.gi(J.mc_split(k, "|"), 1.0))})) * 100.0)))) + "%") if J.mc_startsWith(k, "farm") else "")) + "</button>")
		r = (J.s(r) + ((("<div class=\"btns\">" + J.s(J.add(J.mc_join(J.mc_map(tk, _f15), ""), ((((((("<button class=\"btn small" + (" primary" if ((t is Array or t is Dictionary or (t and t == t)) and J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "study")) else "")) + "\" data-a=\"apsel\" data-k=\"s") + J.s(i)) + "\"") + ("" if J.t(J.length_(L_GameAppr.apprStudyKinds())) else " disabled")) + ">Study&hellip;</button>") if J.t(L_GamePhasesTown.bl("library")) else "")))) + "") + "</div>"))
		if J.eq(sel, ("s" + J.s(i))):
			var _f16 = func(x = null, y = null):
				return (J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), x), 0.0) - J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), y), 0.0))
			var _f17 = func(k_1 = null):
				return (((((((("<button class=\"btn small\" data-a=\"apset\" data-k=\"" + J.s(i)) + "|study|") + J.s(k_1)) + "\">") + J.s(k_1)) + " &middot; ") + J.s(J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k_1), 0.0))) + " kills</button>")
			r = (J.s(r) + (("<div class=\"btns\">" + J.s(J.mc_join(J.mc_map(J.mc_slice(J.mc_sort(J.mc_slice(L_GameAppr.apprStudyKinds()), _f16), 0.0, 10.0), _f17), ""))) + "</div>"))
			pass
		var pool = J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), J.fv(L_GameAppr.apprGiveable))
		var full = J.ge(J.length_(((a.get("army") if a is Dictionary else J.g(a, "army")) if J.t((a.get("army") if a is Dictionary else J.g(a, "army"))) else [])), L_GameAppr.apprArmyMax(a))
		r = (J.s(r) + (((((((((((((((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"apsel\" data-k=\"g" + J.s(i)) + "\"") + (" disabled" if ((full is Array or full is Dictionary or (full and full == full)) or not J.t((float(pool.size()) if pool is Array else J.length_(pool)))) else "")) + ">Give a minion&hellip;</button><button class=\"btn small\" data-a=\"apgift\" data-k=\"") + J.s(i)) + "\"") + ("" if J.t(L_GameAppr.apprGiftCan(a)) else " disabled")) + " title=\"Loyalty +") + J.s(L_GameAppr.APPR_GIFT)) + ", once a day\">Gift &middot; ") + J.s(L_UiPanels.gold(L_GameAppr.apprGiftCost(a)))) + "</button><button class=\"btn small") + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"apdis\" data-k=\"") + J.s(i)) + "\">") + ((("Confirm: let " + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + " go") if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Dismiss")) + "</button></div>"))
		if (not J.t((a.get("p") if a is Dictionary else J.g(a, "p"))) and J.ge(J.bor((a.get("lvl") if a is Dictionary else J.g(a, "lvl")), 0.0), L_GameAppr.APPR_ORD_LV)):
			var w_1 = L_GameAppr.apprOrdWhy(a)
			var _f18 = func(p = null):
				return (((((((("<button class=\"btn small\" data-a=\"apord\" data-k=\"" + J.s(i)) + "|") + J.s(p)) + "\"") + (((" disabled title=\"" + J.s(w_1)) + "\"") if (w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1)) else ((" title=\"" + J.s(J.g(J.gi(L_GameAppr.APPR_PATH, p), "d"))) + "\""))) + ">") + J.s(J.g(J.gi(L_GameAppr.APPR_PATH, p), "name"))) + "</button>")
			r = (J.s(r) + (((("<div class=\"btns\"><span class=\"u-sub\">Ordain &middot; " + J.s(L_UiPanels.gold(L_GameAppr.APPR_ORD_G))) + ":</span>") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameAppr.APPR_PATH]), _f18), "")) + "</div>"))
			pass
		if (J.eq(sel, ("g" + J.s(i))) and not (full is Array or full is Dictionary or (full and full == full))):
			var _f19 = func(m_2 = null):
				return (((((((((("<button class=\"btn small\" data-a=\"apgive\" data-k=\"" + J.s(i)) + "|") + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))) + "\">") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + " &middot; ") + J.s(L_GameSkillsMarket.mName(m_2))) + " &middot; Lv ") + J.s((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")))) + "</button>")
			r = (J.s(r) + (("<div class=\"btns\">" + J.mc_join(J.mc_map(pool, _f19), "")) + "</div>"))
			pass
		if J.t(J.length_(((a.get("log") if a is Dictionary else J.g(a, "log")) if J.t((a.get("log") if a is Dictionary else J.g(a, "log"))) else []))):
			var _f20 = func(x_1 = null):
				return ((((("Day " + J.s((x_1.get("d") if x_1 is Dictionary else J.g(x_1, "d")))) + ": ") + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + " ") + J.s((x_1.get("m") if x_1 is Dictionary else J.g(x_1, "m"))))
			r = (J.s(r) + (("<div class=\"u-sub ap-log\">" + J.mc_join(J.mc_map((a.get("log") if a is Dictionary else J.g(a, "log")), _f20), "<br>")) + "</div>"))
			pass
		return (J.s(r) + "</div>")
	return (J.s(h) + J.mc_join(J.mc_map(L_, _f1), ""))

static func retireHTML():
	if not (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON)):
		return ""
	var _f1 = func(m = null):
		var _t2 = L_GameLines.lineCan(m)
		var _t3 = ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var L_ = J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f4 = func(m_1 = null):
		var k = L_GameLines.lineKind(m_1)
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("retire" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))))
		var _t6 = (((((((((((("<div class=\"b-row\"><span>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " &middot; ") + J.s(L_GameSkillsMarket.mName(m_1))) + " &middot; Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + "</span><button class=\"btn small") + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"retire\" data-k=\"") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + (("Confirm: retire " + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Retire")) + "</button><span class=\"u-sub\">")
		var _t7 = L_GameLines.lineTxt(k)
		return ((((_t6 + J.s((_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "No line yet"))) + " &rarr; ") + J.s(J.m_min_v([L_GameLines.LINE_CAP, J.add(L_GameLines.lineN(k), 2.0)]))) + "</span></div>")
	return ("<p class=\"u-sub\">Retire an Elder or older minion: it leaves for the Memorial with a headstone and counts twice in its line.</p>" + J.mc_join(J.mc_map(L_, _f4), ""))

static func raiseChanceEmb(c = null):
	L_GameTown2.EMB_RAISING = true
	var _xs1 = J.exc_save()
	var _rv2 = L_GameRuns.raiseChance(J.call_static("Object", "assign", [{}, c, ({"lvl": J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 3.0)])} if J.t(L_GameTown2.hasSpec("embalm", 5.0, "b")) else {})]))
	L_GameTown2.EMB_RAISING = false
	return _rv2

static func spiritRules():
	return (((((((((((((("A body that fails its raise leaves a spirit of its kind " + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH) * 100.0)))) + "% of the time (") + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH_ELITE) * 100.0)))) + "% an elite, always a boss), if its kind has a kit or is a boss. Spirits ride in the lantern (") + J.s(L_GameSpirit.LANTERN)) + " places, ") + J.s(J.add(L_GameSpirit.LANTERN, L_GameSpirit.LANTERN_ALT))) + " with the Altar at level ") + J.s(L_GameSpirit.LANTERN_ALT_LV)) + ") and bank here when you come home; a run that falls loses them. At the Altar a spirit binds into a piece of gear as its soul socket: the kind's kit gives the power, by slot. Its strength grows with the spirit's gate and the kind's bestiary mastery (Ledgered x1.5). Rebinding destroys the old spirit. Every three Souls you did not spend in a run bank as one Soul Essence, which empowers a socket (+") + J.s(J.m_round((J.n(L_GameSpirit.SO_EMP) * 100.0)))) + "% a step, up to +") + J.s(J.m_round(((J.n(L_GameSpirit.SO_EMP) * J.n(L_GameSpirit.SO_EMP_MAX)) * 100.0)))) + "%).")

static func spiritsHTML():
	if not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)):
		return ""
	var _f1 = func(k = null):
		return J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0)
	var ks = J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1))
	var sel = ((L_UiIcons.ui.get("spk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "spk")) if J.mc_includes(ks, (L_UiIcons.ui.get("spk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "spk"))) else null)
	var alt = J.gt(L_GamePhasesTown.bl("altar"), 0.0)
	var h = ((("<p class=\"group-h\">Spirit Ledger &middot; " + J.s(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0))) + " Soul Essence</p>") + J.s(L_UiPanels.brief("spirits", spiritRules(), "q-note")))
	if not (alt is Array or alt is Dictionary or (alt and alt == alt)):
		h = (J.s(h) + "<p class=\"q-note\">Build the Altar to bind spirits.</p>")
		pass
	if not J.t((float(ks.size()) if ks is Array else J.length_(ks))):
		h = (J.s(h) + "<p class=\"lede\">No spirits yet. Failed raises leave them.</p>")
		pass
	else:
		var _f2 = func(k_1 = null):
			var p = L_GameSpirit.spiritParse(k_1)
			return (((((((((((("<button class=\"btn small" + (" primary" if J.eq(k_1, sel) else "")) + "\" data-a=\"spk\" data-k=\"") + J.s(k_1)) + "\" aria-pressed=\"") + J.s(J.eq(k_1, sel))) + "\">") + J.s((p.get("n") if p is Dictionary else J.g(p, "n")))) + " (") + J.s(J.gi(L_GameData.RANKS, (p.get("t") if p is Dictionary else J.g(p, "t"))))) + ") &times;") + J.s(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_1))) + "</button>")
		h = (J.s(h) + (("<div class=\"chips\">" + J.mc_join(J.mc_map(ks, _f2), "")) + "</div>"))
		pass
	if (sel is Array or sel is Dictionary or (sel and sel == sel)):
		var p_1 = L_GameSpirit.spiritParse(sel)
		var _f3 = func(sl = null):
			var _t5 = (("<b>" + J.s(J.gi(L_GameData.SLOTS, sl))) + "</b>: ")
			var _t6 = L_UiHero.soPowTxt((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")), sl, (p_1.get("t") if p_1 is Dictionary else J.g(p_1, "t")))
			return (_t5 + J.s((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "no power")))
		h = (J.s(h) + (((((("<div class=\"q-note\">" + J.s((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")))) + ": ") + J.s(L_UiHero.soKitName((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n"))))) + ". ") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f3), " &middot; ")) + "</div>"))
		var ww = L_GameSpirit.wispWhy(sel)
		var K = L_GameSpirit.spellKit(sel)
		h = (J.s(h) + (((((((((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"spslot\" data-k=\"" + J.s(sel)) + "\"") + (" disabled" if J.ge(J.length_(L_GameSpirit.spellsL()), L_GameSpirit.SPELL_MAX) else "")) + " title=\"") + J.s((J.g(J.gi(L_GameSpirit.SPELL, K), "d") if (K is Array or K is Dictionary or (K and K == K)) else ""))) + "\">Slot as a spell (") + J.s(J.length_(L_GameSpirit.spellsL()))) + "/") + J.s(L_GameSpirit.SPELL_MAX)) + ")</button>") + ("" if J.t(L_GameSpirit.spiritBoss((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")))) else (((((((("<button class=\"btn small\" data-a=\"wisp\" data-k=\"" + J.s(sel)) + "\"") + (((" disabled title=\"" + J.s(ww)) + "\"") if (ww is Array or ww is Dictionary or (ww and ww == ww)) else "")) + ">Free as a wisp (") + J.s(J.gi(L_GameSpirit.WISP_TXT, J.gi(L_GameSpirit.WISP_OF, J.gi(L_GameKits.KIT_OF, (p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n"))))))) + ") &middot; ") + J.s(L_GameSpirit.WISP_ESS)) + " essence</button>"))) + "</div>"))
		var _f7 = func(sl_1 = null):
			return J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)
		var _f8 = func(it = null):
			return (J.mc_includes(L_GameData.GEAR_SLOTS, J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")) if J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))) else J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))
		var gear = J.mc_concat(J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f7), J.builtin("Boolean")), J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f8))
		var _f9 = func(it_1 = null):
			var why = L_GameSpirit.soBindWhy(sel, it_1)
			var _f10 = func(sl_2 = null):
				return J.eq(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2), it_1)
			var worn = J.mc_some(L_GameData.GEAR_SLOTS, _f10)
			return (((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "name"))) + (" <span class=\"u-tag\">worn</span>" if (worn is Array or worn is Dictionary or (worn and worn == worn)) else "")) + "</h4><div class=\"u-sub\">") + J.s(J.gi(L_GameData.SLOTS, J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "slot")))) + (((" &middot; holds " + J.s(J.g((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so")), "n"))) + "'s spirit (rebinding destroys it)") if J.t((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so"))) else "")) + "</div></div><button class=\"btn small") + ("" if (why is Array or why is Dictionary or (why and why == why)) else " primary")) + "\" data-a=\"sobind\" data-k=\"") + J.s(sel)) + "|") + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\"") + (((" disabled title=\"" + J.s(why)) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">Bind</button></div>")
		h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(gear, _f9), "")) + "</div>"))
		pass
	if J.t(J.length_(L_GameSpirit.spellsL())):
		var _f11 = func(k_2 = null, i = null):
			var K_1 = L_GameSpirit.spellKit(k_2)
			var p_2 = L_GameSpirit.spiritParse(k_2)
			return (((((((("<div class=\"tt-row\"><div><h4>" + J.s((p_2.get("n") if p_2 is Dictionary else J.g(p_2, "n")))) + " (") + J.s(J.gi(L_GameData.RANKS, (p_2.get("t") if p_2 is Dictionary else J.g(p_2, "t"))))) + ")</h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GameSpirit.SPELL, K_1), "d"))) + "</div></div><button class=\"btn small\" data-a=\"spun\" data-k=\"") + J.s(i)) + "\">Unslot</button></div>")
		h = (J.s(h) + (((((("<p class=\"group-h\">Spirit spells &middot; " + J.s(J.length_(L_GameSpirit.spellsL()))) + "/") + J.s(L_GameSpirit.SPELL_MAX)) + "</p><div class=\"items\">") + J.mc_join(J.mc_map(L_GameSpirit.spellsL(), _f11), "")) + "</div>"))
		pass
	if J.t((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps"))):
		var _f12 = func(x = null):
			return L_GameSpirit.wispB(x)
		var _f13 = func(x_1 = null):
			return J.mc_replace(J.gi(L_GameSpirit.WISP_TXT, x_1), "1%", (J.s(L_GameSpirit.wispB(x_1)) + "%"))
		h = (J.s(h) + (((((("<p class=\"group-h\">Wisps &middot; " + J.s(L_GameSpirit.wispN())) + "/") + J.s(L_GameSpirit.WISP_MAX)) + "</p><p class=\"q-note\">") + J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameSpirit.WISP_TXT]), _f12), _f13), " &middot; ")) + "</p>"))
		pass
	var bc = L_GameSpirit.bossCallable()
	if J.t((float(bc.size()) if bc is Array else J.length_(bc))):
		var _f14 = func(n = null):
			return (((((("<button class=\"btn small\" data-a=\"bcall\" data-k=\"" + J.s(n)) + "\"") + (" disabled" if J.t(L_GameSpirit.bossCallWhy(n)) else "")) + ">") + J.s(n)) + "</button>")
		h = (J.s(h) + (((("<p class=\"group-h\">Call a boss back &middot; " + J.s(L_GameSpirit.BOSS_CALL)) + " essence</p><div class=\"chips\">") + J.mc_join(J.mc_map(bc, _f14), "")) + "</div>"))
		pass
	var _f15 = func(sl_3 = null):
		return J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3)
	var _f16 = func(it_2 = null):
		return ((it_2.get("so") if it_2 is Dictionary else J.g(it_2, "so")) if (it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) else it_2)
	var _f17 = func(it_3 = null):
		return (it_3.get("so") if it_3 is Dictionary else J.g(it_3, "so"))
	var so = J.mc_concat(J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f15), _f16), J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f17))
	if J.t((float(so.size()) if so is Array else J.length_(so))):
		var _f18 = func(it_4 = null):
			var c = L_GameSpirit.soEmpCost(it_4)
			return (((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "name"))) + "</h4><div class=\"u-sub\">") + J.s(L_UiHero.soLineHTML(it_4))) + "</div></div>") + ("<span class=\"u-tag ok\">Fully empowered</span>" if (c == null) else (((((("<button class=\"btn small\" data-a=\"soemp\" data-k=\"" + J.s((it_4.get("u") if it_4 is Dictionary else J.g(it_4, "u")))) + "\"") + (" disabled" if J.lt(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), c) else "")) + ">Empower &middot; ") + J.s(c)) + " essence</button>"))) + "</div>")
		h = (J.s(h) + (("<p class=\"group-h\">Soul sockets</p><div class=\"items\">" + J.mc_join(J.mc_map(so, _f18), "")) + "</div>"))
		pass
	return h

static func marketHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var stock = L_GameSkillsMarket.shopStock()
	var _f1 = func(a = null, b = null):
		var _t2 = (J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "value")) - J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "value")))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.mc_localeCompare(J.g(J.gi(L_GameSkillsMarket.TROPHY, a), "name"), J.g(J.gi(L_GameSkillsMarket.TROPHY, b), "name")))
	var tk = J.mc_sort(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f1)
	var _f3 = func(a_1 = null, k = null):
		return J.add(a_1, (J.n(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) * J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "value"))))
	var tTotal = J.mc_reduce(tk, _f3, 0.0)
	var bagFull = J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())
	var h = ((("<section class=\"win\" aria-labelledby=\"h-mk\"><h2 class=\"win-h\" id=\"h-mk\">Bone Market</h2><h3 class=\"win-title\">You have " + J.s(L_UiPanels.gold(J.g(L_GameData.S, "gold")))) + "</h3>") + J.s(L_UiPanels.brief("market", "The dead pay well for what the living leave behind. Sell trophies and spare gear here, and buy supplies before you go down. The merchant's wares change every dawn.", "lede")))
	if (J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) and J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "mk"))):
		h = (J.s(h) + (((("<div class=\"note " + J.s((J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c") if J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c")) else ""))) + "\"><i>Market</i><span>") + J.s(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))) + "</span></div>"))
		pass
	var _f4 = func(x = null):
		return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), (L_UiIcons.ui.get("mk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mk")))
	var sec = ((L_UiIcons.ui.get("mk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mk")) if J.mc_some(L_UiPanels.MK_SECS, _f4) else "buy")
	var _f5 = func(x_1 = null):
		var _t6 = ((not J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), "brew")) if J.t((not J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), "brew"))) else L_GameBrew.brewOpen())
		return (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else (sec is String and sec == "brew"))
	var _f7 = func(x_2 = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq((x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)), sec) else "")) + "\" role=\"tab\" data-a=\"mk\" data-k=\"") + J.s((x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)))) + "\" aria-selected=\"") + J.s(J.eq((x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)), sec))) + "\">") + J.s((x_2[1] if x_2 is Array and x_2.size() > 1 else J.gi(x_2, 1.0)))) + "</button>")
	h = (J.s(h) + (("<div class=\"chips sub-nav\" role=\"tablist\">" + J.mc_join(J.mc_map(J.mc_filter(L_UiPanels.MK_SECS, _f5), _f7), "")) + "</div>"))
	if (sec is String and sec == "buy"):
		var _f8 = func(k_1 = null):
			var p = J.gi(L_GameSkillsMarket.POTIONS, k_1)
			var c = J.mcall(p, "price", [])
			var full = J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1), L_GameBrew.beltMax())
			return ((((((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s((p.get("name") if p is Dictionary else J.g(p, "name")))) + " <span class=\"u-tag\">") + J.s(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1))) + "/") + J.s(L_GameBrew.beltMax())) + "</span></h4><div class=\"u-sub\">") + J.s((p.get("desc") if p is Dictionary else J.g(p, "desc")))) + " Key ") + J.s((p.get("key") if p is Dictionary else J.g(p, "key")))) + " in battle.</div></div>") + "<button class=\"btn small primary\" data-a=\"buypot\" data-k=\"") + J.s(k_1)) + "\"") + (" disabled" if ((full is Array or full is Dictionary or (full and full == full)) or J.lt(J.g(L_GameData.S, "gold"), c)) else "")) + ">") + ("Belt full" if (full is Array or full is Dictionary or (full and full == full)) else ("Buy &middot; " + J.s(L_UiPanels.gold(c))))) + "</button></div>")
		h = (J.s(h) + (((("<p class=\"group-h\">Supplies &middot; carry up to " + J.s(L_GameBrew.beltMax())) + " of each</p><div class=\"items\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS]), _f8), "")) + "</div>"))
		var _f9 = func(s = null, i = null):
			var d = J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id")))
			var c_1 = L_GameSkillsMarket.shopPrice(d)
			return L_UiPanels.itemCard({"id": (s.get("id") if s is Dictionary else J.g(s, "id")), "ro": (s.get("ro") if s is Dictionary else J.g(s, "ro")), "u": ((-1.0) - J.n(i))}, ("<span class=\"u-tag\">Sold</span>" if J.t((s.get("sold") if s is Dictionary else J.g(s, "sold"))) else (((((("<button class=\"btn small primary\" data-a=\"buyitem\" data-k=\"" + J.s(i)) + "\"") + (" disabled" if (J.lt(J.g(L_GameData.S, "gold"), c_1) or (bagFull is Array or bagFull is Dictionary or (bagFull and bagFull == bagFull))) else "")) + ">Buy &middot; ") + J.s(L_UiPanels.gold(c_1))) + "</button>")), (not J.t((s.get("sold") if s is Dictionary else J.g(s, "sold")))))
		h = (J.s(h) + (((((("<p class=\"group-h\">Merchant's wares &middot; day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "</p>") + ("<p class=\"q-note bad\">Your bag is full. Sell or discard something first.</p>" if (bagFull is Array or bagFull is Dictionary or (bagFull and bagFull == bagFull)) else "")) + "<div class=\"items\">") + J.mc_join(J.mc_map(stock, _f9), "")) + "</div>"))
		var c_2 = L_GameRuns.saltPrice()
		var full_1 = J.ge((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), L_GameRuns.SALT_MAX)
		h = (J.s(h) + ((((((((((((("<div class=\"items\" style=\"margin-top:8px\"><div class=\"tt-row\"><div><h4>Grave Salts <span class=\"u-tag\">" + J.s((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")))) + "/") + J.s(L_GameRuns.SALT_MAX)) + "</span></h4><div class=\"u-sub\">Sprinkle on a body before raising it: +") + J.s(L_GameRuns.saltAdd())) + "% raise chance for that attempt. Worth it on bosses and elites.</div></div>") + "<button class=\"btn small primary\" data-a=\"buysalt\"") + (" disabled" if ((full_1 is Array or full_1 is Dictionary or (full_1 and full_1 == full_1)) or J.lt(J.g(L_GameData.S, "gold"), c_2)) else "")) + ">") + ("Pouch full" if (full_1 is Array or full_1 is Dictionary or (full_1 and full_1 == full_1)) else ("Buy &middot; " + J.s(L_UiPanels.gold(c_2))))) + "</button>") + ("" if (full_1 is Array or full_1 is Dictionary or (full_1 and full_1 == full_1)) else (("<button class=\"btn small\" data-a=\"buysaltmax\"" + (((((" title=\"Buy " + J.s(L_GameSkillsMarket.saltMaxN())) + " for ") + J.s((J.n(L_GameSkillsMarket.saltMaxN()) * J.n(c_2)))) + " gold\"") if J.t(L_GameSkillsMarket.saltMaxN()) else " disabled")) + ">Buy max</button>"))) + "</div></div>"))
		pass
	if (sec is String and sec == "forge"):
		var _f10 = func(_D_ = null, i_1 = null):
			return i_1
		var _f11 = func(i_2 = null):
			return J.gt(L_GameSkillsMarket.forgePoints(i_2), 0.0)
		var fg = J.mc_filter(J.mc_map(L_GameData.DUNGEONS, _f10), _f11)
		h = (J.s(h) + ("<p class=\"group-h\">Trophy forge</p>" + J.s(L_UiPanels.brief("forge", (((("" + J.s(L_GameSkillsMarket.FORGE_N)) + " trophies from one gate (a boss heart counts as 5) and a little gold forge that gate's gear in the slot you pick. One in five comes out a masterwork from the next gate. Or brew a potion from any ") + J.s(L_GameSkillsMarket.BREW_N)) + " trophies."), "q-note"))))
		if J.t((float(fg.size()) if fg is Array else J.length_(fg))):
			var _f12 = func(i_3 = null):
				var pts = L_GameSkillsMarket.forgePoints(i_3)
				var _t13 = (J.ge(J.g(L_GameData.S, "gold"), L_GameSkillsMarket.forgeGold(i_3)) if J.t(J.ge(pts, L_GameSkillsMarket.FORGE_N)) else J.ge(pts, L_GameSkillsMarket.FORGE_N))
				var ok = ((not (bagFull is Array or bagFull is Dictionary or (bagFull and bagFull == bagFull))) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13)
				var _f14 = func(sl = null):
					return (((((((((("<button class=\"btn small" + (" primary" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else "")) + "\" data-a=\"forge\" data-k=\"") + J.s(i_3)) + "|") + J.s(sl)) + "\"") + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else " disabled")) + ">") + J.s(J.gi(L_GameData.SLOTS, sl))) + "</button>")
				return ((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.DUNGEONS, i_3), "name"))) + " forge <span class=\"u-tag\">") + J.s(J.m_min_v([pts, 99.0]))) + "/") + J.s(L_GameSkillsMarket.FORGE_N)) + " trophies</span></h4><div class=\"u-sub\">") + J.s(J.gi(L_GameData.TIERS, J.gi(L_GameData.SET_TIER, i_3)))) + " gear &middot; costs ") + J.s(L_UiPanels.gold(L_GameSkillsMarket.forgeGold(i_3)))) + "</div></div>") + "<div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f14), "")) + "</div></div>")
			h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(fg, _f12), "")) + "</div>"))
			pass
		var n = L_GameForge.towerTrophies()
		var _t15 = (J.ge(J.g(L_GameData.S, "gold"), L_GameForge.TW_FORGE_GOLD) if J.t(J.ge(n, L_GameForge.TW_FORGE_N)) else J.ge(n, L_GameForge.TW_FORGE_N))
		var ok_1 = ((not (bagFull is Array or bagFull is Dictionary or (bagFull and bagFull == bagFull))) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)
		if (n is Array or n is Dictionary or (n and n == n)):
			var _f16 = func(sl_1 = null):
				return (((((((("<button class=\"btn small" + (" primary" if (ok_1 is Array or ok_1 is Dictionary or (ok_1 and ok_1 == ok_1)) else "")) + "\" data-a=\"twforge\" data-k=\"") + J.s(sl_1)) + "\"") + ("" if (ok_1 is Array or ok_1 is Dictionary or (ok_1 and ok_1 == ok_1)) else " disabled")) + ">") + J.s(J.gi(L_GameData.SLOTS, sl_1))) + "</button>")
			h = (J.s(h) + (((((((((("<div class=\"items\"><div class=\"tt-row\"><div><h4>Hell Tower forge <span class=\"u-tag\">" + J.s(J.m_min_v([n, 99.0]))) + "/") + J.s(L_GameForge.TW_FORGE_N)) + " Tower trophies</span></h4><div class=\"u-sub\">Throne of Ash gear, ") + J.s(J.m_round((J.n(L_GameForge.TW_EXTRA) * 100.0)))) + "% with an extra line &middot; costs ") + J.s(L_UiPanels.gold(L_GameForge.TW_FORGE_GOLD))) + "</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f16), "")) + "</div></div></div>"))
			pass
		h = (J.s(h) + "<p class=\"q-note\">Hearts, abyssal and Delver pieces are forged at <button class=\"linkbtn\" data-a=\"tab\" data-k=\"hforge\">the Heartforge</button>.</p>")
		var _f17 = func(a_2 = null, b_1 = null):
			return J.add(a_2, b_1)
		var n_1 = J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f17, 0.0)
		var _f18 = func(k_2 = null):
			return (((((((("<button class=\"btn small\" data-a=\"brew\" data-k=\"" + J.s(k_2)) + "\"") + (" disabled" if (J.lt(n_1, L_GameSkillsMarket.BREW_N) or J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_2), L_GameBrew.beltMax())) else "")) + ">Brew ") + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_2), "name"))) + " &middot; ") + J.s(L_GameSkillsMarket.BREW_N)) + " trophies</button>")
		h = (J.s(h) + (("<div class=\"btns\">" + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS]), _f18), "")) + "</div>"))
		pass
	if (sec is String and sec == "spirits"):
		h = J.add(h, spiritsHTML())
		pass
	if (sec is String and sec == "altar"):
		h = (J.s(h) + ("<p class=\"group-h\">Bone Altar</p>" + J.s(L_UiPanels.brief("altar", "Pour gold on the altar to raise a minion one level at once. Minions still stop at your level + 2. A minion more than " + J.s(L_GameSkillsMarket.ALTAR_FAR) + " levels under you rises at half price.", "q-note"))))
		var _f19 = func(m = null):
			var capped = J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 2.0))
			var c_3 = L_GameSkillsMarket.empowerCost(m)
			return ((((((((((((((((((((("<div class=\"tt-row trow\">" + J.s(L_UiIcons.ico(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), m))) + "<div><h4>") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " <span class=\"dim\" style=\"font-size:13px\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + "</span></h4><div class=\"u-sub\">Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + " &middot; ") + J.s(L_UiIcons.sgl("atk", "ATK"))) + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + " &middot; ") + J.s(L_UiIcons.sgl("hp", "HP"))) + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + "</div></div>") + "<button class=\"btn small primary\" data-a=\"empower\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\"") + (" disabled" if ((capped is Array or capped is Dictionary or (capped and capped == capped)) or J.lt(J.g(L_GameData.S, "gold"), c_3)) else "")) + ">") + ("At the cap" if (capped is Array or capped is Dictionary or (capped and capped == capped)) else ("Empower &middot; " + J.s(L_UiPanels.gold(c_3))))) + "</button></div>")
		h = (J.s(h) + ((("<div class=\"items\">" + J.mc_join(J.mc_map(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f19), "")) + "</div>") if J.t((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))) else "<p class=\"lede\">No minions yet. Raise the dead first.</p>"))
		var lv = ((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv")) if J.t((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv"))) else 0.0)
		var c_4 = J.gi(L_GameData.BAG_COST, lv)
		h = (J.s(h) + (((((("<p class=\"group-h\">Bag</p><div class=\"items\"><div class=\"tt-row\"><div><h4>Larger bag <span class=\"u-tag\">" + J.s(L_GameData.bagMax())) + " slots</span></h4><div class=\"u-sub\">") + ((((((("Stitch in " + J.s(L_GameData.BAG_STEP)) + " more slots. Upgrade ") + J.s(J.add(lv, 1.0))) + " of ") + J.s((float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST)))) + ".") if (c_4 != null) else "Your bag cannot grow any larger.")) + "</div></div>") + ((((("<button class=\"btn small primary\" data-a=\"buybag\"" + (" disabled" if J.lt(J.g(L_GameData.S, "gold"), c_4) else "")) + ">Upgrade &middot; ") + J.s(L_UiPanels.gold(c_4))) + "</button>") if (c_4 != null) else "<span class=\"u-tag ok\">Maxed</span>")) + "</div></div>"))
		pass
	if (sec is String and sec == "sell"):
		h = (J.s(h) + (("<p class=\"group-h\">Trophy pouch &middot; worth " + J.s(L_UiPanels.gold(tTotal))) + "</p>"))
		if J.t((float(tk.size()) if tk is Array else J.length_(tk))):
			var _f20 = func(k_3 = null):
				var t = J.gi(L_GameSkillsMarket.TROPHY, k_3)
				var n_2 = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_3)
				return ((((((((((((("<div class=\"tt-row trow\">" + J.s(L_UiIcons.ico((t.get("ico") if t is Dictionary else J.g(t, "ico")), (t.get("rankI") if t is Dictionary else J.g(t, "rankI")), {"boss": J.mc_startsWith(k_3, "b:")}))) + "<div><h4>") + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " <span class=\"u-tag\">&times;") + J.s(n_2)) + "</span></h4><div class=\"u-sub\">") + J.s(L_UiPanels.gold((t.get("value") if t is Dictionary else J.g(t, "value"))))) + " each</div></div>") + "<div class=\"btns\" style=\"margin:0\"><button class=\"btn small\" data-a=\"selltro\" data-k=\"") + J.s(k_3)) + "\">Sell 1</button>") + ((((("<button class=\"btn small primary\" data-a=\"selltroall\" data-k=\"" + J.s(k_3)) + "\">Sell all &middot; ") + J.s(L_UiPanels.gold((J.n(n_2) * J.n((t.get("value") if t is Dictionary else J.g(t, "value"))))))) + "</button>") if J.gt(n_2, 1.0) else "")) + "</div></div>")
			h = (J.s(h) + ((((("<div class=\"items\">" + J.mc_join(J.mc_map(tk, _f20), "")) + "</div>") + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"sellalltro\">Sell every trophy &middot; ") + J.s(L_UiPanels.gold(tTotal))) + "</button></div>"))
			pass
		else:
			h = (J.s(h) + "<p class=\"lede\">Empty. Enemies drop trophies when they fall; win the room to keep them.</p>")
			pass
		var _f21 = func(a_3 = null, b_2 = null):
			var _t22 = (J.n(J.g(J.gi(L_GameData.ITEM, (a_3.get("id") if a_3 is Dictionary else J.g(a_3, "id"))), "tier")) - J.n(J.g(J.gi(L_GameData.ITEM, (b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id"))), "tier")))
			return (_t22 if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else J.mc_localeCompare(J.g(J.gi(L_GameData.ITEM, (a_3.get("id") if a_3 is Dictionary else J.g(a_3, "id"))), "name"), J.g(J.gi(L_GameData.ITEM, (b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id"))), "name")))
		var sellable = J.mc_sort(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), _f21)
		h = (J.s(h) + ((((("<p class=\"group-h\">Sell gear from your bag &middot; " + J.s(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))))) + "/") + J.s(L_GameData.bagMax())) + "</p>") + (((("<div class=\"btns\">" + J.s(L_UiHero.junkHTML())) + J.s(L_UiHero.tierBulkHTML("sell"))) + "</div>") if (J.t(L_UiHero.junkHTML()) or J.t(L_UiHero.tierBulkHTML("sell"))) else "")))
		var _f23 = func(it = null):
			var d_1 = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
			return L_UiPanels.itemCard(it, ("<span class=\"u-tag\">Cannot be sold</span>" if J.t((d_1.get("uq") if d_1 is Dictionary else J.g(d_1, "uq"))) else ("<span class=\"u-tag\">Locked</span>" if J.t((it.get("lk") if it is Dictionary else J.g(it, "lk"))) else (((("<button class=\"btn small\" data-a=\"sellitem\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\">") + ("Confirm" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("si" + J.s((it.get("u") if it is Dictionary else J.g(it, "u"))))) else ("Sell &middot; " + J.s(L_UiPanels.gold(L_GameSkillsMarket.sellValue(it)))))) + "</button>"))))
		h = (J.s(h) + ((("<div class=\"items\">" + J.mc_join(J.mc_map(sellable, _f23), "")) + "</div>") if J.t((float(sellable.size()) if sellable is Array else J.length_(sellable))) else "<p class=\"lede\">Nothing in your bag. Equipped gear is not for sale; unequip it first.</p>"))
		pass
	return (J.s(h) + "</section>")

static func boardRowHTML(c = null):
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var cls = (" claimed" if J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))) else (" ready" if J.t((c.get("can") if c is Dictionary else J.g(c, "can"))) else (" done" if J.t((c.get("done") if c is Dictionary else J.g(c, "done"))) else "")))
	var _O = (L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))
	var btn = ""
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "ledger"):
		if J.t((c.get("can") if c is Dictionary else J.g(c, "can"))):
			btn = (((("<button class=\"btn small" + (" warn" if J.t((c.get("red") if c is Dictionary else J.g(c, "red"))) else "")) + "\" data-a=\"ord\" data-k=\"") + J.s((c.get("i") if c is Dictionary else J.g(c, "i")))) + "\">Take</button>")
			pass
		else:
			if (((J.t((c.get("picked") if c is Dictionary else J.g(c, "picked"))) and not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))) and J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "watch")) and (town is Array or town is Dictionary or (town and town == town))):
				btn = (("<button class=\"btn small primary\" data-a=\"standwatch\"" + (" disabled" if J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0) else "")) + ">Stand watch</button>")
				pass
		pass
	else:
		if (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") and J.t((c.get("can") if c is Dictionary else J.g(c, "can")))):
			var b = J.gi(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), (c.get("i") if c is Dictionary else J.g(c, "i")))
			btn = (((("<button class=\"btn small primary\" data-a=\"claimb\" data-k=\"" + J.s((c.get("i") if c is Dictionary else J.g(c, "i")))) + "\"") + (" disabled title=\"Your bag is full\"" if (J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "gear")) and J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())) else "")) + ">Claim</button>")
			pass
		else:
			if (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market") and J.t((c.get("can") if c is Dictionary else J.g(c, "can")))):
				btn = (("<button class=\"btn small primary\" data-a=\"comm\" data-k=\"" + J.s((c.get("i") if c is Dictionary else J.g(c, "i")))) + "\">Fill</button>")
				pass
	var prog = ((((("<span class=\"num\">" + J.s(J.m_min_v([(c.get("got") if c is Dictionary else J.g(c, "got")), (c.get("n") if c is Dictionary else J.g(c, "n"))]))) + "/") + J.s((c.get("n") if c is Dictionary else J.g(c, "n")))) + "</span>") if J.gt((c.get("n") if c is Dictionary else J.g(c, "n")), 1.0) else (("<span class=\"num\">" + ("done" if J.t((c.get("done") if c is Dictionary else J.g(c, "done"))) else ("in hand" if J.t((c.get("picked") if c is Dictionary else J.g(c, "picked"))) else ""))) + "</span>"))
	return (((((((((((((((("<div class=\"b-row bd-row" + J.s(cls)) + (" bd-red" if J.t((c.get("red") if c is Dictionary else J.g(c, "red"))) else "")) + "\"><span><span class=\"bd-src\">") + J.s(L_GameBoard.bdSrcName((c.get("src") if c is Dictionary else J.g(c, "src"))))) + "</span> ") + J.s((c.get("ask") if c is Dictionary else J.g(c, "ask")))) + (" <span class=\"u-tag bd-bonus\" title=\"Today's order pays this one again\">&#9670; bonus</span>" if J.t((c.get("bonus") if c is Dictionary else J.g(c, "bonus"))) else "")) + (((((" <span class=\"u-tag bd-link\" title=\"One run in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (c.get("link") if c is Dictionary else J.g(c, "link"))), "name"))) + " serves both\">&#8734; ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (c.get("link") if c is Dictionary else J.g(c, "link"))), "name"))) + "</span>") if ((c.get("link") if c is Dictionary else J.g(c, "link")) != null) else "")) + (" <span class=\"u-tag\">an apprentice works it</span>" if J.t((c.get("ap") if c is Dictionary else J.g(c, "ap"))) else "")) + "</span>") + J.s(prog)) + "<span class=\"u-sub\">") + (("Fulfilled." if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "ledger") else ("Claimed." if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") else "Done.")) if J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))) else ((((("<span>" + J.s(L_UiPanels.bdDue(c))) + "</span> &middot; <span>Pays ") + J.s(bdPayHTML(c))) + "</span>") + (((" &middot; <span>" + ("and half its gold again today" if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") else (("and dread -" + J.s(L_GameDread.DREAD_TITHE)) + " again today"))) + "</span>") if J.t((c.get("bonus") if c is Dictionary else J.g(c, "bonus"))) else "")))) + "</span>") + J.s(btn)) + "</div>")

static func boardHTML():
	if not J.t(L_GamePhasesTown.townOpen()):
		return L_UiPanels.questHTML()
	var L_ = L_GameBoard.boardList()
	var f = ((L_UiIcons.ui.get("bf") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bf")) if J.t((L_UiIcons.ui.get("bf") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bf"))) else "all")
	var _f1 = func(c = null):
		return L_GameBoard.bdIn(c, f)
	var _f2 = func(a = null, b = null):
		return ((J.n((b.get("can") if b is Dictionary else J.g(b, "can"))) - J.n((a.get("can") if a is Dictionary else J.g(a, "can")))) if J.t((J.n((b.get("can") if b is Dictionary else J.g(b, "can"))) - J.n((a.get("can") if a is Dictionary else J.g(a, "can"))))) else (J.n((a.get("claimed") if a is Dictionary else J.g(a, "claimed"))) - J.n((b.get("claimed") if b is Dictionary else J.g(b, "claimed")))))
	var show = J.mc_sort(J.mc_filter(L_, _f1), _f2)
	var _f3 = func(c_1 = null):
		return (c_1.get("can") if c_1 is Dictionary else J.g(c_1, "can"))
	var ready = J.length_(J.mc_filter(L_, _f3))
	var h = (((((((("<section class=\"win board" + J.s(L_Scenes.foldCls("quest"))) + "\" aria-labelledby=\"h-quest\"><h2 class=\"win-h\" id=\"h-quest\">The Board &middot; Day ") + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "<span class=\"fold-sum\">") + ((J.s(ready) + " ready") if (ready is Array or ready is Dictionary or (ready and ready == ready)) else (J.s(J.length_(J.mc_filter(L_, J.fv(L_GameBoard.bdOpen)))) + " open"))) + "</span>") + J.mc_replace(L_Scenes.foldBtn("quest"), "Daily quest", "The Board")) + "</h2>")
	var _f4 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var t = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var _f5 = func(c_2 = null):
			var _t6 = L_GameBoard.bdIn(c_2, k)
			return (L_GameBoard.bdOpen(c_2) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		return (((((((((("<button class=\"btn small" + (" primary" if J.eq(f, k) else "")) + "\" role=\"tab\" data-a=\"bfilter\" data-k=\"") + J.s(k)) + "\" aria-selected=\"") + J.s(J.eq(f, k))) + "\">") + J.s(t)) + " &middot; ") + J.s(J.length_(J.mc_filter(L_, _f5)))) + "</button>")
	h = (J.s(h) + (("<div class=\"chips bd-f\" role=\"tablist\">" + J.mc_join(J.mc_map(L_UiPanels.BD_F, _f4), "")) + "</div>"))
	if (not J.t(L_GameDread.ordersOn()) and J.t(L_GameBoard.bdIn({"src": "ledger"}, f))):
		var q = (L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest"))
		var done = L_GamePlayer.questDone()
		h = (J.s(h) + (((((((((((((((((("<div class=\"b-row bd-row" + (" claimed" if J.t((q.get("claimed") if q is Dictionary else J.g(q, "claimed"))) else (" ready" if (done is Array or done is Dictionary or (done and done == done)) else ""))) + "\"><span><span class=\"bd-src\">The Ledger</span> Daily quest: Defeat foes ") + J.s(J.m_min_v([(q.get("kills") if q is Dictionary else J.g(q, "kills")), (L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills"))]))) + "/") + J.s((L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills")))) + " &middot; Clear rooms ") + J.s(J.m_min_v([(q.get("rooms") if q is Dictionary else J.g(q, "rooms")), (L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms"))]))) + "/") + J.s((L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms")))) + " &middot; Clear a dungeon ") + J.s(J.m_min_v([(q.get("clears") if q is Dictionary else J.g(q, "clears")), (L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears"))]))) + "/") + J.s((L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears")))) + "</span><span class=\"num\"></span><span class=\"u-sub\">today &middot; Pays +") + J.s(L_GameData.QUEST_PTS)) + " stat point and XP</span>") + ("<button class=\"btn small primary\" data-a=\"claim\">Claim</button>" if (not J.t((q.get("claimed") if q is Dictionary else J.g(q, "claimed"))) and (done is Array or done is Dictionary or (done and done == done))) else "")) + "</div>"))
		pass
	var _t7 = J.mc_join(J.mc_map(show, J.fv(boardRowHTML)), "")
	h = J.add(h, (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "<p class=\"q-note\">Nothing on the Board here.</p>"))
	var O = L_GameDread.orders()
	if ((O is Array or O is Dictionary or (O and O == O)) and J.t(L_GameBoard.bdIn({"src": "ledger"}, f))):
		h = (J.s(h) + ("<p class=\"q-note ok\">Today's order is fulfilled.</p>" if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else ("" if J.ge((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0) else (("<p class=\"q-note\">" + ("Take one Ledger order for today. Only a Hunt pays a stat point." if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else "Orders are taken in town.")) + "</p>"))))
		pass
	if ((f is String and f == "all") or (f is String and f == "open")):
		h = J.add(h, apprBoardLine())
		pass
	return (J.s(J.add(h, L_UiPanels.brief("board", (("One Board for every contract. The Ledger posts three orders at dawn (take one; they lapse at dawn). The town banks up to " + J.s(L_GamePhasesTown.BOUNTY_N)) + " bounties that never expire. The market posts three commissions a week and each village one favor, both lapsing when the week ends. Before a siege the Inquisition posts a contract for that night. A link mark shows two contracts one run can serve."), "q-note"))) + "</section>")

static func bdPayHTML(c = null):
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town"):
		var r = (c.get("pay") if c is Dictionary else J.g(c, "pay"))
		return J.mc_join(J.mc_filter([(L_UiPanels.gold((r.get("g") if r is Dictionary else J.g(r, "g"))) if J.t((r.get("g") if r is Dictionary else J.g(r, "g"))) else ""), ("Grave Salts" if J.t((r.get("salt") if r is Dictionary else J.g(r, "salt"))) else ""), (L_UiPanels.dust((r.get("dust") if r is Dictionary else J.g(r, "dust"))) if J.t((r.get("dust") if r is Dictionary else J.g(r, "dust"))) else ""), ((("a " + J.s(J.gi(L_GameData.TIERS, J.gi(L_GameData.SET_TIER, L_GamePhasesTown.topGate())))) + " piece with bonus lines") if J.t((r.get("gear") if r is Dictionary else J.g(r, "gear"))) else "")], J.builtin("Boolean")), " + ")
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market"):
		return ((((J.s(L_UiPanels.gold(J.g((c.get("pay") if c is Dictionary else J.g(c, "pay")), "g"))) + " + ") + J.s(L_UiPanels.dust(J.g((c.get("pay") if c is Dictionary else J.g(c, "pay")), "d")))) + ", dread -") + J.s(L_GameDread.DREAD_COMM))
	return (c.get("pay") if c is Dictionary else J.g(c, "pay"))

static func apprBoardLine():
	if ((not (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON)) or not J.t(L_GameAppr.apprOpen())) or not J.t(J.length_(L_GameAppr.apprL()))):
		return ""
	var n = {}
	var _f1 = func(a = null):
		var k = (J.g((a.get("task") if a is Dictionary else J.g(a, "task")), "k") if J.t((a.get("task") if a is Dictionary else J.g(a, "task"))) else "rest")
		J.si(n, k, J.add((J.gi(n, k) if J.t(J.gi(n, k)) else 0.0), 1.0))
	J.mc_forEach(L_GameAppr.apprL(), _f1)
	var W = {"farm": "farming", "study": "studying", "tend": "tending the garden", "hold": "on the walls", "climb": "climbing", "bounty": "on a bounty", "crypt": "holding the crypt", "pit": "training in the Pit", "exp": "on an expedition", "rest": "resting"}
	var _f2 = func(k_1 = null):
		return ((J.s(J.gi(n, k_1)) + " ") + J.s((J.gi(W, k_1) if J.t(J.gi(W, k_1)) else "busy")))
	return (("<p class=\"q-note bd-appr\">Apprentices: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [n]), _f2), ", ")) + " (set at the Library). <button class=\"linkbtn\" data-a=\"tab\" data-k=\"library\">Library</button></p>")

static func weekStripHTML():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameBoard.DAWN_FROM)):
		return ""
	var C = L_GameBoard.weekCells()
	var _f1 = func(c = null):
		var _f2 = func(k = null):
			return (((((("<i title=\"" + J.s(J.gi(J.gi(L_UiPanels.WEEK_IC, k), 1.0))) + "\" aria-label=\"") + J.s(J.gi(J.gi(L_UiPanels.WEEK_IC, k), 1.0))) + "\">") + J.s(J.gi(J.gi(L_UiPanels.WEEK_IC, k), 0.0))) + "</i>")
		return ((((((((("<div class=\"wk-c" + ((" wk-" + J.s((c.get("s") if c is Dictionary else J.g(c, "s")))) if J.t((c.get("s") if c is Dictionary else J.g(c, "s"))) else "")) + (" now" if J.eq((c.get("d") if c is Dictionary else J.g(c, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else "")) + "\" role=\"listitem\"><b>") + ("Today" if J.eq((c.get("d") if c is Dictionary else J.g(c, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else ("Day " + J.s((c.get("d") if c is Dictionary else J.g(c, "d")))))) + "</b><span class=\"wk-ic\">") + J.mc_join(J.mc_map((c.get("ic") if c is Dictionary else J.g(c, "ic")), _f2), "")) + "</span>") + ((("<small>" + J.s(J.g(J.gi(L_GameWx.WEATHER, (c.get("wx") if c is Dictionary else J.g(c, "wx"))), "name"))) + "</small>") if J.t((c.get("wx") if c is Dictionary else J.g(c, "wx"))) else "")) + "</div>")
	return (("<div class=\"week-strip\" role=\"list\" aria-label=\"The week ahead\">" + J.mc_join(J.mc_map(C, _f1), "")) + "</div>")

static func dawnDueLines():
	var out = []
	var _f1 = func(t = null, a = null, k = null, b = null):
		return J.mc_push(out, (((("<div class=\"b-row dawn-due\"><span>" + J.s(t)) + "</span>") + ((((((("<button class=\"btn small\" data-a=\"" + J.s(a)) + "\" data-k=\"") + J.s((k if (k is Array or k is Dictionary or (k and k == k)) else ""))) + "\">") + J.s(b)) + "</button>") if (a is Array or a is Dictionary or (a and a == a)) else "")) + "</div>"))
	var add = _f1
	if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.t(L_GamePhasesTown.siegeWarned())):
		var t_1 = L_GameSiege2.siegeTier()
		var g = L_GamePhasesTown.sg()
		J.fcall(add, [(((((("Siege tonight" if J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g.get("next") if g is Dictionary else J.g(g, "next"))) else "Siege tomorrow night") + " &middot; tier ") + J.s(t_1)) + " &middot; ") + J.s(L_GameSiege2.siegeBossName(t_1))) + ((" &middot; " + J.s(J.g(J.gi(L_GameSiege2.ROADS, L_GameSiege2.siegeRoad()), "name"))) if (not J.eq(L_GameSiege2.siegeRoad(), "grave")) else "")), "tab", "town", "Plan"])
		pass
	if J.t(L_GameRivalTrials.rivalWarned()):
		J.fcall(add, [("The rival's challenge is today" if J.t(L_GameRivalTrials.rivalToday()) else "The rival challenges you tomorrow"), "tab", "gates", "Gates"])
		pass
	var L_ = L_GameBoard.boardList()
	var _f2 = func(c = null):
		return J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "inq")
	var q = J.length_(J.mc_filter(L_, _f2))
	var _f3 = func(c_1 = null):
		return ((c_1.get("can") if c_1 is Dictionary else J.g(c_1, "can")) if J.t(J.eq((c_1.get("src") if c_1 is Dictionary else J.g(c_1, "src")), "ledger")) else J.eq((c_1.get("src") if c_1 is Dictionary else J.g(c_1, "src")), "ledger"))
	var o = J.length_(J.mc_filter(L_, _f3))
	var _f4 = func(c_2 = null):
		return ((c_2.get("can") if c_2 is Dictionary else J.g(c_2, "can")) if J.t(J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town")) else J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town"))
	var b_1 = J.length_(J.mc_filter(L_, _f4))
	var _f5 = func(c_3 = null):
		return ((c_3.get("can") if c_3 is Dictionary else J.g(c_3, "can")) if J.t(J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market")) else J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market"))
	var cm = J.length_(J.mc_filter(L_, _f5))
	var bits = J.mc_filter([(((J.s(q) + " Inquisition contract") + ("s" if J.gt(q, 1.0) else "")) if (q is Array or q is Dictionary or (q and q == q)) else ""), ((J.s(o) + " Ledger orders") if (o is Array or o is Dictionary or (o and o == o)) else ""), ((((J.s(b_1) + " bount") + ("ies" if J.gt(b_1, 1.0) else "y")) + " ready") if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else ""), ((((J.s(cm) + " commission") + ("s" if J.gt(cm, 1.0) else "")) + " ready") if (cm is Array or cm is Dictionary or (cm and cm == cm)) else "")], J.builtin("Boolean"))
	if J.t((float(bits.size()) if bits is Array else J.length_(bits))):
		J.fcall(add, [J.mc_join(bits, " &middot; "), "goal", "||quest", "Board"])
		pass
	if (((J.t(L_GameCrypt.cryptOpen()) and J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) and J.ge(L_GamePhasesTown.bl("bell"), 2.0)) and ((J.n(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next")) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) <= 1.0)):
		var ln = L_GameSpokes.spkArchNext(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next"))
		J.fcall(add, [(("Tomb robbers are near the crypt: a raid " + ("tonight" if J.le(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else "tomorrow night")) + (((", and " + J.s((ln.get("name") if ln is Dictionary else J.g(ln, "name")))) + " may lead it") if (ln is Array or ln is Dictionary or (ln and ln == ln)) else "")), "tab", "army", "Crypt"])
		pass
	if J.t(L_GameBrew.bmOpen()):
		J.fcall(add, ["The black market is open today", "tab", "market", "Market"])
		pass
	if (J.eq(J.typeof_(J.fv(L_GamePit.tourOpp)), "function") and J.t(L_GamePit.tourOpp())):
		J.fcall(add, ["A tournament round in the Bone Pit today", "tab", "army", "Pit"])
		pass
	if J.t(L_GameWx.festToday()):
		J.fcall(add, [((("Today is " + J.s(J.g(J.gi(L_GameWx.FESTS, L_GameWx.seasonNow()), "name"))) + ": ") + J.s(J.g(J.gi(L_GameWx.FESTS, L_GameWx.seasonNow()), "d")))])
		pass
	var T_ = L_GameWx.wxToday()
	if J.t((float(T_.size()) if T_ is Array else J.length_(T_))):
		var _f6 = func(t_2 = null):
			return (("<span>" + J.s(t_2)) + "</span>")
		J.fcall(add, [("<b>Today's sky:</b> " + J.mc_join(J.mc_map(T_, _f6), " "))])
		pass
	var _t7 = J.mc_join(out, "")
	return (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "<p class=\"q-note\">Nothing is due today.</p>")

static func psDrillHTML():
	if (((((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) or not (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))) or J.lt(L_GamePurse.psTok(), 1.0)):
		return ""
	var _f1 = func(m = null):
		var w = L_GamePurse.psDrillWhy((m.get("uid") if m is Dictionary else J.g(m, "uid")))
		return (((((((("<button class=\"btn small\" data-a=\"psdrill\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " &middot; Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "</button>")
	return (((("<p class=\"group-h\">Drill &middot; " + J.s(L_GamePurse.PS_DRILL)) + " Pit tokens</p><div class=\"btns\">") + J.mc_join(J.mc_map(J.mc_slice((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0, 8.0), _f1), "")) + "</div><p class=\"u-sub\">A Reserve minion trains twice now, as a Charnel Yard of the top level trains at dawn.</p>")

static func psSaltBtn():
	if (((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) or J.lt(L_GamePhasesTown.bl("embalm"), L_GamePurse.PS_SALT_LV)):
		return ""
	var w = L_GamePurse.psSaltWhy()
	return (((((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"pssalt\"" + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Pack grain-salt &middot; ") + J.s(L_UiPanels.dust(L_GamePurse.PS_SALT_DUST))) + "</button><span class=\"u-sub\">") + J.s(L_GamePurse.psSalt())) + "/") + J.s(L_GameVillages.VIL_SALT_MAX)) + " sacks</span></div>")

static func siegeWarNote():
	return ("<p class=\"u-sub siege-note bad\">The living march on the necropolis tonight. Raids march first: whoever you send will not be on the walls.</p>" if J.t(L_GamePhasesTown.siegeTonight()) else "")
