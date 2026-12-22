# Translated from src/ui-valley.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiValley
extends RefCounted

static func _top():
	pass

static func gatesPageHTML():
	var h = ""
	if ((J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and ((not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))) and not J.t((L_UiIcons.ui.get("lpLater") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lpLater")))) or J.t((L_UiIcons.ui.get("lpJust") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lpJust"))))):
		return L_UiPanels.lastPageHTML()
	h = J.add(h, L_UiPanels.lastPageBanner())
	if L_Screens.native:   # B1: every gate in one row, the chosen one's panel under it
		return J.s(h) + L_Screens.gates_html()
	var _t3 = ((((((("<section class=\"win\" aria-labelledby=\"h-gates\"><h2 class=\"win-h\" id=\"h-gates\">Open gates</h2><h3 class=\"win-title\">Choose where to hunt</h3>" + J.s(L_Screens.hunt_place(gateArmyHTML()))) + J.s(nemStripHTML())) + J.s(stepsLinkHTML(L_UiPanels.stepsDone()))) + (((((("<div class=\"omen-line\" title=\"It touches every gate and the Tower until dawn.\"><b>Omen today: " + J.s(J.g(J.gi(L_GameGateRules.OMENS, L_GameGateRules.omen()), "name"))) + ".</b> ") + J.s(J.g(J.gi(L_GameGateRules.OMENS, L_GameGateRules.omen()), "desc"))) + "</div>") if J.t(L_GameGateRules.omen()) else "") if not L_Screens.hunt_on() else "")) + (((((("<div class=\"omen-line dim\">Tomorrow: " + J.s((J.g(J.gi(L_GameGateRules.OMENS, J.g(L_GamePantheon.forecast(), "id")), "name") if J.t(J.g(L_GamePantheon.forecast(), "id")) else "no omen"))) + " (foreseen by ") + J.s(J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "short"))) + ").</div>") if J.t(L_GamePantheon.forecast()) else "") if not L_Screens.hunt_on() else "")) + J.s(L_UiRivalTrials.rivalWarnHTML())) + J.s(L_GameRivalArc.arcGateHTML()))
	var _f5 = func(_d = null, i = null):
		return gateHTML(i)
	h = J.s(h) + _t3 + J.s(valleyNotesHTML()) + J.s(prepHTML()) + "<div class=\"gates\">" + J.s(J.mc_join(J.mc_map(L_GameData.DUNGEONS, _f5), "")) + "</div><div class=\"btns\"><button class=\"btn small\" data-a=\"rest\">Rest until dawn</button></div></section>"
	return h

## The way to the help page while first steps are left to do.
static func stepsLinkHTML(n = null):
	var total := J.n(J.length_(L_UiPanels.FIRST_STEPS))
	var tips = J.g(L_GameData.S, "tips")
	if J.n(n) >= total or (J.t(tips) and J.t(J.g(tips, "off"))): return ""
	return "<p class=\"q-note guide-link\"><button class=\"linkbtn\" data-a=\"tab\" data-k=\"help\">How to play &middot; first steps " + J.s(n) + "/" + J.s(total) + "</button></p>"

## What waits in the valley today: bodies dug up, someone met on the road.
static func valleyNotesHTML():
	var M = J.g(L_GameData.S, "map")
	if not J.t(M): return ""
	var link := "<button class=\"linkbtn\" data-a=\"gsub\" data-k=\"valley\">Valley map</button></p>"
	var h := ""
	var n := J.n(J.length_(J.g(M, "bodies"))) if J.t(J.g(M, "bodies")) else 0.0
	if n > 0.0:
		h += "<p class=\"q-note\">" + J.s(n) + (" bodies" if n > 1.0 else " body") + " from the valley wait to be raised before dawn: " + link
	if J.t(J.g(M, "enc")):
		h += "<p class=\"q-note\">" + J.s(L_GameRoads.encText(J.g(M, "enc"))) + " " + link
	return h

static func gateSubs():
	var out = L_GameSkillsMarket.raidOrders()
	var _t1 = J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander))
	var _t2 = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (float(out.size()) if out is Array else J.length_(out)))
	var _t3 = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.length_(((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")) if J.t((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) else [])))
	var war = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.length_(L_GameExp.expOut()))
	return J.mc_concat(J.mc_concat(J.mc_concat([["open", "Gates"], ["valley", "Valley map"]], ([["war", ("War table" + (((" &middot; " + J.s((float(out.size()) if out is Array else J.length_(out)))) + " tonight") if J.t((float(out.size()) if out is Array else J.length_(out))) else ""))]] if (war is Array or war is Dictionary or (war and war == war)) else [])), ([["rift", ("The Rift" + ((" &middot; next " + J.s(J.add(L_GameSkillsMarket.riftBest(), 1.0))) if J.t(L_GameSkillsMarket.riftOpen()) else (" &middot; Lv " + J.s(L_GameSkillsMarket.RIFT_LV))))]] if ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))) else [])), ([["trial", ("Trial" + (" &middot; tried today" if J.eq(J.g(L_GameRivalTrials.tri(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else ""))]] if J.t(L_GameRivalTrials.trialOpen()) else []))

static func riftHTML():
	if not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))):
		return ""
	if not J.t(L_GameSkillsMarket.riftOpen()):
		return (("<section class=\"win rift-w locked\"><h2 class=\"win-h\">The Rift</h2><p class=\"lede\">Something tears beneath the Throne of Ash. It opens at level " + J.s(L_GameSkillsMarket.RIFT_LV)) + ".</p></section>")
	var b = L_GameSkillsMarket.riftBest()
	var n = L_GameData.clamp_(((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd")) if J.t((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd"))) else J.add(b, 1.0)), 1.0, J.add(b, 1.0))
	var _f1 = func(m = null):
		return J.g(J.gi(L_GameGateRules.BOSS_ABIL, m), "name")
	if L_Screens.native:   # B1: the depth and the way in first, the sigils under them, the weekly dive on its own
		var o := "<section class=\"win rift-w\" aria-labelledby=\"h-rift\"><h2 class=\"win-h\" id=\"h-rift\">The Rift &middot; deepest " + J.s(b) + "</h2>"
		o += "<div class=\"rift-pick\"><button class=\"btn small\" data-a=\"rdep\" data-k=\"-1\"" + (" disabled" if J.le(n, 1.0) else "") + ">&minus;</button><b class=\"num\">Depth " + J.s(n) + "</b><button class=\"btn small\" data-a=\"rdep\" data-k=\"1\"" + (" disabled" if J.gt(n, b) else "") + ">+</button>"
		o += "<button class=\"btn primary\" data-a=\"rift\" data-k=\"" + J.s(n) + "\"" + (" disabled" if J.le(J.g(L_GameData.S, "watches"), 0.0) else "") + ">Enter the Rift" + ((" &middot; rewards x" + J.s(J.mc_toFixed(L_GameRift.riftRew(L_GameRift.sigPicked()), 2.0))) if J.t(J.length_(L_GameRift.sigPicked())) else "") + "</button></div>"
		o += "<p class=\"u-sub num\">Foes Lv " + J.s(L_GameSkillsMarket.riftLvl(n)) + "+ &middot; x" + J.s(J.mc_toFixed(L_GameSkillsMarket.riftMul(n), 1.0)) + " strength" + (" &middot; new depth" if J.gt(n, b) else "") + "</p>"
		o += "<p class=\"u-sub\">" + J.s(L_UiPanels.resTag(L_GameData.riftRes(n), J.gi(L_GameData.GATE_HITS, 5.0))) + "</p>"
		if J.t(L_GameRift.guardAt(n)):
			o += "<p class=\"u-sub rift-g\"><b>A guardian waits at the bottom:</b> " + J.s(J.g(L_GameRift.guardAt(n), "name")) + " &middot; " + J.s(J.mc_join(J.mc_map(J.g(L_GameRift.guardAt(n), "moves"), _f1), ", ")) + ".</p>"
		return o + J.s(sigilHTML()) + "</section><section class=\"win rift-w\">" + J.s(weekHTML()) + "</section>"
	return (((((((((((((((((((((((((((("<section class=\"win rift-w\" aria-labelledby=\"h-rift\"><h2 class=\"win-h\" id=\"h-rift\">The Rift &middot; deepest " + J.s(b)) + "</h2>") + "<div class=\"rift-pick\"><button class=\"btn small\" data-a=\"rdep\" data-k=\"-1\"") + (" disabled" if J.le(n, 1.0) else "")) + " aria-label=\"Shallower\">&minus;</button><b class=\"num\">Depth ") + J.s(n)) + "</b><button class=\"btn small\" data-a=\"rdep\" data-k=\"1\"") + (" disabled" if J.gt(n, b) else "")) + " aria-label=\"Deeper\">+</button>") + "<span class=\"u-sub num\">Foes Lv ") + J.s(L_GameSkillsMarket.riftLvl(n))) + "+ &middot; x") + J.mc_toFixed(L_GameSkillsMarket.riftMul(n), 1.0)) + " strength") + (" &middot; new depth" if J.gt(n, b) else "")) + "</span><span class=\"u-sub\">") + J.s(L_UiPanels.resTag(L_GameData.riftRes(n), (L_GameData.GATE_HITS[5] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 5 else J.gi(L_GameData.GATE_HITS, 5.0))))) + "</span></div>") + ((((("<p class=\"u-sub rift-g\"><b>A guardian waits at the bottom:</b> " + J.s(J.g(L_GameRift.guardAt(n), "name"))) + " &middot; ") + J.mc_join(J.mc_map(J.g(L_GameRift.guardAt(n), "moves"), _f1), ", ")) + ".</p>") if J.t(L_GameRift.guardAt(n)) else "")) + J.s(sigilHTML())) + J.s(weekHTML())) + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"rift\" data-k=\"") + J.s(n)) + "\"") + (" disabled" if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) else "")) + ">Enter the Rift") + ((" &middot; rewards x" + J.mc_toFixed(L_GameRift.riftRew(L_GameRift.sigPicked()), 2.0)) if J.t(J.length_(L_GameRift.sigPicked())) else "")) + "</button></div></section>")

