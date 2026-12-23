# Translated from src/ui-progression.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiProgression
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameProgression = preload("res://game/game_progression.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func _top():
	var _f1 = func(c = null):
		return J.eq((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), "skills")
	J.mc_splice(L_UiCodex.CODEX, (J.mc_findIndex(L_UiCodex.CODEX, _f1) + 1.0), 0.0, ["capstones", "Capstones"])
	var _f2 = func(c_1 = null):
		return J.eq((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0)), "titles")
	J.mc_splice(L_UiCodex.CODEX, J.mc_findIndex(L_UiCodex.CODEX, _f2), 0.0, ["pacts", "Pacts"])

static func ptsTxt(n = null):
	return ((J.s(n) + " point") + ("" if (n is float and n == 1.0) else "s"))

static func togglePact(k = null):
	if not J.t(J.gi(L_GameProgression.PACTS, k)):
		return null
	var a = L_GameProgression.cleanPacts(L_UiIcons.ui.get("ngpPacts"))
	var i = J.mc_indexOf(a, k)
	if J.ge(i, 0.0):
		J.mc_splice(a, i, 1.0)
	else:
		if J.lt((float(a.size()) if a is Array else J.length_(a)), L_GameProgression.PACT_MAX):
			J.mc_push(a, k)
	L_UiIcons.ui["ngpPacts"] = a

