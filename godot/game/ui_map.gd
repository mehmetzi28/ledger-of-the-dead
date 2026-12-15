# Translated from src/ui-map.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiMap
extends RefCounted

static var MAP_GLYPH = null
static var KIND_NAME = null

static func _top():
	MAP_GLYPH = J.data("ui_map", "MAP_GLYPH")
	KIND_NAME = J.data("ui_map", "KIND_NAME")

static func stepTxt(n = null):
	return ((J.s(n) + " step") + ("" if (n is float and n == 1.0) else "s"))

static func tripNote(id = null):
	if not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)):
		return ""
		pass
	var d = L_GameMap.tripSteps(id)
	if not (d is Array or d is Dictionary or (d and d == d)):
		return ""
		pass
	if J.eq(d, INF):
		return "off the known roads"
		pass
	var _t1 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var w = J.m_floor(J.div(J.n(J.add((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0), d)), J.n(L_GameMap.MAP_STEP)))
	return (J.s(stepTxt(d)) + ((": spends " + ((J.s(w) + " watches") if J.gt(w, 1.0) else "a watch")) if (w is Array or w is Dictionary or (w and w == w)) else ""))

static func tripTag(id = null):
	var t = tripNote(id)
	return ((" &middot; " + J.s(t)) if (t is Array or t is Dictionary or (t and t == t)) else "")

static func mapPlanHTML():
	var w = ""
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.WATCHES)):
			break
		w = (J.s(w) + (("<i class=\"pip" + (" on" if J.lt(i, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))) else "")) + "\"></i>"))
		pass
	var s = ""
	var _t2 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var st = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0)
	var i_1 = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i_1 = J.n(i_1) + 1.0
			pass
		_first3 = false
		if not (J.lt(i_1, L_GameMap.MAP_STEP)):
			break
		s = (J.s(s) + (("<i class=\"spip" + (" on" if J.lt(i_1, st) else "")) + "\"></i>"))
		pass
	return (((((((("<div class=\"map-plan\"><span title=\"Each run takes a watch.\">Watches " + J.s(w)) + "</span><span title=\"Every ") + J.s(L_GameMap.MAP_STEP)) + " steps walked spend a watch. You are pulled home at dawn.\">Steps toward a watch ") + J.s(s)) + "</span><span>You stand at <b>") + J.s(L_GameMap.nodeName(L_GameMap.mapPos()))) + "</b></span></div>")