static func weekHTML():
	var p = L_GameRift.weekPlan()
	var b = L_GameRift.weekBest()
	var _t1 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	var top = ((J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "top") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1) if J.t((J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "top") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else 0.0)
	var done = (not not (((J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) and J.t(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"))) and J.eq(J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "w"), L_GameRift.weekNo())) and J.eq(J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))
	var _f2 = func(k = null):
		return (((("<b title=\"" + J.s(J.g(J.gi(L_GameRift.SIGILS, k), "desc"))) + "\">") + J.s(J.g(J.gi(L_GameRift.SIGILS, k), "name"))) + "</b>")
	var h = ((((((((((((("<p class=\"group-h\">Weekly dive &middot; week " + J.s((p.get("w") if p is Dictionary else J.g(p, "w")))) + "</p><p class=\"u-sub\">The same rooms all week, from depth 1 down, one room a depth, a guardian every ") + J.s(L_GameRift.GUARD_EVERY)) + "th. Sigils: ") + J.mc_join(J.mc_map((p.get("sig") if p is Dictionary else J.g(p, "sig")), _f2), ", ")) + ". Best this week: ") + (("depth " + J.s(b)) if (b is Array or b is Dictionary or (b and b == b)) else "none")) + ((" &middot; best ever: depth " + J.s(top)) if (top is Array or top is Dictionary or (top and top == top)) else "")) + ". No watch, no XP, gold or gear: a new weekly best pays a shard per ") + J.s(L_GameRift.WEEK_SHARD)) + " depths it adds, and from depth ") + J.s(L_GameRift.RB_AT)) + " a Riftborn piece.</p>")
	if L_Screens.native:   # B1: how you did, then the button; the rules are one press away
		h = "<h2 class=\"win-h\">Weekly dive &middot; week " + J.s(J.g(p, "w")) + "</h2><p class=\"u-sub\">Best this week: " + (("depth " + J.s(b)) if J.t(b) else "none") + ((" &middot; best ever: depth " + J.s(top)) if J.t(top) else "") + ".</p><p class=\"u-sub\">Sigils: " + J.s(J.mc_join(J.mc_map(J.g(p, "sig"), _f2), ", ")) + ".</p>"
		h += J.s(L_UiPanels.brief("week", "The same rooms all week, from depth 1 down, one room a depth, a guardian every " + J.s(L_GameRift.GUARD_EVERY) + "th. No watch, no XP, gold or gear: a new weekly best pays a shard per " + J.s(L_GameRift.WEEK_SHARD) + " depths it adds, and from depth " + J.s(L_GameRift.RB_AT) + " a Riftborn piece."))
	h = (J.s(h) + ((((("<div class=\"btns\"><button class=\"btn\" data-a=\"wdive\"" + ("" if J.t(L_GameRift.weekReady()) else " disabled")) + ">") + ("Dived today" if (done is Array or done is Dictionary or (done and done == done)) else "Weekly dive")) + "</button>") + J.s(L_GameCuts.cutWeekBtn())))
	if J.t(J.length_(L_GameRift.heartOpts())):
		h = (J.s(h) + (((("<button class=\"btn small\" data-a=\"rheart\"" + ("" if J.ge(L_GameRift.riftShards(), L_GameRift.RB_HEART) else " disabled")) + " title=\"A secret master's heart, for the Heartforge\">Trade ") + J.s(L_GameRift.RB_HEART)) + " shards for a secret master's heart</button>"))
		pass
	return (J.s(h) + "</div>")

static func sigilHTML():
	var N = L_GameRift.sigOpenN()
	var pk = L_GameRift.sigPicked()
	var sh = L_GameRift.riftShards()
	var h = (((((((("<p class=\"group-h\">Sigils &middot; " + J.s((float(pk.size()) if pk is Array else J.length_(pk)))) + "/") + J.s(L_GameRift.SIGIL_MAX)) + " &middot; ") + J.s(sh)) + " Rift Shard") + ("" if (sh is float and sh == 1.0) else "s")) + "</p>")
	if not (N is Array or N is Dictionary or (N and N == N)):
		return (((J.s(h) + "<p class=\"u-sub\">Sigils open once your deepest dive reaches depth ") + J.s(L_GameRift.SIGIL_AT)) + ". Each makes a dive harder and pays more for it.</p>")
	var _f1 = func(k = null, i = null):
		var S0 = J.gi(L_GameRift.SIGILS, k)
		var on = J.mc_includes(pk, k)
		if J.ge(i, N):
			return ""
		return (((((((((((((("<button class=\"btn small sig" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"rsig\" data-k=\"") + J.s(k)) + "\" aria-pressed=\"") + J.s(on)) + "\"") + (" disabled" if (not (on is Array or on is Dictionary or (on and on == on)) and J.ge((float(pk.size()) if pk is Array else J.length_(pk)), L_GameRift.SIGIL_MAX)) else "")) + " title=\"") + J.s((S0.get("desc") if S0 is Dictionary else J.g(S0, "desc")))) + "\">") + J.s((S0.get("name") if S0 is Dictionary else J.g(S0, "name")))) + " &middot; +") + J.s(J.m_round((J.n((S0.get("rew") if S0 is Dictionary else J.g(S0, "rew"))) * 100.0)))) + "%</button>")
	h = (J.s(h) + (("<div class=\"sig-list\">" + J.mc_join(J.mc_map(L_GameRift.SIGIL_IDS, _f1), "")) + "</div>"))
	var _f2 = func(k_1 = null):
		return (((("<li><b>" + J.s(J.g(J.gi(L_GameRift.SIGILS, k_1), "name"))) + ":</b> ") + J.s(J.g(J.gi(L_GameRift.SIGILS, k_1), "desc"))) + "</li>")
	h = (J.s(h) + ((("<ul class=\"sig-on u-sub\">" + J.mc_join(J.mc_map(pk, _f2), "")) + "</ul>") if J.t((float(pk.size()) if pk is Array else J.length_(pk))) else "<p class=\"u-sub\">No sigils: an ordinary dive.</p>"))
	if J.lt(N, (float(L_GameRift.SIGIL_IDS.size()) if L_GameRift.SIGIL_IDS is Array else J.length_(L_GameRift.SIGIL_IDS))):
		var _t6 = (("<p class=\"u-sub\">Next sigil: " + J.s(J.g(J.gi(L_GameRift.SIGILS, J.gi(L_GameRift.SIGIL_IDS, N)), "name"))) + ", at depth ")
		var _t8 = J.add(L_GameRift.SIGIL_AT, ((J.n(N) - 2.0) * J.n(L_GameRift.SIGIL_STEP)))
		var _t9 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "xs") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
		h = (J.s(h) + ((((((((_t6 + J.s((J.n(_t8) - (J.n((_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else 0.0)) * J.n(L_GameRift.SIGIL_STEP))))) + " or for ") + J.s(L_GameRift.unlockCost())) + " shards. <button class=\"btn small\" data-a=\"runlock\"") + ("" if J.ge(sh, L_GameRift.unlockCost()) else " disabled")) + ">Unlock now &middot; ") + J.s(L_GameRift.unlockCost())) + " shards</button></p>"))
		pass
	return h

static func raidHTML():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return ""
	var pool = L_GameSkillsMarket.raidPool()
	var _f1 = func(m = null):
		return (not J.t(L_GameSkillsMarket.inOrder(m)))
	var cmds = J.mc_filter(J.mc_filter(pool, J.fv(L_GameSkillsMarket.isCommander)), _f1)
	var out = L_GameSkillsMarket.raidOrders()
	var logs = ((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")) if J.t((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) else [])
	var field = ((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else [])
	if (((not J.t((float(cmds.size()) if cmds is Array else J.length_(cmds))) and not J.t((float(out.size()) if out is Array else J.length_(out)))) and not J.t((float(logs.size()) if logs is Array else J.length_(logs)))) and not J.t((float(field.size()) if field is Array else J.length_(field)))):
		return ""
	var h = [null]
	h[0] = (("<section class=\"win\" aria-labelledby=\"h-raid\"><h2 class=\"win-h\" id=\"h-raid\">War table" + (((" &middot; " + J.s((float(out.size()) if out is Array else J.length_(out)))) + " tonight") if J.t((float(out.size()) if out is Array else J.length_(out))) else "")) + "</h2>")
	var _f2 = func(x = null, i = null):
		if (not J.gt((x.get("night") if x is Dictionary else J.g(x, "night")), 0.0) or J.ge((x.get("night") if x is Dictionary else J.g(x, "night")), (x.get("nights") if x is Dictionary else J.g(x, "nights")))):
			return null
		var _t3 = J.gi(((x.get("log") if x is Dictionary else J.g(x, "log")) if J.t((x.get("log") if x is Dictionary else J.g(x, "log"))) else []), (J.length_((x.get("log") if x is Dictionary else J.g(x, "log"))) - 1.0))
		var last = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else {})
		var sp = ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {})
		var _f4 = func(a = null, b = null):
			return J.add(a, b)
		var tro = J.mc_reduce(J.call_static("Object", "values", [((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")) if J.t((sp.get("tro") if sp is Dictionary else J.g(sp, "tro"))) else {})]), _f4, 0.0)
		var _f5 = func(s = null):
			return (J.has_key((last.get("roll") if last is Dictionary else J.g(last, "roll")), s) if J.t((last.get("roll") if last is Dictionary else J.g(last, "roll"))) else (last.get("roll") if last is Dictionary else J.g(last, "roll")))
		var _f6 = func(s_1 = null):
			return ((((("<span class=\"" + ("ok" if J.t(J.gi((last.get("roll") if last is Dictionary else J.g(last, "roll")), s_1)) else "bad")) + "\">") + J.s(J.gi(L_GameExp.EXP_STEP_NAME, s_1))) + (" held" if J.t(J.gi((last.get("roll") if last is Dictionary else J.g(last, "roll")), s_1)) else " failed")) + "</span>")
		h[0] = (J.s(h[0]) + ((((((((((((((((((((((((((((((((((("<div class=\"raid-row exp-out\"><div><b>" + J.s(J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick"))) + "</b> is out on ") + J.s(L_GameExp.tName((x.get("t") if x is Dictionary else J.g(x, "t"))))) + " &middot; night ") + J.s((x.get("night") if x is Dictionary else J.g(x, "night")))) + " of ") + J.s((x.get("nights") if x is Dictionary else J.g(x, "nights")))) + "<div class=\"u-sub exp-steps\">") + J.mc_join(J.mc_map(J.mc_filter(L_GameExp.EXP_STEPS, _f5), _f6), " ")) + "</div>") + "<div class=\"u-sub\">Carrying ") + J.s(((sp.get("g") if sp is Dictionary else J.g(sp, "g")) if J.t((sp.get("g") if sp is Dictionary else J.g(sp, "g"))) else 0.0))) + " gold") + (((", " + J.s(tro)) + " trophies") if (tro is Array or tro is Dictionary or (tro and tro == tro)) else "")) + (((", " + J.s(J.length_((sp.get("items") if sp is Dictionary else J.g(sp, "items"))))) + " pieces of gear") if J.t(J.length_(((sp.get("items") if sp is Dictionary else J.g(sp, "items")) if J.t((sp.get("items") if sp is Dictionary else J.g(sp, "items"))) else []))) else "")) + ". Tonight: ") + J.s(J.m_round((J.n(L_GameExp.expNightOdds((x.get("units") if x is Dictionary else J.g(x, "units")), (x.get("t") if x is Dictionary else J.g(x, "t")), {"pressed": ((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0)})) * 100.0)))) + "% to press on, ") + J.s(J.m_round((J.n(L_GameExp.expNightOdds((x.get("units") if x is Dictionary else J.g(x, "units")), (x.get("t") if x is Dictionary else J.g(x, "t")), {"pressed": ((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0), "risky": 1.0})) * 100.0)))) + "% on the risky path.</div></div>") + "<div class=\"btns\"><button class=\"btn small") + (" primary" if (not J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky")) else "")) + "\" data-a=\"expc\" data-k=\"") + J.s(i)) + "|press\" aria-pressed=\"") + J.s((not J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky")))) + "\">Press on</button><button class=\"btn small") + (" primary" if J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky") else "")) + "\" data-a=\"expc\" data-k=\"") + J.s(i)) + "|risky\" aria-pressed=\"") + J.s(J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky"))) + "\">Risky path</button><button class=\"btn small\" data-a=\"expc\" data-k=\"") + J.s(i)) + "|home\">Come home</button></div></div>"))
	J.mc_forEach(field, _f2)
	var _f7 = func(x_1 = null, i_1 = null):
		var u = L_GameSkillsMarket.orderSquad(x_1)
		if not J.t((float(u.size()) if u is Array else J.length_(u))):
			return null
		var t = ((x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t")) if J.t((x_1.get("t") if x_1 is Dictionary else J.g(x_1, "t"))) else {"k": "gate", "di": (x_1.get("di") if x_1 is Dictionary else J.g(x_1, "di"))})
		h[0] = (J.s(h[0]) + (((((((((((("<div class=\"raid-row\"><div><b>" + J.s(J.g((u[0] if u is Array and u.size() > 0 else J.gi(u, 0.0)), "nick"))) + "</b> leads ") + J.s((float(u.size()) if u is Array else J.length_(u)))) + " on ") + J.s(L_GameExp.tName(t))) + " tonight") + (((" for " + J.s((x_1.get("nights") if x_1 is Dictionary else J.g(x_1, "nights")))) + " nights") if J.gt((x_1.get("nights") if x_1 is Dictionary else J.g(x_1, "nights")), 1.0) else "")) + "<div class=\"u-sub\">") + J.s(J.m_round((J.n(L_GameExp.expNightOdds(u, t, x_1)) * 100.0)))) + "% a night now &middot; marches at nightfall</div></div><button class=\"btn small warn\" data-a=\"recall\" data-k=\"") + J.s(i_1)) + "\">Cancel</button></div>"))
	J.mc_forEach(out, _f7)
	var _f8 = func(t_1 = null):
		return ((not J.eq((t_1.get("k") if t_1 is Dictionary else J.g(t_1, "k")), "scav")) if J.t((not J.eq((t_1.get("k") if t_1 is Dictionary else J.g(t_1, "k")), "scav"))) else J.length_(L_GameSkillsMarket.raidGates()))
	var T_ = J.mc_filter(L_GameExp.expTargets(), _f8)
	if (J.t((float(cmds.size()) if cmds is Array else J.length_(cmds))) and J.t(J.length_(L_GameSkillsMarket.raidGates()))):
		var _f9 = func(m_1 = null):
			return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), (L_UiIcons.ui.get("rc") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rc")))
		var _t10 = J.mc_find(cmds, _f9)
		var c = (_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else (cmds[0] if cmds is Array and cmds.size() > 0 else J.gi(cmds, 0.0)))
		var _f11 = func(x_2 = null):
			return J.eq(L_GameExp.tKey(x_2), (L_UiIcons.ui.get("rt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rt")))
		var _f12 = func(x_3 = null):
			return J.eq((x_3.get("k") if x_3 is Dictionary else J.g(x_3, "k")), "gate")
		var _t13 = J.mc_find(T_, _f11)
		var t_2 = (_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else J.gi(J.mc_slice(J.mc_filter(T_, _f12), (-1.0)), 0.0))
		var NN = L_GameExp.expNights((t_2.get("k") if t_2 is Dictionary else J.g(t_2, "k")))
		var nights = ((L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")) if J.mc_includes(NN, (L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn"))) else (NN[0] if NN is Array and NN.size() > 0 else J.gi(NN, 0.0)))
		var max_ = (J.n(L_GameSkillsMarket.squadMax(c)) - 1.0)
		var _f14 = func(u_1 = null):
			var _f15 = func(m_2 = null):
				var _t16 = ((not J.eq(m_2, c)) if J.t(J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), u_1)) else J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), u_1))
				return ((not J.t(L_GameSkillsMarket.inOrder(m_2))) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
			return J.mc_some(pool, _f15)
		var sel = J.mc_slice(J.mc_filter(((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")) if J.t((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq"))) else []), _f14), 0.0, max_)
		var _f17 = func(u_2 = null):
			var _f18 = func(m_3 = null):
				return J.eq((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid")), u_2)
			return J.mc_find(pool, _f18)
		var units = J.mc_concat([c], J.mc_map(sel, _f17))
		var _f19 = func(m_4 = null):
			return (" &middot; Reserve" if J.t(L_GamePhasesTown.inReserve(m_4)) else "")
		var rtag = _f19
		var _f20 = func(x_4 = null):
			return (((((((("<button class=\"btn small" + (" primary" if J.eq(L_GameExp.tKey(x_4), L_GameExp.tKey(t_2)) else "")) + "\" data-a=\"rtgt\" data-k=\"") + J.s(L_GameExp.tKey(x_4))) + "\" aria-pressed=\"") + J.s(J.eq(L_GameExp.tKey(x_4), L_GameExp.tKey(t_2)))) + "\">") + J.s(((x_4.get("kind") if x_4 is Dictionary else J.g(x_4, "kind")) if J.eq((x_4.get("k") if x_4 is Dictionary else J.g(x_4, "k")), "hunt") else (J.add(J.g(J.gi(L_GameData.DUNGEONS, (x_4.get("di") if x_4 is Dictionary else J.g(x_4, "di"))), "name"), L_GameCuts.cutHeatName(x_4)) if J.eq((x_4.get("k") if x_4 is Dictionary else J.g(x_4, "k")), "gate") else (J.s(J.gi(L_GameExp.EXP_NAME, (x_4.get("k") if x_4 is Dictionary else J.g(x_4, "k")))) + ((((" " + J.s((x_4.get("f") if x_4 is Dictionary else J.g(x_4, "f")))) + "-") + J.s(J.add((x_4.get("f") if x_4 is Dictionary else J.g(x_4, "f")), 9.0))) if J.eq((x_4.get("k") if x_4 is Dictionary else J.g(x_4, "k")), "band") else ((": " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (x_4.get("di") if x_4 is Dictionary else J.g(x_4, "di"))), "name"))) if J.eq((x_4.get("k") if x_4 is Dictionary else J.g(x_4, "k")), "curse") else ""))))))) + "</button>")
		var chip = _f20
		var p = L_GameExp.expOdds(units, t_2, {})
		var cv = L_GameExp.expCover(units)
		var _f21 = func(x_5 = null):
			return J.eq((x_5.get("k") if x_5 is Dictionary else J.g(x_5, "k")), "hunt")
		var hunts = J.mc_filter(T_, _f21)
		var _f22 = func(m_5 = null):
			return ((((((((("<button class=\"btn small" + (" primary" if J.eq(m_5, c) else "")) + "\" data-a=\"rcmd\" data-k=\"") + J.s((m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")))) + "\" aria-pressed=\"") + J.s(J.eq(m_5, c))) + "\">") + J.s((m_5.get("nick") if m_5 is Dictionary else J.g(m_5, "nick")))) + J.s(J.fcall(rtag, [m_5]))) + "</button>")
		var _f23 = func(x_6 = null):
			return (not J.eq((x_6.get("k") if x_6 is Dictionary else J.g(x_6, "k")), "hunt"))
		var _f24 = func(n = null):
			return (((((((((("<button class=\"btn small" + (" primary" if J.eq(n, nights) else "")) + "\" data-a=\"rnight\" data-k=\"") + J.s(n)) + "\" aria-pressed=\"") + J.s(J.eq(n, nights))) + "\">") + J.s(n)) + " night") + ("s" if J.gt(n, 1.0) else "")) + "</button>")
		var _f25 = func(m_6 = null):
			return ((not J.t(L_GameSkillsMarket.inOrder(m_6))) if J.t((not J.eq(m_6, c))) else (not J.eq(m_6, c)))
		var _f26 = func(m_7 = null):
			var on = J.mc_includes(sel, (m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")))
			return ((((((((((((((("<button class=\"btn small" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"rsq\" data-k=\"") + J.s((m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")))) + "\" aria-pressed=\"") + J.s(on)) + "\"") + (" disabled" if (not (on is Array or on is Dictionary or (on and on == on)) and J.ge((float(sel.size()) if sel is Array else J.length_(sel)), max_)) else "")) + ">") + J.s((m_7.get("nick") if m_7 is Dictionary else J.g(m_7, "nick")))) + " &middot; ") + J.s(J.g(J.gi(L_GameData.ROLES, (m_7.get("role") if m_7 is Dictionary else J.g(m_7, "role"))), "label"))) + " &middot; Lv ") + J.s((m_7.get("lvl") if m_7 is Dictionary else J.g(m_7, "lvl")))) + J.s(J.fcall(rtag, [m_7]))) + "</button>")
		var _f27 = func(s_2 = null):
			return (not ((s_2 is String and s_2 == "fight") and J.eq((t_2.get("k") if t_2 is Dictionary else J.g(t_2, "k")), "scav")))
		var _f28 = func(s_3 = null):
			return (((((("<span>" + J.s(J.gi(L_GameExp.EXP_STEP_NAME, s_3))) + " ") + J.s(J.m_round((J.n(J.gi(p, s_3)) * 100.0)))) + "%") + (" (no vanguard)" if ((s_3 is String and s_3 == "approach") and not J.t((cv.get("van") if cv is Dictionary else J.g(cv, "van")))) else (" (no striker or reaper)" if ((s_3 is String and s_3 == "fight") and not J.t((cv.get("fight") if cv is Dictionary else J.g(cv, "fight")))) else (" (no mender: half the spoils lost)" if ((s_3 is String and s_3 == "haul") and not J.t((cv.get("mend") if cv is Dictionary else J.g(cv, "mend")))) else "")))) + "</span>")
		if L_Screens.native:   # B1: tonight's order on one card, then the choices that make it
			h[0] = J.s(h[0]) + L_Screens.war_order({"c": c, "t": t_2, "T": T_, "units": units, "p": p, "cv": cv, "n": float(J.length_(sel)), "max": max_,
				"steps": J.mc_filter(L_GameExp.EXP_STEPS, _f27), "nights": J.mc_join(J.mc_map(NN, _f24), "") if J.length_(NN) > 1.0 else "",
				"cmds": cmds, "cmdh": J.mc_join(J.mc_map(cmds, _f22), ""), "sq": J.mc_filter(pool, _f25), "sqh": J.mc_join(J.mc_map(J.mc_filter(pool, _f25), _f26), ""), "chip": chip})
		else:
			h[0] = (J.s(h[0]) + (((((((((((((((((((((((((((("<p class=\"group-h\">Commander</p><div class=\"chips\">" + J.s(L_Screens.picks("rcmd", cmds, J.mc_join(J.mc_map(cmds, _f22), "")))) + "</div>") if ((float(cmds.size()) if cmds is Array else J.length_(cmds)) > 1.0) else ((((("<p class=\"u-sub\">Commander: <b>" + J.s((c.get("nick") if c is Dictionary else J.g(c, "nick")))) + "</b>, ") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(c)))) + J.s(J.fcall(rtag, [c]))) + "</p>")) + "<p class=\"group-h\">Target</p><div class=\"chips\">") + J.s(L_Screens.picks("rtgt", J.mc_filter(T_, _f23), J.mc_join(J.mc_map(J.mc_filter(T_, _f23), chip), "")))) + "</div>") + ((("<p class=\"group-h\">Hunts</p><div class=\"chips\">" + J.s(L_Screens.picks("hunt", hunts, J.mc_join(J.mc_map(hunts, chip), "")))) + "</div>") if J.t((float(hunts.size()) if hunts is Array else J.length_(hunts))) else "")) + ((("<p class=\"group-h\">Nights</p><div class=\"chips\">" + J.mc_join(J.mc_map(NN, _f24), "")) + "</div>") if ((float(NN.size()) if NN is Array else J.length_(NN)) > 1.0) else "")) + "<p class=\"group-h\">Squad &middot; ") + J.s((float(sel.size()) if sel is Array else J.length_(sel)))) + "/") + J.s(max_)) + "</p><div class=\"chips\">") + J.s(L_Screens.picks("rsq", J.mc_filter(pool, _f25), J.mc_join(J.mc_map(J.mc_filter(pool, _f25), _f26), "")))) + "</div>") + "<div class=\"exp-steps u-sub\">") + J.mc_join(J.mc_map(J.mc_filter(L_GameExp.EXP_STEPS, _f27), _f28), " &middot; ")) + "</div>") + J.s(L_GameCuts.cutIntelHTML(t_2, units))) + (("<p class=\"u-sub war-note\">The Inquisition patrols the roads: the Approach is " + J.s(J.m_round(J.n(L_GameExp.expPatrol()) * 100.0)) + "% harder.</p>") if J.gt(L_GameExp.expPatrol(), 0.0) else "") + "<p class=\"u-sub war-note\">An expedition is an order for tonight: the squad fights the rest of today's runs with you and marches when the day ends. Each night has three steps: a vanguard covers the Approach, strikers and reapers the Fight, a mender the Haul. Away, each keeps its place in the army or the Reserve. Cancel any time before nightfall.</p>") + J.s(L_UiTown.siegeWarNote())) + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"raid\"") + ("" if J.t((float(sel.size()) if sel is Array else J.length_(sel))) else " disabled title=\"Pick at least one follower\"")) + ">Send on ") + J.s(L_GameExp.tName(t_2))) + " &middot; ") + J.s(J.m_round((J.n(L_GameExp.expNightOdds(units, t_2, {})) * 100.0)))) + "% a night</button></div>"))
		pass
	else:
		if J.t((float(cmds.size()) if cmds is Array else J.length_(cmds))):
			h[0] = (J.s(h[0]) + "<p class=\"lede\">Clear a gate first.</p>")
			pass
	if J.t((float(logs.size()) if logs is Array else J.length_(logs))):
		var _f29 = func(x_7 = null):
			return (((((((((((("<li class=\"" + ("ok" if J.t((x_7.get("won") if x_7 is Dictionary else J.g(x_7, "won"))) else "bad")) + "\">Day ") + J.s((x_7.get("day") if x_7 is Dictionary else J.g(x_7, "day")))) + ": ") + J.s((x_7.get("nick") if x_7 is Dictionary else J.g(x_7, "nick")))) + ", ") + ((J.s(J.gi(L_GameExp.EXP_NAME, (x_7.get("k") if x_7 is Dictionary else J.g(x_7, "k")))) + ", ") if (J.t((x_7.get("k") if x_7 is Dictionary else J.g(x_7, "k"))) and (not J.eq((x_7.get("k") if x_7 is Dictionary else J.g(x_7, "k")), "gate"))) else "")) + J.s(J.g(J.gi(L_GameData.DUNGEONS, (x_7.get("di") if x_7 is Dictionary else J.g(x_7, "di"))), "name"))) + (((" &middot; " + J.s((x_7.get("nights") if x_7 is Dictionary else J.g(x_7, "nights")))) + " nights") if J.gt((x_7.get("nights") if x_7 is Dictionary else J.g(x_7, "nights")), 1.0) else "")) + " &middot; ") + ("won" if J.t((x_7.get("won") if x_7 is Dictionary else J.g(x_7, "won"))) else ("lost" + (((" (" + J.s((x_7.get("lost") if x_7 is Dictionary else J.g(x_7, "lost")))) + " fell)") if J.t((x_7.get("lost") if x_7 is Dictionary else J.g(x_7, "lost"))) else "")))) + "</li>")
		h[0] = (J.s(h[0]) + (("<p class=\"group-h\">Last expeditions</p><ul class=\"raid-log\">" + J.mc_join(J.mc_map(J.mc_slice(logs, 0.0, 3.0), _f29), "")) + "</ul>"))
		pass
	return (J.s(h[0]) + "</section>")

static func gateArmyHTML():
	var A_ = (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))
	var W = (((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []) if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else [])
	if (not J.t((float(A_.size()) if A_ is Array else J.length_(A_))) and not J.t((float(W.size()) if W is Array else J.length_(W)))):
		return ""
	var _f1 = func(a = null, m = null):
		return J.add(a, J.m_max_v([0.0, (m.get("hp") if m is Dictionary else J.g(m, "hp"))]))
	var hp = J.mc_reduce(A_, _f1, 0.0)
	var _f2 = func(a_1 = null, m_1 = null):
		return J.add(a_1, (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")))
	var mx = J.mc_reduce(A_, _f2, 0.0)
	var p = J.m_round(L_UiIcons.pct(hp, mx))
	var _f3 = func(m_2 = null):
		return J.le((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 0.0)
	var down = J.length_(J.mc_filter(A_, _f3))
	var _f4 = func(m_3 = null):
		return (J.lt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), (m_3.get("maxHp") if m_3 is Dictionary else J.g(m_3, "maxHp"))) if J.t(J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0)) else J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0))
	var hurt = J.length_(J.mc_filter(A_, _f4))
	var out = (L_GameSkillsMarket.raidOrders() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else [])
	var o0 = (L_GameSkillsMarket.orderSquad((out[0] if out is Array and out.size() > 0 else J.gi(out, 0.0))) if J.eq((float(out.size()) if out is Array else J.length_(out)), 1.0) else null)
	return ((((((((((("<div class=\"gate-army\" role=\"group\" aria-label=\"Army status\"><span class=\"ga-n\"><b>Army</b> <span class=\"num\">" + J.s(L_GameSkillsMarket.armyUsed())) + "/") + J.s(L_GamePlayer.slots())) + "</span></span>") + ((((((((((((((((("<span class=\"ga-hp\" title=\"" + J.s(hp)) + " / ") + J.s(mx)) + " HP\"><span class=\"u-tag\">Health</span> <b class=\"num\">") + J.s(p)) + "%</b><span class=\"as-bar ga-bar") + (" low" if J.lt(p, 35.0) else "")) + "\" role=\"img\" aria-label=\"") + J.s(p)) + "% health\"><i style=\"width:") + J.s(p)) + "%\"></i></span><span class=\"num dim\">") + J.s(hp)) + "/") + J.s(mx)) + "</span></span>") if J.t((float(A_.size()) if A_ is Array else J.length_(A_))) else "")) + ((("<span class=\"ga-down\">" + J.s(down)) + " down</span>") if (down is Array or down is Dictionary or (down and down == down)) else "")) + ((("<span class=\"ga-hurt\">" + J.s(hurt)) + " wounded</span>") if (hurt is Array or hurt is Dictionary or (hurt and hurt == hurt)) else "")) + ("<span class=\"ga-ok\">All whole</span>" if ((J.t((float(A_.size()) if A_ is Array else J.length_(A_))) and not (down is Array or down is Dictionary or (down and down == down))) and not (hurt is Array or hurt is Dictionary or (hurt and hurt == hurt))) else "")) + ((("<span class=\"ga-raid\">" + (((("Raid tonight: " + J.s(J.g((o0[0] if o0 is Array and o0.size() > 0 else J.gi(o0, 0.0)), "nick"))) + " to the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, J.g((out[0] if out is Array and out.size() > 0 else J.gi(out, 0.0)), "di")), "name"))) if ((o0 is Array or o0 is Dictionary or (o0 and o0 == o0)) and J.t((float(o0.size()) if o0 is Array else J.length_(o0)))) else (J.s((float(out.size()) if out is Array else J.length_(out))) + " raids tonight"))) + "</span>") if J.t((float(out.size()) if out is Array else J.length_(out))) else "")) + (((("<span class=\"ga-wait\">" + J.s((float(W.size()) if W is Array else J.length_(W)))) + (" raiders" if ((float(W.size()) if W is Array else J.length_(W)) > 1.0) else " raider")) + " waiting at the gate</span>") if J.t((float(W.size()) if W is Array else J.length_(W))) else "")) + "<button class=\"linkbtn ga-go\" data-a=\"tab\" data-k=\"army\">Army page</button></div>")

static func armyBriefHTML():
	if not J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
		return ""
	var _f1 = func(m = null):
		return (L_UiScreens.minionCard(m, false) if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) else L_UiScreens.minionRow(m, false))
	var nat_a = L_Screens.army_place((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), false, "", "compact")   # R60 B: the native compact rows
	return (((((((((("<section class=\"win\" aria-labelledby=\"h-army\"><h2 class=\"win-h\" id=\"h-army\">Army " + J.s(L_GameSkillsMarket.armyUsed())) + "/") + J.s(L_GamePlayer.slots())) + (((" &middot; " + J.s(L_GameSkillsMarket.raidN())) + " raiding") if J.t(L_GameSkillsMarket.raidN()) else "")) + J.s(L_UiScreens.slotsHTML())) + "</h2>") + "<div class=\"army compact\">") + (nat_a if nat_a != null else J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), ""))) + "</div>") + "<div class=\"btns\"><button class=\"btn small\" data-a=\"tab\" data-k=\"army\">Open the Army page</button></div></section>")

static func nemStripHTML():
	var L_ = ((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f1 = func(n = null):
		var w = J.m_floor(J.div((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n((n.get("born") if n is Dictionary else J.g(n, "born")))), 7.0))
		var _f2 = func(v = null):
			return (v.get("n") if v is Dictionary else J.g(v, "n"))
		return (((((((((((((((((((("<span class=\"nem-c" + (" arch" if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))) else "")) + "\" role=\"listitem\" title=\"") + J.s(L_GameNemesis.nemTitle(n))) + ". Downed: ") + J.mc_join(J.mc_map((n.get("v") if n is Dictionary else J.g(n, "v")), _f2), ", ")) + ".") + (((" Stole " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (n.get("tr") if n is Dictionary else J.g(n, "tr"))), "name"))) + ".") if J.t((n.get("tr") if n is Dictionary else J.g(n, "tr"))) else "")) + "\"><b>") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + "</b>") + (" <small>Arch-nemesis</small>" if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))) else "")) + "<small>") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " &middot; Lv +") + J.s(L_GameNemesis.nemUp(n))) + " &middot; Victims ") + J.s((n.get("k") if n is Dictionary else J.g(n, "k")))) + " &middot; ") + ((J.s(w) + (" weeks" if J.gt(w, 1.0) else " week")) if (w is Array or w is Dictionary or (w and w == w)) else "New")) + "</small></span>")
	return (("<div class=\"nem-strip\" role=\"list\" aria-label=\"Nemeses\"><span class=\"rub\">Nemeses</span>" + J.mc_join(J.mc_map(L_, _f1), "")) + "</div>")

static func gateHTML(i = null):
	var nat = L_Screens.gate_place(i)   # R55: the native card's place
	if nat != null:
		return nat
	if (J.eq(i, L_GameData.ABBEY) and not J.t(L_GameAbbey.abbeyOpen())):
		return (abbeyDoorHTML() if J.t(L_GameAbbey.throneDown()) else "")
	var D_ = J.gi(L_GameData.DUNGEONS, i)
	var R = J.gi(L_GameData.RK, i)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var locked = L_GameAbbey.gateLocked(i)
	var rec = L_GameData.tierRec(i, (0.0 if (locked is Array or locked is Dictionary or (locked and locked == locked)) else L_GameGateRules.heatOf(i)))
	var diff = (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - J.n(rec))
	var danger = ("Locked" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else ("Deadly" if J.lt(diff, (-2.0)) else ("Hard" if J.lt(diff, 0.0) else ("Fair" if J.le(diff, 3.0) else "Easy"))))
	var met = L_UiPanels.bossMet(i)
	var stars = L_UiPanels.gateStars(i)
	var _t1 = (J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast") if J.t((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec"))) else (L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")))
	var best = (J.gi(J.g((L_GameData.S.get("rec") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rec")), "fast"), i) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var det = J.eq((L_UiIcons.ui.get("gdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gdet")), i)
	var GL = (J.gi(L_Scenes.BOSS_LOOK, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)) if J.t(J.gi(L_Scenes.BOSS_LOOK, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))) else ["#1a1714", "#5a4a3a"])
	L_Scenes.scThumbs()
	var _f2 = func(M = null):
		return (((((((((((((((((("<div role=\"note\" class=\"curse-line\" title=\"Cursed: " + J.s((M.get("name") if M is Dictionary else J.g(M, "name")))) + ". ") + J.s((M.get("desc") if M is Dictionary else J.g(M, "desc")))) + " ") + J.s(L_GameGateRules.MOD_REWARD)) + "\"><b class=\"curse-tag\"><i aria-hidden=\"true\">&#9760;</i> ") + J.s((M.get("name") if M is Dictionary else J.g(M, "name")))) + "</b> Foes +") + J.s(J.m_round(((J.n(L_GameGateRules.CURSE_FOE) - 1.0) * 100.0)))) + "% &middot; gold x") + J.s(L_GameGateRules.MOD_GOLD)) + " &middot; XP +") + J.s(J.m_round(((J.n(L_GameGateRules.MOD_XP) - 1.0) * 100.0)))) + "% &middot; gear +") + J.s(J.m_round(((J.n(L_GameGateRules.MOD_DROP) - 1.0) * 100.0)))) + "%") + ((" &middot; Foes Lv " + J.s((J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - J.n(L_GameGateRules.CURSE_GAP)))) if (((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))) and J.gt((J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - J.n(L_GameGateRules.CURSE_GAP)), J.g(J.gi(L_GameData.RK, i), "lv"))) else "")) + "</div>")
	var _f3 = func(x = null, lv = null):
		return ((((((((((("<span role=\"listitem\" class=\"g-star h" + J.s(lv)) + (" on" if J.t(J.gi(stars, lv)) else "")) + "\" title=\"") + J.s((x.get("name") if x is Dictionary else J.g(x, "name")))) + (": cleared" if J.t(J.gi(stars, lv)) else ": not cleared yet")) + "\">") + "<i aria-hidden=\"true\">") + ("&#9733;" if J.t(J.gi(stars, lv)) else "&#9734;")) + "</i> ") + J.s((x.get("name") if x is Dictionary else J.g(x, "name")))) + "</span>")
	var _f4 = func(sq = null):
		return (((((("<div class=\"raid-odds\" title=\"" + J.s(J.g((sq[0] if sq is Array and sq.size() > 0 else J.gi(sq, 0.0)), "nick"))) + " and ") + J.s(((float(sq.size()) if sq is Array else J.length_(sq)) - 1.0))) + " of your strongest; set the squad on the War table\">Raid odds ") + J.s(J.m_round((J.n(L_GameSkillsMarket.raidOdds(sq, i)) * 100.0)))) + "%</div>")
	return ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("<div class=\"gate" + (" locked" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else "")) + (" cursed" if J.t(L_GameGateRules.gateMod(i)) else "")) + "\" style=\"--g1:") + J.s((GL[0] if GL is Array and GL.size() > 0 else J.gi(GL, 0.0)))) + ";--g2:") + J.s((GL[1] if GL is Array and GL.size() > 1 else J.gi(GL, 1.0)))) + "\">") + "<div class=\"g-head gs-g") + J.s(i)) + "\" aria-hidden=\"true\">") + ((((J.s(L_UiPanels.G_SEAL) + "<span class=\"g-sealtxt\">Sealed &middot; Lv ") + J.s((R.get("unlock") if R is Dictionary else J.g(R, "unlock")))) + "</span>") if (locked is Array or locked is Dictionary or (locked and locked == locked)) else "")) + ((("<span class=\"g-por gate-mark\">" + J.s(L_UiIcons.ico(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), i, {"boss": true}))) + "</span>") if (met is Array or met is Dictionary or (met and met == met)) else (("<span class=\"g-por unknown\">" + J.s(L_UiPanels.G_UNKNOWN)) + "</span>"))) + "</div>") + "<div class=\"badge r") + J.s(i)) + "\">") + J.s(J.gi(L_GameData.RANKS, i))) + "</div><div class=\"g-body\"><h3>") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + "</h3>") + J.s((J.fcall(_f2, [J.gi(L_GameGateRules.MODS, L_GameGateRules.gateMod(i))]) if J.t(L_GameGateRules.gateMod(i)) else ""))) + J.s(rwLineHTML(i))) + J.s(L_GameDeep.dpGateLine(i))) + "<div class=\"g-stars\" role=\"list\" aria-label=\"Clears by difficulty\">") + J.mc_join(J.mc_map(L_GameGateRules.HEAT, _f3), "")) + ((((((("<span class=\"g-best\" title=\"Your fastest clear of this gate, day " + J.s((best.get("day") if best is Dictionary else J.g(best, "day")))) + ((", " + J.s(J.g(J.gi(L_GameGateRules.HEAT, (best.get("heat") if best is Dictionary else J.g(best, "heat"))), "name"))) if J.t((best.get("heat") if best is Dictionary else J.g(best, "heat"))) else "")) + "\">Best ") + J.s((best.get("t") if best is Dictionary else J.g(best, "t")))) + (" turn" if J.eq((best.get("t") if best is Dictionary else J.g(best, "t")), 1.0) else " turns")) + "</span>") if (best is Array or best is Dictionary or (best and best == best)) else "")) + "</div>") + "<p>") + J.s((D_.get("blurb") if D_ is Dictionary else J.g(D_, "blurb")))) + "</p>") + "<div class=\"meta\">") + (("Opens at level " + J.s((R.get("unlock") if R is Dictionary else J.g(R, "unlock")))) if (locked is Array or locked is Dictionary or (locked and locked == locked)) else (((("<span class=\"danger-" + J.mc_toLowerCase(danger)) + "\">") + J.s(danger)) + " for you</span>"))) + " &middot; <span class=\"rec-lv\" title=\"Most necromancers clear this gate") + ((" on " + J.s(J.g(J.gi(L_GameGateRules.HEAT, L_GameGateRules.heatOf(i)), "name"))) if (J.t(L_GameGateRules.heatOf(i)) and not (locked is Array or locked is Dictionary or (locked and locked == locked))) else "")) + " from this hero level\">Recommended Lv ") + J.s(rec)) + "+</span>") + ((" &middot; " + J.s(L_UiPanels.armorTag(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), i)))) if J.t(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), i)) else "")) + " &middot; ") + J.s(L_UiPanels.resTag(J.gi(L_GameData.GATE_RES, i), J.gi(L_GameData.GATE_HITS, i)))) + " &middot; Boss: <b>") + J.s((J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0) if (met is Array or met is Dictionary or (met and met == met)) else "???"))) + "</b>") + J.s((J.fcall(_f4, [L_GameSkillsMarket.bestSquad()]) if (((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and J.mc_includes(L_GameSkillsMarket.raidGates(), i)) and J.t(L_GameSkillsMarket.bestSquad())) and not J.t(J.length_(L_GameSkillsMarket.raidOrders()))) else ""))) + J.s(heatHTML(i))) + ((((("<div class=\"farm-line dim\" title=\"Rewards here " + J.s(J.m_round((J.n(L_GameGateRules.gateFarm(i)) * 100.0)))) + "% on Normal at your level; Hard and up pay in full.\">Rewards ") + J.s(J.m_round((J.n(L_GameGateRules.gateFarm(i)) * 100.0)))) + "% &middot; Hard+ full</div>") if J.lt(L_GameGateRules.gateFarm(i), 1.0) else "")) + "</div>") + "<button class=\"linkbtn g-detb\" data-a=\"gdet\" data-k=\"") + J.s(i)) + "\" aria-expanded=\"") + J.s(det)) + "\">") + ("Hide details" if (det is Array or det is Dictionary or (det and det == det)) else "Details")) + "</button>") + J.s((gateDetHTML(i) if (det is Array or det is Dictionary or (det and det == det)) else ""))) + "</div>") + "<button class=\"btn ") + ("" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else "primary")) + "\" data-a=\"enter\" data-k=\"") + J.s(i)) + "\"") + (" disabled" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else (((" disabled title=\"Too far for the watches left today: every " + J.s(L_GameMap.MAP_STEP)) + " steps on the road spend a watch\"") if (not J.t(L_GameMap.mapCan(L_GameMap.gateNode(i))) and J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) else ""))) + ">") + (("Reach Lv " + J.s((R.get("unlock") if R is Dictionary else J.g(R, "unlock")))) if (locked is Array or locked is Dictionary or (locked and locked == locked)) else (("Enter" + ((" &middot; " + J.s(J.g(J.gi(L_GameGateRules.HEAT, L_GameGateRules.heatOf(i)), "name"))) if J.t(L_GameGateRules.heatOf(i)) else "")) + J.s(L_UiMap.tripTag(L_GameMap.gateNode(i)))))) + "</button>") + ((((("<button class=\"btn sweep-b\" data-a=\"sweep\" data-k=\"" + J.s(i)) + "\" title=\"Win the whole run at once: one watch, kill XP at ") + J.s(J.m_round((J.n(L_GameKits.SWEEP_XP) * 100.0)))) + "%, gold, trophies and gear as usual; nothing raised, no events or doors. A secret master or the rival stops it at the boss room.\">Sweep &middot; 1 watch</button>") if J.t(L_GameKits.sweepOk(i)) else "")) + "</div>")