static func pactPickHTML():
	var sel = L_GameProgression.cleanPacts(L_UiIcons.ui.get("ngpPacts"))
	var rw = L_GameProgression.pactRw(sel)
	var _f1 = func(k = null):
		var A_ = J.gi(L_GameProgression.PACTS, k)
		var on = J.mc_includes(sel, k)
		return ((((((((((((((((((("<div class=\"tt-row" + (" on" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\"><div><h4>") + J.s((A_.get("name") if A_ is Dictionary else J.g(A_, "name")))) + " <span class=\"u-tag\">+") + J.s((A_.get("rw") if A_ is Dictionary else J.g(A_, "rw")))) + "%</span></h4><div class=\"u-sub\">") + J.s(J.mcall(A_, "desc", []))) + "</div></div>") + "<button class=\"btn small") + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"ngppact\" data-k=\"") + J.s(k)) + "\" aria-pressed=\"") + J.s(on)) + "\"") + (" disabled" if (not (on is Array or on is Dictionary or (on and on == on)) and J.ge((float(sel.size()) if sel is Array else J.length_(sel)), L_GameProgression.PACT_MAX)) else "")) + ">") + ("Sworn" if (on is Array or on is Dictionary or (on and on == on)) else "Swear")) + "</button></div>")
	return ((((((("<p class=\"q-note\">Swear up to " + J.s(L_GameProgression.PACT_MAX)) + " pacts for this cycle (optional). Each makes it harder and pays more; they last until the next New Game+.</p><div class=\"items\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameProgression.PACTS]), _f1), "")) + "</div>") + "<p class=\"q-note\">") + ((((((((J.s((float(sel.size()) if sel is Array else J.length_(sel))) + " of ") + J.s(L_GameProgression.PACT_MAX)) + " pacts: +") + J.s(rw)) + "% XP and gold, +") + J.s(J.div(J.n(rw), 2.0))) + "% gear drops.") if J.t((float(sel.size()) if sel is Array else J.length_(sel))) else "No pacts.")) + "</p>")

static func pactChipsHTML():
	var l = L_GameProgression.pactList()
	if not J.t((float(l.size()) if l is Array else J.length_(l))):
		return ""
	var _f1 = func(k = null):
		return (((("<span class=\"chip\" title=\"" + J.s(J.mcall(J.gi(L_GameProgression.PACTS, k), "desc", []))) + "\">") + J.s(J.g(J.gi(L_GameProgression.PACTS, k), "name"))) + "</span>")
	return (((("<div class=\"chips\">" + J.mc_join(J.mc_map(l, _f1), "")) + "<span class=\"chip\" title=\"Pacts sworn for this New Game+ cycle\">+") + J.s(L_GameProgression.pactRw())) + "% XP and gold</span></div>")

static func cxCapHTML():
	var on = L_GameProgression.capsOn()
	var cur = L_GameProgression.capPath()
	var h = J.add(L_UiCodex.cxP((((((("Every skill belongs to one of four paths: Bone, Blood, Frost and Rot. From level " + J.s(L_GameProgression.CAP_LV1)) + " the path with the most skill points spent (at least ") + J.s(L_GameProgression.CAP_MIN)) + ") grants its first capstone; from level ") + J.s(L_GameProgression.CAP_LV2)) + " it grants its second as well. Only one path pays out at a time.")), L_UiCodex.cxP("Ties go to the path you follow on the Skills page, or else the first in this list. Forgetting your skills in town recounts the paths at once."))
	for p in J.keys(L_GameProgression.PATHS):
		var _f1 = func(id = null):
			return J.g(J.gi(L_GameSkillsMarket.SKILL, id), "name")
		var _f2 = func(i = null):
			var id_1 = J.add(p, i)
			var C = J.gi(L_GameProgression.CAPS, id_1)
			return L_UiCodex.cxRow((C.get("name") if C is Dictionary else J.g(C, "name")), J.mcall(C, "desc", []), ("Active" if J.mc_includes(on, id_1) else ("Level " + J.s((L_GameProgression.CAP_LV1 if (i is float and i == 1.0) else L_GameProgression.CAP_LV2)))))
		h = J.add(h, L_UiCodex.cxList(J.mc_concat([L_UiCodex.cxRow((J.s(J.g(J.gi(L_GameProgression.PATHS, p), "name")) + " path"), J.mc_join(J.mc_map(J.g(J.gi(L_GameProgression.PATHS, p), "skills"), _f1), ", "), ptsTxt(L_GameProgression.pathPts(p)))], J.mc_map([1.0, 2.0], _f2))))
	return J.add(h, L_UiCodex.cxP(((("You follow the " + J.s(J.g(J.gi(L_GameProgression.PATHS, cur), "name"))) + " path.") if (cur is Array or cur is Dictionary or (cur and cur == cur)) else "No path grants a capstone yet.")))

static func cxPactHTML():
	var l = L_GameProgression.pactList()
	var _f1 = func(k = null):
		return L_UiCodex.cxRow(J.g(J.gi(L_GameProgression.PACTS, k), "name"), J.mcall(J.gi(L_GameProgression.PACTS, k), "desc", []), (("+" + J.s(J.g(J.gi(L_GameProgression.PACTS, k), "rw"))) + "% XP and gold"))
	var _f2 = func(k_1 = null):
		return J.g(J.gi(L_GameProgression.PACTS, k_1), "name")
	return J.add(J.add(J.add(L_UiCodex.cxP((("When you begin New Game+ you may swear up to " + J.s(L_GameProgression.PACT_MAX)) + " pacts. They last for that whole cycle, until the next New Game+, and cannot be broken. Each makes the gates harder and adds its share to the XP and gold you earn, and half of it to gear drop chances.")), L_UiCodex.cxP((((("Finish a cycle (clear the Throne of Ash) under at least one pact to earn " + J.s(J.g((L_GamePlayer.TITLE.get("pk1") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "pk1")), "name"))) + ", and under three to earn ") + J.s(J.g((L_GamePlayer.TITLE.get("pk3") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "pk3")), "name"))) + "."))), L_UiCodex.cxList(J.mc_map(J.call_static("Object", "keys", [L_GameProgression.PACTS]), _f1))), (L_UiCodex.cxP((("This cycle: " + J.mc_join(J.mc_map(l, _f2), ", ")) + ".")) if J.t((float(l.size()) if l is Array else J.length_(l))) else L_UiCodex.cxP("You swore no pacts this cycle.")))