static func mapSVG():
	var pos = L_GameMap.mapPos()
	var sel = ((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")) if (J.t((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))) and J.t(J.gi(L_GameMap.VALLEY_NODES, (L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))))) else pos)
	var N = L_GameMap.VALLEY_NODES
	var _f1 = func(id = null):
		return L_GameMap.mapSeen(id)
	var seen = _f1
	var h = ((("<svg class=\"vmap\" viewBox=\"0 0 100 88\" role=\"img\" aria-label=\"Map of the valley\"><defs><radialGradient id=\"vlm\" cx=\"50%\" cy=\"45%\" r=\"70%\"><stop offset=\"0\" stop-color=\"#3a3024\"/><stop offset=\"1\" stop-color=\"#17120d\"/></radialGradient>" + "<filter id=\"vsm\"><feGaussianBlur stdDeviation=\"1.4\"/></filter></defs><rect width=\"100\" height=\"88\" rx=\"2\" fill=\"url(#vlm)\"/>") + "<path class=\"v-river\" d=\"M100 44C88 46 80 52 70 56S50 70 20 88\" fill=\"none\" stroke=\"#2e3a36\" stroke-width=\"2.4\" opacity=\".7\"/>") + "<path class=\"v-hills\" d=\"M0 14C10 8 18 12 26 7S44 4 50 2M62 4C70 8 82 5 100 10\" fill=\"none\" stroke=\"#4a3d2c\" stroke-width=\"1.2\" opacity=\".8\"/>")
	for _it2 in J.iter(L_GameMap.VALLEY_ROADS):
		var p = (_it2[0] if _it2 is Array and _it2.size() > 0 else J.gi(_it2, 0.0))
		var q = (_it2[1] if _it2 is Array and _it2.size() > 1 else J.gi(_it2, 1.0))
		var n = (_it2[2] if _it2 is Array and _it2.size() > 2 else J.gi(_it2, 2.0))
		var a = J.gi(N, p)
		var b = J.gi(N, q)
		var _t3 = J.fcall(seen, [p])
		var both = (J.fcall(seen, [q]) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		if (not J.t(J.fcall(seen, [p])) and not J.t(J.fcall(seen, [q]))):
			continue
			pass
		h = (J.s(h) + ((((((((((("<line class=\"v-road" + ("" if (both is Array or both is Dictionary or (both and both == both)) else " faint")) + "\" x1=\"") + J.s((a.get("x") if a is Dictionary else J.g(a, "x")))) + "\" y1=\"") + J.s((a.get("y") if a is Dictionary else J.g(a, "y")))) + "\" x2=\"") + J.s((b.get("x") if b is Dictionary else J.g(b, "x")))) + "\" y2=\"") + J.s((b.get("y") if b is Dictionary else J.g(b, "y")))) + "\"/>") + ((((((("<text class=\"v-steps\" x=\"" + J.s(J.div(J.n(J.add((a.get("x") if a is Dictionary else J.g(a, "x")), (b.get("x") if b is Dictionary else J.g(b, "x")))), 2.0))) + "\" y=\"") + J.s((J.div(J.n(J.add((a.get("y") if a is Dictionary else J.g(a, "y")), (b.get("y") if b is Dictionary else J.g(b, "y")))), 2.0) - 0.8))) + "\">") + J.s(n)) + "</text>") if (both is Array or both is Dictionary or (both and both == both)) else "")))
		pass
	h = (J.s(h) + "<!--siege-->")
	var names = ""
	for id_1 in J.iter(L_GameMap.MAP_IDS):
		var n_1 = J.gi(N, id_1)
		if not J.t(J.fcall(seen, [id_1])):
			var sc = J.mc_includes(L_GameRoads.scoutable(), id_1)
			h = (J.s(h) + ((((((((((((("<g class=\"v-fog scout" + (" sel" if J.eq(id_1, sel) else "")) + "\" data-a=\"vnode\" data-k=\"") + J.s(id_1)) + "\"><title>An unknown place</title><ellipse cx=\"") + J.s((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")))) + "\" cy=\"") + J.s((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")))) + "\" rx=\"4\" ry=\"2.6\" filter=\"url(#vsm)\"/><text class=\"v-q\" x=\"") + J.s((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")))) + "\" y=\"") + J.s(J.add((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")), 1.0))) + "\">?</text></g>") if (sc is Array or sc is Dictionary or (sc and sc == sc)) else (((("<ellipse class=\"v-fog\" cx=\"" + J.s((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")))) + "\" cy=\"") + J.s((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")))) + "\" rx=\"4\" ry=\"2.6\" filter=\"url(#vsm)\"/>")))
			continue
			pass
		var _t4 = (J.eq((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")), "grave") if J.t(J.eq((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")), "grave")) else J.eq((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")), "field"))
		var _t5 = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else L_GameRoads.isSite(id_1))
		var rest = ((not J.t(L_GameMap.siteReady(id_1))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		h = (J.s(h) + ((((((((((((((("<g class=\"v-node k-" + J.s((n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k")))) + (" sel" if J.eq(id_1, sel) else "")) + (" rest" if (rest is Array or rest is Dictionary or (rest and rest == rest)) else "")) + "\" data-a=\"vnode\" data-k=\"") + J.s(id_1)) + "\" transform=\"translate(") + J.s((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")))) + " ") + J.s((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")))) + ")\"><title>") + J.s(L_GameMap.nodeName(id_1))) + "</title><circle r=\"3.6\"/><path d=\"") + J.s(J.gi(MAP_GLYPH, (n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k"))))) + "\"/>") + "</g>"))
		names = (J.s(names) + (((((((((("<text class=\"v-name" + (" rest" if (rest is Array or rest is Dictionary or (rest and rest == rest)) else "")) + "\" data-a=\"vnode\" data-k=\"") + J.s(id_1)) + "\" x=\"") + J.s((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")))) + "\" y=\"") + J.s(J.add((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")), 6.4))) + "\">") + J.s(L_GameMap.nodeName(id_1))) + "</text>"))
		pass
	var sr = L_GameRoads.mapSiegeRoad()
	if ((sr is Array or sr is Dictionary or (sr and sr == sr)) and J.t(J.gi(L_GameRoads.MAP_SIEGE_FROM, sr))):
		var f = J.gi(L_GameRoads.MAP_SIEGE_FROM, sr)
		h = J.mc_replace(h, "<!--siege-->", (((((((("<line class=\"v-siege\" x1=\"" + J.s((f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)))) + "\" y1=\"") + J.s((f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0)))) + "\" x2=\"") + J.s(J.g((N.get("T") if N is Dictionary else J.g(N, "T")), "x"))) + "\" y2=\"") + J.s(J.g((N.get("T") if N is Dictionary else J.g(N, "T")), "y"))) + "\"><title>Tonight's siege comes by this road</title></line>"))
		pass
	h = (J.s(h) + (("<g class=\"v-names\">" + J.s(names)) + "</g>"))
	for o in J.iter(L_GameRoads.mapSquads()):
		var a_1 = J.gi(N, (o.get("at") if o is Dictionary else J.g(o, "at")))
		h = (J.s(h) + (((("<g class=\"v-squad\" transform=\"translate(" + J.s(J.add((a_1.get("x") if a_1 is Dictionary else J.g(a_1, "x")), 3.4))) + " ") + J.s((J.n((a_1.get("y") if a_1 is Dictionary else J.g(a_1, "y"))) - 3.4))) + ")\"><title>Your squad is in the field here</title><path d=\"M-.3 1.6V-1.8H1.6L1-1.2L1.6-.6H.3V1.6Z\"/></g>"))
		pass
	for o_1 in J.iter(L_GameRoads.mapNems()):
		var a_2 = J.gi(N, (o_1.get("at") if o_1 is Dictionary else J.g(o_1, "at")))
		if (J.t(L_GameSpokes.nemOut((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n")))) and J.t(L_GameWx.wxK("nem", "hide"))):
			h = (J.s(h) + (((("<g class=\"v-nem\" transform=\"translate(" + J.s((J.n((a_2.get("x") if a_2 is Dictionary else J.g(a_2, "x"))) - 3.6))) + " ") + J.s((J.n((a_2.get("y") if a_2 is Dictionary else J.g(a_2, "y"))) - 3.4))) + ")\"><title>Something walks in the fog</title><circle r=\"1.3\"/><text class=\"v-nem-n\" y=\"-1.8\">?</text></g>"))
			continue
			pass
		h = (J.s(h) + ((((((((((("<g class=\"v-nem\" transform=\"translate(" + J.s((J.n((a_2.get("x") if a_2 is Dictionary else J.g(a_2, "x"))) - 3.6))) + " ") + J.s((J.n((a_2.get("y") if a_2 is Dictionary else J.g(a_2, "y"))) - 3.4))) + ")\"><title>") + J.s(J.g((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n")), "name"))) + ", Lv +") + J.s(L_GameNemesis.nemUp((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n"))))) + (" (on the road)" if J.t(L_GameSpokes.nemOut((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n")))) else "")) + "</title><circle r=\"1.3\"/>") + ((("<text class=\"v-nem-n\" y=\"-1.8\">" + J.s(J.g((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n")), "name"))) + "</text>") if J.t(L_GameSpokes.nemOut((o_1.get("n") if o_1 is Dictionary else J.g(o_1, "n")))) else "")) + "</g>"))
		pass
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	if ((E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) and J.t(J.gi(N, (E_.get("s") if E_ is Dictionary else J.g(E_, "s"))))):
		var a_3 = J.gi(N, (E_.get("s") if E_ is Dictionary else J.g(E_, "s")))
		h = (J.s(h) + (((("<g class=\"v-enc\" data-a=\"vnode\" data-k=\"enc\" transform=\"translate(" + J.s((a_3.get("x") if a_3 is Dictionary else J.g(a_3, "x")))) + " ") + J.s(J.add((a_3.get("y") if a_3 is Dictionary else J.g(a_3, "y")), 3.4))) + ")\"><title>Something waits on the road</title><circle r=\"1.6\"/><text y=\".9\">!</text></g>"))
		pass
	var p_1 = J.gi(N, pos)
	h = (J.s(h) + (((("<g class=\"v-me\" transform=\"translate(" + J.s((p_1.get("x") if p_1 is Dictionary else J.g(p_1, "x")))) + " ") + J.s((J.n((p_1.get("y") if p_1 is Dictionary else J.g(p_1, "y"))) - 5.2))) + ")\"><path d=\"M0 2.2L-1.6-.6A1.9 1.9 0 1 1 1.6-.6Z\"/></g>"))
	return (J.s(h) + "</svg>")

static func siteText(id = null):
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave"):
		var r = L_GameMap.siteRest(id)
		return ((((((((("Old bones of the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, L_GameMap.nearGate(id)), "name"))) + "'s kinds: ") + J.s((L_GameMap.MAP_GY_N[0] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 0 else J.gi(L_GameMap.MAP_GY_N, 0.0)))) + " to ") + J.s((L_GameMap.MAP_GY_N[1] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 1 else J.gi(L_GameMap.MAP_GY_N, 1.0)))) + " bodies to raise before dawn, ") + J.s(L_GameMap.MAP_OLD)) + "% harder to raise. ") + ((((("Dug over: ready in " + J.s(r)) + " day") + ("s" if J.gt(r, 1.0) else "")) + ".") if (r is Array or r is Dictionary or (r and r == r)) else "Ready to dig."))
		pass
	if J.t(L_GameRoads.isSite(id)):
		var r_1 = L_GameMap.siteRest(id)
		var rest = (((((" It rests: ready in " + J.s(r_1)) + " day") + ("s" if J.gt(r_1, 1.0) else "")) + ".") if (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) else "")
		var T_ = {"shrine": (("A ruined shrine to " + J.s(J.g((J.gi(L_GamePantheon.FAITH, (n.get("g") if n is Dictionary else J.g(n, "g"))) if J.t(J.gi(L_GamePantheon.FAITH, (n.get("g") if n is Dictionary else J.g(n, "g")))) else {}), "name"))) + ". Pray here if it is your god; swear or convert if not."), "cross": "Roads meet here, and so do strangers. Each day brings someone new.", "hermit": "An old man who knew the valley before the Ledger. He trades what he knows for trophies.", "mine": "Iron foes still dig in the dark, two rooms down. Ore from here makes heart-forging cheaper.", "gallows": "The hanged swing in the wind. Some were hexers.", "stones": "Nine stones in a ring. Here you may call tomorrow's omen, once a week.", "ford": "A ferryman, and the drowned under the water.", "den": "Beasts the gates never made: wolves, crows and a bear. Their pelts make charms."}
		return J.add(J.gi(T_, (n.get("k") if n is Dictionary else J.g(n, "k"))), rest)
		pass
	if ((J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "field") and J.t(L_GameMap.siteReady(id))) and J.t(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id), "b"))):
		return (((((("The dead of a raid on your crypt lie here: " + J.s(J.length_(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id), "b")))) + " fresh bod") + ("ies" if (J.length_(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), id), "b")) > 1.0) else "y")) + ", ") + J.s(L_GameMap.MAP_FRESH)) + "% easier to raise.")
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "field"):
		return ((((((("The fallen of the last siege lie here: " + J.s((L_GameMap.MAP_BF_N[0] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 0 else J.gi(L_GameMap.MAP_BF_N, 0.0)))) + " to ") + J.s((L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0)))) + " fresh bodies, ") + J.s(L_GameMap.MAP_FRESH)) + "% easier to raise. ") + ("Fresh dead wait." if J.t(L_GameMap.siteReady(id)) else "Nothing here until the next siege."))
		pass
	return ""

static func siteCardHTML(id = null):
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	var note = tripNote(id)
	var rdy = L_GameMap.siteReady(id)
	var _t1 = (not J.t(L_GameMap.mapCan(id, L_GameRoads.siteNeed())))
	var far = ((not J.eq(id, L_GameMap.mapPos())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var h = (("<p>" + J.s(siteText(id))) + "</p>")
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "mine") and (J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")))):
		h = (J.s(h) + (((("<p class=\"u-sub\">Ore held: " + J.s(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"))) + " (heart-forging ") + J.s(J.m_round(((J.n(L_GameRoads.ORE_K) * 100.0) * J.n(L_GameRoads.oreUse()))))) + "% cheaper)</p>"))
		pass
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "den") and (J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pelt")))):
		h = (J.s(h) + (((("<p class=\"u-sub\">Pelts: " + J.s(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pelt"))) + "/") + J.s(L_GameRoads.DEN_PELTS)) + "</p>"))
		pass
	if not (rdy is Array or rdy is Dictionary or (rdy and rdy == rdy)):
		return h
		pass
	var O = L_GameRoads.siteOpts(id)
	if not J.t((float(O.size()) if O is Array else J.length_(O))):
		return h
		pass
	var _f2 = func(o = null):
		var why = ((o.get("why") if o is Dictionary else J.g(o, "why")) if J.t((o.get("why") if o is Dictionary else J.g(o, "why"))) else ("Too far for the watches left today" if (far is Array or far is Dictionary or (far and far == far)) else ""))
		return ((((((((((("<button class=\"btn small" + (" primary" if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "fight") else "")) + "\" data-a=\"vpick\" data-k=\"") + J.s(id)) + "|") + J.s((o.get("k") if o is Dictionary else J.g(o, "k")))) + "\"") + (((" disabled title=\"" + J.mc_replace(why, _RE0, "")) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">") + J.s((o.get("t") if o is Dictionary else J.g(o, "t")))) + ((" &middot; " + J.s(stepTxt(L_GameMap.tripSteps(id)))) if (note is Array or note is Dictionary or (note and note == note)) else "")) + "</button>")
	return (((J.s(h) + "<div class=\"btns v-opts\">") + J.mc_join(J.mc_map(O, _f2), "")) + "</div>")

static func villageCardHTML(id = null):
	var v = L_GameVillages.vilNode(id)
	var V = J.gi(L_GameVillages.VILLAGES, v)
	var x = L_GameVillages.vil(v)
	var b = L_GameVillages.vilBand(v)
	var note = tripNote(id)
	var _t1 = (not J.t(L_GameMap.mapCan(id, 1.0)))
	var far = ((not J.eq(id, L_GameMap.mapPos())) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var pct_ = J.m_round(J.div(J.n(J.add(L_GameVillages.vilSt(v), 100.0)), 2.0))
	if J.t(L_GameVillages.vilGone(v)):
		return (((("<p class=\"q-note bad\">Abandoned. No one is left in " + J.s((V.get("name") if V is Dictionary else J.g(V, "name")))) + "; its graveyard at ") + J.s(J.g(J.gi(L_GameMap.VALLEY_NODES, (V.get("gy") if V is Dictionary else J.g(V, "gy"))), "name"))) + " lies open and deep.</p>")
		pass
	var f = L_GameVillages.vilFav(v)
	var h = ((((((((((((((((((("<p>" + J.s((V.get("who") if V is Dictionary else J.g(V, "who")))) + "</p><div class=\"v-stand\"><span>Standing <b>") + ("+" if J.gt((x.get("st") if x is Dictionary else J.g(x, "st")), 0.0) else "")) + J.s((x.get("st") if x is Dictionary else J.g(x, "st")))) + "</b> &middot; ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + "</span><span class=\"bar\"><i style=\"width:") + J.s(pct_)) + "%\"></i></span></div>") + J.s(spkVilHTML(v))) + "<p class=\"u-sub\">") + J.s((x.get("pop") if x is Dictionary else J.g(x, "pop")))) + " souls: ") + J.s((V.get("people") if V is Dictionary else J.g(V, "people")))) + ". Prices ") + ((J.s(J.m_round(((1.0 - J.n(L_GameVillages.vilPriceK(v))) * 100.0))) + "% lower") if J.lt(L_GameVillages.vilPriceK(v), 1.0) else ((J.s(J.m_round(((J.n(L_GameVillages.vilPriceK(v)) - 1.0) * 100.0))) + "% higher") if J.gt(L_GameVillages.vilPriceK(v), 1.0) else "as usual"))) + ".") + (((" Grain-salt held: " + J.s(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"))) + ".") if (J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) and J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"))) else "")) + "</p>")
	if J.t(L_GameVillages.vilShut(v)):
		h = (J.s(h) + "<p class=\"q-note bad\">They bar their doors to you. No trade, no favors, until they fear you less.</p>")
		pass
	else:
		h = (J.s(h) + (((((((("<p class=\"group-h\">This week's favor &middot; " + J.s(J.gi(L_GameVillages.FAVOR_NAME, (f.get("k") if f is Dictionary else J.g(f, "k"))))) + (" &middot; done" if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else "")) + "</p><p class=\"") + ("u-sub" if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else "")) + "\">") + J.s(J.gi(L_GameVillages.FAVOR_TEXT, (f.get("k") if f is Dictionary else J.g(f, "k"))))) + "</p>") + ("" if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else (("<p class=\"u-sub\">Pays standing +" + J.s(L_GameVillages.VIL_FAV)) + " and their thanks.</p>"))))
		pass
	var _f2 = func(_p0 = null):
		var n = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var t = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return ((((((("<li class=\"" + ("ok" if J.t(L_GameVillages.vilAlly(v, n)) else "u-sub")) + "\">At ") + ("+" if J.gt(n, 0.0) else "")) + J.s(n)) + ": ") + J.s(t)) + "</li>")
	h = (J.s(h) + (("<p class=\"group-h\">Allegiance</p><ul class=\"v-ally\">" + J.mc_join(J.mc_map(allyLines(v), _f2), "")) + "</ul>"))
	if ((v is String and v == "aldric") and J.t(L_GameVillages.knightOn())):
		h = (J.s(h) + (("<p class=\"ok\">" + J.s(L_GameVillages.KNIGHT_NICK)) + " rides with you in every gate and on the walls.</p>"))
		pass
	var _f3 = func(o = null):
		var why = ((o.get("why") if o is Dictionary else J.g(o, "why")) if J.t((o.get("why") if o is Dictionary else J.g(o, "why"))) else ("Too far for the watches left today" if (far is Array or far is Dictionary or (far and far == far)) else ""))
		var tip = (((" title=\"" + J.s(raidCost(v))) + "\"") if (J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "raid") and not (why is Array or why is Dictionary or (why and why == why))) else "")
		return ((((((((((((("<button class=\"btn small" + (" primary" if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "escort") else (" danger" if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "raid") else ""))) + "\"") + J.s(tip)) + " data-a=\"vvil\" data-k=\"") + J.s(id)) + "|") + J.s((o.get("k") if o is Dictionary else J.g(o, "k")))) + "\"") + (((" disabled title=\"" + J.mc_replace(why, _RE0, "")) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">") + J.s((o.get("t") if o is Dictionary else J.g(o, "t")))) + ((" &middot; " + J.s(stepTxt(L_GameMap.tripSteps(id)))) if (note is Array or note is Dictionary or (note and note == note)) else "")) + "</button>")
	return (((J.s(h) + "<div class=\"btns v-opts\">") + J.mc_join(J.mc_map(L_GameVillages.vilOpts(v), _f3), "")) + "</div>")

static func allyLines(v = null):
	return ([[L_GameVillages.VIL_ALLY, "its militia hold the first wave of a siege, once a week"], [L_GameVillages.VIL_KNIGHT_AT, (("its salt keeps the Embalmery's bodies " + J.s(L_GameVillages.VIL_EMB)) + " days longer")]] if (v is String and v == "mill") else ([[L_GameVillages.VIL_ALLY, (J.s(L_GameVillages.VIL_ALLY_ORE) + " lumps of ore each week")], [L_GameVillages.VIL_KNIGHT_AT, "its forge-master reforges heart-forged lines at their best"]] if (v is String and v == "grey") else [[L_GameVillages.VIL_ALLY, (("the blessing stays: menders heal " + J.s(J.m_round((J.n(L_GameVillages.VIL_BLESS) * 100.0)))) + "% more")], [L_GameVillages.VIL_KNIGHT_AT, "its knight rides with you"], [L_GameVillages.VIL_SHUT, "below this, a mob joins every siege"]]))

static func raidCost(v = null):
	return (((((("Standing -" + J.s(L_GameVillages.VIL_RAID_ST)) + " here and -") + J.s(L_GameVillages.VIL_RAID_ALL)) + " with the others, dread +") + J.s(L_GameVillages.VIL_RAID_DREAD)) + ", and the Inquisition comes sooner")

static func scoutCardHTML(id = null):
	var why = L_GameRoads.scoutWhy(id)
	return (((((("<div class=\"v-card\"><h3>An unknown place</h3><p class=\"u-sub\">A road leads there from a place you know.</p><div class=\"btns\"><button class=\"btn primary\" data-a=\"vscout\" data-k=\"" + J.s(id)) + "\"") + (((" disabled title=\"" + J.mc_replace(why, _RE0, "")) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">Scout it &middot; ") + J.s(stepTxt(L_GameRoads.SCOUT_STEPS))) + "</button></div></div>")

static func encCardHTML():
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	if not (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)):
		return ""
		pass
	var _f1 = func(o = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "fight") else "")) + "\" data-a=\"venc\" data-k=\"") + J.s((o.get("k") if o is Dictionary else J.g(o, "k")))) + "\"") + (((" disabled title=\"" + J.mc_replace((o.get("why") if o is Dictionary else J.g(o, "why")), _RE0, "")) + "\"") if J.t((o.get("why") if o is Dictionary else J.g(o, "why"))) else "")) + ">") + J.s((o.get("t") if o is Dictionary else J.g(o, "t")))) + "</button>")
	return (((("<div class=\"v-card v-enc-card\"><h3>On the road</h3><p>" + J.s(L_GameRoads.encText(E_))) + "</p><div class=\"btns\">") + J.mc_join(J.mc_map(L_GameRoads.encOpts(), _f1), "")) + "</div></div>")

static func _places(known, sel, chip):   # the known places: the screen's place, or a row of chips
	var _n = L_Screens.places_place(known, sel)
	if _n != null: return _n
	return ("<div class=\"chips v-list\">" + J.mc_join(J.mc_map(known, chip), "")) + "</div>"

static func nodeCardHTML(id = null):
	if (id is String and id == "enc"):
		return encCardHTML()
		pass
	if not J.t(L_GameMap.mapSeen(id)):
		return scoutCardHTML(id)
		pass
	var _n = L_Screens.vcard_place(id)
	if _n != null: return _n
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	var here = J.eq(id, L_GameMap.mapPos())
	var can = L_GameMap.mapCan(id, 1.0)
	var note = tripNote(id)
	var away = (" disabled title=\"Too far for the watches left today\"" if (not (can is Array or can is Dictionary or (can and can == can)) and not (here is Array or here is Dictionary or (here and here == here))) else "")
	var h = ((((("<div class=\"v-card\"><h3>" + J.s(L_GameMap.nodeName(id))) + "</h3><p class=\"u-sub\">") + J.s(J.gi(KIND_NAME, (n.get("k") if n is Dictionary else J.g(n, "k"))))) + (" &middot; you stand here" if (here is Array or here is Dictionary or (here and here == here)) else ((" &middot; " + J.s(note)) if (note is Array or note is Dictionary or (note and note == note)) else ""))) + "</p>")
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "gate"):
		var i = (n.get("g") if n is Dictionary else J.g(n, "g"))
		var locked = L_GameAbbey.gateLocked(i)
		h = (J.s(h) + ("<p class=\"q-note\">Not open to you yet.</p>" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else (((((((("<div class=\"btns\"><button class=\"btn primary\" data-a=\"enter\" data-k=\"" + J.s(i)) + "\"") + J.s(away)) + ">Enter") + ((" &middot; " + J.s(stepTxt(L_GameMap.tripSteps(id)))) if (note is Array or note is Dictionary or (note and note == note)) else "")) + "</button>") + ("<button class=\"btn small\" data-a=\"gsub\" data-k=\"rift\">The Rift lies under it</button>" if ((i is float and i == 5.0) and J.t(L_GameSkillsMarket.riftOpen())) else "")) + "</div>")))
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "tower"):
		h = (J.s(h) + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"tab\" data-k=\"tower\">Climb from the Tower page</button></div>")
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "town"):
		h = (J.s(h) + "<p class=\"q-note\">Buildings, the market and your army wait here whatever road you stand on. The Ledger pulls you home at dawn.</p>")
		pass
	if J.t(L_GameRoads.isSite(id)):
		h = J.add(h, siteCardHTML(id))
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "village"):
		h = J.add(h, villageCardHTML(id))
		pass
	if (J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave") or J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "field")):
		h = (J.s(h) + ((("<p>" + J.s(siteText(id))) + "</p>") + (((((((((("<div class=\"btns\"><button class=\"btn primary\" data-a=\"vsite\" data-k=\"" + J.s(id)) + "\"") + J.s(away)) + ">") + ("Dig" if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "grave") else "Walk the field")) + ((" &middot; " + J.s(stepTxt(L_GameMap.tripSteps(id)))) if (note is Array or note is Dictionary or (note and note == note)) else "")) + "</button>") + ((((("<button class=\"btn small\" data-a=\"vbury\" data-k=\"" + J.s(id)) + "\"") + J.s(away)) + ">Bury the dead (Saint Aldric's favor)</button>") if J.t(L_GameVillages.buryOpen(id)) else "")) + "</div>") if J.t(L_GameMap.siteReady(id)) else "")))
		pass
	return (J.s(h) + "</div>")

static func dugHTML():
	var _t1 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var B = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else [])
	if not J.t((float(B.size()) if B is Array else J.length_(B))):
		return ""
		pass
	var _f2 = func(x = null, i = null):
		var c = (x.get("c") if x is Dictionary else J.g(x, "c"))
		var ch = L_GameRuns.raiseChance(J.call_static("Object", "assign", [{}, c]))
		return (((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s(L_GamePhasesTown.cleanText((c.get("name") if c is Dictionary else J.g(c, "name"))))) + " &middot; Lv ") + J.s((c.get("lvl") if c is Dictionary else J.g(c, "lvl")))) + "</h4><div class=\"u-sub\">") + ("Old bones" if J.t((c.get("old") if c is Dictionary else J.g(c, "old"))) else "Fresh dead")) + " from ") + J.s(L_GameMap.nodeName((x.get("s") if x is Dictionary else J.g(x, "s"))))) + " &middot; ") + J.s(ch)) + "% to rise</div></div><button class=\"btn small primary\" data-a=\"vraise\" data-k=\"") + J.s(i)) + "\"") + ("" if (J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom())) else " disabled title=\"Your army and Reserve are full\"")) + ">Raise</button></div>")
	return (("<div class=\"v-dug\"><p class=\"group-h\">Bodies from the valley &middot; until dawn</p>" + J.mc_join(J.mc_map(B, _f2), "")) + "</div>")

static func valleyHTML():
	var pos = L_GameMap.mapPos()
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var sel = ("enc" if (J.eq((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")), "enc") and (E_ is Array or E_ is Dictionary or (E_ and E_ == E_))) else ((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")) if ((J.t((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))) and J.t(J.gi(L_GameMap.VALLEY_NODES, (L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))))) and (J.t(L_GameMap.mapSeen((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")))) or J.mc_includes(L_GameRoads.scoutable(), (L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))))) else pos))
	var known = J.mc_filter(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen))
	var _f1 = func(id = null):
		return ((((((((("<button class=\"btn small" + (" primary" if J.eq(id, sel) else "")) + "\" data-a=\"vnode\" data-k=\"") + J.s(id)) + "\" aria-pressed=\"") + J.s(J.eq(id, sel))) + "\">") + J.s(L_GameMap.nodeName(id))) + ((" &middot; " + J.s(L_GameMap.tripSteps(id))) if J.t(L_GameMap.tripSteps(id)) else "")) + "</button>")
	return (((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-valley\"><h2 class=\"win-h\" id=\"h-valley\">The valley</h2>" + J.s(mapPlanHTML())) + ("" if (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)) else "<p class=\"q-note\">The map is off: every road is free.</p>")) + "<div class=\"vmap-wrap") + J.s(L_GameCuts.cutWxCls())) + "\">") + J.s(mapSVG())) + "</div>") + J.s((encCardHTML() if ((E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) and (not (sel is String and sel == "enc"))) else ""))) + J.s(nodeCardHTML(sel))) + J.s(dugHTML())) + "<p class=\"group-h\">Known places &middot; ") + J.s((float(known.size()) if known is Array else J.length_(known)))) + "/") + J.s((float(L_GameMap.MAP_IDS.size()) if L_GameMap.MAP_IDS is Array else J.length_(L_GameMap.MAP_IDS)))) + "</p>") + J.s(_places(known, sel, _f1)))) + "<div class=\"btns\"><button class=\"btn small\" data-a=\"rest\">Rest until dawn</button></div></section>")

static func cxValleyHTML():
	var _f1 = func(id = null):
		return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"), "grave")
	var gy = J.length_(J.mc_filter(L_GameMap.MAP_IDS, _f1))
	var _f2 = func(id_1 = null):
		return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_1), "k"), "field")
	var bf = J.length_(J.mc_filter(L_GameMap.MAP_IDS, _f2))
	return ((((((((((((J.s(L_UiCodex.cxP("The Valley map on the Gates page shows the valley as a place: your town, the gates, the Hell Tower and the sites between them, joined by roads of 1 to 3 steps. The Gates list still starts every gate; its cards show the road.")) + "<p class=\"group-h\">Travel</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Where you stand", "A run from the place you stand on costs no travel. From anywhere else you walk the road first, by the fewest steps. After a run you stand at that gate."), L_UiCodex.cxRow("Steps and watches", (("Every " + J.s(L_GameMap.MAP_STEP)) + " steps walked in a day spend a watch. Steps left over count toward the next. A walk that would leave no watch for the run is refused.")), L_UiCodex.cxRow("Home", "At dawn the Ledger pulls you home to the town, with no steps carried over. Town work needs no walking."), L_UiCodex.cxRow("The Rift and the Tower", "The Rift lies under the Throne of Ash; the Hell Tower stands at the north end of the valley.")]))) + "<p class=\"group-h\">Fog</p>") + J.s(L_UiCodex.cxP("The town, the Rat Warren and the Sunken Crypt are known from the start. A gate is known once it is open to you. Clearing a gate shows the places next to it."))) + "<p class=\"group-h\">Sites</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow((("Old graveyards (" + J.s(gy)) + ")"), (((((((("Dig: " + J.s((L_GameMap.MAP_GY_N[0] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 0 else J.gi(L_GameMap.MAP_GY_N, 0.0)))) + " to ") + J.s((L_GameMap.MAP_GY_N[1] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 1 else J.gi(L_GameMap.MAP_GY_N, 1.0)))) + " old bodies of the nearest gate's kinds, ") + J.s(L_GameMap.MAP_OLD)) + "% harder to raise. Then the graveyard rests ") + J.s(L_GameMap.MAP_GY_REST)) + " days.")), L_UiCodex.cxRow((("Battlefields (" + J.s(bf)) + ")"), (((((("After each siege, won or lost, each holds " + J.s((L_GameMap.MAP_BF_N[0] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 0 else J.gi(L_GameMap.MAP_BF_N, 0.0)))) + " to ") + J.s((L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0)))) + " of the fallen living, ") + J.s(L_GameMap.MAP_FRESH)) + "% easier to raise. Once walked, a field is empty until the next siege.")), L_UiCodex.cxRow("Dug bodies", "They wait in the valley view until dawn and rise in town at no mana, into the army or, when it is full, the Reserve. At dawn the rest crumble."), L_UiCodex.cxRow("Visiting", "The walk to a site must leave you a watch: the day never ends on the road. A choice keeps that watch; a fight (the mine, the den) spends it.")]))) + "<p class=\"group-h\">The other sites</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Ruined shrines (5)", (((("One for each god. Pray at your own for " + J.s(L_GamePantheon.DEV_SHRINE)) + " devotion; swear your oath at one if you have none; convert at another's; the Profane may desecrate one for gold. Then it rests ") + J.s((L_GameRoads.SITE_REST.get("shrine") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "shrine")))) + " days.")), L_UiCodex.cxRow("The Crossroads", (((((("Each day a different stranger: a pedlar (a potion at half price), a bounty-man (" + J.s(L_GameRoads.BOUNTY_TRO)) + " trophies of one kind for gold), or a stranger with a raven (") + J.s(L_GameRoads.RAVEN_GOLD)) + " gold; once you have it, a map-seller). Rests ") + J.s((L_GameRoads.SITE_REST.get("cross") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "cross")))) + " days.")), L_UiCodex.cxRow("The Hermit's Hut", (((J.s(L_GameRoads.HERMIT_TRO) + " trophies of one kind for a torn page, or for a lesson: the kind you are closest to studying is studied at once. Rests ") + J.s((L_GameRoads.SITE_REST.get("hermit") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "hermit")))) + " days.")), L_UiCodex.cxRow("The Old Iron Mine", (((((((("A fight of two rooms against the Iron Orchard's kinds at your best gate's level. It pays 1 or 2 ore (you hold at most " + J.s(L_GameRoads.ORE_HOLD)) + "). Each ore makes heart-forging ") + J.s(J.m_round((J.n(L_GameRoads.ORE_K) * 100.0)))) + "% cheaper, up to ") + J.s(L_GameRoads.ORE_MAX)) + " a forging, and is spent. Rests ") + J.s((L_GameRoads.SITE_REST.get("mine") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "mine")))) + " days.")), L_UiCodex.cxRow("Gallows Hill", (((("Cut down a hanged hexer of the nearest gate (a body to raise before dawn), or sing for the hanged: the Choir's devotion, or for anyone else the town's dread falls by " + J.s(L_GameRoads.GALLOWS_DREAD)) + ". Rests ") + J.s((L_GameRoads.SITE_REST.get("gallows") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "gallows")))) + " days.")), L_UiCodex.cxRow("The Nine Stones", (("Call tomorrow's omen from three of the gods' omens, sworn or not. Rests " + J.s((L_GameRoads.SITE_REST.get("stones") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "stones")))) + " days.")), L_UiCodex.cxRow("The Ford", (((("Pay the ferryman (" + J.s(L_GameRoads.FORD_TOLL)) + " gold a level): every walk of 2 steps or more costs a step less for the rest of the day. Or search the shallows for a drowned body, Preserved. Rests ") + J.s((L_GameRoads.SITE_REST.get("ford") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "ford")))) + " days.")), L_UiCodex.cxRow("The Wolf Den", (((("A fight with beasts the gates never made: the Grave Bear, Dire Wolves and Carrion Crows. Every " + J.s(L_GameRoads.DEN_PELTS)) + " clears make a charm of one of their kits. Rests ") + J.s((L_GameRoads.SITE_REST.get("den") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "den")))) + " days."))]))) + "<p class=\"group-h\">On the road</p>") + J.s(L_UiCodex.cxP((((((((("Every step walked has a " + J.s(J.m_round((J.n(L_GameRoads.ENC_CH) * 100.0)))) + "% chance to meet something (") + J.s(J.m_round((J.n(J.add(L_GameRoads.ENC_CH, L_GameRoads.ENC_TERROR)) * 100.0)))) + "% when the town is in Terror). It waits on the Valley map until dawn: a patrol of the living (fight, or bribe), a wandering elite of the nearest gate (fight), a corpse cart (") + J.s(L_GameRoads.CART_N)) + " bodies for gold), or a pilgrim (let go: the town's dread falls by ") + J.s(L_GameRoads.PILGRIM_DREAD)) + "; or take the body: it rises). A fight on the road costs no watch.")))) + "<p class=\"group-h\">Scouting</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Scout", (("An unknown place next to a known one can be scouted from the map for " + J.s(L_GameRoads.SCOUT_STEPS)) + " step. You stay where you stand.")), L_UiCodex.cxRow("The War table", "At level 2 its scouts find one unknown place each dawn."), L_UiCodex.cxRow("The raven", "Bought from the stranger at the Crossroads, or nesting in the Library at level 3. It finds one unknown place each dawn and shows where the nemeses walk."), L_UiCodex.cxRow("Also on the map", "Your squads in the field, and on a siege's eve the road the living will come by.")])))

static func cxVillagesHTML():
	var T_ = L_GameVillages.VIL_TRIB
	var b = L_GameVillages.VIL_BANDS
	var _f1 = func(v = null):
		var V = J.gi(L_GameVillages.VILLAGES, v)
		var _f2 = func(g = null):
			return J.gi(L_GameVillages.GOOD_TEXT, g)
		return L_UiCodex.cxRow((V.get("name") if V is Dictionary else J.g(V, "name")), (((((J.s((V.get("who") if V is Dictionary else J.g(V, "who"))) + " Sells: ") + J.mc_join(J.mc_map((V.get("goods") if V is Dictionary else J.g(V, "goods")), _f2), " · ")) + ". Buries its dead at ") + J.s(J.g(J.gi(L_GameMap.VALLEY_NODES, (V.get("gy") if V is Dictionary else J.g(V, "gy"))), "name"))) + "."))
	var _f3 = func(x = null):
		return ((J.s((x.get("name") if x is Dictionary else J.g(x, "name"))) + " from ") + J.s((x.get("min") if x is Dictionary else J.g(x, "min"))))
	var _f4 = func(k = null):
		var _f5 = func(v_1 = null):
			return J.mc_includes(J.g(J.gi(L_GameVillages.VILLAGES, v_1), "favors"), k)
		var _f6 = func(v_2 = null):
			return J.g(J.gi(L_GameVillages.VILLAGES, v_2), "name")
		return L_UiCodex.cxRow(J.gi(L_GameVillages.FAVOR_NAME, k), (((J.s(J.gi(L_GameVillages.FAVOR_TEXT, k)) + "<br>Asked by ") + J.mc_join(J.mc_map(J.mc_filter(L_GameVillages.VIL_IDS, _f5), _f6), ", ")) + "."))
	var _f7 = func(v_3 = null):
		var _f8 = func(_p0 = null):
			var n = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			return J.gt(n, 0.0)
		var _f9 = func(_p0 = null):
			var n_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var t = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return ((("At +" + J.s(n_1)) + ": ") + J.s(t))
		return L_UiCodex.cxRow(J.g(J.gi(L_GameVillages.VILLAGES, v_3), "name"), J.mc_join(J.mc_map(J.mc_filter(allyLines(v_3), _f8), _f9), " · "))
	var _f10 = func(v_4 = null):
		return ((J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, J.g(J.gi(L_GameVillages.VIL_PEOPLE, v_4), "cd")), "name")) + " from ") + J.s(J.g(J.gi(L_GameVillages.VILLAGES, v_4), "name")))
	return (((((((((((((J.s(L_UiCodex.cxP((("Three villages of the living stand in the valley, known from the start. Each has a standing with you, from -100 (hatred) to +100 (allegiance), starting at " + J.s(L_GameVillages.VIL_ST0)) + ", and remembers what you do. Walk to one from the Valley map: the walk must leave you a watch, and trade and tribute keep it."))) + "<p class=\"group-h\">Villages</p>") + J.s(L_UiCodex.cxList(J.mc_map(L_GameVillages.VIL_IDS, _f1)))) + "<p class=\"group-h\">Standing</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Bands", (J.mc_join(J.mc_map(b, _f3), ", ") + ".")), L_UiCodex.cxRow("Favors", (("A favor done: +" + J.s(L_GameVillages.VIL_FAV)) + ".")), L_UiCodex.cxRow("Trade", (("Each purchase: +" + J.s(L_GameVillages.VIL_TRADE)) + ". Prices move with standing, up to 25% lower at +100 and 25% higher at -100.")), L_UiCodex.cxRow("Tribute", (((J.s(T_) + " gold a level for +") + J.s(L_GameVillages.VIL_TRIB_ST)) + ", once a day for each village.")), L_UiCodex.cxRow("Sieges", (((("Every village hears of it: a siege won +" + J.s(L_GameVillages.VIL_SIEGE_WON)) + ", a siege lost -") + J.s(L_GameVillages.VIL_SIEGE_LOST)) + ".")), L_UiCodex.cxRow("Their dead", (("Raising a body dug from the graveyard a village buries its dead in: -" + J.s(L_GameVillages.VIL_GRAVE)) + " with that village.")), L_UiCodex.cxRow("The town's dread", (((("Each dawn in Terror: -" + J.s(L_GameVillages.VIL_BAND)) + " with every village. In Calm: +") + J.s(L_GameVillages.VIL_BAND)) + ".")), L_UiCodex.cxRow("The road", (((((("Sparing a pilgrim: +" + J.s(L_GameVillages.VIL_PILGRIM)) + " with Saint Aldric's; taking one: -") + J.s(L_GameVillages.VIL_TAKE)) + ". Desecrating a shrine: -") + J.s(L_GameVillages.VIL_DESECRATE)) + ".")), L_UiCodex.cxRow("Shut doors", (("At " + J.s(L_GameVillages.VIL_SHUT)) + " and below a village will not trade, take tribute or ask favors."))]))) + "<p class=\"group-h\">Favors</p>") + J.s(L_UiCodex.cxP((((((("Each village asks one favor a week. Do it, and it pays standing +" + J.s(L_GameVillages.VIL_FAV)) + " and its thanks: grain-salt and a Healing Draught from Miller's Ford; ore and gold from Greyhollow; a blessing from Saint Aldric's (menders heal ") + J.s(J.m_round((J.n(L_GameVillages.VIL_BLESS) * 100.0)))) + "% more for ") + J.s(L_GameVillages.VIL_BLESS_DAYS)) + " days).")))) + J.s(L_UiCodex.cxList(J.mc_map(J.call_static("Object", "keys", [L_GameVillages.FAVOR_TEXT]), _f4)))) + "<p class=\"group-h\">Allegiance</p>") + J.s(L_UiCodex.cxList(J.mc_concat(J.mc_map(L_GameVillages.VIL_IDS, _f7), [L_UiCodex.cxRow("Hatred", (((("At " + J.s(L_GameVillages.VIL_SHUT)) + " and below a village sends a mob of ") + J.s(L_GameVillages.VIL_MOB)) + " with the first wave of every siege.")), L_UiCodex.cxRow(L_GameVillages.KNIGHT_NICK, (((("The knight of Saint Aldric's joins at +" + J.s(L_GameVillages.VIL_KNIGHT_AT)) + " and rides with you in every gate run and siege while the village holds you in allegiance (+") + J.s(L_GameVillages.VIL_ALLY)) + "). He is living: never raised, never evolved, and as strong as the village's standing."))])))) + "<p class=\"group-h\">Raiding</p>") + J.s(L_UiCodex.cxP((((((((((((((((("The dark path: walk there and spend a watch on a fight with the militia and the village's best. Win, and you take " + J.s((L_GameVillages.VIL_RAID_N[0] if L_GameVillages.VIL_RAID_N is Array and L_GameVillages.VIL_RAID_N.size() > 0 else J.gi(L_GameVillages.VIL_RAID_N, 0.0)))) + " to ") + J.s((L_GameVillages.VIL_RAID_N[1] if L_GameVillages.VIL_RAID_N is Array and L_GameVillages.VIL_RAID_N.size() > 1 else J.gi(L_GameVillages.VIL_RAID_N, 1.0)))) + " of its people as bodies to raise before dawn (") + J.mc_join(J.mc_map(L_GameVillages.VIL_IDS, _f10), ", ")) + "; each +") + J.s(J.g((L_GameGateRules.CORPSE_CONDS.get("pious") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "pious")), "raise"))) + "% to raise, with a trait), gold and its goods. ") + J.s(raidCost("mill"))) + ". Each raid empties the village by ") + J.s((L_GameVillages.VIL_RAID_POP[0] if L_GameVillages.VIL_RAID_POP is Array and L_GameVillages.VIL_RAID_POP.size() > 0 else J.gi(L_GameVillages.VIL_RAID_POP, 0.0)))) + " to ") + J.s((L_GameVillages.VIL_RAID_POP[1] if L_GameVillages.VIL_RAID_POP is Array and L_GameVillages.VIL_RAID_POP.size() > 1 else J.gi(L_GameVillages.VIL_RAID_POP, 1.0)))) + " souls; with none left it is abandoned for good, and its graveyard digs ") + J.s(L_GameVillages.VIL_GY_BIG)) + " times as deep.")))) + "<p class=\"group-h\">Grain-salt</p>") + J.s(L_UiCodex.cxP((("Bought at Miller's Ford (you carry at most " + J.s(L_GameVillages.VIL_SALT_MAX)) + "). At dawn each sack keeps one dug body from crumbling for another day."))))

static func spkVilHTML(v = null):
	if not J.t(L_GameSpokes.spkOn()):
		return ""
		pass
	var a = L_GameSpokes.spkSpeaker(v)
	var _f1 = func(n = null):
		return J.mc_includes(L_GameSpokes.nemVilOf(n), v)
	var N = J.mc_filter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1)
	var x = (J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))
	var _f2 = func(n_1 = null):
		return (((((((("<p class=\"q-note bad\">" + J.s((n_1.get("name") if n_1 is Dictionary else J.g(n_1, "name")))) + " preys on them from ") + J.s(L_GameMap.nodeName(L_GameSpokes.nemNode(n_1)))) + ": standing -") + J.s(L_GameSpokes.SPK_VIL)) + " a day. Kill it and they will thank you (+") + J.s(L_GameSpokes.SPK_SLAIN)) + ").</p>")
	return (((((((((("<p class=\"q-note ok\">Your apprentice " + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + " speaks for you here: standing will not fall below ") + J.s(L_GameSpokes.SPK_FLOOR)) + " while their loyalty holds at ") + J.s(L_GameSpokes.SPK_FLOOR_LOY)) + ".</p>") if (a is Array or a is Dictionary or (a and a == a)) else "") + J.mc_join(J.mc_map(N, _f2), "")) + ("<p class=\"q-note ok\">Their next favor pays double: you killed what preyed on them.</p>" if ((x is Array or x is Dictionary or (x and x == x)) and J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl")))) else "")) + ("<p class=\"q-note bad\">They fear you enough to rob your crypt.</p>" if ((not (a is Array or a is Dictionary or (a and a == a)) and J.le(L_GameVillages.vilSt(v), L_GameSpokes.SPK_VB_AT)) and not J.t(L_GameVillages.vilGone(v))) else ""))

static func spkTouches(sys = null):
	if not (L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON)):
		return ""
		pass
	var T_ = {"pit": "The villages' champions fight for or against you; nemeses can be taken alive and fought here; a challenge marks a nemesis; Pit fighters guard the crypt better; a tournament moves the town's dread.", "nemeses": "Nemeses walk the roads, prey on villages, join sieges and lead crypt raids.", "crypt": "Arch-nemeses and frightened villages send bands; repelled raids fill a battlefield; templars report to the Inquisition; apprentices hold rooms.", "appr": "Apprentices hold the crypt, train in the Pit, lead expeditions and speak for their home village.", "villages": (("Nemeses prey on villages; a village at " + J.s(L_GameSpokes.SPK_VB_AT)) + " robs your crypt; an apprentice from it speaks for you.")}
	return (("<p class=\"group-h\">Touches</p>" + J.s(L_UiCodex.cxP((J.s(J.gi(T_, sys)) + " <button class=\"btn tiny\" data-a=\"cxgo\" data-k=\"valleypeople\">The valley's people</button>")))) if J.t(J.gi(T_, sys)) else "")

static func spkPitHTML():
	if not J.t(L_GameSpokes.spkOn()):
		return ""
		pass
	var P_ = L_GamePit.pitSt()
	var L_ = L_GameSpokes.spkPitNems()
	var fr = L_GameSpokes.spkPitFriend()
	var ho = J.mc_filter(J.mc_map(J.call_static("Object", "keys", [L_GamePit.PIT_VIL]), J.builtin("Number")), J.fv(L_GameSpokes.spkPitFoe))
	var _f1 = func(i = null):
		return J.gi(J.gi(L_GamePit.PIT_CHAMPS, i), 0.0)
	var _f2 = func(i_1 = null):
		return J.gi(J.gi(L_GamePit.PIT_CHAMPS, i_1), 0.0)
	var _f3 = func(N = null):
		return (((((((("<div class=\"tt-row\"><div><h4>" + J.s((N.get("name") if N is Dictionary else J.g(N, "name")))) + " &middot; Lv ") + J.s((N.get("lvl") if N is Dictionary else J.g(N, "lvl")))) + "</h4><div class=\"u-sub\">A nemesis of the Pit: beaten ") + J.s(J.bor((N.get("w") if N is Dictionary else J.g(N, "w")), 0.0))) + "/") + J.s(L_GameSpokes.SPK_PIT_NEM_W)) + ". It calls you once a week.</div></div></div>")
	return (((((((((((((((("<p class=\"group-h\">The valley in the Pit</p>" + ((("<p class=\"q-note ok\">" + J.mc_join(J.mc_map(fr, _f1), ", ")) + " will fight beside you in the tournament.</p>") if J.t((float(fr.size()) if fr is Array else J.length_(fr))) else "")) + ((("<p class=\"q-note bad\">" + J.mc_join(J.mc_map(ho, _f2), ", ")) + " will fight you with hate.</p>") if J.t((float(ho.size()) if ho is Array else J.length_(ho))) else "")) + J.mc_join(J.mc_map(L_, _f3), "")) + "<div class=\"btns\"><button class=\"btn small") + (" primary" if J.t((P_.get("take") if P_ is Dictionary else J.g(P_, "take"))) else "")) + "\" data-a=\"pstake\" data-k=\"") + J.s((0.0 if J.t((P_.get("take") if P_ is Dictionary else J.g(P_, "take"))) else 1.0))) + "\" aria-pressed=\"") + J.s((not not J.t((P_.get("take") if P_ is Dictionary else J.g(P_, "take")))))) + "\" title=\"A nemesis you slay while you hold a Soul goes to the Pit instead of its grave\">") + ("Taking nemeses alive" if J.t((P_.get("take") if P_ is Dictionary else J.g(P_, "take"))) else "Take nemeses alive")) + " (") + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameSpokes.SPK_PIT_NEM_MAX)) + ")</button></div>")

static func spkCxHTML():
	var _f1 = func(v = null):
		return J.g(J.gi(L_GameSpokes.SPK_VB, v), "name")
	return ((((((((J.s(L_UiCodex.cxP("The valley's people meet. Each link below uses a state the game already keeps, and each kind of event comes at most once a week. Every event is one line under The valley on the dawn page.")) + "<p class=\"group-h\">Nemeses on the road</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("The walk", "At the first dawn of each week every nemesis takes one road toward the town (never into it) and stops at the last node before it. The Valley map shows it in red with its name."), L_UiCodex.cxRow("Meeting it", "A walk that passes a node where a nemesis stands meets it, once a week. It waits on the map until dawn like a road encounter: fight it (with two of its gate's kind) or leave it."), L_UiCodex.cxRow("Its lair", "While it walks, its sigil door leads to its lair: a piece of its victims' gear, once a walk, and no fight."), L_UiCodex.cxRow("The town's edge", "A nemesis next to the town joins the next siege's last wave as an elite, then goes back to its gate, win or lose."), L_UiCodex.cxRow("The villages", (((((("Next to a village it preys on it: standing -" + J.s(L_GameSpokes.SPK_VIL)) + " a day, at most -") + J.s(L_GameSpokes.SPK_VIL_WK)) + " a week. Its death, anywhere, pays that village +") + J.s(L_GameSpokes.SPK_SLAIN)) + " once, and the next favor there pays double.")), L_UiCodex.cxRow("Headstones", "Its victims' headstones say where it fell: on the road, in a gate or in your crypt.")]))) + "<p class=\"group-h\">The crypt</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Arch-nemeses", (("An arch-nemesis leads one crypt raid in " + J.s(L_GameSpokes.SPK_ARCH_GAP)) + " days, as the band's leader with its second wind. Repelled: it is slain and avenged, and its body may rise with its stolen trait. If it gets away it grows a level. The Bell Tower's warning names it.")), L_UiCodex.cxRow("Village bands", (((((((("A village at " + J.s(L_GameSpokes.SPK_VB_AT)) + " standing or worse sends its own people, a fortnight apart at most: ") + J.mc_join(J.mc_map(L_GameVillages.VIL_IDS, _f1), ", ")) + ". Repelled: their bodies carry the village's condition, and standing -") + J.s(L_GameSpokes.SPK_VB_ST)) + ". If they rob you: standing +") + J.s(L_GameSpokes.SPK_VB_ST)) + ".")), L_UiCodex.cxRow("Battlefields", "A repelled raid leaves the intruders not raised on the battlefield nearest the road they came by (robbers, hunters and thieves from the Crossroads, templars from Morrow's Lamp, delvers from the Old Iron Mine, a village band from its village). Walk it as after a siege."), L_UiCodex.cxRow("Templars", "A templar who escapes adds one foe to the next siege's first wave; if every templar falls, the first wave is one foe short. Once between sieges.")]))) + "<p class=\"group-h\">The Pit</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Villages", (((((((("A village at +" + J.s(L_GameSpokes.SPK_VIL_PIT)) + " standing or better sends its champion to fight beside you in the tournament, as a fourth. At -") + J.s(L_GameSpokes.SPK_VIL_PIT)) + " or worse its champion fights you ") + J.s(J.m_round(((J.n(L_GameSpokes.SPK_PIT_HOSTILE) - 1.0) * 100.0)))) + "% stronger, and beating it costs ") + J.s(L_GameSpokes.SPK_PIT_SHAME)) + " standing.")), L_UiCodex.cxRow("Taken alive", (("With Take nemeses alive set on the Pit page, a nemesis you slay while you hold a Soul goes to the Pit (two at most) instead of its grave. Once a week it calls you to a bout; each win pays its trophies again and " + J.s(L_GameSpokes.SPK_PIT_NEM_TOK)) + " tokens, and at its third loss it dies and is avenged.")), L_UiCodex.cxRow("Challenged", "Lose a bout to a champion that carries a living nemesis's stolen trait, and you learn its trick: that nemesis loses its first action in your next fight with it."), L_UiCodex.cxRow("The crypt", (("A Reserve minion that fought in the Pit today fights " + J.s(J.m_round((J.n(L_GameSpokes.SPK_CRYPT_PIT) * 100.0)))) + "% harder in the crypt tonight.")), L_UiCodex.cxRow("The town", (((("A tournament won calms a Calm or Uneasy town (dread -" + J.s(L_GameSpokes.SPK_TOUR_DREAD)) + ") and shows a frightened one your strength (+") + J.s(L_GameSpokes.SPK_TOUR_DREAD)) + ")."))]))) + "<p class=\"group-h\">Apprentices</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow((L_GameAppr.APPR_TASKS.get("crypt") if L_GameAppr.APPR_TASKS is Dictionary else J.g(L_GameAppr.APPR_TASKS, "crypt")), (("Their best three dead hold an empty room of the crypt for tonight's raid, +" + J.s(J.m_round((J.n(L_GameSpokes.SPK_POST_K) * 100.0)))) + "% for every 10 of the apprentice's levels. They never shatter (home ground).")), L_UiCodex.cxRow((L_GameAppr.APPR_TASKS.get("pit") if L_GameAppr.APPR_TASKS is Dictionary else J.g(L_GameAppr.APPR_TASKS, "pit")), (((("If you did not fight yesterday's bout, their best dead fight the next champion of the ladder (it does not move your step). A win pays " + J.s(J.m_round((J.n(L_GameSpokes.SPK_PIT_TOK) * 100.0)))) + "% of the bout's tokens and loyalty +") + J.s(L_GameSpokes.SPK_PIT_LOY)) + "; their dead earn Pit XP either way.")), L_UiCodex.cxRow((L_GameAppr.APPR_TASKS.get("exp") if L_GameAppr.APPR_TASKS is Dictionary else J.g(L_GameAppr.APPR_TASKS, "exp")), (((("Ordained apprentices only. Their dead go to a gate for a night with the apprentice as Commander: the expedition odds, +" + J.s(J.m_round((J.n(L_GameSpokes.SPK_EXP_K) * 100.0)))) + "% for every 10 levels they stand over the gate (at most +") + J.s(J.m_round((J.n(L_GameSpokes.SPK_EXP_MAX) * 100.0)))) + "%). The spoils come to you; a lost fight may cost them their dead.")), L_UiCodex.cxRow("A nemesis that hunts them", (((("A task that loses a Greater (or older) minion may birth a nemesis that hunts the apprentice: their tasks at its gate hold " + J.s(J.m_round(((1.0 - J.n(L_GameSpokes.SPK_HUNT)) * 100.0)))) + "% less until it falls, and avenging it earns their loyalty (+") + J.s(L_GameSpokes.SPK_AVENGE_LOY)) + ").")), L_UiCodex.cxRow("Home village", (((("An apprentice born in a village (a child of Saint Aldric's, a Greyhollow outcast, a runaway from Miller's Ford) speaks for you there: its standing never falls below " + J.s(L_GameSpokes.SPK_FLOOR)) + " while their loyalty is ") + J.s(L_GameSpokes.SPK_FLOOR_LOY)) + " or more, and it sends no band against your crypt."))])))

static var _RE0 = J.re("\\.$", "")