static func gateDetHTML(i = null):
	var D_ = J.gi(L_GameData.DUNGEONS, i)
	var _f1 = func(n = null):
		var _t2 = (J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0)
	var kn = _f1
	var _f3 = func(m = null):
		return (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))
	var foes = J.mc_concat(J.mc_map((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f3), [J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)])
	var _f4 = func(n_1 = null):
		return J.ge(J.fcall(kn, [n_1]), L_GameData.KNOW_AT)
	var studied = J.length_(J.mc_filter(foes, _f4))
	var met = L_UiPanels.bossMet(i)
	var H = J.gi(L_GameGateRules.HEAT, L_GameGateRules.heatOf(i))
	var boss = ((("<span class=\"g-boss\">" + J.s(L_UiIcons.ico(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), i, {"boss": true}))) + "</span>") if (met is Array or met is Dictionary or (met and met == met)) else "<span class=\"g-boss unknown\" aria-hidden=\"true\">?</span>")
	var st = ("Beaten" if ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i))) else ("Met, not yet beaten" if (met is Array or met is Dictionary or (met and met == met)) else "Unknown: reach its room to see it"))
	var _f5 = func(w = null, t = null):
		return ((((J.s(J.gi(L_GameData.TIERS, t)) + " ") + J.s(w)) + "%") if (w is Array or w is Dictionary or (w and w == w)) else "")
	return ((((((((((((((((((((((("<div class=\"g-det\">" + J.s(boss)) + "<div class=\"g-rows\">") + "<div><b>Boss</b><span>") + (((J.s(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)) + " &middot; ") + J.s(J.g(J.gi(L_GameData.ROLES, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 1.0)), "label"))) if (met is Array or met is Dictionary or (met and met == met)) else "???")) + " &middot; ") + J.s(st)) + "</span></div>") + "<div><b>Studied</b><span>") + J.s(studied)) + "/") + J.s((float(foes.size()) if foes is Array else J.length_(foes)))) + " foes") + (((" &middot; " + J.s(L_GameData.KNOW_AT)) + " kills each to study") if J.lt(studied, (float(foes.size()) if foes is Array else J.length_(foes))) else "")) + "</span></div>") + "<div><b>Gear</b><span>") + (J.mc_join(J.mc_filter(J.mc_map(J.gi(L_GameData.TIER_W, i), _f5), J.builtin("Boolean")), " &middot; ") if (studied is Array or studied is Dictionary or (studied and studied == studied)) else "Tier mix unknown. Study an enemy here to learn it.")) + ((((" &middot; x" + J.s((H.get("drop") if H is Dictionary else J.g(H, "drop")))) + " on ") + J.s((H.get("name") if H is Dictionary else J.g(H, "name")))) if ((H is Array or H is Dictionary or (H and H == H)) and J.t(L_GameGateRules.heatOf(i))) else "")) + "</span></div>") + ((("<div class=\"g-rules\"><b>Rules</b><span>" + J.mc_join(L_GameGateRules.heatRules(L_GameGateRules.heatOf(i)), " ")) + "</span></div>") if J.t(L_GameGateRules.heatOf(i)) else "")) + "<div><b>Clear bonus</b><span>") + J.mc_toLocaleString(J.m_round((J.n(J.g(J.gi(L_GameData.RK, i), "clear")) * J.n(L_GameGateRules.gateFarm(i)))))) + " XP</span></div>") + "</div></div>")

static func heatHTML(i = null):
	var mx = L_GameGateRules.heatMax(i)
	if not (mx is Array or mx is Dictionary or (mx and mx == mx)):
		return ""
	var cur = L_GameGateRules.heatOf(i)
	var H = J.gi(L_GameGateRules.HEAT, cur)
	var nm = L_GamePlayer.T_(("nm" + J.s(i)))
	var _f1 = func(x = null, lv = null):
		return ((((((((((((((((("<button class=\"chip-btn" + (" on" if J.eq(lv, cur) else "")) + "\" data-a=\"heat\" data-k=\"") + J.s(i)) + "|") + J.s(lv)) + "\"") + (((" disabled title=\"Clear the gate on " + J.s(J.g(J.gi(L_GameGateRules.HEAT, (J.n(lv) - 1.0)), "name"))) + " first\"") if J.gt(lv, mx) else (((" title=\"" + J.mc_join(L_GameGateRules.heatRules(lv), " ")) + "\"") if (lv is Array or lv is Dictionary or (lv and lv == lv)) else ""))) + " aria-pressed=\"") + J.s(J.eq(lv, cur))) + "\">") + J.s(L_UiPanels.heatMarks(lv))) + J.s((x.get("name") if x is Dictionary else J.g(x, "name")))) + " <span class=\"chip-lv\" title=\"Recommended Lv ") + J.s(L_GameData.tierRec(i, lv))) + "+\">") + J.s(L_GameData.tierRec(i, lv))) + "+</span></button>")
	return (((("<div class=\"heat\" role=\"group\" aria-label=\"Difficulty\">" + J.mc_join(J.mc_map(L_GameGateRules.HEAT, _f1), "")) + ((((((("<span class=\"nm-mark\" title=\"Cleared on Nightmare " + J.s(nm)) + " time") + ("s" if J.gt(nm, 1.0) else "")) + "\">&#9760; Nightmare") + ((" x" + J.s(nm)) if J.gt(nm, 1.0) else "")) + "</span>") if (nm is Array or nm is Dictionary or (nm and nm == nm)) else "")) + (((((((((("<div class=\"heat-note\">Foes x" + J.s((H.get("foe") if H is Dictionary else J.g(H, "foe")))) + " &middot; XP x") + J.s((H.get("xp") if H is Dictionary else J.g(H, "xp")))) + " &middot; gold x") + J.s(J.g(H, "gold"))) + " &middot; gear x") + J.s((H.get("drop") if H is Dictionary else J.g(H, "drop")))) + (((((((((((((" <b class=\"bad\" title=\"Cursed and " + J.s((H.get("name") if H is Dictionary else J.g(H, "name")))) + ": the curse feeds on it: foes x") + J.s(L_GameGateRules.DAMNED_FOE)) + ", rewards x") + J.s(L_GameGateRules.DAMNED)) + ".\"><i aria-hidden=\"true\">&#9760;</i> Curse + ") + J.s((H.get("name") if H is Dictionary else J.g(H, "name")))) + ": foes x") + J.s(L_GameGateRules.DAMNED_FOE)) + " &middot; rewards x") + J.s(L_GameGateRules.DAMNED)) + "</b>") if J.t(L_GameGateRules.gateMod(i)) else "")) + "</div>") if (cur is Array or cur is Dictionary or (cur and cur == cur)) else "")) + "</div>")

static func abbeyDoorHTML():
	var D_ = J.gi(L_GameData.DUNGEONS, L_GameData.ABBEY)
	var A_ = L_GameAbbey.abbeyState()
	var GL = (J.gi(L_Scenes.BOSS_LOOK, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)) if J.t(J.gi(L_Scenes.BOSS_LOOK, J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0))) else ["#1a1714", "#5a4a3a"])
	var _f1 = func(k = null):
		var K = J.gi(L_GameAbbey.ABBEY_KEYS, k)
		var ps = J.mcall(K, "parts", [])
		var _f2 = func(p = null):
			return (p[1] if p is Array and p.size() > 1 else J.gi(p, 1.0))
		var n = J.length_(J.mc_filter(ps, _f2))
		var _f3 = func(p_1 = null):
			return (((((("<li class=\"" + ("ok" if J.t((p_1[1] if p_1 is Array and p_1.size() > 1 else J.gi(p_1, 1.0))) else "dim")) + "\"><i aria-hidden=\"true\">") + ("&#10003;" if J.t((p_1[1] if p_1 is Array and p_1.size() > 1 else J.gi(p_1, 1.0))) else "&#9675;")) + "</i> ") + J.s((p_1[0] if p_1 is Array and p_1.size() > 0 else J.gi(p_1, 0.0)))) + "</li>")
		return (((((((((("<div class=\"key-slot" + (" on" if J.t(J.gi((A_.get("keys") if A_ is Dictionary else J.g(A_, "keys")), k)) else "")) + "\"><b>") + J.s((K.get("name") if K is Dictionary else J.g(K, "name")))) + "</b> <span class=\"dim num\">") + J.s(n)) + "/") + J.s((float(ps.size()) if ps is Array else J.length_(ps)))) + "</span><ul>") + J.mc_join(J.mc_map(ps, _f3), "")) + "</ul></div>")
	var slot = _f1
	return ((((((((((((((((((((("<div class=\"gate locked abbey-door\" style=\"--g1:" + J.s((GL[0] if GL is Array and GL.size() > 0 else J.gi(GL, 0.0)))) + ";--g2:") + J.s((GL[1] if GL is Array and GL.size() > 1 else J.gi(GL, 1.0)))) + "\"><div class=\"g-head gs-g") + J.s(L_GameData.ABBEY)) + "\" aria-hidden=\"true\">") + J.s(L_UiPanels.G_SEAL)) + "<span class=\"g-sealtxt\">Sealed &middot; two keys</span></div>") + "<div class=\"badge r") + J.s(L_GameData.ABBEY)) + "\">") + J.s(J.gi(L_GameData.RANKS, L_GameData.ABBEY))) + "</div><div class=\"g-body\"><h3>") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + "</h3><p>") + J.s((D_.get("blurb") if D_ is Dictionary else J.g(D_, "blurb")))) + "</p>") + "<p class=\"lede\">A door in the riverbed, bound in chain. Either key opens it.</p><div class=\"key-slots\">") + J.mc_join(J.mc_map(L_GameAbbey.abbeyKeyIds(), slot), "")) + "</div></div>") + "<button class=\"btn\" disabled>Sealed</button></div>")

static func rwLineHTML(i = null):
	var W = (J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw") if J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) else (L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))
	if ((not J.eq(L_GameAsc.rwGate(), i)) or not (W is Array or W is Dictionary or (W and W == W))):
		return ""
	var _f1 = func(k = null, j = null):
		return ((("Ink-Wet " + J.s(k)) + ": ") + J.s(J.g(J.gi(L_GameKits.KITS, J.gi((W.get("kits") if W is Dictionary else J.g(W, "kits")), j)), "name")))
	return ((((((("<div role=\"note\" class=\"curse-line rw-line\" title=\"This cycle the Ledger wrote over this gate. Its boss is in Ledger form with " + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (W.get("mv") if W is Dictionary else J.g(W, "mv"))), "name"))) + " borrowed from another gate, its heart paid twice. ") + J.mc_join(J.mc_map((W.get("foes") if W is Dictionary else J.g(W, "foes")), _f1), "; ")) + ", 15% more HP, trophies twice.") + "\"><b class=\"curse-tag rw-tag\"><i aria-hidden=\"true\">&#10070;</i> Written over</b> ") + ("Cleared this cycle" if J.t((W.get("clr") if W is Dictionary else J.g(W, "clr"))) else "Ledger-form boss &middot; two Ink-Wet kinds")) + "</div>")

static func towerHTML():
	var _P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var T_ = (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))
	var st = L_GameData.towerStarts()
	var locked = (not J.t(L_GamePhasesTown.towerOpen()))
	var noWatch = J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)
	var _f1 = func(n = null, i = null):
		return {"f": (J.n(J.add(i, 1.0)) * 10.0), "name": n}
	var bosses = J.mc_map(L_GameData.TW_BOSS, _f1)
	var h = [null]
	var twhero_ = "<div class=\"tw-hero\"><b>Highest floor " + J.s((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))) + " / 100</b><div class=\"tw-prog\"><i style=\"width:" + J.s(J.m_min_v([100.0, (T_.get("best") if T_ is Dictionary else J.g(T_, "best"))])) + "%\"></i></div>" + "<div class=\"u-sub\">Uniques claimed " + J.s(J.length_(J.call_static("Object", "keys", [(T_.get("got") if T_ is Dictionary else J.g(T_, "got"))]))) + " / " + J.s((float(L_GameData.TW_UNIQ.size()) if L_GameData.TW_UNIQ is Array else J.length_(L_GameData.TW_UNIQ))) + "</div></div>"
	h[0] = ((((((((((((("<section class=\"win\" aria-labelledby=\"h-tw\"><h2 class=\"win-h\" id=\"h-tw\">The Hell Tower</h2>" + ("" if L_Screens.native else "<h3 class=\"win-title\">One hundred floors. Every floor is harder than the last.</h3>")) + J.s(L_UiPanels.brief("tower", (((("A separate climb from the gates. Each floor is a single fight; between floors you raise the dead and climb on. A warden waits on every tenth floor and carries a unique item. The first time you break a warden its unique is guaranteed. After that it drops " + J.s(J.m_round((J.n((L_GameData.TW.get("repeat") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "repeat"))) * 100.0)))) + "% of the time, as gold if you already carry it. Wardens grow wrathful if the fight drags on. A climb uses one watch, and floors you have cleared become checkpoints.") + (((" Tower foes wear " + J.s(J.m_round((J.n((L_GameData.TW.get("armor") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "armor"))) * 100.0)))) + "% armor.") if J.t((L_GameData.TW.get("armor") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "armor"))) else "")) + ""), "lede"))) + J.s(L_Screens.tower_place(T_, bosses, twhero_)))))))))))) + "<p class=\"group-h\">Begin the climb from</p>")
	if (locked is Array or locked is Dictionary or (locked and locked == locked)):
		h[0] = (J.s(h[0]) + (((("<p class=\"lede bad\">The Tower opens once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared, from level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))) + ".</p>"))
		pass
	else:
		var _f2 = func(f = null):
			return (((((((("<button class=\"btn" + (" primary" if J.eq(f, J.gi(st, ((float(st.size()) if st is Array else J.length_(st)) - 1.0))) else "")) + "\" data-a=\"tower\" data-k=\"") + J.s(f)) + "\"") + (" disabled" if (noWatch is Array or noWatch is Dictionary or (noWatch and noWatch == noWatch)) else "")) + ">Floor ") + J.s(f)) + "</button>")
		h[0] = (J.s(h[0]) + ((((((((((("<div class=\"chips\">" + J.mc_join(J.mc_map(st, _f2), "")) + "</div>") + "<p class=\"q-note\"><span class=\"rec-lv\">Floor ") + J.s(J.gi(st, ((float(st.size()) if st is Array else J.length_(st)) - 1.0)))) + ": Recommended Lv ") + J.s(L_GameData.recLv(J.gi(st, ((float(st.size()) if st is Array else J.length_(st)) - 1.0))))) + "+</span> &middot; ") + J.s(L_UiPanels.resTag(L_GameData.TOWER_RES, L_GameData.TOWER_HITS))) + " &middot; ") + ("<span class=\"bad\">No watches left</span>" if (noWatch is Array or noWatch is Dictionary or (noWatch and noWatch == noWatch)) else "1 watch")) + "</p>"))
		pass
	h[0] = (J.s(h[0]) + ((((("<div class=\"tw-hero abyss\"><b>The Abyss &middot; floor " + J.s(((T_.get("best") if T_ is Dictionary else J.g(T_, "best")) if J.gt((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), 100.0) else "101"))) + "+</b><div class=\"u-sub\" title=\"Abaddon is dead, but the Tower goes on. Past floor 100 every floor is harder than the last, forever. Each tenth floor holds an abyssal warden that leaves gold and a legendary.\">Endless &middot; every 10th floor: gold + legendary &middot; Record ") + J.s((T_.get("best") if T_ is Dictionary else J.g(T_, "best")))) + "</div></div>") if J.ge((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), 100.0) else "<p class=\"q-note\">Beyond floor 100 lies the Abyss, a climb with no top.</p>"))
	h[0] = (J.s(h[0]) + "<p class=\"group-h\">The wardens</p><div class=\"items\">")
	var _f3 = func(b = null):
		var seen = J.ge((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), (J.n((b.get("f") if b is Dictionary else J.g(b, "f"))) - 10.0))
		var ids = (J.gi(L_GameData.TW_IDS, (b.get("f") if b is Dictionary else J.g(b, "f"))) if J.t(J.gi(L_GameData.TW_IDS, (b.get("f") if b is Dictionary else J.g(b, "f")))) else [])
		if L_Screens.native and not J.t(seen): return null   # B1: the climb above shows them as "?" already
		var fin_ = J.eq((b.get("f") if b is Dictionary else J.g(b, "f")), 100.0)
		var _f4 = func(id = null):
			var _d = J.gi(L_GameData.ITEM, id)
			var got = J.gi((T_.get("got") if T_ is Dictionary else J.g(T_, "got")), id)
			return L_UiPanels.itemCard({"id": id}, ("<span class=\"tw-got\">Owned</span>" if (got is Array or got is Dictionary or (got and got == got)) else ""))
		h[0] = (J.s(h[0]) + (((((((((((("<div class=\"tw-row" + ("" if (seen is Array or seen is Dictionary or (seen and seen == seen)) else " locked")) + (" final" if (fin_ is Array or fin_ is Dictionary or (fin_ and fin_ == fin_)) else "")) + "\">") + J.s((L_UiIcons.ico((b.get("name") if b is Dictionary else J.g(b, "name")), 5.0, {"boss": true}) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else (("<span class=\"ico unk\" aria-hidden=\"true\"><svg viewBox=\"0 0 64 64\">" + J.s(J.gi(L_UiIcons.IC, "?"))) + "</svg></span>")))) + "<div><div class=\"tw-fl\">Floor ") + J.s((b.get("f") if b is Dictionary else J.g(b, "f")))) + (" &middot; defeated" if J.ge((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), (b.get("f") if b is Dictionary else J.g(b, "f"))) else "")) + "</div><h4>") + J.s(((b.get("name") if b is Dictionary else J.g(b, "name")) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else "???"))) + "</h4>") + (((((((((("<div class=\"u-sub\"" + (" title=\"The final warden. It drops three uniques and is the hardest thing in the game.\"" if (fin_ is Array or fin_ is Dictionary or (fin_ and fin_ == fin_)) else "")) + "><span class=\"rec-lv\">Recommended Lv ") + J.s(L_GameData.recLv((b.get("f") if b is Dictionary else J.g(b, "f"))))) + "+</span> &middot; ") + ("3 uniques" if (fin_ is Array or fin_ is Dictionary or (fin_ and fin_ == fin_)) else "1 unique")) + "</div>") + "<div class=\"tw-uq\">") + J.mc_join(J.mc_map(ids, _f4), "")) + "</div>") if (seen is Array or seen is Dictionary or (seen and seen == seen)) else (("<div class=\"u-sub\">Reach floor " + J.s((J.n((b.get("f") if b is Dictionary else J.g(b, "f"))) - 9.0))) + " to learn what waits here.</div>"))) + "</div></div>"))
	J.mc_forEach(bosses, _f3)
	return (J.s(h[0]) + "</div></section>")

static func prepHTML():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return ""
	var _f1 = func(id = null):
		return J.gt(L_GameBrew.stashN(id), 0.0)
	var have = _f1
	var p = ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {})
	var _f2 = func(kind = null):
		var _f3 = func(id_1 = null):
			var _t5 = ((not J.t(J.g(J.gi(L_GameBrew.BREWS, id_1), "use"))) if J.t(J.eq(J.g(J.gi(L_GameBrew.BREWS, id_1), "kind"), kind)) else J.eq(J.g(J.gi(L_GameBrew.BREWS, id_1), "kind"), kind))
			var _t6 = _t5
			if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)):
				var _t7 = J.fcall(have, [id_1])
				_t6 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else J.eq(J.gi(p, kind), id_1))
			return _t6
		var ids = J.mc_filter(L_GameBrew.BREW_IDS, _f3)
		if not J.t((float(ids.size()) if ids is Array else J.length_(ids))):
			return ""
		var _f8 = func(id_2 = null):
			return (((((((((((("<button class=\"btn small" + (" primary" if J.eq(J.gi(p, kind), id_2) else "")) + "\" data-a=\"prep\" data-k=\"") + J.s(kind)) + "|") + J.s(id_2)) + "\" aria-pressed=\"") + J.s(J.eq(J.gi(p, kind), id_2))) + "\">") + J.s(J.g(J.gi(L_GameBrew.BREWS, id_2), "name"))) + " &times;") + J.s(L_GameBrew.stashN(id_2))) + "</button>")
		if L_Screens.native:   # R69: the kind's brews as vessels to arm
			var ts := []
			for id_3 in J.to_array(ids):
				ts.append({"k": J.s(kind) + "|" + J.s(id_3), "name": L_Screens.tx(J.g(J.gi(L_GameBrew.BREWS, id_3), "name")), "n": int(J.n(L_GameBrew.stashN(id_3))),
					"sel": J.eq(J.gi(p, kind), id_3), "tip": L_Screens.tx(J.g(J.gi(L_GameBrew.BREWS, id_3), "desc")) if J.t(J.g(J.gi(L_GameBrew.BREWS, id_3), "desc")) else ""})
			return L_Screens.prep_place(J.s(kind), L_Screens.tx(J.gi(L_GameBrew.BREW_KIND_NAME, kind)), ts)
		return (((("<div class=\"chips\"><span class=\"u-sub\">" + J.s(J.gi(L_GameBrew.BREW_KIND_NAME, kind))) + ":</span>") + J.mc_join(J.mc_map(ids, _f8), "")) + "</div>")
	var rows = J.mc_join(J.mc_map(L_GameBrew.PREP_KINDS, _f2), "")
	var burn = ((((("<div class=\"chips\"><button class=\"btn small\" data-a=\"burn\" data-k=\"ch_quiet\"" + ("" if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.t(J.g(L_GamePhasesTown.sg(), "next"))) else " disabled")) + ">Burn a Quiet Grave &times;") + J.s(L_GameBrew.stashN("ch_quiet"))) + "</button></div>") if J.t(L_GameBrew.stashN("ch_quiet")) else "")
	if ((not (rows is Array or rows is Dictionary or (rows and rows == rows)) and not (burn is Array or burn is Dictionary or (burn and burn == burn))) and not J.t((p.get("soul") if p is Dictionary else J.g(p, "soul")))):
		return ""
	return (((((("<div class=\"prep\"><p class=\"group-h\">Run prep</p>" + J.s(L_UiPanels.brief("prep", "Armed brews go with your next gate run, one of each kind, while your stash lasts. A banner goes with each raid you order tonight.", "q-note"))) + J.s(rows)) + J.s(L_UiPanels.psClothHTML())) + J.s(burn)) + ("<p class=\"q-note\">A Soul from the black market waits for your next run.</p>" if J.t((p.get("soul") if p is Dictionary else J.g(p, "soul"))) else "")) + "</div>")

static func trialHTML():
	if not J.t(L_GameRivalTrials.trialOpen()):
		return ""
	var p = L_GameRivalTrials.trialPlan()
	var T_ = L_GameRivalTrials.tri()
	var wb = L_GameRivalTrials.trialBestWeek()
	var w = L_GameRivalTrials.trialWeek()
	var left = (7.0 - J.mod((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0))
	var h = (("<section class=\"win trial-w\" aria-labelledby=\"h-trial\"><h2 class=\"win-h\" id=\"h-trial\">Trial &middot; Week " + J.s(w)) + "</h2><h3 class=\"win-title\">The same four rooms for everyone who tries this week</h3>")
	if not (p is Array or p is Dictionary or (p and p == p)):
		return (J.s(h) + "<p class=\"lede\">No gate you have cleared in this book stands open to you yet. Clear one, and the week&#39;s Trial waits there.</p></section>")
	var _f1 = func(k = null):
		return (((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameGateRules.MODS, k), "name"))) + "</h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GameGateRules.MODS, k), "desc"))) + "</div></div></div>")
	var tsub_ = J.s(J.g(J.gi(L_GameGateRules.HEAT, (p.get("tier") if p is Dictionary else J.g(p, "tier"))), "name")) + " &middot; foes from Lv " + J.s((p.get("lv") if p is Dictionary else J.g(p, "lv"))) + " &middot; " + J.s(left) + " day" + ("" if (left is float and left == 1.0) else "s") + " left this week"
	var titems_ = "<div class=\"items\"><div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.DUNGEONS, (p.get("di") if p is Dictionary else J.g(p, "di"))), "name")) + "</h4><div class=\"u-sub\">" + tsub_ + "</div></div></div>" + J.mc_join(J.mc_map((p.get("mods") if p is Dictionary else J.g(p, "mods")), _f1), "") + "</div>"
	h = (J.s(h) + ((((((((((((((((((((((((((((((((J.s(L_Screens.trial_place(p, left, tsub_, titems_)))))))))))))) + "<p class=\"q-note\">Four rooms, no doors, no events, no raising. Potions, skills and orders as usual. Score: turns taken plus ") + J.s(L_GameRivalTrials.TRIAL_DOWN)) + " for each minion downed; lower is better. A fall scores nothing. The first completion each week pays gold and bone dust like one clear of the gate.</p>") + "<p class=\"q-note\">Par ") + J.s(L_GameRivalTrials.TRIAL_PAR)) + ": the first score at or under it this week also pays ") + J.s(L_GameRivalTrials.trialHearts((p.get("tier") if p is Dictionary else J.g(p, "tier"))))) + " Heart") + ("" if J.eq(L_GameRivalTrials.trialHearts((p.get("tier") if p is Dictionary else J.g(p, "tier"))), 1.0) else "s")) + " of ") + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (p.get("di") if p is Dictionary else J.g(p, "di"))), "boss"), 0.0))) + " (for Awakening)") + (". <span class=\"ok\">Paid this week.</span>" if ((wb is Array or wb is Dictionary or (wb and wb == wb)) and J.t((wb.get("hp") if wb is Dictionary else J.g(wb, "hp")))) else ".")) + "</p>") + "<div class=\"items\"><div class=\"tt-row\"><div><h4>Your best this week</h4></div><div class=\"rec-v\">") + ((((("<b>" + J.s((wb.get("s") if wb is Dictionary else J.g(wb, "s")))) + "</b> <span class=\"dim\">&middot; day ") + J.s((wb.get("day") if wb is Dictionary else J.g(wb, "day")))) + "</span>") if (wb is Array or wb is Dictionary or (wb and wb == wb)) else "<span class=\"dim\">not yet</span>")) + "</div></div>") + "<div class=\"tt-row\"><div><h4>Your best ever</h4></div><div class=\"rec-v\">") + ((((("<b>" + J.s(J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "s"))) + "</b> <span class=\"dim\">&middot; day ") + J.s(J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "day"))) + "</span>") if J.t((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))) else "<span class=\"dim\">not yet</span>")) + "</div></div></div>"))
	var why = ("You have tried the Trial today. Come back tomorrow." if J.eq((T_.get("day") if T_ is Dictionary else J.g(T_, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else ("No watches left today." if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) else ((("This gate opens at level " + J.s(J.g(J.gi(L_GameData.RK, (p.get("di") if p is Dictionary else J.g(p, "di"))), "unlock"))) + ".") if J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, (p.get("di") if p is Dictionary else J.g(p, "di"))), "unlock")) else "")))
	if L_Screens.native:   # B1: the gate, its rules and the way in; the scoring one press away
		var o := "<section class=\"win trial-w\" aria-labelledby=\"h-trial\"><h2 class=\"win-h\" id=\"h-trial\">Trial &middot; Week " + J.s(w) + "</h2>"
		o += J.s(L_Screens.trial_place(p, left, tsub_, titems_)) + (("<p class=\"q-note\">" + J.s(why) + "</p>") if J.t(why) else "")
		o += L_Screens.trial_best(wb, J.g(T_, "best"))
		var hn = L_GameRivalTrials.trialHearts(J.g(p, "tier"))
		o += "<p class=\"q-note\">Par " + J.s(L_GameRivalTrials.TRIAL_PAR) + ": the first score at or under it this week also pays " + J.s(hn) + " Heart" + ("" if J.eq(hn, 1.0) else "s") + " of " + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, J.g(p, "di")), "boss"), 0.0)) + " (for Awakening)" + (". <span class=\"ok\">Paid this week.</span>" if J.t(wb) and J.t(J.g(wb, "hp")) else ".") + "</p>"
		o += J.s(L_UiPanels.brief("trial", "Four rooms, no doors, no events, no raising. Potions, skills and orders as usual. Score: turns taken plus " + J.s(L_GameRivalTrials.TRIAL_DOWN) + " for each minion downed; lower is better. A fall scores nothing. The first completion each week pays gold and bone dust like one clear of the gate."))
		return o + "</section>"
	return ((((J.s(h) + ((("<p class=\"q-note\">" + J.s(why)) + "</p>") if (why is Array or why is Dictionary or (why and why == why)) else "")) + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"trial\"") + ("" if J.t(L_GameRivalTrials.trialReady()) else " disabled")) + ">Enter the Trial &middot; 1 watch</button></div></section>")

static func trialRecHTML():
	var T_ = (L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials"))
	if (not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) or (not J.t((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))) and not J.t(J.length_(((T_.get("log") if T_ is Dictionary else J.g(T_, "log")) if J.t((T_.get("log") if T_ is Dictionary else J.g(T_, "log"))) else []))))):
		return ""
	var _f1 = func(t = null, v = null):
		return (((("<div class=\"tt-row\"><div><h4>" + J.s(t)) + "</h4></div><div class=\"rec-v\">") + J.s(v)) + "</div></div>")
	var row = _f1
	var _f2 = func(x = null):
		return ((J.s(J.g(J.gi(L_GameData.DUNGEONS, (x.get("di") if x is Dictionary else J.g(x, "di"))), "name")) + ", ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, (x.get("t") if x is Dictionary else J.g(x, "t"))), "name")))
	var at = _f2
	var _f3 = func(x_1 = null):
		return J.fcall(row, [("Week " + J.s((x_1.get("w") if x_1 is Dictionary else J.g(x_1, "w")))), (((((("<b>" + J.s((x_1.get("s") if x_1 is Dictionary else J.g(x_1, "s")))) + "</b> <span class=\"dim\">&middot; ") + J.s(J.fcall(at, [x_1]))) + " &middot; day ") + J.s((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day")))) + "</span>")])
	return ((((("<p class=\"group-h\">Trials</p><p class=\"q-note\">Turns plus " + J.s(L_GameRivalTrials.TRIAL_DOWN)) + " per minion downed; lower is better.</p><div class=\"items\">") + J.s((J.fcall(row, ["Best ever", (((((((("<b>" + J.s(J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "s"))) + "</b> <span class=\"dim\">&middot; week ") + J.s(J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "w"))) + " &middot; ") + J.s(J.fcall(at, [(T_.get("best") if T_ is Dictionary else J.g(T_, "best"))]))) + " &middot; day ") + J.s(J.g((T_.get("best") if T_ is Dictionary else J.g(T_, "best")), "day"))) + "</span>")]) if J.t((T_.get("best") if T_ is Dictionary else J.g(T_, "best"))) else ""))) + J.mc_join(J.mc_map((T_.get("log") if T_ is Dictionary else J.g(T_, "log")), _f3), "")) + "</div>")

static func trialResultHTML(r = null):
	var t = (r.get("trialRes") if r is Dictionary else J.g(r, "trialRes"))
	if not (t is Array or t is Dictionary or (t and t == t)):
		return ""
	return (((((((((((((((((("<div class=\"trial-res\"><p class=\"group-h\">Score</p><div class=\"items\">" + "<div class=\"tt-row\"><div><h4>Turns taken</h4></div><div class=\"rec-v\"><b>") + J.s((t.get("turns") if t is Dictionary else J.g(t, "turns")))) + "</b></div></div>") + "<div class=\"tt-row\"><div><h4>Minions downed</h4></div><div class=\"rec-v\"><b>") + J.s((t.get("downs") if t is Dictionary else J.g(t, "downs")))) + "</b> <span class=\"dim\">&times; ") + J.s(L_GameRivalTrials.TRIAL_DOWN)) + " = ") + J.s((J.n((t.get("downs") if t is Dictionary else J.g(t, "downs"))) * J.n(L_GameRivalTrials.TRIAL_DOWN)))) + "</span></div></div>") + "<div class=\"tt-row\"><div><h4>Score</h4></div><div class=\"rec-v\"><b>") + J.s((t.get("s") if t is Dictionary else J.g(t, "s")))) + "</b>") + (" <span class=\"ok\">new best ever</span>" if J.t((t.get("record") if t is Dictionary else J.g(t, "record"))) else (" <span class=\"ok\">new best this week</span>" if J.t((t.get("better") if t is Dictionary else J.g(t, "better"))) else ""))) + "</div></div></div>") + ((((("<p class=\"q-note ok\">First completion this week: +" + J.s((t.get("g") if t is Dictionary else J.g(t, "g")))) + " gold, +") + J.s((t.get("d") if t is Dictionary else J.g(t, "d")))) + " bone dust.</p>") if J.t((t.get("g") if t is Dictionary else J.g(t, "g"))) else "<p class=\"q-note\">This week&#39;s reward has been paid.</p>")) + ((((((((("<p class=\"q-note ok\">Par " + J.s(L_GameRivalTrials.TRIAL_PAR)) + " beaten: +") + J.s((t.get("h") if t is Dictionary else J.g(t, "h")))) + " Heart") + ("" if J.eq((t.get("h") if t is Dictionary else J.g(t, "h")), 1.0) else "s")) + " of ") + J.s(J.gi(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "boss"), 0.0))) + ".</p>") if J.t((t.get("h") if t is Dictionary else J.g(t, "h"))) else ((("<p class=\"q-note\">Par is " + J.s(L_GameRivalTrials.TRIAL_PAR)) + ". Beat it for the week&#39;s hearts.</p>") if J.gt((t.get("s") if t is Dictionary else J.g(t, "s")), L_GameRivalTrials.TRIAL_PAR) else ""))) + "</div>")

